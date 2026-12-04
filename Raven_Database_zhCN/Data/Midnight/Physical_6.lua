local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["通灵之爪"] = {
363019,
363020,
364329,
365437,
365438,
},
["回归王之哀伤"] = {
363022,
},
["暗影消失仪式"] = {
363023,
},
["破解圣物"] = {
363034,
363139,
363258,
363575,
363594,
363961,
365577,
367711,
},
["Tethos Summon [DNT]"] = {
363035,
},
["幻磷狂热"] = {
363036,
363101,
},
["制作钥石"] = {
363038,
},
["Trigger Next Phase"] = {
363039,
443486,
},
["陨神酒"] = {
363041,
},
["造物化生台小游戏跟踪光环"] = {
363043,
},
["制作钥石失败"] = {
363050,
},
["按A格子"] = {
363051,
},
["按B格子"] = {
363052,
},
["按C格子"] = {
363053,
},
["按D格子"] = {
363054,
},
["按E格子"] = {
363055,
},
["按F格子"] = {
363056,
},
["Trigger Remove Tile A"] = {
363059,
},
["Trigger Remove Tile B"] = {
363060,
},
["Trigger Remove Tile C"] = {
363061,
},
["Trigger Remove Tile D"] = {
363062,
},
["Trigger Remove Tile E"] = {
363063,
},
["Trigger Remove Tile F"] = {
363065,
},
["移除一层造物化生台小游戏跟踪光环"] = {
363067,
},
["按压"] = {
363070,
367027,
367030,
367031,
367032,
},
["[DNT] AIcast Start Q4 Convo"] = {
363072,
},
["移动反击"] = {
363074,
},
["防御反击"] = {
363076,
},
["[DNT] Spells Equipped Counter - Utility"] = {
363078,
},
["[DNT] Dragonsmeet to Emerald Gardens"] = {
363083,
},
["宇宙错位"] = {
363090,
},
["骑乘斯考克希亚"] = {
363089,
},
["召唤斯考克希亚"] = {
363097,
},
["闪回：反击"] = {
363098,
},
["Nascence Attendant Ride (DNT)"] = {
363102,
363103,
},
["飞艇"] = {
363104,
431964,
431965,
436030,
436114,
446187,
449772,
449790,
449791,
450457,
453376,
453849,
454344,
455589,
},
["Nascence Attendant Ride Cancel (DNT)"] = {
363105,
},
["源生超新星"] = {
363112,
},
["克巴托"] = {
363113,
363918,
},
["始生排放"] = {
363119,
},
["吞噬者缝隙"] = {
363122,
},
["核爆"] = {
363131,
364945,
},
["第1阶段完成"] = {
363137,
},
["死亡之痕"] = {
363138,
363140,
363180,
363187,
363188,
363189,
363190,
363192,
363193,
363196,
},
["Xy'mox 100 Energy Check"] = {
363141,
},
["接近圣物1"] = {
363142,
},
["轻微膨胀"] = {
363143,
},
["中等膨胀"] = {
363144,
},
["剧烈膨胀"] = {
363145,
},
["雷裂冲击坑闪回"] = {
363146,
},
["链枷攻击"] = {
363147,
},
["压制之球"] = {
363148,
363155,
},
["召唤元尊宝珠"] = {
363149,
363150,
},
["Checking Orb [DNT]"] = {
363151,
},
["Checking Orb (Return) [DNT]"] = {
363156,
},
["Cosmic Energy Visual (DNT)"] = {
363157,
},
["Ride Orb Interaction (DNT)"] = {
363160,
},
["Ejected from Progenitor Orb (DNT)"] = {
363161,
},
["Ride Progenitor Orb 2 (DNT)"] = {
363162,
},
["[DNT] Apply Customization"] = {
363163,
},
["球体跳跃1"] = {
363166,
},
["湮灭机关"] = {
363174,
},
["湮灭召唤"] = {
363175,
},
["噬渊影魔出现"] = {
363176,
},
["复仇者（增效）"] = {
363181,
},
["腐臭光环"] = {
363184,
},
["幽闭恐惧症（增效）"] = {
363185,
},
["诅咒号叫倾斜"] = {
363197,
},
["强化： 末日导管（增效）"] = {
363206,
},
["后备力量（增效）"] = {
363208,
},
["石肤术（增效）"] = {
363212,
},
["强化： 克隆特扎斯的追随者（增效）"] = {
363215,
},
["封锁（增效）"] = {
363218,
},
["狂怒（增效）"] = {
363219,
},
["设置地面布局阶段转换"] = {
363221,
},
["强化： 反射（增效）"] = {
363224,
},
["超自然之力（增效）"] = {
363226,
},
["畏惧死亡（增效）"] = {
363227,
},
["惊骇暗影"] = {
363232,
},
["[DNT] Set Values"] = {
363234,
},
["机关陷阱（增效）"] = {
363237,
},
["扭曲魔法（增效）"] = {
363238,
},
["扭曲的力量（增效）"] = {
363240,
},
["强化： 势不可挡（增效）"] = {
363244,
},
["势不可挡（增效）"] = {
363247,
},
["动荡末日（增效）"] = {
363248,
},
["元袋熊背包"] = {
363255,
},
["召唤莎伊祖拉"] = {
363260,
363261,
},
["召唤菲历姆"] = {
363262,
363263,
},
["Broken Shore Scene [DNT]"] = {
363268,
},
["传送至破碎海滩时间线"] = {
363271,
},
["传送至时空流汇时间线"] = {
363277,
},
["传送至艾鱼拉斯时间线"] = {
363280,
},
["抢跑"] = {
363282,
},
["驱散腐蚀"] = {
363283,
363284,
},
["[DNT] Low Progenitor Energy"] = {
363286,
},
["Channel Pocopoc to Nascence Attendant Vehicle (DNT)"] = {
363288,
},
["Attendant Vehicle Found - Ping Pocopoc (DNT)"] = {
363289,
},
["位于圈内"] = {
363290,
},
["On 1st Platform (DNT)"] = {
363291,
},
["Cancel On Third Platform (DNT)"] = {
363292,
},
["击石者"] = {
363293,
363294,
},
["Ping Rubble - Locus Shift  (DNT)"] = {
363295,
},
["传送至豺狼人之战时间线"] = {
363296,
},
["星圣"] = {
363298,
363629,
365277,
365282,
365286,
365552,
367273,
},
["永恒引擎"] = {
363300,
363340,
363407,
363954,
368046,
368540,
368542,
368965,
},
["[DNT] Remove Aura"] = {
363308,
1222870,
1293796,
},
["[DNT] Cancel Summons and Debuffs"] = {
363309,
},
["Summon"] = {
363313,
},
["Roped Bird [DNT]"] = {
363314,
},
["Credit - Ingress Fragment 1 Acquired  [DNT]"] = {
363317,
},
["Credit - Ingress Fragment 2 Acquired  [DNT]"] = {
363318,
},
["Credit - Ingress Fragment 3 Acquired  [DNT]"] = {
363319,
},
["[DNT] Console 1 - Cypher No Longer Detected - Reopen Console"] = {
363320,
},
["Ping Rubble - Transport Symbol  (DNT)"] = {
363321,
},
["Ping Rubble - Ingress Phrase  (DNT)"] = {
363322,
},
["密文激活"] = {
363326,
},
["自动重构"] = {
363430,
364311,
},
["不破之握"] = {
363332,
370718,
},
["生物"] = {
363335,
},
["艾泽拉斯之赐"] = {
363338,
1223878,
},
["[DNT] Console 2 - Cypher No Longer Detected - Reopen Console"] = {
363342,
},
["衣冠楚楚的波可波克"] = {
363346,
},
["暗影疾奔"] = {
363353,
389652,
389655,
},
["艾泽拉斯之赐触发"] = {
363354,
},
["原生体失准"] = {
363356,
},
["生成原生体设计方案"] = {
363357,
},
["挑战任务已完成"] = {
363360,
363361,
363362,
363363,
363364,
363365,
363367,
363368,
363369,
363370,
363371,
363372,
},
["卫士乘客"] = {
363376,
364273,
},
["[DNT] High Progenitor Energy"] = {
363378,
},
["生成原生生命设计方案"] = {
363382,
},
["防御模式"] = {
363392,
},
["转化设计方案"] = {
363393,
},
["撞击术"] = {
363394,
},
["混乱猛击"] = {
363396,
},
["[DNT] Teleporter"] = {
363398,
},
["极地突袭"] = {
456230,
},
["先驱者法环"] = {
363412,
364393,
364394,
364395,
364465,
365467,
365593,
365603,
365607,
},
["源生法环"] = {
363418,
363419,
363520,
363662,
364385,
365468,
365606,
365609,
365610,
365618,
365619,
365711,
366754,
368892,
},
["分形护壳"] = {
364229,
368671,
},
["分形能量"] = {
363415,
},
["[DNT] Death Ping Boss"] = {
363417,
376731,
},
["[DNT] I Know Console 1 is Deactivated"] = {
363421,
},
["[DNT] I Know Wall Is Active"] = {
363422,
},
["[DNT] I Know Console 2 is Deactivated"] = {
363424,
},
["一项简单使命"] = {
363425,
},
["熄灭的蜡烛"] = {
363427,
},
["幻磷射线"] = {
363431,
363516,
},
["Checking Golden Orb [DNT]"] = {
363432,
},
["时空干扰"] = {
363434,
},
["召唤元蜂"] = {
363436,
},
["Checking Golden Orb (Return) [DNT]"] = {
363437,
},
["波可帽"] = {
363442,
},
["Trigger Backup Stage Test"] = {
363444,
},
["Poc Test"] = {
363445,
},
["传送至流沙之战时间线"] = {
363446,
},
["被黄蜂包住"] = {
363450,
363452,
363454,
363459,
363461,
},
["原生生命锻炉"] = {
363451,
},
["传送至巨魔之战时间线"] = {
363453,
},
["传送至熊猫人起义时间线"] = {
363455,
},
["传送至黑暗帝国时间线"] = {
363458,
},
["[DNT] Progenitor Energy Sensor"] = {
363462,
},
["小型核心"] = {
363467,
363468,
},
["被统御的核心"] = {
363476,
363551,
363553,
},
["角斗士的共振器"] = {
363489,
370037,
},
["抓住缰绳"] = {
363482,
363487,
363488,
363511,
366652,
368703,
368704,
},
["财团精英"] = {
363485,
},
["狮王之镰"] = {
363830,
},
["炽烈冲动"] = {
383634,
},
["内部位点指向"] = {
363509,
},
["圣光屏障"] = {
363521,
443502,
1243968,
1243970,
1244014,
1304443,
},
["诅咒造物"] = {
363525,
},
["所有晶塔被统御"] = {
363528,
},
["[DNT] Spike Ball Area Trigger"] = {
363529,
},
["碾成齑粉"] = {
363530,
441011,
},
["原生体耀光"] = {
363537,
},
["增能堡垒"] = {
363540,
363541,
},
["[DND] Upgrades - Talent - Cooldown reduction - Guardian"] = {
363546,
369273,
},
["[DND] Upgrades - Talent - Cooldown reduction - Guardian 2"] = {
363547,
369272,
},
["[DND] Upgrades - Talent - Cooldown reduction - Guardian 3"] = {
363548,
369271,
},
["[DND] Ability 2 Aura"] = {
363549,
},
["控制台01已启动"] = {
363550,
},
["控制台02已启动"] = {
363552,
},
["控制台03已启动"] = {
363554,
},
["控制台04已启动"] = {
363555,
},
["关闭控制台"] = {
363556,
1224049,
},
["[DNT] Pretend Dead (Emerge Anim)"] = {
363559,
},
["收割时间"] = {
363885,
363887,
364173,
367954,
},
["同情"] = {
363566,
},
["偏转"] = {
363567,
},
["巨魔"] = {
363568,
},
["[DND] Guardian Driver Enter"] = {
363570,
369491,
},
["[DNT] Blocked Chest Visual"] = {
363571,
367553,
},
["赛财团破解者"] = {
363573,
363596,
365428,
},
["Jailer Moves Out Troops (DNT)"] = {
363577,
},
["[DND] Ability 3 Aura"] = {
363579,
},
["不谐反冲"] = {
363580,
},
["元尊传送器"] = {
363584,
},
["应急屏障"] = {
363586,
},
["无尽符文华尔兹"] = {
364197,
366008,
},
["宿怨之敌"] = {
364668,
},
["旋风扳机"] = {
364234,
364235,
364238,
364556,
},
["不稳定的反物质"] = {
363593,
365279,
},
["控制台已启动"] = {
363605,
},
["Open Window: Explorer- Zip Line [DNT]"] = {
363606,
},
["宇宙微粒"] = {
363612,
364337,
364338,
364564,
364566,
364586,
364599,
369695,
},
["[DNT] Initialize Customization"] = {
363614,
},
["Construction Done [DNT]"] = {
363615,
},
["[DNT] Random Glyph A"] = {
363616,
},
["生成核心 - 小"] = {
363618,
363623,
365233,
},
["拉索射线"] = {
363619,
},
["[DNT] Ping Vfx Bunny"] = {
363620,
},
["[DNT] Cancel Random Glyph Aura"] = {
363621,
},
["[DNT] Random Glyph B"] = {
363624,
},
["[DNT] Random Glyph C"] = {
363625,
},
["[DNT] Random Glyph D"] = {
363626,
},
["[DNT] Random Glyph E"] = {
363627,
},
["[DNT] Random Glyph F"] = {
363628,
},
["获得形态"] = {
363635,
363636,
363637,
363993,
366936,
},
["远古传送器"] = {
363638,
},
["大型核心"] = {
363640,
363649,
},
["裂隙冲击锁定光环"] = {
363641,
},
["升级配置"] = {
363642,
},
["生成核心 - 大"] = {
363645,
363647,
},
["Jailer's Attack on Zerith Mortis (DNT)"] = {
363654,
},
["生成核心 - 不稳定"] = {
363657,
363659,
367200,
},
["[DNT] Automa Nudged"] = {
363661,
},
["Interact (Summon Zip Line Bunny) [DNT]"] = {
363670,
},
["尘归尘"] = {
364371,
},
["奥术明晰"] = {
363683,
363685,
},
["粘液猛击"] = {
363686,
363764,
464285,
464336,
},
["Drop Treasure [DNT]"] = {
363700,
},
["耐心的元蟾"] = {
365061,
},
["跃蟾原型"] = {
365062,
},
["掉落的珍宝"] = {
363705,
},
["褐红元蟾"] = {
365063,
},
["折磨设计"] = {
363707,
363711,
363714,
},
["瞬息风暴"] = {
363716,
},
["Kill Credit: Turn In Chest"] = {
363721,
},
["Turn-In Treasure Chest [DNT]"] = {
363722,
},
["循环折磨"] = {
363726,
},
["关联精华"] = {
363728,
365337,
365339,
},
["宇宙敏锐"] = {
363739,
363741,
},
["Modify PE Timer [DNT]"] = {
363742,
},
["咒法雷灵"] = {
363750,
373546,
},
["Modify PE Progress [DNT]"] = {
363751,
},
["物质化"] = {
363753,
1272301,
},
["Channel: Lightning Storm [DNT]"] = {
363756,
386112,
419615,
},
["Channel: Water Orb [DNT]"] = {
363761,
},
["[DNT] Teleport Corpses"] = {
363762,
363763,
365863,
},
["狂袭阵风"] = {
363775,
363778,
},
["[DNT] Ongoing Boss"] = {
363776,
},
["[DNT] Ping Wave Controller Boss"] = {
363777,
},
["Primalist Amplifier - Storm"] = {
363781,
},
["奴役风暴"] = {
363785,
},
["风暴飞弹"] = {
363787,
},
["波可波克交互"] = {
363790,
},
["Area Trigger: Tornado [DNT]"] = {
363791,
},
["[DNT] Elder Ara Missile"] = {
363798,
363807,
},
["[DNT] Reforging RP"] = {
363801,
},
["Swimming"] = {
363815,
},
["膨胀之根"] = {
363816,
365553,
372552,
},
["膨胀之根射线"] = {
363822,
},
["打开道标石"] = {
363824,
363825,
367326,
},
["[DNT] Kill Credit: Open Ancient Waystone"] = {
363826,
},
["[DNT] Ping Rare"] = {
363828,
},
["泥仆消失"] = {
363841,
},
["搬运神器"] = {
363845,
411075,
411077,
},
["Player Tester [DNT]"] = {
363846,
363847,
},
["Despawn Demons [DNT]"] = {
363848,
},
["Demon Tester [DNT]"] = {
363849,
363850,
},
["Invasion!"] = {
363851,
363852,
363853,
363854,
363855,
363856,
},
["Firim Stand [DNT]"] = {
363857,
},
["Visual: Shaper Interacting with Orb [DNT]"] = {
363860,
},
["幻磷之云"] = {
363861,
},
["Cancel - Carry Orb (DNT)"] = {
363864,
},
["第一指向位点"] = {
363867,
},
["已萃取"] = {
363868,
},
["召唤发掘者"] = {
363874,
363875,
},
["自动体挖掘者"] = {
363877,
363878,
},
["回荡猛击"] = {
363884,
363934,
372971,
372973,
},
["分析攻击"] = {
363888,
},
["已分析"] = {
363891,
},
["探索原型"] = {
363894,
},
["召唤伯瓦尔"] = {
363901,
363902,
363903,
363904,
},
["单排轮斗"] = {
363905,
363908,
369691,
392133,
392794,
392795,
392796,
},
["怒意堆聚"] = {
363917,
366769,
},
["召唤菲历姆出租车"] = {
363914,
},
["召唤出租车"] = {
363915,
},
["[DND] Upgrades - Talent - Cooldown reduction"] = {
363929,
369456,
},
["过去的自己"] = {
363940,
371803,
371869,
419430,
470785,
471109,
},
["[PH] Pocopoc Zone Ability Skill"] = {
363942,
},
["[DNT] Orb of Transference"] = {
363946,
},
["神乎其技"] = {
364676,
},
["毁灭化身"] = {
456975,
1245089,
},
["球体跳跃2"] = {
363956,
},
["球体跳跃3"] = {
363957,
},
["接近圣物2"] = {
363959,
},
["接近圣物3"] = {
363960,
},
["晶化守护"] = {
363963,
},
["地质塑形"] = {
364048,
1239797,
1250081,
1250091,
},
["听"] = {
363968,
},
["打开活板门"] = {
363969,
374055,
374056,
},
["关闭活板门"] = {
363978,
},
["绑定"] = {
363983,
367575,
367576,
367577,
367578,
377710,
377711,
377713,
378854,
378855,
},
["SmokeTest - DO NOT TOUCH - Area Trigger Mastery Aura"] = {
363987,
},
["Cosmic Aura [DNT]"] = {
363988,
},
["召唤艾比西安"] = {
363990,
363991,
364223,
364224,
377919,
377943,
},
["取消丝黛拉苟萨"] = {
363992,
},
["怒意迸发"] = {
364010,
364641,
386477,
386478,
422964,
422970,
},
["取消洞中之光"] = {
364003,
},
["怒目"] = {
364006,
386486,
},
["凌光增援"] = {
364008,
364016,
364046,
364976,
},
["[DND] Upgrades - Talent - Cooldown reduction 2"] = {
364011,
369457,
},
["[DND] Upgrades - Talent - Cooldown reduction 3"] = {
364012,
369458,
},
["铸造变换"] = {
364013,
},
["Channel: Earth Spikes [DNT]"] = {
364022,
375412,
419617,
},
["Channel: Lava Ball [DNT]"] = {
364026,
},
["受伤之魂"] = {
364029,
},
["Channel: Fire Pillar [DNT]"] = {
364032,
376295,
},
["凌光晋升"] = {
364039,
},
["艾莉奥瑟"] = {
364042,
},
["[DNT] Stay Awhile RP"] = {
364053,
381277,
385931,
},
["幻磷残留物"] = {
364059,
},
["[DNT] First Conversation"] = {
364065,
},
["[DNT] Third Conversation"] = {
364066,
},
["[DNT] Second Conversation"] = {
364070,
},
["Channel Temporal Orb [DNT]"] = {
364076,
364077,
370362,
},
["召唤欣戴赛什"] = {
364078,
364079,
},
["[DNT] On Approach Conversation"] = {
364080,
},
["Ping Fordragons"] = {
364083,
},
["强效蓟叶茶浓缩剂"] = {
364085,
},
["隐秘印记精魂"] = {
364088,
},
["德莱文践踏"] = {
364091,
368211,
},
["灵动裹足"] = {
364097,
},
["Channel: Carry Supplies (Sack01/02 + Crate01/02) [DNT]"] = {
364100,
},
["Channel: Carry Sack (Sack01/02) [DNT]"] = {
364102,
},
["Channel: Carry Crate (Crate01/02) [DNT]"] = {
364103,
364352,
366378,
},
["打印中"] = {
364109,
364110,
},
["打印机触发"] = {
364112,
364113,
},
["Channel: Water [DNT]"] = {
364115,
},
["Channel: Storm [DNT]"] = {
364116,
},
["Channel: Lava [DNT]"] = {
364117,
},
["Channel: Fire [DNT]"] = {
364118,
1298177,
},
["Channel: Earth [DNT]"] = {
364119,
},
["恐惧双王"] = {
364120,
364123,
},
["Channel: Earth to Target [DNT]"] = {
364121,
},
["Channel: Fire to Target [DNT]"] = {
364122,
421149,
},
["Channel: Lava to Target [DNT]"] = {
364124,
372714,
376855,
392906,
392967,
436627,
452570,
},
["Channel: Storm to Target [DNT]"] = {
364126,
},
["Channel: Water to Target [DNT]"] = {
364127,
371654,
},
["Channel: Water from Target [DNT]"] = {
364128,
},
["Channel: Storm from Target [DNT]"] = {
364129,
},
["Channel: Lava from Target [DNT]"] = {
364130,
},
["Channel: Fire from Target [DNT]"] = {
364131,
},
["Channel: Earth from Target [DNT]"] = {
364132,
},
["Channel: Eat From Bowl [DNT]"] = {
364135,
},
["[DNT] Geyser Bunny Spawn"] = {
364136,
},
["Cosmetic - Eat/Drink (Trigger Emote) (ANIM KIT)"] = {
364137,
},
["Channel: Eat From Bowl (SitGround) [DNT]"] = {
364139,
},
["Channel: Eat From Bowl (SitChairHigh) [DNT]"] = {
364140,
},
["定位源生微粒"] = {
364141,
364143,
},
["Channel: Drink Bottle [DNT]"] = {
364145,
},
["Channel: Drink Bottle (SitGround) [DNT]"] = {
364146,
},
["[DND] Upgrades - Talent - Verbal 2 - Muted Jiro - Rank 2"] = {
364148,
},
["Channel: Drink Bottle (SitChairHigh) [DNT]"] = {
364149,
},
["[DND] Upgrades - Talent - Verbal 2 - Muted Jiro - Rank 3"] = {
364150,
},
["[DND] Upgrades - Talent - Verbal 2 - Muted Jiro - Rank 4"] = {
364151,
},
["Channel: Show-Off (Fire) [DNT]"] = {
364153,
1237854,
},
["化生微粒"] = {
364154,
},
["死亡之眠"] = {
364157,
},
["[DND] Upgrades - Talent - Glyphic 2 - Cost Decrease - Rank 1"] = {
364158,
},
["[DND] Upgrades - Talent - Verbal 2 - Muted Jiro - Rank 1"] = {
364160,
},
["[DND] Upgrades - Talent - Interface 1 - Increase Energy Cap - Rank 1"] = {
364166,
},
["[DND] Upgrades - Talent - Interface 1 - Increase Energy Cap - Rank 2"] = {
364168,
},
["[DND] Upgrades - Talent - Interface 1 - Increase Energy Cap - Rank 3"] = {
364169,
},
["不稳定的源生微粒"] = {
364170,
},
["Channel: Show-Off (Lava) [DNT]"] = {
364172,
},
["Channel: Show-Off (Earth) [DNT]"] = {
364177,
},
["Channel: Show-Off (Storm) [DNT]"] = {
364179,
376174,
},
["Channel: Show-Off (Water) [DNT]"] = {
364188,
},
["[DNT] Door FX"] = {
364192,
369738,
369742,
369743,
411652,
},
["小科"] = {
364195,
375910,
384679,
},
["Channel: Read Scroll [DNT]"] = {
364199,
},
["Channel: Read Scroll (SitGround) [DNT]"] = {
364200,
1277280,
},
["Channel: Read Scroll (SitChairHigh) [DNT]"] = {
364201,
},
["Ping Self and Summons 1 [DNT]"] = {
364202,
},
["Channel: Scroll Ritual (Water) [DNT]"] = {
364203,
},
["粉碎根基"] = {
364210,
364215,
},
["[DNT] Teleport Inside Storeroom (Quest)"] = {
364211,
},
["Channel: Scroll Ritual (Earth) [DNT]"] = {
364218,
},
["解构打击"] = {
364219,
},
["Channel: Scroll Ritual (Fire) [DNT]"] = {
364220,
419618,
},
["Channel: Scroll Ritual (Lava) [DNT]"] = {
364221,
},
["Channel: Scroll Ritual (Storm) [DNT]"] = {
364222,
},
["取消艾比西安"] = {
364225,
},
["畜群之力"] = {
364230,
364232,
364233,
},
["永恒陵墓"] = {
364243,
364246,
},
["触发器"] = {
364257,
},
["[DNT] Hold Basket"] = {
364258,
370796,
},
["在飞行中放弃"] = {
364264,
377607,
},
["生芽浪潮"] = {
364269,
364272,
364280,
364281,
364284,
},
["[DNT] Teleport Inside Storeroom"] = {
364274,
},
["[DNT] Transference"] = {
364275,
364279,
},
["食肉增生"] = {
364276,
},
["[DNT] Teleport Outside Storeroom"] = {
364278,
},
["[DNT] Oracle Dodecahedron VFX"] = {
364287,
},
["重铸自然"] = {
364290,
364313,
364314,
364315,
364326,
364327,
},
["[DNT] Teleport Tahli"] = {
364293,
364294,
},
["[DNT] Inside Cradle"] = {
364295,
},
["[DNT] Inside Hallway"] = {
364296,
},
["幻磷屏障"] = {
364312,
365036,
366151,
368809,
},
["超量精华"] = {
364318,
},
["宇宙能量径流"] = {
364323,
},
["Channel: Carry Barrel (Barrel01) [DNT]"] = {
364324,
},
["高级重组"] = {
364328,
},
["[DNT] Hold Torch"] = {
364346,
},
["安全气泡"] = {
364351,
},
["格莱尔的祝福"] = {
364353,
},
["利许威姆"] = {
364357,
367147,
367148,
369554,
370106,
},
["心控号令"] = {
364359,
364731,
365592,
},
["[DNT] Devourer Boss Transform"] = {
364360,
},
["[DNT] Domination Decay"] = {
364364,
364366,
364367,
},
["出芽增生"] = {
364368,
},
["[DNT] Stabbed With Maw Weapons"] = {
364369,
},
["Glimmercane Outside Untamed Verdure [DNT]"] = {
364377,
},
["召唤烁藤"] = {
364378,
},
["维持召唤：烁藤"] = {
364379,
},
["引力坍缩"] = {
364386,
364419,
364420,
},
["维度撕裂"] = {
364396,
},
["Channel: Carry Egg (Random color) [DNT]"] = {
364398,
},
["Channel: Carry Dragon Crystal Focus [DNT]"] = {
364400,
},
["Channel: Carry Egg (Black 01) [DNT]"] = {
364402,
},
["Channel: Carry Egg (Blue 01) [DNT]"] = {
364403,
},
["[DNT] Start Puzzle"] = {
364404,
364410,
364412,
},
["Channel: Carry Egg (Bronze 01) [DNT]"] = {
364405,
},
["Channel: Carry Egg (Green 01) [DNT]"] = {
364406,
},
["Channel: Carry Egg (Red 01) [DNT]"] = {
364407,
},
["财团标志"] = {
364426,
366183,
},
["知识"] = {
1264999,
1265003,
1265614,
1265615,
1265616,
1265617,
1265618,
1265619,
1265620,
1265621,
1265713,
1265714,
1265715,
},
["凌光闪烁"] = {
364429,
},
["Ping Self and Summons 2 [DNT]"] = {
364430,
},
["Ping Self and Summons 3 [DNT]"] = {
364431,
},
["Ping Self and Summons 4 [DNT]"] = {
364434,
},
["Ping Self and Summons 5 [DNT]"] = {
364435,
},
["被煽动"] = {
364439,
},
["设置地面布局P2"] = {
364441,
},
["自我缴械（2秒）"] = {
364450,
},
["佐瓦尔的全能食物"] = {
364474,
364479,
364484,
},
["[DNT] Summon Mi"] = {
364486,
},
["均衡"] = {
364489,
},
["[DNT] Third Quest Started"] = {
364498,
},
["[DNT] Second Quest Started"] = {
364499,
},
["[DNT] Cancel Third Quest Aura"] = {
364500,
},
["[DNT] Cancel Second Quest Aura"] = {
364501,
},
["[DNT] First Quest Started"] = {
364505,
},
["[DNT] Cancel First Quest Aura"] = {
364506,
},
["打开窗口：维克苏斯制造区"] = {
364510,
},
["吞噬之血"] = {
364520,
364530,
364923,
},
["Spawn Emote"] = {
364513,
},
["佐瓦尔的全能食物x2"] = {
364516,
},
["佐瓦尔的全能食物x3"] = {
364517,
},
["佐瓦尔的全能食物x4"] = {
364518,
},
["机若射线"] = {
364519,
},
["结构图重整：元螈飞掠者"] = {
364524,
},
["[DNT] Despawn Will Farming"] = {
364526,
},
["元螈飞掠者"] = {
364527,
},
["食汤"] = {
364529,
},
["[DNT] Memory Chamber"] = {
364532,
368991,
},
["[DNT] AICast: Despawn Personal Phase"] = {
364533,
},
["Choice: Set Enchanting State (DNT)"] = {
364534,
},
["[DNT] Submerged"] = {
364536,
368267,
374065,
464951,
1230360,
1251658,
1265926,
},
["[DNT] Broker Vanish"] = {
364537,
},
["神射手的洞察"] = {
364538,
},
["神射手的洞察x2"] = {
364542,
},
["神射手的洞察x3"] = {
364543,
},
["神射手的洞察x4"] = {
364545,
},
["蜕变原型"] = {
364549,
},
["[DNT] Summon Wind Eagle"] = {
364550,
},
["求生原型"] = {
364551,
},
["Failed (DNT)"] = {
364552,
},
["[DNT] Cancel Memory Chamber"] = {
364560,
},
["中型核心"] = {
364561,
364619,
},
["生成核心 - 中"] = {
364562,
364565,
365254,
},
["运动原型"] = {
364568,
},
["满足原型"] = {
364570,
},
["活化原型"] = {
364571,
},
["聚焦原型"] = {
364572,
},
["新生原型"] = {
364573,
},
["静滞陷阱锁定"] = {
364574,
364575,
},
["增殖原型"] = {
364576,
364677,
},
["警惕原型"] = {
364578,
},
["狡猾原型"] = {
364580,
},
["捕食原型"] = {
364581,
},
["平静原型"] = {
364584,
},
["恶意原型"] = {
364585,
},
["Channel: Lava (ChannelCastOmni) [DNT]"] = {
364588,
376861,
},
["召唤：灵魂导管"] = {
364589,
},
["Reverse Cast Ride Seat 1 (SUMMON RIDE ME)"] = {
364590,
},
["[DNT] Set Keystone Map: Tazavesh: Streets"] = {
364594,
},
["[DNT] Set Keystone Map: Tazavesh: Gambit"] = {
364595,
},
["[DNT] Light Infused"] = {
364596,
},
["[DNT] On Accept"] = {
364602,
1270442,
},
["统一攻击"] = {
364603,
},
["[DND] Upgrades - Talent - Interface 1 - Aggressive Coroutines - Rank 1"] = {
364605,
},
["[DND] Upgrades - Talent - Interface 1 - Aggressive Coroutines - Rank 2"] = {
364606,
},
["[DND] Upgrades - Talent - Interface 1 - Aggressive Coroutines - Rank 3"] = {
364607,
},
["[DND] Upgrades - Talent - Interface 1 - Supportive Coroutine - Rank 1"] = {
364609,
},
["[DND] Upgrades - Talent - Interface 1 - Supportive Coroutine - Rank 2"] = {
364610,
},
["[DND] Upgrades - Talent - Interface 1 - Supportive Coroutine - Rank 3"] = {
364611,
},
["毁灭回声"] = {
364615,
},
["[DND] Upgrades - Talent - Interface 1 - Core as Vehicle Mount - Rank 1"] = {
364620,
},
["[DND] Upgrades - Talent - Interface 1 - Core as Vehicle Mount - Rank 2"] = {
364621,
},
["最终吞噬"] = {
364622,
364627,
},
["破甲矩阵"] = {
364623,
},
["奥术灌注饰品"] = {
364624,
},
["[DND] Upgrades - Talent - Verbal 2 - Stat Increase - Rank 1"] = {
364625,
},
["[DND] Upgrades - Talent - Verbal 2 - Stat Increase - Rank 2"] = {
364626,
},
["警示畜群"] = {
364628,
},
["[DND] Upgrades - Talent - Verbal 2 - Stat Increase - Rank 3"] = {
364629,
},
["Infernal Core"] = {
364630,
364638,
},
["[DNT] Primus Cast"] = {
364631,
},
["附魔法杖"] = {
364632,
},
["[DND] Upgrades - Talent - Verbal 2 - Take Over Time - Rank 1"] = {
364633,
},
["[DND] Upgrades - Talent - Verbal 2 - Take Over Time - Rank 2"] = {
364634,
},
["[DND] Upgrades - Talent - Verbal 2 - Take Over Time - Rank 3"] = {
364636,
},
["恨意渐生"] = {
364647,
},
["[DND] Upgrades - Talent - Verbal 2 - Energy Gain Freq - Rank 1"] = {
364651,
},
["[DND] Upgrades - Talent - Verbal 2 - Energy Gain Freq - Rank 2"] = {
364653,
},
["[DND] Upgrades - Talent - Verbal 2 - Energy Gain Freq  - Rank 3"] = {
364654,
},
["[DNT] Librarian Quest Started"] = {
364655,
},
["[DNT] Completed Librarian Quest"] = {
364656,
},
["前往安谧港的传送门"] = {
364657,
},
["Teach Taxi Node - Resonant Peaks (DNT)"] = {
364659,
},
["德薇希安"] = {
364661,
364662,
},
["延长灌注"] = {
364663,
},
["凶猛的元甲虫"] = {
364665,
},
["地底爆发"] = {
456171,
},
["Channel: Lava Pool [DNT]"] = {
364671,
376070,
},
["熔岩宝珠"] = {
427365,
},
["Channel: Earth (CustomSpell03) [DNT]"] = {
364673,
},
["Channel: Earth (ChannelCastOmni) [DNT]"] = {
364674,
},
["死亡迫临"] = {
364675,
},
["多重鸡"] = {
364679,
},
["Channel: Earth Orb (Can Move) [DNT]"] = {
364680,
},
["Channel: Earth Pool [DNT]"] = {
364682,
},
["暴戾的元鸡"] = {
364687,
},
["稳定的地质元素"] = {
364688,
},
["无限潜能之核"] = {
364689,
},
["共振回响"] = {
364690,
466505,
},
["原型之痒"] = {
364691,
},
["迅起暗影"] = {
364692,
},
["大地宝珠"] = {
374084,
},
["恐惧水母"] = {
364695,
},
["迷你元螺"] = {
364697,
},
["恐吓元蛇"] = {
364699,
},
["掘洞元袋熊"] = {
364700,
},
["跳跃的元兔"] = {
364703,
},
["[DNT] Holding Orb"] = {
364708,
},
["结构图重整：凶猛的元甲虫"] = {
364732,
},
["草药加剧"] = {
364737,
},
["结构图重整：多重鸡"] = {
364744,
},
["结构图重整：暴戾的元鸡"] = {
364745,
},
["结构图重整：稳定的地质元素"] = {
364746,
},
["结构图重整：无限潜能之核"] = {
364747,
},
["结构图重整：共振回响"] = {
364749,
},
["结构图重整：原型之痒"] = {
364753,
},
["结构图重整：恐惧水母"] = {
364756,
},
["结构图重整：跳跃的元兔"] = {
364757,
},
["结构图重整：迷你元螺"] = {
364759,
},
["结构图重整：硬壳"] = {
364760,
},
["阿苏拉泰"] = {
364761,
364762,
},
["结构图重整：恐吓元蛇"] = {
364763,
},
["结构图重整：掘洞元袋熊"] = {
364764,
},
["猎狼"] = {
364769,
364886,
},
["[DNT] Pick Up & Carry Orb In Front"] = {
364771,
},
["Progenitor Rune 1 Widget Icon Spell (ADC)"] = {
364772,
},
["Progenitor Rune 4 Widget Icon Spell (ADC)"] = {
364775,
},
["Progenitor Rune 8 Widget Icon Spell (ADC)"] = {
364776,
},
["Corpse Catcher Resonant Peaks [DNT]"] = {
364783,
},
["Cancel Aura Stacks - Progenitor Power - 30 (DNT)"] = {
364789,
},
["Force Learn Taxi Nodes from Area  [DNT]"] = {
364790,
},
["Treasure 1 Locus Gained - Player [DNT]"] = {
364793,
},
["Treasure 2  Locus Gained - Player [DNT]"] = {
364794,
},
["Treasure 3  Locus Gained - Player [DNT]"] = {
364795,
},
["Treasure 4  Locus Gained - Player [DNT]"] = {
364796,
},
["Treasure 5  Locus Gained - Player [DNT]"] = {
364797,
},
["Progenitor Rune 3 Widget Icon Spell (DNT)"] = {
364798,
},
["Progenitor Rune 2 Widget Icon Spell (DNT)"] = {
364799,
},
["Progenitor Rune 5 Widget Icon Spell (DNT)"] = {
364800,
},
["Progenitor Rune 6 Widget Icon Spell (DNT)"] = {
364801,
},
["Progenitor Rune 7 Widget Icon Spell (DNT)"] = {
364802,
},
["Progenitor Rune 9 Widget Icon Spell (DNT)"] = {
364803,
},
["Progenitor Rune 10 Widget Icon Spell (DNT)"] = {
364804,
},
["Progenitor Rune 11 Widget Icon Spell (DNT)"] = {
364805,
},
["Progenitor Rune 12 Widget Icon Spell (DNT)"] = {
364806,
},
["米·欧贝特"] = {
364807,
364809,
364810,
364817,
},
["精华屏障"] = {
364811,
},
["宇宙能量结界"] = {
364822,
},
["被流放"] = {
364829,
},
["放逐打击"] = {
364830,
},
["激起兴趣"] = {
364831,
368051,
},
["罪孽投影"] = {
364866,
},
["碎裂核心"] = {
364843,
},
["已完成"] = {
364848,
},
["Dismiss Real Core Bot (DNT)"] = {
364862,
},
["West Poco Ping"] = {
364887,
},
["幻影攻击"] = {
364890,
364891,
},
["正在破译"] = {
364892,
366214,
366215,
385631,
417461,
424532,
439420,
},
["Channel: Lightning to Target PRECAST TEST [DNT]"] = {
364894,
},
["[DND] Cypher Currency - Aura Regen - MAIN"] = {
364896,
},
["[DNT] Skolex Beauty Stuff 2"] = {
364898,
},
["[DND] Cypher Currency - Cancel Aura Stacks"] = {
364901,
},
["Southwest Poco Ping"] = {
364903,
},
["预施法光柱"] = {
364907,
},
["South Poco Ping"] = {
364909,
},
["骑乘机若至尊"] = {
364947,
},
["抓钩光束"] = {
364950,
364951,
364953,
364954,
},
["[DNT] AIcast Attuning"] = {
364958,
},
["核心过载"] = {
364962,
},
["闪回：自由意志03"] = {
364964,
},
["[DNT] AIcast AiCast Attuning"] = {
364965,
},
["获救的机若"] = {
364968,
},
["解构员"] = {
365491,
},
["[DNT] Boss Emote - Jiro Will Not Leave"] = {
364973,
},
["[DNT] Mine Visuals"] = {
364980,
},
["[DND] Pocopoc Energy"] = {
364981,
},
["Adds Check Ping"] = {
364989,
364990,
},
["能量形态"] = {
364991,
365004,
465379,
471555,
1214803,
1214817,
1214894,
1214895,
1214913,
1215306,
},
["Test <DNT>"] = {
365003,
},
["邪恶之星"] = {
365017,
365992,
366674,
},
["幻磷超新星"] = {
365018,
},
["麻痹粘液"] = {
365225,
},
["诡计大军"] = {
365022,
365025,
365026,
},
["大厨波可波克"] = {
365023,
},
["裴拉戈斯再临"] = {
365027,
365028,
},
["迈向群星"] = {
365031,
365032,
367776,
367777,
},
["严酷映像"] = {
365121,
365451,
},
["统御践踏"] = {
365053,
},
["[DNT] Start KalirConvo"] = {
365054,
},
["致盲风暴"] = {
365060,
},
["完成第4章第8阶段任务"] = {
365066,
},
["扫荡灾祸"] = {
365067,
365152,
365154,
365156,
},
["[DNT] Taelia Stand"] = {
365069,
},
["闪回：自由意志02"] = {
365075,
},
["[DNT] Backup Award Kill Credit"] = {
365081,
365111,
},
["结构图重整：灰白皇家元鹿"] = {
365082,
},
["结构图重整：断离之扎雷骁骑"] = {
365084,
},
["结构图重整：亡奔者"] = {
365085,
},
["结构图重整：蹁跹元蜂"] = {
365086,
},
["结构图重整：铜翼元蜂"] = {
365087,
},
["结构图重整：嗡嗡"] = {
365088,
},
["结构图重整：打造的怨恨飞蜂"] = {
365089,
},
["结构图重整：砂翼猎鹰"] = {
365090,
},
["结构图重整：抗渊元鹰"] = {
365091,
},
["结构图重整：俯冲元鹰"] = {
365092,
},
["结构图重整：源生爬蛛"] = {
365093,
},
["结构图重整：匍匐元蛛"] = {
365094,
},
["结构图重整：不可言喻的掠行者"] = {
365095,
},
["结构图重整：金甲元蟾"] = {
365096,
},
["结构图重整：耐心的元蟾"] = {
365098,
},
["结构图重整：跃蟾原型"] = {
365099,
},
["结构图重整：褐红元蟾"] = {
365101,
},
["结构图重整：好奇的水晶探嗅者"] = {
365102,
},
["结构图重整：黑化的元袋熊"] = {
365103,
},
["结构图重整：吉饰元袋熊"] = {
365104,
},
["结构图重整：小夜曲"] = {
365105,
},
["结构图重整：青铜元螺"] = {
365106,
},
["Try To Say Something [DNT]"] = {
365107,
368929,
},
["结构图重整：未成功的迅螺原型"] = {
365108,
},
["结构图重整：稳定的元螺"] = {
365109,
},
["幻磷微尘"] = {
368672,
368673,
368674,
368676,
368814,
368815,
369168,
},
["Dazzled Screen Effect (DNT)"] = {
365124,
},
["Dazzled Screen Effect Escalation (DNT)"] = {
365125,
},
["[DNT] Unequip Vambraces"] = {
365130,
},
["[DNT] Equip Long Vambraces"] = {
365131,
470806,
},
["[DNT] Equip Diamond Vambraces"] = {
365132,
},
["[DNT] Unequip Face Decoration"] = {
365133,
},
["[DNT] Equip Face Decoration"] = {
365134,
},
["[DNT] Unequip Core Shield"] = {
365135,
},
["[DNT] Equip Core Shield"] = {
365136,
},
["[DNT] Unequip Core Upgrade"] = {
365137,
},
["[DNT] Equip Core Upgrade"] = {
365138,
},
["Need: Resource 2 [DNT]"] = {
365139,
},
["Need: Resource 3 [DNT]"] = {
365140,
},
["Need: Resource 4 [DNT]"] = {
365141,
},
["Need: Resource 5 [DNT]"] = {
365142,
},
["Need: Resource 6 [DNT]"] = {
365143,
},
["Need: Resource 7 [DNT]"] = {
365145,
},
["Need: Resource 8 [DNT]"] = {
365146,
},
["致残粘液"] = {
365165,
},
["Check: Construction Done [DNT]"] = {
365160,
},
["Construction Table Aura [DNT]"] = {
365163,
},
["宇宙猛击"] = {
365171,
},
["亵渎屏障"] = {
365633,
368282,
},
["防护打击"] = {
365176,
},
["[DNT] E'rnee Transform"] = {
365178,
365179,
},
["奈萨里奥的指令"] = {
365186,
365498,
},
["噬雷之龙的利刃"] = {
365413,
391975,
},
["Quest Accept [DNT]"] = {
365195,
367962,
368981,
465760,
1225495,
1298493,
},
["反转棱镜"] = {
365200,
365266,
},
["Ping Self and Summons 6 [DNT]"] = {
365203,
},
["Ping Self and Summons 7 [DNT]"] = {
365204,
},
["滥觞之途"] = {
365205,
},
["Energy 01 Scene (DNT)"] = {
365206,
},
["Energy 02 Scene (DNT)"] = {
365208,
},
["海军上将波可波克"] = {
365211,
},
["Cancel Aura by Label - Dazzled (DNT)"] = {
365213,
},
["衰弱头槌"] = {
365215,
},
["安度因的希望"] = {
365218,
},
["Breaking the Oathmaker Conversation"] = {
365231,
},
["即时演算动画：自由意志"] = {
365232,
},
["Ping Self and Summons 8 [DNT]"] = {
365234,
},
["[DND] Upgrades - Talent - Glyphic 2 - Cost Decrease - Rank 2"] = {
365238,
},
["[DNT] Check for Players"] = {
365244,
464192,
1309573,
},
["Ping Automa"] = {
365245,
},
["核心"] = {
365247,
},
["[DNT] Backup Kill Credit"] = {
365248,
1291106,
},
["宇宙觉醒"] = {
365249,
365250,
},
["防御效果"] = {
365253,
},
["[DNT] Hold Carpet Roll"] = {
365256,
},
["RTC: Free Will Credit"] = {
365259,
},
["强化翡翠之花"] = {
365262,
},
["狂乱恶意"] = {
365274,
},
["Corpse Catcher Resonant Peaks - Interiors [DNT]"] = {
365275,
},
["内部传送"] = {
365276,
},
["挤压棱镜"] = {
365294,
},
["[DNT] Throw Water"] = {
365296,
},
["消灭协议"] = {
365299,
365301,
410764,
},
["[DNT] Ping Oracle"] = {
365303,
},
["哨兵火焰"] = {
385501,
385517,
385524,
},
["相位伤口"] = {
365309,
},
["岩石攀缘"] = {
365311,
},
["[DNT] Skip to Stormheim"] = {
365312,
},
["宇宙能量吞噬者裂隙"] = {
365313,
},
["[DNT] Return to Docks"] = {
365314,
370085,
},
["跳过扎雷殁提斯介绍"] = {
365316,
},
["Rebel Leadership Back flag (Dragonspawn) [DNT]"] = {
365319,
},
["Rebel Leadership Back flag (Drakonid) [DNT]"] = {
365322,
},
["召唤伊·厄尼"] = {
365323,
365326,
365357,
365358,
365366,
},
["Global - Copy Me - Teleport to Transport Safe Loc"] = {
365327,
},
["[DND] Upgrades - Talent - Glyphic 2 - Duration Increase - Rank 1"] = {
365332,
},
["痛苦之链倾斜"] = {
365333,
},
["[DND] Upgrades - Talent - Glyphic 2 - Duration Increase - Rank 2"] = {
365335,
},
["IGC: Raszageth the Storm-Eater"] = {
365341,
369205,
},
["波可波克充能"] = {
365351,
},
["夜魔契约"] = {
365355,
},
["魅魔契约"] = {
365360,
},
["噬雷之龙的愤怒"] = {
365374,
378755,
},
["尺寸调整协议"] = {
365376,
},
["Check if 65330 and 65337 completed to auto complete 64889  (DNT)"] = {
365380,
},
["[DNT] E'rnee Scatter"] = {
365388,
365398,
365407,
365408,
365410,
},
["激活共振卫士"] = {
365391,
},
["[DND] Upgrades - Talent - Glyphic 2 - Crystalized Buff - Rank 1"] = {
365392,
},
["[DND] Upgrades - Talent - Glyphic 2 - Cost Decrease - Rank 3"] = {
365393,
},
["[DND] Upgrades - Talent - Glyphic 2 - Duration Increase - Rank 3"] = {
365394,
},
["[DNT] Area Pulse"] = {
365395,
},
["[DND] Upgrades - Talent - Glyphic 2 - Keep More Buffs - Rank 1"] = {
365402,
},
["[DND] Upgrades - Talent - Glyphic 2 - Keep More Buffs - Rank 2"] = {
365403,
},
["[DNT] KC: Grant Meet Credit"] = {
365405,
},
["寰宇统御"] = {
365418,
365444,
},
["折磨化身"] = {
365419,
},
["幻磷排放"] = {
365422,
},
["地底震动"] = {
365424,
365440,
365442,
365574,
},
["活力吸收"] = {
365446,
},
["[DNT] Ping E'rnee"] = {
365427,
},
["Test Gathered  Item 01"] = {
365430,
},
["Permanent Feign Death (Desaturate, Maw FX)"] = {
365443,
},
["Fire Tile Success Visual"] = {
365448,
},
["和谐化幻磷"] = {
365455,
},
["幻磷谐声之石"] = {
365456,
},
["憎恨浪潮"] = {
365458,
365744,
366142,
366143,
366144,
},
["Kill Credit: Water Filled"] = {
365460,
},
["风暴亡魂生成"] = {
365461,
},
["[DNT] Channel on Orb"] = {
365462,
},
["内心的仇恨"] = {
365466,
},
["第9周密文"] = {
365471,
},
["星影之拥"] = {
393760,
393763,
},
["[DNT] Inside Haven"] = {
365479,
},
["莱萨杰丝对阵艾比西安"] = {
365480,
376452,
},
["[DND] Language - Interface 2"] = {
365481,
},
["Trigger Tile Success Visual"] = {
365482,
365486,
365487,
365488,
365489,
365490,
},
["Builder Almost Revives [DNT]"] = {
365484,
},
["乘客厢"] = {
365485,
},
["NoSight [DNT]"] = {
365492,
365493,
},
["Alerted Automa: Searchlight Visual [DNT]"] = {
365494,
},
["回忆：奈萨里奥最后的命令"] = {
365496,
},
["Memory: Neltharion's Final Command (Abandon)"] = {
365497,
},
["抵抗"] = {
365499,
1310550,
},
["拥立自由意志"] = {
365500,
},
["实现自由意志"] = {
365501,
},
["最后的命令"] = {
365502,
},
["召唤奈萨里奥的指令"] = {
365503,
},
["遵守奈萨里奥的指令"] = {
365505,
},
["[DNT] Ongoing Wave Event"] = {
365509,
},
["[DNT] Ping Controller - Wave 1 Complete"] = {
365510,
407166,
},
["[DNT] Wave 1 Complete"] = {
365511,
366167,
473488,
},
["[DNT] Wave 3 Complete"] = {
365513,
366168,
473510,
},
["Kill Credit: Wave End [DNT]"] = {
365515,
},
["[DNT] Ping Controller - Wave 2 Complete"] = {
365516,
407167,
},
["[DNT] Ping Controller - Wave 3 Complete"] = {
365517,
407168,
},
["[DNT] Ping Controller - Wave 4 Complete"] = {
365518,
407169,
},
["支援性协同程序"] = {
365519,
},
["渗调词"] = {
366358,
367092,
367259,
},
["共振紧附粘液"] = {
365523,
},
["弹调词"] = {
366364,
367084,
367258,
},
["专调词"] = {
366359,
367094,
367257,
},
["速调词"] = {
366361,
367081,
367256,
},
["Summon Ch1 Ending [DNT]"] = {
365529,
},
["召唤众杰"] = {
365530,
365532,
365533,
365534,
365535,
365536,
365537,
},
["Cancel Ch1 Ending [DNT]"] = {
365531,
},
["晦调词"] = {
366351,
367099,
367255,
},
["能调词"] = {
366360,
367098,
367254,
},
["耐调词"] = {
366363,
367085,
367263,
},
["愈调词"] = {
366356,
367095,
367266,
},
["毒调词"] = {
366580,
367086,
367271,
},
["偏调词"] = {
365968,
367091,
},
["吸调词"] = {
366362,
367083,
},
["反调词"] = {
366584,
367089,
},
["萃调词"] = {
366354,
367097,
367267,
},
["守调词"] = {
366583,
367088,
367270,
},
["健调词"] = {
366137,
366585,
367090,
367272,
},
["依调词"] = {
366357,
367093,
367173,
},
["效调词"] = {
366582,
367087,
367269,
},
["PTR - set up for 9.2"] = {
365555,
},
["全力扒根"] = {
365556,
},
["殁提斯雨"] = {
365558,
365561,
365562,
365565,
365698,
},
["进行对话"] = {
365567,
},
["强制乱击"] = {
365569,
},
["Command - Context Text 1"] = {
365573,
},
["Neltharion's Command - Re-issue"] = {
365578,
365579,
},
["净除"] = {
432601,
},
["雕花邀请函"] = {
365587,
365588,
},
["Spawn Core - Achievement - Depleted Automa"] = {
365590,
},
["即时演算动画：逃离禁忌离岛"] = {
365601,
372132,
},
["愈调词放射"] = {
365602,
},
["Mythic Adds Check Ping"] = {
365604,
365605,
365611,
365612,
365620,
365621,
},
["圣物坍缩"] = {
365732,
},
["恢复涌动"] = {
365616,
},
["[DNT] Beam Visual"] = {
365625,
},
["宇宙屏障"] = {
365626,
1246917,
},
["防御地带"] = {
365627,
365629,
},
["失落之魂纠错"] = {
365630,
},
["巡游向导！"] = {
365635,
},
["自动体全息影像获取"] = {
365642,
},
["自动体全息影像激光"] = {
365643,
369437,
},
["自动体全息影像团队腐烂"] = {
365644,
},
["物质化设计方案"] = {
365649,
365665,
365675,
365676,
365678,
365679,
365690,
365691,
365692,
},
["虹吸仇恨"] = {
365657,
365666,
},
["能量激涌"] = {
365653,
365655,
},
["第02波传送01"] = {
365668,
},
["第02波传送02"] = {
365669,
},
["第02波传送03"] = {
365670,
},
["第03波传送01"] = {
365671,
},
["第03波传送02"] = {
365672,
},
["第03波传送03"] = {
365673,
},
["第03波传送04"] = {
365674,
},
["巨龙群岛锻造"] = {
365677,
365699,
},
["监督者外观"] = {
365684,
},
["财团监督者"] = {
365687,
365689,
365694,
365695,
365696,
365697,
},
["被统御的洞中之光"] = {
365702,
},
["Update Zone Auras and Phase Shift and Protected"] = {
365706,
},
["探索者滑翔器"] = {
365710,
},
["反射壁垒"] = {
365714,
365715,
366803,
},
["Corpse Use Test (DNT)"] = {
365716,
365718,
},
["[DND] Anim Kit Test"] = {
365724,
},
["[DNT] Carrying Mawmetal Shard E (Flag)"] = {
365726,
},
["FX Test Prop"] = {
365727,
},
["原始熔火合金"] = {
365735,
},
["关闭所有活板门"] = {
365736,
},
["[DNT] Enable Toss Shard B Extra Button"] = {
365738,
},
["[DNT] Enable Toss Shard E Extra Button"] = {
365742,
},
["左侧防弹衣外观"] = {
365746,
},
["海盗波可波克"] = {
365747,
},
["Veilwalking [DNT]"] = {
365748,
},
["Veil Gateway Open Credit [DNT]"] = {
365749,
},
["Teleport Visual [DNT]"] = {
365750,
},
["远古排放"] = {
365751,
},
["[DNT] Enable Toss Shard A Extra Button"] = {
365754,
},
["[DNT] Enable Toss Shard C Extra Button"] = {
365756,
},
["[DNT] Enable Toss Shard D Extra Button"] = {
365758,
},
["冒险家波可波克"] = {
365759,
},
["Start [DNT]"] = {
365760,
445148,
},
["奇特的神器"] = {
365761,
},
["[DNT] Shard E Successfully Tossed"] = {
365764,
},
["[DNT] Ping Bunny for Shard E"] = {
365765,
},
["奇特的和弦"] = {
365768,
},
["[DNT] Ping Bunny for Shard D"] = {
365769,
},
["[DNT] Shard D Successfully Tossed"] = {
365770,
},
["[DNT] Ping Bunny for Shard B"] = {
365772,
},
["[DNT] Shard B Successfully Tossed"] = {
365773,
},
["[DNT] Ping Bunny for Shard C"] = {
365774,
},
["[DNT] Shard C Successfully Tossed"] = {
365775,
},
["[DNT] Ping Bunny for Shard A"] = {
365777,
},
["[DNT] Shard A Successfully Tossed"] = {
365778,
},
["[DNT] Carrying Mawmetal Shard F (Flag)"] = {
365780,
},
["[DNT] Ping Bunny for Shard F"] = {
365781,
},
["[DNT] Enable Toss Shard F Extra Button"] = {
365783,
},
["[DNT] Shard F Successfully Tossed"] = {
365784,
},
["[DNT] Carrying Mawmetal Shard G (Flag)"] = {
365785,
},
["[DNT] Ping Bunny for Shard G"] = {
365786,
},
["[DNT] Enable Toss Shard G Extra Button"] = {
365788,
},
["[DNT] Shard G Successfully Tossed"] = {
365789,
},
["[DNT] Carrying Mawmetal Shard H (Flag)"] = {
365790,
},
["[DNT] Ping Bunny for Shard H"] = {
365791,
},
["[DNT] Enable Toss Shard H Extra Button"] = {
365793,
},
["[DNT] Shard H Successfully Tossed"] = {
365794,
},
["开悟者牢笼"] = {
365804,
365808,
365812,
365836,
365843,
365845,
},
["Summon Attacker (DNT)"] = {
365807,
365856,
365899,
365913,
},
["可爱的人类伪装"] = {
365809,
},
["开悟者警卫"] = {
365814,
365815,
365817,
365818,
},
["希望碎片"] = {
365816,
366480,
},
["Checking Spawns (DNT)"] = {
365819,
365822,
},
["残酷恐吓"] = {
365825,
},
["毁灭程序"] = {
365831,
},
["[DND] Enhancement: Deflection"] = {
365832,
},
["能量爆裂"] = {
390329,
390487,
390500,
390506,
390526,
390565,
391656,
405267,
451498,
451500,
},
["[DNT] Maw Channel Directed"] = {
365837,
},
["教学完成"] = {
365842,
366043,
366113,
},
["[DNT] Kill Credit - Screechflight Nest Interact"] = {
365844,
},
["装配武器"] = {
365855,
},
["教学"] = {
365861,
365862,
365864,
365865,
365867,
365963,
365964,
365965,
365967,
366044,
366045,
366047,
366048,
366049,
366050,
366051,
366052,
366053,
366054,
366109,
366110,
366112,
367693,
367695,
},
["Dolphin Swimming [DNT]"] = {
365868,
396299,
},
["Dolphin Jump [DNT]"] = {
365869,
396300,
},
["[DNT] Debug Do Not Trigger P2"] = {
365874,
},
["[DNT] Debug Do Not Trigger P3"] = {
365875,
},
["Veil Gateway Open to Mechagon Credit [DNT]"] = {
365878,
},
["被拒绝的造物"] = {
365883,
},
["Generic - Earthquake Camera Shake (Small) - 4 sec - Only Seen By Caster"] = {
365885,
},
["噬渊冲斥"] = {
365888,
},
["召唤自动体战斗员"] = {
365892,
},
["Summon the Valkyr (DNT)"] = {
365900,
},
["生成武器"] = {
365911,
},
["渊誓喷爆"] = {
365918,
},
["塑造现实"] = {
365929,
365930,
365957,
},
["[DNT] Flight Orb Visual"] = {
365922,
},
["[DNT] Cancel Carrying Aura"] = {
365927,
365940,
365947,
},
["[DNT] Cancel All Auras"] = {
365931,
365951,
},
["飞行掌握"] = {
365933,
},
["被夺力量"] = {
365934,
},
["FX Test Instant"] = {
365936,
},
["红玉灰烬"] = {
365937,
},
["Rope Coil in Hand [DNT]"] = {
365959,
},
["幻磷爆发"] = {
368675,
},
["Despawn Clone [DNT]"] = {
365979,
367382,
},
["自动体巨人传送"] = {
365980,
},
["增幅"] = {
365981,
469274,
},
["宇宙中枢传送"] = {
365982,
},
["All Ch 6 Symbols Found [DNT]"] = {
365988,
},
["aura debug"] = {
366000,
},
["起源重组"] = {
366001,
369060,
369178,
369180,
369181,
369182,
369189,
369190,
369191,
},
["Teleport to Camber Alcove (DNT)"] = {
366002,
},
["Teleport to Repertory Alcove (DNT)"] = {
366003,
},
["Teleport to Rondure Alcove (DNT)"] = {
366004,
},
["Teleport to Dormant Alcove (DNT)"] = {
366005,
},
["Teleport to Fulgor Alcove (DNT)"] = {
366006,
},
["Teleport to Inner Chamber - Treasure Access (DNT)"] = {
366007,
},
["幻磷之雨"] = {
366009,
366010,
366011,
},
["终结微粒"] = {
366012,
},
["幻磷液滴"] = {
366015,
},
["幻磷引擎"] = {
366016,
},
["残暴印记"] = {
366020,
},
["衰亡屏障"] = {
366021,
368936,
},
["已加密"] = {
366028,
366029,
366032,
366037,
366038,
366039,
366040,
366065,
366124,
366126,
366128,
366576,
},
["猛扑之咬"] = {
366031,
},
["[DNT] Vo Door Kill Credit"] = {
366033,
},
["Grabbing Jeb [DNT]"] = {
366034,
366036,
},
["杰布的装备"] = {
366041,
},
["[DNT] Senses Sync Maintain"] = {
366055,
},
["圣墓救星"] = {
366059,
},
["不稳定的残渣"] = {
366058,
366090,
},
["完成重构"] = {
366062,
368917,
},
["极超音速之风"] = {
366066,
366067,
},
["[DNT] Kill Credit - Bluefeather Hatchling Plucked"] = {
366068,
},
["遮蔽沙尘"] = {
366074,
366076,
},
["抓握俯冲"] = {
366077,
367323,
},
["[DNT] Crowd Scene in Oribos"] = {
366079,
},
["Purify (Channel)"] = {
366080,
},
["RP Scene 010 Convo"] = {
366083,
},
["巫师波可波克"] = {
366084,
},
["健调词失常"] = {
366085,
},
["永恒视线"] = {
366089,
389165,
389169,
},
["Manastorm's Ego Credit [DNT]"] = {
366098,
},
["Manastorm's Reaction - Lay it on Thick [DNT]"] = {
366099,
},
["Manastorm's Reaction - Vague [DNT]"] = {
366100,
},
["Manastorm's Reaction - Too Awesome Not to be Me [DNT]"] = {
366101,
},
["不安土地"] = {
366115,
395559,
395560,
395561,
395562,
395563,
395565,
},
["石尘之拳"] = {
366116,
366118,
366119,
366120,
},
["已解密"] = {
368070,
},
["维型碎片"] = {
366123,
},
["沃型碎片"] = {
366125,
},
["尤型碎片"] = {
366127,
},
["守调词故障"] = {
366129,
},
["快速增长"] = {
366135,
},
["吞噬者出现"] = {
366138,
},
["黑暗结界"] = {
366139,
},
["Cancel Spells (DNT)"] = {
366140,
},
["释放密文"] = {
366141,
},
["初创锚钩"] = {
366149,
},
["[DND] Create Cypher Anima Cell Maintain Summon Crystalized"] = {
366154,
},
["逆转"] = {
1296195,
},
["平静的波可波克"] = {
366157,
},
["印痕守护"] = {
366159,
366229,
},
["喷发斩击"] = {
366187,
},
["强化急速"] = {
366192,
},
["速子伏击"] = {
366196,
366197,
366198,
366200,
},
["掠夺圣物"] = {
366201,
},
["[DNT] Hand Over Flowers"] = {
366205,
1216091,
},
["Translocator - Spell Visual [DNT]"] = {
366207,
368262,
},
["改变颜色"] = {
366212,
376203,
},
["践踏复制体"] = {
366216,
},
["[DNT] Duplicate Squish"] = {
366218,
},
["[DNT] Crowd Scene in Crucible"] = {
366219,
},
["召唤萨亚德"] = {
474381,
},
["[DNT] Visual"] = {
366225,
366226,
369081,
369084,
420029,
420976,
425044,
463339,
463706,
465861,
1214241,
1233679,
1250945,
1269325,
1269333,
1301379,
1307625,
},
["[DNT] Ping Pocopoc"] = {
366230,
},
["Purify (Cast)"] = {
366235,
},
["[DNT] Kill Credit: Chromatic Rosid"] = {
366237,
},
["Vanished (DNT)"] = {
366238,
},
["巨龙群岛制皮"] = {
366239,
366249,
},
["巨龙群岛珠宝加工"] = {
366240,
366250,
},
["巨龙群岛铭文"] = {
366241,
366251,
},
["巨龙群岛草药学"] = {
366242,
},
["巨龙群岛钓鱼"] = {
366243,
366253,
},
["巨龙群岛工程学"] = {
366244,
366254,
},
["巨龙群岛附魔"] = {
366245,
366255,
},
["巨龙群岛烹饪"] = {
366246,
366256,
},
["巨龙群岛炼金"] = {
366248,
366261,
},
["巨龙群岛裁缝"] = {
366258,
366262,
},
["巨龙群岛剥皮"] = {
366263,
},
["巨龙群岛采矿"] = {
366264,
},
["Channel: Earth from Target (Orb) [DNT]"] = {
366266,
},
["强迫符文"] = {
366268,
366284,
},
["Spoken to Visage (DNT)"] = {
366271,
},
["快点干！"] = {
366272,
},
["Channel: Earth to Target (Orb) [DNT]"] = {
366273,
},
["Channel: Lava from Target (Orb) [DNT]"] = {
366276,
},
["编目员的相机"] = {
366290,
372817,
385025,
385635,
386070,
386504,
400043,
403115,
404936,
406238,
420670,
420716,
420896,
444009,
448448,
1221734,
1248154,
},
["编目"] = {
366294,
372815,
381284,
406246,
407888,
1221738,
},
["强力投掷"] = {
366296,
},
["甲虫群"] = {
366303,
454818,
},
["Bonus Aura (Accepts Override Points)"] = {
366306,
},
["Blocker Aura [DNT]"] = {
366317,
394127,
396899,
398016,
399951,
407414,
428533,
450684,
450686,
450687,
450688,
450689,
450690,
463955,
1224357,
1224376,
1248111,
1308837,
1311116,
},
["强化契约 - 魅魔"] = {
366323,
},
["杂耍核心"] = {
366324,
},
["强化契约 - 夜魔"] = {
366325,
},
["召唤吞噬者传送门"] = {
366331,
},
["Visuals (DNT)"] = {
366332,
},
["Highlight Aura [DNT]"] = {
366340,
398017,
407894,
1279196,
},
["Portal Proximity - Close [DNT]"] = {
366341,
},
["Summon: Raft [DNT]"] = {
366343,
385027,
385643,
386079,
386500,
387195,
387340,
387346,
387354,
404931,
420663,
420893,
432362,
432365,
447166,
448401,
449615,
449616,
465499,
465502,
1249944,
1265429,
1289996,
},
["Portal Proximity - Medium [DNT]"] = {
366344,
},
["Portal Proximity - Far [DNT]"] = {
366345,
},
["Cancel Bonus Aura [DNT]"] = {
366346,
},
["Buff: Pull Lava Orb From Target (+Damage) (10s) [DNT]"] = {
366347,
},
["Portal Located - Cancel Auras [DNT]"] = {
366348,
},
["Spoken to Ve'nari (DNT)"] = {
366350,
},
["原生体合成（坐骑）"] = {
366367,
},
["原生体合成（战斗宠物）"] = {
366368,
},
["[DNT] Energy Gain"] = {
366370,
387752,
390842,
422982,
440604,
445998,
1217172,
1224576,
1224577,
1225231,
1225235,
1235415,
1235416,
1236167,
1236168,
1243830,
1243831,
1247528,
1247529,
1289859,
1289860,
1289864,
1289869,
1311536,
1315205,
},
["Channel: Carry Barrel [DNT]"] = {
366371,
},
["世界碎击者"] = {
366372,
366374,
},
["Mysterious Aura (DNT)"] = {
366373,
},
["Channel: Carry Bone Wrap [DNT]"] = {
366375,
},
["Channel: Carry Bag(01/02) [DNT]"] = {
366376,
},
["Channel: Carry Cooking Pot [DNT]"] = {
366380,
},
["Channel: Carry Incense [DNT]"] = {
366382,
},
["Can Have Glow and Behold Tracker Aura [DNT]"] = {
366383,
},
["生成夜魔的倒刺项圈"] = {
366384,
},
["Channel: Carry Bone Bin [DNT]"] = {
366385,
},
["[DNT] Kill Credit: Sphere"] = {
366388,
},
["宇宙爆裂"] = {
366389,
},
["宇宙冲击"] = {
366390,
},
["烧灼消融"] = {
366394,
},
["[DNT] Broke Rock 1"] = {
366395,
},
["[DNT] Broke Rock 2"] = {
366396,
},
["生成魅魔的倒刺项圈"] = {
366398,
},
["艾泽拉斯之血"] = {
366401,
366404,
},
["激涌的艾泽里特"] = {
366410,
},
["融合射线"] = {
366415,
},
["宇宙能量"] = {
366411,
451704,
1240158,
1272175,
},
["麻痹喷涌"] = {
366412,
366425,
},
["魂灵音室"] = {
366416,
366417,
366426,
366427,
},
["剧毒蛰刺"] = {
366419,
},
["召唤：符文牡鹿"] = {
366420,
366421,
368484,
368485,
},
["重配能量"] = {
366422,
366424,
366431,
366432,
366433,
368854,
368855,
368856,
368857,
},
["[DNT] Jiro Repair Tool"] = {
366429,
},
["源生机床"] = {
369786,
},
["笼罩恐惧"] = {
366437,
366521,
},
["[DND] Enhancement: Avoidance"] = {
366440,
},
["[DND] Enhancement: Robustness"] = {
366442,
},
["[DND] Enhancement: Rigidity"] = {
366443,
},
["[DND] Enhancement: Critical Strike"] = {
366444,
},
["[DND] Enhancement: Toxicity"] = {
366445,
},
["[DND] Enhancement: Fault-Tolerance"] = {
366446,
},
["[DND] Enhancement: Absorption"] = {
366450,
},
["[DND] Enhancement: Efficiency"] = {
366451,
},
["[DND] Enhancement: Extraction"] = {
366452,
},
["[DND] Enhancement: Haste"] = {
366453,
},
["[DND] Enhancement: Leech"] = {
366454,
},
["[DND] Enhancement: Maintainability"] = {
366455,
},
["[DND] Enhancement: Mastery"] = {
366456,
},
["[DND] Enhancement: Power"] = {
366457,
},
["[DND] Enhancement: Reflection"] = {
366458,
},
["[DND] Enhancement: Reliability"] = {
366459,
},
["[DND] Enhancement: Speed"] = {
366461,
},
["[DND] Enhancement: Stamina"] = {
366462,
},
["[DND] Enhancement: Versatility"] = {
366463,
},
["马库尔半人马"] = {
366465,
},
["Trigger Azeroth Armageddon"] = {
366468,
},
["取消召唤：符文牡鹿"] = {
366473,
},
["[DNT] Give Repair Tool, Get Hammer"] = {
366488,
},
["敏锐目光"] = {
366489,
},
["[DNT] Cancel Rock Auras"] = {
366494,
},
["压扁圣甲虫！"] = {
366495,
366496,
},
["乌瑟尔"] = {
366497,
},
["[DND] Create Cypher Anima Cell - Crystalized"] = {
366543,
},
["[DNT] Inside Guardian Area"] = {
366544,
},
["天空聚光灯"] = {
366552,
},
["初始提速"] = {
366557,
},
["虫群退散"] = {
366559,
367410,
},
["远古新星"] = {
366564,
366610,
366655,
},
["Highmountain History credit [DNT]"] = {
366589,
},
["Dormant Chamber Treasure 01 [DNT]"] = {
366592,
},
["Dormant Chamber Treasure 02 [DNT]"] = {
366594,
},
["Dormant Chamber Treasure 03 [DNT]"] = {
366595,
},
["Dormant Chamber Treasure 04 [DNT]"] = {
366596,
},
["Dormant Chamber Treasure 05 [DNT]"] = {
366597,
},
["Dormant Chamber Treasure 06 [DNT]"] = {
366598,
},
["Dormant Chamber Treasure 07 [DNT]"] = {
366599,
},
["提取幻磷"] = {
366612,
366615,
366616,
366618,
},
["传送蠕虫1"] = {
366613,
},
["传送蠕虫2"] = {
366622,
},
["[DNT] Reset Fight Heartbeat"] = {
366623,
366624,
},
["RTC: Dracthyr Intro - Alliance"] = {
366638,
},
["[DNT] Cancel Summon Poco"] = {
366644,
},
["RP Chat Bubble on Vereesa"] = {
366648,
},
["Windrunners RP Heard"] = {
366650,
},
["星界粒子"] = {
366651,
},
["传送主蠕虫"] = {
366654,
},
["预制助手"] = {
368207,
368208,
368210,
},
["Progenitor Rune 3 Widget Icon Spell - Undiscovered (DNT)"] = {
366658,
},
["Progenitor Rune 1 Widget Icon Spell - Undiscovered (ADC)"] = {
366659,
},
["Progenitor Rune 8 Widget Icon Spell - Undiscovered (ADC)"] = {
366660,
},
["Progenitor Rune 10 Widget Icon Spell - Undiscovered (DNT)"] = {
366661,
},
["Progenitor Rune 4 Widget Icon Spell - Undiscovered (ADC)"] = {
366662,
},
["Progenitor Rune 9 Widget Icon Spell - Undiscovered (DNT)"] = {
366663,
},
["Progenitor Rune 12 Widget Icon Spell - Undiscovered (DNT)"] = {
366664,
},
["获得金辉储备"] = {
366667,
},
["取回便携心能储备"] = {
366668,
},
["生成加密硬币"] = {
366669,
},
["恢复源生潜能"] = {
366670,
},
["混合功能零件"] = {
366671,
},
["合成补充作战部件"] = {
366672,
},
["古怪的宝珠冲击"] = {
366673,
},
["取消环"] = {
366675,
},
["结构图推送"] = {
366676,
},
["Penguin Soul"] = {
366680,
},
["接住"] = {
366681,
443468,
},
["古怪"] = {
1309519,
},
["[DNT] Ping Pocopoc Treasure"] = {
366688,
},
["Play Movie [DNT]"] = {
366690,
},
["波可波克的元水母"] = {
366702,
},
["Cosmetic - State Dead - Conditioned Vis"] = {
366705,
},
["Area Searched - Sound Only"] = {
366707,
},
["波可烛"] = {
366711,
},
["邪能的时光之路：消除光环时开始任务"] = {
366721,
},
["[DNT] Chest Mount Jelly"] = {
366722,
},
["掘地屠戮"] = {
366724,
366726,
366727,
366733,
},
["[DNT] Ping Chest"] = {
366728,
},
["弧光喷射"] = {
366729,
366730,
},
["[DNT] Architect's Barrier"] = {
366732,
},
["佩佩佩克"] = {
366734,
},
["扎雷殁提斯飞行"] = {
366736,
},
["解救阿苏拉泰"] = {
366737,
},
["[DNT] Dimensional Falls Cave"] = {
366740,
},
["崇高利益 - 部落"] = {
366741,
},
["崇高利益 - 联盟"] = {
366742,
},
["发光的机关"] = {
366743,
},
["[DNT] Jiro Channel Visual"] = {
366751,
},
["撕裂奥秘"] = {
366757,
366884,
},
["[DNT] Pet Creature"] = {
366762,
},
["重构之魂"] = {
366767,
366768,
},
["[DNT]Cancel Pet Creature"] = {
366770,
},
["离开阿苏拉泰"] = {
366771,
},
["灵魂融合"] = {
366773,
},
["被吞噬的艾泽里特"] = {
366778,
369794,
},
["被污染的艾泽里特"] = {
366781,
},
["水力柱高到中（毁灭）"] = {
366785,
},
["[DNT] RP Chat Bubble on Taelia"] = {
366795,
},
["[DNT] Taelia/Bolvar RP Heard"] = {
366796,
},
["增能射线"] = {
366797,
366804,
366964,
},
["Cypher Console Interact [DNT]"] = {
366811,
},
["向前提速"] = {
366820,
},
["放射性核心"] = {
366822,
},
["唤引法则"] = {
366828,
366829,
366830,
366832,
366922,
},
["奥术钥匙"] = {
366834,
},
["传送器之锁"] = {
366835,
366836,
366837,
366838,
},
["向上传送"] = {
366840,
367288,
},
["元鹿超控"] = {
366843,
366844,
},
["腐蚀之源"] = {
366845,
},
["Domination Word: Pain Lockout"] = {
366850,
},
["Throw Fruit: Target Selector [DNT]"] = {
366852,
},
["调皮捣蛋"] = {
366853,
396070,
},
["[DNT] Screechflight Totem Channeling"] = {
366854,
367225,
},
["Bee Soul"] = {
366857,
},
["[DNT] Start Wave 1 Ping"] = {
366862,
},
["[DNT] Wave Event Reset Ping"] = {
366863,
},
["Ping Merl"] = {
366864,
},
["[DNT] Start Wave 2 Ping"] = {
366865,
},
["摧毁自动体"] = {
366868,
366968,
},
["[DNT] Start Wave 3 Ping"] = {
366870,
},
["[DNT] Start Wave 4 Ping"] = {
366871,
},
["[DNT] Start Wave 5 Ping"] = {
366873,
},
["[DNT] Orb Charging"] = {
366875,
},
["可爱的皇家波可波克"] = {
366877,
},
["3D打印机范围触发"] = {
366878,
},
["[DNT] Orb Charged Explosion"] = {
366879,
},
["3D打印机已腐化"] = {
366880,
},
["[DNT] Ping Wave Controller- Wave 1 Complete"] = {
366885,
},
["[DNT] Ping Wave Controller- Wave Complete 2"] = {
366887,
},
["[DNT] Ping Wave Controller- Wave 3 Complete"] = {
366888,
},
["[DNT] Ping Wave Controller- Wave 4 Complete"] = {
366889,
},
["步兵生成"] = {
366892,
},
["Exit [DNT]"] = {
366906,
448424,
},
["赦罪原型体能量条"] = {
366911,
},
["Pick Up Orb [DNT]"] = {
366912,
},
["Despawn Aid"] = {
366913,
},
["永久假死（睡眠）"] = {
366923,
},
["金黄聚光灯"] = {
366924,
},
["Anduin and Greymane RP Heard"] = {
366925,
},
["虚无聚光灯"] = {
366927,
},
["RP Chat Bubble on Greymane"] = {
366928,
},
["好多好多的鱼窝"] = {
366929,
},
["育幼所顶石"] = {
366930,
},
["Lor'themar and Greymane RP Heard"] = {
366932,
},
["RP Chat Bubble on Lor'themar"] = {
366934,
},
["扎雷殁提斯战事"] = {
366935,
},
["赛·拉兹的小装置"] = {
366937,
},
["赛·拉兹的实用之网"] = {
366939,
366942,
366944,
},
["伸出"] = {
366948,
472213,
},
["Lor'themar and Baine RP Heard"] = {
366952,
},
["RP Chat Bubble on Baine"] = {
366954,
},
["世界粉碎者"] = {
366955,
367050,
367051,
},
["解锁低音语理解。"] = {
366957,
},
["Pelagos and Kleia RP Heard"] = {
366958,
},
["RP Chat Bubble on Pelagos"] = {
366959,
},
["RP Chat Bubble on Tal-Inara"] = {
366961,
},
["第二位点指向已揭露"] = {
366963,
},
["自动体生成"] = {
366965,
},
["赛·拉兹的烟雾弹"] = {
366972,
},
["Builder Charge 2 [DNT]"] = {
366974,
},
["Gravid Repose Locus Used - Player [DNT]"] = {
366977,
},
["Quest UI Helper [DNT]"] = {
366981,
},
["Is Above Ground Level [DNT]"] = {
366982,
},
["[DNT] Wave Event Reset Controller Ping"] = {
366984,
},
["扎雷殁提斯传送门"] = {
366985,
366986,
366987,
366988,
366989,
366990,
366991,
},
["Is in Inner Chamber [DNT]"] = {
366993,
},
["[DNT] Pet Safety Trigger"] = {
366998,
367012,
367023,
},
["Credit - Eject"] = {
367005,
},
["Darion and Bolvar RP Heard"] = {
367008,
},
["RP Chat Bubble on Bolvar"] = {
367011,
370859,
},
["[DNT] Clones Up"] = {
367018,
},
["[DNT] Cancel Clones Up"] = {
367019,
},
["[DNT] Pet Exclusion Aura"] = {
367022,
},
["Maw Firing at Automa Cosmetic"] = {
367024,
367025,
},
["赛·拉兹的敞开箱"] = {
367026,
},
["Teleporter Tile Visual [DNT]"] = {
367028,
367033,
367034,
367035,
},
["漂亮的花冠"] = {
367029,
},
["赛·拉兹的备用外套"] = {
453927,
},
["噬渊激光传送"] = {
367038,
367039,
367040,
367044,
367045,
367046,
},
["自动体激光传送"] = {
367041,
367042,
367043,
367047,
367048,
367049,
},
["红丝绒美味"] = {
367057,
},
["Enlightened Pondering"] = {
367056,
},
["穿过奥术屏障"] = {
367072,
},
["[DNT] Around Genesis Fields"] = {
367074,
},
["原始诱捕器"] = {
367076,
},
["相位屏障"] = {
367078,
},
["崩裂震颤"] = {
367079,
367082,
367949,
368744,
368907,
368985,
368987,
369248,
},
["Change Grip Aura Stacks (Current Target) [DNT]"] = {
367101,
},
["Change Grip Aura Stacks (Self) [DNT]"] = {
367102,
388158,
389428,
},
["[DNT] Senses Sync Area Limit"] = {
367103,
},
["[DNT] Destroy All Eggs!"] = {
367116,
},
["[DNT] Carrying Eggs"] = {
367118,
},
["凡图斯符文：司垢莱克斯，无穷噬灭者"] = {
367120,
367121,
},
["凡图斯符文：道茜歌妮，堕落先知"] = {
367125,
367126,
},
["凡图斯符文：死亡万神殿原型体"] = {
367127,
367128,
},
["凡图斯符文：首席造物师利许威姆"] = {
367129,
367130,
},
["凡图斯符文：回收者黑伦度斯"] = {
367131,
367132,
},
["凡图斯符文：安度因·乌瑞恩"] = {
367133,
367134,
},
["凡图斯符文：恐惧双王"] = {
367135,
367136,
},
["[DNT] Scale Up"] = {
367138,
},
["凡图斯符文：莱葛隆"] = {
367139,
367140,
},
["Hazard Blocker Check [DNT]"] = {
367141,
387557,
388157,
389427,
391540,
397497,
},
["凡图斯符文：典狱长佐瓦尔"] = {
367142,
367143,
},
["随机落石"] = {
367146,
},
["[DNT] Summon Treasure"] = {
367149,
367396,
367452,
1284711,
},
["[DNT] Full Scale"] = {
367153,
},
["狂风指引：雷霆蜥蜴"] = {
367154,
},
["[DNT] Pollen Visual"] = {
367160,
},
["NPC Ancient Translocator Teleport Cosmetic"] = {
367164,
},
["即时演算动画：有龙！"] = {
367168,
375007,
},
["初生侍从已击败"] = {
367169,
},
["RP Scene 0025 Convo"] = {
367174,
369309,
369310,
},
["Construction Site Duration [DNT]"] = {
367182,
},
["RP Scene 0031 Convo"] = {
367183,
},
["RP Scene 0032 Convo"] = {
367184,
369057,
},
["Play Either Scene 031 or 032"] = {
367185,
},
["JZB Test Mount"] = {
367190,
},
["元尊壁垒"] = {
367193,
367194,
},
["Trapdoor Area Trigger"] = {
367195,
},
["Visual: Taunt [DNT]"] = {
367196,
},
["暗门光环"] = {
367197,
},
["不稳定的元尊圣物"] = {
367199,
},
["机若音乐家族"] = {
367203,
367204,
367205,
367207,
367208,
367209,
367210,
},
["Ping Mi"] = {
367213,
367219,
},
["Ping Fa"] = {
367216,
},
["Ping So"] = {
367218,
},
["不稳定的幻磷"] = {
367221,
},
["携带圣光"] = {
367223,
},
["回响折磨"] = {
367228,
},
["净化耀光"] = {
367229,
},
["Ping Watch Buff"] = {
367232,
},
["Add Aura Stacks - Progenitor Power + 90 (DNT)"] = {
367233,
},
["Channel: Look Through Right Eye [DNT]"] = {
367234,
},
["Aura: Dirt Climber's Gear [DNT]"] = {
367235,
371800,
},
["便携式药水背包"] = {
367237,
},
["Summon [DNT]"] = {
367239,
367525,
401028,
425158,
463221,
1214061,
1234854,
1269359,
1279085,
},
["Set Floor Layout P3"] = {
367240,
},
["永恒者的挽歌"] = {
369438,
369439,
369544,
},
["破损的结界"] = {
367247,
},
["Ping Creatures [DNT]"] = {
367249,
},
["翠绿聚光灯"] = {
367250,
},
["微缩试炼"] = {
367252,
},
["高耸试炼"] = {
367253,
},
["巨大的元尊圣物"] = {
367274,
},
["致残幻磷"] = {
367276,
},
["受污染的元尊圣物"] = {
367277,
},
["致衰幻磷"] = {
367279,
},
["P2 Health Trigger"] = {
367280,
367282,
434735,
434976,
},
["P3 Health Trigger"] = {
367281,
367287,
434984,
434985,
},
["清除所有艾泽拉斯之血"] = {
367284,
},
["[DNT] Place Eggs Visual"] = {
367291,
},
["Sheep Soul"] = {
367295,
},
["Bat Soul"] = {
367296,
},
["捐献：狩猎补给箱"] = {
367300,
},
["平原狩猎补给"] = {
367301,
},
["Quest Complete: Climb (Dirt) (JDA)"] = {
367302,
},
["Overload Cache"] = {
367305,
367334,
367335,
},
["Play Movie: [ARF] Anduin Raid Finale"] = {
367306,
},
["造物师的巧思"] = {
368937,
},
["播放典狱长结局"] = {
367308,
},
["Play RTC/Movie: [JPS] Jailer Raid Intro"] = {
367309,
},
["闪光轰炸"] = {
367310,
367312,
367313,
},
["[DNT] Abandon - Questgiver Returns"] = {
367311,
},
["元螺原型"] = {
367315,
},
["野生的步行者"] = {
367317,
367338,
367385,
},
["过载钉刺"] = {
367318,
},
["被舔过"] = {
367322,
367339,
},
["回响装饰"] = {
367324,
},
["灿烂爆击"] = {
367327,
},
["硬壳弹射"] = {
367329,
},
["吟唱家族"] = {
367331,
},
["积极学习"] = {
367332,
367425,
},
["迷你原生锻炉"] = {
368723,
368726,
},
["适应性子程序"] = {
367342,
367343,
},
["强劲跳跃"] = {
367346,
418315,
},
["[DND] Upgrades - Talent - Glyphic 2 - Keep More Buffs - Rank 3"] = {
367348,
},
["成就宝珠"] = {
367359,
},
["Kill Credit: Archives Rescued"] = {
367360,
},
["Climb: Progression Aura [DNT]"] = {
367362,
},
["Reforging"] = {
367365,
367366,
367367,
},
["[DNT] Nest Hit Ground Validate"] = {
367368,
},
["[DNT] Summon Bees"] = {
367373,
},
["Ride Orb (DNT)"] = {
367378,
},
["鬼灵元狼雕文"] = {
367387,
},
["鬼灵狡狐雕文"] = {
367391,
},
["Rune of Damnation Achievement Visual"] = {
367401,
},
["Is On Summit [DNT]"] = {
367402,
},
["消极学习"] = {
367403,
367423,
},
["成就收集"] = {
367404,
},
["钠盐燃烧"] = {
367406,
},
["损坏护甲"] = {
367413,
368171,
368174,
368219,
},
["[DNT] Boss Emote - Controller Siphoning Power"] = {
367417,
},
["Channel: Push Water Current [DNT]"] = {
367419,
377530,
},
["统御仪式"] = {
367432,
367437,
},
["[DNT] Kicked the Hornet's Nest"] = {
367434,
},
["[DNT] Set to Has Kicked Record"] = {
367435,
},
["[DNT] Cancel Kicked the Hornet's Nest"] = {
367436,
},
["Conversation - Suramar Incubus"] = {
367439,
},
["[DNT] Complete Tracking Quest"] = {
367441,
376589,
376590,
376591,
376594,
376649,
376651,
376652,
376653,
376654,
384716,
392156,
392588,
396185,
398639,
398644,
398648,
398662,
398670,
398674,
399758,
400048,
408118,
408135,
408329,
420057,
426353,
443002,
1225776,
},
["[DNT] Summon Nest"] = {
367442,
},
["Conversation - Azsuna Incubus"] = {
367443,
},
["Conversation - Highmountain Incubus"] = {
367444,
},
["Conversation - Stormheim Incubus"] = {
367445,
},
["Conversation - Val'sharah Incubus"] = {
367448,
},
["最小化"] = {
367453,
367497,
},
["蜂卵"] = {
367454,
},
["灿烂精通"] = {
367455,
},
["波可波克最小化"] = {
367456,
},
["灿烂全能"] = {
367457,
},
["灿烂急速"] = {
367458,
},
["压扁的蛋"] = {
367459,
},
["孵化黄蜂"] = {
367460,
},
["取消最小化"] = {
367461,
},
["[DNT] Nest Summon Gone Tracker"] = {
367462,
},
["[DNT] Summon Devourers"] = {
367463,
},
["正面"] = {
367466,
},
["背面"] = {
367467,
},
["防御者的扩散器"] = {
367471,
},
["波可波克能量槽"] = {
367474,
367475,
},
["Re"] = {
367477,
},
["[DNT] Do"] = {
367478,
},
["[DNT] Re"] = {
367479,
},
["[DNT] Mi"] = {
367480,
},
["血腥啃噬"] = {
367481,
384136,
396654,
},
["[DNT] Fa"] = {
367482,
},
["[DNT] Sparkle  Rune"] = {
367483,
},
["恶毒爪击"] = {
367484,
367485,
384150,
},
["La"] = {
367487,
},
["Mi"] = {
367490,
},
["Ti"] = {
367491,
},
["Do"] = {
367492,
},
["Fa"] = {
367493,
},
["席卡尔引雷针"] = {
367498,
},
["音节回忆"] = {
367499,
},
["狰狞蔑笑"] = {
367500,
400386,
1214680,
},
["[DNT] Locks Visual"] = {
367501,
},
["稳固冲击"] = {
367502,
367522,
},
["凌光爆裂"] = {
367508,
},
["遮掩面容"] = {
367512,
367572,
371446,
},
["供应受限"] = {
367513,
},
["调查货物"] = {
367514,
},
["移除药水叠加"] = {
367515,
},
["Ping Creatures 2 [DNT]"] = {
367520,
},
["白骨箭"] = {
367521,
382621,
472072,
},
["难以承受之力"] = {
367523,
},
["掮灵生成"] = {
367524,
368400,
471194,
},
["屠戮者飞弹"] = {
367527,
},
["转移生命护盾"] = {
367530,
368383,
368903,
},
["大型裂隙虹吸"] = {
367532,
},
["司垢莱克斯出现"] = {
367533,
},
["裂隙虹吸"] = {
367534,
},
["Skitter Cosmetic"] = {
367535,
},
["提取器激活"] = {
367536,
},
["摧毁渊誓者"] = {
367537,
367538,
367654,
},
["[DNT] Cancel all Rune Auras"] = {
367550,
},
["正在回忆"] = {
367551,
},
["[DNT] Complete Puzzle Tracking Quest"] = {
367552,
},
["最佳核心温度"] = {
367555,
},
["Dragonhawk Soul"] = {
367558,
},
["Elekk Soul"] = {
367559,
},
["Tallstrider Soul"] = {
367560,
},
["Pig Soul"] = {
367562,
},
["[DNT] Screechflight Beam Channeling"] = {
367564,
},
["火线作战"] = {
367570,
},
["源生壁垒"] = {
367573,
},
["战斗者监测玩家"] = {
367580,
367581,
},
["腐朽环境"] = {
367584,
},
["龙银拳套"] = {
367595,
},
["龙银短刀"] = {
367596,
},
["龙银短剑"] = {
367597,
},
["龙银大锤"] = {
367598,
},
["龙银之剑"] = {
367599,
},
["龙银之斧"] = {
367600,
},
["探险者的板甲护腕"] = {
367609,
},
["探险者的板甲长靴"] = {
367610,
},
["探险者的专家级护腰"] = {
367611,
},
["同盟伴侣护腕"] = {
395965,
396174,
},
["震怒免罚战靴"] = {
371841,
},
["炉心护盾"] = {
372032,
},
["[DNT] Check for Senses Sync Already Up"] = {
367635,
},
["{DNT} Cancel Senses Sync Aura"] = {
367636,
},
["清除迅捷之羽"] = {
367639,
367640,
},
["Trigger P1 A Broadcast [DNT]"] = {
367641,
},
["统御具象"] = {
367642,
},
["Trigger P1 B Broadcast [DNT]"] = {
367644,
},
["Trigger P2 A Broadcast [DNT]"] = {
367645,
},
["Trigger P2 B Broadcast [DNT]"] = {
367646,
},
["Trigger P3 A Broadcast [DNT]"] = {
367647,
},
["Trigger P3 B Broadcast [DNT]"] = {
367648,
},
["Trigger P3 C Broadcast [DNT]"] = {
367649,
},
["Trigger P3 D Broadcast [DNT]"] = {
367650,
},
["幸存者的坚韧"] = {
367651,
},
["[DNT] Pylon Activation Credit"] = {
367653,
},
["吸引光线"] = {
367658,
},
["Visual: Disappear [DNT]"] = {
367667,
},
["Visual: Time Ending [DNT]"] = {
367668,
},
["具现法则"] = {
367669,
},
["心契元狼"] = {
367704,
},
["Flight Path Backup [DNT]"] = {
367677,
},
["元袋熊冲撞"] = {
367687,
367689,
},
["艾泽拉斯生命监视器"] = {
367683,
},
["艾泽拉斯生命触发"] = {
367685,
},
["[DNT] Afterlife Core Spawn"] = {
367690,
367691,
},
["结构图重整：心契元狼"] = {
367703,
},
["熔魂之巅"] = {
367706,
},
["霜火合金"] = {
367712,
},
["Key"] = {
367715,
},
["元狼猛击"] = {
367726,
},
["加上黑石骑甲"] = {
367725,
367727,
},
["死亡之翼追随者：强制反应"] = {
367730,
},
["[DNT] Teleport Out of Vessel Chamber"] = {
367731,
},
["元鹰智慧"] = {
367734,
},
["Hum A [DNT]"] = {
367736,
},
["Hum B [DNT]"] = {
367737,
},
["Hum C [DNT]"] = {
367738,
},
["导盲狨猴"] = {
367743,
},
["Open Window: Explorers - Cataloger's Camp [DNT]"] = {
367744,
},
["Camera: UI Widget + Progression [DNT]"] = {
367745,
448447,
},
["拍摄"] = {
367749,
},
["[DNT] Invis"] = {
367757,
},
["[DNT] See Ball"] = {
367758,
},
["宇宙翼击"] = {
367761,
367762,
},
["[DNT] Create Item"] = {
367766,
418601,
418764,
418765,
418766,
422645,
422650,
422657,
422658,
422660,
422661,
422662,
422664,
451915,
1221554,
1284749,
},
["[DNT] Destroy Item"] = {
367767,
397517,
413098,
432328,
433267,
462975,
},
["剥离之魂"] = {
367769,
},
["Mirror Image Spawn (Ignore Phase Shift, Ghost Cosmetics)"] = {
367772,
},
["取消失落之魂"] = {
367774,
},
["宇宙地质构造"] = {
367779,
367780,
367781,
},
["Hidden Cooldown for Glimmer of Satisfaction [DNT]"] = {
367782,
},
["Award Glimmer of Satisfaction [DNT]"] = {
367783,
},
["更换胶卷"] = {
367786,
},
["Shoo Pest [NYI]"] = {
367789,
},
["[DNT] Armored Dog Dissolve In"] = {
367790,
},
["摄影配件升级"] = {
367791,
},
["快拔胶卷套"] = {
367793,
},
["好运石"] = {
367794,
},
["[DNT] Summon: Aethas"] = {
367806,
367845,
367856,
},
["[DNT] Ping Summons - SE"] = {
367809,
367810,
367812,
},
["[DNT] Maintain Summons: Aethas - SE"] = {
367811,
},
["Under Construction - Preview Visual (JDA)"] = {
367814,
},
["[DNT] Cancel Summons"] = {
368876,
368882,
407722,
414736,
414737,
414738,
},
["RP Scene 009 Trash Event Started Convo"] = {
367817,
},
["[DNT] Ping Ward - SE"] = {
367818,
},
["Generic Interact Gold Alpha"] = {
367820,
},
["[DNT] Activating Ward"] = {
367821,
},
["[DNT] Summon: Rommath"] = {
367822,
367846,
367857,
},
["[DNT] Maintain Summons: Rommath - SE"] = {
367823,
},
["RP Scene 009 Trash Event Ended Convo"] = {
367825,
},
["议会杂兵房清理"] = {
367827,
367828,
},
["Waterfall Splash [DNT]"] = {
367833,
385692,
385821,
385826,
386155,
391697,
391702,
391703,
391704,
391706,
},
["Elder Ara Leaves ZM [DNT]"] = {
367834,
},
["黑伦度斯"] = {
367837,
},
["Visual: Reading [DNT]"] = {
367839,
1221514,
1251894,
},
["[DNT] Ping Summons - SW"] = {
367842,
367843,
367844,
},
["[DNT] Maintain Summons: Rommath - SW"] = {
367847,
},
["[DNT] Maintain Summons: Aethas - SW"] = {
367848,
},
["[DNT] Ping Ward - SW"] = {
367850,
},
["[DNT] Ping Summons - N"] = {
367853,
367854,
367855,
},
["[DNT] Maintain Summons: Rommath - N"] = {
367858,
},
["[DNT] Maintain Summons: Aethas - N"] = {
367859,
},
["稳定的元素"] = {
367861,
},
["[DNT] Ping Ward - N"] = {
367862,
},
["[DNT] On Abandon"] = {
373028,
374652,
396912,
1241510,
1241890,
1242099,
1244612,
1281380,
},
["扎雷殁提斯附加材料"] = {
367878,
},
["[DNT] Side 10 - Pt 1 - Ping Wave Controller"] = {
367899,
},
["天神灌注"] = {
1241059,
},
["Restabilized Area (DNT)"] = {
367908,
},
["共振狂怒"] = {
367910,
},
["共振纱网"] = {
367911,
},
["共振甲壳"] = {
367912,
},
["共振粘液"] = {
367913,
},
["共振愈合"] = {
367914,
},
["召唤腐朽"] = {
367919,
367920,
},
["严酷星蚀"] = {
368645,
369294,
},
["残迹的绝望"] = {
368690,
},
["扭曲裁决"] = {
369046,
369067,
369071,
369097,
369163,
369165,
369183,
},
["[DNT] Frisson Fight"] = {
367956,
},
["恩护"] = {
367959,
},
["[DNT] Trigger Berserk"] = {
367964,
},
["Untamed Verdure Treasure 01 [DNT]"] = {
367969,
},
["惊异沙丘"] = {
367972,
},
["超控安保措施"] = {
367982,
},
["安保超控"] = {
367984,
},
["[DNT] On Complete Cover"] = {
367997,
368181,
},
["[DNT] Place Unpowered Keystone Sound"] = {
368008,
},
["Jailer Intro Complete Quest"] = {
368009,
},
["Jailer Finale Complete Quest"] = {
368010,
},
["Anduin Finale Complete Quest"] = {
368011,
},
["臃肿腐化池"] = {
368014,
},
["惩戒地雷击倒"] = {
368017,
},
["Summon Vombata"] = {
368018,
368073,
},
["动能共振"] = {
368024,
368062,
},
["碎裂共振"] = {
368061,
368441,
},
["Pocopoc Ride Vehicle"] = {
368026,
},
["共振"] = {
368027,
395510,
395512,
466128,
1217275,
1217460,
1218238,
},
["Despawn Summoned Vehicle"] = {
368028,
},
["蹦跳的元蟾"] = {
368030,
},
["维型圣物"] = {
368040,
},
["[DNT] Ping Console"] = {
368041,
},
["幼嗣卵囊"] = {
368042,
368043,
368044,
},
["感染脓疱"] = {
368045,
},
["宇宙之网"] = {
368047,
},
["沃型圣物"] = {
368049,
},
["尤型圣物"] = {
368053,
},
["[DNT] Console A"] = {
368055,
},
["[DNT] Console B"] = {
368056,
},
["[DNT] Console C"] = {
368057,
},
["[DNT] Console D"] = {
368058,
},
["[DNT] Console E"] = {
368059,
},
["构筑自动体"] = {
368064,
368160,
},
["构筑维型自动体"] = {
368065,
},
["构筑尤型自动体"] = {
368066,
},
["构筑沃型自动体"] = {
368067,
},
["菲历姆的样品容器"] = {
368068,
},
["恩护或湮灭"] = {
368072,
},
["劳累咆哮"] = {
368085,
},
["菲历姆的样本容器"] = {
368086,
368088,
368107,
368108,
368109,
368110,
368111,
368112,
368113,
368114,
368116,
368118,
},
["Play RTC: Traitors! [DNT]"] = {
368102,
},
["Play RTC: Firing Squad [DNT]"] = {
368119,
},
["Kill Credit / Teleport for Firing Squad [DNT]"] = {
368120,
},
["[DNT] Orb Visual"] = {
368122,
386913,
389589,
1233624,
},
["Quest Complete: Camera (JDA)"] = {
368123,
},
["Kill Credit / Teleport for Exploding Through [DNT]"] = {
368131,
},
["[DNT] Ping Wave Controller - W1 Start Ping"] = {
368132,
},
["Play RTC: Exploding Through [DNT]"] = {
368133,
},
["持续召唤：失落的维京人：召唤维京人"] = {
368135,
},
["[DNT] Ping Wave Controller - Side 10 - Wave Reset Ping"] = {
368137,
},
["[DNT] Side 10 - Pt 2 - Ping Wave Controller"] = {
368138,
},
["Bow Aura"] = {
368139,
},
["[DNT] Ping Wave Controller - W2 Start Ping"] = {
368140,
},
["[DNT] Beetle Enhancement"] = {
368141,
},
["[DNT] Side 10 - Pt 3 - Ping Wave Controller"] = {
368142,
},
["[DNT] Ping Wave Controller - W3 Start Ping"] = {
368143,
},
["[DNT] Ongoing Wave Aura"] = {
368144,
},
["Play RTC: Schnottz So Fast [DNT]"] = {
368148,
},
["Play RTC: Tailgunner! [DNT]"] = {
368150,
},
["[DNT] Ping Wave Controller - W3 Complete Ping"] = {
368151,
},
["[DNT] Reset Teleport"] = {
368152,
},
["Tailgunner! Plane Section [DNT]"] = {
368154,
},
["粘稠毒液"] = {
368191,
},
["[DNT] Finish Line"] = {
368164,
},
["[DNT] Summon Chest Cover"] = {
368165,
406424,
},
["充能弹幕"] = {
368166,
368167,
368168,
},
["防御无人机"] = {
368170,
},
["检查药水"] = {
368173,
},
["防御扫击"] = {
368177,
},
["[DNT] Racing Bell"] = {
368179,
},
["[DNT] Conditioned Vis"] = {
368185,
},
["Play RTC: Fall of Neferset City [DNT]"] = {
368189,
},
["Teleport for Fall of Neferset City [DNT]"] = {
368190,
},
["Play RTC: Harrison Jones and the Temple of Uldum [DNT]"] = {
368201,
},
["Teleport for Harrison Jones and the Temple of Uldum [DNT]"] = {
368202,
},
["丢失护甲"] = {
368204,
},
["蛋击！"] = {
368214,
},
["[DNT] Goodbye"] = {
368217,
},
["消灭扭曲的噬界者"] = {
368222,
368227,
},
["套装：大德鲁伊的梦魇树皮"] = {
1218925,
},
["召唤圣物"] = {
368237,
368628,
369305,
1231344,
1231345,
},
["Locked"] = {
368242,
},
["碎裂残片"] = {
368246,
368247,
369803,
},
["[DNT] Ceremony"] = {
368252,
368266,
375610,
},
["[DNT] Cancel Ceremony"] = {
368254,
},
["超速核心"] = {
368255,
},
["永恒超速"] = {
368257,
368529,
369266,
},
["添加皇冠"] = {
368258,
},
["[DNT] Waiting for Ch 01 RP to end"] = {
368269,
},
["[DNT] Screechflight Egg Omni-Channeling"] = {
368271,
},
["召唤并维护豺狼人君主，未骑乘"] = {
368274,
},
["联结愈疗"] = {
368275,
},
["一蒲式耳的神秘水果"] = {
368281,
368284,
368290,
368291,
368300,
368302,
},
["召唤豺狼人君主，未骑乘"] = {
368279,
},
["剧毒陷阱"] = {
368286,
368287,
368296,
372558,
372562,
432152,
432153,
448543,
1286728,
1286731,
},
["鳞长薇莉迪亚对话"] = {
368293,
},
["充能的哨兵"] = {
368295,
},
["召唤豺狼人君主，骑乘"] = {
368303,
},
["召唤并维护豺狼人君主，骑乘"] = {
368304,
},
["激活炸蛋"] = {
368309,
368311,
368795,
},
["[DNT] Cancel Q5 Convos"] = {
368310,
},
["[DNT] Mark Complete"] = {
368313,
430502,
},
["托诺就在附近"] = {
368317,
},
["召唤托诺"] = {
368318,
},
["Vine-Choked Protector Ping (DNT)"] = {
368319,
},
["轻度酸液池"] = {
368321,
},
["歌曲音符"] = {
368323,
},
["召唤并维护骑乘软泥怪"] = {
368330,
},
["召唤骑乘软泥怪"] = {
368331,
},
["Anduin Achievement Spawn Cosmetics"] = {
368333,
},
["挥之不去的回忆"] = {
368335,
},
["[DNT] Wombat Enhancement"] = {
368336,
},
["[DNT] Snail Enhancement"] = {
368337,
},
["[DNT] Elemental Enhancement"] = {
368338,
},
["[DNT] Spider Enhancement"] = {
368339,
},
["纱网缠结"] = {
368340,
},
["地质元素愈合"] = {
368342,
},
["寻找威胁"] = {
368344,
368345,
},
["欧米茄铭文"] = {
368346,
368347,
368348,
368349,
368352,
368353,
368354,
368358,
},
["欧米茄引爆"] = {
368355,
368357,
368359,
368360,
},
["Set Floor Layout Open"] = {
368367,
},
["[DNT] Inside Decloaker Area"] = {
368369,
},
["[DNT] Grunt Glitch"] = {
368372,
},
["噬灭饥渴"] = {
368373,
},
["已元素灌注"] = {
368380,
400655,
400656,
},
["[DNT] Ability 00 - Periodic"] = {
368382,
373142,
375432,
375537,
377784,
378045,
378135,
378931,
},
["Cancel P2 Health Trigger"] = {
368384,
},
["Cancel P3 Health Trigger"] = {
368385,
},
["圣泉仪式开始"] = {
368390,
},
["圣泉仪式完成"] = {
368391,
},
["大发脾气"] = {
368396,
368416,
368477,
},
["刺破打击"] = {
368402,
},
["[DND] Spawn Visual State 00"] = {
368404,
373134,
374962,
375498,
},
["投掷蜂蜜"] = {
368411,
},
["掷鱼"] = {
368413,
},
["投掷肉类"] = {
368414,
384415,
384416,
},
["投掷布块"] = {
368417,
},
["[DNT] Proc On Combat"] = {
368419,
373136,
374981,
375534,
377775,
378044,
378133,
378930,
},
["投掷元肉"] = {
368421,
},
["投掷派"] = {
368422,
},
["投掷瓜果"] = {
368425,
},
["[DND] Area Trigger Visual"] = {
368426,
373132,
373890,
},
["[DNT] Turn Valve Sound"] = {
368427,
},
["恢复资源"] = {
368436,
368438,
},
["宇宙潮汐"] = {
368440,
368446,
368447,
368448,
368449,
},
["仪式灌注"] = {
368442,
},
["护卫壁垒"] = {
368457,
368458,
},
["护卫突袭"] = {
368459,
},
["Q4 Start RP Conversation [DNT]"] = {
368479,
},
["[DNT] Proc On Death"] = {
368480,
373175,
374977,
375524,
377777,
378050,
378138,
378936,
},
["Cosmetic - Channel"] = {
368481,
},
["[DNT] Proc On Death Effect"] = {
368482,
373176,
374983,
375527,
376416,
376423,
376424,
376425,
377792,
378052,
378140,
378942,
},
["Jaina Destroy Vanguard"] = {
368490,
},
["元鹰召唤"] = {
368502,
368504,
},
["[DNT] Spell Ping - Lure Matriarch Conversation Over"] = {
368508,
},
["蛰刺乱舞"] = {
368522,
},
["召唤工蜂"] = {
368528,
368763,
},
["萨尔摧毁先锋"] = {
368533,
},
["希尔瓦娜斯摧毁先锋"] = {
368534,
},
["乌瑟尔摧毁先锋"] = {
368536,
},
["伯瓦尔摧毁先锋"] = {
368538,
},
["解散骑乘软泥怪"] = {
368554,
},
["[DNT] Unleashed"] = {
368555,
},
["Generic RP Spell"] = {
368556,
368762,
369082,
369083,
369095,
369096,
369206,
369209,
369211,
369213,
369246,
369249,
369250,
369251,
369311,
369312,
369447,
369450,
369676,
369678,
369692,
},
["提供密文"] = {
368557,
368558,
},
["黑暗轰炸"] = {
368568,
},
["让玩家和君主登上载具"] = {
368571,
},
["吞噬螺旋"] = {
368572,
368608,
368617,
},
["[DNT] Complete Teleport"] = {
368574,
},
["普通小怪技能"] = {
368576,
},
["[DNT] Changed Color"] = {
368577,
368578,
368579,
},
["放弃骑乘软泥任务"] = {
368581,
},
["[DNT] Kick Ready"] = {
368586,
368594,
},
["狂乱吞噬者之咬"] = {
368587,
},
["[DNT] Hold Tight Ready"] = {
368595,
},
["[DNT] Command Ready"] = {
368596,
},
["[DNT] Pull the Reins Ready"] = {
368597,
},
["[DNT] Reins Ready"] = {
368598,
},
["渊誓干涉者"] = {
368600,
},
["掠行的啮咬者"] = {
368602,
},
["[DNT] Side 10 - Matriarch Lure Convo Over"] = {
368603,
},
["中度酸液池"] = {
368604,
},
["高度酸液池"] = {
368605,
},
["[DNT] Side 10 - Abandon Event"] = {
368609,
},
["Owen Debug"] = {
368611,
},
["抓紧了！"] = {
368614,
},
["[DND] Ride Vehicle Immunities"] = {
368618,
},
["初诞者的恩典"] = {
368622,
},
["[DNT] Kill Credit: Incense Placed"] = {
368625,
},
["[DNT] Tracking Aura"] = {
368629,
374423,
},
["[DNT] Burning Incense"] = {
368630,
},
["震击外观"] = {
368631,
390265,
390266,
},
["最初符文"] = {
368635,
},
["第二符文"] = {
368636,
},
["第三符文"] = {
368637,
},
["第四符文"] = {
368638,
368639,
},
["最终符文"] = {
368641,
368642,
},
["将豺狼人君主上交"] = {
368680,
},
["幻磷"] = {
368682,
368683,
369502,
},
["神圣号令赐福"] = {
369185,
},
["收割希望赐福"] = {
368695,
368701,
},
["志在必得赐福"] = {
369186,
369187,
369188,
},
["末日赐福"] = {
369196,
},
["[DNT] Cover Events"] = {
368719,
1293821,
1298529,
1302349,
1312660,
},
["[DNT] Loot Yugosa's Horn Signet"] = {
368721,
},
["[DNT] Congress Begun"] = {
368728,
},
["[DNT] Cancel Congress"] = {
368729,
369494,
},
["[DNT] Congress Continued"] = {
368733,
},
["沸腾怒意"] = {
1270547,
},
["谐波对接"] = {
368738,
},
["旋律对接"] = {
368740,
},
["共振倾泻"] = {
368754,
368884,
},
["抑制容器"] = {
368749,
368870,
},
["Cornered Credit"] = {
368761,
},
["[DNT] Quest Started"] = {
368769,
368770,
422462,
},
["[DNT] Cancel All Summons"] = {
368773,
407545,
},
["OMS [DNT]"] = {
368778,
},
["失约"] = {
368798,
462609,
1311694,
},
["[DNT] Block Test Phys/Melee"] = {
368799,
},
["Speakeasy Exclusion Aura"] = {
368803,
},
["Cancel Summon: Magical Runestag Construct (taxi)"] = {
368805,
},
["[DNT] Clear Auras on Transition"] = {
368817,
},
["坍缩微尘"] = {
368818,
368819,
},
["Mailroom / Market RP Visibility Aura [DNT]"] = {
368825,
},
["[DNT] DC Formed"] = {
368829,
369243,
369244,
},
["翅大力沉"] = {
368838,
},
["安眠"] = {
368841,
415854,
},
["解脱协议"] = {
368846,
},
["光滑冰面"] = {
368849,
},
["Weapon Cosmetic"] = {
368851,
},
["Ping Children"] = {
368852,
},
["Dialogue - Decay Warning"] = {
368862,
},
["[DNT] Shield of Faith"] = {
368864,
},
["[DNT] Cancel Choking Gas"] = {
368869,
},
["采集纯净的样本"] = {
368874,
368875,
},
["[DNT] Periodic Drop"] = {
368888,
},
["外壳变身"] = {
368895,
},
["[DNT] Periodic Shadowbolt"] = {
368898,
},
["[DNT] On Final Boss"] = {
368902,
},
["轰鸣器炸弹"] = {
368906,
},
["[DNT] Tuskarr Wear Glasses"] = {
368916,
},
["Set Floor Layout P2 [DNT]"] = {
368919,
},
["Altered Form [DNT]"] = {
368922,
},
["Opening Trapdoor Warning [DNT]"] = {
368923,
},
["Boss Despawn Aura [DNT]"] = {
368926,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath"] = {
368927,
},
["豺狼人伏击效果"] = {
368935,
},
["无尽符文华尔兹充能"] = {
368938,
},
["打破封印"] = {
368944,
368945,
368946,
368947,
368949,
392420,
},
["[DNT] Pickup Area Trigger"] = {
368953,
},
["碎地者炸弹"] = {
368955,
},
["不稳定的炸弹"] = {
368957,
368969,
},
["炸弹引爆"] = {
370131,
},
["炸弹暴露"] = {
368961,
},
["骑乘君主"] = {
368974,
},
["召唤骑乘软泥怪君主"] = {
368975,
},
["取消意志之力"] = {
368978,
},
["强迫玩家放弃载具"] = {
368979,
},
["Anduin Progression Aura"] = {
368992,
369317,
369885,
},
["Anduin Progression Trigger"] = {
368993,
},
["召唤阿雅珊兹"] = {
369007,
},
["召唤阿鲁丝"] = {
369009,
369010,
},
["收集鱼"] = {
369014,
372237,
},
["参加盛宴"] = {
369015,
},
["[DNT] Splash"] = {
369021,
369023,
369024,
375860,
392952,
},
["加热引擎"] = {
369026,
},
["[DNT] Absorb"] = {
369030,
},
["海象人大餐"] = {
369032,
},
["副首领"] = {
369037,
},
["[TBD] Shield Removal"] = {
369040,
},
["[DNT] Ping Alluss"] = {
369047,
369126,
},
["搜寻火焰"] = {
369048,
369049,
369053,
},
["灼热轰击"] = {
369061,
369062,
},
["Dialogue - Decay Okay Now"] = {
369065,
},
["[DNT] Despawn Walk of Faith"] = {
369085,
},
["[DNT] Walk of Faith"] = {
369086,
369469,
},
["[DNT] Collect Pure Sample"] = {
369092,
},
["Set Health (Random 40%-60%)"] = {
369109,
},
["不稳定的灰烬"] = {
369198,
408447,
},
["召唤蝙蝠骑士"] = {
369111,
369112,
},
["[DNT] Called"] = {
369113,
},
["Cosmetic - Target"] = {
369127,
},
["命运之风"] = {
369130,
369139,
369155,
},
["Aura Test [DNT]"] = {
369136,
},
["Convo Starter [DNT]"] = {
373622,
},
["大地屏障"] = {
407097,
407098,
},
["神秘的声音"] = {
369152,
369153,
369154,
},
["[DNT] Final"] = {
369172,
},
["[DNT] Teleport Check"] = {
369173,
375100,
417265,
434234,
437209,
457449,
1231794,
1282068,
},
["[DNT] Flight Over"] = {
369174,
375219,
},
["转化守护者"] = {
369179,
},
["调试旗帜"] = {
369192,
},
["Dragonflight (Temp)"] = {
369195,
},
["传送至拜荒者的未来时间线"] = {
369203,
},
["裂星射线"] = {
369208,
369210,
370132,
},
["Azeroth Starter Aura (DNT)"] = {
369231,
},
["Rain - Light"] = {
369237,
},
["绝命怒火"] = {
369241,
},
["Broker City Intro RP Conversation [DNT]"] = {
369252,
},
["攻城劲弩"] = {
369257,
369261,
369265,
369267,
369269,
407585,
412340,
412341,
412342,
412343,
},
["被污染的圣物"] = {
369258,
},
["携带劲弩弹药"] = {
369262,
409375,
},
["Renown Level Up"] = {
369270,
},
["强制装备豺狼人长矛"] = {
369274,
},
["[TEST] Summon Test Vehicle Pt. 1"] = {
369275,
},
["[TEST] Summon Test Vehicle Pt. 2"] = {
369276,
},
["Wicked Star"] = {
369280,
},
["[DNT] Bronze Dragon Return Home START Aura"] = {
369281,
},
["召唤青铜龙法术UI"] = {
369283,
},
["召唤青铜龙，重置"] = {
369284,
},
["Bronze Dragon End Aura - Return Home START Aura"] = {
369290,
},
["豺狼人伏击第2部分"] = {
369295,
},
["黑曜影翼龙"] = {
369296,
},
["骑我"] = {
369313,
369314,
},
["Summon Bronze Dragon, Reset Auras"] = {
369319,
},
["克隆绵羊"] = {
369320,
382471,
},
["黑曜石烈焰"] = {
369332,
},
["绵羊边界"] = {
369333,
383172,
},
["动画：坐骑飞行动画=跑"] = {
369334,
},
["困难地形"] = {
369336,
369337,
},
["时空安保气泡"] = {
369342,
},
["几乎冻结"] = {
369343,
},
["Ping Sheep for Finish"] = {
369344,
},
["[DNT] Temporal Destabilizing Beam"] = {
369345,
383521,
},
["唤醒灵魂"] = {
369346,
},
["召唤并维护木桶"] = {
369355,
},
["解散木桶"] = {
369356,
},
["[DNT] Ghostly Effect"] = {
369357,
},
["召唤好孩子"] = {
369360,
373763,
},
["时间拉扯完成"] = {
369361,
373315,
},
["从时空气泡中拉扯"] = {
369362,
},
["困于岩石"] = {
369366,
},
["Anduin Kneel Pose [DNT]"] = {
369367,
},
["岩石喷发"] = {
377394,
387045,
1283887,
1283889,
},
["离开时空气泡"] = {
369369,
},
["残留的流亡者遮罩"] = {
369380,
},
["JAG Test Spell"] = {
369384,
},
["Channel: Work With Hammer [DNT]"] = {
369391,
376714,
},
["欧恩哈拉之风"] = {
369392,
1215021,
},
["化身风暴"] = {
369394,
},
["Channel: Lava Ball (With Pool) [DNT]"] = {
369395,
},
["大地结界"] = {
375273,
375276,
},
["重责在身"] = {
369402,
},
["藏宝图：欧恩哈拉平原"] = {
379035,
},
["[DNT] LOS Plane"] = {
369413,
},
["猎人栖地"] = {
369414,
},
["缓时水晶"] = {
369436,
},
["并肩作战"] = {
369452,
369453,
369454,
},
["Low Health Warning for Living Flame [DNT]"] = {
369460,
369461,
},
["[DNT] Water Spout"] = {
369462,
1213440,
},
["[DNT] Kill Credit - Tart Purchased"] = {
369467,
},
["[DNT] Conversation Start Spell"] = {
369468,
1293594,
1293666,
1293667,
1293668,
1293669,
},
["塑造大地"] = {
369470,
369471,
},
["[DNT] Display Aura Spell - Wish Luck"] = {
369472,
},
["碎石伪装"] = {
369473,
},
["[DNT] Non Display Aura Spell"] = {
369474,
},
["[DNT] Combo Spell - Kill Credit Sootscale + Talk to Nora"] = {
369475,
},
["安但丁传送，重置"] = {
369479,
},
["Andante Taxi, Reset - No Teleport"] = {
369482,
},
["[DNT] Left Walk of Faith"] = {
369485,
},
["反仪式等级裂解"] = {
369486,
},
["裂解之龙"] = {
369487,
},
["召唤安但丁传送第2部分"] = {
369489,
},
["召唤安但丁传送第1部分"] = {
369490,
},
["离开坐骑并取消所有变形"] = {
369493,
1246763,
},
["火焰吐息灌注"] = {
369495,
},
["乌鳞营"] = {
369498,
},
["Cosmetic - Chef's Hat visual for Tuskarr"] = {
369507,
},
["攀岩者紧急降落伞"] = {
369509,
},
["Channel: Wind to Target [DNT]"] = {
369510,
374236,
374239,
374307,
385946,
426126,
},
["商队生命"] = {
369513,
369522,
},
["召唤黑色巨龙"] = {
369515,
369669,
},
["符文控制"] = {
369517,
369518,
},
["打磨武器"] = {
369521,
},
["Climber's Emergency Parachute [DNT]"] = {
369527,
},
["Energy Form"] = {
369540,
},
["[DNT] Totem Visuals"] = {
369542,
},
["祭坛魔法"] = {
369545,
},
["Sparring Aura: Attack1H/CombatAbility1HBig01 [DNT]"] = {
369547,
},
["添加大厨的帽子"] = {
369551,
},
["黑爪标记"] = {
369552,
369553,
369559,
},
["Sparring Aura: Attack1H [DNT]"] = {
369555,
369588,
1242739,
},
["库洛格·恐怖图腾嘲讽场景"] = {
369556,
},
["黑爪刺客"] = {
369557,
},
["Cancel Beckon Trigger Conversation"] = {
369558,
},
["Conversation Aura: Talk/Question/Flex/Salute [DNT]"] = {
369560,
},
["在雷裂冲击坑观看仪式"] = {
369561,
},
["CombatAbility1HBig01>CombatWound [DNT]"] = {
369562,
},
["严酷"] = {
369564,
372600,
372717,
372775,
372778,
},
["Talk>Talk [DNT]"] = {
369566,
370694,
392943,
396217,
434092,
449083,
1236769,
},
["召唤安但丁飞行载具第2部分"] = {
369567,
},
["召唤安但丁飞行载具第1部分"] = {
369568,
},
["安但丁飞行载具，重置"] = {
369569,
},
["Andante Flying Vehicle, Reset - No Teleport"] = {
369570,
},
["沉重之箭"] = {
369572,
369573,
369582,
455242,
},
["Summon Temporal Mote Pt 2"] = {
369579,
},
["Summon Temporal Mote Pt 1"] = {
369580,
},
["Question>Yes [DNT]"] = {
369583,
434098,
457707,
},
["Question>No [DNT]"] = {
369584,
434101,
457710,
},
["Flex>Cheer [DNT]"] = {
369585,
},
["Salute>Salute [DNT]"] = {
369586,
},
["Roar>Applaud [DNT]"] = {
369587,
},
["Attack2H>CombatWound"] = {
369589,
},
["Sparring Aura: Attack2H [DNT]"] = {
369590,
},
["Summon Giant Temporal Mote Pt 2"] = {
369591,
},
["Summon Giant Temporal Mote Pt 1"] = {
369592,
},
["[DNT] Tuskarr Kid Fishing"] = {
369593,
},
["Conversation Aura: Talk/Point/Roar/Salute/Cheer [DNT]"] = {
369596,
},
["Roar>Roar [DNT]"] = {
369598,
449085,
},
["Point>Talk [DNT]"] = {
369599,
434095,
449086,
},
["Cheer>Cheer [DNT]"] = {
369600,
434102,
},
["[DNT] Murloc Time Mote Ping"] = {
369604,
},
["Conversation Aura: Talk/Point/Question/Showoff(FIRE) [DNT]"] = {
369612,
},
["Showoff(Fire)>Applaud [DNT]"] = {
369613,
1300545,
},
["撼地图腾"] = {
369615,
369618,
369700,
382302,
382306,
},
["BVID"] = {
369616,
},
["大型时光冲击"] = {
369621,
},
["Giant Temporal Mote Loot"] = {
369624,
},
["屏幕效果"] = {
369625,
},
["Talk>Talk (Nearest Friendly Humanoid) [DNT]"] = {
369627,
},
["受伤的卫兵"] = {
369629,
},
["Channel: Show-Off (Air) [DNT]"] = {
369633,
},
["Channel: Show-Off (Ice) [DNT]"] = {
369635,
},
["Showoff(Air)>Applaud [DNT]"] = {
369636,
},
["Conversation Aura: Talk/Point/Question/Showoff(AIR) [DNT]"] = {
369637,
},
["Showoff(Earth)>Applaud [DNT]"] = {
369638,
},
["Conversation Aura: Talk/Point/Question/Showoff(EARTH) [DNT]"] = {
369639,
385957,
},
["Showoff(Ice)>Applaud [DNT]"] = {
369640,
},
["Conversation Aura: Talk/Point/Question/Showoff(ICE) [DNT]"] = {
369641,
},
["Showoff(Lava)>Applaud [DNT]"] = {
369642,
},
["Conversation Aura: Talk/Point/Question/Showoff(LAVA) [DNT]"] = {
369643,
},
["Showoff(Lightning)>Applaud [DNT]"] = {
369644,
},
["Conversation Aura: Talk/Point/Question/Showoff(STORM) [DNT]"] = {
369645,
},
["Showoff(Water)>Applaud [DNT]"] = {
369646,
},
["Conversation Aura: Talk/Point/Question/Showoff(WATER) [DNT]"] = {
369647,
},
["弹射之盾"] = {
369677,
},
["熔火痕迹"] = {
369685,
369688,
369710,
385261,
400957,
400958,
456626,
458790,
},
["Channel: Hold Oar [DNT]"] = {
369689,
},
["[DNT] Jormungar carrying Beaver"] = {
369693,
},
["[DNT] Ping Prey"] = {
369698,
},
["[DNT] Ride Jormungar"] = {
369699,
},
["绵羊恐惧"] = {
369701,
369702,
370096,
},
["Question>Exclamation [DNT]"] = {
457712,
},
["Talk>Exclamation [DNT]"] = {
457713,
},
["Conversation Aura: Talk/Question/Exclamation [DNT]"] = {
369706,
457704,
},
["Arcane Image: Furbolg [DNT]"] = {
369711,
},
["[DNT] Jormungar Eating"] = {
369718,
},
["快进"] = {
369720,
375521,
409039,
409040,
409837,
435474,
},
["飒拉的活化烈焰"] = {
369721,
},
["时序水晶提取"] = {
369722,
},
["Read Floating Reliquary Book [DNT]"] = {
369726,
},
["龙希尔登录"] = {
369728,
},
["龙希尔登录：隐形"] = {
369729,
},
["维护德薇希安"] = {
369731,
},
["Generic Ping 01"] = {
369732,
},
["维护德薇希安清理"] = {
369734,
},
["放弃任务时觉醒龙希尔"] = {
369744,
},
["重新灌注静滞"] = {
369752,
369800,
},
["携带水晶"] = {
369753,
369769,
369797,
371552,
408554,
408568,
},
["Teleport to Docks (2s Delay) [DNT]"] = {
369757,
385033,
385649,
386085,
386503,
387209,
387419,
407765,
420682,
421181,
447159,
449633,
449635,
465550,
465553,
1249977,
1290056,
},
["比赛结束"] = {
369768,
},
["The War Creche - Upper Floor"] = {
369772,
},
["战争吟唱"] = {
369780,
},
["[DNT] Laura Training Timeline"] = {
369778,
},
["黑曜熔炉"] = {
371235,
},
["黑曜誓言石"] = {
370043,
378834,
},
["Ping - Boss Victims"] = {
369793,
369795,
},
["洗劫物资"] = {
369796,
},
["静滞损耗"] = {
369801,
},
["Channel: Arcane (MagReadySpellCast) [DNT]"] = {
369812,
},
["多用长网"] = {
369816,
},
["警告：滑翔"] = {
369820,
},
["召唤群聚裂生者"] = {
369829,
},
["Reward"] = {
369830,
},
["被黑龙抓起"] = {
369832,
369833,
369837,
376334,
376335,
},
["Channel: Frost [DNT]"] = {
369834,
},
["Channel: Frost to Target [DNT]"] = {
369839,
},
["Channel: Frost from Target [DNT]"] = {
369840,
},
["Lost Soul Tracker [DNT]"] = {
369843,
},
["火上浇油"] = {
369846,
405874,
416094,
1262017,
1262035,
},
["火焰吐息完成"] = {
369847,
},
["Channel: Scroll Ritual (Frost) [DNT]"] = {
369850,
},
["坚持等待治疗者"] = {
369851,
},
["Channel: Blizzard [DNT]"] = {
369858,
},
["滚石背包"] = {
369859,
},
["战船掠夺！"] = {
369861,
375076,
375092,
375208,
375313,
375322,
375887,
375924,
396216,
},
["Angry Outburst - anim kit [DNT]"] = {
369862,
},
["Mount Speed Mod: Epic Ground/Underwater Mount"] = {
369869,
},
["Befouled Barrier Success [DNT]"] = {
369871,
},
["Mount Speed Mod: Standard Ground/Underwater Mount"] = {
369872,
},
["携带长牙支架"] = {
369874,
},
["协同打击"] = {
369875,
},
["Shiverweb Queen Death [DNT]"] = {
369886,
},
["[DNT] Tusk Outriggers on Ground"] = {
369888,
},
["竞速开始"] = {
369893,
370014,
370326,
370329,
370419,
370426,
372239,
373495,
373571,
373578,
373851,
373857,
374088,
374091,
374143,
374144,
374182,
374183,
374244,
374246,
374412,
374414,
374592,
374593,
374825,
375236,
375261,
375262,
375356,
375358,
375477,
375479,
375810,
376062,
376195,
376366,
376805,
376817,
377025,
377026,
377692,
377745,
378415,
378430,
378753,
378775,
379036,
379397,
381978,
382000,
382632,
382652,
382717,
382755,
383473,
383474,
383596,
383597,
386211,
386331,
387548,
387563,
392228,
395088,
396688,
396710,
396712,
396714,
396934,
396943,
396960,
396977,
396984,
396997,
397050,
397129,
397131,
397141,
397143,
397147,
397151,
397155,
397157,
397175,
397179,
397182,
397187,
397189,
398027,
398034,
398049,
398054,
398100,
398107,
398113,
398116,
398120,
398123,
398141,
398213,
398228,
398264,
398309,
398326,
398408,
398428,
403192,
403205,
403502,
403533,
403679,
403729,
403746,
403784,
403795,
403830,
403884,
403898,
403934,
403992,
404002,
404558,
404640,
404644,
406234,
406257,
406294,
406297,
406398,
406400,
406401,
406420,
406421,
406422,
406438,
406439,
406440,
406506,
406507,
406508,
406696,
406697,
406698,
406766,
406767,
406768,
406799,
406800,
406801,
406923,
406924,
406925,
406943,
406944,
406945,
407214,
407215,
407216,
407529,
407530,
407531,
407593,
407594,
407595,
407619,
407620,
407621,
407717,
407718,
407719,
407756,
407757,
407758,
409713,
409738,
409758,
409759,
409760,
409761,
409762,
409763,
409766,
409768,
409774,
409775,
409778,
409780,
409782,
409783,
409786,
409787,
409791,
409792,
409793,
409794,
409796,
409797,
409799,
409800,
409801,
409802,
409803,
409804,
409807,
409808,
409811,
409812,
409814,
409815,
409817,
409818,
409820,
409821,
409855,
409857,
409859,
409860,
409861,
409862,
409863,
409864,
409865,
409866,
409867,
409868,
410748,
410749,
410750,
410751,
410752,
410753,
410754,
410755,
410756,
410757,
410758,
410759,
410853,
410854,
410855,
410856,
410857,
410858,
410859,
410860,
410861,
410862,
410863,
410864,
411311,
411312,
411314,
411315,
411316,
411317,
411318,
411319,
411320,
411322,
411323,
411325,
411326,
411327,
411329,
411330,
411331,
411332,
411333,
411334,
411335,
411336,
411337,
411338,
411339,
411340,
411341,
411342,
411343,
411345,
411346,
411347,
413655,
413690,
413695,
413778,
413779,
413780,
413851,
413852,
413854,
413940,
413941,
413942,
413966,
413967,
413968,
414016,
414017,
414018,
414349,
414350,
414351,
414368,
414372,
414374,
414616,
414617,
414618,
414740,
414741,
414742,
414751,
414755,
414756,
414773,
414774,
414775,
414829,
414830,
414831,
414891,
414892,
414893,
415587,
417042,
417043,
417044,
417226,
417230,
417231,
417604,
417605,
417606,
417758,
417760,
417761,
417869,
417870,
417871,
417948,
417949,
417950,
418026,
418027,
418028,
418142,
418143,
418144,
418287,
418288,
418289,
418461,
418465,
418466,
419432,
419433,
419434,
419679,
419680,
419681,
420157,
420158,
420159,
420742,
420917,
420965,
420975,
420988,
421060,
421437,
421438,
421439,
421451,
421452,
422015,
422017,
422018,
422020,
422021,
422174,
422175,
422176,
422178,
422179,
422400,
422401,
422402,
422403,
422404,
423378,
423380,
423381,
423382,
423383,
423562,
423568,
423577,
423579,
423580,
425090,
425091,
425092,
425333,
425334,
425335,
425449,
425450,
425452,
425597,
425598,
425601,
425740,
425741,
425742,
426038,
426039,
426040,
426109,
426110,
426111,
426347,
426348,
426349,
426583,
426584,
426585,
427231,
427234,
427235,
431833,
431834,
431835,
431898,
431899,
431900,
439233,
439234,
439235,
439236,
439238,
439239,
439241,
439243,
439244,
439245,
439246,
439247,
439248,
439249,
439250,
439251,
439252,
439254,
439257,
439258,
439260,
439261,
439262,
439263,
439265,
439266,
439267,
439268,
439269,
439270,
439271,
439272,
439273,
439274,
439275,
439276,
439277,
439278,
439281,
439282,
439283,
439284,
439286,
439287,
439288,
439289,
439290,
439291,
439292,
439293,
439294,
439295,
439296,
439298,
439300,
439301,
439302,
439303,
439304,
439305,
439307,
439308,
439309,
439310,
439311,
439313,
439316,
439317,
439318,
439319,
439320,
439321,
466395,
466619,
466624,
466626,
466629,
466631,
466632,
466634,
468954,
471625,
471626,
471627,
471628,
471629,
471630,
471631,
471632,
473850,
473851,
473852,
1227229,
1284967,
1284968,
1284969,
1284970,
1284971,
1284972,
1310769,
1310770,
},
["显形1"] = {
369895,
},
["岩浆陷阱"] = {
369946,
},
["[DNT] Placed Tusk Outriggers"] = {
369905,
},
["能量枢纽"] = {
369908,
},
["延展利爪"] = {
369909,
},
["自然聚合"] = {
369913,
},
["[DNT] Open Dog Cage"] = {
369918,
},
["开始唤醒，龙希尔"] = {
369919,
},
["Grungir Escapes [DNT]"] = {
369926,
},
["坍塌的巨石"] = {
369927,
400303,
401005,
1295202,
1298313,
},
["[DNT] Cypher Guardian Send Event Despawn Wall"] = {
369929,
369934,
},
["[DNT] Cypher Guardian Ensure Cyphers Exist"] = {
369930,
369933,
},
["Exposed Core"] = {
369931,
},
["[DNT] Have Goop"] = {
369937,
369940,
},
["飞扑烈焰"] = {
369939,
389213,
403834,
404308,
404363,
404367,
404368,
},
["召唤卫士"] = {
369948,
},
["繁茂践踏"] = {
369951,
},
["Visual Cleanup"] = {
369952,
419558,
},
["[DNT] Ghostly Awakening"] = {
369955,
},
["取回项圈"] = {
369967,
370760,
},
["Cosmetic - Reciting a Spell - Arcane"] = {
369969,
},
["[DND] No Costume"] = {
369970,
},
["Rune of Compulsion [DNT]"] = {
369975,
369976,
369979,
370535,
},
["矮人之怒"] = {
369993,
369994,
369995,
375069,
381962,
},
["竞速结束"] = {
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
["席卡尔伙伴"] = {
370006,
},
["重置竞速"] = {
471915,
},
["艾·达里尔的帮助"] = {
370015,
370016,
},
["消灭拉比萨苟斯"] = {
370020,
370022,
},
["[DNT] Ancestor RP Kill Credit"] = {
370029,
},
["尖翔毒素"] = {
370035,
},
["携带一堆书"] = {
370041,
1271439,
},
["拉比萨苟斯简介"] = {
370046,
370064,
},
["Stun"] = {
370052,
},
["[DNT] FF3300 Part - Bolts"] = {
370061,
},
["Aura: Carried by Proto-Whelps [DNT]"] = {
370063,
},
["[DNT] Challenge Blacktalon"] = {
370065,
},
["Lost Soul Grace Period Aura [DNT]"] = {
370068,
},
["\"Lapisagoz\" OnAbandon"] = {
370069,
},
["Lapisagoz Dead Phase"] = {
370070,
},
["寻宝行动"] = {
370306,
},
["球类运动员"] = {
370095,
},
["重新下锚"] = {
370103,
370107,
},
["召唤科得希"] = {
370111,
},
["维护科得希"] = {
370112,
},
["[DNT] Summon Ice Spiders!"] = {
370119,
},
["[DND] JZB Aura Cancel Test"] = {
370120,
},
["[DNT] Screechflight Harpy Egg Carry (With Hands)"] = {
370123,
},
["Remove Stick"] = {
370125,
},
["阿莱克丝塔萨"] = {
370126,
},
["[DNT] Red Fur Backpack"] = {
370127,
},
["苍白护盾"] = {
370136,
},
["清风之幕"] = {
370140,
391299,
391300,
391301,
},
["拔掉羽毛"] = {
388594,
},
["远古之石"] = {
370152,
},
["召唤蒸汽喷吐者"] = {
370155,
},
["[DND] Refresh Max Energy"] = {
370157,
},
["Anduin Cleanup [DNT]"] = {
370158,
},
["Cancel Blasphemy [DNT]"] = {
370161,
},
["[DNT] Spirit of Water"] = {
370163,
},
["[DNT] Wind Spirit Visual"] = {
370164,
},
["投“蛋”"] = {
370167,
},
["[DNT] Screechflight Saucier - Send Event"] = {
370174,
},
["[DNT] Ruriq carrying Blessing"] = {
370177,
},
["[DNT] Toss the Egg - Aura"] = {
370178,
},
["[DNT] Summon Gorloc Historian"] = {
370184,
},
["Column Collision (DNT)"] = {
370186,
},
["Retreat to Mid"] = {
370193,
},
["[DNT] Death Rage"] = {
370194,
},
["[DNT] Throw Screechflight Necklace"] = {
370196,
},
["[DNT] Kill Credit - Screechflight Pendant Active"] = {
370197,
},
["狂风浪潮"] = {
370198,
},
["[DNT] Re-Cast On Player - Screechflight Cursewive Disguise"] = {
370203,
},
["放置骨头"] = {
370206,
370227,
374798,
},
["[DNT] Cancel Client Scene"] = {
370215,
377818,
377855,
377976,
},
["Combat Detector{DNT}"] = {
370220,
370221,
},
["Cosmetic Race Flag Overhead"] = {
370243,
370394,
},
["失败的药水"] = {
370245,
370365,
371207,
371216,
371222,
},
["RP Scene 0001 Convo"] = {
370258,
471741,
471750,
},
["Ping - Comment"] = {
370261,
375278,
},
["需要治疗"] = {
370264,
370265,
},
["Sindragosa Appears Cosmetic"] = {
370267,
},
["[DND] Cancel Zoom"] = {
370280,
},
["DND Aura Test"] = {
370284,
},
["[DNT] Screechflight Harpy Egg Carry (With Feet)"] = {
370285,
},
["Kill Credit + Conversation Test"] = {
370286,
},
["尖翔诱捕"] = {
370302,
},
["坍缩军团"] = {
370305,
370328,
370416,
370461,
370502,
386247,
386248,
386266,
},
["烈焰军团"] = {
370307,
},
["[DNT] Death Prevention"] = {
370313,
},
["[RTC] Flashes"] = {
370314,
370315,
370317,
},
["Training Conversation"] = {
370316,
},
["[DNT]Gazebo Junk Spell Visual Effect"] = {
370319,
},
["维克萨苟斯的优秀训练法术"] = {
370321,
},
["Fire Breath Training Phase"] = {
370323,
},
["巴希尔顿勋爵的协助"] = {
370324,
},
["维克萨苟斯的超级秘密法术"] = {
370325,
},
["鱼人舞蹈"] = {
370327,
},
["龙鳞探险队"] = {
370340,
},
["安波莎到达"] = {
370345,
370350,
},
["[DNT] Screechflight Butcher Swing"] = {
370351,
},
["Rune of Compulsion Lockout{DNT}"] = {
370358,
},
["[DNT] Cancel Emerald Dream"] = {
370369,
371271,
375601,
},
["Cosmetic - Guard Torch Aura"] = {
370373,
},
["抚慰药水"] = {
370374,
370405,
371247,
371248,
371249,
},
["[DNT] Hold Tuskarr Child"] = {
370379,
},
["Most NPCs Dead - Give Kill Credit"] = {
370381,
},
["翔龙御天"] = {
370388,
383870,
},
["Line Spacer"] = {
370392,
},
["沉默墓地"] = {
370393,
},
["竞速报名"] = {
370396,
372229,
386210,
386327,
},
["竞速控制器"] = {
370398,
372243,
386207,
386330,
},
["邪恶之星防护"] = {
370400,
},
["卡德加变形"] = {
370401,
},
["[DNT] Start"] = {
370402,
374102,
374165,
375025,
375598,
400220,
407338,
413817,
414081,
414083,
414085,
414088,
416803,
416805,
418105,
422828,
424864,
},
["[DNT] Play"] = {
370403,
383478,
456451,
456452,
456580,
456581,
457882,
463599,
1215212,
1215847,
1215931,
1223328,
1225462,
1233278,
1241923,
1241924,
1266736,
1271954,
1271957,
1271962,
},
["Blasphemy Grace Period Aura [DNT]"] = {
370407,
},
["Channel: Hold Camera [DNT]"] = {
370411,
},
["Channel: Hold Camera (Track Target)  [DNT]"] = {
370413,
400339,
412877,
},
["设置速度"] = {
370414,
},
["出现"] = {
370421,
409109,
412219,
414870,
426967,
427765,
431366,
},
["[DNT] Kill Credit: Cast a Spell"] = {
370422,
},
["真棒"] = {
370425,
},
["你抚摸了一条狗"] = {
370428,
},
["RP Chat Bubble on Jaina"] = {
370429,
},
["艾拉姆抚摸抵抗"] = {
370430,
},
["Collapsing Army Trigger"] = {
370432,
397578,
},
["正在开始"] = {
370441,
},
["随便说点什么！"] = {
370442,
},
["Aura of Training"] = {
370447,
},
["Aura of Aura Invisibility"] = {
370449,
},
["[DNT] Kill Credit: Cast a Spell and Conversation"] = {
370450,
},
["聚能冲击"] = {
370455,
},
["疏离注能瓶剂"] = {
371385,
},
["战栗之土"] = {
370467,
},
["柱子"] = {
370470,
371053,
371154,
},
["挖掘宝物"] = {
370471,
},
["魔法开锁"] = {
370474,
},
["[DNT] Bluefeather Egg Vehicle, Reset"] = {
370484,
},
["[DNT] Enormous Bluefeather \"Egg\", Spawn Vehicle"] = {
370485,
},
["[DNT] Enormous Bluefeather \"Egg\", Vehicle UI"] = {
370489,
},
["[DNT]Kill Credit Spell - Lord Basilton - Apply Aura"] = {
370491,
},
["通往瓦德拉肯的传送门"] = {
370499,
393589,
393590,
429321,
},
["Ellam Ping"] = {
370500,
},
["[DNT] Killed by Frost"] = {
370503,
384070,
},
["气泡头盔"] = {
370506,
},
["打造"] = {
370508,
},
["萨贝里安"] = {
370509,
},
["奥术开锁"] = {
370542,
370680,
370681,
},
["[DNT]Remove Lord Basilton's Aura"] = {
370549,
},
["扭转天平"] = {
408783,
408784,
408787,
408795,
},
["挥刺"] = {
370559,
},
["交付任务"] = {
370565,
},
["[DNT] Side 10 - Pt 4 - Ping Wave Controller"] = {
370566,
},
["增幅之土"] = {
370567,
},
["活泥卫徒"] = {
370574,
},
["元素气息"] = {
370584,
},
["艾露恩的青睐"] = {
370586,
},
["Spawn Thorny Trapper"] = {
370587,
},
["生成棘刺诱捕者"] = {
370593,
370782,
371326,
},
["狂暴突袭"] = {
370594,
371562,
},
["杀戮指令"] = {
370597,
},
["[DNT] Guardians On Dummy Aura"] = {
370599,
},
["[DNT] Cancel Aura - Guardians On Dummy Aura"] = {
370600,
},
["将蛋放入锅中"] = {
370601,
},
["Channel: Carry Crate on Shoulder (Explorer 01/02) [DNT]"] = {
370606,
},
["Channel: Carry Barrel (Explorer 01) [DNT]"] = {
370611,
},
["Read Magical Tome(01) [DNT]"] = {
370614,
},
["Arcane Image Illusion Effect [DNT]"] = {
370617,
},
["Cancel Remorseless Winter [DNT]"] = {
370619,
},
["元素凝聚"] = {
370623,
370624,
370625,
370629,
370632,
370643,
},
["元素结界"] = {
370634,
},
["荆棘箭"] = {
370635,
},
["昏倒"] = {
370638,
370641,
400224,
400225,
410812,
410813,
},
["光焰烙印"] = {
370658,
370659,
373053,
422589,
},
["震怒镜像"] = {
370644,
},
["熔岩涌流"] = {
416232,
426997,
},
["[DNT] Test Spell - Positioner Documentation"] = {
370651,
},
["Magical Excavation(01) [DNT]"] = {
370655,
},
["尘泥突现"] = {
370664,
377493,
},
["强能药水坩埚"] = {
371513,
371518,
371520,
},
["10.0 Alchemy Recipe Template (DNT)"] = {
370669,
},
["清扫光环"] = {
370670,
},
["究极强能药水坩埚"] = {
371588,
371608,
371613,
},
["普卡的坩埚"] = {
371711,
371712,
371713,
},
["[DNT] Screechflight Sauciere Disguise"] = {
370674,
},
["强制开始"] = {
370688,
},
["管理员"] = {
370689,
},
["给巢母的食物下药"] = {
370691,
},
["Conversation Aura: Talk/Point/Question/Yes/No/Cry/Cheer [DNT]"] = {
370693,
},
["正在引导一只水獭"] = {
370698,
},
["Question>Cry [DNT]"] = {
370699,
},
["Magical Showoff(01) [DNT]"] = {
370702,
},
["睿智熏香"] = {
371241,
},
["雀跃熏香"] = {
371463,
371499,
},
["炽情熏香"] = {
371496,
},
["卓然洞悉"] = {
375166,
376699,
376700,
382381,
391202,
391781,
391782,
},
["Otter Ping Self"] = {
370736,
370737,
370769,
},
["回收制剂"] = {
370748,
},
["解剖……"] = {
370752,
372484,
},
["Whelp Cosmetic"] = {
370756,
},
["Channel: Green [DNT]"] = {
370758,
},
["[DNT] Release the Hounds Kill Credit"] = {
370762,
},
["静电赋能"] = {
370772,
},
["移动增效"] = {
370773,
},
["Channel: Wind [DNT]"] = {
370774,
},
["Wind Missile to Target [DNT]"] = {
370775,
},
["[DNT] Kill Credit - Side 10 - Spawn Matriarch"] = {
370776,
},
["[DNT] Kill Credit - Side 10 - Sauce Egg"] = {
370777,
},
["小心抱起"] = {
370778,
},
["Channel: Wind Missile to Target [DNT]"] = {
370779,
},
["凤凰管理者"] = {
370784,
},
["[DNT] Mirror Image Cast Visual"] = {
370786,
},
["闪光焦点"] = {
370792,
},
["[DNT] Apply Override Shimmering Focus"] = {
370793,
},
["[DNT] Toss the Egg - To Player"] = {
370795,
},
["[DNT] Chef Self Knockback"] = {
370797,
},
["Injured Cub - AIcast [DNT]"] = {
370799,
},
["战利品箱"] = {
370800,
370883,
},
["加强握力"] = {
370801,
},
["[DNT] Hold Logs"] = {
370802,
},
["播放女王的礼物"] = {
370805,
},
["能量闪烁"] = {
370821,
},
["Talk>Laugh [DNT]"] = {
370824,
371814,
},
["Laugh>Laugh [DNT]"] = {
370825,
},
["Death Plane Safety Aura (DNT)"] = {
370826,
},
["Roar>Cower [DNT]"] = {
370827,
},
["Conversation Aura: Talk/Laugh/Roar/Cower [DNT]"] = {
370828,
},
["噬体光焰"] = {
370837,
},
["召唤水獭"] = {
370838,
},
["能量汹涌"] = {
370839,
},
["移情共生"] = {
376138,
},
["织法者统御"] = {
370845,
},
["Dissecting Conversation [DNT]"] = {
370846,
},
["Cosmetic Death Animation (DNT) (OJF)"] = {
370847,
},
["希里的货物"] = {
370848,
},
["Cosmetic - Stun (2s)  No swirl above head"] = {
370849,
},
["Column Collision Ejector (DNT)"] = {
370850,
},
["垫垫测试开启物体"] = {
370855,
},
["Mats Test Close Object"] = {
370856,
},
["Heartbeat Test For All Enemies Killed"] = {
370857,
},
["水獭召唤取消"] = {
370860,
},
["奥术饱和"] = {
370861,
},
["[DNT] Gorloc Stolen Supplies - 1 box"] = {
370865,
},
["Spawn Chains [DNT]"] = {
370866,
},
["虹彩变换"] = {
370867,
},
["RP Scene 0001 Transform"] = {
370875,
},
["消耗钥匙"] = {
370884,
},
["Channel: Read Dragon Book (SitGround) [DNT]"] = {
370885,
},
["灰烬闪耀"] = {
370887,
},
["双生护卫"] = {
370888,
370889,
},
["[DNT] Gorloc Stolen Supplies - 3 Boxes"] = {
370894,
374235,
},
["肺部伤痕"] = {
370895,
},
["[DNT] Gorloc Stolen Supplies - Pick One"] = {
370899,
},
["[DNT] Empty Cast"] = {
370900,
},
["Cosmetic - Fish"] = {
370907,
370974,
},
["被粗心地束缚的元素逃脱"] = {
370918,
},
["[DNT] Abandon Quest - Destroy Item, Cancel Auras"] = {
370932,
},
["[DNT] Unused Tyrannikus Fight Animation"] = {
370945,
},
["Plant transform [DNT]"] = {
370959,
},
["[PH] Teleport to Seat of the Aspects"] = {
370972,
},
["通往碧蓝林海的传送门"] = {
370975,
386387,
400477,
474465,
},
["豺狼人伪装"] = {
370981,
371170,
371320,
},
["[DNT] Gorloc Shells - On Back"] = {
370983,
},
["巨龙竞速速度"] = {
370985,
370986,
370987,
370988,
370989,
370990,
371188,
371189,
371190,
371191,
371192,
371193,
},
["Dragonspawn Cast While Moving, Bronze [DNT]"] = {
370995,
},
["RONQ - Test - ScreenEffect"] = {
370996,
},
["Hit By Banana [DNT]"] = {
370997,
},
["马迪的火枪"] = {
371000,
},
["最近的灾难"] = {
433066,
},
["开始钓鱼"] = {
371004,
},
["裂生碎片"] = {
371005,
},
["Test Nova"] = {
371012,
},
["[DNT] Summon Gnoll Scent Cloud"] = {
371014,
},
["黑曜王座"] = {
371026,
376397,
},
["翡翠之花灌注"] = {
371027,
},
["Kill Credit + Convo Start [DNT]"] = {
371030,
},
["天空霸主"] = {
371032,
},
["焦痕遍野"] = {
371034,
},
["[DNT]Sand Pile Spell Effect"] = {
371035,
},
["拉扯藤蔓"] = {
371037,
},
["锋锐侵攻"] = {
371038,
},
["拉扯藤蔓完成"] = {
371040,
},
["毒素解药"] = {
375865,
400751,
},
["寒冰蛛"] = {
371066,
},
["[DNT] Harleen Taxi, Reset"] = {
371067,
},
["[DNT] Summon Harleen's Taxi Pt. 1"] = {
371069,
371155,
},
["[DNT] Summon Harleen's Taxi Pt. 2"] = {
371071,
},
["完成锈松第2阶段任务"] = {
371073,
},
["收集角戒"] = {
371074,
371089,
375867,
375869,
401002,
401021,
401064,
401066,
},
["Cave Exit Conversation"] = {
371080,
},
["啾讽自动滑翔器"] = {
371083,
},
["Spawn Muck Elemental [DNT]"] = {
371086,
},
["黑曜堡垒"] = {
371094,
372607,
},
["弹奏竖琴"] = {
371097,
},
["[DNT] Harleen Taxi, Eject"] = {
371099,
},
["煮蛋"] = {
371111,
371284,
},
["[DNT] Pesca's Protection - Summon"] = {
371117,
},
["[DNT] Forcecast Summon 1"] = {
371118,
},
["可用护盾"] = {
371126,
},
["激活护盾"] = {
371127,
},
["标记追踪"] = {
371135,
371136,
371137,
371138,
401095,
404835,
404836,
455912,
456273,
456673,
456675,
456676,
457198,
457199,
457200,
457201,
457202,
457203,
457204,
457205,
457206,
457207,
457208,
457209,
457210,
457211,
457212,
457213,
457215,
457216,
457217,
457218,
457219,
457220,
457221,
457222,
457223,
457224,
457225,
457226,
457227,
457228,
457229,
457230,
457231,
457232,
457233,
457234,
457235,
457237,
457238,
457239,
457240,
457241,
457242,
457243,
457244,
457245,
457246,
457247,
457248,
457249,
457250,
457251,
457252,
457253,
457254,
457255,
458218,
458222,
458223,
458224,
458225,
473920,
473930,
473931,
473932,
1216727,
1216728,
1216730,
1216732,
1235183,
1248085,
1270975,
1270979,
1271110,
1271113,
1271115,
1271118,
1271120,
1271122,
1271123,
1271133,
1271140,
1271143,
1271148,
1271157,
1271165,
1271166,
1271167,
1271170,
1271174,
1271175,
1271176,
1271178,
1271179,
1271181,
1271182,
1271183,
1271185,
1271186,
1271187,
1271188,
1297189,
1297212,
1297218,
1297219,
1297221,
1297222,
1300059,
1313826,
1313831,
1313868,
1313873,
1313876,
1313878,
1313879,
1313880,
1313881,
1313882,
1313883,
1313884,
1313885,
1313886,
1313887,
1313888,
1313889,
1313890,
1313891,
1313893,
1313894,
1313895,
1313898,
1313899,
1313900,
1313901,
1313902,
1313903,
1313904,
1313905,
1313911,
1313913,
1313914,
1313915,
1313916,
1313917,
1313919,
1313920,
1313921,
1313922,
1313954,
1313955,
1313956,
},
["肯瑞托消失"] = {
371142,
},
["Whirling Updraft [DNT]"] = {
371143,
442491,
},
["海象人长矛"] = {
371144,
},
["开始锈松第2阶段任务"] = {
371145,
},
["Vine Aura"] = {
371153,
},
["[DNT] Summon Harleen's Taxi Down Pt. 2 - Summon Taxi"] = {
371156,
},
["滴答滴答"] = {
371157,
},
["[DNT] Kill Credit 100yd"] = {
371162,
},
["Training - Kill Credit Spell"] = {
371165,
},
["Channel: Sleep Zzz (With Aggro Change) - Head (Scale 4,  Down 1)"] = {
371171,
},
["[DNT] Tseg's Tenacity - Summon"] = {
371174,
},
["[DNT] Ping Summon Dog"] = {
371175,
},
["[DNT] - Zephyr's Zeal - Summon"] = {
371177,
},
["西风的狂热"] = {
371178,
},
["弗格勒的友谊"] = {
371179,
},
["[DNT] Fogl's Friendship - Summon"] = {
371180,
},
["[DNT] Elaichi's Exaltation - Summon"] = {
371181,
},
["艾莱其的喜悦"] = {
371182,
},
["指挥官之焰"] = {
371185,
},
["Whirling Updraft Visual [DNT]"] = {
371195,
},
["大地之柱消失"] = {
371198,
},
["[DNT] Harpy Chef Hat - Visual"] = {
371217,
},
["重构发射体"] = {
372629,
},
["[DNT] Transfer"] = {
371227,
371229,
},
["狂怒八肢"] = {
371230,
372497,
374406,
},
["掠食者的存在"] = {
371238,
381901,
412583,
},
["掠食恐惧"] = {
371240,
381900,
412582,
},
["剪贴板"] = {
371242,
453737,
467400,
},
["Tyler's Placeholder Aura (DNT)"] = {
371246,
},
["[DNT] Harpy - Side 10 - Abandon Spell"] = {
371252,
},
["[DNT] Glider Down - Aura"] = {
371256,
},
["新生吐息"] = {
371257,
},
["Corrupting Rage (OLD DNT)"] = {
371259,
},
["消灭自动机首领"] = {
371261,
},
["Start Training Conversation"] = {
371263,
},
["Cancel Aura, self [DNT]"] = {
371265,
},
["Crystal King (DND)"] = {
371266,
372574,
372589,
},
["Cast Training Aura"] = {
371267,
},
["海鬃商品"] = {
371281,
},
["Azure Archives Force Reaction (DNT)"] = {
371288,
380484,
},
["拾取中……"] = {
371292,
},
["修好的构造体名称覆盖"] = {
371293,
},
["平静的构造体名称覆盖"] = {
371294,
},
["召唤托鲁伊吉恩"] = {
371295,
371296,
},
["龙银针线盒"] = {
371302,
},
["龙银剥皮刀"] = {
371304,
},
["Training - Conversation Spell"] = {
371307,
},
["[DNT] Scarab Missile"] = {
371308,
},
["龙银矿镐"] = {
371309,
},
["创建者竞速检查"] = {
371310,
},
["[DNT] Scarab Missile 3"] = {
371311,
},
["Hook Despawn (DNT)"] = {
371316,
},
["Enigma Arena VO Cooldown Aura"] = {
371330,
},
["龙银制皮刀"] = {
371338,
},
["Training - Aura Spell"] = {
371342,
},
["龙银镰刀"] = {
371343,
},
["龙银铁匠锤"] = {
371344,
},
["Training - Not Displayed Aura Spell"] = {
371345,
},
["Training - Kill Credit Conversation Spell"] = {
371346,
},
["护甲尖刺"] = {
378994,
},
["龙银制皮匠工具包"] = {
371360,
},
["奥术幻象：豺狼人"] = {
371363,
392964,
},
["龙银铁匠工具箱"] = {
371364,
},
["缓和的元素"] = {
371382,
},
["[DNT] Gorloc Shells - Blowing Conch"] = {
371389,
},
["宁铁修理锤"] = {
371395,
},
["Can Hook (DNT)"] = {
371397,
},
["[DNT]Lord Basilton Summon"] = {
371400,
},
["铁砧安维利"] = {
371402,
},
["[DNT]Lord Basilton Guardian"] = {
371404,
},
["[DNT] Cancel Screechflight Disguise"] = {
371408,
396083,
},
["[DNT]Remove Basilton Summon Aura"] = {
371409,
},
["[DNT] Taxi Engine Flame VFX"] = {
371411,
},
["[DNT] Matriarch Summoned - Aura"] = {
371414,
},
["阻止跳跃"] = {
371418,
},
["赐命者之焰"] = {
371426,
371445,
},
["南瓜帽"] = {
371429,
},
["堡垒的祝福"] = {
371432,
371437,
},
["Is On Upper Level [DNT]"] = {
371434,
},
["被困在气泡中！"] = {
371436,
374347,
},
["被风所困！"] = {
371440,
371460,
},
["蜻蜓小食"] = {
371442,
},
["Ping Hornswog"] = {
371443,
},
["COSMETIC - Generic - Golden Torch Fire - (DNT)"] = {
371455,
},
["[DNT] Dismount Aura"] = {
371456,
1300396,
},
["流水恢复"] = {
371462,
},
["Tuskarr Whaler (DND)"] = {
371464,
},
["[DNT] Abandon Quest - Side 10 - Destroy Item, Cancel Auras"] = {
371468,
},
["[DND] Attempt Survey"] = {
371478,
},
["召唤流水水晶"] = {
371486,
},
["麻木之寒"] = {
389434,
396088,
397494,
397495,
397496,
},
["[DNT] House of Plagues"] = {
371503,
},
["不知所措！"] = {
371505,
},
["召唤藤蔓锁住的箱子"] = {
371506,
},
["Tracker"] = {
371508,
373807,
},
["觅踪者"] = {
371510,
},
["Remove Vine Aura Stack"] = {
371516,
},
["烧焦的防御者的长剑"] = {
371522,
371523,
371530,
371531,
371532,
371533,
},
["准备究极强能药水坩埚"] = {
371535,
371606,
371611,
},
["[DNT] Safety Trigger"] = {
371536,
},
["[DNT] Safety Aura"] = {
371538,
},
["腐朽投掷"] = {
371539,
},
["可爱又讨喜！"] = {
371543,
},
["Carrying Lionfish [DNT]"] = {
371545,
},
["携带饮料托盘"] = {
371549,
386130,
1269901,
},
["尘泥箭矢"] = {
371551,
},
["建造窗口：究极强能药水坩埚"] = {
371554,
371607,
371612,
},
["抓住一颗星星！"] = {
371557,
372165,
},
["营救疗翼营"] = {
371568,
},
["[DNT] Spell"] = {
371575,
411850,
411851,
411853,
411854,
411855,
411856,
412540,
412566,
412602,
414536,
1301235,
},
["尖刺铁球光环"] = {
371589,
},
["接触灵魂"] = {
371592,
},
["[DNT] Summon Brena's Totem"] = {
371990,
},
["环境风暴"] = {
371596,
},
["Freedom Charge [DNT]"] = {
371598,
},
["解锁藤蔓箱子"] = {
371600,
},
["Enigma Arena Reaction Trigger"] = {
371601,
},
["Enigma Arena Reaction Trigger - Low Health"] = {
371602,
},
["Despawn Vine Locked Chest Bunny"] = {
371619,
},
["High Society Duck [DNT]"] = {
371620,
},
["luke test (DNT)"] = {
371623,
},
["传导印记"] = {
371634,
375331,
376807,
391600,
392759,
395281,
395295,
397487,
},
["Channel: Decay to Target [DNT]"] = {
371632,
},
["强制施放召唤"] = {
371639,
},
["[DNT] Ping Tuskarr"] = {
371642,
383985,
395354,
},
["Duckling Ping [DNT]"] = {
371643,
},
["龙晶锋利武器"] = {
371647,
371649,
},
["10.0 Azure Span - Ruins of Karnthar - Quest - Dummy Aura (YGR)"] = {
371648,
},
["被处决"] = {
371652,
},
["[DNT] Dragonwhelp Wear Glasses"] = {
371657,
},
["[DNT] Briefing"] = {
371660,
},
["[DNT] Forcecast Summon 2"] = {
371662,
},
["[DNT] Forcecast Summon 3"] = {
371663,
},
["[DNT] Forcecast Summon 5"] = {
371664,
},
["Sit on Belloc's Head [DNT]"] = {
371665,
},
["[DNT] Forcecast Summon 4"] = {
371667,
},
["Private Conversation [DNT]"] = {
371668,
372330,
398281,
405778,
405780,
406931,
1253619,
1254263,
1256698,
1256917,
},
["[DNT] Summon Tuskarr 1"] = {
371673,
},
["Wear Belloc's Hat [DNT]"] = {
371683,
},
["给予香蕉"] = {
371685,
371686,
371687,
},
["魔网权杖"] = {
371690,
371691,
},
["搜索背包"] = {
371692,
456671,
},
["Bag Throw (DNT)"] = {
371693,
},
["Despawn Walls [DNT]"] = {
371694,
},
["Tail Lockout [DNT]"] = {
371695,
},
["Imbuing (DNT)"] = {
371698,
371699,
},
["悬空灌注"] = {
371704,
371705,
},
["圣洁者"] = {
371780,
},
["[DNT] Convo 1"] = {
371719,
},
["Hold Bucket"] = {
371721,
},
["补给箱"] = {
371722,
1280556,
},
["AttackUnarmed>CombatWound [DNT]"] = {
371730,
373360,
391584,
},
["Sparring Aura: AttackUnarmed [DNT]"] = {
371732,
371733,
428003,
1262214,
},
["[DNT] Cancel Aura - Supply Crate"] = {
371739,
},
["[DNT] Summon Tuskarr 2"] = {
371743,
},
["[DNT] Summon Tuskarr 3"] = {
371744,
},
["[DNT] Summon Tuskarr 4"] = {
371745,
},
["[DNT] Summon Tuskarr 5"] = {
371746,
},
["拾取长矛"] = {
371748,
1291452,
},
["Ping Water Collector"] = {
371750,
},
["[DNT]Watery Essence"] = {
371752,
},
["邪能血脉"] = {
371755,
},
["熵能之心"] = {
371758,
},
["[DNT] Boss Ward Periodic"] = {
371760,
},
["Swapping"] = {
371765,
371809,
},
["Testing..."] = {
371766,
},
["Conversation Start [DNT]"] = {
371769,
},
["原始暴风雪"] = {
373059,
378751,
391593,
},
["Aura: Scenario Area [DNT]"] = {
371782,
},
["Send Area Trigger Event [DNT]"] = {
371785,
},
["炽燃浩劫"] = {
371788,
},
["回归"] = {
371816,
371817,
371868,
},
["[DNT] AIcast Dummy Interact"] = {
371810,
},
["[DNT] Ability 01 - Periodic"] = {
371813,
373143,
375434,
375538,
377786,
378046,
378136,
378932,
},
["Conversation Aura: Talk/Question/Flex/Laugh [DNT]"] = {
371815,
},
["开始碧蓝林海第2章第2阶段任务"] = {
371822,
},
["[DNT] Ability 02 - Periodic"] = {
371825,
373144,
375437,
375539,
377787,
378048,
378137,
378933,
},
["熵能碎片"] = {
371833,
},
["Play Ambient Scene: Alexstrasza + Raszageth Fight [DNT]"] = {
371835,
},
["Channel: Decay from Ground [DNT]"] = {
371837,
},
["[DNT] Holding Food - Fish Burger"] = {
371861,
},
["Ambitious Underboss Name Override + Banner [DNT]"] = {
371863,
},
["移除失控效果"] = {
371870,
},
["投机的追猎者名称覆盖"] = {
371873,
},
["狡诈的萨满名称覆盖"] = {
371874,
},
["震怒复仇"] = {
371876,
371911,
},
["Despawn summoned units [DNT]"] = {
387697,
},
["冰霜灌注"] = {
386046,
409196,
409198,
410674,
},
["Summon Reclaimer"] = {
371895,
},
["焰缚冲击"] = {
371896,
},
["Display [DNT]"] = {
371898,
},
["被束缚的烈焰元素"] = {
371899,
},
["知己知彼：始祖龙"] = {
371902,
},
["Cancel Know Your Enemy: Proto-Dragons (DND)"] = {
371903,
},
["[DND] Elusive Gnome Found"] = {
371904,
},
["Channel: MEGA Decay to Target [DNT]"] = {
371906,
},
["[DND] Dragonbane Keep Vista"] = {
371907,
},
["In Scenario Area Trigger [DNT]"] = {
371912,
},
["同谋"] = {
371931,
},
["Ping Mags"] = {
371935,
371937,
371941,
371943,
372925,
372927,
372947,
372949,
},
["Alvi Initial Approach Trigger"] = {
371940,
},
["Display Aura Test"] = {
371945,
},
["步枪"] = {
371950,
},
["荷枪实弹驱动"] = {
371953,
},
["[DNT] Side - Gorloc Village - Final Quest Effects"] = {
371954,
},
["岩石飞弹"] = {
372802,
},
["活动引线"] = {
403561,
403562,
},
["燃烧锁链"] = {
371966,
374451,
},
["Throw Targeting Delay"] = {
371969,
},
["驮骡"] = {
371978,
},
["强化图腾"] = {
371980,
371997,
1300085,
1300086,
},
["退散爆裂"] = {
371983,
371987,
371988,
372157,
373409,
373410,
},
["[DNT] Living Bomb Failure Warning"] = {
371985,
},
["暴风召唤"] = {
381558,
381560,
382622,
382627,
},
["[DNT] Bomb Exclusion Aura"] = {
371994,
},
["Restriction Aura"] = {
371998,
},
["恶性循环"] = {
371999,
},
["The Waking Shores Aura [DNT]"] = {
372001,
},
["Dragon Isles Aura [DNT]"] = {
372002,
1251205,
},
["宁心香气"] = {
372003,
372025,
},
["梦境具现"] = {
372006,
427327,
},
["自然裂解"] = {
372007,
},
["[DNT] AIcast Placing"] = {
372017,
},
["Summon Vine Locked Chest Invisible Bunny"] = {
372021,
},
["龙鳞探险队的神器"] = {
372022,
372023,
},
["闻起来真香"] = {
372026,
},
["困在网中"] = {
372044,
374104,
374503,
},
["酸蚀喷发"] = {
373927,
395363,
449033,
449034,
},
["压迫怒吼"] = {
372048,
406971,
},
["Cooking sparkle smoke effect between hands [DNT]"] = {
372049,
},
["迷阵竞技场"] = {
372050,
372069,
},
["寒冰之息"] = {
372051,
372228,
372230,
372765,
372830,
},
["召唤上锁的岩石箱子"] = {
372054,
},
["Rock Aura"] = {
372062,
},
["萦绕的影像 A"] = {
372066,
},
["岩石冲撞"] = {
372067,
387312,
387739,
440400,
},
["解锁岩石箱子"] = {
372070,
},
["Remove Rock  Aura Stack"] = {
372071,
},
["Despawn Rock Locked Chest Bunny"] = {
372072,
},
["萦绕的影像 B"] = {
372073,
},
["熔火屏障"] = {
372074,
382791,
383660,
397383,
409243,
},
["萦绕的影像 C"] = {
372075,
},
["萦绕的影像 D"] = {
372076,
},
["接受探险任务"] = {
372078,
372095,
},
["炽焰冲刺"] = {
372796,
372797,
373114,
384430,
384445,
385393,
1305363,
1310157,
1310160,
},
["净化水坑"] = {
372096,
},
["制造物品：任务"] = {
372097,
},
["前往暴风城"] = {
372098,
},
["你比星星更闪耀！"] = {
372099,
},
["[DNT] Kill Credit - Tracking Quest - Bolor Collar"] = {
372100,
},
["召唤奥术实体"] = {
372101,
},
["[DNT] Kill Credit - Tracking Quest - Zaya Collar"] = {
372102,
},
["任务被遗弃"] = {
372103,
},
["Tutaqan starts conversation [DNT]"] = {
372104,
},
["[DNT] Scenario Border"] = {
372116,
374179,
383775,
388295,
418995,
419875,
420572,
420822,
1227394,
1233928,
1233939,
1234741,
1238842,
1240348,
1285924,
},
["启用岩石目标"] = {
372117,
},
["禁用岩石目标"] = {
372118,
},
["前往奥格瑞玛"] = {
372131,
},
["Chieftain RP Convo Start [DNT]"] = {
372145,
},
["完成碧蓝林海第2章第2阶段任务"] = {
372146,
},
["灾灭之矛"] = {
372147,
374711,
},
["Tutaqan talk about stones [DNT]"] = {
372150,
},
["元素聚合"] = {
372153,
375438,
},
["[DNT] Time Travelling"] = {
372154,
372159,
},
["[DNT] Lightning Rod"] = {
372156,
},
["逆转伤害"] = {
372163,
372204,
372215,
},
["开始碧蓝林海第2章第3阶段任务"] = {
372164,
},
["[DND] Scenario Area Trigger - XXX"] = {
372168,
398037,
398038,
398039,
398040,
},
["有了！"] = {
372169,
},
["Start: Boat Boarding RP [DNT]"] = {
372171,
372172,
372175,
383046,
383047,
383048,
},
["Start: Boat Landing  RP [DNT]"] = {
372173,
372174,
372176,
383049,
},
["Stepping Stone"] = {
372177,
},
["Arcane Stepping Stone"] = {
372179,
},
["Arcane Detonation (DNT)"] = {
372181,
},
["镜像消失"] = {
372193,
},
["Oathstone (DNT)"] = {
372194,
},
["Ping - Sentry"] = {
372196,
},
["象鼻猛击"] = {
372197,
},
["1. Shrine Restoration, strong blue green effects and impact [DNT]"] = {
372206,
},
["[DNT] Drakonid Wearing Half-Glasses"] = {
372207,
},
["抓住一颗星星2"] = {
372214,
},
["熔火装甲"] = {
372221,
},
["龙骨之斧"] = {
372224,
372225,
},
["[DNT] Ch 4 - End Phase Aura"] = {
372227,
},
["召唤安波莎"] = {
372231,
372232,
373473,
373478,
397637,
397659,
398669,
},
["能量循环"] = {
372233,
372234,
},
["惰性岩石"] = {
372236,
},
["呼唤小蜘蛛"] = {
372238,
372242,
372770,
372975,
372976,
372978,
},
["岩石激活"] = {
372240,
},
["Players Won - Summon Questgiver"] = {
372244,
},
["修补伤口"] = {
372247,
},
["Summon Fishing Net [DNT]"] = {
372249,
},
["投掷渔网"] = {
372250,
},
["[DNT] Play Scene"] = {
372258,
372974,
373110,
382008,
398452,
403082,
417211,
417444,
418190,
418841,
419046,
419070,
421502,
428782,
428804,
428813,
430768,
432559,
432810,
432822,
432824,
432832,
432836,
432863,
432865,
433221,
434209,
436064,
440300,
440481,
440523,
441773,
445183,
446155,
458621,
459233,
459656,
460109,
460241,
460445,
460550,
461442,
462055,
463552,
463624,
463625,
463728,
463752,
464189,
464191,
464194,
464397,
464716,
465549,
465858,
465864,
470346,
474306,
1214651,
1214652,
1223645,
1224062,
1224076,
1225764,
1226296,
1226899,
1226988,
1227098,
1227168,
1227172,
1227579,
1227608,
1227673,
1227790,
1230696,
1230945,
1231226,
1231658,
1231758,
1231986,
1232084,
1232945,
1233646,
1233805,
1239284,
1239290,
1243681,
1243719,
1243734,
1247535,
1257180,
1261505,
1279974,
1283847,
1285757,
1285776,
1295037,
1296321,
},
["新手料理师帽子"] = {
372259,
},
["刽子手"] = {
372261,
},
["穿刺骨髓"] = {
372262,
372266,
},
["莫塞尔的料理师帽子"] = {
372263,
},
["[DNT/Unused] Barrier Argument"] = {
372264,
},
["检查作战计划。"] = {
372265,
372271,
372292,
},
["Permanent Feign Death (Electrocuted)"] = {
372269,
},
["Dragging Tuskarr (DNT)"] = {
372277,
372278,
},
["[DNT] Arrived"] = {
372285,
},
["复制精华"] = {
372294,
372321,
372324,
372325,
372327,
372421,
},
["炽焱轰击"] = {
372296,
},
["观察堡垒"] = {
372300,
},
["[DNT]Kill Credit"] = {
372304,
},
["进球！"] = {
372312,
376311,
396323,
},
["[DNT] Flex Anim"] = {
372318,
},
["[DND] Trigger Mini-Boss Spawn 01"] = {
372320,
},
["Spawn Djaradin Troops [DNT]"] = {
372326,
372328,
},
["兵临城下"] = {
372337,
},
["Pause if Enemies Near [DNT]"] = {
372338,
},
["[DND] Summon Mini-Boss Air 01"] = {
372340,
},
["[DNT] On Death Effect"] = {
372342,
374896,
375095,
375799,
},
["[DNT] Aura Displayed"] = {
372344,
},
["Trapped in Fishing Net [DNT]"] = {
372347,
},
["[DNT] Aura Not Displayed"] = {
372348,
401587,
401590,
401592,
401593,
401618,
401622,
401623,
401624,
},
["狙击步枪"] = {
372352,
},
["练习"] = {
372353,
408413,
},
["乘坐巨龙到顶峰"] = {
372356,
382961,
},
["正在生长的余烬"] = {
372360,
},
["钝击之岩"] = {
372361,
},
["受到凶猛头槌"] = {
372365,
},
["Cosmetic Aura: Periodic Decay Missiles Create Puddles [DNT]"] = {
372367,
},
["破盾者"] = {
372375,
372377,
},
["[DNT] Enable Basic Ranged Attack"] = {
372379,
},
["[DNT] Enable Signature Attack"] = {
372380,
},
["[DNT] Enable Tank Hit"] = {
372382,
},
["[DNT] Enable Secondary Attack"] = {
372386,
},
["乘坐巨龙到地面"] = {
372388,
},
["[DNT] Soak Training"] = {
372396,
},
["群英会横幅"] = {
401182,
401184,
},
["快速撤退"] = {
401025,
},
["群体裂解"] = {
372415,
401653,
401676,
402606,
411049,
411348,
411355,
},
["枯竭精华"] = {
372422,
},
["赛拉陪伴在你的身旁。"] = {
372444,
372446,
},
["Testing Scene"] = {
372447,
},
["[DNT] Summon Bronze Temple Crystal"] = {
372451,
},
["[DNT] AC Testing - tuning test mctest face"] = {
372453,
},
["[DNT] Dragon Crystal Reverse Missile - East"] = {
372455,
},
["灌魔岩浆"] = {
372472,
},
["Channel: Play Harp (Nightborne Female) [DNT]"] = {
372465,
},
["召唤玛戈斯"] = {
372467,
372468,
},
["绯红适性"] = {
372469,
372470,
},
["Channel: Look at Map [DNT]"] = {
372471,
},
["[DNT] Time Pull Complete - East"] = {
372475,
},
["时空动荡光束"] = {
372477,
382253,
383513,
},
["[DNT] Sonava's Conversation Ender"] = {
372479,
},
["[DNT] Kill Credit: Windyfin Corpse"] = {
372480,
},
["JustSpawned"] = {
372482,
},
["Kill Credit: Dissect Soggymaw [DNT]"] = {
372483,
},
["投掷污秽"] = {
1243267,
},
["已孵化"] = {
372488,
1302252,
},
["[DNT] RP Kill Credit"] = {
372493,
456907,
},
["灌注之霜"] = {
372496,
},
["Channel: Look Through Spyglass (Nightborne Male) [DNT]"] = {
372498,
},
["携带青铜水晶"] = {
372500,
},
["巨龙水晶放下飞弹 - 西雅赛拉泰"] = {
372504,
},
["乌索克之怒"] = {
372505,
377210,
},
["[DNT] Ping Beleaguered Explorers"] = {
372506,
},
["Hand materials to Kuliqa [DNT]"] = {
372509,
},
["Kuliqa makes weapons [DNT]"] = {
372513,
},
["召唤赛拉"] = {
372518,
},
["解散赛拉"] = {
372520,
372521,
},
["时光之主"] = {
372527,
},
["狰狞笑声"] = {
372529,
},
["红玉矛枪"] = {
373203,
},
["Dragonflight Scaling Aura"] = {
372534,
},
["[DNT] Sonava's Conversation Restarter"] = {
372537,
},
["寒冰巅峰"] = {
395372,
},
["Summon Bronze Temple Crystal - Zera"] = {
372541,
},
["灼热齐射"] = {
373084,
373089,
},
["Dragon Crystal Dropoff Missile - Andantenormu"] = {
372547,
},
["嗜血嚎叫"] = {
372553,
},
["束缚之矛"] = {
372561,
372583,
372605,
373540,
373541,
383774,
395540,
},
["果敢伏击"] = {
372566,
372570,
},
["拉索斯被电"] = {
372569,
},
["元素注能火箭盔"] = {
372576,
},
["占卜知识"] = {
372578,
},
["莱妮亚的风暴之盾"] = {
372579,
},
["上古研究"] = {
372580,
373662,
},
["海象人长矛突袭"] = {
372582,
},
["被遗忘的仪式"] = {
372584,
},
["拜荒者的未来幸存者装备"] = {
372586,
},
["Teleport Underwater (DNT)"] = {
372588,
},
["过早觉醒"] = {
372603,
},
["巨龙时代"] = {
372604,
},
["巨龙之憩"] = {
372606,
395116,
},
["向前突进"] = {
372608,
376743,
386449,
1227914,
},
["冲天升腾"] = {
372610,
376744,
386451,
1227916,
},
["唤起停滞"] = {
372613,
},
["现在是蹦床时间！"] = {
372614,
},
["脆弱血肉"] = {
372618,
},
["孵化雏龙"] = {
372619,
373159,
},
["容易被干扰"] = {
372620,
373808,
},
["共鸣宝珠"] = {
382071,
},
["混乱精华"] = {
372625,
372626,
372627,
372628,
372640,
385020,
},
["[DND] Create Node Proximity Trigger"] = {
372643,
},
["[DND] Player Approaches"] = {
372644,
},
["获得的界门能量+1"] = {
372645,
},
["强化远古界门"] = {
372646,
},
["[DNT] Client A - Obsidian Citadel"] = {
372649,
372651,
},
["Conversation Aura: Talk [DNT]"] = {
372653,
439280,
1236768,
},
["Possible Future You [DNT]"] = {
372654,
372655,
372658,
},
["[DNT] Beam on Eternus Bubble"] = {
372659,
373163,
376610,
},
["充能诱饵"] = {
390571,
390588,
390589,
390596,
390602,
},
["Crystal Shatter [DNS]"] = {
372668,
372669,
372671,
},
["贾拉丁射弩者"] = {
372670,
},
["灌注腐蚀"] = {
372674,
372711,
396101,
},
["[DNT] Phase Out"] = {
372675,
397545,
},
["[DNT] Plains Hunting Party"] = {
372679,
},
["卡德加场景"] = {
372681,
},
["冰寒利爪"] = {
372683,
373803,
},
["原始注能"] = {
372693,
},
["采掘冲击"] = {
372710,
},
["[DNT] Condition check trigger convo delay"] = {
372699,
},
["[DNT] Tyrannikus Fight Animation"] = {
372708,
},
["Start: Boat Landing RP [DNT]"] = {
372712,
383050,
383051,
383052,
},
["Furbolg Smash (DNT)"] = {
372715,
},
["上古动力"] = {
372716,
},
["Dragonscale Basecamp Waygate Recharging [DND]"] = {
372721,
},
["节点5界门正在充能"] = {
372722,
},
["节点6界门正在充能"] = {
372723,
},
["Unlearn Reset Cooldown [DND]"] = {
372724,
},
["霜息"] = {
372727,
},
["Channel: Carry Crate (Reliquary 01) [DNT]"] = {
372729,
},
["Toxic Phial Tracking Aura (DNT)"] = {
372734,
},
["Channel: Carry Barrel (Reliquary 01) [DNT]"] = {
372737,
},
["Channel: Carry Jar (Reliquary 02) [DNT]"] = {
372738,
},
["Channel: Carry Bookstack (Reliquary 03) [DNT]"] = {
372740,
},
["Channel: Carry Reliquary Supplies (Crate,Barrel,Jar,Books) [DNT]"] = {
372741,
},
["摧毁肉"] = {
372745,
},
["空中扫射目标"] = {
372746,
406109,
},
["Teleport To Safe Loc [DNT]"] = {
372748,
},
["[DNT] Client B - Obsidian Citadel"] = {
372753,
372754,
},
["Post RTC Conversation [DNT]"] = {
372755,
},
["Gnoll Ambush Conversation"] = {
372767,
},
["驭龙术能量"] = {
372771,
372773,
},
["Teleport To Boat Loc [DNT]"] = {
372772,
},
["Training - Spell Visual (YGR)"] = {
372774,
},
["[DNT] Arcane Door"] = {
372776,
},
["Combat Phase Enabler [DNT]"] = {
372779,
},
["暗月套牌：伊瑟拉"] = {
372780,
372786,
},
["已装备物品宠物追踪"] = {
372785,
},
["共鸣圆盘"] = {
372788,
},
["Uktulut Backwater - Force Reaction 1 [DNT]"] = {
372790,
},
["Knockback Big [DNT]"] = {
372792,
},
["采掘"] = {
373497,
},
["暖愈"] = {
1295528,
},
["净空行动"] = {
372805,
386563,
386566,
386715,
386716,
414451,
414502,
414528,
414852,
414983,
417213,
},
["携带伊普科"] = {
372806,
},
["取消投喂"] = {
372807,
386567,
386718,
},
["冷冽飞弹"] = {
372808,
},
["Drop Ipko [DNT]"] = {
372813,
},
["丢下伊普科。"] = {
372816,
},
["喷溅毒药"] = {
372823,
},
["泥浆屏障"] = {
372828,
},
["提神合剂"] = {
372829,
},
["Ipko Not Returned [DNT]"] = {
372833,
},
["结构稳定"] = {
372841,
},
["霜息蜘蛛"] = {
372842,
372843,
373336,
},
["离开安东尼达斯营地场景"] = {
372852,
},
["缚焰仪式"] = {
372864,
372865,
},
["充能碧蓝水晶"] = {
372866,
},
["Fleeing! [DNT]"] = {
372890,
372942,
},
["Wingrest Embassy Waygate Recharging [DND]"] = {
372903,
},
["红玉亲和"] = {
372904,
},
["Emerald Gardens Waygate Recharging [DND]"] = {
372905,
},
["蕨皮外围区界门正在充能"] = {
372906,
},
["Torghast Template [DNT]"] = {
372907,
},
["红玉亲和x2"] = {
372909,
},
["红玉亲和x3"] = {
372910,
},
["翡翠亲和"] = {
372911,
},
["翡翠亲和x2"] = {
372912,
},
["翡翠亲和x3"] = {
372913,
},
["碧蓝亲和"] = {
372914,
},
["碧蓝亲和x2"] = {
372915,
},
["碧蓝亲和x3"] = {
372916,
},
["黑曜石亲和"] = {
372917,
},
["黑曜石亲和x2"] = {
372918,
},
["黑曜石亲和x3"] = {
372919,
},
["青铜亲和"] = {
372920,
},
["青铜亲和x2"] = {
372921,
},
["青铜亲和x3"] = {
372922,
},
["饕餮大餐"] = {
372923,
},
["智慧遗产"] = {
372929,
404408,
},
["(Cosmetic) Blacksmithing"] = {
372930,
372931,
},
["学识遗产"] = {
372932,
},
["力量遗产"] = {
372933,
},
["节点7界门正在充能"] = {
372934,
},
["磨损的精金鳞片"] = {
372935,
},
["活跃烟尘"] = {
372936,
372937,
},
["掠爪之盾"] = {
372938,
},
["跳动的蛋壳"] = {
372939,
},
["瓶中咆哮"] = {
372940,
373020,
},
["狂野蛮兽"] = {
372943,
},
["充能外膜"] = {
372946,
},
["巨型獠牙"] = {
372948,
},
["灼热煤炭"] = {
372950,
},
["时空气泡光束"] = {
372952,
},
["无情生长"] = {
372953,
},
["火岩坩埚"] = {
372954,
372956,
},
["古董誓言石"] = {
372958,
},
["Channel: Kirin Tor Falling Debris [DNT]"] = {
372962,
},
["Falling Debris Arcane Bubble [DNS]"] = {
372964,
},
["Hidden (DNT)"] = {
372967,
372968,
},
["Fire Cannon (DNT)"] = {
372977,
372982,
},
["[DNT] Procession Kill Credit"] = {
372981,
},
["精华奔涌"] = {
409899,
},
["[DNT]Lord Basilton Summon in Hay"] = {
372987,
},
["Falling Debris Arcane Area [DNS]"] = {
372992,
},
["迅捷幽灵幼龙"] = {
372995,
},
["Chieftain Takes Ipko [DNT]"] = {
373000,
},
["Abandon Ipko [DNT]"] = {
373001,
},
["幽灵幼苗"] = {
373005,
373008,
},
["End RTC: Proto-Dragon Arrival [DNT]"] = {
373006,
},
["Start RTC: Proto-Dragon Arrival [DNT]"] = {
373007,
},
["离开大树丘场景"] = {
373009,
},
["Elemental Attack [DNT]"] = {
373012,
},
["[DNT] Release the Hounds Kill Credit Collars"] = {
373013,
},
["离开钓鱼岗哨场景"] = {
373014,
},
["泥土飞溅"] = {
373034,
},
["唤醒雏龙"] = {
374754,
375490,
385632,
1305839,
},
["阿莱克丝塔萨变形"] = {
373039,
373044,
373246,
373247,
373306,
373337,
},
["[DNT] Titan Barrier Visual"] = {
373040,
},
["Cancel Ipko Dropped [DNT]"] = {
373045,
},
["[DNT] Time Beam Ping"] = {
373047,
},
["[DNT] Timelings Spawn"] = {
373062,
},
["踢下绳索"] = {
373064,
},
["绳索消失"] = {
373070,
},
["Summon Scavengers [DNT]"] = {
373073,
},
["攻击就绪"] = {
373076,
374326,
},
["Play RTC: Raszageth Entrance [DNT]"] = {
373078,
},
["Summon Timeless Causality - East"] = {
373081,
},
["Library of Alexstrasza Quest KC [DNT]"] = {
373082,
373992,
373993,
373994,
373995,
373996,
},
["巨龙军团对话奥达曼任务开始"] = {
373083,
},
["忠诚转移"] = {
373086,
},
["Summon Timeless Causality - West"] = {
373090,
},
["Play RTC: Raszageth Retreat [DNT]"] = {
373094,
},
["[DNT] Client C - Obsidian Bulwark"] = {
373095,
373096,
},
["Play RTC: Wrathion Argument [DNT]"] = {
373098,
},
["[DNT] Apply Auras"] = {
373101,
},
["[DNT] Client D - Obsidian Bulwark"] = {
373106,
373107,
},
["赏金：爆击"] = {
373108,
},
["[DNT]Fire Elemental Steam Effect"] = {
373109,
},
["炉渣利爪"] = {
373111,
},
["赏金：急速"] = {
373113,
},
["赏金：精通"] = {
373116,
},
["R.A.D.D.E.R.E.R.装置事件"] = {
373120,
},
["赏金：全能"] = {
373121,
},
["[DNT]Fire Elemental Beam Cosmetic"] = {
373126,
},
["乌鳞营恳求"] = {
373135,
373138,
},
["Wildlife Name Override [DNT]"] = {
373145,
373146,
373147,
373148,
373149,
373150,
373691,
},
["Raszageth Ambience (DNT)"] = {
373151,
},
["[DNT] Storm POI Visual"] = {
373157,
397393,
},
["[DNT] Wind Lift Visual"] = {
373158,
},
["吸收元素"] = {
373161,
},
["元素吸收"] = {
373164,
373166,
373167,
373168,
373169,
373170,
1247253,
},
["Cosmetic Transform: Titan Watcher Maiden [DNT]"] = {
373165,
},
["Released (DNT)"] = {
373174,
383680,
},
["严酷戒律"] = {
373183,
},
["杉多弗伦获救对话"] = {
373182,
},
["拉索斯献祭"] = {
373186,
},
["[DNT] Activate Cage One"] = {
373205,
},
["原则1"] = {
373207,
},
["[DNT] Change Gnoll Name"] = {
373209,
},
["Kill Credit: Primalist Portal"] = {
373211,
397433,
397434,
397435,
},
["怒火暗生"] = {
373213,
},
["原则2"] = {
373214,
},
["[DNT] Tell Gnoll to go Aggro"] = {
373215,
},
["[DNT] Crystals Empower Player Staff"] = {
373216,
},
["血色教义"] = {
373218,
},
["[DNT] Activate Cage Two"] = {
373219,
},
["[DNT] Crystals Empower Player Staff - Bunny React"] = {
373220,
},
["邪咒"] = {
453087,
},
["召唤燃烬猎犬1"] = {
373222,
373224,
},
["[DNT] Gnoll says Probably"] = {
373225,
},
["Alvi Cave Approach Trigger - Nori Poisoned"] = {
373237,
},
["原则3"] = {
373238,
},
["原则4"] = {
373240,
},
["原则5"] = {
373241,
},
["原则6"] = {
373242,
},
["原则7"] = {
373243,
},
["一个问题的答案"] = {
373244,
},
["光束投射到伊特努丝的气泡上"] = {
373252,
373254,
},
["吸取时间水晶"] = {
373261,
},
["宿命的潜力"] = {
374653,
374654,
},
["宿命的命运"] = {
374656,
374657,
},
["Arcane Barrage (DNT)"] = {
373282,
},
["Kal Fly In (DNT)"] = {
373283,
},
["Kalec Assault (DNT)"] = {
373284,
},
["Dragons Reunited (DNT)"] = {
373285,
},
["Kal and Khadgar Leave (DNT)"] = {
373286,
},
["Recharge Waygate [DND]"] = {
373292,
},
["召唤屏障"] = {
373294,
},
["Group Leaves (DNT)"] = {
373296,
},
["Oathstone Claimed (DNT)"] = {
373297,
},
["Departure Visual [DND]"] = {
373298,
},
["Caddy Leaves (DNT)"] = {
373302,
},
["Cancel 66671 (DNT)"] = {
373303,
},
["驱散生长"] = {
373307,
373363,
373398,
374009,
406262,
},
["End Caster's Encounter If No Living Players [DNT]"] = {
373308,
373309,
},
["Whelp Eating [DNT]"] = {
373311,
},
["Channel: Whelp Eating [DNT]"] = {
373312,
},
["Burst! [DNT]"] = {
373313,
384742,
},
["[DNT] Time Bubble Beam"] = {
373314,
395221,
},
["[DNT] Q04 - Abandon Event"] = {
373322,
},
["熔火破裂"] = {
373328,
373415,
373416,
376327,
},
["Spawn Whelp [DNT]"] = {
373333,
},
["Egg Reset [DNT]"] = {
373335,
},
["Conversation Aura: Talk/Roar/Laugh/Threaten [DNT]"] = {
373345,
376376,
},
["[DND] Focus Test"] = {
373346,
373350,
},
["Talk>React2 [DNT]"] = {
373352,
},
["Threaten>React1 [DNT]"] = {
373353,
},
["驱散生长Vers2"] = {
373354,
},
["Gorloc Wind Cast [DNT]"] = {
373357,
},
["DragonSpit>Dodge (Proto-Dragon Fire) [DNT]"] = {
373361,
},
["Sparring Aura: AttackUnarmed/DragonSpit [DNT]"] = {
373362,
},
["Channel: Perch [DNT]"] = {
373366,
},
["摧毁R.A.D.D.E.R.E.R.装置"] = {
373367,
},
["[DNT]Air Elemental Spawn on Sand Piles"] = {
373368,
},
["[DNT]Trigger Bloodfeaster Spawn"] = {
373369,
},
["跌落死亡（昏迷，无法追踪，免疫）"] = {
373374,
},
["原始之路"] = {
373378,
},
["守护巨龙的谎言"] = {
373379,
},
["化身巨龙之赐"] = {
373382,
},
["卡库特提灯"] = {
373385,
},
["霜降之力"] = {
373389,
},
["Disoriented [Unused/DNT/Not WAI]"] = {
373390,
},
["KCtP: Totem Placed [DNT]"] = {
373393,
},
["时间吸收"] = {
373401,
},
["薄纱爆裂"] = {
373403,
373405,
373407,
373408,
374017,
390800,
390802,
},
["Dragonriding: AdvFlyDown (+AdvFlyDownEnd) [DNT]"] = {
373404,
},
["召唤飞瀑阔步者"] = {
373411,
373412,
374979,
374980,
},
["Whirling Updraft Alternate [DNT]"] = {
373413,
},
["Dragonriding: AdvFlyRight [DNT]"] = {
373414,
373956,
390948,
},
["召唤飞瀑阔步者，重置"] = {
373421,
},
["Dragonriding: AdvFlyRoll (+AdvFlyRollEnd) [DNT]"] = {
373422,
},
["Tutaqan confirm ritual start [DNT]"] = {
373423,
},
["束地之矛"] = {
373424,
373433,
373652,
374476,
374479,
375057,
389160,
389161,
389164,
389166,
396424,
396672,
},
["向导"] = {
373425,
373815,
},
["[DNT] Ruriq Ride Boat"] = {
373430,
},
["Can Have Guardian at Fishing Outpost [DNT]"] = {
373431,
},
["Ipko lantern removed [DNT]"] = {
373432,
},
["维持召唤：诺卢克"] = {
373434,
},
["召唤诺卢克"] = {
373436,
},
["Kirin Tor Mail Boxes Aura Cosmetic (DND)"] = {
373437,
},
["召唤路力克"] = {
373439,
373440,
},
["Hit By Mail [DNT]"] = {
373443,
384039,
},
["投递邮件"] = {
373444,
1285576,
},
["Kill Credit: Ipko ritual [DNT]"] = {
373449,
},
["恢复祝福"] = {
373455,
1241952,
},
["DNT] RIVER RAPIDS RIDE VFX: Water Splash"] = {
373459,
},
["召唤原始援军"] = {
373460,
},
["碎裂刺客生成"] = {
373461,
},
["Summon Edress"] = {
373472,
},
["召唤档案员艾德蕾丝"] = {
373476,
},
["(DNT) RIVER RAPIDS RIDE: Override Spells"] = {
373480,
},
["财富猛袭"] = {
373485,
373486,
},
["送信！"] = {
373488,
407908,
407910,
},
["烧我！"] = {
373489,
},
["[DND] Scenario Area Trigger - Tirisfall"] = {
373491,
},
["[DND] Scenario Area Trigger - Un'Goro"] = {
373492,
},
["Conversation Launcher [DNT]"] = {
373496,
373522,
373525,
376401,
376402,
376403,
376404,
376405,
376406,
},
["为管理者瑟利斯特拉发出信号"] = {
373501,
373566,
373567,
373568,
373865,
},
["Kill Credit: Corpses Examined [DNT]"] = {
373510,
},
["[DNT] Heart over Head Cast"] = {
373511,
},
["通往麦卡贡的传送门"] = {
373517,
1269628,
},
["Carrying Bronze Egg [DNT]"] = {
373518,
},
["Carrying Ruby Egg [DNT]"] = {
373519,
},
["Carrying Green Egg [DNT]"] = {
373520,
},
["永燃火焰之种"] = {
373538,
373539,
373624,
373625,
373870,
375481,
387510,
},
["[DNT] Centaur Sign Language"] = {
373524,
374376,
425789,
425791,
425818,
426252,
},
["剃刀之风"] = {
373526,
384099,
385484,
385644,
386872,
389266,
},
["活化的宝库保护者"] = {
373530,
373533,
373536,
},
["活化的防御者"] = {
373531,
},
["Spawn Hunting Tracking Area Trigger"] = {
373534,
},
["钓到鱼的数量"] = {
373537,
},
["对传送门放出青铜光束"] = {
373542,
},
["[DNT/UNUSED] Receive Air Key"] = {
373543,
},
["DNT] RIVER RAPIDS RIDE VFX: Water Splash FISH"] = {
373548,
},
["[DNT] Rymek's Disc"] = {
373550,
},
["冰川之羽"] = {
384972,
384976,
},
["森德拉克斯的立场"] = {
373579,
},
["Maintain Summon: Sendrax [DNT]"] = {
373580,
},
["召唤龙裔影像"] = {
373582,
373658,
},
["Tutaqan responds to help [DNT]"] = {
373584,
},
["群岛强风"] = {
373586,
373596,
378392,
},
["获得要塞玺戒"] = {
373588,
},
["[DNT] Temporal Mote - Cosmetic"] = {
373590,
},
["[DNT] Temporal Mote Drained"] = {
373594,
},
["枯萎感染"] = {
373595,
396303,
},
["DNT] RIVER RAPIDS RIDE VFX: Water Splash BIG"] = {
373598,
},
["召唤咬滨者"] = {
373599,
},
["烬齑结构"] = {
373603,
},
["DNT] RIVER RAPIDS RIDE VFX: Water Spray"] = {
373605,
},
["Kill Credit Egg [DNT]"] = {
373609,
},
["Kill Credit Egg 2 [DNT]"] = {
373610,
},
["Kill Credit Egg 3 [DNT]"] = {
373611,
},
["Kill Credit Egg 4 [DNT]"] = {
373612,
},
["Carrying Blue Egg [DNT]"] = {
373613,
},
["领地奥獭"] = {
373615,
373616,
},
["突袭！"] = {
373617,
},
["活化的烬齑碎片"] = {
373619,
},
["[DNT] Ping Dryad"] = {
373620,
},
["龙蛋优质照料"] = {
373623,
},
["[DNT] Destroy Seeds"] = {
373626,
373673,
},
["[DNT] Seed Credit"] = {
373627,
},
["短刀突刺"] = {
373632,
373789,
373792,
},
["短剑"] = {
373633,
},
["贾拉丁岩浆投掷者"] = {
373635,
},
["[DNT] Area Damage"] = {
373639,
},
["[DNT] Allied Murloc - Parachute Down"] = {
373640,
},
["平静的奥獭"] = {
373641,
373642,
},
["原始熔岩导体"] = {
373643,
376703,
},
["尽职的奥獭"] = {
373644,
373645,
},
["Summon Tracks Periodic Aura"] = {
373648,
},
["召唤足印"] = {
373649,
},
["Stormsunder Crater Offensive Phase"] = {
373651,
},
["[DND] Storm Marker - Air - Prop Visual"] = {
373655,
},
["Decaying (DNT)"] = {
373656,
373669,
},
["使所有足印消失"] = {
373657,
},
["面对狩猎目标"] = {
373663,
},
["[DNT] Ping Titan Watcher Interior"] = {
373666,
397786,
},
["Cancel Ottuk auras [DNT]"] = {
373668,
},
["[DNT] Test - Upside Down Static Creature"] = {
373675,
},
["安东尼达斯营地传送"] = {
373676,
},
["[DNT]Water Elemental Beam Cosmetic"] = {
373682,
412042,
},
["Ping Battlefield Conditions [DNT]"] = {
373683,
373684,
},
["Calling the Hunting Party - Alert [DNT]"] = {
373685,
},
["[DNT] Test - Upside Down Basilisk"] = {
373689,
464088,
},
["被吹走了！"] = {
373690,
},
["[DNT]9.2.5 Season 4 - Boss Tracking Aura"] = {
373701,
},
["Murloc You - 2"] = {
373706,
373708,
},
["身为鱼人的你"] = {
373707,
373709,
},
["Calling the Hunting Party - Quest Launch [DNT]"] = {
373711,
},
["准备狩猎"] = {
373712,
373987,
},
["哼唱晶簇"] = {
373713,
373714,
373715,
373716,
373717,
},
["Hunt Target Health Tracker Aura"] = {
373720,
},
["Holding Hunting Horn [DNT]"] = {
373721,
},
["取消身为鱼人的你守卫"] = {
373723,
},
["巫妖巨龙的诅咒面具"] = {
373726,
373728,
373730,
},
["[DNT] Sefin - Murloc Cosmetic"] = {
373731,
},
["巨龙打击"] = {
373733,
373735,
},
["伙伴覆盖"] = {
373736,
},
["Spear Impact [DND]"] = {
373738,
},
["Channel: Decay Missiles (DNT)"] = {
373741,
373743,
},
["岩浆波"] = {
373742,
373762,
373767,
400950,
},
["恶毒雏龙"] = {
373748,
},
["Dragonriding: Anim Replacements [DNT]"] = {
373750,
},
["Phase: Blacktalons Stealthed"] = {
373752,
},
["Dragonriding: AdvFlyFlapUp (One-Shot) [DNT]"] = {
373757,
},
["DNT] RIVER RAPIDS RIDE VFX: Fish Caught Splash"] = {
373759,
},
["虚空测试"] = {
373764,
400885,
},
["绅士打扮"] = {
373765,
},
["时空气泡"] = {
373773,
},
["时空稳定"] = {
373775,
},
["Carrying Dolphin [DNT]"] = {
373776,
},
["岩石牢笼"] = {
373777,
},
["[DNT] Time Bubble Broken"] = {
373778,
},
["Start Event: Ride to Life Pools [DNT]"] = {
373779,
},
["Weakening Poison"] = {
373784,
},
["Light Handle [DND]"] = {
373787,
},
["乘坐巨龙到战场"] = {
373788,
},
["短剑可用！"] = {
373790,
},
["Common Handle [DND]"] = {
373791,
},
["Don't Shoot Me [DNT]"] = {
373794,
},
["寻找踪迹召唤"] = {
373795,
},
["播放过场：联盟会议"] = {
373796,
},
["播放过场：部落会议"] = {
373797,
},
["追踪者二"] = {
373806,
},
["Lure Summon Area Trigger"] = {
373816,
},
["被干扰的工作"] = {
373819,
385102,
},
["[DNT] Murloc You (H) - Idle Summon"] = {
373821,
},
["星界晶格"] = {
373822,
373836,
},
["[DNT] Murloc You (H) - Idle Summon - 2"] = {
373825,
},
["[DNT] Murloc You - Idle Summon - 4"] = {
373828,
},
["Conversation on Approach"] = {
373829,
},
["[DNT] Murloc You (A) - Idle Summon - 2"] = {
373830,
},
["[DNT] Murloc You (A) - Idle Summon"] = {
373831,
},
["Signal Flare [DNT]"] = {
373832,
},
["鳄鱼人海滨现场试验场景"] = {
373837,
},
["Create Fire Pylon Area Trigger [DNT]"] = {
373838,
},
["Summon Familiar Point 1"] = {
373839,
},
["星界幻影"] = {
373840,
373903,
},
["Summon Naleidea's Familiar Aura"] = {
373842,
},
["Create Large Scenario Kill Credit Area Trigger"] = {
373843,
},
["提尔的负担"] = {
373846,
},
["[DND] Elementally Imbued Vision"] = {
373850,
377737,
},
["[DNT] Teleport to Gleamlet"] = {
373853,
},
["Amella Carrying Red Egg [DNT]"] = {
373860,
},
["[DND] Create Area Trigger - Chilling Winds"] = {
373863,
},
["Kill Credit Egg 5 [DNT]"] = {
373864,
},
["时间充能"] = {
373866,
374309,
386355,
},
["[DNT] Boss Health"] = {
373867,
},
["提尔的掉落审判"] = {
373871,
},
["提尔的警戒"] = {
373874,
373900,
374225,
},
["Cosmetic - Chains (Base -> Chest, Thinner, Straight)"] = {
373875,
},
["提尔的制裁"] = {
373876,
373885,
374223,
},
["鱼人投掷物"] = {
373877,
373878,
373879,
373880,
373881,
373882,
373883,
373884,
},
["[DNT] Ward"] = {
373888,
},
["[DND] Create Area Trigger - Dustcloud"] = {
373891,
},
["[DNT] Earth Props"] = {
373892,
},
["[PH] Swipe"] = {
373894,
},
["腐朽根须"] = {
373897,
},
["[DNT] Ping Scaleguard"] = {
373901,
},
["封冻之路"] = {
373904,
},
["[DNT] Finduin's Armor"] = {
373911,
},
["腐朽打击"] = {
373912,
373915,
373917,
},
["[DNT] Gillvanas Shoots Bow - Missile"] = {
373916,
415632,
},
["冰封适应"] = {
373926,
},
["寒意剧增"] = {
373930,
},
["深陷冰霜"] = {
373931,
373934,
},
["提尔的祝福"] = {
374085,
382573,
382578,
},
["Ambush 1 Kill Credit"] = {
373938,
},
["腐爆图腾"] = {
373942,
373950,
},
["Sparring Aura: Attack1H - Faster [DNT]"] = {
373948,
1216540,
1245047,
1284957,
},
["[DNT] Missile: Summon Time Motes"] = {
373949,
},
["[DNT] Summon Time Mote"] = {
373952,
},
["[DND] Warded"] = {
373953,
},
["[DNT] Pick Up Time Mote"] = {
373957,
},
["[DNT] Time Mote Power Bar Empty"] = {
373958,
},
["Dragonriding: AdvFlyForwardGlide [DNT]"] = {
373959,
},
["腐朽之力"] = {
373960,
373961,
387106,
396161,
},
["[DNT] Add Aura Stacks - Time Power (AOE +1)"] = {
373962,
},
["[DNT] Add Aura Stacks - Time Power (1)"] = {
373963,
},
["[DNT] Time Power"] = {
373965,
},
["雷触驼牛"] = {
373967,
},
["悲恸刺击"] = {
373978,
},
["先祖恩惠护符"] = {
373979,
},
["赏金报酬"] = {
373983,
373984,
},
["副手短剑"] = {
373986,
},
["Dragon Template Transform"] = {
373989,
373990,
373991,
374003,
374004,
},
["[DNT] Fire Energy Controller"] = {
373997,
},
["[DNT] Earth Energy Controller"] = {
373998,
},
["[DNT] Frost Energy Controller"] = {
373999,
},
["[DNT] Storm Energy Controller"] = {
374001,
},
["Credit [ DNT]"] = {
374006,
},
["萨贝里安变形"] = {
374007,
374008,
374012,
374014,
374832,
398961,
398962,
405253,
},
["[DNT] Summon Spider"] = {
374010,
1285151,
1295184,
},
["青翠爆发"] = {
391198,
},
["灼热屠戮"] = {
374024,
376972,
376973,
392149,
},
["Convo"] = {
374026,
396504,
396506,
396507,
396511,
396512,
396513,
396515,
396517,
396518,
396519,
396521,
396522,
396523,
396524,
396525,
396526,
396527,
396565,
396566,
407832,
407835,
407929,
407931,
407940,
407944,
407948,
407950,
407952,
407953,
407954,
407956,
407959,
407960,
407962,
407963,
407966,
407967,
407968,
407969,
425066,
425068,
425069,
425070,
425071,
425072,
425074,
425075,
425079,
425080,
425081,
425082,
429549,
429550,
429551,
429552,
445683,
445684,
445685,
445686,
445687,
445688,
445689,
445690,
445691,
445725,
445728,
445729,
445730,
445732,
445735,
445737,
445738,
445739,
445747,
445750,
445752,
445753,
445755,
445756,
445758,
445759,
445760,
445761,
445782,
445783,
1241537,
1241538,
1241541,
1241551,
1241554,
1241558,
1241766,
1241782,
1241789,
1241868,
1241870,
1241876,
1241879,
1241881,
1241882,
1241893,
1242529,
1242531,
1242581,
1266995,
1266998,
1268688,
1268689,
1268695,
},
["[DNT] Spawn Proto Whelp"] = {
374027,
},
["KCtP: Items Investigated [DNT]"] = {
374028,
},
["大地能量"] = {
374033,
397198,
397199,
},
["流星之斧"] = {
374036,
374038,
374039,
374041,
375214,
},
["诺兹多姆变形"] = {
374040,
374042,
374044,
374046,
},
["[DNT] Scout 1 Kill Credit + Conversation"] = {
374047,
},
["[DNT] Scout 2 Kill Credit + Conversation"] = {
374051,
},
["面对狩猎点"] = {
374054,
},
["[DNT] Summon Drake"] = {
374060,
439703,
1256012,
},
["[DNT] Add Aura Stacks - Time Power (10)"] = {
374077,
},
["戈多罗托之风"] = {
374081,
},
["Generic - Quest Credit on Heal Proc 01 - Trigger Spell Aura"] = {
374083,
},
["[DNT] Deploy Instrument"] = {
374086,
},
["[DNT] Summon Instrument 1 - Enchanted Pickaxe"] = {
374089,
},
["Hanging [DNT]"] = {
374094,
},
["Dead Centaur Investigated [DNT]"] = {
374099,
},
["Sendrax Tanks Beam [DNT]"] = {
374101,
},
["Book Toss [DNT]"] = {
374105,
},
["Channel: SitChairMed + Read (Reliquary) [DNT]"] = {
374107,
},
["[DNT] Abandon Quest 66006"] = {
374108,
},
["萨萨里安之力"] = {
374111,
},
["Theramus Transform [DNT]"] = {
374115,
374116,
},
["[DNT] Accept RP"] = {
374119,
374529,
},
["瑟拉姆斯变形"] = {
374120,
374121,
},
["Channel: Inspect Artifact (Dragon Tablet) [DNT]"] = {
374127,
},
["Channel: Hold Compass + TalkQuestion (Reliquary) [DNT]"] = {
374128,
},
["提尔的掉落警示"] = {
374130,
},
["提尔的掉落负担"] = {
374131,
},
["破坏意图"] = {
374134,
387464,
},
["警戒观察者"] = {
374139,
},
["Large Fire Area - Cosmetic"] = {
374141,
},
["Channel: Hold Compass + TalkQuestion (Explorer) [DNT]"] = {
374148,
},
["Channel: Read Floating Book (Reliquary) [DNT]"] = {
374151,
413975,
},
["Channel: Read Floating Book (Dragon) [DNT]"] = {
374153,
},
["携带注能之卵"] = {
374160,
},
["魔网幼苗"] = {
374161,
374360,
374362,
374364,
},
["Channel: Drink Bottle (Reliquary) [DNT]"] = {
374168,
},
["Channel: Hold Lantern (Reliquary) (Undead Female Only) [DNT]"] = {
374171,
},
["巨石齐射"] = {
374175,
},
["Drop Infused Egg [DNT]"] = {
374177,
},
["平底锅砸头"] = {
374190,
},
["Fishing (Tuskarr Pole + Highmountain Bobber) [DNT]"] = {
374191,
},
["标枪刺击"] = {
374193,
},
["掉落的注能之卵"] = {
374195,
},
["Dragonriding: CustomSpell01 [DNT]"] = {
374198,
},
["Fly Kite (To Target) [DNT]"] = {
374199,
},
["Fly Kite (SitGround)(To Target) [DNT]"] = {
374205,
},
["Gorloc Water Cast [DNT]"] = {
374208,
},
["Channel: Hold Jewelry Box(Dragon) + TalkQuestion [DNT]"] = {
374209,
},
["Channel: Hold Duck Plushie + TalkQuestion [DNT] (Large Races not WAI)"] = {
374210,
},
["Channel: Make Explosive Duck [DNT]"] = {
374211,
},
["[DNT] Bronze Cast Omni"] = {
374212,
375514,
441567,
},
["Channel: Hold Duck Plushie (Explosive) + TalkQuestion [DNT]"] = {
374213,
},
["熔尔格勒烈焰"] = {
374222,
387886,
},
["[DNT] Build boat  Kill Credit"] = {
374226,
},
["[DND] Create Area Trigger - Freezing Rain"] = {
374230,
},
["Dragonriding: AdvFlyDownStart to AdvFlyDown (5s Max) [DNT]"] = {
374234,
},
["Channel: Wind from Target  [DNT]"] = {
374242,
},
["Cosmetic - Invisibility - Naleidea Clone 1 Ready1H Breakable (Out of Combat)"] = {
374252,
374665,
},
["取消隐形娜蕾迪亚1"] = {
374253,
},
["发送游戏事件"] = {
374254,
},
["Summon Familiar Point 2"] = {
374256,
374674,
374814,
},
["Summon Familiar Point 3"] = {
374257,
374679,
374820,
},
["DNT] Hazard Tornado Water Splash"] = {
374260,
},
["秽邪之缚"] = {
374261,
},
["邪恶动能"] = {
374265,
},
["淘金热"] = {
374270,
},
["DNT] Hazard Tornado Wind Burst"] = {
374276,
},
["强化灵界打击"] = {
374277,
},
["取消隐形娜蕾迪亚2"] = {
374280,
},
["取消隐形娜蕾迪亚3"] = {
374281,
},
["[DNT] Ping Ward Bunny"] = {
374282,
},
["[DNT] Create Ward (Quest)"] = {
374285,
},
["打造：净化腐烂"] = {
374287,
},
["净化腐烂"] = {
374288,
374291,
},
["烧伤！"] = {
374294,
},
["[DNT] Time Restored"] = {
374296,
},
["[DNT] Time Punch"] = {
374297,
},
["Channel: Sleep Zzz (With Aggro Change) - Submerged (Scale 2, Up 2)"] = {
374310,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath (Scale 2, Up 2)"] = {
374312,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath (Scale 3, Up 3)"] = {
374313,
},
["Channel: Sleep (With Aggro Change) [DNT]"] = {
374314,
374315,
474367,
1217139,
1217140,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath (Scale 4, Up 3)"] = {
374316,
},
["Channel: Sleep (With Aggro Change) - WHELP [DNT]"] = {
374317,
},
["鳞誓者的视线"] = {
374318,
},
["Channel: Hold Blacksmith Hammer [DNT]"] = {
374319,
},
["寒冷吐息"] = {
374322,
374323,
},
["酸蚀血液"] = {
374327,
},
["[DNT] Baine Blrrgfin Outfit"] = {
374328,
},
["[DNT] Kill Credit: Shikaar Provisions"] = {
374330,
},
["[DNT] Druid Transform Visual"] = {
374333,
},
["断层"] = {
374335,
374790,
},
["Consortium Scene Credit [DNT]"] = {
374336,
},
["岩浆之牙聚能"] = {
374338,
},
["Summon Bubbled Duckling [DNT]"] = {
374340,
374344,
},
["震魂摄魄"] = {
374346,
},
["Flaming Missile [DNT]"] = {
374351,
},
["Bank Scene Credit [DNT]"] = {
374353,
},
["炽热挥舞"] = {
374355,
374395,
374517,
374533,
374534,
374535,
375291,
375306,
377822,
377858,
},
["Ed Test"] = {
374356,
},
["Inn Scene Credit [DNT]"] = {
374357,
},
["猛烈突变"] = {
374372,
376212,
376278,
},
["Trigger Earth Mound - Boulder"] = {
374369,
},
["Hazard Whirling Updraft Visual [DNT]"] = {
374374,
},
["元素誓约"] = {
374379,
374380,
},
["同化"] = {
374383,
1300618,
1300686,
1300698,
},
["灭世之灾"] = {
375054,
},
["元素践踏"] = {
374393,
382792,
},
["Cosmetic - Invisibility - Naleidea Clone 2 Ready1H Breakable (Out of Combat)"] = {
374394,
374675,
},
["Cosmetic - Invisibility - Naleidea Clone 3 Ready1H Breakable (Out of Combat)"] = {
374396,
374681,
},
["突然，绵羊来了！"] = {
374402,
384017,
},
["奥术跳跃"] = {
374403,
378025,
460312,
460322,
460323,
1286675,
},
["Trigger Earth Mound - Launch Salvo"] = {
374409,
},
["岩浆触须"] = {
374410,
},
["显示巨石冲击区域"] = {
374411,
},
["霜石宝库接受"] = {
374413,
390962,
391016,
},
["[DNT] Ping Hourglass"] = {
374416,
},
["巨石！"] = {
374418,
394778,
},
["Launch Boulder (At me!)"] = {
374419,
},
["Summon Boulder Bunny"] = {
374420,
},
["[DNT] Close Rift A"] = {
374422,
},
["10.0 Jewelcrafting - Recipe Template (DNT)"] = {
374436,
},
["测试原始之石宝珠"] = {
374524,
},
["迸发之地"] = {
374471,
},
["束地之链"] = {
374482,
374487,
441399,
},
["岩浆涌动"] = {
374485,
374500,
374505,
392438,
394338,
394349,
394359,
},
["生命缚誓者的雕像"] = {
376837,
},
["织法者的雕像"] = {
376836,
},
["沉睡者的雕像"] = {
376835,
},
["大地守护者的雕像"] = {
376666,
},
["缚环沙漏"] = {
376308,
},
["羸弱"] = {
374504,
374557,
386744,
386749,
386752,
396379,
396380,
458036,
462734,
},
["Start: Boat Approach RP [DNT]"] = {
374513,
374515,
383044,
383045,
},
["Kill Credit: Shrub Pruned [DNT]"] = {
374520,
},
["引导大地钥匙取消"] = {
374527,
},
["岩浆之池"] = {
374545,
},
["取消所有引导法术"] = {
374560,
},
["爆裂法印"] = {
374567,
},
["再度点燃"] = {
374573,
},
["Spell Effect - Thunderstorm - Cosmetic"] = {
374576,
},
["回避闪跃"] = {
374578,
},
["Small Fire Area - Cosmetic"] = {
374580,
},
["熔炉之力"] = {
374586,
374594,
374634,
374635,
374714,
374723,
},
["用力拉"] = {
374599,
1263586,
},
["[DNT]Titan Keeper 2 Stun"] = {
374602,
},
["[DNT]Remove Keeper 2 Aura"] = {
374603,
},
["Permanent Feign Death (Burning)"] = {
374605,
},
["平心静气。"] = {
374607,
},
["Channel: Fire Pillar (Small) [DNT]"] = {
374611,
421221,
},
["风暴破击"] = {
374621,
374622,
},
["[DNT] Channel"] = {
374626,
1317998,
},
["巨龙群岛选矿"] = {
374627,
},
["[DNT] Cross Over"] = {
374630,
},
["[DNT] Cancel All Convos"] = {
374636,
377968,
386442,
394610,
396426,
444813,
449243,
473049,
1233410,
1234089,
1238139,
1282239,
1282242,
1293566,
},
["火焰变身"] = {
374645,
},
["寒冰变形"] = {
374646,
},
["大地变身"] = {
374648,
},
["风暴变身"] = {
374649,
},
["微刺乱射"] = {
374650,
},
["红龙军团珍玩"] = {
374660,
},
["青铜龙军团珍玩"] = {
374661,
},
["绿龙军团珍玩"] = {
374662,
},
["蓝龙军团珍玩"] = {
374663,
},
["Summon Familiar Point 1 Q4"] = {
374664,
},
["黑龙军团珍玩"] = {
374666,
},
["飓风毁灭"] = {
374667,
381915,
381918,
},
["[DNT] Add to Scenario"] = {
374668,
},
["蜜蜂自由啦！"] = {
374670,
374671,
},
["Near the Lake [DNT]"] = {
374672,
},
["佐理格看见长矛"] = {
374676,
},
["Cancel Bee Release Aura [DNT]"] = {
374677,
},
["终极选择"] = {
374680,
},
["Kill Credit: Wheel [DNT]"] = {
374682,
},
["Kill Credit: Weeds 01 [DNT]"] = {
374683,
},
["Kill Credit: Banner [DNT]"] = {
374684,
},
["Kill Credit: Fallen Leaves [DNT]"] = {
374685,
},
["Kill Credit: Repair Wagon [DNT]"] = {
374686,
},
["地层裂口"] = {
374687,
374689,
374693,
374694,
374696,
375453,
381638,
381639,
391204,
391206,
391217,
467066,
},
["霜石宝库推进"] = {
374688,
},
["霜石宝库放弃"] = {
374690,
},
["树影庇护所至远古林枝向下传送"] = {
374692,
},
["远古林枝至树影庇护所向上传送"] = {
374695,
},
["Time Buddies! [DNT]"] = {
374697,
374698,
374700,
374827,
374828,
397067,
397068,
397070,
397072,
400056,
},
["骑乘阿隆努斯"] = {
374701,
},
["取消骑乘阿隆努斯"] = {
374702,
},
["Nope! [DNT]"] = {
374703,
},
["炽燃聚焦"] = {
374704,
375055,
375056,
375558,
384019,
384047,
396332,
396445,
},
["Dragonriding: AdvFlyFlapUp [DNT]"] = {
374708,
},
["[DNT] Clear Fiery Focus"] = {
374712,
},
["强化心脏打击"] = {
374717,
},
["吞噬践踏"] = {
374720,
374727,
374729,
},
["鲜血强固"] = {
374721,
},
["On Abandon Cleanup [DNT]"] = {
374725,
},
["阻止速度爆发"] = {
374726,
},
["即时演算动画：吹响巨龙号角"] = {
374728,
},
["噬雷之龙的祝福"] = {
374730,
},
["湮灭蛛网"] = {
374732,
},
["加固白骨"] = {
374737,
},
["撒下大网"] = {
374738,
},
["Hunting Party 001 Aura"] = {
374740,
},
["Channel: Wind Orb (From Ground) [DNT]"] = {
374744,
},
["Fertile Soil Ping [DNT]"] = {
374746,
},
["黑锋骑士团之毅"] = {
374747,
374748,
},
["On Fail, Reset Player [DNT]"] = {
374750,
},
["[DNT] Fish Caught Aura"] = {
374752,
390889,
},
["Bronze Beam on Soil [DNT]"] = {
374757,
},
["Summon Soil Bunny [DNT]"] = {
374760,
},
["Beaver Setup [DNT]"] = {
374764,
},
["Teleport to Black Wagon Flight [DNT]"] = {
374766,
},
["Watering Soil Bunny [DNT]"] = {
374768,
},
["Channel: Wind Pillar/Tornado [DNT]"] = {
374770,
},
["Soil Bunny Becomes Plant [DNT]"] = {
374771,
420570,
},
["风暴额外充能"] = {
374780,
},
["寒冰额外充能"] = {
374781,
},
["大地额外充能"] = {
374782,
},
["10.0 Jewelcrafting Equipped Gem Tracker (DNT)"] = {
374783,
},
["Soil Bunny Growth [DNT]"] = {
374784,
},
["Soil Bunny Grows [DNT]"] = {
374785,
},
["[DNT] Flying Deathing - Wings"] = {
374786,
},
["Red Dragonflight WQ Complete [DNT]"] = {
374787,
},
["[DNT] Ordered Conversation Script"] = {
374791,
1255279,
1287022,
},
["First Anchor Conversation"] = {
374793,
},
["Second Anchor Conversation"] = {
374794,
},
["Third Anchor Conversation"] = {
374795,
},
["允许狩猎奖励目标"] = {
374800,
},
["Kill Credit - Seeds Planted [DNT]"] = {
374801,
},
["Summon Familiar Point 1 Q5"] = {
374802,
},
["[DNT] Aggro Tarasek"] = {
374804,
},
["攻击我！"] = {
374805,
},
["[DNT] Start Gleamlet Story"] = {
374807,
},
["[DNT] Start Gleamfisher Story"] = {
374808,
},
["时光旋涡"] = {
374811,
374822,
374836,
374837,
},
["炽焰护盾"] = {
374839,
374842,
377165,
377170,
377172,
377175,
377186,
392626,
},
["[DNT] Kill Credit - Locus Found"] = {
374815,
},
["狂风轰炸"] = {
374824,
374829,
374831,
},
["Vaeros Carrying Whelp [DNT]"] = {
374830,
},
["地质扫描仪故障"] = {
374833,
},
["[DNT] Send Conditioned Event"] = {
374834,
392373,
392379,
},
["召唤被驯服的秃鹫"] = {
374835,
400575,
},
["[DNT] RIVER RAPIDS RIDE: Boat Animation"] = {
374848,
},
["Summon Vulture [DNT]"] = {
374851,
},
["[DNT] Grove Defense Conversation"] = {
374857,
},
["[DNT]Titan Lightball Deactivated Aura"] = {
374858,
},
["重置玩家"] = {
374866,
},
["Ride with Gerithus Cover Spell [DNT]"] = {
374867,
385319,
},
["召唤盖里苏斯载具"] = {
374869,
385318,
},
["强制河狸之堤控制者施法"] = {
374870,
},
["Skip Race Quest [dnt]"] = {
374871,
374904,
374905,
374910,
},
["[DND] Summon Mini-Boss Water 01"] = {
374877,
},
["[DND] Summon Mini-Boss Earth 01"] = {
374878,
},
["[DND] Summon Mini-Boss Fire 01"] = {
374879,
},
["[DND] Summon Mini-Boss Branching"] = {
374880,
},
["河狸飞弹"] = {
374882,
},
["召唤麦琳瑟拉载具"] = {
374891,
},
["[DNT] AI Cast"] = {
374899,
403885,
403892,
403901,
403904,
404704,
422991,
450367,
474495,
1235046,
},
["[DNT]Reactivate Titan Lightball"] = {
374903,
},
["[DNT] Kill Credit: Totem Placed"] = {
374919,
},
["[DNT] Return Artifact"] = {
374920,
},
["鱼叉拖拽"] = {
374924,
1263604,
},
["烈焰之墙"] = {
413891,
413892,
413893,
413894,
},
["鱼叉绳子长度"] = {
374928,
1263677,
},
["光焰化形"] = {
374929,
374930,
374931,
},
["光焰化形排除"] = {
374932,
},
["冰冻化形"] = {
374933,
374934,
374935,
},
["冰冻化形排除"] = {
374936,
},
["板块化形"] = {
374937,
374938,
374939,
},
["板块化形排除"] = {
374940,
},
["雷霆化形"] = {
374941,
374942,
374943,
},
["雷霆化形排除"] = {
374944,
},
["原始收获"] = {
374945,
395009,
},
["阶段转换杂兵清除"] = {
374946,
374947,
},
["移到中心"] = {
374948,
423676,
1227640,
1227963,
},
["[DNT] Summon Scaleguard"] = {
374950,
397745,
},
["鱼反击"] = {
374952,
},
["Egg Wagon Encounter 01 Completed [DNT]"] = {
374955,
},
["Egg Wagon Encounter 02 Completed [DNT]"] = {
374956,
},
["萨贝里安之盾"] = {
374958,
},
["棱镜投影"] = {
374959,
},
["Channel: Wind to Target (Orb) [DNT]"] = {
374960,
},
["[DNT] Dummy Dest Select"] = {
374964,
},
["Channel: Wind Orb Move to Target [DNT]"] = {
374965,
},
["鱼突然离开"] = {
374967,
386349,
},
["熔炉风暴"] = {
374969,
375209,
375211,
375212,
375213,
375243,
375244,
375957,
375958,
377994,
377995,
},
["[DNT] Periodic Summon Attackers"] = {
374972,
374973,
374974,
374976,
},
["Hunting Party 001 Phase Aura"] = {
374975,
},
["死亡吐息"] = {
374982,
375309,
375435,
375468,
375756,
386928,
469063,
},
["[DNT] Ohn'ahra Ritual"] = {
374984,
374987,
374988,
374995,
374996,
},
["Channel: Wind to Target (Chest to Chest) [DNT]"] = {
374985,
},
["青铜时光之锁"] = {
375012,
},
["刚刚结束骑乘"] = {
374991,
},
["[DNT] Q2ABC Accept Conversation"] = {
374992,
429800,
},
["熔炉之怒"] = {
376089,
376090,
376157,
},
["Impaled Furbolg Visual (DNT)"] = {
374997,
},
["[DNT] Trigger Seshteng Clone"] = {
374999,
},
["Arcane Tome Trigger"] = {
375000,
},
["Arcane Protector Knockback [DNT]"] = {
375004,
},
["[DNT] Hold Fish Bag"] = {
375006,
},
["[DNT] Energy Controller"] = {
375013,
376225,
387658,
420044,
421449,
436590,
442516,
471505,
474349,
1217202,
1219441,
1225414,
1239034,
1246122,
1257203,
1257511,
1257527,
1290425,
},
["Channel: Earthquake Punch [DNT]"] = {
375014,
},
["闪电路径"] = {
375016,
375018,
375020,
379050,
},
["地震重击"] = {
375017,
},
["Jeweler's Specs T2 Test"] = {
375023,
},
["Permanent Feign Death (Impaled)"] = {
375026,
},
["Summon: Egg Wagon [DNT]"] = {
375028,
},
["Channel: Earthquake Tremors [DNT]"] = {
375029,
},
["[DNT] Absorbing Boon"] = {
375030,
},
["Summon Random Gem (DNT)"] = {
375031,
},
["库洛格攻击"] = {
375032,
},
["护送货车"] = {
375034,
},
["[DNT] Imbu Headdress"] = {
375037,
},
["Make Sabellian Guardian Cast Shield [DNT]"] = {
375038,
},
["Dragon Shovel Long [DNT]"] = {
375039,
},
["Make Sabellian Guardian Stop Shield [DNT]"] = {
375040,
},
["Dragonspawn Herbalism Straw Hat [DNT]"] = {
375042,
381260,
},
["号角投掷"] = {
375058,
},
["End Event [DNT]"] = {
375062,
392062,
},
["抛射岩浆"] = {
375064,
375068,
},
["Tuskarr Carry Wood [DNT]"] = {
375070,
},
["[DNT]Water Elemental Beam"] = {
375073,
},
["半人马狩猎进度小"] = {
375077,
},
["宝库屏障钥匙"] = {
375078,
},
["回旋之怒"] = {
375079,
375080,
},
["[DNT]Water Elemental Area Trigger Visuals"] = {
375081,
},
["小蜘蛛"] = {
375083,
452226,
},
["狂龙之怒"] = {
375087,
},
["伊吉"] = {
408961,
},
["Cosmetic - Love - Mini Heart"] = {
375093,
1304236,
},
["撕裂肌腱"] = {
375094,
},
["骨锻弩"] = {
375102,
},
["先锋的皮革靴子"] = {
375103,
},
["先锋的皮革护腕"] = {
375104,
},
["先锋的皮革外套"] = {
375105,
},
["开拓者的鳞片靴子"] = {
375106,
},
["开拓者的鳞片护腕"] = {
375107,
},
["开拓者的鳞片外衣"] = {
375108,
},
["命缚胸甲"] = {
375109,
},
["命缚之靴"] = {
375110,
},
["命缚手套"] = {
375111,
},
["命缚帽子"] = {
375112,
},
["命缚裤子"] = {
375113,
},
["命缚肩章"] = {
375114,
},
["命缚腰带"] = {
375115,
},
["命缚束腕"] = {
375116,
},
["焰触链甲"] = {
375117,
},
["焰触便鞋"] = {
375118,
},
["焰触护手"] = {
375119,
},
["焰触头盔"] = {
375120,
},
["焰触护腿"] = {
375121,
},
["焰触肩甲"] = {
375122,
},
["焰触腰链"] = {
375123,
},
["焰触腕扣"] = {
375124,
},
["猎龙者之弓"] = {
375125,
},
["獠牙装饰"] = {
375159,
},
["毒化护甲补丁"] = {
375160,
},
["强固护甲片"] = {
375164,
},
["皮革缝制战鼓"] = {
375168,
},
["石壳之皮"] = {
375173,
},
["沼泥之皮"] = {
375174,
},
["地耀之鳞"] = {
375178,
},
["霜冻之鳞"] = {
375179,
},
["鲜花篮"] = {
375181,
},
["耐用背包"] = {
375182,
},
["剥皮师的帽子"] = {
375183,
1237569,
},
["珠宝匠的护具"] = {
375184,
},
["防护手套"] = {
375185,
},
["韧性工作服"] = {
375186,
},
["锻造用围裙"] = {
375187,
},
["炼金师之帽"] = {
375188,
},
["光耀风帽"] = {
375197,
},
["萎烂书典"] = {
375199,
},
["利爪撕裂"] = {
375201,
454613,
},
["[DNT] Fish Storytime Choice"] = {
375203,
},
["[DNT]Transform Water Elementals"] = {
375206,
},
["Elemental Stomp - Jump Land"] = {
375207,
},
["抛射岩浆保护"] = {
375210,
},
["[DNT]Water Walk Draenor Water Elementals"] = {
375217,
},
["诺库德攻击"] = {
375221,
},
["Send Event Credit Large"] = {
375225,
},
["[DNT] Close Rift"] = {
375239,
},
["自动售货机Mk.VI型"] = {
375246,
},
["腐朽精华"] = {
375259,
},
["烈焰实体化"] = {
375265,
},
["帮红玉圣地卫士抛光"] = {
375269,
},
["Send Event - Bait"] = {
375271,
},
["Polished! [DNT]"] = {
375277,
425224,
},
["灼热炮火"] = {
375279,
375280,
375281,
375282,
375283,
},
["消灭失落的羊羔"] = {
375284,
},
["[DNT]Water Elemental Beam Aura Cancel"] = {
375288,
},
["召唤深邃浮龙"] = {
375294,
},
["灌能打击"] = {
375296,
375363,
},
["大地守护者的宝库锁链"] = {
375300,
375301,
375304,
375305,
376895,
393152,
},
["[DNT] Ping RP"] = {
375308,
375862,
},
["采摘"] = {
375310,
1260304,
},
["Fishing (Mechagon Pole + Azsuna Bobber) [DNT]"] = {
375314,
},
["[DNT] On Abandon, Reset"] = {
375315,
375334,
1220792,
},
["[DNT] Burst!"] = {
375325,
},
["大地守护者的宝库"] = {
375326,
393221,
393252,
},
["地质吐息"] = {
376677,
},
["[DNT] Empty Energy"] = {
375328,
},
["风之引导"] = {
375329,
},
["迷时小鸭子"] = {
375336,
},
["恢复中……"] = {
375339,
},
["[DNT] Ping Rymek"] = {
375340,
},
["[DNT] Kill the Wind"] = {
375354,
},
["狂乱！"] = {
375359,
},
["腐朽"] = {
375360,
},
["[DNT] Generic Sound Squisher - Creature Crusher"] = {
375362,
},
["[DNT] Generic Sound Squisher - Waterfall Silencer"] = {
375364,
},
["赋新源生"] = {
375365,
383191,
},
["[DNT] Instant Transform"] = {
375367,
},
["Cosmetic - Invisibility - Naleidea Clone 4 Ready1H Breakable (Out of Combat)"] = {
375368,
},
["Move On [DNT]"] = {
375371,
},
["雷电符文"] = {
375373,
},
["思乡"] = {
375374,
},
["煤烟"] = {
375380,
},
["Kill credit: Ch 03 - 06 -  Funeral Offering"] = {
375382,
},
["[DNT] Ping Murloc"] = {
375383,
},
["[DNT] Hourglass Beam"] = {
375386,
},
["页岩之矛"] = {
375387,
},
["清理杂草"] = {
375390,
375531,
375532,
415165,
452941,
462611,
},
["雪花纷飞"] = {
375391,
},
["Pulling Weeds [DNT]"] = {
375392,
415162,
453418,
1270896,
},
["永燃火焰之心"] = {
375393,
},
["奇迹般地不活跃"] = {
375394,
},
["永燃火焰的火花"] = {
375396,
},
["急速装填"] = {
375398,
},
["蛮勇者"] = {
375399,
},
["[DNT] - Invisible Suicide - Part 1"] = {
375400,
},
["敢于冒险"] = {
375402,
},
["大发雷霆"] = {
375403,
449201,
449202,
},
["Look for Things [DNT]"] = {
375404,
},
["[DNT] - Invisible Suicide - Part 2"] = {
375405,
},
["黑曜壁垒"] = {
375406,
},
["准备防御"] = {
375407,
},
["[DNT] Summon Ysera"] = {
375410,
},
["旋转水流"] = {
375414,
},
["10.0 Thaldraszus - Main - Ch05 - Race - Speed bump LARGER - KRB"] = {
375415,
},
["火焰符文"] = {
375419,
},
["刨花"] = {
375420,
},
["冰霜符文"] = {
375421,
},
["[DNT] Spawn Lasher"] = {
375425,
},
["生命吐息"] = {
375427,
375523,
375743,
386927,
},
["唤醒火焰"] = {
375428,
376922,
384118,
},
["召唤希弗·灭计"] = {
375440,
375442,
},
["痛击横扫"] = {
375443,
},
["召唤威姆西·闲轮"] = {
375454,
375456,
},
["zOld - [PH] White Woodpecker (REUSE)"] = {
375464,
},
["珊索克的供品"] = {
375466,
},
["受到打扰"] = {
375467,
375474,
},
["尊可汗的供品"] = {
375470,
},
["提嘉里的供品"] = {
375472,
},
["索姆尼乌斯"] = {
375496,
},
["召唤雷灵"] = {
375504,
},
["[DND] Create Area Trigger - Fire in the skies"] = {
375505,
},
["欢欣之吼"] = {
375507,
375508,
},
["召唤斯努基"] = {
375512,
376779,
},
["召唤克兰基·扳谜"] = {
375513,
376026,
},
["召唤马多克·缝针"] = {
375515,
375516,
},
["长期飞行"] = {
375517,
},
["Kill Credit: Weeds 02 [DNT]"] = {
375518,
},
["Kill Credit: Weeds 03 [DNT]"] = {
375519,
},
["内在魔法"] = {
375520,
},
["[DNT] Ping Dragons"] = {
375526,
},
["山脉塑造者"] = {
375528,
},
["[DNT]Primalist Water Sphere FX"] = {
375530,
},
["Speed 1 [DNT]"] = {
375533,
},
["[DNT] Channel: Water to Target"] = {
375540,
},
["原生抗性"] = {
375544,
387227,
},
["Speed 2 [DNT]"] = {
375545,
},
["Speed 3 [DNT]"] = {
375546,
},
["Speed 4 [DNT]"] = {
375548,
},
["[DNT]Bunny Dummy Cave Aura"] = {
375552,
},
["Impaled by Djaradin Spear [DNT]"] = {
375563,
},
["好滑！"] = {
375572,
},
["西风猛击"] = {
375580,
376099,
376106,
376107,
376109,
376111,
376114,
389790,
390136,
},
["永恒传送门"] = {
375584,
375588,
1233091,
1233092,
1256360,
},
["Dragonriding: AdvFlyLeft [DNT]"] = {
375586,
},
["古怪生长"] = {
375606,
},
["强劲暴风雪"] = {
375599,
375621,
376671,
},
["帕里布留斯"] = {
375600,
},
["尖片"] = {
375605,
383455,
394000,
408551,
},
["冰冻焦点"] = {
375617,
},
["Egg Wagon Dies [DNT]"] = {
375623,
},
["Gain Egg Wagon Death Area Trigger [DNT]"] = {
375624,
},
["[PH] Orb Spell"] = {
375635,
375640,
375641,
},
["Egg Wagon Death Ping [DNT]"] = {
375639,
},
["[PH] Brown Flowered Porcupine"] = {
375644,
},
["悬浮之沙"] = {
375646,
},
["狂野喷发"] = {
375647,
375652,
},
["强能之沙"] = {
375648,
375651,
},
["变换流沙"] = {
375655,
375657,
375664,
},
["Flying Creatures: FlySitGroundDown  [DNT]"] = {
375658,
},
["On Start [DNT]"] = {
375661,
395850,
},
["Egg Wagon Death Insurance Ping [DNT]"] = {
375662,
},
["Dragonriding: Settle (One-Shot) [DNT]"] = {
375663,
},
["[DNT] Ezrigeth Personal Phase"] = {
375665,
},
["Dragonriding : FlyToGroundSettle [DNT]"] = {
375666,
},
["Gnoll 01 Hit [DNT]"] = {
375667,
},
["Gnoll 02 Hit [DNT]"] = {
375668,
},
["[DND] Create Area Trigger - Turret"] = {
375669,
},
["Gnoll 03 Hit [DNT]"] = {
375673,
},
["Sneaky Phial Duration Enforcer (DNT)"] = {
375674,
},
["[DNT] Cancel Personal Phase"] = {
375675,
},
["发送熟悉的东西"] = {
375676,
},
["On Ready[DNT]"] = {
375677,
},
["Remove all Debuffs [DNT]"] = {
375678,
},
["Read Magical Tome(01) (ChannelDirected) [DNT]"] = {
375679,
},
["加入一罐香料"] = {
375680,
375681,
375723,
},
["Explorers Wagon Loaded with Dragon Crate [DNT]"] = {
375682,
},
["强力风暴"] = {
375683,
388650,
},
["Generic Cast Bronze Magic[DNT]"] = {
375688,
434527,
},
["Event Conversation"] = {
375692,
375693,
375741,
375745,
376916,
376919,
376985,
376986,
},
["[DNT] Lukh visibility"] = {
375695,
},
["Player Condition Test Aura [DNT]"] = {
375696,
},
["库洛格召唤风暴"] = {
375704,
},
["沉重猛击"] = {
375719,
387083,
1231049,
},
["Battlefield - While Running In [DNT]"] = {
375720,
},
["碧蓝精华迸发"] = {
375721,
},
["暴怒龙卷风"] = {
375730,
376176,
},
["精制之皮 - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
375731,
},
["静滞仪式"] = {
375732,
375738,
},
["风之祝福长矛"] = {
375734,
},
["[DNT] Create Healing Trigger"] = {
375735,
},
["[DNT] Create Debuff Trigger"] = {
375737,
},
["[DNT] Breath of Life"] = {
375744,
},
["[DNT] Summon Healing Bunny"] = {
375746,
},
["(Cosmetic) Might of the Forge"] = {
375747,
375755,
},
["大锅烟雾"] = {
375753,
391427,
},
["猛犸陷阱"] = {
375754,
375803,
},
["[DNT] Summon Debuff Bunny"] = {
375758,
},
["豺狼人木槌"] = {
375759,
},
["[DNT] Breath of Death"] = {
375760,
},
["[DNT] Periodic Breath of Life"] = {
375761,
},
["[DNT] Periodic Breath of Death"] = {
375762,
},
["精制之皮 - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
375763,
},
["加入一篮香料"] = {
375764,
375765,
375766,
},
["虚空尖啸"] = {
393919,
1232343,
1232348,
1232359,
},
["加入一锅香料"] = {
375769,
375771,
375774,
},
["鳞腹鲭鱼诱饵"] = {
375773,
},
["[DNT] Strafe Test"] = {
375775,
},
["千噬水虎鱼诱饵"] = {
375782,
},
["魔法之泉"] = {
375783,
408083,
411212,
},
["时光龙头鱼诱饵"] = {
375786,
},
["天蓝刺皮鱼诱饵"] = {
375787,
},
["Conversation: Left A [DNT]"] = {
375788,
},
["Conversation: Left B [DNT]"] = {
375790,
},
["Despawn Summons - quest abandon spell [DNT]"] = {
375791,
},
["砂砾精华"] = {
375793,
},
["贮藏能量"] = {
375796,
},
["憎恨不息"] = {
375797,
},
["Conversation: Right [DNT]"] = {
375800,
},
["Channel: Carry Raw Meat [DNT]"] = {
375804,
408191,
},
["Cosmetic Timer Overhead"] = {
375807,
},
["Channel: Carry Cooked Meat [DNT]"] = {
375808,
424013,
},
["Channel: Carry Dead Drakonid [DNT]"] = {
375811,
},
["[DNT] Summon tuskarr Warrior"] = {
375814,
},
["龙裔威胁"] = {
375815,
},
["[DNT] Summon Tuskarr Warrior"] = {
375816,
},
["[DNT] Channel: Water Orb"] = {
375818,
},
["Conversation: Wrathion Leaves [DNT]"] = {
375822,
},
["巢穴守护者"] = {
375823,
376733,
376995,
398953,
398975,
398976,
399976,
399977,
399978,
399989,
399992,
399994,
399995,
399996,
399997,
399998,
399999,
400001,
400002,
400003,
400005,
400041,
400042,
400044,
400045,
400211,
400212,
400213,
400214,
400216,
400545,
},
["Djaradin Execute [DNT]"] = {
375826,
},
["爆发突涌"] = {
375830,
375847,
375848,
375850,
375851,
},
["巢穴守护者的巨杖"] = {
380178,
380488,
},
["Carry Black Dragon Eggs [DNT]"] = {
375833,
},
["Execute Flavor Trigger [DNT]"] = {
375836,
},
["[DNT]Mara Channel"] = {
375849,
},
["Channel: Carry Dragon Crystal [DNT]"] = {
375853,
},
["[DNT] Throw Chakram"] = {
375854,
},
["[DNT] Conjure Sun Orb"] = {
375856,
},
["Channel: Throw Dragon Crystal [DNT]"] = {
375857,
},
["Kill Credit: Weapons [DNT]"] = {
375859,
},
["[DNT] Channel: Earth (ChannelCastOmni)"] = {
375861,
},
["Start RP [DNT]"] = {
375866,
399050,
403718,
418768,
422482,
422496,
423893,
},
["致死石爪"] = {
375870,
378783,
380180,
},
["[DNT] Generic Sound Squisher - Wind Silencer"] = {
375880,
},
["岩浆喷发"] = {
389390,
},
["[DNT] Throw Meat"] = {
375895,
375897,
},
["[DNT]Cancel Mara's Beam"] = {
375896,
},
["保存场景战役GUID"] = {
375906,
},
["藏宝图：索德拉苏斯"] = {
387040,
},
["小科骑乘"] = {
375921,
},
["Removing Egg [DNT]"] = {
375925,
},
["隐藏收缩"] = {
375930,
412585,
412586,
},
["烤肉"] = {
375932,
375933,
},
["一瓶信息素"] = {
383128,
},
["[DNT] Channel Water: Pylon"] = {
375940,
},
["Channel: Lava Beam [DNT]"] = {
375941,
},
["头槌冲锋"] = {
375944,
375945,
},
["冰川涌动"] = {
395426,
454668,
},
["Lava Trail [DNT]"] = {
375960,
},
["事件：剑齿兽"] = {
375966,
},
["事件：角行鸟"] = {
375980,
},
["[DNT]Visual"] = {
375987,
1264324,
},
["精确扫击"] = {
375988,
},
["召唤麦琳瑟拉"] = {
375992,
376006,
376011,
},
["魔力之种"] = {
375993,
376004,
376005,
376007,
376010,
376012,
},
["次级恐惧"] = {
375997,
375998,
},
["次级狂热"] = {
375999,
376000,
},
["[DNT] Kill Credit (Eager)"] = {
376001,
},
["复活伙伴"] = {
376002,
},
["急速孵化"] = {
376592,
376599,
380181,
},
["[DNT] Boss Ward - Apply Max Stacks"] = {
376017,
},
["召唤尊可汗"] = {
376018,
376019,
376294,
390809,
390811,
},
["End RTC: Ruby Oathstone [DNT]"] = {
376021,
},
["Start RTC: Raszageth Arrival [DNT]"] = {
376022,
},
["Start RTC: Ruby Oathstone [DNT]"] = {
376023,
},
["召唤伊其·摇火"] = {
376025,
376028,
},
["驭空术"] = {
376027,
406095,
415581,
445964,
459188,
1227904,
},
["风暴的化身"] = {
376030,
376033,
437134,
},
["贝丽卡的报告"] = {
376040,
},
["“备受鼓舞”"] = {
376051,
},
["[DNT]Water Elemental Channel"] = {
376057,
},
["咒法风魔"] = {
376064,
},
["Raven Transform [DNT]"] = {
376065,
},
["Channel: Red Dragon Magic (ChannelCastOmni) [DNT]"] = {
376071,
},
["[DNT] Kill Credit: Frogs Released"] = {
376072,
},
["勇士之矛"] = {
376079,
376080,
376081,
376083,
376084,
1261759,
1271980,
1271981,
1271982,
1298908,
1298909,
1298910,
1298915,
1298917,
},
["勇士的长枪锁链"] = {
376085,
},
["倾斜棱镜"] = {
376092,
},
["托木尔的报告"] = {
376093,
},
["莱萨杰丝的毁灭"] = {
376094,
376095,
},
["瑟什滕的报告"] = {
376096,
386067,
},
["Convergent Prism - Beam Visual (Red) (DNT)"] = {
376100,
},
["Life Pools Landing Timeline Scene [DNT]"] = {
376108,
},
["Attack2HL>CombatWound/Parry2HL"] = {
376110,
},
["Sparring Aura: Attack2HL (Wound/Parry)[DNT]"] = {
376112,
},
["收起来"] = {
376113,
},
["风之气息"] = {
376115,
465539,
1216765,
1217137,
},
["Cosmetic - Storm State and Name Override [DNT]"] = {
376116,
},
["忽略战斗，直至达到90%生命值"] = {
376119,
},
["堡垒反冲"] = {
376123,
},
["End RTC: Alexstrasza Wrathion Argument [DNT]"] = {
376130,
},
["Start RTC: Alexstrasza Wrathion Argument [DNT]"] = {
376131,
},
["角行鸟恢复"] = {
376132,
},
["Life Pools Landing Timeline Scene End [DNT]"] = {
376135,
},
["Summon Laser Stalker (DNT)"] = {
376136,
},
["Ping Eagle [DNT]"] = {
376139,
},
["召唤魔法工具"] = {
376142,
},
["Talk>Salute [DNT]"] = {
376143,
},
["[DNT] Summon decay ooze"] = {
376145,
},
["Talk>Cheer [DNT]"] = {
376146,
},
["Conversation Aura: Talk/Salute/Cheer/Laugh [DNT]"] = {
376147,
},
["精神澄澈"] = {
376150,
},
["驮骡哨子"] = {
376152,
},
["旋转棱镜"] = {
376155,
},
["Channel: Centaur Dig [DNT]"] = {
376161,
},
["冥狱猎犬挖掘"] = {
376162,
},
["本源奥秘"] = {
376164,
},
["击退自己20-50码"] = {
376165,
384077,
1213574,
},
["巨龙传承"] = {
376166,
},
["投掷实验制剂"] = {
376169,
},
["切换棱镜"] = {
376172,
},
["永恒领域"] = {
376177,
376271,
376273,
376350,
},
["Convergent Prism - Beam Visual (Green) (DNT)"] = {
376178,
},
["生命之力治愈者"] = {
376179,
},
["Convergent Prism - Beam Visual (Blue) (DNT)"] = {
376180,
},
["召唤风之气息"] = {
376181,
},
["原始亲和"] = {
377329,
},
["腐朽蔓延"] = {
376190,
},
["腐朽变形"] = {
376191,
376201,
},
["实验制剂"] = {
376193,
},
["倒转时光流"] = {
376197,
376205,
376211,
},
["恰逢其时"] = {
376204,
},
["延缓伤害"] = {
376207,
1239574,
},
["束缚幼龙灵魂"] = {
376215,
},
["麦琳瑟拉的报告"] = {
376216,
},
["暗影幽灵视觉状态，蓝色束缚"] = {
376217,
},
["蒸汽箭雨"] = {
376230,
},
["Dreadlord Transform Visual"] = {
376219,
},
["Camp Nowhere Quest Aura [DND]"] = {
376220,
},
["腐尸"] = {
376227,
},
["埃辛诺斯战刃"] = {
376228,
381618,
470130,
},
["感知灵魂能量"] = {
376229,
},
["腐朽喷洒"] = {
376231,
},
["Camp Antonidas Quest Aura [DND]"] = {
376232,
},
["Iskaara Quest Aura [DND]"] = {
376234,
},
["Ronin's Shield Quest Aura [DND]"] = {
376235,
},
["共鸣领域"] = {
376236,
},
["诺兹多姆的讲义"] = {
376237,
},
["恩惠时刻"] = {
376239,
},
["越时魔法"] = {
376240,
},
["撤销施法：挑战黑爪"] = {
376243,
},
["Water Elemental Spell>Dodge [DNT]"] = {
376244,
},
["Sparring Aura: AttackUnarmed/Water Elemental Spell [DNT]"] = {
376245,
},
["符文掌控"] = {
376251,
},
["[DNT] Spar"] = {
376253,
376254,
},
["[DNT/Unused] AI Cast Flowery"] = {
376261,
},
["[DNT] Kill Credit (Froggy)"] = {
376262,
},
["[DNT]Leave Area, play RTC1"] = {
376265,
},
["潜地打击"] = {
376266,
376272,
376274,
457455,
457458,
457461,
},
["Timeport to Temporal Conflux from race/Black Empire end [DNT]"] = {
376269,
},
["[DNT] Kill Credit (Caring)"] = {
376270,
},
["Channel: Water from Target, Steam on target [DNT]"] = {
376275,
},
["顶级猎人"] = {
376281,
376283,
385742,
},
["勇猛证明"] = {
376282,
376284,
},
["挑战号角"] = {
376286,
},
["召唤泰瓦恩"] = {
376288,
381939,
381940,
387164,
387744,
387825,
387885,
388910,
388934,
389361,
389362,
397181,
397200,
397203,
},
["Summon Storm Elemental [DNT]"] = {
376289,
},
["漩涡恐惧"] = {
376290,
},
["势不可挡的漩涡"] = {
376291,
},
["[DNT]Podlings Throwing Things"] = {
376297,
},
["Exclamation>Laugh [DNT]"] = {
376298,
},
["Exclamation>No [DNT]"] = {
376299,
},
["Exclamation>Yes [DNT]"] = {
376301,
383206,
},
["Conversation Aura: Talk/Point/Question/Exclaim [DNT]"] = {
376303,
459737,
},
["Channel: Water, swirl on target  [DNT]"] = {
376305,
},
["[DNT] Summon Eagle"] = {
376314,
},
["积雷充能"] = {
377893,
},
["骑乘法术书"] = {
376316,
376320,
},
["火焰进球"] = {
376317,
},
["控制法术书"] = {
376318,
},
["商栈任务启动 - 教学与每月"] = {
376322,
},
["萨弗拉斯，炎魔拉格纳罗斯之手"] = {
376328,
376409,
376414,
376420,
376428,
},
["时光宝珠"] = {
376329,
},
["Kill Credit: Fly to Obsidian Bulwark [DNT]"] = {
376338,
},
["Channel: Frost Breath to Target [DNT]"] = {
376340,
421625,
},
["Despawn Guardians [DNT]"] = {
376341,
397395,
},
["Maintain Scenario (Power Struggle)"] = {
376342,
},
["学习席卡尔狩猎技能"] = {
376344,
},
["疾啸狂风"] = {
376346,
382118,
383871,
384910,
384935,
384940,
384946,
467341,
},
["即时演算动画：誓言石激活"] = {
376352,
},
["Channel: Chain of Ice, Self [DNT]"] = {
376353,
},
["Cosmetic Lightning Beam"] = {
376358,
},
["Fireflies [DNT]"] = {
376360,
},
["Dragonspawn Red Flower Crown [DNT]"] = {
376364,
},
["Dragonspawn Glasses  [DNT]"] = {
376365,
},
["[DNT] Quest Shader"] = {
376371,
},
["迷迷糊糊"] = {
376372,
},
["Summon Brackenhide Romp Questgivers (DNT)"] = {
376373,
376477,
376479,
376480,
},
["阿尔林死亡标记"] = {
376374,
},
["[DNT] Kill Credit + Fade"] = {
376375,
},
["Stand (Var 0 Only, LUltra Low Prio) [DNT]"] = {
376377,
},
["Channel: Arcane Chaos [DNT]"] = {
376378,
},
["Arcane Chaos [DNT]"] = {
376379,
},
["战争渴望"] = {
376380,
},
["Tiered Medallion Setting - Upgrade"] = {
376382,
376383,
376384,
376408,
376410,
376411,
376412,
376413,
},
["Time Punch Cover [DNT]"] = {
376386,
},
["[DNT] Ward Remove Stack"] = {
376387,
},
["[DNT] OOC Heal"] = {
376388,
376390,
376391,
},
["[DNT] Ward Remove Proc Aura"] = {
376394,
},
["[DNT] Q2AB Completed Conversation"] = {
376395,
},
["狂风进球"] = {
376396,
389483,
},
["[DNT] Q2AB Accept Conversation"] = {
376398,
},
["Arcane Blast (DNT)"] = {
376415,
376419,
},
["Hornswog Name Override [DNT]"] = {
376417,
},
["Time Punch [DNT]"] = {
376421,
376427,
376433,
376454,
376455,
376460,
376461,
376464,
376465,
376485,
376486,
377121,
377188,
377193,
377200,
377202,
377207,
377208,
377212,
377213,
377215,
377216,
377224,
377225,
377232,
377235,
377240,
377241,
377248,
377249,
377285,
377286,
377287,
377288,
377289,
377290,
377291,
377292,
377293,
377294,
377296,
377297,
377298,
377299,
377300,
377301,
377302,
377303,
377304,
377306,
377307,
386409,
388052,
388216,
389468,
389469,
389471,
394116,
394122,
394124,
394128,
394672,
394674,
394696,
394697,
394793,
394796,
394908,
394909,
395447,
395728,
395735,
},
["大地笼罩"] = {
376430,
},
["消溶血肉"] = {
376431,
},
["Emulsifying Wave"] = {
376432,
},
["Cosmetic - Attack 1H [DNT]"] = {
376436,
},
["魔典冲锋"] = {
376439,
},
["[DNT] Clans of the Plains - Quest Launch"] = {
376440,
},
["巨龙毒刃"] = {
376441,
},
["Open Garrision Tree [DNT]"] = {
376476,
},
["Tiered Medallion Setting - No More Upgrades"] = {
376447,
},
["莱萨杰丝对阵艾比西安清理"] = {
376459,
},
["生成软泥"] = {
376463,
},
["[DNT]Podlings Riding Vorquin"] = {
376466,
},
["受伤的猎人"] = {
376468,
},
["腐朽仪式"] = {
376474,
422538,
423198,
436844,
},
["管理者的狂野之旅"] = {
376478,
},
["[DNT] Kill Credit: Khansguard Akato"] = {
376481,
},
["[DNT] Play RTC: MOK - Meeting of Khans"] = {
376482,
},
["[DNT]Fire Elementals Throwing Things"] = {
376483,
},
["污染仪式"] = {
376488,
},
["Glowy [DNT]"] = {
376489,
377508,
},
["Scare Ducks [DNT]"] = {
376490,
},
["涌时兜帽"] = {
393825,
},
["震怒示意束腰"] = {
387134,
},
["震怒机遇裹腿"] = {
387334,
},
["青纹长袍"] = {
376500,
},
["青纹披肩"] = {
376502,
},
["时序布手套"] = {
376503,
},
["时序布护腿"] = {
376504,
},
["勘探员的裁就披风"] = {
376506,
},
["勘探员的布质长袍"] = {
376507,
},
["勘探员的布质便鞋"] = {
376508,
},
["勘探员的布质腕带"] = {
376509,
},
["生机荒布纱巾"] = {
376510,
},
["生机荒布法衣"] = {
376511,
},
["生机荒布便鞋"] = {
376512,
},
["生机荒布裹手"] = {
376513,
},
["生机荒布罩头"] = {
376514,
},
["生机荒布长裤"] = {
376515,
},
["生机荒布肩刺"] = {
376516,
},
["生机荒布腰带"] = {
376517,
},
["生机荒布裹腕"] = {
376518,
},
["荒布包"] = {
376528,
},
["荒布绷带"] = {
376530,
},
["粗糙的抛光布"] = {
376533,
},
["耀光刺绣线"] = {
376535,
},
["生机魔线"] = {
376538,
},
["时光魔线"] = {
387302,
387303,
387306,
},
["蓝缎内衬"] = {
387339,
396377,
},
["古铜色的防滑布"] = {
388069,
},
["荒布炼金师长袍"] = {
376543,
},
["荒布裁缝大衣"] = {
376545,
},
["龙布裁缝外衣"] = {
376546,
},
["荒布大厨帽"] = {
376547,
},
["荒布附魔师之帽"] = {
376549,
},
["荒布钓鱼帽"] = {
376551,
},
["荒布园艺帽"] = {
376553,
},
["荒布卷"] = {
376555,
},
["青纹布卷"] = {
376556,
},
["时序布卷"] = {
376557,
},
["生机荒布卷"] = {
376558,
},
["简单缝制的材料包"] = {
376560,
},
["巨龙群岛拆线"] = {
376562,
},
["集市帐篷"] = {
376569,
},
["Dragonriding: AdvFlyFlap (One-Shot) [DNT]"] = {
376572,
},
["Dragonriding: AdvFlySlowFall [DNT]"] = {
376573,
},
["艾比西安的啃噬"] = {
376576,
},
["跨界无限钻石"] = {
377219,
377470,
377471,
377472,
},
["Retreat to Back"] = {
376586,
},
["Retreat to Escape"] = {
376587,
},
["[DNT] Summon Bronze Temple Crystal - No Timeling"] = {
376588,
},
["Start RTC: Alexstrasza Raszageth Fight [DNT]"] = {
376595,
},
["[DNT] Allow Power Crystal Re-Summon"] = {
376596,
},
["启用狩猎奖励目标"] = {
376597,
},
["[DNT] Ch 4 - Q03 - Despawn Chunks"] = {
376598,
},
["破碎的自我"] = {
376601,
},
["报到"] = {
376603,
},
["Maintain Amella Outside Wingrest Embassy [DNT]"] = {
376606,
},
["Force Fly Anim Tier In Combat Aura"] = {
376608,
},
["精制之革 - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
376611,
},
["精制之革 - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
376612,
},
["精制鳞片 - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
376613,
},
["精制鳞片 - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
376614,
},
["第三看护者"] = {
376616,
},
["Start Conversation: Talking Heads 1 [DNT]"] = {
376625,
414498,
},
["Start Conversation: Talking Heads 2 [DNT]"] = {
376626,
415378,
},
["Start Conversation: Talking Heads 3 [DNT]"] = {
376627,
415380,
},
["Killed 3 Shamans Convo (DNT)"] = {
376631,
},
["奥术之灵光束"] = {
376632,
376633,
377568,
388587,
388592,
},
["钢铁之矛"] = {
376634,
376644,
376660,
376686,
376812,
},
["风暴免疫"] = {
376639,
},
["Channel: Carry Rack Spear [DNT]"] = {
376641,
},
["守护巨龙之赐"] = {
376643,
},
["地精伪装"] = {
376646,
},
["Summon Lunker (cap)"] = {
376647,
},
["[DNT] Summon Horse"] = {
376650,
},
["Hall of Aspects Attacker Ping 1"] = {
376667,
},
["Conversation 02 [DNT]"] = {
376672,
},
["Conversation 03 [DNT]"] = {
376673,
},
["Conversation 04 [DNT]"] = {
376674,
},
["时光旅行者的学识"] = {
376675,
376682,
383034,
385625,
},
["莱萨杰丝的风暴"] = {
376680,
},
["拜荒者灌注"] = {
376690,
},
["Sendrax: Run Away [DNT]"] = {
376692,
},
["Any Book Collected [DNT]"] = {
376694,
},
["时间停滞"] = {
376696,
},
["Conversation: Lava Pylon Warning [DNT]"] = {
376701,
},
["Sendrax is Tanking [DNT]"] = {
376702,
},
["Dead [DNT]"] = {
376704,
},
["爆裂护盾"] = {
376705,
376724,
},
["Cancel Egg Aura + Despawn Egg [DNT]"] = {
376707,
},
["Xius [DNT]"] = {
376709,
},
["Akxall [DNT]"] = {
376710,
},
["Zahkrana [DNT]"] = {
376711,
},
["Mother Elion [DNT]"] = {
376712,
},
["Bring Majordomo in [DNT]"] = {
376713,
},
["Channel: Sharpen Sword [DNT]"] = {
376715,
},
["Arcane Shield (DNT)"] = {
376740,
377774,
377778,
377799,
},
["[DNT] Card script"] = {
376741,
},
["Cancel: Invis [DNT]"] = {
376745,
400653,
},
["Spawn In Visuals (From Point) [DNT]"] = {
376746,
},
["Periodic Blasts (DNT)"] = {
376748,
},
["Make Invis [DNT]"] = {
376749,
},
["幼龙冲击"] = {
376750,
376789,
377319,
377873,
378318,
391423,
391452,
393403,
},
["狂风之力突袭"] = {
376758,
},
["虚无魔杖"] = {
376762,
},
["新手训练"] = {
376764,
},
["Channel: Lavastorm [DNT]"] = {
376765,
},
["Holding Offering - Right Hand (DNT)"] = {
376775,
},
["驭空术基础"] = {
376777,
441143,
},
["岩浆护盾"] = {
376780,
},
["Autolevel up to 65 (DNT)"] = {
376782,
},
["幻容形态"] = {
376785,
376787,
379034,
382916,
},
["[DNT] Sit Ground Channel"] = {
376790,
},
["宝藏堆"] = {
376791,
},
["Cosmetic - Sleep Zzz Breakable (Djaradin)"] = {
376792,
},
["投掷祭品"] = {
376793,
},
["生成球"] = {
376794,
376795,
1270603,
},
["Carrying Argali  [DNT]"] = {
376796,
},
["OnLunkerr Handler (Harpooned!)"] = {
376798,
},
["Channel: Lava (ChannelCastDirected) [DNT]"] = {
376804,
},
["洪荒狩猎之角"] = {
376806,
376810,
},
["Drake Ping (DNT)"] = {
376813,
377872,
378320,
},
["Summon Toddy (Aspects)"] = {
376816,
},
["Ping Toddy Entry (Aspects)"] = {
376820,
},
["Ping Toddy Starts Event"] = {
376821,
},
["被祭品击中"] = {
376824,
},
["[DND] Summon Ice Block Test"] = {
376826,
},
["[DNT] Stage Two Visuals"] = {
376828,
},
["Burning [DNT]"] = {
376838,
1236495,
},
["飞空打击"] = {
391093,
},
["[DNT] Ch 4 - Q01 - Chromie Area Trigger"] = {
376853,
},
["[DNT] Tell Gnoll 2 to go Aggro"] = {
376854,
},
["诺兹多姆抵达"] = {
376856,
376979,
},
["Abandon and Reset Personal Phase [DNT]"] = {
376859,
},
["静电之矛"] = {
376864,
376865,
403404,
},
["[DNT]Tyrannikus Podlings Attacking"] = {
376867,
},
["鹰隼聚焦"] = {
376870,
},
["红玉精华迸发"] = {
376872,
},
["移除宝藏"] = {
376883,
},
["Ping - Earth Warden's Vault"] = {
376886,
398084,
},
["鸣裂颠覆"] = {
376892,
376894,
},
["[DND] Fire Beam"] = {
376917,
},
["元素之锁"] = {
376923,
},
["放置祭品"] = {
376927,
},
["[DNT]Periodic Trigger for Basilton"] = {
376928,
},
["[DNT]Send Event for Basilton Squeaking"] = {
376929,
},
["发现魔法物品"] = {
376936,
},
["携带火炬"] = {
376940,
408464,
439821,
1263972,
},
["生成火炬"] = {
376941,
376945,
},
["Ping Toddy - Security System Delay"] = {
376946,
},
["Deliver Report [DNT]"] = {
376950,
},
["Weapon Spawner"] = {
376951,
},
["Ping Toddy Console 5 Complete"] = {
376952,
},
["膨胀之潮"] = {
376954,
376959,
376991,
376994,
467665,
1312843,
},
["制作地图：绝顶树冠"] = {
376957,
},
["狡诈雪球"] = {
376958,
377028,
},
["Conversation Aura: Talk/Roar/Cower/Laugh [DNT]"] = {
376960,
},
["Lapisagos's Essence - Cosmetic on Spawn - ML"] = {
376964,
},
["Cosmetic - Spell Hands [DNT]"] = {
376969,
},
["Lapisagos's Essence - Cosmetic on Death - ML"] = {
376970,
},
["[DNT] Root Burst"] = {
376976,
},
["诺兹多姆说话"] = {
376983,
376984,
},
["Validate Legacy Achievement (DND)"] = {
376987,
},
["Poa Stops Listening (DND)"] = {
376988,
},
["Verify Molten Core Story (DND)"] = {
376989,
},
["翱翔灌注"] = {
376990,
377758,
},
["Environmental Hazard: Lightning Storm [DNT]"] = {
376992,
},
["魔法行走"] = {
376993,
},
["精锐战马"] = {
376996,
},
["狂野啄击"] = {
376997,
},
["Channel: Bronze Beam to Target [DNT]"] = {
376998,
},
["Test Script Aura (DNT)"] = {
377000,
},
["动荡箭雨"] = {
377003,
},
["[DNT] Condition check trigger convo - roots pulled"] = {
377007,
},
["圣殿骑士圣印"] = {
377016,
1263252,
},
["熔火真金"] = {
377017,
1218157,
1310759,
},
["[DNT] Tracking Cleanup"] = {
377019,
392562,
},
["Summon Toddy (Samples)"] = {
377020,
},
["Ping Toddy Entry (Samples)"] = {
377021,
},
["硬化之金"] = {
377022,
},
["10.0 Dungeon - Azure Vault - Boss 2 - Draconic Illusion Rune 02 Visual"] = {
377032,
},
["致命穿刺"] = {
377033,
377040,
},
["10.0 Dungeon - Azure Vaults - Boss 2 - Draconic Illusion Rune 03 Visual"] = {
377037,
},
["10.0 Dungeon - Azure Vault - Boss 2 - Draconic Illusion Rune 04 Boss Visual"] = {
377039,
},
["Summon Battleground Buff (DNT)"] = {
377041,
},
["正义辩护"] = {
377043,
},
["狼眼无我"] = {
377044,
377051,
},
["Channel: Storm Directed [DNT]"] = {
377045,
},
["宝石投掷"] = {
377046,
377050,
},
["[DNT]Lasher Submerge/Emerge/Attack/Submerge Cosmetic"] = {
377052,
},
["雪恨圣印"] = {
377053,
1302139,
},
["共鸣湮灭"] = {
380151,
380152,
380153,
},
["引力子发射"] = {
377058,
},
["Primalist Attack (DNT)"] = {
377064,
},
["解锁内容缩放"] = {
377069,
397017,
434024,
434025,
1234839,
1234840,
},
["Ping Toddy Starts Samples Event"] = {
377070,
},
["冬寒处刑者"] = {
377073,
377074,
},
["冷血狂怒"] = {
377083,
},
["活力迸射"] = {
377086,
},
["Holding a Shoe [DNT]"] = {
377089,
},
["地平线骑手的迅捷"] = {
377090,
377143,
393983,
},
["风之隧道内部"] = {
377091,
},
["振奋寒冰"] = {
377092,
},
["飓风内部"] = {
377094,
},
["[DNT] Hold Ballista Arrow"] = {
377095,
},
["精华打击"] = {
377096,
},
["Anti-Summon Yoink [DNT]"] = {
377097,
},
["断裂之痕"] = {
377098,
377101,
377103,
},
["振奋迸发"] = {
377100,
377102,
},
["拽鱼"] = {
377104,
},
["破冰者"] = {
377105,
},
["召唤欧索利亚"] = {
377107,
377108,
},
["Ping Osoria"] = {
377109,
},
["Fire Goal Throw Visuals"] = {
377113,
},
["元素屈服"] = {
377118,
377157,
377158,
377160,
},
["Wind Goal Throw Visuals"] = {
377119,
},
["钓鱼获得法力值"] = {
377122,
},
["巨龙飞行"] = {
377168,
},
["Damage Taken Reduced by 97% [DNT]"] = {
377133,
},
["Hall of Samples Attacker Ping"] = {
377136,
},
["欧索利亚移动"] = {
377139,
},
["吸取青铜水晶"] = {
377141,
},
["[DNT] Bronze Precast Visual"] = {
377144,
424716,
},
["地平线骑手的推进"] = {
377145,
377146,
},
["Start Event - Quest 66258 [DNT]"] = {
377147,
},
["Ping Naleidea Entry (Samples)"] = {
377148,
},
["Summon Naleidea (Samples)"] = {
377149,
},
["反馈！"] = {
377150,
},
["泰坦深思"] = {
377152,
377726,
},
["利爪还击"] = {
377154,
377230,
},
["[DNT] Toss Book"] = {
377156,
1271053,
1271054,
1271070,
1271071,
},
["Khadgar Air Defense (DNT)"] = {
377342,
},
["Blaster Visual (DNT)"] = {
377162,
},
["[DNT/Unused] Ceremony: Name Override (Flowery)"] = {
377181,
},
["玩球！"] = {
377182,
},
["欧索利亚投掷"] = {
377189,
},
["历久弥坚"] = {
377190,
377192,
377195,
},
["[DNT] Toss Cupcake"] = {
377191,
},
["Ping Toddy Delayed Conversation"] = {
377197,
},
["[DNT] Toss Staff"] = {
377198,
},
["Drakonid Tank Eyepatch [DNT]"] = {
377199,
},
["巨龙窑炉"] = {
377201,
379004,
},
["[DNT] Thal - Ch 4 - Q04 - OnAccept Event"] = {
377203,
},
["雪鞋冲刺"] = {
377217,
377218,
377236,
377246,
},
["[DNT] Summon Book"] = {
377221,
},
["Hornswog Eating Sunglasses [DNT]"] = {
377227,
},
["Hornswog Wearing Sunglasses [DNT]"] = {
377231,
},
["碧空热血"] = {
377234,
383366,
1227961,
},
["冰霜雏龙之援"] = {
377250,
},
["[DND] Air Beam"] = {
377247,
},
["时间变慢了"] = {
377267,
},
["Knocked Off Cliff - 1 [DNT]"] = {
377271,
},
["Throw Offering at Ground (DNT)"] = {
377273,
},
["Captain Drine Event [DNT]"] = {
377276,
},
["Ohn'ahra Captured Visual Effects [DNT]"] = {
377282,
},
["亚妮的力量"] = {
377295,
},
["亚妮的灵巧"] = {
377305,
},
["Forget Tale of Yanikk (DND)"] = {
377308,
},
["Init Yanikk's Stat (DND)"] = {
377311,
},
["Skill Check Stat One (DND)"] = {
377312,
},
["Clear Skill Check Flag (DND)"] = {
377313,
},
["Skill Check Stat Two (DND)"] = {
377314,
},
["Skill Check Stat Three (DND)"] = {
377315,
},
["岩石抓握"] = {
377320,
},
["Knocked Off Cliff - 2 [DNT]"] = {
377330,
},
["Create Chieftain Offering (DNT)"] = {
377332,
},
["携带萨萨"] = {
377333,
377350,
},
["鱼叉绳子张力"] = {
377334,
1263582,
},
["Knocked Off Cliff - 3 [DNT]"] = {
377336,
},
["[DND] Earth Beam"] = {
377337,
},
["Khadgar Warning (DNT)"] = {
377339,
378071,
},
["飑风爆裂"] = {
377340,
377343,
},
["Ping Hyena (DNT)"] = {
377345,
},
["幼龙爆发"] = {
377346,
},
["克苏恩的神像"] = {
377349,
377355,
377357,
},
["彻骨寒意"] = {
377351,
377359,
},
["送她回家"] = {
377374,
},
["绵延寒意"] = {
377376,
},
["Dragonspawn: Sit Talk>Talk [DNT]"] = {
377377,
},
["Sit Talk>Laugh [DNT]"] = {
377379,
},
["Sit Question>Yes [DNT]"] = {
377382,
},
["狂怒尖啸"] = {
377389,
1276632,
},
["口中祭品"] = {
377391,
},
["[DNT] Play RTC: Centaur Caravan 1"] = {
377393,
},
["Sit Talk>No [DNT]"] = {
377396,
},
["Conversation Aura: Sitting Talk/Yes/No [DNT]"] = {
377397,
},
["活化灰烬"] = {
377399,
},
["钻石蟹"] = {
377401,
},
["青铜时光之锁解锁"] = {
377404,
},
["拜荒者冲锋场景"] = {
377408,
},
["Commune with Ohn'ahra [DNT]"] = {
377412,
404925,
},
["浓密烟雾"] = {
377413,
},
["灰烬爆发"] = {
377415,
},
["[DNT] Play RTC: Centaur Caravan 2"] = {
377416,
},
["[DNT]10_Thal_PLACEHOLDER_MainCh4LostInTime_JSS"] = {
377418,
},
["Tutaqan Conditional Transform [DNT]"] = {
377428,
},
["[DNT] Play RTC: Centaur Caravan 3"] = {
377429,
},
["credit [dnt]"] = {
377431,
382645,
382646,
382647,
382649,
386610,
396603,
445894,
445895,
445896,
},
["Qipi Conditional Transform [DNT]"] = {
377433,
},
["Ping Summons  - Romp Done and Parked (DNT)"] = {
377434,
},
["Ping Summons  - Everyone in Position (DNT)"] = {
377437,
},
["正在升级"] = {
377439,
377647,
377649,
377651,
377652,
417931,
},
["气流强音"] = {
377441,
377555,
377556,
377558,
377569,
377767,
},
["被水果覆盖"] = {
377442,
},
["投掷巨龙果"] = {
377443,
},
["Trigger Throw Dragonfruit [DNT]"] = {
377446,
},
["烈焰彩饰"] = {
397331,
397335,
397347,
397348,
397349,
397350,
397351,
397352,
397353,
},
["噬雷之龙的恩赐"] = {
382091,
},
["轰鸣红玉"] = {
382095,
382096,
},
["元素姿态：土"] = {
377458,
},
["癫狂伤逝火炬"] = {
382256,
382257,
396434,
},
["渴念祷告"] = {
382417,
395715,
},
["怨恨风暴"] = {
396679,
},
["视线斜掠"] = {
377478,
},
["风暴腐蚀"] = {
377480,
377487,
400367,
400368,
},
["Kodethi/Dervishian Intro Conversation"] = {
377481,
},
["群岛强风解锁"] = {
377485,
378099,
},
["时光利刃"] = {
377486,
},
["恩姆格尔"] = {
377502,
},
["梦境投影"] = {
377543,
427349,
},
["割魂索命"] = {
377514,
1242654,
1244519,
},
["重置狩猎行动001追踪任务"] = {
377517,
},
["席卡尔长矛投掷"] = {
377518,
},
["爆燃追击"] = {
377521,
377522,
1253511,
},
["鱼叉胜利拉拽视觉"] = {
377533,
},
["[DNT] Rallied to Victory"] = {
377534,
},
["Master Aura Controller"] = {
377536,
},
["死亡朽烂"] = {
377537,
377540,
},
["爆燃之地"] = {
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
["红色魔法灌注"] = {
377544,
},
["火焰控制者"] = {
377545,
},
["风暴控制者"] = {
377548,
},
["寒冰控制者"] = {
377549,
},
["大地控制者"] = {
377550,
},
["Visage Combat Tracker [DNT]"] = {
377553,
},
["藤蔓鞭挞"] = {
377559,
458497,
},
["时光爆发"] = {
377565,
},
["射击场载具"] = {
377564,
},
["Conversation Aura: Talk/Point/Question/Yes/No/Cheer [DNT]"] = {
377567,
},
["[DND] Water Beam"] = {
377575,
},
["Collect Chieftain Offering (DNT)"] = {
377576,
},
["腐烂回响"] = {
377580,
},
["胜利者的王冠"] = {
377581,
377797,
401572,
},
["焕脓伤口"] = {
377585,
},
["食尸鬼狂热"] = {
377587,
377588,
377589,
},
["上古神力"] = {
377590,
377591,
441969,
469994,
},
["病变"] = {
377592,
},
["飞跃冲击"] = {
377595,
377604,
377660,
},
["Ancient Hint Convo (DNT)"] = {
377601,
},
["巨龙撕扯"] = {
377609,
},
["被驯服"] = {
377613,
439006,
},
["[DNT] Ley Line Kill Credit"] = {
377622,
},
["狂暴：无拘狂暴"] = {
377623,
},
["Ping Toddy Ch2Q1 Accept"] = {
377630,
},
["[DNT] Decay Infection Kill Credit"] = {
377631,
},
["Ping Toddy Ch2Q1 Staff Received"] = {
377632,
},
["Wind Cast - generic, hands, 1.5 second cast [DNT]"] = {
377635,
},
["无餍狂刃"] = {
377637,
},
["荒谬的奢靡幸运指环"] = {
377639,
},
["白骨解离"] = {
377640,
},
["Disintegration Halo TEST"] = {
377643,
},
["变幻放射"] = {
377648,
},
["督军莎尔佳充能"] = {
377650,
},
["Battle Roar>Dodge [DNT]"] = {
377653,
},
["Sparring Aura: AttackUnarmed/Battle Roar [DNT]"] = {
377654,
},
["[DNT] Guidance Visuals"] = {
377657,
378844,
},
["电化之颌"] = {
377658,
393898,
},
["Titan Door Beam 1"] = {
377664,
},
["递归时间之流"] = {
377665,
},
["Holding Offering - Left Hand (DNT)"] = {
377666,
},
["[DNT] Gnoll Holding Meet/Channeling Emote"] = {
377667,
},
["长久羁绊"] = {
377668,
},
["[DNT] Nova Visual"] = {
377672,
439029,
},
["Time Mote Visual [DNT]"] = {
377673,
},
["Cosmetic - Stuck in a Trap"] = {
377681,
},
["阅读石板"] = {
377687,
},
["回收的蛛形地雷"] = {
377689,
377701,
},
["油门到底"] = {
377696,
},
["Wind Cast - generic, hands, 8 sec cast [DNT]"] = {
377706,
},
["回旋急冲解锁"] = {
377709,
},
["Channel: Earth Pool + Throw Orbs - Missile [DNT]"] = {
377716,
},
["Channel: Earth Pool + Throw Orbs [DNT]"] = {
377717,
},
["古旧构造"] = {
377723,
},
["系统易伤"] = {
377724,
},
["[DNT] Tuskarr Hold Ladle"] = {
377725,
},
["DEPRECATE - Boy Are My Wings Tired [DNT]"] = {
377730,
},
["舌击"] = {
377731,
},
["Spawn Hidden Creature - Event 001"] = {
377733,
},
["[DNT] Funeral Boat Base Visual"] = {
377734,
},
["[DNT] Funeral Boat Visuals"] = {
377735,
},
["[DNT] Funeral Boat QUEST Visual"] = {
377736,
},
["Recently Judged (DNT)"] = {
377740,
},
["否定评判"] = {
377744,
},
["肯定评判"] = {
377746,
},
["泥沼怪崛起！"] = {
377747,
378121,
},
["Centaur Hunt Hidden Creature Area Trigger 001"] = {
377748,
},
["肮脏的泥沼怪"] = {
377750,
},
["Convergent Prism - Beam Visual (Yellow) (DNT)"] = {
377751,
},
["鳞长杉多弗伦出发"] = {
377753,
},
["Convergent Prism - Beam Visual (Orange) (DNT)"] = {
377754,
},
["Convergent Prism - Beam Visual (Purple) (DNT)"] = {
377756,
},
["闪烁爆发"] = {
377759,
},
["静滞气泡陷阱冻结"] = {
377764,
},
["鳞长薇莉迪亚出发"] = {
377768,
},
["[DEPRECATED] Kill Credit: Key [DNT]"] = {
377773,
},
["狂暴：刚毅"] = {
377779,
},
["骨骼碎裂"] = {
377780,
},
["令人迷惑的视觉"] = {
377782,
},
["喂食野生的灌木果"] = {
377783,
377899,
},
["Remove Aura [DNT]"] = {
377785,
377788,
},
["驱散玩家增益效果"] = {
377790,
},
["玩家增益效果"] = {
377794,
},
["Ping Charm"] = {
377795,
397271,
},
["冻结射线"] = {
377798,
},
["最近被喂过"] = {
377800,
},
["Knockdown + Event (DNT)"] = {
377803,
},
["AI Cast：10Z1-WQ09"] = {
377815,
},
["大地吞噬"] = {
377820,
377821,
},
["Crack Open Ice Hole [DND]"] = {
377833,
},
["Naleidea Interactibility Ping"] = {
377834,
},
["无尽之海的恩赐"] = {
377836,
378997,
},
["吸引蠕虫脉冲"] = {
377841,
},
["Sand Trap Appearance [DNT]"] = {
377843,
},
["Dracthyr Reaction Aura [DNT]"] = {
377845,
},
["Channel: Sleep Zzz Breakable (With Aggro Change"] = {
377846,
},
["Dracthyr Reaction Ping [DNT]"] = {
377848,
},
["被困的鸭子"] = {
377851,
},
["不稳定的时间"] = {
377853,
389002,
},
["割喉"] = {
377854,
},
["Timeport [DNT]"] = {
377856,
},
["感染喷吐"] = {
377857,
377859,
},
["Interact (Summon Zip Line Bunny)"] = {
377863,
},
["Defense Lattice Appearance [DNT]"] = {
377866,
},
["召唤古尔查克"] = {
377870,
377871,
},
["连续切割者"] = {
377876,
},
["Cosmetic - Ancient of War plus Whelps [DNT]"] = {
377878,
},
["Can Place Net [DNT]"] = {
377882,
},
["设置渔网……"] = {
377883,
},
["Net Timer Aura [DNT]"] = {
377884,
387086,
387097,
},
["Junk Lootable [DNT]"] = {
377890,
386903,
387085,
387101,
},
["Net Looted [DNT]"] = {
377891,
386902,
387092,
387102,
},
["寒冰垂钓"] = {
377895,
},
["Recraft Test"] = {
377898,
},
["[DNT] Fire Wave"] = {
377901,
},
["Summon Tuskarr Ghost Vendor (DNT)"] = {
377902,
},
["致瘫毒牙"] = {
377908,
},
["驱除闯入者"] = {
473383,
},
["Spawn Hidden Creature - Event 002"] = {
377914,
},
["瓶中之心"] = {
377915,
377978,
377981,
377982,
377983,
377984,
377985,
377986,
377987,
377988,
377989,
381803,
381804,
381805,
381806,
381807,
381808,
381809,
381810,
381811,
381812,
381813,
},
["冻结冰锥"] = {
377917,
},
["Centaur Hunt Hidden Creature Area Trigger 002"] = {
377918,
},
["驭龙术学习者"] = {
377921,
},
["浩瀚无限"] = {
377922,
},
["携带河狸幼崽"] = {
377935,
},
["活跃伸展"] = {
377938,
396756,
},
["滋养之旅"] = {
377939,
396758,
},
["渴望苍穹"] = {
377940,
396760,
456123,
},
["Searching Through Bag (DNT)"] = {
377942,
377944,
456665,
456668,
},
["Puzzle Boundaries [DNT]"] = {
377946,
},
["Play Aggro Audio [DNT]"] = {
377958,
},
["Gulchak Move to Location Ping"] = {
377959,
},
["追逐热血"] = {
377964,
456087,
},
["自在云霄"] = {
377967,
},
["深入……"] = {
377971,
},
["Aman'thul Chest Shield [DNT]"] = {
377972,
},
["放下河狸幼崽"] = {
377973,
},
["Anomalous Mote Glow [DNT]"] = {
377974,
},
["移除河狸幼崽"] = {
377979,
},
["法师猎手的热忱"] = {
377980,
378065,
},
["放下受伤的幼崽"] = {
377992,
},
["致命狂风"] = {
378003,
378103,
},
["慷慨"] = {
378006,
378008,
378009,
},
["Rallied to Victory (DNT)"] = {
378013,
},
["狂伤"] = {
378020,
378024,
378029,
393981,
454472,
},
["吞噬中"] = {
378022,
381934,
1287897,
},
["满溢箭袋"] = {
378023,
},
["奥术垫脚石"] = {
378026,
},
["Azure Archives Flight Button - East (DNT)"] = {
378031,
},
["Oliver on the Shoulder [DNT]"] = {
378042,
},
["Nozdormu Orb Hold [DNT]"] = {
378049,
},
["Newsh Test"] = {
378051,
},
["Wyrm Ping (DNT)"] = {
378059,
},
["Summon Detector (DNT)"] = {
378068,
378069,
},
["Family Reunion (DNT)"] = {
378070,
},
["Khadgar Rescue (DNT)"] = {
378072,
378073,
},
["奥术聚集"] = {
378074,
},
["衰萎"] = {
378079,
},
["原始风暴"] = {
378083,
386914,
417812,
},
["[DNT] Wind Elevator Visual"] = {
378086,
},
["上升之风"] = {
378087,
378088,
389035,
389044,
389045,
389046,
396013,
},
["窒息大气"] = {
378095,
385803,
385864,
386346,
},
["Kill Credit - Passion Q2/3 [DNT]"] = {
378096,
},
["Kill Credit - Passion Q3 [DNT]"] = {
378098,
},
["Newsh Test Two"] = {
378109,
},
["冰霜跳跃"] = {
378112,
},
["塔拉赛携带了数个盒子。"] = {
378114,
},
["[DNT] Mucklings Arise - 2 - Summon"] = {
378119,
},
["为胜利而战"] = {
378139,
},
["伪装滑翔"] = {
378147,
},
["Check Supplying the Consortium Already Complete [DNT]"] = {
378148,
},
["花岗岩外壳"] = {
378149,
},
["失窃的火箭跳装置"] = {
383614,
383653,
383654,
383657,
383658,
},
["撒谷物"] = {
378194,
},
["Making a Gift Bonus Reward Q2 [DNT]"] = {
378195,
},
["黄金时刻"] = {
378196,
},
["屠戮标记"] = {
378197,
378208,
378229,
378230,
378235,
},
["永续冬寒"] = {
378198,
},
["Summon Toddy (Main Entry)"] = {
378200,
},
["Summon Naleidea (Main Entry)"] = {
378201,
},
["Ping Toddy Entry (Main)"] = {
378203,
},
["Ping Naleidea Entry (Main)"] = {
378204,
},
["尖锐倒刺"] = {
378205,
},
["杀戮顺劈"] = {
378207,
389448,
1250476,
},
["训练专家"] = {
378209,
},
["捕掠猎获"] = {
378210,
378215,
468219,
1220815,
},
["金币掉落"] = {
378214,
378220,
378234,
378982,
},
["Follower Dismiss Ping [DNT]"] = {
378216,
},
["毒化"] = {
378218,
},
["Ch2Q1 Staff Received"] = {
378224,
},
["祖魂的协助"] = {
378228,
},
["Catering Test (DNT)"] = {
378227,
},
["Dathea autoattack SpellVisualKit"] = {
378231,
},
["巴斯兰的坚韧"] = {
378238,
},
["Summon Stephanie Turner [DNT]"] = {
378239,
},
["Tuskarr Fishing [DNT]"] = {
378240,
},
["Carry Sack [DNT]"] = {
378242,
399672,
},
["眼镜蛇感官"] = {
378244,
},
["重试"] = {
378247,
378248,
378251,
378395,
378396,
378398,
381458,
381487,
381488,
},
["Ping Naleidea Entry (Aspects)"] = {
378249,
},
["Summon Naleidea (Aspects)"] = {
378250,
},
["引诱始祖龙"] = {
378254,
378303,
378304,
378305,
},
["火焰召唤"] = {
378255,
},
["怨毒凝视"] = {
378262,
421974,
},
["Making a Gift Bonus Reward Q3 [DNT]"] = {
378264,
},
["Raszageth Dissolve Aura"] = {
378267,
},
["[DNT] Magma Ball Invis Aura"] = {
378276,
},
["生命之赐"] = {
378287,
},
["[DNT] Fire Wave Visuals"] = {
378284,
},
["Join Demon Creator's Spawn Group [DNT]"] = {
378288,
},
["Hunting Party 002 Aura"] = {
378289,
},
["Hunting Party 003 Aura"] = {
378290,
},
["Hunting Party 004 Aura"] = {
378291,
},
["Hunting Party 005 Aura"] = {
378292,
},
["Hunting Party 006 Aura"] = {
378293,
},
["Hunting Party 007 Aura"] = {
378294,
},
["Hunting Party 008 Aura"] = {
378295,
},
["Hunting Party 009 Aura"] = {
378296,
},
["Hunting Party 010 Aura"] = {
378297,
},
["Hunting Party 011 Aura"] = {
378298,
},
["Hunting Party 012 Aura"] = {
378299,
},
["粘性舔舐"] = {
378307,
378309,
381908,
},
["[DNT] Summon Magma Rock"] = {
378313,
378389,
},
["驭龙者的突袭"] = {
378409,
388673,
389959,
396957,
},
["软泥裹体"] = {
410190,
410193,
462249,
},
["第三守护者"] = {
378431,
},
["轻驰飞翔"] = {
378437,
},
["冲刷之焰"] = {
378438,
},
["泰坦大门射线2"] = {
378439,
},
["召唤巨型大家伙"] = {
378440,
388965,
},
["狂野本能"] = {
396645,
},
["黑曜之勇"] = {
378444,
},
["Eject (DNT)"] = {
378447,
468719,
},
["碎裂寒冰"] = {
378448,
},
["Facility Unlocked Credit"] = {
378450,
},
["Inside Thomas's Vista [DNT]"] = {
378455,
},
["废灵遮罩"] = {
383610,
383618,
},
["[DNT] Eruption - Targetting"] = {
378598,
},
["重症雪盲"] = {
378746,
},
["巨龙仪式"] = {
378734,
},
["屠戮命令"] = {
378740,
},
["熔岩鲨鱼"] = {
378741,
391133,
},
["Summon Illusion Draconic Ritual [DNT]"] = {
378742,
378763,
},
["正在接入"] = {
378744,
409522,
},
["凶暴兽群"] = {
378745,
378747,
},
["眼镜蛇钉刺"] = {
378750,
392296,
},
["Ping Toddy - Hall of Aspects Quest Complete"] = {
378752,
},
["费伦·玛库斯的狂热"] = {
378762,
},
["专注瞄准"] = {
378767,
391685,
},
["强化夺命打击"] = {
378769,
},
["紊流"] = {
378776,
378777,
},
["驯服始祖幼龙"] = {
395340,
},
["狂热劈砍"] = {
378780,
378781,
},
["Catch - Wait"] = {
378802,
},
["Catch - Hold"] = {
378806,
},
["暗影奔行者"] = {
378807,
},
["余烬冲刺"] = {
378811,
},
["Catch - Search"] = {
378817,
},
["Catch - Throwing"] = {
378822,
},
["Catch - Impact"] = {
378823,
},
["爆破制剂"] = {
378824,
378827,
},
["元素之眼"] = {
378830,
},
["阻断魔法"] = {
378832,
},
["翡翠灵气"] = {
378837,
},
["界外！"] = {
378838,
378839,
406849,
},
["狱火祝福"] = {
378841,
},
["专注敌意"] = {
378845,
},
["冰冷渴望"] = {
378848,
},
["奥术齐射"] = {
1272965,
},
["离开战争育幼所"] = {
378852,
},
["急速冷冻"] = {
378901,
378906,
},
["百步穿杨"] = {
378907,
},
["重型弹药"] = {
378910,
},
["轻型弹药"] = {
378913,
},
["召唤西风防御者"] = {
378926,
},
["快速投掷"] = {
378940,
},
["锋锐"] = {
378948,
},
["长矛横扫"] = {
378950,
},
["长矛专注"] = {
378953,
},
["未命中！"] = {
378954,
391407,
1226243,
1263851,
},
["杀手伙伴"] = {
378955,
},
["Generic - Quest Credit on Heal Proc 03 - Remove Aura"] = {
378960,
},
["强能盟友"] = {
378961,
},
["致命搭档"] = {
378962,
397568,
},
["欧恩哈拉的狂风"] = {
378967,
388367,
},
["NPC Self Cast Channel:Setting the Defence Quest [DNS]"] = {
378969,
},
["空中翻滚"] = {
378970,
},
["Generic - Quest Credit on Heal Proc 00 - Aura Applicator"] = {
378972,
},
["Dracthyr Starting Experience - Stormwind Gate Scene [DNT]"] = {
378975,
},
["主控制台屏障"] = {
378976,
},
["Splash [DNT]"] = {
378980,
418089,
},
["Final Conversation Credit"] = {
378981,
},
["Final Conversation Credit Delay"] = {
378985,
},
["莱卡拉的教诲"] = {
378988,
378989,
378990,
378991,
378992,
},
["致命冲撞"] = {
378995,
},
["劈头棒击"] = {
379005,
394119,
},
["控制台奥术气泡"] = {
379016,
},
["Create Spicy Centaur Recipe (DNT)"] = {
379030,
},
["龙兽对控制台施法"] = {
379031,
},
["恶毒嚎叫"] = {
379033,
404898,
},
["Visage Form Override Aura [DNT]"] = {
379037,
},
["奥术操纵者对控制台引导"] = {
379038,
},
["信仰圣光"] = {
379041,
379043,
},
["汲血挥砍"] = {
379044,
},
["冻结屏障"] = {
379052,
381591,
},
["封印强化"] = {
379256,
},
["[DNT] Create Tuesday Item - Tea Leaves"] = {
379377,
},
["急促祷告"] = {
379391,
},
["[DNT] Create Thursday Item"] = {
379392,
},
["[DNT] Create Sunday Item + Summon"] = {
379393,
},
["卡恩萨尔遗迹的诡异幻象"] = {
379398,
},
["Watcher Log Interact Credit"] = {
379400,
},
["投掷熔岩"] = {
379406,
379408,
381329,
394970,
394971,
394972,
},
["腐朽之雾"] = {
379409,
384659,
},
["召唤动荡的注能者"] = {
379412,
396000,
},
["Dragonriding: AdvFlyDown (+AdvFlyDownEnd) + Speed Aura [DNT]"] = {
379415,
},
["Summon Toddy"] = {
379421,
},
["觉醒气息"] = {
379423,
},
["诡异的卡恩萨尔遗迹"] = {
379424,
},
["防护涡流"] = {
379494,
381675,
385538,
},
["乌克图鲁特骨矛"] = {
379720,
},
["Summon Illusion Ritual [DNT]"] = {
379757,
},
["Cancel Tuskarr Spear Aura [DNT]"] = {
379787,
},
["Gnoll Daggers in Tuskarr Visual (DNT)"] = {
379890,
},
["[DNT] Fish Interact - Ping 1"] = {
379984,
},
["强效毒液"] = {
1311516,
1311521,
},
["[DNT] Channel Floating Scroll"] = {
379988,
},
["Hall of Aspects Attacker Ping 2"] = {
379989,
},
["Hall of Aspects Attacker Ping 3"] = {
379990,
},
["Hall of Aspects Attacker Ping 4"] = {
379991,
},
["Hall of Aspects Attacker Ping 5"] = {
379992,
},
["Hall of Aspects Ping Construct"] = {
379997,
},
["Permanent Feign Death (Stun, Untrackable, Immune, Dead)"] = {
379998,
},
["残余狂风"] = {
380016,
385346,
},
["守护巨龙大厅托蒂"] = {
380149,
},
["Blue Dragon Battle (DNT)"] = {
380150,
},
["Kill Credit: Dummy Destroyed [DNT]"] = {
380155,
},
["取消团队腐烂"] = {
380156,
},
["Training Dummy Aura A [DNT]"] = {
380157,
},
["Training Dummy Aura B [DNT]"] = {
380158,
},
["Area Trigger: Staff [DNT]"] = {
380159,
},
["Training Dummy Aura D [DNT]"] = {
380160,
},
["Summon Lunker (Lava)"] = {
380169,
},
["十字军的决心"] = {
380188,
},
["进食的浮龙"] = {
380482,
},
["Channel: Cook Gorloc Eggs (Goblin Male) [DNT]"] = {
380751,
},
["FX Test Breath Channel [DNT]"] = {
380774,
},
["[DNT] Ping Baby"] = {
381236,
},
["怪异攻击"] = {
381237,
},
["宝藏狂热！！"] = {
381239,
},
["[DNT] MAD WITH TREASURE!!! - Periodic"] = {
381245,
},
["[DNT] Necromancer Cosmetic Aura"] = {
381247,
},
["电能鳞片"] = {
389202,
1251538,
},
["[DND] Call for Boss"] = {
381252,
},
["觉醒之土"] = {
397779,
},
["I'm a Template Character"] = {
381259,
},
["冲锋位置001"] = {
381261,
},
["冲锋位置000"] = {
381263,
},
["冲锋位置002"] = {
381265,
},
["冲锋位置003"] = {
381267,
},
["冲锋位置004"] = {
381268,
},
["冲锋位置005"] = {
381269,
},
["麦琳瑟拉RP聊天气泡"] = {
381279,
},
["Kid Alert (DNT)"] = {
381283,
},
["Summon Kid"] = {
381287,
},
["Pillar of Light"] = {
381291,
},
["Crab Shackle Chain Beam [DNT]"] = {
381295,
},
["Channel: Hold Lantern (Explorers, Uldaman) (Kul Tiran Female Only) [DNT]"] = {
381296,
},
["Oshigol Slap Aura"] = {
381297,
},
["[DNT] Carrying"] = {
381299,
},
["泛滥能量"] = {
381302,
384406,
397367,
},
["巨人重拳击退"] = {
381303,
},
["[DND] JZB Test Spell Channel"] = {
381309,
},
["[DNT] Channel: Read Floating Book (Dragon)"] = {
381314,
},
["[DND] JZB Test Spell Application Tracker"] = {
381316,
},
["搭起豺狼人帐篷"] = {
381318,
},
["扫描光束工作波道"] = {
381324,
},
["Weapons in Mammoth Visual (DNT)"] = {
381325,
},
["[DNT] Teleport to Seat of the Aspects"] = {
381326,
},
["强制施法重击"] = {
381327,
},
["[DND] Locked Out"] = {
381330,
},
["灌注核心"] = {
381331,
381333,
381334,
381335,
},
["Remove lantern aura [DNT]"] = {
381336,
},
["[DNT] Channel Arcane"] = {
381337,
},
["Channel: A.F Kay Eat Cupcake [DNT]"] = {
381338,
},
["捕捉陶醉的烁翼蝶"] = {
381339,
},
["烁翼虫网"] = {
381340,
},
["施法者对控制台引导"] = {
381341,
},
["拉索斯电能射线"] = {
381342,
},
["面罩移除"] = {
381343,
},
["Summon Ice Fishing Pool [DND]"] = {
381348,
},
["[DNT] Pushing Wind - Audio RTPC Aura"] = {
381350,
},
["[DNT] Pushing Wind - Cancel Audio Aura"] = {
381351,
},
["Dracthyr Starting Experience - Orgrimmar Gate Scene [DNT]"] = {
381355,
},
["Cancel Aura (DNT)"] = {
381374,
456482,
456672,
456888,
456949,
463809,
1239737,
},
["Gossip conversation [DNT]"] = {
381390,
},
["Training Dummy Aura C [DNT]"] = {
381409,
},
["飞龙美味珍肴"] = {
383141,
},
["Scanner Beam SPELL TRIGGER"] = {
381421,
},
["Generic Target Visual [DNT]"] = {
444832,
458405,
1262684,
},
["Breath Fire [DNT]"] = {
381425,
},
["Pillar of Flame Effect [DNT]"] = {
381428,
},
["分开"] = {
381430,
},
["Start Quest (DNT)"] = {
381433,
381443,
},
["Debug - Print Caster and Target [DND]"] = {
381434,
},
["Chieftain holding Ipko [DNT]"] = {
381435,
},
["[DNT] Teleport to Tyrhold"] = {
381445,
},
["Fishing (Chen Stormstout Pole + Ducky Bobber) [DNT]"] = {
381448,
},
["Aura: Zen Flight [DNT]"] = {
381449,
381456,
},
["Dragonspawn Cast While Moving, Blue [DNT]"] = {
381450,
},
["翱翔法则"] = {
381451,
},
["[DNT] Monday Item - Send Event"] = {
381452,
},
["10.0 Explorers - Ch1Q3 - No Quest to Give - Ping Naleidea to Leave"] = {
381457,
},
["Create Yusa's Hearty Stew Recipe (DNT)"] = {
381459,
},
["Dragonspawn Pink Sunlasses  [DNT]"] = {
381465,
},
["Personal Spotlight [DNT]"] = {
381467,
},
["抓住幼驹"] = {
381468,
},
["[DNT] Create Monday Item"] = {
381469,
},
["妖诡图腾"] = {
381470,
},
["爆发长矛裂片"] = {
381586,
},
["[DNT] Ultimate Cover"] = {
381477,
},
["Dracthyr Reaction to Flight Ping [DNT]"] = {
381478,
},
["Dracthyr Reaction to Fire Breathing Ping [DNT]"] = {
381479,
},
["[DNT] Create Thursday Item - Summon Fish - 2"] = {
381480,
},
["[DNT] Create Thursday Item w/ Summon Spell"] = {
381481,
},
["血如雨下"] = {
381489,
},
["降级"] = {
381490,
381491,
381492,
381493,
388387,
443223,
443224,
443225,
443226,
445892,
},
["觉醒咆哮"] = {
381497,
381507,
381511,
},
["[DNT] Get Scale"] = {
381498,
},
["忘记所有驭龙术"] = {
381500,
},
["学习驭龙术"] = {
381506,
381569,
381571,
},
["[DNT] Summon Spellwrought Snowman"] = {
381527,
381544,
},
["Kill Credit - Thomas Softheart [DNT]"] = {
381532,
},
["重力冲击"] = {
381535,
381548,
},
["[DNT] Passive Arcane Pedestal Visual"] = {
381541,
},
["[DNT] Create Sunday Item - Summon Toad"] = {
381546,
},
["[DNT] Create Sunday Item"] = {
381551,
},
["Stick in Mouth (DNT)"] = {
381554,
},
["临时元素容器"] = {
381555,
381581,
381715,
381767,
},
["聚焦烈风"] = {
381556,
},
["召唤腐化的风隼"] = {
381557,
},
["Temporary Elemental Vessel Quest Credit"] = {
381561,
381718,
},
["收集松露"] = {
381563,
},
["[DNT] Enable Marked for Butchery"] = {
381565,
},
["[DNT] Enable Gash Frenzy"] = {
381566,
},
["[DNT] Enable Bladestorm"] = {
381567,
},
["[DNT] Enable Greater Healing Rapids"] = {
381568,
},
["侵蚀"] = {
381570,
},
["[DNT] 10FX Fire Beam -> STATE_OMNI"] = {
381572,
},
["[DNT] Passive Arcane Energy Visual"] = {
381573,
},
["撕碎魔法"] = {
381582,
},
["基拉卡"] = {
381589,
382478,
382479,
382480,
382520,
382521,
382677,
398294,
398295,
398299,
},
["[DNT] Enable Ult"] = {
381594,
},
["伊利达雷战刃"] = {
381616,
},
["经世之才"] = {
381619,
},
["强化伏击"] = {
381620,
},
["精打细算"] = {
381621,
},
["精准投掷"] = {
381629,
},
["强化锁喉"] = {
381632,
392401,
392403,
},
["[DNT] In Training Area"] = {
381633,
},
["凶残毒素"] = {
381634,
},
["大地仪式"] = {
381635,
386923,
},
["[DNT] Backup Renewed Proto-Drake"] = {
381636,
},
["萎缩药膏"] = {
381637,
},
["致命剂量"] = {
381640,
},
["Mage Portal"] = {
381642,
},
["内心之光"] = {
381644,
386405,
},
["混乱状态"] = {
381645,
},
["[DND] Elemental Artifact"] = {
381646,
381762,
},
["[DND] Elemental Artifact Turn In"] = {
381648,
381717,
},
["天顶观察站"] = {
381651,
},
["机能失调"] = {
381652,
},
["元素符文"] = {
381656,
},
["时间减速"] = {
381660,
382801,
383726,
396211,
1230569,
},
["Cosmetic - Holding a Log"] = {
381661,
},
["白热风暴"] = {
381663,
},
["增效药膏"] = {
381664,
},
["Cosmetic - Holding a Large Stick"] = {
381665,
},
["聚焦洞察"] = {
381666,
},
["[DND] Elemental Artifact Interact"] = {
381671,
381763,
396926,
396931,
},
["随风远行"] = {
381678,
},
["携带不稳定的能量"] = {
381680,
},
["终结猎物"] = {
381681,
454957,
},
["翻动"] = {
381682,
},
["迅捷刺击"] = {
381683,
381692,
},
["生机盎然"] = {
381684,
381689,
},
["活体漩涡"] = {
381701,
384331,
396075,
},
["无常阵风"] = {
381688,
381980,
388557,
398331,
398335,
},
["暴风防御"] = {
381690,
},
["不堪重负！"] = {
381691,
},
["Event Timer [DNT]"] = {
381696,
},
["10.0 Explorers - Ch1Q4 - Ping Naleidea to Leave"] = {
381697,
},
["Earth to Fire Jump Pad Beam"] = {
381702,
},
["10.0 Explorers - Ch1Q5 - Ping Naleidea to Leave"] = {
381703,
},
["Cosmetic - Sleep Zzz - Very Small Zs"] = {
381710,
},
["吓唬小龙蛙"] = {
381711,
},
["弹出小龙蛙"] = {
381713,
},
["酷酷的帽子"] = {
381719,
},
["[DNT] Vision of the Past"] = {
381722,
389172,
403792,
403960,
408613,
411387,
},
["Loot Supplies - No Spawn (DNT)"] = {
381723,
},
["[DNT] Summon Rift - 1a - Timelings"] = {
381728,
},
["[DNT] Summon Rift - 1b - Timeling + Quillboar"] = {
381730,
},
["[DNT] Summon Rift - 3a - Corgi"] = {
381733,
},
["[DNT] Summon Rift - 2a - Raptor"] = {
381739,
},
["[DNT] Summon Rift - 4a - Murloc"] = {
381744,
},
["始源羁绊"] = {
1279819,
},
["奈萨鲁斯战利品"] = {
381954,
381955,
381956,
381957,
},
["卡鲁亚克之韧"] = {
381769,
},
["冰霜助熔"] = {
381776,
381777,
},
["炎魔之火"] = {
381784,
},
["九霄腾飞"] = {
381787,
},
["大地飞弹"] = {
381791,
},
["Fire to Earth Jump Charge"] = {
381792,
},
["Titan Jump Pad Immunities"] = {
381793,
},
["Clear Titan Jump Pad Immunities"] = {
381794,
},
["Titan Jump Pad Visual"] = {
381795,
},
["Earth to Fire Jump Charge"] = {
381796,
},
["佐迪克配方"] = {
381798,
},
["龙淬之锋"] = {
381801,
},
["连环屠戮"] = {
381802,
385747,
385754,
},
["[DNT] Dragon Glyph"] = {
381814,
},
["腐朽图腾"] = {
382066,
},
["Raszageth Debug - Kill Elementals"] = {
381829,
},
["[DNT] Summon Rift - 2b - Raptor + Timeling"] = {
381831,
},
["[DNT] Summon Rift - 3b - Timelings + Corgi"] = {
381832,
},
["[DNT] Summon Rift - 4b - Timelings + Murloc"] = {
381833,
},
["狂力骤起"] = {
381836,
},
["大地引爆"] = {
381837,
},
["[DND] Quest Tracking Data Storage"] = {
381841,
},
["Ice Burrow [DNT]"] = {
381842,
},
["Ping Naleidea Escape"] = {
381844,
},
["胆大妄为"] = {
381845,
386270,
466377,
466385,
},
["迅疾连射"] = {
381846,
},
["[DNT] Wiggly Plant Pully Thing Pull Complete"] = {
381851,
},
["穿越中……"] = {
381853,
381854,
381855,
385795,
385796,
385797,
385798,
385799,
385800,
},
["荣誉树妖"] = {
381859,
},
["[DNT]Summon Whelpling"] = {
381861,
381904,
381905,
381906,
381907,
},
["[DNT] Pulling Wiggly Plant Pully Thing - Beam"] = {
381869,
},
["驭空者之育"] = {
381870,
},
["驭空捕猎"] = {
381871,
},
["第二个座位"] = {
381873,
},
["[DND] Stolen Supplies Target"] = {
381875,
},
["[DNT] Talk to Thomas - Wonders of the World"] = {
381876,
},
["作战耐力"] = {
381877,
},
["矫捷灵动"] = {
381878,
},
["[DND] Reclaimed Supplies"] = {
381880,
},
["千钧重击"] = {
381885,
},
["[DNT] NPC Beam - 2 - UI Override Button"] = {
381886,
},
["[DNT] NPC Beam - 1 - Area Trigger"] = {
381889,
},
["[DNT] Photography Mode - Anim 1"] = {
381890,
},
["[DNT] Photography Mode"] = {
381891,
},
["Ruined Wagon [DNT]"] = {
381896,
},
["Blaster Ping (DNT)"] = {
381897,
},
["开心！"] = {
381899,
},
["[DNT] Rira Energy Controller"] = {
381910,
},
["Prevent Kick (DNT)"] = {
381917,
},
["Holding Umbrella [DNT]"] = {
381919,
},
["Mote Disappears [DNT]"] = {
381920,
381963,
},
["衔尾轮回"] = {
381921,
387350,
},
["时光巧匠"] = {
381922,
},
["气阀灵魂吸入器"] = {
403879,
},
["Create Air Soul (DNT)"] = {
381925,
},
["Create Earth Soul (DNT)"] = {
381926,
},
["Create Fire Soul (DNT)"] = {
381927,
},
["Create Frost Soul (DNT)"] = {
381928,
},
["岩浆储源"] = {
381932,
381933,
},
["须臾闪电"] = {
381936,
},
["[DNT] Ping Celormu 1"] = {
381942,
},
["[DNT] Ping Celormu 2"] = {
381943,
},
["[DNT] Ping Celormu 3"] = {
381944,
},
["魔网疾病"] = {
381947,
385973,
},
["[DNT] NPC Beam - 3 - Cancel Auras"] = {
381948,
},
["[DNT] TEST Pose Anim Kits"] = {
381961,
},
["[DNT] Teleport to Titan Door"] = {
381970,
},
["Defeated [DNT]"] = {
381972,
},
["Channel: Sandstorm [DNT]"] = {
381975,
},
["Perched Sideways on Tree (DNT)"] = {
381976,
},
["Manifest Evil Presence"] = {
381977,
},
["[DNT] Dragonspawn Casting - Crate Hold"] = {
381979,
384599,
},
["[DNT] Path Marker"] = {
381981,
383148,
388096,
398923,
},
["In Range of Dragonspawn Yelling [DNT]"] = {
381983,
},
["精准斩裂"] = {
381985,
1277804,
},
["Alchemical Breakthrough Bonus Potions (DNT)"] = {
381986,
},
["Alchemical Breakthrough Bonus Phials (DNT)"] = {
381987,
},
["迅猛挥砍"] = {
381988,
},
["时运继延"] = {
381989,
},
["倏然斩击"] = {
381990,
},
["10.0 Explorers - Ch1Q3 - Naleidea Offers Next Steps and then Leaves"] = {
381992,
},
["10.0 Explorers - Ch1Q4 - Naleidea Offers Next Steps and then Leaves"] = {
381994,
},
["10.0 Explorers - Ch1Q5 - Naleidea Offers Next Steps and then Leaves"] = {
381995,
},
["Reunion Scene (DNT)"] = {
381997,
},
["Otter Water Jump (DNT)"] = {
381999,
},
["滚烫噬咬"] = {
382002,
},
["Quaking Cavern [DNT]"] = {
382004,
},
["Cave In [DNT]"] = {
382006,
},
["Abandon Q66729 (DNT)"] = {
382014,
},
["正在抚摸……"] = {
382016,
},
["虚帷之触"] = {
382017,
},
["潮汐漫溢"] = {
382018,
},
["强化火舌武器"] = {
382027,
382028,
},
["流水图腾掌握"] = {
382030,
},
["拉南更新R.A.D.装置"] = {
382031,
},
["回声蓄能"] = {
382032,
},
["激涌护盾"] = {
382033,
},
["J.A.M."] = {
382034,
},
["Summon Tinnak [DND]"] = {
382037,
},
["连绵之潮"] = {
382046,
},
["Quest Controls [DNT]"] = {
382057,
},
["奥达曼骚乱"] = {
382059,
},
["飞行防御"] = {
382060,
},
["指令：搜寻"] = {
382061,
382070,
382077,
382121,
384982,
},
["Summon: Survey Disc [DNT]"] = {
382063,
},
["Croaker Name Override [DNT]"] = {
382064,
},
["弹射斯沃格桶"] = {
382065,
},
["拖拽小龙蛙"] = {
382068,
},
["鸣响能量"] = {
382074,
},
["哼唱能量"] = {
382075,
},
["歌唱能量"] = {
382076,
},
["化身的大地印记"] = {
382078,
},
["化身的冰霜印记"] = {
382079,
},
["化身的火焰印记"] = {
382080,
},
["受到大地的激励"] = {
382081,
},
["受到冰霜的激励"] = {
382082,
},
["受到火焰的激励"] = {
382083,
},
["拜荒忠誓"] = {
382085,
},
["Improve Harpoon Rope [DND]"] = {
382088,
},
["受炼金术启发"] = {
382093,
},
["震荡冲力"] = {
382094,
},
["Weeding [DNT, UNUSED]"] = {
382099,
},
["溃烂裂木"] = {
385838,
},
["喷泉击飞"] = {
382115,
},
["纯净腐朽神像"] = {
388606,
},
["[DNT] The Duck's Hat"] = {
382117,
},
["狂乱豺明弹"] = {
395874,
395875,
},
["隐秘生物诱饵"] = {
383132,
},
["取消击退"] = {
382138,
},
["Egg Sparkles [DNT]"] = {
382158,
},
["召唤狩猎小队"] = {
382163,
382164,
},
["[DNT] Pose"] = {
382165,
},
["[DND] Reclaimed Supplies Credit"] = {
382166,
},
["小队斯沃格"] = {
382170,
},
["牧羊"] = {
382176,
},
["小动物盛宴生成"] = {
382180,
},
["迫近阴霾"] = {
382182,
},
["寻找能量"] = {
382188,
},
["召唤贪食之风"] = {
382189,
},
["寻找盟友"] = {
382190,
425036,
},
["强化始源之潮"] = {
382191,
},
["寻找危险"] = {
382192,
},
["调查圆盘"] = {
382193,
},
["先祖狼魂亲和"] = {
382197,
},
["Jump: Dragonriders (JDA)"] = {
382199,
},
["Start RTC: Dragonriders [DNT]"] = {
382200,
},
["图腾集中"] = {
382201,
1249675,
},
["Jump Down (JDA)"] = {
382203,
},
["Jump: Djaradin (JDA)"] = {
382204,
},
["Jump: Primalists (JDA)"] = {
382205,
},
["Start RTC: Djaradin [DNT]"] = {
382206,
},
["Start RTC: Primalists [DNT]"] = {
382207,
},
["Clear CDs [DNT]"] = {
382210,
382211,
},
["奥拉基尔之风"] = {
382215,
382216,
},
["阔蹄践踏"] = {
382233,
},
["致命偷袭"] = {
382238,
1259922,
},
["冷血杀手"] = {
382245,
},
["[DNT] Crystal Beam - East - 2 - UI Override Button"] = {
382254,
},
["[DND] Winter Veil Tree Area Trigger"] = {
382255,
},
["奥术除尘"] = {
382259,
},
["迅疾步法"] = {
382260,
},
["Dummy aura - argali clone applies aura that is despawn timer, 10 sec [DNT]"] = {
382263,
},
["时光窃取"] = {
382279,
},
["暴烈冲锋"] = {
382265,
382267,
382274,
382276,
382277,
382278,
},
["驯服始祖幼龙恢复"] = {
382271,
},
["[DNT] Console Activate"] = {
382273,
},
["[DNT] Spark Waiting"] = {
382283,
},
["[DNT] Flag Achievement Tracking Quest"] = {
382284,
},
["[DNT] Summon Trilvarus"] = {
382285,
},
["制图师的旗帜。"] = {
382288,
},
["慧心灵性"] = {
382297,
},
["[DNT] Ritual Olias Rivershaw"] = {
382304,
},
["奥术晶化"] = {
382963,
},
["先祖复苏"] = {
382309,
},
["Fisher Photo Eligibility [DNT]"] = {
382313,
382314,
},
["强化大地生命武器"] = {
382315,
},
["原始解构炸药"] = {
386507,
},
["箭弹推进轮条"] = {
385939,
385942,
386127,
386136,
},
["高强度热扫描仪"] = {
386156,
386157,
386158,
386159,
},
["S.A.V.I.O.R.救世机器人"] = {
385817,
385819,
385820,
394109,
394114,
},
["生物燃烧罐"] = {
386768,
386771,
386776,
386790,
386792,
},
["D.U.C.K.O.Y.诱鸭"] = {
386273,
386313,
},
["粘性曲速手榴弹"] = {
384535,
384536,
384537,
386551,
},
["重力置换器"] = {
384496,
384501,
384516,
384519,
},
["杂合保险丝"] = {
382345,
},
["治疗镖弹匣"] = {
385347,
},
["“易投”重力置换器"] = {
386584,
386587,
386589,
},
["绝对安全的火箭"] = {
401537,
401564,
407854,
408778,
},
["无穷尖针堆"] = {
386324,
386365,
386367,
},
["在废料中翻找"] = {
382374,
},
["一把宁铁螺栓"] = {
382375,
},
["震簧线圈"] = {
382376,
},
["永燃炸药"] = {
382377,
},
["上油的齿轮"] = {
382378,
},
["弧光电容器"] = {
382379,
},
["加固的机械底盘"] = {
382380,
},
["陀螺万花筒"] = {
385765,
385860,
385885,
385886,
385891,
385892,
},
["Conversation Aura: Talk/Point/Roarr [DNT]"] = {
382409,
},
["Black Dragon Ghost Cosmetic [DNT]"] = {
382420,
},
["红玉鱼叉"] = {
382429,
},
["圣言"] = {
432977,
433671,
},
["[DND] Tool Visual"] = {
382432,
},
["吟腐图腾"] = {
382435,
},
["Porcupine Hide Emote [DNT]"] = {
382438,
},
["吟腐"] = {
382444,
},
["[DNT] Launch Boulder"] = {
382451,
},
["[DNT] Warn Flyer"] = {
382453,
},
["[DNT] Tuskarr Kite Master"] = {
382456,
},
["[DNT] Olias Finish Ritual"] = {
382457,
},
["火花 - 仅视觉"] = {
382460,
},
["[DNT] Hit by Rock"] = {
382464,
},
["为工具供能"] = {
382465,
},
["融入群岛"] = {
382466,
},
["[DNT] Summon Spark"] = {
382467,
},
["[DNT] Spark Maintain"] = {
382468,
},
["[DNT] Investigate Spark"] = {
382469,
},
["绵羊逃跑"] = {
382470,
383566,
},
["Axebeak Holding Fruit [DNT]"] = {
382472,
},
["[DNT] Luna Periodic Test"] = {
382473,
},
["10.0 Quest - Plains - Toy - Rock of Appreciation - Summon - Feast of Appreciation - Feast"] = {
382475,
},
["细嚼慢咽"] = {
382477,
},
["奔涌之泉"] = {
382482,
},
["[DNT] Cancel Follow"] = {
382485,
382491,
},
["[DNT] Pandaren Kite Master"] = {
382486,
},
["Cosmetic: Wind Vortex [DNT]"] = {
382487,
385937,
},
["安东尼达斯的魔典"] = {
382490,
},
["罗宁的魔典"] = {
382493,
},
["Channel: Earth to Multiple Targets [DNT]"] = {
382494,
},
["Cosmetic: Earth State [DNT]"] = {
382495,
},
["异常探测器Mk I型"] = {
382498,
382499,
},
["Target Objects [DNT]"] = {
382500,
},
["机关旁路器"] = {
382501,
382502,
},
["玄黑秘酿"] = {
382504,
},
["Toddy's Torch [DNT]"] = {
382510,
},
["影武终结"] = {
382511,
},
["强化洞悉弱点"] = {
382512,
},
["遁形无迹"] = {
382513,
},
["[DNT] Scaps Pot Stuck on Head"] = {
382531,
},
["Vehicle Defense (DNT)"] = {
382535,
},
["[DNT] Ooze Explosion"] = {
382540,
},
["Primalist Death [DNT]"] = {
382544,
421410,
},
["萨罗恩引导控制台"] = {
382546,
},
["注能的工具"] = {
382547,
},
["[DNT] Charged Focus"] = {
382548,
},
["痛尽甘来"] = {
382549,
382551,
},
["季节变迁"] = {
382550,
},
["强化铁木树皮"] = {
382552,
},
["暂时平静"] = {
382557,
},
["Egg Wagon Post Summon Ping [DNT]"] = {
382560,
},
["Sad Kits [DNT]"] = {
382562,
},
["昆虫风暴"] = {
382570,
382572,
},
["闪现射击"] = {
382598,
384287,
},
["Summons Wind Eagles (DNT)"] = {
382603,
},
["灵触"] = {
382605,
},
["Camera Use Silence [DNT]"] = {
382608,
},
["[DNT] Conversation Ping"] = {
382610,
393409,
422472,
427571,
448289,
465441,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath (Scale 2, Up 1)"] = {
382619,
},
["[DNT] Ping Boat 1"] = {
382626,
},
["[DNT] Dropping Bronze Crystal"] = {
382629,
},
["Start Flowers Conversation [DNT]"] = {
382631,
},
["Start Seeds Conversation [DNT]"] = {
382633,
},
["Start Fruit Conversation [DNT]"] = {
382636,
},
["[DNT] Chance to Start Conversation"] = {
382641,
},
["Kill Credit: Deaddrop Dropped [DNT]"] = {
382643,
},
["Cosmetic - Bear Swipe (DNT)"] = {
382659,
},
["Channel: Hold Dragon Tablet (+Broom) [DNT]"] = {
382660,
},
["Channel: Control Magical Tools (Arcane) [DNT]"] = {
382661,
},
["[DNT] Spark Transition"] = {
382664,
},
["Lightning Beam (DNT)"] = {
382665,
},
["Arcane Beam (DNT)"] = {
382666,
},
["莱萨杰丝飞弹"] = {
382668,
},
["Raszageth Ping (DNT)"] = {
382669,
},
["强风箭"] = {
386023,
386035,
392151,
},
["Storm Sphere (DNT)"] = {
382672,
382675,
},
["Storm Target Ping (DNT)"] = {
382674,
},
["召唤红玉雏龙"] = {
382680,
382681,
},
["[DNT] Tuskarr kid wearing gnoll backpack"] = {
382689,
},
["[DNT] Trainee Spawn RP"] = {
382690,
},
["Set Health 33%, Stop Regen - Self [DNT]"] = {
382691,
1224455,
},
["[DNT] Gnoll Kid Wear Glasses"] = {
382693,
},
["壁垒猛击"] = {
382696,
},
["World RP Complete"] = {
382697,
382698,
},
["End of RTC: Raszageth [DNT]"] = {
382699,
},
["世界RP限制光环"] = {
382703,
},
["世界RP取消光环"] = {
382706,
},
["套牌：冷却中"] = {
382716,
},
["10.0 Summon Invisible Waypoint on Self"] = {
382718,
},
["[DNT] Call for help"] = {
382722,
},
["脑袋冻住了！"] = {
382730,
},
["龙果能量"] = {
382733,
},
["飞行守卫"] = {
382734,
},
["佐理格加入"] = {
382736,
},
["防御反射"] = {
382741,
},
["攻其不备"] = {
382742,
385907,
430035,
},
["[DNT] Start Conversation 2"] = {
382743,
},
["[DNT] Chance to Start Conversation 2"] = {
382744,
},
["DNT Sanity Check Voracious Hunger"] = {
382745,
},
["强化左右开弓"] = {
382746,
},
["粘滑鞭笞"] = {
382749,
},
["法力成瘾"] = {
382750,
},
["[DNT] Anti-Air in Range"] = {
382751,
401267,
},
["暗月套牌：将军冷却中"] = {
382752,
},
["你被盯上了"] = {
382753,
},
["Temporal Attunement [DNT]"] = {
382754,
382770,
},
["召唤佐理格"] = {
382757,
},
["Conversation Aura: Talk Only [DNT]"] = {
382759,
},
["所有人之间的对话！"] = {
382760,
},
["碾压之力"] = {
382764,
},
["杀了再谈！"] = {
382769,
},
["爱情价更高！"] = {
382771,
},
["[DNT] Door Beam - 1 - Area Trigger"] = {
382772,
},
["[DNT] Door Beam - 2 - UI Override Button"] = {
382773,
},
["[DNT] Anti-Air Marker"] = {
382774,
},
["Create Fabric Scrap Conversation 1 [DNT]"] = {
382775,
},
["守护迷雾"] = {
382777,
412972,
},
["燃烧尖叫"] = {
382778,
},
["Create Conversation [DNT]"] = {
382779,
383968,
409806,
410062,
410064,
410187,
467309,
467310,
1270647,
1306926,
},
["[DNT] Cancel Zorig Summons"] = {
382781,
},
["Transform: Visage -> Dragon (Red) [DNT]"] = {
382784,
382785,
},
["腐朽利爪"] = {
382787,
},
["用爱消灭他们！"] = {
382789,
},
["奥术看护者奥术引导"] = {
382793,
},
["无休部众"] = {
382794,
394801,
},
["Scene: Dragons Arrival [DNT]"] = {
382797,
},
["枯萎传染"] = {
382798,
},
["积聚护盾"] = {
382800,
},
["Signal Flare (Red Dragon) [DNT]"] = {
382804,
},
["元素践踏 - 跳跃落地"] = {
382806,
},
["Wrathion & Ebyssian 01"] = {
382815,
},
["Wrathion & Ebyssian 02"] = {
382816,
},
["席卷狂风"] = {
382817,
},
["Summon Lillistrazsa [DNT]"] = {
382818,
382819,
},
["镜像融合"] = {
382820,
},
["提尔要塞导体"] = {
382825,
},
["护送快乐的鸭子"] = {
382828,
},
["Summon Lunker (BIGGER Lava)"] = {
382831,
},
["Cosmetic - Breath Bubbles (Bigger)"] = {
382834,
},
["火焰之一"] = {
382835,
},
["火焰之二"] = {
382837,
},
["火焰之三"] = {
382838,
},
["火焰之四"] = {
382839,
},
["火焰之五"] = {
382840,
},
["火焰之六"] = {
382841,
},
["火焰之七"] = {
382842,
},
["火焰之八"] = {
382843,
},
["冰霜之一"] = {
382844,
},
["冰霜之二"] = {
382845,
},
["冰霜之三"] = {
382846,
},
["冰霜之四"] = {
382847,
},
["冰霜之五"] = {
382848,
},
["冰霜之六"] = {
382849,
},
["冰霜之七"] = {
382850,
},
["冰霜之八"] = {
382851,
},
["大地之一"] = {
382852,
},
["大地之二"] = {
382853,
},
["大地之三"] = {
382854,
},
["大地之四"] = {
382855,
},
["大地之五"] = {
382856,
},
["大地之六"] = {
382857,
},
["大地之七"] = {
382858,
},
["大地之八"] = {
382859,
},
["空气之一"] = {
382860,
},
["空气之二"] = {
382861,
},
["空气之三"] = {
382862,
},
["空气之四"] = {
382863,
},
["空气之五"] = {
382864,
},
["空气之六"] = {
382865,
},
["空气之七"] = {
382866,
},
["空气之八"] = {
382867,
},
["劈地者"] = {
382868,
382870,
384960,
385193,
385339,
388095,
392115,
395904,
1217562,
1217563,
1217584,
1217603,
1299145,
},
["Cannon Sphere (DNT)"] = {
382869,
},
["奥术火炮"] = {
382871,
},
["Unlock Chest Object [DNT]"] = {
382873,
398607,
405385,
},
["[DNT] Generic Pick a Spell by Random Luck"] = {
382874,
},
["Set Health 5%, Stop Regen - Self [DNT]"] = {
382875,
},
["一块蛋糕"] = {
382882,
},
["虹吸腐朽"] = {
382887,
},
["兴高采烈！"] = {
382885,
1214260,
},
["Transform: Dragon -> Visage (Red) [DNT]"] = {
382892,
382893,
},
["单手武器专精"] = {
382895,
},
["双手武器专精"] = {
382896,
},
["Transform: Visage -> Dragon (Blue) [DNT]"] = {
382898,
382901,
},
["Steria Knock Down [DNT]"] = {
382899,
},
["双武器专精"] = {
382900,
},
["[DNT] Start Conversation 3"] = {
382902,
},
["[DNT] Chance to Start Conversation 3"] = {
382903,
},
["Transform: Visage -> Dragon (Black) [DNT]"] = {
382905,
382917,
},
["Water Elemental Visual [DNT]"] = {
382906,
},
["[DNT] Kill Credit - Sundered Flame Clue Found"] = {
382907,
},
["修建"] = {
382911,
},
["Defense Cleanup (DNT)"] = {
382914,
},
["Transform: Visage -> Dragon (Green) [DNT]"] = {
382918,
382919,
},
["Transform: Visage -> Dragon (Bronze) [DNT]"] = {
382920,
382921,
},
["限制光环"] = {
382922,
385758,
},
["Transform: Visage -> Dragon (Generic) [DNT]"] = {
382923,
382924,
},
["Transform: Dragon -> Visage (Blue) [DNT]"] = {
382926,
382927,
},
["Transform: Dragon -> Visage (Black) [DNT]"] = {
382928,
382929,
406061,
406062,
},
["Transform: Dragon -> Visage (Green) [DNT]"] = {
382930,
382931,
},
["Transform: Dragon -> Visage (Bronze) [DNT]"] = {
382933,
382934,
},
["Set Health 50%, Stop Regen - Self [DNT]"] = {
382935,
},
["Transform: Dragon -> Visage (Generic) [DNT]"] = {
382936,
382937,
},
["适应特训"] = {
382938,
},
["加固板甲"] = {
382939,
},
["[DNT] Follow Me"] = {
382942,
},
["喝汤"] = {
382945,
388735,
412688,
412715,
424589,
1277452,
},
["狂野打击"] = {
382946,
392778,
},
["先祖防御"] = {
382947,
},
["穿刺挑战"] = {
382948,
},
["[DNT] Sound - Force Anim Fidget Test"] = {
382951,
},
["Kill Credit: Majordomo [DNT]"] = {
382952,
},
["Conversation Aura: Talk/Point [DNT]"] = {
382955,
},
["Fishing KID"] = {
382962,
},
["测试法术 - 触发"] = {
382964,
},
["库尔提拉斯和赞达拉选矿"] = {
382973,
},
["军团选矿"] = {
382975,
},
["潘达利亚选矿"] = {
382977,
},
["大地的裂变选矿"] = {
382978,
},
["诺森德选矿"] = {
382979,
},
["外域选矿"] = {
382980,
},
["巨龙群岛研磨"] = {
382981,
},
["暗影界研磨"] = {
382982,
},
["Channel: Earth Pool + Throw Gems [DNT]"] = {
382983,
},
["库尔提拉斯和赞达拉研磨"] = {
382984,
},
["军团研磨"] = {
382986,
},
["德拉诺研磨"] = {
382987,
},
["潘达利亚研磨"] = {
382988,
},
["大地的裂变研磨"] = {
382989,
},
["诺森德研磨"] = {
382990,
},
["外域研磨"] = {
382991,
},
["Channel: Earth Pool + Throw Gems - Missile [DNT]"] = {
382992,
},
["经典旧世研磨"] = {
382994,
},
["经典旧世选矿"] = {
382995,
},
["Exclusion Aura [dnt]"] = {
382999,
383000,
383001,
},
["Exclusion Aura Cancel [dnt]"] = {
383002,
383003,
383004,
},
["Kill Credit: Infirmary Firmed [DNT]"] = {
383006,
},
["测试传送至觉醒海岸"] = {
383007,
},
["元素环绕"] = {
383010,
},
["造物核心"] = {
383012,
},
["风之宁静"] = {
383020,
395129,
},
["Channel: Bronze Beam to Target (From Base to Base) [DNT]"] = {
383021,
},
["时间翻转"] = {
383022,
},
["Spin! [DNT]"] = {
383023,
},
["time trouble [DNT]"] = {
383024,
},
["Warning: Sendrax Despawned [DNT]"] = {
383028,
},
["Lethanak's Sword [DNT]"] = {
383035,
},
["Ping: Convo 2 [DNT]"] = {
383036,
},
["Ping: Convo 3 [DNT]"] = {
383037,
},
["Strange Whispers [DNT]"] = {
383038,
383042,
},
["奇怪的低语"] = {
383039,
},
["Whispers [DNT]"] = {
383040,
383041,
394996,
394997,
394998,
394999,
},
["建造窗口：不断壮大的飞龙美味珍肴"] = {
383064,
},
["Aura: Jeb's Climbing Gear [DNT]"] = {
383066,
},
["怒火族亲"] = {
383067,
},
["同胞团结"] = {
383068,
},
["Play RTC: Alexstrasza Meet [DNT]"] = {
383074,
},
["[DND] Summon Area Trigger Bunny 01"] = {
383080,
},
["野蛮训练"] = {
383082,
},
["越狱"] = {
383083,
463988,
},
["[DND] Quest Complete"] = {
383085,
},
["副翼海蛾鱼诱饵"] = {
383090,
},
["[DND] Summon Mover"] = {
383091,
},
["岛鳍剑鱼诱饵"] = {
383094,
},
["世界RP完成"] = {
383099,
393794,
394086,
394089,
},
["[DNT] Decay Beam"] = {
383100,
387882,
1315973,
1315999,
},
["[DNT] Decay Channeler"] = {
383109,
},
["Contribute Ingredients - Hoard of Draconic Delicacies (DNT)"] = {
383110,
383111,
383114,
383117,
383118,
383119,
383120,
383122,
383123,
383125,
383126,
383127,
},
["[DNT] RP Ping"] = {
383112,
383134,
383140,
433484,
},
["[DNT] Honorary Dryad"] = {
383131,
},
["生命召唤"] = {
383133,
},
["飞翔之速"] = {
383137,
383437,
383438,
397214,
421983,
1264115,
},
["Channel: Hold Molten Ore in Tongs [DNT]"] = {
383142,
},
["大功告成的飞龙美味珍肴"] = {
383146,
},
["腐朽灌注"] = {
383147,
383156,
383161,
},
["强化横扫攻击"] = {
383155,
},
["[DNT] Despawn Clones - 2"] = {
383157,
},
["满是蛛网的监狱"] = {
383158,
383752,
},
["吞天海啸"] = {
383218,
387598,
},
["[DND] Area Trigger Triggered Spell"] = {
383167,
},
["碧蓝增幅"] = {
383168,
},
["Attack1H>Death [DNT]"] = {
383170,
383176,
},
["Salute>SitGround Cycle [DNT]"] = {
383175,
},
["Shout>CustomSpell01 [DNT]"] = {
383179,
},
["ReadyUnarmed>ReadyUnarmed [DNT]"] = {
383180,
},
["Bow>Sleep Cycle [DNT]"] = {
383181,
},
["挖向自由"] = {
383183,
},
["Conversation Aura: Centaur with Dog [DNT]"] = {
383184,
},
["神秘启迪"] = {
383186,
383189,
383190,
384258,
384293,
387721,
387722,
387725,
387727,
},
["Yeti Sitting [DNT]"] = {
383187,
},
["充能便鞋"] = {
383201,
},
["Conversation Aura: Talk/Exclamation [DNT]"] = {
383207,
},
["Dummy Aura - For Sound - Apply Aura [DNT]"] = {
383209,
1222416,
},
["Channel: Read Floating Book (Dragon) (RedFX) [DNT]"] = {
383210,
},
["Dummy Aura - For Sound - Cancel Aura [DNT]"] = {
383211,
},
["遗憾进食充分"] = {
383212,
},
["Khadgar Beam (DNT)"] = {
383214,
},
["Channel: Hold Planter [DNT]"] = {
383215,
},
["酣畅打击"] = {
383219,
383226,
391960,
391962,
},
["Churnbelly Tea Vomit Effect (DNT)"] = {
383220,
383221,
},
["迅捷审判"] = {
383228,
},
["蜗牛爆炸"] = {
383229,
},
["[DND] Mover Periodic and Visual"] = {
383230,
},
["[DNT] AIcast Throw Rock"] = {
383234,
383239,
383246,
},
["See Time Capsule [DNT]"] = {
383244,
},
["引导时空能量"] = {
383245,
},
["Conversation Aura: Talk/Roar/Laugh [DNT]"] = {
383247,
},
["[DNT] Summon Bronze Crystal Chunks - 4a"] = {
383248,
},
["Roar>Laugh [DNT]"] = {
383250,
},
["[DNT] Summon Bronze Crystal Chunks - 2a"] = {
383251,
},
["[DNT] Summon Bronze Crystal Chunks - 1"] = {
383252,
},
["[DNT] Weapon Rack Selector"] = {
383253,
},
["[DNT] In Gauntlet"] = {
383255,
},
["[DNT] Summon Bronze Crystal Chunks - 2b"] = {
383258,
},
["迅猛十字军"] = {
383259,
},
["[DNT] Summon Bronze Crystal Chunks - 2c"] = {
383260,
},
["谴责之刃"] = {
383263,
},
["召唤獒犬"] = {
383265,
383266,
396382,
396385,
},
["Dragon Riding: AdvFlyRoll [DNT]"] = {
383267,
},
["海象人小艇"] = {
383279,
},
["灾殃坟茔"] = {
1242218,
},
["[DNT] Gauntlet Controller Aura"] = {
383273,
},
["召唤欧胡纳"] = {
383277,
383278,
388720,
388763,
},
["藏锋寻时"] = {
383281,
},
["召唤红龙"] = {
383285,
},
["浴血之躯"] = {
383287,
385703,
385704,
1265406,
},
["[DNT] Summon Sled"] = {
383288,
383289,
392313,
404692,
404702,
466136,
},
["收割扫荡"] = {
383293,
},
["召唤雪橇，重置"] = {
383294,
},
["暴虐成性"] = {
383297,
389306,
392776,
},
["熔火烙印"] = {
421597,
421606,
},
["漂流尾迹"] = {
383299,
},
["强化漩涡武器"] = {
383303,
},
["Create Time Capsule [DNT]"] = {
383306,
},
["强固武装"] = {
383308,
},
["黑曜石宝箱"] = {
383309,
},
["[DNT] Kid Ride Sled (with you)"] = {
383318,
},
["驭龙骑手"] = {
383319,
},
["召唤孩童"] = {
383320,
},
["[DND] Summon Visual"] = {
383321,
},
["鲁莽的驭龙者骑手"] = {
383326,
},
["优雅内心"] = {
383334,
383335,
},
["英勇胜利"] = {
383338,
},
["虚张声势的驭龙者骑手"] = {
383348,
},
["Dragon Riding: AdvFlyDown (+AdvFlyDownEnd) [DNT]"] = {
383349,
},
["不懈之能"] = {
383352,
},
["[DNT] Kill Credit - Wounded Soldier Healed"] = {
383355,
},
["[DNT] Giant Despawn"] = {
383357,
},
["驭空术充能"] = {
383359,
},
["召唤翡翠雏龙"] = {
383364,
383370,
},
["召唤碧蓝雏龙"] = {
383365,
383372,
},
["弹射覆盖"] = {
383368,
},
["投掷雪球！"] = {
383369,
},
["旋翼机控制"] = {
383371,
386969,
},
["Time Portal [DNT]"] = {
383373,
383393,
383400,
383413,
},
["卡拉希菜炖牛肉"] = {
383374,
383376,
383403,
},
["复制镜像"] = {
383375,
1243495,
1264637,
1265070,
},
["邪恶的你"] = {
383377,
383398,
383408,
383589,
},
["觉醒海岸"] = {
383382,
455269,
},
["腐烂激涌"] = {
383385,
383390,
},
["碧蓝林海"] = {
383386,
455268,
},
["炽燃感触"] = {
383391,
383395,
},
["自然冲击"] = {
383397,
421982,
},
["[DNT] Centaur Hyped"] = {
383402,
},
["Celebration [DNT]"] = {
383411,
469971,
},
["Exposition - Area Trigger [DNT]"] = {
383417,
},
["原始冰元素"] = {
383422,
},
["Dracthyr Wings Close [DNT]"] = {
383425,
},
["魔法啃咬"] = {
383426,
},
["水晶收集者连接"] = {
383431,
},
["封印烈焰"] = {
383432,
383433,
383435,
},
["R.A.D. Kill bunny"] = {
383436,
},
["钝重武器"] = {
383442,
},
["扭转局势"] = {
383444,
383448,
},
["雏龙训练"] = {
383450,
383453,
383475,
383483,
},
["Dragonriding: AdvFlyFlapBig [DNT]"] = {
383464,
},
["R.A.D.D.E.R. Kill bunny"] = {
383467,
},
["狂怒提振"] = {
383468,
385174,
},
["静电镣铐"] = {
383477,
},
["野生松露"] = {
383480,
383487,
},
["粉碎邪恶"] = {
383488,
},
["[DNT] Ping Dragon"] = {
383494,
},
["[DNT] Dragon Crystal Reverse Missile - West"] = {
383495,
},
["邪恶被粉碎"] = {
383497,
},
["Reaction Minigame (DNT)"] = {
383500,
383505,
398934,
},
["[DNT] Set Health 50%, Stop Regen - Self"] = {
383506,
},
["按钮01"] = {
383507,
},
["按钮02"] = {
383508,
},
["按钮03"] = {
383509,
},
["[DNT] Time Pull Complete - West"] = {
383514,
},
["[DNT] Crystal Beam - West - 2 - UI Override Button"] = {
383518,
},
["啁啾符文"] = {
385581,
385582,
385583,
396142,
396143,
396144,
},
["Antler Strike Tree (DNT)"] = {
383537,
},
["Dracthyr Wings Close R ONLY [DNT]"] = {
383553,
},
["Dracthyr Wings Close L ONLY [DNT]"] = {
383559,
},
["[DNT] Push Loot"] = {
383568,
463299,
464882,
469280,
473302,
473498,
473499,
473501,
473717,
1242700,
},
["合约：工匠商盟"] = {
454928,
454929,
454930,
},
["Fishing Pool - VFX [DNT]"] = {
383594,
},
["没有羽毛"] = {
383598,
},
["环绕风暴"] = {
383600,
383601,
},
["强化灼烧"] = {
383608,
},
["狂暴乱舞"] = {
383605,
},
["召唤隐秘的老年厚甲龙"] = {
383607,
},
["[DNT]Titan Ward Orb Reactivation Impact"] = {
383609,
},
["剔脊"] = {
383612,
},
["召唤隐秘的霜爪熊"] = {
383615,
},
["召唤隐秘的老年狐龙"] = {
383617,
},
["[DNT] Override Security"] = {
383619,
},
["召唤隐秘的老年石牙兽"] = {
383620,
},
["召唤隐秘的风暴蜥蜴"] = {
383621,
386099,
},
["召唤隐秘的尊主蝾螈"] = {
383622,
},
["Shiverweb Queen Cosmetic [DNT]"] = {
383623,
},
["召唤隐秘的岩浆猛犸头领"] = {
383624,
},
["Duck Alarm [DNT]"] = {
383625,
},
["召唤隐秘的狐龙"] = {
383626,
},
["召唤隐秘的奥獭"] = {
383627,
},
["召唤隐秘的凝石者"] = {
383628,
},
["召唤隐秘的头领"] = {
383629,
},
["召唤隐秘的晶刺猪"] = {
383630,
},
["召唤隐秘的角行鸟"] = {
383631,
},
["召唤隐秘的欧胡纳"] = {
383632,
},
["召唤隐秘的狂野獒犬"] = {
383633,
},
["召唤隐秘的石牙兽"] = {
383635,
},
["Duck Feathers [DNT]"] = {
383636,
},
["Channel: Water Spout [DNT]"] = {
383638,
},
["召唤隐秘的毒鳍龙"] = {
383639,
},
["召唤隐秘的焰心惧飑鸦"] = {
383640,
},
["召唤隐秘的岩浆猛犸"] = {
383641,
},
["召唤隐秘的熔岩凤凰"] = {
383642,
},
["召唤隐秘的雷霆蜥蜴"] = {
383643,
},
["召唤隐秘的始祖龙"] = {
383644,
},
["召唤隐秘的龙麒"] = {
383645,
},
["召唤隐秘的蝾螈"] = {
383646,
},
["召唤隐秘的尊主始祖龙"] = {
383647,
},
["精制宁铁|A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
383649,
},
["熔火军团"] = {
383651,
383656,
385831,
},
["调和烈焰"] = {
383659,
},
["强化奥术飞弹"] = {
383661,
},
["Cosmetic - Reading Book, Dragon Tome, No frills, Sitting"] = {
383664,
},
["Holding Bottles [DNT]"] = {
383667,
},
["[DND] Area Trigger Tripped Impact"] = {
383672,
},
["[DND] Area Trigger Low Display"] = {
383674,
},
["奥能动力"] = {
383676,
383677,
393939,
},
["Cosmetic - Cancel -  Reading Book, Dragon Tome, No frills, Sitting"] = {
383678,
},
["花岗岩吐息"] = {
383683,
383688,
},
["召唤作战欧胡纳"] = {
383690,
},
["强化幻灭踢"] = {
383695,
},
["Cosmetic - Reading Book, Dragon Tome, No frills, Sitting, 20 seconds [DNT]"] = {
383699,
},
["致死印记"] = {
383704,
383706,
},
["[DNT] Set Health 75-85%, Stop Regen - Self"] = {
383708,
},
["燃烧尸体"] = {
383716,
},
["关进畜栏"] = {
383717,
403256,
},
["陨落"] = {
383718,
},
["[DNT] Kill Credit - Night Elf Healed"] = {
383723,
},
["[DNT] Temporal Deceleration - NPC - 1"] = {
383727,
},
["[DNT] Archmage Cleary Area Trigger"] = {
383732,
},
["停留一会"] = {
383734,
383737,
383740,
},
["炮击就绪"] = {
383738,
386095,
},
["海龟爆炸"] = {
383742,
},
["[DNT] Temporal Deceleration - Crystal - 1"] = {
383744,
},
["艺术家的画架"] = {
383746,
384125,
384544,
385178,
},
["召唤工匠商盟通讯员"] = {
383747,
},
["[DNT]Investigate Wards Kill Credit"] = {
383755,
},
["螺旋劲风"] = {
383756,
},
["螺旋劲风层数递减"] = {
383758,
},
["苦痛免疫"] = {
383762,
},
["Stay a While - Player (Reverse Cast) [DNT]"] = {
383763,
},
["Bear Eat Corpse - Blood Spatter (DNT)"] = {
383769,
},
["艾杰斯亚谜题盒触发"] = {
383777,
},
["[DNT] Dispel Rowdy in small radius"] = {
383778,
},
["抚摸狐龙崽子"] = {
383779,
},
["[DNT] Focusing"] = {
383784,
},
["精制宁铁|A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
383792,
},
["精制龙银|A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
383793,
},
["命令泰瓦恩"] = {
383794,
},
["精制龙银|A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
383795,
},
["精制卡兹格罗金|A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
383796,
},
["精制卡兹格罗金|A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
383797,
},
["炎缚屏障"] = {
1308636,
},
["[DNT] Kill Credit - Crowd Healed"] = {
383806,
},
["Channel: Tinker Titan Orb Seated [DNT]"] = {
383807,
},
["[DNT] Rift Channel"] = {
383808,
},
["Create Conversation - Peppers [DNT]"] = {
383809,
},
["清醒梦游"] = {
383816,
414271,
},
["求生之路？？"] = {
383818,
},
["[DNT] Sentry Visuals"] = {
383822,
},
["集结氏族"] = {
383823,
383824,
},
["In Fishing Hole: River [DNT]"] = {
383826,
},
["Tier 1 Lootable [DNT]"] = {
383827,
386900,
387087,
387100,
},
["Tier 2 Lootable [DNT]"] = {
383828,
386899,
387088,
387099,
},
["Net Cooldown Aura [DNT]"] = {
383829,
386898,
387089,
387098,
},
["占据亚妮库泰[DND]"] = {
383830,
},
["变形：亚妮库泰[DND]"] = {
383831,
},
["占据寇拉威[DND]"] = {
383834,
},
["变形：寇拉威[DND]"] = {
383835,
},
["泰瓦恩冷却"] = {
383847,
},
["狂乱之怒"] = {
383848,
},
["强化暴怒"] = {
383856,
},
["振奋斩杀"] = {
383857,
383859,
385472,
},
["过热高温"] = {
383860,
},
["初始生命"] = {
383861,
},
["召唤小滴岩浆"] = {
383864,
},
["无尽审判"] = {
383876,
403064,
},
["呕吐召唤"] = {
383878,
},
["命令泰瓦恩放牧"] = {
383879,
},
["命令泰瓦恩交锋"] = {
383881,
386972,
},
["太阳王的怒火"] = {
383883,
},
["盛怒武器"] = {
383889,
388049,
},
["[DNT] Dragonspawn Holding Paper"] = {
383914,
},
["癫狂怒羽"] = {
387800,
389407,
},
["Create Nightborne Wine [DNT]"] = {
383924,
383933,
383938,
383943,
383946,
},
["麦琳瑟拉的守望至树影庇护所向下传送"] = {
383930,
},
["大地守护者的熔炉"] = {
383932,
},
["树影庇护所至麦琳瑟拉的守望向上"] = {
383937,
},
["治疗火光"] = {
383939,
},
["[DNT] Activate All Buildings"] = {
383942,
},
["[DNT] Dragonspawn Painting"] = {
383945,
383973,
},
["Quest End Scene (DNT)"] = {
383947,
},
["露恩黛至树影庇护所向上传送"] = {
383948,
},
["树影庇护所至露恩黛向下传送"] = {
383949,
},
["巨龙竞技装备"] = {
386708,
386709,
386711,
386712,
386713,
},
["苦痛嚎叫"] = {
383953,
385479,
385636,
},
["私人谈话"] = {
383961,
383962,
383963,
},
["[DNT] Conversation: Brawl"] = {
383964,
},
["文火慢灼"] = {
383967,
},
["重蹄猛击"] = {
383976,
},
["奥术迅疾"] = {
383980,
},
["召唤隐秘的年长幼龙"] = {
383987,
},
["召唤隐秘的年长寒裘熊"] = {
383988,
},
["任务开始限制光环"] = {
383990,
},
["召唤提尔的投影"] = {
383998,
},
["[DNT] Sandy Death"] = {
383999,
384000,
},
["Summon Peppers [DNT]"] = {
384008,
},
["赞达拉生辣椒"] = {
390482,
},
["Dracthyr Wings Close R ONLY Seated [DNT]"] = {
384010,
},
["Create Charred Peppers [DNT]"] = {
384011,
},
["补充鱼"] = {
384012,
386887,
},
["种族对手场景"] = {
384013,
},
["Channel: Tinker Titan Orb [DNT]"] = {
384023,
},
["野羽的水流溅射"] = {
384025,
},
["天降之火"] = {
384033,
384035,
384038,
406689,
},
["鱼飞弹"] = {
384034,
1266678,
},
["强制施法鱼飞弹"] = {
384040,
},
["战略专家"] = {
384041,
},
["超级对撞金刚"] = {
384061,
384735,
385021,
},
["核心碎裂"] = {
384054,
384096,
},
["[DNT] Kill Credit: Get Raw Peppers"] = {
384055,
},
["Zandalari Male Hold Peppers [DNT]"] = {
384059,
},
["发散思维"] = {
384060,
},
["迅猛龙之捷"] = {
384062,
384084,
385469,
},
["持久迅捷"] = {
384063,
},
["破碎石英"] = {
384065,
},
["聚力"] = {
384067,
},
["召唤宠物风隼 - 兽栏管理员"] = {
384075,
},
["水晶猛击"] = {
470040,
1251532,
},
["泰坦投掷"] = {
384090,
},
["冲锋目标生物"] = {
384093,
},
["Translocation Book Cosmetic"] = {
384094,
},
["报警炮塔"] = {
384119,
384122,
},
["狂暴之吼"] = {
384100,
384102,
},
["驱散奥术屏障"] = {
384101,
},
["[DNT] Reset Counter"] = {
384103,
},
["[DNT] Cosmetic Transform: CDI 0 (Accepts Override Points)"] = {
384105,
},
["护盾能量"] = {
384108,
},
["破裂投掷"] = {
384110,
394354,
},
["精准爆炸"] = {
467492,
},
["[DNT] Attack"] = {
384123,
384188,
384189,
429624,
1253695,
1253701,
1266152,
1266155,
1266156,
1266164,
1266189,
1287921,
},
["[DNT] Detect Scorchling"] = {
384127,
},
["[DNT] Timeline: Primalist RP"] = {
384133,
},
["交互（召唤驯养的岩浆猛犸）"] = {
384137,
},
["[DNT] Despawn Clones - 1"] = {
384142,
},
["溢流漩涡"] = {
384143,
384669,
},
["聚焦漩涡"] = {
384146,
},
["Phase Blocker For Walk Back to Original Position [DNT]"] = {
384147,
},
["暴怒漩涡"] = {
384149,
},
["席卡尔指导：急速"] = {
384156,
},
["双诛"] = {
384177,
},
["席卡尔指导：爆击"] = {
384159,
},
["处决者的意志"] = {
384162,
384173,
406937,
406940,
},
["Create Conversation - Spawn Crabs [DNT]"] = {
384164,
},
["平原之赐"] = {
384165,
},
["Scene Transition (DNT)"] = {
384167,
},
["席卡尔指导：全能"] = {
384168,
},
["席卡尔指导：精通"] = {
384169,
},
["[DNT]Refti Run Away"] = {
384170,
},
["制造物品：蒸汽"] = {
384171,
},
["烈焰大师"] = {
384174,
1217750,
},
["Holding Cooked Meat [DNT]"] = {
384175,
},
["[DNT] Channel Arcane Beam"] = {
384180,
384439,
389643,
},
["Peppers Name Override [DNT]"] = {
384181,
},
["净化微风"] = {
384182,
384281,
384282,
384285,
385440,
},
["[DNT] Channel Staff"] = {
384190,
},
["凡图斯符文：艾拉诺格"] = {
384192,
384195,
384200,
384201,
384202,
384203,
},
["席卡尔女猎手的技艺"] = {
384193,
},
["Channel: Read Floating Book (Dragon) (BronzeFX) [DNT]"] = {
384196,
409191,
},
["Ping Dracthyr (DNT)"] = {
384204,
},
["凡图斯符文：泰洛斯"] = {
384205,
384206,
384207,
384208,
384209,
384210,
},
["凡图斯符文：原始议会"] = {
384211,
384212,
384213,
384215,
384216,
},
["凡图斯符文：阿梅达希尔"] = {
384214,
425358,
},
["凡图斯符文：瑟娜尔丝，冰冷之息"] = {
384217,
384218,
384219,
384220,
384221,
384222,
},
["凡图斯符文：晋升者达瑟雅"] = {
384224,
384225,
384226,
384227,
384228,
384229,
},
["凡图斯符文：巢穴守护者迪乌尔娜"] = {
384230,
384231,
384232,
384233,
384234,
384235,
},
["凡图斯符文：库洛格·恐怖图腾"] = {
384236,
384237,
384238,
384239,
384240,
384241,
},
["凡图斯符文：莱萨杰丝"] = {
384242,
384243,
384244,
384245,
384246,
384247,
},
["岩浆投掷"] = {
384250,
},
["10.0 Sound Effect Aura 1 - Strangle - Vehicle Test"] = {
384254,
},
["改变天赋"] = {
384255,
},
["岩浆壶"] = {
384256,
},
["获取核心碎片"] = {
384259,
},
["应用强化按钮"] = {
384263,
},
["接地线路"] = {
384266,
395598,
395599,
395600,
},
["传送回雕像"] = {
384274,
400326,
},
["[DNT] Cancel Emerald Grief"] = {
384275,
},
["倾泻之力"] = {
384276,
},
["核心碎片"] = {
384278,
},
["[DNT] Dead - Resurrect Aura"] = {
384283,
434445,
},
["[DNT] Arcane Stack Aura"] = {
384288,
},
["交付补给"] = {
384297,
384328,
384402,
},
["禅心冲锋"] = {
384299,
384301,
384387,
384429,
384504,
384570,
},
["巴尔夫的伏击"] = {
384302,
384325,
386168,
},
["Mini Pet Heart [DNT]"] = {
384303,
},
["[DNT] Rejuvenation"] = {
384322,
},
["旋转蜗牛"] = {
384323,
384407,
},
["Projection Activates (Cosmetic)"] = {
384324,
385785,
},
["[DNT]Water Elemental Channel Titan Temple"] = {
384326,
},
["离水之鱼立即消灭"] = {
384330,
},
["No NPC Damage Below Override Points% - Test (ERR)"] = {
384335,
},
["OnLunkerr Handler (Harpooned Cosmetic!)"] = {
384339,
},
["Witness Rellen [DNT]"] = {
384342,
384563,
384589,
},
["[DNT]Water  Elementals Throwing Things"] = {
384344,
},
["[DNT] Cauldron Vis"] = {
384345,
},
["湍急漩涡"] = {
384359,
},
["[DNT] Time-Crazed"] = {
384381,
},
["微缩之误"] = {
384384,
},
["冰冷横扫"] = {
384385,
},
["Aura Required [DNT]"] = {
384386,
392824,
446633,
},
["见证雷伦的传奇"] = {
384389,
384564,
384588,
},
["副武器"] = {
384391,
384404,
},
["征伐"] = {
384392,
},
["弧光能量涌动"] = {
384393,
},
["拆除电池"] = {
384394,
384399,
},
["Cancel - Aura Required [DNT]"] = {
384395,
},
["[DNT] Crafting a card"] = {
384398,
},
["始源漩涡"] = {
384405,
},
["Attack2H>CombatWound [DNT]"] = {
384408,
},
["对搏光环：攻击2H/1H/致伤/躲闪"] = {
384409,
},
["Eat Cooked Meat [DNT]"] = {
384410,
384432,
1217200,
},
["静电积聚"] = {
384411,
384437,
},
["Kill Credit: Energy Captured"] = {
384413,
},
["捕捉能量"] = {
384414,
398044,
},
["[DNT] Dismount"] = {
384417,
400324,
434864,
},
["酝酿"] = {
384419,
384438,
384457,
},
["制造物品：充能瓶"] = {
384420,
},
["闻着像肉"] = {
384425,
},
["旋风酒"] = {
384435,
},
["Channel: Read Floating Book (Dragon) (BlueFX) [DNT]"] = {
384436,
},
["[DNT] Cauldron Vis - Cleansed"] = {
384440,
},
["托里姆的祈咒"] = {
384444,
1219461,
},
["巫医血统"] = {
384447,
},
["排名+ 钓鱼技能"] = {
384458,
},
["重温塔皮努克的故事"] = {
384480,
},
["[DNT] Periodic WS Check"] = {
384482,
386917,
388030,
},
["管理者瑟利斯特拉"] = {
384483,
},
["Cosmetic Spear Stack"] = {
384484,
384488,
},
["黏胶鞋"] = {
384485,
},
["可汗冲撞"] = {
384497,
},
["Just JumpCharged"] = {
384500,
},
["[DNT] Ghost Disappear"] = {
384502,
},
["[DNT] Ping Celormu 4"] = {
384505,
418285,
},
["[DNT] Ballista Checked"] = {
384506,
},
["金云"] = {
384509,
},
["Hold Bucket [DNT]"] = {
384513,
},
["Quest Accept: Cover [DNT]"] = {
384517,
437058,
},
["[DNT] Backup Teleport Item"] = {
384521,
443279,
},
["欧恩纳拉的祝福"] = {
384522,
},
["泰坦之拳"] = {
384524,
},
["解释一下"] = {
384525,
384526,
384527,
},
["看护者的祝福"] = {
384560,
},
["依偎"] = {
384533,
397575,
},
["喂食基尔皮"] = {
384538,
},
["搬运池塘小马"] = {
384540,
},
["召唤基尔皮"] = {
384541,
},
["[DNT] Become Teera"] = {
384542,
},
["温暖的毛皮"] = {
384543,
},
["山羊头槌击退"] = {
384545,
},
["强制施法山羊头槌"] = {
384546,
},
["给基尔皮来点海鲜"] = {
384549,
},
["[DNT] Maintain Summon Teera Vehicle"] = {
384551,
},
["创建驭龙术天赋配置"] = {
384557,
},
["[DND] Banner Planted Credit"] = {
384559,
},
["喂食自己"] = {
384561,
},
["[DNT] Forge Inspection"] = {
384562,
},
["破龙者的全能"] = {
384565,
},
["[DNT]Sit Ground and Cheer"] = {
384567,
},
["[DNT]Cancel Bottle Drinking Aura"] = {
384572,
},
["Channel: Look Through Spyglass (Undead Female) [DNT]"] = {
384573,
},
["Periodic Damage - Generic [DNT]"] = {
384576,
},
["[DNT] Near the Dim Forge"] = {
384578,
},
["致命阵风"] = {
384650,
384654,
},
["Dummy ping [DNT]"] = {
384582,
384593,
386358,
401259,
},
["不破决心"] = {
384583,
384986,
},
["Greet Kilpi [DND]"] = {
384586,
},
["贾拉丁锤子"] = {
384587,
},
["[DND] Summon Planted Banner"] = {
384592,
},
["可汗卫队之血"] = {
384598,
384605,
},
["反魔法炸弹"] = {
384595,
384596,
},
["Ready [DNT]"] = {
384600,
},
["[DNT]Earth Elemental Channel Titan Temple"] = {
384602,
},
["Channel: Carry Explorers Supplies (Crate,Barrel,Jug,Scrolls) [DNT]"] = {
384603,
},
["携带蜗牛"] = {
384606,
},
["Tier 1 Rank Testing (DNT)"] = {
384609,
},
["Conversation: Wrathion Getting Ready [DNT]"] = {
384610,
},
["繁饰巨龙雕像"] = {
384618,
},
["时光回火"] = {
384617,
},
["Channel: Water Spout and Earth Spikes [DNT]"] = {
384619,
},
["嘎嘎攻击"] = {
384621,
},
["闪电飑风"] = {
384647,
},
["正在安抚雏龙"] = {
384627,
},
["头领的命令"] = {
384629,
},
["踏敌铁蹄速度区域"] = {
384639,
},
["重创之力"] = {
384660,
384677,
},
["格拉尼斯的劲久之鳞"] = {
434270,
},
["狂暴：狂乱"] = {
384668,
},
["[DNT] Cosmetic - Sleep Zzz"] = {
384670,
1236801,
1236823,
},
["狂暴：丛林猎手"] = {
384671,
},
["散播朽烂"] = {
384672,
},
["Belongings Acquired [DNT]"] = {
384676,
},
["Totem Acquired [DNT]"] = {
384681,
},
["龙银矿脉"] = {
384688,
},
["熔火龙银矿脉"] = {
384690,
},
["宁铁矿脉"] = {
384692,
},
["富龙银矿脉"] = {
384693,
},
["锻造专精研习"] = {
384695,
},
["晶体咆哮"] = {
384697,
},
["炼金专精研习"] = {
384700,
},
["附魔专精研习"] = {
384701,
},
["工程学专精研习"] = {
384702,
},
["草药学专精研习"] = {
384703,
},
["珠宝加工专精研习"] = {
384705,
},
["剥皮专精研习"] = {
384708,
},
["裁缝专精研习"] = {
384709,
},
["[DNT] Check Summon Artisan's Courier"] = {
384712,
},
["[DNT] Summon Lava Snail"] = {
384714,
440027,
},
["被羽毛覆盖"] = {
384715,
384920,
386950,
399338,
399340,
399341,
},
["[DNT] Summon Magma Pot"] = {
384718,
},
["[DNT] Summon Hammer"] = {
384719,
},
["召唤风暴小怪"] = {
384727,
384729,
},
["优秀，为我重命名"] = {
384731,
},
["普通，为我重命名"] = {
384732,
},
["史诗，为我重命名"] = {
384733,
},
["Smoky poof - Self [DNT]"] = {
384734,
},
["[DNT] Ping Boss"] = {
384737,
412759,
},
["召唤唤雷者"] = {
384757,
},
["[DNT] Mirror Image"] = {
384762,
427424,
1217313,
},
["携带丢弃的玩具"] = {
384769,
},
["放下丢弃的玩具"] = {
384770,
},
["Wild Arcana Summon (DNT)"] = {
384771,
384772,
},
["死亡时 - 触发狂野魔法"] = {
384774,
},
["大锅研究者"] = {
384785,
384786,
384788,
},
["收集暗月卡片"] = {
384787,
},
["碎刀片"] = {
384790,
385638,
388998,
},
["Death - instant - self [DNT]"] = {
384793,
},
["惊讶的蚕虫"] = {
384794,
},
["猎人闪避"] = {
384799,
},
["修复鼓"] = {
384800,
384814,
},
["共鸣钥匙"] = {
384802,
},
["[DNT] Ping Soldier to Attack"] = {
384805,
},
["明澈圣印"] = {
384815,
},
["[DNT] Humming Crystal 01"] = {
384811,
},
["[DNT] Humming Crystal 02"] = {
384812,
},
["[DNT] Humming Crystal 03"] = {
384813,
},
["玩弄食物"] = {
384816,
},
["被玩弄"] = {
384817,
},
["建立联系"] = {
384818,
},
["Slime Chest [DNT]"] = {
384819,
},
["Darkmoon Card Credit"] = {
384822,
},
["驭空者的怜悯"] = {
384824,
388376,
},
["[DND] Crystal Visual"] = {
384833,
},
["Cosmetic Flavor[DNT]"] = {
384835,
1234759,
},
["[DNT] Aura - Rocket Base"] = {
384836,
},
["Spawn Chest [DNT]"] = {
384844,
384846,
390291,
397073,
397074,
401404,
},
["[DNT]Slimed Cub Effect"] = {
384845,
},
["咸鱼抽脸！"] = {
384853,
384854,
},
["[DND] Enchanted"] = {
384856,
},
["[DNT] Curious Glyph. Remove Item and Cancel Aura (MJS)"] = {
384857,
},
["宝珠弹幕"] = {
384858,
384859,
384860,
},
["预见"] = {
384861,
384862,
384863,
384864,
384865,
},
["风暴喷涌图腾"] = {
384881,
384888,
386427,
386915,
},
["风暴喷涌闪电"] = {
384883,
},
["Overcharged Tesla Coil Active [DND]"] = {
384884,
},
["切割电源线"] = {
384885,
384886,
384887,
},
["足以乱真的救急电缆"] = {
447366,
},
["奔驰射击"] = {
384896,
384898,
384900,
},
["怜悯圣印"] = {
384897,
},
["骨箭乱射"] = {
384899,
},
["Create Book [DNT]"] = {
384912,
404486,
},
["牺牲报偿"] = {
395081,
},
["Nesingwary Conversation Trigger [DNT]"] = {
384915,
},
["窒息一"] = {
384923,
},
["窒息二"] = {
384925,
},
["被囚禁的菲莱克"] = {
384928,
},
["[DND] Banner Target"] = {
384932,
},
["召唤飞瀑阔步者，重置自身"] = {
384937,
},
["被反制"] = {
384938,
391956,
},
["取消窒息二"] = {
384939,
},
["Slime Spawn Aura (Dummy)"] = {
384950,
},
["Slime Spawn Aura Remove Stack (Dummy)"] = {
384951,
},
["乘坐巨龙到王座"] = {
384954,
392402,
},
["召唤绿龙"] = {
384955,
},
["[DNT] Crates Visual"] = {
384956,
},
["毒瘴之种"] = {
384957,
395247,
395249,
},
["[DNT] Attach Rope to Hornswog"] = {
384959,
},
["引发愤怒"] = {
384967,
},
["引发愤怒击退"] = {
384968,
},
["声如雷鸣"] = {
384969,
},
["香味肉块"] = {
384970,
},
["[DNT] Trigger Ruriq to Despawn"] = {
384983,
},
["Conversation Cleanup [DNT]"] = {
384985,
},
["高举旗帜"] = {
384988,
388150,
388179,
388191,
},
["召唤青铜龙"] = {
384990,
},
["上好的汤"] = {
384998,
},
["决心经过了考验"] = {
385002,
},
["大地灌注"] = {
385004,
407679,
407693,
},
["Near Garden Water [DNT]"] = {
385018,
},
["邪污撕咬"] = {
385024,
},
["机械速度"] = {
385030,
},
["碧蓝强化"] = {
385035,
406534,
},
["Aura Barrier (DNT)"] = {
385040,
},
["Cosmetic [DNT]"] = {
385050,
418267,
472254,
472256,
1215839,
1239429,
},
["Permanent Feign Death (Cosmetic Only, Sleep Anim) [DNT]"] = {
385057,
},
["奥丁之怒副手"] = {
385061,
},
["Frost to Earth Jump Charge"] = {
385066,
},
["Earth to Frost Jump Charge"] = {
385067,
},
["正在照料雏龙"] = {
385070,
},
["维持安好之日"] = {
385087,
},
["战铸"] = {
385088,
},
["奥术照片模式"] = {
385089,
},
["安好之日"] = {
385091,
452656,
},
["取消自拍。"] = {
385092,
1226562,
1231661,
},
["召唤海象人图腾 - 仅声音"] = {
385094,
397396,
},
["奥术自拍神器"] = {
385095,
},
["风爆宝珠"] = {
385096,
},
["雷霆余震"] = {
385099,
},
["[DNT] Lava Beam"] = {
385101,
396755,
},
["踢机器"] = {
385105,
},
["召唤巨龙黑色"] = {
385107,
},
["震荡尖塔"] = {
385109,
385124,
385147,
385158,
395242,
},
["Eagle Carrying Duckling [DNT]"] = {
385110,
},
["维持邪能风暴"] = {
385112,
},
["召唤托鲁伊基"] = {
385113,
385114,
},
["丝质惊喜"] = {
385116,
},
["[DNT] Ping Image"] = {
385117,
},
["[DNT] Proc Combat Ping Image"] = {
385118,
},
["奥术空气"] = {
385121,
},
["平静气旋"] = {
385123,
},
["维持平静气旋"] = {
385128,
},
["秩序圣印"] = {
385129,
},
["Arcane Air Area Trigger (DNT)"] = {
385132,
},
["维持冰冠冰川"] = {
385136,
},
["页岩吐息"] = {
385137,
},
["上古龙纹织布机"] = {
385139,
385150,
},
["燃烧天空"] = {
385151,
},
["维持燃烧天空"] = {
385152,
},
["维持扭曲虚空"] = {
385162,
},
["无尽寒霜"] = {
385167,
},
["[DNT] Summon Warden"] = {
385175,
},
["Ancient Dragonweave Loom Credit"] = {
385180,
},
["压制蛙鸣"] = {
385181,
385187,
},
["端着茶具"] = {
385184,
1232522,
},
["恶臭吐息"] = {
385186,
388060,
},
["雪球击退"] = {
385195,
},
["尚未实装"] = {
385196,
},
["轰希尔火箭材料清单"] = {
385201,
},
["深渊低语"] = {
456595,
},
["命运低语"] = {
1224823,
},
["[DNT] Trigger Lava Beam"] = {
385224,
385287,
385288,
},
["Lava Spray [DNT]"] = {
385226,
},
["[DNT] Rising Tempest Spawn"] = {
385227,
},
["[DNT] Kill Credit: Brawl Complete"] = {
385230,
},
["[DNT] Kill Credit (Flowery 2)"] = {
385231,
},
["On Death Effect (Cosmetic)"] = {
385232,
},
["[DNT] Always Sheathed"] = {
385235,
},
["[DNT] Respawn Geode"] = {
385236,
},
["疾啸狂风初始推送"] = {
385237,
},
["飞行点：黑曜堡垒"] = {
385238,
},
["placeholder"] = {
385240,
},
["[DNT] Summon Wraith"] = {
385241,
},
["[DNT] Teleport FROM Seat of the Aspects"] = {
385242,
},
["持有石板"] = {
385244,
406947,
},
["跃动爆裂旋涡"] = {
385245,
},
["[DNT] Despawn Geode"] = {
385259,
},
["充能突袭"] = {
385263,
},
["[DNT] Lava Beam Counter"] = {
385268,
385278,
385279,
},
["气流强音昏迷"] = {
385269,
},
["[DNT] Respawn Counter"] = {
385271,
},
["[DNT] Kill Credit (Flowery)"] = {
385272,
},
["讲坛解码"] = {
385274,
},
["携带球"] = {
385275,
},
["正在携带炸药桶"] = {
385289,
},
["魔法雪橇"] = {
385298,
},
["Item Purchase Credit [DNT]"] = {
385299,
},
["带齿陷阱"] = {
385302,
385303,
},
["再造装备"] = {
385304,
389190,
389191,
389192,
389193,
389194,
389195,
389196,
425136,
425137,
425138,
425139,
425140,
425142,
425143,
434019,
471040,
471041,
471042,
471043,
471044,
471045,
471046,
471047,
},
["Create Fabric Scrap Conversation 2 [DNT]"] = {
385306,
},
["Create Fabric Scrap Conversation 3 [DNT]"] = {
385307,
},
["搭建龙鳞探险队的探险帐篷"] = {
385333,
},
["Stealth Trigger (DNT)"] = {
385334,
},
["奥术隐匿"] = {
385335,
},
["魔法甜点"] = {
385337,
},
["奥术恐惧"] = {
385341,
},
["奥术践踏"] = {
385344,
},
["[DNT] Hearthstone Bind Reporting"] = {
385345,
},
["治疗镖"] = {
385350,
},
["水晶泰坦脉冲"] = {
385357,
},
["降至源头"] = {
385362,
},
["Make Gem [DNT]"] = {
385364,
385381,
},
["Warpcaster's Portal"] = {
385365,
385366,
385367,
},
["祝福覆盖"] = {
385369,
},
["[DNT] Disappear"] = {
385374,
},
["Sendrax Smash [DNT]"] = {
385376,
},
["Projection Visual (Cosmetic)"] = {
385378,
},
["奥术静滞"] = {
385379,
388852,
393315,
393441,
393448,
403586,
460162,
1244365,
1251164,
},
["时间跳跃"] = {
409464,
},
["Knockback Small [DNT]"] = {
385385,
},
["硬尾打击"] = {
385386,
385905,
},
["召唤斥候托木尔"] = {
385388,
},
["腿部打击"] = {
385390,
},
["时空偏差"] = {
385397,
},
["[DNT] Chance to Hiccup"] = {
385398,
},
["召唤可汗卫士1"] = {
385400,
},
["幽魂飞跃"] = {
385412,
385434,
385825,
},
["神圣志向"] = {
385416,
},
["[DNT] Alter Time Poof Visual"] = {
385418,
},
["建造防御之球"] = {
385419,
},
["破坏者之狂"] = {
385699,
},
["敏锐圣印"] = {
385425,
},
["坚决"] = {
385427,
431870,
},
["[DNT] Defense Orb Creation"] = {
385428,
},
["奥术生命"] = {
385429,
},
["奥术傀儡攻击"] = {
385431,
},
["戒卫"] = {
385438,
},
["奥术之运"] = {
385444,
},
["你是一位铁匠！"] = {
385448,
385454,
},
["力量圣印"] = {
385450,
},
["你是一位炼金师！"] = {
385452,
385453,
},
["你是一位附魔师！"] = {
385455,
385458,
},
["爆炸地图"] = {
385456,
385651,
},
["Sword Rested on Shoulder [DNT]"] = {
385457,
},
["你是一位工程师！"] = {
385459,
385592,
},
["你是一位草药师！"] = {
385460,
385599,
},
["Storm Punch [DNT]"] = {
385461,
},
["你是一位铭文师！"] = {
385465,
385596,
},
["Ping Warpcaster Delandra"] = {
385466,
},
["Summon Mana Wyrm"] = {
385467,
},
["乘坐跃地者"] = {
385468,
},
["[DNT] Maintain Summons - Murloc Hopper"] = {
385470,
},
["召唤迁跃法师黛兰德拉"] = {
385471,
},
["Quest Cleanup"] = {
385474,
386068,
396705,
},
["明白道理……"] = {
385477,
},
["树影庇护所至露恩黛向下传送[个人]"] = {
385480,
},
["依靠武器"] = {
385485,
},
["[DNT] Summon - Murloc Hopper"] = {
385487,
},
["[DNT] Quest Complete: Send Event"] = {
385488,
},
["投掷魔法幼龙蛋糕"] = {
385491,
},
["钴蓝追逐"] = {
385494,
},
["召唤风暴轰炸者"] = {
385495,
},
["Tyr's Shield (Area Trigger)"] = {
385496,
},
["Drink Potion [DNT]"] = {
385497,
1251318,
1252032,
1304122,
},
["Tyr's Shield (Visual)"] = {
385498,
},
["[DNT] Timeline: Balakar Mystic"] = {
385502,
},
["[DNT] Maruuk War Stomp AI Aura"] = {
385521,
},
["Dracthyr Reaction Ping Orgrimmar [DNT]"] = {
385522,
},
["Dracthyr Reaction Aura Orgrimmar [DNT]"] = {
385523,
},
["Fishing (Nat Pagle Pole + Murloc  Bobber) [DNT]"] = {
385529,
},
["爆裂水晶"] = {
386783,
},
["踏敌铁蹄"] = {
385533,
392908,
},
["塞罗尔穆的帮助"] = {
385534,
385535,
},
["燃焰弹幕"] = {
1305865,
1310625,
},
["Tapionnuq Cuddles Kilpi [DND]"] = {
385550,
},
["Channel: Lava Ball (With Pool) (VISUAL HIGHER UP) [DNT]"] = {
385552,
},
["[DNT] Centaur Spirits Ultimate AI Aura"] = {
385554,
},
["[DNT] Cancel Centaur Ultimate AI Aura"] = {
385562,
},
["靠近莱萨杰丝"] = {
385565,
},
["[DNT] Teera Repelling Wind AI Aura"] = {
385566,
},
["泰坦囚笼"] = {
385570,
},
["强化压制"] = {
385571,
},
["强化致死打击"] = {
385573,
},
["远古宝珠"] = {
385781,
},
["你是一位珠宝匠！"] = {
385586,
385593,
},
["你是一位制皮师！"] = {
385587,
385594,
},
["你是一位矿工！"] = {
385588,
385595,
},
["你是一位剥皮师！"] = {
385589,
385597,
},
["你是一位裁缝！"] = {
385590,
385598,
},
["专业学徒"] = {
385614,
},
["20%生命值"] = {
385617,
419973,
},
["召唤拜荒者"] = {
385618,
385630,
},
["[DNT] A Gift for Miguel - Clean Up"] = {
385622,
385623,
},
["Eat a Marmoset [DNT]"] = {
385624,
},
["坚定光环"] = {
385633,
},
["PvP Flare Gun (DNT)"] = {
385637,
385642,
385647,
385653,
},
["迅捷复仇光环"] = {
385639,
},
["Enemy Projection Visual (Cosmetic)"] = {
385640,
},
["[DNT/Unused] Present Jar"] = {
385654,
},
["Threat Ping"] = {
385661,
},
["欧恩哈拉的恩赐"] = {
385665,
},
["[DNT/Unused] Present Dagger"] = {
385694,
},
["心流状态"] = {
385696,
390148,
1246922,
1249540,
1331597,
},
["[DNT/Unused] Present Watering Can"] = {
385705,
},
["高度集中"] = {
385709,
},
["[DNT] Ping - Deathwing Dead"] = {
385715,
},
["Knockback Area Trigger Aura"] = {
385717,
},
["无情掠夺"] = {
385718,
470068,
470070,
},
["口袋满满"] = {
385720,
},
["魔法零食"] = {
385721,
},
["静默风暴"] = {
385722,
385727,
},
["强制施法元素首领击杀"] = {
385729,
},
["召唤零食"] = {
385730,
},
["元素首领击杀光环"] = {
385731,
},
["嗖！"] = {
385732,
1257917,
},
["Kill Random Target"] = {
385733,
},
["协同杀戮"] = {
385739,
389879,
},
["[DNT] Flight Over - Murloc Hopper"] = {
385741,
},
["急饿"] = {
385743,
1253981,
},
["[DNT] Cancel Summons - Murloc Hopper"] = {
385746,
},
["Always Malfunction (DNT)"] = {
385749,
},
["[DNT] Teleport Check - Murloc Hopper"] = {
385750,
},
["[DNT] Cancel Everything - Murloc Hopper"] = {
385751,
},
["投掷魔法野猪糖果"] = {
385760,
},
["Furious Dragon Ping Djaradin"] = {
385780,
},
["掀桌"] = {
385782,
385790,
},
["蓬乱毛皮"] = {
385786,
385787,
},
["[DNT] Permanent Feign Death"] = {
385788,
},
["Scalecracker Bonus Objective [DNT]"] = {
385791,
},
["Channel: FlySitGround [DNT]"] = {
385801,
},
["狩猎强弓"] = {
391194,
391213,
391214,
391216,
391994,
},
["猛烈旋风"] = {
385805,
388046,
},
["传送至瓦德拉肯"] = {
385808,
408574,
408746,
},
["凶猛狂暴"] = {
385810,
},
["病痛与折磨"] = {
385815,
},
["腐朽迸发"] = {
423687,
},
["覆盖能量显示"] = {
385829,
},
["Send Event: Summon Mana Wyrm"] = {
385837,
},
["Captain Exposition Flavor [DNT]"] = {
385839,
},
["奥术之勇"] = {
385841,
},
["奥术均衡器"] = {
385844,
385845,
385846,
385847,
397091,
},
["放生鱼类"] = {
385852,
392828,
},
["空投鱼"] = {
385853,
},
["Extra Button [DNT]"] = {
385854,
},
["[DNT] Professions Onboarding Skip"] = {
385855,
},
["烂鱼箭"] = {
385859,
385861,
386167,
386339,
386557,
},
["剧毒河豚爆破"] = {
385862,
},
["警醒的雷匠"] = {
385863,
385866,
385873,
},
["奥术河豚爆破"] = {
385865,
},
["浊水气泡"] = {
385867,
},
["艾泽鱼人冲锋"] = {
385869,
385870,
},
["[DNT] Azmurloc Charge Called"] = {
385872,
},
["[DNT] Summon Azmurloc - 3a"] = {
385874,
},
["[DNT] Summon Azmurloc - 3b"] = {
385875,
},
["[DNT] Summon Azmurloc - 3c"] = {
385876,
},
["破碎尖塔"] = {
388333,
},
["Weekly Blocker Aura [DNT]"] = {
385880,
},
["埋芙"] = {
385882,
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
["坚如钢钉"] = {
385888,
385890,
},
["焦躁的新兵"] = {
385894,
385895,
385896,
},
["大地湮灭"] = {
385898,
385913,
},
["消灭进度：受伤的雏龙交互"] = {
385900,
},
["[DNT] Summon Companions"] = {
385901,
},
["水晶之疾"] = {
433768,
433786,
},
["[DNT] Ready2HL Arms only"] = {
385904,
},
["树液"] = {
385908,
385932,
},
["维持暴风雨"] = {
385910,
429197,
},
["维持暴风雪"] = {
385915,
},
["地壳践踏"] = {
397219,
},
["我和我自己"] = {
385917,
},
["Grow and Image (DNT)"] = {
385918,
},
["热舞明星"] = {
385919,
385921,
},
["警醒的哥利亚"] = {
385920,
385922,
385927,
},
["能量流动"] = {
385923,
},
["[DNT] Murloc Pilot Attire"] = {
385924,
},
["维持沙尘暴"] = {
385926,
},
["灰烬漫天"] = {
385928,
},
["维持灰烬漫天"] = {
385929,
},
["Fishing (Chief Telemancer Oculeth + Portal) [DNT]"] = {
385933,
},
["[DNT] RP Chat Bubble"] = {
385934,
424930,
424932,
424933,
424934,
424935,
435271,
436403,
441339,
443296,
443849,
445182,
446157,
450122,
463787,
469216,
469217,
469218,
469219,
1223636,
1226496,
1226902,
1226992,
1227101,
1227169,
1231780,
1231985,
1232092,
1232455,
1232602,
1232656,
1232658,
1232977,
1233294,
1233648,
1233696,
1233816,
1238955,
1239291,
1243688,
1243730,
1243750,
1247302,
1249978,
1250017,
1250018,
1250030,
1250245,
1260895,
1260920,
1260924,
1260925,
1277478,
1277481,
1278075,
1278077,
1278080,
1278801,
1278988,
1279620,
1289318,
1295012,
},
["[DNT] Injured Kneeling"] = {
385935,
},
["[DNT] Apply Aura"] = {
385936,
388208,
433980,
439485,
440453,
},
["界门旅行"] = {
385938,
386435,
392960,
},
["Projectile Propulsion Pinion Windup (DNT)"] = {
385943,
},
["Spawn Chest Missile [DNT]"] = {
385944,
},
["连锤鸟"] = {
385945,
},
["驱散屏障"] = {
385955,
},
["通往碧蓝魔馆入口的传送门"] = {
385961,
},
["Cosmetic - SitGround and WAGuard03 Breakable"] = {
385962,
},
["Cosmetic - Kneel and Channel - Green"] = {
385964,
},
["[DND] Telemantic Fishing"] = {
385967,
},
["注能：冰霜"] = {
385972,
},
["魔网感染"] = {
385975,
},
["注能：大地"] = {
385982,
},
["注能：腐朽"] = {
385984,
},
["注能：泰坦"] = {
385985,
},
["流泻奥能"] = {
385987,
386177,
390321,
390324,
390486,
390489,
390499,
390501,
390505,
390509,
390525,
390527,
390564,
390566,
405266,
405268,
},
["[DNT]Strunraan's Tempest"] = {
385991,
387742,
},
["踏敌铁蹄速度增益"] = {
385992,
},
["示踪之眼"] = {
385993,
},
["揭示龙眼石"] = {
385994,
},
["召唤可汗卫士2"] = {
386004,
},
["召唤可汗卫士3"] = {
386005,
},
["Trigger Self and Summons + Phase Shift"] = {
386006,
},
["鳄鱼人冲浪板"] = {
386010,
386048,
},
["盾牌专精效果"] = {
386011,
},
["剧烈消散"] = {
386019,
386021,
},
["不稳定的狂风"] = {
386022,
},
["持久防御"] = {
386027,
},
["鲨鱼伪装"] = {
386032,
},
["鲨鱼！！"] = {
386036,
},
["Cancel Quest Auras [DNT]"] = {
386038,
},
["Kill Credit: Otter [DNT]"] = {
386044,
},
["Phase Disqualifier"] = {
386047,
},
["群体灌注"] = {
386050,
},
["Combat Phase 2 Aura"] = {
386052,
},
["[DNT] Summon Bronze Crystal Chunks - 4b"] = {
386055,
},
["S.A.V.I.O.R. Sass (DNT)"] = {
386062,
},
["[DNT] Maruuk Frightful Roar AI Aura"] = {
386064,
},
["拔取棘刺"] = {
386066,
},
["Ping Summons to Despawn"] = {
386069,
},
["强化盾牌冲锋"] = {
386073,
},
["Channel: Storm to Targets [DNT]"] = {
386074,
},
["Storm Stunned [DNT]"] = {
386080,
},
["[DNT] Validate on Boat"] = {
386083,
},
["[DNT] Ballistae Kill Credit"] = {
386086,
},
["龙崽蛋糕"] = {
386089,
},
["拓展能量"] = {
386090,
},
["[DNT] Teera Stop Jumping AI Aura"] = {
386091,
},
["Create Converstation"] = {
386093,
},
["喂食鸣火鸭"] = {
386094,
},
["召唤隐秘的凶猛的泰坦之牙"] = {
386098,
},
["召唤膨胀兔子"] = {
386100,
},
["鹰身人的印记"] = {
386103,
},
["失落的提尔之书"] = {
386104,
},
["Mod Scale +25% [DNT]"] = {
386109,
},
["召唤隐秘的深水蝾螈"] = {
386114,
},
["史前法杖"] = {
386115,
},
["Restrained - Radza (DNT)"] = {
386117,
},
["Sparring Aura: DragonSpit (from Victim) [DNT]"] = {
386140,
},
["Proto-whelp Torment Rabbit [DNT]"] = {
386142,
},
["召唤隐秘的始祖恐天龙"] = {
386143,
},
["Create Letter [DNT]"] = {
386145,
449299,
},
["群体造食术"] = {
386146,
},
["被吞噬的能量"] = {
386148,
},
["召唤隐秘的崖居龙麒"] = {
386151,
},
["阅读符文"] = {
386161,
386169,
386171,
386189,
386190,
},
["转移奥能"] = {
386162,
},
["召唤隐秘的繁盛的箭花兽"] = {
386166,
},
["镇压灵魂"] = {
386170,
},
["安尼赫兰训练"] = {
386174,
386176,
},
["Override Area"] = {
386183,
},
["[DNT]Dapper"] = {
386184,
387454,
424711,
},
["恶魔知识"] = {
386185,
},
["[DNT] Tell Summoner to Shoot Bird"] = {
386186,
},
["打开容器"] = {
386193,
},
["奈辛瓦里快速射击"] = {
386197,
},
["魔能钢铁"] = {
386200,
},
["Eagle Free of Primalist [DNT]"] = {
386205,
},
["洞穴之石"] = {
386215,
},
["[DNT] Answer Correct"] = {
386218,
},
["Tormented [DNT]"] = {
386221,
},
["闪电大槌"] = {
386227,
},
["原始提取：火焰"] = {
386230,
},
["Crossing Fate - Quest Launch [DNT]"] = {
386231,
},
["雷鸣之吼 - 测试"] = {
386235,
},
["2h Combat Ready - Quest Vis (DNT)"] = {
386236,
},
["It's Just A Coin, What Could it Cost? - Quest Launch [DNT]"] = {
386241,
},
["清洁龟壳"] = {
386249,
},
["获救的洞穴之石"] = {
386250,
},
["席卡尔训练"] = {
386257,
},
["腌鱼碎块"] = {
386278,
},
["[DNT] Summon Honey Plum"] = {
386281,
386314,
},
["Kit Auras Removed [DNT]"] = {
386282,
},
["勇士伟力"] = {
386284,
386286,
},
["Slyvern Kit Jump [DNT]"] = {
386288,
},
["麦琳瑟拉的祝福"] = {
386304,
386326,
1256577,
1256579,
1256682,
1256689,
},
["爆炸屏障"] = {
386312,
},
["猫的好奇心"] = {
386318,
395172,
},
["[DNT] Cancel Blessing of Merithra"] = {
386321,
},
["“瞄准”射击"] = {
386325,
},
["勇士壁垒"] = {
386328,
},
["沙之幻象"] = {
386334,
},
["Hit Self With Fruit [DNT]"] = {
386343,
},
["黑龙遗产"] = {
386348,
},
["血潮"] = {
386357,
},
["变形百科全书装饰品"] = {
386362,
393779,
},
["Channel: Read Floating Book (Dragon) Inherits Effects [DNT]"] = {
386369,
},
["奥术幻象"] = {
386372,
},
["第4种狂野的奥能选项"] = {
386373,
},
["怒雷！"] = {
386374,
},
["随心传送门！"] = {
386384,
448127,
1247405,
},
["通往觉醒海岸的传送门"] = {
386385,
393331,
393335,
},
["通往欧恩哈拉平原的传送门"] = {
386386,
},
["通往索德拉苏斯的传送门"] = {
386388,
},
["通往可用区域的传送门"] = {
386390,
},
["沙之死亡幻象"] = {
386391,
},
["Fishing (Mysterious Fisher Pole + Default  Bobber) [DNT]"] = {
386392,
},
["历战老兵"] = {
386394,
386397,
456447,
457965,
457966,
},
["Destroy Item: Energized Arcana Vessel"] = {
386395,
},
["Dragonwhelp Carry Dragonfruit [DNT]"] = {
386406,
},
["Dragonwhelp Wear Hat: Explorer's League [DNT]"] = {
386407,
},
["胡椒香鱼"] = {
386412,
},
["香辣鱼"] = {
386420,
},
["各式海藻"] = {
386421,
},
["一块脂肪"] = {
386422,
},
["纳帕远近闻名的茶"] = {
386423,
},
["滚烫的虎鲸奶"] = {
386424,
},
["凤尾酪鱼"] = {
386425,
},
["小块海兽骨"] = {
386426,
},
["[DNT] Teera Energize"] = {
386428,
},
["[DNT] Maruuk Energize"] = {
386429,
},
["增殖季节"] = {
386430,
},
["[DNT] Centaur Spirits Max Energy Aura"] = {
386431,
},
["格拉尼斯技能选择"] = {
386432,
},
["风歌光环"] = {
386433,
},
["弩炮追踪"] = {
386434,
},
["社区盛宴"] = {
386441,
388961,
},
["岩浆翻滚"] = {
386443,
},
["Ballista Bolt VFX [DNT]"] = {
386450,
},
["龙洞发生器传送"] = {
386453,
},
["携带蜜梅"] = {
386458,
},
["[DNT] Spawn Honey Plum Randomly Nearby"] = {
386472,
},
["始源涌动"] = {
386474,
387622,
396484,
408686,
},
["挖地三尺"] = {
386480,
386483,
},
["刺破的手指！"] = {
386481,
},
["KC: Destroy Totem Placed [DNT]"] = {
386484,
},
["远古界门"] = {
386485,
},
["正在施药"] = {
386489,
},
["奥数大奖"] = {
386494,
},
["用弩炮瞄准"] = {
386496,
},
["大个子基努克"] = {
386505,
},
["Destroy Wagon [DNT]"] = {
386512,
},
["奥能爆击"] = {
386513,
},
["奥术吞噬"] = {
386515,
},
["[DNT] Interrupt Immunity"] = {
386517,
},
["[DNT] Ch 4 - Combat Phase Aura Negate"] = {
386519,
},
["[DNT] EAB Add"] = {
386524,
},
["[DNT] Change Companion Color"] = {
386529,
},
["屠龙者之矛"] = {
386530,
386538,
},
["[DNT] EAB Area Trigger"] = {
386531,
},
["断魂斧"] = {
386542,
386815,
},
["[DNT] Frost Shield"] = {
386550,
},
["[DNT] Summon Teera Vehicle"] = {
386552,
},
["岩石光环"] = {
386554,
},
["风暴升腾"] = {
386558,
},
["骑乘泰瓦恩"] = {
386560,
},
["饱经风霜的探险者的手杖 - 急速"] = {
386570,
},
["加装鱼叉按钮"] = {
386573,
},
["奥能精华选项"] = {
386574,
},
["[DNT] Reaching Enflightenment"] = {
386576,
392965,
},
["移除鱼叉按钮"] = {
386580,
},
["[DNT] Get out of the Pot"] = {
386590,
386591,
386938,
},
["[DNT] Teera Exit Vehicle Spell"] = {
386592,
},
["灰羽护符"] = {
386605,
},
["邪魔之怒"] = {
386601,
386702,
},
["10%生命值"] = {
386604,
1298115,
},
["绝望契约"] = {
386619,
},
["灰烬之羽"] = {
386622,
},
["Cosmetic: Slow Fly (20%) [DNT]"] = {
386626,
},
["Challenge Defender [DNT]"] = {
386629,
},
["召唤净化图腾"] = {
386636,
},
["把图腾放在附近[DND]"] = {
386637,
},
["尸体净化"] = {
386639,
},
["Turning the Wheel - Quest Launch [DNT]"] = {
386641,
},
["Fate's Finale - Quest Launch [DNT]"] = {
386642,
},
["强效放逐术"] = {
386651,
},
["黑暗协约"] = {
386659,
},
["获取载具光环"] = {
386663,
},
["恶魔灵液"] = {
386664,
},
["[DNT]Centaur Spirits Fight Area Visual"] = {
386668,
},
["大气涌动"] = {
386669,
386673,
386706,
},
["保持极性"] = {
386674,
},
["Fishing (Abu'Gar Pole + Boat Bobber) [DNT]"] = {
386676,
},
["正电荷"] = {
386677,
406900,
440370,
},
["负电荷"] = {
386679,
406901,
440390,
440391,
},
["激活磁铁"] = {
386681,
},
["[DNT]Lord Basilton Summon Zone Aura Version"] = {
386683,
},
["[DNT]Lord Basilton Guardian Zone Aura Version"] = {
386684,
},
["契约供体"] = {
386686,
},
["席卡尔的团结"] = {
386687,
},
["饕餮契约"] = {
386689,
},
["[DNT] Trade Duck for Orchestrion"] = {
386695,
},
["原始集结"] = {
396480,
396491,
396498,
396505,
},
["鱼头"] = {
386717,
386764,
},
["“牛肉”加餐"] = {
386725,
},
["[DNT] 10FX Ice Beam -> STATE_OMNI"] = {
386727,
},
["喂食“牛肉”"] = {
386728,
},
["“牛肉”零食"] = {
386729,
},
["Wounded Centaur [DNT]"] = {
386736,
},
["水獭幼崽光环"] = {
386740,
},
["[DNT] Summon Rift - 5a - Arakkoa"] = {
386742,
},
["鱼肉"] = {
386750,
386767,
},
["[DNT] Summon Rift - 1c - Quillboar"] = {
386751,
},
["[DNT] Summon Rift - 5b - Arakkoa + Timeling"] = {
386753,
},
["磁化"] = {
386756,
386773,
},
["鱼身"] = {
386758,
386769,
},
["极寒"] = {
386763,
},
["宠物碎皮蛮兽"] = {
386772,
},
["[DNT] Spawn Kazoo Orchestrion"] = {
386779,
},
["携带脱水的奥獭"] = {
386780,
},
["放下脱水的奥獭幼崽"] = {
386784,
386788,
},
["放下补水后的奥獭幼崽"] = {
386789,
},
["A.C.T.加速填充技术"] = {
386793,
},
["Channel: Carry Explorers League Supplies (Crate,Barrel,Jug,Scrolls) [DNT]"] = {
386797,
},
["群山之力"] = {
437068,
},
["生成隐藏生物-事件001"] = {
386803,
},
["50%生命值"] = {
386804,
},
["超频氮气推进器"] = {
386806,
},
["自由坠落"] = {
386819,
},
["陪伴佐理格"] = {
386822,
},
["充能护体"] = {
386827,
386828,
},
["Event [DNT]"] = {
386829,
386830,
},
["[DNT]Assisting"] = {
386832,
},
["Channel: Hammer Molten Ore in Tongs (DWARF MALE) [DNT]"] = {
386834,
},
["冲撞挑战"] = {
386846,
},
["Net Placed Controller [DNT]"] = {
386847,
},
["[DNT] Talking Head Conversation 1"] = {
386851,
},
["[DNT] Talking Head Conversation 2"] = {
386852,
},
["[DNT] Talking Head Conversation 3"] = {
386853,
},
["[DNT] Talking Head Conversation 4"] = {
386854,
},
["[DNT] Talking Head Conversation 5"] = {
386856,
},
["[DNT] Talking Head Conversation 6"] = {
386857,
},
["生成隐藏生物 - 事件002"] = {
386862,
},
["Work on Molten Ore (Dwarf Male) [DNT]"] = {
386863,
386926,
386935,
386939,
419565,
1217587,
},
["残酷伙伴"] = {
386870,
},
["[DNT] Necromancy Cosmetic Aura"] = {
386871,
386882,
},
["被动能量获取"] = {
386873,
387593,
},
["吸法鱼"] = {
386892,
},
["冰背杜父鱼"] = {
386893,
},
["乏味鱼"] = {
386894,
},
["棍鱼"] = {
386895,
},
["拉卡穆克鲇鱼"] = {
386896,
},
["解锁额外的渔网"] = {
386897,
},
["Net 04 Timer Aura [DNT]"] = {
386904,
},
["是，大厨！"] = {
386907,
386908,
},
["踢岩石"] = {
386909,
},
["忿怒闪电"] = {
386918,
386919,
},
["痛楚腐蚀"] = {
386922,
},
["Channel: Work on Molten Ore (Dwarf Male) [DNT]"] = {
386924,
},
["[DNT] Play Kazoo Song"] = {
386925,
},
["搅拌汤"] = {
386933,
386934,
},
["疏通"] = {
386936,
},
["淬火神酿"] = {
386937,
},
["酒散尘消"] = {
386941,
394514,
},
["[DNT] Bakar Pet"] = {
386944,
},
["取消穿刺"] = {
386952,
},
["鸭子飞跃"] = {
386955,
387030,
},
["神圣十字军"] = {
386967,
403665,
},
["取消命令泰瓦恩"] = {
386970,
},
["[DNT] Impact"] = {
386983,
1321838,
},
["Cosmetic - Holding a Tiny Stick"] = {
386987,
},
["蒸汽压力！"] = {
386989,
387451,
},
["水压！"] = {
386990,
387507,
},
["Cancel Aura - upon quest abandon [DNT]"] = {
386996,
},
["鬼母契约"] = {
387541,
},
["Cosmetic - Throw Stick [DNT]"] = {
387007,
},
["侦测玩家波动"] = {
387010,
414911,
417451,
430364,
461768,
1216234,
},
["[DNT] Area Trigger - Flavor Conversation Template"] = {
387015,
},
["幽冥收割"] = {
387016,
387018,
1270426,
},
["拉半人马"] = {
387020,
},
["拉半人马射线"] = {
387031,
},
["[DNT] Awakened"] = {
387033,
},
["[DNT] Area Trigger - Flavor Conversation - Gelikyr Post - Flight Master"] = {
387034,
},
["诺库德之怒"] = {
387039,
389947,
},
["烁焰闪闪"] = {
387044,
},
["携带幼驹"] = {
387053,
},
["螃蟹大餐"] = {
387054,
},
["Mob Channel[DNT]"] = {
387055,
},
["掉落幼驹"] = {
387057,
},
["一袋狂怒之风"] = {
387094,
387117,
},
["支持型领导"] = {
387069,
},
["严厉型领导"] = {
387074,
},
["带队前行"] = {
387076,
},
["高阶术士的规划"] = {
387084,
},
["高温"] = {
387095,
387096,
},
["践踏苦壳寄居蟹"] = {
387104,
},
["苦壳寄居蟹光环"] = {
387105,
},
["[DNT] Supplies Destroyed"] = {
387107,
1272250,
},
["飞行员召唤"] = {
387114,
},
["喷气机召唤"] = {
387115,
},
["碎块召唤"] = {
387116,
},
["开始对话，1A和1B已完成"] = {
387119,
408249,
},
["开始对话，1A和1B已接受"] = {
387120,
},
["咒法屏障"] = {
387122,
},
["[DNT] Instakill Rider"] = {
387126,
},
["[DNT] Teera Weapon Visual"] = {
387128,
},
["[DNT] Maruuk Weapon Visual"] = {
387129,
},
["召唤枪兵"] = {
387131,
387132,
387133,
},
["正在移动重型木梁"] = {
387137,
},
["取消移动重型残骸"] = {
387138,
},
["移动木梁"] = {
387139,
},
["释放的时间"] = {
387142,
},
["图腾过载"] = {
387145,
387147,
},
["焚烧成灰"] = {
387153,
446663,
},
["愤怒魔火"] = {
387166,
},
["盟约恩泽"] = {
387617,
},
["天魔余烬"] = {
387173,
},
["Steamy [DNT]"] = {
387175,
},
["掉落疲惫的龙蛙"] = {
387182,
},
["滚动龙蛙"] = {
387183,
},
["[DNT] Bone Piles Visual"] = {
387190,
},
["风之雕刻"] = {
387193,
387194,
},
["处决者的愤怒"] = {
1265570,
1265575,
},
["[DNT] Brazier Visual"] = {
387197,
},
["浩荡恩泽"] = {
387198,
},
["斯图恩兰的风暴"] = {
387199,
},
["野蛮火光"] = {
387201,
},
["激烈觉醒"] = {
387202,
},
["[DNT] Self Heal 100%"] = {
387203,
1224515,
},
["月光召唤"] = {
387204,
},
["尖喙撕裂"] = {
387205,
},
["拭抹中"] = {
387206,
387562,
389052,
},
["[DNT] Necro Ash Visual"] = {
387213,
},
["[DNT] Area Trigger - Flavor Conversation - Gelikyr Post - Inn - Expedition Trio"] = {
387214,
},
["[DNT] Hidden Damage Reduction"] = {
387215,
},
["激荡之水"] = {
468661,
},
["青铜龙加速"] = {
387222,
},
["原始坚韧"] = {
387225,
},
["生命的循环"] = {
387228,
},
["流云身法"] = {
387230,
},
["梦境之箭"] = {
419520,
419521,
425290,
425291,
},
["传授飞行点"] = {
387233,
},
["Apply Visual Until Canceled"] = {
387242,
},
["姆格噶格"] = {
387243,
},
["心神不宁"] = {
387248,
456865,
457018,
},
["闪身步"] = {
387254,
387256,
},
["破冰中……"] = {
387258,
},
["唤起斗志"] = {
387262,
},
["天生武器"] = {
387267,
},
["考达拉遗风"] = {
387270,
},
["Tauren Female - Holding Duck [DNT]"] = {
387272,
},
["Throw Infused Egg [DNT]"] = {
387274,
},
["混乱具象"] = {
387275,
},
["熔火猛击"] = {
390151,
412928,
412963,
412995,
},
["使用卷轴按钮"] = {
387292,
},
["投掷元素核心"] = {
387309,
},
["专注领域"] = {
387336,
},
["遭受重击"] = {
387341,
387344,
},
["地壳尖刺"] = {
387343,
},
["Turn-In Ping Summons [DNT]"] = {
387358,
},
["做汤用的肉"] = {
387361,
387367,
387370,
},
["注能液滴"] = {
388619,
},
["[DNT] Meat Explosion"] = {
387364,
387365,
404312,
},
["[DNT] Gravelord Safety Area Visual"] = {
387372,
},
["[DNT] Maruuk RP Visual"] = {
387374,
},
["宁铁鱼叉头"] = {
387375,
},
["[DNT] Teera RP Visual"] = {
387376,
},
["搭起集市帐篷"] = {
387382,
},
["[DNT] Gracus' Children"] = {
387389,
},
["Autolevel up to 68 (DNT)"] = {
387404,
},
["饥饿的雏龙撤销施放坐骑"] = {
387405,
},
["大地崩裂"] = {
387410,
395057,
},
["[DNT] Sewing Hat"] = {
387415,
},
["Buff Clearer [DNT]"] = {
387421,
},
["唤醒幽魂"] = {
387428,
387438,
},
["亵渎咆哮"] = {
387429,
},
["流水"] = {
387442,
},
["[DNT] Ping Soldiers to Final Locations"] = {
387443,
},
["[DND]气球控制"] = {
387444,
},
["[DNT]Falling Water - Targeting"] = {
387446,
},
["重唤历史"] = {
387448,
387449,
387453,
387498,
},
["[DNT] Summon Falling Water"] = {
387450,
387470,
},
["大尖牙"] = {
387473,
},
["Teleport to Safe Loc (DNT)"] = {
387489,
387499,
387505,
},
["安托兰军械"] = {
1250921,
1251000,
},
["拉扯肠子"] = {
387500,
416159,
},
["拉扯肠子射线"] = {
387503,
416160,
},
["喧嚣浩劫"] = {
387509,
},
["做汤用的鱼"] = {
387511,
387514,
387515,
387516,
387517,
387518,
},
["肉雨"] = {
387513,
},
["[DNT] Otter on Head"] = {
387519,
},
["滑步"] = {
387520,
},
["回到书中"] = {
387523,
392557,
},
["Spell [DNT]"] = {
387527,
388493,
399723,
399724,
399725,
399726,
401511,
463930,
1223232,
1223245,
1225379,
1225663,
1226510,
1226513,
1226514,
1226522,
1226523,
1226524,
1226526,
1226540,
1226629,
1226631,
},
["反射毛皮"] = {
387528,
387529,
},
["Bathoras makes potion [DNT]"] = {
387531,
},
["Bathoras holding potion [DNT]"] = {
387532,
},
["Kolgar holding gem [DNT]"] = {
387533,
391418,
},
["[DNT]Summon Meat"] = {
387536,
416188,
420228,
},
["领地"] = {
387554,
},
["Waterbolt: Target Selector [DNT]"] = {
387555,
},
["卡拉希刻刀"] = {
387572,
},
["骑乘地精旋翼机"] = {
387575,
387577,
},
["给予获得的第1周进度"] = {
387586,
},
["Dummy ping - pings shrine invis bunny to start precast vfx [DNT]"] = {
387591,
},
["加固的铁木鱼叉柄"] = {
387594,
},
["通灵喷发"] = {
387612,
474085,
474152,
1216242,
},
["激发敬畏"] = {
387631,
},
["封印裁决"] = {
387640,
387643,
},
["[DNT] Tuskarr Rescue Event - 001"] = {
387649,
},
["[DNT] Tuskarr Rescue Event - 002"] = {
387650,
},
["[DNT] Tuskarr Rescue Event - 003"] = {
387651,
},
["狂热魔法过载"] = {
387653,
},
["碎地之跃"] = {
387659,
387675,
387681,
387720,
387737,
393807,
},
["[DNT] Tuskarr Rescue Event - 004"] = {
387663,
},
["永久假死（大滩血水，无动画）"] = {
387665,
},
["Kitten Time Bubble [DNT]"] = {
387666,
},
["[DNT] Cancel Caravan 1"] = {
387676,
393080,
},
["巨龙捕猎"] = {
387678,
388339,
},
["研究“易投”机油手榴弹笔记"] = {
387679,
},
["Misdirection [DNT]"] = {
387682,
},
["[DNT] Blubberwall's Fury"] = {
387687,
},
["[DNT] Blubberwall's Charge"] = {
387688,
},
["研究“易投”原始解构炸药笔记"] = {
387689,
},
["研究“易投”重力置换器笔记"] = {
387692,
},
["电磁箭矢2000"] = {
388054,
},
["Kneel [DNT]"] = {
387700,
},
["Say To Player [DNT]"] = {
387701,
387702,
390476,
},
["Centaur Use Sitting [DNT]"] = {
387704,
},
["[DNT] Cancel Caravan 2"] = {
387705,
393081,
},
["[DNT] Cancel Caravan 3"] = {
387706,
393082,
},
["用巨龙杯子喝水"] = {
387707,
},
["提尔之怒"] = {
387714,
387858,
},
["[DNT] Treemouth defeated"] = {
387709,
},
["携带刻刀"] = {
387710,
},
["[DNT] Gutshot defeated"] = {
387712,
},
["[DNT] Three bosses defeated"] = {
387713,
},
["这会很疼的"] = {
387718,
},
["Ping Duckling Summons Universal (This One Works) [DNT]"] = {
387733,
},
["撤销施法骑乘座位1 - 解救半人马1"] = {
387735,
},
["Eagle VFX [DNT]"] = {
387741,
},
["Lava Emerge [DNT]"] = {
387747,
},
["[DNT] Cause a Hearth Cast"] = {
387751,
},
["消灭进度：历史事件"] = {
387753,
},
["鲸脂之墙狂怒"] = {
387754,
387756,
},
["[DNT] Player Catch Fire - Area Trigger"] = {
387757,
},
["Combat Phase 1 Aura"] = {
387771,
},
["[DNT] I Am Beam"] = {
387772,
},
["启动神器定位仪"] = {
387773,
},
["[DND] Jump Credit"] = {
387774,
},
["[DNT] Talk to Freshscale: Random Response"] = {
387776,
},
["统御圣光"] = {
387781,
},
["Whirlpool Visual Spell [DNT]"] = {
387785,
},
["再生魔法"] = {
387787,
},
["游离书页"] = {
387789,
387799,
},
["掌控时间"] = {
387807,
},
["Timing Aura [DNT]"] = {
387816,
387817,
387818,
387819,
387820,
},
["崩解挥斩"] = {
387826,
},
["飞鱼骨符"] = {
387827,
},
["伊斯卡拉渔网"] = {
387828,
},
["马鲁克能量控制器"] = {
387830,
},
["伊斯卡拉鱼叉"] = {
387831,
},
["伊斯卡拉冰斧"] = {
387832,
},
["抛光的玄武岩手镯"] = {
387833,
},
["Barrier Cosmetic"] = {
387834,
},
["Barrier Cosmetic Small"] = {
387835,
},
["铁木鱼叉柄"] = {
387836,
},
["[DNT] Cancel Centaur Spirits Max Energy Aura"] = {
387837,
},
["Targeting Test [DNT]"] = {
387840,
},
["[DNT] Azmerloth Teleport - Out of Bounds"] = {
387841,
},
["凝结风暴"] = {
387849,
387857,
},
["Channel: Commune with Elements [DNT]"] = {
387853,
},
["命运屏障"] = {
387854,
387855,
},
["拉拽幼崽"] = {
387860,
},
["Cosmetic - Beaver Kit Holding a Log [DNT]"] = {
387872,
},
["魔能机甲击退"] = {
387883,
},
["召唤治疗者赛尔贝克"] = {
387884,
},
["[DNT] Dismount Gerithus"] = {
387887,
},
["魔能机甲踢击"] = {
387888,
},
["狩猎首领的战术"] = {
387889,
387890,
},
["格拉库斯之子"] = {
387892,
},
["灾难"] = {
1234556,
1234561,
1235770,
1235771,
1236163,
1236164,
1255662,
1255663,
1258021,
},
["结界"] = {
387899,
1238899,
},
["Ingot Leaves - Condition Check [DNT]"] = {
387901,
},
["Consume Primal Deconstruction Charge Q2 On Fail (DNT)"] = {
387908,
},
["星界旋风"] = {
387910,
1270331,
1270340,
},
["[DNT]Warding Console Activation"] = {
387925,
},
["[DNT] Nokhud Force Reaction"] = {
387926,
},
["游荡启示"] = {
387927,
},
["Artifact Fragments (DNT)"] = {
387929,
},
["命运微粒"] = {
387936,
},
["[DNT] Check for Quest"] = {
387938,
},
["覆盖法术"] = {
387939,
},
["延迟施法覆盖法术"] = {
387940,
},
["扔熊"] = {
387944,
},
["[PH]凌风始祖幼龙"] = {
387948,
},
["天界之盾"] = {
387955,
},
["扔熊飞弹"] = {
387963,
},
["[DNT] Tuskarr Support"] = {
387964,
},
["Waterwhirl [DNT]"] = {
387967,
},
["[DND] Area Trigger Med Display"] = {
387968,
},
["[DND] Area Trigger High Display"] = {
387969,
},
["天神自律"] = {
387970,
},
["载具激活梯子"] = {
387978,
},
["携带幼兽"] = {
387980,
},
["Jump to Center [DNT]"] = {
387981,
},
["永恒圣光"] = {
394709,
},
["屠戮打击"] = {
388004,
393931,
},
["取消泰瓦恩骑乘"] = {
388021,
},
["谆谆古训"] = {
388023,
},
["孤独幸存者"] = {
388039,
},
["自然韧性"] = {
388042,
1278789,
1278800,
},
["警戒猫头鹰"] = {
388045,
},
["[DNT] Waiting for High Five"] = {
388050,
},
["Time Punch: Force Normal [DNT]"] = {
388051,
395734,
},
["青纹布法衣"] = {
388061,
388064,
},
["警戒感知"] = {
388056,
393774,
},
["警戒防护"] = {
388057,
393777,
},
["鸣火鸭快跑！"] = {
388062,
},
["魔馆符文"] = {
388063,
388065,
},
["[DNT] Hold Cauldron"] = {
388066,
},
["[DNT] Hold Meat"] = {
388071,
388073,
},
["Ring Out Bubble"] = {
388078,
388087,
388120,
},
["Jump to Platform [DNT]"] = {
388082,
},
["[DNT] Centaur Spirits RP Visual"] = {
388093,
},
["[DNT] Out of Bounds - Safe"] = {
388102,
},
["[DNT] Gravelord Area Trigger"] = {
388105,
},
["碎魂创痕"] = {
388106,
},
["邪火之心"] = {
388109,
},
["败阵之痛"] = {
388110,
391369,
},
["[DNT] Charge to Random Nearby Loc"] = {
388117,
},
["知己知彼"] = {
388118,
},
["飞行哨兵之视"] = {
388119,
388142,
},
["[DNT] OnAccept Line - 1 - Ping Hopper"] = {
388143,
},
["Heard: Story 1 [DNT]"] = {
388144,
},
["Heard: Story 2 [DNT]"] = {
388145,
},
["Heard: Story 3 [DNT]"] = {
388146,
},
["Heard: Story 4 [DNT]"] = {
388147,
},
["Heard: Story 5 [DNT]"] = {
388148,
},
["Heard: Story 6 [DNT]"] = {
388149,
},
["光滑岩石"] = {
388153,
389426,
396087,
},
["Slippery Rock: Target Selector [DNT]"] = {
388154,
},
["Unlock Next Story [DNT]"] = {
388155,
},
["Slippery Rock: Lose Grip [DNT]"] = {
388156,
},
["[DNT] Speak Line - 2 - Ping Pilot"] = {
388160,
},
["塔尔金的下一个故事"] = {
388161,
},
["召唤大家伙 - 斯沃格兰卡"] = {
388162,
},
["[DNT] Hold SOUP"] = {
388164,
},
["马鲁克半人马圣物"] = {
388165,
388169,
},
["龙鳞探险队神器"] = {
388166,
388170,
},
["伊斯卡拉海象人神器"] = {
388167,
388171,
},
["瓦德拉肯联军圣物"] = {
388168,
388172,
},
["Dragonriding Unlocks"] = {
388174,
},
["[DNT] OnSummon Line - Ping Pilot"] = {
388176,
413831,
413833,
},
["[DNT] Test Floating Accuracy"] = {
388178,
},
["宝库爆破"] = {
388180,
},
["拉动晶刺猪"] = {
388181,
},
["碎片护盾"] = {
388185,
},
["[DNT] Summon Pet Musken - Stablemaster"] = {
388186,
},
["Learn Dragonriding Talents"] = {
388187,
},
["踢山地甲虫"] = {
388188,
},
["[DNT] Kid Eat SOUP"] = {
388190,
},
["碧火踏"] = {
1268808,
},
["Stay Awhile Available [DNT]"] = {
388209,
},
["[DNT] Decay Missile Visual"] = {
388210,
},
["天神之赐"] = {
388212,
},
["过载元素采矿点"] = {
388213,
},
["潜伏灌木"] = {
401524,
},
["携带斧子"] = {
388217,
},
["静心凝雾"] = {
388218,
388219,
},
["甲虫追踪光环"] = {
388221,
},
["Summon Emberthal [DNT]"] = {
388226,
388227,
403554,
407450,
},
["维克萨姆斯充能"] = {
388230,
},
["损耗"] = {
388231,
},
["Tablet 1 Ghosts Killed Ping Summons [DNT]"] = {
388232,
},
["旋翼机爆炸"] = {
388233,
},
["假人副本01"] = {
388234,
},
["假人副本02"] = {
388236,
},
["快乐健康"] = {
388237,
},
["龙头鳗"] = {
388240,
},
["烟熏海蛇"] = {
388241,
},
["消化不良……"] = {
388244,
},
["生成塔拉赛搬运工"] = {
388246,
},
["手中的碎片"] = {
388247,
},
["宁铁锯齿鱼叉头"] = {
388249,
},
["海蔓鱼叉绳"] = {
388250,
},
["镶边海蔓鱼叉绳"] = {
388251,
},
["龙银网坠"] = {
388252,
},
["密实的龙银网坠"] = {
388253,
},
["伊姆布网结"] = {
388254,
},
["双重伊姆布网结"] = {
388255,
},
["[DNT] Whelp Sauna"] = {
388256,
},
["渔夫之愚"] = {
395743,
395746,
395749,
395757,
395762,
395795,
395800,
395897,
395927,
},
["伊斯卡拉便携雪橇"] = {
388263,
},
["巨龙群岛魔法宝箱"] = {
388264,
},
["埋藏的宝藏以及用于寻找的线索"] = {
388265,
},
["Send Event - Bellocq"] = {
388266,
},
["魔法束缚的信息"] = {
388270,
},
["奈法利安的壁垒"] = {
388271,
},
["丢失的探险队斥候的背包"] = {
388272,
},
["提取：觉醒之火"] = {
388274,
},
["编目探险"] = {
388276,
},
["勇猛探险者"] = {
388278,
},
["提取：觉醒之霜"] = {
388280,
},
["提取：觉醒之土"] = {
388281,
},
["提取：觉醒之气"] = {
388282,
},
["召唤因苟特"] = {
388286,
388287,
},
["Test - Burning Chain"] = {
388289,
},
["[DND] Attempted to Reclaim Supplies"] = {
388298,
},
["泰坦圣物"] = {
388303,
},
["大家伙管理者（被叉住！）（平静）"] = {
388307,
},
["Tablet 3 Ghost Killed Ping Summons [DNT]"] = {
388311,
},
["Tablet 3 Ping Summons [DNT]"] = {
388312,
},
["Kalec Glowy [DNT]"] = {
388313,
},
["泰瓦恩正在行动"] = {
388315,
},
["卡雷苟斯的协助"] = {
388320,
},
["召唤卡雷苟斯的镜像"] = {
388322,
},
["随身携带球[DND]"] = {
388325,
},
["泰瓦恩已停止"] = {
388326,
397183,
397201,
},
["弃置球[DND]"] = {
388327,
},
["驭龙者之育"] = {
388330,
388338,
},
["芳香的植物气味"] = {
388331,
},
["Overload - Hardened (DNT)"] = {
388394,
388554,
},
["Cosmetic Taxi Path Stalker"] = {
388344,
},
["召唤大家伙 - 西里尔"] = {
388351,
389394,
},
["召唤大家伙 - 莫斯苟"] = {
388352,
389396,
},
["[DND]临时元素容器交给AT"] = {
388372,
388419,
},
["驭龙者的怜悯"] = {
388380,
},
["被重型木梁压住"] = {
388395,
},
["[DNT] Dead Marker"] = {
388397,
388422,
388423,
},
["[DNT] Remove Pinned by Heavy Beam"] = {
388404,
388405,
388406,
},
["跳入锅中"] = {
388417,
},
["荒弃"] = {
388486,
388507,
388515,
388522,
388526,
388527,
},
["伊斯卡拉汤"] = {
388434,
388441,
388442,
388443,
388444,
388445,
},
["喷火火炬"] = {
433433,
433707,
473036,
},
["Reapply Carrying Kit Aura and Stealth [DNT]"] = {
388466,
},
["Charred (DNT)"] = {
388470,
},
["火花消除 - 仅视觉"] = {
388476,
},
["Shaman 1 Kill Credit (DNT)"] = {
388482,
},
["Shaman 2 Kill Credit (DNT)"] = {
388483,
},
["Shaman 3 Kill Credit (DNT)"] = {
388484,
},
["橡子收割者"] = {
388487,
},
["惊恐的龙鳞研究员"] = {
388489,
},
["营救龙鳞研究员"] = {
388490,
},
["一起骑乘"] = {
388501,
388588,
388598,
388599,
388600,
388602,
390106,
390107,
390108,
390109,
390110,
417771,
422785,
422797,
423827,
423828,
423829,
427487,
427490,
427495,
427496,
428018,
428020,
428079,
428080,
440734,
440744,
440751,
440752,
440773,
440774,
456820,
456869,
474226,
474227,
},
["疗愈扩散"] = {
388508,
},
["丰饶茶"] = {
388517,
},
["凝神茶"] = {
393460,
},
["破坏陷阱"] = {
388521,
},
["Dragons! [DNT]"] = {
388530,
396892,
},
["发送事件，3A和3B已接受"] = {
388531,
},
["Kolgar holding drink [DNT]"] = {
388533,
},
["Player holding drink [DNT]"] = {
388534,
},
["龙蛙之歌"] = {
388538,
},
["裂树击"] = {
388544,
},
["为拉宾斯包扎"] = {
388553,
},
["朴素射击"] = {
388556,
},
["无常能量魔典"] = {
433915,
433954,
433956,
433957,
433958,
434233,
},
["[DNT] Player Vehicle Summon"] = {
388561,
},
["凝雾化禅"] = {
388564,
388566,
},
["幼驹的训练弓"] = {
388565,
},
["分枝"] = {
388567,
388622,
388623,
388624,
388625,
388626,
388630,
},
["Overload - Molten (DNT)"] = {
388570,
},
["挣脱束缚（网）"] = {
388574,
},
["[DNT] Push Quest - Siege on Dragonbane Keep"] = {
388576,
},
["Arcane Subterfuge [DNT]"] = {
388579,
},
["爪钳"] = {
388585,
},
["Arcane Escape [DNT]"] = {
388586,
},
["Gnoll Back Banner [DNT]"] = {
388589,
},
["平静愈合"] = {
388593,
},
["束缚之冰"] = {
388595,
388757,
388769,
389953,
389954,
389960,
},
["[PH]技能点数提升"] = {
388597,
},
["空幽回响"] = {
388604,
},
["迷你投影激活（装饰）"] = {
388612,
},
["标记敌人"] = {
388613,
388614,
},
["Unujaak water bubble [DNT]"] = {
388617,
},
["指定载具"] = {
388627,
},
["乘客覆盖"] = {
388632,
},
["爆裂电流"] = {
388646,
388647,
388692,
389582,
},
["反刍的龙蛙财宝囊"] = {
388639,
},
["鉴别伊斯卡拉渔网[DND]"] = {
388641,
},
["延迟施放鉴别伊斯卡拉渔网[DND]"] = {
388642,
},
["恶毒刺击"] = {
388644,
},
["不稳定的树液"] = {
388654,
},
["Cosmetic - SitChairMed (Lower Body Anim Kit) - Breakable [DNT]"] = {
388655,
},
["穿戴用于锻造的装备"] = {
388658,
},
["Channel: Sharpen Sword (T3) [DNT]"] = {
388666,
},
["凝重雷云"] = {
388671,
},
["驭空者的突袭"] = {
388672,
},
["雪怒之勇"] = {
388674,
},
["鱼人"] = {
388675,
388678,
1291227,
1291228,
1291229,
1291230,
1292324,
},
["First bee warning [DNT]"] = {
388677,
},
["飘忽迷雾"] = {
388681,
},
["准备开火"] = {
388687,
},
["巨型雷鱼号角"] = {
388689,
396965,
396968,
},
["驾"] = {
388690,
},
["Hidden Key [DNT]"] = {
388693,
388995,
388999,
},
["鱼人奔腾"] = {
388695,
388719,
},
["Dragon Chair Object Activation [DNT]"] = {
388697,
},
["狂暴凿孔"] = {
388698,
388708,
388714,
},
["Ping Duckling Summons (This One Works) [DNT]"] = {
388700,
390141,
390143,
390146,
},
["奥术迁移"] = {
388704,
},
["[DNT] Remove Quest Item"] = {
388705,
389528,
},
["携带成捆的皮"] = {
388709,
},
["魅惑箭"] = {
388715,
},
["Water Vortex [DNT]"] = {
388718,
},
["[PH]感知提升"] = {
388723,
},
["Fish jump to net [DNT]"] = {
388725,
},
["[PH]精细提升"] = {
388726,
},
["尾迹燃烧者"] = {
388729,
388733,
},
["鳄鱼人“零食”"] = {
388730,
},
["[DNT] Cosmetic Phase Aura - Drakonid"] = {
388732,
},
["[DNT] Brazier Necro Flame"] = {
388734,
},
["[DNT] Cosmetic Phase Aura - Djaradin"] = {
388736,
},
["[DNT] Brazier Soul Flame"] = {
388738,
},
["远古谐律"] = {
388740,
389391,
},
["[DNT] I Am Pelt Bundle"] = {
388742,
},
["惰性奥能"] = {
388746,
388753,
388864,
},
["Kill Credit: Destroy Half Arch 1 [DNT]"] = {
388748,
},
["Kill Credit: Destroy Bone Pile [DNT]"] = {
388749,
},
["Kill Credit: Destroy Dragon Rubble [DNT]"] = {
388751,
},
["Kill Credit: Destroy Dragon Table 1 [DNT]"] = {
388752,
},
["[DNT] Escape Rope"] = {
388756,
},
["[DNT] Post Tyrhold Aura"] = {
388761,
},
["堕落之握"] = {
388764,
},
["Kill Credit: Destroy Half Arch 1a [DNT]"] = {
388765,
},
["骑乘欧胡纳"] = {
388766,
},
["Kill Credit: Destroy Dragon Table 2a [DNT]"] = {
388768,
},
["Kill Credit: Destroy Dragon Brazier [DNT]"] = {
388771,
},
["无蟹"] = {
388774,
},
["[DNT] Granyth Energy"] = {
388776,
},
["[DNT] Granyth Energize (Fills in 27s)"] = {
388778,
},
["仙鹤之道"] = {
388779,
},
["鱼人形态"] = {
388780,
413808,
},
["Disarm Aura [DNT]"] = {
388783,
},
["Weapon Visual Kolgar [DNT]"] = {
388784,
},
["Weapon Visual Duroz [DNT]"] = {
388785,
},
["放弃任务：攀爬（泥土）(JDA)"] = {
388787,
},
["休眠的鞭笞者"] = {
388789,
},
["纳纳斯博士的紧急消息"] = {
388790,
},
["Maintain Aura: Doc Nanners [DNT]"] = {
388791,
},
["Despawn Instantly [DNT]"] = {
388792,
391010,
391355,
391364,
410665,
425520,
1279793,
},
["消灭进度：受治疗的雏龙互动"] = {
388793,
},
["Run Away [DNT]"] = {
388794,
391007,
391354,
391362,
410547,
425514,
1279782,
},
["载满成捆的皮"] = {
388795,
},
["瓶中的巨龙配方"] = {
388800,
},
["瓶中的陈年配方"] = {
388802,
},
["喜出望外"] = {
388805,
},
["风暴之壁"] = {
388807,
388808,
},
["神鹤恩典"] = {
388811,
},
["迅疾豪胆"] = {
388813,
},
["铁壁酒"] = {
388814,
},
["奥术膨胀"] = {
388818,
},
["奥术凝结"] = {
388819,
},
["力量真空"] = {
388821,
},
["Cosmetic - Baby Turtle Sitting on a Log [DNT]"] = {
388823,
},
["Channel: Watering Plants [DNT]"] = {
388824,
425256,
},
["技能召唤：奥术爆发"] = {
388826,
},
["启迪潜能"] = {
388828,
},
["爆炸性元素"] = {
388829,
},
["欧索利亚说话"] = {
388831,
},
["炽烈火焰"] = {
388832,
},
["技能召唤：晶体咆哮"] = {
388834,
388836,
388837,
},
["哀伤嚎叫"] = {
388835,
},
["[DNT] Summon Flame Sentry"] = {
388838,
},
["技能召唤：毁灭溢出"] = {
388839,
},
["技能召唤：玩家死亡"] = {
388840,
388842,
},
["缚咒武器"] = {
388841,
},
["白鹤亮翅"] = {
388846,
},
["云雾飞散"] = {
388847,
},
["鹤舞龙卷"] = {
388848,
},
["东升之星"] = {
388849,
},
["奥术抑制"] = {
388851,
},
["闪电破"] = {
388854,
},
["猛虎之触"] = {
388856,
},
["灌注者跳跃冲锋"] = {
388859,
},
["RP Skip [DNT]"] = {
388861,
390125,
397821,
419704,
422749,
437087,
1287709,
},
["迁格勒尔锁链"] = {
388869,
},
["[DNT] Decay Gnoll Creature Death"] = {
388871,
},
["强化清创生血"] = {
388874,
},
["破壳者"] = {
388875,
426741,
},
["Kill Credit: Coneflower [DNT]"] = {
388890,
},
["Kill Credit: Shallowlily [DNT]"] = {
388891,
},
["奥术静滞取消"] = {
388893,
},
["刷毛"] = {
388896,
1249545,
1249546,
1254957,
},
["诺库顿试炼场VO冷却光环"] = {
388904,
},
["命运冲动"] = {
388905,
},
["断体猛击"] = {
388911,
388912,
456265,
},
["Push Potion [DNT]"] = {
388915,
},
["冷凝笼罩"] = {
390306,
},
["奥术抑制取消"] = {
388919,
},
["Duroz Axe Stalker Appearance [DNT]"] = {
388921,
},
["瓦德拉肯联军"] = {
388922,
},
["失窃的图腾"] = {
388926,
},
["反向跳跃"] = {
388928,
388936,
},
["[DNT] Summon Riding Bakar"] = {
388932,
388938,
388989,
388990,
388992,
388994,
391838,
391839,
391841,
},
["Damage Taken Reduced by 90% [DNT]"] = {
388937,
},
["营地修整第一次"] = {
388943,
},
["围攻灭龙要塞"] = {
388945,
},
["驭龙术世界任务"] = {
388947,
},
["Push Vessel [DNT]"] = {
388950,
},
["奖励补给 I"] = {
388955,
},
["任务线：瓦德拉肯任务线1"] = {
388956,
},
["海象人勇士传说"] = {
388964,
},
["任务线：瓦德拉肯任务线2"] = {
388967,
},
["鱼窝"] = {
388968,
},
["诺库顿试炼场反应触发器 - 低生命值"] = {
388969,
},
["诺库顿试炼场反应触发器"] = {
388970,
},
["奖励补给 II"] = {
388972,
},
["呼唤家人"] = {
388974,
420776,
424701,
424787,
},
["龙之友"] = {
388978,
},
["泰坦点化传送"] = {
388983,
390398,
},
["钓鱼箱"] = {
388985,
},
["Hit By \"Treat\" [DNT]"] = {
388986,
},
["Weapon Visual Duroz- Hand [DNT]"] = {
388987,
},
["风暴阻击"] = {
388991,
389015,
},
["Alia Scene (DNT)"] = {
388993,
389004,
},
["[DNT] Throw Ingots"] = {
389000,
},
["[DNT] Throw Ingot"] = {
389003,
},
["伊里度斯的能量核心"] = {
389005,
398052,
},
["取消法术"] = {
389006,
},
["Credit: Attune the Power Core"] = {
389008,
},
["[DNT] Ping Angry Swog"] = {
389009,
},
["Kill Credit: Shallowlily Spawn [DNT]"] = {
389010,
},
["奥丁之怒修正值"] = {
389014,
},
["波长失调"] = {
389016,
},
["回到马鲁凯"] = {
389017,
},
["Day Blocker Aura [DNT]"] = {
389018,
},
["子弹风暴"] = {
389019,
389020,
468880,
471419,
471574,
},
["伊斯卡拉的"] = {
389021,
},
["巨龙群岛勇士的传说"] = {
389024,
},
["Dual Weapon Visual Kolgar [DNT]"] = {
389025,
},
["召唤晶簇块"] = {
389042,
389043,
},
["泰坦点化的传送门"] = {
389057,
389127,
390400,
},
["[DNT] Summon Scale"] = {
389060,
},
["帮助乐队"] = {
389061,
},
["Kolgar Axe Stalker Appearance [DNT]"] = {
389062,
},
["核心达到20% - 开始对话"] = {
389063,
},
["核心达到60% - 开始对话"] = {
389064,
},
["核心达到100% - 开始对话"] = {
389065,
},
["加装拉动按钮"] = {
389066,
},
["拉！"] = {
389067,
389069,
},
["Kolgar Drink Beer [DNT]"] = {
389070,
},
["Trigger Summons and Cancel Hunting Party"] = {
389071,
},
["我的集合"] = {
389087,
389091,
389115,
},
["火焰全息记录"] = {
389073,
},
["Chose Ale [DNT]"] = {
389076,
},
["Chose Wine [DNT]"] = {
389077,
},
["Chose Tea [DNT]"] = {
389078,
},
["Chose Fruity [DNT]"] = {
389079,
},
["硬币爆炸"] = {
389083,
389111,
},
["最后一杯"] = {
389084,
389085,
},
["獒犬撕咬"] = {
389086,
},
["巨龙驭手套装"] = {
389088,
},
["寒冰全息记录"] = {
389089,
},
["难闻的气味"] = {
389107,
},
["帮助乐队猛拔"] = {
389093,
},
["狂风全息记录"] = {
389094,
},
["大地全息记录"] = {
389095,
},
["Kite Fall [DNT]"] = {
389100,
},
["加装能量核心按钮"] = {
389105,
},
["Kite Rope - Tuskarr [DNT]"] = {
389108,
},
["齿"] = {
389112,
},
["烈风祝福"] = {
389114,
},
["炽"] = {
389118,
},
["翅"] = {
389119,
},
["[DNT] End Story Ping"] = {
389121,
},
["剪羊毛"] = {
389122,
},
["插入能量核心"] = {
389124,
},
["角行鸟拉索"] = {
389130,
394296,
},
["Souls Freed Scene (DNT)"] = {
389132,
},
["[DNT] End Story Ping - Scary"] = {
389137,
},
["拜荒者囚牢"] = {
389142,
389156,
},
["Fishing Net In Bounds [DNT]"] = {
389141,
},
["[DNT]Accelerated Aging"] = {
389147,
389299,
389309,
},
["Butterfly Visual [DNT]"] = {
389155,
},
["冰川风暴"] = {
389158,
389159,
},
["Crab Visual [DNT]"] = {
389167,
},
["丰盛麝牛大餐"] = {
389174,
},
["真恶心"] = {
389177,
},
["First Rune Touched (DNT)"] = {
389185,
},
["Rune Drawing (DNT)"] = {
389186,
},
["Kill Credit: Burden Console [DNT]"] = {
389189,
},
["Kill Credit: Vigilance Console [DNT]"] = {
389197,
},
["Kill Credit: Judgment Console [DNT]"] = {
389198,
},
["[DNT] Transform"] = {
389206,
389207,
389208,
444613,
454707,
1300401,
},
["冻结传送门之石"] = {
389209,
},
["召唤冻结巨怪"] = {
389210,
389211,
389212,
},
["Conjured Goods [DNT]"] = {
389215,
},
["Conjured Goods Stolen Area Trigger [DNT]"] = {
389216,
},
["[DNT] Bleeding Out"] = {
389217,
},
["Conjured Goods Stolen Proc [DNT]"] = {
389218,
},
["抑制装置"] = {
389219,
},
["炽烈灭亡"] = {
389220,
},
["[DNT]Plant a Flower"] = {
389222,
389224,
389225,
389226,
389227,
389228,
389230,
389231,
},
["Conjured Goods Stolen Proc Event [DNT]"] = {
389223,
},
["种一朵花"] = {
389232,
389238,
},
["[DNT] Flower Planted"] = {
389237,
},
["[DNT] Sabellian Rep Turn-In"] = {
389241,
389256,
},
["Arcane Mana [DNT]"] = {
389340,
},
["锯齿花瓣"] = {
389251,
389253,
},
["[DNT] Wrathion Rep Turn-In"] = {
389254,
389305,
},
["墙壁溶解 - 开始对话"] = {
389259,
},
["[DNT]Give Fang Flap Fire Achievement"] = {
389265,
},
["IGC：莱萨杰丝，噬雷之龙（回放）"] = {
389281,
},
["[DNT] Incense Bowl"] = {
389282,
},
["投掷玩具鸭"] = {
389283,
389288,
},
["虚触惊骇"] = {
389310,
},
["[DNT] Yuma Stopped Walking"] = {
389315,
},
["[DNT] Teleport to Random Dragon Isles Location"] = {
389316,
389332,
389333,
389335,
389336,
389337,
389338,
389339,
389341,
389342,
389344,
389345,
389346,
389347,
389349,
389350,
389352,
389354,
389355,
390226,
},
["Ping Emberthal Summon Tablet 1 [DNT]"] = {
389318,
},
["Ping Emberthal Summon Tablet 2 [DNT]"] = {
389320,
},
["Ping Emberthal Summon Tablet 3 [DNT]"] = {
389321,
},
["闪烁回退"] = {
389322,
401465,
},
["[DNT] Sound - Activate Test Sound Aura"] = {
389326,
},
["RP 场景莱魔接近召唤"] = {
389330,
},
["刺客召唤法术事件通知"] = {
389348,
},
["RP 场景莱魔击败召唤"] = {
389351,
},
["[DNT] Teleport Target"] = {
389356,
},
["RP 场景青刃战败召唤"] = {
389365,
},
["RP 场景转移之书召唤"] = {
389369,
},
["RP 场景泰拉什击败召唤"] = {
389370,
},
["RP 场景安布雷斯库击败召唤"] = {
389371,
},
["[DNT] I Am Sheep or Taivan"] = {
389373,
},
["RP 场景狂野魔法召唤"] = {
389374,
},
["第三年实验散列字符302第5点"] = {
389375,
},
["[DNT] Summon Pickup"] = {
389377,
},
["RP 场景泰拉什·灰翼接近召唤"] = {
389379,
},
["RP 场景安布雷斯库接近召唤"] = {
389380,
},
["鱼叉射偏了"] = {
389381,
},
["RP 场景青刃接近召唤"] = {
389382,
},
["[DNT] Kill Credit - Yak Milk Pudding Purchased"] = {
389383,
},
["伊姆布纳塔的祝福"] = {
389385,
},
["Emberthal Fire Channel [DNT]"] = {
389386,
},
["魔法能量力场"] = {
389388,
},
["伊姆布纳塔之怒"] = {
389392,
389408,
395060,
},
["金钱大战！"] = {
389393,
},
["财富就在脚下"] = {
389399,
},
["优雅闪避"] = {
389624,
389625,
389626,
},
["再生吸血"] = {
389984,
389995,
389998,
},
["思乡之速"] = {
390001,
390002,
390004,
},
["泰坦点化的龙银矿脉"] = {
389406,
},
["原始龙银矿脉"] = {
389409,
},
["生长水晶"] = {
389411,
},
["硬化龙银矿脉"] = {
389413,
},
["Spider Ambient Scene (DNT)"] = {
389415,
},
["飞速敏捷"] = {
390112,
390113,
390114,
},
["内敛智力"] = {
390116,
390117,
390119,
},
["强横力量"] = {
390120,
390121,
390122,
},
["震怒龙银矿脉"] = {
389420,
},
["Examine Explosives Clue (DNT)"] = {
389421,
},
["制造灵思火花"] = {
389432,
},
["Ice Visual [DNT]"] = {
389436,
},
["[DNT] Test - Wolf Mask"] = {
389440,
},
["重新校准一下……"] = {
389444,
},
["安装新核心"] = {
389445,
},
["警告范围"] = {
389447,
},
["RP 场景泰拉什击败传送"] = {
389451,
389491,
},
["RP 场景安布雷斯库击败传送"] = {
389452,
},
["Ice Power [DNT]"] = {
389453,
389454,
},
["[DNT] Teleporter to Academy - Area Trigger Visual"] = {
389455,
},
["塔楼传送"] = {
389456,
},
["被魔法能量包围"] = {
389457,
},
["龙银矿层"] = {
389458,
},
["熔火宁铁矿脉"] = {
389459,
},
["富宁铁矿脉"] = {
389460,
},
["泰坦点化的宁铁矿脉"] = {
389461,
},
["原始宁铁矿脉"] = {
389462,
},
["硬化的宁铁矿脉"] = {
389463,
},
["震怒宁铁矿脉"] = {
389464,
},
["宁铁矿层"] = {
389465,
},
["Steamy Romance Novel Signing [DNT]"] = {
389470,
},
["龙蛙热毒"] = {
389472,
},
["泛滥冰流"] = {
389477,
},
["平原奔行者之风"] = {
390098,
390099,
390100,
},
["骑手的自信"] = {
390102,
390103,
390104,
},
["灼焰进球"] = {
389481,
},
["原始火花"] = {
390529,
390579,
},
["心智分离"] = {
389499,
},
["红龙军团誓约胸针"] = {
389501,
},
["獒犬伙伴"] = {
396532,
396648,
},
["裂切"] = {
389505,
},
["奥术襟翼"] = {
389509,
},
["魔法环绕"] = {
389510,
},
["青铜龙军团誓约胸针"] = {
389512,
},
["黑龙军团誓约胸针"] = {
389516,
},
["沉重跳跃"] = {
389517,
389524,
389529,
},
["蓝龙军团誓约胸针"] = {
389521,
},
["岩石强击"] = {
389526,
},
["耐久鳞片"] = {
389527,
389535,
396590,
},
["鳞片爆发"] = {
389533,
434069,
},
["绿龙军团誓约胸针"] = {
389536,
},
["燃烧之令"] = {
390164,
390165,
390167,
390168,
396768,
},
["Kill Credit: Makko Journal Page"] = {
389538,
},
["大地之令"] = {
390170,
390172,
390183,
390190,
396784,
},
["睿智之令"] = {
390215,
390216,
390217,
390219,
396791,
},
["凝冰之令"] = {
390242,
390243,
390244,
390246,
396816,
},
["吹拂之令"] = {
390247,
390248,
390249,
390251,
396818,
},
["燃烧之祈"] = {
390340,
390341,
390342,
396822,
},
["大地之祈"] = {
390345,
390346,
390347,
390348,
396824,
},
["睿智之祈"] = {
390222,
390224,
390227,
390229,
396811,
},
["凝冰之祈"] = {
390351,
390352,
390353,
396826,
},
["RTC: PAA (DNT)"] = {
389554,
},
["吹拂之祈"] = {
390357,
390358,
390359,
390360,
396848,
},
["[DNT] Shell basket"] = {
389565,
421372,
},
["召唤大家伙 - 擤风"] = {
389566,
},
["大型横扫"] = {
389567,
},
["召唤大家伙 - 斯卡尔德"] = {
389568,
},
["[DNT] Bazual Flying Knockback"] = {
389569,
},
["自己去牧羊！"] = {
389571,
389573,
},
["近心决"] = {
389574,
389684,
},
["豪饮四方"] = {
389575,
389685,
},
["亵渎契约"] = {
394747,
},
["百折不摧"] = {
389577,
390239,
1271484,
},
["共振拳法"] = {
389578,
},
["普度众生"] = {
389579,
},
["取消自己牧羊"] = {
389580,
},
["[DNT]Goblin Wine Visuals"] = {
389585,
},
["[DNT] Orb Visual 2"] = {
389591,
},
["[DNT] Orb Visual 3"] = {
389593,
},
["[DNT] Yuma Turns Settogosa in to a Welp"] = {
389595,
},
["Kill Credit: Stone Fragment"] = {
389596,
},
["[DNT] Stubborn Ram Zone"] = {
389598,
},
["Kill Credit: Stone Fragment from HORNSWOG"] = {
389607,
},
["上天之助"] = {
389610,
},
["小朋友"] = {
389611,
},
["天空盒子大师"] = {
389622,
},
["席卡尔指导"] = {
389628,
},
["悠闲"] = {
389629,
400592,
1269152,
1269167,
1269168,
1269170,
1269171,
},
["加大马力"] = {
389635,
390128,
},
["[DNT] Drakonid Wearing Fancy Sunglasses"] = {
389639,
},
["Summon Bubbled Duckling 2 [DNT]"] = {
389646,
389647,
},
["被血块覆盖"] = {
389649,
395774,
},
["Summon Bubbled Duckling 3 [DNT]"] = {
389656,
389657,
},
["Summon Bubbled Duckling 4 [DNT]"] = {
389658,
389661,
},
["毒蛇之咬"] = {
389660,
},
["Summon Bubbled Duckling 5 [DNT]"] = {
389662,
389663,
},
["腐化飞弹"] = {
389665,
389666,
},
["[DNT]Tina's Little Top Hat"] = {
389670,
},
["无友可依"] = {
389672,
},
["紧缚之握"] = {
389679,
},
["Teleport Taken Ping Summons [DNT]"] = {
389680,
},
["Loc 2 Net 1 Controller Aura [DNT]"] = {
389689,
},
["Set Fishing Net [DNT]"] = {
389690,
},
["Collect Fishing Net [DNT]"] = {
389691,
},
["魔怒烈焰"] = {
389694,
395001,
},
["长效咒符"] = {
389697,
},
["过载熔火矿脉"] = {
389700,
},
["过载硬化采矿点"] = {
389701,
},
["过载原始矿脉"] = {
389702,
1225817,
},
["过载泰坦矿脉"] = {
389703,
},
["过载震怒采矿点"] = {
389704,
},
["愤怒锁链"] = {
389715,
},
["Crystallized Horror Spell [DNT]"] = {
389719,
},
["延展尖刺"] = {
389721,
},
["邪火之拳"] = {
389724,
1265751,
1265759,
},
["以牙还牙"] = {
389729,
391160,
394834,
1245364,
1245365,
},
["Cosmetic - SitHigh and Drink Breakable (10.0 Explorers Tankard)"] = {
389730,
},
["水晶移除器"] = {
389731,
389735,
389739,
389740,
389742,
408430,
408432,
408433,
408436,
408437,
461178,
},
["葬身火海"] = {
389732,
},
["生命之歌"] = {
389733,
393290,
393291,
393292,
393293,
},
["RTC: RTE (DNT)"] = {
389736,
},
["Kill Credit: Watcher Log Create Item Only"] = {
389738,
},
["[DNT] Flag Quest"] = {
436533,
441562,
449004,
453050,
464288,
464289,
464675,
1252743,
1319262,
1319263,
1319264,
1319265,
1319266,
1319267,
1319268,
1326537,
},
["神兵之力"] = {
389757,
400198,
400803,
},
["通往碧蓝魔馆首领02的传送门"] = {
389770,
},
["Cosmetic Aura: Lasso [DNT]"] = {
389771,
1270783,
},
["[DNT] Dissolve"] = {
419119,
1314282,
},
["通往碧蓝魔馆首领03的传送门"] = {
389773,
},
["Cosmetic Aura: Rake [DNT]"] = {
389776,
},
["水煮鲨鱼"] = {
389780,
},
["幻影魔饰：火"] = {
389782,
393457,
},
["漆黑"] = {
389783,
},
["[DNT] Flying Aura"] = {
389784,
},
["捷径传送门"] = {
389786,
},
["欺凌"] = {
389806,
},
["私人活动"] = {
389795,
392679,
392680,
},
["积雪"] = {
1236194,
1236412,
1236427,
},
["精准咒符"] = {
389799,
389828,
},
["Start Timer [DNT]"] = {
389800,
401483,
},
["睿智融合体"] = {
390831,
},
["Cosmetic Aura: Jar [DNT]"] = {
389802,
},
["掠食本能"] = {
389808,
},
["火岩喷射"] = {
389814,
},
["携带符文石"] = {
389821,
403563,
},
["Uldaman: Push Dungeon Quest [DNT]"] = {
389822,
},
["[DNT] Hands on Hips!"] = {
389832,
},
["Cosmetic Aura: Watering Can [DNT]"] = {
389833,
394839,
},
["10.0 Dragonriding - Lithragosa Enable Passengers"] = {
389834,
},
["10.0 Dragonriding - Lithragosa Disable Passengers"] = {
389836,
},
["Kill Credit: Tuskarr Incense [DNT]"] = {
389837,
},
["Kill Credit: Fish Offering [DNT]"] = {
389838,
},
["[DNT] Dragonspawn Holding Paper - Breakable"] = {
389852,
},
["Facility Escape Door Close [DNT]"] = {
389857,
},
["Raining [DNT]"] = {
389862,
},
["Baby's Gore Burst [DNT]"] = {
389863,
},
["Ipko Spirit [DNT]"] = {
389864,
},
["风行者的弹幕"] = {
389866,
},
["制造诱饵"] = {
389867,
389986,
},
["投弹手"] = {
389880,
459859,
},
["锯齿射击"] = {
389882,
},
["飘浮符文"] = {
389883,
389884,
389885,
},
["Fire Burst (DNT)"] = {
389888,
389891,
389892,
389893,
389894,
},
["Lava Orb Summon (DNT)"] = {
389889,
},
["被阻塞的龙蛙"] = {
389895,
},
["Broken Fishing Pole Stalker Appearance [DNT]"] = {
389897,
},
["奥术汇流"] = {
389898,
1232413,
1232414,
1232415,
1232590,
1232596,
1232598,
1232645,
},
["泰坦牢笼释能"] = {
389925,
},
["Orb Visual Updater [DNT]"] = {
389939,
},
["[DNT] Clap Ping"] = {
389940,
},
["召唤大家伙（未来的盛宴，白煮）"] = {
389941,
},
["[DNT] Shock Water"] = {
389944,
},
["Recovering Lost Luggage [DNT]"] = {
389945,
},
["Illusion Despawn Visual [DNT]"] = {
389955,
},
["召唤大家伙（螃蟹）"] = {
389961,
},
["[DNT] Fetter"] = {
389974,
},
["群体燃烧"] = {
389981,
},
["[DNT] Ambush Event Conclusion"] = {
389983,
},
["灵魂重碾"] = {
389985,
1242284,
},
["[DNT] Grounding Spear"] = {
389989,
389993,
390494,
},
["[DNT] Summon Magic Broom"] = {
389990,
},
["知识与力量"] = {
389991,
},
["[DNT] Create Thursday Item - Summon Fish - 1"] = {
389994,
},
["裂魂之怒"] = {
389997,
},
["摩托车"] = {
390000,
},
["狂战士的折磨"] = {
390123,
},
["奇景节杖：火焰"] = {
390149,
391196,
},
["远古界门：鲁萨扎尔高台"] = {
390126,
},
["泰坦的折磨"] = {
390135,
},
["剑圣的折磨"] = {
390138,
},
["督军的折磨"] = {
390140,
},
["无休猎手"] = {
390142,
390212,
},
["汇流冲击"] = {
390153,
390214,
},
["盛宴打击"] = {
390162,
},
["疫病掌控"] = {
390166,
},
["安东尼达斯营地卡德加和安波莎和灰翼见面"] = {
390174,
},
["[DNT] Ping Mushroom"] = {
390199,
},
["Shielding players [DNT]"] = {
390201,
},
["[DNT] Shrinking"] = {
390206,
},
["狂乱冲刺"] = {
390207,
390355,
390496,
390502,
390531,
390537,
390593,
391739,
},
["Activate Vault Rune [DNT]"] = {
390209,
},
["奇景节杖：冰霜"] = {
390273,
391197,
},
["爆裂脏器"] = {
390236,
},
["种蘑菇"] = {
390237,
},
["Inactive Vault Rune [DNT]"] = {
390238,
},
["雄鹰之训"] = {
390250,
},
["[DNT] Zorig goes home"] = {
390254,
},
["Trigger Explosives (DNT)"] = {
390257,
392616,
},
["亡者指挥官"] = {
390264,
},
["驭龙竞速时间"] = {
390261,
390429,
},
["崩坏缠绕"] = {
390270,
},
["强化翱翔"] = {
390280,
390356,
390877,
390878,
392564,
430846,
},
["和你的雄鹰一起休息"] = {
390281,
},
["Bubbled Duckling Weekly Blocker [DNT]"] = {
390284,
},
["水流涌现"] = {
390293,
441746,
},
["硬化鳞片"] = {
393453,
},
["In Fishing Hole: Grimtusk [DNT]"] = {
390304,
},
["Schedule Mail [DNT]"] = {
390307,
},
["冷冽喷泉"] = {
390323,
},
["鸟进场对话"] = {
390325,
},
["轴枪冲击炮"] = {
390349,
},
["[DNT] Apply Override"] = {
390369,
390477,
390729,
390733,
390737,
390741,
},
["稳定奥秘"] = {
390372,
390728,
390732,
390736,
390740,
},
["摇晃罐子"] = {
390374,
390478,
390503,
390726,
390727,
390730,
390734,
390738,
390742,
441961,
},
["Placeholder Talent"] = {
390376,
},
["翱翔增强器授权"] = {
390379,
},
["[DNT] Titan Holographic Memory"] = {
390383,
397542,
},
["远古宝珠碎片"] = {
390384,
},
["守护巨龙之怒"] = {
457145,
},
["Cancel Drink Auras [DNT]"] = {
390387,
},
["过载元素草药"] = {
390392,
},
["Water Funnel [DNT]"] = {
390394,
},
["界门能量"] = {
390396,
},
["Channel: Elemental Beam [DNT]"] = {
390402,
},
["10.0 Explorers - Ch1Q6 - NPCs Move for Ch2"] = {
390405,
},
["驱散导体"] = {
390409,
},
["可控腐朽"] = {
390418,
},
["冰雹屠戮"] = {
390422,
390424,
390425,
390432,
390433,
394466,
394468,
394469,
394471,
394472,
},
["冷冽花瓣"] = {
390423,
},
["10.0. Blues flying to Thladrazsuz (YGR) [DNT]"] = {
390426,
},
["开始迷离谷第2阶段任务"] = {
390445,
},
["守护巨龙大厅接受任务Ping"] = {
390447,
},
["激活完成"] = {
390448,
},
["Spray Water [DNT]"] = {
390452,
1219703,
},
["泰坦之盾"] = {
390454,
},
["Conversation: Zeppelin Master [DNT]"] = {
390455,
},
["Holding Crab [DNT]"] = {
390456,
},
["泰坦之速"] = {
390457,
},
["洪流驭者"] = {
390517,
},
["冰川之爪"] = {
390470,
396708,
},
["极地印记"] = {
390472,
},
["Add Vigor [DNT]"] = {
390475,
},
["迅猛冲刺"] = {
390481,
390485,
391738,
392592,
392629,
},
["远古界门：天顶观察站"] = {
390491,
},
["钴蓝提速"] = {
390493,
},
["Venderthvan Name Override [DNT]"] = {
390495,
},
["远古界门：瓦克索斯"] = {
390498,
},
["远古界门：艾杰斯伊拉"] = {
390504,
},
["[DNT] Entrance RP Convo"] = {
390510,
},
["大地涌动"] = {
390511,
390514,
},
["碧蓝上升"] = {
390516,
390618,
390621,
},
["Kill Credit: Watcher Log Collected + Create Item ALT"] = {
390519,
},
["[DNT] Hold Nezzie"] = {
390520,
},
["远古界门：纪元边界"] = {
390522,
},
["向前突进高亮"] = {
390550,
},
["冲天升腾高亮"] = {
390555,
},
["[DNT] Tremors - Targeting"] = {
390556,
},
["河流喷射"] = {
391737,
},
["宠物寄放器区域触发器"] = {
390562,
},
["携带长矛"] = {
390574,
},
["圣骑士热修测试A"] = {
390575,
390629,
},
["圣骑士热修测试B"] = {
390576,
390630,
},
["退出拉希奥检查"] = {
390582,
},
["伐木机"] = {
390583,
391736,
},
["装备长矛"] = {
390585,
},
["携带盾牌"] = {
390590,
},
["[DNT] Humanoid Holding Paper"] = {
390594,
},
["网茧"] = {
390609,
390791,
},
["Overload - Decay (DNT)"] = {
390611,
},
["白骨狂热"] = {
390613,
390624,
390805,
390819,
390836,
},
["行动的召唤"] = {
390623,
},
["驯服奥獭"] = {
390631,
},
["强化纯净术"] = {
390632,
},
["获得货币+1：名望8"] = {
390634,
},
["碧蓝档案馆安波莎和泰拉什与辛达苟萨见面"] = {
390637,
},
["碧蓝阵营"] = {
390640,
},
["巨石之拳"] = {
390644,
396317,
},
["获得货币+1：名望10"] = {
390645,
},
["Remove Pepper Override Spell [DNT]"] = {
390648,
},
["获得货币+1：名望13"] = {
390656,
},
["Unstable Crystal (DNT)"] = {
390657,
},
["获得货币+1：名望15"] = {
390658,
},
["获得货币+1：名望17"] = {
390659,
},
["In Fishing Hole: Roaring Dragonsprings [DNT]"] = {
390662,
},
["In Fishing Hole: Tyrhold [DNT]"] = {
390663,
},
["In Fishing Hole: Burning Ascent [DNT]"] = {
390664,
},
["获得货币+1：名望20"] = {
390665,
},
["Grant +1 Currency: Renown 23"] = {
390666,
},
["强化渐隐术"] = {
390670,
},
["击破气泡"] = {
390671,
},
["地壳追猎"] = {
390680,
390681,
390801,
394430,
394431,
394434,
},
["双目耀光"] = {
390684,
},
["痛苦惩罚"] = {
390686,
},
["Loc 2 Net 2 Controller Aura [DNT]"] = {
390694,
},
["Loc 3 Net 1 Controller Aura [DNT]"] = {
390695,
},
["Loc 3 Net 2 Controller Aura [DNT]"] = {
390698,
},
["Loc 4 Net 1 Controller Aura [DNT]"] = {
390699,
},
["Loc 4 Net 2 Controller Aura [DNT]"] = {
390700,
},
["Loc 5 Net 1 Controller Aura [DNT]"] = {
390701,
},
["Loc 5 Net 2 Controller Aura [DNT]"] = {
390702,
},
["暮光均衡"] = {
390705,
390706,
390707,
},
["额外的渔网 - 咆哮龙泉"] = {
390723,
},
["Overload - Frigid (DNT)"] = {
390751,
390754,
390768,
390769,
},
["猛犸碾压"] = {
390766,
},
["神恩回复"] = {
390767,
},
["虚空召唤师"] = {
390770,
391218,
},
["Blue Dragonflight over Archives Trigger Aura [DNT]"] = {
390773,
},
["[DNT] Teleport to Camp Aylaag A"] = {
390774,
},
["[DNT] Teleport to Camp Aylaag B"] = {
390775,
},
["[DNT] Teleport to Camp Aylaag C"] = {
390776,
},
["碧蓝档案馆辛达苟萨和泰拉什争吵"] = {
390779,
},
["天谴狂怒"] = {
390781,
390782,
},
["原始海龟之壳"] = {
390785,
},
["召唤大家伙 - 原始冰熊"] = {
390789,
},
["10.0 Unique - Azure Span - Tuskarr - Triggered - Elite - Ice Bear (PN)"] = {
390793,
},
["Cancel Aura - Blue Dragonflight over Archives Trigger Aura [DNT]"] = {
390795,
},
["[DNT] Summon Spiderlings"] = {
390797,
390803,
456121,
463812,
},
["摧毁任务物品：名望8"] = {
390799,
},
["被撞到"] = {
390804,
},
["摧毁任务物品：名望10"] = {
390807,
},
["动燃焰血"] = {
390808,
},
["摧毁任务物品：名望13"] = {
390810,
},
["摧毁任务物品：名望15"] = {
390812,
},
["摧毁任务物品：名望17"] = {
390813,
},
["摧毁任务物品：名望20"] = {
390814,
},
["Destroy Quest Item: Renown 23"] = {
390815,
},
["Anim Replace [DNT]"] = {
390816,
1239425,
},
["Create Imitation Crab [DNT]"] = {
390820,
},
["强力飞扑"] = {
390821,
390822,
391733,
},
["符文龙银棒"] = {
390823,
},
["Overload - Windswept (DNT)"] = {
390841,
390843,
},
["符文卡兹格罗金棒"] = {
390825,
},
["原始撕裂"] = {
390834,
391734,
},
["卡德加的分解棒"] = {
390855,
},
["活力孢子"] = {
390856,
415252,
415375,
415377,
415383,
},
["[DNT] Drake Grotto WQ - 1 - Kill Credit"] = {
390857,
},
["召唤大家伙 - 原始水元素"] = {
390858,
},
["Event Ping [DNT]"] = {
390859,
},
["抬升"] = {
390860,
},
["羽翼乱舞"] = {
390861,
466820,
},
["Dance! [DNT]"] = {
390870,
390871,
390901,
},
["腐烂掌控者"] = {
390940,
},
["伊斯卡拉滑水鞋"] = {
390876,
},
["治疗和声"] = {
390881,
},
["[DNT] Throw Net - Override Button"] = {
390882,
},
["熔炉横扫"] = {
390892,
},
["投掷花束"] = {
432857,
432859,
},
["爆炸之种"] = {
390912,
390915,
},
["邪恶齐射"] = {
390922,
390924,
},
["召唤燃烬猎犬2"] = {
390928,
390931,
},
["召唤燃烬猎犬3"] = {
390929,
},
["强风爪击"] = {
390930,
},
["粘滑唾液"] = {
391740,
},
["[DNT] Spell Active Aura - Eclipse Lake WQ 02"] = {
390935,
},
["[DNT] Watergliders - Override Button"] = {
390937,
},
["召唤大家伙（未来的盛宴）"] = {
390939,
},
["电能灾变"] = {
390943,
390958,
390959,
390960,
390963,
390965,
391036,
},
["[DNT] Carefree Drakerider Rider"] = {
390945,
},
["Frozen Channel: Read Floating Book (Dragon) (BlueFX) [DNT]"] = {
390946,
},
["Dragonriding: Reset [DNT]"] = {
390950,
},
["飞溅岩浆"] = {
390952,
390953,
390969,
},
["[DNT] Cancel Spells - Eclipse Lake WQ 02"] = {
390966,
},
["饥饿狂乱"] = {
390968,
},
["Break Chains (DNT)"] = {
390973,
},
["原始祈咒"] = {
390986,
},
["Reticle [DNT]"] = {
390976,
},
["[DNT] Cancel Net - Eclipse Lake WQ 02"] = {
390985,
},
["和谐之声"] = {
390994,
},
["RTC [DAO] Dracthyr Arrive at Orgrimmar [DNT]"] = {
390998,
},
["RTC [DAS] - Dracthyr Arrive at Stormwind [DNT]"] = {
390999,
},
["召唤腐朽水滴"] = {
391002,
391003,
},
["拒绝死亡"] = {
391006,
},
["传令官的紧急消息"] = {
391008,
},
["Maintain Aura: Herald Flaps [DNT]"] = {
391009,
},
["水手"] = {
391012,
},
["冷冽洪流"] = {
391020,
},
["还算稳定的奥能"] = {
391025,
},
["原始利爪"] = {
391037,
393617,
},
["大气汇聚"] = {
391040,
},
["Channel: Earth Orb [DNT]"] = {
391041,
},
["重度裂伤"] = {
391045,
},
["手枪"] = {
391046,
391819,
},
["快乐海象人鱼类派对"] = {
391052,
391059,
391060,
391061,
391062,
391063,
391064,
391065,
},
["驯兽者"] = {
391080,
391349,
401913,
401924,
},
["Fragmented Memory Missile [DNT]"] = {
391087,
},
["精制草药 - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
391088,
438811,
},
["精制草药 - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
391089,
438812,
},
["大型溅射"] = {
391091,
391629,
},
["伤害选择"] = {
391096,
418124,
},
["透体穿刺"] = {
391098,
391788,
},
["避开选择"] = {
391100,
},
["推动雪球"] = {
391103,
},
["拿斧子"] = {
391105,
},
["Cancel Axe [DNT]"] = {
391108,
},
["Duroz Axe Stalker Appearance 2 [DNT]"] = {
391111,
},
["凛冽强风"] = {
391113,
391114,
391116,
391741,
},
["龙魂守护"] = {
391117,
},
["[DNT] Snowball Size"] = {
391119,
},
["穿刺暗影"] = {
1316791,
1316802,
1316803,
1316804,
},
["Conversation Aura: Talk/Cheer/Laugh [DNT]"] = {
391126,
},
["Conversation Aura: Talk/Laugh [DNT]"] = {
391127,
},
["[DNT] Area Aura - Drake Grotto"] = {
391131,
},
["鱼突然离开（视觉）"] = {
391135,
},
["肩部猛击"] = {
391136,
391143,
436652,
},
["[DNT] Centaur Chef's Hat"] = {
391139,
},
["鱼突然离开（视觉，熔岩）"] = {
391141,
},
["狂热圣贤"] = {
391142,
},
["[DNT] Dryad Waiter"] = {
391145,
},
["[DNT] Destroy Snowball"] = {
391146,
391342,
},
["黑曜蛋群"] = {
391155,
395437,
},
["[DNT] Free Guard - Ping"] = {
391153,
},
["黑曜石雏龙"] = {
391162,
391163,
391164,
391167,
391168,
391169,
391317,
391332,
395439,
},
["Bisquius Visual [DNT]"] = {
391170,
},
["狂暴：狮王之心"] = {
391174,
},
["视觉 - 拿着肉"] = {
391175,
},
["魔化的歪扭树皮魔杖"] = {
391176,
},
["原始觉醒火炬"] = {
391179,
},
["Landing RTC Blocker Aura [DNT]"] = {
391181,
},
["[DNT] Area Painting Aura - Rebellious Cliffs"] = {
391183,
},
["Landing RTC Blocker Aura Cancel [DNT]"] = {
391184,
},
["原始祈咒提取物"] = {
391185,
},
["雏龙烈焰"] = {
391193,
395315,
411735,
},
["煮沸"] = {
391195,
},
["黑曜蛋变形"] = {
391199,
391201,
},
["Ping黑曜石雏龙"] = {
391210,
391211,
391212,
},
["[DNT] Storms - Not Valid For Storms"] = {
391219,
},
["与飞流相调谐"] = {
391222,
},
["Seated (Med Chair) Talk>Talk [DNT]"] = {
391224,
},
["Conversation Aura: Seated Talk/Exclamation [DNT]"] = {
391225,
},
["Begin Ritual Position [DNT]"] = {
391227,
},
["Exclamation>Yes (Seated Med Chair) [DNT]"] = {
391229,
},
["塔尔金之怒"] = {
391231,
},
["圣洁奉献"] = {
391233,
},
["有限永生装置"] = {
391239,
},
["有限永生"] = {
391241,
397013,
},
["满载补给"] = {
391245,
},
["Find Supply Laden Humanoids (DNT)"] = {
391248,
},
["Roll For Supply Laden (DNT)"] = {
391249,
391250,
391258,
391259,
},
["提尔引擎电击"] = {
391252,
},
["健壮"] = {
391254,
},
["Find Supply Laden Beasts  (DNT)"] = {
391256,
},
["收割者"] = {
391260,
},
["Throw Orb [DNT]"] = {
391262,
},
["Ice Hole Freezing [DND]"] = {
391263,
},
["受伤30%"] = {
391266,
},
["大地惩击"] = {
391268,
},
["干练反射"] = {
391271,
},
["狂飙利刃"] = {
391275,
},
["通用 - 70%缩放NPC"] = {
391276,
},
["[DNT] Snowman!"] = {
391277,
},
["Dracthyr Starting Experience - Stormwind Gate Scene Cancel [DNT]"] = {
391278,
},
["Dracthyr Starting Experience - Orgrimmar Gate Scene Cancel [DNT]"] = {
391279,
},
["痛苦之魂"] = {
391284,
},
["滑倒危险"] = {
391287,
},
["灭亡之痛"] = {
391288,
},
["麦琳瑟拉的供品"] = {
391289,
},
["被雏龙烧焦"] = {
391292,
391533,
411734,
},
["宣泄"] = {
391297,
391314,
},
["元素碎裂"] = {
391304,
},
["在附近召唤卡萨恩"] = {
391307,
},
["轻风萦绕"] = {
391311,
},
["沉浸于编织当中"] = {
391312,
},
["下落俯冲"] = {
391313,
391707,
391725,
},
["诺库顿试炼场VO冷却光环玩家死亡"] = {
391325,
},
["地层连射"] = {
391326,
391328,
391329,
391333,
391856,
391858,
391859,
},
["安东尼达斯营地拜荒者攻击传送"] = {
391335,
},
["撤销施法"] = {
391336,
412385,
},
["恢复增效"] = {
391339,
},
["召唤黑曜石雏龙"] = {
391340,
},
["强力狂风"] = {
391341,
},
["[DNT] Snowball Periodic Scale"] = {
391344,
},
["侧边平台击退目标"] = {
391351,
},
["受到飞流赐福取消"] = {
391352,
},
["被砸中"] = {
391353,
431283,
},
["马鲁克传来的消息"] = {
391357,
},
["Maintain Aura: Hunting Bird [DNT]"] = {
391358,
},
["伊斯卡拉传来的消息"] = {
391365,
},
["Maintain Aura: Rowie [DNT]"] = {
391366,
},
["迅捷恢复"] = {
391368,
},
["Camouflage Visual"] = {
391372,
},
["为制造火花加装按钮"] = {
391373,
},
["[DNT] Conditioned Shiny Visual"] = {
391375,
391377,
391379,
},
["绝望时刻"] = {
391381,
},
["硬化鞋底"] = {
391383,
},
["岩浆堆"] = {
391384,
},
["Weapon Visual Kolgar 2 [DNT]"] = {
391394,
},
["不稳定的恶魔之心"] = {
391397,
},
["充血之眼"] = {
391398,
},
["狂乱激涌"] = {
391399,
},
["精神鞭笞：狂"] = {
391401,
},
["Kolgar Conditional Transform [DNT]"] = {
391405,
},
["霍亨布墨花"] = {
391406,
},
["碧火祥和"] = {
391412,
},
["Gnoll Back Banner x3 [DNT]"] = {
391413,
},
["繁茂的霍亨布墨花"] = {
391415,
},
["[DNT] Salute!"] = {
391416,
1316701,
},
["海洋波动"] = {
391417,
391744,
461784,
},
["啸风霍亨布墨花"] = {
391431,
},
["虎耳草"] = {
391441,
},
["Wrath of the Sea[DNT]"] = {
391573,
},
["泡粟花"] = {
391444,
},
["歪扭树皮"] = {
391447,
},
["Pick Renown Quest Giver Maintain Aura [DNT]"] = {
391448,
},
["召唤卡牌"] = {
391451,
},
["味蕾清洁剂"] = {
391453,
},
["Wrath of the Sea [DNT]"] = {
391455,
391456,
391462,
391464,
391465,
391466,
391467,
391468,
391469,
391478,
391483,
391484,
391486,
391487,
391490,
391494,
391569,
},
["熔岩增效"] = {
391457,
},
["血色之地"] = {
391458,
391459,
},
["冷冽霍亨布墨花"] = {
391460,
},
["稍微有点冰的水晶"] = {
391461,
},
["净化孢子"] = {
391577,
414883,
414884,
},
["塔薇欧捕鱼装备工匠"] = {
391473,
},
["区域机关死亡计数测试"] = {
391474,
},
["黑曜吸气"] = {
391482,
},
["Cancel Maintain Auras [DNT]"] = {
391485,
1279784,
},
["黑曜吸气触发器"] = {
391489,
},
["粗犷猛击"] = {
391491,
},
["腐朽霍亨布墨花"] = {
391492,
},
["泰坦点化的霍亨布墨花"] = {
391496,
},
["雏龙冲击"] = {
391497,
411736,
},
["震怒霍亨布墨花"] = {
391498,
},
["震怒虎耳草"] = {
391499,
},
["腐朽虎耳草"] = {
391500,
},
["冷冽虎耳草"] = {
391501,
},
["繁茂的虎耳草"] = {
391502,
},
["泰坦点化的虎耳草"] = {
391503,
},
["啸风虎耳草"] = {
391504,
},
["震怒泡粟花"] = {
391505,
},
["震怒歪扭树皮"] = {
391506,
},
["腐朽泡粟花"] = {
391507,
},
["腐朽歪扭树皮"] = {
391508,
},
["冷冽泡粟花"] = {
391509,
},
["冷冽歪扭树皮"] = {
391510,
},
["繁茂的泡粟花"] = {
391511,
},
["繁茂的歪扭树皮"] = {
391512,
},
["泰坦点化的泡粟花"] = {
391513,
},
["泰坦点化的歪扭树皮"] = {
391514,
},
["啸风泡粟花"] = {
391515,
},
["啸风歪扭树皮"] = {
391516,
},
["猎豹追击"] = {
391522,
391575,
},
["猎豹逃生"] = {
391523,
391579,
391580,
},
["Annoying Protowhelp: Target Selector [DNT]"] = {
391524,
},
["讨厌的始祖龙崽"] = {
391526,
},
["精良伪装"] = {
391529,
},
["Fire Breath: Target Selector [DNT]"] = {
391530,
417199,
},
["切手"] = {
391531,
},
["隐蔽伏击"] = {
391532,
},
["重设陷阱"] = {
391536,
},
["阿莎曼的指引"] = {
391548,
421440,
1244546,
},
["[DNT] [IGC] Return to the Seat of the Aspects"] = {
391543,
},
["黑暗行军"] = {
391546,
391547,
},
["过载泰坦点化的草药"] = {
391557,
},
["过载震怒草药"] = {
391558,
},
["过载啸风草药"] = {
391560,
},
["过载冷冽草药"] = {
391562,
},
["Fishing (Tuskarr Pole + Giant Bobber) [DNT]"] = {
391563,
},
["过载腐朽草药"] = {
391564,
},
["阴险寒意"] = {
391566,
391568,
},
["视而不见"] = {
391567,
},
["晦暗结界"] = {
391571,
},
["怒吼震天"] = {
391572,
},
["巨龙酊剂"] = {
391574,
391662,
},
["降低主动攻击距离光环"] = {
391576,
},
["[DNT] RP Combat aura - periodic"] = {
391583,
},
["消散之冰"] = {
391587,
},
["Lit [DNT]"] = {
391588,
},
["柠檬银叶茶"] = {
411178,
},
["初生的红玉之卵"] = {
391597,
391604,
391606,
391607,
394417,
394418,
394419,
394421,
394422,
},
["[DNT] Start PT Chest Scenario"] = {
391598,
},
["[DNT] Spawn PT Lootable Chest"] = {
391601,
},
["经济型半人马装束"] = {
391608,
},
["地精滑翔机"] = {
391616,
1217107,
1217113,
1217114,
1218606,
},
["德鲁伊梦境沙拉"] = {
412533,
},
["Transports - Crew Runs On (DNT)"] = {
391623,
391691,
},
["KC: Campfire [DNT]"] = {
391630,
},
["文里克的羊奶"] = {
412535,
},
["[DNT] Dust Kick-up Passenger"] = {
391636,
},
["[DNT] Cancel Dust Kick-up Passenger"] = {
391638,
},
["[DNT] Start PT Timer"] = {
391640,
},
["Frostbite's KC: Campfire Catch Up Aura [DNT]"] = {
391644,
},
["干酪馅胡椒"] = {
412536,
},
["Channel: Red Magic [DNT]"] = {
391646,
},
["Channel: Red Magic Enchant [DNT]"] = {
391647,
},
["子弹投射器"] = {
391648,
},
["跳弹"] = {
391649,
},
["迅捷开火"] = {
391651,
},
["远古界门：树影庇护所"] = {
391652,
},
["皮肯特梨果蛋糕"] = {
412537,
},
["Channel: Red Magic - Moving [DNT]"] = {
391654,
},
["拾起巨龙酊剂"] = {
391658,
},
["Channel: Carry Bookstack [DNT]"] = {
391661,
391663,
},
["[DNT] Squish Bug"] = {
391665,
},
["投掷巨龙酊剂"] = {
391667,
},
["腐化补给"] = {
391672,
391674,
},
["Won't Light Until RP Is Done [DNT]"] = {
391675,
},
["Destroy Foci (DNT)"] = {
391676,
},
["巨龙变异"] = {
391677,
},
["Channel: Read Dragon Book (SitChair) [DNT]"] = {
391680,
},
["黑曜石之力"] = {
391681,
},
["移除1点界门能量"] = {
391692,
},
["精致塔拉多奶酪盘"] = {
412534,
},
["净化入水"] = {
391694,
391699,
},
["[DNT] Self Healing Aura"] = {
391698,
},
["双爪斜掠"] = {
391700,
},
["Fire Wall Protection (DNT)"] = {
391701,
},
["Gryphon Goggles & Engineering Gear [DNT]"] = {
391708,
},
["野性难驯"] = {
391709,
391710,
},
["拿着炉石卡牌"] = {
391712,
},
["Channel: Look Through Spyglass (Gnome Female) [DNT]"] = {
391721,
},
["有点冰的水晶"] = {
391728,
},
["一般冰的水晶"] = {
391729,
},
["非常冰的水晶"] = {
391730,
},
["台风打击"] = {
391732,
},
["Kill Credit: Watcher Log Collected + Create Item - OG"] = {
391745,
},
["Kill Credit: Watcher Log Collected Credit Only"] = {
391746,
},
["岩浆甲壳"] = {
391765,
},
["巨龙爆发"] = {
391769,
391770,
391771,
391772,
392540,
},
["秀色可餐的人儿，你在做什么大餐啊？"] = {
391775,
},
["无穷斗篷衣橱"] = {
391777,
392003,
},
["拉希奥的衣帽间"] = {
391780,
},
["旧伤新痛"] = {
391785,
391786,
},
["[DNT] Fish Food"] = {
391787,
},
["Dragonwhelp Wear Hat: Witch [DNT]"] = {
391797,
},
["奇景节杖：空气"] = {
391806,
393353,
},
["奇景节杖：大地"] = {
391807,
393369,
},
["奇景节杖：秩序"] = {
391808,
393373,
},
["幻影魔饰：霜"] = {
393410,
},
["幻影魔饰：气"] = {
393415,
},
["幻影魔饰：土"] = {
393422,
},
["幻影魔饰：秩序"] = {
393440,
},
["岩浆冲击"] = {
391828,
},
["心火，玉珑之息"] = {
391843,
},
["吉康，赤精之仁"] = {
391857,
},
["肌腱撕裂"] = {
391871,
},
["猛虎之韧"] = {
391872,
391873,
391874,
},
["狂乱动能"] = {
391875,
391876,
},
["Cancel (DNT)"] = {
391884,
391887,
391902,
397390,
397404,
468722,
1214900,
1266304,
},
["石笋之力"] = {
391899,
391905,
391917,
391920,
391921,
391922,
391923,
391924,
391925,
391927,
391928,
391929,
391930,
391931,
391932,
391933,
391935,
391936,
391937,
391938,
391941,
391942,
391943,
391945,
},
["Fist Weapon Visual - Drakonid Breaker [DNT]"] = {
391901,
},
["[DNT] Shrink"] = {
391904,
},
["元素伏击"] = {
391914,
},
["神奇的魔法妖精之盾"] = {
391952,
},
["神奇的魔法妖精之速"] = {
391954,
},
["投掷流水陷阱"] = {
391963,
392247,
},
["Hold Stone Figure [DNT]"] = {
391966,
},
["皮普斯巴克的保护风盾"] = {
391973,
},
["皮普斯巴克的保护风盾假人"] = {
391976,
},
["涌动超载"] = {
445030,
},
["血管裂创"] = {
391978,
},
["Carry Rock [DNT]"] = {
391981,
},
["召唤拜荒者传送门"] = {
391984,
},
["Dragon Isles All Creatures Spawn Spell (DNT)"] = {
391986,
391987,
},
["集中电荷"] = {
394582,
},
["套索缠绕"] = {
391999,
},
["进食充分的小鸭子"] = {
392001,
392004,
392005,
392157,
},
["任务线奖励：瓶装精华"] = {
392002,
},
["格鲁菲的冲锋"] = {
392009,
},
["惊喜山羊"] = {
392010,
392064,
},
["魔像重击"] = {
392013,
442924,
442928,
452009,
1239731,
},
["撼地追击"] = {
392014,
392015,
392016,
},
["火焰天气"] = {
392018,
},
["沸点"] = {
1265790,
1265968,
1265982,
},
["坐着的贾拉丁"] = {
392024,
},
["[DNT] Aggro VO Check"] = {
392026,
},
["能量显示覆盖"] = {
392029,
},
["滚烫喷吐"] = {
392033,
392043,
},
["浓缩烈风"] = {
392034,
392048,
392049,
},
["拖拽碎裂的宝珠"] = {
392039,
392040,
},
["寒冰天气"] = {
392045,
},
["[莱萨杰丝调试]释能泰坦牢笼10%"] = {
392047,
},
["大地天气"] = {
392056,
},
["巨龙之战"] = {
392057,
},
["Wind - centaur flavor [DNT]"] = {
392112,
},
["刚禄，雪怒之力"] = {
392069,
},
["Ping Fallen Spirit"] = {
392070,
},
["鲜花沐浴"] = {
392071,
},
["[DNT] Ping Softpaw"] = {
392076,
},
["[DNT] Generic Sound Squisher - Object Obliterator"] = {
392077,
1294001,
},
["[DNT]Energy Display Override Aura"] = {
392081,
},
["不稳定的奥术单元"] = {
392100,
},
["任务线：岩石攀缘"] = {
392092,
},
["任务线：编目"] = {
392095,
},
["铁锻碎击者"] = {
392098,
397432,
397442,
397443,
397444,
},
["滋养休眠"] = {
392099,
392101,
392103,
},
["咆哮砂砾"] = {
392113,
},
["Wearing Hot Springs Lei [DNT]"] = {
392109,
},
["[DNT] Summon Snowman Base"] = {
392114,
},
["[DNT] Achievement Credit - Earth"] = {
392121,
},
["[DNT] Match Size"] = {
392122,
},
["浓香腰肉"] = {
412531,
},
["梦境之拥"] = {
392124,
392146,
},
["正在修理"] = {
392129,
398284,
407181,
412192,
412197,
412228,
412563,
412564,
},
["传送书"] = {
392130,
392139,
},
["邪恶咀嚼"] = {
392131,
},
["Wearing a Mud mask [DNT]"] = {
392134,
},
["[DNT] Achievement Credit - Air"] = {
392140,
},
["熔岩爆发"] = {
407636,
408855,
},
["[DNT] Achievement Credit - Fire"] = {
392142,
},
["[DNT] Achievement Credit - Water"] = {
392143,
},
["[DNT]Gazebo Junk Kill Credit Spell"] = {
392144,
},
["[DNT] Despawn Aura"] = {
1295344,
},
["小鸭子冒险者"] = {
392158,
392246,
},
["筑巢军团"] = {
392161,
},
["碧蓝力量之石"] = {
392164,
392165,
},
["山谷玫瑰"] = {
392170,
},
["DNT - Dragonscale Expedition - Rank 02 Unlock Quest"] = {
392172,
},
["DNT - Dragonscale Expedition - Rank 03 Unlock Quest"] = {
392173,
},
["DNT - Dragonscale Expedition - Rank 04 Unlock Quest"] = {
392174,
},
["DNT - Dragonscale Expedition - Rank 05 Unlock Quest"] = {
392175,
},
["DNT - Dragonscale Expedition - Rank 07 Unlock Quest"] = {
392176,
},
["DNT - Dragonscale Expedition - Rank 09 Unlock Quest"] = {
392177,
392178,
},
["DNT - Dragonscale Expedition - Rank 11 Unlock Quest"] = {
392179,
},
["DNT - Dragonscale Expedition - Rank 13 Unlock Quest"] = {
392180,
396930,
},
["DNT - Dragonscale Expedition - Rank 14 Unlock Quest"] = {
392181,
},
["DNT - Dragonscale Expedition - Rank 15 Unlock Quest"] = {
392182,
},
["DNT - Dragonscale Expedition - Rank 16 Unlock Quest"] = {
392183,
},
["DNT - Dragonscale Expedition - Rank 17 Unlock Quest"] = {
392184,
},
["DNT - Dragonscale Expedition - Rank 19 Unlock Quest"] = {
392185,
},
["DNT - Dragonscale Expedition - Rank 20 Unlock Quest"] = {
392186,
},
["DNT - Dragonscale Expedition - Rank 21 Unlock Quest"] = {
392187,
},
["DNT - Dragonscale Expedition - Rank 22 Unlock Quest"] = {
392188,
},
["DNT - Dragonscale Expedition - Rank 24 Unlock Quest"] = {
392189,
396932,
},
["DNT - Dragonscale Expedition - Rank 25 Unlock Quest"] = {
392190,
},
["莎尔佳护符"] = {
392200,
392209,
},
["横扫之风"] = {
392207,
},
["[DNT] Get Bone"] = {
392211,
392212,
},
["[DNT] Teleport Visuals"] = {
392213,
},
["诺库顿训练赛"] = {
392215,
},
["狮鹫之赐"] = {
392216,
},
["原始践踏"] = {
392222,
395378,
397086,
1292435,
1292437,
},
["[DNT] Fishing Rod Kill Credit"] = {
392231,
},
["[DNT] Carry Sack"] = {
392234,
},
["[DNT] Dracthyr Painting"] = {
392238,
},
["强风守护"] = {
392241,
},
["[DNT] Wave Plush"] = {
392242,
},
["宁静温泉滑翔器"] = {
392245,
393800,
},
["兽群思维"] = {
392248,
452157,
472358,
},
["[DNT] Get Plush"] = {
392249,
392251,
392252,
},
["祥和绽放"] = {
392256,
},
["撼地长靴"] = {
392258,
},
["Caught in Water Trap [DNT]"] = {
392259,
392266,
},
["荒野猎手"] = {
392271,
},
["强力旋转"] = {
392273,
392278,
},
["猎人的挚友"] = {
392275,
},
["寻找大家伙，取消"] = {
392276,
},
["守护巢穴"] = {
392277,
392292,
},
["穿过"] = {
392282,
392291,
},
["发现大家伙！"] = {
392286,
},
["蔓生绽放"] = {
392301,
},
["肥沃土壤"] = {
392315,
},
["Water Trap Visual [DNT]"] = {
392316,
},
["水流游泳"] = {
392321,
392596,
},
["灾变吸引"] = {
392324,
},
["新绿"] = {
392325,
},
["Water Beam [DNT]"] = {
392333,
},
["灾变重击"] = {
392340,
392376,
},
["[DNT] Read Book"] = {
392344,
},
["[DNT] Get Book"] = {
392345,
},
["Questline Sinfall Completer [DNT]"] = {
392346,
},
["[DNT] Have Book"] = {
392348,
},
["Dracthyr Wearing Sunglasses [DNT]"] = {
392350,
},
["[DNT] Paige Test appearance"] = {
392353,
},
["Kill Credit: Dragonriding [DNT]"] = {
392354,
},
["机甲战衣"] = {
392357,
392361,
},
["Kill Credit: Spear [DNT]"] = {
392358,
},
["已被消耗"] = {
392362,
},
["[DNT] Subscribed to Hyena Facts"] = {
392363,
},
["Storyteller Available [DNT]"] = {
392367,
},
["Heard: Sendrax Story [DNT]"] = {
392368,
},
["岩石分裂"] = {
392369,
392372,
},
["[DNT] Drakonid Magic Painting"] = {
392371,
},
["[DNT] Create Item - The Black Locus"] = {
392374,
},
["[DNT] Dracthyr Initial Login (Template Only)"] = {
392377,
},
["剜心冲击"] = {
392383,
392385,
392386,
392387,
},
["致命药剂"] = {
392384,
},
["火焰之喉"] = {
392394,
},
["雷霆颚咬"] = {
392395,
},
["巨龙群岛布料拾取"] = {
392396,
},
["狂风封印的法力胶囊"] = {
392421,
},
["甲虫猛刺"] = {
392411,
392412,
},
["甲虫冲锋"] = {
392413,
392414,
392416,
},
["寒冰层数"] = {
392417,
},
["减弱封印"] = {
392418,
},
["帮助哈亚布"] = {
392422,
392429,
},
["唤醒大地"] = {
403209,
},
["[DNT] Shield Equipped"] = {
392437,
},
["小鸭子"] = {
392439,
392441,
},
["皮革剥取"] = {
392440,
},
["山羊之怒"] = {
392442,
},
["鳞片剥取"] = {
392445,
},
["地势猛击"] = {
392449,
},
["愤怒顶撞"] = {
392455,
392458,
},
["啾啾！"] = {
392456,
},
["愤怒冲刺"] = {
392459,
392460,
392461,
392462,
392464,
},
["[DNT] Fear Self"] = {
392463,
},
["[DNT] Growlbossify Success"] = {
392468,
},
["设置诱饵"] = {
392470,
},
["Setting Bait Catch-Up [DNT]"] = {
392477,
392478,
392479,
},
["[DNT] Bow of Sartaq visual"] = {
392485,
},
["灵魂轰击"] = {
392492,
392497,
392512,
1221556,
1221558,
1236385,
},
["[DNT] Summon Bread"] = {
392494,
},
["[DNT] Throw Bread"] = {
392495,
},
["[DNT] Achievement Credit - Nesingwary 001"] = {
392501,
},
["喂小鸭子"] = {
392504,
},
["船在水上检测"] = {
392506,
},
["亡语者"] = {
392507,
},
["[DNT] Entrance Convo"] = {
392515,
},
["[DNT] Full Absorb Storm Damage"] = {
392516,
},
["吃饱的小鸭子"] = {
392517,
},
["[DNT]Grimrail Assault Skip Protection"] = {
392518,
},
["品茶"] = {
392520,
392702,
1270881,
},
["召唤巨龙爆发"] = {
392521,
},
["Decharge Essence [DNT]"] = {
392523,
},
["小龙蛙跳跃冲锋"] = {
392525,
},
["[DNT] Climbing Gear"] = {
392527,
392544,
392546,
392547,
392548,
392549,
392550,
392552,
392553,
392554,
392555,
392556,
405310,
405311,
405312,
405314,
420308,
420309,
420310,
420311,
446316,
448181,
453610,
457661,
1255543,
1255544,
1289612,
},
["成就计数器"] = {
392528,
},
["[DNT] Spear of Tolui visual"] = {
392532,
},
["Helping A Haab Cancel [DNT]"] = {
392534,
},
["[DNT] Shikzar Talked To"] = {
392535,
},
["悲愤交加"] = {
392538,
},
["[DNT] Find Bread (Quest)"] = {
392558,
},
["Count Harpooners (DNT)"] = {
392560,
},
["[DNT] War Axe of Berke visual"] = {
392567,
},
["熔火血脉"] = {
410643,
1306111,
},
["裂石飞跃"] = {
392579,
392582,
392583,
402899,
},
["[DNT] Lean with Tuskarr LAdle"] = {
392580,
},
["[DNT] Achievement Credit - Hunt Steps"] = {
392581,
},
["精华探测器"] = {
392584,
},
["[DNT] Kill Credit: Chest Event"] = {
392585,
},
["[DNT] Cobalt Assembly Achievement Tracker"] = {
392587,
},
["[DND] Great Shot"] = {
392591,
},
["[DNT] Achievement Credit - Complete Grand Hunt"] = {
392593,
400426,
},
["驶向伊斯卡拉"] = {
392595,
},
["置入旁路代码"] = {
392598,
},
["[DND] Legendary Shot"] = {
392600,
392602,
392605,
392606,
392607,
392608,
392609,
},
["Cosmetic Fire Nova with Battle Roar (DNT)"] = {
392610,
},
["[DNT] Stop Looping Anim Kit"] = {
392611,
},
["Dragonspawn Channel Omni 50%, Blue [DNT]"] = {
392617,
407862,
},
["享用佐餐点心"] = {
392618,
423222,
},
["享用果盘"] = {
392619,
423218,
},
["品酒"] = {
392620,
},
["Transport Duration [DNT]"] = {
392623,
392771,
393980,
395100,
397102,
},
["[DNT]Cancel Achievement Auras"] = {
392628,
},
["Greeter Flowers Off [DNT]"] = {
392630,
},
["Greeter Flowers On [DNT]"] = {
392632,
},
["等待粗犷龙鳞号"] = {
392634,
},
["[DNT] Dragonspawn Cooking"] = {
392637,
},
["灼烧伤口"] = {
392638,
},
["Wearing Hot Springs Sunglasses [DNT]"] = {
392639,
},
["Cosmetic Aura: Wind Swirl [DNT]"] = {
392644,
},
["Cosmetic Aura: Earth Swirl [DNT]"] = {
392645,
},
["Targeting Dummy [DNT]"] = {
392646,
},
["铭文专精研习"] = {
392652,
},
["制皮专精研习"] = {
392654,
},
["采矿专精研习"] = {
392655,
},
["毁灭之跃"] = {
392660,
},
["贾拉丁的战利品面具"] = {
392661,
},
["放飞希望风筝"] = {
392674,
392696,
392711,
392713,
392715,
392716,
392717,
392719,
392720,
392722,
},
["冰霜漩涡"] = {
392682,
},
["Kite Rope [DNT]"] = {
392683,
},
["[DNT]Breath of Life AI Aura"] = {
392689,
},
["Cracktooth's Trophies [DNT]"] = {
392691,
},
["野猪人骄傲"] = {
392692,
},
["Unique Creature Ping - 1 (DNT)"] = {
392694,
},
["空荡荡的灵魂牢笼"] = {
392697,
},
["[DNT] Frost Tomb Warning Aura"] = {
392705,
392723,
},
["Unique Creature Ping - 2 (DNT)"] = {
392706,
},
["[DNT] Dragonspawn Taking Notes"] = {
392710,
},
["瞌睡藤茶"] = {
392726,
},
["泡粟花茶"] = {
392727,
},
["斜切"] = {
392734,
404945,
},
["射箭"] = {
392740,
392741,
},
["治愈创伤"] = {
392743,
},
["Love Heart - Generic, Low [DNT]"] = {
392748,
},
["[DNT] Training Course Tracking"] = {
392751,
392753,
392756,
392853,
},
["起飞加速"] = {
392752,
392886,
401659,
},
["召唤腐朽图腾"] = {
392755,
},
["山羊跃袭"] = {
392762,
392764,
392765,
392766,
},
["Cancel Aura and Update Phase Shift"] = {
392769,
},
["等待抗争龙鳞号"] = {
392770,
},
["Cover: Gossip Option [DNT]"] = {
392775,
392805,
392809,
392813,
},
["残虐打击"] = {
392777,
},
["暴乱狂战士"] = {
392792,
392793,
},
["Unique Creature Ping - 3 (DNT)"] = {
392798,
},
["霍恩斯沃德的援助之舵"] = {
392799,
},
["Unique Creature Ping - 4 (DNT)"] = {
392801,
},
["局部噬雷者"] = {
392802,
},
["捣乱的山羊"] = {
392806,
392874,
},
["Disruptive Goat: Target Selector [DNT]"] = {
392807,
},
["Unique Creature Area Trigger (DNT)"] = {
392811,
},
["[DNT] Create Timed Item"] = {
392814,
},
["[DNT] Destroy Timed Item"] = {
392815,
},
["Unique Creature - Aura (DNT)"] = {
392818,
},
["鱼叉拖拽，熔岩"] = {
392822,
},
["Release Fish [DNT]"] = {
392823,
},
["尚壳可汗帮"] = {
392827,
},
["Interact  (Summon Trained Magamammoth )"] = {
392830,
392831,
392834,
},
["[DNT] Toy Spell Visual"] = {
392837,
},
["[DNT] Block Test Phys/Ranged"] = {
392839,
},
["[DNT] Block Test Phys/Magic"] = {
392840,
},
["饥饿噬咬"] = {
392841,
392855,
},
["[DNT] Block Test Phys+Fire/Magic"] = {
392842,
},
["[DNT] Block Test Phys+Fire/Ranged"] = {
392843,
},
["[DNT] Block Test Phys+Fire/Melee"] = {
392844,
},
["[DNT] Block Test Phsyical/Magic - No Defense"] = {
392849,
},
["[DNT] QA Test +5% Block Chance"] = {
392851,
},
["致命扑击"] = {
392854,
},
["召唤大家伙（寒冰蟹）"] = {
392861,
},
["[DNT] Cancel Conversation 1"] = {
392865,
},
["凶猛咩咩"] = {
392867,
},
["[DNT]Pull Centaur Interrupted"] = {
392872,
},
["Disruptive Goat Trigger [DNT]"] = {
392873,
},
["Pyrotechnics, Fire [DNT]"] = {
392875,
},
["[DND] Elemental Air Storm"] = {
392878,
},
["[DND] Elemental Earth Storm"] = {
392879,
},
["[DND] Elemental Fire Storm"] = {
392880,
},
["[DND] Elemental Water Storm"] = {
392881,
},
["Pyrotechnics, Storm [DNT]"] = {
392882,
},
["Bar Gossip Suppression [DNT]"] = {
392887,
},
["Channel: Blue Beam to Target [DNT]"] = {
392890,
},
["[DNT] Kul Tiras Tankard Cosmetic"] = {
392895,
},
["坚硬山脉"] = {
392896,
397185,
},
["Cosmetic Water Chain Restraint - Right (DNT)"] = {
392897,
},
["Cosmetic Water Chain Restraint - Left (DNT)"] = {
392898,
},
["生机蓬勃"] = {
392900,
},
["Channel: Spell Practice - Blue [DNT]"] = {
392901,
},
["[DNT]Stun Boss"] = {
392905,
408906,
},
["山脉之裔"] = {
392909,
393748,
},
["后发制人"] = {
392910,
},
["不屈精神"] = {
392911,
1256016,
},
["Lightning Shield Bunny [DNT]"] = {
392912,
},
["Goblin Trap Appearance [DNT]"] = {
392913,
},
["神圣洞察"] = {
392914,
},
["双重暴怒"] = {
392927,
},
["提里奥的虔诚"] = {
392928,
414720,
415299,
},
["Fire Storm Trigger (DNT)"] = {
392929,
},
["[DNT] OOB Visual"] = {
392930,
397750,
},
["崇圣"] = {
392938,
414411,
},
["Conversation Aura: Talk Only - upper body [DNT]"] = {
392942,
396209,
},
["投掷盐"] = {
392946,
392947,
},
["[DNT] Ping Slurpo to Spawn"] = {
392948,
},
["[DNT] Toss Salt"] = {
392949,
},
["无边救赎"] = {
392951,
},
["挑衅踢击"] = {
392957,
},
["强能灌注"] = {
392961,
},
["法术格挡"] = {
392966,
},
["[DNT] Timed Aura"] = {
392968,
},
["Hold Bowl of Meat [DNT]"] = {
392969,
},
["[DNT] Timed Aura - Check"] = {
392976,
},
["[DNT] Standing in Fishing Spot"] = {
392980,
},
["通天掌"] = {
392991,
393048,
},
["无声熔岩"] = {
392992,
},
["碧玉通途"] = {
392994,
},
["潮涌"] = {
393006,
393013,
393023,
393025,
393026,
},
["精通：星界召唤"] = {
393014,
},
["[DNT] Council Aggro 1"] = {
393016,
},
["[DNT] Council Aggro 2"] = {
393017,
},
["[DNT] Council Aggro 3"] = {
393018,
},
["强化圣疗术"] = {
393027,
},
["愤怒投掷"] = {
393029,
},
["强化神圣之盾"] = {
393030,
},
["静谧烈焰茶"] = {
393034,
},
["逆境搏力"] = {
393038,
393071,
},
["追天掌"] = {
393047,
405044,
},
["追天掌疲惫"] = {
393050,
},
["千噬水虎鱼"] = {
393059,
},
["天蓝刺皮鱼"] = {
393060,
},
["副翼海蛾鱼"] = {
393061,
},
["时光龙头鱼"] = {
393062,
},
["鳞腹鲭鱼"] = {
393063,
},
["岛鳍剑鱼"] = {
393064,
},
["淞鳍金枪鱼"] = {
393066,
},
["岩浆长尾鲨"] = {
393067,
},
["棱光跃鲑"] = {
393068,
},
["[DNT] Ride Minecart Ready"] = {
393069,
},
["New Class Order"] = {
393070,
},
["Misaligned [DNT]"] = {
393077,
393078,
},
["[DNT] Caravan 1 Kill Credit"] = {
393084,
},
["[DNT] Caravan 2 Kill Credit"] = {
393085,
},
["[DNT] Caravan 3 Kill Credit"] = {
393086,
},
["Complete Ley Line Crystal Cave Puzzle [DNT]"] = {
393090,
},
["[DNT] Drake Grotto WQ - 2 - Visual"] = {
393091,
},
["Twister Visual DNT"] = {
393092,
},
["Flex>Applaud[DNT]"] = {
393093,
},
["魔网重构"] = {
393094,
},
["Kiss>Kiss[DNT]"] = {
393095,
},
["Conversation Aura: Talk/Question/Flex/Laugh/Kiss [DNT]"] = {
393096,
},
["[DNT] Opening Aggro - Kadros - PAH"] = {
393097,
},
["禁忌诀要"] = {
393098,
393099,
},
["[DNT] Opening Aggro - Embar - PAH"] = {
393100,
},
["[DNT] Opening Aggro - Opalfang - PAH"] = {
393101,
},
["[DNT] Opening Aggro - Dathea - PAH"] = {
393102,
},
["Aligned [DNT]"] = {
393103,
},
["[DNT] Failure - Kadros - PAH"] = {
393104,
},
["[DNT] Failure - Embar - PAH"] = {
393106,
},
["[DNT] Failure - Opalfang - PAH"] = {
393109,
},
["[DNT] Failure - Dathea - PAH"] = {
393110,
},
["[DNT] Gender Swap"] = {
393111,
},
["Draenei Male Jewel Aura [DNT]"] = {
393113,
},
["强化炽热防御者"] = {
393114,
},
["大家伙管理者（被叉住！）（威胁降低）"] = {
393119,
407575,
},
["徘徊旋风"] = {
393204,
},
["[DNT] Expedition Backpack"] = {
393146,
},
["Centaur Sign Language: Continue On>No [DNT]"] = {
393147,
},
["Centaur Sign Language: Quest Accept>Quest Turn In [DNT]"] = {
393150,
},
["风暴花环"] = {
393151,
},
["Centaur Sign Language: Give Order>Salute [DNT]"] = {
393164,
},
["Centaur Sign Language: Present>AttackBow/Shout [DNT]"] = {
393165,
},
["Conversation Aura: Centaur Sign Language [DNT]"] = {
393166,
},
["DNT - Knowledge Purchase - Valdrakken Accord"] = {
393200,
},
["DNT - Knowledge Purchase - Dragonscale Expedition"] = {
393201,
},
["DNT - Knowledge Purchase - Iskaara Tuskarr"] = {
393202,
},
["DNT - Knowledge Purchase - Maruuk Centaur"] = {
393203,
},
["鱼叉射线测试"] = {
393205,
},
["雷霆爆裂"] = {
393206,
},
["元素疲惫"] = {
393208,
},
["携带欧胡纳的蛋"] = {
393210,
},
["开始迷离谷第7AB阶段任务"] = {
393216,
},
["Hellish Bleat [DNT]"] = {
393219,
},
["放置好蛋"] = {
393220,
},
["大家欢呼吧！"] = {
393223,
},
["[DNT] Drakonid Lifting"] = {
393247,
393257,
393260,
396871,
396878,
},
["复活邪恶的伙伴"] = {
393250,
},
["伊斯卡拉学徒"] = {
393254,
393255,
},
["指示学徒"] = {
393261,
},
["[DNT] Dracthyr Visage F Painting"] = {
393264,
},
["Happy Hornswog [DNT]"] = {
393269,
},
["[DNT] Eclipse Lake - WQ 01 - Ping - 3"] = {
393272,
},
["[DNT] Worldstate Event periodic"] = {
393275,
},
["[DNT] Instruct Apprentice - Override Button"] = {
393281,
},
["[DNT] Eclipse Lake - WQ 01 - Accept"] = {
393284,
},
["[DNT] Eclipse Lake - WQ 01 - Abandon/Complete"] = {
393286,
},
["卡丁的智慧"] = {
393294,
},
["烬锻统御者"] = {
393295,
},
["啜泣"] = {
393301,
},
["烈焰惩击"] = {
393312,
},
["焰锻根除者"] = {
393314,
},
["[DNT]Arctic Slam AI Aura"] = {
393316,
},
["收集的蛋"] = {
393317,
},
["Spineshell [DNT]"] = {
393318,
},
["Skullshell [DNT]"] = {
393319,
},
["Crustosteo's Skull Helmet [DNT]"] = {
393320,
},
["欧胡纳孵化"] = {
393322,
},
["[DNT] Tuskarr Apprentice Collecting"] = {
393323,
},
["诺库德冲锋"] = {
393324,
393325,
},
["Despawn Missiles (DNT)"] = {
393329,
},
["不屈侵袭"] = {
393334,
393348,
393358,
393407,
},
["崩解岩石"] = {
393336,
393350,
393351,
393362,
393386,
},
["[DNT] Eclipse Lake - WQ 01 - Ping - 4"] = {
393338,
},
["[DNT] Eclipse Lake - WQ 01 - Ping - 5"] = {
393342,
},
["赛道调试"] = {
393343,
},
["在场景战役区域内"] = {
393349,
},
["[DNT] Jump to Pedestal"] = {
393354,
},
["宁静之魂"] = {
393357,
},
["[DNT] Aura: In Area Trigger"] = {
393360,
397328,
397344,
},
["裂地吐息"] = {
393367,
},
["扰动协议"] = {
393368,
},
["塞纳留斯的指引"] = {
393371,
393381,
393418,
},
["营养进食充分"] = {
393372,
},
["Kill Credit: Rostrum [DNT]"] = {
393376,
},
["Checking If Player is on Rostrum: Periodic [DNT]"] = {
393377,
},
["Checking If Player is on Rostrum [DNT]"] = {
393378,
},
["[DNT] Get on the Pedestal or so help me"] = {
393383,
},
["Tracking Quest for Naming Whelp 01"] = {
393388,
},
["Tracking Quest for Naming Whelp 02"] = {
393389,
},
["Tracking Quest for Naming Whelp 03"] = {
393391,
},
["Tracking Quest for Naming Whelp 04"] = {
393392,
},
["Tracking Quest for Naming Whelp 05"] = {
393393,
},
["Cancel Convo [DNT]"] = {
393401,
408236,
408352,
408353,
408354,
408360,
408361,
408455,
409078,
409082,
409084,
409097,
409098,
409100,
409101,
409103,
409104,
409105,
409106,
409107,
409108,
409113,
409114,
409115,
420032,
424380,
425504,
429383,
429388,
432191,
432193,
432195,
432197,
432207,
432208,
432209,
432210,
432211,
432212,
432213,
432214,
432215,
444289,
445534,
449399,
1217822,
1217824,
1217830,
1220585,
1221664,
1222998,
1255840,
1255911,
1320961,
1320962,
1326848,
},
["Aura Periodic Talk>Talk (STRINGID target) [DNT]"] = {
393402,
422473,
},
["龙银护盾"] = {
393404,
},
["强风冲刺"] = {
393412,
},
["风之舞"] = {
393413,
414132,
432180,
432181,
},
["龙银大斧"] = {
393416,
},
["[DNT] Ping Crystalspine Winner"] = {
393424,
},
["掠袭之爪"] = {
393427,
},
["[DNT] Ping Crystalspine Winner's pet"] = {
393428,
},
["Crow's Nest [DNT]"] = {
393445,
393473,
},
["On Rugged Dragonscale [DNT]"] = {
393447,
},
["瞭望台志愿者"] = {
393450,
393474,
},
["熔火喷吐"] = {
395080,
395082,
395084,
395094,
},
["雷锻掠夺者"] = {
393459,
},
["缴械（视觉）"] = {
393461,
},
["竞速时间公告"] = {
393462,
393529,
},
["狂野复仇"] = {
393465,
},
["Don't Fight Me [DNT]"] = {
393466,
},
["蛮力推撞"] = {
393476,
393478,
1266275,
1266286,
},
["On Defiant Dragonscale [DNT]"] = {
393479,
},
["绝命地带"] = {
393480,
459919,
1232952,
},
["逆转陷阱"] = {
393508,
},
["[DNT] Whelpling Conditional Name Override"] = {
393509,
393664,
393732,
393736,
393737,
},
["倾泻熔火"] = {
393510,
393526,
},
["无常虚妄"] = {
393515,
393516,
},
["Event if Q03a/b Both Done [DNT]"] = {
393517,
394039,
},
["炙热践踏"] = {
393521,
393522,
393524,
393525,
},
["腐烂陷阱"] = {
393527,
393545,
},
["Channel: Carry Bookstack Upper [DNT]"] = {
393530,
},
["空气冻结"] = {
393531,
},
["[DNT] Scalewatch Caverns - WQ 01 - Kill Credit"] = {
393534,
},
["熔岩投掷"] = {
393538,
393540,
393542,
393543,
393554,
410641,
},
["10.0音效"] = {
393541,
},
["强风横扫"] = {
393547,
},
["闪电链吐息"] = {
393556,
393564,
},
["烬齑灼烧者"] = {
393573,
393576,
},
["大师之锤"] = {
393853,
396958,
},
["尖角横扫"] = {
393584,
},
["商人物品消失"] = {
393591,
},
["排出能量"] = {
393599,
},
["召唤破碎的能量核心"] = {
393600,
},
["山丘之矛"] = {
393615,
393616,
393619,
},
["外观 - 读书，站立"] = {
393603,
},
["[DNT] Scalewatch Caverns - WQ 01 - Take Key"] = {
393625,
},
["死亡骑士邪恶职业套装四件套"] = {
394896,
},
["山崩地裂"] = {
393667,
393669,
393671,
393676,
393680,
393694,
},
["裂解碎片"] = {
1236704,
1236713,
},
["战士武器套装四件套"] = {
393706,
},
["铁矛穿心"] = {
393718,
},
["强风俯冲"] = {
393772,
393773,
},
["Dracthyr: Azure Strike [DNT]"] = {
393733,
},
["灼热重锤"] = {
393735,
393739,
},
["Ping Fish [DNT]"] = {
393738,
},
["Dracthyr: Pyre (Impact) [DNT]"] = {
393740,
},
["Dracthyr: Pyre [DNT]"] = {
393741,
},
["无力的花朵"] = {
393744,
393750,
},
["Dracthyr: (TimeSpiral>ObsidianScales) [DNT]"] = {
393745,
},
["Sparring Aura: AzureStrike/Pyre/TimeSpiral/ObsidianScales [DNT]"] = {
393746,
},
["蒸汽喷口"] = {
1286890,
1286892,
1286893,
1286894,
1292271,
1294231,
1294232,
},
["完全修理"] = {
393757,
},
["Event if Expansion Live [DNT]"] = {
393770,
},
["冒险模式"] = {
393788,
},
["匠械：弧光体征矫正器"] = {
393796,
},
["激活防御系统"] = {
393798,
},
["[DNT] Coulisa Flavor - Entrance"] = {
393805,
},
["大地洪流"] = {
393806,
},
["Water Spout (DNT)"] = {
393814,
},
["侦察协议"] = {
393816,
},
["硬化碎片"] = {
393817,
},
["尖角挥击"] = {
393820,
},
["Putting on Hot Springs Sunglasses [DNT]"] = {
393821,
},
["内心冲突"] = {
393822,
},
["弧光体征矫正器重新充能"] = {
393829,
},
["熔火挥砍"] = {
393842,
},
["卡拉希折翼者"] = {
394390,
},
["阿什卡兹之怒"] = {
393840,
393841,
},
["[DNT] Area Trigger - Flavor Conversation A"] = {
393844,
393845,
},
["[DNT] Area Trigger - Flavor Conversation B"] = {
393846,
393847,
},
["[DNT] Area Trigger - Flavor Conversation C"] = {
393848,
393849,
},
["[DNT] Area Trigger - Flavor Conversation D"] = {
393850,
393851,
},
["[DNT] Blind Visual"] = {
393852,
},
["Titan Jump Pad Disabled"] = {
393854,
},
["Water Elemental Stomp (DNT)"] = {
393857,
},
["Water Elemental Stomp - Jump Land (DNT)"] = {
393858,
},
["[DNT]Liang Test"] = {
393860,
},
["Titan Jump Pad - Earth to Fire"] = {
393863,
},
["利齿陷阱"] = {
393864,
393865,
393867,
},
["黑曜鳞片宝珠"] = {
393893,
393896,
},
["[DNT] Ruby Gardener - Cosmetic"] = {
393871,
394107,
394397,
},
["Pick Renown Breadcrumb Quest Giver [DNT]"] = {
393872,
},
["Through the Nether (DNT)"] = {
393873,
},
["翡翠岛半人马游行"] = {
393874,
},
["Summon Reverse Polymorphic Rune [DNT]"] = {
393875,
},
["[DNT] Ruby Gardener - Digging Action"] = {
393877,
393878,
},
["横扫烈焰"] = {
393880,
393881,
},
["Titan Jump Pad - Fire to Earth"] = {
393883,
},
["Zeldis Flung [DNT]"] = {
393885,
},
["绝望燃烧"] = {
393886,
},
["Titan Jump Pad - Earth to Frost"] = {
393887,
},
["Titan Jump Pad - Frost to Earth"] = {
393889,
},
["翻牌伤害"] = {
393891,
},
["通往碧蓝魔馆首领01的传送门"] = {
393902,
},
["[DNT] All Whelpling Conditional Name Override"] = {
393904,
},
["泰坦裂片"] = {
393909,
393911,
},
["Create Item [DNT]"] = {
393913,
459395,
461907,
464517,
464948,
468983,
469254,
471461,
471462,
471464,
471466,
1214510,
1219069,
1219109,
1235536,
1236297,
1236567,
1240487,
1240489,
1262031,
},
["[DNT]Molten Slash AI Aura"] = {
393916,
},
["战争命令"] = {
393933,
},
["织星者"] = {
393940,
},
["星辰轰鸣"] = {
393954,
},
["阑珊暮光"] = {
393956,
393957,
},
["[DNT] Drakonid Sitting/Reading - Left Hand"] = {
393975,
},
["Slyvern Mount Bought [DNT]"] = {
393976,
},
["流沙逝去"] = {
393978,
},
["[DNT]Stealth"] = {
393986,
393990,
393996,
394105,
},
["[DNT] Hold Bomb"] = {
393992,
},
["正在塑造皮革服饰"] = {
394001,
},
["疯狂火花"] = {
394003,
},
["[DNT] Delayed Conditional Name"] = {
394004,
394020,
},
["栽培者的制服"] = {
394005,
},
["滚石矿工装备"] = {
394006,
},
["工业级展示"] = {
394007,
},
["美人的护符"] = {
394008,
},
["钓取关注"] = {
394009,
1303610,
},
["屠戮装束"] = {
394011,
},
["滑翔伞载具"] = {
394012,
},
["闪耀之眼"] = {
394015,
},
["艺术家的旧衣服"] = {
394016,
},
["强化暗影技巧"] = {
394023,
},
["[DNT] Throw Bomb"] = {
394024,
},
["[DNT] Drop Bomb"] = {
394025,
},
["向后拉"] = {
394034,
},
["有趣的发现"] = {
394040,
394042,
},
["[DNT] Scalewatch Caverns - WQ 01 - Give Key"] = {
394051,
},
["DNT - Iskaara Tuskarr - Rank 02 Unlock Quest"] = {
394052,
},
["巨龙群岛觅踪者"] = {
394053,
394077,
},
["飞流祝福"] = {
394054,
},
["先锋决心"] = {
394056,
},
["DNT - Iskaara Tuskarr - Rank 15 Unlock Quest"] = {
394057,
},
["解剖学知识"] = {
394059,
},
["蜜蜂钉刺"] = {
394060,
},
["梦境住民"] = {
394065,
},
["DNT - Valdrakken Accord - Rank 02 Unlock Quest"] = {
394071,
},
["[DNT] Garden Flavor - B"] = {
394075,
},
["硬直"] = {
394078,
394857,
395063,
397824,
},
["[DNT] Flappucino Aura"] = {
394091,
},
["等待年老的贝菲尔"] = {
394092,
},
["风中之尘"] = {
394093,
},
["[DNT] Garden Flavor"] = {
394096,
},
["[DNT] Garden Flavor - A"] = {
394097,
},
["[DNT] Garden Flavor - C"] = {
394098,
},
["[DNT] Garden Flavor - D"] = {
394100,
},
["气流冲锋"] = {
394368,
394687,
},
["[DNT] Flappuccino Spell Aura"] = {
394117,
},
["Event (DNT)"] = {
394118,
396057,
},
["Carrying Flowers [DNT]"] = {
394134,
},
["Holding Jar [DNT]"] = {
394135,
},
["熔炉喷发"] = {
394141,
},
["Heard [DNT]"] = {
394143,
394145,
394146,
394147,
394148,
394149,
},
["[DNT] Blazebound"] = {
394151,
},
["接受区域"] = {
394163,
},
["[DNT] Gelikyr Kids Flavor Convos"] = {
394169,
},
["要害打击"] = {
394173,
},
["青纹布纺织"] = {
394176,
394177,
394178,
},
["[DNT] Pick Hooves"] = {
394179,
},
["织时"] = {
394180,
394181,
394182,
},
["育幼所精酿啤酒"] = {
394184,
394185,
394196,
},
["符文宁铁棒"] = {
394189,
},
["佩斯卡的保护"] = {
394202,
},
["飞流祝福恢复术"] = {
394204,
},
["提赛格的坚韧"] = {
394205,
},
["[DNT] Pickaxe Attack 1h Snow Poof"] = {
394206,
},
["放置增殖的幼苗"] = {
394231,
394236,
394247,
394248,
394249,
394250,
394251,
394252,
},
["残忍灵感"] = {
394215,
},
["[DNT] Gelikyr Flavor - Self Ping"] = {
394241,
},
["[DNT] Dracthyr Evoker Login RTC (Post-Movie) Room 01"] = {
394245,
},
["残忍顿悟"] = {
394253,
},
["钴蓝凶手"] = {
394258,
394259,
},
["投掷捕蟹笼"] = {
394261,
394266,
394270,
},
["灭世者的愤怒"] = {
394268,
},
["[DNT] Ensnaring Trap"] = {
394271,
},
["站姿魔像"] = {
394274,
},
["[DNT] Dracthyr Evoker Login RTC (Post-Movie) Room 02"] = {
394279,
},
["[DNT] Dracthyr Evoker Login RTC (Post-Movie) Room 03"] = {
394281,
},
["[DNT] Dracthyr Evoker Login RTC (Post-Movie) Room 04"] = {
394282,
},
["[DNT] Dracthyr Evoker Login RTC (Post-Movie) Room 05"] = {
394283,
},
["流水之刺"] = {
394288,
},
["被德格勒格勒什标记"] = {
394291,
},
["Bubbled [DNT]"] = {
394297,
406721,
},
["致命指令"] = {
394298,
},
["痛苦统帅的回忆"] = {
394304,
394305,
},
["不动如山"] = {
394307,
},
["迅捷死亡"] = {
394309,
},
["斗志昂扬"] = {
394311,
},
["人肉战车"] = {
394312,
394313,
},
["隐秘诡计"] = {
394320,
},
["狡诈计谋"] = {
394321,
},
["熹微光芒"] = {
394335,
},
["盐晶尖刺"] = {
394336,
},
["寒霜之爪"] = {
394355,
},
["[DNT] Alvin the Anvil is, in fact, an Anvil"] = {
394363,
394364,
},
["觅迹寻踪"] = {
394366,
},
["箭无虚发"] = {
394371,
},
["[DNT] Eating Dragonfruit"] = {
394372,
},
["还是那么时尚！"] = {
394379,
},
["Zeldis Sunglasses stolen [DNT]"] = {
394387,
},
["狂野弹幕"] = {
394388,
},
["[DNT] Taivan has Stopped Self Version"] = {
394389,
},
["[DNT] Hold Watering Can"] = {
394396,
},
["无限潜能"] = {
394402,
},
["次级乘客覆盖"] = {
394407,
},
["放手"] = {
394408,
},
["摘星揽月"] = {
394412,
},
["饥饿狂怒"] = {
394413,
1221133,
},
["浩瀚之触"] = {
394414,
394451,
450356,
450360,
},
["被浇水了！"] = {
394424,
},
["稳定烈焰"] = {
394427,
394482,
},
["狂野诺库德之怒"] = {
394429,
},
["[DNT] Ping Gerithus"] = {
394445,
},
["巢穴守护者的屏障"] = {
394456,
},
["巨龙魔符共鸣"] = {
394458,
394515,
394517,
394518,
394521,
394522,
394523,
394526,
394529,
394537,
394538,
394539,
394541,
394542,
394543,
394545,
394546,
394547,
394548,
394551,
394553,
394554,
394555,
394556,
394557,
394592,
394594,
394600,
394601,
394605,
394611,
394612,
394626,
394627,
394629,
394630,
394631,
394632,
394633,
394634,
394635,
394636,
394637,
394638,
394650,
394655,
394656,
394657,
403266,
403310,
403312,
403314,
403316,
403322,
403324,
403328,
404998,
405023,
405026,
405027,
405031,
405033,
405034,
405037,
425984,
425985,
425987,
425988,
425989,
425990,
425991,
425993,
},
["受到冰霜和火焰的激励"] = {
394460,
},
["受到火焰和大地的激励"] = {
394461,
},
["受到冰霜和大地的激励"] = {
394462,
},
["Life Pools Landing Timeline Scene Cancel [DNT]"] = {
394481,
},
["Review Box Used [DNT]"] = {
394484,
},
["咆哮狂风"] = {
454948,
},
["不是你要找的船"] = {
394490,
394491,
},
["迸发践踏"] = {
394508,
},
["熔火剧变"] = {
394496,
394499,
394502,
394503,
},
["时间扭曲者"] = {
394544,
},
["荧光之力"] = {
394550,
},
["茁壮生命之血"] = {
394559,
394570,
},
["临界成长"] = {
394565,
},
["勃发生命之血"] = {
394571,
},
["冰冷怒意"] = {
394573,
},
["反转"] = {
396011,
},
["[DNT] Sit + Eat Cooked Meat"] = {
394586,
394587,
},
["保持冷静"] = {
394588,
394590,
394596,
},
["狂暴弹幕"] = {
394604,
394606,
},
["圣光编织"] = {
394609,
},
["Sunglasses stolen slime pulse [DNT]"] = {
394613,
},
["Zeldis Ooze found [DNT]"] = {
394617,
},
["逝水年华项环"] = {
394621,
},
["宽恕之盾"] = {
394624,
},
["迅捷冲锋"] = {
394639,
},
["无情穿刺"] = {
394647,
},
["震能积聚"] = {
394651,
},
["油腻肠道疾病"] = {
394658,
},
["Force: Return to Deck [DNT]"] = {
394661,
394739,
},
["排出粘液"] = {
394663,
394690,
},
["元素精通"] = {
394670,
},
["Force: Teleport to Docks [DNT]"] = {
394671,
394742,
398440,
},
["元素漩涡"] = {
394677,
},
["[DNT] Inside The Tower"] = {
394678,
},
["混乱漩涡"] = {
394679,
},
["Storm Announcement [DNT]"] = {
394695,
},
["圣光之盟"] = {
394714,
394715,
},
["偏转之光"] = {
394727,
},
["专注祷告"] = {
394729,
},
["图腾灵感"] = {
394733,
},
["Raszageth Convo (DNT)"] = {
394740,
},
["Showdown (DNT)"] = {
394741,
},
["Messy Eating [DNT]"] = {
394744,
},
["短暂出行"] = {
394754,
},
["卡德加的仆从"] = {
394759,
},
["卡雷苟斯的援助"] = {
394760,
396403,
},
["无骑乘光环"] = {
394761,
400539,
},
["流体爆裂"] = {
394762,
},
["反手挥砍"] = {
394763,
},
["[DNT] Move Boss to Cosmetic Phase"] = {
394772,
},
["灼热流星"] = {
394776,
},
["行酒谣"] = {
394797,
},
["炙热咆哮"] = {
396610,
},
["[DNT] Cancel Primalist RP"] = {
394830,
},
["生活就是要刺激！"] = {
394831,
},
["魔符通知"] = {
394835,
},
["Kill Credit: Hunt Complete"] = {
394836,
},
["不稳定的土元素"] = {
394847,
},
["化脓伤口"] = {
394845,
},
["Maddened By Storm [DNT]"] = {
394850,
},
["Kill Credit: Dragonbane Keep Complete"] = {
394851,
},
["首领击败加成"] = {
394852,
395044,
395046,
395047,
395048,
},
["不稳定的风暴"] = {
394866,
396821,
},
["青铜飞扑"] = {
394861,
},
["稳定冰霜"] = {
394870,
394874,
},
["Kill Credit: Feast Complete"] = {
394877,
},
["稳定大地"] = {
394878,
394880,
},
["恶意追击"] = {
394879,
},
["稳定风暴"] = {
394881,
394883,
},
["Kalendormu Ping"] = {
394882,
394945,
},
["碎裂冲锋"] = {
394887,
394891,
394897,
394901,
394905,
394907,
394911,
396922,
},
["残暴投机者"] = {
394888,
},
["跳过黑曜堡垒"] = {
394889,
},
["Phase: NEVER [DNT]"] = {
394892,
},
["烈焰轻棍"] = {
394893,
},
["磨砺之刃"] = {
394894,
},
["主宰冲锋"] = {
394895,
394900,
},
["Old Gods! [DNT]"] = {
394913,
},
["Reserve Shard: Transport (Horde) [DNT]"] = {
394915,
},
["[DNT] Searing Meat"] = {
394916,
},
["Reserve Shard: Transport (Alliance) [DNT]"] = {
394919,
},
["造物之光"] = {
395998,
},
["天堂宿敌"] = {
397118,
397119,
397478,
},
["舞影成双"] = {
394930,
},
["蹈厉奋发"] = {
394931,
},
["Eye of the Storm VFX"] = {
394939,
},
["[DNT] Homeward Hound Vehicle Safety"] = {
394955,
},
["Dracthyr Stylish Hat [DNT]"] = {
394957,
},
["腐朽灵魂"] = {
394958,
},
["[DNT] Earth Dissolve In"] = {
394960,
413400,
},
["[DNT] Frost Dissolve In"] = {
394962,
},
["黑暗遐想"] = {
394963,
},
["惊愕钟乳石"] = {
394989,
},
["轻巧毒刃"] = {
394983,
},
["Piercing Whispers [DNT]"] = {
394990,
},
["Observing Whispers [DNT]"] = {
394991,
},
["Maddening Whispers [DNT]"] = {
394992,
},
["[DNT] Update Player Phase/Auras After 14 Sec"] = {
395000,
},
["[DNT] Transport: Create Area Trigger"] = {
395002,
},
["精湛终结"] = {
395003,
},
["[DNT] Bud Check"] = {
395011,
},
["[DNT] Flying Aggro Trigger"] = {
395030,
},
["[DNT] Flyer Enters Combat - Land Near Target"] = {
395031,
452248,
},
["[DNT] Scene 02 - Conversation"] = {
395033,
},
["[DNT] Ready Dragon"] = {
395034,
},
["[DNT] Not Ready"] = {
395036,
},
["[DNT] Force to Summon Dragon"] = {
395038,
},
["吓跑"] = {
395049,
},
["冰凌酿喷雾"] = {
395050,
},
["Keep Icicle Brew Handy [DND]"] = {
395051,
},
["Channel: Earth to Target (Stunned) (Between Hands) [DNT]"] = {
395053,
},
["熔岩火焰"] = {
395054,
},
["[DNT] Conversation Aura"] = {
395055,
1303305,
},
["致盲黑曜石"] = {
395058,
},
["[DNT] Granyth Energy Drain"] = {
395070,
},
["conversation test [DNT]"] = {
395071,
},
["[DNT] Tuskarr Holding Lantern"] = {
395075,
},
["[DNT]Corrupt Soul"] = {
395083,
},
["[DNT] Khadgar Ready State"] = {
395089,
},
["雏龙"] = {
395095,
},
["等待失落的阿威罗"] = {
395098,
},
["优惠猎手"] = {
395099,
},
["唯一彩带"] = {
395103,
395104,
395105,
395106,
395107,
},
["熔岩下颚"] = {
395112,
},
["Can Have Fallingwater Blessing Outside Misty Vale [DNT]"] = {
395120,
},
["DNT - Iskaara Tuskarr - Rank 03 Unlock Quest"] = {
395138,
},
["DNT - Iskaara Tuskarr - Rank 04 Unlock Quest"] = {
395139,
397062,
},
["DNT - Iskaara Tuskarr - Rank 06 Unlock Quest"] = {
395140,
},
["DNT - Iskaara Tuskarr - Rank 07 Unlock Quest"] = {
395141,
},
["DNT - Iskaara Tuskarr - Rank 09 Unlock Quest"] = {
395142,
},
["DNT - Iskaara Tuskarr - Rank 10 Unlock Quest"] = {
395143,
},
["DNT - Iskaara Tuskarr - Rank 11 Unlock Quest"] = {
395144,
397064,
},
["DNT - Iskaara Tuskarr - Rank 12 Unlock Quest"] = {
395145,
},
["DNT - Iskaara Tuskarr - Rank 13 Unlock Quest"] = {
395146,
},
["DNT - Iskaara Tuskarr - Rank 16 Unlock Quest"] = {
395147,
},
["黑檀之力"] = {
411349,
},
["无瑕的龙蛙财宝囊"] = {
395155,
},
["沉重的龙蛙财宝囊"] = {
395156,
},
["吸盘猛击！"] = {
395161,
},
["始祖震波"] = {
395165,
},
["Cancel Pulling Weeds [DNT]"] = {
395170,
},
["Wearing Several Hot Springs Lei [DNT]"] = {
395171,
},
["燃烧之钳"] = {
395173,
},
["Display Campaign (DNT)"] = {
395176,
},
["龙鳞探险队名望"] = {
395181,
},
["肆意放纵"] = {
395183,
396749,
},
["暴风骤雨"] = {
395203,
395204,
},
["瓦德拉肯联军名望"] = {
395209,
},
["鲁莽流血"] = {
395212,
},
["[DNT] Trapped Warden Cosmetic"] = {
395218,
},
["In Upper Seat of the Aspects [DNT]"] = {
395219,
},
["粉碎烈焰"] = {
395226,
395228,
},
["商人刷新"] = {
395223,
},
["[DNT] Kill Credit: Watched SotA IGC"] = {
395229,
},
["Tuskarr Weapon Ready [DNT]"] = {
395230,
},
["[DNT] Colossal Causality - Death Cosmetic"] = {
395232,
},
["[DNT] Bloodelf hurt"] = {
395233,
1257109,
},
["苍翠箭"] = {
395244,
},
["Check Threat List for Wranglers [DNT]"] = {
395251,
},
["风之赋能"] = {
395264,
},
["虹彩矿石"] = {
395269,
},
["风暴强度"] = {
395272,
395341,
},
["梦境花"] = {
395275,
},
["[DNT] Player Storm Buff"] = {
395280,
},
["好奇之皮"] = {
395282,
},
["传送门效果：瓦德拉肯"] = {
395287,
},
["Explorers Wagon Light Load [DNT]"] = {
395294,
},
["碧蓝灾祸"] = {
395302,
395309,
395310,
395312,
395314,
395334,
395337,
395338,
395339,
},
["Fishing [DNT]"] = {
395305,
397439,
},
["[DNT] Water Channel"] = {
395307,
},
["Area Trigger: Turn In (Circle + Arrow) [DNT]"] = {
395308,
451468,
466549,
1256034,
1259642,
},
["[DNT] RP Bed Jump"] = {
395320,
},
["Remove Visible Aura [DNT]"] = {
395344,
},
["破碎生灵"] = {
395351,
},
["Channel: Show-Off (Multiple Elements) [DNT]"] = {
395357,
},
["马鲁克半人马名望"] = {
395358,
},
["获救的海象人"] = {
395360,
},
["[DNT] Drop Toy"] = {
395365,
},
["往复防御者"] = {
395368,
395370,
},
["Boss Emote to Wranglers [DNT]"] = {
395371,
},
["保护弗林"] = {
395373,
},
["末日涡流"] = {
395385,
395386,
395387,
},
["吐息预施法"] = {
395403,
},
["[DNT] Destroyer Death Ping"] = {
395405,
},
["被囚禁的伊律迪孔"] = {
395409,
},
["[DNT] Destroyer Spawn Ping"] = {
395410,
},
["被囚禁的威拉诺兹"] = {
395411,
},
["碧火烙"] = {
395413,
395414,
},
["接触医学"] = {
395416,
395428,
},
["强化冲动"] = {
395422,
395424,
},
["侠盗猛犸骑手"] = {
405751,
405752,
405759,
},
["[DNT] Cancel Trouble with Taivan Auras"] = {
395430,
},
["枪鱼靴"] = {
395436,
},
["枪鱼靴爆炸"] = {
395438,
},
["[DNT] Gunfish Boots - Override Button"] = {
395441,
},
["[DNT] Obtain Primal Bear Cub"] = {
395443,
},
["灵魂咒符"] = {
395446,
},
["拦截者"] = {
395452,
1300582,
},
["DNT - Dragonscale Expedition - Rank 06 Unlock Quest"] = {
395455,
},
["DNT - Dragonscale Expedition - Rank 08 Unlock Quest"] = {
395456,
},
["Quest Highlight Control [DNT]"] = {
395462,
},
["升流冲击"] = {
395464,
},
["钳制"] = {
395466,
395482,
},
["封印"] = {
395479,
395484,
395494,
395500,
473270,
},
["无情狂风"] = {
395491,
},
["狂野闪电"] = {
474019,
},
["搅刃"] = {
395499,
},
["[DNT] Back to the Seat of the Aspects"] = {
395502,
},
["时光箭矢"] = {
395506,
},
["噬雷之龙"] = {
395887,
395889,
},
["活体地狱火"] = {
395553,
},
["[DNT] Cosmetic Spawn State"] = {
395566,
},
["[DNT] Generic - 10s Fear"] = {
395582,
},
["伊斯卡拉海象人名望"] = {
395584,
},
["[DNT]Hunting Party - Zone 1 - Aura - Timer"] = {
395596,
},
["[DNT] Rocdrop Ping"] = {
395604,
},
["胖固虫尖啸"] = {
395606,
},
["冻结锁闭"] = {
395608,
},
["蓝羽盟友"] = {
395622,
395623,
},
["膨胀蜗牛"] = {
395626,
395632,
},
["[DNT] Send Event: Personal Clones"] = {
395631,
},
["[DNT] Card - Self (YGR)"] = {
395633,
},
["Horrific Conjuration [DNT]"] = {
395634,
},
["Scene [dnt]"] = {
395635,
},
["[DNT]Hunting Party - Zone 2 - Aura - Timer"] = {
395636,
},
["[DNT]Hunting Party - Zone 3 - Aura - Timer"] = {
395637,
},
["[DNT]Hunting Party - Zone 4 - Aura - Timer"] = {
395638,
},
["恐怖密召"] = {
395643,
395645,
},
["丢下球"] = {
395657,
},
["[DNT] Spawn State"] = {
395664,
},
["[DNT] Active State"] = {
395672,
430425,
},
["Dummy Aura Spawn [DNT]"] = {
395673,
398822,
399936,
},
["准备作战"] = {
395675,
},
["Testing [DNT]"] = {
395682,
400609,
},
["活化大地核心"] = {
395684,
},
["惊慌噬咬"] = {
395695,
},
["巨龙群岛碾碎"] = {
395696,
},
["异彩鳞皮"] = {
395700,
409555,
},
["致密之皮"] = {
395706,
},
["原始升腾"] = {
395707,
395783,
},
["投币"] = {
395716,
},
["已选择暗影界"] = {
395719,
397733,
},
["放置玩具01 T1"] = {
395720,
},
["玩具 - 生成"] = {
395723,
},
["获得奖品 - 玩具01"] = {
395726,
},
["传送：奥特兰克山谷"] = {
395727,
},
["Anim Replacement Set"] = {
395732,
},
["Explorer Cat Hat [DNT]"] = {
395738,
},
["被干扰"] = {
395751,
},
["修补匠"] = {
395769,
462835,
464961,
464963,
1250967,
1251644,
},
["寒冰丢鱼"] = {
395782,
},
["In Fishing Hole: Over Water [DNT]"] = {
395785,
},
["红玉新生法池"] = {
395786,
},
["[DNT]RP Player Range Check Area Trigger"] = {
395788,
},
["管状冲浪板"] = {
395789,
},
["传送：霜狼要塞"] = {
395790,
},
["多瘤冲浪板"] = {
395791,
},
["萨尔的炉石"] = {
398099,
},
["遭劫！"] = {
395794,
395858,
},
["被埋葬"] = {
395798,
},
["Channel: Hold Surfboard Overhead (Kid) [DNT]"] = {
395801,
},
["启动玩家选择"] = {
395806,
419532,
},
["勘探员的风霜兜帽"] = {
395807,
},
["Channel: Hold Surfboard On Side [DNT]"] = {
395808,
},
["勘探员的风霜腰布"] = {
395809,
},
["勘探员的风霜手套"] = {
395813,
},
["勘探员的风霜长裤"] = {
395814,
},
["勘探员的风霜护肩"] = {
395815,
},
["不死怒火"] = {
395819,
},
["[DNT] Contribution Made (10)"] = {
395823,
},
["锯齿割伤"] = {
395824,
395832,
},
["与玩具交互时（限制）"] = {
395825,
},
["撕裂穿刺"] = {
395827,
},
["欧恩哈拉之吻"] = {
395830,
},
["开拓者的硬化罩帽"] = {
395839,
},
["Channel: Surfboard On Back [DNT]"] = {
395840,
},
["开拓者的硬化腰链"] = {
395844,
},
["开拓者的硬化之握"] = {
395845,
},
["开拓者的硬化护腿"] = {
395847,
},
["开拓者的硬化尖刺"] = {
395851,
},
["粘性鞭笞"] = {
395855,
},
["先锋的练习腰带"] = {
395863,
},
["先锋的练习罩帽"] = {
395864,
},
["先锋的练习手套"] = {
395865,
},
["制造触发器"] = {
395866,
},
["先锋的练习裹腿"] = {
395867,
},
["先锋的练习护肩"] = {
395868,
},
["端详"] = {
395870,
410189,
},
["Wakeboarding Rope [DNT]"] = {
395876,
},
["[DNT] Spirit of Thunder Ridge Wisp Visual"] = {
395877,
},
["探险者的专家级护手"] = {
395879,
},
["探险者的专家级护肩"] = {
395880,
},
["探险者的专家级护胫"] = {
395881,
},
["探险者的专家级头盔"] = {
395883,
},
["探险者的板甲护胸"] = {
395886,
},
["[DNT] Hornswog Chorus Event Timer - Sound Only"] = {
395891,
},
["基岩喷发"] = {
395896,
398067,
},
["稳固脚部"] = {
395900,
},
["[DNT] Restrict Player Targeting"] = {
395901,
},
["寒冰脚步"] = {
395902,
395903,
},
["觉醒空气"] = {
395932,
},
["Auto-Grant Talent [DNT]"] = {
395933,
395945,
},
["召唤通灵图腾"] = {
395934,
},
["切裂横扫"] = {
395942,
},
["压制光环"] = {
395944,
},
["溃烂爆发"] = {
395947,
},
["[DNT] Tuskarr Kid Wear Sunglasses"] = {
395958,
},
["觉醒大地"] = {
395960,
},
["[DNT] Cancel All Private Conversations"] = {
395966,
},
["碎钢者"] = {
395967,
},
["崩塌之冰"] = {
395969,
395970,
},
["Edge Highlight (Yellow) + Transparency [DNT]"] = {
395973,
},
["戴着雪眩光太阳镜"] = {
395978,
},
["[DNT] Kill Credit - Harleen Cued"] = {
395979,
},
["过热军武"] = {
395982,
},
["妥善监督"] = {
395985,
},
["James's Area Trigger Test"] = {
395986,
},
["炽热军武"] = {
395989,
},
["[DNT] Restricted Player Targeting"] = {
395995,
},
["风雷狂怒"] = {
396006,
},
["恶意啄击"] = {
396007,
456147,
},
["痛苦泪水"] = {
396009,
},
["下沉气流"] = {
396015,
},
["狂怒发作"] = {
396018,
},
["熔火尖刺"] = {
396022,
396024,
396025,
396026,
396028,
},
["熔火裂隙"] = {
396030,
},
["大型火焰裂隙"] = {
396094,
396099,
},
["坚钢防御"] = {
396041,
1227345,
1240833,
},
["亲如胞友"] = {
396043,
},
["[DNT] Untargetable VFX"] = {
396048,
},
["[DNT] Play Movie - Dragonflight IKE"] = {
396049,
1240582,
},
["海龟诱饵"] = {
396053,
396095,
},
["觉醒火焰"] = {
396055,
},
["流水聚焦图腾"] = {
396059,
},
["流水聚焦图腾 - 关闭"] = {
396060,
},
["通用聚焦图腾 - 关闭"] = {
396064,
},
["强化的图腾"] = {
396066,
},
["[DNT] Abandon Quest - Cancel Conversation"] = {
396080,
},
["卡亚可乐运载单位"] = {
396086,
396427,
466391,
471916,
471919,
471954,
},
["野蛮飞跃"] = {
396089,
396091,
396093,
1267650,
1267754,
1267894,
1269914,
1269915,
},
["[DNT] Conversation - Avethyra"] = {
396090,
},
["卡亚可乐分发装置"] = {
396096,
396097,
},
["卡亚可乐：疾跑"] = {
396100,
},
["卡亚可乐：伤害"] = {
396103,
},
["卡亚可乐：防御"] = {
396104,
},
["Update Phase Shift and Zone Auras (Demon Creator)"] = {
396110,
},
["腐臭之雨"] = {
1264598,
1264723,
},
["隐秘的龙麒的视线"] = {
396118,
},
["S.A.F.E.T.Y.复制器76C型"] = {
396119,
401312,
},
["[DNT] Generic Sound Squisher - RTC Audio Annihilator"] = {
396120,
},
["[DNT] Cancel RTC Sound Squisher Aura"] = {
396122,
},
["自热口粮"] = {
396404,
},
["Summon Predator (DND)"] = {
396134,
},
["香蕉偏斜装置"] = {
396135,
},
["有害思维"] = {
396136,
396137,
396138,
},
["艺术灵感"] = {
396140,
},
["完成杰作"] = {
396141,
},
["优越感"] = {
396154,
},
["[DNT] Clear Beaver Dam"] = {
396160,
},
["卡兹格罗金"] = {
396162,
},
["Dragon Isles Blacksmithing Knowledge (DNT)"] = {
396163,
},
["Spirit Totem Cosmetic Effect [DNT]"] = {
396165,
},
["元素注能之石"] = {
396169,
},
["注能花粉"] = {
396171,
},
["以假乱真"] = {
396210,
},
["浸润之骨"] = {
396173,
},
["失能开关"] = {
396181,
466313,
466520,
},
["红玉盛宴吃饱喝足"] = {
396184,
},
["增辉唤魔师"] = {
396186,
462074,
1256942,
},
["时光空洞"] = {
396190,
},
["时光膨胀"] = {
396194,
},
["工程学升级"] = {
396199,
},
["[DNT] Ruby Food Check"] = {
396202,
},
["投掷食物！"] = {
396203,
},
["有趣的金子堆"] = {
396213,
396214,
396215,
},
["[DNT] Beaver Stuck Tracker"] = {
396221,
},
["溜走"] = {
396224,
},
["现场控制"] = {
396225,
},
["[DNT] Beaver Stuck Tracker - Set Five Stacks"] = {
396227,
},
["[DNT] Beaver Stuck Tracker - Remove One Stack"] = {
396229,
},
["Slip Away Land (DNT)"] = {
396237,
},
["大地"] = {
405656,
405657,
},
["探险者旗帜"] = {
408319,
409870,
},
["致死苦难"] = {
396266,
},
["致命石斫"] = {
396267,
396269,
396271,
},
["DNT - Iskaara Tuskarr - Rank 17 Unlock Quest"] = {
396270,
},
["DNT - Iskaara Tuskarr - Rank 18 Unlock Quest"] = {
396272,
},
["DNT - Iskaara Tuskarr - Rank 19 Unlock Quest"] = {
396273,
},
["DNT - Iskaara Tuskarr - Rank 21 Unlock Quest"] = {
396274,
},
["DNT - Iskaara Tuskarr - Rank 23 Unlock Quest"] = {
396276,
},
["[DNT] Cancel Ruby Aura"] = {
396277,
},
["DNT - Iskaara Tuskarr - Rank 24 Unlock Quest"] = {
396279,
},
["Fish Out of Water (DNT)"] = {
396280,
},
["DNT - Iskaara Tuskarr - Rank 25 Unlock Quest"] = {
396281,
},
["DNT - Iskaara Tuskarr - Rank 27 Unlock Quest"] = {
396283,
},
["DNT - Iskaara Tuskarr - Rank 28 Unlock Quest"] = {
396285,
},
["地壳激变"] = {
410295,
410296,
410297,
410298,
1219253,
1219254,
1219255,
1219257,
1306008,
1306011,
1306015,
1306052,
1306329,
},
["DNT - Iskaara Tuskarr - Rank 29 Unlock Quest"] = {
396293,
},
["DNT - Iskaara Tuskarr - Rank 30 Unlock Quest"] = {
396294,
},
["Maintain Aura: Squire Torrick [DNT]"] = {
396295,
},
["密信传召"] = {
396296,
},
["Dragons Reunited Fade (DNT)"] = {
396297,
},
["Need Sparks of Life [DNT]"] = {
396298,
},
["狮心卫士套装"] = {
396309,
},
["[DNT] Trigger Conversation + Ping Summon"] = {
396312,
1256082,
},
["散播腐朽"] = {
396314,
},
["套索截击"] = {
396316,
},
["[DNT] Under Lion's Pride"] = {
396321,
},
["[DNT] Teleport to Outside Titan Facility"] = {
396324,
},
["冰霜湮没"] = {
396326,
396327,
396329,
396331,
396374,
},
["Periodic Test [DNT]"] = {
396334,
},
["口袋工厂"] = {
396336,
396337,
1214986,
1214993,
1216210,
1216258,
1216259,
1216351,
1216547,
1216548,
1216549,
1216550,
},
["致命啃噬"] = {
396353,
},
["[DNT] Has Turtle Bait"] = {
396354,
},
["碧蓝驱散"] = {
396356,
396373,
},
["盲目挥砍"] = {
396360,
},
["种子炸弹"] = {
396362,
},
["Kalecgos's Aid (DNT)"] = {
396368,
},
["冰川破坏"] = {
399653,
},
["收集种子"] = {
396371,
},
["召引之力"] = {
396375,
},
["[DNT]Root Creature for Seed Bomb"] = {
396378,
},
["獒犬诱饵"] = {
396383,
396387,
},
["硬化水晶"] = {
396384,
},
["冰川冲撞"] = {
396388,
},
["冰川雹霰"] = {
396393,
},
["Rustling Bush (DNT)"] = {
396397,
396433,
396636,
396655,
},
["凛寒雪暴"] = {
396400,
396401,
},
["[DNT] Scene 07 - Conversation"] = {
396405,
396408,
},
["湿滑之速"] = {
396407,
},
["Dolphins [DNT]"] = {
396413,
},
["通往翡翠林的传送门"] = {
396416,
},
["通往影月谷的传送门"] = {
396417,
},
["Highlight (DNT)"] = {
396419,
396420,
396422,
406537,
412016,
445543,
445592,
445595,
},
["招募爪牙"] = {
396436,
},
["滑动科技"] = {
396437,
},
["[DNT] Test: Area Trigger Print"] = {
396440,
},
["巨大的探险家帽子"] = {
396443,
396444,
},
["个人空间侵犯器"] = {
396446,
},
["Voraxian visits a boat [DNT]"] = {
396448,
},
["Flashy Rocks Aura"] = {
396449,
},
["蝴蝶灯笼"] = {
396450,
},
["[DNT] Butterfly Lantern"] = {
396453,
396456,
396458,
},
["[DNT] Major Storms Cooldown Timer"] = {
396459,
},
["Whelp Sitting on Head [DNT]"] = {
396461,
},
["DNT - Valdrakken Accord - Rank 03 Unlock Quest"] = {
396465,
},
["解冻的回春之泉"] = {
396466,
396472,
},
["大地喷发"] = {
396467,
396474,
396488,
396495,
396496,
396503,
},
["屏障裂口"] = {
396469,
},
["DNT - Valdrakken Accord - Rank 05 Unlock Quest"] = {
396470,
},
["Stop Kal Highlight (DNT)"] = {
396471,
},
["Stop Dispel Highlight (DNT)"] = {
396473,
},
["选择饮料"] = {
396482,
},
["DNT - Valdrakken Accord - Rank 06 Unlock Quest"] = {
396490,
},
["DNT - Valdrakken Accord - Rank 07 Unlock Quest"] = {
396497,
},
["Highlight Check (DNT)"] = {
396499,
},
["投掷帽子"] = {
396500,
421669,
},
["石孔符文"] = {
396501,
},
["Dragonriding Debug Glyph Test [DNT]"] = {
396516,
},
["投掷长矛！"] = {
396528,
396531,
396838,
396841,
396842,
},
["[DNT] Throw Spear!"] = {
396533,
396534,
396843,
},
["跳吧，一直跳到生命结束！"] = {
396539,
},
["冷遇"] = {
396540,
},
["[DNT] Near Raven Hill Mansion"] = {
396542,
},
["Ipko Ghost Transform [DNT]"] = {
396547,
},
["[DNT] Send Event: Play ARTC"] = {
396554,
},
["暴怒战旗"] = {
396594,
397186,
},
["御空惊雷"] = {
396559,
},
["[DND] Quest Flag"] = {
396561,
},
["[DNT] Molten Boulder"] = {
396564,
},
["Dragons Reunited Cancel Fade (DNT)"] = {
396567,
},
["扔出绳子！"] = {
396569,
396570,
396572,
396574,
},
["淬火鳞片"] = {
396571,
},
["DNT - Valdrakken Accord - Rank 09 Unlock Quest"] = {
396573,
},
["Arcane Ice [DNT]"] = {
396576,
},
["敏锐号角"] = {
396577,
396579,
396584,
396585,
396586,
396587,
},
["页岩皮肤"] = {
396578,
},
["[DNT] Crystallized Steelshard Cosmetic Desaturate"] = {
396583,
},
["品咔啡"] = {
396589,
},
["与威斯特拉一起进入梦境"] = {
396593,
},
["僵冷寒霜"] = {
396595,
},
["DNT - Valdrakken Accord - Rank 10 Unlock Quest"] = {
396598,
},
["[DNT]Leave Area, play RTC2"] = {
396602,
},
["Fully Repair (DNT)"] = {
396604,
},
["尖啸咩咩"] = {
396605,
},
["账号解锁要塞天赋"] = {
396612,
},
["Hold Fish (DNT)"] = {
396619,
397009,
},
["风暴裂隙"] = {
396801,
},
["[DNT] Apply Override Bag of Helpful Goods"] = {
396626,
},
["搜索一袋有用的物资"] = {
456663,
},
["DNT - Valdrakken Accord - Rank 12 Unlock Quest"] = {
396628,
},
["腐烂啃噬"] = {
396629,
},
["DNT - Valdrakken Accord - Rank 13 Unlock Quest"] = {
396630,
},
["DNT - Valdrakken Accord - Rank 17 Unlock Quest"] = {
396632,
},
["召唤大家伙（寒冰蟹） - 寒冰垂钓"] = {
396633,
},
["Rustling Bush [DNT]"] = {
396634,
396662,
},
["DNT - Valdrakken Accord - Rank 18 Unlock Quest"] = {
396635,
},
["鲜血飞扑"] = {
396637,
396639,
411809,
427173,
427175,
427182,
},
["DNT - Valdrakken Accord - Rank 19 Unlock Quest"] = {
396638,
},
["召唤小龙蛙"] = {
396642,
},
["[DNT] Timeless Sight"] = {
396644,
},
["翡翠困倦"] = {
396647,
},
["[DNT]Ice Bomb Area Trigger Spell Visual"] = {
396652,
},
["DNT - Valdrakken Accord - Rank 20 Unlock Quest"] = {
396656,
},
["DNT - Valdrakken Accord - Rank 15 Unlock Quest"] = {
396657,
},
["DNT - Valdrakken Accord - Rank 21 Unlock Quest"] = {
396663,
},
["DNT - Valdrakken Accord - Rank 23 Unlock Quest"] = {
396664,
},
["湿湿滑滑"] = {
396666,
396668,
},
["拿着大量炉石卡牌"] = {
396669,
},
["[DNT] Tuskarr Wear Bling Glasses"] = {
396670,
},
["DNT - Valdrakken Accord - Rank 25 Unlock Quest"] = {
396673,
},
["撕裂劈砍"] = {
396674,
404907,
},
["出血撕裂"] = {
396675,
},
["[DNT] ] Chargath Teleport"] = {
396677,
},
["终极狂风"] = {
396691,
396929,
},
["失落的阿威罗"] = {
396683,
},
["迅捷昆虫风暴"] = {
396684,
396685,
},
["模糊飞行"] = {
396690,
},
["DNT - Valdrakken Accord - Rank 27 Unlock Quest"] = {
396692,
},
["Fire Infusion [DNT]"] = {
396694,
},
["DNT - Valdrakken Accord - Rank 28 Unlock Quest"] = {
396701,
},
["DNT - Valdrakken Accord - Rank 29 Unlock Quest"] = {
396702,
},
["交出木桶"] = {
396994,
397736,
397739,
},
["DNT - Valdrakken Accord - Rank 30 Unlock Quest"] = {
396704,
},
["[DNT]Volcano Spawn"] = {
396707,
},
["[DNT]Random Arcane Effect Trigger Spell"] = {
396711,
},
["皲皮"] = {
396716,
},
["Flag Quest [DNT]"] = {
396726,
466227,
466228,
466229,
466230,
},
["宝库潜伏者"] = {
396728,
396730,
396732,
},
["伊斯卡拉踏水鞋"] = {
396729,
},
["藏宝室"] = {
396731,
398173,
408073,
1318775,
},
["[DNT] Waterwalkers - Override Button"] = {
396733,
},
["巨人之跃"] = {
396739,
396740,
},
["双钳"] = {
396742,
},
["Taivan Test [DNT]"] = {
396744,
},
["梦境窥探"] = {
396753,
400736,
},
["Replay Conversation [DNT]"] = {
396754,
},
["时移"] = {
396757,
415303,
},
["Dream Manifest [DNT]"] = {
396763,
},
["穿着踏水鞋"] = {
396764,
},
["伊卡利亚飞行"] = {
396765,
396772,
},
["穿着滑水鞋"] = {
396766,
},
["清除追踪"] = {
396773,
397589,
397591,
397614,
},
["大地残暴"] = {
396775,
},
["匠械移除设备"] = {
396777,
},
["可中断的站立擦拭（循环）"] = {
396778,
},
["[DNT] Human Taking Notes"] = {
396785,
},
["疾风雾凇"] = {
396788,
396789,
396792,
396794,
},
["奥术聚光灯"] = {
396799,
},
["[DNT] Chasing the Wind Convo Started"] = {
396800,
},
["狂野之刺"] = {
396807,
},
["奥术悬浮板"] = {
396808,
},
["个人隐形"] = {
396809,
},
["冰冻强袭"] = {
396814,
1227501,
1227503,
1227518,
},
["冻结粘液"] = {
396823,
},
["[DNT] Quest Accept: Start Conversation"] = {
396831,
1227203,
},
["[DNT]Open Arcane Tome"] = {
396833,
},
["[DNT] Summon Cecilia"] = {
396839,
396840,
},
["[DNT] Despawn Tomul Clone"] = {
396845,
},
["[DNT] Chasing the Wind backup Convo Started"] = {
396847,
},
["汲取知识"] = {
396849,
},
["[DNT] Inside Raven Hill Mansion"] = {
396851,
},
["青刃锁链触发Trigger"] = {
396855,
},
["灼热气体"] = {
396858,
},
["震地尖刺"] = {
396859,
},
["10.0.5 - Stormwind/Orgrimmar - A/H - Trading Post - Monthly - JZB [DND]"] = {
396864,
},
["蔚蓝豌豆花茶"] = {
396867,
},
["Clessington Raven Hill Force Reaction (DNT)"] = {
396875,
},
["[DNT]Water Bubble Reduction"] = {
396880,
},
["小火（装饰）（中等）"] = {
396885,
},
["Suppress Transforms [DNT]"] = {
396886,
},
["脆弱军武"] = {
396897,
},
["Cancel Blocker Aura [DNT]"] = {
396900,
1308845,
},
["账号解锁要塞天赋管理员"] = {
396901,
},
["Soup Scene [DNT]"] = {
396902,
},
["奥丁的眷顾"] = {
396909,
},
["Frost Infusion [DNT]"] = {
396913,
},
["Earth Infusion [DNT]"] = {
396914,
},
["Air Infusion [DNT]"] = {
396915,
},
["Water Infusion [DNT]"] = {
396916,
},
["被遗弃的狩猎补给品"] = {
396923,
},
["吉祥之风"] = {
396927,
},
["召唤獒犬！"] = {
396928,
},
["[DNT] Ping Cecilia - Raven Hill"] = {
396933,
},
["[DNT] Bakar Companion"] = {
396935,
},
["War Mode: Get Bloody Token [DNT]"] = {
396945,
},
["Bloody Token [DNT]"] = {
396948,
},
["享用"] = {
396959,
417308,
1303032,
},
["Enormous Explorer's Hat [DNT]"] = {
396961,
},
["瓶剂"] = {
396962,
431969,
},
["[DNT] In Bounds"] = {
396967,
400398,
},
["威慑冲击"] = {
396974,
},
["[DNT] In Bounds Heartbeat"] = {
396970,
396973,
},
["共进美餐"] = {
396972,
},
["Summon invis bunny [DNT]"] = {
396978,
},
["事件主天空盒"] = {
396980,
},
["[DNT] Storm Cloud"] = {
396982,
},
["[DNT]10.0 Dungeon - Centaur - Story - Drop PC Combat"] = {
396985,
},
["Cave Whelp Conversation  Suppression [DNT]"] = {
396988,
},
["Wave Boss Spawn Ping for Event Start Backup [DNT]"] = {
396992,
397000,
},
["DNT - Valdrakken Accord - Rank 26 Unlock Quest"] = {
396996,
},
["Kill Credit: Lithragosa [DNT]"] = {
396998,
},
["Kill Credit: Celormu [DNT]"] = {
396999,
},
["裂生伙伴"] = {
397001,
397002,
},
["投网！"] = {
397003,
397024,
},
["Despawn Summon [DNT]"] = {
397006,
},
["[DNT] Disable InGameNav Test"] = {
397015,
},
["White Out [DNT]"] = {
397016,
},
["Empowering Updraft Visual [DNT]"] = {
397020,
},
["Ping Generic (DNT)"] = {
397025,
},
["[DNT] Throw Net!"] = {
397026,
},
["风压"] = {
397027,
},
["投掷土狼大餐"] = {
397032,
397033,
},
["DNT - Iskaara Tuskarr - Rank 26 Unlock Quest"] = {
397034,
},
["[DNT] Summon Vanessa"] = {
397044,
397046,
},
["[DND] Alliance Firework"] = {
397047,
},
["[DND] The Storms Fury"] = {
397049,
},
["制造商贩控制器"] = {
397053,
},
["[DNT] Freed the Tuskarr"] = {
397054,
},
["红玉博士茶"] = {
397055,
},
["琥珀大麦茶"] = {
397056,
},
["Spawn Ping Backup [DNT]"] = {
397057,
},
["Spell Ping Backup [DNT]"] = {
397058,
},
["落叶绿茶"] = {
397060,
},
["黑咖啡"] = {
397061,
},
["DNT - Iskaara Tuskarr - Rank 05 Unlock Quest"] = {
397063,
},
["Complete (DNT)"] = {
397079,
397080,
397081,
397082,
397083,
397084,
397397,
446127,
},
["穿刺号角"] = {
397092,
397094,
},
["传送至钴蓝集所"] = {
397097,
},
["传送到钴蓝图书馆"] = {
397098,
},
["等待年轻的贝尔沃"] = {
397101,
},
["护卫神盾"] = {
397103,
},
["RP Scene Sundered Flame Intro"] = {
397106,
},
["RP 场景搜刮宝库"] = {
397107,
},
["原始毁灭"] = {
397112,
},
["[DNT] Teach Taxi Nodes"] = {
397116,
},
["塔拉赛饮剂"] = {
397120,
},
["尖翔制剂"] = {
397121,
},
["美味水果"] = {
397122,
},
["引力吸附"] = {
397128,
},
["[DNT] Boulder Roll"] = {
397136,
},
["Azureblade Player Check [DNT]"] = {
397148,
397152,
},
["[DNT] Despawn Boulder"] = {
397149,
},
["[DNT] T2 Power Two"] = {
397150,
},
["[DNT] Boulder Distance Check"] = {
397153,
},
["Cosmetic Ice Chunks [DNT]"] = {
397154,
},
["[DNT] Boulder Vehicle Aura Area Trigger (OJF)"] = {
397159,
},
["[DNT] Boulder Explosion Aura Area Trigger"] = {
397160,
},
["沙尘障目"] = {
397161,
},
["[DNT] T3 Power Two"] = {
397164,
},
["Spawn Viz [DNT]"] = {
397173,
397211,
398470,
406241,
406242,
411416,
411603,
411609,
},
["[DND] Horde Firework"] = {
397176,
},
["Flag Weekly Tracking Quest [DNT]"] = {
397184,
},
["Water 2.0 Test 000"] = {
397196,
},
["[DNT] Static Discharge"] = {
397197,
},
["Clear Sonic Vulnerability (DNT)"] = {
397212,
},
["[DNT] Storm Bolt"] = {
397218,
},
["大地强化"] = {
397221,
},
["流水强化"] = {
397222,
},
["Spawn Area Trigger [DNT]"] = {
397263,
},
["[DNT] Major Storm Weather"] = {
397282,
},
["[DNT] T3 Power One"] = {
397283,
},
["[DNT] T3 Power Three"] = {
397284,
},
["[DNT] T2 Power One"] = {
397285,
},
["[DNT] T2 Power Three"] = {
397286,
},
["[DNT] T1 Power One"] = {
397287,
},
["[DNT] T1 Power Two"] = {
397288,
},
["[DNT] T1 Power Three"] = {
397289,
},
["嘟囔"] = {
397330,
397332,
397333,
397339,
397340,
397467,
},
["[DNT] Life Infusion"] = {
397355,
},
["[DNT] Nature Infusion"] = {
397357,
},
["Start Race: Short Duration [DNT]"] = {
397360,
},
["Upward Draft"] = {
397362,
397365,
},
["Draft"] = {
397372,
397373,
},
["[DNT] Clear Empower Cooldown"] = {
397374,
},
["目标面向我"] = {
397375,
},
["PvP补给空投开启 - 联盟胜利"] = {
397377,
440545,
},
["PvP补给空投开启 - 部落胜利"] = {
397378,
440547,
},
["Generic Camera Scene With Text"] = {
397379,
463887,
},
["漂泊者潜水酒吧"] = {
397388,
},
["[DNT] Penalty Countdown"] = {
397389,
},
["Spawn FX [DNT]"] = {
397408,
},
["Dead FX [DNT]"] = {
397409,
},
["[DND] Mount Spawn Check"] = {
397415,
},
["Exit Vehicle [DNT]"] = {
397416,
},
["Khadgar Arrival [DNT]"] = {
397417,
},
["Fall Down [DNT]"] = {
397418,
},
["[DND] Mount Despawn Check"] = {
397426,
},
["Cosmetic - Channel Arcane"] = {
397427,
},
["焰之精华"] = {
397428,
},
["土之精华"] = {
397429,
},
["[DNT] Despawn Gust"] = {
397436,
},
["Post Climbing [DNT]"] = {
397437,
},
["[DNT] Kill Credit: In Primalist Future"] = {
397438,
},
["冰染"] = {
397441,
},
["风暴具现"] = {
397445,
},
["流水具现"] = {
397446,
},
["大地具现"] = {
397447,
},
["烈火具现"] = {
397448,
},
["[DNT] Eagle Healing Spell"] = {
397460,
397469,
},
["[DNT] Clessington Cast Nova"] = {
397452,
},
["Defias Westfall Force Reaction (DNT)"] = {
397453,
},
["龙火影响"] = {
397454,
398311,
},
["(DNT) - Generic - Water Walk - No Visual"] = {
397459,
},
["[DNT] Summon Fire Lt"] = {
397472,
},
["[DNT] Summon Frost Lt"] = {
397473,
},
["[DNT] Storm Clickable Small"] = {
397484,
},
["[DNT] Wind Buff Aura"] = {
397485,
},
["熔火凝思"] = {
397507,
},
["Taxi"] = {
397508,
},
["熔火浩劫"] = {
397509,
406868,
408588,
},
["[DNT] Kagni Energy Controller"] = {
397512,
412097,
},
["[DNT] Ride Ignara"] = {
397513,
412201,
412734,
412736,
},
["搏命献祭"] = {
397514,
409359,
},
["怨恨冰魔"] = {
397518,
397519,
397520,
397531,
},
["怨憎宁静"] = {
397525,
400314,
},
["Channel: Fire Missiles 2. [DNT]"] = {
397529,
},
["Channel: Fire Missiles [DNT]"] = {
397530,
},
["基础装备"] = {
397536,
},
["洞穴碎石"] = {
397537,
400450,
406452,
406522,
407927,
408107,
411834,
411835,
411836,
411840,
411870,
},
["元素壁垒"] = {
397538,
397539,
397540,
397541,
},
["Channel: Frost Missiles 2. [DNT]"] = {
397543,
},
["Channel: Frost Missiles [DNT]"] = {
397544,
},
["上古软泥"] = {
397547,
397548,
397552,
},
["Disabled [T1] [DNT]"] = {
397549,
},
["Disabled [T2] [DNT]"] = {
397550,
},
["Disabled [T3] [DNT]"] = {
397551,
},
["[DNT]Liang Test Spell 2"] = {
397555,
},
["[DNT]Cancel Aura Spell for Basilton"] = {
397561,
},
["[DNT]Kill Order"] = {
397572,
},
["召唤士兵"] = {
397584,
397585,
},
["Channel: Frost Orb [DNT]"] = {
397588,
},
["Channel: Flame Thrower [DNT]"] = {
397590,
},
["Channel: Multiple Elements - Fire + Frost Orbs [DNT]"] = {
397594,
},
["Combat Phase [DNT]"] = {
397595,
414527,
463854,
466851,
},
["[DNT] Vexamus Voiceline Aura"] = {
397597,
},
["[DNT] Vancleef's Elixir of Speed"] = {
397606,
},
["范克里夫的速度药剂"] = {
397607,
},
["[DNT] Good Students' Reward Chest"] = {
397615,
},
["受到惊扰的枯骨"] = {
397616,
397617,
},
["传说强度"] = {
397618,
},
["[DNT] Player Pet Battle Storm Aura"] = {
397699,
},
["[DNT] Scene 08B - Conversation"] = {
397703,
},
["[DNT] Storm Fodder Beaten"] = {
397706,
},
["[DNT] Treant Freeze"] = {
397707,
},
["天界目镜"] = {
398838,
398854,
},
["[DNT]Summon Servant"] = {
397724,
},
["尊崇盟友之语"] = {
397734,
},
["[PH] Leave Tirisfal"] = {
397737,
412542,
},
["[PH] Finish Tirisfal"] = {
397738,
},
["[DNT] Give Kill Credit - TEMP"] = {
397742,
},
["史诗强度"] = {
397748,
},
["稀有强度"] = {
397749,
},
["Incense [DNT]"] = {
397751,
},
["[DNT] Hide Pet Boss"] = {
397756,
},
["[DNT] Storm Recharging Aura"] = {
397757,
},
["[DNT] Wratheye RP Missiles"] = {
397758,
397759,
397763,
},
["上船"] = {
397762,
},
["回响巨石"] = {
397772,
397773,
397774,
},
["Fixate On Laser (DNT)"] = {
397776,
},
["[DNT]Quick Shot"] = {
397778,
397847,
},
["腐化喷泉"] = {
397791,
397792,
397800,
},
["[DNT] Tainted Waters"] = {
397794,
},
["Cancel [DNT]"] = {
397805,
},
["指令：侵袭"] = {
397807,
401347,
401349,
401352,
},
["[DNT] Dragonwhelp Wear Glasses 2"] = {
397808,
},
["Event Pre Start [DNT]"] = {
397816,
},
["[DNT] Hit Flash"] = {
397817,
},
["Contribute: Thumper Part (1) [DNT]"] = {
397818,
},
["Contribute: Dragon Isles Supplies (20) [DNT]"] = {
397819,
},
["Open Window: Explorer- Seismic Survey Site [DNT]"] = {
397820,
},
["离开宝库"] = {
473586,
},
["[DNT] Cosmetic Building Effects"] = {
397831,
},
["向乌索克祈求"] = {
397832,
},
["[DNT] Coalescing Storm"] = {
397833,
},
["Rustpine Cone Visibility Aura [DNT]"] = {
397834,
},
["[DNT] Raging Burst"] = {
397838,
},
["[DNT] Crosswinds"] = {
397842,
397852,
},
["[DNT] Jin'yu 2.0 Player Tester"] = {
397849,
397850,
},
["碧蓝林海第1章完成"] = {
397851,
1291047,
},
["[DNT] Aerial Buffet"] = {
397854,
},
["[DNT] Zephyr Slam"] = {
397868,
},
["Event Start Conversation [DNT]"] = {
397873,
},
["冰川倾泻"] = {
397893,
398216,
},
["[DNT] Storm Boss Cosmetic Channel - Pet - Earth"] = {
397879,
},
["汹涌洪水"] = {
397880,
},
["钥匙视觉效果"] = {
397884,
},
["残阳西沉踢"] = {
397904,
},
["Clear Disabled (DNT)"] = {
397906,
},
["3 portals convo blocker [DNT]"] = {
397909,
},
["Portal Reactivated convo blocker [DNT]"] = {
397915,
},
["Boss convo blocker [DNT]"] = {
397920,
},
["科技占卜器"] = {
414539,
},
["奇特珍玩护目镜"] = {
398014,
417727,
},
["视觉特效——任务发布者NPC召唤传送门[DNT]"] = {
398028,
},
["Rustpine Cone Area Trigger Aura [DNT]"] = {
398029,
},
["Rustpine Cone Kill Credit Giver [DNT]"] = {
398030,
},
["Just In Time [DNT]"] = {
398035,
},
["Furbolg wearing Flowers [DNT]"] = {
398043,
},
["Furbolg wearing Glasses [DNT]"] = {
398046,
},
["[PH] Maintain Summons Vehicle Tyr"] = {
398047,
},
["[DNT] - Summon Vehicle Tyr"] = {
398050,
},
["Furbolg wearing Hat [DNT]"] = {
398051,
398053,
},
["突破射线"] = {
398055,
},
["Talk to player [DNT]"] = {
398056,
},
["Talk to Player [DNT]"] = {
398057,
},
["[DNT] Frostwolf Fight Engaged"] = {
398059,
},
["风暴与火焰强化"] = {
398065,
},
["大地与寒冰强化"] = {
398076,
},
["[DNT] Remove Frostwolf Buffs"] = {
398080,
},
["未点燃的热源"] = {
398083,
},
["出发"] = {
398085,
405950,
},
["Rolling Out Speed Tier 1 (DNT)"] = {
398087,
},
["Rolling Out Speed Tier 2 (DNT)"] = {
398088,
},
["Rolling Out Speed Tier 3 (DNT)"] = {
398089,
398122,
},
["热源 - 已激活"] = {
398090,
},
["激活提示"] = {
398091,
},
["信息"] = {
398108,
1299603,
1299649,
1299652,
1299653,
1299654,
1299655,
},
["[DNT] Test Object"] = {
398114,
},
["暖意"] = {
398118,
},
["结束法术"] = {
398119,
},
["Call Aethas [DNT]"] = {
398124,
},
["Trading Post Customer 4 [DNT]"] = {
398127,
},
["Call Gob Squad [DNT]"] = {
398136,
},
["Call Mankrik [DNT]"] = {
398137,
},
["Call Skeletal Trolls [DNT]"] = {
398138,
},
["Call Gamon [DNT]"] = {
398139,
},
["多层勋章镶嵌底座 - 升级"] = {
398143,
398144,
411615,
411616,
411617,
412206,
412208,
412280,
412281,
427273,
427274,
427275,
427277,
427278,
427279,
427280,
453986,
453987,
453993,
453994,
453995,
},
["冬裘熊怪形态"] = {
398155,
398157,
398158,
},
["[DNT] Drakefire Torrent"] = {
398156,
},
["放置豺狼人帐篷"] = {
398162,
398308,
},
["奥术踪迹"] = {
398161,
398171,
398172,
398174,
398177,
1303858,
},
["指导迪奥奈莎"] = {
398167,
},
["[DNT]The Raging Tempest Player Check"] = {
398175,
398176,
},
["向乌索尔祈求"] = {
398178,
},
["Call Pascal [DNT]"] = {
398179,
},
["Call Max [DNT]"] = {
398180,
},
["Call Sully [DNT]"] = {
398181,
},
["Call Cleardawn [DNT]"] = {
398182,
},
["Call Flynn [DNT]"] = {
398183,
},
["塔查"] = {
398184,
398185,
},
["屏障碎裂"] = {
398186,
},
["封冻屏障"] = {
398187,
},
["粉碎原始微粒"] = {
398188,
},
["主人之声"] = {
398193,
},
["杰布"] = {
398194,
398195,
},
["[DNT] Move sand"] = {
398201,
},
["Teleport arrive visual [DNT]"] = {
398202,
},
["Invisibility aura - cosmetic [DNT]"] = {
398203,
407029,
410893,
448307,
450165,
1256760,
},
["[DNT] Void Hover"] = {
398207,
},
["[DNT] Whelp - Black"] = {
398210,
},
["[DNT] Whelp Energy Power Bar"] = {
398214,
},
["Summon Convo NPC [DNT]"] = {
398215,
398272,
448295,
470832,
470837,
1282603,
},
["[DNT] Whelp Energy Cache"] = {
398218,
},
["[DNT] Whelp Energy Charging"] = {
398219,
},
["[DNT] Fire One Ability One"] = {
398220,
},
["[DNT] Whelp Energy Ground Recharge"] = {
398221,
},
["[DNT] Whelp Daycare - Whelp Racing - Black - Launch (OJF)"] = {
398222,
},
["[DNT] Hide Crafting Equipment"] = {
398224,
398242,
},
["Teleport out visual [DNT]"] = {
398226,
},
["[DNT] Discovered"] = {
398227,
398229,
398550,
},
["放置玩具01 T2"] = {
398231,
},
["放置玩具01 T3"] = {
398232,
},
["[DNT] Hide Gathering Equipment"] = {
398237,
398243,
},
["[DNT] Hide Fishing Equipment"] = {
398239,
398244,
},
["[DNT] Summon Kids' Wind Rider"] = {
398240,
},
["放置玩具03 T1"] = {
398245,
},
["放置玩具02 T1"] = {
398246,
},
["[DNT] Fae Sign R Discovered"] = {
398247,
},
["放置玩具02 T2"] = {
398248,
},
["放置玩具02 T3"] = {
398249,
},
["冬裘防御者"] = {
398252,
},
["冬裘防御者的暴怒打击"] = {
398254,
},
["惰化"] = {
398267,
401329,
404657,
},
["制造"] = {
398268,
1304125,
},
["[DNT] Remove Inert"] = {
398269,
},
["面向最近的玩具"] = {
398270,
},
["冬裘防御者之击"] = {
398271,
},
["冬寒之霸"] = {
398319,
},
["[DNT] Travard Channel Silver Scale"] = {
398277,
},
["[DNT] Koranos Channel Silver Scale"] = {
398278,
},
["[DNT] Cancel Wind Rider Aura"] = {
398279,
},
["迎风步伐"] = {
398283,
},
["Furbolg Option 1 [DNT]"] = {
398286,
398904,
},
["Furbolg Option 2 [DNT]"] = {
398287,
398907,
},
["Furbolg Option 3 [DNT]"] = {
398288,
398908,
},
["Furbolg Option 4 [DNT]"] = {
398289,
398910,
},
["[DNT] Ping Yzinia"] = {
398291,
},
["冬裘祝福"] = {
398293,
410507,
},
["Furbolg Max Rep RP Event [DNT]"] = {
398305,
},
["[DNT] Drakefire Influence"] = {
398307,
},
["暴怒的风领主"] = {
398310,
398312,
398313,
},
["Furbolg Language 1st Pass Info Dump [DNT]"] = {
398314,
398315,
398316,
},
["[DNT] Kill Credit + Create Item"] = {
398318,
},
["放置集市帐篷"] = {
398327,
398328,
},
["[DNT] To Tomb of Tyr"] = {
398330,
},
["放置龙鳞探险队的探险帐篷"] = {
398332,
398333,
},
["[DNT] Clessington Kill Credit"] = {
398340,
},
["收买！"] = {
398343,
},
["Focusing Aura [DNT]"] = {
398348,
},
["石化撕咬"] = {
398373,
},
["[DNT] Drakefire Control"] = {
398381,
},
["水晶甲壳"] = {
398391,
},
["犄角冲锋"] = {
398394,
398553,
},
["更新中"] = {
398395,
398411,
398415,
398417,
398422,
398423,
398437,
},
["Ride Wind of the Isles Kill Credit Giver [DNT]"] = {
398402,
},
["狂怒之力"] = {
1292199,
},
["群体救助"] = {
398418,
398427,
},
["[DNT]Shatter Soul"] = {
398433,
398442,
},
["奥术步伐"] = {
398446,
431517,
},
["[DNT] Amulet RP Kill Credit"] = {
398454,
},
["Alex and Kal Arrive (DNT)"] = {
398455,
},
["岩浆喷涌"] = {
398462,
398463,
},
["碎岩喷吐"] = {
398464,
398465,
398467,
},
["[DNT] Clear Raszageth Auras on Players"] = {
398466,
},
["Departing (DNT)"] = {
398472,
},
["携带提灯"] = {
398476,
408660,
},
["Conditional Emote - Ready [DNT]"] = {
398481,
1216615,
},
["威压之势"] = {
398486,
398511,
398518,
},
["岩石刺针"] = {
398497,
456851,
1246773,
},
["刺穿之牙"] = {
398501,
449941,
},
["[DNT] Aura 1/2"] = {
398506,
},
["[DNT] Summon Rusziona"] = {
398510,
},
["[DNT] Summon Lasztak"] = {
398513,
398514,
},
["传送到魔枢"] = {
398516,
},
["传送到碧蓝档案馆"] = {
398517,
399738,
399773,
407248,
407311,
410950,
},
["[DNT] Aura 2/3"] = {
398519,
},
["活化沙尘"] = {
398523,
},
["[DNT] Kill Credit: Bluebill Waddler"] = {
398524,
398525,
},
["[DNT] Aura 3/FIN"] = {
398529,
},
["冒泡岩浆"] = {
411395,
},
["挤压光环"] = {
398548,
},
["[DNT] Ping Birds G02"] = {
398549,
400547,
},
["Sent Event [DNT]"] = {
398663,
},
["雷霆山的恩惠"] = {
398555,
},
["[DNT] Conversation 1"] = {
398556,
},
["Cosmetic - Alpha State 1% (SMART)"] = {
398557,
},
["Dummy Aura [DNT]"] = {
398561,
406942,
422267,
433392,
1217889,
1232520,
1232663,
1236304,
1236305,
1307678,
},
["Remove Dummy Aura [DNT]"] = {
398562,
},
["元素来袭"] = {
398563,
398566,
398571,
398587,
},
["投掷末日装置"] = {
398577,
},
["[DNT] Convo Increment"] = {
398574,
},
["Trigger Ambush (DNT)"] = {
398580,
},
["通往晶歌森林的传送门"] = {
398588,
},
["携带乌龟"] = {
398597,
},
["Abort Conversation [DNT]"] = {
398600,
399051,
400582,
403725,
406146,
422483,
422497,
423894,
424494,
438289,
452573,
454464,
467500,
468222,
469024,
469158,
474459,
1213651,
1213956,
1216900,
1219107,
1269178,
1269345,
1270107,
1300465,
1300472,
},
["[DNT] Sprout Trees"] = {
398601,
},
["[DNT] Trees Planted"] = {
398602,
},
["Complete Zone 01 Choice (DNT)"] = {
398605,
},
["暗影烈焰燃渣"] = {
398611,
398613,
398614,
398797,
},
["[DNT] Spirit of Thunder Ridge Eye Visual"] = {
398615,
},
["[DNT] Raszageth Berserk Timer"] = {
398616,
},
["静滞破除"] = {
398619,
398621,
398622,
399716,
},
["FX Testing - Enchant Visual - Sarah King [DNT]"] = {
398623,
},
["[DNT] Generic Wildlife Trigger"] = {
398624,
},
["[DNT] Generic Wildlife Area Trigger"] = {
398626,
},
["受惊！"] = {
398627,
},
["空气引导"] = {
398628,
398748,
},
["Mod Phase Shift [DNT]"] = {
398633,
443801,
1302318,
},
["爆破诡矢"] = {
1217929,
},
["[DnT] destroy amulet"] = {
398638,
},
["[DNT] Spawn Onyxia Visual"] = {
398641,
},
["制作书本"] = {
398645,
},
["收集徽戒"] = {
398661,
},
["[DND] Frozen Imbued Vision"] = {
398675,
},
["撼地飞跃"] = {
398676,
398678,
406287,
406289,
406291,
406363,
406382,
408959,
410417,
410418,
413114,
418125,
418126,
420960,
},
["血腥劈砍"] = {
398677,
},
["Rescue Research [DNT]"] = {
398680,
},
["ImmunePC"] = {
398697,
},
["[DNT] Ball Lightning"] = {
398701,
},
["[DNT] Encounter - Despawn unit if the summoner leaves combat (alive)"] = {
398702,
},
["渴望战斗的武器"] = {
398704,
398705,
},
["弧光设备"] = {
398774,
},
["远古弩炮"] = {
398717,
},
["回神佳酿"] = {
398719,
398720,
},
["[DNT] Client Scene: Ambush SAM"] = {
398723,
},
["[DNT] Placeholder Broadcast: Finale"] = {
398724,
},
["[DNT] Give Kill Credit - Air"] = {
398725,
},
["[DNT] Give Kill Credit - Earth"] = {
398726,
},
["[DNT] Give Kill Credit - Fire"] = {
398727,
},
["[DNT] Give Kill Credit - Water"] = {
398728,
},
["[DNT] Summon Near Spike L"] = {
398731,
},
["[DNT] Summon Near Spike R"] = {
398732,
},
["[DNT] Summon Far Spike L"] = {
398743,
},
["[DNT] Summon Far Spike R"] = {
398744,
},
["与玩具01 T1互动"] = {
398745,
},
["狮心卫士的荣光"] = {
398746,
398747,
},
["[DNT] Spotlight"] = {
398752,
1297888,
1297889,
1297890,
1318364,
1318365,
1318366,
1318445,
1318446,
1318447,
1318566,
1318567,
1318568,
1318579,
1318580,
1318581,
1323051,
1326881,
1326882,
1326883,
},
["onInteract Toy 01 T2"] = {
398761,
},
["onInteract Toy 01 T3"] = {
398762,
},
["onInteract Toy 02 T1"] = {
398764,
},
["onInteract Toy 02 T2"] = {
398765,
},
["onInteract Toy 02 T3"] = {
398767,
},
["生成营火"] = {
398770,
},
["信号调查目标"] = {
398775,
},
["Push Actionset [DNT]"] = {
398778,
},
["Dragonspawn Glasses [DNT]"] = {
398781,
},
["Cancel All Drakefire Influence (DNT)"] = {
398783,
},
["兽人的勇士"] = {
398785,
},
["[DNT] Inside Northshire Abbey"] = {
398802,
},
["彩绘幻容"] = {
398819,
},
["Boss Is Active [DNT]"] = {
398820,
},
["Boss Is Inactive [DNT]"] = {
398821,
},
["信号调查目标测试"] = {
398823,
},
["[DNT] Karranisha Kill Credit"] = {
398824,
},
["[DNT] Raszageth Safe Fall"] = {
398825,
},
["投掷鸭鸭"] = {
398827,
},
["[DNT] Beast Tracks Visual"] = {
398828,
},
["[DNT] Storm Boss Cosmetic Channel - Pet - Water"] = {
398831,
},
["[DNT] Storm Boss Cosmetic Channel - Pet - Air"] = {
398832,
},
["[DNT] Duck Toss"] = {
398833,
},
["Toys All Over [DNT]"] = {
398835,
},
["[DNT] Storm Boss Cosmetic Channel - Pet - Fire"] = {
398836,
},
["[DNT] Terrified Peon Kill Credit"] = {
398837,
},
["[DNT] Forbidden Reach Level Up Finished - Wrapper"] = {
398839,
},
["烹制美味烤鸭"] = {
398840,
398841,
},
["[DNT] Injured Youth Kill Credit"] = {
398844,
},
["[DNT] Ping Rusziona"] = {
398846,
398847,
},
["意外伤悲"] = {
398848,
},
["[DNT] Bag of Cactus Apples Visual"] = {
398850,
},
["元素注能"] = {
398852,
},
["[DNT] Beast Tracks Kill Credit"] = {
398853,
},
["[DNT] Send Event <Points> On Removed"] = {
398855,
},
["Axe Acquired [DNT]"] = {
398859,
},
["[莱萨杰丝调试]释能泰坦牢笼1%"] = {
398863,
},
["召唤：始祖幼龙"] = {
398864,
398865,
399002,
399003,
399011,
399012,
399026,
399027,
},
["[DNT] Summon Zalethgos"] = {
398867,
},
["[DNT] Push Loot - Water Storm Essence"] = {
398877,
},
["[DNT] Push Loot - Fire Storm Essence"] = {
398878,
},
["[DNT] Push Loot - Air Storm Essence"] = {
398879,
},
["[DNT] Push Loot - Earth Storm Essence"] = {
398880,
},
["Necklace Acquired [DNT]"] = {
398881,
438568,
},
["正在寻找"] = {
398884,
398914,
398922,
399036,
399037,
399039,
400111,
400112,
400113,
400200,
400201,
400203,
400207,
400208,
400209,
},
["取消召唤：始祖幼龙"] = {
398885,
},
["Dignified Masquerade [DNT]"] = {
398886,
398905,
398913,
},
["[DNT] Start Conditioned Event - Wave 1"] = {
398888,
},
["Headdress Acquired [DNT]"] = {
398889,
},
["[DNT] Start Conditioned Event - Wave 2"] = {
398890,
},
["[DNT] Emote - Meditate Mists"] = {
400109,
},
["[DNT] Start Conditioned Event - Wave 3"] = {
398893,
},
["前往禁忌离岛的传送门"] = {
398894,
1258181,
},
["[DNT] Dragonwhelp Wear Sunglasses"] = {
398896,
},
["[DNT] Dragonwhelp Wear Glasses 3"] = {
398898,
},
["[DNT] Dragonwhelp Wear Glasses 4"] = {
398899,
},
["额外刺击"] = {
398900,
398959,
},
["[DNT] Kill Credit: Try on Glasses"] = {
398903,
},
["获得第一枚游戏币"] = {
398906,
},
["佩戴莱茵石太阳镜"] = {
398909,
},
["岩浆爆发者"] = {
398912,
398915,
410555,
},
["血绘纹路"] = {
398917,
},
["[DNT] Blood Pool Visual"] = {
398918,
},
["佩戴深蓝太阳镜"] = {
398927,
},
["佩戴炫目眼镜"] = {
398928,
},
["[DNT] Timing Aura"] = {
398929,
398935,
},
["虚无之笼"] = {
398930,
},
["奥术造物"] = {
398931,
},
["Hover Disk (DNT)"] = {
398937,
},
["Channel: Arcane to Target [DNT]"] = {
398942,
399016,
399718,
},
["菲莱克之怒"] = {
398943,
401234,
403034,
405227,
405231,
409486,
409498,
410090,
410091,
410092,
},
["[DNT] Condition Check"] = {
398960,
417299,
430223,
},
["[DNT] Wallclimb"] = {
398964,
406218,
406261,
},
["[DNT] Summon Zhusadormu"] = {
398966,
},
["[DNT] Vault"] = {
398968,
409234,
},
["[DNT] Summon Lt. 1"] = {
398971,
},
["[DNT] Summon Lt. 2"] = {
398973,
},
["[DNT] Summon Lt. 3"] = {
398974,
},
["Barrier (DNT)"] = {
398982,
},
["Initiate Spec Traits On Spec Swap [DNT]"] = {
398986,
},
["[DNT] Summon Posidriss"] = {
398992,
},
["[DNT] Summon Belastrasza"] = {
398994,
},
["[DNT] Cancel Chomp"] = {
398996,
},
["Cosmetic Aura: Book Creature [DNT]"] = {
398999,
},
["[DNT] Ducky"] = {
399005,
},
["[DNT] Cushion"] = {
399006,
407325,
},
["传送到雾纱藏骨堂"] = {
399008,
},
["纳迦仪式"] = {
399018,
},
["额外的渔网 - 河口"] = {
399019,
},
["额外的渔网 - 灰牙"] = {
399020,
},
["额外的渔网 - 提尔要塞"] = {
399021,
},
["额外的渔网 - 燃烧高地"] = {
399022,
},
["暗影烬渣"] = {
399031,
},
["弥散营地：烬风"] = {
399032,
},
["咖喱椰子蟹"] = {
399034,
},
["香料焦烤塔布肉排"] = {
399035,
},
["烧烤怒水鲑鱼"] = {
399038,
},
["先祖盛宴"] = {
399040,
},
["移除由光环习得的特殊食谱 - 烹饪兽人传承"] = {
399043,
},
["宠物玩具 - 接球 - 有橡皮鱼"] = {
399048,
},
["宠物玩具 - 接球 - 改变动作触发"] = {
399049,
},
["In Fishing Hole: Dragonskull Island [DNT]"] = {
399058,
},
["Loc 6 Net 1 Controller Aura [DNT]"] = {
399060,
},
["抓住螃蟹"] = {
399066,
436972,
436982,
},
["[DNT] Totem Visual"] = {
399070,
},
["Darting Sting Protection (DNT)"] = {
399072,
},
["[DNT] Warm Dragonfruit Pie"] = {
399074,
399075,
},
["[DNT] Lava Orb Visual"] = {
399078,
408449,
},
["破壳陷阵"] = {
399079,
399080,
},
["[DNT] Catch Fish"] = {
399227,
},
["[DNT] Cosmetic Elemental Binding Water Chain Restraint - Rebel Dragonkin"] = {
399231,
},
["Place Toy 03 T2"] = {
399233,
},
["Place Toy 03 T3"] = {
399234,
},
["onInteract Toy 03 T1"] = {
399237,
},
["onInteract Toy 03 T2"] = {
399238,
},
["onInteract Toy 03 T3"] = {
399239,
},
["Cosmetic Aura: Subdued Book Creature [DNT]"] = {
399243,
},
["[DNT] Get Token"] = {
399244,
399302,
399307,
399313,
},
["[DNT] Summon Lt. 4"] = {
399245,
},
["Place Toy 04 T1"] = {
399246,
},
["Place Toy 04 T2"] = {
399248,
},
["Place Toy 04 T3"] = {
399249,
},
["Place Toy 05 T1"] = {
399250,
},
["Place Toy 05 T2"] = {
399251,
},
["Place Toy 05 T3"] = {
399252,
},
["Place Toy 06 T1"] = {
399253,
},
["Place Toy 06 T2"] = {
399254,
},
["Place Toy 06 T3"] = {
399255,
},
["[DNT] Potion Heal Impact"] = {
399256,
},
["Place Toy 07 T1"] = {
399257,
},
["Place Toy 07 T2"] = {
399258,
},
["Place Toy 07 T3"] = {
399259,
},
["[DNT] Summon Lt. 5"] = {
399271,
},
["[DNT] Transition to Feast"] = {
399272,
},
["[DNT] Transition to Feast 2"] = {
399274,
},
["onInteract Toy 04 T1"] = {
399275,
},
["onInteract Toy 04 T2"] = {
399276,
},
["onInteract Toy 04 T3"] = {
399277,
},
["onInteract Toy 05 T1"] = {
399278,
},
["onInteract Toy 05 T2"] = {
399279,
},
["onInteract Toy 05 T3"] = {
399281,
},
["onInteract Toy 06 T1"] = {
399282,
},
["onInteract Toy 06 T2"] = {
399283,
},
["onInteract Toy 06 T3"] = {
399284,
},
["onInteract Toy 07 T1"] = {
399285,
},
["onInteract Toy 07 T2"] = {
399286,
},
["onInteract Toy 07 T3"] = {
399287,
},
["气息踪迹1"] = {
399288,
},
["[DNT] Cleansed Refti"] = {
399290,
},
["Scent Trail 1 area trigger"] = {
399297,
},
["[DNT] Conversation - Saurfang Message - Durak"] = {
399298,
},
["愈疗者的信号枪"] = {
399320,
399784,
404990,
},
["Hotspot Visual 1"] = {
399301,
},
["[DNT] Conversation - Saurfang Message - Thrall"] = {
399303,
},
["[DNT] Conversation - Saurfang Message - Eitrigg"] = {
399305,
},
["[DNT] Get Treasure"] = {
399309,
},
["[DNT] Pick Fight Ping"] = {
399315,
},
["[DNT] Remove Guest of Honor & Booterang"] = {
399317,
},
["龙希尔愈疗者"] = {
399321,
399789,
},
["[DNT] Electrified Cosmetics"] = {
399322,
},
["Create Mushroom Sample [DNT]"] = {
399323,
},
["Capture Aura [DNT]"] = {
399326,
},
["花粉神力！"] = {
399327,
},
["Pollen Aura [DNT]"] = {
399328,
},
["Cancel Phase [DNT]"] = {
399329,
},
["Complete Zone 02 Choice (DNT)"] = {
399330,
},
["Complete Zone 03 Choice (DNT)"] = {
399331,
},
["Complete Zone 04 Choice (DNT)"] = {
399332,
},
["Complete Zone 05 Choice (DNT)"] = {
399333,
},
["Pollen Ping [DNT]"] = {
399334,
},
["冰爆连击"] = {
399335,
399336,
399343,
},
["难闻的东西"] = {
399337,
},
["挖！"] = {
399339,
},
["阴险洞悉"] = {
399342,
},
["套住蜗牛"] = {
400739,
},
["Maintain Summon - Kalecgos [DNT]"] = {
399345,
399350,
399490,
},
["蜗牛套索"] = {
399347,
},
["[DNT]Summon Slime Object"] = {
399348,
},
["[DNT] To Tyrhold"] = {
399351,
},
["高爆浓汤"] = {
399489,
},
["Saza Option 1 [DNT]"] = {
399492,
},
["[DNT] Get Keg"] = {
399493,
},
["[DNT] Delete Items"] = {
399495,
},
["[DNT] Complete Clan Tracking Quest"] = {
399498,
},
["[DNT] Mid-quest Clan Removal"] = {
399652,
},
["到处都是颜料！"] = {
399654,
},
["物理冲击波"] = {
399655,
},
["丰盛的裂蹄肋排"] = {
399657,
},
["Consume Pollen [DNT]"] = {
399659,
},
["烧烤塔布肉排"] = {
399661,
},
["Bee Pollen Accept Aura [DNT]"] = {
399665,
},
["绿洲龙虾尾"] = {
399667,
},
["奇美洛克奶酪肉排"] = {
399669,
},
["平原陆行鸟腿"] = {
399670,
},
["香烤野猪肉"] = {
399671,
},
["莫库特滑翔机"] = {
399675,
},
["瓶装岩浆"] = {
399687,
399688,
},
["[DNT]粘液踪迹"] = {
399694,
},
["投掷鱼食"] = {
399700,
},
["变为欧莱"] = {
399696,
},
["优雅体面的幻容"] = {
399705,
},
["[DNT] Conversation - Q0 Accept"] = {
399706,
},
["法誓同调"] = {
399707,
},
["元素束缚失效"] = {
399720,
},
["[DNT] Summon Healing Wing"] = {
399727,
399728,
},
["狮心传承"] = {
399752,
},
["德拉诺的传承"] = {
399753,
},
["Timeline Scene  (DNT)"] = {
399733,
399751,
399775,
400046,
403847,
},
["Event if LQ07 Q01/02 Both Accepted [DNT]"] = {
399736,
},
["传送到档案馆"] = {
399740,
},
["[DNT] Summon Tank Wing"] = {
399741,
399742,
},
["(DNT) Rolie Molie Olie: Override Spells"] = {
399747,
},
["[DNT] Summon Red Dracthyr"] = {
399754,
399755,
},
["[DNT] Summon Blue Dracthyr"] = {
399756,
},
["[DNT] Summon Blue  Dracthyr"] = {
399757,
},
["阿莱克丝塔萨同行"] = {
399760,
},
["蜗牛飞跳！"] = {
399761,
},
["有所保留"] = {
399763,
},
["火山花"] = {
399765,
},
["Get Brew Ingredients Herbs [DNT]"] = {
399766,
},
["Get Brew Ingredients Lichen [DNT]"] = {
399767,
},
["Get Brew Ingredients Meat [DNT]"] = {
399768,
},
["[DNT] Fire Enchant Visual"] = {
399769,
},
["召唤蜗牛粘液滩"] = {
399771,
},
["召唤粘液滩"] = {
399772,
399776,
},
["Event if LQ07 Q01/02 Both Completed [DNT]"] = {
399778,
},
["[DNT] Boss Channel Knockback"] = {
399788,
},
["Portal Capture [DNT]"] = {
399934,
401332,
401333,
401334,
401682,
401686,
401694,
},
["搭乘载具——战斗时脱离"] = {
399939,
},
["[DNT] Ping All Summons"] = {
399945,
},
["Interact Alpha [DNT]"] = {
399946,
},
["图腾之焰"] = {
399947,
},
["Captured Event [DNT]"] = {
399952,
},
["flag credits [dnt]"] = {
399964,
},
["鱼篮"] = {
399970,
400013,
410942,
},
["[DNT] First Rebel Conversation"] = {
399971,
},
["[DNT] Second Rebel Conversation"] = {
399972,
},
["[DNT] Third Rebel Conversation"] = {
399973,
},
["[DNT] Fourth Rebel Conversation"] = {
399974,
},
["[DNT] Fifth Rebel Conversation"] = {
399975,
},
["[DNT] Vehicle tells Climber to Abandon"] = {
399982,
},
["召焰者仪式"] = {
399987,
},
["Summon Slime Game Object (DNT)"] = {
399988,
},
["[DNT] Complete Clean-up"] = {
399993,
},
["当头鱼棒"] = {
400007,
},
["Ursol's Wisdom [DNT]"] = {
400008,
},
["快挖"] = {
400020,
},
["掘入深处"] = {
400025,
},
["Senegos Goodbye (DNT)"] = {
400047,
},
["品鉴冬酿"] = {
400049,
},
["Bee Aggro Ping [DNT]"] = {
400051,
439529,
},
["傲之雾纱"] = {
400053,
},
["星月流转"] = {
400059,
},
["收集羽毛笔"] = {
400061,
},
["Channel: Arcane to Target AoE [DNT]"] = {
400064,
},
["[DNT] Skull Cosmetic Aura"] = {
400072,
},
["[DNT] Ping Whelp"] = {
400074,
},
["[DNT] Kill Credit: Habitat pieces"] = {
400075,
400309,
},
["[DNT] Hozen Pirate Cosmetic Aura"] = {
400076,
},
["怀柔成果"] = {
400087,
},
["(DNT) Rolie Molie Olie: Cancel Everything"] = {
400088,
},
["少昊之诫"] = {
400089,
},
["疑之诫"] = {
400097,
},
["气息总计1区域填满"] = {
400098,
},
["惘之诫"] = {
400100,
400116,
400117,
},
["惧之诫"] = {
400103,
},
["怒之诫"] = {
400106,
},
["怀柔成功——和平可期"] = {
400107,
},
["怀柔失败——至死方休"] = {
400108,
},
["为了无翼者！"] = {
400110,
},
["Teleport to Theramore and kill credit [DNT]"] = {
400114,
},
["元素激怒"] = {
400120,
},
["蜗牛之怒！"] = {
400121,
},
["10.0.5 - Generic - Storm - Weapon Enchant - High"] = {
400122,
},
["[DNT] Silverpine"] = {
400123,
},
["森林小径"] = {
400129,
},
["放下米里特"] = {
400130,
},
["嗅闻"] = {
400131,
411068,
},
["携带米里特"] = {
400133,
},
["飞旋切割"] = {
400135,
400138,
400144,
400159,
400161,
},
["[DNT] Storm Clickable Medium - Water"] = {
400136,
},
["鼹鼠人好友"] = {
400137,
},
["现身"] = {
400141,
},
["[DNT] Cleanup Action: Despawn Clones"] = {
400147,
},
["[DNT] Storm Clickable Medium - Fire"] = {
400148,
},
["[DNT] Storm Clickable Medium - Earth"] = {
400149,
},
["[DNT] Storm Clickable Medium - Air"] = {
400150,
},
["[DNT] Dig - Activate Objects"] = {
400156,
},
["狂野翻找"] = {
400157,
400162,
400164,
400172,
400173,
400230,
400234,
400436,
400940,
400942,
400945,
},
["Give Rep [DNT]"] = {
400166,
},
["[DNT] Summon Treasure Chest (LQM)"] = {
400168,
},
["[DNT] Collect Debris Kill Credit"] = {
400175,
},
["[DNT] Place Niffen"] = {
400176,
},
["[DNT] Follow - Summon"] = {
400182,
},
["与鲁伯特共同漫步"] = {
400189,
400302,
},
["[DNT] Push Keys"] = {
400195,
},
["[DNT] Drop Totem"] = {
400199,
},
["终结压制"] = {
400205,
},
["Ursoc's Strength [DNT]"] = {
400217,
},
["铁棘"] = {
400222,
400223,
},
["Any Artifact Collected [DNT]"] = {
400229,
},
["Create Orb Artifact [DNT]"] = {
400235,
},
["[DNT] Ebyssian Guardian"] = {
400236,
400238,
400503,
400504,
400780,
400782,
400907,
400910,
400988,
400989,
401036,
401037,
401062,
401063,
},
["Create Titan Artifact [DNT]"] = {
400237,
},
["再次与鲁伯特颠簸"] = {
400242,
401251,
409023,
409079,
409080,
409081,
},
["摧折"] = {
400254,
},
["巨龙灭火粉"] = {
400336,
},
["Frost Channel with small blue fireballs [DNT]"] = {
400285,
},
["导师牛的无尽智慧"] = {
400287,
},
["暴捶时间"] = {
400289,
},
["捡起水蛇"] = {
400293,
},
["[DNT] Collect Watersnake"] = {
400294,
},
["Mod Speed Flight Bonus - Increase [DNT]"] = {
400297,
},
["A Room without a View [DNT]"] = {
400298,
},
["回旋骨"] = {
400300,
400348,
400349,
400350,
400354,
403173,
403174,
403175,
403176,
403177,
403178,
},
["与鲁伯特漫步抵达"] = {
400304,
},
["熊怪语言"] = {
400307,
},
["屠龙者之眺"] = {
400308,
408167,
408173,
},
["RP Party Timeline Scene [DNT]"] = {
400311,
417311,
},
["水晶音叉"] = {
400312,
},
["闪光香料袋"] = {
400319,
},
["增幅的震鸣之石"] = {
400323,
},
["隐秘的低鸣螃蟹"] = {
400325,
},
["闪光的水晶书签"] = {
400327,
},
["强化的天然皮革"] = {
400328,
},
["兽人美酒"] = {
400329,
},
["觉醒的雪崩"] = {
400330,
400333,
400342,
},
["[DNT] Djaradin Elder Energy Controller"] = {
400341,
},
["10.1 Ch.2 - Kill Credit Conversation - opening conversation"] = {
400343,
},
["开放特质树"] = {
400345,
400346,
400365,
400366,
},
["创建特质配置"] = {
400347,
413203,
413218,
467301,
1213236,
1224708,
1248638,
1248719,
1248722,
1298481,
},
["休眠的生命之花种子"] = {
400351,
},
["Teleport to Winterspring and kill credit [DNT]"] = {
400352,
},
["奥术驱散符文"] = {
400353,
},
["Typhoon Strike"] = {
400355,
},
["召唤阴燃的猎犬"] = {
400356,
432691,
},
["远古仪式三叉戟"] = {
400357,
},
["骸骨猛击"] = {
400358,
400362,
400371,
},
["侏儒传声盒"] = {
400359,
},
["Despawn Stormlings"] = {
400361,
},
["融合力箍"] = {
400364,
},
["雪球测试"] = {
400369,
},
["坚石庇护"] = {
400372,
400373,
400374,
400375,
400376,
400378,
400443,
},
["风暴庇护"] = {
400380,
},
["位置置换器"] = {
400383,
400384,
400419,
400425,
400434,
},
["出战！"] = {
400385,
},
["剃刀般锋利的动物骨头"] = {
400388,
},
["[DNT] Raszageth - Corpse Transfer to Earth Platform"] = {
400389,
},
["莫库特传统风筝"] = {
400391,
},
["沃拉克西安的壁垒"] = {
400396,
},
["[DNT] Shaw Vanessa Stay awhile"] = {
400404,
},
["[DNT] Chat Bubble"] = {
400406,
435993,
435995,
443188,
470449,
1225777,
},
["浩劫冲击"] = {
400411,
},
["[DNT] Ping Vanessa"] = {
400408,
},
["[DNT] Shaw Vanessa Stay awhile START PING"] = {
400410,
400412,
400415,
},
["[DNT] Surigosa - Visage Transform"] = {
400414,
},
["沃拉克西安的守望之目"] = {
400416,
400423,
405024,
},
["[DNT] Wallclimb VFX"] = {
400418,
},
["[DNT] Growth Area"] = {
400421,
},
["转移位置"] = {
400424,
408285,
466604,
1217879,
1266207,
1266214,
},
["地狱射线"] = {
400430,
400431,
402547,
},
["Dragonrider Racing"] = {
400433,
},
["Wild Scavenging Aura [DNT]"] = {
400437,
},
["掌中流水"] = {
400438,
},
["掌中炽火"] = {
400441,
},
["试验性传送门"] = {
400448,
400451,
422251,
422253,
},
["[DNT] Call Climbers Center"] = {
400452,
409325,
},
["雪球载具测试"] = {
400457,
400458,
},
["观战结束"] = {
400464,
},
["物品腰带附魔：个人空间放大器"] = {
400465,
},
["胡辣汤炸弹"] = {
400466,
},
["召唤杜莱克"] = {
400469,
400470,
},
["[DNT] Out of Bounds"] = {
400471,
1279405,
1282447,
1286574,
},
["战术填装"] = {
400472,
473522,
1301406,
},
["Elemental Empowerment [DNT]"] = {
400479,
},
["崩岩顺劈"] = {
400481,
400482,
},
["[NYI] Start With Gold"] = {
400485,
},
["熔火锻炉"] = {
462950,
462971,
},
["屠龙者之哮"] = {
400492,
},
["乘坐滑翔机"] = {
400494,
400496,
},
["[DNT] Ride Taxi Drake"] = {
400495,
},
["[DNT] Sabellian Guardian"] = {
400505,
400506,
400779,
400781,
400909,
400912,
401038,
401040,
},
["[DNT] Windburst Missiles"] = {
400507,
400508,
400509,
400510,
},
["Wither Will"] = {
400511,
},
["炽烈难耐"] = {
400512,
400514,
404372,
},
["Maintain Summon - Sindragosa [DNT]"] = {
400520,
400521,
400522,
},
["疾风阔步"] = {
400523,
},
["任务推送"] = {
400524,
1271557,
1271597,
1271708,
},
["地图覆盖"] = {
400526,
400527,
},
["连斩之王"] = {
400530,
},
["森林之风"] = {
470581,
},
["[DNT] Ping Birds G03"] = {
400532,
400548,
},
["繁茂合成"] = {
400533,
422381,
},
["[DNT] Cutscene"] = {
400535,
467533,
467535,
},
["[DNT] Play Movie"] = {
400536,
427377,
1243091,
},
["[DNT] Ping Birds G01"] = {
400546,
427902,
},
["披甲幼龙"] = {
400549,
},
["碎裂之焰探险笔记"] = {
400550,
},
["Summon Vile Spirits Visual Periodic [DNT]"] = {
400556,
},
["永久假死（一小滩暗色血池，没有动画）"] = {
400557,
442423,
442425,
442426,
},
["Eon Dummy [DNT]"] = {
400564,
},
["自我定身——有延迟"] = {
400566,
410982,
},
["Event Trigger [DNT]"] = {
400570,
},
["Incense Burner Interacted [DNT]"] = {
400581,
},
["Ritual VFX [DNT]"] = {
400590,
},
["[DNT] Elemental Summons in Area Trigger"] = {
400591,
},
["[DNT] Sawing"] = {
400595,
},
["[DNT] Map Marker"] = {
400596,
},
["[DNT] Teleport Race 001"] = {
400599,
},
["[DNT] Teleport Race 002"] = {
400600,
},
["[DNT] Teleport Race 003"] = {
400601,
},
["[DNT] Teleport Race 004"] = {
400602,
},
["[DNT] Teleport Race 005"] = {
400604,
},
["Dragonwhelp Carry Cheese [DNT]"] = {
400617,
},
["[DNT]Room Center Area Trigger"] = {
400627,
},
["[DNT]Room Conduit 1 Area Trigger"] = {
400628,
},
["玄牛之魂"] = {
400629,
},
["虹吸誓言石"] = {
410245,
},
["[DNT] Get Ingredients"] = {
400648,
},
["Spawn In Visual [DNT]"] = {
400652,
},
["Grant 375 Artisan's Consortium Rep (DNT)"] = {
400654,
},
["Grant 125 Artisan's Consortium Rep (DNT)"] = {
400658,
},
["Grant 250 Artisan's Consortium Rep (DNT)"] = {
400660,
},
["Grant 500 Artisan's Consortium Rep (DNT)"] = {
400661,
},
["驭龙术"] = {
400666,
},
["[DNT] Tied"] = {
400677,
},
["湮灭之雨"] = {
400685,
},
["[DNT]Missing Incense Ghost Aura"] = {
400694,
},
["爆椒河豚"] = {
400695,
400701,
},
["暗影烈焰灼烧"] = {
400697,
400753,
407867,
470225,
},
["[DNT] VanCleef's Elixir of Speed"] = {
400699,
},
["在西部荒野的肖尔附近"] = {
400702,
},
["[DNT] Storm's Fury Event Completion"] = {
400704,
},
["[DNT] Mark of Wind"] = {
400706,
},
["[DNT] Mark of Lightning"] = {
400707,
},
["熔岩觉醒"] = {
449689,
},
["AI需要：攻击伙伴"] = {
400717,
},
["(DNT) Teleport to Zaralek Cavern"] = {
400718,
},
["(DNT) Falling"] = {
400720,
},
["[DNT] Fire Orb + Rocks Spinning"] = {
400738,
},
["[DNT]Cancel Snail Lasso Override Aura"] = {
400740,
},
["[DNT] WQ Suppression"] = {
400742,
},
["[DNT] Begin Blubberwall's Charge!"] = {
400749,
400754,
},
["掷靴风暴"] = {
400757,
404851,
404890,
404891,
404892,
404894,
},
["拾取训诫靴"] = {
400759,
},
["[DNT] Send Blue Crystal"] = {
400760,
},
["KCtP: Skip Funeral [DNT]"] = {
400765,
},
["KCtP: Lighting Pyre 1 [DNT]"] = {
400766,
},
["KCtP: Speak to Baine [DNT]"] = {
400767,
},
["活化财富"] = {
400770,
400771,
400772,
},
["不灭之誓"] = {
400773,
},
["[DNT]Room Conduit 2 Area Trigger"] = {
400774,
},
["[DNT]Room Conduit 3 Area Trigger"] = {
400775,
},
["[DNT]Room Conduit 4 Area Trigger"] = {
400776,
},
["充能挥斩"] = {
408403,
},
["动脉精准"] = {
400783,
},
["Keep Funeral Active [DNT]"] = {
400784,
1281585,
},
["亚贝鲁斯入口RP对话场景1"] = {
400785,
},
["[DNT] Spawn Spirits Event"] = {
400786,
400787,
},
["[DNT] Conversation - Ancestor Spirits"] = {
400791,
},
["灵魂访客"] = {
400792,
},
["AI施法：卡雷苟斯打开传送门"] = {
400794,
},
["未完成的石头傀儡"] = {
400797,
400798,
400799,
},
["前往查拉雷克洞窟的传送门"] = {
400802,
411122,
},
["不破之步"] = {
400804,
},
["Funeral Pyre Fire VFX [DNT]"] = {
400817,
},
["熵能瓦解"] = {
400818,
400819,
400824,
1247907,
},
["[DNT] Summon Toxic Watersnakes"] = {
400821,
},
["图腾投掷"] = {
400823,
},
["沃拉克西安的巨龙形态"] = {
400825,
},
["KCtP: Lighting Pyre 2 [DNT]"] = {
400830,
},
["[DNT] Totem Activated"] = {
400831,
},
["装扮投掷"] = {
400832,
},
["KCtP: Lighting Pyre 3 [DNT]"] = {
400833,
},
["KCtP: Lighting Pyre 4 [DNT]"] = {
400834,
},
["[DNT] Emberthal Scouts Kill Credit"] = {
400837,
},
["召焰者光束"] = {
400850,
},
["Full [DNT]"] = {
400851,
},
["驱除之力"] = {
400852,
400853,
},
["协助艾比西安"] = {
400855,
400856,
400861,
},
["Bunny Cosmetic [DNT]"] = {
400862,
},
["Ebyssian Visual [DNT]"] = {
400863,
},
["支线任务"] = {
400865,
},
["大喷嚏"] = {
400866,
400939,
400944,
400952,
},
["[NYI] Rerroller"] = {
400867,
},
["器件管理员"] = {
400868,
},
["[NYI] Resurrection Health Increase"] = {
400870,
},
["[DNT] Near Pringly"] = {
400871,
},
["释放水蛇"] = {
400872,
400873,
},
["[NYI] Potion Cooldown Reduction"] = {
400874,
},
["碧蓝结界"] = {
400875,
},
["裂骨撕咬"] = {
400877,
},
["[NYI] Offensive Spell Slot"] = {
400880,
},
["[NYI] Utility Spell Slot"] = {
400881,
},
["燃火攻势"] = {
400883,
400936,
},
["[DNT] Living Bomb"] = {
400888,
},
["先知的图腾"] = {
400890,
},
["强健"] = {
400893,
},
["抬升气泡"] = {
400895,
},
["浮空泡泡"] = {
400898,
},
["残存气泡"] = {
400900,
421911,
427707,
447024,
461106,
},
["英雄留步"] = {
400903,
},
["[DNT] Whelp Race Clean Up"] = {
400904,
},
["我马上就要抓到你啦！"] = {
400911,
400914,
},
["[DNT] Return To Daycare"] = {
400917,
},
["幸运洞察"] = {
400919,
},
["财宝猎人的玺戒"] = {
400923,
},
["嗜血角斗士"] = {
400924,
},
["机械头脑"] = {
400925,
},
["武库升级"] = {
400927,
},
["清爽遮阳镜"] = {
400930,
404137,
},
["虹吸辐射"] = {
400937,
},
["透体抓钩"] = {
406558,
},
["[DNT] Titan Radiation"] = {
400967,
},
["Attack [DNT]"] = {
400973,
400983,
406769,
409172,
409189,
},
["虹吸之力"] = {
400985,
1249041,
},
["狱钢装甲"] = {
411919,
411922,
},
["召唤元素投影"] = {
400987,
},
["退出竞赛"] = {
400997,
},
["Spear [DNT]"] = {
400998,
},
["[DNT] Whelp Race Complete"] = {
401000,
},
["扭曲奥秘"] = {
401003,
},
["移除长矛"] = {
401004,
401006,
401007,
401012,
401034,
404145,
406814,
},
["[DNT] Whelp Race Fireworks"] = {
401008,
},
["[DNT] World - Generic Camera Pan - With UI"] = {
401009,
},
["[DNT] Elemental Projection Visual Effects"] = {
401011,
},
["迅步"] = {
401013,
},
["第1波"] = {
401014,
},
["第2波"] = {
401015,
},
["第3波"] = {
401016,
},
["灾祸掠击"] = {
401022,
401998,
406222,
410848,
412277,
},
["Changing Anims [DNT]"] = {
401023,
},
["愈疗链接"] = {
401026,
401027,
},
["贝恩的正义"] = {
401029,
413972,
},
["Help [DNT]"] = {
401031,
},
["乱舞射击"] = {
401033,
1277571,
},
["奇迹复生"] = {
401043,
440674,
459151,
},
["欢庆！"] = {
401050,
},
["Fire Stalker Visual - Small [DNT]"] = {
401052,
414769,
},
["Teleport to Questgiver [DNT]"] = {
401053,
},
["Fire Stalker Visual - Medium [DNT]"] = {
401054,
414772,
},
["Fire Stalker Visual - Large [DNT]"] = {
401055,
},
["[DNT] Minor Energy Visual"] = {
401056,
},
["[DNT] Major Energy Visual"] = {
401057,
},
["强效能量"] = {
401059,
},
["斥候之眼"] = {
401060,
},
["拳手"] = {
401061,
},
["Ping Guardian [DNT]"] = {
401070,
},
["Ebyssian Mana [DNT]"] = {
401073,
},
["感应报警机器人3000型"] = {
401075,
},
["Cancel Guardian [DNT]"] = {
401076,
1214071,
},
["流水守护者"] = {
401081,
401082,
401083,
},
["石头溶解器"] = {
401094,
401196,
},
["暗影烈焰旋涡"] = {
401096,
},
["邪恶呢喃"] = {
402765,
403588,
410827,
},
["凤凰急袭"] = {
401108,
407681,
},
["[DNT] Kat Test Spell"] = {
401111,
},
["[DNT] Progress Selector"] = {
401114,
401221,
},
["[DNT] Summon Murlocs"] = {
401115,
},
["Kill Credit: Major Pylon"] = {
401117,
},
["召唤大滑"] = {
1275699,
},
["烈燃之矛"] = {
401400,
401401,
401407,
401452,
405686,
405835,
405849,
409749,
427294,
427318,
427321,
},
["[DNT] Snail Mount Speed 1"] = {
401120,
1279235,
},
["[DNT] Summon Enemies Objective 2"] = {
401121,
},
["狂刃风暴"] = {
401123,
401336,
401337,
},
["狂信处决"] = {
401124,
},
["腐化野兽"] = {
401125,
},
["狂野诡诈"] = {
401126,
},
["狂野之握"] = {
401128,
},
["暗影元素图腾"] = {
401129,
},
["腐水灵魄"] = {
401132,
404788,
404808,
404814,
409121,
},
["混乱之舞"] = {
401134,
405284,
405285,
},
["狂野之息"] = {
404430,
},
["[DNT] Snail Mount Speed 2"] = {
401137,
1279237,
},
["[DNT] Snail Mount Speed 3"] = {
401138,
1279238,
},
["[DNT] Snail Mount Speed 4"] = {
401139,
1279239,
},
["[DNT] Summon Snakes"] = {
401141,
},
["驻足逗留，开始对话"] = {
401146,
},
["焖燃大地"] = {
401147,
401156,
401160,
401175,
403289,
406861,
},
["[DNT] - Summon Big Fish"] = {
401151,
},
["青铜龙人LT副手"] = {
401157,
},
["召唤泰坦矩阵"] = {
401158,
},
["[DNT] Snail Yeah"] = {
401159,
},
["毒液弹幕"] = {
1273011,
},
["鳞长萨卡雷斯"] = {
401164,
},
["种族"] = {
401166,
},
["熟悉的面容"] = {
401172,
405279,
407504,
419340,
419364,
},
["[DNT] Elemental Snakes Check"] = {
401174,
},
["莱修克的熔火心脏"] = {
402314,
426908,
},
["熔火辐光"] = {
409898,
},
["Cancel Quaking on Self"] = {
401188,
},
["菲莱克事件——欧恩哈拉平原"] = {
401189,
401225,
},
["虚空护卫"] = {
401190,
},
["哮风漩涡"] = {
401191,
},
["[DNT] Whelp Daycare - Whelp Racing - Launch Boost - Black"] = {
401195,
},
["龙火炸弹架"] = {
401201,
401208,
},
["尖刺外壳"] = {
401209,
},
["Despawn Summoned Vehicle and Cancel Auras [DNT]"] = {
401210,
},
["结晶反射"] = {
401212,
},
["虚渺星瀚"] = {
410667,
},
["异样废料"] = {
401220,
},
["过于复杂的大火枪"] = {
401222,
},
["[DNT] Objective 1"] = {
401224,
},
["异样敏捷"] = {
401230,
},
["[DNT] Cameo Event Credit"] = {
401231,
},
["自动售货机"] = {
401235,
},
["金泥"] = {
401240,
},
["不确定"] = {
401247,
},
["泰坦重击"] = {
401248,
410240,
417339,
458320,
458327,
458329,
},
["Conversation: Ch05 Q02 Start [DNT]"] = {
401252,
},
["守护巨龙的雷霆旗帜"] = {
401262,
},
["沉重战锤"] = {
401258,
408873,
},
["重石急停"] = {
401260,
},
["大地意志"] = {
401261,
},
["尝试性的配方"] = {
401265,
},
["闪电显现"] = {
401266,
},
["Ebyssian Transform: Visage to Dragon [DNT]"] = {
401269,
401276,
411274,
},
["蠕虫炖块茎"] = {
401270,
},
["冬裘迅捷"] = {
401271,
},
["族裔之力"] = {
401272,
},
["Quest Accepted [DNT]"] = {
401273,
404037,
444314,
},
["寿命侵蚀"] = {
401282,
},
["[DNT] Barrier Visual"] = {
401283,
},
["[DNT] Start Conditioned Event - Wave 4"] = {
401284,
},
["第4波"] = {
401285,
},
["放！"] = {
401286,
401378,
},
["强化之焰"] = {
401287,
401288,
401290,
},
["永恒精华"] = {
401291,
401298,
401302,
},
["Ebyssian Transform: Dragon -> Visage [DNT]"] = {
401294,
401295,
},
["反制攻击"] = {
401296,
},
["踏风连击！"] = {
401307,
},
["反制愈疗"] = {
401310,
401311,
},
["狱钢狂戮"] = {
401328,
401331,
401335,
},
["劫持弩炮"] = {
401320,
},
["装饰 - 鱼入水时的水花"] = {
401323,
},
["腐化幼蝰蛇"] = {
401341,
},
["焚化之喉"] = {
401348,
401522,
404846,
},
["Ballista Destroy Self [DNT]"] = {
401351,
},
["纪元重现"] = {
411821,
},
["实验型巨龙背包"] = {
401367,
},
["加入龙鳞小队"] = {
401371,
401372,
},
["锐爪深痕"] = {
401370,
},
["烧烤坚果"] = {
401376,
},
["弩炮发射"] = {
401379,
},
["炽烈聚焦"] = {
401381,
},
["[DNT] Forbidden Memoire"] = {
401387,
},
["Fyrakk Approaching [DNT]"] = {
401388,
},
["Water [DNT]"] = {
401389,
401429,
401433,
401436,
},
["Earth [DNT]"] = {
401396,
401424,
401434,
401437,
},
["机械微光"] = {
401402,
401406,
},
["Kill Credit: Djaradin Barricade [DNT]"] = {
401408,
},
["Portal KC Ping [DNT]"] = {
401415,
},
["Air [DNT]"] = {
401416,
401430,
401435,
401438,
},
["黄沙重踏"] = {
401421,
},
["隐藏玩家"] = {
401426,
},
["[DNT]Conduit Energy WS Check"] = {
401439,
},
["Kill Credit: Djaradin Supplies [DNT]"] = {
401442,
},
["晶塔生命值——次要"] = {
401446,
},
["黑曜哨卫计时光环"] = {
401453,
},
["黑曜哨卫炮塔"] = {
401454,
},
["扭曲大地"] = {
401456,
401796,
402902,
407731,
},
["Kill Credit: Extinguish Fire [DNT]"] = {
401457,
406797,
},
["Fire [DNT]"] = {
401458,
405593,
409330,
442441,
},
["迅猛反制"] = {
401464,
},
["龙吟翔天"] = {
401469,
},
["烈焰瓶"] = {
401471,
},
["晶塔生命值——主要"] = {
401478,
},
["Fire Fighting Cancel [DNT]"] = {
401479,
},
["蜗牛网"] = {
401486,
},
["隔离"] = {
401493,
},
["[DNT] Cannot use Sacrifice"] = {
401494,
},
["老鼠"] = {
401497,
},
["坚强的卫士"] = {
401498,
},
["灼烧炸弹"] = {
401527,
401531,
401598,
401603,
402165,
402171,
},
["微光多彩宝珠"] = {
405620,
},
["Kill Credit: Primalist Portal [DNT]"] = {
401514,
},
["红玉共鸣"] = {
401516,
},
["青铜共鸣"] = {
401518,
},
["碧蓝共鸣"] = {
401519,
},
["翡翠共鸣"] = {
401521,
},
["Kill Credit if LQ07 Q05 Artifacts have been checked [DNT]"] = {
401529,
},
["Fire Shield [DNT]"] = {
401530,
},
["用睡眠替换站姿"] = {
401535,
},
["埋入雪中"] = {
401540,
},
["[DNT] Abandon Quest - Let the Healing Begin"] = {
401542,
},
["失落帝国的遗物"] = {
401546,
},
["[DNT] Return to Book"] = {
401548,
},
["生存盒"] = {
401557,
},
["消灭生物计数器"] = {
401569,
},
["消灭控制器计数器"] = {
401571,
},
["臭泥鱼气味"] = {
401577,
},
["警惕的游魂"] = {
401584,
},
["如龙活力"] = {
401614,
403267,
404576,
404577,
404637,
404638,
},
["替换我"] = {
401626,
},
["研究书典"] = {
401637,
401782,
401783,
401784,
401786,
},
["时光陷阱"] = {
401665,
401666,
405920,
405923,
406180,
406479,
406481,
407666,
},
["时间静滞"] = {
402618,
417544,
},
["向上振翅"] = {
401671,
},
["疯狂之缘的火盆"] = {
401692,
},
["抉择战刃雕文"] = {
401756,
},
["武装投掷雕文"] = {
401773,
},
["恶魔制造者消失"] = {
401781,
},
["向前漂浮"] = {
401795,
},
["腐化暗影"] = {
401854,
406729,
},
["烁光之涌"] = {
401811,
401822,
},
["熔火护盾"] = {
401858,
401867,
402066,
},
["崩塌碎石"] = {
401873,
447074,
447078,
},
["可连接的钢铁装甲"] = {
401887,
},
["发条走时"] = {
401909,
},
["失去伙伴"] = {
401938,
},
["弹力软泥"] = {
401983,
401985,
402295,
407165,
},
["恶心的液体"] = {
401989,
},
["法术升级"] = {
402060,
},
["指令：护卫"] = {
402086,
402088,
402089,
402095,
},
["已发现区域"] = {
402110,
},
["回响裂隙"] = {
402117,
402127,
403288,
411369,
},
["油滑试验"] = {
402153,
},
["黑曜洪流"] = {
402170,
402225,
},
["[DNT] Cancel Cooking UI Aura"] = {
402199,
},
["金矿块"] = {
402202,
},
["喷涌软泥"] = {
402209,
402212,
},
["黑曜共鸣"] = {
402221,
},
["学识之瓮"] = {
402240,
402244,
},
["熔火疮疤"] = {
402421,
407517,
},
["狱钢碎片"] = {
404419,
404420,
404553,
404555,
404587,
404588,
404589,
404591,
404593,
404595,
407491,
407493,
},
["防御！"] = {
402482,
},
["新波次"] = {
402504,
402530,
},
["得胜"] = {
402509,
},
["波次"] = {
402534,
},
["[DNT] The Remains of Tyr - Ping Aggro"] = {
402535,
},
["携带蜗牛邮件"] = {
402557,
},
["[DNT] - Exit Scenario on Delay"] = {
402559,
},
["充能之环"] = {
402584,
402595,
},
["奉上蓝色哈卡莱宝石"] = {
402586,
},
["[DNT] Cancel Snail Mail"] = {
402587,
},
["奉上黄色哈卡莱宝石"] = {
402588,
},
["奉上绿色哈卡莱宝石"] = {
402590,
},
["奉上红色哈卡莱宝石"] = {
402591,
},
["(DNT) Play Scene"] = {
402593,
},
["孢缚精华之瓶"] = {
402636,
},
["焚烧打击"] = {
402748,
},
["残暴回敬"] = {
402766,
402767,
},
["狂暴连打"] = {
402775,
402776,
},
["[DND] Increment Quests Completed Tracker"] = {
402788,
},
["碎裂尖刺"] = {
402800,
402805,
402807,
},
["龙鳞探险队特使任务解锁"] = {
402873,
},
["伊斯卡拉海象人特使任务解锁"] = {
402874,
},
["马鲁克半人马特使任务解锁"] = {
402875,
},
["瓦德拉肯联军特使任务解锁"] = {
402876,
},
["符文02激活"] = {
402878,
},
["符文01激活"] = {
402879,
},
["符文04激活"] = {
402880,
},
["符文03激活"] = {
402882,
},
["酷热激变"] = {
402910,
},
["岩石哨兵"] = {
402889,
},
["火成洪潮"] = {
402894,
},
["传送出宝库"] = {
402895,
},
["火成低潮"] = {
402896,
},
["火岩之怒"] = {
402897,
},
["火成落潮"] = {
402898,
},
["火成涌潮"] = {
402903,
},
["[DNT] 10.1 UG - Ch01 - D1 - Spot 1 (JSS)"] = {
402923,
},
["[DNT] 10.1 UG - Ch01 - D1 - Spot 2 (JSS)"] = {
402924,
},
["[DNT] 10.1 UG - Ch01 - D1 - Spot 3 (JSS)"] = {
402925,
},
["[DNT] 10.1 UG - Ch01 - D1 - Sabellian Found (JSS)"] = {
402933,
},
["熵增邪能之石"] = {
402934,
},
["不屈大地之石"] = {
402935,
403336,
},
["烁光黑曜之石"] = {
402936,
404941,
},
["流光铁肤之石"] = {
402938,
403376,
405001,
},
["晦思彩笔之石"] = {
402955,
405257,
},
["Q06b - Quest Push"] = {
402960,
},
["[DNT] Play Onyxia RTC"] = {
402962,
},
["风暴触媒"] = {
402963,
402965,
402967,
402970,
1291677,
},
["圣化护甲"] = {
402964,
},
["[DNT] Emberthal Guardian Despawn"] = {
402978,
},
["[DNT] 10.1 UG - Ch01 - D1 - Reach Wrathion (JSS)"] = {
402980,
},
["Self-Delete [DNT]"] = {
402982,
},
["熔火飞沫"] = {
407023,
},
["[DNT] End Quest"] = {
402990,
402991,
},
["[DNT] Dismount Windrider"] = {
403001,
},
["扎卡利火锅"] = {
403007,
},
["受祝福的勇士"] = {
403010,
},
["被遗忘的研究"] = {
403013,
403014,
403015,
},
["召唤蜜裘"] = {
403019,
403022,
403058,
407457,
},
["Test Rock Wall Phase"] = {
403023,
},
["燃烧的远征"] = {
403026,
405289,
},
["喷发护盾"] = {
403027,
403028,
},
["海盗之绳"] = {
403031,
403035,
403037,
468799,
},
["注能之矛"] = {
403048,
403051,
403056,
},
["布林萨赫赛来帮忙！"] = {
403050,
403053,
403060,
403062,
407263,
},
["[DNT] Listening to Conversation"] = {
403052,
},
["屈于腐蚀"] = {
405484,
406562,
409453,
},
["Package Dropped - Kill Credit"] = {
403065,
},
["艾比西安的巨龙形态"] = {
403068,
},
["注能之锤"] = {
403079,
403080,
},
["[DNT] Summon Sprouting Trees"] = {
403083,
403085,
403086,
},
["[DNT] Clessington Encounter RP Kill Credit"] = {
403084,
},
["[DNT] 10.1 Ch 1 - Temp IGC"] = {
403089,
},
["[DNT] 10.1 - Ch 01 - IGC Ended"] = {
403091,
},
["空中急停"] = {
403092,
403216,
403596,
},
["空中养息"] = {
403093,
},
["Despawn Clones [DNT]"] = {
403104,
423101,
},
["[DND] Summon Vehicle"] = {
403114,
},
["[DNT] 10.1 UG - Ch01 - A2 - Speak with the Aspects"] = {
403119,
},
["召唤隐秘的金鬃绒羊"] = {
403121,
},
["召唤隐秘的狂乱的珀鬃"] = {
403122,
},
["召唤隐秘的绒羊"] = {
403123,
},
["召唤隐秘的老年绒羊"] = {
403125,
},
["(DNT) Teleport to Dragon Nests"] = {
403129,
412077,
},
["[DND] Notify Player of Envoy Cooldown"] = {
403130,
},
["深沉猛击"] = {
403179,
},
["Water Phase Failure [DNT]"] = {
403180,
},
["蜗牛桶"] = {
403181,
},
["(DNT) Cancel Aura, End Client Scene"] = {
403182,
},
["[DNT] Cosmetic Aura: Shadowflame Ground Swirl 01"] = {
403183,
},
["[DNT] Cosmetic Aura: Shadowflame Ground Swirl 01 (2.00)"] = {
403184,
},
["[DNT] Create Clan Banner"] = {
403185,
},
["[DNT] Clear Clan and Set Frostwolf"] = {
403186,
},
["[DNT] Clear Clan and Set Warsong"] = {
403187,
},
["[DNT] Clear Clan and Set Blackrock"] = {
403188,
},
["[DNT] Clear Clan and Set Dragonmaw"] = {
403189,
},
["[DNT] Clear Clan and Set Bleeding Hollow"] = {
403190,
},
["[DNT] Clear Clan and Set Shattered Hand"] = {
403191,
},
["[DNT] Tar Pit"] = {
403198,
},
["Transform - Invisible [DNT] TO DEPRECATE"] = {
403204,
},
["侵蚀熔岩"] = {
403206,
},
["巨龙协调"] = {
403208,
},
["熔蚀核心"] = {
403210,
},
["[DNT] Currency - DISABLED"] = {
403211,
},
["奖励货币"] = {
403220,
},
["[DNT] Remove Guest of Honor & Booterang & Fade Back"] = {
403226,
},
["[DNT] Transition to Feast Self"] = {
403227,
},
["轻捷的小蜘蛛"] = {
403230,
},
["引导未知能量"] = {
403234,
403236,
403237,
403238,
},
["熔岩强化"] = {
403235,
},
["Abandon [DNT]"] = {
403242,
1232271,
1257083,
1284467,
1301773,
},
["使用抗毒剂"] = {
403254,
},
["扁平水晶"] = {
403260,
403261,
403262,
403263,
},
["[DNT] Summoning Elementals"] = {
403269,
},
["[DNT] Cover Spell"] = {
403271,
404828,
452184,
465430,
468729,
1225856,
},
["Brynnsahce Hold [DNT]"] = {
403274,
},
["[DNT] 10.1 - Ch 01 - C1 - A - Start Boss RP"] = {
403278,
},
["场景战役过渡——1——传送"] = {
403280,
},
["[DNT] Summon Stone"] = {
403281,
},
["身负巨石"] = {
403282,
406609,
407983,
408279,
409394,
},
["[DNT] Check Pet"] = {
403286,
403935,
411669,
411670,
411671,
411672,
411673,
411674,
411675,
411676,
411677,
411678,
411680,
411681,
411682,
},
["[DNT] Summon Fissure"] = {
403290,
},
["[DNT] Cancel Aura Nest Time"] = {
403291,
421870,
},
["[DNT] 10.1 UG - Ch01 - S1 - Battle RP Start"] = {
403293,
407137,
},
["Summon Monster [DNT]"] = {
424697,
424703,
1240255,
},
["修复暗影烈焰纹章"] = {
403297,
},
["奖券兑换"] = {
403298,
},
["熵能熔岩"] = {
403311,
},
["修复幼龙的暗影烈焰纹章"] = {
403313,
},
["修复魔龙的暗影烈焰纹章"] = {
403315,
},
["修复守护巨龙的暗影烈焰纹章"] = {
403318,
},
["混沌迷烟"] = {
403321,
},
["[DNT] 10.1 UG - Ch01 - C3 - C - Grand Fire Portal Destroyed"] = {
403330,
},
["S1 - Step Completed - Kill Credit"] = {
403331,
},
["[DNT] 10.1 UG - Ch01 - C4 - A - Earth Pylon Destroyed"] = {
403334,
},
["[DNT] 10.1 UG - Ch01 - C4 - B - Fire Pylon Destroyed"] = {
403335,
},
["[DNT] 10.1 - Ch 01 - C5 - A - Start Boss Fight RP"] = {
403337,
},
["亚贝鲁斯入口RP对话场景2"] = {
403340,
},
["[DNT] Inside Northshire Abbey (for barrier vis)"] = {
403341,
},
["Play RTC: Sarkareth [DNT]"] = {
403342,
},
["[DNT] Snail Speed!"] = {
403346,
},
["虚空锋爪"] = {
403358,
403360,
408448,
411236,
411242,
467908,
},
["Dragon transform swirly, blue [DNT]"] = {
403370,
},
["[DNT] Update Phases and Despawn Clones"] = {
403375,
},
["统御呼唤"] = {
403380,
408485,
},
["混沌呼唤"] = {
403382,
408487,
},
["苦难呼唤"] = {
403386,
},
["绷带，绷带，绷带"] = {
403390,
},
["[DNT] Get Flower"] = {
403394,
},
["阿里乌克击打"] = {
403395,
},
["酸性！"] = {
403401,
403411,
411804,
},
["碱性！"] = {
403402,
403410,
411805,
},
["紊乱传送"] = {
403406,
},
["亚贝鲁斯入口RP对话场景3"] = {
403409,
},
["非凡力量"] = {
403414,
462813,
1270330,
},
["[DNT] All Terrain Snail Area Trigger"] = {
403420,
},
["Pirate Time [DNT]"] = {
403438,
},
["[DNT]Elimination Protocol"] = {
403440,
},
["[DNT] Ping Snail"] = {
403444,
},
["[DNT] Quest Push - D1"] = {
403447,
},
["实验性淤泥"] = {
403449,
},
["闲聊"] = {
403451,
},
["灾变爆发"] = {
411841,
},
["[DNT] Heritage Ceremony"] = {
403454,
403648,
},
["逃脱水晶"] = {
403455,
403457,
403458,
404194,
411793,
412522,
},
["[DNT] Snail Up"] = {
403461,
},
["[DNT] Ping Emberthal 1"] = {
403463,
},
["[DNT] Ping Emberthal 2"] = {
403465,
},
["[DNT] Ping Emberthal 3"] = {
403466,
},
["[DNT] Ping Emberthal 4"] = {
403468,
},
["纳兹乌罗的洞见"] = {
403508,
411298,
},
["蜜裘大师级嗅闻"] = {
403482,
403485,
},
["星界构层"] = {
403484,
403490,
403493,
403496,
403510,
403527,
403623,
406974,
},
["Aura: Use Grinding Wheel [DNT]"] = {
403494,
},
["公正审判"] = {
403495,
},
["星宇飞升"] = {
403505,
403766,
403769,
403800,
403807,
403822,
},
["狂热者的赤诚"] = {
403509,
403512,
},
["冲刷永恒"] = {
403513,
403618,
403626,
404205,
405591,
406538,
},
["拉索隐形"] = {
403514,
},
["虚无之拥"] = {
403525,
403526,
},
["席卷之影"] = {
407699,
},
["烧灼猛击"] = {
406162,
406164,
406186,
406273,
408684,
408691,
411377,
},
["Siphon [DNT]"] = {
403544,
406458,
},
["巨龙之怒，泰蕾苟萨的寄魂杖"] = {
403552,
},
["碧蓝休眠"] = {
403553,
},
["开始仪式"] = {
405072,
405146,
405198,
405199,
406429,
408144,
408157,
408379,
412311,
427572,
},
["Maintain Summon: Emberthal [DNT]"] = {
403557,
},
["Aura: Emberthal in Trigger [DNT]"] = {
403558,
},
["耀斑元素"] = {
403565,
},
["炽烈释能"] = {
403566,
},
["狱火壁障"] = {
403571,
403574,
},
["[DNT] Return to Aberrus"] = {
403582,
},
["Spawn Tracking Test - Despawn Summons (ICR)"] = {
403590,
},
["召唤发条艾萨拉"] = {
403615,
},
["建造窗口：巨龙瓶剂大锅"] = {
403616,
},
["[DNT] Kalecgos Casting"] = {
403639,
},
["Create Phial of Tepid Versatility Q1 (DNT)"] = {
403640,
},
["Create Phial of the Eye in the Storm Q1 (DNT)"] = {
403641,
},
["Create Phial of Still Air Q1 (DNT)"] = {
403642,
},
["Create Phial of Icy Preservation Q1 (DNT)"] = {
403643,
},
["Create Iced Phial of Corrupting Rage Q1 (DNT)"] = {
403645,
},
["Wounded Tauren [DNT]"] = {
403646,
},
["[DNT] Scenario Transition - Temp RTC"] = {
403647,
},
["Scenario Transition - 3 - Credit"] = {
403649,
},
["Create Phial of Charged Isolation Q1 (DNT)"] = {
403651,
},
["[DNT] Ceremony Flag Tracking Quest"] = {
403652,
},
["语言：冬裘语"] = {
403660,
404600,
},
["知识：冬裘语"] = {
403661,
},
["[DNT] Cancel Heritage Ceremony"] = {
403663,
},
["落败"] = {
403669,
1268879,
1268880,
},
["超力重踏"] = {
403671,
405105,
410199,
},
["Create Phial of Static Empowerment Q1 (DNT)"] = {
403672,
},
["Create Phial of Glacial Fury Q1 (DNT)"] = {
403673,
},
["物质扰频器"] = {
403676,
403691,
404076,
},
["圣光的迅捷"] = {
403698,
},
["Player Choice: Envoy Quests [DNT]"] = {
403700,
},
["Choose Dragonscale Expedition [DND]"] = {
403701,
},
["Choose Iskaara Tuskarr [DND]"] = {
403702,
},
["Choose Maruuk Centaur [DND]"] = {
403703,
},
["Choose Valdrakken Accord [DND]"] = {
403704,
},
["萨卡雷斯"] = {
403707,
408480,
410521,
410522,
410527,
412548,
412558,
},
["[DNT] Start Public or Private Conversation 1"] = {
403708,
},
["疾驰弹幕"] = {
403710,
403722,
405422,
405425,
405482,
405483,
405485,
405486,
405497,
},
["猩红女王"] = {
403712,
},
["[DNT] My Conversation 1 was public!"] = {
403715,
},
["[DNT] CANCEL:  My Conversation 1 was public!"] = {
403716,
},
["萨贝里安的支援"] = {
403717,
403719,
403720,
},
["[DNT] Start Public or Private Conversation 2"] = {
403721,
},
["黑檀军团的卫护"] = {
403726,
},
["左镰斩"] = {
403731,
405228,
},
["梦境女士"] = {
403732,
},
["拉希奥的力量"] = {
403735,
403736,
403738,
},
["引燃怒吼"] = {
404975,
409853,
409854,
},
["[DNT] 10.1 UG - Ch01 - C1 - C - Grand Earth Portal Destroyed"] = {
403742,
},
["KCtP: Brave 1 Saved [DNT]"] = {
403744,
},
["炽热流星"] = {
407253,
},
["摧毁大地晶塔"] = {
403750,
403764,
},
["摧毁玩具"] = {
403751,
},
["携带大地之心"] = {
403754,
},
["摧毁玩具飞弹"] = {
403757,
},
["摧毁火焰晶塔"] = {
403759,
403763,
},
["KCtP: Brave 2 Saved [DNT]"] = {
403761,
},
["携带火焰之心"] = {
403762,
},
["时光之王"] = {
403773,
},
["酸性烟雾"] = {
403776,
},
["碱性烟雾"] = {
403780,
},
["引燃之羽"] = {
403786,
},
["凶猛扫击"] = {
403790,
},
["右镰斩"] = {
403794,
405230,
},
["步骤1D——结束对话"] = {
403797,
},
["步骤2C——结束对话——首领"] = {
403798,
},
["KCtP: Brave 3 Saved [DNT]"] = {
403799,
},
["步骤3A——火焰钥匙对话"] = {
403802,
},
["步骤3C——消灭火焰传送门守护者对话"] = {
403803,
},
["[DNT] Mining Boss Spawn Spell"] = {
403804,
},
["[PH] Conflagration"] = {
403806,
},
["步骤3B——获得大地钥匙对话"] = {
403809,
},
["快去找！"] = {
403811,
},
["步骤4——摧毁第一个晶塔对话"] = {
403812,
},
["快收拾！"] = {
403813,
},
["步骤4C——屏障瓦解对话"] = {
403817,
},
["复仇之剑"] = {
403826,
},
["步骤5A——进入首领场地对话"] = {
403829,
},
["汲取之力"] = {
403838,
},
["[DNT] 10.1 UG - Ch01 - C4 - C1 - Pylons Destroyed"] = {
403849,
},
["[DNT] Fishing Boss Spawn Spell"] = {
403854,
},
["Kill Credit: Ch05 Q05 End [DNT]"] = {
403865,
},
["备选能量条"] = {
403875,
},
["担惊受怕"] = {
403878,
403880,
403881,
411983,
},
["[DNT] Call Climbers at all Locations"] = {
403882,
},
["泰瓦恩前来救援"] = {
403886,
403887,
403888,
},
["[DNT] Lap Marker Kill Credit"] = {
403889,
},
["毒素扩散"] = {
403893,
},
["更多麻烦！"] = {
403891,
403897,
403902,
404153,
},
["[DNT] Track Markers"] = {
403896,
},
["隔绝现实"] = {
403903,
403964,
407936,
},
["(DNT) Play RTC"] = {
403909,
442339,
},
["[DNT] Enchanting Boss Spawn Spell"] = {
403911,
},
["吸收时空回忆"] = {
403913,
},
["开采金矿"] = {
403914,
404003,
},
["[DNT] Arcane Missile Spawn"] = {
403915,
},
["Skip Scene (DNT)"] = {
403917,
},
["传授记忆"] = {
403923,
},
["泰坦宝库个人镜像1"] = {
403928,
},
["深度专注"] = {
403949,
},
["[DNT]被摧毁"] = {
403951,
},
["[DNT] Leatherworking Boss Spawn Spell"] = {
403953,
},
["非活跃"] = {
403954,
},
["槌砧战术"] = {
403955,
},
["Powering Shield [DNT]"] = {
403957,
},
["拜金者"] = {
403958,
},
["持有大地符文"] = {
403961,
403969,
403972,
403980,
},
["铁潮唤醒"] = {
403966,
403967,
},
["审判者的愤怒"] = {
403975,
403976,
},
["心智碎片"] = {
403979,
403983,
403984,
403987,
403997,
},
["Galvanic Focus [DNT]"] = {
403985,
},
["[DNT]召唤拉希奥（亚贝鲁斯内）"] = {
403982,
},
["[DNT]召唤萨贝里安（亚贝鲁斯内）"] = {
403986,
},
["[DNT]拉希奥"] = {
403991,
},
["[DNT]萨贝里安"] = {
403994,
},
["Shield [DNT]"] = {
403995,
},
["营火便餐"] = {
403996,
},
["步骤1C——传送门摧毁线索对话"] = {
403998,
},
["缸体破裂"] = {
403999,
404006,
404025,
404031,
404032,
409184,
413030,
413088,
413255,
413256,
},
["[DNT] Tailoring Boss Spawn Spell"] = {
404001,
},
["步骤1C——传送门摧毁线索对话取消"] = {
404005,
},
["[DNT] Summon Scared Whelp"] = {
404009,
},
["(DNT) Start Conversation (Ignax)"] = {
404011,
1223257,
},
["Check Artifacts [DNT]"] = {
404013,
},
["翻潮者"] = {
404019,
404072,
},
["持有火焰符文"] = {
404026,
404028,
404029,
404030,
},
["Yellow Beam [DNT]"] = {
404034,
},
["深影歼灭"] = {
404068,
},
["Green Beam [DNT]"] = {
404041,
},
["开始鼹鼠人洞穴深掘教程[DNT]"] = {
404044,
},
["消灭传送门守护者西姆布拉"] = {
404049,
},
["[DNT] Spear Throw Random Location"] = {
404050,
},
["持有火焰钥匙"] = {
404052,
404053,
404054,
},
["(DNT) Bomb Countdown"] = {
404058,
},
["持有火焰传送门守护者的碎片"] = {
404061,
404339,
},
["持有大地钥匙"] = {
404064,
404065,
404066,
},
["消灭山崖护卫博达妮"] = {
404067,
},
["(DNT) Kill Credit - Djaradin Ballista Destroyed"] = {
404069,
},
["[DNT] Skinning Boss Spawn Spell"] = {
404071,
},
["[DNT] Drakonid Vat Spawn Slimes Ping"] = {
404073,
},
["破裂之缸"] = {
404075,
404082,
},
["[DNT] Blacksmithing Boss Spawn Spell"] = {
404077,
},
["生成失败的实验品"] = {
404084,
404085,
},
["[DNT] End Scenario Transition - Kill Credit"] = {
404086,
},
["[DNT] Scenario Transition - Teleport"] = {
404087,
411845,
412587,
418541,
418542,
},
["Q05 - 场景战役结束RTC"] = {
404088,
},
["千噬水虎鱼下巴"] = {
404113,
},
["大家伙碎屑"] = {
404114,
},
["海巨人肝油"] = {
404115,
},
["诺卢克的“万用”鱼粉"] = {
404116,
},
["发酵鲭鱼糊"] = {
404117,
},
["深渊鱿鱼墨汁"] = {
404118,
},
["岛屿蟹肉干"] = {
404119,
},
["鲈鱼之眼"] = {
404120,
},
["七重辣椒驼牛肉"] = {
404121,
},
["龙焰绒羊肉"] = {
404122,
},
["三次烤焦的猛犸肋排"] = {
404123,
},
["“火山”鸭肉"] = {
404124,
},
["绿莓"] = {
404125,
},
["新鲜的龙果"] = {
404126,
},
["多汁的灌木果"] = {
404127,
},
["风干的寒流簇叶"] = {
404128,
},
["精致的欧恩哈拉土豆"] = {
404129,
},
["油酥面团"] = {
404130,
},
["暗色索德拉苏斯可可粉"] = {
404131,
},
["四合一奶酪"] = {
404132,
},
["口粮：蝎肉大餐"] = {
404133,
},
["口粮：安德麦蚌肉杂烩"] = {
404134,
},
["口粮：西部荒野杂味炖肉"] = {
404135,
},
["口粮：龙息红椒"] = {
404136,
},
["[DNT] Rescue Aura Stack - Remove Single"] = {
404146,
},
["[DNT] Rescue Aura Stack"] = {
404147,
404150,
404151,
404174,
404175,
},
["[DNT] Rescue Obstacle Removed - Triple"] = {
404148,
},
["[DNT] Rescue Aura Stack - Rescued"] = {
404149,
},
["[DNT] Rescue Aura Stack - Remove Double"] = {
404155,
},
["[DNT] Rescue Aura Stack - Remove Triple"] = {
404156,
},
["强化神器"] = {
404158,
404254,
},
["Void Missile (DNT)"] = {
404160,
},
["Step 2 complete (DNT)"] = {
404162,
},
["[DNT] Remove Object"] = {
404165,
},
["移除货车"] = {
404166,
405094,
},
["[DNT] Rescue Obstacle Removed - Double"] = {
404168,
},
["虚空消失"] = {
404169,
},
["[DNT] Rescue Obstacle Removed - Single"] = {
404170,
},
["移除货车——无堆叠移除"] = {
404177,
},
["10.1 - Ch01 - B1 - Abandon Spell, Resets"] = {
404180,
},
["Black Dragon Missile (DNT)"] = {
404181,
},
["[DNT] 10.1 UG - Ch01 - B1 - Rescued Centaur"] = {
404182,
},
["掠地滑翔"] = {
404183,
404184,
405280,
},
["Earth Beam [DNT]"] = {
404185,
409699,
},
["Lava Beam [DNT]"] = {
404187,
409701,
},
["驳斥命运"] = {
404195,
404197,
404240,
},
["[DNT] Inscription Boss Spawn Spell"] = {
404198,
},
["炸-炸-炸弹？我的包里？！"] = {
404201,
},
["[DNT] Herbalism Boss Spawn Spell"] = {
404202,
},
["奥术锚点"] = {
404204,
},
["[DNT] D2 - Neltharian Relic 03 Conversation"] = {
404212,
},
["支配审判"] = {
404222,
},
["奈萨里奥的记录"] = {
404225,
404228,
404230,
},
["Pose (DNT)"] = {
404227,
},
["Cancel Pose (DNT)"] = {
404229,
},
["Elemental Start-up [DNT]"] = {
404234,
},
["[DNT] Crash Site"] = {
404236,
},
["Step 4 complete (DNT)"] = {
404242,
},
["[DNT] 10.1 Ch01 - D5 - ITN - Teleport"] = {
404244,
},
["[DNT] 10.1 Ch01 - D5 - ITN - Temp RTC"] = {
404245,
},
["Powering Shield 2 [DNT]"] = {
404247,
},
["[DNT] Engineering Boss Cosmetic Aura"] = {
404250,
},
["葬身海底"] = {
404256,
404257,
},
["包裹掉落"] = {
404261,
404262,
404263,
404264,
407259,
407260,
407261,
407262,
409024,
},
["[DNT] Engineering Boss Spawn Spell"] = {
404268,
},
["Cosmetic - Stun (no Head Swirl) Self"] = {
404281,
},
["Squishable [DNT]"] = {
404285,
404287,
},
["[DNT] Kill Credit - Tell Ebyssian What Happened"] = {
404286,
},
["Wearing Goggles [DNT]"] = {
404289,
},
["E1 - Tell Ebyssian What Really Happened - Kill Credit"] = {
404290,
},
["[DNT] Alchemy Boss Spawn Spell"] = {
404291,
},
["溺亡低语"] = {
404294,
404305,
},
["深入其中"] = {
404295,
404649,
},
["永恒龙之手绝技"] = {
404296,
410239,
},
["溶解软泥"] = {
404299,
404664,
},
["可以劈砍"] = {
404302,
404304,
},
["神圣仲裁者"] = {
404306,
406975,
406983,
},
["[DNT] Cooking Boss Spawn Spell"] = {
404309,
},
["卸肉"] = {
404314,
},
["[DNT] Jewelcrafting Boss Spawn Spell"] = {
404321,
},
["[DNT] Wall Crash"] = {
404323,
},
["Despawn Summons [DNT]"] = {
404324,
},
["S1 - 战斗RP开始，同伴对话"] = {
404325,
},
["投出大地符文"] = {
404326,
},
["投出火焰符文"] = {
404327,
},
["持有大地碎块"] = {
404328,
404329,
404330,
},
["步骤1D——结束对话——首领"] = {
404331,
},
["步骤2A——晶塔线索对话"] = {
404332,
},
["持有火焰碎块"] = {
404333,
404334,
404335,
},
["(DNT) Explosion and Knockback"] = {
404336,
},
["驻足聆听"] = {
404338,
416217,
436178,
449068,
1258030,
1258037,
1258063,
1277479,
1277521,
1287332,
1287334,
1287635,
1323978,
},
["(DNT) Explosion Trigger 01"] = {
404340,
},
["持有大地传送门守护者的碎片"] = {
404341,
404342,
},
["Abandon RP Conversation [DNT]"] = {
404343,
},
["(DNT) Explosion 02, Kill Credit"] = {
404355,
},
["(DNT) Explosion Trigger 02"] = {
404356,
},
["向善祷言"] = {
404357,
},
["抓取宝石"] = {
404359,
404362,
404397,
404699,
404700,
406938,
406939,
},
["扭动接近"] = {
404360,
},
["太远了"] = {
404361,
},
["软泥法术界面"] = {
404370,
404698,
},
["(DNT) Explosion 03, Kill Credit"] = {
404374,
},
["(DNT) Explosion 04, Kill Credit"] = {
404375,
},
["(DNT) Explosion 05, Kill Credit"] = {
404376,
},
["(DNT) Explosion Trigger 03"] = {
404378,
},
["(DNT) Explosion Trigger 04"] = {
404379,
},
["(DNT) Explosion Trigger 05"] = {
404380,
},
["扎卡利武官"] = {
404382,
408567,
410207,
411767,
412818,
412820,
},
["荒芜之花"] = {
404384,
404405,
404417,
},
["(DNT) Cancel Aura - B-b-bombs! In My Backpack?!"] = {
404386,
},
["Costumer"] = {
404387,
},
["猎手的鱼叉"] = {
404389,
},
["Free Kidnapped Niffen [DNT]"] = {
404391,
},
["残躯之血"] = {
404407,
404424,
404783,
404784,
404793,
407488,
408132,
408133,
},
["S1 - 开始/玩家载入对话"] = {
404410,
},
["Investigate Rubble [DNT]"] = {
404413,
},
["随机法术"] = {
404421,
},
["[DNT] 10.1 UG - Ch01 - C1 - C - Grand Earth Portal Down - Bouldani Ping"] = {
404434,
},
["圣光的正义"] = {
404436,
},
["[DNT] Teleport to Lower Platform"] = {
404438,
},
["离开软泥"] = {
404441,
404447,
},
["[DNT] 10.1 UG - Ch01 - C2 - B - Grand Fire Portal Down - Cimbra Ping"] = {
404444,
},
["立柱复原"] = {
404446,
407747,
},
["气息伪装"] = {
404450,
404495,
},
["[DNT] Starter Pirate Gear"] = {
404455,
},
["深渊吐息"] = {
404474,
},
["Shrink into Vial [DNT]"] = {
404457,
404484,
},
["疑团软垫"] = {
404460,
404462,
},
["S1 - 商讨计划的对话"] = {
404463,
},
["飞行模式：驭空术"] = {
404464,
},
["挑衅怒吼"] = {
404467,
423120,
},
["飞行模式：稳定"] = {
404468,
},
["改变飞行模式"] = {
404471,
},
["敌区考察"] = {
404475,
},
["Spawn Ghosts [DNT]"] = {
404476,
404625,
},
["步骤1C——宏伟的大地传送门摧毁线索对话取消"] = {
404478,
},
["[DNT] Cancel Summon Water Elemental Aura"] = {
404485,
},
["Drop Crystal [DNT]"] = {
404497,
},
["蓝宝石符文锁"] = {
404498,
},
["Drop Crystal Aura [DNT]"] = {
404500,
},
["空洞往忆"] = {
404689,
},
["空虚微光"] = {
404691,
},
["消除镜像"] = {
404510,
411047,
},
["大领主之怒"] = {
404512,
},
["Drop Rock  - Knockback  [DNT]"] = {
404524,
},
["Drop Rock [DNT]"] = {
404525,
},
["[DNT] Ground Shake"] = {
404527,
},
["[DNT] Carry basket"] = {
404531,
},
["[DNT] Tyr Silver Hand"] = {
404532,
},
["爆发陷阱"] = {
404537,
404765,
},
["[DNT] Throw Crystal"] = {
404535,
},
["[DNT] Ping Rebel"] = {
404538,
},
["共鸣之水"] = {
404539,
},
["远征打击"] = {
408385,
},
["元素超载"] = {
404546,
409190,
},
["[DNT] Overcharged Squirrel Explosion"] = {
404549,
},
["丢雪球"] = {
404554,
},
["Tracking Quest to Send Mailer [DNT]"] = {
404556,
},
["乐音符文锁"] = {
404559,
407945,
},
["沉船者"] = {
404562,
},
["Recipe Rat Escape Attempt (DNT)"] = {
404569,
404571,
404599,
},
["Create Jerky [DNT]"] = {
404580,
},
["屏障反冲"] = {
404585,
},
["[DNT] Snowball Animation Controller Aura"] = {
404590,
},
["[DNT] Snowball Animation - Freeze"] = {
404596,
},
["[DNT] Snowball Animation - Rotate"] = {
404597,
},
["Play RTC: 10.1 - Campaign - C2 - RTC A (YGR) [DNT]"] = {
404598,
},
["Play RTC: 10.1 - Campaign - C2 - RTC B (YGR) [DNT]"] = {
404602,
},
["Play RTC: 10.1 - Campaign - C2 - RTC C (YGR) [DNT]"] = {
404608,
},
["[DNT]样本箱突破物生成"] = {
404609,
},
["食谱鼠装备"] = {
404614,
},
["不破顽石"] = {
404615,
404631,
},
["Spawn Guard [DNT]"] = {
404623,
},
["切削气旋"] = {
404626,
404630,
},
["风元素"] = {
404628,
},
["暗影烈焰活力"] = {
404632,
406719,
},
["[DNT]拉希奥飞跃"] = {
404635,
},
["虹吸元素之力"] = {
404642,
},
["音速重拳"] = {
404648,
404659,
404665,
404678,
},
["左满舵"] = {
404654,
404675,
},
["[DNT] Cancel Pull Aura"] = {
404656,
},
["[DNT]萨贝里安飞跃"] = {
404668,
},
["艾菲薇丝塔的烟雾弹"] = {
404671,
},
["抓取燕子"] = {
404674,
},
["[DNT] Ride Serpent Drake"] = {
404682,
},
["上交任务[DNT]"] = {
404684,
},
["[DNT] Cheat to Phase 2"] = {
404686,
},
["[DNT] Kid hold sled"] = {
404693,
},
["(DNT) Start Conversation (To Dragon Nests)"] = {
404701,
},
["消释"] = {
404711,
},
["[DNT] Void Cosmetics"] = {
404714,
},
["Ebyssian Cleanup - Wrathion [DNT]"] = {
404716,
},
["[DNT] Rage Cosmetics"] = {
404718,
},
["[DNT] Squirrel Missile"] = {
404719,
},
["Ebyssian Cleanup - Sabellian [DNT]"] = {
404720,
},
["被召唤的烈焰"] = {
404723,
},
["Knockback + 1 sec stun Self  [DNT]"] = {
404725,
},
["Dracthyr Bully Name Override [DNT]"] = {
404729,
},
["[DND] Forbidden Racing: Reach North Complete Credit"] = {
404730,
},
["升涌突现"] = {
404737,
405215,
406025,
407255,
407256,
},
["大地的裂变粉碎"] = {
404740,
},
["哎呦！"] = {
404742,
436012,
1215576,
},
["惩戒律令"] = {
404752,
},
["Shimmermaw Trigger [DNT]"] = {
404761,
},
["Destroy [DNT]"] = {
404763,
413132,
},
["贪婪驱使"] = {
404764,
404802,
404804,
412656,
412657,
412658,
412660,
1242381,
1242382,
1242383,
1242384,
1242386,
},
["拉希奥之火"] = {
404766,
404767,
},
["空无打击"] = {
404769,
},
["速成班"] = {
404770,
404772,
404773,
404774,
404777,
404781,
404795,
},
["[DNT] Summon Flying Squirrel"] = {
404775,
},
["处决冲锋"] = {
404778,
404782,
404785,
405428,
},
["碾压大地"] = {
404780,
404938,
},
["菲莱克迫近"] = {
404790,
421621,
},
["[DNT] Cancel Release Snakes Button Aura"] = {
404791,
},
["[DNT] Invis Tyr"] = {
404810,
},
["惊惧船歌"] = {
404815,
},
["[DNT]Grant Effervesta Found Kill Credit"] = {
404816,
},
["行如流水"] = {
404915,
},
["[DNT]Trigger Queen to Walk"] = {
404823,
},
["[DNT]取消自我定身（萨贝里安）"] = {
404832,
},
["Gather Evidence [DNT]"] = {
404842,
},
["狂风抵抗"] = {
404853,
},
["伤害提高加速光环"] = {
404856,
},
["孢子看护者"] = {
405727,
405728,
405729,
},
["Belligerent Dracthyr Ping [DNT]"] = {
404860,
},
["掷靴风暴训诫靴"] = {
404862,
404888,
404893,
404895,
},
["[DNT] Updraft Trigger"] = {
404887,
},
["[DNT] Paint Pool"] = {
404918,
},
["喷涌齐发"] = {
404919,
404924,
404934,
},
["船长本职"] = {
404922,
},
["Captain's Duty [DNT]"] = {
404926,
},
["Captain's Lament [DNT]"] = {
404927,
},
["黑檀飞翼"] = {
404930,
},
["船长之怒"] = {
404932,
},
["腾空疾冲"] = {
404933,
},
["紫晶符文锁"] = {
404937,
},
["[DNT]Conduit Stalker Visual Aura"] = {
404944,
},
["额外天赋选择"] = {
404946,
},
["毁灭痛割"] = {
404947,
404951,
404978,
404979,
404980,
404981,
404982,
},
["熔岩位面"] = {
404950,
},
["召唤首席研究员赛托里安"] = {
404952,
},
["[DNT]取消自我定身（拉希奥）"] = {
404956,
},
["取消所有玩家的震荡"] = {
404964,
},
["[DNT]取消敬礼（利爪猎手卡薇亚）"] = {
404965,
},
["[DNT] Throw Rock Vehicle"] = {
404968,
},
["投掷注能器碎片"] = {
404970,
},
["[DNT] Infuser Shard Impact"] = {
404971,
},
["Burst [DNT]"] = {
404974,
},
["[DNT] Cancel Rock Vehicle Aura"] = {
404976,
},
["Captain's Demise [DNT]"] = {
404994,
404997,
404999,
},
["步骤2A1——摧毁火焰传送门线索对话"] = {
405000,
},
["步骤2B——宏伟的火焰传送门摧毁线索对话"] = {
405002,
},
["软泥吸收装置2000型"] = {
405006,
405032,
405038,
405054,
405104,
405190,
405200,
405217,
},
["召唤沃拉克西安"] = {
405007,
},
["拉扯风筝"] = {
405015,
},
["[DNT] Pull Kite Beam"] = {
405017,
},
["[DNT] Shaman Elemental Totem Vis"] = {
405021,
},
["Channel: Shadowlava [DNT]"] = {
405028,
},
["[DNT] Kite Explode"] = {
405035,
},
["[DNT] Kite Missile - 001"] = {
405039,
},
["炽烈腾飞"] = {
405040,
405041,
},
["不稳定的精华"] = {
405042,
405063,
407452,
408559,
412045,
413550,
1232578,
1292506,
},
["[DNT] Kite Missile - 002"] = {
405045,
},
["[DNT] Kite Missile - 003"] = {
405046,
},
["[DNT] Kite Missile - 004"] = {
405047,
},
["[DNT] Summon Wood Piece"] = {
405051,
},
["亚贝鲁斯入口RP对话场景5"] = {
405052,
},
["测试法术——DJT"] = {
405053,
},
["亚贝鲁斯入口RP对话场景6"] = {
405060,
},
["磅礴神力"] = {
405069,
405189,
405191,
1223650,
1223651,
1223663,
1225204,
1232112,
1232473,
1251892,
1252936,
},
["Area Trigger: Player Placement [DNT]"] = {
405071,
},
["缠缚暗影烈焰"] = {
405764,
405765,
405766,
},
["腐烂的帽子"] = {
405081,
},
["阴燃狂怒"] = {
406144,
},
["[DNT]播放场景——团队副本结局"] = {
405106,
412925,
},
["召唤者的好运"] = {
405107,
405149,
405150,
405151,
405152,
405153,
405154,
405155,
405156,
405157,
405158,
405159,
405160,
405161,
405170,
405172,
405173,
405174,
405175,
405176,
405178,
405179,
405180,
405181,
405182,
405183,
},
["硬壳妖术"] = {
406675,
},
["变质的宁铁矿脉"] = {
405120,
},
["变质的龙银矿脉"] = {
405121,
},
["柔光霍亨布墨花"] = {
405123,
},
["柔光泡粟花"] = {
405124,
},
["柔光虎耳草"] = {
405126,
},
["柔光歪扭树皮"] = {
405127,
},
["过载变质矿脉"] = {
405131,
405140,
},
["过载柔光草药"] = {
405134,
},
["战犬感知"] = {
405136,
},
["Generic Aura"] = {
405139,
423908,
423909,
424991,
426791,
426792,
426794,
1226686,
1226687,
1226688,
1227008,
1227015,
},
["[DNT] Summon Chilled Squirrel"] = {
405145,
},
["火山喷泉"] = {
405148,
},
["Test Spell 1 [DNT]"] = {
405162,
415420,
1223653,
1231365,
},
["致命锁定"] = {
405166,
},
["[DNT] Cosmetic State Dead"] = {
405186,
449719,
},
["[DNT]播放场景——抉择"] = {
405188,
},
["[DNT] Portal Effect: Seat of the Aspects"] = {
405192,
},
["[DNT] Unstable Eruption"] = {
405195,
},
["[DNT]进度：使用前往守护巨龙之座的传送门"] = {
405196,
},
["嗡鸣加剧"] = {
405197,
},
["宝珠激活"] = {
405201,
405202,
},
["填充之熊"] = {
405204,
},
["分叉电击"] = {
405207,
405213,
405214,
},
["[DNT] Mouse on Head"] = {
405208,
},
["[DNT] Intruders Become Aggressive (BRS)"] = {
405224,
},
["[DNT]Banish Nevroll"] = {
405234,
},
["龙族变形"] = {
405237,
},
["Sytorian Death [DNT]"] = {
405239,
},
["Teleport to Reorient Player [DNT]"] = {
405254,
},
["远古界门：禁忌离岛"] = {
405260,
},
["龙鳞的青睐"] = {
405261,
},
["Cancel Envoy Rep Buffs [DND]"] = {
405262,
},
["伊斯卡拉的青睐"] = {
405263,
},
["马鲁凯的青睐"] = {
405264,
},
["瓦德拉肯的青睐"] = {
405265,
},
["Kill Credit: Shadowflame Spark [DNT]"] = {
405270,
},
["恶心的大缸钓鱼"] = {
405274,
},
["奥术接合"] = {
405281,
405341,
},
["夹，猛夹！"] = {
405288,
},
["召唤恶心的大缸"] = {
405301,
},
["Patroclosa Dutiful Ping [DNT]"] = {
405302,
},
["s"] = {
405304,
},
["艾力马加入对话"] = {
405308,
},
["Phase: Not in Combat [DNT]"] = {
405309,
1218437,
},
["图腾强化"] = {
405313,
},
["Squishable Aura [DNT]"] = {
405318,
},
["锁定乘客1和2"] = {
405323,
},
["黑暗技艺"] = {
405327,
},
["铸造代币"] = {
405328,
},
["引燃恶意"] = {
405330,
},
["震地咆哮"] = {
405332,
405336,
405349,
},
["Hold Shield [DNT]"] = {
405338,
},
["Tauren Name Change [DNT]"] = {
405339,
},
["咄咄逼人的石蝰蛇"] = {
405342,
405344,
},
["Centaur Name Change [DNT]"] = {
405343,
},
["翠绿灌注"] = {
405352,
},
["Drop Shield [DNT]"] = {
405354,
},
["Scout Ping [DNT]"] = {
405357,
},
["展翅高飞！"] = {
405358,
412320,
},
["Lanceable [DNT]"] = {
405369,
405370,
1218595,
1218596,
1264504,
1264507,
},
["Arcane Appearance (DNT)"] = {
405373,
},
["标记任务并跳过战役"] = {
405374,
},
["[DNT] Ground Shadow Aura"] = {
405376,
},
["降下锁链"] = {
405377,
405379,
405380,
405384,
405386,
405387,
405399,
405400,
405401,
405402,
405403,
405404,
},
["传送到禁忌离岛"] = {
405381,
},
["Patroclosa Guilty Ping [DNT]"] = {
405382,
},
["暗焰污秽"] = {
406780,
},
["绿色光芒"] = {
405408,
},
["[DNT] Mushroom Visual"] = {
405411,
414597,
},
["喷涌图腾"] = {
405417,
405647,
406756,
406759,
},
["喷射水流"] = {
405419,
},
["猩红灌注"] = {
405421,
},
["Chapter Skip Prompt (DNT)"] = {
405429,
405585,
},
["幽暗焚烧"] = {
407293,
},
["战术破袭"] = {
405438,
406202,
406205,
406354,
406356,
406361,
406457,
406512,
406678,
413378,
},
["传送门传送"] = {
405442,
405443,
405445,
406803,
406808,
406810,
407306,
407307,
407308,
},
["时光灌注"] = {
405446,
},
["棱彩灌注"] = {
405451,
},
["原始灌注"] = {
405453,
},
["坚石灌注"] = {
405455,
},
["龙火陷阱"] = {
405459,
405466,
405731,
405736,
406539,
406704,
406709,
409480,
411188,
417223,
417225,
},
["跳跃4"] = {
405465,
},
["捕捉空气"] = {
405467,
},
["征战不休"] = {
405468,
},
["岩石虫幼体"] = {
405469,
},
["Rockworm Hatchling: Target Selector [DNT]"] = {
405472,
},
["Gauntlet Checker [DNT]"] = {
405475,
},
["Acid Spit: Target Selector [DNT]"] = {
405476,
},
["红玉之光"] = {
405477,
},
["[DNT] Ambergrease Visual"] = {
405479,
},
["绿龙军团的援助"] = {
405495,
},
["红玉巨龙军团"] = {
405487,
},
["[DNT]Deactivate All Dragonfire Traps"] = {
405488,
},
["不稳定喷吐"] = {
405492,
405586,
405600,
410019,
},
["[DNT] Disintegrate"] = {
405494,
},
["黑曜之光"] = {
405496,
},
["黑龙军团"] = {
405498,
},
["选择阿粉"] = {
405506,
},
["选择阿粘"] = {
405523,
},
["选择格瑞格"] = {
405529,
},
["踏风武僧10.1职业套装4件套"] = {
405544,
},
["武器战士10.1职业套装4件套"] = {
410191,
},
["召唤阿粉"] = {
405583,
405584,
},
["召唤格瑞格"] = {
405587,
405588,
},
["回收部件"] = {
405592,
408136,
},
["青翠之光"] = {
405594,
},
["熔岩漫溢"] = {
405595,
405596,
405676,
405678,
405679,
405689,
405690,
},
["绿龙军团"] = {
405598,
},
["碧蓝之光"] = {
405604,
},
["[DNT] Start Taxi Path"] = {
405605,
},
["碧蓝巨龙军团"] = {
405606,
},
["判罚处刑人"] = {
405607,
406157,
453433,
1253175,
},
["次级翡翠共鸣"] = {
405608,
},
["青铜之光"] = {
405609,
},
["青铜龙军团"] = {
405610,
},
["次级碧蓝共鸣"] = {
405611,
},
["次级青铜共鸣"] = {
405612,
},
["次级红玉共鸣"] = {
405613,
},
["金币目标"] = {
405614,
},
["次级黑曜共鸣"] = {
405615,
},
["伊格纳拉之怒"] = {
406585,
},
["Black Dragonflight Cover [DNT]"] = {
405624,
},
["啸天者"] = {
405625,
},
["彩蛋篮"] = {
405628,
},
["部署啸天者"] = {
405629,
},
["幻影魔饰：孢"] = {
405658,
},
["标记任务并跳过战役 - 同巢操戈"] = {
405662,
},
["传送到禁忌离岛（莫库特村）"] = {
405664,
},
["ICR - 火焰引导"] = {
405666,
},
["恒定之仇"] = {
405670,
405681,
405685,
},
["指令：喷发"] = {
405693,
405694,
},
["检查玩家 - 100码 - 检查引导"] = {
405700,
},
["回旋暗影烈焰"] = {
405709,
},
["就在附近"] = {
405703,
405725,
},
["[DNT] Kill Credit: Nest Pieces"] = {
405706,
405710,
405711,
405712,
405713,
},
["托诺的礼物"] = {
405714,
},
["携带灭火粉"] = {
405715,
},
["抛撒灭火粉"] = {
405716,
},
["砂石罐"] = {
405718,
},
["鼹鼠人臭气弹"] = {
405719,
405749,
405762,
},
["击碎始源之石"] = {
405721,
405774,
405777,
405906,
408818,
},
["犰狳驾驶基础"] = {
405722,
},
["向前助推"] = {
408096,
408661,
},
["回旋引擎"] = {
405726,
},
["奉上银色哈卡莱宝石"] = {
405730,
},
["奉上金色哈卡莱宝石"] = {
405732,
},
["奉上青铜哈卡莱宝石"] = {
405733,
},
["火炮生成[DNT]"] = {
405735,
405740,
405741,
405742,
405743,
405744,
405745,
},
["奉上紫色哈卡莱宝石"] = {
405738,
},
["奉上橙色哈卡莱宝石"] = {
405739,
},
["[DNT] Alexstrasza Advice Script"] = {
405753,
},
["滚动推进"] = {
405754,
},
["劲冲飞跃"] = {
405755,
407755,
},
["放弃RP对话[DNT]"] = {
405758,
},
["蕉炮齐射"] = {
405760,
405769,
405770,
406480,
406564,
406565,
406569,
406571,
406572,
406576,
406577,
406578,
406579,
406580,
406582,
406611,
406612,
406613,
406614,
406615,
406616,
406617,
406618,
406620,
406621,
406622,
406623,
406624,
406625,
406626,
406627,
406628,
406629,
406630,
406631,
406632,
406633,
},
["携带尸体[DNT]"] = {
405782,
},
["下去！"] = {
405784,
},
["4团火"] = {
405786,
},
["3团火"] = {
405787,
},
["2团火"] = {
405788,
},
["好臭！"] = {
405789,
},
["信号消失"] = {
405791,
},
["Blue Dragonflight Cover [DNT]"] = {
405792,
},
["1团火"] = {
405793,
},
["Bronze Dragonflight Cover [DNT]"] = {
405794,
},
["Green Dragonflight Cover [DNT]"] = {
405796,
},
["Summon Boarders [DNT]"] = {
405797,
},
["Chest Cover [DNT]"] = {
405800,
},
["拔出始源之石"] = {
405805,
406002,
},
["Kaboom! (DNT)"] = {
405806,
},
["少昊之诫 - 怒"] = {
405807,
},
["少昊之诫 - 疑"] = {
405808,
},
["少昊之诫 - 惧"] = {
405809,
},
["少昊之诫 - 惘"] = {
405810,
},
["[DNT] Disperse Shadowflame"] = {
405811,
405895,
},
["活化魔像"] = {
405812,
405816,
405877,
405878,
408194,
},
["塞格的黑暗塔罗牌"] = {
405815,
},
["[DNT] Ring Visual"] = {
405818,
},
["充能劈斩"] = {
405824,
1236348,
},
["[DNT] Whelp - Bronze"] = {
405836,
},
["[DNT] Whelp - Blue"] = {
405837,
},
["[DNT] Whelp - Green"] = {
405838,
},
["[DNT] Whelp - Red"] = {
405839,
},
["[DNT]图腾消失"] = {
405841,
},
["召唤砂石罐"] = {
405842,
411946,
411968,
411970,
411971,
},
["召唤罐子"] = {
405843,
},
["[DNT] Whelp Daycare - Whelp Racing - Bronze - Launch (OJF)"] = {
405844,
},
["[DNT] Whelp Daycare - Whelp Racing - Blue - Launch (OJF)"] = {
405845,
},
["[DNT] Whelp Daycare - Whelp Racing - Green - Launch (OJF)"] = {
405846,
},
["[DNT] Whelp Daycare - Whelp Racing - Red - Launch (OJF)"] = {
405848,
},
["礼券"] = {
405853,
},
["[DNT] Has Thrown Jar of Gravel Recently"] = {
405855,
},
["溢美之词"] = {
405857,
},
["Give Need to Self + Emote [DNT]"] = {
405859,
406107,
},
["彩蛋篮WD"] = {
405864,
},
["彩蛋篮VD"] = {
405865,
},
["彩蛋篮PD"] = {
405866,
},
["倒水"] = {
405872,
},
["[DNT] Periodic Summon"] = {
405875,
},
["Jump Aura [DNT]"] = {
405880,
405881,
},
["离开比赛"] = {
405882,
},
["激活龙火陷阱"] = {
405883,
405884,
405891,
405912,
406130,
411125,
},
["Rolling Out End Callout (DNT)"] = {
405897,
},
["召唤阿格鲁尔"] = {
405898,
405899,
407152,
407153,
408819,
408820,
},
["波尔希"] = {
405901,
},
["[DNT] Summon Area Denial"] = {
405903,
},
["[DNT] Periodic Summon Area Denial"] = {
405904,
},
["风视术"] = {
405907,
},
["Rooted (DNT)"] = {
405910,
},
["枯萎脆弱"] = {
405914,
413597,
},
["Create Phial of Elemental Chaos Q1 (DNT)"] = {
405916,
},
["时序口袋"] = {
405924,
405927,
},
["[DNT]Golem Dissolve In"] = {
405928,
},
["钙质化"] = {
405930,
},
["[DNT] Smelly Location Visual"] = {
405932,
},
["Create Sheridon Hastle Effects  [DNT]"] = {
405935,
},
["索克雷萨的诡计"] = {
405936,
},
["倾塌暗影"] = {
405939,
},
["炽火低翔"] = {
405961,
406059,
},
["时霎削割"] = {
405944,
},
["干扰结界"] = {
405949,
},
["萨格雷战技"] = {
405955,
},
["关闭龙火陷阱"] = {
405956,
},
["Flame Trail [DNT]"] = {
405958,
},
["先祖预见"] = {
405960,
},
["[DNT] Rare Announce"] = {
405964,
405973,
405975,
405978,
405979,
405980,
405981,
405982,
405983,
405984,
405985,
405986,
405987,
405988,
405989,
405990,
},
["Abandon (DNT)"] = {
405966,
406117,
406181,
408456,
409336,
409407,
457960,
1290778,
},
["飞翼腾跃"] = {
405967,
},
["坚鳞格挡"] = {
405969,
},
["扫尾直击"] = {
405971,
},
["残骸投掷"] = {
405976,
},
["[DNT] Unearthed Smelly Visual"] = {
405977,
406037,
406039,
406040,
406048,
},
["[DNT] Carrying Sack"] = {
405991,
465013,
},
["Create Charged Phial of Alacrity Q1 (DNT)"] = {
406003,
},
["Create Phial of Tepid Versatility Q2 (DNT)"] = {
406004,
},
["Create Phial of the Eye in the Storm Q2 (DNT)"] = {
406005,
},
["Create Phial of Still Air Q2 (DNT)"] = {
406006,
},
["Create Phial of Icy Preservation Q2 (DNT)"] = {
406007,
},
["Create Iced Phial of Corrupting Rage Q2 (DNT)"] = {
406008,
},
["Create Phial of Charged Isolation Q2 (DNT)"] = {
406009,
},
["Create Phial of Static Empowerment Q2 (DNT)"] = {
406010,
},
["Create Phial of Glacial Fury Q2 (DNT)"] = {
406011,
},
["Create Phial of Elemental Chaos Q2 (DNT)"] = {
406012,
},
["Create Charged Phial of Alacrity Q2 (DNT)"] = {
406013,
},
["Create Phial of Tepid Versatility Q3 (DNT)"] = {
406014,
},
["Create Phial of the Eye in the Storm Q3 (DNT)"] = {
406015,
},
["Create Phial of Still Air Q3 (DNT)"] = {
406016,
},
["Create Phial of Icy Preservation Q3 (DNT)"] = {
406017,
},
["Create Iced Phial of Corrupting Rage Q3 (DNT)"] = {
406018,
},
["Create Phial of Charged Isolation Q3 (DNT)"] = {
406019,
},
["Create Phial of Static Empowerment Q3 (DNT)"] = {
406020,
},
["Create Phial of Glacial Fury Q3 (DNT)"] = {
406021,
},
["Create Phial of Elemental Chaos Q3 (DNT)"] = {
406022,
},
["Create Charged Phial of Alacrity Q3 (DNT)"] = {
406023,
},
["Air Rune [DNT]"] = {
406028,
},
["Rune Lock Aura Clear All [DNT]"] = {
406030,
406063,
},
["巨石天降"] = {
406031,
406035,
406667,
406683,
},
["始源珠宝制作工具"] = {
406032,
},
["[DNT] Shell"] = {
406033,
},
["始源铁砧"] = {
406034,
},
["巨石粉碎"] = {
406036,
406038,
},
["[DNT] Activate"] = {
406042,
},
["[DNT] Trigger VFX"] = {
406044,
406060,
},
["Earth Rune [DNT]"] = {
406045,
},
["Fire Rune [DNT]"] = {
406046,
},
["Water Rune [DNT]"] = {
406047,
},
["攻击岩石虫"] = {
406049,
},
["[DNT] Fire Storm Boss Cosmetic Idle"] = {
406050,
},
["[DNT] Wind Gust"] = {
406051,
},
["[DNT] Smelly Location Agrul Ping"] = {
406052,
},
["召唤难闻的物体"] = {
406053,
},
["Wounded [DNT]"] = {
406056,
410173,
},
["[DNT] Totem Summon"] = {
406070,
},
["[DNT] Summon Weekly (ZCS)"] = {
406071,
},
["[DNT] Summon Bogg (ZCS)"] = {
406072,
},
["敲打"] = {
406073,
406074,
},
["Dig Complete - ALL [DNT]"] = {
406075,
},
["时空复位"] = {
406076,
1288240,
},
["啸天者基础"] = {
406079,
},
["迅捷升空"] = {
406080,
},
["维持原位"] = {
406081,
},
["部署滑翔翼"] = {
406082,
407527,
},
["[DNT] Launch Quest: Heritage Armors"] = {
406085,
},
["抚平狼心"] = {
406087,
406088,
406090,
406096,
413257,
},
["Air Marker [DNT]"] = {
406089,
},
["Earth Marker [DNT]"] = {
406091,
},
["Fire Marker [DNT]"] = {
406092,
},
["Water Marker [DNT]"] = {
406093,
},
["强化羽毛笔"] = {
406094,
},
["Rune Lock Aura Set Up [DNT]"] = {
406097,
},
["阿格鲁尔移动到信号位置"] = {
406103,
},
["朝这儿挖！"] = {
406104,
},
["卓格巴尔帮手"] = {
406105,
},
["Azuregos Arrives (DNT)"] = {
406115,
},
["[DNT] Tracking Quest: Human Heritage"] = {
406118,
},
["[DNT] Tracking Quest: Orc Heritage"] = {
406119,
},
["[DNT] Tracking Quest: Goblin Heritage"] = {
406121,
},
["[DNT] Tracking Quest: Worgen Heritage"] = {
406122,
},
["[DNT] Tracking Quest: Tauren Heritage"] = {
406123,
},
["蒸腾"] = {
406124,
},
["[DNT] Tracking Quest: Gnome Heritage"] = {
406126,
},
["[DNT] Tracking Quest: Blood Elf Heritage"] = {
406127,
},
["[DNT] Tracking Quest: Dwarf Heritage"] = {
406128,
},
["惊悚幻象"] = {
406133,
},
["[DNT] Loot Specialist Spawn Visual"] = {
406134,
},
["战利品遭窃！"] = {
406142,
473536,
},
["检查战利品"] = {
406143,
473535,
},
["暗影熔岩冲击"] = {
406332,
},
["KC: Papers 1 [DNT]"] = {
406148,
},
["KC: Papers 2 [DNT]"] = {
406149,
},
["KC: Papers 3 [DNT]"] = {
406150,
},
["十字军之心"] = {
406154,
},
["圣光教义"] = {
406156,
},
["神圣助攻"] = {
406158,
},
["熔岩漩涡"] = {
406160,
},
["龙鳞编目相机"] = {
406174,
406175,
406176,
},
["时光斩"] = {
406183,
},
["[DNT] Talking Head Conversation Step 1"] = {
406184,
},
["暗影烈焰结界"] = {
406201,
},
["[DNT] Air Storm Boss Cosmetic Idle"] = {
406203,
},
["[DNT] Talking Head Conversation Step 2"] = {
406204,
},
["[DNT]说话的脑袋对话步骤20"] = {
406211,
},
["[DNT]说话的脑袋对话步骤2"] = {
406216,
},
["治愈迸发"] = {
406217,
},
["Scene Over [DNT]"] = {
406223,
406239,
406245,
},
["[DNT] Water Storm Boss Cosmetic Idle"] = {
406230,
},
["Bone Attachment Aura [DNT]"] = {
406232,
},
["[DNT] Scenario Abandon"] = {
406235,
},
["[DNT] Abandon HAO Q01 Clean-up"] = {
406236,
},
["S1 - 战斗RP开始，首领对话"] = {
406249,
},
["Evidence Marker [DNT]"] = {
406256,
},
["[DNT] Whelp Tag Aura"] = {
406270,
},
["[DNT] Tag Perimeter"] = {
406271,
},
["落跑雏龙"] = {
406274,
406602,
},
["[DNT] Summon Obsidian Hatchling"] = {
406277,
},
["点击世界战利品物体时"] = {
406278,
},
["[DNT] Feeding"] = {
406281,
407333,
407334,
407335,
407336,
},
["梦境爆发"] = {
406282,
418095,
418113,
418114,
433832,
},
["Charged Whirl [DNT]"] = {
406285,
406339,
},
["[DNT] Endless Recompense"] = {
406290,
},
["[DNT] Lose/Gain Clothes Sound"] = {
406292,
},
["已获得群英会排名"] = {
406293,
},
["Create Circle [DNT]"] = {
406296,
},
["龙火之力"] = {
406309,
},
["水果龙希尔佳肴"] = {
406312,
410188,
},
["裂体奔袭"] = {
406315,
406317,
406318,
406358,
406362,
406365,
406370,
406372,
406373,
406999,
413076,
},
["[DNT] Djaradin Elder Energy Color Override"] = {
406316,
},
["外酥里嫩"] = {
406319,
406821,
},
["[DNT]Djaradin Elder Energy Power Up Visual"] = {
406320,
},
["Portal Detonation [DNT]"] = {
406323,
406340,
},
["[DNT] Cancel Terrified!"] = {
406325,
},
["Portal 01 Scene [DNT]"] = {
406327,
406462,
},
["Portal 02 Scene [DNT]"] = {
406328,
406463,
},
["Portal 03 Scene [DNT]"] = {
406329,
406464,
},
["Ancestor Ghost Visual"] = {
406331,
},
["Q04 - 火中灰烬"] = {
406335,
412518,
},
["[DNT] Earth Storm Boss Cosmetic Idle"] = {
406337,
},
["[DNT] Summon Azure Hatchling"] = {
406341,
},
["[DNT] DEBUG - Break Chain"] = {
406353,
},
["Totem Missiles [DNT]"] = {
406355,
406379,
},
["[DNT]调试——伊格纳拉飞行路线"] = {
406371,
},
["精通：时光旅行者"] = {
406380,
},
["Core Beams [DNT]"] = {
406386,
},
["[DNT] Summon Emerald Hatchling"] = {
406387,
},
["[DNT] Summon Bronze Hatchling"] = {
406388,
},
["[DNT] Summon Ruby Hatchling"] = {
406389,
},
["灵活漂移"] = {
406392,
},
["[DNT] Elemental Projection Despawn Visual"] = {
406394,
},
["[DNT] Helped Moth"] = {
406403,
},
["嗅觉防御"] = {
406404,
406405,
406406,
406407,
},
["[DNT] Choose Fire"] = {
406409,
},
["[DNT] Choose Air"] = {
406410,
},
["[DNT] Choose Earth"] = {
406411,
},
["[DNT] Choose Water"] = {
406412,
},
["湮灭微粒"] = {
406416,
},
["Remove Fruit Aura [DNT]"] = {
406417,
},
["碾压冲击"] = {
406431,
406806,
},
["[DNT] Balloon Ride End"] = {
406437,
},
["烟熏牛排口粮"] = {
406450,
},
["Remove Meat Aura [DNT]"] = {
406451,
},
["罗门非同凡响的盛宴"] = {
406453,
},
["紊乱的精华"] = {
406454,
406455,
},
["Remove Feast Aura [DNT]"] = {
406456,
},
["驱逐异己"] = {
406467,
406848,
},
["10.1 Campaign - Ch2 - Q1 - Kill Credit - Talk to Sabellian and Wrathion (YGR)"] = {
406469,
},
["黑洞之日"] = {
406472,
406473,
406474,
406475,
406482,
406486,
406503,
406654,
406658,
406665,
406668,
406672,
406673,
411679,
},
["血色护甲"] = {
406476,
},
["贪噬飞跃"] = {
406478,
406493,
406499,
406500,
},
["Set Health 50%, No Regen - Self [DNT]"] = {
406483,
},
["好友的鼓舞"] = {
406485,
406542,
},
["好友的爱意"] = {
406487,
406496,
406553,
},
["好友的愤怒"] = {
406488,
406584,
},
["好友的美餐"] = {
406489,
406548,
},
["香蕉爆破手"] = {
406495,
},
["[DNT] Summoned Hozen Pirate Cosmetic Aura"] = {
406501,
},
["Handy Stalactite [DND]"] = {
406502,
407481,
},
["10.1 Campaign -  Ch2 - Q1 - Kill Credit - Kickoff conversation"] = {
406505,
},
["奥术聚合"] = {
406510,
},
["子弹时间"] = {
406513,
},
["[DNT] Have Stolen"] = {
406515,
},
["恐惧裂隙"] = {
406516,
406517,
406525,
407046,
407196,
407198,
407199,
407200,
411926,
},
["[DNT] Wave Event Area Trigger Aura"] = {
406520,
447069,
464151,
1288039,
1288148,
1288352,
1288426,
1295801,
1295802,
},
["[DND] Riding Sled"] = {
406521,
},
["碧蓝突袭"] = {
406529,
},
["时间精华"] = {
406533,
},
["洞穴碎石落下"] = {
406535,
},
["S4 - 完成"] = {
406536,
},
["[DNT] I'm on a Boat"] = {
406540,
425827,
426006,
},
["[DNT] Ping Boat"] = {
406546,
425828,
1216440,
},
["[DNT]Pipe Beams"] = {
406551,
},
["[DNT] Disembark"] = {
406552,
425831,
426002,
},
["Timeline Scene [DNT]"] = {
406563,
419135,
},
["Dragon Breath [DNT]"] = {
406574,
406575,
},
["灼烧瘴气"] = {
406587,
},
["召唤伊格纳拉（北方）"] = {
406590,
},
["召唤伊格纳拉"] = {
406591,
},
["毁灭熔蚀"] = {
408070,
},
["大门伤害"] = {
406595,
},
["FX Testing - Aura State - Max A"] = {
406596,
},
["碧蓝回复"] = {
406598,
},
["大地守护者的庇佑"] = {
410728,
410729,
410730,
},
["[DNT] Bronze Tag Perimeter"] = {
406603,
},
["锻造的远古记忆"] = {
406604,
407191,
},
["贾拉丁吹嘘石板"] = {
406635,
406711,
406726,
},
["[DNT] Power Drain Visual"] = {
406619,
},
["[DNT] P2 Exit"] = {
406636,
},
["[DNT] Have Disguise"] = {
406638,
},
["痛苦试炼"] = {
406640,
},
["[DNT] Remove Disguise"] = {
406645,
442321,
},
["圣殿骑士之击"] = {
406646,
406648,
406656,
406693,
408275,
1266331,
},
["[DNT] Give Disguise"] = {
406649,
},
["统统乌克"] = {
406652,
406666,
},
["[DNT] Ping Footsoldier"] = {
406655,
},
["翻飞火屑"] = {
406659,
},
["10.1 - Professions - Blacksmithing - Legendary - Unlearn Crafter Legendary Recipe"] = {
406684,
},
["Reset Phase [DNT]"] = {
406700,
408527,
408701,
408874,
408877,
408879,
408880,
408882,
408884,
408890,
408892,
408895,
408896,
408898,
424837,
425854,
441499,
1217098,
},
["检查玩家 - 100码"] = {
406702,
406703,
1309566,
1309571,
},
["Construct (DNT)"] = {
406707,
},
["Spawn Boss [DNT]"] = {
406710,
},
["技高一筹"] = {
406713,
},
["召唤冒险者"] = {
406733,
},
["显露巨龙之魂"] = {
406737,
},
["[DNT] Sequenced Conversation"] = {
406738,
1292423,
1294950,
},
["[DNT] Arcane Teleport"] = {
406739,
},
["[DNT] First Taunt"] = {
406740,
},
["[DNT] Second Taunt"] = {
406741,
},
["[DNT] Third Taunt"] = {
406742,
},
["[DNT] Despawn Djaradin Elder World Bosses"] = {
406751,
},
["熔岩球"] = {
406757,
408517,
412161,
414586,
},
["召唤魔怪"] = {
406758,
406760,
},
["[DNT] Arcane Barrier"] = {
406763,
408695,
},
["Open Window: Cave Dive Root [DNT]"] = {
406773,
},
["飞魂踢"] = {
406774,
406775,
406776,
},
["怒意渐涨"] = {
406778,
},
["[DNT] Arcane Spheres"] = {
406781,
1217230,
},
["大地拜荒者引导"] = {
406786,
412167,
412590,
412605,
},
["彩蛋篮SD"] = {
406787,
},
["Epilogue Scene (DNT)"] = {
406790,
},
["轻轻推动"] = {
406796,
},
["掠食专注"] = {
406798,
406802,
448691,
448698,
},
["拉里的测试"] = {
406805,
},
["大力推动"] = {
406812,
},
["极限猛推"] = {
406816,
411222,
},
["熔火浪潮"] = {
406817,
406818,
406819,
406820,
406822,
},
["EOB阻挡"] = {
406825,
},
["S2 - 拉希奥/萨贝里安斗嘴A"] = {
406829,
},
["S3 - 拉希奥/萨贝里安斗嘴B"] = {
406830,
},
["S3 - 拉希奥/萨贝里安斗嘴C"] = {
406831,
},
["S4 - 拉希奥/萨贝里安斗嘴D"] = {
406832,
},
["愤怒复仇"] = {
406835,
1241958,
},
["Handy Hook [DND]"] = {
406836,
407114,
408010,
},
["勇冠印记"] = {
406837,
},
["火焰拜荒者引导"] = {
406838,
412175,
412211,
412584,
},
["Wrathion Swoop - Kill Credit"] = {
406839,
},
["Handhold Mark [DND]"] = {
406841,
},
["[DND] Check Nearby Handhold Marks"] = {
406842,
},
["[DND] Remember Handhold Mark"] = {
406843,
406845,
406846,
},
["[DND] Forget Handhold Marks"] = {
406844,
},
["负面反馈"] = {
406847,
410917,
410918,
},
["战场"] = {
406850,
406959,
406960,
415217,
415218,
415219,
415220,
417859,
420733,
},
["弥散营地世界任务对话02"] = {
406853,
},
["弥散营地世界任务对话03"] = {
406855,
},
["[DNT] Smell Choices Active"] = {
406856,
},
["[DNT] Cancel Phase Aura"] = {
406857,
},
["锁定乘客4"] = {
406867,
},
["紧急救援"] = {
406869,
},
["迅猛奔袭"] = {
406873,
406874,
406875,
406876,
406903,
},
["[DNT] Sniff - No Targets"] = {
406877,
},
["助火英气"] = {
406879,
406885,
},
["[DNT] Summon Kelp Elemental"] = {
406880,
},
["[DNT] Summon Lasher"] = {
406881,
417629,
},
["[DNT] Summon Mechanical"] = {
406882,
},
["[DNT] Summon Badger"] = {
406883,
},
["[DNT] Summon Sulfur Worm"] = {
406884,
},
["碧火之约"] = {
406888,
},
["狂野涌动"] = {
406890,
},
["[DNT] Close to Smell"] = {
406892,
},
["[DNT] Close to Smell 2"] = {
406893,
},
["Self-Kill [DNT]"] = {
406894,
472284,
},
["愈复甲质"] = {
406907,
},
["[DNT] Rune Effect"] = {
406912,
},
["Event if LQ07 Q03b/04 Both Accepted [DNT]"] = {
406913,
},
["点燃！"] = {
406914,
},
["[DNT] Kill Credit: Clue"] = {
406932,
},
["[DNT] Paint Pool Green"] = {
406948,
},
["涂成红色"] = {
406950,
},
["[DNT] Paint Pool Red"] = {
406952,
},
["[DND] Envoy Task Timer"] = {
406955,
},
["[DND] Envoy Task Timer Visible"] = {
406956,
},
["时间流"] = {
406958,
406961,
409965,
410085,
412730,
413071,
413163,
413164,
413186,
413197,
413201,
413325,
413392,
413642,
414383,
415787,
415804,
415806,
415808,
417407,
417470,
417471,
417483,
417502,
417865,
419943,
420020,
420738,
420773,
421079,
424299,
454826,
},
["制造飞逝元素究极强能药水"] = {
406966,
406967,
406968,
},
["强弩烈焰"] = {
406969,
406976,
411711,
411712,
411871,
},
["[DNT] Coalescing Soul"] = {
406987,
},
["10.1 - Professions - Jewelcrafting - Legendary - Unlearn Crafter Legendary Recipe"] = {
406996,
},
["迸射流星"] = {
407003,
},
["召唤自动防御宝珠"] = {
407004,
},
["“易投”极性炸弹"] = {
407006,
},
["活力狂风"] = {
407009,
},
["禁忌比目鱼"] = {
407018,
},
["Kill Credit to Tap List [DNT]"] = {
407021,
},
["[DNT]播放场景——UEP"] = {
407022,
},
["耀火风暴"] = {
407219,
},
["粘稠焦油炸弹"] = {
407028,
407031,
407032,
407033,
},
["扎卡利之怒"] = {
407030,
},
["召唤珀油"] = {
407034,
},
["隐迹虚空"] = {
407036,
410200,
},
["现实触及"] = {
407037,
411518,
},
["(DNT) Scouting Scope"] = {
407038,
},
["强化暗影"] = {
407039,
},
["灼疗祷告"] = {
407041,
},
["射击乌克"] = {
407045,
},
["[DNT] Summon Smelly Bag"] = {
407052,
414398,
},
["熏天气味"] = {
407056,
1276078,
},
["Despawn All Clones, Cancel Aura, Cancel Conversation [DNT]"] = {
407059,
},
["敬奉烈火"] = {
407060,
407061,
},
["持有材料"] = {
407064,
1276069,
},
["急促圣光"] = {
407065,
407067,
},
["Q04 - Inspect Broken Spear - Kill Credit"] = {
407070,
},
["Q04 - Inspect Pile of Ashes - Kill Credit"] = {
407071,
},
["Q04 - Help Bury Centaur - Kill Credit"] = {
407072,
},
["Tracking Quest [DNT]"] = {
407075,
407076,
407078,
407079,
407083,
407084,
441842,
441843,
465734,
},
["埋葬勇敢的席卡尔半人马"] = {
407081,
},
["铁匠的回忆"] = {
407082,
},
["慷慨干酪"] = {
407515,
},
["伏击开始001"] = {
407091,
},
["伏击结束001"] = {
407094,
},
["(DNT) Carrying Crate"] = {
407103,
},
["[DNT] Summon Rock Worm"] = {
407104,
},
["剧烈震荡"] = {
407110,
},
["[DNT] Runestone"] = {
407113,
},
["Shadowflame RP bolt [DNT]"] = {
407115,
},
["[DND] Sheathe Grappling Hook"] = {
407117,
},
["[DND] Grappling Hook Visual"] = {
407118,
},
["[DND] Launch Grappling Hook"] = {
407119,
},
["集结怒吼"] = {
407124,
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
["龙锻装甲"] = {
407127,
},
["Drop Sword [DNT]"] = {
407128,
},
["Drop Helmet [DNT]"] = {
407133,
},
["S1 - Battle RP Set Up - Credit"] = {
407135,
},
["Drop Breastplate [DNT]"] = {
407136,
},
["[DNT] RTC - TSC"] = {
407138,
},
["Drop Shoulder [DNT]"] = {
407139,
},
["Drop Gloves [DNT]"] = {
407141,
},
["龙锻军武"] = {
407143,
},
["得意洋洋的珀鬃幼狐"] = {
407145,
},
["[DNT] Tracking Quest Check"] = {
407151,
},
["[DNT] Test Sound VO with Stereo Sweetener"] = {
407155,
},
["[DND] Special Handhold"] = {
407158,
},
["荒芜回收"] = {
407159,
},
["奔袭之暗"] = {
407160,
410984,
},
["无瑕的凝结龙晶"] = {
407161,
},
["伏击开始002"] = {
407162,
},
["投掷气味泡泡"] = {
407163,
407349,
407423,
407435,
},
["伏击结束002"] = {
407164,
},
["卓越的秩序重校器"] = {
407170,
},
["10.1 - Professions - Engineering - Legendary - Unlearn Crafter Legendary Recipe"] = {
407171,
},
["[DNT] Ping Wave Controller (Start)"] = {
407172,
},
["传送到晶歌森林"] = {
407175,
},
["珠宝匠的回忆"] = {
407178,
},
["工程师的回忆"] = {
407179,
},
["接住气味泡泡"] = {
407183,
407424,
407436,
},
["投掷露盖菇"] = {
407184,
},
["Kill Credit Backup [DNT]"] = {
407185,
},
["Kill Credit: Wave Start [DNT]"] = {
407188,
},
["投掷臭泡"] = {
407190,
407352,
407425,
407438,
},
["珠宝加工的远古记忆"] = {
407194,
},
["工程学的远古记忆"] = {
407195,
},
["蜡烛持有者"] = {
407206,
},
["[DNT] Mushrooms in Box Visual"] = {
407209,
},
["利爪之攫"] = {
407211,
407212,
407230,
},
["[DNT] Total Progress"] = {
407224,
},
["[DNT]1当前弹跳"] = {
407225,
},
["[DNT] Carrying Black Egg"] = {
407227,
},
["[DNT] Cancel Carrying Black Egg"] = {
407228,
},
["[DNT]奖励进度"] = {
407229,
},
["[DNT] Carrying Obsidian Hatchling"] = {
407231,
},
["[DNT] Cancel Carrying Black Egg + Summon"] = {
407232,
},
["传送到塞拉摩"] = {
407233,
},
["可疑的孢子"] = {
407237,
407240,
407241,
},
["[DNT]兔子周期性备份检查"] = {
407238,
},
["[DNT] Client Scene: EEE"] = {
407239,
},
["守护巨龙的青睐"] = {
407243,
},
["长老之怒"] = {
407245,
407258,
},
["香蕉旋风"] = {
407250,
1240350,
},
["Kill Credit: Wave Complete [DNT]"] = {
407252,
},
["[DNT] Carrying Red Egg"] = {
407266,
},
["[DNT] Cancel Carrying Red Egg"] = {
407267,
},
["[DNT] Carrying Ruby Hatchling"] = {
407268,
},
["Event if LQ07 Q06 Ready to Turn in [DNT]"] = {
407269,
},
["[DNT] Cancel Carrying Red Egg + Summon"] = {
407270,
},
["[DNT] Carrying Bronze Egg"] = {
407271,
},
["[DNT] Carrying Green Egg"] = {
407272,
},
["[DNT] Carrying Blue Egg"] = {
407273,
},
["[DNT] Cancel Carrying Bronze Egg"] = {
407274,
},
["与藏宝海湾交好"] = {
407275,
},
["[DNT] Cancel Carrying Green Egg"] = {
407276,
},
["[DNT] Cancel Carrying Blue Egg"] = {
407277,
},
["[DNT] Carrying Bronze Hatchling"] = {
407278,
},
["[DNT] Carrying Emerald Hatchling"] = {
407279,
},
["[DNT] Carrying Azure Hatchling"] = {
407280,
},
["[DNT] Cancel Carrying Bronze Egg + Summon"] = {
407281,
},
["[DNT] Cancel Carrying Green Egg + Summon"] = {
407282,
},
["[DNT] Cancel Carrying Blue Egg + Summon"] = {
407283,
},
["[DNT] Garrison: Fix-Up Script"] = {
407286,
},
["狂刀飞扇"] = {
407289,
},
["拉希奥走开——消灭进度"] = {
407291,
},
["离开载具信号召唤[DNT]"] = {
407301,
},
["装饰——虚空元素生成[DNT]"] = {
407305,
},
["查拉雷克光芒"] = {
407319,
},
["[DNT]激活压力板"] = {
407322,
},
["查拉雷克光尘"] = {
407326,
},
["更新区域光环"] = {
407339,
},
["[DNT]推动战利品钥匙"] = {
407342,
},
["[DNT] Fenris Isle"] = {
407344,
},
["接住臭泡"] = {
407350,
},
["[DNT]2当前弹跳"] = {
407353,
},
["幼年岩浆爪重踏"] = {
407355,
},
["幼年岩浆爪光环"] = {
407356,
},
["静滞[DNT]"] = {
407358,
},
["[DNT] Update"] = {
407360,
407727,
418111,
421584,
},
["S2——大地传送门1——开启"] = {
407361,
},
["S3——火焰传送门1——开启"] = {
407362,
},
["S3——火焰传送门2——开启"] = {
407363,
},
["古怪残迹"] = {
407364,
},
["S3——火焰传送门3——开启"] = {
407365,
},
["食谱鼠试图逃跑（DNT）"] = {
407367,
407368,
407370,
},
["[DNT]调试奈萨阶段"] = {
407374,
},
["Kill Credit: Shield 1 [DNT]"] = {
407375,
},
["沃拉克西安对话"] = {
407376,
407384,
407386,
407387,
},
["消灭进度：护盾2[DNT]"] = {
407377,
},
["风暴短旅"] = {
407378,
},
["召唤游侠"] = {
407380,
407383,
},
["烈焰短旅"] = {
407381,
},
["克许哈格结束"] = {
407382,
},
["大地短旅"] = {
407385,
},
["Destroy Quest Item: Renown 11 (Forbidden Reach)"] = {
407388,
},
["编目员的相机[DNT]"] = {
407392,
},
["[DNT] Kite Piece Invis"] = {
407394,
},
["混乱释能"] = {
407395,
407396,
407398,
},
["[DNT]触发让西纳姆走动"] = {
407397,
},
["[DNT] Slow 60%"] = {
407403,
},
["[DNT]3当前弹跳"] = {
407427,
},
["[DNT]4当前弹跳"] = {
407439,
},
["左[DNT]"] = {
407443,
},
["中[DNT]"] = {
407444,
},
["右[DNT]"] = {
407445,
},
["蜜裘伸出诱饵——装饰"] = {
407447,
},
["维持召唤：安波莎[DNT]"] = {
407448,
},
["移除视觉效果[DNT]"] = {
407449,
},
["取走刺鼻诱饵"] = {
407451,
},
["[DNT]奖励进度2"] = {
407454,
},
["[DNT]锁定安波莎5"] = {
407456,
},
["Q07a——圣物名称覆盖"] = {
407458,
},
["Q07a——圣物1——消灭进度"] = {
407459,
},
["Q07a——圣物2——消灭进度"] = {
407460,
},
["Q07a——圣物3——消灭进度"] = {
407461,
},
["Water Wieldin' Inhibit [DNT]"] = {
407462,
},
["(DNT) Breadcrumb Blocker"] = {
407463,
},
["心灵之眼"] = {
1268716,
},
["泰坦宝库个人镜像2"] = {
407473,
},
["个人镜像消失2"] = {
407474,
},
["圣殿骑士打击"] = {
1260091,
},
["[DND] Fade To Black and Teleport to Caldera"] = {
407482,
},
["震荡背包"] = {
407483,
407695,
},
["Perky Amberfur Pup: Target Selector [DNT]"] = {
407484,
},
["Obnoxious Assault [DNT]"] = {
407485,
},
["[DNT] Unlock"] = {
407489,
410846,
463756,
},
["幼崽攻击"] = {
407490,
},
["[DNT] Lock Chest"] = {
407494,
},
["[DNT]完成教程"] = {
407495,
},
["[DNT]周期性随机发言"] = {
407498,
},
["埋葬陨落的席卡尔半人马"] = {
407500,
},
["投入样本"] = {
407505,
407511,
411196,
411199,
},
["扰动[DNT]"] = {
407506,
},
["携带一个奇特的矿石样本"] = {
407510,
411213,
411214,
},
["Complete and Reset [DNT]"] = {
407513,
},
["放下零件"] = {
407518,
407520,
407525,
407526,
},
["携带一个泰坦零件"] = {
407519,
411176,
},
["召火者的法器"] = {
407524,
407536,
},
["Q05——结束场景——消灭进度"] = {
407532,
},
["Party's Over [ DNT]"] = {
407533,
},
["场景战役过渡——2——RTC"] = {
407534,
},
["Q05——场景战役结束RTC"] = {
407538,
411844,
412426,
412616,
},
["[DNT]盒装蘑菇视觉效果1"] = {
407541,
},
["[DNT]盒装蘑菇视觉效果2"] = {
407557,
},
["[DNT]盒装蘑菇视觉效果3"] = {
407558,
},
["[DNT]盒装蘑菇视觉效果4"] = {
407559,
},
["[DNT]盒装蘑菇视觉效果5"] = {
407560,
},
["[DNT]盒装蘑菇视觉效果6"] = {
407561,
},
["星界耀斑"] = {
407562,
407564,
},
["强势竞逐"] = {
407563,
407567,
},
["[DNT]盒装蘑菇视觉效果7"] = {
407565,
},
["[DNT] Fenris Keep"] = {
407574,
},
["本地为0[DNT]"] = {
407578,
},
["开始事件[DNT]"] = {
407587,
},
["满怀烈火"] = {
407589,
},
["[DNT]气息总计1区域填满"] = {
407598,
},
["岩铸框架"] = {
407600,
},
["完成鼹鼠人洞穴深掘教程[DNT]"] = {
407603,
},
["压力板鼹鼠人洞穴深掘消灭进度[DNT]"] = {
407604,
},
["暗影聚合"] = {
407605,
},
["泛沫熔岩"] = {
407606,
407607,
407622,
407629,
411825,
},
["恶怨转移"] = {
413454,
413468,
415108,
415121,
415139,
},
["[DNT]出土的“臭臭”视觉效果"] = {
407626,
},
["自由飞行"] = {
407638,
},
["[DNT]鼓手装饰光环"] = {
407639,
},
["贾鲁翁之怒"] = {
407641,
},
["[DNT] Despawn Boss Time"] = {
407645,
1279736,
1280887,
},
["[DNT] Boss Time"] = {
407646,
1279732,
},
["扑灭"] = {
407658,
414140,
},
["传播孢子"] = {
407659,
},
["[DNT]米里特载具测试"] = {
407660,
},
["Phase 1 Detector"] = {
407661,
},
["视觉效果：阅读[DNT]"] = {
407662,
},
["水下亡魂"] = {
407663,
407710,
407712,
407721,
},
["Phase 2 Detector"] = {
407664,
},
["大地圆环[DNT]"] = {
407671,
},
["火焰圆环[DNT]"] = {
407672,
},
["[DNT]奖励消灭进度"] = {
407673,
},
["[DNT]维持放置的米里特"] = {
407674,
},
["[DNT]嗅闻特写"] = {
407683,
},
["[DNT]取消嗅闻特写"] = {
407685,
},
["第1波完成[DNT]"] = {
407686,
},
["(DNT) Player's a Friendly"] = {
407687,
},
["(DNT) Cosmetic Ready2H"] = {
407688,
},
["第2波完成[DNT]"] = {
407689,
},
["第3波完成[DNT]"] = {
407690,
},
["第4波完成[DNT]"] = {
407691,
},
["引导火焰[DNT]"] = {
407694,
},
["引导大地[DNT]"] = {
407696,
},
["部分召唤"] = {
407702,
},
["火成毛皮"] = {
407704,
407768,
407770,
},
["亚贝鲁斯的庇护"] = {
407707,
},
["[DNT]奥兰蒂雅守护者召唤"] = {
407709,
},
["[DNT]奥兰蒂雅守护者维持光环"] = {
407711,
},
["元素攻击[DNT]"] = {
407716,
},
["携带一块石柱碎片"] = {
407723,
408200,
408289,
},
["大地未完成[DNT]"] = {
407724,
},
["火焰未完成[DNT]"] = {
407725,
},
["[DNT]奥兰蒂雅守护者前对话"] = {
407726,
},
["身影相隔"] = {
407842,
},
["石柱碎片掉落"] = {
407729,
408292,
},
["祭坛之石落下"] = {
407730,
408189,
},
["选择一个贾拉丁首领"] = {
407732,
},
["闻味识物"] = {
407740,
415024,
},
["[DNT]标记鼹鼠人洞穴账号追踪"] = {
407744,
},
["talk to olaf credit [ DNT]"] = {
407746,
},
["波次结束生成事件[DNT]"] = {
407748,
},
["舔舐水晶"] = {
407749,
},
["选择瓦坎提供能量"] = {
407752,
},
["[DNT]开始随机对话"] = {
407753,
},
["选择苟尔娜提供能量"] = {
407759,
},
["Baleog Found credit [ DNT]"] = {
407761,
},
["Baleog Poked credit [DNT]"] = {
407762,
},
["喷口之狂"] = {
407763,
},
["喂养[DNT]"] = {
407764,
},
["暗影烈焰RP箭假人光环[DNT]"] = {
407766,
},
["完成[DNT]"] = {
407769,
},
["开始[DNT]"] = {
407772,
},
["(DNT) Fire Ballista A"] = {
407781,
},
["菲莱克大笑的脑袋"] = {
407785,
},
["法术壁垒"] = {
407789,
},
["身影碎离"] = {
407790,
407793,
},
["爆燃戾气"] = {
407795,
407879,
411843,
},
["(DNT) Fire Ballista B"] = {
407807,
},
["(DNT) Fire Ballista C"] = {
407809,
},
["(DNT) Fire Ballista D"] = {
407810,
},
["阿莱克丝塔萨的门徒"] = {
407814,
},
["发出安全信号"] = {
407827,
},
["Q06a——1号位置清空"] = {
407828,
},
["Q06a——2号位置清空"] = {
407829,
},
["Q06a——1好位置——怪物信号"] = {
407833,
},
["Q06a——2好位置——怪物信号"] = {
407834,
},
["（DNT）开始对话（艾比西安开始）"] = {
407843,
},
["Wake up! [ DNT]"] = {
407844,
},
["改弦易辙"] = {
407846,
},
["[DNT] Instant Cooldowns"] = {
407849,
},
["获得灵感！"] = {
407850,
},
["引导：携带幼兽[DNT]"] = {
407859,
},
["谋划未来"] = {
407866,
420358,
},
["时空倒错"] = {
407869,
},
["Picture Taken [ DNT]"] = {
407872,
},
["talk to Eric credit [ DNT]"] = {
407875,
},
["激荡附岩"] = {
407876,
411932,
},
["Eric Found credit [ DNT]"] = {
407877,
},
["追踪光环[DNT]"] = {
407882,
},
["成功锁定+KC[DNT]"] = {
407883,
},
["音效[DNT]"] = {
407885,
407889,
407934,
},
["埃瑞克的相机"] = {
407887,
},
["卓格巴尔岩石"] = {
407896,
},
["[DNT]艾菲线索消灭进度"] = {
407898,
},
["卓格巴尔石头"] = {
407904,
407907,
},
["[DEP]"] = {
407905,
},
["[DNT]取消奥兰蒂雅守护者"] = {
407909,
},
["卓格巴尔之力"] = {
407913,
407914,
},
["狗头人混乱"] = {
407916,
},
["黑檀摧残"] = {
408270,
408420,
},
["雏龙的暗影烈焰纹章碎片获得消灭进度[DNT]"] = {
407922,
},
["[DNT]窑中淬火"] = {
407928,
},
["阿努纳"] = {
414181,
},
["引导：大地[DNT]"] = {
407938,
},
["（DNT）消灭进度——龙巢笼子已打开"] = {
407941,
},
["元素动荡"] = {
407947,
407965,
409677,
413162,
},
["暗影烈焰火箭"] = {
408011,
},
["药水栏"] = {
407970,
407971,
},
["充盈材料"] = {
407974,
},
["[DNT]钥匙入口视觉效果"] = {
407976,
},
["崩碎之地"] = {
407979,
},
["被惊扰的三叶虫"] = {
407987,
},
["被惊扰的尘蛾"] = {
407997,
},
["被惊扰的岩翼蝠"] = {
407998,
},
["雕像检查[DNT]"] = {
407999,
},
["被污染的碎片"] = {
408000,
},
["被污染的砾石"] = {
408001,
},
["构造位点"] = {
408002,
},
["动量转换"] = {
408004,
},
["燃烧之眼[DNT]"] = {
408012,
},
["燃烧之息[DNT]"] = {
408016,
},
["[DNT]最终的奥兰蒂雅移动法术"] = {
408033,
},
["[DNT]说话的脑袋对话步骤2b"] = {
408037,
},
["[DNT]说话的脑袋对话步骤11"] = {
408040,
},
["[DNT]说话的脑袋对话步骤13"] = {
408041,
},
["羸弱暗影"] = {
408042,
},
["新近抽取"] = {
408045,
},
["Q07b——放置诱饵"] = {
408053,
},
["放置刺鼻诱饵"] = {
408056,
},
["Q07b——首领捕获进度"] = {
408057,
},
["锁定[DNT]"] = {
408058,
},
["[DNT]完成宝藏老鼠1"] = {
408059,
},
["劳作的贾拉丁"] = {
408060,
408159,
408178,
408179,
},
["[DNT]更新互动"] = {
420198,
420208,
420209,
421500,
},
["[DNT]完成宝藏老鼠2"] = {
408065,
},
["[DNT]完成宝藏老鼠3"] = {
408068,
},
["[DNT]完成宝藏老鼠4"] = {
408069,
},
["[DNT]掘地特写"] = {
408074,
},
["[DNT]取消掘地特写"] = {
408075,
},
["[DNT]选择假人目的地"] = {
408076,
},
["[DNT]放置特写"] = {
408077,
},
["[DNT]取消放置特写"] = {
408078,
},
["Burner Interact Blocked [DNT]"] = {
408082,
},
["取得宝箱钥匙"] = {
408086,
},
["羸弱真言"] = {
408087,
},
["羸弱顽疾"] = {
408089,
},
["羸弱之涌"] = {
408090,
},
["[DNT]应用区域触发器"] = {
408098,
},
["开始仪式测试"] = {
408099,
},
["翻滚光环"] = {
408101,
},
["亚贝鲁斯入口RP对话场景7"] = {
408111,
},
["亚贝鲁斯入口RP对话场景8"] = {
408112,
},
["亚贝鲁斯入口RP对话场景9"] = {
408113,
},
["[DNT]泡泡内限制器"] = {
408114,
},
["Play Incense Music [DNT]"] = {
408115,
},
["亚贝鲁斯入口RP对话场景10"] = {
408116,
},
["混沌制裁"] = {
408123,
},
["取消锁定[DNT]"] = {
408125,
},
["混沌奥术"] = {
408126,
},
["混沌龙威"] = {
408127,
},
["混沌之怒"] = {
408128,
},
["撕毁帷幕"] = {
410822,
},
["[DNT]POI苦果难燕液滴状态光环"] = {
408137,
},
["[DNT]取消死燕子光环"] = {
408138,
},
["展示成果"] = {
408143,
},
["[DNT]水晶视觉效果"] = {
408145,
},
["[DNT]回调教程状态"] = {
408148,
},
["亚贝鲁斯入口RP对话场景11"] = {
408152,
},
["亚贝鲁斯入口RP对话场景13"] = {
408154,
},
["07b——最终进度"] = {
408155,
408156,
},
["亚贝鲁斯入口RP对话场景14"] = {
408162,
},
["亚贝鲁斯入口RP对话场景15"] = {
408164,
},
["亚贝鲁斯入口RP对话场景16"] = {
408166,
},
["[DNT] Snail Mount Speed 100"] = {
408168,
},
["亚贝鲁斯入口RP对话场景17"] = {
408170,
},
["存续危机"] = {
408172,
},
["[DNT] Apply Area Trigger"] = {
408174,
408369,
408841,
409068,
409102,
409117,
409120,
409123,
409133,
409135,
409138,
409140,
409142,
409143,
409144,
409145,
409150,
409151,
409153,
409154,
418434,
418546,
420590,
424977,
432668,
436804,
437225,
},
["[DNT] Fight Credit"] = {
408175,
},
["[DNT] Cataloging Run Starting Point"] = {
408176,
},
["燃石气泡"] = {
408180,
},
["Q06a - Stop Spot 3 Conversation"] = {
408181,
},
["聚合喷发"] = {
408182,
408193,
408215,
408219,
408225,
},
["Helpful Elemental - Summon [DNT]"] = {
408185,
417372,
417996,
422453,
},
["Helpful Elemental - Maintain[DNT]"] = {
408186,
417373,
417997,
422454,
},
["惊扰的碎石"] = {
408187,
},
["携带韧性顽石"] = {
408188,
408192,
408300,
408301,
},
["暴怒的元素"] = {
408195,
408196,
408197,
},
["祭坛修复"] = {
408198,
},
["Ping Clones [DNT]"] = {
408199,
},
["亚贝鲁斯入口RP对话场景18"] = {
408205,
},
["亚贝鲁斯入口RP对话场景19"] = {
408206,
},
["亚贝鲁斯入口RP对话场景20"] = {
408207,
},
["亚贝鲁斯入口RP对话场景21"] = {
408208,
},
["亚贝鲁斯入口RP对话场景22"] = {
408209,
},
["亚贝鲁斯入口RP对话场景23"] = {
408210,
},
["亚贝鲁斯入口RP对话场景25"] = {
408211,
},
["亚贝鲁斯入口RP对话场景26"] = {
408212,
},
["亚贝鲁斯入口RP对话场景27"] = {
408213,
},
["亚贝鲁斯入口RP对话场景28"] = {
408214,
},
["移除持续伤害"] = {
408217,
416134,
416136,
416675,
416706,
},
["[DNT] Test Sound Infinite Dragon Channel Beam"] = {
408235,
},
["[DNT] Totem Visual 2"] = {
408238,
},
["[DNT] Test Sound Infinite Dragon Channel Omni"] = {
408243,
},
["Portal Cosmetic (5 sec duration)"] = {
408244,
},
["专横恶魔"] = {
408256,
},
["沙尔维伦"] = {
411721,
411722,
},
["专横元素"] = {
408259,
},
["专横招法"] = {
408260,
},
["专横猛兽"] = {
408262,
},
["精华陨灭"] = {
408268,
},
["[DNT] Blue Crystal Visual"] = {
408274,
},
["Guardian Transition [DNT]"] = {
408280,
408286,
408295,
408348,
408349,
408350,
408351,
408362,
408363,
408364,
408365,
413213,
413215,
413217,
413234,
413235,
419313,
419314,
419316,
424239,
424240,
424242,
},
["[DNT] Water Bubble Channel Omni"] = {
408287,
},
["焰影腰带扣"] = {
409669,
409671,
409672,
},
["[DNT] Spawn Cosmetic Aura"] = {
408293,
439188,
},
["搅动……"] = {
408294,
},
["迸发成长"] = {
408303,
},
["Burning Ice Water Visual"] = {
408315,
},
["孢子注能的战斗绷带"] = {
408316,
},
["波动的孢子披风"] = {
410233,
},
["[DNT] Yellow Crystal Visual"] = {
408320,
},
["神圣时间线"] = {
408321,
},
["[DNT] Send Yellow Crystal"] = {
408322,
},
["焰影冲击护卫盾"] = {
410227,
},
["睡前回溯"] = {
408327,
},
["Ping Passenger 2 [DNT]"] = {
408331,
},
["[DNT] Yellow Beam"] = {
408333,
},
["[DNT] Blue Beam"] = {
408334,
},
["[DNT] Encasing Crystal Shatter"] = {
408338,
},
["掠食者之影"] = {
408340,
},
["可以翻滚光环"] = {
408346,
},
["[DNT] Marron sent home"] = {
408357,
},
["[DNT] Web Attachment"] = {
408366,
},
["狱火焰心"] = {
408367,
408372,
408373,
},
["冰霜巨龙之愠"] = {
408368,
},
["气息伪装延缓"] = {
408374,
},
["末劫贩子"] = {
408377,
},
["锥形火焰视觉"] = {
408378,
},
["仪式之地"] = {
408380,
},
["水晶已找回"] = {
408381,
},
["仪式飞弹"] = {
408382,
},
["时空传送"] = {
408401,
408402,
408405,
408406,
413860,
},
["[DNT] Summon Grummle Packer"] = {
408404,
},
["[DNT] Delay"] = {
408407,
421642,
1296187,
},
["放置烬石"] = {
408410,
},
["奥术提速"] = {
408415,
},
["神龛修复"] = {
408417,
},
["Alert Security [DNT]"] = {
408418,
},
["闪光云尘"] = {
408445,
408463,
},
["伊斯卡拉愈疗图腾"] = {
408450,
},
["目标标记器"] = {
408452,
},
["亮晶晶！"] = {
408460,
},
["[DNT] Glimmerfish Trigger Area"] = {
408465,
412007,
412008,
},
["掠食者现身"] = {
408468,
411344,
},
["迷梦"] = {
408471,
},
["[DNT] Summon Yak Hide Stitcher"] = {
408489,
},
["Jump Forward [DNT]"] = {
408497,
},
["鱼人顺劈"] = {
408499,
408502,
},
["[DNT] Summon Grummle Tanner"] = {
408500,
},
["借力打力"] = {
408503,
},
["金矿的图腾"] = {
408512,
465080,
465101,
465182,
},
["[DNT] Water Float"] = {
408520,
},
["桀骜守护者"] = {
408522,
},
["流水呼唤"] = {
408526,
},
["Patroclosa Ending Ping [DNT]"] = {
408529,
},
["[DNT]General Trigger Periodic"] = {
408545,
},
["久远繁盛"] = {
408546,
},
["闪亮碎片"] = {
408547,
408564,
408565,
},
["Take Item (DNT)"] = {
408548,
408549,
420900,
420902,
420903,
},
["[DNT] Unstable Essence"] = {
408560,
},
["[DNT] Teleport for Vault failsafe"] = {
408561,
},
["携带肉食"] = {
408563,
},
["[DNT]Stun"] = {
408566,
},
["[DNT] Add Vehicle"] = {
408569,
},
["绽放注能"] = {
408571,
},
["仲夏篝火"] = {
408573,
},
["救生环"] = {
408580,
408814,
413395,
},
["挑战得分"] = {
408590,
},
["Step 4 Combat Critical  (DNT)"] = {
408594,
},
["Time of Day (DNT)"] = {
408597,
},
["10.1 Underground - Campaign - Ch 6 - Wrathion Seated COSMETIC (SMART)"] = {
408606,
},
["幽光之球"] = {
408984,
},
["易爆的水晶碎片"] = {
409002,
409003,
},
["[DNT] Spawn Booterang"] = {
408610,
},
["挑战赛参与者"] = {
408615,
},
["10.1 Underground - Campaign - Ch 6 - Sabellian Seated COSMETIC (SMART)"] = {
408617,
},
["[DNT] Spawn Credit Trigger"] = {
408618,
411999,
},
["灼烧咆哮"] = {
408620,
},
["开裂的晶刺猪尖刺"] = {
408903,
},
["生命之风"] = {
408626,
},
["Water Nova [DNT]"] = {
408628,
},
["[DNT] Whelp Dash"] = {
408629,
408759,
},
["龙锻岩浆护符"] = {
409096,
},
["翡翠约束"] = {
408632,
},
["重返水库"] = {
408634,
},
["可以助推光环"] = {
408642,
},
["调解人"] = {
408645,
},
["(DNT) Stun, No Casting, No Fall Dmg"] = {
408646,
1312169,
},
["举起岩石哑铃"] = {
408656,
},
["Q06a - Spot 3 - Despawn Clones"] = {
408657,
},
["可以漂移光环"] = {
408658,
},
["Ride Aura Seat 1 - For Wrathion"] = {
408662,
},
["焚身余灰"] = {
453338,
},
["Ride Aura Seat 1 - For Sabellian"] = {
408666,
},
["[DNT] Flag Remaining NPE Tutorial Complete"] = {
408669,
},
["Q07b - Start, Spawn Bait"] = {
408672,
},
["钢铁卫士"] = {
408676,
},
["强化元素"] = {
408678,
409188,
425867,
},
["Drop Chest [DNT]"] = {
408679,
},
["Minor Find - Bunny Visual [DNT]"] = {
408704,
},
["[DNT] Barrier"] = {
408705,
1314278,
1314279,
},
["[DNT] Channel to Artifact Bunny"] = {
408706,
},
["Fire Missiles to Shadowflame Vial [DNT]"] = {
408707,
408708,
},
["[DNT] Points Full Ping"] = {
408709,
411989,
},
["兄弟猛踏"] = {
408710,
},
["[DNT] Open Treasure Chest"] = {
408722,
408733,
411563,
},
["Q07b - Placed Bait Invis Aura"] = {
408723,
},
["[DNT] Test Sound Shadowflame Channel Omni"] = {
408724,
},
["[DNT] Test Sound Shadowflame Channel Beam"] = {
408726,
},
["[DNT] Test Sound Shadowlava Channel Beam"] = {
408727,
},
["[DNT] Test Sound Shadowlava Channel Omni"] = {
408729,
},
["收集纸张"] = {
408735,
},
["沸燃狂怒"] = {
408737,
408757,
},
["为何一跳了之？"] = {
408739,
408741,
},
["悖论"] = {
408742,
413564,
414916,
},
["考古助理"] = {
408745,
415914,
417676,
422161,
422694,
},
["Update Phases / Zone Auras - Nearby Units"] = {
408748,
},
["沸燃潜能"] = {
408754,
},
["赤红展翼"] = {
408760,
},
["红玉疲惫"] = {
408761,
},
["熔火图腾"] = {
1228141,
1228162,
1230340,
},
["灵感闪光"] = {
408770,
408773,
},
["洞穴蝎"] = {
408771,
408803,
408810,
},
["引火冲动"] = {
408775,
},
["停止观察"] = {
408780,
},
["Q09/Q10 - Exit Clones - Event"] = {
408781,
},
["Scareloc Viz Aura [DNT]"] = {
408792,
},
["蜗牛点心"] = {
408794,
},
["[DNT] Sarkareth's Oathbinder"] = {
408796,
},
["填饱蜗牛！"] = {
408797,
415048,
},
["虚体"] = {
410501,
410503,
410705,
410708,
410709,
412127,
464749,
1219457,
1240080,
1259073,
1260502,
1302132,
},
["[DNT] Channel to Totem"] = {
408812,
},
["Tunneling Rockborer [DNT]"] = {
408823,
408826,
},
["乘坐拖车"] = {
408827,
},
["[DNT] Near Spores"] = {
408829,
},
["开掘粉碎"] = {
408830,
},
["沸腾怒火"] = {
408835,
},
["[DNT] Summon Glowspore"] = {
408837,
},
["蜜丝蒂的魔法之雾"] = {
408842,
},
["Cosmetic RP"] = {
408843,
412141,
412142,
412143,
412144,
412145,
412203,
412204,
412243,
412481,
412696,
412728,
412883,
},
["[DNT] Summon Drums"] = {
408844,
},
["[DNT] Spore Loc Kill Credit"] = {
408845,
},
["Q11 - Cancel Spells"] = {
408846,
},
["孢子花粉"] = {
408847,
408848,
},
["信号控制器 不要用"] = {
408849,
},
["Create Artifact Loot [DNT]"] = {
408852,
433090,
433091,
},
["绝对信仰"] = {
408853,
},
["Create Red Herring loot [DNT]"] = {
408854,
},
["Shadow Missiles to Shadowflame Vial [DNT]"] = {
408859,
408860,
},
["Fire to Shadowflame Vial Missiles [DNT]"] = {
408861,
408862,
408863,
},
["Shadow to Shadowflame Vial Missiles [DNT]"] = {
408864,
408865,
408866,
},
["校勘基台"] = {
408867,
408868,
408943,
},
["正在扫描……"] = {
408869,
},
["Voraxian Ping (DNT)"] = {
408870,
},
["[DNT] Aberrus - Sound Reducer - Sconce/Tank Volume Reduction"] = {
408871,
},
["兴奋剂增效"] = {
408872,
},
["查拉雷克洞窟世界任务"] = {
408876,
},
["组织样本"] = {
408886,
},
["石块飞掷"] = {
408888,
424328,
465337,
465338,
},
["杀菌消毒"] = {
408900,
},
["[DNT] Drums Visual"] = {
408902,
},
["[DNT] Cast Summon Drums"] = {
408905,
},
["乘坐暗影先生的驿站马车"] = {
408907,
409565,
},
["[DNT] Hold Potion"] = {
408908,
},
["[DNT] Excavation All Cooldown"] = {
408909,
},
["上古岩浆诱饵"] = {
408912,
},
["[DNT] Spore Loc Found"] = {
408914,
},
["敲响野性皮革战鼓"] = {
408918,
},
["[DNT] Power Stack Test + Credit Tracker"] = {
408922,
},
["孪生烈焰"] = {
427271,
427276,
1265979,
},
["[DNT] Reverse Cast Ride Seat 1 - Wrathion"] = {
408925,
},
["[DNT] Random Event Cooldown"] = {
408935,
},
["加拉姆的慎重迅捷"] = {
408938,
},
["[DNT] Reverse Cast Ride Seat 1 - Sabellian"] = {
408941,
},
["扫描完成"] = {
408942,
},
["净化吐息"] = {
1287715,
1287716,
1287724,
},
["Scan Me [DNT]"] = {
408951,
},
["[DNT] Push Loot: Hearthstone"] = {
408952,
},
["[DNT] Hold Raw Gems"] = {
408954,
},
["Calm Gumm"] = {
408958,
},
["夺取蜡烛"] = {
408963,
408965,
425110,
428568,
},
["法妮莉的优美鼓舞"] = {
408964,
},
["Sabellian Ch2 bridge to Ch3 Event"] = {
408968,
},
["Q09 - Market Event"] = {
408974,
},
["Q09 - Market Crystal Drop"] = {
408978,
408979,
408982,
},
["Q09 - Market - Kill Credit"] = {
408981,
},
["幽光和谐"] = {
408983,
},
["10.1 - Aura Stacks - FOR TESTING ONLY - pt 1 [DNT]"] = {
408986,
},
["10.1 - Aura Stacks - FOR TESTING ONLY - pt 2 [DNT]"] = {
408990,
},
["Q09 - Myrrit - Kill Credit"] = {
408997,
409424,
409430,
409431,
},
["[DNT] Summon Rock Viper"] = {
408998,
},
["Q09 - Boxers - Fight Offer Ping"] = {
409008,
},
["[DNT] Holding Shovel"] = {
409015,
},
["[DNT] Push Loot Key"] = {
409017,
},
["地震发掘"] = {
409019,
},
["Rambling with Rupert - WQ [DNT]"] = {
409020,
409021,
},
["鼹鼠人出现"] = {
409029,
},
["鼹鼠人消失"] = {
409031,
},
["[DNT]Worldstate checker"] = {
409033,
},
["闻到危险"] = {
409035,
},
["驱离之箭"] = {
409036,
409037,
410737,
},
["Threat Ping [DNT]"] = {
409043,
1283315,
},
["Q06a - Abandon Cancels"] = {
409046,
},
["[DNT] Reset Myrrit to Entrance"] = {
409047,
},
["[DNT] RP"] = {
409048,
},
["营救拉希奥"] = {
409049,
},
["Q06a - Rescue Wrathion"] = {
409050,
},
["搭乘载具光环"] = {
409052,
},
["[DNT] Pick Up Object"] = {
409053,
409055,
409061,
409118,
409695,
411998,
},
["[DNT] Invisibility Channel"] = {
409072,
},
["[DNT] Whelp - Race - Black - Start - 001"] = {
409083,
},
["[DNT] Hold Up Shovel"] = {
409085,
},
["掌炉者的温暖感激"] = {
409087,
},
["Q06a - Skip Ending RP"] = {
409088,
},
["精通：圣光之手"] = {
409089,
},
["淡出与淡入（直到取消）"] = {
409090,
461977,
},
["晶刺猪召唤"] = {
409110,
},
["Q07a - Conditional POI Aura - Relic 3"] = {
409111,
},
["Q07a - Conditional POI Aura - Relic 1"] = {
409112,
},
["Kill Credit: Objective Complete - AoE [DNT]"] = {
409116,
},
["燃烧的蜡烛"] = {
1218130,
1218132,
1218135,
},
["[DNT] Summon Muster"] = {
409122,
},
["[DNT] Cast Summon Muster"] = {
409124,
},
["Play Scene PH [DNT]"] = {
409130,
409131,
409162,
409178,
409180,
409182,
409208,
},
["[DNT] Holding Cloth"] = {
409132,
},
["Play RTC: 10.1 - Campaign - C2 - RTC C (YGR) [DNT] - PH"] = {
409134,
},
["罗斯玛尔的尊贵慷慨"] = {
409136,
},
["Q06a - Player Opening Invis"] = {
409137,
},
["狂野痼疾"] = {
409139,
},
["[DNT] Cancel Stun"] = {
409141,
},
["Play RTC: 10.1 - Campaign - C2 - RTC A (YGR) [DNT] - PH"] = {
409146,
},
["Play RTC: 10.1 - Campaign - C2 - RTC B (YGR) [DNT] - PH"] = {
409148,
},
["[DNT]Golem Clickable"] = {
409156,
},
["Q05 - Abandon Spell"] = {
409159,
413700,
},
["阿羞的点心"] = {
409167,
409176,
409181,
},
["小诡的点心"] = {
409168,
409203,
409204,
},
["Niffen Diggin' Mits [DNT]"] = {
409169,
},
["布鲁力的点心"] = {
409171,
409200,
409201,
},
["洛吉的点心"] = {
409173,
409206,
409207,
},
["[DNT] Kill Credit Ping"] = {
409179,
464738,
465359,
},
["Anim [DNT]"] = {
409186,
409202,
445170,
1216065,
1216103,
1216106,
1247561,
1279945,
1279947,
},
["Totem - Periodic Energize Demon Creator [DNT]"] = {
409192,
},
["Q06a - Cancel Invis Phase"] = {
409194,
},
["Riverbed - Major Find - Clear All + Despawn [DNT]"] = {
409195,
},
["Q06a - Player Opening Invis Aura"] = {
409197,
},
["Cosmetic - Stealth [DNT]"] = {
409199,
},
["Cosmetic - Conversation [DNT]"] = {
409205,
},
["蜗牛信号"] = {
409209,
409344,
409376,
409380,
},
["Q06 - Accept Spell"] = {
409210,
409211,
409212,
},
["赐予远古记忆"] = {
412255,
},
["[DNT] Room Screen Effect"] = {
409219,
409220,
409221,
},
["[DNT]Conduit Stalker Top Visual Aura"] = {
409222,
},
["夺回的护手底壳"] = {
409224,
},
["Ch04 - Everyone Go [DNT]"] = {
409225,
},
["汲取力量"] = {
409226,
},
["Cosmetic - Defender Spawn [DNT]"] = {
409227,
},
["夏拉萨的指导 - 法球"] = {
409229,
},
["设置任务"] = {
409236,
1234872,
},
["[DNT] Near Deephollow Lake"] = {
409237,
},
["取回头部"] = {
409244,
414972,
414980,
414981,
},
["放下头部"] = {
409245,
},
["[DNT] Lifting"] = {
409246,
},
["Generic Blocker Aura [DNT]"] = {
409247,
460442,
464327,
},
["[DNT] Cave C Safety"] = {
409248,
409252,
},
["Head Respawn Trigger[DNT]"] = {
409253,
},
["Scareloc Quest Aura [DNT]"] = {
409254,
},
["[DNT] First Trip to Races"] = {
409255,
},
["岩浆爪诱饵"] = {
409257,
409296,
},
["Personal Detection Area Trigger [DNT]"] = {
409262,
},
["取回球体"] = {
409264,
},
["研究员遇袭"] = {
409284,
},
["Spray Tutorial [DNT]"] = {
409289,
},
["[DNT] Cursed"] = {
409290,
},
["掘地三尺"] = {
409293,
409304,
411370,
},
["恢复精力"] = {
409295,
409302,
},
["亚贝鲁斯入口RP对话场景12"] = {
409300,
},
["放下球体"] = {
409301,
},
["Sphere Respawn Trigger[DNT]"] = {
409303,
},
["[DNT] Zaralek Cavern - Ambience Controller for Loamm"] = {
409305,
},
["Q09 - Start Drogboxer Sparring"] = {
409310,
},
["Start Excavation Ping (DNT)"] = {
409312,
435221,
435226,
},
["[DNT] Channel to Major Find"] = {
409314,
},
["Stop Excavation Ping (DNT)"] = {
409316,
},
["观察模式"] = {
409319,
},
["放下手臂"] = {
409321,
},
["取回手臂"] = {
409322,
},
["Arm Respawn Trigger[DNT]"] = {
409323,
},
["[DNT] Smelly Location Agrul Dig"] = {
409327,
},
["神圣灌注"] = {
409342,
409343,
409681,
410680,
},
["Scareloc Spawn Viz [DNT]"] = {
409345,
},
["深岩剥石者的坚韧"] = {
409347,
},
["重置位置"] = {
409350,
},
["涛流"] = {
462424,
},
["[DNT]嗡鸣的宝珠充能"] = {
409357,
},
["In the Attunement Location [DNT]"] = {
409360,
},
["10.1.5 Warlock Expansion - Darkmoon Faire Teleport [DNT]"] = {
409366,
},
["已恢复"] = {
409369,
423447,
},
["挥汗装束"] = {
409370,
},
["边界检测"] = {
409371,
409586,
409588,
},
["扰动大地"] = {
409415,
},
["暗影与烈焰"] = {
409385,
1221695,
1221698,
1222390,
},
["举重"] = {
409389,
431718,
},
["Shadow Power [DNT]"] = {
409399,
},
["Flame Power [DNT]"] = {
409400,
},
["Fiery Meteor Timer [DNT]"] = {
409401,
},
["Coalescing Void Timer [DNT]"] = {
409402,
},
["Package Dropped"] = {
409409,
409481,
},
["冰糖大暴走！"] = {
409410,
},
["Searching Through Myrrit Treasure (DNT)"] = {
409419,
409421,
409426,
},
["Searching Through Bag - Crystal Drop (DNT)"] = {
409425,
},
["沉默星辰"] = {
409600,
410762,
},
["星语召唤"] = {
409442,
},
["沉默星辰之声"] = {
409443,
411780,
},
["Inside Tank [DNT]"] = {
409446,
},
["逾思宏力"] = {
409447,
},
["彼方篡夺"] = {
409449,
},
["[DNT] Spellvis for Staff"] = {
409452,
},
["Leave Area Reset [DNT]"] = {
409454,
},
["Q09 - Boxers - Cancel Conversation"] = {
409458,
},
["Q09 - Classroom - Cancel Conversation"] = {
409460,
},
["Q09 - Market - Cancel Conversation"] = {
409461,
},
["加强型防御"] = {
409462,
},
["DNT - Loamm Niffen - Rank 19 Unlock Quest"] = {
409466,
},
["幼龙头盔"] = {
409471,
},
["受难之魂"] = {
409489,
},
["奋发之言"] = {
409479,
},
["浸毒锋尖"] = {
409587,
},
["Convo [DNT]"] = {
447147,
447163,
},
["回收……"] = {
409487,
409516,
409517,
415332,
415333,
415334,
417278,
419129,
},
["Cosmetic - Sleep Zzz - Very Small Zs - Snail"] = {
409491,
},
["虚空消解"] = {
409496,
409505,
},
["[DNT] Spellvis for Ruby Observer"] = {
409497,
},
["[DNT] Spellvis for Hood"] = {
409500,
},
["[DNT] Spellvis for Shoulders"] = {
409506,
},
["[DNT] Aura: Combat Phase"] = {
409508,
409556,
},
["摆放蜡烛"] = {
409509,
409548,
},
["遗物权限"] = {
409513,
},
["[DNT]Incense Herbs Aura"] = {
409514,
},
["携带悚心鱼部件"] = {
409518,
},
["[DNT]Incense Herbs"] = {
409523,
},
["Assemble Scareloc [DNT]"] = {
409536,
},
["Place Me (DNT)"] = {
409546,
},
["毛皮缝制战鼓"] = {
409557,
},
["崩摧强袭"] = {
409558,
414075,
},
["Boulder Visual"] = {
409577,
},
["锁定取消预载"] = {
409591,
},
["火元素光束"] = {
409594,
410331,
410339,
410343,
},
["崩塌之顶"] = {
409595,
409596,
},
["灵魂裂伤"] = {
409604,
},
["灵魂劫掠"] = {
409605,
409836,
},
["裂魂者"] = {
409606,
},
["传送：艾鱼拉斯"] = {
409609,
},
["传送：提尔要塞水库"] = {
409610,
},
["凡图斯符文：奈萨里奥的回响"] = {
409617,
409618,
411490,
411491,
411536,
411537,
},
["凡图斯符文：狱铸者卡扎拉"] = {
409619,
409620,
411469,
411470,
411471,
411507,
411513,
},
["凡图斯符文：暗影烈焰元素"] = {
409621,
409622,
411476,
411477,
411514,
411515,
},
["凡图斯符文：被遗忘的实验体"] = {
409623,
409624,
411478,
411479,
411516,
411517,
},
["凡图斯符文：扎卡利侵略军"] = {
409625,
409626,
411480,
411481,
411523,
411526,
},
["凡图斯符文：莱修克"] = {
409627,
409628,
411483,
411485,
411527,
411528,
},
["[DNT] World Generic Dismount Pulse"] = {
409631,
},
["凡图斯符文：警戒管事兹斯卡恩"] = {
409637,
409638,
411486,
411487,
411530,
411532,
},
["凡图斯符文：玛格莫莱克斯"] = {
409639,
409640,
411488,
411489,
411534,
411535,
},
["凡图斯符文：鳞长萨卡雷斯"] = {
409641,
409644,
411492,
411493,
411538,
411539,
},
["探险队的酬谢"] = {
409646,
},
["正在酿造……"] = {
409650,
},
["调谐物品追踪器"] = {
409653,
},
["调谐物品扑克"] = {
409655,
409656,
},
["Smelly Disturbed Dirt [DNT]"] = {
409657,
},
["Attune Item Ping (DNT)"] = {
409661,
409662,
409663,
},
["占卜模式"] = {
409668,
431142,
},
["黑龙吼啸"] = {
409670,
409673,
409674,
},
["附魔火焰"] = {
409683,
},
["暗影冻结"] = {
409685,
},
["附魔冰霜"] = {
409686,
},
["暗影精华"] = {
409688,
},
["附魔暗影"] = {
409690,
},
["沉着战术家"] = {
409729,
},
["熔火强化"] = {
409696,
},
["[DNT]Incense Crystals"] = {
409700,
},
["[DNT]Incense Crystals Aura"] = {
409702,
},
["骇火龙息"] = {
409704,
},
["进入战斗信号"] = {
409705,
433867,
433893,
1287216,
},
["投掷！"] = {
409707,
450953,
450954,
},
["Fire Cast [DNT]"] = {
409709,
},
["研究员遇袭4级每周奖励追踪"] = {
409710,
},
["Earth Cast [DNT]"] = {
409712,
},
["研究员遇袭3级每周奖励追踪"] = {
409714,
},
["研究员遇袭2级每周奖励追踪"] = {
409715,
},
["研究员遇袭1级每周奖励追踪"] = {
409716,
},
["Q09 - End Drogboxer Sparring"] = {
409717,
},
["[DNT] Spell Fizzle"] = {
409718,
},
["进入战斗光环"] = {
409719,
},
["[DNT] Enchant Hat"] = {
409720,
},
["自由咒法"] = {
409721,
},
["尘贩避咒法"] = {
409723,
},
["召唤隐秘的深岩剥石者"] = {
409726,
},
["召唤隐秘的石掌"] = {
409727,
},
["召唤隐秘的晶鳞削石者"] = {
409728,
},
["召唤隐秘的蝰蛇"] = {
409730,
409740,
},
["[DNT] Defender Aura"] = {
409732,
},
["召唤隐秘的熔岩之牙"] = {
409733,
},
["召唤隐秘的岩浆眼镜蛇"] = {
409734,
},
["安波莎卫士"] = {
412541,
},
["召唤隐秘的深步者"] = {
409736,
},
["召唤隐秘的巨硕深步者"] = {
409739,
},
["召唤隐秘的页岩之牙"] = {
409741,
},
["召唤隐秘的燃石深步者"] = {
409742,
},
["召唤隐秘的巨硕燃石深步者"] = {
409743,
},
["怒焰风暴"] = {
422352,
},
["狂暴攻击"] = {
409756,
},
["碎裂猛攻"] = {
409757,
},
["乘坐制导直升机"] = {
409764,
409770,
},
["[DNT] Agrul Dig"] = {
409767,
},
["[DNT] Wearing Glasses"] = {
409771,
},
["冷若冰川"] = {
409772,
},
["[DNT] Throw Seeds"] = {
409773,
},
["[DNT] Book Visual"] = {
409777,
},
["[DNT] Hold Magnifying Glass"] = {
409790,
},
["熔火力量"] = {
409833,
},
["小鬼本能"] = {
409835,
},
["Draconic Phial Cauldron Tracker (DNT)"] = {
409840,
409871,
},
["Drop Potion (DNT)"] = {
409841,
},
["Drop Fire Candle (DNT)"] = {
409844,
},
["Drop Rock (DNT)"] = {
409845,
},
["耀光碎片"] = {
409848,
},
["障碍光环"] = {
409869,
418063,
418645,
426614,
432368,
451262,
1216154,
1219454,
1234032,
1271846,
1291420,
},
["裂地重踏"] = {
409885,
},
["[DNT] Smell-o-vision"] = {
409886,
},
["[DNT] Teleport for Vault failsafe 2"] = {
409887,
},
["斯克里多萨的浓郁才思"] = {
409888,
},
["精华集萃"] = {
409896,
},
["玩家"] = {
409897,
417800,
},
["Buff 1 [DNT]"] = {
409901,
},
["Buff 2 [DNT]"] = {
409902,
},
["Buff 3 [DNT]"] = {
409903,
},
["捕物器"] = {
409912,
409926,
434664,
},
["医疗包工具——急救"] = {
409915,
},
["震慑猛攻"] = {
409921,
},
["相位穿透"] = {
409927,
409937,
411224,
},
["[DNT] Burrow and Teleport"] = {
409948,
},
["Push Loot [DNT]"] = {
409950,
421100,
421108,
421113,
421114,
421116,
421117,
425764,
1217832,
1231802,
1249048,
1265413,
1269188,
},
["燃焰之怒"] = {
409964,
},
["[DNT] Neltharion Stats"] = {
409970,
},
["前往塔尔格拉布"] = {
409982,
409985,
409986,
413838,
},
["致胜符记"] = {
409987,
457062,
457167,
},
["放弃玩家"] = {
409989,
440972,
1269063,
},
["Flag Hat Negotiation Step 1 Complete [DNT]"] = {
409991,
},
["[DNT] Holding Fishing Rod"] = {
409995,
},
["[DNT] Practice Cast"] = {
409997,
},
["[DNT] Successful Cast"] = {
409998,
},
["[DNT] Burrow and Teleport 2"] = {
410000,
},
["斯克利毕的奇妙漫旅"] = {
410017,
},
["始源裂痕"] = {
410018,
},
["晦暗咒言"] = {
410024,
411708,
},
["废除"] = {
410031,
},
["Energy [DNT]"] = {
410066,
},
["Aiding the Accord - Cave - Quest Complete [DNT]"] = {
410067,
},
["Aiding the Accord - Suffusion - Quest Complete [DNT]"] = {
410068,
},
["Aiding the Accord - Researchers - Quest Complete [DNT]"] = {
410069,
},
["暗影烈焰能量"] = {
410073,
},
["灵牙活力"] = {
410082,
},
["真空不谐"] = {
410088,
},
["饮水的卓格巴尔"] = {
410128,
},
["托姆"] = {
410130,
},
["菲亚里的炽烈炖煮"] = {
410135,
},
["[DNT] Eat Stew"] = {
410141,
},
["[DNT] Horseman Cackle"] = {
410143,
410146,
},
["Rescue credit [DNT]"] = {
410149,
},
["[DNT] Control Aura"] = {
410150,
},
["Flag Player can see Hat in Vendor [DNT]"] = {
410152,
},
["暗影烈焰之灵"] = {
410153,
410159,
},
["10.1 Zaralek - Glimmerogg - Drogbar - Carry Torch (MDE)"] = {
410154,
},
["[DNT] Capture Mode"] = {
410155,
},
["Flag Hat Negotiation Step 2 Complete [DNT]"] = {
410157,
},
["Flag Hat Negotiation Step 3 Complete [DNT]"] = {
410158,
},
["[DNT] Hold Grub"] = {
410160,
},
["[DNT] Throw Cage - Default"] = {
410161,
},
["[DNT] Myrrit Ride Vehicle"] = {
410162,
410171,
},
["[DNT] Hold Snail"] = {
410164,
},
["[DNT] Myrrit Guardian"] = {
410165,
},
["[DNT] Quit Throw Mode"] = {
410166,
},
["[DNT] Hold Root"] = {
410168,
},
["[DNT] Hot Head"] = {
410170,
},
["熔火仪式"] = {
411205,
},
["崩塌在即"] = {
410179,
410375,
410376,
410377,
410379,
410380,
410382,
410383,
410385,
410386,
410388,
410389,
410390,
410391,
410392,
410393,
410395,
410396,
410397,
410398,
410399,
410400,
410401,
410402,
410403,
410404,
410405,
},
["[DNT] Myrrit Interact"] = {
410180,
},
["Allowed in Caves [DNT]"] = {
410181,
},
["洞穴逃脱"] = {
410184,
},
["Eject Player [DNT]"] = {
410185,
},
["奇怪的礼帽"] = {
410186,
410192,
},
["[DNT] Oathbinder"] = {
410197,
},
["冰元素光束"] = {
410198,
410337,
410340,
410341,
},
["土元素光束"] = {
410203,
410329,
410330,
410336,
},
["空气元素光束"] = {
410204,
410335,
410338,
410342,
},
["格里梅罗格分时代金券"] = {
410206,
},
["[DNT] Cudgel Screenshake"] = {
410208,
},
["Death Plane [DNT]"] = {
410210,
410212,
411009,
411010,
424149,
424151,
},
["[DNT] Wallclimb Indicator Visual"] = {
410213,
410237,
},
["米里特的挖掘伙伴"] = {
410214,
},
["Burrow with Player [DNT]"] = {
410215,
},
["坚如大地"] = {
410218,
},
["地覆猛击"] = {
410219,
},
["Shadowflame Power [DNT]"] = {
410221,
},
["Gloom Conflagration Timer [DNT]"] = {
410222,
},
["[DNT] Test Spell for Area Fill"] = {
410224,
},
["焰影焚烧"] = {
410226,
},
["狱钢冲击护卫盾"] = {
410229,
455213,
},
["庞佐的油膏"] = {
410242,
410281,
},
["辐光屏障"] = {
410249,
},
["命途劫难"] = {
410253,
},
["霸王"] = {
410260,
},
["痛楚餐点"] = {
468484,
},
["[DNT] Spellvis for Spectral State"] = {
410268,
},
["缠结虚空"] = {
410270,
1257597,
1257599,
1257602,
1257604,
},
["召唤卓格巴尔帮手"] = {
410273,
410274,
410282,
410283,
},
["血肉肿块"] = {
410279,
410286,
1257616,
1257720,
},
["嗅探鼠"] = {
410280,
},
["犄角之威"] = {
410284,
},
["扯断"] = {
410285,
410287,
1257617,
1257724,
1257913,
},
["搬运锁链"] = {
410299,
},
["阿尔法引导"] = {
410300,
410826,
},
["血锻盔甲"] = {
410301,
410305,
},
["水晶货物"] = {
410306,
},
["求战若渴"] = {
410311,
419602,
419603,
},
["[DNT] Personal Aura Test"] = {
410312,
},
["[DNT] Submerge"] = {
410313,
},
["[DNT] Personal Aura A"] = {
410317,
},
["咒术防护"] = {
410320,
},
["胶质闪鳞球"] = {
410323,
},
["胶质闪鳞"] = {
410324,
},
["携带鱼人宝宝"] = {
410325,
410378,
410384,
410744,
410796,
},
["[DNT] Personal Aura B"] = {
410326,
},
["时间线加速"] = {
414600,
},
["投掷鱼人宝宝"] = {
410328,
410381,
410387,
410746,
410794,
410797,
410799,
},
["深层口水"] = {
410333,
},
["训练收获"] = {
410345,
},
["烈火捶击"] = {
410351,
410353,
},
["时光延展"] = {
413924,
},
["荒野谐调"] = {
410354,
410406,
},
["[DNT] Personal Trainer Visual"] = {
410363,
},
["[DNT] Unearth Tablet"] = {
410366,
410367,
410368,
},
["Summon Shards [DNT]"] = {
410372,
},
["落泪"] = {
410374,
},
["Scale Block Self Ping [DNT]"] = {
410419,
},
["Remove 1 Stack: Progress + Reaction (Ping Clones+Summon) [DNT]"] = {
410420,
},
["休息区域"] = {
410499,
},
["Despawn All Personal Phases [DNT]"] = {
410505,
},
["灾难猛击"] = {
410506,
410516,
410535,
410540,
},
["无情折磨"] = {
410511,
},
["In Personal Phase (Waiting for Clean Up) [DNT]"] = {
410512,
},
["[DNT] Time Traps Stalker - Manage Despawn Aura"] = {
410514,
},
["火焰魔杖"] = {
410519,
},
["斗志"] = {
410531,
410532,
410964,
},
["漫天落烬"] = {
410537,
410538,
421329,
},
["卡扎拉开场"] = {
410541,
},
["[DNT] P2 Energize"] = {
410545,
410619,
410628,
410656,
},
["[DNT] Follow - Summon - Puzzle 1"] = {
410548,
},
["[DNT] Myrrit Guardian - Puzzle 1"] = {
410549,
},
["[DNT] Follow - Summon - Puzzle 2"] = {
410550,
},
["[DNT] Follow - Summon - Puzzle 3"] = {
410551,
},
["[DNT] Myrrit Guardian - Puzzle 4"] = {
410552,
},
["[DNT] Follow - Summon - Puzzle 4"] = {
410553,
},
["[DNT] Myrrit Guardian - Puzzle 27"] = {
410554,
},
["[DNT] Myrrit Guardian - Puzzle 3"] = {
410556,
},
["[DNT] Follow - Summon - Puzzle 5"] = {
410557,
},
["[DNT] Myrrit Guardian - Puzzle 5"] = {
410558,
},
["[DNT] Follow - Summon - Puzzle 6"] = {
410560,
},
["[DNT] Myrrit Guardian - Puzzle 6"] = {
410561,
},
["[DNT] Follow - Summon - Puzzle 7"] = {
410562,
},
["[DNT] Myrrit Guardian - Puzzle 7"] = {
410563,
},
["[DNT] Follow - Summon - Puzzle 8"] = {
410564,
},
["[DNT] Follow - Summon - Puzzle 9"] = {
410565,
},
["[DNT] Follow - Summon - Puzzle 10"] = {
410566,
},
["[DNT] Follow - Summon - Puzzle 11"] = {
410567,
},
["[DNT] Follow - Summon - Puzzle 12"] = {
410568,
},
["[DNT] Follow - Summon - Puzzle 13"] = {
410569,
},
["[DNT] Follow - Summon - Puzzle 14"] = {
410570,
},
["[DNT] Follow - Summon - Puzzle 15"] = {
410571,
},
["[DNT] Follow - Summon - Puzzle 16"] = {
410572,
},
["[DNT] Follow - Summon - Puzzle 17"] = {
410573,
},
["[DNT] Follow - Summon - Puzzle 18"] = {
410574,
},
["[DNT] Follow - Summon - Puzzle 19"] = {
410575,
},
["[DNT] Follow - Summon - Puzzle 20"] = {
410576,
},
["[DNT] Follow - Summon - Puzzle 21"] = {
410577,
},
["[DNT] Follow - Summon - Puzzle 22"] = {
410578,
},
["[DNT] Follow - Summon - Puzzle 23"] = {
410579,
},
["[DNT] Follow - Summon - Puzzle 24"] = {
410580,
},
["[DNT] Follow - Summon - Puzzle 25"] = {
410581,
},
["[DNT] Follow - Summon - Puzzle 26"] = {
410582,
},
["[DNT] Follow - Summon - Puzzle 27"] = {
410583,
},
["[DNT] Follow - Summon - Puzzle 28"] = {
410584,
},
["[DNT] Myrrit Guardian - Puzzle 8"] = {
410585,
},
["[DNT] Myrrit Guardian - Puzzle 9"] = {
410586,
},
["[DNT] Myrrit Guardian - Puzzle 10"] = {
410587,
},
["[DNT] Myrrit Guardian - Puzzle 11"] = {
410588,
},
["[DNT] Myrrit Guardian - Puzzle 12"] = {
410589,
},
["[DNT] Myrrit Guardian - Puzzle 13"] = {
410590,
},
["[DNT] Myrrit Guardian - Puzzle 14"] = {
410591,
},
["[DNT] Myrrit Guardian - Puzzle 15"] = {
410592,
},
["[DNT] Myrrit Guardian - Puzzle 16"] = {
410593,
},
["[DNT] Myrrit Guardian - Puzzle 17"] = {
410594,
},
["[DNT] Myrrit Guardian - Puzzle 18"] = {
410595,
},
["[DNT] Myrrit Guardian - Puzzle 19"] = {
410596,
},
["[DNT] Myrrit Guardian - Puzzle 20"] = {
410597,
},
["[DNT] Myrrit Guardian - Puzzle 21"] = {
410599,
},
["[DNT] Myrrit Guardian - Puzzle 23"] = {
410600,
},
["[DNT] Myrrit Guardian - Puzzle 22"] = {
410601,
},
["[DNT] Myrrit Guardian - Puzzle 24"] = {
410602,
},
["[DNT] Myrrit Guardian - Puzzle 25"] = {
410603,
},
["[DNT] Myrrit Guardian - Puzzle 26"] = {
410604,
},
["[DNT] Myrrit Guardian - Puzzle 2"] = {
410605,
},
["[DNT] Myrrit Guardian - Puzzle 28"] = {
410606,
},
["精华容器"] = {
410607,
410649,
410660,
410661,
413973,
414513,
414514,
414515,
414895,
414896,
415421,
415422,
},
["碱性烟雾标记"] = {
410612,
},
["酸性烟雾标记"] = {
410613,
},
["[DNT]Soul Rip"] = {
410614,
410617,
410618,
},
["Send Myrrit prompt [DNT]"] = {
410620,
},
["迦拉克隆的精华"] = {
410622,
410624,
},
["[DNT] P2 Energy Color"] = {
410623,
},
["时空解离"] = {
410635,
},
["将驭龙术法术放入动作条"] = {
410637,
},
["圣愿辉光"] = {
410638,
},
["Send prompt success [DNT]"] = {
410645,
},
["Send wrong prompt [DNT]"] = {
410646,
},
["太闪亮了！"] = {
410652,
},
["[DNT] P1 Energy Controller"] = {
410663,
},
["[DNT] P3 Energy Controller"] = {
410666,
},
["邮件到了！"] = {
410669,
},
["Maintain Aura: Newsy [DNT]"] = {
410670,
},
["[DNT] P1 Energy Color"] = {
410672,
},
["风暴编织者"] = {
410673,
},
["容器扰动"] = {
410682,
},
["共栖荣花"] = {
410685,
},
["芳蕊长春"] = {
410687,
},
["碎裂导管"] = {
410889,
},
["炽热先兆"] = {
410692,
},
["Warrior Arms 10.1 Class Set 4pc"] = {
410694,
},
["Umbral Detonation Lockout [DNT]"] = {
410695,
},
["Blistering Twilight Lockout [DNT]"] = {
410696,
},
["召唤时流畸体"] = {
410702,
},
["Generic - Cancel Private Conversations"] = {
410707,
},
["Light Powered Right [DNT]"] = {
410716,
},
["Black Dragon Ready Spell Cosmetic"] = {
410723,
},
["被护送人标记"] = {
410727,
},
["贝塔引导"] = {
410733,
410824,
},
["攻击鱼人"] = {
410735,
},
["Light Powered Left [DNT]"] = {
410736,
},
["重置标记"] = {
410739,
},
["Summon Dark 01 [DNT]"] = {
410745,
},
["[DNT] Parachute"] = {
410763,
},
["Summon Dark 02 [DNT]"] = {
410765,
},
["Summon Dark elementals [DNT]"] = {
410766,
},
["Summon Light [DNT]"] = {
410768,
411595,
},
["全部重置"] = {
410772,
},
["Powered [DNT]"] = {
410778,
410779,
},
["[DNT] Wagon Area Trigger"] = {
410780,
},
["回响打击"] = {
410784,
1271553,
},
["强行携带鱼人宝宝"] = {
410785,
410798,
},
["[DNT] Ignore Terrain Phase"] = {
410786,
},
["地卜术"] = {
410787,
},
["香甜气息"] = {
410788,
},
["鱼人目标标记"] = {
410795,
},
["混沌恶臭"] = {
410800,
},
["[DNT] Garrison Defender Aura"] = {
410802,
},
["Egg Visual"] = {
410810,
},
["拖动巨蛋"] = {
410811,
410818,
},
["奥米茄引导"] = {
410825,
},
["Progress Tracker [DNT]"] = {
410828,
},
["Beta Progress [DNT]"] = {
410830,
},
["Cancel Beta Progress [DNT]"] = {
410831,
},
["[DNT] Root and convo"] = {
410832,
},
["Omega Progress [DNT]"] = {
410834,
},
["Cancel Omega Progress [DNT]"] = {
410835,
},
["Pylon Progress [DNT]"] = {
410839,
},
["[DNT] Barrier Disabled"] = {
410844,
},
["[DNT] Credit: Onyx Laboratory Upper Platform Reached"] = {
410845,
},
["[DNT] Lock"] = {
410847,
410850,
},
["[DNT] Spell Visual"] = {
410849,
427322,
427338,
427491,
427577,
427647,
1216458,
},
["Guardian Protection [DNT]"] = {
410851,
},
["巨蛋移动"] = {
410852,
},
["Cosmetic - Sleep Zzz - Canceled Upon Combat [DNT]"] = {
410874,
420385,
},
["驱离打击"] = {
410875,
},
["Ebyssian Transform: Dragon -> Visage - NO ROAR VERSION [DNT]"] = {
410877,
},
["[DNT] Left Aura"] = {
410882,
},
["[DNT] Cancel Left"] = {
410884,
},
["[DNT] Right Aura"] = {
410885,
},
["[DNT] Cancel Right"] = {
410886,
},
["Event End [DNT]"] = {
410887,
},
["[DNT] Push Slime loot"] = {
410888,
446277,
},
["[DNT] Garrison Entrance"] = {
410892,
},
["[DNT] Snail Slime Visual"] = {
410897,
},
["[DNT] Speed Increase"] = {
410898,
410899,
},
["Send Correct prompt D [DNT]"] = {
410902,
},
["永恒法球"] = {
417403,
},
["时空错位的步兵"] = {
410911,
},
["[DNT] Geyser"] = {
410916,
410938,
},
["鱼堆"] = {
410919,
},
["作呕恶臭"] = {
410930,
410932,
},
["软泥之肤"] = {
410933,
410936,
},
["虚渺闪烁"] = {
410939,
410941,
},
["暗影女士的灵魂石"] = {
410940,
411286,
413964,
413965,
},
["[DNT]Golem Dragonfire Power"] = {
410945,
},
["[DNT]Golem Power Bar Color"] = {
410946,
},
["鱼桶"] = {
410949,
},
["暗影女士的魔典"] = {
410952,
},
["熔火注心"] = {
410968,
413294,
},
["[DNT] Dirt Mound"] = {
410954,
},
["Newsy Balloon [DNT]"] = {
410956,
},
["[DNT] Grimoire Kill Credit"] = {
410959,
},
["测试枭兽图腾"] = {
410961,
},
["10.1.5 Warlock Expansion - Madam Shadow Teleport [DNT]"] = {
410963,
},
["熔火心跳"] = {
410966,
},
["Irritated Visual"] = {
410967,
},
["[DNT] Return Smelly"] = {
410983,
},
["[DNT] Wrathion Bones Flying - Cosmetic"] = {
410985,
},
["[DNT] Q08 - Despawn Clone"] = {
410987,
},
["亚贝鲁斯入口RP对话场景4"] = {
410990,
},
["云雾王子视觉特效"] = {
410991,
},
["狂风消散视觉特效"] = {
410992,
},
["动荡暴风视觉特效"] = {
410993,
},
["谜云卫护"] = {
411000,
},
["坠天之星"] = {
411016,
},
["时间错位"] = {
416205,
419648,
},
["[DNT]相位"] = {
411025,
411028,
411032,
411034,
411043,
411044,
},
["[DNT]大门"] = {
411026,
411027,
411033,
411042,
411086,
},
["[DNT] - 视觉特效"] = {
411029,
},
["[DNT]验证对策"] = {
411031,
},
["[DNT]GUID检查"] = {
411035,
},
["弥散营地：霜灼"] = {
411039,
},
["[DNT]语言免疫"] = {
411040,
},
["沉重的黄金"] = {
411045,
},
["通往奥丹姆的传送门"] = {
411046,
},
["荒芜之地传送门"] = {
411048,
},
["前往提拉加德海峡的传送门"] = {
411052,
462565,
},
["气闸测试——取消/卸载"] = {
411053,
},
["气闸测试——预载"] = {
411054,
},
["气闸测试——转移"] = {
411056,
},
["[DNT]香甜气息"] = {
411058,
},
["纳兹米尔传送门"] = {
411059,
},
["Viz Aura [DNT]"] = {
411061,
411175,
411202,
411206,
411208,
},
["[DNT]混沌恶臭"] = {
411062,
},
["[DNT]召唤"] = {
411063,
},
["[DNT]召唤埋藏的财富"] = {
411064,
},
["[DNT]剧烈气味"] = {
411066,
},
["[DNT]钟响 - 信号"] = {
411072,
},
["取消光环[DNT]"] = {
411074,
},
["传送：哀泽拉斯"] = {
411080,
},
["阶段2开场光环"] = {
411082,
},
["[DNT]钟响 - 光环"] = {
411084,
},
["[DNT]钟响 - 音频"] = {
411085,
},
["非常沉重的神器"] = {
411087,
411088,
},
["DNT - 瓦德拉肯联军 - 26级 - 盘曲蜿变幼龙护甲修正"] = {
411090,
},
["鱼人宝宝治疗看护者"] = {
411095,
},
["放下神器"] = {
411096,
},
["神圣牧师10.1职业套装2件套"] = {
411097,
},
["风灵打击"] = {
411098,
1250725,
},
["[DNT] Warnings"] = {
411099,
416228,
417363,
418428,
},
["暴风之灵"] = {
411100,
},
["神器碎片"] = {
411101,
},
["完成第5章，第6章延迟（DNT）"] = {
411104,
},
["[DNT]奥兰蒂雅信号1"] = {
411105,
},
["[DNT]奥兰蒂雅信号2"] = {
411106,
},
["[DNT]奥兰蒂雅信号3"] = {
411107,
},
["本地话"] = {
411108,
},
["[DNT]漂浮原型"] = {
411109,
},
["气味炸弹"] = {
411112,
},
["锻炼"] = {
411113,
},
["裂体"] = {
411116,
413064,
413065,
413066,
},
["镜像：火灾中的卫兵[DNT]"] = {
411121,
},
["阶段：非火灾中的卫兵[DNT]"] = {
411123,
},
["完成弥散营地"] = {
411135,
},
["[DNT] Summon Sovenir Bag (MDE)"] = {
411142,
},
["[DNT] Door"] = {
411147,
},
["黄金爆发"] = {
411161,
},
["黑洞视界"] = {
1234898,
1234899,
1234900,
1234901,
1235291,
1252819,
1257711,
1257713,
1257916,
1257921,
1257922,
1257923,
1260359,
},
["光刻钥匙"] = {
411170,
411171,
411181,
411200,
411204,
411228,
411229,
411232,
411233,
411234,
411235,
411259,
411261,
411262,
411264,
411265,
411277,
411278,
411382,
411384,
411390,
411391,
411392,
},
["[DNT] Elemental Binding"] = {
411172,
411494,
},
["[DNT] Summon Skelethyr"] = {
411180,
},
["掉落零件"] = {
411185,
411190,
411192,
411193,
},
["Cancel Viz Aura [DNT]"] = {
411197,
411207,
411209,
},
["正在抚摸莱敦"] = {
411198,
},
["[DNT] Ethereal"] = {
411201,
462758,
},
["伊格纳拉烈焰"] = {
411230,
},
["[DNT]Snail Go Home Aura"] = {
411244,
},
["Summon Elementals[DNT]"] = {
411245,
},
["Maintain  Elementals[DNT]"] = {
411246,
},
["Q06 - 接受法术"] = {
411247,
411248,
},
["主队"] = {
411250,
},
["客队"] = {
411252,
},
["[DNT] Q06a - Despawn Clone"] = {
411255,
},
["庇护之地的烈风"] = {
411256,
},
["[DNT]Cancel Smell-o-vision Aura"] = {
411257,
},
["[DNT] Attack Me"] = {
411258,
},
["召唤贾拉丁灵魂"] = {
411260,
},
["[DNT] Remove Flag Aura"] = {
411268,
},
["[DNT] Neltharion Holo Recording"] = {
411271,
},
["[DNT] Warning"] = {
411273,
1247808,
},
["艾比西安形态转换"] = {
411275,
},
["[DNT]Cancel Aurantia Guardian Delay"] = {
411276,
},
["小动物套索"] = {
411283,
411285,
411296,
411301,
411960,
},
["[DNT] Attackable Target"] = {
411287,
},
["古怪的气味"] = {
411292,
},
["[DNT] Whimsical Whiff"] = {
411294,
},
["吵闹且暴躁的蝙蝠"] = {
411304,
},
["石屑喷吐"] = {
411310,
411313,
411321,
411324,
411328,
},
["[DNT] Random Events"] = {
411350,
416234,
417367,
418500,
421183,
},
["暴露的螺栓"] = {
411351,
},
["鼹鼠人潜地隧道"] = {
411356,
412369,
},
["抱抱菇"] = {
411357,
411403,
},
["Cancel Auras [DNT]"] = {
411358,
411699,
430579,
437001,
441024,
443350,
461973,
464935,
472798,
1225017,
1235099,
1240478,
1243001,
},
["投掷宝珠"] = {
411359,
412257,
},
["重启中"] = {
411360,
},
["[DNT] Hugshroom"] = {
411361,
411362,
411363,
},
["[DNT] Summon Bolt 001"] = {
411365,
},
["Cancel All Private Conversations [DNT]"] = {
411366,
},
["喂食玛格莫莱克斯"] = {
411368,
},
["召唤贾拉丁灵魂同伙-A"] = {
411373,
},
["奈萨里奥的影像"] = {
411388,
411389,
},
["纠缠海藻"] = {
411394,
},
["邪能水晶强化"] = {
411398,
411456,
},
["幽魂痛击"] = {
411404,
},
["泡泡弹幕"] = {
411596,
411597,
411604,
},
["放下邪能水晶"] = {
411410,
411420,
},
["[DNT] Shady Individual Kill Credit"] = {
411411,
},
["金葵的茶"] = {
411412,
},
["不显眼的水晶"] = {
411413,
411414,
412593,
412597,
},
["[DNT] Shadow Cosmetic"] = {
411415,
},
["Mr. Sunflower Reaction conversation [DNT]"] = {
411418,
},
["接收器"] = {
411422,
},
["Enter Delves (DNT)"] = {
411423,
},
["召唤贾拉丁灵魂同伙-B"] = {
411425,
},
["贾拉丁幽灵之罐"] = {
411427,
},
["指挥扫描"] = {
411428,
},
["时光织造"] = {
411429,
411433,
411434,
},
["蜗牛黏质"] = {
411431,
},
["Scan Target [DNT]"] = {
411435,
},
["野蛮裂伤"] = {
411437,
},
["[DNT] Slam Screenshake"] = {
411440,
},
["[DNT] Summon Bolt 002"] = {
411441,
},
["[DNT] Summon Bolt 003"] = {
411442,
},
["[DNT] Summon Bolt 004"] = {
411443,
},
["[DNT] Summon Bolt 005"] = {
411444,
},
["[DNT] Summon Bolt 006"] = {
411446,
},
["Ritual of Summoning - Summon Portal [DNT]"] = {
411447,
415241,
},
["[DNT] Peeved Despawn Bolts Ping"] = {
411450,
},
["Cosmetic - Taking Notes, Drogbar"] = {
411451,
},
["蜗牛速度"] = {
411454,
411564,
},
["[DNT] Exposed Bolt Despawn"] = {
411455,
},
["粘滑步伐"] = {
411459,
},
["艾鱼拉斯黏液"] = {
411460,
},
["菲莱克突袭：烟幕预加载（占位字符）"] = {
411463,
},
["蜗牛疫病"] = {
411466,
},
["[DNT] Peeved Reboot Heal"] = {
411468,
},
["Scan Target Cancel [DNT]"] = {
411475,
},
["拉动暴露的螺栓"] = {
411495,
},
["准备直升机"] = {
411497,
467448,
1298055,
1320593,
},
["[DNT] Pull Exposed Bolt Beam"] = {
411498,
},
["飞焰"] = {
411502,
},
["[DNT]Gold Spell Effect"] = {
411506,
},
["[DNT] Summon Smelly Object Trigger"] = {
411522,
},
["[DNT] Q07a - RP Finished Aura"] = {
411524,
},
["[DNT] Exit"] = {
411525,
448798,
},
["音效光环"] = {
411529,
1246509,
},
["回春法阵"] = {
411541,
411544,
414599,
},
["[DNT] Q07xa - On Accept"] = {
411543,
},
["时光传送至洛丹伦"] = {
411545,
},
["[DNT] Pressure Plate On"] = {
411546,
},
["[DNT] Pressure Plate Off"] = {
411548,
},
["Channel Interrupt Proxy [DNT]"] = {
411549,
},
["成功的探险"] = {
411552,
},
["[DNT] Drogbar Weights"] = {
411554,
},
["时光传送至纪元边界"] = {
411555,
},
["[DNT] Exposed Bolt 001 Removed Ping"] = {
411557,
},
["[DNT] Exposed Bolt 002 Removed Ping"] = {
411558,
},
["[DNT] Exposed Bolt 003 Removed Ping"] = {
411559,
},
["[DNT] Exposed Bolt 004 Removed Ping"] = {
411560,
},
["[DNT] Exposed Bolt 005 Removed Ping"] = {
411561,
},
["[DNT] Exposed Bolt 006 Removed Ping"] = {
411562,
},
["邪能水晶投掷"] = {
411570,
},
["马格莫斯纳克斯"] = {
411573,
},
["Altar of Storms Teleport [DNT]"] = {
411574,
},
["饱餐蜗牛"] = {
411581,
},
["莫莱德卡3000"] = {
411588,
411589,
},
["最近扫描过"] = {
411592,
},
["[DNT] Kagni Visuals"] = {
411599,
},
["沸煮"] = {
411607,
},
["Beta Despawn [DNT]"] = {
411611,
},
["[DNT] Anvil Visual"] = {
411612,
},
["元素冲撞"] = {
411618,
},
["[DNT] Credit: Final Boss Room Entry Reached"] = {
411620,
},
["[DNT] Q08 - Wagon Entrance Scene"] = {
411621,
},
["魔力爆发"] = {
411625,
},
["[DNT] Q08 - Wagon Entrance Scene - Abandon"] = {
411627,
},
["Frost Orb [DNT]"] = {
411645,
},
["Fire Orb [DNT]"] = {
411646,
},
["[DNT] Candle Visual"] = {
411651,
},
["Seated (Ground) Talk>Talk [DNT]"] = {
411654,
},
["Conversation Aura: Seated Talk - Niffen [DNT]"] = {
411655,
},
["雄辩滔滔"] = {
411658,
411667,
},
["咩列"] = {
411660,
},
["专横傲慢"] = {
411661,
},
["Flame intro bolt [DNT]"] = {
411664,
},
["[DNT] Scrolls Visual"] = {
411668,
},
["[DNT] Experiment Visual"] = {
411683,
},
["召唤羽毛笔"] = {
411685,
},
["Cancel Frost [DNT]"] = {
411686,
},
["Cancel Fire [DNT]"] = {
411687,
},
["[DNT] Shortcut Switch FX"] = {
411689,
},
["[DNT] Djrumming"] = {
411690,
},
["任务进度"] = {
411691,
},
["[DNT] Summon Crystal Worm"] = {
411694,
},
["灭火冰霜"] = {
411696,
411702,
411768,
},
["化霜烈焰"] = {
411698,
411705,
},
["垂涎噬咬"] = {
411700,
},
["构筑沙尔维伦"] = {
412013,
},
["原始感官"] = {
411710,
},
["[DNT] RP Conduit Visual Aura"] = {
411723,
},
["黑曜石涂层"] = {
411725,
},
["[DNT] Summon Hearthstone Card"] = {
411726,
},
["组合碎片"] = {
411838,
},
["[DNT] Disarm"] = {
411741,
413609,
420662,
420675,
},
["真视"] = {
411745,
},
["Specimen Vial Stalker RP Transform [DNT]"] = {
411746,
},
["源质碎片"] = {
411748,
411749,
},
["[DNT] Trash Worldstate Check"] = {
411751,
},
["Flame Intro Explosion [DNT]"] = {
411752,
},
["Minister of Air VFX"] = {
411753,
},
["[DNT]Kill Trash"] = {
411757,
411758,
},
["Flame Intro Bolt Aura [DNT]"] = {
411759,
414810,
},
["Shadow intro bolt [DNT]"] = {
411760,
},
["Shadow Intro Bolt Aura [DNT]"] = {
411761,
414811,
},
["Shadow Intro Explosion [DNT]"] = {
411762,
},
["Visual: Wrathion Reading [DNT]"] = {
411766,
},
["[DNT] Wrathion Tome - Gives To Player"] = {
411771,
},
["离开熔岩球游戏"] = {
411776,
},
["[DNT] Q02 - Despawn Clone"] = {
411779,
},
["头部灵魂石"] = {
411783,
},
["登象！"] = {
411786,
411790,
},
["测试召唤"] = {
411788,
},
["[DNT] Cancel Invis"] = {
411789,
},
["光鲜的燃焰之环"] = {
411826,
},
["[DNT] Pylon Knockback"] = {
411796,
},
["[DNT] Honeypelt Throws Bait"] = {
411797,
},
["纳兹乌罗微粒"] = {
412624,
412637,
},
["沃拉克西安的覆鳞"] = {
411801,
},
["玩家检查"] = {
411806,
1310091,
1310093,
},
["菲莱克之狂"] = {
411807,
411810,
},
["[DNT] Neltharion Hologram Replay"] = {
411815,
},
["[DNT] Q07a - Sabellian Ping"] = {
411816,
},
["10.1 Fyrakk Assaults - Fyrakk is Approaching - Player Visual (ZTO)"] = {
411818,
},
["切换到变异的龙人兹斯卡恩VO"] = {
411819,
},
["切换到龙希尔兹斯卡恩VO"] = {
411820,
},
["[DNT] Q07xa - Clear Aura"] = {
411822,
},
["[DNT] Interact: Instigator Aura"] = {
411823,
},
["中和之力"] = {
411828,
411829,
},
["烈焰毁灭"] = {
411839,
},
["[DNT] Swimming in Lava"] = {
411857,
},
["嗨"] = {
411863,
},
["See 1 [DNT]"] = {
411864,
},
["See 2 [DNT]"] = {
411865,
412319,
},
["See 3 [DNT]"] = {
411866,
},
["See 0 [DNT]"] = {
411867,
},
["Map Hint [DNT]"] = {
411868,
},
["[DNT] Aberrus - Rashok - Sound Boost - Test"] = {
411869,
},
["暗影之罐"] = {
411902,
411903,
},
["烈焰之罐"] = {
411906,
411909,
},
["大宰相埃尔坦特效"] = {
411915,
},
["骇火喷发"] = {
411918,
},
["碎裂狱钢"] = {
411921,
},
["巨颚钻头"] = {
411923,
411924,
},
["星界飞腾"] = {
411927,
412599,
412600,
},
["猎头煞星"] = {
411929,
411930,
},
["根莓岩昔"] = {
411931,
},
["战地绝望磁铁"] = {
411933,
},
["电磁动性"] = {
411934,
},
["振奋流沙"] = {
411935,
},
["[DNT] Pylon Ping"] = {
411936,
},
["[DNT] Pylon Explosion"] = {
411939,
413792,
},
["[DNT] Robot Explosion"] = {
411941,
},
["<DNT> Main Console"] = {
411943,
},
["<DNT> Ore Processors"] = {
411945,
},
["千年援手"] = {
411949,
},
["[DNT]Shadowflame Aura Visual"] = {
411962,
},
["[DNT]Stun Self 5s"] = {
411967,
},
["[DNT] Field Despair Bot Knockback"] = {
411986,
},
["Cosmetic Visual [DNT]"] = {
421433,
},
["时光近战强化"] = {
412011,
412017,
},
["[DNT] Mass Disintegration"] = {
412014,
412069,
},
["[DNT] Test Sound VO Mono with Stereo Sweetener"] = {
412026,
},
["Light Trigger - Player"] = {
412037,
},
["财宝地精现身！"] = {
412038,
},
["熔岩冲刺"] = {
412047,
423406,
},
["Light Maintain Aura - Player"] = {
412048,
},
["时间割裂"] = {
412065,
},
["[DNT]Deactivate Dragonfire Traps Aura"] = {
412070,
},
["DNT Treasure Goblin Portal"] = {
412076,
},
["[DNT] Deep Breath"] = {
412082,
412085,
},
["[DNT] Evil Chromie Trash Gun Robot Spawn - Add Gun"] = {
412086,
},
["践踏生物"] = {
412094,
},
["[DNT] Player Cast Robot Magnet Aura - Enter"] = {
412102,
},
["地震勘测"] = {
412105,
412119,
},
["电磁抗性"] = {
412106,
},
["[DNT] Player Cast Robot Magnet Aura - Exit"] = {
412108,
},
["观光"] = {
412112,
412654,
},
["沉思宝珠"] = {
418418,
418435,
},
["深攫根须"] = {
412151,
412155,
412157,
412162,
412163,
412173,
},
["黑暗蔽影"] = {
412152,
412154,
},
["Unmarred Lasher Visual"] = {
412153,
},
["取消黑暗"] = {
412158,
},
["辉光坚毅"] = {
412168,
},
["无休啃咬"] = {
412172,
},
["熔火偏斜"] = {
412176,
},
["砾石污秽"] = {
412186,
412187,
412213,
},
["灌电千兆冲击"] = {
412200,
},
["障目沙暴"] = {
412212,
412215,
412238,
412242,
412244,
412708,
412709,
},
["放置岩石"] = {
412216,
},
["安波莎在接受Ch2事件时被烧焦"] = {
412217,
},
["黑暗优势"] = {
412222,
},
["受伤的看护者治疗看护者"] = {
412229,
},
["箱匣穿梭"] = {
412241,
},
["奥术置换"] = {
412252,
412275,
412276,
},
["残存光明"] = {
412265,
},
["[DNT] No Laughing Matter Guardian - Thomas"] = {
412266,
412267,
},
["黑焰风暴"] = {
412288,
412620,
},
["[DNT] Alt Faction You"] = {
412291,
412292,
412295,
},
["[DNT] Alt Faction Tabard"] = {
412297,
},
["最近在此放置过生物诱饵"] = {
412299,
},
["黑焰飞羽"] = {
412313,
412332,
},
["笨手笨脚"] = {
412323,
},
["[DNT]Zskarn Achievement Tracker"] = {
412327,
},
["光源个人物品（5次使用）"] = {
412347,
},
["强化的时光轻纱"] = {
412359,
421447,
},
["[DNT] Death Transformation"] = {
412357,
},
["[DNT] Madam Shadow's Soulstone NPC Cast"] = {
412358,
},
["钙化爆发"] = {
412361,
},
["阿提卡之光"] = {
412363,
426361,
},
["开裂大地"] = {
412366,
412372,
412394,
420476,
420477,
},
["防尘遮罩"] = {
412371,
},
["昏沉之沙"] = {
412378,
},
["[DNT]Curse Kill Credit"] = {
412380,
},
["光源投掷"] = {
412381,
412382,
},
["[DNT] Molten Vortex"] = {
412407,
},
["发条重殴"] = {
412408,
},
["美食炼金术"] = {
412414,
},
["晶脉齿舌"] = {
412420,
},
["美食清空"] = {
412436,
},
["广域践踏"] = {
412441,
412444,
412446,
412460,
412463,
},
["DNT Countdown Timer"] = {
412445,
430559,
1238959,
1240032,
1320111,
},
["剥石之爪"] = {
412448,
412449,
},
["[DNT] Thomas Finds Stone Conversation"] = {
412451,
},
["[DNT] Cover Death Transformation"] = {
412472,
},
["冰术师帽子"] = {
412484,
},
["炎术师帽子"] = {
412487,
},
["肚皮鱼"] = {
412489,
},
["大法师帽子"] = {
412491,
},
["灭世巨臂"] = {
412492,
412493,
412494,
},
["钢铁之腿"] = {
412495,
412496,
},
["Keep Totem Handy [DND]"] = {
412503,
},
["光环：肉桂香"] = {
412512,
},
["[DNT] Summon Legion You"] = {
412515,
},
["光环：无迹气味"] = {
412517,
},
["[DNT] Cancel Legion You Aura"] = {
412520,
},
["胜利者 - 脉冲"] = {
412523,
},
["胜利者 - 姿势"] = {
412561,
421062,
},
["[DNT] Bell Toll - Aura"] = {
412565,
},
["[DNT] Bell Toll - Audio"] = {
412567,
},
["胜利者 - 姿势b"] = {
412568,
},
["[DNT]Conduit Stalker Inactive Visual Aura"] = {
412575,
},
["[DNT] Kill Credit: Suzannah Soulstone"] = {
412576,
},
["[DNT] Thomas Reunites With Suzannah"] = {
412577,
},
["[DNT]Conduit Stalker Active Visual Aura"] = {
412578,
},
["(DNT) Travel Instantly to Valdrakken"] = {
412579,
},
["[DNT] Cultist Stuns Thomas"] = {
412588,
414012,
},
["[DNT] Kill Credit: Gina Soulstone"] = {
412594,
},
["[DNT] Kill Credit: Joel Soulstone"] = {
412596,
},
["德鲁伊帽子"] = {
412606,
},
["[DNT] Headless Horseman Spawn Cosmetic"] = {
412608,
},
["[DNT] Complete Quest Cancels"] = {
412615,
},
["[DNT] Shadowflame Tank Broken"] = {
412617,
},
["黑檀步伐"] = {
412618,
},
["Dummy - Interact Spell on Creature Record [DNT]"] = {
412619,
},
["暗影烈焰喷射"] = {
412622,
412628,
},
["碎裂之焰旗帜"] = {
412626,
412631,
412633,
},
["[DNT] Laura's Test Spell"] = {
412630,
},
["Light Maintain Aura - Small"] = {
412634,
442506,
},
["捐献光耀残渣"] = {
412635,
412638,
415780,
416073,
416074,
416100,
416859,
426045,
426083,
426092,
426119,
426128,
426135,
426139,
426163,
426164,
431254,
431260,
431261,
431262,
431947,
432019,
432020,
433208,
433209,
433210,
433321,
436872,
436873,
436877,
436912,
436914,
436915,
436916,
442524,
},
["尺寸调整"] = {
412639,
442504,
},
["Light Trigger - Small"] = {
412640,
442563,
},
["Light Maintain Aura - Large"] = {
412646,
442514,
},
["Light Maintain Aura - Biggest"] = {
412647,
442515,
},
["Light Trigger - Large"] = {
412649,
442582,
},
["Light Trigger - Biggest"] = {
412650,
442586,
},
["[DNT] Legion You Gear"] = {
412659,
},
["[DNT] Flame Additive"] = {
412663,
},
["[DNT] Shadow Additive"] = {
412664,
},
["拿取金币"] = {
412665,
},
["Light Maintain Aura - Medium"] = {
412666,
442509,
},
["Light Trigger - Medium"] = {
412667,
442574,
},
["[DNT] Base Sword visual"] = {
412670,
},
["好多钳"] = {
412672,
412674,
},
["[DNT] Sword Transform Trigger"] = {
412676,
},
["光环叠加"] = {
412677,
442519,
},
["大钳子"] = {
412678,
},
["Shandris Guardian [DNT]"] = {
412679,
412682,
412752,
412753,
},
["叠加计时"] = {
412680,
442548,
},
["叠加移除"] = {
412681,
442549,
},
["Salma Saldean Breadbasket Guild Name Override [DNT]"] = {
412683,
},
["Farmer Saldean Breadbasket Guild Name Override [DNT]"] = {
412684,
},
["剑刃召唤"] = {
412690,
},
["Fire Visual [DNT]"] = {
412691,
413261,
414776,
433755,
473693,
1218518,
},
["近在咫尺"] = {
412701,
},
["近距离取消"] = {
412702,
},
["彰显你的力量"] = {
412716,
417080,
},
["[DND] Quest Credit Check"] = {
412717,
},
["哨兵的遮蔽"] = {
412731,
412766,
412804,
},
["不屈领域"] = {
412733,
},
["Area Visual [DNT]"] = {
412739,
412743,
414060,
414061,
},
["Visible Test Aura [DNT]"] = {
412742,
},
["X.X Hunter - Pet Model Test - Test Spell - SJC"] = {
412744,
},
["Point Visual [DNT]"] = {
412745,
},
["圣光充能移除器"] = {
412746,
},
["禁锢之光"] = {
415223,
},
["圣光充能"] = {
412748,
},
["携带迷时幼崽"] = {
412760,
},
["[DNT] Spider Tank Death Explosion"] = {
412764,
},
["[DNT] AICast: Pings"] = {
412765,
},
["迷时腐朽"] = {
412768,
},
["[DNT] Cancel Bear Cub Aura"] = {
412771,
},
["腐朽领域"] = {
412772,
412794,
},
["鼓点独奏"] = {
412775,
412778,
412781,
},
["锋芒利爪"] = {
412795,
},
["迅捷反应"] = {
412796,
1241851,
},
["机智大脑"] = {
412799,
},
["灵活关节"] = {
412801,
},
["厚实体肤"] = {
412802,
},
["[DNT] Set Daily Flag for WDC"] = {
412807,
},
["[DNT] Summon Guardian: Maiev Shadowsong"] = {
412808,
412809,
},
["运送中"] = {
412811,
},
["[DNT] Pre-RP Transform"] = {
412812,
},
["[DNT] RP Transform"] = {
412813,
},
["吸引群众"] = {
412819,
},
["[DNT] On Platform"] = {
412821,
},
["壮实肌肉"] = {
412828,
},
["蓬松毛皮"] = {
412829,
},
["强健腿肌"] = {
412832,
412847,
412848,
417637,
417638,
},
["敏锐视觉"] = {
412833,
},
["强健心脏"] = {
412834,
},
["炽焰启示"] = {
412837,
412838,
412927,
},
["向粉丝招手"] = {
412844,
417109,
},
["奥达拉斯变异宝珠"] = {
412846,
},
["神偷皮特！"] = {
412853,
412854,
},
["加入汲心宝库队列"] = {
412855,
},
["加入丰饶圣物所队列"] = {
412856,
},
["加入石中殷红队列"] = {
412857,
},
["加入谒见傲慢队列"] = {
412858,
},
["加入典狱长先锋军队列"] = {
412859,
},
["加入晦暗刑狱队列"] = {
412860,
},
["加入命运镣铐队列"] = {
412861,
},
["加入典狱长的报复队列"] = {
412862,
},
["加入创生基石队列"] = {
412863,
},
["加入幻磷平原队列"] = {
412864,
},
["加入统御之握队列"] = {
412865,
},
["加入宏伟蓝图队列"] = {
412866,
},
["Ritual [DNT]"] = {
412870,
},
["Umbral Detonation Achievement Aura [DNT]"] = {
412871,
},
["砸下的巨石"] = {
412873,
412874,
},
["Fiery Meteor Achievement Aura [DNT]"] = {
412878,
},
["[DNT]Unstable Embers"] = {
413110,
},
["炽燃爆发"] = {
412895,
412901,
412903,
412905,
},
["[DNT] Excavator Drill Emote"] = {
412896,
},
["Blistering Twilight Achievement Aura [DNT]"] = {
412899,
},
["圣光充能增加（增加1层）pt2.（MDE）"] = {
412904,
},
["[DNT] Kill Credit: Cultist Appears"] = {
412908,
},
["智力之神符"] = {
1239887,
},
["分析高脚杯"] = {
412910,
},
["Light Charging Missile (Visual) Pt1.  (MDE)"] = {
412911,
},
["[DNT] Q01 - Relic Visual"] = {
412913,
},
["[DNT] Evil Chromie - Track Player Clones Spawned"] = {
412915,
},
["Blacktalon Battleshout [DNT]"] = {
412917,
},
["Spawn Shadowflame Remnant [DNT]"] = {
412918,
},
["[DNT] Arcane Familiar - Visual"] = {
412919,
},
["束缚攫握"] = {
412920,
412924,
},
["[DNT] Research Familiar - Split Up"] = {
412921,
412926,
412931,
},
["[DNT] Timeport to Feralas"] = {
412923,
},
["[DNT] Timeport to Everywhere Inn"] = {
412929,
419247,
419449,
},
["Summon Shadowflame Remnant [DNT]"] = {
412932,
},
["灌输知识"] = {
412934,
420397,
420398,
},
["[DNT] Spider Tank Electric Emote"] = {
412940,
},
["Loa wearing Mask [DNT]"] = {
412942,
421522,
},
["实地勘察"] = {
412945,
412946,
414779,
414780,
415502,
415503,
415782,
415783,
415885,
415886,
415978,
415980,
416292,
416293,
416306,
416307,
416442,
416443,
416444,
416445,
416657,
416658,
416659,
416660,
418377,
418378,
418379,
418380,
418702,
418703,
418704,
418705,
421568,
421569,
421572,
421577,
},
["Shadowflame Remnant Spawn Achievement Aura [DNT]"] = {
412978,
},
["时光传送至秩序神殿"] = {
412980,
},
["Fire Specimen Vial Transform [DNT]"] = {
412981,
},
["Shadow Specimen Vial Transform [DNT]"] = {
412982,
},
["Shadowflame Specimen Vial Transform [DNT]"] = {
412983,
},
["Rogue Waves Precast VFX"] = {
412984,
412985,
},
["时光传送至提尔要塞"] = {
412986,
413908,
418278,
},
["[DNT]Jump"] = {
412987,
413782,
413784,
},
["遗骸魔药"] = {
412989,
},
["[DNT] Zombie Explosion"] = {
412992,
},
["Light Trigger - Small +"] = {
412993,
442565,
},
["Light Maintain Aura - Small+"] = {
412994,
442508,
},
["[DNT] Zombie Aura"] = {
412996,
},
["吸收治疗量"] = {
412998,
},
["Light Maintain Aura - Biggest +"] = {
413006,
442518,
},
["Light Trigger - Biggest +"] = {
413007,
442593,
},
["裂时斩"] = {
413013,
},
["[DNT] Kill Credit: First Soulstone"] = {
413016,
},
["Light Trigger - Medium +"] = {
413017,
442579,
},
["Light Maintain Aura - Medium +"] = {
413018,
442512,
},
["[DNT] Nerubian Caster Channel Emote"] = {
413022,
},
["假人护符"] = {
413036,
413038,
},
["组合烈焰"] = {
413037,
413040,
},
["[DNT] Ghoul Random Leap"] = {
413035,
},
["[DNT] Ghoul Leap"] = {
413039,
},
["[DNT] Ghoul Kill and Eat"] = {
413042,
},
["深暗回响"] = {
1239252,
},
["[DNT] ARTC - CAN"] = {
413048,
},
["[DNT] Timeport to Tiragarde Sound"] = {
413053,
},
["[DNT] Achievement Tracker"] = {
413056,
413077,
},
["伯拉勒斯帽子伪装"] = {
413057,
},
["[DNT] Cancel Hat Disguise Aura"] = {
413058,
},
["哨兵的哨子"] = {
413062,
413063,
413092,
},
["[DNT] Djaruun Area Trigger"] = {
413067,
},
["[DNT]Golem Drain Spell"] = {
413069,
},
["Cancel Looping AI Action"] = {
413081,
},
["[DNT] Jump to End Location"] = {
413087,
},
["[DNT] Play Scene - UEP"] = {
413090,
},
["[DNT] Dragon Isles - Sound Squisher - Wind Silencer"] = {
413101,
},
["虚空伟力"] = {
413106,
},
["[DNT] Trigger Despawn"] = {
413108,
},
["时光陷阱！"] = {
413112,
},
["时日无多！"] = {
413115,
},
["岩浆蛞蝓"] = {
413119,
},
["攻城猛犸象"] = {
413121,
},
["扎卡利射弩者"] = {
413122,
},
["岩石蜗牛"] = {
413125,
},
["洞穴甲虫"] = {
413126,
},
["回旋锋匕"] = {
413127,
413131,
413136,
},
["灰烬鼠"] = {
413128,
},
["末日喷涌"] = {
413130,
413137,
413138,
},
["暗影熔岩挥击"] = {
413135,
},
["旋风之盾碎片"] = {
413157,
413159,
},
["[DNT] Kill Scarlet Cultist"] = {
413160,
},
["[DNT] Create Family Soulstones"] = {
413161,
},
["迷失云间"] = {
413165,
413166,
},
["[DNT] Summon Aggro Helper"] = {
413173,
472749,
1213722,
},
["时光箭雨"] = {
413177,
413193,
413195,
413196,
413202,
413220,
},
["[DNT] RTC - TGA"] = {
413180,
},
["[DNT] FREEDOM"] = {
413181,
},
["[DNT] Cancel Stuff"] = {
413183,
},
["Mount Hippogryph [DNT]"] = {
413185,
},
["[DNT] Hunter Killer Ping - Player Collision"] = {
413198,
},
["[DNT] Temporal Conflux"] = {
413200,
},
["[DNT] Black Whelp Dailes Just Unlocked, Set Daily Flag for WDC"] = {
413204,
},
["[DNT]Neldris Vat Break Periodic"] = {
413206,
},
["召唤：影盲小蜘蛛"] = {
413207,
413216,
},
["[DNT] Cancel Temporal Conflux"] = {
413210,
},
["时触"] = {
413211,
},
["时光轻纱充能"] = {
413212,
413225,
413233,
},
["[DNT]Thadrion Vat Break Periodic"] = {
413214,
},
["正常的克罗米"] = {
413221,
},
["[DNT] Red Whelp Dailes Just Unlocked, Set Daily Flag for WDC"] = {
413226,
},
["[DNT] Bronze Whelp Dailes Just Unlocked, Set Daily Flag for WDC"] = {
413227,
},
["[DNT] Blue Whelp Dailes Just Unlocked, Set Daily Flag for WDC"] = {
413228,
},
["[DNT] Green Whelp Dailes Just Unlocked, Set Daily Flag for WDC"] = {
413229,
},
["叠加上限"] = {
413239,
},
["召唤传令官"] = {
413240,
},
["位置已占领"] = {
413241,
413398,
413437,
415442,
415473,
415486,
415511,
415540,
},
["清除远古记忆光环"] = {
413244,
},
["[DNT] Rotpaw event"] = {
413245,
},
["时光传送至暗影大厅"] = {
413250,
},
["坠天风暴"] = {
413262,
},
["坠天新星"] = {
413263,
},
["电力"] = {
413270,
413327,
},
["流电打击"] = {
413281,
413282,
413283,
413284,
413288,
413300,
},
["下击暴流"] = {
413460,
413462,
},
["[DNT] Vat Break Explosion"] = {
413298,
413299,
413309,
413314,
},
["改变风向"] = {
413313,
},
["[DNT] Jump Into Rift"] = {
413318,
},
["[DND] On Quest"] = {
413320,
},
["[DND] On Quest Cancel"] = {
413321,
},
["重启"] = {
413322,
},
["[DNT] Stun Aura"] = {
413333,
},
["愈伤之焰"] = {
413334,
},
["暗影烈焰流星"] = {
413340,
413341,
413345,
413346,
},
["[DNT] Land In Rift"] = {
413344,
},
["治疗信号"] = {
413347,
},
["[DNT] Summon Prototype"] = {
413354,
},
["[DNT] Whirlwind Aura"] = {
413355,
},
["Cancel Order Hall Bypass [DNT]"] = {
413356,
},
["[DNT] Summon Poodad"] = {
413358,
},
["Raszageth Player Tracker"] = {
413368,
413369,
},
["Send Event  [DNT]"] = {
413370,
461293,
},
["敬礼！"] = {
413371,
417120,
},
["说哭就哭"] = {
413372,
417122,
},
["放声咆哮！"] = {
413373,
417126,
},
["让我们看看你的大笑！"] = {
413374,
417127,
},
["跳舞！"] = {
413375,
417128,
},
["[DNT]Tactical Destruction"] = {
413377,
},
["Face Player Area Trigger  [DNT]"] = {
413383,
},
["过载接地场"] = {
413465,
},
["Intermission Missiles to Shadowflame Vial [DNT]"] = {
413391,
},
["洞察真视"] = {
413394,
},
["时光传送至达拉然"] = {
413401,
},
["[DNT] Power Stack Test + Credit Tracker (Minor Finds)"] = {
413408,
},
["艾泽拉斯幼龙骑手"] = {
413409,
},
["沙斯亚尔雕文"] = {
413413,
},
["[DNT] Conversation: Q02 Pre-Quest"] = {
413414,
},
["增辉"] = {
413420,
},
["赋权委任"] = {
413424,
},
["涟漪圣歌"] = {
413426,
},
["永恒循环之戒"] = {
413436,
},
["开启唤魔师第3专精"] = {
413441,
413484,
},
["疲乏斥逐"] = {
426851,
},
["生命结界"] = {
413443,
423459,
425794,
428983,
428984,
},
["龙喉侦测"] = {
413452,
},
["风暴边缘延迟"] = {
413455,
},
["时光传送至丹奥加兹"] = {
413459,
},
["保护瓦露奈"] = {
413461,
},
["叠加"] = {
413478,
442521,
},
["[DNT] Make it Bearable"] = {
413480,
},
["命脉离解"] = {
413481,
420898,
420915,
420920,
423360,
423370,
423455,
423456,
425120,
425214,
},
["攻击烈焰"] = {
413485,
},
["梦境桎梏"] = {
413486,
413572,
422076,
422143,
422147,
422167,
423854,
},
["[DNT] Hot Potato Vehicle Aura"] = {
413526,
},
["松解"] = {
445711,
},
["过载的碎屑手榴弹"] = {
413530,
},
["[DNT] Check Unstable Essence Casts"] = {
413541,
},
["[DNT] Timeport to Naxxramas"] = {
413549,
},
["[DNT]  Check Unstable Essence Casts"] = {
413551,
},
["风雷之怒"] = {
413552,
413592,
},
["投掷过载的碎屑手榴弹"] = {
413553,
},
["[DNT] Demonic Eyes"] = {
413554,
413598,
413793,
},
["与目标开战"] = {
413556,
},
["悬挂的蛛母艾思拉"] = {
413558,
},
["[DNT] Summon Grenade"] = {
413559,
421109,
},
["加入玩家队伍"] = {
413568,
430678,
},
["机器人AI跟随注意"] = {
413569,
447082,
454720,
460984,
463694,
474368,
1232482,
1241150,
1243920,
1243927,
1244327,
1249713,
1268838,
},
["Create Note [DNT]"] = {
413571,
},
["[DNT] Throw Potato At Rift"] = {
413574,
419786,
},
["[DNT] Throw Potato Select Target"] = {
413575,
},
["Quest Giver [DNT]"] = {
413576,
},
["[DNT] Threatening Roar"] = {
413578,
},
["悬挂的大蜘蛛"] = {
413581,
},
["多彩爆发"] = {
413767,
413768,
413776,
},
["茏葱矩阵"] = {
418423,
420563,
423316,
423318,
424842,
425292,
425295,
425296,
426759,
426760,
426761,
427127,
},
["正在瞄准"] = {
465567,
},
["失传学识"] = {
413594,
},
["对着誓言石沉思"] = {
413595,
},
["[DNT] Heat Wave"] = {
413599,
},
["Shadowflame RP bolt dummy aura [DNT]"] = {
413600,
},
["加大水流"] = {
413601,
413707,
},
["停止水流"] = {
413602,
},
["交还书页"] = {
413625,
},
["安波莎"] = {
413645,
413646,
},
["[DNT] Extra Action Blocker Aura"] = {
413647,
},
["[DNT] Hot Potato Time Rift Aura"] = {
413649,
},
["[DNT] Time Rift Ping"] = {
413650,
},
["[DNT] Time Rift Impact"] = {
413653,
},
["时光裂隙屏幕特效"] = {
413656,
},
["克罗米静滞"] = {
413657,
414262,
},
["Time Rift Spawn FX"] = {
413661,
417614,
417615,
},
["Time Rift Spawn FX (Large)"] = {
413662,
},
["Time Rift Spawn FX (Extra Large)"] = {
413663,
},
["Time Rift Spawn FX (Huge)"] = {
413665,
},
["Augmentation Evoker NPC Booster"] = {
413669,
},
["[DNT] Capacitor Charge"] = {
413675,
},
["[DNT] Control Panel Stacks Up"] = {
413678,
},
["[DNT] Capacitor Ping On"] = {
413680,
},
["[DNT] Capacitor Ping Off"] = {
413681,
},
["击打电容器"] = {
413682,
},
["Create Smelly Cheese  [DNT]"] = {
413691,
},
["[DNT] Control Panel Stacks Down"] = {
413696,
},
["被时光陷阱困住！"] = {
413699,
413705,
413706,
417136,
},
["时间循环"] = {
413701,
452924,
},
["抛投玩具"] = {
413703,
413704,
414056,
},
["Widget Icons - Fire [DNT]"] = {
413708,
},
["[DNT]  Summon Rotpaw"] = {
413709,
},
["赛肖纳尔的超因果碎片"] = {
413710,
414838,
},
["[DNT] Hadwin Reacts to  Rotpaw Death"] = {
413713,
},
["[DNT] Update Phase Shift"] = {
413714,
},
["[DNT] Shades of Scarlet Guardian"] = {
413718,
},
["[DNT] Shades  of Scarlet Guardian"] = {
413719,
},
["[DNT] Kill Credit: Speak to Fearful Crusader"] = {
413721,
},
["[DNT] Totem Despawn"] = {
413722,
},
["[DNT] Gear Distributed"] = {
413723,
},
["[DNT] Kill Credit: Crusader Fades Away"] = {
413725,
},
["[DNT] Kill Credit: Speak to Dathrohan"] = {
413726,
},
["[DNT] Kill Credit: Dathrohan Fades Away"] = {
413727,
},
["[DNT] Travard goes to HQ"] = {
413728,
},
["[DNT] Kill Credit: Speak to Suzannah"] = {
413729,
},
["[DNT] Kill Credit: Suzannah Fades Away"] = {
413730,
},
["见证征召"] = {
413731,
},
["[DNT]Lava Wave"] = {
413732,
},
["放下扳手"] = {
413734,
},
["[DNT] Controller Aura"] = {
413762,
},
["坦克威胁值调整"] = {
413765,
},
["通用防御被动 - 板甲"] = {
413766,
463152,
1223210,
1226381,
},
["遇见克罗米"] = {
413770,
},
["开启传送门：秩序神殿"] = {
413773,
},
["开启传送门：迦拉克隆之墓"] = {
413774,
},
["开启传送门：黑暗帝国"] = {
413775,
},
["[DNT] Kill Credit: Talthis and Valunei Through Portal"] = {
413789,
},
["[DNT] Charged Aura"] = {
413790,
},
["[DNT] Pylon Explosion Ping"] = {
413791,
},
["[DNT] Kill Credit: Thomas Turn-In Ready"] = {
413794,
},
["[DNT] RTC - MRC"] = {
413795,
},
["[DNT] Kill Credit: Hadwin and Nolaki Through Portal"] = {
413796,
},
["[DNT] Kill Credit: Travard Through Portal"] = {
413799,
},
["[DNT] Terrified Shade Conversation 01"] = {
413801,
},
["[DNT] Terrified Shade Conversation 02"] = {
413802,
},
["狂鲨形态"] = {
413805,
},
["恐怖噬咬"] = {
413806,
413807,
},
["[DNT] Whisper to Player"] = {
413812,
},
["[DNT] Terrified Shade Conversation 03"] = {
413820,
},
["[DNT] Mad Shade Conversation 01"] = {
413821,
},
["[DNT] Berserk Energy"] = {
413822,
},
["[DNT] Antlered Skull"] = {
413823,
},
["(DNT) Channel: Void Ray"] = {
413826,
},
["收集谷物"] = {
413828,
},
["蛇形冲撞"] = {
417532,
},
["烈焰转化"] = {
417840,
},
["Carrying Papers [DNT]"] = {
413842,
},
["Cancel Conversations [DNT]"] = {
413844,
1249955,
1282925,
1282927,
1282929,
1282938,
},
["Fire Conversation 01 [DNT]"] = {
413845,
},
["[DNT] Zul - Area Trigger"] = {
413846,
},
["Time Signature - Start Coffee Conversation [DNT]"] = {
413847,
},
["污油飞溅"] = {
413853,
467844,
1215673,
1216332,
1216333,
1218516,
},
["位置遭到威胁"] = {
413855,
415441,
415471,
415487,
415538,
},
["Time Signature - Start Five-Eon Energy Conversation [DNT]"] = {
413856,
},
["Time Signature - Start Eonized Latte Conversation [DNT]"] = {
413857,
},
["[DNT] Start Escape"] = {
413858,
},
["米克罗状态"] = {
413859,
},
["刮擦油团"] = {
413862,
},
["Time Displaced Titanic Device 001 [DNT]"] = {
413863,
},
["Time Displaced Titanic Device 002 [DNT]"] = {
413864,
},
["Time Displaced Titanic Device 003 [DNT]"] = {
413865,
},
["[DNT] Oil Puddle - Control Aura"] = {
413866,
},
["[DNT] Summon Oil Creature"] = {
413867,
},
["[DNT] Oman Teleport Wrapper"] = {
413868,
},
["(DNT) Eyes of N'zoth"] = {
413870,
},
["AI恢复/爆击"] = {
413873,
420130,
420181,
430779,
458019,
472912,
1232713,
},
["剧毒之雨"] = {
413875,
413885,
413887,
413947,
438343,
438353,
454350,
1300710,
1300711,
1300712,
1300713,
1307316,
1307317,
1307318,
},
["队长"] = {
413899,
},
["激活的收割机器人"] = {
413907,
},
["英勇头槌"] = {
413909,
},
["聚会小鬼"] = {
413912,
},
["Teleport to Current Target [DNT]"] = {
413915,
},
["[DND] Camera Flash"] = {
413916,
},
["Conversation Aura: Talk/Point/Question/Yes/No/ [DNT]"] = {
413917,
},
["获得英勇"] = {
413918,
},
["Killed Fel Illidan [DNT]"] = {
413921,
414246,
},
["Party Hat[DNT]"] = {
413926,
},
["[DND] On Quest Complete"] = {
413929,
},
["时光传送至黑暗帝国"] = {
413931,
},
["[DNT] Kick Bot"] = {
413933,
},
["崩岩弹幕"] = {
413943,
},
["Minor Find - Excavation Area Trigger [DNT]"] = {
413945,
},
["[DNT] Jaina Wand"] = {
413946,
},
["[DNT] Clue Spot - Spawn Spell"] = {
413948,
415550,
415890,
416295,
416359,
416632,
418368,
418701,
421549,
},
["机能激活"] = {
413951,
},
["无聊至死"] = {
413958,
},
["轻轻一戳"] = {
413960,
},
["Burning Shader [DNT]"] = {
413963,
},
["Cancel Bunny Visual [DNT]"] = {
413974,
},
["[DNT] Kill Credit: First Black Empire Conversation"] = {
413985,
},
["Eye of Kilrogg Aura Cancel [DNT]"] = {
413988,
},
["互惠交易"] = {
413989,
},
["鞭笞者拔除完成"] = {
413990,
},
["[DNT] Dummy Aura - Combat Phase"] = {
413998,
},
["Time Rift Opens [DNT]"] = {
414002,
},
["[DNT] Kill Credit: Valunei & Iriska Black Empire Conversation"] = {
414006,
},
["[DNT] Magnifying Glass Visual"] = {
414008,
},
["获得丰富的线索"] = {
414021,
414023,
414027,
414034,
415600,
415601,
415602,
415607,
415912,
415913,
415915,
415916,
416312,
416313,
416314,
416315,
416475,
416477,
416478,
416480,
416668,
416669,
416671,
416672,
418393,
418394,
418395,
418396,
418706,
418707,
418708,
418709,
421553,
421555,
421589,
421590,
},
["哀丧咖啡"] = {
414024,
},
["Altar of Storms Teleport Return [DNT]"] = {
414025,
},
["大地觉醒"] = {
414035,
},
["投掷拉希奥"] = {
414043,
414054,
},
["提着雏龙拉希奥"] = {
414045,
},
["(DNT) Darkmoon Faire - Madam Shadow's Stagecoach (MA)"] = {
414048,
},
["探查线索"] = {
414051,
414733,
414735,
415788,
415981,
416305,
416348,
416622,
418362,
418712,
418713,
418714,
430539,
430541,
430903,
430904,
430925,
430926,
430937,
430938,
430945,
430946,
1284819,
},
["[DNT] Kill Credit: Iriska Illusion Dispelled"] = {
414063,
},
["辉光黎明"] = {
414065,
461246,
},
["时光离散"] = {
414069,
419450,
},
["[DNT] Valunei vs Iriska"] = {
414072,
},
["Desecrate Cloth Item (DNT)"] = {
414089,
},
["Desecrate Leather Item (DNT)"] = {
414092,
},
["Desecrate Mail Item (DNT)"] = {
414093,
},
["Desecrate Plate Item (DNT)"] = {
414094,
},
["真菌堆"] = {
414101,
},
["真菌团"] = {
414102,
},
["[DNT] Dowsing - Concord Observatory"] = {
414104,
},
["Checkpoint 1 [DNT]"] = {
414115,
},
["Checkpoint 2 [DNT]"] = {
414116,
},
["Checkpoint 3 [DNT]"] = {
414117,
},
["Checkpoint 4 [DNT]"] = {
414118,
},
["满溢之光"] = {
414127,
461244,
},
["获得线索小食"] = {
414128,
414129,
414130,
414331,
415775,
415776,
415777,
415972,
415974,
415976,
416301,
416302,
416303,
416343,
416345,
416346,
416623,
416624,
416625,
418363,
418364,
418365,
418690,
418691,
418692,
421561,
421563,
421564,
},
["阿达曼茜雅释放"] = {
414134,
414137,
},
["掘地飞弹"] = {
414135,
},
["点亮"] = {
414138,
416271,
416273,
427062,
427552,
1218313,
1226758,
1226761,
1248807,
1248820,
1248822,
1248900,
1248948,
1248990,
1248995,
1248998,
1249004,
1249007,
},
["闪烁光辉"] = {
414139,
},
["[DNT] TRAIN IF NEEDED"] = {
414142,
},
["扼息暗影"] = {
422811,
431293,
431294,
},
["迅雷掠夺"] = {
414145,
417048,
417335,
},
["10.1.5 Warlock Expansion - A Dark Summons Push - Alliance (NJS)"] = {
414146,
},
["[DNT] Flamethrower Turret Control Aura"] = {
414147,
},
["巴拉赛迪乌斯定身"] = {
414148,
},
["[DNT] Lava Beam Main Aura Caster - Direction+"] = {
414149,
},
["[DNT] Flame Jet Periodic Aura"] = {
414150,
},
["[DNT] Rotate+"] = {
414151,
},
["[DNT] Flame Jet Area Trigger"] = {
414153,
},
["Time Rift Death FX"] = {
414156,
},
["投掷雏龙拉希奥"] = {
414157,
},
["[DNT] Flame Jet Area Trigger - Rotated 90"] = {
414159,
},
["[DNT] Flame Jet Periodic Aura - Rotated 90"] = {
414160,
},
["[DNT] Flamethrower Explosion"] = {
414163,
},
["[DNT] Rotate-"] = {
414165,
},
["[DNT] Lava Beam Main Aura Caster - Direction-"] = {
414166,
},
["化身巨龙之怒"] = {
414167,
414171,
414172,
414174,
},
["Time Rift Despawn FX"] = {
414168,
},
["晨辉"] = {
414176,
},
["灾劫湮灭"] = {
414285,
},
["爆焰"] = {
414186,
414187,
420732,
421825,
421826,
421827,
421828,
421829,
433207,
},
["梦涌激荡"] = {
414194,
418560,
421783,
422114,
},
["放下充能电池"] = {
414201,
},
["Spawn Titan Disc [DNT]"] = {
414202,
414209,
},
["璀璨旭日"] = {
414204,
461250,
1277651,
},
["收集者护卫"] = {
414210,
},
["[DNT] Destroy Creature"] = {
414215,
},
["[DNT] Explode - Missile"] = {
414218,
},
["影根抓握手套"] = {
414219,
},
["Destroy Whistle [DNT]"] = {
414220,
},
["Spawn Mechanized Item [DNT]"] = {
414221,
414222,
},
["[DNT] Explode - Transform"] = {
414224,
},
["[DNT] Summon Bolts"] = {
414225,
},
["[DNT]Cancel Black Whelp Intro Conversation"] = {
414227,
},
["Ebyssian Dummy Nuke"] = {
414229,
},
["传送到伊瑟拉之眼"] = {
414231,
414233,
414236,
},
["灰烬梦境"] = {
414235,
414239,
414244,
414248,
},
["[DNT] Q03 - Small Clue Line Ping"] = {
414237,
},
["[DNT] Q03 - Clue Line Ping"] = {
414240,
},
["Blizzard [DNT]"] = {
414247,
},
["Grappling Hook [DNT]"] = {
414251,
},
["Spawn Murloc alexstrasza [DNT]"] = {
414252,
},
["强拍数据——刷新时疫生物"] = {
414258,
},
["时光传送至塔纳利斯"] = {
414260,
},
["从塔纳利斯进行时光传送"] = {
414261,
},
["移除克罗米静滞"] = {
414263,
},
["灰烬梦旅"] = {
414264,
},
["[DNT] Periodic Fire the Missiles"] = {
414265,
},
["10.1.5 Warlock Expansion - A Dark Summons Push - Horde (NJS)"] = {
414270,
},
["[PH] Calibrate Thinking Hat"] = {
414272,
415588,
},
["[DNT] Tint Aura - Blue"] = {
414274,
},
["[DNT] Thomas Ghostly Cosmetic"] = {
414275,
},
["促动之焰"] = {
414279,
414282,
414284,
},
["10.0.7 Intro / 10.1.0 Intro Quest Launch"] = {
414287,
},
["[DNT] Grasp Family Clones"] = {
414295,
},
["Rock Transformation [DNT]"] = {
414296,
},
["召唤雷米收割者 - 放弃载具"] = {
414313,
},
["紧急炸弹超控杆"] = {
414314,
},
["虫炙器"] = {
414317,
},
["头顶神像"] = {
414320,
},
["神像方向"] = {
414322,
},
["[DNT] Create Quest Item"] = {
414325,
},
["雷米飞跃"] = {
414335,
414344,
},
["沐焰之刃"] = {
414336,
414339,
},
["欧恩哈拉的神像"] = {
459700,
},
["放下紧急炸弹超控杆"] = {
414341,
},
["互动（使用喷气背包登上天火号甲板）"] = {
414345,
},
["互动（使用喷气背包登上部落舰艇甲板）"] = {
414348,
},
["[DNT] Quest Credit"] = {
414352,
},
["雷米飞跃落地"] = {
414354,
},
["[DNT] Doomsday Device - Control Aura"] = {
414355,
},
["刀剑架势"] = {
414357,
},
["[DNT] Doomsday Device Expoision Aura"] = {
414358,
},
["举起元素"] = {
414359,
},
["ShowOff(Shadow)>Applaud [DNT]"] = {
414360,
},
["Conversation Aura: Talk/Question/Exclaim/ShowOff(Shadow) [DNT]"] = {
414361,
},
["[DNT] Lightning Orb Attack"] = {
414362,
},
["[DNT] Lightning Orb Aura"] = {
414364,
},
["[DNT] Summon Raygun"] = {
414366,
},
["折磨收束"] = {
414371,
},
["[DNT] Despawn Family Clones"] = {
414373,
414471,
},
["明光启迪"] = {
414378,
},
["Oman Letter Quest Push [DNT]"] = {
414384,
},
["被腐化的狮鹫"] = {
414386,
},
["远程控制"] = {
414394,
459652,
},
["[DNT] Timeport to Val'sharah"] = {
414395,
},
["遭到奴役"] = {
414396,
},
["Cosmetic Aura: Book Creature [DNT] - Fade Out"] = {
414402,
414404,
},
["[DNT] Dowsing - Dragonskull Cave"] = {
414405,
},
["[DNT] Slow Up Jump Test"] = {
414413,
414418,
414432,
414441,
424672,
424676,
424681,
425185,
},
["Interact with Jetpack [DNT]"] = {
414414,
},
["套住南瓜"] = {
414415,
414417,
},
["泡泡筒"] = {
414419,
414636,
424612,
424636,
},
["[DNT] Slow Up Jump Test - fall to ground"] = {
414421,
424677,
425186,
},
["Off the Page Despawn Visual"] = {
414423,
414517,
},
["[DNT] Spellvis for Pitted Blade"] = {
414429,
},
["正在回收……"] = {
414438,
414510,
414519,
427545,
428174,
428228,
428235,
428237,
},
["闪耀正义"] = {
414443,
414450,
},
["[DNT] Summon Hostile Elemental"] = {
414453,
415415,
417203,
419317,
427703,
},
["参差鳃刺"] = {
414466,
},
["重击分发台"] = {
414473,
},
["碎裂之焰违禁品"] = {
414474,
},
["火伤表演模式"] = {
414475,
},
["[DNT] Firehurts Display Mode - Summon"] = {
414484,
},
["Killed HvA Varian [DNT]"] = {
414487,
},
["[DNT] Soulstone Cosmetic"] = {
414490,
414495,
},
["扰宁鬼祟"] = {
414505,
},
["[DNT] Kill Shade on Removal"] = {
414518,
},
["菲莱拉兹之印"] = {
417457,
422805,
},
["崩岩轰击"] = {
414604,
414605,
414656,
416717,
416720,
},
["[DNT] Tracking Quest: Forsaken Heritage"] = {
414546,
},
["[DNT] Tracking Quest: Night Elf Heritage"] = {
414550,
},
["灵启神示"] = {
414553,
414556,
},
["炽烈召唤"] = {
414558,
414561,
},
["阿达曼茜雅——余波"] = {
414563,
416033,
},
["阿达曼茜雅清除"] = {
414568,
},
["Artifact Transformation [DNT]"] = {
414571,
415390,
417155,
417977,
419255,
427414,
427497,
428183,
428441,
},
["繁花之路"] = {
414584,
414587,
414588,
424618,
},
["Riverbed - Clear All + Despawn [DNT]"] = {
414594,
},
["焚翼烈焰"] = {
414603,
414608,
},
["冷却速度"] = {
414611,
},
["战斗旗标"] = {
414612,
},
["大量溅射"] = {
414626,
},
["学习伊吉"] = {
414631,
},
["满覆尘泥"] = {
414633,
415022,
},
["适量覆泥"] = {
414637,
415101,
},
["Catcher 1 [DNT]"] = {
414638,
414639,
447436,
1255576,
1255578,
},
["Generic Ride Aura Seat 1 - 1000 yard range"] = {
414640,
},
["略微覆泥"] = {
414641,
415103,
},
["Generic Ride Aura Seat 2 - 1000 yard range"] = {
414643,
},
["Generic Ride Aura Seat 3 - 1000 yard range"] = {
414645,
},
["Generic Ride Aura Seat 4 - 1000 yard range"] = {
414646,
},
["Empowering [DNT]"] = {
414648,
414649,
},
["深寒凝冰"] = {
414659,
},
["咸鱼重碾"] = {
414665,
},
["发现补给品"] = {
414667,
414682,
},
["[DNT] Tint Aura - Frozen - Blue"] = {
414672,
},
["召唤巨型南瓜"] = {
414674,
414676,
429477,
429478,
},
["Score Area Trigger"] = {
414675,
},
["[DNT] Area Trigger Enter Spell - Summon Clone"] = {
414681,
},
["捆住巨型南瓜"] = {
414685,
},
["[DNT] Player Clone"] = {
414688,
1261929,
1261930,
},
["[DNT] Player Clone - Reverse Cast"] = {
414690,
},
["[DNT] Frozen Time Rift Spawn - No Missile"] = {
414699,
},
["齿轮螺栓计量表"] = {
414701,
},
["恩典集身"] = {
414708,
},
["Killed Black Empire Boss [DNT]"] = {
414709,
},
["[DNT] Clone Summoned"] = {
414710,
},
["[DNT] Ping Lysander and Arko'narin in Stormwind"] = {
414712,
},
["梦涌微风"] = {
414731,
},
["蘑菇跳板"] = {
414744,
414745,
414746,
414781,
414797,
414997,
416776,
1269267,
1282870,
1282872,
},
["[DNT] 20% Ping"] = {
414749,
},
["[DNT] 40% Ping"] = {
414750,
},
["[DNT] 60% Ping"] = {
414752,
},
["[DNT] 80% Ping"] = {
414753,
},
["熔渣猛击"] = {
414758,
},
["[DNT] Player Clone - Dracthyr"] = {
414759,
},
["大量覆泥"] = {
414767,
415088,
},
["贯心折磨"] = {
414834,
},
["[DNT] Research Familiar - Transfer Info"] = {
414788,
414790,
},
["夜间"] = {
414789,
417680,
},
["熔火惩戒"] = {
414793,
414794,
},
["Channel [DNT]"] = {
414798,
472042,
},
["Elemental Energize Ping - Minor Finds [DNT]"] = {
414804,
},
["Elemental De-Energize Ping - Minor Finds [DNT]"] = {
414805,
},
["[DNT] Channel to Minor Find"] = {
414807,
},
["[DNT] Summon Collider"] = {
414821,
414822,
416764,
},
["Transform: Visage -> Dragon (Vyranoth) [DNT]"] = {
414833,
414835,
419533,
419534,
},
["[DNT] Quest Launch"] = {
414840,
},
["Transform: Visage -> Dragon (Fyrakk) [DNT]"] = {
414845,
414846,
},
["[DNT] Suffusion Camp Complete"] = {
414847,
},
["火炬光环"] = {
414848,
424115,
},
["结算货币"] = {
414849,
416275,
},
["隐藏名称"] = {
414853,
},
["萨弗拉斯的超因果碎片"] = {
414857,
414858,
},
["效果"] = {
414859,
},
["召唤波芬斯"] = {
414861,
},
["蘑菇跳跃"] = {
414862,
422351,
},
["Boffins Following Player [DNT]"] = {
414863,
},
["Torch Aura (beam)"] = {
414868,
},
["隐匿鞭笞者"] = {
414871,
},
["Torch Aura (Energized)"] = {
414876,
},
["Evoker Augmentation 10.1 Class Set 2pc"] = {
414877,
},
["Evoker Augmentation 10.1 Class Set 4pc"] = {
414878,
},
["Darkmoon Faire Teleport - Phineas [DNT]"] = {
414879,
},
["抉择"] = {
414880,
},
["菲莱克的灼热瞪视"] = {
414885,
},
["[DNT] Ruska Ping - Artifact Found"] = {
414886,
},
["[DNT] Ruska Ping - Monster Found"] = {
414889,
},
["[DNT] Ruska Ping - Rock Found"] = {
414890,
},
["BIG Bunny Visual [DNT]"] = {
414894,
},
["[DNT] Ruska Ping - Unique Find Unearthed"] = {
414897,
},
["[DNT] Q07b - Despawn Clone"] = {
414927,
},
["Q03 - Abandon"] = {
414930,
},
["对话——埃隆努斯任务01"] = {
414931,
},
["尘泥爆发"] = {
414933,
},
["沃库因斯塔萨公主"] = {
416679,
},
["血战强击"] = {
414951,
},
["Killed Mite Event [DNT]"] = {
414941,
},
["幻影魔饰：梦"] = {
414947,
},
["[PH] Torch Area Trigger (locked object)"] = {
414948,
},
["Torch Aura (beam) Locked Object"] = {
414954,
},
["[DNT] Niffen Wagon - Full, Meat"] = {
414956,
},
["[DNT] Hologram Aura"] = {
414958,
1225831,
1259857,
},
["[DNT] Travard Returns"] = {
414960,
},
["[DNT] Summon Hologram"] = {
414961,
},
["[DNT] Hologram Rotation"] = {
414963,
},
["[DNT] Ping Hologram Projector"] = {
414964,
},
["蘑菇照护"] = {
414965,
414987,
415298,
415366,
},
["时空错位的涟漪"] = {
414970,
},
["[DNT] Test Glide Events Relative to Max Velocity Mod"] = {
414971,
},
["灼烧之根"] = {
417660,
417662,
417663,
418654,
422320,
422322,
422614,
},
["时空错位的隐形涟漪"] = {
414978,
},
["Killed Titan Boss [DNT]"] = {
414984,
},
["浸染宝珠"] = {
414998,
414999,
415000,
415017,
415145,
417269,
},
["藤蔓行军"] = {
415009,
415011,
415047,
},
["持剑架势"] = {
415020,
},
["[DNT]Aurantia Summon Zone Aura Version"] = {
415026,
},
["[DNT]Aurantia Maintain Guardian Zone Aura Version"] = {
415027,
},
["[DNT]Ping Aurantia for Guardian"] = {
415030,
},
["Major Find Excavation Area Trigger [DNT]"] = {
415031,
416223,
417370,
},
["寒霜之息"] = {
415035,
},
["性命堪忧"] = {
415036,
415038,
},
["Eternus Explained [DNT]"] = {
415039,
},
["Elemental Energize Ping [DNT}"] = {
415053,
},
["Kill Credit Timer [DNT]"] = {
415056,
415418,
417196,
417236,
417247,
420970,
427574,
430663,
472257,
},
["[DNT]Incense Brew Accept Aura"] = {
415060,
},
["[DNT]Cancel Incense Brew Aura"] = {
415061,
},
["[DNT]Cancel Incense Herbs Aura"] = {
415064,
},
["[DNT]Cancel Incense Crystals Aura"] = {
415065,
},
["[DNT]Cancel All Incense Auras"] = {
415067,
},
["[DNT]Incense Slime Mix In Kill Credit"] = {
415074,
},
["挖掘开始！"] = {
415075,
},
["持斧架势"] = {
415090,
},
["持刀架势"] = {
415094,
},
["时间恢复"] = {
415095,
417816,
418758,
},
["略有覆泥"] = {
415102,
},
["Riverbed - Despawn De-Energize Objects [DNT]"] = {
415107,
},
["[DNT] Back En-masse"] = {
415110,
},
["[DNT] Valunei Hammer of Wrath Event"] = {
415111,
},
["恶毒喷发"] = {
1322906,
1322910,
},
["汇聚冰霜"] = {
415136,
},
["[DNT] Torch Unlock"] = {
415137,
},
["安抚龙麒宝宝"] = {
415141,
},
["Time Signature - Q4/Q5 Complete Ping [DNT]"] = {
415146,
},
["枭兽骚乱"] = {
415147,
415151,
},
["[DNT] Moonkin Summon 1"] = {
415148,
},
["捕捉掠蜓"] = {
415149,
},
["捕捉龙蛙宝宝"] = {
415152,
},
["通往埃索拉玛斯的传送门"] = {
415164,
},
["稳定结界"] = {
415166,
},
["“借”书"] = {
415167,
},
["Step 04 Weeds [DNT]"] = {
415171,
},
["醒醒！"] = {
415174,
415177,
},
["Create Melly's Metronographer++ item [DNT]"] = {
415178,
},
["驱役亡灵"] = {
415180,
},
["Spawn Mantid Item [DNT]"] = {
415181,
415183,
},
["枭兽飞跃"] = {
415185,
415186,
},
["原始海啸"] = {
415187,
},
["月陨"] = {
415188,
},
["召唤波次"] = {
415191,
},
["月之疲倦"] = {
415192,
},
["Killed Scourge Boss [DNT]"] = {
415194,
},
["Eye of Kilrogg Aura Cance - Selfl [DNT]"] = {
415198,
},
["杂草拉扯完成"] = {
415202,
},
["[DNT] Send Event: To Wisp"] = {
415203,
},
["[DNT] Tracking Quest"] = {
415206,
438930,
466959,
1232626,
},
["不绝织缕"] = {
415207,
418220,
418491,
420889,
},
["[DNT] Tracking Quest: Reset Quests"] = {
415210,
},
["[DNT] Ping Spell: Q03 Conversation"] = {
415211,
},
["梦涌心花"] = {
415216,
415224,
415225,
415239,
},
["增辉唤魔师10.0职业套装4件套"] = {
415221,
},
["增辉唤魔师10.0职业套装2件套"] = {
415222,
},
["浪费炮弹"] = {
415234,
415235,
},
["波次计数"] = {
415238,
},
["传送门信号"] = {
415248,
},
["Bomb Lobber Visual"] = {
415255,
},
["永燃护盾"] = {
415256,
},
["Shrapnel Spreader Visual"] = {
415258,
},
["[DNT] Test Inebriation (Movement Only)"] = {
415261,
},
["险恶狞笑"] = {
418135,
},
["汇聚烈焰"] = {
415263,
415265,
415278,
},
["Flamethrower Visual"] = {
415271,
},
["Sniper Rifle Visual"] = {
415273,
},
["梦涌休眠"] = {
415275,
415277,
},
["Chaingun Visual"] = {
415276,
},
["[DNT] Despawn Phase"] = {
415283,
},
["雷霆之鳍，逐潮者的湿润之刃的超因果碎片"] = {
415410,
},
["Vine Visual [DNT]"] = {
415285,
},
["[DNT] Send Event: Conversation at Jaedenar"] = {
415286,
},
["Bomb Visual"] = {
415291,
},
["Eruption [DNT]"] = {
415293,
},
["散播焰种"] = {
415294,
415296,
415302,
},
["烈火炎头"] = {
415295,
415313,
415316,
415318,
415330,
416342,
},
["纠缠孢芽"] = {
415307,
},
["燃烧萌发"] = {
415310,
},
["[DNT] Dowsing - Igira's Watch"] = {
415317,
},
["Summon Murloc You [DNT]"] = {
415321,
415323,
},
["召唤身为鱼人的你"] = {
415322,
415324,
},
["Kill Credit: Larodar [DNT]"] = {
415328,
},
["时间间隙"] = {
415347,
415348,
415350,
415351,
415353,
},
["枯竭梦境"] = {
415349,
},
["回收复用"] = {
415364,
},
["Summon (DNT)"] = {
415376,
418277,
461206,
1307514,
},
["Death Ping [DNT]"] = {
415379,
},
["Start Conversation: Talking Heads 4 [DNT]"] = {
415381,
},
["Start Conversation: Talking Heads 5 [DNT]"] = {
415382,
},
["Start Conversation: Talking Heads 8 [DNT]"] = {
415384,
},
["Start Conversation: Talking Heads 7 [DNT]"] = {
415385,
},
["Start Conversation: Talking Heads 6 [DNT]"] = {
415386,
},
["Start Conversation: Talking Heads 9 [DNT]"] = {
415387,
},
["Start Conversation: Talking Heads End [DNT]"] = {
415389,
},
["加大震动"] = {
415393,
415394,
},
["停止震动"] = {
415396,
415397,
},
["Tower - Clear All + Despawn [DNT]"] = {
415400,
},
["Minor Find Excavation Area Triggers [DNT]"] = {
415402,
417198,
422665,
},
["仁爱之心"] = {
415416,
},
["History Viewed [DNT]"] = {
415417,
417249,
},
["烈焰梦境之路"] = {
415419,
},
["召唤小虫（SHY）"] = {
415432,
},
["对传送门引导奥术"] = {
415440,
},
["[DNT] Kill Credit: Bear Cleansed"] = {
415443,
},
["[DNT] Escort: Talked with Maiev"] = {
415447,
},
["携带重磅炮弹"] = {
415461,
},
["回溯！"] = {
415468,
},
["Bunny Visual + Area Trigger [DNT]"] = {
415476,
417152,
417972,
422633,
},
["Step 06 Mulch [DNT]"] = {
415477,
},
["精华吞噬者"] = {
415479,
415673,
415676,
},
["Despawn De-Energize Objects [DNT]"] = {
415485,
},
["时光裂隙传送门淡出"] = {
415490,
},
["真菌冲锋"] = {
415491,
415492,
415493,
415494,
415496,
},
["破坏炸弹"] = {
415500,
415501,
},
["奖牌"] = {
415504,
415655,
419953,
466687,
},
["[DNT] Kill Credit: Nolaki Freed"] = {
415505,
},
["真菌飞跃"] = {
415508,
415509,
415510,
},
["[DNT] Tree Defender Aura"] = {
415514,
415542,
},
["梦涌指引"] = {
415520,
415615,
415627,
415840,
415841,
420429,
420432,
420433,
420434,
420435,
420436,
420437,
420438,
420439,
420440,
},
["波次限制"] = {
415526,
},
["[DNT] Tree Defender"] = {
415527,
},
["[DNT] EAB Spot Rewind"] = {
415528,
},
["[DNT] Tree Defender 2"] = {
415534,
},
["暗影柳魔人"] = {
415536,
415547,
},
["竞速时间：红玉新生圣地赛道"] = {
415541,
},
["超然盛放骑乘坐骑"] = {
415546,
},
["Portal Visual [DNT]"] = {
415548,
},
["灰烬炸弹"] = {
415555,
415556,
415557,
415559,
},
["狼之心"] = {
415558,
},
["[DNT] Wickerman of Shadows Cosmetic"] = {
415563,
},
["Arrow Visual [DNT]"] = {
415565,
415572,
},
["白银"] = {
415566,
},
["[DNT] Summon Guardian: Lysander Starshade"] = {
415573,
415583,
418649,
418650,
},
["[DNT] Summon Guardian: Arko'narin Starshade"] = {
415574,
415580,
},
["错觉柳魔人"] = {
415575,
415577,
},
["[DNT] Wickerman of Delusions Cosmetic"] = {
415578,
},
["[DNT] Skull of Guldan Aura"] = {
415579,
},
["与石头沟通"] = {
415582,
},
["Binding Visual [DNT]"] = {
415584,
415586,
},
["守望者的警戒"] = {
415592,
},
["[DNT] Small Clue Line Ping"] = {
415595,
415910,
416309,
416460,
416661,
418376,
},
["封装命运"] = {
415603,
},
["[DNT] Medium Clue Line Ping"] = {
415608,
415917,
416310,
416470,
416662,
418375,
},
["荆棘柳魔人"] = {
415611,
415612,
},
["强效封装命运"] = {
415621,
415622,
417275,
417276,
},
["行刺"] = {
415616,
415617,
415637,
},
["[DNT] Wickerman of Thorns Cosmetic"] = {
415618,
},
["Activate Murloc Heroes [DNT]"] = {
415619,
},
["[DNT] Spellvis for Djaradin Spear"] = {
415620,
},
["余烬柳魔人"] = {
415629,
415630,
},
["[DNT] Wicker man of Embers Cosmetic"] = {
415631,
},
["[DNT] Felemental Boss Aura"] = {
415634,
},
["竞速时间：狂野禁猎区障碍赛"] = {
415638,
},
["竞速时间：烬琉航线"] = {
415639,
},
["竞速时间：绝顶树冠激流冲刺"] = {
415640,
},
["竞速时间：乌克图鲁特急流"] = {
415641,
},
["竞速时间：翼眠环线"] = {
415642,
},
["竞速时间：闪霜飞越"] = {
415643,
},
["竞速时间：狂野禁猎区巡回赛"] = {
415644,
},
["正如预见"] = {
416874,
},
["竞速时间：阳斑灌木林巡回赛"] = {
415650,
},
["竞速时间：泽地漫游"] = {
415652,
},
["竞速时间：河谷冲刺"] = {
415653,
},
["竞速时间：翡翠花园攀升赛"] = {
415654,
},
["竞速时间：马鲁凯飞驰"] = {
415656,
},
["竞速时间：镜天湖飞驰"] = {
415657,
},
["竞速时间：湍流环线"] = {
415658,
},
["竞速时间：碧蓝林海冲刺"] = {
415659,
},
["竞速时间：碧蓝林海障碍赛"] = {
415660,
},
["竞速时间：瓦克索斯攀升赛"] = {
415661,
},
["竞速时间：伊斯卡拉锦标赛"] = {
415662,
},
["竞速时间：霜土飞越"] = {
415663,
},
["竞速时间：档案限界"] = {
415664,
},
["竞速时间：起伏森林航线"] = {
415665,
},
["竞速时间：提尔要塞试炼"] = {
415666,
},
["竞速时间：山崖环道"] = {
415668,
},
["竞速时间：学院爬升赛"] = {
415669,
},
["竞速时间：花园休闲赛"] = {
415670,
},
["竞速时间：交错洞窟"] = {
415671,
},
["鲜血部落枪械架"] = {
415686,
415687,
415688,
},
["卓越荣耀联盟枪械架"] = {
415689,
415690,
415691,
},
["拖动巨型炸弹"] = {
415694,
415695,
},
["炸弹移动"] = {
415696,
},
["鲜血地雷"] = {
415698,
415700,
415701,
},
["无懈圣光护盾"] = {
415721,
415722,
},
["[DNT] Listener"] = {
415772,
},
["[DNT] Large Clue Line Ping"] = {
415779,
415977,
416311,
416471,
416663,
418374,
},
["战俘囚链"] = {
415784,
415785,
},
["竞速时间：雷裂冲击坑巡回赛"] = {
415789,
},
["竞速时间：莫库特攀升赛"] = {
415790,
},
["竞速时间：龙巢裂谷巡航赛"] = {
415791,
},
["竞速时间：南部离岛环线"] = {
415792,
},
["竞速时间：喷口起落赛"] = {
415793,
},
["竞速时间：禁忌离岛突击赛"] = {
415794,
},
["竞速时间：水晶环道"] = {
415795,
},
["竞速时间：喷口巡航赛"] = {
415796,
},
["竞速时间：燃石越野赛"] = {
415797,
},
["竞速时间：闪光障碍赛"] = {
415798,
},
["竞速时间：峈姆飞渡"] = {
415799,
},
["竞速时间：硫磺冲刺"] = {
415800,
},
["[DNT] Arcane Familiar - Split Up"] = {
415802,
415807,
415809,
415855,
415856,
415857,
416472,
416473,
416474,
416664,
416665,
416667,
418382,
418391,
418392,
418686,
418687,
418688,
},
["凋零梦境药水"] = {
415810,
},
["守卫队长生成法术"] = {
415825,
444462,
},
["三角测量"] = {
415826,
455620,
},
["踏梦步"] = {
415827,
},
["[DNT] Horseman Aura A"] = {
415830,
},
["[DNT] Horseman Aura B"] = {
415831,
},
["[DNT] Horseman Aura C"] = {
415832,
},
["[DNT] Horseman Aura D"] = {
415833,
},
["[DNT] Horseman Aura E"] = {
415834,
},
["[DNT] Horseman Unique Auras"] = {
415844,
},
["神圣天启"] = {
415847,
},
["收好了，朋友！"] = {
415849,
416105,
},
["余火诅咒"] = {
415858,
415861,
415862,
415923,
415925,
415941,
415944,
415955,
415956,
415958,
415960,
415984,
415985,
415987,
415990,
416019,
416021,
416022,
416024,
416164,
416165,
416167,
416168,
416172,
416173,
416175,
416177,
416178,
416179,
416180,
416181,
},
["[DNT] Earth Site Marker Aura"] = {
415859,
},
["[DNT] Water Site Marker Aura"] = {
415860,
},
["未同步"] = {
415863,
418619,
},
["竞速时间：费伍德飞越"] = {
415866,
},
["竞速时间：冬雪观景赛"] = {
415867,
},
["竞速时间：诺达希尔螺旋"] = {
415868,
},
["竞速时间：海加尔疾行"] = {
415869,
},
["竞速时间：火箭车驰骋"] = {
415870,
},
["竞速时间：灰谷限界"] = {
415871,
},
["竞速时间：杜隆塔尔巡回赛"] = {
415872,
},
["竞速时间：织网者迂回赛"] = {
415873,
},
["竞速时间：凄凉漂移"] = {
415874,
},
["竞速时间：大裂谷俯冲赛"] = {
415875,
},
["竞速时间：剃刀沼泽环线"] = {
415876,
},
["竞速时间：千针石林折返赛"] = {
415877,
},
["竞速时间：菲拉斯废墟越野赛"] = {
415878,
},
["竞速时间：安其拉环道"] = {
415879,
},
["竞速时间：奥丹姆巡回赛"] = {
415880,
},
["竞速时间：安戈洛环形山巡回赛"] = {
415881,
},
["[DNT] Banshee Queen Aura"] = {
415882,
},
["Remove 1 Out of Sync Stack [DNT]"] = {
415888,
},
["[DNT] Dragon Isles - Sound Enabler- WAR Machine"] = {
415889,
},
["投弹器"] = {
415893,
415894,
415951,
416725,
},
["弹片散播器"] = {
415896,
416476,
416726,
417227,
},
["(DNT) Shadow Channelling"] = {
415897,
},
["轨道炮"] = {
415900,
416556,
416728,
417243,
},
["轴枪"] = {
415902,
415903,
415904,
415905,
416564,
416730,
},
["[DNT]Whelp: Sleep Zzz (small)"] = {
415911,
},
["强化群体隐形"] = {
415945,
},
["[DNT] Credit Event"] = {
415950,
},
["Time Slime Prime Combat Start Conversation [DNT]"] = {
415952,
},
["齿轮螺栓计量表应用技能栏"] = {
415964,
},
["[PH] Cogs  Area Trigger"] = {
415965,
},
["取消瓦德拉肯气泡"] = {
415969,
},
["唤魔师警告"] = {
415970,
416016,
416025,
416026,
416107,
416110,
},
["[DNT] Spellvis for Tuskarr Scaling Knife"] = {
415979,
},
["[DNT] Spellvis for Kebab"] = {
415982,
},
["[DNT] Kill Credit: Fel Portal Closed"] = {
416018,
},
["示意雷杉德尔"] = {
416036,
},
["晦影湮灭"] = {
424065,
},
["酣梦之祈"] = {
416120,
416122,
416123,
416127,
},
["溃烂之池"] = {
416067,
},
["Phase Blocker [DNT]"] = {
416078,
},
["BIG Bunny Visual + Area Trigger [DNT]"] = {
416088,
418597,
418677,
},
["[DNT] On the Move"] = {
416097,
417853,
434979,
441721,
441774,
444457,
447896,
},
["[DNT] Cancel On the Move"] = {
416098,
417854,
},
["梦涌梦落"] = {
416101,
},
["(DNT) Channel: Amber"] = {
416109,
},
["[DNT] Centaur Site Marker Aura"] = {
416119,
},
["召唤时间流"] = {
416121,
416130,
},
["Event Push [DNT]"] = {
416126,
424112,
424118,
425744,
425776,
427232,
427903,
428899,
429041,
430911,
431155,
431237,
431369,
431930,
432848,
434667,
436959,
437170,
454639,
455204,
458394,
458451,
458837,
458862,
459354,
459701,
460481,
461469,
464214,
464436,
468155,
470144,
472274,
472586,
472857,
472967,
473404,
474403,
1214045,
1222198,
1222200,
1223045,
1223208,
1223737,
1223849,
1224820,
1224846,
1225289,
1225821,
1227970,
1230625,
1252011,
1256669,
1261450,
1264647,
1265975,
1266771,
1266959,
1267224,
1269174,
1270950,
1286811,
},
["RTC 1st Pass [DNT]"] = {
416129,
},
["(DNT) Summon Klaxxi Warriors"] = {
416131,
},
["扯动邪能球茎藤蔓"] = {
416138,
},
["收割者 - 对话"] = {
416140,
},
["天灾曝露"] = {
416142,
},
["Red Eyes [DNT]"] = {
416146,
},
["[DNT] Bloodfeast Aura"] = {
416147,
},
["召唤永恒守护者"] = {
416148,
416152,
420049,
420058,
},
["[DNT] Clue Spot, Jackpot"] = {
416161,
416163,
416169,
416176,
416193,
417001,
},
["(DNT) Amber Pool"] = {
416171,
},
["魔性造诣"] = {
416183,
},
["[DNT] Meat Missiles"] = {
416187,
},
["关闭掉落"] = {
416190,
},
["携带憎恶部件"] = {
416191,
},
["遒劲猛击"] = {
416192,
1235088,
},
["[DNT] Infinite Summoner Enter Combat Lockout"] = {
416195,
},
["[DNT] Encounter: In Lower Floor Area Trigger"] = {
416202,
},
["[DNT] Test Mounting in Combat"] = {
416203,
},
["[DNT]Cancel Red Whelp Intro Conversation"] = {
416204,
},
["扔进裂隙"] = {
416208,
},
["[DNT] Meat Rift Impact"] = {
416211,
},
["乱涂一气"] = {
416214,
},
["[DNT] Send Event: Conversation in Shadow Hold's Lower Floor"] = {
416218,
},
["魔王贝恩霍勒的灵魂石"] = {
416219,
416694,
},
["[DNT] Bloody Time Rift Aura"] = {
416222,
},
["矮人药品"] = {
419775,
421373,
449197,
458119,
460909,
},
["[DNT] Bloody Rift Explosion"] = {
416226,
},
["时光投影"] = {
416231,
},
["坚固岩石"] = {
416233,
},
["Tower - Major Find - Clear All + Despawn [DNT]"] = {
416235,
},
["窒息黑暗"] = {
416236,
1279130,
1279131,
1279133,
1279137,
1279138,
1286954,
1286955,
1286958,
1300247,
1302949,
1303392,
1310730,
},
["观看历史发展"] = {
416240,
},
["[DNT]Cancel Bronze Whelp Intro Conversation"] = {
416243,
},
["Ping De-Energize Creature [DNT]"] = {
416248,
},
["De-Energize Stomp Aura [DNT]"] = {
416249,
},
["[DNT] Create Item: Waking Lotus"] = {
416253,
},
["[DNT] Dormant Temporal Rift"] = {
416260,
},
["全体永久定身2"] = {
416269,
},
["被遗忘者的荣耀"] = {
416270,
},
["[DNT] RP Aura"] = {
416279,
435549,
},
["[DNT] Elemental Familiar - Split Up"] = {
416286,
416289,
416291,
},
["灾难冲撞"] = {
416341,
},
["[DNT] Book Storm"] = {
416353,
},
["暗影烈焰侍仆"] = {
416361,
},
["[DNT] Book Aura"] = {
416362,
},
["[DNT]Cancel Blue Whelp Intro Conversation"] = {
416363,
},
["[DNT]Cancel Green Whelp Intro Conversation"] = {
416365,
},
["[DNT] Book Storm Area Trigger FX"] = {
416367,
},
["盲目冰霜"] = {
416369,
},
["手提风钻铲"] = {
416370,
},
["De-Energize Self [DNT]"] = {
416371,
},
["[DNT] Delusion Curse Visual"] = {
416479,
},
["无羁狱火"] = {
416506,
},
["[DNT] Delusion Clone Mirror"] = {
416555,
},
["[DNT] Area Trigger Ping"] = {
416559,
},
["[DNT] Ride Book Vehicle"] = {
416566,
},
["撕扯书页"] = {
416592,
420230,
},
["萨维斯的诡计"] = {
416615,
},
["召唤惧飑鸦"] = {
416616,
},
["[DNT] Nest Interact"] = {
416617,
},
["末日之花"] = {
416621,
},
["[DNT] Despawn Bunny"] = {
416666,
},
["[DNT] Delusions AT Cosmetic Despawn"] = {
416670,
416674,
416677,
416680,
416698,
416700,
416702,
416703,
416704,
416705,
},
["[DNT] Book Destroyed"] = {
416673,
},
["学习沃库因斯塔萨公主"] = {
416678,
},
["学习阿努纳"] = {
416693,
},
["学习帕里布留斯"] = {
416695,
},
["学习索姆尼乌斯"] = {
416696,
},
["鉴定过的物品"] = {
416697,
},
["[DNT] Test Required Mount Capability Flags"] = {
416707,
},
["[DNT] Ping: Start Ceremony"] = {
416711,
},
["[DNT] Play Scene: Facial Marking Runes"] = {
416712,
},
["强攻烈焰"] = {
416714,
},
["震爆区域"] = {
416719,
451755,
},
["[DNT] Slain"] = {
416723,
},
["鲜血部落武器"] = {
416731,
},
["卓越荣耀联盟武器"] = {
416732,
},
["[DNT] Facial Marking: Conversation Start"] = {
416733,
},
["[DNT] Facial Marking: Completed"] = {
416734,
},
["[DNT] Facial Marking: Cancel Scene"] = {
416735,
},
["传送：奥达拉斯"] = {
416736,
},
["传送：艾泽怒斯"] = {
416737,
},
["传送：艾兹基拉斯"] = {
416738,
},
["传送：争霸之地"] = {
416739,
},
["传送：A.Z.E.R.O.T.H."] = {
416740,
},
["裂骨离肉"] = {
416743,
},
["诱捕飞掷"] = {
416750,
},
["[DNT] Test Sound Titan Channel Omni"] = {
416756,
442996,
},
["[DNT] Ice Block Aura"] = {
416762,
},
["[DNT] Ghostly Cosmetic"] = {
416779,
423645,
},
["[DNT] Kick Ice Block Extra Action Aura"] = {
416781,
},
["[DNT] Infinite Summoner - Cosmetic Channel - Out of Combat"] = {
416783,
},
["轻踢脉动的水晶"] = {
416784,
},
["[DNT] Trigger Spot"] = {
416786,
},
["热身暖体"] = {
416787,
},
["放置收割火炬"] = {
416794,
},
["归还长矛"] = {
416795,
416823,
416824,
},
["备用的收割火炬"] = {
416796,
},
["[DNT] Face Crystal"] = {
416797,
},
["[DNT] Ice Block Enters Portal"] = {
416801,
},
["[DNT] Fightin' Greens"] = {
416802,
419586,
421864,
},
["[DNT] Into the Portal"] = {
416808,
},
["翼手龙撞击"] = {
416810,
},
["移除邪能松果物品"] = {
416815,
},
["狱火屠戮"] = {
416817,
},
["灭绝者爆炸"] = {
416819,
},
["[DNT] Ice Block Eject All Passengers"] = {
416821,
},
["[DNT] Exit Ice Block"] = {
416822,
},
["混乱烙印 - 复制"] = {
416829,
416830,
},
["易变巨怪"] = {
416831,
},
["[DNT] Ride Frost Giant"] = {
416832,
},
["[DNT] Despawn Ping"] = {
416835,
429035,
433965,
1232525,
},
["10.1 Loamm Niffen Alt Rep Buff Quick Change [DNT]"] = {
416836,
417362,
},
["竞速时间：吉尔尼斯皇牌赛"] = {
416839,
},
["竞速时间：洛克莫丹循环赛"] = {
416840,
},
["竞速时间：灼热障碍赛"] = {
416841,
},
["竞速时间：暮光惊惧赛"] = {
416842,
},
["竞速时间：逆风德比"] = {
416843,
},
["竞速时间：艾尔文森林飞闪赛"] = {
416844,
},
["竞速时间：古拉巴什大赛"] = {
416846,
},
["竞速时间：铁炉堡截击赛"] = {
416847,
},
["竞速时间：诅咒之地飞弩冲刺"] = {
416848,
},
["竞速时间：瘟疫之地突降赛"] = {
416849,
},
["竞速时间：藏宝海湾劲击赛"] = {
416850,
},
["竞速时间：熔光夜航"] = {
416851,
},
["竞速时间：卡拉兹工坊交锋"] = {
416852,
},
["竞速时间：赤脊山拉力赛"] = {
416853,
},
["[DNT] Frost Giant Dissolve"] = {
416854,
},
["[DNT] Shadow Fire Cosmetic"] = {
416860,
},
["神像底座 - 获取目标"] = {
416866,
},
["莱弗治的鼓舞"] = {
416872,
416873,
},
["[PH] Interact with Idol Objective"] = {
416878,
},
["[DNT] Active Temporal Rift"] = {
416883,
},
["[DNT] Through the Rift"] = {
416884,
416885,
},
["[DNT] Open Rift"] = {
416886,
},
["修复时间流"] = {
416959,
},
["被缚的瓦格里"] = {
416961,
},
["放下幼年瓦格里"] = {
416985,
},
["瓦格里投掷"] = {
416986,
},
["[DNT] Summon Unborn"] = {
416989,
420227,
},
["[DNT] Grasp of Shadow Cosmetic"] = {
416992,
},
["[DNT] Rift Impact"] = {
416995,
},
["[DNT] Tracking Quest - Small"] = {
417005,
},
["[DNT] Tracking Quest - Medium"] = {
417006,
},
["[DNT] Tracking Quest - Large"] = {
417007,
},
["[DNT] On Death"] = {
417008,
},
["[DNT] Q03 - Medium Clue Line Ping"] = {
417009,
},
["[DNT] Q03 - Large Clue Line Ping"] = {
417010,
},
["转化信息"] = {
417012,
433811,
},
["10.1.5 Secrets - Idol - 00"] = {
417015,
},
["Bar Tab Covered [DNT]"] = {
417021,
},
["[DNT] Frozen Shackles"] = {
417022,
417031,
417032,
},
["狂野乱刃"] = {
417033,
417121,
417125,
417248,
},
["材料游戏 - 激活"] = {
417034,
},
["AI施放范围效果"] = {
417035,
448180,
453175,
472214,
1226424,
1308539,
1308565,
1308573,
1308744,
1308760,
1308761,
1312043,
1315320,
1315321,
1315397,
1315398,
1315400,
1315403,
1315416,
1315452,
1315461,
1315476,
1315597,
1315603,
1315606,
1315608,
1315610,
1315613,
1315616,
1315617,
1315621,
1315624,
1315625,
1315679,
1315729,
1315734,
1316519,
1316787,
1317572,
1320647,
},
["材料游戏激活 - 取消"] = {
417036,
},
["召唤材料任务发布者"] = {
417037,
417070,
420743,
420745,
1287491,
1287492,
},
["[DNT] Bolvar Exit Vehicle"] = {
417038,
},
["[DNT] Sentinel React"] = {
417047,
},
["先知石鳞"] = {
417139,
},
["注能沙漏"] = {
417140,
},
["沐月外衣"] = {
417130,
},
["菲莱拉兹之怒"] = {
417132,
420564,
},
["取走沙漏"] = {
417133,
},
["新增材料 D"] = {
417143,
},
["吹拂烘干"] = {
417150,
417151,
},
["新增材料 C"] = {
417163,
},
["新增材料 B"] = {
417167,
},
["新增材料 A"] = {
417168,
},
["进度追踪"] = {
417172,
456003,
1257904,
},
["Tiered Medallion Setting - Upgrade (DNT)"] = {
417175,
417176,
417177,
417178,
417179,
},
["加大风量"] = {
417180,
417181,
},
["移除一层"] = {
417183,
1257919,
},
["Trigger Stalker D"] = {
417186,
},
["Ingredient A,B,C,D Visuals"] = {
417187,
1287750,
},
["Trigger Stalker C"] = {
417188,
},
["Trigger Stalker B"] = {
417189,
},
["Trigger Stalker A"] = {
417190,
},
["初始牧师"] = {
417191,
},
["停止吹拂"] = {
417193,
417194,
},
["Rewind Viewed [DNT]"] = {
417195,
},
["Minor Finds - Clear All Auras [DNT]"] = {
417197,
},
["Blistering Shalewing: Target Selector [DNT]"] = {
417200,
},
["干涉现实之箱"] = {
417205,
},
["易变现实之箱"] = {
417207,
},
["坍缩现实之箱"] = {
417208,
},
["[DNT] Banshee Aura"] = {
417209,
},
["[DNT] Summon Vereesa"] = {
417216,
},
["[DNT] Vereesa Spawn"] = {
417217,
},
["(DNT) Void Prison Breaking"] = {
417219,
},
["基础刷新敌人死亡"] = {
417221,
},
["Despawn and Scene Cleanup [DNT]"] = {
417222,
},
["[DNT] Shadows Curse Visual"] = {
417232,
},
["观看事态发展"] = {
417235,
},
["古饵丹之鳈"] = {
417237,
417241,
},
["Spawn Scourge Item [DNT]"] = {
417238,
417239,
},
["制作魔王贝恩霍勒的灵魂石雕文"] = {
417240,
},
["Killed Death Knight You [DNT]"] = {
417244,
},
["冰镇配烧烤"] = {
417246,
},
["咸鱼交易"] = {
417250,
},
["召唤果实"] = {
417253,
417287,
417289,
417291,
422215,
422216,
},
["[DNT] Clearing the Skies Credit"] = {
417261,
},
["会见伊特努丝"] = {
417268,
},
["[DNT] Dowsing - Academy Tutorial"] = {
417270,
},
["[DNT] Spellvis for Nirobin's Specs"] = {
417271,
},
["液体形态卷轴"] = {
417273,
417277,
},
["狂热者的护命匣"] = {
417274,
},
["[DNT] Travard flies to Brackenhide"] = {
417279,
},
["[DNT] Sky Time"] = {
417281,
},
["[DNT] Lich Aura"] = {
417284,
},
["[DNT] Marithos Chains"] = {
417286,
},
["[DNT] Kill Credit: Travard Eternus Chromie"] = {
417295,
},
["观看历史……再度上演"] = {
417296,
},
["[DNT] Flower Wave"] = {
417298,
417588,
},
["流水冲击"] = {
417301,
},
["[DNT] Dowsing - Tutorial - Zenata Specs Scene"] = {
417306,
},
["[DNT] Revive Ping"] = {
417317,
},
["Academy Tutorial Scene Complete [DNT]"] = {
417318,
},
["荣耀属于联盟"] = {
417320,
417321,
417322,
417337,
},
["[DNT] Destroy Channel"] = {
417323,
},
["[DNT] Carrying Marithos"] = {
417328,
},
["[DNT] Damage Phylactery"] = {
417334,
},
["[DNT] Phylactery Destroyed"] = {
417340,
},
["地动山摇2"] = {
417344,
},
["Waking Dream Visual"] = {
417351,
},
["斩离幽魂"] = {
417616,
},
["看管"] = {
417358,
},
["无双的"] = {
417360,
},
["Cliffside - Major Find - Clear All + Despawn [DNT]"] = {
417369,
},
["初始萨满祭司"] = {
417374,
},
["[DNT] Air Site Marker Aura"] = {
417375,
},
["[DNT] Niffen Site Marker Aura"] = {
417376,
},
["[DNT] Dragonkin Site Marker Aura"] = {
417377,
},
["[DNT] Despawn EVERYTHING ping"] = {
417379,
434898,
434912,
},
["文本提示"] = {
417380,
},
["初始德鲁伊"] = {
417382,
},
["初始圣骑士"] = {
417383,
},
["暗影飞掷"] = {
417386,
417496,
},
["强化的银色黎明委任徽章"] = {
417391,
},
["[DNT] Cancel Scene"] = {
422946,
},
["Cosmetic - Sleep Zzz Breakable (Dead Anim)"] = {
417399,
},
["风雷之怒启用光环"] = {
417405,
},
["血毒"] = {
417406,
417409,
},
["Giving Farewell [DNT]"] = {
417408,
},
["悚心鱼"] = {
417417,
417418,
},
["艾鱼拉斯粘液池"] = {
417420,
417421,
},
["[DNT] Dream Teleport"] = {
417422,
421619,
},
["进化源泉"] = {
417423,
},
["[DNT] Peace Phase"] = {
417424,
421497,
},
["净化熔炉"] = {
417426,
417427,
},
["菲莱拉兹之咬"] = {
417431,
417446,
},
["扯动大型邪能球茎藤蔓"] = {
417435,
},
["意外荆喜"] = {
417436,
417889,
417896,
417897,
417898,
417900,
417901,
417905,
417907,
417908,
417910,
417922,
},
["Storm Snatch Target Aura Cancel [DNT]"] = {
417442,
},
["增速沙漏"] = {
417452,
417458,
},
["瞑梦"] = {
419161,
420644,
},
["Wrathion Invites to Valdrakken [DNT]"] = {
417459,
},
["Indicator [DNT]"] = {
417465,
},
["Indicator Visible [DNT]"] = {
417466,
},
["助火"] = {
417467,
},
["洛斯凯勒兹的副手"] = {
417469,
},
["冰冽增幅"] = {
417487,
417488,
},
["麻木冲击"] = {
417490,
},
["低温症"] = {
417491,
},
["苦寒冷却"] = {
417493,
},
["[DNT]Searing Slam Lockout Aura"] = {
417494,
},
["检查土壤"] = {
417504,
417506,
422714,
422716,
422725,
422727,
422728,
422729,
422730,
422731,
422754,
422755,
422756,
422757,
422758,
422760,
422762,
422763,
422764,
422765,
422766,
422767,
422768,
422769,
422770,
422771,
422772,
422773,
422774,
422775,
422777,
422780,
422781,
423157,
423158,
423982,
423983,
424287,
424288,
},
["尽归尘土"] = {
417507,
},
["硕大的梦境之种"] = {
417508,
417526,
417550,
417867,
},
["斯卡丁"] = {
417509,
},
["To Dust (DNT)"] = {
417515,
},
["Checkpoint 5 Signpost [DNT]"] = {
417519,
},
["Dragonskull Island - Abereth Betrayal Scene [DNT]"] = {
417523,
},
["Abereth Betrayal Scene Complete [DNT]"] = {
417525,
},
["Clone Check [DNT]"] = {
417528,
419542,
444038,
444041,
1216724,
1216726,
},
["Trigger 1 [DNT]"] = {
417530,
419547,
},
["Trigger 2 [DNT]"] = {
417531,
419548,
},
["Retreat (Visual Only)"] = {
417533,
},
["碾碎蜘蛛！"] = {
417535,
417536,
},
["碾碎蜘蛛 - 取消"] = {
417538,
},
["[DNT] Ground Check"] = {
417541,
},
["(DNT) Aqir Egg Breaking"] = {
417542,
},
["艾泽拉斯骑手会始祖幼龙"] = {
417548,
},
["[DNT] Flame Beam"] = {
417551,
421127,
},
["艾泽拉斯骑手会迅疾幼龙"] = {
417552,
},
["艾泽拉斯骑手会荒狂幼龙"] = {
417554,
},
["艾泽拉斯骑手会蜿变幼龙"] = {
417556,
},
["Kill Credit: Solve the Mystery"] = {
417558,
418438,
},
["Fire on Eye of Ysera [DNT]"] = {
417559,
},
["挑选坐骑"] = {
417560,
417563,
417564,
417565,
417566,
431051,
431052,
},
["Eligibility Check [DNT]"] = {
417562,
},
["冰霜步履"] = {
417568,
},
["邪能Gurrbllluurrbbblluurrr"] = {
417570,
},
["绿色龙兽引导火焰攻击"] = {
417572,
},
["Credit Aura [DNT]"] = {
417576,
},
["Kill Credit: Larodar (Aura) [DNT]"] = {
417580,
},
["10.1.5 Secrets - Day 1 - Tutorial - Create Mystery Box"] = {
417584,
},
["滑溜溅水斩"] = {
417586,
},
["错时帷幕"] = {
417593,
419566,
},
["龙人抓钩"] = {
417594,
417597,
},
["Dreamseed Sapling - Unused"] = {
417599,
417601,
},
["Tap List - Reward World Text [DNT]"] = {
417603,
428149,
428201,
429764,
},
["动摇拜荒者……"] = {
417607,
},
["归还圣杯"] = {
417608,
},
["蜂勇向前！"] = {
417609,
},
["[DNT] FX Test Spell"] = {
417613,
},
["一分钟沙漏"] = {
417618,
},
["侵蚀增生"] = {
417622,
},
["地狱怒火"] = {
417634,
420866,
420867,
422548,
426994,
},
["猎杀联盟"] = {
417635,
},
["猎杀部落"] = {
417636,
},
["小小的梦境之种"] = {
417642,
417643,
417644,
417886,
},
["饱满的梦境之种"] = {
417645,
417646,
417647,
417885,
},
["火焰自然之力"] = {
417652,
417653,
417654,
422611,
426522,
},
["Time Rift Boss Visual"] = {
417655,
417657,
417658,
417659,
417661,
417669,
},
["Cosmetic - Dream Disperse [DNT]"] = {
417656,
},
["火焰树人"] = {
417666,
},
["焦化树人"] = {
417667,
1288354,
},
["复苏树人"] = {
417668,
},
["庞然触须"] = {
417671,
},
["菜单史诗 A"] = {
417672,
},
["大个布林"] = {
417675,
},
["有机物搅混机"] = {
417678,
},
["[DNT] Send Start Event"] = {
417679,
1263630,
},
["[DNT] Transform Cards"] = {
417681,
},
["进入亚贝鲁斯"] = {
417682,
},
["召唤触手"] = {
417683,
},
["[DNT] Hearthstone Card Pile"] = {
417690,
},
["离开亚贝鲁斯"] = {
417693,
},
["欧曼传送召唤"] = {
417695,
417696,
},
["修理未完"] = {
417701,
417721,
},
["[DNT]DOES NOT WORK Closing Portal"] = {
417707,
},
["Grant Kill Credit"] = {
417708,
},
["深思熟虑你情我愿的买卖"] = {
417709,
},
["引导力量"] = {
417711,
429116,
1268784,
},
["曦升暮落"] = {
417712,
},
["曦升暮落 - 曦"] = {
417714,
},
["曦升暮落 - 暮"] = {
417715,
},
["挤呀！"] = {
417718,
},
["Mount, Flying - Proto-Dragon, fire [DNT]"] = {
417720,
},
["水晶目镜"] = {
417722,
},
["科技占卜条"] = {
417728,
},
["自动调整中"] = {
417729,
},
["专利待批的2000型琥珀枪"] = {
417732,
},
["捐献硕大的梦境之种"] = {
417734,
},
["债务已付"] = {
417739,
},
["捐献翡翠露滴"] = {
417746,
422824,
},
["隐藏 A"] = {
417756,
},
["除肉机3000型"] = {
417763,
417765,
417767,
417770,
},
["[DNT]Vapor Lord Power Bar Color"] = {
417766,
},
["摘除眼镜"] = {
417768,
417844,
},
["[DNT]Dreadstalker Power Bar"] = {
417769,
},
["疾火繁盛"] = {
426524,
427507,
},
["时空救星"] = {
417776,
417842,
418093,
418176,
419928,
420114,
},
["蛛丝基底"] = {
417779,
},
["超大号磁铁"] = {
417781,
417813,
},
["重磅恐惧"] = {
417782,
},
["[DNT]Druid Portal Kill Credit"] = {
417783,
},
["土壤信号 - 次要"] = {
417787,
},
["土壤信号 - 主要"] = {
417788,
},
["收割痛楚"] = {
417791,
},
["生命值低于20%"] = {
417801,
},
["隐藏 B"] = {
417810,
},
["隐藏 C"] = {
417811,
},
["时光诈术师"] = {
417814,
},
["Item Push - Sundered Shackles Key [DNT]"] = {
417817,
},
["隐藏 A 取消"] = {
417818,
},
["隐藏 B 取消"] = {
417819,
},
["隐藏 C 取消"] = {
417820,
},
["隐藏 D"] = {
417821,
},
["隐藏 E"] = {
417822,
},
["隐藏 F"] = {
417823,
},
["隐藏 G"] = {
417824,
},
["隐藏 H"] = {
417825,
},
["隐藏 I"] = {
417826,
},
["隐藏 J"] = {
417827,
},
["隐藏 D 取消"] = {
417828,
},
["隐藏 E 取消"] = {
417829,
},
["隐藏 F 取消"] = {
417830,
},
["隐藏 G 取消"] = {
417831,
},
["隐藏 H 取消"] = {
417832,
},
["隐藏 I 取消"] = {
417833,
},
["回溯受阻"] = {
417834,
},
["隐藏 J 取消"] = {
417835,
},
["拉希奥的随扈"] = {
417837,
417841,
},
["蛛丝锚点"] = {
417839,
},
["负载花粉"] = {
417846,
},
["转移花粉"] = {
417847,
},
["深沉睡梦"] = {
417861,
},
["Aiding the Accord - Time Rifts - Quest Complete [DNT]"] = {
417862,
},
["宝箱激活"] = {
417863,
},
["(DNT) Darkness"] = {
417864,
},
["时光锁"] = {
419163,
424609,
},
["本能增生"] = {
417873,
},
["清理 A"] = {
417874,
432370,
},
["斜槽"] = {
417876,
417895,
459316,
},
["Time Bubble Visual [DNT]"] = {
417878,
},
["钻越"] = {
417892,
},
["两分钟沙漏"] = {
417902,
},
["五分钟沙漏"] = {
417903,
},
["提尔近卫的祝福"] = {
417904,
},
["十分钟沙漏"] = {
417906,
},
["三十分钟沙漏"] = {
417909,
},
["六十分钟沙漏"] = {
417912,
},
["[DNT] Fel Corruption Title"] = {
417913,
},
["[DNT] Faction Traitor Title"] = {
417914,
},
["(DNT) Activate Beacon"] = {
417916,
},
["(DNT) Beacon Light, Dispell Darkness"] = {
417918,
},
["梦境之种激活"] = {
417921,
},
["(DNT) Light"] = {
417923,
},
["序注打击"] = {
417932,
417933,
},
["清理 B"] = {
417935,
432371,
},
["猩红暴戮"] = {
417937,
},
["愤勇当头"] = {
417938,
418568,
418569,
418570,
418571,
418572,
},
["回波提尔石"] = {
418115,
418127,
418268,
418291,
},
["角斗士奔袭"] = {
417940,
417941,
},
["Gerithus channel on fire attack [DNT]"] = {
417942,
},
["[DNT] Change Bear Name"] = {
417943,
},
["位于花朵附近"] = {
417946,
},
["清理 C"] = {
417947,
432372,
},
["10.0.7 - promo - WAR Machine - TOY - Dissolve In"] = {
417951,
},
["停止加热"] = {
417980,
417981,
422656,
422659,
},
["Minor Find - Only Extra Action Area Triggers [DNT]"] = {
417986,
},
["小火温热"] = {
417992,
417993,
},
["Tutorial - Clear All + Despawn [DNT]"] = {
417995,
},
["[DNT] Fire Site Marker Aura"] = {
417998,
},
["[DNT] Tutorial Site Marker Aura"] = {
417999,
437993,
},
["收获鉴定"] = {
418013,
},
["物归原处"] = {
418014,
},
["灰烬使者的堕落"] = {
418024,
},
["楠角幼崽"] = {
418955,
},
["哨兵的呼唤"] = {
418031,
},
["拥抱黑暗"] = {
418033,
},
["Kill Credit: Grapple Used [DNT]"] = {
418035,
},
["古饵丹"] = {
418939,
},
["惊心"] = {
418931,
},
["灭砾"] = {
418950,
},
["灭除机器人9000"] = {
418905,
},
["菜单精良 A"] = {
418042,
},
["菜单普通 A"] = {
418043,
},
["黑曜战争雏龙"] = {
418902,
},
["恩卢比"] = {
418904,
},
["吸引普通"] = {
418052,
},
["吸引史诗"] = {
418053,
},
["吸引精良"] = {
418055,
},
["菜单精良 B"] = {
418064,
},
["菜单史诗 B"] = {
418066,
},
["菜单普通 B"] = {
418067,
},
["菜单精良 C"] = {
418068,
},
["拓印石碑"] = {
418069,
},
["菜单史诗 C"] = {
418070,
},
["历战直觉"] = {
418071,
419609,
419611,
},
["菜单普通 C"] = {
418072,
},
["破碎翌日之镜"] = {
418773,
418774,
418775,
418776,
},
["Placeholder: Damage Debuff [DNT]"] = {
418077,
},
["10.1.7 Prologue / 10.2.0 Intro Quest Launch"] = {
418090,
},
["投掷睡梦"] = {
418096,
},
["捕梦之力"] = {
418097,
},
["搅碎"] = {
418099,
},
["捕梦者"] = {
418100,
},
["时光漏洞"] = {
418148,
},
["捐献"] = {
418104,
418175,
418214,
418215,
418300,
},
["Nathanos Portal [DNT]"] = {
418106,
},
["坦克伤害选择"] = {
418116,
},
["推送货币"] = {
418117,
418118,
},
["Current Target - Reward World Text [DNT]"] = {
418130,
},
["荣耀属于联盟！"] = {
418137,
418152,
},
["重要选择"] = {
418141,
},
["属于我的力量"] = {
418145,
},
["Self - Reward World Text [DNT]"] = {
418146,
429425,
429840,
430259,
430268,
1235310,
1235474,
1240299,
1240515,
},
["锯刃风暴"] = {
418159,
418160,
418162,
418171,
},
["Minor Find Tutorial Energize Area Trigger [DNT]"] = {
418165,
},
["生命激涌"] = {
418167,
418247,
},
["Minor Find Tutorial De-Energize Area Triggers [DNT]"] = {
418168,
},
["[DNT] Area Trigger: In Traitor's Rest"] = {
418170,
434914,
},
["Tutorial - Used Energize Ability [DNT]"] = {
418172,
},
["Tutorial - Used De-Energize Ability [DNT]"] = {
418173,
},
["[DNT] AA Collection - Surveying Relic 01; Riverbed"] = {
418174,
},
["[DNT] AA Collection - Dowsing Relic 01; Observatory"] = {
418177,
},
["Torch Area Trigger"] = {
418186,
423240,
423241,
423242,
423243,
423244,
423245,
423254,
423255,
423272,
423421,
423443,
423449,
423453,
423966,
1215465,
},
["[DNT] Kill Credit: Apply Heat"] = {
418196,
},
["[DNT] Kill Credit: Stop Heat"] = {
418197,
},
["Minor Find Tutorial Excavating Only Area Trigger [DNT]"] = {
418198,
},
["坠入梦境"] = {
418203,
},
["Summon Dream Creature 1 [DNT]"] = {
418205,
},
["Force Cast Summon [DNT]"] = {
418206,
429850,
429851,
},
["Summon Dream Creature 2 [DNT]"] = {
418207,
},
["Catcher 2 [DNT]"] = {
418219,
418221,
447434,
},
["[DNT] Green Channel"] = {
418223,
},
["Combat Ready [DNT]"] = {
418224,
},
["柳魔人的庇护"] = {
418228,
418230,
},
["[DNT] Controller: Area Trigger 01"] = {
418239,
},
["[DNT] Controller: Area Trigger 02"] = {
418242,
},
["[DNT] Controller: Ping from Area Trigger 01"] = {
418248,
},
["Rain Bubble Jump [DNT]"] = {
418255,
},
["We're Walking! [DNT]"] = {
418260,
418349,
},
["等待杉冠"] = {
418270,
},
["收割锋刺"] = {
419769,
419809,
419811,
419812,
},
["超然盛放"] = {
430459,
},
["Override Aura DNT"] = {
418273,
466756,
467107,
467116,
},
["折磨标记"] = {
418274,
418290,
},
["击碎时光锁"] = {
418276,
},
["Kill Credit: Time Lock DNT"] = {
418279,
},
["[DNT] Create Skip"] = {
418281,
},
["[DNT] Campaign Skip Check"] = {
418282,
},
["Dowsing - Igira's Watch - Trader Scene [DNT]"] = {
418293,
},
["Step 03 Focus [DNT]"] = {
418299,
},
["Summon Geology Textbook [DNT]"] = {
418301,
},
["Maintain Summoned Geology Textbook [DNT]"] = {
418303,
},
["Igira's Watch Scene Complete [DNT]"] = {
418305,
},
["回忆加尔鲁什·地狱咆哮"] = {
418306,
},
["上餐了！"] = {
418317,
1219198,
},
["补货"] = {
418332,
},
["美梦之尘"] = {
425311,
},
["时铸之锤"] = {
418340,
},
["菜单史诗 D"] = {
418341,
},
["Cancel: Dream [DNT]"] = {
418342,
},
["[DNT] Fade Back"] = {
418343,
},
["[DNT] Transition to Party"] = {
418344,
},
["梦涌"] = {
418351,
},
["菜单史诗 E"] = {
418352,
},
["菜单精良 D"] = {
418353,
},
["菜单精良 E"] = {
418354,
},
["菜单普通 D"] = {
418355,
},
["菜单普通 E"] = {
418356,
},
["波芬斯"] = {
418416,
},
["顺水推舟"] = {
418359,
418361,
},
["召唤雨水"] = {
418399,
422616,
},
["Summon Rain [DNT]"] = {
418400,
},
["清理 D"] = {
418401,
432373,
},
["火焰之地的恩泽"] = {
418402,
418403,
423050,
423052,
},
["Cancel: Rain [DNT]"] = {
418404,
},
["泡泡飞溅"] = {
418405,
419086,
419130,
},
["[DNT] Override Bubble Button"] = {
418407,
},
["[DNT] Final conversation complete"] = {
418994,
},
["When Revenge Burns Green - Blocker Aura [DNT]"] = {
418413,
},
["定向光芒"] = {
418419,
},
["[DNT]Calamitous Strike"] = {
418421,
},
["递出笔记"] = {
418422,
419099,
},
["Tutorial - Major Find JUST Excavation Area Trigger [DNT]"] = {
418429,
},
["清理 E"] = {
418432,
432374,
},
["强能魔刃风暴"] = {
418453,
418455,
},
["强能邪能打击"] = {
418464,
},
["梦境滋养"] = {
418478,
418482,
},
["放下肉块"] = {
418479,
},
["细雨蒙蒙"] = {
418499,
},
["书卷烈火"] = {
418502,
},
["Tutorial - Major Find - Clear All + Despawn [DNT]"] = {
418504,
},
["Assign Kill Credit to Player Target ONLY - Points 0 [DNT]"] = {
418512,
},
["神像朝向目标"] = {
418517,
465853,
},
["[DNT] Start Scene"] = {
418519,
1223954,
1233371,
1281513,
},
["酷热碎木"] = {
418522,
},
["混乱飞跃"] = {
418526,
418528,
},
["[DNT]Make Druids Attack Player"] = {
418529,
},
["[DNT] Summon Unborn - Own Dest"] = {
418530,
},
["碾压脏腑"] = {
418532,
429346,
430482,
},
["易爆树皮"] = {
418534,
418535,
418536,
418537,
431579,
},
["Tutorial - Major Find Area Trigger [DNT]"] = {
418551,
},
["Teleport to Krokuun [DNT]"] = {
418552,
419594,
},
["Tutorial - Excavation Started For Real Ping [DNT]"] = {
418556,
},
["Barrel Ride [DNT]"] = {
418567,
419264,
422468,
1219006,
1219008,
1219710,
1219718,
},
["二分时光"] = {
418573,
418577,
},
["四分时光"] = {
418580,
418581,
},
["砂砾顺劈"] = {
418588,
},
["奔雷疾冲"] = {
418592,
447982,
},
["Assign Kill Credit to Player and Group - Points 0 [DNT]"] = {
418596,
},
["时光软泥"] = {
418602,
418603,
},
["热心的小精灵"] = {
426658,
427364,
},
["Illusory Scroll of Youth - gossip adds to player bag [DNT]"] = {
418606,
},
["Summon Disturbed Earth [DNT]"] = {
418612,
},
["Maintain Disturbed Earth [DNT]"] = {
418613,
},
["Backup Vindicaar Teleport [DNT]"] = {
418618,
},
["[DNT] Rotpaw Engaged Credit"] = {
418620,
},
["狂热献身"] = {
418621,
},
["裂颚狂袭"] = {
418622,
418623,
},
["撕裂挥斩"] = {
418624,
},
["清理 F"] = {
418626,
432375,
},
["菜单史诗 F"] = {
418627,
},
["菜单普通 F"] = {
418628,
},
["菜单精良 F"] = {
418629,
},
["梦涌跃雷"] = {
418630,
418631,
418633,
418638,
},
["取消施法"] = {
418643,
},
["裂隙疲弊"] = {
418644,
1252908,
},
["梦涌怒放"] = {
418652,
},
["复苏的刺藤屏障"] = {
418653,
},
["焦灼刺藤"] = {
418655,
},
["梦涌喜鹊"] = {
418656,
},
["灼热刺藤"] = {
418657,
},
["Soulstone CD Clear [DNT]"] = {
418678,
},
["[DNT] Departed Camp Credit"] = {
418679,
},
["界限突破"] = {
430839,
430861,
430932,
431133,
431134,
431138,
431139,
431144,
},
["梦涌帮手"] = {
418694,
418699,
},
["骑乘勒奥奇"] = {
418715,
},
["Unpause [DNT]"] = {
418721,
},
["Combat Phase - Enter [DNT]"] = {
418722,
432506,
1227660,
},
["Unpause Timer [DNT]"] = {
418723,
},
["清理 G"] = {
418724,
432376,
},
["Combat Phase - Cancel [DNT]"] = {
418725,
432507,
1227661,
},
["Pause Timer [DNT]"] = {
418726,
},
["菜单普通 G"] = {
418727,
},
["菜单精良 G"] = {
418729,
},
["菜单史诗 G"] = {
418730,
},
["Arzaal Guardian [DNT]"] = {
418731,
418732,
426049,
},
["解离射线"] = {
418733,
},
["锁定 A"] = {
418741,
},
["锁定 B"] = {
418742,
},
["锁定 C"] = {
418743,
},
["梦涌领悟"] = {
418744,
},
["锁定 D"] = {
418745,
},
["锁定 E"] = {
418746,
},
["锁定 F"] = {
418747,
},
["锁定 G"] = {
418748,
},
["锁定 H"] = {
418749,
},
["锁定 I"] = {
418750,
},
["锁定 J"] = {
418752,
},
["强效摇篮曲"] = {
418754,
418756,
418759,
424613,
424682,
424683,
},
["疏于防备"] = {
418755,
},
["变形术阻挡物"] = {
418760,
},
["梦涌踏翠"] = {
418769,
418770,
418777,
418786,
419077,
},
["[DNT] Summon T0 - Aura"] = {
418771,
},
["清理 H"] = {
418780,
432377,
},
["清理 I"] = {
418781,
432378,
},
["清理 J"] = {
418782,
432380,
},
["狂风怒号"] = {
466931,
466940,
466947,
466950,
},
["菜单精良 H"] = {
418785,
},
["菜单普通 H"] = {
418789,
},
["刀锋飞掷"] = {
418790,
418791,
418792,
},
["已点亮"] = {
418798,
},
["菜单史诗 H"] = {
418799,
},
["Private Conversation and Send Event [DNT]"] = {
418809,
},
["梦涌孤狼"] = {
418810,
},
["[DNT] Play Whelp Racing Client Scene"] = {
418811,
},
["自给自足"] = {
418813,
418814,
418834,
418838,
},
["迷时神器"] = {
418815,
419114,
419188,
419189,
419190,
},
["[DNT] Teleport Race 001 - Repeatable"] = {
418817,
},
["[DNT] Teleport Race 002 - Repeatable"] = {
418818,
},
["[DNT] Teleport Race 003 - Repeatable"] = {
418819,
},
["[DNT] Teleport Race 004 - Repeatable"] = {
418820,
},
["[DNT] Teleport Race 005 - Repeatable"] = {
418821,
},
["[DNT] Delay Race Quit Teleport"] = {
418823,
},
["[DNT] Spellvis for Destroyed Spear"] = {
418825,
},
["菜单精良 I"] = {
418839,
},
["梦涌群猎"] = {
418842,
},
["Grant Pedgi's Sunglasses [DNT]"] = {
418845,
},
["好战者的板甲军备包"] = {
418851,
},
["好战者的板甲装备包"] = {
418852,
},
["好战者的板甲戎装包"] = {
418853,
},
["好战者长裤"] = {
418854,
},
["好战者的锁甲军备包"] = {
418855,
},
["好战者的锁甲装备包"] = {
418856,
},
["好战者的锁甲戎装包"] = {
418858,
},
["好战者的皮甲衣装包"] = {
418862,
},
["好战者的皮甲军备包"] = {
418863,
},
["好战者的皮甲装备包"] = {
418864,
},
["好战者的皮甲戎装包"] = {
418865,
},
["好战者的布甲军备包"] = {
418868,
},
["好战者的布甲装备包"] = {
418869,
},
["好战者的布甲戎装包"] = {
418870,
},
["菜单史诗 I"] = {
418873,
},
["凯旋天灾战袍"] = {
418875,
},
["疫触手杖"] = {
418889,
},
["秩序供能的机甲之刃"] = {
418901,
},
["尽忠者的板甲军备包"] = {
418908,
},
["尽忠者的板甲装备包"] = {
418909,
},
["尽忠者的板甲戎装包"] = {
418910,
},
["尽忠者长裤"] = {
418911,
},
["尽忠者的锁甲衣装包"] = {
418912,
},
["尽忠者的锁甲军备包"] = {
418913,
},
["尽忠者的锁甲装备包"] = {
418914,
},
["尽忠者的锁甲戎装包"] = {
418915,
},
["尽忠者的皮甲军备包"] = {
418919,
},
["尽忠者的皮甲装备包"] = {
418920,
},
["尽忠者的皮甲戎装包"] = {
418921,
},
["尽忠者的布甲军备包"] = {
418926,
},
["尽忠者的布甲装备包"] = {
418927,
},
["尽忠者的布甲戎装包"] = {
418928,
},
["它的专注之视"] = {
418932,
},
["狱火法杖"] = {
418933,
},
["霜塔"] = {
418940,
},
["有缺陷的退职工具"] = {
418952,
},
["菜单普通 I"] = {
418963,
},
["Time-Soaked Aura [DNT]"] = {
418964,
},
["放下迷时神器"] = {
418965,
},
["[DNT]Cancel All Whelp Daycare Fetch Finale Convos"] = {
418968,
},
["[DNT] Kill Credit - Delay"] = {
418971,
},
["菜单精良 J"] = {
418979,
},
["菜单史诗 J"] = {
418982,
},
["Quest - Downbeat Data - Abandon or Complete [DNT]"] = {
418983,
},
["菜单普通 J"] = {
418984,
},
["迅捷追击"] = {
418986,
},
["Ping Owlbear Cub [DNT]"] = {
418987,
},
["柳魔人的诅咒"] = {
418990,
},
["[DNT] Q03 - Dummy Aura"] = {
418998,
},
["飞沙之盾"] = {
418999,
},
["Fel Magic [DNT]"] = {
419049,
},
["熔火毒液"] = {
419054,
},
["魔王贝恩霍勒欧曼信号"] = {
419055,
},
["Fel Empowered [DNT]"] = {
419064,
},
["[DNT] To Headquarters"] = {
419065,
},
["Fel Channel Large [DNT]"] = {
419067,
},
["Cosmetic - Spit Water"] = {
419074,
},
["首席管理官律令"] = {
419075,
},
["梦涌卫士"] = {
419079,
419081,
419092,
419147,
419148,
419149,
419151,
},
["[DNT] - Area Trigger Spell"] = {
419083,
1219597,
1219720,
},
["取消姿势"] = {
419085,
},
["时光吞噬"] = {
419087,
},
["[DNT] Grow Missile"] = {
419088,
},
["[DNT] Grow Aura"] = {
419090,
},
["Boss Cosmetic [DNT]"] = {
419093,
},
["Crystal Visual [DNT]"] = {
419096,
419366,
443807,
},
["胜利者 - 姿势c"] = {
419098,
},
["Winner - Pose 1h"] = {
419101,
},
["[DNT] Kill Credit: Lord Hel'nurath Slain"] = {
419108,
},
["圣洁强音"] = {
419110,
},
["[DNT] RTC: Cinematic Canceled or Completed"] = {
419111,
},
["[DNT] Kill Credit: Lysander Protected"] = {
419112,
},
["Play Scene TBB [DNT]"] = {
419120,
},
["Brew Barrel Cosmetic [DNT]"] = {
419131,
},
["Rolling Barrel Cosmetic [DNT]"] = {
419133,
},
["收缩时间流"] = {
419136,
},
["[DNT] Kill Credit: Portal Closed"] = {
419137,
},
["[DNT] Exit Boss Instance Aura"] = {
419138,
},
["荣耀先锋 - 仅音效"] = {
419139,
},
["Cancel Hammer [DNT]"] = {
419141,
},
["[DNT] Generic Sound Squisher - NPC Combat Reducer"] = {
419143,
},
["Charge Visual [DNT]"] = {
419145,
},
["10.1.5 Secrets - Idol Secret 1 - Complete Spell"] = {
419146,
},
["Area Trigger Circle Visual [DNT]"] = {
419152,
},
["Trigger RTC [DNT]"] = {
419154,
419455,
431174,
432339,
1226884,
1227758,
1227940,
1227947,
1236509,
1255628,
},
["[DNT] Kill Credit: Moonwell Visited"] = {
419156,
},
["责难怒吼"] = {
419157,
},
["[DNT] Teleport: To Moonwell"] = {
419159,
},
["制造梦境火花"] = {
429179,
},
["Ember Visual [DNT]"] = {
419170,
},
["[DNT] Quantum Teleport: Location 002"] = {
419171,
},
["[DNT] Quantum Teleport: Location 003"] = {
419172,
},
["Spawn Visual [DNT]"] = {
419175,
464206,
464302,
473217,
474074,
1232171,
1244053,
1251518,
},
["Despawn Visual [DNT]"] = {
419176,
},
["[DNT] Quantum Teleport: Location 001"] = {
419177,
},
["英勇振奋"] = {
419179,
},
["[DNT] Quantum Teleport: Location 004"] = {
419180,
},
["[DNT] Summon T2 - Aura"] = {
419192,
},
["Play Scene TTT [DNT]"] = {
419193,
},
["梦涌呢喃"] = {
419195,
},
["秀出来"] = {
419197,
},
["小精灵行者"] = {
419198,
419222,
},
["Play Scene TPT [DNT]"] = {
419200,
},
["(DNT) Cancel Red Dragon Egg Carrying Aura (MA)"] = {
419208,
},
["[DNT] Fel Corrupted Champion Name"] = {
419213,
},
["解锁雏龙日托所"] = {
419215,
},
["[DNT] Fel Corrupted You"] = {
419218,
},
["摧毁灵魂石"] = {
419219,
419642,
419653,
419656,
419905,
420287,
420322,
420323,
},
["Send Start Event [DNT]"] = {
419224,
},
["[DNT] No Laughing Matter Guardian - Suzannah"] = {
419225,
419226,
},
["Send Complete Event [DNT]"] = {
419227,
},
["不再停顿！"] = {
419228,
419319,
},
["[DNT] EAB Spot Unpause"] = {
419233,
419318,
},
["分析模式"] = {
419234,
423560,
},
["梦涌增殖"] = {
419236,
},
["Throw Forge Ember [DNT]"] = {
419238,
},
["迷梦之风"] = {
419239,
},
["艾泽拉斯档案馆"] = {
419242,
},
["Ironus Reforges [DNT]"] = {
419243,
},
["Fish Guardian [DNT]"] = {
419245,
},
["勇气的鲤鱼"] = {
419246,
},
["Sword Visual [DNT]"] = {
419250,
},
["Holding Tongs [DNT]"] = {
419251,
},
["勇敢泡泡"] = {
419253,
419948,
419951,
},
["伊瑟拉的结界"] = {
419256,
},
["Hold Up Sword [DNT]"] = {
419257,
},
["Ysera's Ward - effect on invis bunny in temple [DNT]"] = {
419258,
},
["Ysera's Ward - effect on invis bunny in temple - FLOAT [DNT]"] = {
419260,
},
["酋长裂刃"] = {
419262,
},
["Rewinding Time [DNT]"] = {
419269,
},
["[DNT] Screen Effect: Blackout"] = {
419270,
},
["Time Charge [DNT]"] = {
419276,
},
["Missile Trail [DNT]"] = {
419286,
},
["[DNT] Suzannah Confronts Cultist"] = {
419291,
},
["Plant Seeds [DNT]"] = {
419293,
},
["消防演习激活"] = {
419295,
419296,
},
["[DNT] Marking: Timeline Warning"] = {
419310,
},
["[DNT] Marking: Change Display"] = {
419312,
},
["10.1.5 Secrets - Thinking Cap Tutorial - Complete Spell"] = {
419320,
},
["10.1.5 Secrets - Thinking Cap Secret 1 - Complete Spell"] = {
419321,
},
["10.1.5 Secrets - Torch Tutorial - Complete Spell"] = {
419322,
},
["10.1.5 Secrets - Torch Secret 1 - Complete Spell"] = {
419323,
},
["10.1.5 Secrets - Idol Tutorial - Complete Spell"] = {
419324,
},
["递出清单"] = {
419325,
},
["无序壁垒"] = {
419337,
419338,
},
["Name Override [DNT]"] = {
419353,
429841,
1223559,
1260578,
1263646,
1263650,
1297864,
1297868,
1299259,
1299260,
1299261,
1299262,
},
["地狱火碎裂"] = {
419509,
},
["Treant Spawn Spell [DNT]"] = {
419359,
},
["[DNT]Ping Buri to Walk Away"] = {
419361,
},
["Teleport Out [DNT]"] = {
419365,
443334,
},
["[DNT]Make Portal Give Credit"] = {
419369,
},
["驭龙术目标"] = {
419371,
1235384,
},
["Ping Treant [DNT]"] = {
419372,
},
["自身信号"] = {
419373,
424043,
441851,
453346,
1288334,
},
["[DNT]Vyranoth Appear FX"] = {
419377,
},
["Ping Gardener [DNT]"] = {
419382,
},
["[DNT] Player: Portal to Stormwind"] = {
419384,
},
["制空霸权"] = {
419385,
},
["[DNT] Aerial Supremacy Credit"] = {
419387,
},
["[DNT] Sky Battle Time"] = {
419389,
432310,
},
["Green Dragon Breath at Treant [DNT]"] = {
419392,
},
["Cast Grow at Treant [DNT]"] = {
419395,
},
["隐藏 K"] = {
419397,
},
["隐藏 L"] = {
419398,
},
["隐藏 M"] = {
419399,
},
["隐藏 N"] = {
419400,
},
["隐藏 O"] = {
419401,
},
["隐藏 P"] = {
419402,
},
["隐藏 Q"] = {
419403,
},
["隐藏 R"] = {
419404,
},
["隐藏 S"] = {
419406,
},
["隐藏 T"] = {
419407,
},
["隐藏 K 取消"] = {
419408,
},
["白热缠斗"] = {
419413,
419471,
},
["Place Crystal [DNT]"] = {
419414,
},
["Cast on Ember [DNT]"] = {
419415,
},
["[DNT]Kill Credit Vyranoth Appear"] = {
419418,
},
["Plant Seeds - Firehawk Intercept [DNT]"] = {
419426,
},
["炽火回击"] = {
419429,
420337,
420420,
},
["[DNT]Lethka Leaves"] = {
419431,
},
["熔岩洗礼"] = {
419436,
},
["[DNT]Buri Flies Away to RTC"] = {
419438,
},
["Move Crystal [DNT]"] = {
419443,
},
["火炬烘烤"] = {
419452,
},
["直面奥丁"] = {
419454,
419887,
},
["Trigger Spell and Cancel Auras, conditioned [DNT]"] = {
419456,
424358,
},
["血肉烙毁"] = {
419457,
419465,
419468,
419469,
},
["梦涌凝珠"] = {
419459,
430264,
},
["Option 1 [DNT]"] = {
419463,
},
["Option 2 [DNT]"] = {
419464,
},
["Option 3 [DNT]"] = {
419466,
},
["恶魔回击"] = {
419473,
},
["Ping Fyrakk [DNT]"] = {
419474,
},
["Dragon Breath at Gardener [DNT]"] = {
419484,
},
["自然壁垒"] = {
420953,
},
["[DNT] Play Scene 02"] = {
419495,
},
["[DNT] Play Scene 03"] = {
419497,
},
["Ping Gardener - Firehawk Version [DNT]"] = {
419501,
},
["暗影国度简介"] = {
419518,
1217640,
},
["巨龙时代简介"] = {
419519,
1217642,
},
["[DNT] Done"] = {
419522,
444463,
},
["净化缠结"] = {
419537,
419538,
419559,
419561,
},
["梦涌棘篷"] = {
419530,
419535,
419563,
},
["[DNT]Vyranoth Breadcrumb Exit"] = {
419531,
},
["无尽之茗的滋味"] = {
419536,
},
["[DNT]Ping Vyranoth to Appear"] = {
419541,
},
["[DNT]Trash the Camp Kill Credit Spell Game Object"] = {
419545,
},
["Create Melly's Metronographer+++ item [DNT]"] = {
419551,
},
["[DNT]Boss Battle Ping Vyranoth Leave"] = {
419553,
},
["[DNT]Flame Prison Kill Credit"] = {
419556,
},
["Remove Melly's Metronographer+++ item [DNT]"] = {
419557,
},
["小猫咪！"] = {
419560,
419562,
},
["Smithing Aura [DNT]"] = {
419564,
1214770,
},
["新增通告"] = {
419568,
419592,
427149,
},
["Bartender Blob visual aura [DNT]"] = {
419570,
},
["水壶"] = {
419583,
419662,
419698,
419699,
419819,
},
["[DNT] Research Familiar - Missile Test"] = {
419585,
},
["Conversation Trigger"] = {
419593,
},
["[DNT] Summon Whelp"] = {
419597,
419605,
419613,
419620,
419622,
},
["[DNT] Maintain Summon Whelp"] = {
419598,
419606,
419614,
419621,
419623,
},
["召唤火山"] = {
419601,
},
["狂战士手铠"] = {
419607,
},
["[DNT] Generic: Blocker Aura"] = {
419608,
1226264,
},
["[DNT] Generic: Blocker Aura Cancel"] = {
419610,
},
["[DNT]Friendly Check for Betrayal"] = {
419619,
},
["[DNT] Show Energy UI"] = {
419628,
},
["[DNT] Fire + Smoke Ground Pattern - Cosmetic Channel"] = {
419635,
},
["[DNT] Soulstone One Cooldown"] = {
419641,
},
["[DNT]Ping Suzska Return to Buri"] = {
419644,
},
["[DNT]Remove Peace Phase Aura"] = {
419645,
},
["虚空射线引导"] = {
419646,
},
["Kill Credit - Small [DNT]"] = {
419650,
433414,
},
["Kill Credit - Big [DNT]"] = {
419651,
},
["旧版血色修道院"] = {
419654,
},
["[DNT] Soulstone Three  Cooldown"] = {
419655,
},
["血色十字军钥匙"] = {
419657,
},
["燃烧重殴"] = {
419659,
},
["火花风暴"] = {
419668,
},
["平地起高楼"] = {
419674,
419701,
419706,
419707,
419708,
419842,
419861,
420180,
1256567,
1256568,
1256569,
1256570,
1256571,
1256578,
1256582,
1256583,
},
["[DNT] Inside Light"] = {
419676,
},
["神奇人偶"] = {
419682,
419683,
},
["震波炸弹"] = {
419686,
419689,
419690,
419692,
419694,
1256550,
1256551,
1256552,
1256554,
},
["Attune Teleporter [DNT]"] = {
419687,
},
["[DNT] Gear Checker"] = {
419691,
},
["齿轮"] = {
419696,
419717,
},
["头部"] = {
419700,
419711,
419735,
419756,
420019,
420041,
420043,
420045,
},
["威拉诺兹变形"] = {
419703,
419705,
419712,
419713,
},
["召唤布隆戈炸弹"] = {
419714,
419721,
},
["雄踞高地"] = {
419715,
465420,
1256574,
},
["套装：被遗忘者勇士的额外盛装"] = {
419716,
},
["Scene Cleanup [DNT]"] = {
419718,
},
["Unpause and Cleanup [DNT]"] = {
419719,
},
["时光传送至暗夜要塞"] = {
419720,
},
["离开暗夜要塞场景"] = {
419725,
},
["Default Stance"] = {
419729,
},
["水禽戏法"] = {
419730,
1257208,
1257777,
},
["完成暗夜要塞场景"] = {
419733,
},
["萨莱因护符"] = {
419738,
},
["神秘巨蕉"] = {
419741,
419831,
},
["蒸汽谜云"] = {
419821,
},
["[DNT] Cosmetic Visuals"] = {
419745,
1257186,
},
["加速前进"] = {
419748,
},
["次元畸体"] = {
419751,
419993,
419994,
419999,
420192,
},
["调和弹药"] = {
419755,
},
["努欧信号"] = {
419757,
},
["肩部"] = {
419762,
419764,
419766,
419767,
420063,
420064,
420065,
420066,
},
["蕉皮屏障"] = {
419763,
},
["[DNT] Soulstone Focus Cosmetic"] = {
419765,
},
["胸部"] = {
419778,
419781,
419783,
419784,
420068,
420069,
420070,
420071,
},
["[DNT] Buff 1 - Add 10"] = {
419779,
},
["[DNT] Buff 1 - Add 50"] = {
419780,
},
["[DNT] Buff 1 - Add 100"] = {
419782,
},
["[DNT] Kill Cultist Cosmetic"] = {
419785,
},
["红龙弹药"] = {
419788,
},
["[DNT]Big Banana Missile"] = {
419799,
419801,
419814,
},
["Mark Elemental with Frost [DNT]"] = {
419802,
},
["合不合适！"] = {
419806,
420177,
},
["[DNT]Big Banana Missile Target Stalker"] = {
419808,
},
["套装：永恒助祭的魔装"] = {
421485,
421486,
421487,
},
["Ping Vyranoth [DNT]"] = {
419825,
},
["Vyranoth Breath at Elemental [DNT]"] = {
419827,
},
["Vyranoth Ping Elemental [DNT]"] = {
419828,
},
["[DNT] Give 1 Stack"] = {
419837,
},
["[DNT] Give 15 Stacks"] = {
419838,
},
["我砸！"] = {
419840,
419841,
},
["黑龙弹药"] = {
419845,
},
["青铜龙弹药"] = {
419850,
},
["注能射击：基础"] = {
419853,
},
["[DNT] Moon Pool"] = {
419854,
},
["果汁饮料"] = {
419855,
},
["传送炸弹"] = {
419862,
419864,
},
["修理铲子"] = {
419869,
},
["闪电疾冲"] = {
419870,
461590,
},
["插下铲子"] = {
419874,
},
["青铜龙回响光环"] = {
419878,
},
["注能射击"] = {
419883,
},
["[DNT] Smoldering Bulb Visual"] = {
419884,
},
["热熔炸弹"] = {
419885,
419901,
},
["[DNT] Extingiushed Bulb Visual"] = {
419886,
},
["香蕉皮"] = {
419893,
419896,
419898,
419899,
},
["[DNT] Update Interactions - Bulb"] = {
419904,
},
["回归玩家"] = {
419907,
},
["我转！"] = {
419908,
419927,
},
["[DNT] Summon Rocks"] = {
419909,
419910,
419915,
},
["携带巨石碎片"] = {
419914,
},
["回归玩家（短暂）"] = {
419916,
},
["投掷巨石碎片"] = {
419918,
},
["[DNT] Destroy Soulstone"] = {
419922,
},
["打断行动"] = {
419925,
},
["[DNT] Time Rift Body Catcher Perimeter Area Trigger Visual"] = {
419932,
},
["[DNT] Chronoforged Hammer Ironus"] = {
419933,
},
["前往提尔要塞"] = {
419937,
},
["[DNT] Despawn Boulders"] = {
419939,
},
["掠翼挥斩"] = {
419952,
},
["书籍分类"] = {
419958,
419961,
419963,
419968,
},
["Frozen [DNT]"] = {
419965,
},
["空投补给"] = {
419981,
419987,
419990,
420011,
420012,
420111,
1256643,
1256644,
1256645,
1256646,
1256647,
1256671,
},
["热舞炸弹"] = {
419992,
419995,
419996,
1256658,
1256660,
1256661,
},
["粘度"] = {
420001,
},
["叛逆劫掠者"] = {
420008,
1256544,
},
["Kill Credit for Optional Item Use [DNT] - UNUSED"] = {
420014,
},
["咕嘟罐"] = {
420017,
420018,
1256656,
1256657,
},
["[DNT] Time Rifts Complete Cooldown Aura"] = {
420021,
},
["四联火箭"] = {
420023,
420024,
420025,
1256652,
1256653,
1256654,
},
["有桶在身"] = {
420026,
},
["召唤群蛛"] = {
420028,
},
["[DNT] Begin Scenario"] = {
420031,
},
["香蕉猛捶"] = {
420033,
},
["装备菲莱拉兹"] = {
420036,
},
["穿林辟荫"] = {
420038,
},
["嘎肯之怒"] = {
420039,
420093,
1257207,
1257212,
},
["将桶装满"] = {
420048,
},
["塞纳里奥药膏"] = {
420050,
},
["装桶"] = {
420052,
},
["影像消失"] = {
420053,
},
["鲜血喷射"] = {
465856,
465859,
},
["Checkpoint 1 Aura [DNT]"] = {
420076,
},
["征服勋章"] = {
420078,
432160,
455075,
471865,
1263647,
1317434,
},
["Checkpoint 2 Aura [DNT]"] = {
420080,
},
["Checkpoint 3 Aura [DNT]"] = {
420081,
},
["Checkpoint 4 Aura [DNT]"] = {
420082,
},
["动画替换"] = {
420089,
},
["寻找迷时的自己"] = {
420098,
},
["半塑之梦"] = {
420105,
},
["扔出衣服！"] = {
420116,
420172,
420173,
},
["传播知识"] = {
420118,
420325,
420327,
},
["接二黏三"] = {
420175,
},
["[DNT] Chest Cosmetic"] = {
420126,
},
["[DNT]Ping Vyranoth to leave Defector Camp"] = {
420127,
},
["灌溉植物"] = {
420134,
420151,
420153,
},
["递送午餐"] = {
420135,
420140,
435801,
},
["普通石头"] = {
420137,
},
["午餐速递！"] = {
420139,
420272,
},
["在考古学上有重要价值的岩石"] = {
420143,
},
["碎片集齐"] = {
420155,
},
["DNT]Remove Override Spel Aura Barrier"] = {
420156,
},
["变形追踪者"] = {
420160,
1261167,
},
["[DNT]Vapor Lord Power Bar"] = {
420161,
},
["浪涌波流"] = {
420163,
420270,
},
["Throw Rock [DNT]"] = {
420168,
},
["[DNT] 弗林的手枪"] = {
420178,
},
["不稳定的发明"] = {
420185,
420186,
},
["寄生魔"] = {
420188,
420190,
},
["敌对"] = {
420193,
},
["[DNT] Hallowed Darkness Cosmetic"] = {
420194,
},
["[DNT] Despawn"] = {
420199,
1216640,
1224565,
1259807,
1267042,
},
["[DNT] Spawn Script"] = {
420200,
},
["寄生魔显现"] = {
420201,
},
["召唤倒计时"] = {
420204,
},
["自尽"] = {
420210,
},
["[DNT] Hallow - Phase Check - Foci One"] = {
420214,
},
["[DNT] Secret Complete"] = {
470796,
471715,
},
["阳焰术"] = {
420238,
428673,
},
["蜡烛"] = {
420243,
420246,
420408,
426082,
426824,
428620,
428626,
431086,
431090,
431094,
431096,
431097,
431098,
431108,
431110,
431219,
431221,
431223,
431225,
431227,
431229,
431231,
431233,
},
["悲鸣收割"] = {
420251,
},
["享用午餐"] = {
420255,
},
["午餐已毕"] = {
420261,
},
["空碗"] = {
420264,
},
["Throw Food [DNT]"] = {
420265,
420278,
},
["非自然孵化"] = {
420569,
},
["放下空碗"] = {
420268,
424547,
},
["提尔复原"] = {
420269,
},
["[TAC]"] = {
420271,
},
["[DNT] Cancel Auras/Summons"] = {
420273,
},
["萨满祭司被动"] = {
420276,
},
["[DNT] Bee Haw"] = {
420280,
420909,
},
["骑乘桦棘"] = {
420294,
},
["切削风涌"] = {
420292,
},
["[DNT] Otter Familiar - Split Up"] = {
420302,
420303,
420304,
},
["Conversation Arrival Delay [DNT]"] = {
420317,
},
["Push conversation [DNT]"] = {
420318,
430690,
1256796,
1262275,
1262276,
1284611,
1284612,
},
["[DNT] Hallow - Phase Check - Foci Three"] = {
420319,
},
["扩散肥料"] = {
420324,
420328,
},
["滴垂烬火"] = {
420326,
420331,
},
["[DNT] Plant Jokes - Set 1 - Random"] = {
420333,
},
["周期性刷新敌人"] = {
420338,
},
["[DNT] Tossing pineshrew"] = {
420341,
},
["[DNT] Summon Pineshrew"] = {
420344,
},
["[DNT] Kill Credit Impact"] = {
420345,
},
["铜须风范"] = {
420349,
},
["[DNT] Kill Cultist"] = {
420354,
},
["燥热的岩翼蝠"] = {
420356,
},
["[DNT] Summon Daughter"] = {
420364,
420523,
},
["腐蚀回收"] = {
420374,
420376,
421361,
},
["Blackened Bulb Visual"] = {
420375,
},
["橡实弹幕"] = {
420377,
},
["Placeholder Advert"] = {
420383,
},
["[DNT] Hide World Effect"] = {
420384,
},
["[DNT] Summon Timeway Bunny"] = {
420386,
},
["[DNT] Timeway Bunny Time Tracker"] = {
420387,
},
["冰球"] = {
420388,
420390,
420392,
420393,
420414,
420423,
},
["Raging Inferno Max A FX Test"] = {
420394,
},
["[DNT] Spreading Knowledge - Cancel"] = {
420396,
420400,
},
["[ETE]"] = {
420402,
},
["焦尾碾压"] = {
420410,
420411,
420412,
420421,
420424,
420425,
421356,
421359,
421684,
},
["Max A Fx Test Raging Inferno Halp"] = {
420416,
},
["桦棘"] = {
420441,
426403,
},
["冰川飞流"] = {
420442,
},
["[DNT] 10.2.0 Mount Unlock - Stage 1 -> Stage 2 Tracking Quest Timer (SMART)"] = {
420447,
},
["冰棱崩落"] = {
420468,
},
["荆棘猛击"] = {
420475,
420827,
422347,
422367,
422369,
},
["讳语诅咒"] = {
420488,
},
["10.2.0 Mount Unlock - Dewy Sapling Cosmetic - Stage 3+"] = {
420491,
},
["生成无悯者"] = {
420494,
},
["保护德鲁伊"] = {
420496,
},
["古树践踏"] = {
420500,
},
["被气泡包裹"] = {
420503,
424675,
430912,
},
["伐采"] = {
420504,
},
["Area Trigger Visual [DNT]"] = {
420505,
453107,
},
["守备要地"] = {
420508,
},
["充盈炽燃"] = {
420509,
459938,
},
["融入绿意"] = {
420511,
},
["保护古树"] = {
420513,
},
["[DNT]Cancel Going Green"] = {
420515,
},
["Attacker Ping [DNT]"] = {
420516,
},
["[DNT] Maintain Summon Daughter"] = {
420522,
423542,
},
["可靠的皮鞭"] = {
420530,
421285,
450443,
},
["攻击瘤根"] = {
420534,
},
["灼烧追击"] = {
420544,
420545,
420546,
420548,
420549,
424353,
},
["繁花盛绽"] = {
422615,
422819,
428112,
429087,
429127,
429150,
430525,
},
["攻击云歌"] = {
420559,
},
["攻击古枝"] = {
420560,
},
["[DNT] Override Button"] = {
420562,
431694,
433685,
436795,
454571,
455217,
455372,
1235488,
1240538,
},
["[DNT] Collect Essence"] = {
420565,
},
["[DNT] Give 100 Stacks"] = {
420566,
},
["[DNT] Growth Beam on Soil"] = {
420567,
},
["[DNT] Shield Break"] = {
420568,
},
["雅瑟拉充能"] = {
420573,
},
["雅瑟拉初始能量"] = {
420574,
461582,
},
["培植毁灭"] = {
420580,
421013,
421090,
422366,
422370,
426623,
426652,
427005,
},
["[DNT] 10.2.0 Mount Unlock - Druidic Totem - Create Area Trigger"] = {
420582,
},
["成为德鲁伊图腾的目标"] = {
420587,
},
["德鲁伊图腾汲取飞弹"] = {
420591,
424761,
},
["[DNT] Druid Totem Energy Release 1. Periodic Trigger"] = {
420614,
},
["熵能盲目"] = {
420615,
},
["净化齐射"] = {
421380,
434854,
434855,
452552,
},
["翡翠拖拽"] = {
420617,
425413,
},
["[DNT] 10.2.0 Mount Unlock - Q3 Complete - Play Scene"] = {
420621,
},
["[DNT] 10.2.0 Mount Unlock - Q3 Complete - Scene Complete (SMART)"] = {
420622,
},
["鳞片充能者"] = {
420624,
},
["菜单精良 K"] = {
420627,
},
["菜单史诗 K"] = {
420628,
},
["菜单普通 K"] = {
420629,
},
["清理 K"] = {
420631,
432379,
},
["[DNT] Time Rift Boss Kill Credit to Taplist"] = {
420632,
420635,
},
["[DNT] Time Rift Boss Kill Credit Cast Self"] = {
420633,
420634,
420636,
420637,
420638,
420639,
420640,
},
["隐藏 L 取消"] = {
420641,
},
["锁定 L"] = {
420642,
},
["锁定 K"] = {
420643,
},
["Firehawk Breath [DNT]"] = {
420647,
},
["潜行者药水"] = {
420653,
},
["[DNT]  Prologue Skip Prompt"] = {
420654,
},
["Trigger Treasure check"] = {
420658,
},
["诡谀铸模"] = {
420677,
426011,
},
["剧毒之花"] = {
422130,
426402,
},
["连绵织纹"] = {
420672,
420846,
420849,
421473,
422413,
425337,
428465,
428786,
428929,
428936,
},
["劲吹旋风"] = {
420680,
},
["锄头飞掷"] = {
420695,
421037,
421042,
421043,
421046,
},
["熵能化形"] = {
420698,
},
["10.2.0 Mount Unlock - Dewy Sapling Cosmetic - Stage 2"] = {
420699,
},
["离开地下堡"] = {
420703,
420706,
},
["[DNT] Conversation: Cancel All"] = {
420705,
},
["[DNT] 10.2.0 Mount Unlock - Stage 2 -> Stage 3 Tracking Quest Timer (SMART)"] = {
420707,
},
["[DNT] 10.2.0 Mount Unlock - Stage 3->4 Tracking Quest Timer"] = {
420717,
},
["[DNT] 10.2.0 Mount Unlock - Q3 Scene Watch Complete"] = {
420720,
},
["[DNT] Teleport Near Horseman"] = {
420723,
420730,
},
["焰生影，影燃焰"] = {
420724,
},
["无宁折磨"] = {
420726,
},
["魔荚长矛"] = {
420727,
422631,
},
["噬灭烈焰"] = {
420731,
1294742,
1305399,
1305421,
},
["无熄焚火"] = {
420734,
},
["[DNT] Teleport Near Suzannah"] = {
420735,
420736,
},
["不稳定电荷"] = {
464978,
},
["[DNT] Thomas Spawn-In Visual"] = {
420741,
},
["Summon Shandris"] = {
420747,
420748,
},
["[DNT] Summon Pet"] = {
420756,
427049,
427164,
427166,
},
["清理 L"] = {
420757,
432381,
},
["菜单普通 L"] = {
420763,
},
["菜单史诗 L"] = {
420764,
},
["菜单精良 L"] = {
420765,
},
["地下堡入口"] = {
420779,
},
["抵达地下堡"] = {
420780,
},
["撼动打击"] = {
420797,
},
["Scenario Ready Prompt (DNT)"] = {
420800,
420801,
},
["Delves Arrival Debug"] = {
420809,
},
["重获力量"] = {
420812,
},
["死亡之翼的影响"] = {
420821,
},
["建造窗口：设置爱德华德的笔记"] = {
420824,
},
["群聚盟友"] = {
420826,
420837,
420838,
420842,
420852,
},
["树拳重击"] = {
420828,
424937,
},
["盘曲烈焰"] = {
420833,
421207,
421264,
421269,
421284,
421286,
421441,
421443,
422105,
423148,
424342,
424361,
424362,
424363,
424364,
},
["[DNT] Push Ash's Recipe Book to Player"] = {
420835,
},
["Change Creature Display [DNT]"] = {
420839,
466139,
},
["生成精灵龙"] = {
420841,
},
["[DNT] Despawn Events"] = {
420844,
},
["洞察视线"] = {
421141,
},
["无明异变"] = {
447485,
447545,
456836,
},
["召唤寐枭"] = {
420851,
},
["Extra Action Button [DNT]"] = {
420865,
438579,
468747,
1246108,
1264206,
1265525,
1266484,
1279229,
1286481,
},
["Alexstrasza Dragon Breath [DNT]"] = {
420869,
},
["Play Scene FBB [DNT]"] = {
420870,
},
["Cleanup After Cutscene FBB [DNT]"] = {
420871,
},
["树人畏缩"] = {
420874,
},
["Summon Lilian"] = {
420880,
420887,
421845,
421846,
},
["昏沉重击"] = {
420895,
},
["[DNT] Hide Suzannah and Thomas"] = {
420897,
},
["[DNT] Whelp Racing Tracking Aura"] = {
420905,
},
["翠绿之雨"] = {
420907,
422597,
},
["[DNT] Hold Your Horses"] = {
420916,
},
["粉碎爆发"] = {
420925,
422752,
},
["[DNT] Prevent Soulstone Interaction"] = {
420927,
420928,
},
["火焰之地洪焰"] = {
420930,
420933,
420934,
421047,
421049,
421142,
422096,
},
["蜡块"] = {
420932,
},
["[DNT] Nymue Effects"] = {
420936,
},
["无情枪岚"] = {
420937,
421189,
421190,
},
["[DNT] Cancel Summon Daughter"] = {
420943,
423541,
},
["轰雷冲击"] = {
420966,
},
["涌动增生"] = {
420977,
423858,
424481,
424598,
429829,
429983,
430099,
430102,
430284,
},
["[DNT] Spawn Fearful Shade"] = {
420972,
420973,
},
["[DNT] Hallow - Phase Check - Fearful Crusader"] = {
420974,
},
["[DNT] Wisp Visibility"] = {
420980,
},
["In Tunnel [DNT]"] = {
420981,
},
["[DNT] Spawn Deception Shade"] = {
420982,
420983,
},
["[DNT] Hallow - Phase Check - Dathrohan"] = {
420984,
},
["[DNT] Spawn Guilt Shade"] = {
420985,
420987,
},
["[DNT] Hallow - Phase Check - Suzannah"] = {
420986,
},
["[DNT] 10.2 Legendary - Push Quest Starter"] = {
420991,
},
["[DNT] Summon Snaggle 1"] = {
420992,
},
["Ping Bunny [DNT]"] = {
420995,
422399,
424386,
},
["建造窗口：爱德华德的笔记续"] = {
420996,
420997,
421034,
421362,
421363,
421422,
421709,
},
["Exit Scenario [DNT]"] = {
420999,
427334,
},
["Flames [DNT]"] = {
421000,
421002,
421004,
},
["Flag Breadcrumb [DNT]"] = {
421003,
},
["雷霆盛怒"] = {
421902,
},
["苦痛锋爪"] = {
421020,
421021,
421022,
},
["[DNT] Smoldering Bulb Cosmetic Visual"] = {
421025,
},
["推桶"] = {
421028,
},
["精龙之曲"] = {
421029,
421031,
421236,
421252,
421261,
423036,
426956,
427097,
427098,
},
["桶已装满"] = {
421033,
},
["引导自然射线"] = {
421035,
},
["[DNT] Fill the Bucket - Aura"] = {
421036,
},
["失去控制"] = {
421039,
421040,
},
["剥裂焦炭"] = {
421045,
421350,
426287,
},
["[DNT] Summon Podling"] = {
421056,
},
["BCT Fire [DNT]"] = {
421066,
},
["[DNT] Kill Credit: Alexstrasza Nozdormu and Tyr"] = {
421074,
},
["[DNT] Summon Snaggle 2"] = {
421075,
},
["[DNT] Summon Snaggle 3"] = {
421076,
},
["[DNT] Dryad Daughter Spawn"] = {
421077,
},
["[DNT] Picked"] = {
421083,
421086,
421087,
},
["召唤泰坦圆盘"] = {
421101,
},
["[DNT] Kill Credit: Depart for HQ"] = {
421102,
},
["Drew Test Trigger"] = {
421105,
421106,
},
["艾瑞达神器寻回"] = {
421107,
},
["[DNT] Kill Credit: Speak to Tyr"] = {
421111,
421313,
},
["Ping Elemental for VO [DNT]"] = {
421112,
},
["Figurine Color (DNT)"] = {
421128,
},
["[DNT] Channeling"] = {
421131,
421143,
421171,
},
["触发（攻击）"] = {
421133,
},
["[DND] Proc (Kill)"] = {
421134,
},
["[DND] Transmurked"] = {
421135,
},
["[DND] Proc Kill VFX"] = {
421137,
},
["幻变"] = {
421158,
425176,
},
["[DNT] Kill Credit: Speak to Travard"] = {
421160,
},
["[DND] Face 01"] = {
421161,
},
["[DND] Face 02"] = {
421165,
},
["[DND] Eye 01"] = {
421167,
},
["菜单精良 M"] = {
421168,
},
["菜单史诗 M"] = {
421169,
},
["菜单普通 M"] = {
421170,
},
["[DND] Eye 02"] = {
421172,
},
["[DND] Head 01"] = {
421174,
},
["蔓生泡粟花"] = {
421176,
},
["[DND] Accessory Selector"] = {
421178,
},
["干燥法术"] = {
421182,
},
["清理 M"] = {
421186,
432382,
},
["锁定 M"] = {
421187,
},
["隐藏 M 取消"] = {
421193,
},
["[DND] Head 02"] = {
421196,
},
["[DND] Head 03"] = {
421199,
},
["[DND] Head 04"] = {
421200,
},
["[DND] Head 05"] = {
421201,
},
["[DND] Head 06"] = {
421202,
},
["[DND] Head 07"] = {
421203,
},
["[DND] Head 08"] = {
421208,
},
["[DND] Head 09"] = {
421209,
},
["[DNT] Surging Bloom"] = {
421210,
},
["[DND] Head 10"] = {
421211,
},
["[DND] Head 11"] = {
421212,
},
["[DND] Head 12"] = {
421214,
},
["[DND] Head 13"] = {
421215,
},
["做梦"] = {
421216,
427287,
429721,
1262428,
},
["[DNT] Summon Clone"] = {
421217,
427302,
429720,
448595,
},
["[DNT] RC Mirror"] = {
421219,
427308,
429719,
448596,
1243498,
},
["Backup Krokuun Teleport [DNT]"] = {
421220,
},
["[DNT] Bubble Target Aura"] = {
421222,
},
["Fiery Ancient - Test Create Root"] = {
421223,
},
["蔓生霍亨布墨花"] = {
421224,
},
["蔓生虎耳草"] = {
421226,
},
["蔓生歪扭树皮"] = {
421227,
},
["竞速光环"] = {
421230,
},
["Valunei Letter Quest Push [DNT]"] = {
421231,
},
["放置护理包"] = {
421234,
},
["赛道选手"] = {
421235,
},
["[DNT] Update Interactions"] = {
421238,
421270,
421730,
421742,
421743,
421786,
421802,
421822,
421824,
421874,
421895,
422317,
423589,
424244,
424245,
424246,
458742,
1320809,
},
["赛道追踪器"] = {
421240,
},
["[DND] Head 14"] = {
421243,
},
["活化宁铁矿脉"] = {
421244,
},
["[DND] Head 15"] = {
421246,
},
["活化龙银矿脉"] = {
421247,
},
["[DND] Back 01"] = {
421253,
},
["[DND] Back 02"] = {
421257,
},
["[DND] Back 03"] = {
421258,
},
["[DND] Eye 06"] = {
421259,
},
["[DNT]Clues Kill Credit"] = {
421263,
},
["[DND] Eye 07"] = {
421265,
},
["[DND] Eye 08"] = {
421266,
},
["[DND] Back 04"] = {
421267,
},
["[DND] Back 05"] = {
421272,
},
["[DND] Back 06"] = {
421273,
},
["暗焰之锄"] = {
422648,
},
["[DND] Eye 12"] = {
421275,
},
["停止追踪爆燃之地"] = {
421278,
},
["[DND] Eye 13"] = {
421287,
},
["[DND] Eye 14"] = {
421288,
},
["Cancel Scene [DNT]"] = {
421290,
1221431,
1266121,
},
["Scene Credit [DNT]"] = {
421291,
426324,
433275,
433527,
440711,
460652,
463951,
471032,
1224984,
1266498,
},
["林莽进迫"] = {
421337,
},
["[DND] Face 03"] = {
421293,
},
["[DND] Face 04"] = {
421294,
},
["[DND] Face 05"] = {
421296,
},
["[DND] Face 06"] = {
421297,
},
["[DND] Face 07"] = {
421301,
},
["[DND] Face 08"] = {
421307,
},
["[DND] Face 09"] = {
421308,
},
["Excavate Dragon Bones [DNT]"] = {
421309,
},
["焖焰爆燃"] = {
421318,
},
["灰烬焦土"] = {
421319,
421320,
421834,
423690,
423691,
},
["灰烬呼唤"] = {
421325,
421950,
421951,
422461,
},
["左侧"] = {
421330,
},
["右侧"] = {
421331,
},
["唤醒军武"] = {
421340,
421341,
},
["诅咒烙印"] = {
421343,
421429,
422048,
427969,
},
["Channeling Fire Missiles - Pylon 1 [ DNT]"] = {
421345,
},
["Destroy Communicator [DNT]"] = {
421349,
421353,
},
["[DNT] Check for Dragon"] = {
421358,
},
["时锢装饰"] = {
421364,
},
["Channeling Fire Missiles - Pylon 2 [ DNT]"] = {
421365,
},
["Channeling Fire Missiles - Master [ DNT]"] = {
421366,
},
["抽丝断命"] = {
428623,
428625,
429655,
},
["奥丹姆遗物"] = {
421376,
461281,
464802,
},
["三十码长绳"] = {
421378,
423419,
},
["Channeling Fire Missiles - Pylon 3 [ DNT]"] = {
421379,
},
["布莱恩的宝贝蛋"] = {
421382,
432647,
432648,
433907,
},
["灵猴绳索"] = {
421387,
433402,
463413,
},
["应急物资"] = {
421395,
432514,
432515,
433622,
433991,
464136,
},
["鹫士的战斗缰绳"] = {
421397,
433428,
},
["Primalist Attack [DNT]"] = {
421413,
},
["收集果实"] = {
421414,
},
["Primalist Pyremancer Attack [DNT]"] = {
421417,
421418,
},
["怒放"] = {
421419,
429673,
},
["Fel Beam [DNT]"] = {
421435,
},
["就绪2h"] = {
421444,
},
["Fel Smoke [DNT]"] = {
421445,
},
["米露恩的祝福"] = {
421446,
},
["焰印加身"] = {
421454,
},
["伊瑟拉陨落的回忆"] = {
421457,
},
["拒绝赐福的回忆"] = {
421458,
},
["痛苦之界的回忆"] = {
421459,
},
["邦桑迪的契约的回忆"] = {
421460,
},
["灰烬包裹"] = {
426739,
426743,
426746,
426777,
426781,
427529,
427530,
427531,
427535,
427536,
427538,
427539,
427541,
427542,
427543,
},
["雷文德斯的回忆"] = {
421464,
},
["炽蓝仙野的回忆"] = {
421465,
},
["莱萨杰丝和阿莱克丝塔萨的回忆"] = {
421466,
},
["离岛奥秘的回忆"] = {
421468,
},
["Channeling Fire Missiles - Generic Pylon [ DNT]"] = {
421471,
},
["屏障之花"] = {
421474,
429762,
},
["几率召唤"] = {
421481,
421578,
},
["扰乱的幻影"] = {
421482,
433033,
},
["[DNT] Quest Complete: Send Letter"] = {
421483,
},
["工作"] = {
421496,
421499,
425779,
1286545,
1303769,
},
["[DNT]RTC Kill Credit"] = {
421503,
465548,
},
["绳子附着"] = {
421509,
421523,
421524,
421529,
421530,
421531,
421533,
},
["取消拉绳子 A"] = {
421511,
},
["拉绳子 A"] = {
421512,
},
["[DNT] Triflesnatcher's Bounty"] = {
421519,
421559,
421574,
421620,
},
["拉绳子 B"] = {
421520,
},
["取消拉绳子"] = {
421521,
},
["闷燃之地"] = {
421527,
},
["[DNT] Kill Credit: Area Trigger Entered"] = {
421534,
},
["[DNT] Kill Credit: RTC Viewed"] = {
421536,
},
["拉绳子 C"] = {
421542,
},
["拉绳子 D"] = {
421546,
},
["拉绳子 E"] = {
421547,
},
["拉绳子 F"] = {
421548,
},
["[DNT] Area Trigger: Stand Here"] = {
421552,
},
["梦境聚合"] = {
421562,
},
["拜荒者传送门"] = {
421571,
},
["[DNT] Finale: Ceremony Witnessed"] = {
421576,
},
["On Proc - Trigger Emote by SD0"] = {
421595,
},
["一瓶月井之水"] = {
421601,
422283,
422299,
422315,
},
["白热缠斗参与"] = {
421604,
},
["白热缠斗获胜"] = {
421605,
},
["火山喷吐"] = {
421614,
421615,
421616,
421847,
421848,
421849,
},
["点芯弹幕"] = {
421631,
422759,
},
["采集草药……？"] = {
421632,
421818,
422040,
422042,
422043,
422044,
422045,
422046,
},
["[DNT]Frost Ground State"] = {
421634,
},
["卡利姆多杯"] = {
421640,
},
["余烬之痕印记"] = {
421643,
},
["被诅咒的蜡油"] = {
422079,
422087,
422088,
},
["帽子WD"] = {
421649,
},
["帽子VD"] = {
421650,
},
["帽子PD"] = {
421651,
},
["帽子SD"] = {
421652,
},
["猛烈啸风"] = {
421654,
},
["庞然紊乱"] = {
421655,
},
["灼烧创伤"] = {
421656,
},
["使节的供品"] = {
421658,
421660,
},
["Not in Use [DNT]"] = {
421663,
},
["诱引烛焰"] = {
421664,
421842,
421844,
422162,
422163,
423039,
},
["穿岩凿"] = {
421665,
422245,
422246,
},
["考古学家的太阳帽"] = {
421670,
421673,
},
["炎蛇怒焰"] = {
421672,
},
["燃火脊椎"] = {
421675,
},
["放置圆盘"] = {
421677,
},
["梦涌塑形"] = {
421679,
},
["建造窗口：便携式聚会点心盘"] = {
421681,
},
["[DNT] Dummy Nuke"] = {
421682,
458682,
},
["[DNT] World Quest Unlock"] = {
421687,
},
["[DNT] \"The Voice of Thunder\" Backup Credit"] = {
421690,
},
["协同精神"] = {
421691,
},
["掠袭成性"] = {
421693,
422137,
430664,
},
["[DNT]AdvFlyFlapForward"] = {
421700,
},
["炎蛇之怒"] = {
421703,
},
["翡翠议会"] = {
421713,
421748,
},
["阿梅达希尔火光冲天"] = {
421741,
429872,
},
["分析圆盘"] = {
421750,
},
["[DNT] Adamanthia Defeated"] = {
421751,
},
["[DNT] 10.2.5 AA - Traitor's Rest - Cancel Analysis"] = {
421768,
},
["Dummy Ping [DNT]"] = {
421769,
433147,
433235,
464855,
465287,
465351,
466682,
1224568,
1227141,
1246716,
1256740,
1281435,
},
["最近受过照料"] = {
421771,
},
["烁光喷吐"] = {
421777,
},
["神灵随行"] = {
421781,
},
["土灵语"] = {
421782,
},
["癫狂兽物"] = {
421784,
},
["暗影烈焰征服"] = {
425257,
},
["安全地带"] = {
421791,
},
["[DNT] Combat: In Combat"] = {
421804,
},
["与露可同行"] = {
421812,
431852,
432568,
432642,
432643,
432829,
432830,
432831,
432835,
447265,
447457,
},
["[DNT]Defector Camp Ping Vyranoth and Buri"] = {
421813,
},
["水流波"] = {
421814,
},
["过热！"] = {
421819,
},
["灌木丛"] = {
421837,
421877,
},
["涌动盛放"] = {
421838,
},
["刨根痛楚"] = {
421840,
425083,
},
["极速冲锋"] = {
421851,
421852,
},
["[DNT] Flame Teleport"] = {
421853,
},
["白热缠斗 - 紫色队伍"] = {
421854,
},
["白热缠斗 - 金色队伍"] = {
421855,
},
["[测试]守护者召唤解散"] = {
421856,
},
["燃火精华"] = {
421858,
421859,
},
["前往邦巴拉"] = {
421861,
},
["[DNT]Buri and Vyranoth End of Convo Trigger"] = {
421866,
},
["Overgrown Bubble Poppy Visual"] = {
421868,
},
["白热缠斗 - 开始机制"] = {
421872,
},
["驱“烛”外敌"] = {
421875,
425348,
425349,
425350,
425352,
425354,
425355,
425356,
445629,
},
["Nightmare [DNT]"] = {
421878,
},
["Cancel Cast on Rider [DNT]"] = {
421880,
},
["Crystal Spawns [DNT]"] = {
421881,
},
["Crystal Despawns [DNT]"] = {
421882,
},
["翡翠强风"] = {
421884,
426511,
},
["冒泡之泉"] = {
421888,
421893,
421897,
},
["Hand Fel [DNT]"] = {
421890,
},
["烈焰痼疾"] = {
421898,
421956,
421962,
425366,
425506,
427163,
429982,
},
["前往祖尔格拉布"] = {
421900,
},
["[DNT]Wake Furbolg"] = {
421905,
},
["灭火强风"] = {
421910,
422407,
422480,
423080,
429113,
},
["Overgrown Hochenblume Visual"] = {
421917,
},
["Overgrown Saxifrage Visual"] = {
421918,
},
["Overgrown Writhebark Visual"] = {
421919,
},
["非常逼真的麦琳瑟拉妆容"] = {
421920,
},
["Crystal Trail [DNT]"] = {
421921,
},
["Cancel Convos [DNT]"] = {
421926,
471037,
1221792,
},
["前往回音群岛"] = {
421927,
},
["灼烧飞羽"] = {
421928,
424053,
424138,
},
["暗影烈焰宝珠"] = {
421937,
430417,
},
["浓聚暗影烈焰"] = {
421940,
425485,
429931,
429933,
431975,
},
["[DNT]Create Edge"] = {
421945,
},
["[DNT]Create Flame Walls"] = {
421946,
},
["Aiding the Accord - Dreamsurge - Quest Complete [DNT]"] = {
421947,
},
["巨龙信号"] = {
421949,
},
["暗焰！"] = {
425956,
425960,
426008,
},
["[DNT] Druid Energy Controller"] = {
421955,
},
["召唤伊芙琳"] = {
421959,
421963,
},
["[DNT] Forcecast Resolve"] = {
421964,
},
["Ride Mole Cosmetic Aura"] = {
421966,
},
["[DNT] Aura Removed"] = {
421967,
},
["腐蚀飞溅"] = {
421975,
1249820,
},
["污染绽开"] = {
421981,
},
["[DNT] Olivia Test Scenario Aura"] = {
421988,
},
["熊灵复仇之赐"] = {
434257,
},
["Kill Credit: Plushy Lasher"] = {
421991,
},
["怒火渐燃"] = {
421994,
451033,
},
["巨熊回敬"] = {
421996,
},
["[DNT] Conversation Start Spell (RRN)"] = {
421997,
1270431,
1284753,
1284754,
},
["灰烬化形"] = {
421998,
},
["美酒计量表"] = {
421999,
},
["沙塔斯之战的回忆"] = {
422001,
},
["UNUSED Dummy Ping to Bunny [DNT]"] = {
422002,
},
["[DNT] Olivia Test Scenario - Join Scenario"] = {
422003,
},
["萨尔直面加尔鲁什的回忆"] = {
422004,
},
["联盟破碎海滩终幕的回忆"] = {
422005,
},
["部落破碎海滩终幕的回忆"] = {
422006,
},
["安托鲁斯决战的回忆"] = {
422007,
},
["[DNT] Olivia Test Scenario - Exit Scenario"] = {
422009,
},
["黑海岸的恐惧的回忆"] = {
422010,
},
["了断的回忆"] = {
422011,
},
["恩佐斯的幻象的回忆"] = {
422014,
},
["乌克托斯之怒"] = {
422016,
434251,
},
["Waxbeard/Mole Copy Damage Aura [DNT]"] = {
422019,
426098,
},
["灭亡"] = {
422030,
427645,
427646,
},
["施加光环：携带箱子"] = {
422035,
},
["痛苦的梦境之灵"] = {
422036,
},
["暗影烈焰顺劈"] = {
424791,
429753,
},
["[DNT]Finish Lethka Vyranoth RP"] = {
422041,
},
["施加光环：携带（不显示）箱子"] = {
422047,
},
["[DNT]Night elf transform"] = {
422049,
},
["[DNT] Conversation Start Spell and Give Kill Credit(RRN)"] = {
422050,
},
["暗影针毛"] = {
422466,
},
["沃尔科罗斯"] = {
422056,
},
["混乱使者"] = {
422057,
},
["[DNT] Summon Dream"] = {
422058,
},
["编织者的重担"] = {
422066,
},
["伊芙琳变形"] = {
422068,
422069,
},
["布置"] = {
422072,
},
["[DNT] Aura: Block Interaction"] = {
422073,
},
["[DNT] Aura: Cancel Block Interaction"] = {
422082,
},
["[DNT] Council of Dreams"] = {
422089,
422099,
422100,
},
["暴虐植物"] = {
422102,
422136,
423856,
423864,
424477,
424936,
424940,
},
["炎蛇洪炉"] = {
422104,
424102,
},
["Summon Nightmare [DNT]"] = {
422107,
},
["被梦魇纠缠"] = {
422108,
422109,
},
["[DNT] Missile: Portal Ping"] = {
422113,
},
["焰涌"] = {
470177,
},
["[DNT] Missile: Player Ping"] = {
422118,
},
["[DNT] enbiggen"] = {
422121,
},
["被穆厄扎拉诅咒"] = {
422124,
},
["路径帮手"] = {
422126,
},
["[DNT] Mod Phase Shift"] = {
422127,
453045,
464644,
},
["Romuul Working [DNT]"] = {
422128,
},
["Living Serevite Visual"] = {
422129,
},
["机器人AI跟随通告"] = {
422131,
422354,
422355,
422356,
422357,
422358,
422359,
422360,
422361,
422362,
423677,
423678,
423679,
424126,
424127,
424129,
424130,
424131,
424133,
424134,
424135,
424533,
424561,
427219,
427220,
427221,
427257,
427562,
429401,
433117,
},
["[DNT] Spriggan Reveal"] = {
422132,
},
["采矿……？"] = {
422133,
422134,
422153,
422154,
423210,
},
["招募元素"] = {
422145,
422236,
},
["修理风箱"] = {
422148,
},
["[DND] Proc Kill Summon"] = {
422149,
},
["[DNT] Private Conversation"] = {
422151,
422214,
422239,
422240,
459564,
459807,
460028,
},
["[DND] Clean Up"] = {
422155,
},
["Living Draconium Visual"] = {
422160,
},
["存放食材"] = {
422164,
422431,
422434,
},
["[ph] Activate Lashers"] = {
422165,
425061,
},
["[DND] Player was killed proc"] = {
422166,
},
["Assistant Archaeologist Name Override [DNT]"] = {
422180,
},
["抓取种子"] = {
422181,
422456,
426543,
},
["不堪重任！"] = {
422182,
},
["Step 3: Spawn Elites [DNT]"] = {
422186,
429290,
429292,
},
["[DNT] Boss Emote - Rain Bubble"] = {
422196,
},
["塔索涅·灰语"] = {
422213,
422217,
},
["Celebrant Reaction [DNT]"] = {
422223,
},
["道具 - 目镜"] = {
422224,
},
["[DNT] Movement"] = {
422225,
423832,
},
["武器模具"] = {
422226,
},
["暗影烈焰之波"] = {
422227,
422228,
422229,
},
["结晶猛击"] = {
422233,
},
["Kill Credit: Forging 3"] = {
422235,
},
["Kill Credit: Forging 2"] = {
422237,
},
["Kill Credit: Forging 1"] = {
422238,
},
["凿削"] = {
422241,
},
["神圣枷锁"] = {
422244,
},
["加入蒙尘红色小球"] = {
422248,
422252,
},
["加入火成熔剂"] = {
422254,
422255,
},
["Cosmetic - Holding Relic"] = {
422256,
},
["[DND] Player got a kill"] = {
422257,
},
["[DNT] Completion: Lysander Leaves"] = {
422259,
},
["[DNT] Don't Tread on Me"] = {
422262,
},
["塌方点"] = {
422270,
422271,
423081,
423149,
},
["[DNT] Area Trigger: Eligible for Conversation"] = {
422286,
},
["[DNT] Cancel Shadows Curse Visual"] = {
422292,
},
["过载蔓生草药"] = {
422293,
},
["黏团载具 - 骑乘"] = {
422296,
},
["DNT TRAINING Apply Invisible Aura"] = {
422300,
},
["被激怒的梦境之灵"] = {
422301,
},
["携带橙根"] = {
422304,
},
["黏团载具 - 强制骑乘"] = {
422307,
},
["[DNT] Phase: In Combat Area"] = {
422313,
},
["炽焰蘑菇"] = {
424576,
424577,
},
["艾尔登的指导"] = {
423317,
},
["莉黛拉的指导"] = {
424303,
},
["夏拉萨的指导"] = {
424317,
},
["清除工匠大师光环"] = {
422329,
},
["艾尔登的光孢握柄"] = {
422330,
},
["艾尔登的指导 - 移除"] = {
422335,
},
["夏拉萨的指导 - 移除"] = {
422336,
},
["莉黛拉的束缚符文"] = {
422337,
},
["夏拉萨的睿智羊皮纸"] = {
422338,
},
["莉黛拉的指导 - 移除"] = {
422340,
},
["[DNT] Conversation: Start 001"] = {
422341,
},
["[DNT] Conversation: Start 002"] = {
422342,
},
["[DNT] Conversation: Start 003"] = {
422343,
},
["[DNT] Conversation: Start 004"] = {
422344,
},
["[DNT] Conversation: Start 005"] = {
422345,
},
["[DNT] Conversation: Start 006"] = {
422346,
},
["Scorched [DNT]"] = {
422363,
422364,
},
["梳理羽毛"] = {
422372,
423225,
},
["精灵龙"] = {
422374,
},
["威拉诺兹之印"] = {
422377,
},
["孢子冲锋"] = {
422379,
},
["[DNT] Fearful Shade Conversation"] = {
422383,
},
["Cancel Stealth [DNT]"] = {
422384,
},
["[DNT] Deception Shade Conversation"] = {
422385,
},
["[DNT] Guilt Shade Conversation"] = {
422386,
},
["灰烬根须"] = {
422389,
422451,
422452,
422459,
},
["[DNT]Cancel Mark of Vyranoth"] = {
422422,
},
["携带野生青菜"] = {
422423,
},
["携带红玉之鳞甜瓜"] = {
422424,
422439,
},
["[DNT]Make Elementals Aggro"] = {
422436,
},
["[DNT] Channel: Read Floating Book, Subtle (Dracthyr)"] = {
422438,
},
["苦痛古树残根"] = {
425515,
425551,
425643,
425644,
425645,
},
["Dummy Aura - rare elite greedy gessie is active [DNT]"] = {
422442,
},
["草木盛怒"] = {
422443,
422445,
422448,
},
["灰烬树人"] = {
422450,
},
["[DNT]Instant Kill adds"] = {
422455,
},
["阿梅达希尔之心"] = {
422457,
425227,
425228,
425229,
425230,
426254,
426292,
429375,
},
["梦涌贡献者"] = {
422460,
},
["[DNT] Dream Channel"] = {
422463,
},
["[DNT] Conversation: Heard Spawn Conversation"] = {
422467,
},
["[DNT] Wall of Flame"] = {
422474,
},
["调制疗方"] = {
422476,
},
["[DNT]Instant Kill adds self"] = {
422489,
},
["[DNT] Override Display"] = {
422490,
422492,
422493,
},
["烈焰古树"] = {
422491,
422494,
},
["10.1.5 秘密 - 影响力人士 - 致辞 - 找到线索"] = {
422506,
},
["10.1.5 秘密 - 影响力人士 - 焰火"] = {
422507,
},
["[DNT]Dummy Nuke"] = {
422508,
},
["强能之羽"] = {
425646,
427651,
},
["10.1.5 秘密 - 影响力人士 - 焰火区域"] = {
422511,
},
["10.1.5 秘密 - 影响力人士 - 镜头"] = {
422512,
},
["10.1.5 秘密 - 影响力人士 - 镜头移动"] = {
422513,
},
["10.1.5 Secrets - Influencer - Camera Pan Force Cast"] = {
422514,
},
["10.1.5 Secrets - Influencer - Camera Pan2"] = {
422515,
},
["脉动核心"] = {
422517,
},
["宏火风暴"] = {
422518,
422520,
},
["崇高巨龙"] = {
422521,
430433,
430435,
430436,
430437,
430438,
430439,
430440,
430953,
},
["闪避受到伤害比例提高"] = {
422544,
},
["[DNT] Boom"] = {
422545,
},
["绘制"] = {
422546,
},
["腐朽之域"] = {
453506,
},
["[DNT] Override Name: Warden Commander"] = {
422551,
},
["[DNT] Override Name: Warden Initiate"] = {
422552,
},
["[DNT] Override Name: Novice Darnassian Mage"] = {
422553,
},
["Sky Change [DNT]"] = {
422555,
},
["推送材料任务"] = {
422561,
422674,
},
["食尸者"] = {
422564,
422628,
457535,
457536,
457537,
},
["任务开启 - 传递火炬"] = {
422569,
},
["Phase: Guards NOT During Fire [DNT]"] = {
422571,
422575,
},
["[DNT] Scorching Slash"] = {
422576,
},
["成形之种"] = {
422582,
426699,
427653,
},
["[DNT] Conversation: Start A2/S2"] = {
422592,
},
["<DNT>"] = {
422602,
463086,
463129,
463131,
463132,
463136,
463138,
463140,
463156,
463157,
463158,
463613,
464398,
466902,
467852,
468121,
468123,
471523,
1223527,
1223574,
1223672,
1224014,
1224354,
1224511,
1224561,
1225186,
1225601,
1245538,
1270924,
1271483,
1298995,
1302978,
1306863,
1306864,
1307209,
1308842,
1308847,
1309257,
1309368,
1309893,
1309895,
1309896,
},
["[DNT] Shadow Hold: Conversation 001"] = {
422618,
},
["已归还"] = {
422622,
422623,
},
["[DNT] Shadow Hold: Conversation 002"] = {
422625,
},
["[DNT] Shadow Hold: Conversation 003"] = {
422626,
},
["[DNT] Shadow Hold: Conversation 004"] = {
422627,
},
["[DNT] Shadow Hold: Conversation 005"] = {
422629,
},
["[DNT] Shadow Hold: Conversation 006"] = {
422630,
},
["Summon Cloud [DNT]"] = {
422636,
},
["[DNT] Abandon: Interrupt Conversation"] = {
422646,
},
["灼烧挥斩"] = {
422649,
},
["继续加热"] = {
422653,
422654,
},
["推送附魔材料任务"] = {
422675,
},
["Dummy Close Spell"] = {
422676,
},
["灼烧共生体充能"] = {
422677,
422678,
},
["[DNT] Override Weapon"] = {
422679,
},
["粗制武器"] = {
422682,
425555,
425565,
443694,
},
["催眠迷雾"] = {
422687,
423773,
423775,
},
["[DNT] Prevention Aura"] = {
422688,
},
["转移能量宝珠"] = {
422695,
},
["[DNT] Beam: Nethus -> Sentinel"] = {
422697,
},
["Release [DNT]"] = {
422705,
},
["得到净化的梦境之灵"] = {
422706,
425521,
},
["[DNT]Liang Test Spell 3"] = {
422712,
},
["释放梦境之灵"] = {
422713,
},
["组合击"] = {
422735,
422745,
422782,
422801,
422804,
422814,
422816,
422817,
},
["传送到场景"] = {
422736,
423053,
},
["迫使所有狗头人逃跑"] = {
422738,
},
["Power Collector - Area Trigger"] = {
422740,
},
["Instakill Rider [DNT]"] = {
422741,
},
["能量球收集计数器"] = {
422743,
},
["[DNT] Olivia Test Scenario - Contribution Tracker"] = {
422744,
},
["阴燃狂乱"] = {
422751,
},
["[DNT] Olivia Test Scenario Aura - Corpse Catcher Teleport"] = {
422753,
},
["[DNT] Immunity"] = {
422761,
425063,
1240065,
1249664,
},
["过载活化矿脉"] = {
422809,
},
["汇编笔记"] = {
422818,
},
["Push Shard [DNT]"] = {
422822,
},
["[DNT]Dismount"] = {
422827,
},
["Spreading Fire [ DNT]"] = {
422833,
},
["[DNT] Target Guardian"] = {
422834,
422888,
},
["(DNT) Kill Credit - Cave Scuttler"] = {
422835,
},
["天启咆哮"] = {
422837,
},
["学习传说配方 - 制皮"] = {
422838,
},
["Barrier - Channel: Fire to Target [DNT]"] = {
422841,
},
["物品等级"] = {
422844,
},
["[DNT] KC: Felflame Brazier"] = {
422845,
},
["Barrier Channel: Fire Missiles 2. [DNT]"] = {
422846,
},
["Barrier Channel: Fire Missiles [DNT]"] = {
422847,
},
["Fire Missiles [DNT]"] = {
422848,
422931,
},
["[DNT]Fire Missiles 1"] = {
422849,
},
["Death Knight Frost 10.2 Class Set 4pc"] = {
424350,
},
["Hunter Marksmanship 10.2 Class Set 2pc"] = {
422876,
},
["Hunter Marksmanship 10.2 Class Set 4pc"] = {
422877,
},
["焰光丛林"] = {
422929,
423824,
424090,
424092,
424302,
},
["[DNT]Fire Missiles 3"] = {
422930,
},
["[DNT] Fire Missiles 2"] = {
422933,
},
["温暖毯子粒子"] = {
422934,
},
["永火风暴"] = {
422935,
423706,
423707,
423708,
423751,
425524,
425525,
432420,
},
["Kill Credit: Orb"] = {
422936,
422967,
},
["传送至提尔要塞"] = {
422937,
},
["已采集"] = {
422938,
},
["重置熔炉"] = {
422942,
},
["阿梅达希尔之种"] = {
422944,
423601,
423700,
423702,
423709,
429858,
429861,
429862,
430293,
430427,
},
["Surge Countdown Timer [DNT]"] = {
422947,
},
["Barrier Channel: Flame Thrower [DNT]"] = {
422951,
},
["DNT TRAINING Apply Aura"] = {
422958,
},
["布朗派克男爵获得能量"] = {
422963,
},
["超频符文"] = {
422968,
},
["[DNT]Ping Buri and Suzska Fly"] = {
422971,
},
["研究伙伴"] = {
422975,
},
["[DNT] Smolderon Power Bar Color"] = {
422977,
},
["奥术满溢"] = {
1231408,
1253597,
},
["就位确认"] = {
422985,
422987,
},
["拉兹姆斯宝珠"] = {
422986,
},
["[DNT] Minor Find: Instigator Aura"] = {
422989,
},
["[DNT] Quest: Nethus Defeated"] = {
422990,
},
["[DNT] Creature Actions: Invisibility Trigger"] = {
422995,
},
["Shout>Laugh [DNT]"] = {
423006,
},
["Shout>Shout [DNT]"] = {
423007,
},
["Conversation Aura: Talk/Laugh/Shout [DNT]"] = {
423009,
},
["谴罚者之盾"] = {
446645,
},
["超然盛放成功"] = {
423020,
},
["烬魄之灰"] = {
426906,
426911,
427958,
},
["菜单史诗 N"] = {
423022,
},
["菜单精良 N"] = {
423023,
},
["菜单普通 N"] = {
423024,
},
["菜单史诗 O"] = {
423025,
},
["菜单精良 O"] = {
423026,
},
["菜单普通 O"] = {
423027,
},
["梦境之种"] = {
423029,
425856,
429182,
429183,
},
["菜单史诗 P"] = {
423030,
},
["菜单精良 P"] = {
423031,
},
["菜单普通 P"] = {
423032,
},
["魔焰汇流"] = {
423033,
423035,
423038,
423040,
423041,
423042,
423045,
423059,
423084,
423085,
},
["[DNT] Minibloom"] = {
423043,
431270,
},
["召唤邪焰"] = {
423048,
},
["邪焰灌注"] = {
423049,
},
["鲜血之路"] = {
423054,
},
["[DNT]Barrier Magic Fly Ping"] = {
423056,
},
["[DNT] Area Trigger: Spell Visual"] = {
423057,
423600,
435014,
},
["治愈屏障"] = {
423058,
},
["[DNT] Shaking Pineshrew"] = {
423060,
},
["摇晃松鼩鼱"] = {
423061,
},
["纯洁之锤"] = {
423072,
446587,
458281,
458283,
458284,
},
["展翼"] = {
423064,
1259692,
},
["Passenger Aura [DNT]"] = {
423065,
425015,
426356,
438990,
440416,
443948,
448077,
453290,
457041,
459832,
460639,
461249,
1255186,
},
["闪烁的水晶"] = {
446749,
},
["窃取能量"] = {
423077,
},
["Dummy Aura for imbuement [DNT]"] = {
423083,
},
["[DNT] - Area Trigger Spell - Obstacle Effect - Stand"] = {
423090,
},
["选中鼹鼠目标"] = {
423095,
423096,
},
["10.1.5 Secrets - Influencer - Lightning Thief Spawn in"] = {
423098,
},
["燃焰地狱火"] = {
423099,
423109,
423627,
423745,
429106,
443812,
},
["野火爆发"] = {
423102,
423104,
423125,
},
["恶意挥扫"] = {
423108,
423110,
},
["灾变巨喉"] = {
423117,
423118,
424156,
424159,
},
["麦琳瑟拉"] = {
423126,
431679,
},
["[DNT] RP: Cancel Summon"] = {
423137,
423138,
423139,
},
["周期性检测玩伴"] = {
423141,
},
["Phase Change"] = {
423146,
},
["隐藏 N 取消"] = {
423153,
},
["锁定 N"] = {
423154,
},
["锁"] = {
423155,
423275,
423276,
423289,
423290,
423291,
423292,
423293,
423295,
423296,
},
["Celebrant Reaction - Warning [DNT]"] = {
423167,
},
["Cancel: Sprucecrown Walking Auras [DNT]"] = {
423169,
},
["行走光环"] = {
423170,
},
["召唤窃贼"] = {
423171,
},
["Lightning Thief - Area Trigger and Aura"] = {
423172,
},
["采集的草药"] = {
423173,
423182,
423183,
423184,
},
["漏接能量球"] = {
423180,
},
["玩伴光环"] = {
423181,
},
["寻找召唤者"] = {
423185,
},
["清理 N"] = {
423188,
432383,
432384,
},
["清理 O"] = {
423189,
432387,
},
["清理 P"] = {
423190,
432385,
},
["消散虚空"] = {
423197,
423221,
423230,
},
["撤回"] = {
423199,
},
["加固壳壁"] = {
423200,
423228,
426181,
426215,
426251,
429976,
439600,
445409,
452837,
452840,
},
["Auto-Adjuster Highlight - 2. Highlighting [DNT]"] = {
423201,
},
["[DNT] Seeker Mode Highlight"] = {
423202,
},
["Gerithus channel - post imbuement [DNT]"] = {
423203,
},
["Cancel Auto-Adjuster Highlight [DNT]"] = {
423204,
},
["[DNT] 10.2.5 AA - Dowsing - Tutorial - Q0 - Cancel Seeker Mode Highlight"] = {
423205,
},
["[DNT] Remove Goggles Highlight"] = {
423206,
},
["[DNT] 10.2.5 AA - Dowsing - Tutorial - Q0 - Cancel Remove Goggles Highlight"] = {
423207,
},
["采集的矿石"] = {
423209,
},
["狂怒嗜血"] = {
423211,
},
["锁定 O"] = {
423215,
},
["隐藏 O 取消"] = {
423216,
},
["(DNT) Power Orb (generic)"] = {
423219,
},
["锁定 P"] = {
423223,
},
["隐藏 P 取消"] = {
423224,
},
["隐形引导光束"] = {
423227,
},
["青翠破梦者"] = {
423234,
423250,
428764,
428769,
430379,
430381,
430382,
430384,
},
["[DNT] Trigger Every Curse"] = {
423235,
},
["[DNT] Remove Every Curse"] = {
423236,
},
["Observation Mode Highlight [DNT]"] = {
423238,
},
["Cancel Observation Mode Highlight [DNT]"] = {
423239,
},
["破碎护壳"] = {
423246,
},
["[DNT] Cancel All Harmful Auras"] = {
423247,
},
["转移巨型能量宝珠"] = {
423248,
},
["巨型能量宝珠"] = {
423249,
},
["浴焰萌芽"] = {
423270,
},
["沸腾怒焰"] = {
423267,
423268,
423269,
423286,
},
["Torch Aura (coming out of combat)"] = {
423271,
},
["10.1.5 Secrets - Influencer - Fireworks Bunny"] = {
423273,
},
["10.1.5 Secrets - Influencer - Fireworks Bunny Area"] = {
423297,
},
["熊灵守护者"] = {
423306,
423315,
},
["学习传说配方 - 铭文"] = {
423313,
},
["学习传说配方 - 附魔"] = {
423314,
},
["延宕光环"] = {
423320,
},
["卡兹阿加炼金"] = {
423321,
423322,
},
["10.1.5 Secrets - Influencer -Firework Area Trigger  Bunny - pn"] = {
423325,
},
["“地心之战”调整光环"] = {
423329,
1221149,
},
["Instant Shield [DNT]"] = {
423331,
},
["卡兹阿加锻造"] = {
423332,
423344,
},
["卡兹阿加烹饪"] = {
423333,
423345,
},
["卡兹阿加附魔"] = {
423334,
423346,
},
["卡兹阿加工程学"] = {
423335,
423347,
},
["卡兹阿加钓鱼"] = {
423336,
423348,
},
["卡兹阿加铭文"] = {
423338,
423350,
},
["卡兹阿加珠宝加工"] = {
423339,
423351,
},
["卡兹阿加制皮"] = {
423340,
423352,
},
["卡兹阿加采矿"] = {
423341,
423353,
},
["卡兹阿加剥皮"] = {
423342,
423354,
},
["卡兹阿加裁缝"] = {
423343,
423355,
},
["卡兹阿加草药学"] = {
423349,
},
["Time-Stuck Cosmetic Effect"] = {
423358,
},
["复制体消失并取消对话"] = {
423372,
428395,
440741,
458805,
467129,
1314579,
},
["神圣回响"] = {
1263783,
},
["消散水晶"] = {
423385,
},
["[DNT]Cancel Heal Barrier Aura"] = {
423388,
},
["熵灭"] = {
457456,
},
["过载强化矿脉"] = {
423394,
},
["过载强化草药"] = {
423395,
},
["熔火狂怒"] = {
423396,
423397,
},
["[DNT] Area Trigger Warning"] = {
423398,
},
["[DNT] Inflorescence (Melee Denial)"] = {
423405,
},
["潮汐热浪"] = {
423407,
423476,
423897,
423898,
423899,
423900,
},
["裹挟"] = {
423412,
},
["旋风焰斩"] = {
423417,
423423,
},
["神秘元素"] = {
423425,
},
["[DNT] Despawn Player Clones"] = {
423426,
},
["[DNT] Despawn Area Triggers"] = {
423430,
435579,
},
["真气宁和"] = {
448392,
448554,
457013,
457110,
},
["抚慰沉睡"] = {
423469,
},
["燃烧变形"] = {
429335,
},
["追踪中"] = {
423477,
},
["脆烤山羊"] = {
423483,
},
["拾起……"] = {
423485,
423490,
426798,
426801,
466771,
466794,
466800,
466804,
},
["Concord Observatory - Attune Scene [DNT]"] = {
423486,
},
["Concord Observatory - Attune Scene COMPLETE [DNT]"] = {
423487,
},
["[DNT] Horseman Skybox"] = {
423493,
},
["集中值"] = {
423497,
1249563,
1310124,
},
["飞蜡冲击"] = {
423498,
},
["埃德霍的笔记"] = {
423499,
},
["狂野抽打"] = {
423501,
427955,
},
["[DNT] Relic Liftoff"] = {
423502,
},
["终结爆燃"] = {
423503,
},
["黑色和红色装甲阿加驭雷者"] = {
423504,
},
["[DNT]Vyranoth Ping Cinder Summit"] = {
423505,
},
["黄金与蓝色装甲阿加驭雷者"] = {
423506,
},
["白银与黄色装甲阿加驭雷者"] = {
423507,
},
["青铜与紫色装甲阿加驭雷者"] = {
423508,
},
["荣誉历史学家公告"] = {
423513,
},
["[DNT] Iskaara Tuskar Spirit - Chef Aura"] = {
423515,
},
["燃烧引线"] = {
423517,
},
["抬起大个子缠爪"] = {
423518,
},
["[DNT] Award Kill Credit Periodic"] = {
423526,
},
["元素强化！"] = {
423533,
},
["[DNT] Spawn Sentinel Ghost"] = {
423535,
},
["无常碾压"] = {
429907,
443838,
},
["DNT黏团载具 - 骑乘"] = {
423540,
},
["无常劲风"] = {
423548,
},
["PvP缓慢起跳"] = {
423554,
424642,
},
["[DNT]Ping Vyranoth and Protos to Fly Away - Final"] = {
423555,
},
["不稳定的碎片"] = {
423557,
},
["[DNT] 10.2.5 AA - Traitor's Rest - Cancel RUNE Analysis"] = {
423563,
},
["影幕斗篷"] = {
423566,
},
["Blocker Trigger"] = {
423567,
},
["魔化狂乱"] = {
423576,
},
["留下痕迹"] = {
423578,
423581,
},
["[DNT] Abandon Quest: Teleport to Top of Shadow Hold"] = {
423594,
},
["[DNT] Area Trigger: Maiev Point At Me"] = {
423595,
423681,
},
["[DNT] Guardian: Teleport to Demon Creator"] = {
423597,
},
["炽焰之种"] = {
423598,
},
["[DNT] Seed of Amirdrassil - Pickup Trigger"] = {
423599,
},
["[DNT] Teleport: Back to Safety"] = {
423603,
423604,
},
["挑战结束"] = {
423609,
},
["携带浓汤"] = {
423616,
},
["召唤邪能箭"] = {
423620,
},
["分发浓汤"] = {
423622,
},
["驭龙术能量条控件"] = {
423624,
},
["[DNT/UNUSED] Kill Credit"] = {
423625,
},
["Summon Firehawk Strafe [DNT]"] = {
423630,
},
["不稳定的水上行走药水"] = {
472467,
472470,
},
["节庆佩佩"] = {
423638,
423641,
423698,
},
["Cosmetic Aura: Denizens 1 [DNT]"] = {
423644,
},
["优雅诡谋"] = {
423647,
},
["炸药弹射"] = {
423648,
423650,
423651,
},
["光耀残渣"] = {
423652,
430843,
431966,
433279,
},
["真疼！"] = {
423654,
},
["翡翠狂乱"] = {
423657,
},
["Ping Flamethrower Target [DNT]"] = {
423658,
},
["大幅翡翠狂乱"] = {
423659,
},
["巨幅翡翠狂乱"] = {
423660,
},
["静影遮蔽"] = {
423662,
},
["碾压撞击"] = {
423663,
},
["Ignore"] = {
423666,
},
["[DNT] Area Trigger: Controller Spell"] = {
423667,
1226223,
1226224,
},
["On Fire [DNT]"] = {
423671,
},
["Minor Finds - Artifact Transformation Controller [DNT]"] = {
423672,
},
["Minor Finds - Kill Credit Controller [DNT]"] = {
423673,
},
["[DNT] Reveal Hr'qoth"] = {
423675,
},
["轻若鸿毛"] = {
423683,
},
["[DNT] Local Event"] = {
423684,
},
["疲惫不堪"] = {
423695,
425739,
},
["[DNT] AHHHH"] = {
423696,
},
["梦境重担"] = {
423697,
425323,
},
["盛绽磨难"] = {
423699,
},
["卓越混合物"] = {
423701,
},
["破岩拳"] = {
423718,
},
["Light Maintain Aura - Kyron Warstone"] = {
423723,
},
["Light Trigger - Lamplighter"] = {
423724,
},
["灭尽折磨"] = {
423726,
423760,
1240364,
},
["标记任务"] = {
423727,
423729,
427527,
431130,
1214772,
1248019,
1270177,
1301616,
1301623,
1301627,
1309884,
1311819,
},
["阿泰妮的祝福"] = {
423735,
423742,
423744,
},
["铸造斧子"] = {
423736,
},
["[DNT]Barrier Primalist Random Fire Missiles"] = {
423740,
},
["Spawn Spell - Artifact Bunny 1[DNT]"] = {
423743,
427027,
427194,
},
["制作棘语者匕首"] = {
423747,
423748,
423749,
},
["Proximity Discovery - Highlight Aura [DNT]"] = {
423750,
},
["[DNT] Discovered 50%"] = {
423752,
},
["消散冲击"] = {
423753,
423768,
},
["[DNT] Discovered 33%"] = {
423756,
},
["破碎打击"] = {
423766,
},
["名称覆盖"] = {
423767,
423769,
423776,
},
["Phase Shift Normal"] = {
423770,
},
["死去"] = {
423777,
},
["Portable Party Platter Desserts (DNT)"] = {
423780,
},
["[DNT] Arena Phase Shift Normal"] = {
423782,
},
["[DNT]Suzska Water Missile to Random Target"] = {
423791,
},
["提尔的青睐"] = {
423792,
},
["[DNT]Periodic Trigger - Suzska Water Missiles"] = {
423794,
},
["重新开始"] = {
423795,
},
["派对必需品"] = {
423797,
},
["[DNT]Buri Wind Missile to Random Target"] = {
423799,
},
["[DNT]Periodic Trigger - Buri Wind Missiles"] = {
423800,
},
["召唤猎豹"] = {
423802,
},
["召唤雄鹿"] = {
423806,
},
["[DNT]Center Visual"] = {
423810,
},
["蛛网破碎"] = {
423816,
440399,
440426,
460426,
},
["Cosmetic - WAGuard03 Breakable"] = {
423818,
},
["[DNT] Nightmare"] = {
423823,
},
["[DNT] Nymue RP Approach"] = {
423855,
},
["跳跃冲刺按键覆盖"] = {
423859,
},
["时间流学识"] = {
1269517,
},
["时间流精通"] = {
423861,
471544,
1229050,
1258528,
1269518,
},
["Set Health 80%, No Regen - Self [DNT]"] = {
423866,
},
["Cleanup After Cutscene TTT [DNT]"] = {
423872,
},
["亢祖的印记"] = {
423895,
},
["遍染回旋"] = {
423879,
},
["Overload Test Deposit"] = {
423882,
},
["你开始感到困倦……"] = {
423887,
423889,
431391,
},
["[DNT] Gotcha!"] = {
423892,
423922,
},
["微弱光芒"] = {
423901,
},
["大飞跃（向前，巨大）"] = {
423911,
},
["_QID76398 Accept Spell [DNT]"] = {
423913,
},
["Cancel Maintain Summon [DNT]"] = {
423914,
425163,
428801,
444465,
},
["逮个正着！"] = {
423918,
},
["狂乱夜爪之牙"] = {
423923,
},
["Both _QID76389/76398 Complete [DNT]"] = {
423928,
},
["_QID76398 Complete Spell [DNT]"] = {
423929,
},
["蜡油滩"] = {
423934,
},
["10.2.0 [VCO] Frozen Area Decal - IGC"] = {
423938,
},
["利斧投掷"] = {
423939,
474028,
474062,
474157,
1214637,
1214641,
1214655,
1214668,
1215561,
1218176,
1287456,
},
["纺织者黏胶"] = {
423940,
},
["大飞跃（向前，巨大，其他）"] = {
423943,
},
["大飞跃（向前，巨大，范围）"] = {
423944,
},
["任务隐形"] = {
423945,
},
["[DNT] Remove Auras"] = {
423946,
},
["[DNT] Deputize Player - Leatherworking"] = {
423948,
423962,
},
["乘上烟火"] = {
423949,
423955,
424049,
},
["大飞跃（向前，直射）"] = {
423950,
},
["发射失败！"] = {
423951,
},
["大飞跃（向前，发射失败）"] = {
423952,
},
["[DNT] Deputize Player - Enchanting"] = {
423961,
423977,
},
["暮光隐士"] = {
423963,
},
["Kill Credit for Gnarlroot [DNT]"] = {
423964,
},
["入梦叶碎屑"] = {
423965,
},
["Cosmetic - Void Lightning"] = {
423968,
423969,
},
["<DNT> Hat"] = {
423970,
423971,
},
["影缚"] = {
424931,
424946,
424947,
},
["紧绷缚影"] = {
423973,
423974,
},
["喧腾暗影烈焰"] = {
423975,
},
["分享夏拉萨的笔记"] = {
423976,
},
["研究伙伴：夺目灰烬之斑"] = {
423978,
},
["清理 Q"] = {
423984,
432386,
},
["锁定 Q"] = {
423987,
},
["隐藏 Q 取消"] = {
423988,
},
["菜单史诗 Q"] = {
423989,
},
["菜单精良 Q"] = {
423990,
},
["菜单普通 Q"] = {
423991,
},
["梦境四散"] = {
423993,
428480,
},
["[DNT] Infectious Whirl, Other"] = {
423996,
},
["菌源苏生"] = {
424002,
},
["孢子生成"] = {
424005,
424008,
},
["接受"] = {
424007,
424011,
424017,
424021,
},
["Channel: Herbalism Loop Cosmetic [DNT]"] = {
424014,
},
["位于竞赛光环附近"] = {
424018,
},
["冰寒庆祝旗帜"] = {
424023,
},
["共生光孢握柄"] = {
425065,
427446,
},
["[DNT] Sparkle Ring Visual"] = {
424025,
},
["坐骑管理员"] = {
424026,
},
["飞行坐骑追踪状态"] = {
424027,
},
["恒久梦境之种"] = {
424031,
424042,
},
["投掷能量宝珠"] = {
424032,
},
["投掷巨型能量宝珠"] = {
424033,
},
["<DNT> Health"] = {
424038,
424040,
},
["卑劣优势"] = {
424044,
},
["火焰射线引导"] = {
424046,
427970,
427988,
},
["[DNT] Poly Lockout"] = {
424048,
},
["寐枭影罩"] = {
424408,
},
["酒足饭饱"] = {
428642,
},
["卑劣优势（切割）"] = {
424066,
},
["菜单教程"] = {
424068,
424098,
424099,
},
["烈火灼痕"] = {
424074,
},
["卑劣优势（剑刃乱舞）"] = {
424080,
},
["卑劣优势（冲动）"] = {
424081,
},
["DNT Mimiron's Booster Part"] = {
424085,
},
["飞天重砸"] = {
424086,
},
["百分比生命值"] = {
424088,
},
["DNT Lightning Thief Despawn Visual"] = {
424093,
},
["检测敌人"] = {
424096,
},
["10.1.5 Secrets - Toast - Found Clue"] = {
424103,
424232,
},
["加快精力回复"] = {
424104,
},
["Location Marker Visibility Aura [DNT]"] = {
424109,
},
["Cancel Location Marker Visibility Aura [DNT]"] = {
424114,
},
["[DNT] Rooted"] = {
424116,
424121,
},
["无剩余敌人"] = {
424117,
},
["Nexus Point - BLUE ARROW and HEXAGON Marker [DNT]"] = {
424119,
},
["召唤圣光僵尸"] = {
424122,
425021,
},
["乌索克的回忆"] = {
424123,
424125,
424273,
424475,
},
["《魔兽世界》幻境新生：熊猫人之谜"] = {
424143,
},
["菲莱克的狂言"] = {
424150,
},
["翡翠迷神"] = {
424155,
424402,
},
["拉葛雷克的回忆"] = {
424157,
424158,
424231,
},
["冰冷狂怒"] = {
424165,
},
["土灵采矿车搭乘"] = {
424166,
424383,
},
["NOODLING NOT FINAL - Summon Artifact Bunny 1 [DNT]"] = {
424171,
},
["NOODLING NOT FINAL - Maintain Artifact Bunny 1 [DNT]"] = {
424172,
},
["古树碾压"] = {
424176,
},
["Restraining Ancient - Right Hand [DNT]"] = {
424188,
1286051,
},
["NOODLING NOT FINAL - Summon Artifact Bunny 2 [DNT]"] = {
424200,
},
["NOODLING NOT FINAL - Maintain Artifact Bunny 2 [DNT]"] = {
424204,
},
["NOODLING NOT FINAL - Summon Monster Bunny 1 [DNT]"] = {
424206,
},
["NOODLING NOT FINAL - Maintain Monster Bunny 1 [DNT]"] = {
424207,
},
["拉葛雷克的祝福"] = {
424215,
424216,
},
["炙灼爆发"] = {
424255,
},
["缠网"] = {
424237,
426888,
446550,
448567,
453477,
457781,
},
["套装：时空重任（B）"] = {
424247,
},
["[DNT] Trigger Despawn - Cultist and Self"] = {
424257,
},
["Shadowflame Corpse Fire [DNT]"] = {
424262,
},
["Restraining Ancient - Left Hand [DNT]"] = {
424263,
1286049,
},
["Restraining Ancient - Chest Back [DNT]"] = {
424264,
1286047,
},
["Restraining Ancient - Chest Front [DNT]"] = {
424265,
1286048,
},
["Restraining Ancient - Breath [DNT]"] = {
424266,
1286046,
},
["Restraining Ancient - Mammoth [DNT]"] = {
424267,
1286045,
},
["[DEBUG] Noxious Blossoms"] = {
424268,
},
["自由落体"] = {
424277,
},
["PvP Rune Feather Visual (New)"] = {
424279,
},
["营救梦爪獍"] = {
424281,
},
["[DNT] Summon Sabertooth"] = {
424282,
},
["Passive"] = {
424283,
},
["[DNT] Ballista Handles"] = {
424286,
},
["先见之明"] = {
424293,
},
["推动弩炮"] = {
424294,
},
["[DNT] Push the Ballista - +1 Stack"] = {
424295,
},
["[DNT] Push the Ballista - -1 Stack"] = {
424296,
},
["[DNT] Plant Poems - Set 1 - Random"] = {
424300,
},
["[DNT] Client Scene: Dracthyr Reconciliations Capper"] = {
424304,
},
["[DNT] Opening"] = {
424305,
427979,
427982,
},
["[DNT] Ancient Freed"] = {
424306,
},
["Despawn Cleanup [DNT]"] = {
424311,
426907,
},
["Friendly Fire Protection Aura [DNT]"] = {
424312,
},
["织命者"] = {
424325,
443374,
1219422,
},
["Throw Wax [DNT]"] = {
424330,
},
["奥术炮击"] = {
424624,
},
["生锈的采矿车"] = {
424333,
424335,
},
["Kill Credit for Elderbranch [DNT]"] = {
424337,
},
["一袋梦爪獍点心"] = {
424341,
},
["Kill Credit for Cloudsong [DNT]"] = {
424349,
},
["[DNT] Freeze Thomas Guardian"] = {
424351,
},
["骇火弹幕"] = {
426108,
},
["[DNT] Clear Warden Aura"] = {
424356,
},
["[DNT] Spawn Area Trigger"] = {
424360,
441639,
456069,
},
["Kill Credit for Shadebough [DNT]"] = {
424365,
},
["BattleRoar>Cower [DNT]"] = {
424374,
},
["Sparring Aura: BattleRoar [DNT]"] = {
424375,
},
["寒霜涌流"] = {
424384,
},
["无拘秩序"] = {
424388,
},
["蜡质爆裂喷发"] = {
424387,
424389,
424393,
424422,
},
["Shadebough Knockback [DNT]"] = {
424390,
},
["漫行烈焰"] = {
424391,
424396,
424398,
424415,
424416,
424418,
430285,
430286,
430287,
},
["[DNT] Conifera's Fishing Pole"] = {
424404,
},
["无拘秩序（其他，慢速）"] = {
424409,
},
["无拘秩序（其他，中速）"] = {
424412,
},
["无拘秩序（其他，快速）"] = {
424413,
},
["贯穿护甲"] = {
424414,
},
["无拘秩序（抓取）"] = {
424417,
},
["战斗狂啸"] = {
424419,
426035,
448384,
448399,
1275878,
},
["跃进打击"] = {
424423,
424425,
424426,
},
["[DND] Proc Kill response from followers"] = {
424427,
},
["[DNT]Aura for Vyranoth Phasing"] = {
424434,
},
["[DNT]Cancel aura for Vyranoth Phasing"] = {
424435,
},
["[DNT] Aura"] = {
424441,
463190,
463755,
},
["爆炸神器"] = {
424444,
433283,
435478,
},
["[DNT]Suzska Fly to Buri Event Spell"] = {
424452,
},
["余烬风暴"] = {
454744,
},
["龙蛙号角"] = {
424465,
426751,
426752,
426753,
},
["崇拜者伏击"] = {
424478,
},
["[DNT] Q03 Disconnect Protection - Horseman Returns"] = {
424473,
},
["<DNT> Power Essence"] = {
424488,
424831,
},
["Kill Credit for Air Defense Pylon 1 [DNT]"] = {
424500,
},
["Kill Credit for Air Defense Pylon 2 [DNT]"] = {
424501,
},
["Kill Credit for Air Defense Pylon 3 [DNT]"] = {
424502,
},
["[DNT] Whirlpool"] = {
424503,
},
["火种"] = {
424504,
},
["烈焰虹吸"] = {
424510,
},
["[DNT] Water Trail"] = {
424514,
},
["[DNT] Disconnect Test - Conversation"] = {
424515,
},
["难度 2"] = {
424519,
448922,
461220,
1260942,
1260943,
1260944,
1286723,
1321496,
1321497,
},
["使节觉醒"] = {
424524,
},
["狂乱的龙蛙"] = {
424528,
424585,
},
["霍亨布墨花货物"] = {
424529,
},
["阻止静电充能"] = {
424531,
},
["优秀草药货物"] = {
424538,
},
["[DNT] Disconnect Test - Clones"] = {
424543,
},
["挥舞火炬"] = {
439816,
},
["Dream Bolt - Impact [DNT]"] = {
424549,
},
["腐臭脉动"] = {
424551,
424560,
},
["恶臭脉动"] = {
424552,
},
["高爆橡实"] = {
424565,
425245,
},
["投掷橡实"] = {
424566,
425246,
},
["一篮高爆橡实"] = {
424568,
425247,
},
["炽烈增生"] = {
426207,
},
["[DNT] Toy Racing Cleanup"] = {
424583,
},
["分发热汤"] = {
424586,
424591,
},
["[DNT] Root 2 Seconds"] = {
424593,
},
["悟了！"] = {
424603,
},
["[DNT] Wall"] = {
424604,
},
["泰瓦恩"] = {
457317,
},
["连接阵列"] = {
424620,
424623,
},
["通告"] = {
424625,
425677,
428014,
429431,
429772,
429796,
431526,
434504,
443836,
446273,
447157,
447239,
447252,
448069,
448072,
453196,
453279,
454706,
454965,
455828,
455862,
1217699,
1217843,
1217846,
1217932,
1219120,
1263664,
1263702,
},
["Ataanya Welding [DNT]"] = {
424633,
},
["[占位]火炬光环触发"] = {
424639,
},
["惊慌失措！"] = {
424650,
},
["Spawn Spell - Artifact Bunny 2 [DNT]"] = {
424651,
427199,
},
["[DNT]Akritai Kagan Power Bar Color"] = {
424652,
},
["[DNT]Akritai Kagan Energy"] = {
424653,
},
["[DNT]Amira Devrim Energy"] = {
424656,
},
["[DNT]Tarkan Dogu Energy"] = {
424657,
},
["[DNT]Elina Eser Energy"] = {
424658,
},
["[DNT]Amira Devrim Power Bar Color"] = {
424659,
},
["[DNT]Tarkan Dogu Power Bar Color"] = {
424660,
},
["[DNT]Elina Eser Power Bar Color"] = {
424661,
},
["[DNT] Racing Flourish"] = {
424667,
},
["安德斯塔兹领主的英雄"] = {
424668,
},
["安德斯塔兹领主的勇士"] = {
424669,
},
["[DNT] Tracing Flourish"] = {
424670,
},
["戳破气泡"] = {
424673,
},
["野性漫溢"] = {
424687,
424822,
424835,
},
["查看果实"] = {
424691,
424693,
},
["宁铁货物"] = {
424694,
},
["龙银货物"] = {
424695,
},
["抚慰灵魂"] = {
424702,
},
["恶毒戳刺"] = {
424704,
424710,
},
["德欧里的印记"] = {
424717,
},
["斯卡丁生成"] = {
424723,
424725,
424758,
424866,
448154,
},
["昏迷的护根者"] = {
424729,
},
["榨取果汁"] = {
424730,
},
["奥金尼火盆"] = {
424731,
424733,
},
["皮革货物"] = {
424736,
},
["[DNT] Summon Daughter BACKUP"] = {
424740,
},
["战地统帅"] = {
424742,
424840,
},
["Candles Lit [DNT]"] = {
424745,
424747,
},
["Large Candle 1 [DNT]"] = {
424751,
},
["Medium Candle 1 [DNT]"] = {
424753,
},
["Small Candle 1 [DNT]"] = {
424754,
},
["护花能手"] = {
424757,
424911,
1270565,
},
["Riddle A Correct [DNT]"] = {
424763,
},
["Riddle A Wrong [DNT]"] = {
424764,
},
["Large Candle 2 [DNT]"] = {
424768,
},
["Large Candle 3 [DNT]"] = {
424769,
},
["烛光之庇"] = {
424772,
},
["Medium Candle 2 [DNT]"] = {
424774,
},
["Medium Candle 3 [DNT]"] = {
424776,
},
["Medium Candle 4 [DNT]"] = {
424778,
},
["Small Candle 2 [DNT]"] = {
424780,
},
["Small Candle 3 [DNT]"] = {
424782,
},
["Grant Kill Credit: Riddle (any) [DNT]"] = {
424784,
},
["附着目标"] = {
424786,
1252094,
},
["多刺球果"] = {
424792,
},
["折光射线"] = {
424795,
452738,
464888,
},
["熏烧之鹿"] = {
424796,
},
["动荡肿胀"] = {
424801,
},
["布匹货物"] = {
424810,
},
["携带蜡油"] = {
424814,
},
["高速碰撞"] = {
424815,
424817,
424818,
424821,
},
["投掷蜡油"] = {
424816,
450330,
},
["食品货物"] = {
424823,
},
["炽焰飞羽"] = {
424826,
},
["磨难回忆"] = {
424833,
},
["Spawn Bosses [DNT]"] = {
424834,
},
["Cosmetic Aura: Dragons 1 [DNT]"] = {
424839,
},
["缠环束缚"] = {
424917,
},
["庞然威仪"] = {
424852,
},
["草草堆叠的物资"] = {
424858,
424859,
424860,
424873,
424874,
424875,
424880,
424894,
},
["Riddle B Correct [DNT]"] = {
424861,
},
["Riddle B Wrong [DNT]"] = {
424862,
},
["Minor Finds - Monster Transformation Controller [DNT]"] = {
424865,
},
["Minor Finds - Rock Transformation Controller [DNT]"] = {
424867,
},
["Riddle C Correct [DNT]"] = {
424868,
},
["[DNT] AI Cast Cover"] = {
424869,
424878,
424928,
425761,
},
["Riddle C Wrong [DNT]"] = {
424870,
},
["空灵梦境野菜"] = {
424871,
},
["卡兹格罗金货物"] = {
424876,
},
["三重加料的蜗牛"] = {
424877,
},
["毛皮货物"] = {
424881,
},
["Cart Ride Dummy Aura [DNT]"] = {
424882,
428805,
428806,
428807,
428815,
},
["缠藤之矛"] = {
424890,
424891,
424897,
424944,
424950,
424954,
},
["Spawn Spell - Monster Bunny 1 [DNT]"] = {
424898,
427032,
427205,
},
["岛鳍剑鱼货物"] = {
424899,
},
["Spawn Spell - Monster Bunny 2 [DNT]"] = {
424900,
427034,
427207,
},
["缠环紧缚"] = {
424902,
},
["不稳定尖刺"] = {
424903,
424908,
424909,
448195,
452161,
},
["轰隆"] = {
464750,
465562,
},
["爱过"] = {
424912,
1236669,
},
["Spawn Spell - Rock Bunny [DNT]"] = {
424914,
427036,
427213,
},
["Riddle D Correct [DNT]"] = {
424915,
},
["Riddle E Correct [DNT]"] = {
424922,
},
["Riddle F Correct [DNT]"] = {
424923,
},
["Riddle G Correct [DNT]"] = {
424926,
},
["一碗暖心热汤"] = {
424927,
},
["Riddle H Correct [DNT]"] = {
424929,
},
["Cosmetic Aura: FISH [DNT]"] = {
424938,
},
["放下果实"] = {
424942,
424943,
},
["Ride Taxi [DNT]"] = {
424952,
426358,
438989,
457039,
457082,
460642,
461247,
},
["附魔蜡烛"] = {
1217691,
},
["拙思烈风"] = {
424974,
},
["梦之方略"] = {
424975,
},
["麦琳瑟拉的结界"] = {
424985,
},
["烈火缠身"] = {
424986,
},
["[DNT]Mellek Energy"] = {
424995,
},
["[DNT]Mellek Power Bar Color"] = {
424996,
},
["停止追逐梦境之种。"] = {
425000,
},
["[DNT]Summon Light Zombie Ping"] = {
425019,
},
["修复的入梦叶"] = {
425024,
},
["丝纹轰击"] = {
425038,
426147,
426154,
},
["faerie knock up [DNT]"] = {
425041,
},
["维伦的抚慰"] = {
425046,
},
["摇篮曲爱好者"] = {
425051,
},
["[DNT] Join the Fight!"] = {
425053,
425058,
},
["[DNT] Plant Jokes - Set 2 - Random"] = {
425056,
},
["[DNT] Plant Poems - Set 2 - Random"] = {
425057,
},
["[DNT] Dummy Hit"] = {
425059,
},
["[DNT] 10.2.0 Mount Unlock - All Stages - 120 Hours"] = {
425064,
},
["制造蜡油"] = {
425076,
425331,
428231,
443864,
443869,
},
["蜡油"] = {
425084,
},
["Cosmetic Aura: TREE  [DNT]"] = {
425086,
},
["亢祖的捎带"] = {
425087,
},
["Grant Kill Credit: Skip Riddles [DNT]"] = {
425097,
},
["[DNT] Send Event for Vyranoth to Fly"] = {
425104,
425105,
},
["巨熊之怒"] = {
425114,
472476,
472478,
},
["果实投射"] = {
425115,
},
["我的蜡烛！"] = {
425116,
438654,
},
["种子弹幕"] = {
425117,
425118,
},
["生成蜡油"] = {
425123,
443872,
},
["新近救助"] = {
425128,
},
["干涉者影像"] = {
425129,
},
["Cosmetic - Q'onzu Disappear [DNT]"] = {
425130,
},
["Test WS Replacement"] = {
425150,
},
["奋发怒吼"] = {
425152,
},
["Maintain Summons [DNT]"] = {
425157,
463219,
},
["Dummy Ping - Done [DNT]"] = {
425159,
},
["Trigger Spell, Controller [DNT]"] = {
425160,
},
["Sky Battle Time [DNT]"] = {
425161,
},
["Dummy Aura, validates client scene [DNT]"] = {
425162,
},
["Ping to cancel summoned dragon mount [DNT]"] = {
425164,
},
["Grant Kill Credit: Q'onzu Rumor [DNT]"] = {
425167,
},
["Abandon Spell - Cancel Aura [DNT]"] = {
425174,
434631,
436283,
436572,
1219042,
1220397,
},
["[DNT ]Moonkin Jump Cancel All"] = {
425192,
},
["超然盛防"] = {
425196,
},
["Velen Guardian [DNT]"] = {
425199,
425201,
},
["Hatuun Guardian [DNT]"] = {
425202,
425203,
},
["Destroy First Crystal [DNT]"] = {
425208,
},
["Destroy Crystal [DNT]"] = {
425221,
425286,
425287,
425320,
425322,
},
["Cover [DNT]"] = {
425222,
425223,
1229006,
1229009,
1229010,
1229011,
1229012,
1251422,
1295931,
},
["觉醒稳定"] = {
425240,
425244,
426924,
426927,
426928,
},
["不稳定之火"] = {
425241,
},
["通往翡翠梦境的传送门"] = {
425242,
},
["梦境之花"] = {
425249,
425468,
425469,
425470,
425596,
425793,
425962,
425963,
425964,
426161,
426334,
},
["寐枭"] = {
425250,
},
["Fel Effects [DNT]"] = {
425278,
},
["刀斧架势"] = {
425282,
},
["剑斧架势"] = {
425283,
},
["制作蜡烛"] = {
425288,
425289,
},
["真菌爆破"] = {
425318,
},
["蜡烛脂"] = {
425324,
425328,
428230,
443870,
},
["菲莱拉兹之焰"] = {
428961,
430442,
431300,
431301,
},
["阿梅达希尔之根"] = {
425346,
432427,
432428,
},
["梦之队"] = {
425360,
425361,
425362,
425389,
},
["树人生成"] = {
425369,
},
["[DNT] Sleepy Sheep Kill Credit"] = {
425371,
},
["[DNT] Make player eligible for superbloom"] = {
425375,
},
["[DNT] Rambleshire Conversation Starter"] = {
425377,
},
["[DNT] Overheated"] = {
425378,
427558,
},
["[DNT] Give players stuff for Seed Planting"] = {
425383,
},
["吹灭之息"] = {
425459,
},
["梦境荆棘"] = {
425402,
},
["Guardian Despawn Ping [DNT]"] = {
425404,
425405,
},
["狼灵守护者"] = {
425406,
425408,
},
["[DNT] Channel to De-Energize Object"] = {
425409,
},
["[DNT] Teleport to superbloom"] = {
425411,
},
["树脂覆层"] = {
425420,
},
["豹灵守护者"] = {
425426,
425427,
},
["飞翼之灵守护者"] = {
425432,
425434,
},
["[DNT] Abominable Crush Target Visual"] = {
425439,
},
["耀焰荆棘"] = {
426203,
426206,
},
["急需援救"] = {
425471,
},
["黑烬"] = {
425484,
},
["气味浓烈"] = {
425488,
},
["[DNT] Reveal Yourself!"] = {
425490,
},
["[DNT] Go away!"] = {
425491,
},
["狱火之喉"] = {
425492,
},
["鸭子形态"] = {
425493,
},
["绝境攻势"] = {
425495,
425496,
},
["[DNT] Rambleshire Training Aura 2"] = {
425505,
},
["Idle Ping [DNT]"] = {
425511,
},
["热血沸腾"] = {
425517,
},
["圣光裁决"] = {
425518,
431562,
433674,
433732,
},
["[DNT] Spawn a Smelly"] = {
425523,
},
["旋火风暴"] = {
425527,
429707,
},
["梦境疲惫"] = {
425531,
},
["梅尔希斯拉的急讯"] = {
425532,
},
["净涤"] = {
425538,
425547,
425550,
425552,
425557,
444526,
444536,
444538,
444547,
1232983,
},
["炽炎撕咬"] = {
425534,
},
["[DNT] Clean-up"] = {
425535,
},
["鼹鼠狂暴"] = {
425536,
},
["风之止停"] = {
425537,
425663,
},
["迅电滑翔"] = {
425539,
},
["Maintain Aura: Melsysra [DNT]"] = {
425542,
},
["[DNT] Recently Smelled"] = {
425543,
},
["Protective Ward [DNT]"] = {
425545,
},
["[DNT] Spawn first clue"] = {
425558,
},
["[DNT] Spawn second clue"] = {
425559,
},
["[DNT] Spawn third clue"] = {
425560,
},
["恶毒啮咬"] = {
425561,
427929,
},
["[DNT] Ultimate Solve Warning"] = {
425566,
},
["耀焰炸弹"] = {
425592,
},
["滋养气息"] = {
425707,
425849,
425850,
425851,
},
["[DNT] Summon Ice Patch"] = {
425583,
},
["[DNT] Cosmetic - Runebear Wear Glasses"] = {
425599,
},
["Left Beam [DNT]"] = {
425605,
},
["Cosmetic Aura: STINK [DNT]"] = {
425608,
},
["Cosmetic Aura: STINK 2 [DNT]"] = {
425613,
},
["[DNT] Sansok Greeting - Welcome"] = {
425620,
},
["[DNT] Sansok Greeting - Can you help?"] = {
425622,
},
["[DNT] Sansok Greeting - Thank you"] = {
425623,
},
["[DNT] Summon Spriggan"] = {
425625,
428328,
},
["[DNT] Their Moss Our Gain Kill Credit"] = {
425640,
},
["[DNT] Get Bombs"] = {
425642,
},
["蜕落之羽"] = {
425655,
427652,
429592,
},
["PvP Rune Stealth Visual (New)"] = {
425661,
},
["PvP Rune Cooldown Visual (New)"] = {
425662,
},
["图腾就绪！"] = {
425665,
},
["召唤洛斯卡的图腾"] = {
425667,
},
["Right Beam [DNT]"] = {
425670,
},
["Runes [DNT]"] = {
425675,
},
["召唤隐秘的幽爪熊"] = {
425678,
},
["召唤隐秘的铁喙幽爪熊"] = {
425679,
},
["召唤隐秘的梦爪獍"] = {
425680,
},
["召唤隐秘的鬃罴"] = {
425682,
},
["召唤隐秘的荆皮鬃罴"] = {
425683,
},
["召唤隐秘的梦刃豹"] = {
425684,
},
["召唤隐秘的林地牡麋"] = {
425687,
},
["召唤隐秘的月牙梦刃豹"] = {
425688,
},
["召唤隐秘的迅蹄林地牡麋"] = {
425689,
},
["[DNT] Look Normal"] = {
425696,
},
["事件追踪器"] = {
425700,
465907,
465911,
465912,
465913,
465914,
465915,
465916,
465918,
465919,
465920,
465921,
465922,
465923,
465924,
465925,
465926,
465927,
465928,
465929,
465930,
465931,
465932,
465933,
465934,
465935,
465936,
465937,
},
["躁狂加剧"] = {
425709,
},
["Spawn Crystals [DNT]"] = {
425731,
},
["腌制的虹彩巨龙果"] = {
425763,
},
["Cancel Rider Cast [DNT]"] = {
425766,
},
["[DNT] Mass Cancel WAT"] = {
425767,
},
["De-Energize Object Clone Ping [DNT]"] = {
425768,
},
["积年智慧"] = {
425770,
},
["[DNT] Caerheart 02 Phasing"] = {
425784,
},
["[DNT] Caerheart 02 Phasing Undo"] = {
425785,
},
["旧忆着色器"] = {
425788,
},
["召唤隐秘的繁花楠皮熊"] = {
425792,
},
["召唤隐秘的翠绿林地牡麋"] = {
425799,
},
["噬体地狱火"] = {
425822,
},
["[DNT] Caerheart 04 Phasing"] = {
425802,
},
["[DNT] Caerheart 04 Phasing Undo"] = {
425803,
},
["[DNT] Received Tracing Instructions"] = {
425811,
},
["[DNT] Received Racing Instructions"] = {
425812,
},
["Summon Dark Entity [DNT]"] = {
425814,
},
["烈焰树脂"] = {
425819,
425820,
},
["狂怒打击"] = {
425830,
1251952,
},
["幻变底座"] = {
425837,
},
["耀辉精华"] = {
430170,
},
["登船 - 遁入黑暗"] = {
425840,
425981,
},
["[DND] Magical Murloc Monument"] = {
425843,
},
["蜕鳊"] = {
425846,
},
["Wave Phase [DNT]"] = {
425852,
},
["Spawn Wave 1 [DNT]"] = {
425855,
},
["Flag Account Tracking Quest"] = {
425878,
},
["索敌的地狱火"] = {
425880,
425884,
425885,
426010,
426067,
426074,
426144,
426146,
428892,
},
["点燃增生"] = {
425888,
425889,
425890,
428636,
430020,
},
["凡图斯符文：瘤根"] = {
425896,
425905,
425917,
425925,
425934,
425943,
},
["凡图斯符文：残虐者艾姬拉"] = {
425897,
425906,
425918,
425926,
425935,
425944,
},
["凡图斯符文：沃尔科罗斯"] = {
425898,
425907,
425919,
425927,
425936,
425945,
},
["凡图斯符文：梦境议会"] = {
425899,
425908,
425920,
425928,
425937,
425946,
},
["凡图斯符文：拉罗达尔"] = {
425900,
425909,
425921,
425929,
},
["凡图斯符文：丁达尔·迅贤"] = {
425901,
425912,
425923,
425932,
425941,
425948,
},
["凡图斯符文：斯莫德隆"] = {
425902,
425911,
425931,
425940,
425950,
425951,
},
["凡图斯符文：火光之龙菲莱克"] = {
425903,
425913,
425924,
425933,
425942,
425949,
},
["凡图斯符文：尼穆威"] = {
425904,
425910,
425922,
425930,
},
["凡图斯符文：拉罗达尔，烈焰守护者"] = {
425938,
425947,
},
["凡图斯符文：尼穆威，轮回编织者"] = {
425939,
},
["[DNT] Reverse cast ring visual"] = {
425952,
},
["获救的幼崽"] = {
425953,
428261,
},
["腾飞之书"] = {
425968,
},
["[DNT] I'm on a Bird"] = {
425976,
429421,
},
["[DNT] Ping Bird"] = {
425979,
},
["宁神花酣眠"] = {
426001,
},
["Cleansed Dream Spirit"] = {
426009,
},
["竞速时间：伊瑟拉邀请赛"] = {
426026,
},
["竞速时间：阴燃冲刺"] = {
426027,
},
["竞速时间：新绿险道"] = {
426028,
},
["竞速时间：水岸折道"] = {
426029,
},
["竞速时间：华盖竞翔"] = {
426030,
},
["竞速时间：翡翠漫行"] = {
426031,
},
["[DNT] VS Mode Start"] = {
426041,
},
["[DNT] VS Mode Client Scene Aura"] = {
426046,
},
["Validation Aura [DNT]"] = {
426050,
440074,
465043,
1226626,
1231187,
},
["Kill Credit Send [DNT]"] = {
426051,
428132,
428133,
428134,
428135,
429156,
},
["Kill Credit Send Offering Choice [DNT]"] = {
426052,
},
["[DNT] Combat Threat Reset"] = {
426054,
426055,
},
["无法自控"] = {
426057,
},
["Velen Beam [DNT]"] = {
426058,
},
["Hatuun Beam [DNT]"] = {
426059,
},
["Sir Waxbeard/Mole Copy Damage Aura [DNT]"] = {
426073,
},
["Aiding the Accord - Superbloom - Quest Complete [DNT]"] = {
426077,
},
["Aiding the Accord - Emerald Bounty - Quest Complete [DNT]"] = {
426078,
},
["[DNT] VS Mode Vehicle Interact"] = {
426081,
},
["[DNT] VS Mode Vehicle Controller Aura"] = {
426089,
},
["[DNT] Sleepy Sheep Renaming"] = {
426095,
},
["[DNT] VS Mode Vehicle Target Channel"] = {
426099,
},
["(DNT) Cargo - Crystal"] = {
426105,
},
["[DNT] Force Face Camera Creature"] = {
426112,
},
["归返之刃"] = {
426113,
},
["曲刃"] = {
426253,
},
["走火入魔"] = {
426115,
},
["[DNT] Sleepy Sheep Charged"] = {
426118,
},
["[DNT] Weapon Visual Cosmetic Aura"] = {
426124,
},
["现实裂痕"] = {
426131,
},
["Druid of the Flame - Flamethrower"] = {
426134,
},
["[DNT] Rambleshire Basilisk Sleep"] = {
426138,
},
["[DNT] Periodic Attack Aura Cone"] = {
426142,
},
["[DNT] Face Dest Top Down"] = {
426151,
},
["[DNT ]Play Conversation"] = {
426177,
},
["小心翼翼地偷拔羽毛"] = {
426183,
},
["Statue Shrine Visual"] = {
426204,
},
["新近复活"] = {
426208,
465627,
},
["气命流动"] = {
426211,
},
["Wolf Treasure Stalker [DNT]"] = {
426216,
},
["[DNT] Abort"] = {
426220,
},
["Velen Stone [DNT]"] = {
426222,
},
["Hatuun Stone [DNT]"] = {
426224,
},
["Romuul Stone [DNT]"] = {
426226,
},
["Ataanya Stone [DNT]"] = {
426227,
},
["Arzaal Stone [DNT]"] = {
426228,
},
["Boros Stone [DNT]"] = {
426229,
},
["Nobundo Stone [DNT]"] = {
426230,
},
["Ishanah Stone [DNT]"] = {
426231,
},
["Naielle Stone [DNT]"] = {
426234,
},
["Akama Stone [DNT]"] = {
426238,
},
["炽焰融合"] = {
426242,
426256,
},
["[DNT] Beckon Trigger"] = {
426248,
},
["Stone Credit [DNT]"] = {
426255,
},
["炎拳"] = {
426259,
426260,
440627,
},
["拉罗达尔的炽焰遐思"] = {
426262,
},
["刺藤屏障"] = {
426382,
},
["心碎欲裂"] = {
426271,
},
["新近拔羽"] = {
426272,
},
["只手擒拿"] = {
426275,
426277,
426278,
426619,
440490,
443781,
448026,
},
["戮命创伤"] = {
426284,
},
["枝头掠火"] = {
426285,
426286,
426305,
},
["Flaming Tether [DNT]"] = {
426296,
},
["Strong-arm [DNT]"] = {
426299,
426300,
426635,
},
["梦境精粹"] = {
426312,
},
["复原刺藤"] = {
426321,
},
["活力刺藤"] = {
426322,
},
["Party Visible [DNT]"] = {
426333,
},
["熄灭！"] = {
426337,
426342,
},
["[DNT] Gossip Ping"] = {
426340,
},
["丁达尔的飞禽幻想"] = {
426341,
},
["阿提卡的洞穴火炬"] = {
426360,
},
["测试 - 快速AI冷却速度图腾"] = {
426363,
},
["冰冷黑暗"] = {
426365,
},
["[dnt] spawn visuals"] = {
426367,
},
["暗焰顺劈"] = {
426368,
426369,
426370,
426371,
426374,
},
["节日袜子"] = {
426379,
},
["[DNT] Toxic Visual"] = {
426383,
},
["防护根须"] = {
426385,
},
["灼烧木棘"] = {
427160,
},
["沉眠梦境"] = {
426388,
426603,
},
["繁盛梦境"] = {
426411,
426412,
},
["Torchsnarl Target [DNT]"] = {
426395,
426396,
},
["烈焰蜕变"] = {
426398,
},
["荆棘爆炸"] = {
426405,
},
["飞石齐射"] = {
426417,
},
["[DNT]Empowered Feather Visual"] = {
426413,
432367,
},
["Sootsnout Target [DNT]"] = {
426418,
426419,
},
["投射入梦"] = {
426425,
426430,
427282,
427284,
429712,
429722,
},
["梦境之门"] = {
426427,
426428,
426529,
426530,
428959,
429343,
429849,
430411,
430412,
},
["炽焰展翼"] = {
426432,
426480,
426481,
},
["苍郁系链"] = {
426468,
},
["[DNT] Rambleshire Durzan Interaction"] = {
426435,
},
["狗头人副官提供的减伤"] = {
426436,
},
["Cosmetic - Fire (with Sound) - Small"] = {
426437,
},
["强化群体驱散"] = {
426438,
},
["[DNT] Conversation Trigger"] = {
428396,
428640,
},
["Q'onzu Cave Name Override [DNT]"] = {
426471,
},
["[DNT] Tracking Quest: Draenei Heritage"] = {
426497,
},
["[DNT] Tracking Quest: Troll Heritage"] = {
426505,
},
["DNT - Valdrakken Accord - Rank 26 - Netherdrake and Whimsydrake Armor Fixup"] = {
426509,
},
["DNT - Loamm Niffen - Rank 19 - Netherdrake and Whimsydrake Helm Fixup"] = {
426510,
},
["[DNT] Beckon Ping"] = {
426518,
},
["火灵测试"] = {
426528,
},
["启动对话"] = {
426531,
426533,
426538,
429067,
429083,
429496,
},
["鞭笞者生成"] = {
426532,
},
["[DNT] Show Gossip Ping"] = {
426542,
},
["Teleport to Q'onzu [DNT]"] = {
426546,
},
["[DNT] Music Aura"] = {
426550,
},
["免费样品！"] = {
426556,
},
["燧酿蜜酒"] = {
426557,
426558,
},
["Gift>Cheer [DNT]"] = {
426559,
},
["Conversation Aura: Talk/Question/Gift [DNT]"] = {
426560,
},
["放马过来！"] = {
426561,
},
["瞬息纽带"] = {
426563,
},
["寻找系链"] = {
426573,
},
["熔岩蓄能"] = {
426578,
},
["昏眩秘技"] = {
426588,
},
["迅影"] = {
426594,
},
["[DNT] Heart Fireworks"] = {
426610,
},
["[DNT]Fire Beam Area Trigger Check"] = {
426615,
},
["蛇形突击"] = {
426618,
428291,
},
["备用的全息宝石"] = {
426621,
426622,
},
["幼苗的感恩"] = {
426631,
},
["铁腕强臂"] = {
426628,
426632,
},
["[DNT] Face Dest Client Cast Spell Aura"] = {
426634,
},
["浪漫传送门"] = {
426636,
},
["刺激传送门"] = {
426637,
},
["休闲传送门"] = {
426638,
},
["心绪不宁"] = {
426641,
},
["焖燃树人幼苗"] = {
426642,
427177,
},
["强酸轰炸"] = {
432393,
432394,
},
["灰熊丘陵传送门"] = {
426654,
},
["锋齿利喉"] = {
426659,
426660,
1241278,
},
["[DNT] Flower Cleanup"] = {
426661,
},
["[DNT] Flower Random Encounters"] = {
426665,
},
["[DNT] Summon Norana Morninglight"] = {
426671,
},
["电能巨喉"] = {
426673,
426675,
},
["阿梅达希尔之皮"] = {
426680,
},
["Kobold Lt Ping [DNT]"] = {
426682,
},
["跃动活力"] = {
426702,
},
["[DNT] Bee Flower"] = {
426704,
},
["[DNT] Lasher Flower"] = {
426705,
},
["[DNT] Critter Flower"] = {
426706,
},
["好奇的小动物"] = {
426709,
427314,
},
["那根本不是花！"] = {
426711,
},
["末日渐至"] = {
426725,
},
["Naz'jar Spiritmender Cosmetics"] = {
426728,
},
["梦境守望者纹章"] = {
427623,
428982,
},
["[DNT] Fiery Ancient Achievement Stalker - Spawn Cosmetics"] = {
426744,
},
["[DNT] Fiery Ancient Achievement Stalker - Area Trigger"] = {
426749,
},
["[DNT] Fiery Ancient Achievement Stalker - On Fire Aura"] = {
426750,
},
["[DNT] Despawn Sprucecrown and Clarelle"] = {
426755,
},
["地下城帮助"] = {
426756,
},
["光明"] = {
444346,
444419,
445876,
446053,
446065,
1265531,
},
["借来的照相机"] = {
426769,
},
["照相"] = {
426772,
1283401,
},
["Naz'jar Tempest Witch Cosmetics"] = {
426774,
},
["虚无震爆"] = {
426796,
426797,
426835,
1254900,
1254927,
1266971,
},
["拟形孢子"] = {
426809,
},
["乌克托斯之赐"] = {
426810,
432329,
},
["暗影烈焰腐蚀"] = {
426815,
},
["PH.Melee spell"] = {
426818,
},
["盘曲蛇雕"] = {
427056,
},
["陨圣峪钐刀"] = {
426838,
426839,
429417,
429419,
432470,
},
["寒霜聚变"] = {
426846,
},
["气闸"] = {
426853,
460685,
462053,
1246744,
},
["纳格兰传送门"] = {
426859,
},
["Void earth elemental Cosmetic"] = {
426862,
},
["烈焰散播者消失"] = {
426864,
426867,
426870,
},
["超级冲撞"] = {
426875,
426876,
},
["Greenstone Stalactite (DNT)"] = {
426877,
},
["承蜡者"] = {
426879,
426885,
},
["[DNT] Gift Delivery"] = {
426881,
},
["梆！"] = {
426883,
432135,
456823,
1233209,
},
["菲拉斯传送门"] = {
426886,
},
["吞噬光明"] = {
426887,
},
["溃解打击"] = {
426890,
},
["沉重射击"] = {
426891,
},
["持有一把剑"] = {
426899,
},
["[DNT] Clone Despawn"] = {
426903,
427614,
445253,
1237034,
1245147,
1266352,
},
["[DNT] Durzan Stun"] = {
426904,
},
["[DNT] Durzan Fed"] = {
426909,
},
["持有信件"] = {
426915,
},
["持有鲜花"] = {
426918,
443809,
},
["不稳定之霜"] = {
426919,
},
["不稳定之土"] = {
426920,
},
["不稳定之气"] = {
426921,
},
["持有优惠券册子"] = {
426922,
},
["鱼片"] = {
426934,
428109,
},
["[DNT] Summon Nae'dra"] = {
426935,
},
["蜡油块"] = {
426941,
},
["飞鱼抬升"] = {
426948,
},
["Keep Battlefield Active [DNT]"] = {
426949,
},
["密道之内"] = {
426954,
},
["Transform: Invisible Stalker + ImmunePC/NPC"] = {
426957,
},
["消融记忆之石"] = {
426959,
426960,
431426,
},
["召唤梦境微粒"] = {
426961,
},
["被火焰吞噬"] = {
426962,
426963,
429777,
429778,
429779,
429780,
429783,
429784,
},
["落烬"] = {
1281526,
},
["[DNT] Sword Trigger"] = {
427004,
},
["牵着小狗"] = {
427006,
},
["[DNT] Cosmetic - Intermission FX"] = {
427008,
427019,
},
["[DNT] Puppy Trigger"] = {
427009,
},
["[DNT] Rum Trigger"] = {
427013,
},
["匹普的命令"] = {
427016,
},
["[DNT] Polymorph Bomb Blocker"] = {
427018,
},
["梦境屏障"] = {
427021,
},
["Spawn Spell - Artifact Bunny 2[DNT]"] = {
427029,
},
["[DNT] Despawn Puppy"] = {
427039,
},
["洛斯卡的轻风图腾"] = {
427048,
},
["伊芙琳"] = {
427050,
427051,
427827,
427839,
427845,
},
["趁虚而入"] = {
427055,
436462,
444774,
456120,
},
["[DNT] Ping Current Target"] = {
427060,
},
["重生十字章"] = {
427071,
},
["[DNT]Dream Ephemera Infusion Kill Credit"] = {
427077,
},
["劈裂石英"] = {
427079,
},
["[DNT]Player Lost Dream Infusion"] = {
427083,
},
["[DNT] Fungarian Mind Rot"] = {
427085,
},
["Blue Bandana [DNT]"] = {
427105,
},
["Red Bandana [DNT]"] = {
427107,
},
["Purple Bandana [DNT]"] = {
427108,
},
["精良宝石货物"] = {
427109,
},
["钻石货物"] = {
427111,
},
["Orange Bandana [DNT]"] = {
427115,
},
["[DNT] Nymue Energy Controller"] = {
427122,
},
["齐娜，离奇腮须鱼"] = {
427126,
},
["通感垂钓客"] = {
427145,
},
["[DNT] Sitting and Fishing"] = {
427146,
},
["黑暗之主"] = {
427155,
427156,
},
["变形：剑齿兽"] = {
427159,
},
["精华离解"] = {
427206,
},
["变形：欧胡纳"] = {
427162,
},
["灌输圣光"] = {
427167,
1243706,
1243714,
1243718,
1243724,
1243735,
1252160,
},
["变形：钳嘴龟"] = {
427169,
},
["L1 Credit [DNT]"] = {
427171,
},
["狂野实验"] = {
427174,
},
["Crystal Beams [DNT]"] = {
427178,
},
["向鲁希卡注入魔精"] = {
427181,
},
["Thunder Clap Visual Mod"] = {
427183,
},
["地面冲击尘土"] = {
427193,
},
["盘曲喷发"] = {
427201,
429184,
},
["[DNT] Charging Up That Hill Ending"] = {
427198,
},
["活力之风"] = {
427202,
},
["设置能量为50%"] = {
427210,
},
["中和制剂"] = {
427214,
},
["梦之枷锁"] = {
427215,
},
["洛斯卡的大地图腾"] = {
427229,
},
["[DNT] Seeking Inferno"] = {
427233,
},
["Cosmetic - Run, 500%"] = {
427236,
},
["10.2 Dream Wardens Alt Rep Buff Quick Change [DNT]"] = {
427237,
427240,
},
["将死亡换成溺闭（然后冻结）"] = {
427239,
},
["[DNT] Intermission Teleport"] = {
427243,
427244,
},
["餐车货物"] = {
427248,
430343,
},
["Commune Visual [DNT]"] = {
427249,
},
["[DNT] Durzan Go Away"] = {
427250,
},
["[DNT] Despawn Self"] = {
427251,
1223937,
},
["[DNT] Failure Teleport"] = {
427253,
},
["[DNT] Intermission Precast Periodic"] = {
427261,
},
["[DNT] Durzan Guardian"] = {
427281,
},
["[DNT] Durzan Guardian Aura"] = {
427291,
},
["[DNT] Spellvis for Garden Shears"] = {
427295,
},
["焰浪涌动"] = {
427544,
427547,
},
["[DNT] Platform Area Trigger Creation"] = {
427301,
434637,
434638,
},
["林鬼视觉"] = {
427303,
},
["[DNT] Conversation Visible"] = {
427320,
},
["海地精猎人"] = {
427326,
},
["Spirit Return [DNT]"] = {
427340,
430941,
},
["忽略"] = {
427355,
436736,
465239,
},
["照相姿势"] = {
427375,
},
["[DNT] Spellvis for Drakonid Brush 01"] = {
427380,
},
["莫枯蘑菇"] = {
427381,
},
["笑不出来"] = {
427385,
},
["身侧"] = {
427387,
},
["[DNT] Spellvis for Drakonid Cup"] = {
427388,
},
["[DNT] Spellvis for Drakonid Jar 01"] = {
427389,
},
["[DNT] Spellvis for Drakonid Bowl 01"] = {
427390,
},
["[DNT] Spellvis for Drafting Compass 01"] = {
427391,
},
["[DNT] Spellvis for Drakonid Fork"] = {
427392,
},
["[DNT] Spellvis for Drakonid Goblet 01"] = {
427393,
},
["Spawn Spell - Repeatable - Artifact Bunny 1[DNT]"] = {
427394,
427481,
427501,
},
["Spawn Spell - Repeatable - Artifact Bunny 2 [DNT]"] = {
427395,
427502,
},
["Spawn Spell - Repeatable - Monster Bunny 2 [DNT]"] = {
427398,
427488,
427504,
},
["Spawn Spell - Repeatable - Monster Bunny 1 [DNT]"] = {
427399,
427486,
},
["Spawn Spell - Repeatable - Rock Bunny [DNT]"] = {
427400,
427489,
427505,
},
["[DNT] Sunny Skies"] = {
427401,
},
["霹雳碾压"] = {
427402,
},
["[DNT] Respect"] = {
427405,
},
["[DNT] Fight Aura"] = {
427408,
},
["[DNT] Vernon Kill Credit"] = {
427409,
},
["[DNT] Has Sword"] = {
427410,
},
["[DNT] Flower Gift Kill Credit"] = {
427412,
},
["沸腾守御"] = {
427413,
},
["吹熄冲击"] = {
427415,
427416,
428997,
},
["[DNT] Dump Gifts"] = {
427418,
},
["寻觅食物"] = {
427428,
427454,
427457,
},
["Memory Credit [DNT]"] = {
427436,
},
["Major Finds - Artifact Transformation Controller [DNT]"] = {
427438,
},
["Spawn Spell - Repeatable - Unique Find Bunny [DNT]"] = {
427440,
427499,
428184,
},
["Major Finds - Kill Credit Controller [DNT]"] = {
427443,
},
["圣光指引"] = {
427445,
},
["凝结污泥"] = {
427451,
427452,
427674,
},
["粘稠软泥"] = {
427458,
},
["Spawn Spell - Repeatable - Artifact Bunny 2[DNT]"] = {
427485,
},
["[DNT] Fury"] = {
427492,
},
["[DNT] Making Flower Crown"] = {
427493,
},
["Spawn Spell - Repeatable -  Monster Bunny 1 [DNT]"] = {
427503,
},
["剧毒释放"] = {
428459,
444919,
},
["[DNT] Conversation Debug"] = {
427520,
},
["珍爱自己"] = {
427521,
},
["[DNT] Challenge to Duel"] = {
427523,
430121,
},
["[DNT] Matley Kill Credit"] = {
427524,
},
["[DNT] Choice: Challenge"] = {
427532,
},
["[DNT] Choice: Treats"] = {
427533,
},
["[DNT] Choice: Rest"] = {
427534,
},
["[DNT] Spellvis for Duck Carving 01"] = {
427537,
},
["[DNT] Spellvis for Magnifying Glass 01"] = {
427540,
},
["神灵之影"] = {
427548,
},
["[DNT] Check Self Care Credit"] = {
427550,
},
["[DNT]Area Aura"] = {
427551,
},
["笨重落地"] = {
427554,
1313317,
1313319,
},
["[DNT] Sparkles"] = {
427561,
430983,
},
["湖滨传送门"] = {
427568,
},
["Aura Periodic Talk>Laugh (STRINGID target) [DNT]"] = {
427570,
448288,
},
["神灵试炼仪式"] = {
427573,
},
["Ritual Done [DNT]"] = {
427575,
},
["受到鼓舞！"] = {
427578,
1264976,
},
["[DNT] Training Dummy Credit Aura"] = {
427582,
},
["坚韧之怒"] = {
427591,
},
["迸飞碎石"] = {
427588,
427593,
427594,
427595,
},
["WA铁锹循环引导"] = {
427598,
},
["Mount Mana Ray [DNT]"] = {
427600,
},
["梦之队集合"] = {
427604,
427605,
427606,
427607,
},
["Faction Override [DNT]"] = {
427608,
},
["瓶子已满"] = {
427610,
427615,
427617,
427618,
427619,
427620,
},
["洛斯卡的火焰图腾"] = {
427613,
428523,
428541,
},
["[DNT] Flower Crown"] = {
427624,
},
["Taxi Follower [DNT]"] = {
427636,
},
["巨猩亮相"] = {
427638,
427666,
},
["冲撞惯性"] = {
427640,
427641,
1215159,
},
["原始猛击"] = {
427656,
427657,
427658,
427659,
427660,
1234729,
},
["[DNT] Durzan Stun Aura"] = {
427673,
},
["[DNT] Relaxation Zone"] = {
427675,
},
["[DNT] Cancel Relax"] = {
427677,
},
["休闲放松"] = {
427679,
},
["[DNT] Relax Kill Credit"] = {
427680,
428423,
},
["Superbloom: Flag Fruit Quests [DNT]"] = {
427685,
},
["求邪无止"] = {
434404,
438973,
},
["[DNT] Generate Steamy Romance Novel"] = {
427689,
},
["[DNT] Generate Lore Book"] = {
427691,
},
["[DNT] Portal Aura"] = {
427695,
},
["Spawn Spell - Tutorial - Artifact Bunny 1[DNT]"] = {
427698,
},
["[DNT] Thunderstorm"] = {
427699,
},
["我接到花了！"] = {
427701,
},
["喷涌之泉"] = {
427702,
466823,
},
["Spawn Spell - Tutorial - Monster Bunny [DNT]"] = {
427704,
},
["Health Drain (DNT)"] = {
427705,
1217575,
},
["Loaned Dragonriding Mount [DNT]"] = {
427716,
428350,
428352,
428353,
428354,
428355,
428365,
428440,
},
["[DNT] Aggro Spriggans"] = {
427720,
},
["Spawn Spell - Tutorial - Rock Bunny [DNT]"] = {
427723,
},
["Start Convo [DNT]"] = {
427730,
428560,
428701,
436862,
436917,
436920,
},
["Fel Visual [DNT]"] = {
427734,
1253165,
},
["Distance Tracker [DNT]"] = {
427749,
435344,
435426,
435427,
438612,
1215177,
},
["寒冬喷涌"] = {
427761,
427763,
},
["焰由心生"] = {
427775,
427918,
1224451,
},
["舞刃折光"] = {
427776,
427901,
},
["[DNT] Heart Visuals"] = {
427778,
428645,
},
["Shoot Fire at Air Target [DNT]"] = {
427786,
},
["[DNT] Casting Rebirth"] = {
427787,
},
["[DNT] Donate 1"] = {
427788,
},
["[DNT] Donate 2"] = {
427789,
},
["[DNT] Donate 3"] = {
427790,
},
["[DNT] Donate 4"] = {
427791,
},
["混乱奔袭"] = {
427793,
428160,
428393,
},
["永不言弃"] = {
427794,
},
["梦境狂怒"] = {
427795,
},
["超稀罕的完美野猪肝"] = {
427797,
427801,
},
["[DNT] Ringing Bell"] = {
427799,
},
["[DNT] Group Cheer"] = {
427806,
},
["[DNT] Defeated RP VO"] = {
427809,
},
["[DNT] Smolderon + Fyrakk Defeated RP Conversation"] = {
427811,
},
["[DNT] Donate 4 - Tracker"] = {
427814,
},
["[DNT] Donate 3 - Tracker"] = {
427815,
},
["[DNT] Donate 2 - Tracker"] = {
427816,
},
["[DNT] World State Script"] = {
427818,
},
["[DNT] Create Item - Generic"] = {
427819,
},
["[DNT] Visible Aura"] = {
427820,
},
["烈焰伪装"] = {
427821,
},
["[DNT] Spellvis for Painter's Palette 01"] = {
427822,
},
["熵能清算"] = {
427823,
427828,
427852,
},
["萨格里特碎片"] = {
427824,
},
["[DNT] Smell Visual"] = {
427829,
},
["[DNT] Send O.D.I.E."] = {
427830,
},
["Crystal Ping [DNT]"] = {
427831,
427832,
427833,
427834,
427835,
},
["免疫强化"] = {
427836,
},
["回旋齿轮"] = {
427841,
427864,
427889,
},
["[DNT] Reset Kill Count"] = {
427838,
},
["感应孢子"] = {
427842,
},
["[DNT] Boar Liver Scenario Marker"] = {
427843,
},
["[DNT] Reveal Clues"] = {
427847,
},
["[DNT] Technoscrying - WQ"] = {
427850,
},
["Crystal Visible [DNT]"] = {
427855,
},
["无拘虚空"] = {
427865,
},
["暴露虚空"] = {
427872,
},
["[DNT] Stitches Scenario Marker"] = {
427874,
},
["Crystal Credit [DNT]"] = {
427881,
},
["煽焰起炉"] = {
427894,
},
["焰烬风暴"] = {
427920,
427921,
439640,
},
["[DNT] Pumpkin Scenario Marker"] = {
427923,
},
["匹普复制"] = {
427925,
427926,
427927,
},
["Crystal Location [DNT]"] = {
427935,
},
["物品1 - 施加/维持光环"] = {
427936,
},
["10.2.5 AA Dowsing - Item 1 - 2. Summon"] = {
427937,
},
["物品2 - 施加/维持光环"] = {
427941,
},
["10.2.5 AA Dowsing - Item 2 - 2. Summon"] = {
427942,
},
["物品3 - 施加/维持光环"] = {
427943,
},
["10.2.5 AA Dowsing - Item 3 - 2. Summon"] = {
427944,
},
["破晓初辉"] = {
427946,
},
["醒梦迷瘴"] = {
427949,
},
["Current Target RP Point [DNT]"] = {
427953,
},
["[DNT] Aura - Disable Autoattack"] = {
427959,
},
["[DNT] Prototype - Attack 01"] = {
427961,
},
["Reveal Felspreaders [DNT]"] = {
427965,
},
["滑栓查案中"] = {
427966,
427967,
430204,
430205,
},
["召唤斯沃格"] = {
427972,
427973,
},
["Infusion Unlock Tracking Quest [DNT]"] = {
427978,
},
["[DNT] Hogger Scenario Marker"] = {
427981,
},
["[DNT] Prototype - Attack Generic"] = {
427990,
},
["哨兵照明弹"] = {
433949,
},
["酷热的斯沃格"] = {
427995,
},
["巨颚"] = {
427996,
},
["[DNT] Hakkar Scenario Marker"] = {
427997,
},
["[DNT] Prototype - Attack 02"] = {
427998,
},
["进入觉醒大厅"] = {
428002,
459284,
},
["呼叫罗姆尔"] = {
428007,
428008,
431236,
},
["龙蛙进军"] = {
428015,
428016,
},
["离开觉醒大厅"] = {
428017,
428649,
},
["Please Clap [DNT]"] = {
428040,
},
["Generator Teleports [DNT]"] = {
428044,
},
["龙蛙勇士"] = {
428049,
},
["压制咆哮"] = {
428066,
},
["虚空之火亡命摩托"] = {
1231057,
},
["出现/消失"] = {
428070,
},
["风雷打击"] = {
428071,
},
["[DNT] Dream Ephemera Reset"] = {
428073,
},
["梦境行走"] = {
428102,
},
["冰川融聚"] = {
428083,
},
["[DNT] Southshore vs Tarren Mill Scenario Marker"] = {
428085,
},
["鱼人跳跃冲锋"] = {
428087,
428107,
},
["Heritage Troll 1st Pass Info Dump [DNT]"] = {
428091,
428093,
},
["雏龙的酣梦纹章"] = {
428095,
},
["[DNT] Fish 1 Ridden"] = {
428098,
},
["[DNT] Guardian: Scenario Summon"] = {
428099,
},
["拉动……"] = {
428101,
428123,
},
["[DNT] Fish 2 Ridden"] = {
428104,
},
["[DNT] Fish 3 Ridden"] = {
428105,
},
["[DNT] Fish 4 Ridden"] = {
428106,
},
["鲵鲷小食"] = {
428110,
},
["翻找"] = {
428111,
430471,
432272,
1243817,
},
["水洼"] = {
428114,
},
["Self - Reward World Text [DNT] + Cooldown"] = {
428115,
},
["无限蜡油"] = {
428117,
},
["[DNT] Prototype - Minus Attack"] = {
428118,
},
["熔岩重炮"] = {
449167,
},
["辉煌的荣誉勋章"] = {
428121,
432165,
},
["法夜焦镜"] = {
428124,
},
["[DNT] Spellvis for Dragon Sign Placard 01"] = {
428129,
},
["[DNT] Prototype - Attack 03"] = {
428136,
},
["空间压缩"] = {
428207,
},
["[DNT] Summon Faerie Dragon"] = {
428141,
},
["[DNT]Dragon Green Cast Hand Low"] = {
428145,
},
["低速碰撞"] = {
428147,
428152,
428156,
428157,
428159,
428163,
},
["激发影缚符文"] = {
428153,
},
["[DNT] Test Conversation"] = {
434615,
434617,
434618,
434619,
434620,
434621,
434623,
434813,
434815,
434816,
434817,
434818,
434819,
434821,
434822,
463983,
464222,
},
["[DNT] Prototype - Enemy Spell 01"] = {
428158,
},
["[DNT] Cinder Q'onzu Transformation"] = {
428162,
},
["[DNT] Guardian: Dagran Thaurissan II"] = {
428164,
428165,
},
["[DNT] Guardian: Magni Bronzebeard"] = {
428166,
428167,
},
["[DNT] Scalding Mornbrew Scenario Marker"] = {
428176,
},
["感染增生"] = {
428177,
},
["不稳定亲和"] = {
428179,
},
["热酒"] = {
428180,
429916,
455019,
},
["万能风暴"] = {
428197,
428198,
428199,
},
["[DNT] Summon Spiders"] = {
428185,
},
["蜘蛛崩裂"] = {
428186,
},
["拆解之沙"] = {
428188,
428191,
436523,
436524,
1232807,
1232808,
},
["穆厄扎拉的神像"] = {
428189,
},
["Mueh'zala's Icon [Remove] [DNT]"] = {
428192,
},
["[DNT] Q'onzu Revert Transformation"] = {
428193,
},
["阿努雷洛丝，烈焰启迪的缰绳"] = {
428195,
},
["抛热酒"] = {
428196,
},
["废料颂"] = {
428202,
428204,
428212,
428213,
428242,
428670,
430016,
430017,
},
["蜘蛛歼灭"] = {
428203,
},
["孢子镜像"] = {
428205,
428206,
},
["[DNT] Reset"] = {
428210,
460431,
461729,
463600,
1266955,
},
["[DNT] Durzan Go Away Test"] = {
428211,
},
["[DNT] Prototype - Ability 2"] = {
428214,
428250,
},
["莉莉安随行"] = {
428216,
},
["[DNT] Summon Daughter Validate"] = {
428220,
},
["烛火之庇"] = {
428225,
},
["苦难千疮"] = {
428232,
},
["排放口"] = {
428239,
429467,
445541,
471583,
},
["恶魔之肤"] = {
428241,
432671,
},
["[DNT] Summon Scalding Mornbrew Keg"] = {
428244,
},
["[DNT] Hide Me"] = {
428249,
},
["[DNT] Slippery Missiles"] = {
428253,
428254,
430357,
},
["军械：破龙者的尖刺之锤"] = {
428259,
},
["卑鄙“轨”术"] = {
428268,
429138,
442334,
},
["织造共鸣"] = {
428273,
},
["重置播种收益递减"] = {
428280,
},
["召唤斯卡丁"] = {
428281,
453049,
},
["自身 - 重置播种收益递减"] = {
428282,
},
["Tutorial - Started Q02 [DNT]"] = {
428284,
},
["Accompanied by Vyranoth [dnt]"] = {
428288,
428290,
},
["版本优化"] = {
428292,
},
["三叉戟乱舞"] = {
428293,
428294,
},
["[DNT] Spellvis for Djaradin - Broken Torch 01"] = {
428295,
},
["[DNT] Spellvis for Djaradin - Bloody Mug"] = {
428296,
},
["Dynamite Cosmetic [DNT]"] = {
428298,
},
["[DNT] Spellvis for Djaradin - Ancient Bolt 01"] = {
428299,
},
["[DNT] Spellvis for Djaradin - Deteriorated Banner 01"] = {
428300,
},
["[DNT] Spellvis for Djaradin - Brittle Leather 01"] = {
428303,
},
["[DNT] Spellvis for Djaradin - Dessicated Scroll 01"] = {
428307,
},
["[DNT] Spellvis for Djaradin - Necklace 01"] = {
428310,
},
["[DNT] Spellvis for Djaradin - Amulet 01"] = {
428312,
},
["Accompanied by Vyranoth Cancel  [dnt]"] = {
428314,
},
["[DNT] Spellvis for Djaradin - Trinket 01"] = {
428317,
},
["[DNT] Leper Gnomes Scenario Marker"] = {
428320,
},
["[DNT] Cancel Order Up"] = {
428325,
},
["[DND] Altar Spawn In Effect"] = {
428330,
},
["召唤麻风侏儒"] = {
428333,
428335,
},
["熔火蛰刺"] = {
445205,
},
["[DNT] Scene: Play Placeholder"] = {
428340,
465231,
473863,
1213938,
1216165,
},
["召唤污墨首领"] = {
428346,
428347,
428348,
428349,
428356,
428357,
428590,
},
["邪能咒祈"] = {
428351,
},
["[DNT] Send O.D.I.E. Find Crown"] = {
428368,
},
["[DNT] Summon Scalding Mornbrew Keg - Steam 10+ Seconds (DTM)"] = {
428369,
},
["[DNT] Summon Scalding Mornbrew Keg - Steam 5+ Seconds (DTM)"] = {
428370,
},
["[DNT] Kill Credit: Departure Witnessed"] = {
428371,
},
["[DNT] Tour Credit"] = {
428372,
},
["踢飞！"] = {
428378,
428386,
428418,
430631,
430632,
443826,
454564,
460648,
1214313,
1214314,
1223347,
1223407,
1243709,
1249062,
1249063,
1250046,
1250047,
1252951,
1252977,
1253089,
1292522,
1330890,
},
["Kill Credit to Tap List - Prophet [DNT]"] = {
428385,
},
["惊魂步法"] = {
428387,
428389,
},
["Prepare to Trigger FBB [DNT]"] = {
428390,
},
["Generic - Cannot Follow Player"] = {
428391,
},
["怨毒重构"] = {
428394,
},
["污浊轰击"] = {
428399,
428401,
428406,
428407,
},
["Channel: Ancient Channel Green Magic [DNT]"] = {
428408,
},
["召唤宝藏"] = {
428411,
428432,
430742,
433657,
433661,
452835,
452851,
452852,
462631,
462632,
465330,
469206,
469335,
1213906,
1213907,
1213908,
1213909,
1216180,
1216854,
1217086,
1217428,
1238068,
1247231,
1247232,
1247238,
1247239,
1247240,
1247241,
1247242,
1247243,
1247245,
1247246,
1247248,
1257001,
1257002,
1259133,
1259134,
1259272,
1271461,
1278145,
1278146,
1280878,
1286133,
1294167,
1294169,
1298265,
1299575,
1309593,
1309594,
1309622,
1309623,
1309809,
1314035,
1317775,
1320397,
1322662,
1322663,
1322664,
1322665,
1322666,
},
["打击时间到！"] = {
428412,
},
["咕嘟气泡"] = {
428413,
428414,
},
["奥金尼视界"] = {
428417,
430922,
},
["[DNT] Research - Site 02 - Aura"] = {
428419,
},
["[DNT] Cancel Fishing"] = {
428421,
},
["[DNT] Goggles"] = {
428422,
},
["Maladaar Teleport [DNT]"] = {
428436,
},
["Rope Bindings - Akuda [DNT]"] = {
428443,
},
["[DNT] Pumpkin Ping"] = {
428445,
},
["Spawn Spell - Unique Find Bunny [DNT]"] = {
428446,
},
["Rope Bindings - Otharia [DNT]"] = {
428447,
},
["[DNT] Get Plagued"] = {
428449,
},
["Cancel All Candles [DNT]"] = {
428467,
430876,
},
["Wind Tunnel Visual [DNT]"] = {
428475,
},
["Wind Cower Visual [DNT]"] = {
428476,
},
["醒梦脆弱"] = {
428479,
},
["振奋处刑"] = {
428486,
428487,
428488,
},
["混沌无常"] = {
428492,
},
["[DNT] Rose Buff"] = {
428494,
},
["[DNT] Teleport to Scenario"] = {
428496,
433190,
465496,
},
["炽焰波峰"] = {
428519,
428520,
},
["Ingredient A Visual"] = {
428509,
},
["Ingredient B Visual"] = {
428511,
},
["Ingredient C Visual"] = {
428512,
},
["Ingredient D Visual"] = {
428513,
},
["敬魔仪式"] = {
428514,
},
["溃解灵魂"] = {
428517,
},
["集会所的奥秘"] = {
428518,
},
["陨灭"] = {
428522,
434635,
434636,
},
["Shadow Aura (DNT)"] = {
428529,
},
["Cleanup After Cutscene TPT [DNT]"] = {
428534,
},
["战斗检测"] = {
428539,
437423,
1249144,
},
["和谐平复"] = {
456491,
},
["[DNT] Mythic Add Energy Controller"] = {
428543,
},
["颤动感知"] = {
428546,
428551,
429264,
429276,
431696,
},
["废料块"] = {
428547,
428555,
},
["[DNT] Teleport Out of Scenario Completed"] = {
428550,
},
["Cancel Fire Totem [DNT]"] = {
428552,
},
["[DNT] RP Scene"] = {
428554,
1281314,
1282065,
},
["光耀咒符"] = {
428557,
428595,
},
["Tiki Mask Visual"] = {
428559,
},
["启动盛宴"] = {
428562,
},
["启动狩猎"] = {
428573,
},
["启动围攻"] = {
428574,
},
["启动世界任务"] = {
428575,
},
["启动宝库"] = {
428576,
},
["启动研究员"] = {
428578,
},
["启动嗅味探寻"] = {
428579,
},
["启动弥散"] = {
428580,
},
["启动时光裂隙"] = {
428581,
},
["启动梦涌"] = {
428582,
},
["启动超然盛放"] = {
428583,
},
["启动翡翠奖赏"] = {
428584,
},
["[DNT] Green Hills Scenario Marker"] = {
428585,
},
["Fel Spreader Decal [DNT]"] = {
428586,
},
["奈兰的回响"] = {
428587,
},
["Sparring Aura: Attack2H [DNT] - interruptable"] = {
428592,
},
["双手攻击>战斗创伤 - 可打断"] = {
428593,
},
["污秽洪潮"] = {
428594,
428617,
428619,
428632,
},
["启动后备"] = {
428599,
449866,
},
["冲天怒焰"] = {
428603,
},
["刃以为骨"] = {
428607,
428608,
},
["[DNT] Hold Camera"] = {
428614,
471546,
},
["侵蚀增生光束"] = {
428624,
},
["Stormrider Ping <DNT>"] = {
428630,
},
["[DNT] Giant Robo Rust"] = {
428635,
},
["戴上鲁希卡"] = {
428638,
448177,
},
["无慰不至"] = {
428643,
},
["巧克力狂热"] = {
428653,
},
["活力迸发"] = {
428656,
},
["Cancel All Holding Ingredient Auras [DNT]"] = {
428662,
},
["[DNT]Cosmetic Salute"] = {
428664,
},
["涤荡旋流"] = {
428668,
428672,
428674,
428694,
429332,
431368,
},
["[DNT] Void Zone - Creature Control - Aura - Disable Autoattack"] = {
428671,
},
["11.0 Dungeon - Kobold - Track Indicator - JZM"] = {
428678,
},
["Event if Gilneas Reclaim Q3a/b Both Accepted [DNT]"] = {
428684,
},
["主机在呼唤……"] = {
428704,
},
["[DNT]Create Mini-Boss Location"] = {
428705,
1226845,
1226846,
},
["Group Visible [DNT]"] = {
428712,
},
["[DNT]Kagan Dummy"] = {
428714,
},
["Objective 1 - Step 3 Event [DNT]"] = {
428719,
},
["杂草之环"] = {
428725,
},
["Objective 2- Step 3 Event [DNT]"] = {
428727,
},
["Weed Ring Attacker Ping"] = {
428729,
},
["林中和谐"] = {
428731,
428735,
428737,
},
["套装：德莱尼的传承"] = {
1270287,
},
["套装：塔哈玛特神殿奖念"] = {
428742,
},
["套装：往逝安波里奖念"] = {
428744,
},
["套装：塔哈玛特神殿之耐"] = {
428745,
},
["焚林"] = {
428746,
},
["焰裔"] = {
428748,
428749,
},
["[DNT] Ahh, Bees!"] = {
428752,
},
["[DNT] Druid Owl RP Ability"] = {
428757,
},
["Port [DNT]"] = {
428759,
},
["坐骑阻挡"] = {
428760,
},
["飞羽炸弹"] = {
428766,
},
["已接受援助联军"] = {
428772,
},
["Uninteractible Dummy Spell"] = {
428777,
428778,
},
["获救的雏龙"] = {
428781,
},
["考古学补给"] = {
428790,
},
["Cancel Carrying Supplies [DNT]"] = {
428798,
},
["[DNT]Forge Cosmetic Missile"] = {
428800,
},
["Purified [DNT]"] = {
428808,
},
["Dancing Dreamtalon Kits Summon 2 NE[DNT]"] = {
428810,
},
["Dancing Dreamtalon Kits Summon 3 NW[DNT]"] = {
428811,
},
["Purifier Death [DNT]"] = {
428812,
},
["翩舞梦爪獍"] = {
428814,
428883,
},
["Generic Hint"] = {
428821,
},
["葱郁喷薄"] = {
428822,
428823,
428825,
},
["Dancing Dreamtalon Kits Summon 1 N[DNT]"] = {
428824,
},
["[DNT]Make the Kits Dance"] = {
428833,
},
["[DNT] Licking Salt"] = {
428835,
},
["[DNT] Superbloom Dome Area Trigger Visual"] = {
428862,
},
["Dancing Dreamtalon Kits Summon 1 N BUNNY"] = {
428867,
},
["激活通风系统"] = {
428871,
428877,
},
["[DNT]Dreamtalon Kit 1 Maintain"] = {
428873,
},
["[DNT]Dreamtalon Kit 2 Maintain"] = {
428874,
},
["[DNT]Dreamtalon Kit 3 Maintain"] = {
428876,
},
["[DNT] Summon Tiger"] = {
428882,
},
["碎片风暴"] = {
428884,
},
["泽娜塔的神器速递！"] = {
428891,
},
["裂石打击"] = {
428894,
},
["灰烬毁灭"] = {
428896,
},
["Forsaken Attack [DNT]"] = {
428897,
},
["萌芽梦境秘藏"] = {
428903,
},
["出苗梦境秘藏"] = {
428905,
},
["繁花梦境秘藏"] = {
428906,
},
["被拍卖的纸页"] = {
428910,
},
["刻魂法阵"] = {
428911,
},
["[DNT] Apply Costume"] = {
428923,
471666,
},
["紧攥触须"] = {
428926,
428939,
428942,
},
["批量拍卖"] = {
428928,
428978,
428981,
},
["Cosmetic - Holy Precast and Holy Flash Cast [DNT]"] = {
428945,
},
["故障的安全绳"] = {
428947,
},
["葱郁繁盛"] = {
428948,
428949,
},
["Zenata Delivery Conversationn [DNT]"] = {
428950,
},
["Waxbeard Kill Taunt [DNT]"] = {
428953,
},
["暗焰之影"] = {
428954,
430441,
},
["[DNT] Sprucecrown Beam"] = {
428955,
},
["熔火重拳"] = {
428962,
428963,
},
["暗影重拳"] = {
428965,
428966,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath (Scale 0.75, Up 0.2) - Pets"] = {
428975,
},
["[DNT] Force Walk"] = {
428976,
},
["恶毒诡林"] = {
428987,
428992,
},
["Elemental Death [DNT]"] = {
428990,
},
["拾取纸页"] = {
429004,
},
["变迁气息"] = {
429015,
},
["蜡烛消融"] = {
429019,
},
["[DNT] Summon Mount Set [Dragonriding]"] = {
429022,
},
["通往中心营地的传送门"] = {
429034,
},
["风暴之舞图腾"] = {
429036,
429037,
},
["Stun Visuals - Cloudsong [DNT]"] = {
429042,
},
["倾泻黑暗"] = {
429046,
429047,
},
["胆大的小鸭子"] = {
429053,
},
["狂野的小鸭子"] = {
429055,
},
["末日虫"] = {
429058,
},
["Delay for Stun Visuals - Cloudsong [DNT]"] = {
429059,
},
["[DNT] Fiery Entrance"] = {
429060,
429065,
},
["Transform Invisible [DNT]"] = {
429061,
1281991,
},
["枝叶荟萃"] = {
429062,
},
["魔网牡麋"] = {
429064,
},
["排遣纷扰"] = {
429066,
},
["芳犽幼崽"] = {
429068,
},
["树液啮咬者"] = {
429070,
},
["熔石屏障"] = {
429071,
},
["安尼赫兰的咆哮"] = {
429072,
},
["殷红螺蛳"] = {
429073,
},
["圆石之壳"] = {
429074,
},
["[DNT] Threat Assignment"] = {
429076,
},
["Stun Visuals - Gnarlroot [DNT]"] = {
429080,
},
["穆厄扎拉光环"] = {
429081,
},
["Delay for Stun Visuals - Gnarlroot [DNT]"] = {
429082,
},
["Stun Visuals - Elderbranch [DNT]"] = {
429084,
},
["Delay for Stun Visuals - Elderbranch [DNT]"] = {
429085,
},
["Reset Trigger"] = {
429089,
},
["It's Gonna Blow! [DNT]"] = {
429095,
429096,
},
["[DNT] Invis Vision"] = {
429097,
473228,
},
["不堪重压"] = {
1227181,
},
["Lukou Aura (DNT)"] = {
429100,
},
["主地区场景战役控制器"] = {
429102,
445299,
450755,
},
["主地区场景战役推进"] = {
429104,
445296,
450753,
},
["[DNT] Void Zone - Creature Control - Spawn Spell"] = {
429111,
},
["主地区场景战役封锁"] = {
429112,
445298,
450751,
},
["狱火活力"] = {
429115,
},
["滚筒撞击"] = {
429117,
429120,
429124,
429128,
429930,
},
["[DNT] Periodic Scaling Spawn"] = {
429126,
429371,
429464,
429471,
432097,
432336,
432337,
432342,
433320,
433393,
433394,
436164,
436165,
436166,
436167,
440109,
440110,
440111,
440112,
445775,
445888,
463177,
464057,
1218296,
1234204,
1234205,
1234206,
1234207,
1237383,
},
["[DNT] Summon Envoy Spirit"] = {
429129,
},
["狱火壁垒"] = {
429130,
},
["凝聚睿智的羊皮纸"] = {
429239,
},
["月光变色龙雕文"] = {
429140,
},
["[DNT] Update Phases on Aura Removed"] = {
429148,
},
["Set ImmuneNPC OFF"] = {
429161,
},
["召唤虫语者小贩"] = {
429181,
},
["[DNT] Blazing Soul"] = {
429185,
},
["[DNT] Normal Loot"] = {
429186,
},
["[DNT] Elite Loot"] = {
429187,
},
["[DNT] Rare Elite Loot"] = {
429188,
},
["[DNT] Zone Boss Loot"] = {
429189,
463134,
463142,
},
["浪漫夕阳"] = {
429190,
},
["维持浪漫夕阳"] = {
429191,
},
["仲夜萤火"] = {
429192,
},
["[DNT] Ram Brother Butting"] = {
429193,
},
["维持仲夜萤火"] = {
429194,
},
["Dancer Lukou Aura (DNT)"] = {
429203,
},
["Invisible Channel Beam [DNT]"] = {
429205,
},
["[DNT] Witness Ram Brothers Reunited"] = {
429208,
},
["飞刃勇士"] = {
429211,
},
["[DNT] Sound Smoketest Beam"] = {
429220,
},
["工匠大师护盾"] = {
429231,
429232,
},
["无拘秩序（其他，自身）"] = {
429235,
},
["原祖源生"] = {
429246,
},
["Found Special Rock [DNT]"] = {
429253,
},
["水润浸透"] = {
429648,
429649,
429650,
},
["[DNT] Local Stories Quest Unlock"] = {
429258,
},
["水润滋养"] = {
429262,
},
["救救救救命啊！"] = {
429266,
},
["艾里塔克的防卫"] = {
429268,
429594,
429595,
},
["[DNT] Portal Active"] = {
429269,
},
["古树逢春"] = {
429272,
},
["通往瓦丝琪尔的传送门"] = {
429274,
},
["残忍重创"] = {
429277,
},
["踏实地面"] = {
429279,
},
["Gnarlroot Name Change [DNT]"] = {
429285,
},
["通往瓦尔莎拉的传送门"] = {
429286,
433025,
},
["Elderbranch Name Change [DNT]"] = {
429287,
},
["Cloudsong Name Change [DNT]"] = {
429289,
},
["洛斯卡的神器速递！"] = {
429291,
},
["尼罗宾的神器速递！"] = {
429293,
},
["Nirobin Delivery Conversation [DNT]"] = {
429294,
},
["孤胆无惧"] = {
429296,
},
["Roska Delivery Conversation [DNT]"] = {
429299,
},
["通往德鲁斯瓦的传送门"] = {
429302,
},
["通往时间流的传送门"] = {
429322,
},
["清除制皮光环"] = {
429331,
},
["清除附魔光环"] = {
429333,
},
["清除铭文光环"] = {
429334,
},
["移除躲闪和招架"] = {
429342,
},
["Gilgoblin Cosmetics"] = {
429345,
},
["Return to Default Cosmetic"] = {
429362,
},
["劣等装备之忆"] = {
429376,
},
["斩除"] = {
442424,
},
["[DNT] Hitch"] = {
429392,
},
["[DNT] Heart Visual Aura"] = {
429395,
429397,
},
["[DNT] Heart Visual"] = {
429396,
},
["林地启示"] = {
429402,
},
["[DNT] Defias Bandanas++"] = {
429403,
},
["持久魔效"] = {
429420,
},
["孤胆洞察"] = {
429424,
},
["爆地图腾"] = {
429427,
},
["盛放注能"] = {
429433,
429438,
429474,
},
["搜寻知识！"] = {
429461,
},
["[DNT] Defias Bandanas Quest Activate"] = {
429463,
},
["[DNT] Any Quest Completed"] = {
429466,
},
["噩梦之刺"] = {
429476,
},
["南瓜钩"] = {
429481,
442382,
},
["[DNT] Alliance Approach Harbor"] = {
429482,
},
["Korgran stealthing to cave"] = {
429484,
},
["Fire Conversation [DNT]"] = {
429486,
429915,
429923,
},
["推开石头"] = {
429488,
},
["拔出南瓜"] = {
429489,
},
["一堆碎石"] = {
429490,
429494,
429495,
},
["[DNT] Devour Essence"] = {
429492,
},
["受困"] = {
429498,
453319,
453320,
453321,
453355,
1216466,
},
["Teleport to Rubble [DNT]"] = {
429500,
440763,
},
["Rubble Pile Backup [DNT]"] = {
429502,
},
["Clear Rubble [DNT]"] = {
429506,
429508,
},
["Theater Troupe: OPT-IN Aura [DNT]"] = {
429507,
},
["Reset Auras [DNT]"] = {
429509,
453362,
},
["[DNT] Spellvis for Shovel 01"] = {
429510,
},
["Rock Eject [DNT]"] = {
429512,
},
["[DNT] Spellvis for Blacksmith Hammer 02"] = {
429513,
},
["Rubble Despawn [DNT]"] = {
429514,
},
["[DNT] Spellvis for Test Tube 02"] = {
429515,
},
["[DNT] Question Mark"] = {
429516,
},
["召唤影酸幼虫"] = {
429517,
429518,
},
["皎月呼唤"] = {
1253852,
},
["Korgran walks back home"] = {
429527,
},
["[DNT] Gold Dust++"] = {
429534,
},
["[DNT] Love Letters++"] = {
429535,
},
["噤声齿轮"] = {
452897,
},
["[DNT] Love Letter"] = {
429554,
},
["践踏之鞋"] = {
429558,
},
["Gear Area Trigger"] = {
429562,
429564,
429574,
},
["橙装骗局！"] = {
429569,
429885,
},
["[DNT] Gold Dust Quest Activate"] = {
429571,
},
["[DNT] Love Letters Quest Activate"] = {
429572,
},
["巨力挥击"] = {
429576,
},
["10.7 - promo - WAR Machine - Foil Heal up"] = {
429577,
},
["深渊支配"] = {
429581,
},
["[DNT] Sleepy Sheep Zzzs"] = {
429584,
},
["[DNT] Spellvis for Drakonid Spoon 01"] = {
429585,
},
["[DNT] Spellvis for Drakonid Brush 02"] = {
429587,
},
["[DNT] Spellvis for Garden Shovel 02"] = {
429590,
},
["[DNT] Spellvis for Blacksmith Tongs 01"] = {
429591,
},
["[DNT] Summon Faerin and Anduin"] = {
429605,
},
["[DNT]Beetle Pen Rewards Medium"] = {
429606,
},
["[DNT] Summon Faerin"] = {
429609,
},
["[DNT] Relaxed Sit with Drink"] = {
429612,
430464,
},
["织机迫近"] = {
429615,
429681,
429682,
429684,
},
["妖术图腾"] = {
429622,
},
["巨人神力"] = {
429634,
440989,
},
["巨人威仪"] = {
429636,
},
["武艺专家"] = {
429638,
},
["战斗之潮"] = {
429641,
},
["百战之创"] = {
429642,
},
["长驱直入"] = {
429643,
},
["苦痛常客"] = {
429644,
},
["力威相生"] = {
429645,
},
["活力胸腔"] = {
429646,
},
["娴熟打击"] = {
429647,
},
["[DNT] Cancel Summon Faerin and Anduin"] = {
429653,
},
["[DNT]Award Currency 500 Beetle"] = {
429665,
},
["[DNT] Loom Node"] = {
429669,
},
["烛火"] = {
429670,
429675,
429706,
},
["[DNT] Near a City Guard"] = {
429689,
},
["冷掉的咖啡"] = {
429691,
},
["[DNT] Marker Aura - Searing Gorge"] = {
429693,
},
["剧场事件[NNF]"] = {
429698,
},
["[DNT] Void Zone - Ranged Attacker Behavior Area Trigger Aura"] = {
429703,
},
["[DNT]Snail Go Home Ping"] = {
429705,
},
["[DNT] Void Zone - Ranged Attacker Flee Aura"] = {
429708,
},
["烈焰汇形"] = {
429710,
},
["召唤复制体"] = {
429713,
452115,
1220968,
1224778,
},
["主地区场景战役事件前首领与通告"] = {
429715,
445297,
450750,
},
["狗头人跳跃"] = {
429717,
429718,
429727,
},
["虚空重殴"] = {
1264581,
1271976,
1272295,
},
["[DNT] Void Zone Creature Init"] = {
429738,
},
["雷米"] = {
429739,
451914,
},
["充能的水晶"] = {
429744,
432902,
},
["[DNT] Beetle Health Reset"] = {
429745,
},
["Jaina Channel [DNT]"] = {
429751,
429752,
},
["[DNT]Award Small Amount of Beetle Currency"] = {
429755,
},
["大地弹幕"] = {
429776,
},
["[DNT] Summon ODIE"] = {
429786,
},
["[DNT] Trade District Aura"] = {
429789,
},
["黄铜指虎捶脸"] = {
429799,
},
["布拉克斯的黄铜指虎"] = {
429802,
},
["Survivor Credit [DNT]"] = {
429810,
},
["Void Beam [DNT]"] = {
429814,
451443,
451810,
453198,
1254308,
1263483,
},
["[DNT] 10.2.5 AA Technoscrying - WQ - Cancel Scrying Mode"] = {
429815,
},
["骑乘甲虫"] = {
429816,
},
["检查……"] = {
429832,
},
["[DNT]Egg Sac Spell Visual"] = {
429833,
},
["泰达希尔的回忆"] = {
429873,
},
["泰达希尔之魂"] = {
429874,
431585,
},
["挣脱"] = {
429878,
},
["空气庇护"] = {
429880,
430280,
443868,
443871,
452743,
452746,
},
["可呼吸空气"] = {
429881,
},
["投掷法力药水"] = {
429882,
429883,
},
["启动研究"] = {
429887,
430355,
430889,
430898,
430920,
430933,
},
["[DNT]Controller Cast See Egg Sac"] = {
429888,
},
["[DNT] Surging Growth"] = {
429891,
429981,
430575,
},
["拉恩科纳的抚触"] = {
429893,
},
["[DNT] Mythic Feather Dest Visual"] = {
429897,
},
["纳斯雷萨的幽冥"] = {
429899,
},
["[DNT] Ramulost Rumors Kill Credit Kiespuch"] = {
429901,
},
["科善的暴虐"] = {
429902,
},
["火缚"] = {
452413,
},
["Dagran Credit [DNT]"] = {
429904,
},
["[DNT] Angry Chicken - Auto Attack"] = {
429909,
},
["Soulstone Visual [DNT]"] = {
429912,
},
["[DNT]Player Cast View Egg Sacs"] = {
429914,
},
["炼狱装置"] = {
429917,
},
["[DNT] Witherbark Raptor - Auto Attack"] = {
429918,
},
["[DNT] Target Point"] = {
429922,
},
["咖啡因刺激"] = {
429924,
},
["穴居人猛撞！"] = {
429925,
},
["收获松露"] = {
429927,
},
["投掷解毒剂"] = {
429935,
429938,
},
["魔龙的魔化觉醒纹章"] = {
429945,
},
["守护巨龙的魔化觉醒纹章"] = {
429947,
},
["雏龙的魔化觉醒纹章"] = {
429948,
},
["Arcane Beam [DNT]"] = {
429954,
456511,
},
["[DNT] Ramulost Rumors Kill Credit 3X"] = {
429962,
},
["[DNT] Ramulost Rumors Kill Credit Kinnisant"] = {
429963,
},
["[DNT] Ramulost Rumors Kill Credit Langan"] = {
429964,
},
["[DNT] Ramulost Rumors Kill Credit Fuoleim"] = {
429965,
},
["[DNT] Ramulost Rumors Kill Credit Tofstrun"] = {
429966,
},
["[DNT] Ramulost Rumors Kill Credit Silbarspra"] = {
429967,
},
["[DNT] Ramulost Rumors Kill Credit Buhisan"] = {
429968,
},
["[DNT] Awake"] = {
429977,
},
["[DNT]Make Beetle Animkit"] = {
429978,
},
["挖，小甲虫，快挖！"] = {
429979,
},
["[DNT] Impending Loom"] = {
429986,
430367,
430368,
430369,
430370,
430371,
430372,
},
["狂野飞弹"] = {
429992,
429993,
},
["[DNT] Mysterious Entity"] = {
429994,
},
["[DNT] Slumbering Druid"] = {
429995,
},
["烈焰废料"] = {
430000,
462373,
462376,
},
["深海妖术"] = {
430001,
430634,
452528,
1242668,
},
["Relic Cosmetic [DNT]"] = {
430015,
},
["鱿鱼拉扯完成"] = {
430022,
},
["给埃德霍的铁锹！"] = {
430028,
},
["给埃德霍的书！"] = {
430033,
},
["腐化之种"] = {
430047,
430048,
430050,
430426,
430430,
430431,
432845,
},
["灼烧尖叫"] = {
431887,
431888,
},
["[DNT] Talking Head"] = {
430054,
445173,
464218,
1241054,
1242029,
1245165,
},
["[DNT] Death"] = {
430106,
430158,
430290,
1219173,
1330019,
},
["Working: Using Rope [DNT]"] = {
430111,
},
["Skardyn Void Visual"] = {
430112,
},
["Attack2HL Modified: Rope Pull [DNT]"] = {
430114,
},
["浸水的修理工具箱"] = {
430115,
},
["远距搭乘"] = {
430118,
433180,
436009,
446117,
1286576,
},
["反蜃鱼人火炮"] = {
430119,
430137,
430162,
430176,
},
["[DNT] Challenge to Duel 2"] = {
430122,
},
["备选座位"] = {
430123,
},
["[DNT] Teleport to Golem Factory"] = {
430124,
},
["定向震击"] = {
430129,
430147,
},
["[DNT] Make Durzan Exhausted"] = {
430130,
},
["[DNT] Make Durzan Unexhausted"] = {
430132,
},
["8.0搬运原木"] = {
430135,
},
["后备火炮"] = {
430138,
},
["Blizzcon 2023 Footage Phase (DTM)"] = {
430143,
},
["[DNT]Lost Whelp 1 RP Line Aura"] = {
430144,
},
["[DNT] Void Zone Pirate Captain Visuals"] = {
430151,
},
["[DNT]Lost Whelp 2 RP Line Aura"] = {
430152,
},
["[DNT]Lost Whelp 3 RP Line Aura"] = {
430153,
},
["[DNT]Lost Whelp 4 RP Line Aura"] = {
430154,
},
["[DNT]Lost Whelp 5 RP Line Aura"] = {
430155,
},
["[DNT]Lost Whelp 6 RP Line Aura"] = {
430156,
},
["Conversation Aura: Talk/Point/Cheer [DNT]"] = {
430159,
},
["[DNT] Phase Start Teleport"] = {
430187,
},
["战团升级指导"] = {
430191,
},
["Mueh'zala Ritual (DNT)"] = {
430196,
},
["[DNT] Pogg Kill Credit"] = {
430198,
},
["[DNT] Make Sheep Unexposed"] = {
430200,
},
["[DNT] Rest Fail"] = {
430201,
},
["[DNT] Rest Success"] = {
430203,
},
["采矿车限制"] = {
430207,
},
["紧握"] = {
430209,
},
["东部采矿车控制争夺点单位"] = {
430211,
},
["西部采矿车控制争夺点单位"] = {
430216,
},
["Bubbles (DNT)"] = {
430235,
},
["[DNT] Create Box"] = {
430237,
},
["狂热净化"] = {
430249,
430270,
430545,
},
["丰裕硕果"] = {
430253,
462453,
462939,
462940,
470387,
1239024,
1246779,
1279394,
},
["号令虚空"] = {
432914,
},
["Healed a Soldier [DNT]"] = {
430258,
},
["Ram Carrying Crate [DNT]"] = {
430269,
},
["Ram Pulling Wagon [DNT]"] = {
430271,
},
["[DNT] Bad Liver"] = {
430273,
},
["冰霜涌现"] = {
430274,
},
["阿拉希治疗者"] = {
430281,
},
["套装：吉尔尼斯贵族礼服"] = {
430283,
},
["[PH] Spider"] = {
430294,
430295,
430296,
430297,
},
["[DNT] Reforge Started"] = {
430300,
},
["[DNT] Slag Scatter"] = {
430304,
430305,
430306,
430307,
},
["奇术"] = {
430315,
},
["地下堡"] = {
430317,
1221194,
},
["难度 1"] = {
430319,
448921,
461219,
1260938,
1260939,
1260940,
1286722,
},
["难度 3"] = {
430320,
448923,
461221,
1260946,
1260947,
1260948,
1286967,
},
["难度 4"] = {
430321,
448925,
457771,
1260950,
1260951,
1260952,
1287584,
},
["难度 5"] = {
430322,
448926,
1260954,
1260955,
1287585,
},
["难度 6"] = {
430323,
448927,
1260957,
1260958,
},
["[DNT] Sword Trigger - H"] = {
430326,
},
["[DNT] Hug"] = {
430328,
},
["[DNT] All Done"] = {
430329,
},
["召唤雷米"] = {
430330,
},
["[DNT] Ringing Bell - Right Hand"] = {
430337,
},
["[DNT] Pirate Jump - Grounded Tracker Aura"] = {
430338,
},
["[DNT] Pirate Double Jump - Cast Aura - Calculate Destination"] = {
430339,
},
["给埃德霍的符文！"] = {
430344,
},
["严谨实验"] = {
430345,
},
["Stomp Bugs - Damage Spell [DNT]"] = {
430349,
1246469,
1288327,
},
["Book Bug Stomp Aura [DNT]"] = {
430350,
},
["维修指南"] = {
430765,
},
["Honey Collected [DNT]"] = {
430359,
},
["紧抓"] = {
430360,
430450,
430451,
431061,
431078,
431116,
436272,
449973,
452765,
460783,
462621,
472805,
472821,
472970,
473006,
473007,
473008,
},
["刷骨头"] = {
430361,
},
["Charged Crystal [DNT]"] = {
430365,
},
["[DNT] Ram Brother Permanent FX"] = {
430418,
},
["[DNT] Summon Guardian: Magni Bronzebeard"] = {
430423,
430424,
},
["[DNT] Summon Guardian: Dagran Thaurissan II"] = {
430428,
430429,
},
["[DNT] Streamer Visual"] = {
430446,
},
["正在传送…"] = {
430447,
430448,
},
["[DNT] Pirate Jump - Air Override Aura"] = {
430460,
},
["Runes Appear [DNT]"] = {
430461,
},
["光耀粉碎"] = {
430462,
1280394,
},
["[DNT] Player Appearance Aura - Default"] = {
430467,
},
["[DNT] Pirate Double Jump - Jump Charge Dest"] = {
430468,
},
["Phase Shift Aura [DNT]"] = {
430469,
},
["Item Level"] = {
430470,
},
["浴焰恶怨"] = {
430478,
},
["L2 Credit [DNT]"] = {
430480,
},
["R1 Credit [DNT]"] = {
430481,
},
["R2 Credit [DNT]"] = {
430483,
},
["华美的爱情之船"] = {
430487,
430489,
},
["Lodestone Interact [DNT]"] = {
430490,
},
["风行者的守护"] = {
430498,
430500,
431428,
431429,
444048,
444049,
452425,
452429,
},
["影焰喷吐"] = {
430503,
430507,
431253,
},
["[DNT] ARTC - KAD"] = {
430505,
1248119,
},
["示以明光"] = {
430509,
},
["Ragged Retch [DNT]"] = {
430520,
},
["[DNT] Ephemeral Flora"] = {
430521,
430531,
430547,
430553,
430560,
430562,
},
["[DNT] Smoking"] = {
430527,
},
["Auto-Adjuster Highlight 1. Delay Spell [DNT]"] = {
430528,
},
["幻灭植物"] = {
430533,
},
["[DNT] To Telogrus"] = {
430536,
},
["KC：采矿设备"] = {
430540,
},
["10.2.5 HSAnn - HS Board - Minion Visual"] = {
430544,
},
["Crate Credit [DNT]"] = {
430552,
440439,
440472,
},
["猛力推开"] = {
430555,
},
["10.2.5 HSAnn - Whizbang Portal"] = {
430556,
},
["威兹班出动！"] = {
430557,
},
["出示灯笼"] = {
430558,
},
["KC：开门"] = {
430561,
},
["信号 - 新兵"] = {
430564,
},
["召唤瓦雷尔·斯蒂肖特"] = {
430567,
430568,
},
["[DNT] In Normal Phase"] = {
430569,
},
["携带德拉诺钻石"] = {
430572,
430578,
},
["Draenite Credit [DNT]"] = {
430577,
},
["阿加治疗药水"] = {
430590,
},
["阿加法力药水"] = {
430591,
},
["洞穴住民的挚爱"] = {
430592,
},
["沉眠魂魄血清"] = {
430593,
},
["踏雪无痕饮剂"] = {
430594,
},
["震慑曝光饮剂"] = {
430595,
},
["怪诞之瓶"] = {
430596,
},
["专心致志药水"] = {
430597,
},
["前线药水"] = {
430598,
},
["淬火药水"] = {
430599,
},
["重生猎豹药水"] = {
430600,
},
["淬火侵攻合剂"] = {
430601,
},
["淬火矫健合剂"] = {
430602,
},
["淬火全能合剂"] = {
430603,
},
["淬火精通合剂"] = {
430604,
},
["炼金混沌合剂"] = {
430605,
},
["拆卸箱子"] = {
430609,
},
["救赎恩典合剂"] = {
430612,
},
["专注奇思瓶剂"] = {
430614,
},
["洞察真视瓶剂"] = {
430615,
},
["强化灵巧瓶剂"] = {
430616,
},
["丰收时节瓶剂"] = {
430617,
},
["顺滑祝福"] = {
430618,
},
["顺滑风暴"] = {
430619,
},
["动燃编织"] = {
430620,
},
["动燃磐石"] = {
430621,
},
["不祥召唤"] = {
430622,
},
["不祥阴霾"] = {
430623,
},
["烁光荣耀"] = {
430624,
},
["Scene Placeholder"] = {
430625,
},
["蜡烛之手"] = {
430629,
},
["精力生成"] = {
430633,
},
["贮藏"] = {
430635,
},
["召唤盖雷特·威尔汉"] = {
430637,
430639,
},
["召唤拉莉·法尔克拉"] = {
430640,
430641,
},
["[DNT] Take Gift"] = {
430642,
},
["阿努巴扎尔的信息素"] = {
430649,
440812,
},
["冰风雪人出动！"] = {
430653,
432249,
},
["砰砰博士出动！"] = {
430654,
432251,
},
["帕奇斯出动！"] = {
430656,
432248,
},
["[DNT] Spellvis for Drakonid Blade"] = {
430660,
},
["[DNT] Spellvis for Drakonid Spyglass"] = {
430661,
},
["10.2.5 HSAnn - Whizbang - Despawn Visual"] = {
430662,
},
["[DNT] Credit send"] = {
430665,
437031,
445155,
446347,
448408,
459334,
463649,
463965,
1243625,
1243837,
1244948,
1247727,
1248188,
1252627,
1258674,
1258675,
1258821,
1264965,
1266780,
1275844,
},
["觉醒之霆印记"] = {
430666,
},
["觉醒之烬印记"] = {
430668,
},
["觉醒之梦印记"] = {
430669,
},
["[DNT] Clone clear"] = {
430670,
},
["砰砰机器人出动！"] = {
430675,
430691,
430693,
},
["Soul Ritual [DNT]"] = {
430680,
},
["呼唤神灵"] = {
430682,
},
["Soul Ritual Beam [DNT]"] = {
430688,
},
["Major Finds - Clear All Auras [DNT]"] = {
430689,
},
["拥抱熵能"] = {
430692,
},
["Loa Ritual [DNT]"] = {
430695,
},
["Riverbed Repeatable- Clear All + Despawn + Trading Post Credit [DNT]"] = {
430697,
},
["Cliffside - Clear All + Despawn [DNT]"] = {
430698,
},
["Tower Repeatable- Clear All + Despawn + Trading Post Credit [DNT]"] = {
430699,
},
["Cliffside Repeatable- Clear All + Despawn + Trading Post Credit [DNT]"] = {
430700,
},
["暗影之怀"] = {
430704,
},
["Cliffside Repeatable - Major Find - Clear All + Despawn + Trading Post [DNT]"] = {
430705,
},
["Tower Repeatable - Major Find - Clear All + Despawn + Trading Post [DNT]"] = {
430706,
},
["暗影猎犬"] = {
430707,
},
["Riverbed Repeatable - Major Find - Clear All + Despawn + Trading Post [DNT]"] = {
430708,
},
["障眼烟幕"] = {
430709,
},
["Taxi Visual [DNT]"] = {
430710,
},
["黑暗锁链"] = {
430712,
442391,
442392,
442399,
},
["[DNT] Create Game Object"] = {
430724,
442540,
442796,
442911,
448414,
451972,
462378,
},
["[DNT] Flowers Trigger"] = {
430725,
430960,
},
["[DNT] Bront Kill Credit"] = {
430726,
},
["传送门：馈赠盛典……？"] = {
430728,
430729,
1216696,
1216697,
},
["[DNT] Attention Trigger"] = {
430730,
},
["莉齐喋喋不休"] = {
430731,
},
["她还说个没完"] = {
430732,
},
["我还得熬多久？"] = {
430733,
},
["总算唠完了！"] = {
430734,
},
["伪装：狗头人"] = {
430737,
430738,
431011,
431012,
431023,
},
["首领2回程"] = {
430739,
},
["首领2回程传送"] = {
430740,
},
["[DNT] Pirate Double Jump - Knockback Dest"] = {
430743,
},
["首领3回程"] = {
430744,
},
["首领3回程传送"] = {
430745,
},
["等一等……"] = {
430746,
448350,
458107,
},
["砰砰机器人报道"] = {
430749,
},
["深渊气泡"] = {
430750,
430761,
1289603,
},
["砰砰机器人生成器"] = {
430751,
},
["WQ - COMPLETE - Cancel Scrying AND Track for Trading Post [DNT]"] = {
430752,
},
["[DNT] Pirate Double Jump - Landing Recovery Aura"] = {
430753,
},
["Grant Kill Credit: Taelloch Investigation [DNT]"] = {
430756,
},
["Smite [DNT]"] = {
430759,
},
["[DNT] Throw Pillow"] = {
430763,
},
["Ping: Knock Door A [DNT]"] = {
430766,
},
["奥布雷的远射枪"] = {
430770,
430772,
430775,
430778,
},
["Chapel Phase"] = {
430774,
},
["精华"] = {
430780,
},
["Ping: Knock Door B [DNT]"] = {
430783,
},
["Ping: Knock Door C [DNT]"] = {
430784,
},
["Ping: Knock Door D [DNT]"] = {
430785,
},
["Ping: Knock Door E [DNT]"] = {
430786,
},
["Ping: AT 1 - Enter Town [DNT]"] = {
430787,
},
["Ping: AT 2 - Market Stall [DNT]"] = {
430788,
},
["Ping: AT 3 - Fountain [DNT]"] = {
430789,
},
["Ping: AT 4 - Rubble [DNT]"] = {
430790,
},
["Ping: AT 5 - Forge [DNT]"] = {
430791,
},
["Ping: AT 6 - Tools [DNT]"] = {
430792,
},
["Ping: Interact 1 - Slate [DNT]"] = {
430793,
},
["Ping: Interact 2 - Cart [DNT]"] = {
430794,
},
["艾兹基的小发明"] = {
430795,
430802,
},
["Ping: Interact 3 - Slate [DNT]"] = {
430796,
},
["Ping: Interact 4 - Dead Wildlife [DNT]"] = {
430797,
},
["Ping: Interact 5 - Slate [DNT]"] = {
430798,
},
["熵能惰化"] = {
430799,
},
["Ping: Interact 6 - Slate [DNT]"] = {
430800,
},
["蜡烛信号"] = {
430804,
},
["[DNT] Pirate Jump - Jump Fall Override Aura"] = {
430807,
},
["诱集暗影"] = {
430834,
},
["Loa Ritual Bwonsamdi [DNT]"] = {
430813,
},
["这里好黑啊"] = {
430815,
430819,
438868,
438873,
},
["Memory Despawn [DNT]"] = {
430821,
},
["[DNT] Pirate Double Jump - Face Dest"] = {
430822,
},
["[DNT] Arcane Pop & Dissolve Effect"] = {
430829,
},
["纺丝者的诡谋"] = {
430832,
},
["Jani Aura (DNT)"] = {
430840,
},
["Korgran Running to Terrace"] = {
430842,
},
["KC: Weapon Crate [DNT]"] = {
430845,
},
["Ping Speaker [DNT]"] = {
430848,
431132,
},
["Interact with Weapon Crate [DNT]"] = {
430850,
},
["Lukou Impact (Impact Only - Large) [DNT]"] = {
430853,
},
["[DNT] Oops - H"] = {
430854,
},
["[DNT] Oops - A"] = {
430855,
},
["Ping Speaker via Event [DNT]"] = {
430857,
},
["[DNT] Arcane Pop & Dust Cloud"] = {
430860,
},
["喂养云鸫"] = {
430862,
},
["[DNT] Gurnot Guardian Aura"] = {
430863,
},
["[DNT] Pirate Double Jump - Face Vehicle Air Tracker Aura"] = {
430869,
},
["地下堡测试"] = {
430885,
1223297,
1224507,
1250727,
1265893,
},
["在其他游戏桌附近"] = {
430887,
},
["10.2.5 HSAnn - HS Table - Child Channel"] = {
430891,
},
["Learn Empowered Soaring [DNT]"] = {
430892,
},
["Interact with Weapon Crate 1 [DNT]"] = {
430893,
},
["蜡油吸收"] = {
430894,
},
["[DNT] Letter Trigger"] = {
430897,
},
["[DNT] Yellow Tint"] = {
430899,
430971,
},
["[DNT] Pirate Double Jump - Uncontrollable Speed Air Dodge"] = {
430900,
},
["Interact with Weapon Crate 2 [DNT]"] = {
430901,
},
["Interact with Weapon Crate 3 [DNT]"] = {
430902,
},
["Large Candle Final [DNT]"] = {
430905,
},
["Medium Candle Final [DNT]"] = {
430906,
},
["Small Candle Final [DNT]"] = {
430907,
},
["[DNT] Pirate Double Jump - Land Recovery Impact - Ground"] = {
430908,
},
["[DNT] Pirate Double Jump - Land Recovery Impact - Water"] = {
430909,
},
["[DNT] Dragon Isles - Sound Squisher - Creature Crusher"] = {
430910,
443942,
},
["永久假死（昏迷，无法追踪，免疫，WADead04 Looping at 0%）"] = {
430916,
},
["投掷玻璃瞳孔"] = {
430924,
},
["使用普通卡牌"] = {
430923,
},
["植物"] = {
430934,
},
["疾速升空"] = {
430935,
},
["召唤威尔汉"] = {
430956,
},
["威尔汉同行"] = {
430957,
},
["[DNT] Gave Flowers"] = {
430961,
},
["[DNT] Flowers in Hair"] = {
430962,
},
["[DNT] Fishing"] = {
430963,
1224346,
1224497,
},
["[DNT] Lush Bee Flower"] = {
430964,
},
["[DNT] Lush Lasher Flower"] = {
430965,
},
["旷野热血"] = {
430966,
},
["使用稀有卡牌"] = {
430968,
},
["使用史诗卡牌"] = {
430969,
},
["使用传说卡牌"] = {
430970,
},
["10.2.5 HSAnn - HS Minion  - Transform - Chillwind Yeti"] = {
430972,
},
["10.2.5 HSAnn - HS Table onSpawn"] = {
430973,
},
["[DNT] Void Zone - Grant Experience - Kill Player"] = {
430974,
449492,
449495,
449496,
449499,
},
["斯基特的援助"] = {
430977,
430978,
},
["记忆黏团"] = {
430980,
},
["[DNT] Evil Smashed"] = {
430986,
},
["[DNT] Despawn bugs"] = {
430987,
},
["抖松"] = {
430988,
},
["刺客光环"] = {
430993,
},
["[DNT] Proc Test Reaction"] = {
430994,
},
["[DNT] Aura - Proc Surge Forward"] = {
430995,
},
["[DNT] Fluff Pillow"] = {
430998,
},
["[DNT] Void Zone - Set Next Level Experience"] = {
431002,
},
["[DNT] Bugs"] = {
431004,
},
["[DNT] Aura - Proc Skyward Ascent"] = {
431006,
},
["[DNT] Aura - Proc Whirling Surge"] = {
431007,
},
["被网缠住！"] = {
431014,
},
["信号 - 撤退！"] = {
431016,
},
["10.2.5 HSAnn - HS Minion  - Transform - Grover Tender"] = {
431020,
},
["Cosmetic Aura: Crown"] = {
431021,
},
["召唤布琳泽"] = {
431024,
431025,
432314,
432315,
},
["召唤茉艾拉"] = {
431026,
431027,
435188,
435189,
},
["Candle Convo Ping 1"] = {
431028,
},
["Candle Convo Ping 2"] = {
431029,
},
["Holding Sargerite [DNT]"] = {
431036,
},
["10.2.5 HSAnn - HS Board - Minion Visual - Dies"] = {
431037,
},
["霜火精通"] = {
431038,
},
["冰霜精通"] = {
431039,
},
["火焰精通"] = {
431040,
},
["艾泽拉斯骑手会灵翼幼龙"] = {
431049,
},
["艾泽拉斯骑手会奇想幼龙"] = {
431050,
},
["[DNT] Motes of Storm Rooks"] = {
431053,
},
["[DNT] Stormrider Mount Up"] = {
431054,
},
["[DNT] Remove Motes of Storm Rooks"] = {
431055,
},
["[DNT] Spiral Triburst Fireworks"] = {
431056,
},
["[DNT] Pink Fireworks"] = {
431057,
},
["霜火亲和"] = {
431064,
},
["灌魔结界"] = {
431066,
},
["元素亲和"] = {
431067,
},
["温凉不定"] = {
431068,
},
["缠网残迹"] = {
431070,
455520,
},
["召唤棋子1"] = {
431080,
},
["等温之核"] = {
431095,
},
["焰霜相依"] = {
431105,
431112,
},
["Maintain Summon - Moira [DNT]"] = {
431113,
431114,
431115,
},
["热能调控"] = {
431117,
},
["Maintain Summon - Dagran [DNT]"] = {
431120,
431121,
431122,
},
["Maintain Summon - Apply both Moira and Dagran [DNT]"] = {
431123,
},
["[DNT] Pirate - Scale Aura"] = {
431128,
},
["嚣灵之颚"] = {
431141,
},
["Cancel Summon - Moira and Dagran [DNT]"] = {
431143,
},
["挥砍切换"] = {
431149,
},
["蜡质复制品"] = {
431158,
431160,
431163,
431180,
431211,
459963,
},
["Maintain Summon - stormrook mount 1 [DNT]"] = {
431159,
431502,
431512,
},
["脚踢切换"] = {
431161,
},
["霜火注能"] = {
431166,
},
["召唤棋子2"] = {
431170,
},
["霜火增效"] = {
431176,
431177,
},
["瞬息霜灼"] = {
431178,
},
["蜡像"] = {
431179,
454203,
},
["Summon Elemental [DNT]"] = {
431185,
},
["Steam - Cosmetic - All Versions"] = {
431188,
},
["剧烈温差"] = {
431189,
431190,
},
["离开当前载具，达成目标载具。"] = {
431193,
},
["Steam - Cosmetic - 0d rotation"] = {
431194,
},
["Steam - Cosmetic - 45d rotation"] = {
431196,
},
["Steam - Cosmetic - 90d rotation"] = {
431197,
},
["Steam - Cosmetic - 135d rotation"] = {
431198,
},
["Steam - Cosmetic - 225d rotation"] = {
431199,
},
["Steam - Cosmetic - 270d rotation"] = {
431201,
},
["Steam - Cosmetic - 315d rotation"] = {
431202,
},
["Steam - Cosmetic - Top Angle Versions"] = {
431204,
},
["[DNT] Random Fireworks"] = {
431208,
},
["Lightning Spark - Cosmetic - Top Angle Versions"] = {
431209,
},
["[DNT] Fireworks Glow"] = {
431210,
431215,
},
["Candle Convo Ping 3"] = {
431212,
},
["Create Backup Trigger [DNT]"] = {
431213,
},
["Spawn Portal [DNT]"] = {
431214,
},
["Spawn Portal Large [DNT]"] = {
431217,
},
["[DNT] 11.0 Z1 - Max Level - Storm Rook Sidewinder (RPS)"] = {
431234,
},
["[DNT] Void Zone - Cancel Racial Passives - BRUTE FORCE - Offset Racial Stats"] = {
431235,
},
["虚空存在"] = {
431239,
434208,
},
["虚空明耀"] = {
431240,
431241,
431249,
431259,
434210,
},
["Candle Convo Ping 4 - All Out"] = {
431242,
},
["伪装提醒"] = {
431243,
},
["进入蜡油殿对话信号"] = {
431244,
},
["瓦克西姆斯死亡对话信号"] = {
431245,
},
["进入王座厅对话信号"] = {
431246,
},
["落耳死亡对话信号"] = {
431247,
},
["拥有王冠对话信号"] = {
431248,
},
["火炮开火！"] = {
431255,
},
["任务完成器"] = {
431258,
},
["[DNT]Barn Debris Kill Credit"] = {
431265,
},
["[DNT] Summon Void Monsters"] = {
431267,
431269,
},
["[DNT]Barn Dust Missiles"] = {
431275,
},
["颠簸 - 减速"] = {
431276,
},
["[DNT]Periodic Aura - Barn Dust Missiles"] = {
431279,
},
["瞬息全战团地图"] = {
431280,
},
["烈燃耀焰"] = {
431700,
},
["蜡烛猛击"] = {
431291,
},
["KCtP: Weapon Crate [DNT]"] = {
431292,
},
["Ping Farmers to Equip via Event [DNT]"] = {
431306,
},
["Interact with Weapon Crate - Placing [DNT]"] = {
431307,
},
["[DNT] Large Fire"] = {
431310,
},
["[DNT] 11.0 Z1 - Giant Robot - Homing Missile (RPS)"] = {
431313,
},
["[DNT] Missile Target Strike"] = {
431316,
},
["Weapon Visual Swap [DNT]"] = {
431317,
431327,
431328,
},
["学识炸弹"] = {
431318,
431321,
431343,
431344,
431361,
},
["暗影火盆"] = {
431319,
},
["端详锄头"] = {
431334,
},
["冻结昏迷"] = {
431336,
},
["邪能火盆"] = {
431338,
},
["烈焰火盆"] = {
431339,
},
["[DNT] To Eredath"] = {
431342,
1310415,
},
["触发事件"] = {
431345,
},
["提莎坦外套"] = {
431346,
},
["Dump Area Trigger"] = {
431347,
1220532,
},
["[DNT] Pirate Double Jump - Landing Recovery Jump Override"] = {
431351,
},
["[DNT] Pirate Double Jump - Knockback Gravity"] = {
431356,
},
["[DNT] Alleria Shoots Bow - Missile"] = {
431363,
443861,
443863,
443873,
1233608,
1233872,
},
["[DNT] Pirate Double Jump - Lock Player Jump Action"] = {
431367,
},
["带着小运"] = {
431370,
},
["卷绳"] = {
431371,
},
["端详提灯"] = {
431374,
},
["卫兵立正"] = {
431378,
1279959,
1279960,
},
["端详背包"] = {
431379,
},
["区域检测"] = {
431385,
431387,
448641,
},
["跳上交通"] = {
431400,
431403,
},
["荡！"] = {
431401,
446126,
},
["曙光意志"] = {
431467,
},
["[DNT] Set Faction Reputation"] = {
431408,
431409,
434530,
434728,
434960,
434961,
434962,
434963,
436709,
436710,
436711,
436712,
436714,
442193,
442194,
444927,
},
["[DNT] Decoration"] = {
431410,
},
["[DNT] TEMPLATE - Set Faction Rep - Friendly"] = {
431411,
},
["[DNT] TEMPLATE - Set Faction Rep - Hostile"] = {
431412,
},
["10.2.5 HSAnn - Boss Fight - Trash Mob Dies"] = {
431417,
},
["复活残骸"] = {
431420,
431421,
},
["踏雪无痕"] = {
1293335,
},
["山猫束带"] = {
431430,
},
["Runic Circle [DNT]"] = {
431431,
},
["德莱尼仪式服"] = {
431434,
},
["召唤呼洛克"] = {
431437,
431440,
},
["魔典"] = {
431439,
},
["Stone Trigger Visual [DNT]"] = {
431445,
},
["Guard Reassurance Choice Ping 01"] = {
431453,
},
["Guard Reassurance Choice Ping 02"] = {
431454,
},
["Guard Reassurance Choice Ping 03"] = {
431455,
},
["Guard Reassurance Choice Ping 04"] = {
431456,
},
["狂热辩护"] = {
431463,
},
["圣殿骑士的守望"] = {
431464,
431469,
},
["召唤扑影者"] = {
431471,
431472,
},
["Hidden Aura [DNT]"] = {
431475,
},
["投掷火绒盒"] = {
431485,
},
["晨曦塔之光"] = {
431486,
441966,
},
["[DNT] 11.0 Z1 - Theater - Award Participation (RPS)"] = {
431490,
469235,
},
["污邪斩击"] = {
431491,
},
["幻象诱饵"] = {
431495,
431521,
431528,
445131,
445135,
445136,
463312,
463313,
},
["指示载具施放幻象"] = {
431499,
445128,
},
["法力之球"] = {
440975,
},
["萌发的回忆"] = {
431503,
431506,
431509,
},
["古怪的烟气"] = {
431504,
},
["见证回忆"] = {
431505,
431507,
431508,
},
["蜃鱼人诱饵生物阿尔法"] = {
431511,
452170,
},
["[DNT] Void Zone - Teleport - Lobby"] = {
431514,
},
["[DNT] Void Zone - Teleport - Game"] = {
431515,
},
["Maintain Summon - stormrook mount 2 [DNT]"] = {
431523,
431524,
431525,
},
["古怪的容器"] = {
431530,
431545,
},
["倾天圣威"] = {
431533,
431536,
},
["[DNT] Holding Flowers"] = {
431535,
},
["精准之威"] = {
431548,
},
["救赎呼嚎"] = {
431550,
},
["天降忿怒"] = {
431551,
},
["霸凌"] = {
431554,
431555,
431558,
431561,
440022,
440023,
440026,
},
["碎裂髋骨"] = {
431569,
},
["吞吃血肉"] = {
431571,
442794,
},
["钙化虫草"] = {
431578,
},
["Visual: Impaled Human"] = {
431580,
},
["涂绘"] = {
431586,
431616,
444022,
445631,
445779,
1231753,
1239195,
1257125,
1272819,
},
["对话启动"] = {
431590,
},
["艾泽拉斯档案馆：河床、协调观察站和失落图书馆挖掘场"] = {
431591,
},
["艾泽拉斯档案馆：翼尉栖地，禁忌离岛挖掘场"] = {
431592,
},
["艾泽拉斯档案馆：龙颅岛，禁忌离岛挖掘场"] = {
431593,
},
["艾泽拉斯档案馆：艾姬拉瞭望台，查拉雷克洞窟挖掘场"] = {
431594,
},
["艾泽拉斯档案馆：奈萨里奥之视，查拉雷克洞窟挖掘场"] = {
431595,
},
["推车"] = {
431596,
459047,
459048,
},
["击碎光耀残渣"] = {
431597,
431598,
},
["召唤同伴"] = {
431599,
},
["炸药！"] = {
431603,
431609,
447288,
},
["[DNT] Unpainted Scenery"] = {
431607,
},
["Grant Kill Credit: Interact 1 - Slate [DNT]"] = {
431614,
},
["[DNT] Theater - Painter (RPS)"] = {
431626,
},
["[DNT] Theater - Cancel Painter (RPS)"] = {
431627,
},
["Grant Kill Credit: Interact 2 - Minecart [DNT]"] = {
431628,
},
["[DNT/UNUSED] AICast"] = {
431629,
},
["[DNT] Glitched"] = {
431631,
},
["Grant Kill Credit: Interact 3 - Slate [DNT]"] = {
431632,
},
["Grant Kill Credit: Interact 4 - Dead Creature [DNT]"] = {
431634,
},
["残暴戳刺"] = {
431639,
451238,
451239,
},
["Grant Kill Credit: Interact 5 - Slate [DNT]"] = {
431642,
},
["炉之石"] = {
431644,
},
["Grant Kill Credit: Interact 6 - Slate [DNT]"] = {
431646,
},
["Grant Kill Credit: Knock on Door E [DNT]"] = {
431661,
},
["引导：目标的黑暗之水魔法"] = {
431665,
452280,
},
["Void Zone - Loot Chest - Kill Credit and Object Tracker"] = {
431671,
},
["啾鸣念诵"] = {
431674,
},
["鹿壳虫信息素"] = {
431682,
},
["飞虫信息素"] = {
431686,
},
["崇高使命"] = {
431687,
},
["阴织桎梏"] = {
431697,
456866,
},
["[DNT] Challenge Arathi Recruit"] = {
431701,
},
["反向施法：挑战阿拉希新兵"] = {
431703,
},
["覆写"] = {
431710,
431712,
431797,
},
["流丝锋线"] = {
431714,
},
["命运丝线"] = {
443590,
},
["[DNT] Credit"] = {
431717,
460776,
462022,
464737,
1240317,
1253823,
1258369,
1266532,
1268776,
1287502,
1293676,
},
["召唤的蛛形地雷"] = {
431719,
},
["[DNT] Theater - Carver (RPS)"] = {
431728,
},
["[DNT] Theater - Cancel Carver (RPS)"] = {
431729,
},
["圣神征旅"] = {
431730,
461926,
},
["Cliffside Complete - Clear All + Despawn [DNT]"] = {
431736,
},
["Tower Complete - Clear All + Despawn [DNT]"] = {
431737,
},
["Riverbed Complete - Clear All + Despawn [DNT]"] = {
431738,
},
["招募……"] = {
431739,
},
["任务清理"] = {
431759,
},
["Grant Kill Credit: Investigate Cry for Help [DNT]"] = {
431763,
},
["播放RTC：麦格尼保护达格兰"] = {
431764,
1267075,
},
["蛛网引导"] = {
431770,
},
["Create Area Trigger [DNT]"] = {
431780,
431784,
431787,
432066,
432067,
432166,
434703,
452878,
452880,
452886,
457019,
458202,
466711,
467288,
474405,
1215160,
},
["枪 - 内森测试"] = {
431782,
},
["11.0 Z1 - Q02 - Accept - Korgran (YGR)"] = {
431786,
},
["永久假死（昏迷，无法追踪，免疫）"] = {
431790,
441883,
441884,
},
["竞速时间：地狱火急行"] = {
431798,
},
["竞速时间：盘牙险道"] = {
431799,
},
["竞速时间：刀锋乱斗"] = {
431800,
},
["竞速时间：塔拉裂隙"] = {
431801,
},
["竞速时间：荆刺高地突击赛"] = {
431802,
},
["竞速时间：奥金顿起落赛"] = {
431803,
},
["竞速时间：风暴要塞飞掠"] = {
431804,
},
["竞速时间：沙塔斯城悠游"] = {
431805,
},
["竞速时间：影月谷急冲"] = {
431806,
},
["竞速时间：生态圆顶远游"] = {
431807,
},
["竞速时间：战槌狂欢"] = {
431808,
},
["竞速时间：斯克提斯越野赛"] = {
431809,
},
["竞速时间：魔能熔池喧嚣"] = {
431810,
},
["Update Player Phase/Auras and Tracking Quest [DNT]"] = {
431814,
},
["倚靠"] = {
431815,
1286439,
},
["石拳食人魔出动！"] = {
431817,
432250,
},
["蛮兵出现"] = {
431818,
},
["表演"] = {
431819,
},
["召唤燃灯者小舟"] = {
431822,
431823,
444969,
444971,
447507,
447509,
447511,
},
["一把活力魔龙的酣梦纹章"] = {
431825,
},
["收割者零件"] = {
431828,
431830,
431837,
},
["召唤燃灯者小舟，重置"] = {
431831,
442145,
442154,
447524,
447527,
447528,
448059,
448070,
},
["[DNT] Kobold Steals Sack"] = {
431836,
},
["[DNT] Player Appearance Aura - Party Leader"] = {
431838,
},
["加料"] = {
431847,
},
["跟我走"] = {
431848,
},
["[DNT] EAB Spot Transport"] = {
431850,
432641,
432826,
432833,
447263,
},
["战斗信号"] = {
431854,
436276,
459361,
},
["主控制设备"] = {
431855,
},
["莫测钻探机"] = {
431860,
},
["恒常不变"] = {
431864,
},
["[DNT] Summons Ride Skiff"] = {
431866,
441170,
441997,
442049,
442050,
447924,
447925,
},
["召唤菲琳"] = {
431871,
439068,
},
["[DNT] 11.0 Z1 - Theater - Award Participation to Target - 1 (RPS)"] = {
431877,
},
["[DNT] Void Zone - Grant Experience - Kill Creature - T0"] = {
431878,
},
["[DNT] Void Zone - Grant Experience - Kill Creature - T1"] = {
431879,
},
["[DNT] Void Zone - Grant Experience - Kill Creature - T2"] = {
431880,
},
["热血激昂"] = {
431881,
},
["翻滚酒桶"] = {
1256058,
},
["[DNT] Blunted Weapons Collected"] = {
431889,
},
["[DNT] Theater - Weapon Collector (RPS)"] = {
431890,
},
["[DNT] Theater - Cancel Weapon Collector (RPS)"] = {
431891,
},
["小型钥焰"] = {
431892,
436047,
436048,
},
["携带燧酿"] = {
431895,
437165,
},
["吵闹喧哗"] = {
431896,
431897,
452418,
},
["燧酿飞掷"] = {
431902,
431906,
},
["扬升侦测"] = {
431920,
},
["[DNT] Barrel Explosion - On Hit"] = {
431923,
},
["除蜡"] = {
431924,
},
["Quest Objective Push [DNT]"] = {
431928,
431956,
},
["Convoy move Timer [DNT]"] = {
431929,
431955,
},
["[DNT] Trigger Faerin and Anduin to Despawn"] = {
431933,
},
["缠网逃脱"] = {
431934,
431935,
},
["燃灯者的祝福"] = {
431936,
431937,
},
["[DNT] Pirate Double Jump - Lock Player Jump Action - Ground Cancel"] = {
431938,
},
["[DNT] Barrel Roll - Cancel"] = {
431940,
},
["[DNT] Barrel Roll - Area Trigger Collider"] = {
431943,
},
["吵闹的主顾"] = {
431948,
1256706,
},
["召唤工虫"] = {
431960,
449072,
449074,
449077,
458271,
458273,
458274,
1285810,
},
["飞行之蜡"] = {
431968,
431997,
432000,
},
["合剂"] = {
431970,
},
["[DNT] Win BULL-E"] = {
431976,
},
["[DNT] Win Barrels o' Fun"] = {
431977,
},
["采矿车探测器"] = {
431978,
},
["Phase Out"] = {
431979,
},
["标记周边区域"] = {
431983,
},
["[DNT] Theater - Set Striker (RPS)"] = {
431986,
},
["[DNT] 11.0 Z1 - Theater - Award Participation - 10 (RPS)"] = {
431987,
},
["[DNT] Theater - Cancel Striker (RPS)"] = {
431988,
},
["Phase Out (Delay Trigger)"] = {
431989,
},
["标记周边区域（2）"] = {
432010,
},
["蛮力之牙"] = {
432028,
},
["剧毒之獠"] = {
1299187,
},
["恐吓劈斩"] = {
432035,
432036,
},
["燃烛疗愈"] = {
432038,
},
["竞速时间：无赖港滑翔"] = {
432043,
},
["竞速时间：匕鞘湾突进"] = {
432044,
},
["竞速时间：黑水漫游"] = {
432045,
},
["竞速时间：祖达克寒风赛"] = {
432046,
},
["竞速时间：造物者马拉松"] = {
432047,
},
["竞速时间：晶歌颠簸赛"] = {
432048,
},
["竞速时间：龙骨伏龙赛"] = {
432049,
},
["竞速时间：堡垒突围赛"] = {
432050,
},
["竞速时间：索拉查狂欢"] = {
432051,
},
["竞速时间：地热短途赛"] = {
432052,
},
["菲琳 - 生成光环"] = {
432053,
},
["竞速时间：古达克急行赛"] = {
432054,
},
["竞速时间：考达拉攀越赛"] = {
432055,
},
["[DNT] Void Zone - Creature Control - Aura - Rare Tracker"] = {
432057,
},
["污染粘液"] = {
432074,
},
["[DNT] Whizbang Kill Credit"] = {
432081,
},
["喷水器"] = {
432090,
},
["[DNT] 10.2 - Weekly Seed Wrapper Quest Flagger"] = {
432102,
},
["[DNT] - Seedbloom Grant Spell"] = {
432104,
},
["[DNT] Creature Storm Aura"] = {
432107,
},
["[DNT] Hold Picket Sign - Right Arm"] = {
432108,
},
["[DNT] Hold Picket Sign - Left Arm"] = {
432111,
},
["[DNT] Creature Storm Fly"] = {
432112,
},
["宇宙奇点"] = {
447504,
},
["邪恶顺劈"] = {
432220,
},
["基岩投掷"] = {
432121,
432122,
},
["10.2.5 HSAnn - HS Minion  - Transform - Ancient of Lore"] = {
432123,
},
["10.2.5 HSAnn - HS Minion  - Transform - Baron Geddon"] = {
432126,
},
["10.2.5 HSAnn - HS Spell  - Buff - Blessing of Kings"] = {
432128,
},
["Dragonriding: AdvFlyFlapUp - Mounted (One-Shot) [DNT]"] = {
432157,
},
["Dragonriding: AdvFlyDown (+AdvFlyDownEnd) - Mounted [DNT]"] = {
432158,
},
["警报"] = {
432159,
},
["Event if Ch3 Q05a/b Both Accepted [DNT]"] = {
432169,
},
["跳伞"] = {
432172,
},
["指引部队"] = {
432173,
},
["Mark Target (DNT)"] = {
432174,
432175,
},
["Carrying A Box [DNT]"] = {
432176,
},
["投掷燧酿"] = {
434573,
},
["Dragonriding: AdvFlyRollEnd >AdvFlyDown (+AdvFlyDownEnd) - Mounted [DNT]"] = {
432184,
},
["Unwanted Heroes Personal Phase [DNT]"] = {
432188,
},
["Channel Void Bubble [DNT]"] = {
432192,
432200,
432201,
465601,
},
["炽热响嗝"] = {
432203,
},
["谐意盆景"] = {
432204,
},
["[DNT] Pick Up Loot Animation"] = {
432221,
},
["[DNT] Standing Still With Cane"] = {
432224,
},
["[DNT] Killed a Lynchpin"] = {
432230,
},
["解救追悼看护者"] = {
432244,
},
["呼叫布莱恩"] = {
432245,
433122,
440350,
440351,
},
["[DNT] Pirate Recovery Aura"] = {
432267,
},
["[DNT] Wheelchair"] = {
432278,
432279,
},
["[DNT] Wheels"] = {
432280,
},
["[DNT] Cancel Wheelchair"] = {
432282,
},
["[DNT] Wheelchair Moving"] = {
432283,
},
["[DNT] Wheelchair Still"] = {
432284,
},
["High Speaker Guard Ping [DNT]"] = {
432285,
},
["[DNT] Standing + Talking With Cane"] = {
432287,
},
["Whizbang Area Trigger"] = {
432307,
},
["Whizbang Track Taplist and Kill Credit"] = {
432309,
},
["[DNT] Cane Standing"] = {
432311,
},
["格外敏锐"] = {
432313,
},
["Carrying Crate [DNT]"] = {
432316,
432319,
435275,
436812,
464262,
1216926,
1297047,
},
["Channel: Lava Orb (Above Head - Omni) [DNT]"] = {
432318,
},
["[DNT] Adventurer Class Double Jump Visuals HARDCODED"] = {
432320,
},
["[DNT] Cane Walking"] = {
432321,
},
["[DNT] Cane"] = {
432322,
},
["[DNT] Creature - Attack Cooldown"] = {
432327,
},
["Guardian Brinthe Ping [DNT]"] = {
432331,
},
["艾恩颂负伤"] = {
432335,
432358,
},
["[DNT] Periodic Scaling Summons"] = {
432343,
432344,
432345,
432346,
1288017,
1288019,
1288022,
1288023,
1288025,
1288026,
},
["Teleport Cosmetic [DNT]"] = {
432349,
},
["火盆信号"] = {
432354,
432390,
440891,
440932,
},
["Azeek on Shoulder [DNT]"] = {
432355,
},
["Teleport Cosmetic to Shoulder [DNT]"] = {
432357,
},
["巨型残留物"] = {
432359,
432361,
432621,
432622,
443119,
443120,
443178,
},
["炽燃的火盆"] = {
432391,
432392,
},
["[DNT] Convince Actor 01A"] = {
432395,
},
["[DNT] Convince Actor 02A"] = {
432396,
},
["[DNT] Theater - Cancel Actors Dispute (RPS)"] = {
432399,
},
["[DNT] Convince Actor 02B"] = {
432400,
},
["[DNT] Convince Actor 02C"] = {
432401,
},
["锁颚之咬"] = {
432406,
},
["10.2.5 HSAnn - HS Spell  - Attack - Arcane Shot"] = {
432408,
},
["[DNT] Convince Actor 02D"] = {
432409,
},
["[DNT] Convince Actor 01B"] = {
432410,
},
["[DNT] Convince Actor 01C"] = {
432411,
},
["[DNT] Convince Actor 01D"] = {
432412,
},
["蛛网鞭笞"] = {
432414,
},
["背义打击"] = {
432416,
},
["[DNT] Life Beam"] = {
432418,
},
["勇猛合剂"] = {
432429,
},
["残暴顺劈"] = {
432432,
},
["[DNT] Void Zone - Grant Experience - Kill Creature - T2 - Rare Elite"] = {
432436,
},
["燃炎之惧"] = {
1249422,
},
["蛛魔卵"] = {
432451,
459303,
},
["[DNT] Remove a Poster"] = {
432453,
},
["瘙痒之水"] = {
432458,
},
["摧枯拉朽复仇者"] = {
432460,
},
["圣锤降罚"] = {
432463,
1224051,
},
["10.2.5 HSAnn - HS Spell  - Buff - Preparation"] = {
432464,
},
["10.2.5 HSAnn - HS Spell  - Buff - Jive Insect"] = {
432469,
},
["救赎恩典"] = {
432475,
},
["[DNT] Read Message"] = {
432476,
},
["[DNT] Create Message"] = {
432477,
},
["神圣军备覆盖"] = {
432478,
1289922,
1289943,
},
["Event to spawn mage [DNT]"] = {
432481,
436282,
},
["Mage Arrival [DNT]"] = {
432483,
},
["萨齐"] = {
432803,
},
["[DNT] Ping Guardian Alleria"] = {
432489,
443000,
},
["灼热之斧"] = {
432493,
432751,
432753,
432755,
},
["鸭子伪装"] = {
434348,
},
["10.2.5 HSAnn - Table - Stool - Aura"] = {
432498,
},
["Trigger RTC and apply Combat Phase [DNT]"] = {
432500,
},
["Naaru Cosmetic [DNT]"] = {
432501,
},
["域外驰骋"] = {
432503,
},
["复原植物"] = {
432504,
432505,
},
["10.2 Dream - World Boss- Aurostor - Push Loot on WQ Complete [DNT] - UNUSED"] = {
432521,
},
["[DNT] Change Name"] = {
432524,
},
["[DNT] Actor Dispute Delay 01B"] = {
432533,
},
["[DNT] Actor Dispute Resolved 01"] = {
432534,
},
["[DNT] Actor Dispute Resolved 02"] = {
432535,
},
["[DNT] Actor Dispute Delay 02B"] = {
432536,
},
["抛投垃圾"] = {
432540,
},
["爆裂铁蒺藜"] = {
432542,
432544,
432758,
432761,
432763,
440628,
440629,
450015,
450024,
450026,
450027,
450028,
450029,
450030,
450032,
450033,
450035,
},
["[DNT] Despawn Channel Target"] = {
432543,
},
["Cultist Death [DNT]"] = {
432545,
},
["[DNT] Name/Title Override - Aspects"] = {
432548,
432552,
432554,
432556,
432557,
432560,
},
["燧石和火绒"] = {
432561,
1272120,
},
["狂怒具象"] = {
432563,
},
["水下屏障"] = {
432566,
432570,
},
["没有任务"] = {
432567,
432683,
},
["[DNT] Return"] = {
432572,
},
["怒火平息"] = {
432574,
},
["等候室"] = {
432575,
},
["Guardian Ping [DNT]"] = {
432584,
432587,
432588,
1215187,
1215188,
1215189,
1215190,
1215191,
1215192,
},
["骑乘鼹鼠人"] = {
432590,
432591,
},
["炮灰"] = {
432593,
},
["法夜形态"] = {
448906,
},
["Dig Visual: Urn (Sm)"] = {
432599,
},
["[DNT] Kill Credit - Golden Egg"] = {
432604,
},
["无际愤怒"] = {
432615,
},
["捐献巨型残留物"] = {
432623,
432632,
},
["公允裁定"] = {
432626,
432629,
},
["苍空之慧"] = {
432630,
},
["[DNT] Start RP"] = {
432634,
433370,
1223683,
1223684,
1224069,
1224071,
1254315,
1254316,
1271659,
1271664,
1271665,
1272156,
1279345,
1279346,
},
["[DNT] Lukou Visual"] = {
432635,
},
["[DNT] Lukou Transport Aura"] = {
432636,
},
["[DNT] Throw Rotten Apple"] = {
432649,
},
["[DNT] Weaver Rep Turn-In"] = {
432669,
434577,
434583,
434804,
434805,
434806,
434807,
},
["召唤刃嘴虫"] = {
432670,
},
["Cosmetic Transform [DNT]"] = {
432672,
437483,
438307,
438314,
},
["窃夺战利品"] = {
432673,
},
["暗影溃击"] = {
432675,
},
["召唤掠夺者"] = {
432676,
432677,
},
["掘地撤离"] = {
432678,
},
["搜刮残余物"] = {
432684,
432780,
},
["拥抱虚空"] = {
456468,
},
["训练法术 - 开始对话"] = {
432809,
},
["Visual: Faerin Channeled shield"] = {
432819,
},
["鲨鱼伏击泰尔"] = {
432820,
432823,
432853,
},
["不惧妖邪"] = {
1265541,
},
["终愿神像"] = {
432842,
458053,
459028,
459029,
459033,
459034,
459038,
459039,
},
["暗影联结"] = {
432847,
},
["Ping: Foreman's office found [DNT]"] = {
432849,
},
["训练法术 - 显示光环"] = {
432850,
},
["训练法术 - 隐形光环"] = {
432851,
},
["训练法术 - 决斗效果"] = {
432852,
},
["[DNT] On Throw Flowers"] = {
432858,
},
["[DNT] Theater - Cancel Throw Flowers (RPS)"] = {
432860,
},
["Grant Kill Credit: Office object investigated [DNT]"] = {
432861,
},
["微末壁垒"] = {
432868,
432870,
432874,
432905,
432953,
448352,
448354,
448370,
},
["10.2.5 HSAnn Send Mailer"] = {
432869,
},
["黑血之球"] = {
443029,
},
["Dig Visual: Jaw Bone (Med)"] = {
432880,
},
["Dig Visual: Tuskarr Figurine (Lg)"] = {
432881,
},
["Dig Visual: Tuskarr Box (Sm)"] = {
432882,
},
["Dig Visual: Tuskarr Dummy (Med)"] = {
432883,
},
["建造窗口：阿加合剂大锅"] = {
432884,
},
["Dig Visual: Statue Foot (Lg)"] = {
432885,
},
["[DNT] Ping Arathi Captive"] = {
432886,
},
["Dig Visual: Smith Hammer (Med)"] = {
432887,
},
["Dig Visual: Djaradin Jar (Sm)"] = {
432889,
},
["Dig Visual: Djaradin Tablet (Lg)"] = {
432890,
},
["Algari Flask Cauldron Tracker (DNT)"] = {
432893,
432894,
},
["[DNT] Summon Guardians: Magni & Dagran"] = {
432900,
},
["黏稠黑暗"] = {
441222,
},
["渊歌共鸣"] = {
432926,
432928,
},
["Carry Egg basket [DNT]"] = {
432927,
441480,
},
["Create Flask of Tempered Aggression (DNT)"] = {
432930,
432937,
432944,
},
["Create Flask of Tempered Swiftness (DNT)"] = {
432931,
432938,
432945,
},
["Create Flask of Tempered Versatility (DNT)"] = {
432932,
432939,
432946,
},
["Create Flask of Tempered Mastery (DNT)"] = {
432933,
432940,
432947,
},
["Create Flask of Alchemical Chaos (DNT)"] = {
432934,
432941,
432948,
},
["Create Flask of Rampant Toxicity (DNT)"] = {
432935,
432942,
432949,
},
["Create Flask of Saving Graces (DNT)"] = {
432936,
432943,
432950,
},
["营救受伤的土灵"] = {
432955,
},
["[DNT] Kevo ya Siti's Empowerment"] = {
432956,
432983,
},
["Drew's Test Reverse Cone"] = {
432958,
432961,
},
["阿加合剂大锅"] = {
432962,
},
["阿加药水大锅"] = {
432963,
},
["预警尖鸣"] = {
432967,
},
["相位贯突"] = {
435403,
446819,
},
["Prayer Visual [DNT]"] = {
432970,
},
["Gunked! [DNT]"] = {
432986,
},
["冷酷战驹"] = {
432990,
},
["亲如手足"] = {
432992,
},
["流线轮廓圣物"] = {
432994,
439688,
439732,
440951,
459121,
459122,
459123,
459124,
459125,
459126,
459127,
459128,
459129,
459130,
459131,
459132,
},
["[DNT] Activate Keg Taps"] = {
432996,
},
["[DNT] Deactivate Keg Taps"] = {
432997,
},
["深掘打击"] = {
433002,
},
["[DNT]End Fight"] = {
433004,
433005,
467189,
467190,
},
["锻炉的祝福"] = {
434255,
},
["通往海加尔山的传送门"] = {
433018,
},
["传送至黑海岸"] = {
433020,
},
["通往黑海岸的传送门"] = {
433023,
},
["[DNT] Safe Landing + Movement Slow"] = {
433032,
},
["[DNT] On Actor Dispute"] = {
433034,
},
["[DNT] Theater - Cancel Actor Dispute (RPS)"] = {
433035,
},
["[DNT] Void Zone Quest Step Complete"] = {
433036,
},
["通往贝拉梅斯的传送门"] = {
433038,
433049,
433056,
433175,
433911,
444644,
444649,
444655,
444658,
444663,
1252942,
},
["[DNT] Large Site - Pick Stones - Rock Visual"] = {
433039,
},
["蜃影步"] = {
433040,
444915,
},
["苍白幻象"] = {
433041,
444928,
},
["死疽终末"] = {
433054,
433057,
445252,
},
["满满一包石头"] = {
433061,
},
["Cancel Rock Backpack [DNT]"] = {
433062,
},
["Carry Ribbon [DNT]"] = {
433069,
},
["Fishing (Blue Fishing Pole + Azsuna Bobber) [DNT]"] = {
433070,
},
["炉石胜利"] = {
433071,
},
["Fishing (Blue Fishing Pole + Suramar Bobber) [DNT]"] = {
433073,
},
["炉石失败"] = {
433074,
},
["Fishing (Bamboo Fishing Pole + Valsharah Bobber) [DNT]"] = {
433075,
},
["公式之勇"] = {
433087,
},
["10.2.5 HSAnn - HS Minion  - Transform - Ragnaros"] = {
433092,
},
["[DNT] Highlight Aura"] = {
433093,
1268725,
},
["10.2.5 HSAnn - HS Minion  - Transform - Abomination"] = {
433101,
},
["10.2.5 HSAnn - HS Minion  - Deathrattle - Abomination"] = {
433103,
},
["[DNT] Character Fix"] = {
433108,
},
["加尼的祝福"] = {
433109,
},
["重生点"] = {
433110,
1248809,
},
["点眼睛"] = {
433112,
433488,
433490,
433492,
433495,
433498,
},
["负焰者"] = {
433114,
466730,
466731,
466733,
467320,
467324,
467325,
1237817,
},
["[DNT] Ping Arathi Area Trigger Holder"] = {
433118,
1224482,
1263290,
},
["[DNT] Teleport: Skip Scenario"] = {
433119,
},
["Rope Visual [DNT]"] = {
433121,
457576,
463436,
463553,
1253490,
},
["Minor Finds - Artifact Loot Controller [DNT]"] = {
433125,
},
["10.2.5 HSAnn - HS Minion  - Transform - Scarlet Crusader"] = {
433127,
},
["Ping: Interrupt [DNT]"] = {
433129,
},
["Grant Kill Credit: conversation heard [DNT]"] = {
433130,
},
["[DNT] Interjection Override Aura"] = {
433131,
},
["让他们聊完"] = {
433132,
},
["插嘴"] = {
433133,
},
["10.2.5 HSAnn - HS Minion  - Divine Shield"] = {
433134,
},
["[DNT] Finish Investigating pt. 2"] = {
433136,
},
["[DNT] Finish Investigating pt. 1"] = {
433137,
},
["10.2.5 HSAnn - HS Minion  - Transform - Alleycat"] = {
433138,
},
["Ping: outbreak started [DNT]"] = {
433139,
},
["Grant Kill Credit: magni dagran retreated [DNT]"] = {
433140,
},
["[DNT] Delayed kill credit: magni & dagran retreat"] = {
433141,
},
["[DNT] MDD post-scene teleport"] = {
433142,
},
["[DNT] Attach investigation area trigger"] = {
433143,
},
["[DNT] Guardian Ping + Root w/anim + Remove leash"] = {
433145,
},
["[DNT] Fog Aura"] = {
433148,
},
["10.2.5 HSAnn - HS Minion  - Transform - Tabby Cat"] = {
433150,
},
["使用不可收集卡牌"] = {
433151,
},
["Grant Kill Credit: Clue Slate 01 [DNT]"] = {
433153,
},
["Grant Kill Credit: Clue Slate 02 [DNT]"] = {
433154,
},
["Grant Kill Credit: Clue Slate 03 [DNT]"] = {
433155,
},
["Grant Kill Credit: Clue Slate 04 [DNT]"] = {
433156,
},
["Grant Kill Credit: Clue Slate 05 [DNT]"] = {
433157,
},
["Grant Kill Credit: Clue Slate 06 [DNT]"] = {
433158,
},
["Grant Kill Credit: Clue Slate 07 [DNT]"] = {
433159,
},
["Grant Kill Credit: Clue Slate 08 [DNT]"] = {
433160,
},
["Grant Kill Credit: Foreman scroll Found (any) [DNT]"] = {
433161,
},
["[DNT] Taelloch Cave COMBAT PHASE aura"] = {
433162,
},
["Ping: Blockage inspected [DNT]"] = {
433163,
},
["[DNT] blockage destroyed"] = {
433164,
},
["Grant Kill Credit: Memory viewed [DNT]"] = {
433165,
},
["[DNT] Timeline Scene: The Foreman's Memory"] = {
433166,
},
["Grant Kill Credit: gem examined [DNT]"] = {
433167,
},
["Ping: Q8 accepted [DNT]"] = {
433168,
},
["讲故事时间"] = {
433172,
441492,
441793,
451240,
},
["通往羽月要塞的传送门"] = {
433173,
},
["神圣喷火火炬"] = {
433176,
},
["检查斥候"] = {
433181,
},
["药水满溢"] = {
433187,
},
["合剂满溢"] = {
433188,
},
["10.2.5 HSAnn - HS Minion  - Transform - Cairne Bloodhoof"] = {
433192,
},
["10.2.5 HSAnn - HS Minion  - Transform - Baine Bloodhoof"] = {
433193,
},
["暗潮"] = {
433198,
433691,
442657,
448225,
466926,
466937,
467328,
467335,
1225399,
1230931,
1253569,
1258788,
1269636,
1279519,
1286883,
},
["危害光束"] = {
433200,
442528,
},
["[DNT] Quest - Kill Credit - Picked Up - Item"] = {
433201,
},
["[DNT] Quest - Kill Credit - Picked Up - Spell"] = {
433203,
},
["[DNT] Theater - Builder (RPS)"] = {
433218,
},
["[DNT] Theater - Cancel Builder (RPS)"] = {
433222,
},
["隐形光环"] = {
433229,
},
["瓶剂满溢"] = {
433230,
},
["Conversation/Kill Credit"] = {
433231,
},
["石笋重碾"] = {
433236,
433238,
433260,
},
["[DNT] Darkness wave"] = {
433241,
433276,
},
["Rubble Credit [DNT]"] = {
433242,
},
["召唤夜爪"] = {
433243,
433247,
},
["采矿车爆炸"] = {
433245,
},
["[DNT] Scenario Aura"] = {
433250,
},
["劲烈风暴"] = {
433252,
435257,
435260,
435262,
},
["Explosion Timer [DNT]"] = {
433258,
433259,
},
["主机意志"] = {
433261,
},
["[DNT] Combat Phase - Aura"] = {
433262,
},
["Kuldas Channel [DNT]"] = {
433266,
},
["[DNT] Rocket Item"] = {
433268,
},
["[DNT] Rocket Item - Jump Charge"] = {
433269,
},
["[DNT] Rocket Item - Jump Charge - Land - Eject Passengers"] = {
433272,
},
["[DNT] Darkness wave visual"] = {
433277,
},
["矿石投掷"] = {
433285,
453857,
},
["被食物击中"] = {
433286,
},
["Spider Kill Credit [DNT]"] = {
433289,
},
["Nebb and Snubjaw Conversation [DNT]"] = {
433291,
},
["建造窗口：阿加药水大锅"] = {
433295,
},
["Algari Potion Cauldron Tracker (DNT)"] = {
433296,
433297,
},
["Holding an Egg [DNT]"] = {
433308,
},
["Not Visible Aura [DNT]"] = {
433318,
},
["Kill Credit and Conversation [DNT]"] = {
433319,
},
["Create Algari Mana Potion (DNT)"] = {
433322,
433332,
433342,
},
["Create Cavedweller's Delight (DNT)"] = {
433323,
433333,
433343,
},
["Create Slumbering Soul Serum (DNT)"] = {
433324,
433334,
433344,
},
["Create Draught of Silent Footfalls (DNT)"] = {
433325,
433335,
433345,
},
["Create Draught of Shocking Revelations (DNT)"] = {
433326,
433336,
433346,
},
["Create Grotesque Vial (DNT)"] = {
433327,
433337,
433347,
},
["Create Potion of Unwavering Focus (DNT)"] = {
433328,
433338,
433348,
},
["Create Frontline Potion (DNT)"] = {
433329,
433339,
433349,
},
["Create Tempered Potion (DNT)"] = {
433330,
433340,
433350,
},
["Create Potion of the Reborn Cheetah (DNT)"] = {
433331,
433341,
433351,
},
["[DNT] Item - Rocket - Land"] = {
433353,
},
["返回地下城入口"] = {
433367,
},
["[DNT] Item - Rocket - Mount"] = {
433372,
},
["[DNT] Item - Rocket - Boost"] = {
433379,
},
["[DNT] Item - Rocket - Boost - Start"] = {
433381,
},
["虫群尖刺之壁"] = {
433382,
433383,
433384,
433385,
},
["[DNT] Item - Rocket - Boost - Gravity"] = {
433386,
},
["[DNT] Bind"] = {
433388,
443315,
443316,
},
["取出宝石"] = {
433397,
436521,
1223467,
},
["[DNT] Tutorial Complete"] = {
433399,
},
["飞掠冲锋"] = {
433403,
433405,
433406,
450194,
450197,
450198,
},
["[DNT] Tracking"] = {
433404,
1245832,
1245944,
},
["网悬暗雷"] = {
433409,
433419,
},
["已疏散"] = {
433413,
},
["Kill Credit - Large [DNT]"] = {
433415,
},
["Override Bar [DNT]"] = {
433416,
460465,
472569,
},
["跃下雷鸫"] = {
433420,
434516,
},
["蛛魔丝线气球暗雷 - 长"] = {
433423,
},
["召唤鹫士"] = {
433424,
},
["渐隐网 - 2.5"] = {
433429,
433437,
},
["网 - 2.5"] = {
433430,
},
["生成尸体标记者"] = {
433431,
},
["网 - 5"] = {
433435,
453926,
},
["[DNT] Alleria holding blade"] = {
433439,
},
["网 - 10"] = {
433440,
453944,
},
["渐隐网 - 10"] = {
433441,
},
["投射蛛网"] = {
433448,
433449,
433450,
433513,
458982,
459000,
459004,
459006,
459012,
},
["蛛魔"] = {
433453,
433454,
434110,
439808,
441551,
446312,
446315,
449503,
449699,
451030,
452752,
452753,
452763,
453240,
453501,
455390,
464869,
1295497,
},
["[DNT] Revive Teammate - Override"] = {
433470,
},
["[DNT] Revive"] = {
433471,
},
["相位之刃"] = {
433475,
433518,
433519,
433869,
433877,
433880,
433897,
434155,
435143,
442984,
454721,
460161,
464224,
464225,
464227,
464231,
464232,
464233,
},
["Teleport to Coreway [DNT]"] = {
433477,
},
["End Scene [DNT]"] = {
433478,
},
["[DNT] Web Wall - Aura"] = {
433493,
},
["骑乘脱身飞虫"] = {
433496,
442291,
},
["利獠之噬"] = {
433509,
},
["救助船团成员"] = {
433515,
434438,
436758,
},
["[DNT]Give Player Conch Whistle"] = {
433516,
},
["Frost Cosmetic [DNT]"] = {
433525,
},
["Kneel Working with Nail [DNT]"] = {
433538,
},
["Brushing [DNT]"] = {
433540,
471611,
1301524,
},
["精力缓存"] = {
433547,
},
["结晶化"] = {
453210,
},
["圣言祭礼"] = {
433550,
},
["10.2.5 HSAnn - HS Minion  - Transform - Arcane Golem"] = {
433553,
},
["拖动金蛋"] = {
433555,
433556,
443308,
443463,
},
["10.2.5 HSAnn - HS Minion  - Transform - Hogger"] = {
433557,
},
["诛灭"] = {
433560,
439191,
442428,
464839,
},
["Golden Egg Visual"] = {
433561,
},
["Scrit Follower Summon [DNT]"] = {
433562,
},
["金蛋移动"] = {
433563,
443467,
},
["10.2.5 HSAnn - HS Minion  - Battlecry - Grover Tender"] = {
433564,
},
["Nebb Follower Maintain Aura [DNT]"] = {
433566,
},
["钻探机进入"] = {
433567,
},
["10.2.5 HSAnn - HS Minion  - Battlecry - Arcane Golem"] = {
433570,
},
["恳求祭礼"] = {
433584,
},
["10.2.5 HSAnn - HS Table - Table Turn Aura"] = {
433601,
},
["Flame Visual"] = {
433602,
},
["钟鸣裁至"] = {
433618,
},
["Alternate End [DNT]"] = {
433645,
},
["10.2.5 HSAnn - HS Minion  - Transform - Gnoll - Hogger End of Your Turn"] = {
433652,
},
["10.2.5 HSAnn - HS Minion - Buff - Taunt"] = {
433663,
},
["[DNT] Ozumat"] = {
433664,
},
["10.2.5 HSAnn - HS Minion  - End of Your Turn - Baron Geddon"] = {
433675,
},
["[DNT] Clues Kill Credit"] = {
433680,
},
["[DNT] Player - Game Starting Aura"] = {
433686,
},
["Cancel Totem Marker Aura [DNT]"] = {
433687,
},
["Shadow Orb Visual"] = {
433690,
},
["离开采矿车"] = {
433694,
},
["Despawn Totem Ping [DNT]"] = {
433695,
},
["Minor Find - Totem Area Trigger - Need Excavation Aura [DNT]"] = {
433696,
},
["[DNT] Pages Acquired"] = {
433697,
433698,
},
["10.2.5 HSAnn - HS Spell  - Ragnaros - EndYourTurn"] = {
433701,
},
["Channel: Show-Off (Shadow) [DNT]"] = {
433709,
},
["溃地"] = {
433712,
433714,
433715,
449248,
449276,
449277,
449279,
},
["与黑暗同在"] = {
433716,
},
["铁炉堡徽盾"] = {
434904,
},
["割断蛛网"] = {
433727,
433756,
433836,
},
["[DNT] Eadweard Area"] = {
433735,
},
["侏儒重力发射器"] = {
433743,
433744,
433783,
433784,
433787,
433789,
433851,
},
["无休虫群"] = {
433746,
433747,
1242046,
},
["[DNT]Pen Plant Kill Credit"] = {
433750,
},
["Holy Visual [DNT]"] = {
433754,
},
["10.2.5 HSAnn - HS Spell - Arcane Explosion"] = {
433760,
},
["叛徒的野心复苏"] = {
433763,
},
["Gryphon Ride [DNT]"] = {
433764,
433767,
439842,
1312039,
1312041,
},
["虫群之眼"] = {
433765,
433766,
433779,
434408,
435151,
},
["10.2.5 HSAnn - HS Minion  - Battlecry - Ancient of Lore"] = {
433775,
},
["[DNT] 10FX Void Beam, Cosmic -> STATE_OMNI"] = {
433782,
},
["勒握斩击"] = {
433785,
},
["Immune to Prey [DNT]"] = {
433788,
},
["异变能量"] = {
433795,
433798,
},
["[DNT] Play Anduin Struggle RTC"] = {
433812,
},
["输了！"] = {
433816,
},
["TEMP [DNT]"] = {
433818,
},
["Huge Shadow Portal Visual"] = {
433833,
},
["Kill Credit and Dummy Ping [DNT]"] = {
433837,
455517,
1225374,
},
["Phase: Kobyss Stealthed"] = {
433838,
},
["哨兵之目"] = {
433839,
},
["检查躯体"] = {
433842,
},
["金属仪式"] = {
433848,
},
["角度测试"] = {
433849,
},
["Sleep Zzz [DNT]"] = {
433852,
},
["10.2.5 HSAnn - HS Spell  - Attack - Forbidden Words"] = {
433854,
},
["Lightning Strike - Impact [DNT]"] = {
433860,
},
["Currency Drop [DNT]"] = {
433870,
},
["Currency Award [DNT]"] = {
433872,
},
["同伴技能"] = {
433878,
},
["推进！"] = {
433881,
},
["10.2.5 HSAnn - HS Spell  - Attack - Shadow Word: Ruin"] = {
433886,
},
["10.2.5 HSAnn - HS Spell  - Attack - Pyroblast"] = {
433902,
},
["举起猫"] = {
433904,
440657,
440659,
440660,
472374,
},
["[DNT] Summon Cat"] = {
433906,
},
["[DNT] Get Thread"] = {
439862,
},
["[DNT] Kuldas Machine Speaker Ritual - Cosmetic Channel"] = {
433923,
},
["Warlock Visual [DNT]"] = {
433926,
},
["可破坏的锤子 - 跪下 - 01"] = {
433927,
},
["Moonwell Prayer [DNT]"] = {
433929,
},
["不稳定弹幕"] = {
433930,
},
["Nature Beam [DNT]"] = {
433933,
},
["Reading [DNT]"] = {
433937,
},
["[DNT] Play Restore the Flame RTC"] = {
433941,
},
["[DNT] Awakening The Machine Start/Teleport"] = {
433947,
},
["[DNT] Helm Credit - Elemental"] = {
433950,
},
["Mage Visual [DNT]"] = {
433952,
433959,
},
["[DNT] Summon - Random Chance"] = {
433953,
433960,
455506,
},
["向上挖！"] = {
433964,
},
["阿拉希炸弹"] = {
433966,
434670,
448462,
448465,
451077,
451089,
451090,
},
["[DNT] Alt Skip"] = {
433967,
},
["爬行者毒素"] = {
433968,
434080,
438941,
},
["[DNT] Broadcast Text"] = {
433971,
},
["[DNT] Teleport: Vale of Eternal Blossoms"] = {
433979,
441157,
},
["召唤原料任务发布者"] = {
433985,
433986,
444245,
444246,
469016,
1230669,
1230670,
1246613,
1246615,
},
["Dragging Webbed Victim [DNT]"] = {
433999,
434002,
},
["拖曳"] = {
434006,
434010,
474682,
},
["10.2.5 HSAnn - HS Spell  - Buff - Righteousness"] = {
434016,
},
["狼人飞行形态"] = {
434017,
},
["阿加选矿"] = {
434018,
},
["阿加碾碎"] = {
434020,
},
["RAF No AI Re-evaluate"] = {
434023,
},
["[DNT] Mechano-Hog Timer"] = {
434026,
},
["世界任务和冒险模式"] = {
434027,
1234841,
},
["[DNT] Player Tracker - Has Not Killed"] = {
434032,
},
["血染之地"] = {
434033,
434034,
},
["[DNT] Hold Dream Orb"] = {
434035,
},
["[DNT] Hold Nature Orb"] = {
434036,
},
["胆魄"] = {
434037,
},
["Widget Icons - Water [DNT]"] = {
434039,
},
["Widget Icons - Earth [DNT]"] = {
434040,
},
["Widget Icons - Air [DNT]"] = {
434041,
},
["地下堡技能"] = {
434042,
434043,
434240,
},
["Targeting Trigger"] = {
434046,
434848,
436131,
436135,
436137,
442369,
462793,
},
["[DNT] Summon - Drakonid"] = {
434047,
},
["暗焰弹幕"] = {
434049,
},
["[DNT] Summon - Djaradin"] = {
434052,
},
["Summon Spiders from Grub Eggs [DNT]"] = {
434054,
},
["[DNT] Summon - Tuskarr A"] = {
434055,
},
["[DNT] Summon - Tuskarr B"] = {
434056,
},
["[DNT] Summon - Centaur"] = {
434057,
},
["[DNT] Summon - Scarabs"] = {
434058,
},
["[DNT] Summon - Gnolls"] = {
434059,
},
["10.2.5 HSAnn - HS Table - Stool - Your Turn"] = {
434066,
435764,
},
["10.2.5 HSAnn - HS Table - Stool - NOT Your Turn"] = {
434067,
},
["召唤火炮载具"] = {
434068,
},
["大型场地 - 拔除杂草1 - 头像说话"] = {
434074,
},
["大型场地 - 拔除杂草2 - 头像说话"] = {
434076,
},
["黑暗复起"] = {
434078,
},
["[DNT] Awakening The Machine End/Teleport"] = {
434082,
},
["10.2.5 HSAnn - HS Minion - Buff - Hand of Protection"] = {
434086,
},
["瓶装时间"] = {
434097,
434099,
434104,
434117,
},
["Conversation Aura - Sitting: Talk/Point/Question/Yes/No/Cry/Cheer [DNT]"] = {
434103,
},
["撑起遮阳伞"] = {
434106,
},
["驯服甲虫"] = {
434115,
},
["驯服的甲虫"] = {
434118,
},
["[DNT]Cancel Beetle Lasso"] = {
434121,
},
["[DNT]Wrangle Beetle Kill Credit"] = {
434124,
},
["血腥之韧"] = {
434136,
},
["Earthen Healing Pool VFX [DNT]"] = {
434142,
},
["苦痛凌虐"] = {
434143,
460049,
},
["鹦鹉点心"] = {
434148,
434149,
434219,
434224,
},
["[DNT]Beetle Phase Kill Credit"] = {
434147,
435179,
},
["[DNT] Void Zone - Parrot Snacks - Spawn Setup"] = {
434150,
},
["萨莱因之赐"] = {
434152,
434153,
},
["工作指令"] = {
434158,
434161,
},
["脏腑之力"] = {
434159,
461130,
1234532,
1237848,
},
["[DNT] Research Site 02 - Complete Cover"] = {
434169,
},
["[DNT] Research Site 02 - Tracking"] = {
434170,
434171,
434172,
},
["磕牙"] = {
434174,
},
["[DNT] Research Site 01 - Tracking"] = {
434175,
434176,
434177,
},
["[DNT] Research Site 01 - Complete Cover"] = {
434178,
},
["[DNT] Research Site 03 - Tracking"] = {
434179,
434180,
434181,
},
["[DNT] Research Site 03 - Complete Cover"] = {
434182,
},
["[DNT] Research Site 04 - Tracking"] = {
434183,
434184,
434185,
},
["[DNT] Research Site 04 - Complete Cover"] = {
434186,
},
["[DNT] Research Site 05 - Tracking"] = {
434187,
434188,
434189,
},
["[DNT] Research Site 05 - Complete Cover"] = {
434190,
},
["[DNT] Research Site 06 - Tracking"] = {
434191,
434192,
434193,
},
["[DNT] Research Site 06 - Complete Cover"] = {
434194,
},
["Channel: Read Floating Book [DNT]"] = {
434195,
},
["[DNT] Weekly Wrapper - Complete Cover"] = {
434197,
434198,
434199,
434200,
434201,
434202,
434203,
434750,
434928,
434929,
434930,
434931,
434932,
434933,
434934,
434936,
434937,
434938,
434939,
434940,
434944,
434945,
},
["[DNT] Dummy Aura - VFX"] = {
434204,
434205,
434206,
434207,
},
["背景虚空"] = {
434213,
},
["[DNT] Dome"] = {
434214,
1232898,
},
["[DNT] Player Tracker"] = {
434216,
434217,
},
["使用信息素"] = {
434225,
434232,
441431,
441850,
441852,
441853,
441857,
441955,
444978,
444980,
445014,
445199,
},
["奇怪的雪人"] = {
434243,
434247,
},
["血兽"] = {
434237,
439226,
460605,
},
["[DNT] Build the Set - Rock01"] = {
434241,
},
["血凝固结"] = {
434242,
439209,
439210,
},
["血为命源"] = {
434260,
},
["梦境掌控"] = {
434249,
},
["奥蕾莉亚的黑暗冲锋"] = {
434253,
},
["烈度"] = {
434254,
},
["[DNT] Build the Set - Rock02"] = {
434256,
},
["[DNT] Build the Set - Haystack"] = {
434258,
},
["[DNT] Build the Set - Tree"] = {
434259,
},
["萨莱因之契"] = {
434261,
},
["[DNT]Complete Beetle Ranch Tracking Quests"] = {
434262,
},
["腥红气息"] = {
434263,
},
["Rope Beam [DNT]"] = {
434265,
},
["切换焦点"] = {
434266,
},
["脱缰元素"] = {
434271,
434272,
434282,
434287,
434290,
434297,
434305,
434307,
434308,
434309,
434331,
434332,
434334,
434335,
434336,
434342,
434343,
434344,
434345,
434346,
434347,
},
["菲琳的长矛打击"] = {
434277,
},
["10.2.5 HSAnn - HS Table - Stool - Sit at Stool"] = {
434278,
},
["持有引线"] = {
434279,
450651,
450652,
450653,
},
["雷尼拉什的回响"] = {
434281,
},
["化身暗影"] = {
434283,
},
["[DNT]Ping Beetle Aura"] = {
434286,
},
["阅读标识牌"] = {
434292,
},
["弩炮打击"] = {
434294,
434296,
434364,
434365,
434366,
445458,
},
["[DNT]Scarab Lord Energy"] = {
434302,
},
["盛情东家"] = {
434303,
},
["[DNT]Scarab Lord Power Bar Color"] = {
434304,
},
["守土小蜘蛛"] = {
434311,
440396,
1277788,
},
["[DNT] Actor Dispute Delay 01D"] = {
434328,
},
["[DNT] Actor Dispute Delay 02D"] = {
434329,
},
["[DNT] Ping Guardian"] = {
434337,
442326,
443587,
471224,
},
["[DNT] 11.0 Z1 - Theater - Build the Set Increment (RPS)"] = {
434338,
},
["御渊水晶"] = {
434339,
},
["[DNT] Currency Reward"] = {
434340,
434341,
},
["Apply Poultice Poison Splash [DNT]"] = {
434349,
},
["苏雷吉缚索"] = {
441584,
442384,
442449,
442814,
},
["余烬飞闪"] = {
434360,
434362,
434363,
},
["[DNT] CTF Turn In Circle Visual"] = {
434368,
},
["[DNT] Horde Capture"] = {
434375,
},
["一桶燧酿蜜酒"] = {
434378,
437172,
},
["正在覆写映影仪。"] = {
434380,
},
["[DNT] Holographic Emitter Projection"] = {
434389,
},
["Event if Ch3 Q08a/b Both Accepted [DNT]"] = {
434411,
},
["觉醒团队副本"] = {
434417,
},
["[DNT] Grave Res Monitor"] = {
434419,
},
["超频收割"] = {
434421,
},
["肉钩猛击"] = {
434437,
468587,
},
["Waterworks Final Lever Activation Credit [DNT]"] = {
434440,
},
["隐藏形态"] = {
434448,
},
["Rescue Arathi Villager  [DNT]"] = {
434450,
434472,
},
["世界首领 - 斯图恩兰"] = {
434451,
},
["世界首领 - 巴斯律孔"] = {
434452,
},
["放置粘稠燧蜜"] = {
434453,
},
["世界首领 - 巴祖阿尔"] = {
434455,
},
["世界首领 - 利斯卡诺兹"] = {
434456,
},
["世界首领 - 扎卡利长老"] = {
434457,
},
["世界首领 - 奥罗斯托"] = {
434458,
},
["书典"] = {
434461,
},
["Rescue Arathi Villager [DNT]"] = {
434463,
},
["放置沸腾燧酿"] = {
434464,
},
["放置爆炸花粉"] = {
434467,
},
["[DNT] RP Chat Bubble on Wrathion"] = {
434478,
},
["[DNT] Finale Client Scene - Unit Kill Credit"] = {
434480,
},
["Airship Client Scene"] = {
434483,
434797,
},
["相关场景"] = {
434490,
437144,
},
["[DNT] Scene Complete"] = {
434491,
1261257,
},
["Summon Spiders on Infested Worm Death [DNT]"] = {
434494,
},
["辉月烙印"] = {
434496,
434497,
434501,
},
["[DNT] Serving Cinderbrew"] = {
434502,
},
["痛饮燧酿"] = {
434505,
},
["燧酿满腹"] = {
434507,
},
["[DNT] Ladder Interact Kill Credit"] = {
434509,
},
["11.0第2区域 - 满级 - 第3张 - 水能堡 - 水龙卷"] = {
434510,
},
["Defense Credit [DNT]"] = {
434511,
},
["[DNT] Teleport Out Of Scenario"] = {
434513,
464530,
},
["Meadery Defense [DNT]"] = {
434514,
},
["暂停准备"] = {
434517,
},
["全副武装！"] = {
434522,
},
["移除防御工事"] = {
434525,
},
["WA铁锹循环引导 有铲子"] = {
434529,
1251327,
},
["致命琥珀"] = {
434537,
},
["迅捷琥珀"] = {
434538,
},
["精湛琥珀"] = {
434539,
},
["万能琥珀"] = {
434540,
},
["致命翡翠"] = {
434541,
},
["迅捷翡翠"] = {
434542,
},
["精湛翡翠"] = {
434543,
},
["万能翡翠"] = {
434544,
},
["致命玛瑙"] = {
434545,
},
["迅捷玛瑙"] = {
434546,
},
["精湛玛瑙"] = {
434547,
},
["万能玛瑙"] = {
434548,
},
["致命红宝石"] = {
434549,
},
["迅捷红宝石"] = {
434550,
},
["精湛红宝石"] = {
434551,
},
["万能红宝石"] = {
434552,
},
["致命蓝玉"] = {
434553,
},
["迅捷蓝玉"] = {
434554,
},
["精湛蓝玉"] = {
434555,
},
["[DNT] 11.0 Z1 - Theater - Award Participation - 3 (RPS)"] = {
434556,
},
["[DNT] RP Chat Bubble on Kalecgos"] = {
434557,
},
["爬蛛卵"] = {
434558,
},
["万能蓝玉"] = {
434563,
},
["[DNT] Spider Vehicle"] = {
434564,
},
["喷射蛛网"] = {
434571,
1232646,
},
["Adjust Credit [DNT]"] = {
434572,
},
["推动空车"] = {
434575,
},
["Reset Credit [DNT]"] = {
434580,
},
["矿物之池"] = {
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
["雷鸫之羽"] = {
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
["蚀盛"] = {
434645,
442395,
463606,
463607,
464258,
1237691,
1244607,
1244861,
1245079,
1251008,
1251015,
},
["矿泉洗浴"] = {
434646,
434647,
434648,
},
["[DNT] Summon Nerubian"] = {
434658,
},
["投掷稀世神器"] = {
434659,
434662,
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
["死灵飞镖"] = {
434673,
},
["[DNT] Drink Tray"] = {
434685,
},
["斥候的恐惧"] = {
434686,
},
["斥候的勇气"] = {
434687,
},
["抛下饮料"] = {
434692,
470006,
},
["雷鸫之宠"] = {
461868,
},
["蛮力碾压"] = {
434697,
434702,
},
["携带土灵"] = {
434699,
434719,
434720,
},
["Cancel Carry Earthen [DNT]"] = {
434716,
},
["泽克维尔"] = {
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
["艾基-卡赫特信息素"] = {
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
["主厨的称赞"] = {
434743,
434745,
},
["珍宝"] = {
434747,
449066,
},
["投掷椅子"] = {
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
["天启宣讲"] = {
434769,
434770,
},
["杯卑磕砸"] = {
434773,
},
["噬肉角力"] = {
449268,
458129,
458458,
470667,
},
["惊魂恫吓"] = {
434808,
},
["解除蛛网"] = {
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
["共振弹幕"] = {
439347,
},
["探险者协会绳子"] = {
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
["虫群尖刺反冲"] = {
434798,
446036,
},
["惊惧尖鸣"] = {
434802,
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
["紧急迫降！"] = {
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
["无镐工作引导"] = {
434875,
},
["[DNT] Player Vehicle Aura - Barrel"] = {
434878,
},
["[DNT] Ride Party Leader"] = {
434879,
},
["星辰炸弹"] = {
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
["测试物品B"] = {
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
["干掉吉利克斯！"] = {
434918,
},
["未校准震击"] = {
434921,
435516,
},
["新近震击"] = {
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
["千钧之峰"] = {
434970,
437152,
456303,
},
["嗅探松露"] = {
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
["飞肉直下"] = {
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
["研磨黏土砖快"] = {
435096,
},
["萃取"] = {
435110,
1219044,
1219046,
1286789,
},
["无主"] = {
435114,
},
["[DNT]Feral Beetle Dig Visual"] = {
435121,
},
["主厨调味"] = {
435129,
435311,
},
["美味可口"] = {
435135,
},
["进入主机 - 放弃"] = {
435140,
},
["进入主机 - 放弃 - 传送"] = {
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
["洞察渎神玉"] = {
435488,
},
["召唤ZZ-01-47"] = {
435231,
435236,
441581,
441582,
441753,
441754,
},
["碎惧者"] = {
435238,
435240,
435242,
},
["腐败狂乱"] = {
435239,
},
["达格兰全息影像激活"] = {
435264,
},
["11.0第2区域 - 第3章 - 任务8 - 创建达格兰全息影像"] = {
435266,
},
["Cosmetic Swirl"] = {
435267,
},
["强行开锁"] = {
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
["坦克修正"] = {
435285,
1266066,
1266073,
},
["剧毒排放"] = {
1301191,
},
["Kill Credit and Summon"] = {
435303,
},
["传播暗影"] = {
435304,
435309,
},
["Eternal Flame Corrupted [DNT]"] = {
435306,
},
["圣光疾冲"] = {
435308,
441804,
453563,
1248158,
},
["Speech Client Scene"] = {
435315,
},
["[DNT] Speech Client Scene - Unit Kill Credit"] = {
435316,
},
["顶峰渎神玉"] = {
435500,
},
["灵动渎神玉"] = {
435501,
},
["坚韧血石"] = {
435550,
435551,
},
["鎏金之瓶"] = {
435323,
},
["雕饰宝石切割机"] = {
435324,
},
["装饰焦镜"] = {
435325,
},
["大理石"] = {
435326,
},
["倒转棱镜"] = {
435327,
},
["元素焦镜"] = {
461180,
},
["棱彩虚无石"] = {
436023,
},
["囚获星光"] = {
460527,
460529,
},
["阿加琥珀棱镜"] = {
435337,
},
["阿加翡翠棱镜"] = {
435338,
},
["阿加红宝石棱镜"] = {
435339,
},
["[DNT] Play Faerin Rallying Speech RTC"] = {
435340,
},
["调和蜂蜜与黏土"] = {
435347,
},
["[DNT] 11.0 Z1 - Max Level - 03A - Totem Backpack (RPS)"] = {
435364,
},
["[DNT] 11.0 Z1 - Max Level - 03A - Remove Totem (RPS)"] = {
435365,
},
["与研钵互动"] = {
435368,
},
["阿加玛瑙棱镜"] = {
435369,
},
["阿加蓝玉棱镜"] = {
435370,
},
["光耀放大镜"] = {
435371,
},
["咒术师的破片"] = {
435373,
},
["右手用的放大镜"] = {
435375,
},
["说书人的眼镜"] = {
435377,
},
["韧锻指环"] = {
435379,
},
["韧锻吊坠"] = {
435380,
},
["土灵匠工之戒"] = {
435384,
},
["土灵匠工护符"] = {
435385,
},
["立方渎神石"] = {
438874,
},
["喑星之夜"] = {
435405,
435411,
435413,
435414,
436705,
438113,
440709,
},
["抓取敌人"] = {
435412,
},
["压力升高……"] = {
435416,
},
["继续升高……"] = {
435421,
},
["选择蓝色"] = {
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
["水晶异变"] = {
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
["生成假死（被昆虫覆盖）"] = {
435438,
},
["Battery Visible [DNT]"] = {
435441,
},
["放下火焰蜂蜜"] = {
435456,
},
["燧酿酒桶"] = {
435458,
},
["一流大副"] = {
435460,
1257559,
},
["(DNT) Cancel Aura - Cinderbrew Keg"] = {
435464,
},
["Temporal Displacement"] = {
435476,
},
["(DNT) Nerubian Burrow Explosion"] = {
435480,
},
["绸缎织链器"] = {
439897,
},
["[DNT] Area Target Aura"] = {
435483,
},
["注铁炸弹"] = {
435485,
},
["冷血弑君"] = {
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
["修博塔的哨子"] = {
435490,
},
["预祝成功！"] = {
435494,
436686,
},
["装订"] = {
435503,
},
["一瓶燧酿"] = {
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
["引导：烹饪（阿拉希锅）"] = {
435519,
},
["Random Picker [DNT]"] = {
435521,
465280,
},
["涂抹蜂蜜药膏"] = {
435528,
},
["[DNT] 11.0 Z1 - Max Level - 03 Phasing"] = {
435553,
},
["[DNT] 11.0 Z1 - Max Level - 03A - Undo All (RPS)"] = {
435555,
},
["查看登陆场@裂心湖"] = {
435559,
},
["有酿同享！"] = {
435560,
435566,
435567,
439517,
452705,
},
["颚骨碎压"] = {
435568,
},
["[DNT] Cinderbrew Bomb"] = {
435588,
},
["遮天蔽日！"] = {
435622,
436958,
442482,
442483,
},
["真菌征募"] = {
435633,
},
["[DNT] Blow Up!"] = {
435639,
},
["[DNT] Shoot Bomb"] = {
435640,
},
["燧酿爆炸！"] = {
435797,
435804,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Phasing Undo"] = {
435738,
},
["对话 - 手臂第1部分"] = {
435787,
},
["对话 - 手臂第2部分"] = {
435790,
},
["对话进行中"] = {
435795,
},
["取消进行中的对话光环"] = {
435796,
},
["取消所有对话和光环"] = {
435798,
},
["圣火轰击"] = {
435799,
},
["对话 - 手臂第3部分"] = {
435805,
},
["操作议团"] = {
435807,
},
["覆盖 - 手臂第3部分"] = {
435808,
},
["覆盖 - 手臂第2部分"] = {
435809,
},
["覆盖 - 手臂第1部分"] = {
435810,
},
["菌丝花"] = {
435811,
},
["繁茂的菌丝花"] = {
435812,
},
["覆盖 - 菲琳家庭"] = {
435814,
},
["对话 - 菲琳家庭"] = {
435815,
},
["破坏事件"] = {
435817,
},
["惑露堇"] = {
435821,
},
["球首兰"] = {
435822,
},
["圣祝棠"] = {
435823,
},
["对话 - 菲琳帝国"] = {
435824,
},
["覆盖 - 菲琳帝国"] = {
435825,
},
["阿拉索之矛"] = {
435826,
},
["繁茂的惑露堇"] = {
435829,
},
["繁茂的球首兰"] = {
435830,
},
["繁茂的圣祝棠"] = {
435834,
},
["繁茂的阿拉索之矛"] = {
435836,
},
["晶化的菌丝花"] = {
435838,
},
["异变的菌丝花"] = {
435840,
},
["辐能的菌丝花"] = {
435843,
},
["对话 - 安度因桌游"] = {
435845,
},
["覆盖 - 安度因桌游"] = {
435846,
},
["注孢的菌丝花"] = {
435850,
},
["伪装的菌丝花"] = {
435851,
},
["对话 - 安度因桌游第2部分"] = {
435852,
},
["覆盖 - 安度因桌游第2部分"] = {
435853,
},
["对话 - 安度因桌游第3部分"] = {
435855,
},
["覆盖 - 安度因桌游第3部分"] = {
435856,
},
["晶化的惑露堇"] = {
435857,
},
["异变的惑露堇"] = {
435858,
},
["辐能的惑露堇"] = {
435859,
},
["伪装的惑露堇"] = {
435860,
},
["注孢的惑露堇"] = {
435861,
},
["晶化的球首兰"] = {
435862,
},
["伞降"] = {
435863,
},
["异变的球首兰"] = {
435864,
},
["辐能的球首兰"] = {
435865,
},
["伪装的球首兰"] = {
435866,
},
["注孢的球首兰"] = {
435867,
},
["晶化的圣祝棠"] = {
435870,
},
["辐能的圣祝棠"] = {
435871,
},
["伪装的圣祝棠"] = {
435872,
},
["注孢的圣祝棠"] = {
435873,
},
["对话 - 安度因暴风城"] = {
435875,
},
["覆盖 - 安度因暴风城"] = {
435876,
},
["晶化的阿拉索之矛"] = {
435877,
},
["辐能的阿拉索之矛"] = {
435878,
},
["伪装的阿拉索之矛"] = {
435879,
},
["注孢的阿拉索之矛"] = {
435880,
},
["焚燃熏香"] = {
435883,
},
["对话 - 安度因拉希奥"] = {
435887,
},
["覆盖 - 安度因拉希奥"] = {
435888,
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
["粗俗的水手杂兵"] = {
436005,
},
["[DNT] Conversation Begin"] = {
436010,
},
["[DNT] Conversation Finish"] = {
436015,
},
["[DNT] PvP Pit Recovery Stun Aura"] = {
436016,
},
["圣光奇兵"] = {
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
["猎手之链"] = {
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
["召唤棋子0"] = {
436034,
},
["斥候威歇尔姆 - 生成光环"] = {
436038,
},
["召唤敌方棋子1"] = {
436040,
457035,
457335,
},
["推广“除虫之帽”"] = {
436045,
},
["[DNT] Keg Leg Pose"] = {
436055,
},
["Arcane Debuff [DNT]"] = {
436058,
},
["猎手进击"] = {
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
["生成弩炮箭矢"] = {
436077,
440713,
},
["[DNT] Pincushion Pose"] = {
436079,
},
["绑定知己之玑"] = {
436088,
},
["爆布莱泽的卫兵"] = {
436086,
436092,
},
["[DNT] Jib Pirate Pose"] = {
436087,
},
["知己之玑绑定"] = {
436089,
},
["知己之玑解绑"] = {
436090,
},
["[DNT] Gretchen Pose"] = {
436093,
},
["离开棋子"] = {
436095,
448594,
448767,
},
["已放置圣火"] = {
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
},
["泡沫水流光束"] = {
436110,
},
["Sandstorm Beam [DNT]"] = {
436111,
461619,
},
["[DNT] Cosmetic Lightning Beam"] = {
436113,
},
["费解裂体"] = {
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
["烟雾照明弹"] = {
436127,
},
["知己恩惠"] = {
436159,
},
["裂土锄"] = {
436134,
436151,
},
["Arcane Missile [DNT]"] = {
436140,
},
["贯地电流"] = {
436148,
},
["托里姆之威"] = {
436152,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Weapon Swaps (RPS)"] = {
436154,
},
["敌方行动"] = {
436155,
457070,
457391,
},
["模仿猜谜……"] = {
436160,
},
["风暴众锤"] = {
436162,
},
["Jaina Teleport [DNT]"] = {
436163,
449029,
},
["Screen Shake [DNT]"] = {
436169,
},
["沾染侵攻信息素"] = {
436175,
441623,
},
["一瓶侵攻信息素"] = {
441670,
455949,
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
["召云聚雷"] = {
436201,
},
["凶暴践踏"] = {
436246,
459230,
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
["施放队列：铁炉堡徽盾"] = {
436219,
},
["切换棋子"] = {
436222,
},
["[DNT[ Vomit"] = {
436253,
},
["拍脸毒鲭"] = {
443991,
443994,
443996,
443997,
},
["雷尼拉什的一瞥"] = {
436260,
},
["暗焰"] = {
436265,
436267,
},
["你赢了！"] = {
436266,
457584,
457585,
},
["你输了吗？"] = {
436268,
448539,
458005,
},
["轰鸣觉醒"] = {
436275,
},
["Transform: Visage -> Dragon (Eternus, Infinite) [DNT]"] = {
436290,
},
["[DNT] Infinite Breath"] = {
436291,
},
["水面张力"] = {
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
["涂抹元素药膏"] = {
436302,
436845,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Remove Summoning Conversation Triggers (RPS)"] = {
436303,
},
["圣光助推"] = {
436305,
455669,
},
["圣光之靴"] = {
436313,
436317,
436318,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Rook Ritual Approach Convo (RPS)"] = {
436315,
},
["重现施加圣光助推"] = {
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
["非凡高产"] = {
436339,
},
["泰坦打造的身躯"] = {
436340,
},
["矿石摄入"] = {
436341,
460840,
},
["艾泽里特涌动"] = {
436344,
452128,
},
["Kill Credit - XSmall [DNT]"] = {
436350,
},
["早已被遗忘的记忆宝石"] = {
436352,
},
["见证最后时刻"] = {
436354,
},
["Memory Gem Visual"] = {
436357,
},
["崩摧"] = {
436358,
440884,
440886,
440888,
464113,
1218055,
1221384,
},
["标记阱盖菇"] = {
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
["啊呃！"] = {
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
["遮掩信息素"] = {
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
["取出宝石覆盖"] = {
436522,
},
["拆解之沙覆盖"] = {
436525,
},
["复仇回忆"] = {
436584,
},
["点钞大炮"] = {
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
["地精胶黏火箭"] = {
436601,
436602,
436604,
},
["[DNT]猢狲船长闲置"] = {
436607,
},
["[DNT]大个子吉姆闲置"] = {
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
["[DNT]入门水手装备 - 副手"] = {
436635,
},
["教程对话"] = {
436636,
436638,
},
["燃焰弹射"] = {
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
["射击硬币"] = {
436654,
},
["后备任务期限"] = {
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
["心醉身燎"] = {
436661,
},
["投掷火焰蜂蜜"] = {
436681,
},
["让敌人开始行动"] = {
436682,
},
["Nav Aura [DNT]"] = {
436683,
},
["[DNT]变为隐形"] = {
436684,
},
["野蛮之刺"] = {
436697,
436698,
436745,
436746,
436769,
},
["沟通"] = {
436699,
},
["勇猛珠宝师的底座 - 升级"] = {
436701,
436702,
436725,
436726,
436727,
1280773,
1280775,
1280776,
},
["勇猛珠宝师的底座 - 不再能够升级"] = {
436703,
},
["ZZ的ZZ扫描"] = {
436721,
},
["达格兰全息影像 - 影脉能量站"] = {
436729,
},
["[DNT] Cosmetic Bite"] = {
436733,
},
["[DNT] Cosmetic Bite (Jump)"] = {
436734,
},
["[DNT]追踪任务"] = {
436735,
436766,
436768,
436777,
436778,
},
["[DNT] RP Detection Aura"] = {
436738,
1238032,
},
["法力精华"] = {
436740,
},
["[DNT] 11.0 Z1 - Max Level - Equip the Earthen - Give Shield (RPS)"] = {
436752,
},
["死无对证"] = {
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
["芙击"] = {
436776,
436786,
},
["Void Crystal [DNT]"] = {
436780,
1218397,
},
["感染虫群"] = {
436781,
436782,
436783,
},
["[DNT]装饰性爆炸"] = {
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
["高声欢呼"] = {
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
["捐献碎裂残渣"] = {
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
["切换飞行模式"] = {
436854,
459987,
459988,
460002,
460003,
},
["腐朽引导公告"] = {
436857,
},
["Raining Gold Visual (DNT)"] = {
436860,
},
["[DNT] 11.0 Z1 - Max Level - 06B - Give Player Rifle (RPS)"] = {
436871,
},
["休眠宝石"] = {
436875,
},
["强化翡翠"] = {
436878,
},
["强化玛瑙"] = {
436879,
},
["强化红宝石"] = {
436880,
},
["强化蓝玉"] = {
436881,
},
["诡异的轰鸣"] = {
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
["扭曲之丝"] = {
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
["编织"] = {
436922,
},
["[DNT] 11.0 Z1 - Max Level - Equip the Earthen - Give Axe (RPS)"] = {
436924,
},
["交织"] = {
436925,
},
["标记首领存活检测[HCR]"] = {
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
["发掘碧绿之友"] = {
436967,
},
["抓住"] = {
436968,
1282839,
1296150,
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
["苏雷吉战旗"] = {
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
["引座"] = {
437004,
},
["[DNT] Ushering"] = {
437006,
},
["信号控制器"] = {
437008,
},
["蟹笼"] = {
437012,
437015,
},
["到你了！"] = {
437013,
},
["卡赫提战旗"] = {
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
["溺毙"] = {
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
["烛光！"] = {
437052,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - Ranged - Load (RPS)"] = {
437056,
},
["阿拉希孩童"] = {
437060,
437080,
1303863,
},
["[DNT] Dragonriding Tutorial 1"] = {
437061,
},
["粘滑愈合"] = {
437062,
},
["[DNT]抑制 - 覆盖 - 滑翔"] = {
437066,
},
["碧绿真菌之友"] = {
437069,
437196,
},
["阅读图纸"] = {
437076,
437085,
},
["断空霹雳"] = {
437079,
},
["[DNT]抑制 - 光环"] = {
437081,
},
["[DNT] Dragonriding Tutorial 2"] = {
437082,
},
["[DNT]抑制 - 滑翔之力"] = {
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
["投掷黏胶"] = {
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
["乌布里克角色扮演聊天气泡"] = {
437109,
},
["桶腿的炮轰"] = {
437112,
437113,
437117,
437126,
437128,
437133,
437135,
437136,
},
["瓦拉加尔特训"] = {
437111,
},
["双界行者角色扮演聊天气泡"] = {
437115,
},
["[DNT] Dragonriding Alt Skip"] = {
437119,
},
["卡德加角色扮演聊天气泡"] = {
437120,
},
["死亡信使"] = {
440422,
441511,
},
["渴望未消"] = {
437124,
437153,
},
["舒缓压力"] = {
437129,
},
["Hates nerubians [DNT]"] = {
437130,
},
["Hates kobyss [DNT]"] = {
437131,
},
["向玩家挥手"] = {
437137,
1239781,
},
["发掘苍蓝之友"] = {
437139,
},
["发掘鲜红之友"] = {
437140,
},
["苍蓝真菌之友"] = {
437141,
438702,
},
["鲜红真菌之友"] = {
437142,
438800,
453024,
},
["[DNT] Korgran Lantern"] = {
437145,
},
["[DNT]桶腿的炮轰除外光环"] = {
437150,
},
["[DNT] Beat Up"] = {
437154,
469607,
},
["校准控制台！"] = {
437155,
437973,
},
["拧紧管道！"] = {
437156,
437947,
},
["[DNT] Korgran Horn"] = {
437157,
},
["检查读数！"] = {
437158,
437975,
},
["释放压力！"] = {
437159,
437977,
},
["修理完工"] = {
437160,
},
["学习法术：波利·罗杰"] = {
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
["箱箱鸡"] = {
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
["摘除毒腺"] = {
437318,
},
["女王之灾"] = {
437343,
463273,
463276,
470503,
},
["扭曲虚空幻影"] = {
1235278,
1235279,
},
["快枪弹药袋"] = {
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
["召唤了矿工"] = {
437437,
441233,
},
["飞网荡"] = {
437447,
437448,
},
["点心之袋"] = {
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
["达格兰全息影像 - 任务接受 - 影脉能量站"] = {
437494,
},
["形变元素"] = {
437655,
437727,
437750,
437979,
438390,
438484,
},
["一袋收集的标币"] = {
437507,
},
["一箱收集的标币"] = {
437510,
},
["学习法术：银白浪骁"] = {
437516,
},
["学习法术：皇家海羽鹦鹉"] = {
437517,
},
["僵岩化"] = {
437550,
},
["可捕获"] = {
437578,
},
["[DNT] Duck Boss Summon"] = {
437599,
},
["格拉姆洛克"] = {
439955,
},
["霸业英豪"] = {
437606,
},
["[DNT] 11.0 Z1 - Max Level - 07 - Stray Kill Credit (RPS)"] = {
437608,
},
["清理碎石"] = {
437612,
1224424,
1224425,
1224426,
},
["Pulling Overgrowth KC [DNT]"] = {
437623,
},
["拔出增生物"] = {
437624,
437626,
},
["陨圣峪信号弹"] = {
437643,
},
["果敢号信号弹"] = {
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
["震颤猛击"] = {
438512,
438515,
447273,
447275,
},
["战斗宝箱"] = {
437771,
437772,
},
["诉苦"] = {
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
["灰飞烟灭"] = {
1221110,
1225444,
1226334,
1231092,
1246120,
},
["圣光轰炸"] = {
437815,
},
["[DNT] Client - Airship Bombardment"] = {
437816,
437946,
},
["在0.6秒内维持0%"] = {
437826,
},
["[DNT] Containment Knockback - Cover"] = {
437827,
},
["[DNT] Containment Knockback - Knockback"] = {
437828,
},
["11.0第2区域 - 满级 - 第3章 - 任务3 - ZZ的反枪化炉"] = {
437836,
441586,
},
["反枪化炉光束"] = {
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
["弧光发射器"] = {
437962,
},
["[DNT] Player Spawn Mount - Cancel Aura"] = {
437966,
},
["水手杂兵"] = {
438007,
},
["饥饿之嚎"] = {
438012,
458073,
},
["圣光灼痕"] = {
438015,
1253965,
},
["点心时间"] = {
438025,
438593,
438651,
1227444,
1227695,
},
["大副"] = {
438029,
},
["逍遥浪客"] = {
438034,
},
["侠义剑士"] = {
438036,
},
["甲板水手"] = {
438037,
},
["Rannan and the party are heading to the island [DNT]"] = {
438067,
},
["召唤啃烛者"] = {
438174,
},
["[DNT] Timerunning Safe Zone"] = {
438209,
},
["Shadowvein - Rubble Cleared Credit [DNT]"] = {
438213,
},
["采矿车信号"] = {
438242,
},
["统群之主"] = {
438247,
},
["[DNT]Peaceful Beetle"] = {
438251,
},
["强化旗手"] = {
438253,
440978,
},
["霸业未尽！"] = {
438264,
},
["[DNT] On Fire!"] = {
438265,
446266,
},
["[DNT] Fire Trail"] = {
438278,
},
["召唤毛球"] = {
438281,
438284,
},
["Ping Orb [DNT] (reuse)"] = {
438311,
},
["[DNT]Niffen Kill Credit Spell"] = {
438315,
},
["灾变熵能"] = {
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
["养命陈酿"] = {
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
["地狱火喷射器计时光环"] = {
438444,
438500,
},
["地狱火喷射炮台"] = {
438445,
},
["贪食撕咬"] = {
438471,
438945,
438949,
438950,
439200,
},
["蛛纱强袭"] = {
438473,
438954,
438958,
438959,
},
["警示尖鸣"] = {
438476,
438494,
438495,
439040,
439046,
439059,
},
["地狱火喷射器"] = {
438483,
},
["桶腿船团宝藏名望"] = {
438485,
},
["震颤感知"] = {
438486,
},
["战斗中"] = {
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
1227387,
1227391,
1232997,
1232998,
1232999,
1233000,
1233001,
1233002,
1250104,
1250206,
1251217,
1251218,
1254065,
1254072,
1262399,
1263844,
1264641,
1293105,
1301573,
},
["湖中女士"] = {
438496,
},
["巨型块状物"] = {
438504,
438632,
438657,
456764,
},
["拉南和图贝罗斯对泰坦宝珠非常兴奋"] = {
438509,
},
["宝珠互动失败"] = {
438510,
},
["宝珠互动成功"] = {
438511,
},
["[PH] Pheromones"] = {
438518,
438616,
},
["浓烈信息素"] = {
438519,
},
["乐乐"] = {
439953,
},
["Rainstorm [DNT]"] = {
438559,
468770,
},
["时空奔行者之握"] = {
438566,
},
["飞行训练"] = {
438573,
},
["飞弹目标"] = {
438577,
},
["石中圣铲"] = {
438578,
},
["给凯雷斯塔发信号"] = {
438580,
},
["振音"] = {
438582,
},
["[DNT] Honey Barrel Spawn Cosmetics/Trigger"] = {
438585,
},
["脚踏实地"] = {
438590,
438591,
},
["溢流飞火"] = {
438595,
438624,
},
["放血戳刺"] = {
438599,
1242153,
},
["超荷充能"] = {
438605,
470344,
470347,
470398,
470406,
470409,
470412,
470414,
470415,
470416,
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
["避雷帆船"] = {
438791,
438836,
},
["血之激涌"] = {
443275,
461510,
461512,
461519,
},
["[DNT]Niffen Exit Spell"] = {
438621,
},
["剧毒崩裂"] = {
438675,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Spawn Aura"] = {
438627,
},
["亲近之触"] = {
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
["黑脓败血"] = {
438679,
438682,
445582,
},
["苦痛是福"] = {
438681,
438705,
438712,
},
["体贴轻抚"] = {
438684,
},
["粗暴对待"] = {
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
["卓越珠宝师的底座 - 升级"] = {
438738,
438739,
438741,
438742,
438743,
},
["卓越珠宝师的底座 - 不再能够升级"] = {
438740,
},
["搭乘蜜蜂载具"] = {
438745,
},
["甲虫锁定"] = {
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
["与西里欧塞洛斯一起挖松露"] = {
438755,
},
["[DNT]Paul Beetle Summon"] = {
438756,
},
["与拉夫勒希安一起挖松露"] = {
438757,
},
["[DNT]John Beetle Summon"] = {
438758,
},
["与泰塔尼朗一起挖松露"] = {
438759,
},
["[DNT]Ringo Beetle Summon"] = {
438760,
},
["与布波菲尔一起挖松露"] = {
438761,
},
["[DNT]Stuart Beetle Summon"] = {
438762,
},
["蜂驰电掣！"] = {
438763,
438797,
438813,
439418,
},
["与杜拉尼亚一起挖松露"] = {
438764,
},
["[DNT]Yoko Beetle Summon"] = {
438765,
},
["与斯塔贝利亚一起挖松露"] = {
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
["10.2.0坐骑解锁 - 标记追踪任务77759"] = {
438779,
},
["Hold Opal Tongs [DNT]"] = {
438780,
},
["[DNT] DEBUG - Repel - AC"] = {
438782,
},
["达布轰隆"] = {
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
["信息素标记"] = {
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
["污秽痕迹"] = {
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
["需要闪光"] = {
438808,
438809,
438810,
},
["[DNT]Cancel Bug Auras"] = {
438820,
},
["金钱拳击"] = {
438821,
},
["泛涌黑暗"] = {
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
["活性飞沫"] = {
452277,
454305,
454308,
455954,
},
["碧绿之友消失"] = {
438851,
},
["晦幽纺纱"] = {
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
["肩头鼠"] = {
438887,
},
["黏腻情况"] = {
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
["过载晶化草药"] = {
438952,
},
["过载异变草药"] = {
438953,
},
["过载辐能草药"] = {
438955,
},
["过载注孢草药"] = {
438961,
},
["立即消灭（自身）"] = {
438964,
},
["霸凌引导"] = {
438967,
},
["碎肉针刺"] = {
438971,
438975,
441410,
441413,
},
["客户端C"] = {
438972,
},
["Kobold Insta-Gib Name Change [DNT]"] = {
438977,
},
["酿造……"] = {
438979,
},
["客户端B"] = {
438981,
},
["客户端D"] = {
438982,
},
["游侠队长之弓"] = {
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
["商议Ch01->Ch02"] = {
439004,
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
["接受缺位代言人"] = {
439018,
},
["斯卡丁虚空引导"] = {
439019,
},
["船递痛苦"] = {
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
["干杯勾拳"] = {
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
["艾泽拉斯调谐"] = {
439038,
441369,
},
["晶脉传送门"] = {
439043,
439055,
441371,
441373,
},
["土灵 - 雕凿"] = {
439049,
},
["多彩宝石"] = {
439052,
},
["齿轮宝石"] = {
439053,
},
["[DNT] Bomb Target Strike"] = {
439057,
},
["Polishing [DNT]"] = {
439062,
},
["启动魔像"] = {
439064,
},
["Jump to box [DNT]"] = {
439071,
457037,
457074,
461864,
},
["召唤维持"] = {
439074,
},
["毫无疑点的箱子"] = {
439075,
457038,
457358,
},
["[DNT] Summon Vignette"] = {
439076,
},
["奥术影响"] = {
439139,
439169,
439185,
439186,
},
["土灵 - 锻造"] = {
439142,
449183,
},
["土灵 - 铲子"] = {
439144,
},
["土灵 - 采矿"] = {
439146,
},
["[DNT] Stormrook Overloaded Override - Wider Cone"] = {
439150,
},
["泡泡！"] = {
439152,
},
["光彩照人"] = {
439153,
},
["[DNT] Summon T3 Skardyn"] = {
439160,
},
["[DNT] Bronze Doorway"] = {
439161,
},
["召唤茸茸"] = {
439162,
439163,
},
["端好！"] = {
439167,
},
["[DNT] Summon arcane visual"] = {
439168,
},
["突变过载"] = {
439172,
441538,
},
["满面尘土"] = {
439174,
439213,
},
["Covered in Dirt"] = {
439175,
439212,
},
["拉扯蛛丝"] = {
439178,
439180,
439184,
439206,
},
["[DNT] Cooking Pot"] = {
439179,
},
["鼹鼠冲锋击退"] = {
439181,
},
["鼹鼠冲锋"] = {
439182,
},
["Gear Palanquin Cosmetic"] = {
439187,
},
["奥术复制 - 菌丝花"] = {
439192,
},
["奥术复制 - 球首兰"] = {
439194,
},
["奥术复制 - 惑露堇"] = {
439195,
},
["奥术复制 - 圣祝棠"] = {
439196,
},
["奥术复制 - 阿拉索之矛"] = {
439197,
},
["燃烧发酵"] = {
439330,
},
["[DNT] Lobby Pirate Weapon Visual Swap"] = {
439204,
},
["[DNT] Lobby Pirate Weapon Idle"] = {
439207,
},
["新近扬升"] = {
439211,
},
["[DNT] Fog Beast Red Visual"] = {
439225,
440039,
},
["[DNT] Fog Beast Black Visual"] = {
439227,
},
["大地母亲神像"] = {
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
["蜡烛王冠"] = {
439279,
439322,
439346,
439351,
},
["[DNT] Underwater Mount Rope Beam"] = {
439326,
},
["光触神像"] = {
439327,
439674,
458967,
458968,
458970,
458971,
458973,
458974,
},
["颠颠倒倒"] = {
439328,
441711,
},
["Combat Ping [DNT]"] = {
439340,
},
["[DNT] Combat Protection"] = {
439344,
439345,
},
["狩猎望远镜"] = {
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
["学习幻化：霸业枭雄头盔"] = {
439355,
},
["Periodic Bow Shoot [DNT]"] = {
439356,
439357,
},
["10.2.5 HSAnn - HS Table - Stool - Mirror Name"] = {
439358,
},
["我是ZZ！"] = {
439361,
},
["Periodic Smite [DNT]"] = {
439362,
439363,
},
["Ready Bow [DNT]"] = {
439364,
},
["喷涌佳酿"] = {
439988,
442042,
},
["重新整队！"] = {
439366,
439367,
},
["学习幻化：霸业枭雄长袍"] = {
439370,
},
["学习幻化：霸业枭雄脚部"] = {
439372,
},
["学习幻化：霸业枭雄腰部"] = {
439373,
},
["学习幻化：霸业枭雄腕部"] = {
439375,
},
["学习幻化：霸业枭雄手部"] = {
439377,
},
["学习幻化：霸业枭雄腿部"] = {
439378,
},
["学习幻化：霸业枭雄披风"] = {
439379,
},
["学习幻化：霸业枭雄肩甲"] = {
439380,
},
["呼唤虫群"] = {
439381,
},
["学习幻化：霸业枭雄法杖"] = {
439382,
},
["学习幻化：霸业枭雄之剑1"] = {
439383,
},
["学习幻化：霸业枭雄之剑2"] = {
439384,
},
["学习幻化：霸业枭雄之斧"] = {
439386,
},
["学习幻化：霸业枭雄之枪"] = {
439388,
},
["学习幻化：匕首"] = {
439389,
},
["学习幻化：剑1"] = {
439390,
},
["学习幻化：剑2"] = {
439391,
},
["学习幻化：斧"] = {
439392,
},
["学习幻化：枪1"] = {
439393,
},
["学习幻化：枪2"] = {
439394,
},
["召唤ZZ充当载具"] = {
439400,
},
["变易异常"] = {
439415,
439486,
439501,
439513,
},
["现场提拔"] = {
439403,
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
["黑暗血涌"] = {
439409,
1232116,
},
["硬化缠网"] = {
439412,
},
["召唤驭雷者"] = {
439425,
460740,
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
["学习幻化：头盔1"] = {
439445,
},
["学习幻化：头盔2"] = {
439446,
},
["学习幻化：脚部1"] = {
439448,
},
["学习幻化：脚部2"] = {
439450,
},
["学习幻化：腿部1"] = {
439451,
},
["学习幻化：腿部2"] = {
439452,
},
["学习幻化：胸甲"] = {
439453,
},
["学习幻化：衬衫"] = {
439454,
},
["学习幻化：披风1"] = {
439455,
},
["学习幻化：披风2"] = {
439456,
},
["学习幻化：手套1"] = {
439457,
},
["学习幻化：手套2"] = {
439458,
},
["风向逆转"] = {
439467,
439468,
439474,
},
["古旧探求者圣物"] = {
439470,
439690,
459086,
459087,
459088,
459089,
459090,
459091,
},
["学习法术：乐乐"] = {
439475,
},
["学习法术：泡泡"] = {
439477,
},
["学习法术：格拉姆洛克"] = {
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
["学习玩具：警告标志"] = {
439490,
},
["圣火弹幕"] = {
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
["队长之百华斩"] = {
439511,
},
["[DNT] Cancel Pandaria Event Shard"] = {
439514,
},
["召唤暗影踪迹"] = {
439515,
439516,
443460,
1240990,
},
["双生利牙"] = {
439518,
439520,
1272139,
},
["[DN]跳到地上"] = {
439519,
439533,
441308,
441310,
},
["协同步法"] = {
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
["振翼之风"] = {
439524,
},
["兴荣生长"] = {
439528,
},
["觅血缠藤"] = {
439531,
},
["Update Interactions [DNT]"] = {
439532,
440454,
},
["[DNT] Fog Beast Green Visual"] = {
439537,
},
["主动扫描"] = {
439538,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Player Detected - 1. Ping Area Trigger Creator"] = {
439541,
},
["哗变！"] = {
439544,
},
["反向施法1号作为（恶魔创建器） - 独特"] = {
439551,
},
["霸业枭雄"] = {
439552,
},
["义不容辞"] = {
439556,
},
["11.0第2区域 - 满级 - 第3章 - 任务2 - 地精侦测踢动"] = {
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
["滋滋冒火！"] = {
439565,
},
["符文熔炉"] = {
439568,
},
["噬肉残渣"] = {
1252065,
},
["哨兵照明弹发射器"] = {
439573,
},
["节点匕首"] = {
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
["沉默代言人"] = {
439577,
},
["猩红雾行兽"] = {
439579,
440063,
},
["Wild Magic [DNT]"] = {
439580,
},
["周期性吸取能量"] = {
439582,
},
["[DNT] Can Start Q01/02 Conversation"] = {
439583,
},
["[DNT] Start Q01/02 Conversation"] = {
439585,
},
["授粉燃烧"] = {
439592,
},
["[DNT] Flamethrower Trigger"] = {
439593,
},
["拾起火焰喷射器"] = {
439596,
},
["蜜蜂朋友"] = {
439597,
},
["指定"] = {
439602,
},
["[DNT] Flamethrower Visual"] = {
439603,
},
["绿雾"] = {
439604,
},
["暗雾"] = {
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
["部署信息素"] = {
439610,
},
["召唤部队"] = {
439611,
439612,
439613,
439614,
},
["[DNT]Valdrakken Citizen Kill Credit Spell"] = {
439615,
},
["火箭弹幕（直线）"] = {
439617,
},
["掠夺的记忆宝石"] = {
439619,
439849,
},
["[DNT] Hit Reaction - VFX - Damage"] = {
439620,
},
["邃影斩"] = {
439621,
439686,
},
["网丝吊索"] = {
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
["回响之影"] = {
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
["汰劣程序"] = {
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
["牢不可破的铁质神像"] = {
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
["召唤泽地谋杀之爪"] = {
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
["暮落"] = {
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
["铋矿"] = {
439705,
},
["亚基矿"] = {
439707,
},
["镔爪矿"] = {
439708,
},
["富铋矿"] = {
439709,
},
["富亚基矿"] = {
439710,
},
["富镔爪矿"] = {
439711,
},
["铋矿层"] = {
439712,
},
["亚基矿层"] = {
439713,
},
["镔爪矿层"] = {
439714,
},
["晶化的铋矿"] = {
439715,
},
["晶化的亚基矿"] = {
439716,
},
["晶化的镔爪矿"] = {
439717,
},
["低泣的铋矿"] = {
439718,
},
["低泣的亚基矿"] = {
439719,
},
["低泣的镔爪矿"] = {
439720,
},
["“易采”铋矿"] = {
439721,
},
["“易采”亚基矿"] = {
439722,
},
["“易采”镔爪矿"] = {
439723,
},
["伪装的铋矿"] = {
439724,
},
["伪装的亚基矿"] = {
439725,
},
["伪装的镔爪矿"] = {
439726,
},
["缠网铋矿"] = {
439727,
},
["缠网亚基矿"] = {
439728,
},
["缠网镔爪矿"] = {
439729,
},
["富矿主题"] = {
439735,
},
["矿层主题"] = {
439736,
},
["晶化主题"] = {
439737,
},
["低泣主题"] = {
439738,
},
["“易采”主题"] = {
439739,
},
["伪装主题"] = {
439740,
},
["缠网主题"] = {
439741,
},
["过载晶化"] = {
439742,
},
["过载低泣"] = {
439743,
},
["过载炸药"] = {
439744,
},
["过载缠网矿脉"] = {
439747,
456294,
},
["卸除"] = {
439772,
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
["侵蚀喷涌"] = {
451471,
451479,
451499,
},
["被感染的子嗣"] = {
455284,
},
["[DNT] Push Essence Tutorial"] = {
439828,
},
["冰冷回斥"] = {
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
["轰雷闪电"] = {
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
["暴怒元素"] = {
439866,
},
["茫野猎手"] = {
439868,
},
["荒野追猎者之韧"] = {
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
["坚毅兴荣"] = {
439880,
},
["[DNT] Reverse Cast Mirror Image"] = {
439881,
},
["根须网道"] = {
439882,
439887,
439888,
},
["战略灌注"] = {
439890,
439891,
},
["Bombing Credits [DNT]"] = {
439892,
},
["纠缠旋风"] = {
439895,
},
["[DNT] Client Scene: Brinthe Becomes High Speaker"] = {
439896,
465025,
},
["蠕虫之门"] = {
439899,
439900,
},
["万华疾行"] = {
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
["骑乘蠕虫"] = {
439914,
439916,
439923,
439925,
},
["[DNT] Storm Sudden Death Aura - Intensity Four"] = {
439915,
},
["致命之匕"] = {
439919,
},
["默认武器"] = {
439921,
},
["有裂纹的铁斧"] = {
439922,
},
["钙化重剑"] = {
439924,
},
["荒野追猎者之力"] = {
439926,
},
["黑钢利刃"] = {
439927,
},
["霸业枭雄的鎏金符印"] = {
439928,
},
["自然牵绊"] = {
439929,
},
["霸业枭雄的精工细剑"] = {
439930,
},
["霸业枭雄的白银弯刀"] = {
439931,
},
["霸业枭雄的飞首斧"] = {
439933,
},
["邃影步"] = {
439940,
439941,
440417,
440418,
},
["霸业枭雄的手炮"] = {
439949,
},
["铜质火炮"] = {
439950,
},
["神奇的多发火枪"] = {
439951,
},
["默认枪械"] = {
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
["日常任务：雄狮港"] = {
439963,
439965,
},
["日常任务：统御岗哨"] = {
439964,
439966,
},
["日常任务：卡拉克西"] = {
439967,
439969,
},
["[DNT] Reverse Cast Copy Brann"] = {
439968,
},
["[DNT] Undead Clone Shimmer"] = {
439970,
},
["日常任务：云端翔龙骑士团"] = {
439972,
439973,
},
["日常任务：永恒岛"] = {
439974,
439975,
},
["日常任务：雷神岛"] = {
439976,
439977,
439978,
439979,
},
["炽焰之雨"] = {
439986,
},
["[DNT] Free Priest"] = {
439993,
},
["召唤深紫"] = {
439999,
},
["束缚之网"] = {
440001,
464748,
},
["大地之雨"] = {
440101,
},
["凝望平和"] = {
440008,
},
["Blood Burst [DNT]"] = {
440011,
},
["[DNT] Priest Follow"] = {
440017,
},
["移除蛛网"] = {
440018,
1294176,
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
["萨拉恩的暴虐"] = {
440040,
},
["萨拉恩的凶狂"] = {
440044,
},
["佩罗萨恩的印记"] = {
440045,
},
["萨维斯的印记"] = {
440046,
},
["每周觉醒活动"] = {
440047,
},
["怨怒祭仪"] = {
440048,
},
["冷心策略"] = {
440051,
},
["葬身陨灭之种"] = {
440055,
},
["萨特诅咒"] = {
440057,
},
["虚弱光环"] = {
440059,
449587,
},
["瑟雷姆的坚韧"] = {
440065,
},
["邪蹄诡图"] = {
440070,
},
["Remove Validation [DNT]"] = {
440075,
},
["[DNT] Pet Test"] = {
440076,
},
["页岩步"] = {
440099,
440100,
},
["满上"] = {
440104,
440147,
},
["Flight Aura [DNT]"] = {
440115,
460471,
1215271,
1256804,
},
["祥和体质"] = {
440116,
},
["孪生双芽"] = {
440117,
},
["茁壮植被"] = {
440119,
},
["爆裂增生"] = {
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
["寒冰镰刀"] = {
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
["蜂蜜料汁"] = {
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
["蛛魔血池"] = {
440165,
},
["妖魂踏雕文"] = {
440170,
},
["孢子收集器"] = {
440173,
440174,
},
["晶脉强化"] = {
440183,
},
["击掌！"] = {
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
["线性轰炸"] = {
440203,
},
["Notes Event Started Ping [DNT]"] = {
440209,
},
["[DNT] Summon Lava Slug"] = {
440211,
},
["侵蚀之网"] = {
440214,
},
["永久假死（无动画，自身）"] = {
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
["爬满蜘蛛"] = {
440239,
},
["挣脱蛛网"] = {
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
["狗头人网子"] = {
440248,
445925,
},
["晋升堡垒之矛雕文"] = {
440250,
},
["恶魔追击雕文"] = {
440251,
},
["燃焰饲魂雕文"] = {
440255,
},
["极乐敕令雕文"] = {
440256,
},
["控心术雕文"] = {
440257,
},
["憎恶附肢雕文"] = {
440258,
},
["死亡飞轮雕文"] = {
440261,
},
["变易幻能雕文"] = {
440262,
},
["璀璨火花雕文"] = {
440264,
},
["精序兵戈雕文"] = {
440265,
},
["圣洁鸣钟雕文"] = {
440267,
},
["四季祝福雕文"] = {
440268,
},
["申斥回响雕文"] = {
440270,
},
["败血刃伤雕文"] = {
440272,
},
["狂热鞭笞雕文"] = {
440275,
},
["始源之潮雕文"] = {
440276,
},
["怒意生威"] = {
440277,
},
["灵魂腐化雕文"] = {
440278,
},
["打开格栅"] = {
440280,
},
["符刻坚甲"] = {
440282,
440289,
440290,
},
["万灵之召雕文"] = {
440286,
},
["激变蜂群雕文"] = {
440287,
},
["振奋嘶嚎"] = {
440288,
},
["Peculiar Fungi"] = {
440294,
},
["奇特的真菌 - 已查看"] = {
440298,
},
["讯问"] = {
440301,
1216647,
1216737,
},
["Alchemy Event Started Ping [DNT]"] = {
440303,
},
["撤出"] = {
440320,
},
["毒素设备01召唤"] = {
440322,
440323,
440325,
},
["萨拉塔斯的赠礼"] = {
440328,
},
["[DNT] Tank"] = {
440356,
},
["[DNT] Assist"] = {
440358,
},
["强化视觉"] = {
440365,
441000,
},
["乌克门头领的香蕉火炮"] = {
440369,
440374,
},
["注孢视觉"] = {
440379,
},
["虚空溃灭"] = {
440377,
440403,
440407,
440413,
440566,
453683,
},
["粉色雷象：载具"] = {
440382,
},
["沾染鞭笞菇之尘"] = {
440383,
},
["沾满鞭笞菇之尘"] = {
440385,
},
["[DNT] Storm Sudden Death Aura - V2"] = {
440392,
},
["时空奔行者的优势"] = {
440393,
},
["粉色雷象冲锋"] = {
440394,
},
["[DNT] Negatively Charged"] = {
440410,
},
["骑乘粉色雷象"] = {
440415,
440423,
},
["暗影瞬步"] = {
440419,
440425,
440434,
},
["黑暗偏执"] = {
440420,
441285,
},
["[DNT]Red Flower Kill Credit Spell"] = {
440428,
},
["着装得体"] = {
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
["捉迷藏"] = {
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
["强制施放炎拳"] = {
440443,
},
["土灵解锁"] = {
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
["霜凝匕首"] = {
440468,
441295,
},
["坠焰"] = {
440473,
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
["召唤1个蛛魔甲虫"] = {
440485,
},
["[DNT] Investigate Fail Ping"] = {
440500,
456315,
},
["穿刺喷发"] = {
440503,
},
["贯穿尖刺"] = {
440507,
449038,
449040,
449045,
449047,
449049,
449050,
449051,
449061,
449062,
449064,
449065,
},
["<DNT> Start Conversation>"] = {
440515,
},
["气穴"] = {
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
["引爆地雷"] = {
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
["觉醒之鳞"] = {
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
["携带补给"] = {
440550,
},
["Kobold Lt Death Ping [DNT]"] = {
440554,
},
["召唤蜃鱼人诱饵"] = {
440555,
},
["<DNT> Anduin Follow"] = {
440556,
440559,
},
["<DNT> Send Anduin to Turn in Spot"] = {
440570,
},
["蛛魔飞虫"] = {
440571,
},
["巫妖王之怒宠物解锁"] = {
440575,
},
["深凿重创"] = {
440576,
},
["巫妖王之怒坐骑解锁"] = {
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
["蛛网飞弹"] = {
440619,
},
["灯塔"] = {
440621,
},
["黑血召唤"] = {
440644,
},
["试错求真"] = {
440647,
},
["已经下令"] = {
440649,
},
["强化！"] = {
440655,
},
["完美预示"] = {
440661,
},
["防微杜渐"] = {
440662,
},
["救世时刻"] = {
440669,
},
["神圣之羽"] = {
440670,
},
["预见治疗"] = {
440671,
},
["分秒必争"] = {
440681,
},
["[DNT] Holding Mug"] = {
440682,
},
["[DNT]Emberthal Turn-in Conversation Aura"] = {
440688,
},
["无尽长夜"] = {
440689,
442275,
442276,
442277,
442278,
442584,
},
["炼金轰炸"] = {
440691,
440694,
},
["Arcane Spell Visual"] = {
440706,
},
["Arcane Spell Visual 2"] = {
440708,
},
["弩炮"] = {
440714,
1244182,
1244213,
1244615,
1254395,
1254396,
},
["调试魔杖"] = {
440716,
445550,
},
["附近有结界"] = {
440717,
},
["[DNT] Node Kill Credit"] = {
440718,
1232053,
},
["Brinthe Takeoff [DNT]"] = {
440719,
},
["校准节点"] = {
440723,
440736,
440737,
},
["加固架子"] = {
440732,
},
["松脱的架子"] = {
440733,
},
["提高外观修正"] = {
440735,
},
["洞悉大局"] = {
440738,
},
["[DNT] Cancel Beckon Conversation"] = {
440740,
},
["双重视界"] = {
440742,
},
["校准"] = {
440749,
440753,
440755,
460961,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Decoy Detected - 1. Ping Area Trigger Creator"] = {
440750,
},
["[DNT] Void Zone - Grant Experience - Pirate Loot"] = {
440758,
},
["传送至某个地方"] = {
440765,
446148,
},
["安全无虞"] = {
440766,
},
["拖往安全处"] = {
440767,
440770,
},
["阿莱克的回程坐骑"] = {
440787,
},
["军械：虚触武器"] = {
440797,
},
["[DNT] Wenren Helped Kill Credit"] = {
440799,
},
["黑暗废魔"] = {
440800,
454762,
458117,
458183,
},
["暗隙撞击"] = {
440807,
458850,
},
["卷轴承载者"] = {
440814,
},
["No NPC Damage Below 100%"] = {
440816,
},
["赤精之仁"] = {
440834,
},
["[DNT] Unlearn Timerunning Utility Spells"] = {
440850,
},
["寒霜护盾"] = {
440857,
},
["飨魂"] = {
444072,
444842,
},
["Pipe Cap [DNT]"] = {
440863,
},
["符文锁生成"] = {
440866,
},
["尼鲁巴尔前门"] = {
440867,
},
["弹幕光环"] = {
440871,
440894,
},
["Put Me in the Water Aura [DNT]"] = {
440872,
440979,
},
["尼鲁巴尔宫殿"] = {
440875,
},
["蜜雨如注"] = {
440876,
440880,
440881,
},
["Kill Trigger"] = {
440877,
},
["尼鲁巴尔兵营"] = {
440878,
},
["尼鲁巴尔大桥"] = {
440879,
},
["前往潜暗之峡"] = {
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
["把我放到水里"] = {
440980,
},
["[DNT] Fearbreaker Aura"] = {
440907,
443627,
},
["尼鲁巴尔进化室"] = {
440908,
},
["Phase: Murmuring Guards [DNT]"] = {
440909,
},
["尼鲁巴尔殿堂"] = {
440910,
},
["尼鲁巴尔血池"] = {
440911,
},
["越时混乱"] = {
440916,
},
["Fist Weapons [DNT]"] = {
440918,
},
["越时之触"] = {
440920,
},
["精制毛皮 - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
440929,
},
["精制毛皮 - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
440934,
},
["精制皮革 - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
440937,
},
["精制皮革 - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
440938,
},
["涤净凶狂"] = {
440940,
},
["精制几丁质 - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
440942,
},
["精制几丁质 - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
440943,
},
["打磨小刀"] = {
440977,
1223388,
},
["Destroy Fish On Abandon [DNT]"] = {
440982,
},
["玄夜会击退"] = {
440984,
440985,
440986,
},
["Cosmetic - EmoteWave Sitting"] = {
440988,
},
["取消大门阻挡"] = {
440990,
440994,
},
["地崩山摧"] = {
440992,
},
["百战活力"] = {
440993,
},
["卡住"] = {
440998,
},
["看我！"] = {
441002,
1260813,
},
["携带披风"] = {
441006,
},
["携带手套"] = {
441007,
},
["携带泰坦装置"] = {
441009,
},
["Holding Weapons [DNT]"] = {
441013,
},
["狂暴者信息素"] = {
441016,
},
["燃灯者"] = {
441022,
464575,
},
["蛛魔信息素"] = {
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
["交出披风"] = {
441026,
},
["交出手套"] = {
441027,
},
["交出武器"] = {
441028,
},
["交出泰坦装置"] = {
441029,
441854,
},
["Deliver Cinderbrew KC [DNT]"] = {
441034,
},
["[DNT] Create Cinderbrew Sampler"] = {
441036,
},
["不稳定的信息素"] = {
441037,
441038,
441039,
441040,
},
["涤净仇恨"] = {
441046,
},
["涤净骄傲"] = {
441048,
},
["涤净愤怒"] = {
441050,
},
["符烙胸甲"] = {
441051,
},
["符烙之靴"] = {
441052,
},
["符烙手套"] = {
441053,
},
["符烙帽子"] = {
441054,
},
["符烙裤子"] = {
441055,
},
["符烙肩章"] = {
441056,
},
["符烙腰带"] = {
441057,
},
["符烙束腕"] = {
441058,
},
["刻纹链甲"] = {
441059,
},
["刻纹便鞋"] = {
441060,
},
["刻纹护手"] = {
441061,
},
["刻纹头盔"] = {
441062,
},
["刻纹护腿"] = {
441063,
},
["刻纹肩甲"] = {
441064,
},
["刻纹腰链"] = {
441065,
},
["刻纹腕扣"] = {
441066,
},
["[DNT] Cancel Stealth"] = {
441071,
},
["回忆磁铁"] = {
441075,
441078,
441095,
},
["宝石回收"] = {
441085,
441086,
453472,
453473,
},
["磁力震爆"] = {
441105,
},
["Lances Visual"] = {
441107,
},
["上古谋略"] = {
441111,
},
["蜂爆弹"] = {
441119,
441123,
},
["召唤脸上的蜘蛛"] = {
441121,
},
["[DNT] Combat Section 1!"] = {
441122,
447530,
},
["餍血振音"] = {
441131,
460613,
},
["小型卵"] = {
441138,
444332,
452661,
453962,
457547,
},
["Weapon Visual [DNT]"] = {
441139,
},
["淤肿"] = {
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
["隐秘之刃"] = {
441144,
441146,
459485,
},
["ZZ-01-47正常回复"] = {
441156,
},
["ZZ-01-47唐突回复"] = {
441158,
},
["ZZ-01-47 - 哔哔回复"] = {
441159,
},
["年岁之智"] = {
441167,
},
["大型卵"] = {
441174,
442691,
452665,
453969,
},
["斯卡丁诱饵"] = {
441178,
441218,
441220,
},
["豪气畅饮"] = {
441214,
},
["脉动光环"] = {
441217,
},
["Study the Altar [DNT]"] = {
441223,
441349,
441350,
},
["纺丝者之友"] = {
441227,
465376,
465720,
465721,
},
["Cosmetic - EmoteTalk Upper"] = {
441232,
441234,
},
["密文：爆击"] = {
441236,
},
["密文：急速"] = {
441237,
},
["密文：精通"] = {
441238,
},
["密文：全能"] = {
441239,
},
["Reset Combat [DNT]"] = {
441249,
},
["镜影"] = {
441250,
},
["修理包"] = {
446113,
},
["疗愈蜂蜜"] = {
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
["调虎离山"] = {
441263,
},
["巨人狂暴"] = {
441264,
},
["洞穴生物"] = {
441267,
},
["静电遮蔽"] = {
441269,
},
["Zap [DNT]"] = {
441271,
463861,
},
["出其不意"] = {
441273,
},
["隐藏狗头人"] = {
441278,
},
["召唤了狗头人"] = {
441279,
},
["召唤了斯卡丁"] = {
441280,
},
["[DNT] Burning Flames"] = {
441292,
441393,
},
["11.0第2区域 - 满级 - 第3章 - 任务02 - 侦测宽限期"] = {
441309,
},
["撕裂伤口"] = {
441314,
},
["锋锐之爪"] = {
441315,
},
["飞跃狂乱"] = {
441316,
441319,
441341,
441343,
},
["Extraction [DNT]"] = {
441317,
},
["无瑕之形"] = {
441321,
441326,
},
["[DNT] Investigation Success"] = {
441322,
},
["[DNT] Vehicle Test Spell"] = {
441323,
},
["旅店椅子载具"] = {
441328,
},
["Spawn Sound [DNT]"] = {
441331,
},
["[DNT] Attack2HL>CombatWound"] = {
441332,
},
["易爆觉醒"] = {
441334,
},
["[DNT] Zarein Zaps Victims"] = {
441338,
},
["狂蜂怒火"] = {
441351,
441353,
},
["[DNT] Time Bubble"] = {
441356,
1241140,
},
["聆听颂唱"] = {
441358,
},
["闪烁打击"] = {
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
["身轻如燕"] = {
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
["畏惧黑暗"] = {
441390,
441633,
},
["凝结寒霜"] = {
441396,
441400,
},
["胆大包天"] = {
441398,
},
["诡计多端"] = {
441403,
},
["暗影癫狂"] = {
441405,
},
["[DNT] Countdown Aura"] = {
441407,
},
["不必多疑"] = {
441415,
},
["Phase Transition P2 -> P1"] = {
441427,
},
["云雾笼罩"] = {
441429,
441587,
},
["失败批次"] = {
441434,
441496,
441501,
441505,
},
["圣光长枪"] = {
441435,
448053,
},
["机语者酒吧"] = {
441438,
},
["Spawn Machine Speaker [DNT]"] = {
441440,
},
["圣光之恩"] = {
441442,
},
["Phase Transition P1 -> P2"] = {
441445,
1230231,
},
["蒙福武器握柄"] = {
441460,
},
["蠕动装甲带"] = {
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
["绝命之刺"] = {
441485,
441489,
443487,
450697,
},
["Winter Veil Suit [DNT]"] = {
441486,
},
["真空吸尘器"] = {
441488,
},
["故事不讲了！"] = {
441494,
446746,
},
["真空吸尘"] = {
441495,
441500,
441516,
441603,
},
["刀具"] = {
441521,
},
["召唤刀具"] = {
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
["套装：暗矛赤诚"] = {
441539,
},
["大法师的视界"] = {
441541,
},
["疏通下水道"] = {
441542,
441550,
},
["移除锁链"] = {
441544,
},
["牵引蛛网"] = {
441546,
441547,
450900,
},
["下水道疏通完成"] = {
441549,
},
["Drain Area Trigger [DNT]"] = {
441552,
},
["召唤海藻首领"] = {
441555,
},
["过载密文"] = {
441573,
},
["苏雷吉打击"] = {
441611,
441621,
},
["气动吸尘器"] = {
441580,
},
["<DNT> KC"] = {
441592,
457131,
457499,
460844,
},
["蛛网漩涡"] = {
441644,
441788,
457327,
},
["Motherlode Accept - Ping ZZ"] = {
441629,
},
["达格兰全息影像——主矿脉线任务接受"] = {
441632,
},
["[DNT]Ping Wife to Eat Husband"] = {
441637,
},
["异能嗜血"] = {
441645,
},
["[DNT]Kill and Eat Husband"] = {
441648,
},
["KC: Shinies Collected [DNT]"] = {
441649,
},
["故事开始"] = {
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
["恶性烟雾"] = {
441653,
},
["Shadowvein Mine Final Lever Activation Credit [DNT]"] = {
441655,
},
["延迟自身屏幕抖动"] = {
441658,
},
["麦格尼？"] = {
441660,
},
["网缚蜡烛"] = {
441664,
},
["“水桶”贝尼"] = {
441665,
},
["力量源泉"] = {
441675,
},
["雷象跳板"] = {
441677,
},
["兽形精通"] = {
441678,
441685,
441686,
},
["压抑虚空"] = {
1232957,
1242134,
1284468,
},
["Motherlode Complete - Ping ZZ"] = {
441694,
},
["蛮熊潜能"] = {
441695,
441698,
},
["达格兰全息影像——主矿脉线任务完成"] = {
441697,
},
["灵猫潜能"] = {
441701,
441702,
},
["古怪异象"] = {
441707,
441710,
},
["取消麦格尼"] = {
441708,
},
["停止控制"] = {
441709,
},
["召唤了营救远征队成员"] = {
441713,
},
["凯旋步伐"] = {
441714,
},
["缠网缓落"] = {
441715,
},
["[DNT] Q6 Client Scene"] = {
441718,
},
["请君入瓮"] = {
441720,
},
["[DNT] Shraubendre Supercharge"] = {
441723,
},
["蛛网缚索"] = {
441724,
},
["[DNT] Robot Attack Complete"] = {
441729,
},
["黑化箭"] = {
441730,
},
["[DNT] 11.0 Z1 - Max Level - 15 - Teleport to Start"] = {
441734,
},
["“易采”炸弹"] = {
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
["静石青蛙陷阱"] = {
441761,
},
["[DNT] Pass Damage"] = {
441758,
470510,
},
["维护光束"] = {
441770,
441864,
442748,
},
["陷阱猛咬"] = {
441771,
},
["熵能弹幕"] = {
460599,
},
["[DNT] \"Go Loud\" Explosion Timeline Scene"] = {
441778,
},
["石化封存"] = {
441779,
},
["现实之束"] = {
441780,
},
["锋化之刃"] = {
441786,
},
["掘地冲锋"] = {
441790,
448269,
448270,
448271,
448274,
451328,
},
["掘进喷发"] = {
441791,
1223006,
1226289,
1227777,
1227779,
},
["信息素帷纱"] = {
441795,
442178,
442185,
},
["暗影爆破"] = {
441803,
},
["暗影圣物"] = {
441805,
},
["恐惧创痕"] = {
441809,
441812,
451177,
},
["无情攻势"] = {
441814,
441817,
},
["圣光之枪"] = {
441815,
441816,
441818,
},
["暗影重围"] = {
441820,
},
["Play Conversation [DNT]"] = {
441826,
},
["加深伤口"] = {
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
["呕吐出血"] = {
442631,
442635,
442656,
445936,
454848,
464223,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G3 Ping to ZZ Interact"] = {
441833,
},
["利爪狂暴"] = {
441835,
},
["兽群韧性"] = {
441844,
},
["不畏强敌"] = {
441846,
},
["塑模"] = {
441849,
},
["[DNT] Finich combat section 1"] = {
441858,
},
["为ZZ指示电池"] = {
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
["指示电池爆炸"] = {
441889,
},
["电池爆炸"] = {
441890,
},
["蛛魔之网暗雷悬挂"] = {
441892,
},
["[DNT] Whiskerlash Skull Hat"] = {
441898,
},
["燧酿炸弹"] = {
442053,
},
["被困住！"] = {
441928,
1246301,
1246783,
1246979,
1248772,
1253155,
},
["挖出"] = {
441933,
},
["免费食物"] = {
441950,
},
["隐秘伪装"] = {
441952,
},
["捉蝴蝶"] = {
441953,
},
["翩戏蝴蝶"] = {
441954,
},
["<DNT> Play Conversation"] = {
441956,
442189,
451182,
451184,
451186,
451192,
1226078,
1226750,
1238146,
1272117,
1272386,
1272963,
1276297,
1276955,
},
["火虫罐"] = {
441962,
442094,
442099,
442101,
},
["契约技能"] = {
441963,
},
["上古秘艺"] = {
441965,
},
["上古凶暴"] = {
441967,
},
["上古迅捷"] = {
441968,
},
["上古饥渴"] = {
441977,
1233463,
1233466,
},
["上古奇策"] = {
441981,
},
["套装：露可的面具"] = {
441987,
},
["套装：希蒂-柯沃的面具"] = {
441988,
},
["[DNT] Drain Cosmetic Phase"] = {
441989,
},
["黑暗中的一缕明光"] = {
441991,
},
["实验室通行权"] = {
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
["侦测幻象"] = {
442036,
},
["纺丝之茧"] = {
442039,
442040,
442303,
442323,
},
["侦测者"] = {
442041,
},
["不稳定的混合物：深眠"] = {
442044,
},
["[DNT] Splash Visual"] = {
442051,
},
["碎甲钢斩"] = {
442052,
},
["来咯！"] = {
442077,
442078,
},
["来咯"] = {
442079,
},
["生成矿块"] = {
442086,
442087,
442088,
442089,
442090,
442091,
},
["水流急射"] = {
1272336,
1291261,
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
["暗影屠灭"] = {
442114,
442115,
},
["泛泡"] = {
442117,
442122,
},
["挖得太高了"] = {
442118,
442165,
},
["[DNT] Awakening The Machine End/Teleport/Failstate"] = {
442120,
},
["报告"] = {
442123,
},
["First Ascended Name Override [DNT]"] = {
442127,
},
["不稳定的混合物：回春"] = {
442130,
},
["不稳定的混合物：苦难"] = {
442131,
},
["不稳定的混合物：不屈"] = {
442132,
},
["不稳定的混合物：贪食"] = {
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
["闪电齐射"] = {
442142,
442922,
442943,
450925,
451129,
458958,
458959,
},
["<DNT> Send Event"] = {
442152,
},
["柔和之光"] = {
442167,
},
["纪念失能的土灵"] = {
442170,
},
["耀光炫目"] = {
442172,
442173,
},
["沙尘萃取"] = {
442174,
},
["海藻萃取"] = {
442175,
},
["流水萃取"] = {
442176,
},
["危险空域"] = {
442187,
447498,
456486,
},
["[DNT]Cancel Husband Nerubian Summon"] = {
442195,
},
["形势安全！"] = {
442196,
},
["援助克拉斯金"] = {
442198,
},
["Channel: Dark Water Magic to Target and cosmetic stun"] = {
442199,
},
["Summon Webslinger [DNT]"] = {
442200,
461340,
},
["垂荡！"] = {
442209,
},
["[DNT] Player Mounts Shraubendre - 12"] = {
442220,
},
["Small Distraction - Credit"] = {
442245,
},
["召唤网法师"] = {
442249,
1283246,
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
["能量100"] = {
442262,
},
["Despawn Me (DNT)"] = {
442265,
},
["地雷菇喷发"] = {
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
["扬升乱舞"] = {
442287,
},
["测试入鞘"] = {
442288,
},
["血腥终点"] = {
442289,
},
["战刃绝技"] = {
442290,
444661,
444810,
},
["收割者战刃"] = {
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
["丝网裹体"] = {
442304,
442309,
},
["侦察晦幽集市"] = {
442308,
442310,
},
["侦察颤搐峡谷"] = {
442312,
},
["[DNT] Haimaz Flower Hat"] = {
442314,
},
["召唤之河"] = {
455493,
},
["[DNT] 11.0 Z1 - Max Level - Stormriders Assessed"] = {
442317,
},
["故事而已"] = {
442318,
442322,
},
["[DNT] Healer Threat Reduction"] = {
442320,
},
["[DNT] Trigger Shraubendre"] = {
442325,
},
["精制铋矿|A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
442328,
},
["精制铋矿|A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
442329,
},
["精制亚基矿|A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
442330,
},
["精制亚基矿|A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
442331,
},
["精制镔爪矿|A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
442332,
},
["精制镔爪矿|A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
442333,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe 1 Egress - Teleport Version [DNT]"] = {
442335,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe 2 Egress - Teleport Version [DNT]"] = {
442336,
},
["启动巨龙群岛"] = {
442340,
},
["[DNT]Ping Guardian Klaskin to Despawn"] = {
442341,
},
["启动查拉雷克洞窟和时光裂隙"] = {
442342,
},
["启动翡翠梦境"] = {
442343,
},
["[DNT]Ping Snack Klaskin to Teleport"] = {
442344,
},
["[DNT] Hearing Whispers"] = {
442346,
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
["召唤埃尔默·西德哈特"] = {
442368,
442370,
},
["闪电壁垒"] = {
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
["投掷星芒微光"] = {
442388,
},
["星芒微光"] = {
442389,
},
["<DNT> Delay Test"] = {
442394,
},
["Burrow Effect [DNT]"] = {
442398,
},
["蹦蹦跳跳！"] = {
442414,
442415,
1281715,
},
["铁织长枪"] = {
442418,
},
["[DNT] Player Tracker - Teammate In Storm"] = {
442420,
},
["冷静！"] = {
442427,
},
["冬幕节爆竹"] = {
442433,
},
["风暴执政官"] = {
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
["战刃乱舞"] = {
442435,
},
["地下堡伙伴"] = {
442446,
},
["KC: Helped Small [DNT]"] = {
442447,
},
["阴织囚笼"] = {
450754,
},
["白银之手石角兽"] = {
442454,
},
["[DNT] Lightning Absorb"] = {
442458,
},
["黑血之力"] = {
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
["排队等待“王者的耐心”场景战役"] = {
442473,
442474,
},
["KC: Helped Large [DNT]"] = {
442481,
},
["寒芒之刃"] = {
442492,
},
["锐意交锋"] = {
442497,
},
["Cruel [DNT]"] = {
442499,
442500,
},
["战刃渴望"] = {
442502,
442503,
442507,
463765,
},
["清洁长青苔的土灵"] = {
442513,
},
["欢乐时光"] = {
442525,
442542,
442545,
},
["微光明照"] = {
442529,
},
["炽光烈焰"] = {
442534,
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
["腐蚀之影"] = {
442553,
},
["微光闪动"] = {
442564,
},
["掠幽几丁质"] = {
442566,
},
["注雷之革"] = {
442567,
},
["Convo Launcher - Midpoint [DNT]"] = {
442568,
},
["无晖甲壳"] = {
442569,
},
["Maintain Summon - Batzvara [DNT]"] = {
442570,
442571,
},
["掣雷之皮"] = {
442572,
},
["[DNT] Time Boss Non Interactable"] = {
442576,
},
["假死（坐着，掏出武器）"] = {
442588,
},
["Storm Energy [DNT]"] = {
442590,
442591,
},
["不屑一顾"] = {
442611,
},
["从无怜悯"] = {
442612,
442613,
472660,
},
["唤醒感官"] = {
442614,
},
["收割者印记"] = {
442624,
442679,
},
["娴熟打磨"] = {
442626,
1226060,
},
["大师级打磨"] = {
442630,
1226061,
},
["战斗之环攻击者信号"] = {
442634,
467623,
1227591,
},
["娴熟庖解"] = {
442637,
},
["专家级庖解"] = {
442639,
},
["大师级庖解"] = {
442640,
},
["蜂拥惊喜"] = {
442641,
442995,
},
["那是什么？"] = {
442642,
442653,
},
["高光虹鱼鱼饵"] = {
442644,
},
["静谧河鲈鱼饵"] = {
442645,
},
["多恩梭鱼鱼饵"] = {
442646,
},
["阿拉索锤头鲨鱼饵"] = {
442647,
},
["咆哮的渔夫寻猎者鱼饵"] = {
442648,
},
["灌注：水晶"] = {
442649,
},
["灌注：孢子"] = {
442650,
},
["灌注：蠕动"] = {
442651,
},
["隐秘生物之饵"] = {
442652,
},
["兽饵气息"] = {
442654,
},
["至高兽饵"] = {
442655,
},
["Delve Key Pickup Credit"] = {
442658,
},
["排队等待摧毁城墙！场景战役"] = {
442667,
442668,
},
["排队等待风暴之海码头场景战役"] = {
442669,
},
["排队等待突袭绍尔马拉场景战役"] = {
442670,
},
["排队等待突袭赞布图拉场景战役"] = {
442671,
},
["排队等待直冲云霄！场景战役"] = {
442672,
442673,
},
["排队等待山怖之死场景战役"] = {
442674,
442675,
},
["排队等待雷电之王的藏宝库场景战役"] = {
442676,
},
["Mole Target [DNT]"] = {
442677,
},
["Marker Guide [DNT]"] = {
442681,
},
["奥达奇战术"] = {
442683,
},
["酣战热血"] = {
442686,
442688,
442695,
1227062,
},
["雪怒的指引"] = {
442687,
},
["Alleria Timeline [DNT]"] = {
442692,
},
["巨型蜘蛛诞生"] = {
442697,
},
["AlleriaRemovedVoidBubble [ DNT]"] = {
442698,
443187,
},
["多汁的肉虫"] = {
442700,
},
["怨仇烈焰之灵"] = {
443100,
},
["奥蕾莉亚虚空"] = {
442707,
},
["闲人勿入！"] = {
442709,
},
["11.0第2区域 - 满级 - 第3章 - 任务11 - 闲人勿入反冲"] = {
442712,
},
["Q06 Cancel [DNT]"] = {
442713,
},
["一人成军"] = {
442714,
},
["排队等待寻找秘制原料场景战役"] = {
442716,
},
["排队等待汤面时间场景战役"] = {
442717,
},
["奥达奇之怒"] = {
442718,
444806,
},
["暴食蠕虫诞生"] = {
442722,
},
["鲜血寄生虫"] = {
442728,
},
["[DNT] Cosmetic Dust Visual Attack No Target"] = {
442729,
},
["不朽灵魂"] = {
442736,
442788,
},
["荒蚺彩蛋篮"] = {
442741,
},
["闭关修行"] = {
442743,
},
["能量点心！"] = {
442746,
442751,
},
["11.0第2区域 - 第3章 - 任务11 - 首领 - 2.抓握"] = {
442791,
},
["腥红溢流"] = {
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
["11.0第2区域 - 第3章 - 任务11 - 首领 - 1.抓握"] = {
442805,
},
["穷寇当逐"] = {
442806,
474339,
},
["[DNT] War Golems Awaken [WGA]"] = {
442815,
},
["[DNT] Ping Beast Captive"] = {
442899,
},
["Keep Ending Scene Active [DNT]"] = {
442907,
},
["迅速出击"] = {
442914,
442917,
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
["巡逻火炬"] = {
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
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
