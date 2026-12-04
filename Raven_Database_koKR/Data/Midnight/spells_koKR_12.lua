local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "koKR" then return end

local spells = {
["고대어"] = {
274540,
274542,
274543,
274544,
274545,
274546,
274549,
274551,
274552,
274553,
274676,
287588,
287591,
287592,
1213826,
1267080,
1267081,
},
["식물 폭발!"] = {
274541,
},
["우둘투둘한 이빨"] = {
274555,
},
["INTERNAL BOT - 30 Sec Drain"] = {
274557,
},
["활력의 안개"] = {
274569,
1331367,
1331368,
},
["충격 발사"] = {
274579,
},
["Dotted Circle Cosmetic"] = {
274580,
323745,
323747,
},
["Warchief's Command: Un'Goro Crater!: Horde - Unlearned Taxi Orgrimmar --> Marshal's Stand"] = {
274581,
},
["폭풍우 강타"] = {
274583,
274585,
276899,
276902,
428071,
428078,
458075,
458076,
471200,
},
["질주 구르기"] = {
274584,
},
["활기의 안개"] = {
274586,
425804,
},
["깔아뭉개기"] = {
274587,
288949,
288950,
},
["충돌 덮어쓰기"] = {
274588,
},
["Warchief's Command: Silithus!: Horde - Unlearned Taxi Orgrimmar --> Cenarion Hold"] = {
274589,
},
["덩굴손 파괴"] = {
274592,
},
["비전 압박"] = {
274594,
},
["묵념 중"] = {
274595,
381256,
},
["작렬의 대가"] = {
274596,
274597,
274598,
},
["트롤 통나무배"] = {
274600,
274602,
279476,
290634,
290635,
292912,
},
["Vengeance for Vol'jin - Wrap Up 01"] = {
274604,
},
["탈록 피의 보호막 밀쳐내기"] = {
274607,
283842,
},
["텔드랏실 히포그리프"] = {
274610,
},
["죽음의 연결 고리"] = {
274611,
},
["Vengeance for Vol'jin - Wrap Up 02a: Summon Talanji"] = {
274613,
},
["Vengeance for Vol'jin - Wrap Up 02b: Summon Rokhan"] = {
274614,
},
["파도현자 장교의 축복"] = {
274615,
274618,
},
["원격 비활성화 프로토콜"] = {
274616,
},
["포세이큰 변신"] = {
274626,
},
["아제라이트 궤짝 운반"] = {
274627,
},
["하급 아이언사이즈의 축복"] = {
274631,
},
["대장장이 연구"] = {
274637,
},
["영감뚝딱"] = {
274644,
},
["격노 작렬"] = {
274645,
274648,
},
["Cosmetic Wind State"] = {
274649,
},
["검은색 케이블 광선"] = {
274671,
},
["강철의 벽 - 포기"] = {
274684,
},
["공포의 상징"] = {
274685,
},
["아제라이트 물약"] = {
274688,
},
["Cosmetic Swiftness Ward"] = {
274689,
},
["Cosmetic Reinforcing Ward"] = {
274690,
},
["신성화되지 않은 폭풍 은 광석 수집"] = {
274691,
},
["발보호구"] = {
274692,
274694,
274695,
274696,
},
["예언의 장소"] = {
274699,
},
["먼지 흔적"] = {
274702,
},
["Cosmetic - SitGround and Eat Breakable (Sethrak Kebab, Left Hand)"] = {
274705,
},
["보리크의 지팡이(오른손)"] = {
274706,
},
["Ping Summons: End Ranishu Control"] = {
274707,
},
["도난당한 하늘소환사 지팡이"] = {
274708,
},
["하늘소환사의 일격"] = {
274709,
},
["뒤틀린 공허"] = {
274712,
274714,
},
["여왕의 부름"] = {
274715,
444829,
444833,
444907,
444908,
444910,
444911,
444940,
444965,
445037,
445045,
445047,
445049,
445050,
455288,
},
["Cosmetic - Water Channel (Stormsage)"] = {
274717,
281119,
},
["Breaking Chains (VISUAL)"] = {
274718,
},
["비밀의 장막"] = {
274719,
},
["수송선 통행증"] = {
274724,
},
["아서 트레이드윈드 소환"] = {
274728,
},
["Blood Corruption Cosmetic"] = {
274732,
},
["불길한 도착"] = {
274733,
},
["Moxi Grogtok death comment"] = {
274736,
},
["웃는 해골의 일그러진 미소"] = {
274739,
},
["불타는 칼날단의 열정"] = {
274740,
},
["서리늑대의 야성"] = {
274741,
},
["검은바위의 힘"] = {
274742,
},
["Send Earl-E Home"] = {
274745,
},
["통 파괴 폭탄"] = {
274754,
278654,
},
["마음의 눈 취소"] = {
274759,
},
["마력 깃든 티키 가면 소환"] = {
274760,
},
["럼주 폭탄 폭발"] = {
274770,
},
["거대한 발톱"] = {
274772,
330455,
1222642,
},
["미이미이 소환"] = {
274776,
},
["막대기로 찌르기"] = {
274779,
},
["8.0 Nazmir - Zone Finale - Blood Clone Threat"] = {
274781,
},
["샨드리스 소환"] = {
274783,
274931,
276790,
286084,
286085,
302530,
302531,
},
["니샤의 폭발물"] = {
274788,
},
["트레이드윈드 소환 해제"] = {
274789,
},
["불 사용"] = {
274793,
},
["집중력"] = {
274800,
378767,
391685,
1264997,
1265675,
1265676,
1265677,
1265678,
1265679,
1265680,
1265681,
1265682,
},
["Warchief's Command: Dustwallow Marsh!: Horde - Unlearned Taxi Orgrimmar --> Brackenwall Village"] = {
274808,
},
["경각심"] = {
274813,
274814,
},
["위안의 손아귀"] = {
274819,
},
["볼진의 유해 운반 중"] = {
274821,
},
["자유의 영혼"] = {
274826,
},
["왕의 부름"] = {
274831,
},
["아주레토스의 격노"] = {
274839,
274840,
274841,
},
["환영: 거래"] = {
274843,
},
["환영: 호드"] = {
274844,
},
["환영: 대족장"] = {
274845,
},
["닻 걸림 - 귀환 순간이동"] = {
274846,
},
["신속한 집결"] = {
274847,
},
["Warchief's Command: Southern Barrens!: Horde - Unlearned Taxi Orgrimmar --> Malaka'jin"] = {
274848,
},
["볼진 행렬"] = {
274850,
283061,
283062,
},
["장로 가드린"] = {
274851,
},
["공주 탈란지"] = {
274852,
},
["Petrify Bomb Bunny Visual"] = {
274853,
},
["Vision: The Bargain - Clean Up"] = {
274855,
},
["Vision: The Horde - Clean Up"] = {
274856,
},
["Vision: The Warchief - Clean Up"] = {
274857,
},
["분쇄의 던지기"] = {
274860,
274861,
274862,
274890,
},
["살얼음 낀 주먹"] = {
274888,
274889,
},
["빙하 숨결"] = {
274891,
274892,
393417,
393443,
393451,
458168,
},
["얼어붙는 폭풍우"] = {
274895,
374624,
374625,
1297365,
},
["영구 결빙 쐐기"] = {
274896,
274900,
},
["순간이동: 심연"] = {
274897,
},
["크라그와 소환"] = {
274898,
274899,
},
["Despawn Permafrost Spikes"] = {
274903,
},
["안개오름"] = {
274909,
274912,
},
["Toothless Eddard comment nedly"] = {
274915,
},
["얼라이언스의 지원"] = {
274919,
},
["사과 보유"] = {
274923,
},
["Despawn Sheep"] = {
274927,
},
["폭탄 - 변이"] = {
274930,
},
["파수꾼 소환"] = {
274933,
275634,
275655,
},
["Kill Shredder Aura"] = {
274934,
274962,
281066,
},
["무작위 소환"] = {
274935,
},
["전초기지 차원문"] = {
274940,
},
["Cosmetic - Boat Target"] = {
274943,
},
["크라그와의 지원"] = {
274944,
},
["Chef's Hat - TEST"] = {
274945,
},
["크라그와 타기"] = {
274946,
},
["고귀한 작전 개시"] = {
274947,
},
["Emerge Visual"] = {
274948,
},
["Ping Night Elf Refugee RP"] = {
274959,
},
["추후 공개!"] = {
274960,
},
["Permafrost Spike Visual"] = {
274961,
},
["분노의 발구르기"] = {
274965,
368376,
368377,
368379,
},
["정기 갑옷"] = {
274969,
},
["녹괴물"] = {
274971,
},
["탄력의 마법실타래"] = {
274973,
279182,
},
["불타는 전이"] = {
274975,
},
["생명의 구슬"] = {
274978,
274980,
274982,
1240636,
1240640,
},
["부푼 기생체"] = {
274983,
275053,
},
["전투 방해"] = {
274985,
274987,
274988,
},
["말단 분출"] = {
274989,
},
["파열하는 상처"] = {
274990,
274999,
},
["썩은 물"] = {
274991,
275014,
275051,
},
["강화된 피"] = {
274994,
},
["캐서린 소환"] = {
274995,
274996,
277984,
277985,
},
["Armor Visual - Shaman - Rank 1"] = {
274997,
},
["Armor Visual - Shaman - Rank 2"] = {
275001,
},
["Kul Tiras Arena VO Cooldown Aura"] = {
275002,
},
["럼주 토하기"] = {
275003,
},
["Armor Visual - Shaman - Rank 3"] = {
275005,
},
["주절거리는 메아리"] = {
275008,
},
["Ping Gilnean Refugee RP"] = {
275016,
},
["피범벅 웅덩이"] = {
275017,
},
["권총 잡기"] = {
275018,
},
["Shadow Channelling V2"] = {
275020,
},
["그리핀 타기"] = {
275021,
293087,
293092,
298495,
298497,
326307,
373563,
421770,
},
["날쌘 돌진"] = {
275022,
275023,
420946,
420947,
420948,
420951,
420956,
420958,
420967,
420979,
422052,
422055,
423420,
459776,
459779,
460965,
460966,
461998,
470015,
470022,
472781,
1215616,
1216692,
},
["흉폭한 물어뜯기"] = {
275026,
},
["응고된 타락"] = {
275027,
275057,
275061,
},
["Void Portal (Caster Summon)"] = {
275028,
},
["Activate Summon Swarm"] = {
275030,
},
["Deactivate Summon Swarm"] = {
275031,
},
["사파이어 아마릴리스"] = {
275032,
},
["8.0 Carry Barrel - Hozen"] = {
275033,
},
["야수의 우짖음"] = {
275034,
333929,
1223079,
},
["싸늘한 깨물기"] = {
275037,
},
["위험 구역"] = {
275039,
},
["제스지르 파도창"] = {
275041,
275042,
},
["브원삼디의 노여움"] = {
275046,
},
["브원삼디의 약속"] = {
275047,
301757,
},
["심연의 신봉자"] = {
275050,
275116,
},
["전기 고삐"] = {
275052,
},
["크라그와의 백리향"] = {
275054,
},
["기생체 생성"] = {
275055,
},
["순간이동: 약탈의 항구"] = {
275058,
},
["바위꽃"] = {
275059,
292408,
},
["부푸는 피"] = {
275064,
275065,
},
["안전 보증된 감전의 알파카 올가미"] = {
275066,
275071,
275073,
},
["치유의 정수"] = {
275083,
},
["순수의 보석"] = {
275089,
},
["파수꾼 지원"] = {
275093,
},
["얼굴 대상"] = {
275101,
},
["Generate Event"] = {
275104,
275106,
},
["Vugthuth Cosmetic Skirt"] = {
275108,
},
["곪은 발톱"] = {
275110,
},
["감염된 난타"] = {
275112,
},
["General Trigger 66"] = {
275117,
},
["General Trigger 88"] = {
275119,
},
["심연의 조각 합치기"] = {
275121,
},
["투명 영약"] = {
275122,
276676,
276702,
280850,
280863,
280864,
280871,
},
["흡혈귀 착지"] = {
275124,
275126,
},
["Really Go Fishin' Credit"] = {
275125,
},
["흡혈 투명화"] = {
275127,
280355,
},
["물고기를 든 곰"] = {
275128,
},
["비대한 덩어리"] = {
275129,
},
["흡혈귀 이륙"] = {
275130,
},
["날렵한 할리"] = {
275131,
},
["General Trigger 89"] = {
275134,
},
["General Trigger 90"] = {
275136,
},
["P3 Transition Visual"] = {
275138,
275151,
275152,
275153,
},
["플리카 소환"] = {
275139,
275202,
280616,
},
["룬 가죽"] = {
275140,
},
["Armor Visual - Footman - Rank 1"] = {
275141,
},
["Armor Visual - Footman - Rank 2"] = {
275142,
},
["Armor Visual - Footman - Rank 3"] = {
275143,
},
["제이나 컷신"] = {
275145,
275146,
281359,
281361,
},
["얼라이언스 선택"] = {
275150,
285975,
},
["적막한 고요"] = {
275154,
301952,
},
["추출 분사"] = {
275155,
275157,
},
["주조스걸의 부름"] = {
275158,
275161,
275163,
275218,
275348,
275349,
},
["동맥 경화"] = {
275165,
275182,
275189,
275191,
275193,
},
["Ping Jaina"] = {
275167,
},
["뚫어요, 마구 뚫어요! (위로)"] = {
275169,
},
["멈출 수 없는 부패"] = {
275173,
275204,
},
["음파 고함"] = {
275175,
275177,
},
["뚫어요, 마구 뚫어요! (아래로)"] = {
275176,
},
["바위 뱉기"] = {
275178,
},
["보석 뱉기"] = {
275179,
275181,
},
["모래 뱉기"] = {
275183,
},
["말퓨리온의 귀환"] = {
275185,
},
["Ping Night Elf Refugee RP (Bank)"] = {
275187,
},
["Personal Phase"] = {
275195,
275198,
283674,
283694,
284681,
290300,
331052,
},
["거대해진 심장"] = {
275203,
275205,
275209,
},
["Armor Visual - Knight - Rank 1"] = {
275206,
},
["Armor Visual - Knight - Rank 2"] = {
275207,
},
["Armor Visual - Knight - Rank 3"] = {
275208,
},
["Carry Crate"] = {
275211,
284050,
284903,
},
["이등분 강타"] = {
275212,
},
["공허의 제물"] = {
275213,
},
["흡혈 방벽"] = {
275214,
},
["흡혈 작렬"] = {
275221,
275674,
280340,
},
["요정 숨결"] = {
275222,
280620,
280621,
280622,
},
["Cosmetic - SitHigh and Drink Breakable (Tankard)"] = {
275224,
},
["Armor Visual - Rifleman - Rank 1"] = {
275225,
},
["Armor Visual - Rifleman - Rank 2"] = {
275226,
},
["Armor Visual - Rifleman - Rank 3"] = {
275227,
},
["Cosmetic - Eel Submerged"] = {
275229,
},
["주민 해방"] = {
275237,
},
["속박 해제 중"] = {
275240,
303515,
428913,
428974,
428977,
428979,
1266024,
},
["가시덤불 우리"] = {
275241,
},
["Countdown to Despawn"] = {
275247,
},
["Fire Visual Yaungol 1"] = {
275249,
},
["Summon Void Elf - Rogue"] = {
275250,
},
["Summon Void Elf - Hunter"] = {
275251,
},
["Summon Void Elf - Priest"] = {
275252,
},
["Death Visual"] = {
275253,
275380,
},
["아제라이트 내려놓기"] = {
275257,
},
["Armor Visual - Priest - Rank 1"] = {
275259,
},
["Armor Visual - Priest - Rank 2"] = {
275260,
},
["Armor Visual - Priest - Rank 3"] = {
275261,
},
["추진체"] = {
275264,
},
["공허로 던지기"] = {
275265,
},
["플라이 피싱"] = {
275266,
},
["Fire Visual Yaungol 2"] = {
275267,
},
["Shadow Visual Mogu 1"] = {
275268,
},
["사라지는 중"] = {
275271,
279492,
312518,
312520,
1266147,
},
["Spore Credit"] = {
275272,
},
["Bunny - Void"] = {
275273,
},
["Ride Void Portal  Bunny"] = {
275274,
},
["Seat 1 Void Bunny"] = {
275275,
},
["아제라이트 수집 중"] = {
275278,
},
["공허의 차원문 열기"] = {
275282,
1228477,
1251202,
1280018,
},
["Cosmetic - Void Hands + UseStanding"] = {
275283,
},
["아탈다자르 도착"] = {
275288,
},
["Carry Treasure Chest (Zandalari, Gold) - Goblin"] = {
275293,
},
["델라린 소환"] = {
275294,
},
["아방궁으로 순간이동"] = {
275299,
},
["갤리윅스 발견"] = {
275303,
},
["Summon Gallywix's Hobgoblin (Wild)"] = {
275304,
},
["Summon Gallywix (Wild)"] = {
275305,
},
["푸는 중..."] = {
275306,
281256,
281257,
},
["스위트의 상자 열기 시도"] = {
275309,
},
["마법학자 엄브릭 소환"] = {
275312,
},
["자연의 바람"] = {
275322,
275323,
408421,
},
["조개 껍질 제거"] = {
275331,
},
["조개 껍질 주기"] = {
275332,
},
["Dummy Interact"] = {
275333,
},
["빛 뿌리기"] = {
275342,
},
["어둠 뿌리기"] = {
275343,
},
["암흑 작렬"] = {
275345,
},
["단단한 거죽"] = {
275350,
275351,
275352,
275354,
},
["공명의 기둥"] = {
275360,
275362,
},
["우레 같은 격분"] = {
275363,
},
["뇌성의 격분"] = {
275365,
},
["아주 작은 부두 가면"] = {
275369,
},
["쏟아지는 재앙"] = {
275372,
275376,
275378,
1261124,
1261125,
},
["정령의 메아리"] = {
275381,
462864,
},
["불씨 정령"] = {
275385,
},
["불똥 정령"] = {
275386,
},
["번개 도관"] = {
275388,
275389,
275391,
275393,
275394,
318065,
415403,
467778,
468226,
},
["Ping Night Elf Refugee RP (Tavern)"] = {
275392,
},
["잠재력 폭발"] = {
275395,
275398,
388827,
1246030,
1246032,
},
["8.0 Raid World Boss Bonus Roll"] = {
275396,
275399,
275400,
275401,
275402,
275403,
275404,
275405,
},
["심연의 오라"] = {
275397,
},
["8.0 Raid World Boss - Bonus Roll Prompt"] = {
275407,
275408,
275409,
275411,
275413,
275414,
275415,
275416,
},
["하급 구울"] = {
275430,
1242998,
1254252,
1255830,
1277098,
1282535,
1294026,
1294029,
1294180,
},
["방패 막기 확률 증가"] = {
275434,
},
["아제라이트 창"] = {
275435,
275447,
},
["Carry Drink Tray"] = {
275437,
275444,
278078,
281012,
},
["타오르는 턱"] = {
275442,
419374,
},
["아주 작은 잠수모"] = {
275446,
},
["화산 포효"] = {
275453,
275455,
275457,
},
["아제라이트 정령 소환"] = {
275454,
},
["걸신들린 망자"] = {
275460,
275461,
},
["부정한 폭탄"] = {
275462,
},
["성스러운 계시"] = {
275463,
275466,
275468,
275469,
387808,
387810,
387812,
},
["살덩이괴물 덫"] = {
275464,
275465,
},
["식인괴물 소환"] = {
275467,
308209,
},
["Arcane Visual"] = {
275470,
275472,
275475,
},
["끝없는 고뇌"] = {
275476,
275485,
326039,
328673,
},
["내면의 빛"] = {
275477,
275481,
275483,
342809,
342813,
344009,
355897,
386553,
386556,
386568,
451894,
1261111,
1261113,
1261159,
1261160,
},
["격발 중"] = {
275479,
},
["트롤 찻집: 잔달라 가면 눈"] = {
275482,
},
["깜짝 놀랐지!"] = {
275486,
318791,
318859,
318873,
320566,
},
["그훈의 부패"] = {
275487,
},
["너울대는 물결"] = {
275488,
275495,
275499,
275502,
376954,
376959,
376991,
376994,
467665,
1312843,
},
["아제라이트 지각 변동"] = {
275491,
275493,
275494,
},
["동력 장치 복구"] = {
275492,
},
["불굴의 정의"] = {
275496,
},
["Cosmetic - Water Splash on Landing Interrupt (Small)"] = {
275508,
},
["정밀한 구슬"] = {
275509,
275514,
275517,
},
["World PvP - New Bounty Horde Sound Only"] = {
275512,
},
["World PvP - New Bounty Alliance Sound Only"] = {
275513,
},
["벡티스 이후"] = {
275515,
275516,
},
["Spawn Bwonsamdi"] = {
275522,
},
["옷장 기능 이상"] = {
275524,
275565,
},
["브원삼디의 존재감"] = {
275525,
},
["나머지 의상"] = {
275530,
},
["Ping Night Elf Refugee RP (Auction House)"] = {
275535,
},
["Summon Gyrocopter Vehicle"] = {
275538,
},
["어둠의 깊이"] = {
275541,
275542,
275544,
},
["통신 채널 조정"] = {
275547,
},
["장비 예비 교육 확인"] = {
275548,
},
["돌고래와 이동"] = {
275550,
},
["General Trigger 3 to Vehicle"] = {
275551,
},
["영혼 호출"] = {
275555,
},
["그훈의 속삭임"] = {
275556,
},
["볼둔 폭파 장면"] = {
275559,
},
["타오르는 아드레날린"] = {
275560,
},
["불타는 거죽"] = {
275561,
275562,
},
["뜀"] = {
275564,
287804,
355450,
437116,
438678,
438680,
},
["손 마비"] = {
275566,
},
["속박의 수정 충격"] = {
275567,
},
["두꺼운 외피"] = {
275573,
},
["Keeshan - Hold  Rifle"] = {
275575,
},
["완전 무장"] = {
275576,
348128,
384124,
},
["Earth Visual 3"] = {
275578,
},
["Fire Visual Ogre 1"] = {
275579,
},
["Void FX"] = {
275580,
275586,
},
["Ping Umbric - Ready To Leave"] = {
275582,
},
["두꺼비 화살"] = {
275585,
},
["공허에 들어가기"] = {
275587,
280944,
},
["바람의 구원호로 순간이동"] = {
275590,
},
["Cosmetic - Ready Rifle Upper (Breakable)"] = {
275595,
},
["\"승천\""] = {
275598,
},
["게비쉬 토글봇 소환"] = {
275599,
},
["Trigger Whale Shark Attack"] = {
275600,
},
["Kill Credit: Kua'fon"] = {
275601,
},
["신실한 기도"] = {
275602,
391209,
},
["Deadliest Cache: Desummon Sinker"] = {
275603,
281336,
},
["순수한 공포"] = {
275607,
390919,
},
["풀 뜯기"] = {
275610,
},
["아제라이트 연기"] = {
275613,
275614,
275616,
},
["거품 날리기"] = {
275615,
},
["Troll Forest Cafe: Lightning & Thunder"] = {
275618,
},
["Deadliest Cache: Summon Finale"] = {
275622,
},
["나즈자타 혈독사"] = {
275623,
},
["거즈버트 복귀 장면"] = {
275625,
},
["제단의 숨결"] = {
275630,
275633,
275640,
275646,
275660,
275661,
275662,
275666,
},
["파쇄의 강타"] = {
275632,
275670,
275672,
275689,
387951,
387952,
387953,
387954,
387996,
},
["_JKL - Scaling Test"] = {
275635,
},
["발바닥 소각꾼"] = {
275636,
275638,
275639,
275644,
275650,
275653,
},
["나뭇잎 날리기"] = {
275641,
},
["화염구 날리기"] = {
275649,
},
["Cosmetic - Stand and Drink Breakable (Tankard)"] = {
275652,
},
["얼음덩이 던지기"] = {
275665,
},
["우렁찬 포효"] = {
275671,
},
["냉기 배출"] = {
275675,
304213,
371979,
},
["Lever Test"] = {
275676,
},
["아제라이트 지옥불"] = {
275678,
},
["도난당한 궤짝"] = {
275679,
},
["암석 격파"] = {
275680,
},
["굴레를 벗어난 격노"] = {
275681,
},
["정복 수여"] = {
275682,
},
["Ping Night Elf Refugee RP (Landscaper Ed)"] = {
275683,
},
["염소 발차기"] = {
275688,
},
["광기의 꿈"] = {
275690,
275717,
275718,
},
["광포심장 비행 경로 소환"] = {
275691,
278168,
},
["플린 페어윈드 소환"] = {
275695,
283812,
283813,
430243,
430244,
},
["뒤집힌 생각"] = {
275700,
},
["호박 키우기"] = {
275711,
275714,
275715,
},
["순간이동기 활성화"] = {
275721,
310196,
},
["저주받은 자의 속삭임"] = {
275722,
275725,
275726,
},
["Play Scene: Arrival at Daelin's Gate"] = {
275723,
275728,
},
["Deadliest Cache: Desummon Finale"] = {
275730,
},
["로켓병 NX-01 고공 도약기"] = {
275731,
},
["호박 잡기"] = {
275732,
},
["Cosmetic - House Smoke"] = {
275734,
},
["Facing Channel"] = {
275736,
},
["광포심장 소환"] = {
275741,
},
["맹독 분사"] = {
275743,
276219,
396367,
434133,
434135,
434137,
461630,
474069,
474072,
1288228,
1288231,
1288236,
1299902,
1300044,
1300107,
1300147,
},
["낫"] = {
275746,
296436,
327953,
343616,
343617,
343619,
343620,
343621,
},
["마비 송곳니"] = {
275748,
377908,
378768,
},
["인그리드의 퀘스트 완료 확인하기"] = {
275751,
},
["Test Dummy Aura - BJI"] = {
275754,
},
["휴대용 노출 광학기"] = {
275755,
},
["Rocket Boots: Smoke & Ground Effect"] = {
275763,
},
["입사귀 집중 포화"] = {
275767,
},
["잎사귀 집중 포화"] = {
275768,
338490,
338508,
441513,
441515,
},
["땅거미 무리"] = {
275772,
},
["따끔한 가시나무"] = {
275776,
},
["Sethrak Missiles (Spiral Vortex - FINAL EXPLOSION)"] = {
275780,
},
["큰 폭탄"] = {
275786,
275799,
275800,
275803,
275805,
},
["Ping Night Elf Refugee RP (Farmer Wollerton)"] = {
275787,
},
["Boon of Gonk: Hearbeat Ping"] = {
275788,
},
["크라그와 모조"] = {
275790,
},
["크라그와 모조 취소"] = {
275791,
},
["불꽃 일격"] = {
275793,
},
["용암 오라"] = {
275797,
275798,
345521,
345522,
},
["순간이동: 프라우드무어 요새"] = {
275801,
},
["강화의 외침"] = {
275826,
},
["로켓병 NX-02 고공 도약기"] = {
275827,
},
["Cosmetic - Smoking Feet"] = {
275830,
},
["Mortar Protection Aura"] = {
275831,
275856,
},
["Ping Questgivers"] = {
275833,
},
["따가운 독 칠하기"] = {
275835,
},
["코발트 테러닥스"] = {
275837,
},
["사로잡힌 늪추적자"] = {
275838,
},
["타락 측정기"] = {
275839,
},
["볼두나이 모래박박이"] = {
275840,
},
["원정대 혈공포거미"] = {
275841,
},
["Cosmetic - SitHigh and Cheer/Applaud/Shout Breakable"] = {
275842,
},
["성난 파도의 충격"] = {
275843,
},
["Cosmetic - SitHigh and Cheer/Applaud/Shout Effect"] = {
275845,
},
["Summon Spirit Vehicle"] = {
275851,
},
["아르고로크 박격포"] = {
275852,
275870,
},
["파쿠의 바람"] = {
275857,
286408,
},
["거무스름한 웨이크레스트 그리핀"] = {
275859,
},
["강화 장갑"] = {
275860,
275864,
275867,
330526,
357295,
1220894,
},
["스톰송 해안감시자"] = {
275866,
},
["프라우드무어 바다 정찰병"] = {
275868,
},
["Energy Bar Cosmetics"] = {
275872,
},
["로켓 장화: 코다의 로켓"] = {
275875,
},
["알 수 없는 장치"] = {
275876,
},
["Zandalari Mask 01"] = {
275878,
},
["Sit + Hold Sign"] = {
275879,
},
["거대 직선포"] = {
275884,
275885,
},
["Ping Flynn, Reached Chest"] = {
275890,
},
["결투 항복"] = {
275891,
},
["일촉즉발"] = {
275892,
275893,
275894,
325959,
325961,
},
["킴불의 분쇄"] = {
275895,
},
["그림자 속 칼날"] = {
275896,
279752,
279754,
},
["불꽃 가죽"] = {
275900,
},
["거대한 자의 체력"] = {
275901,
},
["사이먼과 대면"] = {
275902,
},
["돼지 주둥이"] = {
275903,
},
["시체 발견"] = {
275904,
},
["뒤틀린 발톱"] = {
275906,
275908,
275909,
},
["Ping Flynn, Take Chest"] = {
275910,
},
["터보 송로버섯"] = {
275911,
},
["Ping Undead Refugee RP"] = {
275912,
},
["재시동 안전장치"] = {
275913,
},
["시초 재개 동력 복원"] = {
275914,
},
["브원삼디의 거래"] = {
275915,
275916,
284245,
288186,
289422,
289424,
289918,
},
["메아리치는 울부짖음"] = {
275917,
275918,
403319,
410247,
},
["Door Click Prevention"] = {
275920,
},
["얼음 분사"] = {
275923,
},
["암흑사도의 은총"] = {
275924,
275926,
},
["톱니 소용돌이"] = {
275927,
275993,
},
["참혹한 부패"] = {
275929,
275930,
275931,
},
["끓어오르는 힘"] = {
275934,
275935,
275936,
},
["들끓는 담즙"] = {
275940,
},
["모집"] = {
275953,
276694,
351895,
351905,
},
["약탈의 항구에서 기함으로"] = {
275954,
},
["약탈의 항구에서 함선으로"] = {
275955,
},
["기함에서 약탈의 항구로"] = {
275956,
},
["함선에서 약탈의 항구로"] = {
275957,
},
["함선에서 기함으로"] = {
275958,
},
["기함에서 함선으로"] = {
275959,
},
["뼈 뱉기"] = {
275960,
},
["Spawn Scaling"] = {
275961,
},
["흙침 뱉기"] = {
275962,
},
["Armor Visual - Raider - Rank 1"] = {
275963,
},
["Armor Visual - Raider - Rank 2"] = {
275964,
},
["Armor Visual - Raider - Rank 3"] = {
275965,
},
["연기 나는 트림"] = {
275967,
},
["증기 흔적"] = {
275971,
},
["안개의 정점"] = {
275975,
276025,
280386,
388682,
},
["죽은 멀록 소환"] = {
275977,
},
["맹독 연기"] = {
275982,
275985,
},
["Auto-Complete"] = {
275988,
278037,
283830,
},
["점화 배출"] = {
275990,
},
["솟구치는 촉매"] = {
275992,
275994,
275999,
},
["황혼 회오리"] = {
275997,
},
["Nature Visual 3 - Grow Flowers Nearby"] = {
276001,
},
["Nature Visual 3 - Target"] = {
276002,
},
["심연의 번개"] = {
276003,
},
["Nature Visual 4 - Flower Footsteps"] = {
276004,
},
["Nature Visual 5 - Petals"] = {
276005,
},
["피부 벗기기"] = {
276007,
276027,
},
["증기 간헐천"] = {
276008,
276011,
276015,
276019,
},
["파괴의 연발 사격"] = {
276010,
276016,
276017,
276035,
},
["Minion of Zul Autoattack Override"] = {
276013,
},
["오징어 탄환"] = {
276018,
},
["무쇠 턱"] = {
276021,
276026,
410973,
410978,
410980,
410981,
},
["보라색 송로버섯"] = {
276024,
},
["줄의 수하 자동 공격 덮어쓰기"] = {
276032,
},
["Templar's Verdict - DO NOT USE"] = {
276033,
},
["거칠게 휘두르기"] = {
276036,
283900,
283901,
395841,
395842,
1315567,
1315568,
},
["뼛조각 분출"] = {
276037,
276038,
},
["맛있는 송로버섯"] = {
276041,
},
["너울파괴자 소환"] = {
276045,
},
["흔들어 깨우기"] = {
276046,
276053,
276055,
},
["맹독 뿌리기"] = {
276048,
276054,
276159,
},
["신성폭풍"] = {
276050,
276060,
},
["돌고래의 징표"] = {
276058,
},
["문양: 돌고래"] = {
276059,
},
["트롤 해골"] = {
276066,
276089,
},
["Nature Visual 6 - Nature Missiles"] = {
276069,
},
["Nature Visual 6 - Target"] = {
276070,
},
["입안의 해골"] = {
276071,
},
["독 바른 철사"] = {
276072,
276076,
276083,
},
["트롤 해골 소환"] = {
276074,
},
["어린 테러닥스 소환"] = {
276078,
},
["섬뜩한 죽음"] = {
276079,
},
["굴착 중"] = {
276081,
276082,
},
["Arcane Visual - Moonkin"] = {
276085,
276086,
276101,
},
["파도돌고래의 징표"] = {
276087,
},
["문양: 파도돌고래"] = {
276088,
},
["룬 탐지 돌"] = {
276090,
276168,
276169,
276170,
281396,
281398,
},
["핏빛 기척"] = {
276093,
276094,
},
["혼돈의 함정"] = {
276095,
276097,
},
["단검 가르기"] = {
276099,
},
["Will of the Corruptor Cosmetic"] = {
276115,
},
["잔달라의 진정한 지도자"] = {
276119,
},
["겸손한 비행자의 징표"] = {
276120,
},
["문양: 겸손한 비행자"] = {
276121,
281323,
},
["돌풍 A"] = {
276124,
},
["돌풍 2"] = {
276125,
},
["돌풍 3"] = {
276126,
},
["돌풍 4"] = {
276127,
},
["돌풍 5"] = {
276128,
},
["돌풍 6"] = {
276129,
},
["돌풍 7"] = {
276130,
},
["돌풍 8"] = {
276131,
},
["숨막히는 돌풍"] = {
276132,
},
["Ping Taelia for Ride"] = {
276133,
},
["Area Trigger Suppression"] = {
276134,
},
["물결 A"] = {
276136,
},
["물결 2"] = {
276137,
},
["물결 3"] = {
276138,
},
["물결 4"] = {
276139,
},
["물결 5"] = {
276140,
},
["물결 6"] = {
276141,
},
["물결 7"] = {
276142,
},
["물결 8"] = {
276143,
},
["Rejuvenating Tides (KILL THIS DNT)"] = {
276145,
},
["여명의 태양"] = {
276152,
276153,
276154,
},
["울퉁불퉁한 나무껍질"] = {
276155,
276156,
276157,
},
["Goggle Cosmetic"] = {
276158,
},
["Distance Triggers"] = {
276171,
},
["Carrying Rug"] = {
276172,
},
["멀리하기"] = {
276173,
276174,
296988,
296992,
334819,
334820,
},
["해골 가져가기"] = {
276175,
334821,
},
["장비 적용"] = {
276177,
276178,
276179,
276180,
276181,
276182,
276183,
276184,
276185,
276186,
276228,
276230,
285840,
},
["나락 A"] = {
276187,
},
["나락 2"] = {
276188,
},
["나락 3"] = {
276189,
},
["나락 4"] = {
276190,
},
["나락 5"] = {
276191,
},
["나락 6"] = {
276192,
},
["나락 7"] = {
276193,
},
["나락 8"] = {
276194,
},
["심연의 나락"] = {
276196,
276199,
},
["아이스크림 권하기"] = {
276201,
},
["양배추 던지기"] = {
276203,
277335,
331465,
331472,
429919,
},
["봉쇄 A"] = {
276204,
},
["봉쇄 2"] = {
276205,
},
["봉쇄 3"] = {
276206,
},
["봉쇄 4"] = {
276207,
},
["봉쇄 5"] = {
276208,
},
["봉쇄 6"] = {
276209,
},
["봉쇄 7"] = {
276210,
},
["봉쇄 8"] = {
276211,
},
["붐바 소환"] = {
276212,
},
["날쌘날개 타기"] = {
276220,
276221,
276700,
276761,
276906,
276909,
277173,
277175,
278321,
280789,
280790,
280791,
280792,
},
["Ride Swiftwing (DNT)"] = {
276222,
281079,
},
["물의 은혜"] = {
276226,
},
["초소형 미사일"] = {
276229,
276231,
276234,
1214800,
},
["호드 배"] = {
276232,
},
["켈시 보이지 않음"] = {
276235,
},
["키샨 보이지 않음"] = {
276236,
},
["강조개 조갯살"] = {
276237,
},
["켈시 보이지 않음 취소"] = {
276238,
},
["키샨 보이지 않음 취소"] = {
276239,
},
["노 젓기(오른쪽, 언데드 남성)"] = {
276241,
},
["노 젓기(왼쪽, 언데드 남성)"] = {
276242,
},
["Event"] = {
276251,
281395,
298250,
},
["TESTING"] = {
276253,
},
["Cannon Shot - Aura"] = {
276254,
},
["폭풍우 가죽 주머니"] = {
276256,
},
["다리 잡아당기기"] = {
276257,
317509,
},
["오징어 촉수 광선"] = {
276261,
},
["회복의 물약"] = {
276263,
},
["오징어 철썩"] = {
276264,
},
["신속함"] = {
276265,
},
["영혼의 신속함"] = {
276266,
},
["Squid Pull Complete"] = {
276267,
},
["융기의 강타"] = {
276268,
312884,
},
["Death Cosmetic"] = {
276274,
},
["Search offices credit"] = {
276275,
},
["기생 방출"] = {
276276,
},
["Ping Flynn, Show Contract"] = {
276279,
276295,
276296,
},
["날카로운 싹쓸바람"] = {
276282,
276286,
},
["소용돌이 격돌"] = {
276292,
},
["계약서 읽기"] = {
276293,
276298,
},
["오징어 떼주기"] = {
276300,
},
["한 푼의 가치"] = {
276303,
276304,
},
["계약서 자세히 읽기"] = {
276305,
},
["계약서 훑어보기"] = {
276306,
},
["강조된 부분 읽기"] = {
276307,
},
["Ping Flynn, 03 Accepted"] = {
276310,
},
["Teleport to Jaina (Self)"] = {
276311,
294917,
},
["Carry Treasure Chest (TreasureChest01HD)"] = {
276320,
},
["켈시의 도약 장화"] = {
276421,
},
["위조 문서 놓기"] = {
276423,
},
["포식의 갈망"] = {
276424,
401443,
},
["Ping Nightborne"] = {
276430,
},
["부패하는 육신"] = {
276432,
276434,
319831,
319998,
1261396,
},
["Despawn Loh"] = {
276437,
},
["심연의 잔류물"] = {
276440,
},
["켈시의 물디딤 장화"] = {
276442,
},
["8.0 Islands - Questgiver - Royston - Volatile Cure-all"] = {
276443,
},
["8.0 Islands - Questgiver - Royston - Key"] = {
276444,
},
["8.0 Islands - Questgiver - Royston - Pickaxe"] = {
276445,
},
["8.0 Islands - Questgiver - Royston - Knife"] = {
276446,
},
["8.0 Islands - Questgiver - Royston - Runestone"] = {
276447,
},
["8.0 Islands - Questgiver - Royston - Shovel"] = {
276448,
},
["8.0 Islands - Questgiver - Royston - Torch"] = {
276449,
},
["8.0 Islands - Questgiver - Aerin - Volatile Cure-all"] = {
276450,
},
["8.0 Islands - Questgiver - Aerin - Generic Aid"] = {
276451,
},
["8.0 Islands - Questgiver - Aerin - Key"] = {
276452,
},
["8.0 Islands - Questgiver - Aerin - Pickaxe"] = {
276453,
},
["8.0 Islands - Questgiver - Aerin - Knife"] = {
276454,
},
["8.0 Islands - Questgiver - Aerin - Runestone"] = {
276455,
},
["8.0 Islands - Questgiver - Aerin - Shovel"] = {
276456,
},
["8.0 Islands - Questgiver - Aerin - Torch"] = {
276457,
},
["8.0 Islands - Questgiver - Arwan - Volatile Cure-all"] = {
276458,
},
["8.0 Islands - Questgiver - Arwan - Generic Aid"] = {
276459,
},
["8.0 Islands - Questgiver - Arwan - Key"] = {
276460,
},
["8.0 Islands - Questgiver - Arwan - Pickaxe"] = {
276461,
},
["8.0 Islands - Questgiver - Arwan - Knife"] = {
276462,
},
["8.0 Islands - Questgiver - Arwan - Runestone"] = {
276463,
},
["8.0 Islands - Questgiver - Arwan - Shovel"] = {
276464,
},
["8.0 Islands - Questgiver - Arwan - Torch"] = {
276465,
},
["8.0 Islands - Questgiver - Brunold - Volatile Cure-all"] = {
276466,
},
["8.0 Islands - Questgiver - Brunold - Generic Aid"] = {
276467,
},
["8.0 Islands - Questgiver - Brunold - Key"] = {
276468,
},
["8.0 Islands - Questgiver - Brunold - Pickaxe"] = {
276469,
},
["8.0 Islands - Questgiver - Brunold - Knife"] = {
276470,
},
["8.0 Islands - Questgiver - Brunold - Runestone"] = {
276471,
},
["8.0 Islands - Questgiver - Brunold - Shovel"] = {
276472,
},
["8.0 Islands - Questgiver - Brunold - Torch"] = {
276473,
},
["8.0 Islands - Questgiver - Burgle - Volatile Cure-all"] = {
276474,
},
["8.0 Islands - Questgiver - Burgle - Generic Aid"] = {
276475,
},
["8.0 Islands - Questgiver - Burgle - Key"] = {
276476,
},
["8.0 Islands - Questgiver - Burgle - Pickaxe"] = {
276477,
},
["8.0 Islands - Questgiver - Burgle - Knife"] = {
276478,
},
["8.0 Islands - Questgiver - Burgle - Runestone"] = {
276479,
},
["8.0 Islands - Questgiver - Burgle - Shovel"] = {
276480,
},
["8.0 Islands - Questgiver - Burgle - Torch"] = {
276481,
},
["8.0 Islands - Questgiver - Deshi - Volatile Cure-all"] = {
276482,
},
["8.0 Islands - Questgiver - Deshi - Generic Aid"] = {
276483,
},
["8.0 Islands - Questgiver - Deshi - Key"] = {
276484,
},
["8.0 Islands - Questgiver - Deshi - Pickaxe"] = {
276485,
},
["8.0 Islands - Questgiver - Deshi - Knife"] = {
276486,
},
["8.0 Islands - Questgiver - Deshi - Runestone"] = {
276487,
},
["8.0 Islands - Questgiver - Deshi - Shovel"] = {
276488,
},
["8.0 Islands - Questgiver - Deshi - Torch"] = {
276489,
},
["8.0 Islands - Questgiver - Flickerwick - Volatile Cure-all"] = {
276490,
},
["8.0 Islands - Questgiver - Flickerwick - Generic Aid"] = {
276491,
},
["8.0 Islands - Questgiver - Flickerwick - Key"] = {
276492,
},
["8.0 Islands - Questgiver - Flickerwick - Pickaxe"] = {
276493,
},
["8.0 Islands - Questgiver - Flickerwick - Knife"] = {
276494,
},
["8.0 Islands - Questgiver - Flickerwick - Runestone"] = {
276495,
},
["8.0 Islands - Questgiver - Flickerwick - Shovel"] = {
276496,
},
["8.0 Islands - Questgiver - Flickerwick - Torch"] = {
276497,
},
["8.0 Islands - Questgiver - Frankie - Volatile Cure-all"] = {
276498,
},
["8.0 Islands - Questgiver - Frankie - Generic Aid"] = {
276499,
},
["8.0 Islands - Questgiver - Frankie - Key"] = {
276500,
},
["8.0 Islands - Questgiver - Frankie - Pickaxe"] = {
276501,
},
["8.0 Islands - Questgiver - Frankie - Knife"] = {
276502,
},
["8.0 Islands - Questgiver - Frankie - Runestone"] = {
276503,
},
["8.0 Islands - Questgiver - Frankie - Shovel"] = {
276504,
},
["8.0 Islands - Questgiver - Frankie - Torch"] = {
276505,
},
["8.0 Islands - Questgiver - Gimzy - Volatile Cure-all"] = {
276506,
},
["8.0 Islands - Questgiver - Gimzy - Generic Aid"] = {
276507,
},
["8.0 Islands - Questgiver - Gimzy - Key"] = {
276508,
},
["8.0 Islands - Questgiver - Gimzy - Pickaxe"] = {
276509,
},
["8.0 Islands - Questgiver - Gimzy - Knife"] = {
276510,
},
["8.0 Islands - Questgiver - Gimzy - Runestone"] = {
276511,
},
["8.0 Islands - Questgiver - Gimzy - Shovel"] = {
276512,
},
["8.0 Islands - Questgiver - Gimzy - Torch"] = {
276513,
},
["8.0 Islands - Questgiver - Gregg - Volatile Cure-all"] = {
276514,
},
["8.0 Islands - Questgiver - Gregg - Generic Aid"] = {
276515,
},
["8.0 Islands - Questgiver - Gregg - Key"] = {
276516,
},
["8.0 Islands - Questgiver - Gregg - Pickaxe"] = {
276517,
},
["8.0 Islands - Questgiver - Gregg - Knife"] = {
276518,
},
["8.0 Islands - Questgiver - Gregg - Runestone"] = {
276519,
},
["8.0 Islands - Questgiver - Gregg - Shovel"] = {
276520,
},
["8.0 Islands - Questgiver - Gregg - Torch"] = {
276521,
},
["Pre-Bridge Visual"] = {
276522,
},
["8.0 Islands - Questgiver - Grubby - Volatile Cure-all"] = {
276523,
},
["8.0 Islands - Questgiver - Grubby - Generic Aid"] = {
276524,
},
["8.0 Islands - Questgiver - Grubby - Key"] = {
276525,
},
["8.0 Islands - Questgiver - Grubby - Pickaxe"] = {
276526,
},
["8.0 Islands - Questgiver - Grubby - Knife"] = {
276527,
},
["8.0 Islands - Questgiver - Grubby - Runestone"] = {
276528,
},
["8.0 Islands - Questgiver - Grubby - Shovel"] = {
276529,
},
["8.0 Islands - Questgiver - Grubby - Torch"] = {
276530,
},
["8.0 Islands - Questgiver - Karyn - Volatile Cure-all"] = {
276531,
},
["8.0 Islands - Questgiver - Karyn - Generic Aid"] = {
276532,
},
["8.0 Islands - Questgiver - Karyn - Key"] = {
276533,
},
["8.0 Islands - Questgiver - Karyn - Pickaxe"] = {
276534,
},
["8.0 Islands - Questgiver - Karyn - Knife"] = {
276535,
},
["8.0 Islands - Questgiver - Karyn - Runestone"] = {
276536,
},
["8.0 Islands - Questgiver - Karyn - Shovel"] = {
276537,
},
["8.0 Islands - Questgiver - Karyn - Torch"] = {
276538,
},
["8.0 Islands - Questgiver - Longpaws - Volatile Cure-all"] = {
276541,
},
["8.0 Islands - Questgiver - Longpaws - Generic Aid"] = {
276542,
},
["8.0 Islands - Questgiver - Longpaws - Key"] = {
276543,
},
["8.0 Islands - Questgiver - Longpaws - Pickaxe"] = {
276544,
},
["8.0 Islands - Questgiver - Longpaws - Knife"] = {
276545,
},
["8.0 Islands - Questgiver - Longpaws - Runestone"] = {
276546,
},
["8.0 Islands - Questgiver - Longpaws - Shovel"] = {
276547,
},
["8.0 Islands - Questgiver - Longpaws - Torch"] = {
276548,
},
["8.0 Islands - Questgiver - Manape - Volatile Cure-all"] = {
276549,
},
["8.0 Islands - Questgiver - Manape - Generic Aid"] = {
276550,
},
["8.0 Islands - Questgiver - Manape - Key"] = {
276551,
},
["8.0 Islands - Questgiver - Manape - Pickaxe"] = {
276552,
},
["8.0 Islands - Questgiver - Manape - Knife"] = {
276553,
},
["8.0 Islands - Questgiver - Manape - Runestone"] = {
276554,
},
["8.0 Islands - Questgiver - Manape - Shovel"] = {
276555,
},
["8.0 Islands - Questgiver - Manape - Torch"] = {
276556,
},
["8.0 Islands - Questgiver - Nizhoni - Volatile Cure-all"] = {
276557,
},
["8.0 Islands - Questgiver - Nizhoni - Generic Aid"] = {
276558,
},
["8.0 Islands - Questgiver - Nizhoni - Key"] = {
276559,
},
["8.0 Islands - Questgiver - Nizhoni - Pickaxe"] = {
276560,
},
["8.0 Islands - Questgiver - Nizhoni - Knife"] = {
276561,
},
["8.0 Islands - Questgiver - Nizhoni - Runestone"] = {
276562,
},
["8.0 Islands - Questgiver - Nizhoni - Shovel"] = {
276563,
},
["8.0 Islands - Questgiver - Nizhoni - Torch"] = {
276564,
},
["8.0 Islands - Questgiver - Old Li - Volatile Cure-all"] = {
276565,
},
["8.0 Islands - Questgiver - Old Li - Generic Aid"] = {
276566,
},
["8.0 Islands - Questgiver - Old Li - Key"] = {
276567,
},
["8.0 Islands - Questgiver - Old Li - Pickaxe"] = {
276570,
},
["8.0 Islands - Questgiver - Old Li - Knife"] = {
276571,
},
["8.0 Islands - Questgiver - Old Li - Runestone"] = {
276572,
},
["8.0 Islands - Questgiver - Old Li - Shovel"] = {
276573,
},
["8.0 Islands - Questgiver - Old Li - Torch"] = {
276574,
},
["8.0 Islands - Questgiver - Spooner - Volatile Cure-all"] = {
276575,
},
["8.0 Islands - Questgiver - Spooner - Generic Aid"] = {
276576,
},
["8.0 Islands - Questgiver - Spooner - Key"] = {
276577,
},
["8.0 Islands - Questgiver - Spooner - Pickaxe"] = {
276578,
},
["8.0 Islands - Questgiver - Spooner - Knife"] = {
276579,
},
["8.0 Islands - Questgiver - Spooner - Runestone"] = {
276580,
},
["8.0 Islands - Questgiver - Spooner - Shovel"] = {
276581,
},
["8.0 Islands - Questgiver - Spooner - Torch"] = {
276582,
},
["8.0 Islands - Questgiver - Sylvester - Volatile Cure-all"] = {
276583,
},
["8.0 Islands - Questgiver - Sylvester - Generic Aid"] = {
276584,
},
["8.0 Islands - Questgiver - Sylvester - Key"] = {
276585,
},
["8.0 Islands - Questgiver - Sylvester - Pickaxe"] = {
276586,
},
["8.0 Islands - Questgiver - Sylvester - Knife"] = {
276587,
},
["8.0 Islands - Questgiver - Sylvester - Runestone"] = {
276588,
},
["8.0 Islands - Questgiver - Sylvester - Shovel"] = {
276589,
},
["8.0 Islands - Questgiver - Sylvester - Torch"] = {
276590,
},
["8.0 Islands - Questgiver - Taz'anga - Volatile Cure-all"] = {
276591,
},
["8.0 Islands - Questgiver - Taz'anga - Generic Aid"] = {
276592,
},
["8.0 Islands - Questgiver - Taz'anga - Key"] = {
276593,
},
["8.0 Islands - Questgiver - Taz'anga - Pickaxe"] = {
276594,
},
["8.0 Islands - Questgiver - Taz'anga - Knife"] = {
276595,
},
["8.0 Islands - Questgiver - Taz'anga - Runestone"] = {
276596,
},
["8.0 Islands - Questgiver - Taz'anga - Shovel"] = {
276597,
},
["8.0 Islands - Questgiver - Taz'anga - Torch"] = {
276598,
},
["8.0 Islands - Questgiver - Tinny - Volatile Cure-all"] = {
276599,
},
["8.0 Islands - Questgiver - Tinny - Generic Aid"] = {
276600,
},
["8.0 Islands - Questgiver - Tinny - Key"] = {
276601,
},
["8.0 Islands - Questgiver - Tinny - Pickaxe"] = {
276602,
},
["8.0 Islands - Questgiver - Tinny - Knife"] = {
276603,
},
["8.0 Islands - Questgiver - Tinny - Runestone"] = {
276604,
},
["8.0 Islands - Questgiver - Tinny - Shovel"] = {
276605,
},
["8.0 Islands - Questgiver - Tinny - Torch"] = {
276606,
},
["8.0 Islands - Questgiver - Tweets - Volatile Cure-all"] = {
276607,
},
["8.0 Islands - Questgiver - Tweets - Generic Aid"] = {
276608,
},
["8.0 Islands - Questgiver - Tweets - Key"] = {
276609,
},
["8.0 Islands - Questgiver - Tweets - Pickaxe"] = {
276610,
},
["8.0 Islands - Questgiver - Tweets - Knife"] = {
276611,
},
["8.0 Islands - Questgiver - Tweets - Runestone"] = {
276612,
},
["8.0 Islands - Questgiver - Tweets - Shovel"] = {
276613,
},
["8.0 Islands - Questgiver - Tweets - Torch"] = {
276614,
},
["8.0 Islands - Questgiver - Two-Socks - Volatile Cure-all"] = {
276615,
},
["8.0 Islands - Questgiver - Two-Socks - Generic Aid"] = {
276616,
},
["8.0 Islands - Questgiver - Two-Socks - Key"] = {
276617,
},
["8.0 Islands - Questgiver - Two-Socks - Pickaxe"] = {
276618,
},
["8.0 Islands - Questgiver - Two-Socks - Knife"] = {
276619,
},
["8.0 Islands - Questgiver - Two-Socks - Runestone"] = {
276620,
},
["8.0 Islands - Questgiver - Two-Socks - Shovel"] = {
276621,
},
["8.0 Islands - Questgiver - Two-Socks - Torch"] = {
276622,
},
["8.0 Islands - Questgiver - Valero - Volatile Cure-all"] = {
276623,
},
["8.0 Islands - Questgiver - Valero - Generic Aid"] = {
276624,
},
["8.0 Islands - Questgiver - Valero - Key"] = {
276625,
},
["8.0 Islands - Questgiver - Valero - Pickaxe"] = {
276626,
},
["8.0 Islands - Questgiver - Valero - Knife"] = {
276627,
},
["8.0 Islands - Questgiver - Valero - Runestone"] = {
276628,
},
["8.0 Islands - Questgiver - Valero - Shovel"] = {
276629,
},
["8.0 Islands - Questgiver - Valero - Torch"] = {
276630,
},
["8.0 Islands - Questgiver - Vizio - Volatile Cure-all"] = {
276631,
},
["8.0 Islands - Questgiver - Vizio - Generic Aid"] = {
276632,
},
["8.0 Islands - Questgiver - Vizio - Key"] = {
276633,
},
["8.0 Islands - Questgiver - Vizio - Pickaxe"] = {
276634,
},
["8.0 Islands - Questgiver - Vizio - Knife"] = {
276635,
},
["8.0 Islands - Questgiver - Vizio - Runestone"] = {
276636,
},
["8.0 Islands - Questgiver - Vizio - Shovel"] = {
276637,
},
["8.0 Islands - Questgiver - Vizio - Torch"] = {
276638,
},
["Alliance Intro Convo"] = {
276639,
},
["8.0 Islands - Questgiver - Yuke - Volatile Cure-all"] = {
276640,
},
["8.0 Islands - Questgiver - Yuke - Generic Aid"] = {
276641,
},
["8.0 Islands - Questgiver - Yuke - Key"] = {
276642,
},
["8.0 Islands - Questgiver - Yuke - Pickaxe"] = {
276643,
},
["8.0 Islands - Questgiver - Yuke - Knife"] = {
276644,
},
["8.0 Islands - Questgiver - Yuke - Runestone"] = {
276645,
},
["8.0 Islands - Questgiver - Yuke - Shovel"] = {
276646,
},
["8.0 Islands - Questgiver - Yuke - Torch"] = {
276647,
},
["Test Override"] = {
276649,
},
["Alliance Boss 01 Defeated Convo"] = {
276650,
},
["Alliance Boss 02 Approach Convo"] = {
276651,
},
["Alliance Boss 02 Defeated Convo"] = {
276652,
},
["심연의 잔류물 제거"] = {
276654,
},
["피의 유대"] = {
276655,
276667,
277162,
},
["Alliance Boss 03 Approach Convo"] = {
276656,
},
["스트롬가드 요새 폭격"] = {
276658,
276715,
276718,
},
["피의 귀환"] = {
276659,
},
["Alliance Boss 03 Defeated Convo"] = {
276660,
281342,
281353,
},
["Alliance Boss 04 Approach Convo"] = {
276665,
},
["Alliance Boss 04 Defeated Convo 01"] = {
276666,
},
["폭풍쇄도 보유"] = {
276673,
281450,
281454,
},
["폭풍 수집"] = {
276674,
},
["들러붙은 오징어 폭발"] = {
276678,
},
["은신 무효화"] = {
276679,
},
["8.0 Missions - Troop Unlock - Destroy item Creator - Alliance"] = {
276681,
},
["8.0 Missions - Troop Unlock - Destroy item Creator - Horde"] = {
276682,
},
["볼진의 피 묻은 글레이브"] = {
276686,
},
["낙엽의 안식처 시민 정화"] = {
276687,
},
["공허의 균열 생성"] = {
276689,
},
["무릎 꿇기 및 물의 치유"] = {
276690,
},
["소름끼치는 포효"] = {
276691,
},
["흐릿한 기억 속"] = {
276693,
},
["파쿠의 웃음"] = {
276703,
},
["Ping Dark Iron"] = {
276708,
},
["Checkpoint"] = {
276709,
328615,
377625,
377626,
},
["축하"] = {
276711,
423788,
423790,
1266755,
},
["Cosmetic - Alpha State 15% With Stealth"] = {
276713,
279802,
},
["Swiftwing - Exit Vehicle"] = {
276714,
},
["No Phase"] = {
276723,
},
["Horde Intro Convo"] = {
276730,
},
["Horde Boss 01 Approach Convo"] = {
276731,
},
["Horde Boss 01 Defeated Convo"] = {
276732,
},
["Horde Boss 02 Approach Convo"] = {
276733,
},
["Horde Boss 02 Defeated Convo"] = {
276734,
},
["Horde Boss 03 Approach Convo"] = {
276736,
},
["Horde Boss 03 Defeated Convo"] = {
276737,
},
["Horde Boss 04 Approach Convo"] = {
276738,
},
["Horde Boss 04 Defeated Convo"] = {
276739,
},
["대해로 순간이동"] = {
276740,
277510,
},
["날쌘날개 소환"] = {
276752,
277452,
278338,
279726,
},
["Ping Self - 1. Intro"] = {
276753,
},
["원숭이에게 휘두르기"] = {
276757,
276758,
},
["용암 폭풍"] = {
276762,
276763,
276765,
376768,
376774,
408492,
408493,
408494,
408495,
408562,
408581,
408583,
408585,
420782,
420788,
420789,
421754,
421757,
421759,
422606,
422608,
},
["흡수한 공허"] = {
276768,
472765,
1228003,
1322634,
1322635,
},
["대화하기"] = {
276770,
},
["Merciless Launch to Player"] = {
276778,
},
["폴스타트 소환"] = {
276782,
},
["해적 전투원 소환"] = {
276786,
},
["방사하는 전기"] = {
276791,
276794,
276795,
276825,
276829,
276833,
276834,
276836,
},
["Summon Gryphon Rider 1"] = {
276792,
},
["떼어내기"] = {
276797,
336795,
393514,
},
["Summon Gryphon Rider 2"] = {
276798,
},
["Summon Gryphon Rider 3"] = {
276800,
},
["Summon Gryphon Rider 4"] = {
276802,
},
["조잡한 부메랑"] = {
276804,
276810,
},
["어둠포자 버섯"] = {
276805,
276814,
},
["튼튼엉겅퀴"] = {
276806,
276813,
},
["조잡한 그물"] = {
276807,
276811,
},
["무거운 바위"] = {
276808,
276812,
},
["조잡한 창"] = {
276809,
276815,
},
["Generic Ping to Self"] = {
276818,
342313,
372251,
372252,
372253,
372255,
1244495,
},
["머리전등 끄기"] = {
276819,
287239,
},
["날쌘날개 능력 - 비어 있음"] = {
276820,
},
["머리전등"] = {
276821,
287238,
},
["목표 지점으로 이동"] = {
276822,
},
["Kill Credit: Tap List"] = {
276823,
},
["POW-R Amp Platform Visual Passive"] = {
276828,
},
["보랄러스로 돌아가기"] = {
276830,
278273,
},
["Ping Lordaeron Scenario RP (Child)"] = {
276832,
},
["노움 은신 낙하산"] = {
276835,
},
["저주받은 자들의 군대"] = {
276837,
317776,
1242294,
},
["비상 낙하산"] = {
276838,
339156,
},
["은도금 무기"] = {
276840,
276846,
276852,
},
["Swiftwing Abilities - Go to Crimson Squall"] = {
276841,
},
["Swiftwing Abilities - Return + Drops"] = {
276842,
},
["Swiftwing Abilities - Bombing Run"] = {
276844,
},
["Alliance World Quest #2 Intro Convo"] = {
276845,
},
["Horde World Quest #2 Intro Convo"] = {
276847,
},
["Alliance World Quest #2 Outro Convo"] = {
276848,
},
["Horde World Quest #2 Outro Convo"] = {
276849,
},
["로보 고블린 방어"] = {
276851,
},
["Ping Genn and Katherine, Suggest Flynn"] = {
276856,
},
["수확 골렘"] = {
276858,
281384,
},
["은과 재의 고서"] = {
276859,
276891,
},
["초강력 폭탄"] = {
276860,
469359,
469361,
1218983,
1218984,
1226627,
},
["몰아치는 망각"] = {
276863,
},
["Alliance World Quest #1 Intro Convo"] = {
276864,
},
["Alliance World Quest #1 Outro Convo"] = {
276865,
},
["Horde World Quest #1 Intro Convo"] = {
276866,
},
["Horde World Quest #1 Outro Convo"] = {
276867,
},
["Alliance World Quest #3 Intro Convo"] = {
276869,
},
["Alliance World Quest #3 Outro Convo"] = {
276870,
},
["Horde World Quest #3 Intro Convo"] = {
276872,
},
["Horde World Quest #3 Outro Convo"] = {
276874,
},
["심문관의 활력"] = {
276880,
277080,
},
["Add 2000 Rep"] = {
276881,
},
["Add 1000 Rep"] = {
276883,
},
["Add 100 Rep"] = {
276885,
},
["Add 200 Rep"] = {
276886,
},
["호박석 화살"] = {
276892,
304376,
313630,
313680,
},
["젤링 소환"] = {
276895,
284460,
},
["젤링이 가까이 있음"] = {
276897,
},
["살아 있는 무기"] = {
276905,
276912,
276922,
},
["수중 상태"] = {
276916,
},
["배에 탑승 중"] = {
276918,
},
["피폐해짐"] = {
276919,
},
["Summon Swiftwing - Extra Action Button"] = {
276920,
},
["장막의 보호막"] = {
276924,
},
["큰 벌레 폭탄"] = {
276928,
},
["폴스타트에게 신호"] = {
276935,
},
["핏빛 폭발"] = {
276936,
276938,
276958,
278848,
278850,
278853,
278857,
278861,
},
["가학성"] = {
276939,
},
["Ride Swiftwing - Player (Reverse Cast)"] = {
276942,
},
["이성 상실"] = {
276943,
292681,
449125,
449204,
},
["포식의 존재"] = {
276944,
},
["수통 만들기"] = {
276947,
},
["할포드 보이지 않음"] = {
276949,
},
["할포드 보이지 않음 취소"] = {
276951,
},
["빈 수통 만들기"] = {
276952,
},
["얼어붙는 공포"] = {
276953,
},
["수통 삭제"] = {
276956,
},
["Cannon Barrage w/ Shot FX"] = {
276960,
},
["피로 사라짐"] = {
276962,
},
["비상 글라이더"] = {
276964,
276967,
},
["솟구치는 자신감"] = {
276969,
},
["신비로운 영약"] = {
276970,
},
["신비로운 가마솥"] = {
276971,
276972,
276975,
276976,
276977,
},
["Ping Self - 2. Before Shandris Leaves"] = {
276978,
},
["해제 의식"] = {
276980,
},
["Chest Exclusion Aura"] = {
276981,
},
["Swiftwing Abilities - Empty (Cancel)"] = {
276982,
},
["Chest Exclusion Aura Cancel"] = {
276987,
},
["명석함"] = {
276989,
},
["Chest Exclusion Aura Cancel and Update"] = {
276990,
},
["왕발차기"] = {
276992,
},
["파열 종기"] = {
276994,
277005,
277007,
277092,
277094,
},
["Indicator Aura"] = {
277002,
},
["극에 치달음"] = {
277013,
},
["밴시의 비명호"] = {
277018,
},
["Swiftwing Abilities - Go To Banshee's Wail"] = {
277019,
},
["Swiftwing Abilities - Escort (Cancel)"] = {
277021,
},
["Boost 2.0 [Priest|Discipline] - On Atonement Heal"] = {
277024,
},
["Water Trail (Cosmetic)"] = {
277028,
},
["Boost 2.0 [All] - Pause Health Regen"] = {
277029,
},
["Cancel Chair Aura"] = {
277033,
},
["피폐함"] = {
277034,
},
["염수 연발 사격"] = {
277042,
},
["부패의 응시"] = {
277047,
454006,
},
["들어오는 검은무쇠 드워프 보기"] = {
277051,
},
["Ping Self - 3. Need Banshee's Wail"] = {
277052,
},
["할포드 웜베인 소환"] = {
277053,
277054,
},
["황천의 바람"] = {
277055,
381585,
},
["파열 종기 소환"] = {
277057,
277071,
},
["Cancel Ping Halford Aura"] = {
277067,
},
["하층부에서 할포드 보이지 않음"] = {
277068,
},
["Speed Trail (Cosmetic)"] = {
277078,
277687,
},
["피범벅 튀기기"] = {
277089,
277090,
277091,
},
["Ping Katherine, RP"] = {
277095,
},
["Cosmetic - Reciting a Spell"] = {
277096,
433541,
},
["끈적이는 발구르기"] = {
277109,
387481,
},
["잉어 물 확인"] = {
277110,
},
["척수 강타"] = {
277114,
},
["Rot Slime Cosmetic"] = {
277117,
},
["살아있는 감염"] = {
277120,
277121,
277128,
277130,
277131,
277132,
277133,
277140,
},
["혐오스러운 정수 바치기"] = {
277122,
},
["차원문: 가시덤불 골짜기"] = {
277125,
},
["차원문: 울부짖는 협만"] = {
277126,
},
["심해 잠수"] = {
277129,
279090,
279891,
},
["내려가는 동작 교체"] = {
277136,
},
["스며나오는 부패"] = {
277147,
277148,
},
["정찰 보고서"] = {
277149,
277151,
277152,
277153,
277154,
277157,
277158,
278587,
278589,
278591,
278607,
278610,
278612,
},
["속삭이는 어둠"] = {
277150,
277165,
436257,
436985,
441345,
443971,
464995,
},
["장식 - 물 타락"] = {
277156,
},
["할포드 소환 취소"] = {
277159,
},
["줄 충성주의자 신호"] = {
277160,
284337,
},
["악취 나는 안개"] = {
277167,
},
["내리고 순간이동"] = {
277168,
277172,
277174,
277184,
},
["Ride Old K'zlotech (Force Cast 05)"] = {
277178,
},
["플린과 탤리아 신호, RP"] = {
277180,
},
["검투사의 계급장"] = {
277181,
277182,
345229,
345230,
},
["검투사의 표장"] = {
277185,
345228,
},
["검투사의 문장"] = {
277187,
345231,
357596,
},
["야생의 망치"] = {
277188,
},
["광채의 회오리"] = {
277195,
430218,
430224,
430226,
},
["고아 신호"] = {
277200,
},
["투명 영약 취소"] = {
277205,
},
["성난굽이 강"] = {
277212,
},
["나이스 씨 포기"] = {
277213,
},
["모험 아이콘 설정"] = {
277217,
277222,
},
["비전냉기 화살"] = {
277218,
},
["Living Infection Death Cosmetic"] = {
277219,
},
["Living Infection Self Damage"] = {
277220,
},
["비전충격"] = {
277221,
},
["생체발광 골칫거리"] = {
277227,
},
["타락의 점령"] = {
277232,
},
["피의 보주 도약 돌진"] = {
277240,
},
["질긴 잠수모"] = {
277241,
279190,
},
["그훈의 공생체"] = {
277242,
277261,
277264,
277566,
},
["Summon Pursuit 2"] = {
277243,
},
["Tell Player to Summon Pursuit"] = {
277244,
},
["타락의 물보라"] = {
277245,
},
["Nazmir Raid Blood Orb Cosmetic Visual"] = {
277246,
},
["재생의 피"] = {
277247,
277564,
},
["아제라이트 금속탄"] = {
277251,
277252,
280610,
280611,
288142,
288143,
},
["파이크 및 탤리아 소환"] = {
277256,
277257,
277263,
},
["폭발 1"] = {
277258,
},
["폭발 2"] = {
277262,
},
["폭발 3"] = {
277265,
},
["폭발 4"] = {
277267,
},
["피폐함 제거"] = {
277268,
},
["2장"] = {
277270,
},
["암흑의 파괴"] = {
277274,
277275,
317545,
317546,
},
["자연의 파괴"] = {
277276,
277277,
},
["태양의 파괴"] = {
277278,
277279,
},
["비전의 파괴"] = {
277280,
277281,
},
["정원용 낫에 기대기"] = {
277283,
},
["녹슨 칼"] = {
277301,
},
["튀어오르는 망치"] = {
277305,
},
["피의 주문 화살"] = {
277308,
},
["지면 파쇄자"] = {
277310,
277311,
289585,
289586,
},
["Ping Undead Refugee RP (Bank)"] = {
277313,
},
["Blocker: Do Not Spawn Additional Deckhands For Me Yet"] = {
277314,
},
["Spawn Deckhand For Me"] = {
277316,
},
["Give Blocker Aura to Tap List"] = {
277330,
277928,
},
["노란색 반짝임"] = {
277331,
},
["Ping Undead Refugee RP (Auction House)"] = {
277333,
},
["죽음 장식"] = {
277337,
},
["선원에게 쫓김"] = {
277341,
},
["안도"] = {
277343,
},
["아제라이트 소폭발"] = {
277344,
},
["Ping Undead Refugee RP (Cleft of Shadows)"] = {
277346,
},
["맹독 소용돌이"] = {
277347,
},
["책 살펴보기"] = {
277348,
},
["Ping Undead Refugee RP (Valley of Spirits)"] = {
277349,
},
["오물 소환"] = {
277360,
},
["비전폭풍 숨결"] = {
277361,
},
["개인용 닻"] = {
277362,
277406,
277425,
},
["강화된 속박"] = {
277365,
},
["Trap Triggered"] = {
277367,
319446,
354273,
},
["먼지 끌기"] = {
277372,
},
["Ride Trap - Demon Creator (Reverse Cast)"] = {
277374,
},
["빨판 주먹"] = {
277375,
},
["Trap - Ride"] = {
277377,
},
["Quest Cleared"] = {
277378,
277379,
277381,
277382,
},
["아제라이트 폭탄"] = {
277387,
277390,
277686,
277946,
281161,
},
["게야라 소환"] = {
277388,
277389,
},
["주문 충돌"] = {
277391,
},
["어둠의 결합 화살"] = {
277392,
},
["추적 돌진"] = {
277397,
277403,
277404,
277405,
},
["Summon Pursuit 1"] = {
277398,
},
["아제라이트 투사체 흡수"] = {
277401,
277408,
277410,
277411,
278690,
278701,
278740,
278741,
278745,
278749,
278750,
278762,
278763,
280430,
280451,
287807,
},
["관통하는 아제라이트 가시"] = {
277414,
277417,
},
["젠바로의 쪽지"] = {
277416,
},
["Ping Wartime Cities RP (Father/Son)"] = {
277420,
},
["Trapped! (Cancel)"] = {
277421,
},
["독한 럼주 연발 공격"] = {
277422,
277423,
277426,
},
["사냥꾼의 독소"] = {
277424,
277431,
},
["안전 강화"] = {
277439,
},
["아제라이트 사격"] = {
277441,
299723,
},
["고라크 툴의 그림자"] = {
277443,
},
["Summon Bunny Trap"] = {
277444,
},
["추가 시간!"] = {
277451,
1213139,
1213656,
},
["현상금 대상 소환"] = {
277453,
277456,
},
["바알"] = {
277461,
278060,
278061,
},
["영웅의 파멸"] = {
277463,
},
["미풍 생성"] = {
277467,
},
["세부 통제"] = {
277472,
},
["고기 강타"] = {
277475,
277477,
},
["난타의 도약"] = {
277478,
277487,
1239651,
1239652,
},
["가속 룬"] = {
277484,
277485,
},
["불안정한 성장"] = {
277488,
277492,
277493,
277494,
277503,
277555,
},
["Credit - Speak to Ulfar"] = {
277489,
},
["Credit - Ulfar Defended"] = {
277490,
},
["마비의 일격"] = {
277491,
353100,
413538,
416809,
},
["Ping Self - 4. Rescue Trapped Player"] = {
277502,
},
["Summon Falstad (Rescue)"] = {
277504,
},
["Final Scene"] = {
277512,
},
["기습 강타"] = {
277515,
},
["웨이크레스트의 유산"] = {
277522,
},
["날개 만지는 중"] = {
277531,
},
["빅고스의 분노"] = {
277537,
},
["8.0 Raid - Uldir - Push Loot - Boss 02"] = {
277539,
},
["Conversation - Hammer Throw"] = {
277543,
},
["도화선 불붙이기!"] = {
277544,
277549,
277550,
277552,
289587,
289588,
289591,
289592,
},
["복장: 파도현자의 예복"] = {
277554,
311272,
},
["Large Add Warp In Cosmetic"] = {
277557,
},
["연금술 탈진"] = {
277558,
},
["Boss Warp In Cosmetic"] = {
277559,
},
["Ping Brother Pike to move"] = {
277561,
},
["상륙정"] = {
277563,
},
["Cosmetic - Stun Permanent (Freeze Anim - other, Do Not Face)"] = {
277565,
},
["브리쿨 남성용 방패"] = {
277570,
449827,
},
["하우리의 칠리"] = {
277572,
},
["잔인한 연발 공격"] = {
277577,
277579,
},
["정신 융합"] = {
277582,
},
["불타는 칠리"] = {
277583,
},
["핏빛 분출"] = {
277589,
277590,
},
["룬석 획득"] = {
277609,
},
["Water Wall (Caster Only)"] = {
277612,
},
["침략"] = {
277614,
279483,
},
["그래플해머 작렬"] = {
277617,
},
["Kill Credit: Defend Spies"] = {
277619,
277620,
},
["문답무용"] = {
277622,
277627,
277629,
277707,
277709,
},
["Ping Brother Pike 09/10 Quest Accept RP"] = {
277624,
},
["나무 태우기"] = {
277628,
},
["피의 주문 회오리"] = {
277633,
},
["코브라의 이빨"] = {
277634,
277635,
277916,
},
["충격 대비"] = {
277636,
278122,
278124,
386029,
386030,
460020,
1281377,
},
["무한한 분노"] = {
277638,
278130,
278134,
413622,
413623,
},
["지진파"] = {
277639,
278495,
278497,
278506,
358970,
425027,
},
["강력한 임시"] = {
277641,
},
["몰아치는 혼돈"] = {
277644,
277705,
277706,
387355,
387356,
417234,
417282,
},
["침착한 조준"] = {
277651,
277957,
277959,
},
["발톱의 잔상"] = {
277653,
277966,
277969,
},
["잿불의 자취"] = {
277656,
277700,
277703,
1249280,
1326683,
1326688,
1326721,
},
["범람의 파도"] = {
277658,
278077,
278095,
383222,
383223,
},
["Cancel Conversations"] = {
277662,
},
["얼음 동굴"] = {
277663,
277902,
277904,
},
["니우짜오의 축복"] = {
277665,
278535,
},
["고대의 공명"] = {
277666,
277926,
277942,
277943,
},
["생명의 만개"] = {
277667,
278564,
286276,
287472,
399226,
399230,
},
["Cancel Conversation"] = {
277668,
278199,
278203,
278393,
279590,
280369,
280370,
280371,
280452,
280942,
281418,
320642,
335397,
337177,
339271,
339496,
345174,
353941,
},
["날랜 돌려차기"] = {
277669,
278707,
278710,
},
["과거는 물 속으로"] = {
277670,
277924,
281255,
},
["신경전달 충격"] = {
277671,
277958,
277960,
},
["Summoned NPC for Ritual"] = {
277672,
},
["관통 급습"] = {
277673,
277719,
277720,
},
["눈부신 염화"] = {
277674,
278138,
278142,
278145,
278147,
},
["신중한 방어"] = {
277675,
278573,
278574,
278642,
280675,
},
["약탈자의 대공세"] = {
277676,
277723,
277724,
277725,
},
["Void Tentacle Cosmetic Base"] = {
277677,
},
["신권"] = {
277678,
278519,
278523,
},
["용서의 선물"] = {
277680,
},
["영원의 빛"] = {
277681,
1249233,
},
["악의에 찬 원혼"] = {
277682,
},
["MOTHER Trash Start"] = {
277688,
},
["MOTHER Trash End"] = {
277690,
},
["Pre Faceless Devourer"] = {
277691,
277693,
},
["Pre Zul"] = {
277692,
277694,
},
["Pre Disc Boss Intro"] = {
277696,
},
["Pre Disc Boss Cats Intro"] = {
277697,
},
["Pre Disc Boss Selfies"] = {
277698,
},
["Pre Blood Elemental"] = {
277699,
},
["강철의 빛 추적자"] = {
277704,
},
["Swiftwing Abilities - Start Bombing Run"] = {
277710,
},
["의식용 의복"] = {
277712,
},
["물주머니"] = {
277713,
},
["Swiftwing Abilities - Bombing Run (Cancel Both)"] = {
277716,
},
["Ping Self - 5. Need Bombing Run"] = {
277718,
},
["Ping Self - 6. Do Default Path"] = {
277722,
},
["Lost Sailor Visual"] = {
277736,
},
["Cosmetic - Hold Tray"] = {
277738,
},
["스톰윈드 귀환석"] = {
277745,
},
["Mother Override Display Power"] = {
277746,
},
["비전술사의 장막"] = {
277748,
},
["수면 위를 비추는 빛"] = {
277749,
278064,
},
["어쩌면 그리 나쁘지 않을지도"] = {
277753,
},
["용맹한 의지"] = {
277755,
},
["용맹한 신념"] = {
277756,
},
["Kill Credit: Crimson Gale Fire"] = {
277761,
},
["Large Fire (Cosmetic)"] = {
277763,
281157,
},
["Small Fire (Cosmetic)"] = {
277766,
},
["그훈의 의지"] = {
277768,
277770,
},
["Smoldering Fire (Cosmetic)"] = {
277771,
},
["사자의 상"] = {
277773,
},
["태고의 수액"] = {
277775,
},
["맹금의 상"] = {
277776,
},
["공룡의 상"] = {
277777,
},
["챔피언"] = {
277789,
278584,
283792,
},
["앞발 휘둘러치기"] = {
277794,
},
["End Bombing Run - Go to Crimson Gale"] = {
277798,
},
["자긍심의 포효"] = {
277799,
},
["응고된 역병"] = {
277808,
277809,
277810,
},
["Send Event - Shandris Runs Into Cabin"] = {
277815,
},
["그훈의 매개체"] = {
277816,
},
["야만의 칼날"] = {
277817,
277818,
},
["북극의 보주"] = {
277824,
277825,
},
["서리 단검"] = {
277829,
277862,
},
["칼"] = {
277866,
279413,
282785,
},
["차가운 맹독"] = {
277870,
388304,
},
["발레로"] = {
277873,
},
["브루놀드"] = {
277874,
},
["애린"] = {
277875,
},
["스푸너"] = {
277876,
},
["로이스턴"] = {
277877,
},
["티니"] = {
277878,
},
["트위츠"] = {
277879,
},
["김지"] = {
277880,
},
["프랭키"] = {
277881,
},
["양말둘"] = {
277882,
},
["카린"] = {
277883,
},
["추잡 수염"] = {
277885,
},
["실베스터"] = {
277886,
},
["데쉬"] = {
277887,
},
["플리커윅"] = {
277888,
},
["버글"] = {
277889,
},
["비지오"] = {
277890,
},
["그레그"] = {
277891,
},
["늙은 리"] = {
277892,
},
["유커"] = {
277893,
},
["롱포즈"] = {
277894,
},
["니즈호니"] = {
277895,
},
["타즈안가"] = {
277896,
},
["마나페"] = {
277897,
},
["아르완"] = {
277898,
},
["Increased Auto Attack Crit"] = {
277903,
},
["관용의 보상"] = {
277906,
},
["속박 지역"] = {
277908,
277919,
},
["흠뻑 적시는 회전베기"] = {
277917,
},
["Carry Azerite Chuck"] = {
277918,
279682,
},
["War Supply Chest Looted Credit"] = {
277923,
},
["표창 회오리"] = {
277925,
1264764,
},
["Blocker: Do Not Spawn Additional Vampires For Me Yet"] = {
277927,
},
["8.0 Stormsong - Aura [DNT] - 00 - (MDE)"] = {
277929,
},
["Fettered Sea Jelly"] = {
277930,
},
["거북이 수프 냄비"] = {
277931,
},
["8.0 Stormsong - Aura [DNT] - 03 - (MDE)"] = {
277932,
},
["8.0 Carry Two Rag Dolls"] = {
277933,
},
["Sabertron Activate"] = {
277934,
},
["8.0 Stormsong - AOE Effect [DNT] - 01- (MDE)"] = {
277935,
},
["Soap Bubbles"] = {
277936,
},
["8.0 Stormsong - AOE Effect [DNT] - 03- (MDE)"] = {
277937,
},
["8.0 Carry Crab Trap"] = {
277941,
},
["광포심장"] = {
277945,
},
["월드 오브 워크래프트 14주년"] = {
277952,
},
["장난감 방어구 세트"] = {
277955,
277956,
},
["손에 쥔 작살"] = {
277962,
},
["견딜 수 없는 부담"] = {
277971,
},
["찝찝한 화살"] = {
277974,
},
["찝찝한 화살 연발 사격"] = {
277975,
},
["바이러스 분출"] = {
277977,
},
["Disc Boss Achievement Tester"] = {
277978,
277979,
277988,
},
["맹독 저주"] = {
277981,
},
["피 한 방울"] = {
277982,
278059,
},
["Cosmetic - Blood Channel (Breakable)"] = {
277983,
},
["Summon Achievement Yogg-Saron Puzzle Box"] = {
277987,
},
["맹독 부채"] = {
277991,
},
["산레인 소환"] = {
277993,
},
["독성 회전베기"] = {
277996,
289650,
323623,
343353,
},
["동력 과부하"] = {
277997,
278008,
302197,
302201,
302204,
389179,
},
["요그사론의 수수께끼 상자 활성화"] = {
278000,
278001,
},
["악취나는 포식자 업적 수여"] = {
278002,
},
["Fetid Devourer Achievement Checker"] = {
278003,
},
["산레인에게 쫓김"] = {
278004,
},
["Send Event: Galeheart Arrives"] = {
278005,
},
["Hide Player Scene"] = {
278009,
285779,
},
["Light on the Waters, ping RP"] = {
278011,
},
["Cosmetic - Combat Dummy Pirate Hat"] = {
278013,
},
["Cancel Aura: Hide Player Scene"] = {
278015,
},
["의식용 의복 취소"] = {
278016,
},
["전력이 공급되는 전동축"] = {
278017,
278018,
},
["Override Display Power"] = {
278021,
279748,
279749,
},
["Rune 01 Activated"] = {
278030,
},
["Rune 02 Activated"] = {
278031,
},
["Cosmetic - Raider Dummy Pirate Hat"] = {
278032,
},
["Rune 03 Activated"] = {
278033,
},
["Rune 04 Activated"] = {
278034,
},
["8.0 Carry Cannonball New Anim"] = {
278036,
},
["운명의 끝으로 향하는 배"] = {
278041,
},
["마그니의 격퇴"] = {
278042,
435178,
},
["Credit - Effigy Placed"] = {
278043,
},
["빛의 결속 도착"] = {
278046,
},
["Death Catch-All"] = {
278050,
278051,
},
["피구체화"] = {
278053,
},
["행동모음"] = {
278054,
},
["충전된 피구체자의 보주"] = {
278055,
},
["불안정한 피 폭발"] = {
278057,
},
["로켓 장화"] = {
278058,
278069,
291588,
292586,
456028,
457424,
},
["티탄의 가속도"] = {
278067,
},
["티탄 과충전"] = {
278070,
},
["Dreven Personal Phase"] = {
278071,
},
["번개 물기"] = {
278072,
1290797,
1308838,
},
["Rune 01 State Toggle"] = {
278073,
},
["고통 분담"] = {
278075,
},
["돌연변이 항체 접종"] = {
278081,
},
["Rune 02 State Toggle"] = {
278083,
},
["Rune 03 State Toggle"] = {
278084,
},
["Rune 04 State Toggle"] = {
278085,
},
["돌연변이 항체"] = {
278086,
278088,
278102,
},
["TEST - Always Clear Sky - Debug Mode"] = {
278091,
},
["칼날 투척"] = {
278092,
278093,
278096,
328969,
},
["룬 반작용"] = {
278094,
402884,
},
["Credit - Activated First Rune"] = {
278097,
},
["Credit - Puzzle Failed Lots"] = {
278098,
},
["TEST - Always Storm Sky - Debug Mode"] = {
278099,
},
["치명적인 기량"] = {
278108,
278109,
},
["소멸의 감염"] = {
278110,
},
["유전적 병약의 주사기"] = {
278112,
},
["발키르 제거"] = {
278114,
},
["발키르 배우기"] = {
278116,
},
["심장의 방 흐려짐"] = {
278129,
283760,
},
["폭풍강철 사브르"] = {
278131,
278132,
278133,
},
["폭풍망치 강타"] = {
278137,
278189,
278191,
},
["부산스러운 혈구"] = {
278140,
},
["개인용 닻 끌기 먼지"] = {
278141,
},
["부산스러운 광란"] = {
278144,
},
["부산스러운 강타"] = {
278148,
},
["무거운 발굽"] = {
278149,
},
["구조적 역행"] = {
278152,
},
["공허 구획"] = {
278153,
},
["잘자익스의 잔존하는 힘"] = {
278155,
},
["잘자익스의 시선"] = {
278158,
279924,
293822,
},
["잘자익스의 장막"] = {
278159,
},
["정복당한 그훈의 촉수"] = {
278161,
278163,
279667,
},
["Search Area Credit"] = {
278162,
},
["운명의 끝으로부터 온 배"] = {
278165,
},
["가시 모피"] = {
278173,
278174,
},
["가시덩굴 발톱"] = {
278175,
},
["감싸는 덩굴"] = {
278180,
278181,
358170,
358171,
},
["소환... 제브아하리"] = {
278187,
},
["소환... 아탈그랄로 돌아가기"] = {
278197,
},
["대지의 숨결"] = {
278198,
285200,
285231,
},
["가시덩굴 뭉치"] = {
278200,
278202,
},
["말살의 시선"] = {
278201,
278764,
},
["산레인의 보호"] = {
278208,
},
["산레인 비행"] = {
278211,
},
["고삐"] = {
278216,
285621,
286334,
},
["이끌기"] = {
278217,
},
["공허의 무아지경"] = {
278220,
},
["Check Bobber"] = {
278221,
},
["나무등뼈"] = {
278227,
},
["숲군주의 분노"] = {
278231,
},
["베어 문 사과"] = {
278234,
},
["Ping Self - 7. Need Crimson Gale"] = {
278240,
},
["죽은 염소"] = {
278241,
},
["겨울 할아버지의 귀환석"] = {
278244,
},
["진홍빛 돌풍호"] = {
278245,
},
["Alliance Boss 04 Defeated Convo 02"] = {
278247,
},
["칼날잎새 폭풍우"] = {
278248,
278249,
},
["Event - Taelia Arrives"] = {
278250,
},
["조류 폭풍우"] = {
278251,
},
["가속 중"] = {
278253,
},
["영원한 빛의 은총"] = {
278254,
},
["Ping Self - 8. Boss Is Dead"] = {
278256,
},
["죽은 기사"] = {
278259,
},
["진동 강화"] = {
278260,
},
["Dummy Will of the Corruptor Expires"] = {
278262,
},
["Dead Pig to Villager - Cosmetic Explosion"] = {
278266,
},
["숲군주의 지혜"] = {
278267,
},
["Fire Dissolve In"] = {
278268,
},
["트위츠의 비행기"] = {
278269,
},
["Civilian Jump into Water"] = {
278270,
},
["Civilian Gets Eaten by Shark"] = {
278274,
},
["Teleport to the Wind's Redemption (Fly In)"] = {
278277,
},
["브원삼디 선택"] = {
278278,
},
["크라그와 선택"] = {
278282,
},
["플레이어를 던전 밖으로 순간이동"] = {
278283,
470968,
470969,
1217414,
1258907,
},
["영원의 축복"] = {
278285,
},
["심연의 공포"] = {
278286,
},
["크롤로크의 힘"] = {
278287,
278288,
},
["심연 소환"] = {
278289,
278294,
},
["Walk Replacement"] = {
278291,
},
["상한 옥수수"] = {
278292,
},
["대지 전령 소환"] = {
278293,
278315,
},
["Teleport Horde Players Out of Dungeon"] = {
278298,
},
["상한 감자"] = {
278299,
},
["상한 사과"] = {
278300,
312264,
312310,
313135,
317252,
},
["상한 호박"] = {
278301,
},
["상한 오렌지"] = {
278302,
},
["상한 멜론"] = {
278304,
},
["상한 마늘"] = {
278305,
},
["상한 순무"] = {
278306,
},
["상한 박"] = {
278307,
},
["상한 바나나"] = {
278308,
},
["커다란 이빨"] = {
278316,
},
["깨어난 파멸"] = {
278317,
},
["고블린 대장 고함"] = {
278319,
},
["원숭이에 둘러싸임"] = {
278320,
},
["사냥용 창"] = {
278323,
},
["공허 밀기"] = {
278332,
312712,
},
["짜증나는 찬가"] = {
278343,
},
["[DNT] Jen's Flavor Spell"] = {
278344,
278345,
278346,
278347,
278349,
278351,
278353,
278354,
278355,
278357,
278686,
278687,
278688,
278689,
278691,
278692,
278693,
278694,
278695,
278696,
},
["사악한 타락"] = {
278350,
386931,
},
["피의 증오"] = {
278356,
278359,
},
["치솟는 격노"] = {
278364,
},
["듬뿍 적신 횃불"] = {
278367,
},
["잦아드는 불빛"] = {
278369,
401503,
},
["칠흑같은 어둠"] = {
278373,
},
["거듭깎기"] = {
278376,
},
["무정함 증폭"] = {
278377,
278831,
},
["집중된 암흑"] = {
278378,
278379,
},
["해상 폭풍우"] = {
278381,
278382,
},
["산란하는 폭풍우"] = {
278383,
},
["돌풍의 부름"] = {
278385,
},
["냉담한 본능"] = {
278388,
278389,
},
["목표 선택"] = {
278390,
288422,
293859,
},
["소환... 자이발라"] = {
278391,
},
["소환... 줄다자르 항구"] = {
278395,
},
["Warlock - Demonology - Shadow Dissolve In FX"] = {
278398,
},
["벌목기를 시작 지점으로 순간이동"] = {
278399,
},
["Teleport to the Great Sea (Backup)"] = {
278404,
279728,
},
["Ping Luci to Move"] = {
278405,
},
["보복성 폭발"] = {
278406,
},
["Weather - Heavy Rain (Unique)"] = {
278408,
},
["비틀거리는 휩쓸기"] = {
278409,
},
["불협의 뱃노래"] = {
278410,
278412,
},
["임시 아제라이트 감지기"] = {
278411,
},
["모네라이트 생선 탐지기"] = {
278413,
},
["조잡하게 꿰맨 파도안개 리넨"] = {
278414,
},
["폭풍 은 박차"] = {
278415,
},
["자석 채광용 곡괭이"] = {
278416,
},
["백금 숫돌"] = {
278417,
},
["마력 추출 마법막대"] = {
278418,
},
["만화경 렌즈"] = {
278419,
},
["약초 추적의 물약"] = {
278420,
},
["잘못 놓인 장례용 공물"] = {
278421,
},
["진홍색 잉크통"] = {
278422,
},
["호박색 집결의 뿔피리"] = {
278423,
},
["Ping Luci and Cleardawn"] = {
278424,
},
["해충 박멸기 수집"] = {
278425,
},
["Ping Luci for Cleanup"] = {
278426,
},
["화학자의 쪽지"] = {
278428,
},
["킴불 선택"] = {
278446,
278797,
},
["아쿤다 선택"] = {
278447,
278471,
},
["Lightning FX"] = {
278455,
},
["수호물 정신 집중"] = {
278457,
},
["물거품 소환"] = {
278459,
278460,
},
["입상 재구축"] = {
278474,
278476,
278602,
},
["영원한 룬 무기"] = {
278479,
278534,
278543,
},
["죽이는 냉기"] = {
278480,
278603,
},
["지독한 상처"] = {
278482,
},
["통행료"] = {
278483,
},
["저주받은 자의 뼈"] = {
278484,
279502,
279503,
},
["마지막 선물"] = {
278489,
279606,
280624,
280860,
280861,
280862,
357122,
},
["Portal Effect: Stormwind"] = {
278492,
},
["목마른 칼날"] = {
278493,
278729,
278736,
},
["Portal Effect: Orgrimmar"] = {
278496,
},
["Cosmetic - Sit (WASit01) - Kmart"] = {
278498,
},
["폭풍 글라이더"] = {
278499,
},
["격노의 눈"] = {
278500,
279442,
},
["속박의 순환"] = {
278502,
278766,
278769,
389718,
},
["승천 의식"] = {
278503,
278504,
},
["달 파편"] = {
278507,
279641,
415169,
},
["외과의의 손길"] = {
278508,
},
["참혹한 난도질"] = {
278509,
279468,
279471,
},
["피의 재생"] = {
278510,
279536,
279537,
},
["수호자의 분노"] = {
278511,
279540,
279541,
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
["한밤의 연어"] = {
278512,
278517,
},
["괴저"] = {
278514,
},
["말라리아"] = {
278516,
},
["카자콜라 획득"] = {
278518,
},
["Deadliest Cache: Summon Hook"] = {
278520,
},
["Deadliest Cache: Summon Line"] = {
278521,
},
["Deadliest Cache: Summon Sinker"] = {
278522,
},
["초강력 카자콜라"] = {
278524,
},
["초강력 카자콜라 투척"] = {
278525,
278526,
},
["무리 우두머리"] = {
278528,
},
["빠른 장전"] = {
278530,
431156,
},
["황야의 생존자"] = {
278532,
279589,
},
["개인 면담"] = {
278533,
279591,
279593,
},
["자극하는 불똥"] = {
278536,
279080,
279081,
},
["폭발의 메아리"] = {
278537,
},
["이중 소각"] = {
278538,
279084,
},
["불꽃정신"] = {
278539,
279715,
383499,
383501,
},
["모래 주점"] = {
278545,
},
["전쟁 세발차 전지 운반 중"] = {
278547,
},
["영혼 우상"] = {
278551,
278556,
278561,
278563,
278567,
},
["전원 집합!"] = {
278552,
278555,
278568,
1239350,
1239859,
},
["저주받은 기사의 귀환석"] = {
278559,
},
["니우짜오의 훈련"] = {
278569,
278767,
383714,
383733,
},
["화끈거리는 상처"] = {
278570,
},
["교묘한 발놀림"] = {
278571,
279605,
387046,
387047,
},
["기운 빠진 팔"] = {
278572,
},
["강철 장화코"] = {
278575,
},
["혈점 포착"] = {
278577,
287599,
337482,
393053,
450432,
457389,
},
["달콤한 뇌물"] = {
278578,
},
["슬라이드 태클"] = {
278579,
278621,
278644,
},
["정점의 일격"] = {
278580,
391330,
},
["Tooltip Test"] = {
278588,
},
["물고문 손아귀"] = {
278592,
278601,
278604,
},
["심판관의 은총"] = {
278593,
278784,
278785,
},
["밝아오는 여명"] = {
278594,
279406,
387879,
1253363,
1253364,
1253370,
},
["날아오르는 방패"] = {
278605,
278951,
278954,
378457,
},
["Ping Treasure Chest"] = {
278606,
},
["Transform - Druid Bear Form - Night Elf"] = {
278608,
},
["선봉대의 기상"] = {
278609,
279387,
279397,
393019,
393020,
393022,
},
["Cosmetic - Stand and Drink Breakable (Meat)"] = {
278613,
},
["Bubble Effect"] = {
278614,
},
["개인 복제 소환 해제"] = {
278616,
333776,
},
["냉혹한 심문관"] = {
278617,
279201,
279204,
337297,
337315,
383388,
383389,
},
["Cosmetic - Eat Loop, Breakable"] = {
278620,
},
["[DNT] AOE Force Cast"] = {
278623,
278624,
278625,
278626,
278627,
278630,
278631,
278632,
278633,
278634,
278635,
278636,
278638,
278639,
321167,
},
["오만한 설교"] = {
278629,
278904,
313267,
},
["인내의 광채"] = {
278643,
279245,
390685,
},
["회복의 전언"] = {
278645,
},
["Taloc Override Display Power"] = {
278647,
},
["자니의 은혜"] = {
278650,
},
["성스러운 불길"] = {
278655,
279434,
444548,
},
["유령 불사조"] = {
278656,
},
["경고 카드"] = {
278660,
278669,
278673,
},
["광기의 성가"] = {
278661,
279572,
},
["장막 속의 질식"] = {
278666,
279703,
385478,
394664,
},
["깃털 공습"] = {
278672,
278679,
331047,
331048,
},
["카렌탄 때리기"] = {
278674,
},
["실낙원"] = {
278675,
278962,
},
["비장의 일격"] = {
278676,
279712,
279714,
381828,
394120,
1257886,
},
["질척한 그로그주"] = {
278678,
},
["축복받음"] = {
278680,
},
["첫 번째 춤"] = {
278681,
278981,
382505,
470677,
470678,
},
["심해의 압박"] = {
278682,
},
["자연 친화"] = {
278697,
279027,
281823,
443442,
},
["불경한 힘"] = {
278698,
},
["Zandalar Arena VO Cooldown Aura"] = {
278700,
},
["심연의 쇄도"] = {
278704,
440615,
440617,
455978,
456052,
470587,
1227704,
1227710,
1227713,
},
["흔들리는 진동"] = {
278709,
279522,
279523,
279553,
279556,
},
["와문디의 부름"] = {
278712,
},
["불쾌한 골격"] = {
278714,
},
["용솟음치는 영혼"] = {
278715,
279504,
279505,
288384,
462383,
462384,
},
["고속 흡수"] = {
278716,
},
["피범벅 손아귀"] = {
278717,
278724,
278742,
278746,
},
["혈점 포착 (지속효과)"] = {
278718,
},
["미쳐 날뛰는 폭풍"] = {
278719,
279513,
279515,
},
["급성 발병"] = {
278721,
1260209,
},
["섬뜩한 부름"] = {
278727,
279650,
},
["해충 박멸기 덮어쓰기"] = {
278728,
},
["음파 메아리"] = {
278731,
},
["매서운 날"] = {
278734,
312415,
318001,
},
["악마의 유성"] = {
278737,
387396,
},
["밀가루 폭탄 덮어쓰기"] = {
278739,
},
["세이렌의 합창"] = {
278743,
278744,
},
["격정의 대혼란"] = {
278747,
278931,
387569,
387570,
},
["혼돈의 불지옥"] = {
278748,
279672,
279673,
1244788,
1244860,
},
["전쟁의 군주"] = {
278752,
279202,
279203,
},
["참혹한 절망"] = {
278755,
},
["강화된 아제로스의 심장"] = {
278756,
},
["이글거리는 분노"] = {
278757,
278840,
278841,
405091,
406144,
406165,
411738,
411739,
},
["무모한 난동"] = {
278758,
279632,
283810,
293104,
293105,
1279954,
1279955,
},
["벌 페로몬 덮어쓰기"] = {
278759,
},
["냉혹한 보복"] = {
278760,
278991,
278999,
},
["철옹성"] = {
278765,
279141,
279142,
},
["Ping Nigel to Appear"] = {
278768,
},
["Zandalar Arena Reaction Trigger - Low Health"] = {
278770,
},
["Zandalar Arena Reaction Trigger"] = {
278771,
},
["혈장 유린"] = {
278772,
278773,
},
["투기장 반응 트리거 - 생명력 저하"] = {
278775,
},
["투기장 반응 트리거"] = {
278776,
},
["섬뜩한 존재"] = {
278777,
},
["산호 조사"] = {
278778,
},
["크게 들이키기"] = {
278779,
},
["노움의 비틀기 장치"] = {
278780,
279275,
},
["솟구치는 피"] = {
278781,
278783,
278787,
},
["벌 페로몬 모으기"] = {
278782,
},
["다이너마이트 수집"] = {
278791,
},
["영혼 가시 처치"] = {
278792,
},
["모든 아제로스 장면 주문 취소"] = {
278793,
},
["Looted Treasure"] = {
278794,
},
["Ping Amaki Trolls"] = {
278798,
},
["이끼왕의 명령"] = {
278799,
278802,
278805,
},
["투영기 활성화"] = {
278800,
278801,
403791,
403815,
403819,
403821,
403823,
403824,
},
["대해 가오리"] = {
278803,
},
["사자의 간계"] = {
278806,
},
["마비 웅덩이"] = {
278816,
},
["호박석 올가미"] = {
278818,
279558,
},
["육중한 그물"] = {
278822,
},
["곰보버섯 감줄"] = {
278825,
},
["격전의 아제로스 길잡이"] = {
278833,
281576,
},
["포자한이 굶주렸다"] = {
278837,
278847,
},
["차원문: 스톰윈드, 부두"] = {
278851,
},
["작가 서명"] = {
278858,
},
["룬의 냉기"] = {
278859,
278862,
},
["파도피 반응"] = {
278863,
},
["터보 충전"] = {
278864,
278865,
465456,
465462,
465463,
465497,
465503,
465506,
465507,
466124,
1220413,
1220871,
},
["저미고 뱉기"] = {
278866,
},
["배"] = {
278867,
279481,
},
["태엽식 다용도 변환기"] = {
278869,
},
["On the Eve - Kill Credit"] = {
278870,
281118,
},
["티키 큰잔 맥주 던지기"] = {
278872,
278879,
},
["유령 장막"] = {
278873,
},
["전도성 더듬이"] = {
278874,
278875,
},
["웅웅거리는 이슬"] = {
278878,
},
["칼날꽃잎"] = {
278880,
278883,
},
["격렬한 출혈"] = {
278881,
278884,
278886,
278890,
278893,
},
["우유통 덮어쓰기"] = {
278892,
},
["약초채집 함정 - 세이렌의 맹독약초 - 얼라이언스"] = {
278896,
},
["병 속의 돌풍"] = {
278897,
278898,
},
["혈벌레 소환"] = {
278899,
},
["약초채집 함정 - 세이렌의 맹독약초 - 호드"] = {
278900,
},
["반딧불이 몸통"] = {
278903,
},
["돌망치 비늘"] = {
278907,
},
["명궁의 깃"] = {
278908,
278930,
},
["조밀한 톱니 이빨"] = {
278909,
278911,
},
["격전의 아제로스 고고학"] = {
278912,
},
["반짝 복어 던지기"] = {
278913,
291110,
291112,
291114,
291117,
291119,
},
["유령 룬 감옥"] = {
278914,
},
["불길한 해골 우상"] = {
278915,
},
["헤이먼의 귀환석"] = {
278916,
278949,
},
["반짝먼지"] = {
278917,
},
["끈끈한 어란"] = {
278918,
},
["Send Pike Event"] = {
278921,
},
["트롤섞었주 제공"] = {
278922,
},
["동굴 맥주 제공"] = {
278923,
},
["브원좀비 제공"] = {
278924,
},
["줄의 진 제공"] = {
278925,
},
["쿨 티라스 투기장 군중 야유 (소리만)"] = {
278926,
},
["모조히토 제공"] = {
278928,
},
["자니 즙 제공"] = {
278929,
},
["아마니 뮬 제공"] = {
278932,
},
["분출하는 쇄도"] = {
278933,
278934,
},
["쿨 티라스 투기장 관중 응원 (소리만)"] = {
278937,
},
["원한의 환영"] = {
278938,
278995,
},
["전하 버섯"] = {
278939,
},
["묵직한 휘둘러치기"] = {
278947,
},
["암습의 발톱"] = {
278948,
278950,
},
["박멸됨"] = {
278959,
},
["부패하는 정신"] = {
278961,
},
["번개 사라짐"] = {
278965,
},
["불타는 하스스톤 귀환마"] = {
278966,
},
["나는 듯한 돌진"] = {
278967,
},
["제이나 사라짐"] = {
278970,
278983,
278984,
},
["위압적인 존재감"] = {
278972,
278974,
},
["폭풍 번개"] = {
278977,
278978,
},
["파도 해파리"] = {
278979,
},
["혈안의 분노"] = {
278990,
},
["불쾌한 물질 범벅"] = {
278994,
},
["추종자: 샨드리스 페더문"] = {
278996,
},
["심장 공격"] = {
279007,
341966,
382803,
},
["정수 조각내기"] = {
279013,
},
["심장 충격"] = {
279014,
279015,
279016,
},
["불타는 폐기물"] = {
279017,
1301198,
},
["Teleport + Abandon"] = {
279018,
},
["첫 번째 조각 발견"] = {
279021,
},
["두 번째 조각 발견"] = {
279022,
},
["세 번째 조각 발견"] = {
279023,
},
["네 번째 조각 발견"] = {
279024,
},
["여마술사 소환"] = {
279025,
280244,
280273,
280275,
},
["자연 친화: 화염"] = {
279028,
},
["자연 친화: 냉기"] = {
279029,
},
["연료 격류"] = {
279031,
279032,
292902,
},
["자연 친화: 자연"] = {
279033,
},
["젬란 통나무배 깃발"] = {
279038,
},
["G6 로켓!"] = {
279040,
279041,
},
["L3 정예 수리 비행정"] = {
279044,
},
["전역 퀘스트 배 (비어 있음)"] = {
279046,
},
["투기장 생명력 저하 사경 트리거"] = {
279047,
},
["길들인 앵무 소환"] = {
279049,
300175,
},
["Ship Enters Dungeon 2"] = {
279050,
},
["투명 영약 제거"] = {
279053,
},
["유류 폭등"] = {
279055,
279064,
279068,
},
["살아 움직이는 신비 무기"] = {
279057,
279059,
},
["저주 받은 시야"] = {
279058,
},
["술잔 후려치기"] = {
279060,
303467,
305027,
},
["놀 노리기 통"] = {
279063,
},
["유령 애완동물 비스킷"] = {
279065,
},
["지친 영혼 결속석 귀환"] = {
279066,
},
["가속의 시간"] = {
279067,
},
["음악의 리듬을 느끼기"] = {
279069,
279074,
279075,
281789,
291109,
291116,
},
["Listening to Music CHECK"] = {
279071,
},
["축제 토템 소환"] = {
279072,
},
["휘황찬란 해파리"] = {
279073,
},
["아쿤다 불구덩이"] = {
279076,
},
["아쿤다가 붙인 불꽃"] = {
279077,
},
["향로 흔들기"] = {
279078,
},
["여행자의 해골"] = {
279083,
281781,
281782,
281783,
281784,
281785,
281787,
281788,
},
["조칼로에서"] = {
279085,
},
["덫에 걸린 로아"] = {
279086,
},
["장인의 터"] = {
279088,
},
["종말의 시작"] = {
279089,
},
["내려진 닻"] = {
279091,
},
["동물 소각"] = {
279092,
},
["얼라이언스 확인"] = {
279099,
},
["폭발 장치 던지기"] = {
279100,
},
["동굴에서 보리크 표시"] = {
279102,
},
["은신 해제"] = {
279104,
291359,
},
["Cancel/Start Conversation"] = {
279108,
},
["Despawn (with Delay)"] = {
279109,
},
["갑판원 소환"] = {
279111,
287763,
},
["End Conversation"] = {
279115,
279117,
},
["폭발 장치 소환"] = {
279120,
},
["폭발 장치"] = {
279121,
470330,
},
["하늘상자 오라"] = {
279122,
},
["Phasing"] = {
279123,
279124,
279125,
279126,
279127,
279128,
},
["루터"] = {
279129,
},
["잠수함 타기"] = {
279130,
279131,
},
["기름 분사"] = {
279137,
402237,
},
["커다란 울음"] = {
279139,
279144,
},
["전투 엘레크 소환"] = {
279148,
},
["Deadliest Cache: Desummon Vehicle"] = {
279149,
},
["지능의 전투 물약"] = {
279151,
279162,
279163,
279164,
},
["민첩의 전투 물약"] = {
279152,
279159,
279160,
279161,
},
["힘의 전투 물약"] = {
279153,
279168,
279169,
279170,
},
["체력의 전투 물약"] = {
279154,
279165,
279166,
279167,
},
["Crawg Eating"] = {
279156,
},
["헤이먼의 은신처"] = {
279158,
},
["브루터스"] = {
279171,
},
["혈투"] = {
279172,
279193,
279194,
},
["차단제 분사"] = {
279173,
},
["보랄러스 공성전"] = {
279174,
},
["철 상자 소환"] = {
279175,
279176,
},
["공 가요!"] = {
279177,
},
["왕들의 안식처"] = {
279178,
},
["타락 집중"] = {
279189,
},
["과거는 과거로"] = {
279198,
},
["렌치 일격"] = {
279199,
},
["심연 장어"] = {
279205,
},
["바닷바람 호박벌"] = {
279206,
},
["콜레인 매"] = {
279207,
},
["드러스트바 새끼 돼지"] = {
279208,
},
["광포한 솜꼬리토끼"] = {
279209,
},
["증오송곳니 땅거미"] = {
279210,
},
["거대날개 앵무"] = {
279211,
},
["기계화 땅다람쥐"] = {
279212,
},
["버들 강아지"] = {
279213,
},
["작은 공포뿔"] = {
279214,
},
["잔달라 정강이덥썩이"] = {
279215,
},
["피탐식자 애벌레"] = {
279216,
},
["호기심 많은 트라그"] = {
279217,
},
["작은 벤폰"] = {
279218,
},
["라니슈 약골"] = {
279219,
},
["자니의 자식"] = {
279220,
},
["늪두꺼비"] = {
279221,
},
["저주받은 사술사"] = {
279224,
372390,
},
["새끼 사우로리스크"] = {
279225,
},
["푸른 나풀나방"] = {
279226,
},
["민물 집게발"] = {
279227,
},
["진홍빛 개구리"] = {
279228,
},
["토르가의 선술집"] = {
279229,
},
["따개비 붙은 소라게"] = {
279230,
},
["모래독침 말벌"] = {
279231,
},
["쿠파"] = {
279232,
},
["육식 덩굴손"] = {
279233,
},
["아제리티"] = {
279234,
},
["더 터트리기"] = {
279235,
},
["폭발 파편"] = {
279236,
},
["젬란의 골칫거리"] = {
279237,
279324,
},
["불페라의 용사"] = {
279238,
279327,
},
["사막을 달리다"] = {
279239,
279240,
279241,
279242,
279328,
},
["역겨운 점액"] = {
279244,
304297,
},
["정신 기절"] = {
279246,
},
["티키 화염"] = {
279247,
279249,
},
["로아의 힘으로!"] = {
279251,
280779,
},
["열기 방출"] = {
279252,
466751,
466752,
1216775,
1228032,
},
["석회 등딱지"] = {
279254,
},
["The Coup, Replay"] = {
279255,
},
["Zandalar Forever - Closing Scene, Replay"] = {
279256,
},
["이야기의 로아"] = {
279257,
},
["바다밑 주점 홉"] = {
279258,
},
["빛나는 혈암"] = {
279259,
},
["Blood Gate Cinematic, Replay"] = {
279261,
},
["Replay Blood Troll Threat"] = {
279263,
},
["로잘린 이야기 플래그"] = {
279265,
},
["은빛 피부"] = {
279266,
},
["무시무시한 턱"] = {
279268,
},
["거미줄 문 열기"] = {
279271,
},
["꿰뚫는 손가락"] = {
279272,
},
["오잉? 테러닥스의 상태가?"] = {
279273,
},
["파쿠아이"] = {
279274,
},
["필멸의 통감"] = {
279278,
296146,
},
["[DNT] Boralus Conversation"] = {
279281,
},
["[DNT]  Pride of Azshara Aura"] = {
279282,
284179,
},
["[DNT] Cosmetic - Falconer Aura"] = {
279283,
281023,
},
["[DNT] Cosmetic - Chimney Sweep"] = {
279284,
281055,
281056,
},
["[DNT] Kill Credit"] = {
279285,
289440,
294736,
294737,
294738,
294911,
294925,
295270,
300386,
307546,
308760,
312447,
315139,
315379,
315791,
316955,
317311,
320152,
320384,
321298,
321418,
321439,
321730,
321733,
324477,
324478,
324481,
325714,
328646,
328648,
328653,
328962,
329708,
332740,
335800,
335874,
347103,
347104,
347105,
347115,
347116,
347117,
347118,
347119,
347120,
347121,
347122,
347123,
347124,
347125,
348712,
349237,
349241,
349362,
349431,
349434,
349435,
349436,
349443,
349662,
351620,
355649,
355652,
359478,
359505,
359596,
359609,
359644,
360353,
361411,
361497,
362438,
363304,
365713,
365926,
365943,
365944,
366562,
369348,
369349,
369350,
369941,
370492,
372257,
372999,
373800,
373823,
373824,
374103,
374167,
374331,
374363,
374370,
374452,
374536,
374595,
375024,
375267,
375597,
375627,
376977,
377228,
377812,
381704,
383511,
383528,
383694,
385080,
385626,
385629,
386347,
390101,
390479,
390794,
395119,
395909,
400219,
402961,
405238,
405240,
405241,
405242,
405244,
405245,
405246,
405247,
405248,
405249,
405250,
405251,
405252,
405470,
405888,
407337,
407549,
407643,
407644,
407705,
408050,
408758,
409977,
411184,
413797,
413816,
414004,
414080,
414082,
414084,
414087,
414494,
414592,
415626,
417017,
417294,
417390,
418191,
419069,
419350,
419357,
419360,
419362,
419363,
419834,
420167,
421357,
422279,
422285,
422287,
422289,
422290,
422644,
423516,
423836,
424863,
425326,
425750,
427584,
430275,
430303,
430767,
431289,
431290,
432324,
432325,
432461,
433814,
433942,
433943,
434293,
434295,
434381,
434383,
434384,
434385,
434749,
434846,
435439,
436033,
436706,
437662,
439041,
439809,
441789,
443276,
443573,
444513,
444520,
444846,
446013,
446511,
447011,
449565,
450709,
451264,
455389,
455969,
456449,
459810,
459811,
459821,
459926,
459959,
460081,
460383,
460413,
462294,
462367,
462405,
462412,
463014,
463191,
463230,
463245,
463261,
463304,
463310,
463311,
463315,
464466,
464474,
464625,
464651,
464689,
464958,
465088,
465090,
465092,
465132,
465135,
465141,
465146,
465563,
465889,
465901,
467100,
468683,
468684,
468685,
468686,
468697,
468705,
468740,
468914,
468930,
469127,
469187,
469195,
469248,
470817,
470912,
470936,
471609,
471762,
472500,
473216,
473358,
474280,
1213844,
1215762,
1216144,
1217264,
1219175,
1219237,
1219719,
1220470,
1220697,
1220704,
1221760,
1221817,
1225566,
1229473,
1230617,
1231427,
1231429,
1235670,
1239449,
1241849,
1243841,
1246101,
1246148,
1247299,
1249486,
1249567,
1249635,
1249930,
1249952,
1250069,
1250277,
1250295,
1250296,
1250297,
1250298,
1250299,
1251588,
1251800,
1251864,
1252902,
1253967,
1254087,
1258079,
1258897,
1260758,
1260922,
1262412,
1262679,
1263934,
1264308,
1264323,
1266163,
1267099,
1267103,
1267106,
1270969,
1270970,
1271093,
1271095,
1271096,
1271097,
1272347,
1273041,
1276272,
1277690,
1278273,
1278792,
1279382,
1279383,
1279384,
1279410,
1279739,
1281710,
1282132,
1286023,
1286451,
1286647,
1287469,
1288589,
1289673,
1290460,
1291033,
1291093,
1291096,
1293296,
1293363,
1293368,
1294771,
1294773,
1295347,
1298509,
1299081,
1299082,
1299856,
1301515,
1301566,
1301925,
1301996,
1305785,
1305797,
1305817,
1305818,
1305820,
1310064,
1310071,
1311702,
1314386,
},
["[DNT] Cancel Aura"] = {
279286,
289656,
305424,
306240,
306446,
308093,
313760,
317597,
325581,
331534,
333661,
337608,
338028,
339488,
340367,
340370,
340795,
342775,
347714,
351873,
356478,
369000,
369001,
369002,
369003,
369004,
398537,
399990,
424525,
426549,
452275,
453891,
453907,
455513,
458883,
465472,
467483,
467982,
471614,
472048,
1216917,
1226695,
1226938,
1235598,
1239365,
1268740,
1270374,
1270388,
1270389,
1270390,
1272291,
1284812,
1288755,
1290663,
1290693,
1291711,
1291829,
1291864,
1293595,
1294047,
1295194,
1296171,
1300592,
1302387,
1315463,
1318911,
1325498,
1325752,
},
["[DNT] Large Boat Jump"] = {
279287,
281560,
},
["[DNT] Cancel Thresher Aura"] = {
279288,
},
["[DNT] Set Proudmoore Admiralty to Friendly"] = {
279289,
},
["[DNT] Area Trigger 3"] = {
279290,
},
["[DNT] Flavor Spell"] = {
279291,
279292,
279295,
279296,
279297,
279298,
345037,
},
["[DNT] Cosmetic - Paintbrush in Mouth"] = {
279293,
},
["[DNT] Aura Test"] = {
279300,
},
["드러난 절망"] = {
279301,
},
["서리고룡의 격노"] = {
279302,
279303,
279306,
279307,
371747,
410790,
1229418,
1229441,
1256635,
1256655,
1265384,
},
["토르카나타 준비"] = {
279304,
},
["라니슈 배고파, 배고파!"] = {
279305,
279310,
},
["가시예언자 밀주"] = {
279308,
},
["공룡은 누구나 죽어"] = {
279309,
},
["7군단 첩자 사냥꾼"] = {
279311,
},
["브루토사우루스에게 과일케이크 먹이기"] = {
279312,
},
["버섯 수확"] = {
279314,
},
["잔달라 첩자 사냥꾼"] = {
279315,
279377,
279378,
279380,
},
["피로 쓰인 역사"] = {
279316,
},
["손좀 봐 줄까"] = {
279317,
279376,
},
["복수는 빠르게"] = {
279318,
279375,
},
["완전 멋진 종말"] = {
279319,
279374,
},
["한숨 돌리는 시간"] = {
279320,
},
["로아에 대하여 경례"] = {
279321,
},
["나즈미르 샐러드"] = {
279322,
},
["모래 낚시 숙련가"] = {
279323,
},
["보리크의 용사"] = {
279325,
},
["앙켈 대화 플래그"] = {
279326,
},
["모래사막의 청소부"] = {
279329,
},
["기계식 폭발물의 독창적 활용법"] = {
279330,
},
["These Hills Sing"] = {
279333,
},
["버섯 즐기시게 놔 둬"] = {
279335,
},
["성취의 암흑 정수"] = {
279337,
},
["스트롬가드 요새로 순간이동"] = {
279340,
279518,
279519,
285403,
285404,
},
["긴급구조원"] = {
279341,
},
["속박되셨습니다"] = {
279342,
},
["쿨 티란 기계공학 +20"] = {
279347,
},
["잔달라 기계공학 +20"] = {
279349,
},
["기다림 끝에"] = {
279353,
},
["비 내리는 자유지대"] = {
279358,
},
["전자화된 조수"] = {
279359,
},
["파도현자의 전설"] = {
279360,
},
["까다로운 건틀릿"] = {
279361,
},
["버섯돌 폭탄"] = {
279363,
279367,
},
["불명예스러운 방출"] = {
279364,
},
["기계식 꿀꺽이"] = {
279368,
},
["치명적인 월척"] = {
279369,
},
["커다란 타란툴라"] = {
279371,
},
["여왕 코브라"] = {
279372,
},
["호랑트론 모둠"] = {
279373,
},
["반짝반짝!"] = {
279379,
1289482,
1289511,
},
["으스스한 기분"] = {
279381,
},
["아르고로크로 순간이동"] = {
279382,
279499,
279500,
285379,
285380,
},
["NPC Ping"] = {
279383,
279384,
279385,
279386,
279571,
279599,
279698,
279710,
280759,
280760,
280761,
280762,
280763,
280764,
280765,
280766,
280767,
280768,
},
["Gorak Tul Exit [DNT]"] = {
279388,
},
["예비 주문"] = {
279389,
279390,
279391,
279392,
279393,
279394,
279395,
},
["Backup Spell [DNT]"] = {
279396,
289658,
289659,
289660,
289661,
289875,
290835,
290864,
290871,
343462,
343463,
343464,
343465,
343466,
343467,
344621,
358665,
358666,
358667,
358668,
358669,
358670,
358671,
358672,
358673,
358674,
359066,
359067,
359068,
396940,
396941,
396942,
397028,
397029,
400068,
426816,
426861,
},
["아이콘 잠금 해제 플래그"] = {
279398,
},
["고대 가죽"] = {
279399,
279400,
},
["수류탄 투척!"] = {
279404,
279409,
},
["불페라 싸움꾼의 방어구"] = {
279407,
},
["볼두나이 전투 깃발"] = {
279408,
},
["마음을 달래는 멜로디"] = {
279412,
},
["격전지: 격전의 스트롬가드"] = {
279414,
279443,
},
["역병 광란"] = {
279415,
1259132,
1259141,
1259143,
},
["도살자 절단"] = {
279416,
279426,
},
["노련한 병사"] = {
279423,
},
["길 잃은 판금코사우루스"] = {
279433,
},
["아기 크로그"] = {
279435,
},
["지축붕괴 강타"] = {
279438,
279439,
},
["무차별 타격"] = {
279447,
},
["책임 묻기"] = {
279448,
},
["카메라 불빛"] = {
279451,
},
["숨통 저격"] = {
279452,
279453,
},
["정복자의 뾰족크롤러스크"] = {
279454,
},
["고원 야생마"] = {
279456,
},
["굴복한 고원 야생마"] = {
279457,
},
["잃어버린 플루트"] = {
279458,
},
["눈부신 얼굴"] = {
279462,
279463,
},
["황혼의 복수자"] = {
279466,
},
["바위뿔 협곡도약꾼"] = {
279467,
},
["킨쇼의 영원한 사냥개"] = {
279469,
},
["짠손 강타"] = {
279470,
279472,
},
["창백가죽 공포뿔"] = {
279474,
},
["암흑 룬새김 도끼"] = {
279479,
},
["시간 교란"] = {
279482,
},
["회상"] = {
279486,
360819,
365972,
369285,
369483,
},
["자동그물 5000"] = {
279490,
},
["혈트롤의 위협 다시 보기"] = {
279493,
},
["Launch Unlock Scenario"] = {
279496,
},
["마녀다!"] = {
279509,
279545,
},
["내장"] = {
279511,
279512,
},
["보랄러스로 순간이동"] = {
279520,
},
["핏빛 안개"] = {
279524,
279525,
1263729,
1263743,
1263752,
1263774,
},
["야생의 살점분리"] = {
279527,
},
["겐"] = {
279530,
},
["무거운 발걸음"] = {
279535,
381321,
1306278,
1306279,
},
["소금물 파도"] = {
279539,
279542,
279543,
},
["닻의 일격"] = {
279544,
},
["Shadow Visual State"] = {
279551,
},
["겹갈기털"] = {
279552,
279555,
340605,
384721,
},
["왕의 칼"] = {
279554,
},
["근처의 불"] = {
279562,
},
["재빠른 백색 랩터"] = {
279569,
},
["숨막히는 독기"] = {
279575,
},
["흡혈 공포거미"] = {
279576,
},
["Blooming Star Moss Visual (DNT)"] = {
279583,
280159,
},
["Blooming Star Moss Credit (DNT)"] = {
279587,
},
["꼬마 당나귀"] = {
279608,
},
["두개골절단자"] = {
279611,
},
["아르고로크 폭격"] = {
279612,
},
["쌍둥이 달"] = {
279620,
281847,
},
["차원문: 아스트라나르"] = {
279623,
279624,
},
["꼬마 털뭉치"] = {
279631,
},
["알드루시안 묘목"] = {
279638,
},
["바텐더 스탠드"] = {
279639,
281819,
},
["생기 넘치는 영혼"] = {
279642,
279646,
279647,
279648,
289335,
},
["공허꿈틀이"] = {
279643,
},
["Nazmir Raid - Disc Boss - Temp Teleport"] = {
279644,
},
["작은 티탄 보주"] = {
279657,
},
["펑"] = {
279658,
},
["풍토병 바이러스"] = {
279660,
279661,
279662,
},
["확산되는 전염병"] = {
279663,
},
["피의 담즙"] = {
279664,
},
["세균 발생"] = {
279669,
},
["Blooming Siren's Sting Credit (DNT)"] = {
279676,
},
["Blooming Siren's Sting Visual (DNT)"] = {
279677,
280160,
},
["Winter's Kiss Cluster Credit (DNT)"] = {
279679,
},
["Winter's Kiss Cluster Visual (DNT)"] = {
279681,
},
["곰딱지"] = {
279686,
},
["위상"] = {
279699,
279700,
280644,
327483,
330724,
331910,
1230315,
1230941,
1231865,
1285715,
1290577,
1292887,
1293658,
},
["광선 표시기"] = {
279704,
279711,
279713,
312050,
340811,
},
["분노삐약"] = {
279723,
},
["부정깃털"] = {
279724,
},
["Teleport to the Wind's Redemption (Fly In Backup)"] = {
279727,
},
["전투 준비!"] = {
279737,
290165,
},
["소환의 정수"] = {
279740,
279758,
279764,
279792,
},
["사치스러운 귀환의 두루마리"] = {
279741,
},
["내면의 진실"] = {
279742,
},
["Energy Gain [DNT]"] = {
279747,
},
["굴착기에서 내리기"] = {
279753,
288162,
},
["기계 쥐"] = {
279765,
},
["울파르의 선물"] = {
279766,
},
["버들 피부"] = {
279767,
},
["공포를 부르는 검투사의 전리품"] = {
279772,
},
["공포를 부르는 결투사의 전리품"] = {
279773,
281083,
281087,
281091,
281804,
},
["공포를 부르는 승부사의 전리품"] = {
279774,
281085,
281089,
281093,
281802,
},
["공포를 부르는 도전자의 전리품"] = {
279775,
281084,
281088,
281092,
281803,
},
["숲의 손길"] = {
279778,
279779,
279793,
383193,
},
["Blocker [DNT]"] = {
279781,
279785,
397871,
397875,
399743,
411421,
419396,
},
["운명 재촉"] = {
279787,
279794,
279801,
279805,
},
["글레이브 휩쓸기"] = {
279788,
},
["Abandon Quest: Rig Robbing"] = {
279789,
},
["공포를 부르는 전투원의 전리품"] = {
279790,
281086,
281090,
281094,
281801,
},
["Flag Rosaline Story"] = {
279798,
279799,
},
["더 세게 들이받기"] = {
279803,
},
["와일드해머 약탈병"] = {
279817,
},
["자양 성장"] = {
279818,
},
["감자돌이 안"] = {
279819,
},
["감자돌이 소환"] = {
279820,
},
["무쇠껍질 뿌리"] = {
279821,
},
["그리핀 기수"] = {
279823,
},
["엘룬의 방어구"] = {
279828,
},
["화성암의 잠재력"] = {
279829,
279830,
},
["돈크의 손안"] = {
279832,
},
["돈크 소환"] = {
279834,
},
["War Campaign Auto-Launch"] = {
279835,
279836,
279837,
279838,
279839,
279840,
279841,
279842,
279844,
},
["생명의 나무 소환"] = {
279849,
281466,
281467,
281518,
281519,
},
["Launch Quest"] = {
279850,
279851,
285147,
285251,
285782,
},
["경의"] = {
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
},
["빙하 공격"] = {
279854,
279855,
279856,
378947,
379024,
379029,
},
["변칙적 충돌"] = {
279867,
},
["마른나무껍질 공포날개"] = {
279868,
},
["프로메테우스의 빛줄기"] = {
279870,
279871,
279932,
},
["빛의 세례"] = {
279872,
279873,
279874,
},
["토르가의 신속"] = {
279882,
},
["크랭크처그의 맥주"] = {
279888,
},
["해안 방벽으로 돌아가기"] = {
279892,
},
["Launch Underwater Quests"] = {
279894,
},
["열쇠 물기"] = {
279898,
},
["버들 형상"] = {
279903,
},
["투명 영약 부여"] = {
279905,
},
["8.0 Carry Small Turtle"] = {
279906,
},
["Cosmetic - Water Channel"] = {
279908,
},
["폭발하는 섬광"] = {
279909,
279911,
279913,
},
["홰"] = {
279916,
},
["손바닥 강타"] = {
279918,
279921,
279922,
392970,
392972,
392973,
},
["시나리오 차단"] = {
279919,
279920,
},
["대지연결"] = {
279926,
279927,
279928,
},
["꼬마루크"] = {
279929,
},
["꼬마 꽥꽥이"] = {
279930,
},
["Sporonite Bomb Achievement Credit"] = {
279931,
},
["Discordant Cadenza Trigger Aura"] = {
279933,
},
["화로 모자"] = {
279934,
},
["딱 알맞게"] = {
279935,
},
["승강기 높이"] = {
279936,
},
["엔빌테인 소환"] = {
279938,
279939,
},
["주문식 만들기"] = {
279944,
},
["꼬마 친구"] = {
279945,
389611,
},
["구린 위장"] = {
279963,
},
["승강기 아래로 순간이동"] = {
279964,
},
["맹독성 부패"] = {
279965,
279994,
},
["심장 강화"] = {
279969,
279970,
279971,
279990,
280025,
280028,
280083,
280087,
280100,
280102,
280150,
280153,
280156,
280424,
280442,
280584,
295708,
304787,
},
["비밀결사대 가면"] = {
279983,
},
["빈 먹이자루"] = {
279984,
},
["마법의 돌멩이 던지기"] = {
279989,
279995,
},
["아제로스의 심장 강화"] = {
279991,
280026,
280029,
284183,
},
["심장파멸 저주"] = {
279997,
},
["Kul Tiras: Skip Intro"] = {
279998,
},
["의식 수행: 1단계"] = {
280005,
},
["의식 수행: 2단계"] = {
280006,
},
["드러스트 영혼갈무리"] = {
280007,
},
["영혼갈무리 사용"] = {
280008,
},
["불꽃으로 담금질한 외갑"] = {
280009,
},
["복지부동"] = {
280014,
280169,
280170,
},
["다리 후리기"] = {
280016,
280182,
280184,
280187,
},
["군마의 무용"] = {
280017,
280189,
280191,
280192,
},
["뒤틀린 마법"] = {
280018,
280198,
352027,
352033,
363239,
},
["Cancel Shredder Summon"] = {
280019,
},
["장막의 덧옷"] = {
280020,
280199,
280200,
280201,
},
["무리정령"] = {
280021,
280203,
280205,
},
["절박한 힘"] = {
280022,
280207,
280208,
},
["영광의 순간"] = {
280023,
280209,
280210,
311203,
311206,
311207,
311209,
311302,
311303,
327193,
393899,
},
["방망이질 오라"] = {
280030,
},
["Remove Brutosaur Food and Grant Kill Credit"] = {
280038,
280054,
280055,
},
["하강용 밧줄 - 위로"] = {
280042,
},
["Rappelling Rope Beam"] = {
280043,
},
["Snake Statue [DNT]"] = {
280045,
},
["브루토사우루스에게 원시 수박 먹이기"] = {
280050,
},
["브루토사우루스에게 뱀 꼬치구이 먹이기"] = {
280051,
},
["한파의 청량석"] = {
280053,
},
["시간의 메아리"] = {
280057,
281224,
281225,
281629,
435263,
},
["깊은벼림 강철판"] = {
280058,
},
["검은바위 강철판"] = {
280059,
},
["악취나는 사지"] = {
280061,
297575,
297580,
},
["쥐수염 복덩이"] = {
280064,
},
["토끼 부적"] = {
280065,
},
["깡총걸음 콜라"] = {
280070,
},
["곡물바삭 바"] = {
280071,
},
["박하껌"] = {
280073,
},
["\"건강한\" 과자"] = {
280074,
},
["코르크론 강철의 별"] = {
280075,
280076,
},
["종 중지"] = {
280077,
},
["등불 중지"] = {
280078,
},
["피 중지"] = {
280079,
},
["벼리지 않은 방어구"] = {
280080,
},
["버려진 인장"] = {
280081,
},
["마른나무껍질 징"] = {
280084,
280086,
},
["Firelands Lava Visual DNT"] = {
280090,
},
["기술자의 손길이 닿은 망원경"] = {
280091,
},
["먹이기"] = {
280093,
298707,
302648,
317008,
322350,
},
["아제로스의 심장 아이템 레벨 증가"] = {
280094,
295717,
295720,
},
["탈란지의 징벌로 순간이동"] = {
280096,
},
["Ping Vulpera Boss Fight Allies - Start Fight"] = {
280099,
},
["켈시 도착"] = {
280103,
},
["추적 주문"] = {
280105,
},
["영혼결속 안개"] = {
280106,
281123,
297160,
},
["퀘스트"] = {
280108,
292255,
292256,
292257,
292258,
292259,
292699,
292710,
292858,
292859,
292866,
292867,
295597,
295632,
295633,
295635,
295636,
295924,
295925,
295926,
296487,
296488,
296489,
296490,
296491,
296606,
296607,
296608,
296609,
296610,
296699,
296703,
296710,
296711,
296906,
296907,
296908,
304858,
304874,
304892,
304958,
304960,
304961,
304962,
304963,
304964,
304965,
304990,
305077,
305078,
305079,
305080,
305081,
305589,
305910,
306647,
306649,
306650,
306651,
306658,
306669,
307246,
307247,
307248,
307249,
307841,
308399,
309565,
309663,
309735,
309788,
310027,
310384,
310460,
387574,
398564,
398565,
398567,
398568,
398569,
398570,
405128,
405129,
405130,
405132,
405133,
405135,
456530,
},
["추적 플래그"] = {
280114,
1260255,
},
["버려진 감옥 열쇠"] = {
280118,
280124,
},
["코보르크 의상"] = {
280121,
},
["전투 종결자"] = {
280128,
280211,
280212,
},
["8.0 Fishmonger - Fish and Scroll"] = {
280129,
},
["길들인 매"] = {
280130,
},
["켈시 소환"] = {
280131,
311852,
},
["몰로크 모자"] = {
280133,
},
["섬광불꽃주"] = {
280134,
},
["무쇠의 날개"] = {
280135,
280136,
},
["세스락 대포 소환"] = {
280145,
},
["사막 길잡이"] = {
280151,
},
["심장파멸 두루마리"] = {
280152,
280158,
},
["붕붕이"] = {
280157,
},
["Council of Captains Intro Conversation"] = {
280162,
},
["폭탄폭탄 포화"] = {
280163,
280662,
280663,
280984,
282825,
},
["버들 부적"] = {
280164,
280171,
289319,
289320,
289327,
},
["잠시 드리우면 소각하는 서슬톱"] = {
280168,
},
["자동 자기소작기"] = {
280172,
},
["신경계 전깃불 축전기"] = {
280174,
},
["상대적 대상 표준화 장치"] = {
280178,
},
["잔해 생성"] = {
280179,
280180,
469300,
469323,
},
["개인용 흡수로봇"] = {
280181,
280660,
280661,
},
["꼬마 공성 탑"] = {
280185,
},
["꼬마 전쟁 기계"] = {
280188,
},
["장난감 공성 탑"] = {
280190,
},
["Cosmetic - SitGround and Drink Breakable (Vulpera Gourd)"] = {
280194,
},
["장난감 전쟁 기계"] = {
280196,
},
["그랄의 부름호로 순간이동"] = {
280215,
},
["아제라이트 줍기"] = {
280216,
},
["아제라이트로 강화된 아이템 재설정"] = {
280220,
},
["보랄러스 항구로 순간이동"] = {
280222,
},
["깨끗한 새 소환"] = {
280225,
},
["잔달라 항구로 순간이동"] = {
280228,
289902,
293685,
},
["Dummy [DNT]"] = {
280230,
319121,
321423,
413019,
1284128,
1284181,
1284760,
1284761,
1284762,
1284763,
1284764,
1284765,
1284766,
1284767,
1284768,
1284769,
1284770,
1284771,
1284772,
1284773,
1284774,
1285703,
1302798,
1302799,
},
["깨끗한 새"] = {
280239,
},
["효율적 종말"] = {
280267,
280268,
280269,
},
["분노의 강타 연마"] = {
280270,
383854,
},
["사술소시지"] = {
280271,
280276,
},
["폭죽 쏘기"] = {
280277,
280278,
},
["활력의 오라"] = {
280279,
},
["심장파멸 사술소시지"] = {
280282,
},
["등 뒤의 단도"] = {
280284,
280285,
280286,
},
["빠른 복수"] = {
280288,
280289,
280290,
280291,
},
["Sailor Interact"] = {
280300,
},
["Send Event - Meerah + Kiro Leave Vorrik's Sanctum"] = {
280305,
},
["우움굿 의식용 북"] = {
280308,
},
["위습 제거"] = {
280309,
},
["버들 강아지 만들기"] = {
280310,
},
["Council of Captains Outro Conversation"] = {
280314,
280341,
280342,
},
["Don't Stalk Me"] = {
280315,
280318,
280319,
280339,
280343,
280344,
},
["Nathaniel Test FullScreen FX"] = {
280316,
},
["Garrote - Silence"] = {
280322,
},
["폭발자 5000"] = {
280327,
280328,
280329,
},
["새끼 해비늘"] = {
280331,
},
["혈석 땅굴벌레"] = {
280332,
},
["흥흥이"] = {
280333,
},
["꼬마 사향몸통"] = {
280334,
},
["새끼 바닷물비늘"] = {
280335,
},
["새끼 쿤총"] = {
280336,
},
["시린빛 파도질주자"] = {
280337,
},
["보루카르 흡혈거미"] = {
280338,
},
["Vulpera Kid - Helmet"] = {
280349,
},
["Conversation: Into the Dunes"] = {
280354,
},
["영혼 고문대"] = {
280358,
},
["유령 빙의"] = {
280360,
},
["유령 빙의 제거"] = {
280364,
},
["전장의 동지"] = {
280366,
280376,
417887,
},
["Kill Credit: Event Complete"] = {
280374,
},
["Akunda's Bite Cluster Credit (DNT)"] = {
280377,
},
["Akunda's Bite Cluster Visual (DNT)"] = {
280379,
},
["천둥 작렬"] = {
280380,
280383,
280384,
386410,
389313,
390745,
},
["압력 축적"] = {
280385,
},
["유령 빙의 광선"] = {
280388,
},
["Cosmetic - Void Tendrils"] = {
280390,
},
["고기칼"] = {
280392,
},
["오우, 좀 출 줄 아는 분인가?"] = {
280401,
280535,
280537,
280538,
},
["피의 의례"] = {
280407,
280408,
280409,
},
["무리 선동자"] = {
280410,
280411,
280412,
280413,
},
["마그하르 오크의 유산"] = {
280416,
},
["검은무쇠의 유산"] = {
280417,
},
["아제라이트 연사"] = {
280418,
280437,
280612,
280613,
288144,
288145,
},
["검은 모루 수리"] = {
280420,
},
["분쇄의 공포"] = {
280422,
281439,
351117,
351118,
357886,
},
["구울 괴수"] = {
280428,
},
["소용돌이치는 모래"] = {
280429,
280432,
280433,
366091,
366092,
366097,
},
["아제로스의 심장 방출"] = {
280431,
},
["드러스트 왕의 파멸"] = {
280434,
280435,
280445,
280446,
},
["Ping Cogbutton"] = {
280438,
},
["수평선에 닿은 배"] = {
280448,
280449,
},
["미끄러짐의 멋짐"] = {
280456,
},
["진정한 프리스타일"] = {
280457,
},
["미끄러운 경사로"] = {
280458,
},
["Teleport to the Wind's Redemption (Deck)"] = {
280459,
},
["조화의 구슬"] = {
280461,
280490,
},
["신성한 물결"] = {
280462,
},
["글레이브 운반"] = {
280464,
},
["마력 설정"] = {
280465,
},
["연습 경기"] = {
280466,
},
["Last Stand: Krennan Aranas Guardian Aura - Bug fix WOW8-28953"] = {
280468,
},
["밴시의 비명호 필요"] = {
280477,
},
["마력 0으로 설정"] = {
280479,
},
["Quest RP"] = {
280480,
},
["패 돌리기"] = {
280487,
},
["예리한 수리검"] = {
280488,
},
["주렁주렁 트로그 숫자"] = {
280498,
},
["Drag Race Credit"] = {
280499,
},
["엄브릭의 출현"] = {
280511,
},
["와리가리"] = {
280515,
},
["해로운 쐐기"] = {
280521,
},
["불길한 징표"] = {
280523,
},
["닥쳐오는 공포"] = {
280525,
280526,
},
["World - Generic (Cut to Black - 5 seconds)"] = {
280527,
},
["쿨 티란 잔 들기"] = {
280529,
},
["엄브릭 순간이동"] = {
280536,
},
["강화된 가죽"] = {
280541,
},
["사뿐걸음 안창"] = {
280542,
},
["접은 강철 판금"] = {
280543,
},
["용수철식 쐐기"] = {
280544,
280545,
},
["매혹의 룬"] = {
280546,
},
["무지개껍질 펜던트"] = {
280547,
},
["주의 적 공격"] = {
280548,
},
["수용의 비약"] = {
280549,
},
["생명력 설정 (30%-55% 무작위)"] = {
280552,
},
["튼튼한 판금 갑옷"] = {
280553,
},
["티탄의 기록"] = {
280555,
280708,
280709,
},
["레이저 매트릭스"] = {
280559,
280702,
280703,
280705,
280706,
280707,
},
["Abyssal Scepter Preview"] = {
280562,
},
["마력 색상 덮어쓰기"] = {
280563,
},
["상어밥아 먹자, 꽉꽉꽉꽉"] = {
280564,
},
["달콤한 보물의 맛"] = {
280566,
281850,
281852,
281986,
},
["시초 재개 배열"] = {
280573,
281237,
},
["하늘방화꾼 죽음"] = {
280575,
280576,
280589,
},
["전장의 영광"] = {
280577,
280778,
280780,
},
["Credit - Bloodfly"] = {
280578,
},
["분노의 복수"] = {
280579,
280785,
280787,
280788,
},
["하나된 힘"] = {
280580,
280848,
281959,
},
["단합된 의지"] = {
280581,
280830,
280837,
},
["전장의 주목"] = {
280582,
280816,
280817,
282724,
},
["소작됨"] = {
280583,
},
["횃불에 불붙이기"] = {
280588,
280590,
280591,
},
["모든 횃불에 불붙이기"] = {
280592,
281061,
},
["횃불 조정"] = {
280593,
280594,
280595,
281039,
},
["실바나스의 결의"] = {
280598,
280806,
280809,
280810,
},
["파도현자 소환"] = {
280599,
280600,
},
["고유함 확인"] = {
280608,
352230,
},
["범람의 치유"] = {
280614,
280615,
390290,
},
["치자용수철 개구리"] = {
280617,
},
["배가 빵빵한 피탐식자"] = {
280618,
},
["해방자의 힘"] = {
280623,
280851,
280852,
},
["강인한 협력"] = {
280625,
280865,
},
["하나된 결의"] = {
280626,
280856,
280858,
},
["전장의 치밀함"] = {
280627,
280854,
280855,
282720,
},
["안두인의 헌신"] = {
280628,
280872,
280874,
280876,
},
["수염밀랍 양초"] = {
280632,
},
["궁시렁묘목"] = {
280635,
},
["쓰레기 광장 특집"] = {
280639,
},
["그린곱 심장정지기"] = {
280640,
},
["표준화 증가"] = {
280653,
},
["표준화 감소"] = {
280654,
},
["전깃불 감줄"] = {
280655,
280846,
280847,
},
["잠.드.소.서."] = {
280656,
},
["9.0 Blacksmithing - Crafted Reagent 08"] = {
280657,
},
["치.유.수.발."] = {
280658,
},
["9.0 Blacksmithing - Crafted Reagent 07"] = {
280659,
},
["달 시전"] = {
280664,
},
["Harbor Cannon Fire Cosmetic"] = {
280665,
280666,
280995,
},
["Harbor Azerite Cannon Fire Cosmetic"] = {
280667,
280668,
281013,
},
["Azerite Kill Credit"] = {
280669,
},
["한물간 철자법 연감 지식"] = {
280670,
},
["야만전사의 철제 갑옷"] = {
280671,
},
["란도이의 치명적인 눈"] = {
280672,
},
["Dungeon Intro"] = {
280680,
280685,
},
["Boss 3 Defeated"] = {
280681,
280686,
},
["Boss 4 Intro"] = {
280682,
280687,
},
["Boss 3 Intro"] = {
280683,
280688,
},
["Boss 4 Defeated"] = {
280684,
280689,
},
["INTERNAL BOT - 2 Minute Drain"] = {
280701,
},
["숨겨진 표창"] = {
280717,
},
["은밀한 기술"] = {
280719,
280720,
281786,
282438,
282439,
282440,
282448,
282449,
282480,
1269560,
1269663,
1305994,
},
["귀환돌이 퇴장"] = {
280726,
},
["바가지껍질"] = {
280727,
},
["꼬집 경"] = {
280728,
},
["광란의 지옥발톱"] = {
280729,
},
["순수심장 군마"] = {
280730,
},
["Legion Legendary - Increase Damage Done"] = {
280737,
},
["Legion Legendary - Reduces Damage Taken"] = {
280738,
},
["Legion Legendary - Increase Healing Done"] = {
280739,
},
["Legion Legendary - Increase Healing Done and Damage Done"] = {
280740,
},
["Legion Legendary - Reduce Damage Taken and Increase Damage Done"] = {
280741,
},
["Backup Spell"] = {
280758,
},
["공성파괴자"] = {
280772,
280773,
},
["Riding Transport"] = {
280781,
},
["Invasion"] = {
280793,
280801,
280802,
280807,
280823,
280826,
280831,
280832,
280838,
280839,
},
["붙이는 중..."] = {
280825,
},
["오그리마 영웅의 전쟁 깃발"] = {
280827,
},
["스톰윈드 용사의 전쟁 깃발"] = {
280828,
},
["회수 중..."] = {
280834,
414438,
414510,
414519,
415332,
415333,
415334,
},
["파괴 공작 중..."] = {
280835,
},
["Ping Summons - Abandon Bombing Run"] = {
280836,
},
["오크의 힘"] = {
280841,
},
["트롤의 힘"] = {
280842,
},
["타우렌의 힘"] = {
280843,
},
["신도레이의 힘"] = {
280845,
},
["Personal Clone Desummon"] = {
280853,
},
["Spinning Dazar'alor Disk Scene"] = {
280857,
},
["인간의 힘"] = {
280866,
},
["나이트엘프의 힘"] = {
280867,
},
["드워프의 힘"] = {
280868,
},
["드레나이의 힘"] = {
280869,
},
["노움의 힘"] = {
280870,
},
["로아의 이야기"] = {
280875,
280878,
280881,
280882,
280883,
280884,
280885,
280886,
280894,
280895,
280896,
280897,
280898,
280899,
280900,
},
["Inv"] = {
280903,
},
["Enter Mole Machine"] = {
280928,
},
["Reverse Cast Ride Seat 1"] = {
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
},
["Barrage Of Many Bombs - Random (DNT)"] = {
280983,
},
["미안해, 친구"] = {
280985,
281414,
},
["[DNT] Gryphon Ride"] = {
280989,
},
["Taloc Effects [DNT]"] = {
281003,
},
["Last Chance at Humanity: Despawn Personal Summons - Extended fix for WOW8-28953 [DNT]"] = {
281009,
},
["[DNT] Azerite Powder Keg"] = {
281011,
},
["[DNT] Keg Drop"] = {
281021,
281022,
},
["잦아드는 분노"] = {
281038,
},
["명망 높은 피벼림 군마"] = {
281044,
},
["Launch Quest (DNT)"] = {
281050,
1242034,
},
["[DNT] Fallhaven Scene"] = {
281051,
281070,
281071,
},
["건너뛰기"] = {
281052,
281550,
281553,
},
["[DNT] Raptari Rider"] = {
281054,
281060,
},
["Despawn Personal Phase: Out Like Flynn"] = {
281062,
},
["[DNT] Brannon is Near"] = {
281072,
},
["뱃사람의 봉화"] = {
281073,
},
["Mariner's Beacon"] = {
281082,
281097,
},
["상급 제어의 부적 사용"] = {
281095,
},
["불안정한 장치"] = {
281104,
},
["Love Heart - Generic"] = {
281108,
},
["[DNT] Return to Play Area"] = {
281111,
281112,
341769,
341772,
342199,
342200,
},
["[DNT] Reset Ping"] = {
281113,
281212,
328163,
387567,
},
["얼라이언스 점령"] = {
281114,
281115,
},
["호드 점령"] = {
281116,
281117,
},
["Mole Machine DNT"] = {
281124,
},
["칼도레이의 영혼"] = {
281126,
422024,
422029,
422032,
428366,
431392,
431394,
431886,
},
["[DNT] Revenant Inactive"] = {
281127,
},
["페소"] = {
281128,
290479,
},
["Hezrel Message to Talanji (DNT)"] = {
281132,
},
["Azerite Wound (DNT)"] = {
281136,
},
["Foolish Endeavors: Quest Abandon [DNT]"] = {
281137,
},
["[DNT]Cancel Cannon Aura"] = {
281138,
},
["Breakable Playing Cards"] = {
281139,
},
["[DNT] Move Quest Abandoned"] = {
281142,
},
["[DNT] Shell Game Match Sound"] = {
281147,
},
["Ettin - Client Scene - DNT"] = {
281148,
},
["Ship Explosions"] = {
281155,
281156,
281163,
},
["PvP Supply Drop Open - Horde Wins"] = {
281158,
},
["PvP Supply Drop Open - Alliance Wins"] = {
281159,
},
["[DNT] Event - Winston Fly In - TSH"] = {
281162,
},
["8.0 PVP - End of Rated Match - Bonus Roll Prompt - Dread Gladiator's Gear"] = {
281164,
285666,
285668,
},
["8.0 PVP - End of Rated Match - Bonus Roll - Dread Gladiator's Gear"] = {
281166,
285665,
285667,
},
["Throw Paper Zeppelin"] = {
281169,
},
["Mission Improbable: Krokk Guardian Aura"] = {
281172,
},
["가시예언자 소환"] = {
281173,
},
["[DNT] Norwington Aura"] = {
281175,
},
["높은산 파수병 소환"] = {
281176,
},
["그훈의 고통"] = {
281181,
},
["Quest Complete: Loaded For Bear"] = {
281183,
},
["Azerite Wound Force Cast (DNT)"] = {
281185,
},
["짐말 소환"] = {
281192,
281193,
},
["명예 깃발"] = {
281194,
281215,
281216,
412524,
},
["[DNT] Ping Witches"] = {
281198,
},
["Force Low LOD (Do Not Translate, No Display)"] = {
281206,
},
["Lil' Siege Tower Attack (DNT)"] = {
281220,
},
["Lil' Siege Tower Focus (DNT)"] = {
281221,
},
["Lil' Siege Tower (DNT)"] = {
281222,
},
["Cosmetic - On Fire (DNT)"] = {
281226,
},
["바나나 무더기"] = {
281227,
},
["커틀라스 수레"] = {
281228,
},
["검은이빨 양조"] = {
281229,
},
["스위트의 만찬"] = {
281230,
},
["안개의 특화"] = {
281231,
},
["Lil' War Machine Attack (DNT)"] = {
281232,
},
["Lil' War Machine Focus (DNT)"] = {
281233,
},
["Lil' War Machine (DNT)"] = {
281234,
},
["[DNT] Transition"] = {
281235,
432571,
444002,
},
["Lil' Siege Tower Pet Death (DNT)"] = {
281236,
},
["빠른 착륙"] = {
281240,
281413,
},
["이국적인 맛"] = {
281241,
},
["Suicide (DNT)"] = {
281243,
},
["[DNT] Use Abilities Check"] = {
281244,
},
["[DNT] Use Abilities Allowed"] = {
281245,
},
["Despawn Spirits"] = {
281246,
},
["[DNT] Cancel Abilities Allowed Aura"] = {
281250,
},
["Can't See Falstad (DNT)"] = {
281251,
281252,
},
["Test Spell Token - Enchantment (DNT)"] = {
281260,
},
["오우거 사절"] = {
281266,
},
["야운골 석유 난로"] = {
281286,
},
["진위 빛의 구체"] = {
281288,
},
["플레이 장면: 해적 후퇴"] = {
281292,
},
["[DNT] The Secret Weapon"] = {
281294,
},
["트로그 변장"] = {
281298,
},
["나는야 호젠"] = {
281302,
},
["해골 원숭이 가면"] = {
281303,
},
["완벽히 익은 바나나 만들기"] = {
281306,
},
["포트"] = {
281309,
281310,
281313,
281498,
},
["Doug Test - Rampage"] = {
281316,
},
["[DNT] Blood Gate Cinematic"] = {
281321,
},
["Cancel Client Scene (DNT)"] = {
281322,
},
["무역풍의 활력"] = {
281329,
},
["장면: 플린과 함께 사라지다 관문 배"] = {
281331,
},
["Deadliest Cache: Hide Sinker"] = {
281333,
},
["In Water"] = {
281334,
},
["Conversation: Post Movie (Tides of War)"] = {
281343,
},
["Trash Event Outro Conversation"] = {
281345,
281346,
},
["Summon Admirer"] = {
281360,
281367,
281368,
},
["Achievement Complete [DNT]"] = {
281363,
315703,
315704,
315705,
315706,
315707,
315708,
316199,
316201,
316202,
316203,
316204,
316205,
316206,
316207,
316208,
316209,
316332,
316333,
317515,
317516,
317517,
317518,
317519,
1228445,
1228447,
1228452,
1228459,
1228466,
1229079,
1229080,
1229161,
1229163,
1229164,
1229398,
1229399,
1229400,
1229401,
1229404,
1229410,
1229411,
1229413,
1229415,
1229417,
1229419,
1229420,
1229428,
1229429,
1229431,
1229434,
1229435,
1229436,
1229438,
1229439,
1229440,
1229471,
1229701,
1229710,
1229712,
1230561,
1230562,
},
["Player Catcher: Teleport to Stormwind Keep"] = {
281364,
},
["열성 팬"] = {
281372,
},
["On Jaina's Ship"] = {
281378,
},
["Cleanup: Loaded For Bear"] = {
281379,
},
["Farmhand Cleanup"] = {
281380,
},
["Larry Test Polymorph Morag Brute"] = {
281383,
},
["[DNT] Alpha State 0%"] = {
281387,
},
["시간과 대책"] = {
281390,
},
["드러스트 메아리"] = {
281392,
},
["다자알로"] = {
281402,
},
["순간이동: 다자알로"] = {
281404,
289283,
},
["Portal Effect: Boralus"] = {
281405,
283145,
},
["Portal Effect: Dazar'alor"] = {
281406,
283546,
},
["Battleboar Cleanup"] = {
281408,
},
["Brug Check"] = {
281417,
},
["Vehicle - Switch to Seat 1"] = {
281427,
},
["[DNT] Phase"] = {
281435,
410914,
410915,
411148,
411151,
465784,
1245120,
1245138,
1253532,
1265126,
1265349,
1283800,
},
["[DNT] Area Trigger 2"] = {
281436,
},
["[DNT] Area Trigger 1"] = {
281437,
},
["[DNT] Cancel Aura - Phase"] = {
281443,
},
["Nothing"] = {
281447,
},
["자애로운 영혼"] = {
281470,
},
["[DNT] Validated Quest Accept"] = {
281471,
},
["[DNT] Send Event Summon Boat"] = {
281477,
},
["[DNT] Malfurion Arrival"] = {
281478,
},
["Fade to Black INSTANT"] = {
281479,
},
["[DNT] Boat to Fate's End Exclusion Aura"] = {
281480,
},
["[DNT] Boat to Fate's End Exclusion Aura Cancel and Update"] = {
281481,
},
["잔향"] = {
281482,
},
["Client Scene - DNT"] = {
281485,
281486,
281505,
},
["[DNT] Escape Fate's End"] = {
281487,
},
["[DNT] Clear Quest"] = {
281489,
1247659,
1251769,
1252221,
},
["Target Nearest Critter"] = {
281502,
},
["울디르 통제 지점 - 01"] = {
281523,
},
["울디르 통제 지점 - 02"] = {
281524,
},
["울디르 통제 지점 - 03"] = {
281525,
},
["Launch Quest Aura"] = {
281530,
281531,
285139,
349791,
},
["[DNT] Viq'Goth Attack Scene"] = {
281533,
},
["말머리"] = {
281535,
281536,
1232168,
1232306,
1232307,
1232308,
},
["[DNT] Trogg Attack Scene"] = {
281537,
},
["[DNT] Trogg Defeat Scene"] = {
281538,
},
["[DNT] Play RTC: SLC"] = {
281540,
281612,
},
["효율 개선"] = {
281543,
281797,
},
["란도이의 철저"] = {
281544,
281545,
},
["란도이의 강림"] = {
281546,
},
["리쇼크의 위대한 장치"] = {
281547,
},
["시체 수레"] = {
281554,
},
["분쟁 중 아님"] = {
281561,
},
["Zul Spawn"] = {
281562,
},
["Training Dummy - Troll Female Mask"] = {
281565,
},
["[DNT] The Start of Something Good"] = {
281569,
},
["Elric Whalgrene Spawn (DNT)"] = {
281571,
},
["[DNT] Carrying Azerite"] = {
281572,
},
["[DNT] Interact"] = {
281575,
283855,
283856,
283857,
283858,
283859,
285447,
285449,
285450,
285456,
285458,
286153,
432693,
432862,
434322,
434325,
434327,
434330,
434627,
434628,
434630,
454561,
454562,
454563,
454565,
454566,
455218,
455355,
455358,
455365,
461454,
462497,
1307011,
1307260,
},
["격전의 아제로스 길잡이 배우기"] = {
281577,
284751,
},
["Blood Screen Effect"] = {
281578,
},
["Clear the Deck"] = {
281579,
},
["Start Shell Game [DNT]"] = {
281580,
},
["추가 중"] = {
281581,
336124,
417162,
417164,
417165,
417169,
456535,
456550,
456551,
456552,
456553,
456554,
456555,
456556,
456557,
456558,
456559,
456560,
456561,
456957,
456958,
456959,
456960,
456962,
456963,
456965,
456966,
456967,
456969,
456970,
456971,
456972,
456979,
456980,
456981,
456982,
456983,
456984,
456987,
456988,
456989,
456990,
456991,
456993,
456994,
456995,
456996,
456997,
456998,
456999,
457001,
457002,
457003,
457004,
457005,
457006,
457007,
457008,
464659,
464725,
464726,
464727,
474559,
474561,
474562,
474563,
474572,
474573,
474574,
474576,
474577,
474578,
474579,
474580,
474581,
474582,
474583,
474584,
474585,
474586,
474587,
474588,
474589,
474590,
474591,
474592,
474593,
474594,
474595,
474596,
474599,
474600,
474601,
474605,
474606,
474607,
474608,
474609,
474610,
474611,
474612,
474613,
474614,
474615,
474616,
474617,
474618,
474619,
474620,
474621,
474622,
474623,
474624,
474625,
474626,
474627,
474628,
474629,
1224959,
1224961,
1224962,
1224963,
1224964,
1224965,
1224967,
1224968,
1224970,
1224972,
1224973,
1224974,
1224978,
1224979,
1224981,
1224982,
1224983,
1224985,
1224988,
1224989,
1224990,
1224991,
1224993,
1224994,
1224995,
1224996,
1224998,
1225000,
1225001,
1225061,
1225062,
1225063,
1225064,
1225065,
1225066,
1225067,
1225068,
1225069,
1225070,
1225072,
1225073,
1225076,
1225077,
1225079,
1225080,
1225081,
1225082,
1225083,
1225084,
1225085,
1225087,
1225088,
1225089,
1225090,
1225091,
1225092,
1225093,
1248523,
1248525,
1248526,
1248527,
1248529,
1248531,
1248532,
1248551,
1248552,
1248553,
1248554,
1248555,
1248556,
1248557,
1248558,
1248559,
1248560,
1248561,
1248562,
1248564,
1248565,
1248566,
1248577,
1248578,
1248579,
1248580,
1248581,
1248582,
1248583,
1248584,
1248585,
1248586,
1248587,
1248588,
1248589,
1248590,
1248591,
1248592,
1248593,
1248594,
1256170,
1261812,
1261816,
1261817,
1261818,
1262069,
1262070,
1262071,
1262072,
1262113,
1262186,
1262188,
1262189,
1262268,
1262270,
1262271,
1262272,
1283695,
1288603,
1288604,
1288605,
1288606,
1288609,
1288610,
1288611,
1288612,
1288613,
1288614,
1288615,
1288616,
1288617,
1288618,
1288619,
1288620,
1314571,
1314982,
1315161,
1315163,
1315173,
1315184,
1315186,
1315188,
},
["그런트 영입"] = {
281582,
},
["Nazmir Stairs Scene"] = {
281583,
},
["BFA Launch Patch Magni Quest Launch"] = {
281585,
},
["호드 도끼 투척병"] = {
281594,
281596,
},
["공연 종료!"] = {
281601,
281602,
281603,
},
["끝없이 솟은 탑"] = {
281613,
},
["Ping Priscilla Outro"] = {
281622,
},
["Carry Goat (DNT)"] = {
281628,
},
["Drop Goat (DNT)"] = {
281630,
281631,
},
["바텐더"] = {
281632,
},
["Anduin Throne Sit"] = {
281643,
},
["타고난 전투 정수"] = {
281648,
281727,
281728,
281729,
281730,
281737,
281740,
281741,
281742,
281743,
281750,
281751,
281752,
281753,
281754,
281765,
281766,
281767,
281768,
281769,
281770,
281771,
281772,
281773,
281774,
283435,
283436,
283437,
283438,
283439,
283446,
283447,
283448,
283449,
283450,
283479,
283480,
283481,
283482,
283483,
283484,
283485,
283486,
283487,
283488,
285997,
286066,
286067,
286068,
286069,
296822,
306009,
306014,
306016,
306017,
306018,
306029,
306030,
306031,
306032,
306033,
306039,
306040,
306041,
306042,
306043,
306049,
306050,
306051,
306052,
306053,
306059,
306060,
306061,
306062,
306063,
308248,
308269,
309909,
309910,
309911,
309912,
309913,
309919,
309920,
309921,
309922,
309923,
309940,
309941,
309942,
309943,
309944,
},
["[DNT] Send Event"] = {
281650,
287587,
289504,
299684,
299691,
305376,
311606,
315059,
318302,
318304,
320710,
320722,
320744,
321151,
321798,
330501,
330535,
332288,
333034,
333195,
333308,
333664,
333849,
334024,
335201,
335781,
340789,
343865,
343879,
343920,
344377,
346473,
359151,
373855,
385681,
404469,
405635,
405636,
417025,
418109,
419461,
420037,
424307,
424309,
430530,
430630,
430955,
431216,
432360,
432456,
432553,
434393,
434498,
434881,
434915,
435013,
436042,
436046,
443646,
443941,
446754,
448240,
455383,
461485,
461491,
464982,
466046,
468118,
469245,
470234,
472001,
472606,
472607,
472673,
472877,
473830,
473907,
474660,
474673,
1224550,
1225417,
1226812,
1227915,
1227933,
1228160,
1231369,
1231457,
1231461,
1231464,
1234327,
1234349,
1236930,
1237311,
1241824,
1242506,
1242667,
1242888,
1251333,
1252426,
1259080,
1259081,
1261269,
1261270,
1261271,
1261272,
1261273,
1261274,
1264119,
1264759,
1265124,
1265757,
1266769,
1270269,
1277660,
1277678,
1277746,
1277834,
1278234,
1281424,
1281425,
1281427,
1281428,
1281429,
1282222,
1285920,
1289668,
1293761,
1293999,
1296488,
1296524,
1297410,
1318288,
1323977,
},
["얼라이언스 보병"] = {
281653,
281656,
},
["얼라이언스 소총병"] = {
281658,
281660,
},
["얼라이언스 사제"] = {
281662,
281664,
},
["얼라이언스 기사"] = {
281666,
281668,
},
["병력 영입"] = {
281669,
},
["[DNT] Finale Summons"] = {
281673,
281674,
281675,
281676,
281677,
281678,
281679,
281680,
281682,
281683,
281684,
281685,
281686,
281687,
281688,
281805,
},
["Cosmetic Scene - Ships Attacking Daelin's Gate"] = {
281681,
},
["은빛 성기사단 허수아비"] = {
281695,
},
["Fail Quest \"Cities in Dust\" [DNT]"] = {
281701,
},
["휘몰아치는 폭풍의 방벽"] = {
281702,
},
["Zul Jump Pad Visual [DNT]"] = {
281703,
},
["전쟁나락 정수"] = {
281708,
281731,
281732,
281733,
281734,
281745,
281746,
281747,
281748,
281749,
281755,
281756,
281757,
281758,
281759,
281760,
281761,
281762,
281763,
281764,
281775,
281776,
281777,
281778,
281779,
283452,
283453,
283454,
283456,
283457,
283463,
283464,
283465,
283466,
283467,
283468,
283469,
283470,
283471,
283472,
283473,
283474,
283475,
283477,
283478,
286022,
286024,
286070,
286071,
286072,
286073,
286074,
288770,
288771,
306013,
306019,
306021,
306022,
306023,
306034,
306035,
306036,
306037,
306038,
306044,
306045,
306046,
306047,
306048,
306054,
306055,
306056,
306057,
306058,
306064,
306065,
306066,
306067,
306068,
306104,
306105,
309914,
309915,
309916,
309917,
309918,
309924,
309925,
309926,
309927,
309928,
309945,
309946,
309947,
309948,
309949,
311093,
311094,
},
["트릴리움 정동석 사망 추적기"] = {
281709,
},
["Force Cast Fail State Spells [DNT]"] = {
281710,
},
["죽음의 날붙이"] = {
281711,
281712,
},
["죽음의 보상"] = {
281713,
},
["더러운 담즙"] = {
281720,
281721,
},
["바닷바람 지팡이"] = {
281723,
281724,
},
["선장의 먼지검사장갑"] = {
281725,
},
["닻 사슬 요대"] = {
281726,
},
["잠 못 드는 발"] = {
281735,
281736,
281738,
281739,
281744,
},
["Flask of Invisibility (DNT)"] = {
281790,
},
["정밀 모듈"] = {
281791,
},
["반복 축전기"] = {
281792,
},
["Play Music (DNT)"] = {
281793,
290710,
290713,
290715,
290716,
291105,
294681,
318226,
318229,
318230,
318231,
318232,
359038,
369013,
373278,
388457,
407783,
413384,
413389,
413390,
425238,
464260,
},
["효율화 장치"] = {
281794,
},
["적응 회로"] = {
281795,
},
["\"Cities in Dust\" Quest Accept [DNT]"] = {
281811,
},
["Under Cover of Darkness/The Imposter: Mod Stealth Level [DNT]"] = {
281836,
},
["무역풍"] = {
281841,
281842,
281843,
281844,
},
["Bwonsamdi's Great Day"] = {
281848,
},
["Root & Ignore Gravity [DNT]"] = {
281855,
},
["Bounds"] = {
281859,
},
["Boulder"] = {
281860,
281861,
281862,
281863,
},
["[DNT] Death Trigger"] = {
281867,
281869,
},
["7.0 Artifacts - Warlock Order Formation - Start Scenario - Backup Area Trigger Teleport [DNT]"] = {
281868,
},
["비행 조련사의 호루라기 강화: 격전지"] = {
281872,
},
["Test Pet"] = {
281878,
},
["Blood Troll Cannibalize (DNT)"] = {
281885,
},
["흉포한 검은색 전투 밤호랑이"] = {
281887,
},
["흉포한 흰색 전투 밤호랑이"] = {
281888,
},
["흉포한 흰색 해골군마"] = {
281889,
},
["흉포한 검은색 해골군마"] = {
281890,
},
["_JKL - Mod Stat Test [DNL]"] = {
281896,
},
["그리젝 로켓 도약기"] = {
281901,
281902,
281917,
281920,
281921,
281922,
},
["아제라이트 폭약"] = {
281906,
283371,
454437,
454438,
454439,
},
["Taunt Proc Aura"] = {
281908,
},
["숨겨진 물고기"] = {
281910,
345099,
},
["살의의 휘둘러치기"] = {
281913,
281914,
},
["어둠해안 대기열 등록"] = {
281915,
},
["사냥의 그림자"] = {
281919,
},
["겁나 영웅적인 착지"] = {
281923,
},
["비행선 불태우기"] = {
281924,
},
["날씨 제거"] = {
281929,
},
["치명적인 매복"] = {
281932,
},
["화난 고릴라"] = {
281938,
},
["치보 운반 중"] = {
281941,
281945,
},
["이유 있는 무모함"] = {
281942,
},
["로봇 교란기"] = {
281944,
281947,
286455,
290091,
},
["치보 내려놓기"] = {
281946,
},
["송사리 진공청소로봇 - 물고기 생성"] = {
281948,
},
["맹렬한 탄환"] = {
281949,
},
["문명인의 따귀"] = {
281950,
},
["깊은수심 심연 미끼"] = {
281953,
293394,
},
["테러닥스 활강"] = {
281954,
},
["FX - Test - Mind Blast + Stun"] = {
281957,
},
["FX - Test - Mind Blast + Stun (5 sec)"] = {
281958,
},
["독성 복어"] = {
281964,
281976,
281977,
281988,
},
["지뢰 해체"] = {
281966,
},
["애태우는 불꽃"] = {
281980,
281981,
281982,
281989,
281992,
281995,
},
["피라냐 회오리"] = {
281983,
281984,
281985,
281990,
281996,
},
["복어 독"] = {
281993,
},
["치보 부상"] = {
281994,
},
["Player Cover Aura - Heal Ping"] = {
281997,
},
["몰아치는 치유"] = {
281998,
284505,
},
["Erics Test"] = {
282000,
},
["[DNT] Despawn and Slow Fall"] = {
282006,
282008,
},
["너덜너덜"] = {
282010,
},
["전투 재참가"] = {
282015,
},
["온누리에 사랑의 화살을"] = {
282024,
282027,
},
["보조 무기 강타"] = {
282028,
},
["니우짜오의 강철 발굽"] = {
282029,
},
["다면 강타"] = {
282030,
284028,
284064,
284065,
284066,
284067,
284068,
284069,
284074,
285672,
285818,
286995,
287308,
287310,
287312,
287314,
287943,
290069,
290070,
},
["안개의 불길"] = {
282031,
288639,
},
["적개심의 고리"] = {
282032,
284146,
284656,
284668,
290308,
},
["옥룡"] = {
282033,
284155,
284157,
284159,
290721,
},
["불덩이 투척"] = {
282034,
},
["이글거리는 불사조"] = {
282040,
},
["정신 투영"] = {
282048,
284173,
284174,
284425,
284426,
284427,
284428,
},
["비노출"] = {
282070,
},
["천상의 타격망치"] = {
282074,
282077,
287439,
},
["Philip Carter Tracey - Send Event"] = {
282075,
},
["빛의 화신"] = {
282078,
282091,
},
["로아의 서약"] = {
282079,
282080,
},
["탈의의 일격"] = {
282081,
},
["야수의 연계"] = {
282082,
289556,
},
["야수의 강타"] = {
282083,
283078,
},
["부패한 점액"] = {
282084,
306806,
306807,
326176,
},
["자동폭파기계 9000"] = {
282086,
282123,
282125,
286694,
377676,
377680,
383995,
383996,
},
["복수의 망치"] = {
282092,
282096,
282097,
282108,
282127,
282132,
},
["홀딱폭풍"] = {
282099,
282100,
282101,
282102,
282103,
},
["주기적인 화염 피해"] = {
282106,
},
["파쿠의 분노"] = {
282107,
282109,
282118,
282827,
283690,
},
["영웅 변신: 역병 기사"] = {
282111,
},
["끈질긴 복수"] = {
282112,
},
["잠입"] = {
282119,
303381,
303398,
307002,
327354,
360337,
440319,
},
["대체 동력 회복"] = {
282120,
},
["누더기골렘의 격노"] = {
282122,
},
["Carry Sack (Peasant)"] = {
282130,
},
["엄습하는 사술"] = {
282135,
282136,
283193,
290572,
290573,
290610,
},
["애태우는 사향"] = {
282137,
},
["유혹적인 제안"] = {
282138,
},
["나 벌써 배고파"] = {
282141,
},
["관능적인 구애"] = {
282145,
},
["부식 역병"] = {
282146,
322490,
322491,
322492,
329112,
329116,
341565,
},
["파괴 대포"] = {
282153,
282182,
283004,
287851,
287890,
288166,
289928,
290502,
290704,
},
["천상의 공성파괴자"] = {
282154,
},
["공크의 분노"] = {
282155,
282830,
290700,
},
["공허의 돌"] = {
282158,
284684,
284716,
285885,
286764,
286765,
286766,
287240,
},
["폭풍우 소환기"] = {
282162,
284569,
284597,
285884,
286748,
286749,
287233,
291370,
291376,
291441,
291453,
},
["사악한 전투원의 명주 팔보호구"] = {
282164,
282165,
282166,
},
["사악한 전투원의 명주 허리띠"] = {
282168,
282169,
282170,
},
["심해의 삼지창"] = {
282171,
283088,
284768,
284769,
285883,
286688,
286689,
286690,
287237,
},
["WA Carry Log Stack (Upper Body Anim Kit)"] = {
282172,
},
["칼도레이 파수꾼"] = {
282173,
282274,
},
["사악한 전투원의 명주 바지"] = {
282175,
282176,
282177,
},
["반향의 내려치기"] = {
282179,
282180,
289055,
311116,
372971,
372973,
},
["반향의 울림"] = {
282181,
},
["역병 폭탄 파괴"] = {
282189,
},
["초원자 추적 미사일"] = {
282190,
282212,
282213,
282215,
},
["사악한 전투원의 명주 손모아장갑"] = {
282191,
282192,
282193,
},
["사악한 전투원의 명주 장화"] = {
282194,
282195,
282196,
},
["역병 폭탄 운반"] = {
282197,
282232,
313308,
},
["파도의 물약"] = {
282198,
},
["뾰족이 소환"] = {
282200,
},
["Abomination In Combat Spells"] = {
282201,
},
["사악한 전투원의 명주 망토"] = {
282204,
282275,
282276,
},
["솟구치기"] = {
282205,
287441,
},
["폭풍우의 물약"] = {
282219,
},
["Pandaria Human Peasant Box Carry"] = {
282221,
},
["폭풍의 물약"] = {
282224,
},
["Grant Abomination In Combat Spells"] = {
282226,
},
["Abomination Out of Combat Spells"] = {
282231,
},
["어둠파도 작살"] = {
282234,
282239,
282240,
},
["우끼끼찌릿봇 3000"] = {
282236,
282247,
},
["WA Carry Bomb Thunder Hold New Peasant"] = {
282237,
},
["역병 폭탄 던지기"] = {
282238,
341407,
},
["우끼끼찌릿찌릿"] = {
282243,
},
["광산 수레 밀기"] = {
282244,
},
["Drew's Test Spell"] = {
282246,
},
["칼도레이 궁수"] = {
282251,
282267,
},
["칼도레이 사냥꾼"] = {
282253,
282273,
},
["가지의 드루이드"] = {
282256,
282272,
},
["포세이큰 연금술사"] = {
282258,
282279,
},
["포세이큰 창기병"] = {
282260,
282280,
},
["포세이큰 죽음경비병"] = {
282262,
282282,
},
["포세이큰 저격수"] = {
282265,
282283,
},
["Keeper of the Grove Out of Combat Spells"] = {
282266,
},
["Keeper of the Grove In Combat Spells"] = {
282268,
},
["문글레이브"] = {
282269,
282271,
286274,
},
["사악한 전투원의 활"] = {
282277,
282278,
282281,
},
["영웅 변신: 숲의 수호자"] = {
282284,
},
["사악한 전투원의 쇠사슬 손목보호대"] = {
282287,
282288,
282289,
},
["사악한 전투원의 쇠사슬 허리보호대"] = {
282290,
282291,
282292,
},
["어둠파도 구체"] = {
282294,
282295,
},
["Abominable Enrage Ready"] = {
282297,
},
["칼도레이 키메라 소환"] = {
282300,
},
["칼도레이 키메라"] = {
282301,
282304,
},
["사악한 전투원의 쇠사슬 다리보호구"] = {
282302,
282303,
282305,
},
["사악한 전투원의 쇠사슬 건틀릿"] = {
282306,
282307,
282308,
},
["사악한 전투원의 쇠사슬 발보호대"] = {
282309,
282310,
282311,
},
["사악한 전투원의 가죽 손목보호대"] = {
282312,
282313,
282314,
},
["사악한 전투원의 가죽 허리보호대"] = {
282318,
282319,
282320,
},
["사악한 전투원의 가죽 다리보호구"] = {
282321,
282322,
282323,
},
["사악한 전투원의 가죽 건틀릿"] = {
282324,
282325,
282326,
},
["사악한 전투원의 가죽 발보호대"] = {
282327,
282328,
282329,
},
["옭아매는 뿌리"] = {
282332,
},
["연막탄 주머니"] = {
282333,
282350,
},
["연막탄 정리"] = {
282335,
},
["바다 거인 변신"] = {
282336,
287619,
},
["사악한 전투원의 직감 지팡이"] = {
282343,
282344,
282345,
},
["그런트 수호자"] = {
282348,
},
["Transform Visual"] = {
282352,
298529,
},
["Abomination: Summon Vehicle"] = {
282355,
},
["함포 사용"] = {
282357,
},
["압력 방출"] = {
282362,
301552,
301556,
301569,
473245,
},
["프라우드무어 그리핀 소환"] = {
282366,
282369,
},
["Proudmore Gryphon - Exit at Ship"] = {
282367,
},
["미리암의 경이로운 명약"] = {
282368,
},
["영웅 변신: 누더기골렘"] = {
282374,
},
["Proudmore Gryphon - Exit at Target"] = {
282375,
},
["Cosmetic - Ice Bridge"] = {
282376,
},
["격노한 고릴라"] = {
282379,
},
["맹렬한 고릴라"] = {
282380,
},
["파수꾼의 글레이브"] = {
282381,
284213,
290163,
290164,
290174,
},
["나가 마녀 변신"] = {
282383,
},
["마크루라 변신"] = {
282385,
287686,
},
["무광 작렬"] = {
282386,
283524,
},
["해적 집게발 변신"] = {
282387,
287613,
},
["여사냥꾼"] = {
282388,
},
["서보 발톱"] = {
282393,
282394,
},
["철 기여"] = {
282396,
282455,
282457,
282461,
282492,
282501,
282529,
282971,
},
["목재 기여"] = {
282397,
282456,
282458,
282462,
282496,
282503,
282531,
282972,
},
["죽음의 발소리"] = {
282399,
282412,
},
["노움 역장"] = {
282401,
},
["불꽃 파동"] = {
282406,
282408,
284283,
289226,
289228,
289232,
289233,
},
["Combat Phase Aura"] = {
282421,
353039,
},
["폭풍 비늘"] = {
282422,
282436,
283678,
283687,
},
["잘 익은 녹색 양배추"] = {
282426,
},
["냠냠 채소"] = {
282429,
},
["엄습하는 의심"] = {
282432,
282437,
287762,
322262,
327474,
336581,
1271463,
},
["병력 훈련"] = {
282445,
284910,
},
["킴불의 분노"] = {
282446,
282447,
282597,
282834,
283500,
283508,
283691,
290617,
},
["심지 짧은 폭탄 로봇 소환"] = {
282460,
282554,
282555,
282556,
},
["Shadowy Ghost Visual State, Purple"] = {
282464,
299145,
},
["Synchronous Thread - Aura"] = {
282465,
},
["부두 주술 작렬"] = {
282467,
282468,
282469,
282471,
},
["물마루호 그리핀 소환"] = {
282470,
282600,
},
["Wavecrest Gryphon - Exit at Target"] = {
282472,
282601,
290064,
},
["시간 수선"] = {
282473,
},
["장로의 제단"] = {
282478,
282849,
},
["숲의 포자"] = {
282483,
},
["예리한 마비의 일격"] = {
282484,
284221,
},
["고5급 개량형 표적 허수아비 소환"] = {
282485,
},
["수리검 투척기 소환"] = {
282490,
},
["병력 징발"] = {
282494,
},
["Ping Assassin"] = {
282504,
},
["시간 회귀"] = {
282505,
282506,
},
["덩굴 속박"] = {
282507,
},
["CK Test Heartbeat Buff"] = {
282510,
},
["Miranda's Test Aura"] = {
282512,
},
["시간의 차원문"] = {
282513,
411957,
1220764,
},
["저편의 환영"] = {
282515,
287817,
},
["고5급 숨결"] = {
282516,
},
["공포의 메아리"] = {
282517,
},
["고5급 감^1견 마크 X8.0 소환"] = {
282519,
},
["죽음의 유령"] = {
282523,
282526,
},
["공허 응축"] = {
282524,
},
["발명!"] = {
282525,
282539,
282591,
298196,
298221,
},
["죽음의 권능"] = {
282533,
344625,
344626,
344629,
},
["Synchronous Thread - Mend Rift - Effect"] = {
282534,
294228,
},
["종말의 대리인"] = {
282540,
},
["죽음의 내려치기"] = {
282543,
282544,
},
["죽음의 메아리"] = {
282545,
356367,
},
["Iron Stores - Can Collect"] = {
282550,
},
["공허의 떨림"] = {
282552,
},
["무기고"] = {
282557,
285157,
},
["어둠 전령"] = {
282561,
},
["힘의 약속"] = {
282562,
282566,
287770,
},
["응급 치료 붕대 습득 취소 - 재봉술 없음"] = {
282563,
},
["응급 치료 해독제 습득 취소 - 연금술 없음"] = {
282564,
},
["달의 광기"] = {
282574,
},
["공성 대포 소환"] = {
282575,
318237,
},
["Wood Stores - Can Collect"] = {
282576,
},
["자원 저장고"] = {
282577,
},
["Error - Too Much Wood"] = {
282579,
},
["Summon Siege Cannon - Aura"] = {
282580,
},
["Error - No Wood to Collect"] = {
282581,
},
["일렁이는 화톳불"] = {
282583,
},
["델로르미의 반짝이"] = {
282587,
},
["Summon Siege Cannon - Aura - Cancel"] = {
282593,
},
["Cosmetic - ChannelCastDirected Breakable (With Arcane)"] = {
282595,
},
["제단"] = {
282598,
285156,
},
["역병 폭탄 포화"] = {
282602,
282612,
},
["차원문: 오래된 도붓길"] = {
282603,
},
["불안정한 아제라이트 불꽃"] = {
282604,
},
["솜털을 댄 수세미 습득 취소 - 재봉술 없음"] = {
282606,
},
["시대의 나무"] = {
282607,
},
["영원의 나무"] = {
282608,
},
["기괴한 계시"] = {
282617,
282619,
282623,
},
["종말 목격"] = {
282621,
283540,
291580,
291582,
},
["불안정한 아제라이트 작렬"] = {
282624,
},
["화염 갈기 소환"] = {
282626,
},
["불완전한 형상"] = {
282630,
361934,
362020,
},
["크라그와의 분노"] = {
282633,
282635,
282636,
282683,
284709,
},
["반짝이는 부엉이"] = {
282662,
282663,
},
["Gear Pile Effect"] = {
282665,
},
["잠들지 못하는 자의 서약"] = {
282675,
},
["Unlearn Inscription Recipes - Draenor Inscription Not Learned (DNT)"] = {
282677,
},
["쿨 티란 군마"] = {
282682,
},
["숲 질주"] = {
282687,
},
["삼지창 복원"] = {
282688,
},
["아제라이트 불길"] = {
282691,
},
["Synchronous Thread - Mend Rift - Visual"] = {
282697,
},
["바다의 유물 찾기"] = {
282698,
282712,
282714,
},
["병사 영입"] = {
282701,
282704,
},
["Void Stone Combat Area"] = {
282705,
},
["Breathe Deep Marker Buff"] = {
282707,
},
["크래클블룸의 열기구 소환"] = {
282708,
},
["해적 소굴"] = {
282711,
},
["꽃가루 가스"] = {
282713,
},
["단검 속으로"] = {
282717,
},
["차원문 사용"] = {
282722,
282987,
},
["비행 경로 시험용"] = {
282725,
},
["호드 전쟁 깃발 들기"] = {
282732,
299384,
},
["Breathe Deep Marker Periodic"] = {
282733,
},
["Breathe Deep Marker Search"] = {
282734,
},
["역병에 뒤덮임"] = {
282735,
},
["Energy Tracker"] = {
282737,
282745,
282747,
282749,
282752,
286645,
},
["공허의 품"] = {
282738,
283012,
283053,
283156,
283665,
284733,
284734,
286769,
286770,
295174,
1253234,
1253238,
},
["Zanchul Seance Phase"] = {
282739,
},
["Local Transportation - Boralus [DNT]"] = {
282740,
},
["암영 껍질"] = {
282741,
284722,
286771,
295179,
295271,
1251586,
1258176,
1260199,
1291714,
},
["파멸의 폭풍"] = {
282742,
282743,
284583,
284601,
286754,
286755,
460075,
460193,
462394,
462450,
462463,
462464,
463051,
472449,
472450,
472452,
472454,
},
["Local Transportation - Zuldazar [DNT]"] = {
282744,
},
["시간의 장막"] = {
282746,
},
["이웬의 마법막대"] = {
282748,
287494,
},
["심연의 보호"] = {
282750,
283066,
283070,
283075,
283092,
284772,
284801,
284803,
284804,
284806,
286696,
286698,
286701,
286704,
292650,
292653,
292675,
},
["요정용 비전투 주문"] = {
282754,
},
["영웅 변신: 요정용"] = {
282756,
},
["요정용 전투 주문"] = {
282757,
},
["제단 전투 지역"] = {
282758,
},
["호드 전쟁 깃발 (소형)"] = {
282759,
},
["폭탄 없음"] = {
282761,
282762,
},
["달빛 뱉기"] = {
282763,
},
["비활성화된 골렘 기절"] = {
282764,
},
["파도 감시자 재마법부여"] = {
282765,
},
["잔해 되살리기"] = {
282767,
},
["평온의 달빛"] = {
282768,
},
["파도 감시자 마법부여"] = {
282769,
},
["바다의 포용"] = {
282770,
282777,
282788,
282940,
},
["나가 가죽"] = {
282771,
298441,
298442,
298461,
298466,
300789,
300797,
300800,
301076,
},
["전차 사격"] = {
282776,
},
["Cover Spell"] = {
282783,
282791,
283571,
283763,
283879,
},
["Permanent Feign Death (Stun, Untrackable, Immune, Special Visual)"] = {
282787,
},
["Trigger Pa'ku's Wrath"] = {
282789,
},
["깃발 제거"] = {
282790,
},
["Loa Wrath Controller"] = {
282792,
},
["Trigger Akunda's Wrath"] = {
282793,
},
["만병통치약 투여"] = {
282794,
},
["휘발성 만병통치약"] = {
282796,
287420,
},
["Defender - Has Discovered Attacker's Portal Camp"] = {
282797,
},
["요정의 빛"] = {
282798,
},
["요정의 비행"] = {
282799,
},
["백금 장갑"] = {
282801,
299869,
},
["사악한 전투원의 글새김 함"] = {
282803,
282804,
282805,
},
["사악한 전투원의 혼란의 철퇴"] = {
282806,
282807,
282808,
},
["사악한 전투원의 폭풍강철 파괴자"] = {
282809,
282810,
282811,
},
["절단된 고뇌"] = {
282812,
282813,
282814,
282817,
},
["생각 집어삼키기"] = {
282818,
282819,
318771,
},
["Fire - large Cosmetic"] = {
282821,
},
["파쿠 소환"] = {
282822,
},
["쓰러진 자의 절규"] = {
282823,
286060,
286077,
286164,
286168,
286209,
286211,
286212,
286213,
1253996,
1254175,
1254200,
1259729,
1259731,
1259733,
},
["도둑맞은 은신기 55"] = {
282824,
},
["고블린 충격수호물"] = {
282826,
},
["거미 지뢰 소환"] = {
282829,
285728,
287343,
287349,
287350,
287373,
287374,
287375,
287376,
287433,
287434,
287435,
287436,
470541,
470547,
470558,
470559,
},
["고출력 이동"] = {
282832,
},
["[REUSE ME] MTMM"] = {
282836,
},
["Crawler Mine - Abandon Vehicle"] = {
282837,
285734,
},
["수리검 투척기 생산"] = {
282838,
},
["쿨 티란 고아 호루라기"] = {
282840,
},
["극한의 갑옷"] = {
282841,
287282,
287284,
287418,
},
["아쿤다 술사 소환"] = {
282846,
},
["[UNUSED]"] = {
282847,
},
["Harpoon Launcher - Naga Visual"] = {
282848,
},
["Attacker - Has Gone Through Portal"] = {
282850,
},
["사악한 전투원의 마법 홀"] = {
282851,
282855,
282857,
},
["Darktide Cannon Death"] = {
282852,
},
["Summon Crawler Mine - Aura"] = {
282856,
},
["사악한 전투원의 장창"] = {
282859,
282860,
282861,
},
["사악한 전투원의 단도"] = {
282862,
282863,
282864,
},
["사악한 전투원의 마법단검"] = {
282865,
282866,
282867,
},
["사악한 전투원의 갑판망치"] = {
282868,
282869,
282870,
},
["사악한 전투원의 커틀라스"] = {
282871,
282872,
282873,
},
["수리검 포격"] = {
282875,
282877,
282880,
282881,
282882,
282883,
282884,
282885,
282890,
282891,
282892,
283312,
284334,
288042,
288043,
288044,
},
["사악한 전투원의 방패"] = {
282876,
282878,
282879,
},
["심연 붕괴"] = {
282886,
284809,
},
["지뢰 정지기"] = {
282888,
},
["사악한 전투원의 판금 손목보호대"] = {
282889,
283237,
283238,
},
["Summon Crawler Mine - Aura - Bridge Approach"] = {
282897,
},
["차원문 사용 가능"] = {
282899,
},
["피스톤 분쇄기"] = {
282900,
282942,
282943,
},
["역병 독액"] = {
282904,
},
["Carry Stone"] = {
282906,
},
["Capture Point Credit"] = {
282911,
334875,
},
["고대의 유물"] = {
282912,
283157,
},
["폭풍의 조율"] = {
282915,
393359,
},
["바다의 조율"] = {
282916,
},
["가득이요!"] = {
282917,
},
["도리투르 소환"] = {
282919,
282920,
},
["Trigger Gonk's  Wrath"] = {
282922,
},
["접촉 금지"] = {
282924,
},
["도리투르 취소"] = {
282925,
},
["Flavor 주문"] = {
282928,
},
["아제라이트 부수기"] = {
282929,
282933,
282956,
282958,
282959,
282960,
282961,
},
["Example"] = {
282930,
},
["시간재봉사 델로르미 소환"] = {
282931,
},
["시간재봉사 델로르미가 가까이에 있음"] = {
282932,
},
["Trigger Kimbul's  Wrath"] = {
282937,
283523,
},
["형벌의 불꽃"] = {
282939,
283063,
287513,
287659,
},
["아제라이트 상자 소환"] = {
282941,
},
["Our War Continues Kill Credit"] = {
282948,
},
["편지 주기"] = {
282950,
},
["주위 파괴공작원"] = {
282951,
},
["못 찾겠다 꾀꼬리 2000"] = {
282957,
},
["첩자 드러내기 활성화"] = {
282967,
},
["바다의 방출"] = {
282968,
},
["고5급 스패너"] = {
282975,
},
["시간의 오라"] = {
282977,
},
["Always Fail Aura"] = {
282984,
},
["고블린 비행망나니 소환"] = {
282988,
},
["Goblin Hellion - Exit at Target"] = {
282989,
},
["길들인 박쥐 소환"] = {
282990,
},
["러스티 시핀치 소환"] = {
282991,
282992,
},
["음유시인 러샐 소환"] = {
282993,
282994,
},
["선율 탄막"] = {
282995,
282996,
},
["에르마 밀포스 소환"] = {
282997,
282998,
},
["Anim Replacement - New Drunk"] = {
282999,
},
["라바사우루스 목줄"] = {
283000,
},
["Portal Effect: Suramar Jeweled Estate"] = {
283001,
},
["On Deck Cosmetic"] = {
283003,
},
["재설정된 방어선 감시 포탑 소환"] = {
283007,
},
["웅덩이 발구르기"] = {
283017,
283018,
},
["소금물 분사"] = {
283024,
283064,
},
["Trigger On Deck Cosmetic"] = {
283028,
283029,
283030,
283031,
284600,
284603,
},
["Store Combat Area"] = {
283034,
},
["로켓 사출"] = {
283038,
1217190,
},
["Trigger Infinite Shade of Delormi Exit"] = {
283047,
},
["하데스 프레스콧 소환"] = {
283057,
283058,
},
["Unholy Aura"] = {
283060,
},
["광기 어린 발톱"] = {
283067,
283072,
467021,
},
["Phasing Aura"] = {
283068,
283937,
},
["초원자 불길"] = {
283069,
},
["시간의 균열 소환"] = {
283074,
},
["혼란 광선"] = {
283076,
},
["바다 소금 보호막"] = {
283080,
},
["Portal Effect: Northrend Bronze Dragonshrine"] = {
283081,
},
["포병에 명령하기"] = {
283082,
283083,
},
["호드 포병 대기 중"] = {
283084,
},
["고5급 모듈: 훈련용 허수아비"] = {
283094,
},
["Increase Size - Cosmetic"] = {
283095,
426033,
449967,
},
["고5급 모듈: 심지 짧은 폭탄 로봇"] = {
283098,
283399,
},
["시간재봉사 델로르미 정신 집중"] = {
283099,
},
["고5급 모듈: 감^1견 마크 X8.0"] = {
283100,
},
["삼지창 머리"] = {
283101,
284416,
},
["삼지창 손잡이"] = {
283102,
284417,
},
["Holding Treasure Sack + Pirate Flag (Vulpera Male)"] = {
283103,
},
["기계 폭발"] = {
283113,
300092,
403636,
},
["투자개발회사 석쇠총"] = {
283117,
283118,
},
["영웅 변신: 밴시"] = {
283121,
},
["Banshee Out of Combat Spells"] = {
283122,
},
["Banshee In Combat Spells"] = {
283123,
},
["폭풍벼락"] = {
283124,
},
["죽음을 부르는 통곡"] = {
283127,
283129,
286919,
286920,
286947,
287101,
287102,
},
["아제라이트 폭탄 설치"] = {
283128,
},
["무덤 폭발"] = {
283130,
},
["시간의 차원문 증가"] = {
283131,
},
["시간의 차원문 감소"] = {
283132,
},
["불사의 맥동"] = {
283136,
},
["유물 강화"] = {
283139,
283141,
404158,
404254,
},
["무덤에서 난 자의 힘"] = {
283140,
},
["자기력 로켓팔"] = {
283143,
283146,
283534,
283551,
295699,
305278,
305281,
},
["비탄의 여세"] = {
283147,
},
["얼라이언스 자이로콥터 소환"] = {
283148,
283162,
},
["무덤에서 난 자의 징표"] = {
283151,
283152,
},
["Alliance Gyro Copter - Exit at Target"] = {
283158,
},
["아기 그리핀 타기"] = {
283160,
},
["거대한 게"] = {
283161,
283164,
},
["거룻배 기관총"] = {
283165,
283166,
},
["시간재봉사 델로르미 차원문 사전 정신 집중: 시간의 동굴"] = {
283168,
},
["Ping Timeweaver Delormi - Activate Channel"] = {
283169,
},
["Ping Timeweaver Delormi - Deactivate Channel"] = {
283170,
},
["미샤 타기"] = {
283171,
283172,
},
["Summon Rexxar  (DNT)"] = {
283175,
},
["Summon Zelling   (DNT)"] = {
283176,
},
["시간재봉사 델로르미 3초 정신 집중"] = {
283177,
},
["Ride Misha  (DNT)"] = {
283178,
},
["굽이치는 도약"] = {
283182,
283183,
283184,
},
["도끼 세례"] = {
283186,
283203,
283205,
},
["못 쓰는 곡물"] = {
283192,
286161,
},
["Kill Credit: Declaration Witnessed"] = {
283194,
},
["대화: 선언"] = {
283195,
},
["지연"] = {
283197,
332778,
345449,
415243,
439107,
461613,
469599,
},
["대화: 선언 취소"] = {
283198,
},
["차디찬 충돌"] = {
283199,
286117,
286167,
},
["화물 밧줄"] = {
283200,
283201,
283204,
},
["Azerite Missile Blast (DNT)"] = {
283210,
},
["집중된 아제라이트 작렬"] = {
283213,
283214,
283220,
283221,
283224,
},
["보라색 불꽃 쥐기"] = {
283217,
284718,
},
["집결의 함성!"] = {
283222,
283223,
305509,
305510,
},
["영웅 변신: 드리아드"] = {
283225,
},
["드리아드 비전투 주문"] = {
283226,
},
["드리아드 전투 주문"] = {
283227,
},
["대화: 안내"] = {
283228,
},
["브원삼디의 주입"] = {
283232,
},
["숲의 독소"] = {
283233,
},
["신록의 창"] = {
283234,
},
["바다의 손길"] = {
283235,
284525,
},
["사악한 전투원의 판금 허리보호대"] = {
283239,
283240,
283241,
},
["사악한 전투원의 판금 경갑"] = {
283242,
283243,
283244,
},
["사악한 전투원의 판금 건틀릿"] = {
283245,
283247,
283248,
},
["Anims: Stand/Run/Fly/Swim/Walk/Sprint -> Hover"] = {
283246,
},
["사악한 전투원의 판금 장화"] = {
283249,
283250,
283251,
},
["대화: 파업 중"] = {
283253,
},
["바늘끝 부두로 향하는 배"] = {
283254,
283607,
},
["부두술사 정신집중"] = {
283256,
},
["영혼방랑자 정신집중"] = {
283257,
},
["물어뜯는 덩굴"] = {
283258,
},
["으스스한 게"] = {
283261,
},
["Rp Credit"] = {
283263,
289993,
290041,
290098,
290202,
291568,
291955,
294591,
},
["Rp Event Trigger"] = {
283265,
287646,
},
["강철의 별 내리기 (순간이동)"] = {
283267,
},
["강철의 별 주문"] = {
283268,
},
["Seance - Zanchul"] = {
283269,
283270,
},
["Apply Phase"] = {
283273,
283533,
284299,
284461,
290887,
293978,
293979,
293981,
356700,
},
["자연의 권능"] = {
283277,
},
["자연의 부름"] = {
283278,
283279,
286445,
},
["Cosmetic - Sethrak Wear Radar Dish Helm"] = {
283281,
},
["사술 여사제 정신집중"] = {
283283,
},
["조언자 벨그룸 소환"] = {
283284,
},
["Taxi Nodes"] = {
283288,
},
["조언자 벨그룸 소환 유지"] = {
283289,
},
["Throw Fight Credit"] = {
283292,
},
["Enable Aura (DNT)"] = {
283295,
283296,
283297,
283387,
283389,
287789,
},
["훈련된 테러닥스 소환"] = {
283313,
283317,
},
["장비 장착 완료"] = {
283315,
},
["왕관 쓴 게"] = {
283316,
},
["Boatride Credit"] = {
283319,
},
["갤멋죽포 타기"] = {
283322,
283325,
283334,
283335,
283340,
283360,
283361,
283881,
283882,
283886,
284694,
284695,
284755,
285182,
285183,
},
["양자 폭풍"] = {
283323,
283344,
},
["Player Kill Credit"] = {
283324,
283326,
316669,
},
["위로!"] = {
283327,
301912,
369954,
370397,
},
["파도 비행"] = {
283328,
283346,
283357,
},
["화살 주기"] = {
283329,
},
["난동꾼의 주머니"] = {
283330,
},
["드러스트바로 날아가기"] = {
283331,
292469,
},
["Iron Star Area Trigger - Damage"] = {
283332,
},
["제독의 총애"] = {
283339,
},
["Player Credit Aura"] = {
283343,
316670,
},
["용매 타기"] = {
283348,
285614,
},
["날렵한 잎사귀"] = {
283349,
},
["즐거운 깡총"] = {
283353,
},
["싸움꾼의 주머니 - GG 기계공학단"] = {
283354,
},
["싸움꾼의 주머니 - 군주 실리스트렐"] = {
283364,
},
["싸움꾼의 주머니 - 잔 살리쉬"] = {
283365,
},
["심문관 노틀리"] = {
283366,
},
["가시의 심장"] = {
283368,
283370,
284554,
},
["Void Monster Visual"] = {
283369,
},
["미샤 돌진"] = {
283373,
283641,
},
["아제라이트 발구르기"] = {
283374,
283382,
283385,
},
["아우구스투스 호크스 소환"] = {
283378,
283379,
},
["아제라이트 대학살"] = {
283395,
283396,
},
["고5급 모듈: 고급 감^1견 마크 X8.0"] = {
283401,
},
["고5급 모듈: 고5급 개량형 표적 허수아비"] = {
283403,
},
["기가볼트 작렬"] = {
283411,
288806,
288810,
},
["Aviash - Exit at Target"] = {
283415,
290088,
},
["애그림의 연구실로 순간이동"] = {
283416,
},
["구 아이언포지로 순간이동"] = {
283418,
},
["최대 추진"] = {
283421,
283422,
283565,
283593,
},
["Send Trigger 42"] = {
283428,
},
["기계공학 전문가"] = {
283430,
},
["티셔츠 발사"] = {
283434,
283451,
285329,
},
["표지판 소환"] = {
283455,
291486,
354894,
},
["역병 저항력 약화"] = {
283495,
},
["빼앗은 고블린 스패너"] = {
283502,
},
["괴로움의 영혼"] = {
283504,
},
["공성 차량 수리"] = {
283506,
},
["불안정한 전하"] = {
283507,
283557,
283570,
283574,
287640,
287642,
287645,
287648,
291184,
291185,
},
["호박색 씨앗 빵 투척"] = {
283511,
},
["잘아타스 강화"] = {
283517,
},
["Infinite Delormi Exit Visual"] = {
283519,
},
["무한의 용군단 전환"] = {
283531,
},
["사슴 변신"] = {
283536,
},
["물개 변신"] = {
283539,
},
["무한의 델로르미 정신 집중"] = {
283545,
},
["궁극의 종말"] = {
283548,
},
["Frontal Area Trigger"] = {
283549,
290295,
},
["무한의 델로르미 정신 집중 (3초)"] = {
283550,
},
["종말의 저주"] = {
283552,
283554,
},
["사출"] = {
283553,
283592,
283601,
283624,
284704,
284706,
284708,
284710,
284711,
285037,
1244450,
},
["신성한 칼날"] = {
283572,
283573,
1312377,
1312379,
1312382,
1312383,
},
["Frost Nova Credit"] = {
283575,
},
["Time Portal Despawn"] = {
283577,
},
["Clone Jaina Passenger"] = {
283581,
},
["frost nova cosmetic"] = {
283589,
283591,
},
["자이로콥터 타기"] = {
283594,
283599,
386968,
},
["제이나를 소환하여 나룻배 타기"] = {
283603,
},
["소환 유지 제거"] = {
283605,
},
["솟구치는 용의 연"] = {
283613,
},
["Check if part 4 quests have all been accepted"] = {
283615,
},
["잔달라 고아 호루라기"] = {
283620,
},
["Sparring Ping"] = {
283622,
283632,
},
["신성 폭발"] = {
283626,
},
["눈부신 신념"] = {
283650,
283651,
},
["용수철식 뒤집개"] = {
283653,
},
["용수철 격돌"] = {
283654,
283657,
291327,
},
["_JKL - SQL Helper 2"] = {
283656,
},
["어둠벼림 성전사 소환"] = {
283663,
},
["부름을 받은 사도 소환"] = {
283664,
},
["전원 공격"] = {
283666,
},
["공허의 돌 발견"] = {
283669,
},
["키메라의 외침"] = {
283683,
283684,
},
["아쿤다의 분노"] = {
283685,
283692,
286811,
286821,
},
["순화의 문장"] = {
283686,
},
["빠른 날갯짓"] = {
283688,
289072,
},
["Teleport Ulduar"] = {
283696,
},
["마카리아의 역류"] = {
283701,
},
["Summon Targets"] = {
283704,
283707,
283725,
283758,
},
["일꾼 2 등급"] = {
283705,
},
["수호의 문장"] = {
283709,
283780,
},
["선임 일꾼"] = {
283710,
},
["수석 일꾼"] = {
283711,
},
["화형 (밀쳐내기)"] = {
283722,
360037,
},
["말 풍선"] = {
283740,
},
["멀록 풍선"] = {
283741,
},
["늑대 풍선"] = {
283744,
},
["Cosmetic - MountFlightIdle"] = {
283756,
},
["일꾼 은신처"] = {
283761,
},
["Ping Arthas"] = {
283766,
},
["아서스에게 속박됨"] = {
283767,
},
["폭풍 분출"] = {
283769,
283793,
283794,
424174,
},
["Kill Credit: Spirit of Vol'jin"] = {
283785,
},
["Black-out"] = {
283786,
284602,
},
["볼진의 영혼"] = {
283791,
283797,
283902,
284773,
284774,
285366,
285368,
287950,
},
["용사의 빛"] = {
283795,
},
["자로재 소환"] = {
283796,
},
["바인 블러드후프"] = {
283798,
},
["공허 삼키기"] = {
283799,
284890,
},
["Ping Self - Explode"] = {
283800,
},
["Cosmetic Time Bubble"] = {
283801,
},
["Ping Time Bubble - Deactivate"] = {
283802,
},
["Decrowned"] = {
283806,
},
["흑체 복사"] = {
283809,
},
["리로이 젠킨스 소환"] = {
283814,
283815,
},
["[DNT] Catch-All Completion"] = {
283816,
},
["Visual Aura"] = {
283819,
283835,
},
["AzerMEK Prototype Out of Combat Spells"] = {
283823,
},
["영웅 변신: 시험생산형 아제메카"] = {
283824,
},
["AzerMEK Prototype In Combat Spells"] = {
283825,
},
["실험용 이동 장치"] = {
283826,
},
["깨어난 고대정령"] = {
283827,
},
["메카 파멸기"] = {
283829,
},
["나노메카"] = {
283831,
},
["나노연소"] = {
283837,
283838,
284762,
},
["추진기 가동"] = {
283840,
},
["Reset Quest"] = {
283843,
},
["Lightning Dissolve Out"] = {
283844,
},
["얼라이언스 포로 소환"] = {
283847,
283848,
},
["Lithia Mech [DNT]"] = {
283849,
283850,
},
["General Trigger 1 to Dori'thur"] = {
283860,
},
["Cancel Maintain Summons"] = {
283861,
290071,
},
["파편 작렬기"] = {
283868,
283869,
},
["삼림 싹쓸이"] = {
283877,
288660,
},
["살상 천공기"] = {
283880,
},
["멕카토크 소환"] = {
283885,
311853,
},
["Force Player Into Seat 3 (DNT)"] = {
283887,
283888,
},
["기화 대포"] = {
283893,
},
["마력 추출 방해"] = {
283896,
},
["Spirit of Vol'jin - Clean Up"] = {
283898,
},
["Xal Talk 01"] = {
283906,
},
["Shadowy Ghost Visual State, Blue"] = {
283907,
294848,
},
["잘아타스 소환"] = {
283908,
},
["란카의 탈출 계획서"] = {
283910,
},
["어둠비늘의 광포한 노래"] = {
283911,
},
["비행 조련사의 호루라기 강화: 어둠해안 격전지"] = {
283919,
285261,
},
["그릇 운반"] = {
283920,
},
["창기병의 돌진"] = {
283921,
},
["Xal Talk 02"] = {
283922,
},
["Xal Talk 03"] = {
283923,
},
["Xal Talk 04"] = {
283924,
},
["Xal Talk 05"] = {
283925,
},
["Xal Talk 06"] = {
283926,
},
["Summon Sef Iwen Escort (DNT)"] = {
283927,
},
["제이나 프라우드무어 보호"] = {
283931,
},
["Defending Jaina Proudmoore"] = {
283932,
},
["심판: 정의"] = {
283933,
},
["순수한 축복"] = {
283934,
283936,
},
["수호의 축복"] = {
283940,
},
["Xal Talk 07"] = {
283943,
},
["Xal Talk 08"] = {
283944,
},
["Xal Talk 09"] = {
283945,
},
["Xal Talk 10"] = {
283946,
},
["Summon Exploding Magmite Dummy Spell"] = {
283954,
},
["문장 방출"] = {
283955,
},
["폭발하는 용암 정령 소환"] = {
283956,
},
["호드 포로 소환"] = {
283963,
283964,
},
["Hold Disenchantable Item (DNT)"] = {
283967,
283968,
},
["Teleport: Horde Duo"] = {
283971,
},
["Teleport: Alliance Duo"] = {
283972,
},
["Teleport: Monkey Boss"] = {
283973,
283974,
},
["Scenario Teleport"] = {
283975,
},
["예."] = {
283978,
},
["아닙니다"] = {
283980,
283986,
283997,
284009,
284044,
284046,
},
["내기 전표"] = {
283982,
},
["도난당한 보급품"] = {
283983,
},
["피로 젖은 중산모"] = {
283984,
},
["삼각관계"] = {
283987,
291791,
},
["막대한 빚"] = {
283989,
291793,
},
["군주 실리스트렐"] = {
283990,
},
["스랄"] = {
283991,
},
["영혼이 든 거대한 자루"] = {
283993,
},
["어둠의 두루마리"] = {
283994,
},
["서명된 자백서"] = {
283995,
},
["탈란지 무효화"] = {
283998,
},
["심장"] = {
284000,
291795,
},
["모자"] = {
284001,
291796,
421635,
},
["최고 입찰자"] = {
284002,
},
["투명한 어둠의 괴물"] = {
284004,
},
["보석 박힌 검"] = {
284005,
},
["먹다 만 호박색 씨앗 빵"] = {
284006,
},
["붉은색 드레스 섬유"] = {
284007,
},
["얼라이언스 첩보원"] = {
284010,
},
["지루함"] = {
284012,
291800,
417892,
},
["브루토사우루스 변신"] = {
284013,
},
["위조"] = {
284014,
291801,
},
["판금코사우루스 변신"] = {
284015,
},
["Fade to Black and Teleport"] = {
284016,
284019,
284450,
},
["공포뿔 변신"] = {
284018,
},
["비행선 침 뱉기"] = {
284020,
},
["사장 벅스도글"] = {
284022,
},
["어둠의 주인 스크리지크"] = {
284023,
},
["리비아라 블라이트러너"] = {
284024,
},
["증언"] = {
284025,
284029,
284030,
284031,
284032,
284033,
284034,
284035,
284036,
284037,
284038,
284039,
284040,
284041,
284047,
284048,
291812,
291813,
291814,
291815,
291816,
291817,
291818,
291819,
291820,
291821,
291822,
291823,
291824,
291825,
291826,
291827,
},
["모르겠음"] = {
284026,
291807,
},
["불꽃봇 배치"] = {
284042,
284049,
287691,
288410,
},
["Fire Lob Aura"] = {
284054,
},
["Play RTC: [TSW] Tyrande's Denial Credit"] = {
284056,
},
["Play RTC: [TSW] Tyrande's Denial"] = {
284057,
},
["불의 시험"] = {
284058,
},
["Ancient Drust Relic Visual (DNT)"] = {
284060,
},
["자연의 뿌리"] = {
284071,
284109,
284110,
284122,
284123,
},
["개인 위상 소환 해제"] = {
284079,
313650,
364970,
365083,
367020,
},
["통 속에 숨기"] = {
284080,
},
["루비 광선"] = {
284081,
284105,
284422,
},
["아제메카 광선"] = {
284082,
284127,
284128,
284133,
},
["숨기 중단"] = {
284085,
},
["물이 맴도는 바닥"] = {
284086,
},
["방어 성공"] = {
284089,
},
["태양샘 오염"] = {
284090,
},
["잔달라의 유산"] = {
284091,
294134,
},
["Send Event - Recruit Ignis"] = {
284092,
},
["쿨 티라스의 유산"] = {
284093,
294135,
},
["안전 지대로 뛰어들기"] = {
284095,
286123,
},
["로아의 시선"] = {
284098,
},
["재판"] = {
284099,
291770,
},
["AzerMEK Lazer Area"] = {
284100,
284102,
},
["탈란지 소환"] = {
284104,
285363,
},
["뿌리 소환"] = {
284111,
},
["Lithia Respawn Event [DNT]"] = {
284114,
},
["대화: 사령관 모코르"] = {
284115,
},
["대화: 칼날경비병 손지"] = {
284119,
},
["우레와 같은 굉음"] = {
284120,
284121,
},
["Ping Spell"] = {
284124,
},
["Lithia Clear Mechs [DNT]"] = {
284125,
},
["AzerMEK Beam Channeling"] = {
284129,
},
["Quest Credit: Bitterstone Quarry Captured"] = {
284130,
},
["기차"] = {
284132,
},
["사악한 도전자의 전리품"] = {
284134,
284136,
284137,
284138,
284139,
},
["Targeted by AzerMEK Beam"] = {
284140,
},
["Kali - Cone Area Test Spell"] = {
284142,
},
["보물 열기"] = {
284143,
},
["강력 추진기"] = {
284145,
},
["반짝이!"] = {
284147,
284148,
408460,
},
["조각난 기억 소환"] = {
284150,
},
["기억 회수"] = {
284151,
305151,
336278,
},
["Quest Credit: Gloomtide Strand Captured"] = {
284156,
},
["원형 톱"] = {
284158,
},
["Fade Out + In (Until Canceled)"] = {
284160,
},
["Voltaic Flash Visual"] = {
284161,
},
["전류 섬광"] = {
284165,
284262,
284285,
287183,
287184,
288938,
288941,
288943,
288968,
},
["Genn Leaves War Room"] = {
284170,
},
["Kill AzerMEK Beam Endpoint"] = {
284172,
},
["초고출력 방출"] = {
284177,
},
["Ping Kimbul"] = {
284181,
},
["찌릿!"] = {
284182,
295303,
366684,
391261,
456414,
1216805,
1294992,
1294995,
},
["낙담의 휘둘러치기"] = {
284185,
},
["Kill Credit: Roles Collect"] = {
284186,
},
["항만의 시궁쥐단 일일 체험"] = {
284195,
},
["항만의 시궁쥐단 깃발"] = {
284199,
284343,
459996,
},
["불안정한 시간 이동"] = {
284206,
},
["사악한 전투원의 전리품"] = {
284207,
284208,
284209,
284210,
284211,
},
["서서히 어두워짐 및 순간이동"] = {
284222,
290451,
291608,
291660,
299934,
299938,
299941,
410216,
410409,
410422,
410425,
410428,
410431,
410434,
410437,
410441,
410443,
410446,
410449,
410452,
410455,
410458,
410461,
410464,
410467,
410470,
410473,
410476,
410479,
410482,
410485,
410488,
410491,
410494,
410524,
410975,
},
["아잘라 수호자 오라"] = {
284229,
},
["리암 수호자 오라"] = {
284230,
},
["Gonk Event 01"] = {
284231,
},
["Gonk Event 02"] = {
284233,
},
["Gonk Event 03"] = {
284234,
},
["등반"] = {
284235,
388277,
417664,
417670,
440041,
1293627,
1293642,
1293645,
1293648,
},
["Kill Credit: Wine Delivered"] = {
284237,
},
["노미의 포도주"] = {
284238,
},
["시체 내던지기"] = {
284241,
284242,
284246,
284247,
},
["포도주 잔"] = {
284243,
345895,
1264653,
},
["Opening Statements Conversation"] = {
284244,
291828,
},
["물감 분무기 - 녹색"] = {
284248,
},
["Teleport LFG Dungeon"] = {
284249,
},
["[DNT] Capper RTC"] = {
284250,
284252,
289960,
289961,
292606,
292607,
293785,
293798,
294484,
},
["브리냐 소환"] = {
284261,
284413,
286656,
},
["날뛰는 톱날"] = {
284263,
285028,
285047,
285050,
285055,
285056,
285058,
285134,
},
["마법 이전"] = {
284264,
},
["아기 토르가 운반"] = {
284265,
},
["Cancel Summon Brynja"] = {
284272,
},
["보리크 소환"] = {
284274,
},
["계약서: 7군단"] = {
284275,
284292,
284293,
284294,
},
["계약서: 명예결속단"] = {
284277,
284295,
284296,
284297,
},
["영웅 변신 더미 오라"] = {
284278,
},
["대화: 환영"] = {
284281,
},
["Vertex Color Yellow"] = {
284282,
},
["두 번째 야수 소환"] = {
284284,
287972,
292140,
292142,
414256,
419167,
451888,
},
["On Ship A"] = {
284286,
},
["On Ship B"] = {
284287,
},
["잘아타스 - 검은 제국의 비수"] = {
284289,
},
["세스랄리스 소환"] = {
284300,
},
["폭풍덩굴손"] = {
284302,
284305,
},
["격려의 돌진"] = {
284308,
286193,
287870,
460033,
},
["항만의 시궁쥐단 광기"] = {
284309,
},
["낙하 피해 없음"] = {
284310,
},
["Kill Credit - Body Exhumed (DNT)"] = {
284314,
},
["Cooking: Impossible Drop Flag When Stunned Trigger"] = {
284315,
},
["연발 파도 세례"] = {
284316,
},
["폭풍 제거"] = {
284317,
},
["사악한 승부사의 전리품"] = {
284318,
284319,
284320,
284321,
284322,
},
["사악한 결투사의 전리품"] = {
284323,
284324,
284325,
284326,
284327,
},
["사악한 정예병의 전리품"] = {
284328,
},
["Kill Event"] = {
284329,
},
["Heavy Ash + Embers"] = {
284331,
},
["Inspiring Charge - End"] = {
284336,
286203,
287875,
},
["자니 소환"] = {
284339,
},
["유해 정화"] = {
284340,
},
["빛나는 붉은 눈"] = {
284344,
},
["잡아당기기 없음"] = {
284348,
},
["브리냐에게 명령"] = {
284351,
286658,
286667,
},
["어둠 순찰자 되살리기"] = {
284353,
284364,
284386,
284387,
291133,
291135,
},
["멀록 채광"] = {
284355,
284356,
},
["아쿤다의 말씀"] = {
284357,
284358,
289052,
289054,
289104,
289106,
289107,
289108,
289109,
289110,
289111,
289112,
289113,
289114,
289115,
289116,
289117,
289118,
289119,
289120,
289121,
289122,
289123,
289124,
289126,
299653,
},
["바다 폭풍"] = {
284360,
284361,
284362,
284365,
284367,
284369,
284370,
},
["Invisible Man Transform Cancel"] = {
284368,
},
["Dust Puff (DNT)"] = {
284372,
},
["죽음의 존재"] = {
284376,
},
["죽지 못하는 자"] = {
284377,
},
["브원삼디의 힘 집중"] = {
284380,
},
["Night Warrior Skybox"] = {
284382,
290853,
},
["바다의 유혹"] = {
284383,
289160,
289178,
},
["Crescent Moon Skybox"] = {
284385,
291501,
},
["유혹의 노래"] = {
284404,
284405,
284406,
284410,
284616,
286495,
286496,
},
["바다의 종말"] = {
284407,
},
["룬 마력 핵 마법부여"] = {
284415,
},
["이글거리는 대지"] = {
284424,
424499,
425438,
425451,
},
["기의 충격"] = {
284434,
},
["서리 구체 소환"] = {
284435,
},
["Seal of Reckoning Generate Stack"] = {
284437,
},
["볼진의 죽음의 현장"] = {
284444,
},
["모단 호수로 순간이동"] = {
284452,
},
["죽음의 세계"] = {
284455,
},
["삼총사"] = {
284456,
},
["해방된 원소"] = {
284463,
},
["신호기"] = {
284464,
330889,
},
["해방된 대지"] = {
284465,
398883,
398941,
},
["해방된 불"] = {
284467,
},
["응징의 오라"] = {
284468,
},
["응징의 문장"] = {
284469,
},
["치명적인 사술"] = {
284472,
},
["심판: 징벌"] = {
284474,
},
["Void Stone Combat Area End"] = {
284477,
},
["채취로봇 풀어주기"] = {
284482,
},
["우두머리 집게턱타란툴라"] = {
284483,
},
["Loa Wrath Controller (Mythic)"] = {
284484,
},
["죽음의 세계로 순간이동"] = {
284486,
},
["녹색 보호막"] = {
284487,
},
["응징의 물결"] = {
284488,
},
["Trigger Krag'wa's Wrath"] = {
284490,
},
["녹색 보호막 비활성화"] = {
284491,
},
["Trigger Bwonsamdi's Wrath"] = {
284492,
284690,
},
["맥박 촉진 독"] = {
284493,
},
["Cancel Death Phase"] = {
284494,
},
["너그/저슈오 생성"] = {
284497,
},
["Mass Teleport Effect"] = {
284498,
},
["Cosmetic - Void Base"] = {
284499,
},
["나사 발사기"] = {
284501,
284502,
284503,
292691,
292692,
297952,
},
["잘아타스 완료"] = {
284504,
},
["수리 프로토콜"] = {
284507,
286309,
300171,
},
["붉은색 보호막 비활성화"] = {
284509,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 2 - Ping"] = {
284510,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 1 - Ping"] = {
284515,
},
["맥박 촉진"] = {
284519,
1266845,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 3 - Ping"] = {
284520,
},
["Woodland Poison Notify Caster"] = {
284523,
},
["End Multi-Sided Strike"] = {
284526,
},
["흔들리지 않는 수호자의 다이아몬드"] = {
284527,
},
["눈부신 신념 소환"] = {
284528,
},
["보라색 보호막"] = {
284532,
},
["보라색 보호막 비활성화"] = {
284534,
},
["응징의 유령 소환"] = {
284540,
},
["분노의 유령 소환"] = {
284542,
},
["살육의 유령 소환"] = {
284543,
},
["폐허의 유령 소환"] = {
284544,
284545,
},
["소진된 다이아몬드"] = {
284546,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 1 - Ping for Last Question"] = {
284550,
},
["노란색 보호막"] = {
284551,
},
["노란색 보호막 비활성화"] = {
284553,
},
["파란색 보호막"] = {
284555,
},
["그림자 왕의 자수정"] = {
284558,
},
["파란색 보호막 비활성화"] = {
284560,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 2 - Ping for Last Question"] = {
284564,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 3 - Ping for Last Question"] = {
284566,
},
["순풍의 사파이어"] = {
284567,
},
["주황색 보호막"] = {
284570,
},
["Play Scene, Lightforged Support (DNT)"] = {
284571,
},
["주황색 보호막 비활성화"] = {
284572,
},
["아나스테리안을 위하여!"] = {
284579,
},
["Trigger Aura"] = {
284580,
284581,
435417,
},
["Red Queen - Room One"] = {
284585,
},
["난폭한 아제라이트 사격"] = {
284589,
289994,
},
["아제라이트 폭격"] = {
284590,
},
["조심스러운 마력 추출"] = {
284604,
},
["Black-out Conversation"] = {
284605,
},
["Ping Quest Complete (DNT)"] = {
284606,
},
["집중된 원한의 루비"] = {
284611,
},
["Arcane Teleport Beacon"] = {
284612,
284617,
284619,
},
["죽음의 세계에 거하는 자"] = {
284613,
},
["집중된 원한"] = {
284614,
284624,
},
["발코니 비행"] = {
284615,
290410,
},
["흩날리는 흙먼지"] = {
284623,
},
["손길 풀기"] = {
284626,
},
["드러스트 유물 마력 추출"] = {
284627,
285279,
285506,
},
["잘아타스 단검 떠나기"] = {
284629,
},
["Uldir Defensive Beam"] = {
284631,
284632,
284633,
},
["삼지창 놓기"] = {
284634,
},
["왕관 놓기"] = {
284635,
},
["돌 놓기"] = {
284636,
},
["알라르의 불꽃"] = {
284638,
284639,
284640,
},
["Return with Bombs Credit"] = {
284641,
},
["빈 바다"] = {
284642,
},
["찬란한 햇빛의 토파즈"] = {
284645,
},
["빈 단검"] = {
284646,
},
["Aura of Krag'wa"] = {
284647,
284650,
284655,
},
["알라르 소환"] = {
284648,
},
["아쉬알라 소환"] = {
284649,
285209,
},
["Test Team Up 1"] = {
284651,
},
["비행선 결전"] = {
284652,
288147,
289607,
289889,
},
["Test Team Up 2"] = {
284653,
284654,
},
["Stand Aside Trigger"] = {
284659,
},
["COSMETIC - Bonfire W/ Smoke  (2.0, Low Performance) (DNT)"] = {
284660,
},
["정화의 인장"] = {
284662,
284676,
286537,
290448,
290450,
},
["브원삼디의 분노"] = {
284663,
284666,
284673,
284687,
286672,
},
["염화"] = {
284664,
385464,
385752,
385816,
456992,
},
["Summon Rideable Ship A Pterrordax"] = {
284665,
},
["드워프 스타우트 생성"] = {
284667,
},
["불사조의 섬광"] = {
284669,
},
["Cancel Summon Wisp"] = {
284670,
},
["Ping Sira"] = {
284677,
285188,
286729,
},
["유성 도약"] = {
284686,
284688,
284691,
284715,
293439,
296039,
296047,
296049,
296051,
298307,
},
["Summon Rideable Ship B Pterrordax"] = {
284689,
},
["Random Explosions (DNT)"] = {
284692,
284693,
},
["Endless Tincture of Fractional Power (DNT)"] = {
284696,
},
["Surging Alchemist Stone (DNT)"] = {
284697,
},
["나가 깃발"] = {
284698,
},
["강화된 석화"] = {
284699,
284913,
285650,
},
["폭격 제어"] = {
284714,
284717,
},
["Bundle of Hard Wood Trap (DNT)"] = {
284729,
},
["Crystal Aura"] = {
284731,
},
["Summon Lumberjack (DNT)"] = {
284732,
},
["치명적인 도끼"] = {
284740,
284781,
290955,
},
["망령 생성"] = {
284743,
284745,
},
["괴저 분출"] = {
284748,
284749,
284750,
285252,
},
["초자기화"] = {
284753,
},
["Shade Small Spawn"] = {
284754,
},
["Cancel Personal Phase (DNT)"] = {
284757,
324428,
},
["Nanocombustion Notify Caster"] = {
284758,
},
["대재앙의 파도"] = {
284760,
288696,
},
["파도의 권능"] = {
284765,
286563,
288114,
},
["Aggro Convo"] = {
284771,
284777,
284778,
284779,
},
["대화 재사용 대기시간"] = {
284775,
},
["Crackling Power Cosmetic Beam"] = {
284782,
},
["애통한 영혼"] = {
284786,
},
["폭풍의 제단"] = {
284792,
},
["끓어오르는 천둥"] = {
284793,
},
["나가기"] = {
284794,
284795,
351305,
351406,
351477,
351844,
351945,
352350,
363652,
363653,
370684,
370685,
407845,
423793,
440945,
447223,
460640,
472431,
1217012,
1226554,
1239286,
1252129,
1253288,
1262617,
1285790,
1285792,
},
["무덤의 광채"] = {
284796,
},
["뼈 없는 자의 종지부"] = {
284797,
},
["충만한 염화!"] = {
284798,
},
["Derek Proudmoore Revived (DNT)"] = {
284800,
},
["찬란한 오라"] = {
284802,
},
["원형 다겹 최적화 티탄 갑옷"] = {
284811,
},
["갤멋죽포 내리기"] = {
284813,
},
["대지 뿌리의 에메랄드"] = {
284814,
},
["대지 뿌리"] = {
284817,
},
["포세이큰 역병 투척기 생산"] = {
284819,
},
["Death Convo"] = {
284821,
284822,
284823,
284824,
},
["Kills Player Convo 01"] = {
284825,
284827,
284832,
284834,
},
["Kills Player Convo 02"] = {
284826,
284828,
284833,
284835,
},
["세프 이웬 호위 중"] = {
284829,
},
["이글대는 폭발"] = {
284831,
284846,
289915,
289916,
401525,
401628,
},
["Leaves Combat Convo"] = {
284836,
284838,
284839,
284841,
284845,
},
["Activation Area Aura"] = {
284842,
},
["Ability Callout Gift of Wind Convo 01"] = {
284847,
},
["Ability Callout Gift of Wind Convo 02"] = {
284848,
},
["역병 포격"] = {
284849,
284852,
284853,
284855,
284859,
284861,
284865,
284866,
285048,
285049,
288926,
},
["Ability Callout Gift of Wind Convo 03"] = {
284850,
},
["종말의 손길"] = {
284851,
295479,
},
["Ability Callout Lacerating Claws Convo 01"] = {
284854,
},
["Ability Callout Lacerating Claws Convo 02"] = {
284856,
},
["Ability Callout Lacerating Claws Convo 03"] = {
284857,
},
["Ability Callout Mark of Prey Convo 01"] = {
284862,
},
["Ability Callout Mark of Prey Convo 02"] = {
284863,
},
["상급 파도의 권능"] = {
284864,
},
["Tidepriest Soul Visual"] = {
284867,
289247,
},
["안개 벽"] = {
284868,
1229233,
},
["Ability Callout Mark of Prey Convo 03"] = {
284869,
},
["Ability Callout Thundering Storm Convo 01"] = {
284870,
},
["Ability Callout Thundering Storm Convo 02"] = {
284872,
},
["Teleport To Jaina Fight"] = {
284876,
},
["Ability Callout Thundering Storm Convo 03"] = {
284878,
},
["함선 조종기"] = {
284880,
},
["방출된 분노의 오팔"] = {
284881,
},
["유령의 시야"] = {
284884,
},
["자동 손질 톱날"] = {
284885,
292332,
292333,
292985,
294954,
},
["공허 고리"] = {
284892,
},
["Sira Threat 1"] = {
284893,
},
["Sira Threat 2"] = {
284894,
},
["Sira Threat 3"] = {
284895,
},
["래리 평판 녀석 1"] = {
284896,
},
["Sira's Glaive Swipe Visual"] = {
284899,
},
["Deep Horde - Rep Dude Reputation 1"] = {
284900,
},
["Aura Test"] = {
284904,
346687,
370268,
},
["고대 금속 운반"] = {
284908,
},
["유성 걸음"] = {
284914,
284960,
},
["Nazjatar Rep Dude 1 - XP Bar"] = {
284916,
},
["역병 두꺼비"] = {
284917,
284918,
284933,
285041,
291126,
291127,
291128,
291129,
291130,
},
["전초기지 탈환"] = {
284919,
284920,
284921,
284922,
284923,
284924,
284925,
284926,
284927,
284928,
284929,
284930,
284932,
},
["Translocation Pedestal Visual (Brackish Orb)"] = {
284931,
},
["대규모 고통"] = {
284935,
284936,
284939,
357979,
357988,
},
["탐욕의 비명"] = {
284941,
284942,
},
["감시관의 감옥"] = {
284946,
284947,
284948,
284949,
315383,
},
["마이에브의 글레이브"] = {
284951,
284952,
},
["죽은 앵무새"] = {
284954,
},
["용해된 금속 운반"] = {
284955,
},
["마이에브의 유도"] = {
284956,
},
["고통의 끝"] = {
284957,
},
["그림자 떠나기"] = {
284962,
284963,
},
["Vol'jin Escorted"] = {
284964,
},
["승강기로 순간이동"] = {
284967,
},
["Kill Credit: Delaryn's Body Found"] = {
284969,
},
["Lantern Aura"] = {
284970,
284980,
},
["Purified Shard of the Scale - Equip Effect - New Version 8.1"] = {
284971,
},
["Kill Credit: Level Up Training"] = {
284972,
285068,
},
["레벨 상승: 훈련 완료"] = {
284974,
285067,
},
["Kill Credit: Training Skill - Normal Wildlife"] = {
284981,
},
["Blight Trigger"] = {
284985,
285011,
},
["라미나리아 위치로 이동"] = {
284993,
},
["좀비 가루"] = {
284994,
284995,
292269,
},
["래리 평판 녀석 1이 가까이에 있음"] = {
284996,
},
["물풀로 휘감은 주먹"] = {
284997,
285378,
},
["벼리기!"] = {
284999,
285001,
},
["물풀 구속"] = {
285000,
285002,
},
["좀비 가루 토템"] = {
285003,
},
["기억 되짚기"] = {
285004,
},
["Larry Rep Dude 1 - Interact Credit"] = {
285008,
},
["독 두꺼비 점액"] = {
285010,
},
["나타노스에게 신호 보내기"] = {
285012,
285013,
},
["동전 세례"] = {
285014,
285027,
285046,
},
["Cancel Signal Nathanos"] = {
285016,
},
["심연의 격노"] = {
285017,
285040,
285064,
285070,
285071,
285072,
288061,
288109,
288113,
288115,
},
["Shiny Shard of the Scale - Equip Effect - New Version 8.1"] = {
285023,
},
["Larry Rep Dude 2 - Interact Credit"] = {
285033,
},
["래리 평판 녀석 2"] = {
285035,
},
["래리 평판 녀석 2가 가까이에 있음"] = {
285036,
},
["Cancel Auras (DNT)"] = {
285043,
353496,
354014,
354301,
363285,
},
["두꺼비 독소"] = {
285044,
},
["신성화되지 않은 폭풍 은 광석 생성"] = {
285051,
},
["침묵하라, 필멸자여!"] = {
285057,
},
["경악하여 굳어버림"] = {
285059,
},
["느조스의 선물"] = {
285061,
295689,
313334,
313609,
},
["선물을 받은 자"] = {
285062,
},
["Nazjatar Rep Dude 2 - XP Bar"] = {
285065,
},
["얼어붙는 파도물골"] = {
285075,
},
["브란 소환 유지"] = {
285076,
},
["향상된 심해 짧은바지"] = {
285077,
},
["향상된 심해 장갑"] = {
285078,
},
["향상된 안개비늘 장화"] = {
285079,
},
["향상된 안개비늘 경갑"] = {
285080,
},
["향상된 폭풍강철 요대"] = {
285081,
},
["향상된 폭풍강철 다리보호대"] = {
285082,
},
["향상된 폭풍우 장화"] = {
285083,
},
["향상된 폭풍우 다리보호구"] = {
285084,
},
["강화된 심해 짧은바지"] = {
285085,
},
["강화된 심해 장갑"] = {
285086,
},
["강화된 안개비늘 장화"] = {
285087,
},
["강화된 안개비늘 경갑"] = {
285088,
},
["강화된 폭풍강철 요대"] = {
285089,
},
["강화된 폭풍강철 다리보호대"] = {
285090,
},
["강화된 폭풍우 장화"] = {
285091,
},
["강화된 폭풍우 다리보호구"] = {
285092,
},
["달궈진 심해 짧은바지"] = {
285093,
},
["달궈진 심해 장갑"] = {
285094,
},
["달궈진 안개비늘 장화"] = {
285095,
},
["달궈진 안개비늘 경갑"] = {
285096,
},
["달궈진 폭풍강철 요대"] = {
285097,
},
["달궈진 폭풍갈철 다리보호대"] = {
285098,
},
["달궈진 폭풍우 장화"] = {
285099,
},
["달궈진 폭풍우 다리보호구"] = {
285100,
},
["칠흑 같은 어둠 - 초기화"] = {
285137,
},
["GreenReset"] = {
285138,
},
["적 뒤집개"] = {
285150,
285152,
285153,
},
["전당"] = {
285159,
},
["요새"] = {
285161,
316605,
},
["Tidal Empowerment Dummy"] = {
285164,
285174,
},
["Objective Complete - Incursions"] = {
285170,
},
["망각의 균열"] = {
285180,
285185,
285210,
285214,
285225,
285226,
},
["부착식 톱날"] = {
285191,
},
["AI Grant Healthstone Charges"] = {
285192,
},
["메마른 죽음"] = {
285195,
289926,
},
["조여오는 가시덩굴 던지기"] = {
285198,
285218,
285219,
285220,
285870,
286148,
286149,
286172,
286571,
289329,
},
["지뢰매설기"] = {
285199,
},
["족장의 힘"] = {
285208,
285216,
},
["리아나 소환"] = {
285211,
285238,
285262,
285337,
285338,
285935,
285936,
},
["아쉬알라 타기"] = {
285217,
},
["영혼 수집됨"] = {
285222,
},
["Kill Credit: Training Skill - Large Wildlife"] = {
285235,
},
["Cleansing"] = {
285240,
},
["파열의 강타"] = {
285250,
407125,
},
["파도 정령 소환"] = {
285257,
},
["Xal'atath Consumes"] = {
285258,
},
["오크 머리 들기"] = {
285260,
},
["Kill Credit: Training Skill - Normal Naga"] = {
285263,
},
["Kill Credit: Training Skill - Large  Naga"] = {
285264,
},
["Kill Credit: Training Skill - Normal Ghost"] = {
285265,
},
["Clean me!"] = {
285273,
},
["선물 제거"] = {
285278,
297664,
1289168,
},
["가혹한 파도"] = {
285280,
285281,
},
["Throw Orc Head"] = {
285282,
},
["갤리윅스 도주용 장치"] = {
285283,
285284,
285286,
285287,
285288,
285289,
},
["Spawn Orc Head"] = {
285291,
},
["얼어붙은 파도"] = {
285292,
285302,
285305,
},
["노.위.추. 활성화"] = {
285293,
285294,
285312,
285313,
285314,
286180,
286181,
286182,
286183,
286184,
286185,
},
["빛 비추기"] = {
285295,
285486,
285937,
452895,
452903,
452905,
460269,
},
["Ready to Use the Lantern"] = {
285296,
},
["그가 쓰러진 자리"] = {
285298,
},
["브원삼디 대면"] = {
285300,
},
["Embassy Credit"] = {
285303,
285317,
},
["Order Army (DNT)"] = {
285304,
288863,
289217,
},
["Order Fleet (DNT)"] = {
285306,
},
["Launch Next Quest"] = {
285308,
},
["라케라의 군대"] = {
285309,
},
["속삭임의 장막"] = {
285310,
292590,
292594,
},
["Cancel G.P.G. Aura"] = {
285315,
285316,
},
["충격의 폭풍"] = {
285319,
285321,
285322,
},
["Order Flyers (DNT)"] = {
285320,
},
["유해 발굴"] = {
285327,
},
["Kali - Test Channel"] = {
285328,
},
["기이한 재생력"] = {
285333,
},
["잔달라 비행병"] = {
285336,
},
["수수께끼의 안개"] = {
285341,
},
["강화의 물결"] = {
285342,
285348,
},
["인간 변신 물약"] = {
285343,
285429,
287431,
290426,
290429,
290685,
},
["느조스의 광기 깃든 시선"] = {
285345,
285932,
285951,
286110,
295737,
},
["불의 역병"] = {
285346,
285347,
285349,
285355,
290212,
},
["폭풍의 비명"] = {
285350,
285426,
287144,
},
["Play RTC: [TNW] Tyrande's Darkening Event"] = {
285352,
},
["Play RTC: [TNW] Tyrande's Darkening"] = {
285354,
291099,
},
["지뢰 발사"] = {
285356,
},
["티셔츠 애호가"] = {
285357,
},
["탈란지의 지원"] = {
285358,
},
["느조스의 꿰뚫는 시선"] = {
285359,
285367,
},
["빛의 여왕의 정점"] = {
285360,
},
["달 장로의 귀환석"] = {
285362,
},
["탈란지와 바인"] = {
285364,
287935,
},
["Summon Talanji Ride (DNT)"] = {
285365,
288348,
288354,
288668,
},
["Electric Wake Freezing Tidepool Absorb Visual"] = {
285371,
},
["느조스의 눈"] = {
285376,
309961,
311454,
},
["B.4.T.T.L.3. 지뢰"] = {
285377,
1215039,
1215072,
1216431,
1216432,
1216433,
},
["원시 분노"] = {
285381,
468881,
},
["물풀 휘감기"] = {
285382,
},
["바인과 탈란지 소환 해제"] = {
285387,
},
["추진제 분출"] = {
285388,
285468,
318587,
1216282,
1216286,
1216397,
1216402,
},
["바인과 탈란지 취소"] = {
285389,
},
["발키르 대면"] = {
285392,
285395,
},
["볼진 취소"] = {
285396,
},
["부두술의 고리"] = {
285397,
285401,
},
["망각의 구슬 공격 정지"] = {
285398,
285399,
},
["[DNT] GY's test spell"] = {
285400,
},
["Energized Remnant Visual"] = {
285419,
},
["브원삼디의 죽음의 문"] = {
285421,
285422,
285439,
285480,
},
["덜렁발의 사랑스러운 귀환석"] = {
285424,
},
["충만한 잔재 소환"] = {
285425,
},
["안개 속 불길"] = {
285428,
},
["수도사 영웅 난이도 전용"] = {
285430,
},
["\"은닉\" 화염포"] = {
285437,
285440,
285443,
294977,
},
["석화의 별빛"] = {
285441,
285442,
},
["느조스의 선물: 암연"] = {
285446,
285453,
285457,
285461,
285462,
285465,
285467,
},
["혼란 폭탄"] = {
285454,
285460,
},
["얼음의 고리"] = {
285459,
287198,
287199,
288213,
290036,
305501,
},
["한밤의 사건 마무리"] = {
285463,
285464,
},
["천둥 충격기"] = {
285469,
285470,
},
["얼어붙은 흐름"] = {
285471,
285472,
},
["티셔츠 발사기"] = {
285473,
285474,
},
["카자마이트 쇄도"] = {
285475,
285476,
},
["암연"] = {
285477,
},
["무력의 충격"] = {
285478,
},
["거인의 야성"] = {
285482,
285483,
},
["등불 사용 준비"] = {
285487,
285938,
},
["휩싸는 뿌리"] = {
285488,
285613,
286416,
286499,
286776,
},
["검은아귀의 힘"] = {
285489,
285490,
},
["다음 퀘스트 실행"] = {
285493,
286592,
287178,
},
["구루바시의 자긍심"] = {
285499,
285500,
},
["집중의 루비 시각 효과"] = {
285502,
},
["비전 자수정 시각 효과"] = {
285505,
},
["탄약통"] = {
285507,
285508,
285566,
292899,
292900,
},
["누더기골렘 목줄"] = {
285510,
},
["쇠뇌 조종"] = {
285511,
1234739,
1237386,
1238884,
1238885,
},
["\"Dead of Night\" Begin"] = {
285517,
},
["\"The Dead of Night\" Text Cooldown"] = {
285518,
},
["푸른용의 머리 의상"] = {
285519,
},
["녹색용의 머리 의상"] = {
285520,
},
["푸른용의 몸통 의상"] = {
285521,
},
["녹색용의 몸통 의상"] = {
285522,
},
["푸른용의 꼬리 의상"] = {
285523,
},
["녹색용의 꼬리 의상"] = {
285524,
},
["조의 표하기"] = {
285525,
305185,
},
["반투스 룬: 빛의 용사"] = {
285535,
285553,
},
["반투스 룬: 그롱"] = {
285536,
285554,
},
["반투스 룬: 비취불길의 대가"] = {
285537,
285555,
289195,
289196,
},
["반투스 룬: 금은보화"] = {
285538,
285556,
},
["반투스 룬: 선택받은 자의 비밀의회"] = {
285539,
285557,
},
["반투스 룬: 왕 라스타칸"] = {
285540,
285558,
},
["반투스 룬: 땜장이왕 멕카토크"] = {
285541,
285559,
},
["반투스 룬: 폭풍장벽 봉쇄군"] = {
285542,
285560,
},
["반투스 룬: 여군주 제이나 프라우드무어"] = {
285543,
285561,
},
["알 수 없는 공포"] = {
285562,
285713,
},
["Initial talk at Rastakhan's body (DNT)"] = {
285563,
291575,
},
["부식 담즙"] = {
285565,
388349,
460976,
470612,
1292185,
},
["토깽"] = {
285568,
286187,
},
["메마른 사격"] = {
285570,
285866,
},
["\"한밤의 사건\" 시작"] = {
285571,
},
["무덤 화살"] = {
285572,
288693,
},
["적 윤곽 표시"] = {
285573,
285574,
},
["쾅오름차기"] = {
285579,
},
["잔달라 보고로 순간이동"] = {
285580,
},
["영웅의 뜀뛰기"] = {
285581,
},
["_JKL - Test Confirmation Prompt"] = {
285583,
},
["바르굴 남성용 방패"] = {
285589,
},
["브원삼디의 인장"] = {
285590,
285592,
286664,
286669,
286671,
286695,
291156,
},
["반투스 룬: 다자알로 전투"] = {
285591,
285639,
285640,
285641,
},
["Ghost Trap Stealth (DNT)"] = {
285593,
},
["어둠의 각성"] = {
285599,
285807,
286784,
453271,
},
["Invis Self"] = {
285601,
},
["암영의 구속"] = {
285603,
285604,
285605,
285618,
285635,
285636,
286493,
286494,
286517,
},
["거대확대됨"] = {
285622,
285841,
285999,
286179,
286230,
287425,
287430,
},
["발키르 의식"] = {
285625,
},
["발키르 의식 보호 중"] = {
285626,
285627,
},
["_JKL - Item Targeting Test"] = {
285631,
},
["모든 발키르 의식 취소"] = {
285633,
},
["범의 장법"] = {
285634,
},
["느조스의 선물: 실성"] = {
285638,
285642,
},
["전투의 울음소리"] = {
285643,
},
["마력 깃든 티키 가면"] = {
285644,
},
["쉬엔의 영혼"] = {
285645,
285647,
286497,
287015,
287016,
},
["Cancel Auras Clean Up"] = {
285648,
291585,
},
["채울 수 없는 고통"] = {
285652,
295609,
},
["쓸모없는 자는 양분으로"] = {
285653,
285676,
},
["다른 배의 위협 수준 제거"] = {
285656,
},
["우끼끼찌릿봇 핵"] = {
285658,
285659,
285661,
},
["우끼끼찌릿봇 핵 방출"] = {
285660,
},
["Kill Credit: Val'kyr Ritual Defended"] = {
285664,
},
["짓뭉개짐"] = {
285671,
289858,
294928,
300895,
342396,
361941,
364000,
364015,
430555,
442242,
442296,
1234251,
1244367,
},
["가지치기 칼날"] = {
285673,
},
["기둥에 앉은 퀴즐라 (고블린 여성)"] = {
285675,
},
["어린 비수집 상어"] = {
285678,
},
["가열 중!"] = {
285682,
},
["상어 차기"] = {
285684,
},
["느조스의 선물: 광기"] = {
285685,
},
["폭발성 산"] = {
285691,
1312138,
1312139,
1312140,
1312141,
1312142,
1312143,
},
["Periodic Energy Check"] = {
285692,
},
["고착식 투명화 마력장"] = {
285693,
285731,
},
["산성 폭격수 주문"] = {
285695,
},
["Ancient Drust Ash Visual (DNT)"] = {
285698,
},
["[DNT] Cosmetic Bruto Passengers"] = {
285705,
},
["진홍 청어 미끼"] = {
285706,
285895,
},
["AI Buff Watcher"] = {
285707,
},
["Frozen Solid Summon"] = {
285709,
},
["[DNT] Crowd Scene"] = {
285710,
},
["Translocation Pedestal Visual (Arcane Orb)"] = {
285714,
},
["Cancel Acid Bomber Spells"] = {
285715,
},
["Grain Sack Visual"] = {
285723,
},
["베사라의 조각"] = {
285724,
285729,
285730,
287498,
},
["Cosmetic - Lava Geyser"] = {
285733,
},
["Cosmetic - Lava Bubble"] = {
285735,
},
["불타는 일월식"] = {
285738,
285812,
},
["Exit Iron Star (No Teleport)"] = {
285740,
},
["단상 활성화"] = {
285744,
},
["\"Dark Ranger Round-up\" Text Cooldown"] = {
285746,
},
["Shift Phase"] = {
285747,
287024,
287056,
292143,
309818,
350756,
417553,
},
["탈란지 탈것 내리기"] = {
285749,
},
["Fire Ship to Ship Cannons Checker"] = {
285751,
285754,
},
["Play IGC: [TOD] Terror of Darkshore"] = {
285752,
},
["Cosmetic - Boss Submerged"] = {
285753,
},
["톨 다고르 탈출"] = {
285755,
},
["교착"] = {
285758,
},
["무장 해제 중"] = {
285763,
374590,
1248851,
1255147,
},
["감시관의 글레이브"] = {
285765,
285766,
285791,
285794,
287048,
},
["8.0 Raid - Uldir - Reorigination Array - Boss Killed Credit"] = {
285767,
},
["플레이어에게 문장 방출 경고 (응징) - 프리다"] = {
285768,
},
["플레이어에게 문장 방출 경고 (징벌) - 프리다"] = {
285769,
},
["플레이어에게 눈부신 신념 경고"] = {
285771,
},
["우샤 아이가우지 소환"] = {
285772,
285778,
},
["Ping Actors"] = {
285774,
292202,
},
["Conversation: Megs and Morton's Plan"] = {
285781,
},
["프라우드무어로 변신"] = {
285783,
285796,
286083,
},
["고블린 추적기"] = {
285784,
},
["Temp Kill Credit"] = {
285785,
},
["고블린 분대 감지"] = {
285786,
285787,
285788,
285789,
},
["유속 제어"] = {
285797,
},
["화신 파괴자"] = {
285798,
},
["대상 깃발"] = {
285800,
285801,
286098,
286099,
},
["Marker Flag Ping"] = {
285802,
},
["아제라이트 추출기"] = {
285806,
285848,
},
["고블린 찌르기"] = {
285809,
285824,
},
["추출기 설치"] = {
285811,
285850,
},
["불멸의 수호자 소환"] = {
285820,
286165,
},
["Phase"] = {
285821,
},
["Real Big Power: Cosmetic Phase"] = {
285830,
},
["아제라이트 추출"] = {
285836,
285837,
285856,
},
["지휘관의 사기"] = {
285838,
},
["Jump Starting"] = {
285839,
},
["Apply Equipment"] = {
285842,
},
["붉은마루 타란툴라"] = {
285843,
},
["시동 걸기"] = {
285845,
298897,
299112,
},
["경비병이 가까이 있음"] = {
285847,
285849,
285851,
285852,
285872,
},
["아제라이트 추출 중"] = {
285854,
},
["쇠약의 발차기"] = {
285855,
286486,
},
["들어차기"] = {
285857,
},
["잘아타스 배치"] = {
285862,
},
["그롱의 굴"] = {
285863,
},
["완멋자죽포 타기"] = {
285864,
285865,
285914,
288468,
288471,
288476,
288583,
288584,
288585,
288586,
288591,
},
["Maiev's Melee Range"] = {
285869,
},
["그롱이 가까이에 있음"] = {
285876,
},
["Quest Launch"] = {
285877,
285965,
410292,
},
["정신 지우기"] = {
285878,
285879,
286706,
286708,
287931,
},
["전초기지 강화"] = {
285881,
285962,
286355,
286412,
286668,
286756,
},
["Credit - Soul Absorbed"] = {
285886,
},
["Soul Energy Big Fill"] = {
285887,
},
["난폭한 후려갈기기"] = {
285893,
285894,
289489,
},
["잘아타스 먹이기"] = {
285896,
},
["반투스 룬: 잠들지 못하는 비밀결사단"] = {
285897,
285900,
},
["반투스 룬: 공허의 전령 우우나트"] = {
285898,
285901,
},
["Hide Boat Ride NPCs"] = {
285899,
},
["반투스 룬: 폭풍의 용광로"] = {
285902,
285925,
285926,
285927,
},
["Teleport Pad"] = {
285905,
},
["[DNT] Ping"] = {
285906,
285908,
299183,
305775,
368423,
368561,
368562,
368873,
369027,
369315,
369430,
369464,
396946,
396947,
396949,
396950,
396951,
396952,
396953,
396955,
396956,
412039,
418511,
419080,
420352,
421477,
423553,
424971,
428989,
434746,
435212,
435463,
435542,
441719,
441787,
442203,
443647,
445953,
445954,
445956,
456615,
456917,
457350,
457647,
457649,
459661,
459862,
463757,
467845,
467846,
467847,
468505,
468533,
469581,
1214365,
1214366,
1214942,
1221924,
1222885,
1225659,
1227021,
1227067,
1237914,
1238927,
1250911,
1254045,
1254068,
1254069,
1254091,
1256538,
1256539,
1256797,
1258859,
1260238,
1266334,
1266672,
1279702,
1300522,
1300700,
1300726,
1302389,
1306078,
},
["밤 전사의 축복"] = {
285907,
290834,
},
["Blight Visual"] = {
285909,
},
["Kill Credit + Teleport"] = {
285912,
},
["Telaamon Duel"] = {
285913,
},
["지친 자세"] = {
285920,
285922,
},
["높은 커브볼"] = {
285921,
},
["Teleport: Dwarf Paladin"] = {
285930,
},
["Teleport: Zandalari Paladin"] = {
285931,
},
["Water Channel Omni"] = {
285934,
},
["구속 중"] = {
285939,
285954,
300416,
},
["쾌속의 바람"] = {
285945,
},
["Air Channel Omni"] = {
285946,
},
["Soul Missile (DNT)"] = {
285947,
},
["Fire Channel Omni"] = {
285952,
288781,
},
["표시 깃발"] = {
285955,
},
["깃발 도발"] = {
285956,
},
["Horde Crate Visual"] = {
285957,
},
["잔이 차오른다"] = {
285958,
285959,
290186,
},
["그롱 소환"] = {
285960,
287170,
},
["Exit (DNT)"] = {
285961,
285992,
290204,
290205,
290206,
},
["원기 회복의 활력"] = {
285966,
},
["Dust Cloud Impact (Massive)"] = {
285967,
},
["WIP Trap Announce"] = {
285969,
},
["잔달라 군대"] = {
285970,
},
["파괴 대포 난사"] = {
285972,
},
["Earth Channel Omni"] = {
285977,
},
["Kill Credit: Hopper Phase Survived"] = {
285983,
},
["Shared - Arena - On Match End - Both Teams"] = {
285984,
},
["Shared - Arena - On Match End - Winning Team"] = {
285985,
},
["Shared - Arena - On Match End - Losing Team"] = {
285986,
},
["Worship Cosmetic"] = {
285987,
285988,
},
["그롱"] = {
285990,
286216,
286365,
},
["Finish Ride (DNT)"] = {
285991,
},
["흉포한 고함"] = {
285994,
285996,
285998,
290574,
290575,
456146,
},
["Outpost Upgrade: Zul'jan Ruins"] = {
286005,
},
["IGC 재생: [TOD] 어둠해안의 공포"] = {
286006,
},
["때려주세요!"] = {
286023,
286553,
287398,
287406,
290477,
295586,
296337,
},
["황금 집중"] = {
286026,
},
["기절봇 자폭 타이머"] = {
286030,
286034,
},
["귀족 정원사의 귀환석"] = {
286031,
},
["폭발하는 황금"] = {
286033,
286035,
286038,
286039,
},
["WIP 광포한 박쥐 탈출 감정표현"] = {
286036,
},
["황금 폭발"] = {
286040,
291578,
},
["기절봇 고 에너지 경고 시각 효과"] = {
286041,
},
["순간이동: 금은보화"] = {
286043,
},
["순간이동: 로아 의회"] = {
286044,
},
["순간이동: 왕 라스타칸"] = {
286045,
},
["순간이동: 멕카토크"] = {
286048,
286519,
},
["혈기 왕성한 연회 장식"] = {
286049,
},
["혈기 왕성한 연회"] = {
286050,
287108,
287110,
287112,
},
["초고출력"] = {
286051,
},
["순간이동: 바다 사제 항구"] = {
286052,
},
["순간이동: 제이나"] = {
286053,
},
["무지막지한 고통을 주는 공격"] = {
286059,
},
["영웅 활성화 오라"] = {
286076,
},
["프라우드무어 변신 해제"] = {
286078,
286151,
},
["마나찰랑 연결: 놈리건"] = {
286079,
},
["톨 다고르 입장"] = {
286080,
},
["WIP 전선 방어 감정표현"] = {
286088,
},
["Teleport Players"] = {
286090,
286114,
297567,
},
["엄브릭 소환"] = {
286093,
286096,
},
["전차를 탄 켈시 소환"] = {
286095,
286097,
288448,
},
["감시관와 대화"] = {
286100,
},
["표지 도달"] = {
286101,
},
["Waiting"] = {
286102,
},
["조작 중!"] = {
286105,
},
["모든 소환 취소 (DNT)"] = {
286111,
},
["탈것 내리기 소환 (DNT)"] = {
286112,
},
["퀘스트 점수: 로른스타 광산 점령"] = {
286113,
},
["대화: 표식에 도달"] = {
286115,
},
["Orange Visual"] = {
286116,
},
["Conversation: Test Intelligence"] = {
286118,
},
["그림자 정화"] = {
286119,
436130,
1218018,
1218019,
},
["처치 점수: 표지 도달"] = {
286120,
},
["복제의 그림자"] = {
286121,
286130,
286131,
286175,
382506,
},
["Conversation: Test Strength"] = {
286128,
},
["보호막 종료"] = {
286132,
},
["보호막 생성 주문"] = {
286133,
286137,
287759,
},
["전장 보너스 주사위"] = {
286134,
},
["변신 가능"] = {
286136,
290258,
},
["능력 갱신"] = {
286141,
},
["느조스의 손길"] = {
286146,
},
["표식 표시"] = {
286150,
},
["주황색 스패너"] = {
286152,
},
["Conversation: Testing Complete"] = {
286155,
},
["순간이동 판"] = {
286160,
286162,
286200,
397264,
1213592,
1213609,
},
["Holding Treasure Sack + Pirate Flag (Kul Tiran Skinny Male)"] = {
286173,
},
["안개항해 해적단 깃발"] = {
286177,
},
["보정"] = {
286178,
440722,
440726,
440727,
458102,
1232058,
1232059,
1232060,
},
["Kill Credit: Core Calibrated"] = {
286188,
},
["보라색 닭"] = {
286192,
},
["초강력 기절"] = {
286194,
},
["Purple Visual"] = {
286195,
},
["안개항해 광란"] = {
286196,
},
["깃발 오라"] = {
286197,
},
["Use GPG Target Mirror Image"] = {
286198,
286205,
286238,
286240,
},
["Use GPG 1 Target Mirror Image"] = {
286199,
286239,
286243,
},
["Use GPG Target Visual"] = {
286201,
286237,
286241,
},
["떠 다니는 영혼"] = {
286202,
},
["Green Visual"] = {
286214,
},
["녹색 용수철"] = {
286215,
},
["Yellow Visual"] = {
286217,
},
["노란색 나사"] = {
286219,
},
["거대확대하기"] = {
286220,
286228,
286248,
},
["Blue Visual"] = {
286223,
},
["파란색 기어"] = {
286226,
},
["빛의 칙령"] = {
286229,
286231,
286232,
395605,
1241646,
1261217,
1265781,
},
["PvP Flag - Alliance Cosmetic"] = {
286233,
},
["PvP Flag - Horde Cosmetic"] = {
286234,
},
["Ghost Trap Activated (DNT)"] = {
286236,
},
["Conversation: Marker Reached"] = {
286246,
},
["대기 중: 추천하지 않음"] = {
286251,
},
["Conversation: Not Recommended"] = {
286252,
},
["Conversation: Noted"] = {
286253,
},
["대기 중: 참고함"] = {
286254,
},
["순간이동: 세프 이웬의 성소"] = {
286255,
},
["안개항해 해적단 일일 체험"] = {
286257,
},
["안개항해 해적단 소환"] = {
286258,
},
["Shield Generator Spawn Visual"] = {
286259,
},
["Lantern Target Visual Mirror Image"] = {
286261,
286264,
286286,
},
["Lantern Target Visual"] = {
286265,
286266,
286287,
286288,
},
["꼬마선장 크래커스"] = {
286268,
},
["Conversation: He's Big!"] = {
286273,
},
["낡은 망토"] = {
286277,
},
["뿌리 내리기"] = {
286278,
},
["안개항해 포화"] = {
286280,
},
["Shield Generator Killed Debuff"] = {
286282,
},
["Shield Generator Killed Debuff Tester"] = {
286283,
},
["Kill Shield Generator"] = {
286285,
},
["수호자 생명력 추적기"] = {
286291,
},
["AI Cast - Cannon Barrage"] = {
286293,
},
["로켓 연발 사격"] = {
286295,
},
["실바나스 떠남"] = {
286308,
},
["Summon Mole Machine 01"] = {
286311,
},
["Summon Mole Machine 02"] = {
286312,
},
["시험용 폭격기 탑승 중"] = {
286323,
},
["화염수호정령 소환"] = {
286325,
286359,
},
["불꽃 마술사의 귀환석"] = {
286331,
},
["포병에게 신호 보내기"] = {
286332,
},
["검투사의 안전장치"] = {
286341,
286342,
288756,
293809,
},
["검투사의 저주"] = {
286348,
286349,
294127,
302144,
305105,
305106,
305108,
305109,
305249,
305251,
305252,
358259,
360090,
363715,
},
["꿀범벅"] = {
286351,
},
["대기 중: 일단 여기까지"] = {
286352,
},
["가을 축제 구경꾼의 귀환석"] = {
286353,
},
["두려움!"] = {
286363,
},
["Scroll Visual"] = {
286376,
},
["창 강하"] = {
286377,
286386,
286389,
286391,
},
["안정"] = {
286380,
465184,
},
["꿀 바른 고기 파이"] = {
286381,
},
["창공의 힘"] = {
286390,
286392,
286393,
326732,
326733,
},
["수확기 소환"] = {
286398,
},
["조여오는 가시덩굴"] = {
286404,
},
["수확기에게 붙잡힘"] = {
286406,
},
["제이나 생명력 70%"] = {
286411,
287968,
},
["박격포 신호"] = {
286413,
},
["Kill Shield Generator Instakill and Visual"] = {
286417,
},
["개인 위상 취소"] = {
286419,
286456,
},
["우현 승선 부대"] = {
286421,
},
["Driver Visual"] = {
286422,
},
["영혼의 분산"] = {
286430,
},
["괴저 핵"] = {
286431,
286433,
286434,
},
["괴저 핵 방출"] = {
286435,
},
["소용돌이치는 비취 폭풍"] = {
286436,
286439,
},
["다차원 애완동물 차원문"] = {
286438,
},
["바다"] = {
286442,
286444,
},
["괴저 연계"] = {
286450,
289568,
},
["역류: 바다"] = {
286457,
},
["역류: 폭풍"] = {
286458,
},
["역류: 공허"] = {
286459,
},
["Conversation: Abort!"] = {
286460,
},
["로봇 충전"] = {
286462,
286463,
286720,
286722,
},
["보호막 생성기 배치"] = {
286465,
},
["우현 승선 부대 생성"] = {
286470,
},
["위잉툴라"] = {
286472,
286478,
286514,
},
["충전된 일격"] = {
286473,
443439,
443440,
},
["깃털이"] = {
286474,
302954,
},
["Stun Bot Death Visual"] = {
286479,
},
["조작 방지 충격"] = {
286480,
286516,
},
["아기 천둥도마뱀"] = {
286482,
},
["파쿠의 자식"] = {
286483,
},
["크라그와의 자손"] = {
286484,
},
["Conversation: Enough for Now"] = {
286485,
},
["조화로운 정신"] = {
286487,
286488,
},
["다가오는 불길"] = {
286501,
},
["포격 소환"] = {
286506,
},
["치명적인 도끼 질풍"] = {
286509,
},
["댈린 요새 암살 위상 변화"] = {
286522,
},
["Check if quests accepted (DNT)"] = {
286530,
286933,
305995,
306109,
325586,
},
["Conversation: My Choice"] = {
286535,
},
["파도사제 영혼 소환"] = {
286544,
},
["파도여사제 영혼 소환"] = {
286545,
},
["칼날 물기"] = {
286546,
},
["변환식: 약초를 닻으로"] = {
286547,
},
["Light's Judgment (DNT)"] = {
286557,
},
["파도의 장막"] = {
286558,
},
["거대확대"] = {
286559,
},
["탈란지의 미풍"] = {
286564,
286566,
},
["방해의 그림자"] = {
286567,
},
["탈란지 추방"] = {
286568,
},
["놈리건으로 순간이동"] = {
286569,
},
["전쟁노래 협곡 음악 호드"] = {
286572,
},
["악감정은 없다"] = {
286573,
286579,
286581,
289467,
459546,
459547,
},
["기계 바퀴벌레"] = {
286574,
},
["전쟁노래 협곡 음악 얼라이언스"] = {
286575,
},
["오염쥐"] = {
286576,
},
["Scepter Swapped Credit"] = {
286578,
},
["자동경보멍멍"] = {
286582,
},
["걸음아 날 살려라!"] = {
286583,
},
["준비 음악"] = {
286584,
},
["츠지의 춤"] = {
286585,
286586,
286587,
325201,
325202,
438439,
438443,
},
["창 잡기"] = {
286590,
},
["Cancel Fog (DNT)"] = {
286591,
},
["Zuldazar Attack (DNT)"] = {
286594,
},
["기가볼트 폭탄"] = {
286597,
286646,
287757,
},
["AI Cast - Gyrocopter Bomb"] = {
286598,
},
["자이로콥터 조종사에게 신호 보내기"] = {
286599,
},
["Hide Rakera (DNT)"] = {
286600,
288673,
},
["Hide Talanji (DNT)"] = {
286601,
},
["Hide Rokhan (DNT)"] = {
286602,
288670,
},
["Grappling Hook Rope Effect"] = {
286604,
286620,
},
["격류 팽창"] = {
286606,
286618,
286619,
286626,
286627,
286629,
286633,
287571,
},
["Cancel Hide Rakera (DNT)"] = {
286607,
},
["Cancel Hide Talanji (DNT)"] = {
286608,
},
["Cancel Hide Rokhan (DNT)"] = {
286609,
},
["Cancel Raptor Summon (DNT)"] = {
286610,
},
["Trigger Raal"] = {
286611,
},
["Mole Machine Cosmetics"] = {
286614,
},
["Ride Raal's Pterrordax (DNT)"] = {
286628,
286632,
},
["핏빛 희석"] = {
286630,
},
["핏빛 재구축"] = {
286631,
},
["Cancel Pterrordax Summon (DNT)"] = {
286634,
},
["Teleport: Zuldazar Raid"] = {
286635,
},
["엑소다르 차원문 정신 집중"] = {
286636,
},
["Teleport: Crucible of Storms"] = {
286637,
},
["힘의 유물"] = {
286638,
286639,
286642,
286643,
1231340,
1232265,
},
["Send Event: Flying Machine Arrives"] = {
286640,
},
["Play Blood Moon Cinematic"] = {
286641,
},
["핏빛 기원"] = {
286644,
},
["핏빛 열분해"] = {
286647,
},
["앞으로 뛰어내리기"] = {
286648,
},
["핏빛 색층 분석법"] = {
286649,
},
["핏빛 재측정"] = {
286651,
},
["핏빛 손질"] = {
286652,
},
["핏빛 수선"] = {
286654,
},
["Trainned Pterrordax - Exit at Target"] = {
286655,
290081,
},
["Scenario Complete"] = {
286662,
299154,
},
["Wipe Teleport"] = {
286663,
288396,
288397,
},
["핏빛 추출"] = {
286665,
},
["Ping Summons"] = {
286676,
311221,
312444,
314499,
322241,
},
["Summon Sentry Bunny"] = {
286697,
286707,
291921,
310983,
311297,
},
["브원삼디의 눈길"] = {
286699,
},
["마력 핵 생성"] = {
286702,
286712,
},
["자연 집중 전체"] = {
286705,
},
["판다리아 차원문 정신 집중"] = {
286709,
},
["X-52 비행체 격추기"] = {
286710,
286711,
286713,
},
["Ruby Visual"] = {
286715,
},
["Opal Visual"] = {
286716,
},
["Cosmetic - Gnome w/ Gun"] = {
286717,
},
["Brewmaiden Despawn Control Aura"] = {
286718,
},
["Emerald Visual"] = {
286721,
},
["Topaz Visual"] = {
286723,
},
["Mekkatorque Phase Token Dummy"] = {
286728,
},
["Cosmetic - Black Smoke + Fire"] = {
286730,
},
["가짜 공격"] = {
286734,
},
["조작 방지 프로토콜"] = {
286735,
},
["잿불의 격노"] = {
286737,
},
["해변으로 이동"] = {
286738,
},
["잿불단의 축복"] = {
286739,
},
["괴저 강타"] = {
286742,
},
["달 집중"] = {
286743,
},
["Always Hit Effect Flag Test"] = {
286745,
},
["Always Hit Effect Flag Test (Heartbeat Resist)"] = {
286746,
},
["폭풍우를 부르는 왕관"] = {
286750,
},
["Ping Dissenter: Reason"] = {
286759,
},
["Ping Dissenter: Threaten"] = {
286760,
},
["Ping Dissenter: Attack"] = {
286761,
},
["Kill Credit: Zocalo Dissenter"] = {
286762,
},
["밤 전사의 분노"] = {
286777,
289156,
289157,
289159,
},
["파멸의 집중"] = {
286779,
},
["공포의 멍멍 소리"] = {
286780,
},
["주기적인 상자 투척"] = {
286781,
},
["브웨프야 조종"] = {
286782,
},
["아제라이트 탄약"] = {
286783,
286800,
286801,
286890,
286918,
},
["Cancel Conversation (DNT)"] = {
286787,
287458,
},
["꼬마 거미전차"] = {
286790,
},
["역병의 칼날"] = {
286802,
286803,
286805,
},
["브라운포우 치유"] = {
286804,
},
["Diamond Visual"] = {
286806,
},
["검은가지 대기열 등록"] = {
286808,
},
["Sapphire Visual"] = {
286812,
},
["고통받는 수호자들 대기열 등록"] = {
286813,
},
["알른의 균열 대기열 등록"] = {
286814,
},
["비전의 수로 대기열 등록"] = {
286815,
},
["왕립 도서관 대기열 등록"] = {
286816,
},
["밤의 첨탑 대기열 등록"] = {
286817,
},
["배반자의 탑 대기열 등록"] = {
286818,
},
["용맹의 시험 대기열 등록"] = {
286819,
},
["지옥의 관문 대기열 등록"] = {
286820,
},
["통곡의 전당 대기열 등록"] = {
286822,
},
["화신의 방 대기열 등록"] = {
286823,
},
["기만자의 몰락 대기열 등록"] = {
286824,
},
["Cosmetic - Blue Smoke"] = {
286825,
},
["빛의 틈 대기열 등록"] = {
286826,
},
["금지된 내리막 대기열 등록"] = {
286827,
},
["희망의 끝 대기열 등록"] = {
286828,
},
["판테온의 권좌 대기열 등록"] = {
286829,
},
["Amethyst Visual"] = {
286831,
},
["지옥족쇄"] = {
286832,
286834,
286835,
286836,
286954,
286978,
286979,
287142,
290813,
290814,
},
["버들 망령"] = {
286837,
},
["대화: 불평"] = {
286839,
},
["공명의 파동"] = {
286840,
},
["공명의 폭발"] = {
286842,
286843,
1237117,
1237125,
},
["공명의 집중"] = {
286844,
286848,
1237122,
1237123,
},
["강화의 홀"] = {
286849,
},
["격전의 어둠해안 대기열 등록"] = {
286850,
},
["어둠해안으로 이동"] = {
286852,
},
["상호작용 (여행제일 6000 소환)"] = {
286853,
286891,
},
["차원문: 잔달라 항구"] = {
286854,
},
["고블린 로켓 - 플레이어 (역순 시전)"] = {
286858,
},
["대화: 불평 취소"] = {
286859,
},
["공명의 폭포"] = {
286861,
286862,
286888,
368742,
368751,
368754,
368884,
},
["폭격기 출격"] = {
286863,
},
["솟구치는 생체 이중렌즈"] = {
286864,
},
["SP1-R1-73D 생체 이중렌즈"] = {
286865,
},
["충전된 SP1-R1-73D 생체 이중렌즈"] = {
286866,
},
["솟구치는 톱니회전 고글"] = {
286867,
},
["SP1-R1-73D 톱니회전 고글"] = {
286868,
},
["충전된 SP1-R1-73D 톱니회전 고글"] = {
286869,
},
["솟구치는 직각 광학렌즈"] = {
286870,
},
["SP1-R1-73D 직각 광학렌즈"] = {
286871,
},
["충전된 SP1-R1-73D 직각 광학렌즈"] = {
286872,
},
["솟구치는 인조 반사경"] = {
286873,
},
["SP1-R1-73D 인조 반사경"] = {
286874,
},
["충전된 SP1-R1-73D 인조 반사경"] = {
286875,
},
["연속 포격"] = {
286876,
286885,
286892,
},
["Force React: Terrace of the Chosen"] = {
286879,
},
["Kill Credit: Prelate Kaj'ra"] = {
286893,
},
["Kill Credit: Terrace Priest"] = {
286895,
},
["Kill Credit: Terrace Dissenter"] = {
286896,
},
["불꽃 약병"] = {
286898,
},
["정기의 집중"] = {
286899,
395694,
},
["공명의 보호막"] = {
286900,
},
["공명의 반발력"] = {
286901,
},
["무기 발동"] = {
286908,
},
["공허 집중 전체"] = {
286909,
286910,
},
["상호작용 (포직의 실험용 폭격기 소환)"] = {
286912,
},
["Drew Test"] = {
286914,
358608,
},
["파도의 연금술사 돌"] = {
286921,
},
["활력 깃든 연금술사 돌"] = {
286922,
},
["영원의 연금술사 돌"] = {
286923,
},
["선장 하트포드"] = {
286924,
},
["포직의 폭격기 - 플레이어 (역순 시전)"] = {
286925,
},
["포직의 폭격기 타기"] = {
286926,
},
["정령 지배"] = {
286927,
290658,
},
["희귀"] = {
286928,
396396,
},
["스트링 ID 지점으로 테러닥스 비행"] = {
286929,
},
["잃어버린 기억"] = {
286930,
286937,
286939,
286941,
287003,
},
["희귀 정예"] = {
286931,
},
["플레이어에게 문장 방출 경고 (응징) - 라와니"] = {
286934,
},
["플레이어에게 문장 방출 경고 (징벌) - 라와니"] = {
286935,
},
["Paladin Dummy Retribution Warning"] = {
286936,
},
["Paladin Dummy Reckoning Warning"] = {
286938,
},
["Warmachine Cosmetics"] = {
286940,
},
["중간 폭발"] = {
286942,
},
["무기력의 엔트로피"] = {
286944,
},
["브론즈비어드의 유산"] = {
286946,
290845,
},
["신도레이의 유산"] = {
286948,
290839,
},
["대지의 우레"] = {
286949,
286967,
286976,
319343,
},
["Rp Start Credit"] = {
286950,
290135,
},
["Rp Done Credit"] = {
286951,
297056,
298340,
},
["항공모함으로 순간이동"] = {
286952,
},
["대지 가시"] = {
286953,
290480,
},
["티탄 멀록"] = {
286955,
},
["정기 재생"] = {
286956,
},
["Teleport to Darkshore"] = {
286957,
286958,
286959,
286960,
286961,
286962,
},
["자동 조종 중"] = {
286964,
313079,
},
["Out of Bounds! (Teleport)"] = {
286966,
},
["Out of Bounds (Warning)"] = {
286968,
},
["Out of Bounds! (Periodic - Warning)"] = {
286969,
344602,
344631,
344649,
},
["물의 정령 조종"] = {
286970,
},
["Cancel: On Autopilot"] = {
286972,
},
["질풍 작렬"] = {
286973,
306289,
307041,
307047,
310205,
323777,
1259804,
},
["Lost Memory 1"] = {
286977,
},
["Omnibot Aura"] = {
286982,
},
["Water Gun Aura"] = {
286983,
},
["Lost Memory 2"] = {
286984,
},
["Lost Memory 3"] = {
286985,
},
["Lost Memory 4"] = {
286986,
},
["불타는 잿불"] = {
286987,
286988,
381866,
381868,
384773,
426991,
457657,
457658,
1254645,
1254649,
1312669,
},
["해방된 불씨"] = {
286989,
},
["Army Leaves (DNT)"] = {
286990,
},
["파도의 주먹"] = {
286997,
},
["Cargo Bot Aura"] = {
287001,
},
["Pozzik's Bomber Visuals"] = {
287002,
},
["Finish Water Fight (DNT)"] = {
287006,
},
["Cancel Water Elemental Summon (DNT)"] = {
287007,
287219,
288903,
288912,
},
["Cancel: Ready To Fight"] = {
287011,
},
["Spawn Shield Visual"] = {
287025,
},
["속이 메스꺼움"] = {
287027,
},
["밀수업자"] = {
287028,
287113,
},
["Gyrocopter Pilot - Male 01"] = {
287035,
305608,
},
["동전 휩쓸기"] = {
287037,
},
["공허 인도"] = {
287050,
},
["템페스티온 날씨"] = {
287051,
},
["재혼란 장치"] = {
287052,
},
["쉬엔의 분노"] = {
287055,
287062,
287063,
396166,
396167,
396168,
440833,
440837,
},
["불길한 기원"] = {
287059,
287060,
},
["그롱 타기"] = {
287061,
287393,
287394,
287395,
287396,
287397,
},
["톨 다고르 출발"] = {
287065,
1216229,
1217895,
},
["힘 비축하기"] = {
287070,
},
["비축한 힘"] = {
287071,
375796,
},
["액체 황금"] = {
287072,
287073,
1218152,
1218155,
1218156,
1303396,
1303397,
1303399,
},
["잘아타스 명령"] = {
287076,
},
["시민 여단 일원"] = {
287079,
},
["시민 여단 호루라기"] = {
287080,
},
["얼어붙은 균열"] = {
287082,
287083,
287084,
},
["목재 놓기"] = {
287085,
},
["Ghost Trap Periodic Search (DNT)"] = {
287086,
},
["거미줄 놓기"] = {
287088,
},
["룬 마력 핵 놓기"] = {
287089,
},
["전투야수 통제"] = {
287090,
287091,
305069,
},
["위습 격려"] = {
287092,
},
["광포한 최후"] = {
287093,
287097,
},
["사냥꾼 그물"] = {
287094,
},
["곰 길들이기"] = {
287095,
},
["웜홀 생성기"] = {
287098,
287226,
287952,
288232,
},
["심장 가닥"] = {
287104,
287105,
287106,
},
["Warn Players of Ire of the Deep - Laminaria"] = {
287107,
},
["공포의 수확"] = {
287109,
287116,
287147,
},
["순간이동 계산 착오"] = {
287114,
},
["긴급 수리"] = {
287118,
291077,
305129,
362308,
430128,
430148,
432837,
435807,
449036,
1218295,
},
["[DNT] Visibility Aura - Talanji"] = {
287121,
},
["Golem Assembly FX (DNT)"] = {
287123,
},
["정의로운 신념"] = {
287126,
},
["[DNT] Cancel Vis + Send eVent"] = {
287128,
},
["[DNT] Kill Credit, Despawn Clones, Cancel Conversation"] = {
287131,
},
["Vehicle Riding Aura"] = {
287132,
},
["지원군 부르기"] = {
287133,
332076,
},
["잠수모 대여"] = {
287137,
356076,
},
["Cannon Aura"] = {
287138,
},
["필사의 전투"] = {
287143,
},
["[DNT] Pa'ku Priest Blessing"] = {
287149,
},
["시험용 폭격기 기총"] = {
287150,
287152,
287157,
287164,
287204,
287207,
288830,
438302,
438441,
},
["잠수함 조종"] = {
287151,
},
["[DNT] Akunda Priest Blessing"] = {
287153,
},
["[DNT] Bwonsamdi Priest Blessing"] = {
287154,
},
["[DNT] Krag'wa Priest Blessing"] = {
287155,
},
["[DNT] Kimbul Priest Blessing"] = {
287156,
},
["[DNT] Gonk Priest Blessing"] = {
287158,
},
["King Rastakhan P1 -> P2 Conversation"] = {
287165,
},
["Proudmore Gryphon - Exit at End"] = {
287166,
},
["유기적 혼란"] = {
287167,
},
["탄환 선반 폭발"] = {
287168,
},
["연발 충격 화살"] = {
287169,
},
["부두술 주입"] = {
287173,
287182,
},
["Finish Blood Gate Fight (DNT)"] = {
287176,
},
["바람과의 교감"] = {
287177,
451576,
},
["Cancel Battlebeast (DNT)"] = {
287180,
},
["Interact (Summon Pozzik's Experimental Bomber)"] = {
287186,
},
["샤트라스 차원문 정신 집중"] = {
287187,
288540,
},
["항만 승선 부대"] = {
287188,
},
["Port Boarding Party Spawn"] = {
287189,
},
["아즈스나 차원문 정신 집중"] = {
287193,
288451,
},
["전투 해제 지역"] = {
287195,
},
["Generic Pointer Arrow"] = {
287196,
},
["보병 수호자"] = {
287197,
},
["화염 어뢰"] = {
287201,
},
["Credit - Highborne Relic Destroyed"] = {
287206,
},
["Golem Assembled Event (DNT)"] = {
287211,
},
["Pollen-Coated Swarm Cosmetic"] = {
287212,
},
["The Hunt for Sylvanas: Tobias Mistmantle Guardian Aura"] = {
287217,
},
["악의 분신 강제 시전"] = {
287222,
},
["완멋죽포 대포 발사"] = {
287227,
287228,
},
["의식 광선 (푸른색/검은색)"] = {
287230,
},
["지배의 투구"] = {
287231,
359513,
359591,
359691,
363749,
},
["격류의 희석"] = {
287234,
},
["격류의 재구축"] = {
287235,
},
["역병 가스 폭발"] = {
287236,
},
["Ritual Beam (Yellow/Black)"] = {
287241,
},
["Ritual Beam (Red/Black)"] = {
287242,
},
["Wavecrest Gryphon - Exit at End"] = {
287249,
},
["이른 수확"] = {
287251,
287253,
287255,
},
["설인 구속"] = {
287252,
},
["빛의 자락"] = {
287268,
287269,
287280,
287285,
287286,
325966,
325983,
325984,
414593,
416618,
416619,
418339,
},
["격류의 기원"] = {
287270,
},
["격류의 색층 분석법"] = {
287271,
},
["격류의 재측정"] = {
287272,
},
["격류의 손질"] = {
287273,
},
["격류의 수선"] = {
287274,
},
["Cosmetic - Gnomish Mind Control Cap"] = {
287278,
},
["격류의 열분해"] = {
287279,
},
["새끼 서리고룡의 분노"] = {
287283,
287303,
287320,
287321,
287331,
287334,
287338,
377251,
},
["마나 결정 수집"] = {
287287,
},
["혼란의 약병"] = {
287288,
},
["Clone Ping Nearby Clones - Cancel Ritual Beams"] = {
287290,
},
["종말에 대한 굶주림"] = {
287291,
287292,
},
["태엽 감기"] = {
287293,
290338,
465120,
465127,
465128,
466715,
469675,
},
["태엽 감김"] = {
287297,
289186,
},
["느조스의 영역"] = {
287298,
},
["변화하는 물결"] = {
287300,
287302,
},
["핏빛 달 재생"] = {
287304,
},
["Clone Ping Nearby Clones - Despawn Bunny"] = {
287306,
},
["Twilight Reagent Visual"] = {
287311,
},
["공성 플레이어 관찰"] = {
287315,
},
["Cancel Horde cannoneers (DNT)"] = {
287317,
},
["Summon: Tiki Army (Bunny)"] = {
287318,
},
["피의 욕망 듣기"] = {
287323,
287324,
},
["Tiki Army - Ride Aura (Ritual)"] = {
287326,
},
["Tiki Army - Reverse Cast Ride Aura (Ritual)"] = {
287327,
},
["Ghostly Cosmetic"] = {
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
414412,
429079,
474318,
1295163,
},
["방어 로켓"] = {
287329,
287335,
287341,
},
["이벤트 생성"] = {
287332,
339487,
345336,
359500,
374063,
},
["피할 수 없는 최후"] = {
287333,
288576,
454434,
1261409,
},
["구원의 약속"] = {
287336,
287337,
287340,
},
["핏빛 달"] = {
287339,
355995,
360258,
},
["소환자에게 순간이동"] = {
287344,
},
["거미 지뢰 - 탈것 버리기"] = {
287345,
},
["티키 군대"] = {
287346,
},
["Cancel Vehicle Auras + Teleport"] = {
287351,
290147,
},
["소환: 티키 군대 (영혼의 가면)"] = {
287352,
},
["경각의 계시"] = {
287355,
287356,
287360,
},
["감염된 그런트"] = {
287358,
},
["소환: 티키 군대 (그림자의 가면)"] = {
287359,
},
["소환: 티키 군대 (힘의 가면)"] = {
287361,
},
["발동기"] = {
287364,
287366,
287367,
287495,
288317,
288323,
},
["그림자 베기"] = {
287369,
296447,
361057,
362653,
362654,
},
["광기의 영혼"] = {
287371,
287453,
},
["힘의 보루"] = {
287377,
287378,
287379,
},
["자원 소환"] = {
287382,
287532,
287533,
287534,
},
["철 소환"] = {
287387,
287388,
287389,
287390,
},
["사악한 룬"] = {
287391,
},
["Placeholder RTC Announce"] = {
287399,
287407,
287416,
352290,
352291,
355478,
},
["AI - High Value Target"] = {
287400,
},
["일꾼 명령"] = {
287401,
287403,
},
["방어구 관통 로켓"] = {
287404,
},
["방어구 관통 로켓 발사기"] = {
287408,
},
["그림자의 가면"] = {
287409,
},
["보랄러스 차원문 정신 집중"] = {
287413,
},
["정화 룬"] = {
287414,
},
["Fallen Soldier Visual"] = {
287415,
},
["천사의 소생"] = {
287419,
},
["공허 터널"] = {
287423,
},
["도둑의 최후"] = {
287424,
},
["영혼의 가면"] = {
287429,
},
["실버문 차원문 정신 집중"] = {
287432,
},
["얼어붙은 광선"] = {
287437,
375401,
375573,
391825,
},
["혼돈의 바꿔치기"] = {
287438,
289383,
},
["개안의 물약"] = {
287443,
287447,
287448,
287449,
},
["Change Seats (DNT)"] = {
287451,
},
["힘의 가면"] = {
287462,
},
["위상 유지"] = {
287463,
},
["지뢰 조종"] = {
287464,
470564,
},
["엘룬의 그림자"] = {
287467,
287468,
287471,
},
["쓰러진 자를 위한 기도"] = {
287469,
},
["잔달라 차원문 정신 집중"] = {
287470,
},
["Ping Captive"] = {
287473,
312519,
320264,
343966,
345401,
},
["보급품 떨어뜨림"] = {
287475,
287477,
287483,
},
["대화 취소 (DNT)"] = {
287479,
},
["호드 포병 발사 (DNT)"] = {
287488,
},
["보급품 1"] = {
287491,
},
["보급품 2"] = {
287492,
},
["도안: 이웬의 마법막대"] = {
287499,
},
["보급품 3"] = {
287500,
},
["보급품 4"] = {
287501,
},
["보급품 5"] = {
287502,
},
["범의 수장"] = {
287503,
287504,
},
["바람의 기상"] = {
287506,
290500,
290501,
357633,
},
["정신을 파괴하는 포효"] = {
287507,
},
["싸늘한 손길 제외 오라"] = {
287508,
},
["포식자의 아귀"] = {
287509,
},
["기이한 쇄도"] = {
287511,
},
["그을린 껍질"] = {
287520,
},
["폭풍추격자"] = {
287527,
287528,
},
["폭약 꾸러미"] = {
287530,
290190,
},
["해일의 격노 소환"] = {
287536,
},
["역병 수렁"] = {
287538,
287539,
288483,
},
["역병 날리기"] = {
287540,
287541,
287542,
},
["역병 괴물 소환"] = {
287551,
287552,
287553,
},
["휘감는 보호"] = {
287566,
287568,
287603,
},
["물 효과"] = {
287567,
},
["[DNT] Despawn Personal Phase"] = {
287569,
321872,
350823,
362570,
397728,
},
["Test Reputation"] = {
287570,
},
["고블린 착륙"] = {
287574,
},
["책장 넘기기"] = {
287579,
},
["[DNT] Preload Personal Phase"] = {
287583,
},
["피의 보주"] = {
287593,
},
["V-1337 파수꾼 소환"] = {
287595,
},
["갑판원 명령"] = {
287596,
287597,
},
["자이로콥터 사슬"] = {
287598,
},
["거미 전차 운전 중"] = {
287600,
},
["로켓 발사기 자폭"] = {
287601,
},
["고대정령의 보루"] = {
287604,
287605,
},
["맹렬한 분노의 주먹"] = {
287606,
},
["로켓 발사기 자폭 대상 지정"] = {
287607,
},
["최상급 노움 기계공학"] = {
287614,
},
["니우짜오의 길"] = {
287615,
287616,
287623,
},
["니우짜오 대기"] = {
287617,
},
["잘아타스 대사"] = {
287620,
},
["길들인 라바사우루스 소환"] = {
287621,
},
["냉기의 손아귀"] = {
287626,
1292206,
1297953,
},
["Tree Regrowth Phase One"] = {
287627,
},
["아제라이트 진공흡입기"] = {
287630,
287634,
287635,
287636,
287682,
287690,
},
["연금술사의 혼합물"] = {
287631,
287633,
},
["충전포 사격"] = {
287632,
287666,
},
["혼돈의 조각"] = {
287637,
287656,
287658,
287660,
371833,
387386,
387387,
387390,
},
["연금술사의 역병"] = {
287638,
},
["연금술사의 연고"] = {
287639,
},
["Ping Jaina to Start RP Leaving Docks"] = {
287641,
},
["Rp Depart Event Trigger for Okri and Taelia"] = {
287647,
},
["메아리치는 칼날"] = {
287649,
287650,
287653,
},
["느조스의 환영 들어가기"] = {
287655,
287991,
294620,
294651,
302608,
305200,
},
["쾌속의 주먹"] = {
287681,
},
["혈신을 위하여!"] = {
287688,
},
["맹목적인 결속"] = {
287692,
287693,
},
["제칸 소환"] = {
287694,
287698,
},
["Credit - Fuel Full"] = {
287695,
},
["신속 수리"] = {
287697,
},
["탁월한 책략"] = {
287699,
287700,
287701,
},
["호우"] = {
287702,
},
["밀수업자의 배 타기"] = {
287704,
},
["쇄도 사격"] = {
287707,
287711,
287715,
336867,
336869,
391559,
391561,
},
["[DNT] Clear All"] = {
287716,
287726,
287728,
287738,
287753,
292340,
294506,
295562,
310671,
421184,
422663,
429470,
435279,
},
["죽음 극복"] = {
287717,
287719,
287722,
287723,
352950,
352951,
352952,
354527,
},
["[DNT] Summon Prey of Krag'wa"] = {
287725,
},
["[DNT] Summon Talanji"] = {
287727,
},
["최고천의 수호물"] = {
287729,
287730,
287731,
387791,
387792,
},
["[DNT] Summon Spawn 01"] = {
287734,
},
["[DNT] Summon Spawn 02"] = {
287735,
},
["[DNT] Summon Spawn 03"] = {
287736,
},
["[DNT] Summon Spawn 04"] = {
287737,
},
["Cosmetic - Lamp Post Aura"] = {
287741,
287743,
287746,
},
["이성 - 상태 막대"] = {
287742,
319942,
321135,
321140,
321398,
},
["[DNT] Frog Tracker"] = {
287744,
},
["[DNT] Completion Ping"] = {
287748,
287936,
294399,
339764,
1284362,
},
["회피 기동!"] = {
287751,
},
["[DNT] Summon Controller"] = {
287752,
1318237,
1318242,
1318252,
1318253,
1318254,
1318273,
1318274,
1318275,
},
["[DNT] Summon Start"] = {
287754,
},
["Rider Visual"] = {
287755,
},
["썬더란의 분노"] = {
287768,
287801,
287802,
},
["느조스의 자각"] = {
287769,
301125,
},
["해악 역전"] = {
287771,
290461,
342928,
372163,
372204,
372215,
},
["꺼져!"] = {
287772,
},
["비전 맥동"] = {
287773,
287784,
287790,
305179,
},
["고대 십자가 부적"] = {
287774,
287775,
287777,
287778,
287786,
},
["Cosmetic Sparks"] = {
287776,
288139,
288154,
292560,
339898,
},
["번개의 의식"] = {
287779,
287783,
},
["얼음 다리 건너기"] = {
287782,
},
["Objective Complete - Incursions (Update Auras/Phase)"] = {
287785,
},
["고블린 연료 펌프"] = {
287787,
},
["고블린 총"] = {
287791,
466973,
466974,
},
["펌프질 중"] = {
287799,
287860,
310107,
},
["펌프"] = {
287800,
310110,
},
["변화의 대가"] = {
287803,
287805,
287808,
287809,
287810,
287811,
},
["굴착기 부식"] = {
287812,
},
["선체 파열"] = {
287814,
288268,
},
["비상용 손대포 사용"] = {
287816,
},
["투쟁과 도주"] = {
287818,
287821,
287827,
},
["크라그와의 의지"] = {
287819,
},
["[DNT] Periodic Decrease Scale"] = {
287820,
},
["정신의 공포"] = {
287822,
287828,
},
["[DNT] Transition Visual"] = {
287823,
287892,
287893,
287894,
312423,
},
["[DNT] Fade From Black"] = {
287824,
300473,
},
["[DNT] Mod Scale -10% Stacking"] = {
287826,
},
["비밀 혼합물"] = {
287829,
287830,
287831,
287835,
287836,
287837,
388491,
388496,
388497,
388498,
388499,
388500,
},
["비상용 손대포"] = {
287838,
287868,
},
["Marker Flag Visual"] = {
287839,
288474,
},
["브원삼디의 서약"] = {
287840,
287841,
287849,
288375,
288383,
288385,
288389,
288684,
288685,
288686,
288692,
289876,
289877,
289878,
289879,
289880,
289881,
289882,
289883,
289884,
289913,
289914,
289917,
290024,
356391,
356959,
364915,
},
["Mirror Image Aura"] = {
287843,
},
["과부하 충전"] = {
287850,
},
["초대형 대포"] = {
287854,
287855,
287881,
},
["발트와 손짓"] = {
287865,
287866,
},
["암흑의 제단"] = {
287869,
},
["볼두나이 깃발"] = {
287871,
},
["죽음의 균열"] = {
287872,
288048,
289893,
318999,
319091,
319126,
},
["볼두나이 광란"] = {
287873,
},
["동물 폭발"] = {
287877,
287885,
},
["포위 공격!"] = {
287878,
},
["[DNT] Combat Ping"] = {
287879,
305676,
},
["[DNT] Dummy Ping Periodic"] = {
287880,
},
["Storm's Empowerment Dummy"] = {
287883,
287884,
},
["GMOD Damaged - (STM)"] = {
287886,
287888,
},
["폭풍의 권능"] = {
287887,
},
["상급 폭풍의 권능"] = {
287889,
},
["양 파편"] = {
287891,
},
["불타 없어져라!"] = {
287895,
287922,
},
["버튼 누르기"] = {
287897,
287899,
287918,
287919,
},
["원.기.촉.진. 가동"] = {
287915,
287916,
290042,
290051,
290052,
},
["공명 과부하"] = {
287917,
},
["물 구속"] = {
287927,
},
["폭탄 양 신호"] = {
287929,
},
["불페라와의 하루"] = {
287932,
},
["불페라 소환"] = {
287933,
},
["자연의 연고"] = {
287938,
287940,
},
["강력한 바람"] = {
287939,
421654,
},
["힘의 바람"] = {
287941,
287946,
},
["[DNT] Talanji Force Cast"] = {
287944,
},
["궁극의 응징"] = {
287947,
290786,
355614,
355718,
355772,
},
["[DNT] Credit Delay"] = {
287949,
},
["[DNT] Kill Credit + Ping Talanji"] = {
287951,
},
["원.기.촉.진. 재사용 대기시간"] = {
287967,
},
["[DNT] Windwrap State"] = {
287969,
},
["먼지 악령 소환"] = {
287971,
},
["탈것 취소"] = {
287975,
},
["AI Cast - Dousing Totem"] = {
287977,
},
["소화 토템"] = {
287979,
},
["Ping Rosaline to Start RP Leaving landing"] = {
287980,
},
["Rp Depart Event Trigger for NPCs by Rosaline"] = {
287981,
},
["오누의 뿌리"] = {
287983,
},
["소화의 물결"] = {
287984,
},
["평온의 성장"] = {
287986,
},
["Warn Players of Catastrophic Tides- Laminaria"] = {
287987,
},
["소환수 공격 명령"] = {
287988,
},
["황폐사냥개 소환"] = {
287990,
},
["북치기"] = {
287992,
1301398,
1301402,
1315981,
},
["전기 장막"] = {
287995,
},
["새끼 잔달라 랩터"] = {
287996,
},
["질풍이"] = {
287997,
},
["뒤얽힌 운명의 거울"] = {
287999,
291170,
},
["Ping Plumeria Freed"] = {
288001,
},
["느조스의 속삭임"] = {
288002,
288005,
294060,
300022,
300023,
300734,
300736,
315395,
315396,
315520,
315521,
315645,
315647,
316737,
317375,
317377,
317380,
321426,
},
["싸돌이"] = {
288006,
},
["아비아쉬 - 마지막에 내리기"] = {
288007,
},
["탄질"] = {
288009,
},
["바다사냥꾼 지정"] = {
288013,
},
["맹렬"] = {
288015,
1266326,
},
["치명적"] = {
288017,
},
["통곡"] = {
288019,
},
["단호"] = {
288021,
},
["다이아몬드 보호막"] = {
288024,
288034,
295643,
},
["플레이어 던전 입장"] = {
288025,
},
["산딸기 빵"] = {
288027,
288028,
288029,
},
["양념한 스테이크와 감자"] = {
288030,
288032,
288033,
},
["A Frozen Path Through Time: On Aura Removed Start Quest"] = {
288031,
},
["마법 삼키기 소환수 시전"] = {
288035,
},
["Cosmetic - Chef's Hat visual for Ghoul"] = {
288036,
},
["표적 확인"] = {
288037,
288038,
},
["파도의 화살"] = {
288040,
},
["솟구치는 정령"] = {
288045,
288046,
288083,
},
["주문 잠금 소환수 시전"] = {
288047,
},
["밀려드는 물방울"] = {
288052,
},
["메마른 폭발"] = {
288053,
367503,
367504,
367705,
},
["잘 어울리는 앵무새"] = {
288054,
},
["걷잡을 수 없는 야성"] = {
288056,
288060,
389603,
},
["조종하기"] = {
288065,
385340,
},
["Ire of the Deep Targeting Aura (No Players)"] = {
288069,
},
["침착한 기다림"] = {
288079,
288146,
288158,
288202,
302331,
},
["혈기 어린 칼날"] = {
288080,
288084,
288085,
288087,
383959,
383978,
},
["혼돈의 유성"] = {
288081,
288082,
},
["쇄도하는 폭발"] = {
288086,
},
["Rastkhan Room Light"] = {
288088,
},
["자신 숨기기"] = {
288089,
},
["Rastkhan Room Dark"] = {
288092,
},
["모래폭풍 정령 소환"] = {
288093,
},
["역병 파열"] = {
288094,
289163,
},
["사잇단계 지점으로 점멸"] = {
288096,
},
["룬조각술"] = {
288097,
469379,
},
["놈리건 순간이동"] = {
288098,
},
["이글거리는 불씨"] = {
288101,
288102,
},
["쇠약의 저주"] = {
288103,
383143,
386105,
},
["COSMETIC - Bonfire W/ Smoke  (1.0, Low Performance) (DNT)"] = {
288107,
},
["흡수의 뿌리"] = {
288108,
},
["Ire of the Deep Orb Visual"] = {
288110,
},
["Icecrown Arrival Aura"] = {
288112,
},
["불타는 쪼기"] = {
288116,
1307095,
},
["불타는 부리"] = {
288120,
409307,
426951,
429580,
429599,
466064,
466091,
1283541,
1283544,
},
["빠른 순발력"] = {
288121,
288125,
288126,
},
["Cosmetic - ChannelCastOmni Breakable (Mage - Fire)"] = {
288130,
},
["기절봇 비활성화"] = {
288132,
},
["Cosmetic - ChannelCastOmni Breakable (Warlock - Fire)"] = {
288134,
},
["저주받은 자의 간수 - 포기"] = {
288135,
},
["Cosmetic - ChannelCastOmni Breakable (Shaman - Lightning)"] = {
288136,
},
["On the Strider (DNT)"] = {
288137,
},
["A Burning Path Through Time: On Aura Removed Start Quest"] = {
288138,
},
["테러닥스 - 마지막에 내리기"] = {
288140,
},
["용 발톱"] = {
288149,
},
["시련의 증명"] = {
288151,
342264,
},
["초롱 놓기"] = {
288155,
288157,
288512,
},
["정.말.격.분."] = {
288156,
288173,
288286,
288295,
290048,
290722,
290723,
},
["아제라이트 약화"] = {
288159,
},
["Remove All Visuals"] = {
288160,
},
["지속효과"] = {
288161,
288177,
288178,
288179,
288180,
288181,
302612,
302793,
428569,
},
["Abandon Quest (DNT)"] = {
288163,
339501,
343773,
344209,
},
["탑재된 대포"] = {
288168,
},
["혹한의 각성"] = {
288170,
},
["변화하는 상태의 물약"] = {
288176,
},
["내구성의 물약"] = {
288182,
},
["맨손을 수도사 공격으로 대체"] = {
288185,
},
["불꽃 세례"] = {
288188,
383917,
383935,
384351,
},
["폭풍의 징표"] = {
288190,
288192,
377771,
},
["바다의 징표"] = {
288191,
288195,
},
["브원삼디의 대가"] = {
288193,
},
["브원삼디의 거래 성립"] = {
288194,
},
["Kill Credit Exit Not via Quest Transport"] = {
288200,
},
["굴절의 얼음"] = {
288219,
},
["A Shattered Path Through Time: On Aura Removed Start Quest"] = {
288222,
},
["Talk to Jaina Credit"] = {
288224,
},
["A Shrouded Path Through Time: On Aura Removed Start Quest"] = {
288225,
},
["쐐기돌 레벨 설정: 14"] = {
288227,
},
["쐐기돌 레벨 설정: 13"] = {
288228,
},
["쐐기돌 레벨 설정: 12"] = {
288229,
},
["쐐기돌 레벨 설정: 11"] = {
288230,
},
["쐐기돌 레벨 설정: 10"] = {
288231,
},
["Quest Credit: Lornesta Mine Captured"] = {
288234,
},
["쐐기돌 지도 설정: 아탈다자르"] = {
288235,
},
["폭발물 보급"] = {
288236,
},
["쐐기돌 지도 설정: 자유지대"] = {
288237,
},
["기지로 귀환"] = {
288238,
},
["쐐기돌 지도 설정: 왕들의 안식처"] = {
288239,
},
["쐐기돌 지도 설정: 폭풍의 사원"] = {
288241,
},
["쐐기돌 지도 설정: 보랄러스 공성전"] = {
288242,
},
["쐐기돌 지도 설정: 세스랄리스 사원"] = {
288243,
},
["쐐기돌 지도 설정: 왕노다지 광산!!"] = {
288244,
},
["라미나리아의 피조물 제어기"] = {
288245,
},
["쐐기돌 지도 설정: 썩은굴"] = {
288246,
},
["쐐기돌 지도 설정: 톨 다고르"] = {
288247,
},
["쐐기돌 지도 설정: 웨이크레스트 저택"] = {
288248,
},
["쐐기돌 속성 추가: 감염"] = {
288250,
},
["과부하됨"] = {
288251,
},
["브라스볼츠 특제탄"] = {
288270,
288272,
},
["증기 누출"] = {
288271,
288334,
},
["얼음의 대마법사"] = {
288274,
},
["전쟁 전리품"] = {
288275,
},
["전속력으로"] = {
288279,
},
["위론의 분노"] = {
288282,
},
["위론의 기원"] = {
288283,
289521,
},
["극한의 대지"] = {
288297,
288408,
288409,
288510,
},
["느슨한 석판"] = {
288299,
},
["연발 괴저 화살"] = {
288300,
317367,
330868,
451268,
},
["달의 어둠"] = {
288301,
288302,
288303,
1249382,
1316435,
1316437,
1316438,
1329044,
1329112,
1329114,
1329115,
1329136,
1329140,
1329162,
},
["폭발하는 뼈"] = {
288306,
288316,
288318,
288359,
},
["역병 살포기"] = {
288314,
},
["빙하 파편 시험"] = {
288322,
},
["빙하 파편"] = {
288324,
288325,
303779,
303781,
303782,
348774,
348777,
},
["순간이동기 수리"] = {
288326,
354878,
356547,
},
["킴불의 서슬 발톱"] = {
288328,
288330,
288332,
288333,
},
["카즈의 녹슨 고렌 유인기"] = {
288335,
},
["열기의 방출"] = {
288337,
288338,
288366,
},
["빙하 광선"] = {
288345,
288347,
288363,
288400,
298269,
300083,
303575,
303576,
303577,
340769,
340770,
1280958,
},
["고렌 더미!"] = {
288346,
},
["Summon Rokhan  Ride (DNT)"] = {
288349,
},
["Cancel Hide Talanji  (DNT)"] = {
288350,
},
["Cancel Hide Rokhan  (DNT)"] = {
288351,
},
["Play Scene - Shen-zin Su"] = {
288353,
},
["충전된 회로"] = {
288356,
},
["거미 지뢰 소환수 소환"] = {
288357,
},
["충전된 파동"] = {
288360,
},
["WQ05 Aura: Is In Quest Area"] = {
288361,
},
["브라스볼츠 특제탄 준비"] = {
288362,
},
["Water Check"] = {
288369,
288370,
},
["암영 파멸"] = {
288381,
288382,
},
["복수의 바다"] = {
288392,
289905,
},
["능력 호출 좌현 바다사냥꾼"] = {
288401,
},
["Citizen Brigade - Orc Mask"] = {
288402,
},
["노움 연료 펌프"] = {
288404,
},
["Ability Callout Corsair on the Port Side"] = {
288405,
},
["Ability Callout Corsair on the Starboard Side"] = {
288406,
288407,
},
["Jump Starting (DNT)"] = {
288413,
},
["죽은 자의 학자"] = {
288417,
288544,
290187,
390196,
},
["Ice Wall Sound Bunny [DNT]"] = {
288418,
291183,
},
["얼음 박힌 심장"] = {
288424,
288425,
288426,
},
["Cosmetic - ChannelCastOmni Breakable (Shaman - Shadow Spirits)"] = {
288427,
},
["파멸영혼 소환"] = {
288435,
},
["Play Zandalari Transport IGC"] = {
288436,
},
["Rakera's Army (DNT)"] = {
288437,
},
["깜장발"] = {
288438,
},
["이성 설정"] = {
288439,
},
["맹렬한 폭풍 소환"] = {
288440,
},
["얼음폭포"] = {
288441,
288475,
288479,
288484,
288507,
303569,
303571,
},
["Doomsoul - Reverse Cast Ride Aura"] = {
288442,
},
["Doomsoul - Ride Aura"] = {
288446,
},
["Jaina RP Intro"] = {
288447,
},
["Exit Doomsoul (Teleport)"] = {
288450,
},
["모루를 때리는 망치"] = {
288452,
288455,
},
["Doomsoul Spells (Launch)"] = {
288453,
},
["Doomsoul Spells (In Air)"] = {
288454,
},
["광기: 공포"] = {
288457,
},
["Player Proxy"] = {
288458,
288461,
288465,
},
["아쉬란 차원문 정신 집중"] = {
288462,
},
["명가 영혼 소환"] = {
288463,
288464,
},
["플레이어 대리"] = {
288467,
290414,
290420,
291596,
291597,
307275,
312085,
312086,
},
["Ping Teammate"] = {
288469,
},
["Despawn Player Proxy"] = {
288470,
},
["Keymote"] = {
288472,
},
["암흑 저항의 오라"] = {
288477,
288509,
295668,
295669,
},
["파멸영혼을 풀어라!"] = {
288478,
},
["Doomsoul Visuals"] = {
288480,
},
["어둠해안 파수꾼"] = {
288486,
},
["Doomsoul Visuals (Ritual)"] = {
288489,
},
["목재 주기"] = {
288490,
},
["잿빛 골짜기 키메라"] = {
288495,
},
["Quintin Cosmetic Cast"] = {
288498,
},
["겁먹은 코도"] = {
288499,
},
["암갈색 밤호랑이"] = {
288503,
},
["칼도레이 밤호랑이"] = {
288505,
},
["모래빛 밤호랑이"] = {
288506,
},
["Doomsoul Area Trigger"] = {
288508,
},
["취소: 파멸영혼 주문 (발사)"] = {
288514,
},
["라바사우루스 먹이"] = {
288515,
288528,
288680,
},
["파멸영혼 폭발"] = {
288519,
288547,
288678,
},
["녹아내린 고블린 핵"] = {
288520,
},
["맹렬한 돌풍"] = {
288526,
288534,
},
["Radiance Aura"] = {
288541,
288543,
},
["Death FX"] = {
288542,
288556,
},
["공허 지배"] = {
288550,
430256,
432638,
432914,
469962,
},
["마법의 생명수"] = {
288555,
},
["광기: 혼미"] = {
288559,
},
["광기에 중독됨"] = {
288566,
},
["의식 종료"] = {
288567,
323946,
323947,
324050,
},
["취소: 파멸영혼 주문 (공중)"] = {
288568,
},
["원시의 직감"] = {
288570,
288571,
288573,
},
["Ping \"Where Hope Dies\" Actors"] = {
288574,
},
["Talanji Talks (DNT)"] = {
288577,
},
["Summon Storm Feather Gyrphon - Exit"] = {
288578,
},
["자니의 선물"] = {
288579,
288614,
},
["공물 찾기"] = {
288580,
288593,
},
["싸이클라러스의 돌풍"] = {
288582,
},
["파란 습지 폴딱이"] = {
288587,
},
["노란 습지 폴딱이"] = {
288589,
},
["형사 레이"] = {
288592,
},
["하트"] = {
288594,
288607,
},
["히드라스 물방울"] = {
288595,
},
["Arcane Harpoon Visual Effect [DNT]"] = {
288596,
},
["영원히 타오르는 나무정령"] = {
288597,
},
["공허 해파리"] = {
288598,
},
["상급 감속"] = {
288599,
},
["고갈된 자 주라즈"] = {
288600,
},
["7군단 정찰 지도"] = {
288601,
288605,
},
["명예결속단 정찰 지도"] = {
288602,
288608,
},
["마법 축출"] = {
288606,
},
["자니의 위상"] = {
288610,
288632,
},
["자니의 웃음"] = {
288611,
},
["자니 공물 수락"] = {
288612,
},
["탄약 운반 중 던지기 준비 완료"] = {
288615,
},
["공물 수락 추적기"] = {
288620,
},
["탄약 운반 상태"] = {
288622,
},
["Vengeance Aura"] = {
288624,
288638,
},
["공물 던지기"] = {
288625,
376793,
},
["공물 운반 중"] = {
288626,
},
["반짝이 훔치기"] = {
288630,
1259737,
},
["영광의 여명"] = {
288634,
288636,
392958,
392959,
},
["제2부"] = {
288643,
},
["Stun Bot No Rider Visual"] = {
288646,
},
["파멸영혼 재시작 (순간이동)"] = {
288648,
},
["로아의 정화"] = {
288650,
},
["작살포 조종 중단"] = {
288655,
},
["제이나 하늘상자"] = {
288662,
290269,
},
["분쇄의 창"] = {
288665,
288666,
288671,
288799,
298270,
323056,
337120,
337124,
337126,
339724,
362139,
362150,
362188,
},
["안개 분사"] = {
288669,
},
["멕카토크 죽음 효과"] = {
288672,
305412,
},
["[DNT] Carry Barrel"] = {
288674,
},
["세척 거품"] = {
288677,
},
["감자 깎기"] = {
288679,
},
["무역풍으로 가는 그리핀"] = {
288683,
},
["Create Conversation: Ask about Shipwright"] = {
288687,
},
["공허의 동반자"] = {
288689,
},
["공허창조 라바사우루스 소환"] = {
288690,
},
["\"주문의 재료\" 완료"] = {
288691,
},
["Goblin Hellion - Exit during Flight"] = {
288695,
},
["멕카토크 죽은 척하기"] = {
288708,
},
["바닷물 해마"] = {
288711,
},
["돌가죽 늙은뿔 순록"] = {
288712,
},
["Blink to Intermission Spot Center"] = {
288713,
},
["피에 굶주린 공포날개"] = {
288714,
},
["다색의 환영"] = {
288715,
288734,
288747,
289254,
289589,
},
["피로 포식한 사냥꾼"] = {
288720,
},
["군도 천둥비늘"] = {
288721,
},
["되살아난 암당나귀"] = {
288722,
},
["Army Moving (DNT)"] = {
288730,
},
["사망 시 사라짐"] = {
288732,
},
["무형성"] = {
288733,
},
["루비껍질 크롤러스크"] = {
288735,
},
["하늘빛껍질 크롤러스크"] = {
288736,
},
["성난 위습 소환"] = {
288737,
288738,
},
["좌충우돌 돌덩이"] = {
288739,
288741,
},
["여사제의 달호랑이"] = {
288740,
},
["Cancel All Scenes (DNT)"] = {
288743,
288866,
288879,
289218,
},
["자연의 보호"] = {
288744,
290056,
454027,
454029,
},
["Zandalari Army in Nazmir (DNT)"] = {
288746,
},
["힘의 유혹"] = {
288749,
288757,
288777,
288784,
289190,
290519,
290522,
290523,
},
["Alliance Fleet in Nazmir (DNT)"] = {
288751,
},
["혼돈의 변신"] = {
288754,
388112,
},
["옹이나무 물결타기널"] = {
288758,
288818,
},
["Kill Credit: Fog Ward"] = {
288759,
292015,
},
["[DNT] Cosmetic - Fog Stalker Aura"] = {
288760,
288763,
288764,
},
["은폐 보호막"] = {
288761,
},
["노움 은폐 기술"] = {
288767,
288768,
},
["Anim Replacement - Mount Ride - Ready Joust"] = {
288772,
},
["애니메이션 교체"] = {
288773,
328749,
420089,
1282568,
},
["Ride Stun Bot Final Stage"] = {
288775,
},
["Summon Dark Iron Support (DNT)"] = {
288776,
288785,
},
["칼도레이 수리검"] = {
288778,
288779,
288782,
},
["의지가 담긴 영혼"] = {
288783,
},
["가방 잡기"] = {
288787,
1247153,
},
["기가볼트 방사선 지대"] = {
288792,
},
["Dark Ranger Ready"] = {
288794,
},
["애쉬베인 구출"] = {
288797,
},
["Cancel Conversation: Approach Mask"] = {
288817,
},
["라스타칸 순간이동 치트"] = {
288820,
},
["키메라 주문"] = {
288821,
},
["키메라 주문 취소"] = {
288823,
},
["기본 보급 폭격기 기총"] = {
288824,
288825,
292542,
},
["쇄도의 포효 연마"] = {
288826,
},
["전기가 흐르는 점액"] = {
288827,
288877,
},
["생명 유지기"] = {
288831,
},
["파괴 대포 마크. II"] = {
288832,
},
["정무관 순간이동 치트"] = {
288833,
},
["인간사냥꾼 순간이동 치트"] = {
288834,
},
["큰 저크몬 물어뜯기"] = {
288835,
},
["포식의 시선"] = {
288836,
1231847,
},
["공성파괴자 순간이동 치트"] = {
288837,
},
["브원삼디 순간이동 치트"] = {
288838,
},
["물품 투척"] = {
288840,
288842,
290355,
356706,
},
["악마의 은총"] = {
288843,
},
["핏빛 룬검"] = {
288845,
288846,
288847,
289339,
289347,
289348,
289349,
},
["강령술사의 간계"] = {
288848,
1278154,
},
["바느질 대가"] = {
288849,
1281529,
},
["미라의 음악연주기"] = {
288851,
288865,
},
["누더기골렘 되살리기"] = {
288853,
1237676,
1242608,
},
["축도"] = {
288856,
1262755,
1262758,
1262760,
1262763,
1262766,
},
["Alliance in Zalamar (DNT)"] = {
288861,
290082,
},
["미라의 음악상자"] = {
288862,
290701,
},
["새끼 돌껍질 순록"] = {
288867,
},
["가죽날개 비명박쥐"] = {
288868,
},
["On Death Aura"] = {
288869,
},
["썩어가는 구울"] = {
288870,
},
["어둠숲 나무 벌목"] = {
288871,
288881,
},
["발키르의 은혜"] = {
288872,
},
["Alliance Outside Zul'jan (DNT)"] = {
288873,
},
["새끼 가시등"] = {
288875,
},
["Alliance Army Charges (DNT)"] = {
288876,
},
["수확의 시간"] = {
288878,
288880,
288882,
363560,
363885,
363887,
364173,
364319,
364392,
367954,
},
["새끼 그늘깃털"] = {
288889,
},
["창백한 황혼감시자"] = {
288890,
},
["월식의 일격"] = {
288891,
},
["불길의 말벌"] = {
288895,
},
["언데드 고릴라"] = {
288900,
},
["군주 월월턴"] = {
288901,
},
["괴저 고릴라"] = {
288902,
},
["죽음의 고릴라"] = {
288905,
},
["날름찰싹"] = {
288910,
},
["할퀴발톱"] = {
288914,
},
["새끼 천둥비늘"] = {
288916,
},
["진홍빛 문어"] = {
288919,
},
["괴저 작렬"] = {
288927,
305073,
334805,
334806,
345132,
345133,
345135,
345136,
345137,
470602,
},
["[DNT] Carry Toolbox"] = {
288929,
},
["끓어오르는 부패"] = {
288930,
},
["똑, 똑... 똑"] = {
288931,
},
["이성 - 부정 지역 내 이성 감소"] = {
288932,
},
["Safety Aura (DNT)"] = {
288934,
288935,
288936,
},
["8.1 Incursions - Drustvar - Holy Beam Channel 1 - Cosmetic (JRC)"] = {
288937,
},
["기가볼트 방사선"] = {
288939,
288940,
288982,
},
["모닥불 피우기"] = {
288945,
372795,
},
["이성 회복"] = {
288946,
304557,
316459,
1226774,
},
["미덥지 못한 서약"] = {
288953,
288964,
288981,
288989,
289007,
289014,
},
["피로 젖은 어둠의 속삭임 고서"] = {
288956,
},
["비전의 착취"] = {
288957,
},
["더해가는 속삭임"] = {
288958,
},
["정신의 탄력"] = {
288961,
},
["언데드 출현"] = {
288965,
},
["뿌리 속박 해제"] = {
288967,
288972,
},
["[DNT] Lumber Interact"] = {
288971,
289053,
},
["혼돈 속에서 번창하리라"] = {
288973,
288997,
288999,
},
["[DNT] Create Conversation: To Drop-Off Point"] = {
288974,
},
["심기일전"] = {
288979,
288985,
288988,
},
["Statue Frozen Slam Prep"] = {
288983,
},
["[DNT] Maintain Summons"] = {
288984,
321720,
325732,
368516,
368771,
368779,
368781,
368783,
368787,
368871,
369170,
375096,
375478,
399782,
399980,
417263,
419514,
434230,
435651,
435718,
436014,
436026,
437180,
437212,
437214,
437218,
441727,
444448,
456795,
1231783,
1258740,
1279054,
1279387,
1279392,
1279417,
},
["기가볼트 폭탄 더미"] = {
288986,
},
["[DNT] Summon Units"] = {
288987,
288990,
288991,
288992,
288993,
292171,
},
["썩은 비명박쥐 소환"] = {
288994,
},
["[DNT] Area Trigger"] = {
288995,
342660,
343763,
419199,
434482,
434484,
434678,
440079,
448418,
1214495,
1215145,
1223855,
1237656,
1250412,
1250912,
1250958,
1255740,
},
["무거운 목재"] = {
289000,
},
["좀 더 무거운 목재"] = {
289001,
},
["훨씬 무거운 목재"] = {
289003,
},
["파멸영혼 종료 (종료 - 순간이동 없음)"] = {
289005,
},
["비명 소리 효과"] = {
289006,
},
["탐욕의 저주"] = {
289009,
289011,
289016,
},
["여왕님을 위하여"] = {
289013,
},
["나와는 상관없는 일"] = {
289015,
},
["썩은 비명박쥐"] = {
289017,
289018,
},
["Reverse Cast Ride Vehicle"] = {
289028,
292278,
},
["투사체 형상"] = {
289031,
},
["Award Conquest 500"] = {
289035,
},
["자니의 일등급 공물"] = {
289039,
},
["엄청나게 무거운 목재"] = {
289040,
},
["탐욕의 응보"] = {
289041,
289042,
},
["A Call to Battle: On Aura Removed Start Quest"] = {
289044,
},
["분노의 고릴라"] = {
289050,
},
["[DNT] Log Carry"] = {
289057,
289903,
296055,
296056,
},
["자니 선택"] = {
289059,
},
["원숭이 소환"] = {
289060,
},
["아쿤다의 숨결"] = {
289064,
289860,
},
["원숭이 공포"] = {
289065,
},
["안전한 길 [DNT]"] = {
289066,
},
["박쥐기수의 외침"] = {
289074,
289075,
},
["쇠뇌 소환"] = {
289076,
},
["제이나 빙산으로 전환"] = {
289077,
},
["The Arena Calls: On Aura Removed Start Quest"] = {
289081,
},
["갤멋죽포"] = {
289083,
},
["제이나 RP 얼라이언스 미화 도입부"] = {
289089,
},
["모든 파도사제 처치"] = {
289091,
},
["쇠뇌 소환 해제"] = {
289096,
},
["제이나 RP 얼라이언스 단계 변화"] = {
289100,
},
["다자알로 칼날바람"] = {
289101,
},
["전투야수 내리기"] = {
289102,
},
["크라켄 눈 실반지"] = {
289105,
},
["전쟁노래 전쟁나팔"] = {
289133,
},
["포세이큰 전쟁나팔"] = {
289134,
},
["파멸영혼 종료 (포기 - 순간이동 없음)"] = {
289135,
},
["달라란 차원문 정신 집중"] = {
289141,
},
["로아 망령 제어기 (영웅)"] = {
289152,
},
["타격 명령 (DNT)"] = {
289154,
289158,
},
["솟구치는 황금"] = {
289155,
},
["잘아타스 각성"] = {
289161,
},
["불멸의 냉혹함"] = {
289162,
},
["밤 전사의 은혜"] = {
289164,
},
["무료 치트 수리검 투척기 소환"] = {
289166,
},
["위습 제압"] = {
289167,
},
["무료 치트 투석기 소환"] = {
289171,
},
["[DNT] Ping Dorian"] = {
289172,
289189,
296073,
},
["마력 깃든 크라켄 눈 실반지"] = {
289174,
},
["문장장식 크라켄 눈 실반지"] = {
289175,
},
["파도의 크라켄 눈 실반지"] = {
289179,
},
["활력 깃든 크라켄 눈 실반지"] = {
289180,
},
["영원의 크라켄 눈 실반지"] = {
289181,
},
["제이나 RP 단계 변화 01"] = {
289183,
},
["어둠 순찰자의 예비 수도두건"] = {
289184,
291147,
291148,
},
["신화 영혼 제어기"] = {
289187,
},
["[DNT] Stage 2"] = {
289191,
289192,
},
["반투스 룬: 망령 그롱"] = {
289193,
289194,
},
["인사불성 맥주"] = {
289197,
},
["바샬아란으로 돌아가기"] = {
289198,
289201,
},
["얼음 탄막"] = {
289199,
289208,
375716,
375717,
375718,
1276948,
1276959,
1276967,
1276973,
},
["죽지 못하는 야성"] = {
289200,
289213,
},
["검은 글레이브"] = {
289202,
289204,
289205,
289206,
289207,
289295,
304404,
304460,
},
["누더기골렘 내보내기"] = {
289203,
},
["켈프타르 가스"] = {
289209,
},
["Alliance in Fallen Outpost (DNT)"] = {
289216,
},
["All Weekly Bonus Quests: Controller Aura"] = {
289234,
},
["정전하 번개"] = {
289236,
289238,
289239,
1227639,
1227641,
1227642,
1227778,
1227793,
1234699,
1242310,
},
["Jaina Iceberg Transition"] = {
289244,
},
["비행 포격 함선"] = {
289246,
},
["원.다.최.티 갑옷"] = {
289248,
},
["Clear up Dissonance"] = {
289250,
},
["Update Phases - To Kill a Warden"] = {
289251,
},
["Battling Sira Moonwarden"] = {
289268,
},
["\"Where Hope Dies\" - Sira Fight Begun"] = {
289270,
},
["\"Where Hope Dies\" - Sira Fight Done"] = {
289272,
},
["고대정령 소환"] = {
289273,
},
["Remove Fighting Aura - To Kill a Warden"] = {
289274,
},
["Despawn Ancient"] = {
289276,
},
["영혼의 치유사: 브리냐"] = {
289277,
},
["Gol'Bolar Mine Aura"] = {
289278,
},
["RPPM Debug 1"] = {
289281,
289282,
},
["RPPM Debug 2"] = {
289285,
289286,
},
["RPPM Debug 3"] = {
289287,
289288,
},
["RPPM Debug 4"] = {
289289,
289290,
},
["야수의 투척"] = {
289292,
289294,
289305,
289317,
289401,
289403,
289406,
},
["Jaina RP Phase Change 02"] = {
289293,
},
["Generic Quest Invisibility - No Standing - RMV"] = {
289296,
},
["불꽃봇 시선 고정"] = {
289297,
},
["회복되는 이성"] = {
289298,
294167,
},
["이글거리는 복수의 화신"] = {
289299,
},
["이글거리는 복수"] = {
289304,
289306,
311979,
},
["Bestial Throw Target"] = {
289307,
},
["문양: 파도"] = {
289311,
289312,
289313,
},
["포악성 폭발"] = {
289314,
289315,
},
["출구 전략"] = {
289322,
289323,
289324,
},
["파도 정령 변신"] = {
289326,
},
["Unbound Water Elemental Transform"] = {
289328,
},
["심술쟁이 게"] = {
289330,
},
["피즈크랭크 비행"] = {
289333,
289460,
},
["마나 잔류물"] = {
289336,
289338,
},
["휴대용 닻"] = {
289337,
},
["Death of Rastakhan"] = {
289344,
},
["아쿤다의 부름"] = {
289350,
},
["문양: 깨어난 폭풍"] = {
289351,
289356,
},
["스톰송 물의 정령 변신"] = {
289358,
},
["밤에 둘러싸인 감시자"] = {
289359,
},
["킴불의 부름"] = {
289360,
},
["Despawn Shredder"] = {
289361,
},
["역병의 기원"] = {
289364,
289367,
289368,
386759,
386760,
386762,
},
["Raid Buff and Debuff applications [DNT]"] = {
289369,
},
["텔드랏실의 복수"] = {
289371,
289374,
289375,
},
["톱날 암습"] = {
289372,
289373,
},
["Mekkatorque Achievement Tester"] = {
289376,
289377,
289378,
},
["모여드는 눈보라"] = {
289379,
289425,
},
["[DNT] Cosmetic Wicker Channel"] = {
289380,
},
["Mythic Dungeons: On Aura Removed Start Quest"] = {
289381,
},
["차가운 눈친구"] = {
289382,
289413,
},
["야만의 휘둘러치기"] = {
289384,
1237889,
},
["영혼 할퀴기"] = {
289385,
},
["얼어붙는 피"] = {
289387,
440470,
441298,
441433,
},
["고통의 벽"] = {
289389,
289390,
289397,
289399,
289407,
289414,
},
["라스타칸의 죽음"] = {
289394,
314558,
},
["숨겨진 보물 상자"] = {
289395,
289396,
289398,
289402,
},
["확인된 퀘스트 완료"] = {
289404,
330538,
},
["수집한 눈"] = {
289405,
289408,
289411,
},
["금빛 별"] = {
289409,
},
["야수의 충격"] = {
289412,
},
["공크의 부름"] = {
289417,
},
["대규모 사술"] = {
289419,
},
["파쿠의 부름"] = {
289420,
},
["파쿠의 격노"] = {
289421,
},
["죽음의 짐"] = {
289423,
},
["밟힘 면역"] = {
289426,
},
["감염성 가르기"] = {
289430,
},
["멋진 탈것 타기"] = {
289433,
1213951,
},
["Ride Unamed Wat - Generic"] = {
289434,
384151,
},
["드러스트 용기"] = {
289435,
},
["Interact  (Summon Stolen Krolusk WAT)"] = {
289436,
},
["용기 채우기"] = {
289438,
289450,
289451,
289452,
289453,
},
["드러스트 용기 1"] = {
289441,
},
["드러스트 용기 2"] = {
289442,
},
["드러스트 용기 3"] = {
289443,
},
["1타 30피"] = {
289444,
290394,
},
["가득 찬 드러스트 용기"] = {
289446,
},
["끓어오르는"] = {
289449,
},
["Interact  (Summon Armored Ram WAT)"] = {
289454,
},
["Snow Mound Parent"] = {
289456,
},
["Interact  (Summon Sturdy Warhorse WAT)"] = {
289457,
},
["이색 시야"] = {
289458,
},
["글레이브 부채"] = {
289459,
},
["Test Throw"] = {
289462,
},
["Pyramid Screen Effect"] = {
289463,
},
["Snow Mound Child"] = {
289464,
},
["Intro Horn and Rumble - Sound"] = {
289466,
},
["잠복자 베로아 등장"] = {
289468,
},
["[DNT] Summon Arthur"] = {
289470,
},
["[DNT] Cosmetic Transform"] = {
289473,
312464,
},
["엘룬의 메아리"] = {
289474,
},
["상호작용 (명예결속단 전투늑대 WAT 소환)"] = {
289477,
},
["휘몰아치는 숨결"] = {
289480,
},
["애완동물 확인"] = {
289481,
},
["대규모 복수"] = {
289483,
289485,
289486,
289492,
314745,
},
["얼어붙은 공성 무기"] = {
289488,
289853,
289855,
},
["작렬하는 타오름"] = {
289493,
},
["Cosmetic - ShaReadyCast Breakable (Shaman - Wind)"] = {
289499,
},
["모래비명 토템"] = {
289503,
289505,
},
["모래비명 토템 (생성)"] = {
289506,
},
["Ping to Waves At Dock"] = {
289508,
},
["파쇄의 도약"] = {
289509,
289510,
},
["빛나는 광택"] = {
289522,
289523,
289590,
},
["빛나는 총명함"] = {
289524,
},
["영원한기"] = {
289525,
289526,
},
["8.1 Warfront - World Boss - Bonus Roll"] = {
289527,
289529,
},
["8.1 Warfront - World Boss - Bonus Roll Prompt"] = {
289528,
289530,
},
["프라우드무어 음악 상자"] = {
289531,
289532,
},
["황금엄니 아침 뷔페"] = {
289533,
289534,
290762,
},
["빛나는 복어 그릇"] = {
289536,
291106,
291121,
291122,
},
["도리깨질"] = {
289539,
317511,
},
["숨은 운룡 찾기"] = {
289542,
},
["받음"] = {
289549,
},
["빙하의 파도폭풍"] = {
289555,
},
["Interact  (Summon Rocket Ride WAT)"] = {
289557,
},
["모험 도입부"] = {
289558,
289559,
289561,
289562,
289564,
289565,
289566,
289608,
289609,
289610,
289611,
289612,
289613,
289614,
289615,
},
["모험 마무리"] = {
289563,
},
["Interact  (Summon Forsaken War Charger WAT)"] = {
289569,
},
["축소 풀기"] = {
289571,
},
["정수 전달"] = {
289573,
},
["Goblin Ping (DNT)"] = {
289579,
289582,
289583,
289584,
},
["크기를 대가의 크기에 맞춰 설정"] = {
289580,
},
["국왕 폐하를 위해!"] = {
289596,
290352,
418180,
418184,
},
["휘몰아치는 심연"] = {
289600,
289617,
289618,
289619,
289621,
},
["다시 만든 고릴라 로봇"] = {
289604,
},
["다시 만든 기계 거미"] = {
289605,
},
["어린 알바트로스"] = {
289606,
},
["긴급 하차"] = {
289616,
1221540,
1222883,
1222887,
1271709,
1279785,
},
["주홍빛 새끼 박쥐"] = {
289622,
},
["월척 낚아 올리기"] = {
289624,
},
["Finish Airship Showdown (DNT)"] = {
289628,
},
["코발트 까마귀"] = {
289629,
},
["기절봇 승리 면역"] = {
289630,
},
["[DNT] Drust Vessel FX"] = {
289631,
},
["Abandon Vehicle (DNT)"] = {
289632,
289634,
},
["보랏빛 심연 장어"] = {
289633,
},
["검 찌르기"] = {
289636,
},
["브루스"] = {
289639,
},
["[DNT] Bar Fill Aura"] = {
289643,
},
["불꽃 방패"] = {
289644,
289648,
},
["Lurker Attack Controller"] = {
289646,
},
["개굴 격돌"] = {
289649,
289672,
},
["[DNT] Tree Grow 01"] = {
289651,
},
["[DNT] Deplete Energy Slow"] = {
289652,
},
["Boss Emerge Cutscene [DNT]"] = {
289653,
},
["8.1 Alliance Finale Cutscene [DNT]"] = {
289654,
},
["[DNT] Tree Die"] = {
289664,
},
["[DNT] Fill Energy Slow"] = {
289665,
},
["Power"] = {
289667,
289668,
289669,
289676,
289677,
289678,
289679,
289680,
289681,
289682,
289683,
289684,
289685,
289686,
289687,
343868,
344613,
344687,
344831,
344871,
344902,
345279,
345280,
346061,
346418,
346514,
347675,
347725,
347979,
},
["테러닥스 강하"] = {
289674,
},
["[DNT] Deplete Energy Fast"] = {
289688,
},
["[DNT] Tree Grow 02"] = {
289689,
},
["[DNT] Deplete Energy Wonky"] = {
289691,
},
["[DNT] Deplete Energy Wonky Cover"] = {
289692,
},
["[DNT] Fill Energy Wonky"] = {
289693,
},
["[DNT] - Flavor Spell 1"] = {
289694,
},
["[DNT] - Flavor Spell 2"] = {
289695,
},
["전기 충격 강타"] = {
289696,
289705,
},
["[DNT] - Flavor Spell 3"] = {
289697,
},
["[DNT] - Flavor Spell 4"] = {
289698,
},
["전기 충격 증폭"] = {
289699,
},
["[DNT] - Flavor Spell 6"] = {
289701,
305197,
305198,
},
["[DNT] - Flavor Spell 7"] = {
289702,
},
["[DNT] - Flavor Spell 8"] = {
289703,
},
["[DNT] - Flavor Spell 9"] = {
289704,
303146,
303147,
303148,
303149,
303150,
},
["Interact  (Summon Sky Screamer WAT)"] = {
289706,
},
["[DNT] - Flavor Spell 11"] = {
289708,
},
["[DNT] - Flavor Spell 12"] = {
289709,
},
["[DNT] - Flavor Spell 13"] = {
289710,
},
["[DNT] - Flavor Spell 14"] = {
289711,
},
["[DNT] - Flavor Spell 15"] = {
289712,
},
["[DNT] - Flavor Spell 16"] = {
289713,
},
["[DNT] - Flavor Spell 17"] = {
289714,
},
["[DNT] - Flavor Spell 18"] = {
289715,
},
["[DNT] - Flavor Spell 19"] = {
289716,
},
["[DNT] - Flavor Spell 20"] = {
289717,
289904,
},
["[DNT] Tree Grow/Die"] = {
289719,
},
["[DNT] Deplete All Energy"] = {
289723,
},
["고블린 낙하산"] = {
289724,
},
["Jump Charge Point 1"] = {
289726,
289729,
},
["크라그와의 부름"] = {
289730,
289733,
},
["Cosmetic Effects - Clever Kumali"] = {
289731,
289734,
},
["Jump Charge Point 3"] = {
289732,
},
["Clever Kumali Spawn (DNT)"] = {
289735,
},
["브로드사이드의 독려"] = {
289736,
289770,
289775,
},
["방어장 생성기"] = {
289737,
},
["Crawler Mine: Leaving Area Warning"] = {
289740,
289769,
289787,
},
["방어장"] = {
289742,
},
["[DNT] Ulfar 01"] = {
289746,
},
["빛 잠금"] = {
289747,
},
["[DNT] Ulfar 02"] = {
289765,
},
["[DNT] Ulfar 03"] = {
289766,
},
["[DNT] Ulfar 04"] = {
289767,
},
["충전된 집게손"] = {
289768,
289771,
},
["살아 있는 일꾼"] = {
289773,
},
["이글거리는 달빛"] = {
289774,
},
["황금 광휘"] = {
289776,
},
["니트로 부스터"] = {
289777,
},
["방어 역장"] = {
289778,
},
["Tree Regrowth Phase Two"] = {
289781,
},
["Tree Regrowth Phase Three"] = {
289782,
},
["Blight the Forest Phase One"] = {
289786,
},
["Blight the Forest Phase Two"] = {
289788,
},
["Zuldazar Reuse Spell 01"] = {
289789,
},
["Blight the Forest Phase Three"] = {
289790,
},
["Zuldazar Reuse Spell 02"] = {
289791,
},
["Zuldazar Reuse Spell 03"] = {
289792,
},
["Zuldazar Reuse Spell 04"] = {
289793,
},
["Zuldazar Reuse Spell 05"] = {
289794,
},
["Zuldazar Reuse Spell 06"] = {
289795,
},
["Zuldazar Reuse Spell 07"] = {
289796,
},
["Zuldazar Reuse Spell 08"] = {
289798,
},
["Zuldazar Reuse Spell 09"] = {
289799,
},
["Zuldazar Reuse Spell 10"] = {
289800,
},
["Zuldazar Reuse Spell 11"] = {
289801,
},
["Zuldazar Reuse Spell 12"] = {
289802,
},
["Zuldazar Reuse Spell 13"] = {
289803,
},
["Zuldazar Reuse Spell 14"] = {
289804,
},
["Zuldazar Reuse Spell 15"] = {
289805,
},
["Zuldazar Reuse Spell 16"] = {
289806,
},
["Zuldazar Reuse Spell 17"] = {
289807,
},
["Zuldazar Reuse Spell 18"] = {
289808,
},
["Zuldazar Reuse Spell 19"] = {
289810,
},
["기계 거미 제작"] = {
289815,
},
["기계 고릴라 제작"] = {
289816,
},
["보호막 프로토콜"] = {
289817,
},
["그롱 달리기"] = {
289819,
},
["기우는 달의 일격"] = {
289822,
},
["밤의 분노"] = {
289823,
},
["보호막 죽음"] = {
289834,
},
["창 뽑기"] = {
289836,
},
["말리스 셰이드"] = {
289842,
},
["속사!"] = {
289845,
},
["Crawler Mine Mission Area"] = {
289851,
},
["화염 덫 불줄기"] = {
289854,
289856,
289857,
},
["월식"] = {
289862,
289865,
289868,
289871,
1233272,
},
["Achievement: One Shot, One Kill"] = {
289863,
289873,
},
["보화 폭풍"] = {
289864,
289867,
},
["창술의 대가"] = {
289869,
},
["황금 연쇄 번개"] = {
289870,
},
["세련된 기술"] = {
289872,
},
["Blink to Intermission Spot"] = {
289886,
},
["역병 포격기"] = {
289887,
},
["글레이브 투척기"] = {
289888,
},
["만물을 삼키는 죽음"] = {
289890,
289892,
},
["[DNT] Thornspeaker Channel"] = {
289899,
},
["Wind Up Periodic (Do Not Translate)"] = {
289900,
},
["[DNT] Credit - Buzzbox Destroyed"] = {
289901,
},
["차원문 도착"] = {
289907,
453728,
},
["8.2 Nazjatar - PVP"] = {
289908,
},
["차원문 출발"] = {
289909,
453730,
},
["[DNT] 죽음의 초읽기"] = {
289919,
},
["격전지 떠나기"] = {
289921,
},
["Enter Tol Dagor"] = {
289923,
},
["기가볼트 폭탄 방어 담당 엄폐 (DNT)"] = {
289930,
},
["기가볼트 폭탄 두 번째 방어 담당 엄폐 (DNT)"] = {
289934,
},
["기가볼트 폭탄 공격대 엄폐 (DNT)"] = {
289935,
},
["아기 토르가 들기 (DNT)"] = {
289936,
},
["처치 점수 (DNT)"] = {
289938,
},
["시라 문워든 전투 취소 [DNT]"] = {
289939,
},
["수정 먼지"] = {
289940,
472146,
1292553,
1298109,
},
["물의 정령 소환 취소 (DNT)"] = {
289946,
289947,
},
["쇠뇌 통 안전 확인"] = {
289949,
289950,
},
["[DNT] Kill Credit: Anduin's Wrath"] = {
289955,
},
["[DNT] Kill Credit: Dawnsailor"] = {
289956,
},
["[DNT] Kill Credit: Tiffin's Melody"] = {
289957,
},
["[DNT] Kill Credit: The Lionheart"] = {
289958,
},
["[DNT] Abandon"] = {
289962,
397481,
416282,
417206,
420651,
435444,
473058,
1265095,
},
["파도 정령 광선"] = {
289966,
},
["단상으로 순간이동"] = {
289977,
},
["[DNT] Teleport to Stormwind Harbor"] = {
289979,
289990,
},
["전기 충전 소용돌이"] = {
289980,
289981,
289983,
289988,
289989,
},
["열 개 대륙의 비약"] = {
289982,
},
["정신 세계 순간이동"] = {
289992,
},
["이성 - 1초마다 감소"] = {
289995,
},
["불안정한 구근"] = {
289997,
289999,
290004,
290012,
290013,
},
["전투의 규칙"] = {
290008,
290009,
290010,
},
["불안정한 구근 연소"] = {
290016,
290017,
},
["불안"] = {
290019,
},
["안정됨"] = {
290020,
},
["여왕의 칙령: 역류"] = {
290026,
290027,
},
["원시의 마법부여"] = {
290028,
},
["해거름 가루"] = {
290031,
},
["열정의 찬가"] = {
290032,
},
["강화의 고함"] = {
290033,
},
["피즈크랭크 비행 취소"] = {
290034,
},
["놈리건 최정예"] = {
290039,
},
["비전 전체"] = {
290040,
},
["창 휩쓸기"] = {
290045,
393426,
},
["잔달라는 영원하리!"] = {
290047,
},
["다색의 환영 소환"] = {
290050,
},
["[DNT] Summon Glaive Thrower"] = {
290054,
},
["[DNT] Despawn Glaive Thrower"] = {
290055,
},
["와아!"] = {
290058,
290167,
423942,
},
["[DNT] Ballista Bolt"] = {
290059,
},
["End All Scenes"] = {
290065,
},
["회전 수리검"] = {
290066,
290067,
314491,
},
["만복감"] = {
290068,
302936,
},
["공포 변신"] = {
290072,
290074,
},
["Cosmetic Spell [Do Not Translate]"] = {
290073,
290191,
290562,
290563,
290653,
290844,
290849,
290850,
290851,
290856,
},
["빙산 충돌"] = {
290075,
},
["Close Door"] = {
290076,
},
["Move to Zul'jan (DNT)"] = {
290086,
},
["분열하는 얼음"] = {
290087,
290166,
},
["빛 차단"] = {
290093,
290096,
290100,
290101,
290102,
290103,
290107,
},
["종족 주문"] = {
290094,
},
["날아다니는 책"] = {
290095,
1259827,
1259833,
1303812,
},
["방어 레이저"] = {
290104,
},
["정화된 핵"] = {
290113,
361489,
},
["Eject Passenger 3"] = {
290115,
},
["Eject Passenger 4"] = {
290116,
},
["Eject Passenger 5"] = {
290117,
},
["잉크 흡수"] = {
290118,
},
["빛 집중"] = {
290120,
292371,
292373,
292387,
292389,
292391,
292392,
292393,
292394,
292395,
292396,
292414,
292415,
427167,
1243706,
1243714,
1243718,
1243724,
1243735,
1252131,
1252160,
1304211,
},
["고5급 조립"] = {
290121,
},
["Summon Mount (DNT)"] = {
290122,
},
["북을 울려라"] = {
290123,
},
["도안: 카즈고리안 대장장이 망치"] = {
290124,
},
["Cancel Explosives Pack"] = {
290127,
},
["꿈꾸는 은룡"] = {
290132,
},
["여우령"] = {
290133,
},
["복돼지 호그러스"] = {
290134,
},
["Boss Emote Passed Points 0 @ Zone [DNT]"] = {
290137,
},
["호드의 힘 폭죽"] = {
290151,
},
["사자의 긍지 폭죽"] = {
290152,
300368,
307956,
},
["Abandon Quest (No Teleport)"] = {
290153,
},
["에테리얼 형상변환가"] = {
290154,
290215,
},
["Cancel Vehicle Auras + No Teleport"] = {
290155,
},
["사격 지역"] = {
290162,
},
["Boat Kill Credit"] = {
290168,
290171,
},
["[DNT] Summon Hippogryph"] = {
290170,
},
["Mindwarper Control Visual"] = {
290184,
},
["미트볼 걸음"] = {
290185,
},
["Cosmetic - UseStanding Breakable"] = {
290188,
},
["Play RTC: [TDF] Tyrande's Ascension Credit"] = {
290194,
},
["Play RTC: [TDF] Tyrande's Ascension"] = {
290195,
},
["[DNT] Ready Rifle"] = {
290196,
},
["[DNT] Work w/ Wrench"] = {
290197,
},
["주기적인 환호"] = {
290198,
290199,
},
["휩싸는 뿌리 취소"] = {
290200,
},
["피워내기"] = {
290209,
290210,
290211,
413544,
413545,
413547,
413617,
418227,
423710,
423714,
423717,
426692,
429860,
},
["첨탑의 축복"] = {
290216,
},
["상급 첨탑의 축복"] = {
290217,
},
["형상변환됨"] = {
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
313904,
313906,
313907,
313908,
313909,
313911,
313913,
313914,
313915,
1237987,
1237988,
},
["위대한 첨탑의 축복"] = {
290220,
},
["Escape from Tol Dagor"] = {
290221,
},
["Azerite Flare Quest Complete"] = {
290222,
},
["해독된 역병 수류탄"] = {
290225,
},
["빙빙 돌아라!"] = {
290226,
290251,
290262,
290265,
},
["격전지: 격전의 어둠해안"] = {
290228,
290253,
},
["동전 짓밟기"] = {
290234,
290235,
},
["땜장이왕의 전문 분야"] = {
290240,
},
["황금빛 길"] = {
290243,
290244,
339114,
339119,
377128,
377129,
},
["바다의 빛"] = {
290249,
},
["비의 춤"] = {
290250,
},
["Rp 점수"] = {
290252,
290306,
290309,
},
["선조의 선물"] = {
290254,
290641,
},
["로봇 조종사"] = {
290255,
290256,
},
["손상된 도주용 장치"] = {
290259,
},
["불발탄"] = {
290260,
},
["투구 들기"] = {
290261,
359486,
},
["로아의 은총"] = {
290263,
290264,
1287070,
1287081,
1314938,
},
["Demon Blades and other AI Passives"] = {
290271,
},
["격노 최대"] = {
290275,
},
["명가의 기념품"] = {
290279,
290280,
290283,
},
["밤 전사의 격노"] = {
290285,
319712,
338295,
},
["오크 후퇴 환호 (DNT)"] = {
290298,
},
["호드 환호 (DNT)"] = {
290299,
},
["[DNT] 모험 지역 트리거"] = {
290301,
290302,
290303,
290304,
290305,
290307,
290310,
290311,
290312,
290313,
},
["[DNT] Vignette Area Triggers"] = {
290314,
290315,
290316,
290317,
290318,
290319,
290320,
290321,
290860,
290861,
},
["Dispersion Cosmetic"] = {
290325,
},
["최강날개 2.0"] = {
290328,
},
["보석 빼내기"] = {
290333,
},
["금은보화의 왕관"] = {
290334,
},
["승리의 맛"] = {
290337,
290340,
292137,
},
["Wear Winter Veil Hat, Red, Citizens Brigade [DNT]"] = {
290344,
},
["Jaina Transition to Iceberg"] = {
290346,
},
["재판 카메라 장면"] = {
290348,
294056,
},
["Mekkatorque Army (DNT)"] = {
290350,
},
["암영 깨뜨리기"] = {
290360,
},
["미지 깨뜨리기"] = {
290361,
},
["결의에 찬 사령관의 유품"] = {
290362,
},
["Spark Bot Ride Blocker"] = {
290363,
},
["일몰의 호박"] = {
290364,
290397,
},
["광휘의 사파이어"] = {
290365,
},
["사령관의 얼어붙은 바람"] = {
290366,
},
["활력의 에메랄드"] = {
290367,
},
["Love Heart [DNT]"] = {
290368,
},
["혼돈의 변위"] = {
290369,
291146,
},
["지속의 다이아몬드"] = {
290370,
},
["별모양 토파즈"] = {
290371,
},
["짜릿한 전기석"] = {
290372,
},
["대마법 수액"] = {
290374,
},
["[DNT]  Test Aura"] = {
290375,
},
["피어나는 축복"] = {
290376,
},
["무모한 분노"] = {
290377,
365187,
369806,
369807,
370094,
},
["생명의 돌"] = {
290378,
},
["얼라이언스 추적자에게 순간이동"] = {
290398,
},
["호드 추적자에게 순간이동"] = {
290400,
},
["감속 효과"] = {
290409,
},
["수송기 순간이동"] = {
290419,
},
["AzerMEK Prototype Powerful Spell Ready to Use [DNT]"] = {
290436,
},
["제칸 수호자 오라"] = {
290440,
},
["Remove Powerful Spell Ready to Use [DNT]"] = {
290442,
},
["Dryad Powerful Spell Ready to Use [DNT]"] = {
290444,
},
["아득한 응시의 고원 순간이동"] = {
290452,
},
["Praise the Sunflower Tracker"] = {
290453,
},
["Keeper of the Grove Powerful Spell Ready to Use [DNT]"] = {
290454,
},
["Slurp Marker Buff [DNT]"] = {
290456,
290457,
290458,
},
["Abomination Powerful Spell Ready to Use [DNT]"] = {
290459,
},
["전투로봇 용사"] = {
290460,
},
["주먹 강타"] = {
290462,
},
["충전된 발걸음"] = {
290463,
401477,
},
["전투로봇 교란기"] = {
290465,
},
["슈할로의 유산"] = {
290470,
291621,
},
["보랄러스 선지 소시지"] = {
290471,
290472,
290473,
},
["방패 막기 조정"] = {
290475,
},
["Azerite Flare Quest Abandon"] = {
290481,
},
["Azerite Flare Quest Inactive"] = {
290482,
},
["매혹적인 다기 세트"] = {
290483,
290790,
291140,
291141,
},
["수호자의 손길"] = {
290492,
315924,
},
["Ancient Shrine Summon Trigger"] = {
290499,
},
["고대 제단 소환"] = {
290503,
},
["폭격기 비행 순간이동"] = {
290509,
},
["Targeting Aura"] = {
290511,
},
["최근 도전받음"] = {
290512,
},
["고대의 마력 티끌"] = {
290513,
290516,
290517,
290518,
},
["플래그 퀘스트 - 전투너덜 청색"] = {
290520,
},
["전기 충격기 5000"] = {
290524,
290525,
290529,
290560,
290592,
290628,
296296,
},
["[DNT] Summoning"] = {
290559,
},
["Death Knight AI Passives"] = {
290561,
},
["[DNT] Soggoth Aggro Whisper"] = {
290569,
},
["잃어버린 부품"] = {
290576,
},
["브원삼디의 칼"] = {
290578,
},
["가장 가까운 대상 시선 고정"] = {
290585,
290589,
1217657,
},
["폭발성 사냥총"] = {
290587,
290642,
290643,
290651,
293083,
300892,
},
["무기 4"] = {
290588,
290611,
290612,
290638,
},
["Kneel + Use"] = {
290590,
},
["로봇 재충전기"] = {
290594,
290600,
291809,
298667,
},
["Transmorphed"] = {
290597,
290598,
290883,
290884,
290906,
290907,
290909,
290910,
290916,
290917,
290919,
290920,
290922,
290923,
290925,
290926,
290928,
290929,
290931,
290932,
290934,
290935,
290937,
290938,
290940,
290941,
290943,
290944,
290946,
290947,
290949,
290950,
290952,
290953,
290956,
290957,
290959,
290960,
290962,
290963,
290965,
290966,
290968,
290969,
290974,
290975,
290977,
290978,
290980,
290981,
290983,
290984,
290986,
290987,
290989,
290990,
290992,
290993,
290995,
290996,
290998,
290999,
291001,
291002,
291004,
291005,
291007,
291008,
291010,
291011,
291013,
291014,
291016,
291017,
291019,
291020,
291022,
291023,
291025,
291026,
291028,
291029,
291031,
291032,
291034,
291035,
291037,
291038,
291040,
291041,
291043,
291044,
291046,
291047,
291049,
291050,
291052,
291053,
291055,
291056,
291680,
291681,
291682,
291683,
291684,
291685,
291686,
291687,
291688,
291689,
291690,
291691,
291692,
291693,
291694,
291695,
291696,
291697,
291698,
291699,
291700,
291701,
291702,
291703,
291704,
291705,
291706,
291707,
291708,
291709,
291710,
291711,
291712,
291713,
291714,
291715,
291716,
291717,
291718,
291719,
291720,
291721,
291722,
291723,
291724,
291725,
291726,
291727,
291728,
291729,
291730,
291731,
291732,
291733,
291734,
291735,
291736,
291737,
291738,
291739,
291740,
291741,
291742,
291743,
291744,
291745,
291746,
291747,
291748,
291749,
291750,
291751,
291752,
291753,
291754,
291755,
291756,
291757,
291758,
291759,
291760,
291762,
291763,
291764,
291765,
291766,
291767,
291772,
291773,
291774,
291775,
291776,
291777,
291778,
},
["[DNT] Quest Highlight"] = {
290607,
292026,
},
["성전사의 공포뿔"] = {
290608,
},
["Teleport [DNT]"] = {
290613,
290614,
290615,
290616,
304999,
305419,
325122,
332558,
332600,
332601,
333648,
336970,
337935,
342355,
343568,
343571,
372850,
372854,
389613,
397458,
397556,
397557,
397558,
397562,
397563,
397564,
400994,
400996,
401459,
404371,
407303,
414939,
423055,
428072,
428074,
435586,
439845,
440318,
440321,
447211,
448076,
451540,
456609,
461614,
472702,
474304,
1217890,
1217892,
1217893,
1217894,
1217898,
1217899,
1217900,
1217901,
1226778,
1230322,
1231183,
1231185,
1231186,
1243859,
1256910,
1257854,
1269488,
1280218,
},
["달인의 껍질 놀이"] = {
290618,
},
["[DNT] Highlight Me"] = {
290619,
292025,
453948,
},
["떠 있는 심장"] = {
290620,
333622,
382291,
},
["Clean Up"] = {
290622,
290708,
344667,
},
["바위 감옥"] = {
290623,
353983,
373777,
1304171,
},
["괴저 마비"] = {
290624,
308511,
},
["퍼지는 부패"] = {
290625,
332125,
},
["쇠약의 울음"] = {
290626,
},
["아제라이트 폭죽 발사"] = {
290627,
291134,
},
["Storm"] = {
290629,
},
["Earth"] = {
290630,
},
["Fire"] = {
290631,
},
["Choose Weapon (DNT)"] = {
290632,
},
["검 받기"] = {
290633,
292237,
},
["집결의 전쟁 깃발"] = {
290636,
291080,
291082,
291083,
291087,
291098,
291101,
291138,
291139,
},
["Shadow FX"] = {
290639,
},
["치유의 비 시각 효과"] = {
290646,
},
["Trigger Player Mirroring"] = {
290647,
},
["어둠의 지식"] = {
290648,
},
["Spawn Jaina Iceberg Client Trigger"] = {
290649,
},
["Mirror Player Appearance"] = {
290652,
},
["Validated Completion Conversation"] = {
290659,
},
["떨어져 나온 부품"] = {
290661,
},
["줄다자르로 통하는 차원문"] = {
290662,
290669,
429298,
464560,
1230162,
1230163,
},
["불꽃 충격"] = {
290668,
1312030,
},
["오그리마: 줄다자르로 통하는 호드 차원문"] = {
290670,
},
["Suicide, No Blood, No Logging"] = {
290671,
},
["Cosmetic - Painting Strider"] = {
290672,
},
["Transition Visual 1"] = {
290681,
},
["함선 난파"] = {
290682,
},
["조난 장치 활성화"] = {
290683,
},
["요리조리 대소동 승리"] = {
290687,
},
["황금빛 광채"] = {
290688,
455486,
},
["Sheep Mod Scale (DNT)"] = {
290689,
},
["Control Stalker Trigger"] = {
290690,
290691,
},
["Channel Gold Visual"] = {
290696,
},
["황금빛 바다파리"] = {
290697,
290703,
290707,
},
["울디르로 순간이동"] = {
290698,
290842,
},
["거짓된 우두머리 정체 드러내기 수락"] = {
290702,
},
["Despawn Mechs"] = {
290706,
},
["기계 소환"] = {
290709,
},
["고블린 \"정신 개조기\""] = {
290711,
},
["Maintain Mech Aura 2"] = {
290712,
},
["Maintain Mech Aura 3"] = {
290714,
},
["Ghost Visual Spawn Spell"] = {
290717,
355045,
1257709,
1257772,
1262575,
},
["비행체 R-21/X"] = {
290718,
},
["아제라이트 약혼 반지"] = {
290719,
},
["우레와 같은 울음소리"] = {
290720,
},
["싹트는 바다파리"] = {
290727,
290748,
290750,
},
["눈부신 바다파리"] = {
290728,
290746,
290751,
},
["지팡이 받기"] = {
290729,
292698,
},
["Cooldown: Creature Special 1 (5s)"] = {
290733,
},
["No Abilities (DNT)"] = {
290734,
},
["[DNT] Summon Baine"] = {
290735,
291507,
327521,
},
["Permanent Feign Death (Stun, Untrackable, Immune, Special Visual, no movement)"] = {
290736,
},
["정신 구속"] = {
290743,
298069,
298267,
300054,
},
["아제라이트 광채"] = {
290745,
},
["약초 광채"] = {
290747,
},
["불어오른 바다파리"] = {
290752,
290753,
294199,
294200,
},
["Set Up Fight (DNT)"] = {
290756,
},
["오크 공격"] = {
290757,
},
["Summon Orc (DNT)"] = {
290758,
290759,
},
["Cosmetic - Player Wear Radar Dish Helm"] = {
290760,
},
["Kill Credit - Goblin Mind Enhancer"] = {
290761,
},
["기계 2 소환"] = {
290765,
},
["기계 3 소환"] = {
290766,
},
["Despawn Mechs 2"] = {
290767,
},
["[DNT] Vignette Intro"] = {
290769,
},
["전투 모드"] = {
290772,
},
["이동 모드"] = {
290775,
},
["Sword Abilities (DNT)"] = {
290780,
},
["Cosmetic - Holo Image"] = {
290781,
},
["오크 전투 초기화"] = {
290782,
},
["구원받음"] = {
290792,
},
["Quest Credit: Meet Magni in Nazmir"] = {
290795,
},
["AI Cast Quest Credit: Meet Magni in Nazmir"] = {
290796,
},
["Tutorial - Camera (DNT)"] = {
290798,
290800,
},
["Tutorial - Player Controls (DNT)"] = {
290799,
},
["King Rastakhan P2 -> P3 Conversation [DO NOT TRANSLATE]"] = {
290801,
},
["Tutorial - Objects  (DNT)"] = {
290803,
},
["Tutorial - Turn In Quest  (DNT)"] = {
290804,
},
["Tutorial - Minimap (DNT)"] = {
290805,
},
["Tutorial - Select an Enemy (DNT)"] = {
290806,
},
["Tutorial - Attack an Enemy (DNT)"] = {
290807,
},
["Harbor Ship"] = {
290810,
},
["Hidden Timer Cast [DO NOT TRANSLATE]"] = {
290811,
},
["Harbor Ship Arrive"] = {
290812,
},
["불협화음의 착란"] = {
290815,
},
["Trigger Event"] = {
290816,
468875,
},
["석실 들어가기"] = {
290821,
},
["Construction - Gears Visual - Drill Rig"] = {
290823,
},
["건설 창: 화염 포탑 1"] = {
290824,
},
["Teleport to Anglepoint Finale Loc"] = {
290826,
},
["세계 상태"] = {
290830,
300757,
300935,
},
["Near Boat"] = {
290836,
},
["On Accept Conversation"] = {
290837,
},
["브란의 비행기 타기"] = {
290838,
},
["AI Cast: Teleport to Uldir"] = {
290840,
},
["화폐 (100) 기여 - 화염 포탑 1"] = {
290846,
},
["King Rastakhan P3 -> P4 Conversation [DO NOT TRANSLATE]"] = {
290852,
},
["가열된 광석 생성"] = {
290855,
},
["Update Phases / Zone Auras - Demon Creator - Long Range"] = {
290859,
398698,
},
["설계도: 고5급 스패너"] = {
290863,
},
["Dust Puff Aura (DNT)"] = {
290868,
},
["모루 제작"] = {
290870,
},
["금속 가공"] = {
290874,
291238,
291248,
291251,
},
["Troll Canoe"] = {
290876,
},
["부품 1개 적용 < 10"] = {
290877,
},
["얼어붙은 탈출"] = {
290878,
},
["Spark Bot Complete (DNT)"] = {
290882,
},
["제한된 동력"] = {
290888,
},
["재판 앉기"] = {
290891,
},
["부품 10개 적용 (생성)"] = {
290893,
},
["부품 10개 적용 (보충)"] = {
290894,
},
["잘라내는 중"] = {
290896,
296625,
},
["공룡 밧줄"] = {
290897,
},
["대양의 힘"] = {
290898,
291107,
291108,
297063,
297064,
297065,
297066,
},
["Glow OLD DELETE"] = {
290899,
},
["주목!"] = {
290901,
290904,
},
["디버그 - 오른쪽 보기"] = {
290903,
},
["Summon Jenkins (DNT)"] = {
290912,
290913,
},
["젠킨스 전투 초기화"] = {
290914,
},
["Jaina RP Phase Change 01"] = {
290915,
},
["Teleport Player"] = {
290972,
},
["벽 충돌 소환"] = {
291059,
291219,
},
["죽음의 부식"] = {
291060,
291061,
},
["Summon Microbot OLD DELETE"] = {
291063,
},
["기계 과부하"] = {
291065,
291180,
},
["동력 공급"] = {
291068,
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
["Spirit Event Sender Aura"] = {
291069,
},
["Spirit Event - Kodo"] = {
291070,
},
["Spirit Event - Swoop"] = {
291071,
},
["Spirit Event - Plainstrider"] = {
291072,
},
["Spirit Event - Gazelle"] = {
291073,
},
["[DNT] Dial Visual"] = {
291079,
},
["[DNT] Button Visual"] = {
291081,
},
["혈기 왕성한 연금술사 돌"] = {
291084,
},
["마력 깃든 연금술사 돌"] = {
291085,
},
["문장장식 연금술사 돌"] = {
291086,
},
["[DNT] Solving"] = {
291088,
},
["마력 깃든 인조 반사경"] = {
291089,
},
["문장장식 인조 반사경"] = {
291090,
},
["마력 깃든 톱니회전 고글"] = {
291091,
},
["문장장식 톱니회전 고글"] = {
291092,
},
["마력 깃든 생체 이중렌즈"] = {
291093,
},
["문장장식 생체 이중렌즈"] = {
291094,
},
["마력 깃든 직각 광학렌즈"] = {
291095,
},
["문장장식 직각 광학렌즈"] = {
291096,
},
["[DNT] Cancel Vehicle"] = {
291097,
422607,
1225020,
},
["데빌사우루스 결박"] = {
291124,
},
["Play Cinematic"] = {
291125,
},
["\"Necessity is the MOTHER\" On Abandon"] = {
291131,
},
["_JKL - Pogo test - 1. Cover"] = {
291136,
},
["_JKL - Pogo test - 2. Launch"] = {
291137,
},
["Summon Pestbot OLD DELETE"] = {
291149,
},
["능력치 업데이터 v2"] = {
291155,
},
["_JKL - Pogo test - 3. Counter"] = {
291171,
},
["Spawn Loot Rush Pile"] = {
291172,
291173,
291174,
291467,
291471,
},
["충전된 반복작동 공구로봇"] = {
291178,
},
["스패너 장착"] = {
291179,
303142,
473144,
},
["굴착 준비 완료"] = {
291181,
},
["Summon Ambidextrous Drillbot OLD DELETE"] = {
291182,
},
["Turn In Circle - UNUSED"] = {
291186,
},
["Scrapper Zap Visual"] = {
291187,
},
["분해기 충격"] = {
291188,
291190,
292481,
},
["녹슨 나사 선반공 소환"] = {
291189,
},
["예비 부품"] = {
291191,
},
["로봇 조사"] = {
291192,
},
["회전 동작"] = {
291194,
},
["예비 부품 3개 생성"] = {
291195,
},
["전기로 충전"] = {
291196,
},
["건설 창: 충전소 1"] = {
291197,
},
["8.1.5 Magni - Open Sesame"] = {
291199,
},
["Cosmetic - Raven with Scroll"] = {
291201,
},
["집게 씨"] = {
291203,
},
["기계 늑대 처치"] = {
291204,
291205,
},
["8.1.5 Magni - Activate Consoles"] = {
291206,
},
["차원문 제어장치 활성화"] = {
291209,
},
["커피 충격기"] = {
291210,
},
["\"One-Way Ticket to the Heart\" On Abandon"] = {
291211,
},
["예비 부품 (50) 기여 - 충전소 1"] = {
291213,
},
["주둥아기"] = {
291214,
},
["꼬구리"] = {
291215,
},
["마력 전지 (1) 기여 - 충전소 1"] = {
291216,
},
["Kill Credit: Power/West Console Activated"] = {
291218,
},
["Kill Credit: Targeting/East Console Activated"] = {
291220,
},
["아제라이트 혼합차"] = {
291221,
},
["꼬마비늘"] = {
291223,
},
["무지개"] = {
291224,
1280007,
1280077,
1280149,
},
["temp"] = {
291225,
},
["은신처"] = {
291226,
},
["격렬한 비전 폭격"] = {
291228,
291229,
},
["정신 세계 취소"] = {
291232,
},
["마력 전지 충전"] = {
291234,
293070,
294527,
},
["\"One-Way Ticket to the Heart\" Wrap Up"] = {
291235,
292384,
292386,
},
["\"돌이킬 수 없는 심장으로의 길\" 마무리, 오래된 방"] = {
291236,
},
["Titanic Forging - Channel Cosmetic"] = {
291240,
},
["Titanic Forging - Bunny Channeler - Periodic Missile Trigger"] = {
291241,
291243,
},
["Trigger Event: Quest \"Tooling Around Vol'dun\""] = {
291242,
},
["그리젝의 변장"] = {
291244,
},
["트로그 소환"] = {
291245,
291473,
},
["강제 시전: 자신 소환 1"] = {
291246,
},
["분해됨"] = {
291254,
302019,
313781,
},
["트로그 우두머리 소환"] = {
291255,
},
["Trogg Caster Passive Visual"] = {
291264,
},
["가열된 금속 - 용해"] = {
291265,
},
["가열된 금속 생성"] = {
291266,
},
["지도자 따르기"] = {
291269,
},
["Khaz'gorian Anvil - Dissolve In"] = {
291270,
},
["해골 점액 효과"] = {
291271,
},
["원정대 자이로콥터 소환"] = {
291274,
},
["감염된 채소"] = {
291275,
},
["병든 모구 호박"] = {
291277,
},
["Summon NPC"] = {
291279,
294053,
299503,
299897,
300115,
334461,
},
["사냥꾼 아카나"] = {
291281,
294052,
},
["모루 생성됨"] = {
291282,
},
["Test Summon Tank"] = {
291283,
},
["Test Summon DPS"] = {
291284,
291285,
291287,
},
["Test Summon Healer"] = {
291286,
},
["Oily Visual"] = {
291290,
429330,
},
["뜨거운 금속 소환"] = {
291292,
},
["보강된"] = {
291293,
},
["Code Breaker"] = {
291294,
},
["정신의 보호"] = {
291295,
},
["Clone Ormhun and Anvil - Therazane's Choice"] = {
291297,
},
["_JKL - Periodic Test - 1"] = {
291298,
},
["_JKL - Periodic Test - 2A"] = {
291299,
},
["_JKL - Periodic Test - 2B"] = {
291300,
},
["이글거리는 염수석"] = {
291301,
},
["Therazane Capture Cosmetic"] = {
291302,
},
["Anvil and Ormhun Captured - Quest Complete"] = {
291303,
},
["호박색 염수석"] = {
291304,
},
["비취색 염수석"] = {
291305,
},
["하늘빛 염수석"] = {
291309,
},
["보랏빛 염수석"] = {
291310,
},
["모루 부여"] = {
291312,
},
["옴훈 구출"] = {
291313,
},
["Free Ormhun - Give Anvil"] = {
291314,
},
["로봇 부품"] = {
291315,
291333,
291379,
291393,
291997,
},
["광기: 폭주하는 횡설수설"] = {
291317,
},
["환영 나가기"] = {
291330,
291611,
295020,
295021,
295250,
299193,
470890,
1235231,
1277447,
},
["진정시키기"] = {
291331,
295058,
332510,
340484,
345140,
360517,
369724,
401104,
410979,
439542,
446143,
455636,
467140,
1233868,
},
["광기: 불신"] = {
291337,
},
["Cosmetic - Falconer Aura"] = {
291340,
},
["광기: 피 들이키기"] = {
291341,
},
["Cosmetic - Altar Aura"] = {
291346,
},
["Staff Abilities (DNT)"] = {
291347,
},
["수정 놓기"] = {
291350,
369755,
369798,
371553,
1216952,
},
["Healer Abilities (DNT)"] = {
291352,
},
["Rogue Abilities (DNT)"] = {
291357,
},
["Stealth Rogue Abilities (DNT)"] = {
291358,
},
["염수석 채굴"] = {
291360,
},
["다중 형상변환"] = {
291362,
},
["영혼방랑자의 신성한 매개체"] = {
291371,
},
["청명의 빛"] = {
291374,
},
["건설 창: 천공 굴착기 1"] = {
291375,
},
["예비 부품 (25) 기여 - 천공 굴착기 1"] = {
291377,
},
["전쟁군주 시간여행 표지"] = {
291378,
1214658,
},
["암흑 구토"] = {
291382,
},
["[DNT] Boss Emote"] = {
291383,
},
["마력 전지 (1) 기여 - 천공 굴착기 1"] = {
291385,
},
["Hunter Abilities (DNT)"] = {
291388,
},
["다리우스 소환"] = {
291389,
291390,
292331,
},
["암흑의 분출"] = {
291394,
291400,
},
["알파 전선 당기기"] = {
291395,
294916,
},
["충전된 전선 광선"] = {
291397,
291404,
291456,
291459,
292921,
292922,
294960,
294962,
304484,
304486,
304490,
304491,
311328,
},
["충전된 전선 당기기 완료"] = {
291398,
},
["기괴한 작렬"] = {
291406,
},
["[DNT] Cosmetic - Falconer Take Off"] = {
291407,
},
["기괴한 작렬 오라"] = {
291408,
},
["암흑/기괴 지정"] = {
291409,
},
["기계 나무 갈매기"] = {
291410,
},
["기계 벌 갈매기"] = {
291414,
},
["기계 꼬마 갈매기"] = {
291415,
291418,
},
["암흑 탈진"] = {
291416,
},
["고대 뱃사람의 노래"] = {
291417,
},
["책 속으로 - 포기 주문"] = {
291419,
},
["암영 격류"] = {
291420,
291422,
291423,
291428,
291438,
409612,
409613,
409614,
409615,
409616,
1294023,
},
["코기 소환"] = {
291424,
},
["잔치 소환"] = {
291425,
},
["닭 소환"] = {
291426,
},
["땅벌 소환"] = {
291427,
},
["거북이 소환"] = {
291429,
},
["해파리 소환"] = {
291431,
},
["두꺼비 소환"] = {
291432,
},
["알파 전선 연결"] = {
291433,
},
["암영 잔재"] = {
291434,
},
["이성의 웅덩이"] = {
291435,
293072,
},
["단서 선택"] = {
291439,
},
["팔방미인"] = {
291442,
333910,
},
["동맹 종족: 잔달라 트롤"] = {
291443,
},
["충전된 전선 취소"] = {
291446,
},
["충전된 전선 불꽃"] = {
291448,
},
["탐사 채굴"] = {
291454,
297332,
300938,
},
["충전된 전선 투사체"] = {
291455,
291457,
292923,
294982,
304485,
304487,
304492,
304493,
311329,
},
["베타 전선 당기기"] = {
291458,
},
["베타 전선 연결"] = {
291461,
},
["흉포한 안장 생성"] = {
291466,
},
["Potion of Concealment (DNT)"] = {
291472,
},
["비전 불태우기"] = {
291474,
291475,
291476,
291477,
291479,
291480,
1222202,
},
["단장의 일격"] = {
291481,
},
["Gas Trap"] = {
291482,
},
["채취 중..."] = {
291485,
},
["[DNT] Summon Zelling's Boat"] = {
291487,
},
["[DNT] Cancel Exclusion Aura"] = {
291488,
},
["[DNT] Exclusion Aura"] = {
291489,
432096,
},
["녹슨 메카거미"] = {
291492,
},
["Ping - Kill Constructed Object (With Visuals)"] = {
291494,
},
["_JKL - Rez Trigger Test"] = {
291495,
},
["RTC 시작 - 노움 금고"] = {
291496,
296696,
},
["Death Event Manager"] = {
291497,
},
["Resurrect Sanity Energize"] = {
291498,
291499,
},
["[DNT] Ping Baine"] = {
291503,
291840,
291850,
291862,
291889,
292119,
},
["추가 행동: 방출"] = {
291505,
},
["선조의 인도"] = {
291508,
305138,
305140,
},
["Cosmetic - Bonfire Aura"] = {
291509,
},
["피의 진주"] = {
291510,
},
["Kill Credit - RTC Finished"] = {
291511,
},
["돌발톱이"] = {
291513,
},
["방황하는 영혼"] = {
291515,
},
["혜성이"] = {
291517,
},
["마더 보호"] = {
291518,
},
["마더 보호 취소"] = {
291519,
},
["Red"] = {
291520,
},
["Blue"] = {
291522,
},
["[DNT] Phase Prereq"] = {
291523,
},
["고철 덫"] = {
291524,
291552,
291554,
378041,
396650,
},
["Purple"] = {
291525,
},
["Green"] = {
291526,
},
["Yellow"] = {
291527,
},
["Orange"] = {
291528,
},
["Cosmetic - Wave Spawn"] = {
291529,
291539,
291612,
},
["Exit"] = {
291531,
},
["바오 시"] = {
291533,
},
["Remove Aura-Learn Special Recipes - The Beat Goes On (DNT)"] = {
291536,
},
["하늘빛 바람추적자"] = {
291537,
},
["속박 풀린 파도가오리"] = {
291538,
},
["Client Scene - Intro - Fade In/Out"] = {
291541,
},
["Spirit Sky Visual"] = {
291542,
},
["책 떠나기"] = {
291543,
},
["Zone Aura - Leave the Book"] = {
291546,
},
["봄의 영혼"] = {
291547,
},
["새끼 코르티크 무리벌레"] = {
291548,
},
["호박빛 쐐기벌레"] = {
291549,
},
["Add Key (DNT)"] = {
291550,
},
["가랄론의 새끼"] = {
291553,
},
["폭풍파괴"] = {
291558,
},
["고철 덫 폭발"] = {
291559,
396658,
},
["굶주린 새끼마귀"] = {
291560,
},
["행복이"] = {
291561,
439953,
},
["Cosmetic - Throw Flowers"] = {
291562,
},
["속박된 대지 소환"] = {
291563,
},
["로트로그 의상"] = {
291564,
},
["분해기로 도약"] = {
291569,
},
["단단히 잠김"] = {
291572,
},
["폭풍분쇄"] = {
291576,
},
["마크루라 사슬"] = {
291581,
},
["Confronting Bwonsamdi"] = {
291583,
},
["해방!"] = {
291584,
},
["황금 더미"] = {
291586,
434613,
434732,
434771,
434772,
434857,
434871,
437365,
437366,
447105,
451886,
452963,
452965,
452966,
452967,
452968,
452969,
452970,
452971,
457256,
457258,
457259,
1216297,
1227528,
1247249,
1282108,
},
["Inert Voodoo Mask Aura"] = {
291587,
},
["홀로그램화 서보"] = {
291589,
},
["다시 태어난 하티"] = {
291590,
292689,
},
["로봇 분해"] = {
291591,
},
["천둥 결속"] = {
291592,
292690,
},
["부두 가면 마법부여"] = {
291593,
},
["Ping Spirit"] = {
291594,
},
["기념품 삭제"] = {
291595,
},
["500S-가상공학 동력핵"] = {
291598,
},
["Client Scene - Dissolve Spell"] = {
291599,
},
["긴급 동력공급기"] = {
291600,
},
["Cosmetic Look Spell"] = {
291605,
},
["정신 세계 떠나기"] = {
291607,
},
["썬더 블러프 순간이동"] = {
291609,
},
["기념품 정화"] = {
291610,
471034,
},
["이륙!"] = {
291613,
},
["Client Scene - Blood Bolt 01"] = {
291614,
},
["[DNT] Credit - Report to Nathanos"] = {
291616,
},
["비즈모의 대박장"] = {
291617,
},
["[DNT] Credit - Don't Report to Nathanos"] = {
291618,
},
["황금의 도시"] = {
291619,
},
["재마법부여"] = {
291620,
},
["바다의 후예"] = {
291622,
},
["뱀장어 떼"] = {
291623,
291811,
291830,
291831,
},
["속도 개조"] = {
291625,
},
["Prototype Dummy Spell"] = {
291627,
},
["이쯤이야"] = {
291628,
291843,
},
["Client Scene - Intro - Teleport Player to Book Dungeon"] = {
291641,
},
["화폐 (10) 기여 - 개간 장치"] = {
291761,
},
["수정탑 방어"] = {
291768,
},
["건설 창: 비활성화된 개간 장치"] = {
291769,
},
["[DNT] Credit - Clue Found"] = {
291779,
},
["부두 가면 재마법부여"] = {
291781,
},
["환영에 조종당함"] = {
291782,
300686,
300689,
},
["Shift Phase Remove"] = {
291787,
292144,
},
["금고봇 열쇠"] = {
291788,
},
["녹슨나사 축음기"] = {
291789,
},
["검은색 정장 재킷 섬유"] = {
291797,
},
["호드 첩자"] = {
291798,
},
["귀빈실 침 뱉기"] = {
291803,
},
["위니프레드 브로네 경"] = {
291804,
},
["어둠의 주인 오플래너티"] = {
291805,
},
["그랜트 라자비"] = {
291806,
},
["Submit"] = {
291808,
},
["이벤트 초시계"] = {
291810,
304938,
},
["기계 (수리 가능)"] = {
291834,
},
["플라스마 보주"] = {
291835,
291915,
},
["난 가짜 비행 조련사"] = {
291836,
},
["플라스마 보주 소환"] = {
291837,
},
["비전 나노 무효화 유기성 산출 보호막"] = {
291838,
},
["[DNT] Horn"] = {
291841,
},
["[DNT] Event - Spawn Zelling"] = {
291842,
},
["정신결속자 제거"] = {
291844,
},
["[DNT] Event - Set Sail"] = {
291846,
},
["Sha Battle Pet AoE Dummy"] = {
291847,
},
["[DNT] Set Sail"] = {
291848,
291849,
},
["동력 필요"] = {
291853,
},
["마력 전지 교체"] = {
291854,
300431,
},
["구속당함"] = {
291855,
},
["수수께끼 풀이 수락"] = {
291857,
},
["[DNT] 편지 생성"] = {
291858,
},
["따라 그리기"] = {
291859,
291929,
291942,
291971,
291978,
453592,
},
["[DNT] Holding Letter"] = {
291860,
1285063,
},
["기계 간식 던져 주기"] = {
291863,
},
["마크루라 채광"] = {
291866,
},
["기계 간식"] = {
291869,
},
["수석땜장이 오버스파크 소환"] = {
291870,
291871,
298181,
},
["큐브 잡동사니"] = {
291872,
},
["비행 추진기 조정"] = {
291873,
},
["길라 크로스와이어 소환"] = {
291876,
291877,
},
["파동 작렬"] = {
291878,
},
["고고땜장학자 소환"] = {
291882,
291883,
291884,
291885,
291911,
291912,
291932,
291933,
291934,
292630,
},
["석실 입장 제3부"] = {
291886,
},
["좌측 사격"] = {
291887,
},
["[DNT] Create Key"] = {
291888,
},
["[DNT] Carry Derek"] = {
291890,
},
["Destroying"] = {
291891,
},
["Cosmetic: Point Mount Special"] = {
291892,
},
["By the Book - Story Event - Intro Scene Finale 01"] = {
291894,
},
["By the Book - Story Event - Intro Scene Finale 02"] = {
291895,
},
["By the Book - Story Event - Intro Scene Finale 03"] = {
291896,
},
["이성 흡수"] = {
291897,
291898,
295957,
306358,
307255,
},
["Kill Credit: Find Dorian's Location"] = {
291899,
},
["[DNT] Kill Credit Delay"] = {
291900,
291901,
},
["[DNT] Rumor Conversation"] = {
291902,
},
["[DNT] Hold Crate"] = {
291903,
322437,
365260,
1216276,
1231826,
1254814,
},
["8.2 Junkyard Dungeon - Lieutenant Bot Comsetics"] = {
291904,
},
["전방 사격"] = {
291905,
},
["우측 사격"] = {
291906,
},
["By the Book - Story Event - Locked Door Tried"] = {
291913,
},
["By the Book - Story Event - Big Room Entered"] = {
291923,
},
["아제라이트 광석"] = {
291924,
},
["광란 중"] = {
291926,
298473,
1262743,
1262744,
},
["골드린의 축복"] = {
291927,
},
["초강력 전격"] = {
291928,
291939,
292064,
292264,
292267,
},
["고철 뒤에 숨기"] = {
291931,
291937,
291940,
},
["우로보로스 흙먼지 구름 기본"] = {
291935,
},
["우로보로스 신비한 먼지 구름 기본"] = {
291936,
},
["자취"] = {
291938,
},
["집중 재생"] = {
291944,
1255966,
},
["첫 번째 관문 열기"] = {
291945,
},
["불꽃 배출"] = {
291946,
291949,
1219086,
1219087,
},
["구운 감자"] = {
291947,
},
["절망의 정수"] = {
291948,
},
["더해가는 짜증"] = {
291950,
},
["큐브 손상"] = {
291951,
295497,
296095,
},
["큐브 파괴"] = {
291952,
296096,
},
["고철 폭탄"] = {
291953,
302183,
302195,
302199,
419926,
419929,
419930,
419931,
1286942,
},
["우레바위 의상"] = {
291956,
},
["메카곤으로 순간이동 (안전함)"] = {
291957,
},
["Rumblerocks Spinner Outfit"] = {
291958,
},
["Set Sail Credit"] = {
291960,
},
["전자 난장판 투사기 폭발"] = {
291961,
},
["RP Credit"] = {
291962,
291963,
},
["은신 기술"] = {
291964,
},
["By the Book - Story Event - Viscous Sludges Slain"] = {
291965,
},
["폭발 도약"] = {
291967,
291972,
291973,
292020,
292022,
292031,
292035,
306001,
306004,
306010,
},
["불쾌한 독백"] = {
291974,
},
["산소가 풍부한 세포막"] = {
291977,
},
["안장 씌우기"] = {
291979,
291980,
291984,
291990,
297193,
443898,
443899,
},
["안전보증 순간이동기: 메카곤"] = {
291981,
291987,
},
["메카곤으로 순간이동 (글라이더)"] = {
291983,
},
["안전보증 비상 글라이더"] = {
291985,
},
["메카곤으로 순간이동 (산꼭대기)"] = {
291986,
},
["[DNT] Rope Lead"] = {
291988,
},
["연장통 운반"] = {
291989,
},
["[DNT] Neigh, You Shall Not Touch"] = {
291991,
},
["The Prison of Ink - Dungeon Controller"] = {
291992,
},
["The Prison of Ink - Dungeon Controller - Rune 01 Activated"] = {
291993,
},
["The Prison of Ink - Dungeon Controller - Rune 02 Activated"] = {
291994,
},
["The Prison of Ink - Dungeon Controller - Rune 03 Activated"] = {
291995,
},
["The Prison of Ink - Dungeon Controller - Rune 04 Activated"] = {
291996,
},
["시작 표지"] = {
291998,
},
["The Prison of Ink - Dungeon Controller - Spawn Red Slimes"] = {
292000,
},
["실제 경로"] = {
292002,
},
["물 분수대"] = {
292003,
},
["Kill Credit - Wrench Bot"] = {
292004,
292007,
},
["By the Book - Story Event - Skeleton Observed"] = {
292005,
},
["By the Book - Story Event - Ink Collected Progression"] = {
292006,
},
["By the Book - Story Event - Ink Collected"] = {
292008,
},
["By the Book - Story Event - Final Room Entered"] = {
292009,
},
["혈계약: 유혈 사태"] = {
292012,
292013,
},
["Kill Credit: Fog Ward 02"] = {
292014,
},
["Client Scene - Intro - Hide Player"] = {
292016,
},
["유령 사라짐"] = {
292019,
},
["광기: 천근 같은 다리"] = {
292021,
306579,
},
["[DNT] Ping Spectator"] = {
292023,
292024,
292036,
292037,
},
["By the Book - Story Event - Food Eaten"] = {
292028,
},
["Quest Credit"] = {
292030,
302671,
316857,
406300,
426034,
426094,
426130,
426149,
426166,
432018,
432023,
433196,
436874,
},
["칭찬"] = {
292044,
337842,
},
["AOE Kill Credit: Flame Turrets"] = {
292045,
},
["화염 포탑에 기여"] = {
292046,
},
["길니아스의 유산"] = {
292047,
313601,
},
["Play 8.1.5 IGC"] = {
292048,
},
["충전소에 기여"] = {
292049,
},
["천공 굴착기에 기여"] = {
292050,
},
["AOE Kill Credit: Charging Stations"] = {
292051,
},
["AOE Kill Credit: Drill Rigs"] = {
292052,
},
["고철 작업장 기술자 소환수 소환"] = {
292053,
},
["전사 장비"] = {
292059,
},
["기름 덫"] = {
292061,
},
["Phase: Robot Pests"] = {
292062,
},
["전초 기지"] = {
292067,
},
["제재소"] = {
292068,
},
["제련소"] = {
292069,
},
["대장간"] = {
292070,
},
["동료 협동 시작"] = {
292071,
},
["Injured Operative Credit"] = {
292073,
},
["Cosmetic - Carry Body"] = {
292076,
},
["Grease Trap Ping"] = {
292077,
},
["고철 로봇 제어기"] = {
292078,
},
["공동현상"] = {
292079,
292083,
292084,
416154,
416157,
},
["탐지"] = {
292080,
292081,
292082,
300172,
300335,
1223482,
1248122,
},
["기름 방울"] = {
292085,
},
["Summon Creature 01 (DNT)"] = {
292086,
},
["Center Rune Bunny - Cosmetic 01"] = {
292087,
},
["Summon Creature 02 (DNT)"] = {
292088,
},
["Summon Creature 03 (DNT)"] = {
292089,
},
["Summon Creature 04 (DNT)"] = {
292090,
},
["Center Rune Bunny - Cosmetic 02"] = {
292092,
},
["Center Rune Bunny - Cosmetic 03"] = {
292093,
},
["Center Rune Bunny - Cosmetic 04"] = {
292094,
},
["Choose Your Class (DNT)"] = {
292097,
},
["Cosmetic - Holy Channel"] = {
292098,
},
["Unable to Choose (DNT)"] = {
292099,
},
["[DNT] Credit - Device Destroyed"] = {
292101,
},
["전초기지 귀환석"] = {
292103,
},
["사냥꾼학살자 대포"] = {
292104,
310444,
},
["아서 트레이드윈드"] = {
292105,
},
["[DNT] See Meeting"] = {
292107,
296247,
},
["Collect Buff"] = {
292108,
},
["[DNT] Ping Spies"] = {
292110,
},
["순간이동: 토르가스트"] = {
292112,
},
["의식 회복"] = {
292113,
292580,
},
["희미하게 빛나는 상자"] = {
292114,
300337,
300344,
300345,
306850,
306851,
306852,
306853,
306854,
},
["애니메이션 도구 소환 해제"] = {
292118,
},
["왼쪽 불가"] = {
292122,
},
["오른쪽 불가"] = {
292123,
},
["아제라이트 감지"] = {
292124,
},
["암흑의 심연"] = {
292127,
},
["Cosmetic - Sacred Flames"] = {
292129,
},
["빛나는 생물체"] = {
292138,
295412,
},
["Follow Shaw"] = {
292145,
},
["놀라 복제 생성"] = {
292147,
},
["Play Scene ZDB"] = {
292153,
},
["Class Bombastic Move (DNT)"] = {
292157,
292160,
292161,
292163,
292165,
292168,
},
["독성 가시"] = {
292159,
292162,
292167,
298052,
},
["[DNT] Log Stalker Aura"] = {
292170,
292175,
},
["Turn In Circle Visual"] = {
292177,
354034,
355781,
378100,
408515,
431853,
473554,
1219337,
1257776,
1257779,
},
["Naga Ping"] = {
292184,
},
["[DNT] 통나무 추적기 오라"] = {
292185,
},
["광기: 나약한 정신의 도피"] = {
292186,
},
["호랑이 물풀"] = {
292187,
},
["Ping Tempestion"] = {
292188,
},
["정크브랫 변장"] = {
292189,
},
["Sludge Boss Cosmetic"] = {
292195,
},
["Class Appearance (DNT)"] = {
292196,
},
["자리 지키기"] = {
292198,
},
["호기심 많은 다람쥐 소환"] = {
292204,
},
["생체발광 구름"] = {
292205,
302135,
},
["아제라이트 광선"] = {
292206,
},
["아제라이트 광선: 4등급"] = {
292207,
},
["부적절한 행동"] = {
292208,
292209,
292210,
292211,
},
["[DNT] 목재 운반"] = {
292212,
},
["Escort Trigger"] = {
292213,
},
["나랄렉스 안 깨우기"] = {
292214,
},
["추종자 영입"] = {
292215,
299495,
300117,
},
["생명력 설정 (무작위 구간 15%-25%)"] = {
292219,
},
["[DNT] Dorian Randomizer"] = {
292221,
},
["타코 먹을 시간"] = {
292228,
},
["[DNT] Complete"] = {
292231,
292233,
292456,
297460,
297461,
418275,
420656,
467524,
1258849,
},
["생체전기 더듬이"] = {
292232,
292247,
297932,
305330,
305405,
305406,
},
["연안 폭발"] = {
292234,
},
["Client Scene - Outro - Spawn Avatar"] = {
292236,
},
["Boss 1 Stone"] = {
292239,
},
["곤충 혐오"] = {
292240,
},
["Avatar Spawn Cosmetic"] = {
292241,
},
["광기: 눈의 농간"] = {
292244,
},
["생체전기 파동"] = {
292245,
292246,
},
["Play RTC: Magni Meets MOTHER"] = {
292249,
292250,
292262,
295216,
295217,
},
["의식불명 취소"] = {
292251,
},
["Power Drain [DNT]"] = {
292252,
296385,
},
["섭취 가능"] = {
292253,
},
["핏팡울 생성"] = {
292254,
},
["넘쳐나는 어둠"] = {
292260,
292261,
},
["거북 등딱지 던지기"] = {
292263,
292287,
},
["제어장치 활성화 반응"] = {
292265,
},
["0단계 - 물 선택"] = {
292271,
},
["0단계 - 불 선택"] = {
292272,
},
["0단계 - 대지 선택"] = {
292273,
},
["Frost Bolt - Sound Test - (TEMP)"] = {
292275,
},
["Brush With Death - Trial Canceled"] = {
292276,
},
["Ride Vehicle Hardcoded"] = {
292280,
471444,
},
["Rescue Ping"] = {
292281,
292289,
},
["1단계 - 물 선택"] = {
292283,
},
["1단계 - 불 선택"] = {
292284,
},
["1단계 - 대지 선택"] = {
292285,
},
["1단계 - 선택 안 함"] = {
292286,
},
["[DNT] Chatty Arthur 01"] = {
292288,
},
["프로토콜: 99"] = {
292290,
},
["No Melee"] = {
292291,
},
["자신 피해 1%"] = {
292292,
},
["마일룬 신호"] = {
292296,
},
["2단계 - 선택 초기화"] = {
292298,
},
["[DNT] Chatty Arthur Force Cast 01"] = {
292299,
},
["Battle Ring Attacker Ping"] = {
292301,
297015,
312205,
},
["[DNT] Chatty Arthur 02"] = {
292302,
},
["[DNT] Chatty Arthur Force Cast 02"] = {
292303,
},
["[DNT] Chatty Arthur 03"] = {
292304,
},
["[DNT] Chatty Arthur Force Cast 03"] = {
292305,
},
["심해의 응시"] = {
292307,
305403,
},
["A Test of Quills - Rune 01 Active Cosmetic (DNT)"] = {
292308,
},
["심해의 죽음"] = {
292310,
293001,
},
["Tutorial (DNT)"] = {
292311,
292312,
292313,
292383,
292482,
292556,
292562,
296195,
299142,
300260,
303214,
303236,
303237,
303238,
316377,
316454,
316505,
316809,
},
["족장 소환"] = {
292314,
},
["족장이 가까이에 있음"] = {
292315,
},
["피 용해"] = {
292316,
324504,
},
["Client Scene - Outro - Setup"] = {
292317,
},
["By the Book - Outro - Trigger Roar"] = {
292318,
},
["By the Book - Outro - Avatar Formed"] = {
292319,
},
["혈계약: 혈투사"] = {
292320,
292321,
},
["혈계약: 망각"] = {
292322,
292323,
},
["작은 분해기 충격기"] = {
292325,
},
["Scrapper Zap Small Visual"] = {
292326,
},
["A Test of Quills - Miju Trial Cosmetic"] = {
292328,
},
["A Test of Quills - Blood Cosmetic"] = {
292329,
},
["드러스트 용기 놓기"] = {
292338,
},
["스탠리 부르기"] = {
292339,
},
["아직 비행기 없음"] = {
292341,
},
["[DNT] Summon Ulfar"] = {
292346,
},
["[DNT] Maintain Summon"] = {
292347,
292411,
292434,
294871,
324142,
463040,
1300724,
1300725,
},
["결정 형성"] = {
292351,
305291,
},
["자동충돌망치"] = {
292352,
292353,
292366,
292367,
297944,
},
["[DNT] Completion Visuals"] = {
292354,
292379,
},
["[DNT] Credit - Mission Started"] = {
292356,
},
["[DNT] Deplete Energy One-Shot"] = {
292357,
},
["[DNT] Positive Area Trigger"] = {
292358,
},
["아쿤다의 은총"] = {
292359,
292474,
},
["브원삼디의 은총"] = {
292360,
292380,
},
["파쿠의 은총"] = {
292361,
292463,
},
["공크의 은총"] = {
292362,
},
["킴불의 은총"] = {
292363,
292473,
},
["크라그와의 은총"] = {
292364,
292486,
},
["악몽 봉인"] = {
292365,
},
["Battle Ring Gang Defeated Credit"] = {
292369,
},
["파스칼-ㄷH오5 등록 상표 기계장치"] = {
292372,
},
["[DNT] Grant Energy, Summon Critter"] = {
292376,
},
["[DNT] Negative Area Trigger"] = {
292377,
},
["[DNT] Pretty Plant"] = {
292381,
},
["시나리오에서 제거"] = {
292382,
306688,
315326,
346586,
351065,
},
["[DNT] Credit - Mission Completed"] = {
292390,
},
["[DNT] Upside-Down Web"] = {
292397,
},
["[DNT] Upside-Down Bang"] = {
292398,
},
["[DNT] Upside-Down Turn In"] = {
292399,
},
["[DNT] Upside-Down Incomplete"] = {
292400,
},
["시나리오 진행 중"] = {
292401,
401255,
},
["[DNT] Bang Keys"] = {
292403,
},
["Kill Credit: Waygate Activated"] = {
292405,
},
["안코안 파도가오리"] = {
292407,
},
["뱀의 입맞춤"] = {
292409,
},
["왕꽃"] = {
292410,
},
["[DNT] Summon Wicker Beast"] = {
292412,
292435,
},
["8.1.5 Brawler's Guild - Boss - Spymaster - Clue Spawn 1. Cast"] = {
292413,
},
["[DNT] Ping Doggo"] = {
292416,
292452,
292453,
292454,
292455,
},
["아즈샤리 불뚝가오리"] = {
292419,
},
["[DNT] Area Trigger Aura"] = {
292420,
292430,
312900,
411778,
414049,
416558,
416813,
},
["[DNT] Enter Ping"] = {
292421,
},
["[DNT] Leave Ping"] = {
292422,
},
["진흙 뿌리"] = {
292423,
},
["바닷잎"] = {
292424,
},
["파도꽃"] = {
292425,
},
["[DNT] Start Ping"] = {
292428,
},
["시나리오에 추가"] = {
292429,
1286248,
},
["동작: 달리기/비행/수영/걷기/전력 질주 -> 서기"] = {
292432,
},
["시나리오 실패"] = {
292436,
},
["시나리오 중지"] = {
292438,
},
["Kill Credit: Find a Recipe"] = {
292440,
},
["피비린내"] = {
292441,
292442,
},
["기름 범벅"] = {
292443,
},
["약병 던지기"] = {
292446,
473642,
473644,
473647,
1224411,
1224412,
1224548,
1226530,
},
["Blue - Base"] = {
292447,
},
["Increment Jaina Flying Ship Stalkers [DNT]"] = {
292448,
},
["정의로운 독려"] = {
292460,
},
["건설 창: 천공 굴착기 퀘스트"] = {
292464,
},
["전투장 성소"] = {
292465,
},
["마법사 모자"] = {
292466,
},
["[DNT] Boat Stops"] = {
292471,
},
["건설 창: 경주로"] = {
292476,
},
["경주로에 기여"] = {
292477,
},
["예비 부품 (25) 기여 - 경주로"] = {
292478,
},
["마력 전지 (1) 기여 - 경주로"] = {
292479,
},
["충전된 고철사냥개 소환"] = {
292480,
294016,
},
["Construction - Gears Visual - Charging Station"] = {
292484,
},
["Kill Credit and Clone Events"] = {
292487,
293975,
},
["AOE Kill Credit: Racetrack Generator"] = {
292488,
},
["로아를 맞이하라"] = {
292492,
292751,
292752,
296451,
},
["대상으로 도약 - 미사용"] = {
292500,
},
["전투 방어장 생성"] = {
292502,
},
["Crate Defense Attacker Ping"] = {
292503,
},
["전투 방어장 성소 생성"] = {
292504,
},
["정화액"] = {
292507,
},
["Quest Ping [DNT]"] = {
292508,
},
["8.0 Carry Goblin Battery"] = {
292509,
},
["로켓발사단장 소환"] = {
292511,
292512,
},
["Mechagon - Weaponbuilder Minigame Tracking Aura"] = {
292513,
},
["Trigger Remove Batteries"] = {
292514,
},
["Trigger Remove Explosives"] = {
292515,
},
["Trigger Remove Cogs and Springs"] = {
292516,
},
["Trigger Remove Volatile Liquid"] = {
292517,
},
["Remove a Stack of Mechagon- Weaponbuilder Minigame Tracking Aura"] = {
292518,
},
["Trigger Cogs and Springs Visual"] = {
292519,
},
["톱니와 용수철 던지기"] = {
292520,
},
["Trigger Explosives Visual"] = {
292521,
},
["Trigger Batteries Visual"] = {
292522,
},
["Trigger Volatile Liquid Visual"] = {
292523,
},
["불안정한 액체 던지기"] = {
292525,
},
["Weapon Table Visual 1"] = {
292527,
},
["Weapon Table Visual 2"] = {
292528,
},
["Weapon Table Visual 3"] = {
292529,
},
["Mechagon - Weaponbuilder Minigame Skaggit - Comment Aura"] = {
292530,
},
["재료 C 필요"] = {
292531,
},
["재료 B 필요"] = {
292532,
},
["재료 A 필요"] = {
292533,
},
["재료 D 필요"] = {
292534,
},
["Start Conversation: Zandalari Start Accept"] = {
292535,
},
["놈리건의 유산"] = {
292536,
296926,
},
["Correspondence Collected Credit"] = {
292537,
292564,
},
["Mount Construction Tracking Quest 1"] = {
292538,
300599,
},
["Alliance Intro (DNT)"] = {
292539,
292798,
292831,
},
["[DNT] Elemental Channel Wind"] = {
292540,
},
["[DNT] Elemental Channel Log Carry"] = {
292541,
},
["오크 가면"] = {
292543,
},
["유랑객의 축제 초롱"] = {
292544,
},
["[DNT] Carry Metal Bars"] = {
292545,
},
["[DNT] Throw Barrel"] = {
292547,
300991,
},
["[DNT] Picked Anduin's Wrath"] = {
292550,
},
["[DNT] Picked Dawnsailor"] = {
292551,
},
["[DNT] Picked Tiffin's Melody"] = {
292552,
},
["[DNT] Picked The Lionheart"] = {
292553,
},
["아서의 말 듣기"] = {
292559,
292561,
292583,
},
["비극적인 통곡"] = {
292574,
},
["다른 관점"] = {
292577,
},
["모닥불이 가까이에 있음"] = {
292579,
},
["충전된 입자"] = {
292585,
},
["Cosmetic Energized"] = {
292588,
},
["Cosmetic Hologram Energized"] = {
292591,
},
["강철껍질"] = {
292592,
},
["훔친 마력"] = {
292597,
292605,
},
["[DNT] Name Ship Convo"] = {
292602,
},
["Ping Tess"] = {
292603,
296498,
296500,
296501,
296505,
},
["광기: 익사"] = {
292612,
},
["화폐 (20) 기여 - 천공 굴착기 도움말"] = {
292614,
},
["[DNT] Placeholder RTC"] = {
292615,
292616,
298475,
321981,
372733,
},
["On Second Quest Backup"] = {
292617,
},
["화폐 (1) 기여 - 천공 굴착기 도움말"] = {
292618,
},
["Reform FX"] = {
292619,
},
["천공 굴착기 완성"] = {
292620,
},
["동맹 종족: 쿨 티란"] = {
292621,
},
["Play RTC: [HIR] Hati's Rebirth Credit"] = {
292622,
},
["Play RTC: [HIR] Hati's Rebirth"] = {
292623,
},
["알라리아 소환"] = {
292631,
292632,
},
["알라리아 신호"] = {
292634,
},
["번개 투사체"] = {
292637,
292638,
},
["하티 재형성"] = {
292639,
292660,
},
["하티 영혼 변신"] = {
292642,
},
["BM Spec Confirmation Dialogue"] = {
292645,
},
["폭풍 빛구름"] = {
292648,
295157,
295812,
},
["하티 길들이기 예비"] = {
292651,
},
["빛구름 비"] = {
292652,
},
["Destroy Items (DNT)"] = {
292656,
},
["형성 중"] = {
292661,
359199,
},
["Leaky Gunpowder Barrel (DNT)"] = {
292662,
292674,
},
["형성됨"] = {
292665,
},
["광기: 노출증"] = {
292667,
},
["리켓의 특별 배송 물품"] = {
292671,
292672,
293066,
293069,
466453,
467787,
467788,
471522,
471530,
},
["화폐 (75) 기여 - 천공 굴착기 도움말"] = {
292676,
},
["천둥가죽의 나무망치"] = {
292677,
292686,
293076,
},
["Cancel Leaky Gunpowder Barrel (DNT)"] = {
292678,
},
["Delormi Teleport Cosmetic 01"] = {
292679,
},
["Delormi Teleport Cosmetic - Spawn Point"] = {
292680,
},
["Delormi Teleport Cosmetic 02"] = {
292682,
},
["Delormi - Shadowy Ghost Visual 01 (DNT)"] = {
292683,
},
["Delormi - Shadowy Ghost Visual 02 (DNT)"] = {
292684,
},
["Delormi - Shadowy Ghost Visual 03 (DNT)"] = {
292685,
},
["Delormi - Shadowy Ghost Visual 04 (DNT)"] = {
292687,
},
["무효화장"] = {
292693,
292695,
292719,
303141,
303848,
303850,
304374,
1256010,
1269640,
},
["소형로봇 방어막생성기 소환"] = {
292694,
292697,
},
["Summon Microbot Shielder - Aura - Cancel"] = {
292696,
},
["분노의 칼날"] = {
292705,
},
["Blue - V1"] = {
292706,
},
["Blue - V2"] = {
292707,
},
["Blue - V3"] = {
292708,
},
["Two Handed Mace Abilities (DNT)"] = {
292709,
},
["에너지 포화"] = {
292713,
368076,
368077,
368243,
},
["내 이름은 드루이드, 탐정이죠"] = {
292715,
292940,
},
["노란색 - 기본"] = {
292723,
},
["노란색 - V1"] = {
292724,
},
["노란색 - V2"] = {
292725,
},
["노란색 - V3"] = {
292726,
},
["붉은색 - 기본"] = {
292727,
},
["붉은색 - V1"] = {
292728,
},
["붉은색 - V2"] = {
292729,
},
["붉은색 - V3"] = {
292730,
},
["티탄분쇄자의 정수"] = {
292731,
},
["하티의 정수 소환"] = {
292732,
292762,
292787,
292789,
292791,
292793,
},
["Delormi Right Herself (DNT)"] = {
292735,
},
["[DNT] Brewing Storm"] = {
292737,
292738,
292739,
},
["고.난.이.도.모.드."] = {
292741,
292744,
292745,
292746,
292747,
292750,
292781,
292782,
292783,
292784,
292805,
292806,
296468,
296469,
297139,
297140,
},
["Maintained Summon Guardian - Delormi (DNT)"] = {
292743,
},
["Summon Guardian - Delormi (DNT)"] = {
292749,
},
["양손 철퇴 받기"] = {
292753,
},
["하티 소환 해제"] = {
292754,
},
["사냥용 소총 받기"] = {
292755,
},
["애완동물 대전 던전: 스트라솔름"] = {
292759,
302082,
},
["독수리의 눈의 정수"] = {
292761,
},
["Delormi Close Portal (DNT)"] = {
292765,
},
["A Stitch in Time - Delormi Mend Rift (DNT)"] = {
292766,
},
["제 때의 바느질 한 땀 - 델로르미의 시공의 실타래"] = {
292767,
},
["Create Delormi's Thread - (DNT)"] = {
292768,
},
["A Stitch in Time - Delormi's Synchronous Thread - Effect (DNT)"] = {
292770,
},
["엘레크의 천둥의 정수"] = {
292786,
},
["멧돼지 대포의 정수"] = {
292788,
},
["뱀의 이빨의 정수"] = {
292790,
},
["하티의 희생의 정수"] = {
292792,
},
["게 깨우기"] = {
292795,
},
["Delormi Cast Teleport Spell (DNT)"] = {
292796,
},
["Teleport to Caverns of Time - Cosmetic"] = {
292797,
},
["이동 연습 지연"] = {
292799,
},
["TUTORIAL (DNT)"] = {
292802,
292803,
299429,
},
["다른 플레이어 숨기기"] = {
292804,
447535,
1323026,
1323028,
1328516,
},
["Cancel Skull Aura"] = {
292807,
},
["기계시초기"] = {
292808,
303155,
},
["초시계 초기화"] = {
292809,
},
["게 대이동"] = {
292811,
},
["대이동 제거"] = {
292812,
},
["Sarah's Test 9.0 Missile"] = {
292813,
},
["Delormi - Cosmetic Aura (DNT)"] = {
292814,
},
["깃털이와 함께 비행"] = {
292819,
292827,
},
["Time Rift Cast - Beam"] = {
292820,
},
["뒤엉킨 정신"] = {
292826,
1216901,
},
["주입된 어둠"] = {
292828,
},
["End"] = {
292829,
293109,
},
["[DNT] Failsafe Rowboat"] = {
292830,
},
["[DNT] Rowboat Failsafe"] = {
292832,
292833,
},
["Portal Effect: Fate's End"] = {
292834,
},
["순간이동: A층"] = {
292835,
298271,
},
["순간이동: B층"] = {
292836,
},
["순간이동: C층"] = {
292837,
},
["순간이동: D층"] = {
292838,
},
["순간이동: E층"] = {
292839,
},
["순간이동: F층"] = {
292840,
},
["순간이동: 우두머리 A층"] = {
292842,
},
["순간이동: 우두머리 B층"] = {
292843,
},
["[DNT] Ship Blessing"] = {
292845,
},
["Seam Stress - Delormi Freed (DNT)"] = {
292851,
},
["도와주기"] = {
292853,
292854,
},
["Reprogramming Complete Credit"] = {
292855,
},
["Reprogramming Step Credit"] = {
292856,
},
["Seam Stress - Trigger Portal Rift"] = {
292861,
},
["Seam Stress - Abandon Spell"] = {
292862,
},
["[DNT] Phasing Dummy Aura"] = {
292864,
},
["네리 소환"] = {
292865,
301804,
301805,
},
["Home Sweet Home Ping"] = {
292869,
},
["무한한 변신"] = {
292871,
},
["Neri Ping"] = {
292872,
},
["수액괴물 공격"] = {
292873,
},
["수액괴물 대상 찾기"] = {
292874,
},
["수액괴물 지속효과"] = {
292876,
},
["푸른색 달팽이 소환"] = {
292877,
},
["Return to Main"] = {
292879,
},
["Debugging Complete"] = {
292881,
},
["Debugging Feathers"] = {
292882,
},
["고래상어 이빨"] = {
292883,
},
["장착"] = {
292885,
},
["입력 대기 중"] = {
292886,
},
["굶주린 수액괴물 소환"] = {
292887,
},
["뭉개버리기"] = {
292897,
297272,
},
["델타 전선 당기기"] = {
292905,
},
["NRG-100"] = {
292906,
},
["타락한 얼음 파편"] = {
292907,
},
["공허의 싸늘한 손길"] = {
292908,
},
["시스템 과부하!"] = {
292915,
474437,
},
["오류 37"] = {
292916,
},
["아무 키나 누르기"] = {
292917,
294076,
},
["델타 전선 연결"] = {
292918,
},
["캐시 제거"] = {
292919,
},
["시스템 재시작"] = {
292920,
},
["장식 - 책의 교훈"] = {
292924,
},
["Cosmetic Spirit Hold"] = {
292928,
},
["[DNT] Teleport: Stranglethorn Vale"] = {
292929,
},
["[DNT] Teleport: Un'goro"] = {
292933,
},
["[DNT] Kill Credit: Follow the Spirit"] = {
292934,
},
["Delormi - Teleport Player Home (DNT)"] = {
292936,
},
["암흑냉기의 대지"] = {
292939,
},
["Cosmetic Spirit Hold - Giant"] = {
292941,
},
["시공의 실타래"] = {
292946,
},
["도안: 시공의 실타래"] = {
292948,
},
["장식 - 비전 정신 집중"] = {
292949,
},
["Chris Test Repair"] = {
292951,
},
["[DNT] Teleport: Val'sharah"] = {
292953,
},
["토끼 환영"] = {
292954,
},
["[DNT] Teleport: Zuldazar"] = {
292955,
},
["불꽃놀이 환영"] = {
292956,
},
["처치 점수 - 혼돈의 소용돌이의 북"] = {
292959,
},
["공포증"] = {
292963,
299966,
302503,
},
["[DNT] Flag Tracking Quest"] = {
292967,
302859,
302863,
308236,
327078,
327079,
344139,
344141,
348442,
362556,
367037,
386172,
387546,
387958,
390535,
390536,
390538,
390539,
390544,
390545,
390547,
390549,
390551,
390553,
390595,
390598,
390600,
390601,
390603,
390604,
390605,
390606,
390607,
390608,
399693,
406027,
412509,
418513,
427188,
427305,
427317,
427463,
427466,
427482,
427483,
427650,
431630,
432323,
432825,
432827,
434965,
434966,
434967,
434968,
442539,
442800,
442906,
442910,
443731,
443748,
443749,
443751,
443752,
443753,
443754,
448395,
448396,
448397,
474659,
474662,
1218009,
1221192,
1240887,
1276764,
1278247,
1278248,
1282580,
1285939,
1285940,
1285941,
1285942,
1289835,
1289836,
1289837,
1289838,
1289839,
1289840,
1289841,
1289842,
1289843,
1289844,
1289845,
1289846,
1291675,
1302382,
1302383,
1306397,
1306398,
1306399,
1306400,
1306401,
1306402,
1306403,
1306404,
1306405,
1306406,
1306407,
1306408,
},
["Re-Energized OLD DELETE"] = {
292969,
},
["부정한 현신 - 등장"] = {
292973,
},
["Hysteria Exclusion Aura"] = {
292976,
},
["경기장에 물 쏟아내기"] = {
292978,
},
["힘 추적기"] = {
292979,
325852,
331565,
},
["느조스의 사도"] = {
292981,
292982,
307234,
307235,
},
["[DNT] Feed Direhorn"] = {
292983,
292988,
295503,
295598,
},
["깃털이 비행 경로"] = {
292984,
},
["[DNT] Add 250 Rep"] = {
292986,
},
["[DNT] Add 500 Rep"] = {
292987,
},
["원시 종족 생성"] = {
292989,
},
["[DNT] Intro Complete"] = {
292992,
},
["과거탐색 전서 생성"] = {
292995,
},
["폭주하는 분출"] = {
292996,
294957,
294963,
295076,
295079,
295414,
295416,
302145,
316307,
316308,
},
["네리 부르기"] = {
292997,
292998,
292999,
295268,
295269,
305307,
306847,
},
["Level 1 Aura"] = {
293002,
293533,
},
["Level 2 Aura"] = {
293003,
293538,
},
["Level 3 Aura"] = {
293004,
293539,
},
["Level 4 Aura"] = {
293005,
293540,
},
["Level 5 Aura"] = {
293006,
293541,
},
["밀착 수사"] = {
293009,
},
["Tap List: Force Cast Aura"] = {
293010,
351514,
352905,
},
["I Can Drain This Scraphound [DNT]"] = {
293011,
},
["차원문: 스톰윈드 대사관"] = {
293013,
1242136,
},
["무기고 상자"] = {
293018,
},
["아제로스의 영원한 선물"] = {
293019,
294650,
294653,
294655,
294951,
295872,
298080,
298081,
298278,
298279,
298280,
},
["화염심장의 정수"] = {
293020,
},
["빔 부르기"] = {
293021,
293213,
293243,
},
["포엔 부르기"] = {
293022,
293212,
293234,
},
["친구 선택"] = {
293023,
},
["오블레론 인내"] = {
293025,
298370,
298383,
303846,
308205,
347943,
352100,
},
["오블레론 인내 x2"] = {
293026,
},
["오블레론 인내 x3"] = {
293027,
},
["불굴의 수호물"] = {
293030,
296003,
296004,
296031,
296032,
299538,
299539,
299540,
299541,
299544,
310422,
310426,
},
["억제의 파동"] = {
293031,
296203,
300009,
300010,
},
["생명의 어머니의 기원"] = {
293032,
296213,
296214,
296220,
296221,
299510,
299511,
299512,
299513,
299520,
299521,
299943,
299944,
},
["메카곤의 심판"] = {
293033,
301013,
301014,
301017,
301018,
301019,
301057,
301074,
},
["수액괴물 당기기"] = {
293034,
293497,
},
["대상 먹기"] = {
293035,
},
["NRG-100 - 테슬라 코일"] = {
293038,
},
["따라가기"] = {
293039,
299719,
},
["달팽이 섭취됨"] = {
293040,
},
["Dragon Flying (DNT)"] = {
293043,
},
["부러진 막대기"] = {
293045,
},
["Shrines - Fixed Cosmetic Transition"] = {
293046,
},
["[DNT] Hatchling Growth Bar"] = {
293047,
},
["플레이어에게 가죽 주기"] = {
293049,
},
["무서워하는 다람쥐"] = {
293051,
},
["광란의 난타"] = {
293052,
},
["칼날 가시"] = {
293053,
374619,
},
["싸늘한 타액"] = {
293055,
392724,
},
["감지 알고리즘"] = {
293056,
294313,
},
["[DNT] Kill Credit: Play"] = {
293059,
},
["Swap Auras on Corpse"] = {
293060,
352912,
},
["에너지탄"] = {
293062,
360644,
385959,
448219,
1224809,
1242273,
},
["무너지는 벽"] = {
293063,
293064,
293065,
},
["도안: 천둥가죽의 나무망치"] = {
293067,
},
["수상한 동물 발자국"] = {
293071,
368125,
},
["도우미 NPC"] = {
293077,
},
["삐익!"] = {
293078,
},
["[DNT] Create Fruit"] = {
293079,
},
["[DNT] Kill Credit: Treat"] = {
293080,
},
["[DNT] AICast Pet"] = {
293082,
},
["아비아쉬 타기"] = {
293096,
},
["경주 참가"] = {
293103,
293324,
293374,
293375,
293376,
293377,
293378,
293379,
},
["차량 더 보기"] = {
293114,
293182,
293183,
293185,
},
["Build-a-pet - Summon unit 1"] = {
293120,
},
["Racetrack: Console 1 - Ride Aura"] = {
293122,
},
["Racetrack: Console 1 - Reverse Cast Ride Aura"] = {
293124,
},
["힘의 근원 북"] = {
293135,
},
["서브루틴: 오버클럭"] = {
293136,
},
["오버클럭됨"] = {
293142,
},
["무시무시한 통통 전차"] = {
293150,
},
["Remove Aura-Learn Special Recipes - Make Some Noise (DNT)"] = {
293161,
},
["Racetrack: Summoned Vehicle - Reverse Cast Ride Aura"] = {
293162,
},
["Racetrack: Vehicle - Ride Aura"] = {
293163,
},
["송사리 진공청소로봇"] = {
293171,
293172,
293178,
293303,
293547,
293556,
293773,
},
["무기고 강화 제거"] = {
293188,
},
["Start Tracing"] = {
293224,
},
["안광 2.0"] = {
293227,
293230,
293335,
293371,
},
["Exit Vehicle (Ping Summons)"] = {
293228,
},
["차량 내리기 (제어장치 1 - 순간이동)"] = {
293235,
},
["차량 내리기 (제어장치 1 - 세계 상태 초기화)"] = {
293236,
},
["송사리 저장고 소환"] = {
293249,
},
["바다에 닿은 거북이"] = {
293252,
},
["송사리 분류 수송관"] = {
293260,
},
["플레이어 대리 (제어장치 1)"] = {
293265,
343957,
},
["폭풍 정수"] = {
293271,
293280,
293283,
293284,
293285,
293295,
293297,
293300,
293366,
},
["차량 선택 진행 중"] = {
293318,
},
["플레이어 대리 (제어장치 2)"] = {
293327,
},
["플레이어 대리 (제어장치 3)"] = {
293328,
},
["플레이어 대리 (제어장치 4)"] = {
293329,
},
["플레이어 대리 (제어장치 5)"] = {
293330,
},
["플레이어 대리 (제어장치 6)"] = {
293333,
},
["플레이어 대리 (제어장치 7)"] = {
293334,
},
["플레이어 대리 (제어장치 8)"] = {
293336,
},
["Racetrack: Console 2 - Ride Aura"] = {
293337,
},
["Racetrack: Console 3 - Ride Aura"] = {
293338,
},
["Racetrack: Console 4 - Ride Aura"] = {
293340,
},
["Racetrack: Console 5 - Ride Aura"] = {
293341,
},
["Racetrack: Console 6 - Ride Aura"] = {
293342,
},
["Racetrack: Console 7 - Ride Aura"] = {
293343,
},
["Racetrack: Console 8 - Ride Aura"] = {
293344,
},
["Racetrack: Console 2 - Reverse Cast Ride Aura"] = {
293345,
},
["Racetrack: Console 3 - Reverse Cast Ride Aura"] = {
293346,
},
["Racetrack: Console 4 - Reverse Cast Ride Aura"] = {
293347,
},
["Racetrack: Console 5 - Reverse Cast Ride Aura"] = {
293348,
},
["Racetrack: Console 6 - Reverse Cast Ride Aura"] = {
293349,
},
["Racetrack: Console 7 - Reverse Cast Ride Aura"] = {
293350,
},
["Racetrack: Console 8 - Reverse Cast Ride Aura"] = {
293351,
},
["차량 내리기 (제어장치 2 - 순간이동)"] = {
293353,
},
["차량 내리기 (제어장치 3 - 순간이동)"] = {
293355,
},
["차량 내리기 (제어장치 4 - 순간이동)"] = {
293356,
},
["차량 내리기 (제어장치 5 - 순간이동)"] = {
293357,
},
["차량 내리기 (제어장치 6 - 순간이동)"] = {
293358,
},
["차량 내리기 (제어장치 7 - 순간이동)"] = {
293359,
},
["차량 내리기 (제어장치 8 - 순간이동)"] = {
293360,
},
["차량 내리기 (제어장치 2 - 세계 상태 초기화)"] = {
293363,
},
["차량 내리기 (제어장치 3 - 세계 상태 초기화)"] = {
293364,
},
["차량 내리기 (제어장치 4 - 세계 상태 초기화)"] = {
293365,
},
["차량 내리기 (제어장치 5 - 세계 상태 초기화)"] = {
293367,
},
["차량 내리기 (제어장치 6 - 세계 상태 초기화)"] = {
293368,
},
["차량 내리기 (제어장치 7 - 세계 상태 초기화)"] = {
293369,
},
["차량 내리기 (제어장치 8 - 세계 상태 초기화)"] = {
293370,
},
["경주 종료 (세계 상태)"] = {
293388,
},
["오색 최면"] = {
293404,
},
["1 레벨"] = {
293406,
430319,
448921,
461219,
1260938,
1260939,
1260940,
1286722,
},
["2 레벨"] = {
293407,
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
["3 레벨"] = {
293408,
430320,
448923,
461221,
1260946,
1260947,
1260948,
1286967,
},
["4 레벨"] = {
293409,
430321,
448925,
457771,
1260950,
1260951,
1260952,
1287584,
},
["5 단계"] = {
293410,
},
["Cancel Level Selection Auras"] = {
293411,
},
["테슬라 코일 1 파란색 - 지역"] = {
293415,
},
["충전 1"] = {
293417,
},
["A Savage Path Through Time: On Aura Removed Start Quest"] = {
293440,
},
["공허 정수"] = {
293454,
293461,
293514,
423686,
423689,
463767,
1233445,
1233475,
1266008,
},
["바다 정수"] = {
293455,
293459,
293464,
293465,
293468,
293475,
293478,
293488,
293489,
},
["테슬라 코일 2 - 지역"] = {
293457,
},
["충전 2"] = {
293460,
},
["테슬라 코일 3 - 지역"] = {
293466,
},
["충전 3"] = {
293471,
},
["테슬라 코일 4 - 지역"] = {
293476,
},
["Racetrack: Finish (Area Trigger)"] = {
293481,
},
["로켓 추진식 지옥 돌진"] = {
293482,
293595,
},
["경주로: 완주 (결과 확인)"] = {
293484,
},
["기절함!"] = {
293485,
316298,
316326,
},
["경주로: 완주 (1위)"] = {
293486,
},
["회오리전자 작렬"] = {
293491,
},
["갓 태어난 광신"] = {
293503,
},
["6 레벨"] = {
293508,
430323,
448927,
1260957,
1260958,
},
["악몽 발현"] = {
293509,
293517,
293701,
303585,
303609,
303610,
303612,
},
["생선 악취"] = {
293511,
},
["조화의 비물질변환"] = {
293512,
306393,
312058,
},
["경주로: 완주 (2위)"] = {
293515,
},
["경주로: 완주 (3위)"] = {
293518,
},
["경주로: 완주 (4위)"] = {
293520,
},
["경주로: 완주 (5위)"] = {
293521,
},
["경주로: 완주 (6위)"] = {
293522,
},
["경주로: 완주 (7위)"] = {
293523,
},
["경주로: 완주 (8위)"] = {
293524,
},
["조각난 루비"] = {
293527,
},
["표범의 날렵함"] = {
293529,
},
["모든 경주로 차량 소환 해제"] = {
293530,
},
["Friend Aura"] = {
293532,
},
["낚을 수 있는 부항 관"] = {
293537,
},
["분노질주 재충전"] = {
293548,
},
["어린 토르톨란 - 안녕"] = {
293552,
},
["전기 파도"] = {
293573,
293577,
293578,
293579,
},
["통통 전차 돌진"] = {
293574,
},
["난폭하게 휘두르기"] = {
293580,
341349,
},
["화염 흔적"] = {
293594,
},
["엘룬과 교감"] = {
293603,
},
["티탄의 불티"] = {
293613,
},
["분노의 정수"] = {
293614,
293615,
},
["자동 산소보급"] = {
293620,
},
["미끼 놓기"] = {
293637,
392470,
444903,
1221334,
1228291,
},
["실라스의 수송석"] = {
293642,
},
["불안정한 공명"] = {
293653,
293665,
},
["휘몰아치는 물"] = {
293656,
1245323,
1245328,
1245333,
1245382,
},
["불안정한 공명: 폭풍"] = {
293661,
},
["불안정한 공명: 바다"] = {
293662,
},
["불안정한 공명: 공허"] = {
293663,
},
["신경계 자율화"] = {
293664,
},
["잠식하는 불꽃"] = {
293666,
293830,
293835,
293839,
293841,
},
["눈 소환 해제"] = {
293668,
},
["파멸지뢰 폭발"] = {
293669,
},
["사슬칼날"] = {
293670,
},
["숨겨진 물고기 고글"] = {
293671,
293698,
293713,
293715,
293719,
293740,
293768,
293769,
293770,
293772,
303719,
303728,
},
["아탈그랄로 순간이동"] = {
293674,
},
["난파자 야영지로 순간이동"] = {
293675,
},
["자이발라로 순간이동 - 얼라이언스"] = {
293676,
},
["대규모 무역 거점으로 순간이동"] = {
293679,
},
["사슬톱 장갑"] = {
293680,
},
["네싱워리의 여행길로 순간이동"] = {
293681,
},
["로아의 정원으로 순간이동"] = {
293682,
},
["송곳니의 섬으로 순간이동"] = {
293684,
},
["예언자의 사원으로 순간이동"] = {
293686,
},
["거대한 봉인으로 순간이동"] = {
293687,
},
["무감발라로 순간이동"] = {
293688,
},
["전쟁야수 우리로 순간이동"] = {
293689,
},
["자이발라로 순간이동 - 호드"] = {
293690,
},
["제브아하리로 순간이동"] = {
293693,
},
["Play Movie"] = {
293695,
342162,
382634,
382711,
382714,
382715,
},
["사슬톱 장갑 무기 넣기"] = {
293706,
},
["Remove Gem Test"] = {
293707,
},
["저지할 수 없는 짹짹로봇"] = {
293711,
},
["긴걸음"] = {
293712,
},
["내부 발전기"] = {
293717,
293718,
},
["슈액세포 먹이 추적기"] = {
293775,
},
["Anodized Coilbearer Visual"] = {
293782,
304275,
},
["Ping for Collection"] = {
293783,
},
["[DNT] Turn Statue"] = {
293786,
},
["Mod Scale -15%"] = {
293787,
},
["롤러코스터 소리 - 느림"] = {
293788,
},
["롤러코스터 소리 - 중간 [취소 불가]"] = {
293789,
},
["롤러코스터 소리 - 빠름"] = {
293790,
},
["롤러코스터 소리 - 매우 빠름"] = {
293791,
},
["롤러코스터 소리 - 오르막"] = {
293792,
},
["롤러코스터 소리 - 한방 제동"] = {
293793,
},
["롤러코스터 소리 - 한방 출발"] = {
293794,
},
["실라스의 지속 치유 물약"] = {
293795,
},
["암흑의 타락"] = {
293796,
293924,
295155,
300709,
307516,
},
["롤러코스터 소리 - 모두 제거"] = {
293797,
},
["승리의 요새로 순간이동"] = {
293799,
},
["레드필드의 감시초소로 순간이동"] = {
293800,
},
["문양: 달라란의 총명함"] = {
293801,
},
["줄잔 폐허로 순간이동"] = {
293802,
},
["조발 폐허로 순간이동"] = {
293803,
},
["어두운 공동으로 순간이동"] = {
293804,
},
["Cancel Theramore Time Travelling [DNT]"] = {
293806,
},
["테라모어가 파괴되는 모습 보기"] = {
293807,
398925,
},
["마른숲 아치로 순간이동"] = {
293811,
},
["헌신한 자의 성역으로 순간이동"] = {
293812,
},
["그을린 모래 전초기지로 순간이동"] = {
293813,
},
["조각바위 항구로 순간이동"] = {
293815,
},
["보리크의 성소로 순간이동"] = {
293816,
},
["토르타카 피난처로 순간이동"] = {
293817,
},
["불페라 은신처로 순간이동"] = {
293818,
},
["위상 전환"] = {
293819,
304387,
385989,
441425,
1235601,
1247038,
},
["아쿤다의 사원으로 순간이동"] = {
293820,
},
["어디든 항구로 순간이동"] = {
293821,
},
["롤러코스터 소리 - 가파른 내리막 한방"] = {
293823,
},
["Gnomebot Coil Visual"] = {
293824,
},
["Overengineered Coilbot Visual"] = {
293825,
},
["Cancel Viewing Destruction [DNT]"] = {
293826,
398926,
},
["초강력 맹타"] = {
293827,
},
["슈액세포 1 먹이기"] = {
293828,
},
["Toa Spell Ping"] = {
293829,
},
["Double Vision Aura"] = {
293831,
294990,
294991,
},
["Lightning Orb Visual"] = {
293832,
},
["아크 보호막"] = {
293833,
},
["폭풍의 공간"] = {
293834,
293855,
},
["바다의 공간"] = {
293836,
293857,
},
["공허의 공간"] = {
293837,
293860,
},
["크라즐프라즈 전초기지로 순간이동"] = {
293842,
},
["진흙낚시꾼의 만으로 순간이동"] = {
293843,
},
["돌개바람 경비초소로 순간이동"] = {
293844,
},
["물가 벌목지로 순간이동"] = {
293845,
},
["교수형 집행지로 순간이동"] = {
293846,
},
["무역가의 야영지로 순간이동"] = {
293847,
},
["낙엽의 안식처로 순간이동"] = {
293848,
},
["아롬의 격전지로 순간이동"] = {
293849,
},
["매의 숲으로 순간이동"] = {
293850,
},
["Roller Coaster Sound - Dummy"] = {
293851,
},
["대인 다람쥐 활성화"] = {
293854,
},
["순찰병의 언덕마루로 순간이동"] = {
293856,
},
["대인 다람쥐"] = {
293861,
},
["크기 확대!"] = {
293862,
},
["Leaving Spell Ping"] = {
293863,
},
["대지모신과 교감"] = {
293864,
},
["파멸지뢰"] = {
293867,
},
["소형로봇 강화기 소환"] = {
293868,
293869,
},
["다리항구로 순간이동"] = {
293870,
},
["Summon Microbot Enhancer - Aura - Cancel"] = {
293871,
},
["조난자의 거점으로 순간이동"] = {
293872,
},
["해더포드로 순간이동"] = {
293873,
},
["강화장"] = {
293874,
293886,
},
["케닝스 오두막으로 순간이동"] = {
293875,
},
["놀윙턴 영지로 순간이동"] = {
293876,
},
["먼바다 사냥꾼 기지로 순간이동"] = {
293877,
},
["약탈의 항구로 순간이동"] = {
293878,
},
["돌주먹 감시초소로 순간이동"] = {
293879,
},
["나무언덕 전초기지로 순간이동"] = {
293880,
},
["무역풍 시장으로 순간이동"] = {
293881,
},
["경계의 언덕으로 순간이동"] = {
293882,
},
["기우는 빙하로 순간이동"] = {
293883,
},
["늑대 소굴로 순간이동"] = {
293885,
},
["갇힘"] = {
293892,
},
["롤러코스터 소리 - 내리막"] = {
293897,
},
["Slime Cosmetic"] = {
293898,
},
["가장자리 반짝임 초기화"] = {
293901,
},
["검과 방패 계승"] = {
293902,
},
["Sword and Shield Abilities (DNT)"] = {
293903,
},
["돌엄니 감시초소로 순간이동"] = {
293904,
},
["언덕머리 목초지로 순간이동"] = {
293905,
},
["무쇠망치 전망대로 순간이동"] = {
293906,
},
["바람내림 동굴로 순간이동"] = {
293907,
},
["전쟁송곳니 주둔지로 순간이동"] = {
293908,
},
["공포엄니 굴로 순간이동"] = {
293909,
},
["탐구자 언덕으로 순간이동"] = {
293910,
},
["댈린 요새로 순간이동"] = {
293912,
},
["맷돌 마을로 순간이동"] = {
293913,
293918,
},
["썩은여울로 순간이동"] = {
293914,
},
["브렌나담으로 순간이동"] = {
293915,
},
["마일든홀 꿀양조장으로 순간이동"] = {
293916,
},
["파도다리로 순간이동"] = {
293917,
},
["마력 누출"] = {
293921,
1219227,
1228079,
},
["고철왕"] = {
293922,
},
["[DNT] Auto-Complete"] = {
293927,
},
["공허분쇄"] = {
293931,
},
["과충전 중"] = {
293932,
328685,
328719,
},
["Inanis Spell Ping"] = {
293942,
},
["쿨 티라스: 소개 건너뛰기"] = {
293943,
},
["실라스의 번영 물약"] = {
293945,
293946,
},
["무기고 안에 있음"] = {
293950,
},
["나락석"] = {
293956,
294113,
294114,
},
["활력 증가"] = {
293958,
},
["활력 흡수"] = {
293960,
293961,
293962,
293963,
293964,
293966,
294008,
294010,
365426,
365439,
365441,
365446,
},
["충전된 고철로봇 소환"] = {
293972,
},
["가로쉬: 탈것 소환"] = {
293973,
},
["Base Choice (DNT)"] = {
293974,
},
["영혼 이벤트 - 가젤"] = {
293976,
},
["영혼 이벤트 - 초원타조"] = {
293977,
},
["영혼 이벤트 - 검독수리"] = {
293983,
},
["영혼 이벤트 - 코도"] = {
293984,
},
["비전 마법 계승"] = {
293987,
},
["Arcane Abilities (DNT)"] = {
293989,
},
["Rifle Abilities (DNT)"] = {
293993,
},
["고성능 로켓"] = {
293996,
294058,
294098,
303157,
304319,
396183,
466314,
473436,
473438,
473440,
},
["구도자의 음악 상자"] = {
294001,
},
["북 제작"] = {
294002,
294139,
294344,
},
["구도자의 노래"] = {
294003,
296057,
},
["원활한 출발"] = {
294004,
},
["트로그 방독면"] = {
294006,
},
["고성능 로켓 발사"] = {
294015,
},
["불안정한 활력"] = {
294017,
},
["트로그 보호모 1"] = {
294019,
300624,
},
["충전된 유해로봇 소환 (마이너스)"] = {
294021,
},
["충전된 고철로봇 소환 (마이너스)"] = {
294023,
},
["충전된 소형로봇 소환 (마이너스)"] = {
294024,
},
["석유 범벅"] = {
294025,
},
["기름 숨결"] = {
294026,
},
["광란의 일격"] = {
294029,
1217377,
},
["생명력 설정 (무작위 구간 75%-100%)"] = {
294030,
},
["불꽃 머리"] = {
294033,
},
["분노!"] = {
294036,
472335,
},
["왕실 치악룡"] = {
294038,
},
["딸깍딱지 집게발"] = {
294039,
},
["넬타리온의 둥지로 순간이동 (아제로스의 심장 시나리오)"] = {
294040,
295056,
295069,
},
["검과 방패 해제"] = {
294045,
},
["Reset Player (DNT)"] = {
294046,
},
["수호자 소환: 에본혼"] = {
294048,
},
["Cosmetic - Stunned Breakable"] = {
294049,
},
["Cosmetic - Stunned Breakable (Lower Visual)"] = {
294050,
},
["통통 폭발"] = {
294051,
},
["죽은 로봇"] = {
294054,
},
["에메랄드의 꿈길 밖으로 순간이동"] = {
294057,
},
["충전된 고철사냥개 소환 (마이너스)"] = {
294059,
},
["비행 쪼기"] = {
294061,
294064,
294073,
},
["충전된 고철로봇 소환 (정예 - 불꽃 머리)"] = {
294062,
},
["Enchants - Weapon - Bow - LIA"] = {
294066,
},
["Carrot Daggers Visual Aura"] = {
294067,
},
["맹독성 홍당무 숨결"] = {
294070,
},
["근접 마법 계승"] = {
294074,
},
["Magical Melee Abilities (DNT)"] = {
294075,
},
["Second Choice (DNT)"] = {
294077,
},
["캐시 제거!"] = {
294078,
},
["PvP Supply Drop Open - Horde Wins (Nazmir)"] = {
294079,
},
["시스템 재시작!"] = {
294080,
},
["PvP Supply Drop Open - Horde Wins (Stormsong)"] = {
294081,
},
["PvP Supply Drop Open - Horde Wins (Tiragarde)"] = {
294082,
},
["PvP Supply Drop Open - Horde Wins (Vol'dun)"] = {
294083,
},
["PvP Supply Drop Open - Horde Wins (Zuldazar)"] = {
294084,
},
["PvP Supply Drop Open - Alliance Wins (Nazmir)"] = {
294085,
},
["PvP Supply Drop Open - Alliance Wins (Stormsong)"] = {
294086,
},
["PvP Supply Drop Open - Alliance Wins (Tiragarde)"] = {
294087,
},
["PvP Supply Drop Open - Alliance Wins (Vol'dun)"] = {
294088,
},
["PvP Supply Drop Open - Alliance Wins (Zuldazar)"] = {
294089,
},
["근접 마법 해제"] = {
294090,
},
["어딜 보시는 거죠? 그건 제 잔상입니다만"] = {
294092,
},
["Paladin Abilities (DNT)"] = {
294093,
294149,
},
["당근 투사체"] = {
294094,
294095,
294099,
294102,
},
["마력 과잉"] = {
294096,
},
["NRG-100 - 주기적인 피해"] = {
294097,
},
["피가 뽑힘"] = {
294100,
},
["[DNT] Communing with Jani Clean-up"] = {
294106,
},
["금속 아귀"] = {
294107,
298894,
331548,
},
["수리검포"] = {
294108,
},
["충격 도약"] = {
294110,
294115,
},
["화산구 봉인"] = {
294116,
294118,
294125,
294132,
294595,
},
["원소의 돌"] = {
294117,
},
["첫 번째 존재의 면갑"] = {
294130,
},
["빨강팀"] = {
294136,
295934,
295935,
},
["오블레론 병기"] = {
294138,
362182,
},
["광기 주입"] = {
294140,
294141,
295026,
},
["힘의 근원: 표범의 날렵함"] = {
294142,
},
["X-995 메카냥"] = {
294143,
},
["성기사 기술 계승"] = {
294144,
},
["Third Choice (DNT)"] = {
294145,
},
["성기사 기술 해제"] = {
294146,
},
["공구로봇 대사"] = {
294147,
},
["Final Reset Player (DNT)"] = {
294150,
},
["텅 빈"] = {
294152,
},
["자신 지연 및 소환 1"] = {
294153,
},
["힘의 근원: 야수의 분노"] = {
294155,
},
["압도적인 공허함"] = {
294157,
294158,
},
["힘의 근원: 거북의 인내력"] = {
294161,
},
["마법부여 시험용 오라"] = {
294163,
},
["동작: 달리기/비행/수영 -> 걷기"] = {
294164,
},
["저주받은 힘"] = {
294165,
355062,
358260,
},
["현실로 향하는 차원문"] = {
294166,
},
["힘의 근원"] = {
294168,
1288077,
},
["치명 사격"] = {
294171,
336048,
355069,
},
["Meatball - Howl"] = {
294172,
},
["가공할 돌진"] = {
294173,
295932,
295933,
299481,
299493,
299614,
468884,
468904,
468912,
468926,
468929,
},
["공허로부터 각성"] = {
294176,
294191,
294196,
},
["불타는 앙금"] = {
294180,
294227,
},
["Spark - Visual Only"] = {
294181,
382460,
403653,
},
["굶주린 수액괴물 확인"] = {
294182,
},
["행동 단축바 칸 01"] = {
294184,
},
["누전 발생"] = {
294185,
297127,
297128,
},
["Jury - Swear In"] = {
294186,
294487,
},
["황혼 순간이동"] = {
294188,
},
["행동 단축바 칸 02"] = {
294189,
},
["행동 단축바 칸 03"] = {
294190,
},
["주문 배우기 칸 02"] = {
294192,
295573,
},
["메카냥 광선 표시기"] = {
294193,
},
["지팡이 기술"] = {
294194,
295658,
},
["굽이치는 감전"] = {
294195,
1229510,
},
["흑요석 세계파괴자"] = {
294197,
},
["은밀한 증기 분출"] = {
294198,
294201,
294212,
294215,
294267,
294270,
294272,
},
["해독의 약병"] = {
294202,
},
["수분 공급"] = {
294203,
365873,
1279690,
1280336,
1283404,
},
["물감 쏟기"] = {
294205,
295370,
},
["꼬마 네파리안"] = {
294206,
},
["짤랑이"] = {
294211,
},
["Dummy Aura Spell"] = {
294217,
},
["공허의 꿈"] = {
294218,
},
["Energy Cell Drained [NOT USED]"] = {
294223,
},
["도가니의 발구르기"] = {
294226,
294232,
294657,
},
["Portal Cosmetic"] = {
294229,
},
["도티"] = {
294231,
},
["전지 소진 확인"] = {
294233,
},
["보안탑 활성화"] = {
294235,
},
["어둠 엮기"] = {
294236,
},
["주황색 도색"] = {
294248,
},
["파란색 도색"] = {
294249,
406953,
},
["녹색 도색"] = {
294250,
318198,
406954,
},
["도둑맞은 부품 획득"] = {
294251,
},
["깜짝 육포"] = {
294253,
},
["충전된 불꽃석"] = {
294254,
},
["무쇠등뼈 프로토콜"] = {
294255,
294936,
294939,
294940,
294941,
294942,
294943,
294944,
295522,
},
["고무 공"] = {
294256,
294710,
294712,
295535,
295538,
},
["전기매듭 페즈"] = {
294257,
},
["Successful Remove Aura Visual [DNT]"] = {
294258,
294259,
294260,
294261,
296620,
},
["솟구치는 속도"] = {
294264,
338395,
},
["[DNT] Working"] = {
294268,
294269,
294528,
},
["끈적끈적한 바다민달팽이"] = {
294274,
},
["끈적끈적한 수달"] = {
294275,
},
["끈적끈적한 문어"] = {
294276,
},
["끈적끈적한 송곳니 청어"] = {
294277,
},
["끈적끈적한 뱀장어"] = {
294278,
},
["끈적끈적한 어둠사냥꾼"] = {
294279,
},
["끈적끈적한 소라게"] = {
294280,
},
["상자 운반 (노움)"] = {
294281,
},
["발톱 도약"] = {
294283,
294284,
294286,
},
["배심원단 - 반응"] = {
294285,
},
["[DNT] Suntouched"] = {
294287,
},
["할퀴는 폭풍"] = {
294288,
294289,
},
["폐기물 처리"] = {
294290,
294291,
1213148,
1213149,
},
["활력 획득"] = {
294295,
},
["비밀 양념"] = {
294296,
295694,
298397,
313174,
},
["변모"] = {
294297,
},
["VFX Test"] = {
294299,
1244408,
1246507,
},
["바지 훔치기"] = {
294300,
},
["그늘 걸음"] = {
294302,
294303,
294304,
294353,
294541,
294993,
295002,
297100,
363976,
},
["장갑 훔치기"] = {
294306,
},
["신발 훔치기"] = {
294307,
},
["훔친 방어구"] = {
294308,
},
["Generic Pet Trigger - 120s"] = {
294309,
},
["Battle Pet - Generic - Jump Charge"] = {
294310,
},
["발광 농어"] = {
294314,
},
["발광 장어"] = {
294318,
},
["발광 해파리"] = {
294319,
},
["고대 안식처로 순간이동"] = {
294321,
},
["Enchants - Weapon - Gun - LIA"] = {
294322,
},
["티살리 찾기"] = {
294323,
},
["초강력 드릴"] = {
294324,
1215409,
1215410,
},
["심술궂게 밀치기"] = {
294325,
},
["AI Clear Target"] = {
294330,
},
["활기의 정수"] = {
294331,
},
["톱니 작살"] = {
294338,
295188,
295189,
295241,
295295,
295405,
},
["원기의 정수"] = {
294340,
},
["조각 담그기"] = {
294348,
},
["불안정한 쓰레기"] = {
294349,
},
["파편 담그기"] = {
294350,
},
["선대 족장 소환"] = {
294352,
294357,
294358,
294359,
},
["Jury - Reaction - Interruption"] = {
294355,
},
["송사리 통조림"] = {
294360,
},
["고통의 파도"] = {
294362,
336262,
1248191,
},
["흔적 따라가기"] = {
294364,
294382,
315143,
},
["멜론"] = {
294368,
294370,
294379,
294419,
},
["Enchants - Weapon - Knife - Swords - LIA"] = {
294372,
},
["영혼화염"] = {
294375,
},
["과부의 독소"] = {
294376,
},
["재성장"] = {
294377,
294485,
315437,
},
["고대 타우렌 부적"] = {
294378,
},
["집으로 이끌기"] = {
294381,
295555,
},
["얼라이언스 글라이더"] = {
294383,
},
["호드 글라이더"] = {
294384,
},
["티살리의 말 듣기"] = {
294385,
294386,
294390,
},
["발광 연구 기록"] = {
294387,
},
["[DNT] Ping Direhorn - Place Bribe"] = {
294388,
},
["거미줄 폭탄"] = {
294391,
294398,
294403,
439838,
439990,
439992,
449804,
451609,
451610,
454316,
1219640,
},
["Grix Cosmetic Roar"] = {
294392,
},
["Zak'aal Cosmetic Roar"] = {
294394,
},
["[DNT] Dummy Periodic Self Ping - Check for Grass"] = {
294395,
},
["친수성"] = {
294396,
},
["[DNT] Dummy Periodic"] = {
294397,
},
["Enchants - Weapon - Fist - LIA"] = {
294400,
},
["불협의 탄막"] = {
294401,
294402,
294405,
},
["종착의 보주"] = {
294410,
},
["G99.99 땅상어"] = {
294420,
302861,
},
["Enchants - Weapon - Axe - LIA"] = {
294421,
},
["팽창하는 먹이"] = {
294422,
298372,
},
["팽창하는 먹이 폭발"] = {
294423,
},
["핏빛시선 끌기"] = {
294425,
294474,
},
["늑대인간 소환"] = {
294426,
301798,
},
["Kill Credit: Ma'haat Arm Open"] = {
294427,
},
["Enchants - Weapon - Mace - LIA"] = {
294428,
},
["Regrowing - Visual"] = {
294429,
},
["NPC Interact Aura"] = {
294433,
425841,
},
["Jury - Mumble Loop - Aura - Sound Only"] = {
294435,
},
["Burning Cosmetic"] = {
294436,
},
["화염 트림"] = {
294438,
},
["흉포한 살인자"] = {
294440,
},
["슈액세포 2 먹이기"] = {
294442,
},
["슈액세포 3 먹이기"] = {
294443,
},
["슈액세포 4 먹이기"] = {
294445,
},
["Judge - Gavel"] = {
294446,
},
["다가오는 늑대"] = {
294450,
},
["흔적을 따라"] = {
294452,
294457,
},
["위협 감지"] = {
294455,
294739,
294740,
401078,
},
["가시 그물"] = {
294456,
1250189,
1250191,
},
["비동기화"] = {
294458,
294478,
362313,
415863,
418619,
},
["끌려가는 중"] = {
294461,
317436,
},
["잠수모 기능 저하"] = {
294462,
},
["전리품 1"] = {
294463,
},
["전리품 2"] = {
294464,
},
["전리품 3"] = {
294465,
},
["전리품 4"] = {
294466,
},
["루퍼트 떠남"] = {
294476,
},
["분리된 망상"] = {
294477,
294483,
},
["톱날 장착"] = {
294486,
294703,
},
["대상 사용 가능"] = {
294489,
294490,
344516,
},
["위상의 모래"] = {
294493,
},
["Fight Start - Sound Only"] = {
294494,
},
["소요"] = {
294497,
294498,
391572,
},
["시간 훔치기"] = {
294499,
294500,
294502,
},
["군내털 새끼 소환"] = {
294501,
},
["고인 부패"] = {
294503,
294504,
},
["자연의 불길"] = {
294509,
294581,
294583,
294866,
},
["상인 소환"] = {
294512,
},
["Cancel NRG-100 Auras"] = {
294513,
},
["어둠의 틈새"] = {
294515,
299615,
473023,
473629,
473631,
},
["분출하는 악몽"] = {
294516,
},
["차원의 포효"] = {
294517,
},
["[DNT] Chained"] = {
294520,
294521,
326527,
326529,
342630,
},
["복장: 싸움꾼의 의복"] = {
294522,
294523,
},
["[DNT] Ball Visual"] = {
294524,
},
["흑요석 지원군"] = {
294525,
},
["얼라이언스 말"] = {
294529,
296275,
},
["퍼지는 사술"] = {
294530,
},
["영혼작렬 회오리"] = {
294533,
},
["PvP Rune Rejuv Visual"] = {
294534,
},
["재련된 정수"] = {
294536,
},
["이동 오라 - 플레이어 이동 시 취소"] = {
294538,
},
["이동 오라 - 플레이어 정지 시 취소"] = {
294539,
},
["\"무독성\" 윤활제"] = {
294540,
},
["추격!"] = {
294543,
},
["강인함!"] = {
294544,
},
["광기!"] = {
294546,
375359,
},
["이동 알림 시작"] = {
294547,
},
["스패너 폭풍"] = {
294554,
294556,
294558,
294559,
},
["유지: 에본혼"] = {
294555,
},
["[DNT] Hatchling Daily Tracking Quest"] = {
294560,
},
["수맥 탐지봉"] = {
294562,
344590,
348708,
},
["정신 고양"] = {
294565,
},
["PvP Rune Cooldown Reset Visual"] = {
294566,
},
["마일룬의 회복의 기운"] = {
294567,
},
["야수군주의 강철엄니"] = {
294568,
},
["야수군주의 전투늑대"] = {
294569,
},
["첫째 날"] = {
294570,
},
["흡수의 철퍼덩"] = {
294573,
},
["차원문 방 제어기"] = {
294574,
},
["균열걸음"] = {
294575,
294596,
294612,
294614,
344157,
347617,
347618,
347619,
347620,
350397,
360808,
360810,
1256011,
1269641,
},
["오블레론 가시"] = {
294578,
298363,
298379,
303842,
347944,
352102,
},
["하티 도약"] = {
294580,
},
["짜릿한 핥기"] = {
294582,
},
["역화!"] = {
294585,
},
["\"꿈을 이루는 원료\" 제거"] = {
294586,
},
["오블레론 가시 x2"] = {
294587,
},
["오블레론 가시 x3"] = {
294588,
},
["Boiling Cauldron Cosmetic - Zandalar"] = {
294589,
},
["오블레론 바람"] = {
294592,
298368,
298381,
303844,
347945,
358020,
},
["오블레론 바람 x2"] = {
294593,
},
["오블레론 바람 x3"] = {
294594,
},
["오블레론 부적"] = {
294597,
298369,
298382,
303845,
347946,
},
["전기 화염"] = {
294599,
294613,
298355,
},
["오블레론 부적 x2"] = {
294600,
},
["오블레론 부적 x3"] = {
294601,
},
["오블레론 찰나"] = {
294602,
298371,
298384,
303847,
347947,
},
["오블레론 찰나 x2"] = {
294603,
},
["오블레론 찰나 x3"] = {
294604,
},
["[DNT] Hold Spear"] = {
294605,
},
["변형 중"] = {
294606,
},
["죽음 웅덩이"] = {
294607,
294608,
294618,
294647,
295007,
298681,
308159,
},
["오블레론 맹독"] = {
294609,
298365,
298380,
303843,
347948,
358015,
},
["오블레론 맹독 x2"] = {
294610,
},
["오블레론 맹독 x3"] = {
294611,
},
["Blood Cosmetic"] = {
294615,
},
["Altering - TEST SPELL"] = {
294616,
},
["넬타리온의 둥지에서 순간이동 (아제로스의 심장 시나리오)"] = {
294621,
295059,
},
["싸움꾼의 해안 치유 물약"] = {
294622,
},
["소모품 생성"] = {
294624,
},
["싸움꾼의 민첩의 전투 물약"] = {
294625,
},
["싸움꾼의 힘의 전투 물약"] = {
294626,
},
["싸움꾼의 지능의 전투 물약"] = {
294627,
},
["수호자 소환 - 피를 부르는 화신"] = {
294628,
},
["수호자 소환 - 혈투사의 화신"] = {
294629,
},
["수호자 소환 - 망각의 화신"] = {
294630,
},
["시나리오 순간이동"] = {
294631,
},
["피를 부르는 화신"] = {
294632,
},
["망각의 화신"] = {
294633,
},
["혈투사의 화신"] = {
294634,
},
["Phase: Guards Pre-Rescue"] = {
294635,
},
["Phase: Guards Post-Rescue"] = {
294636,
},
["진홍빛 충격"] = {
294637,
},
["Cosmetic - Custom Spell 01 Loop Aura"] = {
294641,
},
["쓰레기훑이 청소부 소환"] = {
294644,
},
["투사 준비"] = {
294646,
},
["진동 발톱"] = {
294652,
},
["포획꾼 기계거미 - 도발"] = {
294654,
},
["[DNT] Completion Conversation"] = {
294656,
},
["거미 충격 받음"] = {
294661,
},
["거미 충격"] = {
294664,
294679,
},
["추방된 아라코아의 훈장"] = {
294666,
},
["깨어난 자들의 의회의 훈장"] = {
294671,
},
["하티 길들이기"] = {
294672,
},
["스팀휘들 유물 복원회의 훈장"] = {
294675,
},
["서슬추적자의 훈장"] = {
294678,
},
["서리늑대 오크의 훈장"] = {
294680,
},
["Boiling Cauldron Cosmetic - Kul Tiras"] = {
294682,
},
["눈부신 성장"] = {
294683,
},
["Cosmetic - Cauldron Fixed - Kul Tiras"] = {
294684,
},
["Game Object Force Cast"] = {
294690,
},
["골드린 소환 중"] = {
294691,
},
["깨끗한 멀록 양말 만들기"] = {
294692,
},
["공크의 제단"] = {
294694,
},
["방랑자의 축복"] = {
294695,
},
["아쿤다의 제단"] = {
294696,
},
["브원삼디의 제단"] = {
294697,
},
["킴불의 제단"] = {
294698,
},
["크라그와의 제단"] = {
294699,
},
["파쿠의 제단"] = {
294700,
},
["총독의 의회의 훈장"] = {
294702,
},
["웃는 해골 오크의 훈장"] = {
294704,
},
["샤타리 수호자의 훈장"] = {
294705,
},
["생기의 방패"] = {
294706,
},
["소라고둥 가져오는 중"] = {
294708,
},
["서리 징표"] = {
294711,
295284,
302588,
},
["8.2 Junkyard Dungeon - Damaged Bot Comsetics"] = {
294713,
},
["방귀대장 물고기"] = {
294714,
295297,
},
["독성 낙인"] = {
294715,
295285,
302589,
},
["방귀"] = {
294717,
},
["아제로스의 심장 주입"] = {
294718,
300948,
},
["병 속의 불가사의"] = {
294719,
294720,
356916,
356917,
},
["거북 등딱지 사용 가능"] = {
294721,
},
["반짝이는 보조 무기"] = {
294722,
},
["위조 동전"] = {
294723,
},
["[DNT] Empowering"] = {
294725,
315648,
315658,
315732,
},
["키메라 징표"] = {
294726,
294733,
294734,
294735,
},
["상호작용 (나바로그의 손 차량 소환)"] = {
294727,
},
["가치 있는 자 개종"] = {
294728,
},
["나바로그의 손"] = {
294729,
},
["차량 타기 - 나바로그의 손"] = {
294730,
},
["영웅 격전의 스트롬가드 대기열 등록"] = {
294731,
300241,
},
["밀도가 특히 높은 돌"] = {
294732,
},
["전지 동력"] = {
294744,
},
["마비 썰기"] = {
294745,
},
["Maw - Override Spell Power by AP"] = {
294747,
297099,
},
["악명 높은 전투원의 판금 장화"] = {
294748,
294749,
294750,
},
["악명 높은 전투원의 판금 건틀릿"] = {
294751,
294752,
294753,
},
["악명 높은 전투원의 판금 경갑"] = {
294754,
294755,
294756,
},
["악명 높은 전투원의 방패"] = {
294757,
294758,
294759,
},
["악명 높은 전투원의 판금 허리보호대"] = {
294760,
294761,
294762,
},
["악명 높은 전투원의 판금 손목보호대"] = {
294763,
294764,
294765,
},
["악명 높은 전투원의 커틀라스"] = {
294766,
294767,
294768,
},
["악명 높은 전투원의 갑판망치"] = {
294769,
294770,
294771,
},
["악명 높은 전투원의 마법단검"] = {
294772,
294773,
294774,
},
["악명 높은 전투원의 단도"] = {
294775,
294776,
294777,
},
["악명 높은 전투원의 장창"] = {
294778,
294779,
294780,
},
["악명 높은 전투원의 마법 홀"] = {
294781,
294782,
294783,
},
["악명 높은 전투원의 혼란의 철퇴"] = {
294784,
294785,
294786,
},
["악명 높은 전투원의 폭풍강철 파괴자"] = {
294787,
294788,
294789,
},
["악명 높은 전투원의 글새김 함"] = {
294790,
294791,
294792,
},
["악명 높은 전투원의 직감 지팡이"] = {
294793,
294794,
294795,
},
["악명 높은 전투원의 가죽 발보호대"] = {
294796,
294797,
294798,
},
["악명 높은 전투원의 가죽 건틀릿"] = {
294799,
294800,
294801,
},
["악명 높은 전투원의 가죽 다리보호구"] = {
294802,
294803,
294804,
},
["악명 높은 전투원의 가죽 허리보호대"] = {
294805,
294806,
294807,
},
["악명 높은 전투원의 가죽 손목보호대"] = {
294808,
294809,
294810,
},
["악명 높은 전투원의 쇠사슬 발보호대"] = {
294811,
294812,
294813,
},
["악명 높은 전투원의 쇠사슬 건틀릿"] = {
294814,
294815,
294816,
},
["악명 높은 전투원의 쇠사슬 다리보호구"] = {
294817,
294818,
294819,
},
["악명 높은 전투원의 쇠사슬 허리보호대"] = {
294820,
294821,
294822,
},
["악명 높은 전투원의 쇠사슬 손목보호대"] = {
294823,
294824,
294825,
},
["악명 높은 전투원의 활"] = {
294826,
294827,
294828,
},
["악명 높은 전투원의 명주 망토"] = {
294829,
294830,
294831,
},
["악명 높은 전투원의 명주 장화"] = {
294832,
294833,
294834,
},
["악명 높은 전투원의 명주 손모아장갑"] = {
294835,
294836,
294837,
},
["악명 높은 전투원의 명주 바지"] = {
294838,
294839,
294840,
},
["악명 높은 전투원의 명주 허리띠"] = {
294841,
294842,
294843,
},
["악명 높은 전투원의 명주 팔보호구"] = {
294844,
294845,
294846,
},
["불안정한 혼합"] = {
294847,
294856,
461756,
461760,
1246605,
},
["대지의 껍질"] = {
294849,
403681,
},
["눈에 띄지 않는 식물"] = {
294850,
},
["아군 호출"] = {
294851,
},
["침묵자"] = {
294852,
},
["식물 활성화"] = {
294853,
},
["대화 발동"] = {
294854,
296217,
296299,
},
["만개 작렬"] = {
294855,
294860,
},
["글씨의 미학 통달 - 원"] = {
294857,
},
["글씨의 미학 통달 - 사각형"] = {
294858,
},
["글씨의 미학 통달 - 삼각형"] = {
294859,
},
["Kill Credit: Keep feeding!"] = {
294861,
},
["기름 분수"] = {
294863,
340274,
340275,
340277,
340278,
396451,
},
["1온스 총알"] = {
294864,
},
["Dummy Self"] = {
294870,
},
["타오르는 혼합물"] = {
294872,
},
["[DNT] Summon Hatchling"] = {
294873,
317621,
},
["Lumber Mill Area Aura"] = {
294874,
},
["Tussel Tonks Arena Intro Conversation"] = {
294877,
301347,
306587,
},
["[DNT] Ping Direhorn: North"] = {
294878,
},
["Reset Last Aura Variable"] = {
294879,
},
["[DNT] Ping Direhorn: Central"] = {
294880,
},
["[DNT] Ping Direhorn: South"] = {
294881,
},
["[DNT] Digging"] = {
294883,
294885,
374521,
398733,
441900,
1304194,
},
["자이로 폭풍"] = {
294884,
294890,
300159,
300160,
},
["성가시게 시끄러운 멀록 뿔"] = {
294886,
},
["게걸먹보의 턱받이"] = {
294887,
294888,
294889,
294891,
},
["오작동 불꽃"] = {
294892,
294894,
294896,
300156,
},
["힘 방출기"] = {
294897,
},
["예비 부품 (25) 기여 - 천공 굴착기 2"] = {
294898,
},
["마력 전지 (1) 기여 - 천공 굴착기 2"] = {
294899,
},
["건설 창: 천공 굴착기 2"] = {
294900,
},
["톱날 활성화"] = {
294905,
},
["억제의 구슬"] = {
294906,
294907,
294908,
294909,
294910,
294912,
294919,
294920,
294922,
298292,
298418,
298419,
298420,
300012,
300013,
},
["[DNT] Interact Aura"] = {
294921,
},
["하티"] = {
294923,
},
["Enchants - Weapon - Glaive - LIA"] = {
294924,
},
["죽음의 령"] = {
294926,
294945,
294946,
295306,
295307,
300002,
300003,
},
["가중 사격"] = {
294927,
},
["이글거리는 이빨"] = {
294929,
294961,
},
["불안정한 마나진주"] = {
294930,
294935,
294965,
294979,
295003,
295004,
},
["크발디르"] = {
294937,
294973,
},
["[DNT] Ping Direhorn: Flower Nearby"] = {
294938,
},
["TEST - Altering (DNT)"] = {
294948,
},
["동력 보충"] = {
294949,
},
["마력 전지 내려놓기"] = {
294950,
294952,
},
["Aggro Radius Aura"] = {
294953,
},
["발군"] = {
294955,
},
["감마 전선 연결"] = {
294958,
},
["감마 전선 당기기"] = {
294959,
},
["생명의 령"] = {
294964,
294966,
294969,
294970,
294972,
300004,
300005,
302847,
},
["냄새나는 끈적한 덩어리"] = {
294967,
},
["Enchants - Weapon - Polearm - LIA"] = {
294968,
},
["[DNT] Validated Event Send"] = {
294971,
295096,
302818,
321027,
321030,
},
["도망치기"] = {
294974,
388103,
465224,
},
["도망치기 차단"] = {
294975,
},
["수액괴물이 가까이에 있음"] = {
294976,
},
["제 물건을 가져가세요"] = {
294978,
},
["고갈된 마력 전지 내려놓기"] = {
294981,
294983,
},
["수중 추진 장치"] = {
294985,
},
["해파리 잼"] = {
294986,
294994,
},
["예비 부품 내려놓기"] = {
294987,
294988,
},
["Enchants - Weapon - Staff  - LIA"] = {
294992,
},
["도가니"] = {
294996,
367706,
},
["도가니 종료"] = {
294997,
},
["고기 섭취"] = {
294998,
},
["피투성이 가로날도끼"] = {
295008,
295009,
},
["동작: 비행 -> 수영"] = {
295010,
},
["고기 분쇄"] = {
295013,
},
["금속머리 변장"] = {
295014,
},
["에펙시스 집중 결정"] = {
295017,
},
["자극제"] = {
295018,
},
["아제라이트 과다 노출"] = {
295019,
299990,
},
["응시"] = {
295022,
312493,
359624,
},
["덤불 연소기 9000"] = {
295028,
295030,
},
["나가"] = {
295031,
},
["디젤 분사"] = {
295032,
295034,
295035,
},
["대장장이 웅크리기"] = {
295033,
},
["[DNT] Pilot Boat"] = {
295036,
},
["운반 중"] = {
295038,
317297,
339364,
365923,
365939,
365946,
},
["충전된 날쌘발 소환"] = {
295039,
},
["다음 층"] = {
295040,
305481,
305494,
305626,
321251,
321274,
321673,
321678,
323473,
326313,
326322,
326360,
326362,
326367,
326368,
326369,
326370,
326371,
326372,
326373,
326374,
326412,
326413,
326420,
326421,
326422,
326423,
326424,
326425,
326427,
326428,
326650,
326651,
327128,
327129,
327632,
327633,
327634,
327635,
327636,
327637,
327638,
327639,
327640,
327641,
327642,
327643,
327644,
327645,
327665,
327666,
327667,
327668,
327669,
327670,
327671,
327672,
327678,
327679,
327681,
327682,
327684,
327685,
327686,
327687,
327688,
327689,
327690,
327691,
329186,
329188,
329190,
329191,
329194,
329195,
329196,
329198,
329199,
331222,
333006,
333007,
333008,
341213,
341231,
341234,
341703,
341704,
341705,
341706,
341707,
341708,
342673,
344019,
344020,
344237,
344238,
344250,
344251,
344252,
344253,
344254,
344255,
344258,
344259,
344260,
344261,
344262,
344263,
344264,
344265,
344268,
344269,
344270,
344271,
344272,
344273,
344274,
344275,
344276,
344277,
344278,
344279,
344280,
344281,
344282,
344283,
344284,
344285,
344286,
344287,
344288,
344289,
344290,
344291,
344293,
344294,
344295,
344296,
344297,
344298,
344299,
344300,
344367,
344368,
344369,
344370,
344371,
344372,
344373,
344374,
344605,
344728,
344842,
348341,
348342,
348343,
348344,
348345,
348346,
348347,
348348,
348690,
348951,
348952,
350338,
350660,
352019,
352021,
352022,
352023,
352025,
352026,
352028,
352029,
352030,
352031,
352032,
352034,
352035,
352036,
352038,
352039,
352040,
352041,
352042,
352043,
352044,
352045,
352046,
352048,
357742,
359580,
359630,
359631,
359632,
359633,
359634,
359635,
361867,
361870,
361871,
361872,
361874,
361875,
361876,
361877,
362232,
362236,
362237,
362238,
362239,
362240,
362241,
362242,
362243,
362244,
362245,
362246,
362247,
362248,
362249,
362250,
362251,
362252,
362253,
362254,
362255,
362256,
362257,
362258,
363788,
367372,
},
["운송 신호기 수리"] = {
295041,
},
["지옥 마력에 물든 용기"] = {
295042,
},
["무기 2"] = {
295043,
},
["초압축 바다 소환"] = {
295044,
296238,
424067,
424071,
},
["초압축 바다"] = {
295045,
},
["영생의 손길"] = {
295046,
295047,
295048,
295098,
295119,
295129,
295308,
298412,
298414,
298415,
298416,
299984,
299988,
},
["상처 회복"] = {
295052,
296708,
302868,
391310,
},
["Deep in the Core - Deepholm Arrival Credit"] = {
295060,
295061,
},
["마법 깃든 주사위"] = {
295062,
},
["두뇌 불가동"] = {
295064,
},
["주기적 기력 생성"] = {
295065,
299956,
306936,
319661,
322803,
},
["가공할 환상령"] = {
295067,
},
["풍족한 환상령"] = {
295068,
},
["환상령 증가"] = {
295070,
},
["막대한 환상령"] = {
295071,
},
["환상령 주머니"] = {
295072,
},
["환상령 가방"] = {
295073,
},
["Smash Pillar (DNT)"] = {
295074,
},
["Tesla Coil Visuals"] = {
295075,
},
["[DND] Hold Guild Pennant, Alliance"] = {
295077,
},
["환상령 구름"] = {
295080,
295081,
295083,
295085,
295095,
},
["그늘진 시야의 물약"] = {
295084,
307196,
},
["궁극의 억류"] = {
295086,
295089,
295100,
},
["[DNT] Ping Direhorn"] = {
295088,
295617,
},
["척추 난타"] = {
295090,
},
["[DNT] Ping Direhorn: Thrash Spine"] = {
295091,
},
["흐려진 생각"] = {
295092,
},
["포엔"] = {
295097,
295549,
},
["구멍 난 어둠"] = {
295099,
},
["볼진의 인간사냥꾼의 훈장"] = {
295101,
},
["예언자의 손의 훈장"] = {
295102,
},
["주사위 방해 공작"] = {
295109,
295150,
},
["교묘한 회피자"] = {
295110,
},
["[DNT] Flower"] = {
295111,
},
["눈부신 보상들"] = {
295112,
},
["반짝이는 칼날"] = {
295113,
},
["생명의 피 결정"] = {
295114,
309562,
},
["Thumper Thump - Big Add"] = {
295115,
},
["큰 벌레 소환"] = {
295116,
},
["오그리마 지하요새로 순간이동"] = {
295121,
295122,
295300,
},
["므르를이 가까이에 있음"] = {
295124,
},
["므르를 소환"] = {
295125,
},
["축소 후 재성장 (5초)"] = {
295126,
},
["흔들림 없는 정신"] = {
295127,
},
["위협 무력화"] = {
295128,
295130,
},
["드러난 활력"] = {
295131,
295134,
},
["소탕의 물결"] = {
295133,
295141,
},
["[DNT] Fire Bow at Target"] = {
295135,
},
["압도적인 탄막"] = {
295138,
295144,
295159,
296551,
298122,
298484,
},
["흑요석 입상"] = {
295139,
},
["타락 상태"] = {
295140,
},
["방패 팔찌"] = {
295145,
},
["Enchant Golem Ritual Buff (DNT)"] = {
295146,
},
["반사 장갑"] = {
295147,
},
["운송 중계장치 수리"] = {
295148,
},
["죽음을 넘어"] = {
295149,
},
["가게 주인 지원"] = {
295152,
},
["심연 장화"] = {
295154,
295167,
295221,
},
["세계맥의 공명"] = {
295160,
295186,
295206,
295208,
295209,
295210,
298606,
298607,
298609,
298611,
298628,
299334,
313310,
},
["광역 충격"] = {
295161,
},
["공포의 영역"] = {
295173,
},
["원한의 구속"] = {
295175,
295178,
},
["공허 반작용"] = {
295176,
432805,
},
["작살 제거"] = {
295180,
},
["기름 점화"] = {
295181,
},
["제거기 중계장치 해킹"] = {
295184,
},
["나락쥐 고삐"] = {
295185,
295187,
295190,
342780,
},
["건설 창: 화염 포탑 2"] = {
295191,
},
["건설 창: 화염 포탑 3"] = {
295192,
},
["깨지지 않는 서약"] = {
295193,
295198,
295199,
295245,
295608,
295638,
},
["건설 창: 화염 포탑 4"] = {
295194,
},
["건설 창: 화염 포탑 5"] = {
295195,
},
["건설 창: 화염 포탑 6"] = {
295196,
},
["건설 창: 화염 포탑 7"] = {
295197,
},
["Contribute Currency (100) - Flame Turret 2"] = {
295200,
},
["Contribute Currency (100) - Flame Turret 3"] = {
295201,
},
["Contribute Currency (100) - Flame Turret 4"] = {
295202,
},
["Contribute Currency (100) - Flame Turret 5"] = {
295203,
},
["Contribute Currency (100) - Flame Turret 6 [DNT]"] = {
295204,
},
["Contribute Currency (100) - Flame Turret 7 [DNT]"] = {
295205,
},
["제거기 운송 중계장치"] = {
295207,
},
["멀록 위협"] = {
295218,
},
["_JKL - Aura Stacking Test"] = {
295227,
},
["Spider Tank Tesla Coil Visuals"] = {
295230,
},
["_JKL - Aura Stacking Test - Summon"] = {
295232,
},
["_JKL - Aura Stacking Test - Button"] = {
295233,
},
["마력 집중"] = {
295246,
295248,
295251,
295252,
299335,
299337,
301476,
301478,
301749,
301752,
1293867,
1303967,
},
["나는 소라고둥"] = {
295247,
},
["착란의 영역"] = {
295249,
},
["집중의 눈동자 정수"] = {
295253,
298618,
298620,
298621,
298623,
},
["익사의 파도"] = {
295254,
295257,
295279,
295280,
},
["[DNT] Training"] = {
295255,
295256,
342539,
342542,
382105,
382107,
},
["집중된 아제라이트 광선"] = {
295258,
295261,
295262,
295263,
295264,
295272,
295273,
299336,
299338,
299564,
},
["비활성화된 야수로봇"] = {
295259,
},
["야수로봇 활성화"] = {
295265,
295266,
298600,
},
["강화 효과"] = {
295267,
338379,
},
["양수"] = {
295274,
},
["[DNT] Ping Direhorn: Accept"] = {
295275,
},
["양막 분출"] = {
295276,
298459,
},
["토르칼리의 은혜"] = {
295286,
},
["부정한 현신"] = {
295287,
},
["녹슨나사 맥주 냉장고"] = {
295288,
},
["고철 수류탄"] = {
295290,
295294,
295302,
298094,
298095,
299109,
299525,
299534,
299562,
},
["고둥 내려놓기"] = {
295292,
},
["영상 취소"] = {
295314,
449532,
453781,
1214020,
1217776,
1310045,
},
["Tesla Coil Beam Cosmetic (C to A)"] = {
295316,
295326,
},
["공허의 불꽃"] = {
295318,
1242815,
},
["승천 중"] = {
295319,
},
["Tesla Coil Beam Cosmetic (A to B)"] = {
295321,
},
["Kill Credit: Brinestone Shards collected"] = {
295322,
},
["무너진 정신"] = {
295327,
308340,
344662,
344663,
344664,
391090,
391092,
},
["[DNT] Ascension"] = {
295329,
},
["붉은십자군 전당으로 순간이동"] = {
295330,
449426,
},
["Book and Pen Visual"] = {
295331,
},
["분쇄의 반향"] = {
295332,
300817,
304829,
},
["저 너머의 어둠"] = {
295335,
298192,
},
["Small Tesla Coil Cosmetic Zap"] = {
295340,
},
["수호자 소환 - 피를 부르는 기록서"] = {
295344,
},
["수호자 소환 유지 - 피를 부르는 기록서"] = {
295345,
},
["한기 과잉"] = {
295348,
295415,
},
["Cancel All Phases (Encounter Reset)"] = {
295361,
},
["야수로봇 동력공급기"] = {
295362,
},
["고대 불꽃"] = {
295365,
295367,
295369,
295372,
295381,
299348,
299350,
303380,
369990,
375583,
},
["집중된 불길"] = {
295368,
295373,
295374,
295375,
295376,
295377,
295378,
295379,
295380,
295384,
299349,
299353,
302564,
},
["General Trigger (Override Points) (AE)"] = {
295385,
413171,
},
["철갑 서리발톱"] = {
295386,
},
["붉은허리 군마"] = {
295387,
},
["[DNT] Ritual Participation"] = {
295388,
295406,
296717,
},
["[DNT] Credit - Ritual of Ascension"] = {
295389,
},
["망각의 창"] = {
295391,
295392,
295393,
295394,
295395,
},
["Brush With Death - Scene Complete/Canceled (DNT)"] = {
295400,
},
["장어 꼬챙이"] = {
295402,
303788,
},
["대지의 보호막 충격"] = {
295407,
},
["은밀한 선물"] = {
295408,
295501,
295504,
295505,
295508,
295513,
297572,
},
["뱃사람의 수호물"] = {
295411,
295423,
296456,
},
["맹독 과잉"] = {
295417,
295421,
},
["순간이동: 골 코발"] = {
295424,
},
["먹물 돌연변이"] = {
295426,
295448,
295581,
295591,
296249,
296298,
296318,
296319,
296332,
296333,
296343,
296345,
296346,
296347,
296349,
296358,
296359,
296361,
296362,
296363,
296364,
296366,
296367,
296368,
296369,
296373,
296860,
},
["해방된 고뇌"] = {
295427,
295428,
295866,
},
["찰나의 활력"] = {
295430,
295431,
},
["공구로봇 탐지기"] = {
295434,
},
["작살 회수"] = {
295435,
},
["무차별적인 잠식"] = {
295440,
295962,
297668,
},
["정신의 끈"] = {
295444,
295480,
295495,
295498,
295537,
295539,
295550,
295642,
},
["환상통"] = {
295446,
295450,
295527,
296154,
467941,
468019,
},
["복장: 변치 않는 길의 방어구"] = {
295447,
},
["무리 변신"] = {
295449,
},
["Miju - Blood Bolt Cosmetic - Rune 01 (DNT)"] = {
295451,
},
["Miju - Blood Bolt Cosmetic - Rune 02 (DNT)"] = {
295452,
},
["Miju - Blood Bolt Cosmetic - Rune 03 (DNT)"] = {
295453,
},
["Miju - Blood Bolt Cosmetic - Rune 04 (DNT)"] = {
295454,
},
["도우미 NPC 2부"] = {
295455,
},
["마력 전지 (1) 기여 - 개간 장치"] = {
295456,
},
["자신 피해 25%"] = {
295457,
},
["A Test of Quills - Rune 02 Active Cosmetic (DNT)"] = {
295460,
},
["A Test of Quills - Rune 03 Active Cosmetic (DNT)"] = {
295461,
},
["A Test of Quills - Rune 04 Active Cosmetic (DNT)"] = {
295462,
},
["[DNT] Ping Direhorn: Milestone Complete"] = {
295463,
},
["복장: 끝없는 사냥의 쇠사슬갑옷"] = {
295464,
},
["[DNT] Grant Rep + Flag Tracking Quest"] = {
295466,
},
["Tarragrue Cosmetic"] = {
295467,
},
["Cancel Golem Ritual Aura (DNT)"] = {
295468,
},
["산의 왕"] = {
295470,
},
["복장: 안식 없는 꿈결속 전투장비"] = {
295471,
},
["크기 증가 40%"] = {
295472,
1271264,
},
["크기 증가 -30%"] = {
295473,
295565,
},
["A Test of Quills - Kill Credit Aura - Rune Cosmetics (DNT)"] = {
295474,
295476,
},
["크기 증가 35%"] = {
295475,
295564,
},
["[DNT] Juvenile Growth Bar"] = {
295477,
},
["귀환석 재사용 대기시간 제거"] = {
295478,
},
["A Test of Quills - Boss Kill Credit"] = {
295481,
},
["Golem Destroyed (DNT)"] = {
295483,
},
["A Test of Quills - Spawn Avatar of the Bloodguard (DNT)"] = {
295485,
},
["A Test of Quills - Spawn Avatar of Oblivion (DNT)"] = {
295489,
},
["A Test of Quills - Spawn Avatar of Bloodshed (DNT)"] = {
295490,
},
["A Test of Quills - Spawn Avatar of Sacrifice (DNT)"] = {
295491,
},
["Summon Avatar - Bloodguard (DNT)"] = {
295494,
},
["Golem Turns Evil (DNT)"] = {
295502,
},
["마크 치유"] = {
295514,
},
["Relearn Engineering Quests - Tool of the Trade (DNT)"] = {
295515,
},
["Relearn Inscription Quests - Tool of the Trade (DNT)"] = {
295516,
},
["탑 등반"] = {
295518,
305167,
320688,
320967,
},
["하티 닦기"] = {
295523,
},
["작렬포"] = {
295536,
295542,
295552,
295639,
295640,
299946,
299947,
300075,
302035,
302098,
302100,
314660,
314708,
},
["과거를 파헤치며 - 주이 잉크스프로켓 책 놓기"] = {
295551,
},
["영혼 군마"] = {
295556,
},
["크기 증가 -20%"] = {
295566,
},
["안전 지대"] = {
295569,
353117,
370481,
370482,
},
["검 및 방패 기술"] = {
295572,
},
["전기가 흐르는 알"] = {
295578,
295585,
},
["Stage 2 Area Trigger End [DNT]"] = {
295588,
},
["복장: 평온한 영혼결속 의복"] = {
295589,
},
["Stage 2 Area Trigger End Cancel [DNT]"] = {
295590,
},
["[DNT] Facing Straight"] = {
295592,
},
["[DNT] Facing Right"] = {
295593,
},
["[DNT] Facing Rear"] = {
295594,
},
["[DNT] Facing Left"] = {
295595,
},
["Mototender Egg Zap"] = {
295596,
},
["[DNT] Solar Beam at Beacon"] = {
295599,
},
["Begin Tutorial (DNT)"] = {
295600,
},
["서리충격 화살"] = {
295601,
295616,
295619,
295731,
},
["[DNT] Ping Statues"] = {
295603,
},
["Obliterate"] = {
295604,
},
["Scene Witnessed"] = {
295605,
295911,
296286,
},
["서리 화살"] = {
295606,
295621,
295702,
295704,
295718,
303401,
303756,
432151,
442636,
455058,
},
["깊은산호 주머니"] = {
295610,
},
["깊은산호 가스"] = {
295612,
},
["깊은산호 봉오리"] = {
295614,
},
["피지느러미의 격노"] = {
295625,
296415,
},
["나락 상자"] = {
295627,
295628,
295629,
295630,
},
["디버그 상자"] = {
295631,
},
["방패 착용"] = {
295646,
390587,
426047,
},
["주기적 - 레벨 변경 시 지역 오라 갱신"] = {
295648,
},
["허리띠 착용"] = {
295649,
},
["격노 중첩 취소"] = {
295650,
295651,
},
["농도"] = {
295652,
},
["Choose Sword or Staff (DNT)"] = {
295653,
},
["둔기 받기"] = {
295656,
},
["마법의 지팡이 받기"] = {
295657,
295659,
},
["지역으로 돌아가기"] = {
295660,
},
["휘장 착용"] = {
295661,
},
["장갑 착용"] = {
295662,
},
["Create Haste Rune Buff Area Trigger"] = {
295663,
},
["무기 3개 선택"] = {
295665,
},
["느조스의 불타는 환영"] = {
295666,
300261,
305075,
},
["영혼 흡수 중"] = {
295672,
300312,
307589,
},
["비전 지팡이 받기 지연됨"] = {
295673,
},
["비전 지팡이 받기"] = {
295674,
},
["약탈품 생성"] = {
295683,
},
["소총 받기 지연됨"] = {
295684,
},
["소총 받기"] = {
295685,
},
["마법봉 받기 지연됨"] = {
295686,
},
["마법봉 받기"] = {
295687,
},
["지원 기술"] = {
295688,
},
["도끼 받기 지연됨"] = {
295691,
},
["도끼 받기"] = {
295692,
},
["Shadowy Ghost Visual (Red)"] = {
295713,
},
["빗장 지른 강철"] = {
295716,
},
["차원문 이동 제한"] = {
295721,
},
["가열로 잠금 해제"] = {
295726,
297321,
},
["초압축 바다 낚시"] = {
295727,
},
["심장의 가열로"] = {
295728,
305161,
305229,
305230,
305231,
305232,
305233,
316858,
},
["상자 생성"] = {
295729,
295823,
296159,
296313,
310973,
430237,
454408,
469461,
},
["황금 우상"] = {
295732,
},
["전투 방식 변경"] = {
295739,
},
["역할 변경"] = {
295740,
},
["강화된 무의 보호막"] = {
295746,
300015,
300016,
},
["무효화 발전체"] = {
295747,
295748,
295844,
295845,
295846,
296000,
297384,
298281,
298282,
298284,
467233,
467286,
467287,
467289,
467291,
},
["무의 보호막"] = {
295749,
295750,
295842,
296061,
300018,
300020,
},
["암초 광증"] = {
295752,
},
["일일 마무리 추적 퀘스트"] = {
295753,
},
["정화자의 불꽃"] = {
295754,
295755,
300707,
316599,
},
["쉬지 않는 진척의 동력"] = {
295756,
295783,
295785,
295787,
295788,
295828,
295898,
295899,
295900,
295901,
295927,
299359,
299360,
299361,
299364,
},
["Flag Quest Complete: Jewel of the Tides (H) (55578) (DNT)"] = {
295757,
},
["Flag Quest Complete: Cracking the Surface (H) (55579) (DNT)"] = {
295758,
},
["Flag Quest Complete: High Prospect (H) (55580) (DNT)"] = {
295759,
},
["Flag Quest Complete: Sun-Speckled Dunes (A) (55581) (DNT)"] = {
295760,
},
["핀리 므르글턴 경 소환"] = {
296410,
296411,
},
["Flag Quest Complete: Not All That Glitters (A) (55582) (DNT)"] = {
295761,
},
["가속의 동력"] = {
295762,
},
["Flag Quest Complete: Out With the Old (A) (55583) (DNT)"] = {
295763,
},
["치명타 및 극대화의 동력"] = {
295764,
},
["Flag Quest Block: Shrine of Storms Block (A) (DNT)"] = {
295765,
},
["특화의 동력"] = {
295767,
},
["Flag Quest Block: Shrine of the Eventide Block (A) (DNT)"] = {
295768,
},
["Flag Quest Block: Shrine of the Sea Block (A) (DNT)"] = {
295770,
},
["Flag Quest Block: Shrine of the Dawning Block (H) (DNT)"] = {
295771,
},
["Flag Quest Block: Shrine of the Sands Block (H) (DNT)"] = {
295772,
},
["질문하기"] = {
295773,
295775,
295776,
295816,
295826,
295827,
468124,
1215711,
1242675,
1244409,
1244418,
1263291,
1281995,
1295002,
1295242,
1295250,
1295326,
1322965,
},
["Flag Quest Block: Shrine of Nature Block (H) (DNT)"] = {
295774,
},
["해저의 창"] = {
295779,
295799,
295808,
},
["결투 이벤트 시작"] = {
295780,
},
["Kyrian Prisoner - Visibility and Conversation"] = {
295782,
305478,
},
["Post TRC Conversation"] = {
295784,
},
["[DNT] Beam Tracker"] = {
295789,
},
["[DNT] Beam Tracker Cancel"] = {
295790,
},
["반전"] = {
295791,
304872,
394584,
396011,
1296195,
},
["Alliance Introduction (DNT)"] = {
295792,
},
["맹독성 피"] = {
295796,
},
["[DNT] Beacon Participation"] = {
295797,
295798,
},
["Frozen Blood Energize"] = {
295800,
},
["UI 숨기기 이전"] = {
295801,
},
["[DNT] Credit - Beacon 01"] = {
295802,
},
["Frozen Blood Power Burn"] = {
295803,
},
["맹독성 피 충전"] = {
295804,
},
["맹독성 피 마력 연소"] = {
295805,
},
["컷신 취소됨, 모든 트리거 발동"] = {
295806,
},
["빛구름 웅덩이"] = {
295809,
},
["Corroded Coilbearer Visual"] = {
295813,
},
["이성 분열"] = {
295814,
295815,
295817,
295819,
295821,
295829,
295831,
295908,
295909,
301068,
301106,
301112,
301113,
},
["충격 번개"] = {
295818,
396313,
},
["Corroded Coilbot Visual"] = {
295820,
},
["전도성 파동"] = {
295822,
},
["Post Intro Conversation"] = {
295824,
},
["굽이치는 전류"] = {
295825,
298413,
298421,
303440,
303441,
305048,
305857,
307167,
307224,
448249,
456027,
},
["빛의 화로"] = {
295833,
338707,
338709,
},
["응축된 생명력"] = {
295834,
295836,
295837,
295838,
295839,
295892,
299312,
299313,
299314,
299315,
299354,
299357,
302352,
},
["아제라이트 가시"] = {
295835,
295856,
302555,
},
["아제로스의 수호자"] = {
295840,
295841,
295843,
295855,
299355,
299358,
300091,
300566,
302335,
302337,
303347,
303349,
},
["Post Grizzek Conversation"] = {
295847,
},
["[DNT] Credit - Beacon 02"] = {
295848,
},
["[DNT] Credit - Beacon"] = {
295849,
},
["Post Iggy Conversation"] = {
295853,
},
["탈피된 껍질"] = {
295858,
305066,
},
["파괴전차 속도"] = {
295859,
296979,
},
["Ghost Chains (DNT)"] = {
295864,
},
["파괴전차 무기"] = {
295865,
304865,
},
["아제라이트 폭발물"] = {
295867,
295869,
295870,
},
["A Test of Quills - Update Interactions"] = {
295868,
},
["호위 경비병"] = {
295876,
},
["Summon Bag of Cloth (DNT)"] = {
295880,
},
["Risen Ghoul Self Dummy Passive"] = {
295881,
},
["은신의 토템"] = {
295885,
},
["Kyrian Escort - Visibility and Conversation"] = {
295886,
},
["Intro - Neri Go Home"] = {
295890,
},
["네리 종료"] = {
295891,
},
["[DNT] Push Scarab Loot"] = {
295905,
},
["고대의 폭풍우"] = {
295907,
295916,
295920,
295921,
296341,
296342,
300307,
},
["Play Scene Meet Other Faction (Horde)"] = {
295910,
},
["Ping Chromie"] = {
295913,
},
["[DNT] Emerge"] = {
295917,
296603,
315358,
317432,
410131,
455650,
1213245,
1314959,
1314992,
},
["쥐다!"] = {
295929,
295930,
},
["Cancel Conversationl [DNT]"] = {
295936,
295937,
296494,
296496,
298342,
298464,
303676,
},
["초토화 광선"] = {
295939,
296043,
303246,
},
["선견자의 교훈"] = {
295948,
},
["반짝껍질 체액"] = {
295949,
},
["Warlords Timewalking Marker"] = {
295950,
},
["[DNT] Wave Event Participation"] = {
295955,
295956,
},
["[DNT] Credit - Seal the Tomb"] = {
295958,
},
["지역 정화"] = {
295960,
386635,
412601,
},
["Twilight Credit"] = {
295961,
296242,
},
["바스러지는 아이기스"] = {
295963,
298391,
308204,
},
["기묘한 독기"] = {
295965,
295967,
298393,
308201,
},
["Killing Time - Begin Boss Fight (DNT)"] = {
295968,
},
["보호의 환상령"] = {
295969,
295971,
},
["원정대 자이로콥터 - 시작에서 내리기"] = {
295972,
},
["Piercing Gaze of N'Zoth [DNT]"] = {
295975,
},
["Brush With Death - Scene Begin Setup (DNT)"] = {
295977,
},
["아제로스의 메아리"] = {
295978,
295980,
},
["Brush With Death - Client Scene Cover Spell (DNT)"] = {
295979,
},
["Remove Summon Aura [DNT]"] = {
295981,
},
["Remove Taxi Aura [DNT]"] = {
295986,
},
["통통 전차 나사"] = {
295989,
295990,
},
["막대한 힘"] = {
295991,
355802,
},
["Starting [DNT]"] = {
295993,
},
["Kill Credit: Chum collected"] = {
295996,
},
["외곬의 왕관"] = {
295997,
308203,
},
["외곬"] = {
295998,
},
["부식성 착란"] = {
295999,
296014,
296015,
},
["원정대 자이로콥터 - 끝에서 내리기"] = {
296002,
},
["붉은용군단의 축복"] = {
296008,
297204,
},
["비행 경로 타기"] = {
296009,
447077,
463681,
463697,
},
["[DNT] Fire Effect"] = {
296010,
313235,
},
["날뛰는 공포증"] = {
296012,
296018,
296021,
296022,
302504,
},
["[DNT] Fire Tracker"] = {
296013,
},
["[DNT] Ship Burned"] = {
296016,
296058,
},
["Seam Stress - Delormi Freed Phase Aura (DNT)"] = {
296020,
},
["초토화 파동"] = {
296025,
},
["비 오는 날씨"] = {
296026,
},
["수정 재충전"] = {
296027,
},
["정복자의 공세"] = {
296033,
296438,
},
["정의의 집정관"] = {
296034,
296441,
},
["병기 소환"] = {
296035,
296440,
339717,
},
["수호의 껍질"] = {
296036,
296038,
296104,
299542,
310425,
310442,
310443,
312130,
313001,
},
["정복의 휩쓸기"] = {
296040,
296437,
},
["Step 1 Move 1 (grudging)"] = {
296041,
},
["Step 1 Move 1 (Diplomatic) [DNT]"] = {
296044,
},
["Step 1 Move 1 (Prideful) [DNT]"] = {
296045,
},
["Step 1 Move 1 (Warning) [DNT]"] = {
296046,
},
["끝없이 치솟는 파도"] = {
296050,
296059,
296062,
296065,
296067,
299514,
299515,
299516,
299517,
299523,
299878,
299879,
},
["Reuse"] = {
296052,
349124,
394533,
395149,
396240,
408169,
414369,
473970,
474567,
},
["정의의 초석"] = {
296053,
},
["암흑 파동"] = {
296078,
296085,
303971,
303972,
303978,
328137,
437025,
437476,
437489,
437533,
441395,
441885,
},
["정의의 날개"] = {
296079,
},
["시간의 책략"] = {
296081,
296089,
296091,
296102,
296103,
299506,
299507,
299508,
299509,
299518,
299519,
299885,
299887,
},
["회복의 휩쓸기"] = {
296082,
},
["[DNT] Speed Up"] = {
296083,
},
["정신 균열"] = {
296084,
},
["쌍수 무기 배우기"] = {
296088,
},
["[DNT] Summon Adds 01"] = {
296090,
},
["공명: 심판관의 끈기"] = {
296092,
},
["Cosmetic - Nightmare Aura"] = {
296093,
},
["시간 고정"] = {
296094,
299882,
299883,
},
["고통받는 영혼 소환"] = {
296099,
},
["엘리스 스타시커 복장"] = {
296100,
},
["거대방패 받기 지연됨"] = {
296107,
},
["거대방패 받기"] = {
296108,
},
["표류물 더미"] = {
296110,
},
["메카곤으로 순간이동 (안내 구역)"] = {
296111,
},
["무겁고 낡은 장화"] = {
296112,
296113,
},
["장화 날리기"] = {
296114,
},
["이성의 벼랑"] = {
296115,
},
["리노 잭슨 복장"] = {
296116,
},
["강력한 적 - 가시성 및 대화"] = {
296117,
},
["Shade Boss 01 - Visibility and Conversation"] = {
296118,
},
["잔달라 항구로 순간이동 (메카곤 잠수함)"] = {
296119,
},
["자연 주문 시전 (전체)"] = {
296121,
},
["얽힌 낚시 그물"] = {
296122,
296123,
},
["에메랄드 강화"] = {
296126,
298161,
},
["공명: 심판관의 포위"] = {
296127,
},
["인내의 휩쓸기"] = {
296129,
},
["공명: 심판관의 특화"] = {
296132,
},
["분쇄의 날개"] = {
296133,
},
["Boss Spawn - Sound Only"] = {
296134,
319958,
319959,
319960,
344970,
},
["존재의 샘"] = {
296136,
296138,
296184,
296192,
296193,
298305,
298346,
298348,
298349,
299524,
299526,
299527,
299528,
299530,
299935,
299936,
},
["희귀한 금속 수집기"] = {
296137,
},
["방어 광선"] = {
296139,
},
["전율괴수 심장"] = {
296140,
347975,
},
["필멸의 지식"] = {
296141,
},
["오스미나이트 융기"] = {
296143,
296144,
296145,
},
["오스미나이트 광맥"] = {
296147,
296148,
296149,
},
["폭발 분출"] = {
296150,
299957,
299960,
299961,
299962,
299994,
301079,
301083,
301084,
301087,
301094,
301096,
301098,
301099,
301104,
301107,
301110,
301115,
301116,
301118,
301120,
},
["복수심의 창"] = {
296151,
},
["공명: 총사령관의 의지"] = {
296152,
},
["Circle Test"] = {
296153,
},
["쾌속의 창"] = {
296156,
},
["창 충전"] = {
296157,
},
["공명: 총사령관의 원한"] = {
296160,
},
["치유의 창"] = {
296161,
},
["해초 당기기"] = {
296164,
},
["희귀한 금속 투사체 3"] = {
296165,
},
["귀환석 연습 재사용 대기시간"] = {
296166,
},
["해초 광선"] = {
296167,
},
["kramer test spell2 - crit buff"] = {
296168,
},
["영혼의 창"] = {
296170,
},
["희귀한 금속 (예비 부품) 투사체 1"] = {
296171,
},
["General Trigger 17 to Dogs [DNT]"] = {
296173,
},
["열매 던지기"] = {
296174,
1249627,
1255235,
},
["무릎 꿇고 통 (아제라이트) 운반"] = {
296175,
},
["보호막 분열"] = {
296176,
},
["불꽃의 돌진"] = {
296177,
445209,
445210,
445211,
445214,
},
["회피의 돌진"] = {
296179,
},
["무릎 꿇고 아제라이트 운반"] = {
296180,
},
["일렁이는 돌진"] = {
296181,
},
["공명: 정벌자의 길"] = {
296183,
},
["감별의 돌진"] = {
296185,
},
["집행관의 야수성"] = {
296186,
},
["희귀한 금속 투사체 1"] = {
296187,
296311,
},
["무릎 꿇고 폭탄 더미 운반"] = {
296188,
},
["활력 양단"] = {
296190,
},
["무릎 꿇고 카자 콜라 운반"] = {
296191,
},
["무릎 꿇고 전차 (강철 호드) 운반"] = {
296194,
},
["로켓추진기 (화염 없음)"] = {
296196,
},
["로켓추진기 (화염 한정)"] = {
296198,
},
["Cancel All Carry Auras"] = {
296205,
},
["천사비늘 일렁임"] = {
296206,
},
["이오나의 씨앗"] = {
296207,
296211,
296212,
299939,
299940,
305500,
},
["심장의 정수"] = {
296208,
298554,
},
["경비로봇"] = {
296215,
296218,
296219,
296227,
296443,
296445,
296446,
},
["경비로봇 발동"] = {
296216,
296444,
},
["주황색 폭발"] = {
296222,
},
["활력의 전도체"] = {
296223,
296225,
296228,
296229,
296230,
296232,
296233,
299550,
299551,
299552,
299554,
299559,
299560,
299951,
299954,
299955,
299958,
299959,
303460,
303463,
303472,
304722,
314008,
314018,
314022,
},
["즙"] = {
296226,
},
["활력의 전도체 (미사용)"] = {
296231,
},
["Color Hater Attacker Ping"] = {
296236,
},
["색깔 혐오자 플레이어 공격"] = {
296237,
},
["미압축"] = {
296239,
},
["사냥꾼학살자 충돌"] = {
296244,
},
["폭풍룬"] = {
296245,
},
["맹독 채취"] = {
296246,
297559,
408046,
408066,
1302969,
1302981,
1302984,
},
["북 (잔달라 트롤)"] = {
296248,
},
["그늘숲으로 순간이동"] = {
296251,
},
["깊은빛 횃불"] = {
296252,
},
["Severed Thread - Conversation 01 (DNT)"] = {
296253,
},
["치악룡 독소"] = {
296254,
296897,
},
["형제의 도움 개시"] = {
296256,
},
["공포의 영역 개방"] = {
296257,
},
["Large Tesla Coils Area Trigger and Periodic"] = {
296258,
},
["해킹"] = {
296260,
298693,
},
["피투성이 발톱"] = {
296261,
296263,
385737,
},
["토템 정화"] = {
296265,
},
["Severed Thread - Conversation 02 (DNT)"] = {
296268,
},
["Severed Thread - Conversation 03 (DNT)"] = {
296269,
},
["거울 부적"] = {
296271,
296273,
},
["우두머리 감전"] = {
296272,
},
["프롱크 소환"] = {
296274,
},
["공명: 집정관의 유연성"] = {
296277,
},
["침입 방지 순간이동"] = {
296279,
},
["무한한 집정관"] = {
296280,
},
["타오르는 집정관"] = {
296282,
},
["타락한 정령 소환"] = {
296283,
296293,
296312,
},
["강인한 집정관"] = {
296284,
},
["버튼 소환"] = {
296285,
},
["Play Scene To Announce Boss Fight Start"] = {
296287,
},
["맹렬한 집정관"] = {
296288,
},
["분노 중첩"] = {
296289,
},
["공명: 집정관의 비행"] = {
296290,
},
["정의의 포용"] = {
296291,
},
["맹타당함"] = {
296297,
},
["멀로코의 끝내주는 모자"] = {
296301,
296435,
},
["마법봉 배우기"] = {
296302,
},
["Hunter-Killer Arena Visual"] = {
296304,
},
["오색 조각"] = {
296307,
},
["탈출!!"] = {
296308,
},
["오색 영혼"] = {
296309,
},
["약탈당한 령 저장기"] = {
296316,
},
["완벽주의"] = {
296320,
296321,
296322,
296324,
296330,
299367,
299369,
309447,
},
["오메가 섬멸로봇 활성화"] = {
296323,
},
["완벽의 환영"] = {
296325,
296326,
296327,
296328,
297736,
297737,
297738,
297739,
297745,
297866,
297868,
297869,
298084,
298130,
299296,
299297,
299298,
299299,
299368,
299370,
302585,
302656,
302657,
303342,
303344,
303345,
304185,
},
["격노 취소"] = {
296329,
},
["달의 명료함"] = {
296334,
296475,
},
["오라 트리거"] = {
296335,
296352,
},
["경보 경계"] = {
296336,
},
["Large Tesla Coil - Nearby Player Visual"] = {
296339,
},
["유령 예속"] = {
296355,
},
["격노의 울음"] = {
296356,
},
["Maintain Summon Guardian - Avatar of Sacrifice (DNT)"] = {
296357,
},
["궁전 정찰"] = {
296360,
300994,
303749,
305280,
},
["예속의 정수"] = {
296365,
},
["Totem of Concealment Trigger [DNT]"] = {
296370,
},
["영혼 예속"] = {
296372,
296374,
},
["Maintain Summon Guardian - Avatar of Oblivion (DNT)"] = {
296376,
},
["Maintain Summon Guardian - Avatar of Bloodshed (DNT)"] = {
296377,
},
["Post Duel Conversation [DNT]"] = {
296378,
296689,
},
["Maintain Summon Guardian - Avatar of Bloodguard (DNT)"] = {
296379,
},
["Award PvP Participation Currency 500"] = {
296381,
},
["큰 테슬라 코일 마력 막대"] = {
296382,
},
["큰 테슬라 코일 마력 막대 충전"] = {
296384,
},
["암호화된 라디오 수신기"] = {
296386,
},
["일회용 라디오"] = {
296387,
},
["전기 충격 증강"] = {
296390,
},
["Play Exit RTC (horde) [DNT]"] = {
296394,
},
["차원문 흡수"] = {
296395,
296402,
296406,
},
["[DNT] Ship Burned Tracker"] = {
296397,
},
["[DNT] Check Ships"] = {
296403,
},
["[DNT] Raider Ships Participation"] = {
296404,
296405,
},
["[DNT] Credit - Raider Ships Burned"] = {
296407,
},
["폭풍망령"] = {
296408,
},
["Kill Credit - Visitor 3 - Clue"] = {
296409,
296519,
296520,
296521,
},
["이중 환영 오라"] = {
296412,
},
["피지느러미 감시꾼 소환"] = {
296416,
},
["비전의 폭풍"] = {
296419,
296421,
304068,
304070,
},
["피지느러미 유체술사 소환"] = {
296425,
},
["비전의 폭풍 파열"] = {
296428,
296430,
296449,
304065,
304066,
304067,
},
["근사한 볼거리"] = {
296429,
},
["공허 세례"] = {
296439,
},
["에너지 사슬"] = {
296450,
330884,
330894,
},
["포악한 추격"] = {
296452,
402914,
403039,
426662,
426663,
},
["무로의 소멸"] = {
296454,
341907,
341918,
},
["돌풍 덫"] = {
296459,
296460,
296462,
296506,
296508,
296509,
300098,
},
["기계공 하늘잠복기 - 플레이어 (역순 시전)"] = {
296461,
},
["기계공 하늘잠복기 타기"] = {
296463,
},
["지원군 중계기"] = {
296464,
299937,
301351,
302165,
302166,
302169,
302272,
303552,
303553,
303554,
},
["줄다자르 항구로 순간이동 (차량)"] = {
296466,
},
["상호작용 (기계공 하늘잠복기 소환)"] = {
296467,
},
["산호 분쇄"] = {
296470,
296471,
},
["[DNT] Growth Stages"] = {
296472,
},
["심장의 강화"] = {
296483,
296764,
302907,
},
["대사제의 유산"] = {
296485,
313892,
},
["이중 날씨 변조"] = {
296486,
296574,
},
["궁극의 선택자"] = {
296493,
},
["그림자칼날의 유산"] = {
296499,
313836,
},
["대영주의 유산"] = {
296502,
313843,
},
["전투군주의 유산"] = {
296503,
313857,
},
["학살자의 유산"] = {
296504,
313821,
},
["죽음군주의 유산"] = {
296507,
313850,
},
["으스스한 엉금이"] = {
296510,
},
["테슬라 코일"] = {
296511,
305038,
305040,
305041,
454912,
},
["초강력 폭탄 9000"] = {
296513,
},
["정신의 틈"] = {
296515,
},
["[DNT] Reality Boss FX"] = {
296516,
},
["광역 피해 로봇 전지 수명"] = {
296517,
},
["하피 공격"] = {
296526,
},
["[DNT] Credit - Sun Prophet Epaphos"] = {
296527,
},
["하피 공격 순간이동"] = {
296528,
},
["[DNT] Credit - Menepthah the Warbringer"] = {
296529,
},
["[DNT] Credit - Kames, Blade of the Dawn"] = {
296530,
},
["생명력 감소"] = {
296531,
1280600,
},
["아.토.믹. 마크. II 폭발"] = {
296533,
296541,
304719,
},
["산호 증식물"] = {
296534,
296554,
296555,
296556,
296569,
299584,
299689,
302858,
440424,
471732,
},
["[DNT] Credit - Minor Interact"] = {
296535,
316413,
},
["[DNT] Credit - Major Interact"] = {
296536,
316434,
},
["Standard Ghost Visual + FX"] = {
296538,
},
["나선잎 독"] = {
296539,
},
["정신 포식"] = {
296540,
},
["[DNT] Credit - Small Treasure"] = {
296542,
319591,
},
["[DNT] Credit - Large Treasure"] = {
296543,
},
["파도 주먹"] = {
296546,
296566,
},
["원뿔고둥 방어구"] = {
296547,
},
["Imp Despawn"] = {
296557,
},
["달라붙는 정전기"] = {
296560,
},
["오염의 땅"] = {
296561,
},
["Kick Carp Kill Credit"] = {
296564,
},
["철벽 보호막"] = {
296571,
},
["Destroying Tumor Credit"] = {
296572,
},
["PvP Rune Rejuv Visual (New)"] = {
296579,
},
["Summon Rejuv Power Up"] = {
296580,
},
["PvP Rune Berserking Visual (New)"] = {
296582,
},
["PvP Rune Speed Visual (New)"] = {
296583,
},
["Summon Berserking Power Up"] = {
296584,
},
["Summon Speed Power Up"] = {
296585,
},
["PvP Rune Haste Visual (New)"] = {
296588,
},
["PvP Rune Defense Visual (New)"] = {
296589,
},
["출발 준비 완료"] = {
296590,
},
["Summon Haste Power Up"] = {
296591,
},
["Summon Defense Power Up"] = {
296592,
},
["고래상어 특급"] = {
296594,
305379,
},
["머머리-371"] = {
296595,
296597,
},
["만능 열쇠"] = {
296601,
1223075,
1237238,
},
["[DNT] Rumbling Earth"] = {
296604,
296619,
},
["북 (밥통고블린)"] = {
296605,
},
["Update Phases - The Stuff Dreams Are Made Of"] = {
296612,
297205,
313503,
},
["정화의 파편"] = {
296615,
},
["[DNT] Check Scorplings"] = {
296616,
},
["Cosmetic - Stand and Drink Breakable (Zandalari Bottle)"] = {
296617,
},
["Cancel Cleansing Shards Aura"] = {
296618,
},
["그랄 입장"] = {
296621,
},
["심해 갈고리"] = {
296623,
},
["갈고리에 걸림"] = {
296624,
},
["[DNT] Ping Device"] = {
296628,
},
["메카곤으로 순간이동 (호드 잠수함)"] = {
296630,
},
["Enforcer Aura"] = {
296634,
},
["조립"] = {
296635,
298060,
299619,
307281,
358278,
359607,
359716,
360521,
366956,
370297,
370298,
370299,
401085,
405896,
471342,
1213755,
1213756,
1214328,
1214329,
1272083,
1272104,
},
["Destroying Statue Credit"] = {
296638,
},
["룬석 투사체"] = {
296640,
},
["덩굴손 넝쿨 광선"] = {
296642,
},
["덩굴손 파열"] = {
296643,
},
["시간대 변위"] = {
296644,
299137,
299138,
299139,
299894,
},
["광역 피해 로봇 설치"] = {
296645,
302167,
304805,
304859,
304861,
},
["잘라내기"] = {
296646,
296647,
296663,
},
["부력"] = {
296648,
},
["감시자 조종"] = {
296649,
296652,
},
["강화 껍질"] = {
296650,
296861,
297240,
297299,
300672,
445528,
448050,
450447,
},
["희미해지는 중"] = {
296651,
},
["강화 (빠름)"] = {
296655,
},
["강화 (느림)"] = {
296656,
},
["상호작용 (로켓추진기를 타고 해변까지)"] = {
296657,
297451,
},
["로켓추진기 (화염 포함)"] = {
296658,
},
["취소: 로켓추진기 (화염 포함)"] = {
296659,
},
["파문의 물결"] = {
296662,
296671,
296688,
296913,
404819,
404821,
404829,
404830,
},
["막대 이동"] = {
296666,
},
["정의를 향하여"] = {
296667,
},
["도사리는 신체 부위"] = {
296669,
296670,
296674,
},
["Loyalist Post Duel Conversation [DNT]"] = {
296672,
},
["Stage 5 Area Trigger [DNT]"] = {
296675,
},
["Stage 5 Area Trigger Cancel [DNT]"] = {
296676,
},
["혼돈의 소용돌이로 순간이동"] = {
296681,
},
["혼돈의 소용돌이 밖으로 순간이동"] = {
296682,
},
["공명: 분쇄의 걸음"] = {
296683,
},
["불타는 심판"] = {
296684,
},
["로켓추진기 (화염 포함 - 차량에서 시전)"] = {
296685,
},
["취소: 로켓추진기 (화염 포함 - 차량에서 시전)"] = {
296686,
},
["상호작용 (로켓추진기를 타고 잠수함까지)"] = {
296690,
},
["침수"] = {
296693,
299152,
387359,
},
["Jailer Boss 02 - Visibility and Conversation"] = {
296694,
},
["Shade Boss 02 - Visibility and Conversation"] = {
296695,
},
["반향의 진동"] = {
296698,
},
["휘몰아치는 강풍"] = {
296701,
304098,
},
["거룩한 불길"] = {
296702,
},
["힘의 분리"] = {
296704,
296716,
},
["8.2 Junkyard Dungeon - Teleport Effect"] = {
296719,
},
["상호작용 (감시자 원반 소환)"] = {
296720,
},
["감시자 원반"] = {
296721,
},
["차량 타기 - 감시자 원반"] = {
296722,
},
["[DNT] Solar Channel Omni"] = {
296723,
},
["Telonis' Prized Leather - Aggressive Faction (DNT)"] = {
296724,
},
["따개비 강타"] = {
296725,
},
["칼날 산호"] = {
296726,
296752,
302534,
303564,
303565,
303568,
303570,
303572,
303573,
304877,
},
["[DNT] Solar Channel Directed"] = {
296727,
},
["Sheza's Prized Leather - Aggressive Faction (DNT)"] = {
296728,
},
["맹독성 분출"] = {
296729,
296732,
1294656,
1294965,
1294968,
1294997,
1307635,
},
["순간이동: 첨탑 꼭대기"] = {
296730,
297103,
},
["테슬라 코일 방어 시스템"] = {
296731,
},
["흙점쟁이 치유"] = {
296749,
},
["물고기 분해"] = {
296750,
},
["한계 돌파"] = {
296755,
418683,
430839,
430849,
430861,
430929,
430932,
431133,
431134,
431138,
431139,
431144,
1245947,
},
["이성 파괴자"] = {
296756,
},
["태양손길 매"] = {
296759,
},
["심장에 정신 집중하기"] = {
296760,
296761,
296763,
296765,
296766,
296776,
298076,
},
["Balance of Power"] = {
296767,
296768,
},
["육중한 촉수"] = {
296769,
296854,
296857,
296873,
},
["RTC 재생: 마더, 마그니, 용"] = {
296771,
296772,
},
["RTC 재생: 마그니 축하"] = {
296773,
296775,
},
["비전 전도체"] = {
296774,
297938,
301647,
301648,
},
["태양왕의 분노"] = {
296778,
321866,
},
["태양왕의 선택받은 자"] = {
296779,
},
["위론 부르기"] = {
296783,
},
["Summon Mechaspider - Test Drive"] = {
296787,
},
["메카바이 모델 W"] = {
296788,
304162,
},
["Cancel Mechaspider - Test Drive"] = {
296789,
},
["공기 주입 오름신"] = {
296790,
296863,
299971,
301413,
},
["츠지의 은총"] = {
296793,
299726,
},
["희망의 불길"] = {
296794,
426958,
429604,
429633,
436975,
},
["대기열"] = {
296796,
306470,
306471,
306473,
1305941,
1305942,
},
["광기: 어둠에 대한 공포"] = {
296798,
},
["광신자의 시선"] = {
296799,
},
["아.토.믹. 함정대포 모듈"] = {
296801,
296803,
},
["츠지 소환"] = {
296802,
},
["람카헨 전투 깃발"] = {
296804,
296806,
296808,
},
["영토의 독소"] = {
296807,
296812,
296836,
296853,
},
["광기: 죽음에 대한 공포"] = {
296809,
},
["Titanic Forging - Check Demon Creator Range (DNT)"] = {
296811,
},
["Titanic Forging - Periodic Demon Creator Range Check (DNT)"] = {
296813,
},
["학의 축복"] = {
296814,
},
["Titanic Forging - Ping Despawn (DNT)"] = {
296816,
},
["니우짜오 부르기"] = {
296818,
296819,
296820,
},
["비상 제동기"] = {
296825,
296826,
},
["[DNT] Sealing Tomb"] = {
296828,
},
["Reclamation Device Threat Aura"] = {
296830,
},
["광기의 독단"] = {
296833,
296834,
},
["저승영혼"] = {
296835,
},
["편안한 기수의 마갑"] = {
296837,
299293,
300027,
301411,
324735,
},
["퇴폐"] = {
296840,
},
["Check Repair Cost (DNT)"] = {
296843,
},
["장비 수리됨"] = {
296845,
},
["위압의 오라"] = {
296846,
296847,
},
["광신자의 선고"] = {
296850,
296851,
296852,
},
["Mechagon - Mechaspider Tracking Aura"] = {
296858,
},
["Remove a Stack of Mechagon- Mechaspider Tracking Aura"] = {
296859,
},
["글귀 읽기"] = {
296862,
},
["가즈로의 은신처"] = {
296867,
},
["성장 가속화"] = {
296868,
},
["Kill Credit - Brake"] = {
296869,
},
["과성장 분출"] = {
296870,
},
["황혼의 정지장"] = {
296871,
300648,
},
["Start Move Event [DNT]"] = {
296872,
},
["스카짓 소환"] = {
296878,
296917,
299857,
},
["쇠망치 잭 소환"] = {
296879,
297554,
299859,
},
["기계공 기술자 1 소환"] = {
296880,
},
["기계공 기술자 2 소환"] = {
296881,
},
["기계공 기술자 3 소환"] = {
296882,
},
["석실 입장"] = {
296883,
},
["Cosmetic - Attack1H (Target Parry)"] = {
296885,
1213247,
1253041,
},
["Personal Clone Desummon (DNT)"] = {
296889,
},
["Generic Ping Current Target (Same Creator)"] = {
296891,
},
["Generic Ping Current Target (Same Creator) - Throw Dynamite"] = {
296893,
},
["Shell Game Chest Aura"] = {
296899,
},
["Place Wood Cover (DNT)"] = {
296919,
},
["붕괴 직전"] = {
296921,
},
["Cosmetic - Reading Blueprint Breakable"] = {
296922,
},
["성장방 개방"] = {
296923,
},
["Cosmetic - Using Microscope Breakable (Goblin Female)"] = {
296924,
},
["아.토.믹. 번쩍번쩍 대혼란포"] = {
296925,
296927,
296928,
},
["굽이치는 아제라이트"] = {
296930,
296938,
296939,
296940,
296941,
296942,
296943,
296944,
297229,
},
["[DNT] Test Set - Alliance Banner"] = {
296932,
},
["[DNT] Dragon Flight"] = {
296934,
},
["[DNT] Test Set - Alliance Accessory Right"] = {
296936,
},
["[DNT] Test Set - Alliance Accessory Left"] = {
296937,
},
["Generic Ping AOE 100 (Same Creator)"] = {
296945,
},
["물질화된 홀로그램"] = {
296946,
},
["[DNT] Test Set - Alliance Accessory Back"] = {
296948,
},
["[DNT] Test Set - Horde  Banner"] = {
296949,
},
["[DNT] Test Set - Horde Accessory Right"] = {
296950,
},
["[DNT] Test Set - Horde Accessory Left"] = {
296951,
},
["[DNT] Test Set - Horde Accessory Back"] = {
296953,
},
["[DNT] Test Set - Rogue Accessory Right"] = {
296960,
},
["잠재된 비전력"] = {
296962,
296971,
305190,
},
["전도성 잉크"] = {
296963,
296964,
302491,
302565,
302597,
},
["Clear Shell Aura"] = {
296965,
},
["가열로 강화"] = {
296966,
296968,
296998,
296999,
297009,
300966,
301199,
301200,
304967,
304968,
422939,
},
["Warning"] = {
296969,
},
["영혼의 상흔"] = {
296978,
},
["[DNT] Test Set - Rogue Accessory Back"] = {
296980,
},
["장난감"] = {
296982,
296989,
},
["장난감 생성"] = {
296984,
},
["입 안의 장난감"] = {
296985,
300563,
},
["장난감 소환"] = {
296986,
},
["전체 소환 해제"] = {
296987,
445908,
},
["장난감 획득"] = {
296991,
},
["[DNT] Ping Kirin Tor 1"] = {
296993,
},
["[DNT] Ping Kirin Tor 2"] = {
296994,
},
["[DNT] Ping Kirin Tor 3"] = {
296995,
},
["[DNT] Ping Kirin Tor BOSS"] = {
296996,
},
["[DNT] Test Set - Rogue  Banner"] = {
296997,
},
["[DNT] Test Set - Fishing Banner"] = {
297004,
},
["[DNT] Ping Sparring Targets"] = {
297005,
},
["주민을 찾는 중"] = {
297006,
},
["[DNT] Ping Kalec 1"] = {
297008,
},
["실리더스로 순간이동"] = {
297010,
297269,
297270,
301590,
301591,
316727,
321713,
321714,
460271,
},
["다른 장소로 가기"] = {
297011,
},
["압도됨"] = {
297012,
313985,
},
["현실의 사슬"] = {
297013,
},
["떼아비의 외침"] = {
297016,
},
["끊어진 괴로움의 사슬"] = {
297022,
},
["괴로움의 사슬"] = {
297023,
297036,
297038,
297104,
305188,
},
["영혼 메아리"] = {
297024,
297025,
297026,
297028,
297031,
330462,
},
["관통의 눈"] = {
297027,
},
["Battle Ring Robot Defeated Credit"] = {
297029,
297030,
},
["죽음의 보주"] = {
297041,
297046,
297047,
297111,
321360,
},
["다목적 과자 상차림"] = {
297048,
297105,
297106,
297107,
},
["폭풍소환수 소환"] = {
297049,
297052,
297062,
304193,
389877,
},
["Start RP Event [DNT]"] = {
297055,
298338,
298344,
},
["상아 조각상"] = {
297060,
},
["테라스의 눈"] = {
297061,
},
["슬렌의 비약"] = {
297067,
},
["동력 핵 설계도 생성"] = {
297068,
},
["[DNT] Test Set - Fishing Accessory Back"] = {
297069,
},
["[DNT] Test Set - Fishing Accessory Right"] = {
297071,
},
["약자 탄압"] = {
297072,
297073,
297076,
},
["향긋한 생선 수프"] = {
297074,
297075,
297077,
},
["메카-도웰의 \"빅 메카\""] = {
297078,
297079,
297080,
},
["구운 고기감자"] = {
297081,
297082,
297083,
},
["끝없이 튀긴 고기 만두"] = {
297084,
297085,
297086,
},
["빌통 육포"] = {
297087,
297088,
297089,
},
["안장 낙하산"] = {
297090,
300031,
301409,
},
["[DNT] Test Set - Fishing Accessory Left"] = {
297094,
},
["[DNT] Test Set - Rogue Accessory Left"] = {
297101,
},
["[DNT] Blue Dragon"] = {
297102,
},
["[DNT] Phase Shift"] = {
297109,
297112,
1239683,
1297368,
},
["자신 화면 진동"] = {
297110,
368230,
1275674,
1304446,
},
["힘의 수호물"] = {
297113,
297306,
299178,
300551,
300828,
300829,
},
["[DNT] Green Dragon"] = {
297123,
},
["[DNT] Purple Dragon"] = {
297124,
},
["[DNT] Red Dragon"] = {
297125,
},
["[DNT] Ping Kalec 2"] = {
297129,
},
["복수의 광란"] = {
297131,
297138,
},
["[DNT] Ping Kalec 3"] = {
297136,
},
["[DNT] Test Set - No Banner"] = {
297141,
},
["[DNT] Test Set - No Accessory Back"] = {
297142,
},
["[DNT] Test Set - No Accessory Right"] = {
297143,
},
["[DNT] Test Set - No Accessory Left"] = {
297144,
},
["관전자"] = {
297145,
299996,
299998,
299999,
300000,
363287,
},
["떼어미의 부름"] = {
297149,
297151,
},
["빛의 강화"] = {
297150,
},
["망각의 일격"] = {
297153,
},
["버려진 부적"] = {
297154,
},
["공허 마법봉"] = {
297155,
},
["고물더미 동그랑쇠"] = {
297157,
},
["심연의 야수"] = {
297158,
},
["건설 창: 천공 굴착기 3"] = {
297167,
},
["층 전환 효과"] = {
297170,
},
["표본 던지기"] = {
297171,
469242,
469243,
},
["정신 상실 임박"] = {
297173,
},
["반전 보주"] = {
297175,
297180,
297182,
297183,
297186,
297188,
297189,
297191,
},
["정신 상실"] = {
297176,
302896,
316864,
316865,
319927,
322092,
474309,
},
["예비 부품 (25) 기여 - 천공 굴착기 3"] = {
297179,
},
["축축한 후려치기"] = {
297194,
430149,
},
["에메랄드 불꽃"] = {
297195,
},
["왕실 수행원"] = {
297196,
},
["주점 종업원"] = {
297197,
},
["아제라이트 노출"] = {
297201,
297203,
297206,
},
["불안정한 소각"] = {
297202,
297213,
297245,
313271,
},
["불신자 구속"] = {
297207,
297211,
297214,
297221,
297223,
297232,
297233,
},
["정신 수습"] = {
297209,
},
["하급 공허 정령 소환"] = {
297215,
},
["마력 전지 (1) 기여 - 천공 굴착기 3"] = {
297216,
},
["힘 선호"] = {
297217,
},
["마법 선호"] = {
297218,
},
["정신 수습됨"] = {
297219,
},
["뒤틀린 번개"] = {
297220,
},
["쇄도하는 파도"] = {
297228,
297231,
297234,
297594,
},
["가스 발산"] = {
297230,
},
["[DNT] Charge Barrier"] = {
297235,
},
["어둠의 입맞춤"] = {
297236,
297268,
297271,
},
["끝없는 허기의 토템"] = {
297237,
},
["재생의 산호"] = {
297238,
302836,
302844,
302851,
302855,
},
["[DNT] Ping Barricade"] = {
297239,
},
["정신 회복"] = {
297241,
305074,
313478,
337954,
337956,
},
["뿔 찌르기"] = {
297242,
297418,
},
["가스 잔류물"] = {
297244,
297252,
},
["잃어버린 정신 수습"] = {
297247,
},
["[DNT] AI Cast Ping"] = {
297253,
},
["잃어버린 정신의 얼굴"] = {
297258,
297260,
},
["물의 방호술"] = {
297267,
},
["발광 체액"] = {
297273,
},
["발광 체액 소환"] = {
297274,
},
["알렉스트라자의 의식"] = {
297275,
},
["메리스라의 의식"] = {
297276,
},
["칼렉고스의 의식"] = {
297277,
},
["에본혼의 의식"] = {
297278,
},
["의식 오라 취소"] = {
297279,
},
["포엔 해방"] = {
297280,
},
["크로미의 의식"] = {
297281,
},
["끈끈한 해초"] = {
297282,
},
["검은 비룡의 부름"] = {
297285,
},
["대피 프로토콜"] = {
297286,
302460,
302493,
304218,
306465,
306466,
306552,
306553,
311020,
311036,
311042,
311043,
312522,
314000,
314916,
314917,
319828,
320174,
470828,
470830,
},
["가열로 조정"] = {
297289,
},
["잃어버린 정신의 시야"] = {
297291,
},
["가시 껍데기"] = {
297292,
297304,
},
["Summon Admiral Garrick Guardian (DNT)"] = {
297295,
305596,
305660,
305661,
305749,
},
["루퍼트 수호자 소환"] = {
297296,
298935,
},
["브로크 수호자 소환"] = {
297297,
297298,
},
["원기 회복의 화살"] = {
297303,
},
["파도의 타락"] = {
297307,
},
["활력 훔치기"] = {
297310,
1301641,
1301644,
},
["공허 폭풍"] = {
297315,
},
["대화 실행"] = {
297317,
},
["광신의 폭발"] = {
297319,
297320,
297323,
},
["염수 물방울"] = {
297324,
297333,
297335,
297338,
297396,
297397,
297398,
297402,
302989,
302992,
303272,
303276,
},
["격렬한 폭발"] = {
297325,
},
["[DNT] Flying Barriers"] = {
297328,
297329,
},
["보초병 소환"] = {
297331,
302473,
},
["기름 불지옥"] = {
297339,
},
["[DNT] Summoned Vehicle"] = {
297342,
},
["6 등급 오라"] = {
297343,
297474,
297507,
297604,
297634,
297675,
},
["7 등급 오라"] = {
297344,
297475,
297508,
297605,
297635,
297676,
},
["8 등급 오라"] = {
297345,
297476,
297509,
297606,
297636,
297677,
},
["9 등급 오라"] = {
297346,
297478,
297510,
297607,
297637,
297678,
},
["10 등급 오라"] = {
297347,
297479,
297511,
297608,
297638,
297679,
},
["11 등급 오라"] = {
297348,
297480,
297513,
297609,
297639,
297680,
},
["12 등급 오라"] = {
297349,
297481,
297514,
297610,
297640,
297681,
},
["13 등급 오라"] = {
297350,
297482,
297515,
297611,
297641,
297682,
},
["14 등급 오라"] = {
297351,
297483,
297520,
297612,
297642,
297683,
},
["15 등급 오라"] = {
297352,
297484,
297521,
297613,
297643,
297684,
},
["16 등급 오라"] = {
297353,
297485,
297522,
297614,
297644,
297685,
},
["[DNT] N'Zoth Effect"] = {
297354,
},
["17 등급 오라"] = {
297355,
297486,
297523,
297615,
297645,
297686,
},
["18 등급 오라"] = {
297356,
297487,
297524,
297616,
297646,
297687,
},
["19 등급 오라"] = {
297357,
297488,
297525,
297617,
297647,
297688,
},
["20 등급 오라"] = {
297359,
297489,
297526,
297618,
297649,
297690,
},
["21 등급 오라"] = {
297360,
297490,
297527,
297619,
297650,
297691,
},
["22 등급 오라"] = {
297361,
297491,
297528,
297620,
297651,
297692,
},
["23 등급 오라"] = {
297362,
297492,
297529,
297621,
297652,
297693,
},
["24 등급 오라"] = {
297363,
297493,
297530,
297622,
297653,
297694,
},
["25 등급 오라"] = {
297364,
297494,
297531,
297623,
297654,
297695,
},
["생사의 령"] = {
297365,
298286,
298287,
298288,
},
["26 등급 오라"] = {
297366,
297495,
297532,
297624,
297655,
297696,
},
["27 등급 오라"] = {
297367,
297496,
297533,
297625,
297657,
297697,
},
["28 등급 오라"] = {
297368,
297497,
297534,
297626,
297658,
297698,
},
["29 등급 오라"] = {
297369,
297498,
297535,
297627,
297659,
297699,
},
["30 등급 오라"] = {
297370,
297499,
297536,
297628,
297660,
297700,
},
["운명 역전"] = {
297371,
339495,
339498,
1219323,
},
["더 큰 운명의 역전"] = {
297372,
},
["전열 정비"] = {
297373,
297377,
298022,
298050,
303123,
303179,
303180,
303182,
303199,
303203,
303227,
303245,
303247,
408811,
408813,
408838,
},
["심장의 가열로 주입"] = {
297374,
},
["보존의 영혼"] = {
297375,
297546,
297547,
297935,
297961,
297964,
297965,
298184,
298309,
298312,
299149,
},
["운명의 결의"] = {
297376,
},
["원기 회복의 맥주"] = {
297379,
298012,
303241,
385693,
},
["진열 붕괴"] = {
297385,
298070,
471645,
471648,
471650,
1216488,
1216489,
1216490,
},
["초기 수호물 설정"] = {
297386,
},
["정신 떨어뜨림"] = {
297387,
},
["환영 입장"] = {
297394,
297408,
307783,
},
["트로그 밀쳐내기 및 죽음"] = {
297395,
},
["현란한 수류탄 투척"] = {
297399,
297401,
298874,
298875,
},
["소각기 5000"] = {
297405,
},
["신실한 영혼"] = {
297411,
297412,
297542,
297544,
298185,
298302,
298304,
310530,
316007,
319919,
},
["대형 붕괴"] = {
297419,
},
["토르칼리의 격노"] = {
297420,
297422,
},
["트로그 도약 돌진"] = {
297424,
},
["스톰윈드의 환영"] = {
297427,
},
["수라마르의 투창"] = {
297432,
297434,
301995,
303748,
},
["Spell Visual [DNT]"] = {
297433,
},
["[DNT] Barrier Trigger"] = {
297435,
297436,
},
["여군주 애쉬베인 주문 지정"] = {
297437,
},
["소라고둥 시각 효과"] = {
297438,
},
["소라고둥 시각 효과 없음"] = {
297439,
},
["Cosmetic - Fence Aura"] = {
297441,
},
["막대 미끼"] = {
297445,
},
["용의 숨결의 정수"] = {
297446,
},
["빨아들이는 이빨"] = {
297447,
},
["[DNT] Phase Aura"] = {
297448,
428304,
429756,
429761,
1230336,
1230357,
1237216,
1243329,
1243330,
1248081,
1281703,
1281704,
},
["[DNT] Voluntary Dismount"] = {
297449,
297450,
297452,
297453,
},
["삐죽머리"] = {
297454,
},
["천둥의 강타"] = {
297455,
297457,
297466,
},
["[DNT] Despawn All"] = {
297462,
},
["용접기 확인"] = {
297463,
297467,
},
["로켓추진기 (화염 + 동작 포함 - 밥통고블린)"] = {
297464,
},
["잡아라!"] = {
297465,
},
["[DNT] Abandon Ping"] = {
297468,
},
["1 등급 오라"] = {
297469,
297501,
297599,
297629,
297661,
},
["2 등급 오라"] = {
297470,
297503,
297600,
297630,
297669,
},
["3 등급 오라"] = {
297471,
297504,
297601,
297631,
297670,
},
["4 등급 오라"] = {
297472,
297505,
297602,
297632,
297671,
},
["5 등급 오라"] = {
297473,
297506,
297603,
297633,
297674,
},
["넬루 발견"] = {
297502,
},
["맛있는 소시지"] = {
297517,
},
["왕자 에라즈민 발견"] = {
297518,
298190,
},
["부식의 독"] = {
297538,
},
["천둥왕의 봉"] = {
297545,
},
["전령 죽음"] = {
297549,
},
["포엔 발견"] = {
297550,
},
["샌델 발견"] = {
297552,
},
["토르칼리의 새끼"] = {
297560,
},
["외부 고둥 숨겨짐"] = {
297561,
},
["소시지 먹기"] = {
297563,
297963,
303240,
},
["선고 유예"] = {
297564,
297566,
297578,
302645,
302651,
302674,
303117,
304128,
},
["Ring of Hostility"] = {
297568,
},
["Ethereal Transmorpher"] = {
297571,
},
["멀록 작업"] = {
297573,
},
["전율괴수 엄니"] = {
297576,
297577,
297579,
300318,
},
["기계노움 상태"] = {
297581,
},
["Cast Ice [DNT]"] = {
297583,
},
["복종이 아니면 고통을"] = {
297585,
303124,
},
["아제라이트 무기"] = {
297587,
298310,
299734,
299738,
299739,
299740,
299741,
303450,
},
["호위 개체 틀"] = {
297589,
},
["호박석 토템"] = {
297590,
},
["훔쳐 온 기계 신호"] = {
297596,
297597,
},
["홀로서기"] = {
297648,
297656,
297672,
297673,
303121,
312811,
312824,
312826,
},
["살짝 꼬집기"] = {
297662,
},
["분쇄의 꼬집기"] = {
297665,
1214246,
},
["\"Smelly's Luckydo\" Phase"] = {
297667,
},
["충만한 강타 에너지 막대"] = {
297689,
297701,
},
["발사대에 기여"] = {
297702,
},
["AOE Kill Credit: Launch Pads"] = {
297703,
},
["예비 부품 (20) 기여 - 발사대 1"] = {
297704,
},
["건설 창: 발사대 1"] = {
297705,
},
["예비 부품 (20) 기여 - 발사대 2"] = {
297707,
},
["예비 부품 (20) 기여 - 발사대 3"] = {
297708,
},
["예비 부품 (20) 기여 - 발사대 4"] = {
297709,
},
["예비 부품 (20) 기여 - 발사대 5"] = {
297710,
},
["예비 부품 (20) 기여 - 발사대 6"] = {
297711,
},
["예비 부품 (20) 기여 - 발사대 7"] = {
297712,
},
["건설 창: 발사대 2"] = {
297714,
},
["건설 창: 발사대 3"] = {
297715,
},
["건설 창: 발사대 4"] = {
297716,
},
["건설 창: 발사대 5"] = {
297717,
},
["건설 창: 발사대 6"] = {
297718,
},
["건설 창: 발사대 7"] = {
297719,
},
["정복자의 수갑"] = {
297721,
297722,
},
["경량화 발굽보호대"] = {
297729,
299712,
301412,
},
["녹슨나사 로켓 장치"] = {
297735,
},
["강태공의 물길잡이"] = {
297744,
297871,
299583,
},
["크리치 부르기"] = {
297802,
},
["목메임"] = {
297806,
298037,
},
["점수 증가"] = {
297815,
},
["공허 간헐천"] = {
297819,
},
["독성 끈적이"] = {
297821,
297913,
298223,
},
["Void Crash [DNT]"] = {
297824,
297827,
297828,
297830,
},
["감줄 강타"] = {
297825,
297826,
},
["신비한 전기불꽃"] = {
297831,
297832,
297836,
297851,
301947,
301949,
304047,
},
["강화 도둑 도구"] = {
297833,
},
["맹독의 파도"] = {
297834,
},
["살점 제거"] = {
297837,
297839,
388952,
388953,
},
["광기 대면"] = {
297838,
},
["공허 조율"] = {
297840,
},
["엄숙한 명령"] = {
297842,
297848,
303166,
},
["광기와의 대면"] = {
297845,
},
["콩.콩.이 소환"] = {
297847,
},
["수정 구슬"] = {
297849,
},
["녹아내린 고철 사격"] = {
297853,
297855,
},
["고철 대포 소환"] = {
297856,
},
["고철 화살"] = {
297858,
},
["클라버바텀의 발사대"] = {
297860,
297974,
},
["아드레날린 폭발"] = {
297863,
},
["얼룩덜룩한 마법진"] = {
297864,
297865,
},
["나 좀 받아줘!"] = {
297867,
297881,
},
["고5급 코일 소환"] = {
297870,
},
["잡기 준비 완료"] = {
297874,
},
["뫼비우스 결합"] = {
297876,
297877,
297878,
298838,
},
["살덩이괴물 소환"] = {
297879,
327207,
},
["활기의 마력"] = {
297882,
297883,
297899,
},
["길 위상 오라"] = {
297888,
},
["새끼 훈련"] = {
297889,
},
["물퐁퐁"] = {
297890,
297891,
},
["부유"] = {
297892,
429472,
429473,
1230623,
},
["해면 던지기"] = {
297894,
},
["저주받은 심장"] = {
297898,
297900,
297907,
342239,
342252,
343416,
343421,
},
["살균 분무"] = {
297901,
297904,
298133,
},
["최후의 칙령 시각 효과"] = {
297905,
},
["숨겨진 나가"] = {
297906,
},
["공격 목격"] = {
297908,
},
["홀로서기 칙령 시각 효과"] = {
297915,
},
["복종이 아니면 고통을 칙령 시각 효과"] = {
297916,
},
["선고 유예 칙령 시각 효과"] = {
297917,
},
["전열 정비 칙령 시각 효과"] = {
297918,
},
["Repeat Performance Decree Visual"] = {
297919,
},
["발키르 기념품"] = {
297921,
},
["따개비 보호막"] = {
297923,
},
["시계"] = {
297933,
},
["열망"] = {
297934,
304260,
},
["고통스러운 기억"] = {
297937,
304267,
324831,
326824,
326833,
327432,
424833,
},
["공허 침식"] = {
297939,
},
["작살 준비"] = {
297940,
},
["원격조종 회로 우회기"] = {
297941,
},
["[DNT] Ping Bee"] = {
297943,
298015,
},
["플레이어 던전 나가기"] = {
297946,
},
["[DNT] Send Event: Fly In"] = {
297948,
297949,
},
["아군 운반됨"] = {
297950,
},
["징벌의 투척"] = {
297953,
297955,
297956,
297957,
297958,
306071,
},
["독성 끈적이 취소"] = {
297954,
},
["공허 투영"] = {
297959,
1299284,
},
["칙령 소환"] = {
297960,
},
["침식하는 광기"] = {
297962,
},
["오블레론 병기 집어삼키기"] = {
297966,
},
["키리안 호위 소환"] = {
297967,
297968,
},
["Eye of Fire Scene (DNT)"] = {
297973,
},
["폭우의 마법봉"] = {
297977,
},
["[DNT] Seat Preparation"] = {
297978,
},
["8.2 - Mission - Darkmoon Faire - Contest - Cooldown"] = {
297979,
},
["목메임 수치"] = {
297980,
303051,
303232,
},
["칙령: 최종 결정"] = {
297984,
},
["오블레론 포식자"] = {
297988,
},
["가속의 화합"] = {
297989,
297994,
298016,
},
["파괴의 충돌"] = {
297990,
297992,
},
["유연성의 화합"] = {
297991,
297993,
297999,
},
["특화의 화합"] = {
297995,
298001,
298002,
},
["플레이어 위치"] = {
297996,
297997,
},
["루퍼트와 브로크 신호"] = {
297998,
},
["Kill Credit - Brok"] = {
298004,
},
["Mechagon City Municipal Oil Works"] = {
298007,
},
["치명타 및 극대화의 화합"] = {
298009,
298010,
298011,
},
["차디찬 작렬"] = {
298014,
},
["승객 신호 1"] = {
298019,
},
["좌석 3 타기 역순 시전"] = {
298023,
},
["승객 신호 3"] = {
298024,
},
["사냥감 때려눕히기"] = {
298026,
},
["집게발 일격"] = {
298029,
},
["여왕의 장막"] = {
298030,
},
["Tracking Quest Complete - Weapon - Special Delivery"] = {
298032,
},
["Trigger Tracking Quest"] = {
298035,
},
["Tracking Quest Complete - Weapon - Double Barrel"] = {
298036,
},
["Tracking Quest Complete - Weapon - Lightning Zap"] = {
298038,
},
["Tracking Quest Complete - Weapon - Super Collider"] = {
298039,
},
["Tracking Quest Complete - Weapon - Bolt Thrower"] = {
298040,
},
["8.2 Missions - Horde - Troops Unlocked"] = {
298041,
},
["8.2 Missions - Alliance - Troops Unlocked"] = {
298042,
},
["비전 지맥 자물쇠"] = {
298047,
298565,
298654,
298657,
298659,
},
["비전 룬 자물쇠"] = {
298048,
298598,
298661,
298663,
298665,
300496,
300857,
300927,
302286,
304095,
},
["최상층으로 순간이동"] = {
298058,
},
["Disenchanting (DNT)"] = {
298065,
},
["Jeff Test"] = {
298066,
},
["홀로그램 영상"] = {
298067,
339778,
438103,
1226711,
1237355,
},
["디지털화 홀로그램 귀환석"] = {
298068,
299411,
},
["눈부신 힘"] = {
298072,
},
["흘러내리는 수액"] = {
298077,
298087,
298100,
298102,
298103,
299095,
305225,
305227,
},
["혼돈 광선"] = {
298079,
},
["쇼 소환"] = {
298089,
},
["전열 정비 숨겨진 안전 오라"] = {
298090,
},
["소환 유지 취소"] = {
298091,
298406,
298498,
305506,
305921,
318912,
347828,
347832,
347834,
347835,
},
["한 그릇 더"] = {
298096,
298129,
303242,
},
["고철로봇 강타"] = {
298098,
},
["Small Fire (Cosmetic) (Smaller)"] = {
298099,
},
["화재 진압"] = {
298101,
298118,
419872,
420360,
},
["암영 베기"] = {
298104,
298105,
418294,
418295,
418296,
427022,
427025,
427100,
427102,
1226945,
1315573,
},
["불안정한 간헐천"] = {
298106,
},
["Bunny Kill"] = {
298108,
},
["해저 밀폐제"] = {
298109,
},
["투창"] = {
298110,
298113,
298114,
},
["해일의 보주"] = {
298111,
298115,
298116,
},
["번개구"] = {
298119,
298120,
298121,
298132,
},
["끈적이 범벅"] = {
298124,
298125,
298259,
303530,
1304935,
},
["끈적녹괴물 자신 순간이동"] = {
298126,
},
["끈적이 로봇 덮기"] = {
298127,
},
["서리충격 화살 오라"] = {
298128,
},
["프로토콜 이전 장치"] = {
298134,
},
["비상 로켓닭"] = {
298136,
299099,
374206,
374207,
},
["전투 상자"] = {
298137,
},
["녹슨나사 저항군 휘장"] = {
298138,
298151,
420222,
},
["녹슨나사 징발품"] = {
298140,
},
["서브루틴: 최적화"] = {
298141,
299464,
306242,
},
["진모래말미꽃"] = {
298142,
298143,
298144,
},
["분사 로봇 신호"] = {
298145,
298216,
},
["최상급 민첩의 전투 물약"] = {
298146,
298729,
298730,
298731,
},
["최상급 지능의 전투 물약"] = {
298152,
298741,
298742,
298743,
},
["최상급 체력의 전투 물약"] = {
298153,
298747,
298748,
298749,
},
["최상급 힘의 전투 물약"] = {
298154,
298750,
298751,
298752,
},
["최상급 강철피부 물약"] = {
298155,
298734,
298735,
298736,
},
["둔화의 독침"] = {
298156,
},
["재건의 물약"] = {
298157,
298737,
298738,
298740,
},
["새어 나가는 마력"] = {
298159,
298171,
298214,
298236,
298322,
298323,
},
["[DNT] Sausage Tracking"] = {
298162,
303207,
},
["심정지 마비"] = {
298164,
},
["부분 에메랄드 강화 취소"] = {
298165,
},
["전체 에메랄드 강화 취소"] = {
298166,
},
["심연의 아이기스"] = {
298168,
298169,
298174,
298186,
298353,
298503,
299237,
299238,
299239,
299240,
299273,
299275,
304693,
},
["폭발 반향 장치"] = {
298175,
},
["On Abandon, Clean up RP"] = {
298176,
},
["대화: 나가 병력"] = {
298177,
},
["폭발 반향 데이터"] = {
298179,
298203,
},
["고5급 모듈: 콩.콩.이"] = {
298188,
298255,
},
["고5급 모듈: 고5급 코일"] = {
298189,
298257,
},
["고5급 모듈: 고철 대포"] = {
298191,
298256,
},
["전투 공간"] = {
298194,
298195,
354030,
},
["정신 반전"] = {
298201,
},
["멀록의 질주!"] = {
298206,
},
["이전 프로토콜"] = {
298208,
},
["맹독 던지기"] = {
298209,
331842,
},
["맹독 압축"] = {
298210,
},
["카드 투성이"] = {
298211,
},
["폐수 화살"] = {
298212,
338011,
339925,
},
["거인 친구"] = {
298217,
298361,
},
["칙령 제어기"] = {
298218,
},
["8.2 Professions - REUSE ME"] = {
298224,
},
["강화된 근접성의 물약"] = {
298225,
298726,
298727,
298728,
},
["시야 얼리기 효과"] = {
298226,
},
["Vision Arc Area Trigger"] = {
298227,
},
["Eye Stalker Cosmetic"] = {
298230,
},
["Summon Prisoners (DNT)"] = {
298232,
326231,
},
["대장 개릭 소환"] = {
298233,
},
["코르크 수호자 소환"] = {
298234,
},
["Summon Henry Garrick (DNT)"] = {
298235,
},
["거인 출발"] = {
298237,
303827,
},
["상호작용 (대칭 부대 소환)"] = {
298239,
},
["오우거 변장"] = {
298241,
},
["배양액"] = {
298242,
298306,
298314,
},
["공격대에서 특성 변경"] = {
298243,
},
["대칭 부대 타기"] = {
298248,
},
["Symmetry - Player (Reverse Cast)"] = {
298249,
},
["대지 진정시키기"] = {
298254,
},
["쓰레기 뭉치 운반"] = {
298258,
310961,
},
["칙령: 선고 유예"] = {
298260,
},
["칙령: 전열 정비"] = {
298261,
},
["칙령: 홀로서기"] = {
298262,
},
["칙령: 복종이 아니면 고통을"] = {
298263,
},
["독성 끈적이 면역"] = {
298264,
},
["자각몽"] = {
298268,
298318,
298321,
298324,
298325,
298327,
298328,
298329,
298330,
298331,
298332,
298333,
298334,
298337,
298339,
298343,
298373,
298404,
298405,
299058,
299371,
299373,
304501,
304632,
304633,
378935,
378959,
},
["거대한 바위"] = {
298272,
387811,
387813,
387822,
387850,
387856,
},
["삼지창 준비"] = {
298276,
},
["실격!"] = {
298293,
},
["해일석 결속"] = {
298294,
},
["Small Fire (Cosmetic) (Smaller) (Duration Short)"] = {
298299,
},
["Cancel Auras"] = {
298313,
298315,
305604,
330759,
347989,
},
["집중된 의지의 물약"] = {
298317,
298744,
298745,
298746,
},
["충전된 창"] = {
298320,
298422,
298425,
300605,
301078,
321009,
321034,
321088,
322137,
324663,
328462,
328463,
328466,
333887,
334207,
342652,
},
["수액 변이"] = {
298326,
},
["[DNT] Chowdown Vision"] = {
298335,
},
["생체발광 점액"] = {
298336,
},
["로봇 분쇄"] = {
298345,
},
["해일 작렬"] = {
298356,
},
["자각몽의 기억"] = {
298357,
298376,
298377,
299300,
299302,
299304,
299305,
299372,
299374,
300120,
303399,
303412,
},
["생체발광 불빛"] = {
298358,
298494,
299332,
},
["Ping Followers to Finish"] = {
298359,
},
["거인 타기"] = {
298362,
},
["껍질 던지기"] = {
298364,
},
["영혼의 충격"] = {
298366,
},
["몰리에"] = {
298367,
},
["Send Event - Group Splits Up"] = {
298374,
},
["쐐기돌 속성 추가: 수확"] = {
298378,
},
["[DNT] Reset Chowdown"] = {
298392,
},
["어둠의 방종"] = {
298394,
372972,
},
["왕자 에라즈민 소환"] = {
298395,
},
["플레이어에게 칙령 공표 경고"] = {
298401,
},
["플레이어에게 Fanatical Outburst 경고"] = {
298402,
},
["지원 도착"] = {
298403,
},
["무모의 힘"] = {
298407,
298409,
298444,
298445,
298448,
298449,
298450,
299375,
299377,
302917,
302932,
304038,
},
["Choose to be Disloyal [DNT]"] = {
298408,
},
["Speak with Thrall Kill Credit [DNT]"] = {
298410,
},
["정수의 힘"] = {
298423,
},
["살아 있는 수액"] = {
298429,
302659,
},
["양막 튀기기"] = {
298430,
298435,
298443,
298458,
298465,
302049,
305246,
305248,
307253,
},
["기계공의 재기"] = {
298431,
298433,
300693,
300718,
300761,
300762,
300769,
300770,
},
["맹독의 파도 마력 막대"] = {
298432,
298434,
},
["바다의 복원"] = {
298437,
298438,
298512,
298515,
300786,
},
["전투력 상승기"] = {
298439,
298440,
300690,
300691,
300788,
300795,
300801,
300802,
300809,
300893,
1244443,
1244446,
},
["가즈로의 보호를 받음"] = {
298451,
},
["풀려난 힘"] = {
298452,
298453,
298455,
298456,
298457,
299321,
299322,
299323,
299324,
299376,
299378,
},
["수석땜장이 오버스파크의 보호를 받음"] = {
298454,
},
["가즈로의 공습"] = {
298460,
},
["물감 분무기 - 주황색"] = {
298469,
},
["[DNT] Arcane State"] = {
298470,
},
["물감 분무기 - 파란색"] = {
298471,
},
["심연갈퀴 새끼 생성"] = {
298472,
},
["폭포 방울"] = {
298474,
},
["Remove Gossip from Self [DNT]"] = {
298476,
},
["트로그 보호모 2"] = {
298478,
300625,
},
["트로그 고철 무기 1"] = {
298479,
},
["트로그 고철 무기 2"] = {
298480,
},
["트로그 고철 무기 3"] = {
298481,
},
["트로그 보호모 3"] = {
298482,
},
["던진 쓰레기 충격(MDE)"] = {
298483,
},
["오버스파크의 공습"] = {
298487,
},
["소환 유지: 해일석 공격"] = {
298492,
},
["고대의 수호물 돌진"] = {
298496,
},
["해일석 확보"] = {
298500,
303750,
},
["투석기 파괴"] = {
298501,
},
["[DNT] Ping Kalec 4"] = {
298507,
},
["Eternal Exhaustion"] = {
298508,
298509,
},
["아퀴르 정신 왜곡의 독"] = {
298510,
298514,
315973,
},
["Stage 2 Area Trigger Loc 1 [DNT]"] = {
298517,
},
["Stage 2 Area Trigger Loc 1 Cancel [DNT]"] = {
298518,
},
["파란날개의 은총"] = {
298519,
},
["Stage 2 Area Trigger Loc 2 [DNT]"] = {
298520,
},
["Stage 2 Area Trigger Loc 2 Cancel [DNT]"] = {
298521,
},
["부화장 탈피"] = {
298522,
298525,
298526,
},
["Stage 2 Area Trigger Loc 3 [DNT]"] = {
298523,
},
["Stage 2 Area Trigger Loc 3 Cancel [DNT]"] = {
298524,
},
["Boiling Cauldron Phase Aura (DNT)"] = {
298530,
},
["무리의 수장"] = {
298532,
},
["무리 군단을 위하여!"] = {
298533,
},
["Transform: Kalecgos"] = {
298537,
},
["고대의 수호물 흡수"] = {
298539,
300205,
300334,
300365,
300491,
302031,
302032,
302497,
303456,
303692,
},
["적 처치"] = {
298540,
},
["[DNT] Ping Ebonhorn"] = {
298546,
},
["대규모 부화"] = {
298548,
304347,
305347,
},
["Prison Cell Visuals"] = {
298549,
},
["용의 포용"] = {
298556,
},
["사라지지 않는 반향"] = {
298561,
},
["가르는 균열"] = {
298562,
},
["격렬한 진동"] = {
298563,
407107,
407108,
407110,
},
["세계분열자의 힘"] = {
298564,
298568,
},
["고대의 수호물 충전"] = {
298567,
},
["흡수된 영혼"] = {
298569,
395045,
},
["트로그 고철 무기 4"] = {
298570,
},
["지층의 토템"] = {
298572,
},
["냉기의 창"] = {
298574,
299222,
299235,
299414,
356414,
},
["Larry Test Polymorph Centaur"] = {
298575,
},
["대지의 공명"] = {
298576,
298578,
},
["수호물 흡수"] = {
298577,
},
["발굴 마무리"] = {
298579,
},
["흔들리는 근간"] = {
298581,
298582,
338252,
338266,
385513,
385514,
},
["Burnout Visuals"] = {
298586,
},
["Mount Construction Tracking Quest 1 (no Phase Shift)"] = {
298589,
},
["토템 내려치기"] = {
298590,
},
["빛나는 독침"] = {
298594,
298595,
305337,
305404,
},
["자렛사의 응시"] = {
298599,
299413,
},
["불꽃의 도가니"] = {
298601,
298603,
298604,
298605,
},
["Arcane Ritual (DNT)"] = {
298608,
},
["집중된 의지"] = {
298614,
},
["화염 오라"] = {
298616,
},
["반투스 룬: 심연 사령관 사이바라"] = {
298622,
298629,
},
["반투스 룬: 영원한 궁전"] = {
298625,
298639,
298647,
298648,
},
["반투스 룬: 아즈샤라의 광채"] = {
298631,
298640,
},
["반투스 룬: 검은바다 거수"] = {
298632,
298642,
},
["반투스 룬: 여군주 애쉬베인"] = {
298633,
298643,
},
["반투스 룬: 올고조아"] = {
298635,
298644,
},
["반투스 룬: 여왕의 궁정"] = {
298636,
298645,
},
["반투스 룬: 나이알로사의 전령 자쿨"] = {
298637,
298646,
},
["Save Baine Credit [DNT]"] = {
298638,
},
["복원의 해일"] = {
298641,
305451,
},
["타락한 웅덩이"] = {
298649,
},
["불안정한 지형"] = {
298650,
},
["Kill Credit: Attrition"] = {
298652,
298653,
298673,
},
["에너지 이전"] = {
298655,
},
["바르기"] = {
298668,
},
["방어 대형"] = {
298670,
420508,
},
["엄명"] = {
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
},
["무료 예비 부품"] = {
298678,
},
["[DNT] Channel Necro Directed"] = {
298679,
},
["열기의 조화"] = {
298685,
},
["예속의 사슬"] = {
298691,
298701,
298704,
298770,
},
["아훈의 축복"] = {
298692,
},
["코일지기 충격"] = {
298695,
},
["Coilbearer Zap Visual"] = {
298696,
},
["타락한 정령"] = {
298697,
299447,
},
["Vision of Perfection - DPS/Tank Test"] = {
298698,
},
["Vision of Perfection - healer Test"] = {
298699,
},
["금속 탐지기"] = {
298700,
},
["후방기류 생성기"] = {
298703,
},
["Credit Counter"] = {
298708,
},
["사냥꾼 학살자 처치"] = {
298709,
},
["보충 산소 처리 장치"] = {
298710,
},
["양동이 준비"] = {
298711,
},
["[DNT] Unearthing"] = {
298714,
},
["Kill Credit - Ritual Complete"] = {
298715,
},
["초강력 전류 충격"] = {
298718,
302681,
302682,
302687,
304452,
304465,
},
["활기의 고함"] = {
298719,
},
["[DNT] Skeleton Break"] = {
298720,
},
["황혼의 가루"] = {
298721,
},
["해일의 강화"] = {
298722,
},
["1초 후에 플레이어 상호작용 갱신"] = {
298724,
},
["테로나르 소환"] = {
298733,
},
["용 공격받음"] = {
298753,
},
["지진 과부하"] = {
298765,
},
["산은 무너지리라"] = {
298767,
381726,
},
["압도의 발구르기"] = {
298774,
},
["취식"] = {
298777,
},
["General Trigger 50 to Theronar"] = {
298779,
},
["Target Dummy"] = {
298784,
},
["아제라이트 수호물"] = {
298785,
298802,
298805,
299681,
299682,
299683,
300065,
300066,
300067,
302929,
302930,
302931,
},
["영혼의 환상령"] = {
298789,
},
["유연의 짙은 오팔"] = {
298794,
},
["[DNT] Drowned Spirit"] = {
298795,
},
["재빠른 모래 첨정석"] = {
298796,
},
["특화의 바다 포도석"] = {
298797,
},
["치명적인 용암 청금석"] = {
298798,
},
["힘의 거대괴수 눈"] = {
298799,
},
["민첩의 거대괴수 눈"] = {
298800,
},
["지능의 거대괴수 눈"] = {
298801,
},
["살아있는 불꽃의 비밀"] = {
298803,
},
["고기 더미 소환"] = {
298804,
298809,
298817,
},
["포식의 불꽃"] = {
298806,
298810,
298811,
298813,
422641,
},
["특수 동작 죽은척하기"] = {
298807,
328382,
},
["용 공격 순간이동"] = {
298808,
},
["[DNT] Objective 01 Participation"] = {
298812,
298814,
},
["[DNT] Ping Spirits"] = {
298815,
},
["[DNT] Credit - Objective 01"] = {
298818,
},
["수호물 더럽히기"] = {
298822,
298824,
298825,
298868,
},
["응급 반중력 장치"] = {
298823,
},
["크렐룬에게 령 주기"] = {
298827,
},
["크렐룬"] = {
298828,
},
["공허 전향"] = {
298829,
},
["용 공격 완료"] = {
298830,
},
["전기 활공"] = {
298833,
298849,
298881,
298882,
298888,
298889,
298890,
},
["관광 종료"] = {
298834,
298944,
299125,
},
["상급 물결의 영약"] = {
298836,
298842,
298843,
298845,
},
["상급 끝없는 심연의 영약"] = {
298837,
298846,
298847,
298848,
},
["상급 광대한 지평선의 영약"] = {
298839,
298850,
298851,
298852,
},
["상급 거스름너울의 영약"] = {
298841,
298853,
298854,
298855,
},
["채찍의 촉수"] = {
298856,
298857,
298866,
312258,
},
["더럽혀진 수호물"] = {
298858,
},
["상급 신비로운 영약"] = {
298859,
},
["상급 신비로운 가마솥"] = {
298860,
298861,
298862,
298863,
298864,
},
["바다 시뮬레이터"] = {
298869,
},
["폭풍 찢기"] = {
298870,
},
["주술사 구속"] = {
298871,
306322,
306323,
306324,
306325,
},
["통곡의 절규"] = {
298872,
298876,
},
["기록하기"] = {
298877,
},
["BfA 8.2 Patch Quest Launch"] = {
298879,
},
["길라 크로스와이어 - 기록하기"] = {
298880,
},
["선견자의 암호"] = {
298883,
},
["선견자의 선물"] = {
298884,
},
["선견자의 기원"] = {
298885,
},
["선견자의 신화"] = {
298886,
},
["선견자의 최후통첩"] = {
298887,
},
["잠식하는 화염"] = {
298891,
298905,
298963,
},
["짜릿한 아귀"] = {
298893,
},
["Temp Scene (DNT)"] = {
298896,
},
["출동 개시!"] = {
298898,
298900,
361936,
361942,
362868,
363786,
363808,
},
["Light Fog (DNT)"] = {
298899,
},
["괴저 위장"] = {
298906,
306095,
},
["저항의 바람"] = {
298910,
},
["녹아내린 충격"] = {
298911,
},
["블링트론 7000"] = {
298926,
298930,
},
["진모래말미꽃 대량 제분"] = {
298927,
},
["피아식별"] = {
298928,
},
["고동색 잉크"] = {
298929,
},
["아제로스의 심장 가열로 활성화"] = {
298931,
},
["거품 공격"] = {
298932,
298949,
298953,
},
["막기"] = {
298933,
401466,
1262073,
1262092,
1266836,
},
["정령 위장"] = {
298934,
},
["랄리아 수호자 소환"] = {
298937,
},
["화염 보호막 봉인"] = {
298939,
},
["나사 타격기"] = {
298940,
298942,
},
["루퍼트와 랄리아 신호"] = {
298941,
},
["증기분출"] = {
298943,
},
["발톱 가르기"] = {
298945,
},
["무차별 질주"] = {
298946,
298947,
298957,
},
["크시르 변장"] = {
298948,
},
["전자기 저항기"] = {
298950,
},
["휘감는 강풍"] = {
298951,
},
["불의 헌납"] = {
298952,
},
["야수의 광란"] = {
298954,
},
["균열 잠수부"] = {
298955,
},
["부식의 분출"] = {
298956,
358058,
358059,
358060,
372045,
373927,
395363,
449033,
449034,
449037,
1290154,
},
["손에 넣는 중..."] = {
298962,
298967,
298987,
300844,
300845,
300846,
},
["프리스티 - 조언 - 정중함 (JDA)"] = {
298964,
},
["강화 전쟁등껍질"] = {
298966,
298968,
},
["프리스티 - 조언 - 분노 (JDA)"] = {
298970,
},
["나즈자타 도입 영상"] = {
298972,
298976,
299078,
299079,
299081,
},
["릭터 들기"] = {
298973,
},
["Speak with Nathanos Kill Credit [DNT]"] = {
298977,
},
["크리스티 - 조언 - 정중함 (JDA)"] = {
298980,
},
["크리스티 - 조언 - 분노 (JDA)"] = {
298981,
},
["왕자 - 조언 - 정중함 (JDA)"] = {
298982,
},
["왕자 - 조언 - 분노 (JDA)"] = {
298983,
},
["익사한 하늘"] = {
298988,
},
["부르는 심연"] = {
298989,
298990,
},
["심연의 연금술사 돌"] = {
298995,
},
["분쇄의 연금술사 돌"] = {
298996,
},
["승천의 연금술사 돌"] = {
298997,
},
["오스미나이트 다리보호대"] = {
298998,
},
["강화된 오스미나이트 다리보호대"] = {
298999,
},
["띠매듭 오스미나이트 다리보호대"] = {
299000,
},
["오스미나이트 요대"] = {
299001,
},
["강화된 오스미나이트 요대"] = {
299002,
},
["띠매듭 오스미나이트 요대"] = {
299003,
},
["심연의 인조 반사경"] = {
299004,
},
["A5C-3N-D3D 인조 반사경"] = {
299005,
},
["충전된 A5C-3N-D3D 인조 반사경"] = {
299006,
},
["심연의 톱니회전 고글"] = {
299007,
},
["A5C-3N-D3D 톱니회전 고글"] = {
299008,
},
["충전된 A5C-3N-D3D 톱니회전 고글"] = {
299009,
},
["심연의 생체 이중렌즈"] = {
299010,
},
["A5C-3N-D3D 생체 이중렌즈"] = {
299011,
},
["충전된 A5C-3N-D3D 생체 이중렌즈"] = {
299012,
},
["심연의 직각 광학렌즈"] = {
299013,
},
["A5C-3N-D3D 직각 광학렌즈"] = {
299014,
},
["충전된 A5C-3N-D3D 직각 광학렌즈"] = {
299015,
},
["거대괴수 눈 실반지"] = {
299016,
},
["분쇄의 거대괴수 눈 실반지"] = {
299017,
},
["승천의 거대괴수 눈 실반지"] = {
299018,
},
["들춤 가죽 장화"] = {
299019,
},
["강화된 들춤 장화"] = {
299020,
},
["띠매듭 들춤 장화"] = {
299021,
},
["들춤 가죽 다리보호구"] = {
299022,
},
["강화된 들춤 다리보호구"] = {
299023,
},
["띠매듭 들춤 다리보호구"] = {
299024,
},
["바위비늘 장화"] = {
299025,
},
["강화된 바위비늘 장화"] = {
299026,
},
["띠매듭 바위비늘 장화"] = {
299027,
},
["바위비늘 경갑"] = {
299028,
},
["강화된 바위비늘 경갑"] = {
299029,
},
["띠매듭 바위비늘 경갑"] = {
299030,
},
["화려한 바다직물 장갑"] = {
299031,
},
["강화된 바다직물 장갑"] = {
299032,
},
["띠매듭 바다직물 장갑"] = {
299033,
},
["화려한 바다직물 짧은바지"] = {
299034,
},
["강화된 바다직물 짧은바지"] = {
299035,
},
["띠매듭 바다직물 짧은바지"] = {
299036,
},
["활주"] = {
299037,
299043,
},
["Reset Choice Quest [DNT]"] = {
299040,
},
["시냅스 회로 재정의"] = {
299042,
},
["Construction - Gears Visual - Flame Turret"] = {
299044,
},
["Construction - Gears Visual - Launch Pad"] = {
299045,
},
["서브루틴: 조각 모음"] = {
299047,
},
["용광로의 열기"] = {
299049,
299050,
310638,
},
["Scene Linger (DNT)"] = {
299052,
305665,
306153,
306288,
344301,
344303,
344385,
344934,
354006,
357533,
361474,
},
["탄도 분석"] = {
299053,
299054,
},
["서브루틴: 재측정"] = {
299062,
299064,
},
["주시의 눈"] = {
299066,
},
["자극하기"] = {
299067,
299107,
},
["물 마법부여"] = {
299068,
299069,
299272,
},
["장면 지연"] = {
299070,
},
["Q:56043 포기"] = {
299071,
299073,
299074,
},
["[DNT] 8.1.5 Outland Shadowmoon Valley Hotfix for Kul Tiran Netherwing Rep Bug WOW8-91333 (ELM)"] = {
299082,
},
["기계거미 번개"] = {
299086,
},
["충격적으로 효과적"] = {
299087,
},
["영토 점령"] = {
299090,
},
["레벤드레스로 비행"] = {
299092,
344599,
},
["딱딱가시 꼬마게"] = {
299100,
},
["왼쪽으로 밀기"] = {
299103,
},
["웜홀 생성기: 쿨 티라스"] = {
299105,
},
["웜홀 생성기: 잔달라"] = {
299106,
},
["절멸의 보주"] = {
299108,
299110,
299111,
},
["오른쪽으로 밀기"] = {
299113,
},
["앞으로 밀기"] = {
299114,
},
["Q:56044 포기"] = {
299116,
299117,
299118,
},
["승천의 보루로 비행"] = {
299119,
344595,
},
["말드락서스로 비행"] = {
299120,
334503,
344589,
},
["몽환숲으로 비행"] = {
299121,
344600,
},
["Speak with Lor'themar Credit [DNT]"] = {
299122,
},
["20% Wrapper - Rustbolt Rebellion"] = {
299123,
},
["5% Wrapper - Rustbolt Rebellion"] = {
299124,
},
["암시장 로봇 변장"] = {
299126,
},
["암호화된 암시장 라디오"] = {
299127,
299128,
300275,
},
["또 다른 미래"] = {
299129,
},
["NRG-100 Interact Creature Visuals"] = {
299130,
},
["이지라의 외발바이크 소환"] = {
299132,
},
["모델 W 타기"] = {
299134,
},
["동작 교체 - 노움 주점"] = {
299136,
},
["정보 저장고 조사"] = {
299140,
299143,
},
["GLOBAL - Hide Players (DNT)"] = {
299141,
322722,
},
["메카곤 평화감시단"] = {
299158,
},
["고철벼림 메카거미"] = {
299159,
},
["연막 지점 제외"] = {
299160,
299162,
},
["[DNT] Conversation: Ebonhorn"] = {
299161,
},
["Condition Aura - The Dragon's Spine"] = {
299163,
},
["불안정한 비전력"] = {
299165,
299166,
1232900,
},
["플라스마 파동"] = {
299167,
},
["모래 강타"] = {
299169,
},
["녹슨나사 저항선"] = {
299170,
},
["젤리 합치기"] = {
299176,
299177,
},
["뭉개기!"] = {
299182,
432474,
432480,
444349,
1251018,
},
["느조스의 환영"] = {
299184,
306114,
307237,
307254,
308880,
318448,
417520,
1243106,
1243114,
},
["메카바이 돌진 지점 제외"] = {
299185,
299187,
},
["모험가를 위한 실험용 증강상자"] = {
299186,
299536,
299537,
},
["불굴의 갑옷"] = {
299189,
},
["용사의 돌진"] = {
299190,
299191,
299195,
299197,
},
["요동치는 칼날"] = {
299192,
400073,
400206,
},
["안개의 힘"] = {
299196,
},
["축전기 폭발"] = {
299198,
},
["비행 모드 조정"] = {
299199,
},
["플라스마 용접기"] = {
299201,
299210,
},
["_JKL - ChangeVehicleTest - Ride"] = {
299202,
},
["키리안 성약의 단"] = {
299204,
299294,
},
["벤티르 성약의 단"] = {
299205,
299295,
},
["나이트 페이 성약의 단"] = {
299206,
299351,
},
["강령군주 성약의 단"] = {
299207,
299352,
},
["통통 격투"] = {
299208,
299209,
299211,
},
["공허 환영"] = {
299218,
299225,
299227,
299234,
299278,
302411,
1266776,
},
["[DNT] Objective 02 Participation"] = {
299228,
299229,
},
["[DNT] Rune Tracker"] = {
299230,
299233,
},
["[DNT] Check Runes"] = {
299231,
},
["[DNT] Credit - Objective 02"] = {
299232,
},
["Cosmetic - Void Conduit Influence"] = {
299244,
},
["오라 취소 제거"] = {
299245,
},
["[DNT] Carry Weapons"] = {
299247,
},
["고통받으라!"] = {
299249,
},
["여왕의 칙령"] = {
299250,
302161,
302266,
302267,
},
["복종하라!"] = {
299251,
},
["행진하라!"] = {
299252,
},
["멈춰라!"] = {
299253,
305488,
305499,
457875,
},
["함께하라!"] = {
299254,
},
["홀로서기!"] = {
299255,
305365,
},
["Cosmetic - SitGround and Drink Breakable (Kaja Cola)"] = {
299262,
},
["차량 타기 오라"] = {
299263,
409052,
},
["제재"] = {
299276,
355153,
},
["구워짐"] = {
299284,
401533,
},
["시간대 변위 서서히 어두워짐"] = {
299285,
},
["모네라이트 경량화 발굽보호대"] = {
299291,
},
["공간의 파문"] = {
299306,
299307,
299309,
299310,
302731,
302732,
302770,
302778,
302780,
302864,
302910,
302982,
302983,
},
["공허의 파편"] = {
299327,
299394,
299395,
299401,
1235130,
1235136,
},
["[DNT] Keg Tapping"] = {
299339,
},
["문어발 휘감기"] = {
299379,
},
["Victory Scene (DNT)"] = {
299380,
},
["...상어가 빠지면 아쉽지!"] = {
299381,
},
["자극하는 먹구름"] = {
299388,
299389,
},
["Fog Cloud [DNT]"] = {
299390,
},
["불의 부름"] = {
299391,
378255,
},
["번개의 부름"] = {
299392,
},
["Burning Embrace"] = {
299396,
},
["[DNT] Hivemother Rep Turn-In"] = {
299397,
299398,
299399,
303685,
},
["[DNT] Drone Rep Turn-In"] = {
299402,
299403,
299404,
303704,
},
["[DNT] Honey Bee Rep Turn-In"] = {
299405,
299406,
299407,
303709,
},
["[DNT] Queen Rep Turn-In"] = {
299408,
299409,
299410,
303707,
},
["고동치는 어둠"] = {
299412,
299435,
428510,
},
["충전된 코일"] = {
299415,
299416,
299417,
301689,
301691,
301692,
456617,
456619,
},
["대양의 부름"] = {
299418,
299421,
299427,
299555,
},
["불꽃의 창"] = {
299419,
},
["연막에서 튀어나옴"] = {
299420,
},
["연막에서 전기 활공"] = {
299422,
},
["얼어붙은 탄막"] = {
299423,
299424,
299425,
299426,
299532,
392493,
392496,
392498,
1223020,
1223021,
1223024,
},
["오작동: 전동축 결함!"] = {
299431,
},
["오작동: 억제기 결함!"] = {
299432,
},
["성난 발구르기"] = {
299434,
299806,
299807,
440448,
},
["오작동: 치명적인 결함!"] = {
299437,
},
["보호받는 칙령"] = {
299440,
},
["Cosmetic - Chef's Hat visual for Ogres"] = {
299441,
},
["Totem Of Concealment Area Trigger Cancel [DNT]"] = {
299442,
},
["반발 보호막"] = {
299443,
396964,
},
["벌지기의 고글"] = {
299445,
},
["[DNT] Despawn Stalker"] = {
299446,
},
["분해기"] = {
299449,
299450,
},
["서브루틴: 비상 복구"] = {
299453,
},
["지진 강화"] = {
299454,
},
["복제 프로토콜"] = {
299455,
},
["Pylon 1"] = {
299456,
},
["분해 프로토콜"] = {
299457,
301990,
},
["모구 석상"] = {
299461,
},
["재생의 축전기"] = {
299467,
},
["비전 칼날"] = {
299468,
299470,
1252909,
1252910,
1265561,
},
["도륙의 베기"] = {
299474,
},
["멍.멍."] = {
299475,
299477,
299479,
},
["Pylon 2"] = {
299476,
},
["조갯살 놓기"] = {
299478,
},
["녹색 비룡 신호"] = {
299480,
},
["출입 금지됨"] = {
299482,
},
["Around Front Door (DNT)"] = {
299483,
},
["Around Cooking Area (DNT)"] = {
299486,
},
["약초채집 기법: 진모래말미꽃 (3 등급)"] = {
299487,
306371,
306372,
},
["Pylon 3"] = {
299488,
},
["속공"] = {
299496,
299497,
299500,
},
["기술 유람"] = {
299498,
},
["검객 이노와리"] = {
299501,
299896,
},
["나노 절단기"] = {
299502,
},
["[DNT] Ping Stalker"] = {
299505,
325615,
335824,
},
["고철 작렬"] = {
299535,
302178,
},
["채광 기법: 오스미나이트 광맥 (3 등급)"] = {
299543,
306361,
306362,
},
["칼렉 신호"] = {
299547,
},
["순간이동: I 층"] = {
299548,
},
["조각상 이동"] = {
299549,
299553,
},
["첫 번째 위치"] = {
299556,
},
["두 번째 위치"] = {
299558,
},
["세 번째 위치"] = {
299561,
},
["사령관의 격노"] = {
299563,
299575,
},
["Arcane Beam A to B [DNT]"] = {
299567,
},
["폭발하는 힘의 두루마리"] = {
299569,
299576,
299577,
299589,
299693,
300366,
300384,
},
["비전 순간이동"] = {
299570,
1254582,
1254588,
1254589,
1254590,
1261168,
1261169,
1261175,
1276119,
},
["Arcane Beam B to C [DNT]"] = {
299571,
},
["Arcane Beam C to D [DNT]"] = {
299573,
},
["Arcane Beam D to A [DNT]"] = {
299574,
},
["고대의 잔류물"] = {
299585,
301759,
301764,
},
["해파리 튀어 오르기"] = {
299586,
299592,
},
["괴저 안개"] = {
299590,
},
["공포의 장막"] = {
299591,
299616,
},
["공포의 관문"] = {
299617,
299708,
299709,
299720,
299721,
299722,
300364,
301426,
301427,
301433,
},
["악어"] = {
299618,
},
["공포의 영역에 공포의 소환사 소환"] = {
299621,
},
["타락 처치"] = {
299622,
},
["장비 검수자 코그스타"] = {
299623,
},
["간지러미"] = {
299626,
},
["Prismatic Barrier, Cosmetic [DNT]"] = {
299627,
},
["나즈자타 전투 승리"] = {
299631,
299632,
},
["나즈자타 PvP 이벤트 도입 음악 얼라이언스"] = {
299645,
},
["나즈자타 PvP 이벤트 도입 음악 호드"] = {
299646,
},
["나즈자타 전투 패배"] = {
299647,
299648,
},
["솟아나는 기름"] = {
299650,
},
["현란한 수류탄 발사"] = {
299654,
299655,
},
["[DNT] Lantern Tracker"] = {
299656,
},
["[DNT] Check Lanterns"] = {
299657,
},
["[DNT] Credit - Objective 03 Complete"] = {
299658,
},
["채광 기법: 오스미나이트 융기 (3 등급)"] = {
299659,
306363,
306364,
},
["네파리안"] = {
299660,
},
["계약서: 안코안"] = {
299661,
299665,
299666,
299667,
},
["계약서: 속박 풀린 자"] = {
299662,
299668,
299669,
299670,
},
["물의 자양분"] = {
299663,
},
["계약서: 녹슨나사 저항군"] = {
299664,
299671,
},
["계약서: 라자니"] = {
299672,
308188,
},
["계약서: 울둠 협의회"] = {
299673,
308189,
},
["xxx더미 시각 효과 주문"] = {
299690,
},
["로켓추진기 (화염 + 동작 포함)"] = {
299692,
},
["영구 죽은 척하기 (익사 0%)"] = {
299700,
},
["어둠의 통로"] = {
299702,
299703,
299705,
299706,
},
["차원문 선택"] = {
299711,
},
["잭에게 명령"] = {
299715,
},
["쉬엔의 은총"] = {
299727,
299853,
},
["니우짜오의 은총"] = {
299728,
299812,
},
["맞춤 생성"] = {
299729,
},
["Cosmetic - Hold Salute (Gnome)"] = {
299730,
},
["천신의 간택"] = {
299732,
},
["사냥감 소환"] = {
299733,
},
["대칭 부대 소환"] = {
299735,
299736,
299737,
},
["이중 절단"] = {
299742,
},
["파도칼날"] = {
299743,
},
["안코안의 노래"] = {
299744,
},
["전투의 부름"] = {
299745,
304224,
390623,
},
["물 광선"] = {
299749,
299800,
304221,
},
["깊이 찌르기"] = {
299750,
},
["갈고리 창"] = {
299751,
299799,
},
["뱀장어 덫"] = {
299752,
299802,
304211,
},
["상급 뱀장어 덫"] = {
299753,
299803,
},
["심연추적자의 기운"] = {
299754,
304212,
},
["태풍의 소용돌이"] = {
299755,
299804,
304222,
},
["파도의 춤"] = {
299756,
299826,
304225,
},
["치유의 찜질약"] = {
299757,
},
["원기 회복의 붕대"] = {
299758,
},
["팽창산호 위장"] = {
299759,
},
["잔지르 막기 방패"] = {
299762,
},
["해일의 수정"] = {
299764,
},
["행운의 치악룡 발톱"] = {
299766,
},
["전략적인 안목"] = {
299767,
299872,
},
["찌르고 쑤시기"] = {
299768,
449768,
},
["약화의 베기"] = {
299769,
299871,
},
["심연의 지느러미"] = {
299770,
},
["심연 송곳니"] = {
299771,
},
["격돌하는 지진해일"] = {
299772,
299904,
},
["고둥 강타"] = {
299773,
304697,
304698,
},
["따개비 붙은 부적"] = {
299776,
},
["해일 폭풍"] = {
299778,
299881,
457442,
},
["해일 폭우"] = {
299779,
299880,
299899,
},
["큰 물보라"] = {
299780,
387719,
458166,
},
["소금물 화살"] = {
299781,
},
["돌무지 껍질"] = {
299783,
},
["연금술사의 힘"] = {
299788,
},
["연금술사의 민첩성"] = {
299789,
},
["연금술사의 지능"] = {
299790,
},
["비밀 지연"] = {
299793,
},
["정보 있음"] = {
299794,
299795,
299797,
368221,
},
["빈 정보 저장고"] = {
299796,
},
["아즈샤라의 총애"] = {
299808,
},
["침전물 숨결"] = {
299809,
299811,
},
["멀록 운반"] = {
299814,
1287350,
},
["[DNT] Teleport - Halls of Origination"] = {
299816,
306696,
},
["Pylon Final"] = {
299817,
299916,
},
["[DNT] Ping Wolf"] = {
299820,
},
["부식된 송곳니"] = {
299821,
},
["Transform Wolf"] = {
299823,
},
["그물 내려놓기"] = {
299827,
},
["빙하 파열"] = {
299828,
299844,
299854,
},
["[DNT] Flag Tracking Quest: Talked to Barry"] = {
299829,
},
["Test (DNT)"] = {
299840,
310966,
374325,
1285448,
},
["전자거미 복제기"] = {
299841,
299842,
299847,
301499,
},
["녹슨나사 깃발"] = {
299846,
},
["천신의 명료함"] = {
299849,
},
["얼어붙은 가시"] = {
299850,
},
["[DNT] Credit - Objective Complete"] = {
299851,
313446,
315449,
},
["쉬엔 부르기"] = {
299852,
},
["젤리 자석"] = {
299858,
},
["모험가를 위한 고성능 증강상자"] = {
299864,
},
["정신의 덫"] = {
299865,
299866,
299867,
299870,
304342,
304343,
304346,
304350,
},
["Play Exit RTC Alliance [DNT]"] = {
299868,
},
["차원문: 나즈자타"] = {
299873,
300292,
},
["차원문 효과: 나즈자타"] = {
299874,
300293,
},
["항구 착륙"] = {
299877,
},
["힘의 수호물 돌진"] = {
299886,
},
["느조스의 보호"] = {
299898,
301799,
},
["휴식 적용"] = {
299902,
344344,
384058,
1283251,
},
["융합 연소"] = {
299905,
299906,
},
["가짜 바위 - 플레이어 (역순 시전)"] = {
299907,
},
["귀동냥"] = {
299908,
},
["유지의 논리 고리"] = {
299909,
},
["재가동 비트 고리"] = {
299910,
301861,
},
["처치 점수 - 기계 상자"] = {
299912,
},
["대화 취소"] = {
299913,
316827,
318202,
348222,
349051,
349205,
367242,
411291,
411295,
414472,
419702,
428462,
428463,
428602,
464608,
466104,
1241469,
1246842,
1265379,
},
["부산스러운 돌진"] = {
299914,
299915,
299917,
300550,
},
["충전된 개벌꾼 소환"] = {
299920,
},
["플레이어가 심장의 가열로 근처에 있음"] = {
299921,
},
["충전된 녹슨로봇 소환"] = {
299924,
},
["무효화의 작렬"] = {
299925,
},
["충전된 전자거미 소환"] = {
299926,
299927,
},
["심연의 연금술"] = {
299928,
},
["소의 방벽"] = {
299929,
},
["스위치"] = {
299945,
311809,
1293357,
},
["왕의 파편"] = {
299950,
},
["모험가를 위한 상상초월 증강상자"] = {
299952,
},
["상호작용 (로켓추진기를 타고 잠수함 갑판까지)"] = {
299953,
},
["여왕 앞에 머리를 조아려라"] = {
299963,
299964,
},
["염수 작렬"] = {
299965,
},
["피지느러미 집결"] = {
299967,
299972,
299976,
299978,
},
["통통 격투 우두머리 생성 대화"] = {
299969,
305551,
},
["공포증 선택"] = {
299974,
},
["윙윙거리는 칼날"] = {
299979,
299983,
},
["Tussel Tonks Boss Defeated Conversation"] = {
299980,
},
["공성"] = {
299987,
299993,
300032,
300037,
300080,
300101,
301596,
301598,
302450,
307904,
307907,
333172,
333174,
333176,
},
["공기 채운 주머니"] = {
299997,
303326,
},
["심연 보석세공"] = {
300006,
},
["심연 마법부여"] = {
300007,
},
["심연 주문각인"] = {
300008,
300014,
},
["마력 쇄도의 보주 소환"] = {
300017,
300059,
},
["과충전의 보주"] = {
300019,
300069,
},
["Mount Construction Tracking Quest 1 (no Phase Shift) (Right Bot Job)"] = {
300021,
},
["산성 저항"] = {
300025,
304105,
},
["Prince Area Trigger"] = {
300029,
},
["하피 브로크 낚아채기"] = {
300030,
},
["크렐룬 지속효과"] = {
300033,
},
["심연 요리"] = {
300034,
300036,
},
["KUJO Intro Conversation"] = {
300042,
305684,
},
["심연 대장기술"] = {
300044,
},
["Conveyor Gauntlet Conversation"] = {
300045,
},
["사기꾼의 알록달록 망토"] = {
300047,
},
["심연 가죽세공"] = {
300048,
},
["심연 재봉술"] = {
300051,
},
["심연 기계공학"] = {
300056,
},
["Quest Boss Hunter Killer - Player Tester"] = {
300060,
300084,
},
["심연 낚시"] = {
300068,
},
["심연 약초채집"] = {
300070,
},
["세계맥의 은혜"] = {
300071,
300843,
300851,
324052,
},
["심연 무두질"] = {
300072,
},
["심연 채광"] = {
300073,
},
["압력 쇄도"] = {
300074,
302208,
},
["재앙적 실패"] = {
300076,
385572,
},
["말하기"] = {
300085,
419587,
},
["포기 시 촉수 생성"] = {
300090,
},
["촛대"] = {
300093,
},
["일시적인 이성"] = {
300100,
},
["연기 배출"] = {
300102,
300177,
},
["능력 호출: 모든 영역 개방"] = {
300103,
300808,
},
["얼라이언스 전쟁 깃발"] = {
300104,
300922,
},
["키라의 지원"] = {
300107,
},
["얼라이언스 군기"] = {
300108,
300314,
},
["령 줄기"] = {
300112,
300113,
},
["선견자 오리"] = {
300116,
},
["업로드: 고철박사의 발염 장치"] = {
300121,
},
["고철박사의 발염 장치"] = {
300122,
},
["결속의 논리 고리"] = {
300123,
},
["분열의 논리 고리"] = {
300124,
},
["반복의 논리 고리"] = {
300125,
},
["강제효율증대 비트 고리"] = {
300126,
301886,
},
["누전의 비트 고리"] = {
300127,
301887,
},
["보호의 비트 고리"] = {
300128,
301884,
},
["자폭 프로토콜"] = {
300129,
},
["트로그 보호모 4 (고글)"] = {
300130,
},
["쓰레기술자"] = {
300134,
},
["탐지돌"] = {
300135,
300328,
300539,
},
["알 파열"] = {
300137,
},
["대왕거미전차 포탑"] = {
300138,
},
["샘물"] = {
300139,
300157,
},
["양극산화 굴절 손목판금"] = {
300140,
},
["호드 군기"] = {
300141,
300925,
},
["다중가상실행 손목싸개"] = {
300142,
301564,
},
["금도금 초전도체"] = {
300143,
},
["호드 전쟁 깃발"] = {
300144,
300923,
},
["정전기 유도"] = {
300145,
},
["치악룡 물풀추적자"] = {
300146,
},
["깊은산호 치악룡"] = {
300147,
},
["조용한 글라이더"] = {
300149,
},
["파비우스"] = {
300150,
},
["먹비늘 심연수색자"] = {
300151,
},
["바다군마"] = {
300152,
},
["진홍색 바다군마"] = {
300153,
},
["은빛 바다군마"] = {
300154,
},
["[DNT] Chowdown Organizer"] = {
300158,
},
["[DNT] Cosmetic - Flower Base (Medium)"] = {
300164,
},
["사람-컴퓨터 접속기"] = {
300168,
},
["보물 확인"] = {
300169,
},
["태엽장치 심장"] = {
300170,
300173,
300174,
300210,
},
["업로드: 모험가를 위한 실험용 증강상자"] = {
300176,
},
["업로드: 야수로봇 동력공급기"] = {
300178,
},
["업로드: 메카냥 광선 표시기"] = {
300179,
},
["Riding Macaw - Exit at Start"] = {
300180,
},
["업로드: G99.99 땅상어"] = {
300181,
},
["업로드: 비상 로켓닭"] = {
300182,
},
["업로드: 고철 덫"] = {
300183,
},
["업로드: 녹슨나사 저항군 휘장"] = {
300184,
},
["업로드: 녹슨나사 징발품"] = {
300185,
},
["업로드: 녹슨나사 맥주 냉장고"] = {
300186,
},
["업로드: 녹슨나사 축음기"] = {
300187,
},
["고철 대포"] = {
300188,
},
["업로드: 프로토콜 이전 장치"] = {
300189,
},
["업로드: 기계 간식"] = {
300190,
},
["업로드: 디지털화 홀로그램 중계체"] = {
300191,
},
["업로드: 비상용 수리 장비"] = {
300192,
},
["업로드: 긴급 동력공급기"] = {
300193,
},
["업로드: 송사리 통조림"] = {
300194,
},
["Scrap Cannon Cosmetic"] = {
300195,
},
["업로드: 머머리-371"] = {
300196,
},
["업로드: 전투 상자"] = {
300197,
},
["업로드: 모험가를 위한 상상초월 증강상자"] = {
300198,
},
["업로드: 모험가를 위한 고성능 증강상자"] = {
300199,
},
["충격 코일"] = {
300207,
},
["업로드: 개인용 시간 재배열기"] = {
300208,
},
["업로드: 주황색 분무로봇"] = {
300209,
},
["잠김"] = {
300212,
320051,
320172,
320173,
320457,
320458,
320459,
320460,
320482,
343641,
352837,
352884,
355276,
355277,
355278,
376718,
376719,
376720,
376721,
1237384,
1283778,
1303092,
1303301,
1303306,
1303307,
1303311,
1303312,
1303313,
1303314,
1303972,
1308919,
1309193,
1310203,
},
["Ping Kalec"] = {
300213,
},
["비행 잠금 해제: 쿠아폰"] = {
300214,
},
["업로드: 초록색 분무로봇"] = {
300215,
},
["업로드: 파란색 분무로봇"] = {
300216,
},
["업로드: 다용도 기계손톱"] = {
300217,
},
["업로드: 소형로봇 XD"] = {
300218,
},
["업로드: 완벽하게 들어맞는 차동 장치"] = {
300219,
},
["업로드: 반중력 추진기"] = {
300220,
},
["업로드: 녹슨나사 소형 포탑"] = {
300221,
},
["업로드: 안녕로봇 패거리"] = {
300222,
},
["이성의 벽"] = {
300223,
300264,
305934,
},
["업로드: 암호화된 암시장 라디오"] = {
300224,
},
["업로드: 재절차적으로 생성된 천공 카드"] = {
300225,
},
["Upload: TK32[DNT]"] = {
300226,
},
["Upload: TK33[DNT]"] = {
300227,
},
["Upload: TK34[DNT]"] = {
300228,
},
["Upload: TK35 [DNT]"] = {
300229,
},
["Upload: TK36[DNT]"] = {
300230,
},
["Upload: TK37[DNT]"] = {
300231,
},
["Upload: TK38[DNT]"] = {
300232,
},
["Upload: TK39[DNT]"] = {
300233,
},
["Upload: TK40[DNT]"] = {
300234,
},
["Upload: TK41[DNT]"] = {
300235,
},
["Upload: TK42[DNT]"] = {
300236,
},
["Upload: TK43[DNT]"] = {
300237,
},
["[DNT] Client Scene"] = {
300238,
},
["Upload: TK44[DNT]"] = {
300239,
},
["청취"] = {
300243,
300247,
300248,
300249,
300250,
300252,
300253,
300254,
300255,
300256,
300262,
300263,
},
["분노의 급류"] = {
300244,
},
["비행 경로 따라가기"] = {
300246,
301203,
},
["고대의 수호물 비활성화"] = {
300258,
300298,
300299,
300301,
300303,
300304,
300305,
300306,
300311,
300327,
300329,
300330,
300339,
300340,
300341,
300343,
300350,
300891,
},
["개인용 시간 재배열기"] = {
300265,
},
["주황색 분무로봇"] = {
300266,
},
["초록색 분무로봇"] = {
300267,
},
["파란색 분무로봇"] = {
300268,
},
["다용도 기계손톱"] = {
300269,
301054,
},
["소형로봇 XD"] = {
300270,
301055,
},
["완벽하게 들어맞는 차동 장치"] = {
300271,
},
["반중력 추진기"] = {
300272,
302677,
303841,
},
["녹슨나사 소형 포탑"] = {
300273,
302841,
302843,
},
["안녕로봇 패거리"] = {
300274,
302882,
302883,
378032,
},
["부화장 알"] = {
300276,
},
["재절차적으로 생성된 천공 카드"] = {
300277,
},
["전류 발진기"] = {
300278,
},
["사슬 작열코일"] = {
300279,
},
["TK34[DNT]"] = {
300280,
},
["TK35[DNT]"] = {
300281,
},
["TK36[DNT]"] = {
300282,
},
["TK37[DNT]"] = {
300283,
},
["TK38[DNT]"] = {
300284,
},
["TK39[DNT]"] = {
300285,
},
["TK40[DNT]"] = {
300286,
},
["TK41[DNT]"] = {
300287,
},
["TK42[DNT]"] = {
300288,
},
["TK43[DNT]"] = {
300289,
},
["TK44[DNT]"] = {
300290,
},
["예.비.부.품 상자"] = {
300291,
},
["[DNT] Chowdown Winner"] = {
300295,
},
["급속 강하"] = {
300302,
322724,
322725,
324480,
324482,
391313,
391707,
391725,
},
["해일 분무"] = {
300309,
300373,
},
["부유의 물"] = {
300313,
},
["알렉스트라자 신호"] = {
300315,
300316,
300317,
306353,
306354,
306355,
},
["Shadowy Ghost Pet Visual"] = {
300319,
},
["생각 - 가즈로 - 호드"] = {
300320,
},
["생각 - 가즈로 - 얼라이언스"] = {
300321,
},
["생각 - 왕자 에라즈민"] = {
300322,
},
["생각 - 오버스파크 - 얼라이언스"] = {
300323,
},
["생각 - 오버스파크 - 호드"] = {
300324,
},
["금뚜라미"] = {
300325,
},
["생각 - 워렌 기어하트"] = {
300326,
},
["생각 - 크리스티 펀치코그"] = {
300331,
},
["영구 죽은 척하기 (기절, 추적 불가, 면역)"] = {
300332,
381913,
431790,
441883,
441884,
},
["생각 - 그리젝"] = {
300333,
},
["생각 - 새피"] = {
300336,
},
["생각 - 재활용꾼 컬청크"] = {
300338,
},
["곰 숙련"] = {
300346,
},
["크로미 순간이동"] = {
300347,
343942,
},
["메리스라 순간이동"] = {
300348,
},
["표범 숙련"] = {
300349,
},
["쇄도의 주먹"] = {
300351,
300353,
300354,
300355,
320759,
},
["생각 - 플립 퀵차지"] = {
300356,
},
["생각 - 프리스티 퀵차지"] = {
300357,
},
["생각 - 리켓"] = {
300358,
},
["생각 - 코크 스터트가드"] = {
300360,
},
["생각 - 볼튼 스프링스파크"] = {
300361,
},
["Final Word Visual"] = {
300362,
},
["유령 새끼용"] = {
300367,
},
["티라가드로 이동"] = {
300372,
},
["전투 약화 효과 제거"] = {
300376,
},
["푸른빛 하늘날개 타기"] = {
300377,
},
["[DNT] Remove Item"] = {
300380,
381600,
381895,
381941,
382462,
414389,
414435,
415966,
440796,
449346,
454946,
1247692,
1278995,
1284595,
1289570,
1289577,
},
["속성 제어기"] = {
300383,
},
["학살포"] = {
300385,
300388,
300411,
300412,
300426,
},
["꼬마술사"] = {
300387,
},
["[DNT] Cosmetic - Hozen Squid Hat"] = {
300389,
},
["크리스티 펀치코그 이후"] = {
300390,
},
["10% 마무리 - 녹슨나사 저항단"] = {
300391,
},
["이지라 기어스원 소환"] = {
300392,
300393,
},
["열성의 화살"] = {
300395,
},
["Ping Dragons"] = {
300397,
},
["알렉스트라자 순간이동"] = {
300398,
},
["[DNT] Ping Huxzar 1"] = {
300399,
},
["[DNT] Ping Elryna 1"] = {
300400,
},
["[DNT] Ping Snapdragon 1"] = {
300401,
},
["의식 장면"] = {
300402,
},
["천둥의 주먹"] = {
300403,
300404,
},
["[DNT] Cosmetic - Hozen Squid Head"] = {
300405,
},
["[DNT] Brew Channel"] = {
300406,
},
["초광신도 괴수"] = {
300408,
},
["Cosmetic - Hozen Idol"] = {
300413,
},
["[DNT] Create Complimentary Brewfest Sampler"] = {
300418,
},
["어르기"] = {
300419,
},
["통솔"] = {
300421,
301064,
},
["[DNT] Brew Omni"] = {
300422,
},
["병력 충원"] = {
300423,
300984,
300985,
300986,
300987,
1233782,
},
["[DNT] Brew Explosion"] = {
300425,
},
["궁전 입구"] = {
300430,
305611,
305613,
},
["순간이동: 작전명: 메카곤"] = {
300433,
},
["더럽혀진 심장"] = {
300435,
},
["휘감는 사술"] = {
300436,
},
["더럽혀진 심장 정화"] = {
300437,
},
["최하급 이동 속도+"] = {
300438,
},
["반응성 물거품"] = {
300440,
300493,
},
["[DNT] Brewfest Reveler"] = {
300441,
300442,
300443,
300444,
300445,
300446,
300447,
300448,
300449,
300450,
300451,
300452,
300453,
300454,
300455,
300456,
300457,
300458,
300459,
300460,
300461,
300462,
},
["[DNT] Laser Eyes"] = {
300463,
},
["소형 산출 장치"] = {
300465,
},
["모든 제작법 표시"] = {
300467,
},
["[DNT] Kua Kill Credit"] = {
300468,
},
["[DNT] 이벤트 생명체 생존"] = {
300469,
},
["결의의 수의"] = {
300470,
317388,
317389,
317407,
317408,
317409,
317410,
317411,
317412,
317413,
317414,
317415,
317416,
317417,
317418,
317419,
318389,
391823,
},
["Damaged Visual FX"] = {
300471,
},
["Baker 소환"] = {
300475,
},
["Jump Trigger Visual"] = {
300477,
332479,
338297,
},
["분할 통치"] = {
300478,
300480,
305415,
307331,
307332,
},
["순간이동: 메카곤 던전 출구"] = {
300481,
},
["우두머리 01 처치"] = {
300482,
305618,
305619,
},
["여왕 아즈샤라 도발"] = {
300483,
},
["가짜 퀘스트 NPC"] = {
300484,
},
["힘의 수호물 활성화"] = {
300490,
303175,
303697,
},
["도약 재사용 대기시간"] = {
300495,
},
["광신의 분출"] = {
300500,
301807,
301808,
},
["플레이어에게 광기의 독단 경고"] = {
300501,
},
["비전 숙련"] = {
300502,
385441,
1236712,
1236721,
1241729,
},
["[DNT] Unpowered"] = {
300505,
},
["[DNT] Maintain Summon: Kelya"] = {
300506,
300509,
},
["새로운 발명품 난상 토론"] = {
300507,
},
["약화 사술"] = {
300508,
},
["조용한 자살 (화염)"] = {
300510,
},
["잠긴 제조법 숨기기"] = {
300511,
},
["[DNT] Ping Kelya 1"] = {
300513,
},
["[DNT] Power Beam"] = {
300516,
300767,
300776,
300778,
300779,
300780,
300781,
300782,
300783,
1230797,
},
["이벤트 생명체 패배"] = {
300517,
},
["아즈샤라의 노래"] = {
300524,
303706,
303712,
303717,
},
["정신의 조각칼"] = {
300526,
300529,
300530,
},
["인지부조화"] = {
300527,
},
["이성의 파멸"] = {
300528,
},
["장벽"] = {
300531,
300532,
},
["발품팔이!"] = {
300533,
300534,
300535,
300536,
300537,
300538,
},
["[DNT] Place Blessing"] = {
300540,
},
["축복 놓기"] = {
300541,
},
["희망의 노래"] = {
300543,
300544,
},
["거대한 파열"] = {
300545,
300546,
},
["얼음 포화"] = {
300552,
300553,
300554,
300555,
300556,
},
["PvP Supply Drop Open - Horde Wins (Nazjatar)"] = {
300558,
},
["PvP Supply Drop Open - Alliance Wins (Nazjatar)"] = {
300559,
},
["[DNT] Summon Magni"] = {
300564,
300565,
311104,
311105,
},
["중앙 방 드러남"] = {
300567,
},
["장어 우두머리 접근"] = {
300568,
},
["보관소 과부하"] = {
300569,
300572,
},
["첫 번째 마력의 샘 파괴"] = {
300570,
},
["플레이어 조각상"] = {
300571,
300583,
300589,
},
["플레이어 조각상 소환"] = {
300574,
300588,
},
["분노 우두머리 접근"] = {
300578,
300992,
},
["나가 여왕의 의지"] = {
300579,
},
["마지막 마력의 샘 파괴"] = {
300580,
},
["궁전 속 암흑의 존재"] = {
300581,
},
["애쉬베인 배신당함"] = {
300582,
},
["현실의 차원문"] = {
300584,
302198,
302200,
302202,
302219,
303297,
},
["애쉬베인 처치"] = {
300585,
},
["부화장 접근"] = {
300586,
},
["솟구치는 용천수"] = {
300590,
300593,
300595,
},
["나가 의회 접근"] = {
300591,
},
["나가 의회 처치"] = {
300594,
},
["느조스의 전령 접근"] = {
300597,
},
["기록의 타락"] = {
300598,
},
["관통의 창"] = {
300600,
300601,
300602,
300604,
300607,
302709,
454352,
454357,
},
["[DNT] Summon Alemental Keg"] = {
300603,
302811,
},
["느조스의 전령 처치"] = {
300608,
},
["송곳니 물어뜯기"] = {
300610,
357953,
},
["구속의 물풀"] = {
300611,
300614,
300653,
300684,
},
["신경 강화"] = {
300612,
},
["탈것 장비 로그인 확인"] = {
300617,
},
["표적 표시"] = {
300618,
},
["오스미나이트 대량 보석 추출"] = {
300619,
},
["사용 권한: 충전소"] = {
300623,
300627,
300765,
300794,
},
["샨드리스 페더문 소환"] = {
300632,
301420,
},
["샨드리스 페더문이 가까이에 있음"] = {
300633,
301415,
},
["까마귀 - 처치"] = {
300637,
},
["취소 + 대화 시작"] = {
300639,
},
["첫 번째 비전술사 탈리스라가 가까이에 있음"] = {
300641,
302227,
},
["지상 탈것 강제 허용"] = {
300644,
},
["[DNT] Conversation - First Pack Death"] = {
300649,
},
["숨막히는 매연"] = {
300650,
446328,
446332,
458430,
},
["20% 마무리 - 녹슨나사 저항단"] = {
300652,
300654,
301803,
},
["비늘 소환"] = {
300655,
300823,
},
["[DNT] Ping - Trap Room RP"] = {
300658,
},
["잠식하는 수액"] = {
300659,
},
["신병들"] = {
300662,
300666,
300680,
},
["린디 수호자 소환"] = {
300664,
},
["[DNT] Ping Direhorn - Near Grass"] = {
300673,
},
["알라리아 수호자 소환"] = {
300677,
},
["[DNT] Update Phases"] = {
300679,
301744,
359620,
368213,
418843,
440618,
440623,
453079,
1288753,
},
["피어나는 영광 만들기"] = {
300692,
},
["불굴의 영혼"] = {
300695,
316911,
340843,
457427,
},
["회전하는 자동제압로봇"] = {
300696,
300708,
},
["비욘 수호자 소환"] = {
300697,
300700,
},
["서리맹독 주입"] = {
300698,
300699,
},
["서리얼음"] = {
300701,
},
["[DNT] Conversation - First Trap Deactivated"] = {
300703,
},
["[DNT] Conversation - Last Trap Deactivated"] = {
300704,
},
["부패성 타락"] = {
300705,
},
["독성 촉수"] = {
300706,
},
["순간이동: 아즈샤라의 광채"] = {
300710,
},
["순간이동: 검은바다 거수"] = {
300711,
},
["순간이동: 여군주 애쉬베인"] = {
300712,
},
["순간이동: 부화장"] = {
300713,
442925,
},
["굴레를 벗어난 격노의 물약"] = {
300714,
300717,
300749,
300750,
300751,
},
["광선 소환"] = {
300716,
315359,
},
["부패성 대지"] = {
300719,
300962,
},
["순간이동: 나가 의회"] = {
300720,
},
["회전하는 자동제압로봇 광선"] = {
300721,
},
["순간이동: 자쿨"] = {
300723,
},
["순간이동: 아즈샤라"] = {
300724,
},
["Cancel NRG-100 Auras + Flag Tracking Quest"] = {
300726,
},
["키라 수호자 소환"] = {
300727,
},
["활력의 단두대"] = {
300730,
300731,
},
["만족의 단두대"] = {
300733,
},
["[DNT] Ping - Watcher Boss Defeated"] = {
300737,
},
["전기 등반"] = {
300739,
300740,
},
["폭주하는 치유의 물약"] = {
300741,
300744,
300752,
300753,
300754,
},
["Insatiable Torment [DNT]"] = {
300742,
},
["타락자의 보호막"] = {
300746,
},
["천신의 발톱"] = {
300747,
},
["밤그늘 만들기"] = {
300748,
},
["박멸의 폭발"] = {
300755,
},
["경계하는 현자의 마노"] = {
300756,
},
["[DNT] Console Visual"] = {
300758,
359941,
},
["[DNT] Powered"] = {
300763,
},
["닭 들기"] = {
300766,
},
["생명강탈자의 칼날"] = {
300771,
300772,
347976,
347977,
},
["수액 물결"] = {
300774,
300777,
300787,
300816,
371967,
371970,
371973,
372028,
372039,
},
["순간이동: 나즈자타 공격대"] = {
300775,
},
["사용 권한 구매"] = {
300790,
},
["[DNT] Cooldown"] = {
300792,
397482,
},
["열린 문"] = {
300793,
},
["드러나지 않은 자의 손길"] = {
300796,
300803,
},
["골수뿌리 만들기"] = {
300798,
},
["[DNT] Wayshrine Vehicle"] = {
300799,
},
["소용돌이치는 파도"] = {
300805,
300806,
},
["신비로운 보루"] = {
300813,
300814,
},
["플럭스 - 불평 (JDA)"] = {
300815,
},
["하피 호드 낚아채기"] = {
300819,
},
["분리의 명가 전서"] = {
300830,
302188,
},
["Kill Credit: Heart Forge"] = {
300831,
},
["화산 압력"] = {
300832,
},
["Kill Credit: Major Interact"] = {
300833,
},
["[DNT] Summon Dark Iron Cog"] = {
300834,
302812,
},
["농밀한 힘"] = {
300835,
},
["Ping Alliance to Summon Harpy (DNT)"] = {
300836,
},
["갇힌 분사 로봇"] = {
300838,
},
["불타는 수액"] = {
300840,
300841,
},
["액체 감옥"] = {
300842,
},
["공허 잔류물"] = {
300847,
329575,
329577,
},
["제어된 방출"] = {
300848,
},
["Ping Rupert to Summon Harpy (DNT)"] = {
300849,
},
["티탄 제어장치"] = {
300850,
301632,
},
["이글거리는 분출"] = {
300852,
300853,
300865,
300868,
300910,
},
["Cover Spell - Trigger Explosives"] = {
300854,
},
["참혹한 세례"] = {
300855,
304870,
304875,
},
["고통의 이빨"] = {
300856,
},
["끈끈한 끈적이"] = {
300859,
},
["[DNT] Cosmetic - Shield Visual"] = {
300862,
},
["루퍼트에게 소환 취소 신호하기 (STM)"] = {
300863,
},
["아제로스의 정수"] = {
300866,
301483,
},
["Set Player as Loyalist [DNT]"] = {
300871,
},
["Kill Credit: Minor Interact"] = {
300881,
309491,
},
["반전 질환"] = {
300882,
300883,
300888,
300889,
300957,
},
["마력의 샘 파괴"] = {
300884,
},
["부패의 회오리"] = {
300885,
},
["분사 로봇 경로 초시계"] = {
300886,
300950,
},
["아퀴르 깍지"] = {
300887,
},
["[DNT] Knockback"] = {
300890,
315182,
316366,
397451,
449122,
452330,
1222792,
1231114,
1237239,
1289972,
1308204,
},
["정화의 분무"] = {
300894,
},
["황천벼림 방어구"] = {
300896,
},
["[DNT] Direhorn Transfer"] = {
300897,
},
["깊어지는 영혼핵"] = {
300898,
300908,
300909,
300945,
},
["철통 감시"] = {
300905,
300911,
300912,
1284144,
},
["폭풍의 명가 전서"] = {
300913,
300919,
302189,
},
["가라앉은 자의 보주"] = {
300914,
300916,
300926,
300931,
},
["엉뚱 영역 취소"] = {
300915,
},
["징벌의 폭풍"] = {
300917,
},
["염수석"] = {
300918,
},
["물 친화"] = {
300921,
},
["어둠땅 약초채집"] = {
300932,
},
["모험을 좋아하는 새끼토끼"] = {
300934,
},
["5% 마무리 - 녹슨나사 저항단"] = {
300936,
},
["빛나는 녹색 마나진주"] = {
300939,
},
["빛나는 붉은색 마나진주"] = {
300940,
},
["Cosmetic - Ranishu Eat Trash Cube - Breakable"] = {
300941,
},
["무엇이 들었을까요?"] = {
300942,
},
["황홀경"] = {
300947,
},
["아제로스의 심장 칸 잠금 해제"] = {
300949,
},
["[DNT] Credit - Step 5 Complete"] = {
300951,
},
["부식 용액"] = {
300954,
},
["녹 용액"] = {
300955,
},
["내쫓기"] = {
300956,
},
["[DNT] Faceless Whisper"] = {
300958,
},
["[DNT] Conversation - Faceless Boss Defeated"] = {
300959,
},
["[DNT] Void Base"] = {
300964,
},
["기발한 마나 전지"] = {
300969,
300970,
300971,
300989,
307216,
},
["Naga Spawn Visual"] = {
300973,
},
["빛나는 노란색 마나진주"] = {
300974,
},
["Not Ready For Quest Credit"] = {
300977,
300981,
},
["[DNT] Emerald Dragonscale"] = {
300979,
},
["끓어오르는 잔류물"] = {
300982,
300983,
},
["[DNT] Hold Barrel"] = {
300988,
322471,
370110,
370798,
},
["[DNT] Ping - Lift Taken"] = {
300995,
},
["아즈샤라의 격노"] = {
300997,
303944,
},
["불꽃의 충격"] = {
300999,
301002,
301004,
301005,
301006,
314682,
},
["끓어오르는 회오리"] = {
301000,
301003,
},
["어둠의 수액"] = {
301008,
301147,
301154,
323461,
323462,
323464,
},
["Placeholder's Teleport Start"] = {
301011,
301062,
},
["Placeholder's Teleport"] = {
301012,
301063,
},
["잔지르 훼방꾼"] = {
301015,
},
["켈핀"] = {
301020,
},
["반짝이는 금강껍질"] = {
301021,
},
["모래집게 둥지추적자"] = {
301022,
},
["진줏빛 반짝껍질"] = {
301023,
},
["찬란한 반짝껍질"] = {
301024,
},
["눈부신 반짝껍질"] = {
301025,
},
["딱딱가시 바늘게"] = {
301026,
},
["암흑동굴 악몽게"] = {
301027,
},
["딱딱가시 포식자"] = {
301028,
},
["어두컴컴 잠복게"] = {
301029,
},
["날라아다의 후손"] = {
301030,
},
["이성 잃은 핏빛광포어"] = {
301031,
},
["단도이빨 광포어"] = {
301032,
},
["이름 없는 문어"] = {
301033,
},
["자수정 연갑달팽이"] = {
301034,
},
["오색 연갑달팽이"] = {
301035,
},
["안개빛 민달팽이"] = {
301036,
},
["꾸물이"] = {
301037,
},
["성난바다"] = {
301038,
},
["모래성 정령"] = {
301040,
},
["비늘떼 히드라"] = {
301041,
},
["머르글"] = {
301042,
},
["어린 죽음지느러미 멀록"] = {
301043,
},
["염수석 해초정령"] = {
301044,
},
["피어나는 해초정령"] = {
301045,
},
["산호 덩굴손"] = {
301046,
},
["새끼 뱀장어"] = {
301047,
},
["익사한 새끼 히포그리프"] = {
301048,
},
["금빛 킁킁쥐"] = {
301049,
},
["포근눈 야금이"] = {
301050,
},
["곰팡이털 코쥐"] = {
301051,
},
["OOX-35/MG"] = {
301052,
302102,
302148,
},
["잊혀진 악력로봇"] = {
301053,
},
["소형로봇 8D"] = {
301056,
},
["심판 신호"] = {
301059,
301071,
},
["감시자 신호"] = {
301060,
},
["[DNT] Hold Barrel Run"] = {
301066,
},
["방어구 훔치기"] = {
301067,
301069,
472906,
1219443,
},
["[DNT] Credit - Scenario Complete"] = {
301070,
304268,
316230,
},
["순간이동: 심장의 방"] = {
301072,
},
["[DNT] Summon Interrogator's Whisper"] = {
301077,
},
["전리품 수집"] = {
301080,
301085,
301086,
301090,
},
["Update Phases - Black Winged Shadow"] = {
301082,
},
["온천 정령 낚시"] = {
301092,
},
["지하무덤 입장"] = {
301097,
314429,
},
["Ping Companion"] = {
301103,
301235,
},
["[DNT] Summon Hozen Totem"] = {
301105,
302813,
},
["충전 구르기"] = {
301119,
301123,
},
["검은 이빨"] = {
301121,
301124,
},
["공허 방울"] = {
301126,
301247,
1234321,
1256022,
1256043,
1256044,
},
["뼈도독"] = {
301136,
},
["기계거미 발발로봇"] = {
301137,
},
["그리핀 준비"] = {
301139,
},
["추종자: 선장"] = {
301140,
},
["Cheat Death - test spell DNT"] = {
301144,
},
["정점의 서풍"] = {
301157,
},
["꾸짖기"] = {
301160,
},
["고동치는 수액덩어리"] = {
301162,
},
["불균형"] = {
301163,
301164,
},
["Gryphon Ride Complete (DNT)"] = {
301165,
},
["재공연"] = {
301169,
301244,
303126,
304409,
304410,
},
["마력선"] = {
301171,
301172,
301173,
},
["궁극기 선택"] = {
301179,
},
["로봇 죽음"] = {
301181,
},
["Cosmetic - Sleep Zzz - Back Sleeper"] = {
301182,
},
["Cosmetic Crash"] = {
301183,
},
["상처 살펴보기"] = {
301186,
},
["위로하기"] = {
301188,
},
["죽음의 거래"] = {
301192,
},
["Play Scene - Waterfall Ship"] = {
301198,
},
["Scott Test Vehicle Record"] = {
301201,
},
["Scott Test Interactible Conditions"] = {
301202,
},
["XP - Hunter Akana"] = {
301205,
},
["XP - Farseer Ori"] = {
301206,
},
["XP - Bladesman Inowari"] = {
301207,
},
["갉아먹기"] = {
301234,
332656,
335863,
340631,
346861,
466308,
},
["심연 치유 물약"] = {
301308,
301310,
301311,
301312,
},
["숨이 끊어진 자 소환"] = {
301309,
304377,
},
["연장 회로"] = {
301330,
301349,
301381,
301388,
},
["[DNT] Timer Aura"] = {
301334,
395459,
395627,
395628,
395629,
436082,
},
["[DNT] Event Complete"] = {
301339,
},
["General Trigger 1 (AE)"] = {
301348,
},
["금속 톱니 간식"] = {
301358,
},
["바닷바람 안장 담요"] = {
301367,
301378,
301403,
},
["수액 회오리"] = {
301372,
},
["[DNT] All Waves Complete"] = {
301390,
},
["[DNT] Wave Counter"] = {
301391,
301464,
},
["메카 바이트"] = {
301392,
},
["들춤 가죽 주머니"] = {
301405,
},
["칙령: 재공연"] = {
301408,
},
["톱니의 정점"] = {
301418,
301423,
301473,
},
["제어된 파열"] = {
301424,
301425,
305787,
},
["Tussel Tonks Boss Aggro Conversation"] = {
301429,
},
["물의 벽 소환"] = {
301432,
},
["임시 역장"] = {
301434,
301561,
},
["나타노스 추적"] = {
301463,
301720,
301746,
301747,
},
["젤리의 공격성"] = {
301465,
},
["Cosmetic - Hold Toolbox"] = {
301466,
},
["To Nazjatar! [DNT]"] = {
301467,
301468,
301469,
301470,
},
["Kill Credit - Ritual Incremented"] = {
301471,
},
["지하무덤 퇴장"] = {
301472,
},
["강화된 물"] = {
301474,
301481,
},
["물 비활성화"] = {
301475,
301482,
301763,
},
["관통의 미늘"] = {
301477,
301492,
301494,
301725,
301929,
301930,
305187,
322735,
322736,
379983,
379986,
},
["무료 마력 전지"] = {
301479,
},
["Revival Vehicle Record"] = {
301480,
},
["Ritual Complete - Trigger Attack (DNT)"] = {
301485,
},
["꼬꼬댁의 눈"] = {
301487,
},
["야성 회로"] = {
301490,
},
["분쇄 도끼"] = {
301496,
301498,
301533,
456655,
456656,
456658,
},
["망토 강화"] = {
301500,
301579,
301589,
301600,
301601,
301602,
301603,
301604,
301605,
301606,
301608,
301609,
301610,
301613,
319707,
},
["투기장 안에 있음"] = {
301501,
},
["압력 방출 밸브 부착"] = {
301505,
301555,
301566,
},
["[DNT] Tier 1 Chest"] = {
301507,
},
["[DNT] Tier 2 Chest"] = {
301508,
},
["[DNT] Tier 7 Chest"] = {
301509,
},
["[DNT] Tier 6 Chest"] = {
301510,
},
["[DNT] Tier 5 Chest"] = {
301511,
},
["[DNT] Tier 4 Chest"] = {
301512,
},
["[DNT] Tier 3 Chest"] = {
301513,
},
["Out of Bounds Tester"] = {
301514,
301515,
},
["동요의 안개"] = {
301516,
},
["대규모 마력 쐐기"] = {
301518,
},
["강화된 불"] = {
301519,
301563,
},
["불 비활성화"] = {
301520,
301568,
},
["충전된 비늘 획득"] = {
301522,
301654,
},
["생체전기 충격"] = {
301524,
304183,
},
["잠잠한 비늘 강화"] = {
301527,
},
["잠잠한 비늘 강화 취소"] = {
301529,
},
["초전도성"] = {
301531,
},
["강화된 대지"] = {
301546,
301571,
},
["대지 비활성화"] = {
301547,
301573,
},
["[DNT] Participation Credit"] = {
301551,
308295,
312842,
313000,
313004,
313027,
313150,
313510,
313544,
313596,
314011,
314098,
314189,
315620,
317379,
},
["비행 조련사: 케일라 문폴"] = {
301553,
},
["양극산화 반사"] = {
301554,
},
["Cosmetic - Smoking"] = {
301560,
301565,
301567,
},
["큰 적색 단추 누르기"] = {
301572,
},
["오한 맹독"] = {
301576,
301624,
},
["샨드리스 소환 해제"] = {
301577,
},
["영적인 치유 물약"] = {
301578,
307192,
},
["주위 웅덩이 제거"] = {
301582,
},
["집중 파열"] = {
301583,
},
["분신의 문"] = {
301584,
301593,
301595,
},
["아즈샤라 도발 01"] = {
301585,
},
["맹독의 파도 사전 시전 외침"] = {
301586,
},
["나가 책 운반"] = {
301588,
},
["기계 덫 - 플레이어 (역순 시전)"] = {
301594,
},
["아즈샤라의 환영"] = {
301597,
},
["Statue (DNT)"] = {
301614,
},
["주점 손님"] = {
301615,
},
["증식"] = {
301616,
},
["취소: 증식"] = {
301617,
},
["아즈샤라 도발 02"] = {
301618,
},
["[DNT] Mug Offhand"] = {
301619,
},
["분신 로봇 소환"] = {
301620,
},
["로봇 폐기물 배출"] = {
301623,
301872,
},
["원소 폭발"] = {
301625,
1295952,
1309818,
},
["검은 제국의 성물"] = {
301628,
301699,
},
["[DNT] Flower Patch + Sunshaft"] = {
301630,
},
["제이크 시험용 상호 작용 가능 조건"] = {
301631,
},
["[DNT] Flower Patch"] = {
301635,
},
["세계 상태 증가"] = {
301636,
348834,
348835,
},
["분신 로봇 사망"] = {
301637,
},
["퀘스트 투명화 6"] = {
301639,
},
["Chitterspine Corpse Pile"] = {
301640,
},
["검투사의 메아리"] = {
301641,
},
["공허의 힘"] = {
301643,
301644,
432225,
432226,
},
["Walton Conversation"] = {
301645,
},
["기여: 자원 수치 (40%)"] = {
301646,
},
["기여: 자원 수치 (16%)"] = {
301649,
},
["기여: 자원 수치 (80%)"] = {
301650,
},
["크기 증가 120%"] = {
301651,
},
["기여: 자원 수치 (6%)"] = {
301652,
},
["허망한 운명"] = {
301653,
301665,
},
["[DNT] Scale of the Blue Aspect"] = {
301655,
},
["정신의 붕괴"] = {
301656,
301771,
301773,
301774,
301795,
},
["영혼의 사슬"] = {
301657,
301937,
301944,
444665,
444666,
444667,
444670,
444677,
1225859,
1242867,
1242882,
1242883,
1242900,
1243162,
1245948,
1245978,
},
["목표 지점으로 돌진"] = {
301664,
},
["자연의 분출"] = {
301666,
301668,
},
["칼렉고스의 순간이동"] = {
301669,
},
["PTR ONLY Set 8.1.5 Loyalist Choice [DNT]"] = {
301672,
},
["PTR ONLY Set 8.1.5 Non-Loyalist Choice [DNT]"] = {
301673,
},
["[DNT] Ellen Shadow State"] = {
301675,
},
["암흑의 수호"] = {
301676,
},
["Kill Credit: Doppel Gate Event"] = {
301678,
},
["속사 허수아비"] = {
301682,
},
["영적인 마나 물약"] = {
301683,
307193,
},
["영혼 족쇄"] = {
301684,
301710,
342153,
353531,
353532,
354081,
354082,
},
["생명력 관찰"] = {
301685,
474287,
},
["Drill Rig Tutorial: Send Event"] = {
301688,
},
["원정순찰대 연속 사격"] = {
301690,
301694,
301721,
},
["원정순찰대의 눈"] = {
301693,
},
["PH Nazjatar Upgrade"] = {
301695,
301696,
301697,
301698,
301700,
301702,
301703,
301704,
301705,
301706,
},
["아이템 향상"] = {
301701,
301772,
},
["Seen Horde (DNT)"] = {
301707,
},
["끝없는 파멸"] = {
301709,
301716,
301717,
301729,
301748,
},
["비전의 기억"] = {
301713,
},
["Kill Credit: Threat List"] = {
301718,
344116,
344119,
344201,
344319,
},
["원정순찰대 탄막"] = {
301723,
},
["서약의 기억"] = {
301727,
314461,
},
["[DNT] Tankard Main Hand"] = {
301728,
},
["끝없는 파괴"] = {
301730,
},
["바인 대화 업데이트"] = {
301731,
},
["공기압축 분쇄"] = {
301734,
},
["해저 비전수정 - 활성화"] = {
301736,
301761,
305204,
},
["얼음폭풍"] = {
301737,
301742,
376657,
376658,
376659,
393914,
393915,
393917,
397023,
},
["해저 비전수정 - 비활성화"] = {
301738,
301762,
},
["해저 비전수정"] = {
301739,
301758,
},
["폐기물 충만"] = {
301740,
},
["테스에게 시선 고정"] = {
301750,
},
["폐기물 떨구기"] = {
301751,
},
["번개의 격자"] = {
301753,
301754,
},
["화염파열 비전수정"] = {
301765,
301900,
},
["화염파열 비전수정 - 활성화"] = {
301766,
301898,
305205,
},
["화염파열 비전수정 - 비활성화"] = {
301767,
301899,
},
["신록의 심장"] = {
301768,
},
["어둠의 고문"] = {
301769,
},
["테스 추적"] = {
301775,
},
["장면 재생 - 군대 포착"] = {
301776,
},
["비어 있음 - 기본"] = {
301777,
},
["Construction - Gears Visual - Reclamation Rig"] = {
301782,
},
["인간 전사 소환"] = {
301783,
},
["개간용 굴착기에 기여"] = {
301784,
},
["AOE Kill Credit: Reclamation Rig"] = {
301785,
},
["Ping Alliance to Capture Horde (DNT)"] = {
301787,
},
["Holographic Visual"] = {
301789,
301806,
},
["결석 비전수정"] = {
301791,
301859,
},
["[DNT] Check for Toy"] = {
301792,
},
["결석 비전수정 - 활성화"] = {
301793,
301896,
305207,
},
["결석 비전수정 - 비활성화"] = {
301794,
301897,
},
["나이트 엘프 전사 소환"] = {
301797,
},
["퀘스트 우두머리 사냥꾼 학살자 - 플레이어를 위협 목록에 추가"] = {
301811,
301812,
301813,
},
["Summon Cosmetic"] = {
301814,
},
["수액 트림"] = {
301816,
302196,
332723,
332725,
332735,
332747,
},
["공허의 무도회"] = {
301819,
301821,
301835,
301837,
301838,
301839,
301840,
301842,
301847,
301933,
},
["기여: 자원 수치 (60%)"] = {
301824,
},
["실리바즈의 손길"] = {
301825,
301828,
},
["잡아라! 난사"] = {
301827,
},
["파쉬마의 손길"] = {
301829,
301830,
},
["싫증"] = {
301831,
},
["광신적인 열정"] = {
301832,
314383,
},
["맹독의 한기"] = {
301834,
305290,
},
["강화된 분출"] = {
301836,
301849,
301851,
301862,
},
["추진기 주먹"] = {
301844,
451128,
456611,
},
["노르빗 소환"] = {
301845,
301848,
302310,
},
["정신 상실 제거 상호작용성"] = {
301846,
},
["소환된 핵폭발 로봇 - 탈것 버리기"] = {
301852,
},
["해적 로봇 도약"] = {
301860,
},
["병력 모으기"] = {
301863,
},
["수중 구보"] = {
301865,
},
["초강력 혼절시키기"] = {
301866,
},
["플레이어 찾기"] = {
301868,
},
["축음기: 놈리건"] = {
301873,
},
["음악 선택: 음악 없음"] = {
301874,
},
["심연의 물"] = {
301875,
301877,
301879,
301882,
},
["음악 선택: 놈리건"] = {
301878,
},
["광역 밀쳐내기"] = {
301880,
316883,
},
["강화된 심연의 물"] = {
301883,
301885,
},
["강화된 대지화살"] = {
301889,
301890,
},
["주황색 물감로봇"] = {
301892,
},
["파란색 물감로봇"] = {
301893,
},
["초록색 물감로봇"] = {
301894,
},
["도망치자!"] = {
301902,
},
["투영 상태"] = {
301904,
302327,
},
["Teleport to Capper Boss"] = {
301905,
},
["[DNT] Loot Cooldown"] = {
301906,
},
["불 (구조물)"] = {
301908,
},
["아즈샤라 도발 03"] = {
301909,
},
["아즈샤라 도발 04"] = {
301910,
},
["이미 완료"] = {
301926,
},
["\"마디바스의 연구소\" 수락"] = {
301927,
},
["오카니 소환"] = {
301934,
302607,
},
["건배 준비 완료"] = {
301939,
},
["마나찰랑 연결: 스트라솔름"] = {
301941,
},
["이미 고정됨"] = {
301942,
},
["[DNT] Honey Smash"] = {
301943,
},
["저항군을 위하여 건배"] = {
301945,
},
["황혼의 화염폭풍"] = {
301950,
301954,
301961,
302055,
302090,
302099,
302105,
},
["Cosmetic - BarPatronStand and Drink Breakable (Gnome Mug)"] = {
301953,
},
["[DNT] Credit - Eastern Marker Examined"] = {
301955,
},
["[DNT] Credit - Western Marker Examined"] = {
301956,
},
["[DNT] Credit - Southern Marker Examined"] = {
301957,
},
["[DNT] Credit - Accord Formed"] = {
301958,
},
["아즈샤라 컷신 재생"] = {
301959,
},
["Cosmetic - SitChairLow and Drink Breakable (Gnome Mug)"] = {
301960,
},
["[DNT] Conversation - Amathet RP"] = {
301962,
},
["[DNT] Conversation - Aqir RP"] = {
301964,
},
["[DNT] Conversation - N'Zoth RP"] = {
301965,
},
["[DNT] Conversation - Accord RP"] = {
301966,
},
["[DNT] Credit - Threat Complete"] = {
301970,
},
["[DNT] Launch Amathet Threat"] = {
301971,
},
["오큘레스 소환"] = {
301978,
301983,
},
["심장의 방으로 순간이동"] = {
301979,
315926,
},
["퀘스트 포기 - \"그들의 선택\""] = {
301980,
},
["명료한 정신의 물약"] = {
301981,
},
["물 채운 주머니"] = {
301984,
301987,
301988,
302635,
},
["섬뜩한 누더기골렘"] = {
301985,
},
["진창오물 웅덩이 밀쳐내기"] = {
301989,
},
["지기"] = {
301992,
},
["지하마귀"] = {
301996,
},
["해일석 제거"] = {
302002,
},
["비명쟁이"] = {
302003,
},
["들춤 가죽"] = {
302007,
302010,
302011,
},
["무두질 기법: 들춤 가죽 (1 등급)"] = {
302008,
},
["무두질 기법: 들춤 가죽 (2 등급)"] = {
302012,
},
["무두질 기법: 들춤 가죽 (3 등급)"] = {
302013,
},
["바위비늘"] = {
302014,
302015,
302016,
},
["복구 시도"] = {
302017,
302018,
},
["자니우스와 대화"] = {
302020,
},
["붐-타스틱 3000"] = {
302021,
},
["노르빗 로켓"] = {
302022,
302147,
},
["잔해 근처 네리"] = {
302024,
},
["속삭임에 압도됨"] = {
302026,
},
["여왕의 총애"] = {
302029,
},
["여왕의 혐오"] = {
302030,
304757,
304758,
304759,
304760,
304761,
304762,
304763,
304764,
304766,
304768,
304770,
304771,
},
["동전 뱉기"] = {
302038,
302039,
},
["홀로서기 정답"] = {
302041,
},
["전열 정비 정답"] = {
302042,
},
["선고 유예 정답"] = {
302043,
},
["복종이 아니면 고통을 정답"] = {
302044,
},
["재공연 정답"] = {
302045,
},
["분열의 메아리"] = {
302046,
302051,
302085,
},
["여왕의 노여움"] = {
302047,
},
["암흑피 타액"] = {
302048,
},
["[DNT] Ping - \"To Ramkahen\" Started"] = {
302050,
},
["여왕의 궁정 업적 확인"] = {
302054,
},
["RTC 재생: 마그니, 래시온"] = {
302057,
302058,
},
["연발 불꽃화살"] = {
302060,
302088,
302103,
302125,
302128,
},
["악명 높은 전투원의 전리품"] = {
302061,
302062,
302063,
302064,
302065,
},
["악명 높은 도전자의 전리품"] = {
302066,
302067,
302068,
302069,
302070,
},
["악명 높은 결투사의 전리품"] = {
302071,
302072,
302073,
302074,
302075,
},
["악명 높은 승부사의 전리품"] = {
302076,
302077,
302078,
302079,
302080,
},
["악명 높은 정예병의 전리품"] = {
302081,
},
["지맥 집중"] = {
302084,
302091,
302095,
},
["Ping: Run to Oglethorpe"] = {
302086,
},
["Ping: Explode"] = {
302092,
},
["Ping: Guardian"] = {
302093,
},
["Ping: Battle Pet"] = {
302094,
},
["Wandering Phantasm Cosmetic"] = {
302097,
},
["Paladin Spawn Cosmetic"] = {
302101,
},
["네리 물풀딸기"] = {
302108,
},
["[DNT] Teleport"] = {
302109,
433558,
302113,
302114,
302899,
304807,
311095,
311598,
314190,
314216,
314632,
314645,
314670,
318317,
319583,
319614,
320150,
321238,
321474,
326225,
329983,
335331,
339548,
339762,
342209,
347261,
347271,
351476,
352497,
353526,
353607,
353608,
353610,
353662,
358839,
359404,
359405,
359406,
360057,
360276,
360306,
360307,
365582,
366210,
372609,
376189,
376277,
385463,
404622,
406972,
406997,
422412,
425834,
430100,
430107,
430136,
430515,
431746,
433976,
438352,
441512,
457309,
466098,
466122,
466129,
466134,
466140,
466161,
467226,
468218,
469739,
469741,
469885,
469887,
470798,
470860,
471189,
472066,
473787,
1225740,
1225811,
1226497,
1227094,
1227433,
1227795,
1227911,
1238221,
1239272,
1239408,
1239464,
1239466,
1239467,
1239468,
1239469,
1239470,
1239471,
1239472,
1239529,
1239858,
1239943,
1239945,
1239946,
1239951,
1239959,
1240057,
1240372,
1240861,
1240866,
1243957,
1246474,
1247373,
1250422,
1257710,
1258119,
1259271,
1260727,
1262039,
1265365,
1265368,
1265791,
1266224,
1269327,
1270578,
1270725,
1271531,
1271532,
1271533,
1272461,
1272466,
1273130,
1273149,
1278024,
1278031,
1278032,
1279625,
1281347,
1285817,
1286096,
1286153,
1286179,
1286261,
1286410,
1286419,
1286547,
1286588,
1286999,
1287054,
1287303,
1287345,
1289907,
1293600,
1294893,
1294907,
1294918,
1295255,
1318852,
1319068,
1319275,
},
["HK-8 공중 압박 유닛 밑에 있음"] = {
302111,
},
["공허의 송곳니"] = {
302112,
},
["음악 선택: 미정"] = {
302115,
302116,
302118,
302120,
302122,
},
["늙은 왕엄니 돌진"] = {
302117,
302121,
302124,
302126,
},
["음악 선택: 전체 재생 목록"] = {
302123,
},
["음반: 놈리건은 영원하리"] = {
302127,
},
["검은갈기 장식 상태"] = {
302129,
},
["장식 - 타이드스코른 오징어 머리"] = {
302130,
},
["덫 닫기 상태"] = {
302132,
},
["음반: 미미론의 번뜩이는 생각"] = {
302133,
},
["음반: 놈리건 전투"] = {
302134,
},
["음반: 울두아르 깊은 곳"] = {
302136,
},
["음반: 놈리건의 승리"] = {
302137,
},
["덫 열기 상태"] = {
302138,
302142,
302151,
302152,
},
["타락하지 않은 공허날개"] = {
302143,
},
["검은갈기 과충전 장식 상태"] = {
302149,
},
["젬란의 잃어버린 보물 지도"] = {
302150,
302933,
},
["처치 점수: 위협 목록"] = {
302154,
},
["작동 실패"] = {
302155,
302156,
},
["달팽이의 광란!"] = {
302163,
302168,
302174,
},
["네리 노예 감금실"] = {
302164,
},
["풀려난 비전소환수"] = {
302171,
302176,
302177,
},
["[DNT] Halls of Origination Image"] = {
302172,
},
["이상한 점액"] = {
302179,
302180,
302215,
},
["[DNT] Mogu'shan Vaults Image"] = {
302184,
},
["소용돌이치는 파도의 명가 전서"] = {
302187,
},
["신비한 보루의 명가 전서"] = {
302190,
},
["중심 혼란"] = {
302191,
302193,
302203,
302207,
},
["내부 부속 삽입"] = {
302194,
},
["장식 - 춤 오라"] = {
302212,
},
["충전 보호막"] = {
302213,
},
["다프네 펑키비트: 음악 재생"] = {
302214,
},
["OOX-폭파꾼/MG 타기"] = {
302217,
},
["OOX-폭파꾼/MG - 플레이어 (역순 시전)"] = {
302218,
},
["노르빗 주문 U.I. 소환"] = {
302220,
},
["경이로운 성장"] = {
302222,
328015,
328016,
},
["약화의 뿌리"] = {
302224,
302226,
302251,
339936,
339937,
339938,
},
["첫 번째 비전술사 탈리스라 소환"] = {
302228,
},
["탈리스라 소환 해제"] = {
302229,
},
["PTR ONLY Template Character War Campaign fixup [DNT]"] = {
302231,
},
["취소: 밧줄 광선"] = {
302233,
},
["점액질 폭발"] = {
302237,
302240,
302244,
302248,
302249,
},
["소문 조사"] = {
302238,
302239,
},
["열쇠를 찾아서"] = {
302245,
302246,
},
["세계맥 추적"] = {
302247,
},
["Solesa Naksu [DNT] Name"] = {
302257,
},
["건져 올린 메카바이 방패물"] = {
302258,
},
["몰락한 하수인: 망각의 정령"] = {
302259,
},
["환영 탐구자의 지식"] = {
302260,
},
["환영 탐구자의 지식: 정화된 기념품 10%만큼 증가"] = {
302261,
},
["네리 주머니"] = {
302264,
},
["포엔 주머니"] = {
302265,
},
["여왕의 은총"] = {
302268,
302269,
302271,
374546,
},
["용사의 심장"] = {
302273,
},
["폭발성 충격"] = {
302274,
},
["불안정한 환영"] = {
302280,
329241,
329242,
329281,
},
["화살 분열"] = {
302282,
},
["여왕의 분노"] = {
302284,
440188,
},
["가시 가격"] = {
302288,
},
["정신 소진"] = {
302289,
302294,
302304,
},
["Usha Eyegouge Conversation"] = {
302290,
},
["나노봇 수리기"] = {
302291,
},
["노르빗: 지역 이탈 경고"] = {
302292,
},
["베는 발톱"] = {
302295,
388745,
464825,
},
["Grumbol Grimhammer Conversation"] = {
302296,
},
["Cosmetic - SitGround and Drink Breakable (Gnome Mug)"] = {
302298,
},
["20% 마무리 - 노르빗 내리기"] = {
302306,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
