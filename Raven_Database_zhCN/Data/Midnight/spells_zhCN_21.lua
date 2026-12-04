local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "zhCN" then return end

local spells = {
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
1326214,
1331901,
},
["[DNT] Woods Witch - Arena FX"] = {
1326246,
1326254,
},
["[DNT] Woods Witch - Spotlight - Disable Aura"] = {
1326255,
},
["收集节庆红烛"] = {
1326321,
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
["套装：红绿奇趣运动装"] = {
1326630,
},
["[DNT] Wilds Witch - Spawn"] = {
1326631,
1326913,
1326920,
},
["[DNT] Recovered Stolen Present - Canceled"] = {
1326759,
},
["收集说书人的诅咒窥镜"] = {
1326829,
},
["收集说书人的窥镜"] = {
1326834,
},
["收集诡秘窥镜"] = {
1326838,
},
["收集猩红窥镜"] = {
1326842,
},
["收集受咒窥镜"] = {
1326844,
},
["收集妖精窥镜"] = {
1326846,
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
["收集佩佩爷爷"] = {
1326956,
},
["荒林之咒"] = {
1327117,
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
["受咒袖珍魔典"] = {
1327156,
},
["智慧泉涌"] = {
1327239,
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
["收集冰霜木屋小窝"] = {
1328437,
},
["收集温馨木屋小窝"] = {
1328439,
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
["收集光铸暴风城岗哨"] = {
1329323,
},
["套装：野蛮白银护甲"] = {
1329374,
},
["套装：野蛮黄金护甲"] = {
1329391,
},
["套装：野蛮铁质护甲"] = {
1329413,
},
["套装：野蛮钢铁护甲"] = {
1329423,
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
["[DNT] Restore"] = {
1332251,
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
["收集棋盘工艺被遗忘者棋子"] = {
1309251,
},
["收集棋盘工艺人类棋子"] = {
1309253,
},
["12.1.5 Kithix - Campaign - Epilogue - Lor'themar Zul'jarra Convo (AS)"] = {
1301309,
},
["世界之魂辉闪"] = {
1302263,
},
["12.1.5 Kithix - Campaign - Epilogue - What the World Sees - Turn In (AS)"] = {
1302513,
},
["收集万圣节庄园完整布局房间"] = {
1316945,
},
["收集幽潮大桌"] = {
1317615,
},
["收集幽潮边桌"] = {
1317618,
},
["收集幽潮用餐椅"] = {
1317620,
},
["收集幽潮沙发"] = {
1317626,
},
["收集小型幽潮地毯"] = {
1317628,
},
["收集幽潮地毯"] = {
1317630,
},
["收集幽潮咖啡桌"] = {
1317632,
},
["收集幽潮三角钢琴"] = {
1317634,
},
["收集幽潮触须"] = {
1317640,
},
["收集幽潮展示架"] = {
1317642,
},
["收集幽潮附魔蜡烛"] = {
1317644,
1317665,
},
["收集幽潮吊灯"] = {
1317646,
},
["收集幽潮灯台"] = {
1317650,
},
["收集幽潮大烛台"] = {
1317653,
},
["收集幽潮书柜"] = {
1317655,
},
["收集幽潮地板门"] = {
1317657,
},
["收集幽潮高脚附魔蜡烛"] = {
1317660,
},
["收集幽潮小型附魔蜡烛"] = {
1317668,
},
["收集幽潮夜窗"] = {
1318784,
},
["收集幽潮昼窗"] = {
1318786,
},
["Collect Full_Layout_Rugged_Prn room"] = {
1294676,
},
["Collect Full_Layout_Prefab_S room"] = {
1294710,
},
["收集风之井"] = {
1282233,
},
["收集塑风者风铃"] = {
1282234,
},
["收集申多雷徽旗"] = {
1282235,
},
["收集泽风帷幔"] = {
1282236,
},
["收集手工申多雷靠垫"] = {
1283496,
},
["霜壳行者·碧蓝林海的巨壳伙伴"] = {
1293028,
},
["潮誓强化符文"] = {
1295329,
},
["制造潮誓强化符文"] = {
1295330,
},
["[DND] Conjure Tidesworn Augment Rune"] = {
1295341,
},
["伯爵的猩红行驾"] = {
1266982,
},
["套装：资深冒险者的户外装束"] = {
1306128,
},
["冰洞"] = {
1294420,
1294446,
},
["冰洞钓鱼"] = {
1294463,
},
["[DNT] Ice Fishing Ride Vehicle"] = {
1294465,
},
["海象人冰钓帐"] = {
1295126,
},
["夭夭"] = {
1297823,
},
["绯红女爵"] = {
1267077,
},
["窥视魔"] = {
1315275,
},
["鱼篓河狸丫丫"] = {
1295658,
},
["极昼"] = {
1299156,
},
["套装：申多雷魔导师的服饰"] = {
1289402,
},
["套装：申多雷维和者的服饰"] = {
1289407,
},
["套装：申多雷观天者的服饰"] = {
1289417,
},
["套装：阿拉凯斯狂热者的服饰"] = {
1289419,
},
["资深冒险者的忠诚伙伴"] = {
1309376,
},
["黑暗怨念"] = {
1311627,
},
["申多雷风之井"] = {
1309196,
},
["[DNT] Shen'dorei Windwell"] = {
1313400,
},
["收集伊斯卡拉围炉"] = {
1309118,
},
["收集伊斯卡拉鲸骨吊架"] = {
1309123,
},
["收集伊斯卡拉渔具架"] = {
1309127,
},
["天蓝傲爪"] = {
1309109,
},
["[PH] Purple Cat Mount"] = {
1309110,
},
["[PH] Brown Cat Mount"] = {
1309112,
},
["[PH] White Blue Cat Mount"] = {
1309114,
},
["[DNT] Golly Chest Ride Vehicle"] = {
1315365,
},
["血污覆身"] = {
1315935,
},
["Collect Coffer Chomper [DEPRECATED]"] = {
1315800,
},
["收集诡诈宝箱"] = {
1317813,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
database:RegisterSpellData(database.spellDataParts)
database.spellDataParts = nil
