local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["[DNT] Gate Visual"] = {
1283383,
1283384,
},
["[DNT] Gather Zapgut Glands"] = {
1283388,
},
["마나 쏟아내기"] = {
1283396,
1283397,
},
["변위 광선"] = {
1283411,
},
["12.1 Delves - TwilightsBlade01 - V04 - Placed T1s: Spawn [Periodic Missile]"] = {
1283408,
},
["AI Brain - Generic - Spell Visual: Sleep"] = {
1283415,
},
["이곳으로 이동"] = {
1283417,
},
["한밤 최상위 콘텐츠"] = {
1283431,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro Taxi: Convo"] = {
1283438,
},
["최상위 콘텐츠 팝업"] = {
1283440,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro Taxi: Go T3 Patrol"] = {
1283450,
},
["[DNT] Ping Stray for Flee"] = {
1283452,
},
["노움의 주자"] = {
1283453,
1283454,
},
["[DNT] Flying Ethereal Ping"] = {
1283456,
},
["훌륭함!"] = {
1283458,
},
["알른가루 소나기"] = {
1283468,
},
["알른가루 수호물"] = {
1283469,
},
["[dnt] Channel: Anguish Beam to Target (reversed)"] = {
1283472,
},
["소진된 신념"] = {
1283473,
},
["[DNT] Clone Stray"] = {
1283516,
},
["[DNT] Stray Befriended"] = {
1283518,
},
["연합체 소형선"] = {
1283519,
},
["길 잃은 동물 쓰다듬기"] = {
1283524,
},
["지뢰밭"] = {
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
["연합체 역순환"] = {
1283538,
},
["연합 방벽"] = {
1283539,
1283543,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Victory"] = {
1283548,
},
["강아지 인도"] = {
1283549,
1283550,
1310790,
1310791,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman A: Summon"] = {
1283551,
},
["잠입!"] = {
1283556,
},
["독특한 \"재료\" 운반 중"] = {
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
["맹독 웅덩이 덫"] = {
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
["가장 아끼는 장난감"] = {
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
["승천의 무위망치"] = {
1283706,
1283779,
},
["[DNT] Poison Missile Cosmetic"] = {
1283714,
},
["카파라 강타"] = {
1283722,
},
["길 잃은 동물 살피기"] = {
1283724,
},
["Portal [DNT]"] = {
1283728,
},
["아스탈로르의 성소로 순간이동"] = {
1283730,
},
["숨바꼭질 덫 선택: 공허의 구슬"] = {
1283748,
},
["[DNT] Ping Stray for Follow"] = {
1283752,
},
["승리의 혜택"] = {
1283753,
},
["승리의 대가"] = {
1283754,
},
["숨바꼭질 덫 선택: 모래 덫"] = {
1283759,
},
["숨바꼭질 덫 선택: 연막과 거울"] = {
1283760,
},
["숨바꼭질 덫 선택: 명금"] = {
1283762,
},
["[dnt] Health reduction no regen"] = {
1283764,
},
["[DNT] Script-Spawned Creature Monitor"] = {
1283766,
},
["굶주린 망각의 앙금 변환"] = {
1283781,
},
["12.0.5 Prop Hunt - Reward Chest - No Reward"] = {
1283789,
},
["팽창허파 거품"] = {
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
["강아지 목줄"] = {
1283819,
1287395,
},
["[DNT] Ping Leasher"] = {
1283820,
},
["확인 초기화"] = {
1283824,
1283827,
},
["[DNT] Player Cred for Poop Pickup"] = {
1283826,
},
["도끼분쇄자"] = {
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
["간식 시설 준비"] = {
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
["들뜬 대지의 정령 주기적인 효과"] = {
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
["격자 만들기"] = {
1283886,
},
["[DNT] Aura Never Secret Test Spell"] = {
1283888,
},
["마법사 격자 - 벽 조각"] = {
1283890,
},
["매우 큰 돌멩이"] = {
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
["숙적 침공"] = {
1283918,
},
["호텔 뒷문 사용"] = {
1283927,
},
["[DNT] Accept Treats"] = {
1283931,
},
["마법 응축"] = {
1283942,
},
["정화의 증폭"] = {
1283944,
},
["생명력의 풍요"] = {
1283946,
},
["신속한 마법"] = {
1283947,
},
["의식의 저항력"] = {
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
["포식의 군단 우두머리"] = {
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
["바구니 운반"] = {
1284028,
},
["영혼똬리 우물"] = {
1284032,
1285620,
1285623,
1300735,
},
["영혼똬리 의식"] = {
1284033,
1288780,
1290407,
},
["똬리 풀린 분노"] = {
1284034,
},
["울다만으로 순간이동"] = {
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
["방사선 파동"] = {
1284059,
},
["[DNT] Push Loot: Zapgut Gland - Dummy Missile"] = {
1284065,
},
["불협의 반영"] = {
1284081,
1284082,
1289906,
},
["[DNT] Alliance Pup Guardian"] = {
1284088,
},
["강아지 산책"] = {
1284089,
1284100,
1291661,
1306222,
1306223,
},
["Mount Fix Up (DNT)"] = {
1284090,
},
["속박의 성운"] = {
1284101,
1284104,
1284105,
1284106,
},
["[DNT] Horde Pup Guardian"] = {
1284099,
},
["귀신 들린 포화"] = {
1284103,
1292055,
1306988,
},
["약간 텅 빈 마음"] = {
1284120,
},
["너무나 텅 빈 마음"] = {
1284121,
},
["극도로 텅 빈 마음"] = {
1284122,
},
["촉수 손아귀"] = {
1284130,
},
["느린 성장"] = {
1284131,
},
["메마른 시체"] = {
1284132,
},
["독소 해독"] = {
1284133,
},
["두루마리 제공"] = {
1284134,
},
["은혜 간섭"] = {
1284137,
},
["강화 효과 교체"] = {
1284138,
},
["압도적인 보호"] = {
1284139,
},
["의식의 유연성"] = {
1284141,
},
["장군 전투"] = {
1284145,
},
["자기 일에 집중"] = {
1284146,
},
["위험한 제거"] = {
1284147,
},
["반전된 마법"] = {
1284152,
},
["깃발 균형"] = {
1284153,
},
["군대 훼방"] = {
1284154,
},
["의식의 기량"] = {
1284155,
},
["이성 자각"] = {
1284160,
},
["덜 억압적인 마법"] = {
1284163,
},
["[DNT] Interstitial 02 - Complete"] = {
1284170,
},
["마법 간격"] = {
1284171,
},
["추가 위험"] = {
1284172,
},
["줄어든 위험"] = {
1284173,
},
["보물 탐구"] = {
1284174,
},
["압도적인 보물"] = {
1284175,
},
["[DNT] Arm Clue"] = {
1284184,
},
["[DNT] Collar Clue"] = {
1284185,
},
["유령 등장"] = {
1284186,
},
["오라: 비늘 클릭 가능"] = {
1284187,
},
["오라: 내장 클릭 가능"] = {
1284188,
},
["오라: 진주 클릭 가능"] = {
1284189,
},
["톡 쏘는 혼합물"] = {
1284190,
},
["살아있는 맹독"] = {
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
["심연의 힘의 축복"] = {
1284220,
},
["[DNT] Flag Havoc Tracking Event"] = {
1284233,
},
["맹독 응고물"] = {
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
["불길로 던지기"] = {
1284304,
},
["재료 추가"] = {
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
["알 깔고 앉기"] = {
1284378,
},
["갓 태어난 새끼"] = {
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
["유독한 물방울"] = {
1284441,
1284443,
1284444,
1284447,
1284449,
1285799,
},
["강화의 격돌"] = {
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
["역병에 물든 피"] = {
1284484,
},
["성운의 공허핵 연습 수락"] = {
1284478,
},
["피맹독 주입"] = {
1284487,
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
["맹독성 수액 운반 중"] = {
1284546,
},
["맹독성 수액 던지기"] = {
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
["애벌레 죽음"] = {
1284572,
},
["[DNT] Cancel Vehicle Auras"] = {
1284581,
},
["과다출혈 중"] = {
1284586,
},
["영혼 단지 운반 중"] = {
1284587,
},
["황산성 정지장"] = {
1284610,
1284626,
1284719,
1284721,
1284735,
1284736,
},
["나선의 독소"] = {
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
["영혼 단지 던지기"] = {
1284596,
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
["석화된 알 운반 중"] = {
1284624,
},
["석화된 알 던지기"] = {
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
["금빛 재로 물든 대격변"] = {
1284656,
},
["Bloodsoaked FX"] = {
1284653,
},
["석화된 알"] = {
1284654,
},
["영혼 단지 투척"] = {
1284657,
},
["낯익은 죽음"] = {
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
["도약 마나 폭탄"] = {
1284714,
1284718,
},
["마나 웅덩이"] = {
1284715,
},
["능수능란한 교란"] = {
1284726,
1284730,
},
["맹독 마력"] = {
1284728,
},
["황산성 마력"] = {
1284729,
1285190,
},
["불안정한 도관"] = {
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
["주문 낭송"] = {
1284779,
},
["암영 배출"] = {
1284785,
1284795,
},
["화재 분출"] = {
1284815,
},
["[DNT]Route Messaging"] = {
1284820,
1284821,
1284990,
},
["말소 매트릭스"] = {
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
["Cosmetic - Freeze at Stand 0.0 sec Anim Kit"] = {
1284961,
},
["[DNT] Conversation Start: Stage 02"] = {
1284974,
},
["[DNT] Conversation Start: Stage 02 -> Stage 03"] = {
1284975,
},
["실종 고양이 집으로 보내기"] = {
1284979,
},
["[DNT] Cancel Conversations"] = {
1284982,
},
["폭발 기절 발동"] = {
1284991,
},
["한밤 낚시 +20"] = {
1284998,
},
["Endeavor Vendor [DNT]"] = {
1285005,
},
["[DNT] Collect lost animals"] = {
1285006,
},
["영혼 구체 방출"] = {
1285012,
1285597,
1285902,
1285946,
1291526,
1291527,
},
["영혼 구체"] = {
1285016,
1285029,
1285914,
1291523,
1291524,
1291572,
},
["제이나 시작"] = {
1285045,
1285046,
1285048,
1285049,
},
["비행하는 심령 현상 소환"] = {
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
["부식수렁의 포자심장"] = {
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
["투척 단검"] = {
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
["실종 랩터 집으로 보내기"] = {
1285373,
},
["[DNT] Gathering Credit"] = {
1285382,
},
["최초의 악마사냥꾼"] = {
1285383,
},
["[DNT] Movement Test"] = {
1285391,
},
["도마나르의 장막"] = {
1285392,
},
["[DNT] Smash Target Warning"] = {
1285399,
},
["장막 파괴"] = {
1285401,
1297522,
},
["도마나르의 통찰"] = {
1285403,
},
["장막 파괴 중"] = {
1285404,
},
["으깨짐"] = {
1285405,
1285909,
1293730,
},
["[DNT] Smash - Near Hit"] = {
1285406,
1293729,
},
["공허의 것"] = {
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
["얼어붙을 듯한 한기"] = {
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
["쏟아지는 우주"] = {
1285580,
},
["공허의 목줄"] = {
1285496,
},
["On Public Scenario 01 (DNT)"] = {
1285502,
},
["[DNT] Ramp Boost - Air Control"] = {
1285568,
},
["광폭질주 속도"] = {
1285571,
},
["전속력"] = {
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
["싸늘한 회복"] = {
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
["형상 귀환"] = {
1285609,
1285611,
1315104,
1315106,
},
["연합체 첨탑"] = {
1285621,
},
["강화된 노력"] = {
1285629,
},
["[DNT] Tick - Spawn Idle"] = {
1285632,
},
["불안정한 배출"] = {
1285633,
1285634,
1285635,
},
["[DNT]Show Icons On Map"] = {
1285638,
},
["공포의 행진"] = {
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
["새끼 카파라 호위"] = {
1285642,
},
["Play StayAwhile AKW - 2 [DNT]"] = {
1285648,
},
["Play StayAwhile AKW - 1 [DNT]"] = {
1285649,
},
["수상하게 움찔거리는 가방"] = {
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
["티르 시작"] = {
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
["강화된 달리기"] = {
1285669,
1285686,
},
["가방에 숨어 있는 중"] = {
1285671,
},
["가방에 숨기 취소!"] = {
1285673,
},
["영혼똬리 점화"] = {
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
["편의책"] = {
1285691,
},
["[DNT] Siphoid Idle"] = {
1285694,
},
["휘황찬란한 토륨"] = {
1285705,
},
["[DNT] Ethereal Trail Aura"] = {
1285706,
},
["[DNT] Whirlwind Hazard"] = {
1285730,
1285731,
},
["울부짖는 혼란의 소용돌이"] = {
1301549,
1309058,
},
["게걸스러운 암습"] = {
1285744,
1285746,
1285791,
},
["미끈미끈한 탈출"] = {
1285752,
1285759,
},
["미끈미끈한 탈출 충돌"] = {
1285753,
1285760,
},
["뱀 탈출!"] = {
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
["핀 생성 사진기 취소"] = {
1285768,
},
["12.1 Ulatek -  Campaign - Ch 1 - Cosmetic - Poison Beam Channel (RRN)"] = {
1285803,
},
["장난감 정리"] = {
1285809,
},
["[DNT][Not show]"] = {
1285822,
},
["[DNT] Toss Battery - Pylon Self Damage"] = {
1285837,
},
["두려움의 현신"] = {
1285840,
1285842,
1285844,
1285846,
1290316,
1308729,
},
["[DNT] Race Start"] = {
1285880,
1285881,
1293777,
1293779,
1293795,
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
["경주로 복귀!"] = {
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
["독 내려놓기"] = {
1285901,
},
["Fixate Trigger"] = {
1285906,
},
["초상화 프레임 모드"] = {
1285910,
},
["섬뜩한 집착"] = {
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
["사각형 프레임 모드"] = {
1285913,
},
["[DNT] Course Boundary 01"] = {
1285916,
},
["12.0.1 Devourer - Q07 - Override Name (SMART) [DNT]"] = {
1285917,
},
["지맥 흡수"] = {
1285923,
},
["티탄 시작"] = {
1285927,
1285928,
1285929,
1285930,
},
["Void - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1285932,
},
["소형선 폭발"] = {
1285966,
1297371,
},
["죽음의 격돌"] = {
1285974,
},
["부식성 쇄도"] = {
1285985,
},
["독 투사체"] = {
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
["완벽한 반투스 룬"] = {
1286013,
},
["완벽한 서신"] = {
1286014,
},
["완벽한 제분"] = {
1286015,
},
["완벽한 잉크"] = {
1286016,
},
["완벽한 계약서"] = {
1286017,
},
["완벽한 암호"] = {
1286018,
},
["[DNT] Aura - Collision"] = {
1286019,
},
["[DNT] Summon - Collision"] = {
1286020,
},
["버티기"] = {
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
["순간이동: 톨 다고르 또는 전승 거점"] = {
1286061,
},
["[DNT]Visual Improvement Aura"] = {
1286068,
},
["[DNT] Teleport to Uldaman"] = {
1286069,
},
["위젯 표시"] = {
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
["화면 비율 변경"] = {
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
["광포한 부패"] = {
1286161,
1286168,
},
["돌로 변신!"] = {
1286180,
},
["Generator - Aqir Larva - Mature into Drone"] = {
1286191,
},
["Generator - Aqir Egg - Summon Larva - Larva Aura"] = {
1286193,
1286235,
},
["돌로 변신 2!"] = {
1286198,
},
["Generator - Aqir Larva - Mature into Scarab"] = {
1286202,
},
["원형"] = {
1286217,
1287263,
1288208,
},
["통제 진입"] = {
1286228,
},
["공허 족쇄"] = {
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
["유령 감지 발동"] = {
1286269,
},
["[DNT] Cosmetic battle roar"] = {
1286270,
},
["복수의 추격"] = {
1286272,
1286274,
},
["[DNT] Cam Shake"] = {
1286302,
},
["Cosmetic - On Fire - 3 seconds current target [DNT]"] = {
1286307,
},
["그림자송곳니"] = {
1286308,
1286310,
1286324,
1286326,
},
["[DNT] Medium Event Selector"] = {
1286313,
},
["사라짐 지연 및 이동"] = {
1286314,
},
["속박의 지팡이"] = {
1286315,
},
["속박의 지팡이 운반 중"] = {
1286317,
},
["구속의 족쇄"] = {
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
["나가기 초읽기"] = {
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
["핏빛 반응"] = {
1286355,
1291547,
},
["맹독의 지팡이 운반"] = {
1286359,
},
["맹독의 지팡이"] = {
1286360,
},
["맹독의 지팡이 운반 중"] = {
1286364,
},
["[DNT]  Fire + Blood Active Aura"] = {
1286365,
},
["불타는 반응"] = {
1286368,
},
["썩은 방울"] = {
1286369,
1286775,
1294652,
},
["시나리오를 완료했습니다."] = {
1286378,
},
["[DNT] Shadow Fountain Pool"] = {
1286384,
},
["기록 보관소 접근"] = {
1286385,
1286387,
1292074,
},
["최근 치료를 받음"] = {
1286395,
1286401,
},
["Cosmic Void Poof [DNT]"] = {
1286405,
},
["번개 회피"] = {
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
["번개의 춤꾼"] = {
1286434,
},
["영혼의 웃음"] = {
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
["끈질긴 승리의 축복"] = {
1286499,
},
["원한에 찬 영혼살무사"] = {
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
["넓어지는 균열"] = {
1286572,
},
["[DNT] Serpent-Caller Cosmetic"] = {
1286579,
},
["Toast Complete (DNT)"] = {
1286581,
1288515,
},
["노련가 안개문장 주머니"] = {
1296002,
},
["아퀴르 분노"] = {
1286619,
},
["분열되는 응혈"] = {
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
["처브"] = {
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
["이야기꾼에게 빌린 힘"] = {
1286663,
},
["빙의 종료"] = {
1286662,
1307883,
},
["환영 동전"] = {
1286664,
},
["서쪽 관문 밖으로 순간이동"] = {
1286676,
},
["서쪽 관문 안으로 순간이동"] = {
1286678,
},
["[DNT] Spirit Flame Dunk"] = {
1286679,
1289315,
},
["영혼의 생기"] = {
1286681,
1289369,
},
["[DNT] Add to Major01"] = {
1286684,
},
["물고기 떼 획득"] = {
1286691,
1286697,
1286698,
},
["Broken Amani Urn - Treasure Tracking"] = {
1286695,
},
["심연 강태공 낚시"] = {
1286703,
1286820,
1293613,
1293615,
1293618,
},
["심연의 거품 소환"] = {
1286705,
},
["On Boss Finale Scenario 01 (DNT)"] = {
1286707,
},
["유독한 감속"] = {
1286728,
1286731,
},
["A Tarnished Amani Glaive - Quest Tracking"] = {
1286732,
},
["희생의 표식"] = {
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
["알갈론"] = {
1286758,
1291177,
},
["[DNT] Summon Spirit Flame - Summon"] = {
1286759,
},
["[DNT] Spirit Flame - Summoned"] = {
1286761,
},
["비전 마력이 깃든 의식"] = {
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
["보급 짐마차 호위"] = {
1286783,
},
["추출"] = {
1286789,
},
["오한의 거미줄"] = {
1286794,
1286843,
},
["[DNT] Spirit Flame - Bonfire Complete Aura"] = {
1286798,
},
["[DNT] Necromantic Blight Aura"] = {
1286821,
},
["심연의 거품 획득"] = {
1286822,
},
["찌 취소"] = {
1286826,
1293619,
},
["낚시 거품 신호 - 소환 해제"] = {
1286830,
},
["Jaktu's Cursed Blade - Quest Tracking"] = {
1286836,
},
["무덤구속"] = {
1286837,
1286840,
},
["[DNT] Fire Dunk"] = {
1286844,
1286845,
},
["혹한의 창궐"] = {
1286853,
1286861,
1286888,
1286891,
},
["[DNT] Fire Dissolve + transform invis stalker"] = {
1286848,
},
["폭발하는 시체 뱀"] = {
1286849,
},
["[DNT] Score - Fish Points V2"] = {
1286862,
},
["팀 외곽선"] = {
1286865,
},
["보급 짐마차 위협"] = {
1286870,
},
["작투 웃음 - 이벤트"] = {
1286879,
},
["Cast Feign Death (Poison FX)"] = {
1286882,
},
["암영폭탄"] = {
1286901,
1310881,
},
["황혼의 장막"] = {
1286912,
1302590,
1302592,
},
["영원한 일몰"] = {
1310752,
1313534,
},
["Boss Finale Toast Complete (DNT)"] = {
1286920,
},
["얼음결속 불꽃"] = {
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
["강태공 갈고리"] = {
1286943,
},
["천둥과 눈"] = {
1286948,
},
["포자 부표"] = {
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
["사술 군주의 징표"] = {
1286971,
},
["Loa Trinket - Quest Tracking"] = {
1286976,
},
["School of Fish - Visual"] = {
1286981,
},
["수리용 보급품"] = {
1286983,
1287019,
1288212,
},
["작살 밧줄 - 도약 돌진"] = {
1286995,
1293633,
},
["[DNT] Remove Item - Loa Trinket"] = {
1287016,
},
["독의 해일"] = {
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
["맹독의 지팡이 놓기"] = {
1287040,
1287048,
},
["잠복한 이교도"] = {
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
["속박의 지팡이 놓기"] = {
1287061,
1287062,
},
["줄자라에게 신호 보내기"] = {
1287064,
},
["뱀의 지팡이"] = {
1287066,
},
["속박의 지팡이 운반"] = {
1287067,
},
["Place Staff of Serpents [DNT]"] = {
1287068,
},
["뱀의 지팡이 놓기"] = {
1287069,
},
["추가 방호"] = {
1287079,
},
["Forgotten Mask - Quest Tracking"] = {
1287084,
},
["나무 방호"] = {
1287085,
1287101,
},
["Cracked Skull - Quest Tracking"] = {
1287092,
},
["[DNT] Damaged Loa Trinket - Quest Tracking"] = {
1287097,
},
["뱀의 지팡이 운반"] = {
1287098,
1287163,
},
["정령 방벽"] = {
1287117,
},
["생명 채우기"] = {
1287119,
},
["[DNT] Shadow Fountain Pool area trigger"] = {
1287144,
},
["암영 반응"] = {
1287145,
1287146,
},
["휘몰아치는 얼음"] = {
1287148,
1294073,
1294074,
},
["[DNT] Banners of Might - Reduce Stack"] = {
1287154,
1288084,
},
["[DNT] Snake Shoulders"] = {
1287164,
},
["찢어진 전선"] = {
1287166,
1288139,
},
["[DNT] Speak to Dying Warrior"] = {
1287167,
},
["메드자이의 심장"] = {
1287170,
},
["[DNT] Speak to Vengeful Spirit"] = {
1287179,
1289526,
},
["[DNT] Frost Grub Spawn Aura"] = {
1287188,
},
["독사의 소생"] = {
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
["쏟아지는 맹독액"] = {
1287195,
1287223,
},
["[DNT] Enrage"] = {
1287197,
1287212,
},
["황폐한 독소"] = {
1287200,
1287222,
},
["[DNT] Speak to Scout"] = {
1287202,
},
["불씨 징표"] = {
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
["유령의 똬리"] = {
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
["구속의 제단"] = {
1287269,
},
["으스러뜨리는 적출"] = {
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
["줄잔 빙의"] = {
1287284,
1287290,
1287673,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso"] = {
1287292,
},
["정수 분쇄"] = {
1287426,
1287983,
1287987,
},
["착취의 맹독"] = {
1287331,
1287355,
},
["서리 균열"] = {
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
["호흡 보충"] = {
1287404,
1287408,
},
["호흡 수치 - 30만큼 증가"] = {
1287405,
},
["[DNT] Breath Refill B"] = {
1287406,
},
["[DNT] Breath Refill C"] = {
1287407,
},
["훈련 미리 불러오기"] = {
1287409,
1287410,
1287411,
1287412,
},
["방벽 B3 괴물"] = {
1287415,
1287432,
},
["방벽 B 괴물"] = {
1287416,
1287441,
},
["방벽 C 괴물"] = {
1287423,
1287424,
},
["공허에 물든 보주"] = {
1287425,
},
["방벽 B2 괴물"] = {
1287429,
1287442,
},
["파열된 공허"] = {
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
["영혼의 소멸"] = {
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
["알 발구르기"] = {
1287505,
},
["send event (DNT)"] = {
1287510,
1287712,
},
["Spawn Feather [DNT]"] = {
1287532,
},
["무덤구속 진격"] = {
1287558,
1288792,
},
["[DNT] Create Orange Swamp Leech"] = {
1287538,
},
["잔존의 룬"] = {
1287555,
},
["Destroy Repair Supplies Items [DNT]"] = {
1287556,
},
["어둠의 소환"] = {
1287562,
1306990,
},
["부화의 부름"] = {
1287563,
1287567,
1287577,
},
["비전 잔상"] = {
1287566,
1287658,
1287694,
},
["벼락의 강타"] = {
1287568,
1287575,
},
["빙의 해제"] = {
1287572,
1287580,
},
["[DNT] Abandon Q3"] = {
1287589,
},
["[DNT] Abandon Q2"] = {
1287590,
},
["탄력 있는 반발"] = {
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
["잃어버린 의식용 창"] = {
1287611,
1287703,
},
["돌 염동력"] = {
1287615,
1287616,
1287636,
1288330,
1288331,
},
["[DNT] Time of Day - Midnight"] = {
1287630,
},
["부식성 전이"] = {
1287641,
1287642,
1287644,
1287660,
1287661,
},
["[DNT] Collar"] = {
1287646,
},
["해방된 거대괴수"] = {
1287655,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso Missle/Beam"] = {
1287657,
},
["죽음을 거부하는 분노"] = {
1287666,
},
["[DNT] Jan'alai"] = {
1287668,
},
["[DNT] Talking Head: Scenario C4 S3"] = {
1287674,
},
["로아의 갈증"] = {
1287676,
},
["Cosmetic - Necro Teleport In"] = {
1287691,
},
["심연추적자 치악룡"] = {
1287693,
},
["이름 무작위 설정"] = {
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
["정수 되찾기"] = {
1287718,
1309979,
},
["공허의 명령"] = {
1287725,
},
["거주구 상인"] = {
1287726,
1288307,
},
["능력 1"] = {
1287736,
},
["대지 무덤"] = {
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
["재미 애호가"] = {
1287755,
},
["흐르는 균열"] = {
1287761,
1287763,
1287764,
},
["소박한 장난감"] = {
1287767,
},
["12.1 Ula'tek - LS5 - Q03b - Let'aka Honor Credit"] = {
1287775,
},
["[DNT] Talking Head: Scenario C1 S5"] = {
1287782,
},
["틴드랄 싹틔우기 오라 면역"] = {
1287784,
},
["소금송곳니 모래톱 서프보드"] = {
1287788,
},
["방황하는 해골"] = {
1287789,
},
["맹독칼날 베기"] = {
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
["똬리 풀기"] = {
1287805,
},
["[DND] Invis Clone"] = {
1287816,
},
["싸늘한 살점"] = {
1287819,
},
["의식 징표"] = {
1287820,
},
["밝은 별"] = {
1287843,
},
["무작위 반경 가시"] = {
1287844,
},
["무작위 반경 암흑 뼈"] = {
1287846,
},
["무작위 반경 HD 뼈"] = {
1287848,
},
["무작위 반경 괴저 해골"] = {
1287850,
},
["무작위 반경 해골 팔"] = {
1287851,
},
["무작위 반경 HD 해골"] = {
1287852,
},
["능력 2"] = {
1287853,
},
["은혜 폭발"] = {
1287854,
},
["우주의 인력"] = {
1287857,
1287862,
1287871,
},
["든든한 고기 파이 한 조각과 바삭한 빵"] = {
1287864,
},
["뱀 부르기"] = {
1287866,
1287868,
1287869,
},
["터보 꿀"] = {
1287870,
},
["중독성 맹독"] = {
1287874,
},
["12.0.7 Showdowns - Naigtal - Skiff Ride"] = {
1287875,
1302200,
},
["꽃 핀 다육식물 장식"] = {
1287877,
},
["능력 3"] = {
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
["이동의 회오리"] = {
1287892,
},
["12.0.7 Showdowns - Naigtal - Skiff - Rider - Ability 01"] = {
1287895,
},
["능력 4"] = {
1287898,
},
["모조히토"] = {
1287902,
},
["12.0.7 Showdowns - Naigtal - Skiff - Start Route"] = {
1287903,
},
["능력 5"] = {
1287904,
},
["[DNT] Option - Overworked"] = {
1287906,
},
["[DNT] Option - Sad"] = {
1287907,
},
["늑대 모피 양탄자"] = {
1287909,
},
["우주의 연사"] = {
1287913,
},
["아마니 방문객 소환"] = {
1287914,
},
["Cosmetic - Titan Waygate Teleport [DNT]"] = {
1287916,
},
["공허 극복"] = {
1287917,
1287919,
},
["Cosmetic - Ofi Staff"] = {
1287928,
},
["밀어닥치는 지진"] = {
1287929,
1287930,
1287931,
1287932,
1288031,
1288032,
1288033,
1288034,
},
["껍질 폭풍"] = {
1287936,
1290357,
},
["번개 도약"] = {
1287954,
1287970,
},
["목공 애호가"] = {
1287958,
},
["호기심"] = {
1287959,
},
["자연 애호가"] = {
1287960,
},
["식물 애호가"] = {
1287965,
},
["가구 애호가"] = {
1287971,
},
["노곤함"] = {
1287972,
},
["그랄의 징표"] = {
1287977,
1288012,
1290337,
},
["금고 차원문"] = {
1287979,
1287981,
1287982,
1287984,
},
["[DNT] Survival Progress"] = {
1288009,
},
["공백의 공간에서 살아남기"] = {
1288010,
},
["밀랍 조각품"] = {
1288011,
1289472,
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
["전환 1"] = {
1288042,
},
["[DNT] Ice Block - Mount"] = {
1288043,
1288109,
1288113,
1288114,
1288137,
},
["전환 2"] = {
1288044,
},
["전환 3"] = {
1288045,
},
["쌍둥이"] = {
1288401,
1288425,
1292593,
1294225,
1308193,
1308513,
},
["중앙 돌진"] = {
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
["[DNT] Banners of Might - Dissipate"] = {
1288085,
},
["용암 마법이 깃든 장화"] = {
1288095,
},
["The Boots are Lava (DNT)"] = {
1288096,
},
["두더지 잡기 팝업"] = {
1288098,
},
["Scarab Missile Launch (DNT)"] = {
1288100,
1288107,
},
["공허의 차원문 켜기"] = {
1288101,
},
["울라텍의 설교"] = {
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
["공허의 차원문 끄기"] = {
1288106,
},
["공허의 차원문 전환"] = {
1288108,
},
["What a Mole Summon (DNT)"] = {
1288110,
1288111,
1288112,
1288116,
},
["뼈로 점치기"] = {
1288122,
1288187,
},
["울라텍의 메아리"] = {
1288125,
1298876,
},
["울라텍의 분노"] = {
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
["뿔의 방패"] = {
1288178,
1288180,
},
["Cancel Aqir Special Abilities (DNT)"] = {
1288186,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun"] = {
1288188,
},
["야생 돌진"] = {
1288190,
},
["필리파의 우정 형성"] = {
1290351,
},
["공기 제동"] = {
1288217,
},
["월드의 전쟁 기술"] = {
1288218,
},
["공중 일시 정지"] = {
1288224,
},
["[DNT] Despawn Periodic"] = {
1288238,
},
["[DNT] Cursed Curios - Simulate NHS Choices"] = {
1288239,
},
["공간에서 발견"] = {
1288240,
},
["들창코의 허기"] = {
1288241,
1290342,
},
["[DNT] NHS Controller Start"] = {
1288256,
},
["소행성대"] = {
1288257,
},
["생명력 설정 (25-45)"] = {
1288258,
},
["모고르의 분쇄 보주"] = {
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
["나무 장난감"] = {
1288310,
},
["싱싱한 양고기 샐러드 한 그릇"] = {
1288312,
},
["conversation {DNT}"] = {
1288313,
1289742,
1289959,
1290190,
1290495,
},
["꽃꽂이"] = {
1288315,
},
["Latch (DNT)"] = {
1288316,
},
["카페인 사과주"] = {
1288317,
},
["멋진 의자 방석"] = {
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
["마나스톰의 멀록 대재앙"] = {
1288323,
1288324,
1288337,
1290349,
},
["Biting Larvae Stomp [DNT]"] = {
1288329,
},
["뱀가죽 안감"] = {
1296561,
},
["Cancel Latch (DNT)"] = {
1288338,
},
["Scenario Controller Skyriding (DNT)"] = {
1288351,
},
["그을린 나무정령"] = {
1288354,
},
["Ghostly Object [DNT]"] = {
1288360,
1311569,
},
["[DNT] Ping boss"] = {
1288362,
},
["명령 충돌"] = {
1288369,
},
["유령의 간섭"] = {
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
["바람 충전"] = {
1288452,
},
["[DNT] Thrall Vehicle"] = {
1288453,
1288642,
1290659,
1290668,
1322093,
},
["장비 투척"] = {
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
["니비의 강제 협조 계약"] = {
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
["화염석 창조"] = {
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
["토르톨란 수도사의 기만"] = {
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
["비상용 컵케이크"] = {
1288541,
1288544,
1288570,
},
["분실물"] = {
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
["손쉬운 탑승"] = {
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
["맹독성 수액 소환"] = {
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
["원시의 보루 대기열"] = {
1288699,
},
["주입의 동굴 대기열"] = {
1288706,
},
["폭풍의 격노 대기열"] = {
1288707,
},
["[DNT] Aura Removals"] = {
1288708,
},
["버려진 작업물 대기열"] = {
1288710,
},
["거인의 분노 대기열"] = {
1288714,
},
["넬타리온의 어둠 대기열"] = {
1288715,
},
["공허의 가장자리 대기열"] = {
1288716,
},
["현신의 자취 대기열"] = {
1288717,
},
["녹빛 직조 대기열"] = {
1288718,
},
["아미드랏실의 운명 대기열"] = {
1288720,
},
["봉인된 타락"] = {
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
["불타는 습격 대기열"] = {
1288750,
},
["[DNT] Reservation"] = {
1288754,
},
["영혼 걸음"] = {
1292540,
1294101,
1310216,
1316746,
},
["Inspiration Banner 01 - Trigger Spell on Missile Impact [DNT]"] = {
1288770,
},
["리치의 오라"] = {
1288779,
},
["정수 덫"] = {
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
["살무사바람 우상"] = {
1288794,
1288796,
1288797,
1288798,
1313649,
1314550,
1314570,
1314573,
},
["먼지투성이 로아 토템"] = {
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
["힘의 파편 조사"] = {
1288808,
},
["시전"] = {
1288824,
},
["[DNT] Use Shield"] = {
1288863,
},
["진균의 꽃"] = {
1288875,
},
["[DNT] Scenario: Cursed Keepsake"] = {
1288876,
},
["(DNT) Void Assaults - Hostile Activity"] = {
1288886,
},
["우주의 공허 매트릭스"] = {
1288902,
1296214,
},
["도전 해제: 촉수"] = {
1288893,
},
["도전 해제: 오염된 시체"] = {
1288895,
},
["도전 해제: 현신"] = {
1288900,
},
["[DNT] Summon Soulcoiler Elite - Summon"] = {
1288909,
},
["[DNT] Summon Soulcoiler Elite - Missile"] = {
1288911,
},
["도전 해제: 보강"] = {
1288912,
},
["매달린 거미줄"] = {
1288913,
1288946,
},
["Ping Sarcophagus Bunny [DNT]"] = {
1288915,
},
["도전 해제: 마법 경보종"] = {
1288916,
},
["도전 해제: 순찰"] = {
1288917,
},
["도전 해제: 사악한 은혜"] = {
1288918,
},
["도전 해제: 불씨"] = {
1288920,
},
["모퉁이 거미줄"] = {
1288922,
1288938,
},
["[DNT] Medium Event Scheduler - Lower"] = {
1288925,
},
["물고기 조리"] = {
1288927,
},
["Pillar Emerge Effect [DNT]"] = {
1288958,
1289048,
1289054,
},
["암흑 창살 지역 트리거"] = {
1288960,
},
["Recently Demon Has Been Summoned [DNT]"] = {
1288970,
},
["[DNT] Venom  Creation - Shadow - Multi Summon- ENHANCED"] = {
1288997,
},
["지친 거미"] = {
1289038,
},
["영혼 의식"] = {
1289045,
1289051,
1289056,
1289068,
},
["[DNT] Venom  Creation - Blood - ENHANCED"] = {
1289047,
},
["[DNT] 12.0.7 Showdowns - Naigtal - Event - Floating Shrooms - Treasure - Got Loot"] = {
1289050,
},
["포장"] = {
1289052,
},
["[DNT] Summon Thaze'ala - Annihilation Time"] = {
1289066,
},
["기둥 소환 해제 시각효과"] = {
1289070,
1289071,
},
["일반 강화 분수대 활성화"] = {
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
["히드라의 의식"] = {
1289093,
1289251,
},
["Defense (DNT)"] = {
1289094,
1289095,
1289096,
1289097,
},
["맹독 장막"] = {
1289098,
},
["천둥 타액"] = {
1289587,
},
["[DO NOT USE]Thunder Breathing"] = {
1289110,
},
["천상에서 내리는 천둥"] = {
1289111,
},
["Void Old God Dissolve - Visual - KM"] = {
1289120,
},
["암흑 입자 연구"] = {
1289146,
1289150,
},
["울라텍의 선물"] = {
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
["뿌리 성장"] = {
1289166,
1289170,
},
["장신구 4 활성화"] = {
1289172,
1295028,
},
["장신구 3 활성화"] = {
1289173,
1295023,
},
["장신구 2 활성화"] = {
1289174,
1295020,
},
["장신구 1 활성화"] = {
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
["울라텍의 송곳니"] = {
1308808,
},
["실버문으로 돌아갑니다."] = {
1289222,
},
["히드라 강타"] = {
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
["영혼의 탄원"] = {
1289239,
1289245,
},
["하수인 소환 해제 시각효과"] = {
1289247,
},
["[DNT] I Don't Feel So Well..."] = {
1289257,
},
["썩은 폭포수"] = {
1289268,
1289270,
},
["경질화된 맹독"] = {
1289282,
},
["[DNT]Summon Poison"] = {
1289289,
},
["[DNT]Summon Sand"] = {
1289291,
},
["휘감긴 걸음"] = {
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
["플리트레이 던지기"] = {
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
["복수를 향한 갈망"] = {
1289350,
},
["고뇌 현신"] = {
1289354,
},
["하우징 고정물: 무성한 정원 나무집 문 획득"] = {
1289359,
},
["하우징 고정물: 무성한 정원 나무집 지붕 획득"] = {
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
["시전 방해"] = {
1289398,
},
["[DNT] Conditional Visibility"] = {
1289399,
},
["심연 휘젓기"] = {
1289400,
},
["부식성 강화"] = {
1289423,
1292295,
1293602,
},
["티르의 보안 원반"] = {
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
["더 크게!"] = {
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
["의뢰인:"] = {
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
["잠 못 드는 아마니"] = {
1289919,
1290163,
1290173,
1290180,
1290322,
1295397,
},
["[DNT] Ping Wax Sculptor Special: You [cost: 10]"] = {
1289471,
},
["[DNT] Community Wax Player Choice"] = {
1289474,
},
["공동체 밀랍 기부"] = {
1289475,
},
["공동체 밀랍 받기"] = {
1289476,
},
["최근 밀랍 기부를 받음"] = {
1289477,
},
["최근 밀랍을 기부함"] = {
1289478,
},
["[DNT] Wax Cauldron Bunny Donation Trigger"] = {
1289479,
},
["밀랍 솥으로!"] = {
1289480,
1291573,
},
["[DNT] Wax Cauldron Override"] = {
1289481,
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
["영혼의 인도자"] = {
1289508,
},
["[DNT] Hot/Cold - Summon"] = {
1289509,
},
["신속한 보안"] = {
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
["망령걸음"] = {
1289558,
1320553,
},
["[DNT] Jump Attack"] = {
1289559,
},
["망령 순간이동"] = {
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
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Firing Burst"] = {
1289581,
},
["[DNT] Artifact Channel"] = {
1289582,
},
["잠복 출현"] = {
1289585,
},
["숨결과 피"] = {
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
["밀랍 단지 들고 있음"] = {
1289663,
},
["진주 장식"] = {
1289685,
},
["각성의 사슬"] = {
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
["울라텍의 피조물"] = {
1289715,
1289770,
},
["[DND] Firework - Blue - Straight or Triburst"] = {
1289719,
},
["[DNT] Summon Large Rock Object"] = {
1289721,
},
["신성한 무장"] = {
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
["마른나무껍질 전투곰 멜빵"] = {
1289737,
1289799,
},
["철수액 손아귀"] = {
1289743,
},
["[DNT] Large Rock Interact [4] Player is Carrying"] = {
1289748,
},
["풍요로운 금고 추가 전리품"] = {
1289751,
},
["[DNT] Carry-Check Aura"] = {
1289763,
},
["12.0.7 Showdowns - Naigtal - Skiff - End Looping Route"] = {
1289765,
},
["토카의 상륙지로 통하는 차원문"] = {
1289768,
},
["전투 형상"] = {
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
["왕의 고서 획득"] = {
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
["굶주린 장작더미"] = {
1294742,
1305399,
1305421,
},
["표시 색상 무효화"] = {
1289861,
1289862,
},
["로아의 격노"] = {
1289870,
1289874,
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
["비밀 호위"] = {
1289883,
1289884,
1289885,
},
["[DNT] Balloon Scale - Periodic"] = {
1289887,
},
["비밀 호위 거리 추적기"] = {
1289893,
},
["[DNT] Toss Hot Wax"] = {
1289905,
1292677,
},
["[DNT] Toss Wax Impact"] = {
1289920,
},
["헌신의 부름"] = {
1289971,
1291558,
},
["덩굴을 부르는 자의 악취"] = {
1289925,
1290166,
},
["[DNT] Demonic Language Comprehension"] = {
1289930,
},
["얼음 같은 결의"] = {
1289932,
},
["[DNT] Spilled Wax trigger visual"] = {
1289933,
},
["끈적이는 밀랍"] = {
1289935,
},
["[DNT] Toss Wax Miss Summon"] = {
1289936,
},
["헌신적인 추격"] = {
1289949,
1289951,
},
["[DNT] Wax Cauldron Active"] = {
1289952,
},
["[DNT] Speak to Quartermaster"] = {
1289956,
},
["구겨진 두루마리"] = {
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
["영혼포획자"] = {
1290469,
},
["똬리 풀리는 중"] = {
1290001,
1290003,
1306133,
1307890,
},
["단지 속 밀랍!"] = {
1290027,
},
["괴저 손아귀"] = {
1290032,
},
["맹독 방울"] = {
1290033,
},
["맹독 격류"] = {
1290179,
},
["[DNT] Recording Start"] = {
1290048,
},
["버려진 물약"] = {
1290049,
},
["악용된 성물"] = {
1290053,
},
["정찰 사진기"] = {
1290055,
},
["범위 이탈 경고"] = {
1290062,
},
["Black Hole Trigger"] = {
1290069,
},
["너무 가까움 경고"] = {
1290087,
},
["[DNT] Pot Pile Visuals"] = {
1290097,
},
["최적 범위 복귀"] = {
1290098,
},
["투사체 뱀 토사물"] = {
1290108,
},
["12.1 Ula'tek - LS5 - Name Override for Med'jai [DNT]"] = {
1290112,
},
["이제 \"양쪽 울리기\" 수행"] = {
1290141,
1331085,
},
["양쪽 울리기"] = {
1290142,
},
["계속 이동"] = {
1290143,
},
["음악으로 가득한 마음"] = {
1290148,
1290204,
},
["트롬닐 기다리기"] = {
1290158,
},
["Start Conversation - Laborer 1"] = {
1290182,
},
["울라텍의 지배"] = {
1290189,
1290193,
},
["알갈론 이벤트 광선 절정"] = {
1290192,
1290317,
1290402,
},
["Cosmetic - EmoteWave"] = {
1290200,
},
["빛 봉화 이벤트"] = {
1290206,
},
["덩굴 꽃의 선물"] = {
1290208,
1290216,
1290217,
},
["절정 이벤트"] = {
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
["단지 가득 참!"] = {
1290236,
1290247,
},
["[DNT] Major Event - PushLoot"] = {
1290237,
},
["심지 단지 안에 있음!"] = {
1290238,
},
["너무 뜨거운 밀랍!"] = {
1290239,
},
["[DNT] Wick Pickup Visual"] = {
1290243,
},
["덜 찬 단지!"] = {
1290246,
},
["뜨거운 심지가 든 단지!"] = {
1290248,
},
["식은 단지!"] = {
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
["물풀 탐색"] = {
1290262,
},
["무언가 나쁜 것"] = {
1290266,
},
["짤랑"] = {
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
["캐럴 부르기"] = {
1290303,
1331099,
},
["뜨겁지 않은 단지!"] = {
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
["영혼똬리"] = {
1292751,
1292760,
1311788,
1313728,
},
["덤불 탐색"] = {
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
["선물 주기 02"] = {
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
["응결된 그림자 제거"] = {
1290397,
},
["응결된 그림자 오라"] = {
1290399,
},
["[DNT] Imperator Pertinax - Area Trigger - On Player Enter - Ping"] = {
1290404,
},
["마나괴철로 재료"] = {
1290406,
},
["폭발 알"] = {
1290408,
},
["돌진하는 아퀴르"] = {
1290412,
},
["맹독 공기"] = {
1290415,
},
["안두인과 페어린의 지원"] = {
1290416,
},
["귀족 연회"] = {
1290417,
},
["아스탈로르의 호기심"] = {
1290418,
},
["Egg Proc (DNT)"] = {
1290430,
},
["Collect Loot (DNT)"] = {
1290444,
},
["부름에 응하다"] = {
1290448,
},
["세심한 보정"] = {
1290457,
},
["[DNT] Ger'Lok Cosmetic Idle"] = {
1290467,
},
["[DNT] Cosmetic Corpse"] = {
1290470,
},
["엉킨 심지 풀기"] = {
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
["[DNT] Carry Crate"] = {
1290500,
1313863,
},
["대화 엿듣기"] = {
1290501,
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
["돌연변이 비"] = {
1290548,
1290549,
1290551,
1290562,
},
["메아리치는 포효"] = {
1290552,
1290558,
},
["두 번째의 방패"] = {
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
["반투스 룬: 해일"] = {
1303170,
1303171,
},
["Client Scene (DNT)"] = {
1290563,
1290731,
},
["이중 물기"] = {
1290570,
1298361,
1299067,
1301065,
},
["호박수지 잔류물"] = {
1290572,
},
["풀어내는 중..."] = {
1290580,
},
["풀림!"] = {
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
["불안정한 시체"] = {
1290632,
1290649,
1290658,
},
["[DNT] Ride Vehicle - SpawnGroup Only"] = {
1290607,
},
["딸깍거리는 광기"] = {
1290611,
},
["강아지 목욕 준비"] = {
1290615,
},
["민치의 해골 호루라기"] = {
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
["격노한 발구르기"] = {
1290643,
},
["급속 냉동"] = {
1290646,
},
["은폐장 측정"] = {
1290653,
},
["맹독 거품"] = {
1290655,
},
["표지 - 탐색 단계 (지연 시간 적용)"] = {
1290657,
},
["잠복 -> 출현"] = {
1290661,
},
["[DNT] Remove Agility Course Auras"] = {
1290664,
},
["사슬 사용"] = {
1290665,
},
["산란분출"] = {
1290666,
1290676,
1290723,
1290960,
},
["[DNT] Fake You Guardian Aura - Horde"] = {
1290670,
},
["사슬 시험"] = {
1290677,
},
["원한에 찬 쉭쉭거림"] = {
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
["이메라의 투명화"] = {
1290707,
},
["점멸 회오리"] = {
1290711,
1290740,
1290742,
1290743,
1292793,
1292794,
1296021,
1296025,
},
["불안정한 동력 핵"] = {
1290730,
},
["공간 틈새"] = {
1324571,
},
["섬광서리 강습지로 통하는 차원문"] = {
1290741,
},
["<DNT> Play Intro"] = {
1290745,
},
["Arator Combat (DNT)"] = {
1290746,
},
["초거대 폭발"] = {
1290775,
},
["Halduron Combat (DNT)"] = {
1290752,
1290772,
},
["배움의 광선!"] = {
1290759,
},
["[DNT] Candlepot Despawn Ping"] = {
1290763,
},
["양초단지는 어디에?"] = {
1290764,
},
["무감바 산으로 통하는 차원문"] = {
1290765,
},
["절단된 투명화 사슬"] = {
1290768,
},
["볼둔으로 통하는 차원문"] = {
1290769,
},
["밀랍 단지 가져가기"] = {
1290773,
},
["[DNT] Complete Conversation"] = {
1290776,
},
["[DNT] Pot aura cleanup"] = {
1290784,
},
["새끼 고양이 붙잡기"] = {
1290795,
},
["양초 만들기!"] = {
1290796,
},
["[DNT] candle making zone trigger visual"] = {
1290799,
},
["비전 튕겨내기"] = {
1290808,
},
["레오나의 유령의 조화"] = {
1290807,
},
["[DNT] Controller"] = {
1291243,
1292030,
1332652,
1332654,
},
["혈족의 각성"] = {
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
["비행 준비"] = {
1290874,
},
["[DNT] Spirit Eagle - Maintain"] = {
1290876,
},
["[DNT] Spirit Eagle - Summon"] = {
1290877,
},
["암영 유령의 조화"] = {
1290886,
1290971,
},
["오싹한 냉기"] = {
1290894,
},
["모두가 보는 앞에서 춤추기"] = {
1290939,
1309902,
1309904,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Hub to Center [DNT]"] = {
1290958,
},
["먹물 배출"] = {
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
["절박한 울음"] = {
1290984,
},
["데시무스의 투영"] = {
1291025,
},
["렌도레이 두루마리 실체화"] = {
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
["제단에 성물 배치"] = {
1291079,
},
["성물을 들고 있음: 불타는 글레이브"] = {
1291090,
},
["[DNT] Cosmetic Cosmic Missile - Complete Scenario"] = {
1291091,
},
["12.0.5 Event - Prop Hunt - Tagged Hider onSpawn"] = {
1291092,
},
["유물 살펴보기"] = {
1291094,
},
["성물 떨어뜨리기"] = {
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
["폭풍 고리"] = {
1319391,
1319392,
1319393,
},
["연구 상자"] = {
1291155,
},
["불경한 의식"] = {
1291492,
},
["비상 대비!"] = {
1291158,
},
["수프 던지기!"] = {
1291159,
1291443,
},
["폭탄 받아라!"] = {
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
["투명 독수리 신호"] = {
1291165,
},
["12.1 Ula'tek - Temple Traversal - Flightmaster Phase for Eagles [DNT]"] = {
1291166,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Hub to East Entrance [DNT]"] = {
1291171,
},
["영혼포획자 - 방출"] = {
1291178,
},
["심연의 지원군"] = {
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
["사잇단계 잠수"] = {
1291260,
},
["암흑 입자 고정 장치 설치"] = {
1291263,
1291428,
},
["성물 집어 들기"] = {
1291265,
1291430,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Center to East Entrance [DNT]"] = {
1291270,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Center to Hub [DNT]"] = {
1291271,
},
["성물을 들고 있음: 단검"] = {
1291272,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - East Entrance to Hub [DNT]"] = {
1291279,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - East Entrance to Center [DNT]"] = {
1291288,
},
["성물을 들고 있음: 거대 도끼"] = {
1291307,
},
["성물을 들고 있음: 창"] = {
1291314,
},
["[DNT] Hour of Need"] = {
1291332,
},
["균열 횡단"] = {
1291336,
1291337,
1291401,
1291402,
1292912,
1297837,
1297841,
1303679,
},
["빛장막 은폐"] = {
1291349,
1297319,
1298067,
1300495,
1302114,
1303910,
},
["자신 이동 불가"] = {
1291369,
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
["맹독의 출현"] = {
1291397,
},
["톱니 돌진"] = {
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
["글레이브 집어 들기"] = {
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
["도끼 집어 들기"] = {
1291451,
},
["창 집어 들기"] = {
1291452,
},
["단검 집어 들기"] = {
1291453,
},
["산성 폭우"] = {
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
["악성 증기"] = {
1291461,
},
["가르기 격돌"] = {
1291468,
},
["[DNT] Find Walkable Pup"] = {
1291486,
},
["강아지 형상 복제"] = {
1291487,
},
["[DNT] Agility Course End - Cover"] = {
1291490,
},
["[DNT]Dead Players Check"] = {
1291493,
},
["불결한 포자"] = {
1291512,
1291513,
1291607,
1291612,
},
["영혼 구슬"] = {
1291520,
},
["시간 발전체"] = {
1291522,
},
["[DNT] Cancel Walkable Pup Only"] = {
1291528,
},
["Slime Encounter 2 Aura for Shadow Adds"] = {
1291529,
},
["Slime Encounter 3 Aura for Fire Adds"] = {
1291531,
},
["새로운 영혼의 향기"] = {
1291532,
1291533,
1291541,
1291550,
1297363,
},
["Collect Full_Layout_Human_Prefab_M01 room"] = {
1291546,
},
["유독한 담즙"] = {
1298880,
1298882,
1298884,
1311673,
},
["불안정한 깃털"] = {
1291559,
1291603,
1291610,
},
["부식의 영혼"] = {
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
["마법학자의 정원으로 순간이동"] = {
1291578,
1312047,
},
["오피디아의 아귀"] = {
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
["뱀 폭발"] = {
1291608,
},
["Kill Big Egg - Damage Spell [DNT]"] = {
1291609,
},
["썩은 포자"] = {
1291613,
},
["마지막 은신자!"] = {
1291616,
},
["휘몰아치는 영혼"] = {
1291619,
1291620,
1291621,
1300468,
1301487,
1309288,
1309541,
},
["성물함 운반 중"] = {
1291623,
1292285,
1292286,
},
["[DNT] Resummon Walkable Pup"] = {
1291639,
},
["강아지 차량 형상 복제"] = {
1291643,
},
["[DNT] Clone Pup Vehicle - Cover"] = {
1291645,
},
["단지 내려놓기!"] = {
1291653,
},
["속도 2.5 설정"] = {
1291655,
},
["속도 10 설정"] = {
1291656,
},
["녹색 원"] = {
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
["비틀거림 및 기절"] = {
1291674,
},
["[DNT] Soul Channel"] = {
1291679,
1291681,
},
["사냥꾼의 의식용 돌"] = {
1295897,
},
["[DNT] Blood Elf Orphan Time Paradox 3"] = {
1291684,
},
["똬리를 튼 뱀의 눈"] = {
1297385,
},
["정련된 암몰라이트"] = {
1301037,
1301039,
},
["뱀의 재집결"] = {
1291693,
},
["양초 꺼내기!"] = {
1291695,
},
["혈족군주의 부름"] = {
1291699,
1291703,
1291707,
1291708,
},
["부식성 비늘"] = {
1291862,
},
["부식성 날개"] = {
1291863,
},
["[DNT] Arcantina Portal Visuals"] = {
1291713,
},
["맹독 묻은 창"] = {
1291716,
},
["무모한 맹습"] = {
1291722,
1291765,
1291766,
1291774,
},
["살무사의 손아귀"] = {
1291869,
1291878,
1291899,
1303471,
},
["유해한 구름"] = {
1303470,
},
["고르곤의 시선"] = {
1302873,
1303469,
},
["줄잔의 이빨"] = {
1291726,
},
["스라소니어 먹이 주기"] = {
1291731,
},
["[DNT] Reset Key to Arcantina Cooldown"] = {
1291732,
},
["타락한 질주"] = {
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
["맹독의 물길"] = {
1292032,
},
["민치"] = {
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
["Ping Minchi [DNT]"] = {
1291835,
},
["부식성 시선"] = {
1291861,
},
["[DNT] Create Gear"] = {
1291874,
},
["영혼살무사 의식 그릇"] = {
1307599,
},
["[DNT] Unlock Challenges"] = {
1291897,
},
["끈적이는 가닥"] = {
1291986,
1291995,
1292000,
},
["강력한 후려치기"] = {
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
["안정적인 일격"] = {
1291929,
1291930,
},
["[DNT] Workshop Ready Aura"] = {
1291936,
},
["단지에 갇힘!"] = {
1291937,
},
["양초 완성!"] = {
1291947,
},
["[DNT] Crafted Candle visual"] = {
1291948,
},
["[DNT] Candle Pull Success ping"] = {
1291956,
},
["통신 중"] = {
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
["부르는 죽음"] = {
1291998,
},
["흘러내리는 독"] = {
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
["획득 감지기"] = {
1292037,
},
["소지품"] = {
1292038,
1292632,
},
["부축"] = {
1292043,
},
["원격 신호기 설치"] = {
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
["연결된 방벽"] = {
1292051,
1296065,
},
["부식성 탄력"] = {
1292053,
},
["소지품 제거"] = {
1292061,
},
["맹독 미끼"] = {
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
["안식을 찾지 못한 유해"] = {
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
["옴니움의 기억"] = {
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
["부식성 존재감"] = {
1292112,
1292144,
},
["옴니움 불꽃"] = {
1292113,
},
["고통의 폭풍"] = {
1292127,
1292128,
1292129,
1292140,
1292146,
1292178,
1292659,
1292663,
},
["부식성 헥테"] = {
1292153,
},
["결석 깃털"] = {
1292166,
1303467,
},
["Poison Cloud Obstacle - Area Trigger Visual [DNT]"] = {
1292161,
},
["헌신적인 귀환"] = {
1292162,
},
["Grant Kill Credit: Commission Sculpture [DNT]"] = {
1292187,
},
["토르톨란 두루마리"] = {
1292189,
},
["12.0 Max Campaign - Ch 1 - Lightblood - Cosmetic Phase Add"] = {
1292192,
},
["분노하는 힘"] = {
1292199,
},
["스산한 일격"] = {
1292202,
1298972,
},
["성마름"] = {
1292203,
1298974,
},
["심각한 상처"] = {
1292205,
1298984,
},
["독기 내뿜기"] = {
1292207,
},
["12.0.7 Showdowns - Naigtal - Transport Skiff - Portal Route"] = {
1292210,
},
["12.0.7 Showdowns - Naigtal - Transport Skiff - Portal Route - Start"] = {
1292216,
},
["혹한의 여파"] = {
1292217,
},
["각성의 토템"] = {
1292218,
1295150,
},
["진균 연결망"] = {
1292221,
},
["중력 속박"] = {
1293565,
1293843,
},
["비전의 제물"] = {
1292227,
1295987,
},
["공허아귀"] = {
1292231,
1293947,
1294004,
},
["버섯마법"] = {
1292238,
},
["우로보로스의 순환"] = {
1292249,
1303468,
},
["[DNT] Relic Interact Blocker"] = {
1292259,
},
["샤드라코르의 도끼 집어 들기"] = {
1292269,
},
["우주의 공포"] = {
1292272,
1294643,
},
["휘몰아치는 준항성"] = {
1292273,
1294681,
},
["용수철갓 지대"] = {
1292275,
1297754,
1297755,
1297756,
},
["독 승강기"] = {
1292276,
1292544,
},
["마력 과다"] = {
1292280,
1297959,
1297965,
},
["Fire Aura - Boss Emote [DNT]"] = {
1292283,
},
["떠 다니는 용기"] = {
1292288,
},
["잔재 거품"] = {
1292290,
},
["[DNT] Reacting"] = {
1292294,
},
["진짜 날카로운 조개껍질"] = {
1292299,
1308341,
},
["부서질 듯한 토르가 토템"] = {
1292300,
},
["정신 지배 올가미 입수"] = {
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
["자웨이의 메아리"] = {
1292313,
},
["독수리의 경계 지팡이 집어 들기"] = {
1292337,
},
["[DNT] Wake Up"] = {
1292341,
},
["방치된 불꽃의 화로 집어 들기"] = {
1292347,
},
["일곱 권리의 왕관 집어 들기"] = {
1292351,
},
["포식자 정신 지배 - 올가미"] = {
1292354,
1292355,
},
["길 찾기의 뼈 집어 들기"] = {
1292359,
},
["[DNT] Force Cast Tap List"] = {
1292362,
},
["잔잘리의 반영 칼날 집어 들기"] = {
1292364,
},
["똑똑, 누구세요?"] = {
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
["포식자 제어"] = {
1292408,
},
["태고의 발구르기"] = {
1292435,
1292437,
},
["[DNT] Boss Kill"] = {
1292438,
},
["생선 내던지기"] = {
1292439,
1292440,
1292470,
1292791,
1292792,
1295817,
1295819,
1295821,
},
["유해 집어삼키기"] = {
1292442,
1292479,
1292483,
},
["[DNT] Relic At Altar"] = {
1292444,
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
["총기 발사"] = {
1292487,
},
["발포 적중"] = {
1292488,
},
["역겨운 물고기"] = {
1292490,
1296535,
1296872,
},
["[DNT] Erupt"] = {
1292492,
},
["생선 감지기"] = {
1292494,
1295448,
},
["고대 창"] = {
1292500,
1292501,
1292502,
1292504,
1292530,
},
["공허의 사선 고리"] = {
1292509,
1292511,
},
["혼돈의 불꽃 오라"] = {
1292516,
},
["[DNT] Vehicle Entrance"] = {
1292520,
},
["[DNT] Create Acid Pool"] = {
1292527,
},
["사술 더미 조사"] = {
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
["정신 변형의 독기"] = {
1292557,
},
["[DNT] Player Inside WMO - Corpse Catcher"] = {
1292559,
1292561,
},
["나익탈 포자"] = {
1292563,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Heavy Damage"] = {
1292565,
},
["정신 지배 해제"] = {
1292584,
},
["[DNT] Hex Pile Knocked Over"] = {
1292589,
},
["장식 투명화"] = {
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
["소지품 불러오기"] = {
1292631,
},
["[DNT] Active Participant Check"] = {
1292640,
},
["[DNT] Is Active Participant"] = {
1292641,
},
["피를 산성액으로"] = {
1292642,
},
["희생의 결속"] = {
1292643,
},
["메드자이의 보호"] = {
1292645,
1292664,
},
["[DNT] Safe Zone"] = {
1292646,
1293535,
1309832,
},
["[DNT] Ping Shrine"] = {
1292660,
},
["있는 힘껏 당기기"] = {
1292661,
},
["순간이동됨!"] = {
1292662,
},
["괴저 휩쓸기"] = {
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
["임박한 순간이동"] = {
1292680,
},
["[DNT] Fear on Death"] = {
1292681,
},
["섬뜩한 최후"] = {
1292682,
},
["분노 유발자"] = {
1292689,
},
["Shaja Gives Vial [DNT]"] = {
1292693,
},
["마력 깃든 대혼란"] = {
1292697,
},
["전문 기술 심장 박동"] = {
1292704,
},
["마력 깃든 불꽃"] = {
1292740,
},
["Generic Blue - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1292741,
},
["냉기 휩쓸기"] = {
1292747,
},
["타락의 기운"] = {
1292776,
},
["에푸 변신"] = {
1292784,
},
["네마 변신"] = {
1292785,
},
["게보 변신"] = {
1292786,
},
["에푸 처치"] = {
1292787,
},
["게보 처치"] = {
1292789,
},
["네마 처치"] = {
1292790,
},
["섬뜩한 불꽃"] = {
1292796,
},
["[DNT] 12.0.7 Event - Prop Hunt - Tutorial - Seeker"] = {
1292801,
},
["[DNT] Destroy Crab Tomalley"] = {
1292802,
},
["샤자의 축복"] = {
1292803,
1302381,
},
["[DNT] Sky is Falling - 2"] = {
1292808,
},
["잠복 얼음폭발"] = {
1292826,
},
["[DNT] Sky is Falling - 1"] = {
1292819,
},
["[DNT] Sky is Falling - Aura"] = {
1292821,
},
["해독 껍질"] = {
1292822,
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
["무게추 올가미"] = {
1292841,
1293095,
1293417,
1293419,
},
["서리의 독소"] = {
1292844,
},
["집중 고정 장치 설치"] = {
1292845,
},
["톱날 집게덫"] = {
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
["집중 고정 장치 연결"] = {
1292860,
},
["[DNT] Rift Vortex - 2"] = {
1292861,
},
["[DNT] Rift Vortex - Aura"] = {
1292862,
},
["영혼 하강"] = {
1292863,
1305692,
},
["심령체 감속"] = {
1292867,
},
["고정 장치 연결"] = {
1292872,
1292877,
1292878,
1293037,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Camera Scene - Waiting to Launch"] = {
1292873,
},
["질척질척"] = {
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
["고정 장치 통로"] = {
1292888,
},
["끓어오르는 꿰뚫기"] = {
1292889,
1292890,
1293004,
},
["맹독 제어"] = {
1292892,
},
["안정의 독침"] = {
1292893,
1293370,
1293459,
1293461,
},
["협상의 여지"] = {
1292996,
},
["[DNT] Jump Back 4 yd"] = {
1293009,
},
["[DNT] Summon Decoy"] = {
1293016,
},
["공허 드러내기"] = {
1293017,
},
["울라텍의 희생의 비"] = {
1293018,
},
["포식자 지배"] = {
1293019,
},
["Corpse Trap - Visual"] = {
1293026,
},
["사술이동"] = {
1293029,
},
["[DNT] Decoy You"] = {
1293032,
},
["고통의 폭우"] = {
1293043,
1293191,
},
["[DNT] Corpse Trap - 1"] = {
1293047,
1293081,
},
["뱀의 폭풍"] = {
1296895,
1296897,
1296899,
},
["반란의 영혼"] = {
1293052,
1293055,
},
["신속의 폭탄"] = {
1293054,
1293056,
1293060,
1293116,
},
["구원된 영혼"] = {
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
["공허 탐지"] = {
1293066,
},
["[DNT] Channeling Wax Cauldron"] = {
1293086,
},
["잔재 용기"] = {
1293097,
},
["영혼 덫 활성화"] = {
1293114,
},
["잔잘리의 반영 칼날 운반 중"] = {
1293120,
},
["선혈 방울꼬리"] = {
1298559,
1304527,
},
["[DNT] Clear Voidspire"] = {
1293124,
1294168,
1295592,
},
["뱀의 폭풍 소환"] = {
1293131,
},
["핏빛 약병"] = {
1293135,
1293138,
},
["12.0.7 Week 4 Timer Widget (DNT)"] = {
1293152,
},
["[DNT] Push Out Visual"] = {
1293192,
},
["샤드라코르의 도끼 운반 중"] = {
1293193,
},
["독수리의 경계 지팡이 운반 중"] = {
1293195,
},
["방치된 불꽃의 화로 운반 중"] = {
1293200,
},
["길 찾기의 뼈 운반 중"] = {
1293201,
},
["일곱 권리의 왕관 운반 중"] = {
1293202,
},
["먼 낙하"] = {
1293203,
1293205,
},
["움켜쥐는 심연"] = {
1293212,
1300470,
1300508,
},
["마법 수호물 해체"] = {
1293215,
1293364,
1293367,
},
["울라텍 보주"] = {
1293216,
},
["납치의 회오리"] = {
1293217,
1293226,
1293328,
},
["재료 결합"] = {
1293231,
},
["[DNT] Kill Credit - Destroy Ethereal Tools"] = {
1293234,
},
["[DNT] Destroy Harvester Machine"] = {
1293237,
},
["고뇌의 파장"] = {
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
["너덜너덜한 아마니 전쟁 깃발"] = {
1295770,
},
["빠른 눈"] = {
1293335,
},
["부정한 실험"] = {
1293338,
1293339,
},
["잠 못 드는 보복"] = {
1293343,
},
["공허관통탄"] = {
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
["자신 즉시 처치 - 독"] = {
1293365,
},
["맹독의 활력"] = {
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
["집 안"] = {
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
["배 조종!"] = {
1293430,
},
["토카 소환"] = {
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
["집행자의 파괴"] = {
1293457,
},
["개시"] = {
1293466,
1293469,
},
["타제알라와 동행"] = {
1293470,
1300158,
},
["타제알라 소환"] = {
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
["할하다르 정수 주입"] = {
1293498,
},
["카부브"] = {
1293503,
1293504,
},
["Arcane Beam Generic - [DNT]"] = {
1293531,
},
["행렬"] = {
1293533,
},
["화염예언자의 수호물"] = {
1293534,
},
["해골공 차기"] = {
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
["범람하는 어둠"] = {
1293564,
},
["[DNT] Standing In Fishing Spot"] = {
1293572,
},
["죽음의 표시 활성기"] = {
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
["잉크테일의 보강된 통나무배 타기"] = {
1293587,
1293590,
},
["[DNT] Abyss Angler - Reward - Scaling"] = {
1293593,
},
["[DNT] Ride Aura"] = {
1293596,
},
["격파의 투척 강조 표시"] = {
1293603,
},
["분쇄의 투척 강조 표시"] = {
1293610,
},
["걷잡을 수 없는 마력"] = {
1293616,
},
["[DNT] Fel Grub Spawn Aura"] = {
1293622,
},
["[DNT] Kill Credit: Find Hatchling"] = {
1293679,
},
["심지 잡기"] = {
1293680,
},
["[DNT] Freed Candle Channel"] = {
1293683,
},
["[DNT] Floating Candle Visuals"] = {
1293684,
},
["거짓된 모습"] = {
1293691,
1293707,
},
["12.1 Delves - TwilightsBlade01 - V04 - Bottomless Pit: Change State"] = {
1293702,
},
["[DNT] Void Stone"] = {
1293703,
},
["순환 면역"] = {
1293713,
1293715,
1293716,
1293717,
1293721,
1293723,
1293725,
},
["생명줄"] = {
1293731,
1293759,
},
["[DNT] Lifeline Connection"] = {
1293732,
},
["다른 이야기 듣기"] = {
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
["썩은 홍수"] = {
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
["소형선 수리"] = {
1293797,
},
["뱀의 일격"] = {
1293825,
1294982,
},
["[DNT] Remove Lifeline Connection"] = {
1293832,
},
["[DNT] Death World"] = {
1293837,
},
["생명 보호막"] = {
1293840,
},
["[DNT] Life Shielded Area Trigger"] = {
1293841,
},
["원치 않는 짐 덩어리"] = {
1293854,
},
["낡아빠진 통나무배"] = {
1293869,
1294083,
},
["땅벌레 던지기"] = {
1293873,
},
["강화 웅덩이"] = {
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
["주문파괴자의 봉인창"] = {
1293894,
},
["난이도"] = {
1293896,
},
["플레이어 선택 창 표시"] = {
1293897,
},
["세계 단계 - 영웅"] = {
1293898,
1295714,
},
["세계 단계 - 신화"] = {
1293899,
1295715,
},
["12.1 Delves - Fungarians03 - V04 - Taxi: T3 Patrol A"] = {
1293903,
},
["맹독살이 쌍둥이"] = {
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
["데지의 구토제 생성"] = {
1293933,
1293936,
},
["맹독 정화"] = {
1293939,
1294829,
1296183,
1296329,
1296336,
1308203,
},
["퍼즐 보상"] = {
1293943,
},
["Balance Points Mini-Game 07 - Kill Credit to Player Only [DNT]"] = {
1293944,
},
["왼쪽에 맹독 추가"] = {
1293951,
},
["가운데에 맹독 추가"] = {
1293952,
},
["오른쪽에 맹독 추가"] = {
1293953,
},
["절멸의 충격파"] = {
1293960,
},
["공허 소집"] = {
1293961,
1293963,
1293964,
},
["메마른 폭포수"] = {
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
["게걸스러운 분노"] = {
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
["진균 처리 장치 폭발"] = {
1294049,
},
["탄식하는 파도"] = {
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
["맹독 수호물"] = {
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
["장거리 사수 바라아트"] = {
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
["잊힌 연금술"] = {
1294172,
},
["[DNT] Brazier Aura Trigger"] = {
1294181,
},
["[DNT] Naigtal Fungal Spores VFX"] = {
1294193,
},
["해일의 불꽃"] = {
1305974,
},
["타락 퇴치"] = {
1294216,
},
["[DNT] Ghostly"] = {
1294224,
1310097,
},
["[DNT] Ghostly Slime Puddle"] = {
1294227,
},
["스조라크의 피"] = {
1294235,
},
["스조라크의 분노"] = {
1294237,
},
["바쉬니크의 혼합물"] = {
1294244,
1294250,
},
["영혼날개 추진력"] = {
1294245,
1305697,
},
["[DNT] Nascent Objectives Passed"] = {
1294249,
},
["[DNT] Exit Stairs Attained"] = {
1294257,
},
["죽음의 명령"] = {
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
["어두운 접촉"] = {
1294279,
},
["영혼인도 부적"] = {
1294286,
},
["치유 정신 집중 장식"] = {
1294294,
},
["핏빛 담즙"] = {
1294296,
1294298,
1294306,
1295951,
},
["성물 놓기"] = {
1294309,
},
["[DNT] Collect Full_Layout_BloodElf_Prefab_S02 Room"] = {
1294317,
},
["[DNT]Arcane Rift Visual"] = {
1294325,
},
["파동 추적자의 안구"] = {
1296971,
},
["오피디안 해골 호루라기"] = {
1296890,
},
["영혼을 찢는 독"] = {
1297099,
},
["[DNT]Void Infusion"] = {
1294337,
},
["검게 물든 담즙"] = {
1294346,
1294355,
1294359,
1294553,
1295949,
},
["점수 표시 전환"] = {
1294424,
},
["중앙 단상 파괴"] = {
1294433,
1294434,
1300532,
1301513,
1307268,
1307521,
1312399,
1312411,
},
["단지 공격!"] = {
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
["포자 폭풍"] = {
1294464,
},
["[DNT] Vehicle Exit Spell"] = {
1294473,
},
["Fledgling Corpseburster 01 - Summon [DNT]"] = {
1294474,
},
["전염병의 명령"] = {
1294478,
1294480,
},
["봉인된 타락 추적기"] = {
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
["치료용 약초"] = {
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
["타오르는 증폭"] = {
1294539,
1294540,
1294542,
1294547,
},
["영혼 되살리기"] = {
1294556,
1294558,
1294559,
1294560,
},
["날카로운 쉭쉭거림"] = {
1294557,
},
["치유의 두루마리 생성"] = {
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
["울라내장"] = {
1294614,
},
["형언할 수 없는 괴수"] = {
1294616,
},
["잠식하는 파멸"] = {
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
["독의 물결"] = {
1294637,
},
["진격하는 파멸"] = {
1294641,
},
["[DNT]Arcane Rift"] = {
1294647,
},
["얼음덩어리"] = {
1294649,
1294651,
1294653,
},
["맹독 파도"] = {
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
["할하다르 가두기"] = {
1294733,
},
["생명체 가두기"] = {
1294734,
},
["플레이어 가두기"] = {
1294735,
},
["배치 가능"] = {
1294741,
},
["왕의 굴하지 않는 바람"] = {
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
["맹독의 광란"] = {
1294762,
1294764,
},
["Generic: Interact"] = {
1294772,
},
["요동치는 무리"] = {
1294775,
},
["[DNT]Warlock Visual"] = {
1294781,
},
["12.1 Delves - Mixed01 - V04 - Book: Interact, Horizontal"] = {
1294783,
},
["결정 석화"] = {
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
["고뇌의 메아리"] = {
1295585,
1301407,
1301500,
},
["방울 소리"] = {
1294849,
1294859,
1294876,
1294920,
},
["혹한 발톱"] = {
1294851,
1294852,
},
["모욕적인 도발"] = {
1294855,
1295117,
},
["은하의 충격파"] = {
1294858,
},
["Egg Kill Credit [DNT]"] = {
1294863,
},
["Cosmetic - Small Squish [DNT]"] = {
1294865,
},
["전쟁 거북"] = {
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
["치유의 두루마리 생성 2번째 도전"] = {
1294885,
},
["황혼의 깨어남"] = {
1294886,
},
["Skiff Rider Aura - Bomb"] = {
1294891,
},
["루마의 해충 박멸기"] = {
1295253,
},
["껍질불꽃 투척기"] = {
1294908,
},
["비할 데 없는 기량"] = {
1294905,
},
["든든한 식량"] = {
1294926,
1297381,
},
["기어가는 불꽃"] = {
1295395,
},
["비할 데 없는 응수"] = {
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
["거북 말살"] = {
1294962,
1294974,
},
["Kill Credit x30 (DNT)"] = {
1294970,
},
["목욕 시간"] = {
1294985,
},
["회수한 병기"] = {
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
["저승의 분출"] = {
1295025,
1295261,
1295563,
},
["아즈타레크"] = {
1295038,
1295148,
},
["Cancel Conversations & Update Phase Shift [DNT]"] = {
1295044,
1308570,
1299300,
},
["고정된 의식"] = {
1295056,
},
["동요한 수정"] = {
1295061,
},
["[DNT] Summon Battery"] = {
1295075,
},
["폭발 전염병"] = {
1295082,
1295166,
1299949,
},
["흡수의 전염병"] = {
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
["남쪽 대기실"] = {
1295118,
},
["집계"] = {
1295127,
},
["영롱한 광채"] = {
1295147,
},
["기억 저편의 탐사"] = {
1295151,
},
["[DNT] Break Targeting + Uninteractible"] = {
1295154,
},
["발톱 회전베기"] = {
1295158,
},
["[DNT] Library Hallway"] = {
1295160,
},
["Prey Ghostly Cosmetic"] = {
1295172,
},
["[DNT] Screen Effect - Stormy"] = {
1295765,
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
["천 방어구"] = {
1295205,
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
["가죽 방어구"] = {
1295220,
},
["사슬 방어구"] = {
1295221,
},
["판금 방어구"] = {
1295222,
},
["[DNT] Teleport to Siege"] = {
1295241,
},
["냉기 깃든 증기"] = {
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
["공허 갈망의 증기"] = {
1295256,
1295575,
},
["진균 포자 증기"] = {
1295262,
},
["각성의 그릇"] = {
1295263,
1297631,
1297632,
1313131,
},
["맹독 중화"] = {
1295265,
},
["사슬을 끊는 증기"] = {
1295266,
1295536,
},
["Escape Rope [DNT]"] = {
1295291,
1310526,
},
["탈출용 밧줄"] = {
1295292,
1295294,
1310528,
1310529,
},
["마나 방벽 생성기"] = {
1295295,
},
["충격파 증폭기"] = {
1295296,
},
["영혼날개 깃털"] = {
1295297,
},
["해골공"] = {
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
["저항!"] = {
1295310,
},
["벗어난 공"] = {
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
["포자 짜내기"] = {
1295372,
},
["왜곡"] = {
1295381,
1295383,
},
["[DNT] Spore Eject"] = {
1295391,
},
["[DNT] Exit Spore"] = {
1295394,
},
["텃세의 광란"] = {
1295399,
},
["궁극의 꼬집기!"] = {
1295402,
},
["비정상적 본능"] = {
1295403,
},
["점박이 송사리"] = {
1295404,
1295412,
},
["독성 틀라피"] = {
1295405,
1295413,
},
["울라텍 뱀가물치"] = {
1295406,
},
["유황 진흙어"] = {
1295407,
1295415,
},
["똬리를 튼 별포식자"] = {
1295408,
1295416,
},
["추레한 쏜살어"] = {
1295409,
1295417,
},
["오염된 복어"] = {
1295410,
1295418,
},
["역병무리붙이"] = {
1295411,
1295419,
},
["울라텍 가물치"] = {
1295414,
},
["똬리의 섬"] = {
1295420,
},
["맹독 낚시"] = {
1295421,
1306775,
},
["사원 낚시"] = {
1295422,
1306779,
},
["금빛 불가사리"] = {
1295424,
},
["[DNT] Summon Wick"] = {
1295438,
},
["생선 사용"] = {
1295442,
},
["클락시드 맹독"] = {
1295446,
},
["악의적인 존재감"] = {
1295449,
},
["한여름 축제 이동 수단"] = {
1295458,
1296289,
},
["우주의 지각 변동"] = {
1295468,
},
["[DNT] Where Do I Go"] = {
1295461,
},
["불모의 땅으로 순간이동"] = {
1295466,
1297706,
},
["공허 추진체"] = {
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
["공허 우리"] = {
1295496,
1303942,
},
["[DNT] Void Corruption Aura"] = {
1295547,
},
["메마른 뿌리 파내기"] = {
1295573,
},
["울라텍의 집중"] = {
1295582,
},
["[DNT] No Take Candle! [OLD VERSION]"] = {
1295587,
},
["제트 추진"] = {
1295593,
1295594,
},
["공허 절단기"] = {
1295599,
},
["성운 폭격"] = {
1295602,
1295642,
1295646,
1295648,
1295652,
},
["죔쇠띠"] = {
1295604,
1295605,
},
["미끄러지는 일격"] = {
1295619,
},
["미궁 탐험 활성화"] = {
1295616,
},
["어스름내림"] = {
1295618,
},
["미궁 방 완료"] = {
1295620,
},
["온기 2"] = {
1295625,
},
["왜곡 걸음"] = {
1295631,
1295634,
1295637,
},
["강화의 강풍"] = {
1295649,
},
["항진균 복면"] = {
1295660,
1295686,
},
["위안의 마법부여"] = {
1295662,
},
["옭아매는 화살"] = {
1295677,
},
["[DNT] Pot Retaliate"] = {
1295680,
},
["아즈타레크 차원문"] = {
1295693,
},
["유독한 웅덩이"] = {
1295702,
},
["정보 획득"] = {
1295709,
1301248,
},
["제어장치 해킹"] = {
1295712,
},
["5분 흡수"] = {
1295726,
},
["겁쟁이가 아니야"] = {
1295729,
},
["[DNT] Screen Effect - Legion"] = {
1295746,
},
["[DNT] Screen Effect - Scourge"] = {
1295747,
},
["무질서의 일격"] = {
1295748,
},
["평원 횡단"] = {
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
["12.1 Delves - TwilightsBlade02 - V04 - Relics: Spawn"] = {
1295769,
},
["[DNT] Screen Effect - Titans"] = {
1295774,
},
["12.1 Delves - TwilightsBlade02 - V04 - Relic B: Spawn"] = {
1295786,
},
["역병의 파도"] = {
1306875,
1312427,
},
["우로보로스의 선물"] = {
1295803,
},
["싹트는 불길"] = {
1295806,
},
["기술 장치 위치 변환"] = {
1295810,
},
["[DNT] Earthen Hammer Work"] = {
1295813,
},
["폭풍 진영"] = {
1295827,
},
["탄력적인 용수철 덩굴"] = {
1295830,
},
["[DNT] Vine Knockback"] = {
1295847,
1295849,
},
["[DNT] Vine Knockdown"] = {
1295850,
},
["용수철 덩굴 놓기"] = {
1295853,
},
["찢어발기는 파편"] = {
1295854,
},
["포자의 잠"] = {
1295855,
},
["용수철 덩굴 붙잡기"] = {
1295871,
},
["서리불꽃 연사"] = {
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
["마법학자의 마법 서신"] = {
1295896,
1303933,
1309638,
},
["유연성 의식"] = {
1295898,
},
["치명타 및 극대화 의식"] = {
1295899,
},
["가속 의식"] = {
1295900,
},
["특화 의식"] = {
1295901,
},
["투영된 별자리표"] = {
1295915,
1300236,
1303893,
},
["토카의 다중 수호물"] = {
1305857,
},
["오색 화살"] = {
1295944,
1295946,
},
["린도르미의 광채"] = {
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
["독소 구름"] = {
1295955,
1309108,
},
["12.1 Delves - DevouringHost01 - V04 - Slime: Spawn"] = {
1295956,
},
["[DNT] Lindormi's Glow - Enable"] = {
1295957,
},
["날쌘 유령 독수리"] = {
1295958,
},
["[DNT] Pick Up Goober"] = {
1295982,
},
["대신 죽어라"] = {
1298270,
},
["공허폭풍으로 순간이동"] = {
1295992,
1295993,
1297765,
1297766,
},
["유독한 명령"] = {
1295996,
},
["12.0 - Housing - Jukebox - Play Song from Criteria"] = {
1295999,
1296038,
},
["야수 지배"] = {
1296000,
},
["포자 투사체"] = {
1296007,
},
["카피바라 방벽"] = {
1296032,
},
["아퀴르의 저주"] = {
1296548,
1296549,
1296669,
1296903,
1296910,
1297366,
1312692,
},
["음악연주기 끄기"] = {
1296044,
1296074,
},
["임시 방벽"] = {
1296064,
},
["원격 기폭장치 가동"] = {
1296075,
},
["원격 위치변환기"] = {
1296082,
},
["연사 프로토콜"] = {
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
["원격 기폭장치 설치"] = {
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
["아마니 창 장착 강제"] = {
1296142,
},
["Battle-Ready Amani Name Override [DNT]"] = {
1296144,
},
["기폭장치 격발"] = {
1296194,
1297375,
},
["병사의 긍지"] = {
1296209,
},
["괴저 질주"] = {
1296213,
1296229,
1296230,
1296387,
1296436,
},
["뱀의 탐색"] = {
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
["끈질긴 고조"] = {
1296227,
1296228,
},
["[DNT] Throw Umbral Attuning Shard"] = {
1296232,
},
["자료 전송"] = {
1296233,
},
["[DNT] Kill Credit Unused"] = {
1296234,
},
["폭발적인 깜짝 선물"] = {
1296235,
1296245,
1296249,
1297625,
},
["단축키"] = {
1296236,
},
["피하기와 사용 시점"] = {
1296237,
},
["소비용품 감별"] = {
1296239,
},
["생명력, 보호막, 치유"] = {
1296240,
},
["기력 및 집중"] = {
1296241,
},
["적 증원"] = {
1296242,
},
["방어와 피해 회피"] = {
1296246,
},
["강타의 삽"] = {
1296251,
1296252,
},
["[DNT] Tortollan Collectible Visual"] = {
1296287,
},
["동부 왕국으로 순간이동"] = {
1296288,
1297353,
},
["(DNT) Showdowns"] = {
1296293,
},
["할하다르 방화벽 프로토콜"] = {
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
["박리의 맹독"] = {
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
["철수 준비"] = {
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
["폭발하는 허울"] = {
1296391,
},
["찔러 넣는 창"] = {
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
["수거"] = {
1296412,
},
["박리의 점액"] = {
1296415,
1299149,
},
["UNUSED 12.0.7 Showdowns - Naigtal - Event - Floating Shrooms - unlock - Grapple - level 1 (and 2)"] = {
1296421,
},
["키식스의 파괴"] = {
1296435,
1296437,
},
["[DNT] Observation"] = {
1296442,
},
["사실상 돼지고기"] = {
1296449,
},
["식물성 단백질"] = {
1296450,
},
["불가사의한 버섯"] = {
1296454,
1296457,
1296517,
},
["잠 못 드는 집착"] = {
1296458,
1296459,
},
["아스탈로르의 고뇌"] = {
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
["중화된 독 응어리"] = {
1296472,
},
["아스탈로르의 징표"] = {
1296474,
},
["수수께끼의 신속"] = {
1296480,
},
["수수께끼의 정밀함"] = {
1296485,
},
["수수께끼의 기면증"] = {
1296487,
},
["되살아난 허울"] = {
1296490,
},
["영혼강탈 강화"] = {
1296492,
1296552,
1296587,
},
["빛장막 그늘"] = {
1296516,
},
["하우징 지구"] = {
1296528,
1319119,
1319120,
},
["집결지 차원문"] = {
1296530,
},
["거친 물살"] = {
1296538,
},
["알 복제 소환 해제"] = {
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
["끊임없는 박자"] = {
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
["울라텍을 향한 신념"] = {
1296714,
},
["피투성이 덫"] = {
1296727,
},
["초읽기!"] = {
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
["변화무쌍한 원시맹독"] = {
1297011,
},
["송곳니 질주"] = {
1296884,
},
["에테리얼 망령"] = {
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
["스톰송 날씨 제어기"] = {
1296939,
},
["흐림"] = {
1296941,
},
["모르자히의 지배"] = {
1296975,
1297022,
1297024,
},
["원시맹독"] = {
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
["허술한 장비!"] = {
1297020,
},
["정화된 맹독 분출"] = {
1297021,
1297215,
},
["위치변환기 사용"] = {
1297023,
},
["부상!"] = {
1297031,
},
["배고픔!"] = {
1297032,
},
["Light - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1297039,
},
["[DNT] End Cutscene - Update Zone Auras and Phase Shift"] = {
1297040,
},
["빛장막 휴대용 봉화"] = {
1297041,
},
["불붙인 어둠 횃불"] = {
1297043,
},
["불붙인 그늘 횃불"] = {
1297044,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Spell Visual, Hovering Orb"] = {
1297057,
},
["점멸 회오리 무효화"] = {
1297059,
},
["[DNT]Arena Trigger Visual"] = {
1297072,
},
["강화된 수호"] = {
1297073,
},
["중력 격돌"] = {
1297116,
1297117,
},
["아마니 영혼"] = {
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
["휘몰아치는 도끼"] = {
1300768,
1301560,
},
["사냥감: 고문"] = {
1297318,
1311952,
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
["유연성의 눈"] = {
1297386,
},
["치명타 및 극대화의 눈"] = {
1297387,
},
["가속의 눈"] = {
1297388,
},
["특화의 눈"] = {
1297389,
},
["학살의 시간"] = {
1297414,
1298343,
1298344,
1299540,
1299592,
1301227,
},
["비행 경로 - 개척자의 터전 따라가기"] = {
1297419,
},
["비행 경로 - 칼끝바람 해안 따라가기"] = {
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
["비전 반사"] = {
1297440,
},
["In Founders Point (DNT)"] = {
1297444,
1297452,
},
["다시 안식으로"] = {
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
["[DNT] Spell Override - Infuse with Void"] = {
1297592,
},
["[DNT] Dummy Cast"] = {
1297595,
},
["풍요의 제단"] = {
1297609,
1297610,
},
["늦어진 최후"] = {
1297618,
},
["일격기"] = {
1297621,
},
["영혼엮기"] = {
1297633,
1303916,
1309624,
},
["검게 물든 영혼의 보석"] = {
1297635,
},
["[DNT] Climb Ladder override"] = {
1297640,
},
["사다리 사용법 숙지"] = {
1297643,
},
["합동 방어"] = {
1297644,
1297645,
1297646,
1300175,
},
["번지는 불길"] = {
1314061,
},
["하셰이의 의례"] = {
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
["응징의 휘두르기"] = {
1297675,
1297677,
},
["응징의 힘"] = {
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
["물에 들어감"] = {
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
["치유의 물결 토템"] = {
1297764,
},
["[DNT] Abundance - Area Trigger"] = {
1297768,
},
["풍요 - 투사체"] = {
1297770,
},
["[DNT] Abundance - Area Trigger Visual"] = {
1297771,
},
["영혼 수호병 깨우기"] = {
1297772,
},
["갑작스러운 파열"] = {
1297779,
1297780,
1297781,
},
["자제"] = {
1297785,
},
["영광스러운 풍요!"] = {
1297788,
1299207,
},
["영혼살무사의 공명"] = {
1297789,
1297949,
1297950,
1298033,
1298061,
1298062,
1298063,
},
["강대한 격돌"] = {
1297797,
1297861,
1310033,
1318176,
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
["갈고리 지식"] = {
1297804,
},
["[DNT]Shield Visual"] = {
1297805,
},
["둔둔의 기묘한 형상"] = {
1297815,
},
["소환수 수호자 면역"] = {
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
["빛장막 갈고리 사격"] = {
1297853,
1302777,
},
["[DNT] Interact Blocker"] = {
1297855,
},
["포자 부표 터뜨리기"] = {
1297857,
},
["포자 부표 터뜨리기 가능"] = {
1297858,
},
["공허에 혼미해짐"] = {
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
["넘칠 듯한 풍요로움"] = {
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
["필멸의 출혈"] = {
1297918,
},
["[DNT] Beach ball visual"] = {
1297927,
},
["가벼운 착지"] = {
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
["파열하는 두꺼비 독소"] = {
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
["서리심장 맹독"] = {
1298011,
1298137,
1305912,
1305914,
},
["환영 포자 독소"] = {
1298052,
1298149,
1305920,
1305924,
},
["구렁로봇 8002 소환"] = {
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
["잔스라제트 - 영혼의 송곳니"] = {
1305366,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Periodic > Missile Targeting Aura"] = {
1298086,
},
["아마니 방책 목재 운반"] = {
1298088,
},
["주 단상 파괴 시험용"] = {
1298096,
},
["[DNT] Generic Timer (30 sec)"] = {
1298098,
},
["일등항해사 네마의 선원으로 징집됨"] = {
1298099,
},
["[DNT] Generic Timer Expired"] = {
1298100,
},
["생명력 10퍼센트"] = {
1298115,
},
["Kill Credit x1 (DNT)"] = {
1298129,
},
["[DNT] Generic Timer (3 mins)"] = {
1298136,
},
["정예 감독관"] = {
1298148,
},
["정예 주둔 - 검은별 군단"] = {
1298150,
},
["정예 주둔 - 차원 횡단자"] = {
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
["비늘결속 전령의 피리"] = {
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
["비릿한 역류"] = {
1298228,
},
["발 전역 퀘스트"] = {
1298232,
},
["나익탈 전역 퀘스트"] = {
1298233,
},
["[DNT] Quest Complete: World Boss Heroic - Val"] = {
1298234,
},
["[DNT] Quest Complete: World Boss Heroic - Naigtal"] = {
1298235,
},
["기운"] = {
1298244,
},
["빙하의 명령"] = {
1298248,
},
["관통의 명령"] = {
1298249,
},
["훠이"] = {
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
["역병의 절단"] = {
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
["맹독 방벽"] = {
1298372,
},
["똬리의 제단의 오염"] = {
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
["아마니 서판 읽기"] = {
1298382,
1303897,
},
["타락한 독소"] = {
1298395,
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
["부식하는 승리"] = {
1298432,
},
["모조의 분출"] = {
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
["튕기기 2"] = {
1298524,
},
["[DNT] Beach ball charge 2"] = {
1298525,
},
["충돌 나룻배"] = {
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
["갈래 숨결"] = {
1298603,
},
["천천히 느긋하게"] = {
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
["하셰이의 명령"] = {
1298647,
1298656,
},
["Dezi's Emetic Created - Push Loot [DNT]"] = {
1298652,
},
["나익탈로 순간이동"] = {
1298653,
1298655,
},
["발로 순간이동"] = {
1298657,
1298658,
},
["도끼 다발 투척"] = {
1298668,
1298669,
1298670,
1298762,
1298765,
},
["잔류의 대가"] = {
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
["요동치는 휩쓸기"] = {
1298789,
},
["루마의 순간이동 두루마리"] = {
1298793,
1299297,
},
["길 잃음"] = {
1298796,
},
["불안정한 독소"] = {
1298812,
},
["방진 돌진"] = {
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
["토크자라의 축복"] = {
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
["야만적인 강타"] = {
1298922,
1298924,
1298933,
},
["선회포"] = {
1298926,
},
["동시에 울리는 방울 소리"] = {
1298931,
1298935,
},
["12.1 Delves - HexTrolls01 - V04 - Intro NPC: Talk to Me + Area Trigger"] = {
1298937,
},
["둔둔이 됨"] = {
1298943,
1299019,
},
["꼬리 낫"] = {
1298949,
},
["둔둔화"] = {
1298950,
},
["셸맨 195년산"] = {
1298954,
},
["롬매스 설득"] = {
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
["깡총걸음 룬"] = {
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
["경화 프로토콜"] = {
1298989,
},
["개조된 어둠접목 목줄"] = {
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
["피의 폭풍"] = {
1299025,
},
["12.1 Delves - HexTrolls01 - V04 - Chest, Gauntlet: Summon"] = {
1299028,
},
["12.1 Delves - HexTrolls01 - V04 - Chest, Gauntlet: Interact, Missile"] = {
1299029,
},
["전설의 솔플 가능? 가능!: 아즈타레크"] = {
1299041,
1299681,
},
["울라텍의 보루"] = {
1299043,
},
["죽음의 방울 소리"] = {
1299053,
1299080,
},
["혼돈 충돌"] = {
1299077,
1299078,
},
["장식 - 탈것 특수 (대상 포함)"] = {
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
["흉포한 도약"] = {
1299125,
1299133,
},
["12.1 Delves - HexTrolls01 - V04 - Rune Chest: Targeting"] = {
1299152,
},
["정화의 불길 대상"] = {
1299183,
1299198,
1299229,
1299231,
},
["해치워라!"] = {
1299217,
},
["페페 하우징 장식"] = {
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
["풍요 - 돌아가는 투사체"] = {
1299254,
},
["냉혹한 단두대"] = {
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
["Q2 시각효과"] = {
1299304,
},
["Quest Completion Clone Event Spell - Ruma's Satchel Teleport VFX [DNT]"] = {
1299305,
},
["한여름 불꽃축제 표시"] = {
1299311,
1299912,
1299928,
},
["[DNT] Cleansing Progress in Scenario"] = {
1299312,
},
["창살문 보기"] = {
1299319,
},
["12.1 Delves - HexTrolls01 - V04 - Intro NPC: End Second Taxi"] = {
1299320,
},
["공 차기"] = {
1299338,
},
["득점"] = {
1299355,
1299362,
},
["넘칠 듯한 보물 소환"] = {
1299386,
1299387,
1299388,
},
["코브라 송곳니"] = {
1299389,
},
["지팡이 운반"] = {
1299394,
},
["찢어발겨짐"] = {
1299405,
},
["코브라 회전베기"] = {
1299409,
},
["[DNT] Val - Impotus - Post-Questline Title Change"] = {
1299412,
},
["수호물 수리"] = {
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
["격자 결속 사슬"] = {
1299457,
1299458,
1299543,
},
["우산 계측기"] = {
1299459,
},
["우두머리 단계 사이 생명력 회복"] = {
1299472,
},
["우두머리 0단계 생명력"] = {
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
["생명체 속성"] = {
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
["분쇄강타"] = {
1299493,
1299494,
},
["암흑 물질 압도"] = {
1299496,
1299497,
},
["선스트라이더 옴니움 복제물"] = {
1299503,
1300727,
},
["고대의 심판"] = {
1299506,
},
["진균 무리붙이"] = {
1299508,
},
["토벌"] = {
1299509,
},
["빛장막 안전 귀환 신호기"] = {
1299514,
},
["빛장막 귀환 신호기"] = {
1300188,
1300189,
},
["맹독의 심장"] = {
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
["풍요로운 지하의 주화"] = {
1299537,
},
["풍요로운 동료 경험치"] = {
1299553,
},
["풍요로운 하우징 장식"] = {
1299554,
},
["풍요로운 보급품"] = {
1299555,
},
["생기 소모"] = {
1299572,
},
["저주받은 땅과 물"] = {
1299580,
},
["[DNT] Kite Ping"] = {
1299599,
},
["전언"] = {
1299603,
1299649,
1299652,
1299653,
1299654,
1299655,
},
["고이는 독"] = {
1299619,
},
["기원"] = {
1299673,
1299722,
},
["물 좋은 주점"] = {
1299690,
},
["아마니 영혼 해방"] = {
1299704,
1299706,
1299708,
1299709,
1299712,
1299747,
1299748,
},
["자료 해독 시뮬레이터"] = {
1299723,
},
["영혼살무사의 저주"] = {
1303159,
},
["밀기!"] = {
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
["독성 배양"] = {
1299759,
1299760,
1299761,
1299762,
1299763,
1300011,
},
["어미의 은혜"] = {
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
["저주받은 기념품에서 돌아오는 순간이동"] = {
1299774,
},
["곰의 광란"] = {
1299828,
1299955,
1299959,
1300045,
1300769,
1304641,
1305055,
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
["지옥의 비밀: 포식 전문화 선택"] = {
1299931,
},
["원한 서린 공세"] = {
1299940,
},
["유독한 폭우"] = {
1299960,
1299967,
1300126,
1300131,
1300142,
1309275,
1309277,
},
["울라텍 머리 잠복"] = {
1299977,
},
["불멸의 똬리"] = {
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
["갈폰 소환"] = {
1300041,
},
["갈폰의 보살핌"] = {
1300042,
1300159,
},
["레트아카 소환"] = {
1300056,
},
["따뜻한 레트아카의 존재감"] = {
1300057,
1300160,
},
["울라텍 바실리스크"] = {
1300061,
},
["어둠 속의 승부수"] = {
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
["포식자의 기만"] = {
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
["소환 유지 테스트"] = {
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
["수액 발구르기"] = {
1300166,
},
["반투스 룬: 부식수렁"] = {
1300173,
1300174,
},
["RP 대화 말풍선"] = {
1300208,
1302719,
1302722,
},
["[DNT] Talking Head Conversation Root of Survival"] = {
1300213,
},
["흐르는 정기"] = {
1300219,
},
["잠복지진"] = {
1300227,
1300228,
},
["어둠에 물듦"] = {
1300246,
1322131,
},
["암흑 만개"] = {
1300260,
1300261,
},
["Ohn'ahran Plains Endeavor [DNT]"] = {
1300295,
},
["큰 알 떨어뜨리기"] = {
1300324,
},
["게걸스러운 파멸비늘"] = {
1300325,
1303405,
},
["아킬존의 인장"] = {
1300348,
1313723,
1313740,
},
["[DNT] Send Soul"] = {
1300363,
},
["가혹한 기수의 힘"] = {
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
["치솟는 폭풍"] = {
1300374,
1300376,
1301993,
1304644,
},
["공허한 감시자"] = {
1300386,
},
["증거"] = {
1300397,
},
["충만한 타액"] = {
1301229,
1301552,
},
["[DNT] Vine Grip Movement Force"] = {
1300421,
},
["새기는 칼날"] = {
1300463,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Stake: Spawn, FX"] = {
1300476,
},
["포자 강하"] = {
1300482,
},
["새어 나오는 오물"] = {
1300486,
},
["[DNT] Showdowns - Val - Ch1 Q03 - On Abandon (JTL)"] = {
1300487,
},
["[DNT] Ping Soul Guardian"] = {
1300492,
},
["원한에 찬 추격"] = {
1300503,
1308781,
},
["3단계 시작 지점으로 순간이동"] = {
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
["[SNT] 짭짤한 기념품"] = {
1300542,
},
["옭아매기"] = {
1300547,
1300555,
1300558,
1300574,
1300577,
1300651,
},
["제공받은 은혜"] = {
1300559,
},
["은혜 투사체"] = {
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
["관련 퀘스트 취소"] = {
1300645,
},
["[DNT] Mosquito Cosmetic"] = {
1300673,
1303889,
},
["복수심에 불타는 방패"] = {
1300681,
},
["[DNT] Reform Boss Cosmetic"] = {
1300683,
1305417,
},
["피의 응징"] = {
1300690,
},
["실탄 장전: 폭발 사격"] = {
1300701,
},
["어둠덩굴손"] = {
1300702,
},
["어둠채찍"] = {
1300708,
},
["알 제거 시험용"] = {
1300741,
},
["[DNT] Place Tomalley"] = {
1300745,
},
["다가오는 은혜 소환"] = {
1300756,
},
["다가오는 은혜 신호"] = {
1300757,
},
["[DNT] Self-Stacking Slow"] = {
1300788,
},
["[DNT] Self-Stacking Slow (vehicle hierarchy target)"] = {
1300790,
},
["고리 통과"] = {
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
["오염된 일격"] = {
1300803,
},
["[DNT] Open Player Choice"] = {
1300826,
},
["향 끄기"] = {
1300836,
},
["유령의 똬리 위치 테스트"] = {
1300845,
},
["[DNT] Scenario Paused"] = {
1300852,
},
["[DNT] Offered Escape"] = {
1300854,
},
["타락한 생명력"] = {
1300869,
1300879,
1301021,
1301025,
1301026,
1301027,
1301029,
},
["송곳니의 의식"] = {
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
["재구성 중..."] = {
1300889,
},
["정화된 생명력"] = {
1300906,
1302857,
1302859,
1303134,
1303138,
1303148,
1314094,
1314095,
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
["핏빛 격류"] = {
1300980,
1300982,
1300997,
1308540,
},
["투기장 가면"] = {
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
["[DNT] Reapply Splash!"] = {
1301055,
},
["업적 죽음의 손길"] = {
1301056,
},
["경질화된 뱀 맹독 소환"] = {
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
["여덟 번의 일월식"] = {
1301108,
1305870,
1305873,
1310731,
},
["[DNT]Impact Check"] = {
1301109,
},
["저승의 포효"] = {
1301110,
},
["[DNT] Jump Back 4 yd (high)"] = {
1301134,
},
["복제물"] = {
1301143,
1301152,
},
["부정한 절정"] = {
1301295,
1329236,
},
["피에 굶주린 신자"] = {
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
["암흑 탈피"] = {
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
["맹독의 제물"] = {
1301192,
1301631,
1301646,
1301652,
},
["들으시오!"] = {
1301228,
1302370,
},
["[DNT] Promoter Credit"] = {
1301238,
1319153,
},
["세스랄리스의 고통"] = {
1301245,
1301254,
1301256,
},
["[DNT] Miniboss Totem Interact"] = {
1301246,
},
["부식성 선물"] = {
1301266,
1304849,
1306440,
1310675,
1311162,
1311607,
},
["부식하는 전서"] = {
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
["선혈로 물든 발톱"] = {
1301286,
},
["잔알라이의 영혼"] = {
1301289,
1301344,
},
["12.1 Delves - Ethereals02 - V04 - Taxi, Entrance: Cancel Aura"] = {
1301297,
},
["12.1 Delves - Ethereals02 - V04 - Taxi, Midpoint: Cancel Aura"] = {
1301302,
},
["[DNT] Boss Controller"] = {
1301306,
1314903,
1314906,
},
["[DNT] Arena Controller"] = {
1301307,
},
["찍어 넘기기"] = {
1301350,
1301353,
},
["괴물 소환"] = {
1301360,
1301363,
1301364,
1301365,
1322493,
},
["아마니 아이기스"] = {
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
["뼈절단자"] = {
1301413,
1301416,
1301507,
1301508,
1301509,
},
["불길 속에서"] = {
1301417,
},
["[DNT] Large Rock Interact [3]"] = {
1301473,
},
["뜨거운 감자"] = {
1301477,
},
["저주받은 광맥"] = {
1301480,
},
["저주받은 광채백은"] = {
1301486,
},
["저주받은 광명구리"] = {
1301492,
},
["저주받은 암영주석"] = {
1301494,
},
["저주받은 광맥 과부하"] = {
1301495,
},
["독소 발생"] = {
1301498,
},
["[DNT] Spawn Ignedus"] = {
1301502,
},
["공허무리"] = {
1301511,
1301793,
1301794,
1302096,
1302098,
1310729,
},
["어둠의 탈태"] = {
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
["고이는 독화살"] = {
1301595,
},
["헐거운 치아"] = {
1301586,
},
["섬뜩한 의식 거행"] = {
1301596,
1301597,
},
["12.1 Curse Surge - Ritual Pole 3 Active - 2. Aura"] = {
1301610,
},
["저주받은 약초"] = {
1301643,
},
["저주받은 은빛잎사귀"] = {
1301647,
},
["저주받은 아제뿌리"] = {
1301649,
},
["저주받은 마나 백합"] = {
1301651,
},
["저주받은 핏빛찔레"] = {
1301654,
},
["저주받은 평온의 꽃송이"] = {
1301655,
},
["저주받은 약초 과부하"] = {
1301657,
},
["[DNT] Pathway Rock Bumper FX"] = {
1301660,
},
["수문장"] = {
1301666,
1301671,
1301687,
},
["피 채취"] = {
1301686,
1301689,
},
["축복받은 서약"] = {
1301732,
1301739,
},
["비산 시야"] = {
1301740,
},
["[DNT] Spawn Health Pickup - 3"] = {
1301801,
},
["심장 방어"] = {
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
["용사의 포효"] = {
1301848,
},
["피에 굶주린 도끼"] = {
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
["소환수 구출"] = {
1301889,
1323513,
},
["[DNT] Recently Dreadmarched Aura"] = {
1301895,
},
["타락 회수"] = {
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
["오라, 아마니여!"] = {
1302036,
},
["연결 지점 생성"] = {
1302041,
},
["Test Thisalee And Zen'Tabra Scene (DNT)"] = {
1302044,
},
["핏빛 토사물"] = {
1302047,
},
["테르티우스"] = {
1302055,
},
["[DNT] Venom Pool"] = {
1302058,
},
["세쿤두스"] = {
1302060,
},
["프리무스"] = {
1302061,
},
["[DNT] Darkness - Room Atmosphere"] = {
1302074,
},
["차는 중..."] = {
1302080,
},
["Vehicle Casts: Wandering Spirit [DNT]"] = {
1302090,
1311125,
1311133,
},
["[DNT] Phase Shift - Val - Ch3 Q03"] = {
1302097,
},
["개굴!"] = {
1302099,
},
["|cnIQ4:성운의 공허핵|h|R"] = {
1302116,
},
["[DNT] Check Totals"] = {
1302125,
},
["[DNT] Cleanse Corruption"] = {
1302126,
},
["수줍음!"] = {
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
["간식!"] = {
1302149,
1302150,
1302159,
1302163,
},
["하셰이의 등장"] = {
1302155,
},
["하셰이 퇴장"] = {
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
["히드라 미끼 놓기"] = {
1302234,
},
["Key to the Arcantina - KM Test [DNT]"] = {
1302235,
},
["기도하는 중"] = {
1302243,
},
["옴니움 장서"] = {
1302265,
},
["고통의 쇄도"] = {
1302287,
1302289,
},
["약자 착취"] = {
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
["공허술"] = {
1302335,
},
["[DNT] Club Promoted"] = {
1302373,
},
["[DNT] Remove Auras from Vehicle"] = {
1302377,
},
["해저 선술집 방문!"] = {
1302395,
1302396,
},
["Generic - Kneel (Dismount, breaks on movement/combat/damage, Channeled) [DNT]"] = {
1302483,
},
["모두 둥실둥실"] = {
1302494,
},
["울라텍의 결속"] = {
1302504,
1302505,
1303189,
1303347,
},
["발리라의 회고"] = {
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
["에테리얼 어둠"] = {
1302519,
},
["역병 거품 파도 보호"] = {
1302520,
},
["[DNT] Corruption Stacks Hack Aura"] = {
1302523,
},
["12.1 Delves - HexTrolls01 - V04 - Rune, Intro: Interact [no cast]"] = {
1302531,
},
["타락 획득"] = {
1302546,
},
["<DNT> 100"] = {
1302575,
},
["악성 점액질"] = {
1302686,
1303473,
},
["<DNT> 200"] = {
1302579,
},
["저주받은 독"] = {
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
["독기 간헐천"] = {
1302831,
1302840,
1303476,
},
["부식의 역병"] = {
1303475,
},
["추악한 돌진"] = {
1302619,
},
["울라텍의 축복"] = {
1302646,
},
["이야기 나가기"] = {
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
["광분의 사격"] = {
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
["부패한 덫"] = {
1302794,
1302795,
1302796,
},
["12.1 Delves - HexTrolls01 - V04 - Spellstorm Rift: FX"] = {
1302821,
},
["로아 귀속"] = {
1302823,
},
["[DNT] Visible"] = {
1302830,
},
["[DNT]Fire Venom Orbs"] = {
1302839,
},
["독성 화상"] = {
1302842,
},
["[DNT] Apply Small Magnet"] = {
1302851,
},
["로아 귀속: 할라지"] = {
1302860,
},
["로아 귀속: 아킬존"] = {
1302861,
},
["로아 귀속: 잔알라이"] = {
1302862,
},
["로아 귀속: 날로라크"] = {
1302863,
},
["꿰뚫는 돌파"] = {
1302872,
},
["그래, 노새!"] = {
1302879,
},
["맹독 포효"] = {
1302884,
1302917,
},
["[DNT] Impotus Cage Despawn"] = {
1302889,
},
["[DNT] Swap Brazier Model to On"] = {
1302912,
},
["잔알라이 화로에 불 붙이기"] = {
1302928,
1308381,
},
["광명의 보루"] = {
1302952,
},
["격동감시자"] = {
1302965,
},
["<DNT> - In warning trigger"] = {
1302967,
},
["josh test"] = {
1302975,
},
["[DNT] Curse of the Isle - Cancel"] = {
1302977,
},
["사냥감: 섬의 저주"] = {
1302988,
},
["[DNT] Cosmetic - Eat Meat"] = {
1303025,
},
["동참"] = {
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
["맹독폭포"] = {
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
["작투의 저주"] = {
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
["공중 강타"] = {
1303101,
1303105,
1303108,
1303111,
1303115,
1303120,
},
["섬의 축복"] = {
1303107,
},
["[DNT]Pedestal Stalker Highlight Left"] = {
1303127,
},
["직업 활성화 중"] = {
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
["[DNT] Val - Ch1 Q02 - Wave Combat Aura"] = {
1303158,
},
["[DNT] Power Bar Color"] = {
1303167,
1305045,
},
["천상의 광휘"] = {
1303168,
1303169,
1313963,
1314098,
1314099,
},
["반투스 룬: 영혼살무사 네크잘리"] = {
1303172,
1303180,
},
["반투스 룬: 매장된 파수꾼"] = {
1303173,
1303181,
},
["반투스 룬: 토르톨란 탐험가"] = {
1303174,
1303182,
},
["반투스 룬: 바쉬니크"] = {
1303175,
1303183,
},
["반투스 룬: 스조라크"] = {
1303176,
1303184,
},
["반투스 룬: 벡스훌과 이스라즈"] = {
1303177,
1303185,
},
["반투스 룬: 줄잔"] = {
1303178,
1303186,
},
["반투스 룬: 울라텍"] = {
1303179,
1303187,
},
["해변에서 탐색자를 찾으세요!"] = {
1303203,
1303206,
},
["불타는 공물"] = {
1303221,
1303225,
},
["수수께끼의 공물"] = {
1303259,
},
["금빛 폭발"] = {
1303268,
1303283,
1303288,
},
["[DNT] Time Remaining"] = {
1303277,
},
["뱀의 길"] = {
1303279,
},
["[DNT] Timer Removal"] = {
1303281,
},
["빨라지는 흐름"] = {
1303284,
},
["차폐의 안개"] = {
1303285,
},
["KC: 전리품"] = {
1303287,
},
["뱀의 창시"] = {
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
["영혼 감옥 장식"] = {
1303349,
},
["[DNT] Clear Buffs"] = {
1303352,
},
["이글거리는 황금"] = {
1303372,
},
["가시 돋친 보루"] = {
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
["개인 최고 기록:"] = {
1303395,
},
["건설 창: 잔칫상"] = {
1303404,
},
["결함: 약화"] = {
1303410,
},
["석화의 독침"] = {
1305163,
},
["아늑한 모닥불"] = {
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
["핏빛 원한"] = {
1303479,
},
["수치스러운 표현"] = {
1303494,
},
["잔혹한 찌르기"] = {
1303496,
},
["판 생성"] = {
1303524,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Tower to Stake, Double Beam"] = {
1303527,
},
["밀쳐내기 면역"] = {
1303536,
},
["독 차원문"] = {
1303547,
},
["변화무쌍한 칼날"] = {
1303548,
},
["비산 포자"] = {
1303550,
},
["흘린 피부"] = {
1303601,
1303611,
1306480,
},
["빛벼림 갈고리총"] = {
1303597,
},
["마나괴철로 위치변환기 연결망"] = {
1303600,
},
["차원문 교각"] = {
1303602,
},
["균열 진입기"] = {
1303604,
},
["마도공학자의 물품"] = {
1303605,
},
["[DNT] Maintain Summon: Pamphlet Vehicle"] = {
1303628,
1303629,
},
["진정한 조사 중의 조사"] = {
1303630,
},
["알 성장 및 발광"] = {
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
["조각칼 들기"] = {
1303828,
},
["흙 뿌리기"] = {
1303831,
},
["바닥 청소 (빗자루, 거품) (엘프)"] = {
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
["야만적인 고함"] = {
1303951,
},
["동요하는 구속"] = {
1303955,
},
["[DNT] Green Shader"] = {
1303970,
},
["Flag Fishing Daily Blocker [DNT"] = {
1303993,
},
["맹독 뇌우"] = {
1303995,
},
["Flag Fishing Daily Blocker + Clear All Quests [DNT]"] = {
1304011,
},
["섬뜩한 재생"] = {
1304498,
1311082,
},
["정신독침"] = {
1304035,
},
["형언할 수 없는 공포"] = {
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
["악성 종양 시각 오라"] = {
1304329,
},
["유독한 괴성"] = {
1304373,
1304374,
},
["냉혈한 절교"] = {
1304378,
},
["위상 전환 사잇단계 01 -> 02 테스트"] = {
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
["블록 생성"] = {
1304621,
1306001,
1307026,
},
["12.1 Delves - Ethereals02 - V04 - Boss: Step Begin"] = {
1304631,
},
["응고 중"] = {
1304656,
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
["스며 나오는 발구르기"] = {
1304839,
},
["유령 투기장"] = {
1304852,
1306600,
},
["AI Brains - Attack 1H Breakable (DNT)"] = {
1304855,
},
["유령 검투사"] = {
1304856,
},
["하셰이 땅속 숨기"] = {
1304891,
},
["하셰이 출현"] = {
1304896,
},
["항아리 지배"] = {
1304919,
},
["황폐해짐"] = {
1304948,
},
["공허흉터"] = {
1304949,
},
["Follow Leaf Trail (DNT)"] = {
1304958,
},
["부식된 영혼"] = {
1305004,
1310494,
},
["부식 제어"] = {
1305026,
},
["[DNT] Miniboss Door Locked FX"] = {
1305060,
},
["[DNT] Miniboss Door Unlocked FX"] = {
1305062,
},
["던져진 독"] = {
1305068,
1307365,
},
["영적인 보호"] = {
1305071,
},
["유령의 바람"] = {
1305075,
},
["페이의 불꽃"] = {
1329030,
},
["무리의 지배자"] = {
1305084,
},
["금고 질주"] = {
1305107,
},
["수액 부르기"] = {
1305120,
},
["빛나는 자부심"] = {
1305147,
},
["똬리의 축복"] = {
1305165,
},
["대지로 벼려낸 강타"] = {
1305215,
},
["아마니의 감화"] = {
1305218,
},
["지각 강타"] = {
1305223,
1305225,
},
["뒤집힌 속"] = {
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
["맹독의 선물"] = {
1305348,
},
["12.1 Delves - TwilightsBlade02 - V02 - Crypt Door: Spawn [FX]"] = {
1305349,
},
["아라시 어린이 대상 02"] = {
1305370,
},
["[DNT]Pedestal Stalker Highlight Intro"] = {
1305373,
},
["고기 토막 집어삼키기"] = {
1305374,
},
["집어삼킨 힘"] = {
1305376,
},
["부식성 돌개바람"] = {
1305382,
1305383,
1305385,
1305386,
1305387,
1305404,
1305407,
},
["지반 약화"] = {
1313472,
},
["[DNT]Poison Tornado"] = {
1305406,
},
["[DNT] Create Grant Vine Grip Trigger"] = {
1305423,
},
["영롱한 은총"] = {
1305428,
},
["중독된 걸음"] = {
1305440,
},
["영혼날개 공수"] = {
1305613,
},
["숨겨진 죽음 발동"] = {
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
["불안정한 맹독 주머니"] = {
1305678,
1305710,
1305714,
1305717,
1305720,
},
["장식 파괴"] = {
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
["광전사 지원 순간이동 V2"] = {
1305707,
},
["독성 혈소판"] = {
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
["핏빛 강하"] = {
1305821,
1305825,
},
["엉기는 화살"] = {
1305826,
1305832,
1307614,
},
["뱀 발구르기"] = {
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
["저편의 속삭임"] = {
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
["피에 굶주린 피조물"] = {
1305933,
},
["[DNT] Large Rock Interact [2]"] = {
1305935,
},
["울라텍의 자손 깃발"] = {
1305961,
},
["[DNT] Out of Combat AreaTrigger Aura"] = {
1305970,
},
["[DNT] Out of Combat Boulder Toss Periodic Aura"] = {
1305971,
},
["수액 망둥이"] = {
1305972,
1305984,
},
["낄낄대는 해골"] = {
1305973,
1305985,
},
["기괴한 철갑상어"] = {
1305975,
1305986,
},
["수많은 눈의 가자미"] = {
1305976,
1305987,
},
["성운의 공허핵"] = {
1305977,
},
["쌍두 백중어"] = {
1305978,
1305988,
},
["혐오스러운 아귀"] = {
1305979,
1305989,
},
["용군단의 징후"] = {
1305981,
},
["[DNT] Uncoiling"] = {
1306010,
},
["[DNT] Soul Transfer"] = {
1306012,
},
["테스트 발동 주문"] = {
1306018,
},
["[DNT] Pathway Visual"] = {
1306066,
},
["바위 떨어뜨리기"] = {
1306071,
1311720,
1311721,
},
["흉포한 날개 작렬"] = {
1306074,
},
["고립된 파열"] = {
1309532,
},
["칭호: 빛의 신도"] = {
1306123,
1307647,
},
["지각 변동 제거 신호"] = {
1306130,
},
["압착됨"] = {
1306132,
1306134,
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
["지저분한 포식자"] = {
1306226,
1306227,
1306307,
1306330,
},
["부패 사출"] = {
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
["아즈타레크의 메아리 소환"] = {
1306256,
},
["쿨지의 은총"] = {
1306259,
1306260,
},
["새로운 독"] = {
1306290,
},
["뒤틀리는 맹독"] = {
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
["중앙 단상 알 파괴"] = {
1306334,
},
["[DNT] Talking - Stage 02"] = {
1306343,
},
["서 있는 동작 금지"] = {
1306348,
},
["사색 중"] = {
1306360,
},
["그릇 빙의"] = {
1306365,
},
["Bowl Vehicle Visuals [DNT"] = {
1306367,
},
["쏟기"] = {
1306372,
},
["Spill [UNUSED]"] = {
1306377,
},
["태동하는 허기"] = {
1306382,
1306383,
},
["\"오색의 가능성\" 퀘스트 완료"] = {
1306427,
},
["[DNT] Ghostly Visage"] = {
1306435,
},
["횃불 빙의"] = {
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
["사술: 용매"] = {
1306489,
1306491,
1307029,
},
["아마니 제련장인의 글레이브 획득"] = {
1306496,
},
["아마니 제련장인의 선반 획득"] = {
1306497,
},
["마력 깃든 영원노래 송어 획득"] = {
1306500,
},
["둘둘 말린 아마니 작살 획득"] = {
1306501,
},
["고급스러운 선장의 병 획득"] = {
1306502,
},
["실체 없는 야외 등불 획득"] = {
1306503,
},
["꿰뚫는 아마니 청금석 획득"] = {
1306504,
},
["늘어난 뱀가죽 선반 획득"] = {
1306509,
},
["벽걸이 모비 획득"] = {
1306510,
},
["토르톨란 휴대 자루 획득"] = {
1306512,
},
["피의 제물"] = {
1306517,
1306549,
1306550,
1306641,
1306657,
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
["완성된 단두대"] = {
1306624,
},
["보라색 하우징 염료"] = {
1306629,
},
["맹독의 저주에 걸린 파편"] = {
1306630,
},
["12.1 Ulatek - L01 - Ground Pearl - Aura"] = {
1306633,
},
["검은색 하우징 염료"] = {
1306642,
},
["뱀 처치"] = {
1306643,
},
["[DNT]Zul'jan Transform"] = {
1306649,
},
["나즈쿨라의 아뮬렛"] = {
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
["발구르기 감지기"] = {
1306688,
1310034,
1311983,
},
["토르톨란 장부"] = {
1306716,
},
["[DNT]Mor'zahi Possession"] = {
1306741,
1306745,
},
["악성 토템"] = {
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
["산란무리 차원문"] = {
1306774,
},
["지점으로 도약 돌진"] = {
1306782,
},
["[DNT]Beams To Coffins"] = {
1306791,
},
["파란색 하우징 염료"] = {
1306796,
},
["갈색 하우징 염료"] = {
1306797,
},
["녹색 하우징 염료"] = {
1306799,
},
["주황색 하우징 염료"] = {
1306801,
},
["빨간색 하우징 염료"] = {
1306802,
},
["흰색 하우징 염료"] = {
1306803,
},
["노란색 하우징 염료"] = {
1306804,
},
["할라지의 인장"] = {
1306805,
1313741,
},
["날로라크의 인장"] = {
1306806,
1313739,
},
["[DNT] Punch Tree"] = {
1306807,
},
["잔알라이의 인장"] = {
1306808,
1313724,
},
["[DNT]Mummy Spawning"] = {
1306809,
},
["회복의 바람"] = {
1306823,
},
["출현하는 폭발"] = {
1306830,
1306831,
},
["불안정한 공허의 마력"] = {
1306843,
},
["조개껍데기 분출"] = {
1306848,
1306849,
1306850,
1306851,
},
["독성 광선"] = {
1306854,
1306855,
},
["맹독의 귀환 물약"] = {
1306865,
},
["너덜너덜한 토르톨란 두루마리"] = {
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
["황금골"] = {
1306886,
},
["[DNT]Zul'jan Sacrifice Nova"] = {
1306887,
},
["언더시티"] = {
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
["희생의 의식"] = {
1306962,
1306965,
},
["[DNT] Earth Empower Beam to Shaman"] = {
1306986,
},
["[DNT] Summon Secret Souvenir 26"] = {
1306995,
},
["작은 물고기"] = {
1306999,
1307046,
},
["무리!"] = {
1307010,
},
["[DNT] Masked"] = {
1307012,
},
["아퀴르 정예"] = {
1307015,
},
["그물방직공"] = {
1307017,
},
["[DNT]Orweyna Transform"] = {
1307034,
},
["영혼 탄생 효과"] = {
1307041,
},
["[DNT] Melee Damage Down"] = {
1307064,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman, Long Ramp, Right: Periodic"] = {
1307069,
},
["무기 약탈"] = {
1307085,
},
["탐욕의 무게"] = {
1307091,
},
["[DNT] Stir Pot"] = {
1307094,
},
["으스러지는 하늘"] = {
1307102,
1307108,
1307142,
1307150,
},
["수류탄 던지기"] = {
1307121,
1307126,
1307137,
1309741,
},
["코브라 소환"] = {
1307122,
1307147,
},
["포식자의 기민함"] = {
1307141,
},
["동요하지 않는 자"] = {
1307145,
},
["Jeytha Dummy 02 (DNT)"] = {
1307149,
},
["Labyrinth Seamless Transfer Screen Effect (DNT)"] = {
1307158,
},
["장황한 문서"] = {
1307164,
},
["송곳니 부채"] = {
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
["응징의 강타"] = {
1307281,
},
["Trigger Jeytha 02"] = {
1307355,
},
["벗어!"] = {
1307357,
},
["그냥 비명"] = {
1307360,
},
["거미줄 엮기"] = {
1307368,
},
["수포 파열"] = {
1307376,
},
["[DNT] Ignited"] = {
1307377,
},
["횃불에 불 붙이는 중"] = {
1307379,
},
["울라텍의 심장 대기열 등록"] = {
1307382,
},
["[DNT] Taplist Participant Ping"] = {
1307413,
},
["[DNT] Nearby Players are Active"] = {
1307414,
1307415,
},
["완납"] = {
1307424,
},
["[DNT] Fare Paid - Hub"] = {
1307429,
},
["열렬한 맹공"] = {
1307438,
1307539,
1307542,
1307550,
1312370,
1312371,
1312372,
1312374,
},
["전투적인 결사단원"] = {
1307440,
1308807,
1320422,
1320468,
1320886,
},
["죽지 않는 자의 찬가"] = {
1307522,
1307525,
1307528,
},
["[DNT] Fare Paid - East"] = {
1307456,
},
["업적 활성화"] = {
1307458,
},
["[DNT] Fare Paid - Center"] = {
1307459,
},
["결정 유리 |A:Professions-ChatIcon-Quality-12-Tier2:20:20|a 가공"] = {
1307462,
},
["어스름장막 돌 |A:Professions-ChatIcon-Quality-12-Tier2:20:20|a 가공"] = {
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
["얼음 벽 깨뜨리기"] = {
1307533,
},
["12.1 Delves - TwilightsBlade01 - V04 - Boss: Spawn [FX]"] = {
1307534,
},
["불타는 가면"] = {
1307545,
},
["[DNT] Convert Water to Corruption"] = {
1307559,
},
["영혼똬리 방벽"] = {
1307650,
},
["작열하는 분출"] = {
1307603,
},
["꿈틀거리는 알"] = {
1307633,
},
["[DNT]Kings' Rest Teleport To Entrance"] = {
1307634,
},
["무해함"] = {
1307636,
},
["숙적의 영향력"] = {
1307638,
},
["방해의 영향력"] = {
1307643,
1309811,
},
["(DNT) Vaults of Atal'Utek"] = {
1307645,
},
["혈기사단 여군주의 칼날"] = {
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
["투기장 훈련장"] = {
1307766,
},
["Push Actionset - Send Event [DNT"] = {
1307769,
},
["날카로운 도끼 보관집"] = {
1307775,
1307776,
},
["[DNT] Invisible Relocate"] = {
1307777,
1307783,
},
["Jeytha Dummy 03 (DNT)"] = {
1307821,
},
["맹독 사냥"] = {
1307823,
},
["넘쳐나는 불안정성"] = {
1307833,
},
["Jeytha Dummy 04 (DNT)"] = {
1307844,
},
["똬리의 섬 전역 퀘스트"] = {
1307877,
},
["의식 실수"] = {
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
["맹독저주 치명타 및 극대화"] = {
1317036,
},
["멀록 봉제인형"] = {
1307929,
},
["봉제인형 전달"] = {
1307930,
1307932,
},
["기쁨"] = {
1307933,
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
["압두마티의 훈장"] = {
1308010,
},
["미끈하고 끈적끈적한 그랄석"] = {
1308012,
},
["23킬로그램 한밤의 연어"] = {
1308013,
},
["썩어가는 공허지느러미"] = {
1308014,
},
["대규모 잉태"] = {
1308038,
},
["[DNT] Cursed Curios - Scenario Entry - Scourge"] = {
1308062,
},
["대규모 밀기"] = {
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
["아퀴르 잠복꾼"] = {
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
["아퀴르 결정자"] = {
1308126,
},
["Test Fire Dest Cone"] = {
1308134,
},
["Test Fire Target Cone"] = {
1308135,
},
["거미줄에 뒤얽힌 마귀"] = {
1308139,
},
["Jeytha Dummy 07 (DNT)"] = {
1308150,
},
["꿈의 전도체"] = {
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
["앙갚음의 원한"] = {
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
["무리 자극"] = {
1308355,
},
["피의 주교"] = {
1308368,
1322480,
1329151,
},
["위상을 떠도는 녹슨나사 로켓추진기"] = {
1308395,
},
["Jetpack (With Flames - Cast From Vehicle)"] = {
1308407,
},
["취소: 로켓추진기"] = {
1308408,
},
["[DNT]Zul'jan Jump Charge"] = {
1308428,
1308431,
1308436,
},
["훈련장 퀘스트"] = {
1308434,
1308654,
},
["청취자"] = {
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
["야생 수호자의 영혼"] = {
1308522,
},
["[DNT] Ral'kala Treasure Table Push"] = {
1308525,
},
["방출된 저주"] = {
1308538,
1308549,
},
["[DNT] Push Action Set Check"] = {
1308541,
1308545,
},
["살육의 구덩이"] = {
1308544,
},
["[DNT] Normal + Hard Unlock"] = {
1308554,
},
["작은 어둠의 편린"] = {
1308745,
},
["Anim Replace - State_Ready1H"] = {
1308575,
},
["[DNT] Boss 2 Trash Creatures Stop Fighting WS"] = {
1308579,
},
["똬리 풀린 격노"] = {
1308583,
1308711,
},
["액화 불사의 물약"] = {
1308590,
1308594,
},
["고대의 숲"] = {
1308598,
},
["[DNT] Eat Heart"] = {
1308606,
},
["보석 생성"] = {
1308613,
},
["일월식 파편"] = {
1308671,
1308672,
1308673,
1314849,
},
["뿌리격노 공세"] = {
1308737,
1308747,
},
["공격대 우두머리 면역 - 정화 효과 면역"] = {
1308723,
},
["위협받음"] = {
1308724,
},
["저주 방출"] = {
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
["타오르는 사술가면 전령"] = {
1308804,
},
["타오르는 사술가면 전령 소환"] = {
1308805,
},
["[DNT]Tortollans Spawn Checker"] = {
1308840,
},
["Exit Ghost Vehicle - Aura Check Cover Spell [DNT]"] = {
1308848,
},
["피의 비 해제"] = {
1308871,
},
["무위 관문"] = {
1308872,
1308873,
1308878,
1308879,
},
["무위조각"] = {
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
["얼어붙은 사술가면 전령"] = {
1308967,
1309122,
},
["천둥치는 사술가면 전령"] = {
1308968,
},
["천둥치는 사술가면 전령 소환"] = {
1308972,
},
["얼어붙은 사술가면 전령 소환"] = {
1308981,
1309121,
},
["아탈우텍의 혹한의 바람"] = {
1308984,
},
["피할 수 없는 손아귀"] = {
1309006,
1309008,
},
["수액괴물 구슬리기"] = {
1309022,
},
["정화 방해"] = {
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
["돌 형상"] = {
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
["맹독성 보석세공인의 장식"] = {
1309156,
1309157,
1309160,
},
["[DNT] God Ray"] = {
1309155,
},
["힌트"] = {
1309167,
},
["[DNT] Cursed Energy Deposited"] = {
1309173,
},
["부식성 분비물"] = {
1309174,
1309211,
1309218,
},
["악성 낭포"] = {
1309255,
},
["승천의 맹독석"] = {
1309282,
1309508,
},
["사령관의 수호"] = {
1309284,
1309285,
1318214,
1318215,
1318218,
},
["승천의 맹독벼림"] = {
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
["반전 부적"] = {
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
["무리폭풍"] = {
1309352,
1309361,
1309367,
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
["뱀의 질식"] = {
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
["미궁의 여정 경험치"] = {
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
["특이함"] = {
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
["[DNT] Necro Beam Sky Pillar"] = {
1309626,
},
["물고기 정리"] = {
1309656,
},
["엄습하는 돌연변이 유발자 소환 - 소리 한정"] = {
1309707,
},
["[DNT] Binding Snare"] = {
1309716,
},
["악성 돌연변이"] = {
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
["무릎 꿇고 횃불 들기"] = {
1309750,
},
["돌연변이 맹독"] = {
1309758,
1309953,
1309956,
1309959,
1310498,
},
["불길한 유해"] = {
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
["축복받은 승리"] = {
1309826,
},
["기념품 지원"] = {
1309839,
},
["Ping Er'inye [DNT]"] = {
1309859,
},
["종말 방지"] = {
1309963,
},
["의식 재료"] = {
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
["참수당함"] = {
1309940,
1309944,
},
["[DNT] MawPowerTest"] = {
1309954,
},
["흘린 밀랍 정리"] = {
1309960,
},
["밀랍 정리 완료"] = {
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
["해골 어지럽히기"] = {
1309983,
},
["변이의 비약"] = {
1310271,
},
["[DNT]Sarcophagus Room Door Open"] = {
1310016,
},
["뒤틀린 저주"] = {
1310017,
},
["광기 어린 추격"] = {
1310019,
},
["[DNT]Assign Left Doors With Entry String ID"] = {
1310024,
},
["유물 파열"] = {
1310028,
1310031,
},
["순간이동 (전투 종료 시)"] = {
1310035,
1310036,
1310037,
1310634,
},
["순간이동 (전투 성공 시)"] = {
1310038,
1310039,
1310040,
},
["[DNT] Necro Fade"] = {
1310065,
},
["포식함"] = {
1310096,
},
["Daakajin Health Trigger"] = {
1310108,
},
["북부 아마니 보루"] = {
1310125,
},
["추적 섬광"] = {
1310127,
1310130,
},
["[DNT] Book Channel"] = {
1310135,
},
["동부 아마니 전초기지"] = {
1310136,
},
["Gryphon/Wyvern Pet - Mounting Check Aura"] = {
1310138,
1310261,
1310294,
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
["부식의 제단"] = {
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
["둥지살이 귀환석 변신"] = {
1310241,
},
["[DNT] Read Book, Standing"] = {
1310246,
},
["신속한 재동결"] = {
1310248,
},
["미완성 혼합물"] = {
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
["아탈우텍 금고"] = {
1310359,
},
["피로 치를 빚"] = {
1310372,
},
["반복 가능 퀘스트"] = {
1310375,
},
["[DNT] 12.1 - Housing - Endeavor - The Ringing Deeps - Teleport (REM)"] = {
1310379,
1313457,
1313458,
1313464,
1313465,
},
["뒤틀린 공포의 촉수"] = {
1310830,
},
["[DNT] Cleaning Supplies Acquired"] = {
1310419,
},
["아군 설정"] = {
1310432,
},
["반투스 룬: 님리사 웨이브콜러"] = {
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
["잔알라이의 미약한 빛"] = {
1310471,
},
["[DNT] Enervating Chill Blocker"] = {
1310472,
},
["[DNT] Fear the Light"] = {
1310475,
},
["만노로스 전투 초기화"] = {
1310545,
},
["스카르딘의 부름"] = {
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
["훈련장"] = {
1310637,
},
["[DNT] Spawn In Ice Block"] = {
1310664,
},
["피 준비"] = {
1310665,
},
["화염 준비"] = {
1310670,
},
["암흑 준비"] = {
1310672,
},
["얼음의 징집"] = {
1310674,
1310682,
1310688,
},
["[DNT] Herald Boss - Entrance Spell 03 - Boss Essence Visual"] = {
1310685,
},
["정찰 7조 화살통"] = {
1310689,
},
["악의적인 공명"] = {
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
["묵직한 격돌"] = {
1310754,
1310755,
},
["잔알라이의 눈물 획득"] = {
1310768,
},
["잔알라이의 눈물 운반 중"] = {
1310771,
1327707,
},
["폭풍우 분노"] = {
1310784,
},
["싱싱한 전채 요리"] = {
1310824,
1310825,
},
["[DNT] Corrosive UI Test"] = {
1310896,
},
["호화로운 수프"] = {
1310952,
1310955,
},
["맛있는 방울"] = {
1310956,
1310957,
},
["퀘스트 완료 - 맹독석 해제"] = {
1310970,
},
["[DNT] AI - Advert - Aura - Start Chase"] = {
1310972,
},
["흔들리는 후식"] = {
1310977,
1310978,
},
["곰 로아 가면"] = {
1311005,
},
["스라소니 로아 가면"] = {
1311006,
},
["용매 로아 가면"] = {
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
["저주받은 낚시"] = {
1311030,
},
["[DNT] Malacrass Mask"] = {
1311036,
},
["호지 빙의"] = {
1311066,
1311078,
},
["[DNT] I dropped you"] = {
1311076,
},
["날카로운 못"] = {
1311136,
},
["[DNT] I dropped you 2.0"] = {
1311188,
},
["[DNT] Energy To Zero"] = {
1311538,
},
["줄잔"] = {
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
["격류 쇄도"] = {
1311644,
},
["구렁 제단 소환"] = {
1311713,
},
["분열 보주"] = {
1311726,
},
["손 털기"] = {
1311761,
},
["협력의 저주"] = {
1311795,
1311798,
1311800,
},
["가면 연결 제어기"] = {
1311796,
},
["전투 관리자"] = {
1311811,
1311813,
1311816,
},
["도살자 일으키기"] = {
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
["맹독 심연 이야기 모드에 들어가기"] = {
1311939,
},
["[DNT]Targeting CD"] = {
1311959,
},
["초대 대족장의 이야기 획득"] = {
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
["2단계 완료"] = {
1312000,
},
["무작위 파멸비늘 알 덩크슛 감정표현"] = {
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
["영혼 포효"] = {
1312028,
},
["[DNT] Look At"] = {
1312029,
},
["[DNT] Look At - AIAdvert - Social - Conversation Advertise"] = {
1312058,
},
["첫 번째 전환"] = {
1312088,
1312094,
},
["[DNT] Wave Event bypass"] = {
1312100,
},
["영혼장막"] = {
1312131,
},
["마력 막대 색상 덮어쓰기 - 신성"] = {
1312135,
},
["[DNT] No More Spells"] = {
1312136,
},
["각성의 격돌"] = {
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
["공격 태세"] = {
1312389,
},
["금고 정화"] = {
1312393,
},
["오작동하는 보호막"] = {
1312409,
1317213,
1317215,
1317216,
},
["[DNT] Proximity Bubble"] = {
1312415,
},
["엔진 과충전"] = {
1312418,
},
["가면 추종자"] = {
1312419,
1312422,
},
["[DNT] Shadow Tumor Lockout"] = {
1312421,
},
["지진 폭발"] = {
1312481,
1313484,
},
["궁극의 주입"] = {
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
["[DNT] Beacon"] = {
1312831,
},
["[DNT] Use Reagent Indicator"] = {
1312837,
},
["[DNT] Reagent Applied"] = {
1312844,
},
["영혼관문"] = {
1312937,
},
["주시 중"] = {
1312989,
},
["[DNT] No Spells After Fight"] = {
1313122,
},
["사악한 단결"] = {
1313123,
1313125,
1313126,
},
["구원호 귀환"] = {
1313124,
},
["[DNT] Venom Channel"] = {
1313132,
1313133,
1313134,
},
["맹독 봉인"] = {
1313135,
},
["울라텍의 징표"] = {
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
["초록엉겅퀴 숲"] = {
1313323,
},
["밤의 궁정 숲"] = {
1313325,
},
["어둠안식처"] = {
1313326,
1318344,
1318345,
},
["그레이웨이크의 원정대"] = {
1313327,
},
["오싹한 서리"] = {
1313391,
1313395,
},
["희석된 피"] = {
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
["굴착 돌진"] = {
1313492,
1313498,
1313501,
1313581,
1313631,
1313634,
1313637,
1320759,
},
["드레나이 홀로그램 나들목"] = {
1313520,
},
["반짝이는 빛제련 화로"] = {
1313521,
},
["에레다스 장인의 작업대"] = {
1313522,
},
["장식용 빛매듭 두루마리"] = {
1313524,
},
["일렁이는 빛벼림 용기"] = {
1313525,
},
["걸이식 아르거나이트 등불"] = {
1313526,
},
["빛벼림 귀환 신호기"] = {
1313527,
},
["방황하는 악몽"] = {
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
["아킬존의 발톱"] = {
1313759,
1313761,
1319080,
1319081,
},
["참혹한 역병"] = {
1316099,
},
["[DNT] Intro Sequence"] = {
1313780,
},
["마법 쓰레기"] = {
1313800,
},
["방벽 내구도"] = {
1313802,
},
["방벽 흡수"] = {
1313804,
},
["고대 열쇠지기의 가방 생성"] = {
1313829,
1313830,
},
["자물쇠와 열쇠"] = {
1313845,
},
["아킬존의 신속함"] = {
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
["날로라크의 야성"] = {
1313938,
},
["[DNT] Barrel Hold"] = {
1313877,
},
["[DNT] set seat 1 - 01 AH"] = {
1313930,
},
["피로 해소"] = {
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
["재로 변함"] = {
1314283,
},
["[DNT] Dissolving"] = {
1314284,
},
["영혼 바람 도관"] = {
1314332,
},
["낡은 밧줄"] = {
1314334,
1314360,
},
["악성 강화"] = {
1314345,
},
["영혼 대지 도관"] = {
1314346,
},
["영혼 안개 도관"] = {
1314353,
},
["할라지의 장막"] = {
1314390,
},
["[DNT] Bar Tend"] = {
1314385,
},
["매의 강타"] = {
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
["고삐 풀린 공격성"] = {
1314745,
1314751,
},
["[DNT] Den'Zara Death"] = {
1314757,
},
["축복받은 로아 무장"] = {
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
["미혹됨"] = {
1314781,
},
["경화된 맹독"] = {
1314837,
},
["[DNT] Teach Taxi Node"] = {
1314843,
},
["로아 영혼 도관"] = {
1314910,
},
["미궁 방"] = {
1314915,
},
["킨도잔"] = {
1314916,
1318593,
},
["피투성이 격노"] = {
1314932,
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
["곰의 무쇠가죽"] = {
1315094,
1315096,
},
["스라소니의 눈"] = {
1315099,
},
["[DNT] Gloombomb"] = {
1315157,
},
["분개에 잠식됨"] = {
1315202,
},
["문양: 여군주의 날개"] = {
1315210,
},
["이중 도약!"] = {
1315219,
},
["방해 가능한 적 공격"] = {
1315220,
},
["길게 누르기 시전 방식"] = {
1315221,
},
["[DNT] Mansion Road - Shrine Storm"] = {
1315262,
},
["안개에 가려짐"] = {
1315266,
},
["혼돈의 광란"] = {
1315278,
1315279,
1315293,
},
["령 동력 모루"] = {
1315292,
},
["활력 소진"] = {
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
["페이 달가지 두루마리"] = {
1315335,
},
["휘청거리는 환영"] = {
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
["유목민의 모닥불 석쇠"] = {
1315426,
},
["[DNT] FlySleep"] = {
1315429,
},
["약진!"] = {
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
["유목민의 원형 방석"] = {
1315445,
},
["말린 불페라 두루마리"] = {
1315465,
},
["유목민의 강철 가열로"] = {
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
["영혼 시련"] = {
1315721,
},
["오른쪽 좌석 교체 재사용 대기시간"] = {
1315743,
},
["왼쪽 좌석 교체 재사용 대기시간"] = {
1315745,
},
["손때 묻은 봉제인형"] = {
1315757,
},
["거미 도약 준비"] = {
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
["샤드라의 명령"] = {
1315949,
1316401,
1316411,
1316419,
},
["[DNT] Spawn Visuals - Murloc"] = {
1316060,
},
["미샤 변장"] = {
1316155,
},
["킁킁이 변장"] = {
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
["공중 부양 리치 서재"] = {
1316306,
},
["[DNT] Void Corpse"] = {
1316312,
},
["[DNT] Teleport to Lor'themar"] = {
1316321,
},
["벤티르 연금술 선반"] = {
1316323,
},
["[DNT] Play Drum"] = {
1316326,
},
["[DNT] Gnoll - Work"] = {
1316340,
},
["권위의 오라"] = {
1316390,
},
["마비 냉기"] = {
1328989,
},
["샤드라의 숙고"] = {
1316461,
},
["Interaction Test"] = {
1316468,
},
["[DNT] Decomposer Flier Channel"] = {
1316502,
},
["신성한 폭풍"] = {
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
["[DNT] Start Combat Music"] = {
1330088,
},
["[DNT] Knock Up"] = {
1316738,
},
["파멸의 가닥"] = {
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
["천상의 발구르기"] = {
1316820,
},
["신념의 파장"] = {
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
["숭상받는 로아 무장"] = {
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
["비전술사의 연구판"] = {
1317428,
},
["신화의 영혼 파편"] = {
1317439,
},
["추적자 창"] = {
1317449,
},
["[DNT] Death Checker"] = {
1317585,
},
["심장독침"] = {
1317753,
},
["폭압적인 심판관"] = {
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
["지뢰 총동원"] = {
1317917,
1317928,
1317935,
1317937,
1317939,
},
["[DNT] Crier with Scroll"] = {
1317953,
},
["의로운 길"] = {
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
["초대형 폭발"] = {
1318122,
},
["[DNT] Void Shrine - On Enter"] = {
1318141,
1318170,
},
["[DNT] Beg - Looping"] = {
1318142,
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
["리아드린의 보호의 축복"] = {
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
["유령 장비 획득"] = {
1318403,
},
["[DNT] Vampire Hover"] = {
1318405,
},
["Professions Sparks - Zone Aura: Data Cleanup [DNT]"] = {
1318413,
},
["전설의 솔플 가능? 가능!: 킨도잔"] = {
1318449,
},
["[DNT] Invis Transform + Stun"] = {
1318451,
},
["[DNT] Jump Charge - Forward - Rat Explosion"] = {
1318452,
},
["비전술사"] = {
1318454,
1331604,
},
["재단사"] = {
1318455,
1331586,
},
["폭발적인 재고정"] = {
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
["골동품 수집가"] = {
1318564,
1331608,
},
["서기관"] = {
1318577,
1331606,
},
["혈기사의 아이기스"] = {
1318606,
},
["플레이어 사망"] = {
1318717,
},
["[DNT] Start Storyteller Conversation"] = {
1318736,
1318739,
},
["들썩이는 맹공"] = {
1318796,
},
["[DNT] Wave Event - Ping Spawned Creature"] = {
1318809,
},
["사용자 설정 생성 - 개구리"] = {
1318812,
1318845,
},
["미궁 보물의 방"] = {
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
["사용자 설정 생성 - 거미"] = {
1318853,
1318854,
},
["[DNT] Conversation: Undead Defeated"] = {
1318862,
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
["피의 깃"] = {
1319011,
1319015,
1319016,
},
["Hide sword [DNT]"] = {
1319018,
},
["허수아비 피프"] = {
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
["mc 미궁 시나리오정리"] = {
1319139,
1319141,
},
["Play RTC [DNT]"] = {
1319186,
},
["일벌레 소용돌이"] = {
1319192,
},
["[DNT] OJF - Override Geoset Visibility Test"] = {
1319194,
},
["반투스 룬: 키식스"] = {
1319284,
1319286,
},
["제국의 발톱"] = {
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
["숨기기"] = {
1319465,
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
["복원된 금고 열쇠 허수아비"] = {
1319581,
},
["[DNT] 12.1.5 Labyrinth - Door - Final Boss Room - Kindo'jan Unlock"] = {
1319738,
},
["미궁 영혼 파편"] = {
1319741,
},
["[DNT] Mass Death Touch"] = {
1319752,
},
["[DNT] Tortollan Souvenirs Cleanup"] = {
1319865,
},
["태곳적 아마니 열쇠"] = {
1319919,
},
["[DNT] Wave Event - Cam Shake"] = {
1319950,
},
["깃털무덤으로 귀환"] = {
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
["깃털무덤의 장인"] = {
1320450,
},
["[DNT] Seasworn Lantern"] = {
1320456,
},
["적 대상 지정"] = {
1320481,
},
["죽음 및 부활"] = {
1320500,
},
["경험치 및 레벨 상승"] = {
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
["궁극기"] = {
1320712,
},
["Drilling Charge [DNT]"] = {
1320740,
},
["아마니 부족 보증서"] = {
1320744,
},
["하라티 보증서"] = {
1320745,
},
["실버문 궁정 보증서"] = {
1320747,
},
["줄자라의 군대 보증서"] = {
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
["리본 사절"] = {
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
["[DNT] Remove Soulcatcher"] = {
1321736,
},
["[DNT] Shoot"] = {
1321837,
1321839,
1321840,
},
["모보그 부순다!"] = {
1321842,
1321872,
},
["바위 소나무"] = {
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
["피의 몽롱함"] = {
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
["악성 분출"] = {
1322906,
1322910,
},
["[DNT] Nightmare King Shade"] = {
1322920,
},
["공성 내려치기"] = {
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
["돌풍살이 메아리"] = {
1323444,
},
["돌풍살이 연결"] = {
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
["[DNT] End Combat Music"] = {
1330089,
},
["강화의 룬"] = {
1324888,
},
["임계 질량의 룬"] = {
1324904,
1325478,
},
["[DNT] Nightmare King Idle"] = {
1325098,
},
["어둠안식처 장"] = {
1325157,
},
["[DNT] Cancel Tracker"] = {
1325175,
},
["이야기꾼의 이야기"] = {
1325221,
1325222,
1325223,
1325224,
},
["초록엉겅퀴 장"] = {
1325242,
},
["그레이웨이크 장"] = {
1325247,
},
["[DNT] Sound Cast - Sad"] = {
1325303,
},
["흔적"] = {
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
["음악으로 가득한 보상"] = {
1325472,
},
["[DNT] Wilds Witch Cosmetic - Crossroads Event - State"] = {
1325581,
},
["[DNT] Wilds Witch Cosmetic - Crossroads Event"] = {
1325591,
},
["밤의 궁정 장"] = {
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
["눈 낙하"] = {
1325695,
},
["[DND] Parachute Delay"] = {
1325698,
},
["[DNT] Unnerving Fixation"] = {
1325706,
},
["부대의 선물"] = {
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
["방벽 물약"] = {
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
["깃털무덤의 운명"] = {
1327486,
},
["[DNT] Teleport Finish"] = {
1327643,
},
["신성한 룬"] = {
1327807,
1327832,
1327833,
1327834,
1328016,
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
["넘실거리는 액체"] = {
1328985,
1332154,
1332166,
1332167,
},
["[DNT] Boneguard Spotlight"] = {
1329138,
},
["지옥영혼 소굴 획득"] = {
1329320,
},
["[DNT] Level Up - Player Choice - Spell Visual"] = {
1329428,
},
["거미 공포증"] = {
1329771,
},
["빠진 치아 공포증"] = {
1329773,
},
["(PH) Template Maw Power"] = {
1330014,
},
["충전된 비약"] = {
1330028,
},
["강화의 혼합물"] = {
1330031,
},
["물약 개수 추적기"] = {
1330107,
},
["의욕적인 방어"] = {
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
["흡혈의 집중"] = {
1331078,
},
["흡혈의 징벌"] = {
1331080,
},
["격류의 피"] = {
1331263,
1331266,
1331274,
},
["[DNT] Delayed Aura Cancel"] = {
1331281,
},
["페이의 안개"] = {
1331313,
1331342,
1331371,
1331372,
},
["페이의 헌주"] = {
1331344,
},
["Z5로 통하는 차원문"] = {
1331355,
},
["페이 수호물"] = {
1331361,
},
["스며드는 안개"] = {
1331432,
},
["안개 속 방황"] = {
1331468,
1331470,
},
["기괴한 강타"] = {
1331562,
1331571,
1331579,
},
["기괴한 활력"] = {
1331589,
},
["집중 구슬"] = {
1331600,
1331603,
},
["[DNT] Heart Beat Controller Aura"] = {
1331614,
},
["[DNT] Portal Controller - Selected Portals - Save as Points"] = {
1331626,
},
["기괴한 집중"] = {
1331714,
},
["잠재력 실현"] = {
1331772,
1333366,
},
["[DNT] Event Tutorial Black Out"] = {
1331784,
},
["공포의 진동"] = {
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
["세계혼 교감"] = {
1302254,
},
["세계혼 섬광"] = {
1302263,
},
["Collect Full_Layout_Rugged_Prn room"] = {
1294676,
},
["Collect Full_Layout_Prefab_S room"] = {
1294710,
},
["해일서약 증강의 룬 창조"] = {
1295330,
},
["[DND] Conjure Tidesworn Augment Rune"] = {
1295341,
},
["얼음 구멍"] = {
1294446,
},
["얼음 구멍 낚시"] = {
1294463,
},
["[DNT] Shen'dorei Windwell"] = {
1313400,
},
["배불리 먹음"] = {
1320490,
1320491,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
