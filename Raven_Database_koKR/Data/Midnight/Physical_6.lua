local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["폭풍분리 분화구 회상"] = {
363146,
},
["시험용 도리깨 공격"] = {
363147,
},
["억제의 구체"] = {
363148,
363155,
},
["창시자의 보주 소환"] = {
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
["구체 도약 1"] = {
363166,
},
["망각의 구조"] = {
363174,
},
["망각의 부름"] = {
363175,
},
["나락 망령 출현"] = {
363176,
},
["복수자 (강화됨)"] = {
363181,
},
["폐소공포증 (강화됨)"] = {
363185,
},
["저주받은 자의 절규 경사로"] = {
363197,
},
["병력 강화: 파멸의 도관 (강화됨)"] = {
363206,
},
["지원군 (강화됨)"] = {
363208,
},
["단련 (강화됨)"] = {
363212,
},
["병력 강화: 클론자스의 추종자 (강화됨)"] = {
363215,
},
["제재 (강화됨)"] = {
363218,
},
["분노 (강화됨)"] = {
363219,
},
["바닥 구성 사잇단계 설정"] = {
363221,
},
["병력 강화: 반사 (강화됨)"] = {
363224,
},
["초자연적인 힘 (강화됨)"] = {
363226,
},
["죽음공포증 (강화됨)"] = {
363227,
},
["공포의 어둠"] = {
363232,
},
["[DNT] Set Values"] = {
363234,
},
["수많은 함정 (강화됨)"] = {
363237,
},
["뒤틀린 마법 (강화됨)"] = {
363238,
},
["뒤틀린 힘 (강화됨)"] = {
363240,
},
["병력 강화: 저지 불가 (강화됨)"] = {
363244,
},
["저지 불가 (강화됨)"] = {
363247,
},
["불안정한 파멸 (강화됨)"] = {
363248,
},
["봄바타 배낭"] = {
363255,
},
["세주라 소환"] = {
363260,
363261,
},
["피림 소환"] = {
363262,
363263,
},
["Broken Shore Scene [DNT]"] = {
363268,
},
["부서진 해변으로 시간 순간이동"] = {
363271,
},
["시간의 합일점으로 시간 순간이동"] = {
363277,
},
["아즈메로스로 시간 순간이동"] = {
363280,
},
["타락 무효화"] = {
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
["폭풍 내부"] = {
363290,
},
["On 1st Platform (DNT)"] = {
363291,
},
["Cancel On Third Platform (DNT)"] = {
363292,
},
["바위 강타자"] = {
363293,
363294,
},
["Ping Rubble - Locus Shift  (DNT)"] = {
363295,
},
["놀 전쟁으로 시간 순간이동"] = {
363296,
},
["관찰자"] = {
363298,
363629,
365277,
365282,
365286,
365552,
367273,
},
["영원의 동력기계"] = {
363300,
363340,
363407,
363954,
368046,
368540,
368542,
368965,
},
["생포 중"] = {
363307,
417358,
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
["암호 활성화"] = {
363326,
},
["자동 재창조"] = {
363430,
364311,
},
["불굴의 손아귀"] = {
363332,
370718,
},
["NPC"] = {
363335,
},
["아제로스의 은혜"] = {
363338,
},
["[DNT] Console 2 - Cypher No Longer Detected - Reopen Console"] = {
363342,
},
["말쑥한 포코폭"] = {
363346,
},
["아제로스의 은혜 발동"] = {
363354,
},
["원생형태 정렬 해제"] = {
363356,
},
["원생형태 설계도 창조"] = {
363357,
},
["도전 완료"] = {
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
["둥지 신호"] = {
363373,
363383,
},
["수호자 탑승자"] = {
363376,
364273,
},
["[DNT] High Progenitor Energy"] = {
363378,
},
["원시생물 설계도 창조"] = {
363382,
},
["방어 모드"] = {
363392,
},
["설계도 전환"] = {
363393,
},
["점강 충돌"] = {
363394,
},
["불협의 격돌"] = {
363396,
},
["[DNT] Teleporter"] = {
363398,
},
["북극의 맹공"] = {
456230,
},
["선구자의 고리"] = {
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
["기원의 고리"] = {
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
["분열체 껍질"] = {
364229,
368671,
},
["분열체 마력"] = {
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
["간단한 일"] = {
363425,
},
["사그라든 양초"] = {
363427,
},
["찰나의 광선"] = {
363431,
363516,
},
["Checking Golden Orb [DNT]"] = {
363432,
},
["시간 간섭"] = {
363434,
},
["원시벌 소환"] = {
363436,
},
["Checking Golden Orb (Return) [DNT]"] = {
363437,
},
["포코 모자"] = {
363442,
},
["일반 트리거 22"] = {
363443,
},
["예비 단계 시험용 발동"] = {
363444,
},
["Poc Test"] = {
363445,
},
["흐르는 모래의 전쟁으로 시간 순간이동"] = {
363446,
},
["말벌로 뒤덮임"] = {
363450,
363452,
363454,
363459,
363461,
},
["원시생물 제련소"] = {
363451,
},
["트롤 전쟁으로 시간 순간이동"] = {
363453,
},
["판다렌 혁명으로 시간 순간이동"] = {
363455,
},
["검은 제국으로 시간 순간이동"] = {
363458,
413931,
},
["[DNT] Progenitor Energy Sensor"] = {
363462,
},
["소형 핵"] = {
363467,
363468,
},
["지배당한 핵"] = {
363476,
363551,
363553,
},
["검투사의 공명기"] = {
363489,
370037,
},
["고삐 붙잡기"] = {
363482,
363487,
363488,
363511,
366652,
368703,
368704,
},
["중개단의 정예"] = {
363485,
},
["사자의 낫"] = {
363830,
},
["불타는 격정"] = {
383634,
},
["내부 공간 정렬"] = {
363509,
},
["빛 방벽"] = {
363521,
443502,
1243968,
1243970,
1244014,
1304443,
},
["저주받은 창조물"] = {
363525,
},
["증오 격돌"] = {
363536,
},
["모든 수정탑 지배 설정"] = {
363528,
},
["[DNT] Spike Ball Area Trigger"] = {
363529,
},
["납작해짐"] = {
363530,
441011,
},
["원생형태의 광휘"] = {
363537,
},
["강화된 보루"] = {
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
["제어장치 01 활성화"] = {
363550,
},
["제어장치 02 활성화"] = {
363552,
},
["제어장치 03 활성화"] = {
363554,
},
["제어장치 04 활성화"] = {
363555,
},
["제어장치 끄기"] = {
363556,
},
["[DNT] Pretend Dead (Emerge Anim)"] = {
363559,
},
["애도"] = {
363566,
},
["튕김"] = {
363567,
},
["트롤"] = {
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
["자이 암호 해독가"] = {
363573,
363596,
},
["Jailer Moves Out Troops (DNT)"] = {
363577,
},
["[DND] Ability 3 Aura"] = {
363579,
},
["불협의 반발"] = {
363580,
},
["일행과 떠나기"] = {
363583,
363585,
},
["창시자 순간이동기"] = {
363584,
},
["비상 방벽"] = {
363586,
},
["예시"] = {
363587,
},
["끝없는 룬의 춤"] = {
364197,
366008,
},
["복수혈전"] = {
364668,
},
["돌풍 발동"] = {
364234,
364235,
364238,
364556,
},
["불안정한 반물질"] = {
363593,
365279,
},
["제어장치 활성화"] = {
363605,
444901,
},
["Open Window: Explorer- Zip Line [DNT]"] = {
363606,
},
["우주의 티끌"] = {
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
["핵 생성 - 소형"] = {
363618,
363623,
365233,
},
["활강줄 광선"] = {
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
["형태 갖추기"] = {
363635,
363636,
363637,
363993,
366936,
},
["고대의 위치변환기"] = {
363638,
},
["대형 핵"] = {
363640,
363649,
},
["균열 폭발 잠김 오라"] = {
363641,
},
["설정 갱신"] = {
363642,
},
["핵 생성 - 대형"] = {
363645,
363647,
},
["Jailer's Attack on Zerith Mortis (DNT)"] = {
363654,
},
["핵 생성 - 불안정"] = {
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
["불심장"] = {
460942,
},
["비전의 명료함"] = {
363683,
363685,
},
["점액 격돌"] = {
363686,
363764,
464285,
464336,
},
["Drop Treasure [DNT]"] = {
363700,
},
["인내심이 많은 원시두꺼비"] = {
365061,
},
["도약꾼 원형"] = {
365062,
},
["떨어뜨린 보물"] = {
363705,
},
["황갈색 원시두꺼비"] = {
365063,
},
["고통의 설계"] = {
363707,
363711,
363714,
},
["갑작스러운 폭풍"] = {
363716,
},
["Kill Credit: Turn In Chest"] = {
363721,
},
["Turn-In Treasure Chest [DNT]"] = {
363722,
},
["반복되는 고문"] = {
363726,
},
["연결된 정수"] = {
363728,
365337,
365339,
},
["우주의 기민함"] = {
363739,
363741,
},
["Modify PE Timer [DNT]"] = {
363742,
},
["창조된 폭풍소환수"] = {
363750,
373546,
},
["Modify PE Progress [DNT]"] = {
363751,
},
["실체화"] = {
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
["거친 돌풍"] = {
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
["폭풍 지배"] = {
363785,
},
["폭풍 투사체"] = {
363787,
},
["포코폭 상호작용"] = {
363790,
},
["Area Trigger: Tornado [DNT]"] = {
363791,
},
["명령: 파괴"] = {
363797,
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
["불룩한 뿌리"] = {
363816,
365553,
372552,
},
["불룩한 뿌리 광선"] = {
363822,
},
["차원석 열기"] = {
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
["찰나의 구름"] = {
363861,
},
["Cancel - Carry Orb (DNT)"] = {
363864,
},
["시초자 공간 조율"] = {
363867,
},
["추출됨"] = {
363868,
},
["발굴자 소환"] = {
363874,
363875,
},
["자동기계 발굴자"] = {
363877,
363878,
},
["메아리치는 격돌"] = {
363884,
363934,
},
["공격 분석"] = {
363888,
},
["분석됨"] = {
363891,
},
["발견의 전형"] = {
363894,
},
["볼바르 소환"] = {
363901,
363902,
363903,
363904,
},
["1인 조합전"] = {
363905,
363908,
369691,
392133,
392794,
392795,
392796,
},
["증강"] = {
363917,
365981,
366769,
413420,
},
["피림 비행 경로 소환"] = {
363914,
},
["태고의 권능"] = {
1272937,
},
["보물사냥"] = {
370306,
},
["[DND] Upgrades - Talent - Cooldown reduction"] = {
363929,
369456,
},
["과거의 자신"] = {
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
["불멸의 기교"] = {
364676,
},
["파괴의 화신"] = {
456975,
1245089,
},
["구체 도약 2"] = {
363956,
},
["구체 도약 3"] = {
363957,
},
["유물 접근 2"] = {
363959,
},
["유물 접근 3"] = {
363960,
},
["수정 아이기스"] = {
363962,
},
["수정 보호"] = {
363963,
},
["개척"] = {
364048,
1239797,
1250081,
1250091,
},
["함정 문 열기"] = {
363969,
374055,
374056,
},
["함정 문 닫기"] = {
363978,
},
["SmokeTest - DO NOT TOUCH - Area Trigger Mastery Aura"] = {
363987,
},
["Cosmic Aura [DNT]"] = {
363988,
},
["에비시안 소환"] = {
363990,
363991,
364223,
364224,
377919,
377943,
},
["스텔라고사 취소"] = {
363992,
},
["울분"] = {
364010,
364641,
422964,
422970,
},
["빛의 구멍 취소"] = {
364003,
},
["혈안"] = {
364006,
386486,
391398,
},
["초광속 지원군"] = {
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
["용광로 변환"] = {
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
["부상당한 영혼"] = {
364029,
},
["Channel: Fire Pillar [DNT]"] = {
364032,
376295,
},
["초광속 승천"] = {
364039,
},
["알리오테"] = {
364042,
},
["[DNT] Stay Awhile RP"] = {
364053,
381277,
385931,
},
["찰나의 잔류물"] = {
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
["신드레스레쉬 소환"] = {
364078,
364079,
},
["[DNT] On Approach Conversation"] = {
364080,
},
["폴드라곤 신호"] = {
364083,
},
["독한 엉겅퀴 차 농축물"] = {
364085,
},
["신출귀몰한 징표의 혼"] = {
364088,
},
["드레이븐 발구르기"] = {
364091,
368211,
},
["신출귀몰한 발등싸개"] = {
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
["출력"] = {
364109,
364110,
},
["출력 발동"] = {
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
407938,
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
["기원의 티끌 찾기"] = {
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
["티끌 촉매화"] = {
364154,
},
["죽음의 안식"] = {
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
["불안정한 기원의 티끌"] = {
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
["꼬마 코"] = {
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
["박살의 뿌리"] = {
364210,
},
["[DNT] Teleport Inside Storeroom (Quest)"] = {
364211,
},
["밀려드는 뿌리"] = {
364215,
},
["Channel: Scroll Ritual (Earth) [DNT]"] = {
364218,
},
["분해의 강타"] = {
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
["에비시안 취소"] = {
364225,
},
["영원의 묘실"] = {
364243,
364246,
},
["[DNT] Hold Basket"] = {
364258,
370796,
},
["비행 진행 포기"] = {
364264,
377607,
},
["싹트는 물결"] = {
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
["육식성 성장물"] = {
364276,
},
["[DNT] Teleport Outside Storeroom"] = {
364278,
},
["[DNT] Oracle Dodecahedron VFX"] = {
364287,
},
["재련된 자연"] = {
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
["찰나의 방벽"] = {
364312,
365036,
366151,
368809,
},
["압도적인 정수"] = {
364318,
},
["흐르는 우주"] = {
364323,
},
["Channel: Carry Barrel (Barrel01) [DNT]"] = {
364324,
},
["고급 정상화"] = {
364328,
},
["[DNT] Hold Torch"] = {
364346,
},
["황폐의 예언"] = {
364348,
387158,
},
["황폐의 의식"] = {
364349,
387156,
387157,
},
["안전한 방울"] = {
364351,
},
["리후빔"] = {
364357,
367147,
367148,
369554,
370106,
},
["[DNT] Devourer Boss Transform"] = {
364360,
},
["[DNT] Domination Decay"] = {
364364,
364366,
364367,
},
["싹트는 증식물"] = {
364368,
},
["[DNT] Stabbed With Maw Weapons"] = {
364369,
},
["Glimmercane Outside Untamed Verdure [DNT]"] = {
364377,
},
["글리머케인 소환"] = {
364378,
},
["소환 유지: 글리머케인"] = {
364379,
},
["차원 찢기"] = {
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
["우주의 숨결"] = {
1236497,
1251624,
},
["분리의 작렬"] = {
368061,
368441,
},
["중개단의 징표"] = {
364426,
366183,
},
["지식"] = {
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
["초광속 섬광"] = {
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
["바닥 구성 P2 설정"] = {
364441,
},
["자체 무장 해제(2초)"] = {
364450,
},
["조바알의 다용도 먹거리"] = {
364474,
364479,
364484,
},
["[DNT] Summon Mi"] = {
364486,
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
["창 열기: 비크스투르 제작 지역"] = {
364510,
},
["포식의 피"] = {
364520,
364530,
364923,
},
["감정표현 생성"] = {
364513,
},
["이동 수단 타기"] = {
364515,
},
["조바알의 다용도 먹거리 x 2"] = {
364516,
},
["조바알의 다용도 먹거리 x 3"] = {
364517,
},
["조바알의 다용도 먹거리 x 4"] = {
364518,
},
["지로 광선"] = {
364519,
},
["복원 설계도: 쏜살이 원시도롱뇽"] = {
364524,
},
["[DNT] Despawn Will Farming"] = {
364526,
},
["쏜살이 원시도롱뇽"] = {
364527,
},
["수프 먹기"] = {
364529,
382945,
388735,
412688,
412715,
424589,
1277452,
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
["명사수의 통찰"] = {
364538,
},
["명사수의 통찰 x 2"] = {
364542,
},
["명사수의 통찰 x 3"] = {
364543,
},
["명사수의 통찰 x 4"] = {
364545,
},
["탈태의 전형"] = {
364549,
},
["[DNT] Summon Wind Eagle"] = {
364550,
},
["생존의 전형"] = {
364551,
},
["Failed (DNT)"] = {
364552,
},
["[DNT] Cancel Memory Chamber"] = {
364560,
},
["중형 핵"] = {
364561,
364619,
},
["핵 생성 - 중형"] = {
364562,
364565,
365254,
},
["역동의 전형"] = {
364568,
},
["만족의 전형"] = {
364570,
},
["활기의 전형"] = {
364571,
},
["집중의 전형"] = {
364572,
},
["소생의 전형"] = {
364573,
},
["정지장 덫 잠김"] = {
364574,
364575,
},
["다산의 전형"] = {
364576,
364677,
},
["경계의 전형"] = {
364578,
},
["계략의 전형"] = {
364580,
},
["간악의 전형"] = {
364581,
},
["평온의 전형"] = {
364584,
},
["악의의 전형"] = {
364585,
},
["Channel: Lava (ChannelCastOmni) [DNT]"] = {
364588,
376861,
},
["소환: 영혼 전도체"] = {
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
["통일된 공세"] = {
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
["이동 수단 내리기"] = {
364612,
},
["서리 집중"] = {
364613,
},
["파괴의 메아리"] = {
364615,
},
["[DND] Upgrades - Talent - Interface 1 - Core as Vehicle Mount - Rank 1"] = {
364620,
},
["[DND] Upgrades - Talent - Interface 1 - Core as Vehicle Mount - Rank 2"] = {
364621,
},
["최후의 섭취"] = {
364622,
364627,
},
["매트릭스 분쇄"] = {
364623,
},
["비전 마력이 주입된 장신구"] = {
364624,
},
["[DND] Upgrades - Talent - Verbal 2 - Stat Increase - Rank 1"] = {
364625,
},
["[DND] Upgrades - Talent - Verbal 2 - Stat Increase - Rank 2"] = {
364626,
},
["무리에 경고하기"] = {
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
["마력 깃든 지팡이"] = {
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
["커지는 증오"] = {
364647,
},
["[DND] Upgrades - Talent - Verbal 2 - Energy Gain Freq - Rank 1"] = {
364651,
},
["[DNT] Taelia Stand"] = {
365069,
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
["안식처로 통하는 차원문"] = {
364657,
},
["Teach Taxi Node - Resonant Peaks (DNT)"] = {
364659,
},
["더비시안"] = {
364661,
364662,
},
["지속되는 주입"] = {
364663,
},
["사나운 원시풍뎅이"] = {
364665,
},
["지하 분출"] = {
456171,
},
["Channel: Lava Pool [DNT]"] = {
364671,
376070,
},
["용암 보주"] = {
427365,
},
["Channel: Earth (CustomSpell03) [DNT]"] = {
364673,
},
["Channel: Earth (ChannelCastOmni) [DNT]"] = {
364674,
},
["임박한 죽음"] = {
364675,
},
["다중닭"] = {
364679,
},
["Channel: Earth Orb (Can Move) [DNT]"] = {
364680,
},
["Channel: Earth Pool [DNT]"] = {
364682,
},
["던지는 중"] = {
452524,
452530,
452543,
452563,
456128,
1277715,
1291389,
1291602,
},
["포악한 원시닭"] = {
364687,
},
["안정된 대지정령"] = {
364688,
},
["무궁한 잠재력의 핵"] = {
364689,
},
["공명의 메아리"] = {
364690,
466505,
468119,
468120,
472714,
1213814,
1218694,
1221441,
},
["원시톡톡이"] = {
364691,
},
["발 빠른 어둠"] = {
364692,
},
["대지의 보주"] = {
374084,
},
["공포의 해파리"] = {
364695,
},
["초소형 원시달팽이"] = {
364697,
},
["껍질이"] = {
364698,
},
["위협적인 원시뱀"] = {
364699,
},
["땅꾼 봄바타"] = {
364700,
},
["펄쩍이 원시토끼"] = {
364703,
},
["[DNT] Holding Orb"] = {
364708,
},
["복원 설계도: 사나운 원시풍뎅이"] = {
364732,
},
["약초 악화"] = {
364737,
},
["복원 설계도: 다중닭"] = {
364744,
},
["복원 설계도: 포악한 원시닭"] = {
364745,
},
["복원 설계도: 안정된 대지정령"] = {
364746,
},
["복원 설계도: 무궁한 잠재력의 핵"] = {
364747,
},
["복원 설계도: 공명의 메아리"] = {
364749,
},
["복원 설계도: 원시톡톡이"] = {
364753,
},
["복원 설계도: 공포의 해파리"] = {
364756,
},
["복원 설계도: 펄쩍이 원시토끼"] = {
364757,
},
["복원 설계도: 초소형 원시달팽이"] = {
364759,
},
["복원 설계도: 껍질이"] = {
364760,
},
["아주라텔"] = {
364761,
364762,
},
["복원 설계도: 위협적인 원시뱀"] = {
364763,
},
["복원 설계도: 땅꾼 봄바타"] = {
364764,
},
["늑대 사냥"] = {
364769,
364886,
},
["[DNT] Pick Up & Carry Orb In Front"] = {
364771,
},
["창시자 룬 1 위젯 아이콘 주문"] = {
364772,
},
["창시자 룬 4 위젯 아이콘 주문"] = {
364775,
},
["창시자 룬 8 위젯 아이콘 주문"] = {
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
["미 오베트"] = {
364807,
364809,
364810,
364817,
},
["정수 방벽"] = {
364811,
},
["우주의 수호물"] = {
364822,
},
["도망자"] = {
364829,
},
["추방의 강타"] = {
364830,
},
["자극받은 흥미"] = {
364831,
368051,
},
["죄악의 투영"] = {
364866,
},
["조각난 핵"] = {
364843,
},
["Dismiss Real Core Bot (DNT)"] = {
364862,
},
["서쪽 포코 신호"] = {
364887,
},
["환영의 공격"] = {
364890,
364891,
},
["해독 중"] = {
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
["남서쪽 포코 신호"] = {
364903,
},
["사전 시전 광선"] = {
364907,
},
["남쪽 포코 신호"] = {
364909,
},
["일급 지로 타기"] = {
364947,
},
["[DNT] AIcast Attuning"] = {
364958,
},
["회상: 자유 의지 03"] = {
364964,
},
["[DNT] AIcast AiCast Attuning"] = {
364965,
},
["구출된 지로"] = {
364968,
},
["분해자"] = {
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
["부하 확인 신호"] = {
364989,
364990,
},
["마력 형상"] = {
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
["사악한 별"] = {
365017,
365992,
366674,
},
["찰나의 초신성"] = {
365018,
},
["마비 찐득이"] = {
365225,
},
["기만의 군대"] = {
365022,
365025,
365026,
},
["요리사 포코폭"] = {
365023,
},
["펠라고스 재소환"] = {
365027,
365028,
},
["별을 향하여"] = {
365031,
365032,
367776,
367777,
},
["암울한 반영"] = {
365121,
365451,
},
["통솔의 발구르기"] = {
365053,
},
["[DNT] Start KalirConvo"] = {
365054,
},
["실명의 폭풍"] = {
365060,
},
["제4장 8단계 퀘스트 완료"] = {
365066,
},
["휩쓰는 재앙"] = {
365067,
365152,
365154,
365156,
},
["회상: 자유 의지 02"] = {
365075,
},
["[DNT] Backup Award Kill Credit"] = {
365081,
365111,
},
["복원 설계도: 창백한 제왕 원시사슴"] = {
365082,
},
["복원 설계도: 분열된 제레스발굽"] = {
365084,
},
["복원 설계도: 죽음발굽"] = {
365085,
},
["복원 설계도: 원시벌 펄럭날개"] = {
365086,
},
["복원 설계도: 청동날개 원시벌"] = {
365087,
},
["복원 설계도: 부웅이"] = {
365088,
},
["복원 설계도: 벼려낸 원한날개"] = {
365089,
},
["복원 설계도: 사막날개 사냥꾼"] = {
365090,
},
["복원 설계도: 나락에 적응한 육식조"] = {
365091,
},
["복원 설계도: 육식조 강하자"] = {
365092,
},
["복원 설계도: 기원의 거미"] = {
365093,
},
["복원 설계도: 소름끼치는 원시거미"] = {
365094,
},
["복원 설계도: 형언할 수 없는 땅거미"] = {
365095,
},
["복원 설계도: 황금판금 원시두꺼비"] = {
365096,
},
["복원 설계도: 인내심이 많은 원시두꺼비"] = {
365098,
},
["복원 설계도: 도약꾼 원형"] = {
365099,
},
["복원 설계도: 황갈색 원시두꺼비"] = {
365101,
},
["복원 설계도: 호기심 많은 수정킁킁이"] = {
365102,
},
["복원 설계도: 어둠에 물든 봄바타"] = {
365103,
},
["복원 설계도: 치장한 봄바타"] = {
365104,
},
["복원 설계도: 세레나데"] = {
365105,
},
["복원 설계도: 청동 원시달팽이"] = {
365106,
},
["Try To Say Something [DNT]"] = {
365107,
368929,
},
["복원 설계도: 날렵한 복족이 원형 실패작"] = {
365108,
},
["복원 설계도: 진홍빛 원시달팽이"] = {
365109,
},
["찰나의 티끌"] = {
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
["Check: Construction Done [DNT]"] = {
365160,
},
["Construction Table Aura [DNT]"] = {
365163,
},
["우주의 격돌"] = {
365171,
},
["더럽혀진 방벽"] = {
365633,
},
["수호의 강타"] = {
365176,
},
["[DNT] E'rnee Transform"] = {
365178,
365179,
},
["넬타리온의 명령"] = {
365186,
365498,
},
["폭풍포식자의 칼날"] = {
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
["역분광경"] = {
365200,
365266,
},
["Ping Self and Summons 6 [DNT]"] = {
365203,
},
["Ping Self and Summons 7 [DNT]"] = {
365204,
},
["근원의 길"] = {
365205,
},
["Energy 01 Scene (DNT)"] = {
365206,
},
["Energy 02 Scene (DNT)"] = {
365208,
},
["제독 포코폭"] = {
365211,
},
["Cancel Aura by Label - Dazzled (DNT)"] = {
365213,
},
["쇠약의 박치기"] = {
365215,
},
["안두인의 희망"] = {
365218,
},
["나누는 괴로움"] = {
365223,
},
["Breaking the Oathmaker Conversation"] = {
365231,
},
["RTC: 자유 의지"] = {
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
["자동기계 신호"] = {
365245,
},
["핵"] = {
365247,
},
["[DNT] Backup Kill Credit"] = {
365248,
1291106,
},
["우주의 각성"] = {
365249,
365250,
},
["경비병 시각효과"] = {
365253,
},
["[DNT] Hold Carpet Roll"] = {
365256,
},
["RTC: Free Will Credit"] = {
365259,
},
["에메랄드 꽃 연마"] = {
365262,
},
["광란의 원한"] = {
365274,
},
["Corpse Catcher Resonant Peaks - Interiors [DNT]"] = {
365275,
},
["내부 순간이동"] = {
365276,
},
["분쇄의 분광경"] = {
365294,
},
["[DNT] Throw Water"] = {
365296,
},
["말살 프로토콜"] = {
365299,
365301,
410764,
},
["[DNT] Ping Oracle"] = {
365303,
},
["파수기의 불길"] = {
385501,
385517,
385524,
},
["위상의 상처"] = {
365309,
},
["바위 등반"] = {
365311,
},
["[DNT] Skip to Stormheim"] = {
365312,
},
["[DNT] Return to Docks"] = {
365314,
370085,
},
["제레스 모르티스 도입부 건너뛰기"] = {
365316,
},
["Rebel Leadership Back flag (Dragonspawn) [DNT]"] = {
365319,
},
["Rebel Leadership Back flag (Drakonid) [DNT]"] = {
365322,
},
["에르니 소환"] = {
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
["고뇌의 사슬 경사로"] = {
365333,
},
["[DND] Upgrades - Talent - Glyphic 2 - Duration Increase - Rank 2"] = {
365335,
},
["IGC: Raszageth the Storm-Eater"] = {
365341,
369205,
},
["포코폭 재충전"] = {
365351,
},
["인큐버스 서약"] = {
365355,
},
["서큐버스 서약"] = {
365360,
},
["고문의 반향"] = {
365368,
},
["폭풍포식자의 분노"] = {
365374,
378755,
},
["크기 조정 프로토콜"] = {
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
["공명하는 수호자 활성화"] = {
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
["고문의 화신"] = {
365419,
},
["찰나의 배출"] = {
365422,
},
["잠복의 지진"] = {
365424,
365440,
365442,
365574,
},
["[DNT] Ping E'rnee"] = {
365427,
},
["자이 중개단 암호 해독가"] = {
365428,
},
["Test Gathered  Item 01"] = {
365430,
},
["영구 죽은 척하기(채도 감소, 나락 특수효과)"] = {
365443,
},
["화염 벽돌바닥 성공 시각효과"] = {
365448,
},
["찰나의 조화"] = {
365455,
},
["찰나의 조화석"] = {
365456,
},
["증오의 물결"] = {
365458,
365744,
366142,
366143,
366144,
},
["처치 점수: 물 채우기"] = {
365460,
},
["폭풍 망령 생성"] = {
365461,
},
["[DNT] Channel on Orb"] = {
365462,
},
["내면의 증오"] = {
365466,
},
["암호 9주 차"] = {
365471,
},
["암영의 포용"] = {
393760,
393763,
},
["[DNT] Inside Haven"] = {
365479,
},
["라자게스 대 에비시안"] = {
365480,
376452,
},
["[DND] Language - Interface 2"] = {
365481,
},
["발동 벽돌바닥 성공 시각효과"] = {
365482,
365486,
365487,
365488,
365489,
365490,
},
["곤경"] = {
365483,
},
["Builder Almost Revives [DNT]"] = {
365484,
},
["탑승자 우리"] = {
365485,
},
["NoSight [DNT]"] = {
365492,
365493,
},
["Alerted Automa: Searchlight Visual [DNT]"] = {
365494,
},
["기억: 넬타리온의 마지막 명령"] = {
365496,
},
["Memory: Neltharion's Final Command (Abandon)"] = {
365497,
},
["저항함"] = {
365499,
},
["자유 의지 행사"] = {
365500,
},
["자유 의지 달성"] = {
365501,
},
["마지막 명령"] = {
365502,
},
["넬타리온의 명령 추적기 소환"] = {
365503,
},
["넬타리온의 명령 관측"] = {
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
["지원용 동시 실행 체제"] = {
365519,
},
["삼투의 구결"] = {
366358,
367092,
367259,
},
["공명의 끈적이는 점액"] = {
365523,
},
["융통성의 구결"] = {
366364,
367084,
367258,
},
["집중의 구결"] = {
366359,
367094,
367257,
},
["속력의 구결"] = {
366361,
367081,
367256,
},
["Summon Ch1 Ending [DNT]"] = {
365529,
},
["Cancel Ch1 Ending [DNT]"] = {
365531,
},
["차폐의 구결"] = {
366351,
367099,
367255,
},
["잠재력의 구결"] = {
366360,
367098,
367254,
},
["체질의 구결"] = {
366363,
367085,
367263,
},
["치유의 구결"] = {
366356,
367095,
367266,
},
["독성의 구결"] = {
366580,
367086,
367271,
},
["튕겨내기의 구결"] = {
365968,
367091,
},
["흡수의 구결"] = {
366362,
367083,
},
["반사의 구결"] = {
366584,
367089,
},
["추출의 구결"] = {
366354,
367097,
367267,
},
["요새의 구결"] = {
366583,
367088,
367270,
},
["완고함의 구결"] = {
366137,
366585,
367090,
367272,
},
["안정성의 구결"] = {
366357,
367093,
367173,
},
["효율의 구결"] = {
366582,
367087,
367269,
},
["PTR - 9.2 설정"] = {
365555,
},
["뿌리 당기기 완료"] = {
365556,
},
["모르티스의 비"] = {
365558,
365561,
365562,
365565,
365698,
},
["대화 붙잡기"] = {
365567,
},
["강압의 질풍"] = {
365569,
},
["Command - Context Text 1"] = {
365573,
},
["Neltharion's Command - Re-issue"] = {
365578,
365579,
},
["말소"] = {
432601,
},
["글이 새겨진 초대장"] = {
365587,
365588,
},
["핵 생성 - 업적 - 소진된 자동기계"] = {
365590,
},
["RTC: 금지된 해안 탈출"] = {
365601,
372132,
},
["치유의 구결 발산"] = {
365602,
},
["신화 부하 확인 신호"] = {
365604,
365605,
365611,
365612,
365620,
365621,
},
["유물 붕괴"] = {
365732,
},
["회복의 쇄도"] = {
365616,
},
["[DNT] Beam Visual"] = {
365625,
},
["우주의 방벽"] = {
365626,
1246917,
},
["보호의 지역"] = {
365627,
365629,
},
["길 잃은 영혼 디버그"] = {
365630,
},
["관광 안내원"] = {
365635,
},
["자동기계 홀로그램 획득"] = {
365642,
},
["자동기계 홀로그램 광선"] = {
365643,
369437,
},
["자동기계 홀로그램 공격대 부식"] = {
365644,
},
["물질화 설계도"] = {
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
["증오 착취"] = {
365657,
365666,
},
["전원 가동"] = {
365653,
365655,
},
["공세 02 순간이동 01"] = {
365668,
},
["공세 02 순간이동 02"] = {
365669,
},
["공세 02 순간이동 03"] = {
365670,
},
["공세 03 순간이동 01"] = {
365671,
},
["공세 03 순간이동 02"] = {
365672,
},
["공세 03 순간이동 03"] = {
365673,
},
["공세 03 순간이동 04"] = {
365674,
},
["용의 섬 대장기술"] = {
365677,
365699,
},
["감독관 장식"] = {
365684,
},
["황폐화된 격돌"] = {
365685,
},
["중개단 감독관"] = {
365687,
365689,
365694,
365695,
365696,
365697,
},
["지배당한 빛의 구멍"] = {
365702,
},
["지역 오라 및 위상 변환 갱신, 보호받음"] = {
365706,
},
["탐험가 글라이더"] = {
365710,
},
["반사의 보루"] = {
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
["특수효과 시험용 소도구"] = {
365727,
},
["원시 용암 합금"] = {
365735,
},
["모든 함정 문 닫기"] = {
365736,
},
["[DNT] Enable Toss Shard B Extra Button"] = {
365738,
},
["[DNT] Enable Toss Shard E Extra Button"] = {
365742,
},
["왼쪽 몸체 방어구 장식"] = {
365746,
},
["해적 포코폭"] = {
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
["고대의 배출"] = {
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
["모험심이 강한 포코폭"] = {
365759,
},
["Start [DNT]"] = {
365760,
407772,
445148,
},
["기묘한 유물"] = {
365761,
},
["[DNT] Shard E Successfully Tossed"] = {
365764,
},
["[DNT] Ping Bunny for Shard E"] = {
365765,
},
["기묘한 조화"] = {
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
["깨달은 자의 우리"] = {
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
["아름다운 인간 변장"] = {
365809,
},
["깨달음을 얻은 경비병"] = {
365814,
365815,
365817,
365818,
},
["희망의 파편"] = {
365816,
366480,
},
["Checking Spawns (DNT)"] = {
365819,
365822,
},
["잔혹한 몽둥이질"] = {
365825,
},
["파괴적인 절차"] = {
365831,
},
["[DND] Enhancement: Deflection"] = {
365832,
},
["[DNT] Maw Channel Directed"] = {
365837,
},
["[DNT] Kill Credit - Screechflight Nest Interact"] = {
365844,
},
["병기 제조"] = {
365855,
},
["연습"] = {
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
408413,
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
["거부당한 창조물"] = {
365883,
},
["일반 - 지진 카메라 흔들기 (작음) - 4초 - 시전자에게만 보임"] = {
365885,
},
["나락 배출"] = {
365888,
},
["자동기계 전투원 소환"] = {
365892,
},
["Summon the Valkyr (DNT)"] = {
365900,
},
["병기 형성"] = {
365911,
},
["나락살이 폭발"] = {
365918,
},
["현실 창조"] = {
365929,
365930,
365957,
},
["[DNT] Flight Orb Visual"] = {
365922,
},
["싣기"] = {
365925,
1214013,
1214027,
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
["체공 특화"] = {
365933,
},
["유린된 힘"] = {
365934,
},
["FX Test Instant"] = {
365936,
},
["루비 잿불"] = {
365937,
},
["Rope Coil in Hand [DNT]"] = {
365959,
},
["찰나의 파열"] = {
368675,
},
["Despawn Clone [DNT]"] = {
365979,
367382,
},
["자동기계 거인 순간이동"] = {
365980,
},
["우주 중심지 순간이동"] = {
365982,
},
["All Ch 6 Symbols Found [DNT]"] = {
365988,
},
["aura debug"] = {
366000,
},
["시초 재개"] = {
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
["찰나의 비"] = {
366009,
366010,
366011,
},
["단말의 티끌"] = {
366012,
},
["찰나의 방울"] = {
366015,
},
["찰나의 동력장치"] = {
366016,
},
["폭정"] = {
366017,
366018,
366019,
366022,
376888,
},
["폭정의 징표"] = {
366020,
},
["단말의 방벽"] = {
366021,
368936,
},
["암호"] = {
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
["달려들어 물기"] = {
366031,
},
["[DNT] Vo Door Kill Credit"] = {
366033,
},
["Grabbing Jeb [DNT]"] = {
366034,
366036,
},
["젭의 장비"] = {
366041,
},
["[DNT] Senses Sync Maintain"] = {
366055,
},
["매장터의 구원자"] = {
366059,
},
["불안정한 잔류물"] = {
366058,
366090,
},
["재구축 완료"] = {
366062,
368917,
},
["초음속 바람"] = {
366066,
366067,
},
["[DNT] Kill Credit - Bluefeather Hatchling Plucked"] = {
366068,
},
["차폐의 먼지"] = {
366074,
366076,
},
["낚아채는 급습"] = {
366077,
367323,
},
["[DNT] Crowd Scene in Oribos"] = {
366079,
},
["Purify (Channel)"] = {
366080,
},
["낚아챔"] = {
366082,
},
["RP 장면 010 대화"] = {
366083,
},
["요술쟁이 포코폭"] = {
366084,
},
["완고함의 구결 기능 장애"] = {
366085,
},
["영원한 시야"] = {
366089,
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
["돌먼지 주먹"] = {
366116,
366118,
366119,
366120,
},
["암호화됨"] = {
368070,
},
["바이 파편"] = {
366123,
},
["워오 파편"] = {
366125,
},
["우르 파편"] = {
366127,
},
["요새의 구결 기능 장애"] = {
366129,
},
["성장 반짝임"] = {
366135,
},
["포식자 출현"] = {
366138,
},
["암흑 수호물"] = {
366139,
},
["Cancel Spells (DNT)"] = {
366140,
},
["암호 방출"] = {
366141,
},
["신생의 드잡이"] = {
366149,
},
["[DND] Create Cypher Anima Cell Maintain Summon Crystalized"] = {
366154,
},
["온화한 포코폭"] = {
366157,
},
["각인된 수호"] = {
366159,
366229,
},
["경화빛 방벽"] = {
366186,
},
["분출의 베기"] = {
366187,
},
["강화된 가속"] = {
366192,
},
["타키온 매복"] = {
366196,
366197,
366198,
366200,
},
["유물 약탈"] = {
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
["색상 변경"] = {
366212,
376203,
},
["복제물 밟기"] = {
366216,
},
["[DNT] Duplicate Squish"] = {
366218,
},
["[DNT] Crowd Scene in Crucible"] = {
366219,
},
["세이야드 소환"] = {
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
["용의 섬 가죽세공"] = {
366239,
366249,
},
["용의 섬 보석세공"] = {
366240,
366250,
},
["용의 섬 주문각인"] = {
366241,
366251,
},
["용의 섬 약초채집"] = {
366242,
},
["용의 섬 낚시"] = {
366243,
366253,
},
["용의 섬 기계공학"] = {
366244,
366254,
},
["용의 섬 마법부여"] = {
366245,
366255,
},
["용의 섬 요리"] = {
366246,
366256,
},
["용의 섬 연금술"] = {
366248,
366261,
},
["용의 섬 재봉술"] = {
366258,
366262,
},
["용의 섬 무두질"] = {
366263,
},
["용의 섬 채광"] = {
366264,
},
["Channel: Earth from Target (Orb) [DNT]"] = {
366266,
},
["충동의 룬"] = {
366268,
366284,
},
["Spoken to Visage (DNT)"] = {
366271,
},
["더 빨리 걷기!"] = {
366272,
},
["Channel: Earth to Target (Orb) [DNT]"] = {
366273,
},
["Channel: Lava from Target (Orb) [DNT]"] = {
366276,
},
["보안 프로토콜"] = {
366278,
},
["분류학자의 카메라"] = {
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
["분류 목록"] = {
366294,
372815,
406246,
407888,
1221738,
},
["강력 투척"] = {
366296,
},
["딱정벌레 떼"] = {
366302,
366303,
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
["서약 강화 - 서큐버스"] = {
366323,
},
["핵 곡예"] = {
366324,
},
["서약 강화 - 인큐버스"] = {
366325,
},
["포식자 차원문 소환"] = {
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
["원생형태 합성 (탈것)"] = {
366367,
},
["원생형태 합성 (전투 애완동물)"] = {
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
["세계 분쇄자"] = {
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
["인큐버스의 가시 돋친 목줄 생성"] = {
366384,
},
["Channel: Carry Bone Bin [DNT]"] = {
366385,
},
["[DNT] Kill Credit: Sphere"] = {
366388,
},
["우주의 파열"] = {
366389,
462554,
},
["우주의 작렬"] = {
366390,
},
["불타는 소멸"] = {
366394,
},
["[DNT] Broke Rock 1"] = {
366395,
},
["[DNT] Broke Rock 2"] = {
366396,
},
["서큐버스의 가시 돋친 목줄 생성"] = {
366398,
},
["아제로스의 피"] = {
366401,
366404,
},
["쇄도하는 아제라이트"] = {
366410,
},
["융합 광선"] = {
366415,
},
["우주 마력"] = {
366411,
451704,
},
["마비성 분출물"] = {
366412,
366425,
},
["로크리아 영혼실"] = {
366416,
366417,
366426,
366427,
},
["소환: 룬수사슴 피조물"] = {
366420,
366421,
368484,
368485,
},
["마력 재분배"] = {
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
["기원의 선반"] = {
369786,
},
["공포에 둘러싸임"] = {
366437,
366521,
},
["[DND] Enhancement: Avoidance"] = {
366440,
},
["엄습하는 공포"] = {
366476,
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
["Threat"] = {
366447,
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
["마크루 켄타우로스"] = {
366465,
},
["아제로스 아마겟돈 발동"] = {
366468,
},
["소환 취소: 마법의 룬수사슴 피조물"] = {
366473,
368805,
},
["도망침!"] = {
366479,
},
["[DNT] Give Repair Tool, Get Hammer"] = {
366488,
},
["높은 안목"] = {
366489,
},
["[DNT] Cancel Rock Auras"] = {
366494,
},
["딱정벌레 짓밟기!"] = {
366495,
366496,
},
["우서"] = {
366497,
},
["장엄한 폭로"] = {
366518,
366565,
},
["[DND] Create Cypher Anima Cell - Crystalized"] = {
366543,
},
["[DNT] Inside Guardian Area"] = {
366544,
},
["Shields"] = {
366548,
},
["하늘 집중조명"] = {
366552,
},
["초기 추진"] = {
366557,
},
["무리의 후퇴"] = {
366559,
367410,
},
["고대의 회오리"] = {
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
["찰나 추출"] = {
366612,
366615,
366616,
366618,
},
["지렁이 1 순간이동"] = {
366613,
},
["지렁이 2 순간이동"] = {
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
["RP 베리사 말풍선"] = {
366648,
},
["윈드러너 RP 듣기"] = {
366650,
},
["천공의 입자"] = {
366651,
},
["주 벌레 순간이동"] = {
366654,
},
["사전에 제조된 조수"] = {
368207,
368208,
368210,
},
["Progenitor Rune 3 Widget Icon Spell - Undiscovered (DNT)"] = {
366658,
},
["창시자 룬 1 위젯 아이콘 주문 - 미발견"] = {
366659,
},
["창시자 룬 8 위젯 아이콘 주문 - 미발견"] = {
366660,
},
["Progenitor Rune 10 Widget Icon Spell - Undiscovered (DNT)"] = {
366661,
},
["창시자 룬 4 위젯 아이콘 주문 - 미발견"] = {
366662,
},
["Progenitor Rune 9 Widget Icon Spell - Undiscovered (DNT)"] = {
366663,
},
["Progenitor Rune 12 Widget Icon Spell - Undiscovered (DNT)"] = {
366664,
},
["금박 저장소 접근"] = {
366667,
},
["휴대용 령 저장소 회수"] = {
366668,
},
["암호화된 정금 생성"] = {
366669,
},
["기원의 잠재력 복원"] = {
366670,
},
["다용도 부품 혼합"] = {
366671,
},
["보조 전투 기구 합성"] = {
366672,
},
["불규칙한 보주 충격"] = {
366673,
},
["고리 취소"] = {
366675,
},
["설계도 밀기"] = {
366676,
},
["세계의 균열"] = {
366677,
366678,
},
["Penguin Soul"] = {
366680,
},
["[DNT] Ping Pocopoc Treasure"] = {
366688,
},
["Play Movie [DNT]"] = {
366690,
},
["포코폭의 원시해파리"] = {
366702,
},
["죽음 상태 - 조건부 표시"] = {
366705,
},
["Area Searched - Sound Only"] = {
366707,
},
["대담한 포코폭"] = {
366711,
},
["시간 속의 지옥에 물든 길: 퀘스트 시작 시 오라 제거"] = {
366721,
},
["[DNT] Chest Mount Jelly"] = {
366722,
},
["잠복의 살육자"] = {
366724,
366726,
366727,
366733,
},
["[DNT] Ping Chest"] = {
366728,
},
["굽이치는 사출"] = {
366729,
366730,
},
["[DNT] Architect's Barrier"] = {
366732,
},
["피프펙"] = {
366734,
},
["제레스 모르티스 비행"] = {
366736,
},
["아주라텔 구출"] = {
366737,
},
["[DNT] Dimensional Falls Cave"] = {
366740,
},
["대의 - 호드"] = {
366741,
},
["대의 - 얼라이언스"] = {
366742,
},
["빛나는 기계장치"] = {
366743,
},
["[DNT] Jiro Channel Visual"] = {
366751,
},
["약탈당한 비밀"] = {
366757,
366884,
},
["[DNT] Pet Creature"] = {
366762,
},
["영혼 재구성"] = {
366767,
366768,
},
["[DNT]Cancel Pet Creature"] = {
366770,
},
["아주라텔 떠나기"] = {
366771,
},
["영혼의 융합"] = {
366773,
},
["흡수된 아제라이트"] = {
366778,
369794,
},
["오염된 아제라이트"] = {
366781,
},
["Hydrolics 높음에서 중간 (파괴)"] = {
366785,
},
["[DNT] RP Chat Bubble on Taelia"] = {
366795,
},
["[DNT] Taelia/Bolvar RP Heard"] = {
366796,
},
["강화의 광선"] = {
366797,
366804,
366964,
},
["Cypher Console Interact [DNT]"] = {
366811,
},
["전방 추진"] = {
366820,
},
["방사성 핵"] = {
366822,
},
["양식 일깨우기"] = {
366828,
366829,
366830,
366832,
366922,
},
["순간이동기 자물쇠"] = {
366835,
366836,
366837,
366838,
},
["위로 순간이동"] = {
366840,
367288,
},
["원시사슴 덮어쓰기"] = {
366843,
366844,
},
["근원 타락시키기"] = {
366845,
},
["Domination Word: Pain Lockout"] = {
366850,
},
["Throw Fruit: Target Selector [DNT]"] = {
366852,
},
["짓궂음"] = {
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
["자동기계 파괴"] = {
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
["깜찍한 왕실의 포코폭"] = {
366877,
},
["3D 프린터 지역 트리거"] = {
366878,
},
["[DNT] Orb Charged Explosion"] = {
366879,
},
["3D 프린터 지역 타락"] = {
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
["보병 생성"] = {
366892,
},
["Exit [DNT]"] = {
366906,
448424,
},
["면죄의 원형 마력 막대"] = {
366911,
},
["Pick Up Orb [DNT]"] = {
366912,
},
["지원 소환 해제"] = {
366913,
},
["상승효과"] = {
366919,
366920,
366921,
},
["영구 죽은 척하기 (잠자기)"] = {
366923,
},
["황금빛 집중조명"] = {
366924,
},
["안두인 및 그레이메인 RP 듣기"] = {
366925,
},
["실체 없는 집중조명"] = {
366927,
},
["RP 그레이메인 대화 말풍선"] = {
366928,
},
["세상의 온갖 낚시 명당"] = {
366929,
},
["요람 갓돌"] = {
366930,
},
["로르테마르 및 그레이메인 RP 듣기"] = {
366932,
},
["RP 로르테마르 대화 말풍선"] = {
366934,
},
["제레스 모르티스 지원"] = {
366935,
},
["자이라스의 잡다한 기구"] = {
366937,
},
["자이라스의 다용도 거미줄"] = {
366939,
366942,
366944,
},
["내뻗기"] = {
366948,
472213,
},
["로르테마르 및 바인 RP 듣기"] = {
366952,
},
["RP 바인 대화 말풍선"] = {
366954,
},
["알토니안 이해 해제"] = {
366957,
},
["펠라고스 및 클레이아 RP 듣기"] = {
366958,
},
["RP 펠라고스 대화 말풍선"] = {
366959,
},
["RP 탈이나라 대화 말풍선"] = {
366961,
},
["제2의 공간 드러남"] = {
366963,
},
["자동기계 생성"] = {
366965,
368064,
368160,
},
["자이라스의 연막탄"] = {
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
["제레스 모르티스로 순간이동"] = {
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
["점수 - 사출"] = {
367005,
},
["다리온 및 볼바르 RP 듣기"] = {
367008,
},
["RP 볼바르 대화 말풍선"] = {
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
["자동기계에 발사하는 나락 장식"] = {
367024,
367025,
},
["자이라스의 개봉된 보관함"] = {
367026,
},
["Teleporter Tile Visual [DNT]"] = {
367028,
367033,
367034,
367035,
},
["아름다운 화관"] = {
367029,
},
["자이라스의 여벌 복장"] = {
453927,
},
["나락 광선 순간이동"] = {
367038,
367039,
367040,
367044,
367045,
367046,
},
["자동기계 광선 순간이동"] = {
367041,
367042,
367043,
367047,
367048,
367049,
},
["부드러운 붉은색 별미"] = {
367057,
},
["Enlightened Pondering"] = {
367056,
},
["비전 방벽 통과"] = {
367072,
},
["[DNT] Around Genesis Fields"] = {
367074,
},
["원시의 덫"] = {
367076,
},
["위상 방벽"] = {
367078,
},
["지진 진동"] = {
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
["반투스 룬: 만족을 모르는 강탈자 스콜렉스"] = {
367120,
367121,
},
["반투스 룬: 타락한 예언자 다우세그네"] = {
367125,
367126,
},
["반투스 룬: 판테온의 원형"] = {
367127,
367128,
},
["반투스 룬: 최고위 설계사 리후빔"] = {
367129,
367130,
},
["반투스 룬: 되찾는 자 할론드루스"] = {
367131,
367132,
},
["반투스 룬: 안두인 린"] = {
367133,
367134,
},
["반투스 룬: 공포의 군주"] = {
367135,
367136,
},
["[DNT] Scale Up"] = {
367138,
},
["반투스 룬: 라이겔론"] = {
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
["반투스 룬: 간수 조바알"] = {
367142,
367143,
},
["무작위 떨어지는 파편"] = {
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
["바람의 인도: 천둥도마뱀"] = {
367154,
},
["[DNT] Pollen Visual"] = {
367160,
},
["NPC 고대의 위치변환기 순간이동 장식"] = {
367164,
},
["RTC: 용 출현!"] = {
367168,
},
["태초의 종복 처치"] = {
367169,
},
["RP 장면 0025 대화"] = {
367174,
369309,
369310,
},
["꽃가루 먼지구름"] = {
367180,
},
["가루받이 중"] = {
367181,
},
["Construction Site Duration [DNT]"] = {
367182,
},
["RP 장면 0031 대화"] = {
367183,
},
["RP 장면 0032 대화"] = {
367184,
369057,
},
["장면 031 또는 032 재생"] = {
367185,
},
["JZB Test Mount"] = {
367190,
},
["창시자의 보루"] = {
367193,
367194,
},
["함정 문 지역 트리거"] = {
367195,
},
["Visual: Taunt [DNT]"] = {
367196,
},
["함정 문 오라"] = {
367197,
},
["불안정한 창시자 유물"] = {
367199,
},
["지로 음악 연합"] = {
367203,
367204,
367205,
367207,
367208,
367209,
367210,
},
["미 신호"] = {
367213,
367219,
},
["파 신호"] = {
367216,
},
["소 신호"] = {
367218,
},
["불안정한 찰나"] = {
367221,
},
["빛의 운반자"] = {
367223,
},
["반향의 고통"] = {
367228,
},
["광휘 정화"] = {
367229,
},
["주시 효과 신호"] = {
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
["휴대용 물약 배낭"] = {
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
["바닥 구성 P3 설정"] = {
367240,
},
["영원한 존재의 비가"] = {
369438,
369439,
369544,
},
["부서진 수호물"] = {
367247,
},
["Ping Creatures [DNT]"] = {
367249,
},
["녹빛 집중조명"] = {
367250,
},
["축소의 시련"] = {
367252,
},
["확대의 시련"] = {
367253,
},
["가공할 창시자 유물"] = {
367274,
},
["마비의 찰나"] = {
367276,
},
["오염된 창시자 유물"] = {
367277,
},
["약화의 찰나"] = {
367279,
},
["P2 생명력 트리거"] = {
367280,
367282,
},
["P3 생명력 트리거"] = {
367281,
367287,
},
["아제로스의 피 모두 초기화"] = {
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
["기여: 사냥 보급품 상자"] = {
367300,
},
["평원사냥 보급품"] = {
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
["영상 재생 - [ARF] 안두인 공격대 최종"] = {
367306,
},
["설계사의 독창성"] = {
368937,
},
["영상 재생 - 간수 공격대 최종"] = {
367308,
},
["영상 재생 - [JPS] 간수 공격대 도입부"] = {
367309,
},
["일렁이는 폭격"] = {
367310,
367312,
367313,
},
["[DNT] Abandon - Questgiver Returns"] = {
367311,
},
["원시복족 원형"] = {
367315,
},
["야생의 발발이"] = {
367317,
367338,
367385,
},
["과충전된 독침"] = {
367318,
},
["핥아짐"] = {
367322,
367339,
},
["고리 장식"] = {
367324,
},
["광휘의 치명타 및 극대화"] = {
367327,
},
["껍질 도약"] = {
367329,
},
["노래하는 연합"] = {
367331,
},
["긍정적인 배움"] = {
367332,
367425,
},
["휴대용 원생제련소"] = {
368723,
368726,
},
["적응형 서브루틴"] = {
367342,
367343,
},
["강력한 도약"] = {
367346,
418315,
},
["[DND] Upgrades - Talent - Glyphic 2 - Keep More Buffs - Rank 3"] = {
367348,
},
["업적 보주"] = {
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
["플레이테스트"] = {
367370,
367371,
388389,
388914,
404579,
427286,
},
["[DNT] Summon Bees"] = {
367373,
},
["Ride Orb (DNT)"] = {
367378,
},
["문양: 유령 원시늑대"] = {
367387,
},
["문양: 유령 원시여우"] = {
367391,
},
["저주의 룬 업적 시각효과"] = {
367401,
},
["Is On Summit [DNT]"] = {
367402,
},
["부정적인 배움"] = {
367403,
367423,
},
["업적 수집"] = {
367404,
},
["소금 화상"] = {
367406,
},
["방어구 파손"] = {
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
["지배의 의식"] = {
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
["대화 - 수라마르 인큐버스"] = {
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
["대화 - 아즈스나 인큐버스"] = {
367443,
},
["대화 - 높은산 인큐버스"] = {
367444,
},
["대화 - 스톰하임 인큐버스"] = {
367445,
},
["대화 - 발샤라 인큐버스"] = {
367448,
},
["최소화"] = {
367453,
367497,
},
["말벌 알"] = {
367454,
},
["광휘의 특화"] = {
367455,
},
["포코폭 축소"] = {
367456,
},
["광휘의 유연성"] = {
367457,
},
["광휘의 가속"] = {
367458,
},
["뭉개진 알"] = {
367459,
},
["말벌 부화"] = {
367460,
},
["축소 취소"] = {
367461,
},
["[DNT] Nest Summon Gone Tracker"] = {
367462,
},
["[DNT] Summon Devourers"] = {
367463,
},
["앞면"] = {
367466,
},
["수호병의 발산 기구"] = {
367471,
},
["포코폭 마력 막대"] = {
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
["핏빛 이빨"] = {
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
["흉포한 발톱난타"] = {
367484,
367485,
384150,
},
["La"] = {
367487,
},
["암기하기"] = {
367488,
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
["시카르 피뢰침"] = {
367498,
},
["음절의 회상"] = {
367499,
},
["흉측한 폭소"] = {
367500,
400386,
1214680,
},
["[DNT] Locks Visual"] = {
367501,
},
["안정적인 작렬"] = {
367502,
367522,
},
["초광속 파열"] = {
367508,
},
["한정된 물자"] = {
367513,
},
["물품 살펴보는 중"] = {
367514,
},
["물약 중첩 제거"] = {
367515,
},
["Ping Creatures 2 [DNT]"] = {
367520,
},
["뼈 화살"] = {
367521,
382621,
472072,
},
["견딜 수 없는 힘"] = {
367523,
},
["중개자 생성"] = {
367524,
368400,
471194,
},
["학살의 투사체"] = {
367527,
},
["생명력 전환 보호막"] = {
367530,
368383,
368903,
},
["상급 균열 흡수"] = {
367532,
},
["스콜렉스 출현"] = {
367533,
},
["균열 흡수"] = {
367534,
},
["땅거미 장식"] = {
367535,
},
["나락살이 파괴"] = {
367537,
367538,
367654,
},
["[DNT] Cancel all Rune Auras"] = {
367550,
},
["[DNT] Complete Puzzle Tracking Quest"] = {
367552,
},
["최적의 핵 온도"] = {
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
["포화 속에서"] = {
367570,
},
["기원의 보루"] = {
367573,
},
["전투원 플레이어 감지"] = {
367580,
367581,
},
["환경 부패"] = {
367584,
},
["드라코니움 너클"] = {
367595,
},
["드라코니움 손칼"] = {
367596,
},
["드라코니움 스틸레토"] = {
367597,
},
["드라코니움 거대 철퇴"] = {
367598,
},
["드라코니움 검"] = {
367599,
},
["드라코니움 도끼"] = {
367600,
},
["탐험가의 판금 팔보호구"] = {
367609,
},
["탐험가의 판금 장화"] = {
367610,
},
["탐험가의 전문 죔쇠띠"] = {
367611,
},
["연합한 우정의 손목보호구"] = {
395965,
396174,
},
["분노한 면제의 전쟁장화"] = {
371841,
},
["화로의 방패"] = {
372032,
},
["거울 오라"] = {
367626,
},
["[DNT] Check for Senses Sync Already Up"] = {
367635,
},
["{DNT} Cancel Senses Sync Aura"] = {
367636,
},
["쏜살깃 제거"] = {
367639,
367640,
},
["Trigger P1 A Broadcast [DNT]"] = {
367641,
},
["현신 지배"] = {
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
["생존자의 강인함"] = {
367651,
},
["[DNT] Pylon Activation Credit"] = {
367653,
},
["빛 끌어내기"] = {
367658,
},
["Visual: Disappear [DNT]"] = {
367667,
},
["Visual: Time Ending [DNT]"] = {
367668,
},
["양식의 발현"] = {
367669,
},
["심장결속 원시늑대"] = {
367704,
},
["Flight Path Backup [DNT]"] = {
367677,
},
["능력치 조정"] = {
367678,
},
["봄바타 박치기"] = {
367687,
367689,
},
["아제로스 생명력 관찰"] = {
367683,
},
["아제로스 생명력 트리거"] = {
367685,
},
["[DNT] Afterlife Core Spawn"] = {
367690,
367691,
},
["복원 설계도: 심장결속 원시늑대"] = {
367703,
},
["서리불꽃 합금"] = {
367712,
},
["Key"] = {
367715,
},
["원시늑대의 베기"] = {
367726,
},
["검은바위 마갑 장착"] = {
367725,
367727,
},
["데스윙 추종자: 반응 강제"] = {
367730,
},
["[DNT] Teleport Out of Vessel Chamber"] = {
367731,
},
["육식조의 지혜"] = {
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
["천리안 주머니원숭이"] = {
367743,
},
["Open Window: Explorers - Cataloger's Camp [DNT]"] = {
367744,
},
["Camera: UI Widget + Progression [DNT]"] = {
367745,
448447,
},
["촬영"] = {
367749,
},
["[DNT] Invis"] = {
367757,
},
["[DNT] See Ball"] = {
367758,
},
["우주의 날개짓"] = {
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
["환영 복제 생성 (위상 변화 무시, 유령 장식)"] = {
367772,
},
["길 잃은 영혼 취소"] = {
367774,
},
["우주의 형성체"] = {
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
["필름 보충"] = {
367786,
},
["Shoo Pest [NYI]"] = {
367789,
},
["[DNT] Armored Dog Dissolve In"] = {
367790,
},
["촬영 도구 강화"] = {
367791,
},
["신속 사용 필름 보관집"] = {
367793,
},
["행운의 돌멩이"] = {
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
["RP 장면 009 쓰레기 이벤트 대화 시작"] = {
367817,
},
["[DNT] Ping Ward - SE"] = {
367818,
},
["금 일반 상호작용"] = {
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
["RP 장면 009 쓰레기 이벤트 대화 종료"] = {
367825,
},
["의회 쓰레기 방 정리"] = {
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
["할론드루스"] = {
367837,
},
["Visual: Reading [DNT]"] = {
367839,
407662,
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
["안정된 정령"] = {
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
["제레스 모르티스 선택 재료"] = {
367878,
},
["[DNT] Side 10 - Pt 1 - Ping Wave Controller"] = {
367899,
},
["천신의 주입"] = {
1241059,
},
["Restabilized Area (DNT)"] = {
367908,
},
["공명의 분노"] = {
367910,
},
["공명의 비단실"] = {
367911,
},
["공명의 껍질"] = {
367912,
},
["공명의 점액"] = {
367913,
},
["공명의 재생"] = {
367914,
},
["부패 소환"] = {
367919,
367920,
},
["음울한 월식"] = {
368645,
369294,
},
["잔재의 절망"] = {
368690,
},
["뒤틀린 심판"] = {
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
["보존"] = {
367959,
},
["[DNT] Trigger Berserk"] = {
367964,
},
["Untamed Verdure Treasure 01 [DNT]"] = {
367969,
},
["경이의 모래"] = {
367972,
},
["보안 무효화"] = {
367982,
367984,
},
["[DNT] On Complete Cover"] = {
367997,
368181,
},
["[DNT] Place Unpowered Keystone Sound"] = {
368008,
},
["간수 도입부 퀘스트 완료"] = {
368009,
},
["간수 최종 퀘스트 완료"] = {
368010,
},
["안두인 최종 퀘스트 완료"] = {
368011,
},
["불어오른 고름 웅덩이"] = {
368014,
},
["응징자 지뢰 넘어뜨리기"] = {
368017,
},
["Summon Vombata"] = {
368018,
368073,
},
["요동치는 공명"] = {
368024,
368062,
},
["Pocopoc Ride Vehicle"] = {
368026,
},
["Despawn Summoned Vehicle"] = {
368028,
},
["튀어오르는 원시두꺼비"] = {
368030,
},
["바이 유물"] = {
368040,
},
["[DNT] Ping Console"] = {
368041,
},
["새끼벌레 알집"] = {
368042,
368043,
368044,
},
["감염된 고름"] = {
368045,
},
["우주 거미줄"] = {
368047,
},
["워오 유물"] = {
368049,
},
["우르 유물"] = {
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
["바이 자동기계 제작"] = {
368065,
},
["우르 자동기계 제작"] = {
368066,
},
["워오 자동기계 제작"] = {
368067,
},
["피림의 견본 용기"] = {
368068,
},
["보존 또는 황폐"] = {
368072,
},
["지치게 하는 포효"] = {
368085,
},
["피림의 표본 용기"] = {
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
["소환 유지: 길 잃은 바이킹: 바이킹 소환"] = {
368135,
},
["[DNT] Ping Wave Controller - Side 10 - Wave Reset Ping"] = {
368137,
},
["[DNT] Side 10 - Pt 2 - Ping Wave Controller"] = {
368138,
},
["활 오라"] = {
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
["[DNT] Finish Line"] = {
368164,
},
["[DNT] Summon Chest Cover"] = {
368165,
406424,
},
["충전된 포화"] = {
368166,
368167,
368168,
},
["방어기"] = {
368170,
},
["물약 조사"] = {
368173,
},
["방어의 휩쓸기"] = {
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
["사라진 방어구"] = {
368204,
},
["[DNT] Goodbye"] = {
368217,
},
["뒤틀린 세계포식자 처치"] = {
368222,
},
["뒤틀린 세계포식차 처치"] = {
368227,
},
["복장: 대드루이드의 악몽의 껍질 방어구"] = {
1218925,
},
["유물 소환"] = {
368237,
368628,
369305,
1231344,
1231345,
},
["Locked"] = {
368242,
},
["산산조각난 파편"] = {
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
["증속 핵"] = {
368255,
},
["영원의 과출력"] = {
368257,
368529,
369266,
},
["왕관 추가"] = {
368258,
},
["생물 신호"] = {
368260,
},
["[DNT] Waiting for Ch 01 RP to end"] = {
368269,
},
["[DNT] Screechflight Egg Omni-Channeling"] = {
368271,
},
["탈것에 타지 않은 놀 제왕 소환 및 유지"] = {
368274,
},
["수수께끼의 열매 뭉치"] = {
368281,
368284,
368290,
368291,
368300,
368302,
},
["탈것에 타지 않은 놀 제왕 소환"] = {
368279,
},
["모독의 방벽"] = {
368282,
},
["독성 덫"] = {
368286,
368287,
368296,
},
["비늘사령관 비리디아 대화"] = {
368293,
},
["충전된 파수기"] = {
368295,
},
["탈것에 탄 놀 제왕 소환"] = {
368303,
},
["탈것에 탄 놀 제왕 소환 및 유지"] = {
368304,
},
["알 폭발 활성화"] = {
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
["토노가 가까이에 있음"] = {
368317,
},
["토노 소환"] = {
368318,
},
["Vine-Choked Protector Ping (DNT)"] = {
368319,
},
["낮은 농도의 산성 웅덩이"] = {
368321,
},
["노래 음계"] = {
368323,
},
["탑승용 수액괴물 소환 및 유지"] = {
368330,
},
["탑승용 수액괴물 소환"] = {
368331,
},
["안두인 업적 장식 생성"] = {
368333,
},
["음산한 기억"] = {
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
["비단실에 뒤엉킴"] = {
368340,
},
["대지정령 재생"] = {
368342,
},
["위협 탐색"] = {
368344,
368345,
},
["오메가 문양"] = {
368346,
368347,
368348,
368349,
368352,
368353,
368354,
368358,
},
["오메가 폭발"] = {
368355,
368357,
368359,
368360,
},
["바닥 구성 개방 설정"] = {
368367,
},
["[DNT] Inside Decloaker Area"] = {
368369,
},
["[DNT] Grunt Glitch"] = {
368372,
},
["집어삼키는 허기"] = {
368373,
},
["정령의 힘이 깃듬"] = {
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
["P2 생명력 트리거 취소"] = {
368384,
},
["P3 생명력 트리거 취소"] = {
368385,
},
["수원지 의식 시작"] = {
368390,
},
["수원지 의식 완료"] = {
368391,
},
["고뇌의 고문관"] = {
368396,
368416,
368477,
449201,
449202,
},
["[DND] Spawn Visual State 00"] = {
368404,
373134,
374962,
375498,
},
["꿀 던지기"] = {
368411,
},
["옷 던지기"] = {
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
["원시살점 던지기"] = {
368421,
},
["파이 던지기"] = {
368422,
},
["[DND] Area Trigger Visual"] = {
368426,
373132,
373890,
},
["[DNT] Turn Valve Sound"] = {
368427,
},
["자원 복원"] = {
368436,
368438,
},
["우주의 태풍"] = {
368440,
368446,
368447,
368448,
368449,
},
["의식 주입"] = {
368442,
},
["수호자의 보루"] = {
368457,
368458,
1298401,
1298402,
1298403,
},
["수호자의 공격"] = {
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
["장식 - 집중"] = {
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
["배치 중"] = {
368498,
},
["육식조 호출"] = {
368502,
368504,
},
["[DNT] Spell Ping - Lure Matriarch Conversation Over"] = {
368508,
},
["시초의 분노"] = {
368511,
},
["따가운 폭풍"] = {
368522,
},
["스랄 선봉대 파괴"] = {
368533,
},
["실바나스 선봉대 파괴"] = {
368534,
},
["우서 선봉대 파괴"] = {
368536,
},
["볼바르 선봉대 파괴"] = {
368538,
},
["탑승용 수액괴물 소환 해제"] = {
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
["암호 허용"] = {
368557,
368558,
},
["플레이어 및 제왕 차량 탑승"] = {
368571,
},
["포식의 와류"] = {
368572,
368608,
368617,
},
["[DNT] Complete Teleport"] = {
368574,
},
["일반 쓰레기 능력"] = {
368576,
},
["[DNT] Changed Color"] = {
368577,
368578,
368579,
},
["수액괴물 타기 퀘스트 포기"] = {
368581,
},
["영혼의 향기"] = {
368585,
368725,
},
["[DNT] Kick Ready"] = {
368586,
368594,
},
["광기 어린 포식자의 물어뜯기"] = {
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
["나락살이 억제자"] = {
368600,
},
["발 빠른 야금이"] = {
368602,
},
["[DNT] Side 10 - Matriarch Lure Convo Over"] = {
368603,
},
["일반적인 농도의 산성 웅덩이"] = {
368604,
},
["높은 농도의 산성 웅덩이"] = {
368605,
},
["[DNT] Side 10 - Abandon Event"] = {
368609,
},
["Owen Debug"] = {
368611,
},
["꽉 잡기!"] = {
368614,
},
["[DND] Ride Vehicle Immunities"] = {
368618,
},
["태초의 존재의 은혜"] = {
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
["충격적인 외형"] = {
368631,
},
["활성화 중입니다."] = {
368633,
368777,
370576,
374417,
374591,
376735,
},
["첫 번째 룬"] = {
368635,
},
["두 번째 룬"] = {
368636,
},
["세 번째 룬"] = {
368637,
},
["네 번째 룬"] = {
368638,
368639,
},
["마지막 룬"] = {
368641,
368642,
},
["놀 제왕을 보내 완료"] = {
368680,
},
["찰나"] = {
368682,
368683,
369502,
},
["성스러운 명령의 은혜"] = {
369185,
},
["수확한 희망의 은혜"] = {
368695,
368701,
},
["보장된 승리의 은혜"] = {
369186,
369187,
369188,
},
["최후의 은혜"] = {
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
["이글대는 분노"] = {
1270547,
},
["조화의 정렬"] = {
368738,
},
["선율의 정렬"] = {
368740,
},
["격리 시설"] = {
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
["[DNT] Block Test Phys/Melee"] = {
368799,
},
["Speakeasy Exclusion Aura"] = {
368803,
},
["[DNT] Clear Auras on Transition"] = {
368817,
},
["붕괴하는 티끌"] = {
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
["무거운 날개짓"] = {
368838,
},
["해방 프로토콜"] = {
368846,
},
["무기 외형"] = {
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
["깨끗한 표본 채취"] = {
368874,
368875,
},
["[DNT] Periodic Drop"] = {
368888,
},
["외관 변형"] = {
368895,
},
["[DNT] Periodic Shadowbolt"] = {
368898,
},
["[DNT] On Final Boss"] = {
368902,
},
["강타 폭탄"] = {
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
["놀 매복 효과"] = {
368935,
},
["끝없는 룬의 춤 충전"] = {
368938,
},
["봉인 부수기"] = {
368944,
368945,
368946,
368947,
368949,
},
["[DNT] Pickup Area Trigger"] = {
368953,
},
["대지파괴 폭탄"] = {
368955,
},
["폭탄 노출"] = {
368961,
},
["제왕 탈것 타기"] = {
368974,
},
["탑승용 수액괴물 제왕 소환"] = {
368975,
},
["플레이어 탈것 버리기 강제"] = {
368979,
},
["정화의 불길"] = {
369022,
387867,
392670,
392673,
455334,
1299023,
1299201,
1299208,
1299228,
1299407,
1300597,
1304640,
1305302,
1320584,
},
["안두인 진척도 오라"] = {
368992,
},
["안두인 진척도 트리거"] = {
368993,
},
["제어기"] = {
368997,
368998,
370238,
372551,
372763,
372764,
373019,
373021,
1255297,
},
["아야산스 소환"] = {
369007,
},
["알루스 소환"] = {
369009,
369010,
},
["물고기 채집"] = {
369014,
},
["잔치 참여"] = {
369015,
},
["방벽 대상 - 소리만"] = {
369020,
1286064,
},
["[DNT] Splash"] = {
369021,
369023,
369024,
375860,
392952,
},
["열기 동력기관"] = {
369026,
},
["[DNT] Absorb"] = {
369030,
},
["신성한 방벽"] = {
369031,
},
["투스카르 요리"] = {
369032,
},
["부가 우두머리"] = {
369037,
},
["[TBD] Shield Removal"] = {
369040,
},
["[DNT] Ping Alluss"] = {
369047,
369126,
},
["추적하는 불꽃"] = {
369048,
369049,
369053,
},
["이글거리는 손뼉"] = {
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
["마력 파쇄"] = {
369101,
},
["Set Health (Random 40%-60%)"] = {
369109,
},
["불안정한 불씨"] = {
369198,
408447,
},
["박쥐기수 부르기"] = {
369111,
369112,
},
["[DNT] Called"] = {
369113,
},
["장식 - 대상"] = {
369127,
},
["Aura Test [DNT]"] = {
369136,
},
["Convo Starter [DNT]"] = {
373622,
},
["수수께끼의 목소리"] = {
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
["금고지기 변신"] = {
369179,
},
["디버그 깃발"] = {
369192,
},
["Dragonflight (Temp)"] = {
369195,
},
["원시술사 평행세계로 순간이동"] = {
369203,
},
["행성파괴 광선"] = {
369208,
369210,
370132,
},
["Azeroth Starter Aura (DNT)"] = {
369231,
},
["사기의 울음소리"] = {
369232,
369750,
},
["Rain - Light"] = {
369237,
},
["Generic Dismount Flyer Area Aura"] = {
369240,
},
["Broker City Intro RP Conversation [DNT]"] = {
369252,
},
["공성 석궁"] = {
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
["오염된 유물"] = {
369258,
},
["석궁 탄약 운반 중"] = {
369262,
409375,
},
["Renown Level Up"] = {
369270,
},
["놀 창 장착 강제"] = {
369274,
},
["[TEST] Summon Test Vehicle Pt. 1"] = {
369275,
},
["[TEST] Summon Test Vehicle Pt. 2"] = {
369276,
},
["각성의 정수"] = {
369302,
},
["Wicked Star"] = {
369280,
},
["[DNT] Bronze Dragon Return Home START Aura"] = {
369281,
},
["청동용 주문 U.I. 소환"] = {
369283,
},
["청동용 소환, 초기화"] = {
369284,
},
["Bronze Dragon End Aura - Return Home START Aura"] = {
369290,
},
["놀 매복 2부"] = {
369295,
},
["흑요석 그늘날개"] = {
369296,
},
["Anduin Progression Aura"] = {
369317,
369885,
},
["Summon Bronze Dragon, Reset Auras"] = {
369319,
},
["양 복제"] = {
369320,
382471,
},
["흑요석 불꽃"] = {
369332,
},
["양 구역"] = {
369333,
383172,
},
["애니메이션: 탈것 비행 애니메이션 = 달리기"] = {
369334,
},
["분열의 강타"] = {
369335,
388310,
392364,
392365,
1259111,
1259112,
1259115,
},
["시간 보안 거품"] = {
369342,
},
["대체로 얼어붙음"] = {
369343,
},
["Ping Sheep for Finish"] = {
369344,
},
["[DNT] Temporal Destabilizing Beam"] = {
369345,
383521,
},
["영혼 깨우기"] = {
369346,
},
["통 소환 및 유지"] = {
369355,
},
["통 소환 해제"] = {
369356,
},
["[DNT] Ghostly Effect"] = {
369357,
},
["착한 녀석 소환"] = {
369360,
373763,
},
["시간 당기기 완료"] = {
369361,
373315,
},
["시간 방울에서 끌어내는 중"] = {
369362,
},
["돌에 갇힘"] = {
369366,
441779,
},
["Anduin Kneel Pose [DNT]"] = {
369367,
},
["시간 방울 떠나기"] = {
369369,
},
["잔존하는 추방자의 은폐막"] = {
369380,
},
["JAG Test Spell"] = {
369384,
},
["Channel: Work With Hammer [DNT]"] = {
369391,
376714,
},
["온아라의 바람"] = {
369392,
1215021,
},
["화신 폭풍우"] = {
369394,
},
["Channel: Lava Ball (With Pool) [DNT]"] = {
369395,
},
["대지의 수호물"] = {
375273,
375276,
},
["책임의 무게"] = {
369402,
},
["보물 지도: 온아라 평야"] = {
379035,
},
["냉기계 정신집중"] = {
369405,
},
["[DNT] LOS Plane"] = {
369413,
},
["걸터앉은 사냥꾼"] = {
369414,
},
["시간 감속 수정"] = {
369436,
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
["전투 연결"] = {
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
["대지 빚어내기"] = {
369470,
369471,
},
["[DNT] Display Aura Spell - Wish Luck"] = {
369472,
},
["돌무더기의 외양"] = {
369473,
},
["[DNT] Non Display Aura Spell"] = {
369474,
},
["[DNT] Combo Spell - Kill Credit Sootscale + Talk to Nora"] = {
369475,
},
["안단테 비행 경로, 초기화"] = {
369479,
},
["Andante Taxi, Reset - No Teleport"] = {
369482,
},
["[DNT] Left Walk of Faith"] = {
369485,
},
["역 의식 단계 파열"] = {
369486,
},
["용 분해"] = {
369487,
},
["안단테 비행 경로 2부 소환"] = {
369489,
},
["안단테 비행 경로 1부 소환"] = {
369490,
},
["불의 숨결 주입"] = {
369495,
},
["칠흑의 비늘"] = {
369498,
},
["Cosmetic - Chef's Hat visual for Tuskarr"] = {
369507,
},
["등반자의 비상 낙하산"] = {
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
["몸풀기"] = {
369512,
},
["짐마차 내구도"] = {
369513,
369522,
},
["검은용 소환"] = {
369515,
369669,
385107,
},
["룬 제어"] = {
369517,
369518,
},
["용암 방어구"] = {
369523,
},
["Climber's Emergency Parachute [DNT]"] = {
369527,
},
["이전"] = {
369539,
397846,
427846,
1260312,
1260313,
},
["Energy Form"] = {
369540,
},
["[DNT] Totem Visuals"] = {
369542,
},
["마법 변형"] = {
369545,
},
["Sparring Aura: Attack1H/CombatAbility1HBig01 [DNT]"] = {
369547,
},
["요리사 모자 추가"] = {
369551,
},
["검은갈퀴 표지"] = {
369552,
369553,
369559,
},
["Sparring Aura: Attack1H [DNT]"] = {
369555,
369588,
1242739,
},
["쿠로그 그림토템 도발 장면"] = {
369556,
},
["검은갈퀴 암살자"] = {
369557,
},
["Cancel Beckon Trigger Conversation"] = {
369558,
},
["Conversation Aura: Talk/Question/Flex/Salute [DNT]"] = {
369560,
},
["폭풍분리 분화구 의식 보기"] = {
369561,
},
["CombatAbility1HBig01>CombatWound [DNT]"] = {
369562,
},
["거침없음"] = {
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
["안단테 비행 차량 2부 소환"] = {
369567,
},
["안단테 비행 차량 1부 소환"] = {
369568,
},
["안단테 비행 차량 초기화"] = {
369569,
},
["Andante Flying Vehicle, Reset - No Teleport"] = {
369570,
},
["무거운 화살"] = {
369572,
369573,
369582,
455242,
},
["투척 준비 완료"] = {
369578,
369836,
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
["방어의 보루"] = {
369597,
369601,
369603,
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
["전율 토템"] = {
369615,
369618,
369700,
382302,
382306,
},
["BVID"] = {
369616,
},
["강력한 시간 작렬"] = {
369621,
},
["Giant Temporal Mote Loot"] = {
369624,
},
["Talk>Talk (Nearest Friendly Humanoid) [DNT]"] = {
369627,
},
["부상당한 근위병"] = {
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
["튕기는 방패"] = {
369677,
},
["용암 흔적"] = {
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
["양 공포"] = {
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
["빨리감기"] = {
369720,
375521,
409039,
409040,
409837,
435474,
},
["자라의 살아있는 불꽃"] = {
369721,
},
["시간 수정 추출"] = {
369722,
},
["Read Floating Reliquary Book [DNT]"] = {
369726,
},
["드랙티르 접속"] = {
369728,
},
["드랙티르 접속: 투명화"] = {
369729,
},
["더비시안 유지"] = {
369731,
},
["Generic Ping 01"] = {
369732,
},
["더비시안 유지 정리"] = {
369734,
},
["대상 활성화 - 열기"] = {
369739,
},
["대상 활성화 - 닫기"] = {
369741,
},
["드랙티르의 각성 퀘스트 진행 포기"] = {
369744,
},
["눈 보호"] = {
369745,
370622,
},
["정지 재주입"] = {
369752,
369800,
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
["경기 종료"] = {
369768,
},
["The War Creche - Upper Floor"] = {
369772,
},
["전쟁의 노래"] = {
369780,
},
["[DNT] Laura Training Timeline"] = {
369778,
},
["흑요석 제련소"] = {
371235,
},
["흑요석 서약의 돌"] = {
370043,
378834,
},
["Ping - Boss Victims"] = {
369793,
369795,
},
["보급품 약탈"] = {
369796,
},
["정지 소모"] = {
369801,
},
["Channel: Arcane (MagReadySpellCast) [DNT]"] = {
369812,
},
["다용도 긴 그물"] = {
369816,
},
["감염된 이빨"] = {
369818,
},
["경고: 활공"] = {
369820,
},
["파편 무리 소환"] = {
369829,
},
["Reward"] = {
369830,
},
["검은용에게 운반되는 중"] = {
369832,
369833,
369837,
376334,
376335,
},
["Channel: Frost [DNT]"] = {
369834,
},
["보급품 반환"] = {
369838,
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
["불의 숨결 완료"] = {
369847,
},
["Channel: Scroll Ritual (Frost) [DNT]"] = {
369850,
},
["치유 담당을 기다리며"] = {
369851,
},
["Channel: Blizzard [DNT]"] = {
369858,
},
["짐 울리기"] = {
369859,
},
["바이킹의 습격!"] = {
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
["탈것 속도 변경: 영웅급 지상/수중 탈것"] = {
369869,
},
["Befouled Barrier Success [DNT]"] = {
369871,
},
["탈것 속도 변경: 표준 지상/수중 탈것"] = {
369872,
},
["엄니 현외 장치 운반 중"] = {
369874,
},
["Shiverweb Queen Death [DNT]"] = {
369886,
},
["[DNT] Tusk Outriggers on Ground"] = {
369888,
},
["힘의 사격"] = {
369889,
369890,
403743,
},
["가시성 1"] = {
369895,
},
["붙이는 중"] = {
369899,
369915,
},
["용암 함정"] = {
369946,
},
["[DNT] Placed Tusk Outriggers"] = {
369905,
},
["힘의 연결체"] = {
369908,
},
["길쭉한 갈퀴발톱"] = {
369909,
},
["자연의 합일"] = {
369913,
},
["[DNT] Open Dog Cage"] = {
369918,
},
["드랙티르의 각성 시작"] = {
369919,
},
["Cosmetic - Warm Hands"] = {
369922,
},
["Grungir Escapes [DNT]"] = {
369926,
},
["붕괴하는 바위"] = {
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
["수호자 창조"] = {
369948,
},
["과대 성장의 발길질"] = {
369951,
},
["Visual Cleanup"] = {
369952,
},
["[DNT] Ghostly Awakening"] = {
369955,
},
["목줄로 회수"] = {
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
["드워프의 분노"] = {
369993,
369994,
369995,
375069,
381962,
},
["경주 종료"] = {
369996,
370253,
370254,
370255,
370713,
371205,
371590,
400997,
1285882,
},
["시카르 동료"] = {
370006,
},
["경주 초기화"] = {
471915,
},
["용암 격돌"] = {
392347,
},
["알달릴의 호의"] = {
370015,
370016,
},
["라피사고스 처치"] = {
370020,
370022,
},
["[DNT] Ancestor RP Kill Credit"] = {
370029,
},
["괴성날개 독소"] = {
370035,
},
["책 더미 운반 중"] = {
370041,
1271439,
},
["라피사고스 도입부"] = {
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
["구기 종목 선수"] = {
370095,
},
["고정 장치 재배치"] = {
370103,
370107,
},
["코데시 소환"] = {
370111,
},
["코데시 유지"] = {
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
["알렉스트라자"] = {
370126,
},
["[DNT] Red Fur Backpack"] = {
370127,
},
["백골의 보호막"] = {
370136,
},
["바람의 탄막"] = {
370140,
391299,
391300,
391301,
},
["고대의 돌"] = {
370152,
},
["증기살포자 소환"] = {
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
["\"알\" 던지기"] = {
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
["바람의 파도"] = {
370198,
},
["Ping Guard"] = {
370202,
370210,
370214,
},
["[DNT] Re-Cast On Player - Screechflight Cursewive Disguise"] = {
370203,
},
["뼈 놓기"] = {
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
["물약 실패"] = {
370245,
370365,
371207,
371216,
371222,
},
["RP 장면 0001 대화"] = {
370258,
471741,
471750,
},
["Ping - Comment"] = {
370261,
375278,
},
["Kill Credit Test"] = {
370263,
371939,
},
["치유 필요"] = {
370264,
370265,
},
["Conversation Test"] = {
370266,
370671,
},
["Sindragosa Appears Cosmetic"] = {
370267,
},
["신호소"] = {
370271,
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
["괴성날개 감속"] = {
370302,
},
["붕괴하는 군대"] = {
370305,
370328,
370416,
370461,
370502,
386247,
386248,
386266,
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
["벡사고스의 우수한 훈련 주문"] = {
370321,
},
["Fire Breath Training Phase"] = {
370323,
},
["군주 바실턴의 도움"] = {
370324,
},
["벡사고스의 특급 비밀 주문"] = {
370325,
},
["멀록 춤"] = {
370327,
},
["용비늘 원정대"] = {
370340,
},
["엠버탈 도착"] = {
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
["위안의 물약"] = {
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
["도구"] = {
1215001,
},
["급속 상승"] = {
370388,
383870,
},
["Line Spacer"] = {
370392,
},
["침묵 속의 경계 재생"] = {
370393,
},
["경주 등록"] = {
370396,
372229,
386210,
386327,
},
["경주 제어기"] = {
370398,
372243,
386207,
386330,
},
["사악한 별의 보호"] = {
370400,
},
["카드가 변신"] = {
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
["속도 설정"] = {
370414,
},
["[DNT] Kill Credit: Cast a Spell"] = {
370422,
},
["아름다움"] = {
370425,
},
["개를 쓰다듬음"] = {
370428,
},
["RP 제이나 대화 말풍선"] = {
370429,
},
["엘람 애완동물 집계"] = {
370430,
},
["Collapsing Army Trigger"] = {
370432,
397578,
},
["뭐라도 말하기!"] = {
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
["충전된 고립의 약병"] = {
371385,
},
["기둥"] = {
370470,
371053,
371154,
},
["마법 자물쇠 따기"] = {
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
["발드라켄으로 통하는 차원문"] = {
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
["거품 투구"] = {
370506,
},
["가열로"] = {
370508,
},
["사벨리안"] = {
370509,
},
["비전 자물쇠 따기"] = {
370542,
370680,
370681,
},
["[DNT]Remove Lord Basilton's Aura"] = {
370549,
},
["전세역전"] = {
408783,
408784,
408787,
408795,
},
["[DNT] Side 10 - Pt 4 - Ping Wave Controller"] = {
370566,
},
["증폭된 대지"] = {
370567,
},
["살아있는 대지 수호물"] = {
370574,
},
["정령의 존재"] = {
370584,
},
["엘룬의 총애"] = {
370586,
},
["Spawn Thorny Trapper"] = {
370587,
},
["가시 덫사냥꾼 소환"] = {
370593,
370782,
371326,
},
["사살 명령"] = {
370597,
},
["[DNT] Guardians On Dummy Aura"] = {
370599,
},
["[DNT] Cancel Aura - Guardians On Dummy Aura"] = {
370600,
},
["항아리에 알 놓기"] = {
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
["원소 결속"] = {
370623,
370624,
370625,
370629,
370632,
370643,
},
["정령의 수호물"] = {
370634,
},
["졸도"] = {
370638,
370641,
400224,
400225,
410812,
410813,
},
["타오르는 낙인"] = {
370658,
370659,
373053,
422589,
},
["분노의 거울"] = {
370644,
},
["용암의 줄기"] = {
416232,
426997,
},
["[DNT] Test Spell - Positioner Documentation"] = {
370651,
},
["Magical Excavation(01) [DNT]"] = {
370655,
},
["제압 중"] = {
370656,
1259245,
},
["흙 출현"] = {
370664,
377493,
},
["힘의 물약 가마솥"] = {
371513,
371518,
371520,
},
["10.0 Alchemy Recipe Template (DNT)"] = {
370669,
},
["청소 오라"] = {
370670,
},
["궁극의 힘의 물약 가마솥"] = {
371588,
371608,
371613,
},
["푸카의 가마솥"] = {
371711,
371712,
371713,
},
["[DNT] Screechflight Sauciere Disguise"] = {
370674,
},
["강제 시작"] = {
370688,
},
["관리자"] = {
370689,
},
["여군주의 음식에 독 타기"] = {
370691,
},
["Conversation Aura: Talk/Point/Question/Yes/No/Cry/Cheer [DNT]"] = {
370693,
},
["수달 생포"] = {
370698,
},
["Question>Cry [DNT]"] = {
370699,
},
["Magical Showoff(01) [DNT]"] = {
370702,
},
["Cosmetic - SpecialUnarmed"] = {
370716,
},
["지혜의 향"] = {
371241,
},
["기세의 향"] = {
371463,
371499,
},
["열의의 향"] = {
371496,
},
["명민한 통찰"] = {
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
["톱니 일격"] = {
370742,
441294,
},
["혼합물 재활용"] = {
370748,
},
["해부 중..."] = {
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
["변함없는 강화"] = {
370772,
},
["움직이는 강화"] = {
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
["조심스럽게 들어 올리는 중"] = {
370778,
},
["Channel: Wind Missile to Target [DNT]"] = {
370779,
},
["불사조 조련사"] = {
370784,
},
["[DNT] Mirror Image Cast Visual"] = {
370786,
},
["[DNT] Hold Sack"] = {
370791,
},
["일렁이는 집중"] = {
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
["전리품 상자"] = {
370800,
370883,
},
["붙드는 힘 강화"] = {
370801,
},
["[DNT] Hold Logs"] = {
370802,
},
["여왕의 은총 재생"] = {
370805,
},
["불꽃 섬광"] = {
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
["불길의 기세"] = {
370837,
},
["수달 소환"] = {
370838,
},
["힘의 팽창"] = {
370839,
},
["동감"] = {
376138,
},
["장식 - 상자 운반"] = {
370841,
},
["마법의 지배자의 지배"] = {
370845,
},
["Dissecting Conversation [DNT]"] = {
370846,
},
["Cosmetic Death Animation (DNT) (OJF)"] = {
370847,
},
["쉬리의 수송품"] = {
370848,
},
["장식 - 기절(2초) 머리 위에 소용돌이 생기지 않음"] = {
370849,
},
["Column Collision Ejector (DNT)"] = {
370850,
},
["재료 시험용 물체 열기"] = {
370855,
},
["Mats Test Close Object"] = {
370856,
},
["Heartbeat Test For All Enemies Killed"] = {
370857,
},
["수달 소환 취소"] = {
370860,
},
["비전 포화"] = {
370861,
},
["[DNT] Gorloc Stolen Supplies - 1 box"] = {
370865,
},
["Spawn Chains [DNT]"] = {
370866,
},
["오색 빛깔"] = {
370867,
},
["RP 장면 0001 변신"] = {
370875,
},
["열쇠 소모"] = {
370884,
},
["Channel: Read Dragon Book (SitGround) [DNT]"] = {
370885,
},
["홍염의 불씨"] = {
370887,
},
["쌍둥이 수호자"] = {
370888,
370889,
},
["[DNT] Gorloc Stolen Supplies - 3 Boxes"] = {
370894,
374235,
},
["상처입은 폐"] = {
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
["조잡하게 속박된 정령 탈출"] = {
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
["하늘빛 평원으로 통하는 차원문"] = {
370975,
386387,
400477,
474465,
},
["놀 변장"] = {
370981,
371170,
371320,
},
["[DNT] Gorloc Shells - On Back"] = {
370983,
},
["용 경주 속도"] = {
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
["매디의 소총"] = {
371000,
},
["최근의 사고"] = {
433066,
},
["낚시 시작"] = {
371004,
},
["갈라지는 파편"] = {
371005,
},
["Test Nova"] = {
371012,
},
["[DNT] Summon Gnoll Scent Cloud"] = {
371014,
},
["압도적 존재감"] = {
371016,
},
["흑요석 왕좌"] = {
371026,
376397,
},
["에메랄드 꽃 주입"] = {
371027,
},
["Kill Credit + Convo Start [DNT]"] = {
371030,
},
["하늘의 공포"] = {
371032,
},
["[DNT]Sand Pile Spell Effect"] = {
371035,
},
["덩굴 잡아당기기"] = {
371037,
},
["공격성 연마"] = {
371038,
},
["덩굴 잡아당기기 완료"] = {
371040,
},
["독소 해독제"] = {
375865,
400751,
},
["얼음 거미"] = {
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
["녹소나무 2단계 퀘스트 완료"] = {
371073,
},
["뿔 인장 수집"] = {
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
["처프스나이드 자동 글라이더"] = {
371083,
},
["Spawn Muck Elemental [DNT]"] = {
371086,
},
["흑요석 성채"] = {
371094,
372607,
},
["[DNT] Harleen Taxi, Eject"] = {
371099,
},
["스튜에 알 넣기"] = {
371111,
371284,
},
["[DNT] Pesca's Protection - Summon"] = {
371117,
},
["[DNT] Forcecast Summon 1"] = {
371118,
},
["보호막 사용 가능"] = {
371126,
},
["보호막 활성화"] = {
371127,
},
["깃발 추적"] = {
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
["키린 토 소멸"] = {
371142,
},
["Whirling Updraft [DNT]"] = {
371143,
442491,
},
["투스카르 창"] = {
371144,
},
["녹소나무 2단계 퀘스트 시작"] = {
371145,
},
["Vine Aura"] = {
371153,
},
["[DNT] Summon Harleen's Taxi Down Pt. 2 - Summon Taxi"] = {
371156,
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
["미풍의 열정"] = {
371178,
},
["포글의 우정"] = {
371179,
},
["[DNT] Fogl's Friendship - Summon"] = {
371180,
},
["[DNT] Elaichi's Exaltation - Summon"] = {
371181,
},
["엘라이치의 찬미"] = {
371182,
},
["지휘관의 열기"] = {
371185,
},
["Whirling Updraft Visual [DNT]"] = {
371195,
},
["대지 기둥 소환 해제"] = {
371198,
},
["[DNT] Harpy Chef Hat - Visual"] = {
371217,
},
["재구성 발산기"] = {
372629,
},
["[DNT] Transfer"] = {
371227,
371229,
},
["격노의 여덟 다리"] = {
371230,
372497,
374406,
},
["포식자의 존재감"] = {
371238,
381901,
412583,
},
["포식자의 공포"] = {
371240,
381900,
412582,
},
["클립보드"] = {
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
["소생의 숨결"] = {
371257,
},
["Corrupting Rage (OLD DNT)"] = {
371259,
},
["전투기계 우두머리 처치"] = {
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
["씨브레이드 상품"] = {
371281,
},
["Azure Archives Force Reaction (DNT)"] = {
371288,
380484,
},
["획득 중..."] = {
371292,
},
["수리된 피조물 이름 덮어쓰기"] = {
371293,
},
["평온해진 피조물 이름 덮어쓰기"] = {
371294,
},
["톨루진 소환"] = {
371295,
371296,
},
["드라코니움 바느질 도구"] = {
371302,
},
["드라코니움 무두질용 손칼"] = {
371304,
},
["Training - Conversation Spell"] = {
371307,
},
["[DNT] Scarab Missile"] = {
371308,
},
["드라코니움 곡괭이"] = {
371309,
},
["생성자 경주 확인"] = {
371310,
},
["[DNT] Scarab Missile 3"] = {
371311,
},
["Hook Despawn (DNT)"] = {
371316,
},
["수수께끼 투기장 VO 대기시간 오라"] = {
371330,
},
["드라코니움 가죽세공 칼"] = {
371338,
},
["Training - Aura Spell"] = {
371342,
},
["드라코니움 낫"] = {
371343,
},
["드라코니움 대장장이 망치"] = {
371344,
},
["Training - Not Displayed Aura Spell"] = {
371345,
},
["Training - Kill Credit Conversation Spell"] = {
371346,
},
["방어구 쐐기"] = {
378994,
},
["드라코니움 가죽세공 도구"] = {
371360,
},
["비전 환영: 놀"] = {
371363,
392964,
},
["드라코니움 대장장이 연장통"] = {
371364,
},
["누그러진 정령"] = {
371382,
},
["[DNT] Gorloc Shells - Blowing Conch"] = {
371389,
},
["세레바이트 수리 망치"] = {
371395,
},
["Can Hook (DNT)"] = {
371397,
},
["[DNT]Lord Basilton Summon"] = {
371400,
},
["모루 앤빌리"] = {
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
["도약 방지"] = {
371418,
},
["생명을 베푸는 자의 불꽃"] = {
371426,
371445,
},
["호박 모자"] = {
371429,
},
["보루의 축복"] = {
371432,
371437,
},
["Is On Upper Level [DNT]"] = {
371434,
},
["기포에 갇힘!"] = {
371436,
374347,
},
["가쁜 호흡!"] = {
371440,
371460,
},
["쐐기벌레 별미"] = {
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
["물의 치유"] = {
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
["물의 수정 소환"] = {
371486,
},
["마비의 추위"] = {
389434,
396088,
397494,
397495,
397496,
},
["잠행술"] = {
371492,
405756,
1238098,
},
["[DNT] House of Plagues"] = {
371503,
},
["빠짐!"] = {
371505,
},
["덩굴에 휘감겨 잠긴 궤짝 소환"] = {
371506,
},
["Tracker"] = {
371508,
373807,
},
["Remove Vine Aura Stack"] = {
371516,
},
["공 투척"] = {
371517,
},
["그슬린 수호병의 칼"] = {
371522,
371523,
371530,
371531,
371532,
371533,
},
["궁극의 힘의 물약 가마솥 준비"] = {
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
["부패물 투척"] = {
371539,
},
["깜찍하고 사랑스러움!"] = {
371543,
},
["Carrying Lionfish [DNT]"] = {
371545,
},
["음료 쟁반 운반 중"] = {
371549,
386130,
1269901,
},
["흙먼지 화살"] = {
371551,
},
["건설 창: 궁극의 힘의 물약 가마솥"] = {
371554,
371607,
371612,
},
["별 잡았다!"] = {
371557,
372165,
},
["치유의 날개 구출"] = {
371568,
},
["원시의 병력"] = {
371572,
371573,
371577,
371580,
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
414536,
1301235,
},
["폭풍에 물듦"] = {
371581,
388935,
389544,
389592,
389608,
},
["공 내려치기"] = {
371586,
},
["공 내려치기 오라"] = {
371589,
},
["영혼 접촉"] = {
371592,
},
["[DNT] Summon Brena's Totem"] = {
371990,
},
["환경 폭풍"] = {
371596,
},
["Freedom Charge [DNT]"] = {
371598,
},
["덩굴 보관함 해제"] = {
371600,
},
["수수께끼 투기장 반응 트리거"] = {
371601,
},
["수수께끼 투기장 반응 트리거 - 생명력 저하"] = {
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
["전도성 표식"] = {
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
["소환 강제시전"] = {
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
["연마된 드라코시스트 무기"] = {
371647,
371649,
},
["10.0 Azure Span - Ruins of Karnthar - Quest - Dummy Aura (YGR)"] = {
371648,
},
["처형됨"] = {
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
["바나나 전달"] = {
371685,
371686,
371687,
},
["지맥 홀"] = {
371690,
371691,
},
["가방 뒤적거리기"] = {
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
["부양 주입"] = {
371704,
371705,
},
["성스러운 존재"] = {
371780,
},
["[DNT] Convo 1"] = {
371719,
},
["Hold Bucket"] = {
371721,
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
["사뿐"] = {
371741,
371820,
371821,
383088,
394854,
1223722,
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
["장창 집어들기"] = {
371748,
},
["Ping Water Collector"] = {
371750,
},
["[DNT]Watery Essence"] = {
371752,
},
["지옥 마력이 주입된 혈관"] = {
371755,
},
["정령 보호막"] = {
371756,
407287,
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
["원시 눈보라"] = {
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
["불타는 대혼란"] = {
371788,
},
["시간 역행"] = {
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
["하늘빛 평원 2장 2단계 퀘스트 시작"] = {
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
["제어 불가 제거"] = {
371870,
},
["기회를 노리는 추적자 이름 덮어쓰기"] = {
371873,
},
["교활한 주술사 이름 덮어쓰기"] = {
371874,
},
["분노한 복수"] = {
371876,
371911,
},
["Despawn summoned units [DNT]"] = {
387697,
},
["Summon Reclaimer"] = {
371895,
},
["화염결속 작렬"] = {
371896,
},
["Display [DNT]"] = {
371898,
},
["화염의 정령 속박"] = {
371899,
},
["적군 파악: 원시용"] = {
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
["음모 꾸미기"] = {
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
["소총"] = {
371950,
},
["실탄 장전 주도자"] = {
371953,
},
["[DNT] Side - Gorloc Village - Final Quest Effects"] = {
371954,
},
["돌 투사체"] = {
372802,
},
["살아있는 도화선"] = {
403561,
403562,
},
["불타는 사슬"] = {
371966,
374451,
},
["대상에게 느리게 던지기"] = {
371969,
},
["토템 강화"] = {
371980,
371997,
405313,
1300085,
1300086,
},
["[DNT] Living Bomb Failure Warning"] = {
371985,
},
["[DNT] Bomb Exclusion Aura"] = {
371994,
},
["Restriction Aura"] = {
371998,
},
["흉포한 순환"] = {
371999,
},
["The Waking Shores Aura [DNT]"] = {
372001,
},
["Dragon Isles Aura [DNT]"] = {
372002,
1251205,
},
["진정의 향"] = {
372003,
372025,
},
["꿈 실현"] = {
372006,
427327,
},
["자연 사라짐"] = {
372007,
},
["[DNT] AIcast Placing"] = {
372017,
},
["Summon Vine Locked Chest Invisible Bunny"] = {
372021,
},
["용비늘 원정대를 위한 유물"] = {
372022,
372023,
},
["좋은 냄새"] = {
372026,
},
["강철 탄막"] = {
372047,
372794,
},
["탄압의 포효"] = {
372048,
406971,
},
["Cooking sparkle smoke effect between hands [DNT]"] = {
372049,
},
["수수께끼 투기장"] = {
372050,
372069,
},
["얼음의 숨결"] = {
372051,
372228,
372230,
372765,
372830,
},
["잠긴 바위 상자 소환"] = {
372054,
},
["Rock Aura"] = {
372062,
},
["잔존하는 환영 A"] = {
372066,
},
["바위 보관함 해제"] = {
372070,
},
["Remove Rock  Aura Stack"] = {
372071,
},
["Despawn Rock Locked Chest Bunny"] = {
372072,
},
["잔존하는 환영 B"] = {
372073,
},
["잔존하는 환영 C"] = {
372075,
},
["잔존하는 환영 D"] = {
372076,
},
["원정대 임무 수락"] = {
372078,
372095,
},
["이글거리는 질주"] = {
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
["정화 웅덩이"] = {
372096,
},
["아이템 생성: 임무"] = {
372097,
},
["스톰윈드로 이동"] = {
372098,
},
["너는 별!"] = {
372099,
},
["[DNT] Kill Credit - Tracking Quest - Bolor Collar"] = {
372100,
},
["비전 실체 소환"] = {
372101,
},
["[DNT] Kill Credit - Tracking Quest - Zaya Collar"] = {
372102,
},
["임무 포기"] = {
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
["바위 과녁 활성화"] = {
372117,
},
["바위 과녁 비활성화"] = {
372118,
},
["오그리마로 이동"] = {
372131,
},
["Chieftain RP Convo Start [DNT]"] = {
372145,
},
["하늘빛 평원 2장 2단계 퀘스트 완료"] = {
372146,
},
["유린의 창"] = {
372147,
374711,
},
["Tutaqan talk about stones [DNT]"] = {
372150,
},
["정기의 합일"] = {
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
["하늘빛 평원 2장 3단계 퀘스트 시작"] = {
372164,
},
["보급품 획득"] = {
372166,
},
["[DND] Scenario Area Trigger - XXX"] = {
372168,
398037,
398038,
398039,
398040,
},
["유레카!"] = {
372169,
424603,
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
["환영 복제 소멸"] = {
372193,
},
["Oathstone (DNT)"] = {
372194,
},
["Ping - Sentry"] = {
372196,
},
["코 내려치기"] = {
372197,
},
["1. Shrine Restoration, strong blue green effects and impact [DNT]"] = {
372206,
},
["[DNT] Drakonid Wearing Half-Glasses"] = {
372207,
},
["별 2개 잡았다!"] = {
372214,
},
["흑요석 판금"] = {
372221,
},
["용뼈 도끼"] = {
372224,
372225,
},
["[DNT] Ch 4 - End Phase Aura"] = {
372227,
},
["엠버탈 소환"] = {
372231,
372232,
373473,
373478,
397637,
397659,
398669,
},
["마력의 순환"] = {
372233,
372234,
},
["바위 비활성화"] = {
372236,
},
["물고기 채집 중"] = {
372237,
},
["새끼거미 부르기"] = {
372238,
372242,
372770,
372975,
372976,
372978,
},
["Players Won - Summon Questgiver"] = {
372244,
},
["Summon Fishing Net [DNT]"] = {
372249,
},
["암살자의 몸가짐"] = {
372254,
372256,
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
["수습 요리사 모자"] = {
372259,
},
["골수 꿰뚫기"] = {
372262,
372266,
},
["모젤의 요리사 모자"] = {
372263,
},
["[DNT/Unused] Barrier Argument"] = {
372264,
},
["전투 계획서 검토"] = {
372265,
372271,
372292,
},
["골대"] = {
372267,
},
["Permanent Feign Death (Electrocuted)"] = {
372269,
},
["Dragging Tuskarr (DNT)"] = {
372277,
372278,
},
["별 내려치기"] = {
372283,
},
["[DNT] Arrived"] = {
372285,
},
["자기 복제의 정수"] = {
372294,
372321,
372324,
372325,
372327,
372421,
},
["불타는 포격"] = {
372296,
},
["성채 관찰"] = {
372300,
},
["[DNT]Kill Credit"] = {
372304,
},
["득점!"] = {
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
["전쟁의 포화"] = {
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
["저격용 총"] = {
372352,
},
["연습 중"] = {
372353,
},
["용 비행 경로 정상으로"] = {
372356,
382961,
},
["자라나는 불씨"] = {
372360,
},
["바위 덩어리"] = {
372361,
},
["Cosmetic Aura: Periodic Decay Missiles Create Puddles [DNT]"] = {
372367,
},
["방패 파괴자"] = {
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
["용 비행 경로 지상으로"] = {
372388,
},
["[DNT] Soak Training"] = {
372396,
},
["토너먼트 깃발"] = {
401182,
401184,
},
["신속한 후퇴"] = {
401025,
},
["대규모 분해"] = {
372415,
411348,
411355,
},
["소진된 정수"] = {
372422,
},
["제라와 동행"] = {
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
["절대 영점"] = {
372456,
375450,
377233,
377237,
387838,
387880,
387928,
},
["주입된 용암"] = {
372472,
},
["Channel: Play Harp (Nightborne Female) [DNT]"] = {
372465,
},
["매그스 소환"] = {
372467,
372468,
},
["진홍빛 적응"] = {
372469,
372470,
},
["Channel: Look at Map [DNT]"] = {
372471,
},
["[DNT] Time Pull Complete - East"] = {
372475,
},
["시간 불안정화 광선"] = {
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
["방금 생성됨"] = {
372482,
},
["Kill Credit: Dissect Soggymaw [DNT]"] = {
372483,
},
["[DNT] RP Kill Credit"] = {
372493,
456907,
},
["주입된 냉기"] = {
372496,
},
["Channel: Look Through Spyglass (Nightborne Male) [DNT]"] = {
372498,
},
["청동색 수정 운반 중"] = {
372500,
},
["용 수정 내려놓기 투사체 - 시아제라텔"] = {
372504,
},
["우르속의 격노"] = {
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
["화살표"] = {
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
},
["제라 소환"] = {
372518,
},
["제라 소환 해제"] = {
372520,
372521,
},
["시간의 군주"] = {
372527,
},
["흉측한 웃음"] = {
372529,
},
["루비 창"] = {
373203,
},
["Dragonflight Scaling Aura"] = {
372534,
},
["[DNT] Sonava's Conversation Restarter"] = {
372537,
},
["얼어붙는 정점"] = {
395372,
},
["Summon Bronze Temple Crystal - Zera"] = {
372541,
},
["그을리는 포화"] = {
373084,
373089,
},
["Dragon Crystal Dropoff Missile - Andantenormu"] = {
372547,
},
["피에 목마른 포효"] = {
372553,
},
["맹독 덫"] = {
372558,
372562,
432152,
432153,
448543,
},
["구속의 창"] = {
372561,
372583,
372605,
373540,
373541,
383774,
395540,
},
["대범한 매복"] = {
372566,
372570,
},
["[DNT] 라토스 감전"] = {
372569,
},
["정기 주입 로켓 보호모"] = {
372576,
},
["점술 지식"] = {
372578,
},
["리네아의 폭풍방패"] = {
372579,
},
["고대의 연구"] = {
372580,
373662,
},
["투스카르 창 일격"] = {
372582,
},
["잊힌 의식"] = {
372584,
},
["원시술사 평행세계 생존자 장비"] = {
372586,
},
["Teleport Underwater (DNT)"] = {
372588,
},
["뜻밖의 각성"] = {
372603,
},
["날아오르는 용"] = {
372604,
},
["용의 휴식"] = {
372606,
395116,
},
["전방 쇄도"] = {
372608,
376743,
386449,
1227914,
},
["하늘 상승"] = {
372610,
376744,
386451,
1227916,
},
["정지 일깨우기"] = {
372613,
},
["트램펄린 시간은 지이그음"] = {
372614,
},
["취약한 육신"] = {
372618,
},
["쉽게 방해받음"] = {
372620,
373808,
},
["공명하는 보주"] = {
382071,
},
["혼돈의 정수"] = {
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
["차원문 마력 1 부여"] = {
372645,
},
["고대의 차원문 가동"] = {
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
["미끼 충전"] = {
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
["자라딘 화살투척병"] = {
372670,
},
["[DNT] Phase Out"] = {
372675,
397545,
},
["[DNT] Plains Hunting Party"] = {
372679,
},
["카드가 장면"] = {
372681,
},
["원시의 주입물"] = {
372693,
},
["굴착 폭발"] = {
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
["고대의 발전기"] = {
372716,
},
["Dragonscale Basecamp Waygate Recharging [DND]"] = {
372721,
},
["지점 5 차원문 충전 중"] = {
372722,
},
["지점 6 차원문 충전 중"] = {
372723,
},
["Unlearn Reset Cooldown [DND]"] = {
372724,
},
["서리숨결"] = {
372727,
},
["Channel: Carry Crate (Reliquary 01) [DNT]"] = {
372729,
},
["Toxic Phial Tracking Aura (DNT)"] = {
372734,
},
["영구 동토층"] = {
372739,
421173,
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
["얼음의 보호막"] = {
1292220,
},
["고기 파괴"] = {
372745,
},
["공중 포격 대상"] = {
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
["정렬 중"] = {
372769,
377620,
377636,
440749,
440753,
440755,
440756,
1232100,
1232101,
1232102,
1232132,
},
["용기수 기력"] = {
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
["다크문 카드 한 벌: 이세라"] = {
372780,
372786,
},
["장착한 아이템 애완동물 추적기"] = {
372785,
},
["공명하는 음반"] = {
372788,
},
["Uktulut Backwater - Force Reaction 1 [DNT]"] = {
372790,
},
["Knockback Big [DNT]"] = {
372792,
},
["하늘 정리"] = {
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
["이프코 운반 중"] = {
372806,
},
["먹이 주기 취소"] = {
372807,
386567,
386718,
},
["싸늘한 파편"] = {
372808,
},
["Drop Ipko [DNT]"] = {
372813,
},
["이프코 내려놓음"] = {
372816,
},
["맹독새싹 독"] = {
372823,
},
["진흙 방벽"] = {
372828,
},
["원기의 혼합물"] = {
372829,
},
["Ipko Not Returned [DNT]"] = {
372833,
},
["건축학적 안정화"] = {
372841,
},
["서리숨결 거미"] = {
372842,
372843,
373336,
},
["화들짝"] = {
372849,
469903,
},
["냉기폭풍"] = {
1311543,
1312761,
},
["안토니다스 야영지 장면 떠나기"] = {
372852,
},
["이글거리는 강타"] = {
372858,
372859,
},
["화염결속의 의식"] = {
372864,
372865,
},
["하늘빛 수정 충전"] = {
372866,
},
["Fleeing! [DNT]"] = {
372890,
372942,
},
["Wingrest Embassy Waygate Recharging [DND]"] = {
372903,
},
["루비 친화"] = {
372904,
},
["Emerald Gardens Waygate Recharging [DND]"] = {
372905,
},
["담쟁이가죽 외곽 차원문 충전 중"] = {
372906,
},
["Torghast Template [DNT]"] = {
372907,
},
["루비 친화 x2"] = {
372909,
},
["루비 친화 x3"] = {
372910,
},
["에메랄드 친화"] = {
372911,
},
["에메랄드 친화 x2"] = {
372912,
},
["에메랄드 친화 x3"] = {
372913,
},
["하늘빛 친화"] = {
372914,
},
["하늘빛 친화 x2"] = {
372915,
},
["하늘빛 친화 x3"] = {
372916,
},
["흑요석 친화"] = {
372917,
},
["흑요석 친화 x2"] = {
372918,
},
["흑요석 친화 x3"] = {
372919,
},
["청동색 친화"] = {
372920,
},
["청동색 친화 x2"] = {
372921,
},
["청동색 친화 x3"] = {
372922,
},
["온화한 존속"] = {
372923,
},
["지혜의 유산"] = {
372929,
404408,
},
["(Cosmetic) Blacksmithing"] = {
372930,
372931,
},
["지식의 유산"] = {
372932,
},
["힘의 유산"] = {
372933,
},
["지점 7 차원문 충전 중"] = {
372934,
},
["닳은 아다만타이트 비늘"] = {
372935,
},
["살아 움직이는 숯"] = {
372936,
372937,
},
["갈퀴발톱에 긁힌 아이기스"] = {
372938,
},
["고동치는 알껍데기"] = {
372939,
},
["병에 담긴 포효"] = {
372940,
373020,
},
["길들지 않은 포악함"] = {
372943,
},
["활기 회복"] = {
1266740,
1266743,
},
["충만한 세포막"] = {
372946,
},
["가공할 송곳니"] = {
372948,
},
["이글거리는 석탄"] = {
372950,
},
["시간 방울 광선"] = {
372952,
373314,
},
["가차 없는 성장"] = {
372953,
},
["타오르는 도가니"] = {
372954,
372956,
},
["오래된 서약의 돌"] = {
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
["[DNT]Lord Basilton Summon in Hay"] = {
372987,
},
["Falling Debris Arcane Area [DNS]"] = {
372992,
},
["날쌘 유령 비룡"] = {
372995,
},
["Chieftain Takes Ipko [DNT]"] = {
373000,
},
["Abandon Ipko [DNT]"] = {
373001,
},
["유령 새싹"] = {
373005,
373008,
},
["End RTC: Proto-Dragon Arrival [DNT]"] = {
373006,
},
["Start RTC: Proto-Dragon Arrival [DNT]"] = {
373007,
},
["큰나무 언덕 장면 떠나기"] = {
373009,
},
["Elemental Attack [DNT]"] = {
373012,
407716,
},
["[DNT] Release the Hounds Kill Credit Collars"] = {
373013,
},
["낚시 전초기지 장면 떠나기"] = {
373014,
},
["꿈 속"] = {
373030,
421216,
427287,
429721,
},
["진흙 세례"] = {
373034,
},
["새끼용 깨우기"] = {
374754,
375490,
385632,
1305839,
},
["알렉스트라자 변신"] = {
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
["밑으로 밧줄 차기"] = {
373064,
},
["밧줄 소환 해제"] = {
373070,
},
["Summon Scavengers [DNT]"] = {
373073,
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
["용군단 프롤로그 울다만 퀘스트 시작"] = {
373083,
},
["변화하는 충성심"] = {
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
["현상금: 치명타 및 극대화"] = {
373108,
},
["[DNT]Fire Elemental Steam Effect"] = {
373109,
},
["채석장 갈퀴발톱"] = {
373111,
},
["현상금: 가속"] = {
373113,
},
["현상금: 특화"] = {
373116,
},
["RADDERER 이벤트"] = {
373120,
},
["현상금: 유연성"] = {
373121,
},
["[DNT]Fire Elemental Beam Cosmetic"] = {
373126,
},
["칠흑의 비늘 간청"] = {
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
["Cosmetic Transform: Titan Watcher Maiden [DNT]"] = {
373165,
},
["Released (DNT)"] = {
373174,
383680,
},
["산도브렌 구출 대화"] = {
373182,
},
["[DNT] 라토스 희생"] = {
373186,
},
["[DNT] Activate Cage One"] = {
373205,
},
["규칙 1"] = {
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
["퍼지는 분노"] = {
373213,
},
["규칙 2"] = {
373214,
},
["[DNT] Tell Gnoll to go Aggro"] = {
373215,
},
["[DNT] Crystals Empower Player Staff"] = {
373216,
},
["핏빛 가르침"] = {
373218,
},
["[DNT] Activate Cage Two"] = {
373219,
},
["[DNT] Crystals Empower Player Staff - Bunny React"] = {
373220,
},
["악담"] = {
453087,
},
["잿불 사냥개 소환 1"] = {
373222,
373224,
},
["[DNT] Gnoll says Probably"] = {
373225,
},
["Alvi Cave Approach Trigger - Nori Poisoned"] = {
373237,
},
["규칙 3"] = {
373238,
},
["규칙 4"] = {
373240,
},
["규칙 5"] = {
373241,
},
["규칙 6"] = {
373242,
},
["규칙 7"] = {
373243,
},
["질문의 답변"] = {
373244,
},
["이터누스 거품에 빛줄기"] = {
373252,
373254,
},
["시간의 수정 소진"] = {
373261,
},
["운명의 잠재력"] = {
374653,
374654,
},
["운명의 숙명"] = {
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
["방벽 소환"] = {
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
["성장 무효화"] = {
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
["시선 고정 잠금"] = {
373321,
},
["[DNT] Q04 - Abandon Event"] = {
373322,
},
["녹아내린 파열"] = {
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
["성장 무효화 버전 2"] = {
373354,
},
["뿌리 당기기"] = {
373356,
373365,
373402,
454568,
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
["RADDERER 파괴"] = {
373367,
},
["[DNT]Air Elemental Spawn on Sand Piles"] = {
373368,
},
["[DNT]Trigger Bloodfeaster Spawn"] = {
373369,
},
["낙하하는 죽음 (기절, 추적 불가, 면역)"] = {
373374,
},
["원시의 길"] = {
373378,
},
["위상의 거짓말"] = {
373379,
},
["현신의 선물"] = {
373382,
},
["카르쿠트의 등불"] = {
373385,
},
["흰 서리의 힘"] = {
373389,
},
["Disoriented [Unused/DNT/Not WAI]"] = {
373390,
},
["KCtP: Totem Placed [DNT]"] = {
373393,
},
["우두머리 4 처치"] = {
373396,
},
["시간 흡수"] = {
373401,
419087,
},
["비단실 폭발"] = {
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
["폭포 소금쟁이호 소환"] = {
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
["폭포 소금쟁이호 소환 초기화"] = {
373421,
},
["Dragonriding: AdvFlyRoll (+AdvFlyRollEnd) [DNT]"] = {
373422,
},
["Tutaqan confirm ritual start [DNT]"] = {
373423,
},
["속박의 창"] = {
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
["[DNT] Ruriq Ride Boat"] = {
373430,
},
["Can Have Guardian at Fishing Outpost [DNT]"] = {
373431,
},
["Ipko lantern removed [DNT]"] = {
373432,
},
["소환 유지: 노루크"] = {
373434,
},
["노루크 소환"] = {
373436,
},
["Kirin Tor Mail Boxes Aura Cosmetic (DND)"] = {
373437,
},
["루리크 소환"] = {
373439,
373440,
},
["Hit By Mail [DNT]"] = {
373443,
384039,
},
["우편 던지기"] = {
373444,
1285576,
},
["정기의 수호"] = {
373448,
381650,
},
["Kill Credit: Ipko ritual [DNT]"] = {
373449,
},
["소생의 축복"] = {
373455,
},
["DNT] RIVER RAPIDS RIDE VFX: Water Splash"] = {
373459,
},
["원시 지원군 소환"] = {
373460,
},
["분리된 암살자 생성"] = {
373461,
},
["Summon Edress"] = {
373472,
},
["기록관 에드레스 소환"] = {
373476,
},
["(DNT) RIVER RAPIDS RIDE: Override Spells"] = {
373480,
},
["풍요의 맹공"] = {
373485,
373486,
},
["우편 배달 중!"] = {
373488,
},
["내게 기염!"] = {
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
["청지기 셀리스트라 신호"] = {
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
["메카곤으로 통하는 차원문"] = {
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
["영원히 타오르는 불의 씨앗"] = {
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
["살아 움직이는 금고지기"] = {
373530,
373533,
373536,
},
["살아 움직이는 수호병"] = {
373531,
},
["Spawn Hunting Tracking Area Trigger"] = {
373534,
},
["차원문 청동 광선"] = {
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
["빙하의 기둥"] = {
384972,
384976,
},
["센드락스의 입장"] = {
373579,
},
["Maintain Summon: Sendrax [DNT]"] = {
373580,
},
["용족 환영 소환"] = {
373582,
373658,
},
["Tutaqan responds to help [DNT]"] = {
373584,
},
["섬의 바람"] = {
373586,
373596,
378392,
},
["주둔지 인장 획득"] = {
373588,
},
["[DNT] Temporal Mote - Cosmetic"] = {
373590,
},
["[DNT] Temporal Mote Drained"] = {
373594,
},
["메마른 전염"] = {
373595,
382798,
396303,
},
["DNT] RIVER RAPIDS RIDE VFX: Water Splash BIG"] = {
373598,
},
["해안덥썩이 소환"] = {
373599,
},
["작업 완료"] = {
373601,
},
["잿더미파편 결정체"] = {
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
["텃세하는 오투크"] = {
373615,
373616,
},
["찌르기!"] = {
373617,
},
["살아 움직이는 잿덩어리"] = {
373619,
},
["[DNT] Ping Dryad"] = {
373620,
},
["극단적인 알 관리"] = {
373623,
},
["[DNT] Destroy Seeds"] = {
373626,
373673,
},
["[DNT] Seed Credit"] = {
373627,
},
["손칼 찌르기"] = {
373632,
373789,
373792,
},
["필사의 단검"] = {
373633,
},
["자라딘 용암 투척병"] = {
373635,
},
["[DNT] Area Damage"] = {
373639,
},
["[DNT] Allied Murloc - Parachute Down"] = {
373640,
},
["온순한 오투크"] = {
373641,
373642,
},
["원시 용암 도관"] = {
373643,
376703,
},
["순종적인 오투크"] = {
373644,
373645,
},
["Summon Tracks Periodic Aura"] = {
373648,
},
["발자국 소환"] = {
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
["모든 발자국 소환 해제"] = {
373657,
},
["안면 사냥 대상"] = {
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
["안토니다스 야영지 순간이동"] = {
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
["날아감!"] = {
373690,
},
["[DNT]9.2.5 Season 4 - Boss Tracking Aura"] = {
373701,
},
["Murloc You - 2"] = {
373706,
373708,
},
["멀록 변신"] = {
373707,
373709,
388780,
413808,
},
["Calling the Hunting Party - Quest Launch [DNT]"] = {
373711,
},
["사냥 준비 완료"] = {
373712,
373987,
},
["웅웅거리는 정동석"] = {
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
["내 멀록 수호자 취소"] = {
373723,
},
["리치 용의 저주 징표"] = {
373726,
373728,
373730,
},
["[DNT] Sefin - Murloc Cosmetic"] = {
373731,
},
["용의 강타"] = {
373733,
373735,
},
["동료 덮어쓰기"] = {
373736,
},
["Spear Impact [DND]"] = {
373738,
},
["Channel: Decay Missiles (DNT)"] = {
373741,
373743,
},
["흉포한 새끼용"] = {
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
["공허 시험용"] = {
373764,
400885,
},
["깔끔"] = {
373765,
},
["시간 방울"] = {
373773,
},
["시간 안정화"] = {
373775,
443010,
443096,
1241269,
},
["Carrying Dolphin [DNT]"] = {
373776,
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
["용 비행 경로 전장으로"] = {
373788,
},
["손칼 사용 가능!"] = {
373790,
},
["Common Handle [DND]"] = {
373791,
},
["Don't Shoot Me [DNT]"] = {
373794,
},
["자취 찾기 소환"] = {
373795,
},
["장면 재생: 얼라이언스 회의"] = {
373796,
},
["장면 재생: 호드 회의"] = {
373797,
},
["추적기 2"] = {
373806,
},
["안내자"] = {
373815,
},
["Lure Summon Area Trigger"] = {
373816,
},
["방해받은 작업"] = {
373819,
385102,
},
["[DNT] Murloc You (H) - Idle Summon"] = {
373821,
},
["천상의 격자"] = {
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
["골록 해안 현장 실험 장면"] = {
373837,
},
["Create Fire Pylon Area Trigger [DNT]"] = {
373838,
},
["Summon Familiar Point 1"] = {
373839,
},
["천상의 환영"] = {
373840,
},
["Summon Naleidea's Familiar Aura"] = {
373842,
},
["Create Large Scenario Kill Credit Area Trigger"] = {
373843,
},
["티르의 부담"] = {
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
["시간 충전"] = {
373866,
374309,
386355,
1237978,
},
["[DNT] Boss Health"] = {
373867,
},
["티르의 심판 떨어뜨리기"] = {
373871,
},
["티르의 경계"] = {
373874,
373900,
374225,
},
["Cosmetic - Chains (Base -> Chest, Thinner, Straight)"] = {
373875,
},
["티르의 심판"] = {
373876,
373885,
374223,
},
["멀록의 던지기"] = {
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
["[DNT] Ping Scaleguard"] = {
373901,
},
["천공의 환영"] = {
373903,
},
["얼어붙은 길"] = {
373904,
},
["[DNT] Finduin's Armor"] = {
373911,
},
["[DNT] Gillvanas Shoots Bow - Missile"] = {
373916,
415632,
},
["확산하는 한기"] = {
373930,
},
["맹렬한 냉기"] = {
373931,
373934,
},
["티르의 축복"] = {
374085,
382573,
382578,
},
["매복 1 처치 점수"] = {
373938,
},
["부패 파열"] = {
373940,
},
["부패파열 토템"] = {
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
["도롱뇽 생성"] = {
373954,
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
["쇠약해지는 힘"] = {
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
["폭풍이 깃든 브루팔론"] = {
373967,
},
["필사의 단검 찌르기"] = {
373978,
},
["선조의 은총 부적"] = {
373979,
},
["현상금 지급"] = {
373983,
373984,
},
["보조 장비 손칼"] = {
373986,
},
["용 견본 변신"] = {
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
["사벨리안 변신"] = {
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
["신록의 폭발"] = {
391198,
},
["이글거리는 살육"] = {
374024,
376972,
376973,
392149,
},
["[DNT] Spawn Proto Whelp"] = {
374027,
},
["KCtP: Items Investigated [DNT]"] = {
374028,
},
["화염 마력"] = {
374031,
},
["대지의 기운"] = {
374033,
397198,
397199,
},
["유성 도끼"] = {
374036,
374038,
374039,
374041,
375214,
},
["노즈도르무 변신"] = {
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
["안면 사냥 점수"] = {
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
["고돌로토의 바람"] = {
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
["타사리안의 힘"] = {
374111,
},
["테라무스 변신"] = {
374115,
374116,
374120,
374121,
},
["[DNT] Accept RP"] = {
374119,
374529,
},
["Channel: Inspect Artifact (Dragon Tablet) [DNT]"] = {
374127,
},
["Channel: Hold Compass + TalkQuestion (Reliquary) [DNT]"] = {
374128,
},
["티르의 경계 떨어뜨리기"] = {
374130,
},
["티르의 부담 떨어뜨리기"] = {
374131,
},
["파괴의 의지"] = {
374134,
387464,
},
["경계하는 감시자"] = {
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
["주입된 알 운반 중"] = {
374160,
},
["지맥 새싹"] = {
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
["바위 난사"] = {
374175,
},
["Drop Infused Egg [DNT]"] = {
374177,
},
["머리 위 냄비"] = {
374190,
},
["Fishing (Tuskarr Pole + Highmountain Bobber) [DNT]"] = {
374191,
},
["주입된 알 떨어뜨림"] = {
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
["아옳옳 불길"] = {
374222,
387886,
},
["[DNT] Build boat  Kill Credit"] = {
374226,
},
["[DND] Create Area Trigger - Freezing Rain"] = {
374230,
},
["불꽃석"] = {
374232,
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
["투명 상태 취소 날레디아 1"] = {
374253,
},
["게임 이벤트 보내기"] = {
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
["부정한 결속"] = {
374261,
},
["부정의 기세"] = {
374265,
},
["타락의 황금"] = {
374270,
},
["DNT] Hazard Tornado Wind Burst"] = {
374276,
},
["죽음의 일격 연마"] = {
374277,
},
["투명 상태 취소 날레디아 2"] = {
374280,
},
["투명 상태 취소 날레디아 3"] = {
374281,
},
["[DNT] Ping Ward Bunny"] = {
374282,
},
["[DNT] Create Ward (Quest)"] = {
374285,
},
["제작: 정화된 부패"] = {
374287,
},
["정화된 부패"] = {
374288,
374291,
},
["화상!"] = {
374294,
},
["[DNT] Time Restored"] = {
374296,
},
["[DNT] Time Punch"] = {
374297,
},
["Conversation Starter"] = {
374298,
374415,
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
["비늘신도의 시야"] = {
374318,
},
["Channel: Hold Blacksmith Hammer [DNT]"] = {
374319,
},
["공격 준비"] = {
374326,
1236342,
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
["Consortium Scene Credit [DNT]"] = {
374336,
},
["용암엄니 기력 충전"] = {
374338,
},
["Summon Bubbled Duckling [DNT]"] = {
374340,
374344,
},
["위압"] = {
374346,
},
["Flaming Missile [DNT]"] = {
374351,
},
["Bank Scene Credit [DNT]"] = {
374353,
},
["고열 휘두르기"] = {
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
["Trigger Earth Mound - Boulder"] = {
374369,
},
["Hazard Whirling Updraft Visual [DNT]"] = {
374374,
},
["바람 돌풍"] = {
374378,
},
["정령의 유대"] = {
374379,
374380,
},
["동화 작용"] = {
374383,
1300618,
1300686,
1300698,
},
["심판날"] = {
375054,
},
["정기의 땅 울리기"] = {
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
["마른 하늘에 양!"] = {
374402,
384017,
},
["비전 도약"] = {
374403,
460312,
460322,
460323,
1286675,
},
["Trigger Earth Mound - Launch Salvo"] = {
374409,
},
["용암 촉수"] = {
374410,
},
["바위 타격 범위 표시"] = {
374411,
},
["서리석 금고 수락"] = {
374413,
390962,
391016,
},
["[DNT] Ping Hourglass"] = {
374416,
},
["바위!"] = {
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
["원시 돌의 보주 시험"] = {
374524,
},
["분출된 땅"] = {
374471,
},
["생명의 어머니의 우상"] = {
376837,
},
["마법의 지배자의 우상"] = {
376836,
},
["꿈꾸는 자의 우상"] = {
376835,
},
["대지의 수호자의 우상"] = {
376666,
},
["고리결속 모래시계"] = {
376308,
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
["[DNT] Channel the Earth Key Cancel"] = {
374527,
},
["Permanent Feign Death (No Anim, Stun, Untrackable)"] = {
374552,
},
["[DNT] Cancel All Channeled Spells"] = {
374560,
},
["폭발의 낙인"] = {
374567,
},
["룬 특화"] = {
374574,
374585,
},
["Spell Effect - Thunderstorm - Cosmetic"] = {
374576,
},
["교묘한 날갯짓"] = {
374578,
},
["Small Fire Area - Cosmetic"] = {
374580,
},
["제련소의 힘"] = {
374586,
374594,
374634,
374635,
374714,
374723,
},
["힘껏 잡아당기기"] = {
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
["Channel: Fire Pillar (Small) [DNT]"] = {
374611,
421221,
},
["폭풍의 도래"] = {
374621,
374622,
},
["[DNT] Channel"] = {
374626,
1317998,
},
["용의 섬 보석 추출"] = {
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
["화염 변신"] = {
374645,
},
["얼음 변신"] = {
374646,
},
["대지 변신"] = {
374648,
},
["폭풍 변신"] = {
374649,
},
["초소형 가시 세례"] = {
374650,
},
["붉은용군단의 수집품"] = {
374660,
},
["청동용군단의 수집품"] = {
374661,
},
["녹색용군단의 수집품"] = {
374662,
},
["푸른용군단의 수집품"] = {
374663,
},
["Summon Familiar Point 1 Q4"] = {
374664,
},
["검은용군단의 수집품"] = {
374666,
},
["강풍 파멸"] = {
374667,
381915,
381918,
},
["[DNT] Add to Scenario"] = {
374668,
},
["벌 방생!"] = {
374670,
374671,
},
["Near the Lake [DNT]"] = {
374672,
},
["불 충전"] = {
374673,
403670,
406716,
},
["조리그 창 목격"] = {
374676,
},
["Cancel Bee Release Aura [DNT]"] = {
374677,
},
["궁극의 선택"] = {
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
["지진 파열"] = {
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
["서리석 금고 진행"] = {
374688,
},
["서리석 금고 포기"] = {
374690,
},
["그늘진 성역에서 고대의 가지 비행 경로"] = {
374692,
},
["고대의 가지에서 그늘진 성역 비행 경로"] = {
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
["아로누스 타기"] = {
374701,
},
["아로누스 타기 취소"] = {
374702,
},
["Nope! [DNT]"] = {
374703,
},
["불타는 집중"] = {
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
["심장 강타 연마"] = {
374717,
},
["흡수의 땅 울리기"] = {
374720,
374727,
374729,
},
["철혈 요새"] = {
374721,
},
["On Abandon Cleanup [DNT]"] = {
374725,
},
["질주 차단"] = {
374726,
},
["RTC: 용의 뿔피리 불기"] = {
374728,
},
["폭풍포식자의 축복"] = {
374730,
},
["섬멸 거미줄"] = {
374732,
},
["넓은 그물 떨어뜨리기"] = {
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
["폭풍 하수인 마력 충전"] = {
374780,
},
["얼음 하수인 마력 충전"] = {
374781,
},
["대지 하수인 마력 충전"] = {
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
["사냥 추가 목표 허용"] = {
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
["날 공격하세요!"] = {
374805,
},
["[DNT] Start Gleamlet Story"] = {
374807,
},
["[DNT] Start Gleamfisher Story"] = {
374808,
},
["[DNT] Kill Credit - Locus Found"] = {
374815,
},
["바람 폭격"] = {
374824,
374829,
374831,
},
["Vaeros Carrying Whelp [DNT]"] = {
374830,
},
["지질탐색기 오작동"] = {
374833,
},
["[DNT] Send Conditioned Event"] = {
374834,
392373,
392379,
},
["길들인 시체매 소환"] = {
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
["플레이어 초기화"] = {
374866,
},
["Ride with Gerithus Cover Spell [DNT]"] = {
374867,
385319,
},
["게리투스 차량 소환"] = {
374869,
385318,
},
["비버 댐 제어기 강제 시전"] = {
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
["비버 투사체"] = {
374882,
},
["메리스라 차량 소환"] = {
374891,
},
["사잇단계 01"] = {
374897,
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
["작살 당기기"] = {
374924,
1263604,
},
["작살 밧줄 길이"] = {
374928,
1263677,
},
["이글거리는 화신"] = {
374929,
374930,
374931,
},
["이글거리는 화신 제외"] = {
374932,
},
["얼어붙은 화신"] = {
374933,
374934,
374935,
},
["얼어붙은 화신 제외"] = {
374936,
},
["지각의 화신"] = {
374937,
374938,
374939,
},
["지각의 화신 제외"] = {
374940,
},
["천둥의 화신"] = {
374941,
374942,
374943,
},
["천둥의 화신 제외"] = {
374944,
},
["원시의 과실"] = {
374945,
395009,
},
["사잇단계 하수인 정리"] = {
374946,
374947,
},
["중앙으로 이동"] = {
374948,
423676,
1227640,
1227963,
},
["사잇단계 02"] = {
374949,
},
["[DNT] Summon Scaleguard"] = {
374950,
397745,
},
["생선의 저항"] = {
374952,
},
["Egg Wagon Encounter 01 Completed [DNT]"] = {
374955,
},
["Egg Wagon Encounter 02 Completed [DNT]"] = {
374956,
},
["사벨리안의 보호막"] = {
374958,
},
["프리즘 투영"] = {
374959,
},
["Channel: Wind to Target (Orb) [DNT]"] = {
374960,
},
["[DNT] Dummy Dest Select"] = {
374964,
408076,
},
["Channel: Wind Orb Move to Target [DNT]"] = {
374965,
},
["생선 화살 발사"] = {
374967,
386349,
},
["가열로 폭풍"] = {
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
["청동 시간자물쇠"] = {
375012,
},
["타기 완료"] = {
374991,
},
["[DNT] Q2ABC Accept Conversation"] = {
374992,
},
["제련소의 분노"] = {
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
["용 출현!"] = {
375007,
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
["번개의 길"] = {
375016,
375018,
375020,
379050,
},
["지진 주먹"] = {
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
["쿠로그 공격"] = {
375032,
},
["수레 호위"] = {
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
["End Event [DNT]"] = {
375062,
392062,
},
["용암 투척"] = {
375064,
375068,
384250,
},
["Tuskarr Carry Wood [DNT]"] = {
375070,
},
["[DNT]Water Elemental Beam"] = {
375073,
},
["켄타우로스 사냥 진행 작음"] = {
375077,
},
["금고 방벽 열쇠"] = {
375078,
},
["휘몰아치는 격노"] = {
375079,
375080,
},
["[DNT]Water Elemental Area Trigger Visuals"] = {
375081,
},
["새끼거미"] = {
375083,
452226,
},
["이기"] = {
408961,
},
["Cosmetic - Love - Mini Heart"] = {
375093,
1304236,
},
["힘줄 찢기"] = {
375094,
},
["뼈다지 석궁"] = {
375102,
},
["선구자의 가죽 장화"] = {
375103,
},
["선구자의 가죽 손목보호구"] = {
375104,
},
["선구자의 가죽 튜닉"] = {
375105,
},
["개척자의 비늘 장화"] = {
375106,
},
["개척자의 비늘 팔보호구"] = {
375107,
},
["개척자의 비늘 조끼"] = {
375108,
},
["생명결속 가슴보호구"] = {
375109,
},
["생명결속 장화"] = {
375110,
},
["생명결속 장갑"] = {
375111,
},
["생명결속 모자"] = {
375112,
},
["생명결속 긴바지"] = {
375113,
},
["생명결속 어깨덧대"] = {
375114,
},
["생명결속 허리띠"] = {
375115,
},
["생명결속 손목띠"] = {
375116,
},
["불길에 물든 쇠사슬갑옷"] = {
375117,
},
["불길에 물든 발보호대"] = {
375118,
},
["불길에 물든 손보호대"] = {
375119,
},
["불길에 물든 보호모"] = {
375120,
},
["불길에 물든 다리보호대"] = {
375121,
},
["불길에 물든 어깨덮개"] = {
375122,
},
["불길에 물든 사슬"] = {
375123,
},
["불길에 물든 소매장식"] = {
375124,
},
["용 사냥꾼의 활"] = {
375125,
},
["송곳니 장식"] = {
375159,
},
["독소 중독 방어구 도구"] = {
375160,
},
["강화된 방어구 강화도구"] = {
375164,
},
["가죽 결속 북"] = {
375168,
409557,
},
["바위껍질 가죽"] = {
375173,
},
["수렁진창 가죽"] = {
375174,
},
["대지광채 비늘"] = {
375178,
},
["얼음이빨 비늘"] = {
375179,
},
["꽃바구니"] = {
375181,
},
["내구성 좋은 배낭"] = {
375182,
},
["무두장이의 모자"] = {
375183,
1237569,
},
["보석세공인의 덮개"] = {
375184,
},
["보호용 장갑"] = {
375185,
},
["견고한 작업복"] = {
375186,
},
["대장기술 앞치마"] = {
375187,
},
["연금술사의 모자"] = {
375188,
444105,
},
["현란한 수도두건"] = {
375197,
},
["마름부패 고서"] = {
375199,
},
["갈퀴발톱 찢기"] = {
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
382806,
},
["용암 투척 보호"] = {
375210,
},
["날카로운 괴성"] = {
375216,
},
["[DNT]Water Walk Draenor Water Elementals"] = {
375217,
},
["노쿠드 공격"] = {
375221,
},
["Send Event Credit Large"] = {
375225,
},
["[DNT] Close Rift"] = {
375239,
},
["자동자판기 마크 VI"] = {
375246,
},
["용암 분사"] = {
375247,
},
["불꽃 물질화"] = {
375265,
},
["루비 제단수호병 닦기"] = {
375269,
},
["Send Event - Bait"] = {
375271,
},
["Polished! [DNT]"] = {
375277,
425224,
},
["이글거리는 대포 발사"] = {
375279,
375280,
375281,
375282,
375283,
},
["길 잃은 양 처치"] = {
375284,
},
["[DNT]Water Elemental Beam Aura Cancel"] = {
375288,
},
["[DNT] 심연 고룡 소환"] = {
375294,
},
["수통"] = {
419583,
419662,
419698,
419699,
419819,
},
["주입된 강타"] = {
375296,
375363,
},
["대지의 수호자의 금고 사슬"] = {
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
["따는 중"] = {
375310,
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
["대지의 수호자의 금고"] = {
375326,
393221,
393252,
},
["땅의 숨결"] = {
376677,
},
["[DNT] Empty Energy"] = {
375328,
},
["잃어버린 시간의 새끼 오리"] = {
375336,
},
["[DNT] Ping Rymek"] = {
375340,
},
["[DNT] Kill the Wind"] = {
375354,
},
["[DNT] Generic Sound Squisher - Creature Crusher"] = {
375362,
},
["[DNT] Generic Sound Squisher - Waterfall Silencer"] = {
375364,
},
["재발생"] = {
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
["천둥 룬"] = {
375373,
},
["석탄 연기"] = {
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
["퇴적암 창"] = {
375387,
},
["눈이 내리네"] = {
375391,
},
["Pulling Weeds [DNT]"] = {
375392,
415162,
453418,
1270896,
},
["영원히 타오르는 불의 심장"] = {
375393,
},
["작동 하나는 끝내주게 안됨"] = {
375394,
},
["영원히 타오르는 불의 섬전"] = {
375396,
},
["성급한 재무장"] = {
375398,
},
["무모한 도전자"] = {
375399,
},
["[DNT] - Invisible Suicide - Part 1"] = {
375400,
},
["모험심"] = {
375402,
},
["맹렬한 광란"] = {
375403,
},
["Look for Things [DNT]"] = {
375404,
},
["[DNT] - Invisible Suicide - Part 2"] = {
375405,
},
["흑요석 보루"] = {
375406,
},
["방어 준비"] = {
375407,
422072,
},
["[DNT] Summon Ysera"] = {
375410,
},
["물의 소용돌이"] = {
375414,
},
["10.0 Thaldraszus - Main - Ch05 - Race - Speed bump LARGER - KRB"] = {
375415,
},
["화염 룬"] = {
375419,
},
["나무갈갈이"] = {
375420,
},
["냉기 룬"] = {
375421,
},
["[DNT] Spawn Lasher"] = {
375425,
},
["생명의 숨결"] = {
375427,
375523,
375743,
386927,
},
["불꽃의 각성"] = {
375428,
376922,
384118,
},
["시브 피즐스킴 소환"] = {
375440,
375442,
},
["강대한 휘둘러치기"] = {
375443,
392338,
392341,
},
["윔시 코그태틀러 소환"] = {
375454,
375456,
},
["zOld - [PH] White Woodpecker (REUSE)"] = {
375464,
},
["산소크의 공물"] = {
375466,
},
["카남 마트라의 공물"] = {
375470,
},
["티가리의 공물"] = {
375472,
},
["솜니우스"] = {
375496,
},
["폭풍소환수 부르기"] = {
375504,
},
["[DND] Create Area Trigger - Fire in the skies"] = {
375505,
},
["활기의 포효"] = {
375507,
375508,
},
["스누지 소환"] = {
375512,
376779,
},
["크랭키 렌치리들 소환"] = {
375513,
376026,
},
["매드닥 스티치니들 소환"] = {
375515,
375516,
},
["장기 비행"] = {
375517,
},
["Kill Credit: Weeds 02 [DNT]"] = {
375518,
},
["Kill Credit: Weeds 03 [DNT]"] = {
375519,
},
["선천적인 마법"] = {
375520,
},
["[DNT] Ping Dragons"] = {
375526,
},
["산맥을 벼려낸 자"] = {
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
["선천적인 저항"] = {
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
["무성한 성장"] = {
429009,
},
["Impaled by Djaradin Spear [DNT]"] = {
375563,
},
["미끈미끈!"] = {
375572,
},
["미풍의 격돌"] = {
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
["무한의 차원문"] = {
375584,
375588,
1233091,
1233092,
1256360,
},
["Dragonriding: AdvFlyLeft [DNT]"] = {
375586,
},
["불규칙적인 성장"] = {
375606,
},
["맹렬한 눈보라"] = {
375599,
375621,
376671,
},
["팔리브리우스"] = {
375600,
},
["얼어붙은 집중"] = {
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
["부유하는 모래"] = {
375646,
},
["강화의 모래"] = {
375648,
375651,
},
["정전기 충격"] = {
471089,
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
["모래 전령"] = {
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
["향신료 단지 적용"] = {
375680,
375681,
375723,
},
["Explorers Wagon Loaded with Dragon Crate [DNT]"] = {
375682,
},
["드높은 폭풍"] = {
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
["쿠로그의 폭풍 소환"] = {
375704,
},
["Battlefield - While Running In [DNT]"] = {
375720,
},
["하늘빛 정수 폭발"] = {
375721,
},
["맹렬한 회오리"] = {
375730,
376176,
},
["생가죽 가공 - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
375731,
440929,
},
["정지장 의식"] = {
375732,
375738,
},
["바람의 축복을 받은 창"] = {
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
["도가니의 증기"] = {
375753,
391427,
},
["매머드 덫"] = {
375754,
375803,
},
["[DNT] Summon Debuff Bunny"] = {
375758,
},
["놀 나무 망치"] = {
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
["생가죽 가공 - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
375763,
440934,
},
["향신료 바구니 적용"] = {
375764,
375765,
375766,
},
["공허의 비명"] = {
393919,
},
["향신료 가마솥 적용"] = {
375769,
375771,
375774,
},
["비늘배 고등어 미끼"] = {
375773,
},
["[DNT] Strafe Test"] = {
375775,
},
["일천이빨 피라냐 미끼"] = {
375782,
},
["마법의 샘"] = {
375783,
408083,
411212,
},
["시간의 용머리 미끼"] = {
375786,
},
["하늘빛 가시고기 미끼"] = {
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
["모래의 정수"] = {
375793,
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
["용족의 위협"] = {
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
["혈족지기"] = {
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
["분출하는 출현"] = {
375830,
375847,
375848,
375850,
375851,
},
["혈족지기의 대지팡이"] = {
380178,
380488,
},
["Carry Black Dragon Eggs [DNT]"] = {
375833,
},
["Execute Flavor Trigger [DNT]"] = {
375836,
},
["물집"] = {
1239200,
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
["필사의 돌발톱"] = {
375870,
378783,
380180,
},
["[DNT] Generic Sound Squisher - Wind Silencer"] = {
375880,
},
["깃발 꽂기 (시전)"] = {
375885,
},
["[DNT] Throw Meat"] = {
375895,
375897,
},
["[DNT]Cancel Mara's Beam"] = {
375896,
},
["시나리오 GUID 저장"] = {
375906,
},
["보물 지도: 탈드라서스"] = {
387040,
},
["꼬마 코 태우기"] = {
375921,
},
["Removing Egg [DNT]"] = {
375925,
},
["숨겨진 축소"] = {
375930,
412585,
412586,
},
["병에 담긴 페로몬"] = {
383128,
},
["[DNT] Channel Water: Pylon"] = {
375940,
},
["Channel: Lava Beam [DNT]"] = {
375941,
},
["쇄도하는 빙하"] = {
395426,
454668,
},
["Lava Trail [DNT]"] = {
375960,
},
["모험 칼날이빨"] = {
375966,
},
["모험 뿔타조"] = {
375980,
},
["[DNT]Visual"] = {
375987,
1264324,
},
["확신의 휘둘러치기"] = {
375988,
},
["메리스라 소환"] = {
375992,
},
["마력 깃든 씨앗"] = {
375993,
376004,
376005,
376007,
376010,
376012,
},
["하급 공포"] = {
375997,
375998,
},
["하급 광란"] = {
375999,
376000,
},
["[DNT] Kill Credit (Eager)"] = {
376001,
},
["메리스라 부르기"] = {
376006,
376011,
},
["급속 배양"] = {
376592,
376599,
380181,
},
["[DNT] Boss Ward - Apply Max Stacks"] = {
376017,
},
["카남 마트라 소환"] = {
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
["이치 스파크워블 소환"] = {
376025,
376028,
},
["하늘비행"] = {
376027,
406095,
415581,
445964,
459188,
1227904,
},
["폭풍의 화신"] = {
376030,
376033,
437134,
},
["벨리카의 보고"] = {
376040,
},
["\"동기 부여\""] = {
376051,
},
["[DNT]Water Elemental Channel"] = {
376057,
},
["창조된 바람마귀"] = {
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
["용사의 창"] = {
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
["용사의 창 사슬"] = {
376085,
},
["분광경 기울이기"] = {
376092,
},
["토물의 보고"] = {
376093,
},
["라자게스의 황폐"] = {
376094,
376095,
},
["새쉬탱의 보고"] = {
376096,
386067,
},
["Convergent Prism - Beam Visual (Red) (DNT)"] = {
376100,
},
["Life Pools Landing Timeline Scene [DNT]"] = {
376108,
},
["공격2HL>전투부상/무기막기2HL"] = {
376110,
},
["Sparring Aura: Attack2HL (Wound/Parry)[DNT]"] = {
376112,
},
["바람의 숨결"] = {
376115,
465539,
1216765,
1217137,
},
["Cosmetic - Storm State and Name Override [DNT]"] = {
376116,
},
["생명력이 90% 이하로 떨어질 때까지 전투 무시"] = {
376119,
},
["보루의 반발"] = {
376123,
},
["End RTC: Alexstrasza Wrathion Argument [DNT]"] = {
376130,
},
["Start RTC: Alexstrasza Wrathion Argument [DNT]"] = {
376131,
},
["뿔타조 회복"] = {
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
["마력 깃든 도구 소환"] = {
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
["명료한 영혼"] = {
376150,
},
["짐노새 호루라기"] = {
376152,
},
["분광경 회전"] = {
376155,
},
["Channel: Centaur Dig [DNT]"] = {
376161,
},
["지옥사냥개 파기"] = {
376162,
},
["본능의 비전력"] = {
376164,
},
["자신 밀쳐내기 20-50"] = {
376165,
384077,
1213574,
},
["용족의 유산"] = {
376166,
},
["실험용 혼합물 던지기"] = {
376169,
},
["분광경 전환"] = {
376172,
},
["영원의 지대"] = {
376177,
376271,
376273,
376350,
},
["Convergent Prism - Beam Visual (Green) (DNT)"] = {
376178,
},
["생명의 치유사"] = {
376179,
},
["Convergent Prism - Beam Visual (Blue) (DNT)"] = {
376180,
},
["바람의 숨결 소환"] = {
376181,
},
["원시 친화"] = {
377329,
},
["확산하는 부패"] = {
376190,
},
["부패 변신"] = {
376191,
376201,
},
["시간의 흐름 되돌리기"] = {
376197,
376205,
376211,
},
["딱 맞춘 시간"] = {
376204,
},
["해악 지연"] = {
376207,
1239574,
},
["비룡의 영혼 속박"] = {
376215,
},
["메리스라의 보고"] = {
376216,
},
["암흑 유령 시각효과 상태, 파랑 및 족쇄"] = {
376217,
},
["연발 증기 화살"] = {
376230,
},
["Dreadlord Transform Visual"] = {
376219,
},
["Camp Nowhere Quest Aura [DND]"] = {
376220,
},
["부패한 자"] = {
376227,
},
["영혼 마력 감지"] = {
376229,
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
["공명하는 구슬"] = {
376236,
},
["노즈도르무의 가르침"] = {
376237,
},
["은총의 시간"] = {
376239,
},
["영원의 마법"] = {
376240,
},
["역순 시전: 검은갈퀴 도전"] = {
376243,
},
["Water Elemental Spell>Dodge [DNT]"] = {
376244,
},
["Sparring Aura: AttackUnarmed/Water Elemental Spell [DNT]"] = {
376245,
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
["잠복의 일격"] = {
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
["진탕의 격돌"] = {
376276,
376279,
381781,
383415,
390480,
1300660,
},
["최상위 사냥꾼"] = {
376281,
376283,
385742,
},
["기량의 증거"] = {
376282,
376284,
},
["도전의 뿔피리"] = {
376286,
},
["타이반 소환"] = {
376288,
381939,
381940,
387164,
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
["소용돌이의 공포"] = {
376290,
},
["멈출 수 없는 소용돌이"] = {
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
["전격성 폭발물"] = {
377893,
},
["마법서 타기"] = {
376316,
376320,
},
["불 골대"] = {
376317,
},
["마법서 제어"] = {
376318,
},
["교역소 퀘스트 시작 - 학습 및 월간"] = {
376322,
},
["설퍼라스 - 라그나로스의 손"] = {
376328,
376409,
376414,
376420,
376428,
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
["시카르 사냥 능력 배우기"] = {
376344,
},
["RTC: 서약의 돌 활성화"] = {
376352,
},
["Channel: Chain of Ice, Self [DNT]"] = {
376353,
},
["Ping Wrathion"] = {
376354,
},
["장식 번개 광선"] = {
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
["Summon Brackenhide Romp Questgivers (DNT)"] = {
376373,
376477,
376479,
376480,
},
["아를린 사망 표지"] = {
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
["전쟁의 갈증"] = {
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
["날쌘 주자"] = {
376393,
},
["[DNT] Ward Remove Proc Aura"] = {
376394,
},
["[DNT] Q2AB Completed Conversation"] = {
376395,
},
["바람 골대"] = {
376396,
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
["좁혀드는 대지"] = {
376430,
},
["녹아내리는 살점"] = {
376431,
},
["Emulsifying Wave"] = {
376432,
},
["Cosmetic - Attack 1H [DNT]"] = {
376436,
},
["고서 돌진"] = {
376439,
},
["[DNT] Clans of the Plains - Quest Launch"] = {
376440,
},
["용의 비수"] = {
376441,
},
["Open Garrision Tree [DNT]"] = {
376476,
},
["Tiered Medallion Setting - No More Upgrades"] = {
376447,
},
["표적 연습"] = {
376456,
376457,
},
["라자게스 대 에비시안 정리"] = {
376459,
},
["[DNT]Podlings Riding Vorquin"] = {
376466,
},
["부상당한 사냥꾼"] = {
376468,
},
["청지기의 거친 비행"] = {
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
["오염된 의식"] = {
376488,
},
["Glowy [DNT]"] = {
376489,
377508,
},
["Scare Ducks [DNT]"] = {
376490,
},
["쇄도하는 시간의 두건"] = {
393825,
},
["분노한 몸짓의 조임끈"] = {
387134,
},
["하늘매듭 로브"] = {
376500,
},
["하늘매듭 어깨덧옷"] = {
376502,
},
["시간천 장갑"] = {
376503,
},
["시간천 다리보호구"] = {
376504,
},
["측량사의 맞춤 망토"] = {
376506,
},
["측량사의 천 로브"] = {
376507,
},
["측량사의 천 발보호대"] = {
376508,
},
["측량사의 천 손목매듭"] = {
376509,
},
["영롱한 야생천 어깨망토"] = {
376510,
},
["영롱한 야생천 예복"] = {
376511,
},
["영롱한 야생천 끌신"] = {
376512,
},
["영롱한 야생천 손등싸개"] = {
376513,
},
["영롱한 야생천 면갑"] = {
376514,
},
["영롱한 야생천 바지"] = {
376515,
},
["영롱한 야생천 어깨쐐기"] = {
376516,
},
["영롱한 야생천 요대"] = {
376517,
},
["영롱한 야생천 손목싸개"] = {
376518,
},
["야생천 가방"] = {
376528,
},
["야생천 붕대"] = {
376530,
},
["연마용 광택천"] = {
376533,
},
["이글거리는 자수 실타래"] = {
376535,
},
["영롱한 마법실타래"] = {
376538,
},
["시간의 마법실타래"] = {
387302,
387303,
387306,
},
["푸른 비단 안감"] = {
387339,
396377,
},
["청동 손잡이 싸개"] = {
388069,
},
["야생천 연금술사의 로브"] = {
376543,
},
["야생천 재봉사의 외투"] = {
376545,
},
["용옷감 재봉된 의복"] = {
376546,
},
["야생천 요리사 모자"] = {
376547,
},
["야생천 마법부여사의 모자"] = {
376549,
},
["야생천 낚시 모자"] = {
376551,
},
["야생천 원예 모자"] = {
376553,
},
["야생천 두루마리"] = {
376555,
},
["하늘매듭 두루마리"] = {
376556,
},
["시간천 두루마리"] = {
376557,
},
["영롱한 야생천 두루마리"] = {
376558,
},
["단순하게 꿰맨 재료 가방"] = {
376560,
},
["풀리는 용의 섬 실타래"] = {
376562,
},
["시장 천막"] = {
376569,
},
["Dragonriding: AdvFlyFlap (One-Shot) [DNT]"] = {
376572,
},
["Dragonriding: AdvFlySlowFall [DNT]"] = {
376573,
},
["에비시안 물어뜯기"] = {
376576,
},
["경계하는 무한의 다이아몬드"] = {
377219,
377470,
377471,
377472,
},
["커지는 자존심"] = {
376583,
376584,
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
["사냥 추가 목표 활성화"] = {
376597,
},
["[DNT] Ch 4 - Q03 - Despawn Chunks"] = {
376598,
},
["산산이 조각난 자존심"] = {
376601,
},
["임무 보고"] = {
376603,
},
["Maintain Amella Outside Wingrest Embassy [DNT]"] = {
376606,
},
["Force Fly Anim Tier In Combat Aura"] = {
376608,
},
["가죽 가공 - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
376611,
440937,
},
["가죽 가공 - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
376612,
440938,
},
["비늘 가공 - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
376613,
},
["비늘 가공 - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
376614,
},
["세 번째 감시자"] = {
376616,
378431,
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
["비전 영혼 광선"] = {
376632,
376633,
377568,
388587,
388592,
},
["강철의 창"] = {
376634,
376644,
376660,
376686,
376812,
},
["폭풍 면역"] = {
376639,
},
["Channel: Carry Rack Spear [DNT]"] = {
376641,
},
["위상의 선물"] = {
376643,
},
["고블린 변장"] = {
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
["시간여행단 지식"] = {
376675,
376682,
383034,
385625,
},
["시간의 폭발"] = {
384652,
},
["라자게스의 폭풍우"] = {
376680,
},
["강철의 쇄도"] = {
376683,
376684,
376685,
376687,
376688,
376761,
},
["원시술사 주입"] = {
376690,
},
["시간의 아이기스"] = {
376691,
376693,
},
["Sendrax: Run Away [DNT]"] = {
376692,
},
["Any Book Collected [DNT]"] = {
376694,
},
["시간의 굴레"] = {
376696,
413701,
452924,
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
["찌릿찌릿한 보호막"] = {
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
["비룡 작렬"] = {
376750,
376789,
377319,
377873,
378318,
391423,
391452,
393403,
},
["풍력 맹공"] = {
376758,
},
["부정의 마법봉"] = {
376762,
},
["초심자 훈련"] = {
376764,
},
["Channel: Lavastorm [DNT]"] = {
376765,
},
["Holding Offering - Right Hand (DNT)"] = {
376775,
},
["하늘비행 기본"] = {
376777,
441143,
},
["Autolevel up to 65 (DNT)"] = {
376782,
},
["인간 형상"] = {
376785,
376787,
379034,
382916,
1253995,
1254008,
},
["[DNT] Sit Ground Channel"] = {
376790,
},
["보물 더미"] = {
376791,
},
["Cosmetic - Sleep Zzz Breakable (Djaradin)"] = {
376792,
},
["공 생성"] = {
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
["사냥의 제전 뿔피리"] = {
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
["공물에 적중당함"] = {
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
["거센 하늘 바람"] = {
391093,
},
["[DNT] Ch 4 - Q01 - Chromie Area Trigger"] = {
376853,
},
["[DNT] Tell Gnoll 2 to go Aggro"] = {
376854,
},
["노즈도르무 도착"] = {
376856,
376979,
},
["황금 더미 소환"] = {
376858,
},
["Abandon and Reset Personal Phase [DNT]"] = {
376859,
},
["불안정한 연사"] = {
377003,
},
["정전기의 창"] = {
376864,
376865,
403404,
},
["[DNT]Tyrannikus Podlings Attacking"] = {
376867,
},
["독수리의 집중력"] = {
376870,
},
["루비 정수 폭발"] = {
376872,
},
["보물 제거"] = {
376883,
},
["Ping - Earth Warden's Vault"] = {
376886,
398084,
},
["우지직거리는 지각 변동"] = {
376892,
376894,
},
["[DND] Fire Beam"] = {
376917,
},
["정령 자물쇠"] = {
376923,
},
["[DNT]Periodic Trigger for Basilton"] = {
376928,
},
["[DNT]Send Event for Basilton Squeaking"] = {
376929,
},
["마법 물품 찾기"] = {
376936,
},
["횃불 운반"] = {
376940,
408464,
439821,
},
["횃불 생성"] = {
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
["지도 생성: 최정상 거처"] = {
376957,
},
["교활한 눈뭉치"] = {
376958,
377028,
},
["Conversation Aura: Talk/Roar/Cower/Laugh [DNT]"] = {
376960,
},
["Lapisagos's Essence - Cosmetic on Spawn - ML"] = {
376964,
},
["부식 파열"] = {
376967,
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
["노즈도르무 대화"] = {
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
["비상 주입"] = {
376990,
377758,
},
["Environmental Hazard: Lightning Storm [DNT]"] = {
376992,
},
["마법의 걸음"] = {
376993,
},
["노련한 군마"] = {
376996,
},
["흉포한 쪼기"] = {
376997,
396007,
456147,
},
["Channel: Bronze Beam to Target [DNT]"] = {
376998,
},
["Test Script Aura (DNT)"] = {
377000,
},
["[DNT] Condition check trigger convo - roots pulled"] = {
377007,
},
["기사단의 인장"] = {
377016,
1263252,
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
["경화된 황금"] = {
377022,
},
["10.0 Dungeon - Azure Vault - Boss 2 - Draconic Illusion Rune 02 Visual"] = {
377032,
},
["치명적인 꿰뚫기"] = {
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
["정당화"] = {
377043,
},
["놀 더 보기"] = {
377044,
377051,
},
["Channel: Storm Directed [DNT]"] = {
377045,
},
["보석 던지기"] = {
377046,
377050,
},
["[DNT]Lasher Submerge/Emerge/Attack/Submerge Cosmetic"] = {
377052,
},
["보복의 인장"] = {
377053,
1302139,
},
["공명하는 절멸"] = {
380151,
380152,
380153,
},
["중력 발사"] = {
377058,
},
["Primalist Attack (DNT)"] = {
377064,
},
["콘텐츠 조정 해제"] = {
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
["혹한의 집행자"] = {
377073,
377074,
},
["냉혈한의 분노"] = {
377083,
},
["활력 촉진"] = {
377086,
},
["Holding a Shoe [DNT]"] = {
377089,
},
["지평선 성큼걸이의 신속함"] = {
377090,
377143,
393983,
},
["바람 터널 안에 있음"] = {
377091,
},
["활기의 빙결"] = {
377092,
},
["회오리바람 안에 있음"] = {
377094,
},
["[DNT] Hold Ballista Arrow"] = {
377095,
},
["정수의 일격"] = {
377096,
},
["Anti-Summon Yoink [DNT]"] = {
377097,
},
["환희의 폭발"] = {
377100,
377102,
},
["물고기 당기기"] = {
377104,
},
["얼음 절단기"] = {
377105,
},
["오소리아 소환"] = {
377107,
377108,
},
["Ping Osoria"] = {
377109,
},
["Fire Goal Throw Visuals"] = {
377113,
},
["정기 굴복"] = {
377118,
377157,
377158,
377160,
},
["Wind Goal Throw Visuals"] = {
377119,
},
["물고기 마나 증가"] = {
377122,
},
["용 탑승"] = {
377168,
},
["Damage Taken Reduced by 97% [DNT]"] = {
377133,
},
["Hall of Samples Attacker Ping"] = {
377136,
},
["오소리아 이동"] = {
377139,
},
["청동 수정 흡수"] = {
377141,
},
["[DNT] Bronze Precast Visual"] = {
377144,
424716,
},
["지평선 성큼걸이의 전진"] = {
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
["역류!"] = {
377150,
},
["티탄의 숙고"] = {
377152,
377726,
},
["발톱 반격"] = {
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
["경기 시작!"] = {
377182,
},
["오소리아 던지기"] = {
377189,
},
["인내하는 힘"] = {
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
["용의 가마솥"] = {
377201,
379004,
},
["[DNT] Thal - Ch 4 - Q04 - OnAccept Event"] = {
377203,
},
["눈덧신 전력 질주"] = {
377217,
377218,
377236,
377246,
},
["[DNT] Summon Book"] = {
377221,
},
["얼어붙은 지배"] = {
377226,
},
["Hornswog Eating Sunglasses [DNT]"] = {
377227,
},
["Hornswog Wearing Sunglasses [DNT]"] = {
377231,
},
["하늘의 전율"] = {
377234,
383366,
1227961,
},
["새끼 서리고룡의 지원"] = {
377250,
},
["[DND] Air Beam"] = {
377247,
},
["시공간이 왜곡됨"] = {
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
["야니크의 힘"] = {
377295,
},
["야니크의 기민함"] = {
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
["돌의 손아귀"] = {
377320,
},
["Knocked Off Cliff - 2 [DNT]"] = {
377330,
},
["Create Chieftain Offering (DNT)"] = {
377332,
},
["사사 운반"] = {
377333,
},
["작살 밧줄 장력"] = {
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
["돌풍 폭발"] = {
377340,
377343,
},
["Ping Hyena (DNT)"] = {
377345,
},
["비룡 파열"] = {
377346,
},
["크툰의 우상"] = {
377349,
377355,
377357,
},
["사사 운반 중"] = {
377350,
},
["관통하는 한기"] = {
377351,
377359,
},
["집 보내기"] = {
377374,
1237589,
1299512,
},
["인내하는 한기"] = {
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
["분노의 비명"] = {
377389,
1276632,
},
["입 속의 공물"] = {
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
["살아 움직이는 재"] = {
377399,
},
["다이아몬드 게"] = {
377401,
},
["청동 시간자물쇠 해제"] = {
377404,
},
["원시술사 돌격 장면"] = {
377408,
},
["Commune with Ohn'ahra [DNT]"] = {
377412,
404925,
},
["짙은 연기"] = {
377413,
},
["잿빛 폭발"] = {
377415,
},
["[DNT] Play RTC: Centaur Caravan 2"] = {
377416,
},
["[DNT]10_Thal_PLACEHOLDER_MainCh4LostInTime_JSS"] = {
377418,
},
["무시무시한 울음소리"] = {
377421,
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
["바람의 점증"] = {
377441,
377555,
377556,
377558,
377569,
377767,
},
["과일로 뒤덮임"] = {
377442,
},
["용과 던지기"] = {
377443,
},
["Trigger Throw Dragonfruit [DNT]"] = {
377446,
},
["화염의 장식"] = {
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
["폭풍포식자의 은혜"] = {
382091,
},
["전율하는 루비"] = {
382095,
382096,
},
["정기의 태세: 대지"] = {
377458,
},
["광기 어린 회한의 횃불"] = {
382256,
382257,
396434,
},
["필사적인 기원"] = {
382417,
395715,
},
["원한에 찬 폭풍"] = {
396679,
},
["눈 갈퀴"] = {
377478,
},
["폭풍의 타락"] = {
377480,
377487,
400367,
400368,
},
["Kodethi/Dervishian Intro Conversation"] = {
377481,
},
["섬의 바람 잠금 해제"] = {
377485,
378099,
},
["시간의 칼날"] = {
377486,
},
["격노오옳"] = {
377502,
},
["꿈의 투영"] = {
377543,
},
["사냥단 001 추적 퀘스트 초기화"] = {
377517,
},
["시카르 창 던지기"] = {
377518,
},
["불타는 추적"] = {
377521,
377522,
1253511,
},
["두꺼운 생가죽"] = {
377525,
395706,
},
["Harpoon Victory Pull Visual"] = {
377533,
1263587,
},
["[DNT] Rallied to Victory"] = {
377534,
},
["주인 오라 제어기"] = {
377536,
},
["죽음의 부식물"] = {
377537,
377540,
},
["붉은색 마법 주입"] = {
377544,
},
["화염 제어기"] = {
377545,
},
["폭풍 제어기"] = {
377548,
},
["얼음 제어기"] = {
377549,
},
["대지 제어기"] = {
377550,
},
["Visage Combat Tracker [DNT]"] = {
377553,
},
["시간 분출"] = {
377565,
},
["사격 연습장 차량"] = {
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
["부패의 메아리"] = {
377580,
},
["승자의 왕관"] = {
377581,
377797,
401572,
},
["공급의 상처"] = {
377585,
},
["구울의 광란"] = {
377587,
377588,
377589,
},
["병독"] = {
377592,
},
["도약 강하"] = {
377595,
377604,
377660,
},
["Ancient Hint Convo (DNT)"] = {
377601,
},
["용 분쇄"] = {
377609,
},
["생포함"] = {
377613,
},
["[DNT] Ley Line Kill Credit"] = {
377622,
},
["광폭화: 폭주하는 공격성"] = {
377623,
},
["흡혈의 강타"] = {
377629,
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
["굶주린 도끼"] = {
377637,
},
["터무니없이 호화로운 행운의 실반지"] = {
377639,
},
["파열하는 뼈"] = {
377640,
},
["Disintegration Halo TEST"] = {
377643,
},
["변덕의 발산"] = {
377648,
},
["전쟁군주 사르가 기력 충전"] = {
377650,
},
["Battle Roar>Dodge [DNT]"] = {
377653,
},
["Sparring Aura: AttackUnarmed/Battle Roar [DNT]"] = {
377654,
},
["심장분쇄"] = {
377655,
377656,
},
["[DNT] Guidance Visuals"] = {
377657,
378844,
},
["전기가 흐르는 턱"] = {
377658,
393898,
},
["Titan Door Beam 1"] = {
377664,
},
["반복되는 시간의 길"] = {
377665,
},
["Holding Offering - Left Hand (DNT)"] = {
377666,
},
["[DNT] Gnoll Holding Meet/Channeling Emote"] = {
377667,
},
["영원한 결속"] = {
377668,
1297317,
1297320,
1297326,
1303519,
1303523,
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
["독서 서판"] = {
377687,
},
["재활용 거미 지뢰"] = {
377689,
377701,
},
["무제한 질주"] = {
377696,
},
["Wind Cast - generic, hands, 8 sec cast [DNT]"] = {
377706,
},
["소용돌이 쇄도 잠금 해제"] = {
377709,
},
["Channel: Earth Pool + Throw Orbs - Missile [DNT]"] = {
377716,
},
["Channel: Earth Pool + Throw Orbs [DNT]"] = {
377717,
},
["오래된 골격"] = {
377723,
},
["구조적 약점"] = {
377724,
},
["[DNT] Tuskarr Hold Ladle"] = {
377725,
},
["DEPRECATE - Boy Are My Wings Tired [DNT]"] = {
377730,
},
["혓바닥 채찍"] = {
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
["일어나라, 진흙 정령!"] = {
377747,
378121,
},
["Centaur Hunt Hidden Creature Area Trigger 001"] = {
377748,
},
["오물 진흙 정령"] = {
377750,
},
["Convergent Prism - Beam Visual (Yellow) (DNT)"] = {
377751,
},
["덫 놓기"] = {
1250211,
},
["비늘사령관 산도브렌 출발"] = {
377753,
},
["Convergent Prism - Beam Visual (Orange) (DNT)"] = {
377754,
},
["Convergent Prism - Beam Visual (Purple) (DNT)"] = {
377756,
},
["깜빡이는 폭발"] = {
377759,
},
["정지장 방울 덫 얼리기"] = {
377764,
},
["비늘사령관 비리디아 출발"] = {
377768,
},
["[DEPRECATED] Kill Credit: Key [DNT]"] = {
377773,
},
["광폭화: 끈기"] = {
377779,
},
["혼란스러운 시야"] = {
377782,
},
["야생 관목열매 주기"] = {
377783,
377899,
},
["Remove Aura [DNT]"] = {
377785,
377788,
},
["플레이어 강화 효과 무효화"] = {
377790,
},
["플레이어 강화 효과"] = {
377794,
},
["부적 신호"] = {
377795,
397271,
},
["자연 회복"] = {
377796,
},
["빙결 광선"] = {
377798,
},
["최근 먹이를 먹음"] = {
377800,
},
["Knockdown + Event (DNT)"] = {
377803,
},
["[DNT] AI Cast: 10Z1-WQ09"] = {
377815,
},
["대지의 흡수"] = {
377820,
377821,
},
["Crack Open Ice Hole [DND]"] = {
377833,
},
["날레디아 상호작용 신호"] = {
377834,
},
["대해의 은혜"] = {
377836,
378997,
},
["벌레 유인 파동"] = {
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
["사로잡힌 오리"] = {
377851,
},
["불안정한 시간"] = {
377853,
389002,
},
["Timeport [DNT]"] = {
377856,
},
["감염성 타액"] = {
377857,
377859,
},
["Interact (Summon Zip Line Bunny)"] = {
377863,
},
["Defense Lattice Appearance [DNT]"] = {
377866,
},
["굴차크 소환"] = {
377870,
377871,
},
["순차적 절단"] = {
377876,
},
["Cosmetic - Ancient of War plus Whelps [DNT]"] = {
377878,
},
["Can Place Net [DNT]"] = {
377882,
},
["그물 놓는 중..."] = {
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
["Recraft Test"] = {
377898,
},
["[DNT] Fire Wave"] = {
377901,
},
["Summon Tuskarr Ghost Vendor (DNT)"] = {
377902,
},
["침입자 격퇴"] = {
473383,
},
["Spawn Hidden Creature - Event 002"] = {
377914,
},
["병에 담긴 심장"] = {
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
["빙결의 원뿔"] = {
377917,
},
["Centaur Hunt Hidden Creature Area Trigger 002"] = {
377918,
},
["용 조련술 학습자"] = {
377921,
},
["무한한 저 너머로"] = {
377922,
},
["새끼 비버 운반"] = {
377935,
},
["역동적인 몸풀기"] = {
377938,
396756,
},
["회복의 발걸음"] = {
377939,
396758,
},
["하늘을 향한 열망"] = {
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
["전율 중독자"] = {
377964,
456087,
},
["구름 위 고향"] = {
377967,
},
["물속으로..."] = {
377971,
},
["Aman'thul Chest Shield [DNT]"] = {
377972,
},
["새끼 비버 내려놓기"] = {
377973,
},
["Anomalous Mote Glow [DNT]"] = {
377974,
},
["Backup Kill Credit"] = {
377977,
},
["새끼 비버 제거"] = {
377979,
},
["마법사 사냥꾼의 열정"] = {
377980,
378065,
},
["다친 새끼 내려놓기"] = {
377992,
},
["치명적인 바람"] = {
378003,
378103,
},
["아량"] = {
378006,
378008,
378009,
},
["Rallied to Victory (DNT)"] = {
378013,
},
["난도질 광란"] = {
378020,
378024,
378029,
393981,
454472,
},
["섭취하는 중"] = {
378022,
381934,
1287897,
},
["장전된 화살통"] = {
378023,
},
["비전 건너뛰기"] = {
378025,
},
["비전 디딤돌"] = {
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
["비전 갈고리"] = {
404204,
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
["원시 폭풍"] = {
378083,
386914,
417812,
},
["[DNT] Wind Elevator Visual"] = {
378086,
},
["상승의 바람"] = {
378087,
378088,
389035,
389044,
389045,
389046,
396013,
},
["분쇄의 대기"] = {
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
["싸늘한 도약"] = {
378112,
},
["타라세크 상자 운반 중"] = {
378114,
},
["[DNT] Mucklings Arise - 2 - Summon"] = {
378119,
},
["승리의 결집"] = {
378139,
},
["가짜 활공"] = {
378147,
},
["Check Supplying the Consortium Already Complete [DNT]"] = {
378148,
},
["화강암 껍질"] = {
378149,
},
["도둑맞은 로켓 도약기"] = {
383614,
383653,
383654,
383657,
383658,
},
["용암 핵"] = {
378172,
378281,
378282,
378301,
378311,
},
["곡물 흘리기"] = {
378194,
},
["Making a Gift Bonus Reward Q2 [DNT]"] = {
378195,
},
["사활의 순간"] = {
378196,
},
["도살의 표적"] = {
378197,
378208,
378229,
378230,
378235,
},
["영속의 겨울"] = {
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
["황금의 꿈"] = {
1225876,
},
["살상의 회전베기"] = {
378207,
389448,
1250476,
},
["조련 전문가"] = {
378209,
},
["사냥꾼의 먹잇감"] = {
378210,
378215,
468219,
1220815,
},
["금빛 방울"] = {
378214,
378220,
378234,
378982,
},
["Follower Dismiss Ping [DNT]"] = {
378216,
},
["독소 중독"] = {
378218,
},
["Ch2Q1 지팡이 받음"] = {
378224,
},
["선조 영혼의 도움"] = {
378228,
},
["Catering Test (DNT)"] = {
378227,
},
["다테아 자동공격 주문시각도구"] = {
378231,
},
["바스란의 끈기"] = {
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
["코브라 감각"] = {
378244,
},
["다시 시도하기"] = {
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
["원시용 유인하는 중"] = {
378254,
378303,
378304,
378305,
},
["원한의 응시"] = {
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
["끈끈한 혀"] = {
378307,
378309,
381908,
},
["[DNT] Summon Magma Rock"] = {
378313,
378389,
},
["용기수의 결단"] = {
378409,
388673,
389959,
396957,
},
["굴레를 벗어난 날개"] = {
378437,
},
["소탕의 불길"] = {
378438,
},
["티탄 문 광선 2"] = {
378439,
},
["가공할 대물 소환"] = {
378440,
388965,
},
["흑요석의 기개"] = {
378444,
},
["Eject (DNT)"] = {
378447,
468719,
},
["조각난 서리"] = {
378448,
},
["시설 잠금 해제 점수"] = {
378450,
},
["대지의 분리"] = {
378454,
455255,
},
["Inside Thomas's Vista [DNT]"] = {
378455,
},
["무효화의 장막"] = {
383610,
383618,
},
["[DNT] Eruption - Targetting"] = {
378598,
},
["짙은 백시"] = {
378746,
},
["용의 의식"] = {
378734,
},
["학살 명령"] = {
378740,
},
["용암 상어"] = {
378741,
391133,
393067,
},
["Summon Illusion Draconic Ritual [DNT]"] = {
378742,
378763,
},
["광포한 무리"] = {
378745,
378747,
445577,
},
["코브라 독침"] = {
378750,
392296,
},
["Ping Toddy - Hall of Aspects Quest Complete"] = {
378752,
},
["네싱워리의 포획 장치"] = {
378759,
378761,
},
["페렌 마커스의 열정"] = {
378762,
},
["살의의 정확성"] = {
378765,
},
["죽음의 강타 연마"] = {
378769,
},
["신속 장전"] = {
378771,
378772,
385646,
},
["범람"] = {
378776,
378777,
},
["열병의 베기"] = {
378780,
378781,
},
["어둠질주"] = {
378807,
},
["불씨 질주"] = {
378811,
},
["정령 변장"] = {
378814,
378887,
},
["정령의 눈"] = {
378830,
},
["마법 절단"] = {
378832,
},
["에메랄드 형상"] = {
378837,
},
["불지옥의 축복"] = {
378841,
},
["집중된 적개심"] = {
378845,
},
["냉기의 갈증"] = {
378848,
},
["비전 연사"] = {
1272965,
},
["전쟁의 요람 나가기"] = {
378852,
},
["중탄약"] = {
378910,
},
["경탄약"] = {
378913,
},
["미풍의 수호자 소환"] = {
378926,
},
["폭파 전문가"] = {
378937,
},
["빠른 던지기"] = {
378940,
},
["날카로운 경계"] = {
378948,
},
["전술적 우위"] = {
378951,
1261051,
1261185,
},
["집중의 창"] = {
378953,
},
["학살자 동료"] = {
378955,
},
["Generic - Quest Credit on Heal Proc 03 - Remove Aura"] = {
378960,
},
["원기왕성한 아군"] = {
378961,
},
["죽음의 2인조"] = {
378962,
397568,
},
["온아라의 돌풍"] = {
378967,
388367,
},
["NPC Self Cast Channel:Setting the Defence Quest [DNS]"] = {
378969,
},
["공중 곡예"] = {
378970,
},
["Generic - Quest Credit on Heal Proc 00 - Aura Applicator"] = {
378972,
},
["Dracthyr Starting Experience - Stormwind Gate Scene [DNT]"] = {
378975,
},
["주 제어장치 방벽"] = {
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
["리카라의 가르침"] = {
378988,
378989,
378990,
378991,
378992,
},
["어미의 격노"] = {
378993,
},
["죽음의 질주"] = {
378995,
1292428,
1292429,
1292430,
1292431,
1292469,
1292529,
1292549,
1292550,
},
["가죽곤봉"] = {
379005,
394119,
},
["제어장치 비전 방울"] = {
379016,
},
["Create Spicy Centaur Recipe (DNT)"] = {
379030,
},
["용혈족 제어장치 시전"] = {
379031,
},
["Visage Form Override Aura [DNT]"] = {
379037,
},
["비전 조작자 제어장치 정신 집중"] = {
379038,
},
["빛을 향한 믿음"] = {
379041,
379043,
},
["흡혈의 베기"] = {
379044,
},
["빙결의 방벽"] = {
379052,
381591,
},
["인장 강화"] = {
379256,
},
["[DNT] Create Tuesday Item - Tea Leaves"] = {
379377,
},
["촉진된 기원"] = {
379391,
},
["[DNT] Create Thursday Item"] = {
379392,
},
["[DNT] Create Sunday Item + Summon"] = {
379393,
},
["카른타르의 폐허 변형물 변덕"] = {
379398,
},
["감시자 기록 상호작용 점수"] = {
379400,
},
["용암 던지기"] = {
379406,
379408,
381329,
393538,
393540,
393542,
393543,
393554,
394970,
394971,
394972,
410641,
470210,
},
["불안정한 주입사 소환"] = {
379412,
396000,
},
["Dragonriding: AdvFlyDown (+AdvFlyDownEnd) + Speed Aura [DNT]"] = {
379415,
},
["Summon Toddy"] = {
379421,
},
["깨어난 존재"] = {
379423,
},
["카른타르의 폐허 변형물"] = {
379424,
},
["보호의 해류"] = {
379494,
381675,
385538,
},
["우크툴루트 뼈 작살"] = {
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
["강력한 독"] = {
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
["잔존하는 돌풍"] = {
380016,
385346,
},
["위상의 전당 토디"] = {
380149,
},
["Blue Dragon Battle (DNT)"] = {
380150,
},
["Kill Credit: Dummy Destroyed [DNT]"] = {
380155,
},
["공격대 부식 취소"] = {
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
["성전사의 결의"] = {
380188,
},
["포식하는 지룡"] = {
380482,
},
["바위 분출"] = {
1229341,
1230480,
1283887,
1283889,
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
["격살"] = {
381237,
},
["MAD WITH TREASURE!!!"] = {
381239,
},
["[DNT] MAD WITH TREASURE!!! - Periodic"] = {
381245,
},
["[DNT] Necromancer Cosmetic Aura"] = {
381247,
},
["전류 비늘"] = {
389202,
1251538,
},
["[DND] Call for Boss"] = {
381252,
},
["깨어난 대지"] = {
397779,
},
["I'm a Template Character"] = {
381259,
},
["돌진 지점 001"] = {
381261,
},
["돌진 지점 000"] = {
381263,
},
["돌진 지점 002"] = {
381265,
},
["돌진 지점 003"] = {
381267,
},
["돌진 지점 004"] = {
381268,
},
["돌진 지점 005"] = {
381269,
},
["RP 메리스라 말풍선"] = {
381279,
},
["Kid Alert (DNT)"] = {
381283,
},
["분류"] = {
381284,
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
["날뛰는 마력"] = {
381302,
384406,
397367,
},
["거인 주먹 밀쳐내기"] = {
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
["놀 천막 치기"] = {
381318,
},
["측정기 광선 작동 정신 집중"] = {
381324,
},
["Weapons in Mammoth Visual (DNT)"] = {
381325,
},
["[DNT] Teleport to Seat of the Aspects"] = {
381326,
},
["주먹질 강제 시전"] = {
381327,
},
["[DND] Locked Out"] = {
381330,
},
["핵 주입"] = {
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
["환희에 빠진 반짝날개 포획"] = {
381339,
},
["반짝날개 그물"] = {
381340,
},
["시전자가 제어장치에 정신 집중"] = {
381341,
},
["라토스 감전 광선"] = {
381342,
},
["가면 제거"] = {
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
["꼬리 급습"] = {
381357,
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
["용족 산해진미 만찬"] = {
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
["비상의 원칙"] = {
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
["Proc Test"] = {
381462,
},
["Dragonspawn Pink Sunlasses  [DNT]"] = {
381465,
},
["Personal Spotlight [DNT]"] = {
381467,
},
["새끼 붙잡기"] = {
381468,
},
["[DNT] Create Monday Item"] = {
381469,
},
["기만의 사술 토템"] = {
381470,
},
["분출하는 창 파편"] = {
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
["비가 내리네"] = {
381489,
},
["열화"] = {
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
["각성의 포효"] = {
381497,
381507,
381511,
},
["[DNT] Get Scale"] = {
381498,
},
["Playtest Teleport to Waking Shores"] = {
383007,
},
["용 조련술 전체 습득 취소"] = {
381500,
},
["용 조련술 배우기"] = {
381506,
381569,
381571,
},
["폭풍격돌"] = {
381512,
381514,
},
["[DNT] Summon Spellwrought Snowman"] = {
381527,
381544,
},
["Kill Credit - Thomas Softheart [DNT]"] = {
381532,
},
["육중한 충격"] = {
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
["임시 정기의 그릇"] = {
381555,
381581,
381715,
381767,
},
["집중된 바람"] = {
381556,
},
["타락한 바람 독수리 소환"] = {
381557,
},
["임시 정기의 그릇 퀘스트 점수"] = {
381561,
},
["송로버섯 채집 중"] = {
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
["[DNT] 10FX Fire Beam -> STATE_OMNI"] = {
381572,
},
["[DNT] Passive Arcane Energy Visual"] = {
381573,
},
["마법 찢기"] = {
381582,
},
["카이락카"] = {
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
["지옥불 타액"] = {
1309548,
},
["일리다리 전투검"] = {
381616,
},
["도둑의 유연성"] = {
381619,
},
["매복 연마"] = {
381620,
},
["절약 정신"] = {
381621,
},
["정확한 투척술"] = {
381629,
},
["목조르기 연마"] = {
381632,
392401,
392403,
},
["[DNT] In Training Area"] = {
381633,
},
["흉악한 맹독"] = {
381634,
},
["대지의 의식"] = {
381635,
386923,
},
["[DNT] Backup Renewed Proto-Drake"] = {
381636,
},
["치사량"] = {
381640,
},
["Mage Portal"] = {
381642,
},
["내면의 광휘"] = {
381644,
386405,
},
["혼돈의 상태"] = {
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
["하늘마루 관측소"] = {
381651,
},
["구조적 실패"] = {
381652,
},
["정령의 룬"] = {
381656,
},
["시간 감속"] = {
381660,
382801,
383726,
396211,
1230569,
},
["Cosmetic - Holding a Log"] = {
381661,
},
["백열의 폭풍"] = {
381663,
},
["증폭의 독"] = {
381664,
},
["Cosmetic - Holding a Large Stick"] = {
381665,
},
["집중 통찰"] = {
381666,
},
["[DND] Elemental Artifact Interact"] = {
381671,
381763,
396926,
396931,
},
["흐름에 맡겨라"] = {
381678,
},
["불안정한 마력 운반 중"] = {
381680,
},
["희생물 종료"] = {
381681,
},
["고속 찌르기"] = {
381683,
381692,
},
["넘쳐나는 생명"] = {
381684,
381689,
},
["살아있는 소용돌이"] = {
381701,
384331,
396075,
},
["불안정한 강풍"] = {
381688,
381980,
388557,
398331,
398335,
},
["폭풍의 방어"] = {
381690,
},
["압도적인 힘으로!"] = {
381691,
},
["안정화된 비전 마력"] = {
381695,
383491,
},
["Event Timer [DNT]"] = {
381696,
},
["10.0 Explorers - Ch1Q4 - Ping Naleidea to Leave"] = {
381697,
},
["대지를 불로 도약 장치 광선"] = {
381702,
},
["10.0 Explorers - Ch1Q5 - Ping Naleidea to Leave"] = {
381703,
},
["Cosmetic - Sleep Zzz - Very Small Zs"] = {
381710,
},
["새끼 용뿔두꺼비 겁주기"] = {
381711,
},
["새끼 용뿔두꺼비 탈출"] = {
381713,
},
["멋쟁이 모자"] = {
381719,
},
["Temporary Elemental Vessel Quest Credit"] = {
381718,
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
["태고의 유대"] = {
1279819,
},
["넬타루스의 전리품"] = {
381954,
381955,
381956,
381957,
},
["칼루아크의 인내"] = {
381769,
},
["녹아내리는 용제"] = {
381776,
381777,
},
["불의 군주의 불꽃"] = {
381784,
},
["아득한 저 너머"] = {
381787,
},
["대지 투사체"] = {
381791,
},
["불로 대지를 도약 돌진"] = {
381792,
},
["티탄 도약 장치 면역"] = {
381793,
},
["티탄 도약 장치 면역 제거"] = {
381794,
},
["티탄 도약 장치 시각효과"] = {
381795,
},
["대지를 불로 도약 돌진"] = {
381796,
},
["졸디크의 비전"] = {
381798,
},
["용 단련 칼날"] = {
381801,
},
["무차별 살육"] = {
381802,
385747,
385754,
},
["[DNT] Dragon Glyph"] = {
381814,
},
["부패 토템"] = {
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
["갑작스러운 힘"] = {
381836,
},
["대지 폭파"] = {
381837,
},
["[DND] Quest Tracking Data Storage"] = {
381841,
},
["Ice Burrow [DNT]"] = {
381842,
},
["날레디아 탈출 신호"] = {
381844,
},
["배포"] = {
381845,
386270,
},
["[DNT] Wiggly Plant Pully Thing Pull Complete"] = {
381851,
},
["이동 중..."] = {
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
["명예 드리아드"] = {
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
["하늘기수의 함양"] = {
381870,
},
["하늘기수의 추적"] = {
381871,
},
["보조 능력치"] = {
381873,
},
["[DND] Stolen Supplies Target"] = {
381875,
},
["[DNT] Talk to Thomas - Wonders of the World"] = {
381876,
},
["전투 체력"] = {
381877,
},
["날렵한 몸놀림"] = {
381878,
},
["[DND] Reclaimed Supplies"] = {
381880,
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
["행복함!"] = {
381899,
},
["[DNT] Rira Energy Controller"] = {
381910,
},
["Clone"] = {
381916,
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
["우로보로스"] = {
381921,
387350,
},
["시간의 기술자"] = {
381922,
},
["기압조절 영혼 흡수기"] = {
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
["용암류"] = {
381932,
381933,
},
["번개의 섬광"] = {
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
["병듦"] = {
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
["정밀 절단"] = {
381985,
},
["Alchemical Breakthrough Bonus Potions (DNT)"] = {
381986,
},
["Alchemical Breakthrough Bonus Phials (DNT)"] = {
381987,
},
["도박의 연속"] = {
381989,
},
["간략한 속결"] = {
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
["끓어오르는 물어뜯기"] = {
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
["쓰다듬는 중..."] = {
382016,
},
["장막에 물듦"] = {
382017,
},
["넘치는 해일"] = {
382018,
},
["불꽃혓바닥 무기 연마"] = {
382027,
382028,
},
["물의 토템 특화"] = {
382030,
},
["란난이 란.장.판. 강화"] = {
382031,
},
["메아리의 방"] = {
382032,
},
["쇄도의 보호막"] = {
382033,
},
["방.비.책."] = {
382034,
},
["티나크 소환 [DND]"] = {
382037,
},
["솟구치는 정기"] = {
382042,
382043,
},
["연속되는 파도"] = {
382046,
},
["Quest Controls [DNT]"] = {
382057,
},
["울다만 소란"] = {
382059,
},
["공중 방어"] = {
382060,
},
["명령: 탐색"] = {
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
["뿔두꺼비 통 사출"] = {
382065,
},
["새끼 용뿔두꺼비 당기기"] = {
382068,
},
["감미로운 마력"] = {
382074,
},
["웅웅거리는 마력"] = {
382075,
},
["노래하는 마력"] = {
382076,
},
["현신의 대지의 징표"] = {
382078,
},
["현신의 냉기의 징표"] = {
382079,
},
["현신의 불의 징표"] = {
382080,
},
["대지의 감화"] = {
382081,
},
["냉기의 감화"] = {
382082,
},
["불의 감화"] = {
382083,
},
["원시술사의 맹세"] = {
382085,
},
["Improve Harpoon Rope [DND]"] = {
382088,
},
["연금술 영감"] = {
382093,
},
["진동하는 힘"] = {
382094,
},
["Weeding [DNT, UNUSED]"] = {
382099,
},
["썩어가는 가시"] = {
385838,
},
["간헐천 날려 보내기"] = {
382115,
},
["순수한 부패의 우상"] = {
388606,
},
["[DNT] The Duck's Hat"] = {
382117,
},
["광란의 놀신호탄"] = {
395874,
395875,
},
["도망 다니는 생명체 미끼"] = {
383132,
442652,
},
["정지 상태"] = {
382137,
},
["밀쳐내기 취소"] = {
382138,
},
["Egg Sparkles [DNT]"] = {
382158,
},
["사냥단 소환"] = {
382163,
382164,
},
["[DNT] Pose"] = {
382165,
},
["[DND] Reclaimed Supplies Credit"] = {
382166,
},
["연회 뿔두꺼비"] = {
382170,
},
["양몰이"] = {
382176,
},
["동물 잔칫상 생성"] = {
382180,
},
["다가오는 슬픔"] = {
382182,
},
["힘 찾기"] = {
382188,
},
["게걸스러운 바람 소환"] = {
382189,
},
["아군 찾기"] = {
382190,
},
["태고의 파도 연마"] = {
382191,
},
["위험 요소 찾기"] = {
382192,
},
["원반 조사"] = {
382193,
},
["선조의 늑대 친화"] = {
382197,
},
["Jump: Dragonriders (JDA)"] = {
382199,
},
["Start RTC: Dragonriders [DNT]"] = {
382200,
},
["토템 집중"] = {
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
["알아키르의 바람"] = {
382215,
382216,
},
["넓은 발구르기"] = {
382233,
},
["냉혈한 학살자"] = {
382245,
},
["[DNT] Crystal Beam - East - 2 - UI Override Button"] = {
382254,
},
["[DND] Winter Veil Tree Area Trigger"] = {
382255,
},
["비전 먼지떨이"] = {
382259,
},
["Dummy aura - argali clone applies aura that is despawn timer, 10 sec [DNT]"] = {
382263,
},
["시간 강탈"] = {
382279,
},
["격렬한 돌진"] = {
382265,
382267,
382274,
382276,
382277,
382278,
},
["원시비룡 생포 회복 속도"] = {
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
["지도제작자의 깃발"] = {
382288,
},
["발군의 재치"] = {
382297,
},
["[DNT] Ritual Olias Rivershaw"] = {
382304,
},
["비전수정 응결"] = {
382963,
},
["고대의 각성"] = {
382309,
},
["Fisher Photo Eligibility [DNT]"] = {
382313,
382314,
},
["대지생명의 무기 연마"] = {
382315,
},
["원시 분해 폭탄"] = {
386507,
},
["투사체 추진 톱니바퀴"] = {
385939,
385942,
386127,
386136,
},
["고밀도 열기 측정기"] = {
386156,
386157,
386158,
386159,
},
["9.S.E.Z.O.O."] = {
385817,
385819,
385820,
394109,
394114,
},
["생물 발화 용기"] = {
386768,
386771,
386776,
386790,
386792,
},
["오.리.허.수.아.비."] = {
386273,
386313,
},
["끈끈한 왜곡 수류탄"] = {
384535,
384536,
384537,
386551,
},
["중력 변위 장치"] = {
384496,
384501,
384516,
384519,
},
["각종 안전 도화선"] = {
382345,
},
["치유 화살 탄창"] = {
385347,
},
["초보자용 중력 변위 장치"] = {
386584,
386587,
386589,
},
["전적으로 안전한 로켓"] = {
401537,
401564,
407854,
408778,
},
["무한한 바늘 묶음"] = {
386324,
386365,
386367,
},
["고철 뒤지기"] = {
382374,
447310,
},
["세레바이트 나사 한 줌"] = {
382375,
},
["충격 용수철 코일"] = {
382376,
},
["영원히 타오르는 화약"] = {
382377,
},
["기름친 톱니바퀴"] = {
382378,
},
["전깃불 축전기"] = {
382379,
},
["강화된 금속 골격대"] = {
382380,
},
["분.해.포. x2"] = {
447352,
},
["자동균형 만화경"] = {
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
["응어리"] = {
382428,
388550,
},
["루비 작살"] = {
382429,
},
["축성"] = {
432977,
433671,
},
["[DND] Tool Visual"] = {
382432,
},
["부패부여의 토템"] = {
382435,
},
["Porcupine Hide Emote [DNT]"] = {
382438,
},
["부패부여"] = {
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
["[DNT] Hit by Rock"] = {
382464,
},
["도구 가동"] = {
382465,
},
["섬과 일심동체"] = {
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
["양 도망가기"] = {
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
["야금야금"] = {
382477,
},
["생명의 흐름"] = {
382482,
426211,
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
["안토니다스의 고서"] = {
382490,
},
["로닌의 고서"] = {
382493,
},
["Channel: Earth to Multiple Targets [DNT]"] = {
382494,
},
["Cosmetic: Earth State [DNT]"] = {
382495,
},
["변형물 감지 마크 I"] = {
382498,
382499,
},
["Target Objects [DNT]"] = {
382500,
},
["기계장치 우회"] = {
382501,
382502,
},
["어둠 혼합물"] = {
382504,
},
["Toddy's Torch [DNT]"] = {
382510,
},
["어둠에 물든 마무리 일격"] = {
382511,
},
["약점 포착 연마"] = {
382512,
},
["흔적도 없이"] = {
382513,
},
["종극"] = {
382525,
395717,
395718,
},
["사나운 강타"] = {
382529,
390354,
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
["타론 제어장치 정신 집중"] = {
382546,
},
["가동된 도구"] = {
382547,
},
["[DNT] Charged Focus"] = {
382548,
},
["고통과 결실"] = {
382549,
382551,
},
["지나가는 계절"] = {
382550,
},
["무쇠껍질 연마"] = {
382552,
},
["분노의 폭풍"] = {
382555,
382556,
},
["일시적 평정"] = {
382557,
},
["Egg Wagon Post Summon Ping [DNT]"] = {
382560,
},
["Sad Kits [DNT]"] = {
382562,
},
["벌레 폭풍"] = {
382570,
382572,
},
["점멸 사격"] = {
382598,
384287,
},
["Summons Wind Eagles (DNT)"] = {
382603,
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
["라자게스 투사체"] = {
382668,
},
["Raszageth Ping (DNT)"] = {
382669,
},
["강풍 화살"] = {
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
["루비 새끼용 소환"] = {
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
["보루 격돌"] = {
382696,
},
["World RP Complete"] = {
382697,
382698,
},
["End of RTC: Raszageth [DNT]"] = {
382699,
},
["World RP Restriction Aura"] = {
382703,
},
["World RP Cancel Aura"] = {
382706,
},
["카드 한 벌: 대기 중"] = {
382716,
},
["10.0 Summon Invisible Waypoint on Self"] = {
382718,
},
["[DNT] Call for help"] = {
382722,
},
["두뇌 빙결!"] = {
382730,
},
["용과의 활력"] = {
382733,
},
["공중 감시"] = {
382734,
},
["조리그와 합류"] = {
382736,
},
["반사적인 방어"] = {
382741,
},
["허를 찌르는 공격"] = {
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
["양손잡이 연마"] = {
382746,
},
["끈끈이 채찍"] = {
382749,
},
["마나 중독"] = {
382750,
},
["[DNT] Anti-Air in Range"] = {
382751,
401267,
},
["다크문 카드 한 벌: 일반 대기 중"] = {
382752,
},
["목표 포착"] = {
382753,
},
["Temporal Attunement [DNT]"] = {
382754,
382770,
},
["조리그 소환"] = {
382757,
},
["Conversation Aura: Talk Only [DNT]"] = {
382759,
},
["Conversation Amongst Everyone!"] = {
382760,
},
["분쇄의 무력"] = {
382764,
},
["처치 및 대화!"] = {
382769,
},
["죽음을 뛰어넘는 사랑"] = {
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
["불타는 울부짖기"] = {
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
["부패 발톱"] = {
382787,
},
["죽음을 부르는 사랑!"] = {
382789,
},
["비전지기 비전 정신 집중"] = {
382793,
},
["잠들지 못하는 선원"] = {
382794,
394801,
},
["Scene: Dragons Arrival [DNT]"] = {
382797,
},
["보호막 축전"] = {
382800,
},
["Signal Flare (Red Dragon) [DNT]"] = {
382804,
},
["Wrathion & Ebyssian 01"] = {
382815,
},
["Wrathion & Ebyssian 02"] = {
382816,
},
["바람에 휩쓸림"] = {
382817,
},
["Summon Lillistrazsa [DNT]"] = {
382818,
382819,
},
["바람의 기품"] = {
382821,
},
["시간의 속도"] = {
382824,
382826,
384360,
},
["티르홀드 도관"] = {
382825,
},
["행복이 호위 중"] = {
382828,
},
["Summon Lunker (BIGGER Lava)"] = {
382831,
},
["Cosmetic - Breath Bubbles (Bigger)"] = {
382834,
},
["화염 A"] = {
382835,
},
["야수 공격"] = {
382836,
1300243,
1300244,
},
["화염 2"] = {
382837,
},
["화염 3"] = {
382838,
},
["화염 4"] = {
382839,
},
["화염 5"] = {
382840,
},
["화염 6"] = {
382841,
},
["화염 7"] = {
382842,
},
["화염 8"] = {
382843,
},
["냉기 A"] = {
382844,
},
["냉기 2"] = {
382845,
},
["냉기 3"] = {
382846,
},
["냉기 4"] = {
382847,
},
["냉기 5"] = {
382848,
},
["냉기 6"] = {
382849,
},
["냉기 7"] = {
382850,
},
["냉기 8"] = {
382851,
},
["대지 A"] = {
382852,
},
["대지 2"] = {
382853,
},
["대지 3"] = {
382854,
},
["대지 4"] = {
382855,
},
["대지 5"] = {
382856,
},
["대지 6"] = {
382857,
},
["대지 7"] = {
382858,
},
["대지 8"] = {
382859,
},
["바람 A"] = {
382860,
},
["바람 2"] = {
382861,
},
["바람 3"] = {
382862,
},
["바람 4"] = {
382863,
},
["바람 5"] = {
382864,
},
["바람 6"] = {
382865,
},
["바람 7"] = {
382866,
},
["바람 8"] = {
382867,
},
["대지 분열자"] = {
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
["비전 대포"] = {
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
["일시적 변위"] = {
382879,
},
["케이크 조각"] = {
382882,
},
["즐거움!"] = {
382885,
},
["Transform: Dragon -> Visage (Red) [DNT]"] = {
382892,
382893,
},
["한손 무기류 전문화"] = {
382895,
},
["양손 무기류 전문화"] = {
382896,
},
["Transform: Visage -> Dragon (Blue) [DNT]"] = {
382898,
382901,
},
["Steria Knock Down [DNT]"] = {
382899,
},
["쌍수 무기 전문화"] = {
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
["구조물 건설"] = {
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
["제한 구역"] = {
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
["능동적인 전투 교리"] = {
382938,
},
["강화된 판금"] = {
382939,
},
["[DNT] Follow Me"] = {
382942,
},
["숙련된 경험"] = {
382944,
383295,
389308,
},
["야생의 강타"] = {
382946,
392778,
},
["선조의 방어"] = {
382947,
},
["꿰뚫는 도전"] = {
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
["Test Spell - Trigger"] = {
382964,
},
["쿨 티라스 및 잔달라 보석 추출"] = {
382973,
},
["군단 보석 추출"] = {
382975,
},
["판다리아 보석 추출"] = {
382977,
},
["대격변 보석 추출"] = {
382978,
},
["노스렌드 보석 추출"] = {
382979,
},
["아웃랜드 보석 추출"] = {
382980,
},
["용의 섬 제분"] = {
382981,
},
["어둠땅 제분"] = {
382982,
},
["Channel: Earth Pool + Throw Gems [DNT]"] = {
382983,
},
["쿨 티라스 및 잔달라 제분"] = {
382984,
},
["군단 제분"] = {
382986,
},
["드레노어 제분"] = {
382987,
},
["판다리아 제분"] = {
382988,
},
["대격변 제분"] = {
382989,
},
["노스렌드 제분"] = {
382990,
},
["아웃랜드 제분"] = {
382991,
},
["Channel: Earth Pool + Throw Gems - Missile [DNT]"] = {
382992,
},
["옛 제분"] = {
382994,
},
["옛 보석 추출"] = {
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
["정령의 궤도"] = {
383010,
},
["창조 핵"] = {
383012,
},
["평온의 토템"] = {
383020,
395129,
},
["Channel: Bronze Beam to Target (From Base to Base) [DNT]"] = {
383021,
},
["시간의 추락"] = {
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
["기묘한 속삭임"] = {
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
["건설 창: 증식하는 용족 산해진미 만찬"] = {
383064,
},
["Aura: Jeb's Climbing Gear [DNT]"] = {
383066,
},
["분노의 일족"] = {
383067,
},
["흔들림 없는 우애"] = {
383068,
},
["Play RTC: Alexstrasza Meet [DNT]"] = {
383074,
},
["[DND] Summon Area Trigger Bunny 01"] = {
383080,
},
["야만적인 훈련"] = {
383082,
},
["[DND] Quest Complete"] = {
383085,
},
["날개돋이 해마 미끼"] = {
383090,
},
["[DND] Summon Mover"] = {
383091,
},
["섬지느러미 황새치 미끼"] = {
383094,
},
["야외 RP 완료"] = {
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
["흡수의 의식"] = {
383113,
},
["[DNT] Honorary Dryad"] = {
383131,
},
["비행의 속도"] = {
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
["완성된 용족 산해진미 만찬"] = {
383146,
},
["부패 주입"] = {
383147,
383156,
383161,
},
["휩쓸기 일격 연마"] = {
383155,
},
["[DNT] Despawn Clones - 2"] = {
383157,
},
["거미줄 감옥"] = {
383158,
383752,
},
["밀어닥치는 지진해일"] = {
383218,
387598,
},
["[DND] Area Trigger Triggered Spell"] = {
383167,
},
["하늘빛 증폭"] = {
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
["자유의 파기"] = {
383183,
},
["Conversation Aura: Centaur with Dog [DNT]"] = {
383184,
},
["신비의 깨달음"] = {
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
["충전된 밑창"] = {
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
["후회스러운 포만감"] = {
383212,
},
["Khadgar Beam (DNT)"] = {
383214,
},
["Channel: Hold Planter [DNT]"] = {
383215,
},
["전율의 강타"] = {
383219,
383226,
391960,
391962,
},
["Churnbelly Tea Vomit Effect (DNT)"] = {
383220,
383221,
},
["신속한 정의"] = {
383228,
},
["달팽이 폭발"] = {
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
["시간 마력 집중"] = {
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
["확실한 무장"] = {
383257,
},
["[DNT] Summon Bronze Crystal Chunks - 2b"] = {
383258,
},
["날랜 성전사"] = {
383259,
},
["[DNT] Summon Bronze Crystal Chunks - 2c"] = {
383260,
},
["규탄의 칼날"] = {
383263,
},
["바카르 소환"] = {
383265,
383266,
396382,
396385,
},
["Dragon Riding: AdvFlyRoll [DNT]"] = {
383267,
},
["투스카르 나룻배"] = {
383279,
},
["[DNT] Gauntlet Controller Aura"] = {
383273,
},
["오후나 소환"] = {
383277,
383278,
388720,
388763,
},
["숨겨진 기회"] = {
383281,
},
["혈행성 전이"] = {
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
["수확의 휘두르기"] = {
383293,
},
["썰매 소환, 초기화"] = {
383294,
},
["치명적 감각"] = {
383297,
389306,
392776,
},
["작열하는 낙인"] = {
421597,
421606,
},
["뗏목의 자취"] = {
383299,
},
["소용돌이치는 무기 연마"] = {
383303,
},
["Create Time Capsule [DNT]"] = {
383306,
},
["보강된 무장"] = {
383308,
},
["흑요석 보관함"] = {
383309,
},
["[DNT] Kid Ride Sled (with you)"] = {
383318,
},
["무심한 용기수"] = {
383319,
},
["꼬마 소환"] = {
383320,
},
["[DND] Summon Visual"] = {
383321,
},
["경솔한 용기수"] = {
383326,
},
["수송선 탑승 중"] = {
383330,
},
["내면의 은총"] = {
383334,
383335,
},
["승리의 용기"] = {
383338,
},
["무모한 용기수"] = {
383348,
},
["Dragon Riding: AdvFlyDown (+AdvFlyDownEnd) [DNT]"] = {
383349,
},
["지치지 않는 기력"] = {
383352,
},
["[DNT] Kill Credit - Wounded Soldier Healed"] = {
383355,
},
["[DNT] Giant Despawn"] = {
383357,
},
["하늘비행 충전 횟수"] = {
383359,
},
["에메랄드 새끼용 소환"] = {
383364,
383370,
},
["하늘빛 새끼용 소환"] = {
383365,
383372,
},
["탈출 무효화"] = {
383368,
},
["눈뭉치 던지기!"] = {
383369,
},
["자이로콥터 조작"] = {
383371,
386969,
},
["Time Portal [DNT]"] = {
383373,
383393,
383400,
383413,
},
["칼라시 굴라시"] = {
383374,
383376,
383403,
},
["사악한 나"] = {
383377,
383398,
383408,
383589,
},
["깨어나는 해안"] = {
383382,
455269,
},
["썩어가는 쇄도"] = {
383385,
383390,
},
["하늘빛 평원"] = {
383386,
455268,
},
["화상의 자극"] = {
383391,
383395,
},
["자연의 작렬"] = {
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
["원시 화염의 정령"] = {
383421,
},
["원시 얼음 정령"] = {
383422,
},
["Dracthyr Wings Close [DNT]"] = {
383425,
},
["마법의 물기"] = {
383426,
},
["수정 수집기 연결"] = {
383431,
},
["봉인의 불길"] = {
383432,
383433,
383435,
},
["R.A.D. Kill bunny"] = {
383436,
},
["둔기류 활용법"] = {
383442,
},
["새끼용 훈련"] = {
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
["활기의 격노"] = {
383468,
385174,
},
["전하 족쇄"] = {
383477,
},
["야생 송로버섯"] = {
383480,
383487,
},
["악 처단"] = {
383488,
},
["[DNT] Ping Dragon"] = {
383494,
},
["[DNT] Dragon Crystal Reverse Missile - West"] = {
383495,
},
["강화 폭풍"] = {
383496,
387191,
391713,
},
["악 처단함"] = {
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
["단추 01"] = {
383507,
},
["단추 02"] = {
383508,
},
["단추 03"] = {
383509,
},
["[DNT] Time Pull Complete - West"] = {
383514,
},
["[DNT] Crystal Beam - West - 2 - UI Override Button"] = {
383518,
},
["지저귀는 룬"] = {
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
["계약서: 장인 무역연합"] = {
454928,
454929,
454930,
},
["Fishing Pool - VFX [DNT]"] = {
383594,
},
["깃털 없음"] = {
383598,
},
["에워싸는 폭풍"] = {
383600,
383601,
},
["불태우기 연마"] = {
383608,
},
["광란의 연격"] = {
383605,
},
["교묘한 장로 장갑무소 소환"] = {
383607,
},
["[DNT]Titan Ward Orb Reactivation Impact"] = {
383609,
},
["척추 찢기"] = {
383612,
},
["교묘한 서리발톱 곰 소환"] = {
383615,
},
["교묘한 장로 슬라이번 소환"] = {
383617,
},
["[DNT] Override Security"] = {
383619,
},
["교묘한 장로 돌송곳니 소환"] = {
383620,
},
["교묘한 폭풍도마뱀 소환"] = {
383621,
},
["교묘한 우두머리 도롱뇽 소환"] = {
383622,
},
["Shiverweb Queen Cosmetic [DNT]"] = {
383623,
},
["교묘한 수컷 용암 매머드 소환"] = {
383624,
},
["Duck Alarm [DNT]"] = {
383625,
},
["교묘한 슬라이번 소환"] = {
383626,
},
["교묘한 오투크 소환"] = {
383627,
},
["교묘한 돌딱부리 소환"] = {
383628,
},
["교묘한 수컷 소환"] = {
383629,
},
["교묘한 수정가시 소환"] = {
383630,
},
["교묘한 뿔타조 소환"] = {
383631,
},
["교묘한 오후나 소환"] = {
383632,
},
["교묘한 야생 바카르 소환"] = {
383633,
},
["교묘한 돌송곳니 소환"] = {
383635,
},
["Duck Feathers [DNT]"] = {
383636,
},
["Channel: Water Spout [DNT]"] = {
383638,
},
["교묘한 치악룡 소환"] = {
383639,
},
["교묘한 불꽃 공포질풍 소환"] = {
383640,
},
["교묘한 용암 매머드 소환"] = {
383641,
},
["교묘한 용암 불사조 소환"] = {
383642,
},
["교묘한 천둥도마뱀 소환"] = {
383643,
},
["교묘한 원시용 소환"] = {
383644,
},
["교묘한 보르퀸 소환"] = {
383645,
},
["교묘한 도롱뇽 소환"] = {
383646,
},
["교묘한 우두머리 원시용 소환"] = {
383647,
},
["세레바이트 가공 |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
383649,
},
["녹아내린 군대"] = {
383651,
383656,
385831,
},
["단련된 화염"] = {
383659,
},
["신비한 화살 연마"] = {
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
["Cosmetic - Cancel -  Reading Book, Dragon Tome, No frills, Sitting"] = {
383678,
},
["화강암 숨결"] = {
383683,
383688,
},
["전쟁 오후나 소환"] = {
383690,
},
["후려차기 연마"] = {
383695,
},
["Cosmetic - Reading Book, Dragon Tome, No frills, Sitting, 20 seconds [DNT]"] = {
383699,
},
["척살의 징표"] = {
383704,
383706,
},
["[DNT] Set Health 75-85%, Stop Regen - Self"] = {
383708,
},
["울타리에 들어감"] = {
383717,
403256,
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
["잠시 머무르기"] = {
383734,
383737,
383740,
400903,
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
["포격 준비"] = {
383738,
386095,
},
["거북이 폭발"] = {
383742,
},
["[DNT] Temporal Deceleration - Crystal - 1"] = {
383744,
},
["예술가의 이젤"] = {
383746,
384125,
384544,
385178,
},
["장인 무역연합 급사 소환"] = {
383747,
},
["[DNT]Investigate Wards Kill Credit"] = {
383755,
},
["소용돌이치는 바람 중첩 감소"] = {
383758,
},
["사기적인 면역"] = {
383762,
},
["Stay a While - Player (Reverse Cast) [DNT]"] = {
383763,
},
["Bear Eat Corpse - Blood Spatter (DNT)"] = {
383769,
},
["\"셀카\""] = {
383771,
},
["Algeth'ar Puzzle Box Trigger"] = {
383777,
},
["[DNT] Dispel Rowdy in small radius"] = {
383778,
},
["새끼 슬라이번 쓰다듬기"] = {
383779,
},
["[DNT] Focusing"] = {
383784,
},
["세레바이트 가공 |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
383792,
},
["드라코니움 가공 |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
383793,
},
["타이반에게 명령"] = {
383794,
},
["드라코니움 가공 |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
383795,
},
["카즈고라이트 가공 |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
383796,
},
["카즈고라이트 가공 |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
383797,
},
["화염결속 방벽"] = {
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
["백일몽"] = {
383816,
414271,
},
["생존의 길??"] = {
383818,
},
["[DNT] Sentry Visuals"] = {
383822,
},
["부족 결집"] = {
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
["Possess Yanikkutte [DND]"] = {
383830,
},
["Transform: Yanikkutte [DND]"] = {
383831,
},
["Possess Korave [DND]"] = {
383834,
},
["Transform: Korave [DND]"] = {
383835,
},
["타이반 재사용 대기시간"] = {
383847,
},
["광포한 격노"] = {
383848,
385810,
},
["광란 연마"] = {
383856,
},
["활기의 제압"] = {
383857,
383859,
385472,
},
["이상 고열"] = {
383860,
},
["초기 생명력"] = {
383861,
},
["무궁한 심판"] = {
383876,
},
["구토 소환"] = {
383878,
},
["타이반에게 몰기 명령"] = {
383879,
},
["타이반에게 대면 명령"] = {
383881,
386972,
},
["태양왕의 격분"] = {
383883,
},
["분노의 무장"] = {
383889,
388049,
},
["[DNT] Dragonspawn Holding Paper"] = {
383914,
},
["파멸자"] = {
383915,
383916,
},
["분노한 성난깃털"] = {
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
["메리스라의 감시터에서 그늘진 성역 비행 경로"] = {
383930,
},
["대지 감시자의 제련소"] = {
383932,
},
["그늘진 성역에서 메리스라의 감시터 비행 경로"] = {
383937,
},
["치유의 횃불"] = {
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
["루네다인에서 그늘진 성역 비행 경로"] = {
383948,
},
["그늘진 성역에서 루네다인 비행 경로"] = {
383949,
},
["용 경기 장비"] = {
386708,
386709,
386711,
386712,
386713,
},
["약탈의 포효"] = {
383953,
385479,
385636,
},
["사적인 대화"] = {
383961,
383962,
383963,
},
["[DNT] Conversation: Brawl"] = {
383964,
},
["끓어오르는 노여움"] = {
383967,
},
["발굽 강타"] = {
383976,
},
["비전의 박자"] = {
383980,
},
["교묘한 늙은 비룡 소환"] = {
383987,
},
["교묘한 늙은 혹한가죽 소환"] = {
383988,
},
["퀘스트 시작 제한 구역"] = {
383990,
},
["티르의 투영 소환"] = {
383998,
},
["[DNT] Sandy Death"] = {
383999,
384000,
},
["Summon Peppers [DNT]"] = {
384008,
},
["생 잔달라 고추"] = {
390482,
},
["Dracthyr Wings Close R ONLY Seated [DNT]"] = {
384010,
},
["Create Charred Peppers [DNT]"] = {
384011,
},
["생선 보충"] = {
384012,
386887,
},
["경주 상대 장면"] = {
384013,
},
["Channel: Tinker Titan Orb [DNT]"] = {
384023,
},
["야생깃털의 물 끼얹기"] = {
384025,
},
["쏟아지는 화염"] = {
384033,
384035,
384038,
406689,
1312068,
1312072,
1312073,
1312076,
1312077,
},
["생선 투사체"] = {
384034,
1266678,
},
["생선 투사체 강제 시전"] = {
384040,
},
["전략가"] = {
384041,
},
["초강력 충돌 로봇"] = {
384061,
384735,
385021,
},
["핵 조각"] = {
384054,
384096,
384278,
},
["[DNT] Kill Credit: Get Raw Peppers"] = {
384055,
},
["Zandalari Male Hold Peppers [DNT]"] = {
384059,
},
["빛나는 생각"] = {
384060,
},
["랩터의 날렵함"] = {
384062,
384084,
385469,
},
["인내의 기민함"] = {
384063,
},
["분쇄의 석영"] = {
384065,
},
["집중된 활력"] = {
384067,
},
["철통 철벽 방패"] = {
384072,
},
["바람 독수리 야수 소환 - 야수 관리인"] = {
384075,
},
["수정 강타"] = {
1251532,
},
["티탄의 투척"] = {
384090,
},
["돌진 표적 생명체"] = {
384093,
},
["Translocation Book Cosmetic"] = {
384094,
},
["경보 포탑"] = {
384119,
384122,
},
["광전사의 외침"] = {
384100,
384102,
},
["비전 방벽 분열"] = {
384101,
},
["[DNT] Reset Counter"] = {
384103,
},
["[DNT] Cosmetic Transform: CDI 0 (Accepts Override Points)"] = {
384105,
},
["보호막 마력"] = {
384108,
},
["격파의 투척"] = {
384110,
394354,
},
["정밀 폭파"] = {
474199,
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
["상호작용 (훈련된 용암 매머드 소환)"] = {
384137,
},
["[DNT] Despawn Clones - 1"] = {
384142,
},
["넘치는 소용돌이"] = {
384143,
384669,
},
["집중된 소용돌이"] = {
384146,
},
["Phase Blocker For Walk Back to Original Position [DNT]"] = {
384147,
},
["시카르 스승: 가속"] = {
384156,
},
["연격검"] = {
384177,
},
["시카르 스승: 치명타 및 극대화"] = {
384159,
},
["집행자의 의지"] = {
384162,
384173,
406937,
406940,
},
["Create Conversation - Spawn Crabs [DNT]"] = {
384164,
},
["평야의 호의"] = {
384165,
},
["Scene Transition (DNT)"] = {
384167,
},
["시카르 스승: 유연성"] = {
384168,
},
["시카르 스승: 특화"] = {
384169,
},
["[DNT]Refti Run Away"] = {
384170,
},
["아이템 생성: 증기"] = {
384171,
},
["화염의 대가"] = {
384174,
1217750,
},
["Holding Cooked Meat [DNT]"] = {
384175,
},
["Update Phase Shift"] = {
1216840,
},
["[DNT] Channel Arcane Beam"] = {
384180,
384439,
389643,
},
["Peppers Name Override [DNT]"] = {
384181,
},
["정화의 산들바람"] = {
384182,
384281,
384282,
384285,
385440,
},
["[DNT] Channel Staff"] = {
384190,
},
["반투스 룬: 에라노그"] = {
384192,
384195,
384200,
384201,
384202,
384203,
},
["시카르 여사냥꾼의 기술"] = {
384193,
},
["Channel: Read Floating Book (Dragon) (BronzeFX) [DNT]"] = {
384196,
409191,
},
["Ping Dracthyr (DNT)"] = {
384204,
},
["반투스 룬: 테로스"] = {
384205,
384206,
384207,
384208,
384209,
384210,
},
["반투스 룬: 원시 의회"] = {
384211,
384212,
384213,
384215,
384216,
},
["반투스 룬: 아미드랏실"] = {
384214,
425358,
},
["반투스 룬: 차가운 숨결의 세나스"] = {
384217,
384218,
384219,
384220,
384221,
384222,
},
["반투스 룬: 승천한 자 다테아"] = {
384224,
384225,
384226,
384227,
384228,
384229,
},
["반투스 룬: 혈족지기 디우르나"] = {
384230,
384231,
384232,
384233,
384234,
384235,
},
["반투스 룬: 쿠로그 그림토템"] = {
384236,
384237,
384238,
384239,
384240,
384241,
},
["반투스 룬: 라자게스"] = {
384242,
384243,
384244,
384245,
384246,
384247,
},
["10.0 Sound Effect Aura 1 - Strangle - Vehicle Test"] = {
384254,
},
["특성 변경"] = {
384255,
},
["용암 항아리"] = {
384256,
},
["핵 조각 집어 들기"] = {
384259,
},
["증폭 적용 단추"] = {
384263,
},
["접지 회로"] = {
384266,
395598,
395599,
395600,
},
["조각상으로 순간이동"] = {
384274,
400326,
},
["[DNT] Cancel Emerald Grief"] = {
384275,
},
["쇄도하는 힘"] = {
384276,
},
["[DNT] Dead - Resurrect Aura"] = {
384283,
434445,
},
["[DNT] Arcane Stack Aura"] = {
384288,
},
["보급품 전달"] = {
384297,
384328,
384402,
},
["참선의 돌진"] = {
384299,
384301,
384387,
384429,
384504,
384570,
},
["구토의 매복"] = {
384302,
384325,
386168,
},
["Mini Pet Heart [DNT]"] = {
384303,
},
["천둥의 포효"] = {
384318,
386235,
397364,
},
["[DNT] Rejuvenation"] = {
384322,
},
["달팽이 굴리기"] = {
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
["물 밖에 나온 고기 즉사"] = {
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
["자연의 무기"] = {
384355,
387267,
},
["회오리치는 소용돌이"] = {
384359,
},
["피의 쇄도"] = {
384361,
384362,
1254826,
},
["[DNT] Time-Crazed"] = {
384381,
},
["사소한 실수"] = {
384384,
},
["얼음 휘둘러치기"] = {
384385,
},
["Aura Required [DNT]"] = {
384386,
392824,
446633,
},
["렐렌 목격"] = {
384389,
384564,
384588,
},
["성전"] = {
384392,
},
["전깃불 쇄도"] = {
384393,
},
["전지 분리"] = {
384394,
384399,
},
["Cancel - Aura Required [DNT]"] = {
384395,
},
["[DNT] Crafting a card"] = {
384398,
},
["원시 소용돌이"] = {
384405,
},
["Attack2H>CombatWound [DNT]"] = {
384408,
},
["응수 오라: 공격2H/1H/상처/회피"] = {
384409,
},
["Eat Cooked Meat [DNT]"] = {
384410,
384432,
1217200,
},
["Kill Credit: Energy Captured"] = {
384413,
},
["마력 모으기"] = {
384414,
398044,
},
["[DNT] Dismount"] = {
384417,
400324,
434864,
},
["아이템 생성: 충만한 병"] = {
384420,
},
["돌개바람 포도주"] = {
384435,
},
["Channel: Read Floating Book (Dragon) (BlueFX) [DNT]"] = {
384436,
},
["[DNT] Cauldron Vis - Cleansed"] = {
384440,
},
["토림의 기원"] = {
384444,
1219461,
},
["의술사의 혈통"] = {
384447,
},
["서 있는 중 + 낚시"] = {
384458,
},
["방벽 강화"] = {
1234788,
},
["타피오누크의 이야기 체험"] = {
384480,
},
["[DNT] Periodic WS Check"] = {
384482,
386917,
388030,
},
["청지기 셀리스트라"] = {
384483,
},
["Cosmetic Spear Stack"] = {
384484,
384488,
},
["단화"] = {
384485,
},
["칸의 충돌"] = {
384497,
},
["휘도는 회오리"] = {
384499,
384507,
451524,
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
["황금 구름"] = {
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
["온아라의 축복"] = {
384522,
},
["티탄의 주먹"] = {
384524,
},
["설명하기"] = {
384525,
384526,
384527,
},
["감시자의 축복"] = {
384560,
},
["안아주기"] = {
384533,
397575,
},
["킬피 먹이 주기"] = {
384538,
},
["물놀이용 조랑말 운반"] = {
384540,
},
["킬피 소환"] = {
384541,
},
["[DNT] Become Teera"] = {
384542,
},
["아늑한 모피"] = {
384543,
},
["염소 박치기 밀쳐내기"] = {
384545,
},
["염소 박치기 강제 시전"] = {
384546,
},
["킬피에게 줄 해산물 보유"] = {
384549,
},
["[DNT] Maintain Summon Teera Vehicle"] = {
384551,
},
["용 조련술 속성 구성 만들기"] = {
384557,
},
["[DND] Banner Planted Credit"] = {
384559,
},
["스스로 먹기"] = {
384561,
},
["[DNT] Forge Inspection"] = {
384562,
},
["비룡파괴자의 유연성"] = {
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
["바다 괴물 소환"] = {
384574,
},
["Periodic Damage - Generic [DNT]"] = {
384576,
},
["[DNT] Near the Dim Forge"] = {
384578,
},
["죽음의 돌풍"] = {
384650,
384654,
},
["Dummy ping [DNT]"] = {
384582,
384593,
386358,
401259,
},
["꺾이지 않는 결의"] = {
384583,
384986,
},
["Greet Kilpi [DND]"] = {
384586,
},
["자라딘 망치"] = {
384587,
},
["[DND] Summon Planted Banner"] = {
384592,
},
["칸수호병의 피"] = {
384598,
384605,
},
["대마법 폭탄"] = {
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
["달팽이 운반"] = {
384606,
},
["Tier 1 Rank Testing (DNT)"] = {
384609,
},
["Conversation: Wrathion Getting Ready [DNT]"] = {
384610,
},
["화려한 용 조각상"] = {
384618,
},
["시간의 역류"] = {
384617,
},
["Channel: Water Spout and Earth Spikes [DNT]"] = {
384619,
},
["꽥꽥 공격"] = {
384621,
},
["새끼용 쓰다듬기"] = {
384627,
},
["우두머리의 명령"] = {
384629,
},
["짓밟는 발굽 속도 지대"] = {
384639,
},
["강습 부대"] = {
384660,
384677,
},
["그라니스의 인내하는 비늘"] = {
434270,
},
["광폭화: 광기"] = {
384668,
},
["[DNT] Cosmetic - Sleep Zzz"] = {
384670,
1236801,
1236823,
},
["광폭화: 밀림의 추적자"] = {
384671,
},
["퍼져가는 부식"] = {
384672,
},
["Belongings Acquired [DNT]"] = {
384676,
},
["Totem Acquired [DNT]"] = {
384681,
},
["드라코니움 광맥"] = {
384688,
},
["각개 격파"] = {
384689,
384691,
403549,
403727,
},
["녹아내린 드라코니움 광맥"] = {
384690,
},
["세레바이트 광맥"] = {
384692,
},
["풍부한 드라코니움 광맥"] = {
384693,
},
["대장기술 전문화 습득"] = {
384695,
},
["수정의 포효"] = {
384697,
},
["연금술 전문화 습득"] = {
384700,
},
["마법부여 전문화 습득"] = {
384701,
},
["기계공학 전문화 습득"] = {
384702,
},
["약초채집 전문화 습득"] = {
384703,
},
["보석세공 전문화 습득"] = {
384705,
},
["무두질 전문화 습득"] = {
384708,
},
["재봉술 전문화 습득"] = {
384709,
},
["[DNT] Check Summon Artisan's Courier"] = {
384712,
},
["[DNT] Summon Lava Snail"] = {
384714,
440027,
},
["깃털로 뒤덮임"] = {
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
["폭풍 부하 소환"] = {
384727,
384729,
},
["고급, 이름 변경 필요"] = {
384731,
},
["일반, 이름 변경 필요"] = {
384732,
},
["영웅, 이름 변경 필요"] = {
384733,
},
["Smoky poof - Self [DNT]"] = {
384734,
},
["[DNT] Ping Boss"] = {
384737,
412759,
},
["글라이더"] = {
384739,
387566,
401643,
},
["전방 추진기"] = {
384745,
},
["천둥술사 소환"] = {
384757,
},
["[DNT] Mirror Image"] = {
384762,
427424,
1217313,
},
["버려진 장난감 운반"] = {
384769,
},
["버려진 장난감 내려놓기"] = {
384770,
},
["Wild Arcana Summon (DNT)"] = {
384771,
384772,
},
["사망 시 - 마법 폭주 발동"] = {
384774,
},
["가마솥 연구자"] = {
384785,
384786,
384788,
},
["다크문 카드 모으는 중"] = {
384787,
},
["서슬 퍼런 파편"] = {
384790,
385638,
388998,
},
["연사"] = {
384791,
388909,
400456,
},
["Death - instant - self [DNT]"] = {
384793,
},
["깜짝 누에"] = {
384794,
385116,
},
["사냥꾼의 회피"] = {
384799,
},
["북 수리 중"] = {
384800,
384814,
},
["공명하는 열쇠"] = {
384802,
},
["[DNT] Ping Soldier to Attack"] = {
384805,
},
["관용의 인장"] = {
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
["음식 장난"] = {
384816,
},
["놀아줌"] = {
384817,
},
["연관성 확인"] = {
384818,
},
["Slime Chest [DNT]"] = {
384819,
},
["Darkmoon Card Credit"] = {
384822,
},
["하늘기수의 연민"] = {
384824,
388376,
},
["하이에나 부르기"] = {
384827,
384929,
385435,
394536,
394540,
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
["물고기 때리기!"] = {
384853,
384854,
},
["[DND] Enchanted"] = {
384856,
},
["[DNT] Curious Glyph. Remove Item and Cancel Aura (MJS)"] = {
384857,
},
["보주 탄막"] = {
384858,
384859,
384860,
},
["폭풍쇄도 토템"] = {
384881,
384888,
386427,
386915,
},
["폭풍쇄도 번개"] = {
384883,
},
["Overcharged Tesla Coil Active [DND]"] = {
384884,
},
["동력선 절단"] = {
384885,
384886,
384887,
},
["그럴싸하게 현실적인 전력선"] = {
447366,
},
["질주 사격"] = {
384896,
384898,
384900,
},
["자비의 문장"] = {
384897,
},
["연발 뼈 화살"] = {
384899,
},
["Create Book [DNT]"] = {
384912,
404486,
},
["배상"] = {
395081,
},
["Nesingwary Conversation Trigger [DNT]"] = {
384915,
},
["숨막힘 I"] = {
384923,
},
["숨막힘 II"] = {
384925,
},
["피락 감금됨"] = {
384928,
},
["[DND] Banner Target"] = {
384932,
},
["폭포 소금쟁이호 소환, 자가 초기화"] = {
384937,
},
["대응"] = {
384938,
391956,
},
["숨막힘 II 취소"] = {
384939,
},
["Slime Spawn Aura (Dummy)"] = {
384950,
},
["Slime Spawn Aura Remove Stack (Dummy)"] = {
384951,
},
["용 비행 경로 왕좌로"] = {
384954,
392402,
},
["녹색용 소환"] = {
384955,
},
["[DNT] Crates Visual"] = {
384956,
},
["독기의 씨앗"] = {
384957,
395247,
395249,
},
["[DNT] Attach Rope to Hornswog"] = {
384959,
},
["펄럭이는 깃털"] = {
384967,
},
["펄럭이는 깃털 밀쳐내기"] = {
384968,
},
["우레와 같은 말"] = {
384969,
},
["냄새가 진동하는 고기"] = {
384970,
},
["[DNT] Trigger Ruriq to Despawn"] = {
384983,
},
["Conversation Cleanup [DNT]"] = {
384985,
},
["청동용 소환"] = {
384990,
},
["맛 좋은 수프"] = {
384998,
},
["결의의 시험"] = {
385002,
},
["대지 주입"] = {
385004,
407679,
407693,
},
["Near Garden Water [DNT]"] = {
385018,
},
["부정한 이빨"] = {
385024,
},
["기계의 신속"] = {
385030,
},
["하늘빛 강화"] = {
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
["오딘의 격노 보조 무기"] = {
385061,
},
["냉기에서 대지로 도약 돌진"] = {
385066,
},
["대지에서 냉기로 도약 돌진"] = {
385067,
},
["새끼용 돌보기"] = {
385070,
},
["평온한 나날 유지"] = {
385087,
},
["비전 사진 모드"] = {
385089,
},
["평온한 나날"] = {
385091,
452656,
},
["투스카르 토템 소환 - 음향 전용"] = {
385094,
397396,
},
["비전 \"셀카\""] = {
385095,
},
["바람폭발 보주"] = {
385096,
},
["천둥의 여진"] = {
385099,
},
["[DNT] Lava Beam"] = {
385101,
396755,
},
["기계 차기"] = {
385105,
},
["지진의 첨탑"] = {
385109,
385124,
385147,
385158,
395242,
},
["Eagle Carrying Duckling [DNT]"] = {
385110,
},
["지옥폭풍 유지"] = {
385112,
},
["톨루키 소환"] = {
385113,
385114,
},
["[DNT] Ping Image"] = {
385117,
},
["[DNT] Proc Combat Ping Image"] = {
385118,
},
["거울 환영"] = {
385119,
},
["비전 공기"] = {
385121,
},
["고요한 태풍"] = {
385123,
},
["고요한 태풍 유지"] = {
385128,
},
["질서의 문장"] = {
385129,
},
["Arcane Air Area Trigger (DNT)"] = {
385132,
},
["얼음왕관 유지"] = {
385136,
},
["고대 용직조 베틀"] = {
385139,
385150,
},
["불타는 하늘 유지"] = {
385152,
},
["뒤틀린 황천 유지"] = {
385162,
},
["영원한 서리"] = {
385167,
},
["[DNT] Summon Warden"] = {
385175,
},
["Ancient Dragonweave Loom Credit"] = {
385180,
},
["제압의 개굴개굴"] = {
385181,
385187,
},
["다기 세트 들고 있음"] = {
385184,
1232522,
},
["눈덩이"] = {
385189,
396678,
396682,
396686,
404554,
},
["눈뭉치 밀쳐내기"] = {
385195,
},
["현재 미구현"] = {
385196,
},
["붐티르 로켓 재료 목록"] = {
385201,
},
["심연의 속삭임"] = {
456595,
},
["운명의 속삭임"] = {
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
["맹렬한 바람 초기 밀쳐내기"] = {
385237,
},
["비행 경로 지점: 흑요석 성채"] = {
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
["서판 들고 있음"] = {
385244,
406947,
},
["찌릿찌릿한 소용돌이 시선 고정"] = {
385245,
},
["[DNT] Despawn Geode"] = {
385259,
},
["충만한 공세"] = {
385263,
},
["[DNT] Lava Beam Counter"] = {
385268,
385278,
385279,
},
["바람의 점증 기절"] = {
385269,
},
["[DNT] Respawn Counter"] = {
385271,
},
["[DNT] Kill Credit (Flowery)"] = {
385272,
},
["강단 암호"] = {
385274,
},
["공 들기"] = {
385275,
},
["폭탄 통 운반"] = {
385289,
},
["마법의 눈썰매"] = {
385298,
},
["Item Purchase Credit [DNT]"] = {
385299,
},
["이빨 덫"] = {
385302,
385303,
393864,
393865,
393867,
},
["장비 재제작"] = {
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
["용비늘 원정대의 원정 천막 펼치기"] = {
385333,
},
["Stealth Trigger (DNT)"] = {
385334,
},
["후식 창조"] = {
385337,
},
["신비한 공포"] = {
385341,
},
["신비한 발구르기"] = {
385344,
},
["[DNT] Hearthstone Bind Reporting"] = {
385345,
},
["치유탄"] = {
385350,
},
["수정 티탄 신호"] = {
385357,
},
["근원으로 하강"] = {
385362,
},
["Make Gem [DNT]"] = {
385364,
385381,
},
["왜곡술사의 차원문"] = {
385365,
385366,
385367,
},
["축복 무효화"] = {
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
["비전 정지장"] = {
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
["시간 건너뛰기"] = {
409464,
},
["Knockback Small [DNT]"] = {
385385,
},
["정찰병 토물 소환"] = {
385388,
},
["다리 강타"] = {
385390,
},
["요동치는 시간"] = {
385397,
},
["[DNT] Chance to Hiccup"] = {
385398,
},
["칸수호병 1 소환"] = {
385400,
},
["신앙의 정념"] = {
385416,
},
["[DNT] Alter Time Poof Visual"] = {
385418,
},
["방어 보주 만들기"] = {
385419,
},
["파괴자의 광란"] = {
385699,
},
["기민함의 문장"] = {
385425,
},
["완고함"] = {
385427,
},
["[DNT] Defense Orb Creation"] = {
385428,
},
["비전의 생명력"] = {
385429,
},
["비전 골렘 공격"] = {
385431,
},
["비전의 행운"] = {
385444,
},
["대장장이 적성!"] = {
385448,
385454,
},
["연금술사 적성!"] = {
385452,
385453,
},
["마법부여사 적성!"] = {
385455,
385458,
},
["지도 폭탄"] = {
385456,
385651,
},
["Sword Rested on Shoulder [DNT]"] = {
385457,
},
["기계공학자 적성!"] = {
385459,
385592,
},
["약초채집꾼 적성!"] = {
385460,
385599,
},
["Storm Punch [DNT]"] = {
385461,
},
["주문각인사 적성!"] = {
385465,
385596,
},
["Ping Warpcaster Delandra"] = {
385466,
},
["마나 지룡 소환"] = {
385467,
},
["멀록콥터 탑승"] = {
385468,
},
["[DNT] Maintain Summons - Murloc Hopper"] = {
385470,
},
["왜곡술사 델란드라 소환"] = {
385471,
},
["퀘스트 정리"] = {
385474,
386068,
431759,
},
["이성을 찾는 중..."] = {
385477,
},
["그늘진 성역에서 루네다인 비행 경로 [개인용]"] = {
385480,
},
["무기에 기대어 쉬기"] = {
385485,
},
["[DNT] Summon - Murloc Hopper"] = {
385487,
},
["[DNT] Quest Complete: Send Event"] = {
385488,
},
["창조된 새끼용 컵케이크 던지기"] = {
385491,
},
["코발트 따라잡기"] = {
385494,
},
["폭풍 폭격꾼 소환"] = {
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
["폭발하는 수정"] = {
386783,
},
["짓밟는 발굽"] = {
385533,
392908,
},
["셀로르무의 도움"] = {
385534,
385535,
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
["라자게스가 가까이 있음"] = {
385565,
},
["[DNT] Teera Repelling Wind AI Aura"] = {
385566,
},
["티탄의 감옥"] = {
385570,
},
["제압 연마"] = {
385571,
},
["필사의 일격 연마"] = {
385573,
},
["뇌우의 날개"] = {
471565,
},
["고대 구체"] = {
385781,
},
["보석세공인 적성!"] = {
385586,
385593,
},
["가죽세공인 적성!"] = {
385587,
385594,
},
["광부 적성!"] = {
385588,
385595,
},
["무두장이 적성!"] = {
385589,
385597,
},
["재봉사 적성!"] = {
385590,
385598,
},
["전문 수습생"] = {
385614,
},
["20%의 생명력"] = {
385617,
419973,
},
["원시술사 소환"] = {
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
["결의의 오라"] = {
385633,
},
["PvP Flare Gun (DNT)"] = {
385637,
385642,
385647,
385653,
},
["신속한 복수의 오라"] = {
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
["온아라의 은총"] = {
385665,
},
["[DNT/Unused] Present Dagger"] = {
385694,
},
["완전한 몰입"] = {
385696,
390148,
1246922,
1249540,
1331597,
},
["[DNT/Unused] Present Watering Can"] = {
385705,
},
["강렬한 집중"] = {
385709,
},
["폭풍의 반향"] = {
385714,
},
["[DNT] Ping - Deathwing Dead"] = {
385715,
},
["Knockback Area Trigger Aura"] = {
385717,
},
["무자비한 약탈자"] = {
385718,
470068,
470070,
},
["터질 듯한 주머니"] = {
385720,
},
["간식 창조"] = {
385721,
},
["고요한 폭풍"] = {
385722,
385727,
},
["신앙의 철옹성"] = {
385724,
385726,
},
["정령 우두머리 처치 강제 시전"] = {
385729,
},
["간식 소환"] = {
385730,
},
["정령 우두머리 처치 오라"] = {
385731,
},
["슈우우웅!"] = {
385732,
1257917,
},
["Kill Random Target"] = {
385733,
},
["협공 사살"] = {
385739,
389879,
},
["[DNT] Flight Over - Murloc Hopper"] = {
385741,
},
["분노의 허기"] = {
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
["창조된 멧돼지 사탕 던지기"] = {
385760,
},
["Furious Dragon Ping Djaradin"] = {
385780,
},
["탁자 뒤집기"] = {
385782,
385790,
},
["헝클어진 꼬리털"] = {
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
["사냥용 활"] = {
391194,
391213,
391214,
391216,
391994,
},
["격렬한 돌개바람"] = {
385805,
388046,
},
["발드라켄으로 순간이동"] = {
385808,
408574,
408746,
},
["질병과 고통"] = {
385815,
},
["마력 표시 무효화"] = {
385829,
},
["Send Event: Summon Mana Wyrm"] = {
385837,
},
["Captain Exposition Flavor [DNT]"] = {
385839,
},
["신비한 용기"] = {
385841,
},
["비전 등화기"] = {
385844,
385845,
385846,
385847,
397091,
},
["물고기 방생"] = {
385852,
392828,
},
["공중 물고기 투하"] = {
385853,
},
["Extra Button [DNT]"] = {
385854,
},
["[DNT] Professions Onboarding Skip"] = {
385855,
},
["생선 화살"] = {
385859,
385861,
386167,
386339,
386557,
},
["독성 복어 폭발"] = {
385862,
},
["경계하는 폭풍장이"] = {
385863,
385866,
385873,
},
["신비한 복어 폭발"] = {
385865,
},
["머키 물거품"] = {
385867,
},
["아즈멀록의 돌진"] = {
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
["부서진 첨탑"] = {
388333,
},
["Weekly Blocker Aura [DNT]"] = {
385880,
},
["매복 덤불"] = {
385882,
},
["난공불락"] = {
385888,
385890,
1285847,
},
["동요한 수습생"] = {
385894,
385895,
385896,
},
["대지의 파멸"] = {
385898,
385913,
},
["Kill Credit: Injured Whelp Interact"] = {
385900,
},
["[DNT] Summon Companions"] = {
385901,
},
["수정 질병"] = {
433768,
433786,
},
["[DNT] Ready2HL Arms only"] = {
385904,
},
["나무 수액"] = {
385908,
385932,
},
["폭풍우 유지"] = {
385910,
},
["눈폭풍 유지"] = {
385915,
},
["땅의 발구르기"] = {
397219,
},
["나 혼자만 춤추기"] = {
385917,
},
["Grow and Image (DNT)"] = {
385918,
},
["춤추는 별"] = {
385919,
385921,
},
["경계하는 거수"] = {
385920,
385922,
385927,
},
["힘의 흐름"] = {
385923,
462309,
},
["[DNT] Murloc Pilot Attire"] = {
385924,
},
["모래 폭풍 유지"] = {
385926,
},
["떨어지는 재"] = {
385928,
},
["떨어지는 재 유지"] = {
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
["Projectile Propulsion Pinion Windup (DNT)"] = {
385943,
},
["Spawn Chest Missile [DNT]"] = {
385944,
},
["후추 망치"] = {
385945,
},
["종극: 검은 화약"] = {
385948,
},
["종극: 절개"] = {
385949,
},
["종극: 파열"] = {
385951,
},
["무효화의 방벽"] = {
385955,
},
["하늘빛 보관소 입구로 통하는 차원문"] = {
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
["주입: 냉기"] = {
385972,
},
["지맥 감염"] = {
385975,
},
["천둥의 소용돌이"] = {
385980,
385986,
},
["주입: 대지"] = {
385982,
},
["주입: 부패"] = {
385984,
},
["주입: 티탄"] = {
385985,
},
["비전력 발산"] = {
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
["짓밟는 발굽 속도 강화 효과"] = {
385992,
},
["드러내는 오큘라러스"] = {
385993,
},
["드러내는 용의 눈"] = {
385994,
},
["칸수호병 2 소환"] = {
386004,
},
["칸수호병 3 소환"] = {
386005,
},
["Trigger Self and Summons + Phase Shift"] = {
386006,
},
["골록 서핑보드"] = {
386010,
386048,
},
["방패 전문화"] = {
386011,
},
["격렬한 분산"] = {
386019,
386021,
},
["불안정한 돌풍"] = {
386022,
},
["인내하는 방어"] = {
386027,
},
["상어 변장"] = {
386032,
},
["상어다!!"] = {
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
["대규모 주입"] = {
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
["깃 뽑기"] = {
386066,
},
["소환물 소환 해제 신호"] = {
386069,
},
["방패 돌격 연마"] = {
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
["새끼용 컵케이크"] = {
386089,
},
["마력 확장"] = {
386090,
},
["[DNT] Teera Stop Jumping AI Aura"] = {
386091,
},
["불꽃꽥꽥이 한 입 주기"] = {
386094,
},
["교묘한 매서운 티탄송곳니 소환"] = {
386098,
},
["교묘한 폭풍우 도마뱀 소환"] = {
386099,
},
["Summon Expanding Bunny"] = {
386100,
},
["하피의 징표"] = {
386103,
},
["잊힌 티르의 고서"] = {
386104,
},
["Mod Scale +25% [DNT]"] = {
386109,
},
["교묘한 깊은물 도롱뇽 소환"] = {
386114,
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
["교묘한 원시 하늘공포 소환"] = {
386143,
},
["Create Letter [DNT]"] = {
386145,
449299,
},
["대규모 음식 창조"] = {
386146,
},
["마력 섭취"] = {
386148,
},
["교묘한 절벽살이 보르퀸 소환"] = {
386151,
},
["룬 읽기"] = {
386161,
386169,
386171,
386189,
386190,
},
["비전력 수송"] = {
386162,
},
["교묘한 무성히 자란 가시꽃 소환"] = {
386166,
},
["영혼 제압"] = {
386170,
},
["아나이힐란 훈련"] = {
386174,
386176,
},
["지역 무효화"] = {
386183,
},
["[DNT]Dapper"] = {
386184,
387454,
424711,
},
["악마의 지식"] = {
386185,
},
["[DNT] Tell Summoner to Shoot Bird"] = {
386186,
},
["그릇 열기"] = {
386193,
},
["네싱워리 속사"] = {
386197,
},
["지옥과 강철"] = {
386200,
},
["Eagle Free of Primalist [DNT]"] = {
386205,
},
["동굴석"] = {
386215,
},
["[DNT] Answer Correct"] = {
386218,
},
["힘 무효화"] = {
386220,
387592,
389103,
},
["Tormented [DNT]"] = {
386221,
},
["번개 곤봉"] = {
386227,
},
["원시 추출: 화염"] = {
386230,
},
["Crossing Fate - Quest Launch [DNT]"] = {
386231,
},
["2h Combat Ready - Quest Vis (DNT)"] = {
386236,
},
["It's Just A Coin, What Could it Cost? - Quest Launch [DNT]"] = {
386241,
},
["등딱지 세척"] = {
386249,
},
["해방된 동굴석"] = {
386250,
},
["시카르 훈련"] = {
386257,
},
["영혼 발화"] = {
386265,
},
["소금에 절인 생선 조각"] = {
386278,
},
["[DNT] Summon Honey Plum"] = {
386281,
386314,
},
["Kit Auras Removed [DNT]"] = {
386282,
},
["촉진화"] = {
386283,
399241,
},
["Slyvern Kit Jump [DNT]"] = {
386288,
},
["[DNT] 풀어주기"] = {
386290,
},
["메리스라의 축복"] = {
386304,
386326,
1256577,
1256579,
1256682,
1256689,
},
["폭발성 방벽"] = {
386312,
},
["고양이의 호기심"] = {
386318,
395172,
},
["[DNT] Cancel Blessing of Merithra"] = {
386321,
},
["\"조준\" 사격"] = {
386325,
},
["용사의 보루"] = {
386328,
},
["모래 환영"] = {
386334,
},
["Hit Self With Fruit [DNT]"] = {
386343,
},
["오닉스 유산"] = {
386348,
},
["피의 너울"] = {
386357,
},
["Polymorphic Encyclopedia Cosmetic"] = {
386362,
393779,
},
["Channel: Read Floating Book (Dragon) Inherits Effects [DNT]"] = {
386369,
},
["네 번째 야생의 비전구체 능력 선택"] = {
386373,
},
["성난 부르짖음!"] = {
386374,
},
["물결을 타고"] = {
386382,
},
["어디로든 차원문"] = {
386384,
448127,
1247405,
},
["깨어나는 해안으로 통하는 차원문"] = {
386385,
393331,
393335,
},
["온아라 평야로 통하는 차원문"] = {
386386,
},
["탈드라서스로 통하는 차원문"] = {
386388,
},
["활성화된 지역으로 통하는 차원문"] = {
386390,
},
["모래 환영 사망"] = {
386391,
},
["Fishing (Mysterious Fisher Pole + Default  Bobber) [DNT]"] = {
386392,
},
["역전의 용사"] = {
386394,
386397,
456447,
457965,
457966,
},
["아이템 파괴: 충만한 비전력 그릇"] = {
386395,
},
["Dragonwhelp Carry Dragonfruit [DNT]"] = {
386406,
},
["Dragonwhelp Wear Hat: Explorer's League [DNT]"] = {
386407,
},
["후추고기"] = {
386412,
},
["매콤한 생선"] = {
386420,
},
["각종 물풀"] = {
386421,
},
["묵직한 지방 덩어리"] = {
386422,
},
["나파의 유명 차"] = {
386423,
},
["몹시 뜨거운 범고래 젖"] = {
386424,
},
["며루치"] = {
386425,
},
["자그마한 거대괴수 뼈"] = {
386426,
},
["[DNT] Teera Energize"] = {
386428,
},
["[DNT] Maruuk Energize"] = {
386429,
},
["산란기"] = {
386430,
},
["[DNT] Centaur Spirits Max Energy Aura"] = {
386431,
},
["그라니스 능력 선택"] = {
386432,
},
["바람노래 오라"] = {
386433,
},
["쇠뇌 추적"] = {
386434,
},
["공동체 잔치"] = {
386441,
388961,
},
["구르는 용암"] = {
386443,
},
["Ballista Bolt VFX [DNT]"] = {
386450,
},
["지룡 구멍 생성기 순간이동"] = {
386453,
},
["꿀자두 운반 중"] = {
386458,
},
["[DNT] Spawn Honey Plum Randomly Nearby"] = {
386472,
},
["태고의 쇄도"] = {
386474,
387622,
396484,
408686,
},
["격렬한 울분"] = {
386477,
386478,
},
["손가락 찔림!"] = {
386481,
},
["KC: Destroy Totem Placed [DNT]"] = {
386484,
},
["고대 차원문"] = {
386485,
},
["약 투여"] = {
386489,
},
["운수 대통의 비전"] = {
386494,
},
["쇠뇌 조준"] = {
386496,
},
["덩치 큰 키눅"] = {
386505,
},
["Destroy Wagon [DNT]"] = {
386512,
},
["치명적인 비전력"] = {
386513,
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
["용학살자 창"] = {
386530,
386538,
},
["[DNT] EAB Area Trigger"] = {
386531,
},
["[DNT] Frost Shield"] = {
386550,
},
["[DNT] Summon Teera Vehicle"] = {
386552,
},
["폭풍 승천"] = {
386558,
},
["타이반 타기"] = {
386560,
},
["풍파를 겪은 탐험가의 지팡이 - 가속"] = {
386570,
},
["작살 적용 단추"] = {
386573,
},
["비전 정수 선택"] = {
386574,
},
["[DNT] Reaching Enflightenment"] = {
386576,
392965,
},
["작살 제거 단추"] = {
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
["잿빛 깃털 아뮬렛"] = {
386605,
},
["마귀의 천벌"] = {
386601,
386702,
},
["절박한 서약"] = {
386619,
},
["잿빛 깃털"] = {
386622,
450813,
},
["Cosmetic: Slow Fly (20%) [DNT]"] = {
386626,
},
["Challenge Defender [DNT]"] = {
386629,
},
["정화 토템 소환"] = {
386636,
},
["Keep Totem Handy [DND]"] = {
386637,
412503,
},
["시체 정화"] = {
386639,
},
["Turning the Wheel - Quest Launch [DNT]"] = {
386641,
},
["Fate's Finale - Quest Launch [DNT]"] = {
386642,
},
["상급 추방"] = {
386651,
},
["어둠의 협의"] = {
386659,
},
["분출의 균열"] = {
439021,
},
["차량 오라 들기"] = {
386663,
},
["악마의 영액"] = {
386664,
},
["[DNT]Centaur Spirits Fight Area Visual"] = {
386668,
},
["기후의 쇄도"] = {
386669,
386673,
386706,
},
["극성 유지"] = {
386674,
},
["Fishing (Abu'Gar Pole + Boat Bobber) [DNT]"] = {
386676,
},
["양전하 충전"] = {
386677,
406900,
440370,
},
["자석 활성화"] = {
386681,
},
["[DNT]Lord Basilton Summon Zone Aura Version"] = {
386683,
},
["[DNT]Lord Basilton Guardian Zone Aura Version"] = {
386684,
},
["단골 기부자"] = {
386686,
},
["시카르의 단결"] = {
386687,
},
["탐식의 맹약"] = {
386689,
},
["[DNT] Trade Duck for Orchestrion"] = {
386695,
},
["원시 소집"] = {
396480,
396491,
396498,
396505,
},
["물고기 머리"] = {
386717,
386764,
},
["든든한 간식"] = {
386725,
},
["[DNT] 10FX Ice Beam -> STATE_OMNI"] = {
386727,
},
["툴툴이 먹이 주기"] = {
386728,
},
["툴툴이 간식"] = {
386729,
},
["Wounded Centaur [DNT]"] = {
386736,
},
["초강력 충격"] = {
386737,
},
["새끼 수달 오라"] = {
386740,
},
["[DNT] Summon Rift - 5a - Arakkoa"] = {
386742,
},
["생선 고기"] = {
386750,
386767,
},
["[DNT] Summon Rift - 1c - Quillboar"] = {
386751,
},
["[DNT] Summon Rift - 5b - Arakkoa + Timeling"] = {
386753,
},
["생선 몸통"] = {
386758,
386769,
},
["빙결의 한기"] = {
386763,
},
["파편가죽 투사 애완동물"] = {
386772,
},
["[DNT] Spawn Kazoo Orchestrion"] = {
386779,
},
["탈수한 수달 운반"] = {
386780,
},
["탈수에 걸린 새끼 오투크 내려놓기"] = {
386784,
386788,
},
["공포에 질려 제자리에서 떰"] = {
386785,
},
["수분이 충분해진 새끼 오투크 내려놓기"] = {
386789,
},
["벼.락.치.기."] = {
386793,
},
["Channel: Carry Explorers League Supplies (Crate,Barrel,Jug,Scrolls) [DNT]"] = {
386797,
},
["숨겨진 생명체 생성 - 이벤트 001"] = {
386803,
},
["생명력 50% 감소"] = {
386804,
},
["니트로 추진기 과부하"] = {
386806,
},
["자유 낙하"] = {
386819,
424277,
},
["조리그 동행"] = {
386822,
},
["충만한 방벽"] = {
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
["산양의 도전"] = {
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
["숨겨진 생명체 생성 - 이벤트 002"] = {
386862,
},
["Work on Molten Ore (Dwarf Male) [DNT]"] = {
386863,
386926,
386935,
386939,
1217587,
},
["잔혹한 동료"] = {
386870,
},
["[DNT] Necromancy Cosmetic Aura"] = {
386871,
386882,
},
["지속 마력 획득"] = {
386873,
387593,
},
["마나꿀꺽어"] = {
386892,
},
["얼음등 둑중개"] = {
386893,
},
["먼지야금이"] = {
386894,
},
["곤봉어"] = {
386895,
},
["라카무크 베도라치"] = {
386896,
},
["추가 그물 해제"] = {
386897,
},
["Net 04 Timer Aura [DNT]"] = {
386904,
},
["예, 주방장님!"] = {
386907,
386908,
},
["돌멩이 차기"] = {
386909,
},
["격동의 번개"] = {
386918,
386919,
},
["고통의 부패"] = {
386922,
},
["Channel: Work on Molten Ore (Dwarf Male) [DNT]"] = {
386924,
},
["[DNT] Play Kazoo Song"] = {
386925,
},
["수프 젓기"] = {
386933,
386934,
},
["막힘 뚫기"] = {
386936,
},
["[DNT] Bakar Pet"] = {
386944,
},
["오리 도약"] = {
386955,
387030,
},
["신성의 성전사"] = {
386967,
403665,
},
["타이반에게 명령 취소"] = {
386970,
},
["[DNT] Impact"] = {
386983,
1321838,
},
["Cosmetic - Holding a Tiny Stick"] = {
386987,
},
["증기 압력!"] = {
386989,
387451,
},
["수압!"] = {
386990,
387507,
},
["Cancel Aura - upon quest abandon [DNT]"] = {
386996,
},
["임프 어미의 서약"] = {
387541,
},
["Cosmetic - Throw Stick [DNT]"] = {
387007,
},
["플레이어 감지 파동"] = {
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
["켄타우로스 잡아당기기"] = {
387020,
},
["켄타우로스 광선 잡아당기기"] = {
387031,
},
["[DNT] Awakened"] = {
387033,
},
["[DNT] Area Trigger - Flavor Conversation - Gelikyr Post - Flight Master"] = {
387034,
},
["노쿠드의 분노"] = {
387039,
389947,
},
["열성적인 깜빡임"] = {
387044,
},
["새끼 보르퀸 운반"] = {
387053,
},
["게 저녁"] = {
387054,
},
["Mob Channel[DNT]"] = {
387055,
},
["용나귀 내려놓기"] = {
387057,
},
["사나운 바람의 가방"] = {
387094,
387117,
},
["지원의 통솔력"] = {
387069,
},
["단호한 통솔력"] = {
387074,
},
["통솔력"] = {
387076,
},
["대흑마법사의 대계"] = {
387084,
},
["제물 연마"] = {
387093,
},
["씁쓸껍질 소라게 밟기"] = {
387104,
},
["씁쓸껍질 소라게 오라"] = {
387105,
},
["[DNT] Supplies Destroyed"] = {
387107,
1272250,
},
["조종사 소환"] = {
387114,
},
["갉작이 소환"] = {
387116,
},
["대화 시작, 1A 및 1B 완료"] = {
387119,
408249,
},
["대화 시작, 1A 및 1B 수락"] = {
387120,
},
["창조된 방벽"] = {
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
["창병 부대 소환"] = {
387131,
387132,
387133,
},
["무거운 기둥 옮기기"] = {
387137,
},
["무거운 잔해 옮기기 취소"] = {
387138,
},
["기둥 옮기기"] = {
387139,
},
["토템의 과부하"] = {
387145,
387147,
},
["재로 화하라"] = {
387153,
},
["분노의 악마불"] = {
387166,
},
["성약의 단의 은혜"] = {
387617,
},
["악마의 잿불"] = {
387173,
},
["Steamy [DNT]"] = {
387175,
},
["지친 용뿔두꺼비 내려놓기"] = {
387182,
},
["용뿔두꺼비 굴리기"] = {
387183,
},
["[DNT] Bone Piles Visual"] = {
387190,
},
["바람 조각"] = {
387193,
387194,
},
["집행인의 격노"] = {
1265570,
1265575,
},
["[DNT] Brazier Visual"] = {
387197,
},
["거창한 은혜"] = {
387198,
},
["스트루나란의 폭풍우"] = {
387199,
},
["야성의 불꽃"] = {
387201,
},
["격렬한 각성"] = {
387202,
},
["[DNT] Self Heal 100%"] = {
387203,
},
["달빛이 소환"] = {
387204,
},
["부리 분쇄"] = {
387205,
},
["표본 채취"] = {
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
["물 감전"] = {
468661,
},
["청동 가속"] = {
387222,
},
["원시의 인내"] = {
387225,
},
["역동의 유동성"] = {
387230,
},
["꿈 화살"] = {
419520,
419521,
425290,
425291,
},
["우아한 발걸음"] = {
387240,
},
["Apply Visual Until Canceled"] = {
387242,
},
["므오옳 그오옳"] = {
387243,
},
["우아한 탈출"] = {
387254,
387256,
},
["얼음 부수는 중..."] = {
387258,
},
["결집 완료"] = {
387262,
473165,
},
["콜다라의 유산"] = {
387270,
},
["Tauren Female - Holding Duck [DNT]"] = {
387272,
},
["Throw Infused Egg [DNT]"] = {
387274,
},
["혼돈의 화신"] = {
387275,
},
["줄 감기 적용 버튼"] = {
387292,
1263606,
},
["가능성의 분노의 다리싸개"] = {
387334,
},
["정령 핵 던지기"] = {
387309,
},
["집중 상태"] = {
387336,
},
["매서운 강타"] = {
387341,
387344,
},
["땅의 가시"] = {
387343,
},
["Turn-In Ping Summons [DNT]"] = {
387358,
},
["수프를 위한 고기"] = {
387361,
387367,
387370,
},
["주입된 물방울"] = {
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
["세레바이트 작살 머리"] = {
387375,
},
["[DNT] Teera RP Visual"] = {
387376,
},
["시장 천막 펼치기"] = {
387382,
},
["[DNT] Gracus' Children"] = {
387389,
},
["Autolevel up to 68 (DNT)"] = {
387404,
},
["굶주린 새끼용 차량 타기 역순 시전"] = {
387405,
},
["분출하는 대지"] = {
387410,
395057,
},
["[DNT] Sewing Hat"] = {
387415,
},
["Buff Clearer [DNT]"] = {
387421,
},
["영혼 각성"] = {
387428,
387438,
},
["더럽혀진 포효"] = {
387429,
},
["지옥 서약단"] = {
387432,
387437,
},
["떨어지는 물"] = {
387442,
},
["[DNT] Ping Soldiers to Final Locations"] = {
387443,
},
["[DND] Balloon Control"] = {
387444,
},
["[DNT]Falling Water - Targeting"] = {
387446,
},
["역사 돌아보기"] = {
387448,
387449,
387453,
387498,
},
["[DNT] Summon Falling Water"] = {
387450,
387470,
},
["크고 날카로운 이빨"] = {
387473,
},
["Teleport to Safe Loc (DNT)"] = {
387489,
387499,
387505,
},
["안토란 병기"] = {
1250921,
1251000,
},
["방어 프로토콜"] = {
387497,
1279669,
},
["창자 당기기"] = {
387500,
416159,
},
["창자 당기기 광선"] = {
387503,
416160,
},
["수프를 위한 생선"] = {
387511,
387514,
387515,
387516,
387517,
387518,
},
["고기의 비"] = {
387513,
},
["[DNT] Otter on Head"] = {
387519,
},
["매서운 걸음"] = {
387520,
},
["책 귀환"] = {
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
["반사의 가죽"] = {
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
},
["텃세"] = {
387554,
473066,
473096,
473110,
},
["Waterbolt: Target Selector [DNT]"] = {
387555,
},
["칼라시 조각칼"] = {
387572,
},
["고블린 자이로콥터 타기"] = {
387575,
387577,
},
["Give Earned Week 1 Credit"] = {
387586,
},
["Dummy ping - pings shrine invis bunny to start precast vfx [DNT]"] = {
387591,
},
["강화된 무쇠나무 작살 손잡이"] = {
387594,
},
["괴저의 분출"] = {
387612,
474085,
474152,
1216242,
},
["경외심 불어넣기"] = {
387631,
},
["봉인된 선고"] = {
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
["광기의 마법 과부하"] = {
387653,
},
["대지를 가르는 도약"] = {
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
["영구 죽은 척하기 (대형 어둠의 피 웅덩이, 애니메이션 없음)"] = {
387665,
},
["Kitten Time Bubble [DNT]"] = {
387666,
},
["[DNT] Cancel Caravan 1"] = {
387676,
393080,
},
["용기수의 사냥"] = {
387678,
388339,
},
["초보자용 기름 수류탄 기록 연구 중"] = {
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
["초보자용 원시 분해 폭탄 기록 연구 중"] = {
387689,
},
["초보자용 중력 변위 장치 기록 연구 중"] = {
387692,
},
["전자석 화살 2000"] = {
388054,
},
["Kneel [DNT]"] = {
387700,
},
["플레이어와 대화"] = {
387701,
387702,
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
["용의 잔 마시기"] = {
387707,
},
["티르의 분노"] = {
387714,
387858,
},
["[DNT] Treemouth defeated"] = {
387709,
},
["조각칼 보유"] = {
387710,
},
["[DNT] Gutshot defeated"] = {
387712,
},
["[DNT] Three bosses defeated"] = {
387713,
},
["이건 좀 아플 거다"] = {
387718,
},
["부는 중"] = {
387724,
387731,
},
["Ping Duckling Summons Universal (This One Works) [DNT]"] = {
387733,
},
["좌석 1 타기 역순 시전 - 켄타우로스 1 구출"] = {
387735,
},
["Eagle VFX [DNT]"] = {
387741,
},
["타이반 부르기"] = {
387744,
},
["Lava Emerge [DNT]"] = {
387747,
},
["[DNT] Cause a Hearth Cast"] = {
387751,
},
["Kill Credit: Historical Event"] = {
387753,
},
["지방덩이의 분노"] = {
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
["유물 추적기 활성화"] = {
387773,
},
["[DND] Jump Credit"] = {
387774,
},
["[DNT] Talk to Freshscale: Random Response"] = {
387776,
},
["통솔의 빛"] = {
387781,
},
["Whirlpool Visual Spell [DNT]"] = {
387785,
},
["재생의 마법"] = {
387787,
},
["이상한 책장"] = {
387789,
387799,
},
["티탄의 조작"] = {
387807,
},
["Timing Aura [DNT]"] = {
387816,
387817,
387818,
387819,
387820,
},
["분리의 베기"] = {
387826,
},
["날치 뼈 부적"] = {
387827,
},
["이스카라 낚시 그물"] = {
387828,
},
["마루크 기력 제어기"] = {
387830,
},
["이스카라 작살"] = {
387831,
},
["이스카라 얼음 도끼"] = {
387832,
},
["빛나는 현무암 팔찌"] = {
387833,
},
["Barrier Cosmetic"] = {
387834,
},
["Barrier Cosmetic Small"] = {
387835,
},
["무쇠나무 작살 손잡이"] = {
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
["응축되는 폭풍"] = {
387849,
387857,
},
["Channel: Commune with Elements [DNT]"] = {
387853,
},
["운명의 방벽"] = {
387854,
387855,
},
["갓 태어난 새끼 당기기"] = {
387860,
},
["번개의 일격"] = {
1238462,
},
["방해의 파동"] = {
387862,
},
["Cosmetic - Beaver Kit Holding a Log [DNT]"] = {
387872,
},
["지옥절단기 밀쳐내기"] = {
387883,
},
["치유사 셀베크 소환"] = {
387884,
},
["[DNT] Dismount Gerithus"] = {
387887,
},
["절단기 차내기"] = {
387888,
},
["사냥대장의 전술"] = {
387889,
387890,
},
["그라쿠스의 자손"] = {
387892,
},
["대참사"] = {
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
["수호물"] = {
387899,
1238899,
},
["Ingot Leaves - Condition Check [DNT]"] = {
387901,
},
["Consume Primal Deconstruction Charge Q2 On Fail (DNT)"] = {
387908,
},
["천공의 돌개바람"] = {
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
["잔존하는 깨달음"] = {
387927,
},
["Artifact Fragments (DNT)"] = {
387929,
},
["운명의 티끌"] = {
387936,
},
["[DNT] Check for Quest"] = {
387938,
},
["주문 무효화"] = {
387939,
},
["주문 무효화 지연 시전"] = {
387940,
},
["전환된 정수"] = {
387943,
387982,
387997,
388029,
388198,
388202,
397431,
},
["건물"] = {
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
["[PH] Wind Proto-Drake"] = {
387948,
},
["천신의 방패"] = {
387955,
},
["곰 투사체 던지기"] = {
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
["천신의 참을성"] = {
387970,
},
["차량 활성화 사다리"] = {
387978,
},
["새끼 운반"] = {
387980,
},
["타이반 타기 취소"] = {
388021,
},
["고대의 가르침"] = {
388023,
},
["고독한 생존자"] = {
388039,
},
["자연의 인내심"] = {
388042,
},
["파수꾼 올빼미"] = {
388045,
},
["[DNT] Waiting for High Five"] = {
388050,
},
["Time Punch: Force Normal [DNT]"] = {
388051,
395734,
},
["하늘매듭 예복"] = {
388061,
388064,
},
["파수꾼의 인지력"] = {
388056,
393774,
393777,
},
["파수꾼의 보호력"] = {
388057,
},
["달려라, 불꽃꽥꽥이! 달려!"] = {
388062,
},
["보관소 룬"] = {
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
["[DNT] Centaur Spirits RP Visual"] = {
388093,
},
["Cosmetic - Stun (no Head Swirl)"] = {
388097,
},
["파괴의 바람"] = {
388101,
},
["[DNT] Out of Bounds - Safe"] = {
388102,
},
["모독의 의식"] = {
388104,
389029,
395680,
},
["[DNT] Gravelord Area Trigger"] = {
388105,
},
["영혼 흉터"] = {
388106,
},
["자주성"] = {
388108,
1261044,
1261108,
},
["지옥불 심장"] = {
388109,
408367,
408372,
408373,
},
["패배의 불행"] = {
388110,
391369,
},
["수단과 방법을 가리지 않고"] = {
388114,
394486,
395020,
395039,
395040,
395041,
395042,
},
["[DNT] Charge to Random Nearby Loc"] = {
388117,
},
["적을 알고 나를 알면"] = {
388118,
},
["하늘감시꾼의 응시"] = {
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
["미끄러운 바위"] = {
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
["타르진의 다음 이야기"] = {
388161,
},
["대물 소환 - 뿔두꺼비 변종"] = {
388162,
},
["[DNT] Hold SOUP"] = {
388164,
},
["마루크 켄타우로스 유물"] = {
388165,
388169,
},
["용비늘 원정대 유물"] = {
388166,
388170,
},
["이스카라 투스카르 유물"] = {
388167,
388171,
},
["발드라켄 협의회 유물"] = {
388168,
388172,
},
["용 조련술 해제"] = {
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
["금고 폭발"] = {
388180,
},
["수정가시 당기기"] = {
388181,
},
["조각 보호막"] = {
388185,
},
["[DNT] Summon Pet Musken - Stablemaster"] = {
388186,
},
["용 조련술 특성 배우기"] = {
388187,
},
["산풍뎅이 발로 차기"] = {
388188,
},
["[DNT] Kid Eat SOUP"] = {
388190,
},
["비취불꽃 진각"] = {
1268808,
},
["Stay Awhile Available [DNT]"] = {
388209,
},
["[DNT] Decay Missile Visual"] = {
388210,
},
["천신의 선물"] = {
388212,
},
["정기 광맥 과부하"] = {
388213,
},
["은폐의 덤불"] = {
401524,
},
["도끼 운반"] = {
388217,
},
["평온의 화합"] = {
388218,
388219,
},
["딱정벌레 추적 오라"] = {
388221,
},
["Summon Emberthal [DNT]"] = {
388226,
388227,
403554,
407450,
},
["벡사무스 기력 충전"] = {
388230,
},
["마모"] = {
388231,
423695,
},
["Tablet 1 Ghosts Killed Ping Summons [DNT]"] = {
388232,
},
["자이로콥터 폭발"] = {
388233,
},
["Dummy Copy 01"] = {
388234,
},
["Dummy Copy 02"] = {
388236,
},
["행복과 건강"] = {
388237,
},
["용머리 장어"] = {
388240,
},
["훈연한 바다독사"] = {
388241,
},
["소화불량..."] = {
388244,
},
["타라세크 운반꾼 생성"] = {
388246,
},
["손에 쥔 파편"] = {
388247,
},
["가시 돋친 세레바이트 작살 머리"] = {
388249,
},
["바다덩굴 작살 밧줄"] = {
388250,
},
["땋아 묶은 바다덩굴 작살 밧줄"] = {
388251,
},
["드라코니움 그물 무게추"] = {
388252,
},
["밀도 높은 드라코니움 그물 무게추"] = {
388253,
},
["임부 매듭"] = {
388254,
},
["임부 이중 매듭"] = {
388255,
},
["[DNT] Whelp Sauna"] = {
388256,
},
["낚시꾼의 만용"] = {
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
["이스카라 무리 썰매"] = {
388263,
},
["용의 섬의 마법 보관함"] = {
388264,
},
["매장된 보물과 발견의 실마리"] = {
388265,
},
["Send Event - Bellocq"] = {
388266,
},
["마법으로 결속된 전언"] = {
388270,
},
["네파리안의 보루"] = {
388271,
},
["잃어버린 원정대 정찰병의 가방"] = {
388272,
},
["추출: 깨어난 불꽃"] = {
388274,
},
["분류 원정"] = {
388276,
},
["용감한 탐험가"] = {
388278,
},
["추출: 깨어난 서리"] = {
388280,
},
["추출: 깨어난 대지"] = {
388281,
},
["추출: 깨어난 바람"] = {
388282,
},
["잉곳 소환"] = {
388286,
388287,
},
["Test - Burning Chain"] = {
388289,
},
["[DND] Attempted to Reclaim Supplies"] = {
388298,
},
["죽어가는 중"] = {
388300,
},
["야만의 찢기"] = {
388301,
},
["티탄 유물"] = {
388303,
},
["대물 처리 (작살 적중!) (평온)"] = {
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
["타이반 이동"] = {
388315,
},
["칼렉고스의 도움"] = {
388320,
},
["칼렉고스의 환영 복제 소환"] = {
388322,
},
["Keep Leather Ball Handy [DND]"] = {
388325,
},
["타이반 정지"] = {
388326,
397183,
397201,
},
["Discard Ball [DND]"] = {
388327,
},
["용기수의 함양"] = {
388330,
388338,
},
["향긋한 식물 향기"] = {
388331,
},
["Overload - Hardened (DNT)"] = {
388394,
388554,
},
["Cosmetic Taxi Path Stalker"] = {
388344,
},
["대물 소환 - 시릴"] = {
388351,
389394,
},
["대물 소환 - 모스고"] = {
388352,
389396,
},
["교차의 바람"] = {
388369,
388398,
388988,
},
["[DND] Temporary Elemental Vessel Turn In at AT"] = {
388372,
388419,
},
["용기수의 연민"] = {
388380,
},
["무거운 기둥에 고정됨"] = {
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
["냄비로 도약"] = {
388417,
},
["날려 보내기"] = {
388486,
388507,
388515,
388522,
388526,
388527,
406073,
406074,
},
["이스카라 수프"] = {
388434,
388441,
388442,
388443,
388444,
388445,
},
["폭풍소환사의 분노"] = {
388446,
388450,
388453,
398696,
},
["화염방사기 횃불"] = {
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
["Spark Banish - Visual Only"] = {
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
["도토리 수확꾼"] = {
388487,
},
["겁에 질린 용비늘 연구원"] = {
388489,
},
["용비늘 연구원 구출"] = {
388490,
},
["같이 타기"] = {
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
["만연하는 치유"] = {
388508,
},
["풍요의 차"] = {
388517,
},
["평안의 차"] = {
393460,
1270621,
},
["Dragons! [DNT]"] = {
388530,
396892,
},
["Send Event, 3A and 3B Accepted"] = {
388531,
},
["Kolgar holding drink [DNT]"] = {
388533,
},
["Player holding drink [DNT]"] = {
388534,
},
["바람의 도리깨"] = {
388535,
388552,
449298,
449321,
449451,
},
["뿔두꺼비 최후의 노래"] = {
388538,
},
["거인의 포효"] = {
388542,
},
["나무껍질 파괴자"] = {
388544,
},
["문질이 붕대 감기"] = {
388553,
},
["단순한 사격"] = {
388556,
},
["불안정한 마력의 고서"] = {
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
["짙어지는 안개"] = {
388564,
388566,
},
["훈련용 활"] = {
388565,
},
["가지 뻗기"] = {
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
["풀어주는 중 (거미줄)"] = {
388574,
},
["고기 투사체"] = {
388575,
388584,
388971,
389273,
},
["[DNT] Push Quest - Siege on Dragonbane Keep"] = {
388576,
},
["Arcane Subterfuge [DNT]"] = {
388579,
},
["발톱 죔쇠"] = {
388585,
},
["Arcane Escape [DNT]"] = {
388586,
},
["Gnoll Back Banner [DNT]"] = {
388589,
},
["평화로운 치유"] = {
388593,
},
["속박의 얼음"] = {
388595,
388757,
388769,
389953,
389954,
389960,
},
["[PH] Skill Increase"] = {
388597,
},
["메아리치는 울림"] = {
388604,
},
["MINI Projection Activates (Cosmetic)"] = {
388612,
},
["적 신호"] = {
388613,
388614,
},
["Unujaak water bubble [DNT]"] = {
388617,
},
["차량 지정"] = {
388627,
},
["수송선"] = {
388628,
392568,
},
["탑승자 무효화"] = {
388632,
},
["불안정한 전류"] = {
388646,
388647,
388692,
389582,
},
["게워낸 뿔두꺼비 보물 자루"] = {
388639,
},
["Recognize Iskaaran Fishing Net [DND]"] = {
388641,
},
["Delayed Cast Recognize Iskaaran Fishing Net [DND]"] = {
388642,
},
["흉포한 찌르기"] = {
388644,
},
["불안정한 묘목"] = {
388654,
},
["Cosmetic - SitChairMed (Lower Body Anim Kit) - Breakable [DNT]"] = {
388655,
},
["대장장이 복장"] = {
388658,
},
["안정의 존재"] = {
388664,
424526,
424530,
1234549,
},
["Channel: Sharpen Sword (T3) [DNT]"] = {
388666,
},
["무거운 공기"] = {
388671,
},
["하늘기수의 결단"] = {
388672,
},
["쉬엔의 맹렬함"] = {
388674,
},
["멀록"] = {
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
["교묘한 안개"] = {
388681,
},
["상급 아옳옳뿔피리"] = {
388689,
396965,
396968,
},
["Hidden Key [DNT]"] = {
388693,
388995,
388999,
},
["멀록 쇄도"] = {
388695,
388719,
},
["Dragon Chair Object Activation [DNT]"] = {
388697,
},
["광포한 잰걸음"] = {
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
["비전 전이"] = {
388704,
},
["[DNT] Remove Quest Item"] = {
388705,
389528,
},
["모피 묶음 운반"] = {
388709,
},
["매혹 화살"] = {
388715,
},
["Water Vortex [DNT]"] = {
388718,
},
["[PH] Perception Increase"] = {
388723,
},
["Fish jump to net [DNT]"] = {
388725,
},
["[PH] Finesse Increase"] = {
388726,
},
["불꽃의 개척자"] = {
388729,
388733,
},
["골록 \"간식\""] = {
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
["고대의 잔상"] = {
388740,
389391,
},
["[DNT] I Am Pelt Bundle"] = {
388742,
},
["비전의 관성"] = {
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
["부덕의 손아귀"] = {
388764,
1270432,
},
["Kill Credit: Destroy Half Arch 1a [DNT]"] = {
388765,
},
["오후나 타기"] = {
388766,
},
["Kill Credit: Destroy Dragon Table 2a [DNT]"] = {
388768,
},
["Kill Credit: Destroy Dragon Brazier [DNT]"] = {
388771,
},
["게 없음"] = {
388774,
},
["[DNT] Granyth Energy"] = {
388776,
},
["[DNT] Granyth Energize (Fills in 27s)"] = {
388778,
},
["주학의 길"] = {
388779,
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
["퀘스트 포기: 등반 (흙)"] = {
388787,
},
["휴면 중인 덩굴손"] = {
388789,
},
["의사 내너스의 긴급 전갈"] = {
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
["Kill Credit: Healed Whelp Interact"] = {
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
["모피 묶음 적재"] = {
388795,
},
["병에 담긴 용족 제작법"] = {
388800,
},
["병에 담긴 고대의 제작법"] = {
388802,
},
["지나친 기쁨"] = {
388805,
},
["폭풍의 벽"] = {
388807,
388808,
},
["주학의 은총"] = {
388811,
},
["효율적인 강화"] = {
388813,
},
["강철껍질주"] = {
388814,
},
["비전 확대"] = {
388818,
},
["비전 축소"] = {
388819,
},
["힘의 공백"] = {
388821,
},
["Cosmetic - Baby Turtle Sitting on a Log [DNT]"] = {
388823,
},
["Channel: Watering Plants [DNT]"] = {
388824,
425256,
},
["능력 호출 비전력 분출"] = {
388826,
},
["깨달음의 가능성"] = {
388828,
},
["폭발성 원소"] = {
388829,
},
["전투의 격노"] = {
388830,
},
["오소리아 대화"] = {
388831,
},
["끓어오르는 불길"] = {
388832,
423267,
423268,
423269,
423286,
},
["능력 호출 수정의 포효"] = {
388834,
388836,
388837,
},
["[DNT] Summon Flame Sentry"] = {
388838,
},
["능력 호출 방출된 파괴"] = {
388839,
},
["능력 호출 플레이어 죽음"] = {
388840,
388842,
},
["주문결속 무기"] = {
388841,
},
["넓어지는 회오리"] = {
388846,
},
["급속 확산"] = {
388847,
},
["학의 회오리"] = {
388848,
},
["비전 체포"] = {
388851,
},
["섬전의 주먹"] = {
388854,
},
["호랑이의 손길"] = {
388856,
},
["주입자 도약 돌진"] = {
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
["지배옳의 사슬"] = {
388869,
},
["[DNT] Decay Gnoll Creature Death"] = {
388871,
},
["해독 연마"] = {
388874,
},
["껍질 깨기"] = {
388875,
},
["Kill Credit: Coneflower [DNT]"] = {
388890,
},
["Kill Credit: Shallowlily [DNT]"] = {
388891,
},
["비전 정지장 취소"] = {
388893,
},
["빗질"] = {
388896,
1249545,
1249546,
1254957,
},
["노쿠드 수련의 장 VO 재사용 대기시간 오라"] = {
388904,
},
["운명의 변덕"] = {
388905,
},
["Push Potion [DNT]"] = {
388915,
},
["얼어붙은 수의"] = {
390306,
},
["비전 체포 취소"] = {
388919,
},
["Duroz Axe Stalker Appearance [DNT]"] = {
388921,
},
["발드라켄 협의회"] = {
388922,
},
["도둑맞은 토템"] = {
388926,
},
["네가 도약"] = {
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
["감지됨"] = {
388939,
},
["점성 매복"] = {
388942,
388982,
388984,
},
["웨이른 휴식터 1차"] = {
388943,
},
["용의 파멸 성채 공성전"] = {
388945,
},
["용 조련술 전역 퀘스트"] = {
388947,
},
["Push Vessel [DNT]"] = {
388950,
},
["통제를 벗어난 마력"] = {
388951,
},
["추가 보급품 I"] = {
388955,
},
["이야기 전개: 발드라켄 이야기 전개 1"] = {
388956,
},
["부정한 깨물기"] = {
388962,
},
["투스카르 용사의 이야기"] = {
388964,
},
["이야기 전개: 발드라켄 이야기 전개 2"] = {
388967,
},
["낚시 구멍"] = {
388968,
},
["Nokhudon Proving Grounds Reaction Trigger - Low Health"] = {
388969,
},
["Nokhudon Proving Grounds Reaction Trigger"] = {
388970,
},
["추가 보급품 II"] = {
388972,
},
["가족 부르기"] = {
388974,
420776,
424701,
424787,
},
["용의 동맹"] = {
388978,
},
["티탄에 물든 순간이동"] = {
388983,
390398,
},
["낚시 보관함"] = {
388985,
},
["Hit By \"Treat\" [DNT]"] = {
388986,
},
["Weapon Visual Duroz- Hand [DNT]"] = {
388987,
},
["폭풍 봉쇄"] = {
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
["이리데우스의 마력 핵"] = {
389005,
398052,
},
["주문 취소"] = {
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
["오딘의 분노 수정"] = {
389014,
},
["파장 불화"] = {
389016,
},
["마루카이로 돌아가기"] = {
389017,
},
["Day Blocker Aura [DNT]"] = {
389018,
},
["총알 세례"] = {
389019,
389020,
406513,
468880,
471419,
471574,
},
["이스카라의"] = {
389021,
},
["용의 섬 용사의 이야기"] = {
389024,
},
["Dual Weapon Visual Kolgar [DNT]"] = {
389025,
},
["정동석 덩어리 소환"] = {
389042,
389043,
},
["티탄에 물든 차원문"] = {
389057,
389127,
390400,
},
["[DNT] Summon Scale"] = {
389060,
},
["도움의 띠"] = {
389061,
},
["Kolgar Axe Stalker Appearance [DNT]"] = {
389062,
},
["핵 20% - 대화 시작"] = {
389063,
},
["핵 60% - 대화 시작"] = {
389064,
},
["핵 100% - 대화 시작"] = {
389065,
},
["당기기 적용 단추"] = {
389066,
},
["당겨!"] = {
389067,
},
["잡아당기기! (상한)"] = {
389069,
},
["Kolgar Drink Beer [DNT]"] = {
389070,
},
["Trigger Summons and Cancel Hunting Party"] = {
389071,
},
["수많은 자화상"] = {
389087,
389091,
389115,
},
["화염 홀로그램 기록"] = {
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
["동전 폭발"] = {
389083,
389111,
},
["최후의 건배"] = {
389084,
389085,
},
["바카르 물어뜯기"] = {
389086,
},
["용기수의 마음가짐"] = {
389088,
},
["얼음 홀로그램 기록"] = {
389089,
},
["견딜 수 없는 악취"] = {
389107,
},
["도움의 띠 당기기"] = {
389093,
},
["바람 홀로그램 기록"] = {
389094,
},
["대지 홀로그램 기록"] = {
389095,
},
["Kite Fall [DNT]"] = {
389100,
},
["마력 핵 적용 단추"] = {
389105,
},
["Kite Rope - Tuskarr [DNT]"] = {
389108,
},
["칼끝바람 축복"] = {
389114,
},
["[DNT] End Story Ping"] = {
389121,
},
["털 깎임"] = {
389122,
},
["마력 핵 삽입"] = {
389124,
},
["뿔타조 올가미"] = {
389130,
394296,
},
["Souls Freed Scene (DNT)"] = {
389132,
},
["[DNT] End Story Ping - Scary"] = {
389137,
},
["원시술사 감옥"] = {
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
["유인하는"] = {
389153,
394239,
},
["Butterfly Visual [DNT]"] = {
389155,
},
["빙하 폭풍"] = {
389158,
389159,
},
["영원의 시야"] = {
389165,
389169,
},
["Crab Visual [DNT]"] = {
389167,
},
["푸짐한 머스켄 요리"] = {
389174,
},
["우웩"] = {
389177,
},
["불규칙적인 불꽃"] = {
389182,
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
["얼어붙은 차원문의 돌"] = {
389209,
},
["얼어붙은 거수 소환"] = {
389210,
389211,
389212,
},
["도약의 화염"] = {
389213,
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
["격리 기구"] = {
389219,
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
["꽃 심기"] = {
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
["톱니모양 잎사귀"] = {
389251,
389253,
},
["[DNT] Wrathion Rep Turn-In"] = {
389254,
389305,
},
["벽 녹음 - 대화 시작"] = {
389259,
},
["[DNT]Give Fang Flap Fire Achievement"] = {
389265,
},
["IGC: 폭풍포식자 라자게스 (다시 보기)"] = {
389281,
},
["[DNT] Incense Bowl"] = {
389282,
},
["장난감 오리 던지기"] = {
389283,
389288,
},
["[DND] Love Heart - Generic"] = {
389296,
},
["공허에 물든 공포"] = {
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
["명멸하는 회귀"] = {
389322,
401465,
},
["[DNT] Sound - Activate Test Sound Aura"] = {
389326,
},
["RP 장면 레이모르 접근 대화"] = {
389330,
},
["암살자 소환 주문 이벤트 진행"] = {
389348,
},
["RP 장면 레이모르 패배 대화"] = {
389351,
},
["[DNT] Teleport Target"] = {
389356,
},
["RP 장면 하늘칼날 패배 대화"] = {
389365,
},
["RP 장면 순간이동의 서 대화"] = {
389369,
},
["RP 장면 텔라시 패배 대화"] = {
389370,
},
["RP 장면 엄브렐스컬 패배 대화"] = {
389371,
},
["[DNT] I Am Sheep or Taivan"] = {
389373,
},
["RP 장면 마법 폭주 대화"] = {
389374,
},
["3학년 실험 옥토포트 302 지점 5"] = {
389375,
},
["[DNT] Summon Pickup"] = {
389377,
},
["RP 장면 텔라시 그레이윙 접근 대화"] = {
389379,
},
["RP 장면 엄브렐스컬 접근 대화"] = {
389380,
},
["작살 빗나감"] = {
389381,
},
["RP 장면 하늘칼날 접근 대화"] = {
389382,
},
["[DNT] Kill Credit - Yak Milk Pudding Purchased"] = {
389383,
},
["임부나타의 축복"] = {
389385,
},
["Emberthal Fire Channel [DNT]"] = {
389386,
},
["마법 마력장"] = {
389388,
},
["임부나타의 분노"] = {
389392,
389408,
395060,
},
["돈쭐 내주기!"] = {
389393,
},
["부의 정점"] = {
389399,
},
["능란의 광역회피"] = {
389624,
389625,
389626,
},
["재생의 생기흡수"] = {
389984,
389995,
389998,
},
["귀향의 속도"] = {
390001,
390002,
390004,
},
["티탄에 물든 드라코니움 광맥"] = {
389406,
},
["원시 드라코니움 광맥"] = {
389409,
},
["성장하는 수정"] = {
389411,
},
["굳은 드라코니움 광맥"] = {
389413,
},
["Spider Ambient Scene (DNT)"] = {
389415,
},
["가속화된 민첩성"] = {
390112,
390113,
390114,
},
["지능의 보존"] = {
390116,
390117,
390119,
},
["지속되는 힘"] = {
390120,
390121,
390122,
},
["분노의 드라코니움 광맥"] = {
389420,
},
["Examine Explosives Clue (DNT)"] = {
389421,
},
["창의성의 불꽃 만들기"] = {
389432,
},
["Ice Visual [DNT]"] = {
389436,
},
["[DNT] Test - Wolf Mask"] = {
389440,
},
["재조정 중..."] = {
389444,
1217248,
},
["새로운 핵 설치"] = {
389445,
},
["경고 반경"] = {
389447,
},
["RP 장면 텔라시 패배 순간이동"] = {
389451,
389491,
},
["RP 장면 엄브렐스컬 패배 순간이동"] = {
389452,
},
["Ice Power [DNT]"] = {
389453,
389454,
},
["[DNT] Teleporter to Academy - Area Trigger Visual"] = {
389455,
},
["탑 순간이동"] = {
389456,
},
["마력에 둘러싸임"] = {
389457,
},
["드라코니움 융기"] = {
389458,
},
["녹아내린 세레바이트 광맥"] = {
389459,
},
["풍부한 세레바이트 광맥"] = {
389460,
},
["티탄에 물든 세레바이트 광맥"] = {
389461,
},
["원시의 세레바이트 광맥"] = {
389462,
},
["경화된 세레바이트 광맥"] = {
389463,
},
["분노의 세레바이트 광맥"] = {
389464,
},
["세레바이트 융기"] = {
389465,
},
["Steamy Romance Novel Signing [DNT]"] = {
389470,
},
["과열된 뿔두꺼비 독소"] = {
389472,
},
["얼어붙은 물길"] = {
389477,
},
["평원의 여행자의 산들바람"] = {
390098,
390099,
390100,
},
["기수의 확신"] = {
390102,
390103,
390104,
},
["이글거리는 불꽃의 골대"] = {
389481,
},
["맹렬한 바람의 골대"] = {
389483,
},
["맞바람"] = {
389495,
},
["원시의 불꽃"] = {
390529,
390579,
},
["정신의 분열"] = {
389499,
},
["붉은용군단 충성의 핀"] = {
389501,
},
["바카르 동료"] = {
396532,
396648,
},
["비전 날갯짓"] = {
389509,
},
["마력으로 둘러싸임"] = {
389510,
},
["청동용군단 충성의 핀"] = {
389512,
},
["검은용군단 충성의 핀"] = {
389516,
},
["육중한 뜀뛰기"] = {
389517,
389524,
389529,
},
["푸른용군단 충성의 핀"] = {
389521,
},
["비장의 바위 주먹"] = {
389526,
},
["인내의 비늘"] = {
389527,
389535,
396590,
},
["비늘 폭발"] = {
389533,
434069,
},
["녹색용군단 충성의 핀"] = {
389536,
},
["불길의 증서"] = {
390164,
390165,
390167,
390168,
396768,
},
["Kill Credit: Makko Journal Page"] = {
389538,
},
["대지의 증서"] = {
390170,
390172,
390183,
390190,
396784,
},
["계도의 증서"] = {
390215,
390216,
390217,
390219,
396791,
},
["빙결의 증서"] = {
390242,
390243,
390244,
390246,
396816,
},
["실바람의 증서"] = {
390247,
390248,
390249,
390251,
396818,
},
["불길의 헌신"] = {
390340,
390341,
390342,
396822,
},
["대지의 헌신"] = {
390345,
390346,
390347,
390348,
396824,
},
["계도의 헌신"] = {
390222,
390224,
390227,
390229,
396811,
},
["빙결의 헌신"] = {
390351,
390352,
390353,
396826,
},
["RTC: PAA (DNT)"] = {
389554,
},
["실바람의 헌신"] = {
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
["대물 소환 - 스너플거스트"] = {
389566,
},
["대물 소환 - 스칼드"] = {
389568,
},
["[DNT] Bazual Flying Knockback"] = {
389569,
},
["직접 몰기!"] = {
389571,
389573,
},
["이심전심"] = {
389574,
389684,
},
["술잔 돌리기"] = {
389575,
389685,
},
["반탄공"] = {
389577,
390239,
1271484,
},
["공명하는 주먹"] = {
389578,
},
["전원 생존"] = {
389579,
},
["직접 몰기 취소"] = {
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
["하늘의 도움"] = {
389610,
},
["하늘 상자의 주인"] = {
389622,
},
["시카르 스승"] = {
389628,
},
["여유로움"] = {
389629,
400592,
1269152,
1269167,
1269168,
1269170,
1269171,
},
["샘솟는 힘"] = {
389635,
390128,
441675,
},
["[DNT] Drakonid Wearing Fancy Sunglasses"] = {
389639,
},
["Summon Bubbled Duckling 2 [DNT]"] = {
389646,
389647,
},
["선혈로 뒤덮임"] = {
389649,
395774,
},
["조련술의 거장"] = {
389654,
424558,
},
["Summon Bubbled Duckling 3 [DNT]"] = {
389656,
389657,
},
["Summon Bubbled Duckling 4 [DNT]"] = {
389658,
389661,
},
["뱀 이빨"] = {
389660,
},
["Summon Bubbled Duckling 5 [DNT]"] = {
389662,
389663,
},
["오염된 투사체"] = {
389665,
389666,
},
["[DNT]Tina's Little Top Hat"] = {
389670,
},
["떠나간 친우"] = {
389672,
},
["옭아매는 손아귀"] = {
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
["연장된 인장"] = {
389697,
},
["용암 광맥 과부하"] = {
389700,
},
["경화 광맥 과부하"] = {
389701,
},
["원시 광맥 과부하"] = {
389702,
1225817,
},
["티탄 광맥 과부하"] = {
389703,
},
["분노의 광맥 과부하"] = {
389704,
},
["분노의 사슬"] = {
389715,
},
["Crystallized Horror Spell [DNT]"] = {
389719,
},
["석회 쐐기"] = {
389720,
391171,
},
["쐐기 연장"] = {
389721,
},
["지옥불 철권"] = {
389724,
1265751,
1265759,
},
["Cosmetic - SitHigh and Drink Breakable (10.0 Explorers Tankard)"] = {
389730,
},
["불꽃의 잠식"] = {
389732,
},
["생명의 노래"] = {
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
["강력한 무기"] = {
389757,
400198,
400803,
},
["하늘빛 보관소 우두머리 02로 통하는 차원문"] = {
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
["하늘빛 보관소 우두머리 03으로 통하는 차원문"] = {
389773,
},
["Cosmetic Aura: Rake [DNT]"] = {
389776,
},
["데친 상어"] = {
389780,
},
["환영 장식: 화염"] = {
389782,
393457,
},
["[DNT] Flying Aura"] = {
389784,
},
["지름길 차원문"] = {
389786,
},
["나약한 사냥감"] = {
389806,
},
["비공개 행사"] = {
389795,
392679,
392680,
},
["정밀 인장"] = {
389799,
389828,
},
["Start Timer [DNT]"] = {
389800,
401483,
},
["계도의 융합체"] = {
390831,
},
["Cosmetic Aura: Jar [DNT]"] = {
389802,
},
["포식자의 본능"] = {
389808,
},
["화쇄류 사출"] = {
389814,
},
["룬석 운반"] = {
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
["윈드러너의 탄막"] = {
389866,
},
["폭격수"] = {
389880,
459859,
},
["톱니 사격"] = {
389882,
},
["부유하는 룬"] = {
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
["방해받은 용뿔두꺼비"] = {
389895,
},
["Broken Fishing Pole Stalker Appearance [DNT]"] = {
389897,
},
["비전 수렴"] = {
389898,
1232413,
1232414,
1232415,
1232590,
1232596,
1232598,
1232645,
},
["티탄 감옥 마력 파쇄"] = {
389925,
},
["Orb Visual Updater [DNT]"] = {
389939,
},
["[DNT] Clap Ping"] = {
389940,
},
["대물 소환 (미래의 잔치 음식, 가로챔)"] = {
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
["대물 소환 (게)"] = {
389961,
},
["[DNT] Fetter"] = {
389974,
},
["대규모 점화"] = {
389981,
},
["[DNT] Ambush Event Conclusion"] = {
389983,
},
["영혼분쇄"] = {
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
["지식과 힘"] = {
389991,
},
["[DNT] Create Thursday Item - Summon Fish - 1"] = {
389994,
},
["절단의 격노"] = {
389997,
},
["오토바이"] = {
390000,
},
["광전사의 고통"] = {
390123,
},
["진풍경의 홀: 불"] = {
390149,
},
["고대 차원문: 루사타르 요새"] = {
390126,
},
["티탄의 고통"] = {
390135,
},
["검귀의 고통"] = {
390138,
},
["전쟁군주의 고통"] = {
390140,
},
["잠들지 못하는 사냥꾼"] = {
390142,
390212,
},
["화산 격돌"] = {
390151,
},
["수렴의 작렬"] = {
390153,
390214,
},
["포식의 일격"] = {
390162,
},
["역병의 조예"] = {
390166,
},
["안토니다스 야영지 카드가와 엠버탈, 그레이윙의 만남"] = {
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
["광란의 전력 질주"] = {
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
["비전의 소환"] = {
390233,
},
["진풍경의 홀: 냉기"] = {
390273,
391197,
},
["Inactive Vault Rune [DNT]"] = {
390238,
},
["독수리 훈련"] = {
390250,
},
["맹독 창"] = {
1283001,
1295790,
1295799,
1295800,
},
["[DNT] Zorig goes home"] = {
390254,
},
["Trigger Explosives (DNT)"] = {
390257,
392616,
},
["망자의 사령관"] = {
390264,
},
["용 조련술 경주 기록"] = {
390261,
390429,
},
["Shocking Cosmetic"] = {
390265,
390266,
},
["강화된 비상"] = {
390280,
390356,
390877,
390878,
392564,
430846,
},
["독수리와 휴식"] = {
390281,
},
["Bubbled Duckling Weekly Blocker [DNT]"] = {
390284,
},
["물의 출현"] = {
390293,
441746,
},
["In Fishing Hole: Grimtusk [DNT]"] = {
390304,
},
["Schedule Mail [DNT]"] = {
390307,
},
["혹한의 물보라"] = {
390323,
},
["새 도입부 대화"] = {
390325,
},
["크랭크샷 파괴포"] = {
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
["비전력 안정화"] = {
390372,
390728,
390732,
390736,
390740,
},
["단지 흔들기"] = {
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
["비상 강화기 승인"] = {
390379,
},
["[DNT] Titan Holographic Memory"] = {
390383,
397542,
},
["고대 구체 파편"] = {
390384,
},
["위상의 격노"] = {
457145,
},
["Cancel Drink Auras [DNT]"] = {
390387,
},
["정기 약초 과부하"] = {
390392,
},
["Water Funnel [DNT]"] = {
390394,
},
["차원문 마력"] = {
390396,
},
["Channel: Elemental Beam [DNT]"] = {
390402,
},
["10.0 Explorers - Ch1Q6 - NPCs Move for Ch2"] = {
390405,
},
["도관 무효화"] = {
390409,
},
["통제된 부패"] = {
390418,
},
["절멸의 우박"] = {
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
["혹한의 꽃잎"] = {
390423,
},
["10.0. Blues flying to Thladrazsuz (YGR) [DNT]"] = {
390426,
},
["안개의 골짜기 2단계 퀘스트 시작"] = {
390445,
},
["새로운 친구"] = {
390446,
397178,
},
["위상의 전당 퀘스트 수락 신호"] = {
390447,
},
["활성화 완료"] = {
390448,
},
["Spray Water [DNT]"] = {
390452,
1219703,
},
["티탄의 보호막"] = {
390454,
},
["Conversation: Zeppelin Master [DNT]"] = {
390455,
},
["Holding Crab [DNT]"] = {
390456,
},
["티탄의 속도"] = {
390457,
},
["격류의 지배자"] = {
390517,
},
["빙하 발톱"] = {
390470,
396708,
},
["북극의 징표"] = {
390472,
},
["Add Vigor [DNT]"] = {
390475,
},
["Say To Player [DNT]"] = {
390476,
},
["고대 차원문: 하늘마루 관측소"] = {
390491,
},
["코발트 증폭"] = {
390493,
},
["Venderthvan Name Override [DNT]"] = {
390495,
},
["고대 차원문: 바크스로스"] = {
390498,
},
["고대 차원문: 알게테라"] = {
390504,
},
["[DNT] Entrance RP Convo"] = {
390510,
},
["밀려드는 대지"] = {
390511,
390514,
},
["하늘빛 부활"] = {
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
["고대 차원문: 영겁의 끝자락"] = {
390522,
},
["전방 쇄도 강조"] = {
390550,
},
["하늘 상승 강조"] = {
390555,
},
["[DNT] Tremors - Targeting"] = {
390556,
},
["강물 분출"] = {
391737,
},
["Pet Saver Area Trigger"] = {
390562,
},
["Paladin Hotfix Test A"] = {
390575,
390629,
},
["Paladin Hotfix Test B"] = {
390576,
390630,
},
["래시온 퇴장 확인"] = {
390582,
},
["통나무 절단기"] = {
390583,
391736,
},
["방패 운반"] = {
390590,
},
["[DNT] Humanoid Holding Paper"] = {
390594,
},
["거미줄 고치"] = {
390609,
390791,
},
["Overload - Decay (DNT)"] = {
390611,
},
["뼈의 광란"] = {
390613,
390624,
390805,
390819,
390836,
},
["오투크 길들이기"] = {
390631,
},
["화폐 +1 부여: 영예 8"] = {
390634,
},
["파괴의 비"] = {
1297093,
1297102,
1297104,
1297105,
1297107,
},
["하늘빛 기록 보관소 엠버탈 및 텔라시의 신드라고사 만남"] = {
390637,
},
["하늘빛 진영"] = {
390640,
},
["비석 주먹"] = {
390644,
396317,
},
["화폐 +1 부여: 영예 10"] = {
390645,
},
["Remove Pepper Override Spell [DNT]"] = {
390648,
},
["화폐 +1 부여: 영예 13"] = {
390656,
},
["Unstable Crystal (DNT)"] = {
390657,
},
["화폐 +1 부여: 영예 15"] = {
390658,
},
["화폐 +1 부여: 영예 17"] = {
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
["화폐 +1 부여: 영예 20"] = {
390665,
},
["Grant +1 Currency: Renown 23"] = {
390666,
},
["주문 수호"] = {
390667,
},
["소실 연마"] = {
390670,
},
["거품의 반향"] = {
390671,
},
["땅의 사냥"] = {
390680,
390681,
390801,
394430,
394431,
394434,
},
["찬란한 동공"] = {
390684,
},
["고통의 처벌"] = {
390686,
},
["빌린 시간"] = {
390691,
390692,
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
["황혼의 평형"] = {
390705,
390706,
390707,
},
["추가 그물 - 울부짖는 용온천"] = {
390723,
},
["Overload - Frigid (DNT)"] = {
390751,
390754,
390768,
390769,
},
["매머드 분쇄"] = {
390766,
},
["축복받은 회복력"] = {
390767,
},
["공허소환사"] = {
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
["하늘빛 기록 보관소 신드라고사 및 텔라시 언쟁"] = {
390779,
},
["원시 거북이 등껍질"] = {
390785,
},
["대물 소환 - 원시 얼음 곰"] = {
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
["퀘스트 아이템 파괴: 영예 8"] = {
390799,
},
["퀘스트 아이템 파괴: 영예 10"] = {
390807,
},
["불안정한 화염의 피"] = {
390808,
},
["퀘스트 아이템 파괴: 영예 13"] = {
390810,
},
["퀘스트 아이템 파괴: 영예 15"] = {
390812,
},
["퀘스트 아이템 파괴: 영예 17"] = {
390813,
},
["퀘스트 아이템 파괴: 영예 20"] = {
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
["강력한 암습"] = {
390821,
390822,
391733,
},
["룬새김 드라코니움 마법막대"] = {
390823,
},
["Overload - Windswept (DNT)"] = {
390841,
390843,
},
["룬새김 카즈고라이트 마법막대"] = {
390825,
},
["대속"] = {
390832,
},
["원시 분쇄"] = {
390834,
391734,
},
["카드가의 마력 추출 마법막대"] = {
390855,
},
["[DNT] Drake Grotto WQ - 1 - Kill Credit"] = {
390857,
},
["대물 소환 - 원시 물의 정령"] = {
390858,
},
["Event Ping [DNT]"] = {
390859,
},
["고양됨"] = {
390860,
},
["날개 질풍"] = {
390861,
466820,
},
["Dance! [DNT]"] = {
390870,
390871,
390901,
},
["썩은 손아귀"] = {
390940,
},
["이스카라 수상 활공기"] = {
390876,
},
["치유의 합창"] = {
390881,
},
["[DNT] Throw Net - Override Button"] = {
390882,
},
["가열로 휩쓸기"] = {
390892,
},
["폭발 씨앗"] = {
390912,
390915,
},
["추악한 연사"] = {
390922,
390924,
},
["잿불 사냥개 소환 2"] = {
390928,
390931,
},
["잿불 사냥개 소환 3"] = {
390929,
},
["강풍의 발톱"] = {
390930,
},
["미끄러운 타액"] = {
391740,
},
["[DNT] Spell Active Aura - Eclipse Lake WQ 02"] = {
390935,
},
["[DNT] Watergliders - Override Button"] = {
390937,
},
["대물 소환 (미래의 잔치 음식)"] = {
390939,
},
["전기 재앙"] = {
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
["흩어지는 용암"] = {
390952,
390953,
390969,
},
["[DNT] Cancel Spells - Eclipse Lake WQ 02"] = {
390966,
},
["허기진 광란"] = {
390968,
},
["Break Chains (DNT)"] = {
390973,
},
["원시의 기원"] = {
390986,
},
["Reticle [DNT]"] = {
390976,
},
["[DNT] Cancel Net - Eclipse Lake WQ 02"] = {
390985,
},
["조화의 목소리"] = {
390994,
},
["RTC [DAO] Dracthyr Arrive at Orgrimmar [DNT]"] = {
390998,
},
["RTC [DAS] - Dracthyr Arrive at Stormwind [DNT]"] = {
390999,
},
["부패방울 소환"] = {
391002,
391003,
},
["죽음 거부"] = {
391006,
},
["전령의 긴급 전갈"] = {
391008,
},
["Maintain Aura: Herald Flaps [DNT]"] = {
391009,
},
["혹한의 기류"] = {
391020,
},
["어느 정도 안정된 비전력"] = {
391025,
},
["비전력 보주"] = {
391024,
},
["원시의 발톱"] = {
391037,
393617,
},
["대기의 융합"] = {
391040,
},
["Channel: Earth Orb [DNT]"] = {
391041,
},
["섬뜩한 출혈"] = {
391045,
},
["권총"] = {
391046,
391819,
},
["행복의 투스카르 생선 축제"] = {
391052,
391059,
391060,
391061,
391062,
391063,
391064,
391065,
},
["Fragmented Memory Missile [DNT]"] = {
391087,
},
["약초 가공 - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
391088,
438811,
},
["약초 가공 - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
391089,
438812,
},
["대규모 물보라"] = {
391091,
391629,
414626,
},
["피해 선택"] = {
391096,
418124,
},
["관통의 뚫기"] = {
391098,
391788,
},
["선택 회피"] = {
391100,
},
["눈덩이 밀기"] = {
391103,
},
["도끼 들기"] = {
391105,
},
["무시무시한 존재감"] = {
1288624,
},
["Cancel Axe [DNT]"] = {
391108,
},
["Duroz Axe Stalker Appearance 2 [DNT]"] = {
391111,
},
["스러져 간 용들의 보호"] = {
391117,
},
["[DNT] Snowball Size"] = {
391119,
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
["Fish Bolts Away (cosmetic)"] = {
391135,
},
["어깨 격돌"] = {
391136,
391143,
436652,
},
["[DNT] Centaur Chef's Hat"] = {
391139,
},
["Fish Bolts Away (cosmetic, lava)"] = {
391141,
},
["광신도의 용장"] = {
391142,
},
["[DNT] Dryad Waiter"] = {
391145,
},
["[DNT] Destroy Snowball"] = {
391146,
391342,
},
["흑요석 알 무리"] = {
391155,
395437,
},
["[DNT] Free Guard - Ping"] = {
391153,
},
["흑요석 새끼용"] = {
391162,
391163,
391164,
391167,
391168,
391169,
391317,
391332,
395439,
418902,
},
["Bisquius Visual [DNT]"] = {
391170,
},
["광폭화: 사자의 심장"] = {
391174,
},
["Cosmetic - Hold Meat"] = {
391175,
},
["마력 깃든 격통껍질 마법봉"] = {
391176,
},
["원시의 각성 횃불"] = {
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
["원시의 기원 추출물"] = {
391185,
},
["새끼용 불길"] = {
391193,
395315,
411735,
},
["진풍경의 홀: 화염"] = {
391196,
},
["흑요석 알 변신"] = {
391199,
391201,
},
["흑요석 새끼용 신호"] = {
391210,
391211,
391212,
},
["[DNT] Storms - Not Valid For Storms"] = {
391219,
},
["낙수 조율"] = {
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
["타르진의 분노"] = {
391231,
},
["천상의 보은"] = {
391233,
},
["제한적인 불멸의 장치"] = {
391239,
},
["제한적인 불멸성"] = {
391241,
397013,
},
["넘치는 보급품"] = {
391245,
1235105,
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
["티르의 동력장치 전기 충전"] = {
391252,
},
["풍족함"] = {
391254,
},
["Find Supply Laden Beasts  (DNT)"] = {
391256,
},
["사신"] = {
391260,
436749,
436759,
1245040,
1245042,
1250845,
1250847,
1295754,
},
["Throw Orb [DNT]"] = {
391262,
},
["Ice Hole Freezing [DND]"] = {
391263,
},
["부상도 30%"] = {
391266,
},
["대지의 밀침"] = {
391268,
},
["단련된 반사신경"] = {
391271,
1271964,
},
["얼음 폭풍우"] = {
391272,
391376,
},
["가속화된 칼날"] = {
391275,
},
["Generic - Scale NPC by 70%"] = {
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
["미끄러움 주의"] = {
391287,
},
["죽음의 고통"] = {
391288,
396266,
423726,
423760,
1240364,
},
["메리스라의 공물"] = {
391289,
},
["새끼용 태우기"] = {
391292,
391533,
411734,
},
["정기 분쇄"] = {
391304,
},
["주위에 카탄 생성"] = {
391307,
},
["산들바람 축적"] = {
391311,
},
["재봉술 복장"] = {
391312,
},
["Nokhudon Proving Grounds VO Cooldown Aura Player Death"] = {
391325,
},
["지진의 연발 공격"] = {
391326,
391328,
391329,
391333,
391856,
391858,
391859,
},
["안토니다스 야영지 원시술사 공격 순간이동"] = {
391335,
},
["소생 강화"] = {
391339,
},
["흑요석 새끼용 부르기"] = {
391340,
},
["강력한 돌풍"] = {
391341,
},
["[DNT] Snowball Periodic Scale"] = {
391344,
},
["찢고 도려내리"] = {
391347,
468633,
1214614,
1231388,
1240436,
1287650,
},
["측면 단상 밀쳐내기 대상"] = {
391351,
},
["낙수의 은혜 받기 취소"] = {
391352,
},
["마루크의 전갈"] = {
391357,
},
["Maintain Aura: Hunting Bird [DNT]"] = {
391358,
},
["이스카라의 전갈"] = {
391365,
},
["Maintain Aura: Rowie [DNT]"] = {
391366,
},
["Camouflage Visual"] = {
391372,
},
["불꽃 만들기 적용 단추"] = {
391373,
},
["[DNT] Conditioned Shiny Visual"] = {
391375,
391377,
391379,
},
["절박한 시기"] = {
391381,
},
["단단한 밑창"] = {
391383,
},
["용암의 장작불"] = {
391384,
},
["Weapon Visual Kolgar 2 [DNT]"] = {
391394,
},
["불규칙적인 지옥심장"] = {
391397,
},
["광기의 쇄도"] = {
391399,
},
["정신의 채찍: 광기"] = {
391401,
},
["Kolgar Conditional Transform [DNT]"] = {
391405,
},
["장대꽃"] = {
391406,
},
["비취불꽃의 조화"] = {
391412,
},
["Gnoll Back Banner x3 [DNT]"] = {
391413,
},
["무성한 장대꽃"] = {
391415,
},
["[DNT] Salute!"] = {
391416,
1316701,
},
["대양의 파랑"] = {
391417,
391744,
461784,
},
["바람결 장대꽃"] = {
391431,
},
["다년초"] = {
391441,
},
["Wrath of the Sea[DNT]"] = {
391573,
},
["거품 백일홍"] = {
391444,
},
["격통껍질"] = {
391447,
},
["Pick Renown Quest Giver Maintain Aura [DNT]"] = {
391448,
},
["소환된 카드"] = {
391451,
},
["미각 정화"] = {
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
["용암 강화"] = {
391457,
403235,
},
["핏빛 대지"] = {
391458,
391459,
},
["혹한의 장대꽃"] = {
391460,
},
["살짝 싸늘한 수정"] = {
391461,
},
["정화의 포자"] = {
391577,
414883,
414884,
},
["타비오 낚시 장비 제작"] = {
391473,
},
["Area Trigger Death Count TEST"] = {
391474,
},
["흑요석 흡입"] = {
391482,
},
["Cancel Maintain Auras [DNT]"] = {
391485,
1279784,
},
["Obsidian Inhale Trigger"] = {
391489,
},
["투박한 격돌"] = {
391491,
},
["부패한 장대꽃"] = {
391492,
},
["티탄에 물든 장대꽃"] = {
391496,
},
["새끼용 작렬"] = {
391497,
411736,
},
["분노의 장대꽃"] = {
391498,
},
["분노의 다년초"] = {
391499,
},
["부패한 다년초"] = {
391500,
},
["혹한의 다년초"] = {
391501,
},
["무성한 다년초"] = {
391502,
},
["티탄에 물든 다년초"] = {
391503,
},
["바람결 다년초"] = {
391504,
},
["분노의 거품 백일홍"] = {
391505,
},
["분노의 격통껍질"] = {
391506,
},
["부패한 거품 백일홍"] = {
391507,
},
["부패한 격통껍질"] = {
391508,
},
["혹한의 거품 백일홍"] = {
391509,
},
["혹한의 격통껍질"] = {
391510,
},
["무성한 거품 백일홍"] = {
391511,
},
["무성한 격통껍질"] = {
391512,
},
["티탄에 물든 거품 백일홍"] = {
391513,
},
["티탄에 물든 격통껍질"] = {
391514,
},
["바람결 거품 백일홍"] = {
391515,
},
["바람결 격통껍질"] = {
391516,
},
["사냥하는 치타"] = {
391522,
391575,
},
["도망치는 치타"] = {
391523,
391579,
391580,
},
["Annoying Protowhelp: Target Selector [DNT]"] = {
391524,
},
["성가신 새끼 원시용"] = {
391526,
},
["뛰어난 위장술"] = {
391529,
},
["Fire Breath: Target Selector [DNT]"] = {
391530,
417199,
},
["손 베기"] = {
391531,
},
["매복 위장"] = {
391532,
},
["아샤메인의 인도"] = {
391548,
421440,
1244546,
},
["[DNT] [IGC] Return to the Seat of the Aspects"] = {
391543,
},
["어둠의 행군"] = {
391546,
391547,
},
["티탄에 물든 약초 과부하"] = {
391557,
},
["분노의 약초 과부하"] = {
391558,
},
["바람결 약초 과부하"] = {
391560,
},
["혹한의 약초 과부하"] = {
391562,
},
["Fishing (Tuskarr Pole + Giant Bobber) [DNT]"] = {
391563,
},
["부패한 약초 과부하"] = {
391564,
},
["음험한 한기"] = {
391566,
391568,
},
["무자각"] = {
391567,
},
["암울한 수호물"] = {
391571,
},
["용 약제물"] = {
391574,
391662,
},
["위협 오라 감소"] = {
391576,
},
["[DNT] RP Combat aura - periodic"] = {
391583,
},
["얼음 소환 해제"] = {
391587,
},
["Lit [DNT]"] = {
391588,
},
["레몬 은엽수잎 차"] = {
411178,
},
["태고의 루비 알"] = {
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
["저예산 켄타우로스 의상"] = {
391608,
},
["드루이드 꿈 샐러드"] = {
412533,
},
["Transports - Crew Runs On (DNT)"] = {
391623,
391691,
},
["KC: Campfire [DNT]"] = {
391630,
},
["벤리크의 산양유"] = {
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
["양젖 치즈를 채워 넣은 고추"] = {
412536,
},
["Channel: Red Magic [DNT]"] = {
391646,
},
["Channel: Red Magic Enchant [DNT]"] = {
391647,
},
["탄환 투사기"] = {
391648,
},
["도탄"] = {
391649,
},
["쾌속 사격"] = {
391651,
},
["고대 차원문: 그늘진 성역"] = {
391652,
},
["매콤한 석류사과 케이크"] = {
412537,
},
["Channel: Red Magic - Moving [DNT]"] = {
391654,
},
["용 약제물 집어 들기"] = {
391658,
},
["Channel: Carry Bookstack [DNT]"] = {
391661,
391663,
},
["[DNT] Squish Bug"] = {
391665,
},
["용 약제물 던지기"] = {
391667,
},
["오염된 보급품"] = {
391672,
391674,
},
["Won't Light Until RP Is Done [DNT]"] = {
391675,
},
["Destroy Foci (DNT)"] = {
391676,
},
["용의 돌연변이"] = {
391677,
},
["Channel: Read Dragon Book (SitChair) [DNT]"] = {
391680,
},
["흑요석의 힘"] = {
391681,
},
["[DNT] 물고기 먹는 중"] = {
391687,
},
["차원문 마력 1 제거"] = {
391692,
},
["고급 탈라도르 치즈 접시"] = {
412534,
},
["유입수 정화"] = {
391694,
391699,
},
["[DNT] Self Healing Aura"] = {
391698,
},
["이중 발톱 갈퀴"] = {
391700,
},
["Fire Wall Protection (DNT)"] = {
391701,
},
["Gryphon Goggles & Engineering Gear [DNT]"] = {
391708,
},
["날뛰는 야성"] = {
391709,
391710,
},
["하스스톤 카드 들기"] = {
391712,
},
["Channel: Look Through Spyglass (Gnome Female) [DNT]"] = {
391721,
},
["다소 싸늘한 수정"] = {
391728,
},
["적당히 싸늘한 수정"] = {
391729,
},
["아주 싸늘한 수정"] = {
391730,
},
["태풍 강타"] = {
391732,
},
["Kill Credit: Watcher Log Collected + Create Item - OG"] = {
391745,
},
["Kill Credit: Watcher Log Collected Credit Only"] = {
391746,
},
["마그마 껍질"] = {
391765,
},
["용의 분출"] = {
391769,
391770,
391771,
391772,
392540,
},
["요리조리 복장"] = {
391775,
},
["무한한 망토의 장식장"] = {
391777,
392003,
},
["래시온의 망토 옷장"] = {
391780,
},
["상처 찢어발기기"] = {
391785,
391786,
},
["[DNT] Fish Food"] = {
391787,
},
["Dragonwhelp Wear Hat: Witch [DNT]"] = {
391797,
},
["진풍경의 홀: 바람"] = {
391806,
393353,
},
["진풍경의 홀: 대지"] = {
391807,
393369,
},
["진풍경의 홀: 질서"] = {
391808,
393373,
},
["환영 장식: 냉기"] = {
393410,
},
["환영 장식: 바람"] = {
393415,
},
["환영 장식: 대지"] = {
393422,
},
["환영 장식: 질서"] = {
393440,
},
["싱호 - 위론의 숨결"] = {
391843,
},
["징캉 - 츠지의 호의"] = {
391857,
},
["힘줄 가르기"] = {
391871,
},
["호랑이의 끈기"] = {
391872,
391873,
391874,
},
["부산한 움직임"] = {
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
["힘세고 강한 석순"] = {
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
["우지직거리는 충전물"] = {
391913,
391919,
},
["정령의 매복"] = {
391914,
},
["요사스러운 마법 페어리 보호막"] = {
391952,
},
["요사스러운 마법 페어리 속도"] = {
391954,
},
["물의 덫 던지기"] = {
391963,
392247,
},
["Hold Stone Figure [DNT]"] = {
391966,
},
["핍스파크의 방어의 바람 보호막"] = {
391973,
},
["Pipspark's Wind Shield of Protection Dummy"] = {
391976,
},
["과잉 쇄도"] = {
445030,
},
["혈관절단기"] = {
391978,
},
["Carry Rock [DNT]"] = {
391981,
},
["원시술사 차원문 소환"] = {
391984,
},
["Dragon Isles All Creatures Spawn Spell (DNT)"] = {
391986,
391987,
},
["집중된 충전"] = {
394582,
},
["휘감는 올가미"] = {
391999,
},
["배부른 새끼 오리"] = {
392001,
392004,
392005,
392157,
392517,
},
["이야기 전개 보상: 병에 담긴 정수"] = {
392002,
},
["걸걸이의 돌진"] = {
392009,
},
["염소 놀라게 하기"] = {
392010,
392064,
},
["골렘 강타"] = {
392013,
442924,
442928,
452009,
1239731,
},
["땅의 추적"] = {
392014,
392015,
392016,
},
["화염의 날씨"] = {
392018,
},
["앉아 있는 자라딘"] = {
392024,
},
["[DNT] Aggro VO Check"] = {
392026,
},
["마력 표시 덮어쓰기"] = {
392029,
},
["끓어오르는 분출"] = {
392033,
392043,
412895,
412901,
412903,
412905,
1241114,
1241116,
1241118,
1241121,
},
["응축된 강풍"] = {
392034,
392048,
392049,
},
["조각난 보주 끌기"] = {
392039,
392040,
},
["얼음의 날씨"] = {
392045,
},
["폭풍의 날씨"] = {
392050,
},
["[라자게스 디버그] 티탄 감옥 마력 파쇄 10%"] = {
392047,
},
["대지의 날씨"] = {
392056,
},
["꿰뚫는 송곳니"] = {
392053,
392054,
398501,
449941,
461850,
},
["용 전투"] = {
392057,
},
["Wind - centaur flavor [DNT]"] = {
392112,
},
["공루 - 쉬엔의 힘"] = {
392069,
},
["쓰러진 자의 영혼 신호"] = {
392070,
},
["온천 꽃"] = {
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
["불안정한 비전 전지"] = {
392100,
},
["이야기 전개: 바위 등반"] = {
392092,
},
["이야기 전개: 분류"] = {
392095,
},
["무쇠살이 격파자"] = {
392098,
397432,
397442,
397443,
397444,
},
["육성의 휴면"] = {
392099,
392101,
392103,
},
["포효의 모래"] = {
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
["향신료를 듬뿍 바른 허벅지 고기"] = {
412531,
},
["꿈의 선물"] = {
392124,
392146,
},
["순간이동 책"] = {
392130,
392139,
},
["부정한 물어뜯기"] = {
392131,
},
["Wearing a Mud mask [DNT]"] = {
392134,
},
["[DNT] Achievement Credit - Air"] = {
392140,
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
["새끼 오리 모험가"] = {
392158,
392246,
},
["댐의 군대"] = {
392161,
},
["힘의 하늘빛 돌"] = {
392164,
392165,
},
["골짜기의 장미"] = {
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
["사르가의 부적"] = {
392200,
392209,
},
["[DNT] Get Bone"] = {
392211,
392212,
},
["[DNT] Teleport Visuals"] = {
392213,
},
["노쿠드 훈련 과정"] = {
392215,
},
["그리핀의 선물"] = {
392216,
},
["원시의 땅 울리기"] = {
392222,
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
["강풍의 보호"] = {
392241,
},
["[DNT] Wave Plush"] = {
392242,
},
["평온의 온천 활공기"] = {
392245,
393800,
},
["[DNT] Get Plush"] = {
392249,
392251,
392252,
},
["조화로운 만개"] = {
392256,
},
["지진의 장화"] = {
392258,
},
["Caught in Water Trap [DNT]"] = {
392259,
392266,
},
["사냥꾼 대 자연"] = {
392271,
},
["강대한 회전"] = {
392273,
392278,
},
["사냥꾼의 가장 친한 친구"] = {
392275,
},
["대물 찾기 취소"] = {
392276,
},
["혈족 보살피기"] = {
392277,
392292,
},
["엮기"] = {
392282,
392291,
},
["대물 발견!"] = {
392286,
},
["관목"] = {
392301,
},
["풍부한 토양"] = {
392315,
},
["Water Trap Visual [DNT]"] = {
392316,
},
["강물 수영"] = {
392321,
392596,
},
["대격변의 도래"] = {
392324,
},
["푸른 신록"] = {
392325,
},
["뿔 들이받기"] = {
392330,
392332,
},
["Water Beam [DNT]"] = {
392333,
},
["격변의 주먹"] = {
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
["기계복"] = {
392357,
392361,
},
["Kill Credit: Spear [DNT]"] = {
392358,
},
["집어삼켜짐"] = {
392362,
1232272,
1234344,
1247180,
1276292,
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
["[DNT] Drakonid Magic Painting"] = {
392371,
},
["[DNT] Create Item - The Black Locus"] = {
392374,
},
["[DNT] Dracthyr Initial Login (Template Only)"] = {
392377,
},
["분골의 충격"] = {
392383,
392385,
392386,
392387,
},
["치명적인 혼합물"] = {
392384,
},
["화염 아귀"] = {
392394,
},
["천둥의 턱"] = {
392395,
},
["용의 섬 옷감 수거법"] = {
392396,
},
["바람으로 봉인된 마나 용기"] = {
392421,
},
["딱정벌레 찌르기"] = {
392411,
392412,
},
["딱정벌레 돌진"] = {
392413,
392414,
392416,
},
["싸늘한 수정 중첩"] = {
392417,
},
["봉인 풀기"] = {
392418,
},
["봉인 깨뜨리기"] = {
392420,
},
["하브 돕기"] = {
392422,
392429,
},
["대지 깨우기"] = {
403209,
},
["[DNT] Shield Equipped"] = {
392437,
},
["새끼 오리"] = {
392439,
392441,
},
["가죽 무두질"] = {
392440,
},
["산양의 분노"] = {
392442,
},
["연계"] = {
392443,
392444,
392446,
392447,
392483,
395026,
},
["비늘 무두질"] = {
392445,
},
["지질 격돌"] = {
392449,
},
["성난 박치기"] = {
392455,
392458,
},
["지저귐"] = {
392456,
},
["성난 전력 질주"] = {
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
["Setting Bait Catch-Up [DNT]"] = {
392477,
392478,
392479,
},
["[DNT] Bow of Sartaq visual"] = {
392485,
},
["영혼의 맹공"] = {
392492,
392497,
392512,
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
["새끼 오리 배부름"] = {
392504,
},
["물 위의 배 확인"] = {
392506,
},
["죽음예언자"] = {
392507,
},
["[DNT] Entrance Convo"] = {
392515,
},
["[DNT] Full Absorb Storm Damage"] = {
392516,
},
["[DNT]Grimrail Assault Skip Protection"] = {
392518,
},
["차 홀짝이기"] = {
392520,
392702,
1270881,
},
["용의 분출 소환"] = {
392521,
},
["Decharge Essence [DNT]"] = {
392523,
},
["새끼 용뿔두꺼비 도약 돌진"] = {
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
["업적 측정기"] = {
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
["슬픔과 분노"] = {
392538,
},
["[DNT] Find Bread (Quest)"] = {
392558,
},
["과정 시작"] = {
392559,
},
["Count Harpooners (DNT)"] = {
392560,
},
["휘도는 파괴"] = {
392561,
392563,
392565,
},
["[DNT] War Axe of Berke visual"] = {
392567,
},
["용암의 피"] = {
410643,
1306111,
},
["우레 작렬"] = {
435222,
435607,
435615,
436793,
},
["폭풍분쇄의 도약"] = {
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
["정수 감지"] = {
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
["이스카라로 항해"] = {
392595,
},
["우회 암호 삽입"] = {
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
["전채 요리 즐기는 중"] = {
392618,
423222,
},
["과일 요리 즐기는 중"] = {
392619,
423218,
},
["포도주 홀짝이기"] = {
392620,
},
["희미하게 빛나는 비늘"] = {
392622,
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
["거친 용비늘호 기다리기"] = {
392634,
},
["[DNT] Dragonspawn Cooking"] = {
392637,
},
["Wearing Hot Springs Sunglasses [DNT]"] = {
392639,
},
["멋쟁이!"] = {
392643,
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
["주문각인 전문화 습득"] = {
392652,
},
["가죽세공 전문화 습득"] = {
392654,
},
["채광 전문화 습득"] = {
392655,
},
["파멸의 뛰어오르기"] = {
392660,
},
["자라딘의 전리품 가면"] = {
392661,
},
["희망의 연 풀기"] = {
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
["얼음의 회오리"] = {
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
["가시멧돼지의 긍지"] = {
392692,
},
["Unique Creature Ping - 1 (DNT)"] = {
392694,
},
["텅 빈 영혼 우리"] = {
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
["잠결덩굴 차"] = {
392726,
},
["거품 백일홍 차"] = {
392727,
},
["할퀴는 절단"] = {
392734,
404945,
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
["출발 속도 증폭"] = {
392752,
392886,
401659,
},
["부패 토템 소환"] = {
392755,
},
["뇌우의 숨결"] = {
1293154,
1293155,
1293167,
},
["산양의 도약"] = {
392762,
392764,
392765,
392766,
},
["Cancel Aura and Update Phase Shift"] = {
392769,
},
["저항의 용비늘호 기다리기"] = {
392770,
},
["Cover: Gossip Option [DNT]"] = {
392775,
392805,
392809,
392813,
},
["잔혹한 일격"] = {
392777,
},
["거품 무는 광전사"] = {
392792,
392793,
},
["Unique Creature Ping - 3 (DNT)"] = {
392798,
},
["혼스왈드의 보조 투구"] = {
392799,
},
["Unique Creature Ping - 4 (DNT)"] = {
392801,
},
["국지적 폭풍포식자"] = {
392802,
},
["방해꾼 염소"] = {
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
["작살 당기기, 용암"] = {
392822,
},
["Release Fish [DNT]"] = {
392823,
},
["끝내주는 껍질의 칸 일당"] = {
392827,
},
["Interact  (Summon Trained Magamammoth )"] = {
392830,
392831,
392834,
},
["진흙 목욕"] = {
392833,
392836,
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
["굶주린 물어뜯기"] = {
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
["치명적인 달려들기"] = {
392854,
},
["대물 소환 (얼음 게)"] = {
392861,
},
["[DNT] Cancel Conversation 1"] = {
392865,
},
["지옥의 매애애애"] = {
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
["태산의 경화"] = {
392896,
397185,
},
["Cosmetic Water Chain Restraint - Right (DNT)"] = {
392897,
},
["Cosmetic Water Chain Restraint - Left (DNT)"] = {
392898,
},
["게걸스러운 배출"] = {
392900,
},
["Channel: Spell Practice - Blue [DNT]"] = {
392901,
},
["[DNT]Stun Boss"] = {
392905,
408906,
},
["태산의 자손"] = {
392909,
393748,
},
["심오한 반박"] = {
392910,
},
["흔들림없는 영혼"] = {
392911,
},
["Lightning Shield Bunny [DNT]"] = {
392912,
},
["Goblin Trap Appearance [DNT]"] = {
392913,
},
["천상의 통찰"] = {
392914,
},
["성질 두 배"] = {
392927,
},
["티리온의 헌신"] = {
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
["야생의 질주"] = {
392932,
392933,
392934,
},
["추앙"] = {
392938,
414411,
},
["Conversation Aura: Talk Only - upper body [DNT]"] = {
392942,
396209,
},
["[DNT] Ping Slurpo to Spawn"] = {
392948,
},
["[DNT] Toss Salt"] = {
392949,
},
["경계를 모르는 구원"] = {
392951,
},
["저항의 발차기"] = {
392957,
},
["마력 깃든 주입"] = {
392961,
},
["주문 막기"] = {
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
["하늘탑"] = {
392991,
393048,
},
["침묵의 용암"] = {
392992,
},
["비취의 길"] = {
392994,
},
["해일의 질주"] = {
393006,
393013,
393023,
393025,
393026,
},
["특화: 천공의 기원"] = {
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
["신의 축복 연마"] = {
393027,
},
["격노의 던지기"] = {
393029,
},
["신성한 방패 연마"] = {
393030,
},
["평온의 화염 차"] = {
393034,
},
["위기 극복의 저력"] = {
393038,
393071,
},
["하늘의 손길"] = {
393047,
405044,
},
["하늘의 손길 소진"] = {
393050,
},
["일천이빨 피라냐"] = {
393059,
},
["하늘빛 가시고기"] = {
393060,
},
["날개돋이 해마"] = {
393061,
},
["시간의 용머리"] = {
393062,
},
["비늘배 고등어"] = {
393063,
},
["섬지느러미 황새치"] = {
393064,
},
["일렁이는 보물"] = {
393065,
},
["서리지느러미 다랑어"] = {
393066,
},
["오색 도약꾼"] = {
393068,
},
["[DNT] Ride Minecart Ready"] = {
393069,
},
["New Class Order"] = {
393070,
},
["명예의 훈장"] = {
393075,
432163,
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
["지맥 정렬"] = {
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
["금단의 절기"] = {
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
["헌신적인 수호자 연마"] = {
393114,
},
["대물 처리 (작살 적중!) (위협 수준 감소)"] = {
393119,
407575,
},
["방랑하는 회오리바람"] = {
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
["폭풍의 관"] = {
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
["작살 광선 시험용 주문"] = {
393205,
},
["정기 소진"] = {
393208,
},
["오후나 알 운반 중"] = {
393210,
},
["안개의 골짜기 7AB 단계 퀘스트 시작"] = {
393216,
},
["Hellish Bleat [DNT]"] = {
393219,
},
["알 보관"] = {
393220,
},
["전원 환호!"] = {
393223,
},
["[DNT] Drakonid Lifting"] = {
393247,
393257,
393260,
396871,
396878,
},
["부정한 동료 일으키기"] = {
393250,
},
["이스카라 수습생"] = {
393254,
393255,
},
["직계 제자"] = {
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
["카딘의 지혜"] = {
393294,
},
["얼음살이 통솔자"] = {
393295,
},
["칭얼거리기"] = {
393301,
},
["화염의 일침"] = {
393312,
},
["화염살이 파멸자"] = {
393314,
},
["[DNT]Arctic Slam AI Aura"] = {
393316,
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
["오후나 부화"] = {
393322,
},
["[DNT] Tuskarr Apprentice Collecting"] = {
393323,
},
["노쿠드 돌진"] = {
393324,
393325,
},
["Despawn Missiles (DNT)"] = {
393329,
},
["굴하지 않는 공세"] = {
393334,
393348,
393358,
393407,
},
["응집된 폭풍"] = {
393532,
},
["[DNT] Eclipse Lake - WQ 01 - Ping - 4"] = {
393338,
},
["[DNT] Eclipse Lake - WQ 01 - Ping - 5"] = {
393342,
},
["과정 디버그"] = {
393343,
},
["시나리오 지역 내"] = {
393349,
},
["[DNT] Jump to Pedestal"] = {
393354,
},
["평온한 정신"] = {
393357,
},
["[DNT] Aura: In Area Trigger"] = {
393360,
397328,
397344,
},
["대지 분쇄의 숨결"] = {
393367,
},
["불안정화 프로토콜"] = {
393368,
},
["세나리우스의 인도"] = {
393371,
393381,
393418,
},
["영양분 넘치는 포만감"] = {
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
["드라코니움 파수 방패"] = {
393404,
},
["지진의 격돌"] = {
393406,
393419,
393420,
393436,
393437,
393472,
438512,
438515,
447273,
447275,
456942,
},
["바람의 춤"] = {
393413,
414132,
432180,
432181,
},
["드라코니움 거대 도끼"] = {
393416,
},
["[DNT] Ping Crystalspine Winner"] = {
393424,
},
["섬광의 발톱"] = {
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
["망꾼 지원자"] = {
393450,
393474,
},
["경화된 비늘"] = {
393453,
},
["폭풍살이 강탈자"] = {
393459,
},
["Disarm (visual)"] = {
393461,
},
["경주 시간 안내"] = {
393462,
393529,
},
["야만적인 보복"] = {
393465,
},
["Don't Fight Me [DNT]"] = {
393466,
},
["철거"] = {
393476,
393478,
1266275,
1266286,
},
["On Defiant Dragonscale [DNT]"] = {
393479,
},
["살상 지대"] = {
393480,
459919,
1232952,
},
["역전 덫"] = {
393508,
},
["[DNT] Whelpling Conditional Name Override"] = {
393509,
393664,
393732,
393736,
393737,
},
["용암 양동이"] = {
393510,
393526,
},
["허초"] = {
393515,
393516,
},
["Event if Q03a/b Both Done [DNT]"] = {
393517,
394039,
},
["가열된 발구르기"] = {
393521,
393522,
393524,
393525,
},
["부식 덫"] = {
393527,
393545,
},
["Channel: Carry Bookstack Upper [DNT]"] = {
393530,
},
["빙결의 대기"] = {
393531,
},
["[DNT] Scalewatch Caverns - WQ 01 - Kill Credit"] = {
393534,
},
["10.0 Sound"] = {
393541,
},
["강풍 휩쓸기"] = {
393547,
},
["연쇄 번개 숨결"] = {
393556,
393564,
},
["잿더미파편 점화자"] = {
393573,
393576,
},
["대가의 망치"] = {
393853,
396958,
},
["뿔 휩쓸기"] = {
393584,
},
["상인 아이템 소환 해제"] = {
393591,
},
["마력 배출"] = {
393599,
},
["파편화된 마력 핵 소환"] = {
393600,
},
["태산의 창"] = {
393615,
393616,
393619,
},
["[DNT] Scalewatch Caverns - WQ 01 - Take Key"] = {
393625,
},
["부정 죽음의 기사 직업 세트 4세트"] = {
394896,
},
["산맥의 파열"] = {
393667,
393669,
393671,
393676,
393680,
393694,
},
["산산이 조각난 파편"] = {
1236704,
1236713,
},
["무기 전사 직업 세트 4세트"] = {
393706,
},
["심장관통자"] = {
393718,
},
["강풍 강하"] = {
393772,
393773,
},
["Dracthyr: Azure Strike [DNT]"] = {
393733,
},
["불타는 망치"] = {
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
["힘없는 꽃"] = {
393744,
393750,
},
["Dracthyr: (TimeSpiral>ObsidianScales) [DNT]"] = {
393745,
},
["Sparring Aura: AzureStrike/Pyre/TimeSpiral/ObsidianScales [DNT]"] = {
393746,
},
["완전 수리"] = {
393757,
},
["Event if Expansion Live [DNT]"] = {
393770,
},
["모험 모드"] = {
393788,
},
["땜질: 만능 생명 교정기"] = {
393796,
},
["방어 시스템 활성화"] = {
393798,
},
["[DNT] Coulisa Flavor - Entrance"] = {
393805,
},
["대지 격류"] = {
393806,
},
["Water Spout (DNT)"] = {
393814,
},
["합선 회로"] = {
393815,
},
["탐지 프로토콜"] = {
393816,
},
["경화된 조각"] = {
393817,
},
["뿔 휘두르기"] = {
393820,
},
["Putting on Hot Springs Sunglasses [DNT]"] = {
393821,
},
["내면의 투쟁"] = {
393822,
},
["만능 생명 교정기 충전 중"] = {
393829,
},
["흐르는 용암의 베기"] = {
393842,
},
["칼라시 날개분쇄자"] = {
394390,
},
["아쉬카즈의 분노"] = {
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
["티탄 도약 장치 비활성화"] = {
393854,
},
["파수꾼 부르기"] = {
393855,
393946,
393947,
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
["티탄 도약 장치 - 대지에서 불로"] = {
393863,
},
["흑요석 비늘의 보주"] = {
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
["에메랄드 섬 켄타우로스 행렬"] = {
393874,
},
["Summon Reverse Polymorphic Rune [DNT]"] = {
393875,
},
["[DNT] Ruby Gardener - Digging Action"] = {
393877,
393878,
},
["휩쓰는 불길"] = {
393880,
393881,
},
["티탄 도약 장치 - 불에서 대지로"] = {
393883,
},
["Zeldis Flung [DNT]"] = {
393885,
},
["불타는 절망"] = {
393886,
},
["티탄 도약 장치 - 대지에서 냉기로"] = {
393887,
},
["티탄 도약 장치 - 냉기에서 대지로"] = {
393889,
},
["카드 피해 반전"] = {
393891,
},
["하늘빛 보관소 우두머리 01로 통하는 차원문"] = {
393902,
},
["[DNT] All Whelpling Conditional Name Override"] = {
393904,
},
["티탄 파편 방출"] = {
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
["전쟁 명령"] = {
393933,
},
["별재봉사"] = {
393940,
},
["별의 동료"] = {
393954,
},
["저무는 황혼"] = {
393956,
393957,
},
["[DNT] Drakonid Sitting/Reading - Left Hand"] = {
393975,
},
["Slyvern Mount Bought [DNT]"] = {
393976,
},
["모래 상실"] = {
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
["재이동"] = {
393999,
},
["화려한 가죽 복장"] = {
394001,
},
["[DNT] Delayed Conditional Name"] = {
394004,
394020,
},
["경작자의 색"] = {
394005,
},
["광산을 흔드는 장비"] = {
394006,
},
["제품 등급 전시품"] = {
394007,
},
["멋쟁이의 매력"] = {
394008,
},
["관심 낚시"] = {
394009,
1303610,
},
["글라이더 차량"] = {
394012,
},
["빛나는 눈썰미"] = {
394015,
},
["예술가의 의복"] = {
394016,
},
["그림자 기술 연마"] = {
394023,
},
["[DNT] Throw Bomb"] = {
394024,
},
["[DNT] Drop Bomb"] = {
394025,
},
["즐거움 감지"] = {
394040,
394042,
},
["[DNT] Scalewatch Caverns - WQ 01 - Give Key"] = {
394051,
},
["DNT - Iskaara Tuskarr - Rank 02 Unlock Quest"] = {
394052,
},
["용의 섬 추적자"] = {
394053,
394077,
},
["낙수의 축복"] = {
394054,
},
["선봉대의 결의"] = {
394056,
},
["DNT - Iskaara Tuskarr - Rank 15 Unlock Quest"] = {
394057,
},
["해부학 지식"] = {
394059,
},
["벌침"] = {
394060,
},
["꿈의 주민"] = {
394065,
},
["DNT - Valdrakken Accord - Rank 02 Unlock Quest"] = {
394071,
},
["[DNT] Garden Flavor - B"] = {
394075,
},
["적중 중단"] = {
394078,
394857,
395063,
397824,
},
["[DNT] Flappucino Aura"] = {
394091,
},
["늙은 벨피르 기다리기"] = {
394092,
},
["바람에 실린 골분"] = {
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
["공중 돌격"] = {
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
["제련소 분출"] = {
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
["지역 수락"] = {
394163,
},
["[DNT] Gelikyr Kids Flavor Convos"] = {
394169,
},
["취약점 타격"] = {
394173,
},
["하늘재봉술"] = {
394176,
394177,
394178,
},
["[DNT] Pick Hooves"] = {
394179,
},
["시간재봉술"] = {
394180,
394181,
394182,
},
["수제 요람 맥주"] = {
394184,
394185,
394196,
},
["룬새김 세레바이트 마법막대"] = {
394189,
},
["페스카의 보호"] = {
394202,
},
["낙수의 축복 복원"] = {
394204,
},
["체그의 끈기"] = {
394205,
},
["[DNT] Pickaxe Attack 1h Snow Poof"] = {
394206,
},
["번식하는 묘목 시전"] = {
394231,
394236,
394247,
394248,
394249,
394250,
394251,
394252,
},
["잔혹한 영감"] = {
394215,
},
["[DNT] Gelikyr Flavor - Self Ping"] = {
394241,
},
["[DNT] Dracthyr Evoker Login RTC (Post-Movie) Room 01"] = {
394245,
},
["잔혹한 직관"] = {
394253,
},
["코발트 자객"] = {
394258,
394259,
},
["게 덫 던지기"] = {
394261,
394266,
394270,
},
["세계파괴자의 격노"] = {
394268,
},
["흉포한 저미기"] = {
394263,
394264,
394265,
},
["[DNT] Ensnaring Trap"] = {
394271,
},
["골렘 서기"] = {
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
["물 꼬챙이"] = {
394288,
},
["주그므옳의 징표"] = {
394291,
},
["Bubbled [DNT]"] = {
394297,
406721,
},
["살육 명령"] = {
394298,
},
["고통받는 작전사령관의 기억"] = {
394304,
394305,
},
["묵직한 돌바위"] = {
394307,
},
["쾌속의 죽음"] = {
394309,
},
["비밀 책략"] = {
394320,
},
["사악한 책략"] = {
394321,
},
["희미한 광채"] = {
394335,
},
["소금 쐐기"] = {
394336,
},
["서리 발톱"] = {
394355,
},
["[DNT] Alvin the Anvil is, in fact, an Anvil"] = {
394363,
394364,
},
["사냥감 색적"] = {
394366,
},
["사냥감 적중"] = {
394371,
},
["[DNT] Eating Dragonfruit"] = {
394372,
},
["멋쟁이의 귀환!"] = {
394379,
},
["조준 집중"] = {
394384,
},
["Zeldis Sunglasses stolen [DNT]"] = {
394387,
},
["야수의 세례"] = {
394388,
},
["[DNT] Taivan has Stopped Self Version"] = {
394389,
},
["[DNT] Hold Watering Can"] = {
394396,
},
["무한한 가능성"] = {
394402,
1240028,
1248240,
1248244,
1249990,
1250095,
1250120,
1250121,
1250279,
1250321,
1250322,
1251032,
1252696,
1271328,
},
["보조 탑승자 무효화"] = {
394407,
},
["놓아주기"] = {
394408,
},
["별무리 모으기"] = {
394412,
},
["굶주린 분노"] = {
394413,
1221133,
},
["수분 보충!"] = {
394424,
},
["화염 안정화"] = {
394427,
394482,
},
["맹렬한 노쿠드의 분노"] = {
394429,
},
["[DNT] Ping Gerithus"] = {
394445,
},
["혈족지기의 방벽"] = {
394456,
},
["용 문양 공명"] = {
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
["냉기와 불의 감화"] = {
394460,
},
["불과 대지의 감화"] = {
394461,
},
["냉기와 대지의 감화"] = {
394462,
},
["Life Pools Landing Timeline Scene Cancel [DNT]"] = {
394481,
},
["Review Box Used [DNT]"] = {
394484,
},
["우렁찬 돌풍"] = {
454948,
},
["배를 잘못 찾아옴"] = {
394490,
394491,
},
["분출의 땅 울리기"] = {
394508,
1221383,
},
["화산의 지각 변동"] = {
394496,
394499,
394502,
394503,
},
["시간 왜곡사"] = {
394544,
},
["영롱한 힘"] = {
394550,
},
["생명불꽃"] = {
394552,
443176,
443177,
},
["활발한 생명의 피"] = {
394559,
394570,
},
["격렬한 포효"] = {
394563,
},
["치명적인 성장"] = {
394565,
},
["밀어닥치는 생명의 피"] = {
394571,
},
["혹한의 격노"] = {
394573,
},
["[DNT] Sit + Eat Cooked Meat"] = {
394586,
394587,
},
["온도 낮추기"] = {
394588,
394590,
394596,
},
["광폭한 탄막"] = {
394604,
394606,
},
["빛의 직조"] = {
394609,
},
["Sunglasses stolen slime pulse [DNT]"] = {
394613,
},
["Cosmetic - Eat"] = {
394615,
},
["Zeldis Ooze found [DNT]"] = {
394617,
},
["지나간 시간의 목걸이"] = {
394621,
},
["사면의 방패"] = {
394624,
},
["신속한 돌진"] = {
394639,
},
["무자비한 꿰뚫기"] = {
394647,
},
["부패의 분사"] = {
394654,
},
["지진 축적"] = {
394651,
},
["기름진 위장병"] = {
394658,
},
["Force: Return to Deck [DNT]"] = {
394661,
394739,
},
["수액괴물 배출"] = {
394663,
394690,
},
["빛의 불꽃봉"] = {
394667,
},
["원소 전문가"] = {
394670,
},
["Force: Teleport to Docks [DNT]"] = {
394671,
394742,
398440,
},
["혼돈의 정기 소용돌이"] = {
394677,
},
["[DNT] Inside The Tower"] = {
394678,
},
["혼돈의 환란"] = {
394679,
},
["Storm Announcement [DNT]"] = {
394695,
},
["꺼지지 않는 빛"] = {
394709,
},
["빛의 우군"] = {
394714,
394715,
},
["튕겨내는 빛"] = {
394727,
},
["기원의 집중"] = {
394729,
},
["토템의 감화"] = {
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
["불경한 거래"] = {
394747,
},
["짧은 여행"] = {
394754,
},
["카드가의 하수인"] = {
394759,
},
["칼렉고스의 지원"] = {
394760,
396403,
},
["탈것 타기 오라 없음"] = {
394761,
400539,
},
["액체 파열"] = {
394762,
},
["손등 베기"] = {
394763,
},
["[DNT] Move Boss to Cosmetic Phase"] = {
394772,
},
["이글거리는 유성"] = {
394776,
},
["양조사의 운율"] = {
394797,
},
["뜨거운 포효"] = {
396610,
},
["[DNT] Cancel Primalist RP"] = {
394830,
},
["위험천만한 승부!"] = {
394831,
},
["문양 알림"] = {
394835,
},
["Kill Credit: Hunt Complete"] = {
394836,
},
["Maddened By Storm [DNT]"] = {
394850,
},
["Kill Credit: Dragonbane Keep Complete"] = {
394851,
},
["전투 승리 추가 효과"] = {
394852,
395044,
395046,
395047,
395048,
},
["청동 강하"] = {
394861,
},
["부정한 주입"] = {
1216919,
1230557,
1230560,
},
["냉기 안정화"] = {
394870,
394874,
},
["Kill Credit: Feast Complete"] = {
394877,
},
["대지 안정화"] = {
394878,
394880,
},
["매서운 후속타"] = {
394879,
},
["폭풍 안정화"] = {
394881,
394883,
},
["칼렌도르무 신호"] = {
394882,
394945,
},
["파쇄의 돌격"] = {
394887,
394891,
394897,
394901,
394905,
394907,
394911,
},
["무자비한 기회주의자"] = {
394888,
},
["흑요석 성채 건너뛰기"] = {
394889,
},
["Phase: NEVER [DNT]"] = {
394892,
},
["불꽃의 매질"] = {
394893,
},
["연마한 검"] = {
394894,
},
["불타는 격돌"] = {
415408,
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
["창조의 빛"] = {
395998,
},
["천상의 숙적"] = {
397118,
397119,
397478,
},
["양면의 춤"] = {
394930,
},
["전율의 추구자"] = {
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
["노쇠한 영혼"] = {
394958,
},
["[DNT] Earth Dissolve In"] = {
394960,
413400,
},
["그림자 집결"] = {
394961,
},
["[DNT] Frost Dissolve In"] = {
394962,
},
["어둠의 몽상"] = {
394963,
},
["흔들리는 종유석"] = {
394989,
},
["가벼운 독칼"] = {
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
["능숙한 마무리"] = {
395003,
},
["마력의 폭발"] = {
395006,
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
["고드름 혼합물 뿌리기"] = {
395050,
},
["Keep Icicle Brew Handy [DND]"] = {
395051,
},
["Channel: Earth to Target (Stunned) (Between Hands) [DNT]"] = {
395053,
},
["작열하는 화염"] = {
395054,
},
["[DNT] Conversation Aura"] = {
395055,
1303305,
},
["흑요석 바위-실명"] = {
395058,
},
["대지의 연결"] = {
395061,
},
["[DNT] Granyth Energy Drain"] = {
395070,
},
["conversation test [DNT]"] = {
395071,
},
["무한"] = {
401218,
404159,
404163,
404377,
404390,
404398,
404399,
404401,
404412,
404414,
404416,
404567,
405653,
407257,
408021,
410510,
410815,
412028,
412335,
412336,
415478,
416276,
416277,
416960,
421685,
427924,
},
["[DNT] Tuskarr Holding Lantern"] = {
395075,
},
["용암 쏟아내기"] = {
395080,
395082,
395084,
395094,
},
["[DNT]Corrupt Soul"] = {
395083,
},
["[DNT] Khadgar Ready State"] = {
395089,
},
["새끼용"] = {
395095,
},
["길 잃은 아르빌로 기다리기"] = {
395098,
},
["특가품 사냥꾼"] = {
395099,
},
["고독한 발걸음"] = {
395103,
395104,
395105,
395106,
395107,
},
["지키는"] = {
395111,
},
["용암턱"] = {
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
["칠흑의 힘"] = {
411349,
},
["말끔한 뿔두꺼비 보물 자루"] = {
395155,
},
["묵직한 뿔두꺼비 보물 자루"] = {
395156,
},
["도망쳐요!"] = {
395158,
},
["불시의 일격!"] = {
395161,
},
["원시의 지진"] = {
395165,
},
["Cancel Pulling Weeds [DNT]"] = {
395170,
},
["Wearing Several Hot Springs Lei [DNT]"] = {
395171,
},
["불타는 집게발"] = {
395173,
},
["Display Campaign (DNT)"] = {
395176,
},
["용비늘 원정대 영예"] = {
395181,
},
["막무가내"] = {
395183,
396749,
},
["폭풍의 파열"] = {
395203,
395204,
},
["발드라켄 협의회 영예"] = {
395209,
},
["무모한 출혈"] = {
395212,
},
["[DNT] Trapped Warden Cosmetic"] = {
395218,
},
["In Upper Seat of the Aspects [DNT]"] = {
395219,
},
["[DNT] Time Bubble Beam"] = {
395221,
},
["분쇄의 화염"] = {
395226,
395228,
},
["상인 재생성"] = {
395223,
},
["[DNT] Kill Credit: Watched SotA IGC"] = {
395229,
},
["Tuskarr Weapon Ready [DNT]"] = {
395230,
},
["영혼의 돌진"] = {
1288300,
},
["[DNT] Colossal Causality - Death Cosmetic"] = {
395232,
},
["[DNT] Bloodelf hurt"] = {
395233,
1257109,
},
["신록의 화살"] = {
395244,
},
["Check Threat List for Wranglers [DNT]"] = {
395251,
},
["바람 강화"] = {
395264,
},
["오색 광석"] = {
395269,
},
["폭풍 격화"] = {
395272,
395341,
},
["꿈결꽃"] = {
395275,
},
["[DNT] Player Storm Buff"] = {
395280,
},
["특이한 생가죽"] = {
395282,
},
["차원문 효과: 발드라켄"] = {
395287,
},
["Explorers Wagon Light Load [DNT]"] = {
395294,
},
["티탄의 격돌"] = {
395301,
},
["하늘빛 재앙"] = {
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
["원시비룡 생포 중"] = {
395340,
},
["Remove Visible Aura [DNT]"] = {
395344,
},
["파편화된 존재"] = {
395351,
},
["Channel: Show-Off (Multiple Elements) [DNT]"] = {
395357,
},
["마루크 켄타우로스 영예"] = {
395358,
},
["풀려난 투스카르"] = {
395360,
},
["[DNT] Drop Toy"] = {
395365,
},
["반복되는 방어"] = {
395368,
395370,
},
["Boss Emote to Wranglers [DNT]"] = {
395371,
},
["플린 보호"] = {
395373,
},
["원시의 쇄도"] = {
395378,
397086,
1272154,
},
["숨결 사전 시전"] = {
395403,
},
["[DNT] Destroyer Death Ping"] = {
395405,
},
["이리디크론 감금됨"] = {
395409,
},
["[DNT] Destroyer Spawn Ping"] = {
395410,
},
["비라노스 감금됨"] = {
395411,
},
["비취불꽃 낙인"] = {
395413,
395414,
},
["접촉 치유"] = {
395416,
395428,
},
["아드레날린 촉진 연마"] = {
395422,
395424,
},
["위대한 매머드 도둑"] = {
405751,
405752,
405759,
},
["[DNT] Cancel Trouble with Taivan Auras"] = {
395430,
},
["생선 총기 장화"] = {
395436,
},
["생선 총기 장화 폭발"] = {
395438,
},
["[DNT] Gunfish Boots - Override Button"] = {
395441,
},
["[DNT] Obtain Primal Bear Cub"] = {
395443,
},
["영혼 인장"] = {
395446,
},
["요격병"] = {
395452,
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
["상승 기류 작렬"] = {
395464,
},
["봉인술"] = {
395479,
395484,
395494,
395500,
},
["가혹한 바람"] = {
395491,
},
["날뛰는 번개"] = {
474019,
},
["[DNT] Back to the Seat of the Aspects"] = {
395502,
},
["시간 화살"] = {
395506,
},
["폭풍포식자"] = {
395887,
395889,
},
["살아있는 지옥불"] = {
395553,
},
["[DNT] Cosmetic Spawn State"] = {
395566,
},
["[DNT] Generic - 10s Fear"] = {
395582,
},
["이스카라 투스카르 영예"] = {
395584,
},
["[DNT]Hunting Party - Zone 1 - Aura - Timer"] = {
395596,
},
["[DNT] Rocdrop Ping"] = {
395604,
},
["땅벌레 비명"] = {
395606,
},
["얼어붙은 자물쇠"] = {
395608,
},
["푸른깃의 아군"] = {
395622,
395623,
},
["커지는 달팽이"] = {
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
["끔찍한 창조물"] = {
395643,
395645,
},
["공 내려놓기"] = {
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
["Testing [DNT]"] = {
395682,
400609,
},
["대지의 핵 되살리기"] = {
395684,
},
["놀란 깨물기"] = {
395695,
},
["용의 섬 분쇄"] = {
395696,
},
["반짝이는 비늘 생가죽"] = {
395700,
},
["원시의 승천"] = {
395707,
395783,
},
["코인 넣기"] = {
395716,
},
["어둠땅 선택"] = {
395719,
397733,
},
["장난감 01 T1 놓기"] = {
395720,
},
["장난감 - 생성 시"] = {
395723,
},
["상품 획득 - 장난감 01"] = {
395726,
},
["순간이동: 알터랙 계곡"] = {
395727,
},
["Anim Replacement Set"] = {
395732,
},
["Explorer Cat Hat [DNT]"] = {
395738,
},
["얼음 물고기 투하"] = {
395782,
},
["In Fishing Hole: Over Water [DNT]"] = {
395785,
},
["루비 생명의 웅덩이"] = {
395786,
},
["[DNT]RP Player Range Check Area Trigger"] = {
395788,
},
["관 모양 서프보드"] = {
395789,
},
["순간이동: 서리늑대 요새"] = {
395790,
},
["추레한 서프보드"] = {
395791,
},
["스랄의 귀환석"] = {
398099,
},
["도둑맞음!"] = {
395794,
395858,
},
["Channel: Hold Surfboard Overhead (Kid) [DNT]"] = {
395801,
},
["플레이어 선택 실행"] = {
395806,
419532,
},
["측량사의 노련한 두건"] = {
395807,
},
["Channel: Hold Surfboard On Side [DNT]"] = {
395808,
},
["측량사의 노련한 장식끈"] = {
395809,
},
["뼈를 부수는 강타"] = {
395810,
395811,
},
["측량사의 노련한 장갑"] = {
395813,
},
["측량사의 노련한 바지"] = {
395814,
},
["측량사의 노련한 어깨보호구"] = {
395815,
},
["죽지 않는 분노"] = {
395819,
},
["[DNT] Contribution Made (10)"] = {
395823,
},
["들쭉날쭉한 자상"] = {
395824,
395832,
},
["장난감 상호작용 시"] = {
395825,
},
["절단의 꿰뚫기"] = {
395827,
},
["온아라의 입맞춤"] = {
395830,
},
["개척자의 단련된 코이프"] = {
395839,
},
["Channel: Surfboard On Back [DNT]"] = {
395840,
},
["개척자의 단련된 사슬허리띠"] = {
395844,
},
["개척자의 단련된 손장갑"] = {
395845,
},
["개척자의 단련된 다리보호대"] = {
395847,
},
["개척자의 단련된 쐐기"] = {
395851,
},
["묵직한 후려치기"] = {
395855,
},
["선구자의 숙련 허리띠"] = {
395863,
},
["선구자의 숙련 수도두건"] = {
395864,
},
["선구자의 숙련 장갑"] = {
395865,
},
["선구자의 숙련 다리보호구"] = {
395867,
},
["선구자의 숙련 어깨보호구"] = {
395868,
},
["Wakeboarding Rope [DNT]"] = {
395876,
},
["[DNT] Spirit of Thunder Ridge Wisp Visual"] = {
395877,
},
["탐험가의 전문 건틀릿"] = {
395879,
},
["탐험가의 전문 어깨덮개"] = {
395880,
},
["탐험가의 전문 경갑"] = {
395881,
},
["탐험가의 전문 투구"] = {
395883,
},
["탐험가의 판금 가슴보호대"] = {
395886,
},
["[DNT] Hornswog Chorus Event Timer - Sound Only"] = {
395891,
},
["분출하는 기반암"] = {
395896,
398067,
},
["굳건한 발"] = {
395900,
},
["[DNT] Restrict Player Targeting"] = {
395901,
},
["혹한의 발걸음"] = {
395902,
395903,
},
["깨어나는 바람"] = {
395932,
},
["Auto-Grant Talent [DNT]"] = {
395933,
395945,
},
["괴저 토템 소환"] = {
395934,
},
["휩쓰는 짓이기기"] = {
395942,
},
["압도적인 기세"] = {
395944,
},
["부식 폭발"] = {
395947,
},
["[DNT] Tuskarr Kid Wear Sunglasses"] = {
395958,
},
["깨어나는 대지"] = {
395960,
},
["[DNT] Cancel All Private Conversations"] = {
395966,
},
["강철 절단자"] = {
395967,
},
["바스러지는 얼음"] = {
395969,
395970,
},
["Edge Highlight (Yellow) + Transparency [DNT]"] = {
395973,
},
["설원 반사 방지 색안경 착용"] = {
395978,
},
["[DNT] Kill Credit - Harleen Cued"] = {
395979,
},
["과열된 무장"] = {
395982,
},
["적절한 수프 감독"] = {
395985,
},
["James's Area Trigger Test"] = {
395986,
},
["지독한 열기 무장"] = {
395989,
},
["[DNT] Restricted Player Targeting"] = {
395995,
},
["고통의 눈물"] = {
396009,
},
["분노의 난동"] = {
396018,
},
["작열하는 쐐기"] = {
396022,
396024,
396025,
396026,
396028,
},
["작열하는 균열"] = {
396030,
},
["상급 화염 균열"] = {
396094,
396099,
},
["동기지간"] = {
396043,
},
["[DNT] Untargetable VFX"] = {
396048,
},
["[DNT] Play Movie - Dragonflight IKE"] = {
396049,
1240582,
},
["거북이 미끼"] = {
396053,
396095,
},
["깨어나는 화염"] = {
396055,
},
["물 집중 토템"] = {
396059,
},
["물 집중 토템 - 비활성화"] = {
396060,
},
["일반 집중 토템 - 비활성화"] = {
396064,
},
["강화된 토템"] = {
396066,
},
["[DNT] Abandon Quest - Cancel Conversation"] = {
396080,
},
["카자콜라 운반 장치"] = {
396086,
396427,
466391,
471916,
471919,
471954,
},
["야만의 도약"] = {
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
["카자콜라 공급기"] = {
396096,
396097,
},
["카자콜라: 전력 질주"] = {
396100,
},
["카자콜라: 공격"] = {
396103,
},
["카자콜라: 방어"] = {
396104,
},
["Update Phase Shift and Zone Auras (Demon Creator)"] = {
396110,
},
["교묘한 보르퀸의 시야"] = {
396118,
},
["안.전.제.일. 복제기 76C"] = {
396119,
401312,
},
["[DNT] Generic Sound Squisher - RTC Audio Annihilator"] = {
396120,
},
["[DNT] Cancel RTC Sound Squisher Aura"] = {
396122,
},
["자체 발열 휴대식량"] = {
396404,
},
["Summon Predator (DND)"] = {
396134,
},
["바나나 반발 장치"] = {
396135,
},
["위험한 생각"] = {
396136,
396137,
396138,
},
["예술적인 영감"] = {
396140,
},
["걸작 완성"] = {
396141,
},
["우월감"] = {
396154,
},
["[DNT] Clear Beaver Dam"] = {
396160,
},
["카즈고라이트"] = {
396162,
},
["Dragon Isles Blacksmithing Knowledge (DNT)"] = {
396163,
},
["Spirit Totem Cosmetic Effect [DNT]"] = {
396165,
},
["정기로 충전된 돌"] = {
396169,
},
["주입된 꽃가루"] = {
396171,
},
["될 때까지 우기기"] = {
396210,
},
["스며든 뼈"] = {
396173,
},
["사후 작동 장치"] = {
396181,
466313,
466520,
},
["풍성한 루비 연회"] = {
396184,
},
["증강 기원사"] = {
396186,
462074,
1256942,
},
["찰나의 틈"] = {
396190,
},
["찰나의 팽창"] = {
396194,
},
["기계공학 강화"] = {
396199,
},
["[DNT] Ruby Food Check"] = {
396202,
},
["먹이 던지기!"] = {
396203,
},
["흥미로운 황금 더미"] = {
396213,
396214,
396215,
},
["[DNT] Beaver Stuck Tracker"] = {
396221,
},
["빠져나가기"] = {
396224,
},
["사용자 통제"] = {
396225,
},
["[DNT] Beaver Stuck Tracker - Set Five Stacks"] = {
396227,
},
["Hold Fish (DNT)"] = {
396228,
396619,
397009,
},
["[DNT] Beaver Stuck Tracker - Remove One Stack"] = {
396229,
},
["Slip Away Land (DNT)"] = {
396237,
},
["대지"] = {
405656,
405657,
},
["탐험가 깃발"] = {
408319,
409870,
},
["필사의 바위 분쇄"] = {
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
["DNT - Iskaara Tuskarr - Rank 29 Unlock Quest"] = {
396293,
},
["DNT - Iskaara Tuskarr - Rank 30 Unlock Quest"] = {
396294,
},
["Maintain Aura: Squire Torrick [DNT]"] = {
396295,
},
["기밀 전언"] = {
396296,
},
["Dragons Reunited Fade (DNT)"] = {
396297,
},
["Need Sparks of Life [DNT]"] = {
396298,
},
["사자근위대 복장"] = {
396309,
},
["[DNT] Trigger Conversation + Ping Summon"] = {
396312,
1256082,
},
["부패 퍼뜨리기"] = {
396314,
},
["올가미 세례"] = {
396316,
},
["[DNT] Under Lion's Pride"] = {
396321,
},
["[DNT] Teleport to Outside Titan Facility"] = {
396324,
},
["서리 매장"] = {
396326,
396327,
396329,
396331,
396374,
},
["Periodic Test [DNT]"] = {
396334,
},
["휴대 공장"] = {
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
["치명적인 물어뜯기"] = {
396353,
},
["[DNT] Has Turtle Bait"] = {
396354,
},
["하늘빛 무효화"] = {
396356,
396373,
},
["실명의 베기"] = {
396360,
},
["씨앗 폭탄"] = {
396362,
},
["천둥과 우레"] = {
396363,
397359,
},
["혹한의 고문"] = {
1235548,
},
["Kalecgos's Aid (DNT)"] = {
396368,
},
["빙하의 파괴"] = {
399653,
},
["수집한 씨앗"] = {
396371,
},
["소집된 힘"] = {
396375,
},
["[DNT]Root Creature for Seed Bomb"] = {
396378,
},
["바카르 미끼"] = {
396383,
396387,
},
["경화된 수정"] = {
396384,
},
["밀어닥치는 빙하"] = {
396388,
397893,
398216,
},
["빙하의 우박"] = {
396393,
},
["정예"] = {
396395,
},
["Rustling Bush (DNT)"] = {
396397,
396433,
396636,
396655,
},
["[DNT] Scene 07 - Conversation"] = {
396405,
396408,
},
["미끄러운 속도"] = {
396407,
},
["Dolphins [DNT]"] = {
396413,
},
["비취 숲으로 통하는 차원문"] = {
396416,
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
["하수인 영입"] = {
396436,
},
["미끄러움 장치"] = {
396437,
},
["[DNT] Test: Area Trigger Print"] = {
396440,
},
["거대한 탐험가의 모자"] = {
396443,
396444,
},
["개인 공간 침입기"] = {
396446,
},
["Voraxian visits a boat [DNT]"] = {
396448,
},
["Flashy Rocks Aura"] = {
396449,
},
["나비 등불"] = {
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
["녹아내린 회복의 봄"] = {
396466,
396472,
},
["파열된 대지"] = {
396467,
396474,
396488,
396495,
396496,
396503,
},
["방벽 돌파"] = {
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
["음료 선택"] = {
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
["모자 던지기"] = {
396500,
421669,
},
["바위관통 룬"] = {
396501,
},
["Convo"] = {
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
["Dragonriding Debug Glyph Test [DNT]"] = {
396516,
},
["창 투척!"] = {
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
["인생을 건 혼신의 춤"] = {
396539,
},
["차디찬 어깨"] = {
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
["분노의 전쟁 깃발"] = {
396594,
397186,
},
["천둥 치는 하늘"] = {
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
["밧줄 당기기!"] = {
396569,
396570,
396572,
396574,
},
["단련된 비늘"] = {
396571,
},
["DNT - Valdrakken Accord - Rank 09 Unlock Quest"] = {
396573,
},
["Arcane Ice [DNT]"] = {
396576,
},
["기민함의 뿔피리"] = {
396577,
396579,
396584,
396585,
396586,
396587,
},
["바위 피부"] = {
396578,
},
["[DNT] Crystallized Steelshard Cosmetic Desaturate"] = {
396583,
},
["카파 홀짝이기"] = {
396589,
},
["위스테라와 꿈꾸기"] = {
396593,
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
["절규의 작렬"] = {
396605,
},
["주둔지 특성 계정 공유 해제"] = {
396612,
},
["분쇄의 물어뜯기"] = {
396613,
},
["폭풍의 균열"] = {
396801,
},
["[DNT] Apply Override Bag of Helpful Goods"] = {
396626,
},
["요긴한 물품 가방 뒤적이기"] = {
456663,
},
["DNT - Valdrakken Accord - Rank 12 Unlock Quest"] = {
396628,
},
["부패의 깨물기"] = {
396629,
},
["DNT - Valdrakken Accord - Rank 13 Unlock Quest"] = {
396630,
},
["DNT - Valdrakken Accord - Rank 17 Unlock Quest"] = {
396632,
},
["대물 소환 (얼음 게) - 얼음 낚시"] = {
396633,
},
["Rustling Bush [DNT]"] = {
396634,
396662,
},
["DNT - Valdrakken Accord - Rank 18 Unlock Quest"] = {
396635,
},
["핏빛 암습"] = {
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
["새끼 용뿔두꺼비 부르기"] = {
396642,
},
["[DNT] Timeless Sight"] = {
396644,
},
["에메랄드 졸음증"] = {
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
["젖으면 미끌미끌"] = {
396666,
396668,
},
["수많은 하스스톤 카드 들기"] = {
396669,
},
["[DNT] Tuskarr Wear Bling Glasses"] = {
396670,
},
["DNT - Valdrakken Accord - Rank 25 Unlock Quest"] = {
396673,
},
["파열의 베기"] = {
396674,
404907,
},
["출혈의 분쇄"] = {
396675,
},
["[DNT] ] Chargath Teleport"] = {
396677,
},
["최후의 강풍"] = {
396691,
396929,
},
["길 잃은 아르빌로"] = {
396683,
},
["날쌘 벌레 폭풍"] = {
396684,
396685,
},
["모호한 비행"] = {
396690,
},
["DNT - Valdrakken Accord - Rank 27 Unlock Quest"] = {
396692,
},
["Fire Infusion [DNT]"] = {
396694,
},
["대지를 부수는 강타"] = {
396695,
396696,
396697,
},
["DNT - Valdrakken Accord - Rank 28 Unlock Quest"] = {
396701,
},
["DNT - Valdrakken Accord - Rank 29 Unlock Quest"] = {
396702,
},
["통 주기"] = {
396994,
397736,
397739,
},
["DNT - Valdrakken Accord - Rank 30 Unlock Quest"] = {
396704,
},
["Quest Cleanup"] = {
396705,
},
["[DNT]Volcano Spawn"] = {
396707,
},
["[DNT]Random Arcane Effect Trigger Spell"] = {
396711,
},
["미끄러운 발"] = {
396713,
},
["가시껍질"] = {
396716,
},
["Flag Quest [DNT]"] = {
396726,
466227,
466228,
466229,
466230,
},
["판독 중"] = {
396727,
},
["금고 잠복꾼"] = {
396728,
396730,
396732,
},
["이스카라 수상 보행화"] = {
396729,
},
["보물의 방"] = {
396731,
398173,
408073,
1318775,
},
["[DNT] Waterwalkers - Override Button"] = {
396733,
},
["거인의 발돋움"] = {
396739,
396740,
},
["연속 꼬집기"] = {
396742,
},
["Taivan Test [DNT]"] = {
396744,
},
["찰나의 꿈"] = {
396753,
400736,
},
["Replay Conversation [DNT]"] = {
396754,
},
["Dream Manifest [DNT]"] = {
396763,
},
["수상 보행화 착용 중"] = {
396764,
},
["모험적인 비행"] = {
396765,
396772,
},
["수상 활공기 착용 중"] = {
396766,
},
["대지의 잔혹함"] = {
396775,
},
["땜장이 추출 도구"] = {
396777,
},
["파괴 가능한 탁본 (순환)"] = {
396778,
},
["[DNT] Human Taking Notes"] = {
396785,
},
["몰아치는 서릿발"] = {
396788,
396789,
396792,
396794,
},
["비전 집중조명"] = {
396799,
},
["[DNT] Chasing the Wind Convo Started"] = {
396800,
},
["귀를 찢는 고함"] = {
396805,
1271755,
},
["야만적인 꿰뚫기"] = {
396807,
1270248,
},
["비전 부양판"] = {
396808,
},
["개인 투명화"] = {
396809,
},
["싸늘한 맹공"] = {
396814,
1227501,
1227503,
1227518,
},
["얼어붙는 점액"] = {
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
["지식 추출"] = {
396849,
},
["[DNT] Inside Raven Hill Mansion"] = {
396851,
},
["정수 찢기"] = {
396854,
},
["Azureblade Leash Trigger"] = {
396855,
},
["뜨거운 가스"] = {
396858,
},
["지진 쐐기"] = {
396859,
},
["10.0.5 - Stormwind/Orgrimmar - A/H - Trading Post - Monthly - JZB [DND]"] = {
396864,
},
["하늘빛 콩알꽃 차"] = {
396867,
},
["Clessington Raven Hill Force Reaction (DNT)"] = {
396875,
},
["[DNT]Water Bubble Reduction"] = {
396880,
},
["소형 불 (장식) (중형)"] = {
396885,
},
["Suppress Transforms [DNT]"] = {
396886,
},
["부실한 무장"] = {
396897,
},
["Cancel Blocker Aura [DNT]"] = {
396900,
1308845,
},
["주둔지 특성 조종기 계정 잠금 해제"] = {
396901,
},
["Soup Scene [DNT]"] = {
396902,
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
["Fracturing Charge"] = {
396922,
},
["버려진 사냥용 보급품"] = {
396923,
},
["상서로운 바람"] = {
396927,
},
["바카르 부르기!"] = {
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
["Enormous Explorer's Hat [DNT]"] = {
396961,
},
["약병"] = {
396962,
431969,
},
["[DNT] In Bounds"] = {
396967,
400398,
},
["억제의 작렬"] = {
396974,
},
["[DNT] In Bounds Heartbeat"] = {
396970,
396973,
},
["음식 공유"] = {
396972,
},
["Summon invis bunny [DNT]"] = {
396978,
},
["이벤트 하늘 상자의 주인"] = {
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
["파편 동료"] = {
397001,
397002,
},
["그물 던지기!"] = {
397003,
397024,
449385,
449387,
449388,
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
["바람의 압박"] = {
397027,
},
["하이에나 소환"] = {
397030,
397031,
465385,
},
["하이에나 먹이 던지기"] = {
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
["주문 제작 상인 제어기"] = {
397053,
},
["[DNT] Freed the Tuskarr"] = {
397054,
},
["루비 루이부스 차"] = {
397055,
},
["호박 보리차"] = {
397056,
},
["Spawn Ping Backup [DNT]"] = {
397057,
},
["Spell Ping Backup [DNT]"] = {
397058,
},
["풀잎 녹차"] = {
397060,
},
["진한 커피"] = {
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
["관통의 뿔"] = {
397092,
397094,
},
["코발트 전당으로 순간이동"] = {
397097,
},
["코발트 도서관으로 순간이동"] = {
397098,
},
["어린 벨보 기다리기"] = {
397101,
},
["수호자의 아이기스"] = {
397103,
},
["RP Scene Sundered Flame Intro"] = {
397106,
},
["RP 장면 금고 황폐화"] = {
397107,
},
["원시의 황폐"] = {
397112,
},
["[DNT] Teach Taxi Nodes"] = {
397116,
},
["타라세크 비약"] = {
397120,
},
["괴성날개 혼합물"] = {
397121,
},
["맛있는 과일"] = {
397122,
},
["자갈화"] = {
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
["눈에 들어간 모래"] = {
397161,
},
["[DNT] T3 Power Two"] = {
397164,
},
["Teach Taxi Node"] = {
397165,
397166,
397167,
397168,
397169,
397170,
397171,
397172,
},
["Spawn Viz [DNT]"] = {
397173,
397211,
398470,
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
["물 2.0 시험용 000"] = {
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
["대지 강화"] = {
397221,
},
["물 강화"] = {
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
["그럼블"] = {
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
["대상이 나를 바라보고 있는지 여부"] = {
397375,
},
["플레이어 간 전투 보급품 공급 개방 - 얼라이언스 승리"] = {
397377,
440545,
},
["플레이어 간 전투 보급품 공급 개방 - 호드 승리"] = {
397378,
440547,
},
["Generic Camera Scene With Text"] = {
397379,
463887,
},
["나그네의 잠수지"] = {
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
["카드가 도착"] = {
397417,
},
["[DND] Mount Despawn Check"] = {
397426,
},
["Cosmetic - Channel Arcane"] = {
397427,
},
["화염의 정수"] = {
397428,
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
["얼음손길"] = {
397441,
},
["바람의 현신"] = {
397445,
},
["물의 현신"] = {
397446,
},
["대지의 현신"] = {
397447,
},
["화염의 현신"] = {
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
["비룡불꽃의 영향력"] = {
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
["타오르는 발상"] = {
397507,
},
["Taxi"] = {
397508,
},
["타오르는 혼란"] = {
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
["필사적인 제물"] = {
397514,
409359,
},
["파멸의 가르기"] = {
397515,
397534,
408109,
408967,
},
["증오에 찬 한기"] = {
397518,
397519,
397520,
397531,
},
["원한의 평화"] = {
397525,
400314,
},
["Channel: Fire Missiles 2. [DNT]"] = {
397529,
},
["Channel: Fire Missiles [DNT]"] = {
397530,
},
["기본 장비"] = {
397536,
},
["동굴 잔해"] = {
397537,
400450,
406452,
406522,
407927,
408107,
},
["정기의 아이기스"] = {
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
["고대 수액"] = {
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
["Teleport Self"] = {
397554,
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
["병사 소환"] = {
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
["밴클리프의 속도의 비약"] = {
397607,
},
["[DNT] Good Students' Reward Chest"] = {
397615,
},
["성난 해골"] = {
397616,
397617,
},
["전설 강도"] = {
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
["천상의 눈"] = {
398838,
398854,
},
["[DNT]Summon Servant"] = {
397724,
},
["든든한 아군의 평가"] = {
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
["영웅 강도"] = {
397748,
},
["희귀 강도"] = {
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
["초기 학습"] = {
397762,
},
["울리는 바위 정령"] = {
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
["타락한 간헐천"] = {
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
["명령: 공격"] = {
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
["[DNT] Cosmetic Building Effects"] = {
397831,
},
["우르속에게 간청"] = {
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
["하늘빛 평원 1장 완료"] = {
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
["[DNT] Storm Boss Cosmetic Channel - Pet - Earth"] = {
397879,
},
["몰려드는 쇄도"] = {
397880,
},
["열쇠 시각효과"] = {
397884,
},
["해내림차기"] = {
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
["기술탐지기"] = {
414539,
},
["특이한 수집품 고글"] = {
398014,
417727,
},
["VFX - questgiver npc summons portal [DNT]"] = {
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
["돌파 광선"] = {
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
["폭풍과 화염의 강화"] = {
398065,
},
["대지와 얼음의 강화"] = {
398076,
},
["[DNT] Remove Frostwolf Buffs"] = {
398080,
},
["불을 붙이지 않은 열원"] = {
398083,
},
["출동"] = {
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
["열원 - 활성화"] = {
398090,
},
["활성화 대화창"] = {
398091,
},
["정보"] = {
398108,
},
["[DNT] Test Object"] = {
398114,
},
["주문 종료"] = {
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
["다층식 메달 장식 - 강화"] = {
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
["겨울가죽 펄볼그 변신"] = {
398155,
398157,
398158,
},
["[DNT] Drakefire Torrent"] = {
398156,
},
["놀 천막 놓기"] = {
398162,
398308,
},
["비전의 자취"] = {
398161,
398171,
398172,
398174,
398177,
1303858,
},
["다이오네사 지시"] = {
398167,
},
["[DNT]The Raging Tempest Player Check"] = {
398175,
398176,
},
["우르솔에게 간청"] = {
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
["타차"] = {
398184,
398185,
},
["방벽 분쇄"] = {
398186,
},
["얼어붙은 방벽"] = {
398187,
},
["분쇄의 원시 티끌"] = {
398188,
},
["주인의 목소리"] = {
398193,
},
["제브"] = {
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
["와이번 기수 부르기"] = {
398217,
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
["와이번 기수 타기"] = {
398230,
},
["장난감 01 T2 놓기"] = {
398231,
},
["장난감 01 T3 놓기"] = {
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
["장난감 03 T1 놓기"] = {
398245,
},
["장난감 02 T1 놓기"] = {
398246,
},
["[DNT] Fae Sign R Discovered"] = {
398247,
},
["장난감 02 T2 놓기"] = {
398248,
},
["장난감 02 T3 놓기"] = {
398249,
},
["겨울가죽의 수호자"] = {
398252,
},
["겨울가죽 수호병의 맹렬한 강타"] = {
398254,
},
["제작 기술"] = {
398268,
1304125,
},
["[DNT] Remove Inert"] = {
398269,
},
["가장 가까운 장난감 바라보기"] = {
398270,
},
["겨울가죽 수호병의 일격"] = {
398271,
},
["겨울의 패권"] = {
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
["바람의 발걸음"] = {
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
["겨울가죽의 축복"] = {
398293,
410507,
},
["Furbolg Max Rep RP Event [DNT]"] = {
398305,
},
["[DNT] Drakefire Influence"] = {
398307,
},
["사나운 바람군주"] = {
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
["시장 천막 놓기"] = {
398327,
398328,
},
["[DNT] To Tomb of Tyr"] = {
398330,
},
["용비늘 원정대의 원정 천막 놓기"] = {
398332,
398333,
},
["[DNT] Clessington Kill Credit"] = {
398340,
},
["매수됨!"] = {
398343,
},
["Focusing Aura [DNT]"] = {
398348,
},
["석화의 이빨"] = {
398373,
},
["[DNT] Drakefire Control"] = {
398381,
},
["수정 등딱지"] = {
398391,
},
["업데이트 중"] = {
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
["[DNT]Shatter Soul"] = {
398433,
398442,
},
["비전의 걸음"] = {
398446,
431517,
},
["[DNT] Amulet RP Kill Credit"] = {
398454,
},
["Alex and Kal Arrive (DNT)"] = {
398455,
},
["자갈 트림"] = {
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
["등불 운반"] = {
398476,
408660,
},
["Conditional Emote - Ready [DNT]"] = {
398481,
1216615,
},
["압도적인 존재감"] = {
398486,
398511,
398518,
},
["바위 바늘"] = {
398497,
456851,
1246773,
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
["마력의 탑으로 순간이동"] = {
398516,
},
["하늘빛 기록 보관소로 순간이동"] = {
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
["살아 움직이는 먼지"] = {
398523,
},
["[DNT] Kill Credit: Bluebill Waddler"] = {
398524,
398525,
},
["[DNT] Aura 3/FIN"] = {
398529,
},
["부글거리는 용암"] = {
407606,
407607,
407622,
407629,
411395,
411825,
},
["짓밟기 오라"] = {
398548,
},
["[DNT] Ping Birds G02"] = {
398549,
400547,
},
["Sent Event [DNT]"] = {
398663,
},
["천둥 마루의 은혜"] = {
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
["공격하는 정령"] = {
398563,
398566,
398571,
398587,
},
["심판날 장치 던지기"] = {
398577,
},
["[DNT] Convo Increment"] = {
398574,
},
["Trigger Ambush (DNT)"] = {
398580,
},
["수정노래 숲으로 통하는 차원문"] = {
398588,
},
["거북이 운반 중"] = {
398597,
},
["Abort Conversation [DNT]"] = {
398600,
399051,
400582,
403725,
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
["암흑불길 잿가루"] = {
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
["정지장 파괴"] = {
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
["놀람!"] = {
398627,
},
["Mod Phase Shift [DNT]"] = {
398633,
443801,
1302318,
},
["교묘한 폭발 사격"] = {
1217929,
},
["[DnT] destroy amulet"] = {
398638,
},
["[DNT] Spawn Onyxia Visual"] = {
398641,
},
["책 만들기"] = {
398645,
},
["인장 수집"] = {
398661,
},
["[DND] Frozen Imbued Vision"] = {
398675,
},
["피 묻은 단도"] = {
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
["전투를 갈망하는 무기"] = {
398704,
398705,
},
["전자기 장치"] = {
398774,
},
["고대의 쇠뇌"] = {
398717,
},
["복원의 맥주"] = {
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
["장난감 01 T1 상호작용 시"] = {
398745,
},
["사자근위대의 명예"] = {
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
["모닥불 만들기"] = {
398770,
},
["측량 대상 신호"] = {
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
["오크의 용사"] = {
398785,
},
["[DNT] Inside Northshire Abbey"] = {
398802,
},
["물감투성이 형상"] = {
398819,
},
["Boss Is Active [DNT]"] = {
398820,
},
["Boss Is Inactive [DNT]"] = {
398821,
},
["측량 대상 신호 시험용"] = {
398823,
},
["[DNT] Karranisha Kill Credit"] = {
398824,
},
["[DNT] Raszageth Safe Fall"] = {
398825,
},
["오리 던지기"] = {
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
["별미 오리 구이 만들기"] = {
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
["슬픈 놀라움"] = {
398848,
},
["[DNT] Bag of Cactus Apples Visual"] = {
398850,
},
["정령의 주입"] = {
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
["[라자게스 디버그] 티탄 감옥 마력 파쇄 1%"] = {
398863,
},
["소환: 원시비룡"] = {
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
["소환 취소: 원시비룡"] = {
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
["[DNT] Start Conditioned Event - Wave 3"] = {
398893,
},
["금지된 해안으로 통하는 차원문"] = {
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
["추가 찌르기"] = {
398900,
398959,
},
["[DNT] Kill Credit: Try on Glasses"] = {
398903,
},
["첫 코인 획득"] = {
398906,
},
["라인석 색안경 착용 중"] = {
398909,
},
["용암 폭발벌레"] = {
398912,
398915,
410555,
},
["피 범벅"] = {
398917,
},
["[DNT] Blood Pool Visual"] = {
398918,
},
["암청색 색안경 착용 중"] = {
398927,
},
["현란한 안경 착용 중"] = {
398928,
},
["[DNT] Timing Aura"] = {
398929,
398935,
},
["실체 없는 우리"] = {
398930,
},
["비전 창조물"] = {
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
["피락의 분노"] = {
398943,
401234,
403034,
405227,
405231,
},
["[DNT] Condition Check"] = {
398960,
417299,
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
["창 부러뜨리기"] = {
398998,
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
["장막의 납골당으로 순간이동"] = {
399008,
},
["위상 갱신 - 지연 시간 10초"] = {
399010,
},
["나가 의식"] = {
399018,
},
["추가 그물 - 하구"] = {
399019,
},
["추가 그물 - 음울엄니"] = {
399020,
},
["추가 그물 - 티르홀드"] = {
399021,
},
["추가 그물 - 불타는 승천길"] = {
399022,
},
["암흑잿불"] = {
399031,
},
["열화의 야영지: 잿불바람"] = {
399032,
},
["야자게 카레 조림"] = {
399034,
},
["매콤한 탈부크 스테이크 구이"] = {
399035,
},
["성난남녘 연어 숯불구이"] = {
399038,
},
["선조 제사상"] = {
399040,
},
["오라 제거 - 특별한 제조법 배우기 - 오크 유산 요리"] = {
399043,
},
["소환수 장난감 - 가져오기 - 고무 생선 있음"] = {
399048,
},
["In Fishing Hole: Dragonskull Island [DNT]"] = {
399058,
},
["Loc 6 Net 1 Controller Aura [DNT]"] = {
399060,
},
["게 섯거라"] = {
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
["껍질 돌파"] = {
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
["냄새의 흔적 1"] = {
399288,
},
["[미사용] 정화된 레프티"] = {
399290,
},
["Scent Trail 1 area trigger"] = {
399297,
},
["[DNT] Conversation - Saurfang Message - Durak"] = {
399298,
},
["치유사의 신호"] = {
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
["드랙티르 치유사"] = {
399321,
399789,
},
["Create Mushroom Sample [DNT]"] = {
399323,
},
["Capture Aura [DNT]"] = {
399326,
},
["꽃가루의 효능!"] = {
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
["얼음 분쇄"] = {
399335,
399336,
399343,
},
["무언가 냄새나는 것"] = {
399337,
},
["사악한 통찰"] = {
399342,
},
["달팽이 올가미"] = {
399347,
},
["Maintain Summon - Kalecgos [DNT]"] = {
399345,
399350,
399490,
},
["[미사용]점액 물체 소환"] = {
399348,
},
["[DNT] To Tyrhold"] = {
399351,
},
["폭탄 비스크"] = {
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
["사방에 물감이!"] = {
399654,
},
["물리적 충격파"] = {
399655,
},
["푸짐한 갈래발굽 갈비"] = {
399657,
},
["Consume Pollen [DNT]"] = {
399659,
},
["숯불로 구운 탈부크 스테이크"] = {
399661,
},
["Bee Pollen Accept Aura [DNT]"] = {
399665,
},
["오아시스 가재 꼬리"] = {
399667,
},
["치즈를 곁들인 키메로크 찹스테이크"] = {
399669,
},
["초원타조 다릿살"] = {
399670,
},
["모르쿠트 활공기"] = {
399675,
},
["활공기 취소"] = {
399677,
399679,
},
["병에 담긴 용암"] = {
399687,
399688,
},
["[미사용]점액 자국"] = {
399694,
},
["물고기 밥 던지기"] = {
399700,
},
["올리 변신"] = {
399696,
},
["말쑥한 물감투성이 형상"] = {
399705,
},
["[DNT] Conversation - Q0 Accept"] = {
399706,
},
["주문서약 조율"] = {
399707,
},
["비전의 소용돌이"] = {
399719,
},
["실패한 정령 결속"] = {
399720,
},
["[DNT] Summon Healing Wing"] = {
399727,
399728,
},
["사자의 유산"] = {
399752,
},
["드레노어의 유산"] = {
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
["기록 보관소로 순간이동"] = {
399740,
1288928,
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
["알렉스트라자 합류"] = {
399760,
},
["달팽이 도약!"] = {
399761,
},
["억누르는 중"] = {
399763,
},
["화산 꽃"] = {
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
["달팽이 웅덩이 소환"] = {
399771,
},
["점액 웅덩이 소환"] = {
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
["Ride Vehicle - Break on Combat"] = {
399939,
},
["[DNT] Ping All Summons"] = {
399945,
},
["Interact Alpha [DNT]"] = {
399946,
},
["토템의 불길"] = {
399947,
},
["Captured Event [DNT]"] = {
399952,
},
["flag credits [dnt]"] = {
399964,
},
["물고기 바구니"] = {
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
["불꽃소환사 의식"] = {
399987,
},
["Summon Slime Game Object (DNT)"] = {
399988,
},
["[DNT] Complete Clean-up"] = {
399993,
},
["물고기 기절"] = {
400007,
},
["Ursol's Wisdom [DNT]"] = {
400008,
},
["빠른 파기"] = {
400020,
},
["깊게 파기"] = {
400025,
},
["Senegos Goodbye (DNT)"] = {
400047,
},
["겨울맥주 시음가"] = {
400049,
},
["Bee Aggro Ping [DNT]"] = {
400051,
439529,
},
["긍지의 장막"] = {
400053,
},
["우주의 신속함"] = {
400059,
},
["깃펜 수집"] = {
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
["외교 결과"] = {
400087,
},
["(DNT) Rolie Molie Olie: Cancel Everything"] = {
400088,
},
["샤오하오의 가르침"] = {
400089,
},
["의심의 가르침"] = {
400097,
},
["냄새의 흔적 1 지역 채우기"] = {
400098,
},
["절망의 가르침"] = {
400100,
400116,
400117,
},
["공포의 가르침"] = {
400103,
},
["분노의 가르침"] = {
400106,
},
["외교 성공 - 평화의 가능성"] = {
400107,
},
["외교 실패 - 최후까지 투쟁"] = {
400108,
},
["[DNT] Emote - Meditate Mists"] = {
400109,
},
["날지 못하는 자들을 위하여"] = {
400110,
},
["Teleport to Theramore and kill credit [DNT]"] = {
400114,
},
["정령 격노"] = {
400120,
},
["달팽이의 분노!"] = {
400121,
},
["10.0.5 - Generic - Storm - Weapon Enchant - High"] = {
400122,
},
["[DNT] Silverpine"] = {
400123,
},
["숲걸음"] = {
400129,
},
["미리트 내려놓기"] = {
400130,
},
["킁킁"] = {
400131,
411068,
},
["미리트 운반"] = {
400133,
},
["날개 분쇄기"] = {
400135,
400138,
400144,
400159,
400161,
},
["[DNT] Storm Clickable Medium - Water"] = {
400136,
},
["니펜 친구"] = {
400137,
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
["야생의 수거"] = {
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
["루퍼트와의 산책"] = {
400189,
400302,
},
["[DNT] Push Keys"] = {
400195,
},
["[DNT] Drop Totem"] = {
400199,
},
["압도적인 제압"] = {
400205,
},
["Ursoc's Strength [DNT]"] = {
400217,
},
["무쇠 가시"] = {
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
["루퍼트와의 산책 재개"] = {
400242,
401251,
},
["ClearAllDebuffs"] = {
400259,
},
["용족 진압 가루"] = {
400336,
},
["Frost Channel with small blue fireballs [DNT]"] = {
400285,
},
["인스트럭타우르의 무한한 지혜"] = {
400287,
},
["구타의 시간"] = {
400289,
},
["물뱀 포획"] = {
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
["뼈메랑"] = {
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
["루퍼트와의 산책 도착"] = {
400304,
},
["펄볼그 언어"] = {
400307,
},
["용사냥꾼의 시야"] = {
400308,
408167,
408173,
},
["RP Party Timeline Scene [DNT]"] = {
400311,
417311,
},
["수정 조율용 굽쇠"] = {
400312,
},
["반짝거리는 향신료 주머니"] = {
400319,
},
["증폭된 전율하는 돌"] = {
400323,
},
["교묘한 꼴깍거리는 게"] = {
400325,
},
["빛나는 수정 서표"] = {
400327,
},
["강화된 온전한 가죽"] = {
400328,
},
["오크 맥주"] = {
400329,
},
["깨어난 눈사태"] = {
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
["속성 계통도 열기"] = {
400345,
400346,
400365,
400366,
},
["속성 설정 만들기"] = {
400347,
413218,
467301,
1213236,
1224708,
1248638,
1248719,
1248722,
1298481,
},
["잠든 생명꽃 씨앗"] = {
400351,
},
["Teleport to Winterspring and kill credit [DNT]"] = {
400352,
},
["비전 무효화의 룬"] = {
400353,
},
["Typhoon Strike"] = {
400355,
},
["이글거리는 사냥개 부르기"] = {
400356,
432691,
},
["고대 의식용 삼지창"] = {
400357,
},
["뼈 격돌"] = {
400358,
400362,
400371,
},
["노움 음성함"] = {
400359,
},
["폭풍소환수 소환 해제"] = {
400361,
},
["융합된 힘의 끈"] = {
400364,
},
["시험용 눈뭉치"] = {
400369,
},
["바위의 가호"] = {
400372,
400373,
400374,
400375,
400376,
400378,
400443,
},
["위치 변위 장치"] = {
400383,
400384,
400419,
400425,
400434,
},
["매우 날카로운 동물 뼈"] = {
400388,
},
["[DNT] Raszageth - Corpse Transfer to Earth Platform"] = {
400389,
},
["전통 모르쿠트 연"] = {
400391,
},
["보락시안의 보루"] = {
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
["혼란의 작렬"] = {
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
["보락시안의 감시하는 눈"] = {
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
["위치 재배치"] = {
400424,
408285,
},
["Dragonrider Racing"] = {
400433,
},
["Wild Scavenging Aura [DNT]"] = {
400437,
},
["물 다루기"] = {
400438,
},
["화끈한 화염"] = {
400441,
},
["실험적인 차원문"] = {
400448,
400451,
},
["[미사용] 중앙 등반자 부르기"] = {
400452,
},
["눈뭉치 차량 시험"] = {
400457,
400458,
},
["관전 종료"] = {
400464,
},
["물품 허리띠 마법부여: 공간 증폭기"] = {
400465,
},
["매콤한 수프 폭탄"] = {
400466,
},
["듀락 소환"] = {
400469,
400470,
},
["[DNT] Out of Bounds"] = {
400471,
1279405,
1282447,
1286574,
},
["전술 재장전"] = {
400472,
473522,
1301406,
},
["Elemental Empowerment [DNT]"] = {
400479,
},
["암석 분쇄의 회전베기"] = {
400481,
400482,
},
["[NYI] Start With Gold"] = {
400485,
},
["용암 가열로"] = {
462950,
462971,
},
["용사냥꾼의 외침"] = {
400492,
},
["활공기 타기"] = {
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
["초월적인 열기"] = {
400512,
400514,
404372,
},
["Maintain Summon - Sindragosa [DNT]"] = {
400520,
400521,
400522,
},
["강풍의 걸음"] = {
400523,
},
["지도 무효화"] = {
400526,
400527,
},
["처치 선두"] = {
400530,
},
["숲의 흐름"] = {
470581,
},
["[DNT] Ping Birds G03"] = {
400532,
400548,
},
["폭주하는 합성"] = {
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
["정화의 물약"] = {
400538,
},
["[DNT] Ping Birds G01"] = {
400546,
427902,
},
["비룡 방어구"] = {
400549,
},
["분리된 불길 원정 기록"] = {
400550,
},
["Summon Vile Spirits Visual Periodic [DNT]"] = {
400556,
},
["영구 죽은 척하기 (소형 어둠의 피 웅덩이, 애니메이션 없음)"] = {
400557,
442423,
442425,
442426,
},
["Eon Dummy [DNT]"] = {
400564,
},
["자신 이동불가 - 지연 시간"] = {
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
["흑우의 영"] = {
400629,
},
["서약의 돌 착취"] = {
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
["용 조련술"] = {
400666,
},
["[DNT] Tied"] = {
400677,
},
["황폐의 비"] = {
400685,
},
["[DNT]Missing Incense Ghost Aura"] = {
400694,
},
["후추를 친 복어"] = {
400695,
400701,
},
["[DNT] VanCleef's Elixir of Speed"] = {
400699,
},
["서부 몰락지대 쇼 근처"] = {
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
["AI 필요: 아군 공격"] = {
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
["달팽이에게 올가미 사용 중"] = {
400739,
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
["부메랑 폭풍"] = {
400757,
404851,
404890,
404891,
404892,
404894,
},
["부메랑 획득"] = {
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
["살아 움직이는 보물"] = {
400770,
400771,
400772,
},
["영원의 서약"] = {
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
["동맥 적중"] = {
400783,
},
["Keep Funeral Active [DNT]"] = {
400784,
1281585,
},
["아베루스 입구 RP 대화 장면 1"] = {
400785,
},
["[DNT] Spawn Spirits Event"] = {
400786,
400787,
},
["[DNT] Conversation - Ancestor Spirits"] = {
400791,
},
["영혼의 방문"] = {
400792,
},
["인공지능 시전: 칼렉고스가 차원문을 엶"] = {
400794,
},
["미완성 돌 골렘"] = {
400797,
400798,
400799,
},
["자랄레크 동굴로 통하는 차원문"] = {
400802,
411122,
},
["불굴의 걸음"] = {
400804,
},
["Funeral Pyre Fire VFX [DNT]"] = {
400817,
},
["혼돈의 분열"] = {
400818,
400819,
400824,
},
["[DNT] Summon Toxic Watersnakes"] = {
400821,
},
["투척용 토템"] = {
400823,
},
["보락시안 용 변신"] = {
400825,
},
["KCtP: Lighting Pyre 2 [DNT]"] = {
400830,
},
["[DNT] Totem Activated"] = {
400831,
},
["장식 던지기"] = {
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
["역병 주입"] = {
1265869,
},
["불꽃소환사 광선"] = {
400850,
},
["Full [DNT]"] = {
400851,
},
["에비시안 지원"] = {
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
["부가 퀘스트"] = {
400865,
},
["큰 재채기"] = {
400866,
400939,
400944,
400952,
},
["[NYI] Rerroller"] = {
400867,
},
["도구의 대가"] = {
400868,
},
["[NYI] Resurrection Health Increase"] = {
400870,
},
["[DNT] Near Pringly"] = {
400871,
},
["물뱀 방생"] = {
400872,
400873,
},
["[NYI] Potion Cooldown Reduction"] = {
400874,
},
["하늘빛 수호물"] = {
400875,
},
["파쇄의 이빨"] = {
400877,
},
["[NYI] Offensive Spell Slot"] = {
400880,
},
["[NYI] Utility Spell Slot"] = {
400881,
},
["공격성 자극"] = {
400883,
400936,
},
["[DNT] Living Bomb"] = {
400888,
},
["선견자의 토템"] = {
400890,
},
["넘치는 활력"] = {
400893,
},
["상승 거품"] = {
400895,
},
["부유하는 거품"] = {
400898,
},
["잔존하는 거품"] = {
400900,
421911,
427707,
447024,
461106,
},
["[DNT] Whelp Race Clean Up"] = {
400904,
},
["꼭 잡고 말 거야!"] = {
400911,
400914,
},
["[DNT] Return To Daycare"] = {
400917,
},
["요행의 통찰"] = {
400919,
},
["보물 사냥꾼의 인장"] = {
400923,
},
["피에 굶주린 검투사"] = {
400924,
},
["기계적 사고"] = {
400925,
},
["무기고 강화"] = {
400927,
},
["근사한 색안경"] = {
400930,
404137,
},
["방사선 흡수"] = {
400937,
},
["관통의 닻가지"] = {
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
["흡수된 마력"] = {
400985,
},
["정령의 투영 소환"] = {
400987,
},
["Spear [DNT]"] = {
400998,
},
["[DNT] Whelp Race Complete"] = {
401000,
},
["뒤틀린 비밀"] = {
401003,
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
["빠른 발놀림"] = {
401013,
},
["공세: 3"] = {
401016,
},
["Changing Anims [DNT]"] = {
401023,
},
["회복된 유대"] = {
401026,
401027,
},
["바인의 정의"] = {
401029,
413972,
},
["Help [DNT]"] = {
401031,
},
["질풍 사격"] = {
401033,
1277571,
},
["기적의 회복"] = {
401043,
440674,
459151,
},
["축하!"] = {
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
["하급 마력"] = {
401058,
},
["상급 마력"] = {
401059,
},
["정찰병의 눈"] = {
401060,
},
["무술가"] = {
401061,
},
["Ping Guardian [DNT]"] = {
401070,
},
["Ebyssian Mana [DNT]"] = {
401073,
},
["접근 감지 자동경보기 3000"] = {
401075,
},
["Cancel Guardian [DNT]"] = {
401076,
1214071,
},
["물의 수호자"] = {
401081,
401082,
401083,
},
["돌 용해제"] = {
401094,
401196,
},
["사악한 속삭임"] = {
402765,
403588,
410827,
},
["폭풍 과부하"] = {
1249380,
},
["불사조 돌진"] = {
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
["이글거리는 창"] = {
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
["난폭한 칼날폭풍"] = {
401123,
401336,
401337,
},
["광신의 처형"] = {
401124,
},
["타락한 야수"] = {
401125,
},
["폭주하는 배신"] = {
401126,
},
["필사적인 절규"] = {
401127,
},
["난폭한 손아귀"] = {
401128,
},
["암흑의 정령 토템"] = {
401129,
},
["폭주하는 소환"] = {
401131,
},
["영혼과 물과 부패"] = {
401132,
404788,
404808,
404814,
409121,
},
["변신 폭주"] = {
405171,
},
["혼돈의 춤"] = {
401134,
405284,
405285,
},
["난폭한 숨결"] = {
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
["활성화된 차원문"] = {
401144,
1242877,
},
["잠시 머무르며 대화 시작"] = {
401146,
},
["질식의 대지"] = {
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
["청동용기병 LT 보조 장비"] = {
401157,
},
["티탄 매트릭스 소환"] = {
401158,
},
["[DNT] Snail Yeah"] = {
401159,
},
["비늘사령관 사카레스"] = {
401164,
},
["종족"] = {
401166,
},
["낯익은 얼굴"] = {
401172,
405279,
407504,
419340,
419364,
},
["[DNT] Elemental Snakes Check"] = {
401174,
},
["푸른색 빛"] = {
401177,
1282436,
},
["공허표식"] = {
401179,
401180,
},
["라소크의 용암 심장"] = {
402314,
426908,
},
["테스트 [미사용]"] = {
401185,
},
["녹아내린 광휘"] = {
409898,
},
["Cancel Quaking on Self"] = {
401188,
},
["피락 이벤트 - 온아라 평야"] = {
401189,
401225,
},
["공허 수호자"] = {
401190,
},
["분노바람 회오리"] = {
401191,
},
["[DNT] Whelp Daycare - Whelp Racing - Launch Boost - Black"] = {
401195,
},
["용숨결 폭탄 분배 장치"] = {
401201,
401208,
},
["Despawn Summoned Vehicle and Cancel Auras [DNT]"] = {
401210,
},
["수정 반영"] = {
401212,
},
["성간의 공허"] = {
410667,
},
["변종 고철"] = {
401220,
},
["지나치게 복잡한 나팔총"] = {
401222,
},
["전하 충전됨"] = {
401223,
},
["[DNT] Objective 1"] = {
401224,
},
["변종 민첩성"] = {
401230,
},
["[DNT] Cameo Event Credit"] = {
401231,
},
["자동자판기"] = {
401235,
},
["황금 수액"] = {
401240,
},
["미확정"] = {
401247,
},
["티탄의 강타"] = {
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
["천둥치는 위상의 깃발"] = {
401262,
},
["무거운 곤봉"] = {
401258,
408873,
},
["바위 정지"] = {
401260,
},
["대지의 의지"] = {
401261,
},
["실험적인 조제식"] = {
401265,
},
["번개의 출현"] = {
401266,
},
["Ebyssian Transform: Visage to Dragon [DNT]"] = {
401269,
401276,
411274,
},
["벌레와 덩이줄기 스튜"] = {
401270,
},
["겨울가죽의 신속함"] = {
401271,
},
["Quest Accepted [DNT]"] = {
401273,
404037,
444314,
},
["탈것에서 떨어짐"] = {
401278,
},
["침식된 생애"] = {
401282,
},
["[DNT] Barrier Visual"] = {
401283,
},
["[DNT] Start Conditioned Event - Wave 4"] = {
401284,
},
["공세: 4"] = {
401285,
},
["방출!"] = {
401286,
401378,
},
["강화된 화염 정령"] = {
401287,
401288,
401290,
},
["무궁의 정수"] = {
401291,
401298,
401302,
},
["Ebyssian Transform: Dragon -> Visage [DNT]"] = {
401294,
401295,
},
["강제 연계!"] = {
401307,
},
["반격 치유"] = {
401310,
401311,
},
["지옥강철 학살"] = {
401328,
401331,
401335,
},
["쇠뇌 탈취"] = {
401320,
},
["장식 - 물고기가 물장구를 일으키며 적중"] = {
401323,
},
["새끼 살무사 부화"] = {
401341,
},
["소각의 아귀"] = {
401348,
401522,
404846,
},
["복구"] = {
401350,
401354,
403301,
403302,
409326,
409331,
409346,
409348,
},
["Ballista Destroy Self [DNT]"] = {
401351,
},
["시대의 회수"] = {
411821,
},
["실험적인 용꾸러미"] = {
401367,
},
["용비늘 일행 합류"] = {
401371,
401372,
},
["심연 발톱"] = {
401370,
},
["견과류 볶음"] = {
401376,
},
["이글거리는 집중"] = {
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
["로봇 광채"] = {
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
["모래의 울림"] = {
401421,
},
["플레이어 숨기기"] = {
401426,
},
["[DNT]Conduit Energy WS Check"] = {
401439,
},
["Kill Credit: Djaradin Supplies [DNT]"] = {
401442,
},
["수정탑 생명력 - 하급"] = {
401446,
},
["흑요석 파수기 타이밍 오라"] = {
401453,
},
["흑요석 파수기 포탑"] = {
401454,
},
["뒤틀린 대지"] = {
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
["소방"] = {
401461,
406809,
},
["신속 반격"] = {
401464,
},
["울부짖는 비행"] = {
401469,
},
["화염이 든 약병"] = {
401471,
},
["수정탑 생명력 - 상급"] = {
401478,
},
["Fire Fighting Cancel [DNT]"] = {
401479,
},
["달팽이잡이 그물"] = {
401486,
},
["고립"] = {
401493,
},
["[DNT] Cannot use Sacrifice"] = {
401494,
},
["쥐"] = {
401497,
},
["끈질긴 수호자"] = {
401498,
},
["작열하는 폭탄"] = {
401527,
401531,
401598,
401603,
402165,
402171,
},
["빛나는 오색 보주"] = {
405620,
},
["Kill Credit: Primalist Portal [DNT]"] = {
401514,
},
["루비 공명"] = {
401516,
},
["청동 공명"] = {
401518,
},
["하늘빛 공명"] = {
401519,
},
["에메랄드 공명"] = {
401521,
},
["Kill Credit if LQ07 Q05 Artifacts have been checked [DNT]"] = {
401529,
},
["Fire Shield [DNT]"] = {
401530,
},
["기립을 수면으로 대체"] = {
401535,
},
["눈에 파묻힘"] = {
401540,
},
["[DNT] Abandon Quest - Let the Healing Begin"] = {
401542,
},
["몰락한 제국의 유물"] = {
401546,
},
["[DNT] Return to Book"] = {
401548,
},
["생존 도구"] = {
401557,
},
["생명체 처치 기록"] = {
401569,
},
["제어기 처치 기록"] = {
401571,
},
["진흙노린재 냄새"] = {
401577,
},
["감시하는 영혼"] = {
401584,
},
["대체 바람"] = {
401626,
},
["연구 서적"] = {
401637,
401782,
401783,
401784,
401786,
},
["대규모 파열"] = {
401653,
401676,
402606,
411049,
},
["시간의 덫"] = {
401665,
401666,
405920,
405923,
406180,
406479,
406481,
407666,
},
["위로 날갯짓"] = {
401671,
},
["광기의 화로"] = {
401692,
},
["문양: 선택받은 자의 글레이브"] = {
401756,
},
["문양: 무구 투척"] = {
401773,
},
["악마 생성자 소환 해제"] = {
401781,
},
["위로 부유"] = {
401795,
1293119,
},
["연착륙"] = {
401799,
465117,
465118,
467053,
1266289,
},
["빛나는 쇄도"] = {
401811,
401822,
},
["화산 보호막"] = {
401858,
401867,
402066,
},
["부서진 바위"] = {
401873,
447074,
447078,
},
["탈착식 강철 장갑"] = {
401887,
},
["시계태엽처럼"] = {
401909,
},
["잃어버린 동료"] = {
401938,
},
["탄력 있는 수액"] = {
401983,
401985,
402295,
407165,
},
["메스꺼운 로션"] = {
401989,
},
["명령: 방어"] = {
402086,
402088,
402089,
402095,
},
["지역 발견"] = {
402110,
},
["메아리치는 균열"] = {
402117,
402127,
403288,
411369,
},
["기름진 실험체"] = {
402153,
},
["흑요석 격류"] = {
402170,
402225,
},
["고뇌의 광선"] = {
402187,
402191,
402219,
402253,
402260,
402299,
407068,
407069,
407150,
407218,
409256,
411925,
},
["[DNT] Cancel Cooking UI Aura"] = {
402199,
},
["금 광석 조각"] = {
402202,
},
["쇄도하는 점액"] = {
402209,
402212,
},
["흑요석 공명"] = {
402221,
},
["지식의 항아리"] = {
402240,
402244,
},
["타오르는 흉터"] = {
402421,
407517,
},
["지옥강철 파편"] = {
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
["방어자"] = {
402500,
402678,
},
["새로운 물결"] = {
402504,
402530,
},
["승리 쟁취"] = {
402509,
},
["공세"] = {
402534,
454364,
454368,
454369,
},
["[DNT] The Remains of Tyr - Ping Aggro"] = {
402535,
},
["달팽이 우편 운반"] = {
402557,
},
["[DNT] - Exit Scenario on Delay"] = {
402559,
},
["충만한 머리장식"] = {
402584,
402595,
},
["파란색 학카리 장신구 제공"] = {
402586,
},
["[DNT] Cancel Snail Mail"] = {
402587,
},
["노란색 학카리 장신구 제공"] = {
402588,
},
["녹색 학카리 장신구 제공"] = {
402590,
},
["붉은색 학카리 장신구 제공"] = {
402591,
},
["(DNT) Play Scene"] = {
402593,
},
["포자 결속 정수 약병"] = {
402636,
},
["소각의 강타"] = {
402748,
},
["잔혹한 보복"] = {
402766,
402767,
},
["섬뜩한 괴성"] = {
434802,
},
["광포한 맹공"] = {
402775,
402776,
},
["[DND] Increment Quests Completed Tracker"] = {
402788,
},
["파열하는 쐐기"] = {
402800,
402805,
402807,
},
["용비늘 원정대 사절 임무 해제"] = {
402873,
},
["이스카라 투스카르 사절 임무 해제"] = {
402874,
},
["마루크 켄타우로스 사절 임무 해제"] = {
402875,
},
["발드라켄 협의회 사절 임무 해제"] = {
402876,
},
["룬 02 활성화"] = {
402878,
},
["룬 01 활성화"] = {
402879,
},
["룬 04 활성화"] = {
402880,
},
["룬 03 활성화"] = {
402882,
},
["작열의 변동"] = {
402910,
},
["바위 파수병"] = {
402889,
},
["화성암 밀물"] = {
402894,
},
["금고 밖으로 순간이동"] = {
402895,
},
["화성암 간조"] = {
402896,
},
["화성암 격노"] = {
402897,
},
["화성암 썰물"] = {
402898,
},
["화성암 만조"] = {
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
["혼돈 지옥의 돌"] = {
402934,
},
["굴하지 않는 대지의 돌"] = {
402935,
403336,
},
["빛나는 흑요석 돌"] = {
402936,
404941,
},
["반짝이는 무쇠의 돌"] = {
402938,
403376,
405001,
},
["모호한 색채의 돌"] = {
402955,
405257,
},
["Q06b - Quest Push"] = {
402960,
},
["[DNT] Play Onyxia RTC"] = {
402962,
},
["폭풍 촉매"] = {
402963,
402965,
402967,
402970,
1291654,
1291677,
},
["축성된 판금"] = {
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
["[DNT] End Quest"] = {
402990,
402991,
},
["[DNT] Dismount Windrider"] = {
403001,
},
["자칼리 열기 솥"] = {
403007,
},
["축복받은 용사"] = {
403010,
},
["수정 초점"] = {
406518,
},
["잊힌 연구물"] = {
403013,
403014,
403015,
},
["허니펠트 소환"] = {
403019,
403022,
403058,
407457,
},
["Test Rock Wall Phase"] = {
403023,
},
["불타는 성전"] = {
403026,
405289,
},
["분출하는 보호막"] = {
403027,
403028,
},
["해적단원의 밧줄"] = {
403031,
403035,
403037,
468799,
},
["주입된 창"] = {
403048,
403051,
403056,
},
["브라인사스 지원!"] = {
403050,
403053,
403060,
403062,
407263,
},
["[DNT] Listening to Conversation"] = {
403052,
},
["타락에 굴복"] = {
409453,
},
["끝없는 심판"] = {
403064,
},
["Package Dropped - Kill Credit"] = {
403065,
},
["에비시안 용 변신"] = {
403068,
},
["주입된 망치"] = {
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
["공중 정지"] = {
403092,
403216,
403596,
},
["공중 회복"] = {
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
["교묘한 금빛 큰뿔양 소환"] = {
403121,
},
["교묘한 광란의 호박털 소환"] = {
403122,
},
["교묘한 큰뿔양 소환"] = {
403123,
},
["교묘한 늙은 큰뿔양 소환"] = {
403125,
},
["(DNT) Teleport to Dragon Nests"] = {
403129,
412077,
},
["[DND] Notify Player of Envoy Cooldown"] = {
403130,
},
["심연 격돌"] = {
403179,
},
["Water Phase Failure [DNT]"] = {
403180,
},
["달팽이 우편"] = {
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
["잠식하는 용암"] = {
403206,
},
["용족의 조율"] = {
403208,
},
["핵 부식"] = {
403210,
},
["[DNT] Currency - DISABLED"] = {
403211,
},
["추가 화폐"] = {
403220,
},
["[DNT] Remove Guest of Honor & Booterang & Fade Back"] = {
403226,
},
["[DNT] Transition to Feast Self"] = {
403227,
},
["정체불명의 마력 집중"] = {
403234,
403236,
403237,
403238,
},
["Abandon [DNT]"] = {
403242,
1232271,
1257083,
1284467,
1301773,
},
["평평한 수정"] = {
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
["시나리오 전환 - 1 - 순간이동"] = {
403280,
},
["[DNT] Summon Stone"] = {
403281,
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
["새끼용 문장 복원"] = {
403297,
},
["상품권 교환"] = {
403298,
},
["혼돈의 용암"] = {
403311,
},
["비룡의 암흑불길 문장 복원"] = {
403313,
},
["고룡의 암흑불길 문장 복원"] = {
403315,
},
["위상의 암흑불길 문장 복원"] = {
403318,
},
["혼돈의 연기"] = {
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
["아베루스 입구 RP 대화 장면 2"] = {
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
["공허 발톱"] = {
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
["고통의 부름"] = {
403386,
},
["붕대, 붕대, 붕대"] = {
403390,
},
["[DNT] Get Flower"] = {
403394,
},
["아리오크의 강타"] = {
403395,
},
["중화"] = {
403398,
403399,
403439,
403442,
},
["산성!"] = {
403401,
403411,
411804,
},
["염기성!"] = {
403402,
403410,
411805,
},
["분산된 순간이동"] = {
403406,
},
["아베루스 입구 RP 대화 장면 3"] = {
403409,
},
["완전 끝내주는 능력"] = {
403414,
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
["실험용 수액괴물"] = {
403449,
},
["재앙적인 분출"] = {
411841,
},
["[DNT] Heritage Ceremony"] = {
403454,
403648,
},
["수정 탈출"] = {
403455,
403457,
403458,
404194,
411793,
412522,
},
["응결되는 공허"] = {
409403,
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
["나스주로의 통찰"] = {
403508,
411298,
},
["냄새 추적의 대가 허니펠트"] = {
403482,
403485,
},
["천공의 형성체"] = {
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
["정의의 심판"] = {
403495,
},
["우주의 승천"] = {
403505,
403766,
403769,
403800,
403807,
403822,
},
["광신도의 열정"] = {
403509,
403512,
},
["영겁의 소멸"] = {
403513,
403618,
403626,
404205,
405591,
406538,
},
["활강줄 투명"] = {
403514,
},
["무의 포옹"] = {
403525,
403526,
},
["이글거리는 격돌"] = {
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
["용의 분노 - 타렉고사의 안식"] = {
403552,
},
["하늘빛 안식"] = {
403553,
},
["의식 시작"] = {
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
407448,
},
["Aura: Emberthal in Trigger [DNT]"] = {
403558,
},
["섬광의 정령"] = {
403565,
},
["연소 방출"] = {
403566,
},
["지옥불의 장벽"] = {
403571,
403574,
},
["[DNT] Return to Aberrus"] = {
403582,
},
["Spawn Tracking Test - Despawn Summons (ICR)"] = {
403590,
},
["태엽장치 아즈샤라 소환"] = {
403615,
},
["건설 창: 용족 약병 가마솥"] = {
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
["언어: 겨울가죽"] = {
403660,
404600,
},
["지식: 겨울가죽"] = {
403661,
},
["[DNT] Cancel Heritage Ceremony"] = {
403663,
},
["제압의 발구르기"] = {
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
["물질 뒤섞기 장치"] = {
403676,
403691,
404076,
},
["빛의 기민함"] = {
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
["사카레스"] = {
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
["몰아치는 세례"] = {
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
["진홍의 여왕"] = {
403712,
},
["소개"] = {
403714,
},
["[DNT] My Conversation 1 was public!"] = {
403715,
},
["[DNT] CANCEL:  My Conversation 1 was public!"] = {
403716,
},
["사벨리안의 지원"] = {
403717,
403719,
403720,
},
["[DNT] Start Public or Private Conversation 2"] = {
403721,
},
["칠흑빛 용군단의 보호"] = {
403726,
},
["왼쪽 수확"] = {
403731,
405228,
},
["꿈의 여군주"] = {
403732,
},
["래시온의 힘"] = {
403735,
403736,
403738,
},
["점화의 포효"] = {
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
["불타는 유성"] = {
407253,
},
["대지의 수정탑 파괴"] = {
403750,
403764,
},
["장난감 파괴"] = {
403751,
},
["대지의 심장 운반 중"] = {
403754,
},
["장난감 파괴 투사체"] = {
403757,
},
["화염의 수정탑 파괴"] = {
403759,
403763,
},
["KCtP: Brave 2 Saved [DNT]"] = {
403761,
},
["화염의 심장 운반 중"] = {
403762,
},
["시간의 지배자"] = {
403773,
},
["산성 증기"] = {
403776,
},
["염기성 증기"] = {
403780,
},
["점화된 깃털"] = {
403786,
},
["흉포한 휘둘러치기"] = {
403790,
},
["오른쪽 수확"] = {
403794,
405230,
},
["Step 1D - Ending Conversation"] = {
403797,
},
["Step 2C - Ending Conversation - Boss"] = {
403798,
},
["KCtP: Brave 3 Saved [DNT]"] = {
403799,
},
["Step 3A - Fire Key Conversation"] = {
403802,
},
["Step 3C - Fire Portalkeeper Slain Conversation"] = {
403803,
},
["[DNT] Mining Boss Spawn Spell"] = {
403804,
},
["[PH] Conflagration"] = {
403806,
},
["Step 3B - Earth Key Acquired Conversation"] = {
403809,
},
["연구 시작!"] = {
403811,
},
["Step 4 - First Pylon Destroyed Conversation"] = {
403812,
},
["집어 들기!"] = {
403813,
},
["Step 4C - Barrier Down Conversation"] = {
403817,
},
["복수의 칼날"] = {
403826,
},
["Step 5A - Boss Arena Entered Conversation"] = {
403829,
},
["착취한 힘"] = {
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
["새로고침"] = {
403867,
1288210,
1300040,
},
["대체 상태 막대"] = {
403875,
},
["쉽게 놀람"] = {
403878,
403880,
403881,
411983,
},
["[DNT] Call Climbers at all Locations"] = {
403882,
},
["타이반 구조대 출동"] = {
403886,
403887,
403888,
},
["[DNT] Lap Marker Kill Credit"] = {
403889,
},
["독성 확산"] = {
403893,
},
["더 많은 골칫거리!"] = {
403891,
403897,
403902,
404153,
},
["[DNT] Track Markers"] = {
403896,
},
["현실 분리"] = {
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
["시간의 기억 흡수"] = {
403913,
},
["금 광맥 채광"] = {
403914,
404003,
},
["[DNT] Arcane Missile Spawn"] = {
403915,
},
["Skip Scene (DNT)"] = {
403917,
},
["기억 분리"] = {
403923,
},
["Titan Vault Personal Phase 1"] = {
403928,
},
["심오한 집중력"] = {
403949,
},
["[DNT] Leatherworking Boss Spawn Spell"] = {
403953,
},
["망치와 모루"] = {
403955,
},
["Powering Shield [DNT]"] = {
403957,
},
["황금 광부"] = {
403958,
},
["대지의 룬 보유"] = {
403961,
403969,
403972,
403980,
},
["무쇠파도 각성"] = {
403966,
403967,
},
["심문관의 노여움"] = {
403975,
403976,
},
["정신의 파편"] = {
403979,
403983,
403984,
403987,
403997,
},
["Galvanic Focus [DNT]"] = {
403985,
},
["[DNT] Summon Wrathion (Inside Aberrus)"] = {
403982,
},
["[DNT] Summon Sabellian (Inside Aberrus)"] = {
403986,
},
["[DNT] Wrathion"] = {
403991,
},
["[DNT] Sabellian"] = {
403994,
},
["Shield [DNT]"] = {
403995,
},
["야영 음식"] = {
403996,
},
["Step 1C - Portal Destroy Clue Conversation"] = {
403998,
},
["보관통 파괴"] = {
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
["Step 1C - Portal Destroy Clue Conversation Cancel"] = {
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
["흐름의 전환"] = {
404019,
404072,
},
["화염 룬 보유"] = {
404026,
404028,
404029,
404030,
},
["Yellow Beam [DNT]"] = {
404034,
},
["암영 말살"] = {
404068,
},
["Green Beam [DNT]"] = {
404041,
},
["Start Niffen Cave Dive Tutorial [DNT]"] = {
404044,
},
["차원문 수호자 신드라 처치"] = {
404049,
},
["[DNT] Spear Throw Random Location"] = {
404050,
},
["화염의 열쇠 보유"] = {
404052,
404053,
404054,
},
["(DNT) Bomb Countdown"] = {
404058,
},
["화염의 차원문 수호자의 조각 보유"] = {
404061,
404339,
},
["대지의 열쇠 보유"] = {
404064,
404065,
404066,
},
["차원문 수호자 보울다니 처치"] = {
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
["파열된 보관통"] = {
404075,
404082,
},
["[DNT] Blacksmithing Boss Spawn Spell"] = {
404077,
},
["실패한 실험체 생성"] = {
404084,
404085,
},
["[DNT] End Scenario Transition - Kill Credit"] = {
404086,
},
["[DNT] Scenario Transition - Teleport"] = {
404087,
411845,
418541,
418542,
},
["Q05 - 시나리오 종료 RTC"] = {
404088,
411844,
412426,
412616,
},
["일천이빨 피라냐 가마살"] = {
404113,
},
["대물 고기 조각"] = {
404114,
},
["거인 간 기름"] = {
404115,
},
["노루크의 \"다용도\" 생선 가루"] = {
404116,
},
["발효된 고등어 반죽"] = {
404117,
},
["심해오징어 먹물"] = {
404118,
},
["섬 게 육포"] = {
404119,
},
["농어의 눈"] = {
404120,
},
["일곱 양념의 브루팔론 구이"] = {
404121,
},
["용숨결 큰뿔양 구이"] = {
404122,
},
["세 번 구운 매머드 갈비"] = {
404123,
},
["\"화산\" 오리 구이"] = {
404124,
},
["녹색 열매"] = {
404125,
},
["신선한 용과"] = {
404126,
},
["과즙 가득한 관목열매"] = {
404127,
},
["말린 한파의 화살촉"] = {
404128,
},
["이색적인 온아라 감자"] = {
404129,
},
["바삭한 빵 반죽"] = {
404130,
},
["새까만 탈드라서스 코코아 가루"] = {
404131,
},
["사중 혼합 치즈"] = {
404132,
},
["휴대식량: 전갈 별미"] = {
404133,
},
["휴대식량: 언더마인 조개 수프"] = {
404134,
},
["휴대식량: 서부정통 스튜"] = {
404135,
},
["휴대식량: 용숨결 칠리"] = {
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
["Void Missile (DNT)"] = {
404160,
},
["Step 2 complete (DNT)"] = {
404162,
},
["[DNT] Remove Object"] = {
404165,
},
["수레 제거"] = {
404166,
405094,
},
["[DNT] Rescue Obstacle Removed - Double"] = {
404168,
},
["공허 소멸"] = {
404169,
},
["[DNT] Rescue Obstacle Removed - Single"] = {
404170,
},
["Wagon Removed - No Stack Removal"] = {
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
["초저고도 비행"] = {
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
["역천"] = {
404195,
404197,
404240,
},
["[DNT] Inscription Boss Spawn Spell"] = {
404198,
},
["포, 폭, 폭탄?! 폭탄이 가방에?!"] = {
404201,
},
["[DNT] Herbalism Boss Spawn Spell"] = {
404202,
},
["[DNT] D2 - Neltharian Relic 03 Conversation"] = {
404212,
},
["공허 균열"] = {
404246,
410648,
410650,
410698,
410700,
410701,
410703,
410704,
1296447,
1296455,
1296456,
},
["위엄 넘치는 심판"] = {
404222,
},
["넬타리온의 기록"] = {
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
["땅의 축복"] = {
404243,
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
["아래로 끌기"] = {
404256,
404257,
},
["꾸러미 떨어뜨림"] = {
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
["가라앉은 속삭임"] = {
404294,
404305,
},
["안으로 뻗기"] = {
404295,
404649,
},
["무한의 손 전투술"] = {
404296,
410239,
},
["용해하는 수액"] = {
404299,
404664,
},
["썰기 가능"] = {
404302,
404304,
},
["천상의 심판관"] = {
404306,
406975,
406983,
},
["[DNT] Cooking Boss Spawn Spell"] = {
404309,
},
["고기 제거"] = {
404314,
},
["시간의 정수"] = {
406533,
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
["S1 - 전투 RP 시작, 동료 대화"] = {
404325,
},
["대지의 룬 던지기"] = {
404326,
},
["화염 룬 던지기"] = {
404327,
},
["대지의 덩어리 보유"] = {
404328,
404329,
404330,
},
["Step 1D - Ending Conversation - Boss"] = {
404331,
},
["Step 2A - Pylon Clue Conversation"] = {
404332,
},
["화염의 덩어리 보유"] = {
404333,
404334,
404335,
},
["(DNT) Explosion and Knockback"] = {
404336,
},
["(DNT) Explosion Trigger 01"] = {
404340,
},
["대지의 차원문 수호자의 조각 보유"] = {
404341,
404342,
},
["Abandon RP Conversation [DNT]"] = {
404343,
405758,
},
["(DNT) Explosion 02, Kill Credit"] = {
404355,
},
["(DNT) Explosion Trigger 02"] = {
404356,
},
["인도된 기원"] = {
404357,
},
["보석 잡아채기"] = {
404359,
404362,
404397,
404699,
404700,
406938,
406939,
},
["가까이 다가가기"] = {
404360,
},
["너무 멂"] = {
404361,
},
["점액 주문 U.I."] = {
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
["자칼리 지원군"] = {
404382,
408567,
410207,
411767,
412818,
412820,
},
["황폐의 꽃"] = {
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
["사냥꾼의 작살"] = {
404389,
},
["납치된 니펜 구출"] = {
404391,
},
["망령의 피"] = {
404407,
404424,
404783,
404784,
404793,
407488,
408132,
408133,
},
["S1 - 시작/플레이어 대화 불러오기"] = {
404410,
},
["Investigate Rubble [DNT]"] = {
404413,
},
["무작위 주문"] = {
404421,
},
["[DNT] 10.1 UG - Ch01 - C1 - C - Grand Earth Portal Down - Bouldani Ping"] = {
404434,
},
["정의의 빛"] = {
404436,
},
["[DNT] Teleport to Lower Platform"] = {
404438,
},
["수액 나가기"] = {
404441,
404447,
},
["[DNT] 10.1 UG - Ch01 - C2 - B - Grand Fire Portal Down - Cimbra Ping"] = {
404444,
},
["기둥 복원"] = {
404446,
407747,
},
["냄새 변장"] = {
404450,
404495,
},
["[DNT] Starter Pirate Gear"] = {
404455,
},
["Shrink into Vial [DNT]"] = {
404457,
404484,
},
["기본 무기"] = {
439921,
},
["질문의 방석"] = {
404460,
404462,
},
["S1 - 계획 상의 대화"] = {
404463,
},
["비행 방식: 하늘비행"] = {
404464,
},
["도발의 포효"] = {
404467,
423120,
},
["비행 방식: 안정적"] = {
404468,
},
["비행 방식 변경"] = {
404471,
},
["적대 현장 연구"] = {
404475,
},
["Spawn Ghosts [DNT]"] = {
404476,
404625,
},
["Step 1C - Grand Earth Portal Destroy Clue Conversation Cancel"] = {
404478,
},
["대지의 강타"] = {
404482,
},
["[DNT] Cancel Summon Water Elemental Aura"] = {
404485,
},
["Drop Crystal [DNT]"] = {
404497,
},
["사파이어 룬 자물쇠"] = {
404498,
},
["Drop Crystal Aura [DNT]"] = {
404500,
},
["공허한 기억"] = {
404689,
},
["무위의 티끌"] = {
404691,
},
["대영주의 진노"] = {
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
["분출하는 덫"] = {
404537,
404765,
},
["[DNT] Throw Crystal"] = {
404535,
},
["[DNT] Ping Rebel"] = {
404538,
},
["공명의 물"] = {
404539,
},
["성전의 강타"] = {
408385,
},
["정기 과충전"] = {
404546,
},
["[DNT] Overcharged Squirrel Explosion"] = {
404549,
},
["Tracking Quest to Send Mailer [DNT]"] = {
404556,
},
["음악 룬 자물쇠"] = {
404559,
407945,
},
["함선투휘자"] = {
404562,
},
["Recipe Rat Escape Attempt (DNT)"] = {
404569,
404571,
404599,
407367,
407368,
407370,
},
["Create Jerky [DNT]"] = {
404580,
},
["방벽 반발 작용"] = {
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
["[DNT] Specimen Tank Breakout Spawns"] = {
404609,
},
["조리법 쥐 장비"] = {
404614,
},
["뚫을 수 없는 바위"] = {
404615,
404631,
},
["Spawn Guard [DNT]"] = {
404623,
},
["절단의 회오리바람"] = {
404626,
404630,
},
["바람의 정령"] = {
404628,
},
["암흑불길 충전"] = {
404632,
406719,
},
["[DNT] Wrathion Jump"] = {
404635,
},
["정령의 마력 흡수"] = {
404642,
},
["기계 주먹"] = {
404648,
404659,
404665,
404678,
},
["좌현으로"] = {
404654,
404675,
},
["[DNT] Cancel Pull Aura"] = {
404656,
},
["[DNT] Sabellian Jump"] = {
404668,
},
["에페르베스타의 연막탄"] = {
404671,
},
["제비 붙잡기"] = {
404674,
},
["비켜라"] = {
404677,
404679,
404685,
},
["[DNT] Ride Serpent Drake"] = {
404682,
},
["Quest Hand in [DNT]"] = {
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
["철폐"] = {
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
["소환된 불꽃"] = {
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
["갑작스러운 상승 기류"] = {
404737,
405215,
406025,
407255,
407256,
},
["대격변 분쇄"] = {
404740,
},
["징벌의 도구"] = {
404752,
},
["Shimmermaw Trigger [DNT]"] = {
404761,
},
["Destroy [DNT]"] = {
404763,
413132,
},
["탐욕스러운 동기"] = {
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
["래시온의 불길"] = {
404766,
404767,
},
["공허한 일격"] = {
404769,
1284110,
},
["함선 추락 경로"] = {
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
["처단의 돌진"] = {
404778,
404782,
404785,
405428,
},
["피락 접근 중"] = {
404790,
},
["[DNT] Cancel Release Snakes Button Aura"] = {
404791,
},
["[DNT] Invis Tyr"] = {
404810,
},
["공포의 뱃노래"] = {
404815,
},
["[DNT]Grant Effervesta Found Kill Credit"] = {
404816,
},
["물의 흐름"] = {
404915,
},
["[DNT]Trigger Queen to Walk"] = {
404823,
},
["[DNT] Root Self Cancel (Sabellian)"] = {
404832,
},
["Gather Evidence [DNT]"] = {
404842,
},
["바람 저항"] = {
404853,
},
["피해에 따라 속도 증가 오라"] = {
404856,
},
["포자 관리인"] = {
405727,
405728,
405729,
},
["Belligerent Dracthyr Ping [DNT]"] = {
404860,
},
["부메랑 폭풍 부메랑"] = {
404862,
404888,
404893,
404895,
},
["[DNT] Updraft Trigger"] = {
404887,
},
["소용돌이치는 화염"] = {
1287147,
1294018,
1294020,
},
["[DNT] Paint Pool"] = {
404918,
},
["용천수 세례"] = {
404919,
404924,
404934,
},
["선장의 책무"] = {
404922,
},
["Captain's Duty [DNT]"] = {
404926,
},
["Captain's Lament [DNT]"] = {
404927,
},
["칠흑의 날개"] = {
404930,
},
["선장의 분노"] = {
404932,
},
["위로 쇄도"] = {
404933,
},
["자수정 룬 자물쇠"] = {
404937,
},
["[DNT]Conduit Stalker Visual Aura"] = {
404944,
},
["추가 특성 선택지"] = {
404946,
},
["파멸의 분쇄"] = {
404947,
404951,
404978,
404979,
404980,
404981,
404982,
},
["용암의 땅"] = {
404950,
},
["수석 연구원 시토리안 소환"] = {
404952,
},
["[DNT] Root Self Cancel (Wrathion)"] = {
404956,
},
["모든 플레이어 전율 취소"] = {
404964,
},
["[DNT] Salute Cancel (Talonstalker Kavia)"] = {
404965,
},
["[DNT] Throw Rock Vehicle"] = {
404968,
},
["주입기 조각 던지기"] = {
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
["Step 2A1 - Destroy Fire Portal Clue Conversation"] = {
405000,
},
["Step 2B - Grand Fire Portal Destroy Clue Conversation"] = {
405002,
},
["점액 흡수기 2000"] = {
405006,
405032,
405038,
405054,
405104,
405190,
405200,
405217,
},
["보락시안 소환"] = {
405007,
},
["연 당기기"] = {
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
["타오르는 승천"] = {
405040,
405041,
},
["불안정한 정수"] = {
405042,
405063,
406454,
406455,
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
["아베루스 입구 RP 대화 장면 5"] = {
405052,
},
["Test Spell - DJT"] = {
405053,
},
["아베루스 입구 RP 대화 장면 6"] = {
405060,
},
["넘쳐흐르는 힘"] = {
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
["휘감는 암흑불길"] = {
405764,
405765,
405766,
},
["부패하는 모자"] = {
405081,
},
["[DNT] Play Scene - Raid Finale"] = {
405106,
412925,
},
["소환사의 행운"] = {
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
["갑각의 사술"] = {
406675,
},
["변성 세레바이트 광맥"] = {
405120,
},
["변성 드라코니움 광맥"] = {
405121,
},
["희미한 장대꽃"] = {
405123,
},
["희미한 거품 백일홍"] = {
405124,
},
["희미한 다년초"] = {
405126,
},
["희미한 격통껍질"] = {
405127,
},
["변성 광맥 과부하"] = {
405131,
405140,
},
["희미한 약초 과부하"] = {
405134,
},
["투견의 감각"] = {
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
["Test Spell 1 [DNT]"] = {
405162,
415420,
1223653,
1231365,
},
["치명적인 집착"] = {
405166,
},
["[DNT] Cosmetic State Dead"] = {
405186,
449719,
},
["[DNT] Play Scene - The Choosing"] = {
405188,
},
["[DNT] Portal Effect: Seat of the Aspects"] = {
405192,
},
["[DNT] Unstable Eruption"] = {
405195,
},
["[DNT] Credit: Portal taken to the Seat of the Aspects"] = {
405196,
},
["격화되는 공명음"] = {
405197,
},
["보주 활성화"] = {
405201,
405202,
},
["곰인형"] = {
405204,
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
["Sytorian Death [DNT]"] = {
405239,
},
["Teleport to Reorient Player [DNT]"] = {
405254,
},
["고대 차원문: 금지된 해안"] = {
405260,
},
["용비늘의 호의"] = {
405261,
},
["Cancel Envoy Rep Buffs [DND]"] = {
405262,
},
["이스카라의 호의"] = {
405263,
},
["마루카이의 호의"] = {
405264,
},
["발드라켄의 호의"] = {
405265,
},
["Kill Credit: Shadowflame Spark [DNT]"] = {
405270,
},
["역겨운 보관통 낚시"] = {
405274,
},
["비전 접합기"] = {
405281,
405341,
},
["싹둑싹둑"] = {
405288,
},
["역겨운 보관통 소환"] = {
405301,
},
["Patroclosa Dutiful Ping [DNT]"] = {
405302,
},
["에리마 대화 참여"] = {
405308,
},
["Phase: Not in Combat [DNT]"] = {
405309,
1218437,
},
["Squishable Aura [DNT]"] = {
405318,
},
["탑승자 1 및 2 신호"] = {
405323,
},
["암흑의 기교"] = {
405327,
},
["주화 주물"] = {
405328,
},
["불붙은 악의"] = {
405330,
},
["전율하는 포효"] = {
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
["공격적인 바위독사"] = {
405342,
405344,
},
["Centaur Name Change [DNT]"] = {
405343,
},
["에메랄드 주입"] = {
405352,
},
["Drop Shield [DNT]"] = {
405354,
},
["Scout Ping [DNT]"] = {
405357,
},
["높이 날기!"] = {
405358,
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
["플래그 퀘스트 및 대장정 건너뛰기"] = {
405374,
},
["[DNT] Ground Shadow Aura"] = {
405376,
},
["내리는 사슬"] = {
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
["금지된 해안으로 순간이동"] = {
405381,
},
["Patroclosa Guilty Ping [DNT]"] = {
405382,
},
["암흑불길 오염"] = {
406780,
},
["만족을 모르는 분노"] = {
405407,
438041,
},
["녹색 불빛"] = {
405408,
},
["[DNT] Mushroom Visual"] = {
405411,
414597,
},
["물기둥 토템"] = {
405417,
405647,
406756,
406759,
},
["물 분사"] = {
405419,
},
["진홍 주입"] = {
405421,
},
["Chapter Skip Prompt (DNT)"] = {
405429,
405585,
},
["암울한 겁화"] = {
407293,
},
["전술적 파괴"] = {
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
["차원문 순간이동"] = {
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
["시간 주입"] = {
405446,
},
["오색 주입"] = {
405451,
},
["태고의 혼합물"] = {
405453,
},
["돌 주입"] = {
405455,
},
["용숨결 덫"] = {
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
["도약 2"] = {
405463,
},
["도약 3"] = {
405464,
},
["도약 4"] = {
405465,
},
["숨 돌리기"] = {
405467,
},
["끝없는 전투"] = {
405468,
},
["새끼 바위벌레"] = {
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
["루비의 빛"] = {
405477,
},
["[DNT] Ambergrease Visual"] = {
405479,
},
["녹색용군단의 지원"] = {
405495,
},
["타락에 굴복하는 중"] = {
405484,
406562,
},
["루비 용군단"] = {
405487,
},
["[DNT]Deactivate All Dragonfire Traps"] = {
405488,
},
["주화 휩쓸기"] = {
405491,
},
["주화 세례"] = {
405493,
405616,
405617,
},
["[DNT] Disintegrate"] = {
405494,
},
["흑요석의 빛"] = {
405496,
},
["검은용군단"] = {
405498,
},
["로지 선택"] = {
405506,
},
["수액괴물 선택"] = {
405523,
},
["그레그 선택"] = {
405529,
},
["풍운 수도사 10.1 직업 세트 4세트"] = {
405544,
},
["무기 전사 10.1 직업 세트 4세트"] = {
410191,
},
["로지 소환"] = {
405583,
405584,
},
["그레그 소환"] = {
405587,
405588,
},
["부품 회수"] = {
405592,
408136,
},
["신록의 빛"] = {
405594,
},
["넘쳐흐르는 용암"] = {
405595,
405596,
405676,
405678,
405679,
405689,
405690,
},
["녹색용군단"] = {
405598,
},
["하늘의 빛"] = {
405604,
},
["[DNT] Start Taxi Path"] = {
405605,
},
["하늘빛 용군단"] = {
405606,
},
["응징의 심판"] = {
405607,
406157,
453433,
1253175,
},
["하급 에메랄드 공명"] = {
405608,
},
["청동의 빛"] = {
405609,
},
["청동용군단"] = {
405610,
},
["하급 하늘빛 공명"] = {
405611,
},
["하급 청동 공명"] = {
405612,
},
["하급 루비 공명"] = {
405613,
},
["주화 대상"] = {
405614,
},
["하급 흑요석 공명"] = {
405615,
},
["이그나라의 격노"] = {
406585,
},
["Black Dragonflight Cover [DNT]"] = {
405624,
},
["비명날개"] = {
405625,
},
["알 바구니"] = {
405628,
},
["비명날개 배치"] = {
405629,
},
["환영 장식: 포자"] = {
405658,
},
["재"] = {
405654,
405655,
},
["플래그 퀘스트 및 대장정 건너뛰기 - 분열된 요람"] = {
405662,
},
["금지된 해안으로 순간이동 (모르쿠트 마을)"] = {
405664,
},
["ICR - 불꽃 정신 집중"] = {
405666,
},
["만고불변의 증오"] = {
405670,
405681,
405685,
},
["명령: 분출"] = {
405693,
405694,
},
["덩굴손"] = {
405697,
405701,
405767,
405831,
407737,
407742,
407743,
},
["플레이어 확인 - 100미터 - 정신 집중 확인"] = {
405700,
},
["소용돌이치는 암흑불길"] = {
405709,
},
["주위 물체"] = {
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
["토노의 선물"] = {
405714,
},
["소화 분말 들기"] = {
405715,
},
["소화 분말 던지기"] = {
405716,
},
["자갈 단지"] = {
405718,
},
["니펜 구린내 폭탄"] = {
405719,
405749,
405762,
},
["불이 붙음!"] = {
405720,
},
["태고의 돌 부수기"] = {
405721,
405774,
405777,
405906,
408818,
},
["아르마딜로 구르기 기본"] = {
405722,
},
["전방 급가속"] = {
408096,
408661,
},
["동력장치 역행"] = {
405726,
},
["은색 학카리 장신구 제공"] = {
405730,
},
["황금색 학카리 장신구 제공"] = {
405732,
},
["청동색 학카리 장신구 제공"] = {
405733,
},
["Cannon Spawns [DNT]"] = {
405735,
405740,
405741,
405742,
405743,
405744,
405745,
},
["보라색 학카리 장신구 제공"] = {
405738,
},
["주황색 학카리 장신구 제공"] = {
405739,
},
["[DNT] Alexstrasza Advice Script"] = {
405753,
},
["구르기 급가속"] = {
405754,
},
["충동적인 도약"] = {
405755,
407755,
},
["바나나 공격"] = {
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
["내동댕이!"] = {
405784,
},
["불길 4개"] = {
405786,
},
["불길 3개"] = {
405787,
},
["불길 2개"] = {
405788,
},
["구리구리!"] = {
405789,
},
["신호 소환 해제"] = {
405791,
},
["Blue Dragonflight Cover [DNT]"] = {
405792,
},
["불길 1개"] = {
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
["태고의 돌 뽑아내기"] = {
405805,
406002,
},
["Kaboom! (DNT)"] = {
405806,
},
["샤오하오의 가르침 - 분노"] = {
405807,
},
["샤오하오의 가르침 - 의심"] = {
405808,
},
["샤오하오의 가르침 - 공포"] = {
405809,
},
["샤오하오의 가르침 - 절망"] = {
405810,
},
["[DNT] Disperse Shadowflame"] = {
405811,
405895,
},
["골렘 되살리기"] = {
405812,
405816,
405877,
405878,
408194,
},
["세이지의 암울한 점괘"] = {
405815,
},
["[DNT] Ring Visual"] = {
405818,
},
["충전된 베기"] = {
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
["토템 해제"] = {
405841,
},
["자갈 단지 소환"] = {
405842,
411946,
411968,
411970,
411971,
},
["단지 소환"] = {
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
["선물 징표"] = {
405853,
},
["[DNT] Has Thrown Jar of Gravel Recently"] = {
405855,
},
["Give Need to Self + Emote [DNT]"] = {
405859,
406107,
},
["알 바구니 WD"] = {
405864,
},
["알 바구니 VD"] = {
405865,
},
["알 바구니 PD"] = {
405866,
},
["[DNT] Periodic Summon"] = {
405875,
},
["Jump Aura [DNT]"] = {
405880,
405881,
},
["경기 떠나기"] = {
405882,
},
["용숨결 덫 활성화"] = {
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
["아그룰 소환"] = {
405898,
405899,
407152,
407153,
408819,
408820,
},
["페르시"] = {
405901,
},
["[DNT] Summon Area Denial"] = {
405903,
},
["[DNT] Periodic Summon Area Denial"] = {
405904,
},
["바람의 시야"] = {
405907,
},
["Rooted (DNT)"] = {
405910,
},
["쇠약의 약점"] = {
405914,
413597,
},
["Create Phial of Elemental Chaos Q1 (DNT)"] = {
405916,
},
["시간의 주머니"] = {
405924,
405927,
},
["[DNT]Golem Dissolve In"] = {
405928,
},
["[DNT] Smelly Location Visual"] = {
405932,
},
["Create Sheridon Hastle Effects  [DNT]"] = {
405935,
},
["소크레타르의 기만"] = {
405936,
},
["붕괴한 어둠"] = {
405939,
},
["끓어오르는 하강"] = {
405961,
406059,
},
["시간의 절단"] = {
405944,
},
["수호물 분열"] = {
405949,
},
["살게레이의 기술"] = {
405955,
},
["용숨결 덫 비활성화"] = {
405956,
},
["Flame Trail [DNT]"] = {
405958,
},
["선조의 선견지명"] = {
405960,
},
["먼지숨결"] = {
405962,
},
["희귀 중계자"] = {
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
["날개 달린 도약"] = {
405967,
},
["비늘 막기"] = {
405969,
},
["[DNT] Unearthed Smelly Visual"] = {
405977,
406037,
406039,
406040,
406048,
407626,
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
["바위 낙하"] = {
406031,
406035,
406667,
406683,
},
["태고의 보석세공인 도구"] = {
406032,
},
["[DNT] Shell"] = {
406033,
},
["태고의 모루"] = {
406034,
},
["바위 산산조각"] = {
406036,
406038,
},
["VFX 트리거"] = {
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
["바위 벌레 공격"] = {
406049,
},
["화염 폭풍 우두머리 비활성 시각효과"] = {
406050,
},
["[DNT] Smelly Location Agrul Ping"] = {
406052,
},
["구린내 물체 소환"] = {
406053,
},
["Wounded [DNT]"] = {
406056,
410173,
},
["[DNT] Summon Weekly (ZCS)"] = {
406071,
},
["[DNT] Summon Bogg (ZCS)"] = {
406072,
},
["Dig Complete - ALL [DNT]"] = {
406075,
},
["우주에서 발견"] = {
406076,
},
["비명날개 기본"] = {
406079,
},
["빠른 상승"] = {
406080,
},
["활공기 날개 전개"] = {
406082,
},
["퀘스트 시작: 유산 방어구"] = {
406085,
},
["늑대 진정시키기"] = {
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
["깃 강화"] = {
406094,
},
["Rune Lock Aura Set Up [DNT]"] = {
406097,
},
["아그룰이 위치 신호로 이동"] = {
406103,
},
["이곳 파기!"] = {
406104,
},
["친절한 드로그바"] = {
406105,
},
["Azuregos Arrives (DNT)"] = {
406115,
},
["추적 퀘스트: 인간 유산"] = {
406118,
},
["추적 퀘스트: 오크 유산"] = {
406119,
},
["추적 퀘스트: 고블린 유산"] = {
406121,
},
["추적 퀘스트: 늑대인간 유산"] = {
406122,
},
["추적 퀘스트: 타우렌 유산"] = {
406123,
},
["추적 퀘스트: 노움 유산"] = {
406126,
},
["추적 퀘스트: 블러드 엘프 유산"] = {
406127,
},
["추적 퀘스트: 드워프 유산"] = {
406128,
},
["전리품 전문가 생성 시각효과"] = {
406134,
},
["화염 정신 집중"] = {
406138,
},
["훔친 전리품!"] = {
406142,
473536,
},
["전리품 살펴보기"] = {
406143,
473535,
},
["암흑용암 작렬"] = {
406332,
},
["대화 떠나기"] = {
406146,
},
["처치 점수: 종이 1"] = {
406148,
},
["처치 점수: 종이 2"] = {
406149,
},
["처치 점수: 종이 3"] = {
406150,
},
["파멸의 불꽃"] = {
406151,
406322,
},
["성전사의 심장"] = {
406154,
},
["빛의 가르침"] = {
406156,
},
["천상의 부주교"] = {
406158,
},
["용비늘 분류용 카메라"] = {
406174,
406175,
406176,
},
["시간 베기"] = {
406183,
},
["[DNT] Talking Head Conversation Step 1"] = {
406184,
},
["암흑불길 수호물"] = {
406201,
},
["바람 폭풍 우두머리 비활성 시각효과"] = {
406203,
},
["[DNT] Talking Head Conversation Step 2"] = {
406204,
406216,
},
["[DNT] Talking Head Conversation Step 20"] = {
406211,
},
["치유의 폭발"] = {
406217,
},
["Scene Over [DNT]"] = {
406223,
406239,
406245,
},
["물 폭풍 우두머리 비활성 시각효과"] = {
406230,
},
["뼈 흡착 오라"] = {
406232,
},
["시나리오 포기"] = {
406235,
},
["인간 유산 방어구 Q01 포기 제거"] = {
406236,
},
["S1 - 전투 RP 시작, 우두머리 대화"] = {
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
["새끼용 도망가기"] = {
406274,
406602,
},
["[DNT] Summon Obsidian Hatchling"] = {
406277,
},
["야외 전리품 물체 클릭"] = {
406278,
},
["[DNT] Feeding"] = {
406281,
407333,
407334,
407335,
407336,
},
["꿈의 폭발"] = {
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
["토너먼트 순위 확정"] = {
406293,
},
["Create Circle [DNT]"] = {
406296,
},
["용숨결 힘"] = {
406309,
},
["상큼한 드랙티르 별미"] = {
406312,
410188,
},
["[DNT] Djaradin Elder Energy Color Override"] = {
406316,
},
["완전 연소 중"] = {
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
["Q04 - 불타는 재"] = {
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
["[DNT] DEBUG - Ignara Flight Paths"] = {
406371,
},
["특화: 시간여행단"] = {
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
["떠도는 민첩성"] = {
406392,
},
["[DNT] Elemental Projection Despawn Visual"] = {
406394,
},
["[DNT] Helped Moth"] = {
406403,
},
["후각 방어 장치"] = {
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
["망각의 티끌"] = {
406416,
},
["Remove Fruit Aura [DNT]"] = {
406417,
},
["분쇄의 충격"] = {
406431,
406806,
},
["[DNT] Balloon Ride End"] = {
406437,
},
["훈연 스테이크 휴대식량"] = {
406450,
},
["Remove Meat Aura [DNT]"] = {
406451,
},
["로멘의 경이로운 잔칫상"] = {
406453,
},
["Remove Feast Aura [DNT]"] = {
406456,
},
["침입자 제거"] = {
406467,
406848,
},
["10.1 Campaign - Ch2 - Q1 - Kill Credit - Talk to Sabellian and Wrathion (YGR)"] = {
406469,
},
["검은 구멍의 태양"] = {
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
["붉은십자군 방어구"] = {
406476,
},
["탐식의 도약"] = {
406478,
406493,
406499,
406500,
},
["Set Health 50%, No Regen - Self [DNT]"] = {
406483,
},
["응원하는 친구"] = {
406485,
406542,
},
["다정한 친구"] = {
406487,
406496,
406553,
},
["화난 친구"] = {
406488,
406584,
},
["미식가 친구"] = {
406489,
406548,
},
["바나나 폭격수"] = {
406495,
},
["[DNT] Summoned Hozen Pirate Cosmetic Aura"] = {
406501,
},
["Handy Stalactite [DND]"] = {
406502,
},
["10.1 Campaign -  Ch2 - Q1 - Kill Credit - Kickoff conversation"] = {
406505,
},
["비전 응결체"] = {
406510,
},
["[DNT] Have Stolen"] = {
406515,
},
["공포의 균열"] = {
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
["하늘빛 공세"] = {
406529,
},
["동굴 잔해 던지기"] = {
406535,
},
["S4 - 완료"] = {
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
["불타는 독기"] = {
406587,
},
["이그나라 부르기 (북쪽)"] = {
406590,
},
["이그나라 부르기"] = {
406591,
},
["황폐의 융해"] = {
408070,
},
["문 피해"] = {
406595,
},
["FX Testing - Aura State - Max A"] = {
406596,
},
["하늘빛 재생"] = {
406598,
},
["대지의 수호자의 보호"] = {
410728,
410729,
410730,
},
["[DNT] Bronze Tag Perimeter"] = {
406603,
},
["대장기술의 고대 기억"] = {
406604,
407191,
},
["적대적인 하늘길"] = {
406608,
},
["자라딘 과시 서판"] = {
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
["고통의 우물"] = {
406640,
},
["[DNT] Remove Disguise"] = {
406645,
442321,
},
["기사단의 공세"] = {
406646,
406648,
406656,
406693,
408275,
1260091,
1266331,
},
["[DNT] Give Disguise"] = {
406649,
},
["우낏해버려"] = {
406652,
406666,
},
["[DNT] Ping Footsoldier"] = {
406655,
},
["튕기는 화산 쇄설암"] = {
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
["플레이어 확인 - 100미터"] = {
406702,
406703,
1309566,
1309571,
},
["Construct (DNT)"] = {
406707,
},
["수행원 소환"] = {
406708,
},
["Spawn Boss [DNT]"] = {
406710,
},
["모험가 소환"] = {
406733,
},
["공간 이탈"] = {
406734,
407521,
411215,
1234552,
1234553,
1248181,
1255271,
1304198,
1304199,
},
["용의 영혼 드러내기"] = {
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
["용암 구체"] = {
406757,
408517,
412161,
},
["[DNT] Arcane Barrier"] = {
406763,
408695,
},
["Open Window: Cave Dive Root [DNT]"] = {
406773,
},
["혼령차기"] = {
406774,
406775,
406776,
},
["압도적인 공격성"] = {
406778,
},
["[DNT] Arcane Spheres"] = {
406781,
1217230,
},
["[DNT] 처치 점수"] = {
406782,
},
["대지의 원시술사 정신 집중"] = {
406786,
412167,
412590,
412605,
},
["알 바구니 SD"] = {
406787,
},
["Epilogue Scene (DNT)"] = {
406790,
},
["고대 기억"] = {
406791,
},
["근력 약간 증가"] = {
406796,
},
["포식자의 집중"] = {
406798,
406802,
448691,
448698,
},
["래리 시험용"] = {
406805,
},
["근력 상당히 증가"] = {
406812,
},
["근력 극한으로 증가"] = {
406816,
411222,
},
["작열의 파도"] = {
406817,
406818,
406819,
406820,
406822,
},
["야수의 눈 봉쇄"] = {
406825,
},
["S2 - 래시온/사벨리안 잡담 A"] = {
406829,
},
["S3 - 래시온/사벨리안 잡담 B"] = {
406830,
},
["S3 - 래시온/사벨리안 잡담 C"] = {
406831,
},
["S4 - 래시온/사벨리안 잡담 D"] = {
406832,
},
["복수의 천벌"] = {
406835,
1241958,
},
["Handy Hook [DND]"] = {
406836,
407114,
408010,
},
["용사의 징표"] = {
406837,
},
["화염의 원시술사 정신 집중"] = {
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
["부정적인 의견"] = {
406847,
410917,
410918,
},
["전장"] = {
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
["열화의 야영지 전역 퀘스트 대화 02"] = {
406853,
},
["열화의 야영지 전역 퀘스트 대화 03"] = {
406855,
},
["[DNT] Smell Choices Active"] = {
406856,
},
["[DNT] Cancel Phase Aura"] = {
406857,
},
["승객 신호 4"] = {
406867,
},
["응급 대응"] = {
406869,
},
["요동치는 질주"] = {
406873,
406874,
406875,
406876,
406903,
},
["[DNT] Sniff - No Targets"] = {
406877,
},
["불타는 존재감"] = {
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
["비취불꽃 협의"] = {
406888,
},
["대자연의 쇄도"] = {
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
["재생의 키틴질"] = {
406907,
},
["[DNT] Rune Effect"] = {
406912,
},
["Event if LQ07 Q03b/04 Both Accepted [DNT]"] = {
406913,
},
["점화!"] = {
406914,
},
["[DNT] Kill Credit: Clue"] = {
406932,
},
["[DNT] Paint Pool Green"] = {
406948,
},
["붉은 도색"] = {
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
["시간의 길"] = {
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
["덧없는 궁극의 힘의 정기 물약 만들기"] = {
406966,
406967,
406968,
},
["[DNT] Coalescing Soul"] = {
406987,
},
["10.1 - Professions - Jewelcrafting - Legendary - Unlearn Crafter Legendary Recipe"] = {
406996,
},
["별불꽃"] = {
407003,
},
["자동화 방어 보주 소환"] = {
407004,
},
["초보자용 양극성 폭탄"] = {
407006,
},
["강력한 강풍"] = {
407009,
},
["금단의 가자미"] = {
407018,
},
["Kill Credit to Tap List [DNT]"] = {
407021,
},
["[DNT] Play Scene - UEP"] = {
407022,
413090,
},
["현란한 불꽃폭풍"] = {
407219,
},
["끈적거리는 타르 폭탄"] = {
407028,
407031,
407032,
407033,
},
["자칼리의 격노"] = {
407030,
},
["와연향 소환"] = {
407034,
},
["공허 은신"] = {
407036,
410200,
},
["현실의 손길"] = {
407037,
411518,
},
["(DNT) Scouting Scope"] = {
407038,
},
["소작의 기도"] = {
407041,
},
["우끼끼 사격"] = {
407045,
},
["[DNT] Summon Smelly Bag"] = {
407052,
414398,
},
["Despawn All Clones, Cancel Aura, Cancel Conversation [DNT]"] = {
407059,
},
["숭엄한 불꽃"] = {
407060,
407061,
},
["재료 들고 있음"] = {
407064,
1276069,
},
["빛의 질주"] = {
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
["용감한 시카르 매장"] = {
407081,
},
["대장장이의 기억"] = {
407082,
},
["농후한 치즈"] = {
407515,
},
["습격 시작 001"] = {
407091,
},
["습격 종료 001"] = {
407094,
},
["(DNT) Carrying Crate"] = {
407103,
},
["[DNT] Summon Rock Worm"] = {
407104,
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
["비룡벼림 방어구"] = {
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
["비룡벼림 병기"] = {
407143,
},
["활기찬 호박털 새끼"] = {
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
["역병 회수"] = {
407159,
},
["몰아치는 어둠"] = {
407160,
410984,
},
["응축되는 완전무결한 용석영"] = {
407161,
},
["습격 시작 002"] = {
407162,
},
["구린내거품 투척"] = {
407163,
407190,
407349,
407352,
407423,
407425,
407435,
407438,
},
["습격 종료 002"] = {
407164,
},
["영감의 질서 보정기"] = {
407170,
},
["10.1 - Professions - Engineering - Legendary - Unlearn Crafter Legendary Recipe"] = {
407171,
},
["[DNT] Ping Wave Controller (Start)"] = {
407172,
},
["수정노래 숲으로 순간이동"] = {
407175,
},
["보석세공인의 기억"] = {
407178,
},
["기계공학자의 기억"] = {
407179,
},
["구린내거품 붙잡기"] = {
407183,
407424,
407436,
},
["이슬잔 던지기"] = {
407184,
},
["Kill Credit Backup [DNT]"] = {
407185,
},
["Kill Credit: Wave Start [DNT]"] = {
407188,
},
["보석세공의 고대 기억"] = {
407194,
},
["기계공학의 고대 기억"] = {
407195,
},
["양초 고정대"] = {
407206,
},
["[DNT] Mushrooms in Box Visual"] = {
407209,
},
["갈퀴발톱의 손아귀"] = {
407211,
407212,
407230,
},
["[DNT] Total Progress"] = {
407224,
},
["[DNT] 1 Current Bounces"] = {
407225,
},
["[DNT] Carrying Black Egg"] = {
407227,
},
["[DNT] Cancel Carrying Black Egg"] = {
407228,
},
["[DNT] Award Credit"] = {
407229,
},
["[DNT] Carrying Obsidian Hatchling"] = {
407231,
},
["[DNT] Cancel Carrying Black Egg + Summon"] = {
407232,
},
["수상한 포자"] = {
407237,
407240,
407241,
},
["[DNT] Bunny Periodic Backup Check"] = {
407238,
},
["[DNT] Client Scene: EEE"] = {
407239,
},
["위상의 호의"] = {
407243,
},
["바나나 소용돌이"] = {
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
["무법항 약간 우호적"] = {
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
["폭주하는 칼날 부채"] = {
407289,
},
["Wrathion Walkaway - Kill Credit"] = {
407291,
},
["Leave Vehicle Ping Summons [DNT]"] = {
407301,
},
["Cosmetic - Void Elemental Spawn [DNT]"] = {
407305,
},
["자랄레크 불빛송이"] = {
407319,
},
["[DNT] Pressure Plate Activated"] = {
407322,
},
["자랄레크 불빛가루"] = {
407326,
},
["[DNT] Push Loot Key"] = {
407342,
409017,
},
["[DNT] Fenris Isle"] = {
407344,
},
["구린내거품 잡기"] = {
407350,
},
["[DNT] 2 Current Bounces"] = {
407353,
},
["아기 용암발톱 짓밟기"] = {
407355,
},
["아기 용암발톱 오라"] = {
407356,
},
["Stasis [DNT]"] = {
407358,
},
["[DNT] Update"] = {
407360,
407727,
418111,
421584,
},
["S2 - Earth Portal 1 - Open"] = {
407361,
},
["S3 - Fire Portal 1 - Open"] = {
407362,
},
["S3 - Fire Portal 2 - Open"] = {
407363,
},
["불규칙적인 잔재"] = {
407364,
},
["S3 - Fire Portal 3 - Open"] = {
407365,
},
["[DNT] Debug Nelth Phase"] = {
407374,
},
["Kill Credit: Shield 1 [DNT]"] = {
407375,
},
["보락시안 대화"] = {
407376,
407384,
407386,
407387,
},
["Kill Credit: Shield 2 [DNT]"] = {
407377,
},
["폭풍 유람"] = {
407378,
},
["순찰자 소환"] = {
407380,
407383,
},
["화연 유람"] = {
407381,
},
["코쉬하그 마무리"] = {
407382,
},
["대지 유람"] = {
407385,
},
["퀘스트 아이템 파괴: 영예 11 (금지된 해안)"] = {
407388,
},
["Cataloger's Camera [DNT]"] = {
407392,
},
["[DNT] Kite Piece Invis"] = {
407394,
},
["[DNT]Trigger Cinnam to Walk"] = {
407397,
},
["[DNT] Slow 60%"] = {
407403,
},
["[DNT] 3 Current Bounces"] = {
407427,
},
["[DNT] 4 Current Bounces"] = {
407439,
},
["Left [DNT]"] = {
407443,
},
["Center [DNT]"] = {
407444,
},
["Right [DNT]"] = {
407445,
},
["Honeypelt Hold Out Bait - Cosmetic"] = {
407447,
},
["Remove Visual [DNT]"] = {
407449,
},
["냄새가 지독한 미끼 획득"] = {
407451,
},
["[DNT] Award Credit 2"] = {
407454,
},
["[DNT] Ping Emberthal 5"] = {
407456,
},
["Q07a - Relic Name Override"] = {
407458,
},
["Q07a - Relic 1 - Kill Credit"] = {
407459,
},
["Q07a - Relic 2 - Kill Credit"] = {
407460,
},
["Q07a - Relic 3 - Kill Credit"] = {
407461,
},
["물 다루기 억제 [미사용]"] = {
407462,
},
["(DNT) Breadcrumb Blocker"] = {
407463,
},
["Titan Vault Personal Phase 2"] = {
407473,
},
["Despawn Personal Phase 2"] = {
407474,
},
["유용한 종유석 [미사용]"] = {
407481,
},
["[내부 주문 설명] 서서히 어두워짐 및 함몰지로 순간이동"] = {
407482,
},
["폭발 배낭"] = {
407483,
407695,
},
["활기찬 호박털 새끼: 대상 선택기 [미사용]"] = {
407484,
},
["불쾌한 맹공 [미사용]"] = {
407485,
},
["[DNT] Unlock"] = {
407489,
410846,
463756,
},
["새끼의 공세"] = {
407490,
},
["[DNT] Lock Chest"] = {
407494,
},
["[DNT] Complete Tutorial"] = {
407495,
},
["[DNT] Periodic Say Random"] = {
407498,
},
["쓰러진 시카르 매장"] = {
407500,
},
["표본 내려놓기"] = {
407505,
407511,
411196,
411199,
},
["Disruption [DNT]"] = {
407506,
},
["특이한 광석 표본 운반 중"] = {
407510,
411213,
411214,
},
["Complete and Reset [DNT]"] = {
407513,
},
["부품 내려놓기"] = {
407518,
407520,
407525,
407526,
411185,
411190,
411192,
411193,
},
["티탄 부품 운반 중"] = {
407519,
411176,
},
["불꽃소환사의 집중 장치"] = {
407524,
407536,
},
["활공기 전개"] = {
407527,
},
["Q05 - Finish Scenario - Kill Credit"] = {
407532,
},
["Party's Over [ DNT]"] = {
407533,
},
["시나리오 전환 - 2 - RTC"] = {
407534,
},
["Q05 - End Scenario RTC"] = {
407538,
},
["[DNT] Mushrooms in Box Visual 1"] = {
407541,
},
["[DNT] Mushrooms in Box Visual 2"] = {
407557,
},
["[DNT] Mushrooms in Box Visual 3"] = {
407558,
},
["[DNT] Mushrooms in Box Visual 4"] = {
407559,
},
["[DNT] Mushrooms in Box Visual 5"] = {
407560,
},
["[DNT] Mushrooms in Box Visual 6"] = {
407561,
},
["강화된 경쟁 의식"] = {
407563,
407567,
},
["[DNT] Mushrooms in Box Visual 7"] = {
407565,
},
["[DNT] Fenris Keep"] = {
407574,
},
["Local to 0 [DNT]"] = {
407578,
},
["움츠린 불꽃"] = {
407589,
},
["[DNT]Scent Trail 1 Area Fill"] = {
407598,
},
["용암벼림 골조"] = {
407600,
},
["Finish Niffen Cave Dive Tutorial [DNT]"] = {
407603,
},
["Pressure Plate Niffen Cave Dive Tutorial Kill Credit [DNT]"] = {
407604,
},
["어둠의 합일"] = {
407605,
},
["악성 전이"] = {
413454,
413468,
415108,
415121,
415139,
},
["자유로운 비행"] = {
407638,
},
["[DNT] Drummer Cosmetic Aura"] = {
407639,
},
["자룬의 분노"] = {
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
["꺼뜨리기"] = {
407658,
414140,
},
["포자 번식"] = {
407659,
},
["[DNT] Myrrit Vehicle Test"] = {
407660,
},
["Phase 1 Detector"] = {
407661,
},
["물 속의 죽음"] = {
407663,
407710,
407712,
407721,
},
["Phase 2 Detector"] = {
407664,
},
["Ping Bunny"] = {
407668,
429526,
},
["Earth Circle [DNT]"] = {
407671,
},
["Fire Circle [DNT]"] = {
407672,
},
["[DNT] Maintain Placed Myrrit"] = {
407674,
},
["[DNT] Sniff Highlight"] = {
407683,
},
["[DNT] Cancel Sniff Highlight"] = {
407685,
},
["Wave 1 Complete [DNT]"] = {
407686,
},
["(DNT) Player's a Friendly"] = {
407687,
},
["(DNT) Cosmetic Ready2H"] = {
407688,
},
["Wave 2 Complete [DNT]"] = {
407689,
},
["Wave 3 Complete [DNT]"] = {
407690,
},
["Wave 4 Complete [DNT]"] = {
407691,
},
["Channeling Fire [DNT]"] = {
407694,
},
["Channeling Earth [DNT]"] = {
407696,
},
["일부 소환"] = {
407702,
},
["화성암 가죽"] = {
407704,
407768,
407770,
},
["아베루스의 보호막"] = {
407707,
},
["[DNT]Aurantia Guardian Summon"] = {
407709,
},
["[DNT]Aurantia Guardian Maintain Aura"] = {
407711,
},
["기둥 조각 운반"] = {
407723,
408200,
408289,
},
["Earth Incomplete [DNT]"] = {
407724,
},
["Fire Incomplete [DNT]"] = {
407725,
},
["[DNT]Aurantia Pre Guardian Conversation"] = {
407726,
},
["분리된 어둠"] = {
407842,
},
["기둥 조각 낙하"] = {
407729,
408292,
},
["제단 바위 낙하"] = {
407730,
408189,
},
["자라딘 우두머리 선택"] = {
407732,
},
["냄새의 시야"] = {
407740,
415024,
},
["[DNT] Flag Niffen Cave Account Tracking"] = {
407744,
},
["talk to olaf credit [ DNT]"] = {
407746,
},
["Wave End Generate Event [DNT]"] = {
407748,
},
["수정 핥기"] = {
407749,
},
["바칸을 선택하여 기력 충전"] = {
407752,
},
["[DNT] Start rando convo"] = {
407753,
},
["골나를 선택하여 기력 충전"] = {
407759,
},
["Baleog Found credit [ DNT]"] = {
407761,
},
["Baleog Poked credit [DNT]"] = {
407762,
},
["함몰지의 격노"] = {
407763,
},
["Feeding [DNT]"] = {
407764,
},
["Shadowflame RP bolt dummy aura [DNT]"] = {
407766,
413600,
},
["Finish [DNT]"] = {
407769,
},
["(미사용) 쇠뇌 A 발사"] = {
407781,
},
["피락 웃음 머리"] = {
407785,
},
["주문 장벽"] = {
407789,
},
["어둠 분리"] = {
407790,
407793,
},
["타오르는 격분"] = {
407795,
407879,
411843,
},
["(미사용) 쇠뇌 B 발사"] = {
407807,
},
["(미사용) 쇠뇌 C 발사"] = {
407809,
},
["(미사용) 쇠뇌 D 발사"] = {
407810,
},
["알렉스트라자의 제자"] = {
407814,
},
["이상 없음 신호 보내기"] = {
407827,
},
["Q06a - Spot 1 All Clear"] = {
407828,
},
["Q06a - Spot 2 All Clear"] = {
407829,
},
["Q06a - Spot 1 - Mob Ping"] = {
407833,
},
["Q06a - Spot 2 - Mob Ping"] = {
407834,
},
["(DNT) Start Conversation (Ebyssian Start)"] = {
407843,
},
["Wake up! [ DNT]"] = {
407844,
},
["재헌정"] = {
407846,
},
["[DNT] Instant Cooldowns"] = {
407849,
},
["영감!"] = {
407850,
427578,
1264976,
},
["Channel: Carry Beastling [DNT]"] = {
407859,
},
["미래 계획"] = {
407866,
420358,
},
["암흑불길에 물듦"] = {
407867,
},
["시대착오"] = {
407869,
},
["Picture Taken [ DNT]"] = {
407872,
},
["talk to Eric credit [ DNT]"] = {
407875,
},
["침식 가속"] = {
407876,
411932,
},
["Eric Found credit [ DNT]"] = {
407877,
},
["Tracker Aura [DNT]"] = {
407882,
},
["Success Ping + KC [DNT]"] = {
407883,
},
["Sound [DNT]"] = {
407885,
407889,
407934,
},
["에릭의 카메라"] = {
407887,
},
["드로그바 바위"] = {
407896,
},
["[DNT]Effie Clues Kill Credit"] = {
407898,
},
["드로그바 돌멩이"] = {
407904,
407907,
},
["[DEP]"] = {
407905,
},
["배송 완료!"] = {
407908,
407910,
},
["[DNT]Cancel Aurantia Guardian"] = {
407909,
},
["드로그바의 힘"] = {
407913,
407914,
},
["코볼트 혼돈"] = {
407916,
},
["칠흑의 파괴"] = {
408270,
408420,
},
["Whelpling Shadowflame Crest Fragment Acquisition Kill Credit [DNT]"] = {
407922,
},
["[DNT] Kiln Tempering"] = {
407928,
},
["아누나"] = {
414181,
},
["(DNT) Kill Credit - Dragon Nests Cage Opened"] = {
407941,
},
["암흑불길 로켓"] = {
408011,
},
["물약 막대"] = {
407970,
407971,
},
["열화된 재료"] = {
407974,
},
["[DNT] Key in Mouth Visual"] = {
407976,
},
["괴로워하는 크롤러스크"] = {
407987,
},
["괴로워하는 분진나방"] = {
407997,
},
["괴로워하는 혈암날개"] = {
407998,
},
["Statue Check [DNT]"] = {
407999,
},
["오염된 조각"] = {
408000,
},
["오염된 자갈"] = {
408001,
},
["땅의 구심점"] = {
408002,
},
["가속 전환"] = {
408004,
},
["Burning Eyes [DNT]"] = {
408012,
},
["Burning Breath [DNT]"] = {
408016,
},
["[DNT]Final Aurantia Move Spell"] = {
408033,
},
["[DNT] Talking Head Conversation Step 2b"] = {
408037,
},
["[DNT] Talking Head Conversation Step 11"] = {
408040,
},
["암흑의 허리 죔쇠띠"] = {
409669,
409671,
409672,
},
["[DNT] Talking Head Conversation Step 13"] = {
408041,
},
["쇠약의 어둠"] = {
408042,
},
["최근 착유당함"] = {
408045,
},
["Q07b - Bait Placed"] = {
408053,
},
["냄새가 지독한 미끼 놓기"] = {
408056,
},
["Q07b - Boss' Credit Catch Up"] = {
408057,
},
["Fixate [DNT]"] = {
408058,
},
["[DNT] Complete Treasure Mouse 1"] = {
408059,
},
["일하는 자라딘"] = {
408060,
408159,
408178,
408179,
},
["[DNT] Update Interactions"] = {
421238,
421270,
421500,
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
["[DNT] Complete Treasure Mouse 2"] = {
408065,
},
["[DNT] Complete Treasure Mouse 3"] = {
408068,
},
["[DNT] Complete Treasure Mouse 4"] = {
408069,
},
["[DNT] Burrow Highlight"] = {
408074,
},
["[DNT] Cancel Burrow Highlight"] = {
408075,
},
["[DNT] Place Highlight"] = {
408077,
},
["[DNT] Cancel Place Highlight"] = {
408078,
},
["Burner Interact Blocked [DNT]"] = {
408082,
},
["보관함 열쇠 획득"] = {
408086,
},
["쇠약의 진언"] = {
408087,
},
["쇠약의 세례"] = {
408090,
},
["[DNT] Apply Area Trigger"] = {
408098,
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
["의식 시작 시험용"] = {
408099,
},
["구르기 오라"] = {
408101,
},
["아베루스 입구 RP 대화 장면 7"] = {
408111,
},
["아베루스 입구 RP 대화 장면 8"] = {
408112,
},
["아베루스 입구 RP 대화 장면 9"] = {
408113,
},
["[DNT] Inside Bubble Limiter"] = {
408114,
},
["Play Incense Music [DNT]"] = {
408115,
},
["아베루스 입구 RP 대화 장면 10"] = {
408116,
},
["혼돈의 정의"] = {
408123,
},
["Cancel Fixate [DNT]"] = {
408125,
},
["혼돈의 비전"] = {
408126,
},
["혼돈의 용의 분노"] = {
408127,
},
["혼돈의 격노"] = {
408128,
},
["파열된 장막"] = {
410822,
},
["[DNT]Aura for POI Blob Condition A Bitter Pill to Swallow"] = {
408137,
},
["[DNT]Cancel Dead Swallow Aura"] = {
408138,
},
["획득량 표시"] = {
408143,
},
["[DNT] Crystal Visual"] = {
408145,
466156,
},
["[DNT] Revert Tutorial status"] = {
408148,
},
["아베루스 입구 RP 대화 장면 11"] = {
408152,
},
["아베루스 입구 RP 대화 장면 13"] = {
408154,
},
["07b - final credit"] = {
408155,
408156,
},
["아베루스 입구 RP 대화 장면 14"] = {
408162,
},
["아베루스 입구 RP 대화 장면 15"] = {
408164,
},
["아베루스 입구 RP 대화 장면 16"] = {
408166,
},
["[DNT] Snail Mount Speed 100"] = {
408168,
},
["아베루스 입구 RP 대화 장면 17"] = {
408170,
},
["흔들리는 존재감"] = {
408172,
},
["[DNT] Fight Credit"] = {
408175,
},
["[DNT] Cataloging Run Starting Point"] = {
408176,
},
["유황 거품"] = {
408180,
},
["Q06a - Stop Spot 3 Conversation"] = {
408181,
},
["융합 분출"] = {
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
["흐트러진 자갈"] = {
408187,
},
["견고한 돌 운반 중"] = {
408188,
408192,
408300,
408301,
},
["분노한 정령"] = {
408195,
408196,
408197,
},
["제단 복구"] = {
408198,
},
["Ping Clones [DNT]"] = {
408199,
},
["아베루스 입구 RP 대화 장면 18"] = {
408205,
},
["아베루스 입구 RP 대화 장면 19"] = {
408206,
},
["아베루스 입구 RP 대화 장면 20"] = {
408207,
},
["아베루스 입구 RP 대화 장면 21"] = {
408208,
},
["아베루스 입구 RP 대화 장면 22"] = {
408209,
},
["아베루스 입구 RP 대화 장면 23"] = {
408210,
},
["아베루스 입구 RP 대화 장면 25"] = {
408211,
},
["아베루스 입구 RP 대화 장면 26"] = {
408212,
},
["아베루스 입구 RP 대화 장면 27"] = {
408213,
},
["아베루스 입구 RP 대화 장면 28"] = {
408214,
},
["지속 피해 효과 제거"] = {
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
["지배하는 악마"] = {
408256,
},
["살베런"] = {
411721,
411722,
},
["지배하는 정기"] = {
408259,
},
["지배하는 기술"] = {
408260,
},
["지배하는 야수"] = {
408262,
},
["정수 파괴"] = {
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
["[DNT] Spawn Cosmetic Aura"] = {
408293,
439188,
},
["젓는 중..."] = {
408294,
},
["Burning Ice Water Visual"] = {
408315,
},
["포자 주입 전투용 붕대"] = {
408316,
},
["진동하는 포자망토"] = {
410233,
},
["[DNT] Yellow Crystal Visual"] = {
408320,
},
["신성한 시간의 길"] = {
408321,
},
["[DNT] Send Yellow Crystal"] = {
408322,
},
["암흑의 충격 버클러"] = {
410227,
},
["취침 되돌리기"] = {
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
["포식자의 그림자"] = {
408340,
},
["구르기 가능 오라"] = {
408346,
},
["[DNT] Marron sent home"] = {
408357,
},
["[DNT] Web Attachment"] = {
408366,
},
["냄새 변장 지연"] = {
408374,
},
["파멸의 사자"] = {
408377,
},
["화염 부채꼴 범위 선시각효과"] = {
408378,
},
["의식 지점"] = {
408380,
1279351,
},
["수정으로 뒤덮임"] = {
408381,
},
["의식 투사체"] = {
408382,
},
["정기의 무기"] = {
408390,
},
["시간이동 차원문"] = {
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
["잿불석 놓기"] = {
408410,
},
["가속화된 회복"] = {
408416,
},
["사당 복원"] = {
408417,
},
["Alert Security [DNT]"] = {
408418,
},
["반짝이 구름"] = {
408445,
408463,
},
["이스카라 치유의 토템"] = {
408450,
},
["대상 표시기"] = {
408452,
},
["[DNT] Glimmerfish Trigger Area"] = {
408465,
412007,
412008,
},
["드러난 포식자"] = {
408468,
411344,
},
["[DNT] Summon Yak Hide Stitcher"] = {
408489,
},
["Jump Forward [DNT]"] = {
408497,
},
["멀로옳 회전베기옳"] = {
408499,
408502,
},
["[DNT] Summon Grummle Tanner"] = {
408500,
},
["후발선지"] = {
408503,
},
["골드마인의 토템"] = {
408512,
465080,
465101,
465182,
},
["[DNT] Water Float"] = {
408520,
},
["불굴의 수호자"] = {
408522,
},
["Patroclosa Ending Ping [DNT]"] = {
408529,
},
["[DNT]General Trigger Periodic"] = {
408545,
},
["끈질긴 번성"] = {
408546,
},
["반짝이는 파편"] = {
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
["고기 운반"] = {
408563,
},
["[DNT]Stun"] = {
408566,
},
["[DNT] Add Vehicle"] = {
408569,
},
["만발하는 주입"] = {
408571,
429433,
429438,
429474,
},
["한여름 축제 화톳불"] = {
408573,
},
["구명환"] = {
408580,
408814,
413395,
},
["도전 점수"] = {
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
["미명의 구"] = {
408984,
},
["불안정한 수정 조각"] = {
409002,
409003,
},
["[DNT] Spawn Booterang"] = {
408610,
},
["도전 참가자"] = {
408615,
},
["10.1 Underground - Campaign - Ch 6 - Sabellian Seated COSMETIC (SMART)"] = {
408617,
},
["[DNT] Spawn Credit Trigger"] = {
408618,
411999,
},
["작열하는 포효"] = {
408620,
},
["조각난 수정가시 깃"] = {
408903,
},
["생명의 바람"] = {
408626,
},
["Water Nova [DNT]"] = {
408628,
},
["[DNT] Whelp Dash"] = {
408629,
408759,
},
["비룡벼림 용암 부적"] = {
409096,
},
["에메랄드 구속구"] = {
408632,
},
["저수지로 돌아가기"] = {
408634,
},
["급가속 가능 오라"] = {
408642,
},
["(DNT) Stun, No Casting, No Fall Dmg"] = {
408646,
1312169,
},
["바위 원판 들기"] = {
408656,
},
["Q06a - Spot 3 - Despawn Clones"] = {
408657,
},
["급선회 가능 오라"] = {
408658,
},
["Ride Aura Seat 1 - For Wrathion"] = {
408662,
},
["사르는 잿불"] = {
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
["강철 수호"] = {
408676,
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
["브룰 발구르기"] = {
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
["종이 수집"] = {
408735,
},
["끓어오르는 격노"] = {
408737,
408757,
},
["여기서 도약을?"] = {
408739,
408741,
},
["모순"] = {
408742,
413564,
414916,
},
["고고학자 조수"] = {
408745,
415914,
417676,
422161,
422694,
},
["Update Phases / Zone Auras - Nearby Units"] = {
408748,
},
["아오옳의 외침"] = {
408749,
},
["끓어오르는 잠재력"] = {
408754,
},
["붉은 질주"] = {
408760,
},
["루비 탈진"] = {
408761,
},
["영감의 섬광"] = {
408770,
408773,
},
["동굴 전갈"] = {
408771,
408803,
408810,
},
["점화 질주"] = {
408775,
},
["관찰 중단"] = {
408780,
},
["Q09/Q10 - Exit Clones - Event"] = {
408781,
},
["Scareloc Viz Aura [DNT]"] = {
408792,
},
["달팽이 간식"] = {
408794,
},
["[DNT] Sarkareth's Oathbinder"] = {
408796,
},
["달팽이 우적우적!"] = {
408797,
415048,
},
["[DNT] Channel to Totem"] = {
408812,
},
["Tunneling Rockborer [DNT]"] = {
408823,
408826,
},
["인력거 타기"] = {
408827,
},
["[DNT] Near Spores"] = {
408829,
},
["땅굴 충돌"] = {
408830,
},
["[DNT] Summon Glowspore"] = {
408837,
},
["미스티의 마나 안개"] = {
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
["균류 분진"] = {
408847,
408848,
},
["신호 제어기 사용하지 마시오"] = {
408849,
},
["Create Artifact Loot [DNT]"] = {
408852,
433090,
433091,
},
["절대적인 신의"] = {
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
["수집소"] = {
408867,
408868,
408943,
},
["검사 중..."] = {
408869,
},
["Voraxian Ping (DNT)"] = {
408870,
},
["[DNT] Aberrus - Sound Reducer - Sconce/Tank Volume Reduction"] = {
408871,
},
["자극제 촉진"] = {
408872,
},
["자랄레크 동굴 전역 퀘스트"] = {
408876,
},
["조직 표본"] = {
408886,
},
["[DNT] Drums Visual"] = {
408902,
},
["[DNT] Cast Summon Drums"] = {
408905,
},
["그림자 씨의 역마차 타기"] = {
408907,
409565,
},
["[DNT] Hold Potion"] = {
408908,
},
["[DNT] Excavation All Cooldown"] = {
408909,
},
["장로 용암 미끼"] = {
408912,
},
["[DNT] Spore Loc Found"] = {
408914,
},
["야성의 가죽 북 연주"] = {
408918,
},
["[DNT] Power Stack Test + Credit Tracker"] = {
408922,
},
["쌍둥이 불길"] = {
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
["가람의 침착한 날렵함"] = {
408938,
},
["[DNT] Reverse Cast Ride Seat 1 - Sabellian"] = {
408941,
},
["검사 완료"] = {
408942,
},
["정화의 숨결"] = {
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
["구음 진정시키기"] = {
408958,
},
["양초 획득"] = {
408963,
408965,
425110,
428568,
},
["파닐리의 아름다운 영감"] = {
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
["미명의 조화"] = {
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
["지진 토출"] = {
409019,
},
["Rambling with Rupert - WQ [DNT]"] = {
409020,
409021,
},
["루퍼트와의 잡담 재개"] = {
409023,
409079,
409080,
409081,
},
["니펜 출현"] = {
409029,
},
["니펜 잠복"] = {
409031,
},
["[DNT]Worldstate checker"] = {
409033,
},
["위험의 냄새"] = {
409035,
},
["변위의 화살"] = {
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
["래시온 구출"] = {
409049,
},
["Q06a - Rescue Wrathion"] = {
409050,
},
["[DNT] Pick Up Object"] = {
409053,
409055,
409061,
409118,
409695,
411998,
},
["치유의 물약"] = {
409065,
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
["가마지기의 따뜻한 감사"] = {
409087,
},
["Q06a - Skip Ending RP"] = {
409088,
},
["특화: 빛의 손길"] = {
409089,
},
["소실 + 등장 (취소할 때까지)"] = {
409090,
461977,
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
["타오르는 양초"] = {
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
["로스마르의 위엄 깃든 아량"] = {
409136,
},
["Q06a - Player Opening Invis"] = {
409137,
},
["폭주하는 전염병"] = {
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
},
["부끄럼쟁이 간식"] = {
409167,
409176,
409181,
},
["까칠이 간식"] = {
409168,
409203,
409204,
},
["Niffen Diggin' Mits [DNT]"] = {
409169,
},
["브룰리 간식"] = {
409171,
409200,
409201,
},
["로기 간식"] = {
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
["정기 과출력"] = {
409190,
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
["달팽이 신호"] = {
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
["고대 기억 부여"] = {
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
["복원된 건틀릿 골격"] = {
409224,
},
["Ch04 - Everyone Go [DNT]"] = {
409225,
},
["Cosmetic - Defender Spawn [DNT]"] = {
409227,
},
["살라자르의 인도 - 보주"] = {
409229,
},
["퀘스트 설정"] = {
409236,
1234872,
},
["[DNT] Near Deephollow Lake"] = {
409237,
},
["머리 회수"] = {
409244,
414972,
414980,
414981,
},
["머리 내려놓기"] = {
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
["용암발톱 미끼"] = {
409257,
409296,
},
["개인 감지 지역 트리거 [미사용]"] = {
409262,
},
["구슬 회수"] = {
409264,
},
["위기의 연구원들"] = {
409284,
},
["Spray Tutorial [DNT]"] = {
409289,
},
["[DNT] Cursed"] = {
409290,
},
["활력 재충전"] = {
409295,
409302,
},
["아베루스 입구 RP 대화 장면 12"] = {
409300,
},
["구슬 내려놓기"] = {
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
["관찰 모드"] = {
409319,
},
["팔 내려놓기"] = {
409321,
},
["팔 회수"] = {
409322,
},
["Arm Respawn Trigger[DNT]"] = {
409323,
},
["[DNT] Call Climbers Center"] = {
409325,
},
["[미사용] 냄새나는 위치 아그룰 파기"] = {
409327,
},
["신성 주입"] = {
409342,
409343,
409681,
410680,
},
["Scareloc Spawn Viz [DNT]"] = {
409345,
},
["심연약탈자의 끈기"] = {
409347,
},
["위치 초기화"] = {
409350,
},
["조석수"] = {
462424,
},
["[미사용] 윙윙거리는 보주 충전"] = {
409357,
},
["In the Attunement Location [DNT]"] = {
409360,
},
["10.1.5 Warlock Expansion - Darkmoon Faire Teleport [DNT]"] = {
409366,
},
["복구됨"] = {
409369,
423447,
},
["운동 준비 완료"] = {
409370,
},
["외곽선 확인"] = {
409371,
409586,
409588,
},
["대지 분열"] = {
409415,
},
["어둠과 불길"] = {
409385,
},
["역도"] = {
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
["바위 사탕 광란!"] = {
409410,
},
["Searching Through Myrrit Treasure (DNT)"] = {
409419,
409421,
409426,
},
["보물 탐색"] = {
409420,
409422,
409427,
},
["Searching Through Bag - Crystal Drop (DNT)"] = {
409425,
},
["고요한 별"] = {
409600,
410762,
},
["목소리의 부름"] = {
409442,
},
["고요한 별의 목소리"] = {
409443,
411780,
},
["Inside Tank [DNT]"] = {
409446,
},
["상상을 초월하는 힘"] = {
409447,
},
["저 너머의 찬탈자"] = {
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
["DNT - Loamm Niffen - Rank 19 Unlock Quest"] = {
409466,
},
["비룡 투구"] = {
409471,
},
["피락의 격노"] = {
409486,
409498,
410090,
410091,
410092,
},
["격려의 진언"] = {
409479,
},
["독날"] = {
409587,
},
["Convo [DNT]"] = {
447147,
447163,
},
["가져오는 중..."] = {
409487,
409516,
409517,
417278,
419129,
427545,
428174,
428228,
428235,
428237,
},
["Cosmetic - Sleep Zzz - Very Small Zs - Snail"] = {
409491,
},
["공허 소실"] = {
409496,
409505,
1234079,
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
["양초 놓기"] = {
409509,
409548,
1289934,
},
["붕붕이 타기"] = {
409511,
409795,
},
["성물 보관소 접근 권한"] = {
409513,
},
["[DNT]Incense Herbs Aura"] = {
409514,
},
["허수아옳 부품 운반 중"] = {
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
["반짝이는 비늘 북"] = {
409555,
},
["분쇄의 맹공"] = {
409558,
414075,
},
["Boulder Visual"] = {
409577,
},
["자물쇠 취소 미리 불러오기"] = {
409591,
},
["화염 원소 광선"] = {
409594,
410331,
410339,
410343,
},
["바스러지는 표면"] = {
409595,
409596,
},
["영혼 해체"] = {
409604,
409606,
},
["순간이동: 아즈메로스"] = {
409609,
},
["순간이동: 티르홀드 저수지"] = {
409610,
},
["반투스 룬: 넬타리온의 메아리"] = {
409617,
409618,
411490,
411491,
411536,
411537,
},
["반투스 룬: 지옥벼림 카자라"] = {
409619,
409620,
411469,
411470,
411471,
411507,
411513,
},
["반투스 룬: 암흑불길 정령"] = {
409621,
409622,
411476,
411477,
411514,
411515,
},
["반투스 룬: 잊힌 실험체"] = {
409623,
409624,
411478,
411479,
411516,
411517,
},
["반투스 룬: 자칼리의 침공"] = {
409625,
409626,
411480,
411481,
411523,
411526,
},
["반투스 룬: 라소크"] = {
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
["반투스 룬: 경계하는 청지기 지스카른"] = {
409637,
409638,
411486,
411487,
411530,
411532,
},
["반투스 룬: 마그모락스"] = {
409639,
409640,
411488,
411489,
411534,
411535,
},
["반투스 룬: 비늘사령관 사카레스"] = {
409641,
409644,
411492,
411493,
411538,
411539,
},
["원정대 보상"] = {
409646,
},
["양조 중입니다..."] = {
409650,
},
["아이템 추적기 조율"] = {
409653,
},
["아이템 찌르개 조율"] = {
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
["탐지 모드"] = {
409668,
431142,
},
["검은용의 포효"] = {
409670,
409673,
409674,
},
["어둠 빙결"] = {
409685,
},
["그림자의 정수"] = {
409688,
},
["암흑 마법부여"] = {
409690,
},
["침착한 전술가"] = {
409729,
},
["타오르는 권능"] = {
409696,
},
["[DNT]Incense Crystals"] = {
409700,
},
["[DNT]Incense Crystals Aura"] = {
409702,
},
["공포화염 숨결"] = {
409704,
},
["위협 신호"] = {
409705,
433867,
433893,
1287216,
},
["던지기!"] = {
409707,
450953,
450954,
},
["Fire Cast [DNT]"] = {
409709,
},
["위기의 연구원들 4단계 주간 보상 추적기"] = {
409710,
},
["Earth Cast [DNT]"] = {
409712,
},
["위기의 연구원들 3단계 주간 보상 추적기"] = {
409714,
},
["위기의 연구원들 2단계 주간 보상 추적기"] = {
409715,
},
["위기의 연구원들 1단계 주간 보상 추적기"] = {
409716,
},
["Q09 - End Drogboxer Sparring"] = {
409717,
},
["[DNT] Spell Fizzle"] = {
409718,
},
["[DNT] Enchant Hat"] = {
409720,
},
["자유의 주문"] = {
409721,
},
["가루장수의 주문 안전장치"] = {
409723,
},
["교묘한 심연약탈자 소환"] = {
409726,
},
["교묘한 돌발톱 소환"] = {
409727,
},
["교묘한 수정비늘 돌절단자 소환"] = {
409728,
},
["교묘한 살무사 소환"] = {
409730,
409740,
},
["[DNT] Defender Aura"] = {
409732,
},
["교묘한 용암송곳니 소환"] = {
409733,
},
["교묘한 용암 코브라 소환"] = {
409734,
},
["엠버탈 수호병"] = {
412541,
},
["교묘한 심연걸이 소환"] = {
409736,
},
["교묘한 거대 심연걸이 소환"] = {
409739,
},
["교묘한 혈암송곳니 소환"] = {
409741,
},
["교묘한 유황걸이 소환"] = {
409742,
},
["교묘한 거대 유황걸이 소환"] = {
409743,
},
["광폭한 공격"] = {
409756,
},
["자동귀환 콥터 타기"] = {
409764,
409770,
},
["병약"] = {
458036,
},
["[DNT] Agrul Dig"] = {
409767,
},
["[DNT] Wearing Glasses"] = {
409771,
},
["빙하 단련"] = {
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
["화산의 힘"] = {
409833,
},
["악동의 본능"] = {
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
["[DNT] Smell-o-vision"] = {
409886,
},
["[DNT] Teleport for Vault failsafe 2"] = {
409887,
},
["스크리도르사의 창의적 구린내"] = {
409888,
},
["플레이어"] = {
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
["생물 포획기"] = {
409912,
409926,
434664,
},
["마법 붕대 도구 - 응급치료"] = {
409915,
},
["기절의 공격"] = {
409921,
},
["차원의 구멍"] = {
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
["화염의 분노"] = {
409964,
},
["[DNT] Neltharion Stats"] = {
409970,
},
["탈구룹으로 가기"] = {
409982,
409985,
409986,
413838,
},
["상징적인 승리"] = {
409987,
457062,
457167,
},
["플레이어 포기"] = {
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
["스크리빌의 환상적인 역마살"] = {
410017,
},
["원시 균열"] = {
410018,
},
["자연의 기민함"] = {
410022,
},
["암영의 주문"] = {
410024,
411708,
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
["암흑불길 마력"] = {
410073,
},
["영혼송곳니 활력"] = {
410082,
},
["진공의 불화"] = {
410088,
},
["드로그바 마시기"] = {
410128,
},
["톰"] = {
410130,
},
["잔 투척"] = {
410133,
},
["피어리의 타오르는 스튜"] = {
410135,
},
["압도적 우세"] = {
410138,
411639,
411703,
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
["암흑불길 영혼"] = {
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
["타오르는 의식"] = {
411205,
},
["붕괴 임박"] = {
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
["동굴 탈출"] = {
410184,
},
["Eject Player [DNT]"] = {
410185,
},
["특이한 중산모"] = {
410186,
410192,
},
["[DNT] Oathbinder"] = {
410197,
},
["얼음 원소 광선"] = {
410198,
410337,
410340,
410341,
},
["대지 원소 광선"] = {
410203,
410329,
410330,
410336,
},
["바람 원소 광선"] = {
410204,
410335,
410338,
410342,
},
["글리머로그 공동 사용권"] = {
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
["미리트의 땅파기 친구"] = {
410214,
},
["Burrow with Player [DNT]"] = {
410215,
},
["대지의 끈기"] = {
410218,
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
["지옥강철 충격 버클러"] = {
410229,
455213,
},
["폰조의 크림"] = {
410242,
410281,
},
["광휘의 방벽"] = {
410249,
},
["위험천만한 운명"] = {
410253,
},
["군주"] = {
410260,
1281364,
1281365,
},
["고통의 원기 회복"] = {
468484,
},
["[DNT] Spellvis for Spectral State"] = {
410268,
},
["엉겨 붙는 공허"] = {
410270,
1257597,
1257599,
1257602,
1257604,
},
["드로그바 도우미 소환"] = {
410273,
410274,
410282,
410283,
},
["살점 덩어리"] = {
410279,
410286,
1257616,
1257720,
},
["킁킁쥐"] = {
410280,
},
["뿔을 잡아라"] = {
410284,
},
["뜯어내기"] = {
410285,
410287,
},
["똑딱이는 발톱"] = {
465735,
},
["제작"] = {
445276,
},
["알파 정신 집중"] = {
410300,
410826,
},
["피로 벼려낸 방어구"] = {
410301,
410305,
},
["수정 화물"] = {
410306,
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
["주문 수호자"] = {
410320,
},
["끈적이는 반짝비늘 덩어리"] = {
410323,
},
["끈적이는 반짝비늘"] = {
410324,
},
["아기 멀록 운반 중"] = {
410325,
410378,
410384,
410744,
410796,
},
["[DNT] Personal Aura B"] = {
410326,
},
["시간의 길 가속"] = {
414600,
},
["아기 멀록 던지기"] = {
410328,
410381,
410387,
410746,
410794,
410797,
410799,
},
["극심한 군침"] = {
410333,
},
["득근"] = {
410345,
},
["불타는 곤봉"] = {
410351,
410353,
},
["시간 증폭"] = {
413924,
},
["폭주하는 조율"] = {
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
["훌쩍훌쩍"] = {
410374,
},
["Scale Block Self Ping [DNT]"] = {
410419,
},
["Remove 1 Stack: Progress + Reaction (Ping Clones+Summon) [DNT]"] = {
410420,
},
["휴식 지역"] = {
410499,
},
["Despawn All Personal Phases [DNT]"] = {
410505,
},
["재앙적인 격돌"] = {
410506,
410516,
410535,
410540,
},
["냉혹한 고문"] = {
410511,
},
["In Personal Phase (Waiting for Clean Up) [DNT]"] = {
410512,
},
["[DNT] Time Traps Stalker - Manage Despawn Aura"] = {
410514,
},
["화염 마법봉"] = {
410519,
},
["기개"] = {
410531,
410532,
410964,
},
["떨어지는 잿불"] = {
410537,
410538,
421329,
},
["카자라 도입부"] = {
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
["정수의 그릇"] = {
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
["염기성 증기 표지"] = {
410612,
},
["산성 증기 표지"] = {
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
["갈라크론드의 정수"] = {
410622,
410624,
},
["[DNT] P2 Energy Color"] = {
410623,
},
["용 조련술 주문을 행동 단축바로 옮기기"] = {
410637,
},
["광휘의 섭리"] = {
410638,
},
["Send prompt success [DNT]"] = {
410645,
},
["Send wrong prompt [DNT]"] = {
410646,
},
["반짝이가 너무 많아!"] = {
410652,
},
["[DNT] P1 Energy Controller"] = {
410663,
},
["[DNT] P3 Energy Controller"] = {
410666,
},
["우편 도착!"] = {
410669,
},
["Maintain Aura: Newsy [DNT]"] = {
410670,
},
["[DNT] P1 Energy Color"] = {
410672,
},
["폭풍술사"] = {
410673,
},
["그릇 분열"] = {
410682,
},
["공생의 꽃"] = {
410685,
},
["타오르는 예감"] = {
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
["시간의 흐름 변형물 소환"] = {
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
["호위 대상 표지"] = {
410727,
},
["베타 정신 집중"] = {
410733,
410824,
},
["멀록 공격"] = {
410735,
},
["Light Powered Left [DNT]"] = {
410736,
},
["표지 초기화"] = {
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
["Powered [DNT]"] = {
410778,
410779,
},
["[DNT] Wagon Area Trigger"] = {
410780,
},
["아기 멀록 강제 운반"] = {
410785,
410798,
},
["[DNT] Ignore Terrain Phase"] = {
410786,
},
["지술"] = {
410787,
},
["달콤한 향"] = {
410788,
},
["대지의 진동"] = {
411152,
},
["멀록 대상 표시기"] = {
410795,
},
["혼돈의 악취"] = {
410800,
},
["[DNT] Garrison Defender Aura"] = {
410802,
},
["어둠과 불꽃"] = {
1221695,
1221698,
1222390,
},
["Egg Visual"] = {
410810,
},
["거대한 알 끄는 중"] = {
410811,
410818,
},
["오메가 정신 집중"] = {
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
["알 이동"] = {
410852,
},
["Cosmetic - Sleep Zzz - Canceled Upon Combat [DNT]"] = {
410874,
420385,
},
["변위의 일격"] = {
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
["무한의 보주"] = {
417403,
},
["시간 속을 방황하는 돌격병"] = {
410911,
},
["[DNT] Geyser"] = {
410916,
410938,
},
["물고기 더미"] = {
410919,
},
["구리구리한 악취"] = {
410930,
410932,
},
["점액피부"] = {
410933,
410936,
},
["실체 없는 점멸"] = {
410939,
410941,
},
["그림자 마님의 영혼석"] = {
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
["그림자 마님의 흑마법서"] = {
410952,
},
["화산 심장"] = {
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
["올빼미야수 토템 시험"] = {
410961,
},
["10.1.5 Warlock Expansion - Madam Shadow Teleport [DNT]"] = {
410963,
},
["화산 심장 박동"] = {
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
["아베루스 입구 RP 대화 장면 4"] = {
410990,
},
["구름 왕자 시각효과"] = {
410991,
},
["바람 사라짐 시각효과"] = {
410992,
},
["휘몰아치는 돌풍 시각효과"] = {
410993,
},
["구름의 보호"] = {
411000,
},
["하늘붕괴 별"] = {
411016,
},
["[미사용] 단계"] = {
411025,
411028,
411032,
411034,
411043,
411044,
1224557,
},
["[미사용] 문"] = {
411026,
411027,
411033,
411042,
411086,
},
["[미사용] - 시각효과"] = {
411029,
},
["[미사용] 해결 방안 검증"] = {
411031,
},
["[미사용] GUIDS 확인"] = {
411035,
},
["열화의 야영지: 서리불꽃"] = {
411039,
},
["[미사용] 언어 면역"] = {
411040,
},
["육중한 황금"] = {
411045,
},
["울둠으로 통하는 차원문"] = {
411046,
},
["황야의 땅으로 통하는 차원문"] = {
411048,
},
["티라가드 해협으로 통하는 차원문"] = {
411052,
462565,
},
["밀폐 시험 - 취소/불러오기 취소"] = {
411053,
},
["밀폐 시험 - 미리 불러오기"] = {
411054,
},
["밀폐 시험 - 이전"] = {
411056,
},
["[미사용] 달콤한 향"] = {
411058,
},
["나즈미르로 통하는 차원문"] = {
411059,
},
["Viz Aura [DNT]"] = {
411061,
411175,
411202,
411206,
411208,
},
["[미사용] 혼돈의 악취"] = {
411062,
},
["[미사용] 소환"] = {
411063,
},
["[미사용] 파묻힌 재물 소환"] = {
411064,
},
["[미사용] 참을 수 없는 악취"] = {
411066,
},
["[미사용] 종 울리기 - 신호"] = {
411072,
},
["오라 취소 [미사용]"] = {
411074,
},
["순간이동: 아즈한"] = {
411080,
},
["Phase 2 Intro Aura"] = {
411082,
},
["[미사용] 종 울리기 - 오라"] = {
411084,
},
["[미사용] 종 울리기 - 음성"] = {
411085,
},
["매우 무거운 유물"] = {
411087,
411088,
},
["미사용 - 발드라켄 협의회 - 26 등급 - 구불구불한 비단비룡 방어구 수정"] = {
411090,
},
["아기 멀록 감시자 치유"] = {
411095,
},
["유물 내려놓기"] = {
411096,
},
["신성 사제 10.1 직업 세트 2세트"] = {
411097,
},
["폭풍의 정령 강타"] = {
411098,
1250725,
},
["[DNT] Warnings"] = {
411099,
416228,
417363,
418428,
},
["유물 파편"] = {
411101,
},
["5장 완료 및 6장 지연 (미사용)"] = {
411104,
},
["[미사용]오란티아 신호 1"] = {
411105,
},
["[미사용]오란티아 신호 2"] = {
411106,
},
["[미사용]오란티아 신호 3"] = {
411107,
},
["모국어"] = {
411108,
},
["[미사용] 부양하는 시험체"] = {
411109,
},
["냄새 폭탄"] = {
411112,
},
["운동"] = {
411113,
},
["분쇄당함"] = {
411116,
413064,
413065,
413066,
},
["단계: 불길 보호 [미사용]"] = {
411121,
},
["단계: 불길 없을 때 보호 [미사용]"] = {
411123,
},
["열화의 야영지 완료"] = {
411135,
},
["[DNT] Summon Sovenir Bag (MDE)"] = {
411142,
},
["[DNT] Door"] = {
411147,
},
["황금 분출"] = {
411161,
},
["빛 각인 열쇠"] = {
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
["Cancel Viz Aura [DNT]"] = {
411197,
411207,
411209,
},
["라이돈 쓰다듬기"] = {
411198,
},
["[DNT] Ethereal"] = {
411201,
462758,
},
["이그나라의 불꽃"] = {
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
["Q06 - 주문 수락"] = {
411247,
411248,
},
["홈팀"] = {
411250,
},
["원정팀"] = {
411252,
},
["[DNT] Q06a - Despawn Clone"] = {
411255,
},
["성역의 바람"] = {
411256,
},
["[DNT]Cancel Smell-o-vision Aura"] = {
411257,
},
["[DNT] Attack Me"] = {
411258,
},
["자라딘 영혼 소환"] = {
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
["에비시안 변신"] = {
411275,
},
["[DNT]Cancel Aurantia Guardian Delay"] = {
411276,
},
["동물 올가미"] = {
411283,
411285,
411296,
411301,
411960,
},
["[DNT] Attackable Target"] = {
411287,
},
["엉뚱한 냄새"] = {
411292,
},
["[DNT] Whimsical Whiff"] = {
411294,
},
["시끄럽고 성난 박쥐"] = {
411304,
},
["결석 쏟아내기"] = {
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
["드러난 나사"] = {
411351,
},
["니펜 잠복 땅굴"] = {
411356,
412369,
},
["포옹버섯"] = {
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
["보주 던지기"] = {
411359,
412257,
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
["마그모락스 먹이 주기"] = {
411368,
},
["자라딘 영혼 2인조 소환 - A"] = {
411373,
},
["넬타리온의 환영"] = {
411388,
411389,
},
["휘감는 물풀"] = {
411394,
},
["지옥 수정 강화"] = {
411398,
411456,
},
["유령의 후려치기"] = {
411404,
},
["거품 세례"] = {
411596,
411597,
411604,
},
["핥는 중"] = {
411409,
},
["지옥 수정 내려놓기"] = {
411410,
411420,
},
["[DNT] Shady Individual Kill Credit"] = {
411411,
},
["해바라기 씨의 차"] = {
411412,
456854,
},
["눈에 띄지 않는 수정"] = {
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
["투입구"] = {
411422,
},
["Enter Delves (DNT)"] = {
411423,
},
["자라딘 영혼 2인조 소환 - B"] = {
411425,
},
["자라딘 영혼의 단지"] = {
411427,
},
["검사 명령"] = {
411428,
},
["시간의 직조"] = {
411429,
411433,
411434,
},
["달팽이 오물"] = {
411431,
},
["Scan Target [DNT]"] = {
411435,
},
["잔혹한 열상"] = {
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
},
["[DNT] Peeved Despawn Bolts Ping"] = {
411450,
},
["Cosmetic - Taking Notes, Drogbar"] = {
411451,
},
["달팽이의 속도"] = {
411454,
411564,
},
["[DNT] Exposed Bolt Despawn"] = {
411455,
},
["끈적이는 걸음"] = {
411459,
},
["아즈메로스 점액"] = {
411460,
},
["피락의 습격: 연기 미리 불러오기"] = {
411463,
},
["달팽이 질병"] = {
411466,
},
["[DNT] Peeved Reboot Heal"] = {
411468,
},
["Scan Target Cancel [DNT]"] = {
411475,
},
["드러난 나사 잡아당기기"] = {
411495,
},
["콥터 준비"] = {
411497,
467448,
1298055,
1320593,
},
["[DNT] Pull Exposed Bolt Beam"] = {
411498,
},
["용군단 폭죽"] = {
411502,
},
["[DNT]Gold Spell Effect"] = {
411506,
},
["티탄 보주"] = {
474730,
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
["소리 오라"] = {
411529,
1246509,
},
["회복의 마법진"] = {
411541,
411544,
414599,
},
["[DNT] Q07xa - On Accept"] = {
411543,
},
["로데론으로 시간 순간이동"] = {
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
["성공적인 원정"] = {
411552,
},
["[DNT] Drogbar Weights"] = {
411554,
},
["영겁의 끝자락으로 시간 순간이동"] = {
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
["검사"] = {
411566,
438513,
1243306,
},
["지옥 수정 던지기"] = {
411570,
},
["마그모락스의 간식"] = {
411573,
},
["Altar of Storms Teleport [DNT]"] = {
411574,
},
["불붙은 달팽이"] = {
411581,
},
["땅두더지 3000"] = {
411588,
411589,
},
["최근 검사함"] = {
411592,
},
["[DNT] Kagni Visuals"] = {
411599,
},
["끓는 중"] = {
411607,
},
["Beta Despawn [DNT]"] = {
411611,
},
["[DNT] Anvil Visual"] = {
411612,
},
["정기의 충격"] = {
411618,
},
["[DNT] Credit: Final Boss Room Entry Reached"] = {
411620,
},
["[DNT] Q08 - Wagon Entrance Scene"] = {
411621,
},
["지맥 폭발"] = {
411625,
1282880,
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
["중대한 주장"] = {
411658,
411667,
},
["바알리알"] = {
411660,
},
["지배하는 교만"] = {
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
["깃펜 창조"] = {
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
["목표 진행 상황"] = {
411691,
},
["[DNT] Summon Crystal Worm"] = {
411694,
},
["불을 제압하는 냉기"] = {
411696,
411702,
411768,
},
["해동의 화염"] = {
411698,
411705,
},
["침투성이 이빨"] = {
411700,
},
["살베런 형성"] = {
412013,
},
["원시 오감"] = {
411710,
},
["[DNT] RP Conduit Visual Aura"] = {
411723,
},
["흑요석 막"] = {
411725,
},
["[DNT] Summon Hearthstone Card"] = {
411726,
},
["[DNT] Disarm"] = {
411741,
413609,
420662,
420675,
},
["진실의 눈"] = {
411745,
413394,
421141,
},
["Specimen Vial Stalker RP Transform [DNT]"] = {
411746,
},
["엘레멘티움 조각"] = {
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
["용암구 중단"] = {
411776,
},
["[DNT] Q02 - Despawn Clone"] = {
411779,
},
["머리에 박힌 영혼석"] = {
411783,
},
["올라옴!"] = {
411786,
411790,
},
["시험용 소환"] = {
411788,
},
["[DNT] Cancel Invis"] = {
411789,
},
["불타는 현란의 고리"] = {
411826,
},
["[DNT] Pylon Knockback"] = {
411796,
},
["[DNT] Honeypelt Throws Bait"] = {
411797,
},
["나스주로의 티끌"] = {
412624,
412637,
},
["보락시안의 휘감는 비늘"] = {
411801,
},
["피락의 광란"] = {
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
["돌연변이 용기병 지스카른 VO 전환"] = {
411819,
},
["드랙티르 지스카른 VO 전환"] = {
411820,
},
["[DNT] Q07xa - Clear Aura"] = {
411822,
},
["[DNT] Interact: Instigator Aura"] = {
411823,
},
["충전물 중화"] = {
411828,
411829,
},
["동굴 자갈"] = {
411834,
411835,
411836,
411840,
411870,
},
["불타는 비"] = {
411839,
},
["[DNT] Swimming in Lava"] = {
411857,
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
["지도 단서 [미사용]"] = {
411868,
},
["[DNT] Aberrus - Rashok - Sound Boost - Test"] = {
411869,
},
["암흑 통"] = {
411902,
411903,
},
["화염 통"] = {
411906,
411909,
},
["Grand Vizier Ertan VFX"] = {
411915,
},
["공포화염 발산"] = {
411918,
},
["조각난 지옥강철"] = {
411921,
},
["굴착아귀"] = {
411923,
411924,
},
["우주의 상승"] = {
411927,
412599,
412600,
},
["뿌리열매 바위 보충제"] = {
411931,
},
["야전 절망 자석"] = {
411933,
},
["자석 운동성"] = {
411934,
},
["활기의 모래"] = {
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
["천고의 원조"] = {
411949,
},
["[DNT]Shadowflame Aura Visual"] = {
411962,
},
["[DNT]Stun Self 5s"] = {
411967,
},
["비늘 수집"] = {
411984,
},
["[DNT] Field Despair Bot Knockback"] = {
411986,
},
["Cosmetic Visual [DNT]"] = {
421433,
},
["고속 근접 공격"] = {
412011,
412017,
},
["[DNT] Mass Disintegration"] = {
412014,
412069,
},
["추적하는 사냥감"] = {
412021,
412022,
415954,
1282382,
},
["[DNT] Test Sound VO Mono with Stereo Sweetener"] = {
412026,
},
["Light Trigger - Player"] = {
412037,
},
["보물 고블린이 나타납니다!"] = {
412038,
},
["용암 질주"] = {
412047,
423406,
},
["Light Maintain Aura - Player"] = {
412048,
},
["시간 해체"] = {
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
["정화의 구슬"] = {
412089,
},
["생명체 짓밟기"] = {
412094,
},
["[DNT] Player Cast Robot Magnet Aura - Enter"] = {
412102,
},
["지진 측량"] = {
412105,
412119,
},
["자석 저항"] = {
412106,
},
["[DNT] Player Cast Robot Magnet Aura - Exit"] = {
412108,
},
["관광"] = {
412112,
412654,
},
["사색의 보주"] = {
418418,
418435,
},
["시간의 일격"] = {
412135,
412136,
412137,
412138,
},
["깊이 움켜쥐는 뿌리"] = {
412151,
412155,
412157,
412162,
412163,
412173,
},
["그늘진 어둠"] = {
412152,
412154,
},
["Unmarred Lasher Visual"] = {
412153,
},
["어둠 취소"] = {
412158,
},
["빛나는 회복력"] = {
412168,
},
["끝없는 갉작이기"] = {
412172,
},
["타오르는 튕겨내기"] = {
412176,
},
["자갈 토하기"] = {
412186,
412187,
412213,
},
["전하 충만 초강력 작렬"] = {
412200,
},
["장막의 모래폭풍"] = {
412212,
412215,
412238,
412242,
412244,
412708,
412709,
},
["바위 놓기"] = {
412216,
},
["엠버탈 2장 이벤트 수락 시 그을림"] = {
412217,
},
["암흑의 우위"] = {
412222,
},
["부상당한 감시자 감시자 치유"] = {
412229,
},
["비전 변위"] = {
412252,
412275,
412276,
},
["잔존하는 빛"] = {
412265,
},
["[DNT] No Laughing Matter Guardian - Thomas"] = {
412266,
412267,
},
["어둠불꽃 폭풍"] = {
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
["이곳에 최근 생명체 미끼를 놓음"] = {
412299,
},
["어둠불꽃 깃털"] = {
412313,
412332,
},
["횡단 비행"] = {
412320,
},
["형체"] = {
412321,
},
["어설픔"] = {
412323,
},
["[DNT]Zskarn Achievement Tracker"] = {
412327,
},
["빛 전용 물품 (5회 충전)"] = {
412347,
},
["강화된 시간의 비단실"] = {
412359,
421447,
},
["[DNT] Death Transformation"] = {
412357,
},
["[DNT] Madam Shadow's Soulstone NPC Cast"] = {
412358,
},
["석회화 폭발"] = {
412361,
},
["아티카의 빛"] = {
412363,
426361,
},
["파열하는 대지"] = {
412366,
412372,
412394,
420476,
420477,
},
["먼지 가림막"] = {
412371,
},
["대지 파편"] = {
412373,
412377,
412379,
},
["어지러운 모래"] = {
412378,
},
["[DNT]Curse Kill Credit"] = {
412380,
},
["빛 던지기"] = {
412381,
412382,
},
["[DNT] Molten Vortex"] = {
412407,
},
["기계 난타"] = {
412408,
},
["미식의 연금술"] = {
412414,
},
["결정화 치설"] = {
412420,
},
["미식의 피신"] = {
412436,
},
["큰 도약"] = {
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
["해체의 발톱"] = {
412448,
412449,
},
["[DNT] Thomas Finds Stone Conversation"] = {
412451,
},
["악마 복종시키기"] = {
412453,
},
["혼합 도입"] = {
412454,
},
["[DNT] Cover Death Transformation"] = {
412472,
},
["냉기술사 모자"] = {
412484,
},
["화염술사 모자"] = {
412487,
},
["복통 물고기"] = {
412489,
},
["대마법사 모자"] = {
412491,
},
["재앙의 팔"] = {
412492,
412493,
412494,
},
["강철의 다리"] = {
412495,
412496,
},
["오라: 계피 냄새"] = {
412512,
},
["[DNT] Summon Legion You"] = {
412515,
},
["오라: 투명 냄새"] = {
412517,
},
["[DNT] Cancel Legion You Aura"] = {
412520,
},
["승자 - 파동"] = {
412523,
},
["승자 - 자세 취하기"] = {
412561,
421062,
},
["[DNT] Bell Toll - Aura"] = {
412565,
},
["[DNT] Bell Toll - Audio"] = {
412567,
},
["승자 - 자세 b"] = {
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
["[미사용] 시나리오 전환 - 순간이동"] = {
412587,
},
["[DNT] Cultist Stuns Thomas"] = {
412588,
414012,
},
["영혼 해방 중"] = {
412592,
413009,
413032,
},
["[DNT] Kill Credit: Gina Soulstone"] = {
412594,
},
["[DNT] Kill Credit: Joel Soulstone"] = {
412596,
},
["[미사용] 주문"] = {
412602,
},
["드루이드 모자"] = {
412606,
},
["[DNT] Headless Horseman Spawn Cosmetic"] = {
412608,
},
["[미사용] 퀘스트 완료 취소"] = {
412615,
},
["[미사용] 암흑불길 보관통 파괴"] = {
412617,
},
["칠흑의 전진"] = {
412618,
},
["Dummy - Interact Spell on Creature Record [DNT]"] = {
412619,
},
["암흑불길 분출"] = {
412622,
412628,
},
["분리된 불길 깃발"] = {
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
["광휘의 잔재 기여"] = {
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
["[미사용] 화염 첨가물"] = {
412663,
},
["[미사용] 암흑 첨가물"] = {
412664,
},
["황금 획득"] = {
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
["약한 꼬집기"] = {
412669,
},
["[미사용] 기본 검 시각효과"] = {
412670,
},
["꼬집기 세례"] = {
412672,
412674,
},
["[미사용] 검 변신 트리거"] = {
412676,
},
["오라 중첩"] = {
412677,
442519,
},
["강력한 꼬집기"] = {
412678,
},
["Shandris Guardian [DNT]"] = {
412679,
412682,
412752,
412753,
},
["중첩 초시계"] = {
412680,
442548,
},
["Salma Saldean Breadbasket Guild Name Override [DNT]"] = {
412683,
},
["Farmer Saldean Breadbasket Guild Name Override [DNT]"] = {
412684,
},
["검 소환"] = {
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
["아슬아슬한 찰나"] = {
412701,
},
["아슬아슬 취소"] = {
412702,
},
["근력 과시"] = {
412716,
417080,
},
["[DND] Quest Credit Check"] = {
412717,
},
["파수꾼의 수의"] = {
412731,
412766,
412804,
},
["불굴의 영역"] = {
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
["빛 충전 제거"] = {
412746,
},
["결속의 빛"] = {
415223,
},
["잃어버린 시간의 새끼 곰 운반 중"] = {
412760,
},
["[DNT] Spider Tank Death Explosion"] = {
412764,
},
["[DNT] AICast: Pings"] = {
412765,
},
["시대착오적 부패"] = {
412768,
},
["[DNT] Cancel Bear Cub Aura"] = {
412771,
},
["타락의 지배"] = {
412772,
412794,
},
["드럼 독주"] = {
412775,
412778,
412781,
},
["더욱더 날카로운 발톱"] = {
412795,
},
["빨라진 반사신경"] = {
412796,
},
["대형 두뇌"] = {
412799,
},
["민첩한 관절"] = {
412801,
},
["더욱더 두꺼운 가죽"] = {
412802,
},
["[DNT] Set Daily Flag for WDC"] = {
412807,
},
["[DNT] Summon Guardian: Maiev Shadowsong"] = {
412808,
412809,
},
["배달 중"] = {
412811,
},
["[DNT] Pre-RP Transform"] = {
412812,
},
["[DNT] RP Transform"] = {
412813,
},
["관중 현혹"] = {
412819,
},
["[DNT] On Platform"] = {
412821,
},
["큼지막한 근육"] = {
412828,
},
["훨씬 복슬복슬한 모피"] = {
412829,
},
["강인한 둔근"] = {
412832,
412847,
412848,
417637,
417638,
},
["예민한 시야"] = {
412833,
},
["강대한 심장"] = {
412834,
},
["이글거리는 발각"] = {
412837,
412838,
412927,
},
["추종자에게 손 흔들기"] = {
412844,
417109,
},
["울데로스 돌연변이 보주"] = {
412846,
},
["교활한 피트!"] = {
412853,
412854,
},
["착취의 금고 대기열"] = {
412855,
},
["부유의 성물 대기열"] = {
412856,
},
["돌의 선혈 대기열"] = {
412857,
},
["교만과의 대면 대기열"] = {
412858,
},
["간수의 선봉대 대기열"] = {
412859,
},
["암흑의 요새 대기열"] = {
412860,
},
["운명의 족쇄 대기열"] = {
412861,
},
["심판 대기열"] = {
412862,
},
["창조의 주춧돌 대기열"] = {
412863,
},
["찰나의 터 대기열"] = {
412864,
},
["지배의 손아귀 대기열"] = {
412865,
},
["위대한 설계 대기열"] = {
412866,
},
["Ritual [DNT]"] = {
412870,
},
["Umbral Detonation Achievement Aura [DNT]"] = {
412871,
},
["Fiery Meteor Achievement Aura [DNT]"] = {
412878,
},
["[DNT]Unstable Embers"] = {
413110,
},
["[DNT] Excavator Drill Emote"] = {
412896,
},
["Blistering Twilight Achievement Aura [DNT]"] = {
412899,
},
["빛 충전 추가 (1회 충전 추가) 2부 (MDE)"] = {
412904,
},
["[DNT] Kill Credit: Cultist Appears"] = {
412908,
},
["지능의 부적"] = {
1239887,
},
["술잔 분석"] = {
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
["구속 손아귀"] = {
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
["녹아내린 격돌"] = {
412928,
412963,
412995,
},
["[DNT] Timeport to Everywhere Inn"] = {
412929,
419247,
419449,
},
["Summon Shadowflame Remnant [DNT]"] = {
412932,
},
["빵빵한 지식"] = {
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
["사건 탐구"] = {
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
["단서 획득"] = {
412948,
412959,
412962,
413034,
413238,
413953,
413954,
415551,
415553,
415585,
415589,
415594,
415891,
415892,
415895,
415907,
415909,
416294,
416296,
416298,
416299,
416300,
416354,
416355,
416356,
416357,
416358,
416627,
416628,
416629,
416630,
416631,
418369,
418370,
418371,
418372,
418373,
418695,
418696,
418697,
418698,
418700,
421550,
421551,
421565,
421566,
421567,
},
["Shadowflame Remnant Spawn Achievement Aura [DNT]"] = {
412978,
},
["질서의 신전으로 시간 순간이동"] = {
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
["티르홀드로 시간 순간이동"] = {
412986,
413908,
418278,
},
["[DNT]Jump"] = {
412987,
413782,
413784,
},
["시체 역병"] = {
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
["치유 흡수"] = {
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
["시간 절단"] = {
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
["마네킹 부적"] = {
413036,
413038,
},
["불꽃 결합"] = {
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
["암흑의 메아리"] = {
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
["보랄러스 모자 변장"] = {
413057,
},
["[DNT] Cancel Hat Disguise Aura"] = {
413058,
},
["파수꾼의 호루라기"] = {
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
["[DNT] Dragon Isles - Sound Squisher - Wind Silencer"] = {
413101,
},
["공허의 위력"] = {
413106,
},
["[DNT] Trigger Despawn"] = {
413108,
},
["시간의 덫!"] = {
413112,
},
["촉박한 시간!"] = {
413115,
},
["용암 민달팽이"] = {
413119,
},
["공성 매머드"] = {
413121,
},
["자칼리 화살투척병"] = {
413122,
},
["바위 달팽이"] = {
413125,
},
["동굴 딱정벌레"] = {
413126,
},
["단도 소용돌이"] = {
413127,
413131,
413136,
},
["잿불 쥐"] = {
413128,
},
["파멸 분출"] = {
413130,
413137,
413138,
},
["부글거리는 포효"] = {
467176,
},
["암흑용암 휘두르기"] = {
413135,
},
["회오리 방패 파편"] = {
413157,
413159,
},
["[DNT] Kill Scarlet Cultist"] = {
413160,
},
["[DNT] Create Family Soulstones"] = {
413161,
},
["구름 속의 미아"] = {
413165,
413166,
},
["[DNT] Summon Aggro Helper"] = {
413173,
472749,
1213722,
},
["시간의 세례"] = {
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
["속성 구성 만들기"] = {
413203,
},
["[DNT] Black Whelp Dailes Just Unlocked, Set Daily Flag for WDC"] = {
413204,
},
["[DNT]Neldris Vat Break Periodic"] = {
413206,
},
["소환: 어둠실명 새끼거미"] = {
413207,
413216,
},
["[DNT] Cancel Temporal Conflux"] = {
413210,
},
["시간에 갇힘"] = {
413211,
},
["충전된 시간의 비단실"] = {
413212,
413225,
413233,
},
["[DNT]Thadrion Vat Break Periodic"] = {
413214,
},
["정상적인 크로미"] = {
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
["최대 중첩"] = {
413239,
},
["지역 점령"] = {
413241,
413398,
413437,
415442,
415473,
415486,
415511,
415540,
},
["고대 기억 제거 오라"] = {
413244,
},
["[DNT] Rotpaw event"] = {
413245,
},
["그림자의 전당으로 시간 순간이동"] = {
413250,
},
["하늘붕괴 폭풍"] = {
413262,
},
["하늘붕괴 신성"] = {
413263,
},
["전기"] = {
413270,
413327,
},
["고압 강타"] = {
413281,
413282,
413283,
413284,
413288,
413300,
},
["하강기류"] = {
413460,
413462,
},
["[DNT] Vat Break Explosion"] = {
413298,
413299,
413309,
413314,
},
["기류 변경"] = {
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
["재작동"] = {
413322,
},
["[DNT] Stun Aura"] = {
413333,
},
["상처 봉합의 불꽃"] = {
413334,
},
["암흑불길 유성"] = {
413340,
413341,
413345,
413346,
},
["[DNT] Land In Rift"] = {
413344,
},
["치유 신호"] = {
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
["라자게스 플레이어 추적기"] = {
413368,
413369,
},
["Send Event  [DNT]"] = {
413370,
461293,
},
["경례!"] = {
413371,
417120,
},
["신호에 맞춰 엉엉 울기"] = {
413372,
417122,
},
["커다란 고함!"] = {
413373,
417126,
},
["웃어봐요!"] = {
413374,
417127,
},
["춤추기!"] = {
413375,
417128,
},
["[DNT]Tactical Destruction"] = {
413377,
},
["Face Player Area Trigger  [DNT]"] = {
413383,
},
["마법 흡수장 과부하"] = {
413465,
},
["Intermission Missiles to Shadowflame Vial [DNT]"] = {
413391,
},
["달라란으로 시간 순간이동"] = {
413401,
},
["[DNT] Power Stack Test + Credit Tracker (Minor Finds)"] = {
413408,
},
["아제로스 비룡의 기수"] = {
413409,
},
["문양: 샤스야르"] = {
413413,
},
["[DNT] Conversation: Q02 Pre-Quest"] = {
413414,
},
["위임봉 강화"] = {
413424,
},
["성가의 물결"] = {
413426,
},
["무한의 실반지"] = {
413436,
},
["기원사 세 번째 전문화 출시"] = {
413441,
413484,
},
["나른함 배출"] = {
426851,
},
["생명 수호물"] = {
413443,
423459,
425794,
428983,
428984,
},
["용아귀 감지"] = {
413452,
},
["폭풍의 날 지연"] = {
413455,
},
["던 알가즈로 시간 순간이동"] = {
413459,
},
["발루네이 보호"] = {
413461,
},
["중첩"] = {
413478,
442521,
},
["[DNT] Make it Bearable"] = {
413480,
},
["생명의 접목"] = {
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
["공격 화염"] = {
413485,
},
["꿈의 사슬"] = {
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
["과부하된 고철 수류탄"] = {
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
["짜증의 폭풍"] = {
413552,
413592,
},
["과부하된 고철 수류탄 던지기"] = {
413553,
},
["[DNT] Demonic Eyes"] = {
413554,
413598,
413793,
},
["잡아당기기 대상"] = {
413556,
},
["매달린 어머니 에스트라"] = {
413558,
},
["[DNT] Summon Grenade"] = {
413559,
421109,
},
["봇 인공지능 따라가기 안내"] = {
413569,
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
447082,
454720,
460984,
463694,
1232482,
1241150,
1243920,
1243927,
1244327,
1249713,
1268838,
},
["협조"] = {
413570,
426758,
1263600,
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
["매달린 거미 대형"] = {
413581,
},
["오색 분출"] = {
413767,
413768,
413776,
},
["신록의 행렬"] = {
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
["조준 중"] = {
465567,
},
["서약의 돌 숙고"] = {
413595,
},
["[DNT] Heat Wave"] = {
413599,
},
["더 많은 물"] = {
413601,
413707,
},
["물 차단"] = {
413602,
},
["책장 반환"] = {
413625,
},
["엠버탈"] = {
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
["시간의 균열 화면 효과"] = {
413656,
},
["크로미 정지장"] = {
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
["축전기 흠씬 두드리기"] = {
413682,
},
["Create Smelly Cheese  [DNT]"] = {
413691,
},
["[DNT] Control Panel Stacks Down"] = {
413696,
},
["시간에 갇힘!"] = {
413699,
413705,
413706,
417136,
},
["Q05 - 주문 포기"] = {
413700,
},
["내던지기!"] = {
431401,
442209,
446126,
446759,
},
["장난감 내던지기"] = {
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
["인과를 벗어난 세스셰날의 파편"] = {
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
["유도 목격"] = {
413731,
},
["[DNT]Lava Wave"] = {
413732,
},
["스패너 내려놓기"] = {
413734,
},
["[DNT] Controller Aura"] = {
413762,
},
["일반 방어 지속효과 - 판금"] = {
413766,
463152,
1223210,
1226381,
},
["크로미 만나기"] = {
413770,
},
["차원문 생성: 질서의 신전"] = {
413773,
},
["차원문 생성: 갈라크론드의 안식처"] = {
413774,
},
["차원문 생성: 검은 제국"] = {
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
["광포한 상어 변신"] = {
413805,
},
["광포한 물어뜯기"] = {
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
["곡물 수집"] = {
413828,
},
["뱀의 충돌"] = {
417532,
},
["화염 변환"] = {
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
["기름 유출"] = {
413853,
},
["지역 위협"] = {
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
["미로크 상태"] = {
413859,
},
["기름 웅덩이 닦기"] = {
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
["인공지능 회복 / 치명타 및 극대화"] = {
413873,
420130,
420181,
430779,
458019,
472912,
1232713,
},
["맹독의 비"] = {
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
["불의 장벽"] = {
413891,
413892,
413893,
413894,
},
["파티장"] = {
413899,
},
["움직이는 수확로봇"] = {
413907,
},
["용맹의 박치기"] = {
413909,
},
["연회의 임프"] = {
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
["투혼마 부여"] = {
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
["[DNT] Kick Bot"] = {
413933,
},
["암석 분쇄 탄막"] = {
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
["기계적 활성화"] = {
413951,
},
["죽을 듯한 지루함"] = {
413958,
},
["부드럽게 찌르기"] = {
413960,
},
["Burning Shader [DNT]"] = {
413963,
},
["Cancel Bunny Visual [DNT]"] = {
413974,
},
["Soul Despawn Visual"] = {
413980,
},
["[DNT] Kill Credit: First Black Empire Conversation"] = {
413985,
},
["덩굴손 덩굴 광선"] = {
413987,
429600,
441534,
},
["Eye of Kilrogg Aura Cancel [DNT]"] = {
413988,
},
["상호보완적 거래"] = {
413989,
},
["덩굴손 뽑기 완료"] = {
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
["맛깔스러운 단서 획득"] = {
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
["애도의 커피"] = {
414024,
},
["Altar of Storms Teleport Return [DNT]"] = {
414025,
},
["대지의 자취"] = {
414035,
},
["래시온 던지기"] = {
414043,
414054,
},
["어린 래시온 들고 있는 중"] = {
414045,
},
["(DNT) Darkmoon Faire - Madam Shadow's Stagecoach (MA)"] = {
414048,
},
["단서 조사 중"] = {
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
["영광스러운 여명"] = {
414065,
461246,
},
["시간의 부재"] = {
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
["버섯 둔덕"] = {
414101,
},
["버섯 덩어리"] = {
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
["넘치는 빛"] = {
414127,
461244,
},
["단서 덩어리 획득"] = {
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
["아다만티아 해방"] = {
414134,
414137,
},
["잠복하는 대지 투사체"] = {
414135,
},
["번뜩이는 광휘"] = {
414139,
461245,
1241805,
},
["덩굴손 밟기"] = {
414141,
430012,
1270904,
1271190,
},
["[DNT] TRAIN IF NEEDED"] = {
414142,
},
["목을 옥죄는 어둠"] = {
422811,
431293,
431294,
},
["폭풍의 낚아채기"] = {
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
["파라시디우스 뿌리"] = {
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
["어린 래시온 던지기"] = {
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
["현신의 격노"] = {
414167,
414171,
414172,
414174,
},
["Time Rift Despawn FX"] = {
414168,
},
["여명"] = {
414176,
},
["말살의 대격변"] = {
414285,
},
["치솟는 꿈결쇄도"] = {
414194,
418560,
421783,
422114,
},
["충전된 전지 내려놓기"] = {
414201,
},
["Spawn Titan Disc [DNT]"] = {
414202,
414209,
},
["떠오르는 햇빛"] = {
414204,
461250,
1277651,
},
["수집기 보호자"] = {
414210,
},
["[DNT] Destroy Creature"] = {
414215,
},
["[DNT] Explode - Missile"] = {
414218,
},
["어둠뿌리 움켜쥠 장갑"] = {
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
["이세라의 눈으로 통하는 순간이동 차원문"] = {
414231,
414233,
414236,
},
["잿빛 꿈"] = {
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
["침울한 자료 - 시간 질병 생명체 생성"] = {
414258,
},
["타나리스로 시간 순간이동"] = {
414260,
},
["타나리스에서 시간 순간이동"] = {
414261,
},
["크로미 정지장 제거"] = {
414263,
},
["잿빛 꿈꾸는 자"] = {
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
["질주하는 불꽃"] = {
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
["소환된 레미 수확자 - 탈것 버리기"] = {
414313,
},
["비상 폭탄 정지 막대"] = {
414314,
},
["벌레 구이"] = {
414317,
},
["머리 위의 우상"] = {
414320,
},
["우상 방향"] = {
414322,
},
["[DNT] Create Quest Item"] = {
414325,
},
["레미 도약"] = {
414335,
414344,
},
["흠뻑 젖은 칼날"] = {
414336,
414339,
},
["온아라의 우상"] = {
459700,
},
["비상 폭탄 정지 막대 내려놓기"] = {
414341,
},
["상호작용 (로켓추진기를 타고 하늘불꽃호 갑판으로)"] = {
414345,
},
["상호작용 (로켓추진기를 타고 호드 함선 갑판으로)"] = {
414348,
},
["[DNT] Quest Credit"] = {
414352,
},
["레미 도약 착지"] = {
414354,
},
["[DNT] Doomsday Device - Control Aura"] = {
414355,
},
["검 비수 태세"] = {
414357,
},
["[DNT] Doomsday Device Expoision Aura"] = {
414358,
},
["정령 들어올리기"] = {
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
["모여드는 고통"] = {
414371,
},
["[DNT] Despawn Family Clones"] = {
414373,
414471,
},
["Oman Letter Quest Push [DNT]"] = {
414384,
},
["타락한 그리핀"] = {
414386,
},
["무선조종 장난감"] = {
414394,
459652,
},
["[DNT] Timeport to Val'sharah"] = {
414395,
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
["갈고리 박"] = {
414415,
414417,
},
["거품 바람총"] = {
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
["찬란한 정의"] = {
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
["뾰족한 지느러미"] = {
414466,
},
["강타 분산 표면"] = {
414473,
},
["분리된 불길 밀수품"] = {
414474,
},
["불꽃상처 표시 모드"] = {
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
["불길한 존재감"] = {
414505,
},
["[DNT] Kill Shade on Removal"] = {
414518,
},
["피랄라스의 징표"] = {
417457,
422805,
},
["바위 쇄편 세례"] = {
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
["바위 쇄편"] = {
414552,
},
["이글거리는 소환"] = {
414558,
414561,
},
["아다만티아 - 후폭풍"] = {
414563,
416033,
},
["아다만티아 정리"] = {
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
["꽃의 자취"] = {
414584,
414587,
414588,
424618,
},
["용암 구슬"] = {
414586,
},
["Riverbed - Clear All + Despawn [DNT]"] = {
414594,
},
["날개를 녹이는 불꽃"] = {
414603,
414608,
},
["재사용 대기시간 회복 속도"] = {
414611,
},
["이기 배우기"] = {
414631,
},
["완전한 흙먼지 범벅"] = {
414633,
415022,
},
["적당한 흙먼지 범벅"] = {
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
["살짝 흙먼지 범벅"] = {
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
["얼음장"] = {
414659,
},
["생선 강타"] = {
414665,
},
["발견된 보급품"] = {
414667,
414682,
},
["[DNT] Tint Aura - Frozen - Blue"] = {
414672,
},
["거대 박 소환"] = {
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
["거대 박 밧줄"] = {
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
["톱니바퀴 나사 측정기"] = {
414701,
},
["축복받은 집중력"] = {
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
["꿈결쇄도 미풍"] = {
414731,
},
["버섯 도약 장치"] = {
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
["잿가루 격돌"] = {
414758,
},
["[DNT] Player Clone - Dracthyr"] = {
414759,
},
["상당한 흙먼지 범벅"] = {
414767,
415088,
},
["[DNT] Research Familiar - Transfer Info"] = {
414788,
414790,
},
["밤"] = {
414789,
417680,
},
["녹아내린 잿가루 결정"] = {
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
["횃불 오라"] = {
414848,
424115,
},
["최종 화폐"] = {
414849,
416275,
},
["이름 숨기기"] = {
414853,
},
["인과를 벗어난 설퍼라스의 파편"] = {
414857,
414858,
},
["보핀스 소환"] = {
414861,
},
["버섯 도약!"] = {
414862,
422351,
},
["Boffins Following Player [DNT]"] = {
414863,
},
["Torch Aura (beam)"] = {
414868,
},
["숨겨진 덩굴손"] = {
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
["선택자"] = {
414880,
},
["피락의 불타는 시선"] = {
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
["Q03 - 포기"] = {
414930,
},
["대화 - 이로누스 퀘스트 01"] = {
414931,
},
["흙먼지 폭발"] = {
414933,
},
["공주 보르퀴스트라자"] = {
416679,
},
["전쟁의 강타"] = {
414951,
},
["Killed Mite Event [DNT]"] = {
414941,
},
["환영 장식: 꿈"] = {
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
["버섯지기"] = {
414965,
414987,
415298,
415366,
},
["시간 속을 방황하는 잔물결"] = {
414970,
},
["[DNT] Test Glide Events Relative to Max Velocity Mod"] = {
414971,
},
["작열하는 뿌리"] = {
417660,
417662,
417663,
418654,
422614,
},
["시간 속을 방황하는 투명 잔물결"] = {
414978,
},
["Killed Titan Boss [DNT]"] = {
414984,
},
["흠뻑 젖은 보주"] = {
414998,
414999,
415000,
415017,
415145,
417269,
},
["덩굴의 행진"] = {
415009,
415011,
415047,
},
["검 태세"] = {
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
["서늘한 유예"] = {
415035,
},
["목숨의 공포"] = {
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
["발굴 개시!"] = {
415075,
},
["도끼 태세"] = {
415090,
},
["비수 태세"] = {
415094,
},
["시간 재개"] = {
415095,
417816,
418758,
},
["약간 흙먼지 범벅"] = {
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
["현신 사망"] = {
415245,
},
["모여드는 서리"] = {
415136,
},
["[DNT] Torch Unlock"] = {
415137,
},
["새끼 보르퀸을 진정시키는 중"] = {
415141,
},
["Time Signature - Q4/Q5 Complete Ping [DNT]"] = {
415146,
},
["달빛야수의 난동"] = {
415147,
415151,
},
["[DNT] Moonkin Summon 1"] = {
415148,
},
["쏜살파리를 붙잡는 중"] = {
415149,
},
["새끼 용뿔두꺼비를 사로잡는 중"] = {
415152,
},
["엑소라마스로 통하는 차원문"] = {
415164,
},
["안정의 수호물"] = {
415166,
},
["책을 '빌리는 중'"] = {
415167,
},
["Step 04 Weeds [DNT]"] = {
415171,
},
["깨우기!"] = {
415174,
415177,
},
["Create Melly's Metronographer++ item [DNT]"] = {
415178,
},
["불사 지배"] = {
415180,
},
["Spawn Mantid Item [DNT]"] = {
415181,
415183,
},
["달빛야수 도약"] = {
415185,
415186,
},
["원시 지진해일"] = {
415187,
},
["떨어지는 달"] = {
415188,
},
["공세 소환"] = {
415191,
},
["달빛 피로"] = {
415192,
},
["Killed Scourge Boss [DNT]"] = {
415194,
},
["Eye of Kilrogg Aura Cance - Selfl [DNT]"] = {
415198,
},
["잡초 뽑기 완료"] = {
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
["영원히 엮이는 실타래"] = {
415207,
418220,
418491,
420889,
},
["생명의 실타래"] = {
415208,
420890,
423094,
423357,
425746,
425772,
425773,
425778,
425781,
427136,
427139,
427140,
427141,
427186,
427741,
427870,
},
["[DNT] Tracking Quest: Reset Quests"] = {
415210,
},
["[DNT] Ping Spell: Q03 Conversation"] = {
415211,
},
["꿈결쇄도 심장꽃"] = {
415216,
415224,
415225,
415239,
},
["증강 기원사 10.0 직업 세트 4세트"] = {
415221,
},
["증강 기원사 10.0 직업 세트 2세트"] = {
415222,
},
["바람 소용돌이"] = {
463170,
},
["폐기물 포탄"] = {
415234,
415235,
},
["공세 계측기"] = {
415238,
},
["소환 의식 - 차원문 소환 [미사용]"] = {
415241,
},
["폭탄 투척꾼 시각효과"] = {
415255,
},
["영원히 불타는 보호막"] = {
415256,
},
["파편 확산기 시각효과"] = {
415258,
},
["[미사용] 시험용 만취(이동 한정)"] = {
415261,
},
["음험한 폭소"] = {
418135,
},
["응집하는 불꽃"] = {
415263,
415265,
415278,
},
["화염방사기 시각효과"] = {
415271,
},
["저격용 총 시각효과"] = {
415273,
},
["Chain Lightning Visual"] = {
415274,
},
["꿈결쇄도 겨울잠"] = {
415275,
415277,
},
["속사포 시각효과"] = {
415276,
},
["[DNT] Despawn Phase"] = {
415283,
},
["인과를 벗어난 천둥지느러미 - 파도추적자의 습기 찬 칼날의 파편"] = {
415410,
},
["Vine Visual [DNT]"] = {
415285,
},
["[DNT] Send Event: Conversation at Jaedenar"] = {
415286,
},
["폭탄 시각효과"] = {
415291,
},
["Eruption [DNT]"] = {
415293,
},
["흩어지는 불씨앗"] = {
415294,
415296,
415302,
},
["뜨거운 머리"] = {
415295,
415313,
415316,
415318,
415330,
416342,
},
["옭아매는 싹"] = {
415307,
},
["불타는 싹틔우기"] = {
415310,
423270,
},
["[DNT] Dowsing - Igira's Watch"] = {
415317,
},
["멀록 모습 소환 [미사용]"] = {
415321,
415323,
},
["멀록 모습 소환"] = {
415322,
415324,
},
["Kill Credit: Larodar [DNT]"] = {
415328,
},
["간격"] = {
415347,
415348,
415350,
415351,
415353,
},
["소진된 꿈"] = {
415349,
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
["더 큰 땅울림"] = {
415393,
415394,
},
["땅울림 멈추기"] = {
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
["버섯 폭풍"] = {
415404,
425293,
415406,
},
["자애"] = {
415416,
},
["History Viewed [DNT]"] = {
415417,
417249,
},
["불타는 꿈의 길"] = {
415419,
},
["진드기 소환"] = {
415432,
},
["무한의 화살"] = {
444641,
444645,
444648,
},
["차원문 비전 집중"] = {
415440,
},
["[DNT] Kill Credit: Bear Cleansed"] = {
415443,
},
["[DNT] Escort: Talked with Maiev"] = {
415447,
},
["대형 포탄 운반 중"] = {
415461,
},
["되돌리기!"] = {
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
["정수 포식자"] = {
415479,
415673,
415676,
},
["Despawn De-Energize Objects [DNT]"] = {
415485,
},
["시간의 균열 차원문 사라짐"] = {
415490,
},
["버섯 돌진"] = {
415491,
415492,
415493,
415494,
415496,
},
["폭탄 파괴"] = {
415500,
415501,
},
["메달"] = {
415504,
415655,
419953,
466687,
},
["[DNT] Kill Credit: Nolaki Freed"] = {
415505,
},
["버섯 도약"] = {
415508,
415509,
415510,
},
["[DNT] Tree Defender Aura"] = {
415514,
415542,
},
["꿈결쇄도의 인도"] = {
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
["공세 제한"] = {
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
["어둠의 버들 인간"] = {
415536,
415547,
},
["경주 시간: 루비 생명의 제단 윤환로"] = {
415541,
},
["만개화 차량 타기"] = {
415546,
},
["Portal Visual [DNT]"] = {
415548,
},
["재 폭탄"] = {
415555,
415556,
415557,
415559,
},
["늑대심장"] = {
415558,
},
["[DNT] Wickerman of Shadows Cosmetic"] = {
415563,
},
["Arrow Visual [DNT]"] = {
415565,
415572,
},
["은메달"] = {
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
["망상의 버들 인간"] = {
415575,
415577,
},
["[DNT] Wickerman of Delusions Cosmetic"] = {
415578,
},
["[DNT] Skull of Guldan Aura"] = {
415579,
},
["바위와의 교감"] = {
415582,
},
["Binding Visual [DNT]"] = {
415584,
415586,
},
["감시관의 경계"] = {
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
["가둬진 운명"] = {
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
["가시의 버들 인간"] = {
415611,
415612,
},
["상급 가둬진 운명"] = {
415621,
415622,
417275,
417276,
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
["잿불의 버들 인간"] = {
415629,
415630,
},
["[DNT] Wicker man of Embers Cosmetic"] = {
415631,
},
["[DNT] Felemental Boss Aura"] = {
415634,
},
["경주 시간: 야생의 보존지 활강로"] = {
415638,
},
["경주 시간: 잿불흐름 비행로"] = {
415639,
},
["경주 시간: 최정상 거처 강변로"] = {
415640,
},
["경주 시간: 우크툴루트 연안로"] = {
415641,
},
["경주 시간: 날개쉼터 회전로"] = {
415642,
},
["경주 시간: 섬광서리 고가로"] = {
415643,
},
["경주 시간: 야생의 보존지 순환로"] = {
415644,
},
["예견된 상황"] = {
416874,
440738,
},
["경주 시간: 아른햇살 숲 순환로"] = {
415650,
},
["경주 시간: 늪지대 경유로"] = {
415652,
},
["경주 시간: 협곡 강변로"] = {
415653,
},
["경주 시간: 에메랄드 정원 승천로"] = {
415654,
},
["경주 시간: 마루카이 질주로"] = {
415656,
},
["경주 시간: 하늘의 거울 질주"] = {
415657,
},
["경주 시간: 강 급류 비행로"] = {
415658,
},
["경주 시간: 하늘빛 평원 질주로"] = {
415659,
},
["경주 시간: 하늘빛 평원 활강로"] = {
415660,
},
["경주 시간: 바크스로스 승천로"] = {
415661,
},
["경주 시간: 이스카라 유람로"] = {
415662,
},
["경주 시간: 서리지대 고가로"] = {
415663,
},
["경주 시간: 기록 보관소 일주로"] = {
415664,
},
["경주 시간: 흐르는 숲 비행로"] = {
415665,
},
["경주 시간: 티르홀드 시험"] = {
415666,
},
["경주 시간: 절벽 순환로"] = {
415668,
},
["경주 시간: 대학 승천로"] = {
415669,
},
["경주 시간: 정원 탐방로"] = {
415670,
},
["경주 시간: 동굴 십자로"] = {
415671,
},
["핏빛 호드 총 선반"] = {
415686,
415687,
415688,
},
["위대하고 영광스러운 얼라이언스 총 선반"] = {
415689,
415690,
415691,
},
["거대 폭탄 끄는 중"] = {
415694,
415695,
},
["폭탄 이동"] = {
415696,
},
["핏빛 지뢰"] = {
415698,
415700,
415701,
},
["굴하지 않는 빛의 보호막"] = {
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
["사슬 펑"] = {
415784,
415785,
},
["경주 시간: 폭풍분리 분화구 순환로"] = {
415789,
},
["경주 시간: 모르쿠트 승천로"] = {
415790,
},
["경주 시간: 맹금의 균열 유람로"] = {
415791,
},
["경주 시간: 남쪽 외곽 비행로"] = {
415792,
},
["경주 시간: 함몰지 연안로"] = {
415793,
},
["경주 시간: 금지된 해안 질주로"] = {
415794,
},
["경주 시간: 수정 순환로"] = {
415795,
},
["경주 시간: 함몰지 유람로"] = {
415796,
},
["경주 시간: 유황석 급행로"] = {
415797,
},
["경주 시간: 일렁이는 활강로"] = {
415798,
},
["경주 시간: 로암 배회로"] = {
415799,
},
["경주 시간: 유황 질주로"] = {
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
["메마른 꿈의 물약"] = {
415810,
},
["경비대장 생성 주문"] = {
415825,
444462,
},
["삼각 측량"] = {
415826,
},
["꿈걸음"] = {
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
["신성한 종말"] = {
415847,
},
["받아, 친구!"] = {
415849,
416105,
},
["잿불의 저주"] = {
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
["경주 시간: 악령숲 고가로"] = {
415866,
},
["경주 시간: 겨울 방랑로"] = {
415867,
},
["경주 시간: 놀드랏실 나선로"] = {
415868,
},
["경주 시간: 하이잘 황급로"] = {
415869,
},
["경주 시간: 로켓길 경로"] = {
415870,
},
["경주 시간: 잿빛 골짜기 일주로"] = {
415871,
},
["경주 시간: 듀로타 유람로"] = {
415872,
},
["경주 시간: 그물누비 그물로"] = {
415873,
},
["경주 시간: 잊혀진 땅 여로"] = {
415874,
},
["경주 시간: 대분수령 강하로"] = {
415875,
},
["경주 시간: 가시덩굴 회전로"] = {
415876,
},
["경주 시간: 버섯구름 봉우리 견사로"] = {
415877,
},
["경주 시간: 페랄라스 폐허 산책로"] = {
415878,
},
["경주 시간: 안퀴라즈 순환로"] = {
415879,
},
["경주 시간: 울둠 유람로"] = {
415880,
},
["경주 시간: 운고로 분화구 순환로"] = {
415881,
},
["[DNT] Banshee Queen Aura"] = {
415882,
},
["시험용 투사체"] = {
415884,
},
["Remove 1 Out of Sync Stack [DNT]"] = {
415888,
},
["[DNT] Dragon Isles - Sound Enabler- WAR Machine"] = {
415889,
},
["폭탄 투척수"] = {
415893,
415894,
415951,
416725,
},
["파편 확산기"] = {
415896,
416476,
416726,
417227,
},
["(DNT) Shadow Channelling"] = {
415897,
},
["초전자포"] = {
415900,
416556,
416728,
417243,
},
["연발 기관포"] = {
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
["대규모 투명화 연마"] = {
415945,
},
["[DNT] Credit Event"] = {
415950,
},
["Time Slime Prime Combat Start Conversation [DNT]"] = {
415952,
},
["톱니바퀴 나사 측정기 부여 숙련도 막대"] = {
415964,
},
["[PH] Cogs  Area Trigger"] = {
415965,
},
["발드라켄 거품 취소"] = {
415969,
},
["기원사 경고"] = {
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
["라이샌더 신호 보내기"] = {
416036,
},
["암영 파괴"] = {
424065,
},
["꿈꾸는 헌신"] = {
416120,
416122,
416123,
416127,
},
["썩어가는 웅덩이"] = {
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
["불꽃의 연료"] = {
416094,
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
["꿈결쇄도 꿈폭포"] = {
416101,
},
["(DNT) Channel: Amber"] = {
416109,
},
["[DNT] Centaur Site Marker Aura"] = {
416119,
},
["시간의 길 부르기"] = {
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
["지옥나물 덩굴 당기기"] = {
416138,
},
["수확자 - 대화"] = {
416140,
},
["역병 노출"] = {
416142,
},
["Red Eyes [DNT]"] = {
416146,
},
["[DNT] Bloodfeast Aura"] = {
416147,
},
["무한의 수호자 소환"] = {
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
["마귀의 기량"] = {
416183,
},
["[DNT] Meat Missiles"] = {
416187,
},
["전리품 획득 비활성화"] = {
416190,
},
["누더기골렘 덩어리 운반"] = {
416191,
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
["시간 변위됨"] = {
416205,
419648,
},
["균열로 던지기"] = {
416208,
},
["[DNT] Meat Rift Impact"] = {
416211,
},
["무례한 낙서로 뒤덮임"] = {
416214,
},
["[DNT] Send Event: Conversation in Shadow Hold's Lower Floor"] = {
416218,
},
["군주 베인할로우의 영혼석"] = {
416219,
416694,
},
["[DNT] Bloody Time Rift Aura"] = {
416222,
},
["드워프 약제"] = {
419775,
421373,
449197,
458119,
460909,
},
["[DNT] Bloody Rift Explosion"] = {
416226,
},
["시간의 투영"] = {
416231,
},
["견고한 암석"] = {
416233,
},
["Tower - Major Find - Clear All + Despawn [DNT]"] = {
416235,
},
["역사 전개 목격"] = {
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
["RAF2"] = {
416269,
},
["포세이큰의 명예"] = {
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
["사악한 격동"] = {
416341,
},
["[DNT] Book Storm"] = {
416353,
},
["암흑불길 수행사제"] = {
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
["실명의 서리"] = {
416369,
},
["착암기 삽"] = {
416370,
},
["De-Energize Self [DNT]"] = {
416371,
},
["[DNT] Delusion Curse Visual"] = {
416479,
},
["풀려난 지옥불정령"] = {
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
["책장 찢기"] = {
416592,
420230,
},
["자비우스의 계략"] = {
416615,
},
["공포질풍 소환"] = {
416616,
},
["[DNT] Nest Interact"] = {
416617,
},
["파멸의 꽃"] = {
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
["공주 보르퀴스트라자 배우기"] = {
416678,
},
["아누나 배우기"] = {
416693,
},
["팔리브리우스 배우기"] = {
416695,
},
["솜니우스 배우기"] = {
416696,
},
["감정된 물품"] = {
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
["불꽃 심화"] = {
416714,
},
["폭발 지대"] = {
416719,
451755,
},
["[DNT] Slain"] = {
416723,
},
["핏빛 호드 무기"] = {
416731,
},
["위대하고 영광스러운 얼라이언스 무기"] = {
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
["순간이동: 울데로스"] = {
416736,
},
["순간이동: 아제라스"] = {
416737,
},
["순간이동: 아즈퀴로스"] = {
416738,
},
["순간이동: 전쟁터"] = {
416739,
},
["순간이동: 아.제.로.스."] = {
416740,
},
["살점 뜯어내기"] = {
416743,
},
["옭아매는 투척"] = {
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
["고동치는 수정 걷어차기"] = {
416784,
},
["[DNT] Trigger Spot"] = {
416786,
},
["몸풀기 완료"] = {
416787,
},
["수확 횃불 놓기"] = {
416794,
},
["반환된 창"] = {
416795,
416823,
416824,
},
["예비용 수확 횃불"] = {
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
["테러닥스 때리기"] = {
416810,
},
["아이템 제거 - 지옥 솔방울"] = {
416815,
},
["불지옥 학살"] = {
416817,
},
["압도자 폭발"] = {
416819,
},
["[DNT] Ice Block Eject All Passengers"] = {
416821,
},
["[DNT] Exit Ice Block"] = {
416822,
},
["혼돈의 낙인 - 복사"] = {
416829,
416830,
},
["무른 괴수"] = {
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
["경주 시간: 길니아스 승부로"] = {
416839,
},
["경주 시간: 모단 호수 윤환로"] = {
416840,
},
["경주 시간: 이글거리는 활강로"] = {
416841,
},
["경주 시간: 황혼의 공포"] = {
416842,
},
["경주 시간: 저승바람 대회로"] = {
416843,
},
["경주 시간: 엘윈 숲 섬광로"] = {
416844,
},
["경주 시간: 구루바시 기념로"] = {
416846,
},
["경주 시간: 아이언포지 요격로"] = {
416847,
},
["경주 시간: 저주받은 땅 화살로"] = {
416848,
},
["경주 시간: 역병지대 침식로"] = {
416849,
},
["경주 시간: 무법항 격동로"] = {
416850,
},
["경주 시간: 점화등 마을 야간 비행로"] = {
416851,
},
["경주 시간: 크라즈작업장 격동로"] = {
416852,
},
["경주 시간: 붉은마루 산맥 종합로"] = {
416853,
},
["[DNT] Frost Giant Dissolve"] = {
416854,
},
["그림자 저주"] = {
416856,
416864,
416865,
416987,
416988,
417019,
417020,
417224,
417228,
417233,
},
["[DNT] Shadow Fire Cosmetic"] = {
416860,
},
["우상 의자 - 대상 획득"] = {
416866,
},
["빛제련소의 감화"] = {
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
["시간의 길 수리"] = {
416959,
},
["결박된 발키르"] = {
416961,
},
["태어나지 않은 발키르 내려놓기"] = {
416985,
},
["발키르 던지기"] = {
416986,
},
["[DNT] Summon Unborn"] = {
416989,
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
["리스의 변환"] = {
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
["폭주의 칼날"] = {
417033,
417121,
417125,
417248,
},
["재료 게임 - 활성화"] = {
417034,
},
["AI 광역 시전"] = {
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
["재료 게임 활성화 - 취소"] = {
417036,
},
["재료 퀘스트 NPC 소환"] = {
417037,
417070,
420743,
420745,
433985,
433986,
444245,
444246,
469016,
1230669,
1230670,
1246613,
1246615,
1287491,
1287492,
},
["[DNT] Bolvar Exit Vehicle"] = {
417038,
},
["[DNT] Sentinel React"] = {
417047,
},
["선지자의 돌비늘"] = {
417139,
},
["주입된 모래시계"] = {
417140,
},
["달빛내림 예복"] = {
417130,
},
["피랄라스의 분노"] = {
417132,
420564,
},
["모래시계 붙잡기"] = {
417133,
},
["재료 D 추가"] = {
417143,
},
["건조하게 말리기"] = {
417150,
417151,
},
["재료 C 추가"] = {
417163,
},
["재료 B 추가"] = {
417167,
},
["재료 A 추가"] = {
417168,
},
["진행 상황 추적기"] = {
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
["더 많은 바람"] = {
417180,
417181,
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
["수습 사제"] = {
417191,
},
["바람 차단"] = {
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
["단련된 현실 상자"] = {
417205,
},
["불안정한 현실 상자"] = {
417207,
},
["붕괴한 현실 상자"] = {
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
["기본 생성 적 사망"] = {
417221,
},
["Despawn and Scene Cleanup [DNT]"] = {
417222,
},
["[DNT] Shadows Curse Visual"] = {
417232,
},
["사건 전개 목격"] = {
417235,
},
["구옳단의 생선"] = {
417237,
417241,
},
["Spawn Scourge Item [DNT]"] = {
417238,
417239,
},
["문양: 군주 베인할로우의 영혼석 만들기"] = {
417240,
},
["Killed Death Knight You [DNT]"] = {
417244,
},
["멋지게 굽기"] = {
417246,
},
["수상한 거래"] = {
417250,
},
["과일 소환"] = {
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
["이터누스 만나기"] = {
417268,
},
["[DNT] Dowsing - Academy Tutorial"] = {
417270,
},
["[DNT] Spellvis for Nirobin's Specs"] = {
417271,
},
["액체 형상의 두루마리"] = {
417273,
417277,
},
["광신자의 성물함"] = {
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
["또 한 번의... 역사 목격"] = {
417296,
},
["[DNT] Flower Wave"] = {
417298,
417588,
},
["물의 충격"] = {
417301,
451052,
},
["발키르 부르기"] = {
417303,
417333,
},
["[DNT] Dowsing - Tutorial - Zenata Specs Scene"] = {
417306,
},
["시간 일시 정지"] = {
417309,
419298,
},
["[DNT] Revive Ping"] = {
417317,
},
["Academy Tutorial Scene Complete [DNT]"] = {
417318,
},
["얼라이언스에 영광을"] = {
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
["대지 진동 2"] = {
417344,
},
["Waking Dream Visual"] = {
417351,
},
["떠도는 원혼"] = {
417616,
},
["우주 유일"] = {
417360,
},
["Cliffside - Major Find - Clear All + Despawn [DNT]"] = {
417369,
},
["수습 주술사"] = {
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
["텍스트 대화창"] = {
417380,
},
["수습 드루이드"] = {
417382,
},
["수습 성기사"] = {
417383,
},
["어둠의 투척"] = {
417386,
417496,
},
["강화된 은빛 여명회 위임봉"] = {
417391,
},
["[DNT] Cancel Scene"] = {
422946,
},
["수면 시각 효과 파괴 가능 (죽음 동작)"] = {
417399,
},
["짜증의 폭풍 활성화 오라"] = {
417405,
},
["핏빛 맹독"] = {
417406,
417409,
1284208,
1284470,
},
["작별 인사 전달"] = {
417408,
},
["허수아옳"] = {
417417,
417418,
},
["아즈메로스 점액 웅덩이"] = {
417420,
417421,
},
["[DNT] Dream Teleport"] = {
417422,
421619,
},
["진화의 분수"] = {
417423,
},
["[DNT] Peace Phase"] = {
417424,
421497,
},
["정화로"] = {
417426,
417427,
},
["피랄라스의 이빨"] = {
417431,
417446,
},
["대형 지옥나물 덩굴 당기기"] = {
417435,
},
["가시 돋친 경악"] = {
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
["가속의 모래시계"] = {
417452,
417458,
},
["꿈 분쇄"] = {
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
["로스즈켈레스의 지원"] = {
417469,
},
["혹한 강화"] = {
417487,
417488,
},
["마비 돌풍"] = {
417490,
},
["한랭병"] = {
417491,
},
["[DNT]Searing Slam Lockout Aura"] = {
417494,
},
["토양 조사"] = {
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
["먼지로"] = {
417507,
},
["거대한 꿈씨앗"] = {
417508,
417526,
417550,
417867,
},
["스카르딘"] = {
417509,
},
["To Dust (DNT)"] = {
417515,
},
["불에 탐"] = {
417518,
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
["거미 짓밟기!"] = {
417535,
417536,
},
["거미 짓밟기 - 취소"] = {
417538,
},
["[DNT] Ground Check"] = {
417541,
},
["(DNT) Aqir Egg Breaking"] = {
417542,
},
["아제로스의 기수 원시비룡"] = {
417548,
},
["[DNT] Flame Beam"] = {
417551,
421127,
},
["아제로스의 기수 벨로시비룡"] = {
417552,
},
["아제로스의 기수 황야비룡"] = {
417554,
},
["아제로스의 기수 비단비룡"] = {
417556,
},
["Kill Credit: Solve the Mystery"] = {
417558,
418438,
},
["Fire on Eye of Ysera [DNT]"] = {
417559,
},
["탈것 선택"] = {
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
["싸늘한 발"] = {
417568,
},
["지옥 과앙서언옳"] = {
417570,
},
["녹색용혈족 화염 공격 집중"] = {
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
["쇄도하는 물보라 베기"] = {
417586,
},
["시간 변위의 장막"] = {
417593,
419566,
},
["용기병 갈고리"] = {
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
["원시술사 환심 얻기"] = {
417607,
},
["성배 반환"] = {
417608,
},
["한 마리 벌처럼!"] = {
417609,
},
["[DNT] FX Test Spell"] = {
417613,
},
["1분 모래시계"] = {
417618,
},
["침범하는 성장물"] = {
417622,
},
["어둠에 휩싸임"] = {
417623,
417651,
1308499,
},
["얼라이언스 사냥"] = {
417635,
},
["호드 사냥"] = {
417636,
},
["작은 꿈씨앗"] = {
417642,
417643,
417644,
417886,
},
["통통한 꿈씨앗"] = {
417645,
417646,
417647,
417885,
},
["불타는 자연의 군대"] = {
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
["이글거리는 나무정령"] = {
417666,
},
["그슬린 나무정령"] = {
417667,
},
["소생한 나무정령"] = {
417668,
},
["가공할 촉수"] = {
417671,
},
["메뉴 영웅 A"] = {
417672,
},
["거대한 반짝이"] = {
417675,
},
["유기적 혼란 장치"] = {
417678,
},
["[DNT] Send Start Event"] = {
417679,
1263630,
},
["[DNT] Transform Cards"] = {
417681,
},
["아베루스 들어가기"] = {
417682,
},
["[DNT] Hearthstone Card Pile"] = {
417690,
},
["아베루스 나가기"] = {
417693,
},
["오만 소환수 순간이동"] = {
417695,
417696,
},
["너희는 아직 수리가 안 됐다"] = {
417701,
417721,
},
["[DNT]DOES NOT WORK Closing Portal"] = {
417707,
},
["Grant Kill Credit"] = {
417708,
},
["사려 깊고 진솔한 거래"] = {
417709,
},
["떠오르는 빛, 몰락하는 밤"] = {
417712,
},
["떠오르는 빛, 몰락하는 밤 - 낮"] = {
417714,
},
["떠오르는 빛, 몰락하는 밤 - 밤"] = {
417715,
},
["철퍽!"] = {
417718,
},
["Mount, Flying - Proto-Dragon, fire [DNT]"] = {
417720,
},
["수정 망막 렌즈"] = {
417722,
},
["기술탐지기 막대"] = {
417728,
},
["자동 조정 중..."] = {
417729,
},
["호박석 발사기 2000 - 특허 출원 중"] = {
417732,
},
["거대한 꿈씨앗 기여"] = {
417734,
},
["외상 탕감"] = {
417739,
},
["에메랄드 이슬방울 기여"] = {
417746,
422824,
},
["휘몰이"] = {
417748,
},
["숨기기 A"] = {
417756,
},
["살점 적출기 3000"] = {
417763,
417765,
417767,
417770,
},
["[DNT]Vapor Lord Power Bar Color"] = {
417766,
},
["고글 제거"] = {
417768,
417844,
},
["[DNT]Dreadstalker Power Bar"] = {
417769,
},
["시간 절약기"] = {
417776,
417842,
418093,
418176,
419928,
420114,
},
["표류 기지"] = {
417779,
},
["특대형 자석"] = {
417781,
417813,
},
["공포를 정의하는 강타"] = {
417782,
},
["[DNT]Druid Portal Kill Credit"] = {
417783,
},
["토양 신호 - 하급"] = {
417787,
},
["토양 신호 - 상급"] = {
417788,
},
["수확의 고통"] = {
417791,
},
["생명력 20% 미만"] = {
417801,
},
["숨기기 B"] = {
417810,
},
["숨기기 C"] = {
417811,
},
["시간의 요술쟁이"] = {
417814,
},
["Item Push - Sundered Shackles Key [DNT]"] = {
417817,
},
["숨기기 A 취소"] = {
417818,
},
["숨기기 B 취소"] = {
417819,
},
["숨기기 C 취소"] = {
417820,
},
["숨기기 D"] = {
417821,
},
["숨기기 E"] = {
417822,
},
["숨기기 F"] = {
417823,
},
["숨기기 G"] = {
417824,
},
["숨기기 H"] = {
417825,
},
["숨기기 I"] = {
417826,
},
["숨기기 J"] = {
417827,
},
["숨기기 D 취소"] = {
417828,
},
["숨기기 E 취소"] = {
417829,
},
["숨기기 F 취소"] = {
417830,
},
["숨기기 G 취소"] = {
417831,
},
["숨기기 H 취소"] = {
417832,
},
["숨기기 I 취소"] = {
417833,
},
["되돌리기 방해받음"] = {
417834,
},
["숨기기 J 취소"] = {
417835,
},
["래시온의 수행단"] = {
417837,
417841,
},
["표류한 닻"] = {
417839,
},
["꽃가루 범벅"] = {
417846,
},
["꽃가루 전달"] = {
417847,
},
["깊은 꿈"] = {
417861,
},
["Aiding the Accord - Time Rifts - Quest Complete [DNT]"] = {
417862,
},
["보관함 활성화"] = {
417863,
},
["(DNT) Darkness"] = {
417864,
},
["돌발 과성장물"] = {
417873,
},
["A 정리"] = {
417874,
432370,
},
["Time Bubble Visual [DNT]"] = {
417878,
},
["2분 모래시계"] = {
417902,
},
["5분 모래시계"] = {
417903,
},
["티르의 수호병의 축복"] = {
417904,
},
["10분 모래시계"] = {
417906,
},
["30분 모래시계"] = {
417909,
},
["60분 모래시계"] = {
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
["꿈씨앗 활성화"] = {
417921,
},
["(DNT) Light"] = {
417923,
},
["질서 주입의 강타"] = {
417932,
417933,
},
["B 정리"] = {
417935,
432371,
},
["진홍빛 종말"] = {
417937,
},
["용맹의 분노"] = {
417938,
418568,
418569,
418570,
418571,
418572,
},
["메아리치는 티르의 돌"] = {
418115,
418127,
418268,
418291,
},
["광전사의 돌진"] = {
417940,
417941,
},
["Gerithus channel on fire attack [DNT]"] = {
417942,
},
["[DNT] Change Bear Name"] = {
417943,
},
["꽃 주변"] = {
417946,
},
["C 정리"] = {
417947,
432372,
},
["10.0.7 - promo - WAR Machine - TOY - Dissolve In"] = {
417951,
},
["열기 차단"] = {
417980,
417981,
422656,
422659,
},
["Minor Find - Only Extra Action Area Triggers [DNT]"] = {
417986,
},
["미약한 열기"] = {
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
["취득물 감정"] = {
418013,
},
["복귀"] = {
418014,
},
["파멸의 인도자의 타락"] = {
418024,
},
["새끼 가시뿔"] = {
418955,
},
["파수꾼의 부름"] = {
418031,
},
["Kill Credit: Grapple Used [DNT]"] = {
418035,
},
["구옳단"] = {
418939,
},
["지퍼스"] = {
418931,
},
["학살로봇 9000"] = {
418905,
},
["메뉴 희귀 A"] = {
418042,
},
["메뉴 일반 A"] = {
418043,
},
["네룹이"] = {
418904,
},
["일반 유인기"] = {
418052,
},
["영웅 유인기"] = {
418053,
},
["희귀 유인기"] = {
418055,
},
["메뉴 희귀 B"] = {
418064,
},
["메뉴 영웅 B"] = {
418066,
},
["메뉴 일반 B"] = {
418067,
},
["메뉴 희귀 C"] = {
418068,
},
["서판 탁본"] = {
418069,
},
["메뉴 영웅 C"] = {
418070,
},
["메뉴 일반 C"] = {
418072,
},
["부서진 미래의 거울"] = {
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
["꿈 던지기"] = {
418096,
},
["꿈잡이의 힘"] = {
418097,
},
["완전 분쇄"] = {
418099,
},
["꿈 수집가"] = {
418100,
},
["강력한 마나"] = {
418101,
},
["시간의 허점"] = {
418148,
},
["기여"] = {
418104,
418175,
418214,
418215,
418300,
},
["Nathanos Portal [DNT]"] = {
418106,
},
["방어 담당 피해 선택"] = {
418116,
},
["화폐 알림"] = {
418117,
418118,
},
["Current Target - Reward World Text [DNT]"] = {
418130,
},
["얼라이언스에 영광을!"] = {
418137,
418152,
},
["주요 선택"] = {
418141,
},
["이 힘은 내가 취하겠다"] = {
418145,
},
["Self - Reward World Text [DNT]"] = {
418146,
429425,
1235310,
1235474,
1240299,
1240515,
},
["톱날 폭풍"] = {
418159,
418160,
418162,
418171,
},
["Minor Find Tutorial Energize Area Trigger [DNT]"] = {
418165,
},
["생명쇄도자"] = {
418166,
},
["생명쇄도"] = {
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
["꿈으로의 낙하"] = {
418203,
},
["Summon Dream Creature 1 [DNT]"] = {
418205,
},
["Force Cast Summon [DNT]"] = {
418206,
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
["버들 인간의 보호"] = {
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
["스프루스크라운 기다리기"] = {
418270,
},
["수확의 쐐기"] = {
419769,
419809,
419811,
419812,
},
["만개화"] = {
430459,
},
["Override Aura DNT"] = {
418273,
466756,
467107,
467116,
},
["고문의 징표"] = {
418274,
418290,
},
["시간의 자물쇠 부수기"] = {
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
["가로쉬 헬스크림 회상"] = {
418306,
},
["주문 받았습니다!"] = {
418317,
},
["보급 중"] = {
418332,
},
["꿈결가루"] = {
425311,
},
["시간벼림 망치"] = {
418340,
},
["메뉴 영웅 D"] = {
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
["꿈결쇄도"] = {
418351,
},
["메뉴 영웅 E"] = {
418352,
},
["메뉴 희귀 D"] = {
418353,
},
["메뉴 희귀 E"] = {
418354,
},
["메뉴 일반 D"] = {
418355,
},
["메뉴 일반 E"] = {
418356,
},
["보핀스"] = {
418416,
},
["여세 몰이"] = {
418359,
418361,
},
["비 소환"] = {
418399,
422616,
},
["Summon Rain [DNT]"] = {
418400,
},
["D 정리"] = {
418401,
432373,
},
["불의 땅의 은혜"] = {
418402,
418403,
423050,
423052,
},
["Cancel: Rain [DNT]"] = {
418404,
},
["거품 터뜨리기"] = {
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
["대상 빛"] = {
418419,
},
["[DNT]Calamitous Strike"] = {
418421,
},
["쪽지 건네기"] = {
418422,
419099,
},
["Tutorial - Major Find JUST Excavation Area Trigger [DNT]"] = {
418429,
},
["E 정리"] = {
418432,
432374,
},
["강화된 지옥폭풍"] = {
418453,
418455,
1279575,
},
["꿈의 육성"] = {
418478,
418482,
},
["덩어리 내려놓기"] = {
418479,
},
["흘러내리는 빛"] = {
418499,
},
["도서관 불꽃"] = {
418502,
},
["Tutorial - Major Find - Clear All + Despawn [DNT]"] = {
418504,
},
["Assign Kill Credit to Player Target ONLY - Points 0 [DNT]"] = {
418512,
},
["우상 바라보기 대상"] = {
418517,
465853,
},
["[DNT] Start Scene"] = {
418519,
1223954,
1233371,
1281513,
},
["끓어오르는 파편"] = {
418522,
},
["[DNT]Make Druids Attack Player"] = {
418529,
},
["[DNT] Summon Unborn - Own Dest"] = {
418530,
},
["내장 강타"] = {
418532,
429346,
430482,
},
["폭발 껍질"] = {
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
["2등분"] = {
418573,
418577,
},
["4등분"] = {
418580,
418581,
},
["모래 회전베기"] = {
418588,
},
["Assign Kill Credit to Player and Group - Points 0 [DNT]"] = {
418596,
},
["시간의 점액"] = {
418602,
418603,
},
["이로운 위습"] = {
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
["광적인 헌신"] = {
418621,
},
["몰아치는 아래턱"] = {
418622,
418623,
},
["F 정리"] = {
418626,
432375,
},
["메뉴 영웅 F"] = {
418627,
},
["메뉴 일반 F"] = {
418628,
},
["메뉴 희귀 F"] = {
418629,
},
["꿈결쇄도 천둥탄력"] = {
418630,
418631,
418633,
418638,
},
["시전 취소"] = {
418643,
},
["균열 질병"] = {
418644,
1252908,
},
["꿈결쇄도 분노꽃"] = {
418652,
},
["소생한 가시덤불 방벽"] = {
418653,
},
["그슬린 가시덤불"] = {
418655,
},
["꿈결쇄도 까치"] = {
418656,
},
["작열하는 가시덤불"] = {
418657,
},
["Soulstone CD Clear [DNT]"] = {
418678,
},
["[DNT] Departed Camp Credit"] = {
418679,
},
["꿈결쇄도 도우미"] = {
418694,
418699,
},
["로오크 타기"] = {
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
["G 정리"] = {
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
["메뉴 일반 G"] = {
418727,
},
["메뉴 희귀 G"] = {
418729,
},
["메뉴 영웅 G"] = {
418730,
},
["Arzaal Guardian [DNT]"] = {
418731,
418732,
426049,
},
["갈라지는 광선"] = {
418733,
},
["A 귀속"] = {
418741,
},
["B 귀속"] = {
418742,
},
["C 귀속"] = {
418743,
},
["꿈결쇄도 학습"] = {
418744,
},
["D 귀속"] = {
418745,
},
["E 귀속"] = {
418746,
},
["F 귀속"] = {
418747,
},
["G 귀속"] = {
418748,
},
["H 귀속"] = {
418749,
},
["I 귀속"] = {
418750,
},
["J 귀속"] = {
418752,
},
["강력한 자장가"] = {
418754,
418756,
418759,
424613,
424682,
424683,
},
["변이 차단"] = {
418760,
},
["꿈결쇄도 녹색방랑자"] = {
418769,
418770,
418777,
418786,
419077,
},
["[DNT] Summon T0 - Aura"] = {
418771,
},
["H 정리"] = {
418780,
432377,
},
["I 정리"] = {
418781,
432378,
},
["J 정리"] = {
418782,
432380,
},
["메뉴 희귀 H"] = {
418785,
},
["메뉴 일반 H"] = {
418789,
},
["메뉴 영웅 H"] = {
418799,
},
["Private Conversation and Send Event [DNT]"] = {
418809,
},
["꿈결쇄도 고독한 늑대"] = {
418810,
},
["[DNT] Play Whelp Racing Client Scene"] = {
418811,
},
["자급자족"] = {
418813,
418814,
418834,
418838,
},
["잃어버린 시간의 유물"] = {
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
["메뉴 희귀 I"] = {
418839,
},
["꿈결쇄도 무리 사냥꾼"] = {
418842,
},
["Grant Pedgi's Sunglasses [DNT]"] = {
418845,
},
["전투사의 판금 용구 가방"] = {
418851,
},
["전투사의 판금 장비 가방"] = {
418852,
},
["전투사의 판금 방어구 가방"] = {
418853,
},
["전투사의 통바지"] = {
418854,
},
["전투사의 사슬 용구 가방"] = {
418855,
},
["전투사의 사슬 장비 가방"] = {
418856,
},
["전투사의 사슬 방어구 가방"] = {
418858,
},
["전투사의 가죽 복장 가방"] = {
418862,
},
["전투사의 가죽 용구 가방"] = {
418863,
},
["전투사의 가죽 장비 가방"] = {
418864,
},
["전투사의 가죽 방어구 가방"] = {
418865,
},
["전투사의 천 용구 가방"] = {
418868,
},
["전투사의 천 장비 가방"] = {
418869,
},
["전투사의 천 방어구 가방"] = {
418870,
},
["메뉴 영웅 I"] = {
418873,
},
["승리의 스컬지 휘장"] = {
418875,
},
["역병에 물든 지팡이"] = {
418889,
},
["질서 동력식 기계검"] = {
418901,
},
["강경론자의 판금 용구 가방"] = {
418908,
},
["강경론자의 판금 장비 가방"] = {
418909,
},
["강경론자의 판금 방어구 가방"] = {
418910,
},
["강경론자의 통바지"] = {
418911,
},
["강경론자의 사슬 복장 가방"] = {
418912,
},
["강경론자의 사슬 용구 가방"] = {
418913,
},
["강경론자의 사슬 장비 가방"] = {
418914,
},
["강경론자의 사슬 방어구 가방"] = {
418915,
},
["강경론자의 가죽 용구 가방"] = {
418919,
},
["강경론자의 가죽 장비 가방"] = {
418920,
},
["강경론자의 가죽 방어구 가방"] = {
418921,
},
["강경론자의 천 용구 가방"] = {
418926,
},
["강경론자의 천 장비 가방"] = {
418927,
},
["강경론자의 천 방어구 가방"] = {
418928,
},
["집중된 시선"] = {
418932,
},
["지옥불 마법막대"] = {
418933,
},
["서리첨탑"] = {
418940,
},
["결함 제거 도구"] = {
418952,
},
["메뉴 일반 I"] = {
418963,
},
["Time-Soaked Aura [DNT]"] = {
418964,
},
["잃어버린 시간의 유물 내려놓기"] = {
418965,
},
["공동체 의식"] = {
418966,
418970,
},
["[DNT]Cancel All Whelp Daycare Fetch Finale Convos"] = {
418968,
},
["[DNT] Kill Credit - Delay"] = {
418971,
},
["메뉴 희귀 J"] = {
418979,
},
["메뉴 영웅 J"] = {
418982,
},
["Quest - Downbeat Data - Abandon or Complete [DNT]"] = {
418983,
},
["메뉴 일반 J"] = {
418984,
},
["신속한 추적"] = {
418986,
},
["Ping Owlbear Cub [DNT]"] = {
418987,
},
["버들 인간의 저주"] = {
418990,
},
["[DNT] Q03 - Dummy Aura"] = {
418998,
},
["모래 보호막"] = {
418999,
},
["Fel Magic [DNT]"] = {
419049,
},
["불타는 맹독"] = {
419054,
},
["군주 베인할로우 오만 신호"] = {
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
["제1관리자의 칙령"] = {
419075,
},
["꿈결쇄도 수호자"] = {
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
["자세 취소"] = {
419085,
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
["승자 - 자세 c"] = {
419098,
},
["Winner - Pose 1h"] = {
419101,
},
["[DNT] Kill Credit: Lord Hel'nurath Slain"] = {
419108,
},
["대천사의 점증"] = {
419110,
},
["[DNT] RTC: Cinematic Canceled or Completed"] = {
419111,
},
["[DNT] Kill Credit: Lysander Protected"] = {
419112,
},
["TBB 장면 재생 [미사용]"] = {
419120,
},
["빗발치는 화염"] = {
439986,
440473,
},
["Brew Barrel Cosmetic [DNT]"] = {
419131,
},
["Rolling Barrel Cosmetic [DNT]"] = {
419133,
},
["시간의 길 수축"] = {
419136,
},
["[DNT] Kill Credit: Portal Closed"] = {
419137,
},
["[DNT] Exit Boss Instance Aura"] = {
419138,
},
["영광스러운 선봉대 - 소리 한정"] = {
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
["힐난의 외침"] = {
419157,
},
["[DNT] Teleport: To Moonwell"] = {
419159,
},
["꿈의 불꽃 만들기"] = {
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
["정의로운 감화"] = {
419179,
},
["[DNT] Quantum Teleport: Location 004"] = {
419180,
},
["[DNT] Summon T2 - Aura"] = {
419192,
},
["TTT 장면 재생 [미사용]"] = {
419193,
},
["꿈결쇄도 속삭임"] = {
419195,
},
["표시하기"] = {
419197,
},
["위습 방랑자"] = {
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
["새끼용 탁아소 잠금 해제"] = {
419215,
},
["[DNT] Fel Corrupted You"] = {
419218,
},
["영혼석 파괴"] = {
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
["일시 정지 해제!"] = {
419228,
419319,
},
["[DNT] EAB Spot Unpause"] = {
419233,
419318,
},
["분석 모드"] = {
419234,
423560,
},
["꿈결쇄도 과성장"] = {
419236,
},
["Throw Forge Ember [DNT]"] = {
419238,
},
["꿈꾸는 바람"] = {
419239,
},
["지옥 난타"] = {
419241,
},
["아제로스 기록 보관소"] = {
419242,
},
["Ironus Reforges [DNT]"] = {
419243,
},
["Fish Guardian [DNT]"] = {
419245,
},
["용감한 잉어"] = {
419246,
},
["Sword Visual [DNT]"] = {
419250,
},
["Holding Tongs [DNT]"] = {
419251,
},
["용기의 거품"] = {
419253,
419948,
419951,
},
["이세라의 수호물"] = {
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
["대족장의 분쇄"] = {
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
["화재 훈련 활성화"] = {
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
["목록 제공"] = {
419325,
},
["무질서의 보루"] = {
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
["지옥불 분쇄"] = {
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
["용 조련술 대상"] = {
419371,
1235384,
},
["Ping Treant [DNT]"] = {
419372,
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
["제공권"] = {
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
["숨기기 K"] = {
419397,
},
["숨기기 L"] = {
419398,
},
["숨기기 M"] = {
419399,
},
["숨기기 N"] = {
419400,
},
["숨기기 O"] = {
419401,
},
["숨기기 P"] = {
419402,
},
["숨기기 Q"] = {
419403,
},
["숨기기 R"] = {
419404,
},
["숨기기 S"] = {
419406,
},
["숨기기 T"] = {
419407,
},
["숨기기 K 취소"] = {
419408,
},
["전장의 열기"] = {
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
["이글거리는 보복"] = {
419429,
420337,
420420,
},
["[DNT]Lethka Leaves"] = {
419431,
},
["용암의 샘"] = {
419436,
},
["[DNT]Buri Flies Away to RTC"] = {
419438,
},
["Move Crystal [DNT]"] = {
419443,
},
["횃불 알림"] = {
419452,
},
["오딘 대면"] = {
419454,
419887,
},
["Trigger Spell and Cancel Auras, conditioned [DNT]"] = {
419456,
424358,
},
["육체의 굴욕"] = {
419457,
419465,
419468,
419469,
},
["꿈결쇄도 응축물"] = {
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
["악마의 보복"] = {
419473,
},
["Ping Fyrakk [DNT]"] = {
419474,
},
["Dragon Breath at Gardener [DNT]"] = {
419484,
},
["자연의 보루"] = {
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
["SL 도입부"] = {
419518,
},
["DF 도입부"] = {
419519,
},
["[DNT] Done"] = {
419522,
444463,
},
["정화의 뿌리"] = {
419537,
419538,
419559,
419561,
},
["꿈결쇄도 가시망토"] = {
419530,
419535,
419563,
},
["[DNT]Vyranoth Breadcrumb Exit"] = {
419531,
},
["무한의 차의 풍미"] = {
419536,
},
["[DNT]Ping Vyranoth to Appear"] = {
419541,
},
["[DNT]Trash the Camp Kill Credit Spell Game Object"] = {
419545,
},
["멜리의 시간측정기+++ 아이템 만들기 [미사용]"] = {
419551,
},
["[DNT]Boss Battle Ping Vyranoth Leave"] = {
419553,
},
["[DNT]Flame Prison Kill Credit"] = {
419556,
},
["멜리의 시간측정기+++ 아이템 제거 [미사용]"] = {
419557,
},
["시각효과 정리"] = {
419558,
},
["냥이 출현!"] = {
419560,
419562,
},
["대장기술 오라 [미사용]"] = {
419564,
},
["녹은 광석 가공 (드워프 남성) [미사용]"] = {
419565,
},
["광고 추가"] = {
419568,
419592,
427149,
},
["바텐더 블롭 시각 오라 [미사용]"] = {
419570,
},
["[DNT] Research Familiar - Missile Test"] = {
419585,
},
["Conversation Trigger"] = {
419593,
},
["[미사용] 새끼용 소환"] = {
419597,
419605,
419613,
419620,
419622,
},
["[미사용] 새끼용 소환 유지"] = {
419598,
419606,
419614,
419621,
419623,
},
["화산 소환"] = {
419601,
},
["광전사의 건틀릿"] = {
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
["[미사용] 기력 UI 표시"] = {
419628,
},
["[미사용] 불 + 연기 지면 무늬 - 정신집중 시각 효과"] = {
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
["공허 광선 집중"] = {
419646,
},
["Kill Credit - Small [DNT]"] = {
419650,
433414,
},
["Kill Credit - Big [DNT]"] = {
419651,
},
["옛 붉은십자군 수도원"] = {
419654,
},
["[DNT] Soulstone Three  Cooldown"] = {
419655,
},
["붉은십자군 열쇠"] = {
419657,
},
["초고속 구조물 건설"] = {
419674,
419701,
419706,
419707,
419708,
419842,
419861,
420180,
},
["[DNT] Inside Light"] = {
419676,
},
["끝내주는 마네킹"] = {
419682,
419683,
},
["충격파 폭탄"] = {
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
["장비"] = {
419696,
419717,
},
["머리"] = {
419700,
419711,
419735,
419756,
420019,
420041,
420043,
420045,
},
["비라노스 변신"] = {
419703,
419705,
419712,
419713,
},
["블롱 폭탄 소환"] = {
419714,
419721,
},
["복장: 포세이큰 용사의 부가 의상"] = {
419716,
},
["Scene Cleanup [DNT]"] = {
419718,
},
["Unpause and Cleanup [DNT]"] = {
419719,
},
["밤의 요새로 통하는 시간 차원문"] = {
419720,
},
["밤의 요새 시나리오 나가기"] = {
419725,
},
["Default Stance"] = {
419729,
},
["가금류 문제"] = {
419730,
1257208,
1257777,
},
["밤의 요새 시나리오 완료"] = {
419733,
},
["산레인 아뮬렛"] = {
419738,
},
["신비한 바나나"] = {
419741,
419831,
},
["증기 구름"] = {
419821,
},
["[DNT] Cosmetic Visuals"] = {
419745,
1257186,
},
["서두르기"] = {
419748,
},
["조율된 탄약"] = {
419755,
},
["누오 신호"] = {
419757,
},
["어깨"] = {
419762,
419764,
419766,
419767,
420063,
420064,
420065,
420066,
},
["[DNT] Soulstone Focus Cosmetic"] = {
419765,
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
["붉은 탄환"] = {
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
["시착!"] = {
419806,
420177,
},
["[DNT]Big Banana Missile Target Stalker"] = {
419808,
},
["복장: 무한의 수행사제의 예복"] = {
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
["청동 탄환"] = {
419850,
},
["주입 사격: 기본"] = {
419853,
},
["[DNT] Moon Pool"] = {
419854,
},
["음료 들이켜기"] = {
419855,
},
["순간이동 폭탄"] = {
419862,
419864,
},
["삽 수리"] = {
419869,
},
["번개 질주"] = {
419870,
461590,
},
["삽 꽂기"] = {
419874,
},
["청동 메아리 오라"] = {
419878,
},
["주입 사격"] = {
419883,
},
["[DNT] Smoldering Bulb Visual"] = {
419884,
},
["장비 융해 폭탄"] = {
419885,
419901,
},
["[DNT] Extingiushed Bulb Visual"] = {
419886,
},
["바나나 껍질"] = {
419893,
419896,
419898,
419899,
},
["[DNT] Update Interactions - Bulb"] = {
419904,
},
["복귀 플레이어"] = {
419907,
},
["회전!"] = {
419908,
419927,
},
["[DNT] Summon Rocks"] = {
419909,
419910,
419915,
},
["들어올리기"] = {
419911,
1225014,
1233793,
1311785,
},
["바위 파편 운반 중"] = {
419914,
},
["복귀 플레이어 (일시적)"] = {
419916,
},
["바위 파편 투척"] = {
419918,
},
["[DNT] Destroy Soulstone"] = {
419922,
},
["행동 방해"] = {
419925,
},
["[DNT] Time Rift Body Catcher Perimeter Area Trigger Visual"] = {
419932,
},
["[DNT] Chronoforged Hammer Ironus"] = {
419933,
},
["티르홀드를 향하여"] = {
419937,
},
["[DNT] Despawn Boulders"] = {
419939,
},
["꽥꽥!"] = {
419940,
420409,
424323,
1257209,
},
["날개 달린 칼날"] = {
419952,
},
["책 분류"] = {
419958,
419961,
419963,
419968,
},
["Frozen [DNT]"] = {
419965,
},
["보급품 공급"] = {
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
["디스코 폭탄"] = {
419992,
419995,
419996,
1256658,
1256660,
1256661,
},
["무법자 노략꾼"] = {
420008,
1256544,
},
["Kill Credit for Optional Item Use [DNT] - UNUSED"] = {
420014,
},
["꿀꺽 단지"] = {
420017,
420018,
1256656,
1256657,
},
["[DNT] Time Rifts Complete Cooldown Aura"] = {
420021,
},
["4중 로켓"] = {
420023,
420024,
420025,
1256652,
1256653,
1256654,
},
["양동이 보유"] = {
420026,
},
["[DNT] Begin Scenario"] = {
420031,
},
["바나나 격돌"] = {
420033,
},
["새끼 포식"] = {
420035,
420060,
},
["피랄라스 장착"] = {
420036,
},
["숲 벌목기"] = {
420038,
},
["쿼큰의 격노"] = {
420039,
420093,
1257207,
1257212,
},
["세나리온 연고"] = {
420050,
},
["절개술"] = {
420051,
},
["Checkpoint 1 Aura [DNT]"] = {
420076,
},
["정복의 훈장"] = {
420078,
432160,
455075,
471865,
1263647,
1317434,
},
["핏빛 포만감"] = {
420079,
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
["잃어버린 시간의 나 찾기"] = {
420098,
},
["반쯤 형성된 꿈"] = {
420105,
},
["옷가지 던지기!"] = {
420116,
420172,
420173,
},
["지식의 확산"] = {
420118,
420325,
420327,
},
["점액 응집"] = {
420175,
},
["[DNT] Chest Cosmetic"] = {
420126,
},
["[DNT]Ping Vyranoth to leave Defector Camp"] = {
420127,
},
["점심 배달"] = {
420135,
420140,
435801,
},
["점심 배달!"] = {
420139,
420272,
},
["굴"] = {
420141,
420142,
420145,
420146,
429824,
429828,
429837,
451075,
451076,
451078,
451079,
},
["고고학적으로 중요한 돌멩이"] = {
420143,
},
["수집한 파편"] = {
420155,
},
["DNT]Remove Override Spel Aura Barrier"] = {
420156,
},
["추적자 변형"] = {
420160,
1261167,
},
["[DNT]Vapor Lord Power Bar"] = {
420161,
},
["쇄도하는 물결"] = {
420163,
420270,
},
["Throw Rock [DNT]"] = {
420168,
},
["[미사용] 플린의 권총"] = {
420178,
},
["불안정한 발명품"] = {
420185,
420186,
},
["기생체"] = {
420188,
420190,
},
["적대적"] = {
420193,
},
["[DNT] Hallowed Darkness Cosmetic"] = {
420194,
},
["[미사용] 상호작용 갱신"] = {
420198,
420208,
420209,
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
["기생체 출현"] = {
420201,
},
["소환 초읽기"] = {
420204,
},
["[DNT] Hallow - Phase Check - Foci One"] = {
420214,
},
["[DNT] Secret Complete"] = {
470796,
471715,
},
["[미사용] 태어나지 않은 발키르 소환"] = {
420227,
},
["[미사용] 고기 소환"] = {
420228,
},
["태양불길"] = {
420238,
428673,
},
["별 파편"] = {
424945,
},
["양초"] = {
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
["비명 수확"] = {
420251,
},
["점심 시간"] = {
420255,
},
["점심 시간 끝"] = {
420261,
},
["Throw Food [DNT]"] = {
420265,
420278,
},
["비정상적인 배양"] = {
420569,
},
["빈 그릇 내려놓기"] = {
420268,
424547,
},
["티르 복원"] = {
420269,
},
["[TAC]"] = {
420271,
},
["[DNT] Cancel Auras/Summons"] = {
420273,
},
["주술사 지속효과"] = {
420276,
},
["[DNT] Bee Haw"] = {
420280,
420909,
},
["자작덤불 타기"] = {
420294,
},
["절단의 돌풍"] = {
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
["비료 퍼뜨리기"] = {
420324,
420328,
},
["흘러내리는 불씨"] = {
420326,
420331,
},
["[DNT] Plant Jokes - Set 1 - Random"] = {
420333,
},
["주기적인 적 재생성"] = {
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
["브론즈비어드 정신"] = {
420349,
},
["[DNT] Kill Cultist"] = {
420354,
},
["부글거리는 혈암날개"] = {
420356,
},
["[DNT] Summon Daughter"] = {
420364,
420523,
},
["부식성 탈환"] = {
420374,
420376,
421361,
},
["Blackened Bulb Visual"] = {
420375,
},
["도토리 세례"] = {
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
["얼음 공"] = {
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
["불꽃꼬리 충돌"] = {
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
["자작가시털"] = {
420441,
426403,
},
["빙하의 진눈깨비"] = {
420442,
},
["[DNT] 10.2.0 Mount Unlock - Stage 1 -> Stage 2 Tracking Quest Timer (SMART)"] = {
420447,
},
["떨어지는 고드름"] = {
420468,
},
["가시덤불 강타"] = {
420475,
420827,
422347,
422367,
422369,
},
["형언할 수 없는 저주"] = {
420488,
},
["10.2.0 Mount Unlock - Dewy Sapling Cosmetic - Stage 3+"] = {
420491,
},
["무자비한 생물 생성"] = {
420494,
},
["드루이드 보호"] = {
420496,
},
["고대의 발구르기"] = {
420500,
},
["Area Trigger Visual [DNT]"] = {
420505,
453107,
},
["넘쳐흐르는 불길"] = {
420509,
459938,
},
["녹화 사업"] = {
420511,
},
["수호하는 고대정령"] = {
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
["믿음직한 채찍"] = {
420530,
421285,
450443,
},
["옹이뿌리 공격"] = {
420534,
},
["불타오르는 추격"] = {
420544,
420545,
420546,
420548,
420549,
424353,
},
["꽃차례"] = {
422615,
422819,
428112,
429087,
429127,
429150,
430525,
},
["구름노래 공격"] = {
420559,
},
["딱총가지 공격"] = {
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
["자세라 마력 충전"] = {
420573,
},
["자세라 시작 마력"] = {
420574,
461582,
},
["파멸의 재배"] = {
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
["드루이드 토템의 대상으로 지정됨"] = {
420587,
},
["드루이드 토템 흡수 투사체"] = {
420591,
424761,
},
["[DNT] Druid Totem Energy Release 1. Periodic Trigger"] = {
420614,
},
["혼돈의 시력 상실"] = {
420615,
},
["정화 연고"] = {
421380,
434854,
434855,
452552,
},
["에메랄드 당기기"] = {
420617,
425413,
},
["[DNT] 10.2.0 Mount Unlock - Q3 Complete - Play Scene"] = {
420621,
},
["[DNT] 10.2.0 Mount Unlock - Q3 Complete - Scene Complete (SMART)"] = {
420622,
},
["비늘축전 보주"] = {
420624,
},
["메뉴 희귀 K"] = {
420627,
},
["메뉴 영웅 K"] = {
420628,
},
["메뉴 일반 K"] = {
420629,
},
["K 정리"] = {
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
["숨기기 L 취소"] = {
420641,
},
["L 귀속"] = {
420642,
},
["K 귀속"] = {
420643,
},
["Firehawk Breath [DNT]"] = {
420647,
},
["도적 물약"] = {
420653,
},
["[DNT]  Prologue Skip Prompt"] = {
420654,
},
["Trigger Treasure check"] = {
420658,
},
["음산한 거푸집"] = {
420677,
426011,
},
["유독한 개화"] = {
422130,
426402,
},
["연속체"] = {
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
["뇌우의 바람"] = {
420680,
},
["곡괭이 내던지기"] = {
420695,
421037,
421042,
421043,
421046,
},
["혼돈 변이"] = {
420698,
},
["10.2.0 Mount Unlock - Dewy Sapling Cosmetic - Stage 2"] = {
420699,
},
["구렁 나가기"] = {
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
["화염은 어둠으로, 어둠은 화염으로"] = {
420724,
},
["포들링 창"] = {
420727,
422631,
},
["삼키는 불길"] = {
420731,
},
["멈출 수 없는 기염"] = {
420734,
},
["[DNT] Teleport Near Suzannah"] = {
420735,
420736,
},
["불안정한 충전물"] = {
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
["L 정리"] = {
420757,
432381,
},
["메뉴 일반 L"] = {
420763,
},
["메뉴 영웅 L"] = {
420764,
},
["메뉴 희귀 L"] = {
420765,
},
["구렁 입구"] = {
420779,
},
["구렁 도착"] = {
420780,
},
["Scenario Ready Prompt (DNT)"] = {
420800,
420801,
},
["Delves Arrival Debug"] = {
420809,
},
["데스윙의 영향력"] = {
420821,
},
["제작 창: 이드위어드의 기록 놓기"] = {
420824,
},
["넘치는 아군"] = {
420826,
420837,
420838,
420842,
420852,
},
["나무주먹 강타"] = {
420828,
424937,
},
["꾸물거리는 불길"] = {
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
["자연 시전 (전체)"] = {
420836,
},
["Change Creature Display [DNT]"] = {
420839,
466139,
},
["요정용 생성"] = {
420841,
},
["[DNT] Despawn Events"] = {
420844,
},
["괴이의 변화"] = {
447485,
447545,
456836,
},
["꿈올빼미 부르기"] = {
420851,
},
["알렉스트라자 부르기"] = {
420864,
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
["FBB 장면 재생 [미사용]"] = {
420870,
},
["컷신 FBB 이후 정리 [미사용]"] = {
420871,
},
["나무정령 공포"] = {
420874,
},
["Summon Lilian"] = {
420880,
420887,
421845,
421846,
},
["혼미한 강타"] = {
420895,
},
["[DNT] Hide Suzannah and Thomas"] = {
420897,
},
["[DNT] Whelp Racing Tracking Aura"] = {
420905,
},
["녹빛의 비"] = {
420907,
422597,
},
["[DNT] Hold Your Horses"] = {
420916,
},
["파쇄의 폭발"] = {
420925,
422752,
},
["[DNT] Prevent Soulstone Interaction"] = {
420927,
420928,
},
["범람하는 불의 땅"] = {
420930,
420933,
420934,
421047,
421049,
421142,
422096,
},
["밀랍 덩어리"] = {
420932,
426941,
456441,
},
["[DNT] Nymue Effects"] = {
420936,
},
["가차 없는 세례"] = {
420937,
421189,
421190,
},
["[DNT] Cancel Summon Daughter"] = {
420943,
423541,
},
["천둥의 충격"] = {
420966,
},
["쇄도하는 증식물"] = {
420977,
423858,
424481,
424598,
429829,
429891,
429981,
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
["제작 창: 이드위어드의 기록 (계속)"] = {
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
["심술 가득한 발광"] = {
421902,
},
["힘 상실"] = {
421009,
1228290,
},
["고통의 발톱"] = {
421020,
421021,
421022,
},
["[DNT] Smoldering Bulb Cosmetic Visual"] = {
421025,
},
["양동기 밀기"] = {
421028,
},
["용의 노래"] = {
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
["가득 찬 양동이"] = {
421033,
},
["자연 광선 집중"] = {
421035,
},
["[DNT] Fill the Bucket - Aura"] = {
421036,
},
["갈라지는 목탄"] = {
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
["티탄 원반 소환"] = {
421101,
},
["[DNT] Kill Credit: Depart for HQ"] = {
421102,
},
["Drew Test Trigger"] = {
421105,
421106,
},
["에레다르 유물 회수"] = {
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
["발동 (공격)"] = {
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
["흐릿한 변화"] = {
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
["메뉴 희귀 M"] = {
421168,
},
["메뉴 영웅 M"] = {
421169,
},
["메뉴 일반 M"] = {
421170,
},
["[DND] Eye 02"] = {
421172,
},
["[DND] Head 01"] = {
421174,
},
["무성하게 자란 거품 백일홍"] = {
421176,
},
["[DND] Accessory Selector"] = {
421178,
},
["건조 주문"] = {
421182,
},
["M 정리"] = {
421186,
432382,
},
["M 귀속"] = {
421187,
},
["숨기기 M 취소"] = {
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
["무성하게 자란 장대꽃"] = {
421224,
},
["무성하게 자란 다년초"] = {
421226,
},
["무성하게 자란 격통껍질"] = {
421227,
},
["경주 고리"] = {
421230,
},
["Valunei Letter Quest Push [DNT]"] = {
421231,
},
["구급품 놓기"] = {
421234,
},
["경주로 경주자"] = {
421235,
},
["경주로 추적자"] = {
421240,
},
["[DND] Head 14"] = {
421243,
},
["살아있는 세레바이트 광맥"] = {
421244,
},
["[DND] Head 15"] = {
421246,
},
["살아있는 드라코니움 광맥"] = {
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
["어둠불꽃 곡괭이"] = {
422648,
},
["[DND] Eye 12"] = {
421275,
},
["불타는 대지 추격 중단"] = {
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
["옥죄는 덤불"] = {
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
["이글거리는 역류"] = {
421318,
},
["잿빛 대지"] = {
421319,
421320,
421834,
423690,
423691,
},
["잿빛 부름"] = {
421325,
421950,
421951,
422461,
},
["병기 깨우기"] = {
421340,
421341,
},
["저주의 낙인"] = {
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
["시간 왜곡 장식"] = {
421364,
},
["Channeling Fire Missiles - Pylon 2 [ DNT]"] = {
421365,
},
["Channeling Fire Missiles - Master [ DNT]"] = {
421366,
},
["울둠의 유물"] = {
421376,
461281,
464802,
},
["30미터 밧줄"] = {
421378,
423419,
},
["Channeling Fire Missiles - Pylon 3 [ DNT]"] = {
421379,
},
["브란의 끝내주는 알"] = {
421382,
432647,
432648,
433907,
},
["원숭이 목줄"] = {
421387,
433402,
463413,
},
["긴급 보급품"] = {
421395,
432514,
432515,
433622,
433991,
464136,
},
["그리파딘의 전투 멜빵"] = {
421397,
433428,
},
["Primalist Attack [DNT]"] = {
421413,
},
["과일 채집"] = {
421414,
},
["Primalist Pyremancer Attack [DNT]"] = {
421417,
421418,
},
["Fel Beam [DNT]"] = {
421435,
},
["준비 완료 2시간"] = {
421444,
},
["Fel Smoke [DNT]"] = {
421445,
},
["마일룬의 축복"] = {
421446,
},
["불길 낙인"] = {
421454,
},
["이세라의 최후 기억"] = {
421457,
},
["힘의 선물을 거부하다 기억"] = {
421458,
},
["고통의 영역 기억"] = {
421459,
},
["브원삼디의 거래 기억"] = {
421460,
},
["잿더미 감옥"] = {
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
["레벤드레스 기억"] = {
421464,
},
["몽환숲 기억"] = {
421465,
},
["라자게스와 알렉스트라자 기억"] = {
421466,
},
["해안의 비밀 기억"] = {
421468,
},
["Channeling Fire Missiles - Generic Pylon [ DNT]"] = {
421471,
},
["방벽 만개"] = {
421474,
429762,
},
["소환 확률"] = {
421481,
421578,
},
["성난 환영"] = {
421482,
433033,
},
["[DNT] Quest Complete: Send Letter"] = {
421483,
},
["작업물"] = {
421496,
421499,
425779,
1286545,
},
["[DNT]RTC Kill Credit"] = {
421503,
465548,
},
["밧줄 연결"] = {
421509,
421523,
421524,
421529,
421530,
421531,
421533,
},
["밧줄 A 당기기 취소"] = {
421511,
},
["밧줄 A 당기기"] = {
421512,
},
["[DNT] Triflesnatcher's Bounty"] = {
421519,
421559,
421574,
421620,
},
["밧줄 B 당기기"] = {
421520,
},
["밧줄 당기기 취소"] = {
421521,
},
["이글거리는 땅"] = {
421527,
},
["[DNT] Kill Credit: Area Trigger Entered"] = {
421534,
},
["[DNT] Kill Credit: RTC Viewed"] = {
421536,
},
["밧줄 C 당기기"] = {
421542,
},
["밧줄 D 당기기"] = {
421546,
},
["밧줄 E 당기기"] = {
421547,
},
["밧줄 F 당기기"] = {
421548,
},
["[DNT] Area Trigger: Stand Here"] = {
421552,
},
["꿈의 응축"] = {
421562,
},
["원시술사 차원문"] = {
421571,
},
["[DNT] Finale: Ceremony Witnessed"] = {
421576,
},
["On Proc - Trigger Emote by SD0"] = {
421595,
},
["달샘 물이 담긴 병"] = {
421601,
422283,
422299,
422315,
},
["전장의 열기 참여"] = {
421604,
},
["전장의 열기 승리"] = {
421605,
},
["화산 쏟아내기"] = {
421614,
421615,
421616,
421847,
421848,
421849,
},
["피락이 다가오는 중"] = {
421621,
},
["심지점화 세례"] = {
421631,
422759,
},
["약초채집...?"] = {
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
["칼림도어 우승컵"] = {
421640,
},
["잿불흉터의 징표"] = {
421643,
},
["저주받은 밀랍"] = {
422079,
422087,
422088,
},
["모자 WD"] = {
421649,
},
["모자 VD"] = {
421650,
},
["모자 PD"] = {
421651,
},
["모자 SD"] = {
421652,
},
["가공할 동요"] = {
421655,
},
["사절의 공물"] = {
421658,
421660,
},
["Not in Use [DNT]"] = {
421663,
},
["유인의 양초불꽃"] = {
421664,
421842,
421844,
422162,
422163,
423039,
},
["고고학자의 햇빛 차단 모자"] = {
421670,
421673,
},
["뱀의 격노"] = {
421672,
1285834,
1297367,
1301161,
1305620,
1305621,
1305624,
1305680,
},
["불타는 등골"] = {
421675,
},
["원반 놓기"] = {
421677,
},
["꿈결쇄도 형성물"] = {
421679,
},
["제작 창: 휴대용 연회 요리상"] = {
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
["협동의 정신"] = {
421691,
},
["[DNT]AdvFlyFlapForward"] = {
421700,
},
["뱀의 분노"] = {
421703,
},
["에메랄드 의회"] = {
421713,
421748,
},
["아미드랏실의 불길"] = {
421741,
429872,
},
["원반 분석"] = {
421750,
},
["[DNT] Adamanthia Defeated"] = {
421751,
},
["어깨덮개 생성"] = {
1270705,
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
["최근 보살핌을 받음"] = {
421771,
},
["반짝이는 타액"] = {
421777,
},
["로아와 함께"] = {
421781,
},
["토석인 언어"] = {
421782,
},
["광분한 동물상"] = {
421784,
},
["암흑불길 속박"] = {
425257,
},
["안전한 땅"] = {
421791,
},
["[DNT] Combat: In Combat"] = {
421804,
},
["루코우와 함께 이동"] = {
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
["물의 파장"] = {
421814,
},
["과열!"] = {
421819,
},
["덤불"] = {
421837,
421877,
},
["쇄도하는 꽃송이"] = {
421838,
},
["뿌리 뽑힌 고뇌"] = {
421840,
425083,
},
["질주하는 돌격"] = {
421851,
421852,
},
["[DNT] Flame Teleport"] = {
421853,
},
["전장의 열기 - 보라색 팀"] = {
421854,
},
["전장의 열기 - 금색 팀"] = {
421855,
},
["[시험용] 수호자 소환 해제"] = {
421856,
},
["점화된 정수"] = {
421858,
421859,
},
["밤발라로 이동"] = {
421861,
},
["[DNT]Buri and Vyranoth End of Convo Trigger"] = {
421866,
},
["Overgrown Bubble Poppy Visual"] = {
421868,
},
["전장의 열기 - 메커니즘 시작"] = {
421872,
},
["코볼트 패거리"] = {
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
["에메랄드 강풍"] = {
421884,
426511,
},
["부글거리는 샘"] = {
421888,
421893,
421897,
},
["Hand Fel [DNT]"] = {
421890,
},
["불타는 전염병"] = {
421898,
421956,
421962,
425366,
425506,
427163,
429982,
},
["줄구룹으로 이동"] = {
421900,
},
["[DNT]Wake Furbolg"] = {
421905,
},
["진화의 돌풍"] = {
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
["무척이나 실감 나는 메리스라 의상"] = {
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
["메아리 섬으로 이동"] = {
421927,
},
["작열하는 깃털"] = {
421928,
424053,
424138,
},
["암흑불길 보주"] = {
421937,
430417,
},
["응축된 암흑불길"] = {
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
["용 신호"] = {
421949,
},
["어둠불꽃!"] = {
425956,
425960,
426008,
},
["[DNT] Druid Energy Controller"] = {
421955,
},
["이벨린 소환"] = {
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
["절제된 불길"] = {
421971,
424719,
},
["부식성 분사"] = {
421975,
451471,
451479,
451499,
},
["오염된 꽃"] = {
421981,
},
["[DNT] Olivia Test Scenario Aura"] = {
421988,
},
["곰의 복수의 선물"] = {
434257,
},
["Kill Credit: Plushy Lasher"] = {
421991,
},
["곰의 앙갚음"] = {
421996,
},
["[DNT] Conversation Start Spell (RRN)"] = {
421997,
1270431,
1284753,
1284754,
},
["재의 화신"] = {
421998,
},
["맥주 수치"] = {
421999,
},
["샤트라스 전투 기억"] = {
422001,
},
["UNUSED Dummy Ping to Bunny [DNT]"] = {
422002,
},
["[DNT] Olivia Test Scenario - Join Scenario"] = {
422003,
},
["스랄과 가로쉬의 대면 기억"] = {
422004,
},
["부서진 해변 얼라이언스 최종장 기억"] = {
422005,
},
["부서진 해변 호드 최종장 기억"] = {
422006,
},
["안토러스 최종장 기억"] = {
422007,
},
["[DNT] Olivia Test Scenario - Exit Scenario"] = {
422009,
},
["어둠해안의 공포 기억"] = {
422010,
},
["집행 기억"] = {
422011,
},
["느조스의 환영 기억"] = {
422014,
},
["우르크토스의 격노"] = {
422016,
434251,
},
["Waxbeard/Mole Copy Damage Aura [DNT]"] = {
422019,
426098,
},
["오라 적용: 상자 운반"] = {
422035,
},
["고통받는 꿈의 영혼"] = {
422036,
},
["암흑불길 회전베기"] = {
424791,
429753,
},
["[DNT]Finish Lethka Vyranoth RP"] = {
422041,
},
["오라 적용: 상자(표시 안 됨) 운반"] = {
422047,
},
["[DNT]Night elf transform"] = {
422049,
},
["[DNT] Conversation Start Spell and Give Kill Credit(RRN)"] = {
422050,
},
["암흑 가시"] = {
422466,
},
["볼코로스"] = {
422056,
},
["혼돈인도자"] = {
422057,
},
["[DNT] Summon Dream"] = {
422058,
},
["방직공의 번뇌"] = {
422066,
},
["이벨린 변신"] = {
422068,
422069,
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
["날뛰는 식물"] = {
422102,
422136,
423856,
423864,
424477,
424936,
424940,
},
["뱀의 도가니"] = {
422104,
424102,
},
["Summon Nightmare [DNT]"] = {
422107,
},
["괴로운 악몽"] = {
422108,
422109,
},
["[DNT] Missile: Portal Ping"] = {
422113,
},
["[DNT] Missile: Player Ping"] = {
422118,
},
["[DNT] enbiggen"] = {
422121,
},
["무에젤라의 저주"] = {
422124,
},
["길 도우미"] = {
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
["[DNT] Spriggan Reveal"] = {
422132,
},
["채광...?"] = {
422133,
422134,
422153,
422154,
423210,
},
["정령 영입"] = {
422145,
422236,
},
["풀무 수리"] = {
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
["재료 저장"] = {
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
["씨앗 획득"] = {
422181,
422456,
426543,
},
["책무에 압도당함!"] = {
422182,
},
["Step 3: Spawn Elites [DNT]"] = {
422186,
429290,
429292,
},
["Engulfing Flames Near Visual"] = {
422191,
},
["[DNT] Boss Emote - Rain Bubble"] = {
422196,
},
["탈토네이 애쉬위스퍼"] = {
422213,
422217,
},
["Celebrant Reaction [DNT]"] = {
422223,
},
["소도구 - 고글"] = {
422224,
},
["[DNT] Movement"] = {
422225,
423832,
},
["무기 거푸집"] = {
422226,
},
["암흑불길의 파장"] = {
422227,
422228,
422229,
},
["결정 강타"] = {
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
["끌 다지기"] = {
422241,
},
["지저분한 붉은색 알갱이 추가"] = {
422248,
422252,
},
["실험적인 순간이동"] = {
422251,
422253,
},
["화성암 융제 추가"] = {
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
["암흑불길 충돌"] = {
422264,
},
["불타는 뿌리"] = {
422320,
422322,
},
["[DNT] Area Trigger: Eligible for Conversation"] = {
422286,
},
["[DNT] Cancel Shadows Curse Visual"] = {
422292,
},
["무성하게 자란 약초 과부하"] = {
422293,
},
["수액 차량 - 타기"] = {
422296,
},
["DNT TRAINING Apply Invisible Aura"] = {
422300,
},
["분노한 꿈의 영혼"] = {
422301,
},
["귤뿌리 들고 있음"] = {
422304,
},
["수액 차량 - 강제 타기"] = {
422307,
},
["[DNT] Phase: In Combat Area"] = {
422313,
},
["이글거리는 버섯"] = {
424576,
424577,
},
["에르덴의 인도"] = {
423317,
},
["리디아라의 인도"] = {
424303,
},
["살라자르의 인도"] = {
424317,
},
["최고 장인 오라 제거"] = {
422329,
},
["에르덴의 불빛포자 손아귀"] = {
422330,
},
["에르덴의 인도 - 제거"] = {
422335,
},
["살라자르의 인도 - 제거"] = {
422336,
},
["리디아라의 결속의 룬"] = {
422337,
},
["살라자르의 계도의 피지"] = {
422338,
},
["리디아라의 인도 - 제거"] = {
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
["요정용"] = {
422374,
},
["비라노스의 징표"] = {
422377,
},
["포자 질주"] = {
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
["잿빛 뿌리"] = {
422389,
422451,
422452,
422459,
},
["불꽃 타락"] = {
422420,
},
["[DNT]Cancel Mark of Vyranoth"] = {
422422,
},
["야생 채소 들고 있음"] = {
422423,
},
["루비비늘 멜론 들고 있음"] = {
422424,
422439,
},
["[DNT]Make Elementals Aggro"] = {
422436,
},
["[DNT] Channel: Read Floating Book, Subtle (Dracthyr)"] = {
422438,
},
["고통받는 고대정령의 뿌리"] = {
425515,
425551,
425643,
425644,
425645,
},
["Dummy Aura - rare elite greedy gessie is active [DNT]"] = {
422442,
},
["식물의 광란"] = {
422443,
422445,
422448,
},
["잿빛 나무정령"] = {
422450,
},
["[DNT]Instant Kill adds"] = {
422455,
},
["아미드랏실의 심장"] = {
422457,
425227,
425228,
425229,
425230,
426254,
426292,
429375,
},
["불타는 심장"] = {
463115,
463130,
},
["꿈결쇄도 기여자"] = {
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
["치료제 조제"] = {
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
["타오르는 고대정령"] = {
422491,
422494,
},
["10.1.5 비밀 - 영향 - 알림 - 단서 발견"] = {
422506,
},
["10.1.5 비밀 - 영향 - 폭죽"] = {
422507,
},
["[DNT]Dummy Nuke"] = {
422508,
},
["강화된 깃털"] = {
425646,
427651,
},
["10.1.5 비밀 - 영향 - 폭죽 지역"] = {
422511,
},
["10.1.5 비밀 - 영향 - 카메라"] = {
422512,
},
["10.1.5 비밀 - 영향 - 카메라 이동"] = {
422513,
},
["10.1.5 Secrets - Influencer - Camera Pan Force Cast"] = {
422514,
},
["10.1.5 Secrets - Influencer - Camera Pan2"] = {
422515,
},
["맥동하는 핵"] = {
422517,
},
["상급 화염폭풍"] = {
422518,
422520,
},
["위대한 용"] = {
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
["광역회피 받는 피해 % 증가"] = {
422544,
},
["[DNT] Boom"] = {
422545,
},
["부패 지대"] = {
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
["재료 퀘스트 알림"] = {
422561,
422674,
},
["죽음의 파멸자"] = {
422564,
422628,
457535,
457536,
457537,
},
["퀘스트 시작 - 지나간 횃불"] = {
422569,
},
["Phase: Guards NOT During Fire [DNT]"] = {
422571,
422575,
},
["[DNT] Scorching Slash"] = {
422576,
},
["형성의 씨앗"] = {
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
1225186,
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
["불타오르는 베기"] = {
422649,
},
["열기 더하기"] = {
422653,
422654,
},
["마법부여 재료 퀘스트 알림"] = {
422675,
},
["Dummy Close Spell"] = {
422676,
},
["불탄 공생체 충전"] = {
422677,
422678,
},
["[DNT] Override Weapon"] = {
422679,
},
["조악한 무기"] = {
422682,
425555,
425565,
443694,
},
["동력의 보주"] = {
422684,
},
["나른한 안개"] = {
422687,
423773,
423775,
},
["[DNT] Prevention Aura"] = {
422688,
},
["동력의 보주 전달"] = {
422695,
},
["[DNT] Beam: Nethus -> Sentinel"] = {
422697,
},
["Release [DNT]"] = {
422705,
},
["정화된 꿈의 영혼"] = {
422706,
425521,
},
["[DNT]Liang Test Spell 3"] = {
422712,
},
["꿈의 영혼 해방"] = {
422713,
},
["협동 공격"] = {
422735,
422745,
422782,
422801,
422804,
422814,
422816,
422817,
},
["장면으로 순간이동"] = {
422736,
423053,
},
["모든 코볼트 강제 도망"] = {
422738,
},
["Power Collector - Area Trigger"] = {
422740,
},
["Instakill Rider [DNT]"] = {
422741,
},
["동력구 수집기 계산기"] = {
422743,
},
["[DNT] Olivia Test Scenario - Contribution Tracker"] = {
422744,
},
["이글거리는 광란"] = {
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
["살아있는 광맥 과부하"] = {
422809,
},
["정리된 기록"] = {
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
["종말의 포효"] = {
422837,
},
["전설 제작법 배우기 - 가죽세공"] = {
422838,
},
["Barrier - Channel: Fire to Target [DNT]"] = {
422841,
},
["아이템 레벨"] = {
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
["불타오르는 숲"] = {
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
["따듯한 담요 입자"] = {
422934,
},
["영원한 화염폭풍"] = {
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
["티르홀드로 순간이동"] = {
422937,
},
["제련소 초기화"] = {
422942,
},
["아미드랏실의 씨앗"] = {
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
["남작 브라운파이크 마력 충전"] = {
422963,
},
["빈도의 룬"] = {
422968,
},
["[DNT]Ping Buri and Suzska Fly"] = {
422971,
},
["연구 동료"] = {
422975,
},
["[DNT] Smolderon Power Bar Color"] = {
422977,
},
["넘쳐나는 비전"] = {
1231408,
1253597,
},
["라스무스의 보주"] = {
422986,
},
["[DNT] Minor Find: Instigator Aura"] = {
422989,
},
["[DNT] Quest: Nethus Defeated"] = {
422990,
},
["영혼의 유대"] = {
422994,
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
["징벌자의 방패"] = {
446645,
},
["만개화 성공"] = {
423020,
},
["잿불혼의 재"] = {
426906,
426911,
427958,
},
["메뉴 영웅 N"] = {
423022,
},
["메뉴 희귀 N"] = {
423023,
},
["메뉴 일반 N"] = {
423024,
},
["메뉴 영웅 O"] = {
423025,
},
["메뉴 희귀 O"] = {
423026,
},
["메뉴 일반 O"] = {
423027,
},
["꿈 씨앗"] = {
423029,
429182,
429183,
},
["메뉴 영웅 P"] = {
423030,
},
["메뉴 희귀 P"] = {
423031,
},
["메뉴 일반 P"] = {
423032,
},
["비전화염의 합일"] = {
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
["지옥불길 창조"] = {
423048,
},
["지옥불길 주입"] = {
423049,
},
["피의 길"] = {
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
["방벽 치유"] = {
423058,
},
["[DNT] Shaking Pineshrew"] = {
423060,
},
["소나무도치 흔들기"] = {
423061,
},
["순수의 망치"] = {
423072,
446587,
458281,
458283,
458284,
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
["일렁이는 수정"] = {
446749,
},
["동력 훔치기"] = {
423077,
},
["Dummy Aura for imbuement [DNT]"] = {
423083,
},
["[DNT] - Area Trigger Spell - Obstacle Effect - Stand"] = {
423090,
},
["표적 두더지 대상"] = {
423095,
423096,
},
["10.1.5 Secrets - Influencer - Lightning Thief Spawn in"] = {
423098,
},
["야생불 폭발"] = {
423102,
423104,
423125,
},
["흉포한 휘두르기"] = {
423108,
423110,
},
["대재앙의 아귀"] = {
423117,
423118,
424156,
424159,
},
["메리스라"] = {
423126,
431679,
},
["[DNT] RP: Cancel Summon"] = {
423137,
423138,
423139,
},
["놀이친구 주기 확인"] = {
423141,
},
["Phase Change"] = {
423146,
},
["숨기기 N 취소"] = {
423153,
},
["N 귀속"] = {
423154,
},
["자물쇠"] = {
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
["동력 전환"] = {
423156,
423162,
423163,
423165,
1277898,
},
["Celebrant Reaction - Warning [DNT]"] = {
423167,
},
["Cancel: Sprucecrown Walking Auras [DNT]"] = {
423169,
},
["걷기 오라"] = {
423170,
},
["도둑 부르기"] = {
423171,
},
["Lightning Thief - Area Trigger and Aura"] = {
423172,
},
["채집한 약초"] = {
423173,
423182,
423183,
423184,
},
["동력구 실수"] = {
423180,
},
["놀이친구 오라"] = {
423181,
},
["유혹자 찾기"] = {
423185,
},
["N 정리"] = {
423188,
432383,
432384,
},
["O 정리"] = {
423189,
432387,
},
["P 정리"] = {
423190,
432385,
},
["공허 분산"] = {
423196,
423197,
423221,
423230,
},
["경화된 껍질"] = {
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
454705,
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
["광석 채집"] = {
423209,
},
["O 귀속"] = {
423215,
},
["숨기기 O 취소"] = {
423216,
},
["(미사용) 동력의 보주 (일반)"] = {
423219,
},
["P 귀속"] = {
423223,
},
["숨기기 P 취소"] = {
423224,
},
["신록의 꿈파괴자"] = {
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
["부서진 보호막"] = {
423246,
},
["[DNT] Cancel All Harmful Auras"] = {
423247,
},
["가공할 동력의 보주 전달"] = {
423248,
},
["가공할 동력의 보주"] = {
423249,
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
["곰의 영혼 수호자"] = {
423306,
423315,
},
["전설 제작법 배우기 - 주문각인"] = {
423313,
},
["전설 제작법 배우기 - 마법부여"] = {
423314,
},
["잔존하는 오라"] = {
423320,
},
["카즈 알가르 연금술"] = {
423321,
423322,
},
["10.1.5 비밀 - 영향 - 폭죽 지역 영역 트리거 - pn"] = {
423325,
},
["내부 전쟁 보정 오라"] = {
423329,
1221149,
},
["Instant Shield [DNT]"] = {
423331,
},
["카즈 알가르 대장기술"] = {
423332,
423344,
},
["카즈 알가르 요리"] = {
423333,
423345,
},
["카즈 알가르 마법부여"] = {
423334,
423346,
},
["카즈 알가르 기계공학"] = {
423335,
423347,
},
["카즈 알가르 낚시"] = {
423336,
423348,
},
["카즈 알가르 주문각인"] = {
423338,
423350,
},
["카즈 알가르 보석세공"] = {
423339,
423351,
},
["카즈 알가르 가죽세공"] = {
423340,
423352,
},
["카즈 알가르 채광"] = {
423341,
423353,
},
["카즈 알가르 무두질"] = {
423342,
423354,
},
["카즈 알가르 재봉술"] = {
423343,
423355,
},
["카즈 알가르 약초채집"] = {
423349,
},
["시간에 갇힘 장식 효과"] = {
423358,
},
["분신 생성 해제 및 대화 취소"] = {
423372,
428395,
440741,
458805,
467129,
1314579,
},
["분산 수정"] = {
423385,
},
["[DNT]Cancel Heal Barrier Aura"] = {
423388,
},
["강화된 광맥 과부하"] = {
423394,
},
["강화된 약초 과부하"] = {
423395,
},
["용암 광란"] = {
423396,
423397,
},
["[미사용] 지역 트리거 경고"] = {
423398,
},
["[DNT] Inflorescence (Melee Denial)"] = {
423405,
},
["불꽃의 해일"] = {
423407,
423476,
423897,
423898,
423899,
423900,
},
["봉투"] = {
423412,
},
["횃불 지역 트리거"] = {
423421,
},
["수수께끼의 정령"] = {
423425,
},
["[미사용] 플레이어 분신 소환 해제"] = {
423426,
},
["[미사용] 범위 소환 해제 트리거"] = {
423430,
},
["천지교태"] = {
448392,
448554,
457013,
457110,
},
["위안의 수면"] = {
423469,
},
["산양 구이"] = {
423483,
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
["집중 장치"] = {
423497,
},
["밀랍 맹타"] = {
423498,
},
["이드위어드의 기록"] = {
423499,
},
["날뛰는 맹타"] = {
423501,
427955,
},
["[DNT] Relic Liftoff"] = {
423502,
},
["최후의 발화"] = {
423503,
},
["검은색 및 붉은색 무장 알가리안 폭풍기수"] = {
423504,
},
["[DNT]Vyranoth Ping Cinder Summit"] = {
423505,
},
["금색 및 푸른색 무장 알가리안 폭풍기수"] = {
423506,
},
["은색 및 노란색 무장 알가리안 폭풍기수"] = {
423507,
},
["청동색 및 보라색 무장 알가리안 폭풍기수"] = {
423508,
},
["명예 역사가 발표"] = {
423513,
},
["[DNT] Iskaara Tuskar Spirit - Chef Aura"] = {
423515,
},
["불타는 융해"] = {
423517,
},
["덩치 큰 덧니발톱 들기"] = {
423518,
},
["[DNT] Award Kill Credit Periodic"] = {
423526,
},
["정령 강화!"] = {
423533,
},
["[DNT] Spawn Sentinel Ghost"] = {
423535,
},
["불안정한 충돌"] = {
429907,
443838,
},
["미사용 수액 차량 - 타기"] = {
423540,
},
["변덕스러운 돌풍"] = {
423548,
},
["플레이어 간 전투 도약 속도 저하"] = {
423554,
424642,
},
["[DNT]Ping Vyranoth and Protos to Fly Away - Final"] = {
423555,
},
["불안정한 파편"] = {
423557,
},
["[DNT] 10.2.5 AA - Traitor's Rest - Cancel RUNE Analysis"] = {
423563,
},
["어둠의 망토"] = {
423566,
},
["Blocker Trigger"] = {
423567,
},
["악마의 광기"] = {
423576,
},
["발자취 남기기"] = {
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
["이글거리는 씨앗"] = {
423598,
},
["[DNT] Seed of Amirdrassil - Pickup Trigger"] = {
423599,
},
["[DNT] Teleport: Back to Safety"] = {
423603,
423604,
},
["회차 종료"] = {
423609,
},
["수프 운반 중"] = {
423616,
},
["지옥 화살 소환"] = {
423620,
},
["수프 배식 중"] = {
423622,
424586,
424591,
},
["용기수 기력 막대 위젯"] = {
423624,
},
["[DNT/UNUSED] Kill Credit"] = {
423625,
},
["Summon Firehawk Strafe [DNT]"] = {
423630,
},
["불안정한 수면 보행 물약"] = {
472467,
472470,
},
["축제 피프"] = {
423638,
423641,
423698,
},
["Cosmetic Aura: Denizens 1 [DNT]"] = {
423644,
},
["우아한 기만"] = {
423647,
},
["폭발 사출"] = {
423648,
423650,
423651,
},
["광휘의 잔재"] = {
423652,
430843,
431966,
433279,
},
["에메랄드 광란"] = {
423657,
},
["Ping Flamethrower Target [DNT]"] = {
423658,
},
["큰 에메랄드 광란"] = {
423659,
},
["가공할 에메랄드 광란"] = {
423660,
},
["고요한 장막"] = {
423662,
},
["강타의 충격"] = {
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
["깃털발"] = {
423683,
},
["[DNT] Local Event"] = {
423684,
},
["[DNT] AHHHH"] = {
423696,
},
["꿈의 번뇌"] = {
423697,
425323,
},
["만발하는 고통"] = {
423699,
},
["우수한 혼합물"] = {
423701,
},
["Light Maintain Aura - Kyron Warstone"] = {
423723,
},
["Light Trigger - Lamplighter"] = {
423724,
},
["아티앤의 축복"] = {
423735,
423742,
423744,
},
["도끼 벼리기"] = {
423736,
452017,
},
["[DNT]Barrier Primalist Random Fire Missiles"] = {
423740,
},
["Spawn Spell - Artifact Bunny 1[DNT]"] = {
423743,
427027,
427194,
},
["가시예언자 단검 만들기"] = {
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
["분산 작렬"] = {
423753,
423768,
},
["[DNT] Discovered 33%"] = {
423756,
},
["이름 무효화"] = {
423767,
423769,
423776,
},
["Phase Shift Normal"] = {
423770,
},
["순순히 죽어라"] = {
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
["티르의 총애"] = {
423792,
},
["[DNT]Periodic Trigger - Suzska Water Missiles"] = {
423794,
},
["연회 필수 요소"] = {
423797,
},
["[DNT]Buri Wind Missile to Random Target"] = {
423799,
},
["[DNT]Periodic Trigger - Buri Wind Missiles"] = {
423800,
},
["수사슴 소환"] = {
423806,
},
["[DNT]Center Visual"] = {
423810,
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
["도약 돌진 단축키 무효화"] = {
423859,
},
["시간의 길의 지식"] = {
1269517,
},
["시간의 길의 통달자"] = {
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
["칸주의 징표"] = {
423895,
},
["감염성 소용돌이"] = {
423879,
},
["Overload Test Deposit"] = {
423882,
},
["잠이 쏟아지는 중..."] = {
423887,
423889,
431391,
},
["[DNT] Gotcha!"] = {
423892,
423922,
},
["작은 불빛"] = {
423901,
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
["광포한 밤표범의 송곳니"] = {
423923,
},
["Both _QID76389/76398 Complete [DNT]"] = {
423928,
},
["_QID76398 Complete Spell [DNT]"] = {
423929,
},
["밀랍 웅덩이"] = {
423934,
},
["10.2.0 [VCO] Frozen Area Decal - IGC"] = {
423938,
},
["방직공의 접착제"] = {
423940,
},
["큰 도약 (전방, 대형, 기타)"] = {
423943,
},
["큰 도약 (전방, 대형, 지역)"] = {
423944,
},
["[DNT] Remove Auras"] = {
423946,
},
["[DNT] Deputize Player - Leatherworking"] = {
423948,
423962,
},
["폭죽 타기"] = {
423949,
423955,
424049,
},
["큰 도약 (정면, 직선)"] = {
423950,
},
["발사 실패!"] = {
423951,
},
["큰 도약 (정면, 발사 실패)"] = {
423952,
},
["[DNT] Deputize Player - Enchanting"] = {
423961,
423977,
},
["황혼의 은둔자"] = {
423963,
},
["Kill Credit for Gnarlroot [DNT]"] = {
423964,
},
["너덜너덜한 꿈잎사귀"] = {
423965,
},
["Cosmetic - Void Lightning"] = {
423968,
423969,
},
["<미사용> 모자"] = {
423970,
423971,
},
["어둠결속"] = {
424931,
424946,
424947,
},
["팽팽한 어둠결속"] = {
423973,
423974,
},
["포효하는 암흑불길"] = {
423975,
},
["살라자르의 기록 공유"] = {
423976,
},
["연구 동료: 빛나는 재의 티끌"] = {
423978,
},
["Q 정리"] = {
423984,
432386,
},
["Q 귀속"] = {
423987,
},
["숨기기 Q 취소"] = {
423988,
},
["메뉴 영웅 Q"] = {
423989,
},
["메뉴 희귀 Q"] = {
423990,
},
["메뉴 일반 Q"] = {
423991,
},
["꿈의 배출"] = {
423993,
428480,
},
["[임시] 감염성 소용돌이, 기타"] = {
423996,
},
["포자의 발생"] = {
424002,
},
["포자 생성"] = {
424005,
424008,
},
["Channel: Herbalism Loop Cosmetic [DNT]"] = {
424014,
},
["경주 고리 가까이에 있음"] = {
424018,
},
["시원한 축하 깃발"] = {
424023,
},
["공생 불빛포자 손아귀"] = {
425065,
427446,
},
["[DNT] Sparkle Ring Visual"] = {
424025,
},
["탈것 관리자"] = {
424026,
},
["비행 탑승 추적 상태"] = {
424027,
},
["불멸의 꿈씨앗"] = {
424031,
424042,
},
["동력의 보주 던지기"] = {
424032,
},
["가공할 동력의 보주 던지기"] = {
424033,
},
["<미사용> 생명력"] = {
424038,
424040,
},
["비열한 노림수"] = {
424044,
},
["화염 광선 정신 집중"] = {
424046,
427970,
427988,
},
["[DNT] Poly Lockout"] = {
424048,
},
["잠올빼미의 수의"] = {
424408,
},
["비열한 노림수 (난도질)"] = {
424066,
},
["튜토리얼 메뉴"] = {
424068,
424098,
424099,
},
["불꽃 상흔"] = {
424074,
},
["비열한 노림수 (폭풍의 칼날)"] = {
424080,
},
["비열한 노림수 (아드레날린 촉진)"] = {
424081,
},
["DNT Mimiron's Booster Part"] = {
424085,
},
["대격돌"] = {
424086,
1306861,
1307116,
},
["점수 생명력"] = {
424088,
},
["DNT Lightning Thief Despawn Visual"] = {
424093,
},
["어둠으로부터의 안식"] = {
424100,
},
["10.1.5 Secrets - Toast - Found Clue"] = {
424103,
424232,
},
["활력 재생 가속"] = {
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
["남은 적 없음"] = {
424117,
},
["Nexus Point - BLUE ARROW and HEXAGON Marker [DNT]"] = {
424119,
},
["빛의 좀비 소환"] = {
424122,
425021,
},
["우르속의 기억"] = {
424123,
424125,
424273,
424475,
},
["WoW 리믹스: 판다리아의 안개"] = {
424143,
},
["피락 선언"] = {
424150,
},
["에메랄드 무아지경"] = {
424155,
424402,
},
["고레크의 기억"] = {
424157,
424158,
424231,
},
["싸늘한 분노"] = {
424165,
},
["토석인 광산 수레 타기"] = {
424166,
424383,
},
["NOODLING NOT FINAL - Summon Artifact Bunny 1 [DNT]"] = {
424171,
},
["NOODLING NOT FINAL - Maintain Artifact Bunny 1 [DNT]"] = {
424172,
},
["고대의 충돌"] = {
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
["고레크의 축복"] = {
424215,
424216,
},
["연소하는 분노"] = {
424218,
424222,
},
["소작 폭발"] = {
424255,
},
["복장: 시간의 번뇌 (B)"] = {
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
["PvP Rune Feather Visual (New)"] = {
424279,
},
["꿈갈퀴 구조"] = {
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
["사전 숙고"] = {
424293,
},
["쇠뇌 밀기"] = {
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
["폭발의 불길"] = {
469604,
},
["운명의 방직공"] = {
424325,
443374,
1219422,
},
["Throw Wax [DNT]"] = {
424330,
},
["비전포"] = {
424624,
},
["녹슨 광산 수레"] = {
424333,
424335,
},
["신비한 전지"] = {
1218253,
1218256,
},
["Kill Credit for Elderbranch [DNT]"] = {
424337,
},
["갈퀴 간식 자루"] = {
424341,
},
["Kill Credit for Cloudsong [DNT]"] = {
424349,
},
["[DNT] Freeze Thomas Guardian"] = {
424351,
},
["공포화염 세례"] = {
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
["냉기 흐름"] = {
424384,
},
["굴레를 벗어난 질서"] = {
424388,
},
["밀랍 폭발 분출"] = {
424387,
424389,
424393,
424422,
},
["Shadebough Knockback [DNT]"] = {
424390,
},
["떠도는 불길"] = {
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
["굴레를 벗어난 질서(기타, 느림)"] = {
424409,
},
["굴레를 벗어난 질서(기타, 보통)"] = {
424412,
},
["굴레를 벗어난 질서(기타, 빠름)"] = {
424413,
},
["굴레를 벗어난 질서(사로잡기)"] = {
424417,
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
["폭발성 유물"] = {
424444,
433283,
435478,
},
["[DNT]Suzska Fly to Buri Event Spell"] = {
424452,
},
["왕뿔두꺼비"] = {
424465,
426751,
426752,
426753,
},
["열광자 습격"] = {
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
["화염 착취"] = {
424510,
},
["[DNT] Water Trail"] = {
424514,
},
["[DNT] Disconnect Test - Conversation"] = {
424515,
},
["사절의 각성"] = {
424524,
},
["광란의 용뿔두꺼비"] = {
424528,
424585,
},
["장대꽃 화물"] = {
424529,
},
["전하 충전 방지"] = {
424531,
},
["희귀 약초 화물"] = {
424538,
},
["[DNT] Disconnect Test - Clones"] = {
424543,
},
["Dream Bolt - Impact [DNT]"] = {
424549,
},
["부패의 추진력"] = {
424551,
424560,
},
["악취 나는 추진력"] = {
424552,
},
["폭발성 도토리"] = {
424565,
425245,
},
["폭발성 도토리 바구니"] = {
424568,
425247,
},
["이글거리는 성장"] = {
426207,
},
["[DNT] Toy Racing Cleanup"] = {
424583,
},
["[DNT] Root 2 Seconds"] = {
424593,
},
["[DNT] Wall"] = {
424604,
},
["타이반"] = {
457317,
},
["배열 연결"] = {
424620,
424623,
},
["알림"] = {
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
459195,
459757,
459918,
460094,
462505,
462506,
1217699,
1217843,
1217846,
1217932,
1219120,
1263664,
1263702,
1281998,
1282577,
},
["Ataanya Welding [DNT]"] = {
424633,
},
["[PH] Torch Area Trigger"] = {
424639,
},
["공황 상태!"] = {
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
["군주 안데스트라즈의 영웅"] = {
424668,
},
["군주 안데스트라즈의 용사"] = {
424669,
},
["[DNT] Tracing Flourish"] = {
424670,
},
["터진 방울"] = {
424673,
},
["야성의 과잉"] = {
424687,
424822,
424835,
},
["과일 조사"] = {
424691,
424693,
},
["세레바이트 화물"] = {
424694,
},
["드라코니움 화물"] = {
424695,
},
["흉악한 찌르기"] = {
424704,
424710,
},
["도레의 징표"] = {
424717,
},
["스카르덴 생성"] = {
424723,
424725,
424758,
424866,
448154,
},
["기절한 뿌리지기"] = {
424729,
},
["과즙 추출"] = {
424730,
},
["아키나이 화로"] = {
424731,
424733,
},
["가죽 화물"] = {
424736,
},
["[DNT] Summon Daughter BACKUP"] = {
424740,
},
["전장의 사령관"] = {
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
["원예의 재능"] = {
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
["촛불 성역"] = {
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
["대상 부착"] = {
424786,
1252094,
},
["가시투성이 자두"] = {
424792,
},
["굴절 광선"] = {
424795,
452738,
464888,
},
["그을린 암사슴"] = {
424796,
},
["혼돈 저항력 약화"] = {
463461,
},
["불안정한 팽창"] = {
424801,
},
["옷감 화물"] = {
424810,
},
["밀랍 운반 중"] = {
424814,
},
["고속 충돌"] = {
424815,
424817,
424818,
424821,
},
["밀랍 던지기"] = {
424816,
450330,
},
["진화됨"] = {
424820,
428516,
},
["음식 화물"] = {
424823,
},
["Spawn Bosses [DNT]"] = {
424834,
},
["Cosmetic Aura: Dragons 1 [DNT]"] = {
424839,
},
["사슬똬리 결속"] = {
424917,
},
["가공할 위엄"] = {
424852,
},
["황급히 쌓아 올린 보급품"] = {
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
["상큼한 꿈 채소"] = {
424871,
},
["카즈고라이트 화물"] = {
424876,
},
["세 번 향신료를 친 달팽이 요리"] = {
424877,
},
["대지 파쇄자"] = {
448218,
448220,
},
["생가죽 화물"] = {
424881,
},
["Cart Ride Dummy Aura [DNT]"] = {
424882,
428805,
428806,
428807,
428815,
},
["덩굴 창"] = {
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
["섬지느러미 황새치 화물"] = {
424899,
},
["Spawn Spell - Monster Bunny 2 [DNT]"] = {
424900,
427034,
427207,
},
["경직된 사슬똬리"] = {
424902,
},
["불안정한 쐐기"] = {
424903,
424908,
424909,
448195,
452161,
},
["애정"] = {
424912,
452911,
452931,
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
["든든한 수프 그릇"] = {
424927,
},
["Riddle H Correct [DNT]"] = {
424929,
},
["Cosmetic Aura: FISH [DNT]"] = {
424938,
},
["과일 내려놓기"] = {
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
["우둔한 지혜의 바람"] = {
424974,
},
["꿈의 전술"] = {
424975,
},
["메리스라의 수호물"] = {
424985,
},
["휘감는 불길"] = {
424986,
},
["[DNT]Mellek Energy"] = {
424995,
},
["[DNT]Mellek Power Bar Color"] = {
424996,
},
["꿈시앗 추적 중단"] = {
425000,
},
["[DNT]Summon Light Zombie Ping"] = {
425019,
},
["복원된 꿈잎사귀"] = {
425024,
},
["아군 찾는 중"] = {
425036,
},
["실타래 작렬"] = {
425038,
426147,
426154,
},
["faerie knock up [DNT]"] = {
425041,
},
["벨렌의 안식처"] = {
425046,
},
["자장가 애호가"] = {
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
["밀랍 만들기"] = {
425076,
425331,
428231,
443864,
443869,
},
["밀랍"] = {
425084,
},
["Cosmetic Aura: TREE  [DNT]"] = {
425086,
},
["칸주 운반"] = {
425087,
},
["Grant Kill Credit: Skip Riddles [DNT]"] = {
425097,
},
["[DNT] Send Event for Vyranoth to Fly"] = {
425104,
425105,
},
["내 양초!"] = {
425116,
438654,
},
["씨앗 세례"] = {
425117,
425118,
},
["밀랍 생성"] = {
425123,
443872,
},
["최근 회생함"] = {
425128,
},
["침입자의 환영"] = {
425129,
},
["Cosmetic - Q'onzu Disappear [DNT]"] = {
425130,
},
["Test WS Replacement"] = {
425150,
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
["훌륭한 베틀"] = {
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
["깨어난 안정성"] = {
425240,
425244,
426924,
426927,
426928,
},
["에메랄드의 꿈으로 통하는 차원문"] = {
425242,
},
["꿈 만개"] = {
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
["잠올빼미"] = {
425250,
},
["Fel Effects [DNT]"] = {
425278,
},
["도끼 비수 태세"] = {
425282,
},
["도끼 검 태세"] = {
425283,
},
["양초 만들기"] = {
425288,
425289,
},
["양초 밀랍액"] = {
425324,
425328,
428230,
443870,
},
["피랄라스의 화염"] = {
428961,
430442,
431300,
431301,
},
["아미드랏실의 뿌리"] = {
425346,
432427,
432428,
},
["꿈의 일심동체"] = {
425360,
425361,
425362,
425389,
},
["나무정령 생성"] = {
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
["흠뻑 적시는 숨결"] = {
425459,
},
["꿈 가시"] = {
425402,
},
["Guardian Despawn Ping [DNT]"] = {
425404,
425405,
},
["늑대 정령 수호자"] = {
425406,
425408,
},
["[DNT] Channel to De-Energize Object"] = {
425409,
},
["[DNT] Teleport to superbloom"] = {
425411,
},
["나뭇진 막"] = {
425420,
},
["표범 영혼 수호자"] = {
425426,
425427,
},
["날개 달린 정령 수호자"] = {
425432,
425434,
},
["[DNT] Abominable Crush Target Visual"] = {
425439,
},
["이글거리는 가시"] = {
426203,
426206,
},
["어두운 잿불"] = {
425484,
},
["강렬한 냄새"] = {
425488,
},
["[DNT] Reveal Yourself!"] = {
425490,
},
["[DNT] Go away!"] = {
425491,
},
["오리 형상"] = {
425493,
},
["궁지에 몰린 공격성"] = {
425495,
425496,
},
["[DNT] Rambleshire Training Aura 2"] = {
425505,
},
["Idle Ping [DNT]"] = {
425511,
},
["열성적"] = {
425517,
},
["구세의 빛"] = {
425518,
431562,
433674,
433732,
},
["[DNT] Spawn a Smelly"] = {
425523,
},
["휘몰아치는 화염폭풍"] = {
425527,
429707,
},
["꿈의 피로"] = {
425531,
},
["멜시스라의 긴급 전갈"] = {
425532,
},
["열성적인 이빨"] = {
425534,
},
["[DNT] Clean-up"] = {
425535,
},
["두더지의 광란"] = {
425536,
},
["바람의 유예"] = {
425537,
425663,
},
["신속한 초저고도 비행"] = {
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
["전투 중"] = {
425546,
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
["[DNT] Spawn first clue"] = {
425558,
},
["[DNT] Spawn second clue"] = {
425559,
},
["[DNT] Spawn third clue"] = {
425560,
},
["고약한 입질"] = {
425561,
427929,
},
["[DNT] Ultimate Solve Warning"] = {
425566,
},
["육성의 기운"] = {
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
["구조"] = {
425654,
},
["떨어진 깃털"] = {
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
["토템 준비 완료!"] = {
425665,
},
["로스카의 토템 소환"] = {
425667,
},
["Right Beam [DNT]"] = {
425670,
},
["Runes [DNT]"] = {
425675,
},
["교묘한 암영발톱 소환"] = {
425678,
},
["교묘한 무쇠부리 암영발톱 소환"] = {
425679,
},
["교묘한 꿈갈퀴 소환"] = {
425680,
},
["교묘한 가시털불곰 소환"] = {
425682,
},
["교묘한 덤불가죽 가시털불곰 소환"] = {
425683,
},
["교묘한 꿈표범 소환"] = {
425684,
},
["교묘한 숲수사슴 소환"] = {
425687,
},
["교묘한 달송곳니 꿈표범 소환"] = {
425688,
},
["교묘한 날랜발굽 숲수사슴 소환"] = {
425689,
},
["[DNT] Look Normal"] = {
425696,
},
["이벤트 추적기"] = {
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
["치솟는 광증"] = {
425709,
},
["Spawn Crystals [DNT]"] = {
425731,
},
["극도의 피로"] = {
425739,
},
["오색빛깔 용과 절임"] = {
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
["[DNT] Caerheart 02 Phasing"] = {
425784,
},
["[DNT] Caerheart 02 Phasing Undo"] = {
425785,
},
["기억 셰이더"] = {
425788,
},
["교묘한 꽃피는 가시가죽 소환"] = {
425792,
},
["교묘한 신록의 숲수호자 소환"] = {
425799,
},
["휘몰아치는 불지옥"] = {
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
["불꽃의 수액"] = {
425819,
425820,
},
["어둠의 도래"] = {
425825,
},
["흐릿한 변화의 기반"] = {
425837,
},
["백열의 정수"] = {
430170,
},
["배로 이동 - 서서히 어두워짐"] = {
425840,
425981,
},
["[DND] Magical Murloc Monument"] = {
425843,
},
["변했다옳"] = {
425846,
},
["Wave Phase [DNT]"] = {
425852,
},
["Spawn Wave 1 [DNT]"] = {
425855,
},
["꿈씨앗"] = {
425856,
},
["Flag Account Tracking Quest"] = {
425878,
},
["뒤쫓는 지옥불"] = {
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
["성장 점화"] = {
425888,
425889,
425890,
},
["반투스 룬: 옹이뿌리"] = {
425896,
425905,
425917,
425925,
425934,
425943,
},
["반투스 룬: 잔혹한 이기라"] = {
425897,
425906,
425918,
425926,
425935,
425944,
},
["반투스 룬: 볼코로스"] = {
425898,
425907,
425919,
425927,
425936,
425945,
},
["반투스 룬: 꿈의 의회"] = {
425899,
425908,
425920,
425928,
425937,
425946,
},
["반투스 룬: 라로다르"] = {
425900,
425909,
425921,
425929,
},
["반투스 룬: 틴드랄 세이지스위프트"] = {
425901,
425912,
425923,
425932,
425941,
425948,
},
["반투스 룬: 스몰데론"] = {
425902,
425911,
425931,
425940,
425950,
425951,
},
["반투스 룬: 광염의 피락"] = {
425903,
425913,
425924,
425933,
425942,
425949,
},
["반투스 룬: 니무에"] = {
425904,
425910,
425922,
425930,
},
["반투스 룬: 불꽃지기 라로다르"] = {
425938,
425947,
},
["반투스 룬: 순환의 방직공 니무에"] = {
425939,
},
["[DNT] Reverse cast ring visual"] = {
425952,
},
["구조된 새끼 달빛야수"] = {
425953,
428261,
},
["증폭의 서"] = {
425968,
},
["[DNT] I'm on a Bird"] = {
425976,
429421,
},
["[DNT] Ping Bird"] = {
425979,
},
["평온초 수면"] = {
426001,
},
["Cleansed Dream Spirit"] = {
426009,
},
["경주 시간: 이세라의 초대"] = {
426026,
},
["경주 시간: 이글거리는 질주로"] = {
426027,
},
["경주 시간: 초록빛 모험로"] = {
426028,
},
["경주 시간: 해안선 굽이로"] = {
426029,
},
["경주 시간: 나무그늘 경연로"] = {
426030,
},
["경주 시간: 에메랄드 산책로"] = {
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
["자기 자신 아님"] = {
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
["칼날 복귀"] = {
426113,
},
["뒤틀린 칼날"] = {
426253,
},
["악귀"] = {
426115,
},
["[DNT] Sleepy Sheep Charged"] = {
426118,
},
["[DNT] Weapon Visual Cosmetic Aura"] = {
426124,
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
["조심스럽게 깃털 슬쩍하기"] = {
426183,
},
["Statue Shrine Visual"] = {
426204,
},
["최근 부활함"] = {
426208,
465627,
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
["이글거리는 응결체"] = {
426242,
426256,
},
["[DNT] Beckon Trigger"] = {
426248,
},
["상호작용 업데이터"] = {
426250,
},
["Stone Credit [DNT]"] = {
426255,
},
["불꽃 난타"] = {
426259,
426260,
440627,
},
["멈추지 않는 불길"] = {
426261,
440625,
},
["라로다르의 이글거리는 몽상"] = {
426262,
},
["가시덤불 방벽"] = {
426382,
},
["부서진 마음"] = {
426271,
},
["최근 깃털 뽑힘"] = {
426272,
},
["한손 머리 조르기"] = {
426275,
426277,
426278,
426619,
440490,
443781,
448026,
},
["최후의 상처"] = {
426284,
},
["관목 화재"] = {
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
["공허 감염"] = {
1306869,
1307016,
},
["꿈의 진수"] = {
426312,
},
["회복의 가시덤불"] = {
426321,
},
["활력의 가시덤불"] = {
426322,
},
["활성화된 룬"] = {
426323,
426330,
},
["Party Visible [DNT]"] = {
426333,
},
["진화!"] = {
426337,
426342,
},
["[DNT] Gossip Ping"] = {
426340,
},
["틴드랄의 조류 환상"] = {
426341,
},
["격리된 폭발"] = {
426344,
},
["아티카의 동굴 횃불"] = {
426360,
},
["시험용 - 빠른 AI 재사용 대기시간 회복 토템"] = {
426363,
},
["차디찬 어둠"] = {
426365,
},
["[dnt] spawn visuals"] = {
426367,
},
["어둠불꽃 회전베기"] = {
426368,
426369,
426370,
426371,
426374,
},
["축제 양말"] = {
426379,
},
["[DNT] Toxic Visual"] = {
426383,
},
["보호의 뿌리"] = {
426385,
},
["이글거리는 덤불가시"] = {
427160,
},
["잠자는 꿈"] = {
426388,
426603,
},
["번영하는 꿈"] = {
426411,
426412,
},
["Torchsnarl Target [DNT]"] = {
426395,
426396,
},
["타오르는 탈태"] = {
426398,
},
["돌 세례"] = {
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
["꿈으로 투영"] = {
426425,
426430,
427282,
427284,
429712,
429722,
},
["꿈의 차원문"] = {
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
["신록의 끈"] = {
426468,
},
["[DNT] Rambleshire Durzan Interaction"] = {
426435,
},
["코볼트 부관 피해 감소"] = {
426436,
},
["Cosmetic - Fire (with Sound) - Small"] = {
426437,
},
["대규모 무효화 연마"] = {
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
["옹이진 뿌리"] = {
426514,
463433,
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
["화염 요마 시험용"] = {
426528,
},
["화염 대화"] = {
426531,
426533,
426538,
429067,
429083,
429496,
},
["덩굴손 생성"] = {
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
["멸절의 불길"] = {
426553,
},
["무료 시식"] = {
426556,
},
["벌꿀 잿불맥주"] = {
426557,
426558,
},
["Gift>Cheer [DNT]"] = {
426559,
},
["Conversation Aura: Talk/Question/Gift [DNT]"] = {
426560,
},
["덤벼라!"] = {
426561,
},
["찰나의 유대"] = {
426563,
},
["끈 찾기"] = {
426573,
},
["용암 충전"] = {
426578,
},
["충격적인 비밀"] = {
426588,
},
["어둠추적자"] = {
426594,
},
["[DNT] Heart Fireworks"] = {
426610,
},
["[DNT]Fire Beam Area Trigger Check"] = {
426615,
},
["굽이치는 맹공"] = {
426618,
428291,
},
["여분의 투영석"] = {
426621,
426622,
},
["묘목의 감사 인사"] = {
426631,
},
["튼튼한 팔"] = {
426628,
426632,
},
["[DNT] Face Dest Client Cast Spell Aura"] = {
426634,
},
["낭만적인 휴양지"] = {
426636,
},
["흥미진진한 휴양지"] = {
426637,
},
["고즈넉한 휴양지"] = {
426638,
},
["불쾌한 경험"] = {
426641,
},
["이글거리는 나무정령 묘목"] = {
426642,
427177,
},
["산성 탄막"] = {
432393,
432394,
},
["회색 구릉지 휴양지"] = {
426654,
},
["도우미 위습"] = {
426658,
},
["서슬 아귀"] = {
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
["전기의 아귀"] = {
426673,
426675,
},
["아미드랏실의 껍질"] = {
426680,
},
["Kobold Lt Ping [DNT]"] = {
426682,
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
["특이한 동물"] = {
426709,
427314,
},
["꽃이 아니잖아!"] = {
426711,
},
["좁혀드는 파괴"] = {
426725,
},
["Naz'jar Spiritmender Cosmetics"] = {
426728,
},
["꿈의 감독관 문장"] = {
427623,
428982,
},
["껍질파괴자"] = {
426741,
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
["던전 지원"] = {
426756,
},
["빌린 사진기"] = {
426769,
},
["사진 촬영"] = {
426772,
1256054,
1283401,
},
["Naz'jar Tempest Witch Cosmetics"] = {
426774,
},
["무위의 작렬"] = {
426796,
426797,
426835,
1254900,
1254927,
1266971,
},
["복제의 포자"] = {
426809,
},
["우르크토스의 선물"] = {
426810,
432329,
},
["암흑불길 타락"] = {
426815,
},
["PH.Melee spell"] = {
426818,
},
["똬리를 튼 뱀 우상"] = {
427056,
},
["신성한 협곡 낫"] = {
426838,
426839,
429417,
429419,
432470,
},
["차가운 융합"] = {
426846,
},
["공기 밀폐"] = {
426853,
460685,
462053,
1246744,
},
["나그란드 휴양지"] = {
426859,
},
["Void earth elemental Cosmetic"] = {
426862,
},
["화염전파자 사라짐"] = {
426864,
426867,
426870,
},
["초강력 질주"] = {
426875,
426876,
},
["Greenstone Stalactite (DNT)"] = {
426877,
},
["밀랍인도자"] = {
426879,
426885,
},
["[DNT] Gift Delivery"] = {
426881,
},
["머리 강타!"] = {
426883,
432135,
456823,
1233209,
},
["페랄라스 휴양지"] = {
426886,
},
["빛의 탐식자"] = {
426887,
},
["중형 탄환"] = {
426891,
},
["양초 보유"] = {
426892,
426896,
1217692,
},
["살생"] = {
426895,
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
["편지 들고 있음"] = {
426915,
},
["꽃 들고 있음"] = {
426918,
443809,
},
["풍미의 책 들고 있음"] = {
426922,
},
["물고기 조각"] = {
426934,
428109,
},
["[DNT] Summon Nae'dra"] = {
426935,
},
["주먹 들기"] = {
426948,
},
["Keep Battlefield Active [DNT]"] = {
426949,
},
["비밀 땅굴 안에 있음"] = {
426954,
},
["Transform: Invisible Stalker + ImmunePC/NPC"] = {
426957,
},
["기억석 사라짐"] = {
426959,
426960,
431426,
},
["꿈의 티끌 소환"] = {
426961,
},
["불꽃의 흡수"] = {
426962,
426963,
429777,
429778,
429779,
429780,
429783,
429784,
},
["잿불폭포"] = {
1281526,
},
["포도주 통 운반"] = {
427003,
},
["[DNT] Sword Trigger"] = {
427004,
},
["강아지 이끎"] = {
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
["핍의 명령"] = {
427016,
},
["[DNT] Polymorph Bomb Blocker"] = {
427018,
},
["꿈의 방벽"] = {
427021,
},
["Spawn Spell - Artifact Bunny 2[DNT]"] = {
427029,
},
["[DNT] Despawn Puppy"] = {
427039,
},
["로스카의 바람의 토템"] = {
427048,
},
["이벨린"] = {
427050,
427051,
427827,
427839,
427845,
},
["기회주의자"] = {
427055,
436462,
444774,
456120,
},
["[DNT] Ping Current Target"] = {
427060,
},
["윤회의 십자가"] = {
427071,
},
["[DNT]Dream Ephemera Infusion Kill Credit"] = {
427077,
},
["찌릿찌릿한 석영"] = {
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
["희귀 보석 화물"] = {
427109,
},
["다이아몬드 화물"] = {
427111,
},
["Orange Bandana [DNT]"] = {
427115,
},
["[DNT] Nymue Energy Controller"] = {
427122,
},
["변덕쟁이 메기 세나"] = {
427126,
},
["조율된 낚시꾼"] = {
427145,
},
["[DNT] Sitting and Fishing"] = {
427146,
},
["어둠의 존재"] = {
427155,
427156,
473435,
},
["변신: 칼날이빨"] = {
427159,
},
["정수 접합"] = {
427206,
},
["변신: 오후나"] = {
427162,
},
["변신: 덥썩이"] = {
427169,
},
["L1 Credit [DNT]"] = {
427171,
},
["진균 감염"] = {
427172,
442197,
454199,
},
["폭주하는 실험"] = {
427174,
},
["Crystal Beams [DNT]"] = {
427178,
},
["러쉬카에 모조 주입 중"] = {
427181,
},
["Thunder Clap Visual Mod"] = {
427183,
},
["나선 분출"] = {
427201,
429184,
},
["[DNT] Charging Up That Hill Ending"] = {
427198,
},
["격정적인 바람"] = {
427202,
},
["기력 50%로 설정"] = {
427210,
},
["혼합물 중화"] = {
427214,
},
["꿈의 족쇄"] = {
427215,
},
["별바라기"] = {
1253751,
},
["로스카의 대지의 토템"] = {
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
["사망을 익사로 대체 (이후 얼림)"] = {
427239,
},
["[DNT] Intermission Teleport"] = {
427243,
427244,
},
["음식 수레 내용물"] = {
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
["튀어오르기!"] = {
427254,
427255,
},
["투기장"] = {
427256,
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
["쇄도하는 불꽃"] = {
427544,
427547,
},
["[DNT] Platform Area Trigger Creation"] = {
427301,
},
["스프리건 시야"] = {
427303,
},
["[DNT] Conversation Visible"] = {
427320,
},
["충전된 폭격"] = {
427325,
},
["아가미고블린 사냥꾼"] = {
427326,
},
["Spirit Return [DNT]"] = {
427340,
430941,
},
["투영된 꿈"] = {
427349,
},
["무시"] = {
427355,
436736,
442611,
465239,
},
["촬영 자세"] = {
427375,
},
["[DNT] Spellvis for Drakonid Brush 01"] = {
427380,
},
["큰 덩치 버섯"] = {
427381,
},
["웃고 있지 않음"] = {
427385,
},
["측면"] = {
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
["찌릿찌릿한 분쇄"] = {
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
["열렬한 반대"] = {
427413,
},
["작렬의 물보라"] = {
427415,
427416,
428997,
},
["[DNT] Dump Gifts"] = {
427418,
},
["음식 찾기"] = {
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
["인도하는 빛"] = {
427445,
},
["응결된 수액덩이"] = {
427451,
427452,
427674,
},
["점성 점액"] = {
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
["유독한 방출"] = {
428459,
444919,
},
["[DNT] Conversation Debug"] = {
427520,
},
["자기애"] = {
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
["로아의 어둠"] = {
427548,
},
["[DNT] Check Self Care Credit"] = {
427550,
},
["[DNT]Area Aura"] = {
427551,
},
["육중한 착지"] = {
427554,
1313317,
1313319,
},
["[DNT] Sparkles"] = {
427561,
430983,
},
["호숫가 휴양지"] = {
427568,
},
["Aura Periodic Talk>Laugh (STRINGID target) [DNT]"] = {
427570,
448288,
},
["로아의 시련 의식"] = {
427573,
},
["Ritual Done [DNT]"] = {
427575,
},
["[DNT] Training Dummy Credit Aura"] = {
427582,
},
["굳건한 분노"] = {
427591,
},
["분출하는 잔해"] = {
427588,
427593,
427594,
427595,
},
["WAS삽순환 정신 집중"] = {
427598,
},
["Mount Mana Ray [DNT]"] = {
427600,
},
["꿈의 일심동체 집합"] = {
427604,
427605,
427606,
427607,
},
["Faction Override [DNT]"] = {
427608,
},
["약병 가득 채움"] = {
427610,
427615,
427617,
427618,
427619,
427620,
},
["로스카의 불의 토템"] = {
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
["고릴라 힘자랑"] = {
427638,
427666,
},
["타성"] = {
427640,
427641,
1215159,
},
["원시 강타"] = {
427656,
427657,
427658,
427659,
427660,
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
["[DNT] Relax Kill Credit"] = {
427680,
428423,
},
["Superbloom: Flag Fruit Quests [DNT]"] = {
427685,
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
["꽃을 받음!"] = {
427701,
},
["싹트는 간헐천"] = {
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
["겨울의 쇄도"] = {
427761,
427763,
},
["내면의 화염"] = {
427775,
427918,
1224451,
},
["반사의 춤"] = {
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
["내 사전에 죽음은 없다"] = {
427794,
},
["꿈의 격노"] = {
427795,
},
["완벽할 정도로 온전하고 극도로 희귀한 멧돼지의 간"] = {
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
["화염 위장"] = {
427821,
},
["[DNT] Spellvis for Painter's Palette 01"] = {
427822,
},
["혼돈의 심판"] = {
427823,
427828,
427852,
},
["살게라이트 조각"] = {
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
["면역 강화"] = {
427836,
},
["톱니바퀴 부메랑"] = {
427841,
427864,
427889,
},
["[DNT] Reset Kill Count"] = {
427838,
},
["반응성 포자"] = {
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
["해방된 공허"] = {
427865,
},
["드러난 공허"] = {
427872,
},
["[DNT] Stitches Scenario Marker"] = {
427874,
},
["Crystal Credit [DNT]"] = {
427881,
},
["가열로 부채질"] = {
427894,
},
["불씨화살 폭풍"] = {
427920,
427921,
439640,
},
["[DNT] Pumpkin Scenario Marker"] = {
427923,
},
["핍 복제"] = {
427925,
427926,
427927,
},
["Crystal Location [DNT]"] = {
427935,
},
["아이템 1 - 부여/유지 오라"] = {
427936,
},
["10.2.5 AA Dowsing - Item 1 - 2. Summon"] = {
427937,
},
["중독시키는 중"] = {
427938,
1265510,
1265516,
1265518,
1265520,
1265521,
1265522,
},
["아이템 2 - 부여/유지 오라"] = {
427941,
},
["10.2.5 AA Dowsing - Item 2 - 2. Summon"] = {
427942,
},
["아이템 3 - 부여/유지 오라"] = {
427943,
},
["10.2.5 AA Dowsing - Item 3 - 2. Summon"] = {
427944,
},
["첫 번째 빛"] = {
427946,
},
["자각의 독기"] = {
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
["스내글볼트와 수사"] = {
427966,
427967,
430204,
430205,
},
["껄렁두꺼비 소환"] = {
427972,
427973,
},
["화염 수정구"] = {
427977,
428553,
428556,
428558,
443918,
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
["파수꾼 신호탄"] = {
433949,
},
["지글거리는 껄렁두꺼비"] = {
427995,
},
["아귀"] = {
427996,
},
["[DNT] Hakkar Scenario Marker"] = {
427997,
},
["[DNT] Prototype - Attack 02"] = {
427998,
},
["각성의 전당 들어가기"] = {
428002,
459284,
},
["로뮬 부르기"] = {
428007,
428008,
431236,
},
["뿔두꺼비 행진"] = {
428015,
428016,
},
["각성의 전당 나가기"] = {
428017,
428649,
},
["Please Clap [DNT]"] = {
428040,
},
["Generator Teleports [DNT]"] = {
428044,
},
["뿔꺼비의 용사"] = {
428049,
},
["제압의 포효"] = {
428066,
},
["공허불꽃 죽음이륜차"] = {
1231057,
},
["등장 / 소멸"] = {
428070,
},
["[DNT] Dream Ephemera Reset"] = {
428073,
},
["꿈의 걸음"] = {
428102,
},
["빙하 융합"] = {
428083,
},
["[DNT] Southshore vs Tarren Mill Scenario Marker"] = {
428085,
},
["멀록 도약 돌진"] = {
428087,
428107,
},
["Heritage Troll 1st Pass Info Dump [DNT]"] = {
428091,
428093,
},
["새끼용의 꿈꾸는 문장"] = {
428095,
},
["[DNT] Fish 1 Ridden"] = {
428098,
},
["[DNT] Guardian: Scenario Summon"] = {
428099,
},
["당기는 중..."] = {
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
["네이드라 냠냠"] = {
428110,
},
["물 웅덩이"] = {
428114,
},
["Self - Reward World Text [DNT] + Cooldown"] = {
428115,
},
["무제한 밀랍"] = {
428117,
},
["[DNT] Prototype - Minus Attack"] = {
428118,
},
["용암포"] = {
449167,
},
["영광스러운 명예의 훈장"] = {
428121,
432165,
},
["지옥 확대경"] = {
428124,
},
["위장함"] = {
428125,
},
["[DNT] Spellvis for Dragon Sign Placard 01"] = {
428129,
},
["[DNT] Prototype - Attack 03"] = {
428136,
},
["공간 압축"] = {
428207,
},
["[DNT] Summon Faerie Dragon"] = {
428141,
},
["[DNT]Dragon Green Cast Hand Low"] = {
428145,
},
["저속 충돌"] = {
428147,
428152,
428156,
428157,
428159,
428163,
},
["어둠결속 룬 동요"] = {
428153,
},
["[DNT] Test Conversation"] = {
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
["퍼져가는 감염"] = {
428177,
},
["불안정한 친화"] = {
428179,
},
["뜨거운 새벽주"] = {
428180,
429916,
455019,
},
["만능 폭풍"] = {
428197,
428198,
428199,
},
["[DNT] Summon Spiders"] = {
428185,
},
["거미 파열"] = {
428186,
},
["해체의 모래"] = {
428188,
428191,
436523,
436524,
1232807,
1232808,
},
["무에젤라의 우상"] = {
428189,
},
["Mueh'zala's Icon [Remove] [DNT]"] = {
428192,
},
["[DNT] Q'onzu Revert Transformation"] = {
428193,
},
["화염의 인도자 아누렐로스 고삐"] = {
428195,
},
["뜨거운 새벽주 던지기"] = {
428196,
},
["고철의 노래"] = {
428202,
428204,
428212,
428213,
428242,
428670,
430016,
430017,
},
["거미의 파멸"] = {
428203,
},
["포자 환영"] = {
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
["릴리안이 따르는 중"] = {
428216,
},
["[DNT] Summon Daughter Validate"] = {
428220,
},
["양초 성역"] = {
428225,
},
["고통의 상흔"] = {
428232,
},
["배기구"] = {
428239,
429467,
445541,
471583,
1235313,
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
["병기: 비룡파괴자의 쐐기 망치"] = {
428259,
},
["비장의 한 수"] = {
428268,
429138,
442334,
},
["직조의 공명"] = {
428273,
},
["씨앗 심기 보상 감소 초기화"] = {
428280,
},
["자신 - 씨앗 심기 보상 감소 초기화"] = {
428282,
},
["Tutorial - Started Q02 [DNT]"] = {
428284,
},
["Accompanied by Vyranoth [dnt]"] = {
428288,
428290,
},
["빌드 최적화"] = {
428292,
},
["질풍 삼지창"] = {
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
["오염된 노움 소환"] = {
428333,
428335,
},
["[DNT] Scene: Play Placeholder"] = {
428340,
465231,
473863,
1213938,
1216165,
},
["먹물 우두머리 소환"] = {
428346,
428347,
428348,
428349,
428356,
428357,
428590,
},
["지옥의 기원"] = {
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
["집중된 뇌우"] = {
428375,
},
["차내기!"] = {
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
["공포를 부르는 쾌속"] = {
428387,
428389,
},
["Prepare to Trigger FBB [DNT]"] = {
428390,
},
["Generic - Cannot Follow Player"] = {
428391,
},
["원한의 복원"] = {
428394,
},
["개화"] = {
428398,
1246343,
},
["말소의 세례"] = {
428399,
428401,
428406,
428407,
},
["Channel: Ancient Channel Green Magic [DNT]"] = {
428408,
},
["난타 시간!"] = {
428412,
},
["얼큰한 탄산 음료"] = {
428413,
428414,
},
["아키나이의 환영"] = {
428417,
430922,
},
["[DNT] Research - Site 02 - Aura"] = {
428419,
},
["낚시 중"] = {
428420,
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
["자각 저항력 약화"] = {
428479,
},
["환희에 찬 처형"] = {
428486,
428487,
428488,
},
["[DNT] Rose Buff"] = {
428494,
},
["[DNT] Teleport to Scenario"] = {
428496,
433190,
465496,
},
["타오르는 점증"] = {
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
["악마의 의식"] = {
428514,
},
["집회의 비밀"] = {
428518,
},
["Shadow Aura (DNT)"] = {
428529,
},
["Cleanup After Cutscene TPT [DNT]"] = {
428534,
},
["조화 이루기"] = {
456491,
},
["[DNT] Mythic Add Energy Controller"] = {
428543,
},
["전율 감각"] = {
428546,
428551,
429264,
429276,
431696,
},
["고철 입방체"] = {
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
["빛나는 인장"] = {
428557,
428595,
},
["Tiki Mask Visual"] = {
428559,
},
["연회 시작"] = {
428562,
},
["잠복자"] = {
428572,
429842,
459681,
459682,
},
["공성전 시작"] = {
428574,
},
["전역 퀘스트 시작"] = {
428575,
},
["금고 시작"] = {
428576,
},
["연구원들 시작"] = {
428578,
},
["냄새 추적 시작"] = {
428579,
},
["열화 시작"] = {
428580,
},
["시간의 균열 시작"] = {
428581,
},
["꿈결쇄도 시작"] = {
428582,
},
["만개화 시작"] = {
428583,
},
["에메랄드 은총 시작"] = {
428584,
},
["[DNT] Green Hills Scenario Marker"] = {
428585,
},
["Fel Spreader Decal [DNT]"] = {
428586,
},
["니힐람의 메아리"] = {
428587,
},
["Sparring Aura: Attack2H [DNT] - interruptable"] = {
428592,
},
["양손공격>전투부상 - 방해 가능"] = {
428593,
},
["믿음의 폭우"] = {
428594,
428617,
428619,
428632,
},
["후퇴 실행"] = {
428599,
449866,
},
["승천의 불길"] = {
428603,
},
["전투검에 의지한 삶"] = {
428607,
428608,
},
["[DNT] Hold Camera"] = {
428614,
471546,
},
["침범하는 성장물 광선"] = {
428624,
},
["Stormrider Ping <DNT>"] = {
428630,
},
["[DNT] Giant Robo Rust"] = {
428635,
},
["타오르는 성장물"] = {
428636,
430020,
},
["러쉬카 착용 중"] = {
428638,
448177,
},
["안식"] = {
428643,
},
["초콜릿 광란"] = {
428653,
},
["Cancel All Holding Ingredient Auras [DNT]"] = {
428662,
},
["[DNT]Cosmetic Salute"] = {
428664,
},
["정화의 흐름"] = {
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
["기계의 부름"] = {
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
["잡초 고리"] = {
428725,
},
["Objective 2- Step 3 Event [DNT]"] = {
428727,
},
["잡초 구역 공격자 확인"] = {
428729,
},
["숲의 조화"] = {
428731,
428735,
428737,
},
["복장: 드레나이의 명맥"] = {
1270287,
},
["복장: 텔하마트의 또 다른 징표"] = {
428742,
},
["복장: 잃어버린 엠바리의 또 다른 징표"] = {
428744,
},
["복장: 사원 텔하마트의 인내력"] = {
428745,
},
["화염살이"] = {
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
["탈것 차단"] = {
428760,
},
["깃털 폭탄"] = {
428766,
},
["협의회 지원 수락"] = {
428772,
},
["Uninteractible Dummy Spell"] = {
428777,
428778,
},
["구출된 새끼용"] = {
428781,
},
["고고학 보급품"] = {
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
["춤추는 꿈갈퀴"] = {
428814,
428883,
},
["Generic Hint"] = {
428821,
},
["신록의 분출"] = {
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
["환기 활성화"] = {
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
["조각 폭풍"] = {
428884,
},
["제나타에게 유물 배달!"] = {
428891,
},
["바위파괴자 강타"] = {
428894,
},
["잿빛 파멸"] = {
428896,
},
["Forsaken Attack [DNT]"] = {
428897,
},
["싹트는 꿈보물"] = {
428903,
},
["피어나는 꿈보물"] = {
428905,
},
["만발하는 꿈보물"] = {
428906,
},
["경매품 책장"] = {
428910,
},
["영혼각인 마법진"] = {
428911,
},
["[DNT] Apply Costume"] = {
428923,
471666,
},
["움켜쥐는 촉수"] = {
428926,
428939,
428942,
},
["묶음 경매"] = {
428928,
428978,
428981,
},
["Cosmetic - Holy Precast and Holy Flash Cast [DNT]"] = {
428945,
},
["오작동하는 안전 밧줄"] = {
428947,
},
["활기찬 번영"] = {
428948,
428949,
},
["Zenata Delivery Conversationn [DNT]"] = {
428950,
},
["Waxbeard Kill Taunt [DNT]"] = {
428953,
},
["어둠불꽃 망령"] = {
428954,
430441,
},
["[DNT] Sprucecrown Beam"] = {
428955,
},
["타오르는 시련"] = {
428962,
428963,
},
["어둠의 시련"] = {
428965,
428966,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath (Scale 0.75, Up 0.2) - Pets"] = {
428975,
},
["[DNT] Force Walk"] = {
428976,
},
["흉포한 덤불"] = {
428987,
428992,
},
["Elemental Death [DNT]"] = {
428990,
},
["책장 약탈"] = {
429004,
},
["변화의 기운"] = {
429015,
},
["양초 분산"] = {
429019,
},
["[DNT] Summon Mount Set [Dragonriding]"] = {
429022,
},
["중앙 진지로 통하는 차원문"] = {
429034,
},
["세찬 폭풍 토템"] = {
429036,
429037,
},
["Stun Visuals - Cloudsong [DNT]"] = {
429042,
},
["빗발치는 어둠"] = {
429046,
429047,
},
["당찬 새끼 오리"] = {
429053,
},
["야생의 새끼 오리"] = {
429055,
},
["땅끝진드기"] = {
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
["농축된 식생"] = {
429062,
},
["지맥수사슴"] = {
429064,
},
["욕구 불만 해소 중"] = {
429066,
},
["새끼 폴리아"] = {
429068,
},
["수액갉작이"] = {
429070,
},
["녹아내린 돌 방벽"] = {
429071,
},
["아나이힐란의 고함"] = {
429072,
},
["흉터팽이"] = {
429073,
},
["자갈껍질"] = {
429074,
},
["[DNT] Threat Assignment"] = {
429076,
},
["Stun Visuals - Gnarlroot [DNT]"] = {
429080,
},
["무에젤라 오라"] = {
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
["Lukou Aura (DNT)"] = {
429100,
},
["전체 지역 시나리오 조종기"] = {
429102,
445299,
450755,
},
["전체 지역 시나리오 진행"] = {
429104,
445296,
450753,
},
["[DNT] Void Zone - Creature Control - Spawn Spell"] = {
429111,
},
["전체 지역 시나리오 차단"] = {
429112,
445298,
450751,
},
["지옥불 활력"] = {
429115,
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
["지옥불 보루"] = {
429130,
},
["불 세례"] = {
1287790,
1287791,
},
["응축된 계도의 피지"] = {
429239,
},
["문양: 달빛 카멜레온"] = {
429140,
},
["[DNT] Update Phases on Aura Removed"] = {
429148,
},
["Set ImmuneNPC OFF"] = {
429161,
},
["고룡혓바닥 행상인 소환"] = {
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
["낭만적인 석양"] = {
429190,
},
["낭만적인 석양 유지"] = {
429191,
},
["한밤의 반딧불이"] = {
429192,
},
["[DNT] Ram Brother Butting"] = {
429193,
},
["한밤의 반딧불이 유지"] = {
429194,
},
["폭우 유지"] = {
429197,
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
["글레이브의 용사"] = {
429211,
},
["[DNT] Sound Smoketest Beam"] = {
429220,
},
["수석땜장이의 보호막"] = {
429231,
429232,
},
["굴레를 벗어난 질서(기타, 자신)"] = {
429235,
},
["원시의 발생"] = {
429246,
},
["Found Special Rock [DNT]"] = {
429253,
},
["수성 탐지"] = {
429648,
429649,
429650,
},
["[DNT] Local Stories Quest Unlock"] = {
429258,
},
["농축된 수성"] = {
429262,
},
["살려줘어어!!!"] = {
429266,
},
["제리타크의 방어"] = {
429268,
429594,
429595,
},
["[DNT] Portal Active"] = {
429269,
},
["고대의 회생"] = {
429272,
},
["바쉬르로 통하는 차원문"] = {
429274,
},
["만신창이"] = {
429277,
447513,
1269486,
},
["두터운 땅"] = {
429279,
},
["Gnarlroot Name Change [DNT]"] = {
429285,
},
["Elderbranch Name Change [DNT]"] = {
429287,
},
["Cloudsong Name Change [DNT]"] = {
429289,
},
["로스카에게 유물 배달!"] = {
429291,
},
["니로빈에게 유물 배달!"] = {
429293,
},
["Nirobin Delivery Conversation [DNT]"] = {
429294,
},
["고독한 늑대의 용기"] = {
429296,
},
["Roska Delivery Conversation [DNT]"] = {
429299,
},
["드러스트바로 통하는 차원문"] = {
429302,
},
["시간의 길로 통하는 차원문"] = {
429322,
},
["가죽세공 오라 제거"] = {
429331,
},
["마법부여 오라 제거"] = {
429333,
},
["주문각인 오라 제거"] = {
429334,
},
["회피 및 무기 막기 제거"] = {
429342,
},
["Gilgoblin Cosmetics"] = {
429345,
},
["Return to Default Cosmetic"] = {
429362,
},
["열악한 장비의 기억"] = {
429376,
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
["숲의 감화"] = {
429402,
},
["[DNT] Defias Bandanas++"] = {
429403,
},
["도끼 부메랑"] = {
429411,
429413,
},
["강렬한 강화"] = {
429420,
},
["고독한 늑대의 통찰"] = {
429424,
},
["대지 파열 토템"] = {
429427,
},
["Not Used"] = {
455992,
},
["지식을 찾는 여정!"] = {
429461,
},
["[DNT] Defias Bandanas Quest Activate"] = {
429463,
},
["[DNT] Any Quest Completed"] = {
429466,
},
["악몽의 찌르기"] = {
429476,
},
["박 갈고리"] = {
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
["바위 치우기"] = {
429488,
},
["박 끌어당김"] = {
429489,
},
["돌 무더기"] = {
429490,
429494,
429495,
},
["[DNT] Devour Essence"] = {
429492,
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
["시큼한 어둠진드기 소환"] = {
429517,
429518,
},
["굼뜨미"] = {
429522,
},
["달의 부름"] = {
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
["장비 검열"] = {
452897,
},
["[DNT] Love Letter"] = {
429554,
},
["자철석 충전"] = {
429555,
},
["땅울림 신발"] = {
429558,
},
["Gear Area Trigger"] = {
429562,
429564,
429574,
},
["주황색 속임수!"] = {
429569,
429885,
},
["[DNT] Gold Dust Quest Activate"] = {
429571,
},
["[DNT] Love Letters Quest Activate"] = {
429572,
},
["육중한 휘두르기"] = {
429576,
},
["10.7 - promo - WAR Machine - Foil Heal up"] = {
429577,
},
["심연의 지배"] = {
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
["다가오는 베틀"] = {
429615,
429681,
429682,
429684,
429986,
430367,
},
["사술 토템"] = {
429622,
},
["거인의 힘"] = {
429634,
440989,
},
["거신의 지배"] = {
429636,
},
["일기당천"] = {
429637,
},
["무예의 고수"] = {
429638,
},
["해골전율자"] = {
429639,
458480,
},
["전투의 해일"] = {
429641,
},
["근육과 상흔의 산"] = {
429642,
},
["강압"] = {
429643,
},
["익숙한 고통"] = {
429644,
},
["힘은 힘을 부르는 법"] = {
429645,
},
["강대한 심폐 지구력"] = {
429646,
},
["숙련된 공격"] = {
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
["양초 불길"] = {
429670,
429675,
429706,
},
["[DNT] Near a City Guard"] = {
429689,
},
["차가운 커피"] = {
429691,
},
["[DNT] Marker Aura - Searing Gorge"] = {
429693,
},
["극장 이벤트"] = {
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
["형성되는 화염"] = {
429710,
},
["전체 지역 시나리오 사전 패치 우두머리 + 광고"] = {
429715,
445297,
450750,
},
["코볼트 도약"] = {
429717,
429718,
429727,
},
["공허 강타"] = {
1264581,
1271976,
1272295,
},
["[DNT] Void Zone Creature Init"] = {
429738,
},
["레미"] = {
429739,
451914,
},
["충전된 수정"] = {
429744,
432902,
1236135,
1236169,
1236279,
1241240,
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
["대지 세례"] = {
429776,
},
["[DNT] Summon ODIE"] = {
429786,
},
["[DNT] Trade District Aura"] = {
429789,
},
["청동너클 주먹밥"] = {
429799,
},
["Q2ABC 수락 대화"] = {
429800,
},
["브락스의 청동너클"] = {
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
["길들인 풍뎅이"] = {
429816,
},
["[DNT]Egg Sac Spell Visual"] = {
429833,
},
["자신 - 보상 월드 텍스트"] = {
429840,
430259,
430268,
},
["텔드랏실의 기억"] = {
429873,
},
["텔드랏실의 영혼"] = {
429874,
431585,
},
["세찬 돌풍"] = {
429877,
429879,
},
["떨쳐내기"] = {
429878,
},
["바람의 성역"] = {
429880,
430280,
443868,
443871,
452743,
452746,
},
["호흡 가능한 공기"] = {
429881,
},
["마나 물약 던지기"] = {
429882,
429883,
},
["연구 시작"] = {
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
["란코라의 손길"] = {
429893,
},
["신화 깃털 목표 지점 시각효과"] = {
429897,
},
["나스레자의 암울"] = {
429899,
},
["[DNT] Ramulost Rumors Kill Credit Kiespuch"] = {
429901,
},
["케르잔의 잔혹성"] = {
429902,
},
["불길붙이"] = {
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
["지옥의 기계"] = {
429917,
},
["[DNT] Witherbark Raptor - Auto Attack"] = {
429918,
},
["[DNT] Target Point"] = {
429922,
},
["과잉 각성 상태"] = {
429924,
},
["트로그 기차!"] = {
429925,
},
["송로 수확"] = {
429927,
},
["해독제 던지기"] = {
429935,
429938,
},
["마력 깃든 고룡의 각성 문장"] = {
429945,
},
["마력 깃든 위상의 각성 문장"] = {
429947,
},
["마력 깃든 새끼용의 각성 문장"] = {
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
["[DNT]Make Beetle Animkit"] = {
429978,
},
["파고 또 파라, 풍뎅이야!"] = {
429979,
},
["자연의 투사체"] = {
429992,
429993,
},
["수수께끼의 존재"] = {
429994,
},
["잠든 드루이드"] = {
429995,
},
["불타는 고철"] = {
430000,
462373,
462376,
},
["물의 사술"] = {
430001,
430634,
452528,
1242668,
},
["Relic Cosmetic [DNT]"] = {
430015,
},
["오징어 당기기 완료"] = {
430022,
},
["이드위어드를 위한 삽!"] = {
430028,
},
["이드위어드를 위한 책!"] = {
430033,
},
["작살어"] = {
430036,
430037,
430039,
},
["불타는 비명"] = {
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
["Working: Using Rope [DNT]"] = {
430111,
},
["Skardyn Void Visual"] = {
430112,
},
["Attack2HL Modified: Rope Pull [DNT]"] = {
430114,
},
["흠뻑 젖은 수리 도구"] = {
430115,
},
["원격 타기"] = {
430118,
433180,
436009,
446117,
1286576,
},
["코비스 퇴치포"] = {
430119,
430137,
430162,
430176,
},
["[DNT] Challenge to Duel 2"] = {
430122,
},
["대체 좌석"] = {
430123,
},
["[DNT] Teleport to Golem Factory"] = {
430124,
},
["대상 지정 감전"] = {
430129,
430147,
},
["[DNT] Make Durzan Exhausted"] = {
430130,
},
["[DNT] Make Durzan Unexhausted"] = {
430132,
},
["8.0 통나무 운반"] = {
430135,
},
["예비용 대포"] = {
430138,
},
["Blizzcon 2023 Footage Phase (DTM)"] = {
430143,
},
["길 잃은 새끼용 1 RP 대사 오라"] = {
430144,
},
["[DNT] Void Zone Pirate Captain Visuals"] = {
430151,
},
["길 잃은 새끼용 2 RP 대사 오라"] = {
430152,
},
["길 잃은 새끼용 3 RP 대사 오라"] = {
430153,
},
["길 잃은 새끼용 4 RP 대사 오라"] = {
430154,
},
["길 잃은 새끼용 5 RP 대사 오라"] = {
430155,
},
["길 잃은 새끼용 6 RP 대사 오라"] = {
430156,
},
["Conversation Aura: Talk/Point/Cheer [DNT]"] = {
430159,
},
["Control Visual (Neutral)"] = {
430178,
},
["단계 시작 순간이동"] = {
430187,
},
["전투부대 스승 레벨링"] = {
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
["수레 제어 탈취 지점 유닛 서쪽"] = {
430216,
},
["Control Visual (Horde)"] = {
430220,
},
["Control Visual (Alliance)"] = {
430221,
},
["Bubbles (DNT)"] = {
430235,
},
["광신의 정화"] = {
430249,
430270,
430545,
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
["얼어붙은 출현"] = {
430274,
},
["아라시 치유 담당"] = {
430281,
},
["복장: 길니아스 귀족 정장"] = {
430283,
},
["[DNT] Death"] = {
430290,
1219173,
1330019,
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
["기적술"] = {
430315,
},
["구렁"] = {
430317,
1221194,
},
["5 레벨"] = {
430322,
448926,
1260954,
1260955,
1287585,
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
["레미 소환"] = {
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
["이드위어드를 위한 룬!"] = {
430344,
},
["섬세한 실험"] = {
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
["수리 설명서"] = {
430765,
},
["Honey Collected [DNT]"] = {
430359,
},
["해골 붓질"] = {
430361,
},
["Charged Crystal [DNT]"] = {
430365,
},
["[DNT] Impending Loom"] = {
430368,
430369,
430370,
430371,
430372,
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
["[DNT] Pirate Jump - Air Override Aura"] = {
430460,
},
["Runes Appear [DNT]"] = {
430461,
},
["광휘 분쇄"] = {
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
["불길로 타오르는 원한령"] = {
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
["황홀한 사랑의 배"] = {
430487,
430489,
},
["Lodestone Interact [DNT]"] = {
430490,
},
["윈드러너의 보호"] = {
430498,
430500,
431428,
431429,
444048,
444049,
452425,
452429,
},
["암흑불길 구토"] = {
430503,
430507,
431253,
},
["[DNT] ARTC - KAD"] = {
430505,
1248119,
},
["빛 보여주기"] = {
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
["찰나의 꽃"] = {
430533,
},
["[DNT] To Telogrus"] = {
430536,
},
["KC: 광산 장비"] = {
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
["10.2.5 HSAnn - Whizbang Portal"] = {
430556,
},
["위즈뱅 등장!"] = {
430557,
},
["등불 보여주기"] = {
430558,
},
["KC: 관문 개방"] = {
430561,
},
["신호 - 신병"] = {
430564,
},
["발레이르 스틸샷 소환"] = {
430567,
430568,
},
["[DNT] In Normal Phase"] = {
430569,
},
["드레나이트 운반"] = {
430572,
430578,
},
["[DNT] Surging Growth"] = {
430575,
},
["Draenite Credit [DNT]"] = {
430577,
},
["알가르 치유 물약"] = {
430590,
},
["알가르 마나 물약"] = {
430591,
},
["동굴살이의 기쁨"] = {
430592,
},
["잠자는 영혼 혈청"] = {
430593,
},
["조용한 발소리의 비약"] = {
430594,
},
["충격적인 계시의 비약"] = {
430595,
},
["기괴한 약병"] = {
430596,
},
["흔들림 없는 집중의 물약"] = {
430597,
},
["최전선의 물약"] = {
430598,
},
["절제된 물약"] = {
430599,
},
["환생한 치타의 물약"] = {
430600,
},
["절제된 공격성 영약"] = {
430601,
},
["절제된 신속 영약"] = {
430602,
},
["절제된 유연성 영약"] = {
430603,
},
["절제된 특화 영약"] = {
430604,
},
["연금술적 혼돈 영약"] = {
430605,
},
["보관함 해체"] = {
430609,
},
["구명의 은총 영약"] = {
430612,
},
["집중된 독창성의 약병"] = {
430614,
},
["진실한 시각의 약병"] = {
430615,
},
["강화된 양손잡이의 약병"] = {
430616,
},
["풍요로운 사계의 약병"] = {
430617,
},
["변화성 축복"] = {
430618,
},
["변화성 폭풍"] = {
430619,
},
["불안정한 직조"] = {
430620,
460920,
},
["불안정한 돌"] = {
430621,
},
["불길한 부름"] = {
430622,
},
["불길한 암울"] = {
430623,
},
["번뜩이는 영광"] = {
430624,
},
["Scene Placeholder"] = {
430625,
},
["양초 손"] = {
430629,
},
["활력 생성"] = {
430633,
},
["보존됨"] = {
430635,
},
["개렛 벨한 소환"] = {
430637,
430639,
},
["랠리 파이어클래드 소환"] = {
430640,
430641,
},
["[DNT] Take Gift"] = {
430642,
},
["아눕아잘의 페로몬"] = {
430649,
440812,
},
["서리바람 설인 등장!"] = {
430653,
432249,
},
["박사 붐 등장!"] = {
430654,
432251,
},
["패치스 등장!"] = {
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
["각성한 폭풍의 징후"] = {
430666,
},
["각성한 불씨의 징후"] = {
430668,
},
["각성한 꿈의 징후"] = {
430669,
},
["[DNT] Clone clear"] = {
430670,
},
["폭탄로봇 출현!"] = {
430675,
430691,
430693,
},
["Soul Ritual [DNT]"] = {
430680,
},
["로아 부르기"] = {
430682,
},
["Soul Ritual Beam [DNT]"] = {
430688,
},
["Major Finds - Clear All Auras [DNT]"] = {
430689,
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
["Cliffside Repeatable - Major Find - Clear All + Despawn + Trading Post [DNT]"] = {
430705,
},
["Tower Repeatable - Major Find - Clear All + Despawn + Trading Post [DNT]"] = {
430706,
},
["어둠의 사냥개"] = {
430707,
},
["Riverbed Repeatable - Major Find - Clear All + Despawn + Trading Post [DNT]"] = {
430708,
},
["연막 전술"] = {
430709,
},
["Taxi Visual [DNT]"] = {
430710,
},
["암흑 사슬"] = {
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
["차원문: 선물 기념제...?"] = {
430728,
430729,
1216696,
1216697,
},
["[DNT] Attention Trigger"] = {
430730,
},
["리지의 수다"] = {
430731,
},
["계속되는 대화"] = {
430732,
},
["이대로 얼마나 더 갈 수 있을까?"] = {
430733,
},
["드디어!"] = {
430734,
},
["변장: 코볼트"] = {
430737,
430738,
431011,
431012,
431023,
},
["우두머리 2 돌아가기"] = {
430739,
},
["우두머리 2 돌아가기 순간이동"] = {
430740,
},
["[DNT] Pirate Double Jump - Knockback Dest"] = {
430743,
},
["우두머리 3 돌아가기"] = {
430744,
},
["우두머리 3 돌아가기 순간이동"] = {
430745,
},
["잠깐..."] = {
430746,
448350,
458107,
},
["폭탄로봇 확인"] = {
430749,
},
["심연의 거품"] = {
430750,
430761,
1289603,
},
["폭탄로봇 생성기"] = {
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
["오브리의 장거리 발사기"] = {
430770,
430772,
430775,
430778,
},
["Chapel Phase"] = {
430774,
},
["정수"] = {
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
["엑스지의 도구"] = {
430795,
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
["혼돈의 관성"] = {
430799,
},
["Ping: Interact 6 - Slate [DNT]"] = {
430800,
},
["에그시의 도구"] = {
430802,
},
["양초 신호"] = {
430804,
},
["[DNT] Pirate Jump - Jump Fall Override Aura"] = {
430807,
},
["끌어당기는 어둠"] = {
430834,
},
["Loa Ritual Bwonsamdi [DNT]"] = {
430813,
},
["짙어지는 암흑"] = {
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
["어둠 공포증"] = {
430823,
},
["수도관"] = {
430826,
430838,
},
["물통"] = {
430827,
},
["[DNT] Arcane Pop & Dissolve Effect"] = {
430829,
},
["방직공의 간계"] = {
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
["구름떼까마귀 먹이 주기"] = {
430862,
},
["[DNT] Gurnot Guardian Aura"] = {
430863,
},
["[DNT] Pirate Double Jump - Face Vehicle Air Tracker Aura"] = {
430869,
},
["구렁 시험용"] = {
430885,
1223297,
1224507,
1250727,
1265893,
},
["다른 탁자 근처"] = {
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
["밀랍 흡수"] = {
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
["영구 죽은 척하기 (기절, 추적 불가, 면역, WADead03 0%에서 순환)"] = {
430916,
},
["유리 안구 던지기"] = {
430924,
},
["일반 카드 내기"] = {
430923,
},
["빠른 이륙"] = {
430935,
},
["벨한 소환"] = {
430956,
},
["벨한과 합류"] = {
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
},
["[DNT] Lush Bee Flower"] = {
430964,
},
["[DNT] Lush Lasher Flower"] = {
430965,
},
["야생의 전율"] = {
430966,
},
["희귀 카드 내기"] = {
430968,
},
["특급 카드 내기"] = {
430969,
},
["전설 카드 내기"] = {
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
["쏜살이의 지원"] = {
430977,
430978,
},
["기억 방울"] = {
430980,
},
["두드리는 중"] = {
430982,
431653,
431656,
431658,
462130,
},
["[DNT] Evil Smashed"] = {
430986,
},
["[DNT] Despawn bugs"] = {
430987,
},
["푹신푹신"] = {
430988,
},
["암살자 오라"] = {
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
["거미줄!"] = {
431014,
},
["신호 - 후퇴!"] = {
431016,
},
["10.2.5 HSAnn - HS Minion  - Transform - Grover Tender"] = {
431020,
},
["Cosmetic Aura: Crown"] = {
431021,
},
["브린테 소환"] = {
431024,
431025,
432314,
432315,
},
["모이라 소환"] = {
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
["서리불꽃 특화"] = {
431038,
},
["냉기 특화"] = {
431039,
},
["화염 특화"] = {
431040,
},
["아제로스의 기수 황천날개 비룡"] = {
431049,
},
["아제로스의 기수 변덕비룡"] = {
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
["서리불꽃 친화"] = {
431064,
},
["주입된 수호물"] = {
431066,
},
["원소 친화"] = {
431067,
},
["요동치는 온도"] = {
431068,
},
["덩굴그물 잔재"] = {
431070,
455520,
},
["놀이 기물 1 소환"] = {
431080,
},
["등온 핵"] = {
431095,
},
["불꽃과 서리"] = {
431105,
431112,
},
["Maintain Summon - Moira [DNT]"] = {
431113,
431114,
431115,
},
["열기 조절"] = {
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
["심령 아래턱"] = {
431141,
},
["Cancel Summon - Moira and Dagran [DNT]"] = {
431143,
},
["베기 바꾸기"] = {
431149,
},
["밀랍 복제"] = {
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
["발차기 바꾸기"] = {
431161,
},
["서리불꽃 주입"] = {
431166,
},
["놀이 기물 2 소환"] = {
431170,
},
["서리불꽃 강화"] = {
431176,
431177,
},
["급속 냉동화상"] = {
431178,
},
["밀랍 조각상"] = {
431179,
454203,
},
["Summon Elemental [DNT]"] = {
431185,
},
["Steam - Cosmetic - All Versions"] = {
431188,
},
["극한 기온"] = {
431189,
431190,
},
["현재 차량 하차 및 대상 차량 타기"] = {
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
["Candle Convo Ping 4 - All Out"] = {
431242,
},
["변장 알림"] = {
431243,
},
["밀랍 방 입장 대화 신호"] = {
431244,
},
["왁시무스 사망 대화 신호"] = {
431245,
},
["왕실 입장 대화 신호"] = {
431246,
},
["드립이어 사망 대화 신호"] = {
431247,
},
["왕관 대화 신호 보유"] = {
431248,
},
["퀘스트를 완료"] = {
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
["충돌 - 속도 감소"] = {
431276,
},
["밀쳐짐"] = {
431278,
465855,
465857,
},
["[DNT]Periodic Aura - Barn Dust Missiles"] = {
431279,
},
["모든 것과 모든 곳을 아우르는 전투부대 지도"] = {
431280,
},
["불타는 섬광"] = {
431700,
},
["양초 격돌"] = {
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
["지식 폭탄"] = {
431318,
431321,
431343,
431344,
431361,
},
["어둠 화로"] = {
431319,
},
["괭이 살펴보는 중"] = {
431334,
},
["얼어붙은 기절"] = {
431336,
},
["지옥 화로"] = {
431338,
},
["화염 화로"] = {
431339,
},
["[DNT] To Eredath"] = {
431342,
1310415,
},
["화염 이벤트"] = {
431345,
},
["티샤탄의 의복"] = {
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
["운반 확률"] = {
431370,
},
["감아놓은 밧줄"] = {
431371,
},
["등불 살펴보는 중"] = {
431374,
},
["경비병 서기"] = {
431378,
1279959,
1279960,
},
["가방 살펴보는 중"] = {
431379,
},
["지역 확인"] = {
431385,
431387,
448641,
},
["비행 경로 도약"] = {
431400,
431403,
},
["여명의 의지"] = {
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
["살아 움직이는 유해"] = {
431420,
431421,
},
["스라소니 목줄"] = {
431430,
},
["Runic Circle [DNT]"] = {
431431,
},
["드레나이 의례용 의복"] = {
431434,
},
["갸르릉발 소환"] = {
431437,
431440,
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
["광신의 비호"] = {
431463,
},
["기사단의 주시"] = {
431464,
431469,
},
["어둠습격꾼 소환"] = {
431471,
431472,
},
["Hidden Aura [DNT]"] = {
431475,
},
["부싯깃 상자 던지기"] = {
431485,
},
["여명탑 빛"] = {
431486,
441966,
},
["[DNT] 11.0 Z1 - Theater - Award Participation (RPS)"] = {
431490,
469235,
},
["오염된 베기"] = {
431491,
},
["환영 미끼"] = {
431495,
431521,
431528,
445131,
445135,
445136,
463312,
463313,
},
["차량 신호 및 환영 시전"] = {
431499,
445128,
},
["마나 구슬"] = {
440975,
},
["최초의 기억"] = {
431503,
431506,
431509,
},
["기억 목격"] = {
431505,
431507,
431508,
},
["코비스 미끼 생명체 우두머리"] = {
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
["이상한 용기"] = {
431530,
431545,
},
["격동하는 천상"] = {
431533,
431536,
},
["[DNT] Holding Flowers"] = {
431535,
},
["정밀한 힘"] = {
431548,
},
["구원의 절규"] = {
431550,
},
["분노의 하강"] = {
431551,
},
["학대자"] = {
431554,
431555,
431558,
431561,
440022,
440023,
440026,
},
["부서진 골반"] = {
431569,
},
["살점 포식"] = {
431571,
442794,
},
["동충하초 석회화"] = {
431578,
},
["Visual: Impaled Human"] = {
431580,
},
["아제로스 기록 보관소: 강바닥, 화합의 관측소, 잊힌 신전 지점"] = {
431591,
},
["아제로스 기록 보관소: 날개군주의 횃대, 금지된 해안 지점"] = {
431592,
},
["아제로스 기록 보관소: 용 해골 섬, 금지된 해안 지점"] = {
431593,
},
["아제로스 기록 보관소: 이기라의 감시터, 자랄레크 동굴 지점"] = {
431594,
},
["아제로스 기록 보관소: 넬타리온의 시선, 자랄레크 동굴 지점"] = {
431595,
},
["수레 밀기"] = {
431596,
459047,
459048,
},
["광휘의 잔재 분쇄"] = {
431597,
431598,
},
["동료 소환"] = {
431599,
},
["다이너마이트!"] = {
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
["무자비한 타격"] = {
431639,
451238,
451239,
},
["Grant Kill Credit: Interact 5 - Slate [DNT]"] = {
431642,
},
["하스의 돌"] = {
431644,
},
["Grant Kill Credit: Interact 6 - Slate [DNT]"] = {
431646,
},
["Grant Kill Credit: Knock on Door E [DNT]"] = {
431661,
},
["정신 집중: 대상에게 검은 물 마법"] = {
431665,
452280,
},
["벽 등반"] = {
431667,
435425,
1226763,
},
["Void Zone - Loot Chest - Kill Credit and Object Tracker"] = {
431671,
},
["노래거미 지저귐"] = {
431674,
},
["가지뿔껍질 페로몬"] = {
431682,
},
["비행수 페로몬"] = {
431686,
},
["드높은 소명"] = {
431687,
},
["암울매듭 족쇄"] = {
431697,
456866,
},
["[DNT] Challenge Arathi Recruit"] = {
431701,
},
["역순 시전: 아라시 신병 도전"] = {
431703,
},
["비단 칼날전선"] = {
431714,
},
["운명의 실타래"] = {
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
["소환된 거미 지뢰"] = {
431719,
},
["[DNT] Theater - Carver (RPS)"] = {
431728,
},
["[DNT] Theater - Cancel Carver (RPS)"] = {
431729,
},
["신성한 성전"] = {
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
["모집..."] = {
431739,
},
["Grant Kill Credit: Investigate Cry for Help [DNT]"] = {
431763,
},
["RTC 재생: 마그니의 다그란 보호"] = {
431764,
1267075,
},
["거미줄 정신 집중"] = {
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
["총 - 네이선 시험용"] = {
431782,
},
["11.0 Z1 - Q02 - Accept - Korgran (YGR)"] = {
431786,
},
["경주 시간: 지옥불 폭주로"] = {
431798,
},
["경주 시간: 갈퀴송곳니 갈지로"] = {
431799,
},
["경주 시간: 칼날 산맥 난투로"] = {
431800,
},
["경주 시간: 텔라아르 균열로"] = {
431801,
},
["경주 시간: 서슬가시 언덕 질주로"] = {
431802,
},
["경주 시간: 아킨둔 연안로"] = {
431803,
},
["경주 시간: 폭풍우 요새 종횡로"] = {
431804,
},
["경주 시간: 샤트라스 기품로"] = {
431805,
},
["경주 시간: 어둠달 격돌로"] = {
431806,
},
["경주 시간: 생태지구 답사로"] = {
431807,
},
["경주 시간: 전쟁망치 날개로"] = {
431808,
},
["경주 시간: 스케티스 급행로"] = {
431809,
},
["경주 시간: 지옥의 구덩이 격전로"] = {
431810,
},
["Update Player Phase/Auras and Tracking Quest [DNT]"] = {
431814,
},
["돌주먹 오우거 출현!"] = {
431817,
432250,
},
["투사 출현"] = {
431818,
},
["수행 중"] = {
431819,
},
["점등원 소형선 소환"] = {
431822,
431823,
444969,
444971,
447507,
447509,
447511,
},
["활기찬 고룡의 꿈꾸는 문장 꾸러미"] = {
431825,
},
["수확자 부품"] = {
431828,
431830,
431837,
},
["점등원 소형선 소환, 초기화"] = {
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
["경로 찾기"] = {
431844,
},
["향신료 뿌리기"] = {
431847,
},
["[DNT] EAB Spot Transport"] = {
431850,
432641,
432826,
432833,
447263,
},
["주 제어 톱니바퀴"] = {
431855,
},
["예측불허 굴착기"] = {
431860,
},
["변이 불가"] = {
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
["페어린 소환"] = {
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
["훈훈한 마음"] = {
431881,
},
["확고부동"] = {
431885,
1239581,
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
["하급 열쇠불꽃"] = {
431892,
436047,
436048,
},
["잿불맥주 운반"] = {
431895,
437165,
},
["고성방가"] = {
431896,
431897,
452418,
},
["잿불맥주 투척"] = {
431902,
431906,
},
["냄새맡기"] = {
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
449473,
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
["승천자 감지"] = {
431920,
},
["[DNT] Barrel Explosion - On Hit"] = {
431923,
},
["밀랍 용해"] = {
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
["거미줄 철수"] = {
431934,
431935,
},
["점등원의 축복"] = {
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
["날뛰는 손님"] = {
431948,
1256706,
},
["비행 밀랍"] = {
431968,
431997,
432000,
},
["영약"] = {
431970,
},
["[DNT] Win BULL-E"] = {
431976,
},
["[DNT] Win Barrels o' Fun"] = {
431977,
},
["광산 수레 감지기"] = {
431978,
},
["Phase Out"] = {
431979,
},
["주변 지역 신호"] = {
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
["주변 지역 신호 (2)"] = {
432010,
},
["갑각 조각"] = {
432026,
},
["잔혹한 송곳니"] = {
432028,
},
["절단의 위협"] = {
432035,
432036,
},
["양초빛 치유"] = {
432038,
},
["경주 시간: 해적 야영지 구불로"] = {
432043,
},
["경주 시간: 비수집 쏜살로"] = {
432044,
},
["경주 시간: 검은강 물살로"] = {
432045,
},
["경주 시간: 줄드락 서풍로"] = {
432046,
},
["경주 시간: 창조자의 장거리 비행로"] = {
432047,
},
["경주 시간: 수정노래 위기로"] = {
432048,
},
["경주 시간: 용의 안식처 용의 비상로"] = {
432049,
},
["경주 시간: 성채 정찰로"] = {
432050,
},
["경주 시간: 숄라자르 법석로"] = {
432051,
},
["경주 시간: 지열 기행로"] = {
432052,
},
["페어린 - 생성 오라"] = {
432053,
},
["경주 시간: 군드락 고속로"] = {
432054,
},
["경주 시간: 콜다라 등반로"] = {
432055,
},
["[DNT] Void Zone - Creature Control - Aura - Rare Tracker"] = {
432057,
},
["상품 오염"] = {
432074,
},
["[DNT] Whizbang Kill Credit"] = {
432081,
},
["물 분사기"] = {
432090,
},
["[DNT] 10.2 - Weekly Seed Wrapper Quest Flagger"] = {
432102,
},
["충분한 수분 보충"] = {
1216159,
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
["우주의 특이점"] = {
447504,
},
["암반 던지기"] = {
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
["Event if Ch3 Q05a/b Both Accepted [DNT]"] = {
432169,
},
["바스티아를 타고"] = {
432170,
},
["병력 지시"] = {
432173,
},
["Mark Target (DNT)"] = {
432174,
432175,
},
["Carrying A Box [DNT]"] = {
432176,
},
["잿불맥주 던지기"] = {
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
["이글거리는 트림"] = {
432203,
},
["조화로운 원예학"] = {
432204,
},
["[DNT] Pick Up Loot Animation"] = {
432221,
},
["[DNT] Standing Still With Cane"] = {
432224,
},
["맹독 연사"] = {
1291480,
},
["[DNT] Killed a Lynchpin"] = {
432230,
},
["기념비 뜰지기 구출"] = {
432244,
},
["브란 부르기"] = {
432245,
433122,
440350,
440351,
},
["수레 탑승 중"] = {
432247,
432253,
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
["굉장한 관찰력"] = {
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
["아이언송 부상"] = {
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
["화로 신호"] = {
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
["거대한 잔재"] = {
432359,
432361,
432621,
432622,
443119,
443120,
443178,
},
["불타는 화로"] = {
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
["옥죄는 이빨"] = {
432406,
},
["10.2.5 HSAnn - HS 주문 - 공격 - 신비한 사격"] = {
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
["거미줄 채찍"] = {
432414,
441724,
},
["위험천만한 강타"] = {
432416,
},
["[DNT] Life Beam"] = {
432418,
},
["흉포한 영약"] = {
432429,
},
["잔혹한 회전베기"] = {
432432,
},
["[DNT] Void Zone - Grant Experience - Kill Creature - T2 - Rare Elite"] = {
432436,
},
["불타오르는 공포"] = {
1249422,
},
["네루비안 알"] = {
432451,
459303,
},
["[DNT] Remove a Poster"] = {
432453,
},
["잔인한 학살자"] = {
432457,
},
["가려운 물살"] = {
432458,
},
["파괴의 복수자"] = {
432460,
},
["망치 낙하"] = {
432463,
1224051,
},
["10.2.5 HSAnn - HS 주문 - 강화 효과 - 마음가짐"] = {
432464,
},
["10.2.5 HSAnn - HS 주문 - 강화 효과 - 춤춰라, 벌레 같은 놈들!"] = {
432469,
},
["구명의 은총"] = {
432475,
},
["[DNT] Read Message"] = {
432476,
},
["[DNT] Create Message"] = {
432477,
},
["신성한 무장 무효화"] = {
432478,
1289922,
1289943,
},
["마법사 생성 이벤트"] = {
432481,
},
["마법사 도착"] = {
432483,
},
["[DNT] Ping Guardian Alleria"] = {
432489,
443000,
},
["이글거리는 도끼"] = {
432493,
432751,
432753,
432755,
},
["오리 변장"] = {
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
["외부 비행"] = {
432503,
},
["식물 바로잡기"] = {
432504,
432505,
},
["[DND] Burning"] = {
432508,
434060,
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
["폭발성 마름쇠 덫"] = {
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
["부싯돌과 불쏘시개"] = {
432561,
1272120,
},
["발현된 격노"] = {
432563,
},
["수중 방벽"] = {
432566,
432570,
},
["과제 없음"] = {
432567,
432683,
},
["[DNT] Return"] = {
432572,
},
["잦아든 분노"] = {
432574,
},
["대기실"] = {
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
["니펜 타기"] = {
432590,
432591,
},
["페이 변신"] = {
448906,
},
["Dig Visual: Urn (Sm)"] = {
432599,
},
["[DNT] Kill Credit - Golden Egg"] = {
432604,
},
["무한한 천벌"] = {
432615,
},
["거대한 잔재 기여"] = {
432623,
432632,
},
["만장일치 판결"] = {
432626,
432629,
},
["심판의 하늘"] = {
432630,
},
["비전투"] = {
432631,
1247606,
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
["칼날주둥이 소환"] = {
432670,
},
["Cosmetic Transform [DNT]"] = {
432672,
437483,
438307,
438314,
},
["전리품 가로채기"] = {
432673,
},
["노략꾼 소환"] = {
432676,
432677,
},
["후퇴로 파는 중"] = {
432678,
},
["잔재 약탈"] = {
432684,
432780,
},
["공허의 포용"] = {
456468,
},
["대장님 주기적 효과"] = {
432803,
},
["훈련 주문 - 대화 시작"] = {
432809,
},
["Visual: Faerin Channeled shield"] = {
432819,
},
["상어 매복 간파"] = {
432820,
432823,
432853,
},
["악을 두려워하지 마라"] = {
1265541,
},
["마지막 의지의 우상"] = {
432842,
458053,
459028,
459029,
459033,
459034,
459038,
459039,
},
["어둠의 연결"] = {
432847,
},
["Ping: Foreman's office found [DNT]"] = {
432849,
},
["훈련 주문 - 오라 표시"] = {
432850,
},
["훈련 주문 - 투명 오라"] = {
432851,
},
["훈련 주문 - 2중 효과"] = {
432852,
},
["꽃 던지기"] = {
432857,
432859,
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
["약자의 보루"] = {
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
["검은 피 보주"] = {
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
["건설 창: 알가르 영약 가마솥"] = {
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
["농밀한 어둠"] = {
441222,
},
["제거 중"] = {
432925,
434634,
453348,
464275,
1253508,
},
["깊은노래 공명"] = {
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
["부상당한 토석인 구출"] = {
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
["알가르 영약 가마솥"] = {
432962,
},
["알가르 물약 가마솥"] = {
432963,
},
["경고의 괴성"] = {
432967,
438476,
438494,
438495,
439040,
439046,
439059,
},
["위상 달려들기"] = {
435403,
446819,
},
["Prayer Visual [DNT]"] = {
432970,
},
["Gunked! [DNT]"] = {
432986,
},
["가차 없는 군마"] = {
432990,
},
["간소한 유물"] = {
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
["후속타"] = {
433003,
},
["[DNT]End Fight"] = {
433004,
433005,
467189,
467190,
},
["가열로의 축복"] = {
434255,
},
["하이잘 산으로 통하는 차원문"] = {
433018,
},
["어둠해안으로 순간이동"] = {
433020,
},
["어둠해안으로 통하는 차원문"] = {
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
["벨라메스로 통하는 차원문"] = {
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
["환영 발걸음"] = {
433040,
444915,
},
["창백한 환영"] = {
433041,
444928,
},
["괴저의 최후"] = {
433054,
433057,
445252,
},
["돌멩이로 가득한 배낭"] = {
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
["하스스톤 승리"] = {
433071,
},
["Fishing (Blue Fishing Pole + Suramar Bobber) [DNT]"] = {
433073,
},
["하스스톤 패배"] = {
433074,
},
["Fishing (Bamboo Fishing Pole + Valsharah Bobber) [DNT]"] = {
433075,
},
["정립된 용기"] = {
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
["자니의 축복"] = {
433109,
},
["부활 지점"] = {
433110,
1248809,
},
["눈 클릭"] = {
433112,
433488,
433490,
433492,
433495,
433498,
},
["불길을 짊어진 자"] = {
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
["끝까지 기다리기"] = {
433132,
},
["개입"] = {
433133,
1244088,
1244091,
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
["비수집품 카드 내기"] = {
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
["페더문 요새로 통하는 차원문"] = {
433173,
},
["신성한 화염방사기"] = {
433176,
},
["정찰병 살펴보기"] = {
433181,
},
["물약 과잉"] = {
433187,
},
["영약 과잉"] = {
433188,
},
["Cosmetic - Shoot Bow"] = {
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
["10.2.5 HSAnn - HS Minion  - Transform - Cairne Bloodhoof"] = {
433192,
},
["10.2.5 HSAnn - HS Minion  - Transform - Baine Bloodhoof"] = {
433193,
},
["어둠파도"] = {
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
["위험한 광선"] = {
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
["투명 오라"] = {
433229,
},
["약병 과잉"] = {
433230,
},
["Conversation/Kill Credit"] = {
433231,
},
["종유석 강타"] = {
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
["한밤발톱 소환"] = {
433243,
433247,
},
["광산 수레 폭발"] = {
433245,
},
["[DNT] Scenario Aura"] = {
433250,
},
["Explosion Timer [DNT]"] = {
433258,
433259,
},
["기계의 의지"] = {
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
["음식 적중"] = {
433286,
},
["Spider Kill Credit [DNT]"] = {
433289,
},
["Nebb and Snubjaw Conversation [DNT]"] = {
433291,
},
["건설 창: 알가르 물약 가마솥"] = {
433295,
},
["Algari Potion Cauldron Tracker (DNT)"] = {
433296,
433297,
},
["기생충 감염"] = {
433301,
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
["던전 입구로 돌아가기"] = {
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
["무리쐐기 장벽"] = {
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
["[DNT] Tutorial Complete"] = {
433399,
},
["쏜살 돌진"] = {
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
["거미줄 지뢰"] = {
433409,
433419,
},
["대피 완료"] = {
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
["폭풍떼까마귀 내리기"] = {
433420,
434516,
},
["네루비안 비단 풍선 기뢰 - 긺"] = {
433423,
},
["그리파딘 소환"] = {
433424,
},
["거미줄 소멸 - 2.5"] = {
433429,
433437,
},
["거미줄 - 2.5"] = {
433430,
},
["시체 표지 생성"] = {
433431,
},
["거미줄 - 5"] = {
433435,
453926,
},
["[DNT] Alleria holding blade"] = {
433439,
},
["거미줄 - 10"] = {
433440,
453944,
},
["거미줄 소멸 - 10"] = {
433441,
},
["네루비안"] = {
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
["차원의 검"] = {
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
["도주용 비행 탈것 타기"] = {
433496,
442291,
},
["송곳니 맹독"] = {
433509,
},
["해적단원 부활 중"] = {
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
["활력 저장소"] = {
433547,
},
["축성의 의식"] = {
433550,
},
["10.2.5 HSAnn - HS Minion  - Transform - Arcane Golem"] = {
433553,
},
["황금알 끄는 중"] = {
433555,
433556,
443308,
443463,
},
["10.2.5 HSAnn - HS Minion  - Transform - Hogger"] = {
433557,
},
["Golden Egg Visual"] = {
433561,
},
["Scrit Follower Summon [DNT]"] = {
433562,
},
["황금알 이동"] = {
433563,
443467,
},
["10.2.5 HSAnn - HS Minion  - Battlecry - Grover Tender"] = {
433564,
},
["Nebb Follower Maintain Aura [DNT]"] = {
433566,
},
["굴착기 입구"] = {
433567,
},
["10.2.5 HSAnn - HS Minion  - Battlecry - Arcane Golem"] = {
433570,
},
["서원의 의식"] = {
433584,
},
["10.2.5 HSAnn - HS Table - Table Turn Aura"] = {
433601,
},
["Flame Visual"] = {
433602,
},
["누구를 위하여 종은 울리나"] = {
433618,
},
["굴착기 부르기"] = {
433642,
433643,
435558,
1217905,
1217906,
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
["보관함"] = {
433669,
1281682,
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
["광산 수레 내리기"] = {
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
["대지분쇄자"] = {
433712,
433714,
433715,
},
["Shadow Portal Visual"] = {
433713,
},
["어둠과 하나"] = {
433716,
434283,
},
["아이언포지의 아이기스"] = {
434904,
},
["거미줄 자르기"] = {
433727,
433756,
433836,
},
["[DNT] Eadweard Area"] = {
433735,
},
["노움 중력 발사대"] = {
433743,
433744,
433783,
433784,
433787,
433789,
433851,
},
["멈추지 않는 무리벌레"] = {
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
["부활한 배신자의 야망"] = {
433763,
},
["Gryphon Ride [DNT]"] = {
433764,
433767,
439842,
1312039,
1312041,
},
["무리의 눈"] = {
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
["휘감는 칼날"] = {
433785,
},
["Immune to Prey [DNT]"] = {
433788,
},
["불규칙적인 마력"] = {
433795,
433798,
},
["[DNT] Play Anduin Struggle RTC"] = {
433812,
},
["패배!"] = {
433816,
436270,
457582,
457583,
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
["파수꾼의 눈"] = {
433839,
1260810,
},
["시체 살펴보기"] = {
433842,
},
["화염의 의례"] = {
433846,
},
["번개의 의례"] = {
433847,
},
["금속의 의례"] = {
433848,
},
["시험용 각도"] = {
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
["동료 능력"] = {
433878,
},
["10.2.5 HSAnn - HS Spell  - Attack - Shadow Word: Ruin"] = {
433886,
},
["10.2.5 HSAnn - HS Spell  - Attack - Pyroblast"] = {
433902,
},
["고양이 들어 올리기"] = {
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
["파괴 가능 전쟁망치 - 무릎 꿇기 - 01"] = {
433927,
},
["Moonwell Prayer [DNT]"] = {
433929,
},
["불안정한 포화"] = {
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
["파내기!"] = {
433964,
},
["아라시 폭탄"] = {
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
["[DNT] Broadcast Text"] = {
433971,
},
["[DNT] Teleport: Vale of Eternal Blossoms"] = {
433979,
441157,
},
["Dragging Webbed Victim [DNT]"] = {
433999,
434002,
},
["10.2.5 HSAnn - HS Spell  - Buff - Righteousness"] = {
434016,
},
["늑대인간 비행 형상 변신"] = {
434017,
},
["알가르 보석 추출"] = {
434018,
},
["알가르 분쇄"] = {
434020,
},
["RAF No AI Re-evaluate"] = {
434023,
},
["[DNT] Mechano-Hog Timer"] = {
434026,
},
["전역 퀘스트 및 모험 모드"] = {
434027,
1234841,
},
["[DNT] Player Tracker - Has Not Killed"] = {
434032,
},
["피에 젖은 땅"] = {
434033,
434034,
},
["[DNT] Hold Dream Orb"] = {
434035,
},
["[DNT] Hold Nature Orb"] = {
434036,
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
["구렁 능력"] = {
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
["불길 덫"] = {
434048,
},
["어둠불꽃 탄막"] = {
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
["대포 차량 소환"] = {
434068,
},
["대형 지점 - 잡초 잡아당기기 1 - 말머리"] = {
434074,
},
["대형 지점 - 잡초 잡아당기기 2 - 말머리"] = {
434076,
},
["어둠의 반발"] = {
434078,
},
["[DNT] Awakening The Machine End/Teleport"] = {
434082,
},
["10.2.5 HSAnn - HS Minion - Buff - Hand of Protection"] = {
434086,
},
["병에 담긴 시간"] = {
434097,
434099,
434104,
434117,
},
["Conversation Aura - Sitting: Talk/Point/Question/Yes/No/Cry/Cheer [DNT]"] = {
434103,
},
["풍뎅이 조련"] = {
434115,
},
["조련된 풍뎅이"] = {
434118,
},
["[DNT]Cancel Beetle Lasso"] = {
434121,
},
["[DNT]Wrangle Beetle Kill Credit"] = {
434124,
},
["핏빛 인내"] = {
434136,
1291530,
},
["Earthen Healing Pool VFX [DNT]"] = {
434142,
},
["슬픔의 고통"] = {
434143,
460049,
},
["앵무새 간식"] = {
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
["산레인의 선물"] = {
434152,
434153,
},
["명령 전달"] = {
434158,
434161,
},
["원초적 본능의 힘"] = {
434159,
461130,
1234532,
1237848,
},
["연구 지점 02 - 완료"] = {
434169,
},
["연구 지점 02 - 추적"] = {
434170,
434171,
434172,
},
["금이 간 이빨"] = {
434174,
},
["연구 지점 01 - 추적"] = {
434175,
434176,
434177,
},
["연구 지점 01 - 완료"] = {
434178,
},
["연구 지점 03 - 추적"] = {
434179,
434180,
434181,
},
["연구 지점 03 - 완료"] = {
434182,
},
["연구 지점 04 - 추적"] = {
434183,
434184,
434185,
},
["연구 지점 04 - 완료"] = {
434186,
},
["연구 지점 05 - 추적"] = {
434187,
434188,
434189,
},
["연구 지점 05 - 완료"] = {
434190,
},
["연구 지점 06 - 추적"] = {
434191,
434192,
434193,
},
["연구 지점 06 - 완료"] = {
434194,
},
["정신 집중: 공중에 뜬 책 읽기"] = {
434195,
},
["주간 마무리 - 완료"] = {
434197,
434198,
434199,
434200,
434201,
434202,
434203,
},
["허수아비 오라 - 시각효과"] = {
434204,
434205,
434206,
434207,
},
["환경 공허"] = {
434213,
},
["[DNT] Dome"] = {
434214,
1232898,
},
["플레이어 추적기"] = {
434216,
434217,
},
["페로몬 바르기"] = {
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
["이상한 눈사람"] = {
434243,
434247,
},
["피의 괴물"] = {
434237,
439226,
460605,
},
["[DNT] Build the Set - Rock01"] = {
434241,
},
["혈전"] = {
434242,
439209,
439210,
},
["피는 곧 생명"] = {
434260,
},
["꿈의 통제"] = {
434249,
},
["알레리아의 암흑 질주"] = {
434253,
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
["산레인의 서약"] = {
434261,
},
["[DNT]Complete Beetle Ranch Tracking Quests"] = {
434262,
},
["핏빛 향기"] = {
434263,
},
["Rope Beam [DNT]"] = {
434265,
},
["집중 전환"] = {
434266,
},
["페어린의 창 일격"] = {
434277,
},
["10.2.5 HSAnn - HS 탁자 - 낮은 의자 - 낮은 의자 앉기"] = {
434278,
},
["도화선 보유"] = {
434279,
450651,
450652,
450653,
},
["레닐래쉬의 메아리"] = {
434281,
},
["[DNT]Ping Beetle Aura"] = {
434286,
},
["분류 목록 읽기"] = {
434292,
},
["쇠뇌 강타"] = {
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
["만남의 광장"] = {
434303,
},
["[DNT]Scarab Lord Power Bar Color"] = {
434304,
},
["텃세하는 새끼거미"] = {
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
["깊은광혈 수정"] = {
434339,
},
["화폐 보상"] = {
434340,
434341,
},
["Apply Poultice Poison Splash [DNT]"] = {
434349,
},
["수레키 사슬"] = {
441584,
442384,
442449,
442814,
},
["불씨의 섬광"] = {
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
["벌꿀 잿불맥주 통"] = {
434378,
437172,
},
["도움 필요!"] = {
434379,
434386,
},
["그늘투영기 덮어쓰기"] = {
434380,
},
["[DNT] Holographic Emitter Projection"] = {
434389,
},
["Event if Ch3 Q08a/b Both Accepted [DNT]"] = {
434411,
},
["각성 공격대"] = {
434417,
},
["[DNT] Grave Res Monitor"] = {
434419,
},
["수확 과조작"] = {
434421,
},
["갈고리 격돌"] = {
434437,
468587,
},
["Waterworks Final Lever Activation Credit [DNT]"] = {
434440,
},
["숨겨진 형상"] = {
434448,
},
["Rescue Arathi Villager  [DNT]"] = {
434450,
434472,
},
["야외 우두머리 - 스트루나란"] = {
434451,
},
["야외 우두머리 - 바스리크론"] = {
434452,
},
["끈적거리는 잿불꿀 배치"] = {
434453,
},
["야외 우두머리 - 바주알"] = {
434455,
},
["야외 우두머리 - 리스카노스"] = {
434456,
},
["야외 우두머리 - 자칼리 장로"] = {
434457,
},
["야외 우두머리 - 오로스토르"] = {
434458,
},
["Rescue Arathi Villager [DNT]"] = {
434463,
},
["끓어오르는 잿불맥주 놓기"] = {
434464,
},
["폭발성 꽃가루 배치"] = {
434467,
},
["RP 래시온 말풍선"] = {
434478,
},
["[DNT] Finale Client Scene - Unit Kill Credit"] = {
434480,
},
["Airship Client Scene"] = {
434483,
434797,
},
["상대적 장면"] = {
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
["달의 낙인"] = {
434496,
434497,
434501,
},
["[DNT] Serving Cinderbrew"] = {
434502,
},
["잿불맥주 들이켜기"] = {
434505,
},
["넘치는 잿불맥주"] = {
434507,
},
["[DNT] Ladder Interact Kill Credit"] = {
434509,
},
["11.0 Z2 - 최고 레벨 - CH3 - 수력작업장 - 물의 돌풍"] = {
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
["준비 일시 정지"] = {
434517,
},
["방어 설비 제거"] = {
434525,
},
["WAS삽순환 정신 집중 삽 보유"] = {
434529,
1251327,
},
["치명적인 호박석"] = {
434537,
},
["쾌속의 호박석"] = {
434538,
},
["강력한 호박석"] = {
434539,
},
["유연한 호박석"] = {
434540,
},
["치명적인 에메랄드"] = {
434541,
},
["쾌속의 에메랄드"] = {
434542,
},
["강력한 에메랄드"] = {
434543,
},
["유연한 에메랄드"] = {
434544,
},
["치명적인 오닉스"] = {
434545,
},
["쾌속의 오닉스"] = {
434546,
},
["강력한 오닉스"] = {
434547,
},
["유연한 오닉스"] = {
434548,
},
["치명적인 루비"] = {
434549,
},
["쾌속의 루비"] = {
434550,
},
["강력한 루비"] = {
434551,
},
["유연한 루비"] = {
434552,
},
["치명적인 사파이어"] = {
434553,
},
["쾌속의 사파이어"] = {
434554,
},
["강력한 사파이어"] = {
434555,
},
["[DNT] 11.0 Z1 - Theater - Award Participation - 3 (RPS)"] = {
434556,
},
["RP 칼렉고스 탈 말풍선"] = {
434557,
},
["유연한 사파이어"] = {
434563,
},
["[DNT] Spider Vehicle"] = {
434564,
},
["Adjust Credit [DNT]"] = {
434572,
},
["빈 수레 밀기"] = {
434575,
},
["Reset Credit [DNT]"] = {
434580,
},
["광물 웅덩이"] = {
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
["RP 쇼 말풍선"] = {
434594,
},
["[DNT] Self Web Spinning"] = {
434596,
},
["Defense Blocker [DNT]"] = {
434597,
},
["RP 엠버탈 말풍선"] = {
434601,
},
["[DNT] Summon Vehicle"] = {
434605,
436212,
},
["시험용 대화"] = {
434615,
434617,
434618,
434619,
434620,
434621,
434623,
},
["Teleport Down [DNT]"] = {
434616,
},
["폭풍떼까마귀 깃털"] = {
434625,
},
["[DNT] Mask Carved"] = {
434626,
454569,
},
["[DNT] 11.0 Z1 - Theater - Award Participation - 5 (RPS)"] = {
434629,
},
["플랫폼 구역 트리거 생성"] = {
434637,
434638,
},
["Event if Ch3 Q02a/b Both Accepted [DNT]"] = {
434641,
435225,
},
["일월식"] = {
434645,
442395,
463606,
463607,
464258,
1237691,
1239669,
1244607,
1244861,
1245079,
1251008,
1251015,
},
["광물 숨결"] = {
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
["작은 괴저 화살"] = {
434673,
},
["[DNT] Drink Tray"] = {
434685,
},
["정찰병의 공포"] = {
434686,
},
["정찰병의 용기"] = {
434687,
},
["음료 내려놓기"] = {
434692,
470006,
},
["폭풍떼까마귀의 호의"] = {
461868,
},
["무자비한 으깨기"] = {
434697,
434702,
},
["토석인 운반"] = {
434699,
434719,
434720,
},
["신속한 뽑기"] = {
434701,
},
["연질화"] = {
434705,
},
["Cancel Carry Earthen [DNT]"] = {
434716,
},
["제크비르"] = {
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
["아즈카헤트 페로몬"] = {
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
["P2 Health Trigger"] = {
434735,
434976,
},
["주방장의 칭찬"] = {
434743,
434745,
},
["[DNT] Weekly Wrapper - Complete Cover"] = {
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
["의자 던지기"] = {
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
["지독한 잔"] = {
434773,
},
["탐욕스러운 맞대결"] = {
449268,
458129,
458458,
470667,
},
["거미줄 제거"] = {
434781,
434783,
434785,
440018,
442227,
442243,
1294176,
},
["폭발성 꽃가루"] = {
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
["공명의 탄막"] = {
439347,
},
["탐험가 연맹 밧줄"] = {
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
["무리쐐기 반동"] = {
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
["불시착!"] = {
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
["작업 집중 곡괭이"] = {
434875,
},
["[DNT] Player Vehicle Aura - Barrel"] = {
434878,
},
["[DNT] Ride Party Leader"] = {
434879,
},
["별빛 폭탄"] = {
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
["시험용 아이템 B"] = {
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
["지릭스 마무리!"] = {
434918,
},
["조정되지 않은 감전"] = {
434921,
435516,
},
["최근 감전됨"] = {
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
["태산부동"] = {
434970,
437152,
456303,
},
["P3 Health Trigger"] = {
434984,
434985,
},
["송로 냄새 맡기"] = {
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
["솟구치는 스테이크"] = {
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
["점토 벽돌 분쇄"] = {
435096,
},
["주인 없음"] = {
435114,
},
["[DNT]Feral Beetle Dig Visual"] = {
435121,
},
["주방장의 양념"] = {
435129,
435311,
},
["맛있음"] = {
435135,
},
["기계 속으로 - 포기"] = {
435140,
},
["기계 속으로 - 포기 - 순간이동"] = {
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
["부르는 중"] = {
435227,
},
["[DNT] Helm Credit - Dragonkin"] = {
435229,
},
["통찰의 블라스페마이트"] = {
435488,
},
["ZZ-01-47 소환"] = {
435231,
435236,
441581,
441582,
441753,
441754,
},
["공포파괴자"] = {
435238,
435240,
435242,
},
["부패의 광란"] = {
435239,
},
["용 홀로그램 활성화"] = {
435264,
},
["11.0 Z2 - CH3 - Q8 - 다그란 홀로그램 생성"] = {
435266,
},
["Cosmetic Swirl"] = {
435267,
},
["강제 잠그기"] = {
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
["방어 담당 수정치"] = {
435285,
1266066,
1266073,
},
["독성 배출"] = {
1301191,
},
["Kill Credit and Summon"] = {
435303,
},
["퍼지는 어둠"] = {
435304,
435309,
},
["Eternal Flame Corrupted [DNT]"] = {
435306,
},
["빛 질주"] = {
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
["한계의 블라스페마이트"] = {
435500,
},
["교묘함의 블라스페마이트"] = {
435501,
},
["인내하는 혈석"] = {
435550,
435551,
},
["금빛 약병"] = {
435323,
},
["각인된 보석절단기"] = {
435324,
},
["장식용 렌즈"] = {
435325,
},
["대리석 무늬 석재"] = {
435326,
},
["반전 분광경"] = {
435327,
},
["무차별 분쇄"] = {
435341,
445123,
445290,
},
["원소 집중의 렌즈"] = {
461180,
},
["오색 무위석"] = {
436023,
},
["사로잡힌 별빛"] = {
460527,
460529,
},
["알가르 호박석 분광경"] = {
435337,
},
["알가르 에메랄드 분광경"] = {
435338,
},
["알가르 루비 분광경"] = {
435339,
},
["[DNT] Play Faerin Rallying Speech RTC"] = {
435340,
},
["꿀과 점토 섞기"] = {
435347,
},
["[DNT] 11.0 Z1 - Max Level - 03A - Totem Backpack (RPS)"] = {
435364,
},
["[DNT] 11.0 Z1 - Max Level - 03A - Remove Totem (RPS)"] = {
435365,
},
["시간의 폭풍"] = {
435366,
438549,
},
["사발과 상호작용"] = {
435368,
},
["알가르 오닉스 분광경"] = {
435369,
},
["알가르 사파이어 분광경"] = {
435370,
},
["찬란한 확대경"] = {
435371,
},
["주문술사의 파편"] = {
435373,
},
["오른손잡이용 확대경"] = {
435375,
},
["이야기꾼의 안경"] = {
435377,
},
["유연한 고리"] = {
435379,
},
["유연한 펜던트"] = {
435380,
},
["토석인 장인 정신의 반지"] = {
435384,
},
["토석인 장인 정신의 아뮬렛"] = {
435385,
},
["입방형 블라스페미아"] = {
438874,
},
["칠흑의 밤"] = {
435405,
435411,
435413,
435414,
436705,
438113,
440709,
},
["적 움켜쥐기"] = {
435412,
},
["압력 상승 중..."] = {
435416,
},
["상승 중..."] = {
435421,
},
["푸른색 선택"] = {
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
["수정 변화"] = {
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
["생성 및 죽은 척하기 (곤충으로 뒤덮임)"] = {
435438,
},
["Battery Visible [DNT]"] = {
435441,
},
["화염꿀 내려놓기"] = {
435456,
},
["잿불맥주 통"] = {
435458,
},
["일등항해사"] = {
435460,
438029,
1257559,
},
["(DNT) Cancel Aura - Cinderbrew Keg"] = {
435464,
},
["(DNT) Nerubian Burrow Explosion"] = {
435480,
},
["비단 사슬 방직공"] = {
439897,
},
["[DNT] Area Target Aura"] = {
435483,
},
["무쇠신관 폭탄"] = {
435485,
},
["시해"] = {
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
["후베르타의 호루라기"] = {
435490,
},
["행운 빌기!"] = {
435494,
436686,
},
["제본"] = {
435503,
},
["잿불맥주 병"] = {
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
["정신 집중: 요리 (아라시 프라이팬)"] = {
435519,
},
["Random Picker [DNT]"] = {
435521,
465280,
},
["꿀연고 바르기"] = {
435528,
},
["[DNT] 11.0 Z1 - Max Level - 03 Phasing"] = {
435553,
},
["[DNT] 11.0 Z1 - Max Level - 03A - Undo All (RPS)"] = {
435555,
},
["착륙 지점 보기 @ 파열된 호수"] = {
435559,
},
["온 세상에 사랑을!"] = {
435560,
435566,
435567,
439517,
452705,
},
["턱뼈 와그작"] = {
435568,
},
["[DNT] Despawn Area Triggers"] = {
435579,
},
["[DNT] Cinderbrew Bomb"] = {
435588,
},
["펑펑 쏟아져라!"] = {
435622,
436958,
442482,
442483,
},
["옥죄는 진균"] = {
435633,
},
["[DNT] Blow Up!"] = {
435639,
},
["[DNT] Shoot Bomb"] = {
435640,
},
["불씨 폭발!"] = {
435797,
435804,
},
["땅분쇄 곡괭이"] = {
436134,
436151,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Phasing Undo"] = {
435738,
},
["Arcane Missile [DNT]"] = {
436140,
},
["대화 - 팔 1부"] = {
435787,
},
["대화 - 팔 2부"] = {
435790,
},
["진행 대화"] = {
435795,
},
["진행 대화 오라 취소"] = {
435796,
},
["모든 대화 및 오라 취소"] = {
435798,
},
["성화 포격"] = {
435799,
},
["대화 - 팔 3부"] = {
435805,
},
["덮개 - 팔 3부"] = {
435808,
},
["덮개 - 팔 2부"] = {
435809,
},
["덮개 - 팔 1부"] = {
435810,
},
["진균꽃"] = {
435811,
},
["무성한 진균꽃"] = {
435812,
},
["덮개 - 페어린 가족"] = {
435814,
},
["대화 - 페어린 가족"] = {
435815,
},
["파괴 이벤트"] = {
435817,
},
["유혹방울"] = {
435821,
},
["구슬꽃"] = {
435822,
},
["축복화"] = {
435823,
},
["대화 - 페어린 제국"] = {
435824,
},
["덮개 - 페어린 제국"] = {
435825,
},
["아라소르의 창"] = {
435826,
},
["무성한 유혹방울"] = {
435829,
},
["무성한 구슬꽃"] = {
435830,
},
["무성한 축복화"] = {
435834,
},
["무성한 아라소르의 창"] = {
435836,
},
["결정화 진균꽃"] = {
435838,
},
["변형 진균꽃"] = {
435840,
},
["방사능 오염 진균꽃"] = {
435843,
},
["대화 - 안두인 보드게임"] = {
435845,
},
["덮개 - 안두인 보드게임"] = {
435846,
},
["포자주입 진균꽃"] = {
435850,
},
["위장한 진균꽃"] = {
435851,
},
["대화 - 안두인 보드게임 2부"] = {
435852,
},
["덮개 - 안두인 보드게임 2부"] = {
435853,
},
["대화 - 안두인 보드게임 3부"] = {
435855,
},
["덮개 - 안두인 보드게임 3부"] = {
435856,
},
["결정화 유혹방울"] = {
435857,
},
["변형 유혹방울"] = {
435858,
},
["방사능 오염 유혹방울"] = {
435859,
},
["위장한 유혹방울"] = {
435860,
},
["포자주입 유혹방울"] = {
435861,
},
["결정화 구슬꽃"] = {
435862,
},
["낙하산 강하"] = {
435863,
},
["변형 구슬꽃"] = {
435864,
},
["방사능 오염 구슬꽃"] = {
435865,
},
["위장한 구슬꽃"] = {
435866,
},
["포자주입 구슬꽃"] = {
435867,
},
["결정화 축복화"] = {
435870,
},
["방사능 오염 축복화"] = {
435871,
},
["위장한 축복화"] = {
435872,
},
["포자주입 축복화"] = {
435873,
},
["대화 - 안두인 스톰윈드"] = {
435875,
},
["덮개 - 안두인 스톰윈드"] = {
435876,
},
["결정화 아라소르의 창"] = {
435877,
},
["방사능 오염 아라소르의 창"] = {
435878,
},
["위장한 아라소르의 창"] = {
435879,
},
["포자주입 아라소르의 창"] = {
435880,
},
["대화 - 안두인 래시온"] = {
435887,
},
["덮개 - 안두인 래시온"] = {
435888,
},
["시간 소요"] = {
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
["노련한 뱃사람"] = {
436005,
445097,
},
["[DNT] Conversation Begin"] = {
436010,
},
["어랍쇼!"] = {
436012,
},
["[DNT] Conversation Finish"] = {
436015,
},
["[DNT] PvP Pit Recovery Stun Aura"] = {
436016,
},
["빛의 승부수"] = {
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
["사냥꾼의 사슬"] = {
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
["놀이 기물 0 소환"] = {
436034,
},
["정찰병 웨이셸름 - 생성 오라"] = {
436038,
},
["적 기물 1 소환"] = {
436040,
457035,
457335,
},
["\"벌레잡이 모자\" 광고"] = {
436045,
},
["신성한 맹공"] = {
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
["사냥꾼의 전진"] = {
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
["쇠뇌 화살 생성"] = {
436077,
440713,
},
["[DNT] Pincushion Pose"] = {
436079,
},
["결속의 고리 결속"] = {
436088,
436089,
},
["보우블레이즈의 수호자"] = {
436086,
436092,
},
["[DNT] Jib Pirate Pose"] = {
436087,
},
["결속의 고리 결속 해제"] = {
436090,
},
["[DNT] Gretchen Pose"] = {
436093,
},
["놀이 기물 떠나기"] = {
436095,
448594,
448767,
},
["신성한 불꽃 놓음"] = {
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
["부글거리는 물 광선"] = {
436110,
},
["Sandstorm Beam [DNT]"] = {
436111,
461619,
},
["[DNT] Cosmetic Lightning Beam"] = {
436113,
},
["불가해한 파편"] = {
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
["조명탄"] = {
436127,
},
["결속의 은혜"] = {
436159,
},
["지면 전류"] = {
436148,
},
["토림의 힘"] = {
436152,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Weapon Swaps (RPS)"] = {
436154,
},
["적 행동"] = {
436155,
457070,
457391,
},
["가식..."] = {
436160,
},
["Jaina Teleport [DNT]"] = {
436163,
449029,
},
["Screen Shake [DNT]"] = {
436169,
},
["굴 구멍뚫이"] = {
436170,
},
["공격성 페로몬 잠식"] = {
436175,
441623,
},
["공격성 페로몬이 든 병"] = {
441670,
455949,
456629,
},
["흙 폭발"] = {
436179,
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
["매서운 발구르기"] = {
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
["시전 대기열: 아이언포지의 아이기스"] = {
436219,
},
["기물 전환"] = {
436222,
},
["[DNT[ Vomit"] = {
436253,
},
["독성 고등어 후려치기"] = {
443991,
443994,
443996,
443997,
},
["레닐래쉬의 눈길"] = {
436260,
},
["어둠불꽃"] = {
436265,
436267,
},
["패배 확인"] = {
436268,
448539,
458005,
},
["진동하는 각성"] = {
436275,
},
["Event to spawn mage [DNT]"] = {
436282,
},
["Transform: Visage -> Dragon (Eternus, Infinite) [DNT]"] = {
436290,
},
["[DNT] Infinite Breath"] = {
436291,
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
["정령 연고 바르기"] = {
436302,
436845,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Remove Summoning Conversation Triggers (RPS)"] = {
436303,
},
["빛 증폭"] = {
436305,
455669,
},
["빛장화"] = {
436313,
436317,
436318,
},
["빛의 돌진"] = {
436314,
1263800,
1263801,
1263802,
1263804,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Rook Ritual Approach Convo (RPS)"] = {
436315,
},
["빛 증폭 재부여"] = {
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
["초생산성"] = {
436339,
},
["티탄이 벼린 골격"] = {
436340,
},
["광물 섭취"] = {
436341,
460840,
},
["아제라이트 쇄도"] = {
436344,
452128,
},
["Kill Credit - XSmall [DNT]"] = {
436350,
},
["기억 저편의 기억 보석"] = {
436352,
},
["마지막 순간 목격"] = {
436354,
},
["Memory Gem Visual"] = {
436357,
},
["쇄파"] = {
436358,
440884,
440886,
440888,
1218055,
},
["함정버섯 신호"] = {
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
["으아!"] = {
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
["페로몬 위장"] = {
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
["보석 추출 무효화"] = {
436522,
},
["해체의 모래 무효화"] = {
436525,
},
["복수의 기억"] = {
436584,
},
["현금 대포"] = {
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
["고블린 접착 로켓"] = {
436601,
436602,
436604,
},
["선장 호젠 대기 상태"] = {
436607,
},
["떡대 짐 대기 상태"] = {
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
["초보자 해적 장비 - 보조 장비"] = {
436635,
},
["연습 대화"] = {
436636,
436638,
},
["불타는 도탄"] = {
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
["동전 사격"] = {
436654,
},
["대비 과제 지속시간"] = {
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
["광택과 불길"] = {
436661,
},
["귀가 먹먹해지는 포효"] = {
436678,
},
["화염꿀 던지기"] = {
436681,
},
["적에게 행동 시작 지시"] = {
436682,
},
["Nav Aura [DNT]"] = {
436683,
},
["황폐 쐐기"] = {
436697,
436698,
436745,
436746,
436769,
},
["흉포한 보석세공인의 장식 - 강화"] = {
436701,
436702,
436725,
436726,
436727,
1280773,
1280775,
1280776,
},
["흉포한 보석세공인의 장식 - 남은 강화 없음"] = {
436703,
},
["지지 ZZ 탐색"] = {
436721,
},
["용 홀로그램 - 어둠혈맥 발전소"] = {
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
["마나의 정수"] = {
436740,
},
["[DNT] 11.0 Z1 - Max Level - Equip the Earthen - Give Shield (RPS)"] = {
436752,
},
["말이 없는 법"] = {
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
["거미 다리"] = {
436775,
},
["불시의 기습 공격"] = {
436776,
436786,
},
["Void Crystal [DNT]"] = {
436780,
1218397,
},
["들끓는 무리벌레"] = {
436781,
436782,
436783,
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
["우렁찬 환호"] = {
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
["산산이 조각난 잔재 기여"] = {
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
["비행 방식 전환"] = {
436854,
459987,
459988,
460002,
460003,
},
["부패 정신 집중 알림"] = {
436857,
},
["Raining Gold Visual (DNT)"] = {
436860,
},
["[DNT] 11.0 Z1 - Max Level - 06B - Give Player Rifle (RPS)"] = {
436871,
},
["휴면 보석"] = {
436875,
},
["강화된 에메랄드"] = {
436878,
},
["강화된 오닉스"] = {
436879,
},
["강화된 루비"] = {
436880,
},
["강화된 사파이어"] = {
436881,
},
["이상한 진동"] = {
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
["비통한 실타래"] = {
436905,
436911,
436921,
},
["땅굴 접근 장치"] = {
436913,
436983,
451993,
},
["Strange Rumbling Visual [DNT]"] = {
436918,
},
["직조"] = {
436922,
},
["[DNT] 11.0 Z1 - Max Level - Equip the Earthen - Give Axe (RPS)"] = {
436924,
},
["엮음"] = {
436925,
},
["모험 우두머리 생존 확인 [HCR]"] = {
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
["녹색 친구 불러내기"] = {
436967,
},
["Strange Rumble Periodic Aura [DNT]"] = {
436974,
},
["Warband Bank Summon CD Reduction 2 (DNT)"] = {
436976,
},
["아라시 도구"] = {
436988,
},
["수레키 전쟁 깃발"] = {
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
["게 우리"] = {
437012,
437015,
},
["광석 수집 중"] = {
437017,
451027,
},
["카헤티 전투 깃발"] = {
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
["익사하는 생명"] = {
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
["[DNT] 11.0 Z1 - Max Level - Ground Forces - Ranged - Load (RPS)"] = {
437056,
},
["아라시 어린이"] = {
437060,
437080,
1303863,
},
["[DNT] Dragonriding Tutorial 1"] = {
437061,
},
["끈적한 재생"] = {
437062,
},
["격리 - 덮개 - 활공"] = {
437066,
},
["태산의 힘"] = {
437068,
},
["녹색 포자 친구"] = {
437069,
437196,
},
["도면 읽기"] = {
437076,
437085,
},
["번뜩이는 하늘"] = {
437079,
},
["격리 - 오라"] = {
437081,
},
["[DNT] Dragonriding Tutorial 2"] = {
437082,
},
["격리 - 활공력"] = {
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
["접착제 던지기"] = {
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
["강화된 운반자"] = {
438253,
440978,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - Unarmed - Trigger 04 (RPS)"] = {
437101,
},
["RP 엄브릭 대화 말풍선"] = {
437109,
},
["술통다리 대포"] = {
437112,
437113,
437117,
437126,
437128,
437133,
437135,
437136,
},
["발라리아르 훈련"] = {
437111,
},
["RP 공간 방랑자 대화 말풍선"] = {
437115,
},
["[DNT] Dragonriding Alt Skip"] = {
437119,
},
["RP 카드가 대화 말풍선"] = {
437120,
},
["죽음의 전령"] = {
440422,
441511,
},
["갈망"] = {
437124,
437153,
},
["압력 완화"] = {
437129,
},
["Hates nerubians [DNT]"] = {
437130,
},
["Hates kobyss [DNT]"] = {
437131,
},
["플레이어에게 손 흔들기"] = {
437137,
1239781,
},
["푸른색 친구 불러내기"] = {
437139,
},
["붉은색 친구 불러내기"] = {
437140,
},
["푸른색 포자 친구"] = {
437141,
438702,
},
["붉은색 포자 친구"] = {
437142,
438800,
453024,
},
["[DNT] Korgran Lantern"] = {
437145,
},
["술통다리 대포 제외 오라"] = {
437150,
},
["[DNT] Beat Up"] = {
437154,
469607,
},
["제어장치 재정렬!"] = {
437155,
437973,
},
["배관 조이기!"] = {
437156,
437947,
},
["[DNT] Korgran Horn"] = {
437157,
},
["결과 읽기!"] = {
437158,
437975,
},
["압력 방출!"] = {
437159,
437977,
},
["수리 완료"] = {
437160,
},
["주문 배우기: 폴리 로저"] = {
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
["닭의 반란"] = {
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
["독 분시선 추출"] = {
437318,
},
["여왕의 파멸"] = {
437343,
463273,
463276,
470503,
},
["황천 악령"] = {
1235278,
1235279,
},
["신속 탄환 주머니"] = {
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
["소환된 광부"] = {
437437,
441233,
},
["거미줄 흔들기"] = {
437447,
437448,
},
["간식 가방"] = {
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
["용 홀로그램 - 퀘스트 수락 - 어둠혈맥 발전소"] = {
437494,
},
["정기 변형"] = {
437655,
437727,
437750,
437979,
438390,
438484,
},
["약탈한 인장 가방"] = {
437507,
},
["약탈한 인장 상자"] = {
437510,
},
["주문 배우기: 은빛 바다군마"] = {
437516,
},
["주문 배우기: 왕실 바다깃털"] = {
437517,
},
["반응성 독소"] = {
452278,
454044,
},
["포획 가능"] = {
437578,
},
["[DNT] Duck Boss Summon"] = {
437599,
},
["글램록"] = {
439955,
},
["약탈의 귀감"] = {
437606,
},
["[DNT] 11.0 Z1 - Max Level - 07 - Stray Kill Credit (RPS)"] = {
437608,
},
["잔해 제거"] = {
437612,
},
["Pulling Overgrowth KC [DNT]"] = {
437623,
},
["과성장체 잡아당기기"] = {
437624,
437626,
},
["신성한 협곡 신호탄"] = {
437643,
},
["불굴호 신호탄"] = {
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
["수호자 취소"] = {
1239765,
},
["전투 보관함"] = {
437771,
437772,
},
["만연하는 불만"] = {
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
["원자화"] = {
1221110,
1225444,
1226334,
1231092,
1246120,
},
["빛의 폭격"] = {
437815,
},
["[DNT] Client - Airship Bombardment"] = {
437816,
437946,
},
["0.6초 0% 유지"] = {
437826,
},
["[DNT] Containment Knockback - Cover"] = {
437827,
},
["[DNT] Containment Knockback - Knockback"] = {
437828,
},
["11.0 Z2 - 최고 레벨 - CH3 - Q3 - 지지의 덩어리 해소기"] = {
437836,
441586,
},
["덩어리 해소 광선"] = {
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
["전격 방출기"] = {
437962,
},
["[DNT] Player Spawn Mount - Cancel Aura"] = {
437966,
},
["뱃사람"] = {
438007,
},
["굶주린 고함"] = {
438012,
458073,
},
["빛의 흉터"] = {
438015,
},
["간식 시간"] = {
438025,
438593,
438651,
1227444,
1227695,
},
["해적단원"] = {
438034,
},
["갑판 일손"] = {
438037,
},
["Rannan and the party are heading to the island [DNT]"] = {
438067,
},
["황혼의 대학살"] = {
438139,
438141,
438153,
438245,
440685,
1237106,
1237107,
1237108,
},
["양초야금이 부르기"] = {
438174,
},
["[DNT] Timerunning Safe Zone"] = {
438209,
},
["Shadowvein - Rubble Cleared Credit [DNT]"] = {
438213,
},
["광산 수레 신호"] = {
438242,
},
["무리의 군주"] = {
438247,
},
["[DNT]Peaceful Beetle"] = {
438251,
},
["약탈은 끝나지 않았다!"] = {
438264,
},
["[DNT] On Fire!"] = {
438265,
446266,
},
["[DNT] Fire Trail"] = {
438278,
},
["털뭉치 소환"] = {
438281,
438284,
},
["Ping Orb [DNT] (reuse)"] = {
438311,
},
["[DNT]Niffen Kill Credit Spell"] = {
438315,
},
["대격변의 혼돈"] = {
460629,
},
["항독소"] = {
438357,
441887,
},
["[PH] Antitoxin"] = {
438359,
},
["[DNT] Out of Bounds!"] = {
438373,
443719,
452667,
},
["회복의 맥주"] = {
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
["지옥불 분사기 시기 오라"] = {
438444,
438500,
},
["지옥불 분사기 포탑"] = {
438445,
},
["탐식의 이빨"] = {
438471,
438945,
438949,
438950,
439200,
},
["비단 맹공"] = {
438473,
438954,
438958,
438959,
},
["지옥불 분사기"] = {
438483,
},
["술통다리 해적단 전리품 영예"] = {
438485,
},
["진동 감각"] = {
438486,
},
["호수의 여인"] = {
438496,
},
["육중한 내장"] = {
438504,
438632,
438657,
456764,
},
["란난 및 투베로스가 티탄 보주를 두고 흥분함"] = {
438509,
},
["보주 상호작용 실패"] = {
438510,
},
["보주 상호작용 성공"] = {
438511,
},
["[PH] Pheromones"] = {
438518,
438616,
},
["강렬한 페로몬"] = {
438519,
},
["Rainstorm [DNT]"] = {
438559,
468770,
},
["시간질주자의 손아귀"] = {
438566,
},
["비행 훈련"] = {
438573,
},
["투사체 대상"] = {
438577,
},
["바위에 꽂힌 삽"] = {
438578,
},
["켈레스트라 신호"] = {
438580,
},
["떨리는 목소리"] = {
438582,
},
["[DNT] Honey Barrel Spawn Cosmetics/Trigger"] = {
438585,
},
["굳건한 자세"] = {
438590,
438591,
},
["화염 과잉"] = {
438595,
438624,
},
["출혈의 찌르기"] = {
438599,
1242153,
},
["냉기 과잉"] = {
438600,
438611,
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
["폭풍막이 범선"] = {
438791,
438836,
},
["[DNT]Niffen Exit Spell"] = {
438621,
},
["증폭!"] = {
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
["독성 파열"] = {
438675,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Spawn Aura"] = {
438627,
},
["친화의 손길"] = {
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
["검은 피고름"] = {
438679,
438682,
445582,
},
["고통은 곧 보물"] = {
438681,
438705,
438712,
},
["사려 깊은 손길"] = {
438684,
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
["격조 높은 보석세공인의 장식 - 강화"] = {
438738,
438739,
438741,
438742,
438743,
},
["격조 높은 보석세공인의 장식 - 남은 강화 없음"] = {
438740,
},
["벌 탈것 타기"] = {
438745,
},
["딱정벌레 시선 고정"] = {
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
["헬리오세로스와 송로버섯 탐색"] = {
438755,
},
["[DNT]Paul Beetle Summon"] = {
438756,
},
["래플레시안과 송로버섯 탐색"] = {
438757,
},
["[DNT]John Beetle Summon"] = {
438758,
},
["티타니룸과 송로버섯 탐색"] = {
438759,
},
["[DNT]Ringo Beetle Summon"] = {
438760,
},
["불보필과 송로버섯 탐색"] = {
438761,
},
["[DNT]Stuart Beetle Summon"] = {
438762,
},
["벌 질주!"] = {
438763,
438797,
438813,
439418,
},
["듀라니아와 송로버섯 탐색"] = {
438764,
},
["[DNT]Yoko Beetle Summon"] = {
438765,
},
["스타펠리아와 송로버섯 탐색"] = {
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
["10.2.0 탈것 해제 - 추적 퀘스트 표시 77759"] = {
438779,
},
["Hold Opal Tongs [DNT]"] = {
438780,
},
["[DNT] DEBUG - Repel - AC"] = {
438782,
},
["돈폭탄"] = {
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
["페로몬 징표"] = {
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
["오염된 흔적"] = {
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
["광채 발산"] = {
438808,
438809,
438810,
},
["[DNT]Cancel Bug Auras"] = {
438820,
},
["현금 강타"] = {
438821,
},
["흘러내리는 어둠"] = {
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
["반응성 거품"] = {
452277,
454305,
454308,
455954,
},
["녹색 친구 소환 해제"] = {
438851,
},
["암영 직조물"] = {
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
["어깨 쥐"] = {
438887,
},
["끈적한 상황"] = {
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
["결정화 약초 과부하"] = {
438952,
},
["변형 약초 과부하"] = {
438953,
},
["방사능 오염 약초 과부하"] = {
438955,
},
["포자주입 약초 과부하"] = {
438961,
},
["바로 펑 (자신)"] = {
438964,
},
["집중적인 가학"] = {
438967,
},
["분쇄 독침"] = {
438971,
438975,
441410,
441413,
},
["클라이언트 C"] = {
438972,
},
["Kobold Insta-Gib Name Change [DNT]"] = {
438977,
},
["양조 중..."] = {
438979,
},
["클라이언트 B"] = {
438981,
},
["클라이언트 D"] = {
438982,
},
["순찰대장의 활"] = {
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
["움츠리기 Ch01->Ch02"] = {
439004,
},
["길들여짐"] = {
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
["화자 부재 수락"] = {
439018,
},
["스카르딘 공허 정신 집중"] = {
439019,
},
["고통스러운 수송"] = {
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
["아랫도리 올려치기"] = {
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
["할복"] = {
439037,
},
["아제로스 조율"] = {
439038,
441369,
},
["수정 차원문"] = {
439043,
439055,
441371,
441373,
},
["토석인 - 조각"] = {
439049,
},
["얼개 보석"] = {
439052,
},
["맞물림톱니 보석"] = {
439053,
},
["[DNT] Bomb Target Strike"] = {
439057,
},
["Polishing [DNT]"] = {
439062,
},
["Jump to box [DNT]"] = {
439071,
457037,
457074,
461864,
},
["전혀 의심스럽지 않은 상자"] = {
439075,
457038,
457358,
},
["[DNT] Summon Vignette"] = {
439076,
},
["병력 집결"] = {
1280103,
},
["신비한 영향력"] = {
439139,
439169,
439185,
439186,
},
["토석인 - 대장기술"] = {
439142,
449183,
},
["토석인 - 삽"] = {
439144,
},
["토석인 - 채광"] = {
439146,
},
["[DNT] Stormrook Overloaded Override - Wider Cone"] = {
439150,
},
["거품!"] = {
439152,
},
["몸치장"] = {
439153,
},
["[DNT] Summon T3 Skardyn"] = {
439160,
},
["[DNT] Bronze Doorway"] = {
439161,
},
["복슬이 소환"] = {
439162,
439163,
455037,
455038,
},
["들고 있어!"] = {
439167,
},
["[DNT] Summon arcane visual"] = {
439168,
},
["돌연변이 과부하"] = {
439172,
441538,
},
["흙으로 뒤덮임"] = {
439174,
439213,
},
["Covered in Dirt"] = {
439175,
439212,
},
["비단 당기기"] = {
439178,
439180,
439184,
439206,
},
["[DNT] Cooking Pot"] = {
439179,
},
["두더지 돌진 밀쳐내기"] = {
439181,
},
["두더지 돌진"] = {
439182,
},
["Gear Palanquin Cosmetic"] = {
439187,
},
["비전 복제 - 진균꽃"] = {
439192,
},
["비전 복제 - 구슬꽃"] = {
439194,
},
["비전 복제 - 유혹방울"] = {
439195,
},
["비전 복제 - 축복화"] = {
439196,
},
["비전 복제 - 아라소르의 창"] = {
439197,
},
["비단 실"] = {
439201,
},
["타오르는 발효"] = {
439330,
},
["[DNT] Lobby Pirate Weapon Visual Swap"] = {
439204,
},
["[DNT] Lobby Pirate Weapon Idle"] = {
439207,
},
["최근 승천함"] = {
439211,
},
["[DNT] Fog Beast Red Visual"] = {
439225,
440039,
},
["[DNT] Fog Beast Black Visual"] = {
439227,
},
["대지모신의 우상"] = {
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
["양초 왕관"] = {
439279,
439322,
439346,
439351,
},
["[DNT] Underwater Mount Rope Beam"] = {
439326,
},
["빛이 깃든 우상"] = {
439327,
439674,
458967,
458968,
458970,
458971,
458973,
458974,
},
["비딱비딱"] = {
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
["사냥용 조준경"] = {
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
["형상변환 배우기: 약탈왕 투구"] = {
439355,
},
["Periodic Bow Shoot [DNT]"] = {
439356,
439357,
},
["10.2.5 HSAnn - HS 탁자 - 낮은 의자 - 거울 이름"] = {
439358,
},
["내 이름은 지지!"] = {
439361,
},
["Periodic Smite [DNT]"] = {
439362,
439363,
},
["Ready Bow [DNT]"] = {
439364,
},
["용솟음치는 맥주"] = {
439988,
442042,
},
["병력 집결!"] = {
439366,
439367,
},
["형상변환 배우기: 약탈왕 로브"] = {
439370,
},
["형상변환 배우기: 약탈왕 발보호구"] = {
439372,
},
["형상변환 배우기: 약탈왕 허리보호구"] = {
439373,
},
["형상변환 배우기: 약탈왕 팔보호구"] = {
439375,
},
["형상변환 배우기: 약탈왕 손보호구"] = {
439377,
},
["형상변환 배우기: 약탈왕 다리보호구"] = {
439378,
},
["형상변환 배우기: 약탈왕 망토"] = {
439379,
},
["형상변환 배우기: 약탈왕 어깨보호구"] = {
439380,
},
["형상변환 배우기: 약탈왕 지팡이"] = {
439382,
},
["형상변환 배우기: 약탈왕 검 1"] = {
439383,
},
["형상변환 배우기: 약탈왕 검 2"] = {
439384,
},
["형상변환 배우기: 약탈왕 도끼"] = {
439386,
},
["형상변환 배우기: 약탈왕 총"] = {
439388,
},
["형상변환 배우기: 단검"] = {
439389,
},
["형상변환 배우기: 검 1"] = {
439390,
},
["형상변환 배우기: 검 2"] = {
439391,
},
["형상변환 배우기: 도끼"] = {
439392,
},
["형상변환 배우기: 총 1"] = {
439393,
},
["형상변환 배우기: 총 2"] = {
439394,
},
["지지 소환 및 차량 전환"] = {
439400,
},
["변화하는 변형물"] = {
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
["어둠의 내장"] = {
439409,
1232116,
},
["경화된 그물"] = {
439412,
},
["폭풍기수 부르기"] = {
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
["형상변환 배우기: 투구 1"] = {
439445,
},
["형상변환 배우기: 투구 2"] = {
439446,
},
["형상변환 배우기: 발보호구 1"] = {
439448,
},
["형상변환 배우기: 발보호구 2"] = {
439450,
},
["형상변환 배우기: 다리보호구 1"] = {
439451,
},
["형상변환 배우기: 다리보호구 2"] = {
439452,
},
["형상변환 배우기: 가슴보호구"] = {
439453,
},
["형상변환 배우기: 셔츠"] = {
439454,
},
["형상변환 배우기: 장갑 1"] = {
439455,
439457,
},
["형상변환 배우기: 망토 2"] = {
439456,
},
["형상변환 배우기: 장갑 2"] = {
439458,
},
["하향세"] = {
439467,
439468,
439474,
},
["고대의 구도자 유물"] = {
439470,
439690,
459086,
459087,
459088,
459089,
459090,
459091,
},
["주문 배우기: 행복이"] = {
439475,
},
["주문 배우기: 방울이"] = {
439477,
},
["주문 배우기: 글램록"] = {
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
["장난감: 경고 표지 배우기"] = {
439490,
},
["성화 탄막"] = {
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
["대장의 속임수 동작"] = {
439511,
},
["[DNT] Cancel Pandaria Event Shard"] = {
439514,
},
["어둠의 자취 소환"] = {
439515,
439516,
443460,
1240990,
},
["[DN] 지상으로 도약"] = {
439519,
439533,
441308,
441310,
},
["협응보"] = {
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
["팔랑이는 날개"] = {
439524,
},
["번성하는 성장물"] = {
439528,
},
["피바라미 덩굴"] = {
439531,
},
["Update Interactions [DNT]"] = {
439532,
440454,
},
["[DNT] Fog Beast Green Visual"] = {
439537,
},
["능동 탐색"] = {
439538,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Player Detected - 1. Ping Area Trigger Creator"] = {
439541,
},
["선상 반란!"] = {
439544,
},
["좌석 1 타기 역순 시전 (악마 창조자) - 고유"] = {
439551,
},
["약탈왕"] = {
439552,
},
["의무감"] = {
439556,
},
["11.0 Z2 - 최고 레벨 - CH3 - Q2 - 고블린 감지 발차기"] = {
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
["지글지글!"] = {
439565,
},
["룬가열로"] = {
439568,
},
["포식하는 잔류물"] = {
1252065,
},
["파수꾼 신호탄 발사대"] = {
439573,
},
["연합의 단검"] = {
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
["침묵하는 대변자"] = {
439577,
},
["진홍빛 안개"] = {
439579,
440063,
},
["Wild Magic [DNT]"] = {
439580,
},
["주기적인 마력 흡수"] = {
439582,
},
["[DNT] Can Start Q01/02 Conversation"] = {
439583,
},
["골렘 부르기"] = {
439584,
},
["[DNT] Start Q01/02 Conversation"] = {
439585,
},
["가루받이, 제물"] = {
439592,
},
["[DNT] Flamethrower Trigger"] = {
439593,
},
["화염방사기 획득"] = {
439596,
},
["벌의 친구"] = {
439597,
},
["지정"] = {
439602,
},
["[DNT] Flamethrower Visual"] = {
439603,
},
["녹색 안개"] = {
439604,
},
["Flower Cosmetic"] = {
439609,
450701,
450702,
450703,
450704,
450705,
},
["페로몬 살포"] = {
439610,
},
["병력 소집"] = {
439611,
439612,
439613,
439614,
},
["[DNT]Valdrakken Citizen Kill Credit Spell"] = {
439615,
},
["로켓 포화 (직선)"] = {
439617,
},
["기억 보석 획득함"] = {
439619,
439849,
},
["[DNT] Hit Reaction - VFX - Damage"] = {
439620,
},
["망령 베기"] = {
439621,
439686,
},
["거미줄 갈고리"] = {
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
["메아리치는 망령"] = {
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
["제거 과정"] = {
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
["부서지지 않는 무쇠 우상"] = {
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
["미랄 머더 미튼스 소환"] = {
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
["황혼인도자"] = {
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
["창연"] = {
439705,
},
["아퀴라이트"] = {
439707,
},
["무쇠발톱"] = {
439708,
},
["풍부한 창연"] = {
439709,
},
["풍부한 아퀴라이트"] = {
439710,
},
["풍부한 무쇠발톱"] = {
439711,
},
["창연 융기"] = {
439712,
},
["아퀴라이트 융기"] = {
439713,
},
["무쇠발톱 융기"] = {
439714,
},
["결정화 창연"] = {
439715,
},
["결정화 아퀴라이트"] = {
439716,
},
["결정화 무쇠발톱"] = {
439717,
},
["흐느끼는 창연"] = {
439718,
},
["흐느끼는 아퀴라이트"] = {
439719,
},
["흐느끼는 무쇠발톱"] = {
439720,
},
["초보자용 채광 창연"] = {
439721,
},
["초보자용 채광 아퀴라이트"] = {
439722,
},
["초보자용 채광 무쇠발톱"] = {
439723,
},
["위장한 창연"] = {
439724,
},
["위장한 아퀴라이트"] = {
439725,
},
["위장한 무쇠발톱"] = {
439726,
},
["거미줄에 걸린 창연"] = {
439727,
},
["거미줄에 걸린 아퀴라이트"] = {
439728,
},
["거미줄에 걸린 무쇠발톱"] = {
439729,
},
["풍부 주제"] = {
439735,
},
["융기 주제"] = {
439736,
},
["결정화 주제"] = {
439737,
},
["흐느끼는 주제"] = {
439738,
},
["초보자용 채광 주제"] = {
439739,
},
["위장 주제"] = {
439740,
},
["거미줄에 감긴 주제"] = {
439741,
},
["결정화 과부하"] = {
439742,
},
["흐느끼는 과부하"] = {
439743,
},
["폭발물 과부하"] = {
439744,
},
["거미줄에 걸린 광맥"] = {
439747,
},
["장착 해제"] = {
439772,
},
["저속 하강"] = {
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
["감염된 자손"] = {
455284,
},
["횃불 흔들기"] = {
439816,
},
["[DNT] Push Essence Tutorial"] = {
439828,
},
["핏빛 독기"] = {
1305735,
1305769,
1305778,
},
["차디찬 응수"] = {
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
["격렬한 번개"] = {
439856,
},
["어둠의 설교"] = {
1301145,
1301155,
},
["[DNT] Push Thread Tutorial"] = {
439863,
},
["[DNT] Scare Spiderlings"] = {
439864,
},
["성난 정령"] = {
439866,
},
["창공 아래의 사냥"] = {
439868,
},
["야생추적자의 인내"] = {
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
["불굴의 번성"] = {
439880,
},
["[DNT] Reverse Cast Mirror Image"] = {
439881,
},
["뿌리 연결망"] = {
439882,
439887,
439888,
},
["전략적 주입"] = {
439890,
439891,
},
["Bombing Credits [DNT]"] = {
439892,
},
["휘감는 소용돌이"] = {
439895,
},
["[DNT] Client Scene: Brinthe Becomes High Speaker"] = {
439896,
465025,
},
["벌레 관문"] = {
439899,
439900,
},
["꽃의 걸음"] = {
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
["벌레 타기"] = {
439914,
439916,
439923,
439925,
},
["[DNT] Storm Sudden Death Aura - Intensity Four"] = {
439915,
},
["치명적인 단검"] = {
439919,
},
["피투성이 강철 학살도끼"] = {
439922,
},
["석회질 클레이모어"] = {
439924,
},
["야생추적자의 힘"] = {
439926,
},
["검은강철 사브르"] = {
439927,
},
["약탈왕의 금빛 인장"] = {
439928,
},
["자연과의 유대"] = {
439929,
},
["약탈왕의 고급 레이피어"] = {
439930,
},
["약탈왕의 은빛 커틀라스"] = {
439931,
},
["약탈왕의 목 절단기"] = {
439933,
},
["망령보"] = {
439940,
439941,
440417,
440418,
},
["약탈왕의 손대포"] = {
439949,
},
["구리 대포"] = {
439950,
},
["환상적인 일제 사격포"] = {
439951,
},
["기본 총"] = {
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
["일일 퀘스트: 사자의 상륙지"] = {
439963,
439965,
},
["일일 퀘스트: 지배령 거점"] = {
439964,
439966,
},
["일일 퀘스트: 클락시"] = {
439967,
439969,
},
["[DNT] Reverse Cast Copy Brann"] = {
439968,
},
["[DNT] Undead Clone Shimmer"] = {
439970,
},
["일일 퀘스트: 운룡단"] = {
439972,
439973,
},
["일일 퀘스트: 영원의 섬"] = {
439974,
439975,
},
["일일 퀘스트: 천둥의 섬"] = {
439976,
439977,
439978,
439979,
},
["[DNT] Free Priest"] = {
439993,
},
["파돔 소환"] = {
439999,
},
["속박의 그물"] = {
440001,
464748,
},
["빗발치는 대지"] = {
440101,
},
["평화 관조"] = {
440008,
},
["Blood Burst [DNT]"] = {
440011,
},
["[DNT] Priest Follow"] = {
440017,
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
["잘란의 잔혹성"] = {
440040,
},
["검게 물든 영혼"] = {
440043,
},
["잘란의 야성"] = {
440044,
},
["페로스안의 징표"] = {
440045,
},
["자비우스의 징표"] = {
440046,
},
["주간 각성 활동"] = {
440047,
},
["서릿발분노의 의식"] = {
440048,
},
["냉혹심장의 전술"] = {
440051,
},
["사티로스의 저주"] = {
440057,
},
["제브림의 탄력"] = {
440065,
},
["일후프의 간계"] = {
440070,
},
["Remove Validation [DNT]"] = {
440075,
},
["[DNT] Pet Test"] = {
440076,
},
["혈암보"] = {
440099,
440100,
},
["가득이요"] = {
440104,
440147,
},
["Flight Aura [DNT]"] = {
440115,
460471,
1215271,
1256804,
},
["조화로운 체질"] = {
440116,
},
["쌍둥이 새싹"] = {
440117,
},
["활력의 덩굴"] = {
440119,
},
["폭발하는 성장물"] = {
440120,
440122,
},
["[DNT] Desecrated Ground"] = {
440125,
},
["대지 신성화"] = {
440126,
},
["[DNT] Command Priest Override Aura"] = {
440127,
},
["[DNT] Consecrate Ground"] = {
440128,
},
["얼음 낫"] = {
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
["꿀 재우기"] = {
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
["네루비안 피 웅덩이"] = {
440165,
},
["문양: 페이 지맥 울리기"] = {
440170,
},
["포자 수집가"] = {
440173,
440174,
},
["결정화 강화"] = {
440183,
},
["손바닥 마주치기!"] = {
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
["미끼 투하"] = {
440203,
},
["Notes Event Started Ping [DNT]"] = {
440209,
},
["[DNT] Summon Lava Slug"] = {
440211,
},
["거미줄 부식"] = {
440214,
},
["죽은 척하기 (애니메이션 없음, 자신)"] = {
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
["거미로 뒤덮임"] = {
440239,
},
["거미줄에서 해방"] = {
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
["빗자루"] = {
1242527,
},
["코볼트 그물"] = {
440248,
445925,
},
["문양: 보루의 창"] = {
440250,
},
["문양: 사냥"] = {
440251,
},
["문양: 불길의 양식"] = {
440255,
},
["문양: 하늘의 칙령"] = {
440256,
},
["문양: 정신 조작"] = {
440257,
},
["문양: 흉물 사지"] = {
440258,
},
["문양: 죽음의 회전 표창"] = {
440261,
},
["문양: 힘의 전환"] = {
440262,
},
["문양: 빛나는 불꽃"] = {
440264,
},
["문양: 질서의 무기"] = {
440265,
},
["문양: 천상의 종"] = {
440267,
},
["문양: 사계의 축복"] = {
440268,
},
["문양: 울려퍼지는 문책"] = {
440270,
},
["문양: 피고름"] = {
440272,
},
["문양: 채찍질"] = {
440275,
},
["문양: 태고의 파도"] = {
440276,
},
["강대한 격노"] = {
440277,
},
["문양: 영혼 부식"] = {
440278,
},
["덮개 열기"] = {
440280,
},
["룬새김 판금"] = {
440282,
440289,
440290,
},
["문양: 영혼 소집"] = {
440286,
},
["문양: 적응의 무리"] = {
440287,
},
["Peculiar Fungi"] = {
440294,
},
["특이한 버섯 - 살펴봄"] = {
440298,
},
["Alchemy Event Started Ping [DNT]"] = {
440303,
},
["독 장치 01 소환"] = {
440322,
440323,
440325,
},
["잘아타스의 선물"] = {
440328,
},
["[DNT] Tank"] = {
440356,
},
["[DNT] Assist"] = {
440358,
},
["두크 우켐의 바나나 대포"] = {
440369,
440374,
},
["포자주입 시야"] = {
440379,
},
["공허 분쇄술"] = {
440377,
440403,
440407,
440413,
440566,
453683,
},
["분홍색 엘레크: 차량"] = {
440382,
},
["채찍 버섯 분진으로 뒤덮임"] = {
440383,
440385,
},
["[DNT] Storm Sudden Death Aura - V2"] = {
440392,
},
["시간질주자의 우위"] = {
440393,
},
["분홍색 엘레크 돌진"] = {
440394,
},
["[DNT] Negatively Charged"] = {
440410,
},
["분홍색 엘레크 타기"] = {
440415,
440423,
},
["암월순보"] = {
440419,
440425,
440434,
},
["어둠의 망상"] = {
440420,
441285,
},
["[DNT]Red Flower Kill Credit Spell"] = {
440428,
},
["정확한 의상"] = {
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
["숨바꼭질"] = {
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
["강제 시전 화염 들이치기"] = {
440443,
},
["토석인 해제"] = {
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
["된서리 비수"] = {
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
["네루비안 풍뎅이 1마리 소환"] = {
440485,
},
["[DNT] Investigate Fail Ping"] = {
440500,
456315,
},
["꿰뚫는 분출"] = {
440503,
},
["꿰뚫는 쐐기"] = {
440507,
},
["<DNT> Start Conversation>"] = {
440515,
},
["공기 주머니"] = {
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
["찾았다!"] = {
440525,
448799,
1303808,
},
["<DNT> Phase Shift"] = {
440530,
1226958,
},
["각성의 비늘"] = {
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
["화염벌"] = {
440544,
440546,
440548,
440565,
440568,
},
["보급품 보유"] = {
440550,
},
["Kobold Lt Death Ping [DNT]"] = {
440554,
},
["코비스 미끼 소환"] = {
440555,
},
["<DNT> Anduin Follow"] = {
440556,
440559,
},
["<DNT> Send Anduin to Turn in Spot"] = {
440570,
},
["네루비안 비행병"] = {
440571,
},
["WOTLK 애완동물 해제"] = {
440575,
},
["균열의 베기"] = {
440576,
},
["WOTLK 탈것 해제"] = {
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
["거미줄 투사체"] = {
440619,
},
["빛의 탑"] = {
440621,
},
["검은 피 소환"] = {
440644,
},
["반딧불이 발사"] = {
442055,
},
["시행착오"] = {
440647,
},
["명령 하달"] = {
440649,
},
["완벽한 시야"] = {
440661,
},
["예방의 기술"] = {
440662,
},
["거룩한 깃털"] = {
440670,
},
["선제적 조처"] = {
440671,
},
["천금 같은 시간"] = {
440681,
},
["[DNT] Holding Mug"] = {
440682,
},
["[DNT]Emberthal Turn-in Conversation Aura"] = {
440688,
},
["영원한 밤"] = {
440689,
442275,
442276,
442277,
442278,
442584,
},
["연금술 폭격"] = {
440691,
440694,
},
["Arcane Spell Visual"] = {
440706,
},
["Arcane Spell Visual 2"] = {
440708,
},
["쇠뇌"] = {
440714,
1244182,
1244213,
1244615,
1254395,
1254396,
},
["조율 마법봉"] = {
440716,
445550,
},
["주위에 수호물 있음"] = {
440717,
},
["[DNT] Node Kill Credit"] = {
440718,
1232053,
},
["Brinthe Takeoff [DNT]"] = {
440719,
},
["정렬 지점"] = {
440723,
440736,
440737,
},
["선반 고정"] = {
440732,
},
["고정되지 않은 선반"] = {
440733,
},
["형상 수정치 증가"] = {
440735,
},
["[DNT] Cancel Beckon Conversation"] = {
440740,
},
["두 개의 시야"] = {
440742,
},
["운명을 비트는 자"] = {
440743,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Decoy Detected - 1. Ping Area Trigger Creator"] = {
440750,
},
["[DNT] Void Zone - Grant Experience - Pirate Loot"] = {
440758,
},
["어딘가로 순간이동"] = {
440765,
446148,
},
["보장된 안전"] = {
440766,
},
["안전한 곳으로 끌고 가는 중"] = {
440767,
440770,
},
["알레크의 집으로 가는 탈것"] = {
440787,
},
["병기: 공허에 물든 병기"] = {
440797,
},
["[DNT] Wenren Helped Kill Credit"] = {
440799,
},
["어둠의 경감"] = {
440800,
454762,
458117,
458183,
},
["어둠균열 강타"] = {
440807,
458850,
},
["두루마리 운반자"] = {
440814,
},
["No NPC Damage Below 100%"] = {
440816,
},
["츠지의 호의"] = {
440834,
},
["[DNT] Unlearn Timerunning Utility Spells"] = {
440850,
},
["Pipe Cap [DNT]"] = {
440863,
},
["룬 자물쇠 생성"] = {
440866,
},
["네룹아르 정문"] = {
440867,
},
["탄막 오라"] = {
440871,
440894,
},
["Put Me in the Water Aura [DNT]"] = {
440872,
440979,
},
["네룹아르 성소"] = {
440875,
},
["꿀의 비"] = {
440876,
440880,
440881,
},
["Kill Trigger"] = {
440877,
},
["네룹아르 병영"] = {
440878,
},
["네룹아르 다리"] = {
440879,
},
["잠복굴로 이동"] = {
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
["나를 물에 넣어줘"] = {
440980,
},
["[DNT] Fearbreaker Aura"] = {
440907,
443627,
},
["네룹아르 진화의 방"] = {
440908,
},
["Phase: Murmuring Guards [DNT]"] = {
440909,
},
["네룹아르 호화 전당"] = {
440910,
},
["네룹아르 피 웅덩이"] = {
440911,
},
["영원의 혼돈"] = {
440916,
},
["Fist Weapons [DNT]"] = {
440918,
},
["얼음 지대"] = {
1259488,
},
["정화된 폭력성"] = {
440940,
},
["키틴질 가공 - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
440942,
},
["키틴질 가공 - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
440943,
},
["날 주워요"] = {
440976,
},
["칼 연마"] = {
440977,
1223388,
},
["Destroy Fish On Abandon [DNT]"] = {
440982,
},
["밤의 결사대 밀쳐내기"] = {
440984,
440985,
440986,
},
["Cosmetic - EmoteWave Sitting"] = {
440988,
},
["문 개척"] = {
440990,
440994,
},
["대지전율자"] = {
440992,
},
["역전의 용사의 활력"] = {
440993,
},
["동맥 출혈"] = {
440995,
},
["캐릭터 고립"] = {
440998,
},
["나를 봐줘!"] = {
441002,
1260813,
},
["망토 운반"] = {
441006,
},
["장갑 운반"] = {
441007,
},
["티탄 장치 운반"] = {
441009,
},
["Holding Weapons [DNT]"] = {
441013,
},
["강화의 페로몬"] = {
1227511,
},
["광전사 페로몬"] = {
441016,
},
["점등원"] = {
441022,
464575,
},
["네루비안 페로몬"] = {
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
["망토 주기"] = {
441026,
},
["장갑 주기"] = {
441027,
},
["티탄 장치 주기"] = {
441029,
441854,
},
["Deliver Cinderbrew KC [DNT]"] = {
441034,
},
["[DNT] Create Cinderbrew Sampler"] = {
441036,
},
["불안정한 페로몬"] = {
441037,
441038,
441039,
441040,
},
["정화된 증오"] = {
441046,
},
["정화된 교만"] = {
441048,
},
["정화된 분노"] = {
441050,
},
["룬낙인 튜닉"] = {
441051,
},
["룬낙인 장화"] = {
441052,
},
["룬낙인 손아귀"] = {
441053,
},
["룬낙인 두건"] = {
441054,
},
["룬낙인 다리싸개"] = {
441055,
},
["룬낙인 어깨덧옷"] = {
441056,
},
["룬낙인 허리보호띠"] = {
441057,
},
["룬낙인 완장"] = {
441058,
},
["문양새김 가슴보호갑"] = {
441059,
},
["문양새김 디딤장화"] = {
441060,
},
["문양새김 건틀릿"] = {
441061,
},
["문양새김 가면"] = {
441062,
},
["문양새김 다리가리개"] = {
441063,
},
["문양새김 견장"] = {
441064,
},
["문양새김 결속띠"] = {
441065,
},
["문양새김 완갑"] = {
441066,
},
["[DNT] Cancel Stealth"] = {
441071,
},
["기억 자석"] = {
441075,
441078,
441095,
},
["보석 복구"] = {
441085,
441086,
453472,
453473,
},
["자기 폭발"] = {
441105,
},
["Lances Visual"] = {
441107,
},
["고대의 전략"] = {
441111,
},
["벌 대포"] = {
441119,
441123,
},
["얼굴에 거미 소환"] = {
441121,
},
["[DNT] Combat Section 1!"] = {
441122,
447530,
},
["만족한 혈족의 지저귐"] = {
441131,
460613,
},
["작은 알"] = {
441138,
444332,
452661,
453962,
457547,
},
["Weapon Visual [DNT]"] = {
441139,
},
["채찍 자국"] = {
441141,
},
["중형 알"] = {
441142,
442723,
446400,
452664,
453968,
458956,
},
["무형검"] = {
441144,
441146,
459485,
},
["지지 ZZ-01-47 반응 일반"] = {
441156,
},
["지지 ZZ-01-47 반응 무뚝뚝함"] = {
441158,
},
["지지 ZZ-01-47 - 반응 삐빅"] = {
441159,
},
["대형 알"] = {
441174,
442691,
452665,
453969,
},
["스카르딘 미끼"] = {
441178,
441218,
441220,
},
["음료 흘리기"] = {
441214,
},
["맥동하는 오라"] = {
441217,
},
["Study the Altar [DNT]"] = {
441223,
441349,
441350,
},
["당혹 상태"] = {
441224,
},
["방직공 친구"] = {
441227,
465376,
465720,
465721,
},
["Cosmetic - EmoteTalk Upper"] = {
441232,
441234,
},
["암호: 치명타 및 극대화"] = {
441236,
},
["암호: 가속"] = {
441237,
},
["암호: 특화"] = {
441238,
},
["암호: 유연성"] = {
441239,
},
["Reset Combat [DNT]"] = {
441249,
},
["수리 도구"] = {
446113,
},
["회복의 꿀"] = {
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
["음험한 주의 분산"] = {
441263,
},
["거인의 광란"] = {
441264,
},
["동굴 생명체"] = {
441267,
},
["정전기 장막"] = {
441269,
},
["Zap [DNT]"] = {
441271,
463861,
},
["기습의 일격"] = {
441273,
},
["숨겨진 코볼트"] = {
441278,
},
["소환된 코볼트"] = {
441279,
},
["소환된 스카르딘"] = {
441280,
},
["[DNT] Burning Flames"] = {
441292,
441393,
},
["11.0 Z2 - 최고 레벨 - Ch 3 - Q02 - 감지 유예 기간"] = {
441309,
},
["열상 상처"] = {
441314,
},
["서슬 푸른 발톱"] = {
441315,
},
["도약 광란"] = {
441316,
441319,
441341,
441343,
},
["Extraction [DNT]"] = {
441317,
},
["무결한 형상"] = {
441321,
441326,
},
["[DNT] Investigation Success"] = {
441322,
},
["[DNT] Vehicle Test Spell"] = {
441323,
},
["여관 의자 차량"] = {
441328,
},
["Spawn Sound [DNT]"] = {
441331,
},
["[DNT] Attack2HL>CombatWound"] = {
441332,
},
["폭발적인 각성"] = {
441334,
},
["[DNT] Zarein Zaps Victims"] = {
441338,
},
["천참만륙"] = {
441346,
},
["야성적인 벌의 분노"] = {
441351,
441353,
},
["[DNT] Time Bubble"] = {
441356,
1241140,
},
["저들의 노래를 들어라"] = {
441358,
},
["명멸타격"] = {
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
["날렵한 질풍"] = {
441367,
459497,
},
["포자 기절"] = {
441374,
},
["[DNT] 11.0 Z1 - Max Level - 10 - Post RTC (RPS)"] = {
441386,
441411,
},
["어둠이 무서워요"] = {
441390,
441633,
},
["응집된 한기"] = {
441396,
441400,
},
["무양심"] = {
441398,
},
["교활함의 극치"] = {
441403,
},
["어둠의 광기"] = {
441405,
},
["[DNT] Countdown Aura"] = {
441407,
},
["과성장체"] = {
441412,
441414,
441417,
441420,
441469,
},
["수상한 사람 아닙니다"] = {
441415,
},
["Phase Transition P2 -> P1"] = {
441427,
},
["구름 덮개"] = {
441429,
441587,
},
["실패작"] = {
441434,
441496,
441501,
441505,
},
["기계 대변자 밀매점"] = {
441438,
},
["Spawn Machine Speaker [DNT]"] = {
441440,
},
["Phase Transition P1 -> P2"] = {
441445,
1230231,
},
["축복받은 무기 손잡이"] = {
441460,
},
["몸부림치는 방어구 결속띠"] = {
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
["진공흡입기"] = {
441488,
},
["이야기 끝!"] = {
441494,
446746,
},
["진공 흡입"] = {
441495,
441500,
441516,
441603,
},
["날붙이류"] = {
441521,
},
["날붙이류 소환"] = {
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
["복장: 검은창의 충의"] = {
441539,
},
["대마법사의 시야"] = {
441541,
},
["배수구 뚫기"] = {
441542,
441550,
},
["사슬 제거"] = {
441544,
},
["거미줄 당기기"] = {
441546,
441547,
450900,
},
["배수구 당기기 완료"] = {
441549,
},
["Drain Area Trigger [DNT]"] = {
441552,
},
["물풀 우두머리 소환"] = {
441555,
},
["암호 과부하"] = {
441573,
},
["수레키의 일격"] = {
441611,
441621,
},
["공기 동력 진공 흡입"] = {
441580,
},
["<DNT> KC"] = {
441592,
457131,
457499,
460844,
},
["거미줄 소용돌이"] = {
441644,
441788,
457327,
},
["Motherlode Accept - Ping ZZ"] = {
441629,
},
["용 홀로그램 - 노다지 퀘스트 수락"] = {
441632,
},
["[DNT]Ping Wife to Eat Husband"] = {
441637,
},
["부자연스러운 피의 욕망"] = {
441645,
},
["[DNT]Kill and Eat Husband"] = {
441648,
},
["KC: Shinies Collected [DNT]"] = {
441649,
},
["이야기 시작"] = {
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
["나쁜 증기"] = {
441653,
},
["Shadowvein Mine Final Lever Activation Credit [DNT]"] = {
441655,
},
["지연된 자신 화면 진동"] = {
441658,
},
["마그니?"] = {
441660,
},
["거미줄에 걸린 양초"] = {
441664,
},
["통통이 배니"] = {
441665,
},
["엘레크 도약 장치"] = {
441677,
},
["야생형상 특화"] = {
441678,
441685,
441686,
},
["강화된 변신술"] = {
441689,
},
["솟구치는 자연력"] = {
441691,
441704,
442562,
},
["억압적인 공허"] = {
1226952,
},
["Motherlode Complete - Ping ZZ"] = {
441694,
},
["곰의 잠재력"] = {
441695,
441698,
},
["용 홀로그램 - 노다지 퀘스트 완료"] = {
441697,
},
["표범의 잠재력"] = {
441701,
441702,
},
["마그니 취소"] = {
441708,
},
["조종 중단"] = {
441709,
},
["원정대원 소환"] = {
441713,
},
["승자의 기세"] = {
441714,
1276084,
},
["거미줄 낙하"] = {
441715,
},
["[DNT] Q6 Client Scene"] = {
441718,
},
["미끼에 걸린 대상 습격"] = {
441720,
},
["[DNT] Shraubendre Supercharge"] = {
441723,
},
["[DNT] Robot Attack Complete"] = {
441729,
},
["어둠에 물든 화살"] = {
441730,
},
["[DNT] 11.0 Z1 - Max Level - 15 - Teleport to Start"] = {
441734,
},
["초보자용 채광 다이너마이트"] = {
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
["침묵바위 개구리 덫"] = {
441761,
},
["[DNT] Pass Damage"] = {
441758,
470510,
},
["유지보수 광선"] = {
441770,
441864,
442748,
},
["덫 물기"] = {
441771,
},
["혼돈의 세례"] = {
460599,
},
["[DNT] \"Go Loud\" Explosion Timeline Scene"] = {
441778,
},
["현실의 가닥"] = {
441780,
},
["확산하는 칼날"] = {
441786,
},
["페로몬 장막"] = {
441795,
442178,
442185,
},
["어둠의 폭발물"] = {
441803,
},
["어둠의 성물"] = {
441805,
},
["섬뜩한 상처"] = {
441809,
441812,
451177,
},
["무자비한 공격성"] = {
441814,
441817,
},
["어둠의 봉쇄"] = {
441820,
},
["목숨을 끊는 일격"] = {
441824,
441825,
441827,
},
["Play Conversation [DNT]"] = {
441826,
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
["발톱 광란"] = {
441835,
},
["무리의 인내심"] = {
441844,
},
["심장을 향해"] = {
441845,
},
["강자를 꺾어라"] = {
441846,
},
["빚기"] = {
441849,
},
["[DNT] Finich combat section 1"] = {
441858,
},
["ZZ에게 전지 신호"] = {
441863,
},
["[DNT] Finish combat either section"] = {
441866,
442121,
442148,
447525,
},
["꼭두각시"] = {
441879,
},
["Carrying Y'tekhi[DNT]"] = {
441886,
},
["Fire - cosmetic [DNT]"] = {
441888,
},
["전지 신호 및 폭발"] = {
441889,
},
["전지 폭발"] = {
441890,
},
["네루비안 거미줄 기뢰 길게 늘어짐"] = {
441892,
},
["[DNT] Whiskerlash Skull Hat"] = {
441898,
},
["잿불맥주 폭탄"] = {
442053,
},
["바위에 짓뭉개짐"] = {
441926,
},
["탈출구 파기"] = {
441933,
},
["무료 음식"] = {
441950,
},
["보이지 않는 변장"] = {
441952,
},
["나비 포획"] = {
441953,
},
["뛰노는 나비"] = {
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
["불꽃벌레 단지"] = {
441962,
442094,
442099,
442101,
},
["서약 능력"] = {
441963,
},
["고대의 포악성"] = {
441967,
},
["고대의 신속함"] = {
441968,
},
["고대의 허기"] = {
441977,
1233463,
1233466,
},
["고대의 몸놀림"] = {
441981,
},
["복장: 루코우의 가면"] = {
441987,
},
["복장: 케보 야 시티의 가면"] = {
441988,
},
["[DNT] Drain Cosmetic Phase"] = {
441989,
},
["실험실 접근"] = {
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
["환영 감지"] = {
442036,
},
["고치 엮어내기"] = {
442039,
442040,
442303,
442323,
},
["불안정한 혼합물: 수면"] = {
442044,
},
["[DNT] Splash Visual"] = {
442051,
},
["분리의 무쇠베기"] = {
442052,
},
["주문 확인!"] = {
442077,
442078,
442079,
},
["광석 덩어리 생성"] = {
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
["어둠의 처치"] = {
442114,
442115,
},
["너무 높이 팜"] = {
442118,
442165,
},
["[DNT] Awakening The Machine End/Teleport/Failstate"] = {
442120,
},
["보고"] = {
442123,
},
["First Ascended Name Override [DNT]"] = {
442127,
},
["불안정한 혼합물: 활기"] = {
442130,
},
["불안정한 혼합물: 고통"] = {
442131,
},
["불안정한 혼합물: 불굴"] = {
442132,
},
["불안정한 혼합물: 굶주림"] = {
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
["번개 세례"] = {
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
["어둠의 모호함"] = {
442169,
},
["정지한 토석인 기리기"] = {
442170,
},
["눈을 멀게 하는 빛"] = {
442172,
442173,
},
["모래 추출"] = {
442174,
},
["물풀 추출"] = {
442175,
},
["물 추출"] = {
442176,
},
["위험천만한 하늘"] = {
442187,
},
["[DND] Gossip NPC Master Appearance"] = {
442190,
},
["[DNT]Cancel Husband Nerubian Summon"] = {
442195,
},
["이상 없음"] = {
442196,
},
["클라스킨 돕기"] = {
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
["향 밝히기"] = {
442244,
1300835,
},
["Small Distraction - Credit"] = {
442245,
},
["거미줄법사 부르기"] = {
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
["기생충 생성"] = {
442261,
},
["기력 100으로"] = {
442262,
1311506,
},
["Despawn Me (DNT)"] = {
442265,
},
["지뢰버섯 분출"] = {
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
["승천의 질풍"] = {
442287,
},
["시험용 무기 넣기"] = {
442288,
},
["핏빛 최후"] = {
442289,
465343,
},
["전투검술"] = {
442290,
444661,
444810,
},
["파괴자의 글레이브"] = {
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
["거미줄에 감김"] = {
442304,
442309,
},
["정찰 위치"] = {
442307,
442311,
442313,
},
["암영 대시장 둘러보기"] = {
442308,
442310,
},
["꿈틀거리는 협곡 정찰"] = {
442312,
},
["[DNT] Haimaz Flower Hat"] = {
442314,
},
["부상당한 강의 정령"] = {
455493,
},
["[DNT] 11.0 Z1 - Max Level - Stormriders Assessed"] = {
442317,
},
["평범한 이야기"] = {
442318,
442322,
},
["[DNT] Healer Threat Reduction"] = {
442320,
},
["[DNT] Trigger Shraubendre"] = {
442325,
},
["창연 가공 - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
442328,
},
["창연 가공 - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
442329,
},
["아퀴라이트 가공 - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
442330,
},
["아퀴라이트 가공 - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
442331,
},
["무쇠발톱 광석 가공 - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
442332,
},
["무쇠발톱 광석 가공 - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
442333,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe 1 Egress - Teleport Version [DNT]"] = {
442335,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe 2 Egress - Teleport Version [DNT]"] = {
442336,
},
["용의 섬 시작"] = {
442340,
},
["[DNT]Ping Guardian Klaskin to Despawn"] = {
442341,
},
["자랄레크 동굴 및 시간의 균열 시작"] = {
442342,
},
["에메랄드의 꿈 시작"] = {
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
["엘모 시드하트 소환"] = {
442368,
442370,
},
["번개 보루"] = {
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
["별빛 티끌 던지기"] = {
442388,
},
["별빛 티끌"] = {
442389,
},
["<DNT> Delay Test"] = {
442394,
},
["Burrow Effect [DNT]"] = {
442398,
},
["날쌘 움직임!"] = {
442414,
442415,
1281715,
},
["무쇠매듭 창"] = {
442418,
},
["[DNT] Player Tracker - Teammate In Storm"] = {
442420,
},
["진정해!"] = {
442427,
},
["겨울맞이 축제 따닥이"] = {
442433,
},
["폭풍의 집정관"] = {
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
["몰아치는 전투검"] = {
442435,
},
["구렁 동료"] = {
442446,
},
["KC: Helped Small [DNT]"] = {
442447,
},
["암울매듭 우리"] = {
450754,
},
["은빛 성기사단 바위뿔"] = {
442454,
},
["[DNT] Lightning Absorb"] = {
442458,
},
["검은 피의 힘"] = {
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
["테라모어의 몰락 대기열"] = {
442469,
442471,
},
["어둠 속의 비수 대기열"] = {
442470,
442472,
},
["약간의 참을성 대기열"] = {
442473,
442474,
},
["공해 상에서의 전투 대기열"] = {
442475,
442476,
},
["영웅: 공해 상에서의 전투 대기열"] = {
442477,
442478,
},
["잔베스 강습 대기열"] = {
442479,
442480,
},
["KC: Helped Large [DNT]"] = {
442481,
},
["열렬한 교전"] = {
442497,
},
["Cruel [DNT]"] = {
442499,
442500,
},
["전투칼날의 허기"] = {
442502,
442503,
442507,
463765,
},
["이끼투성이 토석인 닦는 중"] = {
442513,
},
["즐거운 시간"] = {
442525,
442542,
442545,
},
["일렁이는 환영"] = {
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
["타락의 그림자"] = {
442553,
},
["아른거리는 일렁임"] = {
442564,
},
["암영 키틴질"] = {
442566,
},
["폭풍충만 가죽"] = {
442567,
},
["Convo Launcher - Midpoint [DNT]"] = {
442568,
},
["암영 갑각"] = {
442569,
},
["Maintain Summon - Batzvara [DNT]"] = {
442570,
442571,
},
["천둥 생가죽"] = {
442572,
},
["[DNT] Time Boss Non Interactable"] = {
442576,
},
["죽은 척하기 (앉음 + 무기 꺼냄)"] = {
442588,
},
["Storm Energy [DNT]"] = {
442590,
442591,
},
["감각 깨우기"] = {
442614,
},
["숙련된 연마사"] = {
442626,
1226060,
},
["대가 연마사"] = {
442630,
1226061,
},
["뿜어내는 출혈"] = {
442631,
442635,
442656,
445936,
454848,
464223,
},
["숙련된 도축자"] = {
442637,
},
["전문 도축자"] = {
442639,
},
["대가 도축자"] = {
442640,
},
["무리의 급습"] = {
442641,
442995,
},
["저게 뭐지?"] = {
442642,
442653,
},
["무지갯빛 놀래기 미끼"] = {
442644,
},
["침묵의 강농어 미끼"] = {
442645,
},
["도른 강꼬치고기 미끼"] = {
442646,
},
["아라소르 망치어 미끼"] = {
442647,
},
["포효하는 강태공어 미끼"] = {
442648,
},
["주입: 결정"] = {
442649,
},
["주입: 포자"] = {
442650,
},
["주입: 몸부림"] = {
442651,
},
["야수 미끼 냄새"] = {
442654,
},
["최상급 야수 미끼"] = {
442655,
},
["Delve Key Pickup Credit"] = {
442658,
},
["성벽을 무너뜨려라! 대기열"] = {
442667,
442668,
},
["폭풍바다 선착장 대기열"] = {
442669,
},
["샤올마라 강습 대기열"] = {
442670,
},
["제브툴라 강습 대기열"] = {
442671,
},
["하늘 높이! 대기열"] = {
442672,
442673,
},
["샨 부의 몰락 대기열"] = {
442674,
442675,
},
["천둥왕의 보물 대기열"] = {
442676,
},
["Mole Target [DNT]"] = {
442677,
},
["Marker Guide [DNT]"] = {
442681,
},
["알드라치의 전략"] = {
442683,
},
["쉬엔의 인도"] = {
442687,
},
["Alleria Timeline [DNT]"] = {
442692,
},
["가공할 거미 탄생"] = {
442697,
},
["AlleriaRemovedVoidBubble [ DNT]"] = {
442698,
443187,
},
["오동통한 땅벌레"] = {
442700,
},
["복수심에 타오르는 불의 정령"] = {
443100,
},
["알레리아 공허"] = {
442707,
},
["방문객 사절!"] = {
442709,
},
["11.0 Z2 - 최고 레벨 - Ch 3 - Q11 - 방문객 사절 발차기"] = {
442712,
},
["Q06 Cancel [DNT]"] = {
442713,
},
["일인군단"] = {
442714,
},
["비밀 재료를 찾아서 대기열"] = {
442716,
},
["국수 시간 대기열"] = {
442717,
},
["알드라치의 격노"] = {
442718,
444806,
},
["조화 복원"] = {
442719,
},
["게걸스러운 벌레 탄생"] = {
442722,
},
["흡혈 기생충"] = {
442728,
},
["[DNT] Cosmetic Dust Visual Attack No Target"] = {
442729,
},
["타락하지 않는 영혼"] = {
442736,
442788,
},
["광란의 알 바구니"] = {
442741,
},
["사원 훈련"] = {
442743,
},
["힘이 나는 간식!"] = {
442746,
442751,
},
["11.0 Z2 - Ch 3 - Q11 - 우두머리 - 2. 유지"] = {
442791,
},
["흘러넘치는 선혈"] = {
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
["11.0 Z2 - Ch 3 - Q11 - 우두머리 - 1. 유지"] = {
442805,
},
["부상당한 사냥감"] = {
442806,
474339,
},
["[DNT] War Golems Awaken [WGA]"] = {
442815,
},
["천신의 왕조"] = {
442818,
442850,
},
["[DNT] Ping Beast Captive"] = {
442899,
},
["Keep Ending Scene Active [DNT]"] = {
442907,
},
["신속한 공격"] = {
442914,
442917,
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
["순찰 횃불"] = {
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
["방직공의 보호"] = {
442981,
},
["장군의 결사단원"] = {
442982,
442999,
443026,
},
["재상의 수완"] = {
442983,
},
["마법 거름"] = {
442988,
1221179,
},
["주입된 거름"] = {
442989,
1221180,
},
["강화된 거름"] = {
442990,
1221181,
},
["방출된 무리벌레"] = {
442994,
443064,
},
["Faerin Combat Name Override [DNT]"] = {
443008,
},
["Faerin Override Force Reaction (DNT)"] = {
443009,
},
["함께하는 영원"] = {
443013,
443025,
},
["진균 깍지 불태우기"] = {
443018,
},
["무쇠매듭 뇌우"] = {
443027,
443036,
},
["천신합일"] = {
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
["전문 과부하술사"] = {
443047,
449025,
1223016,
1225600,
},
["날쌘 움직임"] = {
443051,
},
["왜곡 격돌"] = {
443052,
},
["포식자의 격돌"] = {
443054,
443057,
},
["[DNT] Invisible"] = {
443055,
1266671,
1290623,
1314304,
},
["비취 성역"] = {
443059,
448508,
},
["지팡이 수집"] = {
443062,
},
["도우미 차내기"] = {
443067,
},
["쐐기 분출"] = {
443071,
443089,
443091,
},
["백호의 용기"] = {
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
["황금알 잡아당기기"] = {
443101,
443103,
443307,
},
["[DNT] Brewery Cosmetic RP - Feed Bees"] = {
443108,
},
["광휘 왜곡 진균"] = {
443109,
},
["산양 돌진"] = {
443114,
443185,
},
["Ram Charge"] = {
443115,
},
["엘크 돌진"] = {
443116,
443146,
},
["Moose Charge"] = {
443117,
},
["겨울맞이 축제 따닥이 - 전리품 주기"] = {
443121,
},
["\"소품\" 처치"] = {
443129,
},
["열쇠불꽃 없음"] = {
443131,
},
["[DNT] See Bonus Objective"] = {
443132,
},
["자동 총기"] = {
443133,
},
["자동 로켓"] = {
443134,
443135,
},
["[RP]우두머리 생성"] = {
443261,
},
["장막의 파동"] = {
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
["비단 실타래"] = {
443159,
},
["[DNT] World State Script - Public Event - Skardyn Swarm Kill Increment"] = {
443160,
},
["형상 무효화"] = {
443166,
},
["실 거두기"] = {
443167,
},
["암흑 포식자"] = {
443175,
},
["Grant Kill Credit: Fog sample collected - ANY [DNT]"] = {
443173,
},
["모독의 칼날"] = {
443179,
443182,
},
["(DNT) Kill Credit: Horde Decorations Placed"] = {
443180,
},
["SMAAAAASH! (Creature) [DNT]"] = {
443186,
},
["페로몬 드러남"] = {
443190,
444905,
},
["Anub'zekt Insect RP [DNT]"] = {
443191,
},
["붉은 비"] = {
443203,
443305,
459953,
459955,
459956,
459969,
},
["장비 조정"] = {
443219,
},
["불꽃 만세!"] = {
443231,
},
["끈끈한 연고"] = {
443269,
443310,
},
["요동치는 비약"] = {
443268,
443271,
},
["악취를 풍기는 미약"] = {
443270,
},
["취약한 막"] = {
443245,
443298,
446003,
446016,
},
["더럽혀진 일격"] = {
443246,
443247,
},
["Prepare and Port"] = {
443249,
443251,
},
["준비 및 순간이동"] = {
443250,
443252,
445903,
454035,
454036,
454038,
454039,
454520,
},
["주학의 비행"] = {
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
["놓친 손잡이"] = {
443277,
443306,
452994,
},
["댄더 소환"] = {
443280,
443281,
},
["[DNT] Ping POI blob bunny"] = {
443283,
1224483,
},
["옥룡의 마음"] = {
443294,
},
["수면 질주자"] = {
443301,
457026,
},
["Skardyn Jump [DNT]"] = {
443313,
454664,
},
["등반자 위험 요소"] = {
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
["비행선 군수품"] = {
443326,
},
["군수품 던지기"] = {
443327,
},
["[DNT] Cancel Sleep"] = {
443332,
},
["Teleport Outside (DNT)"] = {
443335,
},
["스카르딘 무리 - 도약 돌진 착지"] = {
443341,
},
["바람의 정령 의상"] = {
443343,
},
["Map Icon Debug"] = {
443349,
},
["안개 수집기 배치"] = {
443370,
},
["Faerin Vertex Alpha 0 [DNT]"] = {
443373,
},
["형상변환 배우기: 약탈왕 휘장"] = {
443375,
},
["형상변환 배우기: 약탈왕 안대"] = {
443376,
},
["알가르 색인의 인장"] = {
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
["혼돈의 스카르딘 핵"] = {
449259,
449267,
},
["커다란 잿불맥주 잔"] = {
443381,
446866,
450493,
450502,
450610,
},
["게걸스러운 꿀 호출기"] = {
443387,
448903,
450038,
469579,
},
["상승성 맥주 실체화 장치"] = {
449376,
449381,
449490,
},
["어둠의 탑 RTC"] = {
443400,
443406,
471096,
},
["스카모락 파편"] = {
449799,
},
["톱니바퀴 부메랑 발사기"] = {
449842,
},
["고물노래꾼의 교향곡"] = {
450002,
},
["고위 대변자의 부착물"] = {
450922,
451247,
},
["정기의 반향"] = {
443418,
},
["거미줄 뭉치 보유 중"] = {
443419,
},
["고대의 결속"] = {
443423,
},
["영혼나그네의 여세"] = {
443425,
},
["토석인의 교감"] = {
443441,
},
["일상적인 교감"] = {
443445,
},
["최후의 부름"] = {
443446,
},
["소용돌이의 우월성"] = {
443447,
},
["태고의 역량"] = {
443448,
},
["잔류하는 지혜"] = {
443449,
},
["저 너머의 공물"] = {
443451,
},
["선조의 신속함"] = {
448861,
448866,
},
["콥터 강조 효과"] = {
443466,
},
["[DNT] Oil well go dark"] = {
443470,
},
["[DNT] Korgran CDI change"] = {
443476,
},
["영구 죽은 척하기(피 웅덩이 + 화살)"] = {
443479,
},
["느린 자결"] = {
443480,
443481,
},
["[DNT] Summon - South"] = {
443484,
},
["[DNT] Maintain Summons - South"] = {
443485,
},
["죽음의 순환"] = {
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
["맹렬한 물결"] = {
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
["양초 지휘자의 호루라기"] = {
450416,
450458,
450459,
450460,
},
["양초왕의 조각칼"] = {
451808,
451856,
},
["어둠의 잔재"] = {
451602,
},
["빛의 헌신의 고서"] = {
450674,
},
["폭발하는 빛조각"] = {
450930,
},
["메렐다르의 종"] = {
450551,
},
["[DNT] Summon - East"] = {
443542,
},
["[DNT] Maintain Summons - East"] = {
443543,
},
["공격성 굴절 모듈"] = {
451779,
},
["[DNT] Summon - North"] = {
443547,
},
["[DNT] Maintain Summons - North"] = {
443548,
},
["엘크 돌진 밀쳐내기"] = {
443553,
},
["쌍둥이 송곳니 기구"] = {
450157,
450204,
},
["구름의 비약"] = {
452368,
452371,
},
["수상한 주사 보유 중"] = {
443561,
},
["재봉 절단기 보유 중"] = {
443562,
},
["녹진드기 방출"] = {
443563,
},
["츠지의 날렵함"] = {
443566,
443569,
},
["내면의 나침반"] = {
443571,
},
["태학지세"] = {
443572,
},
["건우지세"] = {
443574,
455068,
455071,
},
["현룡지세"] = {
443576,
},
["운명 직조"] = {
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
["독소 붓기"] = {
443583,
},
["내면의 단결"] = {
443589,
443591,
443592,
},
["물의 정령 의상"] = {
443597,
},
["통제할 수 없는 분노"] = {
443598,
},
["마비 비약 던지기"] = {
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
["섬뜩한 쏟아내기"] = {
459801,
463968,
},
["Dornogal Portal Cosmetic [DNT]"] = {
443618,
},
["보병 의상"] = {
443619,
461974,
},
["도르노갈 시민 의상"] = {
443624,
461975,
},
["위론의 지식"] = {
443625,
},
["[DNT] Fog Collector Override Aura"] = {
443633,
},
["최근 인사를 받음"] = {
443642,
},
["티탄의 작렬탄"] = {
443644,
444899,
},
["티탄의 작렬탄 - 시작"] = {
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
["영롱한 승리"] = {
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
["용의 안식처 - 세라투스 시나리오 오라"] = {
443687,
},
["유독한 승리"] = {
443711,
},
["동굴탐험가의 가죽 웃옷"] = {
443695,
},
["동굴탐험가의 가죽 발보호구"] = {
443696,
},
["동굴탐험가의 단련된 반장갑"] = {
443697,
},
["동굴탐험가의 단련된 모자"] = {
443698,
},
["동굴탐험가의 단련된 무릎바지"] = {
443699,
},
["동굴탐험가의 단련된 어깨보호구"] = {
443700,
},
["동굴탐험가의 단련된 장식띠"] = {
443701,
},
["동굴탐험가의 가죽 손목매듭"] = {
443702,
},
["추적자의 키틴질 갑옷"] = {
443703,
},
["추적자의 키틴질 덧장화"] = {
443704,
},
["추적자의 질긴 손보호대"] = {
443705,
},
["추적자의 질긴 머리보호구"] = {
443706,
},
["추적자의 질긴 연결띠"] = {
443707,
},
["추적자의 질긴 어깨보호대"] = {
443708,
},
["추적자의 질긴 요대"] = {
443709,
},
["추적자의 키틴질 소매장식"] = {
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
["비밀 보물"] = {
443732,
},
["의식의 불꽃"] = {
1218411,
1218431,
},
["11.0 상자 운반 - 아라시"] = {
443738,
},
["쇄편의 마술"] = {
443739,
},
["세라투스의 보호"] = {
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
["군다가즈 시민 의상"] = {
443769,
461972,
},
["쇄편폭풍"] = {
443783,
},
["축복 수집"] = {
443791,
},
["미완"] = {
443792,
},
["제어장치 오작동"] = {
443799,
443800,
443802,
},
["[DNT] Summon Niffen"] = {
443805,
},
["기억 충격"] = {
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
["연료 공급"] = {
443823,
456429,
456430,
},
["무광의 교감"] = {
443832,
450051,
450054,
461078,
461218,
},
["황폐의 쇄도"] = {
443840,
},
["공기 정화기 분산"] = {
443844,
},
["Gleaming [DNT]"] = {
443845,
},
["최근 육성됨"] = {
443857,
},
["Dragonblight - Purge Corpses - Scenario Aura [DNT]"] = {
443859,
},
["정화된 공기"] = {
443862,
1217812,
},
["불의 티끌 운반 중"] = {
443865,
},
["연료 던지기"] = {
443867,
},
["토템 만들기"] = {
443874,
443875,
1217842,
1217860,
},
["뭐가 날 때린 거야?!"] = {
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
["심연의 주입"] = {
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
["금속 파편"] = {
443913,
},
["무쇠매듭 목조르기"] = {
443924,
443926,
},
["[DNT] Disable Player Auto Attack"] = {
443927,
},
["[DNT] Player Idle Anim Replacement"] = {
443928,
},
["추적 풍뎅이"] = {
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
["해진 폭풍전선 조끼"] = {
443951,
},
["Soul Burst [DNT]"] = {
443955,
},
["이글거리는 꽃가루 갑옷"] = {
443961,
},
["Guardians: Baron (DNT)"] = {
443966,
},
["[DNT] Deviate Fish Buff Randomizer"] = {
443967,
},
["경비병"] = {
443968,
443974,
1298064,
1304368,
1319915,
1319916,
},
["안개 추적기"] = {
443970,
},
["혈액냉기 독소"] = {
443978,
},
["꿀 포식"] = {
443983,
},
["Summon: Disc [DNT]"] = {
443987,
},
["비단실 엮기"] = {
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
["기수의 용사"] = {
444005,
},
["Teleport to HIllside (2s Delay) [DNT]"] = {
444007,
},
["더욱더 창백한 말"] = {
444008,
444932,
448936,
},
["죽음의 진격"] = {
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
["항마비 혈청 투여"] = {
444021,
},
["[DNT] 11.0 Z1 - WQ - Giant Robot Fight - Teleport to Start - South"] = {
444026,
},
["구름 농사"] = {
444027,
},
["[DNT] Cloud Farming Credit"] = {
444028,
},
["사악한 불꽃"] = {
444031,
},
["[DNT] Aggro Puppets"] = {
444032,
},
["화이트메인의 기근"] = {
444033,
},
["굶주린 갈증"] = {
444037,
},
["대재앙의 묵시록"] = {
444040,
444244,
},
["모그레인의 철퇴"] = {
444047,
},
["나즈그림의 정복"] = {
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
["손 흔들기 작별"] = {
444061,
444062,
},
["Despawn Shadeling [DNT]"] = {
444064,
},
["[DNT]Fireworks Celebration"] = {
444065,
},
["기사단의 분노"] = {
444069,
},
["기사단의 지원"] = {
444074,
},
["갑각등 생가죽"] = {
444075,
},
["수정융화 생가죽"] = {
444076,
},
["꿈틀거리는 생가죽"] = {
444077,
},
["포자외피 생가죽"] = {
444078,
},
["지맥주입 생가죽"] = {
444079,
},
["[DNT] King Mosh Scenario Marker"] = {
444080,
},
["종말의 서약"] = {
444083,
},
["[DNT] 11.0 Z1 - WQ - Giant Robot Fight - Teleport to Start - East"] = {
444084,
},
["키틴질 방어구 결속끈"] = {
444086,
},
["폭풍에 물든 무기 보호대"] = {
444087,
},
["Dragonblight - Rescue Tadpoles - Scenario Aura [DNT]"] = {
444092,
},
["[DNT] 11.0 Z1 - WQ - Giant Robot Fight - Teleport to Start - North"] = {
444093,
},
["트롤베인의 서늘한 격노"] = {
444097,
},
["나락살이의 위협"] = {
444099,
},
["균류 장악"] = {
444100,
},
["이중 겹층 방어구 강화도구"] = {
444104,
},
["강철장이의 앞치마"] = {
444107,
},
["고철장이의 장갑"] = {
444110,
},
["정원사의 바구니"] = {
444112,
},
["보석세공인의 앞치마"] = {
444114,
},
["가죽조형사의 덮개"] = {
444116,
},
["가죽추적자의 배낭"] = {
444118,
},
["가죽추적자의 모자"] = {
444120,
},
["우레의 북"] = {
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
["경주 시간: 도르노갈 급선회로"] = {
444141,
},
["경주 시간: 폭풍의 감시터 측량로"] = {
444142,
},
["경주 시간: 분지 곡행로"] = {
444143,
},
["경주 시간: 산지 노정"] = {
444144,
},
["통제를 벗어난 폭발"] = {
444145,
444175,
},
["경주 시간: 천둥머리 산간로"] = {
444146,
},
["경주 시간: 광석단층 굽이로"] = {
444147,
},
["경주 시간: 토석작업장 복합로"] = {
444148,
},
["경주 시간: 울리는 심연 산책로"] = {
444149,
},
["경주 시간: 딸깍거리는 대로"] = {
444150,
},
["경주 시간: 폭포의 강 유람로"] = {
444151,
},
["경주 시간: 탤로크 왜곡로"] = {
444152,
},
["역병폭풍"] = {
444174,
444180,
},
["경주 시간: 기회 거점 산책로"] = {
444154,
},
["경주 시간: 듀넬 우회로"] = {
444155,
},
["경주 시간: 테니르 횡단로"] = {
444156,
},
["경주 시간: 빛의 보루 하강로"] = {
444157,
},
["경주 시간: 침묵바위 활강로"] = {
444158,
},
["경주 시간: 메렐다르 방랑로"] = {
444159,
},
["경주 시간: 벨한의 모험로"] = {
444161,
},
["경주 시간: 실타래의 도시 굴곡로"] = {
444162,
},
["경주 시간: 광기 어린 심연 심층로"] = {
444163,
},
["경주 시간: 방직공의 날개"] = {
444164,
},
["카이베자의 잔혹한 도구"] = {
444166,
},
["경주 시간: 락아하트 질주로"] = {
444167,
},
["경주 시간: 구덩이 침식로"] = {
444168,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
