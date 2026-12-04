local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["剝取的靈魂"] = {
1265929,
},
["掌中子彈"] = {
1265931,
},
["致命怒擊"] = {
1265932,
},
["[DNT] Combine"] = {
1265934,
},
["[dnt] Shadow Stuns Nearby Trolls"] = {
1265937,
},
["繁茂步伐"] = {
1265942,
1265943,
},
["Telogrus Rift - Wrap Up [DNT]"] = {
1265944,
},
["恐懼宰制"] = {
1265949,
},
["知識旌旗"] = {
1265951,
},
["強力火藥"] = {
1265952,
},
["狂怒的靈魂"] = {
1265962,
1266022,
1266023,
},
["同生共死！"] = {
1265959,
},
["振作起來！"] = {
1265965,
},
["喚醒知識古樹"] = {
1265966,
},
["穢邪武裝"] = {
1265971,
},
["納羅拉克潰擊"] = {
1265974,
1266053,
1266054,
},
["附魔反擊"] = {
1265976,
},
["[DNT] Remove Need after 5 sec- Setup Shop"] = {
1265986,
},
["[DNT] Remove Need- Setup Shop"] = {
1265987,
},
["開啟路拉大門對話V2"] = {
1265988,
},
["龍能之井"] = {
1265993,
},
["[DNT]L'ura's Shield"] = {
1265995,
},
["[DNT]Alleria Jump Charge"] = {
1265998,
},
["永夜交響樂"] = {
1266004,
1266005,
1266006,
},
["[DNT] Altars Empowered"] = {
1266010,
},
["荊棘纏繞"] = {
1266013,
},
["[DNT] Baby Grovecrawler Interact"] = {
1266018,
},
["艾恩蛾群"] = {
1266020,
1266342,
},
["[dnt] Missiles to targets"] = {
1266039,
1266264,
},
["[DNT] Void Jelly Ping"] = {
1266041,
},
["注入惡魔魔法"] = {
1266043,
1266052,
},
["12.0 Devourer - LLS - Q04a/Q04b - Start Event Send [DNT]"] = {
1266051,
},
["[DNT] Radooni - Spears"] = {
1266055,
},
["潛獵打擊"] = {
1266069,
},
["摧毀戰爭之根"] = {
1266071,
},
["治療調整器"] = {
1266076,
},
["林地爬行者寶寶"] = {
1266080,
},
["生成戰爭之芽"] = {
1266087,
},
["[DNT] First Area Complete"] = {
1266093,
1284584,
},
["[DNT] Second Area Complete"] = {
1266095,
},
["[DNT] Trigger Convo for Unowned Plot"] = {
1266097,
},
["安撫…"] = {
1266098,
},
["拔起"] = {
1266106,
},
["位移傳送門"] = {
1266117,
},
["[dnt] On approach start convo"] = {
1266118,
},
["[DNT] Spectral Slash Immunity"] = {
1266120,
},
["[DNT] Phase Extension"] = {
1266136,
},
["復原速度"] = {
1266139,
},
["Cosmetic - Pandaren Drink PA Gourd - Sit Ground"] = {
1266140,
},
["無聲喝湯"] = {
1266144,
},
["必死詛咒"] = {
1266153,
1266154,
},
["[DNT] 20s to full Energy"] = {
1266157,
},
["喚醒戰爭古樹"] = {
1266161,
},
["臣服戰爭"] = {
1266172,
1275807,
1275808,
1277229,
},
["臣服烈焰"] = {
1266173,
1275820,
1275821,
1277224,
1284720,
},
["臣服勝利"] = {
1266174,
1275860,
1275861,
1277226,
},
["[DNT] Loa Barrier Impact"] = {
1266177,
},
["穿山甲"] = {
1266184,
},
["[DNT] Lorewalking Teleport to Base - Elves End"] = {
1266187,
},
["撕裂中"] = {
1266190,
},
["山貓"] = {
1266197,
},
["Cosmetic - Combat Attack 1H"] = {
1266199,
},
["戰鬥看管者"] = {
1266206,
1266215,
1266239,
},
["移位"] = {
1266207,
1266214,
},
["暮光之喚"] = {
1266213,
},
["強制進化"] = {
1266217,
1266218,
},
["[DNT] Teleport + Dissolve Cosmetic"] = {
1266225,
1272899,
},
["[DNT] HVT"] = {
1266228,
},
["光綻幼苗"] = {
1266230,
},
["[DNT] Flak Missile 01"] = {
1266233,
},
["[DNT] Flak Missile 02"] = {
1266236,
},
["貨物爆炸"] = {
1266250,
},
["[DNT] Flak Missile 03"] = {
1266242,
},
["錯置的日鯉"] = {
1266243,
},
["[DNT] Third Area Complete"] = {
1266244,
},
["重力弱化"] = {
1266252,
},
["[DNT] Phantom Despawn Ping"] = {
1266256,
},
["[DNT] Stormarion Supplies Cosmetic"] = {
1266258,
},
["[DNT] Bubbles Jr Jump"] = {
1266260,
},
["喚醒遠古保衛者"] = {
1266261,
},
["[DNT] Bubbles Trigger Stalker Aura"] = {
1266262,
},
["[DNT][No need sound]Shark edge glow"] = {
1266263,
},
["[DNT] Enemy Glow"] = {
1266265,
},
["[DNT] Summon Entity"] = {
1266266,
},
["[dnt] Shadow Channeling / Precast"] = {
1266269,
},
["Skybridge Air Defense (DNT)"] = {
1266279,
},
["[DNT] Summon Picker"] = {
1266278,
},
["[DNT] Entity"] = {
1266284,
},
["專注之怒"] = {
1266296,
},
["Rogue Power Bar (Cosmetic)"] = {
1266297,
},
["[DNT][have water visual]Water"] = {
1266298,
},
["狂熱鼓舞"] = {
1266299,
1266300,
},
["[dnt] Spell Barrier"] = {
1266310,
},
["[DNT] Bubbles Jr Teleport"] = {
1266311,
},
["[DNT][No visual] Inside land no Bite"] = {
1266312,
},
["[DNT]Alleria Blasts Door"] = {
1266317,
},
["驅離荊棘"] = {
1266320,
1266322,
},
["Rung [DNT]"] = {
1266323,
},
["虛無爆發反響"] = {
1266338,
},
["[DNT] Prop Hunt: Spellbreaker Outfit"] = {
1266335,
},
["撕踝"] = {
1266343,
},
["真菌之槌"] = {
1266347,
},
["奇異點線圈"] = {
1266351,
1266354,
1266355,
},
["[DNT] Prop Hunt: Remove  Outfit"] = {
1266356,
},
["[DNT] Prop Hunt: Spellbreaker Aura"] = {
1266360,
},
["The Cradle - Boundary Catcher - Caught 01 - Start of the Set [DNT]"] = {
1266361,
},
["The Cradle - Boundary Catcher - Caught 02 - Fade to White"] = {
1266362,
},
["The Cradle - Boundary Catcher - Caught 03 - Teleport [DNT]"] = {
1266363,
},
["[DNT] Prop Hunt: Mage-Hunter Aura"] = {
1266365,
},
["[DNT] Prop Hunt: Mage-Hunter Outfit"] = {
1266367,
},
["[DNT] Bubbles Splash"] = {
1266368,
},
["鷹"] = {
1266371,
},
["[DNT] Prop Hunt: Arcane Ranger Aura"] = {
1266376,
},
["[DNT] Prop Hunt: Arcane Ranger Outfit"] = {
1266377,
},
["羅亞之風"] = {
1266379,
},
["[DNT] Bubbles Jr RP Event"] = {
1266384,
},
["Increase Ingredient Count by 1 + Roll Another Task [DNT]"] = {
1266385,
},
["獵顱"] = {
1266390,
1266391,
1266396,
},
["AI Cast AoE 8 yd in front of caster"] = {
1266392,
},
["永久假死（不飽和、亡域消散）"] = {
1266393,
},
["安納斯提安的法典"] = {
1266400,
1266410,
},
["抓住了！"] = {
1266402,
1266409,
1266466,
1266506,
1266519,
1266525,
},
["消除誓約"] = {
1266405,
},
["時光飛逝"] = {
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
["[DNT]Cosmic LT Murloc powerful"] = {
1266408,
},
["[DNT] Conduit FX"] = {
1266418,
1266421,
1266432,
1266433,
},
["Reset Ingredient Count [DNT]"] = {
1266419,
},
["Complete Ingredients Task - Cast All [DNT]"] = {
1266420,
},
["查看安納斯提安的法典"] = {
1266423,
},
["Increase Blessing by 5 [DNT]"] = {
1266434,
},
["[DNT]Dissolve In"] = {
1266445,
},
["[DNT]Portal Visual"] = {
1266446,
},
["[DNT]Boss 2 Visual Channel"] = {
1266447,
1266448,
},
["[DNT]Void Hunter Death Missiles"] = {
1266452,
1266454,
1266455,
},
["[DNT] Ritual Circle Drawing - 02"] = {
1266458,
},
["[DNT] Ritual Circle Drawing - 03"] = {
1266460,
},
["[DNT] Ritual Circle Drawing 02"] = {
1266461,
},
["[DNT] Ritual Circle Drawing 03"] = {
1266462,
},
["[DNT] Ritual Circle Complete Visual"] = {
1266465,
},
["[DNT] Void Bombardment"] = {
1266469,
},
["出示王冠"] = {
1266470,
},
["夾擊長矛"] = {
1266480,
1266485,
1267183,
1267186,
1267200,
},
["[DNT] Cosmetic Summoning"] = {
1266482,
},
["Summoning Complete [DNT]"] = {
1266487,
},
["風力陷阱"] = {
1266491,
},
["先進後出"] = {
1266497,
1266619,
},
["Blessing Increase to Taplist [DNT]"] = {
1266504,
},
["蛋"] = {
1266507,
1290738,
},
["[dnt] Idago dressing"] = {
1266518,
},
["[DNT] Flag Decor Tracking"] = {
1266522,
},
["羅亞灼燒"] = {
1266523,
},
["捕獵者之速"] = {
1266524,
},
["[DNT] Sniper Scope Visual"] = {
1266539,
1266540,
},
["卡罕提捕獵者物品"] = {
1266541,
},
["12.0.5 Prop Hunt - Silvermoon SW - LFG NPC - Battlefield - (Group Finder LFG)"] = {
1266547,
},
["為安妮歡呼…再一次！"] = {
1266551,
},
["飛龍烤肉拼盤"] = {
1266555,
},
["Cheer Ani On - O2 - EAB - [DNT]"] = {
1266556,
},
["PH: Prop Hunt - ANY players"] = {
1266557,
},
["牡山餃子堆"] = {
1266563,
},
["[DNT] Summon Sparring Partner"] = {
1266564,
},
["動畫置換 - 強制行走變數1"] = {
1266577,
},
["[DNT] Cancel Sparring Partner Aura"] = {
1266589,
},
["Prop Hunt - Tutorial - Become a Chair 00"] = {
1266594,
},
["世界之魂消逝"] = {
1266596,
},
["[DNT] Zul'jan Speaks"] = {
1266601,
},
["賈納雷灼燒"] = {
1266602,
},
["黎明殺戮者之舞"] = {
1266603,
1266607,
1266609,
},
["Housing - Camera (DNT)"] = {
1266605,
1266606,
},
["風蛇"] = {
1266610,
},
["加入碎片"] = {
1266611,
},
["未受祝福"] = {
1266612,
},
["擁有匕首"] = {
1266630,
1266635,
},
["[DNT] Zul'jan Clue"] = {
1266631,
},
["[DNT] Egg Clue"] = {
1266632,
},
["[DNT] Village Clue"] = {
1266633,
},
["[DNT] Create Dagger"] = {
1266634,
},
["[DNT] Push Loot and Raise Dagger"] = {
1266637,
},
["粉碎射擊"] = {
1266643,
1266649,
},
["[DNT] Brain Channel - Standing, Inspecting, Thinking"] = {
1266645,
},
["[DNT] Brain Channel - Standing, Inspecting, Thinking (Short)"] = {
1266646,
},
["梅拉的風瑪利昂核心"] = {
1266654,
},
["[DNT] Create Cores"] = {
1266655,
},
["[DNT] Void Mortar"] = {
1266657,
1266658,
1278083,
1278084,
},
["拿取靈魂"] = {
1266673,
},
["燃料儀式"] = {
1266674,
},
["被遺忘的鬼魂"] = {
1266679,
1266688,
},
["Prop Hunt - Quest Choice - Spellbreaker"] = {
1266689,
},
["太陽之井蛋"] = {
1266695,
1266798,
1266807,
},
["[DNT] 11.2.7 Housing - Sound Squisher - Game Object - RTPC Aura"] = {
1266699,
1277476,
1282270,
},
["艾恩蔑視化身"] = {
1266701,
},
["12.0 Delves - TwilightsBlade02 - V02 - Lever: Despawn Invis Wall (Hufton)"] = {
1266705,
},
["找到附魔教學誘餌"] = {
1266707,
},
["附魔教學誘餌"] = {
1266708,
},
["恐懼的儀式面具"] = {
1266710,
},
["鏡像撕裂"] = {
1266713,
1271955,
1282791,
},
["靜默聖地"] = {
1266719,
1266720,
},
["晴空"] = {
1266721,
},
["立定纏繞"] = {
1266733,
},
["回到等待室（定身）"] = {
1266737,
},
["活力明晰"] = {
1266748,
},
["[DNT] Carry Box"] = {
1266750,
},
["掌聲"] = {
1266754,
},
["恭喜"] = {
1266755,
},
["舞蹈"] = {
1266758,
},
["歌曲"] = {
1266760,
},
["憂鬱"] = {
1266761,
},
["精神匱乏"] = {
1266775,
},
["虛無意象"] = {
1266776,
},
["Equip Glaive - Leona as Trainer [DNT]"] = {
1266788,
},
["穿越魔藤"] = {
1266799,
},
["奧茲恩之罪"] = {
1266803,
},
["惡魔果實"] = {
1266805,
},
["霧喚者"] = {
1266811,
},
["RP Chat Bubble on Liadrin [DNT]"] = {
1266813,
},
["死亡反抗"] = {
1266818,
},
["死亡筆記"] = {
1266819,
},
["集結聖光"] = {
1266820,
1296952,
},
["泡捲野豬"] = {
1266826,
},
["Chisel Work [DNT]"] = {
1266829,
},
["虛光灌注"] = {
1266839,
},
["災厄加快"] = {
1266843,
1266844,
},
["Decrease Blessing by 5 [DNT]"] = {
1266863,
},
["不安地開啟…"] = {
1266864,
1266867,
},
["威壓暗影"] = {
1266883,
},
["拿走寶藏"] = {
1266895,
},
["[DNT] Harmony"] = {
1266949,
},
["[DNT] Discord"] = {
1266950,
},
["[DNT] Cheat"] = {
1266951,
},
["[DNT] Begin"] = {
1266952,
},
["[DNT] Next"] = {
1266953,
1266954,
},
["致命恩澤"] = {
1266965,
},
["加速恩澤"] = {
1266966,
},
["精通恩澤"] = {
1266967,
},
["[DNT] Secret"] = {
1266968,
},
["應變恩澤"] = {
1266969,
},
["力量恩澤"] = {
1279753,
},
["秘法發射"] = {
1266981,
},
["鬼魅尖嘯"] = {
1266989,
},
["回收齊射"] = {
1266994,
1266996,
1266999,
},
["[DNT] Razorgrin Hop"] = {
1267006,
},
["Potion Tray [DNT]"] = {
1267015,
},
["暴風之流圖騰"] = {
1267016,
1267089,
1267093,
1267120,
},
["戴西蒙斯的祝福"] = {
1267017,
},
["[DNT] Bonus Larg Material"] = {
1267022,
},
["[DNT] Necro Buff Visible"] = {
1267023,
},
["[DNT] Abandon Vehicle - Self"] = {
1267025,
},
["呼喚林地"] = {
1267029,
},
["活力恩澤"] = {
1279750,
},
["[DNT] Large traveler trigger controller"] = {
1267037,
},
["堅韌恩澤"] = {
1279751,
},
["赤紅祝福"] = {
1267041,
},
["Conditional Emote - Wind Channel [DNT]"] = {
1267054,
},
["哨兵的祝福"] = {
1267055,
1267063,
1268669,
},
["[DNT] Health Bar Aura A"] = {
1267083,
},
["[DNT] Health Bar Aura A, Stack Decrease"] = {
1267092,
},
["發光火炬"] = {
1267094,
1267095,
},
["[DNT] Health Bar Aura B"] = {
1267101,
},
["[DNT] Health Bar Aura B, Stack Decrease"] = {
1267102,
},
["棕色染料"] = {
1267108,
},
["Conditional Emote - Loot [DNT]"] = {
1267116,
},
["賈納雷之息"] = {
1267123,
1273040,
1275804,
1288314,
},
["異常巨大的寄生蟲"] = {
1267125,
},
["Uplift Spirit - Ping Whirlwind [DNT]"] = {
1267128,
},
["Suppression [DNT]"] = {
1267132,
},
["末日猛擊"] = {
1267136,
1267137,
1267138,
},
["Uplifted Spirit Name Override [DNT]"] = {
1267144,
},
["Uplifting Spirit Jump to Dest [DNT]"] = {
1267147,
},
["[DNT] Teleporting"] = {
1267148,
1267153,
},
["已停放"] = {
1267149,
},
["[DNT] Summon Bunny"] = {
1267150,
},
["PLACEHOLDER"] = {
1267157,
},
["孢子花"] = {
1267162,
1267173,
1267185,
1267188,
1267197,
1267223,
1269271,
1270086,
1270089,
1277383,
1286094,
1286097,
1286318,
1286320,
},
["[DNT] Dissolve In/Out"] = {
1267175,
1285199,
},
["Event Push + Visual [DNT]"] = {
1267177,
},
["[dnt] A Voice Inside: Voidcaster Ping Cosmo Corpses"] = {
1267179,
},
["劇毒窄匕"] = {
1267182,
},
["[DNT] Randomizer: Set 3 DataElements"] = {
1267187,
},
["[DNT]Shock cosmic Anim"] = {
1267190,
},
["暴怒虛無之爪"] = {
1267191,
1267196,
},
["先鋒的榮耀"] = {
1267203,
1267211,
1267215,
1307639,
},
["天降奇兵"] = {
1267206,
},
["眼明手快"] = {
1267210,
},
["Uplifted Spirit Apply Area Trigger [DNT]"] = {
1267214,
},
["[DNT]Shark eat the murloc"] = {
1267310,
},
["鏡像打擊"] = {
1267744,
},
["加深誘惑"] = {
1268058,
},
["Clear all Tasks [DNT]"] = {
1268366,
},
["Increase Blessing by 10 [DNT]"] = {
1268404,
},
["狂怒再生"] = {
1268663,
},
["顏料投射器"] = {
1268664,
1268675,
1268683,
},
["[DNT] Locked"] = {
1268665,
},
["拿著"] = {
1268667,
},
["顏料疾滑"] = {
1268668,
},
["哨兵輝環"] = {
1268672,
},
["[DNT] Collision Sphere"] = {
1268676,
},
["朦朧祝福"] = {
1268677,
1268680,
1268681,
1268682,
},
["[DNT] Wagon Seats"] = {
1268685,
},
["[DNT] Decay Ent Cosmetic Belch"] = {
1268692,
1268694,
},
["[DNT] Double Charge Template"] = {
1268697,
1268714,
1268744,
1269080,
},
["艾恩蛾風暴"] = {
1268699,
1268898,
1268933,
1268986,
1269338,
1279971,
1279972,
1283713,
1283717,
1283993,
},
["祖爾賈拉的援助"] = {
1268700,
},
["[DNT][No Visual]Check all adds die or not"] = {
1268701,
},
["精湛之喚"] = {
1268705,
},
["[DNT] Enter Public Transit vehicle"] = {
1268706,
},
["致死眼神"] = {
1268713,
},
["[DNT] Cosmetic Rutaani BREATH Beam Channel"] = {
1268727,
},
["Task Complete - TT01 [DNT]"] = {
1268747,
},
["不安全"] = {
1268749,
},
["Soul Power Begins to Accumulate [DNT]"] = {
1268752,
},
["Spirit Explosion and Projectile Send [DNT]"] = {
1268760,
},
["白色染料"] = {
1268770,
},
["[DNT] The Pale Eye VFX"] = {
1268771,
},
["暗影之縛"] = {
1268772,
},
["彈力蘑菇"] = {
1303546,
},
["袖珍蘑菇跳躍平台"] = {
1268782,
},
["[DNT] Void Supplies Cosmetic"] = {
1268783,
},
["帝王藥劑"] = {
1268807,
},
["[DNT] Prop Hunt - Barker Transform - Chair"] = {
1268811,
},
["[dnt] Void Precast and Missiles"] = {
1268814,
},
["迷霧聚合"] = {
1268817,
},
["[dnt] 12.0 Z4 - Local 07 - Q03 - Periodic Missiles"] = {
1268820,
},
["(DNT) World Quests and Capstones"] = {
1268823,
},
["Skywall [DNT]"] = {
1268824,
},
["埃雷達爾自訂外觀"] = {
1268825,
},
["同盟種族"] = {
1268829,
},
["(DNT) Arcantina"] = {
1268830,
},
["Ballista Visual (DNT)"] = {
1268833,
},
["(DNT) Housing"] = {
1268834,
},
["[DNT] Destroy Weapon Cosmetic"] = {
1268836,
},
["收集爐光鍍金圓球"] = {
1268846,
},
["[DNT] Destroy PortalCosmetic"] = {
1268869,
},
["[DNT] Trigger Blocker"] = {
1268872,
},
["[DNT] Precast Initiated Post-Cast Idle"] = {
1268874,
},
["[DNT] Memory 01 Active"] = {
1268878,
},
["[DNT] Kill Credit - Recharging Totem"] = {
1268882,
},
["顯現貪婪"] = {
1268884,
},
["KCP: Collect Tools [DNT]"] = {
1268888,
},
["共享容器"] = {
1268889,
},
["虛無氣味"] = {
1268891,
},
["KCP: Collect Spare Wood [DNT]"] = {
1268893,
},
["拉動補給品"] = {
1268895,
1268923,
},
["[DNT] Kill Credit - Conversation"] = {
1268899,
},
["[DNT] Cosmetic Flamethrower Ready"] = {
1268910,
},
["[DNT] Memory 02 Active"] = {
1268912,
},
["[DNT] Memory 03 Active"] = {
1268914,
},
["[DNT] Memory 04 Active"] = {
1268915,
},
["虛無水晶塔"] = {
1268928,
},
["宇宙尖嘯"] = {
1270341,
},
["補給拉動完成"] = {
1268962,
},
["[DNT] Summon Dancer"] = {
1268966,
1268967,
},
["[DNT] Hide Helm"] = {
1268980,
1268981,
},
["藍色染料顏料"] = {
1268984,
1269226,
},
["綠色染料顏料"] = {
1268985,
1269230,
},
["黃色染料顏料"] = {
1268989,
1269234,
},
["橘色染料顏料"] = {
1268993,
1269233,
},
["紅色染料顏料"] = {
1268998,
1269229,
},
["青綠色染料顏料"] = {
1268999,
1269232,
},
["[DNT] Egg Aura"] = {
1269000,
},
["[DNT] Kill Credit to Pilot"] = {
1269004,
},
["騎乘前往尖牙之島"] = {
1269005,
1269051,
1269053,
1269065,
},
["[DNT] Put up the tent"] = {
1269006,
},
["進入烈焰"] = {
1269007,
},
["反芻幼體"] = {
1269038,
1269040,
},
["澎湃邪枝燉肉"] = {
1269056,
1269118,
},
["紫色染料顏料"] = {
1269057,
1269231,
},
["[DNT] Glow FX"] = {
1269068,
},
["第二次機會祝福"] = {
1269069,
1269073,
1269074,
1269291,
},
["[DNT] Village Aura"] = {
1269070,
},
["Decrease Blessing by 10 [DNT]"] = {
1269077,
},
["[DNT] Bombing Jelly Ping"] = {
1269082,
},
["[DNT] Bombing Jellyfish Death"] = {
1269084,
},
["[DNT] Double Charge Generic"] = {
1269113,
},
["[DNT] Notes Aura"] = {
1269116,
},
["[dnt] Boss holds elves in stun during combat"] = {
1269122,
},
["[DNT] Metal Orbit"] = {
1269130,
},
["[DNT] Teleport to Fall-Return"] = {
1269134,
},
["[DNT] Highlight Aura | Quest 93668 - Obj 467126"] = {
1269153,
},
["[dnt] Void Strangles Boss Elves"] = {
1269154,
},
["[dnt] Missiles from targets"] = {
1269156,
},
["[dnt] Elves self-cast combat stun"] = {
1269165,
},
["[DNT] Prop Hunt - Barker Transform - Chest"] = {
1269176,
},
["[DNT] Prop Hunt - Barker Transform - Brazier"] = {
1269180,
},
["[DNT] Prop Hunt - Barker Transform - Easel"] = {
1269182,
},
["[DNT] Prop Hunt - Barker Transform - Harp"] = {
1269184,
},
["未變身"] = {
1269186,
},
["[DNT] Prop Hunt - Barker Transform - Stool"] = {
1269189,
},
["[DNT] Loa Blessing - Player Choice - ALPHA"] = {
1269191,
},
["[DNT] Prop Hunt - Barker Transform - Planter [Floating Green]"] = {
1269194,
},
["[DNT] Cancel Egg Aura"] = {
1269195,
},
["Necro Burst [DNT]"] = {
1269197,
},
["[DNT] Prop Hunt - Barker Transform - Bench"] = {
1269198,
},
["[DNT] Shadow Portal"] = {
1269206,
},
["任務劇情戰役回報碰撞"] = {
1269208,
},
["[DNT] Shadow Portal - State"] = {
1269213,
},
["樹根藥膏"] = {
1269219,
},
["白色染料顏料"] = {
1269227,
},
["黑色染料顏料"] = {
1269228,
},
["棕色染料顏料"] = {
1269235,
},
["AI Brain - Twilights Blade - Spell Visual: ChannelCastDirected [both hands] (Hufton)"] = {
1269269,
},
["魔化步伐"] = {
1269276,
},
["啃食虛無奇珍"] = {
1269281,
1269994,
},
["[DNT] In Proximity Trigger"] = {
1269288,
},
["PH: Prop Hunt - Battlefield - 2 players (1v1)"] = {
1269292,
},
["[DNT] Light Orb"] = {
1269303,
},
["戰爭大師"] = {
1269306,
1269307,
1269314,
1269391,
1269394,
},
["狂暴狂戰士"] = {
1269308,
1269309,
1269310,
},
["活化受害者"] = {
1269317,
1269318,
1269319,
},
["[DNT] Glow"] = {
1269329,
},
["Anim Replacement - New Drunk (No Run)"] = {
1269348,
},
["昏睡曼陀羅草"] = {
1300722,
},
["祖爾詹之護"] = {
1269357,
},
["[DNT] Cancel Flamethrower Aura"] = {
1269363,
},
["Archmage Lan'dalock Random Emote - Laugh [DNT]"] = {
1269370,
},
["Archmage Lan'dalock Random Emote - No [DNT]"] = {
1269371,
},
["Archmage Lan'dalock Random Emote - Point [DNT]"] = {
1269372,
},
["Archmage Lan'dalock Random Emote - Question [DNT]"] = {
1269373,
},
["Archmage Lan'dalock Random Emote - Talk [DNT]"] = {
1269374,
},
["Archmage Lan'dalock Random Emote - Yes [DNT]"] = {
1269375,
},
["神殿結束"] = {
1269390,
},
["[DNT] Tutorial Seeker Statue with Quest Highlight"] = {
1269392,
},
["[DNT]Blood Pool Visual Aura"] = {
1269393,
},
["Set Flag [DNT]"] = {
1269400,
1327854,
},
["[DNT] Zul'jan at Temple"] = {
1269402,
},
["Unset Flag [DNT]"] = {
1269403,
1285758,
},
["死靈審問"] = {
1279241,
1300856,
},
["蘇卡的堅毅"] = {
1269409,
},
["太陽之井進攻之力"] = {
1269410,
},
["沐聖旌旗"] = {
1269411,
1269412,
1269416,
},
["[DNT] Paladin healing effort"] = {
1269414,
},
["召喚虛無精英"] = {
1269415,
},
["[DNT]Boss 3 Caster LT RP Spell"] = {
1269418,
},
["[DNT] Passenger Count"] = {
1269421,
},
["[DNT] Lower Passenger Count"] = {
1269422,
},
["[DNT] Accepting Passengers at Stop"] = {
1269423,
},
["[DNT] Head Empty"] = {
1269424,
1319195,
},
["[DNT] Reached Stop Ping"] = {
1269425,
},
["尖牙突刺"] = {
1269430,
1279582,
1279799,
1280045,
1287459,
1287637,
},
["[DNT] I'm Busy (Manual Cancel)"] = {
1269431,
},
["[DNT] Liadrin Departs"] = {
1269432,
},
["最近的死靈法術"] = {
1269435,
},
["[DNT] Recently Traveled"] = {
1269437,
},
["Ping Dead Hexxer [DNT]"] = {
1269438,
},
["Interrogate Hexxer A [DNT]"] = {
1269439,
},
["[DNT] Akil'zon complete"] = {
1269440,
},
["KC: Hexxer Interrogated [DNT]"] = {
1269441,
},
["臨陣倒戈"] = {
1269442,
},
["Interrogate Hexxer B [DNT]"] = {
1269444,
},
["Interrogate Hexxer C [DNT]"] = {
1269445,
},
["[DNT] Jan'alai complete"] = {
1269446,
},
["[DNT] Tent is Up"] = {
1269448,
},
["[DNT] Take down the tent"] = {
1269449,
},
["[DNT] Stop It"] = {
1269461,
},
["[DNT] Cancel Tokka  Aura"] = {
1269463,
},
["至暗之夜釣手偉大釣線"] = {
1269475,
},
["[DNT] Wagon Bot Aura (Razorwind Shores)"] = {
1269481,
},
["引導：死靈光束至目標"] = {
1269482,
},
["Cleanup After Cutscene EKK ZAK [DNT]"] = {
1269483,
},
["Play Scene EKK ZAK [DNT]"] = {
1269484,
},
["被痛打"] = {
1269486,
},
["藍海藍天"] = {
1275730,
},
["Post Teleport Actions [DNT]"] = {
1269490,
},
["KCP: Rootway Taken [DNT]"] = {
1269493,
1284457,
},
["雷霆崖圖騰"] = {
1269495,
},
["德萊尼水晶吊燈"] = {
1269496,
},
["落雪部族驚擾圖騰"] = {
1269499,
},
["琪瑞安漂浮油燈"] = {
1269502,
},
["瑪卓薩斯符文板"] = {
1269504,
},
["吉爾尼斯綠色藥水"] = {
1269506,
},
["[DNT] Malignant Portal"] = {
1269511,
1269513,
1269514,
1269515,
},
["失落靈魂的呼喚"] = {
1269512,
},
["巨型冰凍陷阱"] = {
1269520,
},
["吉爾尼斯地圖"] = {
1269534,
},
["吉爾尼斯郵箱"] = {
1269540,
},
["艾修里圖斯"] = {
1269547,
},
["綴鱗的暮光馬賽克工藝"] = {
1269550,
},
["至暗之夜研磨"] = {
1269575,
},
["爆燃痰液"] = {
1269775,
},
["Dragonflight Timewalking Marker"] = {
1269594,
},
["Portal to Nagrand [DNT]"] = {
1269601,
},
["[DNT] Return Fixup"] = {
1269606,
},
["Send Q03 RP Event (DNT)"] = {
1269610,
},
["狂野守護者"] = {
1269614,
1269616,
1269617,
1269619,
1269658,
1270277,
},
["[DNT] Talking Head: ZA Scenario C2 S4"] = {
1269626,
},
["[DNT] 12FX Void Beam, Cosmic -> STATE_OMNI - Beam (MDE)"] = {
1269635,
1284416,
},
["Push Event [DNT]"] = {
1269644,
1269665,
1269666,
1269667,
},
["儀式藥水"] = {
1269646,
},
["Ping Boars [DNT]"] = {
1269672,
},
["Personal Phase - Cleanup [DNT]"] = {
1269688,
},
["[DNT] Charter Signature Credit"] = {
1269717,
},
["地脈來源"] = {
1269766,
},
["旋轉互連"] = {
1269769,
},
["AI Brain - Time To Go Home (DNT)"] = {
1269771,
1297428,
},
["Apply Key Trigger [DNT]"] = {
1269822,
},
["猛襲之懼"] = {
1269867,
1269870,
},
["[DNT] Material Creation - Health"] = {
1269880,
1269882,
1269883,
1269884,
1292124,
1292131,
},
["魔鬼凝視"] = {
1269885,
1269886,
1269892,
},
["[DNT] Z1 Quest Complete"] = {
1269887,
},
["[DNT] Z2 Quest Complete"] = {
1269888,
},
["[DNT] Z3 Quest Complete"] = {
1269890,
},
["[DNT] Z4 Quest Complete"] = {
1269891,
},
["[DNT] Push"] = {
1269893,
},
["[DNT] Abyss Angler - Quest Complete"] = {
1269894,
},
["[DNT] Experience"] = {
1269928,
1318067,
},
["異象印記"] = {
1269939,
},
["Wind Channel [DNT]"] = {
1269946,
},
["[DNT] Creature - Self Ping"] = {
1269950,
},
["泰德召喚法術"] = {
1269954,
},
["神話製造者的彩筆"] = {
1269961,
},
["阿奇爾森吹襲"] = {
1269969,
},
["[DNT] Dance Region 01"] = {
1269970,
},
["[DNT] Achievement: Blood Elf Transmog"] = {
1269971,
},
["骨橋"] = {
1269980,
1270093,
},
["[DNT] Dance Region 03"] = {
1270010,
},
["宇宙之握"] = {
1270013,
},
["Dispelled Anomaly [DNT]"] = {
1270043,
},
["屏障降下"] = {
1270063,
},
["退還寄件人"] = {
1270067,
1270068,
},
["12.0 Petalwing - Perch"] = {
1270074,
},
["現形衝擊波"] = {
1270088,
},
["奧姆里克緩落術"] = {
1270095,
},
["莉雅德倫的協助"] = {
1270096,
1270097,
},
["許願幣"] = {
1270101,
1270103,
},
["危險傳送門"] = {
1270126,
},
["不穩定的秘法火花"] = {
1270166,
1285713,
},
["華麗禮服"] = {
1270171,
},
["Clear and Finish Quest (DNT)"] = {
1270172,
},
["艾澤拉斯偏好"] = {
1270181,
},
["泰德與馬里斯完成"] = {
1270192,
},
["卡多雷保衛者飾物"] = {
1270193,
},
["殺戮者高地任務"] = {
1270194,
},
["收集中型方形房間"] = {
1270196,
},
["收集大型八角形房間"] = {
1270198,
},
["[DNT] Decorating - Disable All the Things - Fixture Editor"] = {
1270200,
},
["(DNT) Saltheril's Soiree"] = {
1270204,
},
["(DNT) Abundance"] = {
1270207,
},
["(DNT) Legends of the Haranir"] = {
1270208,
},
["(DNT) Stormarion Assault"] = {
1270209,
},
["AI Brain - Kobolds - NPCs Interact - Ad on Aura: Talk and Talk (Hufton)"] = {
1270234,
},
["[DNT] Charging Pylon"] = {
1270240,
},
["野蠻突刺"] = {
1270248,
},
["[DNT] Pylon Missle"] = {
1270256,
},
["AI Brain - Generic - NPCs Interact: Set Partner Variable + EmoteTalk (Hufton)"] = {
1270259,
},
["致殘麻痺"] = {
1270264,
},
["AI Brain - Generic - NPCs Interact: Initiator Behavior (Hufton)"] = {
1270266,
},
["Cosmetic - Haranir - WABarrelWalk Carry - 11WE_WILDELVES_STORAGE_SACK05 [DNT]"] = {
1270271,
},
["重現"] = {
1270273,
1286127,
1286323,
1287420,
1287471,
},
["眼睛斬擊"] = {
1270276,
},
["[DNT] Harandir Ghost Effect - Friendly"] = {
1270280,
},
["活化死者"] = {
1270281,
1270282,
1270283,
},
["Cosmic Void Shell [DNT]"] = {
1270288,
},
["Abundance test - aura"] = {
1270289,
},
["虛無分裂"] = {
1270290,
},
["回收裝置"] = {
1270298,
},
["Void Clone Despawn [DNT]"] = {
1270303,
},
["(DNT) Delves"] = {
1270307,
},
["(DNT) Prey"] = {
1270308,
},
["漂流島傳承護甲"] = {
1270310,
},
["自住家返回"] = {
1270311,
},
["次級硬幣魅力"] = {
1270333,
},
["黑暗遊俠自訂外觀"] = {
1270347,
},
["被遺忘者勇士套裝"] = {
1270348,
},
["直覺灌注"] = {
1270350,
},
["暗矛的傳承"] = {
1270355,
},
["封印寶珠"] = {
1270357,
1270391,
1270392,
1270393,
},
["[DNT] Send Event Hannan Flies"] = {
1270379,
},
["干擾臭氧"] = {
1270398,
},
["Summon Riverscale [DNT]"] = {
1270399,
1270402,
},
["[DNT] Summon Holy Creep Area Trigger"] = {
1270404,
},
["[DNT] Summon Holy Creep Area Triggers"] = {
1270405,
},
["無雙之刃"] = {
1270413,
1270414,
1270416,
},
["血腥爆炸"] = {
1270418,
},
["收集雷歐娜的虛無墨水收藏"] = {
1270423,
},
["虛無生命收集"] = {
1270424,
},
["12.0 Z3 - REUSE [DNT]"] = {
1270425,
},
["[DNT] Transition with Conv"] = {
1270437,
1270527,
1270558,
1271893,
},
["先祖效應"] = {
1270446,
},
["語風者"] = {
1270447,
},
["神秘知識"] = {
1270450,
1270453,
},
["[DNT]Ball Duration Visual Aura"] = {
1270458,
},
["黑暗之主的神秘火盆"] = {
1270459,
},
["AI Brain - Nerubians - Spell Visual: ChannelCastDirected (Hufton)"] = {
1270472,
},
["[DNT] Akil'zon Name Change - If Player Hasn't complete Quest"] = {
1270477,
},
["最猛的藥水"] = {
1270480,
},
["[DNT]Schedule Counter"] = {
1270485,
},
["Harvested Already! [DNT]"] = {
1270486,
},
["AI Brain - Nerubians - NPCs Interact - Ad on Aura: Talk and Talk (Hufton)"] = {
1270488,
},
["Cosmetic - Haranir - CrateHold Upper Body Carry - 11WE_WildElves_Cooking_Bucket01 [DNT]"] = {
1270489,
},
["[DNT] Ping Steward - Guardian Version"] = {
1270495,
},
["[DNT] Override Spell 1"] = {
1270499,
1270508,
},
["[DNT] Override Spell 2"] = {
1270500,
},
["[DNT] Override Spell 3"] = {
1270501,
},
["[DNT] Override Spell 4"] = {
1270502,
},
["[DNT] Override Spell 5"] = {
1270503,
},
["[DNT] Override Spell 6"] = {
1270504,
},
["鍊金反應"] = {
1270506,
},
["[DNT] Spell Override Test"] = {
1270507,
},
["懇求靈魂"] = {
1270510,
},
["排斥"] = {
1270528,
1270529,
},
["復仇的暗影"] = {
1270541,
1270542,
},
["放置貢品"] = {
1270545,
},
["Ping Cauldron Bunny [DNT]"] = {
1270549,
},
["燉肉爆發"] = {
1270555,
},
["找掩護！"] = {
1270561,
},
["復仇烙印"] = {
1270588,
},
["開啟薩法爾的靜止密室"] = {
1270569,
},
["[DNT] Prop Hunt - Match Quest - Warboard"] = {
1270570,
},
["Post Quest [DNT]"] = {
1270581,
},
["蔓生"] = {
1270586,
},
["Increase Blessing by 3 [DNT]"] = {
1270587,
},
["Conversation: Finished [DNT]"] = {
1270589,
},
["[DNT] Transition Conv Only"] = {
1270591,
},
["沉著管理者"] = {
1270592,
},
["KCtP: Tribute Placed [DNT]"] = {
1270594,
},
["[DNT] Give Quest"] = {
1270595,
1270597,
1270598,
1270661,
1270666,
1270667,
},
["Ping Cauldron Ghosts [DNT]"] = {
1270599,
},
["寧神茶"] = {
1270621,
},
["[DNT] House Denied Repeat Suppression"] = {
1270622,
},
["攜帶鏡子"] = {
1270637,
1270639,
1270640,
},
["惡魔違禁品"] = {
1270638,
},
["要求獻上魚"] = {
1270649,
},
["AI Brain - Nerubians - Spell Visual: ChannelCastDirected, Right Hand (Hufton)"] = {
1270654,
},
["獻上魚"] = {
1270655,
},
["12.0.5 Event - Prop Hunt - Tagged Hider - Prev"] = {
1270662,
},
["12.0.5 Event - Prop Hunt - Tagged Hider - Next"] = {
1270663,
},
["鏡子發光"] = {
1270665,
},
["牢籠抑制"] = {
1270668,
},
["[DNT] PvP Match Participation"] = {
1270679,
},
["12.0.5 Event - Prop Hunt - Tagged Hider - Exit"] = {
1270682,
},
["擊殺乘客1"] = {
1270687,
},
["GENERIC - Adding a Curio to your collection"] = {
1270688,
},
["Conversation: Riverscale [DNT]"] = {
1270694,
},
["[DNT] Talent Tree - Create Trait Config"] = {
1270696,
},
["畸形屏障"] = {
1270697,
},
["Curse Surge - Immunity Aura Cancelled [DNT]"] = {
1270700,
1270775,
},
["血魔貪婪"] = {
1270701,
},
["快刀斬麻"] = {
1270710,
1270843,
1270846,
},
["暴力極樂"] = {
1270717,
1270731,
},
["[DNT] Prop Hunt - Match Quest - Warboard 2"] = {
1270726,
},
["放下鏡子"] = {
1270732,
},
["星宙攫取"] = {
1270735,
1271457,
1271470,
1271471,
},
["遭竊的鑰匙"] = {
1270736,
},
["前進陣地"] = {
1270737,
},
["{DNT} cancel stolen key"] = {
1270738,
},
["防禦網路"] = {
1270741,
},
["毒液塑造"] = {
1270743,
1290345,
},
["狩獵：困難難度"] = {
1270744,
},
["狩獵：夢魘難度"] = {
1270745,
},
["昏迷嚎叫"] = {
1270764,
},
["阿斯塔樂的狡詐"] = {
1270768,
},
["號令之盾"] = {
1270776,
},
["[dnt] Void UseStanding"] = {
1270787,
},
["[DNT] Misplaced Unit Despawn Timer (1 min)"] = {
1270792,
},
["[DNT] In Turn-in Area"] = {
1270793,
},
["[DNT] Research Console Quest Currency"] = {
1270815,
1270816,
1283085,
},
["Void Ink Collection [DNT]"] = {
1270817,
1271062,
},
["[DNT] Cosmetic - Void Explosion Self"] = {
1270821,
},
["強化法術竊取"] = {
1270827,
},
["Intercession Player Check [DNT]"] = {
1270831,
},
["時程表關閉"] = {
1270833,
},
["光線絕佳的內陸飯店沙發"] = {
1270836,
},
["時程表階段01"] = {
1270837,
},
["[DNT] Incapacitate Jaz'di"] = {
1270838,
},
["收集日光圓形房間"] = {
1270839,
},
["[DNT] Magnetic Re-pull Cooldown"] = {
1270844,
},
["法力匯聚體"] = {
1270845,
},
["強化解除詛咒"] = {
1270847,
},
["氣氛"] = {
1270849,
},
["[DNT] Consecutive Bounce Count"] = {
1270864,
},
["捕獲思緒"] = {
1270872,
},
["白銀誓盟抵達銀月城"] = {
1270874,
1270880,
},
["抱怨的士兵"] = {
1270876,
},
["12.0.5 Event - Prop Hunt - Achievements - Tag as Class - Spellbreaker"] = {
1270877,
},
["至暗之夜：旅途之末（第1賽季）"] = {
1270883,
},
["釋放毒氣"] = {
1270885,
},
["崩解匯聚"] = {
1270908,
},
["嗜毒"] = {
1311121,
1311122,
},
["Relic 04 - The Echoless Flame located - Cave Entrance POI Marker Controller [DNT]"] = {
1270897,
},
["拔出確認"] = {
1270902,
},
["Decrease Blessing by 10 - Self-Resurrect [DNT]"] = {
1270909,
},
["白銀誓盟開場"] = {
1270911,
},
["達克佐的援助"] = {
1270917,
1270920,
},
["[DNT]Ignition"] = {
1270919,
},
["虛無之痕競技場傳送門"] = {
1270939,
},
["Boundary Exlcusion [DNT]"] = {
1270945,
},
["AI Brain - Generic - Spell Visual: Scavenge w/ EmoteWork (Hufton)"] = {
1270955,
},
["AI Brain - Generic - Spell Visual: Scavenge w/ Cannibalize (Hufton)"] = {
1270956,
},
["虛無哨所防禦"] = {
1270959,
},
["Relic 04 - Containment Ward Beam from Bunny [DNT]"] = {
1270960,
},
["遞送武裝"] = {
1270962,
1270963,
1270964,
1270965,
},
["[DNT] Dragon Pillar Spawn"] = {
1270972,
},
["Q04A Collect Complete - Q04B Not Complete"] = {
1270973,
},
["Teleport and Kill Credit [DNT]"] = {
1270974,
1270988,
},
["日炎之服"] = {
1270977,
},
["暮光分歧"] = {
1270980,
1270981,
1270982,
},
["日炎之莽"] = {
1270985,
1285051,
},
["針對Q04A行動選項標記自身"] = {
1270989,
},
["Q04A Collect Complete - Q04B Complete or Ready to Turn In"] = {
1270991,
},
["堅守陣線！"] = {
1270994,
},
["針對Q04B行動選項標記自身"] = {
1270996,
},
["Q04B Collect Complete - Q04A Complete or Ready to Turn In"] = {
1270997,
},
["Q04B Collect Complete - Q04A Not Complete"] = {
1270999,
},
["秘法信標"] = {
1271003,
},
["生成地脈聚焦器"] = {
1271005,
1271021,
},
["Relic 04 - Containment Ward Beam from Morta'ka Clone [DNT]"] = {
1271006,
},
["[DNT] Voidwalker Transform VFX"] = {
1271015,
},
["尋求救贖"] = {
1271016,
},
["[DNT] Player Immune"] = {
1271018,
},
["[DNT] Player Immune Ends"] = {
1271022,
},
["退出哈洛爾形態"] = {
1271027,
},
["開始哈卡延遲"] = {
1271056,
},
["開始哈卡"] = {
1271057,
1271058,
},
["AI Brain - Lightbloom - AIBehavior - Category: Rest (Hufton)"] = {
1271064,
},
["Netherstorm Endeavor [DNT]"] = {
1271068,
},
["Niffen Endeavor [DNT]"] = {
1271069,
},
["爆炸崩毀"] = {
1271083,
},
["虛無灌注1"] = {
1271082,
},
["虛無灌注2"] = {
1271085,
},
["被捕獲？"] = {
1271086,
},
["虛無灌注3"] = {
1271087,
},
["虛無灌注4"] = {
1271088,
},
["[DNT] Catchable Fish - Invis Aura"] = {
1271089,
},
["研磨利爪"] = {
1271099,
},
["衰弱怒吼"] = {
1271101,
},
["土靈協議"] = {
1271104,
},
["專注冥想"] = {
1271105,
},
["[DNT] Quest Boss Kill Credit to Taplist"] = {
1271109,
},
["傳說級讓我單挑他：努萊厄斯"] = {
1271114,
1284796,
},
["迷你怒吼"] = {
1271121,
},
["[DNT] Cancel Auras - Fish Caught"] = {
1271139,
},
["強化魔眼光束"] = {
1271144,
},
["樹根步伐"] = {
1321053,
},
["虛無昏迷"] = {
1271169,
},
["暗影浮現"] = {
1271172,
1271202,
1271208,
},
["虛無灌注狂怒者生成"] = {
1271184,
},
["虛無灌注狂怒者"] = {
1271189,
},
["[DNT] Chasing Kill Thief"] = {
1271203,
1271204,
},
["星辰連鎖"] = {
1271206,
},
["[DNT] Create Hawkstrider"] = {
1271212,
},
["故障的能量產生器"] = {
1271231,
},
["故障的護盾模組"] = {
1271237,
},
["故障的修復單位"] = {
1271240,
},
["開始成就"] = {
1271242,
},
["半影湧浪"] = {
1271261,
},
["[DNT] Teleport to Facing"] = {
1271263,
},
["模組大小+40%"] = {
1271264,
},
["快速變形術：綿羊"] = {
1271265,
},
["延遲問個問題"] = {
1271267,
},
["飢餓搜尋"] = {
1271283,
1291444,
1291458,
},
["牧師反應"] = {
1271284,
},
["Generic  Response"] = {
1271285,
},
["術士 + 惡魔獵人反應"] = {
1271287,
},
["[DNT] Unlearn"] = {
1271292,
},
["AI Brain - Generic - Spell Visual: Scavenge w/ EmoteEat (Hufton)"] = {
1271293,
},
["聖騎士反應"] = {
1271295,
},
["喚能師反應"] = {
1271296,
},
["儀式混合物"] = {
1271298,
},
["徵召"] = {
1271304,
},
["沐浴月光"] = {
1271305,
},
["往傳送門的光束2"] = {
1271310,
},
["Beam to Portal 3 [DNT]"] = {
1271311,
},
["Beam to Portal 4 [DNT]"] = {
1271313,
},
["伊特努斯的餽贈：保衛者"] = {
1271318,
},
["原始血浴"] = {
1271323,
1271326,
1271329,
1271331,
1271332,
1271340,
1271353,
1271359,
1271361,
1271362,
1271391,
1271397,
},
["伊特努斯的餽贈：殺戮者"] = {
1271324,
},
["伊特努斯的餽贈：拯救者"] = {
1271325,
},
["[Do Not Translate ] Play Scene"] = {
1271333,
},
["Force Hover and Loc Facing [DNT]"] = {
1271369,
},
["可使用代禱"] = {
1271374,
},
["精工：壁壘"] = {
1271383,
},
["戰鬥復活焦點"] = {
1271390,
1271398,
1271400,
},
["[DNT] Dissolve Out Slow"] = {
1271392,
},
["[DNT] Channel: Arcane Beam to Target"] = {
1271401,
1286900,
},
["[DNT] Arcantina Key"] = {
1271405,
},
["開始阿拉特的旅程"] = {
1271406,
},
["虛無之錘"] = {
1271409,
},
["[DNT] Tutorial Quest Complete"] = {
1271415,
},
["增幅急衝"] = {
1271431,
},
["Unlock Normal [DNT]"] = {
1271434,
},
["精工：武器"] = {
1271436,
},
["[DNT] Kneel"] = {
1271437,
},
["Unlock Hard [DNT]"] = {
1271440,
},
["Unlock Nightmare [DNT]"] = {
1271442,
},
["Tutorial Personal Phase [DNT]"] = {
1271444,
},
["條件式戰鬥視覺效果"] = {
1271448,
1271452,
1271462,
},
["窒息守衛"] = {
1271449,
1303809,
},
["Unlock [DNT]"] = {
1271453,
},
["12.0.5 Event - Prop Hunt - Achievements - Tag as Class - Nullifier"] = {
1271455,
},
["12.0.5 Event - Prop Hunt - Achievements - Tag as Class - Arcane Ranger"] = {
1271456,
},
["12.0.5 Event - Prop Hunt - Achievements - Seeker - Team Gets All Hiders < 2min"] = {
1271459,
},
["[DNT] Alpha Only - Skip Abundance Tutorial"] = {
1271460,
},
["Hunt Table Controller [DNT]"] = {
1271464,
},
["光輝反射"] = {
1271466,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Unfound - 1.5 min"] = {
1271467,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Untagged - Last Hider [AWARD]"] = {
1271472,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Drop Found Without Tagged"] = {
1271473,
},
["[DNT] 12.0.5 Event - Prop Hunt - Achievements - Hider - One 1 minute without being tagged [AWARD]"] = {
1271475,
},
["12.0.5 Event - Prop Hunt - Achievements - Vendor - Buy Everything"] = {
1271476,
},
["Void Fog [DNT]"] = {
1271480,
},
["薩拉塔斯之詐"] = {
1271525,
},
["TEST - Underwater Walking"] = {
1271536,
},
["AI Brain - TwilightsBlade - Spell Visual: ChannelCastOmniUp (Hufton)"] = {
1271539,
},
["大卸八塊"] = {
1271540,
},
["呼吸量表 - 5%"] = {
1271541,
1271542,
1271544,
},
["結界薰香"] = {
1271545,
},
["[DNT] 12.0 Dungeon - Voidscar Arena - Sound Squisher"] = {
1271546,
},
["20 Energy on Melee Hit [DNT]"] = {
1271550,
1271551,
},
["響亮打擊"] = {
1271553,
},
["任務推進"] = {
1271557,
1271597,
1271708,
},
["[DNT]Void Armor"] = {
1271568,
},
["[DNT] Vendors Visited - 04a"] = {
1271570,
},
["[DNT] Vendors Visited - 04b"] = {
1271571,
},
["[DNT] Vendors Visited - 04c"] = {
1271576,
},
["[DNT] Vendors Visited - Cover"] = {
1271578,
},
["虛無扭曲屍體"] = {
1271583,
},
["[DNT] Ancient Tablet"] = {
1271584,
},
["[DNT] Vendor - Horde - Cover"] = {
1271588,
},
["[DNT] Vendor - Alliance - Cover"] = {
1271592,
},
["[DNT] Abandoned Telecope"] = {
1271596,
},
["[DNT]Just for Make Timeline good"] = {
1271598,
},
["[DNT] Ansurek Defeat Scene"] = {
1271599,
},
["[DNT]Void"] = {
1271616,
1271627,
1271628,
1271629,
1271630,
1271631,
1271634,
},
["AI Brain - Generic - NPCs Interact: Set Partner Variable (Hufton)"] = {
1271621,
},
["[DNT] Tainted Page"] = {
1271622,
},
["[DNT] Shadowgraft Harness"] = {
1271625,
},
["AI Brain - Generic - NPCs Interact: Sparring (Hufton)"] = {
1271626,
},
["相位迷失餐具櫃"] = {
1271633,
},
["[DNT] Ribbon, Medium"] = {
1271651,
},
["分離陷阱"] = {
1271661,
1271662,
1271671,
1271692,
},
["指示戰役戴西蒙斯"] = {
1271669,
1271752,
},
["戰爭模式已勾選"] = {
1271673,
1271675,
},
["狂菇紅帽"] = {
1287298,
},
["雪損"] = {
1271683,
},
["安撫陸行鷹"] = {
1271685,
},
["Cosmetic - Talk Set, Upper [DNT]"] = {
1271700,
1271701,
},
["12.0.5 Event - Prop Hunt - ADMIN"] = {
1271706,
},
["解讀符文"] = {
1271713,
1271714,
},
["定標符文"] = {
1271737,
},
["旋風順劈斬"] = {
1271744,
},
["吞噬痛苦"] = {
1271745,
1271746,
},
["混亂之雨"] = {
1271747,
1271751,
1281952,
},
["宇宙揮擊"] = {
1271769,
},
["diver test"] = {
1271772,
},
["攜帶蟹碗"] = {
1271776,
1271780,
},
["帕骷的天空"] = {
1271778,
},
["[DNT] Port to Dornogal"] = {
1271779,
},
["Play RTC: CH 5 Q04 Zul'jarra Is Healed (LQM)"] = {
1271801,
},
["虛狂爬行蟹"] = {
1271804,
},
["[DNT] Break Stun"] = {
1271805,
},
["[DNT] Phase-Lost Furniture Pickup Ping"] = {
1271811,
},
["[DNT] Housing - Tutorial - 05 - Accept"] = {
1271812,
},
["[DNT] Housing - Tutorial - 05 - Complete"] = {
1271813,
},
["AI Brain - Generic - NPCs Interact: Sparring TEST (Hufton)"] = {
1271815,
},
["殺戮者高地"] = {
1271821,
1271822,
},
["Set Partner Var TEST (Hufton)"] = {
1271837,
},
["加重傷勢"] = {
1271839,
},
["真菌法師的爐石"] = {
1286908,
1286909,
1286989,
1286990,
1286991,
1286993,
},
["AI Brain - Generic - NPCs Interact - Sparring: One-handed (Hufton)"] = {
1271869,
},
["[DNT] Generic Smoke Screen Aura"] = {
1271872,
},
["[DNT] Port to Silvermoon"] = {
1271884,
},
["Necromancy - Transform Invisible, Uninteractable on Periodic Trigger (JBO)"] = {
1271885,
1287867,
},
["[DNT] Skip Last Housing Tutorial"] = {
1271886,
1282156,
},
["[DNT] [UNUSED]"] = {
1271888,
},
["[DNT] Teleport to Sunken Temple"] = {
1271889,
},
["[DNT] Bench Delay 3 seconds"] = {
1271890,
},
["[DNT] Phase-Lost Furniture Drop-off Ping"] = {
1271899,
},
["[DNT] Wrong Object Warning"] = {
1271902,
},
["天怒焦點"] = {
1271904,
},
["[DNT] Housing - Tutorials - Push Back to Adventure"] = {
1271905,
},
["[DNT] Remove Object Aura"] = {
1271906,
},
["秘法智力焦點"] = {
1271907,
},
["戰鬥怒吼焦點"] = {
1271909,
},
["野性印記醒目標示"] = {
1271910,
},
["真言術：韌焦點"] = {
1271911,
},
["青銅龍的祝福醒目標示"] = {
1271912,
},
["Cleanup After Cutscene SFO [DNT]"] = {
1271916,
},
["[DNT] Turn-in Trigger: Cradenza"] = {
1271922,
},
["New Warrior Talent [NYI]"] = {
1271924,
},
["標槍兵"] = {
1271948,
1277104,
1277108,
},
["開始據點"] = {
1271965,
},
["壓倒性勝利"] = {
1271970,
},
["Dominating Victory [DNT]"] = {
1271971,
},
["[DNT] Visibility"] = {
1271977,
1271979,
},
["召喚探究商人"] = {
1271983,
1271984,
},
["勇士之躍"] = {
1271985,
},
["刃多雷投影"] = {
1271986,
},
["殺戮者高地退出 - 移除戰爭模式提示"] = {
1271989,
1278112,
},
["相位迷失枕頭"] = {
1271991,
},
["相位迷失乳酪拼盤"] = {
1271992,
},
["相位迷失庭院紅鶴"] = {
1271993,
},
["相位迷失手工椅"] = {
1271994,
},
["相位迷失烹調鍋"] = {
1271995,
},
["相位迷失大燭臺"] = {
1271996,
},
["相位迷失日誌"] = {
1271997,
},
["相位迷失丈夫"] = {
1271998,
},
["[DNT] Turn-in Trigger: Pillow"] = {
1271999,
},
["重新編織離繫物件"] = {
1272000,
},
["[DNT] Found Object Advert: Credenza"] = {
1272002,
},
["[DNT] Found Object Advert: Pillow"] = {
1272019,
},
["[DNT] Turn-in Trigger: Cheese Platter"] = {
1272022,
},
["[DNT] Turn-in Trigger: Lawn Flamingo"] = {
1272023,
},
["[DNT] Turn-in Trigger: Chair"] = {
1272024,
},
["[DNT] Turn-in Trigger: Cookpot"] = {
1272025,
},
["[DNT] Turn-in Trigger: Candelabra"] = {
1272026,
},
["[DNT] Turn-in Trigger: Books"] = {
1272027,
},
["[DNT] Turn-in Trigger: Husband"] = {
1272028,
},
["[DNT] Found Object Advert: Cheese Platter"] = {
1272029,
},
["[DNT] Found Object Advert: Lawn Flamingo"] = {
1272030,
},
["[DNT] Found Object Advert: Chair"] = {
1272031,
},
["[DNT] Found Object Advert: Cookpot"] = {
1272032,
},
["[DNT] Found Object Advert: Candelabra"] = {
1272033,
},
["[DNT] Found Object Advert: Books"] = {
1272034,
},
["[DNT] Found Object Advert: Husband"] = {
1272035,
},
["以太族管線"] = {
1272036,
},
["以太族技術"] = {
1272037,
},
["叛徒之刃"] = {
1272065,
1272080,
},
["12.0 Z3 - Legends - Relic 07 - Course Client Scene - Delayed Boss Whisper to Mount Up [DNT]"] = {
1272070,
},
["組成中"] = {
1272104,
},
["雷霆動能"] = {
1272101,
},
["[DNT] Twilight Cultist Garb"] = {
1272103,
},
["狡詐的偽裝"] = {
1272108,
},
["受騙"] = {
1272110,
},
["[DNT] Scale for Void Assaults"] = {
1272111,
},
["Curse Surge 05 - Scenario Aura"] = {
1272121,
},
["麻痺匕首"] = {
1272125,
},
["麻痺混合物"] = {
1272142,
1272146,
},
["Play RTC: CH 5 Q07 Epilogue (LQM)"] = {
1272134,
},
["快速裝填"] = {
1272136,
},
["[DNT] Remove Item - Complete"] = {
1272144,
},
["[DNT] Cancel Aura - Complete"] = {
1272145,
},
["12.0.5 Event - Prop Hunt - Label Bunny - CHEAT - Copy Prop"] = {
1272147,
},
["速度恩澤"] = {
1279752,
},
["刃藝"] = {
1272153,
},
["原始奔騰"] = {
1272154,
},
["熄滅蠟燭"] = {
1272157,
},
["世界能量"] = {
1272175,
},
["怪奇魔法脈衝 - 未購買"] = {
1272179,
},
["製造誘餌 - 未購買"] = {
1272180,
},
["附魔誘餌 - 未購買"] = {
1272181,
},
["部分暮光教徒裝束"] = {
1272225,
1272226,
},
["偽裝收尾中"] = {
1272227,
},
["拿取風帽"] = {
1272228,
},
["[DNT] Remove From Untethered Space (Targeted)"] = {
1272249,
},
["[DNT] Remove House Hunting Time Out Auras"] = {
1272251,
},
["[DNT] One Time Gift of Gold"] = {
1272256,
},
["[DNT] Clear Auras - Complete"] = {
1272264,
},
["割碎之爪"] = {
1272265,
},
["拿著斯庫茲"] = {
1272267,
},
["榨苦之憤"] = {
1272269,
1272272,
1272297,
},
["晦影披風"] = {
1272271,
1272582,
},
["PH: Prop Hunt - Battlefield - 20 players (4v4)"] = {
1272276,
},
["[DNT] Spawn Stolen Red Present - Tutorial Version"] = {
1272278,
},
["將斯庫茲交回"] = {
1272279,
},
["[DNT] Bonfire Used"] = {
1272281,
},
["[DNT] Present - Player Returning - Tutorial Interact"] = {
1272282,
},
["[DNT] Present - Present Stealer - Visual - Tutorial"] = {
1272286,
},
["[DNT] Present - Shader - Tutorial"] = {
1272288,
},
["被啃食"] = {
1272290,
},
["(DNT) Dungeons"] = {
1272292,
},
["(DNT) Raid"] = {
1272293,
},
["(DNT) World Boss"] = {
1272294,
},
["光祝之盾"] = {
1272298,
},
["潛能祝福"] = {
1272300,
},
["Har'kuai Flavor - Haranir Youngling Puddle Jump - 01 Jump Charge Dest Extended [DNT]"] = {
1272302,
},
["[DNT] Titanic Failsafe Scene"] = {
1272304,
},
["[DNT] Local Vehicle - Carrying on Back (Cradenza)"] = {
1272309,
},
["死靈盤旋"] = {
1272314,
},
["Har'kuai Flavor - Haranir Youngling Puddle Jump - 02 Splash Visual [DNT]"] = {
1272316,
},
["暮光死靈法術"] = {
1272319,
},
["AI Brain - Generic - Spell Visual: Sleep, 2 min"] = {
1272323,
},
["原初泡沫"] = {
1272325,
1272344,
},
["test (hufton)"] = {
1272330,
},
["12.0.5 Event - Prop Hunt - Achievements - Seeker - Team Gets All Hiders < 2min | Timer - 02:02"] = {
1272341,
},
["[DNT] Cancel Convo and SAW In Progress Aura"] = {
1272348,
1272360,
},
["狂熱祝福"] = {
1272388,
},
["歐里卡西的祝福"] = {
1272351,
},
["收集大型方形房間"] = {
1272357,
},
["[DNT] Run \"Time to Go Home\" after delay"] = {
1272361,
},
["[DNT] Time to Go Home"] = {
1272362,
},
["盲目集中"] = {
1272364,
},
["星穹之力"] = {
1272376,
},
["星能傳送"] = {
1272384,
1272458,
1279704,
1279705,
},
["Curse Surge 04 - Scenario Aura"] = {
1272385,
},
["電擊三叉戟"] = {
1280256,
},
["虛無侵蝕"] = {
1272410,
},
["[DNT] Local Vehicle - Carrying on Back (Husband)"] = {
1272414,
},
["日炎迴繞"] = {
1272415,
},
["懲戒化身"] = {
1272426,
},
["憤怒化身"] = {
1272427,
},
["防護化身"] = {
1272428,
},
["礦石塊"] = {
1272429,
1272433,
1275965,
1275967,
},
["準備鹽"] = {
1272438,
1273026,
},
["[DNT] Kill Credit: Helped Retrieve Objects"] = {
1272442,
},
["自我定身與隱形（永久）"] = {
1272445,
},
["真氣轉移"] = {
1272452,
1272454,
},
["爆裂本能"] = {
1272453,
1272462,
},
["治癒者之魂"] = {
1272471,
},
["神聖化身"] = {
1272478,
1272489,
},
["Spawn Orb [DNT]"] = {
1272537,
},
["沃卓肯壁架"] = {
1272572,
},
["[DNT] Destroy Summoning Pylon Cosmetic"] = {
1272573,
},
["[DNT] Ping Reinforcements"] = {
1272574,
},
["森林之心旌旗"] = {
1272575,
},
["候選者的鑲環旗幟"] = {
1272578,
},
["晦影面紗"] = {
1272579,
},
["吉爾尼斯備用馬鞍"] = {
1272580,
},
["漆黑風暴"] = {
1272583,
},
["捲起的甲蟲地毯"] = {
1272588,
},
["[dnt] Q03 - salt ai cast trigger"] = {
1272589,
},
["占卜風暴"] = {
1272592,
1280911,
1280912,
},
["神聖熱誠"] = {
1272609,
},
["[DNT] Gossip Cooldown Aura"] = {
1272610,
},
["[dnt] 12.0 Z1 - Q03 - Extra Action Button Aura (DAS)"] = {
1272612,
},
["達拉然日光燭台"] = {
1272614,
},
["清除塑形服裝"] = {
1272615,
1283375,
},
["引導苦痛"] = {
1272616,
},
["推動傳單"] = {
1272650,
1291123,
},
["[DNT] Detect Invis - Quest Zone-Specific 1"] = {
1272661,
},
["達拉然下水道大門"] = {
1272662,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Untagged - Full Round [MARKER]"] = {
1272663,
},
["樂吱的歡樂列車牆"] = {
1272676,
},
["風之武裝"] = {
1272678,
},
["水流拉拽"] = {
1272679,
},
["地城：風行者塔"] = {
1272680,
},
["武藝敏銳"] = {
1272685,
},
["家用防衛裝置"] = {
1272688,
},
["晦影視線"] = {
1272691,
},
["[DNT] Umbral Sight - Distract"] = {
1272692,
},
["蒼穹踐踏"] = {
1272694,
1291484,
},
["FX Testing - Enchant Visual [DNT]"] = {
1272695,
},
["復仇者之魂"] = {
1272699,
},
["防禦者之魂"] = {
1272700,
},
["[DNT] Misplaced Unit Despawn Timer (30 sec)"] = {
1272706,
},
["可調式萬用齒輪"] = {
1272707,
},
["Channel: Shadow Necromancy Ball (With Pool) [DNT]"] = {
1272709,
},
["燒製辛多雷瓶子"] = {
1272712,
},
["Channel: Void Necro Hands [DNT]"] = {
1272714,
},
["荊棘藻麻袋"] = {
1272715,
},
["揭露裹著披風的敵人"] = {
1272717,
},
["地城：兇殺路"] = {
1272718,
},
["Teach Taxi Nodes - Founders Point - (POC)"] = {
1272721,
1272943,
1272944,
},
["暗影議會火炬"] = {
1272723,
},
["Teach Taxi Nodes - Razorwind Shores - (POC)"] = {
1272724,
},
["地城：博學者殿堂"] = {
1272725,
},
["地城：梅薩拉洞穴"] = {
1272727,
},
["Teach Taxi Nodes - Both Neighborhoods - (POC)"] = {
1272728,
},
["地城：納羅拉克之穴"] = {
1272730,
},
["地城：盲目谷地"] = {
1272731,
},
["[DNT] Launch Threshold Breadcrumb"] = {
1272732,
},
["[DNT] To Launch or Not to Launch Breadcrumb"] = {
1272733,
},
["地城：虛無之痕競技場"] = {
1272734,
},
["地城：奧核點瑟納斯"] = {
1272735,
},
["房屋修繕光環"] = {
1272741,
},
["<DNT> Quest Credit"] = {
1272751,
1272752,
1272835,
1272839,
},
["聖光結界"] = {
1272756,
1272769,
},
["(DNT) Battlegrounds"] = {
1272757,
},
["[DNT] On Your Plot"] = {
1272762,
},
["永久假死（無昏迷，無法追蹤，免疫）"] = {
1272763,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Unfound - 1.5 min | Timer - 01:30"] = {
1272764,
},
["Wall 4 Trigger"] = {
1272768,
},
["Wall 1 Trigger"] = {
1272774,
},
["虎牙"] = {
1272781,
},
["劇毒蛻變"] = {
1272782,
1272784,
},
["[DNT] AoE Un-Phase"] = {
1272783,
},
["[dnt] Anguish Channeling / Precast"] = {
1272786,
},
["[DNT] Talking Head: ZA Scenario C1 S3"] = {
1272788,
},
["光環滿滿"] = {
1272792,
},
["[dnt] 12.0 Z1 - Prey Linear - Q03 - Periodic Anguish at Paladin"] = {
1272797,
},
["[DNT] Talking Head: ZA Scenario C2 S2"] = {
1272798,
},
["[DNT] Talking Head: ZA Scenario C3 S4"] = {
1272799,
},
["[dnt] Q03 Periodic Anguish Missiles Aura"] = {
1272802,
},
["[DNT] Talking Head: ZA Scenario C4 S2"] = {
1272807,
},
["+1000光環"] = {
1272811,
},
["被迷住"] = {
1272816,
},
["+10000光環"] = {
1272833,
},
["最大光環"] = {
1272834,
},
["-10000光環"] = {
1272841,
},
["哈拉尼爾的傳承"] = {
1272845,
},
["艾恩狂怒"] = {
1272846,
},
["Normal Prey Kill Cleanup [DNT]"] = {
1272851,
},
["梅杜莎"] = {
1302962,
},
["[dnt] Channel: Anguish Beam to Target"] = {
1272860,
},
["[DNT] Holding Arm Bone"] = {
1272865,
},
["[DNT] Destroy Summoning Pylon - Ping Bunny"] = {
1272898,
},
["[DNT] Niffen Loamm Wheelpot"] = {
1272901,
},
["虛無傷口"] = {
1272936,
},
["原初之力"] = {
1272937,
},
["[DNT] Niffen Loamm Wheelpot - Giant"] = {
1272940,
},
["[dnt] Summon Coalesced Anguish"] = {
1272945,
},
["追魚者的決心"] = {
1272951,
},
["[DNT] Approach Ping"] = {
1272952,
},
["[DNT] Offering Ping"] = {
1272953,
},
["[DNT] Coalesced Anguish summon missile"] = {
1272956,
1305722,
1305726,
1306751,
},
["虛無精靈惡魔獵人"] = {
1272958,
},
["Curse Surge 02 - Scenario Aura"] = {
1272961,
},
["階段二"] = {
1272966,
1280127,
},
["[DNT] Void Power - Update Stacks"] = {
1272969,
},
["[DNT] Title"] = {
1272974,
1273016,
1273018,
1277737,
1277740,
},
["[DNT] Combat Phase Aura"] = {
1272983,
},
["黑暗之途 - 薩莉瑟拉對話頭像 - 步驟2"] = {
1272985,
},
["黑暗之途 - 薩莉瑟拉對話頭像 - 步驟3"] = {
1272986,
},
["黑暗之途 - 薩莉瑟拉對話頭像 - 步驟4"] = {
1272987,
},
["精準殺手"] = {
1272989,
},
["收集傍晚圓形房間"] = {
1273003,
1276735,
},
["毒液噴射衝擊"] = {
1273014,
},
["瞬影安息"] = {
1273017,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Full Win None Tagged [MARKER]"] = {
1273022,
},
["[dnt] Q06 - salt ai cast trigger"] = {
1273025,
},
["[DNT] Bones Cosmetic Aura"] = {
1273029,
},
["屍橫遍野"] = {
1273035,
},
["投擲另一隻手臂"] = {
1273037,
1291601,
},
["神聖增援"] = {
1273058,
1273066,
},
["阿拉卡鍊金師的瓶子"] = {
1273064,
},
["阿拉卡鍊金師的混合物"] = {
1273070,
},
["群體處決"] = {
1273075,
},
["到虛空風暴的傳送門"] = {
1273076,
},
["洛姆傳送門"] = {
1273078,
},
["[DNT] Blood Pool"] = {
1273080,
1277897,
},
["投擲肉"] = {
1273082,
1273083,
1291387,
},
["遞交給阿斯塔樂"] = {
1273088,
},
["[dnt] 12.0 Z1 - Q06 - Extra Action Button Aura (DAS)"] = {
1273090,
},
["水霧護盾"] = {
1273091,
1273150,
},
["Summon T1 - Writhing Young"] = {
1273092,
1290825,
},
["Summon T2 - Writhing Young"] = {
1273095,
},
["聖光戰士揮擊"] = {
1273099,
},
["<DNT> Egg Warning"] = {
1273100,
1273111,
},
["Complete Ingredients Task - Blessing Increase Cover Spell (ERW)"] = {
1273101,
},
["[DNT] Event Complete - Push Loot"] = {
1273127,
},
["Blessing Visual - Soul Missile [DNT]"] = {
1273142,
},
["致命洞察"] = {
1273147,
1277131,
1277134,
1277136,
},
["(DNT) Arcantina 08 - Nisha and Cyrus"] = {
1273151,
},
["殞星之路"] = {
1273154,
},
["猛禽揮擊！"] = {
1273155,
1275630,
},
["死靈領域"] = {
1273161,
},
["[DNT] Shoot - Recoil"] = {
1273162,
},
["豐足！"] = {
1273164,
},
["天譴裂片強化"] = {
1273298,
},
["[dnt] Q06 Periodic Anguish Missiles Aura"] = {
1273299,
},
["[dnt] 12.0 Z1 - Prey Linear - Q06 - Periodic Anguish at Player"] = {
1273300,
},
["勝利之速"] = {
1273301,
},
["[dnt] Player Channels Onto Crystal with Astalor"] = {
1273307,
1273310,
},
["以冷焰取暖"] = {
1273308,
},
["[DNT] Name Override - Karybdos"] = {
1273309,
},
["[DNT] Name Override - Gorgarus"] = {
1273311,
},
["[DNT] Name Override - Carnidon"] = {
1273315,
},
["無盡狩獵"] = {
1273319,
},
["獻上你的祭品"] = {
1273321,
},
["以太之火"] = {
1273322,
},
["[DNT] Make Offering Boss Emote"] = {
1273325,
},
["挺住！"] = {
1273331,
1283780,
},
["舒壓之流"] = {
1273337,
1286521,
},
["極簡時刻"] = {
1273340,
},
["團隊增益醒目標示軟鎖定"] = {
1273352,
},
["AI Brain - Generic - Spell Visual: Flight Touchdown [SitGroundDown] (Hufton)"] = {
1273355,
},
["Doomsday Messenger Visual"] = {
1273363,
1273364,
},
["勝利策略"] = {
1273371,
},
["階段三"] = {
1273378,
},
["劍鋒磨利"] = {
1273390,
},
["蔓延烈焰"] = {
1273394,
},
["備戰有成"] = {
1273396,
},
["[DNT] Talking Head: Scenario C1 S1"] = {
1273397,
},
["核心看守者爐石"] = {
1273403,
},
["奪取苦痛"] = {
1273407,
1283553,
},
["階段一"] = {
1273408,
},
["驚人速度！"] = {
1273418,
},
["階段四"] = {
1273446,
},
["階段五"] = {
1273452,
},
["永久豐足"] = {
1273481,
},
["週期性生成"] = {
1273728,
1276347,
},
["滑蛇生成"] = {
1273804,
1276351,
},
["滑蛇生成衝擊"] = {
1273816,
1276642,
},
["[dnt] 12.0 - Prey Linear - Q05 - Reclaim Anguish Singleton"] = {
1274158,
},
["Random Frontal Missiles [DNT]"] = {
1274242,
1274276,
},
["耐心獵人"] = {
1274316,
},
["[DNT] Arcane Dome - On Enter"] = {
1275121,
},
["聖所移位裝置"] = {
1275541,
},
["Kill Credit - Reclaim Anguish (DNT)"] = {
1275547,
},
["[DNT]6.0 Dungeon - Skyrech - Boss 1 - Deathplane"] = {
1275563,
1275564,
},
["[DNT]6.0 Dungeon - Skyrech - Boss 3 - Deathplane"] = {
1275573,
},
["[DNT]6.0 Dungeon - Skyrech - Boss 4 - Deathplane"] = {
1275574,
},
["[DNT]Sleep Visual Only"] = {
1275582,
},
["[DNT] Void Essence Power Bar"] = {
1275594,
},
["[DNT] Overkafanated Spline 01 - Horde"] = {
1275595,
1286446,
},
["[DNT] Overkafanated Spline 02 - Horde"] = {
1275596,
1286447,
},
["擺放薰香"] = {
1275598,
},
["[DNT] Lorewalking Elves: Catch Up Teleport"] = {
1275600,
1275601,
1275602,
1275603,
1275604,
1275605,
},
["[DNT] Jumping Puzzle Trigger Visual"] = {
1275633,
},
["[dnt] 12.0 Z1 - Prey Linear - Q02 - Periodic Anguish at Target"] = {
1275656,
},
["畫面晃動範圍"] = {
1275686,
},
["光照大師5000型"] = {
1275698,
},
["[DNT] Generic Invis"] = {
1275702,
},
["移除奧核之盾"] = {
1275708,
},
["競速蝸牛"] = {
1275717,
1275722,
1275726,
1275727,
},
["召喚飢餓的海豚"] = {
1275731,
},
["海豚載具消除"] = {
1275756,
},
["[DNT] Hovering, Wreath, Medium"] = {
1275770,
},
["[DNT] Lost Object Hint Visual - Distant Beacon"] = {
1275772,
},
["召喚新增05"] = {
1275783,
1275784,
},
["遞送信件"] = {
1275790,
1275829,
1276296,
1276316,
1276349,
1276350,
1276362,
1276497,
},
["戰爭之重"] = {
1275813,
1275814,
},
["無畏奔竄"] = {
1275817,
1275818,
},
["[DNT] Kill Credit Area Trigger"] = {
1275819,
},
["[DNT] Quest Available"] = {
1275840,
1275987,
1275988,
1275989,
1275990,
1275991,
1275992,
1275993,
1275994,
1275995,
1275996,
1275997,
1275998,
1275999,
1276000,
1276001,
1276002,
1276003,
1276004,
1276005,
1276006,
1276007,
1276008,
1276009,
1276010,
1276011,
},
["移除奧核之盾造型"] = {
1275849,
},
["[DNT] Snail Mail Cleanup Cancel Auras"] = {
1275862,
},
["[DNT] Abandon All Snail Mail Quests"] = {
1275869,
1276382,
},
["[DNT] Snail Mail Cleanup"] = {
1275891,
},
["[DNT] Snail Mail Pick New Quest - Quest Complete"] = {
1275898,
1276398,
1276400,
1276401,
1276402,
1276403,
1276404,
1276405,
1276406,
1276407,
1276408,
1276409,
1276410,
1276411,
1276412,
1276413,
1276415,
1276416,
1276417,
1276418,
1276419,
1276420,
1276421,
1276422,
1276423,
1276424,
1276425,
},
["[DNT] Snail Mail Pick New Quest"] = {
1275899,
1276659,
1276701,
},
["喚醒古樹對話"] = {
1275959,
},
["詛咒旋風"] = {
1275961,
},
["[DNT] Endeavor Cover Aura"] = {
1276064,
},
["[DNT] Update Incense"] = {
1276065,
},
["躍入未知"] = {
1276075,
1311901,
},
["放下薰香"] = {
1276077,
},
["勝者風采"] = {
1276084,
},
["跌出未知。"] = {
1276090,
1311902,
},
["[DNT] Channel Visual"] = {
1276098,
},
["戰火摧殘"] = {
1276106,
},
["[DNT] Create Incense Aura"] = {
1276122,
},
["餵飽幼體"] = {
1276125,
},
["[DNT] Fake Quest Shader and Sparkles"] = {
1276154,
1281905,
1304228,
},
["效率之勁"] = {
1276178,
},
["嗅覺疲勞"] = {
1276179,
},
["Armed [DNT]"] = {
1276187,
},
["衛兵交接"] = {
1276227,
},
["開始精靈雲集"] = {
1276235,
},
["[DNT] Object of Interest Outline"] = {
1276236,
},
["亞肯提納獸人偽裝"] = {
1276240,
1276253,
},
["開始大橋之戰"] = {
1276244,
},
["開始晨曦之井的新生"] = {
1276246,
},
["12.0 Local 13 Q03a Accept Hannan Leaves (JKP)"] = {
1276256,
1282413,
},
["幸運山貓之鞭"] = {
1276284,
},
["Curse Surge 03 - Scenario Aura"] = {
1276295,
},
["聲納"] = {
1276337,
},
["Vilebranch Totem [DNT]"] = {
1276352,
},
["[DNT] Create Key Part"] = {
1276360,
1276431,
},
["注能骨堆"] = {
1276391,
},
["[DNT]Spawn visual"] = {
1276439,
},
["遞送時間"] = {
1276473,
1276478,
},
["[DNT] See Dolphin Chest 1"] = {
1276474,
},
["[DNT] See Dolphin Chest 2"] = {
1276475,
},
["[DNT] Detect Dolphin Chest 2"] = {
1276479,
},
["[DNT] Detect Dolphin Chest 1"] = {
1276480,
},
["[DNT] Leyline Visual"] = {
1276513,
},
["[DNT] Has Helped Sniffenseeker 01"] = {
1276546,
},
["[DNT] Has Helped Sniffenseeker 02"] = {
1276548,
},
["[DNT] Has Helped Sniffenseeker 03"] = {
1276549,
},
["[DNT] Has Helped Sniffenseeker 04"] = {
1276550,
},
["[DNT] Has Helped Sniffenseeker 05"] = {
1276551,
},
["[DNT] Has Helped Sniffenseeker 06"] = {
1276552,
},
["[DNT] Sniffenseeker Guardian"] = {
1276553,
},
["[DNT] Sniffenseeker Guardian Aura"] = {
1276554,
},
["[DNT] Unlock - Pangolin"] = {
1276561,
},
["[DNT] Unlock - Capybara"] = {
1276562,
},
["[DNT] Unlock - Threshadon"] = {
1276563,
},
["[DNT] Unlock - Snapdragon"] = {
1276564,
},
["[DNT] Unlock - Mammoth"] = {
1276565,
},
["[DNT] Unlock - Spider"] = {
1276566,
},
["[DNT] Unlock - Rat"] = {
1276567,
},
["[DNT] Unlock - Shark"] = {
1276568,
},
["[DNT] Unlock - Forest"] = {
1276569,
},
["良藥祝福"] = {
1276570,
},
["孩童祝福"] = {
1276571,
},
["疫病祝福"] = {
1276573,
},
["旅人祝福"] = {
1276574,
},
["詭計祝福"] = {
1276575,
},
["離開離繫空間"] = {
1276577,
},
["危機祝福"] = {
1276578,
},
["成長祝福"] = {
1276579,
},
["[DNT] Exit Phase Wading EAB"] = {
1276580,
},
["[DNT] Unit of Interest Gears (<20 yds)"] = {
1276582,
1313469,
},
["[DNT] Despawn Dolphin"] = {
1276589,
},
["[DNT] Scent Trail 1 Area Fill"] = {
1276590,
},
["無聊的厭煩"] = {
1276591,
},
["毒液召喚"] = {
1276603,
},
["矇騙"] = {
1276626,
},
["至暗之夜跳到90級"] = {
1276629,
},
["[DNT] Loa Blessings - Reset"] = {
1276633,
},
["[DNT] Loa Blessings - Unlock"] = {
1276637,
},
["Summon T1 - Soulcaller Spawn"] = {
1276643,
},
["看似無辜"] = {
1276649,
},
["[DNT]Spirit Encounter Start"] = {
1276656,
},
["梵陀符文：『歐爾之子』貝羅倫"] = {
1276666,
1276669,
},
["[DNT] Test Aura Stacks"] = {
1276668,
},
["血肉苦痛精華"] = {
1276677,
1276680,
},
["機智戰鬥者"] = {
1276679,
},
["梵陀符文：午夜之落"] = {
1276682,
},
["梵陀符文：路拉"] = {
1276683,
},
["梵陀符文：『夢境之神』奇美魯斯"] = {
1276685,
1276686,
},
["梵陀符文：統治者阿瓦齊恩"] = {
1276687,
1276688,
},
["嗅探尋寶暫停01"] = {
1276690,
},
["梵陀符文：瓦拉西斯"] = {
1276691,
1276698,
},
["流暢快遞"] = {
1276694,
1276696,
1276697,
1276703,
},
["嗅探尋寶暫停02"] = {
1276695,
},
["嗅探尋寶暫停03"] = {
1276699,
},
["梵陀符文：墮落之王薩哈達爾"] = {
1276704,
1276705,
},
["梵陀符文：維爾葛與艾札瑞克"] = {
1276708,
1276709,
},
["梵陀符文：光盲先鋒"] = {
1276711,
1276712,
},
["梵陀符文：宇宙之冠"] = {
1276714,
1276715,
},
["[DNT] Sniffenseeker Timeout 01 - Convo"] = {
1276728,
},
["[DNT] Sniffenseeker Timeout 02 - Convo"] = {
1276729,
},
["[DNT] Sniffenseeker Timeout 03 - Convo"] = {
1276732,
},
["Cosmetic - On Fire (Ghostly) [DNT]"] = {
1276733,
},
["信使復甦"] = {
1276771,
},
["Lore Object [DNT]"] = {
1276784,
1276949,
1276991,
1276992,
1276996,
1276997,
1276998,
},
["彈性等級的世界區域"] = {
1276787,
},
["拉文霍德硬幣"] = {
1276809,
},
["[DNT]Paladins Mythic Full Energy (153s)"] = {
1276825,
},
["[DNT]Paladins Power Bar Color"] = {
1276827,
},
["[DNT] Bee Speed Boost"] = {
1276877,
},
["[DNT] Despawn Bees"] = {
1276879,
},
["[DNT] Arcane Acrobatics BACKUP"] = {
1276882,
},
["被苦痛淹沒"] = {
1276883,
},
["危險水域"] = {
1276885,
},
["[DNT] Cat Vehicle Summon NOT USED"] = {
1276888,
},
["[DNT] Endeavor Callout - Horde - Halfway 01"] = {
1276891,
},
["[DNT] Endeavor Callout - Horde - Halfway 02"] = {
1276892,
},
["[DNT] Endeavor Callout - Horde - Halfway 03"] = {
1276893,
},
["轉化基礎虛無之核"] = {
1276894,
},
["[DNT] Endeavor Callout - Alliance - Halfway 01"] = {
1276895,
},
["[DNT] Endeavor Callout - Alliance - Halfway 02"] = {
1276896,
},
["[DNT] Endeavor Callout - Alliance - Halfway 03"] = {
1276897,
},
["[DNT] Endeavor Callout - Horde - Complete 01"] = {
1276898,
},
["[DNT] Endeavor Callout - Horde - Complete 02"] = {
1276899,
},
["[DNT] Endeavor Callout - Horde - Complete 03"] = {
1276900,
},
["[DNT] Endeavor Callout - Alliance - Complete 01"] = {
1276901,
},
["[DNT] Endeavor Callout - Alliance - Complete 02"] = {
1276902,
},
["[DNT] Endeavor Callout - Alliance - Complete 03"] = {
1276903,
},
["[DNT] Endeavor Callout - Horde - Start 05"] = {
1276904,
},
["[DNT] Endeavor Callout - Horde - Start 01"] = {
1276905,
},
["[DNT] Endeavor Callout - Horde - Start 03"] = {
1276906,
},
["[DNT] Endeavor Callout - Horde - Start 02"] = {
1276907,
},
["[DNT] Endeavor Callout - Horde - Start 04"] = {
1276909,
},
["[DNT] Endeavor Callout - Alliance - Start 05"] = {
1276910,
},
["[DNT] Endeavor Callout - Alliance - Start 01"] = {
1276911,
},
["[DNT] Endeavor Callout - Alliance - Start 03"] = {
1276912,
},
["[DNT] Endeavor Callout - Alliance - Start 02"] = {
1276913,
},
["[DNT] Endeavor Callout - Alliance - Start 04"] = {
1276914,
},
["Say Text (DNT)"] = {
1276917,
},
["[DNT] Shadow Chisel Camera Effect"] = {
1276918,
},
["[DNT] Steward Callouts"] = {
1276932,
},
["[DNT] Event Exit - Surface"] = {
1276944,
1278274,
1287369,
},
["灌魔盾牌"] = {
1276945,
},
["Curse Surge 01 - Scenario Aura"] = {
1276953,
},
["[DNT] Arcane Acrobatics - Vehicle Auras NOT USED"] = {
1276957,
},
["召集蜜蜂"] = {
1276965,
1276971,
},
["12.0 Delves - TwilightsBlade02 - V02 - Lil Loa: Summon Text (Hufton)"] = {
1276966,
},
["突變膿液"] = {
1276977,
},
["[DNT] Flower Area Trigger"] = {
1276979,
},
["突變膿液衝擊"] = {
1277001,
},
["召喚故障地脈兔子"] = {
1277004,
},
["裁決"] = {
1277005,
1277038,
1277046,
},
["突變狂熱"] = {
1277014,
1277028,
},
["Summon T1 - Spawn Young"] = {
1277017,
},
["偶爾幸運"] = {
1277030,
},
["[DNT] Abyss Angler - Reward A"] = {
1277035,
},
["[DNT] Abyss Angler - Reward B"] = {
1277036,
},
["[DNT] Abyss Angler - Reward C"] = {
1277037,
},
["[DNT] Terminas Scry Blast Camera Effect"] = {
1277053,
},
["[dnt] Teleport and Kneel"] = {
1277056,
},
["[dnt] Self Kneel 3 seconds"] = {
1277110,
},
["[dnt] Name Override Blood Knight"] = {
1277149,
},
["神聖兵器"] = {
1277162,
},
["[DNT] Portal Closed"] = {
1277163,
},
["[DNT] Portal Open"] = {
1277164,
},
["[DNT] Terminas Cosmetic for UseStanding"] = {
1277193,
},
["被抓住！"] = {
1277195,
1284127,
},
["Hotfix/General Purpose - Zone Aura: Data Cleanup [DNT]"] = {
1277197,
1319683,
},
["[DNT] Target Missed"] = {
1277202,
},
["[DNT] Lysikas Would Be Proud - Credit"] = {
1277211,
},
["樹汁潛伏者"] = {
1277243,
},
["暮光標的"] = {
1277264,
},
["狩獵：普通難度"] = {
1277272,
},
["[DNT] Set Facing"] = {
1277276,
},
["晨風"] = {
1277302,
},
["技師眼鏡"] = {
1277314,
1277316,
1277319,
},
["虛無復甦"] = {
1277320,
},
["KCtP: Visionstone Activated [DNT]"] = {
1277322,
},
["[DNT]Boss 3 Initial Knockback"] = {
1277357,
},
["Generic Bunny"] = {
1277366,
1277368,
},
["Flag Campaign (DNT)"] = {
1277369,
1285137,
1285180,
1285181,
},
["PH: Prop Hunt - Battlefield - 4 players (2v2)"] = {
1277373,
},
["虛無熔爐"] = {
1277384,
},
["光綻之盾"] = {
1277404,
},
["歐薇娜的瓣翼鳥"] = {
1277407,
1277409,
1294144,
1294164,
},
["[DNT] Campaign Phasing - Ch 1 - Atal'Aman - ON"] = {
1277408,
},
["[DNT] Campaign Phasing - Ch 1 - Atal'Aman - Off"] = {
1277410,
},
["阿爾蓋薩學院傳送門"] = {
1277414,
},
["埃雷達斯傳送門"] = {
1277416,
},
["[DNT]12.0 Dungeon - Generic - Drop PC Combat"] = {
1277432,
},
["世界之魂背袋"] = {
1277436,
},
["<DNT> Direct"] = {
1277438,
},
["聖光軍械庫"] = {
1277443,
},
["真氣結界"] = {
1277444,
},
["Increase Blessing by 9 [DNT]"] = {
1277450,
},
["導引裝置啟動"] = {
1277474,
},
["Generic - Scale NPC by 100%"] = {
1277480,
},
["[DNT] Stay Awhile Aura - Cancel"] = {
1277523,
1277525,
},
["[DNT] Q15a - Play Conversation"] = {
1277528,
},
["[DNT] Q15a - Skip Conversation"] = {
1277529,
},
["PH: Prop Hunt - Battlefield - 10 players (7v7)"] = {
1277531,
},
["Horde Prompt (DNT)"] = {
1277536,
},
["Teleport to Silvermoon (DNT)"] = {
1277537,
},
["[DNT] Q15a - Conversation Finished"] = {
1277538,
},
["Generic - Scale NPC by -20%"] = {
1277545,
},
["火力傾瀉"] = {
1277548,
},
["[DNT] Hold Mug"] = {
1277552,
1285377,
},
["12.0.5 Prop Hunt - Reward Chest - Reward Chest - Already Opened"] = {
1277560,
},
["至暗之夜驅逐"] = {
1277561,
1277562,
},
["Learned From You Scene (DNT)"] = {
1277563,
},
["12.0.5 Event - Prop Hunt - Scenario - Boot from Instance"] = {
1277568,
},
["12.0.5 Event - Prop Hunt - Scenario - Boot from Instance - Confirm"] = {
1277570,
},
["[dnt] 12.0 Z4 - Local 14 - Q08 - Cleanup Buffs"] = {
1277594,
},
["光木發射"] = {
1277649,
},
["Generic - Spawn Alpha (25%)"] = {
1277653,
},
["Orweyna Hates Amarakk Scene (DNT)"] = {
1277656,
},
["扭曲感染"] = {
1277661,
},
["Orweyna Can Apologize Scene (DNT)"] = {
1277667,
},
["[DNT] Quest Tracking"] = {
1277680,
},
["秘能充沛！"] = {
1277682,
},
["信使"] = {
1277683,
},
["12.0.5 Prop Hunt - End of Game, after looting reward chest"] = {
1277695,
},
["[DNT] Cosmetic Phase Aura - Eshaye 2"] = {
1277698,
},
["有點痛"] = {
1277700,
},
["[DNT] Talking Head: ZA Scenario C1 S1"] = {
1277703,
},
["旁人的寶藏"] = {
1277704,
},
["流動烈焰"] = {
1277706,
},
["12.1 Delves - TwilightsBlade02 - V04 - Relics: Rewards Cutoff (Hufton)"] = {
1277712,
},
["Arcane - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1277713,
},
["[DNT] Mechagon Jump Pad - Maintain Aura"] = {
1277716,
},
["[DNT] Arator Aura"] = {
1277732,
},
["[DNT] Dark Orb"] = {
1277735,
},
["孢子充能"] = {
1277747,
},
["掩護射擊"] = {
1277749,
},
["擦傷"] = {
1277767,
},
["[DNT] Energy Portal"] = {
1277768,
},
["[DNT] Ethereal Energy Beam"] = {
1277771,
},
["投擲肋骨架"] = {
1277772,
1291596,
},
["灼熱幹勁"] = {
1277797,
1279157,
},
["Wind Beam - [DNT]"] = {
1277786,
},
["小艇對話"] = {
1277789,
},
["Never Say Sorry Scene (DNT)"] = {
1277793,
},
["蠻橫劈砍"] = {
1277799,
},
["Thisalee And Zen'Tabra Scene (DNT)"] = {
1277800,
},
["攜帶以太電池"] = {
1277801,
},
["Demonic Portal <DNT>"] = {
1277805,
1277806,
},
["Return and Ceremony Scene (DNT)"] = {
1277807,
},
["[dnt] 12.0 Z4 - Local 14 - Q08b - Necklace in hand (DAS)"] = {
1277831,
},
["Complete Scene (DNT)"] = {
1277833,
},
["[dnt] 12.0 Z4 - Local 14 - Q08b - Gaze at necklace while standing (DAS)"] = {
1277853,
},
["Active Prey Hunt [DNT]"] = {
1277861,
},
["耗盡能量偏折器"] = {
1277869,
},
["[DNT] Summon Ethereal Battery"] = {
1277871,
},
["[DNT] Place Battery on Mech's Back"] = {
1277873,
},
["12.1 Delves - TwilightsBlade02 - V04 - Snake: Spawn Spell (Hufton)"] = {
1277878,
},
["12.1 Delves - TwilightsBlade02 - V04 - Snake: Instakill (Hufton)"] = {
1277884,
},
["[DNT] Phase Change"] = {
1277907,
1277917,
1277929,
1277944,
1277947,
1277992,
1278000,
},
["Dialog (DNT)"] = {
1277910,
},
["Painting [DNT]"] = {
1277925,
},
["進入…"] = {
1277927,
1277930,
1279032,
1279033,
1279036,
1279037,
1279038,
1279039,
1279939,
1279940,
1279941,
1280138,
1280139,
1297301,
1297303,
1297734,
},
["[DNT] Holding Ingredients"] = {
1277938,
},
["[DNT] Incense Materials Cover Spell"] = {
1277939,
},
["Zul'jan Dialog (DNT)"] = {
1277948,
},
["鰓魚"] = {
1277952,
},
["12.0.5 Event - Prop Hunt - Prop - Basic Furniture - Exit"] = {
1277973,
},
["Glow [DNT]"] = {
1277974,
},
["長矛寶庫"] = {
1277993,
1278006,
1278008,
},
["碎魯斯充能"] = {
1278007,
},
["[DNT] Has Helped Sniffenseeker - Always On"] = {
1278021,
},
["[DNT] Sniffenseeker Always On Cover"] = {
1278025,
},
["碎肉者"] = {
1278027,
},
["Are We the Baddies Scene (DNT)"] = {
1278036,
},
["[DNT] Grant Kill Credit To Self - Good Neighbor [5] NO WORLD TEXT"] = {
1278046,
},
["強化偏折器"] = {
1278057,
},
["[DNT] Channel: Read Floating Book, Troll Lich"] = {
1278058,
},
["Channel: Ethereal Arcane Beam to Target [DNT]"] = {
1278059,
},
["[DNT] Aln Visibility"] = {
1278069,
},
["[DNT] Dead, Random Pose"] = {
1278070,
},
["[DNT] Random Arcane Charge"] = {
1278072,
},
["不穩定的地脈裂隙"] = {
1278074,
},
["荒疫毒蛇"] = {
1278078,
},
["[DNT] Adjustment"] = {
1278081,
},
["[dnt] 12.0 Z4 - Local 14 - Q10 - Necklace in hand (DAS)"] = {
1278087,
},
["[DNT] Restrain Ultradon"] = {
1278089,
},
["[DNT] Summon Bomber Skiff"] = {
1278117,
},
["[dnt] 12.0 Z4 - Local 14 - Q10 - Veraan gaze at necklace (DAS)"] = {
1278119,
},
["[DNT] Periodic Channel Trigger"] = {
1278124,
},
["Root Self [DNT]"] = {
1278128,
},
["範圍沉睡（測試）"] = {
1278129,
},
["[dnt] Veraan Title Override"] = {
1278130,
},
["Season 17 Warning [DNT]"] = {
1278131,
},
["[dnt] Void-Torn Survivor Override"] = {
1278132,
},
["[DNT] Place Battery in Skiff (Cosmetic)"] = {
1278140,
},
["急墜"] = {
1278147,
},
["混沌虛無淵喉"] = {
1278151,
1278152,
},
["配對卡牌"] = {
1278155,
},
["暴露地脈"] = {
1278211,
},
["Siphoning Visual"] = {
1278212,
},
["學生計畫"] = {
1278216,
},
["[SUN]播放影片"] = {
1278217,
},
["蘑菇瘋狂"] = {
1278218,
},
["影衛倖存者"] = {
1278219,
},
["Cosmetic Healing Touch (Caster)"] = {
1278222,
},
["啟示"] = {
1278223,
},
["Cosmetic Healing Touch (Target)"] = {
1278224,
},
["Play StayAwhile ZKM 1 [DNT]"] = {
1278240,
},
["Play StayAwhile ZKM 2 [DNT]"] = {
1278241,
},
["StayAwhile Chat Bubble [DNT]"] = {
1278242,
1285651,
1285661,
1285683,
1285684,
},
["奇異傳送"] = {
1278244,
},
["[DNT] Credit: Three Jump"] = {
1278255,
},
["[dnt] 12.0 Z4 - Local 01 - Q04 - Player pings eggs on contact (DAS)"] = {
1278259,
},
["儀式配件"] = {
1278260,
},
["[DNT] Fire Clean Ping"] = {
1278261,
},
["[DNT] Oil Burn"] = {
1278266,
},
["高處光束切換位置"] = {
1278268,
1278746,
1278750,
1278770,
1278867,
1278891,
1278897,
1278907,
1278975,
1278979,
1278982,
},
["Channel: Shadow Beam to Target [DNT]"] = {
1278271,
},
["Cancel Stay a While (DNT)"] = {
1278747,
1291394,
},
["[DNT] Bounce"] = {
1278751,
},
["[DNT] Water Orb"] = {
1278752,
1316792,
},
["[DNT]Affix Cast"] = {
1278763,
1284788,
},
["班瑟的血色尖杖"] = {
1278764,
1287463,
},
["[DNT] Skip Midnight Intro - Flag Campaign"] = {
1278767,
},
["惡意恩澤"] = {
1278772,
1291098,
},
["外來危險"] = {
1278774,
},
["魔法警鈴"] = {
1278775,
1291112,
},
["深處的寶藏"] = {
1278776,
},
["[dnt] 12.0 Z4 - Local 05 - Q03 - Boss Cave (DAS)"] = {
1278778,
},
["[DNT] Skip Midnight Intro - Teleport"] = {
1278779,
},
["餘燼"] = {
1278780,
1291113,
},
["[DNT] Door VFX, Z1 Unique"] = {
1278791,
},
["友方"] = {
1278793,
},
["12.1 Delves - TwilightsBlade02 - V04 - Wall Spears: Ping (Hufton)"] = {
1278794,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 01: Interact, Untripped (Hufton)"] = {
1278797,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 01: Interact, Tripped (Hufton)"] = {
1278798,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 02: Interact, Untripped (Hufton)"] = {
1278868,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 02: Interact, Tripped (Hufton)"] = {
1278869,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 03: Interact, Tripped (Hufton)"] = {
1278870,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 04: Interact, Tripped (Hufton)"] = {
1278871,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 05: Interact, Tripped (Hufton)"] = {
1278872,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 03: Interact, Untripped (Hufton)"] = {
1278873,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 04: Interact, Untripped (Hufton)"] = {
1278874,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 05: Interact, Untripped (Hufton)"] = {
1278875,
},
["[DNT] Create Area Trigger"] = {
1278876,
1284178,
},
["[DNT] Chloe Test"] = {
1278885,
},
["夢境嚮導"] = {
1278886,
1278914,
1292031,
},
["能量流通管：爆炸"] = {
1278890,
},
["越界傳送造型"] = {
1278911,
},
["越界觸發"] = {
1278912,
},
["[DNT] Skip Eversong Intro - Flag Campaign"] = {
1278916,
},
["看起來像玩家"] = {
1278961,
},
["[DNT] Reuse"] = {
1278962,
},
["載具看起來像玩家"] = {
1278966,
},
["顫慄尖嘯"] = {
1278970,
},
["[DNT] Random Arcane Charge - Large"] = {
1278971,
},
["[DNT] Prop Hunt: Spellbreaker Outfit On Vehicle"] = {
1278973,
},
["[DNT] Prop Hunt: Mage-Hunter Outfit On Vehicle"] = {
1278976,
},
["[DNT] Prop Hunt: Arcane Ranger Outfit On Vehicle"] = {
1278977,
},
["[DNT] Loa Blessings - Hook"] = {
1278980,
},
["[DNT] Talking Head: ZA Scenario C2 S3"] = {
1278981,
},
["設定代理人目標"] = {
1278993,
1297518,
},
["[DNT] Housing - Treasure Spawned - Alliance"] = {
1279027,
},
["[DNT] Housing - Treasure Spawned - Horde"] = {
1279048,
},
["充能之桶"] = {
1279049,
},
["[DNT] Cancel Treasure Aura - Horde"] = {
1279060,
},
["敦敦裂片！"] = {
1279071,
},
["吞噬之眾旌旗"] = {
1279076,
},
["[DNT] Force Resurrection"] = {
1279077,
},
["[DNT] Attack Ethereal"] = {
1279101,
1279105,
},
["烏蘭召喚"] = {
1279107,
},
["啟動坑道"] = {
1279108,
},
["Null Zone Ramp - Sound Only"] = {
1279111,
},
["[DNT] Hookshot Landing"] = {
1279113,
},
["烏蘭跳躍"] = {
1279114,
},
["[DNT] Altar Empowered"] = {
1279115,
1279116,
1279117,
1279119,
},
["地脈噬食"] = {
1279121,
},
["[DNT] Convert Accolade Fragments to Field Accolades"] = {
1279122,
},
["Channel: Confused Sleep (With Aggro Change) - Breath"] = {
1279139,
},
["面具夥伴"] = {
1279144,
},
["Start Event + Cast Summon [DNT]"] = {
1279160,
},
["[DNT] Cancel Treasure Aura - Alliance"] = {
1279182,
},
["砂岩甲殼"] = {
1279185,
1279224,
1280163,
},
["愉悅之虐"] = {
1279216,
},
["Convo if Condition Met [DNT]"] = {
1279192,
},
["[DNT] Hookshot Landing Knockback and Parachute"] = {
1279199,
},
["坡道區域觸發點"] = {
1279201,
},
["[DNT] Force Abandon Breadcrumb"] = {
1279210,
},
["[DNT] 1. Maintain Skiff Summon"] = {
1279220,
1290761,
},
["[DNT] 2. Skiff Summon"] = {
1279222,
1290762,
},
["屍體掉落"] = {
1279223,
1279236,
1279240,
1279242,
},
["Allied Race Unlock Widget (DNT)"] = {
1279228,
},
["[DNT] Pick Up Basket"] = {
1279243,
},
["[DNT] Na'jini Back Explosives"] = {
1279245,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Tags"] = {
1279277,
},
["[DNT] Zandelvari"] = {
1279278,
1282671,
},
["[DNT] Tekkan's Mine"] = {
1279279,
},
["邪惡緊隨"] = {
1279344,
},
["[DNT] Arcane Dome - Miniboss"] = {
1279349,
},
["儀式地點"] = {
1279351,
},
["劇毒之縛"] = {
1279357,
1279991,
1286190,
1309344,
},
["Teleport - Parhelion Plaza (DNT)"] = {
1279358,
},
["Teleport - Torment's Rise (DNT)"] = {
1279359,
},
["Teleport - The Darkway (DNT)"] = {
1279360,
1310169,
1310170,
1310171,
},
["Teleport - Shadowguard Point (DNT)"] = {
1279361,
},
["Teleport - Sunkiller Sanctum (DNT)"] = {
1279362,
},
["Teleport - The Gulf of Memory (DNT)"] = {
1279363,
},
["Teleport - The Grudge Pit (DNT)"] = {
1279364,
},
["Teleport - Atal'Aman (DNT)"] = {
1279365,
},
["Teleport - Twilight Crypts (DNT)"] = {
1279366,
},
["Teleport - Collegiate Calamity (DNT)"] = {
1279367,
},
["Teleport - The Shadow Enclave (DNT)"] = {
1279368,
},
["Teleport - Silvermoon City Delves Hub (DNT)"] = {
1279369,
},
["一般光環"] = {
1279370,
},
["[DNT] Dead Add Visual Area Trigger"] = {
1279372,
1279373,
},
["12.1 Delves - Fungarians03 - V04 - Intro NPC: Spawn Spell"] = {
1279381,
},
["[DNT] Voidling Progress"] = {
1279385,
},
["Beast Master Warning [DNT]"] = {
1279398,
},
["[DNT] Lootable Offering Visual"] = {
1279403,
},
["[DNT] Start Convo"] = {
1279406,
},
["詛咒領域"] = {
1279409,
1282280,
1303790,
},
["狂怒計時器"] = {
1279411,
},
["[DNT]Start"] = {
1279415,
1279416,
},
["[DNT] FlyChannelCastOmni"] = {
1279421,
},
["攜帶真菌猛藥"] = {
1279438,
},
["Cosmetic - TRIBUTE - Jeff Liu - Jheff's Fel Soul Shards [DNT]"] = {
1279442,
},
["強化幻影秘技"] = {
1279444,
},
["[DNT] Teleport Conditional"] = {
1279445,
},
["[DNT] Landlord Shield Attach"] = {
1279457,
},
["暗矛衝刺賽"] = {
1279458,
},
["[DNT] Cancel Scrying Auras + Leave Vehicle"] = {
1279465,
},
["[DNT] Marker"] = {
1279466,
},
["[DNT] Flag Optional Objectives"] = {
1279501,
},
["餵食虛無"] = {
1299724,
},
["[DNT] Flag Level Up Campaign"] = {
1279520,
1279948,
},
["木樁阿拉特"] = {
1279525,
},
["[DNT] Arcane Dome - Summoned Collision"] = {
1279583,
},
["8438"] = {
1279585,
},
["[DNT] Arcane Dome - Miniboss - Summoned Collision"] = {
1279595,
},
["虛無之觸球體符文"] = {
1286690,
1287255,
1287256,
1287257,
1287258,
1287285,
1287286,
1287287,
1287288,
1287289,
},
["自癒符文"] = {
1279603,
},
["虛無污化護盾符文"] = {
1279604,
},
["山貓迅閃符文"] = {
1279605,
1287978,
},
["致命之力符文"] = {
1279609,
1287772,
},
["加速燃燒符文"] = {
1279610,
1287774,
},
["精通狡詐符文"] = {
1279612,
1287771,
},
["全才戰士符文"] = {
1279613,
1287770,
},
["超載符文"] = {
1279614,
},
["殘餘能量符文"] = {
1279615,
},
["回音符文"] = {
1279616,
1289063,
},
["[DNT] Bounds"] = {
1279617,
},
["[DNT] Toss Battery - Impact Step Credit Check"] = {
1279618,
},
["有話要說"] = {
1279619,
},
["Cosmetic - Arcane Teleport In"] = {
1279621,
1295591,
},
["血腥反射"] = {
1279633,
},
["金丹說道"] = {
1279658,
},
["攜帶滿溢的法力容器"] = {
1279687,
1279689,
1282371,
1283545,
},
["傳送門產生"] = {
1279693,
},
["西瘟疫之地傳送門"] = {
1279696,
},
["[DNT] Skip Midnight Intro - Flag Campaign - No Teleport"] = {
1279707,
},
["[DNT] Soridormi Skip Fx"] = {
1279709,
},
["12.1 Delves - All - Fungal Pharmacon, Spawner: Spawn Spell"] = {
1279712,
},
["12.1 Delves - All - Fungal Pharmacon: Spawn Spell"] = {
1279713,
},
["被虛無風暴砲塔鎖定"] = {
1279714,
1279716,
},
["葛羅夫與祖爾詹"] = {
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
["托卡失蹤"] = {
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
["遠行者斥候的緊急信件"] = {
1279788,
},
["Cosmetic - TRIBUTE - Jeff Liu - Fel Channel [DNT]"] = {
1279794,
},
["鉤槍降落傘"] = {
1279801,
},
["引導：絞殺"] = {
1279803,
},
["Necro Explosion - Destroyed [DNT]"] = {
1279804,
},
["瑪菈珂說道"] = {
1279814,
},
["[DNT]Player Check"] = {
1279817,
},
["[DNT]Player Check Ping"] = {
1279818,
},
["取消封鎖者光環"] = {
1279821,
},
["[DNT] emote proc aura"] = {
1279913,
1282574,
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
["先祖鼓舞"] = {
1279935,
},
["暗矛衝刺賽傳送門"] = {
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
["取回地脈聚焦器來啟動"] = {
1279951,
},
["軟骨抽取"] = {
1279953,
1287683,
},
["[DNT] Create Cure"] = {
1279962,
},
["[DNT] Z4 Scouting Map Breadcrumb Complete"] = {
1279963,
},
["深淵寶藏"] = {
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
["背叛導師"] = {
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
["暗矛衝刺者"] = {
1280078,
1280079,
},
["磁性靜電能量"] = {
1280095,
},
["12.1 Delves - DevouringHost01 - V04 - Impenetrable Poison: Spawn Spell"] = {
1280097,
},
["恩澤"] = {
1280098,
},
["集結士兵"] = {
1280103,
},
["笨重碎片"] = {
1280125,
},
["[DNT] Fixate on Pit"] = {
1280108,
1280111,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Stuns - Your Personal"] = {
1280110,
},
["僅限頭部"] = {
1280114,
},
["[DNT] Talking Head: Scenario C2 S3"] = {
1280123,
},
["彩虹軌跡"] = {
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
["歐菲的烈焰魔寵"] = {
1280143,
},
["召喚歐菲的烈焰魔寵"] = {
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
["軟骨抽取（面具版本）"] = {
1280153,
},
["指示歐菲的面具"] = {
1280154,
},
["Ofi Mask Goes HAM [DNT]"] = {
1280156,
},
["[DNT] Cancel SAW In Progress Aura"] = {
1280157,
},
["腐蝕碎擊"] = {
1280161,
1280534,
},
["12.0.5 Prop Hunt - Reward Chest - Base"] = {
1280164,
},
["豐盈占兆"] = {
1280165,
},
["彩虹翻滾"] = {
1280170,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell, Large"] = {
1280171,
},
["沙咒"] = {
1280187,
},
["惡意爆發"] = {
1280199,
1322906,
1322910,
},
["抓住她…"] = {
1280190,
},
["祖爾詹 - 動畫後"] = {
1280200,
},
["[Test ] Death Visual"] = {
1280204,
},
["躍步恩典"] = {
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
["開始運輸"] = {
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
["哈拉提名望"] = {
1280328,
},
["奇異點名望"] = {
1280329,
},
["[DNT] Take Incense"] = {
1280334,
},
["偉大的諾姆瑞根路跑傳送門"] = {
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
["神經消音"] = {
1280436,
},
["首領警告 - 重大"] = {
1280439,
},
["首領警告 - 中等"] = {
1280440,
},
["首領警告 - 輕微"] = {
1280441,
},
["[DNT] Charter Complete"] = {
1280446,
},
["地精投射器"] = {
1280615,
},
["[DNT] Grant Kill Credit To Self - Turn in Hen"] = {
1280450,
},
["jktest1a"] = {
1280454,
},
["準備好翻滾"] = {
1280462,
},
["食人妖翻滾"] = {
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
["走私者披風"] = {
1280541,
},
["銀月密探披氅"] = {
1280542,
},
["斥候斗篷"] = {
1280543,
},
["遠行者鑲邊遮布"] = {
1280544,
},
["血淬斗篷"] = {
1280545,
},
["破法者罩氅"] = {
1280546,
},
["拋光武器"] = {
1280547,
},
["聖光先鋒"] = {
1280554,
},
["補給箱子"] = {
1280556,
},
["卑鄙臭柄"] = {
1280560,
},
["臨時建造"] = {
1280562,
},
["[DNT] BCT Lines"] = {
1280567,
},
["[DNT] Cosmetic - Anim Kit"] = {
1280589,
},
["纏根"] = {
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
["地精投影"] = {
1280607,
},
["[DNT] 12.0 - Housing - Endeavors - Available - Steward FX (RPS)"] = {
1280608,
},
["銀日契約戰衣"] = {
1280609,
},
["魔精傳送"] = {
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
["潛水者 - 取消/重置點"] = {
1280630,
},
["準備好爆炸！"] = {
1280640,
},
["地精之力！"] = {
1280642,
1283443,
},
["允許進入"] = {
1280667,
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
["綁架施法者"] = {
1280870,
},
["劇毒傾瀉"] = {
1280871,
1289523,
1289543,
1289553,
1291440,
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
["捕獵者的賭注"] = {
1280905,
},
["溺水鹽沫"] = {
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
["聖光降雨"] = {
1280926,
},
["[DNT] Build! Special Action Highlight"] = {
1280927,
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
["姿態精通"] = {
1280961,
},
["收集結實尖塔"] = {
1280962,
},
["收集優雅尖塔"] = {
1280964,
},
["收集奢華煙囪"] = {
1280965,
},
["收集鐘塔煙囪"] = {
1280966,
},
["收集結實的有翼煙囪"] = {
1280967,
},
["收集華貴煙囪"] = {
1280968,
},
["收集有翼煙囪"] = {
1280969,
},
["收集圓頂屋窗"] = {
1280970,
},
["收集華貴屋窗"] = {
1280971,
},
["收集華貴鳳凰窗戶"] = {
1280972,
},
["收集圓頂鳳凰窗戶"] = {
1280973,
},
["收集素雅入口通道"] = {
1280974,
},
["收集宏偉入口通道"] = {
1280975,
},
["收集優雅入口通道"] = {
1280976,
},
["收集圓頂屋頂"] = {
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
["收集雕刻"] = {
1280978,
1280989,
1280990,
},
["收集刻面屋頂"] = {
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
["收集拱門"] = {
1280981,
1280987,
1280993,
},
["收集層疊屋頂"] = {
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
["收集絲紋窗戶"] = {
1280996,
},
["收集盆栽窗戶"] = {
1280997,
},
["收集有翼窗戶"] = {
1280998,
},
["收集優雅屋窗"] = {
1280999,
},
["收集簡約尖塔"] = {
1281000,
},
["收集刻面尖塔"] = {
1281001,
},
["收集拱形尖塔"] = {
1281002,
},
["收集圓頂鳳凰窗戶 - 紫紅"] = {
1281004,
},
["收集華貴鳳凰窗戶 - 紫紅"] = {
1281005,
},
["收集圓頂鳳凰窗戶 - 濃黑"] = {
1281006,
},
["收集華貴鳳凰窗戶 - 濃黑"] = {
1281007,
},
["收集圓頂鳳凰窗戶 - 翠綠"] = {
1281008,
},
["收集華貴鳳凰窗戶 - 翠綠"] = {
1281009,
},
["收集圓頂鳳凰窗戶 - 海洋"] = {
1281011,
},
["收集華貴鳳凰窗戶 - 海洋"] = {
1281012,
},
["收集圓頂鳳凰窗戶 - 寶藍"] = {
1281014,
},
["收集華貴鳳凰窗戶 - 寶藍"] = {
1281015,
},
["收集華貴屋窗 - 紫紅"] = {
1281016,
},
["收集華貴屋窗 - 濃黑"] = {
1281017,
},
["收集華貴屋窗 - 翠綠"] = {
1281018,
},
["收集華貴屋窗 - 海洋"] = {
1281019,
},
["收集華貴屋窗 - 寶藍"] = {
1281020,
},
["收集拱形尖塔 - 紫紅"] = {
1281021,
},
["收集拱形尖塔 - 濃黑"] = {
1281022,
},
["收集拱形尖塔 - 翠綠"] = {
1281023,
},
["收集拱形尖塔 - 海洋"] = {
1281024,
},
["收集拱形尖塔 - 寶藍"] = {
1281025,
},
["收集優雅屋窗 - 紫紅"] = {
1281027,
},
["收集圓頂屋窗 - 紫紅"] = {
1281028,
},
["收集優雅屋窗 - 濃黑"] = {
1281029,
},
["收集圓頂屋窗 - 濃黑"] = {
1281030,
},
["收集優雅屋窗 - 翠綠"] = {
1281031,
},
["收集圓頂屋窗 - 翠綠"] = {
1281032,
},
["收集優雅屋窗 - 海洋"] = {
1281033,
},
["收集圓頂屋窗 - 海洋"] = {
1281034,
},
["收集優雅屋窗 - 寶藍"] = {
1281035,
},
["收集圓頂屋窗 - 寶藍"] = {
1281036,
},
["收集簡約尖塔 - 紫紅"] = {
1281038,
},
["收集刻面尖塔 - 紫紅"] = {
1281039,
},
["收集結實尖塔 - 紫紅"] = {
1281040,
},
["收集優雅尖塔 - 紫紅"] = {
1281041,
},
["收集簡約尖塔 - 濃黑"] = {
1281042,
},
["收集刻面尖塔 - 濃黑"] = {
1281043,
},
["收集結實尖塔 - 濃黑"] = {
1281044,
},
["收集優雅尖塔 - 濃黑"] = {
1281045,
},
["收集簡約尖塔 - 翠綠"] = {
1281046,
},
["收集刻面尖塔 - 翠綠"] = {
1281047,
},
["收集結實尖塔 - 翠綠"] = {
1281049,
},
["收集優雅尖塔 - 翠綠"] = {
1281050,
},
["收集簡約尖塔 - 海洋"] = {
1281051,
},
["收集刻面尖塔 - 海洋"] = {
1281052,
},
["收集結實尖塔 - 海洋"] = {
1281053,
},
["收集優雅尖塔 - 海洋"] = {
1281054,
},
["收集簡約尖塔 - 寶藍"] = {
1281056,
},
["收集刻面尖塔 - 寶藍"] = {
1281057,
},
["收集結實尖塔 - 寶藍"] = {
1281058,
},
["收集優雅尖塔 - 寶藍"] = {
1281060,
},
["收集優雅入口通道 - 紫紅"] = {
1281112,
},
["收集優雅入口通道 - 濃黑"] = {
1281113,
},
["收集優雅入口通道 - 翠綠"] = {
1281114,
},
["收集優雅入口通道 - 海洋"] = {
1281115,
},
["收集優雅入口通道 - 寶藍"] = {
1281116,
},
["收集宏偉入口通道 - 紫紅"] = {
1281117,
},
["收集宏偉入口通道 - 濃黑"] = {
1281118,
},
["收集宏偉入口通道 - 翠綠"] = {
1281119,
},
["收集宏偉入口通道 - 海洋"] = {
1281120,
},
["收集宏偉入口通道 - 寶藍"] = {
1281121,
},
["收集石頭煙囪 - 肉荳蔻"] = {
1281125,
},
["收集石頭煙囪 - 鏽蝕"] = {
1281126,
},
["收集石頭煙囪 - 海洋"] = {
1281127,
},
["收集石頭煙囪 - 芥末黃"] = {
1281128,
},
["收集石頭煙囪 - 森林"] = {
1281129,
},
["收集廢金屬入口 - 肉豆蔻"] = {
1281130,
},
["收集廢金屬入口 - 鏽蝕"] = {
1281132,
},
["收集廢金屬入口 - 海洋"] = {
1281133,
},
["收集廢金屬入口 - 芥末黃"] = {
1281134,
},
["收集廢金屬入口 - 森林"] = {
1281135,
},
["收集吊橋式入口 - 鏽蝕"] = {
1281136,
},
["收集吊橋式入口 - 肉豆蔻"] = {
1281137,
},
["收集吊橋式入口 - 海洋"] = {
1281138,
},
["收集吊橋式入口 - 芥末黃"] = {
1281139,
},
["收集吊橋式入口 - 森林"] = {
1281140,
},
["收集遮頂入口 - 肉豆蔻"] = {
1281141,
},
["收集遮頂入口 - 鏽蝕"] = {
1281142,
},
["收集遮頂入口 - 海洋"] = {
1281143,
},
["收集遮頂入口 - 芥末黃"] = {
1281144,
},
["收集遮頂入口 - 森林"] = {
1281145,
},
["收集林地"] = {
1281146,
1281149,
1281152,
},
["收集裝飾"] = {
1281147,
1281150,
1281153,
},
["收集石頭"] = {
1281148,
1281151,
1281154,
},
["收集林地煙囪 - 青紫"] = {
1281155,
},
["收集林地煙囪 - 肉豆蔻"] = {
1281156,
},
["收集林地煙囪 - 森林"] = {
1281157,
},
["收集林地煙囪 - 紫紅"] = {
1281158,
},
["收集林地煙囪 - 海洋"] = {
1281159,
},
["收集林地煙囪 - 土黃"] = {
1281160,
},
["收集高古樸煙囪 - 青紫"] = {
1281161,
},
["收集高古樸煙囪 - 肉豆蔻"] = {
1281162,
},
["收集高古樸煙囪 - 森林"] = {
1281163,
},
["收集高古樸煙囪 - 紫紅"] = {
1281164,
},
["收集高古樸煙囪 - 海洋"] = {
1281165,
},
["收集高古樸煙囪 - 土黃"] = {
1281166,
},
["收集粗製煙囪 - 青紫"] = {
1281167,
},
["收集粗製煙囪 - 肉豆蔻"] = {
1281168,
},
["收集粗製煙囪 - 森林"] = {
1281169,
},
["收集粗製煙囪 - 紫紅"] = {
1281170,
},
["收集粗製煙囪 - 海洋"] = {
1281171,
},
["收集粗製煙囪 - 土黃"] = {
1281172,
},
["收集裝飾煙囪 - 青紫"] = {
1281173,
},
["收集裝飾煙囪 - 肉豆蔻"] = {
1281174,
},
["收集裝飾煙囪 - 森林"] = {
1281175,
},
["收集裝飾煙囪 - 紫紅"] = {
1281176,
},
["收集裝飾煙囪 - 海洋"] = {
1281177,
},
["收集裝飾煙囪 - 土黃"] = {
1281179,
},
["收集矮古樸煙囪 - 青紫"] = {
1281180,
},
["收集矮古樸煙囪 - 肉豆蔻"] = {
1281181,
},
["收集矮古樸煙囪 - 森林"] = {
1281182,
},
["收集矮古樸煙囪 - 紫紅"] = {
1281183,
},
["收集矮古樸煙囪 - 海洋"] = {
1281185,
},
["收集矮古樸煙囪 - 土黃"] = {
1281186,
},
["收集林地入口通道 - 青紫"] = {
1281187,
},
["收集林地入口通道 - 肉豆蔻"] = {
1281188,
},
["收集林地入口通道 - 森林"] = {
1281189,
},
["收集林地入口通道 - 土黃"] = {
1281190,
},
["收集林地入口通道 - 紫紅"] = {
1281191,
},
["收集林地入口通道 - 海洋"] = {
1281192,
},
["收集裝飾入口通道 - 青紫"] = {
1281193,
},
["收集裝飾入口通道 - 肉豆蔻"] = {
1281195,
},
["收集裝飾入口通道 - 森林"] = {
1281196,
},
["收集裝飾入口通道 - 土黃"] = {
1281197,
},
["收集裝飾入口通道 - 紫紅"] = {
1281198,
},
["收集裝飾入口通道 - 海洋"] = {
1281199,
},
["收集粗製入口通道 - 青紫"] = {
1281200,
},
["收集粗製入口通道 - 肉豆蔻"] = {
1281201,
},
["收集粗製入口通道 - 森林"] = {
1281202,
},
["收集粗製入口通道 - 土黃"] = {
1281203,
},
["收集粗製入口通道 - 紫紅"] = {
1281204,
},
["收集粗製入口通道 - 海洋"] = {
1281205,
},
["收集林地屋頂"] = {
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
["收集裝飾屋頂"] = {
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
["收集粗製屋頂"] = {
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
["收集林地屋窗 - 青紫"] = {
1281261,
},
["收集林地屋窗 - 肉豆蔻"] = {
1281262,
},
["收集林地屋窗 - 森林"] = {
1281263,
},
["收集林地屋窗 - 土黃"] = {
1281264,
},
["收集林地屋窗 - 紫紅"] = {
1281265,
},
["收集林地屋窗 - 海洋"] = {
1281266,
},
["收集古樸屋窗"] = {
1281267,
},
["收集裝飾屋窗 - 青紫"] = {
1281268,
},
["收集裝飾屋窗 - 肉豆蔻"] = {
1281269,
},
["收集裝飾屋窗 - 森林"] = {
1281270,
},
["收集裝飾屋窗 - 土黃"] = {
1281271,
},
["收集裝飾屋窗 - 紫紅"] = {
1281272,
},
["收集裝飾屋窗 - 海洋"] = {
1281273,
},
["收集林地塔樓 - 青紫"] = {
1281274,
},
["收集林地塔樓 - 肉豆蔻"] = {
1281275,
},
["收集林地塔樓 - 森林"] = {
1281276,
},
["收集林地塔樓 - 土黃"] = {
1281277,
},
["收集林地塔樓 - 紫紅"] = {
1281278,
},
["收集林地塔樓 - 海洋"] = {
1281279,
},
["收集裝飾木頭塔樓 - 青紫"] = {
1281280,
},
["收集裝飾木頭塔樓 - 肉豆蔻"] = {
1281281,
},
["收集裝飾木頭塔樓 - 森林"] = {
1281282,
},
["收集裝飾木頭塔樓 - 土黃"] = {
1281283,
},
["收集裝飾木頭塔樓 - 紫紅"] = {
1281284,
},
["收集裝飾木頭塔樓 - 海洋"] = {
1281285,
},
["收集粗製石頭塔樓 - 青紫"] = {
1281286,
},
["收集粗製石頭塔樓 - 肉豆蔻"] = {
1281287,
},
["收集粗製石頭塔樓 - 森林"] = {
1281288,
},
["收集粗製石頭塔樓 - 土黃"] = {
1281289,
},
["收集粗製石頭塔樓 - 紫紅"] = {
1281290,
},
["收集粗製石頭塔樓 - 海洋"] = {
1281291,
},
["收集粗製木頭塔樓 - 青紫"] = {
1281292,
},
["收集粗製木頭塔樓 - 肉豆蔻"] = {
1281293,
},
["收集粗製木頭塔樓 - 森林"] = {
1281294,
},
["收集粗製木頭塔樓 - 土黃"] = {
1281295,
},
["收集粗製木頭塔樓 - 紫紅"] = {
1281296,
},
["收集粗製木頭塔樓 - 海洋"] = {
1281297,
},
["收集裝飾石頭塔樓 - 青紫"] = {
1281298,
},
["收集裝飾石頭塔樓 - 肉豆蔻"] = {
1281299,
},
["納羅拉克的低吼"] = {
1281300,
},
["收集裝飾石頭塔樓 - 森林"] = {
1281301,
},
["收集裝飾石頭塔樓 - 土黃"] = {
1281302,
},
["收集裝飾石頭塔樓 - 紫紅"] = {
1281303,
},
["收集裝飾石頭塔樓 - 海洋"] = {
1281304,
},
["收集林地窗戶"] = {
1281305,
},
["收集古樸窗戶"] = {
1281306,
},
["收集拱形窗戶"] = {
1281307,
},
["收集花格窗戶"] = {
1281308,
},
["收集裝飾窗戶"] = {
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
["召喚皮紙"] = {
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
["惡魔主宰"] = {
1281364,
1281365,
},
["[DNT] Tree B - Present Marker"] = {
1281370,
},
["隱沒虛無"] = {
1281371,
1281375,
1287837,
},
["汲取虛無"] = {
1281379,
},
["Wave Event Convo C [DNT]"] = {
1281384,
},
["Wave Event Convo F [DNT]"] = {
1281385,
},
["首領擊殺RP事件"] = {
1281387,
},
["[DNT] Blue Armor"] = {
1281395,
},
["古代聖物"] = {
1281397,
1281398,
},
["TESTING VFX [DNT]"] = {
1281400,
},
["至暗之夜賽季前夕探究"] = {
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
["晦影之鋒"] = {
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
["造型部件"] = {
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
["緊急護盾"] = {
1281506,
},
["保衛者之怒"] = {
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
["[DNT] Give Ability - Command Lynx - Aura"] = {
1281514,
},
["指揮山貓"] = {
1281515,
},
["湮滅衝刺"] = {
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
["虛光雙戒"] = {
1281574,
1281580,
},
["毒蛇殺手"] = {
1281600,
},
["快速俯衝"] = {
1281602,
},
["[DNT]On Enter Combat Jump Charge"] = {
1281654,
},
["差點解決她"] = {
1281658,
},
["幫助奴特"] = {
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
["附魔銀月城水晶"] = {
1281676,
},
["銀月城補給木箱"] = {
1281677,
},
["附魔薩拉斯燈籠"] = {
1281678,
},
["附魔薩拉斯秘典"] = {
1281679,
},
["附魔文具組"] = {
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
["滋補"] = {
1281690,
},
["賈納雷的吐息"] = {
1286857,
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
["飛靈傳送門"] = {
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
["<DNT> Fog Turned On"] = {
1281726,
},
["[DNT] Periodic Test Spell"] = {
1281746,
},
["觀測之地"] = {
1281747,
},
["12.1 Delves - TwilightsBlade02 - V04 - Snake: Feign Death"] = {
1281752,
},
["[DNT] Mass Flower Sparkles"] = {
1281768,
},
["勤學者補給包"] = {
1281792,
},
["洶湧暴風"] = {
1281841,
},
["小型猛擊狂亂目標"] = {
1281850,
},
["星象館"] = {
1281855,
},
["[DNT] Cancel All Convos + Cancel ALO TLS"] = {
1281877,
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
["劇毒軟泥怪"] = {
1281911,
},
["頑強之風"] = {
1281919,
},
["烏拉特克解毒劑A"] = {
1281936,
},
["烏拉特克解毒劑B"] = {
1281938,
},
["烏拉特克解毒劑C"] = {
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
["被提醒"] = {
1281998,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - onSpawn"] = {
1282003,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - Exit"] = {
1282015,
},
["召喚長椅"] = {
1282100,
},
["召喚新增06"] = {
1282025,
1282026,
},
["[DNT] Mask VFX"] = {
1282030,
},
["Flag Tracker [DNT]"] = {
1282033,
},
["瓦拉西斯"] = {
1282041,
},
["墮落之王薩哈達爾"] = {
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
["烏拉特克凝視"] = {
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
["家傳花蜜"] = {
1282111,
},
["適應感染"] = {
1282159,
1282184,
},
["阿塔烏特克烈焰"] = {
1282118,
1308806,
},
["[dnt] Quest Item Usable"] = {
1282121,
},
["絕望之躍"] = {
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
["綻放爆發"] = {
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
["虛無天啟"] = {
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
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Subtract Minute"] = {
1282205,
},
["哈拉尼語"] = {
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
["刺中！"] = {
1282228,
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
["二段切割"] = {
1282271,
1282417,
},
["12.1 Delves - Mixed01 - V04 - Envenomed Denizen: Turn Evil"] = {
1282273,
},
["[DNT] Backup Tomb Time"] = {
1282277,
},
["毒液之牙"] = {
1282281,
1282283,
1282287,
},
["抓住獵物"] = {
1282285,
},
["不穩定的劇毒"] = {
1282419,
1292156,
1292157,
1292287,
1292289,
1292576,
1310005,
},
["光綻泛濫"] = {
1282296,
},
["[DNT] No Tokka"] = {
1282297,
},
["歐菲的閃電魔寵"] = {
1282299,
},
["召喚歐菲的閃電魔寵"] = {
1282310,
},
["阿塔烏特克天雷"] = {
1282313,
1308975,
},
["[DNT] Cosmetic - Light Explosion Self"] = {
1282341,
},
["Cosmetic - TRIBUTE - Chris Burnett - Hold Magnifying Glass [DNT]"] = {
1282342,
},
["哨兵支援"] = {
1282344,
},
["[DNT] Charter Quest Relaunch"] = {
1282349,
},
["無情氣漩"] = {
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
["投擲蜂巢"] = {
1282388,
},
["Scenario Transition - Apply [DNT]"] = {
1282391,
},
["Scenario Transition - Cancel [DNT]"] = {
1282392,
},
["聚合毒液"] = {
1282403,
1299781,
},
["滲血"] = {
1282427,
1282480,
1282499,
},
["藍光"] = {
1282436,
},
["製造滿溢的法力容器"] = {
1282438,
1283540,
1289848,
},
["[DNT] Event Bonus - Random Event Triggered"] = {
1282443,
1282445,
1282446,
},
["聖光眩暈"] = {
1282462,
},
["AI Brains - Talk, Question, Yes, No [STANDING] - Pt 01 - Breakable [DNT]"] = {
1282472,
},
["[dnt] Idago Freed Sound"] = {
1282479,
},
["盤蛇祭壇之牙"] = {
1282487,
1282500,
1282526,
1283242,
1289895,
1306584,
1306586,
},
["堅毅恩澤"] = {
1282488,
1282490,
},
["矯捷恩澤"] = {
1282491,
1282492,
},
["富饒恩澤"] = {
1282493,
1282494,
1286184,
1286218,
},
["榮耀恩澤"] = {
1282496,
1282497,
},
["[DND] Throne - Enter - Summon Clone"] = {
1282514,
},
["雙牙毒素"] = {
1282520,
},
["[DNT] Restored Coffer Key"] = {
1282521,
1282530,
},
["取消隱形"] = {
1282524,
},
["Advert（DNT）"] = {
1282577,
},
["鬼魂自殺"] = {
1282578,
},
["以工程學製作冰寒衝擊槍"] = {
1282583,
},
["[DNT] Cosmetic - Holy Meditation"] = {
1282584,
},
["丟下衝擊槍"] = {
1282586,
},
["錯亂之泉"] = {
1282613,
1282673,
},
["召喚背袋"] = {
1282592,
},
["[DNT] Loot Summon to Threat List"] = {
1282594,
},
["催化膽汁"] = {
1282874,
1282931,
},
["干擾法力"] = {
1282604,
},
["被佔用"] = {
1282608,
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
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell, Large, Low"] = {
1282637,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell, Low"] = {
1282640,
},
["[DNT] Alayshen Read Idle"] = {
1282641,
},
["污化地面"] = {
1282643,
},
["[DNT] Backup"] = {
1282644,
},
["[DNT] Cosmetic - Holy Scroll v2"] = {
1282645,
},
["[DNT] Cosmetic - Holyfire Hand"] = {
1282652,
1312031,
},
["直射"] = {
1282658,
},
["12.0.1_[TAZ] Play Bartender Cameo Timeline Scene (DNT)"] = {
1282669,
},
["受雇中"] = {
1282696,
},
["巡邏"] = {
1282714,
},
["污染屍體"] = {
1282739,
},
["[DNT] Encounter - Despawn unit if no active encounter"] = {
1282772,
},
["卓越虛無之核"] = {
1282778,
},
["卓越虛無鍛造"] = {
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
["納羅拉克之選"] = {
1282836,
},
["[DNT] Jump to Surface - LOS Check"] = {
1282838,
1282840,
},
["格拉爾的涉靴"] = {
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
["地脈爆發"] = {
1282880,
},
["時尚大考驗情境"] = {
1282881,
},
["裝備時尚大考驗塑形服裝"] = {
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
["坐下 + 釣魚"] = {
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
["[DNT] - BETA - Flag Unlock Content Scaling"] = {
1282922,
},
["[DNT] Talking Head: ZA Scenario C3 S3"] = {
1282923,
},
["大門標記"] = {
1282928,
1291124,
1291125,
1291126,
},
["風暴魂泉"] = {
1282932,
1282934,
1282942,
1282963,
},
["[DNT] Ambush Alert"] = {
1282933,
},
["冰刃亂舞"] = {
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
["連環弱點"] = {
1282944,
},
["英雄的寶箱"] = {
1282946,
},
["大門開啟者"] = {
1282952,
1282958,
1291127,
1291128,
1291129,
},
["守門者"] = {
1282959,
},
["大門檢查"] = {
1282960,
1282961,
1282962,
},
["風暴散落球體"] = {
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
["獲取最多祭品"] = {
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
["碎脈天空"] = {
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
["司佐拉"] = {
1283077,
},
["突變怪物"] = {
1283090,
},
["[DNT] Consumptor Summon On Matrean - Periodic Aura"] = {
1283091,
},
["突變再生"] = {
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
["劇毒之握"] = {
1283131,
},
["浸透湧流"] = {
1283149,
},
["合成卓越虛無裂片"] = {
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
["召喚蟲網法師"] = {
1283246,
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
["攻擊這傢伙"] = {
1283282,
},
["靈魂聚合"] = {
1283291,
1283292,
1283294,
1283302,
1283309,
},
["狂怒之潮"] = {
1283296,
1299530,
},
["漸弱的艾恩之塵結界"] = {
1283314,
},
["控制聖壇"] = {
1283317,
},
["聖光枯竭"] = {
1283367,
},
["Subduer Cleanup [DNT]"] = {
1283369,
},
["祝福光之裂片"] = {
1283378,
},
["聖物超載"] = {
1283381,
},
["[DNT] Gate Visual"] = {
1283383,
1283384,
},
["[DNT] Gather Zapgut Glands"] = {
1283388,
},
["嘔出法力"] = {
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
["移動到此處"] = {
1283417,
},
["至暗之夜終局內容"] = {
1283431,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro Taxi: Convo"] = {
1283438,
},
["終局內容快顯"] = {
1283440,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro Taxi: Go T3 Patrol"] = {
1283450,
},
["[DNT] Ping Stray for Flee"] = {
1283452,
},
["地精跑者"] = {
1283453,
1283454,
},
["[DNT] Flying Ethereal Ping"] = {
1283456,
},
["做得好！"] = {
1283458,
},
["沐浴艾恩之塵"] = {
1283468,
},
["艾恩之塵結界"] = {
1283469,
},
["[dnt] Channel: Anguish Beam to Target (reversed)"] = {
1283472,
},
["信念熄滅"] = {
1283473,
},
["[DNT] Clone Stray"] = {
1283516,
},
["[DNT] Stray Befriended"] = {
1283518,
},
["奧核小艇"] = {
1283519,
},
["摸摸流浪動物"] = {
1283524,
},
["地雷陣"] = {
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
["奧核回饋"] = {
1283538,
},
["奧核屏障"] = {
1283539,
1283543,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Victory"] = {
1283548,
},
["引導幼犬"] = {
1283549,
1283550,
1310790,
1310791,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman A: Summon"] = {
1283551,
},
["潛入！"] = {
1283556,
},
["攜帶異類「材料」。"] = {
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
["最愛的玩具"] = {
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
["卓越空無錘"] = {
1283706,
1283779,
},
["[DNT] Poison Missile Cosmetic"] = {
1283714,
},
["水豚潰擊"] = {
1283722,
},
["確認流浪動物"] = {
1283724,
},
["Portal [DNT]"] = {
1283728,
},
["傳送至阿斯塔樂會堂。"] = {
1283730,
},
["捉迷藏陷阱選擇：虛無之球"] = {
1283748,
},
["[DNT] Ping Stray for Follow"] = {
1283752,
},
["勝利增益"] = {
1283753,
},
["勝利代價"] = {
1283754,
},
["捉迷藏陷阱選擇：流沙陷阱"] = {
1283759,
},
["捉迷藏陷阱選擇：煙霧與鏡面"] = {
1283760,
},
["捉迷藏陷阱選擇：鳴禽"] = {
1283762,
},
["[dnt] Health reduction no regen"] = {
1283764,
},
["[DNT] Script-Spawned Creature Monitor"] = {
1283766,
},
["未解鎖"] = {
1283778,
},
["轉化飢餓湮滅元素"] = {
1283781,
},
["12.0.5 Prop Hunt - Reward Chest - No Reward"] = {
1283789,
},
["河豚肺氣泡"] = {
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
["牽幼犬"] = {
1283819,
1287395,
},
["[DNT] Ping Leasher"] = {
1283820,
},
["重置檢查"] = {
1283824,
1283827,
},
["[DNT] Player Cred for Poop Pickup"] = {
1283826,
},
["磨斧者"] = {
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
["點心站準備就緒"] = {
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
["興奮的土元素週期性效果"] = {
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
["建立格線"] = {
1283886,
},
["[DNT] Aura Never Secret Test Spell"] = {
1283888,
},
["法師格線 - 壁飾"] = {
1283890,
},
["特大岩石"] = {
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
["死敵入侵"] = {
1283918,
},
["使用飯店後門（DNT）"] = {
1283927,
},
["[DNT] Accept Treats"] = {
1283931,
},
["聚合魔法"] = {
1283942,
},
["淨化加速"] = {
1283944,
},
["生命豐足"] = {
1283946,
},
["迅速魔法"] = {
1283947,
},
["快馬加鞭"] = {
1283948,
},
["儀式韌性"] = {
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
["儀式能量"] = {
1283983,
},
["吞噬之眾首領"] = {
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
["攜帶籃子"] = {
1284028,
},
["纏魂之井"] = {
1284032,
1285620,
1285623,
1300735,
},
["纏魂儀式"] = {
1284033,
1288780,
1290407,
},
["解纏憤怒"] = {
1284034,
},
["傳送至奧達曼"] = {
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
["輻射波"] = {
1284059,
},
["[DNT] Push Loot: Zapgut Gland - Dummy Missile"] = {
1284065,
},
["不諧分身"] = {
1284081,
1284082,
},
["[DNT] Alliance Pup Guardian"] = {
1284088,
},
["帶幼犬散步"] = {
1284089,
1284100,
1291661,
1306222,
1306223,
},
["Mount Fix Up (DNT)"] = {
1284090,
},
["束縛星雲"] = {
1284101,
1284104,
1284105,
1284106,
},
["[DNT] Horde Pup Guardian"] = {
1284099,
},
["附身彈幕"] = {
1284103,
1292055,
1306988,
},
["空洞打擊"] = {
1284110,
},
["輕微空洞"] = {
1284120,
},
["嚴重空洞"] = {
1284121,
},
["極度嚴重空洞"] = {
1284122,
},
["觸鬚之握"] = {
1284130,
},
["緩慢成長"] = {
1284131,
},
["乾燥屍體"] = {
1284132,
},
["祛毒"] = {
1284133,
},
["交出卷軸"] = {
1284134,
},
["恩澤干擾"] = {
1284137,
},
["增益調換"] = {
1284138,
},
["極度防護"] = {
1284139,
},
["儀式機變"] = {
1284141,
},
["監視之下"] = {
1284144,
},
["一般戰鬥"] = {
1284145,
},
["安分守己"] = {
1284146,
},
["危險移除"] = {
1284147,
},
["逆轉魔法"] = {
1284152,
},
["旌旗平衡"] = {
1284153,
},
["擾亂軍心"] = {
1284154,
},
["儀式威能"] = {
1284155,
},
["理智感知"] = {
1284160,
},
["低壓制魔法"] = {
1284163,
},
["[DNT] Interstitial 02 - Complete"] = {
1284170,
},
["魔法間隙"] = {
1284171,
},
["額外危險"] = {
1284172,
},
["降低危險"] = {
1284173,
},
["寶藏探究"] = {
1284174,
},
["寶藏之威"] = {
1284175,
},
["[DNT] Arm Clue"] = {
1284184,
},
["[DNT] Collar Clue"] = {
1284185,
},
["鬼魂現身"] = {
1284186,
},
["光環：可以點擊鱗片"] = {
1284187,
},
["光環：可以點擊內臟"] = {
1284188,
},
["光環：可以點擊珍珠"] = {
1284189,
},
["刺鼻混合物"] = {
1284190,
},
["活體毒液"] = {
1284207,
1284430,
1284431,
1284432,
1284445,
1284446,
1284455,
1291368,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron 3: Throw Ingredient"] = {
1284218,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron 5: Throw Ingredient"] = {
1284219,
},
["深淵之力的祝福"] = {
1284220,
},
["[DNT] Flag Havoc Tracking Event"] = {
1284233,
},
["毒液凝結"] = {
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
["投入火中"] = {
1284304,
},
["加入材料"] = {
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
["安置蛋"] = {
1284378,
},
["幼體"] = {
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
["毒素之滴"] = {
1284441,
1284443,
1284444,
1284447,
1284449,
1285799,
},
["強化猛擊"] = {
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
["荒疫之血"] = {
1284484,
},
["接受星雲虛無之核教學"] = {
1284478,
},
["血毒注射"] = {
1284487,
},
["酸蝕印記"] = {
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
["攜帶劇毒黏液"] = {
1284546,
},
["投擲劇毒黏液"] = {
1284553,
},
["[DNT] Cancel Sniffenseeker Guardian"] = {
1284555,
},
["有毒蒸汽"] = {
1284563,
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
["幼蟲死亡"] = {
1284572,
},
["[DNT] Cancel Vehicle Auras"] = {
1284581,
},
["持續出血"] = {
1284586,
},
["攜帶靈魂之甕"] = {
1284587,
},
["硫酸恆定"] = {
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
["投擲靈魂之甕"] = {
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
["浸血"] = {
1284613,
},
["攜帶石化的蛋"] = {
1284624,
},
["投擲石化的蛋"] = {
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
["黃金灰燼災變"] = {
1284656,
},
["Bloodsoaked FX"] = {
1284653,
},
["石化的蛋"] = {
1284654,
},
["投擲卵"] = {
1284661,
},
["魔寵之死"] = {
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
["彈跳法力炸彈"] = {
1284714,
1284718,
},
["法力池"] = {
1284715,
},
["精湛佯攻"] = {
1284726,
1284730,
},
["鮮血能量"] = {
1284727,
},
["毒液能量"] = {
1284728,
},
["硫酸能量"] = {
1284729,
1285190,
},
["不穩定的導引裝置"] = {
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
["複誦法術"] = {
1284779,
},
["引燃爆發"] = {
1284815,
},
["[DNT]Route Messaging"] = {
1284820,
1284821,
1284990,
},
["終結矩陣"] = {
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
["送走失的貓回家"] = {
1284979,
},
["[DNT] Cancel Conversations"] = {
1284982,
},
["爆發昏迷觸發"] = {
1284991,
},
["+20點至暗之夜釣魚"] = {
1284998,
},
["Endeavor Vendor [DNT]"] = {
1285005,
},
["[DNT] Collect lost animals"] = {
1285006,
},
["釋放靈魂之球"] = {
1285012,
1285597,
1285902,
1285946,
1291526,
1291527,
},
["開始珍娜"] = {
1285045,
1285046,
1285048,
1285049,
},
["召喚靈異飛行"] = {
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
["腐沼孢子之心"] = {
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
["水域危害"] = {
1285145,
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
["郵政加速"] = {
1285160,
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
["送走失的迅猛龍回家"] = {
1285373,
},
["[DNT] Gathering Credit"] = {
1285382,
},
["初始惡魔獵人"] = {
1285383,
},
["[DNT] Movement Test"] = {
1285391,
},
["多曼納爾幻幕"] = {
1285392,
},
["[DNT] Smash Target Warning"] = {
1285399,
},
["破壞幻幕"] = {
1285401,
1285404,
1297522,
},
["多曼納爾洞察"] = {
1285403,
},
["打扁"] = {
1285405,
1285909,
1293730,
},
["[DNT] Smash - Near Hit"] = {
1285406,
1293729,
},
["虛無佔領"] = {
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
["凍結一切"] = {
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
["宇宙流瀑"] = {
1285580,
},
["虛無項圈"] = {
1285496,
},
["On Public Scenario 01 (DNT)"] = {
1285502,
},
["[DNT] Ramp Boost - Air Control"] = {
1285568,
},
["高危步調"] = {
1285571,
},
["全速狂奔"] = {
1285572,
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
["[DNT] Speed Boost Charge"] = {
1285601,
},
["Faction Override - Horde to Alliance (DNT)"] = {
1285603,
},
["[DNT] Teleport to Base at End of Lorewalk"] = {
1285608,
},
["返回形態"] = {
1285609,
1285611,
1315104,
1315106,
},
["奧核之尖"] = {
1285621,
},
["跳躍至地面"] = {
1285628,
},
["強化努力"] = {
1285629,
},
["[DNT] Tick - Spawn Idle"] = {
1285632,
},
["[DNT]Show Icons On Map"] = {
1285638,
},
["恐懼進軍"] = {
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
["護送小水豚"] = {
1285642,
},
["Play StayAwhile AKW - 2 [DNT]"] = {
1285648,
},
["Play StayAwhile AKW - 1 [DNT]"] = {
1285649,
},
["可疑晃動的袋子"] = {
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
["開始提爾"] = {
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
["強化奔跑"] = {
1285669,
1285686,
},
["躲在袋子中！"] = {
1285671,
},
["取消躲在袋子中！"] = {
1285673,
},
["纏魂點燃"] = {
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
["[DNT] Siphoid Idle"] = {
1285694,
},
["璀璨瑟銀"] = {
1285705,
},
["[DNT] Ethereal Trail Aura"] = {
1285706,
},
["終點線"] = {
1285729,
},
["[DNT] Whirlwind Hazard"] = {
1285730,
1285731,
},
["凜風大漩渦"] = {
1301549,
1309058,
},
["飢饞猛撲"] = {
1285744,
1285746,
1285791,
},
["滑行逃脫"] = {
1285752,
1285759,
},
["滑行逃脫衝擊"] = {
1285753,
1285760,
},
["毒蛇逃跑中！"] = {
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
["取消繽趣相機"] = {
1285768,
},
["12.1 Ulatek -  Campaign - Ch 1 - Cosmetic - Poison Beam Channel (RRN)"] = {
1285803,
},
["清理玩具"] = {
1285809,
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
["恐懼化身"] = {
1285840,
1285842,
1285844,
1285846,
1290316,
1308729,
},
["無懈可擊"] = {
1285847,
},
["[DNT] Race Start"] = {
1285880,
1285881,
1293777,
1293779,
1293795,
},
["結束競速"] = {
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
["返回賽道上！"] = {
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
["Fixate Trigger"] = {
1285906,
},
["人像構圖模式"] = {
1285910,
},
["恐慌凝視"] = {
1285911,
1286178,
1298229,
1309403,
1310745,
1311682,
1311976,
1312635,
1312854,
},
["方形構圖模式"] = {
1285913,
},
["[DNT] Course Boundary 01"] = {
1285916,
},
["12.0.1 Devourer - Q07 - Override Name (SMART) [DNT]"] = {
1285917,
},
["開始泰坦"] = {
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
["腐蝕高漲"] = {
1285985,
},
["毒藥飛彈"] = {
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
["完美梵陀符文"] = {
1286013,
},
["完美書狀"] = {
1286014,
},
["完美研磨"] = {
1286015,
},
["完美墨水"] = {
1286016,
},
["完美合約"] = {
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
["傳送：托達戈爾或故事漫遊基地"] = {
1286061,
},
["屏障目標 - 只有聲音"] = {
1286064,
},
["[DNT]Visual Improvement Aura"] = {
1286068,
},
["[DNT] Teleport to Uldaman"] = {
1286069,
},
["顯示小工具"] = {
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
["變更長寬比"] = {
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
["狂亂凋零"] = {
1286161,
1286168,
},
["化為石頭！"] = {
1286180,
},
["Generator - Aqir Larva - Mature into Drone"] = {
1286191,
},
["Generator - Aqir Egg - Summon Larva - Larva Aura"] = {
1286193,
1286235,
},
["化為石頭2！"] = {
1286198,
},
["Generator - Aqir Larva - Mature into Scarab"] = {
1286202,
},
["圓圈"] = {
1286217,
1287263,
1288208,
},
["進入控制"] = {
1286228,
},
["虛無鐐銬"] = {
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
["鬼魂偵測觸發"] = {
1286269,
},
["[DNT] Cosmetic battle roar"] = {
1286270,
},
["復仇追獵"] = {
1286272,
1286274,
},
["[DNT] Cam Shake"] = {
1286302,
},
["Cosmetic - On Fire - 3 seconds current target [DNT]"] = {
1286307,
},
["[DNT] Medium Event Selector"] = {
1286313,
},
["消散延遲與傳送"] = {
1286314,
},
["鐐銬法杖"] = {
1286315,
},
["攜帶鐐銬法杖"] = {
1286317,
1287067,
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
["退出倒數"] = {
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
["血紅反應"] = {
1286355,
1291547,
},
["攜帶毒液法杖"] = {
1286359,
1286364,
},
["毒液法杖"] = {
1286360,
},
["[DNT]  Fire + Blood Active Aura"] = {
1286365,
},
["燃燒反應"] = {
1286368,
},
["邪惡之滴"] = {
1286369,
1286775,
1294652,
},
["事件完成"] = {
1286378,
},
["[DNT] Shadow Fountain Pool"] = {
1286384,
},
["存取文庫"] = {
1286385,
1286387,
1292074,
},
["最近剛受過治療"] = {
1286395,
1286401,
},
["恐懼慟哭"] = {
1308011,
},
["Cosmic Void Poof [DNT]"] = {
1286405,
},
["閃躲閃電"] = {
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
["閃電舞者"] = {
1286434,
},
["靈魂奸笑"] = {
1286449,
1286498,
1310751,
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
["頑強勝利祝福"] = {
1286499,
},
["惡意纏魂者"] = {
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
["[DNT] Fake You Guardian"] = {
1286564,
},
["[DNT] Fake You Guardian Aura - Alliance"] = {
1286567,
},
["裂隙開綻"] = {
1286572,
},
["[DNT] Serpent-Caller Cosmetic"] = {
1286579,
},
["Toast Complete (DNT)"] = {
1286581,
1288515,
},
["一袋精兵迷霧紋章"] = {
1296002,
},
["亞基之怒"] = {
1286619,
},
["分裂凝塊"] = {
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
["洽布斯"] = {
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
["說書人借來的力量"] = {
1286663,
},
["附身結束"] = {
1286662,
1307883,
},
["幻象幣"] = {
1286664,
},
["傳送至西側大門外側"] = {
1286676,
},
["傳送至西側大門內側"] = {
1286678,
},
["[DNT] Spirit Flame Dunk"] = {
1286679,
1289315,
},
["靈魂復甦"] = {
1286681,
1289369,
},
["[DNT] Add to Major01"] = {
1286684,
},
["收集魚群"] = {
1286691,
1286697,
1286698,
},
["Broken Amani Urn - Treasure Tracking"] = {
1286695,
},
["深淵釣手釣魚"] = {
1286703,
1286820,
1293613,
1293615,
1293618,
},
["深淵水泡"] = {
1289603,
},
["召喚深淵水泡"] = {
1286705,
},
["On Boss Finale Scenario 01 (DNT)"] = {
1286707,
},
["毒性圈套"] = {
1286728,
1286731,
},
["A Tarnished Amani Glaive - Quest Tracking"] = {
1286732,
},
["獻祭標記"] = {
1286734,
1291027,
1291030,
1291031,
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
["艾爾加隆"] = {
1286758,
1291177,
},
["[DNT] Summon Spirit Flame - Summon"] = {
1286759,
},
["[DNT] Spirit Flame - Summoned"] = {
1286761,
},
["秘法灌注儀式"] = {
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
["護送補給貨車"] = {
1286783,
},
["寒顫之織"] = {
1286794,
1286843,
},
["[DNT] Spirit Flame - Bonfire Complete Aura"] = {
1286798,
},
["[DNT] Necromantic Blight Aura"] = {
1286821,
},
["收集深淵水泡"] = {
1286822,
},
["群體伏擊"] = {
1286825,
},
["取消浮標"] = {
1286826,
1293619,
},
["指示釣魚泡泡 - 消除"] = {
1286830,
},
["Jaktu's Cursed Blade - Quest Tracking"] = {
1286836,
},
["墓縛"] = {
1286837,
1286840,
},
["[DNT] Fire Dunk"] = {
1286844,
1286845,
},
["嚴寒蟲害"] = {
1286853,
1286861,
1286888,
1286891,
},
["[DNT] Fire Dissolve + transform invis stalker"] = {
1286848,
},
["爆炸死屍毒蛇"] = {
1286849,
},
["[DNT] Score - Fish Points V2"] = {
1286862,
},
["隊伍輪廓"] = {
1286865,
},
["補給貨車受到威脅。"] = {
1286870,
},
["賈克圖大笑 - 事件"] = {
1286879,
},
["Cast Feign Death (Poison FX)"] = {
1286882,
},
["幽暗炸彈"] = {
1286901,
1310881,
},
["暮光迷霧"] = {
1286912,
},
["Boss Finale Toast Complete (DNT)"] = {
1286920,
},
["冰縛烈焰"] = {
1286921,
1292795,
1294562,
},
["Transfer into Scenario (DNT)"] = {
1286939,
1298359,
},
["Transfer back to Overworld (DNT)"] = {
1286941,
},
["釣手爪鉤"] = {
1286943,
},
["雷雪"] = {
1286948,
},
["孢子浮標"] = {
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
["妖術之王印記"] = {
1286971,
},
["Loa Trinket - Quest Tracking"] = {
1286976,
},
["School of Fish - Visual"] = {
1286981,
},
["修復補給品"] = {
1286983,
1287019,
1288212,
},
["魚叉繩索 - 跳躍衝鋒"] = {
1286995,
1293633,
},
["[DNT] Remove Item - Loa Trinket"] = {
1287016,
},
["毒潮"] = {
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
["潛伏的教徒"] = {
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
["放置鐐銬法杖"] = {
1287061,
1287062,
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
["羅亞的恩賜"] = {
1287070,
},
["額外防護。"] = {
1287079,
},
["Forgotten Mask - Quest Tracking"] = {
1287084,
},
["木衛"] = {
1287085,
1287101,
},
["Cracked Skull - Quest Tracking"] = {
1287092,
},
["[DNT] Damaged Loa Trinket - Quest Tracking"] = {
1287097,
},
["攜帶毒蛇法杖"] = {
1287098,
1287163,
},
["元素屏障"] = {
1287117,
},
["補充生命"] = {
1287119,
},
["[DNT] Shadow Fountain Pool area trigger"] = {
1287144,
},
["幽暗反應"] = {
1287145,
1287146,
},
["迴旋寒冰"] = {
1287148,
1294073,
1294074,
},
["強力儀式"] = {
1287153,
},
["[DNT] Banners of Might - Reduce Stack"] = {
1287154,
1288084,
},
["扯出電線"] = {
1287159,
1288140,
},
["[DNT] Snake Shoulders"] = {
1287164,
},
["破損的電線"] = {
1287166,
1288139,
},
["[DNT] Speak to Dying Warrior"] = {
1287167,
},
["梅德嘉之心"] = {
1287170,
},
["[DNT] Speak to Vengeful Spirit"] = {
1287179,
1289526,
},
["[DNT] Frost Grub Spawn Aura"] = {
1287188,
},
["毒蛇復原"] = {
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
["劇毒噴落"] = {
1287195,
1287223,
},
["[DNT] Enrage"] = {
1287197,
1287212,
},
["荒疫劇毒"] = {
1287200,
1287222,
},
["[DNT] Speak to Scout"] = {
1287202,
},
["標記餘燼"] = {
1287209,
1289240,
1289252,
},
["[DNT] Riding Yak - Summon 2"] = {
1287214,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Visual (Purple)"] = {
1287237,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump (Purple)"] = {
1287238,
},
["幽魂之纏"] = {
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
["鐐銬聖壇"] = {
1287269,
},
["囓咬抽取"] = {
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
["附身祖爾詹"] = {
1287284,
1287290,
1287673,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso"] = {
1287292,
},
["劇毒突進"] = {
1287312,
1287314,
1287316,
1287320,
},
["冰霜裂縫"] = {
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
["呼吸補充"] = {
1287404,
1287408,
},
["呼吸量表 - 提高30點"] = {
1287405,
},
["[DNT] Breath Refill B"] = {
1287406,
},
["[DNT] Breath Refill C"] = {
1287407,
},
["預載訓練"] = {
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
["虛無之觸球體"] = {
1287425,
},
["屏障B2怪物"] = {
1287429,
1287442,
},
["爆裂虛無"] = {
1287451,
},
["Supply Wagon Destination - Circle + Arrow [DNT]"] = {
1287473,
},
["[DNT] Summon Soulcoiler Soul - Missile"] = {
1287481,
},
["[DNT] Summon Soulcoiler Soul - Summon"] = {
1287482,
},
["靈魂殲滅"] = {
1287486,
},
["Ping Soulcoiler Soul [DNT]"] = {
1287487,
},
["[DNT] Cancel Client Scene Aura"] = {
1287494,
},
["[DNT] Destroying"] = {
1287501,
},
["踐踏蛋"] = {
1287505,
},
["製造誘餌"] = {
1287507,
},
["send event (DNT)"] = {
1287510,
1287712,
},
["Spawn Feather [DNT]"] = {
1287532,
},
["墓縛進擊"] = {
1287558,
1288792,
},
["[DNT] Create Orange Swamp Leech"] = {
1287538,
},
["造型 - 虛無爆炸自己"] = {
1287554,
},
["滯留符文"] = {
1287555,
},
["Destroy Repair Supplies Items [DNT]"] = {
1287556,
},
["孵化呼喚"] = {
1287563,
1287567,
1287577,
},
["秘法殘像"] = {
1287566,
1287658,
1287694,
},
["破除附身"] = {
1287572,
1287580,
},
["[DNT] Abandon Q3"] = {
1287589,
},
["[DNT] Abandon Q2"] = {
1287590,
},
["伸縮反彈"] = {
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
["遺失的儀式長矛"] = {
1287611,
1287703,
},
["念力操石"] = {
1287615,
1287616,
1287636,
1288330,
1288331,
},
["劇毒長矛"] = {
1287628,
},
["[DNT] Time of Day - Midnight"] = {
1287630,
},
["腐蝕散播"] = {
1287641,
1287642,
1287644,
1287660,
1287661,
},
["[DNT] Collar"] = {
1287646,
},
["無縛"] = {
1287647,
1292525,
1292543,
},
["釋放巨像"] = {
1287655,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso Missle/Beam"] = {
1287657,
},
["狂怒拒死"] = {
1287666,
},
["[DNT] Jan'alai"] = {
1287668,
},
["噴吐死亡"] = {
1287670,
},
["[DNT] Talking Head: Scenario C4 S3"] = {
1287674,
},
["羅亞的飢渴"] = {
1287676,
},
["Cosmetic - Necro Teleport In"] = {
1287691,
},
["深淵潛獵者嚙龍"] = {
1287693,
},
["隨機名稱"] = {
1287697,
1287707,
1287757,
1287948,
},
["[DNT] Spellvis for Gal'fon's Bow"] = {
1287701,
},
["[DNT]Paladins Door"] = {
1287710,
},
["[DNT]Paladins Door Visual"] = {
1287714,
},
["回收精華"] = {
1287718,
1309979,
},
["虛無命令"] = {
1287725,
},
["社區商人"] = {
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
["有趣愛好者"] = {
1287755,
},
["追跡裂隙"] = {
1287761,
1287763,
1287764,
},
["手工玩具"] = {
1287767,
},
["12.1 Ula'tek - LS5 - Q03b - Let'aka Honor Credit"] = {
1287775,
},
["[DNT] Talking Head: Scenario C1 S5"] = {
1287782,
},
["丁卓爾萌芽光環免疫"] = {
1287784,
},
["鹽牙淺灘衝浪板"] = {
1287788,
},
["迷失的骷髏"] = {
1287789,
},
["毒刃斬擊"] = {
1287794,
},
["<DNT> Slow Fall"] = {
1287795,
},
["<DNT> Remove Clone"] = {
1287800,
},
["<DNT> Cancel Invis"] = {
1287804,
},
["解纏"] = {
1287805,
1290001,
1290003,
1306133,
1307890,
},
["[DND] Invis Clone"] = {
1287816,
},
["寒冽血肉"] = {
1287819,
},
["標記儀式"] = {
1287820,
},
["亮星"] = {
1287843,
},
["隨機圓周點之脊柱"] = {
1287844,
},
["隨機圓周點之黑暗骨頭"] = {
1287846,
},
["隨機圓周點之HD骨頭"] = {
1287848,
},
["隨機圓周點之死靈頭骨"] = {
1287850,
},
["隨機圓周點之骷髏手臂"] = {
1287851,
},
["隨機圓周點之HD頭骨"] = {
1287852,
},
["技能2"] = {
1287853,
},
["星際引力"] = {
1287857,
1287862,
1287871,
},
["澎湃鮮肉派配酥脆麵包"] = {
1287864,
},
["呼叫毒蛇"] = {
1287866,
1287868,
1287869,
},
["渦輪蜂蜜"] = {
1287870,
},
["成癮毒液"] = {
1287874,
},
["12.0.7 Showdowns - Naigtal - Skiff Ride"] = {
1287875,
1302200,
},
["開花多肉植物盆栽"] = {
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
["傳送新星"] = {
1287892,
},
["12.0.7 Showdowns - Naigtal - Skiff - Rider - Ability 01"] = {
1287895,
},
["技能4"] = {
1287898,
},
["魔精托"] = {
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
["狼皮地毯"] = {
1287909,
},
["宇宙連擊"] = {
1287913,
},
["召喚阿曼尼訪客"] = {
1287914,
},
["Cosmetic - Titan Waygate Teleport [DNT]"] = {
1287916,
},
["克服虛無"] = {
1287917,
1287919,
},
["Cosmetic - Ofi Staff"] = {
1287928,
},
["連鎖震地"] = {
1287929,
1287930,
1287931,
1287932,
1288031,
1288032,
1288033,
1288034,
},
["甲殼風暴"] = {
1287936,
1290357,
},
["閃電躍擊"] = {
1287954,
1287970,
},
["木頭愛好者"] = {
1287958,
},
["好奇"] = {
1287959,
},
["自然愛好者"] = {
1287960,
},
["植物愛好者"] = {
1287965,
},
["家具狂人"] = {
1287971,
},
["格拉爾印記"] = {
1287977,
1288012,
1290337,
},
["寶庫傳送門"] = {
1287979,
1287981,
1287982,
1287984,
},
["[DNT] Survival Progress"] = {
1288009,
},
["撐過空無太空"] = {
1288010,
},
["死靈吸取"] = {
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
["轉換1"] = {
1288042,
},
["[DNT] Ice Block - Mount"] = {
1288043,
1288109,
1288113,
1288114,
1288137,
},
["轉換2"] = {
1288044,
},
["轉換3"] = {
1288045,
},
["雙子"] = {
1288401,
1288425,
1292593,
1294225,
1308193,
1308513,
},
["中心衝鋒"] = {
1288048,
},
["Generic Targeting (DNT)"] = {
1288053,
1288067,
},
["Generic - Scale NPC by 20% (0.3 second)"] = {
1288059,
},
["受到束縛！"] = {
1288065,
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
["能量來源"] = {
1288077,
},
["[DNT] Banners of Might - Dissipate"] = {
1288085,
},
["熔岩附魔長靴"] = {
1288095,
},
["The Boots are Lava (DNT)"] = {
1288096,
},
["地鼠出沒"] = {
1288098,
},
["Scarab Missile Launch (DNT)"] = {
1288100,
1288107,
},
["虛無傳送門開啟"] = {
1288101,
},
["烏拉特克的佈道"] = {
1288103,
1288124,
1298868,
1298873,
1298877,
1306239,
},
["虛無傳送門關閉"] = {
1288106,
},
["虛無傳送門切換"] = {
1288108,
},
["What a Mole Summon (DNT)"] = {
1288110,
1288111,
1288112,
1288116,
},
["解讀骸骨"] = {
1288122,
1288187,
},
["烏拉特克的迴響"] = {
1288125,
1298876,
},
["烏拉特克之怒"] = {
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
["號角護盾"] = {
1288178,
1288180,
},
["Cancel Aqir Special Abilities (DNT)"] = {
1288186,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun"] = {
1288188,
},
["荒野衝鋒"] = {
1288190,
},
["菲莉帕的朋友造型"] = {
1290351,
},
["空中煞停"] = {
1288217,
},
["沃爾多的疣術"] = {
1288218,
},
["空中暫停"] = {
1288224,
},
["[DNT] Despawn Periodic"] = {
1288238,
},
["[DNT] Cursed Curios - Simulate NHS Choices"] = {
1288239,
},
["霍格之飢"] = {
1288241,
1290342,
},
["[DNT] NHS Controller Start"] = {
1288256,
},
["小行星帶"] = {
1288257,
},
["設定生命力25-45點"] = {
1288258,
},
["莫古碎裂寶珠"] = {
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
["木製玩具"] = {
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
["開花盆栽"] = {
1288315,
},
["Latch (DNT)"] = {
1288316,
},
["卡法蘋果酒"] = {
1288317,
},
["迷人坐墊"] = {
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
["法力風暴的綽綽有魚"] = {
1288323,
1288324,
1288337,
1290349,
},
["Biting Larvae Stomp [DNT]"] = {
1288329,
},
["蛇皮內襯"] = {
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
["鬼魅干擾"] = {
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
["強風充能"] = {
1288452,
},
["[DNT] Thrall Vehicle"] = {
1288453,
1288642,
1290659,
1290668,
1322093,
},
["穿上裝備"] = {
1288454,
},
["投擲裝備"] = {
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
["尼比的義務協助"] = {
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
["召喚火焰石"] = {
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
["托爾托武僧的狡詐"] = {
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
["緊急杯子蛋糕"] = {
1288541,
1288544,
1288570,
},
["失物招領"] = {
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
["輕鬆騎乘"] = {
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
["召喚劇毒黏液"] = {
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
["加入洪荒壁壘佇列"] = {
1288699,
},
["加入灌注洞穴佇列"] = {
1288706,
},
["加入風暴之怒佇列"] = {
1288707,
},
["[DNT] Aura Removals"] = {
1288708,
},
["加入廢棄作品區佇列"] = {
1288710,
},
["加入巨人的狂怒佇列"] = {
1288714,
},
["加入奈薩里奧的幻影佇列"] = {
1288715,
},
["加入虛無邊際佇列"] = {
1288716,
},
["加入洪荒化身甦醒佇列"] = {
1288717,
},
["加入翠綠之織佇列"] = {
1288718,
},
["加入埃達希爾的命運佇列"] = {
1288720,
},
["受控的腐化"] = {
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
["加入熔火入侵佇列"] = {
1288750,
},
["[DNT] Reservation"] = {
1288754,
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
["精華陷阱"] = {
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
["蛇風塑像"] = {
1288794,
1288796,
1288797,
1288798,
1313649,
1314550,
1314570,
1314573,
},
["滿是灰塵的羅亞圖騰"] = {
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
["調查力量碎片"] = {
1288808,
},
["施放"] = {
1288824,
},
["寶庫"] = {
1288825,
},
["腐蝕靈魂"] = {
1288829,
1288830,
1291561,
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
1301467,
1302212,
1302213,
1302258,
1302259,
1303258,
1303500,
1304717,
1304871,
1304882,
1304887,
1305004,
1305036,
1310494,
1314214,
},
["外殼耗盡"] = {
1288859,
1288861,
},
["[DNT] Use Shield"] = {
1288863,
},
["菌絲綻放"] = {
1288875,
},
["[DNT] Scenario: Cursed Keepsake"] = {
1288876,
},
["(DNT) Void Assaults - Hostile Activity"] = {
1288886,
},
["銀河虛無矩陣"] = {
1288902,
1296214,
},
["解鎖挑戰：觸鬚"] = {
1288893,
},
["解鎖挑戰：污染屍體"] = {
1288895,
},
["解鎖挑戰：化身"] = {
1288900,
},
["[DNT] Summon Soulcoiler Elite - Summon"] = {
1288909,
},
["[DNT] Summon Soulcoiler Elite - Missile"] = {
1288911,
},
["解鎖挑戰：增援"] = {
1288912,
},
["懸掛絲網"] = {
1288913,
1288946,
},
["Ping Sarcophagus Bunny [DNT]"] = {
1288915,
},
["解鎖挑戰：魔法警鈴"] = {
1288916,
},
["解鎖挑戰：巡邏"] = {
1288917,
},
["解鎖挑戰：惡意恩澤"] = {
1288918,
},
["解鎖挑戰：餘燼"] = {
1288920,
},
["角落絲網"] = {
1288922,
1288938,
},
["[DNT] Medium Event Scheduler - Lower"] = {
1288925,
},
["烹飪魚"] = {
1288927,
},
["熔岩激湧"] = {
1288929,
1288930,
},
["Pillar Emerge Effect [DNT]"] = {
1288958,
1289048,
1289054,
},
["清除屏障"] = {
1288959,
},
["暗影格柵區域觸發點"] = {
1288960,
},
["Recently Demon Has Been Summoned [DNT]"] = {
1288970,
},
["[DNT] Venom  Creation - Shadow - Multi Summon- ENHANCED"] = {
1288997,
},
["疲憊蜘蛛"] = {
1289038,
},
["[DNT] Venom  Creation - Blood - ENHANCED"] = {
1289047,
},
["[DNT] 12.0.7 Showdowns - Naigtal - Event - Floating Shrooms - Treasure - Got Loot"] = {
1289050,
},
["[DNT] Summon Thaze'ala - Annihilation Time"] = {
1289066,
},
["柱子回收視覺效果"] = {
1289070,
1289071,
},
["一般強化噴泉啟用"] = {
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
["多頭蛇儀式"] = {
1289093,
1289251,
},
["Defense (DNT)"] = {
1289094,
1289095,
1289096,
1289097,
},
["毒液遮罩"] = {
1289098,
},
["雷霆噴吐"] = {
1289587,
},
["[DO NOT USE]Thunder Breathing"] = {
1289110,
},
["[未使用]天降雷擊"] = {
1289111,
},
["Void Old God Dissolve - Visual - KM"] = {
1289120,
},
["研究黑暗粒子"] = {
1289146,
1289150,
},
["烏拉特克的贈禮"] = {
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
["根系生長"] = {
1289166,
1289170,
},
["飾品4啟動"] = {
1289172,
1295028,
},
["飾品3啟動"] = {
1289173,
1295023,
},
["飾品2啟動"] = {
1289174,
1295020,
},
["飾品1啟動"] = {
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
["烏拉特克之牙"] = {
1308808,
},
["返回銀月城"] = {
1289222,
},
["多頭蛇打擊"] = {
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
["靈魂祈求"] = {
1289239,
1289245,
},
["增加回收視覺效果"] = {
1289247,
},
["[DNT] I Don't Feel So Well..."] = {
1289257,
},
["腐爛傾瀉"] = {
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
["交錯步伐"] = {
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
["掠魟丟擲"] = {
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
["復仇狩獵"] = {
1289350,
},
["顯化苦痛"] = {
1289354,
},
["收集房屋固定裝飾：繁翠花園樹屋大門"] = {
1289359,
},
["收集房屋固定裝飾：繁翠花園樹屋屋頂"] = {
1289361,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso Spell Override"] = {
1289368,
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
["中斷施放"] = {
1289398,
},
["[DNT] Conditional Visibility"] = {
1289399,
},
["擾動深淵"] = {
1289400,
},
["腐蝕增強"] = {
1289423,
1292295,
1293602,
},
["提爾的安全圓盤"] = {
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
["變大！"] = {
1289455,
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
["委託者："] = {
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
["擺姿勢"] = {
1289473,
},
["[DNT] Community Wax Player Choice"] = {
1289474,
},
["捐贈社群蠟"] = {
1289475,
},
["接受社群蠟"] = {
1289476,
},
["近期接受過蠟捐贈"] = {
1289477,
},
["近期捐贈過蠟"] = {
1289478,
},
["[DNT] Wax Cauldron Bunny Donation Trigger"] = {
1289479,
},
["投入煮蠟鍋！"] = {
1289480,
1291573,
},
["[DNT] Wax Cauldron Override"] = {
1289481,
},
["更閃亮！"] = {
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
["[DNT] Hot/Cold - Summon"] = {
1289509,
},
["迅捷安全"] = {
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
["怨靈行走"] = {
1289558,
1320553,
},
["[DNT] Jump Attack"] = {
1289559,
},
["怨靈傳送"] = {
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
["指示索爾"] = {
1289576,
1289703,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Firing Burst"] = {
1289581,
},
["[DNT] Artifact Channel"] = {
1289582,
},
["鑽地浮現"] = {
1289585,
},
["吐息與鮮血"] = {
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
["拿著蠟鍋"] = {
1289663,
},
["珍珠裝飾"] = {
1289685,
},
["甦醒繫鏈"] = {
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
["烏拉特克子嗣"] = {
1289715,
1289770,
},
["[DND] Firework - Blue - Straight or Triburst"] = {
1289719,
},
["[DNT] Summon Large Rock Object"] = {
1289721,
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
["枯木戰熊背心"] = {
1289737,
1289799,
},
["鐵樹液之握"] = {
1289743,
},
["[DNT] Large Rock Interact [4] Player is Carrying"] = {
1289748,
},
["豐碩寶庫額外戰利品"] = {
1289751,
},
["[DNT] Carry-Check Aura"] = {
1289763,
},
["12.0.7 Showdowns - Naigtal - Skiff - End Looping Route"] = {
1289765,
},
["托卡臺地傳送門"] = {
1289768,
},
["戰鬥人形態"] = {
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
["收集諸王秘典"] = {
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
["鼓勵"] = {
1289853,
},
["飢饞蛇火"] = {
1294742,
1305399,
1305421,
},
["以太腐化"] = {
1289867,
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
["秘密護送"] = {
1289883,
1289884,
1289885,
},
["[DNT] Balloon Scale - Periodic"] = {
1289887,
},
["秘密護送距離追蹤器"] = {
1289893,
},
["[DNT] Toss Hot Wax"] = {
1289905,
1292677,
},
["不諧反射"] = {
1289906,
},
["永恆夢魘"] = {
1289915,
},
["受擾的阿曼尼"] = {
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
["虔誠之喚"] = {
1289971,
1291558,
},
["喚藤者的惡臭"] = {
1289925,
1290166,
},
["[DNT] Demonic Language Comprehension"] = {
1289930,
},
["寒冰決心"] = {
1289932,
},
["[DNT] Spilled Wax trigger visual"] = {
1289933,
},
["黏黏的蠟"] = {
1289935,
},
["[DNT] Toss Wax Miss Summon"] = {
1289936,
},
["獻身追擊"] = {
1289949,
1289951,
},
["[DNT] Wax Cauldron Active"] = {
1289952,
},
["[DNT] Speak to Quartermaster"] = {
1289956,
},
["皺巴巴的卷軸"] = {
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
["靈魂捕捉者"] = {
1290469,
},
["鍋中有蠟！"] = {
1290027,
},
["死靈之握"] = {
1290032,
},
["毒液團滴"] = {
1290033,
},
["劇毒洪流"] = {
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
["被丟棄的藥水"] = {
1290049,
},
["損壞的聖物"] = {
1290053,
},
["偵察相機"] = {
1290055,
},
["超出範圍"] = {
1290061,
},
["超出範圍警告"] = {
1290062,
},
["Black Hole Trigger"] = {
1290069,
},
["過近警告"] = {
1290087,
},
["靈魂自由"] = {
1290093,
},
["[DNT] Pot Pile Visuals"] = {
1290097,
},
["進入最佳範圍內"] = {
1290098,
},
["嘔出的毒蛇噴吐物"] = {
1290108,
},
["咬一口"] = {
1290111,
},
["12.1 Ula'tek - LS5 - Name Override for Med'jai [DNT]"] = {
1290112,
},
["現在施展「敲響兩者」"] = {
1290141,
1331085,
},
["敲響兩者"] = {
1290142,
},
["音樂滿盈之心"] = {
1290148,
1290204,
},
["等待司羅尼"] = {
1290158,
},
["更新階段轉換和互動"] = {
1290177,
},
["Start Conversation - Laborer 1"] = {
1290182,
},
["烏拉特克之威"] = {
1290189,
1290193,
},
["Cosmetic - EmoteWave"] = {
1290200,
},
["聖光信標事件"] = {
1290206,
},
["藤花之韌"] = {
1290208,
1290216,
1290217,
},
["高潮事件"] = {
1290210,
},
["[DNT] Increment Soulcoil Rite"] = {
1290219,
},
["[DNT] Jump-Charge-Pull"] = {
1290220,
},
["[DNT] Candle Pot - Summon"] = {
1290233,
},
["[DNT] Wax Pot Cleanup"] = {
1290234,
},
["鍋子滿了！"] = {
1290236,
1290247,
},
["[DNT] Major Event - PushLoot"] = {
1290237,
},
["鍋中有燈芯！"] = {
1290238,
},
["蠟太燙！"] = {
1290239,
},
["[DNT] Wick Pickup Visual"] = {
1290243,
},
["鍋子沒滿！"] = {
1290246,
},
["發燙燈芯鍋子！"] = {
1290248,
},
["冷卻鍋子！"] = {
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
["搜尋海藻"] = {
1290262,
},
["體內有髒東西"] = {
1290266,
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
["鍋子不燙！"] = {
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
["纏魂"] = {
1292751,
1292760,
1311788,
1313728,
},
["搜尋灌木叢"] = {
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
["送禮物02"] = {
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
["消滅凝聚暗影"] = {
1290397,
},
["凝聚暗影光環"] = {
1290399,
},
["[DNT] Imperator Pertinax - Area Trigger - On Player Enter - Ping"] = {
1290404,
},
["法力熔爐物資"] = {
1290406,
},
["爆炸蟲卵"] = {
1290408,
},
["衝鋒的亞基蟲族"] = {
1290412,
},
["劇毒空氣"] = {
1290415,
},
["安杜因與法林的援助"] = {
1290416,
},
["貴族晚會"] = {
1290417,
},
["阿斯塔樂的好奇心"] = {
1290418,
},
["Egg Proc (DNT)"] = {
1290430,
},
["Collect Loot (DNT)"] = {
1290444,
},
["超載傳送門"] = {
1290452,
},
["小心重新校準"] = {
1290457,
},
["[DNT] Ger'Lok Cosmetic Idle"] = {
1290467,
},
["[DNT] Cosmetic Corpse"] = {
1290470,
},
["解開燈芯結"] = {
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
["偷聽對話"] = {
1290501,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Hide Phase (For Seekers)"] = {
1290503,
},
["貪婪盛宴"] = {
1290505,
1290516,
1290654,
1290662,
1290722,
1310211,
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
["突變毒雨"] = {
1290548,
1290549,
1290551,
1290562,
},
["迴盪咆哮"] = {
1290552,
1290558,
},
["副手之盾"] = {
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
["梵陀符文：海潮"] = {
1303170,
1303171,
},
["Client Scene (DNT)"] = {
1290563,
1290731,
},
["雙重撕咬"] = {
1290570,
1298361,
1299067,
1301065,
},
["琥珀膠殘渣"] = {
1290572,
},
["解開…"] = {
1290580,
},
["解開了！"] = {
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
["易爆亡者"] = {
1290632,
1290649,
1290658,
},
["[DNT] Ride Vehicle - SpawnGroup Only"] = {
1290607,
},
["蟲鳴瘋狂"] = {
1290611,
},
["準備好幫幼犬洗澡"] = {
1290615,
},
["米奇的骨頭哨子"] = {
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
["狂亂踐踏"] = {
1290643,
},
["測量匿蹤力場"] = {
1290653,
},
["毒泡"] = {
1290655,
},
["標籤 - 追尋階段（有延遲）"] = {
1290657,
},
["召喚小動物"] = {
1290660,
},
["隱沒 -> 浮現"] = {
1290661,
},
["[DNT] Remove Agility Course Auras"] = {
1290664,
},
["繫結"] = {
1290665,
},
["窩巢噴吐"] = {
1290666,
1290676,
1290723,
1290960,
},
["[DNT] Fake You Guardian Aura - Horde"] = {
1290670,
},
["測試繫鏈"] = {
1290677,
},
["復仇嘶鳴"] = {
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
["伊梅拉的隱形術"] = {
1290707,
},
["閃現新星"] = {
1290711,
1290740,
1290742,
1290743,
1292793,
1292794,
1296021,
1296025,
},
["易變能量核心"] = {
1290730,
},
["閃霜進攻地傳送門"] = {
1290741,
},
["<DNT> Play Intro"] = {
1290745,
},
["Arator Combat (DNT)"] = {
1290746,
},
["百萬噸衝擊"] = {
1290775,
},
["Halduron Combat (DNT)"] = {
1290752,
1290772,
},
["學習射線！"] = {
1290759,
},
["[DNT] Candlepot Despawn Ping"] = {
1290763,
},
["蠟鍋在哪裡？"] = {
1290764,
},
["穆賈巴山傳送門"] = {
1290765,
},
["切斷隱形術繫鏈"] = {
1290768,
},
["沃魯敦傳送門"] = {
1290769,
},
["拿走蠟鍋"] = {
1290773,
},
["[DNT] Complete Conversation"] = {
1290776,
},
["[DNT] Pot aura cleanup"] = {
1290784,
},
["幼貓之攫"] = {
1290795,
},
["製作蠟燭！"] = {
1290796,
},
["[DNT] candle making zone trigger visual"] = {
1290799,
},
["秘法偏斜"] = {
1290808,
},
["雷歐娜的鬼靈調和"] = {
1290807,
},
["[DNT] Controller"] = {
1291243,
1292030,
1332652,
1332654,
},
["育巢覺醒"] = {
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
["搭便車"] = {
1290873,
},
["準備飛行"] = {
1290874,
},
["[DNT] Spirit Eagle - Maintain"] = {
1290876,
},
["[DNT] Spirit Eagle - Summon"] = {
1290877,
},
["晦影鬼靈調和"] = {
1290886,
1290971,
},
["不可避免的命運"] = {
1290890,
},
["舞給全場看"] = {
1290939,
1309902,
1309904,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Hub to Center [DNT]"] = {
1290958,
},
["墨黑爆發"] = {
1291021,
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
["絕望咆哮"] = {
1290984,
},
["戴西蒙斯的投影"] = {
1291025,
},
["顯現刃多雷卷軸"] = {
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
["在祭壇放上聖物"] = {
1291079,
},
["持有聖物：烈焰戰刃"] = {
1291090,
},
["[DNT] Cosmetic Cosmic Missile - Complete Scenario"] = {
1291091,
},
["12.0.5 Event - Prop Hunt - Tagged Hider onSpawn"] = {
1291092,
},
["檢查聖物"] = {
1291094,
},
["放下聖物"] = {
1291095,
},
["[DNT] Buffer"] = {
1291108,
},
["巡邏兵"] = {
1291109,
},
["Phase Transition Stage 01 -> Intermission 01"] = {
1291111,
},
["Fixup [DNT]"] = {
1291122,
},
["風暴之環"] = {
1319391,
1319392,
1319393,
},
["研究寶箱"] = {
1291155,
},
["做好準備！"] = {
1291158,
},
["投擲湯！"] = {
1291159,
1291443,
},
["要爆炸了！"] = {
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
["指示隱形老鷹"] = {
1291165,
},
["12.1 Ula'tek - Temple Traversal - Flightmaster Phase for Eagles [DNT]"] = {
1291166,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Hub to East Entrance [DNT]"] = {
1291171,
},
["靈魂捕捉者 - 釋放"] = {
1291178,
},
["深淵援兵"] = {
1291221,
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
["中場隱沒"] = {
1291260,
},
["放置黑暗粒子錨"] = {
1291263,
1291428,
},
["撿起聖物"] = {
1291265,
1291430,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Center to East Entrance [DNT]"] = {
1291270,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Center to Hub [DNT]"] = {
1291271,
},
["持有聖物：匕首"] = {
1291272,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - East Entrance to Hub [DNT]"] = {
1291279,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - East Entrance to Center [DNT]"] = {
1291288,
},
["持有聖物：巨斧"] = {
1291307,
},
["持有聖物：長矛"] = {
1291314,
},
["[DNT] Hour of Need"] = {
1291332,
},
["光幕披風"] = {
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
["劇毒湧現"] = {
1291397,
},
["鋸齒衝鋒"] = {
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
["撿起戰刃"] = {
1291426,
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
["撿起斧頭"] = {
1291451,
},
["撿起長矛"] = {
1291452,
},
["撿起匕首"] = {
1291453,
},
["酸蝕驟雨"] = {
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
["毒惡煙霧"] = {
1291461,
},
["[DNT] Find Walkable Pup"] = {
1291486,
},
["複製幼犬外觀"] = {
1291487,
},
["[DNT] Agility Course End - Cover"] = {
1291490,
},
["[DNT]Dead Players Check"] = {
1291493,
},
["暗邪孢子"] = {
1291512,
1291513,
1291607,
1291612,
1291613,
},
["時光發動機"] = {
1291522,
},
["[DNT] Cancel Walkable Pup Only"] = {
1291528,
},
["Slime Encounter 2 Aura for Shadow Adds"] = {
1291529,
},
["血紅堅韌"] = {
1291530,
},
["Slime Encounter 3 Aura for Fire Adds"] = {
1291531,
},
["新靈魂氣味"] = {
1291532,
1291533,
1291541,
1291550,
1297363,
},
["Collect Full_Layout_Human_Prefab_M01 room"] = {
1291546,
},
["爆燃羽毛"] = {
1291559,
1291603,
1291610,
},
["Swarmer Holding Egg [DNT]"] = {
1291577,
},
["傳送至博學者殿堂"] = {
1291578,
1312047,
},
["歐菲蒂雅之喉"] = {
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
["毒蛇爆破"] = {
1291608,
},
["Kill Big Egg - Damage Spell [DNT]"] = {
1291609,
},
["你是最後的躲藏者！"] = {
1291616,
},
["旋動之魂"] = {
1291619,
1291620,
1291621,
1300468,
1301487,
1309288,
1309541,
},
["攜帶聖匣"] = {
1291623,
1292285,
1292286,
},
["[DNT] Resummon Walkable Pup"] = {
1291639,
},
["複製幼犬載具外觀"] = {
1291643,
},
["[DNT] Clone Pup Vehicle - Cover"] = {
1291645,
},
["放下鍋子！"] = {
1291653,
},
["[未使用]風暴催化劑"] = {
1291654,
},
["指定速度2.5"] = {
1291655,
},
["指定速度10"] = {
1291656,
},
["綠色法陣"] = {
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
["硬直與昏迷"] = {
1291674,
},
["[DNT] Soul Channel"] = {
1291679,
1291681,
},
["獵人儀式石"] = {
1295897,
},
["[DNT] Blood Elf Orphan Time Paradox 3"] = {
1291684,
},
["盤繞蛇眼"] = {
1297385,
},
["拋光斑彩石"] = {
1301037,
1301039,
},
["盤繞號召"] = {
1291693,
},
["弄出蠟燭！"] = {
1291695,
},
["蛇窩領主的呼喚"] = {
1291699,
1291703,
1291707,
1291708,
},
["腐蝕鱗片"] = {
1291862,
},
["腐蝕翅膀"] = {
1291863,
},
["[DNT] Arcantina Portal Visuals"] = {
1291713,
},
["毒尖長槍"] = {
1291716,
},
["危險襲擊"] = {
1291722,
1291765,
1291766,
1291774,
},
["毒蛇之握"] = {
1291869,
1291878,
1291899,
1303471,
},
["惡臭雲霧"] = {
1303470,
},
["蛇魔凝視"] = {
1302873,
1303469,
},
["祖爾詹之咬"] = {
1291726,
},
["餵食山貓魚"] = {
1291731,
},
["[DNT] Reset Key to Arcantina Cooldown"] = {
1291732,
},
["腐化刺激"] = {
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
["米奇"] = {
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
["腐蝕毒牙"] = {
1291832,
},
["Ping Minchi [DNT]"] = {
1291835,
},
["腐蝕凝視"] = {
1291861,
},
["[DNT] Create Gear"] = {
1291874,
},
["纏魂者儀式容器"] = {
1307599,
},
["[DNT] Unlock Challenges"] = {
1291897,
},
["黏稠之絲"] = {
1291986,
1291995,
1292000,
},
["強力重擊"] = {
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
["劇毒光束"] = {
1306854,
1306855,
},
["沉穩打擊"] = {
1291929,
1291930,
},
["[DNT] Workshop Ready Aura"] = {
1291936,
},
["卡在鍋子裡！"] = {
1291937,
},
["蠟燭完成！"] = {
1291947,
},
["[DNT] Crafted Candle visual"] = {
1291948,
},
["[DNT] Candle Pull Success ping"] = {
1291956,
},
["通訊中"] = {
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
["死亡召喚"] = {
1291998,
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
["拾取偵測器"] = {
1292037,
},
["物品欄"] = {
1292038,
1292632,
},
["放置遙測信標"] = {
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
["繫結屏障"] = {
1292051,
1296065,
},
["腐蝕動能"] = {
1292053,
},
["英勇之力"] = {
1292058,
},
["物品欄移除"] = {
1292061,
},
["毒液誘餌"] = {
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
["無法安息的遺骸"] = {
1292085,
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
["丟擲蘑菇"] = {
1292104,
1292105,
1300378,
},
["萬象儀回憶"] = {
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
["腐蝕領域"] = {
1292112,
1292144,
},
["萬象儀火花"] = {
1292113,
},
["折磨風暴"] = {
1292127,
1292128,
1292129,
1292140,
1292146,
1292178,
1292659,
1292663,
},
["腐蝕赫克特"] = {
1292153,
},
["莉斯克之羽"] = {
1292166,
1303467,
},
["Poison Cloud Obstacle - Area Trigger Visual [DNT]"] = {
1292161,
},
["獻身返世"] = {
1292162,
},
["Grant Kill Credit: Commission Sculpture [DNT]"] = {
1292187,
},
["托爾托卷軸"] = {
1292189,
},
["12.0 Max Campaign - Ch 1 - Lightblood - Cosmetic Phase Add"] = {
1292192,
},
["狂怒能量"] = {
1292199,
},
["蝕魂打擊"] = {
1292202,
1298972,
},
["秘法暴露"] = {
1292204,
1298978,
},
["嗝吐瘴氣"] = {
1292207,
},
["12.0.7 Showdowns - Naigtal - Transport Skiff - Portal Route"] = {
1292210,
},
["12.0.7 Showdowns - Naigtal - Transport Skiff - Portal Route - Start"] = {
1292216,
},
["覺醒圖騰"] = {
1292218,
1295150,
},
["菌絲網路"] = {
1292221,
},
["重力鐐銬"] = {
1293565,
1293843,
},
["秘法獻祭"] = {
1292227,
1295987,
},
["蘑菇術"] = {
1292238,
},
["相位步進"] = {
1292239,
1296892,
1296893,
1296902,
1296905,
},
["銜尾蛇循環"] = {
1292249,
1303468,
},
["[DNT] Relic Interact Blocker"] = {
1292259,
},
["撿起夏卓柯爾之斧"] = {
1292269,
},
["宇宙恐懼怪"] = {
1292272,
1294643,
},
["螺旋星體"] = {
1292273,
1294681,
},
["帶刺的藤條"] = {
1292274,
},
["彈簧蘑菇"] = {
1292275,
1297754,
1297755,
1297756,
},
["毒液升降機"] = {
1292276,
1292544,
},
["精華平衡"] = {
1292277,
1297829,
},
["Fire Aura - Boss Emote [DNT]"] = {
1292283,
},
["漂浮救生艙"] = {
1292288,
},
["殘餘泡泡"] = {
1292290,
},
["[DNT] Reacting"] = {
1292294,
},
["非常鋒利的貝殼"] = {
1292299,
1308341,
},
["脆裂托加圖騰"] = {
1292300,
},
["獲取精神控制套索"] = {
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
["嘉薇的回音"] = {
1292313,
},
["撿起雄鷹守望法杖"] = {
1292337,
},
["[DNT] Wake Up"] = {
1292341,
},
["撿起無主烈焰火盆"] = {
1292347,
},
["撿起七大主張之冠"] = {
1292351,
},
["吞噬者精神控制 - 套索"] = {
1292354,
1292355,
},
["撿起尋路之骨"] = {
1292359,
},
["[DNT] Force Cast Tap List"] = {
1292362,
},
["撿起札賈利倒影之刃"] = {
1292364,
},
["請問是諾克嗎？"] = {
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
["控制吞噬者"] = {
1292408,
},
["死亡衝刺"] = {
1292428,
1292429,
1292430,
1292431,
1292469,
1292529,
1292549,
1292550,
},
["原初踐踏"] = {
1292435,
1292437,
},
["[DNT] Boss Kill"] = {
1292438,
},
["[DNT] Relic At Altar"] = {
1292444,
},
["[DNT] Ping Bunny"] = {
1292455,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 002 - Ethereal Gun"] = {
1292478,
},
["火焰槍"] = {
1292487,
},
["噁心的魚"] = {
1292490,
1296535,
1296872,
},
["[DNT] Erupt"] = {
1292492,
},
["魚偵測器"] = {
1292494,
1295448,
},
["上古之矛"] = {
1292500,
1292501,
1292502,
1292504,
1292530,
},
["虛無螺旋"] = {
1292509,
1292511,
},
["混沌閃亮光環"] = {
1292516,
},
["[DNT] Vehicle Entrance"] = {
1292520,
},
["[DNT] Create Acid Pool"] = {
1292527,
},
["調查妖術堆"] = {
1292538,
},
["[DNT] Hex Pile Knock Over"] = {
1292542,
},
["Ghostly Ritual Circle Area Trigger Visual [DNT]"] = {
1292551,
},
["至暗之夜工程學專精重設"] = {
1292554,
1306103,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Crashing Damage"] = {
1292555,
},
["心靈轉化瘴氣"] = {
1292557,
},
["[DNT] Player Inside WMO - Corpse Catcher"] = {
1292559,
1292561,
},
["奈格塔孢子"] = {
1292563,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Heavy Damage"] = {
1292565,
},
["中斷精神控制"] = {
1292584,
},
["[DNT] Hex Pile Knocked Over"] = {
1292589,
},
["造型隱形"] = {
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
["裝填物品欄"] = {
1292631,
},
["[DNT] Active Participant Check"] = {
1292640,
},
["[DNT] Is Active Participant"] = {
1292641,
},
["酸蝕鮮血"] = {
1292642,
},
["犧牲羈絆"] = {
1292643,
},
["梅德嘉之護"] = {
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
["用力拉扯"] = {
1292661,
},
["被傳送！"] = {
1292662,
},
["死靈橫掃"] = {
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
["即刻傳送"] = {
1292680,
},
["[DNT] Fear on Death"] = {
1292681,
},
["恐怖終結"] = {
1292682,
},
["怒氣激發者"] = {
1292689,
},
["Shaja Gives Vial [DNT]"] = {
1292693,
},
["附魔騷動"] = {
1292697,
},
["專業心跳"] = {
1292704,
},
["附魔烈焰"] = {
1292740,
},
["Generic Blue - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1292741,
},
["冰霜掃擊"] = {
1292747,
},
["劇毒池"] = {
1295702,
},
["腐化影響"] = {
1292776,
},
["伊普變形"] = {
1292784,
},
["涅馬變形"] = {
1292785,
},
["蓋波變形"] = {
1292786,
},
["伊普戰敗"] = {
1292787,
},
["蓋波戰敗"] = {
1292789,
},
["涅馬戰敗"] = {
1292790,
},
["詭異烈焰"] = {
1292796,
},
["[DNT] 12.0.7 Event - Prop Hunt - Tutorial - Seeker"] = {
1292801,
},
["[DNT] Destroy Crab Tomalley"] = {
1292802,
},
["莎嘉的祝福"] = {
1292803,
1302381,
},
["[DNT] Sky is Falling - 2"] = {
1292808,
},
["鑽地冰爆"] = {
1292826,
},
["[DNT] Sky is Falling - 1"] = {
1292819,
},
["[DNT] Sky is Falling - Aura"] = {
1292821,
},
["抗毒外殼"] = {
1292822,
},
["暫停動作"] = {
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
["加重縛錘彈"] = {
1292841,
1293095,
1293417,
1293419,
},
["寒霜劇毒"] = {
1292844,
},
["放置聚源錨"] = {
1292845,
},
["鋸齒夾鉗"] = {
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
["連結聚源錨"] = {
1292860,
},
["[DNT] Rift Vortex - 2"] = {
1292861,
},
["[DNT] Rift Vortex - Aura"] = {
1292862,
},
["靈魂緩降"] = {
1292863,
1305692,
},
["魂能緩速"] = {
1292867,
},
["易變靈魂"] = {
1292869,
},
["錨定連結"] = {
1292872,
1292877,
1292878,
1293037,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Camera Scene - Waiting to Launch"] = {
1292873,
},
["渾身濕透"] = {
1292875,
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
["錨定通道"] = {
1292888,
},
["灼蝕鑽孔"] = {
1292889,
1292890,
1293004,
},
["控制毒液"] = {
1292892,
},
["有話好說"] = {
1292996,
},
["[DNT] Jump Back 4 yd"] = {
1293009,
},
["[DNT] Summon Decoy"] = {
1293016,
},
["虛無顯現"] = {
1293017,
},
["烏拉特克的獻祭之雨"] = {
1293018,
},
["吞噬者受到控制"] = {
1293019,
},
["Corpse Trap - Visual"] = {
1293026,
},
["妖術傳送"] = {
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
["毒蛇風暴"] = {
1296895,
1296897,
1296899,
},
["反抗之靈"] = {
1293052,
1293055,
},
["疾速炸彈"] = {
1293054,
1293056,
1293060,
1293116,
},
["救贖的靈魂"] = {
1293058,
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
["虛無占卜"] = {
1293066,
},
["[DNT] Channeling Wax Cauldron"] = {
1293086,
},
["殘餘救生艙"] = {
1293097,
},
["啟用靈魂陷阱"] = {
1293114,
},
["攜帶札賈利倒影之刃"] = {
1293120,
},
["躍移"] = {
1293122,
},
["血腥響尾"] = {
1298559,
1304527,
},
["[DNT] Clear Voidspire"] = {
1293124,
1294168,
1295592,
},
["毒蛇的風暴之喚"] = {
1293131,
},
["血紅藥瓶"] = {
1293135,
1293138,
},
["12.0.7 Week 4 Timer Widget (DNT)"] = {
1293152,
},
["[DNT] Push Out Visual"] = {
1293192,
},
["攜帶夏卓柯爾之斧"] = {
1293193,
},
["攜帶雄鷹守望法杖"] = {
1293195,
},
["攜帶無主烈焰火盆"] = {
1293200,
},
["攜帶尋路之骨"] = {
1293201,
},
["攜帶七大主張之冠"] = {
1293202,
},
["遠方掉落"] = {
1293203,
1293205,
},
["攫取深淵"] = {
1293212,
1300470,
1300508,
},
["破解魔法結界"] = {
1293215,
1293364,
1293367,
},
["烏拉特克寶玉"] = {
1293216,
},
["誘拐漩渦"] = {
1293217,
1293226,
1293328,
},
["結合材料"] = {
1293231,
},
["[DNT] Kill Credit - Destroy Ethereal Tools"] = {
1293234,
},
["[DNT] Destroy Harvester Machine"] = {
1293237,
},
["苦痛波動"] = {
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
["破爛的阿曼尼戰旗"] = {
1295770,
},
["快雪"] = {
1293335,
},
["暗邪實驗"] = {
1293338,
1293339,
},
["永不安息者的復仇"] = {
1293343,
},
["虛無穿刺者"] = {
1293895,
1293915,
1293917,
},
["[DNT] Drop Any Relic"] = {
1293350,
},
["陷入沉思"] = {
1293351,
},
["被擊倒"] = {
1293353,
},
["[DNT] Kill Credit: Hatch Egg"] = {
1293360,
},
["自我瞬殺 - 毒藥"] = {
1293365,
},
["毒液精力"] = {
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
["在房屋中"] = {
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
["控制船舵！"] = {
1293430,
},
["召喚托卡"] = {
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
["處決者的劫奪"] = {
1293457,
},
["開啟寶庫"] = {
1293463,
},
["踢開"] = {
1293466,
1293469,
},
["薩札菈與你同行"] = {
1293470,
1300158,
},
["召喚薩札菈"] = {
1293471,
},
["12.1 Ula'tek - Warrior - Guardian - Thaze'ala - OnSpawn [DNT]"] = {
1293474,
},
["被獵殺"] = {
1293476,
1296161,
},
["[DNT] Despawn Spell"] = {
1293488,
},
["[DNT] Energy to 100 (60s)"] = {
1293490,
},
["赫哈達精華灌注"] = {
1293498,
},
["卡布泊"] = {
1293503,
1293504,
},
["Arcane Beam Generic - [DNT]"] = {
1293531,
},
["行進"] = {
1293533,
},
["火語者的結界"] = {
1293534,
},
["踢頭骨足球"] = {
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
["[DNT] Standing In Fishing Spot"] = {
1293572,
},
["死亡執行者印記"] = {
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
["搭乘墨尾的強化獨木舟"] = {
1293587,
1293590,
},
["[DNT] Abyss Angler - Reward - Scaling"] = {
1293593,
},
["[DNT] Ride Aura"] = {
1293596,
},
["毀滅投擲焦點"] = {
1293603,
},
["碎甲投擲焦點"] = {
1293610,
},
["驅逐黑暗"] = {
1293614,
},
["[DNT] Fel Grub Spawn Aura"] = {
1293622,
},
["[DNT] Kill Credit: Find Hatchling"] = {
1293679,
},
["拿取燈芯"] = {
1293680,
},
["[DNT] Freed Candle Channel"] = {
1293683,
},
["[DNT] Floating Candle Visuals"] = {
1293684,
},
["虛假外表"] = {
1293691,
1293707,
},
["12.1 Delves - TwilightsBlade01 - V04 - Bottomless Pit: Change State"] = {
1293702,
},
["[DNT] Void Stone"] = {
1293703,
},
["輪轉免疫"] = {
1293713,
1293715,
1293716,
1293717,
1293721,
1293723,
1293725,
},
["生命線"] = {
1293731,
1293759,
},
["[DNT] Lifeline Connection"] = {
1293732,
},
["聽聽其他故事"] = {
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
["暗邪洪流"] = {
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
["修復小艇"] = {
1293797,
},
["[DNT] Remove Lifeline Connection"] = {
1293832,
},
["[DNT] Death World"] = {
1293837,
},
["生命防護"] = {
1293840,
},
["[DNT] Life Shielded Area Trigger"] = {
1293841,
},
["不必要的搭便車者"] = {
1293854,
},
["不牢固的獨木舟"] = {
1293869,
1294083,
},
["蛆蟲投擲"] = {
1293873,
},
["強化池"] = {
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
["破法者的結界長槍"] = {
1293894,
},
["難度"] = {
1293896,
},
["玩家選擇推動"] = {
1293897,
},
["世界階級 - 英雄"] = {
1293898,
1295714,
},
["世界階級 - 傳奇"] = {
1293899,
1295715,
},
["12.1 Delves - Fungarians03 - V04 - Taxi: T3 Patrol A"] = {
1293903,
},
["毒裔雙子"] = {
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
["製造玳姿的催吐劑"] = {
1293933,
1293936,
},
["淨化毒液"] = {
1293939,
1294829,
1296183,
1296329,
1296336,
1308203,
},
["謎題獎勵"] = {
1293943,
},
["Balance Points Mini-Game 07 - Kill Credit to Player Only [DNT]"] = {
1293944,
},
["在左邊加入毒液"] = {
1293951,
},
["在中間加入毒液"] = {
1293952,
},
["在右邊加入毒液"] = {
1293953,
},
["絕殺衝擊波"] = {
1293960,
},
["虛無召集"] = {
1293961,
1293963,
1293964,
},
["枯萎傾瀉"] = {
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
["貪婪暴怒"] = {
1294002,
},
["儀式死亡數"] = {
1294015,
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
["真菌處理器爆炸"] = {
1294049,
},
["哀歌之潮"] = {
1294050,
1294394,
1294467,
1294469,
},
["[DNT] Empowerment Tether - Summon"] = {
1294052,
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
["毒液結界"] = {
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
["神射手巴瑞特"] = {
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
["被遺忘的鍊金術"] = {
1294172,
},
["移除絲網"] = {
1294176,
},
["[DNT] Brazier Aura Trigger"] = {
1294181,
},
["[DNT] Naigtal Fungal Spores VFX"] = {
1294193,
},
["海潮火花"] = {
1305974,
},
["驅邪腐化"] = {
1294216,
},
["[DNT] Ghostly"] = {
1294224,
1310097,
},
["[DNT] Ghostly Slime Puddle"] = {
1294227,
},
["司佐拉之血"] = {
1294235,
},
["司佐拉之怒"] = {
1294237,
},
["伐許尼克的混合物"] = {
1294244,
1294250,
},
["靈翼推進"] = {
1294245,
1305697,
},
["[DNT] Nascent Objectives Passed"] = {
1294249,
},
["[DNT] Exit Stairs Attained"] = {
1294257,
},
["死亡命令"] = {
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
["靈魂嚮導符咒"] = {
1294286,
},
["造型治療引導"] = {
1294294,
},
["膿血膽汁"] = {
1294296,
1294298,
1294306,
1295951,
},
["放置聖物"] = {
1294309,
},
["[DNT] Collect Full_Layout_BloodElf_Prefab_S02 Room"] = {
1294317,
},
["[DNT]Arcane Rift Visual"] = {
1294325,
},
["脈衝追尋者之眼"] = {
1296971,
},
["爬蛇骨頭哨子"] = {
1296890,
},
["靈魂撕裂毒液"] = {
1297099,
},
["[DNT]Void Infusion"] = {
1294337,
},
["黑化膽汁"] = {
1294346,
1294355,
1294359,
1294553,
1295949,
},
["分數開關"] = {
1294424,
},
["摧毀中央平台"] = {
1294433,
1294434,
1300532,
1301513,
1307268,
1307521,
1312399,
1312411,
},
["攻擊鍋子！"] = {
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
["孢子風暴"] = {
1294464,
},
["[DNT] Vehicle Exit Spell"] = {
1294473,
},
["Fledgling Corpseburster 01 - Summon [DNT]"] = {
1294474,
},
["疫病命令"] = {
1294478,
1294480,
},
["受控的腐化追蹤器"] = {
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
["藥用植物"] = {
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
["熾炎加速"] = {
1294539,
1294540,
1294542,
1294547,
},
["穿透嘶鳴"] = {
1294557,
},
["製作治療文卷"] = {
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
["烏拉固"] = {
1294614,
},
["不可說的巨怪"] = {
1294616,
},
["無窮毀滅"] = {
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
["殲滅進擊"] = {
1294641,
},
["[DNT]Arcane Rift"] = {
1294647,
},
["扔冰塊"] = {
1294649,
1294651,
1294653,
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
["困住赫哈達"] = {
1294733,
},
["生物受困"] = {
1294734,
},
["玩家受困"] = {
1294735,
},
["可部署"] = {
1294741,
},
["神王的不屈之風"] = {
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
["劇毒狂亂"] = {
1294762,
1294764,
},
["Generic: Interact"] = {
1294772,
},
["轟鳴蟲群"] = {
1294775,
},
["[DNT]Warlock Visual"] = {
1294781,
},
["12.1 Delves - Mixed01 - V04 - Book: Interact, Horizontal"] = {
1294783,
},
["結晶石化"] = {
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
["12.0.7 Showdowns - Naigtal - Skiff - Enter Phase DISABLED"] = {
1294814,
},
["Skiff Rider Aura - Gun / Repair"] = {
1294817,
},
["痛苦回音"] = {
1295585,
1301407,
1301500,
},
["鳴響"] = {
1294849,
1294859,
1294876,
1294920,
},
["嚴寒之爪"] = {
1294851,
1294852,
},
["羞辱嘲諷"] = {
1294855,
1295117,
},
["銀河衝擊波"] = {
1294858,
},
["Egg Kill Credit [DNT]"] = {
1294863,
},
["Cosmetic - Small Squish [DNT]"] = {
1294865,
},
["戰龜"] = {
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
["製作治療文卷，第二輪"] = {
1294885,
},
["暮光甦醒"] = {
1294886,
},
["Skiff Rider Aura - Bomb"] = {
1294891,
},
["盧瑪的蟲害根除者"] = {
1295253,
},
["殼火噴射器"] = {
1294908,
},
["無雙威能"] = {
1294905,
},
["澎湃糧草"] = {
1294926,
1297381,
},
["滑溜烈焰"] = {
1295395,
},
["無雙還擊"] = {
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
["戰龜殲滅"] = {
1294962,
1294974,
},
["Kill Credit x30 (DNT)"] = {
1294970,
},
["洗澡時間"] = {
1294985,
},
["回收的武器"] = {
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
["阿茲塔瑞"] = {
1295038,
1295148,
},
["Cancel Conversations & Update Phase Shift [DNT]"] = {
1295044,
1308570,
1299300,
},
["錨定儀式"] = {
1295056,
},
["躁動水晶"] = {
1295061,
},
["[DNT] Summon Battery"] = {
1295075,
},
["爆發感染"] = {
1295082,
1295166,
1299949,
},
["吸取感染"] = {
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
["南側前廳"] = {
1295118,
},
["計數"] = {
1295127,
},
["閃耀微光"] = {
1295147,
},
["遺忘探險"] = {
1295151,
},
["[DNT] Break Targeting + Uninteractible"] = {
1295154,
},
["利爪順劈斬"] = {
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
["冰霜注射噴劑"] = {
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
["虛無飢餓者噴劑"] = {
1295256,
1295575,
},
["真菌孢子噴劑"] = {
1295262,
},
["甦醒軀殼"] = {
1295263,
1297631,
1297632,
1313131,
},
["中和毒液"] = {
1295265,
},
["繫鏈切斷噴劑"] = {
1295266,
1295536,
},
["Escape Rope [DNT]"] = {
1295291,
1310526,
},
["逃脫繩索"] = {
1295292,
1295294,
1310528,
1310529,
},
["法力屏障產生器"] = {
1295295,
},
["震波增幅器"] = {
1295296,
},
["靈翼羽毛"] = {
1295297,
},
["頭骨足球"] = {
1295299,
1295300,
1295302,
1305887,
1305888,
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
["孢子擠壓"] = {
1295372,
},
["[DNT] Spore Eject"] = {
1295391,
},
["[DNT] Exit Spore"] = {
1295394,
},
["衛地狂亂"] = {
1295399,
},
["終極箝擊！"] = {
1295402,
},
["異常本能"] = {
1295403,
},
["班點鱂魚"] = {
1295404,
1295412,
},
["劇毒特哈比魚"] = {
1295405,
1295413,
},
["烏拉特克蛇頭魚"] = {
1295406,
1295414,
},
["硫磺淤泥魚"] = {
1295407,
1295415,
},
["盤繞吞星者"] = {
1295408,
1295416,
},
["骯髒鏢鱸"] = {
1295409,
1295417,
},
["受污染的河豚"] = {
1295410,
1295418,
},
["荒疫群居者"] = {
1295411,
1295419,
},
["盤蛇島"] = {
1295420,
},
["毒液釣魚"] = {
1295421,
1306775,
},
["神殿釣魚"] = {
1295422,
1306779,
},
["黃金海星"] = {
1295424,
},
["[DNT] Summon Wick"] = {
1295438,
},
["消耗魚"] = {
1295442,
},
["克拉希德毒液"] = {
1295446,
},
["惡意領域"] = {
1295449,
},
["仲夏節運輸"] = {
1295458,
1296289,
},
["銀河劇變"] = {
1295468,
},
["[DNT] Where Do I Go"] = {
1295461,
},
["傳送至貧瘠之地"] = {
1295466,
1297706,
},
["虛無促進劑"] = {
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
["虛無牢籠"] = {
1295496,
1303942,
},
["[DNT] Void Corruption Aura"] = {
1295547,
},
["枯萎樹根挖掘"] = {
1295573,
},
["烏拉特克的專注"] = {
1295582,
},
["[DNT] No Take Candle! [OLD VERSION]"] = {
1295587,
},
["虛無刻刀"] = {
1295599,
},
["星雲轟炸"] = {
1295602,
1295642,
1295646,
1295648,
1295652,
},
["滑蛇打擊"] = {
1295619,
},
["迷宮探索進行中"] = {
1295616,
},
["幽暮降臨"] = {
1295618,
},
["已完成的迷宮密室"] = {
1295620,
},
["溫暖2"] = {
1295625,
},
["扭曲之步"] = {
1295631,
1295634,
1295637,
},
["增強烈風"] = {
1295649,
},
["抗真菌面具"] = {
1295660,
1295686,
},
["鎮靜附魔"] = {
1295662,
},
["爪鉤箭"] = {
1295677,
},
["[DNT] Pot Retaliate"] = {
1295680,
},
["阿茲塔瑞傳送門"] = {
1295693,
},
["取得情報"] = {
1295709,
1301248,
},
["駭入控制臺"] = {
1295712,
},
["5分鐘汲取"] = {
1295726,
},
["並非懦夫"] = {
1295729,
},
["[DNT] Screen Effect - Legion"] = {
1295746,
},
["[DNT] Screen Effect - Scourge"] = {
1295747,
},
["混亂打擊"] = {
1295748,
},
["跨域穿梭"] = {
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
["毒液長槍"] = {
1295790,
1295799,
1295800,
},
["瘟疫波"] = {
1306875,
1312427,
},
["銜尾蛇贈禮"] = {
1295803,
},
["噴湧烈焰"] = {
1295806,
},
["位移科技"] = {
1295810,
},
["[DNT] Earthen Hammer Work"] = {
1295813,
},
["風暴陣營"] = {
1295827,
},
["超彈力藤蔓"] = {
1295830,
},
["[DNT] Vine Knockback"] = {
1295847,
1295849,
},
["[DNT] Vine Knockdown"] = {
1295850,
},
["催眠瓦斯"] = {
1295851,
1295877,
},
["放開彈力藤蔓"] = {
1295853,
},
["撕碎裂片"] = {
1295854,
},
["孢子休眠"] = {
1295855,
},
["抓住彈力藤蔓"] = {
1295871,
},
["霜火齊射"] = {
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
["博學者法術書信"] = {
1295896,
1303933,
1309638,
},
["臨機應變儀式"] = {
1295898,
},
["致命一擊儀式"] = {
1295899,
},
["加速儀式"] = {
1295900,
},
["精通儀式"] = {
1295901,
},
["投射星圖"] = {
1295915,
1300236,
1303893,
},
["托卡的多重結界"] = {
1305857,
},
["稜光箭"] = {
1295944,
1295946,
},
["林多米的光輝"] = {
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
["劇毒雲霧"] = {
1295955,
1309108,
},
["12.1 Delves - DevouringHost01 - V04 - Slime: Spawn"] = {
1295956,
},
["[DNT] Lindormi's Glow - Enable"] = {
1295957,
},
["迅捷鬼靈飛鷹"] = {
1295958,
},
["[DNT] Pick Up Goober"] = {
1295982,
},
["秘法崩解"] = {
1295988,
},
["為我而死"] = {
1298270,
},
["傳送至虛無風暴"] = {
1295992,
1295993,
1297765,
1297766,
},
["劇毒命令"] = {
1295996,
},
["12.0 - Housing - Jukebox - Play Song from Criteria"] = {
1295999,
1296038,
},
["命令野獸"] = {
1296000,
},
["孢子飛彈"] = {
1296007,
},
["水豚屏障"] = {
1296032,
},
["亞基詛咒"] = {
1296548,
1296549,
1296669,
1296903,
1296910,
1297366,
1312692,
},
["關閉點唱機"] = {
1296044,
1296074,
},
["暫時性屏障"] = {
1296064,
},
["安裝遙控炸彈"] = {
1296075,
},
["遙測傳送"] = {
1296082,
},
["齊射程序"] = {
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
["放置遙控炸彈"] = {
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
["強制裝備阿曼尼長矛"] = {
1296142,
},
["Battle-Ready Amani Name Override [DNT]"] = {
1296144,
},
["士兵的驕傲"] = {
1296209,
},
["死靈疾衝"] = {
1296213,
1296229,
1296230,
1296387,
1296436,
},
["尋覓腐肉"] = {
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
["狂躁增幅"] = {
1296227,
1296228,
},
["[DNT] Throw Umbral Attuning Shard"] = {
1296232,
},
["資料傳輸"] = {
1296233,
},
["[DNT] Kill Credit Unused"] = {
1296234,
},
["爆炸驚喜"] = {
1296235,
1296245,
1296249,
1297625,
},
["按鍵綁定"] = {
1296236,
},
["閃避與時機"] = {
1296237,
},
["鑑定消耗品"] = {
1296239,
},
["生命力、屏障，以及治療"] = {
1296240,
},
["能量與集中值"] = {
1296241,
},
["敵人增援"] = {
1296242,
},
["防禦與閃避攻擊"] = {
1296246,
},
["潰擊鏟子"] = {
1296251,
1296252,
},
["[DNT] Tortollan Collectible Visual"] = {
1296287,
},
["傳送至東部王國"] = {
1296288,
1297353,
},
["(DNT) Showdowns"] = {
1296293,
},
["赫哈達防火牆協定"] = {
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
["鐮形刀刃"] = {
1296318,
1296366,
1296388,
},
["剝落毒液"] = {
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
["準備撤離"] = {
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
["噴發外殼"] = {
1296391,
},
["戳刺長矛"] = {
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
["虛無防護"] = {
1296408,
},
["搜索"] = {
1296412,
},
["剝落軟泥"] = {
1296415,
1299149,
},
["UNUSED 12.0.7 Showdowns - Naigtal - Event - Floating Shrooms - unlock - Grapple - level 1 (and 2)"] = {
1296421,
},
["克希斯的毀滅"] = {
1296435,
1296437,
},
["[DNT] Observation"] = {
1296442,
},
["組合豬肉"] = {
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
["躁動鎖定"] = {
1296458,
1296459,
},
["阿斯塔樂的苦痛"] = {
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
["中和的毒液凝塊"] = {
1296472,
},
["阿斯塔樂的標記"] = {
1296474,
},
["神秘快捷"] = {
1296480,
},
["神秘精準"] = {
1296485,
},
["神秘遲緩"] = {
1296487,
},
["復活之軀"] = {
1296490,
},
["竊魂強化"] = {
1296492,
1296552,
1296587,
},
["光幕罩氅"] = {
1296516,
},
["住宅區"] = {
1296528,
1319119,
1319120,
},
["中樞傳送門"] = {
1296530,
},
["風暴水域"] = {
1296538,
},
["蛋複製體消除"] = {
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
["不破律動"] = {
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
["烏拉特克信仰"] = {
1296714,
},
["浸血陷阱"] = {
1296727,
},
["倒數中！"] = {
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
["移轉原型毒液"] = {
1297011,
},
["尖牙衝刺"] = {
1296884,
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
["蓄積之力"] = {
1296930,
},
["斯陀頌恩天氣控制器"] = {
1296939,
},
["陰天"] = {
1296941,
},
["莫沙伊之令"] = {
1296975,
1297022,
1297024,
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
["裝備不齊！"] = {
1297020,
},
["淨化毒液爆發"] = {
1297021,
1297215,
},
["使用移位裝置"] = {
1297023,
},
["肚子餓！"] = {
1297032,
},
["[DNT] Collectible Get FP 037"] = {
1297266,
},
["Light - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1297039,
},
["[DNT] End Cutscene - Update Zone Auras and Phase Shift"] = {
1297040,
},
["光幕手持信標"] = {
1297041,
},
["點燃暗影火炬"] = {
1297043,
},
["點燃陰影火炬"] = {
1297044,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Spell Visual, Hovering Orb"] = {
1297057,
},
["閃現新星驅散"] = {
1297059,
},
["[DNT]Arena Trigger Visual"] = {
1297072,
},
["強化守護"] = {
1297073,
},
["重力猛擊"] = {
1297116,
1297117,
},
["阿曼尼靈魂"] = {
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
["狩獵：折磨"] = {
1297318,
1311952,
},
["神秘爆裂"] = {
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
["[DNT] 12.0.7 Showdowns - Ch1 Q03 - Final - Kill Credit"] = {
1297383,
},
["臨機應變之眼"] = {
1297386,
},
["致命一擊之眼"] = {
1297387,
},
["加速之眼"] = {
1297388,
},
["精通之眼"] = {
1297389,
},
["轉移秘法"] = {
1297390,
},
["殺戮之途"] = {
1297414,
1298343,
1298344,
1299540,
1299592,
1301227,
},
["跟隨飛行路線 - 開拓角"] = {
1297419,
},
["跟隨飛行路線 - 烈風海岸"] = {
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
["回去安息"] = {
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
["灌注虛無"] = {
1297591,
},
["[DNT] Spell Override - Infuse with Void"] = {
1297592,
},
["[DNT] Dummy Cast"] = {
1297595,
},
["豐足聖壇"] = {
1297609,
1297610,
},
["延遲消亡"] = {
1297618,
},
["一擊必殺"] = {
1297621,
},
["靈魂編織"] = {
1297633,
1303916,
1309624,
},
["黑化靈魂寶石"] = {
1297635,
},
["[DNT] Climb Ladder override"] = {
1297640,
},
["梯子教育"] = {
1297643,
},
["團結防禦"] = {
1297644,
1297645,
1297646,
1300175,
},
["擴散烈焰"] = {
1314061,
},
["哈謝之儀"] = {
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
["懲戒揮擊"] = {
1297675,
1297677,
},
["懲戒之力"] = {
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
["治療波圖騰"] = {
1297764,
},
["[DNT] Abundance - Area Trigger"] = {
1297768,
},
["豐足 - 飛彈"] = {
1297770,
},
["[DNT] Abundance - Area Trigger Visual"] = {
1297771,
},
["喚醒靈魂護衛"] = {
1297772,
},
["突發割裂"] = {
1297779,
1297780,
1297781,
},
["光榮豐足！"] = {
1297788,
1299207,
},
["纏魂者共鳴"] = {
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
["爪鉤知識"] = {
1297804,
},
["[DNT]Shield Visual"] = {
1297805,
},
["敦敦的奇異之形"] = {
1297815,
},
["寵物保護者免疫"] = {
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
["蛇蛋破壞"] = {
1297850,
},
["光幕鉤吊射擊"] = {
1297853,
1302777,
},
["[DNT] Interact Blocker"] = {
1297855,
},
["弄破孢子浮標"] = {
1297857,
},
["可弄破孢子浮標"] = {
1297858,
},
["虛無扭曲"] = {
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
["豐足豐碩"] = {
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
["輕輕著陸"] = {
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
["爆發蟾蜍毒素"] = {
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
["霜心毒液"] = {
1298011,
1298137,
1305912,
1305914,
},
["幻魅孢子毒素"] = {
1298052,
1298149,
1305920,
1305924,
},
["召喚探究機器人8002型"] = {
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
["『靈魂尖牙』賈斯拉哲"] = {
1305366,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Periodic > Missile Targeting Aura"] = {
1298086,
},
["搬運阿曼尼路障木材"] = {
1298088,
},
["測試主要平台毀滅"] = {
1298096,
},
["[DNT] Generic Timer (30 sec)"] = {
1298098,
},
["加入大副大副涅馬的船員行列"] = {
1298099,
},
["[DNT] Generic Timer Expired"] = {
1298100,
},
["百分之10生命力"] = {
1298115,
},
["Kill Credit x1 (DNT)"] = {
1298129,
},
["[DNT] Generic Timer (3 mins)"] = {
1298136,
},
["精英監督者"] = {
1298148,
},
["精英領域 - 黑星軍團"] = {
1298150,
},
["精英領域 - 扭曲騎兵"] = {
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
["鱗縛使者之笛"] = {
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
["小魚回饋"] = {
1298228,
},
["衛爾世界任務"] = {
1298232,
},
["奈格塔世界任務"] = {
1298233,
},
["[DNT] Quest Complete: World Boss Heroic - Val"] = {
1298234,
},
["[DNT] Quest Complete: World Boss Heroic - Naigtal"] = {
1298235,
},
["領域"] = {
1298244,
},
["冰川命令"] = {
1298248,
},
["穿刺命令"] = {
1298249,
},
["咻"] = {
1298258,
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
["染疫斬切"] = {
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
["毒液屏障"] = {
1298372,
},
["盤蛇祭壇褻瀆"] = {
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
["閱讀阿曼尼石板"] = {
1298382,
1303897,
},
["腐化毒素"] = {
1298395,
},
["保衛者壁壘"] = {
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
["腐蝕勝利"] = {
1298432,
},
["魔精爆發"] = {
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
["彈跳2"] = {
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
["分岔吐息"] = {
1298603,
},
["慢慢放鬆"] = {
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
["哈謝的指揮"] = {
1298647,
1298656,
},
["Dezi's Emetic Created - Push Loot [DNT]"] = {
1298652,
},
["傳送至奈格塔"] = {
1298653,
1298655,
},
["傳送至衛爾"] = {
1298657,
1298658,
},
["飛斧彈幕"] = {
1298668,
1298669,
1298670,
1298762,
1298765,
},
["殘餘代償"] = {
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
["沉重揮擊"] = {
1298789,
},
["盧瑪的傳送文卷"] = {
1298793,
1299297,
},
["易變毒素"] = {
1298812,
},
["法拉克斯衝鋒"] = {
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
["托加拉的祝福"] = {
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
["迴旋砲"] = {
1298926,
},
["同步響尾"] = {
1298931,
1298935,
},
["12.1 Delves - HexTrolls01 - V04 - Intro NPC: Talk to Me + Area Trigger"] = {
1298937,
},
["變成敦敦"] = {
1298943,
1299019,
},
["尾鐮"] = {
1298949,
},
["敦敦變身"] = {
1298950,
},
["砲彈手195"] = {
1298954,
},
["說服洛摩斯"] = {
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
["躍步符文"] = {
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
["硬化程序"] = {
1298989,
},
["重生影芽項圈"] = {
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
["12.1 Delves - HexTrolls01 - V04 - Chest, Gauntlet: Summon"] = {
1299028,
},
["12.1 Delves - HexTrolls01 - V04 - Chest, Gauntlet: Interact, Missile"] = {
1299029,
},
["傳說級讓我單挑他：阿茲塔瑞"] = {
1299041,
1299681,
},
["烏拉特克的壁壘"] = {
1299043,
},
["混沌撞擊"] = {
1299077,
1299078,
},
["造型 - 特殊坐騎（附帶目標）"] = {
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
["兇猛躍擊"] = {
1299125,
1299133,
},
["12.1 Delves - HexTrolls01 - V04 - Rune Chest: Targeting"] = {
1299152,
},
["淨化火焰目標"] = {
1299183,
1299198,
1299229,
1299231,
},
["為我殺敵！"] = {
1299217,
},
["皮皮裝飾"] = {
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
["豐足- 返回飛彈"] = {
1299254,
},
["恐怖斬首"] = {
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
["Q2視覺效果"] = {
1299304,
},
["Quest Completion Clone Event Spell - Ruma's Satchel Teleport VFX [DNT]"] = {
1299305,
},
["仲夏節顯示"] = {
1299311,
1299912,
1299928,
},
["[DNT] Cleansing Progress in Scenario"] = {
1299312,
},
["查看長矛門"] = {
1299319,
},
["12.1 Delves - HexTrolls01 - V04 - Intro NPC: End Second Taxi"] = {
1299320,
},
["踢球"] = {
1299338,
},
["召喚豐足寶物"] = {
1299386,
1299387,
1299388,
},
["眼鏡蛇尖牙"] = {
1299389,
},
["攜帶護杖"] = {
1299394,
},
["劫毀"] = {
1299405,
},
["眼鏡蛇劈斬"] = {
1299409,
},
["[DNT] Val - Impotus - Post-Questline Title Change"] = {
1299412,
},
["修復結界"] = {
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
["晶格束縛繫鏈"] = {
1299457,
1299458,
1299543,
},
["雨傘反制"] = {
1299459,
},
["首領在階段之間恢復生命力"] = {
1299472,
},
["首領階段零生命力"] = {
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
["生物詞綴"] = {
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
["黑暗物質支配"] = {
1299496,
1299497,
},
["逐日者萬象儀幻象"] = {
1299503,
1300727,
},
["遠古審判"] = {
1299506,
},
["小蘑菇人"] = {
1299508,
},
["光幕爐火信標"] = {
1299514,
},
["光幕召回信標"] = {
1300188,
1300189,
},
["劇毒心臟"] = {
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
["豐足地底幣"] = {
1299537,
},
["豐足夥伴經驗值"] = {
1299553,
},
["豐足裝飾"] = {
1299554,
},
["豐足補給品"] = {
1299555,
},
["生命耗損"] = {
1299572,
},
["詛咒之地與水域"] = {
1299580,
},
["[DNT] Kite Ping"] = {
1299599,
},
["訊息"] = {
1299603,
1299649,
1299652,
1299653,
1299654,
1299655,
},
["池化毒液"] = {
1299619,
},
["水池"] = {
1299690,
},
["釋放阿曼尼靈魂"] = {
1299704,
1299706,
1299708,
1299709,
1299712,
1299747,
1299748,
},
["資料解密模擬器"] = {
1299723,
},
["纏魂者詛咒"] = {
1303159,
},
["推！"] = {
1299751,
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
["劇毒孵育"] = {
1299759,
1299760,
1299761,
1299762,
1299763,
1300011,
},
["母親的恩澤"] = {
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
["從受詛咒的遺物傳送回來"] = {
1299774,
},
["巨熊暴怒"] = {
1299828,
1299955,
1299959,
1300045,
1300769,
1304641,
1305055,
},
["火花漩渦"] = {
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
["投擲圓盤"] = {
1299903,
},
["惡魔之秘：選擇噬滅專精"] = {
1299931,
},
["復仇猛襲"] = {
1299940,
},
["燃燒核心"] = {
1299975,
},
["烏拉特克頭部隱沒"] = {
1299977,
},
["不朽盤繞"] = {
1299988,
1300514,
1300521,
1300524,
1300976,
1301030,
1303157,
},
["Cosmetic - UseStanding Breakable (Holy)"] = {
1300007,
},
["召喚加爾馮"] = {
1300041,
},
["受到加爾馮保護"] = {
1300042,
1300159,
},
["召喚蕾塔卡"] = {
1300056,
},
["被蕾塔卡的存在所溫暖"] = {
1300057,
1300160,
},
["烏拉特克石化蜥蜴"] = {
1300061,
},
["暗影計謀"] = {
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
["掠食者的狡詐"] = {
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
["持續召喚測試"] = {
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
["滲液踐踏"] = {
1300166,
},
["梵陀符文：腐沼"] = {
1300173,
1300174,
},
["RP對話泡泡"] = {
1300208,
1302719,
1302722,
},
["[DNT] Talking Head Conversation Root of Survival"] = {
1300213,
},
["流動元素"] = {
1300219,
},
["鑽地震動"] = {
1300227,
1300228,
},
["吞噬之力"] = {
1305376,
},
["黑暗綻放"] = {
1300260,
1300261,
},
["Ohn'ahran Plains Endeavor [DNT]"] = {
1300295,
},
["放下大顆的蛋"] = {
1300324,
},
["飢饞滅鱗"] = {
1300325,
1303405,
},
["阿奇爾森之印"] = {
1300348,
1313723,
1313740,
},
["[DNT] Send Soul"] = {
1300363,
},
["無情騎士的力量"] = {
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
["匯聚的風暴"] = {
1300374,
1300376,
1301993,
1304644,
},
["空閒的警戒兵"] = {
1300386,
},
["證明"] = {
1300397,
},
["充能唾沫"] = {
1301229,
1301552,
},
["[DNT] Vine Grip Movement Force"] = {
1300421,
},
["雕刻利刃"] = {
1300463,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Stake: Spawn, FX"] = {
1300476,
},
["孢子俯衝"] = {
1300482,
},
["滲液淤泥"] = {
1300486,
},
["[DNT] Showdowns - Val - Ch1 Q03 - On Abandon (JTL)"] = {
1300487,
},
["[DNT] Ping Soul Guardian"] = {
1300492,
},
["惡意狩獵"] = {
1300503,
1308781,
},
["傳送至階段03起始點。"] = {
1300533,
1300534,
1300583,
1300584,
},
["[DNT] Salty Souvenir - In Position"] = {
1300535,
1300537,
1300539,
},
["[SNT] 鹽蝕紀念品"] = {
1300542,
},
["給予的恩澤"] = {
1300559,
},
["恩澤飛彈"] = {
1300572,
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
["取消相關任務"] = {
1300645,
},
["蓄勢猛擊"] = {
1300670,
},
["[DNT] Mosquito Cosmetic"] = {
1300673,
1303889,
},
["復仇盾牌"] = {
1300681,
},
["[DNT] Reform Boss Cosmetic"] = {
1300683,
1305417,
},
["血腥責難"] = {
1300690,
},
["蓄勢待發：爆裂射擊"] = {
1300701,
},
["暗影鞭笞者"] = {
1300702,
},
["測試移除蛋"] = {
1300741,
},
["[DNT] Place Tomalley"] = {
1300745,
},
["召喚將至的恩澤"] = {
1300756,
},
["指示將至的恩澤"] = {
1300757,
},
["[DNT] Self-Stacking Slow"] = {
1300788,
},
["[DNT] Self-Stacking Slow (vehicle hierarchy target)"] = {
1300790,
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
["[DNT] Open Player Choice"] = {
1300826,
},
["熄滅薰香"] = {
1300836,
},
["測試幽魂之纏位置"] = {
1300845,
},
["[DNT] Scenario Paused"] = {
1300852,
},
["[DNT] Offered Escape"] = {
1300854,
},
["腐化生命力"] = {
1300869,
1300879,
1301021,
1301025,
1301026,
1301027,
1301029,
},
["毒牙儀式"] = {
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
["重新配置中…"] = {
1300889,
},
["淨化生命力"] = {
1300906,
1302857,
1302859,
1303134,
1303138,
1303148,
1314094,
1314095,
},
["吞噬生命力"] = {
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
["膿血奔流"] = {
1300980,
1300982,
1300997,
1308540,
},
["競技場面具"] = {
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
["膿血之池"] = {
1301052,
},
["[DNT] Reapply Splash!"] = {
1301055,
},
["成就死亡之觸"] = {
1301056,
},
["召喚固化毒蛇毒液"] = {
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
["八重蝕影"] = {
1301108,
1305870,
1305873,
1310731,
},
["[DNT]Impact Check"] = {
1301109,
},
["冥河咆哮"] = {
1301110,
},
["摧毀中…"] = {
1301132,
},
["[DNT] Jump Back 4 yd (high)"] = {
1301134,
},
["穢邪神化"] = {
1301295,
1329236,
},
["嗜血教徒"] = {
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
["暗影蛻皮"] = {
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
["劇毒獻祭"] = {
1301192,
1301631,
1301646,
1301652,
},
["號外！"] = {
1301228,
1302370,
},
["[DNT] Promoter Credit"] = {
1301238,
1319153,
},
["瑟沙利斯的痛苦"] = {
1301245,
1301254,
1301256,
},
["[DNT] Miniboss Totem Interact"] = {
1301246,
},
["腐蝕贈禮"] = {
1301266,
1304849,
1306440,
1310675,
1311162,
1311607,
},
["腐蝕寶典"] = {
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
["血污利爪"] = {
1301286,
},
["賈納雷的靈魂"] = {
1301289,
1301344,
},
["12.1 Delves - Ethereals02 - V04 - Taxi, Entrance: Cancel Aura"] = {
1301297,
},
["12.1 Delves - Ethereals02 - V04 - Taxi, Midpoint: Cancel Aura"] = {
1301302,
},
["懼高"] = {
1301304,
1301323,
1301325,
1301327,
1313538,
1321888,
},
["[DNT] Boss Controller"] = {
1301306,
1314903,
1314906,
},
["[DNT] Arena Controller"] = {
1301307,
},
["怪物召喚物"] = {
1301360,
1301363,
1301364,
1301365,
1322493,
},
["阿曼尼庇護"] = {
1301376,
1301380,
1301394,
},
["[DNT] Free Miniboss"] = {
1301377,
},
["[DNT] Bumper Blocker"] = {
1301399,
},
["削骨者"] = {
1301413,
1301416,
1301507,
1301508,
1301509,
},
["[DNT] Large Rock Interact [3]"] = {
1301473,
},
["燙手山芋"] = {
1301477,
},
["詛咒礦床"] = {
1301480,
},
["詛咒明亮銀礦"] = {
1301486,
},
["詛咒輝煌銅礦"] = {
1301492,
},
["詛咒晦影錫礦"] = {
1301494,
},
["超載詛咒礦床"] = {
1301495,
},
["毒素創造"] = {
1301498,
},
["[DNT] Spawn Ignedus"] = {
1301502,
},
["虛無群怪"] = {
1301511,
1301793,
1301794,
1302096,
1302098,
1310729,
},
["12.1 Delves - Ethereals02 - V04 - Waygate: Spawn [FX]"] = {
1301543,
},
["池化毒液箭"] = {
1301595,
},
["鬆脫的牙齒"] = {
1301586,
},
["開始鬼魅儀式"] = {
1301596,
1301597,
},
["12.1 Curse Surge - Ritual Pole 3 Active - 2. Aura"] = {
1301610,
},
["熾熱破片"] = {
1301619,
},
["詛咒草藥"] = {
1301643,
},
["詛咒鉑葉草"] = {
1301647,
},
["詛咒杜根草"] = {
1301649,
},
["詛咒法力百合"] = {
1301651,
},
["詛咒血棘"] = {
1301654,
},
["詛咒靜心花"] = {
1301655,
},
["超載詛咒草藥"] = {
1301657,
},
["[DNT] Pathway Rock Bumper FX"] = {
1301660,
},
["守門員"] = {
1301666,
1301671,
1301687,
},
["收割鮮血"] = {
1301686,
1301689,
},
["祝福聖言"] = {
1301732,
1301739,
},
["空中之眼"] = {
1301740,
},
["[DNT] Spawn Health Pickup - 3"] = {
1301801,
},
["心臟防禦"] = {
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
["嗜血之斧"] = {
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
["寵物救援"] = {
1301889,
1323513,
},
["[DNT] Recently Dreadmarched Aura"] = {
1301895,
},
["重獲腐化"] = {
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
["阿曼尼，來吧！"] = {
1302036,
},
["Test Thisalee And Zen'Tabra Scene (DNT)"] = {
1302044,
},
["血腥反芻"] = {
1302047,
},
["第三循環"] = {
1302055,
},
["[DNT] Venom Pool"] = {
1302058,
},
["第二循環"] = {
1302060,
},
["第一循環"] = {
1302061,
},
["[DNT] Darkness - Room Atmosphere"] = {
1302074,
},
["踹人…"] = {
1302080,
},
["遊蕩的幽靈"] = {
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
["|cnIQ4:星雲虛無之核|h|R"] = {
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
["點心！"] = {
1302149,
1302150,
1302159,
1302163,
},
["哈謝離去"] = {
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
["放置多頭蛇誘餌"] = {
1302234,
},
["Key to the Arcantina - KM Test [DNT]"] = {
1302235,
},
["祈禱"] = {
1302243,
},
["萬象儀對開本"] = {
1302265,
},
["折磨高漲"] = {
1302287,
1302289,
},
["吸收弱者"] = {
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
["虛無編織"] = {
1302335,
},
["[DNT] Club Promoted"] = {
1302373,
},
["[DNT] Remove Auras from Vehicle"] = {
1302377,
},
["造訪海底旅店！"] = {
1302395,
1302396,
},
["Generic - Kneel (Dismount, breaks on movement/combat/damage, Channeled) [DNT]"] = {
1302483,
},
["生而飄浮"] = {
1302494,
},
["烏拉特克之絆"] = {
1302504,
1302505,
1303189,
1303347,
},
["瓦麗拉的講述"] = {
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
["以太黑暗"] = {
1302519,
},
["瘟疫泡沫波動防護"] = {
1302520,
},
["[DNT] Corruption Stacks Hack Aura"] = {
1302523,
},
["12.1 Delves - HexTrolls01 - V04 - Rune, Intro: Interact [no cast]"] = {
1302531,
},
["獲得腐化"] = {
1302546,
},
["導體"] = {
1302550,
},
["<DNT> 100"] = {
1302575,
},
["惡性黏液"] = {
1302686,
1303473,
},
["<DNT> 200"] = {
1302579,
},
["詛咒毒素"] = {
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
["暮光遮罩"] = {
1302590,
1302592,
},
["瘴氣噴泉"] = {
1302831,
1302840,
1303476,
},
["暗邪衝鋒"] = {
1302619,
},
["烏拉特克祝福"] = {
1302646,
},
["離開故事"] = {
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
["兇暴射擊"] = {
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
["12.1 Delves - HexTrolls01 - V04 - Spellstorm Rift: FX"] = {
1302821,
},
["羅亞鎖定"] = {
1302823,
},
["[DNT] Visible"] = {
1302830,
},
["[DNT]Fire Venom Orbs"] = {
1302839,
},
["毒性燃燒"] = {
1302842,
},
["[DNT] Apply Small Magnet"] = {
1302851,
},
["羅亞鎖定：哈拉齊"] = {
1302860,
},
["羅亞鎖定：阿奇爾森"] = {
1302861,
},
["羅亞鎖定：賈納雷"] = {
1302862,
},
["羅亞鎖定：納羅拉克"] = {
1302863,
},
["穿刺突破"] = {
1302872,
},
["駕，騾子！"] = {
1302879,
},
["劇毒怒吼"] = {
1302884,
1302917,
},
["[DNT] Impotus Cage Despawn"] = {
1302889,
},
["[DNT] Swap Brazier Model to On"] = {
1302912,
},
["點燃賈納雷火盆"] = {
1302928,
1308381,
},
["輝煌壁壘"] = {
1302952,
},
["扭動看守者"] = {
1302965,
},
["<DNT> - In warning trigger"] = {
1302967,
},
["擠出毒液"] = {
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
["狩獵：島嶼詛咒"] = {
1302988,
},
["[DNT] Cosmetic - Eat Meat"] = {
1303025,
},
["參與"] = {
1303032,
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
["賈克圖的詛咒"] = {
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
["空中潰擊"] = {
1303101,
1303105,
1303108,
1303111,
1303115,
1303120,
},
["島嶼的祝福"] = {
1303107,
},
["[DNT]Pedestal Stalker Highlight Left"] = {
1303127,
},
["正在啟動職業"] = {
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
["神聖輝光"] = {
1303168,
1303169,
1313963,
1314098,
1314099,
},
["梵陀符文：『纏魂者』尼札利"] = {
1303172,
1303180,
},
["梵陀符文：埋葬衛哨"] = {
1303173,
1303181,
},
["梵陀符文：托爾托探險者"] = {
1303174,
1303182,
},
["梵陀符文：伐許尼克"] = {
1303175,
1303183,
},
["梵陀符文：司佐拉"] = {
1303176,
1303184,
},
["梵陀符文：梵克胡與艾司拉茲"] = {
1303177,
1303185,
},
["梵陀符文：祖爾詹"] = {
1303178,
1303186,
},
["梵陀符文：烏拉特克"] = {
1303179,
1303187,
},
["在海岸邊尋找追尋者！"] = {
1303203,
1303206,
},
["燃燒祭品"] = {
1303221,
1303225,
},
["神秘祭品"] = {
1303259,
},
["金輝毀滅"] = {
1303268,
1303283,
1303288,
},
["[DNT] Time Remaining"] = {
1303277,
},
["毒蛇之道"] = {
1303279,
},
["[DNT] Timer Removal"] = {
1303281,
},
["疾速流動"] = {
1303284,
},
["遮蔽迷霧"] = {
1303285,
},
["KC：戰利品"] = {
1303287,
},
["蛇之創生"] = {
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
["靈魂囚牢造型"] = {
1303349,
},
["[DNT] Clear Buffs"] = {
1303352,
},
["灼熱黃金"] = {
1303372,
},
["鋒銳壁壘"] = {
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
["個人最佳紀錄"] = {
1303395,
},
["製作窗：盛宴"] = {
1303404,
},
["缺陷：弱化"] = {
1303410,
},
["石化釘刺"] = {
1305163,
},
["回到原點"] = {
1303438,
},
["舒適營火"] = {
1303439,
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
["血紅怨恨"] = {
1303479,
},
["丟臉的表現"] = {
1303494,
},
["凶狠刺擊"] = {
1303496,
},
["生成面板"] = {
1303524,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Tower to Stake, Double Beam"] = {
1303527,
},
["擊退免疫"] = {
1303536,
},
["毒素傳送門"] = {
1303547,
},
["移轉迅刃"] = {
1303548,
},
["空中孢子"] = {
1303550,
},
["脫落外皮"] = {
1303601,
1303611,
1306480,
},
["光鑄鉤槍"] = {
1303597,
},
["法力熔爐移位裝置網路"] = {
1303600,
},
["傳送門橋接器"] = {
1303602,
},
["裂隙躍遷器"] = {
1303604,
},
["魔科技學家製品"] = {
1303605,
},
["[DNT] Maintain Summon: Pamphlet Vehicle"] = {
1303628,
1303629,
},
["海中翹楚"] = {
1303630,
},
["蛋成長茁壯"] = {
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
["[DNT] Fire Beam Channel"] = {
1303825,
},
["攜帶雕刻刀"] = {
1303828,
},
["拋擲泥土"] = {
1303831,
},
["擦洗地板（用刷子+泡泡）（精靈）"] = {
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
["野蠻怒吼"] = {
1303951,
},
["躁動束縛"] = {
1303955,
},
["[DNT] Green Shader"] = {
1303970,
},
["Flag Fishing Daily Blocker [DNT"] = {
1303993,
},
["毒液龍捲風"] = {
1303995,
},
["Flag Fishing Daily Blocker + Clear All Quests [DNT]"] = {
1304011,
},
["鬼靈再生"] = {
1304498,
1311082,
},
["螫心"] = {
1304035,
},
["難言恐懼"] = {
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
["[DNT] Keep Players In Combat"] = {
1304214,
},
["[dnt] gardener loop - spade dig"] = {
1304218,
},
["[DNT] Grid Test Spell"] = {
1304283,
},
["惡意腫瘤視覺光環"] = {
1304329,
},
["毒性尖嘯"] = {
1304373,
1304374,
},
["鮮血拒斥"] = {
1304378,
},
["測試階段轉換中場01 -> 階段02"] = {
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
["生成阻擋"] = {
1304621,
1306001,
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
["滲漏踐踏"] = {
1304839,
},
["鬼靈競技場"] = {
1304852,
1306600,
},
["AI Brains - Attack 1H Breakable (DNT)"] = {
1304855,
},
["鬼靈鬥士"] = {
1304856,
},
["哈謝隱沒"] = {
1304891,
},
["哈謝浮現"] = {
1304896,
},
["附身甕"] = {
1304919,
},
["虛無之痕"] = {
1304949,
},
["Follow Leaf Trail (DNT)"] = {
1304958,
},
["領袖氣場"] = {
1305007,
1305008,
},
["駕馭腐蝕"] = {
1305026,
},
["[DNT] Miniboss Door Locked FX"] = {
1305060,
},
["[DNT] Miniboss Door Unlocked FX"] = {
1305062,
},
["鬼靈之風"] = {
1305075,
},
["飛靈之火"] = {
1329030,
},
["育主"] = {
1305084,
},
["寶庫奔走"] = {
1305107,
},
["軟泥召引"] = {
1305120,
},
["滿臉驕傲"] = {
1305147,
},
["海中"] = {
1305160,
},
["盤繞祝福"] = {
1305165,
},
["地鑄打擊"] = {
1305215,
},
["阿曼尼鼓舞"] = {
1305218,
},
["地動打擊"] = {
1305223,
1305225,
},
["胃袋翻騰"] = {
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
["毒液贈禮"] = {
1305348,
},
["12.1 Delves - TwilightsBlade02 - V02 - Crypt Door: Spawn [FX]"] = {
1305349,
},
["阿拉希兒童目標02"] = {
1305370,
},
["[DNT]Pedestal Stalker Highlight Intro"] = {
1305373,
},
["吞噬碎肉"] = {
1305374,
},
["腐蝕暴風"] = {
1305382,
1305383,
1305385,
1305386,
1305387,
1305404,
1305407,
},
["地底破壞"] = {
1313472,
},
["[DNT]Poison Tornado"] = {
1305406,
},
["[DNT] Create Grant Vine Grip Trigger"] = {
1305423,
},
["最後聖光"] = {
1308834,
1317724,
},
["光輝恩典"] = {
1305428,
},
["驅散黑暗"] = {
1305430,
},
["淬毒步法"] = {
1305440,
},
["靈翼升空"] = {
1305613,
},
["隱藏死亡觸發"] = {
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
["協助呼喚"] = {
1305655,
1305716,
},
["無定毒液囊"] = {
1305678,
1305710,
1305714,
1305717,
1305720,
},
["破壞視覺效果"] = {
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
["狂戰士協助傳送V2"] = {
1305707,
},
["劇毒血小板"] = {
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
["鮮血降臨"] = {
1305821,
1305825,
},
["凝結箭"] = {
1305826,
1305832,
1307614,
},
["毒蛇踐踏"] = {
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
["彼界境地的低語"] = {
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
["嗜血爪牙"] = {
1305933,
},
["[DNT] Large Rock Interact [2]"] = {
1305935,
},
["烏拉特克之子旌旗"] = {
1305961,
},
["[DNT] Out of Combat AreaTrigger Aura"] = {
1305970,
},
["[DNT] Out of Combat Boulder Toss Periodic Aura"] = {
1305971,
},
["滲液刺鰭魚"] = {
1305972,
1305984,
},
["咯咯笑顱骨"] = {
1305973,
1305985,
},
["怪誕鱘魚"] = {
1305975,
1305986,
},
["多眼比目魚"] = {
1305976,
1305987,
},
["星雲虛無之核"] = {
1305977,
},
["雙頭狙擊魚"] = {
1305978,
1305988,
},
["憎惡鮟鱇魚"] = {
1305979,
1305989,
},
["巨龍崛起標誌"] = {
1305981,
},
["[DNT] Uncoiling"] = {
1306010,
},
["[DNT] Soul Transfer"] = {
1306012,
},
["測試觸發法術"] = {
1306018,
},
["[DNT] Pathway Visual"] = {
1306066,
},
["放下巨石"] = {
1306071,
1311720,
1311721,
},
["野蠻風爆"] = {
1306074,
},
["孤立小鬼爆破"] = {
1309532,
},
["頭銜：聖光忠僕"] = {
1306123,
1307647,
},
["地裂崩引移除指示"] = {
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
["邋遢食客"] = {
1306226,
1306227,
1306307,
1306330,
},
["凋零彈射"] = {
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
["召喚阿茲塔瑞的迴響"] = {
1306256,
},
["庫爾吉的恩典"] = {
1306259,
1306260,
},
["沉重步伐"] = {
1306278,
},
["全新毒液"] = {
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
["摧毀中央平台的蛋"] = {
1306334,
},
["[DNT] Talking - Stage 02"] = {
1306343,
},
["不站立"] = {
1306348,
},
["思考"] = {
1306360,
},
["附身碗"] = {
1306365,
},
["Bowl Vehicle Visuals [DNT"] = {
1306367,
},
["潑灑"] = {
1306372,
},
["Spill [UNUSED]"] = {
1306377,
},
["出生飢渴"] = {
1306382,
1306383,
},
["完成任務「稜彩潛能」"] = {
1306427,
},
["[DNT] Ghostly Visage"] = {
1306435,
},
["擁有火炬"] = {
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
["妖術：龍鷹"] = {
1306489,
1306491,
1307029,
},
["收集阿曼尼鍛造大師戰刃"] = {
1306496,
},
["收集阿曼尼鍛造大師架子"] = {
1306497,
},
["收集附魔永歌鱒魚"] = {
1306500,
},
["收集盤繞阿曼尼鉤槍"] = {
1306501,
},
["收集精製船長酒瓶"] = {
1306502,
},
["收集蒼穹飾羽野地油燈"] = {
1306503,
},
["收集穿透阿曼尼青金石"] = {
1306504,
},
["收集拉伸蛇皮架子"] = {
1306509,
},
["收集莫比掛飾"] = {
1306510,
},
["收集托爾托吊袋"] = {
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
["完美處決"] = {
1306624,
},
["紫色房屋染料"] = {
1306629,
},
["咒毒碎片"] = {
1306630,
},
["12.1 Ulatek - L01 - Ground Pearl - Aura"] = {
1306633,
},
["黑色房屋染料"] = {
1306642,
},
["擊敗毒蛇"] = {
1306643,
},
["[DNT]Zul'jan Transform"] = {
1306649,
},
["娜庫菈的護符"] = {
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
["喚波"] = {
1306673,
1306674,
1309613,
},
["踐踏偵測器"] = {
1306688,
1310034,
1311983,
},
["托爾托帳本"] = {
1306716,
},
["[DNT]Mor'zahi Possession"] = {
1306741,
1306745,
},
["惡意圖騰"] = {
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
["窩巢傳送門"] = {
1306774,
},
["跳躍衝鋒至定點"] = {
1306782,
},
["[DNT]Beams To Coffins"] = {
1306791,
},
["藍色房屋染料"] = {
1306796,
},
["棕色房屋染料"] = {
1306797,
},
["綠色房屋染料"] = {
1306799,
},
["橘色房屋染料"] = {
1306801,
},
["紅色房屋染料"] = {
1306802,
},
["白色房屋染料"] = {
1306803,
},
["黃色房屋染料"] = {
1306804,
},
["哈拉齊之印"] = {
1306805,
1313741,
},
["納羅拉克之印"] = {
1306806,
1313739,
},
["[DNT] Punch Tree"] = {
1306807,
},
["賈納雷之印"] = {
1306808,
1313724,
},
["[DNT]Mummy Spawning"] = {
1306809,
},
["恢復之風"] = {
1306823,
},
["破土衝擊"] = {
1306830,
1306831,
},
["不穩定的虛無能量"] = {
1306843,
},
["養貝者"] = {
1306848,
1306849,
1306850,
1306851,
},
["劇毒返回藥水"] = {
1306865,
},
["殘破的托爾托卷軸"] = {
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
["閃金鎮"] = {
1306886,
},
["[DNT]Zul'jan Sacrifice Nova"] = {
1306887,
},
["階段2結束"] = {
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
["小型魚類"] = {
1306999,
1307046,
},
["蟲群！"] = {
1307010,
},
["[DNT] Masked"] = {
1307012,
},
["亞基精英"] = {
1307015,
},
["織網者"] = {
1307017,
},
["[DNT]Orweyna Transform"] = {
1307034,
},
["靈魂生成效果"] = {
1307041,
},
["[DNT] Melee Damage Down"] = {
1307064,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman, Long Ramp, Right: Periodic"] = {
1307069,
},
["掠奪武器"] = {
1307085,
},
["貪婪之重"] = {
1307091,
},
["[DNT] Stir Pot"] = {
1307094,
},
["天降巨石"] = {
1307102,
1307108,
1307142,
1307150,
},
["召喚眼鏡蛇"] = {
1307122,
1307147,
},
["召喚幼蛇"] = {
1307133,
1307135,
},
["捕獵者的矯捷"] = {
1307141,
},
["穩健自若"] = {
1307145,
},
["Jeytha Dummy 02 (DNT)"] = {
1307149,
},
["Labyrinth Seamless Transfer Screen Effect (DNT)"] = {
1307158,
},
["枯燥文獻"] = {
1307164,
},
["飛舞毒牙"] = {
1307169,
1307280,
},
["[DNT] Candle"] = {
1307219,
1307651,
},
["女祭司治療術"] = {
1307233,
},
["Cosmetic Holy Healing Touch Effect (Self)"] = {
1307249,
},
["懲戒打擊"] = {
1307281,
},
["地脈光束"] = {
1307422,
},
["Trigger Jeytha 02"] = {
1307355,
},
["快把它弄掉！"] = {
1307357,
},
["放聲尖叫"] = {
1307360,
},
["外洩"] = {
1307374,
1307378,
1307380,
1307381,
},
["[DNT] Ignited"] = {
1307377,
},
["加入烏拉特克之心的佇列"] = {
1307382,
},
["[DNT] Taplist Participant Ping"] = {
1307413,
},
["[DNT] Nearby Players are Active"] = {
1307414,
1307415,
},
["帳款付清"] = {
1307424,
},
["[DNT] Fare Paid - Hub"] = {
1307429,
},
["狂熱猛襲"] = {
1307438,
1307539,
1307542,
1307550,
1312370,
1312371,
1312372,
1312374,
},
["好戰的方陣兵"] = {
1307440,
1308807,
1320422,
1320468,
1320886,
},
["不滅詠唱"] = {
1307522,
1307525,
1307528,
},
["[DNT] Fare Paid - East"] = {
1307456,
},
["成就啟用"] = {
1307458,
},
["[DNT] Fare Paid - Center"] = {
1307459,
},
["精煉晶化玻璃|A:Professions-ChatIcon-Quality-12-Tier2:20:20|a"] = {
1307462,
},
["精煉暮罩石|A:Professions-ChatIcon-Quality-12-Tier2:20:20|a"] = {
1307466,
},
["[DNT] Amani Windcaller Crouching"] = {
1307472,
},
["[DNT] Spiritwalk Cosmetic Ping"] = {
1307477,
},
["12.1.5 Labyrinth - Breakable - Ice Wall - ZGS"] = {
1307495,
},
["擊破冰牆"] = {
1307533,
},
["12.1 Delves - TwilightsBlade01 - V04 - Boss: Spawn [FX]"] = {
1307534,
},
["燃燒面具"] = {
1307545,
},
["[DNT] Convert Water to Corruption"] = {
1307559,
},
["纏魂屏障"] = {
1307650,
},
["灼熱噴吐"] = {
1307603,
},
["顫動的蛋"] = {
1307633,
},
["[DNT]Kings' Rest Teleport To Entrance"] = {
1307634,
},
["無傷"] = {
1307636,
},
["死敵影響"] = {
1307638,
},
["干擾效應"] = {
1307643,
1309811,
},
["(DNT) Vaults of Atal'Utek"] = {
1307645,
},
["血騎士團長之刃"] = {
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
["競技場訓練場"] = {
1307766,
},
["Push Actionset - Send Event [DNT"] = {
1307769,
},
["鋒利戰斧套"] = {
1307775,
1307776,
},
["[DNT] Invisible Relocate"] = {
1307777,
1307783,
},
["黑暗轉移"] = {
1307795,
},
["Jeytha Dummy 03 (DNT)"] = {
1307821,
},
["劇毒狩獵"] = {
1307823,
},
["猛烈溢流"] = {
1307833,
},
["Jeytha Dummy 04 (DNT)"] = {
1307844,
},
["盤蛇島世界任務"] = {
1307877,
},
["儀式意外"] = {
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
["咒毒致命一擊"] = {
1317036,
},
["魚人填充娃娃"] = {
1307929,
},
["傳遞填充娃娃"] = {
1307930,
1307932,
},
["開心"] = {
1307933,
},
["歡樂"] = {
1307934,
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
["阿杜馬提表揚令"] = {
1308010,
},
["光滑黏膩的格拉爾石"] = {
1308012,
},
["50磅重的午夜鮭魚"] = {
1308013,
},
["腐爛的虛無之鰭"] = {
1308014,
},
["群體孵育"] = {
1308038,
},
["[DNT] Cursed Curios - Scenario Entry - Scourge"] = {
1308062,
},
["集結推進"] = {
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
["亞基鑽地者"] = {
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
["詞綴判定"] = {
1308126,
},
["Test Fire Dest Cone"] = {
1308134,
},
["Test Fire Target Cone"] = {
1308135,
},
["蛛網魔物"] = {
1308139,
},
["Jeytha Dummy 07 (DNT)"] = {
1308150,
},
["夢境導體"] = {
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
["報復惡意"] = {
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
["喚醒子嗣"] = {
1308355,
},
["鮮血主教"] = {
1308368,
1322480,
1329151,
},
["相位迷失鏽栓火箭背包"] = {
1308395,
},
["Jetpack (With Flames - Cast From Vehicle)"] = {
1308407,
},
["取消：噴射背包"] = {
1308408,
},
["[DNT]Zul'jan Jump Charge"] = {
1308428,
1308431,
1308436,
},
["訓練場任務"] = {
1308434,
1308654,
},
["聆聽者"] = {
1308448,
1308653,
},
["12.1 Delves - All - Fungal Pharmacon, Spawner: Missile"] = {
1308498,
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
["狂野守護者靈魂"] = {
1308522,
},
["[DNT] Ral'kala Treasure Table Push"] = {
1308525,
},
["被驅逐的詛咒"] = {
1308538,
1308549,
},
["[DNT] Push Action Set Check"] = {
1308541,
1308545,
},
["屠殺坑洞"] = {
1308544,
},
["[DNT] Normal + Hard Unlock"] = {
1308554,
},
["暗影裂銀"] = {
1308745,
},
["Anim Replace - State_Ready1H"] = {
1308575,
},
["[DNT] Boss 2 Trash Creatures Stop Fighting WS"] = {
1308579,
},
["解纏之怒"] = {
1308583,
1308711,
},
["液態不死藥水"] = {
1308590,
1308594,
},
["世界首領傷害減免"] = {
1308596,
1308726,
},
["遠古寒霜"] = {
1308598,
},
["[DNT] Eat Heart"] = {
1308606,
},
["生成珠寶"] = {
1308613,
},
["蝕影碎片"] = {
1308671,
1308672,
1308673,
1314849,
},
["根怒猛襲"] = {
1308737,
1308747,
},
["團隊首領免疫 - 對淨化效果免疫"] = {
1308723,
},
["受威脅"] = {
1308724,
},
["驅除詛咒"] = {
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
["熾熱妖術面具魔寵"] = {
1308804,
},
["召喚熾熱妖術面具魔寵"] = {
1308805,
},
["過度透支"] = {
1308827,
},
["[DNT]Tortollans Spawn Checker"] = {
1308840,
},
["Exit Ghost Vehicle - Aura Check Cover Spell [DNT]"] = {
1308848,
},
["清除血雨"] = {
1308871,
},
["空無之門"] = {
1308872,
1308873,
1308878,
1308879,
},
["空無碎片"] = {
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
["冰凍妖術面具魔寵"] = {
1308967,
1309122,
},
["雷霆妖術面具魔寵"] = {
1308968,
},
["召喚雷霆妖術面具魔寵"] = {
1308972,
},
["召喚冰凍妖術面具魔寵"] = {
1308981,
1309121,
},
["阿塔烏特克寒風"] = {
1308984,
},
["無可逃避之握"] = {
1309006,
1309008,
},
["誘導軟泥怪"] = {
1309022,
},
["淨化中斷"] = {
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
["劇毒的珠寶匠底座"] = {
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
["腐蝕分泌物"] = {
1309174,
1309211,
1309218,
},
["烏拉特克的布道"] = {
1309222,
1309229,
1309261,
1309267,
1309366,
1309374,
1309375,
},
["毒惡囊腫"] = {
1309255,
},
["卓越劇毒石"] = {
1309282,
1309508,
},
["指揮官的防護"] = {
1309284,
1309285,
1318214,
1318215,
1318218,
},
["卓越劇毒鍛造"] = {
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
["反轉符咒"] = {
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
["窒息之蛇"] = {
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
["迷宮的旅程經驗值"] = {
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
["奇特"] = {
1309519,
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
["連環打擊"] = {
1309590,
1309591,
1309605,
1309621,
1309625,
},
["[DNT] Necro Beam Sky Pillar"] = {
1309626,
},
["清理魚"] = {
1309656,
},
["召喚逼近的突變巨獸 - 只有音效"] = {
1309707,
},
["[DNT] Binding Snare"] = {
1309716,
},
["毒惡突變體"] = {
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
["跪下並握住火炬"] = {
1309750,
},
["不安遺骸"] = {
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
["祝福之勝"] = {
1309826,
},
["紀念品支援"] = {
1309839,
},
["致命之箭"] = {
1309845,
1315058,
},
["Ping Er'inye [DNT]"] = {
1309859,
},
["阻止終局"] = {
1309963,
},
["儀式施法材料"] = {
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
["清潔溢出的蠟"] = {
1309960,
},
["清潔蠟"] = {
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
["受擾骸骨"] = {
1309983,
},
["突變藥劑"] = {
1310271,
},
["[DNT]Sarcophagus Room Door Open"] = {
1310016,
},
["扭曲詛咒"] = {
1310017,
},
["狂暴追擊"] = {
1310019,
},
["[DNT]Assign Left Doors With Entry String ID"] = {
1310024,
},
["聖物破裂"] = {
1310028,
1310031,
},
["傳送（離開戰鬥時）"] = {
1310035,
1310036,
1310037,
1310634,
},
["傳送（遭遇戰成功時）"] = {
1310038,
1310039,
1310040,
},
["[DNT] Necro Fade"] = {
1310065,
},
["呼喚蟲群"] = {
1310083,
},
["Daakajin Health Trigger"] = {
1310108,
},
["北部阿曼尼壁壘"] = {
1310125,
},
["追蹤照明彈"] = {
1310127,
1310130,
},
["[DNT] Book Channel"] = {
1310135,
},
["東部阿曼尼哨站"] = {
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
["腐蝕祭壇"] = {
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
["蟲巢之心爐石變形"] = {
1310241,
},
["[DNT] Read Book, Standing"] = {
1310246,
},
["急速覆凍"] = {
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
["阿塔烏特克寶庫"] = {
1310359,
},
["可重複任務"] = {
1310375,
},
["[DNT] 12.1 - Housing - Endeavor - The Ringing Deeps - Teleport (REM)"] = {
1310379,
1313457,
1313458,
1313464,
1313465,
},
["模組速度100%"] = {
1310383,
},
["扭曲恐懼的觸手"] = {
1310830,
},
["[DNT] Cleaning Supplies Acquired"] = {
1310419,
},
["設為友好"] = {
1310432,
},
["梵陀符文：妮莉莎‧喚浪者"] = {
1310437,
1310439,
},
["Ghost Visual Cosmetics"] = {
1310452,
},
["Spirit Burst [DNT]"] = {
1310464,
},
["[DNT] Channel Necromancy"] = {
1310465,
},
["微弱的賈納雷之光"] = {
1310471,
},
["[DNT] Enervating Chill Blocker"] = {
1310472,
},
["[DNT] Fear the Light"] = {
1310475,
},
["重置瑪諾洛斯戰鬥"] = {
1310545,
},
["斯卡汀呼喚"] = {
1310549,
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
["訓練場"] = {
1310637,
},
["[DNT] Spawn In Ice Block"] = {
1310664,
},
["準備鮮血"] = {
1310665,
},
["準備火焰"] = {
1310670,
},
["準備暗影"] = {
1310672,
},
["寒冰徵召"] = {
1310674,
1310682,
1310688,
},
["[DNT] Herald Boss - Entrance Spell 03 - Boss Essence Visual"] = {
1310685,
},
["斥候七人隊箭袋"] = {
1310689,
},
["惡意共鳴"] = {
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
["撿起賈納雷之淚"] = {
1310768,
},
["攜帶賈納雷之淚"] = {
1310771,
1327707,
},
["香脆開胃菜"] = {
1310824,
1310825,
},
["[DNT] Corrosive UI Test"] = {
1310896,
},
["奢華濃湯"] = {
1310952,
1310955,
},
["美味團塊"] = {
1310956,
1310957,
},
["完成任務 - 解鎖毒石"] = {
1310970,
},
["[DNT] AI - Advert - Aura - Start Chase"] = {
1310972,
},
["果凍甜點"] = {
1310977,
1310978,
},
["巨熊羅亞面具"] = {
1311005,
},
["山貓羅亞面具"] = {
1311006,
},
["龍鷹羅亞面具"] = {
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
["詛咒釣魚"] = {
1311030,
},
["[DNT] Malacrass Mask"] = {
1311036,
},
["附身荷吉"] = {
1311066,
1311078,
},
["[DNT] I dropped you"] = {
1311076,
},
["銳利釘子"] = {
1311136,
},
["[DNT] I dropped you 2.0"] = {
1311188,
},
["[DNT] Energy To Zero"] = {
1311538,
},
["祖爾詹"] = {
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
["奔流湧動"] = {
1311644,
},
["召喚探究祭壇"] = {
1311713,
},
["崩解之球"] = {
1311726,
},
["拍掉手上的灰塵"] = {
1311761,
},
["合作詛咒"] = {
1311795,
1311798,
1311800,
},
["面具連結控制器"] = {
1311796,
},
["戰鬥管理員"] = {
1311811,
1311813,
1311816,
},
["血環"] = {
1311843,
1311861,
1311867,
1330825,
1330826,
1330827,
},
["復活屠夫"] = {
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
["[DNT] THIS IS A TEST"] = {
1311905,
},
["進入劇毒深淵團隊副本故事模式"] = {
1311939,
},
["[DNT]Targeting CD"] = {
1311959,
},
["收集第一任大酋長的故事"] = {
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
["階段02完成"] = {
1312000,
},
["隨機滅鱗的蛋灌籃表情符號"] = {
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
["靈魂怒吼"] = {
1312028,
},
["[DNT] Look At"] = {
1312029,
},
["[DNT] Look At - AIAdvert - Social - Conversation Advertise"] = {
1312058,
},
["火焰傾瀉"] = {
1312068,
1312072,
1312073,
1312076,
1312077,
},
["第一次轉換"] = {
1312088,
1312094,
},
["[DNT] Wave Event bypass"] = {
1312100,
},
["靈魂帷幕"] = {
1312131,
},
["覆蓋法力條顏色 - 神聖"] = {
1312135,
},
["[DNT] No More Spells"] = {
1312136,
},
["爆炸酸液"] = {
1312140,
1312141,
1312142,
},
["甦醒猛擊"] = {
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
["神聖利刃"] = {
1312383,
},
["攻擊姿態"] = {
1312389,
},
["淨化寶庫"] = {
1312393,
},
["故障護盾"] = {
1312409,
1317213,
1317215,
1317216,
},
["[DNT] Proximity Bubble"] = {
1312415,
},
["超載引擎"] = {
1312418,
},
["面具追隨者"] = {
1312419,
1312422,
},
["[DNT] Shadow Tumor Lockout"] = {
1312421,
},
["震地引爆"] = {
1312481,
1313484,
},
["究極灌注[PH]"] = {
1312426,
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
["斷繫"] = {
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
["靈魂之門"] = {
1312937,
},
["注視著你"] = {
1312989,
},
["岩石視覺效果"] = {
1313032,
1313485,
},
["[DNT] No Spells After Fight"] = {
1313122,
},
["黑暗團結"] = {
1313123,
1313125,
1313126,
},
["梵迪卡爾召回"] = {
1313124,
},
["[DNT] Venom Channel"] = {
1313132,
1313133,
1313134,
},
["毒液封鎖"] = {
1313135,
},
["烏拉特克的印記"] = {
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
["綠薊森林"] = {
1313323,
},
["夜廷林地"] = {
1313325,
},
["暗隱村"] = {
1313326,
1318344,
1318345,
},
["格雷維克遠征隊"] = {
1313327,
},
["刺骨冰霜"] = {
1313391,
1313395,
},
["稀薄血液"] = {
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
["德萊尼投影交界"] = {
1313520,
},
["閃爍光鑄熔爐"] = {
1313521,
},
["埃雷達斯工匠工作桌"] = {
1313522,
},
["裝飾用光紡布捲"] = {
1313524,
},
["閃爍光鑄罐"] = {
1313525,
},
["懸掛的阿古岩油燈"] = {
1313526,
},
["光鑄召回信標"] = {
1313527,
},
["遊蕩夢魘"] = {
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
["阿奇爾森之爪"] = {
1313759,
1313761,
1319080,
1319081,
},
["兇殘瘟疫"] = {
1316099,
},
["[DNT] Intro Sequence"] = {
1313780,
},
["魔法垃圾"] = {
1313800,
},
["屏障完整性"] = {
1313802,
},
["吸取屏障"] = {
1313804,
},
["生成上古守鑰者背包"] = {
1313829,
1313830,
},
["鎖與鑰"] = {
1313845,
},
["阿奇爾森的迅捷"] = {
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
["納羅拉克的凶暴"] = {
1313938,
},
["[DNT] Barrel Hold"] = {
1313877,
},
["[DNT] Dread Bolt"] = {
1313909,
},
["[DNT] set seat 1 - 01 AH"] = {
1313930,
},
["緩解疲勞"] = {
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
["[DNT] Dissolving"] = {
1314284,
},
["靈魂強風導體"] = {
1314332,
},
["舊繩索"] = {
1314334,
1314360,
},
["惡性強化"] = {
1314345,
},
["靈魂大地導體"] = {
1314346,
},
["靈魂迷霧導體"] = {
1314353,
},
["哈拉齊的裹布"] = {
1314390,
},
["[DNT] Bar Tend"] = {
1314385,
},
["獵鷹猛擊"] = {
1315100,
},
["傳送至階段03起始點"] = {
1314455,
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
["迷失攻擊"] = {
1314745,
1314751,
},
["[DNT] Den'Zara Death"] = {
1314757,
},
["賜福的羅亞軍械"] = {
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
["硬化毒液"] = {
1314837,
},
["[DNT] Teach Taxi Node"] = {
1314843,
},
["羅亞靈魂導體"] = {
1314910,
},
["迷宮密室"] = {
1314915,
},
["金多詹"] = {
1314916,
1318593,
},
["染血狂怒"] = {
1314932,
},
["羅亞之賜"] = {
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
["[DNT] Zzyg'ee"] = {
1315081,
},
["巨熊鐵皮"] = {
1315094,
1315096,
},
["山貓之眼"] = {
1315099,
},
["[DNT] Gloombomb"] = {
1315157,
},
["被憎恨吞噬"] = {
1315202,
},
["族母翅膀雕紋"] = {
1315210,
},
["二段跳！"] = {
1315219,
},
["可中斷的敵人攻擊"] = {
1315220,
},
["按住施放"] = {
1315221,
},
["[DNT] Mansion Road - Shrine Storm"] = {
1315262,
},
["隱藏在霧中"] = {
1315266,
},
["混沌狂亂"] = {
1315278,
1315279,
1315293,
},
["靈魄能鐵砧"] = {
1315292,
},
["衰退"] = {
1315300,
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
["妖精月枝卷軸"] = {
1315335,
},
["蹣跚魅靈"] = {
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
["流浪者營火烤架"] = {
1315426,
},
["[DNT] FlySleep"] = {
1315429,
},
["被撞倒了！"] = {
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
["流浪者圓墊"] = {
1315445,
},
["闔上的狐狸人卷軸"] = {
1315465,
},
["流浪者鐵製熔爐"] = {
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
["炸飛！"] = {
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
["靈魂試煉"] = {
1315721,
},
["更換右側座位的冷卻時間"] = {
1315743,
},
["更換左側座位的冷卻時間"] = {
1315745,
},
["眾人喜愛的填充娃娃"] = {
1315757,
},
["蜘蛛躍入開場"] = {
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
["沙德拉敕令"] = {
1315949,
1316401,
1316411,
1316419,
},
["[DNT] Spawn Visuals - Murloc"] = {
1316060,
},
["米莎的偽裝"] = {
1316155,
},
["胡佛的偽裝"] = {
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
["浮空巫妖圖書館"] = {
1316306,
},
["[DNT] Void Corpse"] = {
1316312,
},
["[DNT] Teleport to Lor'themar"] = {
1316321,
},
["汎希爾鍊金術架子"] = {
1316323,
},
["[DNT] Play Drum"] = {
1316326,
},
["[DNT] Gnoll - Work"] = {
1316340,
},
["權威光環"] = {
1316390,
},
["痲痺冰霜"] = {
1328989,
},
["沙德拉的權衡"] = {
1316461,
},
["Interaction Test"] = {
1316468,
},
["[DNT] Decomposer Flier Channel"] = {
1316502,
},
["神聖風暴"] = {
1316505,
1316506,
1316507,
1316816,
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
["殞命之絲"] = {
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
["神聖踐踏"] = {
1316820,
},
["信念震波"] = {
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
["崇高羅亞軍械"] = {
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
["秘法師的研究板"] = {
1317428,
},
["傳奇靈魂碎片"] = {
1317439,
},
["潛獵者長矛"] = {
1317449,
},
["[DNT] Death Checker"] = {
1317585,
},
["覓心"] = {
1317753,
},
["獨裁審判者"] = {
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
["地雷炸光光"] = {
1317917,
1317928,
1317935,
1317937,
1317939,
},
["[DNT] Crier with Scroll"] = {
1317953,
},
["公正之道"] = {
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
["超大砰砰"] = {
1318122,
},
["[DNT] Void Shrine - On Enter"] = {
1318141,
1318170,
},
["[DNT] Beg - Looping"] = {
1318142,
},
["砰砰棒"] = {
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
["莉雅德倫的保護祝福"] = {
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
["取得鬼魅裝備"] = {
1318403,
},
["[DNT] Vampire Hover"] = {
1318405,
},
["Professions Sparks - Zone Aura: Data Cleanup [DNT]"] = {
1318413,
},
["傳說級讓我單挑他：金多詹"] = {
1318449,
},
["[DNT] Invis Transform + Stun"] = {
1318451,
},
["[DNT] Jump Charge - Forward - Rat Explosion"] = {
1318452,
},
["秘法師"] = {
1318454,
1331604,
},
["服飾商人"] = {
1318455,
1331586,
},
["爆炸失序"] = {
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
["古物收藏家"] = {
1318564,
1331608,
},
["雕銘師"] = {
1318577,
1331606,
},
["血騎士之盾"] = {
1318606,
},
["[DNT] Start Storyteller Conversation"] = {
1318736,
1318739,
},
["[DNT] Wave Event - Ping Spawned Creature"] = {
1318809,
},
["自訂生成 - 青蛙"] = {
1318812,
1318845,
},
["迷宮藏寶室"] = {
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
["自訂生成 - 蜘蛛"] = {
1318853,
1318854,
},
["[DNT] Conversation: Undead Defeated"] = {
1318862,
},
["懼靈迷霧"] = {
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
["鮮血箭羽"] = {
1319011,
1319015,
1319016,
},
["Hide sword [DNT]"] = {
1319018,
},
["稻草皮皮"] = {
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
["mc 迷宮事件清理"] = {
1319139,
1319141,
},
["Play RTC [DNT]"] = {
1319186,
},
["嗡鳴渦流"] = {
1319192,
},
["[DNT] OJF - Override Geoset Visibility Test"] = {
1319194,
},
["劇毒槍械"] = {
1319270,
},
["梵陀符文：克希斯"] = {
1319284,
1319286,
},
["帝國之爪"] = {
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
["復原的寶庫鑰匙測試物件"] = {
1319581,
},
["[DNT] 12.1.5 Labyrinth - Door - Final Boss Room - Kindo'jan Unlock"] = {
1319738,
},
["迷宮靈魂碎片"] = {
1319741,
},
["[DNT] Mass Death Touch"] = {
1319752,
},
["獵犬"] = {
1319857,
},
["[DNT] Tortollan Souvenirs Cleanup"] = {
1319865,
},
["古老阿曼尼鑰匙"] = {
1319919,
},
["[DNT] Wave Event - Cam Shake"] = {
1319950,
},
["返回羽筆之墓"] = {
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
["羽筆之墓工匠"] = {
1320450,
},
["[DNT] Seasworn Lantern"] = {
1320456,
},
["鎖定敵人"] = {
1320481,
},
["死亡與復活"] = {
1320500,
},
["經驗值與升級"] = {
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
["終極技能"] = {
1320712,
},
["Drilling Charge [DNT]"] = {
1320740,
},
["阿曼尼部族票券"] = {
1320744,
},
["哈拉提票券"] = {
1320745,
},
["銀月城宮廷票券"] = {
1320747,
},
["祖爾賈拉的部隊票券"] = {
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
["弓滿為患"] = {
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
["傳送到祖達薩"] = {
1321389,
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
["莫波格打打！"] = {
1321842,
1321872,
},
["崎嶇之松"] = {
1321852,
1321853,
1321856,
},
["抓樹"] = {
1321858,
1321859,
1321925,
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
["嗜血慾望"] = {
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
["攻城劈砍"] = {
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
["風鳴回音"] = {
1323444,
},
["風鳴連結"] = {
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
["強化符文"] = {
1324888,
},
["臨界爆發符文"] = {
1324904,
1325478,
},
["[DNT] Nightmare King Idle"] = {
1325098,
},
["暗隱村之章"] = {
1325157,
},
["[DNT] Cancel Tracker"] = {
1325175,
},
["說書人的故事"] = {
1325221,
1325222,
1325223,
1325224,
},
["綠薊之章"] = {
1325242,
},
["格雷維克之章"] = {
1325247,
},
["[DNT] Sound Cast - Sad"] = {
1325303,
},
["方向"] = {
1325378,
1325584,
},
["[DNT] Ambiance"] = {
1325437,
1325684,
1325702,
1326200,
1326219,
},
["音樂滿盈的獎勵"] = {
1325472,
},
["[DNT] Wilds Witch Cosmetic - Crossroads Event - State"] = {
1325581,
},
["[DNT] Wilds Witch Cosmetic - Crossroads Event"] = {
1325591,
},
["暗夜之廷之章"] = {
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
["雪落"] = {
1325695,
},
["[DND] Parachute Delay"] = {
1325698,
},
["[DNT] Unnerving Fixation"] = {
1325706,
},
["小隊送來的禮物"] = {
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
["脈動"] = {
1325811,
},
["[DNT] Convert Bound Silver"] = {
1326133,
},
["屏障藥水"] = {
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
["羽筆之墓的命運"] = {
1327486,
},
["[DNT] Teleport Finish"] = {
1327643,
},
["[DNT] Ignored By Targeting"] = {
1328378,
},
["[DND] Music"] = {
1328409,
1328410,
1328415,
1328416,
1328425,
},
["[DNT] Crusader Boss Entrance FX"] = {
1328690,
},
["[DNT] Vampire Missile"] = {
1328743,
1330561,
},
["翻騰佳釀"] = {
1328985,
1332154,
1332166,
1332167,
},
["[DNT] Boneguard Spotlight"] = {
1329138,
},
["收集魔魂巢穴"] = {
1329320,
},
["[DNT] Level Up - Player Choice - Spell Visual"] = {
1329428,
},
["蜘蛛之恐懼"] = {
1329771,
},
["掉牙之恐懼"] = {
1329773,
},
["(PH) Template Maw Power"] = {
1330014,
},
["充能藥劑"] = {
1330028,
},
["強化混合液"] = {
1330031,
},
["[DNT] Start Combat Music"] = {
1330088,
},
["[DNT] End Combat Music"] = {
1330089,
},
["藥水計數器"] = {
1330107,
},
["激勵防禦"] = {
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
["吸血集中"] = {
1331078,
},
["吸血懲戒"] = {
1331080,
},
["奔流鮮血"] = {
1331263,
1331266,
1331274,
},
["[DNT] Delayed Aura Cancel"] = {
1331281,
},
["妖精迷霧"] = {
1331313,
1331342,
1331371,
1331372,
},
["妖精奠祭"] = {
1331344,
},
["Z5傳送門"] = {
1331355,
},
["妖精結界"] = {
1331361,
},
["重生迷霧"] = {
1331367,
1331368,
},
["蔓延迷霧"] = {
1331432,
},
["迷失在霧中"] = {
1331468,
1331470,
},
["邪異猛擊"] = {
1331562,
1331571,
1331579,
},
["邪異活力"] = {
1331589,
},
["專注球體"] = {
1331600,
1331603,
},
["[DNT] Heart Beat Controller Aura"] = {
1331614,
},
["[DNT] Portal Controller - Selected Portals - Save as Points"] = {
1331626,
},
["邪異專注"] = {
1331714,
},
["狂亂猛擊"] = {
1331731,
1331732,
},
["潛力解放"] = {
1331772,
1333366,
},
["[DNT] Event Tutorial Black Out"] = {
1331784,
},
["恐懼震顫"] = {
1331800,
1331802,
},
["[DNT] Sheathe"] = {
1332074,
1332075,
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
["世界之魂溝通"] = {
1302254,
},
["世界之魂閃光"] = {
1302263,
},
["Collect Full_Layout_Rugged_Prn room"] = {
1294676,
},
["Collect Full_Layout_Prefab_S room"] = {
1294710,
},
["召喚潮誓增強符文"] = {
1295330,
},
["[DND] Conjure Tidesworn Augment Rune"] = {
1295341,
},
["冰洞"] = {
1294446,
},
["冰洞釣魚"] = {
1294463,
},
["[DNT] Shen'dorei Windwell"] = {
1313400,
},
["血液覆蓋"] = {
1315935,
},
["吃得好"] = {
1320490,
1320491,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
