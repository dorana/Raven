local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Kill Credit - Camp 001"] = {
151433,
},
["The Big Cannon: Cosmetic Cannon Fire"] = {
151453,
},
["Powerup Rotating Effect -JumpForkWander"] = {
151460,
},
["덩굴 거미줄"] = {
151471,
},
["Tanks: Cosmetic Cannon Fire"] = {
151477,
},
["Kill Credit - Gorgrond - Spineling Spires - Burning Effect House 002 (JP3)"] = {
151479,
},
["부수는 중"] = {
151482,
173533,
186538,
210028,
210989,
217073,
232182,
234177,
},
["박쥐 휴식"] = {
151485,
151500,
},
["Conclusion Scene"] = {
151486,
},
["타락한 죽음그물 도약기 소환"] = {
151488,
},
["벨렌의 반응"] = {
151494,
151496,
},
["Summon Jagahari (Jp3)"] = {
151504,
},
["Scouting Clues: Quest Accept Dummy to D'kaan"] = {
151508,
},
["폭풍약탈자 사도 소환"] = {
151515,
},
["빈 알"] = {
151516,
},
["죽음그물 도약기 소환"] = {
151518,
},
["불길 지대"] = {
151523,
152187,
152349,
},
["음파 벽"] = {
151525,
},
["Controlled Burn"] = {
151530,
},
["The Big Cannon: Big Cannon Button Pushed 01"] = {
151533,
},
["수정의 명령"] = {
151534,
152090,
},
["Altar of Blood (Cosmetic)"] = {
151538,
},
["타오르는 불지옥 수정"] = {
151539,
},
["Cosmetic Scale"] = {
151540,
},
["육중한 도약"] = {
151541,
151542,
},
["방벽 거부"] = {
151546,
},
["수정 토템"] = {
151549,
151554,
151555,
},
["록크 소환"] = {
151550,
},
["노예 지배"] = {
151553,
},
["파도 폭풍"] = {
151560,
151562,
},
["작은 불"] = {
151561,
174148,
},
["맹독 발산"] = {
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
["정령 결속"] = {
151580,
286963,
406159,
},
["억제장"] = {
224825,
224829,
332452,
345763,
345764,
345765,
347254,
348031,
348032,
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
["텔모어 피난민 소환"] = {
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
["약함"] = {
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
["핑 생성기"] = {
151603,
},
["Cosmetic Death"] = {
151607,
351625,
355194,
356795,
},
["조종 원함"] = {
151612,
},
["강철의 폭발"] = {
151621,
151628,
151692,
},
["내장 살점"] = {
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
["폭풍약탈자 노략꾼 소환"] = {
151653,
},
["Frostfire Intro - Client-Side Flavor"] = {
151654,
},
["Kill Credit - Gorgrond - Spineling Spires - Burning Effect House 003 (JP3)"] = {
151655,
},
["화력 지원: 검짙은 하늘"] = {
151659,
},
["검짙은 하늘"] = {
151661,
},
["림스 아킴보"] = {
151665,
},
["Kill Credit - Gorgrond - Spineling Spires - Jagahari the Protector Quest - Kill Credit (JP3)"] = {
151671,
},
["주머니 3개"] = {
151674,
},
["주머니 2개"] = {
151677,
},
["주머니 1개"] = {
151678,
},
["방어구 찌그러뜨리기"] = {
151685,
},
["서리늑대 소환"] = {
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
["이그리마르 소환"] = {
151713,
},
["Kill Credit - Gorgrond - Spineling Spires - Muddy Waters Quest - Kill Credit (JP3)"] = {
151717,
},
["전쟁 기계 불"] = {
151721,
},
["Conversation Area Trigger"] = {
151723,
},
["약탈자의 불길"] = {
151730,
},
["전투발굽!"] = {
151733,
},
["가스 폭발"] = {
151735,
},
["가스 수집 중"] = {
151738,
},
["주문 집중점 소환"] = {
151739,
},
["사슬 범위"] = {
151740,
},
["서리늑대 탈것 소환"] = {
151741,
151743,
},
["옭아매는 사슬"] = {
151749,
238253,
},
["톱니바퀴"] = {
151753,
155375,
},
["Telmor: Summon Nitrin Guardian"] = {
151754,
},
["Telmor: Maintain Summon - Nitrin Guardian"] = {
151759,
},
["이글거리는 검은바위"] = {
151760,
151762,
151773,
},
["오우거 투석기"] = {
151768,
},
["폭발성 검은바위"] = {
151769,
},
["충전된 검은바위 소환"] = {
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
["정화의 수호물"] = {
151782,
151784,
151785,
},
["사슬폭풍"] = {
151786,
151799,
},
["Send General Trigger 99"] = {
151787,
152398,
155117,
},
["아쿠마이의 둥지"] = {
151792,
},
["거대 덩굴"] = {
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
["사슬 올가미"] = {
316057,
316059,
325882,
},
["불타는 시체"] = {
151808,
383716,
},
["얼어붙은 폭탄"] = {
152190,
},
["중간 도약 (정면, 짧음)"] = {
151812,
},
["꿰뚫는 비"] = {
151813,
151814,
152884,
424969,
424972,
425001,
},
["도약 끌기"] = {
151817,
},
["밧줄 함정"] = {
151818,
},
["Post Jump-to Slowfall"] = {
151819,
},
["Remove Aura"] = {
151821,
154357,
156202,
},
["화염 망치"] = {
151827,
151830,
151832,
151833,
151834,
151846,
151850,
151882,
},
["우두머리 감정표현: 총 시간"] = {
151841,
},
["Adam's Hunter's Mark Aura"] = {
151845,
},
["위험 감지 경적"] = {
151855,
},
["끌어당기기 일격"] = {
151856,
},
["투석기와 갈래발굽"] = {
151857,
},
["화염 연결"] = {
151867,
154961,
162308,
},
["낚싯줄"] = {
151865,
166855,
175303,
247830,
437883,
},
["불 선 - 저 초보"] = {
151866,
},
["Geomancer Visual"] = {
151868,
},
["Stalker"] = {
151869,
},
["달려달려"] = {
151874,
},
["확장 트리거"] = {
151876,
},
["Nuke Laughing Skull Credit"] = {
151883,
},
["복제"] = {
151884,
209297,
383375,
1243495,
1264637,
1265070,
},
["강화물 변환: 일반"] = {
151885,
},
["우월함 표시"] = {
151896,
},
["하수인 소환 해제"] = {
151901,
},
["추방자 대화 말풍선 보기"] = {
151902,
},
["용암석 돌진"] = {
151911,
151981,
151982,
151983,
},
["조종 강화물 - 자동 대상"] = {
151912,
},
["폭발 시각 효과"] = {
151919,
},
["서리늑대 타기"] = {
151920,
},
["Durotan Cosmetic Prevention Aura"] = {
151921,
},
["폭발 여파"] = {
151926,
},
["타오르는 잿가루"] = {
151927,
151956,
152913,
163726,
163744,
},
["Search for Kaz Clean-Up"] = {
151930,
},
["요리 완료"] = {
151931,
},
["플레이어에게 집중"] = {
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
["고기 운반 중"] = {
151936,
1253620,
},
["달려달려 충전됨 시각 효과 2"] = {
151940,
},
["달려달려 충전됨 시각 효과"] = {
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
["오우거 끌기"] = {
151959,
},
["노예감독의 분노"] = {
151965,
},
["What the Draenei Found: Summon Outro"] = {
151967,
},
["Arrive at Outcast Camp"] = {
151969,
},
["모드레쉬의 눈"] = {
151970,
},
["Shadowmoon Scene - Looming Army"] = {
151972,
},
["사슬 손아귀"] = {
151990,
151991,
152000,
152024,
156173,
156174,
156175,
},
["불타오르는 가시"] = {
151992,
},
["Charges Remaining: Summon Satchel Charge C"] = {
152002,
},
["흑요석 등뼈"] = {
152015,
152037,
152065,
152066,
},
["Mud Effect"] = {
152017,
},
["피망치 보급품"] = {
152022,
},
["따뜻한 알터랙 증류주"] = {
152028,
},
["한기어린 얼음"] = {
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
["장막의 샤다르에 부는 피바람: 완료"] = {
152055,
},
["오크 운반"] = {
152056,
159541,
},
["강화물 시각 효과 - 이동 불가 - 방랑의 구름"] = {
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
["충격 올가미"] = {
152073,
},
["Ping Iskar 0"] = {
152074,
},
["강화물 시각 효과 - 이동 불가 - 뒤로 도약"] = {
152075,
},
["Barum and Melani Escape: Summon Barum"] = {
152076,
},
["강화 불꽃"] = {
152091,
},
["덫 이동 불가 내던지기"] = {
152093,
},
["얼어붙는 시선"] = {
152094,
152095,
},
["새끼 얼음혈족 바실리스크 소환"] = {
152097,
152098,
152099,
152102,
},
["방랑의 구름 투척했음"] = {
152100,
},
["Summon Aku'mai Venom"] = {
152103,
152104,
152105,
152106,
},
["흑마법서: 우월함"] = {
152107,
},
["화염 폭격"] = {
152113,
},
["Sparkle Marker"] = {
152125,
},
["꽤액"] = {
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
["독의 희열"] = {
152152,
256522,
298545,
},
["떠 있는 단검"] = {
152153,
},
["강화물 시각 효과 - 조종"] = {
152155,
},
["Summon and Drive Powerup -  Jump Back"] = {
152156,
},
["Wants to Drive - Auto Overharge"] = {
152157,
},
["어둠의 의식"] = {
152158,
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
},
["떠다니는 시체"] = {
152171,
160467,
178094,
},
["매달린 수정"] = {
152172,
153162,
},
["소용돌이 용의 주먹"] = {
152175,
158221,
196742,
451767,
},
["가마솥 차기"] = {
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
167968,
},
["전망대폭파 오라"] = {
152199,
160468,
},
["Karabor Aftermath Aura"] = {
152205,
},
["Kill Credit - Gorgrond - Stray Animal -  Rooter the Ravenous Quest - Kill Credit (JP3)"] = {
152207,
},
["채찍줄기 덩굴손"] = {
152224,
152231,
152232,
152233,
152287,
},
["경호원"] = {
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
["멀록 수프"] = {
152214,
152215,
152303,
},
["화염의 맹위"] = {
426524,
427507,
},
["Summon Rooter (Jp3)"] = {
152219,
},
["희열"] = {
152222,
338838,
391297,
391314,
},
["Wrought Iron Havoc: Iron Horde Crate - Open"] = {
152228,
},
["수정 채취 중"] = {
152230,
152345,
152346,
},
["상황 적응"] = {
152244,
195756,
195845,
195885,
195895,
214027,
234756,
235757,
},
["포도탄 작렬"] = {
152247,
152248,
158696,
},
["모래 분사"] = {
386993,
392285,
},
["Clean Up Throne Room Auras"] = {
152260,
},
["강화된 문장"] = {
152263,
},
["Climb the Chain Cancel"] = {
152264,
},
["송곳 강타"] = {
152265,
},
["꿰뚫는 난타"] = {
152266,
},
["설정"] = {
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
["분노 제어"] = {
152278,
},
["신드라고사의 숨결"] = {
175546,
303753,
1234304,
},
["Summon Darktalon A"] = {
152285,
},
["Summon Darktalon B"] = {
152286,
},
["짓밟은 멀록"] = {
152300,
},
["희생 의식"] = {
152308,
156708,
162584,
},
["Area Trigger - Baby Centipede"] = {
152321,
},
["전쟁 기계 파괴"] = {
155930,
},
["Get the Ogre: Summon Cosmetic Slavemaster Ok'mok"] = {
152326,
},
["붕괴의 돌진"] = {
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
["경계 이탈 (6.0 블리즈컨 호드 목줄)"] = {
152344,
},
["중형 불"] = {
152352,
159946,
},
["톱질 베기"] = {
152354,
},
["파편 수류탄"] = {
152358,
},
["질풍창"] = {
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
["파멸자 포화"] = {
152368,
152371,
152372,
152409,
},
["파멸자 돌진"] = {
152373,
},
["Kill Credit - Gorgrond - Giant Cauldronl -  Live Centipede Quest - Kill Credit (JP3)"] = {
152377,
},
["경계 이탈 (6.0 블리즈컨 얼라이언스 목줄)"] = {
152381,
},
["파멸자 방어구"] = {
152387,
},
["Shadowy Ghost Visual (Purple)"] = {
152388,
250609,
278810,
284675,
295711,
},
["억제할 수 없는 분노"] = {
152393,
152400,
152413,
152415,
152416,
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
["오라, 대형 파란색"] = {
152410,
},
["오라, 대형 초록색"] = {
152411,
},
["오라, 대형 빨간색"] = {
152412,
},
["거수"] = {
152419,
152420,
304469,
},
["뗏목 시각 효과 (얼음)"] = {
152422,
},
["Send General Trigger 41"] = {
152424,
},
["See Quest Invis 20"] = {
152426,
},
["진행바 채우기"] = {
152435,
152465,
},
["강철 호드 소환"] = {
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
["진행 막대 취소"] = {
152438,
},
["Bastion Rise: Nuke Client-Side Scene"] = {
152444,
},
["Bastion Rise: Client-Side Fire Scene Controller"] = {
152445,
},
["망치 분화구"] = {
152446,
152449,
152458,
152472,
},
["흐려진 시야"] = {
152447,
152448,
152452,
173640,
268283,
},
["Forcecast Summon Iron Horde Wave 2"] = {
152451,
},
["치유의 빛"] = {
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
["화염격노의 심판"] = {
152475,
152664,
178626,
178627,
},
["Lightning Visual"] = {
152476,
},
["Visual Bunny"] = {
152477,
152482,
},
["주위 벽돌 제거"] = {
152479,
},
["Big Lightning Visual"] = {
152483,
},
["번개 최종"] = {
152485,
},
["Clear Elekk Lake Visual Bunny"] = {
152487,
},
["Forcecast Clear Elekk Lake Visual Bunny"] = {
152488,
},
["기름 분출"] = {
152490,
459666,
459669,
459671,
459674,
468545,
},
["See Quest Invis 21"] = {
152492,
152494,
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
["그론추적자의 전리품"] = {
152510,
152513,
152514,
},
["검은 화약"] = {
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
["야영지 불태우기"] = {
152527,
},
["Withdraw Eligible Ping"] = {
152529,
},
["거센 진동"] = {
152530,
},
["성냥 긋기"] = {
152537,
152596,
},
["Invis"] = {
152540,
186932,
},
["기름 단지"] = {
152541,
152546,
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
["발 밑을 뒤덮은 기름"] = {
152553,
},
["Shadow Ritual 2"] = {
152557,
},
["검은 에너지 구멍"] = {
152558,
152588,
},
["방벽 불"] = {
152559,
},
["피난민의 고민"] = {
152567,
152595,
},
["Marcio's Test Aura [DNL]"] = {
152570,
},
["카라보르 수호병 찾기"] = {
152572,
},
["Kill Command: Gore"] = {
152575,
},
["이동 갱신"] = {
152576,
},
["Magmolatus Dies Last"] = {
152582,
},
["미끄러짐 및 넘어짐"] = {
152583,
},
["남은 시간"] = {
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
["잿그물 애거미 밟기"] = {
152586,
},
["전속력 운전"] = {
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
["Kill Command: Trample"] = {
152602,
},
["타오르는 숨결"] = {
152613,
152614,
},
["경주 기록 보기"] = {
152616,
},
["Get the Ogre: Chain to Rangari D'kaan"] = {
152638,
},
["Kill Command: Swoop"] = {
152640,
},
["경고하는 농장 일꾼"] = {
152641,
},
["식물 공격자"] = {
152646,
},
["Cosmetic - Kick"] = {
152648,
},
["우리에 갇힌 동물"] = {
152651,
152653,
},
["Self Destruction: Play Scene"] = {
152652,
},
["Self Destruction: Thaelin's Cower - QZ-S 1 Aura Vision Rq'd"] = {
152655,
},
["대포 보호막"] = {
152656,
},
["Dorogg Encounter Secondary Condition Aura"] = {
152659,
},
["방패 작렬"] = {
152660,
152716,
},
["갈래발굽 소환"] = {
152667,
},
["엄니 휩쓸기"] = {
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
["구간 시작"] = {
152676,
},
["철조망 말뚝 강타"] = {
152678,
},
["손등치기 강타"] = {
152679,
},
["그론 묶기"] = {
152680,
},
["Shadow Rune 1"] = {
152684,
},
["어둠의 룬"] = {
163145,
227438,
},
["Shadow Rune 2"] = {
152691,
},
["안전 도약"] = {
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
["Wooden Explosion (Smaller)"] = {
152705,
},
["공격받는 중"] = {
152714,
262230,
268428,
274901,
282669,
288752,
},
["그론 장비 망가뜨리기"] = {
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
["강화물로 도약"] = {
152725,
},
["강철 기름전차 소환"] = {
152729,
},
["Forcecast Summon Iron Oiler"] = {
152730,
},
["Ride Vehicle (Pacify)"] = {
152731,
},
["공허 자기장"] = {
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
["강철 돌진"] = {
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
["결속된 탈것"] = {
152751,
},
["Powerup Visual - Pitstop - Powermonger Basic"] = {
152756,
},
["무장한 일꾼"] = {
152758,
},
["단말마"] = {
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
["사용 불가"] = {
152762,
177394,
},
["Powerup Visual - Pitstop - Rocketeer Basic"] = {
152763,
},
["Powerup Visual - Pitstop - Wanderluster Standard"] = {
152764,
},
["사르히 유령 형태"] = {
152767,
},
["Ogre Ogre Burning Bright"] = {
152775,
},
["그론잡이 수류탄"] = {
152777,
152778,
},
["수호자의 위상"] = {
152782,
},
["탈부크 소환"] = {
152783,
},
["그론에 오르기"] = {
152784,
},
["그론 기수 소환"] = {
152788,
},
["그론 가로채기"] = {
152793,
},
["압도적인"] = {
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
["공허의 소용돌이"] = {
172456,
316754,
316755,
},
["Free Yrel: Unarmed"] = {
152805,
},
["불안정한 용암"] = {
164771,
164773,
251772,
251916,
252649,
},
["노예감독 오크목"] = {
152807,
153168,
155875,
},
["Rescue Talbuk: Interaction Spell"] = {
152820,
},
["Invisible Man Transform"] = {
152821,
284366,
},
["몰기"] = {
152825,
207413,
210112,
245298,
245305,
247989,
},
["건망증"] = {
152828,
},
["타락한 치유의 토템 소환"] = {
152830,
},
["타락한 치유의 토템 치유"] = {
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
["위험 감지"] = {
152874,
},
["위험 지역"] = {
152875,
},
["Jump Forward to Humanoid2 (Get Target)"] = {
152877,
},
["탈부크 구출"] = {
152879,
},
["Auto-Detecting Parachute (Grounded)"] = {
152882,
},
["Auto-Detecting Parachute (Check)"] = {
152886,
},
["자가포장 글라이더"] = {
152887,
},
["Auto-Detecting Parachute (Parent)"] = {
152889,
},
["서슬니 은신"] = {
152891,
},
["태양 치유"] = {
152893,
},
["Throw Y'kish Potion (JP3)"] = {
152895,
},
["Free Yrel: Force Reaction Controller"] = {
152898,
},
["노예 위장"] = {
152899,
},
["자가포장 글라이더 초기"] = {
152901,
},
["해체된 강철 벌목기"] = {
152903,
152904,
},
["대기의 장신구 제작"] = {
152906,
},
["Post Turn Update"] = {
152907,
},
["Auto-Detecting Parachute - Can Use"] = {
152909,
},
["전체 대규모 무효화"] = {
152910,
},
["Auto-Detecting Parachute - Can Use Cooldown"] = {
152915,
},
["벨도스 소환"] = {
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
["강화물 재작동"] = {
152942,
},
["강화물 낚아채기"] = {
152943,
315643,
},
["축성의 일격"] = {
163583,
169705,
},
["칼날흉터 까마귀 공격"] = {
152956,
},
["You Can Summon Gazlowe's Solution"] = {
152959,
},
["영혼 왜곡"] = {
236658,
},
["떨어지는 파편"] = {
152963,
152965,
152966,
152967,
162579,
162580,
162583,
162585,
162590,
193267,
193270,
193271,
193273,
198717,
198719,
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
369212,
415506,
415537,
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
["매섭게 물기"] = {
152971,
},
["보호의 방벽"] = {
152973,
152975,
309054,
309300,
},
["간수 퀘스트: 수락"] = {
152977,
},
["You Can't Summon Gazlowe's Solution"] = {
152980,
152981,
},
["파괴공작"] = {
152983,
},
["자동대포 준비"] = {
152984,
},
["폭발 바람 충격 + 수직 기둥"] = {
152986,
154943,
},
["마지막 의식"] = {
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
["곤봉 투척"] = {
153003,
},
["주문 막대 시전 시각 효과"] = {
153004,
},
["비축"] = {
153016,
153026,
},
["Kill Credit - Gorgrond - Gaint Cauldron -  Quest: Free Bird - Kill Credit (JP3)"] = {
153017,
},
["떨어지는 먼지"] = {
153019,
288603,
456177,
},
["드레나이 영혼"] = {
153020,
153021,
},
["Kill Credit - Gorgrond - Gaint Cauldron -  Quest: Free Bird - Kill Credit 02 (JP3)"] = {
153022,
},
["Kill Credit - Gorgrond - Gaint Cauldron -  Quest: Free Bird - Kill Credit 03 (JP3)"] = {
153023,
},
["저장된 강화물"] = {
153025,
},
["아킨둔 수호자"] = {
153030,
156885,
156887,
156890,
156893,
},
["Thurible State"] = {
153031,
},
["Reverse Cast Mirror Image"] = {
153034,
},
["Falling Dust w/ Rocks"] = {
153036,
},
["목표: 최대 화력"] = {
153050,
153078,
153081,
153083,
},
["UNUSED RJH"] = {
153054,
153056,
},
["벽 부수기"] = {
153059,
1224720,
},
["넌 상대할 가치가 없다"] = {
153060,
},
["넌 상대할 만하다."] = {
153063,
},
["Powerup Visual - Jump, Grabbed"] = {
153065,
},
["공허의 파멸"] = {
153068,
},
["Powerup Visual - Dash, Grabbed"] = {
153069,
},
["Powerup Visual - Heal, Grabbed"] = {
153071,
},
["작동하는 강철 벌목기 소환"] = {
153073,
153074,
},
["Powerup Visual - Shield, Grabbed"] = {
153075,
},
["훈로 들어가기"] = {
153076,
},
["바스락거리는 덤불"] = {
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
["Powerup Visual - Drive, Grabbed"] = {
153090,
},
["Trigger Elekk Attacks"] = {
153091,
},
["검은 별의 속삭임"] = {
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
["회전 표창 모습"] = {
153105,
},
["마지막 강화물로 변환"] = {
153122,
},
["Gronn Theft Autocannon - Clean-uP"] = {
153126,
},
["네 바람"] = {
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
["기름 찌꺼기"] = {
153146,
},
["클릭 가능 퀘스트 상자 소환"] = {
153149,
248548,
248549,
},
["Summon Clickable Quest Box"] = {
153150,
153151,
},
["Train Depot/Pipeworks Choice"] = {
153152,
153156,
},
["후퇴!"] = {
153157,
191436,
191439,
},
["Free Yrel: Proving Your Worth - Quest Accept"] = {
153158,
},
["드레나이가 발견한 것: 수락"] = {
153159,
},
["찢어발기는 발톱"] = {
153161,
153163,
155065,
173173,
173876,
174820,
184025,
185425,
194639,
258143,
304538,
1238247,
1241217,
1257364,
1260191,
1264341,
1284583,
1290568,
1294338,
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
["불타는 파편"] = {
153175,
153176,
153180,
153181,
153208,
153211,
170804,
1301619,
},
["찢어진 깃털"] = {
153177,
153178,
171432,
},
["목표 지점에 방랑의 구름을 발사합니다."] = {
153179,
},
["Cosmetic - Dwarf Male Carrying Frostwind Rock A01"] = {
153182,
},
["선조 소환"] = {
153183,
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
["비천한 아라코아 소환"] = {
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
["감시군주"] = {
153195,
154368,
},
["채광 중"] = {
153196,
153198,
155079,
1242418,
},
["비전 지대"] = {
157852,
},
["단검 낙하"] = {
153200,
153216,
153225,
153236,
153240,
153335,
153369,
153370,
},
["수직 줄"] = {
153205,
},
["수평 줄"] = {
153206,
},
["파괴자 유도탄"] = {
153215,
153230,
153242,
153246,
153768,
},
["Abandon Your Vehicle"] = {
153217,
},
["은폐 가루 소환"] = {
153218,
},
["그림자 불길"] = {
153233,
},
["깊게 물기"] = {
153226,
},
["악마의 가르기"] = {
153234,
188011,
188125,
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
["로켓 포화"] = {
153251,
153253,
},
["수색과 구조: 조작 주문"] = {
153252,
},
["Free Yrel: Tracking Her Down - Quest Accept 01"] = {
153254,
},
["Free Yrel: Tracking Her Down - Quest Accept 02"] = {
153255,
},
["벨도스의 용맹"] = {
153258,
},
["뾰족한 수정"] = {
153260,
},
["무우라의 축복"] = {
153261,
},
["연마한 수정"] = {
153262,
},
["Send General Trigger"] = {
153263,
153264,
153287,
153288,
154983,
157295,
},
["조화의 수정"] = {
153265,
},
["폭파 지역"] = {
153267,
153273,
},
["납골당 발굴"] = {
153275,
153276,
},
["뭉개기"] = {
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
["끈적끈적"] = {
1251020,
},
["물건 파괴"] = {
153274,
175001,
383138,
},
["Slain Boss Cosmetic (Dead)"] = {
153277,
},
["빛의 길"] = {
153278,
},
["검은무쇠 바위 채광 중"] = {
153279,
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
156788,
157918,
169325,
},
["Free Yrel: Tracking Her Down - Crate Delivered to Killstripe Completed 01"] = {
153283,
},
["일로나의 잔꾀"] = {
153284,
},
["증기력 부여"] = {
153290,
},
["공허 보충"] = {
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
["푯대 사슬"] = {
153303,
},
["사슬 소환"] = {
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
["멍해짐의 사격"] = {
153310,
},
["바람의 벽"] = {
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
["사슬 푯대"] = {
153313,
},
["희생의 구덩이"] = {
153353,
153382,
153384,
},
["동전 떨구기"] = {
153319,
178986,
231012,
274572,
},
["굴러다니는 동전들"] = {
153322,
},
["위협 트리거"] = {
153325,
167892,
},
["곤봉 강타"] = {
153331,
},
["공허의 보호"] = {
153332,
1296408,
},
["죽음의 구르기"] = {
153336,
153340,
},
["Goo Flow State Purple"] = {
153338,
},
["강철 망치"] = {
153341,
},
["강철 머스킷총"] = {
153342,
},
["Free Yrel: PC Chain to Ok'mok"] = {
153345,
},
["낙하산 취소"] = {
153347,
339157,
},
["조화로운 기운"] = {
153348,
153349,
},
["Free Yrel: Tracking Her Down - Quest Abandon"] = {
153350,
},
["브룸 소환"] = {
153355,
},
["Ping Broom"] = {
153359,
},
["Free Yrel: Tracking Her Down - Mining Blackiron Rock - Cover"] = {
153361,
},
["방랑의 구름 발사 - 대상 찾기"] = {
153367,
},
["방랑의 구름 발사 고정된 목적지"] = {
153374,
},
["Tailthrasher Basin: Summon Cosmetic Rangari D'kaan"] = {
153375,
},
["이렐"] = {
153377,
154197,
},
["공격 지네 소환"] = {
153378,
},
["이렐 소환"] = {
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
["이상한 진홍색 에너지"] = {
153383,
153388,
},
["경주 소모품"] = {
153385,
153387,
},
["Summon Ostrich Attack (Jp3)"] = {
153390,
},
["화염의 장막"] = {
153396,
153400,
213449,
213450,
},
["위험 요소로 도약"] = {
153397,
},
["Transition"] = {
153399,
},
["폭풍전령"] = {
153401,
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
["폭탄 초시계"] = {
153409,
1299973,
},
["암흑계 수호"] = {
153415,
177763,
},
["증기력 해제"] = {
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
["해골파쇄"] = {
153470,
160690,
211810,
259298,
300296,
369790,
369791,
369792,
1280158,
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
["던전 완료"] = {
153483,
},
["Cosmetic Soul Missiles 02"] = {
153484,
},
["고약한 타액"] = {
1308862,
},
["영혼 되찾기"] = {
153486,
153487,
154921,
154925,
},
["용암 분사기 배낭"] = {
153490,
},
["노예사냥꾼의 해골 열쇠"] = {
153491,
},
["복수는 나의 것"] = {
153492,
},
["Mirror Image"] = {
153493,
},
["사악한 충돌"] = {
153499,
},
["지옥 웅덩이"] = {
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
["소모품 제거"] = {
153502,
},
["위협로봇 소환"] = {
153503,
153801,
},
["교란 허수아비 소환, 강화골렘,  N"] = {
153504,
},
["교란 허수아비 소환, 강화골렘, NE"] = {
153505,
},
["교란 허수아비 소환, 강화골렘, NW"] = {
153506,
},
["태양의 장신구 제작"] = {
153521,
},
["소용돌이 장신구 제작"] = {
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
["부족 돌"] = {
153539,
153540,
153541,
153542,
153543,
},
["Powerup Visual - Pitstop - Tallstrider Basic"] = {
153552,
},
["Deaggro > 60yds"] = {
153565,
},
["타조, 기본 오라"] = {
153566,
},
["Free Yrel: Escape! - D'kaan Summon Controller"] = {
153567,
},
["Free Yrel: Escape! - Summon Cosmetic D'kaan"] = {
153569,
},
["주문 막대 - 방랑콥터, 타조"] = {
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
["Naaru's Might"] = {
153591,
},
["빛나는 발걸음"] = {
153592,
},
["혜성 폭풍"] = {
216337,
287330,
320774,
321951,
326670,
329877,
329879,
},
["천둥 강타"] = {
153599,
},
["드칸의 표적이 됨"] = {
153601,
},
["강철 기수 소환"] = {
153603,
},
["Wind Ramp A"] = {
153622,
},
["공허 사슬"] = {
1255390,
1269545,
},
["강철의 화살"] = {
153642,
166996,
169414,
},
["겨울말벌 맹독 치유"] = {
153669,
154882,
154884,
154887,
},
["바위 폭풍"] = {
153670,
153671,
153672,
153708,
153720,
},
["대지 흔들기"] = {
153673,
265709,
},
["방어구 강화"] = {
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
201055,
239245,
239246,
239247,
239248,
472273,
},
["로켓타조"] = {
153675,
179252,
},
["주문 막대 - 강화골렘, 타조"] = {
153676,
},
["조용한 자살 (비전)"] = {
153678,
},
["대지 으깨기"] = {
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
["괴저성 기름찌끼"] = {
153690,
},
["천둥 골짜기 그론 사슬 (왼손)"] = {
153695,
},
["천둥 골짜기 그론 사슬 (오른손)"] = {
153696,
},
["Copy Weapon (No Threat)"] = {
153698,
},
["물 쇄도"] = {
153699,
},
["천둥 골짜기 그론 발버둥"] = {
153700,
},
["작살에 맞음"] = {
153701,
259821,
259823,
},
["Boulder Cosmetic"] = {
153704,
},
["Permanent Feign Death (Drowned Anim Kit)"] = {
153706,
231580,
},
["쇠날발톱"] = {
153709,
156287,
227876,
228920,
334769,
334934,
},
["Shadowmoon - MRN Test"] = {
153711,
},
["천둥 골짜기 그론 풀려남"] = {
153712,
},
["불안정성"] = {
153714,
216472,
333558,
346296,
362447,
1228208,
},
["사랑의 빛"] = {
153715,
},
["평온함"] = {
153716,
273126,
},
["경주타조"] = {
153722,
179283,
179750,
},
["지옥불꽃"] = {
153725,
193704,
194222,
195745,
221094,
221097,
221100,
},
["지옥불꽃 주기적 생성"] = {
153727,
},
["Gronn Theft Autocannon: Maintain Draka Summons"] = {
153728,
},
["고통의 랜치"] = {
153730,
},
["Cosmetic Throw"] = {
153734,
},
["창 일격"] = {
153737,
},
["흐느끼는 농장 일꾼"] = {
153738,
154520,
},
["도망치는 난민"] = {
153740,
153744,
154525,
},
["고동치는 전지"] = {
153741,
153751,
},
["Create Area Trigger"] = {
153745,
266929,
292439,
302808,
446897,
},
["채찍 충격"] = {
153748,
},
["경주자, 기본"] = {
153756,
},
["공격 경고"] = {
153758,
},
["항만"] = {
153760,
},
["아르거스의 발톱"] = {
153762,
153764,
},
["카르만 소환"] = {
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
["강하게 물기"] = {
153769,
153770,
167945,
},
["검은바위 도가니"] = {
153771,
},
["돌진 날개"] = {
153774,
},
["악마의 침입"] = {
153775,
153777,
164127,
164128,
},
["모크릭 폭탄"] = {
153776,
},
["집결의 깃발"] = {
153792,
},
["관통된 방어구"] = {
153795,
},
["집결 깃발"] = {
153799,
153803,
174419,
174420,
174421,
303502,
303503,
303506,
},
["태양의 섬광 소환"] = {
153810,
},
["끈끈이 수류탄"] = {
153833,
153886,
153889,
153891,
},
["아서스의 눈물 창조"] = {
153840,
},
["Debug - Garrison - Create Townie, Male"] = {
153893,
},
["Debug - Garrison - Create Townie, Spread, Male"] = {
153894,
},
["분쇄의 가르기"] = {
153897,
167815,
183025,
272273,
341827,
341833,
412505,
},
["수산나 소환"] = {
153900,
153951,
},
["생기발랄 난초 으깨기"] = {
153901,
},
["생기발랄 난초"] = {
153902,
},
["춤칼"] = {
153905,
153907,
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
["격앙"] = {
153923,
417467,
},
["드레나이 무기 제공"] = {
153925,
},
["Debug - Garrison - Create Object, Signpost"] = {
153927,
},
["강물하마 심장 추가"] = {
153928,
},
["심장 추가됨"] = {
153930,
},
["튀는 사격"] = {
153931,
},
["포자박쥐 독 추가"] = {
153932,
},
["독 추가"] = {
153933,
},
["맹독넝쿨 잎사귀 추가"] = {
153934,
},
["잎사귀 추가됨"] = {
153935,
},
["파편 폭풍"] = {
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
["구속된 영혼"] = {
191896,
194119,
312394,
314681,
322675,
341453,
},
["Play Rulkan Event"] = {
153947,
},
["Shadow Skeleton Aura"] = {
153948,
},
["Shadow Skeleton Death Aura"] = {
153949,
},
["Free Our Brothers and Sisters: Cosmetic Slap"] = {
153952,
},
["Cast Down"] = {
153954,
153955,
156789,
},
["무기 아이템 주기"] = {
153956,
},
["잎사귀 선택됨"] = {
153957,
},
["독 선택"] = {
153959,
},
["약초 선택됨"] = {
153960,
},
["Save Wolf Home: Cosmetic Combat Attack Slam"] = {
153966,
},
["심장 선택됨"] = {
153969,
},
["달빛 약초 추가"] = {
153970,
},
["Teleport to 5"] = {
153972,
},
["약초 추가됨"] = {
153973,
},
["Debug - Garrison - Create Townie, Blacksmith"] = {
153976,
},
["영혼 거두기"] = {
153977,
181880,
217237,
217240,
229906,
243883,
260512,
261580,
327056,
},
["영혼의 지팡이"] = {
153978,
154038,
155848,
},
["Debug - Garrison - Create Object, Blacksmith, Anvil"] = {
153979,
},
["찢긴 영혼"] = {
153992,
154000,
1265929,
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
262221,
324873,
345012,
345016,
345017,
345018,
345101,
415411,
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
["검은바위 광견병"] = {
154017,
},
["탈출 불가"] = {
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
["피투성이 베기"] = {
154023,
185698,
},
["중재자"] = {
154028,
154050,
408645,
},
["렌즈 반사광"] = {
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
["반항적인 정신"] = {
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
["날뛰는 광분"] = {
154039,
154041,
},
["테일린 다크앤빌 호출"] = {
154040,
},
["암흑 집중"] = {
154045,
155680,
161748,
163286,
201031,
208082,
227445,
234289,
306886,
323849,
329651,
1308656,
},
["Teleport to 3"] = {
154046,
},
["Teleport to 9"] = {
154048,
},
["부하 부르기"] = {
154049,
156791,
},
["점성술사"] = {
154053,
154056,
},
["Shadow Skeleton Giant Aura"] = {
154054,
},
["순간이동 논리"] = {
154057,
},
["Debug - Garrison - Create Object, Blacksmith, Forge"] = {
154061,
},
["Debug - Garrison - Create Object, Blacksmith, Trough"] = {
154062,
},
["수도자"] = {
154065,
154082,
},
["빛줄기"] = {
154072,
154074,
179171,
193476,
},
["Shadow Skeleton Giant Death Aura"] = {
154076,
},
["홀로그램"] = {
154084,
154806,
155059,
167131,
179375,
201239,
207408,
229229,
231696,
237741,
250664,
275498,
290650,
313537,
326453,
340514,
342524,
356964,
449225,
466883,
467255,
474042,
1221340,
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
["산탄총 발사"] = {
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
["덫 소환"] = {
154097,
},
["Save Wolf Home: Trokar Slain Step Complete 01"] = {
154098,
},
["Save Wolf Home: Trokar Slain Step Complete 02"] = {
154099,
},
["검은바위 도가니와 사용 효과"] = {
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
["검은바위 정령 소환"] = {
154106,
},
["The Farseer: Warleader Gargrak Slain Step Complete 01"] = {
154107,
},
["The Farseer: Warleader Gargrak Slain Step Complete 02"] = {
154108,
},
["타오르는 강타"] = {
154110,
154113,
154115,
198597,
},
["창백한 오크 소환"] = {
154112,
154116,
154117,
154146,
},
["근접"] = {
154121,
171438,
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
350478,
350526,
350533,
361294,
363720,
364678,
369543,
418991,
418992,
418993,
427989,
1226507,
1226508,
1226509,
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
["Teleport"] = {
154129,
280783,
280796,
280805,
280814,
280819,
280822,
282064,
283586,
283811,
284790,
286091,
286092,
286731,
299694,
305712,
344236,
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
["강철 포화"] = {
154145,
154154,
167856,
167857,
169311,
169312,
},
["탈출 버튼"] = {
154148,
},
["광선"] = {
182908,
183062,
193372,
193373,
194180,
194262,
194272,
194523,
194953,
196366,
200077,
201042,
201043,
207544,
213218,
218431,
218433,
243436,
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
337710,
376763,
401173,
406466,
462399,
1224345,
1233876,
1252127,
1283607,
1302848,
1302868,
1304835,
1309286,
},
["로크나르 소환"] = {
154151,
155104,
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
251300,
262079,
324719,
},
["Debug - Garrison - Job - Infirmary - Operating Table, Heal"] = {
154158,
},
["기력 충전"] = {
154162,
328367,
335181,
341161,
346324,
348556,
359101,
359194,
363630,
364356,
365230,
365571,
365688,
366627,
369099,
370727,
394520,
402538,
402550,
404280,
409467,
409468,
421808,
421809,
474344,
474347,
474352,
474353,
474354,
474488,
1213324,
1213325,
1213328,
1213329,
1226646,
1250048,
1250049,
1250050,
1255744,
1262354,
1262355,
1262358,
1262360,
1263777,
1263778,
1263779,
1263780,
1264661,
1264662,
1264663,
1264665,
1269639,
1275664,
1275665,
1275666,
1275668,
1297308,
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
["기질"] = {
154172,
157953,
},
["비전 폭탄"] = {
192705,
192711,
227618,
231841,
366619,
},
["다 자란 칼리리"] = {
154180,
},
["전투기 강화"] = {
154181,
154182,
156042,
156043,
156045,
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
["긴급 소집 경보 파수병"] = {
154190,
},
["Spotlight Visual"] = {
154198,
},
["깃발 소환 제거"] = {
154199,
},
["충돌하는 파도"] = {
154202,
154207,
154208,
154210,
154212,
259376,
},
["썬더후프 소환"] = {
154204,
},
["로카 소환"] = {
154205,
},
["파수병 죽음"] = {
154209,
},
["Pale Cave: Maintain Summon - Roka Guardian"] = {
154211,
},
["파수병 비활성화"] = {
154213,
},
["긴급 소집 경보"] = {
154215,
},
["태양 치유 회오리"] = {
154216,
},
["로카 귀환"] = {
154220,
},
["감시 종료"] = {
154225,
},
["룬 기둥"] = {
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
["수액"] = {
322340,
1287569,
1287581,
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
["주술석: 늑대의 축복"] = {
154253,
154274,
},
["늑대의 축복"] = {
154255,
154256,
},
["Debug - Garrison - Dowse At Trough"] = {
154258,
},
["주술석: 늑대의 정령"] = {
154259,
154275,
155347,
},
["찬란한 분노"] = {
155525,
},
["속박 풀린 힘"] = {
154265,
},
["Summon Spirits Effect"] = {
154272,
},
["Summon Frost Wolf Taxi"] = {
154276,
154277,
},
["뿌리 타기"] = {
154278,
},
["넬쥴의 의식"] = {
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
["마력 수송관"] = {
154294,
154315,
166168,
177587,
337724,
},
["크나큰 포만감"] = {
154295,
},
["수송관 닫기"] = {
154296,
},
["Ner'zhul Finale Skybox"] = {
154297,
},
["전체 일반 사슬"] = {
154298,
},
["항상, 자살"] = {
154299,
},
["Debug - Garrison - Create Object, Infirmary, Cloth Bolt"] = {
154300,
},
["수송관 봉인"] = {
154302,
154900,
154901,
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
["부패한 천식"] = {
154379,
},
["기침하는 아귀"] = {
154312,
},
["광포한 머리"] = {
154313,
},
["들썩거리는 모래주머니"] = {
154314,
},
["Debug - Garrison - Create Object, Infirmary, IV"] = {
154316,
},
["재생 중"] = {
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
["부식성 방울"] = {
154384,
394381,
394383,
},
["카두스 소환"] = {
154337,
154406,
},
["마지막 걸음: 장면 취소"] = {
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
["죽음의 징조"] = {
154350,
154352,
177691,
},
["Omen of Death"] = {
154351,
},
["영혼의 공포"] = {
154354,
},
["탑승자의 생명력 100%만큼 회복"] = {
154358,
},
["물약 투여"] = {
154361,
},
["Moving Target: Summon Iron Wolf"] = {
154378,
},
["헴마 소환"] = {
154380,
},
["바위발굽 타기"] = {
154385,
},
["살펴보는 중"] = {
154390,
220521,
243391,
254961,
254964,
254965,
254969,
261760,
272150,
305145,
307070,
324122,
324123,
324515,
324604,
324762,
327844,
330057,
330059,
330774,
331337,
331913,
360275,
364503,
364546,
367384,
372637,
373505,
373506,
373507,
373508,
384145,
389418,
391032,
391034,
396032,
396582,
397613,
407514,
410145,
410189,
412632,
414269,
414276,
425209,
428111,
430471,
432272,
434291,
443244,
444380,
460176,
464741,
465561,
468263,
469257,
471327,
472790,
1213851,
1220866,
1226498,
1226691,
1229291,
1229748,
1234109,
1235090,
1235093,
1235095,
1235128,
1240410,
1243143,
1243147,
1243150,
1243817,
1245378,
1264570,
1264617,
1280536,
1286603,
1286960,
1293906,
},
["공허 포화"] = {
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
["헴마 및 카두스 소환"] = {
154401,
154402,
},
["Give Item - Ritual Remains"] = {
154407,
},
["축축한 열기"] = {
154409,
},
["Lokra's Axe Throw"] = {
154411,
},
["강철 늑대 창 던지기"] = {
154412,
},
["창에 찔림"] = {
154413,
167248,
167473,
247394,
353868,
404847,
},
["강철의 칼날"] = {
154417,
},
["Debug - Garrison - Advert - Converse with passerby"] = {
154422,
},
["선조의 힘"] = {
154424,
154425,
},
["Debug - Garrison - Advert - Converse with passerby (target self)"] = {
154427,
},
["자철석 쐐기"] = {
154435,
},
["PvP Test Buff 6.0"] = {
154429,
},
["나루의 응보"] = {
154430,
},
["Debug - Garrison - Create Object, Bench"] = {
154432,
},
["상처날개 소환"] = {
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
["파편 회오리"] = {
154448,
},
["영혼술사"] = {
154452,
},
["Summon Controller"] = {
154454,
},
["Child of Fury - Credit"] = {
154456,
},
["분비샘 과부하"] = {
154473,
},
["선인의 치유력 물결"] = {
154461,
},
["뼈의 의식"] = {
154671,
},
["Debug - Garrison - Create Townie, cat"] = {
154463,
},
["Debug - Garrison - Spellbar - NPCs 2"] = {
154464,
},
["어미멧돼지 내려오기"] = {
154466,
},
["Summon Adds"] = {
154467,
},
["Permanent Feign Death (Flies)"] = {
154470,
235678,
},
["수정의 빛"] = {
154492,
},
["무기 주는 중"] = {
154475,
154485,
},
["쟁키의 썩은주먹 소환"] = {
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
["꿰뚫는 뿔"] = {
154489,
199151,
458409,
},
["Spawn Ghosts Visual"] = {
154494,
},
["온기"] = {
154511,
154513,
398118,
398849,
1295528,
},
["Soul Well Summon"] = {
154512,
},
["버섯"] = {
154515,
154517,
154595,
1222409,
1327493,
1327496,
1327497,
},
["착취의 버섯"] = {
154519,
},
["Debug - Garrison - Create Townie, Guard"] = {
154539,
},
["병력 이동 중"] = {
154542,
},
["공포에 젖은 비명"] = {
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
["집속탄 발사"] = {
154556,
155264,
162711,
},
["Summon Client-Side Scene: Orc Boat to Wor'gol"] = {
154558,
},
["Weezer Ability Timer"] = {
154564,
},
["방어 파쇄"] = {
154568,
154585,
154589,
154596,
154597,
154598,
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
["스랄, 드렉타르, 현자의 귀 소환 취소"] = {
154587,
},
["Debug - Garrison - Spellbar - Adverts"] = {
154590,
},
["킬로그 차원문"] = {
154591,
},
["Piece of Cake Abandon Aura"] = {
154593,
},
["부자에서 알거지로"] = {
154599,
},
["주기적 충전"] = {
154607,
},
["Summon Vehicle"] = {
154609,
283563,
},
["Summon Illona Vehicle"] = {
154610,
},
["포자 집합체"] = {
154611,
},
["버섯의 비밀"] = {
154614,
},
["깨진 수정"] = {
154617,
},
["Drek'Thar Summon Stopper Aura"] = {
154619,
},
["General Trigger 21 (Target Self and Summons)"] = {
154620,
},
["충만한 포자"] = {
154621,
236128,
},
["Ping Leafreader"] = {
154622,
},
["기계 부품 투척"] = {
154624,
},
["Debug - Garrison - Align Facing with Closest Garrison Bunny"] = {
154627,
},
["포자 먹기"] = {
154629,
},
["배에 가득찬 포자"] = {
154630,
},
["크게 휘두르기"] = {
154632,
259302,
295492,
295493,
316855,
344935,
446462,
},
["Permanent Feign Death (Stun, Untrackable)"] = {
154633,
},
["Play Scene: Ga'nar Arrives at Beach"] = {
154634,
},
["현자의 귀 소환"] = {
154637,
154638,
156207,
},
["SmeltCraft Scene"] = {
154640,
},
["강철 지원군 소환"] = {
154643,
154644,
},
["Summon Iron Reinforcements"] = {
154645,
},
["Debug - Garrison - Populate, Increase"] = {
154649,
},
["드렉타르, 스랄 소환"] = {
154650,
},
["Debug - Garrison - Population, Remove People"] = {
154653,
},
["SmeltCraft - Ping"] = {
154654,
},
["포탑 활성화"] = {
154659,
},
["어둠의 예언"] = {
154660,
154687,
154689,
154690,
154691,
154692,
154716,
},
["구이"] = {
154661,
375932,
375933,
},
["오싹이"] = {
154662,
},
["Summon Caravan"] = {
154666,
},
["Summon Durotan and Thrall"] = {
154673,
},
["유령무쇠 광맥 소환"] = {
154675,
},
["트릴리움 광맥 소환"] = {
154676,
},
["살아있는 강철 광맥 소환"] = {
154677,
},
["Dust Cosmetic"] = {
154678,
},
["콜록이"] = {
154685,
},
["검은바위 첨탑 시나리오"] = {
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
["무장함"] = {
154722,
350079,
472815,
1294731,
},
["Debug - Garrison - Push Advert to Self - Vendor"] = {
154726,
},
["감시자의 망치"] = {
154729,
154730,
154738,
154740,
154741,
},
["Debug - Garrison - Cooking Noodle Cart - Tier 3 - 10p Spawn"] = {
154732,
},
["파괴의 의식"] = {
154733,
154734,
154735,
154805,
154823,
154974,
171717,
},
["비전 지각"] = {
154742,
},
["우직함"] = {
154743,
},
["대지난타"] = {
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
["서리늑대의 정령"] = {
154760,
},
["약한 면역 체계"] = {
154761,
},
["대포 파괴 중"] = {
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
["쟈가하리의 방패"] = {
154782,
},
["Debug - Garrison - Smelting"] = {
154786,
},
["격발 준비 완료"] = {
154787,
},
["안전 면역 실패"] = {
154788,
},
["혼령술사"] = {
154789,
},
["영혼의 물결"] = {
154794,
},
["쟈가하리의 부적"] = {
154791,
154792,
},
["혼령 결속"] = {
307786,
},
["Stealth Animation"] = {
154795,
},
["Touch of Elune - Day"] = {
154796,
},
["Touch of Elune - Night"] = {
154797,
},
["Kill Credit - Gorgrond - Forgotten Caves - Invite Greblin - Kill Credit (JP3)"] = {
154804,
},
["덩굴 타기"] = {
154812,
},
["서리 연꽃 소환"] = {
154816,
},
["포자 폭탄"] = {
154824,
154825,
154826,
231456,
231463,
231465,
231466,
},
["치유의 덩굴"] = {
154829,
154830,
},
["Gol'kosh Cosmetic Sustain Aura"] = {
154832,
},
["부적 던지기"] = {
154833,
},
["영혼 파장"] = {
1305638,
},
["탈랭 쥐 보통"] = {
230240,
},
["공허 정지장"] = {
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
["시체 소환"] = {
154862,
155461,
259040,
347053,
356282,
},
["Debug - Garrison - Target Says - Guard 01b"] = {
154869,
},
["보상 - 겁먹은 볼렌"] = {
154871,
},
["Send Durotan Cheer Event"] = {
154872,
},
["점 치기"] = {
154873,
1227628,
},
["금고 검사"] = {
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
["해독제로 치료하는 중"] = {
154888,
1256543,
1256557,
},
["표적 재설정"] = {
154886,
},
["Debug - Garrison - Create Object, Tombstone"] = {
154893,
},
["Summon Velen"] = {
154895,
155892,
155906,
155915,
},
["어미멧돼지 쿠랏"] = {
154897,
},
["Debug - Garrison - Create Object, Look at Me Object"] = {
154902,
},
["아르거스의 홀로그램"] = {
154903,
},
["Fury of Frostfire: Summon Conversation Stalker"] = {
154905,
},
["강화 갑옷"] = {
154907,
297166,
342849,
},
["킬제덴 전문가 소환"] = {
154908,
},
["벨렌 전문가 소환"] = {
154909,
},
["나루 전문가 소환"] = {
154910,
},
["추락 전문가 소환"] = {
154911,
},
["아르거스 전문가 소환"] = {
154912,
},
["가나르의 분노"] = {
154913,
},
["용암 베기"] = {
154914,
154915,
},
["방어 프리즘 제작"] = {
154917,
154918,
},
["영혼 오라"] = {
154920,
181260,
203950,
267881,
351471,
},
["생명의 결속"] = {
154923,
154924,
159308,
159309,
159353,
376252,
},
["생명의 결속 전령 소환"] = {
154926,
},
["생명의 결속: 희생"] = {
154927,
159310,
},
["어둠의 폭풍"] = {
154929,
154930,
},
["녹아내린 격류"] = {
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
283670,
289340,
289341,
289342,
289343,
289345,
289346,
357162,
357292,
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
},
["영혼 잃음"] = {
154947,
},
["Debug - Garrison - Create Object, Event - Danger - Hide"] = {
154957,
},
["봉쇄됨"] = {
154960,
210399,
},
["영혼회오리"] = {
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
["Debug - Garrison - Event - Danger - Headless Horseman"] = {
154977,
},
["Ner'zhul's Ritual"] = {
154985,
154995,
},
["불지옥 숨결"] = {
154988,
},
["휘몰아치는 불"] = {
154996,
155025,
155029,
},
["오르무스 소환"] = {
155001,
},
["구원 소환"] = {
155002,
},
["암흑 격류"] = {
1289598,
},
["Skull Eater Cosmetic"] = {
155021,
},
["무시무시한 발톱"] = {
155032,
},
["Frostfire Finale Scenario - Attack Boss"] = {
155034,
},
["오락 소환"] = {
155035,
},
["경화의 힘"] = {
155040,
158012,
},
["전문 검투사의 전쟁 뿔피리"] = {
155043,
},
["Debug - Garrison - Push Advert to Self - Infirmary Cot"] = {
155044,
},
["새끼 서리늑대 소환"] = {
155045,
},
["Interact Spell"] = {
155046,
155071,
},
["Cosmetic - Arakkoa Scout Carrying Frostwind Rock A01"] = {
155048,
},
["검투사 돌진"] = {
155054,
},
["용암 못"] = {
164173,
164189,
215679,
283957,
},
["상처 찢기"] = {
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
["재점화"] = {
253193,
374573,
},
["Garrison Owner"] = {
155075,
},
["지옥불 균열"] = {
155076,
228656,
228657,
},
["압도적인 강타"] = {
155077,
155078,
},
["동굴 거미 소환"] = {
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
["커다란 드레노어 조개"] = {
155089,
},
["오싹꼬리의 어미 소환"] = {
155090,
},
["Summon Found Pup 001"] = {
155091,
},
["수습생의 칼날"] = {
155092,
},
["Summon Found Pup 002"] = {
155093,
},
["Summon Found Pup 000"] = {
155094,
},
["노란색 느낌표"] = {
155096,
155098,
196230,
196231,
},
["그론의 분노"] = {
155097,
155099,
},
["풀어주는 중"] = {
155103,
159378,
175051,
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
276750,
291308,
296317,
312914,
317764,
319761,
338710,
342127,
},
["황천의 방패"] = {
155110,
155113,
156729,
},
["낫 휘두르기"] = {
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
["볼렌 구출"] = {
155122,
},
["겁먹은 볼렌 구출 또는 사망"] = {
155124,
},
["Climbing Rope Aura"] = {
155125,
},
["등반 줄"] = {
155126,
},
["감금 사슬"] = {
155136,
},
["Play Client-Side Scene: Telescope Orgrim"] = {
155137,
155477,
156010,
156142,
},
["거미"] = {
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
["덧불"] = {
155148,
1254194,
},
["열기 동공"] = {
155149,
1247729,
},
["Debug - Garrison - Face You if Not Sitting"] = {
155151,
},
["Flowerpicker's Mark"] = {
155154,
},
["새끼용 우리 열기"] = {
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
["반응성 대지의 보호막"] = {
155171,
155173,
156966,
},
["풀무질"] = {
155180,
155181,
1261261,
},
["Cosmetic (Dead)"] = {
155184,
},
["야생의 울부짖음"] = {
155198,
155208,
},
["억제 장치"] = {
155203,
},
["원시비룡 풀어주기"] = {
155205,
},
["위협적인 강타"] = {
155206,
},
["Remove Invisibility"] = {
155210,
},
["어둠의 융합체 소환"] = {
155212,
155227,
},
["Suicide (No Log, Wood Burst)"] = {
155214,
},
["울화통"] = {
155221,
155520,
},
["고독한 늑대"] = {
155228,
164273,
295390,
},
["눈사태 손바닥"] = {
155230,
},
["타락 제거됨"] = {
155231,
155232,
},
["활동 정지"] = {
155233,
160641,
},
["영혼 폭풍우"] = {
155234,
155258,
155293,
155303,
},
["Play Client-Side Scene: Flowerpicker Homage"] = {
155237,
},
["달궈짐"] = {
155240,
},
["왼쪽 피스톤"] = {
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
["오른쪽 피스톤"] = {
155255,
},
["라클라 소환"] = {
155257,
},
["Attacking While Invisible"] = {
155262,
},
["복수심에 불타는 도끼"] = {
155279,
155292,
},
["가열로의 심장"] = {
155288,
},
["불타는 몸"] = {
155298,
},
["Kaz Visuals"] = {
155302,
},
["불탄 몸"] = {
155304,
},
["Award Loot - PvP - Battleground - Winner - Gold"] = {
155306,
},
["Award Loot - PvP - Battleground - Loser - Bronze"] = {
155307,
},
["폭발물 놓기"] = {
155308,
},
["카즈 소환"] = {
155309,
},
["Fly"] = {
155312,
},
["주술석: 불의 손길"] = {
155313,
155315,
},
["NLC Aura Test"] = {
155316,
},
["멈출 수 없는 의지"] = {
155320,
155321,
155823,
173538,
188692,
200853,
},
["석화의 강타"] = {
155798,
},
["Rubble Open Visual"] = {
155324,
},
["불꽃 방출"] = {
155328,
288491,
},
["주술석: 얼음의 손길"] = {
155333,
155334,
},
["얼음의 손길"] = {
394994,
},
["오우거의 인내"] = {
155337,
},
["폭발물 폭발"] = {
155338,
342892,
},
["휘몰아치는 질풍의 분노"] = {
155339,
},
["주술석: 휘몰아치는 질풍의 분노"] = {
155343,
155344,
},
["주술석: 오우거의 인내"] = {
155345,
155346,
},
["늑대의 축복 발견됨"] = {
155348,
},
["늑대의 정령 발견됨"] = {
155351,
},
["휘몰아치는 질풍의 분노 발견"] = {
155352,
},
["오우거의 인내 발견됨"] = {
155353,
},
["불의 손길 발견됨"] = {
155354,
},
["얼음의 손길 발견됨"] = {
155355,
},
["드레나이 탄광 함몰 분진 강하"] = {
155359,
},
["비료 던지기"] = {
155372,
},
["Talador 6.x: JLR - Side Quest - Jorune Mine - Intro Sequence Flag Quest"] = {
155374,
},
["드칸의 사냥꾼의 징표"] = {
155386,
},
["드레노어 민첩성 영약"] = {
155396,
},
["맥주 테이블 강타"] = {
155417,
},
["Follow The Tracks: Area Trigger Dummy to D'kaan"] = {
155420,
},
["무작위 비근접 계열 플레이어 선택"] = {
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
["강철 배"] = {
155439,
},
["다가오는 낙하기"] = {
155440,
160773,
165666,
179581,
},
["이파리그늘"] = {
155446,
164676,
},
["산의 분노"] = {
155454,
155456,
155457,
155656,
},
["늑대의 교활함"] = {
155458,
155565,
},
["라일라크의 혼"] = {
155459,
},
["엘레크의 분노"] = {
155460,
163247,
},
["갈래발굽의 심장"] = {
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
["톱날 부메랑 (구)"] = {
155478,
155479,
155483,
},
["Kill Credit to Demon Creator"] = {
155480,
},
["Ride Dethroller - Teleport"] = {
155481,
},
["죽음밀대 타기"] = {
155482,
},
["하늘 높이 톱날 던지기"] = {
155490,
155491,
},
["오그림 설명"] = {
155495,
},
["Give 99 Mana"] = {
155496,
},
["초고열 파편"] = {
155497,
},
["원기 회복의 약"] = {
188938,
},
["늑골 분쇄자"] = {
155510,
},
["Generic - 2H Melee Instakill"] = {
155516,
},
["척추 파쇄자"] = {
155518,
155519,
156113,
156130,
156144,
156163,
},
["오그림과 전투"] = {
155533,
},
["격노 재생성"] = {
155534,
173204,
},
["The Iron Front: Flavor Area Trigger Summon Iron Front Survivor"] = {
155535,
},
["Generic - Timer Aura - 2 Seconds"] = {
155536,
},
["파괴적인 광기"] = {
155539,
},
["Vindicator Maraad: Dummy Attack w/Knockback"] = {
155544,
},
["Iron Horde Raider: Maraad's Attackers Attack"] = {
155546,
},
["케트야의 강화 방어구"] = {
155551,
},
["스팸 방지"] = {
155552,
},
["강철 벌목기 비활성화"] = {
155553,
},
["Clickable Box"] = {
155554,
},
["오그림 전투 단계"] = {
155559,
},
["오그림의 사슬"] = {
155560,
},
["Failure Aura"] = {
155562,
},
["Bastion Rise: Client-Side Incoming Event to Maraad"] = {
155566,
},
["Test"] = {
155568,
161360,
185404,
194066,
199479,
199480,
199482,
202362,
235830,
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
316514,
324310,
361906,
361907,
361908,
427825,
469729,
1225971,
1226643,
1233431,
1241798,
1256372,
1305954,
},
["잿불늑대 소환"] = {
155570,
155776,
},
["용암으로부터 탈출"] = {
155571,
},
["이렐 공격"] = {
155573,
},
["Yrel Aura"] = {
155574,
},
["엘룬의 수호자"] = {
155578,
213680,
},
["달 바라기"] = {
155580,
155627,
},
["공허의 노예"] = {
155591,
},
["The Ascent - Clean up (self)"] = {
155602,
},
["Flame Vault - Effects"] = {
155608,
},
["Cosmetic Lava"] = {
155609,
},
["Cosmetic - Camouflage State"] = {
155632,
},
["불꽃놀이의 추가 보상"] = {
155634,
155635,
},
["보호막 강타"] = {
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
["엘레크 날기"] = {
155645,
},
["NPC Reaction"] = {
155647,
},
["가슴 부딪히기"] = {
155649,
155695,
155842,
155844,
155845,
},
["정비 중"] = {
155652,
269295,
},
["격노 제조기"] = {
155654,
},
["Red CTF Flag Visual"] = {
155655,
},
["가면 쓰는 중"] = {
155658,
155678,
},
["노예 풀어주기"] = {
155666,
},
["Debug - Garrison - Create Object, Wanted Poster"] = {
155667,
},
["파괴의 강타"] = {
155673,
169158,
280155,
},
["싹틔우기"] = {
155675,
210861,
},
["일반 탈것-애완동물 사랑 트리거"] = {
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
["사망을 익사로 대체"] = {
155677,
},
["붕괴시키는 포효"] = {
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
["강철의 별 지역 트리거"] = {
155693,
},
["탈라도르 강철 호드 최종 시나리오 시작"] = {
155696,
},
["오그림을 사슬로 묶기"] = {
155698,
},
["땅에 씨앗을 뿌리는 중"] = {
155699,
},
["튕기는 도끼날"] = {
155705,
155711,
},
["We Need Three Things: Black Powder Trail - Scene Aura"] = {
155717,
},
["열차 하차"] = {
155719,
156164,
163827,
},
["검은강철 회오리"] = {
155720,
155721,
155728,
166149,
},
["용암핵"] = {
155723,
},
["오그림 포획"] = {
155724,
},
["Tuurem Explosion (Flag Quest)"] = {
155725,
},
["Play Client-Side Scene: Tuurem Explosion"] = {
155726,
},
["용암핵 도약"] = {
155732,
},
["충전된 에펙시스 수정"] = {
155744,
},
["General Trigger 45 (Target Self and Summons)"] = {
155749,
},
["Cancel Summon Functional Iron Shredder"] = {
155750,
},
["원시 용암"] = {
155754,
},
["에펙시스 충전"] = {
155755,
},
["카드가와 듀로탄 대화"] = {
155761,
},
["Give 49 Mana"] = {
155770,
},
["억제 장치 생성"] = {
155771,
},
["Debug - Garrison - NPC Takes Break - Current Target"] = {
155775,
},
["암흑 아귀"] = {
155779,
},
["Debug - Garrison - NPC Takes Break - Self Target"] = {
155780,
},
["특화: 자연의 수호자"] = {
155783,
159195,
},
["Self Destruction: Trigger Scene Advance"] = {
155787,
},
["잿가루 조각 소환"] = {
155799,
155800,
},
["Debug - Garrison - Push Need - 1-Shot, Despawn"] = {
155801,
},
["Debug - Garrison - Push Need - 1-Shot, Comfort"] = {
155806,
},
["카두즈 소환"] = {
155808,
},
["데이터 분석 시작"] = {
155811,
},
["Transition: Kaz leaving Stonemaul"] = {
155812,
},
["고문 보기"] = {
155813,
},
["강철 모집"] = {
155817,
},
["그슬리는 화상"] = {
161823,
},
["배고픈 충동"] = {
155819,
165127,
},
["허수아비 검은바위 주문 흡수"] = {
155822,
},
["뻣뻣한 털"] = {
362723,
362725,
},
["불 희생자"] = {
155839,
},
["사마라 추방"] = {
155846,
},
["카이레쉬 소환"] = {
155851,
},
["열기 수치 증가"] = {
155855,
},
["검은바위 광석 생성"] = {
155856,
155857,
155859,
},
["황폐의 소용돌이"] = {
155865,
206851,
},
["Velen's Staff - PH MODEL"] = {
155867,
},
["벨렌의 지팡이 소환"] = {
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
["그늘 백합"] = {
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
["벨렌 충전 중"] = {
155891,
},
["No NPC Damage Below Override Points%"] = {
155893,
352930,
},
["마라드 소환"] = {
155894,
155941,
164797,
165800,
172898,
},
["지축붕괴 충돌"] = {
454889,
454891,
},
["구르는 분노"] = {
155898,
155900,
174183,
},
["Summon Velen's Staff"] = {
155904,
},
["불안정한 잿가루 방출"] = {
155907,
155908,
155916,
},
["불안정한 잿가루 폭발"] = {
155910,
},
["강화된 비전력"] = {
241460,
241462,
1286727,
},
["Allow Molten Torrent Cast"] = {
155912,
},
["사슬 가르기"] = {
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
["벨렌 소환"] = {
155955,
158760,
241568,
244641,
245499,
},
["벨렌 신성 상태"] = {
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
["Maintain Summon: The Suit Guardian"] = {
155988,
},
["검은 별의 수호물"] = {
155993,
},
["압축기"] = {
155995,
158139,
160143,
160346,
160578,
160718,
174826,
178334,
},
["가루 표본 생성"] = {
155999,
},
["사슬 창"] = {
156005,
},
["Give Boss Kill Credit"] = {
156014,
},
["파열하는 응시"] = {
156015,
},
["Ruptering Gaze Cosmetic"] = {
156019,
},
["주둔지 생성: 어둠달 골짜기 얼라이언스"] = {
156020,
},
["아타루의 빛"] = {
156021,
},
["삼중 휩쓸기"] = {
156022,
156023,
156027,
},
["잿가루 폭탄 투척"] = {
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
["잿가루 폭탄"] = {
156032,
156035,
156036,
156037,
156053,
156057,
},
["어둠의 부름"] = {
1252076,
},
["잿가루범벅"] = {
156420,
156548,
},
["Give Item - Barbed Thunderlord Spear"] = {
156049,
},
["오글소프의 탄환 분열기"] = {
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
["잿가루 구멍"] = {
156056,
156065,
157021,
},
["무자비한 발차기"] = {
156058,
176194,
176688,
319167,
},
["Megawatt Filament (DND)"] = {
156059,
},
["메가와트 전선"] = {
156060,
},
["드레노어 방어도 영약"] = {
162289,
},
["테일린의 응급조치 소환 가능"] = {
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
316289,
316290,
316293,
316294,
316430,
336831,
1239280,
1239686,
},
["앙고로쉬의 의식"] = {
156087,
},
["흑마법서: 결속 소환"] = {
156092,
},
["Invisible Channel Beam"] = {
156095,
269162,
},
["타르폭탄 작렬"] = {
157004,
},
["앙고로쉬 마법책 소환"] = {
156102,
},
["관통의 투척"] = {
156107,
156110,
156111,
156141,
168269,
168273,
168274,
175013,
},
["가스 포자 깍지"] = {
156108,
},
["경련의 그림자"] = {
156112,
},
["Cosmetic - Red Beam"] = {
156117,
},
["속박의 오라"] = {
156118,
},
["오우거 영혼 소환"] = {
156121,
},
["Cosmetic - Blue Beam"] = {
156124,
},
["고기 갈고리"] = {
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
["잔인무도"] = {
156135,
156138,
179003,
179004,
416192,
1235088,
},
["식칼"] = {
156143,
156147,
},
["잠수 + 30% 증가"] = {
156145,
},
["야생 덩굴"] = {
156149,
},
["고기 다지개"] = {
156151,
},
["앙고로쉬의 힘"] = {
156154,
},
["[DND] Shadowy Ghost Visual - Custom Talador"] = {
156155,
},
["쪼개기"] = {
156157,
156172,
156264,
156293,
163573,
178532,
348145,
353519,
443921,
451378,
1233984,
},
["좌충우돌 쪼개기"] = {
156160,
156171,
156197,
156257,
},
["반응 강제"] = {
156161,
177138,
268484,
273393,
398826,
},
["카드가와 마라아드 대화"] = {
156166,
},
["Scenario Queue/Kill Credit: Speak to Khadgar"] = {
156169,
},
["오염된 검은바위"] = {
156177,
156179,
156186,
},
["Debug - Garrison - Create Object, Lumberjack, wood"] = {
156183,
},
["잔재 조종기 소환"] = {
156188,
},
["Cosmetic - Large Fire 6FX"] = {
156191,
},
["야수 돌진"] = {
156192,
},
["잔재 소환"] = {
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
["하얀송곳니 소환"] = {
156205,
},
["밤추적자 소환"] = {
156206,
},
["머무는 그림자"] = {
156210,
382524,
385960,
},
["룬 활성화"] = {
156219,
200471,
259788,
259800,
259801,
259802,
259838,
375375,
},
["Debug - Garrison - Create Townie, Lumberjack"] = {
156221,
},
["Damaged Tanked Cosmetic"] = {
156224,
},
["낙인"] = {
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
["비전 격노"] = {
160369,
160370,
163968,
178419,
},
["Prefight Cosmetic Boss Aura"] = {
156237,
},
["산성 격류"] = {
156240,
156297,
156309,
160465,
},
["Prefight Cosmetics - Stalker Periodic Aura - MRN"] = {
156255,
},
["화면 효과"] = {
156262,
210528,
325311,
367709,
369625,
},
["위상 및 지역 오라 갱신"] = {
156263,
399009,
},
["통 획득"] = {
156267,
156271,
156272,
156273,
156275,
156276,
},
["광석 시각 효과"] = {
156268,
},
["광물 충돌"] = {
156269,
347298,
347352,
347582,
347585,
347588,
347589,
347591,
},
["소총 사격"] = {
156270,
360804,
365425,
416162,
1228037,
1233855,
},
["질책"] = {
156274,
164684,
166385,
},
["질책받음"] = {
156281,
},
["용사 발사"] = {
156284,
},
["소탕"] = {
156286,
172096,
172136,
},
["Chest-Bump NPC"] = {
156298,
},
["파편 작렬"] = {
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
465089,
},
["육중한 강타"] = {
156305,
229611,
465905,
1331716,
},
["무쇠 광란"] = {
156307,
156308,
},
["용암 충격"] = {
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
["지지기 번개"] = {
160177,
1236115,
1236118,
1236122,
1241245,
},
["악마의 날개"] = {
156326,
},
["Skall Trigger"] = {
156331,
},
["차량 탑재"] = {
156336,
},
["엄마?"] = {
156339,
156342,
},
["혼란스러운 아기 공작새 허수아비"] = {
156343,
},
["그롬마르 잠수모"] = {
156344,
},
["그롬마르 잠수복"] = {
156347,
156353,
},
["화산 폭탄"] = {
156348,
156413,
},
["담즙 웅덩이"] = {
156351,
156352,
157537,
},
["Chat Bubble"] = {
156354,
382694,
382695,
},
["검은바위 파편"] = {
156357,
160996,
},
["파멸철로 정비소"] = {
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
["피의 회오리"] = {
156366,
},
["Thunderlord Outer Barrier Credit"] = {
156372,
},
["폭발성 파편"] = {
156388,
156390,
160453,
},
["Cosmetic - Chains (Base -> Breath) - Breaks On Combat"] = {
156376,
},
["연습: 강제 시전"] = {
156378,
},
["정수 이전"] = {
156381,
366744,
366749,
},
["신경 충격"] = {
156387,
},
["유리 장면 재생"] = {
156394,
},
["Test Cup Visual"] = {
156397,
},
["강철 내려치기"] = {
156398,
},
["보급실 폭발"] = {
156399,
},
["녹아내린 잿가루"] = {
156400,
229394,
403040,
403043,
},
["말살"] = {
156406,
175139,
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
400254,
445507,
},
["지뢰밭 발사기"] = {
156407,
},
["근접 폭발 지뢰 설치"] = {
156416,
},
["로봇 돌진"] = {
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
["어둠쐐기 맹독 추적자 소환"] = {
156435,
156911,
},
["돌진으로 멍해짐"] = {
156437,
},
["파괴 무작위"] = {
156440,
},
["파괴 플레이어"] = {
156441,
},
["파괴 낙하"] = {
156442,
},
["어둠쐐기 맹독 소환"] = {
156443,
},
["어둠쐐기 맹독 거미줄"] = {
156447,
},
["해골이빨 밧줄"] = {
156456,
156459,
156462,
156463,
},
["거대한 파괴"] = {
156479,
},
["열광의 환영"] = {
156461,
},
["파괴의 공명"] = {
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
["고어핀드 감옥"] = {
156468,
},
["지옥불 마력"] = {
156470,
},
["불가사의한 피조물 소환"] = {
164318,
},
["살육자"] = {
156472,
156619,
175315,
175321,
},
["충격 시작"] = {
156473,
156474,
},
["자력 속성"] = {
156482,
156483,
},
["시한 공성 폭탄"] = {
156489,
159480,
159481,
159482,
162286,
174816,
},
["해골이빨 창 소환"] = {
156490,
},
["Create Reset Area Triggers"] = {
156492,
},
["해골이빨 창"] = {
156495,
},
["벼락창"] = {
156498,
156501,
156505,
156509,
156733,
168391,
168466,
311249,
356703,
},
["중력 공허"] = {
156499,
156502,
},
["Cosmetic Spear"] = {
156504,
},
["스멀거리는 시야"] = {
156512,
},
["환영 생성 해제"] = {
156514,
},
["악마의 정수"] = {
156519,
159803,
221431,
221434,
229293,
},
["Animate Obliterator"] = {
156525,
},
["일반 트리거 보내기 7"] = {
156526,
},
["Animate Obliterator 2"] = {
156528,
},
["불길 조종"] = {
156532,
},
["불길 성장"] = {
156533,
},
["Boss Emote To Player"] = {
156536,
156557,
156558,
},
["행동 불능"] = {
156538,
},
["검은 별"] = {
184540,
1225405,
1225473,
1226659,
1226660,
1248134,
1248137,
},
["창백한 오크 거한에서 내리기"] = {
156541,
},
["마비시키는 메어꽂기"] = {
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
["움직이는 열차"] = {
156553,
176312,
176823,
},
["연금술사의 가마솥"] = {
156586,
167622,
},
["연금술 촉매"] = {
168042,
},
["책 불태움"] = {
156594,
},
["책 태우기"] = {
156595,
160016,
},
["Debug - Garrison - Create Townie, Laborer"] = {
156597,
},
["Dummy Aura"] = {
156603,
156897,
157433,
254798,
271315,
284239,
284240,
310971,
392404,
414940,
},
["드레노어 연금술사"] = {
156608,
},
["적 소환"] = {
156615,
207796,
207823,
207829,
253669,
255336,
262608,
298766,
301790,
},
["새끼거미 짓밟기"] = {
156622,
},
["죽음그물 거미 오라"] = {
156623,
},
["화염 대포"] = {
156642,
229352,
},
["속사 대상 시각효과"] = {
156649,
},
["어둠쐐기 맹독 물기"] = {
156658,
},
["거미 해독제"] = {
156664,
},
["강철 사격"] = {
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
["검은무쇠 철갑"] = {
156667,
},
["헬가 소환"] = {
156668,
},
["그룰크 소환"] = {
156670,
156697,
156700,
156703,
156865,
},
["6675"] = {
156675,
},
["원소 화살"] = {
156677,
},
["정조준 사격 피의 폭발"] = {
156679,
},
["방화 장치"] = {
156681,
156683,
156685,
156688,
},
["멈출 수 없는 불꽃"] = {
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
["폭발탄"] = {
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
["아기 라일라크"] = {
156715,
},
["보주 시선 고정"] = {
156716,
156721,
},
["죽음의 독"] = {
341539,
},
["괴저 폭발"] = {
313261,
323038,
343169,
},
["마력 깃든 무기 소환"] = {
156725,
161409,
163644,
174217,
},
["Ping Spear Stalker"] = {
156732,
},
["사슬로 묶기 - 아기 라일라크"] = {
156735,
},
["\"Mole Machine, Go Home!\""] = {
156736,
},
["경계 이탈 -> 서리불꽃 마루 (호드)"] = {
156737,
},
["경계 이탈 -> 어둠달 골짜기 (얼라이언스)"] = {
156740,
},
["타오르는 깃털"] = {
156742,
159382,
1253362,
1253527,
1253528,
},
["관통상"] = {
156743,
175020,
282772,
283073,
469391,
469393,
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
["벼락 주먹"] = {
326562,
338638,
338966,
},
["실험실 폭발"] = {
156760,
},
["강철 호드 신병 소환"] = {
156761,
},
["뒤틀린 갑옷"] = {
156766,
},
["레이저 방어"] = {
156771,
156786,
176565,
},
["서리불꽃 마루로 순간이동"] = {
156773,
},
["저주받은 땅, 어둠의 문으로 순간이동"] = {
156774,
347354,
},
["영혼의 조각 회수"] = {
156781,
362424,
},
["Debug - Garrison - Remove Need, LumberJack - Store Log - Self"] = {
156782,
},
["포들링 모험 우두머리"] = {
156783,
},
["Garrison - Human Male - Carrying Lumber"] = {
156784,
},
["흐려짐"] = {
156785,
160131,
267050,
353846,
382799,
412223,
1254758,
1254824,
},
["고위 영혼사제 듀렘 시각효과"] = {
156787,
},
["회전 표창의 회오리"] = {
156793,
1252843,
1281396,
1281411,
1281786,
},
["강철 호드 전차 소환"] = {
156795,
},
["Uncorrupted Spirit Visual"] = {
156797,
156798,
},
["사정거리 내"] = {
156805,
197985,
205698,
235174,
243750,
},
["Cancel Summon Thrall, Drek'thar, Durotan"] = {
156820,
},
["잿가루 분화구"] = {
156826,
156827,
},
["Debug - Garrison - Create Townie, Jewelcrafter"] = {
156828,
},
["수중"] = {
156830,
},
["드레노어 장비와 레벨 수치 조정 오라"] = {
156832,
},
["검은바위 가시"] = {
156834,
},
["타락 광선"] = {
156835,
159437,
229665,
362507,
},
["Disenchant Visual - Indefinite"] = {
156837,
},
["Debug - Garrison - Push Need - 1-Shot, Laborer - Store Stone - Self"] = {
156847,
},
["Debug - Garrison - Remove Need, Laborer - Store Stone - Self"] = {
156848,
},
["음파 사슬"] = {
156849,
},
["Garrison - Human Male - Carrying Stone"] = {
156850,
},
["악마의 마법진 시각효과"] = {
156860,
},
["돌 벽"] = {
156864,
156931,
156940,
156946,
156969,
156970,
157008,
157010,
157011,
157012,
161146,
},
["비명지르는 텔모르 시민 소환"] = {
156869,
},
["Apply Aura"] = {
156870,
156871,
156976,
},
["레스탈란과 경비병 소환"] = {
156875,
},
["스크립트 효과"] = {
156876,
363876,
},
["검은바위 포화"] = {
156877,
156878,
156879,
159289,
173459,
173461,
},
["코르키 소환"] = {
156884,
},
["전차 으깨짐"] = {
156889,
},
["Aural Conjuration"] = {
156894,
},
["레스탈란 소환"] = {
156900,
},
["압력 과부하"] = {
156902,
},
["울림의 불꽃"] = {
156904,
},
["Ride Out: Summon Suit Actor Outro"] = {
156905,
},
["울림 애완동물 생성"] = {
156906,
},
["Summon Guard 1"] = {
156907,
},
["Summon Guard 2"] = {
156908,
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
["압력 조절 장치"] = {
156918,
},
["악마 변신"] = {
215747,
216458,
216508,
216815,
216880,
216945,
216947,
217034,
217068,
217081,
},
["잿가루 분출"] = {
157029,
},
["헬가 입구 타이머"] = {
156942,
},
["Create Shipment Test"] = {
156944,
},
["거대 잿가루 분출"] = {
157032,
},
["거대한 헬가 탈것"] = {
156949,
156950,
},
["Garrison - LumberJack - Drop Lumber"] = {
156951,
},
["헬가, 오크 거한 즉시 처치"] = {
156952,
},
["Garrison - Create LumberPile"] = {
156953,
},
["복제 지뢰"] = {
156957,
},
["경화 지뢰"] = {
156958,
},
["변위 지뢰"] = {
156959,
},
["기본 지뢰"] = {
156961,
},
["혼돈의 손길"] = {
156967,
156968,
169028,
174754,
},
["복제 Visual"] = {
156977,
},
["Send General Trigger 333"] = {
156978,
156979,
},
["분열하는 대지의 룬"] = {
156980,
161807,
},
["경화 Visual"] = {
156982,
},
["변위 Visual"] = {
156983,
},
["초강력파멸포 폭발"] = {
156985,
},
["투랄리온의 응징"] = {
156987,
},
["우서의 통찰"] = {
156988,
},
["리아드린의 정의"] = {
156989,
},
["마라아드의 진실"] = {
156990,
},
["내장포식자 소환"] = {
156993,
},
["석쇠 복원"] = {
156995,
},
["잿가루 폭탄 부착"] = {
157000,
},
["혼돈의 파동"] = {
157001,
157002,
177288,
177289,
217954,
248650,
},
["지옥굴"] = {
157003,
},
["거대한 일격"] = {
157005,
173582,
173942,
173943,
173944,
292903,
320734,
326316,
347091,
},
["Thunderlord Barricade Destroyed - Inner"] = {
157009,
},
["가죽관통 화살"] = {
157013,
},
["태양의 격노"] = {
204842,
235953,
235954,
235955,
1236972,
},
["신성한 광선"] = {
157030,
158565,
185133,
313569,
},
["Ride Out: The Suit's Rockets"] = {
157033,
},
["나루의 회복력"] = {
157035,
},
["나루의 신속함"] = {
157038,
},
["악마의 도약"] = {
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
["빛의 보살핌"] = {
157047,
157128,
461578,
},
["요동치는 강타"] = {
157054,
157055,
162355,
230482,
},
["휘감는 대지의 룬"] = {
157056,
157061,
157212,
},
["휘감는 대지"] = {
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
["야만적 복수 수락"] = {
157130,
},
["최근에 빛이 보살핌"] = {
157131,
},
["갑판에 뛰어오름"] = {
157137,
157198,
},
["으스러진 척추뼈"] = {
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
["힘줄 절단"] = {
157165,
157167,
375430,
},
["특정 직업 저항"] = {
157175,
},
["공허의 손아귀"] = {
1250054,
},
["Garrison - Farm - Fear Varmints"] = {
157185,
},
["Burn Them Down Accepted"] = {
157195,
},
["쓰러진 영웅 애도하기"] = {
157201,
},
["Debug - Garrison - Suppress Advert - Dogs Chase Me"] = {
157205,
},
["대머리수리 소환"] = {
157213,
160824,
270713,
270714,
},
["경쟁 본능"] = {
157224,
157658,
},
["공허의 너울"] = {
430748,
445262,
1264148,
1271770,
},
["랑가리 아레페온 소환"] = {
157236,
},
["Thunderlord Barricade Destroyed - Middle"] = {
157237,
},
["Thunderlord Barricade Destroyed - Outer"] = {
157238,
},
["반향"] = {
157246,
157247,
157248,
157250,
157257,
157410,
157567,
165554,
170372,
335598,
},
["복제기"] = {
157249,
},
["잊혀진 자의 격노"] = {
157251,
},
["모루의 노래"] = {
173709,
176458,
},
["추적당함"] = {
157256,
251840,
303524,
303526,
1293477,
1305863,
1306257,
1306274,
},
["흥분 상태"] = {
157259,
},
["Aura Purple Short"] = {
157262,
},
["위상 제어기"] = {
157263,
1299471,
},
["불안정한 변형물"] = {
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
["먹이 잡아먹기"] = {
157285,
},
["Cosmetic - Evil Teleport Visual Only (Spawn)"] = {
157315,
},
["파장의 회오리"] = {
157320,
157325,
164227,
},
["랄린의 축복"] = {
157321,
},
["파장의 회오리: 경화"] = {
157323,
164253,
},
["랄린 소환"] = {
157324,
157456,
},
["Break the Seals - Abandon"] = {
157329,
},
["부정한 영혼"] = {
157330,
},
["공허"] = {
170969,
223113,
244624,
250611,
255954,
256112,
256482,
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
["파장의 회오리: 복제"] = {
164254,
},
["공포 작렬"] = {
157360,
},
["구르기 속도 조정"] = {
157361,
},
["불꽃의 길"] = {
157364,
393537,
393539,
393546,
393548,
393567,
},
["폭풍격노"] = {
1239375,
},
["쿠랏"] = {
157385,
},
["정찰병의 신호"] = {
157386,
158374,
},
["사냥꾼의 신호"] = {
157387,
158375,
},
["학살자의 신호"] = {
157388,
158377,
},
["부대장의 신호"] = {
157390,
158378,
},
["Stun (Permanent)"] = {
157416,
},
["Launch NPC Pet Battle"] = {
157417,
},
["맹독그늘의 머리"] = {
157418,
},
["Ping Back"] = {
157423,
},
["용암 거미 짓밟기"] = {
157429,
},
["용암거미 짓밟기"] = {
157430,
},
["Cosmetic Phase 3132"] = {
157463,
},
["운명"] = {
223443,
223522,
223576,
223828,
224302,
224304,
224616,
224624,
224660,
224763,
225044,
225050,
225340,
225343,
225344,
225368,
225372,
227181,
227220,
},
["피망치 어둠땅"] = {
157509,
157511,
},
["신성 시전"] = {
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
["처치 점수/오라"] = {
157524,
164814,
},
["공허의 보호막 토템"] = {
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
["측정기 광선"] = {
157545,
232159,
286700,
310985,
311299,
},
["보초병 효과 소환"] = {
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
},
["Summon Gazlowe Actor"] = {
157550,
},
["대지로 귀환"] = {
157554,
157555,
},
["평안"] = {
157558,
285272,
},
["중독됨"] = {
157564,
},
["티커의 자이로콥터 소환"] = {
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
["여는 중"] = {
157583,
227923,
233629,
239438,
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
272297,
276302,
299096,
307211,
310976,
364162,
364185,
365236,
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
397117,
1242537,
1242542,
1246040,
},
["Test armor Buff"] = {
157587,
},
["NLC Script Test"] = {
157591,
},
["파문의 강타"] = {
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
["천공기 고정 장치 A 열기"] = {
157600,
},
["천공기 고정 장치 B 닫기"] = {
157602,
},
["감지됨!"] = {
157623,
232158,
1243857,
},
["툴라니와 메라 소환"] = {
157626,
},
["공허 광선"] = {
157628,
157638,
190047,
245175,
250591,
287229,
302633,
311363,
431633,
443925,
466602,
468720,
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
1249003,
1266026,
1277826,
1299686,
},
["Ping Void Claw"] = {
157635,
},
["불꽃의 마술사"] = {
157642,
157644,
228086,
},
["현실 분쇄"] = {
157649,
157650,
327147,
},
["The Search for...: Slaves - On Gossip"] = {
157690,
},
["노예 정보"] = {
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
},
["툴라니와 나문 소환"] = {
157746,
},
["Debug - Garrison - Restore Needs"] = {
157806,
},
["Replication Power Up Visual"] = {
157820,
},
["스냅 소환"] = {
157827,
},
["파리거북"] = {
157829,
},
["현상 수배: 파괴자 명치난타"] = {
157833,
157835,
},
["현상 수배: 그론도의 전리품"] = {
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
["시험 포격"] = {
157854,
},
["공허 방출"] = {
157855,
171901,
254744,
310003,
310004,
310011,
310012,
310015,
467998,
1228248,
1228250,
1252102,
1252104,
1252105,
1252107,
1264806,
1278148,
},
["공허의 조각 소환"] = {
157866,
466074,
},
["오윈 대기"] = {
157869,
},
["Burned Cancel"] = {
157871,
},
["Debug - Garrison - Create Object, Seat - Inn"] = {
157873,
},
["저승의 공포"] = {
159532,
},
["Fly - !INTERNAL!"] = {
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
["강철 호드 단지 마시기"] = {
157885,
},
["최종 포격"] = {
157886,
},
["목이 지옥 사슬로 묶임"] = {
157887,
},
["쥐 공격 소환"] = {
157888,
},
["눈더미 잠복 모드"] = {
157889,
},
["오른손이 지옥 사슬로 묶임"] = {
157890,
},
["왼손이 지옥 사슬로 묶임"] = {
157891,
},
["오른발이 지옥 사슬로 묶임"] = {
157892,
},
["왼발이 지옥 사슬로 묶임"] = {
157893,
},
["렉사르의 새"] = {
157911,
},
["추종자: 어둠사냥꾼 라라"] = {
157914,
},
["퇴치하는 중"] = {
157915,
1288189,
},
["Summon Owynn Graddock (Seeking The Truth)"] = {
157930,
},
["타락한 절단기"] = {
232162,
},
["오윈"] = {
157935,
},
["Cosmetic - Smoke / Spark"] = {
157937,
},
["부메랑 도끼"] = {
157949,
174744,
174757,
},
["피에 젖은 심장추적자"] = {
157950,
158008,
158009,
158010,
},
["사나운 기질"] = {
157951,
},
["오그론은 가라"] = {
157954,
},
["티살리 소환"] = {
157955,
170311,
238701,
239120,
239203,
},
["아렌 소환"] = {
157956,
171509,
},
["Maker's Mark: Credit Check"] = {
157958,
},
["Kill Credit 001"] = {
157963,
},
["복제의 힘"] = {
157964,
},
["Cosmetic - Druid Morph Impact"] = {
157966,
},
["일어서서 고기 먹기"] = {
157989,
},
["일어서서 뼈 씹기"] = {
157990,
},
["고렌 파기"] = {
157991,
},
["고렌 바위 먹기"] = {
157992,
},
["Earthquake Impact With Sound (Players Only)"] = {
157994,
},
["Debug - Garrison - Push Advert - NPC Banter (Self)"] = {
157996,
},
["영혼분쇄자"] = {
157999,
176601,
},
["Soulgrinder Death Beam"] = {
158000,
},
["손상된 전차"] = {
158002,
},
["새끼 라일라크 소환"] = {
158003,
},
["지네 눈더미 잠복"] = {
158004,
159282,
},
["검은무쇠 지뢰 설치"] = {
158005,
},
["변위의 힘"] = {
158013,
},
["뒷발 돌진"] = {
158014,
158020,
302972,
314852,
330394,
},
["과격한 기질"] = {
158016,
},
["포악한 기질"] = {
158017,
},
["Marked for Death Clear"] = {
158021,
},
["찰싹 때리기"] = {
158024,
310330,
448341,
},
["약화의 포효"] = {
158026,
158057,
357233,
},
["오라"] = {
158030,
159095,
164341,
164488,
165942,
167079,
180047,
257568,
1231439,
},
["안전 착지"] = {
158032,
},
["Stone Cosmetic"] = {
158041,
167302,
167537,
168337,
},
["거대한 응어리 수집"] = {
158042,
},
["땅에 내려서는 오크"] = {
158043,
},
["차 올리기"] = {
158045,
158046,
},
["전체 무효화"] = {
158047,
160208,
},
["주둔지 - 대상과 잡담"] = {
158048,
},
["탈부크의 선물"] = {
158050,
158056,
158058,
158059,
},
["아킨둔 순간이동기"] = {
158055,
164001,
},
["자발적인 희생"] = {
158060,
1250957,
},
["Summon Rylak Taxi/Scene"] = {
158062,
},
["가즈로 수호자 소환"] = {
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
["결정화된 피"] = {
158080,
},
["_JKL GlobalScriptFunctionsTest"] = {
158081,
},
["전투 단련"] = {
158082,
306272,
385088,
469701,
},
["꿰뚫는 돌격"] = {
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
["휘도는 회전 표창"] = {
158086,
158088,
},
["시체 위상"] = {
158092,
},
["방해의 외침"] = {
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
["전기 회전 표창"] = {
158099,
158100,
158105,
158107,
},
["소용돌이 회전베기"] = {
158101,
1271744,
},
["전기가 흐르는 구름"] = {
158115,
158116,
},
["지옥파괴자 사슬"] = {
158109,
158121,
158122,
158123,
159000,
},
["로켓 분리"] = {
158113,
},
["올가미 회전 표창"] = {
158114,
158117,
158118,
},
["파쇄의 소용돌이"] = {
158128,
},
["바위 간헐천의 룬"] = {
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
["회전 표창"] = {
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
},
["Chain - Infant Rylak"] = {
158145,
},
["강철 호드 엔진 통제 스패너"] = {
158147,
},
["회전 표창 부채"] = {
158149,
},
["들이받는 휘둘러치기"] = {
158150,
162672,
329563,
},
["Kill Credit - Shadowmoon Valley 6.0 - Darktide Roost - Free Rylak (JP3)"] = {
158152,
},
["만화경"] = {
158160,
158161,
158163,
158167,
158178,
158179,
158180,
158181,
158182,
160038,
},
["Gazlowe Throws Fuel to Thaelin"] = {
158164,
},
["고막 파열"] = {
158166,
},
["Debug - Garrison - Suppress Advert - Banter (self)"] = {
158174,
},
["보급품 떨어뜨리기"] = {
387873,
},
["무자비한 격돌"] = {
158193,
174478,
200424,
200425,
1298900,
1298901,
},
["토템 놓는 중"] = {
254328,
410781,
},
["보급품 상자 운반"] = {
158196,
},
["어미 부르기"] = {
158197,
184038,
194861,
255209,
257554,
},
["의식 완료"] = {
173002,
213417,
235035,
298723,
332827,
},
["보복성 기질"] = {
158203,
},
["서리늑대 보급품"] = {
158211,
},
["바위산의 부름"] = {
158215,
158217,
},
["늑대와 전사의 길"] = {
158228,
},
["늑대와 전사의 길 - 마무리"] = {
158229,
},
["집속탄"] = {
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
["집속탄 투척"] = {
158244,
158265,
166077,
166078,
172572,
},
["다혈질"] = {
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
["주둔지 - 경비병 - 준비 자세 상태"] = {
158248,
},
["Scene: Rocket Chicken Carries Cog"] = {
158249,
},
["Debug - Garrison - Face Your Opposite Direction, object Target"] = {
158250,
},
["장비 확인"] = {
158251,
},
["방어구 착용"] = {
158258,
},
["장비 착용"] = {
158264,
253231,
258649,
1288454,
},
["Ride Spell"] = {
158269,
},
["정령 먹어치우기"] = {
158276,
158288,
},
["RP Theater - Prop - House"] = {
158281,
},
["정화된 영혼"] = {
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
["위협적인 폭발"] = {
158302,
},
["야수살육자 타기 역순 시전"] = {
158303,
},
["모성 본능"] = {
158304,
184039,
214464,
},
["RP Theater - Chimney Smoke"] = {
158306,
},
["부근 엘레크 신호"] = {
158308,
},
["RP Theater - Prop - Bush"] = {
158310,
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
["어둠의 사냥"] = {
158315,
201595,
},
["Scene: Mole Machine Ride"] = {
158317,
},
["어둠의 사냥: 처형"] = {
158321,
},
["냉엄한 징벌"] = {
158324,
},
["오윈 그라독 소환"] = {
158325,
158925,
},
["공격자 출현"] = {
158326,
158327,
180521,
180522,
},
["올라나 스트롱브라우 소환"] = {
158328,
158926,
},
["수집한 목재"] = {
158329,
},
["현기증 수류탄"] = {
158330,
158470,
158471,
},
["전류 충격"] = {
298671,
},
["튀는 산탄"] = {
158339,
},
["광기 어린 영혼"] = {
158344,
},
["보호막 소멸"] = {
158345,
},
["공세 이벤트 001 소환"] = {
158346,
},
["Lumberjack Test Phase Terrain Aura"] = {
158347,
},
["Wave Event Interaction Aura"] = {
158348,
},
["가시투성이 뿔"] = {
158349,
},
["덩굴 이끼 2"] = {
158351,
},
["강철 폭발물"] = {
158353,
163494,
163496,
163497,
170514,
},
["공세 이벤트 소환 - 라일라크 기수 보스"] = {
158354,
},
["용암 투척기 장착"] = {
158363,
},
["사신 소환"] = {
158368,
},
["가스 구름"] = {
158369,
238445,
241804,
},
["천둥군주 사냥용 뿔피리"] = {
158370,
},
["찰나의 왜곡"] = {
158372,
250240,
252456,
395980,
},
["찰나의 무효화"] = {
158379,
},
["Temporal Distortion"] = {
158382,
},
["고동치는 전지 소환 해제"] = {
158383,
158384,
},
["구속하는 강철"] = {
158388,
158393,
},
["구속하는 강철 소환"] = {
158389,
158391,
},
["구속하는 강철 즉사"] = {
158390,
},
["구속하는 강철 시각 효과"] = {
158394,
158399,
158400,
},
["Shadow Gate Teleport"] = {
158396,
},
["주둔지 - 경비병 - 준비 자세 상태 - 활"] = {
158401,
},
["Shadow Gate Closed"] = {
158403,
},
["Client Scene Teleport"] = {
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
["가스 구름 소환 해제"] = {
158428,
},
["Risen Spirit Despawn"] = {
158430,
},
["눈부신 섬광"] = {
158431,
167954,
},
["Temporal Distortion 2"] = {
158432,
},
["태양 지역"] = {
158438,
158439,
158440,
160281,
160935,
163330,
},
["수정 작렬"] = {
158443,
243690,
},
["Attack Unit"] = {
158446,
},
["무리의 마지막 저항"] = {
158456,
},
["압도적인 절망"] = {
158458,
158460,
},
["Void Horror Cosmetic"] = {
158462,
},
["천둥군주 라일라크 소환"] = {
158463,
},
["Summon Rylak Wave 002"] = {
158466,
},
["Summon Rylak Wave 003"] = {
158469,
},
["일시적인 실명"] = {
158472,
},
["배우 대화"] = {
158473,
162803,
169873,
},
["추적 오라"] = {
158475,
159130,
161421,
213409,
299179,
300096,
311285,
414784,
},
["추적 오라 제거"] = {
158479,
161424,
},
["소형 폭풍바람"] = {
158480,
158492,
174770,
},
["Orlana Event Complete"] = {
158482,
},
["고블린 뜨거운 감자"] = {
158494,
},
["소용돌이치는 회오리"] = {
158485,
},
["자세 잡는 중!"] = {
158487,
},
["고블린 감자 빗나감"] = {
158489,
158510,
},
["고블린 육체미 선수"] = {
158491,
},
["좌충우돌 으깨기"] = {
158493,
158499,
158813,
},
["칠흑의 강타"] = {
158505,
158585,
158593,
},
["쐐기벌레"] = {
158511,
158545,
},
["Play Client-Side Scene: Flight to Wor'gol"] = {
158513,
},
["혼령 소실"] = {
158514,
1284151,
},
["암흑의 의식"] = {
158516,
158517,
158518,
158524,
164683,
182316,
253240,
269067,
269076,
269078,
269079,
269081,
308579,
309511,
309537,
309582,
1269285,
},
["이중 베기"] = {
158521,
164218,
167198,
},
["수직 나무 베기"] = {
158523,
},
["깜짝 북극곰"] = {
158525,
158527,
158529,
158604,
},
["독성 도약"] = {
158528,
158532,
},
["The Totems that Bind - Gossip"] = {
158536,
},
["The Totems that Bind - Accept"] = {
158538,
},
["정신지배 조종기 (시각 효과)"] = {
158539,
},
["북극의 먹거리"] = {
158541,
},
["주둔지 - 공격 - 지도력 (지원군) 바 - 호드"] = {
158543,
},
["Ping Dranei"] = {
158544,
},
["파괴의 충격파"] = {
158547,
},
["암흑의 둘러쌈"] = {
158550,
},
["Scene: Rocket Chicken Ride Out"] = {
158554,
},
["가죽 물놀이 공 버전 2"] = {
158555,
},
["가죽 물놀이 공 버전 3"] = {
158562,
},
["안면 발차기"] = {
158563,
306399,
433539,
1270770,
},
["주둔지 나무꾼 시험 - 나무 운반"] = {
158568,
},
["장식: 비전 흡수"] = {
158569,
},
["주둔지 - 공격 - 적 격퇴 - 상태 바 제거"] = {
158577,
},
["용암 정령 구속"] = {
158586,
},
["비전 번개 화살"] = {
158592,
},
["통솔자의 포격 시간 오라"] = {
158598,
},
["포탑 설치"] = {
158599,
159585,
},
["통솔자의 포격"] = {
158602,
},
["혼돈의 징표"] = {
164161,
},
["시험용 - 래리의 암시"] = {
158613,
},
["사슬 잡기"] = {
158615,
158616,
158618,
170574,
},
["휴식 종료"] = {
158622,
},
["Void Horror Cosmetic Summon"] = {
158627,
},
["시험용 주둔지 - 공격 (관통 애니메이션)"] = {
158629,
},
["Timber! [DNT]"] = {
158630,
},
["All is Revealed: Replay Scene"] = {
158633,
},
["혼돈의 보주"] = {
158639,
160447,
178415,
185028,
195050,
195052,
1263940,
1263943,
1263950,
1263953,
1264232,
},
["통솔자의 포탑 파괴 시각 효과"] = {
158640,
},
["황색 태양"] = {
158642,
},
["Scene: Mole Machine Ride Out"] = {
158645,
},
["적재용 사슬 올라타기"] = {
158646,
},
["불길 방출"] = {
271078,
277587,
277594,
277598,
},
["구속된 정령"] = {
158654,
},
["산성 팽창"] = {
158655,
},
["준비되지 않음"] = {
158656,
},
["던져진 무기"] = {
158661,
},
["디버그 - 주둔지 - 광고 삽입 테스트"] = {
158663,
},
["부대장의 창"] = {
158667,
},
["Void Slave Cosmetic"] = {
158668,
},
["Summon Rat Guardian"] = {
158670,
},
["기생 불가사리"] = {
158671,
},
["공격자 생성"] = {
158672,
158673,
},
["Summon Rat Guardian 02"] = {
158674,
},
["다중 주문 - 쥐 수호자"] = {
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
["늑대 수호자 소환"] = {
158687,
},
["다중 주문 - 늑대 수호병"] = {
158688,
},
["어둠 지역"] = {
158704,
158848,
158852,
183162,
190818,
},
["피냄새"] = {
158712,
158713,
188504,
374030,
},
["Summon Spirit 001"] = {
158715,
},
["드레노어 마법부여사"] = {
158717,
},
["암흑 조각상 소환"] = {
158719,
158728,
158853,
158854,
},
["횃불 던지기 (수류탄)"] = {
158720,
},
["함선 위상 종료"] = {
158724,
},
["나룻배 안"] = {
158726,
},
["무쌍호 파괴"] = {
158730,
178845,
178853,
},
["타락한 피의 오라"] = {
158731,
},
["다가오는 시간의 흐름"] = {
158736,
},
["드레노어 대장장이"] = {
158738,
},
["드레노어 기계공학자"] = {
158740,
},
["드레노어 응급치료사"] = {
158742,
},
["드레노어 낚시"] = {
158744,
271664,
271665,
},
["드레노어 약초채집가"] = {
158746,
},
["드레노어 주문각인사"] = {
158749,
},
["드레노어 보석세공인"] = {
158751,
},
["드레노어 가죽세공인"] = {
158753,
},
["드레노어 채광"] = {
158755,
265848,
},
["드레노어 무두장이"] = {
158757,
},
["드레노어 재봉술사"] = {
158759,
},
["드레노어 고고학"] = {
158763,
},
["드레노어 요리"] = {
158766,
264642,
264643,
},
["얼어붙은 보물 시작"] = {
158767,
},
["Velen Cancels Grip of Death"] = {
158787,
},
["추종자: 대마법사 바르고스의 환영"] = {
158791,
},
["굴단의 선물"] = {
158799,
},
["도륙된 영혼"] = {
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
["퀴아나 소환"] = {
158818,
},
["Ice Fury Death Visual"] = {
158820,
},
["Ice Block Shatters Visual"] = {
158822,
},
["빛나는 귀환석"] = {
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
["내면의 어둠"] = {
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
["신성한 족쇄"] = {
158838,
422244,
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
["오윈 시각 효과/일시 정지 오라"] = {
158858,
},
["전선으로"] = {
158869,
158870,
},
["Utility Belt Visual Male"] = {
158875,
},
["석쇠 파괴"] = {
158888,
},
["니샤 소환"] = {
158921,
258266,
309503,
},
["Force Demon Creator to Ride Haratha"] = {
158922,
},
["만두일 소환"] = {
158930,
},
["엘란드라 소환"] = {
158932,
},
["수정 소환"] = {
158933,
165618,
409110,
},
["시간 병치"] = {
158935,
176849,
},
["캘리나라 소환"] = {
158937,
},
["Orlana Casting Visual"] = {
158941,
},
["Borgal's Totem Active Visual"] = {
158944,
},
["업적 수여"] = {
158945,
},
["강화 효과 제거!"] = {
158946,
},
["엔트로피"] = {
158947,
165103,
},
["벌컥전차의 벌컥벌컥 마시기 도전"] = {
158948,
},
["주둔지 - 이벤트 - 공격 - 횃불 - 건물 화재"] = {
158949,
},
["심연의 눈물"] = {
158952,
158978,
},
["Queue for Greenstone Village"] = {
158957,
},
["Queue for Unga Ingoo"] = {
158958,
},
["Queue for Crypt of Forgotten Kings"] = {
158959,
},
["Queue for Arena of Annihilation"] = {
158960,
},
["Queue for Brewing Storm"] = {
158961,
},
["Queue for Assault on Zan'vess"] = {
158962,
},
["Queue for Brewmoon Festival"] = {
158963,
},
["Queue for Theramore's Fall"] = {
158964,
},
["Queue for Dagger in the Dark"] = {
158965,
},
["Queue for Battle on the High Seas"] = {
158966,
},
["Queue for Lion's Landing"] = {
158967,
},
["Queue for Domination Point"] = {
158968,
},
["Queue for A Little Patience"] = {
158969,
},
["Queue for Blood in the Snow"] = {
158970,
},
["Queue for Dark Heart of Pandaria"] = {
158971,
},
["Queue for Secrets of Ragefire"] = {
158972,
},
["Summon Unmanned Iron Shredder 001"] = {
158975,
},
["Hover Ogre Mage w. Staff"] = {
158976,
},
["어둠지옥 폭발"] = {
158977,
183634,
189430,
},
["Box Art Pose"] = {
158979,
},
["보르갈 둠피스트 소환"] = {
158980,
},
["To Capture Gul'dan: Portal to Throm'var"] = {
158981,
},
["부식성 물어뜯기"] = {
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
["화염 기둥 밀쳐내기"] = {
158994,
},
["굴단의 전당 시각효과"] = {
158995,
164512,
},
["Summon Unmanned Iron Shredder 002"] = {
158996,
},
["구르기 돌진"] = {
158997,
158998,
167508,
167510,
176210,
328859,
328860,
},
["Kill Credit 002"] = {
159003,
},
["광폭한 돌격"] = {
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
["흑마법서: 노예"] = {
159021,
},
["분노베기"] = {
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
["브우자 대기"] = {
159042,
},
["Queue for Heroic Battle on the High Seas"] = {
159047,
},
["Queue for Heroic Dark Heart of Pandaria"] = {
159048,
},
["Queue for Heroic Secrets of Ragefire"] = {
159049,
},
["Queue for Heroic Blood in the Snow"] = {
159050,
},
["Queue for Heroic Brewing Storm"] = {
159051,
},
["Queue for Heroic Crypt of Forgotten Kings"] = {
159052,
},
["연장허리띠"] = {
159057,
},
["Utility Belt Visual Female"] = {
159058,
},
["Garrison - Event - Roll Random Event, Stage 2"] = {
159059,
},
["브우자"] = {
159060,
},
["Summon Shadow Hunter Bwu'ja (Seeking The Truth)"] = {
159067,
},
["Kargath Trigger"] = {
159070,
159073,
},
["주둔지 - 이벤트 - 무작위 이벤트 Worldstates 제거"] = {
159071,
},
["Cosmetic Corrutped Growth"] = {
159072,
},
["거미 소굴"] = {
159076,
159181,
},
["Garrison - Event - Attack - Place Bomb"] = {
159077,
},
["공허에 물듦"] = {
166166,
407430,
1264167,
1272410,
},
["적재용 사슬 시각 효과"] = {
159086,
},
["발화 폭탄"] = {
159090,
},
["박격포 폭탄"] = {
159092,
},
["네이팜탄 폭탄"] = {
159093,
},
["대지의 보호막 생성기"] = {
159096,
},
["Oglom the Arm: Steam from Forge"] = {
159099,
},
["환각"] = {
159102,
159109,
163592,
164694,
},
["공명하는 조각"] = {
159106,
159108,
},
["퀘스트 포기"] = {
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
1224559,
1224571,
1293188,
1293284,
},
["산성등딱지"] = {
159118,
},
["산성등딱지의 웅덩이"] = {
159119,
159121,
},
["Projected  Texture Test Bug - EP"] = {
159120,
},
["Summon Bwu'ja (The Shadow Gate)"] = {
159122,
},
["울음"] = {
159124,
370225,
397216,
397726,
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
["브우자 소환"] = {
159132,
159143,
243356,
243615,
251185,
},
["포격 작렬"] = {
188896,
188898,
},
["도끼 강타"] = {
159137,
301818,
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
["렉사르 도끼 강타"] = {
159152,
},
["Bloody Explosion (No Vertex Color)"] = {
159155,
},
["비전 소용돌이"] = {
159157,
159162,
160338,
161335,
162343,
167003,
167005,
172638,
172639,
221284,
225091,
225094,
225095,
1254342,
},
["위상 전환 안전 낙하"] = {
159160,
161359,
},
["피에 젖은 라일라크"] = {
159161,
},
["Mastery: Primal Tenacity"] = {
159164,
},
["획득"] = {
159165,
159166,
179185,
224108,
262767,
262820,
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
338268,
342833,
343139,
345071,
368334,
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
439016,
439017,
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
457914,
457919,
465774,
1218106,
1224360,
1224362,
1226375,
1226430,
1226433,
1226434,
1226435,
1226438,
1226481,
1226490,
1226495,
1231621,
1239068,
1240806,
1241211,
1243407,
1243414,
1243436,
1243440,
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
1253756,
1257321,
1258748,
1258766,
1258846,
1258936,
1259065,
1259092,
1260761,
1282123,
1286986,
1290975,
1302186,
},
["폭탄 해제"] = {
159168,
159174,
184033,
},
["저녁거리!"] = {
159170,
},
["Blood Bowl Scene"] = {
159176,
},
["Rooftop Hatchet Scene"] = {
159177,
},
["상처 악화"] = {
159178,
174125,
188400,
210666,
210670,
441829,
1271839,
},
["부상당한 라일라크 소환"] = {
159185,
},
["새끼 먹이주기"] = {
159186,
},
["Cosmetic - Quench Blade"] = {
159187,
},
["주둔지 - 이벤트 - 공격 - 공격 받고 있음 아이콘"] = {
159189,
},
["패치워크"] = {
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
},
["Garrison - Event - Attack - Bomb Exploded"] = {
159210,
},
["몬스터들의 소동"] = {
159213,
160135,
174838,
177815,
},
["태양 폭풍"] = {
159215,
159216,
159218,
159221,
},
["괴저 숨결"] = {
324787,
324788,
329332,
329333,
333493,
337073,
337074,
342152,
342163,
382720,
383107,
},
["잿가루 폭탄 투척 감정표현"] = {
159223,
},
["큰곰자리"] = {
159233,
},
["천둥군주의 징표"] = {
159243,
},
["으스러진 손의 징표"] = {
159239,
},
["뒤틀린 어둠의 차원문"] = {
159237,
},
["으스러진 출혈"] = {
159238,
},
["Test: Upgrade Player Garrison"] = {
159244,
},
["Mirror Image Spawn"] = {
159246,
159247,
},
["재생하는 버섯"] = {
159253,
177820,
},
["가나마의 가시나무"] = {
159254,
166322,
},
["지옥파쇄자의 룬"] = {
159255,
159279,
},
["카이로즈도르무의 뿔피리"] = {
159256,
159281,
},
["어둠의 문: 굴단의 자유"] = {
159260,
},
["Ping Kargath"] = {
159261,
170228,
},
["얼음날 회오리"] = {
159262,
},
["Cosmetic Water Toss"] = {
159264,
159267,
},
["북극의 강타"] = {
159266,
},
["깊은서리 타락"] = {
159276,
},
["Summon Rexxar Summon 002"] = {
159277,
},
["아리오크와 대화 점수"] = {
159278,
},
["살아있는 버섯"] = {
159280,
160022,
},
["녹이는 중"] = {
159284,
159346,
159349,
},
["녹이기"] = {
159285,
159347,
159348,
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
1221530,
1230573,
1231037,
1233506,
1233690,
},
["대지의 손아귀"] = {
159287,
236023,
354900,
354901,
354907,
},
["살아있는 포자"] = {
159291,
324824,
},
["재생하는 포자"] = {
159292,
},
["Mushroom Meter"] = {
159299,
},
["Fill Mushroom Meter"] = {
159300,
},
["짜내는 중"] = {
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
["한기 작렬"] = {
1287815,
},
["퀴아나/올린 점수"] = {
159324,
},
["발화 취소"] = {
159331,
},
["강철 의지"] = {
159336,
159337,
175429,
214105,
315933,
},
["비전 폭발"] = {
159344,
371609,
371615,
378316,
384252,
405363,
},
["불안정한 탄약 호출"] = {
159355,
},
["Dialog Trigger"] = {
159369,
},
["우르카그의 죽음"] = {
159371,
},
["생존의 싸움"] = {
159380,
},
["Rexxar Finale - Stop Rexxar Summon Aura"] = {
159383,
},
["강철 폭탄"] = {
168404,
168406,
},
["고급 전투 기술"] = {
159388,
},
["제어 기술"] = {
159389,
166313,
},
["강한 위력의 기술"] = {
159390,
166314,
436186,
436193,
436194,
},
["공허 발산"] = {
159398,
159399,
},
["마비시키는 메어꽂기 돌진"] = {
159402,
159406,
},
["아리오크 소환"] = {
159403,
161618,
},
["Ariok Summon Aura"] = {
159404,
},
["강제 연계: 기 폭발"] = {
159407,
},
["주물럭 맥주"] = {
159414,
},
["과일 바구니"] = {
159411,
},
["드레나이 바구니"] = {
159420,
},
["굴단의 수의"] = {
159435,
164322,
},
["Summon Bleeding Shaman"] = {
159440,
},
["제단 공격"] = {
159446,
},
["Bloody Ritualist Check"] = {
159447,
},
["시체 끌기"] = {
159451,
},
["드레노어 약초 자루 (임시)"] = {
159466,
},
["능력 타이밍"] = {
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
["부패한 심장 조각"] = {
159477,
159478,
},
["주술의 힘"] = {
159488,
193876,
},
["정신 진균"] = {
160136,
171862,
},
["Bridge Credit"] = {
159491,
},
["Summon Boss"] = {
159505,
},
["으스러진 손: 동굴을 향해 달림"] = {
159506,
},
["어둠달: 채석장을 향해 달림"] = {
159507,
},
["검은바위: 전차를 향해 달림"] = {
159508,
},
["그롬마쉬: 나룻배를 향해 달림"] = {
159509,
},
["굴러서 이동"] = {
159511,
},
["불덩이 작렬!"] = {
159517,
},
["Chain - Sedated Rylak"] = {
159530,
},
["유령 늑대 소환"] = {
159533,
310855,
310868,
},
["위론의 선물"] = {
159534,
232879,
},
["전장의 포효"] = {
159547,
},
["Cosmetic - SitGround and Eat Meat Breakable"] = {
159549,
},
["Cosmetic - Sit and Eat Meat Breakable Effect"] = {
159560,
},
["고블린 상인 소환"] = {
159563,
159564,
159565,
159566,
},
["렉사르의 부름"] = {
159574,
},
["하라사 소환"] = {
159577,
},
["하라사 소환 해제"] = {
178340,
},
["Summon Hungry Wolf 001"] = {
159600,
},
["나그란드 동물 우리"] = {
159604,
},
["Nagrand Corral - Remove"] = {
159605,
},
["두꺼비 체액"] = {
159619,
161544,
},
["추종자: 멀베릭"] = {
159622,
},
["끝없는 허기"] = {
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
["무리 사냥꾼"] = {
159639,
159641,
286001,
286007,
},
["투명 생물"] = {
159645,
},
["평화로 복귀"] = {
159654,
159737,
},
["브로토큘러스 음식 상자"] = {
159664,
},
["무장 죄수 장면"] = {
159668,
161978,
},
["전쟁노래의 징표"] = {
159682,
},
["서리늑대의 징표"] = {
159683,
},
["어둠달의 징표"] = {
159684,
},
["검은바위의 징표"] = {
159679,
159685,
},
["무장 죄수 점수"] = {
159699,
},
["화염 기둥 대상 선택기"] = {
159705,
159712,
},
["화염 기둥 활성화"] = {
159706,
},
["화염 기둥 소멸"] = {
159717,
},
["새끼 브로토큘러스가 풀려났습니다."] = {
159718,
161651,
},
["돌비늘"] = {
159733,
},
["Unsummon Ghost Wolf"] = {
159745,
},
["파편 연사"] = {
159769,
159775,
},
["척후병의 돌진"] = {
159770,
},
["바즈윅스 위상 오라"] = {
159771,
},
["Void Torrent Aura"] = {
159774,
},
["척후병의 속도"] = {
159780,
},
["강철 분노"] = {
159782,
},
["사자의 방패"] = {
159783,
},
["사자의 심장"] = {
159784,
},
["Summon Anima Rexxars Mount 001"] = {
159785,
},
["천둥 도끼"] = {
434603,
434609,
434610,
},
["생성 - 아샤의 영혼"] = {
159806,
},
["강철의 선봉대"] = {
159847,
159857,
},
["서리늑대 지원"] = {
159891,
159994,
},
["강철선봉대 일격"] = {
159922,
},
["Ability Timings Targeted"] = {
159933,
},
["Ring of Fire Scene"] = {
159942,
},
["아샤의 인도"] = {
159943,
},
["강철선봉대 방어 태세"] = {
159944,
},
["사슬 던지기"] = {
159947,
159948,
159995,
160061,
160062,
},
["강철선봉대 사격"] = {
159949,
168699,
},
["지축붕괴 발구르기"] = {
159958,
198073,
209895,
},
["강철선봉대 전쟁 깃발"] = {
159962,
},
["강철선봉대 운명"] = {
159963,
},
["강철선봉대 폭탄"] = {
159967,
},
["지옥의 불폭탄"] = {
168191,
170837,
},
["무기고/마법사 탑 선택"] = {
159975,
160028,
176503,
176587,
},
["무기고 전초기지"] = {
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
["마법사 탑 전초기치"] = {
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
["마그나론 투영"] = {
159989,
},
["Lightning Beam - The Great Rylak"] = {
159991,
},
["화염 고리 점수"] = {
159993,
},
["에드 파이퍼의 기지 급습 치유"] = {
159998,
},
["강철선봉대 횃불"] = {
160001,
},
["령 최종 택시 소환"] = {
160005,
},
["불로 낙인된 무기"] = {
160009,
},
["민첩한 반사신경"] = {
160011,
358874,
},
["Quest Bang for Talador Outpost Choice"] = {
160015,
},
["섬뜩한 이빨"] = {
160018,
},
["재생하는 버섯 소환"] = {
160021,
},
["Cosmetic - Tend to Pumpkin"] = {
160037,
},
["원시적인 민첩성"] = {
160044,
},
["돌갑옷"] = {
160048,
160049,
},
["긴급 소집"] = {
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
283662,
284524,
338387,
339625,
339626,
339637,
339646,
395266,
395268,
397251,
},
["Debug - Garrison - Push Need - Attack, Sneaky"] = {
160053,
},
["Debug - Garrison - Push Need - Attack, Approach Building"] = {
160054,
},
["강철선봉대 전투늑대"] = {
160055,
},
["적군 찾아내기"] = {
160056,
},
["늑대 이빨"] = {
160059,
},
["치명적인 독니"] = {
160060,
},
["단단한 껍질"] = {
160063,
},
["포자 화살"] = {
160064,
160254,
173241,
178696,
},
["지뢰 심기"] = {
160068,
},
["강철선봉대 지뢰"] = {
160071,
},
["파쇄의 창"] = {
160079,
},
["생명 감지"] = {
160081,
},
["추종자: 그론추적자 로카쉬"] = {
160086,
},
["파편 공격"] = {
160087,
160088,
160228,
},
["Flowers Picked"] = {
160091,
},
["분쇄 베기"] = {
160092,
161236,
161239,
161243,
161298,
161309,
162910,
166185,
168184,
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
["사정없는 일격"] = {
160102,
},
["오우거 조각상"] = {
160105,
168311,
},
["전투 엘레크"] = {
160106,
},
["Test - Debug Desaturation Bug - (LWB)"] = {
160108,
},
["여왕 껍질"] = {
160110,
},
["이글거리는 손길"] = {
160111,
},
["포악한 회전"] = {
160113,
160114,
160116,
160125,
},
["언덕 점령 점수"] = {
160115,
},
["Kargath Fight Scene"] = {
160117,
},
["투기장 관중석"] = {
160118,
},
["황량한 숨결"] = {
160119,
},
["Shadowmoon Garrison Teleport 001"] = {
160121,
},
["고기창자는 뼈가 필요해: 요리 냄비에 뼈 던져넣기"] = {
160122,
},
["Test Grow"] = {
160123,
},
["압축기 애니메이션 트리거"] = {
160127,
},
["기르기"] = {
160129,
},
["Timber! (JP3)"] = {
160130,
},
["얼라이언스 나무꾼 소환"] = {
160134,
167902,
167969,
168201,
170207,
170500,
},
["Cosmetic - Cower - Recast when out of Combat - MRN"] = {
160139,
},
["강철선봉대 깃발"] = {
160145,
},
["벌목기 시각 효과"] = {
160146,
},
["절단기 소환"] = {
160148,
165496,
165709,
165725,
165933,
165945,
178184,
287898,
470825,
},
["약해짐"] = {
160149,
},
["정전기 왜곡"] = {
160151,
160152,
},
["통제불능 로켓"] = {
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
["지진 토템"] = {
204036,
223964,
},
["수정 숨결"] = {
160164,
},
["무리 호출"] = {
160172,
160173,
},
["문 폭발"] = {
160174,
1257218,
1257219,
},
["투사체"] = {
166803,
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
["두 번째 폭발"] = {
160185,
},
["드워프 박격포 발사병 소환"] = {
160186,
},
["수동 덮어쓰기"] = {
160189,
},
["텔라아리 전차"] = {
160192,
},
["지맥 차원문"] = {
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
["광산 건설 이후"] = {
160202,
160270,
},
["Set Self to All Phases"] = {
160207,
},
["지맥 소용돌이"] = {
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
["랑가리 망꾼 소환"] = {
160217,
160220,
},
["맹독 베기"] = {
160219,
1303443,
},
["피투성이 일격"] = {
160222,
},
["피투성이 일격 트리거"] = {
160223,
},
["올바르 파괴전차 재사용 대기시간"] = {
160232,
},
["텔라아리 전차 재사용 대기시간"] = {
160238,
},
["텔라아리 공성 전차"] = {
160240,
},
["올바르 파괴전차"] = {
160241,
},
["죽음의 비"] = {
160283,
177293,
280117,
},
["Bomb Pack Cosmetic"] = {
160249,
272895,
},
["검은바위 불쏘시개"] = {
160253,
168913,
},
["혈기 충전"] = {
160257,
},
["산성 돌진"] = {
160271,
160272,
160273,
},
["태양 소나기"] = {
160274,
},
["넬쥴 이벤트 2"] = {
160276,
},
["태양 폭발"] = {
160288,
160303,
},
["수은 도금"] = {
160286,
},
["Telaari Tank: Rain of Death - Extra Cosmetic Missiles"] = {
160289,
},
["서리무쇠 도금"] = {
160291,
},
["산성 자국"] = {
160293,
160294,
174958,
},
["대포 공격 요청"] = {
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
["맹독 발톱"] = {
160323,
255754,
465882,
},
["드레노어 낚시 안내서 - 시험용"] = {
160327,
},
["가지치기"] = {
160328,
374519,
},
["드레노어식 응급치료"] = {
160329,
},
["포로 구타"] = {
160330,
},
["채취 중"] = {
160333,
213393,
},
["바람 도약"] = {
160344,
},
["맹독 질주"] = {
252284,
1287312,
1287314,
1287316,
1287320,
},
["움직이는 열차 피함"] = {
160350,
},
["형상 룬 소환"] = {
160351,
},
["헌신의 버섯"] = {
160355,
},
["Tanaan Prisoner: Chain to Left Side"] = {
160356,
},
["Tanaan Prisoner: Chain to Right Side"] = {
160357,
},
["들어올리는 버섯"] = {
160361,
160362,
},
["얼굴 물어뜯기"] = {
160364,
},
["석화된 부스러기"] = {
160365,
},
["전쟁마법사 소환"] = {
160366,
},
["충격 파동"] = {
205830,
},
["Soul Absorption Cosmetic Effect"] = {
160368,
},
["부식성 맹독"] = {
307367,
308873,
1296048,
},
["광기의 속삭임"] = {
160378,
304774,
305408,
305409,
},
["무형의 파괴"] = {
160380,
165472,
272522,
330936,
},
["재빠른 누다"] = {
160385,
},
["환영 복제 생성"] = {
160386,
260826,
307170,
},
["복수의 방패"] = {
1261562,
},
["Tanaan Prisoner: Chain to Right Side, Dead"] = {
160391,
},
["환영 이동"] = {
160392,
},
["변성 수액 소환 강제 시전"] = {
160393,
},
["변성 수액 소환"] = {
160394,
},
["Cosmetic - Ancient On Fire"] = {
160397,
},
["Cosmetic - Ancient Defeated"] = {
160401,
},
["소환 - 얼라이언스 주둔지 경비병"] = {
160404,
},
["다중 주문 발동 - 주둔지 도입부 (차원문 소환)"] = {
160405,
},
["원소의 역순환"] = {
160408,
160409,
160410,
},
["지진 충격파"] = {
160412,
},
["해일의 부름"] = {
160413,
160425,
163755,
263181,
274713,
297322,
},
["툴라니 잠금 해제 시각 효과"] = {
160415,
},
["소환 - 얼라이언스 주둔지 경비병 002"] = {
160416,
},
["소환 - 집피즐 (차원문 소환)"] = {
160417,
},
["소환 - 짐노새(차원문 소환)"] = {
160418,
},
["소환 - 바로스 알렉스턴"] = {
160419,
},
["또렷한 마음"] = {
160424,
160678,
},
["Summon - Portal Effects Bunny"] = {
160429,
},
["불같은 반사신경"] = {
160433,
},
["불안정한 강타"] = {
160439,
160443,
171890,
},
["투명 무기"] = {
160440,
},
["포자 식물"] = {
160446,
163594,
324825,
},
["Play Client Scene: Cordana Gul'dan Accept"] = {
160451,
},
["배부르고 졸림"] = {
160464,
},
["Client Scene - Cluster Explosions"] = {
160466,
},
["겁에 질린 무감각"] = {
160469,
},
["수집"] = {
160470,
258249,
258250,
258252,
258288,
258290,
313052,
352799,
399015,
400125,
406306,
410726,
410809,
},
["화염숨결"] = {
160480,
},
["Nagrand Vehicle: Loot Corpses"] = {
160482,
},
["Nagrand Vehicle: Open Objects"] = {
160483,
},
["이글거리는 수액"] = {
160484,
160485,
},
["Missile Swarm Test"] = {
160486,
},
["공포송곳니 죽음"] = {
160499,
160504,
},
["아쉬란 유물"] = {
160500,
},
["TEST - Kill Credit Highmaul Ogres"] = {
160501,
},
["TEST - Force Kill Credit Highmaul Ogres"] = {
160502,
},
["고통받는 영혼"] = {
160508,
166452,
188948,
198702,
199425,
213897,
213898,
214744,
216695,
216961,
267226,
267227,
347148,
391284,
1291793,
1291795,
},
["침범하는 어둠"] = {
160510,
},
["글로리아의 두둥실 비행 먹이"] = {
160514,
},
["Kargath Trigger Cosmetic Aura"] = {
160519,
},
["Play Client Scene: Dagg Freed"] = {
160520,
160588,
},
["썩은내 숨결"] = {
160521,
289026,
},
["Void Wolf Aura - Vertex Color & Alpha"] = {
160524,
},
["Void Wolf Aura - Eyes and Void Form"] = {
160525,
},
["공허의 해골 오라"] = {
160530,
160531,
165419,
},
["카라보르 방어 시작"] = {
160532,
},
["불안정한 냉기"] = {
341904,
341905,
341906,
394823,
426919,
},
["강건한 분노"] = {
160954,
176786,
448859,
450777,
},
["Jump Aura"] = {
160556,
160666,
},
["시험용 - 용암 수류탄"] = {
160577,
},
["Forcecast Summon Savage Shark"] = {
160579,
},
["Stamper Dodge"] = {
160582,
},
["그림자 균열"] = {
160589,
441806,
441808,
455671,
},
["불안정한 바람"] = {
426921,
},
["계승품 생성"] = {
160597,
},
["으스러진 손: 언덕을 향해 달림"] = {
160601,
},
["주둔지 - 이벤트 - 공격 - 파괴됨 아이콘"] = {
160602,
},
["갈퀴사제 정신 집중"] = {
160605,
},
["주둔지 - 공격 - 적 - 횃불 보유 (수류탄)"] = {
160634,
},
["갈퀴사제 어둠 속 형상"] = {
160636,
},
["불안정한 불길"] = {
279900,
},
["철창 위장"] = {
160640,
174083,
},
["나무 위장"] = {
160645,
},
["심연의 화살"] = {
160649,
},
["공허 관문 닫힘"] = {
160652,
},
["두 머리 마법사 위장"] = {
160653,
},
["아키나이 공성 무기"] = {
160655,
},
["Summon Horde Lumberjack"] = {
160657,
},
["Hypnocroak Cosmetics"] = {
160658,
},
["크산드로스의 불길"] = {
160697,
160700,
160706,
160709,
},
["시험용 - 덫 소환 - JMC"] = {
160661,
},
["벽을 흔드는 포효"] = {
160662,
164108,
164109,
164111,
164112,
164113,
164114,
164115,
},
["전투 개시 점수"] = {
160663,
},
["구르는 상자"] = {
160665,
},
["TEST - Aura of Stealth - JMC"] = {
160667,
},
["TEST - Movement Aura Cast - JMC"] = {
160669,
},
["TEST - Aura of Ghost - JMC"] = {
160670,
},
["공허의 오염 파도"] = {
160673,
},
["공허의 오염"] = {
160675,
448609,
1214747,
},
["공허 정신 집중"] = {
160677,
167217,
170677,
207512,
207866,
207873,
241896,
244806,
274285,
313454,
1251403,
},
["빛나는 상자"] = {
160691,
},
["정령 흡수"] = {
160694,
177951,
259999,
},
["Garrison - Event - Clear Random Events, Stage 2"] = {
160701,
},
["검은바위 박격포탄"] = {
160702,
160965,
},
["검은바위 수류탄"] = {
160703,
160997,
},
["유도탄"] = {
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
["부식성 마력"] = {
160720,
},
["룬 충전"] = {
160721,
174415,
},
["피의 잔치"] = {
192548,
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
["잔치"] = {
160744,
289535,
437093,
450523,
451937,
455403,
455404,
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
["검은 하늘 목표 지정"] = {
160785,
},
["통나무"] = {
160787,
},
["아쉬란 화폐 취급자"] = {
160798,
},
["소환 - 셸리 햄비 (차원문)"] = {
160800,
},
["소환 - 자로드 햄비 (차원문)"] = {
160801,
},
["Garrison - Attack - Enemy - Has Bombs"] = {
160803,
},
["Garrison - Event - Toggle Stage 2"] = {
160804,
},
["검투사 전투 개시"] = {
160805,
160806,
160807,
160808,
160809,
},
["응수"] = {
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
["아이템 - 공격 시 치명타 및 극대화 발동"] = {
165838,
},
["Olin Combat Anim"] = {
160820,
},
["Garrison - Event - Roll Random Event, Stage 2 (Force Artillery)"] = {
160821,
},
["플레이어 치유"] = {
160825,
},
["이벤트 보내기"] = {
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
207467,
207568,
207570,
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
209975,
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
349639,
1282573,
},
["Summon Karabor Elekk (Walk to Garrison)"] = {
160834,
},
["Force Demon Creator to Ride Elekk"] = {
160837,
},
["훼방의 포효"] = {
160838,
160845,
160847,
160848,
160850,
},
["Summon Currency Area Trigger"] = {
160842,
},
["룬 닫음 점수"] = {
160849,
},
["Play Client-Side Scene: Iconics Go Up to Top of Hill [Cancel]"] = {
160851,
},
["Summon Maraad 001 (Walk to Garrison)"] = {
160855,
},
["다중 주문 발동 - 주둔지 도입부 (주둔지로 걸어가기)"] = {
160856,
},
["Summon Yrel 001 (Walk to Garrison)"] = {
160857,
},
["산성 분비샘"] = {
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
["나즈그렐 소환"] = {
160892,
},
["사슬 던지기의 NPC 격퇴"] = {
160904,
},
["크아라 에너지"] = {
160909,
},
["목재 쌓기"] = {
160910,
},
["테일린의 자이로콥터"] = {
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
["아쉬란 얼라이언스 화폐 반납"] = {
160922,
},
["Operation: Surprise Party: Copter Mini-Explosion"] = {
160923,
},
["목재 쌓아놓음"] = {
160926,
},
["Play Scene: End Camera"] = {
160931,
},
["날씨 (폭풍우, 눈폭풍) 제거"] = {
160934,
},
["카라 에너지"] = {
160936,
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
["추종자: 다그"] = {
160946,
},
["추종자: 퀴아나 문섀도우"] = {
160947,
},
["격노의 가열로"] = {
160950,
194487,
},
["추종자: 올린 움버하이드"] = {
160951,
},
["이렐의 방패"] = {
160955,
},
["Yrel's Glowy Aura"] = {
160956,
},
["Player Health Tracker - MRN"] = {
160970,
167855,
},
["알 도둑"] = {
160977,
161770,
},
["비전 파수병"] = {
160990,
160995,
161025,
161057,
161063,
161064,
},
["도전!"] = {
160991,
192120,
192121,
},
["투기장 경쟁자"] = {
160992,
},
["칼날고기 죽"] = {
161001,
},
["칼날고기 숯불구이"] = {
161002,
},
["땅바닥에 알 던짐"] = {
161005,
},
["얼라이언스 환영"] = {
161008,
},
["포탑 탑승"] = {
161012,
165324,
},
["호드 환영"] = {
161013,
},
["모모르가 알지도 몰라: 하강용 밧줄 - 내려옴"] = {
161016,
},
["모모르가 알지도 몰라: 하강용 밧줄 광선"] = {
161018,
},
["Garrison - Event - Danger - Gather at Garrison Owner"] = {
161019,
},
["Cosmetic - Slap"] = {
161022,
},
["놀자!"] = {
161023,
},
["Play Scene: Ga'nar Arrives at Beach [Flag Quest]"] = {
161024,
},
["퍼시의 두루마리"] = {
161028,
},
["피로 맺힌 결속"] = {
161029,
161030,
},
["크아라의 형상"] = {
161032,
},
["Kill Credit - Shadowmoon Valley 6.0 - Garrison Intro - Establish you Garrison"] = {
161033,
},
["크기"] = {
161037,
210874,
},
["크아라의 방어"] = {
161045,
},
["레샤드의 두루마리"] = {
161061,
},
["콜다나 소환"] = {
161065,
163448,
},
["말라다르/리아드린 점수"] = {
161066,
},
["The Others: 간병인 펠라니 소환"] = {
161067,
},
["The Others: Summon Isel"] = {
161068,
},
["폭발 문 추적자"] = {
161070,
},
["장면 재생: 오크 장면 종료"] = {
161071,
},
["광포한 원령"] = {
161072,
193804,
},
["얼라이언스 소환 오라"] = {
161074,
},
["말라다르 소환 오라"] = {
161075,
},
["보급품 상자 파괴 (내부용)"] = {
161076,
},
["동굴 호위 점수"] = {
161078,
},
["휘도는 소용돌이 제한 오라"] = {
161079,
},
["작전명: 피의 화살촉 - 랑가리 화살 조종기 소환"] = {
161081,
},
["작전명: 피의 화살촉 - 랑가리 화살 소환"] = {
161082,
},
["작전명: 피의 화살촉 - 랑가리 화살 마무리 사격 01"] = {
161083,
},
["작전명: 피의 화살촉 - 랑가리 화살 마무리 사격 02"] = {
161084,
},
["장면: 알지기의 감사 표시"] = {
161086,
},
["새 계획!"] = {
161091,
163927,
},
["통제불능의 공격성"] = {
161092,
},
["양동이 들기"] = {
161095,
},
["비전 균열"] = {
211200,
388547,
388651,
388902,
1279418,
},
["비전 착취"] = {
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
["크아라의 승리"] = {
161114,
},
["K'ara's Triumph Visual"] = {
161115,
161116,
161130,
161138,
161151,
},
["투기장 관중석 청소"] = {
161118,
},
["Keli'dan FX Scene"] = {
161119,
},
["지옥 손가락 공포"] = {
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
["천상의 비약 파괴"] = {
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
["돼지 엉덩이"] = {
161158,
},
["검은바위 탄약"] = {
161159,
167709,
167716,
167721,
},
["돌진 추적기"] = {
161160,
},
["올린 소환"] = {
161166,
},
["리아드린 소환"] = {
161167,
},
["호드 소환 오라"] = {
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
["산들바람 돌진"] = {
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
["포탑 발포"] = {
161198,
161500,
277621,
},
["약화의 응시"] = {
177660,
},
["서슬니 포로 - 조작 주문"] = {
161201,
},
["파괴의 질풍"] = {
161206,
},
["썩은피 약"] = {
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
},
["주둔지 마법부여"] = {
161211,
},
["광부 001 소환"] = {
161213,
},
["광부 002 소환"] = {
161214,
},
["광부 003 소환"] = {
161215,
},
["짓이겨진 고기 폭발 01"] = {
161219,
},
["짓이겨진 고기 폭발 02"] = {
161221,
},
["짓이겨진 고기 폭발 03"] = {
161227,
},
["히돈트론 소환"] = {
161228,
161285,
},
["디버그 - 주둔지 - 주민, 남성, 오크 생성"] = {
161240,
},
["지역 1"] = {
161244,
},
["지역 2"] = {
161245,
},
["지역 3"] = {
161246,
},
["지역 4"] = {
161247,
},
["지역 5"] = {
161248,
},
["지역 6"] = {
161249,
},
["원시의 공격"] = {
161256,
171422,
},
["Flame Breath Stalker"] = {
161262,
},
["[PH] Test"] = {
161265,
},
["바즈윅스 소환"] = {
161280,
161432,
},
["파멸철로에서 떨어짐"] = {
161289,
178486,
},
["공포날개의 불꽃"] = {
161291,
},
["지진발굽의 다짐"] = {
161292,
},
["강철파쇄자의 분노"] = {
161293,
},
["잔혹송곳니의 신속함"] = {
161294,
},
["Glitterwing Cosmetics"] = {
161296,
},
["충격의 타액"] = {
161299,
161304,
},
["말뚝대 사슬"] = {
161300,
},
["진물 타액"] = {
161317,
161319,
161321,
161322,
1291993,
},
["Cosmetic 화염방사기"] = {
161320,
},
["폭발성 타액"] = {
161325,
161327,
},
["주둔지 - 오크 남성 - 나무 운반"] = {
161329,
},
["생식성 타액"] = {
161342,
161344,
},
["Jump To Second Floor"] = {
161347,
},
["Jump To Third Floor"] = {
161348,
},
["자연 분사"] = {
161349,
},
["Morketh's Cage Open"] = {
161352,
},
["추종자: 칼날의 란트레서"] = {
161361,
},
["Garrison - Attack -  Leadership (Reinforcements) Bar - Alliance"] = {
161374,
},
["Garrison - Attack - Reinforcements Bar - Branch"] = {
161375,
},
["물린 상처"] = {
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
["주둔지 도면 제작 - 연금술 (1 레벨)"] = {
161400,
164105,
},
["주둔지 도면 제작 - 대장기술 (1 레벨)"] = {
161401,
},
["주둔지 도면 제작 - 보석세공 (1 레벨)"] = {
161402,
},
["주둔지 도면 제작 - 주문각인 (1 레벨)"] = {
161403,
},
["주둔지 도면 제작 - 재봉술 (1 레벨)"] = {
161404,
},
["주둔지 도면 제작 - 마법부여 (1 레벨)"] = {
161405,
},
["주둔지 도면 제작 - 가죽세공 (1 레벨)"] = {
161407,
},
["주둔지 도면 제작 - 기계공학 작업장 (1 레벨)"] = {
161408,
},
["아르노크 지역 발견"] = {
161410,
},
["마법 방출: 냉기"] = {
172813,
},
["주둔지 - 낚시터 - 생선 배달 생성"] = {
161412,
},
["전투 시작"] = {
161415,
161426,
306793,
317307,
317319,
332151,
},
["Teach Taxi Node: Wor'gol"] = {
161419,
},
["모르케스 소환"] = {
161420,
162188,
162189,
162192,
162331,
},
["구덩이 내부"] = {
161423,
178129,
},
["별 뿌리 줄기"] = {
161427,
},
["No Mirror Image Test"] = {
161434,
},
["Create Pristine Star Lily"] = {
161435,
},
["독액 주기적인 강화 효과"] = {
161436,
},
["임무: 서리불꽃 순찰"] = {
161438,
},
["어둠달 환영"] = {
161440,
},
["소환수 발동 기술"] = {
161441,
163410,
},
["소환수 발동 기술 해제"] = {
161442,
163411,
},
["튀어오르는 타액"] = {
161443,
161462,
},
["Test for Jon"] = {
161454,
},
["<Recipe Template>"] = {
161455,
},
["AI 하수인 대상 해제"] = {
161456,
},
["튀어오르는 점액"] = {
161468,
161470,
},
["튀어오르는 수액"] = {
161475,
161476,
161478,
},
["맹목적인 보상"] = {
176773,
},
["튀어오르는 불안정성"] = {
161483,
161485,
},
["해체된 강철 벌목기 소환"] = {
161488,
161489,
},
["열성적인 파수병"] = {
161493,
},
["Garrison Building Skip Construction Time - Large Plot 1"] = {
161494,
},
["튀어오르는 씨앗"] = {
161505,
161507,
},
["역겨운 숨결"] = {
261716,
290241,
},
["Verticle Hang"] = {
161514,
161516,
},
["기계 훈련용 허수아비"] = {
161522,
},
["Shooting Gallery Client Scene"] = {
161523,
278470,
},
["포탑 벗어남"] = {
161529,
},
["폭발성 포자"] = {
161532,
},
["Alchemist's Cauldron"] = {
161535,
},
["호랑이 구덩이 제거 후 순간이동"] = {
161536,
161537,
178130,
178131,
},
["Spawn K'ara Visual"] = {
161538,
},
["암흑의 고통"] = {
161542,
170694,
170695,
},
["나두르 소환"] = {
161546,
},
["금어초의 비약"] = {
161548,
},
["주둔지 - 오크 남성 - 돌 운반"] = {
161555,
},
["깃털 뽑기"] = {
161556,
388594,
},
["확산된 에너지"] = {
161558,
161589,
},
["Ping Peon"] = {
161566,
},
["충전된 숨결"] = {
161569,
162239,
},
["Ping Peasant"] = {
161573,
},
["넘치는 마력"] = {
161700,
263972,
390218,
394195,
},
["충전된 충격"] = {
161575,
161579,
},
["Spore Spawn"] = {
161593,
},
["무쇠 발구르기"] = {
161602,
161603,
161604,
161615,
161616,
161617,
},
["피의 그릇"] = {
161606,
},
["꽃 주문"] = {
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
["제단 말다툼: 오라 소환"] = {
161625,
},
["Saberon Follower - Interaction Spell"] = {
161628,
},
["Ping Pylon - Insert Crystal [INTERNAL ONLY]"] = {
161636,
},
["제단 위"] = {
161637,
},
["파편 생성"] = {
161639,
},
["수정 운반 중"] = {
161644,
369753,
369769,
369797,
371552,
},
["카멜레온"] = {
161645,
163702,
163703,
163704,
165400,
165453,
165454,
165457,
},
["청동석 조각 소환"] = {
161649,
},
["Summon Root Effect Bunny"] = {
161657,
},
["울려퍼지는 천둥"] = {
161659,
161662,
},
["마라아드 소환"] = {
161665,
178326,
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
["하타루 소환"] = {
161671,
165611,
},
["모모르가 알지도 몰라: 하강용 밧줄 - 올라감"] = {
161672,
},
["폭발 창"] = {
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
["결정을 내릴 때: 선택 - 마구간/작업장 - 호드"] = {
161683,
},
["Despawn Hataaru"] = {
161685,
},
["대마법사 카드가 소환"] = {
161686,
161737,
161749,
161752,
161753,
180394,
182193,
199896,
},
["호랑이 확인"] = {
161687,
161688,
},
["외로운 울음"] = {
161689,
},
["주둔지 능력"] = {
161691,
},
["주둔지 능력 덮어쓰기"] = {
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
["Moltenrock Cosmetic Statue"] = {
161696,
161698,
},
["바위 형제"] = {
161697,
},
["키린 토 수호병 소환"] = {
161704,
161751,
},
["Primary Pylon Powerup Effects"] = {
161706,
},
["Disenchant Helper (DO NOT DISPLAY)"] = {
161710,
},
["간식"] = {
161711,
453604,
},
["도망치십시오!"] = {
161714,
169789,
},
["호랑이의 눈"] = {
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
["정수의 조화"] = {
161724,
375722,
1292277,
1297829,
},
["1차 에너지 변환기 소환"] = {
161725,
},
["2차 에너지 변환기 소환"] = {
161726,
},
["3차 에너지 변환기 소환"] = {
161728,
},
["획득 가능"] = {
161733,
},
["무리 멧돼지"] = {
161734,
},
["강철가시 하늘약탈자 탈것 소환"] = {
161738,
},
["연금술 임무 부여"] = {
161739,
},
["Cosmetic - SitChairLow and Eat Meat Breakable"] = {
161740,
},
["루민라스 소환"] = {
161741,
162384,
},
["피켓 신호 들기"] = {
161764,
},
["강철 도끼"] = {
161765,
},
["6FX Bonfire"] = {
161766,
252723,
},
["수호 구체"] = {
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
["소각의 숨결"] = {
161882,
161883,
161884,
},
["부패한 가스"] = {
161774,
},
["창조술사 루민라스 소환"] = {
161776,
161777,
161897,
162326,
162327,
162328,
},
["검은 왕자의 시선"] = {
161780,
},
["Felbark Spawn Cosmetics"] = {
161782,
},
["Void Precast Omni"] = {
161783,
},
["불꽃의 정화"] = {
209250,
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
["별의 하인 소환"] = {
161793,
},
["용맹의 심장"] = {
161795,
},
["천둥 숨결"] = {
171914,
371276,
},
["으스름달 별응시자 소환"] = {
161799,
},
["짜릿한 천둥"] = {
161817,
161819,
203201,
409834,
},
["고블린 발굴인부 소환"] = {
161829,
161830,
161831,
161832,
},
["얼음가닥 거미줄"] = {
161844,
161852,
},
["구르는 천둥"] = {
161849,
161871,
273076,
280400,
},
["Wrenchwrecker's Inventory Report"] = {
161864,
},
["Skaggit's Inventory Report"] = {
161866,
},
["귀찮은 임프 소환"] = {
161872,
},
["연쇄 천둥"] = {
161875,
161876,
},
["천둥 소리"] = {
161879,
161881,
312737,
312744,
},
["Garrison - Cosmetic - Orc - Accessory"] = {
161885,
},
["유효성 검사"] = {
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
["분열장"] = {
161889,
161934,
162325,
162779,
},
["서리 내뿜기"] = {
161895,
161896,
},
["카드가 소환"] = {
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
["지옥파괴자 룬"] = {
161901,
},
["Garrison - Force Banter"] = {
161908,
},
["Generic - Face Random StringID (100 yds)"] = {
161917,
},
["불타는 땅"] = {
215856,
215872,
},
["구원자의 분노"] = {
165903,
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
["꿰뚫는 깨물기"] = {
161933,
170489,
},
["변절자 벨마라 소환"] = {
161935,
161936,
161942,
162780,
162781,
162786,
},
["거칠게 깨물기"] = {
161939,
},
["화염 속 정신 수양"] = {
161945,
},
["The Crone: Summon Reshad Actor Outro"] = {
161951,
},
["Shadow Terror Arrival"] = {
161954,
},
["게걸스러운 깨물기"] = {
161967,
},
["고블린 저항자 소환"] = {
161958,
161959,
161960,
161961,
161962,
161964,
},
["암흑 형상 소환"] = {
161963,
},
["현장감독 타즈윅스 소환"] = {
161965,
},
["The Crone: Summon Percy Actor Outro"] = {
161966,
},
["모든 변신, 변형, 환영 복제를 제거합니다."] = {
161969,
},
["꿰뚫는 물어뜯기"] = {
161970,
161971,
1290565,
},
["거칠게 물어뜯기"] = {
161973,
161975,
270424,
270425,
270427,
},
["하사관 범위 트리거 생성"] = {
161976,
},
["부서진 장면"] = {
161977,
},
["게걸스러운 물어뜯기"] = {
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
383160,
},
["강철 격노"] = {
161985,
},
["강철 약탈자"] = {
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
["운송 벨트"] = {
162011,
},
["영웅의 감화"] = {
162026,
184264,
234042,
299825,
},
["대장 범위 트리거 생성"] = {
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
["회전하는 창"] = {
162055,
162057,
162058,
},
["서리늑대 비행 경로 소환"] = {
162072,
},
["꼬리"] = {
162073,
255372,
255373,
367467,
},
["Permanent Feign Death (Burned)"] = {
162084,
},
["마력 깃든 강철 도끼"] = {
162085,
162090,
162091,
162092,
},
["Garrison - Attack - Assign Invasion Kill Credit"] = {
162094,
},
["장면: 자이로콥터 상자 운반"] = {
162103,
},
["대지종말의 일격"] = {
162111,
},
["칼날의 란트레서 소환"] = {
162115,
},
["고르마울에 도착"] = {
162117,
},
["Cosmetic - Fire FX - Smoldering"] = {
162121,
180075,
},
["똑똑한 압축기"] = {
162123,
162124,
162223,
162690,
162730,
},
["바닥 붕괴"] = {
162125,
},
["장면: 구조선 상자 운반"] = {
162126,
},
["Warm Up Fate of Karabor Scenario"] = {
162129,
},
["주인 선택"] = {
162134,
171738,
},
["Despawn Self and Summons"] = {
162159,
},
["2단계 - 도약"] = {
162161,
},
["고지대"] = {
162162,
419715,
465420,
1256574,
},
["보르카 돌진 발동"] = {
162164,
},
["Grappling Hook and rope aura"] = {
162168,
},
["갈고리와 밧줄"] = {
162169,
162173,
162330,
},
["더 좋은 위치"] = {
162171,
162571,
},
["위치 변경 중 이동 불가 상태"] = {
162172,
},
["보급품 회수 추적"] = {
162176,
162177,
162931,
162932,
},
["상금 회수 추적"] = {
162178,
162179,
162928,
162929,
},
["약한 고리 격파 추적"] = {
162180,
162181,
162926,
162927,
},
["궁극적 노움 군용칼"] = {
169140,
},
["위치변환기"] = {
1247065,
1247079,
},
["좌충우돌 휘두르기"] = {
162227,
},
["이글거리는 방어구"] = {
162231,
177704,
177705,
},
["두꺼비 수호자 소환"] = {
162241,
},
["악마의 이빨"] = {
162243,
190226,
344859,
472554,
},
["그을린 방어구"] = {
162249,
},
["두루마리"] = {
162250,
174779,
275480,
275628,
},
["높은망치 유물"] = {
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
["차원문 파괴"] = {
162268,
164131,
200598,
212839,
218184,
220176,
245882,
247315,
},
["Scene: Morketh Scale Wall"] = {
162269,
},
["달인의 도전: 검을 뽑은 호드 처치 점수"] = {
162272,
},
["자비 선사"] = {
162273,
170792,
},
["살아있는 바위산"] = {
162287,
},
["각질"] = {
162288,
162893,
},
["발골"] = {
162295,
},
["살아있는 바위"] = {
162302,
162303,
162305,
162307,
},
["안전 보장"] = {
162315,
287146,
},
["별 수정 파괴"] = {
162316,
},
["Quest Complete - Tracking Quest - Stealthed Rangari"] = {
162317,
},
["강화의 포효"] = {
162321,
312428,
440288,
},
["Permanent Feign Death (Untrackable, Uninteractible, Immune)"] = {
162323,
},
["조바이트 폭탄"] = {
162332,
177455,
},
["수정 포화"] = {
162346,
162347,
162370,
162371,
452205,
},
["투석기 징표"] = {
162352,
162430,
162515,
162550,
},
["투석기 표시"] = {
162354,
},
["Garrison - Cosmetic - Added Currency"] = {
162368,
},
["미사일 포"] = {
162372,
},
["지면으로 돌아감"] = {
162373,
162374,
203379,
},
["퀘스트 깃발"] = {
162389,
},
["아스트라피 덩어리 흡수"] = {
162401,
},
["X21-01A 미사일 난사"] = {
162407,
},
["편안한 마음"] = {
162410,
},
["이글거리는 용암"] = {
1246821,
},
["용암 수액 소환"] = {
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
["아스트라피 덩어리 소환"] = {
162449,
},
["Throw (Garrison Ambient)"] = {
162461,
},
["Cosmetic - Spirit Rises from the Corpse (Not on player)"] = {
162462,
},
["불안정한 이동"] = {
162465,
162466,
},
["불라 소환"] = {
162470,
},
["Garrison - Goblin Explosive Charge"] = {
162473,
},
["Garrison - Goblin Explosive Charge - Detonate"] = {
162474,
},
["강철 덫"] = {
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
["주둔지 - 고블린 폭발물, 자신"] = {
162481,
},
["도시파괴자 설계도 결합"] = {
162483,
162484,
162485,
162486,
},
["목표 확보 중"] = {
162489,
162491,
162507,
},
["추적 사냥"] = {
162497,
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
["애벌레 집기"] = {
162517,
},
["대지 기둥"] = {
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
["익키의 알 부화"] = {
162521,
},
["강철 보루"] = {
162523,
162547,
},
["상쾌한 비취 바람"] = {
457397,
},
["특수 탄환"] = {
162534,
},
["샤트라스 전투 시나리오 준비"] = {
162535,
},
["소이탄"] = {
162536,
173832,
},
["맹독탄"] = {
162537,
173831,
},
["냉각탄"] = {
162539,
173833,
205785,
},
["검은바위: 블랙핸드 드러남"] = {
162540,
},
["Periodic Taunt Impact (Head - Orange - No Sound)"] = {
162542,
162544,
},
["TEMPLATE - Gender Specific Transform"] = {
162549,
},
["트롤로 변신"] = {
162551,
},
["끝없는 밤"] = {
162552,
},
["아그레아로 변신"] = {
162553,
},
["장막 너머에서"] = {
162563,
},
["Trillium Geode Death Tracker"] = {
162566,
},
["키린 토 마법사 소환"] = {
162567,
162643,
162646,
180496,
184950,
},
["파쇄자의 힘"] = {
162569,
},
["미사일 연기"] = {
162572,
},
["설계도 전달"] = {
162573,
},
["화염 불똥"] = {
162576,
162577,
216375,
},
["드워프 지원"] = {
162575,
},
["Garrison Activate Building Test"] = {
162582,
},
["천공의 파멸"] = {
162586,
162597,
},
["AICast Targetting Template"] = {
162587,
170119,
},
["맹독 가스 연고"] = {
162589,
162600,
},
["포자 먹어치우기"] = {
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
["달의 순화"] = {
162620,
162652,
},
["막대 누름"] = {
162626,
},
["사냥감 먹어치우기"] = {
162636,
},
["갈로크 소환"] = {
162645,
},
["방어막 활성!: 텔라아리 수정 반짝임"] = {
162648,
},
["아그레아 소환"] = {
162650,
},
["Alliance Visual"] = {
162651,
},
["Summon Agrea Aura"] = {
162654,
},
["Ashran Currency Reset"] = {
162656,
},
["조각 바위산"] = {
162658,
},
["Horde Visual"] = {
162660,
},
["액화"] = {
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
["산의 자갈"] = {
162674,
},
["구멍 난 화약통"] = {
162676,
},
["야생의 비전구체"] = {
162687,
},
["시야"] = {
162680,
187396,
229485,
229594,
229609,
299860,
299862,
1232011,
},
["시야 취소"] = {
162681,
162755,
162756,
},
["검은바위: 댐 병력 장면"] = {
162685,
},
["압축기 충돌"] = {
162691,
162731,
},
["지층 파쇄"] = {
162694,
374335,
374790,
},
["핏빛발톱 밧줄"] = {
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
["상자 운반 중"] = {
162706,
171187,
171198,
171205,
172990,
173166,
188220,
189451,
261780,
279671,
280147,
295730,
296158,
310856,
313797,
326780,
326784,
377278,
377279,
382644,
390430,
390904,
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
["빗발질주 소환"] = {
162716,
},
["작살 맞은 공포의 까마귀"] = {
162717,
},
["Cosmetic Cave Fog"] = {
162719,
},
["올린 풀어주는 중"] = {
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
["Test Spell"] = {
162734,
164003,
198406,
291861,
292994,
317743,
342465,
},
["마법군주의 부름"] = {
162735,
162736,
162737,
},
["완료하는 중"] = {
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
["공중제비 무력화"] = {
162769,
},
["두루마리를 들고 있는 아라코아"] = {
162770,
},
["Play Client-Side Scene: Head Toward Shattrath"] = {
162771,
},
["거대한 울음소리"] = {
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
["벨마라 소환"] = {
162791,
},
["test!!!"] = {
162795,
281461,
},
["Summon Dialog Bunny"] = {
162799,
169872,
},
["악몽의 적"] = {
162801,
},
["Nightmare Aggro Visual"] = {
162804,
},
["Nightmare Orb Spawn Flavor"] = {
162888,
},
["비상용 낙하산"] = {
162898,
},
["장면: 여행을 위한 유일한 길"] = {
162900,
163628,
},
["전투 사기"] = {
162902,
},
["마력 깃든 가루"] = {
162948,
},
["Cosmetic - Sleep Zzz Breakable, Low"] = {
162907,
},
["치명적인 피"] = {
162908,
202314,
},
["미래의 환영"] = {
162913,
},
["전쟁군주의 영혼"] = {
162915,
},
["강철의 힘"] = {
162917,
469769,
},
["까악까악"] = {
162922,
162924,
},
["악몽 혼란"] = {
162923,
},
["책상 앞"] = {
162935,
},
["장면: 미알 도주"] = {
162937,
},
["NLC Encounter Grid Test"] = {
162938,
},
["얼라이언스 병사 소환"] = {
162943,
},
["미알 소환"] = {
162944,
162945,
163646,
163655,
},
["톱니 가시"] = {
162949,
162951,
165115,
169585,
215506,
},
["Queue for Guardians of Mogu'shan"] = {
162952,
},
["Queue for Vault of Mysteries"] = {
162953,
},
["Queue for Dread Approach"] = {
162954,
},
["Queue for Nightmare of Shek'zeer"] = {
162955,
},
["Queue for Terrace of Endless Spring"] = {
162956,
},
["Queue for Last Stand of the Zandalari"] = {
162957,
},
["Queue for Forgotten Depths"] = {
162958,
},
["Queue for Halls of Flesh-Shaping"] = {
162959,
},
["Queue for Pinnacle of Storms"] = {
162960,
},
["Queue for Vale of Eternal Sorrows"] = {
162961,
},
["Queue for Gates of Retribution"] = {
162962,
},
["Queue for Underhold"] = {
162963,
},
["Queue for Downfall"] = {
162964,
},
["Cancel Scene Test"] = {
162965,
},
["주둔지 - 고블린 폭탄 - 먼지구름"] = {
162966,
},
["주둔지 - 고블린 폭발물 - 폭발 - 피해"] = {
162967,
},
["카카우"] = {
162970,
},
["폭발성 공성파괴자"] = {
162971,
163003,
163004,
},
["불 같은"] = {
162973,
},
["악몽의 말뚝대"] = {
163022,
},
["쉭쉭"] = {
162981,
275745,
},
["지역 트리거 - 신록의 꽃"] = {
162983,
},
["Blackrock: Backup Building Explosion"] = {
162988,
},
["강화된 공성파괴자"] = {
162989,
},
["조용한 물 튀김"] = {
162991,
},
["이크티스 소환"] = {
162993,
},
["악몽의 고삐"] = {
162997,
},
["초강력 공성파괴자"] = {
163002,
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
["전쟁벼림 악몽마"] = {
163016,
},
["대지의 조화"] = {
163018,
191598,
382020,
},
["바람의 조화"] = {
163019,
},
["화염 조화"] = {
163020,
411650,
},
["물의 조화"] = {
163021,
},
["으스러진 손: 다리 폭파"] = {
163023,
},
["도피하는 생명의 정수"] = {
163026,
163027,
},
["지옥파쇄자 시전 중"] = {
163028,
},
["Escaping Life Essence Area Trigger"] = {
163029,
},
["Queue for Siege of Wyrmrest"] = {
163031,
},
["Queue for Fall of Deathwing"] = {
163032,
},
["Summon Snowfury (Spawned)"] = {
163033,
},
["Shattered Hand: Felbreaker FX"] = {
163034,
},
["방황의 일격"] = {
163035,
},
["도약 내려서기"] = {
163036,
218382,
},
["Bubble Effect (Until Canceled)"] = {
163038,
},
["창백한 황산"] = {
163042,
},
["추종자: 마법학자 크렐라스"] = {
163043,
},
["추종자: 마법학자 세레나"] = {
163044,
},
["창백한 폭탄"] = {
163047,
163051,
},
["편모충"] = {
163048,
},
["세드의 아들 소환"] = {
163049,
},
["마력 깃든 무기 생성"] = {
163050,
},
["주둔지 - 공격 - 처치 점수 완료"] = {
163052,
},
["아드레날린 포효"] = {
163054,
169775,
},
["보라색 화톳불"] = {
163055,
163056,
},
["Bringing Down the Canyon (Fire)"] = {
163066,
},
["Garrison - Goblin Explosive Charge - Detonate Precast Advert"] = {
163067,
},
["석화된 이교도"] = {
163068,
163072,
170444,
},
["Bringing Down the Canyon (Air)"] = {
163069,
},
["섬세하게 묘사된 조각상"] = {
163070,
},
["Bringing Down the Canyon (Earth)"] = {
163071,
},
["쇠약시키는 독"] = {
163074,
278190,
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
["무기 정수 주입됨"] = {
163095,
},
["Enchanted Armament - Periodic"] = {
163096,
},
["무기 빌리기"] = {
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
["피오나의 독 치료제"] = {
163107,
},
["유황손아귀"] = {
163108,
},
["Force Cast - Wake up the Gnome"] = {
163114,
},
["그림자의 장막"] = {
163120,
163133,
163135,
163137,
},
["작업 강요"] = {
163121,
163125,
},
["뼈 기타"] = {
163123,
},
["호랑이 트리거"] = {
163128,
163129,
},
["소환 - 마비된 약초채집꾼"] = {
163132,
},
["강철 호드 전투야수 탈것 소환"] = {
163139,
163158,
},
["정신 진균 소환"] = {
163141,
},
["식인 곰팡이 거인 소환"] = {
163142,
},
["고위 까마귀예언자"] = {
163148,
},
["발톱 받기"] = {
163150,
},
["무기 마법부여"] = {
163167,
178168,
},
["호랑이 대상 선택기"] = {
163154,
163156,
},
["영혼분쇄기"] = {
163157,
176585,
},
["Despawn Active Weapons"] = {
163159,
},
["검어진 용비늘"] = {
163216,
},
["심해 비늘"] = {
163218,
},
["오색 비늘"] = {
163220,
},
["Ominous Portents: Generic Quest Zone-Specific 23 Invisibility"] = {
163172,
},
["흑우 조각상"] = {
163177,
},
["얼음 용비늘"] = {
163222,
},
["죽음 감지"] = {
163184,
200863,
200979,
},
["전리품 설정"] = {
163185,
},
["네루비안 껍질"] = {
163223,
214493,
214494,
},
["Pause (1 second)"] = {
163187,
},
["요르문가르 비늘"] = {
163224,
},
["두꺼운 갈래발굽 가죽"] = {
163225,
},
["수정 박힌 가죽"] = {
163226,
},
["지옥껍질"] = {
163228,
},
["마지막 불꽃"] = {
1258738,
1258739,
1260083,
1260092,
1260520,
1264704,
1264705,
},
["지옥 통가죽"] = {
163229,
},
["불트의 망치"] = {
163197,
},
["황천의 용비늘"] = {
163230,
},
["코브라 비늘"] = {
163231,
},
["바람 비늘"] = {
163232,
},
["요점 정리"] = {
163207,
164999,
256935,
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
["주둔지 주변, 도끼 막대기, 한복판"] = {
163217,
},
["반사 프리즘"] = {
163260,
},
["주둔지 주변, 도끼 막대기, 위치 고르기"] = {
163221,
},
["용맹 점수 +100"] = {
163227,
},
["거대괴수 발구르기"] = {
163233,
342898,
},
["영혼분쇄기 소환"] = {
163234,
},
["On Arrival Despawn"] = {
163237,
},
["옥크 강타"] = {
163243,
163244,
},
["Blackrock: Arming Prisoners (H)"] = {
163246,
},
["해골 가져가는 중"] = {
163251,
},
["동굴 밖으로"] = {
163255,
},
["Coldtusk Knockback Aura"] = {
163258,
},
["주둔지, 플레이어 도끼 연습"] = {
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
["공허의 망령 오라"] = {
163266,
},
["프리즘 환영"] = {
163267,
},
["까마귀소환사의 야영지"] = {
163268,
},
["기의 구슬"] = {
163271,
163272,
179124,
327561,
},
["오우거 함정"] = {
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
["찢겨진 힘줄"] = {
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
["주둔지 - 대상 도끼 - 획득 가능"] = {
163285,
},
["비전 왜곡"] = {
163297,
},
["Attach Spell Template"] = {
163298,
},
["무기 운반"] = {
163300,
164137,
216352,
259749,
441008,
1258238,
},
["관중의 함성"] = {
163302,
213697,
213698,
214996,
214998,
336651,
},
["미치광이 돌격"] = {
163312,
163318,
163323,
},
["검은바위: 댐 폭발"] = {
163319,
},
["잿불덩이"] = {
163324,
},
["작업용 모루"] = {
163328,
},
["Frostfire - Garrison - Horde - Bind"] = {
163331,
},
["장작불 숨결"] = {
163332,
170457,
},
["주둔지 - 벼락 소환"] = {
163335,
},
["Dark Portal: Soul Train"] = {
163341,
},
["Deaggro > 100yds"] = {
163343,
163344,
},
["덩굴 이끼 1"] = {
163347,
},
["보르카 생성"] = {
163348,
},
["랑가리 집결지 도입부"] = {
163350,
163351,
163354,
163355,
},
["해체 시야"] = {
163352,
163353,
165526,
165537,
176619,
176620,
176731,
176736,
},
["비전 조각"] = {
163915,
166193,
},
["폭탄분대"] = {
163362,
},
["관중의 지지"] = {
163366,
163368,
163369,
163370,
},
["Ga'nar Full Shovel Visual"] = {
163367,
},
["포자 수집"] = {
163371,
341164,
},
["등 두드리기"] = {
163375,
},
["이크티스가 중심지 밖으로 이전"] = {
163383,
},
["도약하는 매복 공격"] = {
163384,
171917,
},
["Garrison - Nagletest - Create Unit"] = {
163385,
},
["테일린 소환"] = {
163387,
163436,
172899,
279688,
279689,
},
["A Taste of Iron: Summon Aura"] = {
163388,
},
["관중의 소환수 학살"] = {
163392,
},
["뜀박질 선수"] = {
163393,
},
["소환 - 마비된 부대 001"] = {
163394,
},
["Earthworker Backpack"] = {
163398,
},
["소환 - 마비된 부대 002"] = {
163401,
},
["소환 - 마비된 부대 003"] = {
163403,
},
["얼음 방출"] = {
163404,
163407,
},
["쓸기"] = {
163405,
259906,
259907,
267220,
273630,
315468,
1248750,
1261981,
},
["야유"] = {
163408,
463976,
463978,
463979,
471274,
471276,
1245372,
},
["고르그론드 줄기 잠복"] = {
163412,
},
["자르고 베기"] = {
163414,
163581,
164588,
164595,
262308,
263313,
337214,
383873,
383877,
},
["CK Test Transform"] = {
163418,
},
["별똥별 전초기지로: 퀘스트 포기"] = {
163419,
},
["리디크 이벤트"] = {
163425,
173420,
},
["화살을 맞아 벌집투성이"] = {
163426,
},
["그룰코르 소환"] = {
163428,
163873,
171565,
173158,
},
["드레나이 채광 작업"] = {
163429,
},
["Garrison Ambient, Axe Sticks, dmg, For Players"] = {
163430,
},
["선조의 가속 바람 오라"] = {
163438,
},
["랑가리 드칸 소환"] = {
163442,
},
["랑가리 칼리야 소환"] = {
163443,
},
["크릭카 생성"] = {
163444,
},
["Ga'nar Escapes Scene"] = {
163452,
},
["불안정한 검은바위 광석 채취"] = {
163453,
},
["불안정한 검은바위 광석 보유 중"] = {
163454,
},
["불안정한 광석 던지기"] = {
163455,
},
["Periodically Check Demon Creator for Stealth"] = {
163460,
},
["선조의 가속 바람 제공"] = {
163462,
},
["Generic Quest Invisibility 1"] = {
163465,
382756,
},
["Trigger Miall"] = {
163467,
},
["모드 오라 환영 - 퀘스트 지역 특정 1"] = {
163469,
209198,
},
["미알 서 있음"] = {
163470,
},
["Cho'gall Teleport"] = {
163474,
},
["미알 생성"] = {
163475,
},
["Kill Credit: Miall"] = {
163476,
},
["창백한 오크 소환 점수 보기"] = {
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
["드레나이 채광 작업 효과"] = {
163484,
},
["연금술사의 가마솥 - 난초"] = {
163486,
167619,
},
["연금술사의 가마솥 - 카멜레온 연꽃"] = {
163487,
167618,
},
["연금술사의 가마솥 - 서리풀"] = {
163488,
},
["연금술사의 가마솥 - 불꽃풀"] = {
163489,
167623,
},
["연금술사의 가마솥 - 파리지옥풀"] = {
163490,
},
["연금술사의 가마솥 - 별꽃"] = {
163491,
167621,
},
["연금술사의 가마솥 - 나그란드 화살꽃"] = {
163493,
167620,
},
["고뇌의 룬"] = {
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
["힘의 양도"] = {
284598,
},
["장면: 미알 벽 기어오름"] = {
163519,
},
["취소"] = {
163520,
195358,
202695,
345030,
357598,
368798,
369041,
369042,
388506,
397202,
406811,
416135,
427372,
430449,
439750,
441911,
462609,
464987,
464988,
1215862,
1221471,
1232735,
1232932,
1234298,
1244992,
1290468,
1292658,
1299623,
1311694,
},
["구리구리 어둠 폭탄"] = {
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
["검은바위로 덮인 건틀릿"] = {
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
["비전 오라"] = {
163546,
298615,
1250712,
1264016,
},
["그룰코르를 완료 장면으로 소환"] = {
163552,
},
["Draenei Carrying a Plank"] = {
163553,
},
["Set Player To Check for Combat"] = {
163555,
},
["보조 무기 마무리 일격"] = {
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
["천공의 면역"] = {
163572,
},
["추종자: 모르케스 블레이드하울"] = {
163574,
},
["감시자 학살자"] = {
163577,
},
["몬스터 소환"] = {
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
["야만의 일격"] = {
163589,
166783,
256607,
276707,
277593,
344980,
375929,
},
["Scene: Sethekk Ritual Circle A"] = {
163591,
},
["로크라스의 긍지: 우루크 포우클리버 소환"] = {
163593,
},
["손도끼 던지기"] = {
163597,
163598,
173112,
173113,
193265,
212357,
},
["비전투 확인"] = {
163600,
},
["Combat Ping Aura"] = {
163601,
},
["휴식 중인 고대신"] = {
163605,
},
["발구르기 의식 진"] = {
163609,
},
["가죽 벗기기"] = {
163614,
},
["Iron Bastion Scene"] = {
163618,
},
["점성술사 소환"] = {
163619,
163620,
163621,
163622,
163650,
163651,
163653,
163654,
},
["추종자: 미알"] = {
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
["드레나이 수정 세공"] = {
163643,
},
["앉아서 작업"] = {
163645,
},
["크로맨 소환"] = {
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
["초갈 밤"] = {
163661,
},
["불타오르는 칼날베기"] = {
163662,
163664,
163665,
163669,
163670,
},
["넘치는 열기"] = {
163666,
},
["Flamethrower \"Regen\""] = {
163667,
},
["Cancel Ore Carry"] = {
163673,
},
["장식 성장"] = {
163679,
},
["Cosmetic - Orange Acid Spew"] = {
163680,
},
["나무 톱질"] = {
163681,
283079,
},
["삽질"] = {
163682,
1261280,
},
["신속한 발걸음"] = {
163683,
},
["살고 싶으면 날 따라와라"] = {
163684,
},
["마력의 불길"] = {
163692,
},
["전쟁 기계를 없애라: 전쟁 기계 불"] = {
163688,
},
["혈기의 구체"] = {
166591,
},
["모험 경험치 보상"] = {
163693,
},
["Debug - Garrison - Push Need - Ground Target"] = {
163695,
},
["공명의 조각"] = {
163696,
163699,
},
["Tanaan Prisoner: Chain to Neck"] = {
163701,
},
["급속 치유"] = {
163705,
},
["일렁이는 먼지"] = {
163707,
},
["마력의 화톳불"] = {
163708,
},
["건초 운반"] = {
163709,
218099,
},
["탈진"] = {
163714,
302523,
390435,
1308827,
},
["Garrison - Attack - Goren Eating Building, Target Impact"] = {
163717,
},
["Summon - Ragari (Exploring The Bloom)"] = {
163718,
},
["하프 연주"] = {
163720,
311139,
371097,
386734,
},
["수호자"] = {
163725,
232982,
234816,
234879,
234880,
234882,
234884,
234885,
234886,
234889,
234890,
234892,
234894,
234895,
234897,
234898,
234899,
234901,
248638,
},
["고렌 매복병 소환"] = {
163729,
163730,
164893,
},
["제재소/훈련용 투기장 선택"] = {
163731,
164025,
},
["Ping Crystal - Deactivate [INTERNAL ONLY]"] = {
163732,
},
["훈련용 투기장 전초기지"] = {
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
["제재소 전초기지"] = {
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
["대지 소용돌이"] = {
163743,
},
["재 뿌리기"] = {
163745,
344430,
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
["강철 함성"] = {
163753,
163754,
},
["어미 과부거미"] = {
163758,
},
["얼음 이빨"] = {
336569,
},
["Summon Scout Valdez"] = {
163761,
},
["서리얼음 수호자"] = {
163766,
},
["오우거 이빨 목걸이"] = {
163767,
},
["검은바위: 동굴에서 마루로"] = {
163770,
},
["Shadowmoon: Ner'zhul Reveal"] = {
163772,
},
["피 망치"] = {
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
["부상당한 대원 치유 추적기"] = {
163788,
},
["고렌 장벽 오르기"] = {
163789,
},
["붕대 감기"] = {
163792,
192960,
249236,
255316,
258651,
261622,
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
1277859,
1288446,
},
["전쟁 기계를 없애라: 강철 호드 전쟁 기계 소환 - 얼라이언스"] = {
163795,
},
["특수 회피"] = {
163797,
},
["Dark Portal: Looming Army"] = {
163799,
},
["영혼 분산"] = {
163800,
163801,
169694,
},
["검은 별 등장"] = {
163805,
},
["Dark Portal: Khadgar Sets Off Bombs"] = {
163806,
},
["Dark Portal: Gul'dan Reveal"] = {
163807,
},
["힘의 전환"] = {
163814,
337435,
},
["토템 파괴"] = {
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
["지네 바위 잠복"] = {
163824,
},
["신성한 존재"] = {
163825,
163826,
},
["도약 지점으로 도약"] = {
163828,
},
["도약 지점으로 순간이동"] = {
163829,
},
["Summon Intro Dread Raven"] = {
163831,
},
["웜홀 순간이동"] = {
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
["용사의 명예"] = {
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
["무리 탈부크 오라[내부용]"] = {
163872,
165141,
},
["Uber Mana Regen"] = {
163874,
},
["면상강타의 피의 갈증"] = {
163880,
163883,
164015,
164017,
164018,
164019,
},
["검투사 소환"] = {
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
["전차 사이"] = {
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
["떨어지는 암석"] = {
163902,
163903,
},
["Cosmetic - Orange Gas State (12.00)"] = {
163907,
},
["Holding Spear [INTERNAL ONLY]"] = {
163908,
},
["아른거리는 광선"] = {
163910,
163911,
168484,
168486,
},
["도피"] = {
163912,
},
["Glimmer Beam Visual"] = {
163914,
},
["아기 고렌 포획"] = {
163917,
},
["AE Ping"] = {
163919,
},
["도입부 해설자"] = {
163922,
198289,
},
["마나 폭탄 설치"] = {
163928,
245010,
},
["쏘지 마!"] = {
163932,
},
["밀쳐내기 포함 오라"] = {
163934,
},
["이별 인사"] = {
163935,
},
["밀쳐내기 대상선정"] = {
163937,
},
["떨어지는 암석 밀쳐내기"] = {
163938,
},
["Carrier Has Arrived: Summon Thaelin Darkanvil"] = {
163942,
},
["물 건너 불구경: 곰팡이 태우기"] = {
163944,
},
["Carrier Has Arrived: NPCs Laughing - QZ-S 1 Aura Vision Rq'd"] = {
163945,
},
["Cosmetic - Orange Gas State - Base (8.00)"] = {
163946,
},
["회복 중"] = {
163947,
189687,
248636,
255082,
267608,
271237,
278105,
278106,
300409,
307315,
328421,
375339,
375864,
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
["Carrying Outcast Basket"] = {
163951,
},
["떨어지는 암석 순간이동"] = {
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
["강철의 별 마크 III"] = {
163969,
163972,
163979,
},
["Fire Pillar Steam Cosmetic"] = {
163970,
},
["썩은내 입김"] = {
163973,
164754,
},
["썩은내 폭발"] = {
163975,
163977,
},
["독 덩어리"] = {
163982,
163983,
},
["응축된 담즙"] = {
163991,
163993,
},
["폭발하는 담즙"] = {
163996,
163998,
},
["변위 가능 거리"] = {
164007,
},
["복제 가능 거리"] = {
164008,
},
["고렌 매복병 방해 소환"] = {
164011,
},
["그론과 렉사르 소환"] = {
164016,
164056,
164085,
},
["Blackrock: Khadgar Water Portal"] = {
164031,
},
["내 기지는 내가 결정한다 - 포기"] = {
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
["채프맨의 악몽"] = {
164048,
},
["기계절단기 5000 소환"] = {
164050,
},
["Kill Credit - Kickboxer Vaandaam"] = {
164055,
},
["Rumble 2"] = {
164060,
},
["강철의 별 활성화"] = {
164062,
},
["경화 가능 거리"] = {
164069,
},
["Kill Credit - Y'kish"] = {
164070,
},
["파괴의 공명: 변위"] = {
164075,
164086,
},
["파괴의 공명: 경화"] = {
164076,
164088,
},
["파괴의 공명: 복제"] = {
164077,
164096,
},
["유압 발차기"] = {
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
["유량계 채우기"] = {
164089,
},
["Test - Get Adverts"] = {
164097,
},
["Defending the Mine [INTERNAL ONLY]"] = {
164099,
},
["벌목기 탑승"] = {
164101,
},
["비장의 주먹"] = {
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
["창 들기"] = {
164104,
164121,
187792,
205449,
1278002,
},
["전쟁아귀의 길"] = {
164110,
164116,
164117,
164118,
164119,
164120,
},
["무기 연기"] = {
164122,
},
["Anims: Hover -> Stand"] = {
164126,
},
["고렌 수정 먹기"] = {
164129,
},
["소환 - 아킨둔 정령"] = {
164130,
164146,
164147,
164148,
164149,
164150,
164152,
164153,
},
["밴댐의 복수"] = {
164133,
164134,
164135,
164136,
},
["Kill Credit Anima"] = {
164138,
},
["퀘스트 목표 상호작용"] = {
164141,
},
["분쇄기 파편"] = {
164142,
},
["샤샤의 신속함"] = {
164143,
164144,
164145,
},
["카쉬드라코르의 결정타"] = {
164154,
164156,
164158,
164159,
},
["Kill Credit Weaponizer Brak"] = {
164155,
},
["분쇄기 파편 생성"] = {
164157,
},
["Garrison - Attack - Stage 2 - Assign Invasion Kill Credit"] = {
164160,
},
["Kill Credit - Heart of Zangar"] = {
164162,
},
["절단하는 후려치기"] = {
164163,
},
["노예화"] = {
164166,
},
["Garrison - Attack - Assign Invasion Kill Credit, Generic Attack Stage"] = {
164169,
},
["분쇄기 파편 화살"] = {
164172,
164184,
164185,
},
["노예감독 브룬 위상 변화"] = {
164174,
},
["BFC9000"] = {
164175,
},
["검은바위 폭탄"] = {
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
["노예가 된 정령"] = {
164190,
},
["Garrison - Attack - Assign Invasion Kill Credit, Stage 2"] = {
164195,
},
["G-14 폭파 로켓 태그"] = {
164196,
},
["Play Client-Side Scene: Weaponizer Brak Leaves"] = {
164199,
},
["Kill Credit Mangled Gronn"] = {
164200,
},
["주둔지부터 탈라도르로 비행"] = {
164201,
164244,
},
["And Justice for Thrall: Play Cinematic in Scenario w/Teleport"] = {
164204,
},
["스랄을 위한 정의: 순간이동 없이 피의 울음소리에서 동영상 재생"] = {
164205,
177082,
},
["And Justice for Thrall: End of Cinematic 02 - Teleport to the Stones of Prophecy"] = {
164208,
},
["엄폐"] = {
164209,
164210,
164211,
272144,
},
["아카니의 선고"] = {
164214,
164215,
164216,
164217,
},
["Garrison - Attack - Assign Invasion Kill Credit, Generic Attack Stage, Sub-boss"] = {
164219,
},
["서리늑대 전투늑대"] = {
164222,
},
["이키쉬의 환영"] = {
164223,
164229,
164230,
},
["50,000 볼트"] = {
164224,
},
["파장의 회오리: 변위"] = {
164252,
},
["Achivement Credit"] = {
164239,
164711,
164737,
176322,
176326,
176328,
178379,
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
415430,
418804,
455604,
1216776,
1271933,
},
["출혈상"] = {
164241,
},
["살아있는 버섯 L1 시각 효과"] = {
164245,
},
["재생하는 버섯 L1 Visual"] = {
164246,
},
["Give Item - Shelly's Report"] = {
164249,
},
["고렌 지하 탈것 소환"] = {
164250,
164333,
164359,
164360,
164361,
170549,
},
["거대한 발로 걷어차기"] = {
164251,
},
["쓰러진 악마"] = {
164256,
164267,
},
["나그란드에서의 일전: 얼라이언스 주둔지에서 나그란드로 비행"] = {
164269,
},
["굴 발구르기"] = {
164270,
},
["마의 전환"] = {
164274,
},
["부서지기 쉬운 껍질"] = {
164275,
},
["상태이상의 수정 소환"] = {
164277,
},
["날카로운 화살 포화"] = {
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
["임무: 타락한 야수 처치"] = {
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
["리벳 전환"] = {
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
["급성장하는 식물"] = {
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
["발차기 대상 지정"] = {
164312,
},
["나그란드에서의 일전: 호드 주둔지에서 나그란드로 비행"] = {
164317,
},
["정밀한 타격"] = {
164323,
},
["세드의 저주"] = {
164329,
},
["고렌 위장복"] = {
164332,
183110,
},
["세드의 저주 효과"] = {
164335,
},
["변위로 순간이동"] = {
164336,
},
["테론고르의 격노"] = {
164338,
},
["지하 굴"] = {
164339,
},
["지옥파괴자 면역"] = {
164344,
},
["Give Item - Perfect Pelts"] = {
164345,
},
["끝없는 증오: 완료 주문"] = {
164346,
},
["부리안 콜파트 소환"] = {
164347,
166725,
},
["살게레이 변장"] = {
164353,
164354,
176568,
176569,
},
["늑대 모피 모으기"] = {
164365,
},
["공허의 부름 완료"] = {
164372,
},
["지옥파쇄자 광선"] = {
164376,
164510,
164511,
},
["Rumble 1"] = {
164377,
},
["수정 운반"] = {
164379,
179875,
250309,
408554,
408568,
},
["수정에 정신 집중"] = {
164381,
},
["_JKL Performance Test"] = {
164383,
},
["주기적인 트리거"] = {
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
227152,
227163,
227552,
232765,
262011,
},
["Globule Cosmetics"] = {
164391,
},
["정신 집중 취소"] = {
164393,
},
["주둔지 수레 짐"] = {
164395,
},
["주둔지 수레 밧줄 왼쪽"] = {
164400,
},
["소환 - 파수병의 영혼"] = {
164401,
164402,
164404,
164405,
},
["워하울 화살 탄막"] = {
164403,
},
["워하울 점화"] = {
164406,
},
["사지절단자의 광기"] = {
164409,
164412,
164413,
164414,
},
["조나의 정의"] = {
164416,
164417,
164418,
164419,
},
["주둔지 수레 밧줄 오른쪽"] = {
164422,
},
["하늘을 나는 배"] = {
164423,
},
["사지절단자의 화톳불"] = {
164424,
164431,
164432,
},
["무모한 도전"] = {
164426,
},
["유린"] = {
164427,
327122,
327879,
332937,
},
["Cosmetic Jump Charge From Water"] = {
164434,
},
["격류의 방울 소환"] = {
164437,
},
["발로 차기"] = {
164440,
184447,
189468,
193853,
268812,
1242533,
},
["정신 집중 방패"] = {
164442,
},
["주둔지 - 조건부 소환 갱신"] = {
164451,
},
["어둠의 권능: 광기"] = {
471800,
},
["고렌 위장복 제거"] = {
164453,
165121,
},
["Wor'gol Area Credit"] = {
164454,
},
["Summon - Qiana Moonshadow - Pale Fight"] = {
164473,
},
["예리한 발톱"] = {
164474,
164600,
},
["날쌘 표범 형상"] = {
164476,
},
["령 소환 전초기지로 비행"] = {
164477,
166580,
},
["부패한 아귀"] = {
164478,
171526,
},
["흑마법사 소환"] = {
164483,
},
["우레망치 발구르기"] = {
164489,
},
["방울 소환"] = {
164490,
383864,
},
["낮잠 시간"] = {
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
["Garrison - Attack - Stage 3 - Exit - Clean Up Units"] = {
164503,
},
["겁에 질림"] = {
164504,
262341,
294931,
294933,
1271282,
1271286,
},
["무릎 꿇고 치유"] = {
164505,
174609,
255727,
272673,
307389,
},
["타르 점액 소환"] = {
164509,
164528,
164529,
164534,
},
["NPC 소환 - 부관 A"] = {
164514,
164516,
},
["NPC 소환 - 부관 B"] = {
164515,
164517,
179716,
},
["NPC 소환 - 듀로탄"] = {
164518,
164519,
},
["NPC 소환 - 오그림"] = {
164520,
164521,
},
["NPC 소환 - 모두 + 점수"] = {
164522,
},
["NPC 소환 - 나룻배"] = {
164523,
164524,
},
["주둔지 - 고렌 뒤로 밀기"] = {
164526,
},
["어둠의 문: 동력 첨탑 N"] = {
164530,
},
["노래하는 칼날"] = {
164532,
164533,
},
["대화 시작"] = {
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
202923,
202938,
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
318288,
318290,
318291,
318292,
325198,
325199,
325200,
334052,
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
431590,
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
1265905,
},
["격류의 분출"] = {
240725,
},
["지옥 손길"] = {
164540,
181321,
1231982,
},
["시험생산용 강철 벌목기 소환"] = {
164544,
},
["Kill Credit - Foreman Zipfizzle"] = {
164548,
},
["게으른 일꾼들: 의욕이 생긴 일꾼 소환"] = {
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
["전자기력 분해"] = {
164563,
},
["군단 관심 지점 화폐 획득 주문"] = {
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
["앙고로쉬 분쇄자 소환"] = {
164591,
},
["바위 화살"] = {
164592,
169730,
213516,
316836,
},
["한셀 헤비핸드 소환"] = {
164599,
164654,
},
["당혹스러운 조랑말"] = {
164601,
},
["아이템 제공"] = {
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
["추종자: 기쁨로봇 8000"] = {
164608,
},
["Bleeding Hollow: Holdout"] = {
164609,
},
["Bleeding Hollow: Trail of Flame"] = {
164611,
},
["추종자: 비비안"] = {
164614,
},
["폭발하는 화염"] = {
167701,
},
["Train"] = {
164620,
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
["Adam's - Test Explosion Spell"] = {
164622,
},
["굴단"] = {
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
["퀴아나 문섀도우 001 소환 (추종자 퀘스트)"] = {
164640,
},
["감염된 물"] = {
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
["루카 소환(추종자 퀘스트)"] = {
164649,
},
["이유우의 형상"] = {
164651,
},
["공성 탄약에 정신 집중"] = {
164652,
},
["Iyu - Abandon"] = {
164653,
},
["지옥불 충돌"] = {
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
},
["지옥 일격"] = {
164656,
219065,
239276,
240151,
240276,
},
["검귀의 명예: 칼날의 란트레서 소환 - 얼라이언스"] = {
164664,
},
["검귀의 명예: 칼날의 란트레서 소환 - 호드"] = {
164666,
},
["칼날첨탑의 현상금 점수"] = {
164668,
},
["은폐장"] = {
164675,
},
["테일린 이벤트"] = {
164677,
},
["Dark Portal: Dwarves Event"] = {
164678,
},
["어둠의 월식"] = {
164685,
164704,
164974,
},
["파멸탄"] = {
164687,
164688,
173846,
},
["테일린 이벤트 플래그"] = {
164691,
},
["Trigger Thaelin"] = {
164692,
},
["달의 룬 1"] = {
164693,
},
["달의 룬 2"] = {
164695,
},
["달의 룬 3"] = {
164696,
},
["아킨둔의 분노"] = {
164703,
},
["리아드린의 격노"] = {
164707,
164708,
},
["맹독 덩굴"] = {
164712,
},
["Cosmetic Roots"] = {
164715,
},
["Cancel Brittle Bark"] = {
164718,
},
["돌 껍질 취소"] = {
164719,
},
["부상당한 대원"] = {
164720,
},
["채광 및 무두질 +3"] = {
164722,
},
["분쇄된 소중한 조각"] = {
164738,
},
["구르는 담즙"] = {
164740,
164741,
},
["담즙 지꺼기"] = {
164744,
164745,
},
["썩은 고기 먹기"] = {
164746,
},
["뒤틀린 황천 떠나기"] = {
164747,
},
["내장 토하기"] = {
164750,
},
["경화로 순간이동"] = {
164751,
},
["미사용"] = {
164752,
316284,
317988,
319936,
319939,
325023,
1214189,
1224591,
},
["썩은내 화살"] = {
164756,
164757,
1289334,
1292018,
},
["화염의 충격"] = {
164760,
164762,
},
["화쇄류 포화"] = {
164777,
164779,
},
["화염의 폭발"] = {
164783,
164785,
},
["네이팜"] = {
164788,
164789,
280140,
},
["드워프 소환"] = {
164799,
},
["인간 소환"] = {
164800,
},
["판다렌 소환"] = {
164801,
},
["고르그론드 덩굴손"] = {
164806,
},
["복제로 순간이동"] = {
164810,
},
["검은바위 포탑"] = {
164813,
167682,
},
["대상에게 석궁 쏘기"] = {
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
["키메라 소환"] = {
164824,
},
["대상에게 활 쏘기"] = {
164826,
},
["바닥에 석궁 쏘기"] = {
164827,
},
["Summon Flavor Orc"] = {
164829,
},
["Taxi: Frostfire Garrison to Anchorite's Rise, Shadowmoon Valley"] = {
164831,
},
["추종자: 랑가리 칼리야"] = {
164832,
},
["꽃송이 집중 포화"] = {
165113,
},
["유혈의 울음"] = {
164835,
},
["잔인한 짓이기기"] = {
164837,
447429,
447439,
447443,
},
["강화된 눈부신 빛"] = {
164838,
},
["가시 돋친 올가미"] = {
164839,
171134,
},
["정의의 도끼"] = {
164840,
},
["이리둔 보호막"] = {
164853,
},
["오우거 도약"] = {
164854,
},
["생존주의자"] = {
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
["25X Alliance Currency Turn-in"] = {
164864,
166484,
167122,
167125,
},
["Scene: The Mother Lode"] = {
164865,
},
["오우거 착지"] = {
164868,
},
["Bleeding Hollow Altar FX"] = {
164869,
},
["Bleeding Hollow Hulk Channel FX"] = {
164871,
},
["테로카르 갈퀴 경비병"] = {
164873,
164874,
164876,
},
["Bleeding Hollow: Eye of Kilrogg"] = {
164877,
},
["꽃송이 폭풍"] = {
164878,
175194,
175195,
},
["회전하는 소용돌이"] = {
164880,
},
["고렌 알 발사"] = {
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
["맹렬한 바람 토템 소환"] = {
164896,
},
["어둠사냥꾼 우캄베 소환"] = {
164898,
165056,
},
["재스퍼 펠 소환"] = {
164900,
165060,
},
["장창 들고 있음"] = {
164902,
},
["Transform: Enslaved Outcast"] = {
164905,
},
["불길 돌진"] = {
164906,
164908,
},
["공허의 습격"] = {
251034,
408422,
408425,
1263484,
1263492,
},
["요동치는 충격"] = {
164915,
164917,
164918,
},
["구덩이"] = {
164924,
164926,
164927,
273125,
1226550,
1226576,
},
["진흙 구덩이"] = {
164939,
164940,
164942,
},
["탁한 폭풍"] = {
164944,
164945,
164946,
164948,
},
["대지의 화살"] = {
164951,
164952,
164953,
409016,
},
["Rumble 3 (Impact)"] = {
164954,
},
["차량 탑승/유지 소환"] = {
164968,
},
["여관"] = {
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
["교역소"] = {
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
["재빠른 비행"] = {
164995,
},
["Garrison - Force Banter - Guard - Danger"] = {
165005,
},
["입상 주입"] = {
165007,
},
["추종자: 연금술사 앙크라"] = {
165012,
},
["살아있는 액체 생성"] = {
165014,
165015,
},
["거미 사체 들고 있음"] = {
165016,
},
["차량 타기 취소"] = {
165018,
},
["문양: 폭풍"] = {
165020,
},
["소형포 소환"] = {
165022,
},
["환영 입상 소환"] = {
165025,
165107,
},
["환영 입상 설치"] = {
165026,
},
["Dummy Aura - See Qiana Moonshadow (Follower Mission Turn In)"] = {
165027,
},
["Cancel Dummy Aura - See Qiana Moonshadow (Follower Mission Turn In)"] = {
165028,
},
["마라아드 호위"] = {
165032,
},
["변신: 사로잡힌 추방자"] = {
165033,
},
["두뇌 빙결"] = {
165035,
205423,
},
["Sha of Pride Bonus Loot"] = {
165037,
},
["Thok the Bloodthirsty Bonus Loot"] = {
165047,
},
["Kilrogg Reveal Phase Aura"] = {
165052,
},
["위상 오라 취소"] = {
165053,
},
["어둠의 흡수"] = {
165059,
245442,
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
["어린 초원발굽 엘레크 구슬리기"] = {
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
["슬픈 엘레크"] = {
165081,
},
["Close Personal Phase"] = {
165084,
230147,
},
["이유우 등장"] = {
165087,
},
["얼어붙은 성소"] = {
165090,
},
["축성된"] = {
165092,
},
["Decimatus Transform"] = {
165095,
},
["오우거의 착지"] = {
165096,
},
["Debug - Garrison - Remove Need, Ground Target"] = {
165104,
},
["그론 오른발에 묶인 사슬"] = {
165105,
},
["그론 왼발에 묶인 사슬"] = {
165106,
},
["그론 왼팔에 묶인 사슬"] = {
165108,
},
["그론 오른팔에 묶인 사슬"] = {
165109,
},
["SMV - Garrison - Alliance - Bind"] = {
165111,
},
["떠도는 영혼 허수아비"] = {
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
["끌어당기는 덩굴"] = {
165124,
165125,
165130,
},
["수정 운반 정지"] = {
165126,
},
["크롱의 저주"] = {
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
["용에게 물고기 던지기"] = {
165153,
},
["[DNT] Cosmetic - Heart State"] = {
165155,
},
["New Babies: Quest Completion Dummy Event to Digrem"] = {
165156,
},
["원소의 왕좌로 순간이동"] = {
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
["유령의 조화"] = {
165170,
},
["유령 안개"] = {
165171,
165235,
165801,
165869,
},
["얼라이언스 승리의 종소리"] = {
165174,
},
["호드 승리의 종소리"] = {
165176,
},
["구근 속으로"] = {
165177,
},
["공허의 가장자리"] = {
166128,
},
["갈기갈기"] = {
165180,
},
["광석 수집"] = {
165184,
},
["온전한 광석"] = {
165186,
},
["하타루의 수정 가동"] = {
165187,
},
["Debug - Garrison - Push Advert - Attack Enemy (short)"] = {
165188,
},
["Debug - Garrison - Suppress Advert - Attack Enemy"] = {
165189,
},
["코를로크의 저주"] = {
165192,
},
["촉수 당기기"] = {
165198,
319456,
},
["Tugging Tendril - Death"] = {
165200,
},
["방향상실의 비명"] = {
165203,
220060,
1252805,
},
["하타루의 수정 미사일"] = {
165205,
},
["물고기 깨물기"] = {
165207,
},
["하타루의 수정 미사일 충격"] = {
165212,
},
["격노한 식물"] = {
169486,
},
["건축가 소환"] = {
165214,
},
["Force Current Target to Ride Me"] = {
165217,
},
["결속의 환영"] = {
165218,
},
["돌 파괴자"] = {
165220,
165224,
405219,
405225,
405286,
1288484,
1288533,
1288538,
1289092,
1289153,
1289154,
1302772,
1310371,
},
["끓어오르는 주입"] = {
165223,
},
["그론추적자의 창"] = {
165228,
},
["아래로 던지기"] = {
165845,
1253998,
},
["추종자: 연금술사 앙크라 - 얼라이언스"] = {
165229,
},
["여관주인 소환"] = {
165240,
300542,
},
["Summon - Khadgar (Opens Portal)"] = {
165242,
},
["광기의 눈길"] = {
165486,
165647,
165664,
272635,
272653,
},
["우리 사이에 피어난 버섯"] = {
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
["병약한 아지언 히드라 소환"] = {
165256,
},
["사슬 광선"] = {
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
1256390,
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
["에펙시스 포탑 소환"] = {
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
["그리핀 소환"] = {
165301,
199492,
199691,
252838,
259988,
262018,
262048,
277166,
322432,
332912,
},
["연구: 한밤 잉크"] = {
165304,
},
["Hemet's Happy Hunting Grounds: Hemet Throws Bottle"] = {
165311,
},
["Cosmetic Void Missile"] = {
165316,
165317,
},
["대지로 공격"] = {
165318,
165322,
},
["희미하게 빛나는 새끼 나방"] = {
165319,
},
["폭풍 바람"] = {
165329,
373526,
384099,
385484,
385644,
386872,
389266,
},
["아이템 - 전사 T17 무기 4P 보너스"] = {
165336,
},
["아이템 - 전사 T17 분노 2P 보너스"] = {
165337,
},
["아이템 - 전사 T17 방어 2P 보너스"] = {
165338,
},
["방패의 대가"] = {
165340,
},
["아이템 - 전사 T17 무기 2P 보너스"] = {
165345,
},
["용 수면"] = {
165347,
385656,
},
["헤멧의 맥주통"] = {
165348,
},
["아이템 - 전사 T17 분노 4P 보너스"] = {
165349,
},
["분노의 원동력"] = {
165350,
},
["아이템 - 전사 T17 방어 4P 보너스"] = {
165351,
},
["아이템 - 수도사 T17 양조 4P 보너스"] = {
165352,
},
["아이템 - 수도사 T17 양조 2P 보너스"] = {
165353,
},
["동물적 반사 신경"] = {
165356,
},
["꿰뚫는 회오리"] = {
165371,
165373,
165384,
165385,
},
["방어 시스템 트리거 오라"] = {
165382,
},
["황천의 광기"] = {
165388,
},
["포 작동"] = {
165401,
},
["아이템 - 수도사 T17 풍운 4P 보너스"] = {
165402,
},
["아이템 - 수도사 T17 풍운 2P 보너스"] = {
165403,
},
["아이템 - 수도사 T17 운무 2P 보너스"] = {
165404,
},
["아이템 - 드루이드 T17 수호 2P 보너스"] = {
165410,
},
["비전 변형물"] = {
165412,
165413,
441959,
452865,
1225561,
1227776,
},
["동물 가져오기"] = {
165417,
},
["특수대지로 비무장"] = {
165420,
},
["아이템 - 드루이드 T17 수호 4P 보너스"] = {
165423,
},
["어둠 생성"] = {
165428,
296844,
297007,
},
["소환 - 빛망울의 탈부크"] = {
165429,
},
["아이템 - 드루이드 T17 야성 2P 보너스"] = {
165431,
},
["아이템 - 드루이드 T17 야성 4P 보너스"] = {
165432,
},
["아이템 - 드루이드 T17 조화 2P 보너스"] = {
165433,
},
["크아라에게 돌아감"] = {
165434,
},
["그림자 결합"] = {
165435,
165436,
},
["아이템 - 드루이드 T17 회복 2P 보너스"] = {
165437,
},
["아이템 - 성기사 T17 신성 2P 보너스"] = {
165438,
},
["아이템 - 성기사 T17 징벌 4P 보너스"] = {
165439,
},
["아이템 - 성기사 T17 징벌 2P 보너스"] = {
165440,
},
["아이템 - 성기사 T17 보호 2P 보너스"] = {
165446,
},
["아이템 - 흑마법사 T17 고통 2P 보너스"] = {
165448,
},
["아이템 - 흑마법사 T17 고통 4P 보너스"] = {
165449,
},
["아이템 - 흑마법사 T17 악마 2P 보너스"] = {
165450,
},
["아이템 - 흑마법사 T17 악마 4P 보너스"] = {
165451,
},
["아이템 - 흑마법사 T17 파괴 4P 보너스"] = {
165452,
},
["아이템 - 흑마법사 T17 파괴 2P 보너스"] = {
165455,
},
["연구: 사자의 잉크"] = {
165456,
},
["아이템 - 마법사 T17 화염 2P 보너스"] = {
165458,
},
["아이템 - 마법사 T17 화염 4P 보너스"] = {
165459,
},
["연구: 비취불꽃 잉크"] = {
165460,
},
["연구: 하늘빛 잉크"] = {
165461,
},
["연구: 희미하게 빛나는 잉크"] = {
165463,
},
["연구: 에테르 잉크"] = {
165464,
},
["연구: 바다의 잉크"] = {
165465,
},
["연구: 흑갈색 잉크"] = {
165466,
},
["연구: 꿈의 잉크"] = {
165467,
},
["아이템 - 마법사 T17 냉기 4P 보너스"] = {
165469,
},
["아이템 - 마법사 T17 냉기 2P 보너스"] = {
165470,
},
["아이템 - 마법사 T17 비전 2P 보너스"] = {
165475,
},
["아이템 - 마법사 T17 비전 4P 보너스"] = {
165476,
},
["아이템 - 도적 T17 전투 4P 보너스"] = {
165478,
},
["아이템 - 도적 T17 전투 2P 보너스"] = {
165480,
},
["아이템 - 도적 T17 잠행 2P 보너스"] = {
165482,
},
["극적 연출"] = {
165483,
},
["Sleep Powder Visual"] = {
165489,
},
["Warm Up Defense of Karabor Scenario"] = {
165490,
},
["고속 기어"] = {
165491,
177292,
280115,
},
["렉사르 소환"] = {
165492,
165493,
166696,
166703,
167374,
167375,
168957,
220816,
284457,
285773,
285775,
460247,
},
["The Might of the Alliance: Launch Nagrand 6.0 Finale Scenario"] = {
165499,
},
["The Might of the Alliance: Spin Up Scenario"] = {
165500,
},
["재생하는 애주름버섯"] = {
165504,
},
["분노의 발톱"] = {
165506,
165507,
178703,
268739,
268741,
456255,
},
["빠른 칼놀림"] = {
165509,
},
["웃는 해골"] = {
165512,
},
["아이템 - 도적 T17 잠행 4P 보너스"] = {
165514,
},
["아이템 - 도적 T17 암살 2P 보너스"] = {
165516,
},
["아이템 - 사냥꾼 T17 야수 전문화 2P 보너스"] = {
165517,
},
["아이템 - 사냥꾼 T17 야수 전문화 4P 보너스"] = {
165518,
},
["아이템 - 사냥꾼 T17 사격 2P 보너스"] = {
165519,
},
["The Might of the Horde: Spin Up Scenario"] = {
165522,
},
["아이템 - 사냥꾼 T17 사격 4P 보너스"] = {
165525,
},
["The Might of the Horde: Launch Nagrand 6.0 Finale Scenario"] = {
165529,
},
["치명타 및 극대화"] = {
165532,
165533,
},
["부상당한 파수병"] = {
165538,
},
["아이템 - 사냥꾼 T17 생존 2P 보너스"] = {
165544,
},
["아이템 - 사냥꾼 T17 생존 4P 보너스"] = {
165545,
},
["아이템 - 죽음의 기사 T17 냉기2P 보너스"] = {
165547,
},
["발굽 후려차기"] = {
165548,
374137,
},
["투기장 탈출"] = {
165549,
},
["The Might of the Alliance: Speak with Vindicator Yrel Kill Credit"] = {
165550,
},
["The Might of the Horde: Speak with Durotan Kill Credit"] = {
165552,
},
["살균제"] = {
165560,
},
["다시 타기 타이머"] = {
165563,
},
["연구: 달빛 잉크"] = {
165564,
},
["마크루라 죽지 않음"] = {
165565,
},
["뒷걸음질"] = {
165566,
},
["도약 발차기"] = {
165567,
},
["아이템 - 죽음의 기사 T17 냉기 4P 보너스"] = {
165568,
},
["아이템 - 죽음의 기사 T17 혈기 4P 보너스"] = {
165571,
},
["돼지갈비 다시 타기"] = {
165572,
},
["아이템 - 죽음의 기사 T17 부정 4P 보너스"] = {
165574,
},
["아이템 - 죽음의 기사 T17 부정 2P 보너스"] = {
165575,
},
["아이템 - 주술사 T17 복원 2P 보너스"] = {
165576,
},
["아이템 - 주술사 T17 정기 2P 보너스"] = {
165577,
},
["아이템 - 주술사 T17 정기 4P 보너스"] = {
165580,
},
["Quest Complete - Ping the Zealot"] = {
165582,
},
["병영 소환"] = {
165588,
},
["무기고 소환"] = {
165590,
},
["Trigger Biting Flurry"] = {
165592,
},
["악몽 소환"] = {
165593,
168891,
200687,
322283,
322284,
322285,
344437,
344441,
},
["악몽 폭발"] = {
184029,
214711,
332930,
332931,
},
["환영 입상 복제된 환영"] = {
165596,
},
["Illusion Effigy Area Trigger"] = {
165597,
},
["Trigger Iron Charge"] = {
165598,
},
["추격 가속 효과"] = {
165599,
},
["1단계 특성 잠금 해제"] = {
165600,
},
["Cosmetic - Mayor Nurg's Shredder Fungus"] = {
165602,
},
["아이템 - 주술사 T17 고양 2P 보너스"] = {
165605,
},
["태양 주입"] = {
165606,
171503,
305930,
},
["공허 융합"] = {
165607,
},
["Kill Credit - Iron Demolisher"] = {
165608,
},
["아이템 - 주술사 T17 고양 4P 보너스"] = {
165610,
},
["나이엘 소환"] = {
165612,
},
["아이템 - 사제 T17 수양 2P 보너스"] = {
165614,
},
["경비병 1 소환"] = {
165615,
},
["경비병 2 소환"] = {
165616,
},
["경비병 3 소환"] = {
165617,
},
["진균 괴물 소환"] = {
165619,
},
["아이템 - 사제 T17 신성 2P 보너스"] = {
165621,
},
["Garrison - Attack - Victory - Horde - High"] = {
165624,
},
["Test Skybox"] = {
165626,
},
["주둔지 - 공격 - 승리 소리 (음악) - 호드"] = {
165627,
},
["아이템 - 사제 T17 암흑 2P 보너스"] = {
165628,
},
["아이템 - 사제 T17 암흑 4P 보너스"] = {
165629,
},
["말라다르와 퀴아나 입장"] = {
165632,
},
["리아드린과 올린 입장"] = {
165633,
},
["아이템 - 전사 WoD PvP 무기 2P 보너스"] = {
165636,
},
["수정 공격"] = {
165637,
1263828,
1285687,
},
["아이템 - 전사 WoD PvP 분노 2P 보너스"] = {
165639,
},
["아이템 - 전사 WoD PvP 방어 2P 보너스"] = {
165641,
},
["돼지갈비 처치"] = {
165643,
},
["지뢰밭 설치"] = {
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
["그림자 섬"] = {
165660,
},
["희생의 서약"] = {
175555,
175556,
175900,
320004,
320005,
},
["돼지갈비 타기"] = {
165665,
},
["비전 방패"] = {
1232707,
1232711,
1232720,
1234422,
1234423,
},
["결합하는 영혼"] = {
165668,
},
["아이템 - 전사 WoD 전사 4P 보너스"] = {
165670,
},
["불안정한 대지"] = {
344503,
394847,
403207,
403212,
426920,
},
["공허의 괴수 토템"] = {
165689,
},
["부상당한 대원 소환"] = {
165690,
},
["아이템 - 수도사 WoD PvP 양조 2P 보너스"] = {
165691,
},
["향상된 감각"] = {
165692,
221752,
252162,
252270,
1257852,
},
["부상당한 대원 소환 강제 시전"] = {
165693,
},
["공허의 괴수"] = {
165694,
},
["Void Totem Maintain Summon"] = {
165695,
},
["아이템 - 수도사 WoD PvP 운무 4P 보너스"] = {
165697,
},
["아이템 - 드루이드 WoD PvP 야성 4P 보너스"] = {
165698,
},
["유혈"] = {
165699,
206473,
207690,
255299,
274977,
292348,
321530,
321538,
323020,
323043,
341440,
344941,
372474,
383154,
1272099,
1301217,
1301224,
1301232,
1301662,
1301663,
1307526,
1307529,
1307530,
},
["아이템 - 드루이드 WoD PvP 조화 2P 보너스"] = {
165701,
},
["Debug - Garrison - Remove Need, Hotspot (Run)"] = {
165706,
},
["아이템 - 드루이드 WoD PvP 회복 4P 보너스"] = {
165707,
},
["악에물든 고대정령"] = {
165710,
},
["Garrison - Attack - Goren Spawn in, Pre-"] = {
165716,
},
["전쟁 기계를 없애라: 강철 호드 전쟁 기계 소환 - 호드"] = {
165724,
},
["Garrison - Attack - Goren Spawn in, Pre-, Attack Guard"] = {
165727,
},
["추종자: 울부짖는 카즈"] = {
165729,
},
["제련 폭풍"] = {
165756,
165759,
166649,
},
["시체 일으키기"] = {
165765,
202319,
202326,
202330,
202333,
202413,
227659,
228620,
},
["끝없는 탐식의 룬"] = {
165794,
},
["주둔지 - 공격 - 우두머리 인트로 소리 - Breakers"] = {
165789,
},
["Garrison - Attack - Boss Intro Sound - minions -  Breakers"] = {
165790,
},
["공허와 소통"] = {
1248050,
1248055,
1262475,
},
["차르 의식"] = {
165795,
},
["Give Ritual Participant Quest Credit"] = {
165799,
},
["텔라아리 탈부크"] = {
165803,
},
["면상강타 소환"] = {
165805,
172365,
172380,
},
["공허의 폭풍"] = {
244925,
426819,
427353,
427354,
},
["무기 강화"] = {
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
249920,
346564,
},
["소각자"] = {
165813,
165829,
464149,
464163,
464164,
467821,
1221385,
},
["부정한 장막"] = {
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
["꿰뚫는 덩굴"] = {
165839,
},
["검투사의 분별력"] = {
165844,
181201,
344883,
365043,
396081,
1307761,
1317188,
},
["바람 구속 주문"] = {
165859,
},
["공격 준비 완료"] = {
165860,
373076,
},
["Turog Area Trigger"] = {
165861,
},
["투기장 미리보기"] = {
165862,
},
["디오노르 소환"] = {
165863,
},
["쓸려남"] = {
165865,
165868,
},
["다리 파괴"] = {
165867,
},
["소환할 동료 선택"] = {
165872,
},
["불러오기"] = {
165873,
},
["연발 공허의 화살"] = {
1239451,
},
["Abandon \"Flame On\""] = {
165882,
},
["Summon - Alliance Marine 001"] = {
165883,
},
["아이템 - 성기사 WoD PvP 징벌 2P 보너스"] = {
165886,
},
["정의로운 결단"] = {
165889,
},
["Summon - Alliance Marine 002"] = {
165890,
},
["Summon - Alliance Marine 003"] = {
165891,
},
["아롱버섯 오라"] = {
165892,
},
["Summon - Alliance Marine 004"] = {
165893,
},
["Summon - Alliance Marine 005"] = {
165894,
},
["아이템 - 성기사 WoD PvP 징벌 4P 보너스"] = {
165895,
165905,
},
["높은망치의 강인함"] = {
165898,
},
["생명의 근원"] = {
165899,
},
["엘룬의 위장"] = {
165900,
},
["잔혹"] = {
165901,
188010,
198114,
1292193,
},
["대지종말의 강타"] = {
165907,
},
["대지를 가르는 충격"] = {
165908,
},
["즉시 개인 위상 소환 해제"] = {
165910,
172128,
173046,
177800,
},
["신리의 오라"] = {
165916,
},
["강화하고, 처치한다"] = {
165918,
},
["세 개의 태양"] = {
165919,
},
["강화물 제거 (전방)"] = {
165928,
},
["Test Camera Shake Spell 1"] = {
165931,
},
["고블린 로켓"] = {
165932,
287847,
289280,
},
["대지파괴 격돌"] = {
165934,
165935,
166174,
166175,
},
["고블린 로켓 착륙"] = {
165936,
},
["Test Camera Shake Spell"] = {
165937,
165938,
},
["강화물 시각 효과 - 포크 - 광선 (주둔지)"] = {
165940,
},
["Powerup Visual - Fork - Find Valid Fork Targets (garrison), parent"] = {
165941,
},
["강화물 시각 효과 - 포크 (주둔지)"] = {
165948,
178732,
178733,
},
["설치됨"] = {
165949,
},
["깊은 뿌리"] = {
165950,
206852,
233755,
287610,
},
["깊은 뿌리 취소"] = {
165953,
},
["고블린 로켓 활성화"] = {
165955,
},
["Jump to Powerup (Get Target) - Fork, Long, (garrison)"] = {
165958,
},
["아이템 - 흑마법사 WoD PvP 악마 4P 보너스"] = {
165967,
},
["악마의 분노"] = {
474197,
1223533,
},
["Event - AO - PRIMITIVE - Jump to Powerup  (garrison) cooldown"] = {
165969,
},
["아이템 - 흑마법사 WoD PvP 파괴 4P 보너스"] = {
165970,
189209,
},
["염력 발사"] = {
165971,
},
["고블린 유령퇴치기 광선"] = {
165972,
},
["Magical Flying Cat"] = {
165974,
},
["마르고크의 전망대 차원문 시작"] = {
165975,
},
["아이템 - 마법사 WoD PvP 화염 2P 보너스"] = {
165977,
},
["염력 분쇄"] = {
165978,
},
["킴지의 비행기"] = {
165982,
166065,
},
["비행선 타기"] = {
165984,
183067,
},
["Powerup - Area Trigger - Generic - OnSpawn (garrison)"] = {
165987,
},
["포자 파괴"] = {
165989,
},
["불길의 흔적 시각 효과(대형)"] = {
165991,
},
["Cancel Trail of Flame Visual"] = {
165993,
},
["아이템 - 도적 WoD PvP 2P 보너스"] = {
165995,
},
["오우거 룬 마법진"] = {
165998,
},
["염력 보주"] = {
166000,
166069,
},
["아이템 - 사냥꾼 WoD PvP 2P 보너스"] = {
166005,
},
["토템? 그게 뭔가요? 먹는 건가요?"] = {
166007,
},
["마르고크의 전망대 차원문 종료"] = {
166011,
},
["아이템 - 사냥꾼 WoD PvP 생존 4P 보너스"] = {
166012,
},
["거름이 됨"] = {
166019,
},
["아이템 - 죽음의 기사 WoD PvP 2P 보너스"] = {
166020,
},
["병독의 일격"] = {
166021,
},
["Flaming Boomspark (Cosmetic)"] = {
166023,
},
["10X Horde Currency Turn-in"] = {
166025,
},
["Burninator Explodes (Cosmetic)"] = {
166026,
},
["공허의 반짝임"] = {
166027,
},
["부숴라!"] = {
166031,
},
["Shatter Ground Visuals"] = {
166042,
},
["Garrison - Construct - Power Up Control Visual"] = {
166043,
},
["보물 지도: 어둠달 골짜기"] = {
166046,
},
["보물 지도: 고르그론드"] = {
166047,
},
["보물 지도: 탈라도르"] = {
166048,
},
["보물 지도: 아라크 첨탑"] = {
166049,
},
["보물 지도: 나그란드"] = {
166050,
170685,
},
["보물 지도: 타나안 밀림"] = {
166051,
},
["비행기에서 뛰어내리기"] = {
166053,
},
["추종자: 무두장이 골드메인"] = {
166054,
},
["Moss Filler"] = {
166055,
},
["아이템 - 죽음의 기사 WoD PvP 냉기4P 보너스"] = {
166056,
},
["로켓 발사 지원"] = {
166058,
},
["Summon Maraad (Blasted Lands Boss Fight)"] = {
166059,
},
["아이템 - 죽음의 기사 WoD PvP 부정 4P 보너스"] = {
166061,
},
["저승사자"] = {
166062,
408376,
},
["아이템 - 주술사 드레노어의 전쟁군주 PvP 복원 4P 보너스"] = {
166063,
},
["페인트브러시"] = {
166067,
294174,
},
["킴지의 비행기 - 리벳"] = {
166068,
},
["원정팀 소환"] = {
166072,
},
["Summon Away Team (Reverse Cast)"] = {
166073,
},
["신호기 설치 중"] = {
1259434,
},
["작동하는 강철 벌목기 소환 취소"] = {
166076,
},
["글라이더 활성화"] = {
166083,
166091,
},
["폭풍의 복수"] = {
166093,
166114,
423839,
460194,
464271,
},
["왕좌 밑으로 순간이동"] = {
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
["아이템 - 주술사 드레노어의 전쟁군주 PvP 정기 4P 보너스"] = {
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
["고대의 집중력"] = {
166100,
},
["Cromaug Dead - General Trigger 10"] = {
166101,
},
["A- Check if Viziers Dead (Cromaug)"] = {
166102,
},
["아이템 - 주술사 드레노어의 전쟁군주 PvP 고양 2P 보너스"] = {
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
["망원경 사용"] = {
166109,
263113,
287602,
287612,
},
["추종자: 기술병 로뮬"] = {
166111,
},
["Powerup Visual - Fork - Beams (garrison), While Moving"] = {
166112,
},
["추종자: 피오나"] = {
166113,
},
["Powerup Visual - Fork - (garrison), Track State, NOT moving"] = {
166115,
},
["추종자: 기드윈 골드브레이즈"] = {
166116,
},
["추종자: 타레나 선스트라이크"] = {
166117,
},
["A- 장로 사망 여부 확인(크로마우그)"] = {
166119,
},
["Cosmetic - Fiery Explosion + Nova"] = {
166124,
},
["소환 웅덩이 강화"] = {
166125,
},
["추종자: 루우나"] = {
166126,
},
["추종자: 셸리 햄비"] = {
166127,
},
["공 들고 있음"] = {
166129,
376312,
377111,
396319,
},
["추종자: 수습 기술병 안드렌"] = {
166130,
},
["구획 제거"] = {
166131,
},
["장애물 돌파"] = {
166132,
295224,
295237,
},
["Cosmetic - Knockdown"] = {
166134,
166447,
},
["추종자: 랑가리 첼"] = {
166135,
},
["추종자: 구원자 오날라"] = {
166136,
},
["고대 진주엄니 엘레크"] = {
166137,
},
["눈부신 광채"] = {
166140,
309398,
316996,
},
["추종자: 룰칸"] = {
166141,
},
["주문 상호작용 (해방)"] = {
166144,
},
["불타는 차르"] = {
166146,
},
["도살자"] = {
166147,
166148,
},
["Summon Khaano 1"] = {
166151,
},
["강화물 변환: 도약 (주둔지)"] = {
166152,
},
["강화물 변환: 질주 (주둔지)"] = {
166154,
},
["강화물 변환: 치유 (주둔지)"] = {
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
["추종자: 연금술사 아바사"] = {
166167,
},
["마력 수송관 후유증"] = {
166169,
},
["Ritual of Binding: Play Scene - Into the Underpale"] = {
166190,
},
["레샤드 환영"] = {
166203,
},
["오그론 바위"] = {
166206,
166208,
166209,
},
["환영 분쇄"] = {
166212,
},
["포로 해방"] = {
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
1249239,
1259069,
1264901,
},
["Bloodmaul Kill Credit"] = {
166215,
166217,
166258,
167102,
},
["Happy Early Arena Phase Time"] = {
166216,
},
["피망치 괴롭히기"] = {
166220,
166222,
},
["신록지기 정신 집중"] = {
166228,
},
["신록지기 태양"] = {
166229,
166231,
},
["배우 조종기 소환"] = {
166235,
166236,
166237,
},
["Zipline Stalker Visuals"] = {
166239,
},
["어둠땅 지역 상태"] = {
166240,
},
["개인 위상"] = {
348194,
},
["유물 운반"] = {
166244,
363845,
411075,
411077,
},
["5X Alliance 01 Currency Turn-in"] = {
166246,
},
["100X Alliance Currency Turn-in"] = {
166247,
166485,
167123,
167126,
177613,
},
["루우나 포기"] = {
166248,
},
["Carry Relic Bunny"] = {
166249,
},
["영혼분쇄기 차원문"] = {
166250,
},
["공세 이벤트 소멸"] = {
166257,
},
["Send Event - Inn Greeting"] = {
166287,
},
["광포한 물기"] = {
166290,
1251539,
},
["태양신봉자 검은갈퀴 소환"] = {
166297,
},
["Cancel All Targeting Auras"] = {
166299,
},
["빛나는 날개"] = {
166300,
},
["시간 때우기"] = {
166302,
},
["찬란한 칼날"] = {
166303,
166311,
166327,
166332,
166344,
166345,
},
["엑토 숨결 소환"] = {
166307,
},
["심령체 출현"] = {
166308,
166309,
},
["특성 잠금 해제"] = {
166315,
},
["강화물 변환: 포크 (주둔지)"] = {
166316,
},
["Powerup Visual - Fork - (garrison), Track Stage, moving"] = {
166318,
},
["차원문 아래 점수"] = {
166319,
},
["영혼분쇄기 화살"] = {
166320,
166321,
},
["영혼분쇄기 상태"] = {
166325,
},
["[INTERNAL] - Destroy Toxin Barrel"] = {
166326,
},
["검색"] = {
166330,
},
["물결 생성"] = {
166333,
},
["Free Gul'dan Credit"] = {
166334,
},
["초갈 트리거"] = {
166337,
},
["마나 폭탄 폭발 점수"] = {
166343,
},
["피뽑는 물어뜯기"] = {
166347,
166348,
330443,
330445,
},
["주둔지 - 공격 - 수호병 전투 무시 효과"] = {
166349,
},
["멀리 정찰하기"] = {
166350,
},
["주둔지 - 공격 - 강제 수호병 전투 무시 효과 시전"] = {
166351,
},
["영혼강탈자"] = {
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
["죽은 심장에서 카노 소환"] = {
166365,
173161,
175849,
},
["상급 무기 수정"] = {
166367,
},
["파멸철로 보급품"] = {
166368,
166370,
},
["카노 소환 최종장"] = {
166383,
},
["Phase Transition Pet Saver"] = {
166384,
},
["벌집 줍기"] = {
166386,
},
["복제의 권능"] = {
166389,
},
["복제 업적"] = {
166391,
},
["Free Cho'gall Credit"] = {
166392,
},
["Free Teron'gor Credit"] = {
166393,
},
["죽음 묻기"] = {
166394,
},
["공세 이벤트: 레샤드 소환"] = {
166395,
},
["비전 공세"] = {
1219700,
},
["어둠의 문: 동력 첨탑 S"] = {
166402,
},
["Force Item: The Saga of Terokk"] = {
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
["카드가 대화"] = {
166416,
},
["Grommash Conversation"] = {
166417,
},
["경화 강화"] = {
166418,
},
["룬"] = {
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
["독기의 일격"] = {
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
["경화 룬 가동"] = {
166429,
},
["Advert (Horde)"] = {
166431,
},
["Debug - Garrison - Push Need , Fras' Need"] = {
166433,
},
["뒤틀린 창"] = {
166436,
166440,
},
["Cancel No NPC Damage Below 45-90%"] = {
166438,
166439,
},
["타락한 성전사"] = {
166441,
333117,
},
["억제 유물"] = {
166444,
},
["Summon Taxi Raven Mother - Master"] = {
166450,
},
["Gul'dan's Souls Visual"] = {
166453,
},
["요정용 소환 전초기지로 비행"] = {
166454,
},
["시스의 비밀: 레샤드 소환"] = {
166455,
},
["의심의 폭풍"] = {
166456,
166458,
},
["Weapontrail - Warrior - Fury"] = {
166457,
},
["설치 중"] = {
166459,
166470,
167920,
169448,
169449,
184593,
184604,
184605,
237764,
265138,
291162,
291555,
441766,
},
["악의 만개"] = {
166461,
166462,
},
["까마귀예언자 야영지로 귀환"] = {
166471,
},
["증오의 결정체 소환"] = {
166472,
},
["정신 고치"] = {
166474,
},
["우글로크의 얼음 무덤"] = {
166480,
178346,
},
["무효화의 룬 강화"] = {
166482,
},
["5X Alliance 02 Currency Turn-in"] = {
166483,
},
["메아리 사냥꾼: 레샤드 소환"] = {
166486,
},
["공포의 존재"] = {
166495,
166496,
288915,
313273,
},
["지옥 오라"] = {
166497,
},
["Flag Tracking Quest - Enavra Varandi"] = {
166501,
},
["Cosmetic Ogre Sword"] = {
166506,
},
["채석장으로!"] = {
166511,
169259,
},
["경기장으로!"] = {
166512,
169258,
},
["평화 공물 전달"] = {
166515,
},
["그림자 회동: 레샤드 소환"] = {
166521,
},
["덩굴 절단하기"] = {
166522,
170025,
361589,
},
["그림자 회동: 퍼시 소환"] = {
166527,
},
["불에 구운 바퀴 과자"] = {
166532,
166684,
},
["쥐 꼬치"] = {
166536,
},
["수레 (얼라이언스)"] = {
166537,
},
["수레 (호드)"] = {
166538,
},
["지옥 감옥"] = {
166539,
184955,
204605,
204607,
204631,
226405,
},
["불에 그슬린 멧돼지 고기"] = {
166540,
166687,
},
["Garrison - Push Advert - Narrative - Guard Gather"] = {
166541,
},
["그림자 회동: 이스카르 소환"] = {
166548,
},
["첨탑 전투 포기"] = {
166549,
},
["그림자 회동: 라스토크 소환"] = {
166552,
},
["그림자 회동: 쿠라 소환"] = {
166553,
},
["시체먹기 반복"] = {
166556,
},
["자동 추적!"] = {
166559,
166561,
293480,
293599,
},
["Leeroy Jenkins w/ Devout Shoulders"] = {
166563,
},
["에나브라 소환"] = {
166576,
},
["까마귀예언자 수행사제 소환"] = {
166577,
168216,
168249,
},
["마력 깃든 광석 운반"] = {
166579,
},
["소환사의 탈것 타기"] = {
166581,
168344,
},
["치명적 적막함"] = {
166587,
},
["톱니모양의 나뭇잎"] = {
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
["거센 바람"] = {
166603,
262647,
262652,
384744,
},
["가시 회오리"] = {
166605,
},
["용암 정신 집중"] = {
166622,
166816,
},
["풋내기 병사"] = {
166626,
},
["메아리 사냥꾼: 퍼시 소환"] = {
166630,
},
["용해식 충격 방지기"] = {
166634,
},
["아이템 - 드루이드 T17 야성 4P 보너스 운용 효과"] = {
166639,
},
["어둠달의 운명"] = {
166644,
},
["Garrison - Attack - Terrified Townie1 - Current Target"] = {
166645,
},
["공세 이벤트: 퍼시 소환"] = {
166647,
},
["피망치 상자"] = {
166648,
},
["악마의 보루 방패"] = {
166650,
},
["주둔지 - 겁먹은 NPC"] = {
166651,
},
["수정 파괴"] = {
166653,
167628,
182678,
259135,
273986,
315146,
322362,
352836,
},
["주둔지 - 겁먹은 NPC, 초소"] = {
166654,
},
["비행 바위"] = {
166656,
166667,
},
["시스의 비밀: 퍼시 소환"] = {
166657,
},
["질긴 덩굴"] = {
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
["아이템 주기 -스트럼너의 칼"] = {
166666,
},
["전조의 카드"] = {
166669,
},
["The Others: Arbiter Khan Gossip Kill Credit"] = {
166671,
},
["소크레타르 변신"] = {
166672,
},
["한손 무기 근접 공격"] = {
166674,
},
["아이템 - 드루이드 T17 조화 4P 보너스"] = {
166677,
},
["우두머리가 아니면 오류 발생"] = {
166678,
},
["Garrison - Push Advert - Terrified Townie, Follow"] = {
166681,
},
["절인 쥐 꼬치"] = {
166686,
},
["허가받은 로켓"] = {
166688,
},
["허가받은 탄환"] = {
166689,
},
["허가받은 수류탄"] = {
166690,
},
["악마의 균열"] = {
166692,
},
["결정타"] = {
166693,
166695,
166845,
166993,
166994,
177698,
185838,
194142,
207753,
285193,
332630,
1233013,
1252994,
},
["Elevator Sound Trigger"] = {
166694,
},
["너덜너덜한 마법책 낱장"] = {
166697,
},
["Debug - Garrison - Terrified Townie2"] = {
166699,
},
["\"Build your Barracks\" - Backup"] = {
166700,
},
["오타르의 위상"] = {
166705,
},
["Finale Kill Credit 1 [INTERNAL ONLY]"] = {
166709,
},
["Finale Kill Credit 2 [INTERNAL ONLY]"] = {
166710,
},
["광석 던지기"] = {
166711,
174877,
433285,
453857,
},
["Debug - Garrison - Terrified Townie1 Random Townie"] = {
166713,
},
["배부른 개구리 소환"] = {
166718,
},
["살아있는 유기체"] = {
166719,
},
["얼어붙은 비"] = {
166723,
166913,
},
["주둔지 - 모험 아이콘 추가 - 겁먹은 주민"] = {
166724,
},
["울부짖는 칼날"] = {
166740,
166743,
166762,
167076,
167077,
167078,
167080,
168590,
168591,
168592,
1230223,
},
["Ping Burrian Coalpart"] = {
166741,
166747,
166763,
},
["Cosmetic Ogre Hammer"] = {
166742,
},
["새끼 감추기"] = {
166745,
},
["Summon - Horde Marine 001"] = {
166746,
},
["강화물 변환: 보호막 (주둔지)"] = {
166750,
},
["비전꽃"] = {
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
["피의 회전베기"] = {
166767,
273316,
348385,
},
["Debug - Garrison - Terrified Townie3 (Following Player)"] = {
166775,
},
["적법한 전언"] = {
166780,
},
["얼라이언스 경주차"] = {
166784,
236928,
},
["갈퀴부리"] = {
166786,
},
["산들바람"] = {
166789,
176265,
177139,
},
["갈퀴부리 소환"] = {
166790,
},
["비밀 가득한 자매 위상"] = {
166791,
},
["갈퀴부리가 새끼를 부름"] = {
166792,
166793,
166807,
},
["영구 죽은 척하기 (불탐)"] = {
166794,
301208,
301421,
301422,
302713,
},
["살아있는 바람 수집"] = {
166798,
},
["새끼 사랑"] = {
166808,
},
["고대 검귀 소환"] = {
166809,
},
["폭탄 투하 분신"] = {
166810,
},
["바람 걸음"] = {
166812,
166841,
166842,
175362,
175367,
175368,
},
["마의 자취"] = {
166814,
},
["호드 경주차"] = {
166819,
236920,
},
["사슬 속박"] = {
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
["악마 추적 취소"] = {
166834,
},
["Summon Thrall (Blasted Lands Boss Fight)"] = {
166843,
},
["Finish Line (Horde)"] = {
166851,
},
["상자 운반 중 (드워프 남성)"] = {
166852,
},
["껍질 벗기기"] = {
166853,
166857,
166858,
},
["Arena Teleport: In"] = {
166854,
},
["낚싯대 잡기"] = {
166856,
167103,
},
["불고르 사망 관중 소리"] = {
166860,
},
["Kargath Dies Crowd Sound"] = {
166861,
},
["내면의 악마"] = {
201471,
202387,
202388,
225198,
242951,
253765,
267216,
272176,
272178,
272182,
279917,
337549,
337550,
389693,
390137,
390139,
390145,
},
["왕좌에 노분도 소환"] = {
166863,
},
["구원자 노분도가 뒤를 따르고 있습니다."] = {
166870,
},
["신비한 불안정성"] = {
390661,
},
["정신 광선"] = {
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
["Permanent Feign Death (Lasered)"] = {
166880,
166883,
166884,
},
["아이템 - 도적 T17 암살 4P 보너스"] = {
166886,
},
["테로크 Ch. I 위상"] = {
166888,
},
["왕좌에 드렉타르 소환"] = {
166890,
},
["기생충 주입"] = {
166891,
},
["뼈를 가르는 분노"] = {
166898,
},
["날카로운 회전 표창"] = {
166904,
166907,
166908,
176625,
176626,
176627,
176630,
},
["마비의 탄환"] = {
166906,
260749,
},
["야만"] = {
166917,
166918,
207872,
},
["보이지 않는 화산"] = {
166919,
},
["까마귀 어미 카알루 소환 - 까마귀예언자 1"] = {
166921,
},
["까마귀 어미 카알루 소환 - 까마귀예언자 2"] = {
166922,
},
["까마귀 어미 카알루 소환"] = {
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
["때묻은 강철 동전"] = {
166937,
},
["까마귀 어미 카알루 소환 - 까마귀예언자 3"] = {
166931,
},
["전투 찬가"] = {
166932,
},
["활기의 바람"] = {
166938,
},
["Dummy Aura - See Rexxar Quest Giver 002(Darktide Roost)"] = {
166964,
},
["살펴보는 중..."] = {
166966,
282953,
282954,
282955,
},
["새벽의 정원 근처"] = {
166967,
},
["Cancel Dummy Aura - Dummy Aura - See Rexxar Quest Giver 002"] = {
166970,
},
["다중 주문 발동 - 어둠파도 보금자리 - 퀘스트 수락 - Q34450 (라일라크 구출)"] = {
166974,
},
["사나운 강풍"] = {
1299561,
1299626,
1299628,
1303627,
},
["령 소환 (어둠파도 보금자리 꼭대기로 타고 가기)"] = {
166983,
},
["물 속의 공포 소환"] = {
166987,
},
["Nuke Picker"] = {
166989,
},
["음산한 존재"] = {
167010,
},
["족쇄 열쇠"] = {
297413,
},
["소름끼치는 깃발"] = {
167024,
167025,
167026,
},
["폭발성 폭풍"] = {
167028,
167029,
167031,
167032,
},
["Cosmetic Void Storm Missile"] = {
167033,
},
["마법사 왕 생성"] = {
167047,
},
["투기장 도입 대화"] = {
167052,
},
["불고르 패배 대화"] = {
167059,
},
["낮은 자세의 암습"] = {
167063,
167064,
167066,
167067,
},
["이중 돌진"] = {
167065,
},
["고대의 강타"] = {
167068,
},
["뒤틀린 숨결"] = {
167071,
},
["Cho'gall Escapes Explosion"] = {
167073,
},
["초갈 대화 이탈"] = {
167074,
},
["Void Cosmetics"] = {
167081,
},
["공허의 돌 오라 취소"] = {
167083,
},
["영구 죽은 척하기 (추적 불가) (기절 안 함)"] = {
167084,
},
["Shadow Hunter Kajassa: 1H Melee Instakill"] = {
167099,
},
["Shadow Hunter Kajassa: 2H Melee Instakill"] = {
167101,
},
["뼈 으깨기"] = {
167107,
259532,
394869,
394886,
},
["고대정령 시체 불태우기"] = {
167108,
170769,
},
["거대한 충돌"] = {
167110,
167111,
},
["비행 경로: 어둠달 주둔지에서 어둠달 골짜기의 어둠파도 보금자리"] = {
167114,
},
["트릭시 웰드블라스트 소환"] = {
167116,
167154,
167160,
},
["딜버트 팅커토스 소환"] = {
167117,
167173,
167174,
167175,
},
["5X Alliance 03 Currency Turn-in"] = {
167121,
},
["5X Alliance 04 Currency Turn-in"] = {
167124,
},
["작은 공허의 반짝임"] = {
167127,
},
["갈퀴대왕의 전투: 시작"] = {
167128,
},
["윙윙거리는 광기"] = {
167130,
},
["여왕을 지켜라!"] = {
167136,
167137,
},
["갈퀴대왕의 전투"] = {
167138,
},
["갈퀴대왕: 탈것 소환"] = {
167140,
},
["뒤에서 기습 당함!"] = {
167142,
},
["광선 기계장치 확인"] = {
167144,
},
["비행 경로: 서리불꽃 주둔지에서 어둠달 골짜기의 어둠파도 보금자리"] = {
167149,
},
["아즈카 소환"] = {
167157,
},
["갈퀴대왕: 출구 순간이동"] = {
167162,
},
["Summon Client-Side Scene: Crows"] = {
167163,
},
["지진 태클"] = {
167164,
},
["Summon Conversation Bunny"] = {
167166,
},
["Control Point Credit"] = {
167168,
168792,
},
["태양여울로 순간이동"] = {
167169,
},
["태양여울 야만전사 소환"] = {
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
["올바르: 일꾼 동기 부여"] = {
167189,
},
["아이템 - 죽음의 기사 T17 혈기 2P 보너스"] = {
167192,
},
["기지로 돌아가기!"] = {
167193,
169295,
},
["폭풍 정신 집중"] = {
167196,
289437,
301493,
470205,
},
["덩굴 기르기"] = {
167197,
},
["수력 작렬"] = {
289472,
289478,
},
["정령의 집중"] = {
167205,
},
["약간 노란색 화살"] = {
167209,
1225181,
},
["최종: 호드 배"] = {
167212,
},
["최종: 얼라이언스 배"] = {
167213,
},
["추종자: 브루토"] = {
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
["추종자: 투사 밴댐"] = {
167225,
},
["브루토 소환"] = {
167226,
},
["Zaela - General Trigger 4 to Passengers"] = {
167228,
},
["Chain - Base to Neck"] = {
167235,
},
["Tunnel Trigger"] = {
167236,
},
["허수아비 오라 - 셸리 햄비 확인 (퀘스트 완료 - 가시 왕좌의 게임)"] = {
167238,
},
["다리 사격"] = {
167240,
},
["Cancel Dummy Aura - See Shelly Hamby"] = {
167243,
},
["투사 밴댐 소환"] = {
167245,
},
["저주받은 영혼"] = {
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
["쇠갈고리"] = {
167255,
},
["Test Axis State"] = {
167256,
},
["Garrison - Attack - Terrified Townie in Tow"] = {
167258,
},
["플린트 섀도모어 소환"] = {
167263,
},
["Kill Credit: Saw Warlord's Meeting"] = {
167265,
},
["격퇴자"] = {
167269,
168988,
},
["묵직한 일격"] = {
167272,
168989,
278213,
},
["선혈꽃잎 소환"] = {
167274,
},
["신리의 영혼"] = {
167275,
},
["탈부크 수호자"] = {
167276,
},
["Debug Facing"] = {
167278,
},
["무모한 공격"] = {
167287,
360947,
360948,
},
["뒤로 순간이동"] = {
167288,
},
["이키쉬 우리 소환"] = {
167289,
},
["Abandon Teleport"] = {
167292,
290257,
},
["Debug - Garrison - Bunny - Safe Location"] = {
167297,
},
["전방으로 발사"] = {
167299,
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
["백 대 일 - 전투원 소환"] = {
167314,
},
["호드 기지 방어 성공"] = {
167315,
167425,
},
["테로크의 멸망: 시작"] = {
167316,
},
["테로크의 화신: 시작"] = {
167317,
},
["폭탄 투하 - 점령 지점 대상 1"] = {
167320,
},
["폭탄 투하 - 점령 지점 대상 2"] = {
167321,
},
["폭탄 투하 - 점령 지점 대상 3"] = {
167322,
},
["폭탄 투하 - 점령 지점 대상 4"] = {
167323,
},
["폭탄 투하 - 점령 지점 대상 5"] = {
167324,
},
["폭탄 투하 - 점령 지점 대상 6"] = {
167325,
},
["전초기지에서 암흑의 저항까지 비행"] = {
167328,
167360,
},
["바람송곳니 물어뜯기"] = {
167334,
},
["투사 돌진"] = {
167331,
},
["테로크의 몰락"] = {
167333,
},
["테로크의 멸망: 탈 것 소환"] = {
167335,
},
["Kill Credit: Tanaan Gates"] = {
167337,
},
["하얀 바다 소환"] = {
167338,
},
["노상강도 소환"] = {
167339,
167340,
},
["약화 가스"] = {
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
["용암 수액괴물 소환"] = {
167372,
167376,
167377,
167378,
},
["허수아비 일격"] = {
167381,
},
["어둠 순찰자 벨로나라 소환"] = {
167382,
176056,
176074,
},
["훌다 섀도우블레이드 소환"] = {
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
["마그마이어의 피조물 소환"] = {
167386,
167387,
167388,
},
["마그마이어의 피조물의 피조물 소환"] = {
167391,
167393,
167396,
},
["그을림"] = {
167398,
193209,
195188,
253018,
413904,
464538,
467454,
},
["앞차기"] = {
167404,
},
["테로크의 멸망: 저주받음으로 변신"] = {
167408,
},
["유연성 강화 효과"] = {
167409,
},
["카드가의 수호"] = {
167410,
167421,
167459,
167461,
},
["시한 장치"] = {
167413,
419132,
},
["절단기"] = {
167416,
},
["지층 내려치기"] = {
167417,
388211,
418121,
1264503,
},
["카쟈사 소환"] = {
167418,
},
["소환 총괄"] = {
167419,
},
["전율의 포효"] = {
167427,
240577,
},
["향 추가"] = {
167443,
},
["향 추가됨"] = {
167444,
},
["향"] = {
167448,
198730,
290725,
397747,
},
["Fail - Krika Says Random Failure Text"] = {
167450,
},
["실패 오라"] = {
167451,
217247,
},
["향 점수"] = {
167452,
},
["테로크의 멸망: 어둠"] = {
167454,
},
["암흑폭발"] = {
1242075,
1242076,
},
["Cosmetic - Void Explosion Self"] = {
167460,
},
["Trigger Rokhan"] = {
167464,
},
["파괴자 대포"] = {
167467,
167468,
},
["신성한 두루마리 읽기"] = {
167475,
167476,
167745,
},
["신성한 두루마리 선택"] = {
167481,
},
["Scroll Credit"] = {
167482,
},
["신성한 깃털 던지기"] = {
167488,
167489,
},
["신성한 깃털"] = {
167490,
},
["Feathers Credit"] = {
167491,
},
["축복받은 물 추가"] = {
167493,
},
["축복받은 물 추가됨"] = {
167494,
},
["축복받은 물 점수"] = {
167495,
},
["축복받은 물"] = {
167496,
},
["Speak with Grimjaw Credit"] = {
167500,
},
["Play Client-Side Scene: Mangled Gronn"] = {
167506,
},
["크릭카 소환"] = {
167507,
},
["Play Client-Side Scene: Mangled Gronn Quest Credit"] = {
167509,
},
["크릭카 소환 강제 시전"] = {
167511,
},
["Play Client-Side Scene: Mangled Gronn Cancel"] = {
167512,
},
["모든 능력 잠금 해제"] = {
167517,
167518,
168021,
},
["라일라크 덫"] = {
167520,
},
["으스러진 손 소환"] = {
167521,
},
["갈퀴대왕의 명령"] = {
167522,
},
["피의 보주 효과"] = {
167540,
},
["나무 운반 중"] = {
167542,
186005,
349048,
},
["고리 풀기"] = {
167545,
},
["Force Cast - Summon Greblin Fastfizzle (Quest Giver)"] = {
167546,
},
["테로크의 멸망: 리디크 배우 소환"] = {
167548,
},
["제단 순간이동"] = {
167550,
},
["피눈물 수정구 정신집중"] = {
167551,
},
["피눈물 제단 효과(세로)"] = {
167552,
},
["뼈 발견"] = {
167557,
},
["어둠 베기"] = {
212028,
457502,
1311941,
},
["고문의 독"] = {
167565,
167566,
167728,
168589,
168606,
},
["위풍당당한 보라부리"] = {
167568,
},
["부상당한 엘레크"] = {
167570,
},
["서리질풍 집중석"] = {
167572,
},
["비집어 열기"] = {
167573,
},
["테로크의 멸망: 갈퀴 경비병 소환"] = {
167574,
},
["General Trigger 1 to Rexxar"] = {
167575,
},
["영혼의 숲에 있는 드렉타르 소환"] = {
167578,
167579,
},
["카알루 소환"] = {
167580,
168579,
174120,
},
["카알루 소환 강제 시전"] = {
167581,
},
["원시의 울부짖음"] = {
167583,
},
["과열 강타"] = {
167589,
},
["거칠게 밀기"] = {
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
["Blade Fist Amputation"] = {
167593,
167613,
177400,
},
["분쇄의 발톱"] = {
167597,
314618,
316598,
455543,
},
["Garrison - Attack - Stage 3 - End Scenario Stage"] = {
167601,
},
["기계절단기 5000 탑승"] = {
167608,
},
["Garrison - Push Need - Lumberjack Exit"] = {
167612,
},
["연금술사의 가마솥 - 고르그론드 파리지옥"] = {
167617,
},
["사투"] = {
167624,
167751,
167776,
},
["피의 깃털"] = {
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
["파멸철로 나가기"] = {
167638,
167639,
167644,
167645,
},
["쐐기 폭발"] = {
167642,
},
["추종자: 블루크"] = {
167643,
},
["뽑혀나는 깃털"] = {
167647,
167648,
167649,
},
["정령의 황폐"] = {
167652,
167653,
167654,
},
["앉아 있는 동안 수면"] = {
167659,
279653,
},
["파멸철로"] = {
167663,
167665,
174943,
174944,
387368,
387369,
},
["어둠파도 저지"] = {
167673,
},
["아이템 - 사제 T17 신성 4P 보너스"] = {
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
["아이템 - 사제 T17 수양 4P 보너스"] = {
167694,
},
["또렷한 생각"] = {
167695,
},
["아이템 - 성기사 T17 신성 4P 보너스"] = {
167697,
},
["Hansel Event Flag"] = {
167698,
},
["아이템 - 주술사 T17 복원 4P 보너스"] = {
167702,
},
["정령의 조화"] = {
167703,
},
["Trigger Hansel"] = {
167704,
},
["Garrison - Walla Generator - Tavern"] = {
167705,
},
["태양 복사열"] = {
167708,
},
["Garrison - Walla Generator - Get NPC Density"] = {
167713,
},
["아이템 - 드루이드 T17 회복 4P 보너스"] = {
167714,
},
["자연의 지혜"] = {
167715,
177794,
},
["츠지의 인도"] = {
167717,
},
["아이템 - 수도사 T17 운무 4P 보너스"] = {
167718,
},
["돌덩이"] = {
167720,
226230,
},
["장전된 덫"] = {
167733,
},
["부상당함!"] = {
167734,
172200,
},
["5X Horde 04 Currency Turn-in"] = {
167735,
},
["25X Horde 04 Currency Turn-in"] = {
167736,
},
["100X Horde 04 Currency Turn-in"] = {
167737,
},
["이글거리는 오라"] = {
167738,
167739,
},
["아이템 - 성기사 T17 보호 4P 보너스"] = {
167740,
},
["빛의 수호자"] = {
167742,
196437,
196463,
},
["축복받은 물 증기"] = {
167744,
},
["앞으로의 아군: 장면 점멸"] = {
167747,
},
["얼라이언스 승리"] = {
167748,
177783,
},
["호드 승리"] = {
167749,
177782,
},
["대형 돌 운반 중"] = {
167754,
},
["선혈의 중독자"] = {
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
["카드가 도입부 시작"] = {
167768,
},
["타나안으로 순간이동"] = {
167771,
},
["Garrison - Standard Bearer - Set New Spot"] = {
167773,
},
["눈부신 폭발"] = {
167774,
},
["Garrison - Standard Bearer - Set New Spot (interact spell)"] = {
167778,
},
["Garrison - Standard Bearer - Horde (self)"] = {
167779,
},
["오우거 색안경"] = {
167780,
},
["Painting Visual"] = {
167790,
},
["싹쓸바람 칼날"] = {
167791,
},
["5X Horde 03 Currency Turn-in"] = {
167793,
},
["25X Horde 03 Currency Turn-in"] = {
167794,
},
["100X Horde 03 Currency Turn-in"] = {
167795,
},
["5X Horde 02 Currency Turn-in"] = {
167796,
},
["25X Horde 02 Currency Turn-in"] = {
167797,
},
["100X Horde 02 Currency Turn-in"] = {
167798,
},
["5X Horde 01 Currency Turn-in"] = {
167799,
},
["25X Horde 01 Currency Turn-in"] = {
167800,
},
["100X Horde 01 Currency Turn-in"] = {
167801,
},
["서슬등 멧돼지 소환"] = {
167802,
},
["Jennica Visual"] = {
167804,
},
["벨로나라 소환"] = {
167805,
},
["안락사"] = {
167806,
171961,
},
["Ping Boss for Jump Charge"] = {
167813,
},
["아즈카 블레이드퓨리"] = {
167816,
},
["훌다르 소환"] = {
167818,
},
["오우거 무기 칼집"] = {
167820,
},
["아쉬란으로 통하는 차원문"] = {
167821,
167840,
},
["고렌 고기 먹는 중"] = {
167829,
167836,
},
["영혼 수정 파괴"] = {
167832,
},
["최면 고글"] = {
167833,
},
["고르그론드로 통하는 차원문"] = {
167835,
373516,
},
["토르모크 추종자 퀘스트 허락"] = {
167837,
},
["추종자: 고위 백인대장 토르모크"] = {
167843,
},
["비행 경로: 어둠달 주둔지에서 나그란드의 부서진 벼랑"] = {
167848,
},
["전투새 강화"] = {
167849,
167850,
167851,
167852,
167853,
},
["개체 틀"] = {
167854,
177684,
244310,
},
["Garrison - Standard Bearer Loc Aura"] = {
167858,
},
["탈라도르로 통하는 차원문"] = {
167859,
},
["나그란드로 통하는 차원문"] = {
167861,
1223329,
},
["대지약탈자 토그"] = {
167863,
},
["Garrison - Set Ignmore Combat"] = {
167864,
},
["노략질"] = {
167874,
167875,
167876,
427300,
},
["사슬 끌기"] = {
167879,
167880,
167881,
172860,
176287,
252070,
410299,
},
["Garrison - Attack - Stage 3 - Begin Scenario Timer"] = {
167886,
},
["Blackrock: Arming Prisoners (A)"] = {
167887,
},
["카드가 소규모 애니메이션"] = {
167890,
},
["카드가 대규모 애니메이션"] = {
167891,
},
["주둔지 목재 찾기"] = {
167898,
167924,
},
["파괴된 영혼"] = {
340784,
344919,
},
["애드 소환 해제"] = {
167900,
},
["테로크의 멸망: 긴 어둠"] = {
167901,
},
["지옥 불길 억제"] = {
167909,
},
["크발디르 대형 선박"] = {
230464,
230491,
},
["수습 벌목"] = {
167911,
167946,
},
["악마의 고서"] = {
167916,
176538,
176543,
176545,
176546,
},
["그런트 전투원 소환"] = {
167918,
167939,
},
["Ping Combatant Summoner"] = {
167919,
},
["소환된 전투원 처치"] = {
167921,
273037,
365893,
},
["달인의 동굴: 퀘스트 수락"] = {
167925,
},
["딱, 철컥!"] = {
167929,
167933,
169163,
169164,
169441,
169443,
169444,
182829,
},
["기병대 전투원 소환"] = {
167930,
167938,
},
["가치 있는 그릇: 위상 오라"] = {
167934,
},
["호머 소환"] = {
167936,
169166,
169168,
},
["토미 조 소환"] = {
167937,
169167,
169169,
},
["배송 시작"] = {
167940,
},
["가치 있는 그릇: 순간이동"] = {
167941,
},
["Cosmetic - Ogre LavaPillar Impact Base (scale x3.00)"] = {
167943,
},
["숙련 벌목"] = {
167947,
},
["연구: 전쟁결속사의 잉크"] = {
167950,
},
["고통받는 영혼 사망"] = {
167951,
},
["Peon Axe Visual"] = {
167957,
},
["백 대 일: 중앙으로 순간이동"] = {
167960,
},
["호드 나무꾼 소환"] = {
167961,
168043,
168200,
170206,
170501,
},
["진영 나무꾼 채집가 소환"] = {
167962,
167970,
168202,
170162,
170499,
},
["조기 함몰 위상 시간"] = {
167963,
},
["가시나무 덤불"] = {
167966,
167967,
177497,
},
["황금별"] = {
167971,
},
["벌목꾼의 밧줄"] = {
167972,
167974,
},
["매복 지역"] = {
167973,
},
["불안정한 전차 상부"] = {
167976,
},
["톱날검"] = {
167978,
},
["아라코아 저지"] = {
167990,
},
["난입 이벤트 후 대화"] = {
167991,
},
["구원자 모모르 호출"] = {
167995,
},
["테로크의 화신: 탈 것 소환"] = {
167996,
},
["어둠사냥꾼 카쟈사 호출"] = {
167997,
},
["기계작업장 화염방사기"] = {
168000,
},
["전쟁노래의 힘"] = {
168008,
168620,
},
["화살 뭉치"] = {
168012,
},
["Summon Windswept Raven Mother - Master"] = {
168022,
},
["Pinchwhistle Gearworks Flamethrower - Master (ELP)"] = {
168024,
},
["벌목왕의 배낭"] = {
168026,
170069,
},
["벌목왕의 톱칼"] = {
168028,
},
["불타는 도전"] = {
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
["Cosmetic - HoldRifle and Kneel and Shoot"] = {
168048,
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
["샨고의 암흑의 축복"] = {
168063,
},
["Cosmetic - Shoot B"] = {
168064,
},
["영웅 소환"] = {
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
["파열의 외침"] = {
168085,
},
["혹사당함"] = {
168088,
239661,
1243947,
},
["비전 방벽"] = {
192933,
384046,
385965,
462881,
},
["파쇄 폭탄"] = {
168097,
},
["포자 소각 지역 트리거"] = {
168100,
},
["불안한 울음소리"] = {
168104,
196543,
255899,
},
["2단계 특성 잠금 해제"] = {
168109,
},
["3단계 특성 잠금 해제"] = {
168110,
},
["4단계 특성 잠금 해제"] = {
168111,
},
["5단계 특성 잠금 해제"] = {
168113,
},
["6단계 특성 잠금 해제"] = {
168114,
},
["주둔지 건설"] = {
168116,
},
["Cosmetic - Emote Eat (Bread)"] = {
168117,
},
["OLD - Restore Dionor"] = {
168119,
},
["열쇠 획득"] = {
168122,
233981,
320109,
},
["네이팜 방사기"] = {
168127,
},
["수정대장장이 지팡이"] = {
168130,
},
["테로크의 화신"] = {
168131,
174708,
177490,
},
["단계 설정"] = {
168136,
271820,
},
["테로크의 화신: 소환 해제 위상 인공지능"] = {
168140,
178794,
},
["레벨 설정"] = {
168245,
},
["레벨 증가"] = {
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
["호박 운반"] = {
168166,
172879,
246693,
},
["그론 강타"] = {
168167,
168227,
},
["자신 소환 해제"] = {
168169,
168649,
414068,
},
["Cosmetic - Dionor Spawning FX"] = {
168170,
},
["박쥐"] = {
168171,
168173,
189823,
},
["Arena Credit"] = {
168182,
},
["트리거 돌진"] = {
168185,
},
["자루 운반"] = {
168189,
370753,
},
["디오노르 부활 중"] = {
168190,
},
["Grave Visual"] = {
168193,
},
["강령술사 정신 집중"] = {
168194,
},
["호박 운반 2"] = {
168195,
},
["강령술사 화살 정신 집중"] = {
168196,
},
["비행 경로: 서리불꽃 주둔지에서 나그란드의 부서진 벼랑"] = {
168209,
},
["도약 대상 소환"] = {
168211,
},
["로켓 연료"] = {
168225,
194021,
},
["부러진 날개"] = {
168230,
},
["전리품 주기"] = {
168231,
288513,
291208,
297222,
297226,
297263,
319986,
319988,
319989,
327197,
357674,
357675,
357681,
368570,
368575,
368589,
374076,
377468,
377515,
377571,
377721,
377757,
377905,
1232106,
},
["강철 사슬"] = {
168251,
168252,
179753,
312080,
},
["당기는 중"] = {
168254,
168256,
254149,
254166,
313684,
345892,
345964,
462615,
464746,
468294,
468295,
1270894,
},
["Ogre Raise Visual"] = {
168260,
},
["천둥날 신호"] = {
168262,
},
["천둥날 주기적 신호"] = {
168263,
},
["Garrison - Attack - Victory - Horde - Medium"] = {
168265,
},
["Garrison - Attack - Victory - Horde - Low"] = {
168266,
},
["잊힌 감시자 작동"] = {
168267,
},
["장식용 정신 집중"] = {
168271,
},
["잊혀진 피조물"] = {
168272,
168276,
},
["Summoned Dionor Perma FX"] = {
168277,
},
["카르가스 마법부여 소리"] = {
168278,
},
["잊힌 집중기 활성화"] = {
168281,
},
["수행사제 신호"] = {
168282,
},
["공중 부양 돌진"] = {
168283,
},
["Trinket Visual"] = {
168285,
},
["테로크의 화신: 카르가스의 살인"] = {
168287,
170424,
170439,
},
["Archaeology Template Spell"] = {
168289,
},
["송곳니 자국이 난 서리늑대 도끼"] = {
168290,
},
["서리늑대 선조의 공예품"] = {
168291,
},
["늑대가죽 눈덧신"] = {
168292,
},
["전쟁노래꾼의 북"] = {
168293,
},
["울부짖는 의식용 악기"] = {
168294,
},
["전쟁노래 부족 기념창"] = {
168295,
},
["금속작업꾼의 망치"] = {
168296,
},
["정령 풀무"] = {
168297,
},
["검은바위 면도칼"] = {
168298,
},
["무거운 절단 도끼"] = {
168299,
},
["갈고리 단검"] = {
168300,
},
["미늘박힌 낚싯바늘"] = {
168301,
},
["단지 안의 굳어버린 눈"] = {
168302,
},
["의식용 문신 바늘"] = {
168303,
},
["금이 간 상아 우상"] = {
168304,
},
["선조의 부적"] = {
168305,
},
["이글기름 병"] = {
168306,
},
["그론 이빨 목걸이"] = {
168307,
},
["심판의 날 예언"] = {
168308,
},
["돌망치 계승석"] = {
168309,
},
["돌 수갑"] = {
168310,
},
["그림 문자 조각"] = {
168312,
},
["검투사의 방패"] = {
168313,
},
["막자 사발"] = {
168314,
},
["눈먼 하르군의 눈"] = {
168315,
},
["돌 틀니"] = {
168316,
},
["라일라크 고삐"] = {
168317,
},
["황실 판결문"] = {
168318,
},
["마술사 왕의 발가락 반지"] = {
168319,
},
["전쟁망치 족장의 전쟁망치"] = {
168320,
},
["꿈흡입기"] = {
168321,
},
["법령 두루마리"] = {
168323,
},
["태양 보주"] = {
168324,
1254326,
1254353,
},
["해시계"] = {
168325,
},
["갈퀴사제 가면"] = {
168326,
},
["추방자의 꿈흡입기"] = {
168327,
},
["에펙시스 수정"] = {
168328,
},
["에펙시스 성각문양"] = {
168329,
},
["에펙시스 두루마리"] = {
168330,
},
["테로크의 부리파쇄기"] = {
168331,
},
["아그라 늑대 정령"] = {
168340,
},
["\"하늘공포\" 개인 배달 시스템"] = {
168342,
},
["마시멜로 굽기"] = {
168346,
260079,
1294726,
},
["벌목 습득 취소"] = {
168353,
},
["거미줄에 휘감김"] = {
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
372044,
374104,
374503,
},
["물고기 떨어뜨리기"] = {
168359,
202097,
202103,
214112,
},
["로켓 도약 발사"] = {
168363,
270199,
296383,
404215,
},
["낚은 물고기"] = {
168364,
373490,
373537,
},
["비르쿠스 소환"] = {
168365,
177446,
},
["광란의 폭탄"] = {
168367,
},
["야수 감시터에 도착"] = {
168368,
},
["깊은밤의 발톱"] = {
168369,
168371,
168372,
},
["움켜쥐는 덩굴"] = {
168375,
168376,
168377,
168378,
},
["포식자의 엄니"] = {
168392,
},
["소형 폭풍우"] = {
168393,
},
["Cosmetic - Alpha State 0%"] = {
168396,
272648,
305449,
},
["테로크의 화신: 입상으로 변신"] = {
168397,
},
["속사 조준"] = {
168398,
},
["광전사 도약"] = {
168400,
168964,
168970,
},
["Passive Zone Aura"] = {
168405,
312313,
},
["로봇 싸움닭"] = {
168496,
168508,
},
["호드 마구간: 작업장으로 전환 03"] = {
168411,
},
["정찰병"] = {
168413,
400562,
},
["파수병"] = {
168414,
},
["정예근위병"] = {
168416,
},
["하급기사"] = {
168417,
},
["기사"] = {
168418,
},
["상급기사"] = {
168419,
},
["기사대장"] = {
168420,
},
["기사단장"] = {
168421,
},
["부사령관"] = {
168422,
168439,
},
["사령관"] = {
168423,
168440,
243231,
},
["작전사령관"] = {
168424,
},
["야전사령관"] = {
168425,
},
["최고사령관"] = {
168426,
},
["도시 수호자"] = {
168427,
168428,
168444,
},
["척후병"] = {
168430,
},
["그런트"] = {
168431,
},
["수호병"] = {
168432,
},
["정예수호병"] = {
168433,
},
["하급투사"] = {
168434,
},
["투사"] = {
168435,
},
["용사"] = {
168437,
},
["백인대장"] = {
168438,
},
["전투사령관"] = {
168441,
},
["장군"] = {
168442,
1221234,
1238125,
1259734,
},
["대장군"] = {
168443,
},
["호드 작업장: 마구간으로 전환 03"] = {
168445,
},
["얼라이언스 마구간: 작업장으로 전환 03"] = {
168449,
},
["얼라이언스 작업장: 마구간으로 전환 03"] = {
168452,
},
["부서진 방어구"] = {
168460,
},
["강철 호드 낙하기 충돌 소환"] = {
168461,
168462,
},
["강철 호드 척후병 소환"] = {
168463,
168464,
},
["물고기 잡기"] = {
168465,
293714,
293771,
300924,
345056,
391129,
1295441,
1310280,
1310292,
},
["고대의 광기"] = {
168468,
},
["Garrison - Force Banter - Guard - Danger - Cone - Get Guard"] = {
168483,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 4 Enter]"] = {
168485,
},
["멀고 먼 고향"] = {
168487,
168499,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 2 Wave 1 Killed] Breakers"] = {
168488,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 3 Intro] Breakers"] = {
168490,
},
["폭발 트리거"] = {
168494,
194040,
},
["몸통"] = {
168498,
419778,
419781,
419783,
419784,
420069,
420070,
420071,
},
["주둔지 건물 건설 과정 건너뛰기 테스트"] = {
168505,
},
["고대 유물"] = {
168506,
176722,
1281397,
1281398,
},
["목재 제품 생성"] = {
168507,
169082,
},
["낚시 미끼 교체"] = {
168510,
169212,
},
["비행 완료"] = {
168512,
232863,
232864,
},
["포탑 발사"] = {
203192,
},
["Test Sentry Turret"] = {
168519,
},
["창조자의 인내"] = {
168520,
},
["목재 만들기 +05"] = {
168523,
},
["목재 만들기 +10"] = {
168524,
},
["목재 만들기 +20"] = {
168525,
},
["강제 폭발"] = {
168528,
},
["Summon Ka'alu the Raven Mother - Reshad"] = {
168530,
168567,
},
["특화: 정기 과부하"] = {
168534,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 2 Wave 2 Killed] Primals"] = {
168546,
},
["경비 포탑"] = {
168549,
168550,
173498,
},
["Send Event - On Ebon Wings Complete"] = {
168558,
},
["고르보쉬의 복수"] = {
168559,
},
["우리가 지켜주마! 호드"] = {
168560,
},
["고르보쉬의 복수 약점"] = {
168561,
},
["잿망치의 복수"] = {
168564,
},
["잿망치의 복수 약점"] = {
168565,
},
["오우거 먹기"] = {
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
["사지절단자 소환"] = {
168576,
},
["까마귀 기수 1 소환"] = {
168580,
},
["Summon Ravenspeaker Ka'alu - Master"] = {
168581,
},
["까마귀 기수 2 소환"] = {
168582,
},
["까마귀 기수 3 소환"] = {
168583,
},
["레샤드 소환"] = {
168584,
168918,
181338,
},
["전쟁노래의 무력"] = {
168586,
168587,
},
["닥치는 대로"] = {
168593,
168594,
168599,
168603,
},
["파괴자의 복수"] = {
168595,
},
["구체자의 복수"] = {
168596,
},
["Play Client-Side Scene: Spirit Sight"] = {
168597,
},
["+10 Timber"] = {
168600,
},
["구제자의 복수 약점"] = {
168601,
},
["파괴자의 복수 약점"] = {
168602,
},
["투여 중"] = {
168609,
168610,
311013,
388502,
388504,
},
["Garrison - Attack -  Building Burning - High (Burning) Force Cast on Ground Target"] = {
168611,
},
["콜리그 스톡트론 소환"] = {
168612,
},
["룬줄 소환"] = {
168613,
},
["전쟁노래 약탈자!"] = {
168626,
170185,
},
["유황"] = {
168633,
168637,
168638,
222830,
},
["Ring of Trials: Varamhu - Cosmetic Aura"] = {
168631,
},
["바람의 토템 활성화"] = {
168632,
},
["토템 작동 해제"] = {
168635,
},
["비전력 분출"] = {
299072,
375749,
385041,
385076,
385077,
385079,
1228264,
},
["하늘광선, 번개"] = {
168640,
},
["Vertex Color Bright Red (Less Awful)"] = {
168642,
},
["Alpha Ghost Cosmetic Spawn Spell Blue"] = {
168644,
},
["브루마 스위프트스톤 고용"] = {
176946,
},
["구렁이"] = {
168646,
},
["목재 만들기"] = {
168647,
168942,
168954,
258427,
},
["재집결 호드"] = {
168651,
},
["Logging Work Order Credit"] = {
168652,
},
["Cosmetic - Ghost"] = {
168665,
},
["키린 토 제어 오라"] = {
168673,
},
["무기 생성"] = {
1261787,
},
["장신구 생성"] = {
1270703,
},
["목걸이 생성"] = {
1270707,
},
["거미줄 뱉기"] = {
168689,
434578,
},
["루비 소환"] = {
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
["플레이어 기절"] = {
168771,
},
["대지의 토템 활성화"] = {
168773,
},
["하늘광선, 자연"] = {
168775,
},
["하늘광선, 물"] = {
168777,
},
["Iron Docks Banter 04"] = {
168778,
},
["하늘광선, 불"] = {
168779,
},
["물의 토템 활성화"] = {
168780,
},
["불의 토템 활성화"] = {
168781,
},
["플레이어 신호"] = {
168782,
196386,
196389,
220707,
223936,
234666,
235024,
235203,
235577,
241599,
247496,
250017,
317232,
},
["Iron Docks Banter 05"] = {
168784,
},
["Iron Docks Banter 06"] = {
168785,
},
["우두머리 완료 단계"] = {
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
["덩굴"] = {
168807,
},
["루디, 집으로 가렴"] = {
168813,
},
["루디의 선물"] = {
168815,
},
["추종자: 킴지 핀치휘슬"] = {
168816,
171588,
},
["Summon - Buring Blade Assassin 003"] = {
168817,
},
["용기 도취"] = {
168832,
},
["[DND]Stacked The Deck"] = {
168834,
177839,
178541,
178542,
183895,
},
["사술매듭 옷감"] = {
169669,
},
["상급 사술매듭의 정수"] = {
168856,
},
["은근한 행운"] = {
168857,
168899,
},
["새벽의 정원"] = {
168858,
},
["바람날개 정원"] = {
168859,
},
["유물 5개 감소"] = {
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
["복제 제거"] = {
168869,
},
["Cleanup"] = {
168871,
179540,
179544,
179788,
258715,
279923,
280638,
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
["원소 보호막 활성화"] = {
168886,
},
["산성 비단"] = {
168893,
},
["Cosmetic - Love is in the Air Heart State"] = {
168896,
233822,
},
["대지의 돌파편"] = {
168897,
},
["크릭카 의식 정신 집중"] = {
168898,
},
["차원문: 폭풍방패"] = {
168901,
176245,
},
["차원문: 전쟁의 창"] = {
168904,
176241,
},
["화염 포자"] = {
168905,
},
["냉기 포자"] = {
168906,
},
["레샤드 소환 강제 시전"] = {
168919,
},
["퍼시 소환"] = {
168920,
},
["퍼시 소환 강제 시전"] = {
168921,
},
["방울"] = {
168922,
411145,
411168,
411169,
421484,
},
["갈퀴 경비병 소환"] = {
168924,
},
["갈퀴 경비병 소환 강제 시전"] = {
168925,
},
["전술 발차기"] = {
168930,
169413,
401065,
401067,
401069,
},
["폭발성 올가미"] = {
168931,
168932,
168946,
},
["유독성 안개"] = {
168933,
},
["And Justice for Thrall: End of Cinematic 01 - Heal Full"] = {
168934,
},
["Cosmetic Flame Thrower"] = {
168937,
177621,
},
["분쇄 칼날"] = {
169073,
},
["Aimed Shot Copy"] = {
168941,
},
["지도자의 격려"] = {
168947,
},
["Violent Crash Visual"] = {
168951,
},
["차원문으로 동영상"] = {
168956,
176927,
177075,
177076,
177077,
},
["공중 방어 수정"] = {
169458,
169459,
169496,
170921,
},
["신성한 대지의 토템"] = {
168960,
168962,
168972,
},
["가마솥"] = {
168966,
178564,
},
["시민 소환"] = {
168973,
},
["비행선 추락"] = {
168974,
},
["레샤드"] = {
168978,
},
["Ping Aggra"] = {
168991,
},
["후퇴 없음"] = {
168992,
},
["전사다운 죽음"] = {
168993,
},
["칼날 격류"] = {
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
["강철의 별"] = {
169005,
169006,
},
["폭발성 비상 탈출 좌석"] = {
169032,
},
["비상 탈출 좌석 낙하산"] = {
169034,
},
["커다란 검은바위 장화"] = {
169041,
},
["강철의 별 분출"] = {
169045,
},
["독성탄"] = {
175650,
},
["독성탄 운반 중"] = {
169049,
},
["연막탄 운반 중"] = {
169050,
},
["혼란탄 운반 중"] = {
169051,
},
["Tracking Quest - Garrison Attack - Hide old Baros / Thorn / Brightstone"] = {
169052,
},
["섬광탄 운반 중"] = {
169053,
},
["Clear Tracking Quest- Garrison Attack - Hide old Baros / Thorn / Brightstone"] = {
169054,
},
["Complete Quest - Tracking Quest - Garrison Attack - See NEW Brightstone, Wolf Thorn"] = {
169057,
},
["죽음의 표적 취소"] = {
169065,
},
["Run to Group Credit"] = {
169070,
},
["연속 사격 취소"] = {
169072,
},
["Dummy Test"] = {
169074,
},
["모르덴의 놀라운 장치"] = {
169077,
},
["치차용수철 부품"] = {
178242,
},
["전쟁 물감"] = {
169081,
178240,
208154,
},
["시간의 수정"] = {
178241,
},
["바람의 격노"] = {
169095,
400460,
},
["불의 격노"] = {
169096,
},
["물의 격노"] = {
169098,
},
["독 효과 상자"] = {
169099,
},
["생명의 피"] = {
169101,
169102,
169214,
176138,
295117,
295132,
295137,
295166,
298627,
299333,
305694,
386646,
386647,
1264296,
},
["볼링 업적"] = {
169103,
169104,
169105,
},
["부수적인 피해"] = {
169108,
334779,
334783,
},
["생명의 샘"] = {
337209,
},
["발생력"] = {
173537,
173539,
175976,
175977,
1302255,
},
["덩굴손의 발생력"] = {
344784,
},
["뛰어오르는 다리"] = {
169133,
169137,
169138,
},
["껑충 고렌 잔류물"] = {
169134,
},
["껑충 고렌"] = {
169135,
},
["수도사의 도약"] = {
169139,
},
["밧줄 사다리 만들기"] = {
169141,
},
["Rope Ladder Visual"] = {
169142,
},
["Ashran Zone Aura"] = {
169143,
},
["아쉬란 첫 방문"] = {
169144,
169146,
},
["스톰윈드 차원문"] = {
169147,
},
["부패의 급강하"] = {
169149,
169150,
},
["Jeremy's Test Everywhere Spell"] = {
169160,
},
["부상자 및 휴식을 취하는 자"] = {
169161,
},
["블랙핸드 플레이어에게 피해"] = {
169162,
},
["맹독의 일격"] = {
169172,
215319,
},
["마그나론 강타 장면"] = {
169173,
},
["블랙핸드에게 마지막 공격 강제 시전"] = {
169176,
},
["오그론 퇴장 장면"] = {
169181,
},
["독가스"] = {
169182,
169186,
300670,
},
["가죽 아이템 1"] = {
169193,
},
["가죽 아이템 2"] = {
169194,
},
["시체 수색"] = {
169195,
263761,
346768,
},
["가시늑대 출동"] = {
169200,
},
["Dummy Aura - Garrison Attack 002"] = {
169210,
},
["Cancel Dummy Aura - Dummy Aura - Garrison Attack 002"] = {
169211,
},
["독성 효과"] = {
169219,
},
["면상강타 부르기"] = {
169222,
},
["Achievement - Check Militaristic, Expansionist"] = {
169226,
169227,
},
["Ping Durotan Finale"] = {
169228,
},
["호드의 힘"] = {
169230,
},
["주술사가 소환된 전투원 처치"] = {
169242,
169243,
169245,
},
["소환 - 아즈카 블레이드퓨리"] = {
169244,
},
["Cosmetic: Dummy Aura - See Azuka Bladefury"] = {
169252,
},
["Cancel Dummy Aura - Cosmetic: Dummy Aura - See Azuka Bladefury"] = {
169253,
},
["나무 칼날 뽑기"] = {
169265,
169266,
169306,
169320,
},
["초고압 점퍼 케이블 9000-XL"] = {
169268,
},
["거미줄 기어가기"] = {
169271,
169293,
},
["수호자 호드 소환"] = {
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
["야수 불에 탐"] = {
169283,
},
["Generic Tracking Aura [INTERNAL ONLY]"] = {
169289,
169290,
},
["공기압축식 외골격 갑옷"] = {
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
["듀로탄 기절"] = {
169305,
169450,
},
["Garrison - Attack - Primals - Spawn Plant Visual Spawn"] = {
169313,
},
["Forcecast Summon Orc Ancestor"] = {
169315,
},
["카드가의 첫 번째 점치기 주문 시연"] = {
169316,
},
["대지의 쐐기"] = {
396069,
},
["오크 선조 소환"] = {
169321,
},
["하강 - 광선"] = {
169326,
},
["고대의 오우거 소환"] = {
169327,
},
["으스스한 아라코아 소환"] = {
169328,
},
["으스스한 아라코아 선조 소환 강제시전"] = {
169329,
},
["고대의 오우거 소환 강제 시전"] = {
169330,
},
["스랄의 정의: 가로쉬의 죽은 척하기"] = {
169333,
},
["대지 균열"] = {
169334,
169343,
},
["필살의 손길"] = {
169340,
},
["승리의 강타"] = {
169344,
},
["지옥 가시"] = {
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
["노래꽃"] = {
169355,
},
["Garrison - Attack - Primals - Vines attacking Structure"] = {
169357,
},
["Kill Credit and Summon Conversation Bunny"] = {
169363,
},
["나루의 축복"] = {
186555,
},
["Garrison - Attack - Primals - Vines on Structure"] = {
169366,
},
["세련됨"] = {
169374,
},
["맹독 침"] = {
366419,
},
["포들링 깨물이"] = {
169378,
},
["Boulder Shield Visual"] = {
169379,
169380,
169381,
},
["가스 공세"] = {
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
["바위구체자 해방"] = {
169386,
},
["수습 마법사 모자"] = {
169394,
},
["Summon Kairoz (Boss)"] = {
169396,
},
["바위구체자 순간이동"] = {
169397,
},
["Placing"] = {
169400,
},
["그론링 강타"] = {
169401,
169402,
},
["피의 돌"] = {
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
["삼단 공격"] = {
169418,
169424,
169577,
169579,
176292,
176293,
},
["공성파괴자 작렬"] = {
169419,
169420,
169423,
288377,
},
["깃발 꽂는 중"] = {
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
276746,
276747,
1233250,
1294640,
},
["고기 아이템 1"] = {
169434,
},
["고기 아이템 2"] = {
169435,
},
["REUSE"] = {
169436,
169439,
169440,
169442,
169446,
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
},
["모피 아이템 1"] = {
169437,
},
["모피 아이템 2"] = {
169438,
},
["그림자 날개"] = {
169451,
200472,
218451,
},
["향상된 강철 덫"] = {
169454,
},
["치명적인 강철 덫"] = {
169456,
},
["형제자매 구출: 서리늑대 소환 - 크기 x1.00"] = {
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
["불타는 군단 서신"] = {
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
["별자리표"] = {
169468,
},
["Summon Khadgar - Upgrade Ring"] = {
169473,
},
["어둠 정신 집중"] = {
169475,
440253,
},
["아즈카의 불꽃"] = {
169485,
169578,
169625,
},
["하타루 등장"] = {
169487,
},
["강철 아귀"] = {
169488,
},
["고블린 로켓 장치"] = {
169490,
},
["정수 삼키기"] = {
187042,
239833,
239843,
253102,
253103,
328864,
333619,
422277,
424367,
455649,
455651,
1216002,
},
["피를 뒤집어씀"] = {
169492,
},
["살아있는 나뭇잎"] = {
169494,
},
["귀청이 터질듯한 외침"] = {
169498,
191527,
},
["군중 장면"] = {
169501,
},
["굴그토크와 대화"] = {
169505,
179941,
},
["Kill Credit: Damek Bloombeard"] = {
169506,
},
["피의 능력을 받음"] = {
169507,
},
["믿음의 시험 시작"] = {
169509,
},
["툴라니 등장"] = {
169511,
},
["Garrison - Primals - Spawn Plant - Summon Podling, melee"] = {
169513,
},
["Garrison - Primals - Spawn Plant - Summon Podling, missile"] = {
169514,
},
["토라그 스톤퓨리 소환"] = {
169517,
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
["씨앗 던지기"] = {
169567,
345599,
345605,
345621,
},
["폭풍파장의 일격"] = {
169569,
},
["Garrison - Attack - Primals - Leaf Blow"] = {
169573,
},
["방어구 파쇄"] = {
169581,
},
["마법부여 파괴자"] = {
169582,
},
["붉은 화살"] = {
169583,
},
["톱니날"] = {
169584,
},
["맹독 통"] = {
169586,
},
["장막의 테로크에서 갈퀴의 감시탑으로"] = {
169588,
},
["융해 성공"] = {
169589,
},
["마라아드 도착"] = {
169591,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 2 Wave 2 Killed] Breakers"] = {
169592,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 2 Wave 1 Killed] Primals"] = {
169594,
},
["미끄러운 진흙괴물"] = {
169595,
169597,
},
["마라아드 등장"] = {
169600,
169646,
},
["용기병"] = {
169605,
},
["노련한 기수"] = {
169606,
},
["정찰의 대가"] = {
169607,
},
["신속한 회복"] = {
169608,
169647,
391368,
},
["생존자"] = {
169612,
},
["경쟁자"] = {
169616,
177374,
178854,
178856,
178858,
},
["최후의 관문 호드"] = {
169620,
},
["Garrison - Attack - Primal - Spawn Plant - Trigger Thornbloom"] = {
169624,
},
["DP 장면 재생"] = {
169627,
},
["언덕의 왕"] = {
169633,
},
["Garrison - Attack - Victory - No Buildings Damaged - Primals"] = {
169637,
},
["Garrison - Attack - Primal - Spawn Plant - Trigger Thornbloom (Self)"] = {
169645,
},
["탈것 탑승 중"] = {
169650,
227584,
244457,
261963,
270265,
375372,
},
["벳시 붐바스켓"] = {
169654,
},
["독 발톱"] = {
169657,
172734,
177141,
450442,
},
["추종자: 늘푸른 파이랄크"] = {
169659,
169661,
169663,
169664,
},
["가로쉬 도입부 호드"] = {
169660,
},
["이렐 타기 역순 시전"] = {
169662,
},
["Fel Lava Pillar Cosmetic"] = {
169682,
},
["회전 표창 투척"] = {
169687,
169689,
169690,
},
["방패 기술"] = {
169688,
},
["불타는 힘"] = {
169698,
},
["사우스쇼어 몬스터 수치 조정 오라"] = {
169704,
},
["심술"] = {
169710,
},
["파이랄크 위장"] = {
169713,
},
["급성 꽃가시"] = {
169715,
},
["Cosmetic: Dummy Aura - See Thrall Static 002"] = {
169717,
},
["박치기!"] = {
169720,
169721,
},
["화산 지대"] = {
169723,
397505,
},
["Summon - Thrall (Running deeper into Blasted Lands)"] = {
169726,
},
["원시 생성"] = {
169728,
},
["움푹 꺼진 산의 조각"] = {
169729,
},
["무자비한 가격"] = {
169733,
},
["Cosmetic: Dummy Aura - See Maraad Static 002"] = {
169735,
},
["Summon - Maraad (Running deeper into Blasted Lands)"] = {
169738,
},
["포자 통제"] = {
169743,
},
["Summon Khadgar - Scrying Game"] = {
169745,
},
["포자 전염"] = {
169747,
169828,
169829,
},
["디마 소환"] = {
169748,
},
["태양 정신 집중"] = {
169751,
170594,
},
["말살 대상이 됨"] = {
169759,
},
["호드 보급품 상자 열기"] = {
178292,
},
["순간이동 지우기"] = {
169772,
169773,
169977,
169978,
288948,
369233,
369234,
369235,
},
["드칸 위장"] = {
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
["다리 베기"] = {
169779,
},
["Cosmetic - HoldBow and Shoot C"] = {
169780,
},
["Cosmetic - HoldBow and Shoot A"] = {
169781,
},
["파티"] = {
169785,
247167,
},
["위협 수준 높은 대상 공격"] = {
169791,
},
["용사의 시련: 포기"] = {
169794,
},
["따라잡기 순간이동"] = {
169795,
},
["지옥 균열"] = {
197574,
197589,
197765,
200586,
215092,
249265,
336842,
336843,
344858,
344860,
344861,
344863,
},
["승강기 아래 순간이동"] = {
169799,
169800,
},
["광란 폭주"] = {
169801,
},
["크기 300%"] = {
169802,
},
["대상으로 환영 복제"] = {
169817,
},
["포자 환영 생성 주문"] = {
169818,
169819,
169820,
169821,
169822,
169884,
},
["포자 방출"] = {
169834,
169835,
169836,
169837,
169838,
208939,
208940,
},
["갑작스러운 한파"] = {
169847,
169848,
},
["소지품 회수"] = {
169853,
},
["포자 감염"] = {
169854,
455073,
1231626,
},
["샤타리 소지품"] = {
169855,
175616,
},
["떠다니는 포자"] = {
169856,
169877,
},
["박사 해들리 리카드 소환"] = {
169857,
},
["Summon Podlings - 0"] = {
169864,
},
["변신 후유증"] = {
169869,
},
["검은 공허 오라"] = {
169870,
},
["공허 폭발 자신"] = {
169871,
},
["피클스 소환"] = {
169875,
455035,
455036,
},
["포자 진화"] = {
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
["우리가 너를 지킨다! 얼라이언스"] = {
169914,
},
["지옥 강타"] = {
187994,
194979,
},
["마지막 문 얼라이언스"] = {
169921,
},
["Garrosh Intro Alliance"] = {
169922,
},
["드레노어 대장기술"] = {
263009,
264444,
264445,
},
["드레노어 재봉술"] = {
264626,
264627,
},
["드레노어 가죽세공"] = {
264588,
264589,
},
["드레노어 보석세공"] = {
264544,
264545,
},
["고기 들고 있음"] = {
169927,
},
["Override Interact Radius - 10 Yards"] = {
169928,
},
["목재 강타"] = {
169929,
169930,
277482,
},
["텍터스 조각 생성"] = {
169931,
},
["얼라이언스 재집결"] = {
169934,
},
["돌연변이가 된 방어병"] = {
169935,
},
["오루카이의 지팡이"] = {
169936,
169944,
},
["이렐 기절"] = {
169937,
},
["얼라이언스 영웅 알림"] = {
169938,
},
["이렐 마지막 알림"] = {
169939,
},
["정화 단계"] = {
169940,
},
["이렐 알림"] = {
169941,
},
["진균 확장"] = {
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
["깃털 들고 있음"] = {
169954,
1263599,
},
["진균 두뇌 소환"] = {
169955,
},
["수도자의 마루 처치 점수"] = {
169956,
169957,
169959,
169960,
169961,
},
["강철 호드 탄약"] = {
169964,
},
["꽃가루 깍지 파괴"] = {
169965,
},
["임시 흡수"] = {
169970,
},
["굴착기 탑승"] = {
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
["얼라이언스의 위대함"] = {
169976,
},
["얼라이언스 수호자 소환"] = {
169979,
169980,
169982,
169984,
169985,
169986,
169988,
},
["추종자: 테일러 제독"] = {
169987,
169991,
},
["오루카이의 시간 변형물"] = {
169996,
},
["Garrison - Attack - Primals - Mutated Defender Start"] = {
169999,
},
["얼음 투척기 효과"] = {
170002,
},
["로크루브 소환"] = {
170004,
170005,
170006,
},
["Cosmetic Frozen Wolves"] = {
170008,
},
["포로"] = {
170010,
252803,
253048,
259703,
316908,
413100,
1225297,
},
["영혼 수정"] = {
170011,
171966,
},
["과일 먹기"] = {
170013,
1285000,
},
["발로 차는 중"] = {
170014,
170015,
170029,
170030,
170059,
170062,
190709,
209989,
},
["불빛방울 꽃가루"] = {
170349,
},
["Gorgrond - Vine Obstacle - A - Force Cast on Vehicle"] = {
170026,
},
["두나 소환"] = {
170031,
},
["Phylarch Escape"] = {
170034,
},
["어둠의 룬 2"] = {
170036,
},
["어둠의 룬 1"] = {
170037,
},
["어둠의 룬 3"] = {
170038,
},
["피의 의식 보주 광선"] = {
170044,
187398,
},
["Garrison - Attack - Primals - Mutated Defender Dies"] = {
170045,
},
["TEST Logging (NEW VISUAL)"] = {
170048,
},
["아즈카"] = {
170050,
170056,
},
["글리린 소환"] = {
170051,
172892,
},
["다이너마이트 사이"] = {
170055,
},
["호드 01 화폐 모두 반환"] = {
170057,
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
["보랏빛 요새 유폐의 룬"] = {
170076,
},
["그루터기 소환"] = {
170079,
258413,
},
["대원 소환"] = {
170082,
},
["Time-Tested Knowledge"] = {
170086,
},
["석상 효과"] = {
170087,
186895,
187967,
1280251,
},
["두른 사슬 오른쪽"] = {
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
["두른 사슬 풀어짐"] = {
170093,
},
["킴지 소환"] = {
170096,
},
["밀수꾼 등장!"] = {
170097,
170108,
},
["자동차 소환"] = {
170100,
},
["킴지 전환"] = {
170101,
},
["오루카이의 홀"] = {
170103,
170106,
},
["오루카이의 서리 변형물"] = {
170104,
},
["두른 사슬 남음"] = {
170112,
},
["시험용 화면 효과 - 티나"] = {
170113,
},
["Invisible Targetting Aura"] = {
170115,
},
["두른 오크 분쇄"] = {
170130,
},
["Enforce LOD 1"] = {
170133,
},
["Enforce LOD 2"] = {
170134,
},
["보석 가루"] = {
170140,
},
["Duna Tracking Aura"] = {
170142,
},
["일반 - NPC 크기 50% 감소"] = {
170147,
},
["돌덩이 깨기 애니메이션"] = {
170151,
172371,
},
["두른 이동 불가"] = {
170154,
},
["얼음 정신 집중"] = {
170157,
},
["공허 늑대 먹이주기"] = {
170158,
170168,
},
["핥기"] = {
170159,
},
["두나가 아버지에게 돌아감"] = {
170160,
},
["포자 밭"] = {
170165,
170172,
},
["두나 소환 해제"] = {
170167,
},
["석화된 고대정령"] = {
170169,
},
["벌목 준비 완료"] = {
170174,
},
["산산조각 정신 집중"] = {
170175,
},
["뒤덮는 암흑"] = {
238104,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 3 Intro] Primals"] = {
170179,
},
["극한 기후의 지식"] = {
170184,
},
["죽음의 조준 보너스"] = {
170186,
},
["분쇄의 소용돌이"] = {
170196,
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
["제단 근접"] = {
170198,
},
["무역 협정"] = {
170200,
},
["어둠의 시야 취소"] = {
170210,
},
["나무꾼 해산"] = {
170217,
},
["퍼져나가는 어둠"] = {
170220,
},
["Khadgar is Recovering"] = {
170219,
},
["아제로스의 전설 연주"] = {
170229,
1296033,
1296060,
},
["서리 숨결"] = {
170230,
},
["Garrison - Attack - Gronnling Intro Sound"] = {
170231,
},
["불타는 군단 연주"] = {
170232,
1296080,
1296081,
},
["리치 왕의 분노 연주"] = {
170233,
1296090,
1296091,
},
["부서지는 세계 연주"] = {
170234,
1296096,
1296097,
},
["판다리아의 심장 연주"] = {
170257,
1296100,
1296101,
},
["세계의 침공 연주"] = {
170264,
1296103,
1296104,
1296112,
},
["스톰윈드 연주"] = {
170265,
},
["열린 바다 연주"] = {
170266,
},
["익키"] = {
177399,
},
["관찰의 눈"] = {
234155,
},
["조그마한 젖소 (G4BC)"] = {
170284,
},
["조그마한 젖소 (BSG)"] = {
170290,
},
["Garrison - Attack - Gronnling Intro Sound 0"] = {
170294,
},
["이중 발구르기"] = {
170299,
},
["뒤틀린 황천에서"] = {
172082,
172330,
},
["석화된 화석"] = {
170309,
},
["탄약 상인"] = {
170310,
},
["이렐 대화"] = {
170315,
176838,
178710,
},
["그롬마쉬 목격"] = {
170316,
},
["가속화된 부패"] = {
170319,
},
["전염병 치료 허수아비"] = {
170321,
},
["탄환 +5!"] = {
170323,
},
["탄환 +15!"] = {
170324,
},
["칼날 소용돌이"] = {
170325,
227463,
227469,
227472,
227473,
285020,
},
["호드 02 화폐 모두 반환"] = {
170326,
},
["호드 03 화폐 모두 반환"] = {
170327,
},
["호드 04 화폐 모두 반환"] = {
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
["박쥐 목줄"] = {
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
["쿠루크 소환 (어둠달)"] = {
170341,
},
["Alliance 00 Currency Turn-in Everything"] = {
170342,
},
["호드 00 화폐 모두 반환"] = {
170343,
},
["웃는 해골 가면"] = {
170345,
},
["망치 획득"] = {
170346,
},
["광물 수호자 소환"] = {
170356,
185498,
185776,
},
["사악한 투척"] = {
170367,
},
["비현실성의 다리뼈"] = {
170368,
},
["나뭇가지 소용돌이"] = {
170369,
},
["Wield Chakrams"] = {
170378,
},
["[DND]Raise Alchemy Skill"] = {
170380,
},
["라크토스 소환"] = {
170382,
},
["식물의 봉기"] = {
170383,
},
["광물 수호병 소환 강제 시전"] = {
170384,
},
["순간이동기 재충전 중..."] = {
170385,
},
["Engineering TP Aura - Quest Completed - TP Activated"] = {
170386,
},
["아기 새: 이벤트 완료"] = {
170387,
},
["그늘 협곡 가시낼름이 소환"] = {
170388,
},
["그늘 협곡 포들링 소환"] = {
170391,
},
["영혼의 집중"] = {
175688,
175690,
},
["소르카의 먹이"] = {
170395,
},
["Diamonds Are Forever Quest Credit"] = {
170399,
},
["덩굴 당기기"] = {
170400,
170404,
296639,
317758,
381850,
412032,
413970,
414125,
414226,
1288383,
},
["마라크의 피의 부름"] = {
170405,
},
["부정한 토템"] = {
170414,
170426,
174845,
},
["사악한 베기"] = {
170418,
225222,
},
["듀로탄 대화"] = {
170419,
188374,
},
["포자로 뒤덮임"] = {
170421,
},
["오우거 장화"] = {
170433,
170450,
},
["잘라서 풀어놓기"] = {
170436,
},
["아코나이트 마력 변환기"] = {
170441,
},
["연기 고리"] = {
170445,
172847,
},
["증기 구르기"] = {
170449,
170464,
170475,
172351,
},
["아기잎새 모집"] = {
170451,
},
["아코나이트 수정 파괴"] = {
170454,
},
["탈라도르 나무 환영"] = {
170455,
},
["어설픈 휘둘러치기"] = {
170456,
},
["칼날의 폭풍우"] = {
170459,
},
["진홍빛 베기"] = {
170465,
190133,
},
["And Justice for Thrall: Summon Warsong Hit Arrow"] = {
170467,
},
["유령 베기"] = {
189288,
1255570,
1262577,
},
["And Justice for Thrall: Warsong Hit Arrow 01"] = {
170471,
},
["어둠의 비약 화면 효과"] = {
170472,
},
["And Justice for Thrall: Warsong Hit Arrow 02"] = {
170473,
},
["Garrison - Attack - Damage Building"] = {
170476,
},
["스랄을 위한 정의: 전쟁노래 빗나간 화살"] = {
170492,
},
["정복의 영약"] = {
170494,
},
["수류탄 더미"] = {
170497,
},
["알렉시 바로브 소환"] = {
170502,
},
["웰던 바로브 소환"] = {
170503,
},
["튀어오르는 포자"] = {
170504,
170507,
342070,
342099,
},
["주둔지: 애완동물 동물원"] = {
170506,
},
["And Justice for Thrall: Summon Warsong Miss Arrow"] = {
170513,
},
["맹독성 안개"] = {
170515,
342110,
},
["Barov Dummy Visual"] = {
170516,
},
["야수 정령 질풍 보너스"] = {
170523,
},
["X선 시야"] = {
170524,
170525,
177609,
},
["Kill Credit - Grom'kar Dispatch"] = {
170527,
},
["서리풀 약초 수호자 소환"] = {
170531,
},
["대화 생성"] = {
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
386093,
},
["Creature - Fail 95"] = {
170534,
},
["불꽃풀 약초 수호자 소환"] = {
170539,
},
["불꽃풀 약초 수호자 소환 강제 시전"] = {
170540,
},
["별꽃 약초 수호자 소환"] = {
170541,
},
["별꽃 약초 수호자 소환 강제 시전"] = {
170542,
},
["탈라도르 난초 약초 수호자 소환"] = {
170543,
},
["탈라도르 난초 약초 수호자 소환 강제 시전"] = {
170544,
},
["고르그론드 파리지옥풀 약초 소환"] = {
170545,
},
["고르그론드 파리지옥풀 약초 함정 수호자 소환 강제 시전"] = {
170546,
},
["나그란드 화살꽃 약초 수호자 소환"] = {
170547,
},
["나그란드 화살꽃 약초 함정 수호자 강제 시전"] = {
170548,
},
["추종자: 알렉시 바로브"] = {
170550,
},
["추종자: 웰던 바로브"] = {
170551,
},
["코퍼 만들기"] = {
170552,
},
["크릭셀의 방황 물약"] = {
170553,
},
["흐르는 암흑"] = {
170558,
},
["특수 기술 발동 5초"] = {
170560,
},
["Play Scene - Cosmetic Rylak"] = {
170562,
},
["반신"] = {
170563,
},
["굽이치는 휘둘러치기"] = {
170565,
},
["알 차기"] = {
170568,
170570,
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
["쾌검"] = {
170584,
347623,
347744,
347780,
355830,
355831,
355832,
355833,
},
["S.O.S. 신호탄"] = {
170591,
170593,
},
["정예의 태세"] = {
170595,
},
["알타우르 소환"] = {
170600,
},
["나무꾼 부르기"] = {
170601,
},
["지면 격파"] = {
170607,
357096,
},
["Summon Khadgar - Garona Scene"] = {
170609,
},
["알렉시 바로브와 일꾼 소환"] = {
170611,
},
["S.O.S. 신호탄 시각효과"] = {
170613,
170649,
},
["공허의 침식"] = {
177307,
1231327,
},
["재앙의 손아귀"] = {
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
["몸 끌기"] = {
170638,
},
["페니 퀘스트 완료"] = {
170641,
},
["글리린 퀘스트 완료"] = {
170642,
},
["머리 사냥꾼"] = {
170644,
170645,
},
["분리"] = {
1234201,
1252541,
1266190,
},
["공허의 구체"] = {
170657,
216479,
250955,
275685,
305524,
314202,
314296,
1216964,
1236783,
1236787,
},
["Generic - Small Cammera Shake on Cast (Players only - 150 yard radius)"] = {
170662,
},
["고렌 소환"] = {
170670,
170671,
172678,
288336,
},
["연쇄 공격"] = {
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
["제재소 보물 방벽 애니메이션 키트 재생"] = {
170692,
},
["약초 제품 만들기"] = {
170693,
178655,
},
["광산 제품 만들기"] = {
170696,
178656,
},
["탈라다이트 수정"] = {
170700,
170832,
},
["탈라다이트 재결정기"] = {
178351,
178381,
178382,
178383,
},
["상급 탈라다이트 증폭기"] = {
170703,
},
["가속 탈라다이트"] = {
170722,
},
["상급 가속 탈라다이트"] = {
170728,
},
["업그레이드"] = {
170733,
219866,
281376,
359933,
384262,
},
["폭발로봇 활성화"] = {
170736,
170737,
170739,
170745,
},
["어둠의 엔트로피"] = {
170746,
},
["암흑의 숨결"] = {
466868,
467218,
467220,
472217,
},
["야수 조련사"] = {
170758,
215779,
378007,
391080,
391349,
401913,
401924,
},
["Goren Egg Trigger"] = {
170760,
},
["괴저성 이빨"] = {
172720,
},
["영약 마시기"] = {
170770,
},
["Swarmleaf Visual"] = {
170771,
},
["Shadowbark Visual"] = {
170789,
},
["어둠달 골짜기로 순간이동"] = {
170790,
},
["부상당한 대상 치유"] = {
170791,
},
["정수 복제"] = {
170793,
170797,
},
["아이템 - 수도사 WoD PvP 운무 2P 보너스"] = {
170799,
},
["Abandon Quest Rylak Rescue (Darktide Roost)"] = {
170805,
},
["츠지의 보호"] = {
170808,
},
["추방된 아라코아 풀어주기"] = {
170810,
},
["전염병 웅덩이"] = {
170811,
170867,
170868,
},
["강철 호드 깃발 운반자"] = {
170814,
},
["고리 소환"] = {
170815,
170817,
203742,
420498,
},
["주위에 절단기가 있음"] = {
170816,
},
["바람"] = {
170818,
219113,
220515,
227878,
250683,
254275,
254277,
316460,
385446,
1300930,
},
["허수아비 오라 - 라일라크 숨기기 - A Good Death\" 퀘스트\""] = {
170822,
},
["불타는 고리"] = {
170823,
},
["Cancel Dummy Aura - Dummy Aura - Hide Rylak - Quest \"A Good Death\""] = {
170829,
},
["수분 뺏기"] = {
170849,
},
["자신에게 행동 지시"] = {
170841,
},
["메마름"] = {
170843,
374961,
397192,
},
["아이템 - 드루이드 WoD PvP 야성 2P 보너스"] = {
170848,
},
["아이템 - 드루이드 WoD PvP 회복 2P 보너스"] = {
170853,
},
["아이템 - 성기사 WoD PvP 신성 2P 보너스"] = {
170860,
},
["데시쿠스 사망"] = {
170861,
},
["고리 10개 승리 주문"] = {
170862,
},
["고리 25개 승리 주문"] = {
170863,
},
["고리 50개 승리 주문"] = {
170864,
},
["애드리안 바위 던지기 시험용 사본"] = {
170865,
},
["아이템 - 도적 WoD PvP 잠행 4P 보너스"] = {
170877,
},
["공허의 숨결"] = {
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
["어둠의 변천"] = {
170879,
},
["냉혈"] = {
170882,
182304,
213981,
316449,
456330,
1264297,
},
["아이템 - 도적 WoD PvP 암살 4P 보너스"] = {
170883,
},
["아이템 - 사냥꾼 WoD PvP 사격 4P 보너스"] = {
170884,
},
["낚시 +4"] = {
170885,
},
["아귀의 매질"] = {
170889,
170890,
170891,
},
["암석 강화"] = {
170896,
},
["2H Melee Swing"] = {
170899,
},
["음식과 음료"] = {
170906,
225743,
251232,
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
["전초기지에서 핀치휘슬 기계작업장까지 비행"] = {
170911,
170912,
},
["죽음 강화 효과"] = {
170930,
},
["재생의 광휘"] = {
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
["전투 대가 오라 - DPS"] = {
170940,
},
["정리"] = {
170941,
188754,
232083,
232895,
238407,
262271,
291565,
298819,
299311,
299462,
321829,
328014,
333830,
334976,
336662,
337923,
343513,
344584,
344585,
345354,
357147,
363040,
363177,
372531,
418032,
1250159,
},
["마법석 넘어뜨리기"] = {
170943,
171449,
},
["환영 입상으로 변신"] = {
170944,
},
["라스토크 전환 소환"] = {
170945,
},
["시간여행단의 부름"] = {
170946,
},
["콕콕이 신호"] = {
170959,
},
["시간은 우리 편"] = {
170962,
},
["무리"] = {
170970,
170976,
225202,
446272,
1266549,
1266553,
},
["야만전사"] = {
170972,
199148,
280745,
280746,
},
["이슬 순간이동"] = {
170973,
},
["Victory Cleanup"] = {
170977,
},
["음속 강타"] = {
170983,
170984,
},
["Summon Chromie (DPS)"] = {
170987,
},
["Summon Khadgar (DPS)"] = {
170988,
},
["전투 대가 오라 - 치유"] = {
170989,
},
["전투 대가 오라 - 방어"] = {
170990,
},
["일반 트리거 6"] = {
171007,
179206,
179396,
},
["Force Summoner to Trigger Event 6"] = {
171008,
},
["악성 성장"] = {
171009,
274576,
274582,
274664,
1322739,
1323041,
},
["불타오르는 형상"] = {
171011,
171012,
1297064,
},
["활기의 성장"] = {
171013,
},
["부서진 자동차 상태"] = {
171015,
},
["강력한 포효"] = {
235748,
270628,
377347,
392435,
416868,
416870,
},
["도주/정리"] = {
171035,
},
["강철의 전투외침"] = {
171036,
173042,
},
["이글거리는 돌진"] = {
171037,
171038,
},
["갑판 청소 일제 사격"] = {
171039,
},
["꿰뚫는 찌르기"] = {
171047,
},
["위상 변화 갱신 및 조작"] = {
171048,
240879,
240882,
264261,
1290177,
},
["Pet Battles - Blessed Hammer"] = {
171050,
},
["탐욕스러운 공허"] = {
1228179,
1228184,
1267105,
1267111,
},
["수분 유입"] = {
215887,
},
["불붙음!"] = {
405677,
},
["뱀 폭죽"] = {
171100,
171101,
},
["몰살"] = {
224084,
},
["향상된 전투 애완동물 되살리기"] = {
171081,
},
["Clear"] = {
171097,
174178,
180956,
180971,
180972,
180973,
180974,
281604,
},
["검은 불길"] = {
171103,
},
["대상에게 위협 수준 사본 역순 시전"] = {
171108,
},
["아이템 - 주술사 WoD PvP 정기 2P 보너스"] = {
171109,
},
["Garrison - Attack - Shadowmoon - Summon Circle Beam"] = {
171113,
174808,
},
["오우거 함정 소리"] = {
171119,
},
["Add Attack Aura"] = {
171120,
},
["아이템 - 주술사 WoD PvP 고양 4P 보너스"] = {
171121,
},
["아이템 - 사제 WoD PvP 수양 2P 보너스"] = {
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
["들쭉날쭉한 창"] = {
171132,
},
["정령 용접기"] = {
171133,
},
["Garrison - Attack - Shadowmoon - Summoning Circle Spawn In"] = {
171137,
},
["어둠의 봉인"] = {
171140,
},
["아이템 - 사제 WoD PvP 수양 4P 보너스"] = {
171141,
},
["아이템 - 사제 WoD PvP 신성 4P 보너스"] = {
171142,
},
["공허의 하늘"] = {
171143,
171145,
},
["아이템 - 사제 WoD PvP 암흑 2P 보너스"] = {
171146,
},
["Garrison - Attack - Shadowmoon - Void attacking Structure"] = {
171147,
},
["아이템 - 사제 WoD PvP 암흑 4P 보너스"] = {
171151,
},
["아이템 - 사제 WoD PvP 신성 2P 보너스"] = {
171158,
},
["웰던 바로브와 일꾼 소환"] = {
171160,
},
["신성 집중"] = {
171162,
231825,
245688,
279250,
468602,
},
["아이템 - 마법사 WoD PvP 화염 4P 보너스"] = {
171169,
},
["발화점"] = {
171170,
275429,
387259,
387263,
},
["불꽃 잿불"] = {
171179,
457728,
},
["명랑한 불꽃놀이"] = {
171184,
},
["Garrison - Attack - Shadowmoon - Summoning Circle Controller"] = {
171188,
},
["Garrison - Attack - Shadowmoon - Summon Circle - Despawn Nearby Nodes"] = {
171190,
},
["독성 진흙 짓밟기"] = {
171191,
},
["추종자: 영혼술사 툴라니"] = {
171192,
},
["Engineering TP Aura - Flavor - Player Left Elodor"] = {
171195,
},
["사악한 저주"] = {
171197,
171486,
},
["추종자: 에이다 브라이트돈"] = {
171202,
},
["Garrison - Attack - Shadowmoon - Summoning Circle Spawn Aura"] = {
171203,
},
["상자 적재"] = {
171209,
},
["추종자: 수호병 일로나"] = {
171221,
},
["차원문: 으스러진 상륙지, 호드"] = {
171229,
},
["케노스 소환 - 중부 거점"] = {
171230,
},
["Garrison - Shadowmoon - Spawn Skeleton 1"] = {
171235,
},
["추종자: 암"] = {
171244,
},
["투명화의 두루마리"] = {
255878,
},
["마을 차원문 두루마리"] = {
270819,
299697,
299699,
302809,
302810,
},
["차원문: 으스러진 교두보, 얼라이언스"] = {
171248,
},
["Garrison - Attack - Shadowmoon - Summon Building Damaged Tracker"] = {
171251,
},
["매일 최고 레벨 선택 사용"] = {
171252,
172141,
},
["Tracking Quest - Frostfire Bloodmaul Compound"] = {
171254,
171312,
},
["추적 퀘스트 - 어둠달 어둠파도 보금자리"] = {
171255,
171318,
},
["선택 시작: 서리불꽃 피망치 대 어둠달 라일라크"] = {
171257,
},
["상급 빛나는 정수"] = {
171287,
},
["추적 퀘스트 - 서리불꽃 강철 공성작업장"] = {
171294,
171313,
},
["추적 퀘스트 - 마그나로크"] = {
171295,
171314,
},
["추적 퀘스트 - 어둠달 오타르의 성소"] = {
171296,
171319,
},
["추적 퀘스트 - 고르그론드 원시의 숲"] = {
171297,
171315,
},
["추적 퀘스트 - 나그란드 부서진 벼랑"] = {
171298,
171316,
},
["Tracking Quest - Nagrand Sunspring Watchpost"] = {
171299,
171317,
},
["추적 퀘스트 - Spires Mushroom Swamp"] = {
171300,
171320,
},
["추적 퀘스트 - Spires Shadowmoon Cliffs"] = {
171301,
171321,
},
["추적 퀘스트 - Spires Upper Skettis"] = {
171302,
171322,
},
["추적 퀘스트 - (파티) 고르그론드 검은바위 용광로"] = {
171303,
171308,
},
["추적 퀘스트 - (파티) 나그란드 피의 투기장"] = {
171304,
171309,
},
["추적 퀘스트 - (파티) 탈라도르 샤트라스 도시, 서쪽"] = {
171305,
171310,
},
["추적 퀘스트 - (PVP) 아쉬란"] = {
171306,
171311,
},
["Tracking Quest - Talador Shattrath City, East"] = {
171307,
171323,
},
["케노스 소환 - 회오리"] = {
171330,
},
["케노스 소환"] = {
171337,
},
["일꾼 부르기"] = {
171338,
267661,
431960,
449072,
458271,
474284,
},
["히드라 알"] = {
171339,
265554,
},
["덫 파괴"] = {
171340,
388521,
},
["왜곡된 현실"] = {
302669,
302670,
},
["부정"] = {
200080,
223193,
226516,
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
["거대 망치"] = {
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
["덫의 사나운 물기"] = {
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
["빛나는 귀환석 교체"] = {
171367,
},
["아이템 - 흑마법사 WoD PvP 고통 2P 보너스"] = {
171377,
},
["아이템 - 흑마법사 WoD PvP 고통 4P 보너스"] = {
171379,
},
["악마의 권능"] = {
171380,
172681,
225776,
253430,
},
["아이템 - 주술사 - WoD PvP 복원 2P 보너스"] = {
171381,
},
["영적 활력"] = {
171382,
},
["아이템 - 흑마법사 WoD PvP 파괴 2P 보너스"] = {
171383,
},
["밧줄 제거"] = {
171387,
208204,
},
["포들링 차기"] = {
171389,
},
["빛나는 가죽"] = {
171391,
171713,
},
["아이템 - 흑마법사 WoD PvP 악마 2P 보너스"] = {
171393,
},
["밧줄 가시"] = {
171395,
},
["악마의 인내"] = {
171397,
386617,
},
["자신 속박"] = {
171399,
181963,
182255,
},
["밧줄 가시 소환"] = {
171403,
},
["아이템 - 흑마법사 WoD PvP 악마 2P 보너스 (낮은 생명력 강화 효과)"] = {
171404,
},
["아이템 - 드루이드 WoD PvP 수호 2P 보너스"] = {
171408,
},
["플레이어의 정신 집중 방해"] = {
171413,
},
["무법항 폭탄"] = {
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
["톱니 윤활유 생선 튀김"] = {
171421,
},
["아이템 - 성기사 WoD PvP 보호 4P 보너스"] = {
171427,
},
["아이템 - WoD PvP 세트 보너스 방어 전담 PBAOE 대상 탐색기"] = {
171431,
},
["가로나 순간이동"] = {
171435,
},
["칼란드리오스의 바람"] = {
171441,
},
["Item - Monk WoD PvP Brewmaster 4P Bonus"] = {
171445,
},
["Sea Mine Visual"] = {
171447,
},
["고폭 수류탄"] = {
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
},
["Item - Death Knight WoD PvP Blood 4P Bonus"] = {
171456,
},
["아만툴의 눈"] = {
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
["지옥 돌진"] = {
171459,
171461,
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
219294,
223107,
223109,
235920,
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
["고블린 소환"] = {
171464,
269584,
},
["조각 탄막"] = {
171467,
171468,
171469,
},
["Flying Machine Dismount - Kimzee"] = {
171472,
},
["벌목 재교육 대가"] = {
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
["태양 주입 광선만 소환"] = {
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
["대상을 선택한 태양 주입 광선"] = {
171497,
},
["클라이언트 컷신 재생: 앙상한 수크 대 마그나론"] = {
171501,
},
["사다리 오르기"] = {
171502,
1263385,
1263386,
},
["Pirate Hat Visual"] = {
171506,
},
["추적 퀘스트 - 주둔지 공격 - 닫힌 궤짝 확인 (퀘스트 완료)"] = {
171508,
171510,
},
["퀘스트 완료 - 어디선가 연기가 피어남."] = {
171511,
},
["루마 소환"] = {
171512,
},
["산성 웅덩이"] = {
171530,
},
["Gate Teleport 01"] = {
171534,
},
["Gate Teleport 02"] = {
171535,
},
["달빛 세례"] = {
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
["노동자의 결속력"] = {
171543,
171545,
},
["엉겅퀴 꼬리 과일"] = {
171548,
},
["라일라크 알 부서짐"] = {
171550,
},
["카노를 완료 장면으로 소환"] = {
171553,
},
["용수철식 쐐기 덫"] = {
171572,
},
["거대 탄약 보관함 투척"] = {
171580,
},
["킴지 등장"] = {
171587,
},
["요정용 비행 경로를 시나리오로 소환"] = {
171589,
},
["Summon Laughing Ravager Flight Taxi to Scenario"] = {
171593,
},
["비행기 제거"] = {
171594,
},
["어둠달 골짜기로 통하는 차원문"] = {
171595,
396417,
},
["서리불꽃 마루로 통하는 차원문"] = {
171596,
},
["아라크 첨탑으로 통하는 차원문"] = {
171597,
1277390,
},
["고르그론드 시나리오 준비"] = {
171598,
},
["착취의 의식"] = {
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
["초고속 분해 태그"] = {
171603,
},
["소음"] = {
171608,
},
["고르그론드 최종장"] = {
171610,
172526,
172535,
176740,
176741,
176743,
},
["섬뜩한 영혼"] = {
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
["50 오라 승리 주문"] = {
171643,
},
["25 오라 승리 주문"] = {
171644,
},
["10 오라 승리 주문"] = {
171645,
},
["마력의 샘"] = {
171651,
227054,
227055,
},
["강철 대포 파편"] = {
171650,
},
["추종자 선택: 랑가리 첼"] = {
171655,
},
["추종자 선택: 수습 기술병 안드렌"] = {
171656,
},
["추종자 선택: 구원자 오날라"] = {
171657,
},
["추종자 선택: 퀘스트 포기"] = {
171661,
178302,
},
["추종자 선택: 선택 완료"] = {
171662,
178301,
},
["대포 파편 생성"] = {
171663,
171667,
171670,
},
["강철 대포 파편 투사체"] = {
171665,
171668,
171671,
},
["PRINT ALL INCOMING SPELLS"] = {
171687,
},
["진철 주괴"] = {
171690,
171718,
},
["상급 진철의 정수"] = {
171709,
},
["상급 강철로 벼려낸 정수"] = {
171711,
},
["무효화의 마법봉"] = {
243043,
},
["Zone Aura - Test Aura"] = {
171724,
},
["에펙시스 포탑 퇴장 주문"] = {
171726,
},
["1차 에너지 변환기 신호"] = {
171729,
},
["2차 에너지 변환기 신호"] = {
171730,
},
["3차 에너지 변환기 신호"] = {
171731,
},
["암 소환"] = {
171734,
},
["Cancel Hookshot Bait Aura"] = {
171741,
},
["추종자: 내트 페이글"] = {
171742,
},
["Lost Spirit Visual"] = {
171748,
},
["암흑석 부수기"] = {
171749,
},
["암흑석의 역류"] = {
171750,
},
["분노의 조각"] = {
171751,
},
["공허의 의식"] = {
171754,
287788,
309697,
422265,
458180,
1214720,
1227312,
1227313,
},
["증오의 조각"] = {
171762,
171763,
},
["[DND] Seal"] = {
171765,
},
["Flying State Check Aura"] = {
171766,
},
["읽는 중"] = {
172524,
180437,
188192,
188872,
210401,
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
312393,
317901,
356716,
371883,
376362,
377712,
389743,
395613,
426210,
427693,
1228282,
1254495,
1255692,
1303861,
},
["의식 참여"] = {
171770,
},
["로어단 레벨 확인"] = {
171778,
},
["저장된 투영체"] = {
171785,
},
["유독한 트림"] = {
171786,
171790,
171904,
174990,
174992,
},
["신속의 주문"] = {
337275,
337278,
382293,
},
["저장된 투영체 기절"] = {
171789,
},
["작동 해제"] = {
171796,
244026,
244027,
244028,
334072,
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
["문양: 태양"] = {
171803,
182158,
},
["집결!"] = {
171853,
171855,
177847,
177848,
},
["Demonspeaker Visual"] = {
171854,
},
["보급품 파괴"] = {
171860,
},
["간섭"] = {
171864,
},
["서보 도약"] = {
171874,
171875,
},
["Create Shipment - Blacksmithing - Intro Quest"] = {
171885,
173056,
},
["LOD 하부 강제 시전"] = {
171887,
},
["Big Frostfire Gun Kill Credit"] = {
171895,
},
["니샤 비행을 격노의 균열로 소환"] = {
171896,
171898,
},
["주둔지 생성"] = {
171903,
171910,
171976,
171977,
309391,
316229,
322277,
},
["주둔지 강화"] = {
171905,
171913,
},
["시간 이상 효과"] = {
171925,
},
["으스러진 손 덫"] = {
171927,
171931,
171932,
171994,
},
["해골 가로날도끼"] = {
171928,
},
["도면 배우기"] = {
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
["건물 완성"] = {
171944,
172384,
172385,
174881,
174882,
},
["살덩이 분쇄"] = {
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
["강철 파괴전차 타기"] = {
171956,
},
["Create Shipment - Blacksmithing - Shipment"] = {
171959,
173066,
},
["병사 트리스탄 소환"] = {
171960,
},
["마법 깃털"] = {
171962,
171980,
171981,
313898,
},
["자원 허용"] = {
171964,
171965,
219962,
},
["수정 죽음"] = {
171969,
},
["추종자 수락"] = {
171971,
171972,
171978,
171979,
},
["토르바스의 수정검"] = {
171973,
},
["Taxi: Shadowmoon Garrison to Ashran Staging Area"] = {
171974,
},
["비전 정신 집중"] = {
171984,
204625,
366750,
},
["라일라크 먹기"] = {
171985,
171986,
171988,
},
["물약 들고 있음"] = {
171987,
333186,
1232222,
},
["라일라크 알 피의 폭발 (녹색, 대상 개체)"] = {
171995,
},
["커다란 라일라크 알 피의 폭발 (녹색, 대상 개체)"] = {
171996,
},
["공허 흡수"] = {
203215,
203246,
206815,
215322,
273783,
273786,
273788,
306168,
1227310,
1247046,
1261763,
1266000,
},
["노예사냥꾼 생성"] = {
172016,
},
["쐐기꼬리 독"] = {
172019,
},
["빵 바구니 들고 있음"] = {
172032,
},
["Have Not completed Quest 34355 Invisiblity 25"] = {
172036,
},
["밧줄 타고 오르기"] = {
172037,
191253,
291202,
},
["투사 의상"] = {
172039,
},
["차원문 파괴 중"] = {
172041,
184693,
},
["뼈다귀 꼬치"] = {
172042,
},
["활짝 핀 장미"] = {
172045,
},
["마지막 일격"] = {
172046,
328927,
1259096,
},
["보라색 환영"] = {
172048,
},
["성인의 태양"] = {
172050,
},
["밤의 악마"] = {
172051,
},
["흰부엉이"] = {
172054,
},
["Have Not completed Quest 34355 See Invisible 25"] = {
172055,
},
["날렵한 주먹"] = {
172057,
172614,
},
["되살아난 해골 소환"] = {
172059,
},
["부러진 검 운반"] = {
172063,
},
["강철 복병 소환"] = {
172064,
172065,
},
["달궈진 칼 운반"] = {
172067,
},
["심리 기생체"] = {
172709,
173250,
178901,
},
["새 칼 운반"] = {
172072,
},
["Have completed Quest 34355 Invisiblity 26"] = {
172076,
},
["밤그늘 망령 소환"] = {
172079,
},
["Have completed Quest 34355 See Invisible 26"] = {
172080,
},
["생각의 대여"] = {
172084,
},
["축적된 생각"] = {
172089,
},
["현실의 거품"] = {
172090,
},
["Cancel Aura 172076"] = {
172091,
},
["Play Quest Intro"] = {
172095,
},
["시나리오 진행"] = {
172103,
},
["넌더리 나는 향"] = {
172117,
},
["삽에 기대기"] = {
172121,
},
["Laughing Skull Mask Visual"] = {
172123,
295918,
},
["말뚝대 소환"] = {
172124,
},
["으스러짐!"] = {
172129,
172130,
172131,
446139,
460430,
},
["공격받는 중!"] = {
172134,
},
["쉬바라"] = {
172143,
172144,
242811,
},
["공허 조각 소환"] = {
172151,
},
["불안정한 공허의 차원문"] = {
172152,
},
["기백"] = {
172153,
},
["첫 번째 단서 재생"] = {
172154,
},
["두 번째 단서 재생"] = {
172155,
},
["10미터 내에 있는 친구에게 경례"] = {
172156,
},
["Time-Lost Ghost Visual"] = {
172157,
},
["충전 에너지 추출"] = {
172175,
},
["태양 에너지 추출"] = {
172177,
},
["Temporal Juxtaposition - OnAbandon"] = {
172180,
},
["물공"] = {
172182,
},
["나카다의 특별한 물건"] = {
172183,
},
["아메데오"] = {
172184,
},
["도움을 주는 중..."] = {
172258,
},
["안주의 눈"] = {
172668,
179202,
181492,
181496,
185128,
},
["강화된 인장"] = {
172319,
},
["고위 천사"] = {
172320,
172321,
},
["아래로 순간이동"] = {
172323,
185453,
187745,
},
["Botani Nature Cosmetic Channel"] = {
172325,
},
["자신을 보통 단계로 설정"] = {
172329,
},
["상자 폭발"] = {
172331,
},
["추종자: 미트볼"] = {
172335,
232004,
330698,
},
["사나운 바람"] = {
172336,
228887,
},
["사나운 바람 소환"] = {
172341,
},
["강철 포탑 타기"] = {
172342,
},
["세 번째 단서 재생"] = {
172344,
},
["살균"] = {
208499,
208500,
208506,
211615,
211617,
214582,
218247,
408900,
},
["강철의 별 타기"] = {
172348,
},
["A Choice to Make: Workshop Tracking Event Quest Complete - Horde 02"] = {
172353,
},
["A Choice to Make: Workshop Tracking Event Quest Complete - Alliance 02"] = {
172354,
},
["오래된 뼈들 되살리기"] = {
172355,
},
["A Choice to Make: Stables Tracking Event Quest Complete - Alliance 02"] = {
172356,
},
["A Choice to Make: Stables Tracking Event Quest Complete - Horde 02"] = {
172358,
},
["네 번째 단서 재생"] = {
172363,
},
["Gorgrond - Arena Treasure Barrier - Open Method and Validate"] = {
172364,
},
["톱니 가르기"] = {
172366,
218506,
450176,
451246,
},
["Call of the Raven Mother - Complete Event"] = {
172367,
},
["Abandon \"Call of the Raven Mother"] = {
172369,
},
["감옥으로 직행!"] = {
172370,
172372,
},
["힘줄 물어뜯기"] = {
172374,
},
["Call of the Raven Mother - Summon"] = {
172375,
},
["질식의 가스"] = {
387582,
387584,
},
["SH-33p 소환"] = {
172381,
},
["추종자: 아부가르"] = {
172392,
},
["탄환 운반 중"] = {
172396,
172469,
172581,
180084,
462521,
},
["탄환 떨어뜨리기"] = {
172407,
180085,
},
["공허의 어둠 상태"] = {
172408,
413720,
},
["탑승자 알림"] = {
172409,
310158,
},
["산산조각나는 수정"] = {
172411,
},
["공허 붕괴"] = {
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
["충분한 휴식"] = {
172425,
222116,
230390,
1308719,
},
["비행 경로: 서리불꽃 주둔지에서 아쉬란의 아쉬란 집결지"] = {
172428,
},
["Intro Effect 2"] = {
172430,
},
["Force Send Event 2.0"] = {
172431,
},
["비행 경로: 어둠달 주둔지에서 서리불꽃 마루의 피망치 잿가루 광산"] = {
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
["천막 시각 효과"] = {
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
["지옥파괴자 냉기 방출"] = {
172448,
},
["유령의 울부짖음"] = {
172449,
172451,
172453,
174555,
},
["천둥의 발구르기"] = {
172454,
},
["지옥파괴자 화염 방출"] = {
172455,
},
["고대의 둥지 수호자"] = {
172460,
},
["레샤드 추적"] = {
172461,
},
["고대 서리늑대 송곳니"] = {
172466,
},
["도서관으로 순간이동"] = {
172475,
},
["레샤드 칠흑 시작"] = {
172481,
},
["추종자: 크로만"] = {
172483,
345915,
345962,
},
["훈련 교범 태우기"] = {
172496,
},
["카이로즈의 진정한 형상을 볼 수 있음"] = {
172506,
},
["양폭탄"] = {
172525,
},
["일반 트리거 55"] = {
172530,
},
["교본 떨어뜨리기"] = {
172531,
172532,
},
["일반 트리거 55 강제 시전"] = {
172533,
},
["소독 붕대"] = {
172539,
},
["Nat Pagle Spawn Controller Aura"] = {
172552,
},
["갈퀴대왕의 분노"] = {
172553,
},
["고양이 들고 있음"] = {
172554,
},
["성탄의 축복!"] = {
172566,
},
["Cancel Nat Pagle Spawn Controller Aura"] = {
172569,
},
["유령 송로버섯"] = {
172571,
},
["좌충우돌 소용돌이"] = {
172576,
172577,
172578,
172579,
},
["고렌 잠복"] = {
172580,
},
["닭요리 시간"] = {
172584,
},
["엘레크 봉제인형 들고 있음"] = {
172587,
},
["병사 스톰프후프 소환"] = {
172590,
},
["착한 자들 생성"] = {
172617,
},
["투사 업적 추적기"] = {
172621,
185307,
},
["기름병"] = {
172625,
172628,
172629,
172649,
},
["빛을 찬양하라!"] = {
172626,
173487,
},
["신성한 보호막"] = {
172627,
},
["세데크 골짜기: 쿠레크 경비병 소환"] = {
172633,
},
["세데크 골짜기: 쿠레크 경비병"] = {
172634,
},
["톱날 가시"] = {
172635,
},
["미끌거리는 윤활유"] = {
172636,
},
["Attachment Point Axis Check State"] = {
172637,
},
["구멍뚫는 발톱"] = {
172650,
},
["도입부 대화 시작"] = {
172658,
},
["Garrison - Attack - Ogre Spawn in, Pre-"] = {
172663,
},
["지옥파괴자 지옥 방출"] = {
172664,
},
["Garrison - Attack - Ogre Spawn in"] = {
172671,
},
["유물 사용"] = {
172674,
},
["변신 후 대화 시작"] = {
172686,
},
["도약 중단"] = {
172689,
},
["해방된 돌진"] = {
172690,
},
["쿠레크 경비병: 둥지 쪽 제어기"] = {
172699,
},
["내트 페이글의 다잡아 낚시 미끼"] = {
172700,
},
["망치 내던지기"] = {
172703,
},
["전력 보존"] = {
172707,
},
["맹독 뿜기"] = {
202411,
1264303,
},
["무리어미의 외침"] = {
459347,
459348,
459355,
},
["추종자: 페니 클라버바텀"] = {
172735,
},
["야성의 복수"] = {
172739,
172740,
},
["날개 절단자"] = {
172744,
172754,
},
["\"Let the Hunt Begin\" - Personal Phase Pre-Load"] = {
172745,
},
["피프"] = {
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
["화염탄"] = {
172802,
},
["지면 균열자"] = {
172774,
258199,
},
["징 거미"] = {
172776,
},
["태고의 힘 정신 집중"] = {
172789,
},
["의식의 힘 수치 채우기"] = {
172790,
},
["의식의 힘 수치"] = {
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
["조각상 돌리기"] = {
172805,
179469,
180514,
},
["추종자: 글리린"] = {
172808,
},
["화톳불 점화"] = {
174723,
},
["Cool-Up Aura"] = {
172811,
},
["경주용 구조물"] = {
172820,
},
["경주 속도"] = {
172822,
},
["거미줄 작렬"] = {
172828,
172832,
172850,
372124,
372129,
385083,
},
["부대 발사대 타기"] = {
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
["파란색 에너지"] = {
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
["궤짝 소환 효과"] = {
172861,
172934,
},
["원시의 유물"] = {
172862,
172875,
173905,
},
["탄환 썰매"] = {
172863,
},
["Ammo Sled"] = {
172867,
},
["화톳불의 구원서"] = {
172868,
},
["탄약 +5!"] = {
172874,
},
["돌진 베기"] = {
172885,
172889,
1258449,
1258450,
1258451,
},
["추종자: 앙상한 수크의 영혼"] = {
172894,
},
["마법 방출: 악마"] = {
172915,
},
["Summon NPCs"] = {
172900,
},
["새끼거미 떼"] = {
172902,
172905,
},
["Grappling Hook Visual"] = {
172909,
181178,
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
["감염된 폭발"] = {
309403,
},
["추종자: 랑가리 에르다니"] = {
172916,
},
["가즈로 소환"] = {
172926,
296876,
297516,
299856,
},
["NPC 소환"] = {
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
["차원문 비활성화"] = {
172931,
172937,
173802,
173810,
173814,
173818,
190371,
},
["영혼 정신 집중"] = {
172932,
},
["랑가리 에르다니 소환"] = {
172933,
},
["LeCraft Enchant Visual Test"] = {
172938,
},
["세계 파괴자의 포효"] = {
172942,
},
["야만적인 독려"] = {
172943,
},
["강철 수류탄 폭파"] = {
172944,
},
["금단의 지식"] = {
172946,
279665,
279666,
300053,
359015,
389840,
1242158,
1242223,
1244516,
1256565,
1256566,
},
["강철 수류탄"] = {
172948,
172949,
172951,
172955,
},
["관문파괴자 투척"] = {
172952,
172953,
172961,
},
["Add Blessed Water - First"] = {
172954,
},
["영약 추적기"] = {
172956,
},
["저들의 모든 것을 빼앗아라"] = {
172957,
},
["과일 추적기"] = {
172958,
},
["보석 추적기"] = {
172959,
},
["상자 추적기"] = {
172960,
},
["관문파괴자"] = {
172963,
},
["자루 운반 중"] = {
172964,
405991,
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
["비상용 소총 발사"] = {
172992,
},
["맥주 마시기"] = {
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
["금단의 고서"] = {
172997,
},
["올가미 철사"] = {
172999,
173007,
},
["General Trigger 50"] = {
173004,
},
["아우비 소환"] = {
173012,
173013,
},
["광신도 의식 정신 집중"] = {
173019,
},
["광신도 1 소환"] = {
173030,
},
["광신도 2 소환"] = {
173031,
},
["정전기 방전"] = {
173034,
},
["광신도 3 소환"] = {
173036,
},
["광신도 4 소환"] = {
173038,
},
["지면 표시기"] = {
173048,
173073,
},
["옭아매는 덩굴"] = {
173050,
},
["향 흡입"] = {
173053,
},
["번개 지팡이와 소용돌이"] = {
173074,
},
["회전하는 쇠사슬"] = {
173075,
173105,
173108,
},
["용사의 존재감"] = {
173091,
177188,
},
["머무는 에이그윈의 정수"] = {
173101,
},
["창조된 음식"] = {
173110,
},
["공허의 늑대 우두머리 소환"] = {
173119,
},
["서리폭풍"] = {
363544,
},
["진동하는 떨림"] = {
173128,
},
["올빼미 순간이동"] = {
173136,
},
["발아"] = {
173138,
173146,
173152,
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
["세드: 퀘스트 수락"] = {
173141,
},
["Teleport to Ashran - Horde"] = {
173143,
},
["Play Khadgar's Intro"] = {
173155,
},
["회복의 덩굴"] = {
173159,
},
["차원문: 탈라도르"] = {
173162,
},
["추종자: 벤자민 깁"] = {
173193,
},
["붉은 장가르 상태"] = {
173194,
},
["벤자민 깁 소환"] = {
173199,
},
["시민 구출"] = {
173200,
},
["불타는 환영"] = {
173217,
173218,
},
["불타는 도약"] = {
173221,
1298300,
1298301,
},
["시험용 무기"] = {
173223,
173224,
287246,
},
["Prototype Weapon Visual"] = {
173225,
},
["불타는 칼날 수정"] = {
173226,
},
["Taxi: Shadowmoon Garrison to Pinchwhistle Gearworks, Spires"] = {
173227,
},
["날카로운 발톱"] = {
173230,
202110,
204056,
204061,
204155,
210637,
231003,
234761,
268525,
303080,
394465,
472524,
},
["야만적인 회전베기"] = {
173237,
174491,
},
["강철의 전투 격노"] = {
173238,
},
["지독한 일격"] = {
173240,
221139,
339975,
},
["심리 기생체 소환"] = {
173242,
},
["강타 강타!"] = {
173243,
},
["터지는 고름"] = {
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
["덧없는 유체"] = {
173256,
},
["부정의 명령"] = {
316941,
},
["아쉬란 비행 경로"] = {
173259,
},
["파손"] = {
173261,
},
["숲의 운명"] = {
173262,
173263,
173298,
},
["가동"] = {
173264,
173676,
1247313,
1250415,
1250843,
1263098,
1294732,
},
["뼈에 사무치는 울음"] = {
207865,
},
["아쉬란으로 순간이동"] = {
173268,
176807,
176809,
},
["파괴의 분쇄"] = {
173269,
173270,
173271,
214430,
},
["불안정한 진흙 소환"] = {
173282,
},
["홀로그램 에너지"] = {
173283,
},
["Hemet's Heartseeker (DND)"] = {
173286,
},
["헤멧의 심장추적자"] = {
173288,
},
["변태한 지각체"] = {
173305,
},
["톱니 창"] = {
173307,
},
["집행"] = {
211348,
},
["피눈물의 징표"] = {
173321,
173322,
},
["뾰족한 마름쇠"] = {
173324,
173325,
173336,
1272289,
1272299,
1272346,
1289621,
},
["무장"] = {
173331,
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
},
["창조된 음식 놓기"] = {
173333,
},
["충전된 대지"] = {
173341,
258231,
},
["정복자의 공물 생성"] = {
173348,
},
["짓밟는 돌진"] = {
173350,
173351,
173352,
173384,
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
["얼음 폭탄"] = {
201986,
201989,
201993,
201994,
},
["내려치기 강타 신호"] = {
173361,
},
["Garrison - Add Vignette Icon - Enemy Invader"] = {
173364,
},
["맨손 공격 준비"] = {
173366,
},
["Pet Toy - Fetch Ball - Has Ball (Rubber Duck)"] = {
173369,
},
["Pet Toy - Fetch Ball (Rubber Duck) - Change Action Trigger"] = {
173371,
},
["흉포한 난타"] = {
173374,
173375,
173376,
},
["기력 회복주"] = {
173377,
422031,
},
["분쇄 물어뜯기"] = {
173378,
263900,
265536,
285874,
285875,
365336,
366275,
375475,
},
["신성한 광휘"] = {
349923,
},
["Botani Water Cosmetic Channel"] = {
173380,
},
["세드: 퀘스트 완료"] = {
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
["허기의 고통"] = {
173391,
},
["카이로즈의 힘"] = {
173392,
},
["세드: 퀘스트 완료 02"] = {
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
["장가라 지름길"] = {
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
["비전 환희"] = {
173410,
},
["Scroll Flip [Internal Only]"] = {
173413,
},
["부서진 뼈 생성"] = {
173417,
173492,
},
["비전 회복"] = {
173422,
},
["유물 들고 있음"] = {
173423,
},
["화형"] = {
207760,
},
["벽 밀쳐내기 효과"] = {
173433,
},
["미친 듯한"] = {
173434,
173435,
},
["고고고!"] = {
173436,
195355,
213818,
220185,
322447,
},
["멈출 수 없는 투사체"] = {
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
176251,
176331,
261953,
261968,
296413,
298285,
328803,
392319,
392729,
1313428,
1313432,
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
180787,
180788,
},
["토르모크 소환"] = {
173449,
},
["토르모크 유지"] = {
173450,
},
["토르모크 추적 퀘스트"] = {
173452,
},
["핏빛 주입"] = {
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
["의식의 힘 수치 흡수"] = {
173465,
},
["Give Captain Brak Quest Credit"] = {
173466,
},
["마력 깃든 무기"] = {
173467,
173472,
201828,
},
["의식 완료 오라"] = {
173469,
},
["카드가의 빛의 기둥"] = {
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
["빛 기둥 취소"] = {
173478,
},
["Fail - Krika Says Timeout Failure Text"] = {
173483,
},
["의식의 힘 수치 감소"] = {
173486,
},
["오우거 차원문 활성화"] = {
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
["뼈 전문의"] = {
173496,
},
["투기장 넘어뜨리기"] = {
173500,
},
["차원문 활성화 중"] = {
173503,
173553,
315118,
315119,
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
["배회하는 혼령"] = {
173519,
},
["신성한 기도"] = {
415244,
},
["대상 추적 오라"] = {
173523,
},
["강철의 별 소환"] = {
173524,
173525,
283266,
},
["어둠의 감시"] = {
173528,
},
["Copy Threat List To Vehicle"] = {
173531,
},
["위치 사수"] = {
173534,
350156,
350194,
406081,
},
["철벽 수비"] = {
173541,
},
["지옥의 불폭탄 세례 중"] = {
173546,
},
["버티기!"] = {
173549,
},
["천체의 정렬"] = {
173562,
},
["막을 수 없는 힘"] = {
173567,
351075,
},
["안전모 장착"] = {
173568,
},
["나방 인분"] = {
173569,
173570,
173573,
},
["머리 후려치기"] = {
173577,
269187,
269192,
},
["굉음의 포효"] = {
173585,
},
["핀치휘슬 기계작업장으로 이동, 첨탑"] = {
173589,
},
["갈퀴사제의 의식"] = {
173594,
173610,
},
["지옥 룬"] = {
173677,
173807,
177978,
227418,
},
["인간 숙적 선택"] = {
173598,
},
["드워프 숙적 선택"] = {
173599,
},
["노움 숙적 선택"] = {
173600,
},
["나이트 엘프 숙적 선택"] = {
173601,
},
["드레나이 숙적 선택"] = {
173602,
},
["늑대인간 숙적 선택"] = {
173603,
},
["판다렌 숙적 선택"] = {
173605,
174263,
},
["총괄 스크립트 소환"] = {
173606,
},
["빛나는 사격"] = {
173607,
173608,
173609,
},
["야생 불길"] = {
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
["숙적 모두 완료"] = {
173617,
173747,
174213,
},
["바위 기둥"] = {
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
["숙적 사격"] = {
173620,
},
["연막통"] = {
173623,
173645,
},
["비비안 추적 퀘스트"] = {
173624,
},
["에이다 브라이트돈 추적 퀘스트"] = {
173625,
},
["갈퀴사제 이샤알 추적 퀘스트"] = {
173626,
},
["델바 아이언피스트 추적 퀘스트"] = {
173627,
},
["수호병 일로나 추적 퀘스트"] = {
173628,
},
["비비안 소환"] = {
173630,
175951,
},
["에이다 브라이트돈 소환"] = {
173631,
175949,
},
["갈퀴사제 이샤알 소환"] = {
173632,
},
["델바 아이언피스트 소환"] = {
173633,
175947,
},
["수호병 일로나 소환"] = {
173634,
175943,
},
["비비안 유지"] = {
173635,
175952,
},
["에이다 브라이트돈 유지"] = {
173636,
175950,
},
["갈퀴사제 이샤알 유지"] = {
173637,
},
["델바 아이언피스트 유지"] = {
173638,
175948,
},
["수호병 일로나 유지"] = {
173639,
175945,
},
["천공 주먹"] = {
173643,
},
["Ogre Waygate - Activation"] = {
173646,
},
["토르모크 패배"] = {
173649,
173656,
},
["수호병 일로나 패배"] = {
173657,
173662,
},
["델바 아이언피스트 패배"] = {
173658,
173664,
},
["갈퀴사제 이샤알 패배"] = {
173659,
173665,
},
["에이다 브라이트돈 패배"] = {
173660,
173663,
},
["비비안 패배"] = {
173661,
173666,
},
["Kill Credit:Senior Peon II"] = {
173673,
},
["비전에 오염됨"] = {
173679,
},
["Defense of Karabor - End Scene"] = {
173681,
},
["번데기"] = {
173684,
173696,
173715,
173733,
202424,
},
["세카라, 랄쉬아라의 최후 시작"] = {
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
["Lasso Too Far Effect"] = {
173701,
},
["올가미 끊어짐"] = {
173702,
224788,
},
["무시무시한 전투 깃발"] = {
176314,
176316,
},
["Summon Scene - Chapter 09 Aftermath"] = {
173712,
},
["키건 소환"] = {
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
["추적자 변신 (2.0)"] = {
173743,
},
["Talbuk Kill Credit"] = {
173745,
},
["초강력 무기"] = {
173748,
},
["K'ara's Triumph Visual - Fires"] = {
173752,
},
["알루네스 소환 점수"] = {
173755,
},
["알루네스 처치 점수"] = {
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
["산케츠의 분노"] = {
173822,
174727,
},
["차원문 활성화"] = {
173797,
173808,
173816,
173820,
182252,
182253,
182256,
182260,
182261,
190374,
230119,
253909,
292355,
302470,
},
["Nemesis Total Quest Reset"] = {
173800,
},
["타오르는 베기"] = {
173829,
},
["불타는 칼날단"] = {
176755,
},
["사과"] = {
173844,
},
["Learn Garrison Blueprints level 1"] = {
173845,
},
["영원히 불타오름"] = {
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
["땅에서 나온 격노"] = {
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
["쌍둥이 송곳니"] = {
173869,
439518,
439520,
1272139,
},
["화염 세례"] = {
173870,
173871,
173873,
288717,
},
["룬 수정: 지옥의 불꽃"] = {
173875,
},
["타오르는 질주"] = {
173884,
173889,
173890,
174259,
174261,
174264,
},
["Intro Conversation (Horde)"] = {
173887,
},
["Bashiok Visual"] = {
173899,
},
["불안정한 피의 보주"] = {
173900,
},
["불안정한 핏빛 화살"] = {
173902,
174045,
},
["대화 수정 소환"] = {
173909,
},
["동력 두절"] = {
173912,
},
["Garrison - Attack - Shadow Council - Spawn In"] = {
173913,
},
["전율하는 대지의 룬"] = {
173917,
},
["룬 수정: 화염"] = {
173925,
},
["충돌장"] = {
173922,
},
["충돌장 폭발"] = {
173927,
},
["가로나의 우리"] = {
173928,
},
["Garrison - Attack - ALL - Carrion Worm Skirt"] = {
173934,
},
["Khaano Mushroom Visuals"] = {
173936,
},
["오우거 차원문 초기화"] = {
173938,
},
["전율하는 대지"] = {
259598,
263845,
370467,
424368,
1218248,
},
["룬 수정: 비전"] = {
173960,
},
["인간 응어리 생성"] = {
173961,
},
["물체 이송"] = {
173962,
173963,
},
["치명적인 독 약병"] = {
173964,
},
["머키 소환"] = {
173966,
194088,
194089,
299286,
299382,
},
["팡그랄의 탄생"] = {
173967,
},
["소생의 빛"] = {
173969,
},
["불꽃 주입!"] = {
173974,
173980,
},
["레오라즈 패배"] = {
173976,
173977,
},
["안주의 선물"] = {
173981,
},
["나그란드 늑대 수호자"] = {
173983,
},
["도난당한 물품 회수"] = {
173986,
},
["레오라즈 추적 퀘스트"] = {
173988,
},
["룬 수정: 영혼"] = {
174006,
},
["무효화 지대"] = {
1256000,
1256013,
1256014,
1286512,
1287010,
},
["레오라즈 소환"] = {
173993,
},
["레오라즈 유지"] = {
173995,
},
["나이트 엘프 응어리 생성"] = {
173996,
},
["드워프 응어리 생성"] = {
173997,
},
["노움 응어리 생성"] = {
173998,
},
["드레나이의 응어리 생성"] = {
173999,
},
["판다렌 응어리 생성"] = {
174000,
174290,
},
["늑대인간 응어리 생성"] = {
174002,
},
["전쟁노래의 외침"] = {
174007,
},
["꿰뚫는 단검"] = {
174013,
},
["변위 변형"] = {
174020,
174023,
},
["메아리치는 배반"] = {
174038,
174076,
},
["강화 변형"] = {
174022,
},
["Rune of Displacement Base Visual"] = {
174026,
},
["Rune of Displacement Rune Visual"] = {
174033,
},
["영혼술사 에이드라 소환"] = {
174036,
},
["토르모크 추적 퀘스트 제거"] = {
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
["늑대 우리 불태우기"] = {
174068,
},
["복제의 룬 활성화"] = {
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
["토르마크 소환"] = {
174093,
},
["전부 생성"] = {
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
["불타는 횃불"] = {
262991,
262992,
},
["병영 불태우기"] = {
174109,
},
["길어진 팔다리"] = {
174110,
174111,
},
["Cosmetic Small Fireball"] = {
174115,
},
["핏빛 광선"] = {
304591,
},
["Summon Windswept Ka'alu - Master"] = {
174121,
},
["선술집 불태우기"] = {
174122,
},
["피의 비"] = {
294584,
454024,
454030,
},
["파상 공격 1 대화"] = {
174129,
},
["Ka'alu Success"] = {
174132,
},
["무기력의 숨결"] = {
174135,
},
["Garrison - Attack - Horde Infiltrator"] = {
174136,
178668,
},
["공세 2 대화"] = {
174138,
},
["공세 3 대화"] = {
174142,
},
["투기장 철거"] = {
174144,
},
["큰 불"] = {
174150,
},
["진압의 외침"] = {
174162,
},
["Garrison - Attack - Mineral Thief"] = {
174175,
},
["평판 검사"] = {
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
["토르모크 능력: 투신"] = {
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
["광휘의 지배"] = {
174205,
174206,
174207,
},
["신성 돌파"] = {
174214,
},
["문자열 ID 제거"] = {
174226,
},
["오크 숙적 선택"] = {
174255,
},
["포세이큰 숙적 선택"] = {
174256,
},
["타우렌 숙적 선택"] = {
174257,
},
["트롤 숙적 선택"] = {
174258,
},
["블러드 엘프 숙적 선택"] = {
174260,
},
["고블린 숙적 선택"] = {
174262,
},
["북쪽 25미터 돌진"] = {
174270,
},
["복동쪽 25미터 돌진"] = {
174271,
},
["북서쪽 25미터 돌진"] = {
174272,
},
["기습 돌진"] = {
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
["오크 응어리 생성"] = {
174285,
},
["트롤 응어리 생성"] = {
174286,
},
["포세이큰 응어리 생성"] = {
174287,
},
["타우렌 응어리 생성"] = {
174288,
},
["블러드 엘프의 응어리 생성"] = {
174289,
},
["고블린 응어리 생성"] = {
174291,
},
["조리법 안내서: 풍선장어 숯불구이"] = {
174308,
},
["조리법 안내서: 모래무지 수프"] = {
174309,
},
["조리법 안내서: 물의 잔치"] = {
174310,
},
["조리법 안내서: 피의 잔치"] = {
174311,
},
["조리법 안내서: 검은바위 햄"] = {
174312,
},
["조리법 안내서: 검은바위 통구이"] = {
174313,
},
["조리법 안내서: 철갑상어 스튜"] = {
174314,
},
["조리법 안내서: 팬에서 그슬린 탈부크 고기"] = {
174315,
},
["조리법 안내서: 서리 스튜"] = {
174316,
},
["조리법 안내서: 통통 망둑어 어묵"] = {
174317,
},
["조리법 안내서: 강물하마 조림"] = {
174318,
},
["조리법 안내서: 통통 망둑어 별미"] = {
174319,
},
["조리법 안내서: 홧홧한 칼라마리"] = {
174320,
},
["조리법 안내서: 라일라크 크레페"] = {
174321,
},
["조리법 안내서: 칼라마리 크레페"] = {
174322,
},
["조리법 안내서: 갈래발굽 소시지"] = {
174323,
},
["조리법 안내서: 고르그론드 수프"] = {
174324,
},
["조리법 안내서: 전갈찜"] = {
174325,
},
["조리법 안내서: 푸짐한 엘레크 스테이크"] = {
174326,
},
["조리법 안내서: 탈라도르 코스 요리"] = {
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
["양손 무기 장착"] = {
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
["이끼 먹기"] = {
174393,
},
["무기 집기"] = {
174397,
},
["방패 장착"] = {
174398,
},
["충전 추출"] = {
174399,
},
["파수꾼 활성화"] = {
174400,
},
["지옥 회오리"] = {
192547,
},
["얼어붙은 핵"] = {
189179,
190509,
196913,
1292228,
1293880,
},
["충전 추출 완료"] = {
174408,
},
["필살탄"] = {
174411,
272936,
272940,
},
["빗발치는 탄환"] = {
174414,
184800,
184802,
184804,
},
["고정시키는 가시"] = {
174423,
},
["강철 족쇄"] = {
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
["굼벵이 격노"] = {
174427,
},
["뒤틀린 현실"] = {
174430,
403900,
},
["황천의 샘"] = {
174435,
},
["다리 골절"] = {
174438,
},
["매서운 둔기"] = {
174439,
},
["블랙핸드의 인장"] = {
174441,
174443,
174444,
},
["파쇄됨"] = {
174452,
},
["멈출 수 없는 돌진"] = {
174461,
174462,
174465,
174466,
330962,
330963,
1243993,
},
["안면 강타"] = {
174467,
},
["파쇄 X-5023"] = {
174501,
},
["L.E.A.P 규약"] = {
174502,
174504,
},
["파티 집결"] = {
174507,
345722,
},
["진균 뿌리"] = {
174523,
174526,
},
["Debug - Garrison - Attack - Cat Mark Red"] = {
174525,
},
["일로나 능력: 고대 왕의 수호자"] = {
174537,
},
["에이다 능력: 지옥불정령 소환"] = {
174550,
},
["델바 능력: 신드라고사의 숨결"] = {
174553,
},
["전쟁노래 토템 파괴"] = {
174554,
},
["비비안 능력: 유성"] = {
174557,
},
["이샤알 능력: 마지막 의식"] = {
174560,
},
["레오라즈 능력: 원시적 피의 욕망"] = {
174562,
},
["버섯 만개"] = {
174565,
178952,
},
["진균 작렬"] = {
1292177,
1305772,
1310992,
},
["방어구 수리"] = {
174566,
},
["너무 느려!"] = {
174567,
174568,
174571,
},
["목숨을 잃음"] = {
174577,
},
["불피우기"] = {
393827,
},
["게임 내 전체 월드 브로드캐스트 글 시험"] = {
174582,
},
["순간이동기 소환"] = {
174583,
174603,
},
["주술사 토템 소환"] = {
174584,
174585,
},
["수확의 낫"] = {
275355,
324424,
},
["빛의 기둥 취소"] = {
174587,
},
["Summon Beam Bunny"] = {
174588,
},
["꼬리 레이저"] = {
174590,
174591,
},
["역병 분출"] = {
1315049,
1315050,
},
["갈비 먹기"] = {
174594,
},
["닭 먹기"] = {
174598,
174778,
197742,
243870,
370740,
403448,
},
["수확용 검"] = {
174599,
},
["굴착"] = {
174600,
174601,
174607,
},
["실체 없는 무기 소환"] = {
174605,
},
["Item - Warlock WoD PvP Demonology 2P Bonus"] = {
174610,
},
["눈먼 창백어"] = {
174613,
},
["가치 있는 그릇: 테로크 변신"] = {
174616,
},
["추종자: 티살리 크로우"] = {
174618,
},
["추종자: 초루나"] = {
174619,
},
["석화됨!"] = {
174624,
},
["높은망치 짐마차"] = {
174630,
176184,
},
["Invoke Yu'lon Visual"] = {
174691,
},
["Debug - Garrison - Spellbar - Test Walla"] = {
174705,
},
["위론의 재활"] = {
174710,
},
["회오리 도끼"] = {
174717,
174720,
264114,
264141,
266191,
266192,
266206,
1251801,
1251805,
},
["지옥 폭탄"] = {
181753,
229618,
229619,
229620,
236852,
236853,
236865,
},
["점화 폭탄 떨구기"] = {
174726,
},
["총 잡기"] = {
174728,
},
["점화된 폭탄 더미"] = {
174731,
},
["포들링 걷어차기"] = {
174732,
},
["도끼 얼굴 강타"] = {
174734,
},
["진균 종양"] = {
174735,
174739,
174741,
174742,
174743,
},
["죽음의 속박"] = {
174745,
174746,
174747,
174748,
},
["아즈카 우두머리 속삭임"] = {
174751,
},
["거대한 발차기"] = {
174758,
},
["포크하르의 도끼"] = {
174759,
},
["신호 나팔"] = {
329686,
350199,
},
["라일라크 오라"] = {
174762,
174763,
},
["흙먼지 구름"] = {
174764,
246785,
454926,
464653,
},
["공문 소각"] = {
174765,
},
["살게레이의 공문"] = {
174766,
},
["경기장 설치"] = {
174767,
176148,
},
["두루마리 소환"] = {
174771,
174772,
},
["매연"] = {
174774,
468713,
1216987,
},
["부패의 트림"] = {
326175,
326177,
338679,
338706,
339347,
},
["지역 이벤트 42929를 인간사냥꾼에게 보냄"] = {
174783,
},
["투기장 디버그"] = {
174789,
},
["Raider Sack Cosmetic"] = {
174799,
},
["Garrison - Attack - Shadowmoon - Summon Summoning Circle Parent"] = {
174800,
},
["전리품 폭발"] = {
174805,
175039,
175040,
175041,
},
["공허 배출"] = {
1264569,
1281383,
},
["Garrison - Attack - Shadowmoon- Summoning Circle Spawn Aura"] = {
174813,
},
["Garrison - Attack - Shadowmoon- Summoning Circle"] = {
174814,
},
["살무사채찍 모험 대화"] = {
174815,
},
["대화 지역 트리거"] = {
174817,
},
["Garrison - Attack - Shadow Council - Summon Circle - Despawn Nearby Nodes"] = {
174818,
},
["카노의 투구"] = {
174819,
},
["수영 공격"] = {
174836,
},
["죽음 검사기"] = {
174846,
},
["\"잡동사니 재활용\" 퀘스트 포기"] = {
174851,
},
["불지옥 일격"] = {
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
["알 으깨기"] = {
174866,
174870,
175060,
},
["광석 운반"] = {
174871,
450692,
},
["불의 통로"] = {
174883,
},
["토르모크 혜택: 무기의 대가"] = {
174886,
},
["일로나 혜택: 인도의 빛"] = {
174887,
},
["에이다 혜택: 소환 의식"] = {
174889,
},
["이동됨"] = {
174890,
},
["윕슨의 일격"] = {
174891,
},
["윕슨 뒤 숨기"] = {
174895,
},
["광기의 깨물기"] = {
372557,
383452,
394287,
},
["윕슨의 분노"] = {
174899,
},
["불안정한 잿가루 지뢰"] = {
174900,
174901,
174902,
174903,
174911,
175199,
},
["델바 혜택: 죽음의 관문"] = {
174904,
},
["투기장 진영 덮어쓰기"] = {
174906,
},
["가로쉬의 족쇄"] = {
174907,
},
["비비안 혜택: 차원문: 주둔지"] = {
174909,
},
["산성등뼈 질겅이 부르기"] = {
174912,
174929,
},
["전쟁노래 유물"] = {
174913,
},
["강화!"] = {
238485,
239221,
239223,
239224,
239227,
298253,
377060,
377061,
377062,
433881,
440655,
},
["살상 명령: 윕슨"] = {
174915,
},
["전쟁노래 잔해"] = {
174918,
},
["Garrison - Attack - Intro Sound - Terrified Townie, Alliance Male"] = {
174919,
},
["도난당한 드레나이 고서"] = {
174920,
},
["새끼 늑대 잔해"] = {
174922,
},
["옹이진 뼈"] = {
174924,
},
["이샤알 혜택: 까마귀 전령"] = {
174927,
},
["관통의 투척 추가 미사일"] = {
174933,
},
["흙더미"] = {
174942,
271969,
},
["전쟁노래 잔해 소환"] = {
174946,
},
["지옥 강화"] = {
180785,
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
["새끼 늑대 잔해 소환"] = {
174948,
},
["옹이진 뼈 소환"] = {
174949,
},
["대지진의 포효"] = {
174954,
},
["Garrison - Attack - Intro Sound - Shadowmoon Summoner"] = {
174960,
},
["Garrison - Attack - Intro Sound - Horde Opportunist"] = {
174963,
},
["레오라즈 혜택: 바람예언자"] = {
174965,
},
["Unused"] = {
174966,
302140,
429884,
429886,
},
["승자 발표"] = {
174969,
},
["나그란드: 얼라이언스 비행 경로"] = {
174970,
},
["나그란드: 호드 비행 경로"] = {
174972,
},
["추종자: 아크놀 스틸브링어"] = {
174973,
},
["추종자: 갈퀴사제 이샤알"] = {
174975,
},
["손쉬운 수확"] = {
174983,
},
["추종자: 리로이 젠킨스"] = {
174984,
},
["토르모크의 검"] = {
174985,
175019,
},
["무리의 습격"] = {
174989,
1286825,
},
["추종자: 갈퀴 경비병 쿠레크"] = {
174991,
},
["무리잎새 말벌 소환"] = {
174993,
},
["Tank Healing"] = {
175000,
},
["통제불능 파생촉수"] = {
175002,
175031,
175038,
},
["쩝쩝"] = {
282087,
290290,
},
["추종자: 델바 아이언피스트"] = {
175015,
176224,
},
["일반 트리거 보내기"] = {
175016,
175073,
175079,
175080,
175211,
175213,
175214,
175249,
},
["추종자: 레오라즈"] = {
175017,
},
["되찾기"] = {
175024,
312459,
360115,
360965,
361580,
364966,
365970,
365973,
365974,
368684,
368691,
368692,
412642,
},
["추종자: 지리아크"] = {
175025,
},
["비전 소환"] = {
175028,
175029,
},
["Legendary Test Spell [INTERNAL ONLY]"] = {
175030,
},
["공성 모드"] = {
175032,
},
["전쟁의 창 전초기지에서 폭풍방패 요새로"] = {
175042,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 3 Intro] Shadowmoon"] = {
175053,
},
["드잡이"] = {
175054,
175063,
},
["원형경기장의 용사"] = {
175059,
176747,
},
["구타"] = {
175062,
253396,
449347,
469692,
},
["잘게 다지기"] = {
175064,
175066,
175067,
175068,
},
["회피의 춤"] = {
175065,
458325,
},
["틱크"] = {
175069,
},
["고렌 깨물이"] = {
175075,
},
["야금이 잠수"] = {
175082,
},
["용암수액 생성"] = {
175088,
175089,
175091,
},
["Update Resources on Apply"] = {
175090,
},
["사령관의 전투 깃발"] = {
175092,
175095,
},
["보상"] = {
175093,
175094,
178365,
178366,
351903,
461316,
},
["무쇠 살갗"] = {
175097,
},
["부정의 피"] = {
175098,
175101,
},
["선혈의 일격"] = {
175105,
},
["개인 폭발물"] = {
175109,
175137,
182438,
182453,
182699,
},
["꿀꺽"] = {
175112,
388248,
},
["주머니 운반 중"] = {
175121,
175394,
255711,
},
["그론링 타기"] = {
175125,
},
["경기장 출입 금지"] = {
175126,
},
["2단계 시작 (부서진 바닥)"] = {
175127,
},
["날뛰는 미사일"] = {
175130,
175131,
175133,
175138,
182439,
182440,
182454,
182456,
},
["폭발성 점액"] = {
175140,
175141,
},
["When All Is Aligned - 퀘스트 투명화 보기 5"] = {
175143,
},
["칼날 분쇄자"] = {
175147,
175148,
175149,
175150,
},
["피의 송곳니"] = {
175151,
},
["덥석니의 광기"] = {
175153,
},
["무리의 결속"] = {
175154,
},
["2HL 준비"] = {
175155,
},
["고통스러운 꼬집기"] = {
175156,
},
["폭풍방패 요새에서 전쟁의 창 전초기지로"] = {
175157,
177799,
},
["Outcasts Exalted Quest Launch"] = {
175159,
},
["Outcasts Exalted Quest Pusher"] = {
175160,
},
["환영: 라그나로스의 불길"] = {
175165,
},
["식사 시간이다!"] = {
175169,
175170,
175171,
175172,
},
["공허의 역장"] = {
1235726,
},
["정원의 파괴"] = {
175178,
178300,
},
["산성 지면"] = {
175179,
},
["마라아드 사라짐"] = {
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
["독이 묻은 단검"] = {
277989,
},
["Garrison - Standard Bearer - Alliance (self)"] = {
175237,
},
["Garrison - Standard Bearer - Alliance"] = {
175238,
},
["생명력 설정 (무작위 구간 65%-85%)"] = {
175248,
},
["궁지로 몰아넣기"] = {
175256,
},
["어른 고렌 땅속 숨기"] = {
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
["잿가루 상자 운반 중"] = {
175285,
},
["공허의 갑옷"] = {
175286,
},
["숀 화이트시 대화"] = {
175288,
},
["잿가루 상자 던지기"] = {
175290,
},
["어둠이 드리운다: Instantly Despawn Personal Phase"] = {
175298,
},
["Dark Side of the Moon: Instantly Despawn Personal Phase"] = {
175304,
},
["무기 시각 효과"] = {
175311,
175312,
175316,
177850,
},
["하늘빛 폭풍"] = {
175318,
},
["크로모그의 분노"] = {
175330,
175331,
},
["로켓 소리"] = {
175333,
},
["피의 후려치기"] = {
175335,
178820,
},
["\"Seeking the Truth\" - spawn check"] = {
175357,
},
["강화된 뼈"] = {
374737,
},
["The Talon King: Bonus Objective Blocker Aura"] = {
175361,
},
["산케츠"] = {
175364,
},
["날카로운 이빨"] = {
175372,
},
["시체 강타"] = {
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
["바다 카드"] = {
175389,
},
["웃음 카드"] = {
175390,
},
["Tracking Quest - See Rexxar Quest Giver 002 (Complete Quest)"] = {
175391,
},
["야만 카드"] = {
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
["강철 투사"] = {
175400,
175401,
},
["크우레의 축복"] = {
175409,
},
["빛나는 권능"] = {
175410,
175412,
},
["Akatha Cosmetics"] = {
175413,
},
["파기!"] = {
175415,
399339,
},
["영리한 변장"] = {
175416,
175819,
},
["이글거리는 바람"] = {
175421,
175423,
175424,
},
["부활 오라 없음"] = {
175422,
},
["크아라의 축복"] = {
175431,
175432,
186708,
},
["부활 오라 없음 제거"] = {
175440,
},
["파괴의 손아귀"] = {
175443,
175444,
175452,
},
["도레의 축복"] = {
175446,
175448,
175449,
},
["해골 분쇄기"] = {
175453,
175454,
},
["경례"] = {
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
["불길!"] = {
175459,
},
["노예 도우미"] = {
175460,
},
["가학적 베기"] = {
175461,
},
["광포한 휘둘러치기"] = {
175462,
1222827,
1222828,
},
["가학성 광기"] = {
175463,
},
["쓰다듬기"] = {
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
["유물 회수"] = {
175470,
},
["지옥의 비"] = {
248326,
248332,
250554,
},
["창백한 오크 공격"] = {
175491,
175505,
},
["주변의 창백한 오크"] = {
175492,
175504,
},
["마그나로크 처치 점수"] = {
175493,
175580,
177658,
},
["경기장 시작으로 순간이동"] = {
175494,
},
["뒤틀린 불길"] = {
175501,
},
["유효하지 않은 오라 취소"] = {
175496,
},
["가치 있는 그릇: 포기"] = {
175508,
},
["인도의 빛"] = {
175511,
181198,
294216,
294371,
},
["소모 대상 선택"] = {
175514,
},
["Player On Balcony A"] = {
175515,
},
["Player On Balcony B"] = {
175518,
},
["멀록 돌진"] = {
175523,
179088,
},
["차원문: 주둔지"] = {
175522,
175525,
},
["Dummy Interact (Looting)"] = {
175534,
},
["주둔지로의 첫 방문"] = {
175536,
},
["위험해!"] = {
175537,
175538,
175889,
175890,
},
["파이라가 처치 점수"] = {
175541,
},
["성스러운 중재"] = {
175552,
175553,
175893,
348505,
},
["테로크의 은총"] = {
175560,
175561,
175921,
},
["쏟아지는 창"] = {
175570,
175571,
175572,
175574,
184453,
184455,
184459,
},
["명성 기류 시각 효과"] = {
175575,
},
["불의 정수가 떨어짐"] = {
175582,
175584,
},
["살아있는 불길"] = {
175583,
},
["공허의 부름"] = {
193371,
201864,
247795,
251468,
251469,
261413,
276959,
281032,
281033,
286371,
287124,
307376,
316826,
1227304,
1228192,
1228325,
1237869,
1246134,
1246135,
1251409,
1255465,
1263867,
1263868,
1270923,
},
["퀘스트 투명화 18"] = {
175591,
},
["의회 물품: 인내"] = {
175595,
175669,
},
["의회 물품: 속도"] = {
175596,
175667,
},
["의회 물품: 재생"] = {
175597,
175662,
},
["맹렬한 도약"] = {
175598,
},
["소멸!"] = {
1303150,
1303152,
1303191,
1303213,
},
["집는 중"] = {
423485,
423490,
426798,
426801,
466771,
466794,
466800,
466804,
1242639,
1243820,
1260304,
},
["풀려난 불꽃"] = {
267473,
267493,
268598,
271297,
273233,
273235,
273240,
274564,
274568,
281428,
},
["동맥 베기"] = {
175611,
219182,
},
["점유물 불지르기"] = {
175615,
},
["촉수의 타격"] = {
245005,
},
["극심한 치명상"] = {
175624,
},
["격려의 전투 깃발"] = {
176313,
176315,
},
["분해의 룬"] = {
1236583,
},
["혼자서도 잘 해요"] = {
175655,
},
["산성의 세례를 받아라!"] = {
175659,
},
["두루마리 운반 중"] = {
175660,
263118,
303321,
},
["알까기, 두 번째 시즌"] = {
175661,
},
["의회 물품"] = {
175663,
},
["폭발성 광석 배낭"] = {
175670,
},
["빈 자루"] = {
175671,
},
["폭발성 광석 던지기"] = {
175672,
},
["쐐기꼬리 무리"] = {
175676,
175677,
},
["자연의 제어"] = {
175682,
},
["야성의 밀쳐내기"] = {
175684,
},
["저지력"] = {
175686,
},
["불능화 기술"] = {
175697,
},
["공성 포화"] = {
175703,
175704,
175705,
175706,
175709,
},
["좀도둑질"] = {
175715,
182747,
},
["좀도둑"] = {
175716,
175717,
175718,
353145,
353146,
353164,
353165,
353168,
353169,
353170,
355430,
355431,
},
["피의 격류"] = {
175721,
},
["서리늑대"] = {
175725,
},
["성기사 수호자"] = {
175733,
},
["서슬니 경호원"] = {
175735,
},
["분쇄기"] = {
175737,
395499,
445861,
},
["웃는 해골 광전사"] = {
175739,
},
["샤타리 골렘"] = {
175741,
},
["Garrison - Standard Bearer - Set New Spot (Set Guards to Ignore Combat)"] = {
175746,
},
["험악하고 날카로운 거대 발톱"] = {
175747,
},
["잿가루 숨결"] = {
175748,
},
["타오르는 수정"] = {
175750,
},
["핀치 씨"] = {
175753,
},
["알갱이 식품 공급"] = {
175758,
175794,
},
["Garrison - Guard (Battle Standard)"] = {
175760,
},
["오그론의 힘"] = {
175766,
176029,
},
["바위 더미"] = {
175772,
176610,
},
["밀하우스 복제"] = {
176196,
},
["Ultra-refined Nutrient Sphere Cosmetic"] = {
175773,
},
["드러난 보석"] = {
175777,
175778,
},
["드러난 상자"] = {
175782,
175783,
},
["도발 점액 괴물"] = {
175786,
},
["육중한 격돌"] = {
175788,
175789,
232044,
429108,
429180,
450406,
468832,
},
["드레나이 신속의 물약"] = {
175853,
},
["아라코아 노동자 구출"] = {
175795,
},
["극상의 포만감"] = {
175797,
},
["망치"] = {
175798,
259728,
281796,
363352,
375560,
375562,
},
["사기"] = {
175802,
178197,
},
["흉상"] = {
175803,
},
["우상"] = {
175805,
},
["목걸이"] = {
175807,
},
["기아의 발구르기"] = {
175810,
},
["바다 거인 임시 효과"] = {
175813,
},
["드레나이 자유 행동의 물약"] = {
175867,
299260,
},
["Feast (AI Cast)"] = {
175818,
},
["망치 소환"] = {
175822,
},
["흉상 소환"] = {
175823,
},
["목걸이 소환"] = {
175825,
},
["기아의 돌진"] = {
175826,
175846,
354255,
354259,
465785,
465791,
},
["에펙시스 에너지"] = {
175838,
175843,
},
["죽은 심장에서 그룰코르 소환"] = {
175852,
},
["마르고크 순간이동"] = {
175855,
},
["밀어닥치는 용암"] = {
175883,
175886,
},
["파로나아르 탈환: 지옥 지식의 성서 충격"] = {
175864,
},
["드레나이 투명 물약"] = {
175865,
},
["드레나이 수중 호흡의 비약"] = {
175866,
},
["순수한 분노의 물약"] = {
175868,
},
["드레나이 수면 걷기 비약"] = {
175869,
},
["전리품 파괴"] = {
175884,
},
["떠다니는 의복"] = {
175885,
175908,
},
["구덩이로 뛰어들어가기"] = {
175888,
},
["Cosmetic - Sit and Cry Breakable"] = {
175902,
},
["타오르는 학살자"] = {
175905,
},
["마르고크의 지루함 계측기"] = {
175907,
},
["고렌 등장"] = {
175911,
},
["비밀 회합 대화"] = {
175916,
},
["파쇄의 돌진"] = {
175917,
175918,
175919,
175923,
},
["지옥 혜성"] = {
175930,
176044,
176045,
176046,
},
["팽팽한 힘줄"] = {
175934,
175935,
},
["팽팽한 근육"] = {
175936,
175937,
},
["내트 페이글 소환 - 드레노어 낚시 - 주둔지 혜택"] = {
175955,
},
["전율의 발구르기"] = {
175956,
197816,
208730,
211186,
211190,
217733,
},
["소환물 감지"] = {
175958,
240669,
249282,
},
["Hold Potion"] = {
175959,
},
["Cosmetic Axe Throw"] = {
175961,
175962,
},
["퀘스트 제거"] = {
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
["전환된 악마 소환"] = {
175989,
},
["큰 오우거의 큰 맥주"] = {
175990,
},
["검은울음"] = {
175992,
},
["육중한 힘"] = {
175993,
},
["Frostfire Finale Cinematic"] = {
175994,
175995,
175996,
176929,
},
["공허에 물듦 상태"] = {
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
["용암의 고리"] = {
192571,
192631,
193353,
193354,
213212,
213216,
},
["공허의 서풍"] = {
176030,
},
["세 번의 일격"] = {
176043,
466446,
466449,
466452,
466456,
},
["케트야 슈레디온 퀘스트 점수 제공"] = {
176063,
},
["불사조의 일격"] = {
176066,
176086,
196325,
282039,
282043,
287163,
},
["시간 여행: 저주받은 땅"] = {
176068,
},
["플레이어 생명력 감시자"] = {
176073,
},
["추종자: 어둠 순찰자 벨로나라"] = {
176075,
},
["탑 마법사의 목표 대상이 되었습니다."] = {
176076,
},
["빛의 섬광 시전"] = {
176077,
176078,
},
["의지 파괴자"] = {
176079,
},
["불사조의 불길"] = {
176098,
},
["추종자: 훌다 섀도우블레이드"] = {
176101,
},
["말라다르에게 시선 고정"] = {
176102,
176103,
},
["안내"] = {
176104,
305745,
305746,
305748,
373425,
437004,
},
["변신: 지니"] = {
176110,
},
["광포한 발굽"] = {
176118,
326400,
},
["칼의 질풍"] = {
176120,
176122,
176135,
},
["굳은 잿가루"] = {
176141,
},
["정령 학살"] = {
176143,
},
["피해 노출"] = {
176145,
},
["대담한 자의 행운"] = {
176153,
176154,
},
["무료 관중 대기열의 플레이어 지정"] = {
176155,
},
["Tanaan Intro Finale Cinematic"] = {
176159,
177078,
177079,
},
["변신: 다웃파이어"] = {
176161,
},
["탑 마법사 목표 대상 오라"] = {
176162,
},
["얼어붙는 땅"] = {
176163,
176165,
},
["고대 룬"] = {
176164,
176216,
176229,
462413,
462414,
462417,
},
["공허소환사 소환 해제"] = {
176167,
},
["타오르는 화염폭풍"] = {
176171,
176183,
},
["경기장 처치 점수"] = {
176176,
176299,
},
["가몬의 영웅적 정신"] = {
176197,
},
["수수께끼 술통"] = {
176199,
176202,
176203,
176205,
176206,
176209,
},
["퀘스트 완료 전투/처치/경례"] = {
176200,
},
["모크에 소환"] = {
176201,
},
["서릿발 바람"] = {
176207,
176215,
},
["돌진 충전"] = {
176211,
},
["얼음 조각과 얼어붙은 바람"] = {
176213,
},
["강력함!"] = {
176214,
},
["바구니 차기"] = {
176222,
},
["패배자에게 꼴찌상 보내기"] = {
176223,
},
["꼴찌상 깃발"] = {
176226,
},
["격려받음"] = {
176234,
},
["강한 여파"] = {
176237,
176240,
178441,
194431,
},
["검투사 트리거 설정"] = {
176239,
},
["나무 주먹"] = {
176249,
},
["신속한 회복력"] = {
176253,
},
["노스렌드 바람"] = {
204088,
},
["맹독 일격"] = {
443397,
1287102,
1287116,
1287118,
1287121,
},
["Shadow Wraith Visual"] = {
176272,
},
["공허의 침해"] = {
176277,
178801,
},
["부흥의 물"] = {
444127,
},
["아비아나의 깃털"] = {
176286,
},
["무릎 사격"] = {
176284,
},
["Controller Bunny Area Trigger"] = {
176294,
},
["봄베이 문 개방!"] = {
176298,
},
["그림죠와 대화 점수"] = {
176304,
},
["분출하는 물보라"] = {
176305,
176307,
176308,
176311,
176317,
},
["야생의 채찍"] = {
176309,
},
["살게레이에 잠입하기"] = {
176319,
},
["샤트라스 전투 동영상"] = {
176320,
176321,
176323,
},
["오우거 우리 열쇠"] = {
176324,
},
["영원한 약속"] = {
176325,
},
["목표 광선"] = {
176329,
},
["머리 속 안개 맥주 만들기"] = {
176348,
},
["질식시키는 분말"] = {
176354,
176355,
176368,
176370,
},
["타오르는 돌진"] = {
176359,
176360,
176386,
176387,
176391,
},
["머리 속 안개 맥주"] = {
176375,
},
["Foggy Noggin Brew (Consume Brew)"] = {
176376,
},
["기름기가 많은 양고기"] = {
176382,
176383,
176384,
},
["추가 목표 점수"] = {
176385,
176423,
176448,
176450,
},
["두 번째 잔"] = {
176390,
},
["파란색과 금색의 고급 천막"] = {
176392,
},
["암흑불길 도끼"] = {
176395,
176396,
},
["파란색과 자주색의 고급 천막"] = {
176397,
},
["쐐기 목줄"] = {
176398,
176428,
},
["파란색과 녹색의 고급 천막"] = {
176399,
},
["무쇠가죽 천막"] = {
176401,
},
["추방자의 천막"] = {
176402,
},
["열쇠 고리"] = {
176403,
176406,
},
["마법부여사의 천막"] = {
176404,
},
["야만 가죽 천막"] = {
176405,
},
["대마법사의 천막"] = {
176408,
},
["투사의 천막"] = {
176409,
},
["튼튼한 천막"] = {
176411,
},
["십자군의 천막"] = {
176412,
},
["블러드 엘프 천막"] = {
176413,
},
["하이 엘프 천막"] = {
176414,
},
["데스위버의 오두막"] = {
176415,
},
["기워 붙인 막사"] = {
176416,
},
["엘룬의 은거처"] = {
176417,
},
["오그리마의 앞마당"] = {
176418,
},
["수수한 천막"] = {
176420,
},
["모피가 약간 사용된 천막"] = {
176421,
},
["화려한 얼라이언스 천막"] = {
176422,
},
["화려한 호드 천막"] = {
176424,
},
["부두교 의술사의 오두막"] = {
176425,
},
["유목민의 뾰족 지붕 천막"] = {
176426,
},
["바지, 허리띠, 셔츠 없는 세상"] = {
176443,
},
["썩은 발톱"] = {
176451,
},
["Clear Mage Bonus Objective Auras"] = {
176452,
},
["Clear Bonus Priest Objective Credit"] = {
176453,
},
["사과 투척"] = {
277339,
277938,
1284615,
},
["비전 초신성"] = {
176465,
177569,
},
["비전 조작"] = {
176466,
},
["공격 중"] = {
184391,
184397,
185280,
195340,
195341,
197759,
214212,
214213,
216075,
216076,
229466,
233794,
270127,
275239,
302317,
302325,
302330,
302339,
302340,
302341,
302342,
302343,
302344,
302346,
302347,
302349,
336774,
364089,
431337,
},
["Last Steps - Abandon"] = {
176477,
176478,
},
["태양 감옥"] = {
176479,
},
["제도용 책상 상호작용"] = {
176480,
176723,
},
["악마와 대면하기: 포기"] = {
176481,
},
["쐐기 그물"] = {
176502,
},
["드레노어 상인 주문서"] = {
176513,
},
["화염 주문 생성"] = {
176520,
},
["어둠 속에서"] = {
192428,
192431,
192432,
192439,
320003,
},
["전쟁 계획서 수집"] = {
176531,
},
["살게레이 전투 계획서"] = {
176532,
},
["시선 범위 표시기"] = {
176539,
},
["강철 호드 복병 소환"] = {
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
["가시 사슬"] = {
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
["처치 현상금"] = {
176556,
},
["강철 호드 복병 방해 소환"] = {
176561,
},
["Spawn Smoke (Spirit Lion)"] = {
176563,
},
["추종자: 밀하우스"] = {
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
["제련소의 감시자"] = {
176588,
},
["나루의 손길"] = {
238064,
},
["강철 조각"] = {
176607,
},
["부식된 조각"] = {
176609,
},
["화산가스 분출"] = {
176611,
},
["축성의 회오리"] = {
176667,
},
["산성의 유황 웅덩이"] = {
176622,
176623,
},
["절개의 일격"] = {
176628,
176631,
},
["검은바위 화염방사기"] = {
176632,
176653,
177381,
177627,
},
["비할 데 없는 잔인함"] = {
176633,
},
["살점 분쇄도끼"] = {
176634,
176635,
},
["대장간의 위안"] = {
176644,
},
["시체를 사후 세계 위상으로 이전"] = {
176650,
176651,
},
["디버그"] = {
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
["용암 격노 소환"] = {
176664,
},
["간지럼 토템"] = {
176668,
},
["티탄 구체"] = {
176674,
},
["영혼 들이마시기"] = {
176699,
176700,
178485,
},
["레오라즈 행위자 소환"] = {
176682,
},
["초강력 발구르기"] = {
176683,
336666,
336667,
336668,
336669,
},
["신성한 강타"] = {
176689,
176694,
},
["비전신성"] = {
176690,
},
["샤트라스 방어 시스템"] = {
176693,
176697,
},
["해골 조각"] = {
176695,
},
["Tier 1 Kill Credit"] = {
176698,
},
["오른쪽 사슬"] = {
176703,
},
["왼쪽 사슬"] = {
176705,
},
["폭발성 강철의 별"] = {
176717,
177472,
},
["비명 오라"] = {
176744,
},
["수정"] = {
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
207885,
309463,
423967,
1243781,
1246077,
},
["펑!"] = {
176763,
448608,
1258150,
},
["용사의 돌"] = {
176764,
},
["휘발성 파열!"] = {
176765,
},
["경고!"] = {
176781,
338151,
},
["생명의 에너지"] = {
177479,
},
["영혼구원자"] = {
176787,
},
["영혼거울"] = {
176788,
176789,
},
["회복의 에너지"] = {
177480,
},
["사료 음식"] = {
176797,
},
["영혼들의 축복"] = {
176798,
},
["퀘스트 완료: 37318"] = {
176801,
},
["아쉬란으로 순간이동 - 호드"] = {
176802,
},
["퀘스트 수락: 37318"] = {
176808,
},
["쿡쿡 찌르기"] = {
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
["선조의 기억"] = {
176832,
},
["Generic Play Temp Mono"] = {
176834,
},
["Fate of Karabor Music Timer"] = {
176835,
178705,
},
["망치 없음"] = {
176839,
},
["포자"] = {
176847,
405648,
405649,
1294524,
},
["재앙의 격돌"] = {
176851,
176852,
176854,
176855,
},
["거대한 덩굴"] = {
176856,
176857,
176858,
176860,
},
["천상의 격노"] = {
232861,
},
["빈틈 없는 수비"] = {
176869,
},
["다선 번째 단서 시작"] = {
176872,
},
["주둔지 - 공격 - 주변 빛 - 오우거"] = {
176877,
},
["Battle for Shattrath Cinematic"] = {
176880,
},
["이렐에게 시선 고정"] = {
176886,
},
["가시 소환"] = {
272752,
},
["파론디스의 일지"] = {
177080,
},
["전쟁군주의 깃발"] = {
176901,
},
["Decontamination Credit"] = {
176908,
},
["톱니 단검"] = {
176916,
},
["겨울맞이 축제 야수군주 다르마크"] = {
176919,
},
["겨울맞이 축제 화염칼날 카그라즈"] = {
176920,
},
["크리스마스 도살자"] = {
176921,
},
["겨울맞이 축제 사령관 탈베크"] = {
176922,
},
["겨울맞이 축제 넬쥴"] = {
176923,
},
["겨울맞이 축제 오시르"] = {
176924,
},
["겨울맞이 축제 구그로크"] = {
176925,
},
["겨울맞이 축제 영혼술사 니아미"] = {
176926,
},
["미트볼"] = {
231702,
},
["밀하우스 마나스톰"] = {
220213,
},
["티살리 크로우"] = {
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
["응시하는 눈"] = {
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
["위생처리"] = {
177086,
1284159,
},
["신속한 단검 던지기"] = {
177094,
},
["제련장인의 활력"] = {
177096,
},
["스랄을 위한 정의: 시나리오 순간이동에서 동영상 재생"] = {
177101,
},
["Special - Expansion Post-Launch Patch Quest Launch [DND] - JSB"] = {
177111,
},
["검투사 도약"] = {
177148,
177149,
177151,
},
["굉음의 외침"] = {
177150,
},
["신속한 칼날발톱"] = {
177153,
177156,
177162,
},
["훼방의 외침"] = {
177155,
220977,
301548,
301559,
301570,
317745,
386071,
427609,
},
["육중한 발차기!"] = {
177157,
},
["코를로크의 친구"] = {
177164,
},
["칼날 휘돌기"] = {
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
["세계파괴자 던지기"] = {
177183,
177184,
177186,
},
["세계파괴자"] = {
177187,
370512,
},
["샤타리 수호병"] = {
177195,
},
["Magma Elemental Spawn Cosmetic"] = {
177196,
178451,
},
["도발 깃발 얼라이언스"] = {
177200,
},
["도발 깃발 호드"] = {
177201,
},
["도발 깃발 전쟁군주"] = {
177202,
},
["박쥐 애완동물 소환"] = {
177204,
},
["과충전된 파괴전차 생성"] = {
177205,
},
["과충전된 공성 전차 생성"] = {
177208,
},
["공허 불꽃의 길"] = {
177211,
},
["화염의 길"] = {
177245,
201909,
},
["네테라의 빛"] = {
177220,
184978,
},
["시나리오 퀘스트 포기"] = {
177249,
},
["영혼절단"] = {
206232,
208830,
220957,
221064,
221065,
227070,
227293,
227294,
},
["정조준"] = {
288613,
},
["상록숲"] = {
392167,
1244286,
1244315,
1244331,
1244470,
},
["사지절단기"] = {
177577,
},
["수력 분쇄기 10000"] = {
177275,
177276,
177277,
},
["주문 1"] = {
177294,
},
["주문 2"] = {
177295,
},
["주문 3"] = {
177296,
},
["공허의 세계"] = {
177297,
},
["주문 5"] = {
177298,
},
["주문 6"] = {
177299,
},
["주문 7"] = {
177300,
},
["선조 대화 오라"] = {
177313,
},
["AoE - Dummy - 60"] = {
177316,
},
["폭포 안개"] = {
177321,
},
["TEST - DND"] = {
177322,
177323,
},
["퀘스트 완료 - 퀘스트 NPC 확인"] = {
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
["환영 제거"] = {
177355,
404510,
411047,
},
["검은바위 강선"] = {
177364,
},
["데시쿠스 소환 시각 효과"] = {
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
["수집한 유물"] = {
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
["까마귀 변신"] = {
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
["암흑점술가의 마법장"] = {
177437,
},
["훈련 중인 탈것 호루라기: 탈부크"] = {
177440,
},
["훈련 중인 탈것 호루라기: 갈래발굽"] = {
177441,
},
["훈련 중인 탈것 호루라기: 멧돼지"] = {
177442,
},
["훈련 중인 탈것 호루라기: 강물하마"] = {
177443,
},
["훈련 중인 탈것 호루라기: 엘레크"] = {
177444,
},
["훈련 중인 탈것 호루라기: 늑대"] = {
177445,
},
["시간의 모래 소환"] = {
177447,
177448,
177463,
},
["Learn Blueprints - Max Level Cheat Only"] = {
177449,
},
["비르쿠스 취소"] = {
177450,
},
["Max Level Cheater Realm Aura - ONLY MAX LEVEL BETA (JP3)"] = {
177451,
},
["Award Loot - PvP - Battleground - Loser - Silver"] = {
177453,
},
["물에 잠긴 정원 엘프와 약간 우호적"] = {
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
["잠꾸러기 도우 수호자 오라 - 성공"] = {
177471,
},
["치유 담당"] = {
177474,
1254763,
},
["Loading End [DNT]"] = {
177482,
},
["Garrison - Attack - Summon Hungry Goren Kill Credit"] = {
177486,
},
["부서진 바닥"] = {
177487,
},
["가크의 수은 용액"] = {
177488,
177821,
},
["잘루크의 생강 맥주"] = {
177491,
177841,
},
["Tracking Quest - See Qiana Moonshadow - Follower Quest (Complete Quest)"] = {
177492,
},
["Tracking Quest - See Qiana Moonshadow - Follower Quest (Clear Quest)"] = {
177493,
},
["프리스키의 불꽃물"] = {
177495,
177830,
},
["그롬카르 탄산수"] = {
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
["잠꾸러기 도우 소환 - 성공"] = {
177540,
},
["엘레크 먹기"] = {
177580,
},
["되살아난 영혼 생포"] = {
177583,
},
["생포한 되살아난 영혼"] = {
177585,
},
["겁주기"] = {
395049,
},
["Garrison - Attack - Flame Tank Spawn Sound"] = {
177588,
},
["Magma Channeling [INTERNAL ONLY]"] = {
177589,
},
["얼음 파편 소환"] = {
177599,
},
["바람 질주"] = {
393412,
},
["꼬꼬마 비행기 소환"] = {
177610,
177611,
},
["100X Horde 99 Currency Turn-in"] = {
177612,
},
["시한 폭탄 소환 해제"] = {
177624,
},
["불 붙음"] = {
177625,
283112,
283862,
},
["화염방사기 소환"] = {
177628,
},
["초고열 화염방사기"] = {
177636,
},
["알파"] = {
177646,
},
["주문 8"] = {
177648,
},
["주문 9"] = {
177649,
},
["부글거리는 이끼"] = {
177653,
},
["피망치 처치 점수"] = {
177659,
},
["Jump Down [DNT]"] = {
177662,
177663,
1241960,
},
["검투사의 힘"] = {
177666,
},
["훈증 소독"] = {
177670,
},
["Burn Tavern"] = {
177671,
},
["바위벌레 땅속 숨기"] = {
177694,
},
["Ga'nar Holds Skulls [INTERNAL ONLY]"] = {
177697,
},
["얼라이언스 돌진"] = {
177701,
},
["호드 돌진"] = {
177702,
},
["치유의 나무"] = {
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
["고폭성 잿가루지뢰"] = {
177710,
177712,
177727,
177729,
177817,
},
["기억 A"] = {
177715,
},
["Explosive Slag Mine Kill Credit"] = {
177716,
},
["파론디스 정신 집중"] = {
177720,
},
["No Broken Bones"] = {
177721,
},
["마법의 물"] = {
177722,
298347,
},
["기억 A: 장면 발동"] = {
177723,
},
["Durotan's Discarded Axe [INTERNAL ONLY]"] = {
177724,
},
["Debug - Garrison - Push Advert - Tour Guide"] = {
177726,
},
["기억 B"] = {
177728,
},
["광분한 물"] = {
177732,
177733,
},
["Doug Test - Script"] = {
177747,
},
["내구도 감소 완화 (영광의 진격로)"] = {
177748,
},
["Awbee's Player Ping"] = {
177753,
},
["파론디스 소환"] = {
177755,
177816,
178100,
},
["Cosmetic Shadow Channel"] = {
177757,
},
["Give Iyu Quest Credit"] = {
177758,
},
["Ga'nar's Discarded Axe [INTERNAL ONLY]"] = {
177770,
},
["파론디스/이드리 수호자 오라"] = {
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
["만드라고라 씨앗 소환"] = {
177788,
},
["기억 C"] = {
177789,
},
["기억 D"] = {
177798,
},
["전쟁의 창 전초기지에거 폭풍방패 요새로"] = {
177801,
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
["거수 소환"] = {
177818,
1266486,
},
["고기 제품 1"] = {
177827,
},
["고기 제품 2"] = {
177828,
},
["모피 제품 1"] = {
177829,
},
["모피 제품 2"] = {
177831,
},
["가죽 제품 1"] = {
177832,
},
["가죽 제품 2"] = {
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
["가즈로의 해결책 소환 가능"] = {
177843,
},
["알 깨기"] = {
177853,
227306,
},
["바람 속의 불씨"] = {
177854,
177858,
177859,
},
["엉겅퀴 꼬리 과일 먹기"] = {
177857,
},
["진짜 대장은 우두머리 웨일벨리: 우두머리 웨일벨리 소환"] = {
177867,
},
["진짜 대장은 우두머리 웨일벨리: 빌지러더 소환"] = {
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
["충격의 숨결"] = {
177887,
},
["방향 조절"] = {
177889,
},
["Ritual of Destruction [DNT]"] = {
177893,
177894,
177895,
177899,
},
["오우거 우리 열기"] = {
177897,
},
["번개 뱉기"] = {
177901,
177902,
},
["Spawn [DNT]"] = {
177903,
1227896,
1255222,
},
["맹독 막"] = {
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
["피티 소환"] = {
177914,
},
["피트 2세 소환"] = {
177915,
},
["꼬마 피터 소환"] = {
177916,
},
["힘의 기둥"] = {
177921,
447034,
447035,
447044,
447050,
447053,
447058,
447194,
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
["암흑 잔류물"] = {
181205,
191453,
},
["불의 세례"] = {
177930,
177933,
298991,
},
["사절의 송신기"] = {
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
["몽롱한 맹습"] = {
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
["원시의 회복"] = {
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
["소용돌이 시험용"] = {
177982,
178962,
178979,
178980,
179086,
188933,
},
["석실 문 밀쳐내기 동"] = {
177984,
},
["Garrison - Attack - Genesaur Intro Sound (Primals Boss)"] = {
177985,
},
["석실 문 전기"] = {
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
["서슬송곳니 소환"] = {
178017,
},
["이벤트: 마력 깃든 광석 수집"] = {
178019,
},
["이벤트: 되살아난 영혼"] = {
178020,
},
["이벤트: 오우거 불길"] = {
178021,
},
["이벤트: 경기장 경주"] = {
178022,
},
["눈 없음"] = {
178027,
},
["기억 D: 아즈샤라 보기"] = {
178029,
},
["Kill Credit [INTERNAL ONLY]"] = {
178041,
},
["플레이어 대화"] = {
178049,
},
["닻 던지기"] = {
178065,
178067,
178068,
},
["Random Infection [DNT]"] = {
178066,
},
["노예 동굴로 순간이동"] = {
178078,
},
["아티사 소환"] = {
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
["도전 모드 시작"] = {
178092,
1259952,
},
["사슬 평온"] = {
178096,
},
["나가 A 소환"] = {
178097,
},
["나가 B 소환"] = {
178098,
},
["나가 C 소환"] = {
178099,
},
["잠꾸러기 도우 소환 - 실패"] = {
178106,
},
["잠꾸러기 도우 수호자 오라 - 실패"] = {
178108,
},
["Stat Negation Aura - Sub 10 - Strength/Intellect"] = {
178112,
},
["Stat Negation Aura - Sub 10 - Agility/Intellect"] = {
178113,
},
["배밑살이의 애완동물: 오쿠나 롱터스크 소환"] = {
178117,
},
["가속화된 배움"] = {
178119,
},
["탈옥"] = {
178120,
178124,
178126,
178128,
463988,
},
["축적된 힘"] = {
1296930,
},
["진짜 대장은 우두머리 웨일벨리: 난폭파도 해적 소환"] = {
178127,
},
["진짜 대장은 우두머리 웨일벨리: 쿨 티라스 해병 남성 소환"] = {
178133,
},
["진짜 대장은 우두머리 웨일벨리: 쿨 티라스 해병 여성 소환"] = {
178137,
},
["Wolf Aggro"] = {
178138,
},
["진짜 대장은 우두머리 웨일벨리: 브리쿨 작살병 소환"] = {
178141,
},
["Dummy Aura - See Closed Heart of Gorgorek (Garrison Attack)"] = {
178142,
},
["Cancel Dummy Aura - See Closed Heart of Gorgorek"] = {
178143,
},
["진짜 대장은 우두머리 웨일벨리: 잔달라리 공격병 소환"] = {
178145,
},
["진짜 대장은 우두머리 웨일벨리: 스팀휘들 로켓병 소환"] = {
178148,
},
["Abandon Quest Cleanup"] = {
178151,
178483,
178572,
},
["Rally To Party"] = {
178158,
178159,
},
["Botani Mutagen Cosmetic Channel"] = {
178171,
178172,
},
["환영: 나비"] = {
178174,
},
["움푹 꺼진 산의 심장"] = {
178191,
},
["폭발하는 구근"] = {
178192,
},
["텍터스의 자갈 피해 감소"] = {
178193,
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
["어둠땅 입장"] = {
178244,
},
["Tectus Mote Death [DO NOT LOCALIZE]"] = {
178246,
},
["상급 마법의 카드"] = {
178249,
},
["공포에 휩싸인 질주"] = {
178256,
},
["의식용 돌 충돌"] = {
178257,
178258,
},
["전투 시작 처치 점수"] = {
178259,
},
["Ball and Chain [DNT]"] = {
178263,
},
["1라운드 시작!: 배밑살이 차량 타기 주문"] = {
178267,
},
["1라운드 시작!: 배밑살이 소환"] = {
178268,
},
["땜장이왕 멕카토크에게 구속"] = {
178270,
},
["1라운드 시작!: 배밑살이의 출구 좌석 주문"] = {
178272,
},
["아옳옳롤로롫!"] = {
178273,
},
["Gul'dan SFX"] = {
178274,
},
["Cosmetic - Cloying Incense"] = {
178275,
},
["파르제쉬 소환"] = {
178278,
},
["구원자 알다르에게 구속"] = {
178280,
},
["너 자신을 구하라: 파론디스 탈것 소환"] = {
178283,
},
["파론디스의 해명"] = {
178284,
},
["너 자신을 구하라: 순간이동 들어가기 시작 지점"] = {
178285,
},
["어둠의 사제 사비스에게 구속"] = {
178287,
},
["너 자신을 구하라: 분신 소환"] = {
178288,
},
["앤빌마에게 구속"] = {
178289,
},
["이렐의 망치"] = {
178290,
},
["추종자: 대모 게야"] = {
178303,
},
["추종자: 명예로운 칼고르"] = {
178304,
},
["환영: 영광스러운 압제"] = {
178308,
},
["환영: 원시의 승리"] = {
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
["호위 완료"] = {
178327,
},
["Cosmetic: Cancel Dummy Aura - See Maraad Static 002"] = {
178328,
},
["Play Cho'Gall Scene"] = {
178333,
},
["선원 구출"] = {
178335,
},
["Cancel Maraad Escort Phase"] = {
178336,
},
["바위 으깨기"] = {
178337,
222378,
222397,
222417,
1306192,
},
["비행 경로 소환"] = {
178339,
296011,
296024,
349039,
349804,
349884,
349885,
363915,
},
["Garrison Combat Throttle"] = {
178343,
},
["Maraad Escort Range Check"] = {
178344,
},
["너 자신을 구하라: 아티사 소환 A"] = {
178347,
},
["너 자신을 구하라: 파르제쉬 소환 A"] = {
178348,
},
["너 자신을 구하라: 아티사 소환 B"] = {
178349,
},
["너 자신을 구하라: 파르제쉬 소환 B"] = {
178350,
},
["너 자신을 구하라: 파르제쉬 소환 C"] = {
178356,
},
["팡그랄"] = {
178358,
},
["크로너스"] = {
178359,
},
["얼라이언스 대장"] = {
178360,
},
["호드 대장"] = {
178361,
},
["전쟁의 창 검투사"] = {
178362,
},
["폭풍방패 검투사"] = {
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
["오우거 왕 코를로크"] = {
178380,
303877,
},
["심장 박동"] = {
178384,
271708,
},
["카드가의 탑으로 순간이동"] = {
178386,
},
["대마법사의 눈"] = {
178387,
205305,
},
["Grab Cage [DNT]"] = {
178388,
},
["Put Cage Down [DNT]"] = {
178391,
},
["꽤나 긴 산책: 알드리스 소환"] = {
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
["놓는 중"] = {
178402,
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
1295820,
1303118,
1310793,
1310984,
},
["The Avatar of Terokk: Bonus Objective Blocker Aura"] = {
178403,
},
["시간여행 깃털 낙하"] = {
178404,
},
["Invasion Cooldown"] = {
178438,
},
["고렌 구멍"] = {
178443,
},
["고렌 구멍 붕괴"] = {
178446,
},
["산성등딱지 고렌 소환"] = {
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
["초정신적 광선"] = {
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
["싸움꾼의 먹거리"] = {
178475,
},
["강철의 별 무리"] = {
178477,
},
["술통 마시기"] = {
178478,
},
["상부의 칙령"] = {
178487,
178488,
},
["동메달 보상"] = {
178490,
},
["은메달 보상"] = {
178491,
},
["금메달 보상"] = {
178492,
182787,
},
["전쟁결속사의 잉크"] = {
178497,
},
["바위웅덩이의 미래: 퀘스트 시작 역순 시전"] = {
178498,
},
["해골 불러내기"] = {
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
["무효화의 룬"] = {
178529,
},
["룬 순간이동"] = {
178530,
},
["얼라이언스 보상"] = {
178531,
},
["호드 보상"] = {
178533,
},
["흑마법사 관문"] = {
178534,
178535,
},
["늑대 기수"] = {
178536,
},
["폭풍방패 기수"] = {
178537,
},
["마법사 차원문"] = {
178538,
178539,
356697,
},
["왕의 감옥"] = {
178546,
178547,
178548,
},
["Participation Award"] = {
178544,
},
["길잡이: 백발백중"] = {
178549,
},
["드레나이 막자 사발 빌리기"] = {
178550,
},
["살아 있는 폭탄"] = {
178551,
},
["긴 도화선"] = {
178554,
},
["불안정한 폭탄"] = {
271045,
271047,
271050,
368957,
368969,
},
["Rune of Nullification Base Visual"] = {
178559,
},
["최종"] = {
178560,
203996,
232894,
1237180,
1247566,
1250477,
1269656,
1278213,
1281974,
1281975,
1286099,
},
["Dummy Aura - Garrison Intro - On quest \"For the Alliance\""] = {
178563,
},
["탑승 인원 내보내기 5 / 차단"] = {
178566,
},
["족쇄 파괴자"] = {
178567,
},
["암흑 깨어남 음악"] = {
178571,
},
["주의 플레이어 감지"] = {
178573,
},
["증오갈퀴 공물 열쇠"] = {
178575,
},
["원시의 분노: 포기"] = {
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
["암살자의 목표"] = {
178593,
},
["쇠약의 오라"] = {
178594,
440059,
449587,
},
["Downsizing the Darktide - Apply Aura \"Summon Haratha\""] = {
178595,
},
["업적 부여"] = {
178605,
},
["Garrison Follower Invis"] = {
178606,
},
["암살의 일격"] = {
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
["부상도 35%"] = {
178638,
},
["부상도 20%"] = {
178639,
},
["Garrison - Attack - Shadowmoon Spawn in, Pre-"] = {
178645,
},
["현실로 복귀"] = {
178648,
296300,
},
["재집결"] = {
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
},
["Lava Slashes Reverse Cast"] = {
178674,
},
["Garrison - Walla Generator - Town Hall"] = {
178675,
},
["주둔지 - 벽 생성기 - 선술집"] = {
178678,
},
["Speed [DNT]"] = {
178681,
},
["상자 운반 중 (오크 남성)"] = {
178683,
},
["부상당한 추종자"] = {
178684,
},
["감화"] = {
178690,
178694,
190495,
227099,
320105,
390676,
390677,
},
["상호작용 범위 덮어쓰기 - 20미터"] = {
178706,
},
["영혼의 낫: 퀘스트 수락 - 영혼착취자 알라리 소환"] = {
178711,
},
["지역 트리거"] = {
178712,
190437,
190438,
197825,
212757,
233540,
256048,
306441,
306442,
306937,
306938,
312089,
366492,
},
["나가 소환 (덮개)"] = {
178714,
},
["Error If Too Many Players"] = {
178715,
},
["장식 - 족쇄 (단계 완료 시 사슬 부서지는 소리)"] = {
178744,
},
["테론고르 도입부"] = {
178749,
},
["영혼의 낫: 영혼착취자 알라리 소환 유지"] = {
178750,
},
["악마의 영혼: 영혼 보석 변신"] = {
178752,
},
["악마의 영혼: 영혼 화살"] = {
178753,
},
["짠바다 독"] = {
178755,
},
["생물 - 자살 (머리 폭발!)"] = {
178756,
},
["너 자신을 구하라: 끌기 오라"] = {
178757,
},
["너 자신을 구하라: 밧줄 A"] = {
178758,
},
["너 자신을 구하라: 플레이어 A 소환"] = {
178759,
},
["너 자신을 구하라: 밧줄 B"] = {
178760,
},
["너 자신을 구하라: 플레이어 B 소환"] = {
178761,
},
["영혼 포획"] = {
178763,
},
["장식 - O_Egg_05 운반하는 고블린"] = {
178767,
},
["Queen's Reprisal Sailor: Forsaken Food Rides Mak'rana Elder Vehicle"] = {
178774,
},
["Cancel Spell - Trigger Multi Spell - Garrison Intro (Portal Summons)"] = {
178778,
},
["죽음의 장막"] = {
178780,
178781,
243853,
331971,
},
["여왕의 보복호 선원: 포세이큰 식량 고기 덩어리"] = {
178785,
},
["Dummy Aura - See Second Velen - backup for quest \"Finding a Foothold\""] = {
178788,
},
["허수아비에 PvP 규칙 적용됨"] = {
178806,
228695,
},
["Spawn - Cosmetic"] = {
178809,
},
["All Due Respect: Abandon Cleanup 1"] = {
178817,
},
["소용돌이 시험용 - 효과 시험 - 50% - AWK"] = {
178836,
},
["Energize [DNT]"] = {
178844,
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
["파로나아르: 코르바스 블러드쏜 소환"] = {
178860,
},
["Maiden Abandon Cannon"] = {
178861,
},
["RBG Win Loot Roll"] = {
178867,
},
["Stampede"] = {
178875,
},
["Teron'gor Intro"] = {
178880,
},
["나가 소환 D"] = {
178884,
},
["수호물 재점화: 수호물 재점화"] = {
178889,
},
["아코그 정화"] = {
178900,
178905,
},
["간수의 수호물"] = {
178902,
},
["멋진 복면"] = {
178906,
},
["오쿠나 롱터스크: 장식 은신"] = {
178907,
},
["사기 진작의 묘수: 우까까 두까까 병 던지기"] = {
178908,
},
["심리 기생체 무리"] = {
178921,
},
["불편한 진실: 스텔라고사 탈것 소환"] = {
178923,
188358,
},
["숨을 곳은 없다"] = {
178927,
},
["휩쓰는 돌진"] = {
178928,
},
["사악한 계략: 악마사냥꾼 소환 - 블러드 엘프 여성"] = {
178934,
},
["차량 축소"] = {
178935,
},
["땅굴"] = {
178936,
},
["일만 년 전: 장면 재생 - 발샤라의 의회"] = {
178938,
},
["영혼의 낫: 낫 광선"] = {
178939,
},
["조각난 영혼"] = {
178940,
184186,
204254,
209651,
209687,
209693,
209788,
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
1226493,
1238732,
1238733,
1238734,
1270641,
1285387,
},
["끌어당기는 진균"] = {
178954,
178955,
178996,
179067,
},
["버섯 있음"] = {
178958,
},
["스텔라고사 구출: 스텔라고사 소환"] = {
178960,
},
["영혼 삼키기"] = {
234822,
240014,
336772,
336779,
337754,
},
["이드리 소환"] = {
178969,
},
["영혼의 낫: 악마 영혼 1 풀어주기"] = {
178973,
},
["악마의 영혼: 영혼의 보석 신호"] = {
178974,
},
["멋진 복면 추적자"] = {
178975,
},
["대화 들림"] = {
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
["탈출의 차원문"] = {
178997,
406141,
1244962,
},
["걸신들린 거인"] = {
178998,
},
["어둠의 거한"] = {
178999,
},
["파도 창"] = {
179042,
},
["나르탈라스의 운명: 장면 재생 - 기억"] = {
179022,
},
["복어"] = {
179023,
179040,
218504,
299329,
299330,
299342,
301809,
},
["안전 방울"] = {
179038,
197875,
299344,
},
["정신융합"] = {
179052,
231114,
232200,
},
["멀록 대행진"] = {
299362,
},
["장식 넘어뜨리기"] = {
179070,
},
["우블리온에게 제압됨"] = {
179073,
},
["Clear Four Winds [DNT]"] = {
179081,
},
["물에 잠긴 정원 인사"] = {
179083,
},
["인사 지역 트리거"] = {
179084,
},
["뱀 돌진"] = {
179089,
240580,
240592,
},
["폭풍 부르기"] = {
179090,
224842,
224846,
224847,
224848,
246243,
381305,
},
["Garrison - Construct - Summon"] = {
179106,
},
["아이템 - 공격대 찾기 T17 천 공격 4P 보너스"] = {
179107,
},
["아이템 - 공격대 찾기 T17 천 공격 2P 보너스"] = {
179108,
},
["아이템 - 공격대 찾기 T17 천 치유 2P 보너스"] = {
179110,
},
["아이템 - 공격대 찾기 T17 천 치유 4P 보너스"] = {
179111,
},
["빛의 파도"] = {
283587,
283590,
283598,
284530,
},
["아이템 - 공격대 찾기 T17 가죽 근접 2P 보너스"] = {
179114,
},
["아이템 - 공격대 찾기 T17 가죽 근접 4P 보너스"] = {
179115,
},
["기력의 쇄도"] = {
179116,
},
["아이템 - 공격대 찾기 T17 가죽 주문 2P 보너스"] = {
179117,
},
["아이템 - 공격대 찾기 T17 가죽 주문 4P 보너스"] = {
179118,
},
["아이템 - 공격대 찾기 T17 가죽 치유 2P 보너스"] = {
179121,
},
["아이템 - 공격대 찾기 T17 가죽 치유 4P 보너스"] = {
179122,
},
["아이템 - 공격대 찾기 T17 가죽 방어 2P 보너스"] = {
179127,
},
["아이템 - 공격대 찾기 T17 가죽 방어 4P 보너스"] = {
179128,
},
["노련한 반사신경"] = {
179129,
},
["아이템 - 공격대 찾기 T17 사슬 민첩 2P 보너스"] = {
179130,
},
["아이템 - 공격대 찾기 T17 사슬 민첩 4P 보너스"] = {
179131,
},
["돋아나는 쐐기"] = {
179132,
},
["아이템 - 공격대 찾기 T17 사슬 주문 2P 보너스"] = {
179133,
},
["아이템 - 공격대 찾기 T17 사슬 주문 4P 보너스"] = {
179134,
},
["전기 구체"] = {
179135,
1289165,
1289169,
1289177,
},
["아이템 - 공격대 찾기 T17 사슬 치유 2P 보너스"] = {
179137,
},
["아이템 - 공격대 찾기 T17 사슬 치유 4P 보너스"] = {
179138,
},
["아이템 - 공격대 찾기 T17 판금 근접 2P 보너스"] = {
179139,
},
["아이템 - 공격대 찾기 T17 판금 근접 4P 보너스"] = {
179140,
},
["아이템 - 공격대 찾기 T17 판금 방어 2P 보너스"] = {
179142,
},
["아이템 - 공격대 찾기 T17 판금 방어 4P 보너스"] = {
179143,
},
["강철의 벽"] = {
179144,
203261,
253428,
},
["아이템 - 공격대 찾기 T17 판금 치유 2P 보너스"] = {
179145,
},
["아이템 - 공격대 찾기 T17 판금 치유 4P 보너스"] = {
179146,
},
["룬 A"] = {
179151,
},
["룬 B"] = {
179152,
},
["룬 C"] = {
179153,
},
["퀘스트 완료 - 마법학자 가루호드 소환"] = {
179162,
},
["도약 가능: 퀘스트 완료"] = {
179173,
},
["명예 수여 - PvP - 전장 - 승자"] = {
179176,
},
["명예 수여 - PvP - 전장 - 패자"] = {
179177,
},
["모자 잃어버림"] = {
179179,
},
["모자 없음"] = {
179180,
},
["영혼의 낫: \"영혼 보석 속에서\" 오라 취소"] = {
179182,
},
["영혼 보석 속에서"] = {
179183,
},
["영혼의 낫: 악마 영혼 2 풀어주기"] = {
179184,
},
["나르탈라스 대학 위장복"] = {
179190,
},
["파론디스 좌석 전환"] = {
179195,
},
["조종사 1 감지"] = {
179208,
},
["조종사 2 감지"] = {
179209,
},
["왼쪽 프로펠러"] = {
179210,
},
["오른쪽 프로펠러"] = {
179211,
},
["우두머리 감정표현 1"] = {
179212,
},
["운전기사 딸린 호토바이"] = {
179214,
},
["우두머리 감정표현 2"] = {
179216,
},
["실체 없는 절멸"] = {
179218,
},
["실체 없는 지옥 폭탄"] = {
181822,
},
["Ominous Portents: All-Seeing Eye's Moonbeam"] = {
179221,
},
["Efflovenn"] = {
179222,
},
["Spellbar - Powermonger, Pedestrian, Basic"] = {
179231,
},
["우두머리 감정표현 3"] = {
179232,
},
["우두머리 감정표현 4"] = {
179233,
},
["우두머리 감정표현 5"] = {
179234,
},
["우두머리 감정표현 6"] = {
179235,
},
["우두머리 감정표현 7"] = {
179236,
},
["우두머리 감정표현 8"] = {
179237,
},
["우두머리 감정표현 9"] = {
179238,
},
["우두머리 감정표현 10"] = {
179239,
},
["우두머리 감정표현 11"] = {
179240,
},
["해저 잠수모"] = {
179241,
},
["Spellbar - Rocketeer, Pedestrian, Basic"] = {
179242,
},
["Spellbar - Wanderluster, Pedestrian, Basic"] = {
179243,
},
["운전기사 소환"] = {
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
["강화골렘"] = {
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
["방랑콥터"] = {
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
["상태"] = {
179293,
197683,
277711,
},
["재사용"] = {
179295,
193072,
200239,
237659,
367529,
1285773,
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
["드레나이 야외 홀로그램 영사기"] = {
179311,
},
["보조 동력 전환"] = {
179325,
},
["수리 서브시스템 가동"] = {
179326,
},
["비상 자가 수리"] = {
179327,
},
["레이저 충전"] = {
179329,
},
["레이저 발사"] = {
473957,
473979,
},
["비상 자가 수리 신호"] = {
179332,
},
["삼지창 장착 완료"] = {
179336,
202204,
267797,
},
["점수"] = {
187508,
198889,
228324,
228336,
253689,
376285,
1214066,
},
["물 치마"] = {
179344,
},
["Taxi: H - Garrison to Iron Docks"] = {
179346,
},
["Check Point Invis, Blue-to-End"] = {
179349,
},
["수정 추적기 소환"] = {
179351,
179352,
179353,
},
["수정 형성"] = {
179355,
},
["영혼의 연기"] = {
179357,
},
["영혼의 흐름"] = {
179358,
244963,
},
["제련소 효과"] = {
179361,
},
["_JKL Test Mount Suppress Transform"] = {
179363,
},
["달구는 중"] = {
179365,
179366,
183103,
},
["망치질 중"] = {
179367,
179368,
183101,
183211,
},
["수정 우리"] = {
179369,
179372,
179373,
},
["식히는 중"] = {
179370,
179371,
183104,
453118,
},
["갈래발굽 먹기"] = {
179374,
},
["거스름너울"] = {
179381,
179476,
179481,
},
["식사 시간 소환"] = {
179383,
},
["우박폭풍"] = {
358895,
440862,
1249385,
},
["유령 서슬니"] = {
179405,
},
["육신 이탈"] = {
179407,
189163,
},
["신선한 고기"] = {
179408,
179410,
179412,
179532,
215568,
220713,
259568,
316044,
340395,
340403,
465380,
465384,
465389,
1307924,
},
["Draenic Field Holographic Emitter - Ground Effect"] = {
179414,
},
["밀어닥치는 물결"] = {
257861,
257866,
261564,
},
["푯대 화살 보기"] = {
179418,
},
["우두머리 감정표현 - 출발 깃발로 돌아가기"] = {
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
["지옥 분출"] = {
179427,
179443,
181292,
187997,
215882,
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
["요동치는 균열"] = {
179582,
179648,
179741,
181937,
},
["_JKL Test Visual"] = {
179430,
},
["파멸의 인도자의 전설 시나리오 실행"] = {
179431,
},
["완료 제거"] = {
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
["태양의 차원문"] = {
179471,
179486,
},
["거북이 밧줄"] = {
179472,
},
["차원문 소환 충돌"] = {
179479,
},
["고통의 손가락"] = {
179488,
192497,
192521,
194552,
194554,
},
["마나의 균열"] = {
235903,
235905,
},
["균열 봉인"] = {
179502,
1256395,
},
["예거 357의 피해를 368로 복사"] = {
179506,
180566,
},
["동력 광선"] = {
179508,
1213871,
1259985,
1259986,
1259987,
},
["오메가 계전기"] = {
179509,
},
["오메가 일격"] = {
179511,
},
["강철 선착장 일꾼 소환"] = {
179513,
179781,
},
["영혼 불"] = {
179515,
197928,
251129,
},
["떠 있는 바위"] = {
179516,
},
["지맥 폐허"] = {
179517,
},
["파멸의 인도자 투척"] = {
179518,
179519,
179521,
179522,
},
["공성진지"] = {
179520,
180069,
180153,
180154,
},
["공허발톱 시나리오 시작"] = {
179523,
},
["공허발톱 지원"] = {
179526,
},
["근접 트리거"] = {
179536,
},
["일지 보상"] = {
179541,
179543,
},
["PRINT ALL OUTGOING SPELLS"] = {
179542,
},
["파멸의 인도자의 문장"] = {
179545,
},
["재에서 재로"] = {
364371,
},
["onDash - Surface Me"] = {
179548,
},
["파멸의 인도자의 격노"] = {
180765,
183862,
186945,
},
["순철 폭탄"] = {
179562,
},
["ResueMe 179563"] = {
179563,
},
["모래 치마"] = {
179565,
},
["그물에 걸림!"] = {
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
["모래받이 그물"] = {
179576,
},
["증오갈퀴 원한예언자 의식"] = {
179580,
},
["기사단의 주입"] = {
179584,
179588,
179589,
},
["Start Trial, Marker 1 (purple), Long"] = {
179585,
},
["먼지 숨결"] = {
179591,
},
["악마 창조자 상태 대기"] = {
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
["계승품 강화석"] = {
179621,
},
["강화된 지옥 폭발"] = {
179663,
},
["전함 생명력"] = {
179628,
},
["선장 생명력"] = {
179647,
},
["광선 덫"] = {
179650,
},
["맹목적인 돌진"] = {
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
["마의 휘두르기"] = {
179652,
},
["지옥불 탄환"] = {
179656,
180041,
},
["모든 탈것 비활성화"] = {
179665,
407635,
421175,
421177,
1214501,
},
["지옥 도끼"] = {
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
["중무장"] = {
179671,
179672,
259188,
},
["도끼 회수"] = {
179673,
179674,
179675,
184970,
},
["보호막 효과"] = {
179676,
},
["지맥 마력"] = {
179677,
},
["비전 유입"] = {
179680,
179685,
},
["추적 퀘스트 - 강철손아귀 항구"] = {
179679,
179904,
},
["알 부화 조준 덮개"] = {
179682,
},
["폭탄 효과"] = {
179683,
},
["6.2 Tanaan - Launch Daily Max-Level Choice"] = {
179687,
179903,
},
["Event - AO - Test Explode"] = {
179689,
},
["맨손 전투 교체"] = {
179690,
},
["타나안 침공 시작"] = {
179693,
},
["다쿠르의 눈"] = {
179694,
},
["오염"] = {
179709,
203401,
219911,
267759,
1242073,
1269352,
1269355,
},
["오염된 화염 파열"] = {
179714,
179715,
179718,
},
["폭탄 운반 중"] = {
179724,
179727,
247050,
454619,
1279688,
},
["가로나와 함께 침투"] = {
179738,
},
["대화 - 의회 시작"] = {
179739,
179784,
},
["글라이더 취소"] = {
179740,
},
["순철 장갑"] = {
179742,
},
["깃발로 도약"] = {
179748,
},
["Powerup Visual - Pitstop - Tallstrider Advanced"] = {
179749,
},
["바람처럼!"] = {
179768,
},
["침공 시험용 시각 효과"] = {
179769,
179770,
180449,
},
["Jump to Powerup (Get Target) - Fork, Long Wider"] = {
179771,
},
["Craig's Test Area Aura"] = {
179772,
},
["축복 받기"] = {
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
},
["피를 묻히는 중"] = {
179778,
179779,
179780,
},
["폭탄 썰매"] = {
179786,
},
["미알 이동"] = {
179791,
},
["모르케스 블레이드하울 이동"] = {
179797,
},
["사체 태우기"] = {
179801,
},
["경주자에게 도약"] = {
179804,
},
["전기가 흐르는 철사덫"] = {
179807,
396529,
396530,
396535,
396541,
396548,
},
["티리온의 첫 인사"] = {
179808,
},
["망측이"] = {
179812,
},
["역순 시전 지점"] = {
179814,
},
["추종자: 제로스"] = {
179815,
},
["제로스 변신"] = {
179817,
},
["희망의 빛 성소로 통하는 차원문"] = {
179819,
},
["마나 불꽃 오라"] = {
179820,
},
["살상 확인"] = {
179821,
},
["석상 확인"] = {
179824,
},
["새끼용 보내기"] = {
179825,
},
["퀘스트 포기 청소"] = {
179826,
},
["드라카의 지원"] = {
179828,
179829,
179855,
},
["새끼 거대괴수"] = {
180548,
},
["심연불이"] = {
180549,
},
["격노의 파편"] = {
180639,
},
["고뇌의 파편"] = {
180640,
},
["욕망의 파편"] = {
180641,
},
["유혹의 자매"] = {
180552,
},
["뿡쟁이"] = {
180554,
},
["하이잘 위습"] = {
180556,
},
["초소형 태양칼날단 파수병"] = {
180559,
},
["혼돈발바리"] = {
180624,
},
["버림받은 하수인"] = {
180519,
},
["귀염나루"] = {
180666,
180667,
180668,
},
["노르만티스 사체 소환"] = {
179842,
},
["노르만티스 생존자 소환"] = {
179843,
},
["경비병 소환"] = {
179845,
212830,
218215,
230903,
262825,
269454,
},
["희생의 돌"] = {
179849,
},
["카드가가 당신 구출"] = {
179851,
182266,
182694,
},
["Launch Wander Cloud Variable Dest (Water Surface)"] = {
179854,
},
["해골 시각 효과"] = {
179857,
},
["여군주 리아드린 모집"] = {
179859,
},
["뒤틀린 시각"] = {
179860,
},
["녹슨 피조물"] = {
179861,
},
["반짝이 궤적"] = {
179863,
179912,
},
["카드가가 가로나 구출"] = {
179868,
},
["다크문 눈알 지속효과"] = {
179874,
},
["수정 떨어뜨리기"] = {
179876,
260854,
},
["칼날발톱 타기"] = {
179877,
},
["Event - AO - Error Message - No tokens"] = {
179878,
},
["Powerup - Area Trigger - Start Arch, No Game Tokens"] = {
179879,
},
["고리 뿌리기"] = {
179884,
},
["짓밟는 중"] = {
179882,
189435,
305219,
305220,
305221,
305222,
344424,
374424,
421241,
},
["파괴됨"] = {
179885,
253406,
356039,
363131,
364945,
377941,
390443,
438437,
},
["새끼용 변화 취소"] = {
179887,
},
["Event - AO - Spectators - Cheer"] = {
179893,
},
["그늘 받침"] = {
179906,
},
["폭탄 기폭장치"] = {
179921,
182629,
},
["Cosmetic - 2H Melee Attack - With Impact"] = {
179918,
},
["태양 포화"] = {
179919,
179926,
},
["Cosmetic - 1H Melee Attack Unarmed (With Blocked Impact)"] = {
179927,
},
["마나 수집기 폭발"] = {
179935,
180254,
},
["착란의 일격"] = {
179939,
},
["착란의 돌격"] = {
179938,
},
["번쩍이는 표지판"] = {
179944,
},
["부상당한 병사 - 점수 오라"] = {
179943,
},
["상처 치유"] = {
179945,
189084,
191379,
230266,
326969,
330012,
372247,
392743,
},
["부상당한 병사 - 처치 점수"] = {
179946,
},
["억압의 오라"] = {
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
["지옥불 화로"] = {
180848,
},
["끌어낸 힘"] = {
179960,
},
["대포 내리기 도약"] = {
179965,
},
["그라이언 스타우트맨틀 모집"] = {
179966,
},
["병 쥐기"] = {
179968,
},
["대장장이 망치 시각효과"] = {
179970,
},
["Darkmoon Cannon Fire Cosmetic"] = {
179972,
},
["불타는 깃발"] = {
179974,
378156,
},
["파멸의 손길"] = {
185062,
186872,
},
["경멸의 오라"] = {
179986,
179987,
180789,
180790,
180798,
180946,
180952,
},
["악의의 오라"] = {
179991,
179993,
180804,
180806,
180810,
},
["표시"] = {
179994,
180103,
334095,
334098,
334115,
334116,
334118,
334121,
334122,
334124,
334125,
334126,
334127,
334164,
334165,
336132,
356589,
1286089,
1286092,
},
["Conversation - Draka Near Bleeding Hollow"] = {
179998,
},
["쇠약의 문장"] = {
179999,
184985,
},
["리아드린을 만나 비행하기"] = {
180001,
},
["가로나 슬픔"] = {
180002,
},
["Embellish"] = {
180003,
},
["Conversation - Draka Near Cultists"] = {
180005,
},
["장식 죽음 추가"] = {
180006,
},
["울림의 일격"] = {
180008,
182635,
},
["가로나 대화"] = {
180009,
},
["Conversation - Tharguk Shouts Near Cannon"] = {
180010,
},
["카드가가 당신 소환"] = {
180011,
},
["그늘 고리"] = {
180012,
},
["승리 동영상 소환"] = {
180013,
},
["짓이기는 어둠"] = {
430282,
1246584,
},
["루나스 소환"] = {
180019,
180081,
},
["루나스 수호자 오라"] = {
180020,
},
["선구자의 치유"] = {
180826,
181989,
},
["부서진 해변 시나리오 실행"] = {
180028,
},
["금고로 순간이동"] = {
191484,
},
["집속탄 가방"] = {
180030,
},
["지옥불 탄환 운반 중"] = {
180036,
},
["군주의 수호"] = {
187355,
},
["섬뜩한 모습"] = {
180042,
182533,
189608,
},
["달라란에서 대마법사 카드가 만나기"] = {
180043,
},
["Conversation - Mutumba Attracts Player"] = {
180044,
},
["항구 대포 장전"] = {
180045,
},
["Conversation - Mutumba At Hub"] = {
180049,
},
["Summon Mutumba To Run To Hub"] = {
180051,
},
["달라란 영상"] = {
180053,
},
["추가 목표 잠금 해제"] = {
180056,
},
["추종자: 가로나 하프오큰"] = {
180057,
},
["고리 돌리기"] = {
180059,
180060,
180061,
},
["고리 확인"] = {
180062,
},
["일꾼 소환 해제"] = {
180064,
287578,
289253,
289275,
},
["지옥불정령 생성"] = {
180065,
180067,
219418,
219419,
219443,
219452,
239528,
239530,
},
["루나스 수호자 소환"] = {
180066,
},
["수치스러운 루나스: 세네고스 대화"] = {
180074,
},
["추적 퀘스트 - 샤나르 사원"] = {
180078,
182393,
},
["지옥불 탄약"] = {
180145,
180147,
180226,
180230,
180236,
},
["기계노움"] = {
180091,
},
["비룡 타기 대화"] = {
180101,
},
["Error Message Test"] = {
180105,
},
["모고르의 보관함 소환"] = {
180107,
180108,
},
["초소형 음악로봇 소환"] = {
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
["수정탑 파괴"] = {
180113,
1240693,
},
["지옥 수정탑 소환"] = {
180114,
},
["암흑 마력"] = {
180115,
186879,
189197,
307030,
451018,
},
["폭발 마력"] = {
180116,
186880,
189198,
},
["부정 마력"] = {
180117,
186881,
189199,
},
["Conversation - Draka at the Gates"] = {
180118,
},
["폭발 충격"] = {
180119,
},
["핏방울 트리거"] = {
180121,
},
["생명의 갈망"] = {
180133,
180148,
185034,
185038,
},
["임프 생성"] = {
180134,
182922,
203020,
212787,
},
["영혼 강화"] = {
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
198704,
338924,
347054,
347055,
347058,
353744,
356854,
},
["처치 퀘스트 실행"] = {
180144,
},
["퀘스트 로그 제거"] = {
180151,
180152,
180196,
},
["심판의 분배"] = {
180157,
},
["휘두르는 심판의 망치 대상 주문"] = {
180158,
},
["휴면 상태"] = {
180159,
255700,
305362,
319129,
327456,
335864,
336357,
373634,
384085,
387456,
390297,
392094,
392199,
392201,
392202,
392204,
426987,
426988,
428042,
442224,
446123,
468790,
1235986,
1246379,
1246822,
},
["초소형 음악로봇 음악 1"] = {
180162,
},
["초소형 음악로봇 음악 2"] = {
180165,
},
["초소형 음악로봇 음악 3"] = {
180169,
},
["부풀어 오름"] = {
180171,
},
["룬 적용"] = {
180172,
},
["사악한 계략: 악마사냥꾼 소환 - 나이트 엘프 여성"] = {
180174,
},
["사악한 계략: 악마사냥꾼 소환 - 블러드 엘프 남성"] = {
180175,
},
["사악한 계략: 악마사냥꾼 소환 - 나이트 엘프 남성"] = {
180176,
},
["군단 침공"] = {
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
360611,
384604,
384664,
1240253,
},
["화염의 심장"] = {
180182,
},
["힘 끌어내기 트리거"] = {
180186,
},
["죽을 때 가라앉음"] = {
180193,
},
["비행 경로: 호드 - 볼마르에서 강철 전초지"] = {
180195,
},
["폭탄 화물"] = {
180197,
},
["찢어진 방어구"] = {
180200,
410167,
},
["세네고스 소환 A"] = {
180208,
},
["세네고스 소환 B"] = {
180209,
},
["공포마귀 속박"] = {
180214,
},
["그론 장착 대포"] = {
180222,
184171,
},
["지옥의 조화"] = {
180227,
},
["땜장이 마을 연주"] = {
180228,
},
["명가의 애가 연주"] = {
180229,
},
["밤의 노래 연주"] = {
180233,
},
["놈리건 연주"] = {
180235,
},
["엑소다르 연주"] = {
180237,
},
["늑대인간의 저주 연주"] = {
180239,
},
["수도사의 길 연주"] = {
180240,
},
["리우 랑의 노래 연주"] = {
180241,
},
["천사 연주"] = {
180242,
1296122,
1296123,
},
["지옥 파열"] = {
184556,
184560,
186382,
215762,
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
["유령 연주"] = {
180245,
1296125,
1296126,
},
["지옥 피"] = {
180248,
},
["밀림 연주"] = {
180249,
},
["마법 연주"] = {
180250,
},
["검은 사원 연주"] = {
180253,
},
["천하무적 연주"] = {
180255,
},
["파멸의 일격"] = {
180256,
187170,
},
["사악한 피조물"] = {
180257,
},
["선한 피조물"] = {
180258,
},
["브론즈 잼 연주"] = {
180259,
},
["가속의 고서"] = {
180265,
},
["보라색 파도"] = {
180271,
180273,
180274,
180275,
180648,
180649,
180650,
180651,
},
["강화된 생명석"] = {
180272,
262031,
262080,
},
["수정 결합 충돌"] = {
180276,
},
["수정 수집"] = {
180277,
},
["지옥늑대 소환"] = {
180279,
},
["지옥수호병 소환 유지"] = {
180286,
},
["임프 소환 유지"] = {
180287,
},
["서큐버스 소환 유지"] = {
180288,
},
["늑대 소환 유지"] = {
180289,
},
["스텔라고사 구출: 지옥 사슬"] = {
180291,
},
["군자란: 대화"] = {
180292,
},
["조각조각 찢어발기기"] = {
180293,
180294,
},
["타나안 카무 씨앗"] = {
180297,
},
["가이주 진주 소환"] = {
180299,
},
["지옥불 폭풍"] = {
180300,
187592,
187593,
187594,
187595,
249855,
249856,
},
["주황색 파도"] = {
180301,
180302,
180303,
180304,
180652,
180653,
180654,
180655,
},
["초록색 파도"] = {
180305,
180306,
180307,
180308,
180656,
180657,
180658,
180659,
},
["안주의 눈 던지기"] = {
180310,
},
["위장으로 순간이동"] = {
180315,
},
["위장 밖으로 순간이동"] = {
180318,
},
["집결의 포효"] = {
180319,
189535,
},
["Hyldsmeet Proto-Drake No Rider Peridoic"] = {
180320,
},
["유인 광선"] = {
180326,
},
["지옥불꽃 화살"] = {
228930,
},
["추종자 계약서: 해리슨 존스"] = {
180332,
},
["지옥불꽃 임프 소환"] = {
180333,
180334,
180339,
183286,
183287,
183771,
184294,
},
["카드가 소환 - 가로나 석방 장면"] = {
180335,
},
["점성 야수 소환"] = {
180337,
180338,
180341,
},
["지옥 요술쟁이 소환"] = {
180340,
},
["거대 진주"] = {
180342,
},
["보주 들기"] = {
180344,
},
["어둠의 가로나와 전투"] = {
180346,
},
["어둠의 가로나 소환"] = {
180347,
},
["어둠의 가로나 타이밍 오라"] = {
180348,
},
["승리 오라"] = {
180349,
},
["아이언포지 연주"] = {
180357,
},
["주둔지 기본 음악 연주"] = {
180360,
180694,
},
["심장 절개"] = {
180361,
180372,
180387,
180389,
180410,
180413,
188929,
190555,
},
["당길 때 지옥 타락 오라 제거"] = {
180362,
},
["산 연주"] = {
180363,
},
["지옥 불태우기"] = {
216829,
217521,
237579,
239642,
248500,
252457,
},
["거침없는 일격"] = {
180368,
180369,
180371,
201024,
204573,
},
["폭발 룬"] = {
180370,
180638,
180642,
181296,
187660,
},
["테라모어 휘장 생성"] = {
180373,
},
["공포의 칼날"] = {
233404,
},
["가시 올가미!"] = {
180380,
},
["괴력 던지기"] = {
180384,
180386,
182183,
182194,
182209,
182389,
182390,
424235,
},
["지옥수호병 피해 감소 지속효과"] = {
180390,
},
["지옥불길 구체"] = {
180391,
},
["카라잔 오페라 극장 연주"] = {
180393,
},
["은빛십자군 마상시합 연주"] = {
180397,
},
["요정용 연주"] = {
180398,
},
["회색구렁일족의 토템 연주"] = {
180400,
},
["천둥의 산 연주"] = {
180401,
},
["다크문 흔들 기구 연주"] = {
180403,
},
["샬란디스 섬 연주"] = {
180405,
},
["경험치"] = {
187511,
187512,
372463,
372464,
372466,
372924,
373417,
373418,
373419,
373420,
386816,
394736,
1270182,
},
["침공 사전 이벤트 대형"] = {
180428,
},
["침공 사전 이벤트 중형"] = {
180430,
},
["침공 사전 이벤트 소형"] = {
180431,
},
["군단 침공 생성"] = {
180433,
216240,
216241,
216335,
220433,
222514,
231533,
},
["룬 무효화"] = {
180434,
},
["강화된 영혼샘"] = {
180438,
},
["미사용 가시 올가미 덫"] = {
180454,
},
["가시 올가미 덫"] = {
180455,
180485,
182875,
},
["부정한 부활"] = {
180457,
226096,
},
["얼라이언스의 용사"] = {
180458,
},
["핏방울 생성"] = {
180459,
},
["두루마리 태우기"] = {
180462,
},
["차원 수정"] = {
180465,
},
["새끼용 풀어주기"] = {
180466,
181704,
183245,
387051,
},
["Dancing Flames HD"] = {
180468,
},
["대표 소환"] = {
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
["육각형"] = {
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
["피눈물 역술사 소환"] = {
180494,
180495,
},
["추적 퀘스트 - 제스골"] = {
180499,
180501,
},
["스텔라고사 소환"] = {
180503,
180542,
180770,
},
["부드럽게 들어올리기"] = {
180515,
},
["조각상 확인"] = {
180517,
},
["매 (거대한 눈 소유자) 소환"] = {
180518,
},
["Cosmetic - Emote Eat Crystal - Pet"] = {
180520,
},
["새끼용 던지기"] = {
180529,
180530,
180531,
},
["오염된 그림자"] = {
180568,
},
["군자란 소환"] = {
180535,
},
["군자란 소환 추종자 A"] = {
180536,
},
["군자란 소환 추종자 B"] = {
180537,
},
["술래의 잠"] = {
180538,
},
["용으로 변신"] = {
180541,
},
["술래잡기!"] = {
180543,
180544,
437013,
},
["지옥 투사체"] = {
180546,
},
["지옥의 힘"] = {
198479,
219153,
224206,
224218,
224233,
234424,
237291,
237760,
},
["Cosmetic - Infernal - Fall apart/Rebuild - Pet"] = {
180551,
},
["Cosmetic - Entice & Force Love Reaction - Pet"] = {
180553,
},
["구린내폭탄"] = {
180555,
},
["Cosmetic - Grow a Tiny Tree - Pet"] = {
180557,
},
["아그라마르의 축복"] = {
180558,
197103,
},
["예거 357의 피해를 369로 복사"] = {
180562,
180567,
},
["Terrie's Awesome Bloodlust Test Spell"] = {
180574,
},
["날씨"] = {
180577,
238513,
238514,
238516,
262869,
337389,
346701,
},
["장식 - 피투성이 영혼"] = {
180579,
},
["경호원 축소 장치"] = {
180580,
181639,
181640,
181641,
181644,
181645,
181646,
},
["차가운 산 연주"] = {
180581,
},
["책 떨어뜨리기"] = {
180582,
180583,
180584,
180585,
180586,
180587,
180588,
},
["교본 보유"] = {
180589,
},
["수면 - 전투 애완동물"] = {
180590,
},
["얼리기 (시각효과 없음) - AWK"] = {
180591,
},
["사랑받음 - 애완동물"] = {
180594,
279683,
},
["Terrie's Awesome Time Warp Test Spell"] = {
180597,
},
["Terrie's Awesome Heroism Test Spell"] = {
180598,
},
["2주차 퀘스트 실행"] = {
180599,
232603,
},
["폭군의 보루방패"] = {
181692,
},
["_JKL Hat on a cat test"] = {
180615,
},
["오그리마 연주"] = {
180616,
},
["적 전선 무너짐"] = {
180634,
},
["격노 - 전투 애완동물"] = {
180643,
},
["움켜쥔 주먹"] = {
180644,
},
["송수신기 꾸러미"] = {
180645,
224454,
},
["밀려드는 어둠"] = {
180678,
1255749,
1261253,
},
["르노의 영혼 소환"] = {
180673,
},
["수호자의 눈길"] = {
423034,
},
["3주차 퀘스트 실행"] = {
180679,
232604,
},
["행군 연주"] = {
180682,
},
["썬더 블러프 연주"] = {
180683,
},
["멀고어의 평원 연주"] = {
180685,
},
["언더시티 연주"] = {
180687,
},
["줄구룹 부두 연주"] = {
180689,
},
["잔달라 부족 연주"] = {
180691,
},
["실버문 연주"] = {
180692,
},
["대족장 구출 연주"] = {
180693,
},
["고통의 유령"] = {
180695,
},
["우두머리 생명력"] = {
180696,
},
["새끼용 상호작용"] = {
180700,
},
["부서진 해변 화면 효과"] = {
180701,
},
["긴급 주문 시각 효과"] = {
180704,
},
["군단 차원문 파괴"] = {
180705,
202064,
221472,
224094,
224095,
224096,
233170,
243550,
},
["군단의 파멸"] = {
180782,
},
["도입부 대화 1"] = {
180708,
225430,
},
["투명 달라란"] = {
180710,
},
["음악연주기 시각효과"] = {
180711,
},
["마지막 숨결"] = {
180712,
183991,
183993,
1266500,
},
["음악연주기 플레이어 시각효과"] = {
180714,
},
["지옥 타락"] = {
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
416206,
422562,
1214370,
},
["휘감는 별빛쇄도"] = {
180716,
},
["아이템 - 드루이드 WoD PvP 조화 4P 보너스"] = {
180717,
},
["천체의 격노"] = {
180719,
},
["마개 열기"] = {
180720,
},
["아이템 - 마법사 WoD PvP 냉기2P 보너스"] = {
180721,
180723,
},
["진행바 확인"] = {
180730,
},
["진행바 충전"] = {
180732,
181044,
181050,
},
["전자기장 파괴"] = {
180737,
},
["아이템 - 마법사 WoD PvP 냉기 4P 보너스"] = {
180741,
},
["아이템 - 수도사 WoD PvP 풍운 2P 보너스"] = {
180743,
},
["배신"] = {
180763,
},
["아이템 - 성기사 WoD PvP 신성 4P 보너스"] = {
180766,
},
["스텔라고사"] = {
180768,
},
["창고 관리자 부다니 소환"] = {
180773,
},
["화염의 부름"] = {
251411,
251412,
251413,
338303,
1259712,
},
["엘룬의 정원"] = {
180786,
},
["주둔지로 순간이동"] = {
180791,
188792,
},
["달빛 집중"] = {
180792,
},
["암흑 결속"] = {
180796,
246943,
246944,
246945,
},
["포세이큰 공포날개 소환"] = {
180797,
185582,
},
["예언자 집중"] = {
180800,
},
["파수병 파괴"] = {
180801,
},
["구원의 빛"] = {
180803,
180807,
180811,
},
["강철 호드 상자를 운반하는 오크"] = {
180808,
180809,
},
["알렉산드로스 모그레인 소환"] = {
180812,
337245,
},
["1주차 퀘스트 실행"] = {
180823,
},
["졸음 포자"] = {
180824,
},
["룬 쐐기"] = {
180830,
180831,
180832,
},
["불의 승천"] = {
180841,
},
["바람의 승천"] = {
180842,
},
["물의 승천"] = {
180843,
},
["산성폭발 고렌 소환"] = {
180845,
180879,
},
["대화 수락"] = {
180847,
},
["파멸의 인도자 회수"] = {
180903,
181257,
182354,
199827,
},
["정찰 서신: 마그나로크"] = {
180852,
},
["지옥불 공성전"] = {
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
["구체 충격"] = {
181326,
187996,
},
["충전된 송수신기 꾸러미"] = {
180860,
},
["죽음의 환영"] = {
180861,
180866,
181488,
181517,
182030,
182428,
184320,
184329,
185458,
187246,
189242,
},
["지옥 수렁"] = {
180863,
184067,
184991,
185011,
189106,
244415,
},
["마나에서 루나스 보기"] = {
180865,
},
["향상된 소환 의식"] = {
180873,
},
["최전선 수송차"] = {
180874,
},
["사슬 휘감기"] = {
180880,
},
["강철 도약"] = {
180885,
180888,
180889,
},
["지옥 오염"] = {
232326,
233070,
233074,
233376,
235860,
},
["지옥 포화"] = {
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
["해일 웅덩이 물보라 상태"] = {
180895,
},
["히드라 머리 생성"] = {
180897,
180898,
},
["죽음의 그림자 오라 제거"] = {
180901,
},
["악마 소환 - 적을 파괴하라 퀘스트"] = {
180907,
},
["위습 부활"] = {
180910,
},
["악마 소환 - 사로잡힌 임프 퀘스트"] = {
180911,
},
["타나안 파상 공격 이벤트: 레샤드 소환"] = {
180912,
},
["불타는 하늘"] = {
180914,
189062,
193243,
385151,
},
["나스레짐의 의지"] = {
180915,
},
["부서진 해변으로 날아가기"] = {
180919,
183677,
183681,
184177,
193478,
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
["알렉산드로스 모그레인에게 복수함"] = {
180920,
},
["4인 기사단 처치"] = {
180921,
},
["알렉산드로스 모그레인 처치"] = {
180922,
180978,
},
["성기사 소환"] = {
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
["강제 아이템: 이스카르의 어둠의 고서"] = {
180929,
},
["드루이드 깨우기"] = {
180935,
},
["지옥 지식의 성서"] = {
180938,
180941,
241545,
},
["공허 폭탄"] = {
245903,
247175,
247176,
247180,
247197,
404033,
404035,
404042,
404046,
404048,
404059,
404167,
1220962,
1248138,
1262115,
},
["어둠의 승천 - 포기 정리"] = {
180942,
},
["어둠의 승천: 포기 정리 1"] = {
180943,
},
["지역 트리거 생성"] = {
180949,
180951,
244385,
},
["타나안 파상 공격 이벤트: 장면 2 소환"] = {
180957,
},
["타나안 파상 공격 이벤트: 장면"] = {
180958,
},
["위력 증가"] = {
219096,
},
["어깨 위 악마"] = {
180975,
180985,
181013,
239343,
239353,
},
["희망의 빛 성소로 날아가기"] = {
180977,
},
["인식"] = {
180982,
},
["사령관의 탁자"] = {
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
["빛으로 축복 받음"] = {
180984,
},
["혈기사 소환"] = {
181006,
185876,
186057,
186080,
186252,
},
["석화 해제"] = {
181007,
},
["추종자: 맥스웰 티로서스 경"] = {
181009,
},
["에슬라시 소환"] = {
181010,
},
["창조의 근원 소개"] = {
181011,
},
["어깨 위 악마 - 제거"] = {
181015,
239354,
},
["창조의 돌 소환"] = {
181019,
181021,
181022,
181023,
181024,
181025,
181026,
181027,
},
["샤라잔 소환"] = {
181029,
},
["티리온 폴드링 소환"] = {
181032,
},
["다글롭 신호 1"] = {
181035,
},
["다글롭 신호 2"] = {
181036,
},
["다글롭 신호 3"] = {
181037,
},
["다글롭 신호 4"] = {
181038,
},
["돌진 시험용"] = {
181051,
},
["균열 묶기"] = {
181054,
},
["지맥 전송"] = {
181055,
},
["지맥 마법"] = {
181056,
},
["지맥 균열"] = {
181057,
224760,
224761,
233023,
233091,
233092,
233841,
},
["하수인 부르기"] = {
181063,
199817,
},
["은폐한 어둠약탈자 시각 효과"] = {
181064,
},
["어둠약탈자 보기"] = {
181065,
181066,
},
["흡수 중"] = {
294032,
294034,
314021,
325737,
326971,
326975,
333584,
336181,
336193,
337276,
337371,
342342,
342345,
342346,
342347,
360930,
469376,
},
["잠자는 자의 동굴"] = {
181069,
},
["레샤드의 불안정한 혼합물"] = {
181070,
},
["방어 수정"] = {
181073,
245842,
245844,
},
["고대 왕의 방어"] = {
181074,
},
["코다 소환"] = {
181076,
},
["핏빛 달 흡수"] = {
181077,
},
["부풀어 오르는 웅덩이"] = {
181079,
},
["부정 웅덩이"] = {
181081,
},
["핏빛 달 생명력"] = {
181087,
},
["Encounter Event"] = {
181089,
},
["핏빛 달 우두머리 생명력"] = {
181097,
},
["추적 퀘스트 - 크라나크의 폐허"] = {
181101,
181117,
},
["Encounter Spawn"] = {
181113,
},
["전도된 충격파"] = {
186762,
},
["파멸의 쐐기"] = {
181116,
},
["지옥 폭풍 투사체"] = {
181123,
},
["6.1 - Garrison - Jukebox - Jukebox Build Completion World State Set"] = {
181124,
183082,
},
["Teluur Spawn In Visual"] = {
181130,
},
["위상 점멸"] = {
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
["무지개의 힘"] = {
181140,
},
["페어뱅크스 소환"] = {
181142,
},
["Grappling Hook"] = {
181145,
181168,
181174,
467403,
},
["오염된 함정"] = {
181152,
239663,
},
["시민 A 대화"] = {
181164,
},
["Gogg'nathog Spawn In Visual"] = {
181169,
},
["암흑 소환"] = {
181170,
181171,
181172,
181173,
183225,
183519,
183520,
186342,
335326,
},
["불안정한 모래"] = {
181177,
},
["Fleshsear Spawn In Visual"] = {
181181,
},
["Fleshsear Spawn in Finished"] = {
181182,
},
["모래 튀어오르기"] = {
181183,
},
["지옥 열기 대상 지정 주기적인 트리거"] = {
181184,
},
["지옥 열기 대상 지정"] = {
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
["파로나아르 탈환: 군단 차원문 폭발"] = {
181199,
},
["암흑 점술가"] = {
181207,
},
["잔류물 없음"] = {
181209,
},
["갈고리 줄"] = {
181211,
220764,
220769,
220772,
220775,
},
["비행 경로: 사자의 감시터에서 아크타르의 거점"] = {
181216,
},
["아즈스나로 통하는 차원문"] = {
181218,
241132,
296901,
},
["비행 경로: 볼마르에서 아크타르의 거점"] = {
181225,
},
["우레 같은 충돌"] = {
187030,
211083,
},
["파론디스 도착 대화"] = {
181247,
},
["파론디스의 고통 대화"] = {
181248,
},
["지옥 임프 폭발"] = {
229054,
},
["지하굴 위습"] = {
181258,
181259,
},
["대상 지정 - 영혼 고리 있음 오라"] = {
181262,
},
["전승석 생성"] = {
181271,
},
["레샤드 생성"] = {
181272,
181279,
},
["퍼시 생성"] = {
181273,
181278,
},
["지옥 격노"] = {
246296,
246297,
1235034,
1235049,
},
["열차 폭파"] = {
181287,
183148,
},
["아리오크 소환 1"] = {
181289,
},
["황천 도가니"] = {
181290,
},
["달인의 곶: 낙하물 잡기 지역 트리거"] = {
181291,
},
["강화된 지옥 분출"] = {
181293,
},
["강화된 폭발 룬"] = {
181297,
187658,
},
["지옥 용암 기둥 장식"] = {
181298,
195751,
208435,
},
["붙잡는 손"] = {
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
["끌어가는 손"] = {
181300,
},
["하스스톤 양념"] = {
181304,
},
["쳐내기"] = {
236367,
},
["폭발적인 분출"] = {
256101,
256105,
},
["부정한 분쇄"] = {
181307,
181345,
},
["차원문 시각효과 활성화"] = {
181308,
},
["영혼 형상 - 대상 지정 오라"] = {
181309,
},
["1주차 퀘스트 실행 덮개"] = {
181310,
},
["카인 섀도퓨리 백업 순간이동 (플레이어용)"] = {
181318,
},
["날씨 시험"] = {
181319,
},
["Weather Test - Effect"] = {
181320,
},
["정의의 힘"] = {
181911,
},
["과거의 세계: 일리단 스톰레이지의 수호자 오라"] = {
181329,
},
["과거의 세계: 일리단 스톰레이지 소환"] = {
181330,
},
["꿈틀꿈틀 기름덩이 소환"] = {
181332,
181333,
181334,
},
["아리오크 소환 2"] = {
181336,
},
["타락의 고름 소환"] = {
181342,
},
["천체 투사"] = {
181343,
},
["영혼 대상 지정 오라 제거"] = {
181344,
},
["톱니 휘둘러치기"] = {
181346,
288516,
308938,
311748,
325022,
329321,
342250,
344993,
358224,
},
["굶주린 이빨"] = {
181348,
},
["피눈물 매복!"] = {
181350,
},
["글레이브 연계 공격"] = {
181354,
},
["글레이브 찌르기"] = {
181358,
183377,
},
["복병 소환"] = {
181360,
291396,
},
["일지 발견"] = {
181373,
},
["폐허 발견"] = {
181376,
},
["제단 발견"] = {
181377,
},
["킬제덴의 장막"] = {
181381,
181754,
},
["빛의 간파"] = {
181382,
181707,
},
["고서 발견"] = {
181384,
},
["다리 꼬집기"] = {
181386,
},
["간파의 빛"] = {
433919,
},
["지맥 주입"] = {
181392,
219611,
219836,
},
["소금 뿌리기"] = {
181393,
392946,
392947,
},
["흠씬 패기"] = {
181394,
},
["대영주의 부름"] = {
181395,
182514,
},
["해일석의 격노"] = {
197936,
},
["파론디스 최종 대화"] = {
181404,
},
["강력한 빛나는 정수"] = {
181415,
},
["강력한 강철로 벼려낸 정수"] = {
181416,
},
["강력한 진철의 정수"] = {
181417,
},
["강력한 사술매듭의 정수"] = {
181418,
},
["강력한 탈라다이트 증폭기"] = {
181419,
},
["강력한 무기 수정"] = {
181420,
},
["강력한 마법의 카드"] = {
181421,
},
["정밀 조준경 조율 도구"] = {
181422,
},
["오글소프의 8각형 렌즈"] = {
181423,
},
["피해를 받았음"] = {
181432,
},
["마의 지옥폭풍"] = {
181434,
181563,
},
["바닥으로 도약"] = {
181436,
355533,
359091,
359099,
},
["휩쓰는 베기"] = {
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
["아리오크가 왔다!"] = {
181440,
181441,
},
["달빛 폭풍"] = {
181448,
},
["Darkmoon Tonk Achievement Spell"] = {
181451,
},
["영혼의 삼지창"] = {
181454,
},
["삼지창 제거"] = {
181456,
210231,
},
["아즈샤라의 환영 소환 해제"] = {
181460,
},
["지옥 휩쓸기"] = {
181462,
238618,
},
["섬뜩한 통곡"] = {
455012,
},
["처치 점수: 피눈물 유령 족장과 대화함"] = {
181472,
},
["노출된 핵"] = {
181477,
219102,
366514,
366556,
366608,
366609,
},
["말퓨리온 소환"] = {
181481,
185825,
189996,
191653,
202555,
},
["대화 - 레샤드 폐허"] = {
181482,
},
["고리 던지기 10개 승리 주문"] = {
181484,
},
["세나리우스의 역경: 대화"] = {
181485,
},
["대화 - 레샤드 일지"] = {
181487,
187297,
},
["대화 트리거 - 레샤드 제단"] = {
181489,
},
["눈 생성 주문"] = {
181493,
},
["갈고리 총 단추"] = {
181497,
},
["파괴의 씨앗"] = {
1259838,
},
["커지는 어둠"] = {
231817,
247915,
},
["사나운 공격"] = {
181516,
},
["추종자: 펜 타오"] = {
181526,
},
["죽음을 거역한 자"] = {
181528,
187034,
},
["로켓타조, 기본 오라"] = {
181537,
},
["방랑콥터, 기본 오라"] = {
181538,
},
["강화골렘, 기본 오라"] = {
181539,
},
["카드가 도입 대화"] = {
181544,
187989,
},
["혼돈의 보호막"] = {
181545,
430125,
450628,
},
["3단계 항구"] = {
181546,
224997,
},
["샤에 물듦"] = {
181552,
},
["여제 소환"] = {
181556,
},
["포자에 중독된 고블린 소환"] = {
181558,
},
["살게라스의 응시"] = {
181559,
233457,
},
["Create Shipment - Mage Tower"] = {
181564,
181565,
181677,
},
["닻 끌기"] = {
181573,
},
["우레와 같은 외침"] = {
181582,
},
["죽음 위상에서 플레이어 제거"] = {
181595,
},
["압도적인 어둠"] = {
252909,
353040,
353491,
359932,
1266883,
1286258,
1286263,
1286264,
},
["빛의 활력"] = {
181618,
181619,
181620,
},
["모범 치유사"] = {
181621,
181622,
181623,
},
["변환식: 마술의 불을 대지로"] = {
181625,
},
["변환식: 마술의 불을 공기로"] = {
181627,
},
["변환식: 마술의 불을 물로"] = {
181628,
},
["변환식: 마술의 물을 대지로"] = {
181629,
},
["변환식: 마술의 물을 공기로"] = {
181630,
},
["변환식: 마술의 대지를 공기로"] = {
181631,
},
["변환식: 마술의 대지를 불로"] = {
181632,
},
["변환식: 마술의 공기를 불로"] = {
181633,
},
["변환식: 마술의 물을 불로"] = {
181634,
},
["변환식: 마술의 대지를 물로"] = {
181635,
},
["변환식: 마술의 공기를 물로"] = {
181636,
},
["변환식: 마술의 공기를 대지로"] = {
181637,
},
["바람의 돌"] = {
181647,
},
["대지의 돌"] = {
181648,
},
["물의 돌"] = {
181649,
},
["불의 돌"] = {
181650,
},
["추방자 환영 생성"] = {
181660,
},
["의상 크기 변환"] = {
181661,
},
["Conversation - BH Chief Ghost On Enter"] = {
181664,
},
["지옥강타"] = {
181670,
181674,
181675,
},
["킬로그의 시선"] = {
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
["3단계 장면 완료"] = {
181678,
224996,
},
["킬로그 장면 취소"] = {
181685,
},
["정찰병 소환"] = {
181686,
183448,
205485,
205487,
248474,
},
["사다리 순간이동"] = {
181687,
244451,
},
["처치 점수 및 제거 - 얼라이언스"] = {
181691,
},
["화염 잔류물"] = {
181694,
191452,
},
["부정 잔류물"] = {
181695,
191451,
},
["각성의 의식"] = {
181703,
181850,
1227477,
1227479,
1227668,
1289683,
1295124,
},
["크발디르 변장"] = {
181705,
},
["헬리아의 시선"] = {
181709,
},
["이벤트 - 아리오크가 눈 동굴 경비하러 감"] = {
181713,
},
["주둔지 음악연주기 잠금 해제"] = {
181715,
},
["아리오크 경호원 취소"] = {
181716,
},
["아리오크 소환 4"] = {
181727,
},
["지옥의 추적"] = {
181735,
181736,
434404,
438973,
473969,
473987,
473988,
1218185,
1223665,
1223668,
1224285,
},
["아이템 - 수도사 WoD PvP 풍운 4P 보너스"] = {
181742,
},
["쉬엔의 인내"] = {
181744,
},
["굴단의 잔"] = {
181745,
181761,
181763,
},
["이벤트 - 아리오크가 의식 장소 목격"] = {
181755,
},
["새끼 밤호랑이 구출"] = {
181756,
},
["지옥 핏방울 생성"] = {
181757,
},
["악마의 발자국"] = {
181760,
},
["\"셀카\" 사진기"] = {
286166,
},
["그림 필터"] = {
181767,
},
["Iskar Transform FX"] = {
181768,
},
["세네고스의 숨결 효과"] = {
181769,
},
["Conversation - Ariok and Angry Spirits"] = {
181771,
},
["흑백 필터"] = {
181773,
},
["\"유령\" 악보 획득"] = {
181774,
},
["촬영 종료"] = {
181775,
257752,
262340,
355384,
385092,
1226562,
1231661,
},
["분노한 정령 시각 효과"] = {
181776,
},
["유령 필터"] = {
181779,
},
["타나안 파상 공격 이벤트: 장면 3 소환"] = {
181780,
},
["해일석 웅덩이 효과"] = {
181782,
},
["장식 - 레샤드의 환영"] = {
181784,
},
["절망의 사슬 자기 오라 A"] = {
181786,
},
["절망의 사슬 자기 오라 B"] = {
181787,
},
["변신 - 가치 있는 전사"] = {
181794,
},
["파로나아르 탈환: 연옥의 군주 장식 오라"] = {
181795,
},
["아즈스나 최종 영상"] = {
181797,
181798,
},
["반응"] = {
181800,
272327,
290744,
290867,
300039,
300041,
300046,
},
["실체 없는 광휘"] = {
181823,
},
["방출된 마력"] = {
189276,
},
["지옥 전도체"] = {
181827,
181864,
184452,
187998,
188438,
190426,
190429,
190430,
},
["아담의 사냥꾼의 징표 오라 - 이중 디버그"] = {
181830,
},
["지옥의 힘 부여"] = {
181831,
},
["내 얼굴 촬영"] = {
181842,
257754,
262332,
1231358,
},
["하늘빛나래 비룡 소환"] = {
181843,
},
["일반 - 오라 파랑 높음 (대형)"] = {
181846,
},
["지옥 폭풍"] = {
181862,
181863,
},
["\"회색구렁일족의 토템\" 악보 획득"] = {
181866,
},
["마력 삼키기"] = {
186575,
186577,
},
["환영: 신성 주입"] = {
181870,
},
["_JKL Transform Suppression Test"] = {
181872,
},
["그림자 탈출"] = {
181873,
},
["에랄레아와 대화"] = {
181877,
},
["레샤드 떠남"] = {
181882,
},
["그론 장착 대포 - 무력화"] = {
181891,
},
["지옥 폭탄 포화"] = {
181892,
181894,
},
["이 오라는 사용 불가"] = {
181895,
},
["암흑 심문"] = {
181899,
181901,
181902,
181903,
},
["공격 전담에게 일반 트리거 1 추가"] = {
181916,
},
["치유 전담에게 일반 트리거 1 추가"] = {
181919,
},
["방어 전담에게 일반 트리거 1 추가"] = {
181920,
},
["지상 기동"] = {
181923,
},
["3단계 장면"] = {
181926,
224998,
},
["연료 뿌리기"] = {
181931,
181932,
185283,
},
["신성화된 성소"] = {
181933,
181944,
},
["영혼 흡수 정신집중"] = {
181946,
},
["강화된 마의 지옥폭풍"] = {
181951,
},
["수호자의 가호"] = {
181950,
},
["실체 없는 바람"] = {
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
["지옥 방벽"] = {
185249,
202955,
202971,
234222,
235424,
1250238,
1250240,
},
["어둠의 소생"] = {
331605,
331607,
},
["보관 장치"] = {
181970,
182151,
},
["혈액 파괴"] = {
181971,
181972,
},
["영혼의 향연"] = {
185274,
188663,
188920,
201468,
207697,
218280,
449706,
450752,
},
["영혼 마력 제거"] = {
181976,
},
["탑 파괴 1"] = {
181978,
218618,
224901,
224902,
},
["최종 함선 시각효과"] = {
181979,
},
["뿜기"] = {
181981,
182021,
182139,
182144,
},
["어둠의 유해"] = {
181982,
},
["투기장 안"] = {
181983,
203793,
340413,
},
["지속되는 징벌"] = {
181984,
182034,
182035,
},
["지속되는 보호"] = {
181986,
},
["올라나 이벤트 완료"] = {
181993,
},
["GJC"] = {
181995,
},
["퀘스트 시작: 새로운 상품"] = {
181996,
182175,
},
["잠재적 마력"] = {
182008,
188908,
},
["불안정한 불폭탄"] = {
182010,
182534,
},
["최대 생명력 증가"] = {
182012,
},
["웅덩이로 도약"] = {
182013,
},
["Dummy Interact (Kick)"] = {
182014,
},
["안주의 눈 투명 이동 취소 오라"] = {
182016,
},
["실체 없는 바람 제거"] = {
182019,
},
["방황하는 자를 소환"] = {
182023,
},
["정찰병 생성 해제"] = {
182029,
},
["광고 강제 제거"] = {
182036,
},
["세네고스 소환"] = {
182037,
},
["으스러진 방어"] = {
182038,
209574,
209706,
248580,
248625,
266238,
321312,
427360,
},
["피탄 충격"] = {
182039,
350454,
},
["강화된 지옥의 추적"] = {
182336,
},
["구속 파괴"] = {
182046,
193480,
193637,
399658,
},
["지옥불 돌풍"] = {
182050,
182053,
},
["최대 출력"] = {
182055,
309018,
473227,
},
["Ashbringer - Jailer - Floating Flavor Scene"] = {
182061,
},
["아즈스나 최종 준비"] = {
182064,
},
["내리찍기"] = {
182348,
282245,
283394,
321036,
321090,
428775,
435457,
435513,
435514,
435737,
435742,
435761,
435763,
},
["강화된 어둠의 힘"] = {
182086,
},
["화포"] = {
182093,
182280,
},
["용 타기 시전"] = {
182101,
},
["Task 85743"] = {
182102,
182103,
},
["에너지 획득"] = {
182114,
185538,
193245,
200086,
201444,
223304,
},
["깨우는 중"] = {
182117,
185252,
221582,
280522,
295432,
325783,
334629,
361979,
},
["지옥 광기"] = {
182118,
217975,
254293,
417641,
},
["감염성 집중의 수정"] = {
182126,
},
["담즙 트림"] = {
182134,
},
["흉물"] = {
182142,
},
["더러운 구름"] = {
182147,
},
["Conversation - Eredar and Teron on Enter"] = {
182163,
},
["장면: 테론 패배"] = {
182164,
},
["장면: 테론 패배 - 고어핀드 소환"] = {
182165,
},
["장면: 테론 패배 - 리아드린 소환"] = {
182166,
},
["장면: 테론 패배 - 이렐 소환"] = {
182167,
},
["만노로스의 피"] = {
182168,
420083,
},
["지옥 회전 표창"] = {
182173,
182178,
182198,
182200,
182216,
182244,
184941,
},
["공용 - 신발 없음"] = {
182176,
},
["장화 훔치기"] = {
182177,
},
["초공간 걸음"] = {
182184,
},
["초공간 회전베기"] = {
182185,
},
["Conversation - Gorefiend Defeated"] = {
182186,
},
["새끼 지옥늑대"] = {
182188,
},
["고어핀드 장면 취소"] = {
182190,
},
["재활용해 주세요!"] = {
182201,
},
["악마의 차원문 시각효과"] = {
182206,
},
["지옥 도약"] = {
182207,
182208,
233812,
},
["광선 적중"] = {
182211,
},
["집결 방지 오라"] = {
182213,
},
["테론 이동!"] = {
182214,
},
["시험용 눈금"] = {
182215,
},
["돌풍 붕괴"] = {
182219,
},
["볼마르로 통하는 차원문"] = {
182220,
},
["굴단 생성 시각효과"] = {
182221,
},
["장면: 지옥 대포 폭발 - 지옥 대포"] = {
182222,
},
["장면: 지옥 대포 폭발"] = {
182223,
},
["굴단 첨탑 정신집중 시각효과"] = {
182224,
},
["사자의 감시터로 통하는 차원문"] = {
182228,
},
["재활용해 주세요"] = {
182229,
},
["굳은 의지"] = {
182234,
216693,
216699,
216700,
216701,
216702,
216703,
216704,
216705,
216706,
216707,
217042,
335635,
384073,
384074,
},
["마력 깃든 손길"] = {
182238,
182239,
182240,
},
["빛 전달자"] = {
182241,
182242,
182243,
182479,
200294,
},
["암흑 격퇴"] = {
182245,
182246,
182247,
},
["숭고한 검의 영역"] = {
182248,
183306,
},
["저주파괴자"] = {
182249,
},
["격노의 인도자"] = {
182250,
},
["심판의 응징(대부분 적용)"] = {
182251,
},
["Tracking Quest - W1 - Start Demon Attack"] = {
182254,
},
["만노로스 제압 시각효과"] = {
182258,
182259,
186648,
},
["P3 변신"] = {
182263,
182264,
},
["로켓 속임수 발견"] = {
182265,
},
["가로나 소환 해제"] = {
182267,
},
["물고기 손질"] = {
182268,
},
["Quest Abandon Cleanup"] = {
182269,
},
["Scene Cancelled"] = {
182270,
},
["힘 색깔"] = {
182274,
325856,
},
["수면 - 새끼 거대괴수"] = {
182277,
},
["접촉 시 동력 방출"] = {
182282,
},
["처치 점수: 박격포 파괴"] = {
182283,
},
["지옥 가르기"] = {
182285,
188909,
},
["널빤지 운반"] = {
182286,
182301,
262418,
459928,
},
["Morgan Test 5"] = {
182288,
},
["심연의 강타"] = {
182289,
185764,
206886,
206887,
232305,
232306,
238648,
238649,
251969,
251971,
314943,
},
["거대한 지옥 폭발"] = {
182291,
189069,
},
["칼의 분노"] = {
182294,
182296,
182505,
182507,
},
["갈고리 준비 완료"] = {
182299,
182300,
182602,
182637,
182638,
182655,
215262,
245477,
347381,
},
["모으는 중"] = {
182302,
},
["아이템 - 도적 WoD PvP 전투 4P 보너스"] = {
182303,
},
["역병 통 운반"] = {
182305,
327657,
},
["Rated PvP Transform Suppression"] = {
182306,
},
["바람을 거슬러"] = {
182308,
},
["지옥불 발사"] = {
182309,
183919,
183947,
183955,
183957,
229997,
233881,
233952,
},
["미화"] = {
182311,
294459,
294467,
},
["풀기"] = {
182313,
463125,
},
["게걸스럽게 달려들기"] = {
182314,
182315,
},
["6.2 - 타나안 침공 - 함선 장면 - 유닛 순간이동"] = {
182317,
},
["이렐의 지원"] = {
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
["실체 없는 상처"] = {
182323,
182324,
},
["절망의 사슬 자기 오라 C"] = {
182326,
},
["악마의 현신"] = {
182335,
200382,
},
["감염성 깨물기"] = {
195303,
337945,
373581,
},
["추적 퀘스트 - 지옥 용광로"] = {
182339,
182340,
},
["가시투성이 껍질"] = {
182341,
},
["춤추는 불꽃 피리"] = {
259875,
259892,
},
["꿰뚫는 산호"] = {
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
["지역 트리거 대화"] = {
182363,
182474,
182481,
182501,
},
["오라 적용: 갇힌 영혼"] = {
182364,
},
["지옥화염"] = {
215311,
},
["허브로 달려갈 나이엘 소환"] = {
182368,
},
["Conversation - Naielle Attracts Player"] = {
182371,
},
["Conversation - Naielle At Hub"] = {
182374,
},
["오라 취소: 갇힌 영혼"] = {
182376,
},
["나이트메인 소환 - 1"] = {
182377,
},
["올드린 소환"] = {
182378,
},
["에랄레아 소환"] = {
182379,
},
["강제 시전: 소환"] = {
182385,
},
["비행 경로: 얼라이언스 - 사자의 감시터에서 강철 전초지"] = {
182388,
},
["어둠의 해골 오라"] = {
182400,
},
["나타노스가 섬을 떠남"] = {
182411,
},
["Cosmetic - Shadowy Construct Death"] = {
182414,
},
["Training Gear"] = {
182422,
},
["솟구침"] = {
182423,
182436,
182461,
300417,
},
["절 공격하세요"] = {
182424,
},
["나타노스가 해안에 도착"] = {
182426,
},
["Training Gear Area Trigger"] = {
182432,
},
["차원문까지 광선"] = {
182435,
206576,
1271107,
},
["아르가노스 전투 대화"] = {
182441,
},
["발키리 운반"] = {
182460,
},
["주둔지로 통하는 차원문"] = {
182464,
},
["갈고리 위치"] = {
182476,
182484,
222312,
275484,
286593,
309392,
324236,
352430,
404260,
413677,
439625,
441183,
441728,
1239130,
},
["올드린 소환(달오름 동굴)"] = {
182482,
},
["핏방울 감속"] = {
182500,
},
["승강기 올라가기"] = {
182502,
},
["승강기 내려가기"] = {
182503,
},
["불타는 군단의 부름"] = {
182510,
182511,
},
["사진 훼방탄"] = {
182563,
290843,
},
["뒤틀린 고문"] = {
182513,
},
["까마귀곰 변장"] = {
182517,
},
["돌발 불길"] = {
427319,
},
["여군주 리아드린 소환"] = {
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
["가시사슬"] = {
182529,
},
["소화 경고 오라"] = {
182530,
},
["암흑 환영"] = {
182535,
},
["블러드밸러 소환"] = {
182539,
185878,
186060,
186077,
186250,
},
["블러드레이스 소환"] = {
182540,
185879,
186062,
186079,
186251,
},
["켈레룬 소환"] = {
182541,
},
["굴단 타락 광선"] = {
182542,
},
["메라 소환"] = {
182543,
},
["오염된 상처"] = {
182544,
},
["현재 대상에게 도약"] = {
182558,
237347,
},
["애처로운 부름"] = {
182561,
},
["도입 대화"] = {
182564,
223950,
},
["피어오르는 구름"] = {
182571,
182579,
},
["지옥 정령 방벽"] = {
182573,
},
["자각의 감옥"] = {
182578,
182581,
},
["공포선장 태터세일 떠남"] = {
182584,
},
["소환 유지: 방황하는 자를"] = {
182587,
},
["고정 소각"] = {
182589,
},
["탈것 타기 먼지 흔적"] = {
182590,
270973,
},
["나무 뿌리"] = {
182591,
},
["계약 체결"] = {
182592,
182593,
},
["암흑추적자 소환"] = {
184417,
},
["태양길잡이 소환"] = {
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
["갈고리 지점 표시"] = {
182605,
182634,
182636,
},
["지역 허수아비"] = {
182607,
182610,
},
["갈고리 표시"] = {
182612,
},
["Grave Golem Periodic"] = {
182625,
182626,
},
["자연의 천벌"] = {
332350,
332351,
470478,
},
["세나리온의 지원"] = {
182628,
},
["처치 점수: 마을의 오로노크"] = {
182630,
191457,
},
["갈고리 표시 지역 트리거"] = {
182633,
182645,
182646,
182656,
},
["Game Object Despawn Periodic"] = {
182641,
469130,
470622,
},
["암울한 운명"] = {
182644,
182659,
182664,
327393,
327396,
},
["아르가노스 죽음 대화"] = {
182647,
},
["Game Object Despawn Effect"] = {
182669,
402892,
469129,
470621,
},
["Conversation - Flightmaster Shouts At Player"] = {
182676,
},
["이상한 맥주"] = {
182681,
},
["지옥핵"] = {
182692,
188989,
},
["Feather Cheat Detection"] = {
182695,
},
["차원문 종결자 지속"] = {
182696,
},
["차원문 종결자 설치 지역 트리거"] = {
182697,
},
["생선 일격"] = {
182701,
},
["지하 폭발"] = {
182707,
182708,
},
["죽음 주입"] = {
189736,
},
["강철 폭풍"] = {
182712,
182722,
},
["장면: 굴단 암호 훔침"] = {
182715,
},
["장면: 굴단 암호 훔침 - 굴단"] = {
182716,
},
["여러 환영"] = {
182718,
},
["갈고리 내리기"] = {
182719,
218238,
347374,
470173,
1294161,
1295675,
},
["복부 격돌"] = {
182728,
212878,
222239,
385531,
385691,
},
["굴단 화염 집중"] = {
182729,
},
["구불거리는 밧줄"] = {
182730,
226390,
},
["원시 돌진"] = {
182732,
},
["원시 기절"] = {
182733,
},
["밧줄 당기기"] = {
182737,
226396,
266984,
421505,
421507,
421514,
421517,
421518,
421537,
421538,
},
["장면: 시루크 처치 후 굴단"] = {
182738,
},
["원시 휘둘러치기"] = {
182741,
},
["지휘실까지 갈고리로 이동"] = {
182745,
},
["나는 밧줄 타래다"] = {
182746,
},
["땅으로 이어지는 밧줄"] = {
182748,
184301,
},
["피부리 지역 트리거"] = {
182750,
},
["피부리 도착 대화"] = {
182751,
},
["장면: 오로노크 벽 파괴 - H"] = {
182752,
},
["장면: 오로노크 벽 파괴 - 오로노크"] = {
182753,
190936,
190937,
190938,
},
["로아크 호위 중"] = {
182755,
189973,
},
["로아크에게 사라지라고 말하기"] = {
182757,
},
["무성한 만드라고라 지역 트리거"] = {
182761,
},
["장면: 굴단 최종"] = {
182766,
},
["장면: 굴단 최종 - 굴단"] = {
182767,
},
["로아크 신호: 선착장"] = {
182771,
},
["로아크 신호: 갈고리"] = {
182772,
},
["무거운 무기"] = {
182773,
},
["린의 선봉대"] = {
182775,
},
["증기 손실"] = {
182777,
182779,
},
["엘룬의 입맞춤 지역 트리거"] = {
182781,
},
["고갈된 지옥불정령"] = {
182784,
},
["로아크의 밧줄"] = {
182785,
},
["로아크 신호: 갈고리 사용"] = {
182786,
},
["원시 포효"] = {
182789,
305894,
355417,
355418,
},
["로아크의 희생자 소환"] = {
182790,
},
["심판 점수"] = {
182792,
182793,
182796,
},
["영혼 분출"] = {
236160,
270617,
},
["원시 짓이기기"] = {
182795,
},
["산으로 순간이동"] = {
182799,
182800,
},
["황천문"] = {
182802,
},
["방해 점수"] = {
182803,
182804,
182805,
},
["RESUE_182816"] = {
182816,
},
["떡갈잎 지역 트리거"] = {
182818,
},
["떡갈잎 정화 광선"] = {
182821,
},
["지옥핵 변환"] = {
182825,
},
["타일라의 구출 트리거"] = {
182827,
},
["알 떨어뜨리기"] = {
182834,
305329,
1298273,
1298282,
1306390,
1312181,
1312195,
},
["바위피의 급습"] = {
182836,
},
["바위피 분출"] = {
182844,
},
["브림빌 소환: 소환 유지"] = {
182850,
},
["사티로스 타락자 소환"] = {
182851,
},
["불안정한 지옥불정령 하수인"] = {
182852,
},
["비버 소환"] = {
182858,
374884,
},
["처치 점수: 브림빌의 여정"] = {
182859,
},
["부수기"] = {
182862,
392369,
392372,
1289913,
},
["추종자: 비통의 오로노크"] = {
182864,
},
["질주의 바람"] = {
182869,
},
["숲의 축복"] = {
182870,
},
["추가 목표 실행"] = {
182873,
192414,
220051,
220065,
},
["자연의 힘"] = {
428381,
},
["파멸의 불 시선 고정"] = {
182879,
},
["차원문 처치 점수"] = {
182881,
},
["유물 주입"] = {
182886,
},
["공허 파고들기"] = {
182895,
182896,
},
["치명적인 음산함"] = {
182925,
},
["선착장 추가 목표 시작 - 얼라이언스"] = {
182902,
},
["악몽 뱉기"] = {
182906,
},
["지식의 성서"] = {
182910,
},
["사악한 폭발"] = {
214355,
},
["은빛 성기사단의 대영주"] = {
182913,
},
["환영 효과"] = {
182919,
},
["파동"] = {
182920,
194849,
194853,
196462,
202202,
213286,
1325811,
},
["베시르 타기"] = {
182921,
209076,
215846,
232855,
},
["얼라이언스 지도 강조"] = {
182924,
},
["시험용 빛나는 눈"] = {
182936,
},
["공격자 신호"] = {
182937,
},
["공격자 신호 모형"] = {
182940,
},
["아리오크 소환 3"] = {
182942,
},
["악마강철 손목보호대"] = {
235159,
},
["악마강철 허리보호대"] = {
235160,
},
["악마강철 견갑"] = {
235161,
},
["악마강철 경갑"] = {
235162,
},
["악마강철 투구"] = {
235163,
},
["악마강철 건틀릿"] = {
235164,
},
["악마강철 장화"] = {
235165,
},
["악마강철 가슴보호갑"] = {
235166,
},
["그림자 환영 소환"] = {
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
["영혼 가르기"] = {
247957,
452436,
},
["_JKL Shadowy Red"] = {
182955,
},
["_JKL Shadowy Blue"] = {
182956,
},
["갈고리 시각효과"] = {
182959,
183002,
215221,
218237,
221043,
},
["엄격한 규율"] = {
373183,
},
["용 타기 사전시전"] = {
182961,
},
["지맥석 발굽보호대"] = {
233044,
},
["공격자 갈고리 지역 트리거"] = {
182995,
},
["지옥 칼날"] = {
183016,
183019,
183210,
183370,
183641,
183643,
187015,
},
["영혼 내보내기"] = {
183022,
183023,
},
["지옥 반발"] = {
183050,
184241,
},
["장면: 피난처 안의 오로노크와 동맹"] = {
183053,
},
["장면: 피난처 안의 오로노크와 동맹 - 오로노크"] = {
183055,
},
["이벤트 - 암호 회수"] = {
183056,
},
["노움 비행기"] = {
183057,
},
["최종 장면에서 취소"] = {
183063,
},
["폭풍의 부름"] = {
190865,
190881,
266977,
266978,
278582,
285259,
392382,
},
["James Shadowy Test"] = {
183071,
},
["폭풍의 부름 모형 지역 트리거"] = {
183073,
},
["폭풍 점수"] = {
183084,
},
["타락한 사제 생성 시각 효과"] = {
183085,
},
["임프 차기"] = {
183105,
183106,
},
["지맥석의 특징: 장면 재생 - 폭발"] = {
183107,
},
["전쟁 북"] = {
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
263593,
263594,
267023,
267031,
1306022,
1306048,
1306064,
},
["악몽 타락"] = {
183119,
224942,
},
["선착장 추가 목표 시작 - 호드"] = {
183121,
},
["악마의 부름"] = {
183122,
205145,
1276947,
},
["이름 각인"] = {
183124,
183125,
183133,
183134,
191440,
191539,
191544,
},
["티탄 강하"] = {
183143,
},
["역병 타액"] = {
183151,
},
["하피의 부름"] = {
183150,
},
["처치 점수 및 제거 - 호드"] = {
183152,
},
["신드랄의 잔해 소환"] = {
183154,
},
["지옥수호병 생성"] = {
183157,
},
["_JKL Test Possess"] = {
183171,
},
["병 열기"] = {
183172,
},
["어둠 파동"] = {
183173,
},
["용의 피 술"] = {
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
["장식 - 공허 폭발 자신"] = {
183185,
1287554,
},
["왼쪽으로 통 이동"] = {
183187,
},
["가운데로 통 이동"] = {
183188,
},
["오른쪽으로 통 이동"] = {
183189,
},
["호드 지도 강조"] = {
183190,
},
["순간이동 - 퀘스트 - 티탄 차량 - 시작으로 순간이동"] = {
183193,
},
["Tracking Quest - Throne of Kil'jaeden"] = {
183200,
183203,
},
["내리쳐 베기"] = {
183202,
},
["고통의 서약"] = {
183205,
},
["통 탑승"] = {
183213,
},
["군단 생성"] = {
230280,
},
["브리쿨 폭발"] = {
183228,
},
["지옥 전도체 파괴"] = {
183229,
183230,
183231,
},
["흡수의 이빨"] = {
183232,
},
["어둠의 휩쓸기"] = {
1235497,
1235584,
1235585,
1235586,
1265352,
},
["누런 타액"] = {
183234,
183235,
183238,
},
["연습 카메라"] = {
183236,
183237,
183450,
183451,
},
["갈고리 충격"] = {
183240,
},
["격려의 빛"] = {
183242,
183244,
183338,
184769,
},
["하얀물 태풍 장식"] = {
183247,
},
["몰아치는 격류"] = {
271410,
271416,
},
["파티광 위협"] = {
183250,
183253,
},
["불꽃의 유혹"] = {
190048,
},
["선택"] = {
183257,
271450,
325383,
325409,
325410,
422092,
422101,
428561,
442306,
449861,
463366,
1228224,
1267127,
1299491,
1299492,
},
["장면: 공중 분석 장치"] = {
183258,
183259,
},
["무릎에 앉기"] = {
183260,
183261,
183310,
183311,
183312,
183313,
},
["조난 신호"] = {
183266,
183267,
470354,
},
["지맥석 용재"] = {
183278,
184181,
184308,
},
["지맥석 주괴"] = {
183279,
},
["가열된 지맥석 주괴"] = {
183280,
},
["지맥석 판금손목"] = {
183281,
},
["흉포한 울음소리"] = {
286810,
290605,
471287,
473533,
},
["지맥석 손가락보호대"] = {
183283,
},
["암흑 채찍"] = {
254727,
254732,
260256,
430717,
},
["쇼트퓨즈 특제 폭탄"] = {
183289,
282359,
},
["타이자 배틀포지 소환"] = {
183294,
183295,
},
["신왕 장면"] = {
183296,
183300,
183301,
},
["수사 사무엘 소환"] = {
183297,
183298,
},
["쇼트퓨즈 폭발"] = {
252166,
},
["장제"] = {
183315,
},
["심판의 응징"] = {
183321,
183403,
},
["강력한 지옥 시전"] = {
183322,
},
["포탄 장면"] = {
183341,
225502,
},
["자연 장식 정신집중"] = {
183343,
},
["검은송곳니 시각 효과"] = {
183351,
},
["사슬 끊기"] = {
183352,
},
["빠른 도약"] = {
183355,
1281788,
},
["유동 시체 변신"] = {
183358,
183360,
},
["지옥의 선물"] = {
183361,
183372,
},
["공포날개 낙하 타기 역순 시전"] = {
183364,
},
["균열의 충돌"] = {
183379,
},
["티탄 여행"] = {
183381,
},
["퀘스트 제거 - 티탄 탈것 추가 목표"] = {
183384,
},
["휩쓰는 칼날"] = {
183390,
1296318,
1296366,
1296388,
},
["부족의 지식: 대화"] = {
183392,
},
["대장 인터페이스 강제로 열기"] = {
183400,
},
["깨어 있는 악몽"] = {
183404,
210068,
221057,
313274,
1253461,
},
["순간이동: 희망의 빛 예배당"] = {
183405,
},
["키린 토 학자 소환"] = {
183406,
},
["자비의 오라"] = {
183415,
295654,
},
["여명의 축복"] = {
183416,
333122,
337747,
385127,
462807,
463422,
1241948,
},
["이봐 무이른!"] = {
183421,
},
["B-2 개인용 이동기"] = {
183422,
},
["정전기 소용돌이"] = {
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
["미사일"] = {
183426,
},
["방출된 악몽"] = {
183428,
306654,
},
["거대 우두머리 착지"] = {
183429,
200460,
},
["끈적이는 담즙"] = {
183430,
183443,
},
["로켓 타기"] = {
183431,
274332,
274510,
},
["Emerge Test"] = {
183437,
},
["조난 신호 시각효과"] = {
183439,
},
["소멸석"] = {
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
["환영의 장막"] = {
183447,
},
["약한 다리"] = {
183456,
},
["강력한 강타"] = {
183457,
184424,
188147,
195172,
257336,
277648,
296748,
},
["상자 붙잡기"] = {
183458,
},
["공격력 -25%"] = {
183467,
},
["도검"] = {
183472,
246038,
},
["정신 지배 보호모"] = {
183481,
},
["일정 지연"] = {
183485,
},
["죽음의 언저리"] = {
183486,
191056,
},
["우지직!"] = {
183494,
},
["파괴의 구슬"] = {
188061,
221107,
},
["농부 집결"] = {
183500,
},
["톡 쏘는 수수께끼의 명약"] = {
183501,
183505,
},
["근접 대상 증오 공격 제거"] = {
183504,
},
["지옥 주입: 가르기"] = {
183509,
},
["지옥수호병 사령관 소환"] = {
183511,
},
["지옥 수정 보호막"] = {
183514,
},
["지옥 조작"] = {
183515,
},
["지옥 주입: 회오리"] = {
183516,
},
["보호막 수정 죽음"] = {
183518,
},
["파멸불꽃 사격"] = {
183529,
},
["철퇴"] = {
183534,
},
["가시 돋친 혀"] = {
183538,
183539,
183540,
194846,
194851,
194852,
204136,
},
["목적지로 순간이동"] = {
183544,
},
["벌레의 부름"] = {
183548,
183554,
183573,
},
["Drain Removed Test"] = {
183552,
},
["오버스파크의 조종기"] = {
183557,
},
["역겨운 웅덩이"] = {
183560,
193605,
},
["수제 지맥석 건틀릿"] = {
183562,
},
["Tanaan 6.2 - Fel Forge - Engineer Carrying Crate"] = {
183563,
},
["Tanaan 6.2 - Fel Forge - Engineer Drop Crate"] = {
183564,
},
["폭풍 용 소환 - 문지기에게 가는 비행 경로"] = {
183570,
},
["무쇠결속 상자 파괴"] = {
183572,
184470,
},
["덩굴 광선"] = {
317760,
},
["분쇄의 충돌"] = {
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
["복제된 환영"] = {
183624,
188591,
227010,
},
["폭풍 용 소환 - 차원문으로 가는 비행 경로"] = {
183627,
},
["톱니 원반"] = {
183633,
},
["운반 중첩"] = {
183635,
},
["재무장"] = {
183639,
184058,
184074,
256489,
256490,
256494,
256588,
256706,
348124,
1243129,
},
["음산한 혼령 알림"] = {
183644,
},
["밤의 유령 소환"] = {
183664,
},
["지옥불길 망치"] = {
183671,
},
["지옥불 대포 주기적인 효과 1"] = {
183675,
224956,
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
["폭풍화살"] = {
183712,
183713,
},
["늪의 힘"] = {
183693,
},
["수수께끼 늪 과일"] = {
183694,
},
["악마 위협 신호"] = {
183696,
184649,
185446,
187816,
196225,
},
["1000 Threat to Current Target"] = {
183697,
},
["격려의 포효"] = {
183698,
},
["분출의 격돌"] = {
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
["티리온 소환"] = {
183717,
183738,
},
["고룡혓바닥 뼈다귀 도구 - 1 레벨"] = {
183718,
},
["그리핀 기수 소환"] = {
183727,
},
["악마 타락"] = {
183728,
183729,
184431,
189235,
189986,
},
["선택된 자의 빛"] = {
183730,
250384,
},
["군단사냥개 차원문"] = {
183733,
183735,
183739,
},
["해골 발사"] = {
183736,
},
["소식 끊긴 군단: 완료"] = {
183741,
},
["갇힌 로즈 보기"] = {
183750,
},
["지옥 파편 파괴"] = {
183753,
},
["_JKL No Items Test"] = {
183754,
},
["악몽에게 장식 이세라 소환"] = {
183755,
},
["꽃가루 방어"] = {
183756,
},
["강화 효과 덮개 A"] = {
183761,
},
["파멸의 버섯"] = {
270153,
327995,
328000,
415560,
415561,
1221975,
1221980,
},
["가족 소환 1 - 주인"] = {
183772,
},
["가족 소환 1 - 아이"] = {
183773,
},
["가족 1: 강제 점수"] = {
183777,
},
["가동 중지"] = {
183779,
},
["방해의 격노"] = {
183782,
},
["반물질"] = {
183786,
183799,
364885,
1243700,
1243701,
1243703,
1250051,
},
["풀려난 고통"] = {
183788,
183804,
344913,
},
["지옥불 포탄 떨구기"] = {
183792,
},
["지옥불 포탄 운반 중"] = {
183793,
},
["지옥수호병 대장 소환"] = {
183796,
},
["에레다르 소환"] = {
183798,
184418,
210085,
},
["가족 소환 2 - 부인"] = {
183807,
},
["응보의 영혼"] = {
183809,
},
["신속의 포효"] = {
183814,
185221,
},
["지옥 실체화"] = {
183815,
},
["악마의 차원문 파괴"] = {
183816,
226984,
},
["페넬로피 소환"] = {
183818,
186926,
},
["가족 3: 강제 점수"] = {
183819,
},
["신성 질풍"] = {
183823,
183824,
183825,
184959,
},
["1의 피해"] = {
183826,
},
["대영주의 손길"] = {
183827,
185269,
},
["죽음의 낙인"] = {
187622,
189003,
},
["지옥불 공성 전차 파괴"] = {
183829,
},
["공포사냥개 순간이동"] = {
183830,
},
["축성의 타격"] = {
183831,
183832,
183833,
},
["기사단의 길"] = {
183835,
},
["약탈 중"] = {
183838,
},
["차원문 소환 해제"] = {
183842,
},
["나루의 목소리"] = {
183844,
184756,
184757,
},
["알렉산드로스의 복수"] = {
183845,
},
["지옥불길 보호막"] = {
183847,
205826,
214717,
217806,
240377,
1270412,
},
["욕구 충족"] = {
183848,
},
["피에 굶주린 칼날 전환"] = {
183850,
},
["악몽에게 가는 이세라 비행 경로 소환"] = {
183851,
},
["지옥불꽃 폭발"] = {
183853,
},
["이름 변경"] = {
183855,
466245,
466247,
466249,
},
["머리 위의 웃는 해골 가면"] = {
183867,
},
["쥬베이의 대상"] = {
183869,
183877,
},
["악몽 01 처치 점수"] = {
183875,
},
["Cosmetic - Big Fire Explosion and Nova"] = {
183880,
},
["Cosmetic - Blacksmith Water Steam Impact - In Front of You"] = {
183882,
},
["피투성이 일"] = {
183893,
},
["이름 없는 왕 소환"] = {
183911,
},
["분쇄의 포효"] = {
183917,
186919,
189612,
216843,
},
["틈새 전진"] = {
183925,
},
["끔찍한 수의 군단에 맞서: 왕 보라스 사망 02 - TH 대화"] = {
183937,
},
["지옥불 강타"] = {
183938,
192709,
},
["장식 - 창 투척"] = {
183940,
},
["굶주린 강타"] = {
1331742,
},
["제한된 연료"] = {
183945,
250001,
},
["7.0 유물 보물 - 상호작용 효과 - 성공 - 광선"] = {
183954,
},
["지옥화염 지옥불정령 소환"] = {
183956,
},
["부상당한 드루이드 - 점수 오라"] = {
183958,
230253,
},
["지축을 울리는 강타"] = {
183960,
},
["7.0 유물 보물 - 추적자 소환 - 성공"] = {
183966,
184026,
},
["어둠의 역술사 알림"] = {
183971,
},
["지옥 면역"] = {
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
["어미의 눈먼 분노"] = {
183987,
},
["1단계 수정 도움말"] = {
183988,
224822,
},
["순교자의 빛"] = {
447985,
447988,
447998,
},
["경의 표하기"] = {
183999,
184000,
223415,
223475,
251372,
251373,
461042,
1243274,
1293465,
1300043,
1300054,
},
["꽃 놓기: AI 시전"] = {
184002,
},
["해골 소환: AI 시전"] = {
184004,
},
["환영 소환 해제"] = {
184008,
187024,
420053,
},
["악몽 전투 위상 입장"] = {
184011,
},
["전투 이탈 확인"] = {
184019,
184020,
},
["시간제한 폭발"] = {
184022,
},
["위장 영혼 장식"] = {
184024,
},
["위장 부하 활성화"] = {
184040,
184041,
184042,
},
["뾰족한 칼끝"] = {
184046,
184050,
316422,
1272138,
},
["_JKL GetVehiclePassengersTargetingTest"] = {
184051,
},
["맥스웰 티로서스 소환"] = {
184052,
},
["도끼"] = {
184055,
281075,
351314,
356904,
410526,
},
["지축을 울리는 대지"] = {
184064,
308971,
309031,
309318,
318122,
411593,
412644,
448948,
448953,
459120,
459152,
},
["타락의 화살"] = {
184072,
189599,
364649,
},
["대상 지정 제한"] = {
184068,
271242,
313020,
455439,
},
["촉수 타기"] = {
184070,
},
["상호작용 오브젝트 호출"] = {
184080,
},
["달라란으로 날아가기"] = {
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
["티리온과 티로서스 소환"] = {
184085,
184086,
184087,
},
["유혈 일격"] = {
184090,
},
["현혹 구출"] = {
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
["해방된 생장"] = {
184095,
184372,
184373,
},
["잔류 마력"] = {
184096,
184101,
184859,
184869,
184886,
184887,
184890,
184891,
186534,
393605,
393606,
},
["원시 숨기"] = {
184097,
},
["추적 퀘스트 - 강철 전초지"] = {
184099,
184106,
},
["아군 구출 지역 트리거"] = {
184104,
},
["원시 암습"] = {
184105,
184109,
},
["감전 그물"] = {
184110,
},
["전투식량"] = {
184112,
184115,
},
["니트로 주입장치"] = {
184114,
},
["자신 순간이동 - 세나리우스의 숲"] = {
184131,
},
["추종자: 아리오크"] = {
184133,
},
["플레이어 통한 군단 처치 점수"] = {
184151,
},
["전쟁그론 공중포격"] = {
184163,
184192,
},
["글라시엘라 소환"] = {
184169,
},
["영혼 형상"] = {
184173,
303616,
303786,
307373,
307390,
313240,
329309,
},
["원시 갈퀴 발톱"] = {
184175,
},
["원시 이빨"] = {
184180,
},
["단단한 지맥석 주괴"] = {
184182,
184309,
},
["가열된 단단한 지맥석 주괴"] = {
184183,
},
["무디고 단단한 지맥석 손목보호대"] = {
184184,
},
["단단한 지맥석 손목보호대"] = {
184185,
},
["끈적거리는 음식"] = {
184187,
},
["THE IRON FRONT TEST"] = {
184191,
},
["고통의 방벽"] = {
184198,
186786,
189683,
},
["어둠의 손짓"] = {
184210,
},
["가열된 소형 금속 조각"] = {
184214,
},
["가열된 중형 금속 조각"] = {
184215,
},
["가열된 대형 금속 조각"] = {
184216,
},
["금속 조각 손가락보호대"] = {
184217,
},
["금속 조각 손바닥보호대"] = {
184218,
},
["금속 조각 손보호대"] = {
184219,
},
["금속 조각 판금손목"] = {
184220,
},
["중립 깃발"] = {
184221,
},
["고문관 포로 풀어주기"] = {
184224,
},
["살게레이 통솔자 알림"] = {
184230,
},
["혼돈의 칼날"] = {
184236,
211796,
211797,
247938,
},
["공포!"] = {
184238,
190739,
},
["소박한 약초채집꾼의 모종삽"] = {
184240,
},
["나샬의 아귀 대기열 등록"] = {
184245,
228712,
},
["이세라의 분노"] = {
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
["보호 룬"] = {
184260,
},
["기사군주 블러드밸러 소환"] = {
184261,
},
["메라 돈블레이드 소환"] = {
184262,
},
["승자의 광란"] = {
184267,
},
["최종장 전환"] = {
184269,
},
["지옥화염 쇄도"] = {
184277,
184283,
185049,
193658,
222035,
},
["구속 벗어나기"] = {
184285,
},
["난 고블린 지도입니다."] = {
184299,
},
["혼돈의 파열"] = {
1239309,
1239310,
1239312,
},
["이세라의 도움"] = {
184304,
},
["갈고리!"] = {
184307,
351401,
351402,
352474,
352475,
352496,
352531,
354211,
},
["지맥석 조각"] = {
184310,
},
["마이에브 풀어주기"] = {
184311,
},
["지맥석 용재 덩어리"] = {
184312,
},
["단단한 지맥석 덩어리"] = {
184313,
},
["가열된 단단한 지맥석 덩어리"] = {
184314,
},
["단단한 지맥석 못"] = {
184315,
},
["애꾸눈"] = {
184324,
},
["죽음의 환영 소환"] = {
184326,
184594,
},
["착란의 강림"] = {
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
["세계씨앗 심기"] = {
184332,
},
["점령 지점 처치 점수"] = {
184333,
},
["시뻘겋게 달아오른 지맥석 주괴"] = {
184336,
},
["지맥석 정강이보호대"] = {
184337,
},
["지맥석 발꿈치보호대"] = {
184338,
},
["지맥석 발보호대"] = {
184339,
},
["지맥석 발바닥보호대"] = {
184340,
},
["지맥석 안면보호대"] = {
184341,
},
["지맥석 투구 꼭대기"] = {
184342,
},
["지맥석 목보호대"] = {
184343,
},
["수제 지맥석 장화"] = {
184344,
},
["수제 지맥석 투구"] = {
184345,
},
["악몽 02 추적 플래그 완료"] = {
184349,
},
["울부짖는 도끼"] = {
184350,
184370,
},
["격노의 재생력"] = {
184364,
316474,
397410,
397411,
397412,
},
["영혼 장식"] = {
184375,
184451,
},
["일반 채광용 곡괭이"] = {
184376,
},
["검은 떼까마귀 요새 유령 시각 효과"] = {
184387,
},
["영구 죽은 척하기 (25미터 광역, 기절, 추적 불가, PC 면역, NPC 면역)"] = {
184390,
},
["유혈 찌르기"] = {
184399,
184411,
184415,
},
["추가 목표: 뼈"] = {
184400,
},
["무늬가 새겨진 지맥석 손목보호대"] = {
184403,
},
["유황석으로 뒤덮인 손목보호대"] = {
184405,
},
["유황석이 굳어 붙은 손목보호대"] = {
184407,
},
["명인 지맥석 손목보호대"] = {
184408,
},
["악마의 위협"] = {
184409,
},
["대공포 폭파"] = {
184420,
184427,
186304,
},
["연역한 전사: 갈비뼈"] = {
184423,
},
["창 운반"] = {
184426,
390574,
1303818,
},
["마크루라 물 장식 정신집중"] = {
184432,
},
["덮개 제거"] = {
184434,
},
["불안정한 영혼"] = {
186634,
252280,
1292869,
},
["바위 티탄"] = {
184443,
},
["Demon Hunter: Learn New Ability Spell Visual Test"] = {
184444,
},
["종이 차기"] = {
184446,
},
["보물 함정 폭발 생성"] = {
184462,
},
["소환 - 영혼구"] = {
184466,
},
["물의 정령 가두기"] = {
184467,
},
["티탄 광선"] = {
184468,
259461,
259677,
},
["공허의 안개"] = {
184475,
},
["바닥으로 도약 시각 효과"] = {
184483,
184768,
},
["지옥불 유황"] = {
191970,
},
["애완동물 앉아/쿨쿨/춤/사용/특수"] = {
184506,
},
["나는 강철 호드 수송선이다"] = {
184512,
},
["생성 - 지역 트리거 (영혼구)"] = {
184516,
},
["재사용 대기시간: 생명체 특수 1 (3초)"] = {
184517,
},
["수송선 폭발"] = {
184522,
},
["유성 낙하"] = {
184524,
},
["마법 폭발 충돌 (기본/오프셋)"] = {
184536,
},
["지옥 보호막"] = {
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
["가라앉히는 중"] = {
184544,
306149,
},
["장막 제거"] = {
184547,
},
["검은물 드리아드 집중"] = {
184548,
},
["더럽혀진 유해"] = {
184550,
},
["악몽의 차원문"] = {
184555,
204617,
208738,
312722,
},
["해골 그리핀 낙하 타기 역순 시전"] = {
184569,
},
["선착장 도입 퀘스트 실행"] = {
184570,
184577,
197203,
197204,
},
["아크타르의 환영"] = {
184572,
184581,
},
["어둠 주입"] = {
184573,
409340,
409341,
410653,
},
["빛을 구부리는 망토"] = {
184574,
},
["심판의 칼날"] = {
283580,
294072,
357784,
363971,
},
["룬석 전환"] = {
184579,
},
["룬석 소환"] = {
184582,
184792,
184794,
192155,
192156,
192157,
},
["적의 눈은 내 것: 지옥불 구체 모형 소환"] = {
184583,
},
["룬석 활성화"] = {
184585,
208815,
208816,
216204,
},
["필멸의 손길"] = {
184586,
},
["근원 활성화 시작"] = {
184588,
},
["룬석 소환 해제"] = {
184589,
184796,
184797,
},
["영혼 균열"] = {
188288,
239001,
239004,
336807,
344856,
344864,
},
["폭탄 위치 힌트 켜기"] = {
184598,
},
["지옥불덩이 작렬"] = {
184607,
184608,
},
["모든 오라 제거"] = {
184609,
189878,
},
["노예근성"] = {
184615,
},
["다크문 놀 업적 주문"] = {
184616,
},
["영혼 응축"] = {
230247,
230251,
},
["쓰러진 왕의 축복"] = {
184624,
},
["아르거스의 대리인 소환"] = {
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
["애완동물 달래기"] = {
184634,
},
["아리오크 죽음"] = {
184642,
},
["발샤라 - 깨어난 자들의 몰락 장면 - JSB"] = {
184643,
},
["치명적인 사격"] = {
184647,
221113,
221114,
260393,
260395,
269502,
348726,
},
["악마 선동자"] = {
184648,
},
["이세라 (회전 중) - 주문 적중 시 신호"] = {
184650,
},
["악몽의 형상"] = {
203025,
203909,
204084,
},
["장식용 물 폭발 던지기 (대형)"] = {
184659,
},
["환영의 형상"] = {
184669,
},
["울부짖는 공포"] = {
184679,
184680,
184683,
184684,
},
["파괴의 고리"] = {
184697,
},
["글라시엘라 빙결"] = {
184691,
},
["이름 및 외모 복사"] = {
184694,
},
["플레이어 죽음 신호"] = {
184695,
184702,
},
["플레이어 외모 복제"] = {
184701,
},
["타오르는 손"] = {
184703,
260575,
},
["낫 광선"] = {
184710,
},
["검은물 지킴이 정신 집중"] = {
184716,
},
["특수"] = {
184717,
184718,
184719,
184786,
},
["통 싣기"] = {
184732,
184733,
},
["창공석"] = {
184735,
184737,
184738,
184758,
},
["지옥의 손"] = {
184736,
207101,
218209,
},
["차원문 수호자 소환"] = {
184739,
190402,
190403,
190404,
190405,
},
["차원문 임프 소환"] = {
184742,
},
["차원문 사냥개 소환"] = {
184743,
},
["영구 죽은 척하기 및 경례 고정"] = {
184744,
},
["악마강철 다루기: 장면 재생 - 세번 두드리기"] = {
184749,
},
["통 채우기"] = {
184755,
},
["영혼 곰 (소환)"] = {
184765,
},
["자신 복제! (자신)"] = {
184766,
},
["폭군의 불멸"] = {
184770,
},
["구원자의 활력"] = {
184771,
},
["격전을 향해: 대마법사 카드가 소환"] = {
184775,
},
["이세라 (회전 중) - 생성 시 주기적인 오라"] = {
184776,
},
["튕겨내기"] = {
184778,
},
["임시 - 컷신"] = {
184782,
184790,
194132,
},
["Overrun and Overgrown Kill Credit"] = {
184789,
},
["아리오크 탈출"] = {
184791,
184795,
},
["휘젓기"] = {
184793,
255615,
258203,
275168,
391187,
391188,
391190,
},
["근원 활성화 취소"] = {
184798,
},
["정령 수호자 소환"] = {
184803,
279730,
279755,
279756,
279757,
},
["추종자: 여군주 리아드린"] = {
184818,
},
["추종자: 아포니 브라이트메인"] = {
184819,
},
["무모한 약점"] = {
184824,
},
["추종자: 구원자 보로스"] = {
184825,
},
["횃불 불길 시각효과"] = {
184830,
},
["향 시각효과"] = {
184831,
},
["잿빛"] = {
184833,
186015,
316820,
355559,
356198,
393785,
},
["빛나는 손"] = {
184834,
335359,
},
["폭발성 혼합물"] = {
378824,
378827,
},
["공중 부양 애니메이션 대체"] = {
184840,
},
["_JKL Hotfix Test - New Spell + Visual"] = {
184841,
},
["정의의 칼날"] = {
184843,
},
["축성의 칼날"] = {
184848,
184849,
184850,
},
["복수의 폭풍"] = {
184851,
184855,
},
["마력 오염"] = {
184852,
184853,
184854,
},
["시각효과 모형 - 영혼 사슬"] = {
184856,
},
["마력 울렁증"] = {
469076,
},
["충직한 수호자"] = {
1225672,
},
["아크타르 대화"] = {
184882,
192524,
192525,
192527,
},
["7.0 유물 보물 - 제단 - 기원"] = {
184883,
},
["군단 구조물 생성"] = {
184892,
},
["부정의 고리"] = {
184968,
},
["산산조각 창"] = {
185058,
},
["확산하는 빛"] = {
185100,
},
["나루의 수양"] = {
185103,
},
["썰물"] = {
185201,
429045,
1242662,
},
["전술적 쇄도"] = {
186604,
},
["구속된 고통"] = {
184942,
184943,
},
["룬 방어"] = {
454788,
},
["죽음 인식"] = {
469642,
},
["대지하수인 조종"] = {
184935,
},
["스톰윈드 기사 소환"] = {
184951,
},
["7.0 유물 보물 - 제단 - 기원 웅덩이"] = {
184953,
},
["7.0 유물 보물 - 제단 - 기원 번개"] = {
184962,
},
["지옥사냥개 생성"] = {
184973,
},
["네테라의 빛 주기적인 효과"] = {
184977,
},
["격노수호병 생성"] = {
184981,
},
["오른쪽 위 사슬"] = {
184988,
264563,
},
["왼쪽 위 사슬"] = {
184992,
264564,
},
["오른쪽 아래 사슬"] = {
184993,
264565,
},
["왼쪽 아래 사슬"] = {
184995,
264566,
},
["치유 감지"] = {
184998,
},
["지옥불 대포"] = {
185007,
185596,
200461,
200463,
224955,
224957,
224959,
231187,
231189,
231216,
231217,
231218,
231219,
231220,
231221,
},
["장면: 벨하리/고어핀드 대화 - 벨하리 소환"] = {
185009,
},
["희생 자세"] = {
185010,
},
["투석기 A"] = {
185012,
},
["집중된 혼돈"] = {
328438,
},
["7.0 유물 보물 - 죽음의 기사/성기사 감지"] = {
185018,
},
["긴급 소집!"] = {
185020,
185021,
185023,
185025,
},
["투석기 B"] = {
185022,
},
["티르의 손 시각효과"] = {
185029,
185031,
},
["소환 중"] = {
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
367551,
371417,
1224126,
1250163,
1252782,
1265556,
1266479,
1287720,
},
["룬의 현자와 맞서기"] = {
185032,
},
["헬하임 순간이동"] = {
185033,
185037,
},
["지옥불 포탄"] = {
185042,
185067,
},
["섀클 씨의 부탁: 세스카 시팽 소환"] = {
185045,
},
["이벤트 시작"] = {
185051,
241025,
241696,
313103,
323514,
343000,
414211,
},
["섀클 씨의 부탁: 클리브 썬더힐 소환"] = {
185054,
},
["섀클 씨의 부탁: 온화한 로쉬 소환"] = {
185056,
},
["전사의 영혼 소환"] = {
185060,
253532,
},
["검은 창"] = {
185061,
},
["비술사의 영혼 소환"] = {
185063,
},
["용기수의 영혼 소환"] = {
185064,
},
["정화된 파멸의 인도자"] = {
185068,
198754,
199685,
},
["엉겅퀴잎 덩굴"] = {
185069,
},
["파멸의 인도자 소환"] = {
185070,
185078,
},
["달빛날개 풀어주기"] = {
185071,
225082,
234146,
},
["섀클 씨의 부탁: 초록의 그레이스 소환"] = {
185073,
},
["풀려난 달빛날개 소환"] = {
185076,
},
["끝없는 결의"] = {
185086,
},
["고대의 감시자의 축복"] = {
185088,
},
["고무적인 존재"] = {
185089,
185090,
192944,
},
["불시의 일격"] = {
185096,
},
["군단 침략자 신호"] = {
185111,
},
["나이트메인 타기"] = {
185112,
},
["가시나무 던지기"] = {
185113,
186638,
},
["지옥칼날 베기"] = {
212950,
},
["소환 - 가치 없는 콜본 001"] = {
185120,
},
["길니아스 왕실근위병 소환"] = {
185122,
},
["혐오"] = {
185124,
},
["놈리건 땜장이 소환"] = {
185125,
},
["아이템 - 수도사 T18 운무 2P 보너스"] = {
185126,
},
["넝마 운반"] = {
185132,
},
["마력 줄기"] = {
386135,
386141,
386240,
386242,
},
["룬의 광기"] = {
185151,
},
["화염 결속"] = {
216256,
216257,
221429,
221430,
},
["생명 연장"] = {
410687,
},
["악몽표범 소환"] = {
185161,
},
["먹물"] = {
185163,
314789,
},
["특화: 악마의 현신"] = {
185164,
},
["노련한 뱃사람 시각효과"] = {
185166,
},
["7.0 발샤라 - BO: 요정 연못 - 몬스터 - 요정 - twh"] = {
185174,
},
["생명력 모두 회복"] = {
185176,
},
["도끼 휘두르기"] = {
185177,
311549,
343592,
343596,
343598,
343600,
343602,
},
["강제 시전 - 영혼 흡수"] = {
185179,
},
["강철 포탑"] = {
185184,
},
["기력"] = {
185188,
281956,
1249561,
1269657,
},
["파멸의 군주 변신"] = {
185192,
185193,
185194,
185196,
185198,
},
["대화 상호작용"] = {
185195,
209897,
245551,
},
["야수 친화"] = {
185202,
},
["장면 재생 - 용이 대형 수정 들어올림"] = {
185203,
},
["광포한 야수 활성화"] = {
185204,
},
["시간 위상 갱신 - 7초"] = {
185225,
},
["실체 없는 공명 생성"] = {
185243,
},
["대상에게 일반 트리거 1"] = {
185246,
},
["술 취한 노련한 뱃사람 시각효과"] = {
185247,
},
["실체 없는 공명 소환"] = {
185251,
},
["장면: 오로노크 벽 파괴 - 이렐"] = {
185253,
},
["장면: 오로노크 벽 파괴 - 드렉타르"] = {
185254,
},
["첨탑 강화 시각효과"] = {
185256,
185257,
186633,
},
["아이템 - 수도사 T18 운무 4P 보너스"] = {
185258,
},
["그롬마쉬"] = {
185263,
185578,
190734,
},
["나이트메인 소환 - 2"] = {
185264,
},
["얼라이언스를 위하여!"] = {
279533,
289062,
418047,
425720,
460680,
},
["나이트메인 소환 - 3"] = {
185266,
},
["차량 오라"] = {
185270,
257384,
},
["아르가노스 25% 대화"] = {
185271,
},
["대지 집중 2 레벨"] = {
185272,
},
["혼돈의 폭풍"] = {
185279,
196290,
196292,
},
["일제 포격"] = {
188822,
},
["엘린디아 소생시키기"] = {
185285,
},
["장면: 오로노크 벽 파괴 - A"] = {
185286,
},
["영혼 추출"] = {
185287,
185722,
},
["7.0 - 영혼 폭발"] = {
185289,
},
["수직 안내선 표시기"] = {
185290,
},
["수평 안내선 표시기"] = {
185292,
},
["아이템 - 드루이드 T18 회복 2P 보너스"] = {
185294,
},
["지옥불정령 소환 v2"] = {
185302,
185303,
205266,
205267,
},
["어둠마귀 사티로스 소환"] = {
185305,
},
["Summon Ashildir's Guard  001 - Quest Beat up Bloodbeard"] = {
185308,
},
["지옥불정령 생성 v2"] = {
185309,
185310,
227657,
},
["진홍색 약병"] = {
1293149,
},
["깊어지는 어둠"] = {
185314,
197551,
197578,
212267,
1271702,
},
["Conversation - Finale Gul'dan Shouts at Player"] = {
185316,
},
["장면: 시루크 처치 후 굴단 - 굴단"] = {
185317,
},
["지옥 사슬"] = {
185322,
186589,
216819,
230875,
232717,
},
["기만적 일격"] = {
185325,
},
["장면: 피난처 안의 오로노크와 동맹 - 이렐"] = {
185332,
},
["생명력 1로 조정 및 죽은 상태"] = {
185333,
},
["고급 비단매듭 재봉술"] = {
186025,
},
["장면: 피난처 안의 오로노크와 동맹 - 드렉타르"] = {
185336,
},
["생명력 50%로 조정 및 죽은 상태"] = {
185341,
},
["하늘 치안대장 스톤브레이드 소환"] = {
185342,
},
["그림자 반격"] = {
185343,
185348,
185349,
},
["최근 증폭됨"] = {
185344,
},
["더그 시험용 - 위상 전환 주문"] = {
185346,
},
["장면: 피난처 안의 오로노크와 동맹 - 주술사들"] = {
185351,
},
["오라 - 조각 모두 모음"] = {
185352,
},
["속박의 마법"] = {
185354,
292111,
292115,
292116,
},
["하늘불꽃호 오르기"] = {
185359,
},
["벌벌 떠는 잿빛아귀 새끼 지역 트리거"] = {
185363,
},
["기사단의 힘"] = {
185368,
224099,
224100,
224101,
224104,
},
["다크문 모험가"] = {
185387,
185391,
},
["벌목기 발구르기"] = {
185389,
185395,
257767,
257768,
},
["칠흑 같은 어둠"] = {
389783,
},
["환영 기록"] = {
185396,
186956,
},
["아이템 - 드루이드 T18 복원 4P 보너스"] = {
185397,
},
["아이템 - 수도사 T18 양조 2P 보너스"] = {
185398,
},
["아이템 - 수도사 T18 양조 4P 보너스"] = {
185399,
},
["숨겨진 바위피 맹독"] = {
185403,
},
["맹렬한 지옥폭풍"] = {
185406,
185407,
},
["두드려 패기"] = {
185409,
270022,
271371,
271484,
275366,
275654,
276164,
392698,
445706,
445741,
455022,
471760,
1321348,
1321350,
},
["모험 보상 - 벌벌 떠는 잿빛아귀 새끼"] = {
185412,
},
["신성한 정신집중 2 레벨"] = {
185414,
190933,
},
["TEST LOL"] = {
185423,
},
["폭발성 분출"] = {
307583,
307587,
453044,
453046,
453057,
455156,
462251,
462253,
462255,
},
["벌벌 떠는 새끼 곰 퀘스트 허용"] = {
185439,
},
["군단 침략자에 대한 위협 수준"] = {
185441,
},
["니트로 전기 충격"] = {
185572,
185573,
},
["조각내기"] = {
185450,
185451,
},
["중간으로 순간이동"] = {
185454,
187744,
},
["절망의 사슬"] = {
185456,
},
["흑마법사 소환 중"] = {
185463,
},
["맞춤 01 순환"] = {
185486,
},
["맞춤 02 순환"] = {
185487,
},
["맞춤 03 순환"] = {
185488,
},
["채광 함정 - 지맥석 광맥"] = {
185496,
},
["레투 소환 A"] = {
185505,
},
["주둔지 생성: 유물"] = {
185506,
192190,
192191,
309389,
309390,
393759,
462901,
},
["NPC 위협 지역 트리거 큼"] = {
185507,
},
["황폐의 일격"] = {
185509,
204235,
246660,
246671,
254578,
254579,
421865,
421867,
},
["어둠의 결속"] = {
409585,
},
["작은 지옥 불꽃"] = {
185511,
},
["중간 지옥 불꽃"] = {
185514,
},
["절망의 사슬 대상 지정 오라 A"] = {
185517,
185526,
185527,
185537,
},
["채광 함정 - 지맥석 융기"] = {
185528,
},
["채광 함정 - 살아있는 지맥석"] = {
185529,
},
["레투 소환 B"] = {
185530,
},
["레투 소환 C"] = {
185531,
},
["퀘스트 취소 - 전쟁용 기계"] = {
185532,
},
["신속한 파열"] = {
185539,
197952,
},
["대신 막기"] = {
185540,
},
["아이템 - 수도사 T18 풍운 2P 보너스"] = {
185542,
},
["아이템 - 수도사 T18 풍운 4P 보너스"] = {
185543,
},
["아이템 - 성기사 T18 신성 2P 보너스"] = {
185545,
},
["절망의 사슬 대상 지정 오라 B"] = {
185546,
185547,
185548,
185549,
},
["절망의 사슬 대상 지정 오라 C"] = {
185550,
185551,
185552,
185553,
},
["핏빛 광기"] = {
185554,
265633,
},
["분쇄의 부리"] = {
185557,
},
["강력 휘둘러치기"] = {
185559,
326997,
},
["안티다스 나이트콜러 상호작용 추적"] = {
185560,
},
["불멸의 구원"] = {
185563,
185577,
187088,
},
["니트로 전기 시동기 주기"] = {
185564,
},
["독 칼"] = {
185565,
},
["대화 A"] = {
185566,
},
["대화 B"] = {
185567,
},
["대화 C"] = {
185568,
},
["대화 D"] = {
185569,
},
["대화 E"] = {
185570,
},
["아이템 - 성기사 T18 신성 4P 보너스"] = {
185571,
},
["아이템 - 성기사 T18 징벌 2P 보너스"] = {
185581,
},
["일시 정지 해제"] = {
185583,
},
["흠씬 두들겨 패기"] = {
185586,
},
["두들겨 맞음"] = {
185588,
},
["관문 파괴 시각효과"] = {
185595,
},
["격렬한 분출"] = {
185598,
185599,
185600,
185608,
219913,
405375,
407775,
408992,
409004,
},
["마비의 화살"] = {
185605,
},
["순간이동: 하늘불꽃호의 잔해"] = {
185613,
},
["나샬의 아귀 얼라이언스 마무리"] = {
185614,
},
["순간이동: 포세이큰 함대 잔해"] = {
185615,
},
["나샬의 아귀 호드 마무리"] = {
185616,
},
["죽음 후 발할라로"] = {
185620,
185622,
},
["호드 강화 효과"] = {
185621,
228742,
},
["얼라이언스 강화 효과"] = {
185623,
228741,
228836,
},
["전사의 죽음 위장"] = {
185627,
},
["말윅의 폭탄"] = {
185628,
186126,
},
["번개받이"] = {
185633,
},
["퍼지는 공허"] = {
314598,
},
["창 밑동"] = {
185641,
},
["끌기"] = {
185642,
185651,
259729,
279678,
312417,
356711,
429733,
429969,
434006,
434010,
443076,
474682,
},
["자유의 날개"] = {
185647,
239737,
239738,
},
["아이템 - 성기사 T18 징벌 4P 보너스"] = {
185648,
},
["공격 덮어쓰기"] = {
185654,
},
["자유의 날개 구동기"] = {
185655,
},
["장면: 플레이어를 구출하는 발키르"] = {
185673,
185674,
},
["아이템 - 성기사 T18 보호 2P 보너스"] = {
185675,
},
["아이템 - 성기사 T18 보호 4P 보너스"] = {
185677,
},
["분노의 쪼기"] = {
185685,
188894,
},
["회로 기능 장애"] = {
185688,
},
["P4 변신"] = {
185690,
190401,
},
["팔에 지옥판암 넣기"] = {
185691,
},
["화려한 다크문 잔치"] = {
185707,
347524,
},
["설탕 범벅 생선 잔치"] = {
185710,
},
["지옥 마력 충전"] = {
185713,
},
["분쇄의 갈퀴발톱"] = {
185715,
186319,
259836,
286313,
311811,
},
["더 강력한 힘!"] = {
185717,
},
["돌진 v2"] = {
185720,
},
["초거대 지옥 폭발"] = {
185725,
},
["임시변통 운송 장치"] = {
185730,
185731,
},
["폭격기 신호"] = {
185740,
185745,
185756,
},
["이벤트 - 굴단에게 가까이"] = {
185744,
},
["지옥 광선 추적"] = {
185747,
},
["스칼드 소환"] = {
185749,
},
["방어 전담 악용 방지 장치 추가"] = {
185753,
185754,
},
["권총 사격"] = {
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
["변위"] = {
185766,
189982,
196262,
},
["채광 함정 - 지옥판암 광맥"] = {
185768,
},
["채광 함정 - 지옥판암 융기"] = {
185769,
},
["채광 함정 - 살아있는 지옥판암"] = {
185770,
},
["린티사 소환"] = {
185772,
},
["라이렐 소환"] = {
185774,
},
["온드리 소환"] = {
185775,
},
["선박 건조 - 조선소 - 구축함"] = {
185781,
189246,
},
["지옥 룬 방벽"] = {
185783,
185784,
241082,
241083,
245939,
245940,
},
["기립 오라 사용"] = {
185787,
},
["야성의 부름"] = {
185789,
185791,
},
["아이템 - 전사 T18 방어 2P 보너스"] = {
185796,
},
["아이템 - 전사 T18 방어 4P 보너스"] = {
185797,
},
["아이템 - 전사 T18 분노 2P 보너스"] = {
185798,
},
["아이템 - 전사 T18 분노 4P 보너스"] = {
185799,
},
["아이템 - 전사 T18 무기 2P 보너스"] = {
185800,
},
["아이템 - 전사 T18 무기 4P 보너스"] = {
185804,
},
["아이템 - 드루이드 T18 야성 2P 보너스"] = {
185805,
},
["위장 단계"] = {
185807,
},
["아이템 - 드루이드 T18 야성 4P 보너스"] = {
185811,
},
["아이템 - 드루이드 T18 수호 2P 보너스"] = {
185813,
},
["아이템 - 드루이드 T18 수호 4P 보너스"] = {
185814,
},
["화려한 잔치 참석자"] = {
185815,
185833,
185834,
185837,
},
["불의 격돌"] = {
227097,
},
["강화된 글레이브 찌르기"] = {
185831,
185847,
},
["선박 건조 - 조선소 - 잠수함"] = {
185844,
189226,
},
["변신: 말퓨리온 순록"] = {
185846,
},
["악몽의 폭탄"] = {
194450,
},
["폭발성 밀쳐내기"] = {
185859,
381991,
387654,
},
["악마 요새 폭발"] = {
185860,
188746,
},
["얼음왕관 입장 점수"] = {
185861,
},
["마나의 갈망"] = {
185862,
},
["왕좌로 순간이동"] = {
185869,
},
["거친 포효"] = {
185870,
},
["아이템 - 주술사 T18 고양 2P 보너스"] = {
185871,
},
["아이템 - 주술사 T18 고양 4P 보너스"] = {
185872,
},
["아이템 - 주술사 T18 복원 2P 보너스"] = {
185873,
},
["아이템 - 주술사 T18 복원 4P 보너스"] = {
185874,
},
["아이템 - 주술사 T18 정기 2P 보너스"] = {
185880,
},
["아이템 - 주술사 T18 정기 4P 보너스"] = {
185881,
},
["아이템 - 흑마법사 T18 고통 2P 보너스"] = {
185882,
},
["아이템 - 흑마법사 T18 고통 4P 보너스"] = {
185883,
},
["아이템 - 흑마법사 T18 악마 2P 보너스"] = {
185884,
},
["고어핀드의 명령"] = {
185898,
},
["비활성화 중"] = {
185904,
201919,
203297,
206722,
240933,
243086,
374872,
407415,
1230535,
1249674,
},
["타버린 세계 상태"] = {
185906,
},
["광기 1"] = {
185908,
},
["광기 2"] = {
185909,
},
["광기 3"] = {
185910,
},
["광기 4"] = {
185911,
},
["주둔지 조선소"] = {
185915,
186007,
},
["비단매듭 팔보호구"] = {
185918,
},
["비단매듭 허리끈"] = {
185919,
},
["비단매듭 견장"] = {
185920,
},
["비단매듭 통바지"] = {
185921,
186020,
},
["비단매듭 두건"] = {
185922,
186023,
},
["비단매듭 장갑"] = {
185923,
186022,
},
["비단매듭 끌신"] = {
185924,
186021,
},
["비단매듭 로브"] = {
185925,
},
["마력 깃든 비단매듭 팔보호구"] = {
185926,
186029,
},
["마력 깃든 비단매듭 허리끈"] = {
186031,
},
["마력 깃든 비단매듭 견장"] = {
186032,
},
["마력 깃든 비단매듭 통바지"] = {
186033,
186611,
},
["마력 깃든 비단매듭 두건"] = {
186034,
},
["마력 깃든 비단매듭 장갑"] = {
186035,
186603,
},
["마력 깃든 비단매듭 끌신"] = {
186036,
},
["마력 깃든 비단매듭 로브"] = {
186037,
186623,
},
["마력 깃든 비단매듭 옷감"] = {
185962,
},
["아이템 - 흑마법사 T18 악마 4P 보너스"] = {
185964,
},
["아이템 - 흑마법사 T18 파괴 2P 보너스"] = {
185965,
},
["아이템 - 흑마법사 T18 파괴 4P 보너스"] = {
185967,
},
["빛의 화살"] = {
185968,
185975,
186345,
232605,
},
["아이템 - 마법사 T18 냉기 2P 보너스"] = {
185969,
},
["제압의 사슬"] = {
185970,
},
["아이템 - 마법사 T18 냉기 4P 보너스"] = {
185971,
},
["티탄 방어 보주 번개"] = {
185974,
},
["악몽 방패"] = {
185981,
},
["피에 굶주린 인내"] = {
449701,
},
["장식 - 성채 회오리"] = {
185983,
},
["울리는 진동"] = {
185985,
185986,
},
["파열의 격돌"] = {
235927,
235956,
238627,
},
["선착장 대화 (호드)"] = {
185994,
},
["축복받은 활"] = {
185998,
},
["검은 떼까마귀 소우두머리 전투 대화 01"] = {
186003,
},
["소화 화면 효과"] = {
186004,
},
["선착장 대화 (얼라이언스)"] = {
186011,
},
["갑작스러운 혼돈"] = {
186013,
},
["비단매듭 재봉술 입문"] = {
186017,
},
["초급 비단매듭 재봉술"] = {
186018,
},
["중급 비단매듭 재봉술"] = {
186019,
186351,
},
["마력 깃든 비단매듭 재봉술 입문"] = {
186028,
186587,
},
["아르가노스 도입부 고함"] = {
186030,
},
["고급 마력 깃든 비단매듭 재봉술"] = {
186038,
},
["식물학자 전투 추적 오라"] = {
186043,
},
["태양 회전 표창"] = {
186044,
186045,
401140,
},
["역병 화살 경고"] = {
186047,
},
["마술과 흡입 지역 트리거"] = {
186050,
},
["발톱 가격"] = {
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
460057,
},
["[UNUSED]Summon Representatives"] = {
186056,
},
["가고일 - 나를 죽여줘"] = {
186058,
},
["무작위 반경 고기"] = {
186066,
},
["무작위 반경 TJ 대형 돌 CO3"] = {
186067,
},
["공허의 마력"] = {
186072,
267255,
267260,
283173,
283174,
283179,
285973,
285980,
285982,
286314,
1233771,
1233813,
1233998,
1234957,
1235498,
1235514,
1236143,
1236147,
1236149,
1238130,
1238150,
1238151,
1239478,
1239495,
1241895,
1241896,
1242124,
1242126,
1253784,
1257097,
1259839,
1259840,
1260263,
1260725,
1261319,
1276169,
1281901,
},
["놀드랏실의 가지"] = {
186087,
},
["역병 폭탄 시각효과"] = {
186119,
186121,
},
["명령: 살상!"] = {
186122,
186125,
274121,
},
["공허 작렬"] = {
186127,
},
["피해 추적 오라"] = {
186133,
},
["명령: 돌진!"] = {
186136,
186137,
186140,
216158,
216245,
216253,
216254,
216276,
},
["폭발 01"] = {
186145,
186147,
},
["폭발 02"] = {
186146,
},
["지옥 손"] = {
186150,
186151,
},
["영혼 제거"] = {
186158,
},
["아이템 - 마법사 T18 비전 4P 보너스"] = {
186165,
},
["아이템 - 마법사 T18 비전 2P 보너스"] = {
186166,
},
["아이템 - 마법사 T18 화염 2P 보너스"] = {
186167,
},
["아이템 - 마법사 T18 화염 4P 보너스"] = {
186168,
},
["아이템 - 도적 T18 암살 2P 보너스"] = {
186182,
},
["AI 브레인 - AI 필요 - 필요 추가 (과부하 지점)"] = {
186184,
},
["엘룬의 사원 시나리오 준비"] = {
186186,
},
["으깨는 이빨"] = {
186189,
195105,
312542,
},
["방해의 비명"] = {
186190,
471643,
1235326,
},
["출혈 베기"] = {
186191,
210013,
1263527,
},
["환영 오라"] = {
186196,
186425,
188521,
188709,
191575,
191576,
},
["문양: 승천"] = {
186199,
186200,
186201,
},
["타락한 왕자의 칼날"] = {
186202,
186389,
190789,
192436,
192437,
197962,
201217,
},
["서리한의 쌍날검 회수"] = {
186203,
186209,
},
["지옥의 마력 주입"] = {
186204,
190145,
230294,
240909,
241181,
1214966,
1290882,
},
["이번엔 어떤 물건이?: 대화"] = {
186210,
},
["보석 든 임프"] = {
186213,
},
["선박 건조 - 조선소 - 항공모함"] = {
186219,
},
["선박 건조 - 조선소 - 수송선"] = {
186220,
},
["선박 건조 - 조선소 - 전함"] = {
186221,
189228,
},
["이글거리는 불"] = {
258785,
260873,
},
["강철절단기"] = {
186246,
},
["벼리기"] = {
186253,
186264,
186267,
453115,
1234209,
},
["이벤트: 에펙시스 징표"] = {
186255,
},
["거북의 상"] = {
186265,
210761,
437461,
},
["지옥 천공 광선"] = {
186266,
},
["구출 중"] = {
186268,
264816,
265906,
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
286382,
310591,
311331,
327057,
330987,
334646,
337763,
354450,
355997,
358089,
358094,
359909,
363254,
367877,
371595,
374756,
374777,
383502,
387512,
389563,
400634,
},
["허수아비 광역"] = {
186275,
192420,
222994,
},
["속사 대공포"] = {
186276,
},
["아이템 - 도적 T18 암살 4P 보너스"] = {
186277,
},
["아이템 - 도적 T18 잠행 2P 보너스"] = {
186278,
},
["아이템 - 도적 T18 잠행 4P 보너스"] = {
186279,
},
["아이템 - 도적 T18 전투 2P 보너스"] = {
186285,
},
["식물학자 다크그로브 소환"] = {
186287,
},
["아이템 - 도적 T18 전투 4P 보너스"] = {
186288,
},
["독수리의 상"] = {
186289,
},
["골칫덩이 재봉사: 대화"] = {
186291,
},
["골칫덩이 재봉사: 대화 완료"] = {
186297,
},
["아이템 - 사제 T18 신성 2P 보너스"] = {
186298,
},
["깃털 질풍"] = {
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
["작업 중인 티파니 까르티엘 지켜보기"] = {
186311,
},
["구원의 에펙시스 징표"] = {
186312,
189899,
},
["지옥불 시전"] = {
186315,
186317,
},
["숲감시자"] = {
186320,
},
["자연의 손길"] = {
186324,
186329,
186330,
186331,
},
["식물학자 다크그로브 소멸 효과"] = {
186328,
},
["공허의 쇄도"] = {
410710,
450080,
465439,
465440,
1221889,
},
["명예로운 용사"] = {
186334,
},
["린드라스 소환"] = {
186335,
186359,
186392,
186405,
},
["일반 - 플레이어 즉사"] = {
186336,
},
["아쉬란 광산 이벤트 반납 주문"] = {
186340,
},
["이벤트 - 고어핀드와 전투 시작"] = {
186341,
189903,
},
["녹슨 커틀라스"] = {
186343,
},
["해일 강타"] = {
286994,
464761,
471181,
},
["닻의 사슬"] = {
186346,
},
["굴단의 분노"] = {
186362,
186374,
253014,
257926,
},
["혼돈의 고서 시각 효과"] = {
186349,
},
["반납 지역 트리거 생성"] = {
186353,
},
["아쉬란 광산 이벤트 반납 NPC 시전"] = {
186354,
},
["하늘불꽃호 폭발"] = {
186355,
},
["지옥 손아귀"] = {
186357,
},
["폭발 03"] = {
186361,
},
["휩쓰는 검"] = {
186365,
},
["변신의 징표"] = {
186372,
},
["AI 브레인 - AI 광고 - 광고 추가 (과부하 지점)"] = {
186373,
},
["AI 브레인 - AI 광고 - 광고 제거 (과부하 지점)"] = {
186375,
},
["아이템 - 사제 T18 신성 4P 보너스"] = {
186378,
},
["소환사 전투 눈금 채우기"] = {
186379,
},
["균형의 회복"] = {
186385,
},
["방출 사격"] = {
186387,
205439,
224729,
238559,
256707,
},
["비단매듭 가방"] = {
186390,
186391,
},
["그하니르의 꽃"] = {
186393,
},
["끈기"] = {
186396,
252749,
300573,
300575,
300576,
300577,
308443,
312927,
312928,
395134,
1251406,
1251407,
},
["장식 - 바닥에 앉기 (파괴 가능)"] = {
186399,
},
["에펙시스의 징후"] = {
186400,
},
["척후병의 징후"] = {
186401,
},
["생명의 씨앗"] = {
186402,
426389,
426394,
426399,
},
["전투의 징후"] = {
186403,
},
["사절의 징후"] = {
186404,
225788,
415451,
},
["애완동물의 징후"] = {
186406,
},
["절단의 일격"] = {
186409,
},
["구속하는 이빨"] = {
186410,
186647,
},
["차원문 유지"] = {
186411,
1234257,
1241593,
},
["전사 죽음 위장 처치 점수"] = {
186412,
},
["장식 - 먹기 감정표현 (파괴 가능)"] = {
186413,
},
["이름 없는 왕의 부름"] = {
186417,
186418,
186419,
186420,
186421,
},
["[UNUSED]Fake Warrior Death"] = {
186422,
},
["군단 명령: 살상!"] = {
186423,
},
["은빛십자군 종자 소환"] = {
186424,
},
["혼돈의 강인함"] = {
186427,
},
["방패 중첩 제거"] = {
186428,
},
["도약 표시기"] = {
186430,
186431,
186432,
186434,
186435,
186436,
},
["장식 - 일하기 감정표현 (파괴 가능)"] = {
186438,
},
["지휘함"] = {
186442,
},
["공중 기동"] = {
186443,
},
["제이나 수정 도움말 대화"] = {
186447,
},
["콜다나의 글레이브 시각 효과"] = {
186451,
},
["기력 회복량"] = {
186452,
256579,
256586,
257247,
257536,
258681,
306224,
310965,
314966,
},
["충전 시각효과"] = {
186465,
},
["하늘불꽃호 대포 포화 오른쪽"] = {
186473,
},
["Summoned Creature - God-King Intro"] = {
186475,
},
["강철의 질풍"] = {
186476,
277039,
455896,
},
["아이템 - 사제 T18 수양 2P 보너스"] = {
186477,
},
["지옥실명"] = {
186481,
},
["영구 죽은 척하기 (50미터 광역, 기절, 추적 불가, PC 면역, NPC 면역)"] = {
186482,
},
["하늘불꽃호 대포 포화 불발 왼쪽"] = {
186483,
},
["장식 - 지옥 불꽃"] = {
186484,
209797,
},
["퀘스트 진행도 확인"] = {
186487,
},
["아이템 - 사제 T18 수양 4P 보너스"] = {
186492,
},
["하늘불꽃호 대포 포화 왼쪽"] = {
186502,
},
["하늘불꽃호 대포 포화 불발 오른쪽"] = {
186503,
},
["화물 폭발"] = {
186513,
203706,
241984,
1266250,
},
["어깨 태클"] = {
186516,
217030,
294337,
294339,
},
["쇠뇌 발사"] = {
186519,
186520,
197012,
197025,
225910,
225913,
225955,
401379,
1227901,
1266332,
},
["석화 토템"] = {
186522,
226371,
},
["드레나이 군중 그리기"] = {
186525,
},
["나샬의 아귀 얼라이언스 도입"] = {
186528,
},
["빙해 파도"] = {
186531,
},
["지옥 보주"] = {
189951,
208275,
209344,
235994,
245266,
251731,
251732,
},
["석화의 구름"] = {
470556,
},
["Area Trigger Scale Test - MRN"] = {
186535,
},
["엉겅퀴잎 요마 용 탑승"] = {
186548,
},
["요트나르 소환 - 아그라마르의 석실 - 요트나르 석실 입장"] = {
186550,
},
["실바나스 소환 유지"] = {
186552,
},
["보호의 안개"] = {
382777,
412972,
},
["실바나스 소환 취소"] = {
186557,
},
["공포의 주입"] = {
186558,
},
["베틀 점수"] = {
186564,
},
["브리쿨 영혼"] = {
186568,
},
["영구 죽은 척하기 (불탐, 지옥)"] = {
186571,
239512,
241337,
},
["기절 (무릎 꿇고 있는 중)"] = {
186573,
},
["생존자 풀어주기"] = {
186585,
},
["여왕의 은총을 받은 베틀: 대화 완료"] = {
186586,
},
["마법 깃든 모래 던지기"] = {
186592,
},
["열상"] = {
186594,
205437,
270539,
459560,
1327340,
},
["장식 - 악마에게 지옥 사슬"] = {
186595,
},
["절벽 아래쪽 대화"] = {
186598,
224945,
},
["부패의 폭발"] = {
186599,
186600,
186601,
186602,
},
["쪼개지는 바위"] = {
186608,
215350,
},
["아쉬란 장악 주간"] = {
186626,
186829,
190538,
190539,
},
["수호 바위 열기"] = {
186628,
},
["소환사 소진 시각효과"] = {
186632,
},
["그르아옳옳옳..."] = {
186637,
},
["크고 날카롭고 끔찍한 이빨"] = {
186639,
277077,
},
["순간점화 불폭탄"] = {
186652,
},
["신화 초시계 추가"] = {
186659,
},
["파멸의 역병 감염"] = {
186665,
},
["타오르는 불폭탄"] = {
186667,
},
["운반"] = {
186669,
186677,
186678,
360356,
368497,
369324,
1303023,
1303507,
},
["지옥영혼 요새로 날아가기"] = {
186671,
186709,
227214,
227218,
},
["내려놓기"] = {
186672,
285498,
285683,
285711,
290293,
356358,
426814,
436096,
1214626,
},
["시험용 순간이동"] = {
186673,
},
["반응성 불폭탄"] = {
186676,
},
["반응성 도약"] = {
186680,
},
["반응성 파괴"] = {
186681,
},
["전투검"] = {
186685,
195304,
225197,
},
["벌레곰 먹는 새"] = {
186690,
},
["잔인한 강타"] = {
186692,
248353,
},
["타나안 파상 공격 이벤트: 장면 1 소환"] = {
186698,
},
["역병 장치"] = {
186725,
},
["상처 노출"] = {
186730,
197381,
253077,
},
["재봉 인터페이스 강제로 열기"] = {
186732,
},
["수제 비단매듭 로브"] = {
186738,
},
["파멸의 인도자의 심판"] = {
186742,
186743,
186753,
186759,
},
["불타는 역병 보관함"] = {
186746,
186747,
186748,
},
["정령의 강화"] = {
186756,
},
["클라이언트 편 장면 재생: 악마사냥꾼 야영지 폭발"] = {
186760,
},
["룬실로 꿰맨 비단매듭 로브"] = {
186763,
},
["룬실로 꿰맨 비단매듭 팔보호구"] = {
186764,
},
["아쉬란 장악 반복"] = {
186765,
186830,
190540,
190541,
},
["홀로웨이 이벤트 추적 오라"] = {
186769,
},
["악마사냥꾼 야영지 폭발(이벤트)"] = {
186771,
},
["악마의 영향"] = {
186772,
186774,
186891,
187696,
187783,
192174,
},
["천상의 폭풍우"] = {
186773,
186775,
},
["피에 굶주린 영혼 장식"] = {
186776,
},
["오크 군중 생성"] = {
186782,
},
["대영주의 환영"] = {
186788,
186800,
186802,
},
["아쉬란 처치 퀘스트"] = {
186789,
186806,
190536,
190537,
},
["기본 비단매듭 로브"] = {
186799,
},
["자수 장식 비단매듭 로브"] = {
186801,
},
["수제 비단매듭 가방"] = {
186803,
},
["드레노어의 축복"] = {
186809,
},
["V.O. 오라 제어기"] = {
186812,
},
["2연타"] = {
324779,
324781,
351972,
351975,
},
["대상 여과 오라"] = {
186817,
},
["영혼 수집"] = {
186819,
186910,
186913,
195242,
305306,
305311,
305312,
},
["장식 - 지옥 방벽"] = {
186831,
},
["화염구체"] = {
186841,
187164,
187883,
187884,
187885,
187886,
},
["서리한 모형 소환"] = {
186886,
},
["서리한 전환"] = {
186888,
},
["서리한 오라"] = {
186892,
},
["브레이든스브룩 도착 대화"] = {
186894,
},
["강력한 물보라"] = {
186897,
},
["대기실로 순간이동"] = {
186903,
},
["리치 왕의 목소리"] = {
186904,
},
["활강줄 소환"] = {
186906,
187364,
},
["쉬지 않는 가속"] = {
186907,
},
["타락한 영혼 마력 주기적"] = {
186908,
},
["영혼의 아귀로 순간이동"] = {
186909,
},
["만노로스에게 순간이동"] = {
186911,
},
["어둠의 문으로 순간이동"] = {
186912,
},
["활강줄"] = {
186915,
191711,
363650,
377862,
},
["1% 점수"] = {
186916,
},
["피조물에게 순간이동"] = {
186922,
},
["Cosmetic - Void Beam"] = {
186924,
468961,
},
["심판의 시간"] = {
186927,
},
["빛의 은혜"] = {
186930,
216327,
250290,
319160,
441442,
},
["Test Invisibility"] = {
186933,
},
["빛의 포용"] = {
186934,
},
["국왕 알현"] = {
186935,
200023,
},
["파멸의 인도자의 자유"] = {
186938,
186939,
186940,
},
["파멸의 칼날의 보호"] = {
186944,
},
["냉기 죽음의 기사 - 달라란 오라"] = {
186946,
},
["선착장 완성 처치 점수"] = {
186948,
191501,
},
["선착장이 완성되었는지 확인"] = {
186949,
191500,
},
["황천 죽음의 차원"] = {
186954,
190798,
190799,
190802,
},
["아쉴디르의 은총"] = {
186962,
187785,
},
["꿈 형상"] = {
186963,
189483,
},
["지원자의 활력"] = {
186964,
},
["지원자의 지혜"] = {
186965,
},
["P2 변신"] = {
186966,
},
["지원자의 힘"] = {
186972,
},
["아이템 - 사제 T18 암흑 2P 보너스"] = {
186980,
},
["아이템 - 사제 T18 암흑 4P 보너스"] = {
186981,
},
["교감하는 중"] = {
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
357016,
456579,
1258333,
1289336,
},
["지옥칼날 부채"] = {
186988,
186990,
186991,
186992,
},
["독 화살 죽음"] = {
186989,
},
["제외"] = {
186995,
242656,
},
["엉겅퀴잎 요마 용 포획"] = {
186996,
},
["엉겅퀴잎 포획 소환"] = {
186997,
},
["나샬의 아귀 호드 대기열 등록"] = {
186998,
228560,
},
["대상 바라보기"] = {
187007,
433280,
},
["크롤리 소환 유지"] = {
187009,
},
["크롤리 소환 취소"] = {
187010,
},
["지옥 차원문 활성화됨"] = {
187012,
},
["공허 차원문 활성화됨"] = {
187013,
},
["뼈 폭발"] = {
187021,
},
["차원문 집중"] = {
299303,
},
["공허의 무게"] = {
187049,
},
["군단의 징표"] = {
187051,
359082,
},
["호박색 염료"] = {
187056,
},
["염료 시각 효과"] = {
187057,
187063,
},
["비단매듭 두건 안감"] = {
187058,
},
["비단매듭 두건 겉감"] = {
187059,
},
["수제 비단매듭 두건"] = {
187060,
},
["유황에 물든 녹색 염료"] = {
187062,
},
["비단매듭 팔보호구 안감"] = {
187064,
},
["비단매듭 팔보호구 겉감"] = {
187065,
},
["명인 비단매듭 팔보호구"] = {
187066,
},
["부스러기 획득"] = {
187067,
},
["신화 부하 마나 주기적"] = {
187070,
},
["아이템 - LFR T18 천 공격 2P 보너스"] = {
187075,
},
["뒤틀린 마음"] = {
187076,
307785,
},
["아이템 - LFR T18 천 공격 4P 보너스"] = {
187079,
},
["순간이동: 아즈스나"] = {
187087,
},
["정화의 오라"] = {
187089,
},
["그림자의 잔류물"] = {
187100,
},
["황천 집중 파괴됨"] = {
187102,
},
["플레이어 통한 요새 처치 점수"] = {
187104,
},
["공격 기지 추적 퀘스트 정리"] = {
187109,
},
["집중된 화염"] = {
187110,
},
["지옥불 멸망의 인도자 생성"] = {
187111,
},
["악몽 물의 정령 소환"] = {
187116,
},
["정화의 가마솥"] = {
187118,
},
["천둥 토템으로 순간이동"] = {
187119,
207954,
207955,
},
["천둥 토템 아래로 순간이동"] = {
187120,
},
["원시 마력"] = {
187122,
1223491,
},
["죽은 늪지대 정화"] = {
187125,
},
["방벽 세우기"] = {
187128,
},
["아이템 - LFR T18 천 치유 2P 보너스"] = {
187132,
},
["아이템 - LFR T18 가죽 주문 2P 보너스"] = {
187133,
},
["아이템 - LFR T18 가죽 치유 2P 보너스"] = {
187134,
},
["아이템 - LFR T18 가죽 근접 공격 2P 보너스"] = {
187135,
},
["아이템 - LFR T18 가죽 방어 2P 보너스"] = {
187136,
},
["아이템 - LFR T18 사슬 민첩성 2P 보너스"] = {
187137,
},
["아이템 - LFR T18 사슬 주문 2P 보너스"] = {
187138,
},
["아이템 - LFR T18 사슬 치유 2P 보너스"] = {
187139,
},
["아이템 - LFR T18 판금 치유 2P 보너스"] = {
187140,
},
["아이템 - LFR T18 판금 근접 공격 2P 보너스"] = {
187141,
},
["아이템 - LFR T18 판금 방어 2P 보너스"] = {
187142,
},
["아이템 - LFR T18 판금 방어 4P 보너스"] = {
187143,
},
["지옥 보루"] = {
187145,
254356,
},
["지옥 바람"] = {
187147,
215125,
215142,
},
["유물 직업 제단 순간이동 저장 오라 I"] = {
187149,
},
["지옥불 보석"] = {
187174,
},
["아이템 - LFR T18 판금 근접 공격 4P 보너스"] = {
187151,
},
["시장과 페넬로피 대화"] = {
187152,
},
["아이템 - LFR T18 판금 치유 4P 보너스"] = {
187155,
},
["아이템 - LFR T18 사슬 치유 4P 보너스"] = {
187158,
},
["핏빛 명예"] = {
187175,
187177,
},
["핏빛 명예: 심장 박동 신호"] = {
187176,
},
["핏빛 명예: 실현"] = {
187178,
},
["피투성이 악마"] = {
187179,
},
["아르거스의 빛 / 밝아오는 새벽"] = {
187184,
},
["아르거스의 빛"] = {
187185,
187186,
},
["아르거스의 빛: 소실"] = {
187187,
},
["죽은 늪지대 안개"] = {
187189,
},
["희생의 손길"] = {
187190,
},
["잔혹한 베기"] = {
187191,
202028,
283720,
292625,
},
["강제 시전 - 분수 정화"] = {
187193,
},
["마비의 베기"] = {
187194,
194584,
212755,
277479,
381519,
455865,
},
["지옥의 역류"] = {
187196,
},
["밝아오는 새벽"] = {
187198,
187199,
},
["밝아오는 새벽: 동이 틈"] = {
187200,
},
["시각효과 소환 - 분수 정화"] = {
187201,
},
["독실한 보호"] = {
187202,
187215,
},
["압도적인 혼돈"] = {
187204,
187209,
},
["독실한 보호: 심장 박동 신호"] = {
187211,
},
["독실한 보호: 서약에 묶임"] = {
187214,
},
["나타노스 비행 경로 소환 1 레벨"] = {
187217,
},
["정의로운 분노"] = {
207956,
207963,
207964,
336578,
},
["서리한 최종 오라"] = {
187222,
},
["고래상어 갉아먹기"] = {
187224,
297429,
},
["보라색 모드"] = {
187225,
},
["투명 플레이어 탈것 소환"] = {
187227,
187280,
},
["창에 죽음"] = {
187234,
300998,
301170,
304956,
},
["자철석"] = {
187236,
187992,
},
["Larry Test Swarm"] = {
187245,
},
["대마법사의 인내력"] = {
187247,
},
["황천 폭풍"] = {
187250,
187254,
188537,
188551,
188558,
188561,
189893,
260325,
260326,
},
["자수정의 자각"] = {
187251,
},
["폭발하는 막대"] = {
187258,
},
["에이그윈의 명령"] = {
187264,
},
["빛이 내리니"] = {
187267,
},
["지옥피 분수 - 충격"] = {
187270,
},
["에테리얼의 민감함"] = {
187276,
},
["테리시아 소환"] = {
187279,
},
["에이그윈의 분노"] = {
187287,
},
["3의 법칙"] = {
187292,
215463,
264354,
264774,
},
["오킨 소환"] = {
187296,
},
["제일 리버메인이 가까이에 있음"] = {
187298,
},
["한 번에 모든 곳에"] = {
187301,
},
["쏟아지는 포격"] = {
187304,
},
["불안정한 통"] = {
187308,
196827,
1232751,
},
["우지직거리는 에너지"] = {
187310,
321752,
1221071,
},
["비전 정화"] = {
187313,
},
["에이그윈의 격노"] = {
187321,
},
["천둥 토템으로 - 결의"] = {
187324,
211009,
},
["빛의 매듭"] = {
187326,
},
["소환 - 아쉴디르 - 퀘스트 패배 문지기"] = {
187345,
},
["강화된 글레이브 연계 공격"] = {
187347,
},
["파멸의 인도자의 힘"] = {
187348,
192717,
192719,
192721,
},
["엉겅퀴잎 간식 걷어차기"] = {
187351,
},
["대포 신호"] = {
187353,
187354,
187357,
},
["신비한 환영"] = {
187358,
},
["소환 - 폭풍 용 - 문지기 깨우기"] = {
187360,
},
["대포 모형 불"] = {
187361,
187415,
187472,
},
["장식 - 지옥 방벽 폭발"] = {
187362,
},
["시각 효과 - 폭풍 용 숨결"] = {
187363,
},
["왼쪽 대포 소환"] = {
187366,
187416,
187473,
},
["오른쪽 대포 소환"] = {
187367,
187417,
187474,
},
["중앙 대포 소환"] = {
187368,
187418,
187475,
},
["Door Opener Test"] = {
187369,
},
["처치 점수: 족장 라사 스카이혼"] = {
187371,
},
["처치 점수: 족장 레이지불 블러드토템"] = {
187373,
},
["처치 점수: 족장 몰란 리버메인"] = {
187374,
},
["침공의 시작: 퀘스트 수락"] = {
187379,
},
["침공의 시작: 격노전사 소환"] = {
187382,
},
["혼돈의 포격"] = {
187385,
187412,
387984,
387986,
},
["피바람 소환"] = {
187387,
188296,
},
["구조물 공격"] = {
187389,
},
["지옥절단기 생성 차원문"] = {
187392,
},
["영혼 마력"] = {
362404,
},
["브레이든스브룩 - 죽은 매 대화"] = {
187401,
},
["6.2 - 타나안 침공 - 함선 장면 - A - 떠나는 장면 재생"] = {
187403,
},
["시각 효과"] = {
187404,
},
["다르그룰 소환"] = {
187405,
},
["얼음왕관의 부름"] = {
187409,
},
["가공할 도약"] = {
187411,
187414,
},
["타나안 침공 시작 2"] = {
187413,
},
["절단기 충격"] = {
187420,
187421,
},
["유령 박멸총"] = {
187422,
},
["그리핀 녹이기"] = {
187423,
187424,
},
["흐뤼츠할의 뿔피리"] = {
187429,
},
["아이템 - LFR T18 천 치유 4P 보너스"] = {
187430,
},
["엉겅퀴잎 급류"] = {
187432,
},
["아이템 - LFR T18 가죽 주문 4P 보너스"] = {
187435,
},
["악몽의 폭탄 투척 오라"] = {
187437,
},
["니안드라 소환 역순 시전"] = {
187438,
},
["에이그윈의 환영"] = {
187443,
},
["유물력 홈"] = {
187446,
187447,
191787,
191790,
},
["에이그윈의 메아리"] = {
187452,
},
["드라고 블랙스톤 소환"] = {
187467,
},
["장면 소환"] = {
187468,
189997,
207598,
207657,
437149,
},
["집행자 차원문"] = {
187478,
},
["6.2 - 타나안 침공 - 함성 장면 - H - 장면 재생"] = {
187479,
},
["영혼의 문"] = {
187480,
241646,
},
["영혼 상실"] = {
187481,
},
["약진"] = {
187485,
202244,
202246,
202249,
223332,
226209,
226210,
226211,
226212,
1293122,
},
["해골 파쇄"] = {
187486,
377780,
},
["버섯 차기"] = {
187487,
},
["기수와 탈것이 서로 생명력 공유"] = {
187533,
},
["기계 다람쥐 변신"] = {
187542,
},
["폭발물 설치 중"] = {
261765,
},
["다음 대상"] = {
187549,
187739,
188013,
188014,
},
["검은 구멍 광선 시각 효과"] = {
187557,
},
["안정성 복구"] = {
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
["견본 채취 오라"] = {
187597,
187662,
},
["아이템 - LFR T18 가죽 치유 4P 보너스"] = {
187604,
},
["말루스"] = {
187806,
},
["상투스"] = {
187808,
},
["에테랄루스"] = {
187807,
},
["토템 게임 중"] = {
187627,
},
["토템 영향력"] = {
187628,
},
["지옥불 아귀"] = {
425492,
},
["무결점 치명타 및 극대화 탈라다이트"] = {
187634,
},
["무결점 가속 탈라다이트"] = {
187635,
187637,
187756,
},
["무결점 특화 탈라다이트"] = {
187636,
},
["무결점 유연성 탈라다이트"] = {
187639,
},
["무결점 체력 탈라다이트"] = {
187640,
},
["피를 부르는 습격"] = {
187645,
187647,
},
["지옥 치유"] = {
187649,
},
["에펙시스 수정 점수"] = {
187666,
},
["화염의 집중"] = {
187673,
},
["에이그윈의 승천"] = {
187680,
210847,
},
["보석연마기 소환"] = {
187679,
},
["지옥불길 상자"] = {
187683,
187692,
187721,
},
["실바나스 대화 01"] = {
187684,
},
["아이템 - LFR T18 사슬 민첩성 4P 보너스"] = {
187688,
},
["룬 삭제"] = {
187693,
},
["뒤틀린 반영"] = {
187703,
187709,
},
["재갈"] = {
187707,
282220,
},
["NLC 전투 속도 시험용"] = {
187712,
},
["하피의 저주"] = {
187713,
},
["파편덩어리"] = {
187714,
187716,
187793,
},
["DH_Template_WeaponAndGlobal"] = {
187723,
},
["매혹"] = {
187726,
281875,
1242467,
1242485,
},
["발키라 소환"] = {
187735,
},
["실바나스 대화 02"] = {
187736,
},
["에이르의 구속"] = {
187740,
},
["지옥불 장식"] = {
187743,
},
["어둠의 발키르 소환"] = {
187746,
187747,
},
["각성의 화로"] = {
187759,
187761,
},
["이벤트 시각 효과"] = {
187752,
},
["이벤트 추적자 커짐"] = {
187758,
},
["밀려남"] = {
187762,
262664,
262726,
},
["암흑 집중 2"] = {
187764,
},
["양초 떨어뜨리기"] = {
187765,
},
["악몽의 환각"] = {
218533,
218534,
},
["브리쿨 유령 소환"] = {
187771,
},
["나는 천둥군주 창이다"] = {
187772,
},
["마음만은 사냥꾼: 퀘스트 완료"] = {
187774,
},
["고통의 투사체"] = {
187775,
352632,
353045,
},
["재각성"] = {
187777,
},
["아이템 - LFR T18 사슬 주문 4P 보너스"] = {
187778,
},
["_JKL Guardian Death Bug"] = {
187779,
},
["지원자의 자각"] = {
187780,
},
["창 탈것 소환"] = {
187781,
},
["Cancel Aura - Area Trigger Cosmetics"] = {
187784,
},
["쿠레나이에게 중립"] = {
187786,
},
["감옥 광선"] = {
187790,
187796,
1248332,
},
["이벤트 - 아뮬렛 전투 시작"] = {
187795,
},
["이벤트 - 아뮬렛 전투 종료"] = {
187799,
},
["방어 시나리오로 이동"] = {
187803,
},
["선택받은 자 시각효과"] = {
187804,
225330,
},
["분노의 돌진"] = {
187814,
187815,
202224,
202225,
227510,
272646,
364133,
364180,
364183,
364187,
392233,
392235,
392236,
392597,
418637,
418639,
418640,
418642,
419877,
419879,
425031,
455846,
455848,
455851,
455853,
1242453,
1242543,
},
["구불거리는 사슬"] = {
187817,
},
["조여진 사슬"] = {
187818,
},
["달샘 항아리 파괴"] = {
187820,
},
["장면: 무덤의 악마 정찰병"] = {
187823,
},
["휴전"] = {
187825,
},
["아쉴디르의 축복"] = {
187826,
},
["아쉴디르 소환"] = {
187829,
187830,
187831,
187832,
187858,
192298,
192470,
},
["나타노스 비행 경로 소환 2 레벨"] = {
187838,
},
["공중 부양 소환"] = {
187860,
192666,
192667,
228702,
},
["이어진 운명 - 오라 제거"] = {
187861,
},
["아이템 - LFR T18 가죽 방어 4P 보너스"] = {
187862,
},
["아이템 - LFR T18 가죽 근접 공격 4P 보너스"] = {
187863,
},
["아이템 - 죽음의 기사 T18 부정 2P 보너스"] = {
187865,
},
["아이템 - 죽음의 기사 T18 부정 4P 보너스"] = {
187866,
},
["나타노스 비행 경로 소환 3 레벨"] = {
187867,
},
["아이템 - 죽음의 기사 T18 냉기 2P 보너스"] = {
187868,
},
["비행 경로 장식"] = {
187869,
},
["아이템 - 죽음의 기사 T18 냉기 4P 보너스"] = {
187870,
},
["아이템 - 죽음의 기사 T18 혈기 2P 보너스"] = {
187872,
},
["아이템 - 죽음의 기사 T18 혈기 4P 보너스"] = {
187873,
},
["낙뢰"] = {
193730,
},
["아이템 - 드루이드 T18 조화 2P 보너스"] = {
187875,
},
["아이템 - 드루이드 T18 조화 4P 보너스"] = {
187877,
},
["공허의 주시"] = {
310390,
310393,
310396,
310404,
},
["암흑 광선 2"] = {
187882,
},
["번쩍이는 막대"] = {
188095,
432989,
},
["절멸의 기민함"] = {
187893,
},
["얼어붙은 흔적"] = {
187894,
},
["대재앙의 붕괴"] = {
337336,
},
["금고 위상"] = {
187962,
},
["오염시키기"] = {
187964,
},
["소환 해제 시각 효과"] = {
187968,
201956,
},
["광기 어린 거수"] = {
187970,
187981,
},
["Kill Credit: Spiritwalker Ebonhorn"] = {
187971,
},
["번쩍이는 막대 점수"] = {
187974,
},
["테스트"] = {
187976,
220836,
226756,
236758,
277254,
400000,
413223,
416075,
416106,
},
["제련 준비 점수"] = {
187977,
},
["조각 탐색 - 소탕 포기"] = {
187978,
},
["번쩍이는 막대 크기"] = {
187980,
},
["충전된 자철석"] = {
280634,
404669,
},
["파괴자 차원문"] = {
187993,
},
["양초 파괴"] = {
188001,
},
["무자비한 외침"] = {
188004,
188012,
},
["악몽의 양초 오라"] = {
188005,
},
["비전 튕김"] = {
188006,
1223800,
},
["나타노스 비행 경로 소환 4 레벨"] = {
188007,
},
["순수한 마법의 약물"] = {
188151,
188152,
188153,
188155,
188178,
188227,
188854,
188856,
},
["산사태 비약"] = {
188416,
},
["얼음왕관 - 모그레인 신호"] = {
188022,
},
["장식 - 악마 수레"] = {
188025,
},
["불지옥 연금술사 돌"] = {
237235,
},
["치명적인 은총의 물약"] = {
208646,
208653,
},
["옛 전쟁의 물약"] = {
233150,
},
["장식 의상 - 하비"] = {
188032,
},
["영혼 가마솥"] = {
188115,
},
["탈다스 소환"] = {
188037,
189977,
},
["미명 축복"] = {
188042,
188051,
},
["달빛물에 젖음"] = {
188044,
},
["용 처치"] = {
188047,
},
["악마 심문: 주 오라"] = {
188049,
},
["쐐기 소환 장면"] = {
188050,
},
["시험 시작 이벤트 보내기"] = {
188052,
},
["일반 퀘스트 지역 특수 23 투명화"] = {
188055,
},
["덮기"] = {
188058,
266213,
},
["이글거리는 채찍"] = {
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
["혼돈의 폭풍 허용"] = {
188062,
},
["달빛물에 흠뻑 젖음"] = {
188066,
},
["장비 획득"] = {
188067,
188068,
188074,
},
["파괴의 구슬 시각 효과"] = {
188069,
},
["왼쪽 상어"] = {
188094,
188096,
},
["지옥 엮기"] = {
188087,
},
["요정용의 축복"] = {
188086,
},
["강화된 지옥 일격"] = {
188092,
418464,
},
["방패 도약"] = {
188098,
},
["복합 치명상"] = {
188099,
287672,
},
["생성 - 자연 폭발"] = {
188102,
},
["장식 - 고룡혓바닥 가방 시각 효과"] = {
188107,
},
["부정의 가열로"] = {
188108,
},
["차원 이상 현상"] = {
419751,
419993,
419994,
419999,
420192,
},
["레이븐크레스트 묘지"] = {
188110,
},
["악마 우두머리 생성 외침 이벤트 보내기"] = {
188111,
},
["악마 심문: 결과 1"] = {
188118,
},
["악마 심문: 결과 2"] = {
188119,
},
["악마 심문: 결과 3"] = {
188120,
},
["종료 장면"] = {
188121,
239198,
239200,
239497,
239498,
240181,
},
["악마 심문: 결과 4"] = {
188122,
},
["함선 건조"] = {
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
},
["타락자의 불길"] = {
188154,
188161,
},
["이글거리는 채찍 방어"] = {
188157,
},
["노새 발차기"] = {
188165,
},
["갑작스러운 불씨"] = {
188168,
},
["칼날 파편"] = {
188207,
197920,
},
["개인용 집중조명"] = {
188175,
},
["피를 흘리는 공포의 군주와 상호작용"] = {
188174,
},
["폭풍 막대"] = {
188179,
},
["실바나스 대화 03"] = {
188184,
},
["폭풍 제어기 감소"] = {
188186,
},
["폭풍 위력 감소"] = {
188187,
},
["폭풍 위력 증가"] = {
188188,
},
["아이템 - 사냥꾼 T18 사격 2P 보너스"] = {
188190,
},
["아이템 - 사냥꾼 T18 사격 4P 보너스"] = {
188191,
},
["단서 3: 처치 점수"] = {
188195,
},
["충돌 지역 트리거"] = {
188197,
200116,
200126,
},
["아이템 - 사냥꾼 T18 생존 2P 보너스"] = {
188198,
},
["아이템 - 사냥꾼 T18 생존 4P 보너스"] = {
188199,
},
["아이템 - 사냥꾼 T18 야수 2P 보너스"] = {
188200,
},
["아이템 - 사냥꾼 T18 야수 4P 보너스"] = {
188201,
},
["보안 장치 점수"] = {
188203,
},
["채취한 골수"] = {
188209,
},
["거센 폭풍우"] = {
198361,
371331,
371332,
376323,
383106,
395962,
405290,
},
["폭풍 충격"] = {
1278253,
},
["제이나 프라우드무어"] = {
283992,
},
["골수 던지기"] = {
188218,
188219,
},
["폭발물 상자 투척"] = {
188221,
},
["_JKL Mushroom Test"] = {
188222,
},
["지옥 잔류물"] = {
221676,
},
["진실의 검"] = {
188233,
188377,
},
["부드러운 집중조명"] = {
188234,
},
["지옥 광선 집중"] = {
188237,
},
["킬제덴의 쌍날검 시나리오 실행"] = {
188242,
},
["디아블로 환호"] = {
188243,
},
["추종자: 고뇌의 알트루이스"] = {
188249,
},
["강한 가열로"] = {
192039,
},
["지옥랑가리 아나아라에게 사용해 재은신하지 않도록 함"] = {
188274,
},
["여사제 치유"] = {
188285,
1307233,
},
["강화 불폭탄"] = {
188294,
},
["죽은 늪지대 물줄기"] = {
188295,
},
["썩은나무 광선"] = {
188354,
},
["스텔라고사 탈것 소환"] = {
188357,
},
["지옥 소작 대상"] = {
188359,
},
["어둠 오라"] = {
188360,
351470,
},
["제품 생성 - 조선소 - 수송선 - 양 진영 - 튜토리얼"] = {
188361,
},
["치우기"] = {
188362,
376113,
391353,
431283,
},
["쉬이이잇..."] = {
188363,
},
["잿가루 함정"] = {
188364,
188373,
188376,
},
["어둠 불길"] = {
188366,
},
["폭풍 충전"] = {
391989,
394572,
394581,
439476,
},
["폭풍 제어기 증가"] = {
188379,
},
["진실의 오라"] = {
188381,
362627,
364872,
364875,
},
["말라다르 대화"] = {
188382,
},
["진실의 웅덩이"] = {
188383,
},
["고뇌의 알트루이스 소환"] = {
188388,
188415,
222927,
},
["공"] = {
188390,
393253,
},
["네스란다무스 소환"] = {
188392,
188420,
188459,
188525,
188707,
188717,
188824,
},
["어긋난 광란"] = {
188394,
188396,
},
["지옥불길 모닥불"] = {
188409,
},
["폭풍 숨결"] = {
311163,
},
["타락한 왕자의 칼날 시나리오 실행"] = {
188406,
},
["방패여전사 도발"] = {
188407,
},
["돌격 그리핀 타기"] = {
188417,
},
["알트루이스 소환"] = {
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
["독수리 풀어주기"] = {
188432,
},
["어둠의 소용돌이 구멍"] = {
188433,
},
["덫에 걸린 독수리"] = {
188434,
},
["영혼착취자 알라리: 영혼의 낫 광선"] = {
188437,
},
["현실 파장"] = {
188441,
},
["소총을 든 채 마시기"] = {
188442,
},
["거대한 집게"] = {
188446,
},
["잉어 차기"] = {
188447,
196798,
296563,
},
["황천 제어기"] = {
188451,
},
["조각 죽음"] = {
188457,
},
["포로 풀어주기 3"] = {
188463,
},
["생물: 영웅급 비행 변신 (NE)"] = {
188464,
235571,
},
["벌레 분무기"] = {
188465,
190419,
190420,
204484,
},
["핏빛 달의 힘"] = {
188467,
},
["황천 제어 신호"] = {
188468,
},
["가시폭풍"] = {
188470,
188471,
},
["Play Client-Side Scene: 7.0 Camera Test"] = {
188473,
189230,
},
["지옥 주입"] = {
188479,
188483,
},
["적 유충 소환"] = {
188481,
188487,
},
["지옥의 병"] = {
188484,
},
["지옥 정신 집중"] = {
188485,
195898,
196368,
213626,
230860,
232325,
232501,
233324,
233436,
233446,
234798,
234859,
237587,
240638,
241024,
468600,
},
["강력한 지옥작렬"] = {
188488,
},
["격노의 외침"] = {
188489,
188491,
389275,
389276,
},
["침공 박쥐 비행 경로 소환"] = {
188497,
188540,
},
["영혼 시야"] = {
188501,
199461,
199490,
202688,
215725,
220239,
220243,
233028,
320379,
1251417,
1268900,
},
["알라리 소환"] = {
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
["그락그라 강타"] = {
188510,
188511,
188516,
},
["일리다리 소환"] = {
188527,
188528,
188529,
188690,
188691,
224838,
},
["잉어 차기 처치 점수"] = {
188532,
},
["하피 사술: 사술가방 폭발"] = {
188535,
},
["여왕 알현: 의식 완료"] = {
188539,
},
["NPC 파괴자"] = {
188549,
},
["장식 - 지옥 불꽃 정신 집중 [투명 상태의 경우]"] = {
188553,
},
["에레다르 소환사: 지옥 집중 모두"] = {
188560,
},
["영혼 감옥"] = {
188567,
193166,
194414,
194426,
241207,
},
["검은 떼까마귀 소우두머리 생명력 허수아비 01"] = {
188569,
},
["뒤집어!"] = {
188570,
},
["방출된 광기"] = {
188571,
188578,
188605,
188612,
188619,
},
["검은 떼까마귀 소우두머리 전투 허수아비"] = {
188572,
},
["NPC 위협 지속효과"] = {
188581,
188582,
},
["제일 리버메인 소환"] = {
188583,
},
["검댕돌껍질"] = {
188587,
},
["만노로스 첨탑 제압"] = {
188611,
},
["대상 보호"] = {
188617,
},
["악몽 환영 탄생"] = {
188620,
},
["복수 시각효과"] = {
188621,
},
["야생 부패"] = {
188622,
},
["벨하리 시각효과"] = {
188623,
},
["묵직한 베기"] = {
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
["검은 떼까마귀 소우두머리 전투 대화 02"] = {
188628,
},
["검은 떼까마귀 소우두머리 전투 대화 03"] = {
188631,
},
["브리쿨 방패 훈련"] = {
188635,
},
["대지 위상의 힘"] = {
188647,
},
["폭풍 토템 화염 쇄도"] = {
188650,
},
["요동치는 목소리"] = {
188651,
},
["주기적 시선 고정"] = {
188654,
},
["마이에브 찾기"] = {
188657,
188684,
},
["더 늦기 전에: 무리 여왕 티란나의 순간이동"] = {
188658,
},
["추종자: 영혼착취자 알라리"] = {
188659,
},
["6.2 - 타나안 침공 - 함선 장면 - 이동 경로"] = {
188661,
},
["끝없는 굶주림"] = {
216758,
337381,
1268903,
},
["반사의 철판"] = {
188672,
203234,
},
["악몽의 고통"] = {
188673,
189958,
189960,
189966,
189967,
189975,
226227,
},
["야생수"] = {
188674,
},
["원소 증류액"] = {
188676,
},
["Generic - 1s Fade In"] = {
188678,
},
["적의 눈은 내 것: 파멸수호병 파멸자의 영혼"] = {
188695,
},
["떠 있는 타우렌 아기 자루"] = {
188702,
},
["타나안 약초 수호자 소환"] = {
188705,
},
["타나안 약초 수호자 소환 강제시전"] = {
188706,
},
["암흑 마법 시전 2레벨 (대형)"] = {
188711,
},
["6.2 - 타나안 침공 - 함선 장면 - A - 도착 장면 재생"] = {
188712,
},
["블랙퓨즈 경호원"] = {
188713,
188716,
},
["애디 소환"] = {
188720,
194936,
194964,
194977,
},
["애디가 가까이에 있음"] = {
188723,
194937,
194963,
194978,
},
["잉어"] = {
188729,
188740,
281597,
304618,
},
["기계갑옷"] = {
188739,
},
["잉어 모형 오라"] = {
188742,
},
["시험용 암전"] = {
188743,
},
["Cosmetic - Structure Explosion"] = {
188744,
216994,
},
["잉어 지역 확인"] = {
188748,
262756,
},
["잔질의 증류된 정수"] = {
188755,
},
["장식 - 구조물 폭발 회오리"] = {
188760,
},
["의지파괴의 일격"] = {
322823,
323024,
323026,
},
["피에 젖은 추적자"] = {
188767,
},
["타나안 보너스"] = {
188772,
},
["가라앉은 투척폭탄"] = {
188773,
},
["브리쿨의 힘"] = {
188778,
188783,
189041,
189046,
},
["에이르 시각 효과"] = {
188780,
},
["P4 하늘상자"] = {
188781,
},
["우레와 같은 포효"] = {
188784,
243671,
303513,
449246,
1218447,
1265315,
1287504,
},
["가고일 추격자 소환"] = {
188785,
188786,
},
["안기"] = {
188791,
},
["밤의 유령 징표 취소"] = {
188797,
188798,
},
["연금술 인터페이스 강제로 열기"] = {
188799,
},
["거친 변환"] = {
224505,
224506,
},
["신드렐의 시야"] = {
188817,
},
["어둠의 속박"] = {
1264991,
},
["사냥꾼 야수 소환"] = {
188819,
189436,
193916,
},
["불지옥 봉우리: 지옥 용암 기둥 장식"] = {
188827,
},
["포식자의 포효"] = {
188833,
},
["찢기"] = {
188836,
189265,
190277,
197359,
207861,
215442,
216062,
216064,
217041,
222813,
276781,
445497,
467619,
468869,
470241,
472855,
1265471,
},
["버섯 맥주 부작용"] = {
188840,
192489,
},
["아이템 강화"] = {
189832,
189833,
301708,
},
["피학증"] = {
188848,
},
["피 뿌리기 생성"] = {
188847,
},
["넬타리온의 둥지"] = {
188860,
219727,
},
["군단 세계로 통하는 차원문"] = {
188861,
},
["6.2 - 타나안 침공 - 함선 장면 - H - 도착 장면 재생"] = {
188862,
},
["유령 오라"] = {
188874,
205543,
205544,
227526,
230196,
236752,
329441,
1286911,
},
["테리시아 소환: 인공지능 시전"] = {
188877,
},
["영구 죽은 척하기 (기절 안 함, 추적 불가능, 면역)"] = {
188885,
193048,
193842,
294598,
311106,
321120,
407682,
413028,
1272763,
},
["게걸스러운 영혼추적자 소환"] = {
188890,
188891,
},
["기계삐삐 소환"] = {
188897,
},
["군단 함선"] = {
188899,
201057,
207004,
213496,
215486,
217825,
225710,
226225,
235074,
235782,
241214,
},
["지옥 화포"] = {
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
["재장착"] = {
188903,
},
["동물 처치 점수"] = {
188906,
},
["허수아비골렘 보초들 소환"] = {
188910,
},
["하늘뿔 불"] = {
188911,
188914,
},
["신드렐의 시야 제거"] = {
188915,
},
["허수아비골렘 보초 소환"] = {
188916,
188917,
},
["총 들기"] = {
188921,
188943,
},
["지옥영혼 요새로 순간이동"] = {
188922,
},
["가마솥 촉매"] = {
188932,
188990,
188991,
189007,
},
["장식 - 녹색 티끌 떨어짐"] = {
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
["눈 안전 장치 오라"] = {
188988,
},
["폭탄 안내 갱신"] = {
188992,
},
["탈진한 영혼"] = {
188998,
},
["악마사냥꾼 야영지 폭발"] = {
189002,
},
["에이르 순간이동"] = {
189005,
},
["에이르 순간이동 트리거"] = {
189006,
},
["나팔총 발사"] = {
189011,
189021,
},
["그레이메인 확인"] = {
189014,
},
["실바나스 확인"] = {
189015,
},
["Cosmetic Main Hand"] = {
189028,
},
["그레이메인 전투"] = {
189033,
},
["넬쥴이 서리한 강화"] = {
189034,
},
["가시 단검"] = {
189035,
},
["정화된 달고깔"] = {
189036,
},
["은신 함정"] = {
189039,
189050,
},
["장면 트리거"] = {
189045,
300906,
301870,
364618,
364969,
},
["어둠지옥 전환"] = {
189047,
},
["그레이메인 죽음"] = {
189051,
},
["그레이메인 사격"] = {
189058,
190054,
},
["대지의 비늘"] = {
189059,
189064,
203559,
},
["지옥의 욕망"] = {
189061,
},
["밀려드는 소용돌이"] = {
189078,
},
["마구잡이 난타"] = {
189079,
189282,
189284,
189788,
189791,
189793,
189798,
189801,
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
["얼음 한기"] = {
189080,
242100,
},
["장식 - 지옥 구름"] = {
189081,
},
["한파 폭발"] = {
189086,
},
["미풍 죽이기"] = {
189089,
},
["왼손의 달인"] = {
189092,
284135,
341542,
381822,
},
["넘쳐나는 힘"] = {
189097,
},
["발사 중"] = {
189100,
263397,
290203,
452681,
452689,
452694,
},
["최대 생명력으로 침공 점수 획득"] = {
189103,
},
["곡예 일격"] = {
189116,
189121,
},
["질주하는 영혼"] = {
189117,
},
["악몽으로 전사 순간이동"] = {
189125,
},
["악몽의 아뮬렛"] = {
189126,
},
["장식 - 지옥 수정 폭발"] = {
189127,
229003,
},
["장식 - 지옥 수정 폭발 회오리"] = {
189128,
},
["아뮬렛으로 전사 순간이동"] = {
189130,
},
["폭파 중"] = {
189132,
189135,
189137,
},
["군단 동력원 활성화 오라"] = {
189136,
},
["Destroy Legion Structure Test"] = {
189140,
},
["굳건한 디딤발"] = {
189144,
},
["사무치는 악"] = {
189147,
},
["기폭장치 제작"] = {
189152,
},
["인공지능 시전: 읽는 중"] = {
189153,
},
["냉철한 판단력"] = {
189154,
},
["벽"] = {
189161,
},
["함선 근접 오라"] = {
189162,
},
["혹한의 겨울"] = {
189164,
287250,
},
["구조물 소환 해제"] = {
189167,
},
["억제의 바람"] = {
189168,
},
["필연의 소리"] = {
189173,
},
["군단 처치 바"] = {
189177,
},
["역병 통 들기"] = {
189178,
},
["거울 공"] = {
189180,
204917,
},
["전장 복귀"] = {
189181,
},
["얼어붙은 영혼"] = {
189184,
204957,
},
["검의 환영"] = {
189186,
205159,
205160,
},
["영혼의 검"] = {
189188,
},
["작업 중인 교수 팔린 지켜보기"] = {
189191,
},
["작업"] = {
189193,
263194,
453055,
1227346,
1278125,
1297042,
1303769,
},
["Launch Test Faction Scenario"] = {
189195,
},
["개봉박두!!!"] = {
189196,
189220,
},
["되돌아오는 칼날"] = {
189200,
189216,
},
["수호물 광선"] = {
189204,
189206,
189299,
189645,
200975,
291291,
},
["차원문 오류"] = {
189207,
},
["BOT - 능력치 - 방어"] = {
189208,
},
["드레노어로 통하는 차원문 시각 효과"] = {
189211,
},
["드레노어로 통하는 차원문 소환"] = {
189212,
},
["식물학자 등장 추적"] = {
189214,
},
["순간이동 출구 덮개"] = {
189221,
},
["어둠깃털 계곡 위상"] = {
189224,
},
["불새"] = {
189227,
},
["세계 - 모든 카메라 효과 장면 취소"] = {
189232,
},
["Play Client-Side Scene: 7.0 Camera Test - Zoomed-Out"] = {
189240,
},
["석궁 사격"] = {
189241,
194155,
},
["덫 초기화"] = {
189249,
189253,
391536,
},
["산 배회자"] = {
189252,
235519,
239577,
},
["끝맺음"] = {
189256,
1249809,
1249810,
},
["고통받는 정수 장식"] = {
189257,
},
["휩쓸어 밀쳐내기"] = {
189259,
189262,
},
["베어낸 영혼"] = {
428517,
},
["일리다리 소환: 잿빛혓바닥 - 장면 재생"] = {
189261,
},
["타락한 원시 방첨탑"] = {
189428,
},
["그레이메인의 광기"] = {
189270,
189271,
189630,
},
["박쥐 비행 경로 소환"] = {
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
["얼음파괴자의 유산 시나리오 실행"] = {
189274,
},
["하늘불꽃호 추락 중"] = {
189275,
},
["NPC 제어 오라"] = {
189283,
},
["지옥의 잔해"] = {
189285,
},
["군단의 분노"] = {
189291,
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
["밀림의 왕"] = {
189325,
189326,
203052,
203059,
203080,
429075,
},
["영민한 정신"] = {
189375,
},
["정복 점수로 전환"] = {
189420,
190471,
},
["공허의 촉수 소환"] = {
312729,
312730,
},
["[DND] Launch"] = {
189423,
},
["주둔지 광산 표식"] = {
189437,
},
["돛 펴기"] = {
189438,
},
["때려주기"] = {
189441,
},
["호랑이 시각 오라"] = {
189442,
},
["현재"] = {
189443,
189458,
},
["꿈의 샘"] = {
189446,
210743,
210832,
},
["군단 - 차원문에서 생성"] = {
189447,
},
["꿈꾸기 복제 흡수"] = {
189449,
},
["수면 독침"] = {
189453,
246146,
},
["작은 보물"] = {
189461,
},
["작은 보물 소환"] = {
189462,
189485,
},
["고어핀드의 공간 내부"] = {
189465,
},
["회전차기"] = {
189469,
197250,
},
["베레디스 펠소울 드러내기"] = {
189475,
189501,
},
["뒤틀린 꿈"] = {
189479,
189625,
},
["뾰족털가죽 곰"] = {
189481,
201285,
},
["거대한 지옥불정령 소환"] = {
189494,
189495,
},
["애디 말하기: 동굴"] = {
189499,
},
["오그론 강타"] = {
189500,
},
["전투검 던지기"] = {
189514,
},
["기만자의 쌍날검"] = {
189523,
189524,
189525,
201010,
201012,
218932,
218933,
218936,
},
["기만자의 분노"] = {
189527,
},
["씨 뿌리기"] = {
189542,
},
["깃발 시각 효과"] = {
189543,
},
["강렬한 고통"] = {
189555,
},
["흡혈벌레 떼"] = {
189559,
189562,
233175,
233176,
249229,
},
["스콜러의 다람쥐 먹이 주머니"] = {
189656,
189837,
},
["피조물 강화"] = {
189566,
341096,
},
["키린 토 단상 소환"] = {
189574,
},
["얼라이언스 조선소 건설"] = {
189575,
189576,
},
["호드 조선소 건설"] = {
189577,
189579,
},
["키린 토 기둥 소환"] = {
189578,
},
["호드 타나안 거점 건설"] = {
189580,
189581,
},
["얼라이언스 타나안 거점 건설"] = {
189582,
189583,
},
["얼라이언스 타나안 침공"] = {
189584,
189585,
},
["호드 타나안 침공"] = {
189586,
189587,
},
["공격대: 아키몬드 도입"] = {
189588,
189589,
189672,
},
["공격대: 아키몬드 마무리"] = {
189590,
189591,
189790,
},
["용광로의 불꽃"] = {
246645,
},
["검독수리"] = {
189603,
189605,
},
["BOT - Stat Test 2"] = {
189615,
},
["BUG - effect redorder bug"] = {
189619,
},
["지맥불길 가열기 장면 A"] = {
189621,
},
["지맥불길 가열기 장면 B"] = {
189622,
},
["지맥불길 가열기 장면 C"] = {
189623,
},
["기만자의 선물"] = {
189640,
},
["투기장으로 몰아내기"] = {
189648,
},
["강제 시전 - 투기장으로 몰아내기"] = {
189653,
},
["카드가 집중"] = {
189654,
},
["순간이동: 일리다리 격전지"] = {
189662,
},
["브리쿨의 불길"] = {
189667,
},
["수용실"] = {
189670,
},
["검댕가죽 화주"] = {
189671,
},
["진입 순간이동"] = {
189676,
},
["저승까마귀 (시각 효과)"] = {
189681,
},
["저승까마귀 (시각 효과 002)"] = {
189682,
},
["자비우스 이벤트 추적"] = {
189685,
},
["하피 올가미"] = {
189689,
189700,
},
["하늘뿔 부족에게로"] = {
189692,
},
["검댕가죽 숲: 반응 강제"] = {
189693,
},
["전사 하늘도약 - 시작"] = {
189695,
},
["가시덩굴 벽"] = {
189696,
},
["악마 화염 돌진"] = {
189698,
},
["거센 폭발"] = {
189699,
},
["산성 트림"] = {
197735,
323501,
},
["취소/완료 장면 - 마그나르 도입부"] = {
189718,
},
["대지 화살"] = {
275820,
302275,
385166,
385171,
},
["마그나르 도입부 장면"] = {
189721,
},
["콰광!"] = {
342729,
342764,
431263,
},
["유령 습격"] = {
189725,
},
["악마사냥꾼 방어 전담"] = {
189728,
},
["임프 친구 시험용"] = {
189731,
},
["얼음왕관의 부름 - 포기"] = {
189732,
189733,
192442,
},
["기울기"] = {
189734,
},
["비그푸스 드러내기 장면"] = {
189740,
},
["취소/완료 장면 - 비그푸스"] = {
189741,
},
["세계수의 축복"] = {
189744,
},
["자연 치유"] = {
189749,
260386,
260387,
270581,
},
["고대의 갑옷"] = {
189754,
},
["자연 주입"] = {
189757,
409332,
409334,
409384,
},
["놀드랏실의 정수"] = {
189760,
},
["이세라 포효"] = {
189763,
},
["여왕 알현: 장면 재생"] = {
189767,
},
["세계수의 씨앗"] = {
189768,
},
["고대의 지식"] = {
189772,
221646,
221648,
},
["강화된 검은 구멍"] = {
189780,
},
["지옥파편"] = {
189783,
},
["Akkelion Defeated Tracker [DO NOT TRANSLATE]"] = {
189784,
},
["전투를 도울 비룡 소환"] = {
189785,
},
["자연의 정수"] = {
189787,
},
["Omnus Defeated Tracker [DO NOT TRANSLATE]"] = {
189789,
},
["대지 쇄도"] = {
217027,
},
["화염의 흔적"] = {
189799,
227778,
},
["하늘 도약"] = {
189802,
231167,
231168,
231173,
231179,
},
["공허의 역류"] = {
189806,
},
["Hidden Mythic Copydamage [DO NOT TRANSLATE]"] = {
189808,
},
["침공"] = {
189818,
280771,
280774,
291261,
291262,
291629,
295055,
295057,
},
["말가니스 점수"] = {
189819,
},
["군단의 시야"] = {
189822,
},
["1 침공 거점 획득"] = {
189824,
},
["소방수"] = {
189830,
},
["비명의 지옥박쥐 소환"] = {
201296,
},
["요청의 절규"] = {
189835,
},
["비명의 지옥박쥐 소환 해제 신호"] = {
189836,
},
["엘로시르 대화"] = {
189839,
189840,
189841,
},
["죽음의 의식"] = {
189844,
288217,
328362,
},
["드로그바 아령 - 이두 운동"] = {
189845,
225363,
235911,
},
["대상 지정 제외 오라"] = {
189846,
},
["처치 점수: 악마 붙잡기"] = {
189847,
191833,
191987,
},
["대상 동맹"] = {
189848,
},
["드로그바 아령 - 이동식 이두 운동"] = {
189850,
},
["악마 붙잡기: 완료"] = {
189851,
},
["평온한 마음"] = {
189857,
403521,
},
["소크레타르 탈출 대화 시작"] = {
189861,
},
["투자개발회사 소방수 배낭"] = {
189863,
},
["EFF 지역 트리거 허수아비 타이머 오라 A"] = {
189864,
},
["고기 놓기"] = {
189867,
},
["대드루이드의 힘"] = {
189870,
213121,
392302,
},
["피조물 폭발"] = {
189871,
},
["어머니 나무의 기억"] = {
189877,
},
["이렐 VO 지연"] = {
189879,
},
["공허의 별"] = {
189894,
1231909,
1231921,
1231925,
1232397,
},
["공허의 별 시선 고정"] = {
189895,
190806,
190807,
190808,
},
["듀쿠스 소환"] = {
189900,
},
["스베나 소환"] = {
189901,
191431,
},
["현혹 역순 시전"] = {
189905,
190239,
197215,
},
["드로그바 아령"] = {
189910,
},
["중독된 자의 취약함"] = {
189911,
},
["아령 운반"] = {
189912,
189915,
191382,
},
["나이트메인의 베기"] = {
189913,
},
["악몽의 감옥"] = {
189914,
},
["바위 분쇄"] = {
189920,
189929,
189983,
189988,
189989,
},
["Jeremy's Test Client Scene"] = {
189922,
},
["드루이드의 손길"] = {
189923,
189924,
195823,
195893,
195896,
195899,
203206,
},
["의식술사 소환"] = {
189930,
},
["고뇌하는 자의 시선: 회피"] = {
189932,
},
["고뇌하는 자의 시선"] = {
189933,
189934,
},
["고뇌하는 자의 시선: 심장 박동 신호"] = {
189935,
},
["영혼착취자의 유대감: 단절"] = {
189936,
},
["영혼착취자의 유대감"] = {
189937,
189938,
},
["다크위버의 포용"] = {
189939,
189942,
},
["다크위버의 포용: 심장 박동 신호"] = {
189940,
},
["다크위버의 포용: 해방"] = {
189941,
},
["처치 점수: 코븐 블러드스크리머"] = {
189948,
},
["복수심에 불타는 하피 소환"] = {
189955,
},
["지옥 불길 충격"] = {
189956,
},
["지옥 유성 폭발"] = {
189959,
189961,
},
["긴급 주문: 조선소"] = {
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
["의식술사 효과 신호"] = {
189965,
},
["악몽의 고통 던전 레벨 1 PH"] = {
189968,
},
["악몽의 고통 던전 레벨 1 PH 제거"] = {
189969,
},
["악몽의 고통 던전 레벨 2 PH"] = {
189970,
},
["악몽의 고통 던전 레벨 2 PH 제거"] = {
189971,
},
["악몽의 고통 던전 레벨 3 PH"] = {
189972,
},
["악몽의 고통 던전 레벨 3 PH 제거"] = {
189974,
},
["의식술사 대상 신호"] = {
189976,
},
["7.0 Val'sharah - TEST - twh SELF"] = {
189985,
},
["자비우스 소환"] = {
189993,
190934,
193120,
},
["제품 생성 - 조선소 - 구축함 - 튜토리얼"] = {
190000,
190001,
},
["광역 허수아비"] = {
190005,
197357,
212111,
},
["착취의 소용돌이"] = {
190017,
},
["암흑 추격"] = {
1267121,
1267122,
1267124,
},
["생명력 1로 설정 및 죽음 애니메이션"] = {
190023,
},
["악몽의 고통 던전 4층 PH"] = {
190031,
},
["악몽의 고통 던전 4층 PH 제거"] = {
190032,
},
["지옥피 일격"] = {
190043,
},
["지옥피 타락"] = {
190044,
190045,
},
["계곡 POI 이벤트 추적"] = {
190055,
},
["EFF 지역 트리거 허수아비 타이머 오라 B"] = {
190056,
},
["용암이 주입된 무기"] = {
190058,
},
["실바나스의 일격"] = {
190059,
190061,
},
["착각의 격노"] = {
190060,
},
["악몽 분출"] = {
190063,
190066,
},
["악령불 정령 우두머리 생성"] = {
190065,
},
["넘치는 지옥 마력"] = {
190068,
190071,
190077,
},
["하늘뿔 회오리바람 소환"] = {
190069,
},
["홀리기"] = {
190074,
197905,
},
["제피로스 제거"] = {
190075,
},
["제피로스 종료 장면"] = {
190079,
},
["불완전한 결속"] = {
190087,
190466,
326503,
326534,
326557,
326561,
326564,
},
["죽음의 관문 소환"] = {
190089,
357779,
357781,
358113,
},
["특수 - 냉기 죽음의 기사 퀘스트 실행"] = {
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
["브레이든스브룩 - 쏜튼 가족 대화"] = {
190116,
},
["2단계 주문 허용"] = {
190117,
},
["3단계 주문 허용"] = {
190118,
},
["공포근위병 공격"] = {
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
["일촉즉발의 시포리움 폭약"] = {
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
["하비가 오딘으로 변신"] = {
190176,
},
["변신 트리거"] = {
190178,
},
["Kill Credit: Burn the Candle at Both Ends"] = {
190179,
},
["마법 수액"] = {
190182,
},
["의식술사 지옥 보주 신호"] = {
190183,
},
["군단 장비와 레벨 수치 조정 오라"] = {
190188,
},
["보상 상자 소환"] = {
190189,
195706,
},
["무거운 스패너"] = {
190190,
},
["노움 반발 보호막"] = {
190192,
},
["악몽의 숨결"] = {
197056,
197503,
218824,
},
["집중의 토템"] = {
190199,
},
["야수 가두기"] = {
190200,
},
["변형: 수정 격노"] = {
190208,
},
["악몽의 토템 오라"] = {
190209,
},
["타락한 달발톱 오라"] = {
190211,
},
["일반 - 맨손 공격 근접 즉사"] = {
190213,
},
["그리핀 기수 허수아비 오라"] = {
190215,
190219,
},
["그리핀 기수 신호"] = {
190216,
190217,
190221,
190222,
},
["파멸의 불 보호"] = {
190227,
},
["폭격 요청!"] = {
190228,
},
["복수의 퇴각"] = {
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
["6.2 조선소 - 구축함 도면 교체"] = {
190241,
},
["[미사용]"] = {
190245,
192343,
192382,
192554,
192555,
196678,
},
["6.2 조선소 - 강한 가열로 도면 교체"] = {
190247,
},
["강하 공격"] = {
190250,
190254,
196618,
196655,
324407,
324408,
},
["마을 허수아비 구출 자기 신호"] = {
190260,
},
["폭풍 용의 심장"] = {
190276,
},
["폭풍 용의 심장 번개 효과"] = {
190285,
},
["구출된 새끼거북 소환"] = {
192608,
},
["구출된 새끼거북 떠나기 주기적인 효과"] = {
190290,
},
["시험용 돌격"] = {
190293,
},
["추적자 소환"] = {
190294,
223867,
},
["도약 휘둘러치기"] = {
190297,
190298,
194881,
207876,
1241641,
1241644,
1241647,
1251569,
},
["감시관 경례"] = {
190299,
190318,
},
["파직!"] = {
190302,
190304,
},
["마나냥이"] = {
190303,
261366,
261367,
261368,
261369,
},
["신화 단계 전투 집중"] = {
190310,
},
["섈리스 다크헌터"] = {
190311,
},
["황천 승천"] = {
190314,
190327,
},
["어둠의 연소 사격"] = {
330063,
331416,
},
["꺼내는 중"] = {
190324,
},
["플레이어에게 심장 적출 요구"] = {
190328,
},
["타나안 밀림으로 통하는 차원문"] = {
190343,
},
["은빛 깃발"] = {
190349,
},
["역병에 담근 화살"] = {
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
["허수아비에서 엘로시르로"] = {
190352,
},
["은빛 전쟁 뿔피리"] = {
190359,
190360,
},
["악몽 타락이 번지는 근접 능력"] = {
190361,
},
["악몽 타락이 번지는 원거리 능력"] = {
190363,
},
["근접 능력 대체"] = {
190365,
},
["원거리 능력 대체"] = {
190366,
},
["제일 소환"] = {
190369,
190370,
},
["11주년 기념 시험 주문"] = {
190378,
},
["회전 표창 날아가는 중 - 오른쪽"] = {
190409,
},
["회전 글레이브"] = {
190410,
203482,
203639,
},
["회전 표창 날아가는 중 - 왼쪽"] = {
190412,
},
["영혼 전도체"] = {
190418,
190423,
190424,
362298,
362436,
},
["적대적인 유충 소환"] = {
190421,
},
["생명력 1로 조정 및 죽은 상태 생성"] = {
190425,
},
["회전 표창 명중 - 주무기"] = {
190431,
},
["회전 표창 명중 - 보조무기"] = {
190432,
},
["불멸주의 취기"] = {
190434,
},
["동물 던지기"] = {
190436,
},
["성물 흡수"] = {
190442,
},
["회전 표창 보호막"] = {
190443,
},
["폭발하는 마나"] = {
190450,
},
["고통 감내"] = {
190456,
316778,
1277297,
},
["윈드러너의 인도"] = {
190457,
378905,
424571,
},
["뒷문"] = {
190465,
},
["지정 사격"] = {
190467,
324984,
1231995,
},
["오큘루스"] = {
190476,
},
["표류하는 조각"] = {
190483,
},
["영혼 01"] = {
190484,
},
["무지"] = {
190491,
191226,
},
["성난 부르짖음"] = {
190493,
193777,
},
["Work"] = {
190496,
},
["영혼 02"] = {
190500,
},
["영혼 03"] = {
190501,
},
["황천의 차원문 효과"] = {
190502,
},
["회복의 껍질"] = {
190503,
},
["끓어오르는 타락"] = {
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
["폭풍우 토템 용암 강화"] = {
190507,
},
["적자생존"] = {
190514,
203965,
264735,
281195,
400926,
},
["황천의 차원문 소환"] = {
190517,
},
["영혼지킴이"] = {
190531,
346784,
},
["아기 소환"] = {
190545,
},
["용 홀로그램 시각효과"] = {
190546,
},
["알 채취 중"] = {
190547,
},
["멀록 부위 채취 중"] = {
190548,
},
["지도자 홀로그램 시각효과"] = {
190549,
},
["거미 주머니 채취 중"] = {
190554,
},
["플레이어 홀로그램"] = {
190556,
},
["왕 소환 조종기"] = {
190557,
},
["장식 - 지옥 광선"] = {
190558,
236739,
},
["거미 단지"] = {
239943,
},
["전사왕 소환"] = {
190560,
},
["비술사왕 소환"] = {
190561,
},
["용기수왕 소환"] = {
190562,
},
["방패여전사 여왕 소환"] = {
190563,
},
["왕 이동 트리거"] = {
190564,
},
["왕 가리키기 트리거"] = {
190565,
},
["왕 소환 해제 트리거"] = {
190566,
},
["돌풍 사격"] = {
190567,
},
["관문 열기"] = {
190586,
190587,
324721,
350470,
},
["마그나르 세트 전체"] = {
190588,
},
["관문"] = {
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
227391,
229063,
232909,
233475,
253771,
253772,
253774,
254464,
257872,
323343,
334270,
339417,
341339,
344641,
},
["이세라의 구원"] = {
190595,
},
["악몽 괴수 소환"] = {
190597,
},
["불길에 휩싸인 지옥사냥개 장식"] = {
190600,
},
["실험용 지옥 추출"] = {
190603,
},
["지옥화염 보주"] = {
239320,
},
["지옥 보주 장식"] = {
190609,
},
["마르둠 공격: 군단 차원문 폭발"] = {
190610,
},
["지옥 마력이 주입된 거미줄"] = {
190611,
190612,
190613,
192573,
},
["타락한 수풀"] = {
190617,
190624,
192562,
192702,
},
["시간의 힘"] = {
190623,
},
["영혼의 고리 치유"] = {
190625,
},
["개척자"] = {
190632,
199921,
231390,
261678,
441347,
441352,
444849,
},
["폭발된 격노"] = {
190642,
},
["폭풍으로 강화된 무기"] = {
190648,
},
["화염으로 강화된 무기"] = {
190649,
},
["리치 왕의 징표"] = {
190652,
191295,
},
["카라보르 의식용 의상"] = {
190657,
},
["서리늑대 그런트의 전투장비"] = {
190660,
},
["Drogbar \"Fishing\" Throw"] = {
190671,
196121,
},
["Drogbar \"Fishing\" Smash"] = {
190672,
},
["영혼 아귀"] = {
190674,
254341,
254347,
},
["Drogbar \"Fishing\" Mouth Fling"] = {
190675,
196123,
},
["칼도레이 고서"] = {
190677,
},
["비술사왕 집중"] = {
190685,
},
["영혼 소용돌이"] = {
190693,
204462,
204493,
208581,
270718,
295857,
},
["BOT - 능력치 - 마법부여"] = {
190695,
},
["지옥 충돌"] = {
200538,
200541,
200559,
206433,
251999,
},
["혼돈의 원천"] = {
190698,
},
["용 소환 조종기"] = {
190707,
},
["용 소환"] = {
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
["마력 깃든 닭"] = {
190710,
},
["고양된 격노"] = {
190712,
},
["용 강화 시각효과"] = {
190715,
},
["핏빛토템 타우렌 소환"] = {
190716,
},
["불안정한 썰매"] = {
190720,
},
["바인 블러드후프 소환"] = {
190729,
326294,
326295,
},
["영혼방랑자 에본혼 소환"] = {
190730,
191562,
},
["마일라가 가까이에 있음"] = {
190731,
191564,
},
["전쟁 마구"] = {
190732,
193918,
244142,
},
["특화: 학자"] = {
190740,
},
["적의 눈은 내 것: 심문관 베일풀 죽음 01"] = {
190742,
},
["왕 강화 시각효과"] = {
190745,
},
["용 포효 트리거"] = {
190749,
},
["용 숨결 트리거"] = {
190750,
},
["영혼 파열"] = {
190753,
},
["지옥 분쇄 무기 기름"] = {
190755,
},
["플레이어 확인 오라 - 30미터"] = {
190756,
},
["공용 물약"] = {
190757,
},
["폭풍 시각효과"] = {
190758,
},
["죽음의 룬 충전"] = {
190759,
192559,
},
["제라다르 생성 시각 효과"] = {
190760,
},
["제라다르 집중"] = {
190761,
},
["제라다르"] = {
190762,
},
["감시자 강화 시각효과"] = {
190763,
},
["머키단 지속효과"] = {
190766,
190767,
},
["비행 중"] = {
190771,
235892,
251698,
251942,
298219,
309444,
309467,
315352,
315411,
333872,
355544,
356465,
1257584,
},
["홀로그램 활성화"] = {
190773,
},
["연고 추출하기"] = {
190775,
},
["소크레타르의 위험성"] = {
190776,
},
["해방된 폭풍"] = {
190782,
190783,
471382,
},
["해방된 불길"] = {
190785,
190786,
1292323,
},
["지옥 달걀과 햄"] = {
190834,
},
["6.1 전설 동영상"] = {
190791,
190792,
},
["일리다리 소환: 갈퀴흉터 - 장면 재생"] = {
190793,
},
["사체 받기"] = {
190805,
},
["사냥감 추적"] = {
190811,
1229363,
},
["룬 시각 효과"] = {
190814,
223037,
},
["3% 점수"] = {
190839,
},
["2% 점수"] = {
190840,
193190,
},
["일리다리 소환: 쉬바라 - 장면 재생"] = {
190851,
},
["윈드러너의 유산"] = {
190852,
190854,
406425,
406449,
},
["뛰어내리기"] = {
190857,
190862,
199132,
200948,
200972,
245833,
259715,
265670,
274956,
320569,
431092,
},
["래시온 만나기"] = {
190864,
},
["Chain Dummy Beam"] = {
190880,
},
["처치 점수: 에비시안"] = {
190885,
},
["맥스웰 티로서스 경 소환"] = {
190886,
204822,
216037,
216261,
},
["발톱의 징표"] = {
190888,
190909,
},
["원거리 군사의 징표"] = {
190889,
191380,
},
["숨은 사티로스의 징표"] = {
190890,
191080,
},
["헬하임의 뿔피리"] = {
190895,
190896,
190906,
190911,
190916,
190920,
},
["악몽의 사격"] = {
190897,
},
["투척용 칼날"] = {
190898,
191026,
191029,
},
["오킨 아이언불 소환"] = {
190902,
190903,
},
["요트나르의 축복"] = {
190904,
190905,
},
["힘의 시험 점수"] = {
190908,
},
["랄라 브라이트위브 순간이동 보기"] = {
190912,
},
["유령 형태"] = {
190917,
199738,
199745,
207886,
267978,
},
["브리쿨 영혼 생성 장식"] = {
190918,
},
["무한한 힘"] = {
260895,
272737,
},
["붉은 그림자 오라"] = {
190924,
},
["티탄 수호자 죽음"] = {
190930,
},
["요트나르의 머리 들기"] = {
190939,
},
["요트나르의 머리 던지기"] = {
190941,
},
["장면 추적기"] = {
190944,
190964,
},
["지역 트리거 생성 - XP"] = {
190946,
},
["신왕 소환"] = {
190947,
},
["신왕 차원문"] = {
190948,
},
["청소부의 은혜"] = {
190949,
},
["보석추적자의 은혜"] = {
190950,
},
["수확자의 은혜"] = {
190951,
},
["도살자의 은혜"] = {
190952,
},
["지역 트리거 생성 - 평판"] = {
190961,
},
["지역 트리거 생성 - 유물 경험치"] = {
190962,
},
["지역 트리거 생성 - 제작 재료"] = {
190963,
},
["시험의 동굴에서 작은 동굴로 순간이동"] = {
190967,
190983,
196790,
},
["신비스러운 맥주 제거"] = {
190969,
},
["빠른 약초채집"] = {
190970,
255034,
},
["빠른 채광"] = {
190971,
255037,
},
["영혼의 낫"] = {
190972,
190975,
205350,
306771,
327967,
333722,
343593,
343597,
343599,
343601,
343603,
},
["빠른 무두질"] = {
190973,
255038,
},
["빠른 조사"] = {
190974,
255039,
},
["군단 약초채집"] = {
265832,
},
["군단 채광"] = {
201706,
265850,
},
["군단 무두질"] = {
265868,
},
["바람 화살"] = {
191043,
214826,
},
["달의 힘 제어기"] = {
191046,
},
["test spell for patt"] = {
191047,
},
["사냥꾼의 부름"] = {
191048,
191070,
191323,
301722,
},
["수영 질주"] = {
191049,
},
["잠자는 조각상"] = {
191054,
191821,
},
["사냥꾼의 부름 주기적인 효과"] = {
191060,
},
["바람 화살 세례"] = {
191061,
},
["암흑 유령 주문 파란색"] = {
191065,
},
["타우렌 북장이"] = {
191069,
},
["지맥 충격기"] = {
191077,
222924,
},
["무기 주기"] = {
191084,
191090,
267503,
267577,
329920,
441028,
},
["INTERNAL BOT - 10 Minute Drain"] = {
191085,
},
["심원의 영지로 추방"] = {
191088,
},
["시각 너머의 시야: 영혼 시야 재사용 대기시간 제거"] = {
191092,
},
["시각 너머의 시야: 주기적 트리거 오라 취소"] = {
191096,
},
["연쇄 투척"] = {
191102,
},
["겨울맞이 축제 폭군 벨하리"] = {
191105,
},
["즐거운 절단기"] = {
191107,
},
["나바로그 소환"] = {
191109,
191110,
192536,
192537,
206897,
206898,
233558,
233559,
},
["시각 너머의 시야: 제이스 다크위버 옵션 1 대화"] = {
191126,
},
["소용돌이치는 폭풍"] = {
191127,
191149,
191160,
191162,
210845,
},
["겨울맞이 축제 고대의 집행자"] = {
191128,
},
["겨울맞이 축제 고대의 선구자"] = {
191129,
},
["겨울맞이 축제 고대의 군주"] = {
191130,
},
["늑대 무리 공격: 동물 도발 01"] = {
191133,
},
["정기의 오두막 대화"] = {
191142,
195622,
},
["일반 마법 투명화"] = {
191143,
},
["아이들 구출"] = {
191145,
},
["늑대 무리 공격: 동물 도발 02"] = {
191147,
},
["마일라 하이마운틴 소환"] = {
191148,
207991,
},
["희생의 공물"] = {
191151,
},
["모라슈의 영혼"] = {
191152,
},
["OLD - 자살 임무로 전사 순간이동"] = {
191154,
},
["에본혼 호위 조종"] = {
191155,
191156,
},
["보주 빛 흡수"] = {
191159,
191166,
191169,
191171,
},
["동물 분산"] = {
191163,
196973,
},
["유리구 속 눈보라"] = {
191165,
219626,
219643,
219644,
219645,
},
["에본혼 호위 제거"] = {
191172,
},
["드로그바 아령 - 머리 위로 팔 뻗기"] = {
191173,
235912,
},
["지옥 투명화"] = {
191174,
191175,
},
["Kill Credit: Spoke with Odyn"] = {
191178,
},
["토너먼트 규칙 활성화"] = {
191180,
},
["지옥거미: 천정에서 내려오는 그물 집중"] = {
191183,
},
["불타는 핵"] = {
1299975,
},
["환영: 겨울의 손아귀"] = {
191215,
},
["방어 전사 시나리오로 도약"] = {
191216,
},
["심장 꺼내는 중"] = {
191217,
},
["족장 호위 제거"] = {
191218,
},
["올빼미 조각상 시각 효과"] = {
191235,
191287,
191297,
},
["지맥석 대장기술 입문"] = {
191237,
},
["장식 - 감정표현 - 과자 먹기"] = {
191242,
},
["초급 지맥석 대장기술"] = {
191243,
},
["데스윙의 추방"] = {
191254,
194994,
},
["Create Shipment - Shipyard - Destroyer - Tutorial 2"] = {
191256,
},
["발그린 행동 단추 해제"] = {
191257,
},
["악몽의 임프 생성"] = {
191262,
},
["장식 - 변장한 폭탄"] = {
191277,
},
["장식 - 다이너마이트 로봇"] = {
191280,
},
["강철 니트로"] = {
191282,
},
["용맹의 뿔피리"] = {
191284,
228012,
228871,
228874,
},
["기이한 선물"] = {
191285,
191291,
191298,
191299,
},
["불타오르는 박격포"] = {
191290,
},
["군단 공격 명령 하달: 장면 재생 - 잿빛혓바닥"] = {
191315,
},
["발할라의 뿔피리"] = {
191318,
191322,
191327,
},
["도면: 지맥석 가슴보호갑"] = {
191324,
},
["타락의 숨결"] = {
191325,
199329,
199332,
339393,
339397,
},
["도면: 지맥석 건틀릿"] = {
191330,
},
["도면: 지맥석 발굽보호대"] = {
191331,
},
["처치 점수: 함선 장비 대화"] = {
191333,
},
["특화: 사냥의 동반자"] = {
191334,
},
["사냥의 동반자"] = {
191335,
191336,
201096,
376280,
},
["도면 목록: 고급 지맥석 대장기술"] = {
191338,
},
["신속한 처치"] = {
191339,
191342,
},
["영혼 폭탄 효과"] = {
191340,
},
["금고 점수"] = {
191346,
},
["Kill Credit: Forged Weapon"] = {
191347,
},
["도면: 지맥석 손목보호대"] = {
191348,
},
["수정 분노"] = {
191350,
},
["공포의 군주 비행 상태"] = {
191351,
},
["도면: 지맥석 경갑"] = {
191354,
},
["제품 생성 - 조선소 - 구축함 - 튜토리얼 2"] = {
191372,
},
["관통 파편"] = {
191395,
191417,
191418,
191422,
194220,
226291,
1216204,
},
["야수의 교활"] = {
191397,
},
["장면 재생: 그라이언 티리온 추도 연설"] = {
191398,
191399,
},
["군단 공격 명령 하달: 장면 재생 - 갈퀴흉터"] = {
191400,
},
["재빠른 사격"] = {
191401,
},
["군단 공격 명령 하달: 장면 재생 - 쉬바라"] = {
191402,
},
["지옥의 소리"] = {
191403,
},
["공 던지기 확인"] = {
191404,
},
["야수의 야성"] = {
191413,
},
["야수의 끈기"] = {
191414,
},
["죽음의 흔적"] = {
191415,
},
["고문의 광선"] = {
191416,
},
["극악무도한 고리"] = {
191419,
},
["지옥 불구덩이"] = {
191423,
},
["연맹 결성 축하 이벤트 보내기"] = {
191424,
},
["장면 재생: 죽음의 기사 - 명령 성명 연설"] = {
191426,
},
["부패의 손아귀"] = {
191442,
390275,
},
["분신 제거"] = {
191445,
},
["쾅 쾅 쾅!"] = {
191447,
191448,
191468,
},
["폭격 중단: 군단 파멸포 불"] = {
191454,
},
["퀘스트 점수 - 지맥직공 에레니"] = {
191458,
},
["무쇠뿔 지맥석 대장기술"] = {
191462,
},
["칼춤꾼 생성"] = {
191463,
203022,
},
["반투스 룬: 우르속"] = {
208843,
},
["지나감"] = {
191465,
},
["일리다리 지원군"] = {
191466,
236780,
237196,
238015,
},
["달라란으로 하늘도약"] = {
191473,
191474,
},
["전사 하늘도약 - 충격 시각효과"] = {
191477,
},
["전투군주 가르둔 풀어주기"] = {
191481,
},
["INTERNAL BOT - 5 Minute Drain"] = {
191482,
},
["역병유발자"] = {
191485,
},
["타락한 성전"] = {
191488,
},
["불경스러운 스컬지"] = {
191492,
191494,
265147,
},
["대지 전율"] = {
191499,
},
["용암 주입"] = {
191504,
407678,
407692,
417958,
428473,
},
["정령술사"] = {
191512,
},
["장식 - 감정 표현 - 눈뭉치 먹기"] = {
191518,
},
["추종자: 대영주 다리온 모그레인"] = {
191521,
},
["특화: 동반자"] = {
191528,
191529,
},
["검은 구멍 밀쳐내기"] = {
191536,
},
["근접 공격 덮어쓰기"] = {
191541,
191585,
230045,
296344,
301621,
},
["헬하임"] = {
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
["지배 A"] = {
191545,
},
["지배 2"] = {
191548,
},
["지배 3"] = {
191549,
},
["지배 4"] = {
191550,
},
["지배 5"] = {
191551,
},
["지배 6"] = {
191552,
},
["지배 7"] = {
191553,
},
["지배 8"] = {
191554,
},
["미끄러지기"] = {
191556,
191557,
214548,
214549,
214550,
229142,
229144,
229148,
230040,
230041,
230042,
230043,
283275,
},
["폭격 중단: 파멸포 냉기 상태"] = {
191568,
},
["정령의 보호"] = {
191569,
},
["주술적 치유"] = {
191582,
191591,
},
["사악한 사리스 소환"] = {
191583,
},
["부정의 인내"] = {
191584,
389682,
},
["악성 역병"] = {
263691,
},
["룬 문신"] = {
191592,
191593,
191594,
224466,
224467,
224468,
239106,
239107,
},
["악몽에 휘감김"] = {
191596,
},
["뿌리 파괴"] = {
191601,
},
["지옥불 A"] = {
191603,
},
["지옥불 2"] = {
191604,
},
["지옥불 3"] = {
191605,
},
["지옥불 4"] = {
191606,
},
["지옥불 5"] = {
191607,
},
["지옥불 6"] = {
191608,
},
["지옥불 7"] = {
191609,
},
["지옥불 8"] = {
191610,
},
["술잔 강타"] = {
191614,
},
["약속 A"] = {
191615,
},
["약속 2"] = {
191616,
},
["약속 3"] = {
191617,
},
["약속 4"] = {
191618,
},
["약속 5"] = {
191619,
},
["약속 6"] = {
191620,
},
["약속 7"] = {
191621,
},
["약속 8"] = {
191622,
},
["불멸 A"] = {
191624,
},
["불멸 2"] = {
191625,
},
["불멸 3"] = {
191626,
},
["불멸 4"] = {
191627,
},
["불멸 5"] = {
191628,
},
["불멸 6"] = {
191629,
},
["불멸 7"] = {
191630,
},
["불멸 8"] = {
191631,
},
["피할 수 없는 죽음"] = {
191636,
191637,
273522,
334319,
363466,
364452,
364453,
},
["드레노어 길잡이"] = {
329284,
},
["드레노어 길잡이 배우기"] = {
191646,
},
["악마사냥꾼 시작"] = {
191649,
193284,
223536,
},
["어데이라 포지본 소환"] = {
191658,
},
["군단의 다크문 카드"] = {
191659,
},
["잿빛혓바닥 소환 추적자"] = {
191662,
},
["쉬바라 - 영혼 화살 02"] = {
191664,
},
["투쟁의 거리 이벤트: 파멸포 무작위 폭격 스트링ID 01"] = {
191666,
},
["파멸포 폭격"] = {
243700,
245036,
246223,
250916,
251186,
251205,
1238442,
},
["갈퀴흉터 바다소환사 소환"] = {
191668,
},
["투쟁의 거리 이벤트: 파멸포가 플레이어에게 폭격"] = {
191669,
},
["쉬바라 파괴자 소환"] = {
191671,
},
["도면: 지맥석 허리보호대"] = {
191674,
},
["침공의 시작: 깃발 꽂음 클라이언트 측 장면"] = {
191677,
},
["부화 중인 하피 알 오라"] = {
191679,
},
["부화 중인 하피 알 밟기"] = {
191681,
},
["바위 고리 투척"] = {
191689,
},
["도면: 지맥석 장화"] = {
191690,
},
["보라색 촛불"] = {
191695,
197784,
},
["발광석: 포기"] = {
191699,
205642,
},
["도면 목록: 거장 지맥석 대장기술"] = {
191704,
},
["통나무배 타기"] = {
191714,
},
["폭풍의 조력"] = {
191717,
},
["중력의 인력"] = {
191721,
1263403,
1263449,
1278245,
},
["장식"] = {
191722,
309677,
312849,
313369,
313487,
313515,
313516,
313517,
313519,
313521,
313522,
313523,
398236,
398251,
1224564,
1224566,
1290719,
},
["기근"] = {
191727,
327092,
},
["전쟁"] = {
191728,
},
["유행병"] = {
277234,
},
["저주받은 군대"] = {
191731,
},
["파멸의 울음소리"] = {
191735,
191743,
200562,
239818,
},
["일렁임"] = {
227422,
227423,
228521,
},
["이중 파멸"] = {
191741,
},
["세계의 스컬지"] = {
191747,
191748,
},
["휘청거리는 괴물"] = {
191760,
},
["정찰 신호"] = {
191763,
},
["순풍"] = {
191769,
191770,
198369,
198370,
249597,
308200,
374154,
375556,
378105,
390865,
},
["역풍"] = {
191771,
191772,
387793,
},
["6.2 조선소 - 튜토리얼 4단계 - 소환 - 얼라이언스"] = {
191776,
191796,
},
["수거법"] = {
191778,
},
["베시르 대화"] = {
191780,
},
["아라토르 소환"] = {
191782,
1232071,
1232073,
1232341,
},
["부상당한 수호자"] = {
191788,
},
["결투 신청"] = {
191789,
191878,
342236,
447088,
},
["7.0 달라란 - 플레이어에게 광고 적용"] = {
191791,
},
["난폭한 바람"] = {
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
225437,
225438,
225439,
225441,
367243,
},
["결투 2 레벨"] = {
191793,
},
["역병 우상"] = {
191795,
191810,
},
["지옥 영혼"] = {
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
["베시르 대화 트리거"] = {
191801,
191802,
193485,
193493,
},
["아즈스나 선택"] = {
191808,
},
["발샤라 선택됨"] = {
191809,
},
["스톰하임 선택"] = {
191812,
},
["높은산 선택"] = {
191813,
},
["비 하늘상자 활성화"] = {
191815,
},
["번개 하늘상자 활성화"] = {
191816,
},
["실그린 굶주림 상태"] = {
191817,
},
["폭발하는 다리"] = {
191819,
},
["잠자는 유령"] = {
191820,
},
["이래라저래라 해골"] = {
191824,
201095,
},
["탈리스라 굶주림 상태"] = {
191825,
},
["바위 공세"] = {
191826,
191834,
191836,
191852,
191854,
},
["지옥 살포기 파괴"] = {
191827,
207501,
},
["더 많은 영혼들!"] = {
191830,
},
["갈고리 점수"] = {
191831,
},
["7.0 Dalaran - Rince Winded - Summon Angry Dog"] = {
191832,
},
["축제 경비병이 아닌 경비병 소환 해제"] = {
191838,
},
["방어 전담 확인"] = {
191842,
},
["방패여전사 생성"] = {
191851,
},
["7.0 달라란 - 화난 개 상호작용"] = {
191860,
},
["소용돌이의 힘"] = {
191861,
191877,
},
["타오르는 재생"] = {
191862,
},
["해골 없음"] = {
191872,
},
["로절린 소환"] = {
191874,
},
["로절린이 가까이에 있음"] = {
191875,
},
["악마 붙잡기 : 악마 약화 02"] = {
191879,
},
["악마 붙잡기 : 악마 약화 01"] = {
191880,
},
["오중 강타"] = {
191883,
191884,
191885,
},
["Animation Test - ArtMainLoop"] = {
191895,
192574,
},
["깨달은 자 올미르 - 장식 생성"] = {
191899,
},
["밀어붙이는 파도"] = {
191900,
191902,
240759,
257887,
},
["뾰족한 껍질"] = {
191904,
256339,
256340,
401209,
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
["죽음의 기사 - 연맹 결성"] = {
191921,
218548,
},
["변신: 대지 분리자"] = {
191923,
},
["룬 효과"] = {
191926,
},
["솔스텐 - 장식 생성"] = {
191932,
192147,
},
["아말타자드의 인사"] = {
191936,
191984,
},
["아루 길들이기"] = {
191937,
},
["여군주 알리스트라의 인사"] = {
191939,
191986,
},
["토르발 경의 인사"] = {
191940,
191985,
},
["암흑 강습"] = {
191941,
204151,
},
["채광 기법: 지맥석 광맥"] = {
191943,
191947,
191950,
},
["채광 기법: 지맥석 융기"] = {
191944,
191951,
191952,
},
["채광 기법: 살아있는 지맥석"] = {
191945,
191953,
191954,
},
["부정 폭발"] = {
215591,
215592,
},
["채광 기법: 지옥판암 광맥"] = {
191956,
191957,
191958,
},
["채광 기법: 지옥판암 융기"] = {
191959,
191961,
191963,
},
["가시 돋힌 창"] = {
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
["공성 파편"] = {
191962,
},
["채광 기법: 살아있는 지옥판암"] = {
191964,
191965,
191966,
},
["채광 기법: 지옥불 유황"] = {
191968,
191969,
191971,
},
["굽이치는 번개"] = {
303127,
},
["전사 죽음 위장과 소환"] = {
191979,
205720,
},
["전사 순간이동 강하"] = {
191983,
193446,
},
["영혼 돌려보내기"] = {
191996,
},
["사슬에 묶인 영혼"] = {
191998,
305316,
305320,
307266,
307305,
308216,
},
["비전 충전"] = {
1270169,
},
["초보자의 솜씨: 사냥꾼 투명화"] = {
192009,
},
["새끼 히드라 소환"] = {
192010,
},
["주둔지 추종자: 맥스웰 티로서스 경"] = {
192011,
},
["주둔지 추종자: 구원자 보로스"] = {
192012,
},
["주둔지 추종자: 아포니 브라이트메인"] = {
192013,
},
["빛의 창"] = {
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
441435,
441815,
441816,
441818,
448053,
},
["이세라 전투 확인"] = {
192025,
192026,
},
["이동 경로: 얼라이언스 - 주둔지에서 강철 선착장으로"] = {
192029,
192030,
},
["소용돌이치는 영혼"] = {
241118,
241645,
242898,
},
["주둔지 추종자: 여군주 리아드린"] = {
192036,
},
["모래 수렁"] = {
192040,
192041,
192042,
192043,
192046,
192047,
261906,
261909,
261914,
261915,
},
["의식 오라"] = {
192051,
231328,
231333,
},
["동력 동결"] = {
192055,
},
["뼈 효과"] = {
192062,
},
["모그레인의 맹세 퀘스트 완료"] = {
192064,
},
["마그나르 대화 최종"] = {
192065,
},
["뼈 효과 소환"] = {
192069,
},
["하늘보루로 도약"] = {
192084,
192085,
216016,
},
["악몽 괴수 조절"] = {
192086,
},
["자비로운 영혼"] = {
192088,
},
["벌목기 비활성화"] = {
192093,
281974,
},
["글레이브 회수"] = {
192105,
192107,
},
["의식 파괴"] = {
192110,
197731,
},
["분쇄의 절규"] = {
238418,
255776,
},
["미끼 차기"] = {
192117,
},
["다시 일어나!"] = {
192118,
},
["밤호랑이의 축복"] = {
192122,
},
["신비한 권능 추적자"] = {
192130,
},
["지옥박쥐의 날개를 타고: 미학습 비행 경로 일리다리 요새 --> 지옥 망치호"] = {
192136,
},
["검은 사원으로 돌아가기: 퀘스트 완료"] = {
192140,
},
["검은 사원으로 돌아가기: 순간이동"] = {
192141,
},
["추종자: 나즈그렐"] = {
192144,
},
["발나자르 드러내기"] = {
192145,
192146,
},
["추종자: 리노어 윈드스트라이크"] = {
192151,
},
["열어주세요"] = {
192154,
193272,
},
["룬석 소환 취소"] = {
192159,
192160,
192161,
},
["유령 그물거미"] = {
192162,
},
["거미 자루"] = {
192164,
},
["유령 거미 자루"] = {
192167,
},
["푸른 상자 추방"] = {
192168,
},
["Dummy"] = {
192169,
251508,
257958,
258795,
259304,
279331,
279334,
279338,
279339,
279343,
279344,
279345,
279346,
279348,
279350,
279351,
279352,
279354,
279355,
279356,
279357,
279417,
279419,
279420,
279421,
279422,
279424,
279425,
285509,
288264,
289824,
289825,
289826,
289827,
289828,
289829,
289830,
290192,
290193,
290854,
296338,
296677,
310776,
320000,
357308,
357309,
357310,
357311,
357312,
357313,
357314,
357315,
357316,
357317,
370118,
370609,
391633,
427218,
464773,
1219326,
},
["하비 대화"] = {
192170,
},
["손질 중"] = {
192171,
1234313,
1234317,
},
["젓는 중"] = {
192172,
192175,
251713,
256523,
257808,
259900,
311655,
412711,
425836,
},
["파괴의 회오리바람"] = {
192177,
192179,
192180,
192181,
192182,
192183,
},
["나바로그 순간이동"] = {
192186,
246961,
},
["AI 브레인 - AI 필요 - 필요 제거 (과부하 지점)"] = {
192187,
},
["알트루이스 풀어주기: 총괄"] = {
192192,
},
["의지의 조각"] = {
192197,
192207,
},
["내용물 확인"] = {
192199,
},
["순간이동: 높은산"] = {
192201,
},
["가련한 영혼"] = {
192209,
192212,
},
["개인 복제 방지 오라"] = {
192210,
192213,
239981,
239982,
},
["조각 소환"] = {
192211,
216298,
},
["의지의 조각 소환 유지"] = {
192216,
},
["해방 중"] = {
192217,
192387,
192493,
212117,
},
["경비병 없음"] = {
192221,
223202,
},
["다리 TH 대화 + 처치 점수"] = {
192228,
},
["하수구 경비병"] = {
192229,
223203,
},
["7.0 Dalaran - Apply Shopkeeper Greet Advert"] = {
192232,
},
["도면: 악마강철 주괴"] = {
192236,
},
["도면: 악마강철 손목보호대"] = {
192239,
},
["PvP 활성화"] = {
192243,
},
["PvP 불가"] = {
192244,
},
["보호막 유지"] = {
192245,
},
["몰아치는 폭풍"] = {
192246,
},
["연쇄 격노"] = {
192247,
},
["개인 복제 이벤트 A 1"] = {
192248,
},
["플레이어 생명력 회복"] = {
192251,
},
["영혼 수확기 파괴"] = {
192252,
195091,
231491,
},
["끔찍한 수의 군단에 맞서: 영혼 수확기 파괴 02 - 투사체"] = {
192256,
},
["끔찍한 수의 군단에 맞서: 영혼 조각, 악마 변형"] = {
192258,
},
["허수아비 잠복"] = {
192259,
192301,
},
["추적자의 표적"] = {
192260,
193548,
193564,
},
["일반 - 타이머 오라 - 지점부터의 지속시간 (1000분의 1초 단위로 덮어쓰기)"] = {
192261,
},
["죽어가는 일리다리"] = {
192264,
},
["주군의 격려"] = {
192265,
},
["강굽이 접근"] = {
192268,
197459,
202106,
},
["슬쩍하는 중"] = {
192272,
210216,
210217,
1216621,
},
["거북 부위 수집"] = {
192273,
},
["일리다리 소환: 잿빛혓바닥 - 퀘스트 완료"] = {
192275,
},
["혈액 견본 채취"] = {
192276,
},
["허수아비 잠복 종료"] = {
192277,
},
["구조물 안정기 존재 시험용"] = {
192279,
},
["콜티라 소환"] = {
192285,
192286,
192290,
},
["눈의 향연"] = {
192287,
192333,
},
["죽음의 기사 추종자 소환"] = {
192292,
},
["순간이동: 초상화실"] = {
192293,
},
["무작위 구조물 폭발"] = {
192294,
},
["구조물 폭발"] = {
192296,
},
["아쉴디르 소환 유지"] = {
192299,
192471,
},
["허수아비 잠복 (2차 효과)"] = {
192302,
},
["아쉴디르 생성 해제"] = {
192308,
},
["7.0 Dalaran - Apply Reaction Advert to Player"] = {
192309,
},
["맹독의 칼날"] = {
192310,
1307348,
},
["견본 배달"] = {
192313,
192314,
},
["어둠으로 사라지기"] = {
192323,
},
["균형 잡힌 칼날"] = {
192326,
201470,
},
["추종자: 나즈그림"] = {
192332,
},
["독소 추출"] = {
192334,
},
["일반 - 타이머 오라 - 지점부터의 지속시간 (초 단위로 덮어쓰기)"] = {
192338,
},
["Ping Test"] = {
192339,
},
["추종자: 타사리안"] = {
192341,
},
["그림자 방랑자"] = {
192345,
},
["일급 암살자"] = {
192349,
255989,
256735,
470676,
},
["영혼 수확기 - 영혼 흡수"] = {
192352,
},
["로르나 비행 경로 소환 1레벨"] = {
192354,
},
["에반 오쉬버스 소환"] = {
192356,
},
["타락한 씨앗"] = {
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
["고원 접근"] = {
192363,
213725,
},
["로르나 비행 경로 소환 2레벨"] = {
192364,
},
["로르나 비행 경로 소환 3 레벨"] = {
192368,
},
["나바로그 도착 순간이동"] = {
192369,
},
["물건 끌기"] = {
192374,
},
["폭발 신호"] = {
192375,
222056,
},
["맹독 칼"] = {
192376,
291355,
},
["애디 경험치 막대"] = {
192381,
195742,
197877,
},
["살상 충동"] = {
192384,
242164,
},
["추종자 획득"] = {
192385,
192386,
},
["심연의 저주"] = {
192388,
217146,
},
["Kill Credit: Level Up Journeyman"] = {
192396,
},
["애디 장인 변신"] = {
192397,
},
["악의 결속"] = {
192399,
},
["역병 표본 채취 중"] = {
192408,
},
["술래잡기"] = {
192409,
},
["장식 - 쥐 먹기 감정표현 - EJL"] = {
192416,
},
["장식 - 바닥에 앉기"] = {
192417,
},
["어둠의 질주"] = {
192422,
},
["독의 쇄도"] = {
192424,
},
["소환 - 카론의 열쇠 - 영혼 풀어주기: 저주받은 크발디르"] = {
192426,
192429,
},
["술래 표시"] = {
192430,
},
["카론의 열쇠 소환 해제"] = {
192435,
},
["전쟁광 도전자 소환"] = {
192443,
192466,
},
["오염된 단검"] = {
192445,
192469,
},
["순간이동: 발샤라"] = {
192446,
},
["음침한 의지"] = {
192447,
},
["강철 심장"] = {
192450,
369684,
391395,
},
["근육 강화"] = {
192453,
},
["오염된 단검 제거"] = {
192456,
},
["핏줄 분쇄자"] = {
192457,
},
["혈우병"] = {
192460,
391477,
391481,
},
["완전한 부패"] = {
192464,
},
["순간이동: 하늘불꽃호"] = {
192465,
},
["전쟁용사 오로 호위"] = {
192467,
192727,
205051,
},
["다르그룰의 탈출"] = {
192468,
},
["순간이동: 어둠의 여왕의 함대"] = {
192477,
},
["시험용 물체"] = {
192478,
},
["의식 준비"] = {
192482,
459296,
},
["지옥 전환"] = {
192484,
},
["영혼의 조각 소환"] = {
192487,
192490,
},
["영혼의 조각 소환 유지"] = {
192488,
192491,
},
["증류된 추출물 수집"] = {
192494,
},
["증류된 추출물 운반"] = {
192496,
},
["오딘의 구슬을 들고 있음"] = {
192498,
},
["추출물 던지기"] = {
192499,
},
["사슬 신호"] = {
192500,
},
["의지의 조각 취소"] = {
192509,
368978,
},
["힘의 조각 취소"] = {
192510,
},
["용기의 조각 취소"] = {
192512,
},
["역병 걸림"] = {
192513,
203315,
343652,
400163,
},
["춤추는 어둠"] = {
192514,
},
["아쉴디르 소환 유지 취소"] = {
192518,
192684,
},
["마법의 뒤안길 쓰레기 재활용"] = {
192528,
},
["장식 - 곰 휘둘러치기"] = {
192531,
},
["땅벌레 생성"] = {
192532,
192534,
204137,
},
["저주 해제 중"] = {
192533,
},
["고치기"] = {
192535,
290637,
407304,
445540,
446784,
473148,
},
["뼈파괴자"] = {
192538,
211936,
211941,
269188,
1220869,
},
["발키르 타기"] = {
192541,
},
["흡혈 송곳니"] = {
192542,
192543,
192544,
208793,
208794,
208795,
238686,
238687,
},
["할로윈 축제 하늘상자"] = {
192556,
},
["덜그럭거리는 뼈"] = {
192557,
274036,
},
["해골 분쇄"] = {
192558,
225062,
1239575,
},
["알트루이스 풀어주기: 확인"] = {
192560,
},
["썩어가는 간수 신호"] = {
192564,
},
["끝없는 갈증"] = {
192567,
210081,
216019,
326982,
333119,
},
["지옥의 아귀"] = {
192570,
},
["Animation Test - ArtDualLoop"] = {
192576,
},
["에이그윈의 힘"] = {
192581,
193779,
211002,
},
["심문관 광선"] = {
192596,
192597,
},
["추출물 재적용"] = {
192599,
},
["더 늦기 전에: 비통의 첨탑 - 지역 트리거"] = {
192604,
},
["대화: 일리단의 방 도착"] = {
192605,
},
["아쉴디르 대화 트리거"] = {
192606,
},
["발키르 주기적"] = {
192616,
},
["거대한 폭우"] = {
192620,
},
["화산 쇄설암"] = {
192621,
248604,
},
["라덴의 분노"] = {
192623,
192624,
},
["대화: 전투 A"] = {
192626,
},
["대화: 전투 B"] = {
192627,
},
["대화: 전투 C"] = {
192628,
},
["화산 지옥불"] = {
192630,
205532,
},
["밀려드는 물길"] = {
192632,
314150,
314152,
},
["처치 점수 = 저주받은 브리쿨"] = {
192634,
},
["비프로스트"] = {
192635,
215634,
},
["폭풍 맹타"] = {
192636,
},
["구더기 포획"] = {
192638,
},
["잡힌 구더기"] = {
192639,
},
["소멸석 시험용 대화"] = {
192650,
},
["팔보호구 폭발"] = {
192655,
},
["강화된 베기"] = {
192658,
194528,
},
["의회 승인"] = {
192659,
},
["의회 대화"] = {
192662,
},
["대화: 논쟁"] = {
192663,
},
["더 늦기 전에: 지옥 광선"] = {
192664,
196652,
196653,
196654,
},
["군단 아이기스"] = {
192665,
221754,
},
["헬하임 떠나기 효과"] = {
192668,
},
["헬하임 탈출 순간이동"] = {
192669,
192670,
192671,
192672,
},
["신비한 뇌우"] = {
192673,
192679,
192680,
192681,
193014,
304170,
304171,
},
["공중부양 탈출"] = {
192676,
},
["지옥 군주 차원문"] = {
192682,
},
["아쉴디르 달리기 트리거"] = {
192683,
},
["군단 퇴치 폭탄"] = {
192687,
},
["상호작용: 우리아"] = {
192690,
},
["발키라 비행"] = {
192699,
},
["영혼의 격류"] = {
192714,
},
["영혼의 격류 광선"] = {
192715,
},
["거절!"] = {
192724,
192725,
},
["잊혀진 지식의 두루마리"] = {
192730,
192731,
192748,
192749,
},
["투석기 공격 투척"] = {
192733,
},
["투석기 닫기"] = {
192734,
},
["발키르 생성"] = {
192735,
},
["대화: 노움 조종사 잡담"] = {
192738,
},
["심판의 웅덩이: \"선구자\" 영상 재생"] = {
192739,
},
["심판의 웅덩이: 이벤트 트리거"] = {
192740,
},
["그럴싸한 동물 위장복"] = {
192744,
194690,
194691,
194692,
194693,
},
["헬리아의 우리"] = {
192747,
},
["어둠에 가려짐"] = {
192750,
204461,
},
["드러남"] = {
192752,
216744,
332361,
359243,
386150,
413175,
},
["신호용 불꽃 (호드)"] = {
192755,
},
["대화: 카드가"] = {
192756,
},
["반투스 룬: 니센드라"] = {
208844,
},
["반투스 룬: 타락의 심장 일기노스"] = {
208845,
},
["반투스 룬: 악몽의 용"] = {
208846,
},
["반투스 룬: 자비우스"] = {
208847,
},
["반투스 룬: 엘레레스 렌퍼럴"] = {
208848,
},
["반투스 룬: 세나리우스"] = {
208849,
},
["반투스 룬: 스코르파이론"] = {
208850,
},
["반투스 룬: 시간 변형체"] = {
208851,
},
["반투스 룬: 트릴리악스"] = {
208852,
},
["반투스 룬: 마법검사 알루리엘"] = {
208853,
},
["반투스 룬: 티콘드리우스"] = {
208854,
},
["반투스 룬: 고위 식물학자 텔아른"] = {
208855,
},
["반투스 룬: 크로서스"] = {
208856,
},
["반투스 룬: 별 점술가 에트레우스"] = {
208857,
},
["반투스 룬: 대마법학자 엘리산드"] = {
208858,
},
["반투스 룬: 굴단"] = {
208859,
235167,
},
["야한 연애 소설 저작 도구"] = {
192804,
},
["문양: 유령 소실"] = {
219669,
},
["문양: 반짝임"] = {
219573,
},
["문양: 의식 상실"] = {
219693,
},
["문양: 짜릿한 학 번개"] = {
219513,
},
["문양: 유령 랩터"] = {
212631,
},
["문양: 항성의 섬광"] = {
212462,
},
["문양: 여왕"] = {
212642,
},
["문양: 지옥에 물든 영혼"] = {
219713,
},
["문양: 타오르는 불꽃"] = {
219831,
},
["문양: 황갈색 날개"] = {
220083,
220179,
},
["문양: 너덜너덜한 날개"] = {
220221,
220226,
},
["예언 카드"] = {
192854,
},
["소량 비전 소모품"] = {
192857,
},
["탈리스라 평판 - 작음"] = {
192858,
},
["암살당한 자의 피"] = {
192923,
192925,
},
["대량 비전 소모품"] = {
192926,
},
["거대한 비전 소모품"] = {
192927,
},
["훌른의 회상으로 순간이동"] = {
192934,
193751,
},
["다르그룰의 손아귀"] = {
192936,
195593,
195596,
195602,
},
["지옥 특화"] = {
192939,
234244,
},
["시체의 돌격"] = {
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
["제조법: 직업 문양"] = {
192962,
},
["의회 대화 - 퀘스트 수락"] = {
192965,
},
["벼락 대상"] = {
192966,
},
["원반 던지기"] = {
1299903,
},
["원반 돌려보내기"] = {
192982,
},
["화폐 추가"] = {
192983,
},
["화폐 제거"] = {
192994,
303866,
},
["훌른 회상: 탈것 소환"] = {
192995,
193750,
194244,
229448,
},
["붉은색 오라 - 자신"] = {
193000,
},
["7.0 Dalaran - Mammoth Parade Initialize - BJI"] = {
193003,
},
["제조법: 예언 카드"] = {
193005,
193386,
193527,
},
["간수의 감옥"] = {
193006,
203923,
},
["작살 발구르기"] = {
193718,
193719,
193722,
225478,
},
["꿰뚫기 돌진"] = {
193016,
193091,
194564,
452828,
452830,
454726,
},
["소멸석과 동화"] = {
193020,
},
["소멸석 도우미(보이지 않음)"] = {
193021,
},
["유물력 집중"] = {
193025,
},
["탈리스라 마나 공급"] = {
193044,
193123,
},
["탈리스라 강화"] = {
193126,
},
["기체 폭발"] = {
323661,
323664,
341695,
341696,
},
["제조법: 황갈색 날개 문양"] = {
193049,
},
["제조법: 지옥에 물든 영혼 문양"] = {
193050,
},
["폭풍 비룡 소환"] = {
193052,
},
["[DNT] 카메라 흔들기"] = {
193053,
199586,
},
["치유의 폭풍"] = {
193058,
},
["모래 언덕"] = {
193060,
193061,
193064,
193066,
},
["스랄 신호"] = {
193062,
193321,
1289576,
1289703,
},
["보호의 빛"] = {
193063,
},
["일반 탈것 내림 비행 지역 오라"] = {
193068,
},
["공허 방 정신집중"] = {
193071,
193084,
193087,
},
["다가오는 폭풍"] = {
193073,
470523,
},
["일반 순간이동 안전 지점"] = {
193074,
},
["일반 순간이동 비행/추락 시 플레이어를 안전 지점으로 오라"] = {
193076,
},
["유혈의 휩쓸기"] = {
193083,
193092,
},
["바릭의 의식 - 룬 확인"] = {
193086,
},
["최종 탈것 소환"] = {
193094,
},
["망치 떨어뜨리기"] = {
193100,
},
["TBC 시간여행 표시기"] = {
193101,
472067,
},
["WLK 시간여행 표시기"] = {
193102,
472068,
},
["Max-Level Quest Event Marker"] = {
193103,
},
["연습 전투 이벤트 퀘스트 표시기"] = {
193104,
},
["Dungeon Event Quest Marker"] = {
193105,
},
["전장 이벤트 퀘스트 표시기"] = {
193106,
},
["애완동물 대전 이벤트 퀘스트 표시기"] = {
193107,
196645,
},
["강력한 소용돌이의 근원"] = {
193114,
},
["빛 탐색"] = {
193116,
193117,
},
["다라히르 소환"] = {
193122,
},
["수호물 파괴"] = {
193124,
1229017,
1229018,
1229019,
1229020,
1229021,
},
["실그린 마나 공급"] = {
193129,
},
["감독관 펠로락스 생성"] = {
193131,
},
["실그린 강화"] = {
193132,
},
["책망"] = {
193134,
},
["모그레인 소환"] = {
193136,
193137,
312788,
312789,
325912,
444248,
454393,
},
["석화된 타우렌"] = {
193139,
},
["주둔지 추종자: 대영주 다리온 모그레인"] = {
193140,
},
["주둔지 추종자: 타사리안"] = {
193141,
},
["주둔지 추종자: 콜티라 데스위버"] = {
193142,
},
["분노의 우상"] = {
193143,
193144,
200933,
273809,
},
["대담함"] = {
193145,
193146,
193151,
},
["Animation Test - ArtDualLoop - Sword + Shield"] = {
193156,
},
["빛의 회생"] = {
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
["늑대무리 수호자"] = {
193170,
},
["정기의 소용돌이 작렬"] = {
193172,
193197,
},
["광증"] = {
193173,
195290,
},
["처치 점수: 일리다리 죄수"] = {
193174,
},
["터보 돌진"] = {
193187,
193188,
},
["5% 점수"] = {
193191,
197885,
},
["컵 차기"] = {
193194,
193203,
},
["정신의 요새"] = {
193195,
},
["폭풍 전도체"] = {
329530,
1217092,
1223529,
},
["순간이동: 사제 공허 밖으로"] = {
193198,
},
["순간이동: 사제 공허"] = {
193199,
},
["플레이어 정기 작렬 강제 시전"] = {
193200,
},
["병영 파괴됨 텍스트"] = {
193201,
193204,
},
["말퓨리온 항거지 처치 점수"] = {
193202,
},
["티콘드리우스 처치 점수"] = {
193212,
232584,
232585,
},
["흡혈의 구"] = {
193213,
193249,
193320,
391517,
391519,
391527,
},
["크발디르 우리"] = {
204001,
204002,
204003,
},
["지옥피 컵"] = {
193217,
},
["달빛 시각효과"] = {
193218,
240200,
240977,
},
["에체로 허수아비"] = {
193220,
},
["전투검 장착"] = {
193228,
193780,
},
["Our Last Hope: On Abandon"] = {
193230,
},
["학의 튕겨내는 날갯짓"] = {
193231,
193232,
},
["피난민 대화"] = {
193246,
},
["Test State Spell"] = {
193247,
},
["학의 두루마리"] = {
193248,
193250,
},
["고지대로 이동 - 포기"] = {
193251,
},
["먹이 발견"] = {
193252,
251987,
},
["심각한 출혈"] = {
193261,
},
["점수 - 베시르 풀어주기"] = {
193262,
},
["자연의 추억"] = {
193264,
},
["변신 - 바다의 저주를 받은 창잡이"] = {
193266,
},
["속박 강타"] = {
193268,
193276,
209824,
},
["정수의 웅덩이 활성화"] = {
193269,
193277,
193278,
},
["벽 강타"] = {
193275,
205017,
209827,
},
["브리쿨의 강한 체력"] = {
193283,
},
["훌른 돌진 취소"] = {
193286,
},
["장식 - 알파 상태 10%"] = {
193288,
},
["안개 격퇴"] = {
193289,
},
["약초채집 일지"] = {
193290,
},
["에이트릴"] = {
193292,
193293,
193294,
211262,
211268,
},
["꿈잎사귀"] = {
193295,
193296,
193297,
211263,
211269,
},
["여우꽃"] = {
193298,
193299,
193300,
211085,
211264,
},
["피아른스카글"] = {
193301,
193302,
193303,
211098,
211266,
},
["별빛 장미"] = {
193304,
193305,
193306,
211100,
211267,
},
["지옥나물"] = {
193307,
193308,
193309,
211090,
211265,
},
["아비아나의 선물"] = {
193313,
296240,
},
["베시르 부르기"] = {
193328,
193329,
193330,
193336,
193341,
193342,
},
["분노 시나리오로 이동"] = {
193334,
193335,
232639,
232731,
232825,
},
["무자비한 정밀함"] = {
193357,
},
["대난투"] = {
193358,
315997,
1259469,
},
["진방위"] = {
193359,
},
["베시르 신호"] = {
193362,
},
["제조법: 잊혀진 지식의 두루마리"] = {
193363,
},
["접지 마나"] = {
193366,
},
["비전 보주 시각 효과"] = {
193369,
},
["어린 멀록과 협상"] = {
193370,
194133,
},
["심연의 외침"] = {
193375,
193376,
},
["Herbalism Trap - Aethril"] = {
193378,
},
["약초채집 함정 - 꿈잎사귀 (건강)"] = {
193379,
},
["약초채집 함정 - 꿈잎사귀 (악몽)"] = {
193380,
},
["약초채집 함정 - 여우꽃"] = {
193381,
},
["약초채집 함정 - 피아른스카글"] = {
193382,
},
["약초채집 함정 - 별빛 장미"] = {
193383,
},
["약초채집 함정 - 지옥나물"] = {
193384,
},
["쐐기돌: 퀘스트 완료 - 탈태 장면 재생"] = {
193387,
},
["거울 제거"] = {
193389,
},
["좌회전 시작"] = {
193390,
},
["우회전 시작"] = {
193391,
},
["조그만 불길"] = {
193401,
},
["대상 활성화 - 개인화"] = {
193405,
},
["잠 못 드는 선조 소환"] = {
193410,
},
["플레이어 올가미 시각 효과"] = {
193413,
},
["유령 상태 V2 (파란색)"] = {
193414,
},
["약초채집 기법: 에이트릴 (1 등급)"] = {
193415,
},
["약초채집 기법: 에이트릴 (2 등급)"] = {
193416,
},
["약초채집 기법: 에이트릴 (3 등급)"] = {
193417,
},
["약초채집 기법: 꿈잎사귀 (1 등급)"] = {
193418,
},
["약초채집 기법: 꿈잎사귀 (2 등급)"] = {
193419,
},
["약초채집 기법: 꿈잎사귀 (3 등급)"] = {
193420,
},
["약초채집 기법: 여우꽃 (1 등급)"] = {
193421,
},
["약초채집 기법: 여우꽃 (2 등급)"] = {
193422,
},
["약초채집 기법: 여우꽃 (3 등급)"] = {
193423,
},
["약초채집 기법: 피아른스카글 (1 등급)"] = {
193424,
},
["약초채집 기법: 피아른스카글 (2 등급)"] = {
193425,
},
["약초채집 기법: 피아른스카글 (3 등급)"] = {
193426,
},
["약초채집 기법: 별빛 장미 (1 등급)"] = {
193427,
},
["약초채집 기법: 별빛 장미 (2 등급)"] = {
193428,
},
["약초채집 기법: 별빛 장미 (3 등급)"] = {
193429,
},
["약초채집 기법: 지옥나물 (1 등급)"] = {
193430,
},
["약초채집 기법: 지옥나물 (2 등급)"] = {
193431,
},
["약초채집 기법: 지옥나물 (3 등급)"] = {
193432,
},
["변태"] = {
193435,
193803,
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
["에체로 소환"] = {
193436,
193437,
},
["이세라의 몰락 처치 점수"] = {
193441,
193519,
},
["공기 방울 지역 트리거"] = {
193447,
},
["Shaman Events Debug"] = {
193450,
},
["군단의 시선"] = {
230152,
},
["에체로의 휘감기"] = {
193464,
},
["모형"] = {
193467,
},
["특화: 저격 훈련"] = {
193468,
},
["공허의 영원한 부름"] = {
193470,
336216,
344751,
344753,
},
["용병 계약"] = {
193472,
193475,
1246360,
1246361,
1248320,
},
["나는 둠해머다"] = {
193474,
},
["제조법: 군단의 다크문 카드"] = {
193479,
},
["왕 토르에게 도전"] = {
193481,
},
["왕 라눌프에게 도전"] = {
193482,
},
["왕 비요른에게 도전"] = {
193483,
},
["왕 할도르에게 도전"] = {
193484,
},
["폭풍 조율"] = {
193491,
197150,
197153,
211882,
},
["OLD - 부서진 해변으로 날아가기"] = {
193492,
},
["파스니르의 복수"] = {
193495,
},
["밀려드는 파도"] = {
193497,
201977,
201981,
264820,
264825,
268690,
268691,
270892,
},
["파스니르의 복수 발동"] = {
193498,
},
["상대 진영으로 아쉬란 대기열에 등록"] = {
193499,
},
["자신 피해 20%"] = {
193500,
},
["발할라로 돌아가기"] = {
193501,
},
["둠해머 진동 시각효과"] = {
193503,
},
["베시르 착지 트리거"] = {
193504,
},
["지옥 폭격"] = {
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
["뾰족한 조각"] = {
193508,
193509,
193511,
193999,
228834,
},
["발라리아르 유령 시각효과"] = {
193515,
},
["토르구스 소환"] = {
193516,
193699,
},
["하비 변신"] = {
193518,
230410,
},
["시작: 악마사냥꾼 - 장면 재생"] = {
193525,
},
["타릴론 소환"] = {
193528,
},
["죽은 나무"] = {
193529,
},
["야생의 상"] = {
193530,
},
["심오한 책략"] = {
193531,
},
["꾸준한 집중"] = {
193533,
193534,
},
["제조법: 야한 연애 소설"] = {
193542,
},
["둠해머 접근 오라"] = {
193544,
},
["강철 위장"] = {
193546,
},
["핏빛토템 전쟁 마구 시각 효과"] = {
193551,
},
["나이트폴른 소환"] = {
193560,
193561,
},
["악몽 덩굴손 소환"] = {
193562,
},
["무거운 물고기"] = {
193563,
},
["여우꽃 조각"] = {
193567,
193568,
193569,
193570,
},
["도발당함!"] = {
193571,
},
["광포한 여우 소환"] = {
193573,
},
["생선 꿰기"] = {
193576,
193577,
227837,
},
["프란시스 서베이컨의 지시서"] = {
193586,
},
["순간이동: 수라마르 도입부"] = {
193590,
},
["하비 신호"] = {
193593,
},
["대마법사 소환 2"] = {
193602,
},
["비전 보호막 시각효과"] = {
193606,
},
["이중 타격"] = {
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
1294571,
1294572,
1302194,
},
["지옥 씨앗"] = {
193612,
193613,
193615,
},
["비전 절차 촉진"] = {
193618,
},
["빌 스피어셰이커의 지시서"] = {
193621,
},
["카즈고로스의 망치"] = {
193622,
194984,
194985,
},
["그림자 놀이"] = {
193623,
},
["과도한 번개"] = {
193625,
},
["어둠속 여행"] = {
193630,
193634,
},
["용의 분노"] = {
193692,
193693,
193791,
193792,
193793,
193794,
250251,
375087,
},
["광포의 이빨"] = {
193639,
},
["정교한 계획"] = {
193640,
193641,
},
["암흑 속에서"] = {
193642,
},
["정신 분쇄"] = {
193643,
},
["고통 속으로"] = {
193644,
},
["Test Spell 2"] = {
193646,
},
["광기의 생각"] = {
193647,
},
["장식 - 기절"] = {
193649,
193650,
},
["후방 돌진 시험용"] = {
193653,
},
["비통의 불꽃"] = {
193661,
193708,
201149,
207510,
},
["독수리 저주"] = {
193666,
},
["노 젓기"] = {
193667,
202034,
217888,
274493,
288893,
288908,
},
["흉포한 칼날"] = {
193668,
},
["기초 차원 이동"] = {
193671,
193672,
193673,
193674,
193675,
193676,
193677,
},
["저주받은 로크"] = {
193670,
},
["후방 돌진 시험용 B"] = {
193678,
},
["악령"] = {
193681,
},
["감시자의 안개"] = {
193684,
},
["이세라의 몰락 위상 2에서 3까지 장면 재생"] = {
193685,
},
["너덜너덜한 상처"] = {
193686,
400941,
},
["담즙 숨결"] = {
228851,
},
["독성 오물"] = {
1319270,
},
["일반 순간이동 비행/추락 시 플레이어를 안전 지점으로 오라 (드레노어)"] = {
193690,
},
["일반 순간이동 안전 지점 (드레노어)"] = {
193691,
},
["쾅!"] = {
236945,
419840,
419841,
},
["마녀의 저주"] = {
263352,
},
["신성의 기원"] = {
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
["전사 연맹 결성 장면"] = {
193709,
},
["취소/완료 장면 - 연맹 결성"] = {
193711,
},
["이글거리는 지옥핵"] = {
193714,
241201,
},
["영구 죽은 척하기 (죽음, 추적 불가, 면역, 불탐 시각효과 - 지옥)"] = {
193723,
},
["참선 여행"] = {
193724,
193733,
},
["소리"] = {
193726,
237731,
334416,
},
["영구 죽은 척하기 (죽음, 추적 불가, 면역, 불탐 시각효과 - 지옥 불길)"] = {
193742,
},
["아그라마르의 아이기스"] = {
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
["둠해머 회수 중"] = {
193745,
193746,
193747,
},
["제조법: 너덜너덜한 날개 문양"] = {
193748,
},
["관문: 지옥 망치호"] = {
203582,
},
["꿈길걸음"] = {
204874,
},
["독수리 영혼 부르기"] = {
193756,
194058,
194059,
194060,
205362,
},
["나루의 이동하는 빛"] = {
205041,
},
["귀환 의식"] = {
205573,
},
["순간이동: 수호자의 전당"] = {
204287,
},
["오염된 칼날"] = {
193760,
},
["탈출 지점"] = {
193761,
202535,
},
["분노 확장"] = {
193763,
},
["마그나의 시선"] = {
193764,
},
["불꽃 폭풍"] = {
193766,
419668,
},
["Cosmetic - Spell Visuals Test"] = {
193771,
},
["뿌리 견본 채취"] = {
193775,
},
["견본 추출"] = {
193776,
},
["군단 건물 파괴"] = {
193782,
},
["에이트릴 성장"] = {
193784,
193809,
},
["꿈잎사귀 성장"] = {
193785,
193810,
},
["여우꽃 성장"] = {
193787,
193811,
},
["피아른스카글 성장"] = {
193788,
193812,
},
["별빛 장미 성장"] = {
193789,
193813,
},
["지옥나물 성장"] = {
193790,
193814,
},
["씨앗 뿌리기"] = {
193802,
196226,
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
["최근 아쉬란을 떠남"] = {
193816,
},
["라그나로크"] = {
193845,
},
["지옥불정령"] = {
193833,
},
["멀록 무기"] = {
193834,
},
["잃어버린 시간"] = {
193838,
},
["문신 새기기"] = {
193839,
},
["실의의 광기"] = {
193843,
},
["맥주 뿌리기"] = {
193851,
},
["나누기"] = {
193852,
},
["뼈예언자 잉크"] = {
193854,
},
["그릇 차기"] = {
193856,
209991,
},
["이오나의 은총"] = {
193859,
193871,
193873,
},
["엘룬의 신성한 은총"] = {
193860,
},
["빛바랜 은총"] = {
193867,
},
["순간이동 들어가기"] = {
193869,
},
["룬새김 문신"] = {
193872,
},
["마법 해제"] = {
193874,
},
["민첩한 정신"] = {
193877,
195305,
213540,
213546,
213549,
213552,
213555,
},
["개전"] = {
193878,
213539,
213541,
213547,
213550,
213553,
213556,
225596,
},
["생각의 흐름"] = {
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
["노르간논의 원반"] = {
252516,
},
["지속 효과"] = {
193891,
},
["복제된 그림자"] = {
193892,
193893,
193894,
193895,
197701,
209233,
209234,
209235,
227652,
227653,
227654,
249073,
},
["다시 태어난 악마"] = {
193897,
},
["사냥꾼 야수 소환 - 초원타조"] = {
193917,
},
["마지막 제의: 킬제덴 기본 효과"] = {
193920,
},
["비전 파수기"] = {
193931,
193932,
193934,
193935,
193936,
401088,
},
["관통의 파편"] = {
193941,
},
["훌른 회상: 에체로 발견"] = {
193946,
},
["멀록 바이킹"] = {
193947,
193948,
193949,
193950,
},
["가시 돋친 타액"] = {
193951,
275113,
},
["가시 돋친 거미줄"] = {
193953,
193956,
215023,
260044,
454311,
},
["곰"] = {
193954,
1266182,
},
["브리쿨 장난감 배 충돌"] = {
193957,
},
["잊혀진 역사"] = {
193959,
},
["브리쿨 병기"] = {
193965,
193971,
193974,
},
["용병 변신"] = {
193970,
},
["티탄의 탈진"] = {
193972,
},
["스코발드 도입부 대화"] = {
193975,
201938,
},
["불 효과"] = {
193981,
392736,
},
["다가오는 폭풍 1"] = {
193982,
},
["장식 - 정신 집중 - 구속된 영혼 광선"] = {
193990,
},
["힘의 철회"] = {
193996,
},
["잡아당기기"] = {
193997,
193998,
394034,
423199,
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
["다가오는 그림자"] = {
194002,
232664,
},
["Test for the Aegis"] = {
194008,
},
["Test for Aegis"] = {
194009,
},
["추적자의 안내서"] = {
194013,
},
["유령 상태 V2 (파란색 우두머리)"] = {
194014,
},
["아이기스 가졌었음"] = {
194015,
},
["공허의 타락"] = {
194016,
316821,
316822,
464919,
471002,
471024,
1256268,
},
["강인한 정신"] = {
194018,
194022,
352282,
377065,
377066,
},
["폭풍 전야 점수"] = {
194020,
},
["암흑 속에서 번창하리라"] = {
194024,
},
["사악한 생각"] = {
194026,
},
["카인 풀어주기: 총괄"] = {
194029,
},
["Attachment Test"] = {
194045,
},
["날쌘 유령 라일라크"] = {
194046,
},
["탈리스라의 화살"] = {
194047,
},
["이글거리는 비전"] = {
194049,
237253,
},
["죽음의 광기"] = {
194053,
},
["추적자의 시야"] = {
194054,
},
["탈리스라의 화살 세례"] = {
194055,
195220,
195235,
},
["소지품 꾸리기"] = {
194057,
},
["부근 순록 신호"] = {
194061,
},
["순록 부르기"] = {
194062,
},
["불에 탄 시체"] = {
194072,
251596,
},
["지옥덩굴"] = {
194073,
211833,
216689,
218157,
232128,
232129,
232130,
247267,
},
["중력"] = {
194081,
1227548,
1228525,
1261173,
1261174,
1273103,
1273105,
},
["장식 - 크발디르 안개 보호막"] = {
194087,
},
["그림자 해방"] = {
194093,
377814,
},
["훌른 처치 중첩"] = {
194094,
},
["지옥 대폭발"] = {
194100,
},
["스카이혼 전쟁 마구 시각 효과"] = {
194109,
},
["폭풍의 선물"] = {
194110,
},
["아이기스는 내 것이다!"] = {
194112,
},
["훌른 회상: 훌른 에체로 점수"] = {
194115,
},
["잿불마녀 위상"] = {
194117,
},
["광포한 꿰뚫기"] = {
194118,
},
["7.0 Dalaran - Shoe Shiner Disappear"] = {
194127,
},
["폭풍소환사 마일라"] = {
194134,
194212,
218153,
},
["마일라 탈것 및 대지의 보호막 확인 오라"] = {
194135,
},
["혼란의 발구르기"] = {
194136,
194138,
194139,
},
["갈고리 밧줄 던지기"] = {
194137,
},
["지옥석 파괴 이벤트"] = {
194141,
},
["군단 홀로그램"] = {
194150,
},
["수호자 등장"] = {
194159,
},
["돌껍질 가죽"] = {
194161,
194162,
194163,
},
["폭풍비늘"] = {
194164,
194165,
194166,
},
["지옥가죽"] = {
194167,
194168,
194169,
},
["무두질 일지"] = {
194174,
},
["홀로그램 소환"] = {
194177,
231698,
},
["수호자 부르기"] = {
194178,
},
["광기의 구슬"] = {
194179,
194182,
194200,
194225,
194230,
},
["폭풍 전야 - 포기"] = {
194181,
197174,
197175,
},
["마일라의 용암 토템"] = {
194183,
},
["끔찍한 이빨"] = {
194184,
},
["깜짝 놀랄 일"] = {
194195,
},
["전쟁검 획득"] = {
194198,
194199,
194201,
},
["6TD_Web_B03 상태"] = {
194204,
},
["이세라의 몰락"] = {
194213,
232602,
298921,
},
["공간의 낫"] = {
194666,
198580,
205330,
227038,
},
["자유 사격"] = {
194224,
},
["잃어버린 시간의 거울"] = {
194233,
},
["재점화 과열"] = {
194234,
},
["다차원 거울"] = {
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
["화염 파열 망상"] = {
194239,
},
["아비아쉬 소환"] = {
194255,
194256,
194359,
198214,
198216,
283259,
283264,
},
["라산 스카이혼 소환"] = {
194258,
},
["구속된 종복"] = {
194260,
},
["마녀여왕 - 제거"] = {
194263,
},
["코도 포획"] = {
194264,
194271,
},
["시포리움 폭발 막대"] = {
194267,
194299,
194302,
194303,
194336,
194337,
},
["비틀린 고통"] = {
194273,
194274,
},
["와이번 손도끼 던지기"] = {
194275,
},
["마름쇠 덫"] = {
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
["여사제 드리아나 소환"] = {
194285,
},
["처벌의 징표"] = {
194296,
},
["도끼 충격"] = {
194300,
},
["야수의 노여움"] = {
194306,
256971,
256986,
},
["커다란 화염구"] = {
194313,
},
["영원히 타오르는 작열"] = {
194314,
},
["작열의 갑옷"] = {
194315,
},
["소작의 점멸"] = {
194318,
280015,
280173,
280177,
},
["끔찍한 숨결"] = {
231351,
},
["Test Periodc"] = {
194322,
},
["파편화"] = {
194344,
194345,
194381,
194847,
225482,
},
["숨바꼭질은 끝났다: 안광 01 [남성]"] = {
194326,
},
["발열의 주문"] = {
194331,
},
["1 침공 점수 획득"] = {
194338,
},
["다가오는 폭풍 2"] = {
194339,
},
["다가오는 폭풍 3"] = {
194340,
},
["다가오는 폭풍 4"] = {
194341,
},
["해체 중"] = {
194349,
206190,
237243,
248566,
248593,
248594,
248595,
251834,
253607,
271434,
272937,
1245653,
},
["게트순이 둠해머를 잡으려고 시도 - 장면"] = {
194353,
},
["플레임스카울 오라"] = {
194354,
},
["암흑의 행운"] = {
194356,
},
["화염의 화관"] = {
194360,
},
["돌봄"] = {
342614,
},
["장면 제거"] = {
194362,
228584,
},
["숨바꼭질은 끝났다: 안광 02"] = {
194366,
},
["숨바꼭질은 끝났다: 퀘스트 포기"] = {
194376,
},
["꿈 안개"] = {
194377,
},
["잃어버린 시간의 메아리"] = {
194380,
194391,
194671,
},
["지맥 친화"] = {
194383,
},
["주입 중"] = {
194390,
238431,
315453,
326968,
326983,
329331,
329334,
359575,
359708,
373798,
},
["코브라의 길"] = {
194397,
},
["부패하는 뿌리"] = {
373897,
},
["독액 코브라"] = {
194407,
197140,
237838,
257891,
},
["데스윙 불타는 유령 시각효과"] = {
194413,
},
["수라마르 영상"] = {
194415,
298925,
},
["세일라나 주입"] = {
194419,
},
["Skull Artifact Visual"] = {
194428,
},
["수액에 덮임!"] = {
194440,
257707,
453243,
453254,
453426,
},
["비늘의 환영"] = {
194448,
},
["지옥 분사"] = {
194452,
418034,
1253811,
},
["분산 폭탄"] = {
194457,
},
["불사조의 의지"] = {
194462,
},
["요양"] = {
194465,
194507,
},
["차원문 이동"] = {
194471,
194474,
194477,
194479,
385938,
386435,
392960,
},
["훌른 회상으로부터 순간이동"] = {
194472,
194587,
229449,
231726,
},
["지옥불 회전베기"] = {
194473,
239166,
},
["신성 룬"] = {
194476,
},
["붕대 던지기"] = {
194478,
},
["벨라미 강도 소환"] = {
194483,
},
["마일라 소환 강제"] = {
194485,
},
["휘감기는 불꽃"] = {
194486,
194493,
},
["창 도약"] = {
194489,
194490,
277495,
277496,
},
["강제 시전 - 휘감기는 불꽃"] = {
194494,
},
["스패너 투척"] = {
194498,
},
["사로잡힌 방패여전사"] = {
194499,
},
["파괴의 발구르기"] = {
194500,
225249,
313967,
},
["장막의 일격"] = {
226245,
226493,
},
["집중된 빛"] = {
339984,
1238436,
1238705,
1238712,
1241688,
1280061,
1281669,
},
["브리쿨의 의지"] = {
194524,
},
["무쇠 드워프의 의지"] = {
194525,
},
["타운카의 의지"] = {
194526,
},
["시험용 자물쇠"] = {
194530,
},
["사로잡힌 룬조각사"] = {
194532,
},
["고막이 부서지는 노래"] = {
194534,
263785,
},
["빛의 권능: 성역"] = {
194536,
194537,
},
["소금기 어린 빗물 소환"] = {
194540,
},
["지옥결속"] = {
194546,
226203,
233757,
233795,
235009,
236632,
1266762,
},
["왼쪽으로 이동"] = {
194549,
272081,
292057,
346940,
},
["오른쪽으로 이동"] = {
194550,
272082,
292058,
346938,
},
["자신을 지옥의 군주 죽음 위상으로 설정"] = {
194551,
},
["알폭탄 폭발"] = {
194555,
},
["불사조 알 소환"] = {
194556,
194567,
},
["박치기 전쟁광 소환"] = {
194563,
},
["사랑의 소파"] = {
194565,
194582,
},
["대화: 카드가와 사울팽"] = {
194566,
},
["주입 점수"] = {
194572,
217196,
},
["생명의 화염"] = {
194573,
},
["Item - Hourglass of Eternity Mirror Image"] = {
194577,
},
["맨손을 한손 무기로 대체"] = {
194580,
},
["아이템 - 영원의 모래시계 플레이어 강제 시전"] = {
194581,
},
["뼈 망치"] = {
194583,
},
["실탄 장전"] = {
194594,
194595,
371952,
474190,
},
["모르파엘의 광기"] = {
194596,
},
["원초적인 고문"] = {
194598,
},
["초보자의 솜씨: 사냥꾼 대면"] = {
194600,
},
["바다의 오염물"] = {
194602,
227937,
228102,
230268,
232375,
},
["영혼 없는 비명"] = {
194603,
194841,
},
["고뇌의 창"] = {
235923,
235932,
},
["난폭한 사격"] = {
194614,
},
["하피의 비명"] = {
194616,
},
["불길한 눈 창조"] = {
194620,
194621,
},
["Bug Testing - Tier Transition"] = {
194622,
},
["이벤트 보내기 - 여관 인사"] = {
194624,
},
["Beam TEST"] = {
194628,
},
["마나 흡수 축소"] = {
194634,
},
["아이템 - 영원의 모래시계 - 생성 귓속말"] = {
194635,
},
["북 3 연주, NPC 소환, 처치 점수"] = {
194647,
},
["아이템 - 영원의 모래시계 - 생성 해제 귓속말"] = {
194652,
},
["마나 흡수 축소 중첩"] = {
194654,
},
["유령의 분노"] = {
194663,
228611,
},
["영혼 여행"] = {
194669,
208158,
214530,
368054,
368071,
368793,
368812,
},
["죽음의 비명"] = {
194684,
248119,
},
["부정의 담즙"] = {
194686,
194687,
194688,
208044,
},
["전쟁가죽 손목띠"] = {
194695,
},
["전쟁가죽 허리띠"] = {
194696,
},
["전쟁가죽 어깨보호대"] = {
194697,
},
["전쟁가죽 바지"] = {
194698,
},
["전쟁가죽 가면"] = {
194699,
},
["전쟁가죽 장갑"] = {
194700,
},
["전쟁가죽 발보호구"] = {
194701,
},
["전쟁가죽 웃옷"] = {
194702,
},
["전투결속 완장"] = {
194735,
},
["전투결속 요대"] = {
194736,
},
["전투결속 어깨덮개"] = {
194737,
},
["전투결속 다리보호구"] = {
194738,
},
["전투결속 손장갑"] = {
194740,
},
["전투결속 갑옷"] = {
194742,
},
["가죽 애완동물 목줄"] = {
445569,
},
["묶인 물체에 일반 트리거 10"] = {
194802,
},
["북 2 연주, NPC 소환, 처치 점수"] = {
194804,
},
["북 1 연주, NPC 소환, 처치 점수"] = {
194805,
},
["임프 어미"] = {
194806,
},
["도안 목록: 부서진 섬 장화"] = {
194813,
},
["드렐라님 위스퍼윈드"] = {
194814,
194816,
205733,
205737,
205738,
},
["무두질 기법: 돌껍질 가죽 (1 등급)"] = {
194817,
},
["무두질 기법: 돌껍질 가죽 (2 등급)"] = {
194818,
},
["무두질 기법: 돌껍질 가죽 (3 등급)"] = {
194819,
},
["무두질 기법: 폭풍비늘 (1 등급)"] = {
194820,
},
["무두질 기법: 폭풍비늘 (2 등급)"] = {
194821,
},
["무두질 기법: 폭풍비늘 (3 등급)"] = {
194822,
},
["무두질 기법: 지옥가죽 (1 등급)"] = {
194823,
},
["무두질 기법: 지옥가죽 (2 등급)"] = {
194824,
},
["무두질 기법: 지옥가죽 (3 등급)"] = {
194825,
},
["무두질 기법: 깨지지 않은 이빨"] = {
194826,
},
["무두질 기법: 깨지지 않은 발톱"] = {
194827,
},
["무두질 기법: 군단 도축"] = {
194828,
},
["무두질 기법: 군단 내장 제거"] = {
194829,
},
["도안: 전쟁가죽 웃옷"] = {
194830,
},
["Test Legion Creep"] = {
194838,
},
["뼈폭풍"] = {
264700,
273384,
300667,
315178,
315180,
315543,
320196,
320197,
331223,
331224,
332567,
400413,
1305698,
1305699,
1305764,
1305765,
},
["시나리오 시작"] = {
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
319964,
341823,
389597,
389621,
397735,
401289,
405490,
412898,
434492,
1293798,
},
["용불꽃 수류탄"] = {
194855,
},
["주위 곰 신호"] = {
194857,
},
["도안 목록: 전쟁가죽 방어구"] = {
194862,
},
["도약!"] = {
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
1236831,
1238951,
1239382,
},
["마나 흡수 제어기"] = {
194869,
},
["리스틴 대화 01"] = {
194876,
},
["Test Legion Spike"] = {
194877,
},
["거머리"] = {
194888,
},
["북 퀘스트를 위해 드로그바 소환"] = {
194889,
},
["도안: 전투결속 방어구"] = {
194891,
},
["도안: 전투결속 갑옷"] = {
194892,
},
["잉태 허수아비"] = {
194894,
},
["마비의 울부짖음"] = {
194896,
},
["북 3, NPC 2 소환"] = {
194897,
},
["도안 목록: 부서진 섬 투구"] = {
194898,
},
["지면 접근"] = {
194899,
},
["레벨 상승: 초급"] = {
194901,
},
["지옥 야수 소유"] = {
194903,
},
["북 3 연주, 드로그바 소환"] = {
194905,
},
["북 3 오라"] = {
194906,
},
["살을 에는 바람"] = {
314132,
314134,
},
["전염성 고름"] = {
220211,
},
["경비병 도발"] = {
194923,
194967,
194968,
},
["문 너머"] = {
194926,
},
["지옥 비밀: 선택 - 파멸/복수"] = {
194938,
},
["지옥 비밀: 파멸 전문화 선택"] = {
194939,
},
["지옥 비밀: 복수 전문화 선택"] = {
194940,
},
["해방된 권력"] = {
194947,
245058,
245061,
},
["도안: 전쟁가죽 어깨보호대"] = {
194948,
},
["도안 목록: 높은산 가죽세공"] = {
194952,
},
["겐이 공포근위병 도발 04"] = {
194954,
},
["겐이 공포근위병 도발 01"] = {
194955,
},
["레벨 상승: 수습"] = {
194957,
},
["도안 목록: 아즈스나 가죽세공"] = {
194959,
},
["영혼의 메아리"] = {
194969,
194981,
},
["레벨 상승: 숙련"] = {
194962,
},
["도안: 전투결속 어깨덮개"] = {
194965,
},
["북 2 연주, NPC 2 소환, 시전"] = {
194974,
},
["북 2 연주, NPC 3 소환"] = {
194975,
},
["도안: 전쟁가죽 웃옷 (2 등급)"] = {
194976,
},
["전투의 고함"] = {
194980,
},
["북 1 연주, NPC 2 소환"] = {
194989,
},
["지옥 덫"] = {
194990,
194991,
214735,
214806,
254943,
},
["일리다리와 파멸의 비밀: 알라리 가르침"] = {
194996,
},
["도안 목록: 고급 높은산 가죽세공"] = {
194997,
},
["Quest Complete: Exorcism"] = {
195002,
},
["도안 목록: 고급 아즈스나 가죽세공"] = {
195003,
},
["2층으로 순간이동"] = {
195009,
},
["기 - 1층으로 순간이동"] = {
195010,
},
["3층으로 순간이동"] = {
195012,
},
["일리다리와 파멸의 비밀: 시아나 가르침"] = {
195019,
},
["일리다리와 파멸의 비밀: 카인 가르침"] = {
195020,
},
["일리다리와 파멸의 비밀: 코르바스 가르침"] = {
195021,
},
["일리다리와 파멸의 비밀: 만네스렐 가르침"] = {
195022,
},
["시간 봉인"] = {
195023,
},
["마일라의 승천"] = {
195026,
},
["회수하는 중"] = {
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
["벌목기 조종사"] = {
195029,
},
["저항의 일격"] = {
195031,
195033,
195035,
195036,
195038,
224473,
231448,
255461,
260040,
},
["방사선 수치"] = {
195034,
},
["지닌 소환"] = {
195044,
195045,
},
["끔찍한 갈퀴 발톱"] = {
195047,
},
["나바로그 퇴장 순간이동"] = {
195048,
},
["빛줄기 시선"] = {
195058,
195061,
235826,
235828,
},
["점액풀 트리거"] = {
195053,
206943,
},
["점액풀 신호"] = {
195055,
},
["전투검의 부름"] = {
195057,
195151,
195154,
208338,
},
["정신 집중 - 헬리아가 힘을 부여한 전투검"] = {
195062,
},
["주베카 소환"] = {
195065,
195066,
},
["신펠 소환"] = {
195067,
195068,
},
["대지 고리회 통솔력 추정"] = {
195070,
},
["카인과 알트루이스 풀어주기"] = {
195075,
},
["대지 고리회"] = {
195078,
},
["노움 변신"] = {
195086,
},
["간호사 양의 인사"] = {
195089,
195090,
},
["산호 베기"] = {
195094,
},
["도안 목록: 전문 높은산 가죽세공"] = {
195098,
},
["정찰: 야영지로 돌아가기"] = {
195100,
},
["도안 목록: 전문 아즈스나 가죽세공"] = {
195101,
},
["수호자의 보관함 배치"] = {
195102,
},
["가시 껍질"] = {
195103,
219171,
298909,
298938,
},
["자비우스의 망령"] = {
195106,
208728,
209014,
},
["임시 던전 악몽 쉐이더"] = {
195110,
},
["망치의 환영"] = {
195111,
},
["희망의 환영"] = {
195117,
},
["카인에게 강제 일반 트리거"] = {
195124,
},
["알드라치의 낙인"] = {
195131,
},
["대지의 영혼 부르기"] = {
195132,
195134,
},
["니스카라의 침공: 퀘스트 포기"] = {
195133,
},
["에비시안 대화"] = {
195135,
},
["붉은 구름 소환"] = {
195136,
},
["돌어둠 소환"] = {
195144,
195145,
},
["하늘뿔 소환"] = {
195146,
195148,
},
["강물갈기의 부름"] = {
195149,
195150,
},
["폭격 중단: 일리다리 거점 악마 수호물 지역 트리거"] = {
195152,
},
["폭격 중단: 악마 수호물 방어 화살 01"] = {
195153,
},
["히포그리프 가죽 채집"] = {
195156,
},
["소용돌이치는 웅덩이"] = {
195167,
},
["재앙의 여파"] = {
195170,
202145,
},
["해적 모자"] = {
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
["사쉬즈타르 삼지창"] = {
195186,
},
["골수분쇄"] = {
195182,
290541,
316746,
},
["방어 장치"] = {
195189,
},
["방어 장치 활성화"] = {
195213,
196169,
200364,
204588,
},
["안대"] = {
195219,
284907,
1246980,
},
["퀘스트 시작 선택 1"] = {
195221,
},
["퀘스트 시작 선택 2"] = {
195223,
},
["퀘스트 시작 선택 3"] = {
195224,
},
["폭격 중단: 군단 파멸포 투사체 시각효과"] = {
195226,
},
["방 얼리기"] = {
195227,
198229,
},
["대마법사 소환 3"] = {
195228,
},
["영구 죽은 척하기 (불탐, 기절, 추적 불가, 면역)"] = {
195230,
},
["헬리아 등장"] = {
195231,
},
["거둔 영혼"] = {
195233,
},
["크기 증가 -90%"] = {
195239,
},
["날카로운 아가미"] = {
195240,
},
["도안: 불타는 고리"] = {
195241,
},
["가벼운 발걸음"] = {
195244,
199401,
199407,
1249434,
1249435,
},
["악마의 피지 조작, NPC 소환, 처치 점수"] = {
195246,
},
["이연타"] = {
195250,
219051,
},
["소용돌이치는 낫"] = {
195254,
196517,
},
["어머니의 무두질용 손칼"] = {
195260,
},
["바람오름"] = {
195263,
},
["죽음의 기술"] = {
195266,
},
["천 마리 학의 힘"] = {
195269,
},
["소용돌이로 들어가기"] = {
195271,
196756,
},
["막대 당기기"] = {
195273,
},
["몰아치는 열기"] = {
195283,
},
["코르바스 블러드쏜 소환"] = {
195286,
},
["카인 선퓨리 소환"] = {
195287,
222951,
},
["바람의 주먹"] = {
195291,
},
["죽음의 마수"] = {
391877,
391885,
},
["선한 업보"] = {
195295,
195312,
195318,
280195,
285594,
},
["거대한 소용돌이로 들어가기"] = {
195296,
},
["영혼 집중점"] = {
195298,
280197,
},
["힘 전달"] = {
195300,
195321,
395342,
},
["비전 투영"] = {
195301,
225212,
},
["소용돌이치는 물"] = {
453407,
465843,
},
["에라스무스 도약"] = {
195310,
},
["잠든 깃펜 상호작용, 처치 점수"] = {
195313,
},
["도안: 가죽 탈것 고삐"] = {
195314,
},
["얼음의 은총"] = {
195315,
},
["빙하기"] = {
195317,
},
["잠든 빗자루 상호작용, 처치 점수"] = {
195319,
},
["얼음 왕국의 은총"] = {
195322,
212378,
212416,
},
["궤도 폭격"] = {
195323,
217734,
217736,
222182,
},
["메마른 자 정화"] = {
195325,
197242,
},
["도안 목록: 악마 가죽세공"] = {
195326,
},
["약자의 수호자"] = {
195329,
195330,
},
["악마벼림"] = {
195333,
},
["잠든 초롱 상호작용, 처치 점수"] = {
195337,
},
["드루이드 퀘스트 완료, 처치 점수"] = {
195339,
},
["유물의 부름"] = {
195343,
},
["수정의 부름"] = {
195344,
},
["얼어붙은 핏줄"] = {
195345,
},
["사고의 명료함"] = {
195351,
},
["눈보라의 분노"] = {
195352,
1236323,
},
["알로디의 보호막"] = {
195354,
},
["마법사 연맹 결성"] = {
195356,
},
["선견자의 서약"] = {
195359,
381785,
381786,
},
["비행기 비행"] = {
195361,
},
["몰아치는 격노"] = {
195363,
197156,
391078,
451327,
},
["비행 취소"] = {
195364,
315408,
315409,
},
["지옥화염에 사티로스를 두고 떠나기, 처치 점수"] = {
195371,
},
["신전에 사티로스를 두고 떠나기, 처치 점수"] = {
195373,
},
["악마 비행 장면"] = {
195374,
},
["주기적 물거품"] = {
195375,
},
["물의 정령과 대화"] = {
195376,
},
["멀록에게 우호적인 머키"] = {
195382,
},
["부드러운 일격"] = {
195389,
},
["악마 생성"] = {
195390,
233240,
241409,
251298,
},
["창기사"] = {
195391,
214626,
},
["TH 대화 생성"] = {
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
["몰아치는 죽음"] = {
195399,
195403,
356335,
},
["어둠의 후퇴"] = {
196625,
},
["시합 뽐내기"] = {
195407,
},
["심장을 파고드는 한기"] = {
195448,
338325,
},
["도둑 엉겅퀴잎 시작 점수"] = {
195468,
},
["나는 작살입니다"] = {
195476,
},
["머키 탈것 내리기"] = {
195477,
231127,
},
["머키 탈것 내리기 조건"] = {
195478,
231161,
},
["활기와 원기"] = {
195483,
195488,
195497,
},
["의심쩍은 궤짝"] = {
195484,
},
["빌지워터 특제 폭탄"] = {
195502,
},
["막대 도약"] = {
195501,
},
["짧은 도화선"] = {
473115,
473117,
},
["날카로운 도끼"] = {
195506,
195508,
},
["부패한 상처"] = {
195507,
205631,
394845,
},
["침공의 시작: 글레이브 던지기"] = {
195514,
},
["사쉬즈타르 해마 타기"] = {
195527,
},
["질풍노도"] = {
195531,
195538,
},
["얼어붙은 태양"] = {
195532,
195533,
195536,
},
["흡혈 지옥박쥐 소환"] = {
195537,
},
["폭주 베기"] = {
195540,
},
["생명력 회복 (70%) 억제 지속효과 제거"] = {
195548,
},
["의회 소환 해제"] = {
195550,
196044,
199319,
},
["의회 재소환"] = {
195551,
196045,
196205,
},
["노분도 활동 중"] = {
195552,
},
["의회 신호"] = {
195553,
196042,
199318,
},
["약한 공포"] = {
195556,
},
["차원 필요조건"] = {
195557,
196043,
200488,
219076,
},
["궁극 심판의 망치"] = {
195558,
195583,
},
["내면의 소생"] = {
195559,
195606,
},
["화염 구름"] = {
195560,
195566,
},
["땅콩버터 젤리 샌드위치"] = {
195562,
},
["차원문 무너뜨리는 중"] = {
195570,
195572,
},
["소용돌이 안개"] = {
195576,
195577,
},
["악령의 창"] = {
195579,
},
["저주받은 창"] = {
195580,
},
["지옥니"] = {
195581,
},
["유령의 돌진"] = {
195582,
},
["이글거리는 맥주통"] = {
195586,
195598,
195603,
},
["검은 고드름"] = {
195600,
},
["용병 메달 밀어넣기"] = {
195607,
},
["Kill Credit: \"Bad Intentions\" Feathersong Quest Gossip"] = {
195612,
},
["아이템 - 휴대용 차원문 임프 소환"] = {
195613,
},
["사슬 방어구가 든 상자 생성"] = {
195614,
},
["검은 얼음"] = {
195615,
},
["용병 탈것"] = {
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
["훌른의 길 - 시작 신호"] = {
195623,
},
["영혼 여행 취소"] = {
195624,
256704,
},
["휴대용 악몽의 차원문 주기 효과"] = {
195626,
},
["기회"] = {
195627,
279876,
473192,
1254567,
},
["탑승자 떨어뜨리기"] = {
195628,
},
["교묘한 투사"] = {
195630,
},
["얄궂은 보물"] = {
195633,
},
["보물 함정용 폭죽"] = {
195634,
},
["다시 돌아오라"] = {
195639,
},
["먼지 등장"] = {
195642,
242050,
246559,
262758,
262845,
319737,
322346,
322910,
},
["투쟁의 거리 이벤트: 투쟁의 거리 이벤트 TH 경고 대화"] = {
195644,
},
["노분도 오라 취소"] = {
195648,
},
["끝없는 장난감 상자"] = {
195649,
},
["교차하는 바람"] = {
195650,
196061,
196062,
},
["수렴된 기억"] = {
195655,
},
["숨겨진 보물 종료"] = {
195663,
},
["관문 트리거"] = {
195670,
},
["높은 북 두드리기"] = {
195672,
206155,
206159,
},
["날카로운 뿔"] = {
195673,
},
["불시선 오큘루스 소환"] = {
195678,
},
["중간 북 두드리기"] = {
195681,
206156,
},
["낮은 북 두드리기"] = {
195685,
},
["더 낮은 북 두드리기"] = {
195686,
},
["더 낮은 북 오라"] = {
195687,
},
["낮은 북 오라"] = {
195689,
},
["중간 북 오라"] = {
195690,
},
["높은 북 오라"] = {
195691,
},
["북 뛰기 오라"] = {
195695,
195698,
},
["지옥 승천"] = {
195697,
195705,
},
["격노의 현신 소환"] = {
195700,
},
["동물 찾기"] = {
195702,
},
["동물 발견"] = {
195704,
},
["명예로운 메달"] = {
195710,
},
["로팔 리버하이드 소환"] = {
195711,
},
["Kill Credit: Level Up Expert"] = {
195713,
},
["야만의 후려갈기기"] = {
195724,
270121,
275086,
1303481,
1303488,
1303490,
},
["아이템 - 휴대용 차원문 임프 즉시 처치"] = {
195733,
},
["살게라스의 선택"] = {
195734,
195735,
197436,
},
["붉은 구름"] = {
195736,
},
["짙은 어둠 안개"] = {
195741,
},
["분홍색 광선"] = {
195743,
},
["대공 포격"] = {
195744,
},
["강물 갈기 전쟁 마구 시각 효과"] = {
195746,
},
["할레와 라이트윈드 소환"] = {
195749,
},
["가루 스톤테일 소환"] = {
195754,
},
["영원한 속박"] = {
195755,
},
["시신 조사"] = {
195759,
},
["티탄 원반"] = {
195762,
195763,
},
["래시온 대화"] = {
195766,
},
["티탄 보주 장식"] = {
195768,
},
["소용돌이 위력 감소"] = {
195769,
},
["지옥 속박"] = {
195772,
195773,
226351,
},
["달빛깃털의 기운"] = {
195775,
},
["한 맺힌 눈물"] = {
195786,
},
["주베카 신호"] = {
195785,
199213,
},
["북 1 시각효과 오라"] = {
195792,
},
["북 2 시각효과 오라"] = {
195796,
},
["북 3 시각효과 오라"] = {
195797,
},
["속삭이는 바람이 플레이어에게 대화 중"] = {
195798,
},
["거대한 지진"] = {
195801,
195827,
195828,
279736,
},
["달빛야수 깃털"] = {
195802,
},
["톨그룰 소환"] = {
195803,
},
["달빛야수 털갈이"] = {
195805,
},
["보석이 박힌 자물쇠따개"] = {
195881,
},
["달빛야수가 된 기분"] = {
195810,
},
["수집한 수정"] = {
195814,
},
["전신 발열"] = {
195816,
},
["지닌 신호"] = {
195817,
196041,
199209,
},
["지휘의 권좌: 제이스의 악마 수호물 지역 트리거"] = {
195821,
},
["빛으로 벼려낸 파수꾼"] = {
195822,
},
["Kill Credit: \"End of the Line\" Feathersong Quest Gossip"] = {
195825,
},
["일리다리 지역 트리거"] = {
195834,
},
["미사용 - 달빛깃털의 기운"] = {
195841,
},
["중심지 도입부 신호"] = {
195844,
},
["차원문 고삐"] = {
195847,
},
["유연한 하늘석"] = {
195850,
},
["유연한 소용돌이 사파이어"] = {
195854,
},
["보석 맞추기"] = {
195882,
},
["수다쟁이 수정"] = {
195883,
},
["음침한 안개"] = {
195886,
196026,
},
["탈리스라 전환 수호자 오라"] = {
195888,
228954,
},
["임무 지도"] = {
195894,
},
["피의 부름"] = {
195959,
203381,
203405,
203452,
273889,
273893,
274098,
274099,
274119,
274122,
},
["엘로시르 나뭇잎 길"] = {
195948,
},
["얼음 막이"] = {
195962,
},
["안개 은여우 지속효과"] = {
195974,
},
["대장장이 망치"] = {
195978,
389594,
},
["살얼음"] = {
195983,
201155,
},
["진정한 도적"] = {
196001,
},
["악마사냥꾼: 초기 주문"] = {
196002,
228520,
298915,
},
["The Invasion of Niskara: See phaseableMO Fel Hammer"] = {
196003,
},
["화염 바위 00"] = {
196012,
196014,
196016,
196018,
},
["화염 바위 01"] = {
196013,
196015,
196017,
196019,
},
["펠로멜로른 잡기"] = {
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
["신펠 신호"] = {
196040,
},
["페더송의 비약"] = {
196046,
},
["상호작용: 피올리크"] = {
196048,
203190,
},
["상호작용: 스토칼프르"] = {
196049,
203198,
},
["FOF 환영 복제"] = {
196050,
},
["FOF 허수아비 시각효과"] = {
196051,
},
["푸른용 비늘 생성"] = {
196054,
},
["이중 도약"] = {
196055,
371587,
396850,
396853,
404605,
404606,
},
["훌른 회상: 더 긴 의식 상실"] = {
196056,
},
["잡아 찢는 이빨"] = {
196064,
277075,
322965,
},
["도안: 전투결속 갑옷 (2 등급)"] = {
196065,
},
["벼랑가시 수집"] = {
196069,
},
["지옥사냥개"] = {
196075,
196077,
},
["영혼 부름"] = {
196078,
},
["심원의 영지로 이동"] = {
196083,
207282,
},
["정화의 힘"] = {
268286,
},
["켈다나스 쪽지 01~02"] = {
196091,
},
["켈다나스 쪽지 03"] = {
196092,
},
["돌어둠 동굴로 순간이동"] = {
196094,
196095,
},
["드로그바 가마솥 들고 있음"] = {
196096,
},
["고통의 몸부림"] = {
196102,
},
["전염"] = {
196105,
337959,
337961,
453096,
},
["아옳옳!"] = {
196107,
196108,
},
["뾰족뾰족한 집게발"] = {
196111,
},
["시나리오 완료 처치 점수"] = {
196116,
},
["일지 조사"] = {
196117,
},
["절단의 휩쓸기"] = {
196122,
275090,
},
["높은망치 강타"] = {
196130,
},
["천둥 북 원 점수"] = {
196132,
},
["세찬 해일"] = {
196133,
196135,
},
["용광로 공격"] = {
196134,
},
["불안정한 룬세공"] = {
196136,
},
["검은바위 파괴자"] = {
196138,
},
["실명의 모래"] = {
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
["파멸의 인도자 인식"] = {
196163,
196168,
196193,
196212,
196323,
196324,
},
["웅크리기 집중"] = {
196167,
},
["켈다나스의 기록 04"] = {
196172,
},
["켈다나스 쪽지 07"] = {
196173,
},
["켈다나스의 기록 08"] = {
196174,
},
["수호자 소환 - 탈드라니스"] = {
196176,
},
["수호자 소환 유지 - 탈드라니스"] = {
196177,
},
["황폐화 팔"] = {
196179,
},
["Testing the Metal - Kill Credit"] = {
196182,
},
["갑옷껍데기 파편"] = {
196183,
},
["조종 권한 차지"] = {
1220421,
1231305,
1232586,
},
["켈다나스의 기록 읽기"] = {
196185,
},
["피투성이 갈퀴발톱"] = {
196189,
239543,
239545,
},
["다리에서 뛰어내리기"] = {
196191,
},
["거짓 추방"] = {
196192,
},
["두들겨 패는 집게발"] = {
196201,
196203,
},
["시공의 균열"] = {
196204,
},
["재앙의 대가"] = {
196211,
},
["혼돈의 불안정성"] = {
196217,
},
["대화: 강물 갈기 피난민 001"] = {
196219,
},
["쇄도의 칼날"] = {
196220,
196221,
},
["잔류하는 불길"] = {
196227,
},
["영혼 탈취"] = {
196236,
},
["지휘의 왕좌"] = {
196235,
196288,
196404,
},
["자연의 치유력 연마"] = {
196240,
392378,
},
["대화: 핏빛토템 민간인 001"] = {
196241,
},
["정화 연마"] = {
196248,
390632,
393024,
},
["영혼 정화 연마"] = {
196250,
383016,
},
["고통의 여군주 소환"] = {
196251,
202726,
},
["잔혹수호병 소환"] = {
196252,
202728,
},
["불벼락"] = {
196258,
},
["이중 해독"] = {
196260,
},
["이벤트 보내기 - 목표 완료"] = {
196264,
199498,
200135,
200263,
},
["그하니르 인식"] = {
196265,
196266,
},
["사과 던지기"] = {
196267,
196268,
},
["어둠의 감응"] = {
196269,
},
["공포사냥개 연마"] = {
196272,
196275,
},
["파멸의 손"] = {
196283,
},
["어설픈 베기"] = {
196289,
},
["미친 듯이 날뛰는 폭풍"] = {
196296,
196298,
},
["악마 화살"] = {
196300,
403090,
},
["생명의 포식자"] = {
196301,
215165,
},
["대지의 강력함"] = {
196302,
},
["눈 파구시 경로"] = {
196303,
},
["영원한 투쟁"] = {
196304,
196305,
},
["4분의 3 부채꼴"] = {
196307,
},
["톱날 발톱"] = {
196313,
203578,
282444,
289560,
1244632,
1269908,
},
["수집가 소환"] = {
196315,
196405,
},
["작물 수확"] = {
196317,
},
["강하 충돌"] = {
196319,
},
["불사조 부활"] = {
328736,
453123,
},
["하늘빛질풍 진미"] = {
196328,
},
["암살자의 죽은 바실리스크 소환"] = {
196330,
},
["마그니 방문"] = {
196333,
},
["[임시] 마나 포탄"] = {
196334,
},
["비룡의 함성"] = {
196335,
},
["양초 친구 소환"] = {
196337,
},
["바다 걷기의 비약"] = {
196338,
196344,
206905,
},
["순간이동 종료"] = {
196340,
290763,
292712,
362201,
364414,
},
["치명적인 도약"] = {
196346,
196348,
196354,
197709,
198095,
198269,
203600,
},
["특별한 방문"] = {
196350,
},
["아이트리그 방문"] = {
196351,
},
["빛 속의 신뢰"] = {
196355,
196356,
},
["소리 내어 기원을"] = {
196358,
391186,
},
["정화의 해독"] = {
196365,
196369,
},
["채광 친구 소환"] = {
196367,
},
["유물 제단 경험치 증가"] = {
196374,
},
["제모한 돌껍질 모피"] = {
196375,
},
["무두질한 돌껍질 가죽"] = {
196379,
},
["바실리스크 견인줄"] = {
196380,
},
["비전 반발력"] = {
196381,
},
["돌껍질 가죽 안감"] = {
196382,
},
["돌껍질 가죽 등가죽"] = {
196383,
},
["돌껍질 장화 외피"] = {
196384,
},
["돌껍질 가죽 띠"] = {
196385,
208615,
},
["제모한 지옥가죽"] = {
196387,
},
["무두질한 지옥 가죽"] = {
196388,
},
["바실리스크 가루"] = {
196390,
},
["마나 과충전"] = {
299522,
},
["지옥 가죽 끈"] = {
196395,
},
["돌껍질 가죽 마갑"] = {
196397,
},
["파도의 지혜"] = {
196398,
196915,
},
["칼리두스 소환"] = {
196400,
196401,
215979,
},
["어둠 속의 빛"] = {
441991,
},
["평온한 지금"] = {
196416,
},
["추적 해제"] = {
396773,
397589,
397591,
397614,
},
["경배"] = {
196418,
219874,
},
["빛 속의 집중"] = {
196419,
},
["맥박 재는 중"] = {
196421,
244630,
287942,
},
["신성한 손"] = {
196422,
},
["눈부심 고원 전투"] = {
196424,
},
["돌껍질 기본 장화"] = {
196425,
},
["양초 친구 이후 점수"] = {
196426,
},
["튼튼한 돌껍질 장화"] = {
196427,
},
["거친 전쟁가죽 가면"] = {
196428,
},
["치유의 권능"] = {
196430,
},
["성스러운 인도"] = {
196434,
},
["돌껍질 가죽 침대"] = {
196442,
},
["도안: 애완동물 침대"] = {
196443,
},
["도안: 애완동물 목줄"] = {
196445,
},
["헬리아"] = {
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
["화염 - 우두머리 도입부"] = {
196455,
},
["지옥가죽 팔보호구"] = {
196456,
},
["지옥 가죽 소매장식"] = {
196457,
},
["바람의 신속함"] = {
196458,
},
["공성 던지기"] = {
196459,
196465,
},
["잠재된 힘"] = {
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
["대화: 토로크 프랙 도발"] = {
196464,
},
["대화: 토로크 처치 퀘스트 도발"] = {
196466,
},
["돌껍질 머리덮개"] = {
196467,
},
["돌껍질 갈기덮개"] = {
196468,
},
["돌껍질 몸통덮개"] = {
196469,
},
["보라유리 단지"] = {
196470,
},
["마력을 잃은 지맥석 부적"] = {
196471,
},
["침묵포도주 병"] = {
196472,
},
["전쟁 전 명가 벽걸이"] = {
196473,
},
["귀족의 지칼"] = {
196474,
},
["길잡이 북"] = {
196475,
},
["엘크뼈 낚싯바늘"] = {
196476,
},
["손으로 연마한 열화석"] = {
196477,
},
["드로그바 보석 세공기"] = {
196478,
},
["돌나무 활"] = {
196479,
},
["임프의 잔"] = {
196480,
},
["벗겨진 피부에 기록된 연대기"] = {
196481,
},
["기이한 심연불정령"] = {
196482,
},
["내면의 혼돈 보주"] = {
196483,
},
["사냥개이빨 갑옷"] = {
196484,
},
["가죽세공 인터페이스 강제로 열기"] = {
196485,
},
["정화된 소생"] = {
196487,
},
["축성의 기도"] = {
196489,
196490,
},
["사쉬즈타르 거품"] = {
196491,
},
["믿음 연장"] = {
196492,
196529,
210994,
},
["마법 집중 - 유물 경험치 적음"] = {
196493,
},
["포악한 도약"] = {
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
["잠 못 드는 대지"] = {
196498,
366115,
395559,
395560,
395561,
395562,
395563,
395565,
},
["마법 집중 - 유물 경험치 보통"] = {
196499,
},
["마법 집중 - 유물 경험치 많음"] = {
196500,
},
["대지와의 교감"] = {
196505,
},
["대지와의 대화 강제"] = {
196507,
},
["광기어린 발톱"] = {
196512,
213735,
213736,
},
["화염 - 우두머리 처치"] = {
196520,
},
["별빛 집중 소환"] = {
196521,
},
["악마 가두기: 퀘스트 완료"] = {
196523,
},
["별빛 봉화"] = {
196525,
196531,
196554,
196572,
},
["감시관의 덫"] = {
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
["쓰러진 자 구원"] = {
196537,
196539,
196547,
},
["살게레이의 파멸의 인사"] = {
196540,
},
["하나에 대한 신의"] = {
196542,
},
["혼돈의 거대한 불길"] = {
196546,
219195,
387108,
},
["황천걸음"] = {
196555,
1225754,
1246100,
1255881,
},
["돌보는 중..."] = {
196556,
},
["분노하는 대지 소환"] = {
196557,
},
["신속 회복"] = {
196559,
},
["벌레 소리"] = {
196560,
196564,
},
["화염 - 우두머리 전투"] = {
196561,
},
["심연불정령 생성"] = {
196565,
196568,
},
["화염 - 우두머리 외침"] = {
196571,
},
["도안: 돌껍질 마갑"] = {
196574,
},
["위안의 광선"] = {
196577,
},
["투우레의 축복"] = {
196578,
196644,
},
["중간 우두머리 소환 A"] = {
196588,
196619,
},
["중간 우두머리 소환 B"] = {
196589,
196620,
},
["중간 우두머리 소환 C"] = {
196590,
196646,
},
["죽음의 주시"] = {
237236,
347674,
},
["넘치는 치유"] = {
196596,
},
["새로워진 신의"] = {
196601,
},
["천상의 수행원"] = {
196602,
},
["계절풍"] = {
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
["악에서 구원하소서"] = {
196611,
},
["대화: 코르바스 퀘스트 수락"] = {
196626,
},
["모험가 안전장치 - 처치 점수"] = {
196628,
},
["켈다나스의 기록 06"] = {
196631,
},
["켈다나스의 기록 05"] = {
196636,
},
["우오!"] = {
196638,
},
["잠잠해진 대지 소환"] = {
196640,
},
["울림의 강타"] = {
196647,
},
["천체 중첩"] = {
196649,
196663,
},
["새로운 길: 선택 - 카인/알트루이스"] = {
196650,
},
["강행 돌파"] = {
196656,
226783,
268415,
268417,
320249,
473214,
1284140,
},
["새로운 길: 카인 선택"] = {
196661,
},
["새로운 길: 알트루이스 선택"] = {
196662,
},
["우주의 물체"] = {
196667,
},
["우주의 물체 트리거"] = {
196668,
},
["뽑기"] = {
196672,
220599,
262751,
},
["이계여행자"] = {
196675,
},
["처치 점수: 사냥 기술"] = {
196679,
196680,
212840,
},
["나루의 이름을 불러 말하되"] = {
196684,
196685,
196687,
},
["승리 신호 보내기"] = {
196689,
},
["패배 신호 보내기"] = {
196690,
},
["적합한 주술사 레벨 상승 - 대지"] = {
196692,
},
["영혼의 목소리"] = {
196704,
},
["신성한 환영"] = {
196705,
336401,
392988,
405216,
},
["에이타스"] = {
196708,
},
["화염의 군주"] = {
196710,
215320,
224103,
224105,
226802,
226804,
},
["50점 횃불 던지기"] = {
196712,
},
["50점 횃불 (잡기)"] = {
196713,
},
["맥주통 휘두르기!"] = {
196720,
},
["간편 양조"] = {
196721,
325093,
},
["비술사의 영혼 희생"] = {
196724,
},
["특별 배달"] = {
196730,
196732,
196733,
196734,
287049,
1217874,
},
["세비스 브라이트플레임 희생"] = {
196731,
},
["나 자신을 희생"] = {
196735,
},
["의식 상실 연계"] = {
196736,
228563,
},
["강한 내성"] = {
196737,
},
["타격 연계"] = {
196740,
196741,
},
["기 궤도"] = {
196743,
196744,
196745,
196746,
196747,
},
["브래들리 소환"] = {
196754,
},
["임프 차원문"] = {
196760,
},
["Kill Credit: Level Up Apprentice"] = {
196761,
},
["내면의 집중력"] = {
196762,
196773,
390693,
},
["임프 생성기 차원문 오라"] = {
196763,
},
["화난 임프 무리"] = {
196765,
},
["소환: 브란돌프"] = {
196766,
},
["소환 유지: 브란돌프"] = {
196767,
},
["자라난 수정"] = {
196776,
201165,
309442,
},
["신성한 회복"] = {
196779,
},
["번개의 손"] = {
196786,
220062,
},
["황천의 고리"] = {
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
["바위전이"] = {
196791,
246935,
},
["드로그바 방벽 운반"] = {
196803,
},
["모아그 강타"] = {
196808,
},
["빛의 분출"] = {
1246583,
},
["망자의 숨결"] = {
346244,
},
["드로그바 방벽 설치"] = {
196815,
},
["잉어 장난감 물 검증"] = {
196820,
},
["감옥 열기"] = {
196992,
196993,
197009,
197010,
},
["마음속은 사냥꾼: 덫 감추기"] = {
196823,
},
["회전하는 글레이브"] = {
196829,
196830,
},
["썰매 탈것 시각효과"] = {
196831,
},
["통 탈것 시각효과"] = {
196832,
},
["영혼 봉인석"] = {
196833,
},
["잉어 장난감 시간 만료 소멸"] = {
196837,
},
["영혼 봉인석 던지기"] = {
196841,
},
["드로그바 방벽 던지기"] = {
196842,
196843,
},
["떠다니는 통"] = {
196848,
},
["꿰뚫린 메마른 자"] = {
196849,
},
["이세라 소환 장면 재생"] = {
196850,
},
["무쇠 철사"] = {
196861,
256148,
},
["애완동물과 놀아주는 법 - 처치 점수"] = {
196863,
},
["독의 대가"] = {
196864,
378436,
},
["오킨 아이언불 신호"] = {
196865,
},
["도둑맞은 물건 시작 점수"] = {
196872,
},
["장식 - 드루이드 변이 충격 (5x)"] = {
196873,
},
["신성한 집중"] = {
196874,
221660,
221661,
},
["대화: 토로크 돌어둠 수정 도발"] = {
196878,
},
["엄숙한 기도"] = {
196879,
},
["투곰 소환"] = {
196880,
},
["야생의 약진"] = {
196881,
196884,
202498,
202505,
215802,
1262328,
1263592,
1263594,
},
["공포의 군주의 안개"] = {
196891,
196934,
},
["잠 못 드는 바다"] = {
196900,
},
["상어 감지 반경"] = {
196906,
},
["흰깃 소환"] = {
196908,
219906,
224263,
},
["사냥꾼 유물 - 달라란 오라"] = {
196909,
},
["잠복꾼 일으키기"] = {
196910,
198832,
198837,
248312,
},
["그림자 기술"] = {
196911,
196912,
426595,
},
["광기 혹는 재기"] = {
196920,
},
["치고 빠지기"] = {
196922,
},
["열렬한 순교자"] = {
196923,
223316,
225833,
},
["성전사의 권능"] = {
196926,
},
["승선 부대"] = {
196927,
209752,
209754,
},
["굽은 고리"] = {
196931,
},
["부두 토템"] = {
297423,
},
["빠른 사격"] = {
196938,
459794,
1279347,
},
["그림자 군주"] = {
196945,
},
["그림자 질주"] = {
196948,
196949,
363353,
389652,
389655,
},
["카드가의 마법봉"] = {
197024,
},
["불타는 방벽"] = {
196956,
196967,
},
["물의 시선"] = {
196963,
},
["냉기 죽음의 기사 - 입구"] = {
196966,
},
["[DNT] Feeding Time"] = {
196968,
},
["수라마르 도입부 - 개인 위상 미리 읽어오기"] = {
196972,
},
["대화 - 치욕의 룬조각사"] = {
196975,
},
["어둠의 대가"] = {
196976,
196980,
252091,
445878,
},
["군단 소환"] = {
1237710,
1242433,
},
["비전 주문 시전"] = {
196978,
},
["어둠의 임프 생성"] = {
196981,
},
["격렬한 지옥 마력"] = {
196988,
204763,
},
["살아있는 물"] = {
196994,
},
["Frost DK - Throne 1"] = {
196999,
},
["기동성"] = {
197000,
197003,
201188,
},
["냉기 죽음의 기사 - 완료 1"] = {
197001,
197079,
},
["녹색 그림자 오라"] = {
197005,
},
["사쉬즈타르 쇠뇌 들어가기"] = {
197006,
},
["살상의 의지"] = {
197007,
381630,
},
["살아있는 물 오라 시각 효과와 지역 트리거"] = {
197011,
},
["착취의 이빨"] = {
197013,
265725,
265735,
314451,
},
["상어 소환 오라"] = {
197015,
},
["기계타조"] = {
197021,
},
["희미한 비전 메아리"] = {
197027,
},
["메아리 신호"] = {
197029,
197094,
197095,
},
["감옥 물체 활성화"] = {
197037,
},
["야생 전문가"] = {
197038,
},
["혈기 휘감기"] = {
197039,
},
["분노의 휩쓸기"] = {
197047,
225593,
225682,
225810,
329121,
329136,
},
["성문으로 돌진"] = {
197048,
},
["티로서스 숨기기"] = {
197057,
197058,
},
["바위껍질"] = {
197061,
},
["냉기 죽음의 기사 - 완료 2"] = {
197063,
},
["냉기 죽음의 기사 - 완료 3"] = {
197065,
},
["전쟁용사 돌진"] = {
197066,
197508,
},
["영혼 수집 점수"] = {
197068,
},
["부화 장치 파괴"] = {
197069,
},
["바위 탄막"] = {
197070,
197074,
197077,
},
["메아리 해석 중"] = {
197071,
},
["내면의 평화"] = {
197073,
338577,
338579,
397768,
},
["분리 대화 시작"] = {
197075,
},
["돌 균열"] = {
197081,
197082,
},
["영혼의 잔치"] = {
197083,
205311,
444072,
444842,
},
["Stahp"] = {
197087,
},
["깜박이는 비전 메아리"] = {
197089,
},
["맥동하는 비전 메아리"] = {
197090,
},
["검 점수"] = {
197092,
},
["잠 못 드는 바다 승리 보상(제단 01)"] = {
197093,
},
["망자의 속삭임"] = {
197096,
197097,
228417,
228570,
228587,
228589,
228591,
},
["시전 정신집중 모두 (상태)"] = {
197100,
},
["변이: 물고기"] = {
197106,
197113,
},
["전투 피해"] = {
197108,
286932,
},
["관통 촉수"] = {
197596,
197597,
},
["몬스터"] = {
197114,
214825,
214827,
217349,
},
["고통받는 대지 시각 효과"] = {
197116,
},
["사냥꾼 NPC에게 일반 트리거 10"] = {
197122,
},
["말썽의 유혹"] = {
197126,
},
["신성"] = {
197128,
199701,
222872,
223840,
226350,
226633,
},
["단검 투척 - 점수 +1"] = {
197132,
},
["단검 투척 - 점수 +5"] = {
197133,
},
["타고난 반사신경"] = {
197138,
},
["티탄의 집중"] = {
197139,
245346,
245704,
245825,
251086,
},
["지층 강타"] = {
197145,
275905,
275907,
1307110,
},
["심문관 소환 01 (하수인)"] = {
197146,
},
["주장비 공격"] = {
197148,
315414,
},
["사냥꾼 NPC에게 일반 트리거 20"] = {
197149,
},
["거울 생성"] = {
197151,
225816,
},
["심문관 소환 02 (하수인)"] = {
197158,
},
["심문관 소환 03 (우두머리)"] = {
197159,
},
["미미론의 껍질"] = {
197160,
197161,
},
["천둥의 아귀"] = {
197162,
},
["모래 융기"] = {
197164,
197165,
},
["대지 진압"] = {
197169,
197223,
},
["치욕의 룬조각사 이벤트 보내기"] = {
197170,
},
["고문관 드러내기"] = {
197176,
},
["Kill Credit: \"A Way Back In\" Astoril Quest Gossip"] = {
197177,
},
["사냥꾼의 기상"] = {
197178,
211138,
},
["유령 시야"] = {
197182,
197183,
214175,
},
["지옥 천공기"] = {
197185,
},
["벌레 향연"] = {
197196,
197212,
},
["다카르 암흑 시각 효과"] = {
197200,
},
["서리한 오라 2"] = {
197202,
},
["피뢰침"] = {
197209,
211499,
359032,
372142,
372839,
374875,
386178,
386179,
396289,
1249381,
},
["세계의 분리"] = {
197214,
197619,
216170,
417447,
451385,
451386,
457531,
467283,
},
["이세라 차원문"] = {
197216,
},
["지옥 간헐천"] = {
197221,
197374,
197375,
197376,
205091,
218872,
221179,
250266,
252482,
},
["추락 중 구조 요망"] = {
197225,
},
["장면 재생: 수도사 - 조합 성명 연설"] = {
197229,
},
["수도사 - 연맹 결성"] = {
197230,
},
["조용한 칼날"] = {
197231,
},
["질식의 기운"] = {
197232,
},
["악마의 입맞춤"] = {
197233,
},
["내장 파열"] = {
197234,
222491,
257790,
269031,
270668,
390236,
},
["정밀 타격"] = {
197235,
},
["원기왕성한 기습"] = {
197237,
197239,
},
["살쾡이의 반사 신경"] = {
197241,
202624,
202627,
210144,
210145,
210146,
210147,
210148,
239290,
239291,
263892,
},
["유령 갑옷"] = {
197244,
},
["야수 전문가"] = {
197248,
},
["하티 생명력 추적기"] = {
197249,
},
["갈고리 혀"] = {
197252,
197253,
},
["얼음에 갇힌 검 - 포기"] = {
197254,
197255,
},
["깜빡이는 그림자"] = {
197256,
220136,
},
["지옥 글레이브"] = {
197258,
197263,
197327,
197328,
197333,
},
["말퓨리온 광선"] = {
197269,
},
["초고속: 트리거"] = {
197270,
},
["영혼 흡수 안개"] = {
197273,
},
["폭풍탄"] = {
197278,
197371,
},
["시험용 - 삼목게임 상호작용"] = {
197280,
},
["번개 전장"] = {
197325,
},
["클라이언트 단 장면 중단: 훌른 전 회상"] = {
197331,
},
["술통 구르기"] = {
197332,
197362,
212045,
212046,
212083,
},
["에체로의 축복"] = {
197342,
},
["하티의 결속"] = {
282143,
},
["아이템 레벨로 조정"] = {
197345,
197352,
197378,
202569,
202571,
202592,
},
["술통과 지팡이를 들고 있는 첸"] = {
197347,
},
["잔혹한 덫"] = {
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
["집게발 공격"] = {
197350,
},
["운룡 소환"] = {
197353,
211870,
},
["폭풍신의 쇄도"] = {
197354,
},
["우두머리 드러내기 장면"] = {
197355,
},
["취소/완료 장면 - 사냥꾼 우두머리"] = {
197356,
},
["스톰윈드 귀환"] = {
197364,
},
["분쇄의 심연"] = {
197365,
303825,
303828,
1280155,
1280858,
1280860,
1280863,
},
["오그리마 귀환"] = {
197366,
},
["격노의 힘 덮어쓰기"] = {
197367,
},
["행운의 송곳니"] = {
197369,
},
["벌레 분무기 장식"] = {
197377,
},
["주머니 내용물"] = {
197387,
},
["폭풍결속"] = {
255028,
255127,
258300,
},
["최후: 절개"] = {
197393,
197496,
340600,
},
["에너지 획득 중"] = {
197394,
},
["최후: 암흑칼날"] = {
197498,
},
["그림자 결속"] = {
197396,
197400,
},
["최후"] = {
197406,
},
["그림자 시각효과"] = {
197407,
},
["장례식 영상"] = {
197410,
},
["조정자 시야"] = {
197412,
},
["다가오는 파멸"] = {
197415,
197422,
197507,
213628,
213685,
},
["강굽이 위상 취소"] = {
197416,
},
["복수의 칼부림"] = {
197418,
197429,
},
["강굽이 접근 - 제거"] = {
197424,
},
["치명적인 암습"] = {
197425,
197426,
},
["지옥 베기"] = {
226730,
241212,
1294763,
},
["고원 접근 - 제거"] = {
197435,
},
["복수의 화신"] = {
197438,
197796,
197802,
204984,
},
["가벼움"] = {
1262242,
1262260,
1262634,
},
["코다 광선"] = {
197445,
},
["엘로시르 광선"] = {
197452,
},
["실명의 바람"] = {
197455,
},
["전방으로"] = {
197457,
},
["Kill Credit: Understone Breacher"] = {
197458,
},
["녹음 폭포로 비행"] = {
197460,
},
["고원 접근 - 순간이동 05"] = {
197461,
},
["지하 강"] = {
197462,
},
["끝없는 심연"] = {
197467,
274928,
274929,
},
["새로운 희망"] = {
197469,
},
["굳건한 정신"] = {
197535,
},
["아엘이스 - 도입부"] = {
197472,
197522,
},
["안개 환영 소환"] = {
197473,
},
["아엘이스 - 틴드리센"] = {
197474,
},
["아엘이스 - 이쉬카네스"] = {
197475,
},
["아엘이스 - 더욱 미쳐감"] = {
197476,
},
["아엘이스 - 흡수기 파괴됨"] = {
197477,
},
["암흑 질주"] = {
197478,
197484,
1227558,
1255625,
1255626,
1318195,
1318197,
},
["마나 쇄도"] = {
197482,
197499,
197501,
},
["물체 시각 효과"] = {
197485,
},
["여왕의 이빨"] = {
197486,
},
["처치 점수/순간이동 - 이세라 소환 장면"] = {
197487,
},
["조화 친화"] = {
197488,
197632,
},
["덫 설치 중"] = {
197489,
},
["야성 친화"] = {
197490,
202155,
202157,
},
["수호 친화"] = {
197491,
217615,
},
["회복 친화"] = {
197492,
},
["분노의 피"] = {
197500,
1331260,
},
["아쉬란 - 비행 탈것 활성화"] = {
197510,
},
["폭발성 문글레이브"] = {
197513,
},
["점수 - 레빌 설득함"] = {
197516,
},
["약화시키는 독니"] = {
197525,
},
["사냥꾼 NPC에게 일반 트리거 40"] = {
197533,
},
["사냥꾼 NPC에게 일반 트리거 30"] = {
197536,
},
["흡수기 파괴됨"] = {
197544,
},
["잔혹한 글레이브"] = {
197546,
},
["사냥꾼 NPC에게 일반 트리거 45"] = {
197553,
},
["사냥꾼 NPC에게 일반 트리거 99"] = {
197555,
},
["악마 사냥 전문화 500"] = {
197557,
},
["오로의 전망대: 이벤트 시작"] = {
197559,
},
["어둠의 격류"] = {
197562,
197564,
250318,
250319,
250324,
254046,
254047,
},
["사냥터로 순간이동"] = {
197575,
},
["봉밀주 전당으로 순간이동"] = {
197577,
},
["담즙 사격"] = {
197594,
},
["헤스 3 부족 완료"] = {
197585,
197588,
},
["벌레 표식"] = {
197591,
},
["말갈로 도착"] = {
197593,
197685,
},
["Kill Credit: \"Quality of Life\" Iadreth Found"] = {
197600,
},
["어둠의 포옹"] = {
197604,
},
["군중"] = {
197607,
225288,
},
["두 번째 표창"] = {
197610,
197611,
},
["사냥꾼 NPC에게 일반 트리거 50"] = {
197612,
},
["우두머리가 동굴로 달려가는 장면"] = {
197615,
},
["취소/완료 장면 - 동굴로 가는 우두머리"] = {
197616,
},
["비행 장소 알려주기"] = {
197631,
197633,
197634,
},
["부패한 상처 - 인공지능 시전"] = {
197635,
},
["새로운 시작 - 포기"] = {
197636,
},
["보존의 광선"] = {
197642,
},
["일심동체"] = {
197643,
},
["폭발성 그림자"] = {
197645,
},
["창 획득"] = {
197649,
197650,
197651,
},
["초보 사냥꾼 대화"] = {
197652,
},
["발샤라 플레이테스트"] = {
197654,
},
["대화: 초보 사냥꾼"] = {
197655,
},
["Force Reaction 1 = Enemy"] = {
197656,
},
["에본혼 공기 이벤트"] = {
197657,
},
["코다 녹색 외침 효과"] = {
197665,
},
["코다 차원문 효과"] = {
197667,
},
["차원문 사전 시전 시각 효과"] = {
197669,
},
["엘로시르 자연의 손"] = {
197671,
},
["그러겠습니다."] = {
197672,
},
["보석세공 인터페이스 강제로 열기"] = {
197676,
},
["겐 그레이메인 이어지는 대화"] = {
197678,
},
["부패한 상처 제거"] = {
197679,
},
["이세라 소환 장면 재생 수정"] = {
197680,
},
["불굴의 공포"] = {
197681,
},
["시나리오 - 상급 허수아비 주문"] = {
197682,
},
["수호물 점수 재활성화"] = {
197684,
},
["어둠파편 수정 소환"] = {
197686,
},
["대화: 점화 생성"] = {
197693,
},
["지휘의 양초: 완료"] = {
197698,
},
["지옥 중독"] = {
197702,
},
["자레드 시험용"] = {
197705,
},
["수양의 예복"] = {
197711,
216135,
},
["고통은 마음속에 있을 뿐"] = {
197713,
},
["노련한 돌진"] = {
197714,
197718,
197719,
197720,
},
["빛과 어둠의 경계"] = {
197715,
},
["일반 - 충돌 시 카메라 작게 흔들기 (플레이어만 - 150미터 반경)"] = {
197722,
},
["방지 오라"] = {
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
["안광 강제시전"] = {
197726,
197732,
},
["파멸의 예언자"] = {
197727,
1247499,
},
["안두인 도입부 대화"] = {
197728,
197865,
},
["믿음의 보호막"] = {
197729,
368424,
368861,
},
["입장 반응을 위한 안두인 신호"] = {
197730,
},
["잔혹한 올려치기"] = {
197733,
},
["포식자의 시선"] = {
197737,
197738,
289418,
298073,
298075,
},
["수정 녹이기"] = {
197741,
},
["격렬한 물살"] = {
197753,
},
["발샤라 택시 소환"] = {
197754,
},
["대화 - 플레이어 도입부"] = {
197755,
},
["Kill Credit: Portal to Val'sharah"] = {
197756,
},
["화염 - 우두머리 대화"] = {
197760,
},
["주문 견본"] = {
197761,
237625,
},
["시간 벌기"] = {
197762,
197763,
},
["신앙이 깊은 자의 속도"] = {
197766,
197767,
},
["수정 덫"] = {
197769,
197771,
},
["빛의 총아"] = {
197772,
197775,
},
["Test Client Scene"] = {
197777,
},
["촉수"] = {
197778,
201178,
277141,
306259,
1278771,
},
["어둠 길들이기"] = {
197779,
},
["빛 속의 나눔"] = {
197781,
},
["너 자신을 구하라: 순간이동 들어가기 중간 지점"] = {
197790,
},
["너 자신을 구하라: 파론디스 탈것 소환 중간 지점"] = {
197791,
},
["우두머리들 대화 + 처치 점수"] = {
197794,
},
["말퓨리온 사전 시전 자연의 손"] = {
197808,
},
["말퓨리온 자연의 손"] = {
197809,
},
["사악한 격돌"] = {
197810,
},
["헌신하는 자의 방벽"] = {
197815,
},
["화염 끄기"] = {
197819,
},
["휘감는 어둠: 주기적 오라"] = {
197820,
},
["휘감는 어둠: 주기적 트리거"] = {
197822,
},
["플레이어에게 바리안의 편지 전달"] = {
197826,
},
["시구르드 처치 점수"] = {
197830,
},
["지옥 망치 광선 이벤트: 지옥 광선 위에서 아래로 모형"] = {
197833,
},
["표창 폭풍"] = {
197835,
203869,
212743,
224990,
235847,
1279401,
},
["지옥 망치 광선 이벤트: 아래 모형 지옥 구체 및 성장 오라"] = {
197836,
},
["바람의 분노"] = {
197839,
198213,
},
["지옥 망치 광선 이벤트: 축소 오라"] = {
197843,
},
["지옥 망치 광선 이벤트: 위 모형 성장 오라"] = {
197844,
},
["지옥 망치 광선 이벤트: 위 모형 구체 오라"] = {
197845,
},
["가장 밝은 빛, 가장 짙은 어둠"] = {
197846,
},
["지옥 망치 광선 이벤트: 기다리는 여인 광선"] = {
197847,
},
["강화된 익사의 강타"] = {
197854,
},
["지옥의 난타"] = {
197856,
},
["판다리아로 이동"] = {
197869,
201202,
206575,
220623,
220907,
},
["겐 야외 접근 대화"] = {
197872,
197876,
},
["점액풀 폭발"] = {
197887,
},
["일반 트리거 보내기 89"] = {
197888,
197893,
},
["집중된 천둥"] = {
197895,
},
["Set Self to Clawdayshus Phase"] = {
197898,
},
["윤곽"] = {
197899,
},
["전사 연맹 결성 - 달라란 오라"] = {
197902,
},
["마음의 평화"] = {
197903,
},
["먼지투성이 장화"] = {
197906,
},
["코볼트 퀘스트: 왕좌 내려오기"] = {
197907,
},
["천공의 힘"] = {
1272376,
},
["가장 짙은 어둠"] = {
197914,
197917,
216212,
},
["생명의 순환"] = {
197915,
371832,
371871,
371877,
381745,
387228,
388973,
},
["밝은 빛"] = {
260475,
},
["사울팽 만나기 점수"] = {
197921,
},
["저주받은 해골"] = {
201861,
1299732,
1299736,
1303876,
1303886,
1305352,
1305353,
},
["\"볼진 만나기\" 점수"] = {
197927,
},
["폭풍의 분노"] = {
197929,
197930,
268653,
268654,
268655,
268656,
268657,
268658,
268659,
268660,
268663,
268671,
270129,
270130,
270131,
276914,
276915,
276917,
392352,
},
["디자인: 유연한 하늘석"] = {
197931,
},
["지독한 바람"] = {
197932,
197933,
},
["장식 - 치유의 물결"] = {
197935,
},
["브리쿨 왕들에게 도전"] = {
197940,
},
["대화 - 호드 우두머리"] = {
197944,
},
["연민의 기운"] = {
197951,
},
["난폭함"] = {
197954,
},
["상호작용: 안정된 피올리크"] = {
197955,
},
["경계의 기운"] = {
197957,
},
["상호작용: 예민한 피올리크"] = {
197958,
},
["악몽 환영"] = {
197960,
200833,
200834,
204969,
204971,
207637,
209647,
},
["룬 낙인"] = {
198381,
227602,
227610,
},
["울부짖는 불협화음"] = {
197969,
197982,
197984,
197986,
197988,
197989,
208642,
},
["방어 장면"] = {
197970,
},
["로절린 대화: 다리"] = {
197973,
},
["해골분쇄 강타"] = {
197974,
},
["호위 시작"] = {
197978,
205692,
235171,
285370,
},
["레빌 소환"] = {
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
["사정거리 벗어남"] = {
197983,
205697,
212822,
235173,
243749,
1290061,
},
["뇌우 지배"] = {
197987,
},
["사정거리 확인 트리거"] = {
197990,
205693,
235175,
},
["꿰뚫는 주먹"] = {
197991,
},
["재키 모자"] = {
197993,
},
["사울팽의 제안 수락 점수"] = {
197994,
},
["티탄 수호자 소환"] = {
197998,
},
["호위 재개"] = {
198001,
205700,
235176,
292203,
},
["산사태 찰과상"] = {
198002,
198003,
198004,
198007,
198093,
198102,
204881,
},
["평생 친구"] = {
198005,
},
["호위 재개 낮음"] = {
198012,
},
["전세 역전"] = {
198020,
198023,
198027,
383444,
383448,
},
["수정 대지"] = {
198024,
216470,
470381,
},
["천상의 망치"] = {
432929,
},
["1단계 RP"] = {
198043,
},
["2단계 RP"] = {
198044,
},
["3단계 RP"] = {
198045,
},
["4단계 RP"] = {
198046,
},
["5단계 RP"] = {
198047,
},
["6단계 RP"] = {
198048,
},
["숙련의 오라"] = {
198056,
},
["복수의 오라 <NYI>"] = {
198057,
},
["마일라 생성 행동 신호"] = {
198061,
},
["황천바람 갑옷"] = {
198062,
},
["불타는 결의"] = {
198063,
221404,
233973,
},
["굴절의 망토"] = {
198064,
198065,
},
["오라 - 쓰러진 마일라"] = {
198066,
},
["어두운 면의 힘"] = {
225795,
},
["많은 사람의 죄"] = {
198074,
198076,
},
["은은히 빛나는 파편"] = {
205807,
},
["증오의 눈길"] = {
198079,
331209,
339057,
},
["증오의 돌진"] = {
198080,
198250,
224188,
},
["7.0 보석세공 - 퀘스트 시작 선택 1"] = {
198082,
198218,
199429,
},
["7.0 보석세공 - 퀘스트 시작 선택 2"] = {
198083,
198219,
199430,
},
["7.0 보석세공 - 퀘스트 시작 선택 3"] = {
198084,
198220,
199431,
},
["디자인: 아주 날카로운 심연 호박석"] = {
198085,
},
["첫 번째 매복 신호"] = {
198087,
},
["퍼지는 독"] = {
198092,
354895,
},
["두꺼운 얼음"] = {
198096,
},
["주둔하지 않은 추종자"] = {
198098,
},
["찰과상"] = {
198099,
198108,
1277767,
},
["전투검 획득"] = {
198101,
},
["산사태 충격"] = {
198109,
},
["시간의 보호막"] = {
292868,
401280,
},
["시청 장면 - 용이 대형 수정 들어 올림"] = {
198113,
},
["로크모라 능력 호출 01"] = {
198122,
},
["깊은 갈라짐"] = {
198123,
198124,
1247025,
},
["로크모라 능력 호출 02"] = {
198125,
},
["날아가는 단검"] = {
198128,
381631,
},
["디자인: 쾌속의 아즈스나이트"] = {
198129,
},
["디자인: 강력한 여왕의 오팔"] = {
198130,
},
["로크모라 호출 01"] = {
198135,
},
["로크모라 호출 02"] = {
198136,
},
["PvP 능력치 - 능력치 설정 - 스크립트 효과"] = {
198147,
},
["응축된 한기"] = {
198148,
},
["약자 고문"] = {
252906,
},
["응축된 마력"] = {
228790,
414379,
},
["검은 사원으로 복귀: 쐐기돌 활성화 광선"] = {
198159,
},
["비행 경로: 천둥 토템"] = {
198160,
},
["흡혈 거미 소환"] = {
198164,
},
["타일 닫기"] = {
198165,
},
["타일 열기"] = {
198167,
},
["그롬마쉬 요새로 순간이동"] = {
198174,
198175,
},
["풍운 순간이동"] = {
198176,
},
["호위 지연"] = {
198181,
205701,
235170,
},
["추종자: 아이트리그"] = {
198182,
},
["하늘담으로 날아가기"] = {
198183,
199305,
199309,
199310,
199506,
},
["두 번째 매복 트리거"] = {
198184,
},
["무가치함"] = {
198189,
198190,
334016,
},
["두 번째 매복 신호"] = {
198196,
},
["겐 그레이메인 주요 대화"] = {
198197,
},
["가치 회복"] = {
198198,
},
["겐과 수하 야외 출발 신호"] = {
198199,
},
["호위 트리거"] = {
198200,
},
["세 번째 매복 트리거"] = {
198203,
},
["흡혈 거미"] = {
198204,
},
["대화 - 플레이어를 구하는 알필드"] = {
198208,
},
["길니아스 그리핀 타기"] = {
198209,
},
["지역 트리거 3"] = {
198212,
},
["레빌 소환 해제"] = {
198215,
198268,
199627,
},
["격투"] = {
198217,
266116,
},
["최근에 말함"] = {
198223,
366817,
},
["팀 전투 시작"] = {
198224,
},
["방금 졸도"] = {
198225,
},
["도입부 대화"] = {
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
212301,
212344,
212345,
212346,
212347,
212417,
212446,
212484,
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
239865,
239866,
239868,
239869,
239870,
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
243194,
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
277368,
277370,
},
["폭풍의 망치"] = {
198228,
},
["보물 보기"] = {
198230,
},
["알 품기"] = {
198231,
},
["악마 덫사냥꾼 소환"] = {
198232,
},
["거미 알"] = {
198235,
198237,
214799,
222045,
222047,
434558,
1216760,
1216762,
1216763,
},
["용암 벼림"] = {
198236,
},
["소용돌이의 정령"] = {
198238,
198240,
204880,
},
["부화 중"] = {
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
["잔혹한 비장의 주먹"] = {
198245,
214169,
228780,
228784,
},
["풍운 - 도입부"] = {
198246,
},
["바람 쇄도"] = {
198247,
},
["정수 포식"] = {
1256359,
},
["빛나는 폭풍우"] = {
201006,
},
["각자의 몫"] = {
198265,
198368,
},
["해적 돌진"] = {
198270,
198272,
198336,
228638,
},
["전령 그로즈루그 따라가기 점수"] = {
198274,
},
["디자인: 하늘석 실반지"] = {
198280,
},
["디자인: 심연 호박석 실반지"] = {
198281,
},
["디자인: 아즈스나이트 실반지"] = {
198282,
},
["점수 - 야영지 조사"] = {
198287,
},
["리 리의 보석 박힌 딱정벌레"] = {
198291,
},
["Kill Credit: \"Mglrgrs Of Our Grmlgrlr\""] = {
198295,
208920,
215134,
},
["폭풍의 합일"] = {
198300,
384363,
420305,
},
["트론디르의 화장대 쌓기"] = {
198301,
},
["콜다나 도입부"] = {
198309,
198312,
},
["서슬푸른 서슬도끼"] = {
198313,
},
["보물 보기: 퀘스트 추적"] = {
198316,
198319,
198344,
},
["제이스 호위 대화"] = {
198325,
},
["리 리 바람 막기 신호"] = {
198326,
},
["나침반 조율"] = {
198333,
198335,
198424,
198425,
198444,
198445,
},
["불꽃비늘 생성"] = {
198338,
},
["브란돌프의 활력"] = {
198346,
},
["소용돌이 모으기"] = {
198349,
},
["[UNUSED]Equip Fel-Infused Warglaives"] = {
198352,
},
["영혼의 끌림"] = {
198354,
},
["대화: 이몰란스 수락"] = {
198359,
},
["원시의 광란"] = {
198360,
198376,
198379,
198386,
198387,
},
["세찬 폭풍"] = {
198367,
},
["보르고스 타기"] = {
198373,
},
["돌어둠 브룰주먹"] = {
198380,
},
["돌어둠 수정 던지기"] = {
198382,
198383,
213924,
},
["Runic Brand"] = {
198391,
},
["불협화음의 메아리"] = {
198392,
},
["완료 버튼"] = {
198403,
},
["괴저 화살"] = {
318822,
333544,
340365,
1250672,
},
["괴저 포화"] = {
328446,
339129,
361571,
361613,
},
["TBD <NYI>"] = {
198423,
},
["영혼의 죽음"] = {
198426,
},
["산의 공격"] = {
198428,
216290,
216292,
},
["야수"] = {
198433,
223727,
226324,
401935,
1238100,
},
["우두머리 늑대"] = {
198434,
198453,
198455,
198486,
234994,
},
["생존"] = {
198435,
208031,
223729,
226331,
},
["조난자"] = {
198437,
198438,
198926,
},
["PvP 능력치 - 전문화 능력치 견본 - 모든 전문화"] = {
198439,
},
["점수 트리거"] = {
198447,
},
["점수 범위 트리거"] = {
198450,
},
["룬 도끼"] = {
212427,
},
["군단 관문 - 순간이동기 켜짐"] = {
198452,
},
["신성 무기 장착 지속효과"] = {
198456,
},
["지옥 무기 장착 지속효과"] = {
198457,
},
["암흑 무기 장착 지속효과"] = {
198458,
},
["피 무기 장착 지속효과"] = {
198459,
},
["화염 무기 장착 지속효과"] = {
198460,
},
["영혼 무기 장착 지속효과"] = {
198461,
},
["번개 무기 장착 지속효과"] = {
198463,
},
["물 무기 장착 지속효과"] = {
198465,
},
["바람 무기 장착 지속효과"] = {
198466,
},
["비전 무기 장착 지속효과"] = {
198467,
},
["얼음 무기 장착 지속효과"] = {
198468,
},
["양조 무기 장착 지속효과"] = {
198469,
},
["안개 무기 장착 지속효과"] = {
198471,
},
["자연 무기 장착 지속효과"] = {
198472,
},
["주욱 들이키라고"] = {
198489,
198491,
212210,
354425,
},
["사형수"] = {
198490,
217959,
},
["피의 사냥"] = {
198492,
198498,
198708,
},
["망자의 손길"] = {
198504,
},
["파멸의 늑대"] = {
198505,
226015,
},
["산의 태세"] = {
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
["잔혹한 충격"] = {
198512,
199553,
221144,
},
["화톳불 피우는 중"] = {
198513,
},
["지옥 박쥐 신호"] = {
198515,
},
["광역 점수"] = {
198516,
198531,
},
["망자는 말이 없다"] = {
198517,
},
["발키르 트리거"] = {
198522,
198523,
198536,
198539,
198540,
198542,
},
["방어구 약탈"] = {
198529,
208535,
},
["대화 - 강령술사 비술사"] = {
198532,
},
["퀘스트 수락 (퀘스트 NPC 신호)"] = {
198534,
},
["발키라의 징표"] = {
198535,
},
["대화 - 헬라리아르 보초병"] = {
198537,
},
["대화 - 헬라리아르 사령관"] = {
198538,
},
["승천의 의식"] = {
198546,
},
["거센 발차기"] = {
198549,
},
["절단 썰기"] = {
198553,
},
["레빌 대화 트리거"] = {
198554,
},
["대화 - 우두머리 생성"] = {
198562,
},
["환상 지역 트리거"] = {
198567,
},
["환상 순간이동"] = {
198570,
},
["고기 다지기"] = {
198571,
198572,
},
["검 장착"] = {
198573,
},
["이세라가 악몽에게 - 말머리"] = {
198574,
},
["대화 - 헬리아와 검"] = {
198575,
},
["충격 강타"] = {
198576,
383115,
383116,
383124,
},
["매서운 주먹"] = {
198577,
214575,
468750,
},
["악몽 주위를 도는 이세라 - 말머리 01"] = {
198578,
},
["악몽 주위를 도는 이세라 - 말머리 02"] = {
198581,
},
["악몽 주위를 도는 이세라 - 말머리 03"] = {
198582,
},
["비행 대사 2"] = {
198585,
},
["비행 대사 1"] = {
198586,
},
["비행 대사 3"] = {
198587,
},
["비행 대사 4"] = {
198588,
},
["지하무덤 영혼 시각효과"] = {
198591,
198721,
},
["영혼 덫 기본"] = {
198592,
},
["동굴에 있는 이세라 - 말머리"] = {
198593,
},
["보르고스 처치"] = {
198596,
},
["천둥의 일격"] = {
215553,
430038,
437717,
437719,
437743,
455094,
},
["아조란 소환 해제"] = {
198602,
},
["하이 엘프 시체 조사"] = {
198606,
},
["포격 달리기 시간 제한"] = {
198609,
},
["대화 - 헬리아 전투 후 1"] = {
198611,
198612,
},
["분노 기계"] = {
198613,
198614,
},
["천둥의 울부짖음"] = {
393206,
},
["보석보다 자브룰 - 처치 점수"] = {
198620,
},
["발할라 - 사냥터로"] = {
198624,
},
["흔들림 없는 절단"] = {
198635,
},
["승리 라인 대화 1"] = {
198639,
},
["승리 라인 대화 2"] = {
198640,
},
["승리 라인 대화 3"] = {
198644,
},
["수호자 소환 - 자브룰"] = {
198645,
},
["수호자 소환 유지 - 자브룰"] = {
198646,
},
["위협 라인 대화 1"] = {
198648,
},
["위협 라인 대화 2"] = {
198649,
},
["위협 라인 대화 3"] = {
198650,
},
["부정한 책략"] = {
198652,
},
["붙잡는 영혼"] = {
224680,
224733,
},
["뼈다귀 영혼들"] = {
198661,
},
["어둠 속의 비수"] = {
198675,
198688,
337149,
},
["하피 소환"] = {
198692,
300026,
300035,
300821,
},
["하피 소환 02"] = {
198706,
},
["당당한 탈출"] = {
198722,
198792,
278079,
},
["줄기 투척"] = {
198723,
},
["분노 해방"] = {
198731,
198732,
262226,
262227,
},
["원소 주입"] = {
198735,
},
["폭발하는 파멸"] = {
198736,
199055,
},
["파괴된 폭풍의 구슬"] = {
198742,
},
["용맹한 자의 빛"] = {
198743,
},
["오딘의 축복"] = {
198747,
202160,
231410,
},
["자우라크"] = {
198749,
198840,
},
["당당한 탈출 대상"] = {
198759,
},
["당당한 탈출 유효 오라"] = {
198763,
},
["디자인: 유연한 소용돌이 사파이어"] = {
198797,
},
["끔찍한 버섯"] = {
198910,
198915,
198937,
198953,
220369,
},
["파괴자"] = {
198802,
212991,
246793,
246798,
246833,
255617,
},
["잔혹한 돌진 취소 오라"] = {
198805,
221142,
},
["거인의 그림자"] = {
198807,
429635,
},
["지하무덤 해골 시각효과"] = {
198809,
},
["울라로그 능력 호출 03"] = {
198815,
},
["룬의 수호 정신 집중"] = {
198816,
},
["격돌의 반향"] = {
198821,
198827,
},
["울라로그 호출 01"] = {
198822,
},
["울라로그 호출 03"] = {
198823,
},
["울라로그 능력 호출 02"] = {
198824,
},
["울라로그 능력 호출 01"] = {
198825,
},
["울라로그 능력 호출 04"] = {
198826,
},
["외형 설치"] = {
198829,
199694,
},
["베리사 소환, 다음 주문 발동"] = {
198848,
},
["지속적인 분노"] = {
198877,
411764,
412591,
412595,
412598,
},
["생명력 회복 (50%) 지속효과 제거"] = {
198879,
},
["심하게 부패한 상처"] = {
198880,
},
["심하게 부패한 상처 - 인공지능 시전"] = {
198881,
},
["심하게 부패한 상처 제거"] = {
198882,
},
["위험한 안개"] = {
198883,
},
["엄청난 휩쓸기"] = {
198884,
},
["자우라크 내리기"] = {
198887,
},
["Interact: Stokalfr Quest Accept"] = {
198890,
},
["짜릿한 폭풍"] = {
198895,
198899,
198900,
198901,
},
["호드의 운명 배우기 점수"] = {
198893,
},
["듀로타 장례식으로 순간이동"] = {
198896,
198897,
200282,
},
["풍운"] = {
198905,
223242,
226728,
},
["끔찍한 버섯 트리거"] = {
198907,
},
["폭격 중단: 파멸포에게 뒤로 밀쳐남"] = {
198908,
},
["잿불폭풍"] = {
454744,
1254865,
},
["모험을 찾아서!"] = {
198932,
},
["얀드비크와 중립"] = {
198938,
},
["반짝격발 투구총"] = {
198939,
},
["신펠 붙잡기"] = {
198940,
198942,
198949,
198951,
199175,
},
["정기감시로 날아가기"] = {
198941,
218564,
},
["방어구 돌파"] = {
198944,
},
["사냥꾼을 시나리오로 순간이동"] = {
198946,
},
["스톰하임으로 날아가기"] = {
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
["한밤의 장막"] = {
198952,
199027,
},
["흡혈벌레 폭풍 시각효과"] = {
198957,
213891,
213893,
213894,
},
["학"] = {
198964,
},
["전술 총기 장착 투구"] = {
198965,
},
["수동 장전 총기 장착 투구"] = {
198966,
},
["강화된 총기 장착 투구"] = {
198967,
},
["휴대용 탄환포"] = {
198972,
200297,
200341,
},
["화약 폭탄"] = {
198973,
396307,
},
["펌프 연사식 붕대총"] = {
198974,
200300,
},
["총기 꾸러미"] = {
198975,
199056,
199084,
200301,
},
["자동 망치"] = {
198976,
},
["고장 감지 변환기"] = {
198977,
199117,
199923,
},
["총기 장착 신발"] = {
198978,
},
["리브스 전지"] = {
198982,
},
["리브스 모듈: 고장 감지 모드"] = {
200159,
},
["리브스 모듈: 폭죽 터뜨리기 모드"] = {
198987,
200212,
200214,
},
["리브스 모듈: 간식 배포 모드"] = {
198988,
},
["리브스 모듈: 유인 전투 모드"] = {
198990,
},
["7.0 유물 - 달라란 오라"] = {
199028,
},
["대족장과 대화하기 점수"] = {
199039,
},
["제이스와 대화하기 점수"] = {
199046,
},
["대화 - 장례식"] = {
199047,
},
["죽은 척하기 신호"] = {
199048,
},
["필멸자 절단"] = {
199050,
},
["일반 트리거 99 (덮어쓰기 지점) (AE)"] = {
199052,
},
["의식 참석 점수"] = {
199057,
},
["비행 중인 아파타 소환"] = {
199065,
},
["지옥 환영"] = {
199081,
199082,
224079,
},
["꿍꿍이 - 처치 점수"] = {
199083,
},
["출정의 길"] = {
199085,
199086,
199088,
},
["요동치는 발구르기"] = {
199090,
260275,
289511,
358475,
},
["최면 구름"] = {
199092,
199101,
199141,
199143,
204954,
},
["수정 채취"] = {
199098,
237240,
237241,
},
["분쇄의 도끼"] = {
199102,
199169,
},
["파멸의 소용돌이"] = {
199107,
199121,
},
["광란의 들이받기"] = {
199108,
},
["상상초월의 고통"] = {
199111,
},
["소름끼치는 부패"] = {
199112,
},
["고장 감지 오라"] = {
199118,
199119,
},
["완전한 흡수"] = {
199120,
},
["검과 방패"] = {
199127,
273444,
273445,
392533,
397843,
397844,
},
["파수꾼"] = {
199130,
206817,
236348,
284721,
285846,
385438,
393504,
393505,
393506,
450369,
1253599,
1277684,
},
["순수한 암흑"] = {
199131,
},
["파멸충 / 줄기 고정 대화 1"] = {
199133,
},
["파멸충 / 줄기 고정 대화 2"] = {
199134,
},
["파멸충 / 줄기 고정 대화 3"] = {
199135,
},
["파멸충 / 줄기 고정 대화 4"] = {
199136,
},
["석화의 저주 / 줄기 관통 대화 1"] = {
199137,
},
["석화의 저주 / 줄기 관통 대화 2"] = {
199138,
},
["석화의 저주 / 줄기 관통 대화 3"] = {
199139,
},
["석화의 저주 / 줄기 관통 대화 4"] = {
199140,
},
["날뛰는 돌진"] = {
199146,
},
["아담의 사냥꾼의 징표 투명 카메라"] = {
199149,
},
["자가노스의 강타"] = {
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
["본질적인 불안정성"] = {
199152,
},
["파멸의 씨앗"] = {
199153,
440055,
},
["독침벌레 떼"] = {
199155,
199157,
201733,
291421,
438677,
438687,
441641,
460041,
},
["산성 줄기"] = {
199159,
199161,
199164,
},
["독침벌레 떼 시각 효과"] = {
199160,
},
["어둠의 화신"] = {
199163,
216885,
216887,
216888,
},
["근질근질!"] = {
199168,
},
["가시 박힌 혀"] = {
199176,
199178,
199187,
199335,
205417,
205418,
216910,
276314,
},
["숨통 조이기"] = {
199179,
199182,
},
["엘레리온 도입부 대화"] = {
199181,
},
["영혼의 고리 충전"] = {
199183,
},
["공포의 군주의 간계"] = {
199193,
},
["부서진"] = {
199194,
},
["위상 필요조건"] = {
199195,
199876,
228629,
255080,
259785,
263954,
},
["의회/칼리두스 소환"] = {
199196,
},
["불길에 물든"] = {
199197,
},
["타락한"] = {
199198,
},
["격노 제어"] = {
199201,
},
["전투에 대한 갈증"] = {
199202,
199203,
200847,
410311,
419602,
419603,
},
["도축장"] = {
199204,
280747,
352998,
354788,
},
["육체의 그림자"] = {
199212,
},
["어두운 영혼의 밤"] = {
199214,
},
["물에 잠긴 브리쿨"] = {
199217,
},
["영혼의 달콤함"] = {
199220,
199221,
386620,
386621,
},
["지닌 소환 해제"] = {
199223,
},
["주베카 소환 해제"] = {
199224,
},
["바위심장"] = {
199227,
199230,
199233,
},
["일반 트리거 10 (자신 소환)"] = {
199228,
},
["지옥불 장벽"] = {
199231,
},
["순간이동: 중심지 1"] = {
199236,
},
["짓밟는 격돌"] = {
199237,
},
["공포의 군주 대화"] = {
199239,
},
["레이븐크레스트 영혼 시각 효과"] = {
199243,
},
["안전지대로 도약"] = {
199247,
199248,
},
["치명적인 메아리"] = {
199257,
1260229,
},
["광기에 내몰리다"] = {
199259,
},
["죽음의 소원"] = {
199261,
331510,
},
["추적 퀘스트 - 1 단계 악마 공격 완료"] = {
199262,
},
["예언자 벨렌 소환"] = {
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
["조율: 1-1a에서 1-1b로"] = {
199271,
},
["Attune: 1-1b to Hub 1"] = {
199272,
},
["조율: 1-2에서 출발지로"] = {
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
["대드루이드 하뮬 룬토템 소환"] = {
199277,
224335,
},
["순간이동: 1-1a"] = {
199278,
},
["뒤섞이는 공포"] = {
199281,
199282,
},
["순간이동: 1-1b"] = {
199283,
},
["순간이동: 1-2"] = {
199285,
},
["순간이동: 중심지 2"] = {
199286,
},
["순간이동: 2-1"] = {
199288,
},
["조율 광선: 붉은색"] = {
199291,
},
["조율 광선: 녹색"] = {
199293,
},
["조율 광선: 보라색"] = {
199294,
},
["순간이동: 출발지"] = {
199295,
},
["상급 차원문 활성화"] = {
199301,
},
["악마사냥꾼 활공 상태"] = {
199303,
},
["상어다!"] = {
199306,
199308,
199314,
199315,
262541,
262542,
262543,
262544,
},
["명령: 공격!"] = {
199311,
},
["새끼용 부화"] = {
199313,
220921,
372619,
373159,
},
["우두머리 죽음 기록"] = {
199317,
},
["천상의 시야"] = {
199324,
},
["해방된 자유"] = {
199325,
305394,
},
["약자 정화"] = {
199330,
236184,
},
["베쉬탈 지배"] = {
199336,
},
["하강 기류"] = {
199345,
199348,
199351,
396015,
},
["도입부 대화 2"] = {
199353,
225432,
},
["도입부 대화 3"] = {
199354,
225433,
},
["1단계 항구"] = {
199358,
225152,
},
["신속한 베기"] = {
199361,
},
["토끼 잡기"] = {
199363,
},
["결합하는 안개"] = {
199364,
},
["안개의 장막"] = {
199365,
},
["운무의 길"] = {
199366,
},
["샤오하오의 보호"] = {
199367,
},
["레이븐크레스트의 유산"] = {
199368,
},
["연장된 치유"] = {
199372,
},
["위안의 치유"] = {
199377,
},
["저주받은 기수의 영혼"] = {
199378,
231100,
},
["생명 불어넣기"] = {
199380,
},
["순찰자 오레스테스 수호자 소환"] = {
199381,
},
["격분의 고함"] = {
199382,
},
["고통받는 영혼 죽음"] = {
199383,
},
["지축붕괴 표효"] = {
199385,
199389,
},
["애도자 변신"] = {
199386,
},
["덧없는 선물"] = {
199388,
},
["통 호출 대화"] = {
199392,
},
["분쇄 강타"] = {
199394,
199414,
199462,
199504,
199505,
423766,
},
["마일라"] = {
199395,
},
["진보의 행진"] = {
199398,
},
["차원문 도착 대화"] = {
199399,
224948,
},
["우두머리 장례식 도입부 애도 대화"] = {
199400,
},
["지옥 용광로"] = {
199402,
254402,
},
["가시 박힌 혀 확인 오라"] = {
199403,
},
["디자인: 아주 날카로운 예언의 눈"] = {
199417,
},
["디자인: 쾌속의 새벽빛"] = {
199418,
},
["디자인: 강력한 암흑루비"] = {
199419,
},
["일반 트리거 20 (자신 소환)"] = {
199421,
},
["성스러운 의식"] = {
199422,
},
["정화의 심장"] = {
199424,
210540,
},
["지옥 의식"] = {
199426,
199438,
252496,
},
["하이 엘프 시체 RP 완료"] = {
199434,
},
["순간이동: 2-2"] = {
199436,
},
["순간이동: 2-3"] = {
199437,
},
["대화: 달숲 도착"] = {
199439,
},
["저승바람 수확기"] = {
199440,
216708,
},
["응징의 빛"] = {
199441,
},
["시간 부조화"] = {
199442,
},
["제이스 퇴장 대화"] = {
199444,
},
["정신적 외상"] = {
199445,
},
["궁극의 희생"] = {
199452,
},
["거침없는 걸음"] = {
199451,
},
["거침없는 도약"] = {
199453,
},
["축복받은 손길"] = {
199454,
},
["영광의 축복"] = {
199455,
},
["복음 전파"] = {
199456,
},
["트론디르의 화톳불 도우미"] = {
199459,
},
["리 리의 연"] = {
199463,
199464,
202474,
202475,
311877,
},
["풍운 귀환 비행"] = {
199468,
},
["도약 후퇴"] = {
199470,
199474,
199551,
269036,
272418,
373946,
},
["잠식하는 분노"] = {
199472,
199646,
337130,
387065,
387066,
},
["트론디르의 장작더미 불길"] = {
199473,
},
["어깨 밀치기 취소 오라"] = {
199478,
},
["영혼의 연결"] = {
199484,
},
["안개의 정수"] = {
199485,
199563,
199565,
388548,
},
["꿈매듭"] = {
199488,
},
["제이스 도입부 대화"] = {
199489,
},
["몰래 숨어든 악마 실행"] = {
199491,
},
["제이나 퇴장 신호"] = {
199496,
200110,
},
["하늘의 주먹 획득"] = {
199499,
199500,
199501,
200107,
},
["알부르크"] = {
224657,
},
["시간 보충"] = {
199503,
},
["빠른 철수"] = {
199523,
199564,
},
["기사의 용맹"] = {
199524,
213613,
},
["디자인: 수다쟁이 수정"] = {
199526,
},
["정확한 겨냥"] = {
199527,
199803,
338652,
},
["무리와 하나"] = {
199528,
},
["살상 코브라"] = {
199532,
201422,
},
["하이 엘프 시체 조사 시작, 이벤트 보내기, 화염 주문"] = {
199534,
},
["미샤, 돌진!"] = {
199535,
},
["맹금"] = {
199538,
224764,
260331,
},
["성전사의 돌진"] = {
199540,
},
["영광의 군마"] = {
199542,
},
["야외에서 겐 보기 가능"] = {
199550,
},
["악마 공격 클라이언트 장면"] = {
199555,
225500,
225644,
226700,
226847,
},
["잔혹한 공격"] = {
199556,
199557,
},
["철수 종료"] = {
199558,
},
["연 소환"] = {
199559,
266200,
267038,
},
["불의 감지"] = {
199561,
199566,
},
["카라잔 시나리오 시작"] = {
199562,
},
["압도 작동규약"] = {
199571,
},
["안개의 춤"] = {
199573,
388701,
},
["악마 사냥"] = {
199585,
},
["영혼의 소용돌이"] = {
284475,
284478,
284479,
},
["무자비한 포위의 힘"] = {
199590,
},
["바위 절벽의 힘"] = {
199591,
},
["검은 폭풍우의 힘"] = {
199592,
},
["울부짖는 심연의 힘"] = {
199593,
},
["디자인: 호랑이 눈"] = {
199597,
},
["대화: 대드루이드 만나기"] = {
199599,
},
["숨겨진 보물"] = {
199600,
},
["해적 징표"] = {
199603,
},
["침공의 시작: 침묵 지원 - 02 신호"] = {
199610,
},
["장면 전환"] = {
199613,
241195,
453970,
},
["왕들의 결속"] = {
199614,
199620,
199621,
199622,
},
["마르둠 공격: 지옥 살포기 지옥 폭발"] = {
199617,
},
["악마 경비병 변신"] = {
199623,
199635,
199637,
199639,
222311,
},
["크기 증가 15%"] = {
199624,
},
["자신 피해 10%"] = {
199630,
},
["레빌 신호"] = {
199631,
199734,
},
["전설의 무기: 플레이어 선택"] = {
199653,
},
["허수아비 광역 쥐 경고"] = {
199655,
},
["강력한 바위 조각 생성"] = {
199659,
},
["Kill Credit: \"One Small step for Magic\" Ritual Complete"] = {
199660,
},
["가열로 효과"] = {
199664,
},
["위론의 축복"] = {
199665,
389422,
},
["드러난 몸"] = {
199666,
},
["사악한 단검"] = {
199674,
},
["탑 파괴 2"] = {
199675,
218619,
224903,
224904,
},
["탑 파괴 3"] = {
199676,
224905,
},
["아르가노스 상륙 대화"] = {
199677,
},
["우레의 분노"] = {
199681,
},
["번개 집중"] = {
199682,
265515,
265673,
269382,
270890,
},
["마지막 한마디"] = {
199683,
199816,
215776,
263716,
},
["부서진 파멸의 인도자"] = {
199684,
},
["광고 강제 추가"] = {
199688,
199692,
199716,
},
["계속되는 모험 - 퀘스트 완료"] = {
199696,
},
["추종자: 리 리 스톰스타우트"] = {
199697,
},
["덫사냥꾼이 플레이어를 기절시킴"] = {
199698,
},
["덫사냥꾼 트리거 기절"] = {
199702,
},
["끔찍한 수의 군단에 맞서: 지옥 광선"] = {
199707,
},
["끔찍한 수의 군단에 맞서: 지옥 광선 001"] = {
199708,
},
["순간이동: 고룡쉼터 사원"] = {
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
["용암 무기 장착 지속효과"] = {
199715,
},
["두뇌 강제 추가"] = {
199717,
250785,
},
["바리안에게 이동 대화"] = {
199718,
},
["겨울의 장막"] = {
199719,
214975,
228579,
359011,
372114,
372115,
},
["지하 열병"] = {
199722,
},
["생사의 갈림길"] = {
288855,
},
["병균 확산"] = {
199724,
},
["광란의 외침"] = {
199726,
},
["수집 중..."] = {
199728,
203480,
275279,
275280,
278722,
278723,
311733,
311734,
312965,
312966,
377887,
401199,
438781,
1295768,
1295784,
1295787,
},
["레빌 질식"] = {
199735,
},
["룬문자 감시석"] = {
199739,
199769,
},
["교섭"] = {
199743,
},
["악몽의 구속"] = {
199752,
},
["울타레쉬 떨어짐"] = {
199756,
199771,
},
["고서 조사 중"] = {
199759,
},
["일반 트리거 1"] = {
199762,
210121,
227979,
},
["영혼 가두기"] = {
199764,
199766,
},
["강렬한 내리침"] = {
199772,
},
["영혼 흡수 기본"] = {
199781,
},
["티리스팔 숲으로 날아가기"] = {
199782,
199793,
199794,
},
["디자인: 새벽빛 고리"] = {
199783,
},
["디자인: 예언의 고리"] = {
199784,
},
["디자인: 소용돌이 고리"] = {
199785,
},
["전도"] = {
272450,
},
["에메랄드의 꿈으로 사라짐"] = {
199790,
199791,
200640,
206552,
206553,
},
["비전 룬"] = {
199792,
200480,
200483,
200629,
221769,
228518,
386493,
},
["나는 폭풍의 무기다"] = {
199795,
},
["우르속의 보금자리: 시나리오 생성"] = {
199796,
},
["보호의 보주"] = {
199797,
},
["마력 막대"] = {
199800,
338726,
429974,
442274,
470364,
1310147,
},
["샤오하오의 지혜의 안개"] = {
199806,
199875,
199877,
199878,
199879,
199882,
},
["우르속의 보금자리: 1 단계 대화"] = {
199821,
},
["우르속의 보금자리: 시나리오 점수"] = {
199830,
},
["항상 뽑혀 있음"] = {
199832,
},
["안전 낙하"] = {
199835,
231462,
238642,
246137,
255447,
255449,
293000,
334194,
344888,
435101,
438576,
450187,
452003,
1246784,
1247210,
},
["활성화 룬"] = {
199840,
},
["역순 시전"] = {
199843,
200467,
391336,
412385,
},
["다넬 취소"] = {
199846,
},
["머무는 광기"] = {
199849,
},
["영혼을 거두는 자"] = {
199853,
201424,
},
["산레인"] = {
199855,
},
["단계 변화 대화 1"] = {
199857,
},
["단계 변화 대화 2"] = {
199858,
},
["폭풍의 무기 회수"] = {
199860,
199862,
199863,
},
["비전 강화"] = {
220094,
231250,
},
["보호모"] = {
199867,
246839,
266932,
},
["점수 - 시나리오 완료"] = {
199868,
200229,
},
["Warm Up For Shadow Priest Acquisition Scenario"] = {
199874,
},
["셰이룬의 안개"] = {
199887,
199888,
},
["카드가 만나기 점수"] = {
199889,
},
["업그레이드 2.0 - UI 부름 - 주문 강조하지 않음"] = {
199891,
},
["우르속의 보금자리: 무리 1 대화"] = {
199897,
},
["우르속의 보금자리: 무리 2 대화"] = {
199898,
},
["우르속의 보금자리: 무리 3 대화"] = {
199899,
},
["우르속의 보금자리: 무리 4 대화"] = {
199900,
},
["우르속의 보금자리: 무리 5 대화"] = {
199901,
},
["우르속의 보금자리: 무리 6 대화"] = {
199902,
},
["우르속의 보금자리: 무리 7 대화"] = {
199903,
},
["우르속의 보금자리: 4.1 단계 대화"] = {
199904,
},
["우르속의 보금자리: 4.3 단계 대화"] = {
199906,
},
["우르속의 보금자리: 4.5 단계 대화"] = {
199909,
},
["말퓨리온 탈출 대화 1"] = {
199912,
},
["텍스트 첨부 일반 카메라 장면"] = {
199913,
},
["자연의 지배"] = {
199922,
},
["신성 효과"] = {
199932,
},
["7.0 지역 도입부 - 높은산"] = {
199942,
},
["아즈샤라의 눈"] = {
199944,
},
["우르속의 발톱 회수"] = {
199953,
199960,
},
["대화 - 카드가 계단 오름"] = {
199955,
},
["황천 독"] = {
199956,
200036,
},
["간판"] = {
199958,
199959,
},
["대화 - 소환된 카드가 제2부 - 얼라이언스"] = {
199961,
},
["대화 - 소환된 카드가 제2부 - 호드"] = {
199962,
},
["디자인 획득: 마술의 암흑루비 펜던트"] = {
199968,
},
["디자인 획득: 축복받은 새벽빛 메달"] = {
199970,
},
["생명력 집중 연마"] = {
199973,
199998,
},
["디자인 획득: 뒤틀린 혼란석 목장식"] = {
199974,
},
["디자인 획득: 미묘한 암흑루비 펜던트"] = {
199975,
},
["디자인 획득: 평온한 예언의 목걸이"] = {
199976,
},
["디자인 획득: 복수심의 혼란석 목장식"] = {
199977,
},
["달라란 내부 웜홀"] = {
199981,
209230,
},
["디자인 획득: 숲의 소용돌이 아뮬렛"] = {
199979,
},
["대포 탑승"] = {
199980,
},
["디자인 획득: 용맹한 예언의 목걸이"] = {
199982,
},
["디자인 획득: 고대 소용돌이 아뮬렛"] = {
199983,
},
["디자인 획득: 정의의 새벽빛 메달"] = {
199984,
},
["디자인 획득: 피에 굶주린 분노석 목가리개"] = {
199987,
},
["디자인 획득: 냉혹의 분노석 목가리개"] = {
199988,
},
["정신 집중 중단"] = {
199989,
199990,
},
["디자인: 직업별 목걸이"] = {
199991,
},
["지옥 포탄"] = {
200009,
202913,
203701,
229595,
234527,
234546,
254400,
},
["차원문 오작동"] = {
199994,
234815,
},
["카드가와 걷기 점수"] = {
199996,
},
["진드기 장식"] = {
199997,
199999,
200000,
},
["흐릿한 그림자"] = {
200003,
},
["차원문 쇄도"] = {
200005,
200104,
200353,
},
["지옥 파멸"] = {
200006,
200008,
},
["소환된 카드가 제2부 대화 선택기"] = {
200013,
},
["젤리프락스 붙잡기"] = {
200016,
200017,
200018,
},
["대화 - 보랏빛 성채 우두머리"] = {
200019,
},
["전리품 시각 효과"] = {
200020,
},
["벌레내장 소환"] = {
200022,
},
["부식성 흔적"] = {
200031,
200034,
200042,
200043,
},
["간수 소환"] = {
200032,
200038,
200039,
202115,
209260,
},
["벌레내장 취소"] = {
200044,
},
["전쟁 동원 - 포기"] = {
200045,
},
["감시석 활성화"] = {
200047,
},
["대재앙의 악몽"] = {
200067,
221062,
221063,
221068,
221267,
221268,
431587,
431588,
},
["리브스 소환"] = {
200246,
},
["영혼의 감옥"] = {
200063,
},
["비전 효과"] = {
200065,
},
["기복"] = {
200071,
216251,
463865,
},
["물길"] = {
200076,
378413,
},
["혈기"] = {
200079,
223175,
226514,
1245012,
1245965,
1245969,
1245971,
},
["대화 - 의식 알림"] = {
200089,
},
["죽은 자와 저주받은 자"] = {
200094,
202243,
},
["심장 적출"] = {
200095,
},
["6인의 의회 듣기 점수"] = {
200097,
},
["빌린 영혼"] = {
200101,
},
["우두머리의 말 듣기"] = {
200102,
202552,
228893,
},
["순찰자의 그물"] = {
200108,
206755,
},
["수수께끼의 책"] = {
200109,
231937,
},
["해변으로 순간이동"] = {
200112,
},
["저주받은 자의 아귀 획득"] = {
200114,
200134,
200136,
200143,
201206,
},
["장식 - 달라란 차원문"] = {
200127,
},
["빛의 흔적"] = {
200128,
},
["지옥불정령 수호병 소환"] = {
200129,
},
["Sound Test Object Spell"] = {
200137,
},
["특사 만나기 점수"] = {
200138,
},
["대화 - 키린 토 특사"] = {
200141,
},
["회색 구릉지: 레아 도착 대화"] = {
200147,
},
["디자인: 보석이 박힌 자물쇠따개"] = {
200151,
},
["저주받은 자의 아귀"] = {
205138,
},
["대화 - 플레이어 첫 번째 지역 입장"] = {
200165,
},
["Kill Credit: Relic of Ursoc"] = {
200168,
},
["파편 소나기 01"] = {
200169,
203006,
},
["파편 소나기 02"] = {
200173,
},
["지옥표범"] = {
200175,
200176,
},
["악몽들"] = {
200177,
209709,
209905,
},
["고름 도려내기"] = {
440084,
},
["점수 할당, 대상 소환 해제"] = {
200184,
},
["듀로타 지역 오라"] = {
200187,
},
["악몽 수액"] = {
200190,
200191,
212854,
222027,
},
["재활용"] = {
200193,
200355,
205775,
209157,
1229930,
},
["전령 소환"] = {
200197,
413240,
},
["불신임"] = {
200199,
},
["자동 망치 모드"] = {
200204,
200205,
},
["[DNT] Pearl Throw"] = {
200207,
},
["오물 폭발"] = {
229816,
},
["수호 천사"] = {
200209,
345108,
440151,
},
["고장 감지 모드"] = {
200210,
200211,
414476,
},
["간식 배포 모드"] = {
200215,
200216,
},
["반짝이 모드"] = {
200217,
200218,
},
["유인 전투 모드"] = {
200219,
200220,
203465,
203466,
},
["웜홀 생성기 모드"] = {
200221,
200222,
414477,
},
["열기 모루 모드"] = {
200223,
200225,
},
["전쟁의 부름"] = {
200226,
},
["Monkey Test Visual - Primal Rage"] = {
200236,
},
["Monkey Test Visual - Bubble Shield"] = {
200240,
},
["Monkey Test Visual - Electrocute"] = {
200241,
},
["남작 실버 지옥수호병 소환"] = {
200245,
},
["통제불능의 불길"] = {
200249,
200250,
},
["\"호드의 운명 알아내기\" 점수"] = {
200252,
200253,
},
["지옥표범 선물 받기"] = {
200255,
},
["추적자"] = {
200258,
218663,
218664,
218665,
371510,
425702,
},
["곧 공개됩니다."] = {
200259,
},
["뼈파괴 일격"] = {
200261,
},
["타스도라 획득"] = {
200262,
200264,
200267,
200269,
},
["포탑 정신 집중 오라"] = {
200266,
},
["포탑 포격"] = {
200268,
},
["상자에 자브룰 담기"] = {
200270,
},
["지식 연구 퀘스트 수락 점수"] = {
200275,
},
["대화 - 요새 카드가"] = {
200276,
},
["해방 효과"] = {
200277,
233674,
},
["카드가 퇴장 신호"] = {
200278,
},
["자브룰 보내기"] = {
200280,
},
["조율: 출발지에서 최종 도착지로"] = {
200281,
},
["순간이동: 출발지에서 최종 도착지로"] = {
200283,
},
["더해가는 망상"] = {
200289,
},
["고통 증폭"] = {
200290,
},
["날랜 손길"] = {
200293,
},
["지속적 고통"] = {
200295,
},
["암흑 추방"] = {
200296,
},
["은빛 손의 축복"] = {
200298,
},
["은빛 손의 기사"] = {
200302,
211422,
},
["형상의 치유자"] = {
200308,
236245,
236248,
236303,
236310,
236311,
236312,
},
["빛의 기사단"] = {
200311,
},
["차원문에서 생성된 악마 시각효과"] = {
200312,
},
["정의로운 희생"] = {
200316,
},
["타오르는 검댕돌껍질"] = {
200318,
},
["집중 치유"] = {
200326,
272258,
},
["이동술사의 덫"] = {
200330,
200903,
296202,
296204,
301204,
301209,
},
["표범 소멸"] = {
200334,
},
["항상 뽑혀 있음, 오른손용"] = {
200336,
},
["업그레이드 2.0 - 모두 소환 해제"] = {
200337,
},
["악마의 권능 연마"] = {
200339,
},
["악마의 탄력성"] = {
200340,
1266307,
},
["화살 포화"] = {
200343,
200344,
200345,
200643,
208068,
208069,
208071,
235838,
235839,
235840,
284052,
284053,
1308113,
1308116,
},
["상점에 있는 자브룰"] = {
200346,
},
["날뛰는 불길"] = {
200350,
},
["소각기"] = {
200351,
},
["악마의 돌진"] = {
200352,
253036,
253037,
253040,
},
["망상 유도"] = {
200359,
},
["위로 회전"] = {
200360,
},
["아래로 회전"] = {
200361,
},
["왼쪽으로 회전"] = {
200362,
},
["오른쪽으로 회전"] = {
200363,
},
["보석세공기 종료"] = {
200365,
},
["수정 막이"] = {
200367,
},
["지진 카메라 흔들기 10초"] = {
200368,
208447,
227997,
},
["지옥 채찍"] = {
213447,
},
["구원자"] = {
200373,
200376,
270679,
},
["전투 잡담 대화 01"] = {
200375,
},
["Tracking Quest - W1 - Intro to Illidari Complete"] = {
200377,
228347,
},
["전투 잡담 대화 02"] = {
200380,
},
["번영"] = {
200383,
},
["임프의 비"] = {
200398,
},
["강화 모피"] = {
200395,
393618,
},
["우르속의 인내력"] = {
200399,
280013,
280161,
280165,
393611,
},
["야생의 생명력"] = {
200400,
},
["고집불통"] = {
200401,
314344,
},
["영속의 봄"] = {
200402,
},
["상인 기록 초기화"] = {
200403,
},
["빛의 보호"] = {
200407,
216855,
250893,
250895,
414382,
416799,
461243,
},
["톱니 발톱"] = {
200409,
273624,
286673,
286674,
334971,
},
["디자인: 보석 맞추기"] = {
200410,
},
["야수의 인내"] = {
200414,
},
["날카로운 본능"] = {
200415,
},
["토템 쇄도"] = {
200416,
},
["위습 탈것 소환"] = {
200427,
},
["티르의 보호"] = {
200430,
211210,
},
["오큘레스 말머리 01"] = {
200432,
},
["달빛야수의 선물"] = {
200433,
},
["석화!"] = {
200434,
461897,
},
["야만의 발구르기"] = {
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
["포악한 발톱"] = {
200440,
},
["찌릿찌릿"] = {
200445,
},
["곰팔뚝의 힘"] = {
200450,
},
["주문석"] = {
200451,
212225,
},
["발렌드렐 퀘스트 점수"] = {
200456,
},
["산토끼 사로잡기"] = {
200457,
},
["Test Force Cast (JAK)"] = {
200458,
},
["지옥불 대포 주기적인 효과 2"] = {
200462,
224958,
},
["지옥불 대포 주기적인 효과 3"] = {
200464,
224960,
},
["음파 환경 확장기"] = {
210413,
210437,
210624,
225005,
225006,
},
["재설정"] = {
200468,
200469,
296243,
300759,
302377,
302378,
360649,
360650,
360887,
},
["은빛 손의 힘"] = {
200474,
219853,
},
["크기 증가 25%"] = {
200477,
220520,
},
["크기 증가 50%"] = {
200478,
247070,
},
["두 번째 일출"] = {
200482,
278074,
},
["대기 지점"] = {
200484,
200593,
},
["아주 날카로운 심연 호박석 모조품 생성"] = {
200485,
},
["쾌속의 아즈스나이트 모조품 생성"] = {
200486,
},
["강력한 여왕의 오팔 모조품 생성"] = {
200487,
},
["공포사냥개 광란"] = {
200489,
},
["심연의 울부짖음"] = {
201309,
},
["혼돈의 화살 연마"] = {
200501,
456951,
},
["오큘레스 말머리 02"] = {
200505,
},
["대화: 킵의 이야기"] = {
200508,
},
["피 묻은 발톱"] = {
200515,
},
["이온 포"] = {
200520,
},
["지옥불 도끼"] = {
200525,
},
["대화: 코볼트 경비병"] = {
200534,
},
["낫 제공"] = {
200537,
},
["핏자국"] = {
200539,
200553,
223426,
257983,
267231,
317935,
},
["발로른 찌르기"] = {
200543,
},
["대혼란의 약점"] = {
200548,
},
["고기 손질"] = {
474002,
474003,
},
["발로른 죽음"] = {
200558,
},
["상처 핥기"] = {
200561,
235060,
},
["초승달 태우기"] = {
200567,
},
["비행 생명체 소환"] = {
200569,
},
["Kill Credit: Mom'zula"] = {
200578,
},
["오큘레스 말머리 03"] = {
200583,
},
["순간 이동: 출발지 (유목부터)"] = {
200584,
},
["Boost 2.0 [Mage] - Reduce Cooldowns - Blink, Frost Nova"] = {
200585,
},
["타이틀 도입부: 우르속의 보금자리"] = {
200590,
},
["지옥 차원문 열기"] = {
200597,
},
["오큘레스 말머리 04"] = {
200601,
},
["오큘레스 말머리 05"] = {
200602,
},
["오큘레스 말머리 06"] = {
200606,
},
["오큘레스 말머리 07"] = {
200607,
},
["구름"] = {
200610,
},
["광란의 도약"] = {
200618,
263142,
263143,
357828,
},
["광란의 도려내기"] = {
200620,
357827,
},
["시작 점수: 파림 구호"] = {
200622,
},
["비행 지역 - 비행 조련사"] = {
200624,
},
["엄청난 이빨"] = {
200626,
},
["강화된 지옥"] = {
200627,
200634,
},
["반딧불이 유인"] = {
200628,
},
["불안한 비명"] = {
200630,
200631,
},
["발할라 - 사냥터로부터"] = {
200633,
},
["타오르는 조각가"] = {
200637,
200641,
},
["백일홍 향"] = {
200645,
},
["부정한 돌연변이"] = {
201934,
222372,
},
["마르둠 공격: 지옥 살포기 파괴 02"] = {
200649,
},
["아담의 사냥꾼의 징표 오라 무작위"] = {
200650,
},
["티르의 해방"] = {
200653,
},
["끈적끈적한 침"] = {
200661,
},
["거미 변신"] = {
200666,
210292,
210326,
226020,
226055,
228523,
},
["수정에 부딪힘"] = {
200672,
227168,
},
["버그 취소 전환"] = {
200676,
},
["장식 - 무작위 7XP 지옥불 균열 A01 또는 A02 [크기 x0.50]"] = {
200681,
},
["조각난 환영"] = {
200689,
200691,
200692,
200696,
200701,
200702,
},
["바라딘 집행단의 훈장"] = {
200707,
},
["헬스크림 세력단의 훈장"] = {
200710,
},
["공허의 계단"] = {
200718,
},
["화산 붕괴"] = {
217353,
217357,
241903,
},
["천체의 억수"] = {
200726,
},
["Boost 2.0 [Mage|Frost] - Advanced Combat A - Watcher"] = {
200727,
},
["맘쥴라의 징표"] = {
200730,
},
["맘쥴라의 사냥꾼 소환"] = {
200731,
},
["공수 자극제"] = {
200733,
},
["Glide (TEST)"] = {
200734,
},
["특별함 선택"] = {
200736,
},
["Glide (TEST, FOTF)"] = {
200737,
},
["전문화 활성화"] = {
200749,
218386,
300166,
},
["숨바꼭질은 끝났다: 안광 01 [여성]"] = {
200754,
},
["불안정한 하수인"] = {
200756,
},
["어둠칼날"] = {
246332,
},
["위안의 어둠"] = {
200759,
393970,
393971,
},
["대지의 뿌리"] = {
200760,
},
["끔찍한 수분"] = {
200764,
},
["오딘에게 도전"] = {
200765,
227299,
},
["밀어붙이는 돌진"] = {
200768,
200769,
200770,
200771,
},
["나이트본 마법검"] = {
200777,
},
["휘감는 그림자"] = {
200778,
459541,
},
["기술 확장"] = {
200780,
},
["고대의 물약 \"마시기\""] = {
200784,
},
["좀비화"] = {
200787,
202888,
413830,
},
["비전 활성화"] = {
200790,
229818,
},
["길니아스 그리핀 타기 (시험용)"] = {
200791,
},
["나이트본 지팡이"] = {
200794,
},
["나이트본 방패"] = {
200796,
},
["유랑도로 날아가기"] = {
200799,
217818,
217819,
217820,
},
["나무"] = {
200807,
},
["Cata Timewalking Marker"] = {
200811,
},
["핏빛 발톱"] = {
200814,
200815,
},
["썩어가는 대지"] = {
200817,
},
["쌍둥이 달빛섬광"] = {
372567,
},
["간청"] = {
338294,
},
["대화 - 명사수 - 오레스테스 죽음"] = {
200832,
},
["흐느끼는 천사 지역 트리거"] = {
200835,
254191,
},
["흐느끼는 천사 효과"] = {
200837,
},
["바실리스크 먹이주기"] = {
200842,
201383,
},
["업그레이드 2.0 [마법사|화염] - 고급 전투 B - 몰아치는 열기 초시계 사용"] = {
200843,
},
["캐릭터 업그레이드 2.0 [마법사|냉기] - 고급 전투 B - 감시자"] = {
200844,
},
["오레스테스 토르비스"] = {
200848,
},
["천벌과 분노"] = {
200849,
386045,
392936,
392937,
},
["고탄력 모피"] = {
200850,
200940,
200941,
200942,
200943,
200944,
200945,
},
["잠자는 자의 분노"] = {
200851,
},
["피투성이 모피"] = {
200854,
201671,
1307881,
},
["악몽의 선물"] = {
200855,
},
["통제불능의 분노"] = {
200856,
},
["전쟁의 상흔"] = {
200857,
200954,
},
["피열풍"] = {
200859,
273423,
273428,
},
["비할 데 없는 힘"] = {
200860,
200977,
},
["분노의 광전사"] = {
200861,
},
["조작대 과충전"] = {
200862,
},
["오큘레스 수호자 소환"] = {
200864,
},
["소환 유지: 오큘레스 수호자"] = {
200865,
},
["죽음의 돌 시각효과"] = {
200867,
},
["삼원소의 대가"] = {
200868,
},
["헬리아의 분노"] = {
200870,
200980,
},
["혼돈의 집중"] = {
200871,
200876,
383485,
383486,
},
["오딘의 용사"] = {
200872,
200986,
},
["오딘의 불길"] = {
200874,
},
["돌격전차"] = {
200875,
201009,
280731,
383290,
383292,
393967,
393968,
},
["시각효과"] = {
200882,
292930,
306443,
306939,
306950,
306951,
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
1224529,
1224530,
1224549,
1224648,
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
["환영 결속"] = {
200887,
},
["악마사냥꾼 날개"] = {
200888,
},
["제이스 다크위버 소환"] = {
200891,
},
["나이트 엘프 석상 범위 트리거"] = {
200915,
},
["나이트 엘프 석상 효과"] = {
200917,
},
["지옥 방패 작렬"] = {
200919,
205080,
},
["새로운 시작"] = {
200920,
},
["빛 감쇠"] = {
200923,
},
["발렌드렐 퀘스트 점수 3"] = {
200925,
},
["이벤트 보내기 - 오레스테스 죽음 시작 RP"] = {
200927,
},
["하지"] = {
200928,
},
["혼돈 베기"] = {
200930,
222623,
},
["죽음의 돌"] = {
200932,
},
["보석 제작"] = {
200934,
212125,
212134,
212137,
398430,
},
["쐐기 보루"] = {
200936,
200938,
200939,
200950,
},
["주둔지 추종자: 리 리"] = {
200955,
},
["치유의 우상"] = {
200964,
200965,
},
["Kill Credit: Speak to Dorion"] = {
200967,
},
["소환: 도리온"] = {
200973,
},
["데우기"] = {
200981,
},
["발렌드렐 죽음의 손길 트리거"] = {
200982,
},
["오큘레스 전투 스웬"] = {
200983,
},
["케스라조르의 폭발성 눈"] = {
200987,
200998,
200999,
},
["보물 고블린 시각 효과"] = {
200989,
},
["주기적 강화"] = {
200991,
},
["맹렬한 공격"] = {
200992,
200994,
444694,
},
["초록색 눈"] = {
200995,
},
["별과의 접촉"] = {
200997,
},
["Cataclysm Timewalking Marker"] = {
201001,
},
["슬래그해머와 동행"] = {
201002,
201004,
201005,
},
["차원 방어"] = {
201011,
},
["오라 취소: 오큘레스 소환 유지"] = {
201017,
},
["비전 공격"] = {
1250550,
1250555,
1277451,
},
["케스라조르의 침투하는 눈"] = {
201035,
},
["침투하는 그림자"] = {
205015,
},
["광기의 샘"] = {
1282613,
1282673,
},
["비전 주입"] = {
201053,
201059,
225291,
300371,
300839,
300860,
300864,
300899,
300900,
300901,
300902,
307126,
307152,
307155,
307156,
307158,
409338,
409339,
410678,
472965,
},
["스웬 전투 오큘레스"] = {
201054,
},
["오큘레스의 화살 (목표)"] = {
201056,
},
["스웬 등장 전환"] = {
201058,
},
["광기의 물약"] = {
201061,
},
["쓰러뜨리기!"] = {
201062,
},
["활동과다"] = {
201063,
201064,
},
["Lightforged Battery Cleanup"] = {
201069,
},
["거보글의 반짝이는 미끼"] = {
201323,
},
["움켜쥐는 뿌리"] = {
201073,
354587,
354588,
},
["Boost 2.0 [Mage] - Area Trigger - Short Cooldowns"] = {
201074,
},
["뱀 사냥꾼 (교체)"] = {
201078,
},
["모크나탈의 길"] = {
201082,
},
["파티 참여"] = {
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
["사로잡힘"] = {
201089,
211680,
332278,
334589,
356130,
387561,
398902,
405602,
1272816,
},
["수호물 재점화: 악마사냥꾼 수호물 투사체"] = {
201109,
},
["끔찍한 수의 군단에 맞서: 안정기 파괴 02"] = {
201111,
},
["안정기 파괴"] = {
201112,
},
["여왕 알현: 퀘스트 수락"] = {
201114,
},
["군단 공격 명령 하달: 퀘스트 수락"] = {
201115,
},
["리 리 확인"] = {
201116,
},
["뿌리 폭발"] = {
201123,
201129,
201145,
},
["폭발 신호 02"] = {
201130,
},
["스웬 죽음"] = {
201131,
},
["Thwen Kill Credit"] = {
201132,
},
["군단 차원문 신호"] = {
201137,
},
["빙결 풀려남"] = {
201142,
},
["군단 차원문 알림"] = {
201144,
206348,
206349,
},
["실성"] = {
312677,
},
["Kill Credit: FTW-001 located"] = {
201154,
},
["스웬 등장 순간이동으로 나가기"] = {
201156,
},
["생명력 11 이상일 때 발동"] = {
201160,
},
["반응 - 생명력 11 이상"] = {
201161,
},
["생명력 99 이상일 때 발동"] = {
201162,
},
["반응 - 생명력 99 이상"] = {
201164,
},
["추종자: 루루벨 피즐뱅"] = {
207253,
},
["소환의 대가"] = {
201169,
204551,
212628,
1240189,
},
["무성한 생명"] = {
201180,
201181,
201182,
201183,
},
["피어나는 부패"] = {
201185,
},
["거북 소환"] = {
201187,
},
["쌍둥이 영혼"] = {
201190,
},
["오큘레스 운반 중"] = {
201194,
225473,
},
["오큘레스 운반"] = {
201195,
},
["어둠의 결합"] = {
201196,
252875,
},
["달라란 순간이동"] = {
201197,
225925,
},
["강철 덫 전문가"] = {
201199,
},
["오큘레스 부축하기"] = {
201200,
},
["이중 휘두르기"] = {
201203,
201225,
},
["Kill Credit: \"A Desperate Journey\" Wave 1"] = {
201204,
},
["연맹 전당 전환"] = {
201205,
205574,
},
["라벤홀트 급사"] = {
201208,
},
["폭풍으로 벼려낸 자 소환"] = {
201209,
201221,
},
["급사 죽이지 않기"] = {
201212,
},
["폭풍으로 벼려낸 파멸자 소환"] = {
201215,
},
["동면 성장"] = {
201216,
},
["Kill Credit: \"A Desperate Journey\" Wave 2"] = {
201218,
},
["파괴의 발톱"] = {
201219,
427670,
472544,
},
["피의 공격"] = {
201226,
201229,
201231,
436209,
},
["열기..."] = {
201228,
210480,
259152,
370789,
370881,
},
["동면 성장 타이머"] = {
201230,
},
["전갈 전달"] = {
201234,
323382,
},
["엘레멘티움 다람쥐 폭탄"] = {
201240,
201241,
201243,
},
["고대 나이트 엘프 투구"] = {
201244,
},
["우리 폭발"] = {
201252,
210482,
},
["봉인된 편지"] = {
201264,
214082,
},
["붕괴하는 어둠"] = {
303517,
},
["구속된 격노수호병"] = {
201258,
},
["구속된 지옥수호병"] = {
201260,
},
["7.0 유물 - 죽음의 기사"] = {
201261,
223398,
226528,
},
["구속된 지옥 군주"] = {
201262,
},
["폭탄 해체"] = {
201265,
470522,
470525,
470526,
470527,
470528,
470529,
},
["지옥불 뱉기"] = {
213595,
213596,
213597,
213599,
},
["피폭탄"] = {
201272,
254153,
1302085,
1308982,
},
["찢긴 편지"] = {
201275,
201292,
},
["전우는 절대 포기하지 않는다"] = {
201277,
},
["Kill Credit: \"A Desperate Journey\" Wave 3"] = {
201280,
},
["바위뿔 수사슴"] = {
201284,
},
["울리는 포효"] = {
201289,
},
["안개파괴자 투사체"] = {
201294,
},
["다람쥐 확산 폭탄"] = {
201302,
201305,
201311,
201313,
201443,
},
["변신: 산 배회자"] = {
201316,
},
["우두머리 드러내기 장면: 암흑 사제"] = {
201321,
},
["취소/완료 장면 - 암흑 사제 우두머리 드러내기"] = {
201322,
},
["비밀 문 활성화"] = {
201324,
209893,
},
["영구 죽은 척하기 (생성, 추적 불가, 기절 안 함)"] = {
201326,
},
["고문 보너스 강화 효과"] = {
201327,
},
["피의 약속"] = {
201340,
201342,
201374,
202351,
202352,
},
["전투"] = {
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
["잠행"] = {
201347,
223587,
226394,
},
["훈훈한 잔칫상"] = {
462857,
1232247,
},
["닭떼 로켓"] = {
201356,
},
["쌍룡차기"] = {
201357,
},
["나이트본 차원문"] = {
201358,
210559,
},
["변신: 바위뿔 수사슴"] = {
201366,
},
["변신: 뾰족털가죽 곰"] = {
201367,
},
["천상의 심판"] = {
201378,
},
["소환의 문 - 학자 솔게이즈"] = {
201373,
},
["닭 무리 로켓"] = {
201384,
201385,
201386,
},
["토륨 로켓닭"] = {
201392,
201393,
},
["니스카라 차원문 소환 시각 효과"] = {
201398,
},
["공포의 불지옥"] = {
201399,
},
["악마파멸자"] = {
255653,
473355,
},
["오큘레스 내려놓기"] = {
201412,
},
["정화의 보루"] = {
202052,
},
["시험생산품 X"] = {
201415,
},
["흐느끼는 천사 포기"] = {
201417,
},
["지옥의 손 소리"] = {
201418,
},
["악마 분쇄"] = {
201429,
},
["과부하된 엘레멘티움 다람쥐 폭탄"] = {
201432,
201433,
},
["우리 조각내기"] = {
201437,
},
["강화된 토륨 로켓닭"] = {
201438,
201439,
},
["토륨 도금"] = {
201441,
},
["오큘레스 굶주림 상태"] = {
201446,
},
["오큘레스 마나 공급"] = {
201448,
201449,
1270658,
},
["오큘레스 강화"] = {
201450,
},
["억눌린 격노"] = {
201454,
},
["치명적 혼돈"] = {
201455,
320413,
},
["혼돈의 환영"] = {
201456,
240104,
},
["날카로운 글레이브"] = {
201457,
},
["악마의 진노"] = {
201458,
},
["일리다리의 지식"] = {
201459,
389696,
},
["방출된 악마"] = {
201460,
},
["해적 응원"] = {
201462,
},
["기만자의 격노"] = {
201463,
202120,
},
["일리다리의 격노"] = {
201467,
201627,
201628,
201789,
202796,
202799,
202809,
},
["악마의 속도"] = {
201469,
},
["일리다리의 분노"] = {
201472,
217060,
217070,
226948,
},
["기만자의 고뇌"] = {
201473,
},
["항해 시작"] = {
201474,
201475,
202180,
206911,
206917,
},
["기생 탈취"] = {
201486,
},
["위습 지역 트리거"] = {
201509,
},
["위습 효과"] = {
201510,
},
["확장"] = {
201518,
},
["말살의 공격"] = {
201519,
},
["무리 어미"] = {
201522,
236180,
236181,
},
["굳은 토사물"] = {
201569,
201571,
201592,
201624,
},
["생명력 25%로 설정 및 죽음 애니메이션 (생성)"] = {
201570,
},
["밀리피센트의 분노"] = {
201572,
},
["대화 - 레빌 호위"] = {
201575,
201576,
201577,
202016,
},
["오라 - 전투검 시각효과"] = {
201578,
},
["비전 타락"] = {
201579,
},
["초강력 축소화 터보 광선"] = {
201581,
},
["설계도: 자동 망치"] = {
201584,
},
["설계도: 총기 장착 투구"] = {
201585,
},
["설계도: 휴대용 탄환포"] = {
201587,
},
["설계도: 화약 폭탄"] = {
201588,
},
["설계도: 리브스 전지"] = {
201590,
},
["설계도: 리브스 모듈: 수리 모드"] = {
201593,
},
["설계도: 음파 환경 확장기"] = {
201596,
},
["Kill Credit: Pathfinder Linny"] = {
201601,
},
["설계도: 달라란 내부 웜홀 생성기"] = {
201602,
},
["설계도: 펌프 연사식 붕대총"] = {
201603,
},
["무리 어미 대상 효과"] = {
201604,
},
["설계도: 리브스 모듈: 폭죽 터뜨리기 모드"] = {
201605,
},
["설계도: 총기 장착 신발"] = {
201606,
},
["설계도: 총기 꾸러미"] = {
201607,
},
["설계도: 고장 감지 변환기"] = {
201608,
},
["설계도: 더 나은 투구총"] = {
201611,
},
["설계도: 트리거"] = {
201612,
},
["설계도: 리브스 모듈: 고장 감지 모드"] = {
201613,
},
["설계도: 리브스 모듈: 유인 전투 모드"] = {
201614,
},
["설계도: 블링트론의 회로 설계 예제"] = {
201615,
},
["설계도: 리브스 모듈: 반짝이 모드"] = {
201616,
},
["시체 탐색"] = {
201621,
312269,
},
["영혼 수확자 파괴"] = {
201623,
},
["특별한 시야"] = {
201626,
238468,
311928,
319629,
},
["달빛 수호자 인장 파괴"] = {
201630,
},
["눈"] = {
201649,
1259783,
},
["다르그룰 능력 호출 01"] = {
201659,
},
["다르그룰 능력 호출 02"] = {
201661,
},
["다르그룰 능력 호출 03"] = {
201663,
},
["다르그룰 능력 호출 04"] = {
201665,
},
["다르그룰 능력 호출 05"] = {
201666,
},
["마나마귀 주기적 트리거"] = {
201667,
},
["이세라가 악몽에게 - 말머리 주기 트리거"] = {
201675,
},
["달팽이 판매"] = {
201682,
},
["살 파먹는 달팽이"] = {
201687,
201688,
201689,
},
["달팽이 껍질 투척"] = {
201691,
},
["군단 연금술사"] = {
201697,
},
["군단 마법부여사"] = {
201698,
},
["군단 대장장이"] = {
201699,
},
["군단 기계공학자"] = {
201700,
},
["군단 응급치료사"] = {
201701,
},
["군단 약초채집가"] = {
201702,
},
["군단 주문각인사"] = {
201703,
},
["군단 보석세공인"] = {
201704,
},
["군단 가죽세공인"] = {
201705,
},
["군단 무두장이"] = {
201707,
},
["군단 재봉술사"] = {
201708,
},
["군단 요리"] = {
201710,
264644,
264645,
},
["대학 열쇠"] = {
201711,
},
["버섯 판매"] = {
201713,
},
["냠냠!"] = {
201715,
},
["폭발하는 수액"] = {
201949,
320113,
320115,
334579,
341593,
341595,
343999,
344000,
},
["달내림 마나마귀 소환"] = {
201717,
227375,
},
["신록의 감시자 치유"] = {
201718,
},
["해저 탐험 장비"] = {
201720,
},
["독 면역"] = {
201723,
},
["공격대 치유"] = {
201725,
},
["카즈고로스의 망치 활성화"] = {
201727,
},
["엘룬의 눈물 활성화"] = {
201728,
},
["아그라마르의 아이기스 활성화"] = {
201730,
},
["골가네스의 해일석 활성화"] = {
201731,
},
["싹쓸바람의 고함"] = {
201736,
},
["뼈다귀 방출 의식"] = {
201743,
201744,
},
["무기 조준경"] = {
201746,
},
["칼 정신집중"] = {
201750,
},
["최면 버섯"] = {
201755,
},
["뼈 수집가"] = {
201768,
},
["결박의 손길"] = {
201769,
},
["칼 집기"] = {
201775,
},
["칼 획득"] = {
201776,
201777,
201778,
},
["검은 제국의 비수"] = {
205774,
},
["버섯!"] = {
201781,
201782,
},
["침입자 경보!"] = {
201785,
201786,
282974,
},
["무자비한 힘의 강타"] = {
201787,
205003,
232054,
},
["대화 - 디콘의 죽음"] = {
201791,
},
["공포의 제독 엘리자 드러내기"] = {
201794,
},
["카메라 진동 - 큼"] = {
201795,
201797,
},
["거인 발톱"] = {
202047,
},
["썩은 생선뼈"] = {
202082,
},
["악취 나는 바다달팽이"] = {
202078,
},
["돌려보내기"] = {
401317,
},
["가방 속 해골"] = {
201840,
201843,
},
["무리 고속 번식"] = {
201844,
},
["폭풍쇄도"] = {
201846,
276726,
466486,
},
["가짜 유물 생성"] = {
201849,
},
["살충제"] = {
204482,
},
["악마 군주 소환 해제"] = {
201855,
},
["붉은해적단 폭격"] = {
201856,
201871,
201906,
201907,
},
["어두운 영혼"] = {
201862,
},
["무리의 부름"] = {
201863,
201866,
201868,
224661,
239669,
239671,
438249,
438877,
438879,
438883,
},
["저주받은 마음"] = {
201870,
},
["굽이치는 가속"] = {
201874,
201876,
},
["저주받은 여왕고기 낚시"] = {
201880,
201921,
201927,
},
["이끼아가미 농어 낚시"] = {
201881,
201922,
201928,
},
["높은산 연어 낚시"] = {
201882,
201923,
201929,
},
["폭풍가오리 낚시"] = {
201883,
201924,
201930,
},
["룬비늘 잉어 낚시"] = {
201884,
201925,
201931,
},
["검창꼬치 낚시"] = {
201887,
201926,
201932,
},
["그림자 미끼 상태"] = {
201888,
},
["보이지 않는 흐름"] = {
201891,
216426,
216438,
363768,
363769,
363770,
382194,
383235,
},
["염수 정신 집중"] = {
201893,
},
["야수 동료"] = {
201894,
},
["조류 포자"] = {
201895,
},
["심연의 부름"] = {
201896,
259148,
264595,
264940,
266494,
270186,
270483,
271028,
278313,
369605,
446079,
446081,
464931,
},
["어둠의 흡수 2"] = {
201905,
},
["토템의 전사"] = {
201911,
},
["대화 - 자카이즈에게 죽음을"] = {
201917,
},
["바실리스크 훈제장"] = {
201936,
},
["바실리스크 고기"] = {
201937,
},
["수호자의 포효"] = {
201940,
},
["파괴공작원 생성 시각효과"] = {
201942,
},
["꽝, 다음 기회에"] = {
201943,
},
["수면 장력"] = {
201944,
216441,
436294,
},
["피 낚시"] = {
201945,
},
["미끼의 대가"] = {
201946,
},
["가자미의 길"] = {
201952,
216425,
},
["재활성화"] = {
241313,
311031,
311032,
384045,
397702,
1235818,
1240165,
},
["총기 장착 투구"] = {
201979,
},
["수액 담긴 병"] = {
201980,
201999,
},
["시체색"] = {
201995,
},
["저주받은 자의 선물"] = {
201997,
201998,
},
["구린얼굴 위협 VO"] = {
202000,
},
["오염된 손"] = {
202001,
},
["거미 도구"] = {
202008,
202009,
202010,
},
["장식 - 신성 수호"] = {
202014,
202015,
},
["포식자"] = {
202021,
260257,
421693,
422137,
430664,
449864,
},
["이벤트 보내기 및 오라 취소"] = {
202029,
},
["낚시 숙련도"] = {
202030,
},
["칼날이빨"] = {
202031,
391722,
},
["삐죽삐죽한 상처"] = {
202032,
1265044,
},
["용맹의 전당 시나리오 시작 대화"] = {
202036,
},
["고서 파괴"] = {
202038,
295970,
},
["공포의 검"] = {
202040,
202049,
202182,
202183,
224571,
224582,
343142,
343143,
},
["무리의 수호자"] = {
202043,
378986,
378987,
395336,
},
["사제 전령 소환"] = {
202051,
226409,
226412,
},
["장식 - 신성 미리 시전 및 신성한 섬광 시전"] = {
202053,
},
["멀록의 축복"] = {
202056,
},
["엘룬의 인도"] = {
202060,
273609,
},
["뼈 무기"] = {
202061,
255265,
},
["엉겅퀴잎 요마의 축복"] = {
202067,
},
["알 잉태"] = {
202069,
},
["깊은 열상"] = {
202070,
},
["뼈 공격"] = {
202071,
208139,
},
["정강이뼈"] = {
202072,
208140,
},
["분노한 짓이기기"] = {
202076,
202085,
},
["로르라실 드루이드"] = {
202091,
},
["변장02"] = {
202096,
},
["생선 떨어뜨리기"] = {
202099,
},
["뼈 투척"] = {
202104,
260136,
370598,
1229728,
1229729,
},
["식전주"] = {
202107,
},
["티리스팔에 있는 파올 소환"] = {
202109,
202112,
},
["지옥 도려내기"] = {
202111,
202114,
216950,
},
["메피스트로스 1"] = {
202116,
},
["메피스트로스 2"] = {
202117,
},
["메피스트로스 3"] = {
202118,
},
["바스틸락스 4"] = {
202119,
},
["최면 구름 충전"] = {
202121,
},
["뜨거운 맥즙"] = {
202126,
410346,
410364,
},
["영혼 뜯어내기"] = {
202128,
202177,
232706,
},
["드록 변장"] = {
202129,
},
["게걸스러운 파리"] = {
202130,
202132,
},
["무시무시한 탈태"] = {
220841,
},
["침묵의 인장"] = {
202137,
204490,
207682,
208709,
320417,
389809,
},
["사슬의 인장"] = {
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
["불행의 인장"] = {
202140,
207684,
207685,
208714,
389813,
1223443,
1223451,
1223452,
},
["고드름 녹이기"] = {
202141,
},
["트리거: 말케스 처치"] = {
202144,
},
["텅빈 에너지"] = {
202146,
205270,
},
["나이트본의 은총"] = {
202148,
},
["Doug Test - Frontal Cone AOE Blizzard"] = {
202150,
},
["소환: 브란돌프에서 야를에게"] = {
202151,
},
["하임달 패배 대화"] = {
202152,
},
["오딘 VO - 사냥터 도입 부분"] = {
202153,
},
["지옥 채우기"] = {
202154,
},
["부식성"] = {
202158,
1289611,
},
["오딘 VO - 펜리르와 하임달 패배"] = {
202159,
},
["해악 방지"] = {
202162,
},
["뛰어난 도약"] = {
202163,
202164,
},
["예견된 승리"] = {
202166,
202168,
283429,
296920,
458055,
1217880,
1235382,
},
["군단 침공 (소형) 조건 주문"] = {
202170,
},
["군단 침공 (소형) 조건 주문 취소"] = {
202172,
},
["골리앗의 파멸"] = {
202173,
202323,
},
["침공 퀘스트 (소형) 초기화"] = {
202176,
},
["대재앙 회전베기"] = {
202179,
},
["거인학살자의 창"] = {
202187,
202189,
202190,
202191,
202194,
202201,
203117,
},
["인도된 명상"] = {
202200,
202248,
},
["사냥꾼 소환 바실리스크"] = {
202203,
},
["공포의 폭격"] = {
202211,
202215,
},
["장식 - 보라색 고양이 표시 상태 (5.00)"] = {
202212,
},
["플레이어 시전 VO 마법"] = {
202213,
},
["하늘"] = {
202216,
207069,
},
["아래턱 공격"] = {
202217,
221380,
450718,
},
["Kill Credit: Toryl Found (Threat List)"] = {
202219,
},
["토릴 변신"] = {
202221,
202865,
},
["휘감는 발톱"] = {
202226,
},
["Kill Credit: Toryl Found (Aura Threat List)"] = {
202234,
},
["귀중한 경주용 달팽이"] = {
202241,
},
["대화 - 유물과 함께 귀환"] = {
202250,
},
["충전된 생기"] = {
202251,
},
["거인학살자의 분노"] = {
202258,
},
["뒤틀린 단검"] = {
202260,
},
["별가루의 흔적"] = {
202263,
},
["발화 숨결"] = {
202272,
},
["칼더의 오라 제거"] = {
202276,
},
["위습의 흔적"] = {
202279,
},
["아이나르 소환"] = {
202281,
202549,
},
["아이나르의 오라 제거"] = {
202282,
},
["대화 - 레빌 도입부"] = {
202283,
},
["벌꿀술 잔"] = {
202284,
202285,
202287,
202298,
},
["양조사 지팡이 미장착 지속 효과"] = {
202286,
},
["강건함"] = {
202297,
341114,
341115,
},
["칼날 깃털"] = {
202302,
},
["엄습하는 학살"] = {
202306,
202309,
227585,
},
["군단 포로"] = {
202308,
},
["얼어붙은 기둥"] = {
202313,
},
["전투의 열정"] = {
202316,
316045,
1246780,
1295735,
},
["순간이동: 사제 연맹 전당"] = {
202324,
},
["막강한 강타"] = {
466835,
472215,
},
["밀하우스의 만족"] = {
202329,
},
["Larry Test"] = {
202334,
202336,
235545,
},
["이중 맥주통"] = {
202335,
202346,
},
["잠복 가시"] = {
202337,
},
["별의 군주"] = {
202345,
},
["항성의 섬광"] = {
366653,
1223418,
},
["요리 연구 - 정강이 살코기"] = {
202349,
},
["수정 고문"] = {
202358,
},
["고대의 축복"] = {
206492,
206498,
251729,
352105,
352106,
352107,
},
["얕은 무덤"] = {
202363,
1262646,
1263115,
1276640,
},
["오딘의 축복 취소"] = {
202366,
225585,
},
["힘센 황소의 발차기"] = {
202370,
202372,
227996,
},
["달의 어두운 이면"] = {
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
["나는 셰이룬, 안개의 지팡이다"] = {
202385,
},
["황혼의 반짝임"] = {
202386,
310741,
},
["성전사의 불길"] = {
202390,
},
["브란돌프의 감화"] = {
202393,
},
["요리 연구 - 들새 알"] = {
202395,
},
["요리 연구 - 누린내가 나는 커다란 갈비"] = {
202396,
},
["요리 연구 - 기름진 곰 스테이크"] = {
202397,
},
["요리 연구 - 지맥 피"] = {
202398,
},
["요리 연구 - 저주받은 여왕고기"] = {
202399,
},
["요리 연구 - 이끼아가미 농어"] = {
202400,
},
["요리 연구 - 높은산 연어"] = {
202401,
},
["요리 연구 - 폭풍가오리"] = {
202402,
},
["요리 연구 - 룬비늘 잉어"] = {
202403,
},
["요리 연구 - 검창꼬치"] = {
202404,
},
["요리 연구 - 베이컨 덩어리"] = {
202405,
},
["으스름 암초로 이동"] = {
202407,
},
["치유 차"] = {
202415,
},
["연맹 결성"] = {
202418,
},
["꿰뚫는 태양빛"] = {
202426,
},
["마법 상쇄"] = {
202428,
353502,
353503,
},
["카타린이 브란돌프에게"] = {
202429,
},
["자연의 균형"] = {
202430,
279649,
279652,
},
["별의 낫"] = {
202433,
},
["셰이룬 - 안개의 지팡이 회수 중"] = {
202436,
202437,
202438,
},
["쏟아지는 별"] = {
202445,
1271206,
},
["사쉬즈타르 구속"] = {
202450,
},
["사쉬즈타르 구속 해제"] = {
202452,
},
["물보라 효과"] = {
202456,
},
["사제 연맹 결성"] = {
202457,
},
["피올리크에서 브란돌프에게"] = {
202459,
},
["가득한 행운"] = {
202460,
202468,
216913,
216915,
},
["저주받은 칼끝"] = {
202463,
},
["태양섬광 그을음"] = {
202466,
},
["레이스 생성 효과"] = {
202467,
},
["조건 - 허수아비 조건 완료"] = {
202469,
},
["솔스텐 순간이동"] = {
202471,
202479,
},
["가장무도회"] = {
211086,
211135,
213213,
230370,
232767,
},
["울둠으로 날아가기"] = {
202478,
},
["사막으로 날아가기"] = {
202481,
},
["부글거리는 수액"] = {
202483,
202487,
},
["이동술 신호 장치"] = {
202488,
202581,
222981,
223069,
223077,
230915,
230916,
},
["순간이동: 연맹 결성 후"] = {
202491,
},
["레빌 설득함"] = {
202502,
},
["레빌 패배"] = {
202503,
202504,
},
["칼춤 무희"] = {
202507,
},
["수액 딱정벌레 소환"] = {
202513,
202526,
},
["운명의 갈증"] = {
202514,
},
["멀리 보내기"] = {
202515,
},
["치유주"] = {
305959,
},
["점괘의 일격"] = {
202521,
},
["총잡이"] = {
202522,
},
["상쾌한 산들바람"] = {
202523,
353508,
353509,
353557,
},
["운명의 인도자"] = {
202524,
},
["행운의 일격"] = {
202530,
},
["유령의 보호막"] = {
202533,
202534,
202536,
},
["연맹 결성됨"] = {
202537,
},
["용사: 바네사 밴클리프"] = {
202538,
},
["토릴 무작위 길 트리거"] = {
202546,
},
["붕대 적용"] = {
202550,
},
["사쉬즈타르 흡수"] = {
202551,
},
["자연과의 대화"] = {
202556,
},
["검은 물 점수"] = {
202558,
},
["차디찬 복수"] = {
202560,
1234772,
},
["굳건한 의지"] = {
202561,
279996,
},
["시체 생성"] = {
202564,
202565,
},
["꿰뚫는 시야"] = {
202568,
},
["복수심: 복수"] = {
202573,
},
["복수심: 고통 감내"] = {
202574,
},
["안개장"] = {
202577,
},
["바다 걷기의 비약 마시기"] = {
202578,
},
["요리 연구 - 고등어 포"] = {
202580,
},
["포르갈라쉬의 선수상 끌고 가기"] = {
202582,
},
["지옥 발구르기"] = {
217931,
248506,
},
["소환: 포르갈라쉬의 선수상"] = {
202584,
},
["용비늘 방어구"] = {
202589,
},
["필사의 연계"] = {
202593,
262029,
262144,
339386,
401308,
},
["참전"] = {
202602,
202603,
232342,
235105,
240256,
248518,
288281,
288524,
},
["순간이동: 중심지"] = {
202605,
224236,
232241,
263029,
},
["설계도: 리브스 모듈"] = {
202616,
},
["[DND]Boost 2.0 - Target Dummy NPC Pointer"] = {
202617,
},
["투시력: 대화"] = {
202620,
},
["간수의 우리"] = {
202621,
357358,
},
["바람을 타고 하늘로 - 포기"] = {
202629,
202630,
202632,
},
["으아아악!"] = {
202637,
},
["온아라 소환"] = {
202640,
},
["점수 - 카라잔 차원문"] = {
202641,
},
["오큘레스 말머리 08"] = {
202643,
},
["얼어붙은 왕좌로 순간이동"] = {
236244,
},
["시험용 펌프 연사식 붕대총 - 치유 효과"] = {
202647,
},
["시험용 펌프 연사식 붕대총 - 버전 1"] = {
202649,
},
["그림자 휩쓸기"] = {
202650,
202677,
202682,
202694,
234440,
},
["시험용 펌프 연사식 붕대총 - 버전 2"] = {
202651,
},
["흡혈귀의 입맞춤"] = {
202652,
202676,
202766,
},
["총 조정"] = {
202653,
202655,
},
["시험생산형 펌프 연사식 붕대총 - 버전 3"] = {
202657,
},
["피의 군단"] = {
202659,
},
["순간이동: 엘룬에스의 폐허"] = {
202664,
},
["공포의 검의 저주"] = {
208245,
},
["공허의 신 변환"] = {
202678,
},
["히드라 머리"] = {
202680,
202681,
},
["영웅의 결의"] = {
202685,
419265,
},
["붕대총 오라"] = {
202692,
},
["탁탁의 연 소환 (시나리오로)"] = {
202693,
},
["주문탐구자 소환"] = {
202696,
},
["주문탐구자 허수아비 오라"] = {
202699,
},
["공포의 검의 운명"] = {
202710,
202732,
},
["공포의 검의 행운"] = {
202712,
202730,
},
["Kill Credit: \"A Desperate Journey\" Final Escort"] = {
202720,
},
["빛나는 상태"] = {
202722,
204258,
},
["카타린의 트리거"] = {
202723,
},
["피올리크의 트리거"] = {
202724,
},
["스토칼프르의 트리거"] = {
202725,
},
["썩어 문드러져라"] = {
202727,
},
["걸어다니는 시체"] = {
202731,
},
["거절할 수 없는 제안"] = {
202734,
202735,
279946,
},
["끈적거리는 공기주머니"] = {
202736,
},
["주문탐구자 허수아비 오라 2"] = {
202741,
},
["연을 타고 판다리아로 이동"] = {
202742,
224985,
},
["저주받은 인내"] = {
202744,
},
["생존술"] = {
202746,
202748,
},
["어둠의 흡수 공허의 신 주문 막대"] = {
202749,
204919,
},
["깃털바위"] = {
202750,
},
["비행 조련사에게 사냥꾼 오두막으로 가는 길 가르치기"] = {
202752,
},
["숨은 칼날"] = {
202753,
202754,
},
["사제 주문 막대 할당"] = {
202756,
},
["주문탐구자 허수아비 오라 3"] = {
202759,
},
["주문탐구자 허수아비 오라 4"] = {
202760,
},
["스토칼프르의 외침"] = {
202764,
},
["흐릿한 시간"] = {
202769,
202776,
},
["돌 투척"] = {
202772,
202773,
369055,
394948,
},
["레이저 광선 대상 소환"] = {
202780,
},
["바실리스크 고삐"] = {
202786,
},
["초승달 덮어쓰기"] = {
202787,
274295,
373256,
},
["반달 덮어쓰기"] = {
202788,
274297,
373259,
},
["보름달 덮어쓰기"] = {
202789,
},
["암습의 일격"] = {
202790,
},
["암습의 일격 변경 효과"] = {
202794,
},
["피의 공주 - 나를 정신 지배"] = {
202798,
},
["고어릭스 대화"] = {
202807,
202884,
203301,
203302,
},
["원시의 활력"] = {
202808,
},
["우끼끼 두까까"] = {
202813,
},
["깊은 회복"] = {
202814,
},
["요원: 릴리안 보스"] = {
202815,
},
["어린 멀록 풀어주기"] = {
202816,
},
["탐욕"] = {
202820,
202822,
202823,
202824,
206356,
220050,
284940,
284943,
},
["차원문 주기적인 효과 정예"] = {
202827,
},
["탁탁의 연 소환 (시나리오에서)"] = {
202828,
},
["대재앙 시나리오 준비"] = {
202830,
},
["연을 타고 거북으로 이동"] = {
202831,
},
["짙은 그림자"] = {
202832,
228668,
},
["의식 주문 시전 가능"] = {
202835,
204544,
},
["신속한 감응"] = {
202890,
},
["피에는 피"] = {
202846,
233411,
356450,
356456,
},
["나팔총"] = {
202848,
202895,
202897,
},
["비단매듭 붕대"] = {
202853,
202855,
202857,
},
["비단매듭 부목"] = {
202854,
202856,
202858,
},
["자비우스 도입부 대화"] = {
202867,
},
["분노파편 소환"] = {
204769,
},
["지맥 쇄도"] = {
202879,
},
["사제 의식 이벤트"] = {
202881,
},
["보스 1 죽음 대화"] = {
202882,
},
["보스 2 죽음 대화"] = {
202883,
},
["악마어 말하기"] = {
202885,
},
["Yang's Test Spell 01"] = {
202892,
},
["나바로그의 인도"] = {
202905,
},
["운명의 은총"] = {
202907,
},
["거미 쐐기"] = {
202914,
202933,
233022,
},
["로우핑 삭발"] = {
202921,
},
["살육"] = {
202922,
329875,
329906,
458752,
459269,
459283,
},
["자비우스 사전 시전"] = {
202924,
},
["감쇠됨"] = {
202981,
},
["인공지능 시전 - 플레이어 시전 - 로우핑 삭발"] = {
202926,
},
["무작위 지옥 작렬"] = {
202927,
},
["설계도 복사"] = {
202929,
},
["인공지능 시전 - 플레이어 시전 - 머리 복사"] = {
202930,
},
["대화: 밀렵꾼 01"] = {
202931,
},
["사쉬즈타르 작살 운반"] = {
202932,
},
["NPC 지역 트리거 - 플레이어 발동됨 - 자신에게 일반 트리거 1 - 120초 개인 C/D"] = {
202935,
},
["달빛 광기"] = {
202937,
255046,
},
["대화: 밀렵꾼 02"] = {
202939,
},
["달과 별"] = {
202940,
202941,
233750,
233756,
234084,
},
["분노파편 주기"] = {
202943,
},
["Kill Credit: Priest Promoted"] = {
202945,
},
["끔찍한 수의 군단에 맞서: 안정기 지옥 폭발"] = {
202948,
},
["끔찍한 수의 군단에 맞서: 영혼 수확기 지옥 폭발"] = {
202951,
},
["지옥 출현 효과"] = {
202952,
},
["멀록 노예 소환"] = {
202954,
219344,
221398,
},
["감염된 숨결"] = {
204163,
},
["정제하지 않은 보석"] = {
202980,
203005,
203023,
242152,
},
["대화: 밀렵꾼 03"] = {
202985,
},
["대화: 밀렵꾼 04"] = {
202986,
},
["대화: 밀렵꾼 05"] = {
202987,
},
["대화: 밀렵꾼 06"] = {
202988,
},
["대화: 밀렵꾼 07"] = {
202990,
},
["대화: 밀렵꾼 08"] = {
202991,
},
["히포그리프 허수아비 떨어뜨리기"] = {
202992,
},
["장식 - 사슬 v2 (왼손 --> 오른발)"] = {
202993,
},
["골드린의 힘"] = {
202996,
},
["블리즈컨 15: 개리의 안광"] = {
202999,
},
["골드린의 혼"] = {
203002,
204628,
},
["어린 멀록 구조"] = {
203008,
203009,
},
["업그레이드 2.0 [마법사] - 마지막 도전 - 파상 공격 2 - 대화 시작"] = {
203015,
},
["업그레이드 2.0 [마법사] - 마지막 도전 - 파상 공격 3 - 대화 시작"] = {
203016,
},
["업그레이드 2.0 [마법사] - 마지막 도전 - 파상 공격 4 - 대화 시작"] = {
203017,
},
["달의 손길"] = {
203018,
285496,
},
["밤하늘의 후예"] = {
203019,
},
["사쉬즈타르 쇠뇌 발사"] = {
203021,
},
["풀려난 마르그레이브"] = {
203030,
},
["좌석 1 타기 지정 역순 시전"] = {
203031,
},
["길들인 히포그리프 소환"] = {
203034,
219844,
222257,
222258,
222259,
222260,
},
["대지 순간이동"] = {
203039,
},
["업그레이드 2.0 - 임프 생성 지점 효과"] = {
203042,
},
["스토칼프르에서 브란돌프에게"] = {
203043,
},
["포탑 배치"] = {
203046,
203183,
203184,
203185,
203187,
203188,
},
["노예 탈출 신호"] = {
203047,
},
["파편 결합"] = {
411838,
},
["폐물"] = {
203053,
},
["고고학 함정 - 높은산 타우렌"] = {
203082,
238528,
},
["이손드레의 징표"] = {
203083,
},
["에메리스의 징표"] = {
203084,
224625,
},
["타에라의 징표"] = {
203085,
224627,
},
["레손의 징표"] = {
203086,
224626,
},
["Boost 2.0 - General Aura"] = {
203089,
},
["개인 포탑 소환 해제"] = {
203093,
},
["화난 타우렌 영혼 소환"] = {
203094,
238299,
},
["고고학 함정 - 명가"] = {
203098,
238530,
},
["화난 명가 영혼 소환"] = {
203099,
},
["고고학 함정 - 악마"] = {
203100,
238531,
},
["소환의 돌까지 광선"] = {
203103,
},
["유리병 던지기"] = {
211994,
306959,
},
["지맥 기지 광선 낮음"] = {
203106,
},
["수정 회전베기"] = {
203107,
},
["암흑 난도질"] = {
203109,
430177,
},
["악몽의 수면"] = {
203110,
},
["족장 생성"] = {
203111,
},
["황혼의 소용돌이"] = {
203114,
203115,
},
["피의 외상"] = {
203116,
},
["황혼의 경계"] = {
203119,
},
["값진 대상"] = {
203120,
260912,
},
["족장 생성 해제"] = {
203122,
},
["대화 위협 라인"] = {
203127,
},
["정조준 숙련"] = {
203129,
203132,
},
["마구잡이"] = {
203133,
203135,
466544,
466545,
466546,
469369,
1221299,
1225930,
},
["대화 능력 호출 01"] = {
203134,
},
["대화 MC 01"] = {
203136,
},
["대화 MC 02"] = {
203137,
},
["대화 죽음"] = {
203138,
},
["흡수의 균열"] = {
203146,
},
["불안정한 마나"] = {
203439,
},
["야수의 본능"] = {
203149,
204315,
232646,
},
["봉사의 서약 하는 중"] = {
203156,
203240,
},
["수정 광선"] = {
203158,
238244,
238335,
240630,
},
["파괴 전도체"] = {
203159,
},
["수정 전도체"] = {
203162,
},
["박쥐 공격!"] = {
203163,
},
["시선 고정!"] = {
203164,
},
["악마사냥꾼 소환"] = {
203165,
203167,
203169,
203170,
},
["묵직한 반격"] = {
203177,
},
["취소/완료 장면 - 풀려난 마르그레이브"] = {
203181,
},
["지옥 눈물"] = {
203202,
203217,
203661,
205131,
219061,
219269,
},
["포탑 집중 오라"] = {
203193,
},
["삼단 회전베기"] = {
203195,
},
["분노의 휘둘러치기"] = {
203197,
},
["야생의 지배자"] = {
203205,
},
["관문 시야"] = {
203211,
203220,
203221,
203222,
203223,
},
["미끼 상술"] = {
203213,
203214,
457034,
},
["장식 - 대지 집중 (세계 효과 무장 해제 준비)"] = {
203216,
},
["얼음에 갇힘"] = {
203218,
},
["새 상처"] = {
203224,
},
["용의 가죽"] = {
203225,
},
["배척"] = {
203227,
},
["보초병의 불빛"] = {
203229,
},
["거인의 도약"] = {
203230,
},
["반사가 분노 발동 트리거 생성"] = {
203231,
},
["사냥하는 무리"] = {
203235,
},
["고기 채집 중"] = {
203236,
},
["분노한 어둠파편 생성 시각 효과"] = {
203237,
},
["빈사 방울"] = {
203251,
},
["알 들기"] = {
203255,
},
["거대 방패"] = {
203257,
},
["대화 - 공포의 군주 전투"] = {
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
["권한 차지"] = {
203269,
203442,
203459,
},
["화염의 촉진"] = {
203275,
203277,
203278,
453282,
453283,
},
["불타는 세계"] = {
203280,
},
["빛오름"] = {
203282,
},
["염화술"] = {
203283,
},
["수락: 물 시험하기"] = {
203287,
},
["아기 바실리스크 풀어주기"] = {
203293,
},
["전방 가르기"] = {
203294,
204052,
263583,
},
["작살 발사 충격"] = {
203299,
},
["매서운 발톱"] = {
203303,
203304,
222790,
},
["얀드비크 나룻배 소환"] = {
203305,
},
["감염된 숨결 - 그리드 테스트 트리거"] = {
203307,
},
["머키 생선 확보"] = {
203308,
203309,
},
["게걸스러운 토깽 소환"] = {
203310,
},
["꿈틀거리는 채소 움켜잡기"] = {
203311,
},
["달내림 수호자"] = {
203314,
},
["농작물 등장 휙"] = {
203322,
},
["몽둥이 강타"] = {
203323,
275882,
},
["제자리 뛰기"] = {
203332,
},
["해방시키는 중"] = {
203333,
1225692,
},
["성장 및 도발 1"] = {
203334,
},
["다이아몬드 얼음"] = {
203340,
},
["뛰는 농작물 잡기"] = {
203344,
},
["얀드비크 나룻배: 입장 경로 끝"] = {
203345,
},
["최후의 공격 전투 오라"] = {
203349,
},
["오라 제거: 최후의 공격"] = {
203350,
},
["제어판 효과"] = {
203351,
},
["암흑불길 소환"] = {
203352,
203353,
},
["차원문 붕괴 중"] = {
203358,
},
["수호자의 징표"] = {
203363,
203390,
},
["모군주 말레볼런스 소환"] = {
203369,
},
["오라 감지"] = {
203370,
},
["나무 붙잡기"] = {
203371,
1321858,
1321859,
1321925,
},
["어둠 축출"] = {
203373,
223643,
243618,
317359,
},
["추종자: 에마렐 셰이드워든"] = {
203376,
},
["영혼샘 효과"] = {
203380,
},
["술통을 든 첸"] = {
203383,
},
["지팡이를 든 첸"] = {
203386,
},
["도우미 소환"] = {
203387,
203391,
203426,
203431,
203432,
203434,
203435,
},
["봉인 장착"] = {
203389,
},
["반응성 나뭇진"] = {
203399,
203407,
409785,
468146,
},
["연타 공격"] = {
203412,
203414,
203486,
260402,
473370,
},
["독수리의 분노"] = {
203413,
203415,
},
["지옥 유성 (KMS)"] = {
203425,
},
["큰엄마 스톰스타우트"] = {
203427,
},
["맥주술사 정"] = {
203428,
},
["폰슈"] = {
203430,
},
["미로"] = {
203433,
203599,
251301,
251304,
},
["메릴 질식시킴"] = {
203440,
},
["진한 드로그"] = {
203575,
},
["차원문 정비"] = {
203448,
},
["강화된 나무 껍질"] = {
203453,
},
["강화된 무쇠껍질"] = {
203454,
},
["응고된 피 트리거"] = {
203456,
},
["징표 무효화"] = {
203458,
203461,
},
["지옥불의 의지"] = {
203463,
},
["주문탐구자 차원문 지역 트리거 소환"] = {
203464,
},
["끝없는 추격"] = {
203467,
},
["벗어나기"] = {
203468,
354489,
354610,
},
["응고된 피 파괴 트리거"] = {
203469,
203471,
},
["멜디르"] = {
203474,
},
["아쉬알라 처치 점수"] = {
203476,
},
["티란데 소환"] = {
203477,
},
["쐐기돌 소환"] = {
203481,
},
["미션 제어 효과"] = {
203483,
},
["바다 거인 강화"] = {
203492,
},
["Kill Credit: Primal Payback"] = {
203496,
},
["통신 구체 신호"] = {
203502,
203503,
},
["아이기라 소환"] = {
203504,
},
["충격 전환"] = {
203506,
},
["시큼한 폭풍주"] = {
203507,
},
["타오르는 폭풍주"] = {
203510,
},
["열매 맺기"] = {
203511,
},
["타오르는 폭풍주 맛보기"] = {
203517,
},
["약한 폭풍주 맛보기"] = {
203521,
},
["시큼한 폭풍주 맛보기"] = {
203522,
},
["넬타리온의 격노"] = {
203524,
1223268,
},
["재사용 장난감 변환"] = {
203531,
203532,
},
["악몽의 구슬"] = {
203540,
},
["맹렬한 신비한 폭발"] = {
203542,
},
["용사: 탈것 소환 (생존 사냥꾼)"] = {
203544,
},
["용사: 탈것 소환 (주술사)"] = {
203547,
},
["눈먼 격노"] = {
203550,
},
["벌레 무리의 정수"] = {
203635,
203636,
203647,
204545,
},
["집중 성장"] = {
203553,
203554,
347621,
351236,
},
["악마 칼날"] = {
203555,
},
["글레이브의 대가"] = {
203556,
213405,
389763,
},
["뾰족한 이빨"] = {
203566,
377732,
1236566,
1264774,
1264775,
},
["대지수호자의 비늘"] = {
203567,
203568,
},
["장식 - 얼어붙은 고리 (소형)"] = {
203570,
},
["용의 비늘"] = {
203576,
203581,
},
["내가 사랑한 괴물"] = {
203577,
},
["용사: 탈것 소환 (하늘뿔 공중)"] = {
203598,
},
["점수 - 메릴과 대화"] = {
203604,
},
["펜싱"] = {
203605,
},
["대화 - 대형 도입부"] = {
203606,
204503,
},
["장식 - 지옥 폭발"] = {
203612,
240894,
},
["리브스 거품"] = {
203614,
},
["여군주 스테노 소환"] = {
203616,
},
["혼돈 마력"] = {
214831,
239339,
239340,
324989,
324990,
},
["숙련된 회전베기"] = {
203621,
},
["새봄"] = {
203624,
},
["주술사 수수께끼 1 레벨 완료"] = {
203627,
},
["주술사 수수께끼 2 레벨 완료"] = {
203628,
},
["주술사 수수께끼 3 레벨 완료"] = {
203629,
},
["주술사 수수께끼 4 레벨 완료"] = {
203630,
},
["주술사 수수께끼 5 레벨 완료"] = {
203631,
},
["하수인: 여군주 스테노"] = {
203633,
203663,
},
["랩터의 울부짖음"] = {
203638,
203640,
},
["비전"] = {
203642,
219834,
226028,
226029,
226030,
1239154,
},
["용사: 탈것 소환 (전사)"] = {
203658,
},
["심문 장면 시작"] = {
203660,
},
["나이트본 유혹"] = {
203662,
},
["조각 찢기"] = {
203666,
215920,
},
["악몽 만개"] = {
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
["물어!"] = {
203669,
218955,
1239678,
1295669,
},
["폭발력"] = {
203670,
},
["몽둥이 격돌"] = {
203671,
},
["지옥의 분쇄"] = {
203673,
},
["세네고스 장면"] = {
203674,
214276,
},
["순간이동하기"] = {
203675,
241271,
245565,
245573,
},
["전투군주 가르둔 소환"] = {
203676,
203721,
},
["지옥불 강화"] = {
203682,
},
["장식 - 밝은 빛"] = {
203692,
},
["돌덩이 던지기"] = {
203694,
},
["돌조각 던지기"] = {
203695,
},
["곰 발 상태"] = {
203696,
},
["친구 사귀기"] = {
203703,
203705,
336657,
},
["뿔 상태"] = {
203708,
},
["야생의 선물"] = {
203709,
},
["1 레벨 승리"] = {
203714,
310213,
},
["2 레벨 승리"] = {
203715,
310214,
},
["3 레벨 승리"] = {
203716,
310215,
},
["4 레벨 승리"] = {
203717,
310216,
},
["5 레벨 승리"] = {
203718,
310217,
},
["악마 쐐기"] = {
203720,
203819,
321028,
391159,
},
["사냥꾼 연맹 전당"] = {
203722,
},
["발동"] = {
203723,
329535,
329546,
},
["잿빛혓바닥 전사 소환"] = {
203725,
203726,
},
["원숭이 왕 소환"] = {
203730,
217304,
},
["지배자의 강림"] = {
203732,
203734,
},
["지배자의 승천"] = {
203733,
203735,
},
["음료에 침뱉기"] = {
203739,
},
["아비아나의 축복"] = {
203740,
203741,
},
["에메랄드 반지"] = {
203743,
203744,
},
["부드럽게 밀기"] = {
203745,
},
["특화: 지옥 피"] = {
203747,
321299,
},
["잘린 날개"] = {
203748,
215094,
350748,
},
["사냥꾼의 보상"] = {
203749,
},
["뛰어난 덫사냥꾼"] = {
203751,
},
["덫사냥꾼의 계략"] = {
203752,
},
["작살의 달인"] = {
203754,
265895,
265896,
265898,
},
["하늘군주의 상"] = {
203755,
203927,
},
["역전의 일격"] = {
203756,
},
["독수리의 표식"] = {
203757,
},
["냄새 맡기"] = {
391521,
391565,
},
["감지자"] = {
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
442041,
},
["얀드비크 배 타기 역순 시전"] = {
203763,
},
["더럽혀진 영혼"] = {
203768,
203772,
},
["Kill Credit: Attack and Assail"] = {
203773,
},
["최초의 응징자"] = {
203776,
327225,
},
["보기"] = {
203790,
203802,
203803,
203804,
205274,
220442,
255985,
255986,
},
["마지막 수호자"] = {
203791,
},
["칼날갈퀴 표지"] = {
203807,
},
["명예의 깃발"] = {
203812,
203814,
},
["꿈의 타락"] = {
204008,
204009,
204010,
205528,
},
["모자에서 나온 토끼"] = {
203811,
203818,
239529,
239540,
239561,
},
["야리아 도착"] = {
203821,
},
["숲의 추방"] = {
203822,
},
["시간의 파편 생성 시각효과"] = {
203823,
},
["깨어날 시간"] = {
203824,
226072,
},
["아카잠자락의 모자"] = {
203826,
239526,
},
["속임수가 아니라고"] = {
203830,
},
["시간의 파편 파동 시각효과"] = {
203835,
203878,
},
["명망의 깃발"] = {
203846,
203849,
},
["정예의 깃발"] = {
203847,
203850,
},
["찬탄의 깃발"] = {
203848,
203852,
},
["모험가의 질주자"] = {
203853,
},
["마법사는 사기꾼"] = {
203857,
203863,
},
["공동의 노력"] = {
203860,
},
["석상으로 만들기"] = {
203862,
},
["판다렌 풍선"] = {
203866,
},
["샤오하오의 축복"] = {
203870,
},
["발트와 말머리 01"] = {
203873,
},
["하수인: 카인 선퓨리"] = {
203874,
},
["하수인: 고뇌의 알트루이스"] = {
203875,
},
["풍선 소환"] = {
203877,
},
["시간 속으로 추방"] = {
203882,
203883,
203922,
203941,
215627,
},
["표범 변신 취소"] = {
203885,
},
["비전 감각"] = {
203886,
},
["얀드비크 주민 소환 01"] = {
203889,
},
["마법의 뒤안길 경비병 소환"] = {
203892,
},
["측면 찢기"] = {
203898,
294335,
},
["얀드비크 주민 소환 02"] = {
203899,
},
["얀드비크 주민 소환 03"] = {
203900,
},
["얀드비크 주민 소환 04"] = {
203901,
},
["얀드비크 주민 소환 05"] = {
203902,
},
["얀드비크 주민 소환 06"] = {
203903,
},
["얀드비크 주민 소환 07"] = {
203904,
},
["얀드비크 주민 소환 08"] = {
203905,
},
["얀드비크 주민 소환 09"] = {
203906,
},
["얀드비크 주민 소환 10"] = {
203907,
},
["방패 및 투구"] = {
203910,
},
["시험생산품 F"] = {
203912,
},
["시험생산품 D"] = {
203913,
},
["시간 속으로 추방됨"] = {
203914,
},
["작살의 달인 표지"] = {
203915,
},
["무기 시나리오로 도약"] = {
203920,
203921,
},
["힘 차지하기"] = {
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
["렌즈 생성 주문"] = {
203926,
},
["돌기"] = {
203928,
},
["얀드비크 전사 01 소환"] = {
203929,
},
["얀드비크 전사 02 소환"] = {
203930,
},
["얀드비크 전사 03 소환"] = {
203931,
},
["얀드비크 전사 04 소환"] = {
203932,
},
["얀드비크 전사 05 소환"] = {
203933,
},
["얀드비크 전사 06 소환"] = {
203936,
},
["얀드비크 전사 07 소환"] = {
203937,
},
["얀드비크 전사 08 소환"] = {
203938,
},
["얀드비크 전사 09 소환"] = {
203939,
},
["얀드비크 전사 10 소환"] = {
203940,
},
["완전히 회복됨"] = {
203942,
203943,
},
["변장 제거"] = {
203944,
},
["침투"] = {
236314,
236315,
236316,
274570,
274571,
390362,
457883,
461166,
},
["가시나무"] = {
203953,
1285733,
1330193,
},
["초강력 베기"] = {
203956,
278720,
},
["등잔 밑에 숨기"] = {
203959,
},
["발트와 말머리 02"] = {
203960,
},
["은하의 수호자"] = {
203964,
213708,
},
["악몽의 결속"] = {
203966,
203969,
},
["트론디르의 장작더미 점화"] = {
203967,
},
["사용자 지정 인공지능"] = {
203970,
208726,
208740,
211407,
211492,
},
["발트와 말머리 03"] = {
203973,
},
["대지의 파수꾼"] = {
203974,
203975,
},
["날쌘 동물 변신 되돌리기"] = {
203979,
255543,
287120,
},
["티살리 보기"] = {
203984,
},
["군단 함선에서 순간이동"] = {
203985,
},
["군단 함선으로 순간이동"] = {
203986,
217014,
},
["대자연의 부름 포기"] = {
203987,
},
["마법의 티끌"] = {
203988,
},
["도서관 차원문 소환 해제"] = {
203990,
},
["위상 오라"] = {
203991,
204519,
204535,
247030,
429852,
},
["어둠파편 수정 던지기"] = {
203993,
},
["홉 열매 던지기"] = {
203994,
204392,
},
["검버섯 던지기"] = {
203995,
},
["완벽한 폭풍주"] = {
203997,
},
["추종자: 첸 스톰스타우트"] = {
203998,
},
["자루 던지기"] = {
203999,
},
["HMC 시험용 - KURT"] = {
204000,
},
["마무리 대화"] = {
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
239842,
239845,
239849,
239851,
239854,
239858,
239862,
239867,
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
243195,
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
277369,
277371,
},
["단장의 포효"] = {
204012,
},
["구원의 축복"] = {
204015,
},
["멀록왕 아옳아옳 도입부 대화"] = {
204014,
204671,
},
["물고기 보기"] = {
204016,
},
["멀록왕 아옳아옳 마무리 대화"] = {
204017,
204678,
},
["축복받은 망치"] = {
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
["성전사의 심판"] = {
204023,
},
["Summon Test Vehicle"] = {
204026,
},
["엘크 소환"] = {
204027,
},
["눈알 폭탄"] = {
204118,
204121,
},
["농부 탈것: 관리"] = {
204033,
204047,
204049,
},
["농부 탈것: 소환"] = {
204034,
204037,
},
["잔존하는 불꽃"] = {
204050,
},
["깜빡거리는 유령"] = {
204063,
204064,
1270630,
},
["영혼 쐐기 강화"] = {
204072,
},
["정의로운 수호자"] = {
204074,
},
["보상 상자 효과"] = {
204076,
},
["마지막 저항"] = {
204077,
278804,
406984,
},
["죽음의 한기"] = {
204080,
1252813,
},
["흔적 추적"] = {
204081,
},
["명중"] = {
204089,
204090,
},
["영혼석 강화"] = {
204091,
},
["타에라의 그림자"] = {
204100,
204109,
204110,
},
["갈라르투스 및 NB 신호"] = {
204102,
},
["부착된 폭발물"] = {
204120,
},
["어둠 고문"] = {
204125,
},
["미끼 소환"] = {
204126,
373811,
},
["던전 방어 담당 치유"] = {
204127,
},
["광역 DM2"] = {
204128,
},
["동토의 추적자"] = {
204132,
279941,
},
["대화 - 소라딘 고문"] = {
204134,
},
["얼어붙은 중앙"] = {
204135,
232520,
},
["강화된 마나 보호막"] = {
204138,
},
["기병 기사단"] = {
204139,
},
["좌충우돌 화염"] = {
204142,
},
["커스텀 인공지능 작동 중지"] = {
204145,
},
["보상 상자 소환 효과"] = {
204146,
},
["쾌속 이동"] = {
204149,
},
["빛의 아이기스"] = {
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
["슬리프나 소환"] = {
204152,
},
["집중조명 (파란색 - 세계)"] = {
204158,
},
["몰아치는 한기"] = {
204165,
204199,
426666,
427272,
},
["미끼 설치"] = {
204162,
},
["발트와 강화"] = {
204176,
},
["발트와 마나 공급"] = {
204182,
204184,
},
["발트와 굶주림 상태"] = {
204185,
},
["미끼 도발"] = {
204186,
},
["야생의 수호자"] = {
204190,
204205,
204358,
},
["함정 룬 소환"] = {
227722,
229048,
},
["사악의 정화"] = {
1307453,
1307454,
1320475,
},
["역전의 일격!"] = {
204216,
},
["윈드러너의 징표"] = {
204219,
},
["광기 증폭"] = {
204222,
204223,
322930,
322931,
323640,
323641,
},
["살게라스의 분노"] = {
204225,
207417,
257869,
},
["피투성이 칼날"] = {
204227,
241093,
260401,
458753,
460499,
460500,
},
["나랄렉스의 냄새"] = {
204228,
},
["문 활성화"] = {
204229,
},
["나랄렉스의 야영지"] = {
204230,
},
["냄새 추적"] = {
204231,
204233,
204234,
327514,
},
["로크나쉬 장어 소환"] = {
204232,
},
["고통의 눈"] = {
234428,
240548,
},
["로크나쉬 장어 소환 (즉시)"] = {
204244,
},
["고통의 공포"] = {
204246,
},
["정화하는 물"] = {
204247,
333188,
},
["냄새 추적 취소"] = {
204250,
},
["바다떠돌이 잠"] = {
204253,
},
["분신 해제"] = {
204259,
345758,
},
["적의 눈은 내 것: 힘 차지하기 02"] = {
204265,
},
["부두 숙련"] = {
204268,
},
["잔잔한 파문"] = {
204269,
},
["World - Send General Trigger 1 To Self - 120s - 50% fail - Spawn"] = {
204272,
},
["분신 응원"] = {
204274,
},
["원시의 분노"] = {
204276,
243818,
244812,
275200,
},
["방벽 생성기"] = {
204278,
},
["테슬라 캐논"] = {
204280,
},
["어둠의 덫"] = {
204282,
},
["부서진 조각"] = {
204284,
},
["시야 차단"] = {
204289,
204291,
209972,
209974,
264611,
264612,
264614,
},
["뱀 여왕 생성 대화"] = {
204299,
},
["나 이런 사냥꾼이야"] = {
204308,
},
["대화 - 무덤 도입부"] = {
204318,
},
["돈자루 들이치기"] = {
204334,
},
["하르케스 간식"] = {
204340,
},
["대화: 발트와와 지맥 (\"샬아란에 힘을\")"] = {
204346,
},
["Conversation: Quest Accept (\"Feeding Shal'Aran\")"] = {
204347,
},
["천둥늑대"] = {
204352,
},
["목표 완료"] = {
204355,
350493,
},
["장식 - 어둠 대폭발"] = {
204356,
},
["장식 - 영혼 아귀"] = {
204360,
},
["대화 - 무덤 부패"] = {
204363,
},
["대화 - 중간 우두머리 등장"] = {
204364,
},
["부족의 지도자"] = {
204365,
},
["잿빛바위의 포로"] = {
204367,
204368,
207243,
207245,
},
["돌이빨 절도"] = {
204369,
204370,
},
["전갈 소집"] = {
204371,
204372,
210080,
210172,
},
["바위결속자 전리품"] = {
204374,
204375,
},
["전갈 꼬리"] = {
204376,
209787,
209791,
441604,
441607,
},
["산성 조각"] = {
204381,
214651,
214652,
214657,
},
["정령의 조율"] = {
204385,
1263288,
},
["불과 얼음"] = {
204389,
247526,
382886,
},
["장식 - 중간 우두머리 드러내기"] = {
204394,
},
["첸의 나룻배 소환"] = {
204396,
},
["대지격노"] = {
204398,
204399,
429052,
429054,
},
["역병 주머니"] = {
204400,
342850,
},
["흐르는 폭풍"] = {
204403,
},
["자루 들고 있는 첸"] = {
204404,
},
["사악한 계략: 영혼 소용돌이"] = {
204405,
227056,
},
["아이기라 말머리 1"] = {
204438,
},
["첸 말머리 2"] = {
204439,
},
["점진적 가속"] = {
204441,
204442,
},
["신성한 웅덩이"] = {
204445,
},
["키틴질 외골격"] = {
204448,
204975,
206947,
},
["공급"] = {
204449,
207715,
207722,
216889,
},
["아카잠자락의 차원문"] = {
204454,
},
["용사의 귀환 실행"] = {
204458,
},
["외골격의 취약성"] = {
204459,
},
["탐험대 모자 시험용"] = {
204467,
},
["역병 뿜기"] = {
204469,
},
["소환사 훼방"] = {
204474,
},
["이슬로 가득찬 질풍"] = {
204496,
204505,
},
["기울이기"] = {
204510,
431815,
1286439,
},
["아즈샤라의 의지"] = {
204515,
},
["드루이드 연맹 결성"] = {
204538,
},
["정화의 시선"] = {
204539,
220640,
},
["자연과 동화 2"] = {
204541,
},
["드루이드 주문 막대 할당"] = {
204543,
},
["나가 작살"] = {
204579,
204580,
204586,
204587,
},
["꿰뚫린 나가 삼지창"] = {
204589,
},
["타오르는 조각"] = {
204592,
204602,
204603,
409848,
},
["꿰뚫린 브리쿨 도끼"] = {
204594,
},
["대화 - 광기의 대화"] = {
204595,
},
["카드가의 보호막"] = {
204601,
},
["지옥 감옥 소환 트리거"] = {
204606,
},
["분쇄의 손아귀"] = {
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
["위장 그림자 죽음의 손아귀"] = {
204612,
204615,
204620,
},
["지옥 감옥 즉시 파괴"] = {
204618,
},
["사로잡힌 브리쿨 오라 신호"] = {
204634,
},
["사로잡힌 브리쿨 신호"] = {
204639,
},
["상급 보루"] = {
204640,
},
["하급 보루"] = {
204648,
},
["무모"] = {
204653,
458580,
458592,
},
["피의 수확"] = {
204659,
204660,
265015,
265016,
},
["잘 가요, 룬토템"] = {
204662,
},
["룬토템 비행"] = {
204663,
},
["룬토템 비행 해제"] = {
204664,
},
["클라이언트 장면 취소"] = {
204665,
},
["Naga Intro Convo"] = {
204679,
},
["Naga Outro Convo"] = {
204681,
},
["어둠의 속삭임"] = {
242707,
},
["임무 완료 실행"] = {
204687,
204826,
},
["바위 부르기"] = {
204693,
},
["전갈 떼"] = {
204697,
204698,
},
["초소형 갈라르투스 소환"] = {
204699,
},
["녹슨 갈고리"] = {
204702,
},
["얼음 방벽 1.5"] = {
204704,
},
["전사 탈것: 유지"] = {
204705,
},
["용사 탈것: 순간이동"] = {
204706,
211273,
},
["격렬한 회오리바람"] = {
204713,
204851,
247049,
247051,
},
["드워프 여성 자루 운반 중"] = {
204716,
},
["지상에 내려앉음"] = {
204719,
},
["공중에 있음"] = {
204720,
},
["허수아비 신호"] = {
1224518,
},
["불사조의 화살"] = {
204734,
247048,
},
["지옥불꽃의 비"] = {
344546,
1294884,
1294896,
},
["우두머리 드러내기 장면: 무기 전사"] = {
204743,
},
["취소/완료 장면: 무기 전사 우두머리 드러내기"] = {
204746,
},
["얀드비크 깃발 꽂기"] = {
204753,
204803,
204804,
204805,
204806,
204807,
205732,
},
["부식 시전 허락"] = {
204755,
},
["Permanent Feign Death (NO Stun, Untrackable, Immune) var2"] = {
204758,
},
["엘룬의 저주"] = {
204764,
},
["검 획득"] = {
204771,
206357,
206360,
},
["소용돌이 비행 도입부 장면"] = {
204772,
},
["마일라와 혼돈의 소용돌이로 이동"] = {
204780,
210079,
},
["퀘스트 포기 - 전사 연맹 결성"] = {
204781,
205548,
},
["퀘스트 포기 - 방어 전사"] = {
204782,
204783,
},
["퀘스트 포기 - 분노 전사"] = {
204784,
204785,
},
["퀘스트 포기 - 암흑 사제"] = {
204786,
204787,
},
["퀘스트 포기 - 생존 사냥꾼"] = {
204788,
204789,
},
["레빌 설득됨"] = {
204809,
},
["레빌 처치"] = {
204810,
204811,
},
["Summon Test Burd DNT"] = {
204812,
},
["울타레쉬 시나리오 준비"] = {
204816,
},
["서서히 어두워짐 취소"] = {
204818,
},
["바다 거대 차량 타기 역순 시전"] = {
204823,
},
["바다 거인 탈것 소환"] = {
204824,
},
["지옥 수액괴물"] = {
209020,
},
["레물로스 소환"] = {
204836,
205654,
205709,
},
["AI 시전"] = {
204838,
216405,
},
["지옥 결합"] = {
204845,
204846,
204847,
228665,
228666,
228667,
},
["각성의 뿌리"] = {
204852,
},
["강굽이로 순간이동"] = {
204855,
},
["강화된 수액마력"] = {
204856,
},
["리스틴의 차원문"] = {
204857,
},
["리스틴의 차원문 소환"] = {
204858,
},
["리스틴 소환"] = {
204860,
},
["리스틴 신호 - 차원문 나가기"] = {
204861,
},
["어미의 울부짖음"] = {
204869,
204907,
},
["비전 수호물 활성화"] = {
204867,
},
["비전 수호물"] = {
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
["올빼미냥이 구역"] = {
204871,
211795,
},
["올빼미냥이의 공포"] = {
204872,
},
["얼어붙은 살갗"] = {
204875,
},
["비전 수호물 시각효과"] = {
204889,
},
["장식 - 어둠의 벽 불길"] = {
204891,
},
["뼈 분쇄기"] = {
204892,
204903,
},
["주맥"] = {
204931,
},
["벌레 변신"] = {
204894,
220976,
},
["용사: 탈것 소환 (광부)"] = {
204900,
227017,
},
["천상의 응징자"] = {
204914,
216762,
},
["사쉬즈타르 두뇌흡수자 신호"] = {
204916,
},
["채광 함정 - 커다란 지맥석 융기"] = {
204918,
},
["응징자의 손길"] = {
204920,
},
["고위 천사의 축복"] = {
204927,
210532,
213646,
225057,
225120,
248878,
290788,
290789,
},
["코브라 독"] = {
204928,
},
["법과 질서"] = {
204934,
},
["비전의 분노"] = {
212004,
389686,
},
["공포의 징표"] = {
204936,
},
["나랄렉스 소환"] = {
204938,
205869,
219470,
},
["저주받은 자의 징표"] = {
204943,
204944,
},
["파멸의 바람"] = {
204945,
335903,
335904,
384352,
466772,
469270,
},
["꿈숲 오라"] = {
204949,
},
["가시 이빨"] = {
204967,
},
["과다출혈 가시"] = {
204968,
},
["바다 거인 대포 포격"] = {
204977,
},
["바다 거인 대포 포격 충격"] = {
204978,
},
["심판권"] = {
204979,
204980,
402971,
},
["채광 함정 - 거대한 지맥석 광맥"] = {
204981,
},
["장식 - 수액덩어리"] = {
204985,
},
["노다지"] = {
204993,
204994,
},
["채광 함정 - 지맥석 노출부"] = {
205009,
},
["감염된 타락자 시각 효과"] = {
205018,
},
["방화광"] = {
309983,
425153,
1219438,
1219442,
1219445,
1219447,
1219448,
},
["꺼지지 않는 불꽃"] = {
1275858,
},
["열기 제어"] = {
280450,
},
["침식"] = {
210154,
215702,
},
["달라란 차원문의 돌"] = {
205040,
},
["혼돈의 에너지"] = {
221460,
221464,
221465,
},
["강화 오라"] = {
205052,
},
["유황 파괴자 핵"] = {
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
["빛 상태"] = {
205056,
},
["숨은 힘"] = {
205057,
216864,
},
["채광 함정 - 유황 파괴자 핵"] = {
205060,
},
["얼라이언스 진영 바꾸기"] = {
205062,
},
["호드 진영 바꾸기"] = {
205063,
},
["공허의 격류"] = {
1214665,
1215010,
1215786,
1270344,
},
["분노의 방패"] = {
205082,
},
["공허의 괴물"] = {
205084,
},
["지옥 실명"] = {
205097,
},
["아즈스나를 향해: 미학습 비행 경로 달라란 --> 아즈스나 - 얼라이언스"] = {
205098,
},
["아즈스나를 향해: 지역 타이틀 클라이언트 측 장면"] = {
205104,
},
["칼날 흔들기"] = {
205106,
},
["포악한 공격"] = {
205107,
205108,
},
["파괴의 돌개바람"] = {
205115,
205116,
226386,
226389,
},
["사냥꾼 안내서 소환"] = {
205137,
},
["약초채집 함정 - 무성히 자란 여우꽃"] = {
205139,
},
["으스스한 발효"] = {
205147,
243943,
},
["장착 강제"] = {
205152,
208779,
211764,
214715,
447467,
1246071,
},
["엘프 학살자 건물 공격"] = {
205153,
},
["녹색 수액괴물 장식"] = {
205156,
},
["감시자"] = {
205158,
205162,
},
["격려의 외침"] = {
205163,
},
["지옥나물 광선"] = {
205166,
},
["TEST 바다 거인 대포 분산 사격"] = {
205167,
},
["TEST 바다 거인 대포 분산 사격 제어기"] = {
205168,
},
["에틴 특수 걸음"] = {
205174,
},
["여우꽃 덤불"] = {
205177,
},
["아즈스나를 향해: 클라이언트 측 장면 후 순간이동"] = {
205182,
},
["울부짖는 불길"] = {
205184,
429360,
1244310,
},
["반란"] = {
205186,
205197,
256332,
256345,
277447,
279079,
279082,
},
["공포이빨"] = {
1213884,
},
["사망 페널티"] = {
205201,
348619,
403607,
403608,
},
["아즈스나를 향해: 미학습 비행 경로 달라란 --> 아즈스나 - 호드"] = {
205203,
},
["아즈스나를 향해: 까마귀 형태의 카드가 소환"] = {
205204,
},
["아즈스나를 향해: 나가 침공 클라이언트 측 장면"] = {
205206,
},
["무덤의 한기"] = {
205209,
},
["비밀 문 방향 - 스탤리스 왼쪽"] = {
205210,
},
["비밀 문 방향 - 여인 V 중앙"] = {
205211,
},
["비밀 문 방향 - 군주 E 오른쪽"] = {
205212,
},
["강화된 물방울"] = {
205213,
},
["강화된 물방울 투사체"] = {
205214,
},
["강화된 물방울 투사체 02"] = {
205215,
},
["강화된 물방울 소환"] = {
205216,
},
["정지장 수정"] = {
205225,
205226,
205230,
205346,
},
["수정 깨기"] = {
205227,
},
["물기둥 생성 오라"] = {
205229,
},
["지옥가죽 거대사냥개 죽음"] = {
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
["껍질벗기기"] = {
205243,
},
["TEST 바다 거인 돌진"] = {
205249,
205262,
},
["의식 주문 막대 취소"] = {
205263,
},
["역순 시전: 화약통"] = {
205269,
},
["우두머리 3 처치 대화"] = {
205271,
},
["충전 [DNT]"] = {
205272,
},
["우두머리 4 도입부 대화"] = {
205275,
},
["법의 위세"] = {
205279,
},
["충전 [김, DNT]"] = {
205281,
},
["충전 [짧음, DNT]"] = {
205282,
},
["텅빈 에너지 [DNT]"] = {
205283,
},
["충전 [+에너지, DNT]"] = {
205284,
},
["무두질 함정 - 지옥가죽 거대사냥개"] = {
205285,
},
["화약통 폭파"] = {
205286,
},
["벌레 안전하게 떨어짐"] = {
205288,
},
["전갈의 벗"] = {
205289,
},
["지옥 창"] = {
205313,
205315,
233810,
233821,
},
["검은 떼까마귀 요새 태양 시험"] = {
205314,
},
["바람의 군주의 일격"] = {
205320,
205414,
222029,
392983,
395519,
395521,
},
["생명력 설정 (15%-55% 무작위)"] = {
205322,
},
["주문 실패"] = {
205323,
},
["7.0 유물 - 드루이드"] = {
205324,
223830,
226769,
226780,
},
["실바나스 수호자 오라"] = {
205325,
},
["활기의 외침"] = {
205326,
205327,
},
["암울"] = {
206758,
222876,
},
["제일 신호"] = {
205333,
},
["난파의 만 비행 경로"] = {
205336,
},
["수지 점액"] = {
205338,
},
["대지의 파수꾼의 비늘"] = {
205340,
208562,
},
["위상 취소 추적 플래그"] = {
205349,
},
["악마사냥꾼"] = {
205356,
212611,
217311,
462065,
},
["올가미 발사"] = {
205365,
251909,
},
["조종하는 중"] = {
205375,
},
["순간이동: 용맹의 전당"] = {
213529,
228931,
232624,
},
["루론 생성 해제"] = {
205382,
},
["떠다니는 사쉬즈타르 단지"] = {
205388,
},
["루론 - 처치 점수 부여"] = {
205389,
},
["고양이 복제"] = {
205396,
},
["작살 낚시 점수"] = {
205401,
},
["루론 - 소환 오라"] = {
205402,
},
["작살 낚시"] = {
205405,
},
["필사적인 본능"] = {
205411,
205478,
358528,
},
["사냥꾼 근접 공격"] = {
205413,
},
["강타 오라"] = {
205416,
},
["공사 중"] = {
205419,
315336,
},
["울부짖는 화살"] = {
348064,
355839,
459805,
459806,
459808,
},
["아제로스 세계 시각 효과"] = {
205422,
},
["헬리아와의 대화"] = {
205424,
},
["낫 시나리오 준비"] = {
205426,
},
["보물 퀘스트 플래그"] = {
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
["징표 사격"] = {
205441,
},
["원거리 사냥꾼"] = {
205442,
},
["용맹의 전쟁검"] = {
208578,
},
["대화 - 카트라 전투"] = {
205450,
205451,
205452,
205453,
205454,
205455,
205456,
},
["고양이 소환 해제 신호"] = {
205463,
},
["로켓 스케이트 낚시"] = {
205466,
222262,
},
["이드"] = {
205477,
205535,
},
["나타노스 말머리: 2단계"] = {
205479,
},
["나타노스 말머리: 3단계"] = {
205480,
},
["나타노스 말머리: 4단계 1부"] = {
205481,
},
["나타노스 말머리: 5단계 1부"] = {
205482,
},
["나타노스 말머리: 5단계 2부"] = {
205483,
},
["다르그룰의 분노 시체 보기"] = {
205489,
},
["중심지 도입부 최종 장면 재생"] = {
205490,
},
["올빼미냥이 왕 호위 허수아비 1"] = {
205494,
},
["올빼미냥이 왕 호위 허수아비 2"] = {
205496,
},
["올빼미냥이 왕 호위 허수아비 3"] = {
205498,
},
["올빼미냥이 왕 호위 허수아비 4"] = {
205506,
},
["올빼미냥이 왕 호위 허수아비 5"] = {
205511,
},
["나타노스 말머리: 4단계 2부"] = {
205519,
},
["긴급치료"] = {
1271926,
},
["한손 무기 장착 지속효과 - 단검"] = {
205524,
},
["죽음의 표시"] = {
205531,
205616,
205619,
356712,
1293340,
},
["안개 속의 번개"] = {
205534,
},
["소용돌이의 근원 강화"] = {
205538,
},
["퀘스트 포기 - 징표"] = {
205540,
},
["대부족장 - 제거"] = {
205542,
},
["오딘의 격노"] = {
205545,
228902,
385059,
385060,
385062,
1223155,
1223156,
},
["워미 턴킨스 소환"] = {
205550,
},
["코로나 방출"] = {
1238176,
},
["로르나 말머리 01"] = {
205555,
},
["로르나 말머리 02"] = {
205557,
},
["로르나 말머리 03"] = {
205558,
},
["로르나 말머리 04"] = {
205559,
},
["로르나 말머리 05"] = {
205560,
},
["로르나 말머리 07"] = {
205561,
},
["코로나 방출 시각 효과"] = {
205563,
},
["로르나 말머리 06"] = {
205564,
},
["로저스 말머리 01"] = {
205565,
},
["로저스 말머리 02"] = {
205566,
},
["로저스 말머리 03"] = {
205568,
},
["로저스 말머리 04"] = {
205569,
},
["로르나 말머리 08"] = {
205570,
},
["로르나 말머리 09"] = {
205571,
},
["처치 점수: 달라란으로 귀환"] = {
205575,
},
["죽은 자와 저주받은 자 - 포기"] = {
205576,
205577,
},
["날 좀 보세요"] = {
205578,
},
["뽐내기"] = {
205579,
332338,
426423,
426479,
449231,
},
["날 그만 좀 보세요"] = {
205583,
},
["악몽의 부름"] = {
205588,
223117,
223120,
},
["칼날갈퀴"] = {
205589,
208601,
},
["소용돌이의 근원 강화 효과"] = {
205591,
},
["발키라의 메아리"] = {
205592,
205593,
},
["억류"] = {
205596,
},
["PH - No Charge CD During Battle Cry/Berserker Rage"] = {
205597,
205620,
},
["내면의 악마 깨우기"] = {
205598,
207128,
},
["추후 공개"] = {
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
["돌진의 도약"] = {
205601,
},
["돌진하는 혼돈"] = {
205602,
207532,
211495,
},
["마법 역전"] = {
205604,
},
["오라 생성 - 워미 턴킨스"] = {
205608,
},
["독기"] = {
272540,
341457,
358624,
358633,
377582,
1290231,
},
["검게 물듦"] = {
205612,
},
["오라 적용"] = {
205613,
205657,
205663,
205664,
205665,
205666,
205728,
},
["바다거북 탈것 소환"] = {
205615,
},
["바다거북 탈것 타기"] = {
205617,
},
["바다 거북 차량 타기 역순 시전"] = {
205618,
},
["불로 정화하리"] = {
205625,
208770,
},
["영원한 사냥"] = {
205626,
208769,
1270898,
1270900,
1270901,
1271092,
},
["뾰족한 쐐기"] = {
205627,
208790,
208796,
212881,
},
["악마의 짓밟기"] = {
205629,
208645,
213491,
280744,
},
["일리단의 손아귀"] = {
208175,
1233409,
1233417,
1233418,
1233579,
1233589,
},
["암살 신호용 권총"] = {
205635,
},
["지옥영혼 회전베기"] = {
205646,
239352,
},
["지옥 방출"] = {
234628,
234629,
234630,
234635,
234655,
},
["토라본의 시야상실 손목띠"] = {
205659,
},
["야생의 가속"] = {
205673,
},
["시간 변형체"] = {
205674,
},
["알리테스의 발열원"] = {
205675,
},
["에이트릴 덤불"] = {
205685,
},
["꿈잎사귀 덤불"] = {
205686,
},
["피아른스카글 덤불"] = {
205687,
},
["별빛 장미 덤불"] = {
205688,
},
["광포한 야수: 바실리스크"] = {
205691,
209967,
1218223,
},
["광포한 야수: 고릴라"] = {
205694,
208548,
},
["약초채집 함정 - 무성히 자란 에이트릴"] = {
205695,
},
["근원 충전과 파괴의 길 대기열 등록"] = {
205696,
},
["낮은 수준 호위 재개"] = {
205699,
235172,
},
["등불 놓기"] = {
205703,
},
["시간의 보주"] = {
216030,
376329,
},
["약초채집 함정 - 무성히 자란 꿈잎사귀"] = {
205712,
},
["약초채집 함정 - 무성히 자란 피아른스카글"] = {
205713,
},
["약초채집 함정 - 무성히 자란 별빛 장미"] = {
205714,
},
["포기: 꿈숲으로"] = {
205717,
205722,
},
["앵거스 스톰브루"] = {
205719,
},
["붉은 갈증"] = {
205723,
},
["가짜 유물 소환"] = {
205724,
},
["대마법 방벽"] = {
205725,
},
["PH - Can Attack During Aspect of the Turtle"] = {
205730,
},
["상상할 수 없는 악몽 생성"] = {
205739,
},
["잠복 분출"] = {
208237,
208322,
341547,
342498,
441791,
},
["모르갈라쉬의 아이기스"] = {
205742,
205776,
},
["전사 하늘도약 - 도약 완료"] = {
205744,
},
["쇠뇌 사격"] = {
205754,
205767,
},
["비전 보호막 후 시각 효과"] = {
205764,
},
["거북의 상 - 평온 오라"] = {
205769,
},
["고통의 시선 집중"] = {
205770,
205771,
},
["차가운 거푸집"] = {
205778,
},
["금속 주괴 녹이기"] = {
205779,
},
["고통의 폭발"] = {
205780,
205794,
},
["금속 주괴 생성"] = {
205781,
},
["고양"] = {
205786,
214338,
223052,
},
["정기"] = {
205787,
223054,
},
["켈다나스 쪽지 09~10"] = {
205789,
},
["플레이어 선택 - 초기화"] = {
205793,
227834,
},
["폭군"] = {
205800,
1271524,
},
["채광 함정 - 지옥판암 노출부"] = {
205802,
},
["채광 함정 - 커다란 지옥판암 융기"] = {
205804,
},
["채광 함정 - 거대한 지옥판암 광맥"] = {
205805,
},
["엘레멘티움 운반 중"] = {
205810,
},
["높은산으로 하늘도약"] = {
205813,
205814,
},
["추적 퀘스트 - 높은산 순간이동"] = {
205815,
},
["들창엄니 뼈 다리갑옷"] = {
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
["야수 (기계) 길들이기 시각효과"] = {
205835,
},
["쇠뇌 수리"] = {
205836,
},
["쇠뇌 손상"] = {
205839,
},
["곱사등이와 손바닥 마주치기"] = {
205840,
},
["쇠뇌 생성 효과"] = {
205841,
},
["꿈결"] = {
205843,
206000,
206001,
206243,
408471,
},
["시전 - 폭발물 설치"] = {
205846,
},
["전함 출격"] = {
205847,
205966,
},
["얼라이언스 전함"] = {
205860,
},
["TEST Ride Ballista"] = {
205864,
},
["TEST Ballista Vehicle Missile"] = {
205867,
},
["검은 떼까마귀 요새 열쇠 소환"] = {
205873,
},
["격돌 - 오른손 오라"] = {
205879,
},
["격돌 - 왼손 오라"] = {
205882,
},
["TEST Flight Aura"] = {
205883,
},
["TEST Missile"] = {
205887,
},
["마력 장막"] = {
209714,
312017,
356352,
},
["전속 항해"] = {
205909,
},
["클롬푸 낮은 북"] = {
205911,
},
["클롬푸 중간 북"] = {
205914,
},
["클롬푸 높은 북"] = {
205915,
},
["유물 소환 시전"] = {
205920,
},
["우현 대포"] = {
205921,
},
["하드로그의 복장"] = {
205925,
},
["군단 면역"] = {
205940,
},
["대드루이드의 징표"] = {
205944,
},
["보푸 높은 북"] = {
205949,
},
["보푸 중간 북"] = {
205950,
},
["보푸 낮은 북"] = {
205951,
},
["신속 대포"] = {
205959,
206163,
},
["뜨거운 공기"] = {
205960,
},
["좌현 대포"] = {
205961,
},
["가스 방출"] = {
205962,
},
["팅크 낮은 북"] = {
205973,
},
["팅크 중간 북"] = {
205974,
},
["팅크 높은 북"] = {
205975,
},
["호드 전함"] = {
205977,
},
["전함 폭발"] = {
205995,
},
["판매"] = {
205997,
},
["꿈결 플레이어 외형"] = {
206002,
},
["꿈의 복제"] = {
206005,
},
["졸림"] = {
206006,
},
["클롬푸룰의 복장"] = {
206007,
},
["깨어나지 않음"] = {
206008,
},
["보푸룰의 복장"] = {
206009,
},
["팅크룰의 복장"] = {
206010,
},
["취소/완료 장면 - 드루이드 응원"] = {
206018,
},
["선내"] = {
206024,
},
["팅커벨 소환"] = {
206026,
},
["별보라 기리기"] = {
206028,
},
["주먹 인사"] = {
206029,
},
["함선 파괴"] = {
206048,
209429,
},
["활 찌르기"] = {
206051,
},
["화살 뚫기"] = {
206061,
},
["악몽 세트"] = {
206068,
},
["항해"] = {
206077,
206084,
},
["악몽 속으로"] = {
206101,
206103,
206109,
},
["도전자의 힘"] = {
206150,
},
["도전자의 짐"] = {
206151,
},
["견고한 돌 배달"] = {
206157,
206158,
},
["묵직한"] = {
206182,
},
["끙끙거리는 중"] = {
206183,
},
["우체국장의 사무실로 순간이동"] = {
206185,
260816,
260819,
},
["거북이 02 폭탄 생성 폭발성 피조물"] = {
206199,
},
["화약통 폭발"] = {
206202,
},
["거북이 06 폭탄 시간 시전"] = {
206203,
},
["액화 지옥불"] = {
206204,
206554,
206561,
206611,
206616,
206621,
206622,
206624,
},
["화약통 시각효과 오라"] = {
206208,
},
["강화된 지옥의 결속"] = {
206366,
209029,
209086,
},
["지옥의 결속"] = {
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
248659,
252624,
353788,
354088,
},
["밤샘 실체"] = {
206225,
206255,
},
["굴단의 눈"] = {
206226,
207718,
209324,
209463,
1250208,
},
["시간 정지장"] = {
208917,
402618,
417544,
},
["바다거북에게 돌아가기"] = {
206240,
},
["수면공포증"] = {
206242,
},
["상자 소환 시전"] = {
206244,
},
["역병 하늘상자"] = {
206253,
},
["전투 경계 오라 (온전한 방)"] = {
206261,
},
["대드루이드"] = {
206300,
},
["투거스 생성 오라"] = {
206301,
},
["투거스 탈것 생성 오라"] = {
206302,
},
["아지노스의 현신"] = {
206305,
221148,
221149,
221151,
226932,
227264,
227277,
227281,
},
["타락 유성"] = {
206308,
},
["환영 악몽"] = {
206385,
206391,
467378,
},
["점막 소환"] = {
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
["부당 이득"] = {
206317,
209417,
},
["타락의 황폐"] = {
206323,
},
["야생의 부름"] = {
361582,
361641,
361709,
361712,
362753,
362754,
},
["스레인의 사슬"] = {
281573,
},
["지옥폭발"] = {
206620,
206627,
},
["말퓨리온의 징표"] = {
206353,
},
["유물 파편 소환"] = {
206359,
},
["차원문 생성"] = {
206368,
234803,
272991,
1279693,
},
["Cosmetic - Spawn Legion Structure"] = {
206375,
},
["유물 파편 투사체"] = {
206379,
},
["유물 폭발 트리거"] = {
206381,
},
["빛 훔치기"] = {
206387,
216944,
},
["PH - Healing Touch/Regrowth Reduce Swiftmend CD"] = {
206389,
},
["대화 - 우두머리 전투 시작 대화"] = {
206394,
},
["구슬 생성"] = {
206395,
},
["미끼 폭탄"] = {
206396,
226650,
},
["수호자 소환 - 브란 브론즈비어드"] = {
206404,
},
["수호자 소환 유지 - 브란 브론즈비어드"] = {
206405,
},
["처치 점수: 하늘뿔"] = {
206410,
},
["명사수 - 오레스테스 붙잡힘"] = {
206411,
},
["Location Kill Criteria"] = {
206414,
},
["Death Aura: Test Location"] = {
206415,
},
["첫 번째 피"] = {
206416,
},
["생선 폭탄"] = {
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
["대화 - 우두머리 전투 마지막 단계 대화"] = {
206426,
},
["얀드비크의 마지막 희망 오라 갱신"] = {
206428,
},
["전쟁파괴자"] = {
206436,
206439,
262161,
404529,
405698,
1223103,
1223108,
1223110,
},
["암흑 유령 생성 주문 녹색"] = {
206435,
},
["퀘스트 포기 - 무기 전사"] = {
206441,
206445,
},
["인사 오라"] = {
206443,
206449,
206450,
},
["눈물"] = {
206447,
},
["고대 신 마무리 일격 주문 막대"] = {
206448,
},
["검은 비밀 - 브란 설명 01"] = {
206451,
},
["검은 비밀 - 브란 설명 02"] = {
206452,
},
["검은 비밀 - 브란 설명 03"] = {
206453,
},
["업그레이드 2.0 - 플레이어 기다리기 - 위장"] = {
206454,
},
["마무리 일격!"] = {
206455,
206456,
},
["Boost 2.0 - Wait For Player"] = {
206457,
},
["헤스 하이마운틴 소환"] = {
206461,
},
["대지의 일격"] = {
206463,
207727,
},
["Dark Secrets - Kill Credit A"] = {
206465,
},
["자카이즈 흡수"] = {
206467,
},
["Kill Credit: Test Location"] = {
206468,
},
["꿈틀대는 의지파괴자 제거"] = {
206469,
},
["특성이름"] = {
206471,
},
["혼돈의 회전베기"] = {
206475,
},
["갈무리한 기운"] = {
206476,
208628,
},
["악마의 식탐"] = {
206478,
210041,
},
["비전 침투"] = {
206482,
206484,
206487,
214182,
},
["군단 물체 소환 해제"] = {
206493,
206619,
},
["죽음 오라: 십자로 차원문 #1"] = {
206495,
},
["Kill Credit: Crossroads Portal #1"] = {
206496,
},
["공명하는 방벽"] = {
206497,
},
["살게라스의 불꽃"] = {
238074,
},
["절단된 영혼"] = {
229524,
229534,
267196,
267622,
278275,
337687,
367769,
},
["지옥 발산"] = {
206513,
206525,
216952,
216953,
252010,
},
["점막 생성 해제"] = {
206542,
212833,
},
["에메랄드의 꿈"] = {
206556,
206812,
370368,
371268,
371269,
373032,
375232,
},
["관리인"] = {
206559,
208095,
208098,
},
["서릿발 시선"] = {
223411,
},
["잃어버린 빛"] = {
206567,
},
["용의 돌진"] = {
206572,
206579,
1217487,
},
["공명의 베기"] = {
257703,
},
["혜성 충돌"] = {
206577,
206628,
},
["시간의 흐름 속도 증가"] = {
206578,
},
["시간의 흐름 속도 감소"] = {
206587,
},
["마차 바로 세우는 중..."] = {
206605,
209013,
},
["시간 방출"] = {
219964,
219965,
219966,
387142,
},
["악몽의 뿌리"] = {
206625,
},
["Kill Credit- Wagon Bunny"] = {
206626,
},
["Kill Credit- Barrel Bunny"] = {
206630,
},
["곡물 모으는 중..."] = {
206631,
209039,
},
["상자 정리 중..."] = {
206632,
209040,
},
["Kill Credit- Crate Bunny"] = {
206633,
},
["긴 의자 세우는 중..."] = {
206634,
209038,
},
["Kill Credit- Bench Bunny"] = {
206635,
},
["마나 파열"] = {
206645,
206711,
206748,
},
["어둠에 물드는 영혼"] = {
222209,
222222,
440042,
},
["악몽의 칼날"] = {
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
["돌이빨 시장"] = {
206659,
206660,
},
["경험치 제거"] = {
206662,
306600,
306715,
348443,
},
["경계 지원군"] = {
206666,
206667,
},
["고양이 소환 해제 신호 2"] = {
206669,
},
["바위 먹기"] = {
206671,
},
["정수 붕괴"] = {
212519,
332239,
332250,
332255,
445466,
1235731,
},
["이글거리는 낙인"] = {
211633,
214341,
1235582,
},
["자연의 정화"] = {
206681,
},
["밤샘 공명"] = {
206682,
},
["시간 증가"] = {
206683,
},
["시간 감소"] = {
206684,
},
["캐릭터 업그레이드 2.0 [도적|잠행] - 이벤트 - 연계 점수 5점으로 절개 시"] = {
206686,
},
["질식의 안개"] = {
272004,
272005,
272006,
},
["우두머리 화염"] = {
206705,
},
["하늘뿔 탈것: 유지"] = {
206714,
},
["생존 사냥꾼 탈것: 유지"] = {
206715,
},
["주술사 탈것: 유지"] = {
206716,
},
["무작위 탈것 소환"] = {
206718,
211271,
},
["고대의 전쟁에서 순간이동 (높은산)"] = {
206720,
234251,
234252,
234253,
},
["광부 탈것: 유지"] = {
206721,
},
["크롤리악 공성전"] = {
206724,
206726,
},
["플레이어 시전 장면 소환"] = {
206734,
208443,
},
["신성한 불길"] = {
206735,
207036,
406545,
},
["지옥 방첨탑"] = {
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
["암흑의 수확"] = {
387016,
387018,
1270426,
},
["파괴의 불꽃"] = {
218651,
248767,
},
["공격 2레벨"] = {
206754,
},
["무작위 사전 탈것 (지역 오라)"] = {
206759,
211272,
},
["정화의 소생"] = {
206761,
},
["무시무시한 비명"] = {
206762,
},
["우상 파괴"] = {
206766,
243807,
},
["타락의 고름"] = {
206774,
206846,
},
["악몽의 공허"] = {
206776,
},
["하늘빛질풍 장수거북 타기 취소"] = {
206781,
},
["타락의 존재"] = {
206782,
207581,
207607,
267508,
271198,
273295,
},
["독이 든 조각"] = {
206788,
206789,
206796,
215062,
},
["브라이타그 퀘스트 완료"] = {
206790,
},
["전장 경계"] = {
206797,
},
["브라이타그 해방"] = {
206800,
},
["하늘에서 내리는 비"] = {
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
["에테리얼 번개"] = {
206814,
},
["청소의 분노"] = {
206820,
206824,
206834,
},
["육즙이 많은 잔치 음식"] = {
206835,
207502,
207503,
207505,
},
["베스리즈의 응시"] = {
207627,
208533,
},
["이벤트 보내기 - 오레스테스의 죽음 RP"] = {
206842,
},
["공허로 오염된 칼날"] = {
206845,
},
["악몽의 손길"] = {
206855,
},
["타락한 그하니르 획득"] = {
206858,
},
["우르솔 등장"] = {
206862,
},
["수호자의 각성"] = {
206863,
},
["현실로 사라짐"] = {
206872,
},
["타락: 헤아릴 수 없는 현실"] = {
206876,
206878,
207160,
},
["위축"] = {
229308,
381959,
442431,
},
["칼렉의 환영 소환"] = {
206916,
},
["PH - Serendipity Has Chance To Fully Reset CD"] = {
206924,
},
["피 들이키기"] = {
291338,
314980,
},
["비전 갑옷"] = {
206932,
},
["PH Holy Words Trigger Serendipity On Other Holy Words"] = {
206950,
},
["질긴 복어"] = {
206955,
206956,
},
["죽음의 요새의 결의"] = {
206967,
},
["방어구 쪼개기"] = {
206972,
},
["그하니르의 수호자 소환"] = {
206979,
206981,
206982,
},
["천둥 토템 공격"] = {
206992,
206993,
224824,
224827,
},
["번개 공세"] = {
207001,
},
["우르솔"] = {
207007,
207937,
},
["우두머리의 도전"] = {
207017,
},
["살의"] = {
207018,
252191,
},
["힐난"] = {
207025,
},
["고문관"] = {
207029,
240798,
},
["촉수 회오리"] = {
207041,
},
["사쉬즈타르 대포 오라"] = {
207050,
},
["사쉬즈타르 대포 오라 죽음"] = {
207054,
},
["사쉬즈타르 작살"] = {
207059,
},
["얼어붙는 안개"] = {
207060,
239891,
},
["살상 효율"] = {
207061,
},
["사쉬즈타르 폭발"] = {
207064,
},
["불안정한 신성한 힘"] = {
207066,
},
["티탄의 우레"] = {
207068,
207081,
207094,
},
["신의 격노 일부 채우기"] = {
207070,
223673,
223675,
},
["생명력 34% 이상일 때 발동"] = {
207075,
},
["생명력 99% 이상일 때 발동"] = {
207077,
207107,
207534,
},
["생명력 99%"] = {
207078,
207109,
207535,
},
["생명력 34%"] = {
207080,
},
["소환: 테린 수호자"] = {
207082,
},
["소환 유지: 테린"] = {
207083,
},
["불타는 신의 격노"] = {
207086,
},
["연쇄 해일"] = {
207088,
},
["_JKL - No Agro"] = {
207089,
},
["지독한 파도"] = {
207092,
},
["지옥불길의 손길"] = {
207098,
},
["리브스 타기 역순"] = {
207102,
224977,
},
["리브스 타기"] = {
207103,
},
["룬 감쇠"] = {
207104,
221322,
},
["생명력 16%"] = {
207105,
},
["생명력 16% 이상일 때 발동"] = {
207106,
},
["수그러짐"] = {
323488,
},
["붕대 뭉치"] = {
207115,
},
["절망의 구체"] = {
207117,
},
["바다의 부름"] = {
207118,
210029,
210030,
210031,
210032,
210033,
222504,
},
["달라란에서 마일라 소환"] = {
207124,
},
["달라란에서 폭풍부리 소환"] = {
207125,
},
["만년설"] = {
207126,
},
["굶주린 룬 무기"] = {
207127,
},
["무작위 강화 업그레이드 변형"] = {
207138,
},
["청소 끝"] = {
207327,
},
["꼼짝 못하는 사냥감"] = {
207144,
207149,
},
["대화: 발트와 도착"] = {
207152,
},
["메아리치는 전당 정화"] = {
207154,
207155,
},
["오물주둥이 출몰"] = {
207156,
207157,
},
["그하니르 전달"] = {
207158,
},
["코볼트 기습 공격"] = {
207159,
},
["괴물의 힘"] = {
207161,
207165,
211831,
},
["다가오는 겨울"] = {
207170,
207171,
391805,
},
["유물 파괴: 무법 도적"] = {
207176,
},
["유물 파괴: 징벌 성기사"] = {
207177,
},
["유물 파괴: 회복 드루이드"] = {
207178,
},
["유물 파괴: 복수 악마사냥꾼"] = {
207179,
},
["환영 복제 생성 시각효과"] = {
207180,
},
["유물 파괴: 파멸 악마사냥꾼"] = {
207181,
},
["환영 복제 죽음 시각효과"] = {
207182,
},
["하늘뿔 탈환"] = {
207183,
207184,
},
["티란데 확인 1"] = {
207189,
},
["추종자: 타란 주"] = {
207190,
207217,
},
["티란데 확인 2"] = {
207191,
},
["티란데 확인 3"] = {
207192,
},
["티란데 확인 4"] = {
207193,
},
["켈 퀘스트 수락"] = {
207198,
},
["데스윙의 무기"] = {
207201,
207202,
207204,
207205,
},
["서리 보호막"] = {
440857,
},
["몰아치는 파도"] = {
207206,
},
["티란데 확인 0"] = {
207208,
225112,
},
["정결의 의식"] = {
207215,
},
["유물 파괴: 타스도라"] = {
207216,
},
["유물 파괴: 티탄분쇄자"] = {
207218,
},
["추종자: 원숭이 왕"] = {
207219,
},
["추종자: 앵거스 아이언피스트"] = {
207220,
},
["잠자는 중"] = {
207221,
258336,
265229,
274520,
284190,
307464,
385103,
415854,
},
["추종자: 히로"] = {
207222,
},
["추종자: 실라라 스틸송"] = {
207223,
},
["추종자: 아이기라"] = {
207225,
},
["쇠뇌 제작"] = {
207227,
},
["임시 작살"] = {
207231,
},
["추종자: 폭풍소환사 마일라"] = {
207232,
211710,
},
["추종자: 군주 히드락시스"] = {
207233,
211707,
},
["추종자: 셀레스토스"] = {
207235,
},
["추종자: 노분도"] = {
207236,
},
["추종자: 레가르 어스퓨리"] = {
207237,
},
["추종자: 스칼디우스"] = {
207238,
},
["추종자: 아발란치온"] = {
207239,
},
["추종자: 멀른 어스퓨리"] = {
207240,
},
["추종자: 칼리두스"] = {
207247,
},
["추종자: 주베카 섀도브레이커"] = {
207248,
},
["추종자: 키라 아이어소울"] = {
207250,
},
["추종자: 신펠 블라이트스원"] = {
207251,
},
["추종자: 지닌 스마이드"] = {
207252,
},
["추종자: 에레다르 쌍둥이"] = {
207254,
},
["권능의 비"] = {
207255,
},
["박쥐 생성기"] = {
207257,
},
["플레이어 바네사 소환"] = {
207259,
207270,
},
["생명력 5% 이상일 때 발동"] = {
207262,
},
["생명력 5%"] = {
207263,
},
["에메랄드 영혼"] = {
207266,
},
["죽음의 수호물"] = {
207273,
},
["데스트로매스 드러내기"] = {
207276,
},
["업그레이드 2.0 - 떨어뜨리기 전투"] = {
207279,
},
["일곱 사자의 포효"] = {
207318,
},
["여왕의 승천"] = {
207285,
207288,
},
["수라마르"] = {
207286,
455253,
},
["자신을 죽음수호자의 위상으로 설정"] = {
207287,
},
["고정의 시선"] = {
207293,
},
["유물 파괴: 혈기 죽음의 기사"] = {
207303,
},
["유물 파괴: 냉기 죽음의 기사"] = {
207306,
},
["유물 파괴: 부정 죽음의 기사"] = {
207307,
},
["유물 파괴: 조화 드루이드"] = {
207308,
},
["유물 파괴: 야성 드루이드"] = {
207309,
},
["유물 파괴: 수호 드루이드"] = {
207310,
},
["대화: 사울팽"] = {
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
["썩은위액 누더기골렘"] = {
212027,
},
["유물 파괴: 칼날갈퀴"] = {
207314,
231089,
},
["일천 영혼의 고통"] = {
207320,
},
["티란데와 엘로시르 1"] = {
207322,
},
["유물 파괴: 비전 마법사"] = {
207329,
},
["유물 파괴: 화염 마법사"] = {
207330,
},
["유물 파괴: 냉기 마법사"] = {
207331,
},
["유물 파괴: 양조 수도사"] = {
207332,
},
["유물 파괴: 운무 수도사"] = {
207334,
},
["유물 파괴: 풍운 수도사"] = {
207335,
},
["유물 파괴: 신성 성기사"] = {
207336,
},
["유물 파괴: 보호 성기사"] = {
207337,
},
["유물 파괴: 수양 사제"] = {
207338,
},
["유물 파괴: 신성 사제"] = {
207339,
210423,
},
["유물 파괴: 암흑 사제"] = {
207340,
},
["제피로스의 영혼"] = {
207341,
},
["방향 감각 상실"] = {
207342,
229600,
242085,
256050,
261435,
339683,
354330,
376392,
382025,
385185,
1243388,
1243389,
},
["알드라치의 문양"] = {
207343,
391409,
},
["도난당한 정수"] = {
1244626,
},
["비탄의 오라"] = {
207347,
1227151,
1227154,
},
["물난리"] = {
207348,
},
["안개 품은 늑대"] = {
207351,
207524,
207527,
},
["날카로운 전투검"] = {
207352,
},
["해일 어머니의 손길"] = {
207354,
209950,
},
["위기 상황"] = {
207355,
208416,
},
["회복의 물결"] = {
207356,
},
["조수 웅덩이"] = {
207358,
},
["여왕의 율령"] = {
207360,
},
["유물 파괴: 타락한 왕자의 칼날"] = {
207361,
},
["누적 치유"] = {
207362,
208205,
228948,
},
["유물 파괴: 저주받은 자의 아귀"] = {
207363,
},
["파도의 기운"] = {
207364,
209843,
},
["유물 파괴: 펠로멜로른"] = {
207365,
},
["순간이동 보랏빛 성채 첨탑 상층 - 부서진 섬"] = {
207368,
},
["유물 파괴: 하늘의 주먹"] = {
207369,
},
["순간이동 보랏빛 성채 첨탑 하층 - 부서진 섬"] = {
207370,
},
["Boost 2.0 [Rogue|Assn] - Advanced Combat A - Watcher"] = {
207372,
},
["지옥 하늘"] = {
207373,
225515,
},
["불지옥의 위력"] = {
207375,
},
["유물 파괴: 대재앙"] = {
207377,
},
["유물 파괴: 저승바람 수확기"] = {
207378,
},
["유물 파괴: 엘룬의 낫"] = {
207379,
},
["풍요"] = {
207383,
430253,
462453,
462939,
462940,
470387,
1220518,
1239024,
1246779,
1248190,
1251294,
1279394,
},
["봄꽃"] = {
207385,
},
["유물 파괴: 암살 도적"] = {
207388,
},
["유물 파괴: 잠행 도적"] = {
207389,
},
["유물 파괴: 정기 주술사"] = {
207390,
},
["유물 파괴: 고양 주술사"] = {
207391,
},
["유물 파괴: 복원 주술사"] = {
207392,
},
["유물 파괴: 고통 흑마법사"] = {
207393,
},
["유물 파괴: 악마 흑마법사"] = {
207394,
},
["유물 파괴: 파괴 흑마법사"] = {
207395,
},
["유물 파괴: 무기 전사"] = {
207396,
},
["유물 파괴: 분노 전사"] = {
207397,
},
["유물 파괴: 방어 전사"] = {
207398,
},
["선조의 활력"] = {
207401,
},
["켈다나스의 주문석"] = {
207402,
223622,
223768,
},
["시들어버린 수호의 고대정령 오라 타이머"] = {
207403,
},
["모든 유물 파괴"] = {
207405,
},
["영혼 저미기"] = {
216218,
},
["자카이즈 2 단계 조련사"] = {
207414,
},
["악몽의 징표"] = {
207419,
},
["티란데 확인 5"] = {
207425,
},
["티란데 확인 6"] = {
207426,
},
["티란데 아샬라 탑승"] = {
207427,
},
["사바릭의 최고 걸작"] = {
207472,
},
["현혹된 메마른 자"] = {
207429,
},
["마력 100%"] = {
207430,
285891,
},
["타락한 그하니르 장착"] = {
207431,
},
["타락한 그하니르 예비 생성"] = {
207432,
208482,
},
["마력 50%"] = {
207434,
},
["현혹 제거 기절"] = {
207436,
},
["마력 75%"] = {
207437,
},
["아그라마르의 걸음"] = {
226974,
1221408,
},
["점수 - 균열 흡수"] = {
207449,
211693,
},
["신성 균열"] = {
207452,
},
["장식 - 녹이기"] = {
207454,
},
["악몽의 씨앗 생성"] = {
207455,
},
["강굽이 영혼의 여행"] = {
207457,
},
["사냥 내기"] = {
207461,
207473,
},
["신의 격노 가득 채우기"] = {
207477,
},
["생명력 35%"] = {
207479,
},
["생명력 35% 이상일 때 발동"] = {
207480,
},
["영혼 여행으로부터 순간이동"] = {
207483,
},
["곰 변신 취소"] = {
207484,
},
["오라 포기 취소"] = {
207485,
225350,
},
["사냥 도전 완료"] = {
207489,
},
["집중된 공허"] = {
207492,
244817,
244823,
244828,
244859,
244861,
},
["에너지 추방"] = {
207493,
},
["점수 - 에너지 추방"] = {
207494,
},
["집중된 공허 과부하"] = {
207496,
},
["대포 들어가기"] = {
207497,
},
["작살 폭발"] = {
207499,
207504,
},
["지옥 살포기 폭발"] = {
207508,
},
["정리정돈"] = {
207513,
207531,
},
["생명력 65% 이상일 때 발동"] = {
207515,
},
["생명력 65%"] = {
207517,
},
["생명력 90% 이상일 때 발동"] = {
207518,
},
["생명력 90%"] = {
207519,
},
["끝없는 증오"] = {
207528,
213479,
213480,
},
["점수 - 모든 바늘 파괴됨"] = {
207529,
},
["회개 마나 소모 감소"] = {
207538,
},
["고통의 불꽃"] = {
207548,
209252,
},
["고통 저항"] = {
207549,
},
["순간이동 - 마력의 금고"] = {
207551,
207901,
208013,
211719,
},
["토템의 부활"] = {
255234,
},
["그하니르"] = {
207561,
207562,
207563,
},
["비명의 바위산"] = {
207571,
207572,
},
["시신 뒤지기"] = {
207577,
207590,
224870,
224876,
224883,
},
["어머니 나무의 부름"] = {
207582,
},
["유물 지식 축적"] = {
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
["사술 우상 제작"] = {
207596,
},
["플레이어 지역 오라 갱신"] = {
207597,
},
["파멸의 인도자의 빛"] = {
207604,
},
["Kill Credit: \"Apex Predator\""] = {
207605,
},
["싹쓸이"] = {
207620,
207625,
207630,
214672,
233640,
401071,
401072,
},
["황금 발키르의 선물"] = {
378279,
},
["Todd Borden 공물 - 주문 시각 효과"] = {
207632,
},
["꿈에서 깨어남"] = {
207634,
207636,
207814,
},
["사나운 새끼 로크 소환"] = {
207638,
},
["탁탁의 연 소환 (비취 숲 1 레벨로)"] = {
207641,
},
["탁탁의 연 소환 (비취 숲 2 레벨로)"] = {
207651,
},
["시나리오 후 급사 소환"] = {
207653,
},
["악몽의 시선"] = {
207663,
},
["집중된 인장"] = {
207666,
},
["비룡추적자"] = {
207670,
207671,
},
["수호자의 존재"] = {
207672,
},
["에너지 추적기"] = {
207677,
229929,
287213,
287243,
296465,
348739,
},
["녹아내림"] = {
207679,
},
["파도의 왕좌로 이동"] = {
207683,
},
["병영"] = {
207688,
218416,
227295,
282317,
285158,
},
["쓰레기 투하"] = {
207689,
},
["우르솔 소환"] = {
207691,
},
["공생타"] = {
207694,
},
["흐릿함"] = {
207702,
},
["또렷함"] = {
207703,
},
["속도광"] = {
207704,
},
["늑대 생성"] = {
207708,
},
["집중시전 지정상태"] = {
207710,
},
["혈석"] = {
207711,
211664,
211682,
1224133,
},
["아이템 레벨 증가"] = {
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
["여행자용 배낭"] = {
207725,
},
["처치 점수: 키라 아이어소울"] = {
207726,
209987,
},
["벌로 벌꿀술 한잔 하시죠!"] = {
207733,
},
["장식 - 양손 무기 공격 효과 - 충격 동반"] = {
207735,
},
["어둠의 결투"] = {
207736,
207756,
210558,
},
["파멸과 어둠"] = {
207737,
},
["이벤트 - 풀려난 아주어고스"] = {
207746,
},
["폭풍 비룡 신호"] = {
207749,
207751,
},
["이벤트 - 회복된 아주어고스"] = {
207750,
},
["아주어고스 변신"] = {
207752,
207763,
207897,
},
["아주어고스 소환"] = {
207754,
207755,
207838,
211724,
211725,
},
["대화 - 아주어고스 인사"] = {
207758,
},
["어두움"] = {
207759,
278372,
},
["혈석 제어"] = {
207761,
209985,
},
["공허 충돌"] = {
207768,
207813,
245773,
1223166,
1223167,
1248084,
1277775,
},
["잿빛 존재 해방"] = {
207774,
207828,
},
["후지에다의 격노"] = {
207776,
},
["세안아르 분노"] = {
207780,
},
["바람의 의식"] = {
268195,
274440,
297981,
298006,
},
["대화 - 잡혀 있는 아주어고스"] = {
207782,
207783,
207784,
207785,
207786,
},
["대화 - 풀려난 아주어고스"] = {
207787,
207788,
207789,
207790,
211721,
211726,
},
["아주어고스 신호 - 기록 보존소로 달리기"] = {
207793,
},
["영혼착취자 알라리 소환"] = {
207795,
},
["이벤트 - 에너지 우두머리 사전 생성"] = {
207797,
},
["이벤트 - 에너지 우두머리 생성"] = {
207798,
},
["신성한 심판 생성"] = {
207799,
},
["암흑에 사로잡힘"] = {
207801,
},
["신호의 봉화"] = {
207806,
},
["생명력 40 이상일 때 발동"] = {
207808,
},
["반응 - 생명력 40 이상"] = {
207809,
},
["엄숙한 밤의 영약"] = {
207815,
208182,
210385,
},
["소총 오라"] = {
207817,
},
["업그레이드 2.0 - 임시 - 피해 보상"] = {
207822,
},
["아주어고스 신호 - 균열로 달리기"] = {
207836,
},
["대화 - 균열"] = {
207837,
211763,
},
["이벤트 - 균열 도달"] = {
207839,
},
["아주어고스 신호 - 기록 보존소 이후 RP"] = {
207840,
},
["카쿠샨의 폭풍비늘 건틀릿"] = {
207844,
},
["카르가스의 희생된 손"] = {
207845,
207846,
},
["내면의 야성"] = {
207852,
207854,
207855,
},
["두 번째 시험"] = {
207858,
},
["지면 전율"] = {
207863,
369611,
1250766,
1250767,
1250959,
},
["폭풍 오라"] = {
207864,
207869,
207875,
},
["회오리 전율"] = {
207867,
},
["아담의 사냥꾼의 징표 오라 플레이어 이름"] = {
207874,
},
["PH - Blocks Generate Rage"] = {
207877,
},
["PH - Blocks Generate Rage - Energize"] = {
207878,
},
["지옥불 분출"] = {
248253,
410020,
411647,
},
["용기 점유"] = {
207882,
208364,
},
["망령 변신"] = {
207884,
},
["에루낙과 머키 만남"] = {
207894,
},
["아주어고스 신호 - 마력의 탑 차원문 RP"] = {
207896,
},
["Create Shipment - Troop - Monk - Niuzao - Ox Initiate"] = {
207899,
},
["Build Troop - Student of Niuzao - Ox Initiate"] = {
207900,
},
["보호 대상 소환"] = {
207902,
},
["얼음파괴 용암 폭발"] = {
207904,
},
["레아 파티원"] = {
207905,
208528,
},
["맹렬한 화염"] = {
215816,
},
["고물 밧줄 광선"] = {
207910,
},
["클라우드폴의 연설"] = {
207911,
},
["바이랄 생성"] = {
207916,
},
["티란데 확인 7"] = {
207921,
},
["이물 밧줄 광선"] = {
207922,
},
["탁탁의 연 소환 (유랑도 1 레벨로)"] = {
207924,
},
["탁탁의 연 소환 (유랑도 2 레벨로)"] = {
207928,
},
["임프 손 상태"] = {
207929,
},
["주문막대 오라: 금속 주괴"] = {
207931,
},
["Boost 2.0 [Rogue|Assn] - Advanced Combat B - Watcher"] = {
207933,
},
["잿가루 붓기"] = {
207934,
},
["주문막대 오라: 녹아내린 잿가루"] = {
207935,
},
["주문막대 오라: 거푸집"] = {
207936,
},
["빛의 분노 기본"] = {
207945,
},
["빛의 분노 제어"] = {
207949,
},
["사크로래쉬의 암흑 일격"] = {
386986,
},
["Kill Credit: The Grey One"] = {
207962,
},
["격노의 불꽃"] = {
207966,
},
["조건: 병영 #1"] = {
207989,
},
["오라 취소: 병영 #1"] = {
207990,
},
["마일라 하이마운틴이 가까이에 있음"] = {
207992,
},
["제어된 빛의 분노"] = {
207993,
207996,
},
["뒤틀린 황천의 화염"] = {
207995,
},
["얼음 사슬"] = {
207997,
208003,
232730,
},
["뒤틀린 황천의 한기"] = {
207998,
},
["뒤틀린 황천의 충격"] = {
207999,
},
["힘을 담을 그릇"] = {
208002,
246978,
},
["증강 생성 - 병력 - 수도사 - 쉬엔 - 백호 수습생"] = {
208016,
},
["병력 생산 - 쉬엔의 제자 - 백호 수습생"] = {
208017,
},
["증강 생성 - 병력 - 수도사 - 츠지 - 주학 수습생"] = {
208018,
},
["병력 생산 - 츠지의 제자 - 주학 수습생"] = {
208019,
},
["티란데 확인 6.5"] = {
208020,
},
["처치 점수: 릿신 플레임스카울"] = {
208021,
211645,
},
["마일라 소환"] = {
208022,
208023,
},
["그레이스카이 소환"] = {
208024,
208025,
},
["공허의 구속"] = {
208026,
1243863,
1243881,
},
["아주어고스 신호 - 기록 보존소를 향해 달림"] = {
208029,
},
["세푸즈의 비밀"] = {
208052,
226262,
228005,
236763,
},
["칼 소환"] = {
208053,
},
["동물 소환"] = {
208062,
1290660,
},
["앵거스 아이언피스트 소환"] = {
208063,
208417,
},
["곰 소환"] = {
208066,
210585,
423783,
471990,
471993,
1225858,
},
["유물 파괴: 빛의 분노"] = {
208067,
},
["곰 소환 취소"] = {
208070,
208074,
208077,
},
["로크 소환"] = {
208073,
},
["기생충 어둠 악마"] = {
208079,
210425,
221087,
221089,
},
["실라라 섀도하트 소환"] = {
208084,
},
["점수 - 차원문 사용"] = {
208087,
},
["처치 점수: 신펠 블라이트스원"] = {
208092,
},
["아델리와 에루낙의 대화"] = {
208096,
},
["전투 돌입 대화"] = {
208104,
243034,
},
["시작 근처 대화"] = {
208105,
},
["끝 근처 대화"] = {
208107,
},
["이세라 죽음 대화"] = {
208108,
},
["대화 - 연합왕자"] = {
208110,
208111,
208112,
208113,
},
["밀리피센트의 격노"] = {
208114,
},
["짜증"] = {
208115,
241590,
241591,
241592,
248330,
},
["왕짜증"] = {
208117,
},
["상황이 더 나빠지고 있습니다!"] = {
208122,
},
["추적 오라 취소"] = {
208124,
228351,
232891,
241335,
},
["Shared Legion Invasion Complete/Abandon Spell"] = {
208129,
},
["감쇠 수정 소환"] = {
208136,
},
["Shared Legion Invasion Complete/Abandon Spell 2"] = {
208138,
},
["작은 모닥불"] = {
208143,
1275548,
},
["시작"] = {
208144,
209050,
211066,
271648,
271721,
271941,
272068,
292066,
336481,
336553,
342976,
358125,
368837,
368839,
370441,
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
1223872,
1230122,
1246458,
1248314,
1248315,
1248316,
1279986,
1301414,
1317905,
1327605,
1327635,
1327636,
1327637,
},
["시작 보내기"] = {
208145,
228476,
},
["영혼 여행 장면 전환"] = {
208150,
},
["추적 오라 취소 T1"] = {
208152,
},
["처치 점수: 어니스트 칼라일"] = {
208153,
},
["감쇠 수정 소환 취소"] = {
208155,
},
["영혼 여행 안개"] = {
208160,
},
["드라우그르 - 영원한 왕의 요대"] = {
224166,
},
["공동묘지로 순간이동"] = {
208162,
},
["폭풍주"] = {
208169,
208187,
218569,
218574,
233192,
},
["용기 풀어주기"] = {
208164,
},
["메마른 영혼"] = {
1253842,
1293781,
},
["결박 파괴"] = {
208171,
},
["불모의 땅 - 구조지 #1"] = {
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
["회색뿔 염소"] = {
208185,
},
["암흑의 존재"] = {
208186,
216264,
1215831,
1219590,
},
["견본 - 여관 귀환 기술"] = {
208188,
},
["고철 머스킷총"] = {
208193,
},
["고립된 분노"] = {
208194,
208201,
208203,
208211,
},
["묶인 염소"] = {
208198,
},
["냥이발"] = {
226014,
},
["히로 구하기 이벤트"] = {
208212,
208233,
208234,
208235,
208236,
},
["노르간논의 선견지명"] = {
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
["스카이섹의 보루"] = {
208218,
},
["아만툴의 지혜"] = {
208221,
214062,
},
["사브르 베기"] = {
208222,
208223,
224807,
257616,
294741,
324405,
324406,
1233918,
},
["돌파"] = {
208224,
208225,
261231,
261232,
273301,
277571,
301525,
301530,
301536,
301580,
301581,
323943,
1239396,
1239407,
1260699,
},
["머스킷총 포화"] = {
208226,
208227,
},
["대화: 비약 전달"] = {
208231,
},
["히로 소환: 소환"] = {
208238,
},
["히로 소환"] = {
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
["칸토르 말머리"] = {
208249,
},
["비전 마력 전도체"] = {
208274,
210466,
},
["악몽의 형체"] = {
208288,
208289,
},
["악몽의 가루"] = {
208290,
},
["복제된 부정한 복제생물"] = {
208293,
},
["복제된 부정한 복제생물 타기"] = {
208296,
208297,
},
["죽음 오라: 구조지 #1"] = {
208298,
},
["알드라치 전투검"] = {
208299,
208300,
208301,
208302,
208325,
},
["빙의된 멀록 대화"] = {
208309,
},
["불모의 땅 - 차원문 #1"] = {
208313,
208314,
},
["토라나아르의 저항"] = {
208323,
},
["반지 회수"] = {
208327,
},
["정신 지배됨"] = {
208330,
},
["맹독 첨가"] = {
208331,
208333,
},
["흡수 중..."] = {
208334,
208335,
234072,
234073,
},
["공허 파열"] = {
1281453,
},
["더럽혀진 찌꺼기"] = {
208355,
208362,
208363,
208386,
208387,
212124,
},
["얼라이언스 영웅"] = {
208359,
},
["과부하 중"] = {
208368,
},
["공허의 메아리"] = {
208369,
208413,
215669,
215875,
215879,
215918,
216295,
},
["3단계 도입부 대화"] = {
208377,
224967,
},
["무대 대화 종료"] = {
208379,
},
["철벽의 의지"] = {
208380,
323775,
324650,
324928,
},
["생명력 49% 이상일 때 발동"] = {
208381,
},
["암흑의 어둠강령"] = {
208392,
250243,
},
["리 리 스톰스타우트 소환"] = {
208397,
},
["발리라의 의지"] = {
208403,
},
["불안정한 암흑얼음"] = {
208406,
},
["실라라 소환"] = {
208419,
},
["원반 타기 효과"] = {
208423,
},
["악몽 장막"] = {
208424,
},
["3단계 마무리 대화"] = {
208425,
},
["땜질"] = {
208428,
210922,
395769,
452863,
462835,
464961,
464963,
1250967,
1251644,
1323439,
},
["대화: 마일라와 울란 01"] = {
208429,
},
["대화: 마일라와 울란 02"] = {
208430,
},
["타락: 광기의 내리막길"] = {
208431,
},
["그림자 사티로스의 걸음"] = {
208440,
224914,
},
["발샤라 - 티란데의 선택 장면 - JSB"] = {
208444,
},
["피발톱"] = {
208451,
208465,
},
["어둠의 우상"] = {
208462,
},
["괴사성 난타"] = {
208470,
},
["깊어지는 의혹"] = {
208478,
248709,
254335,
276677,
307006,
333669,
351415,
442045,
},
["의회 소환"] = {
208479,
},
["절망의 구덩이"] = {
208483,
269965,
},
["어둠강령 - 마무리"] = {
208487,
},
["호드 영웅"] = {
208489,
},
["4단계 도입부 대화"] = {
208490,
},
["힘을 담을 그릇 01"] = {
208492,
},
["힘을 담을 그릇 02"] = {
208493,
},
["힘을 담을 그릇 03"] = {
208494,
},
["크로서스 등장"] = {
208495,
},
["힘을 담을 그릇 - 대화 트리거"] = {
208497,
},
["지진 카메라 흔들기 3초"] = {
208509,
223751,
},
["결정화된 영혼"] = {
208510,
},
["군단 작별"] = {
208511,
},
["무대 4 크로서스 대화"] = {
208512,
},
["부서진 해변 완료"] = {
208513,
208516,
},
["Generic - Register with Target as Health Listener"] = {
208518,
},
["Generic - Unregister with Target as Health Listener"] = {
208519,
},
["레아 소환"] = {
208521,
},
["레아 오라 취소"] = {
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
["쇄도 수호자"] = {
208534,
},
["에메랄드 길"] = {
208538,
},
["헤멧 네싱워리 - 바지 없음"] = {
208543,
},
["방울 효과"] = {
208553,
},
["티란데 확인 1 (호드)"] = {
208555,
},
["티란데 확인 2 (호드)"] = {
208556,
},
["티란데 확인 3 (호드)"] = {
208557,
},
["티란데 확인 4 (호드)"] = {
208558,
},
["승강기 탈것 소환"] = {
208560,
},
["티란데 확인 5 (호드)"] = {
208563,
},
["티란데 확인 6.5 (호드)"] = {
208564,
},
["승강기 내리기"] = {
208565,
272524,
},
["부패의 정수"] = {
317358,
375259,
},
["악몽의 관문"] = {
208573,
208725,
},
["칸토르 말머리 1"] = {
208575,
},
["칸토르 말머리 2"] = {
208576,
},
["칸토르 말머리 3"] = {
208577,
},
["숙적"] = {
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
["승강기 카메라"] = {
208580,
},
["먹는 중..."] = {
208584,
208585,
},
["무두질한 돌껍질 모피"] = {
208596,
},
["일렁이는 시야"] = {
208597,
},
["뒤틀린 힘"] = {
352047,
352049,
363241,
},
["우르속의 보금자리: 우르속 대화 도달"] = {
208623,
},
["잠자는 숨결"] = {
208627,
},
["잠자는 연기"] = {
208629,
},
["순간이동 포기"] = {
208630,
},
["희귀 생성 첨부 선택기"] = {
208636,
},
["대체물 칼렉의 수정"] = {
208638,
},
["메아리"] = {
208639,
211022,
213445,
219173,
219175,
219177,
219179,
235694,
1245996,
},
["독수리 파수꾼"] = {
208643,
},
["_JKL - Absorb Proc Test"] = {
208644,
},
["독수리 추방"] = {
208649,
},
["비행 멀미"] = {
208651,
},
["광포한 야수: 매"] = {
208652,
208679,
208819,
240698,
},
["해설자 소환"] = {
208676,
215170,
},
["시험용 움켜잡기"] = {
208680,
},
["검투사의 메달 배우기"] = {
208682,
},
["검투사의 메달"] = {
208683,
},
["파열의 포효"] = {
208685,
},
["주문식 목록: 망토 마법부여"] = {
208686,
},
["던전 도입부 대화"] = {
208687,
240707,
},
["우두머리 03 처치 대화"] = {
208691,
},
["공포의 군주의 기만"] = {
208693,
228224,
},
["주문식: 지맥 충격기"] = {
208698,
},
["드리아드와 나무정령 소환"] = {
208700,
},
["배 내리기"] = {
208702,
208703,
258828,
259019,
},
["달빛 상태 세계 (3x)"] = {
208704,
},
["마일룬 파티원"] = {
208708,
},
["둠해머 보조 무기 외형 오라"] = {
208715,
},
["수호자 파티원"] = {
208716,
},
["둠해머 보조 무기 활성화"] = {
208717,
},
["주문식 목록: 반지 마법부여"] = {
208718,
},
["세계의 분리의 메아리"] = {
336217,
384087,
384088,
},
["분쇄의 난타"] = {
208724,
},
["덩굴 올가미"] = {
208727,
},
["둠해머 보조 무기 녹이기"] = {
208729,
},
["타락: 밀어닥치는 그림자"] = {
208748,
208860,
},
["플레이어 생명력 신호"] = {
208752,
208753,
},
["지옥사냥개 무리 소환"] = {
208757,
208758,
208761,
},
["싸움꾼"] = {
208762,
},
["위상 변화 갱신 및 소환 해제 (악마 창조자)"] = {
208768,
},
["지옥 보호"] = {
208775,
210762,
229336,
},
["엘크 수호자 오라"] = {
208781,
},
["콜티라의 새로운 의지"] = {
208783,
},
["우베니모르 - 추한 자"] = {
208800,
},
["마력 깃든 파티 가면"] = {
208791,
1219468,
},
["유물 파괴: 우르속의 발톱"] = {
208792,
},
["악몽 속으로 - 포기"] = {
208797,
208798,
208799,
},
["영혼 부식"] = {
323718,
323733,
337444,
470218,
1288829,
1288830,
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
1303258,
1303500,
1305036,
1314214,
},
["룬석"] = {
208811,
268500,
277867,
},
["급조한 고삐"] = {
208817,
208820,
},
["샬라니르에 있는 티란데와 대화 퀘스트 점수"] = {
208818,
},
["스트레텐의 광기"] = {
208822,
},
["간수"] = {
208831,
209593,
212275,
},
["Kill Credit: Crossroads Portal #2"] = {
208832,
},
["책 찾기 점수"] = {
208833,
},
["카드가 대화 점수"] = {
208834,
},
["주문식: 군단 무두질"] = {
208836,
},
["가이 플린의 황실 맥주"] = {
208840,
383700,
383701,
},
["연쇄 격돌"] = {
333939,
},
["읽기"] = {
208841,
240226,
352486,
464912,
},
["밤의 보주"] = {
208862,
},
["위상 적용"] = {
208864,
336454,
342365,
},
["신도레이의 원한"] = {
208871,
242690,
},
["화염의 의식"] = {
208873,
427974,
427984,
443727,
443734,
443775,
443824,
443825,
443901,
},
["마력 깃든 감각"] = {
208874,
},
["룬의 구속"] = {
208876,
},
["근본의 관찰"] = {
387035,
},
["지역 트리거 적용"] = {
208879,
},
["어둠사냥꾼의 회복"] = {
208888,
},
["Kill Credit: Crossroads Portal #3"] = {
208894,
},
["돈윈드의 마법부여"] = {
208896,
},
["알린블레이즈의 마법부여"] = {
208897,
},
["드리아나의 마법부여"] = {
208898,
},
["하프"] = {
208900,
},
["소생의 분노"] = {
208909,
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
["도전자의 의식"] = {
208934,
},
["밤샘"] = {
208936,
},
["화염 탄생"] = {
208938,
},
["점성술사 하늘상자 1 레벨"] = {
208952,
},
["점성술사 하늘상자 2 레벨"] = {
208955,
},
["캐릭터 업그레이드 2.0 [전체] - 시나리오 시작"] = {
208956,
},
["점성술사 하늘상자 3 레벨"] = {
208957,
},
["탄로의 불길"] = {
208958,
208959,
208960,
208961,
208962,
},
["탄로의 눈보라"] = {
208965,
208966,
208967,
208968,
208969,
},
["건네는 중"] = {
208973,
208974,
227067,
},
["잿불 강화"] = {
208978,
208979,
211111,
},
["샬라드라실의 뿌리"] = {
208980,
},
["샬라드라실의 양분"] = {
208981,
},
["발리라 소환"] = {
209003,
},
["대화 1: 메이루나"] = {
209004,
},
["주문식 목록: 고급 망토 마법부여"] = {
209009,
},
["Kill Credit: Crossroads Portal #4"] = {
209010,
},
["주문식 목록: 마법부여 애완동물"] = {
209012,
},
["주문식 목록: 고급 반지 마법부여"] = {
209015,
},
["진압의 일격"] = {
355637,
355638,
},
["공포의 결속"] = {
209032,
210449,
},
["라벤홀트의 인장"] = {
222357,
222717,
},
["대화 4: 솔렌드라"] = {
209042,
},
["대화 3: 미산드로스"] = {
209044,
},
["대화 2: 마르드라넬"] = {
209045,
},
["올빼미냥이 구역 (생성)"] = {
209048,
},
["Kill Credit: Crossroads Portal #5"] = {
209049,
},
["뒤틀린 관문"] = {
209056,
209065,
},
["아비아나의 영창"] = {
209057,
},
["불길한 전조"] = {
209058,
281718,
},
["불쾌한 깨어남"] = {
209059,
281719,
},
["발주운 소환"] = {
209060,
209830,
},
["PH - Marked Shot Always Hits Current Target"] = {
209061,
},
["하이잘의 바람"] = {
209062,
209430,
},
["아비아나 잡담"] = {
209064,
227139,
},
["어둠피 성채로 통하는 차원문"] = {
209066,
},
["악몽 장막 차단 허용"] = {
209079,
},
["물로 식히기"] = {
209080,
1247247,
1247251,
1247514,
},
["Kill Credit: Crossroads Portal #6"] = {
209081,
},
["에체야키 신호"] = {
209096,
},
["Kill Credit: Rescue Echeyakee"] = {
209100,
},
["Trigger Test"] = {
209108,
},
["악몽의 조각"] = {
209115,
},
["Kill Credit: Rescue Regthar Deathgate"] = {
209119,
},
["공포의 군주"] = {
209142,
209148,
364120,
364123,
},
["지옥문"] = {
209129,
211325,
211326,
},
["혜성 시험"] = {
209131,
},
["파상 공격 효과"] = {
209132,
},
["파상 공격 소환 (중앙)"] = {
209133,
},
["장식 - 지맥 A"] = {
209137,
},
["물튀기기"] = {
209138,
},
["혜성"] = {
209141,
},
["의식 상실의 일격"] = {
209149,
},
["일리다리 격전지: 악마 수호물까지 제이스 광선"] = {
209151,
},
["파상 공격 소환 (왼쪽)"] = {
209155,
},
["파상 공격 소환 (오른쪽)"] = {
209156,
},
["장면: 스몰데론 왕좌 입장"] = {
209159,
},
["느린 시간"] = {
209165,
240479,
306431,
361427,
},
["빠른 시간"] = {
209166,
306427,
361429,
},
["감시자의 보복"] = {
209173,
211984,
},
["파티 의상 버텍스"] = {
209175,
},
["Kill Credit: Crossroads Portal #7"] = {
209176,
},
["물보라 기둥"] = {
209184,
},
["Kill Credit: Rescue Tinkerer Sniggles"] = {
209185,
},
["저주받은 상처"] = {
209190,
},
["기치 일일 재사용 대기시간 추적 퀘스트"] = {
209197,
},
["파티 의상 나방"] = {
209213,
},
["파티 의상 얼룩말"] = {
209214,
},
["열병 치료"] = {
209215,
211353,
221988,
},
["진실의 수호"] = {
209216,
},
["심판의 눈"] = {
209217,
},
["신성화의 불길"] = {
209218,
379022,
},
["물러서지 않는 방어"] = {
209220,
270531,
270532,
},
["PH Dodging An Attack Generates Energy"] = {
209221,
209222,
},
["어둠의 종식"] = {
209223,
},
["진실의 결의"] = {
209224,
278076,
},
["정의의 성전사"] = {
209226,
213570,
213571,
213572,
213573,
213574,
239293,
239294,
},
["전투 트리거 종료"] = {
209227,
},
["브린다오르의 족쇄"] = {
209232,
},
["어둠을 벗어나다"] = {
209240,
},
["선견의 광선"] = {
423746,
423771,
},
["Kill Credit: Defend Gold Road Tower"] = {
209243,
},
["Kill Credit: Rescue Erk"] = {
209253,
},
["뿔잔 덮개"] = {
391370,
},
["최후의 수단"] = {
209258,
},
["억제되지 않은 지옥"] = {
209261,
},
["촉진된 인장"] = {
209281,
},
["정의의 희생"] = {
209285,
384820,
},
["던전 일꾼 도입부 밧줄"] = {
209286,
},
["선견자 노분도"] = {
209289,
},
["시간 메아리"] = {
209292,
281328,
},
["파티 의상 불사조"] = {
209303,
},
["얼음층"] = {
209304,
},
["대화 종료"] = {
209310,
218929,
260408,
262160,
263478,
},
["파상 공격 이벤트 도입부 대화"] = {
209312,
},
["던전 일꾼 밧줄 끊기"] = {
209313,
209314,
},
["공허의 잠식"] = {
243212,
250790,
1227351,
},
["고통스러운 진실"] = {
209332,
209341,
},
["Boost 2.0 [Paladin|Ret] - Advanced Combat B - Watcher"] = {
209335,
},
["Boost 2.0 [Paladin|Ret] - Advanced Combat A - Watcher"] = {
209337,
},
["지옥 보주 정신 집중"] = {
209346,
},
["일꾼 도입부 대화"] = {
209347,
},
["Kill Credit: Defend Ratchet"] = {
209348,
},
["극심한 공포"] = {
209349,
},
["Boost 2.0 [Paladin+Priest] - Watch for Shield"] = {
209352,
},
["Boost 2.0 [Paladin+Priest] - On Shield"] = {
209353,
},
["질풍 기본 큰 파란색 오라"] = {
209355,
226903,
},
["도입부 트리거"] = {
209363,
},
["장식 생성"] = {
209367,
214746,
217166,
217191,
217250,
240130,
241351,
241353,
242755,
346697,
},
["휘청거리는 일격"] = {
209370,
356234,
},
["Kill Credit: Rescue Wenikee Boltbucket"] = {
209373,
},
["우두머리 01 도입부 대화"] = {
209374,
},
["우직한 참을성"] = {
209376,
},
["생명력 99%에 발동"] = {
209379,
209380,
},
["암흑 유령 시각효과"] = {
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
["스며나오는 타락"] = {
458017,
},
["연맹의 보루"] = {
209389,
},
["우두머리 01 도입부 울라로그 시전"] = {
209390,
},
["Kill Credit: Crossroads Portal #8"] = {
209391,
},
["구속의 인장"] = {
209393,
319743,
327409,
},
["우두머리 01 도입부 등장"] = {
209394,
},
["요우론 신호 - 영역 확장"] = {
209401,
},
["Kill Credit: Defend Oil Rig"] = {
209403,
},
["이벤트 트리거 검사기"] = {
209408,
},
["Kill Credit - Arch-Desecrator Malithar"] = {
209411,
},
["PH - Ferocious Bite Refreshes Rake/Thrash Duration Below 25%"] = {
209414,
},
["별발톱 소환 검사기"] = {
209415,
},
["메이루나 신호 검사기"] = {
209416,
},
["쉬반 정신 집중"] = {
209419,
},
["그린스킨의 물에 젖은 소매"] = {
209423,
},
["쉬반 정신 집중 투사체"] = {
209421,
},
["은송곳니 소환"] = {
209422,
},
["허수아비 신호 솔렌드라와 미산드로스"] = {
209424,
},
["막자 사발 제작"] = {
209425,
},
["유령선 출항"] = {
209428,
},
["꿰뚫는 소용돌이"] = {
209436,
},
["폭죽 발사대 애니메이션 전환기"] = {
209437,
},
["꿰뚫는 방울"] = {
209439,
209440,
209446,
},
["텍스트 재사용 대기시간"] = {
209442,
},
["악몽 주입"] = {
209443,
209444,
},
["지옥 불꽃 정신 집중"] = {
209448,
},
["머리카락 도둑"] = {
209449,
260065,
},
["캘타스의 궁극의 힘"] = {
209455,
},
["dummy string ID"] = {
209458,
},
["일꾼 밧줄 투하 후회"] = {
209461,
},
["일당백 회전베기"] = {
209462,
},
["촉수 생성"] = {
209464,
312939,
},
["Dummy AoE"] = {
209465,
245606,
258472,
273517,
306007,
306072,
},
["불안정한 혈기"] = {
209466,
},
["불안정한 눈"] = {
209491,
},
["티르의 집행자"] = {
209474,
378285,
},
["수중 휴게실"] = {
209479,
},
["소라딘의 힘"] = {
209480,
},
["발라리아르 작살"] = {
209482,
209488,
},
["전술적 전진"] = {
209483,
209484,
327832,
328334,
330961,
346528,
},
["짓밟힘"] = {
209487,
},
["강화된 굴단의 눈"] = {
211107,
},
["약점 노리기"] = {
209494,
383162,
},
["벌레 시체 먹기"] = {
209513,
},
["나바로그 통로 막기"] = {
209517,
},
["고대의 운무 기술"] = {
209520,
233502,
},
["[DNT] Cup Throw Missile"] = {
209521,
},
["[DNT] Cup Throw Summon"] = {
209522,
},
["신호 보내는 중..."] = {
209523,
209524,
258830,
258831,
},
["종신형"] = {
209526,
},
["무질서"] = {
209527,
296902,
296904,
296905,
314345,
457456,
},
["티탄의 빛"] = {
209528,
209539,
378405,
},
["지옥 마력에 물든 피 소환"] = {
209529,
},
["보초병 호출 대화"] = {
209531,
},
["시장 도입부 대화"] = {
209536,
},
["신호 나룻배"] = {
209537,
},
["자카이즈의 손길"] = {
209541,
},
["Boost 2.0 [Hunter|Beast] - Advanced Combat A - Watcher"] = {
209542,
},
["Boost 2.0 [Hunter|Beast] - Advanced Combat B - Watcher"] = {
209543,
},
["첫 번째 왕의 의지"] = {
209548,
209553,
},
["우두머리 죽음 대화"] = {
209552,
},
["전투 집중"] = {
209554,
},
["보로스 발동"] = {
209555,
},
["대화: 그라이언 스타우트맨틀"] = {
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
["방어의 기술"] = {
209559,
},
["축복 내리기"] = {
209883,
},
["악마강철 등자"] = {
233043,
},
["자카이즈의 타락한 피"] = {
209566,
209567,
},
["타후 돌 생성"] = {
209570,
},
["공허의 회전베기"] = {
209573,
1280928,
},
["플레이어 실패에 대한 감정표현"] = {
209575,
227053,
},
["사용 - 정확한 무덤"] = {
209576,
},
["스트롬카르의 손길"] = {
209579,
209732,
},
["디버그 속도 증폭"] = {
209581,
},
["벌레 접근 대화"] = {
209582,
},
["선의 집중 차"] = {
209584,
468430,
},
["Kill Credit: \"Estate Jewelry: Fascinating Fascinators\""] = {
209585,
},
["지옥 군주"] = {
209600,
209601,
212292,
},
["칼날 쇄도"] = {
209602,
209613,
209667,
211335,
211337,
},
["바람의 환영"] = {
209614,
},
["망가진 갑옷"] = {
209619,
},
["악몽 광증"] = {
209622,
},
["우두머리 03 비술사 시전"] = {
209625,
},
["아카리 드러내기"] = {
209626,
},
["몬스터 지역 트리거 소환"] = {
209627,
209631,
210404,
210405,
},
["꿰뚫는 강풍"] = {
209628,
209630,
209671,
209675,
210534,
},
["우두머리 03 도입부 대화"] = {
209629,
},
["달라란으로 이동"] = {
209633,
209634,
},
["심문관"] = {
209637,
212293,
},
["대화 - 무덤 부패 - 미리 시전"] = {
209638,
},
["대화 - 공격성 덩굴"] = {
209639,
},
["대화 - 공격성 덩굴 - 미리 시전"] = {
209640,
},
["우두머리 03 도입부 등장"] = {
209641,
},
["상급 보호의 축복"] = {
210054,
210059,
},
["우두머리 03 도입부 먹기 비술사"] = {
209642,
},
["오리크 소환 1"] = {
209652,
},
["오리크 소환 2"] = {
209653,
},
["오리크 소환 3"] = {
209654,
},
["타후 소환 1"] = {
209655,
},
["타후 소환 2"] = {
209656,
},
["타후 소환 3"] = {
209657,
},
["에이트릴 대량 제분"] = {
209658,
},
["꿈잎사귀 대량 제분"] = {
209659,
},
["여우꽃 대량 제분"] = {
209660,
},
["피아른스카글 대량 제분"] = {
209661,
},
["별빛 장미 대량 제분"] = {
209662,
},
["고르볼드 소환 1"] = {
209663,
},
["지옥나물 대량 제분"] = {
209664,
},
["고르볼드 소환 2"] = {
209665,
},
["고르볼드 소환 3"] = {
209666,
},
["해일의 홀 샤라스달"] = {
209668,
},
["거름망 수리 - 비약과 천 획득"] = {
209669,
},
["현재 대상 신호"] = {
209670,
221755,
243891,
},
["처치 점수: \"브로치에 쌓은 명성\""] = {
209673,
},
["날카로운 소용돌이"] = {
209676,
209678,
209741,
209742,
214985,
},
["재빠른 걸음"] = {
209679,
209681,
},
["대화 - 브리쿨 유령 의식"] = {
209680,
},
["나바로그 도약 내려가기 구덩이"] = {
209682,
},
["샤라스달 - 해일의 홀"] = {
209685,
},
["Kill Credit: Galius Miremoore"] = {
209686,
},
["기본"] = {
209688,
},
["발톱의 드루이드"] = {
209690,
215200,
215202,
215203,
439460,
},
["화려한 외골격"] = {
209691,
},
["광란!"] = {
209694,
209697,
210972,
263571,
1251429,
},
["강압적 고백"] = {
209695,
},
["우두머리 04 도입부 대화"] = {
209698,
},
["우두머리 04 처치 대화"] = {
209702,
},
["브리쿨 유령 장면"] = {
209705,
},
["악몽 다람쥐 소환"] = {
209724,
},
["완료 장면 - 브리쿨 유령 장면"] = {
209726,
},
["숲의 수호자"] = {
209730,
209731,
218722,
218723,
218724,
},
["Summon Creep Area Trigger"] = {
209734,
209735,
211806,
216126,
216127,
219165,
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
["보로스 소환"] = {
209737,
209845,
217789,
},
["아카리 강화 효과"] = {
209739,
},
["달빛야수 오라"] = {
209740,
},
["귀환 차원문 대화"] = {
209743,
},
["난파"] = {
209755,
209757,
209764,
209768,
},
["지옥 고서"] = {
209756,
211082,
},
["정화 중..."] = {
209765,
209767,
234079,
234080,
},
["피아귀의 이빨"] = {
209782,
426591,
426593,
1309274,
},
["T.N.T."] = {
209793,
},
["NPC 처치 신호"] = {
209796,
},
["포식자의 송곳니"] = {
209809,
209810,
209817,
209818,
209819,
},
["비전 보호막 상태 (분홍색)"] = {
209811,
},
["아주어고스 신호"] = {
209821,
},
["새끼거미 뭉개기"] = {
209828,
},
["새끼거미 밟기"] = {
246449,
311575,
},
["비전 거미줄 광선 (우두머리)"] = {
209833,
},
["비전 거미줄 광선 (졸개)"] = {
209834,
},
["아카리의 영혼"] = {
209835,
209836,
209837,
212204,
},
["보로스 도착"] = {
209844,
},
["고드름 세례"] = {
209846,
210996,
},
["일반 신호"] = {
209849,
},
["보로스 취소"] = {
209850,
},
["괴저 상처"] = {
209858,
356520,
357610,
},
["중력의 힘"] = {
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
["광산 수레 수정"] = {
209876,
},
["Doug Test - Teleport"] = {
209877,
},
["사용자 지정 AI - 플레이어 오라"] = {
209878,
},
["몬스터 소환 지역 트리거"] = {
209880,
209916,
209917,
210178,
210179,
232868,
234690,
234691,
},
["카드가 머리카락 생성"] = {
209886,
},
["요리 접시 전달 남성"] = {
209887,
},
["입구 질주"] = {
209888,
},
["점막 소환 지역 트리거"] = {
209889,
},
["퀘스트 포기 - 방어 성기사"] = {
209890,
209891,
},
["활성화된 용기 소환"] = {
209894,
},
["용기 소환 강제 시전"] = {
209896,
},
["하수인 가면"] = {
209898,
},
["요리 접시 전달 여성"] = {
209901,
216450,
},
["광신자의 희생"] = {
209902,
209906,
},
["슈레기 시선 고정"] = {
209903,
},
["철퇴 일격"] = {
209904,
},
["악몽 소환 해제"] = {
209909,
},
["용암 분쇄자"] = {
209920,
209926,
209930,
216368,
},
["악몽 집중"] = {
209925,
225565,
},
["구체"] = {
209927,
},
["잠식하는 악몽"] = {
209928,
210280,
},
["물의 구체"] = {
470372,
1293208,
},
["악몽의 손아귀"] = {
209941,
212240,
},
["물의 구체 범위 밖으로 아군 이동"] = {
209942,
},
["시나리오 - 오리크 소환 1"] = {
209943,
},
["레스핀 소환"] = {
209944,
},
["시나리오 - 오리크 소환 2"] = {
209945,
},
["시나리오 - 오리크 소환 3"] = {
209946,
},
["라나의 저항"] = {
209949,
},
["시나리오 - 케이토 소환 1"] = {
209952,
},
["시나리오 - 케이토 소환 2"] = {
209953,
},
["시나리오 - 케이토 소환 3"] = {
209954,
},
["아첨꾼 레스핀 소환 1"] = {
209955,
},
["아첨꾼 레스핀 소환 2"] = {
209956,
},
["날쌘 동물 변신: 순록"] = {
209959,
},
["실렌드라 풀어주기"] = {
209962,
},
["수정벽 충돌"] = {
209963,
209964,
},
["피 생성"] = {
209965,
209966,
},
["소멸 폭발"] = {
273675,
},
["포도주 잔 잡기"] = {
209976,
},
["말로른의 제단 조사"] = {
209977,
},
["브롤 베어맨틀 소환"] = {
209978,
210183,
212687,
},
["준비된 마나 조각"] = {
209988,
},
["신의 권능: 속죄"] = {
209990,
},
["승강기 내리기 (장면 취소)"] = {
209992,
},
["마무리 일격 막대 취소"] = {
209996,
},
["의자에 앉기"] = {
210001,
210518,
271243,
279054,
},
["날카로운 쐐기"] = {
210003,
},
["General Trigger 46 to Hunter NPCs"] = {
210006,
},
["강화 지맥 비약"] = {
210007,
},
["General Trigger 98 to Boss"] = {
210009,
},
["보로스 유지"] = {
210010,
},
["보로스 활성화"] = {
210011,
},
["하늘에서 온 구원"] = {
210016,
},
["잠든 악몽"] = {
210034,
},
["시나리오 - 오리크 소환 1a"] = {
210036,
},
["시나리오 - 케이토 소환 1a"] = {
210043,
},
["아즈샤라의 힘 - 포기 순간이동"] = {
210044,
},
["아즈샤라의 힘 - 포기"] = {
210045,
},
["Boost 2.0 [Warlock|Aff] - Advanced Combat A - Watcher"] = {
210051,
},
["Boost 2.0 [Warlock|Aff] - Advanced Combat B - Watcher"] = {
210052,
},
["자신을 잠든 악몽 단계로 설정"] = {
210058,
},
["NPC 던전 구멍으로 도약 내려서기 도입부"] = {
210061,
},
["휘장 교체"] = {
210062,
},
["플레이어 제거"] = {
210063,
212420,
},
["그림자의 전당 입장"] = {
210064,
212422,
},
["마나 망령 정신집중 시각 효과"] = {
210069,
},
["비행 순간이동 건너뛰기"] = {
210076,
},
["이손드레의 봉인 제거"] = {
210078,
},
["조라크 소환됨"] = {
210082,
},
["할머니의 조명탄"] = {
210084,
},
["파멸의 사령관 벨라이아쉬 죽음 01"] = {
210087,
},
["힘 차지하기 02"] = {
210091,
210107,
},
["일리다리 신호"] = {
210096,
},
["제이스 다크위버 점수"] = {
210098,
},
["아군에게 일반 트리거 10"] = {
210100,
},
["지옥 군주 카자 죽음 01"] = {
210101,
},
["물품"] = {
210106,
211129,
},
["아군에게 일반 트리거 16"] = {
210111,
},
["모으기"] = {
210113,
},
["황제의 선물 - 포기"] = {
210114,
},
["황제의 선물 - 순간이동 포기"] = {
210115,
},
["이세랄린 씨앗 대량 제분"] = {
210116,
},
["암흑 유령 시각효과 V2"] = {
210118,
},
["허수아비 냉기 돌풍"] = {
210120,
},
["단서 2 조사"] = {
210123,
},
["허수아비 얼음 화살"] = {
210127,
},
["빛나는 등불"] = {
210129,
211095,
},
["진실의 수호자"] = {
210133,
238097,
240059,
1268904,
},
["바람의 손길"] = {
210140,
},
["자비우스 눈물 참기"] = {
210142,
},
["발자국: 투명화"] = {
210149,
},
["독성 구역질"] = {
210159,
210164,
217828,
224719,
},
["죽음의 휩쓸기"] = {
210152,
210153,
210155,
334107,
393054,
393055,
},
["암흑 시선"] = {
210156,
210157,
253993,
253994,
},
["발자국: 오라 보기"] = {
210163,
},
["루나스트르 음료 제조"] = {
210169,
},
["Kill Credit: Choose a Sixth"] = {
210174,
210175,
},
["그림자의 전당 나가기"] = {
210176,
212425,
},
["가시 방패"] = {
210177,
213512,
277505,
},
["의회 재건"] = {
210181,
},
["푸른 불기둥 강화"] = {
210182,
},
["라나 그레이트후프 소환"] = {
210185,
210186,
},
["선택 포기"] = {
210188,
},
["군단 날개"] = {
210189,
},
["공허의 형상 4"] = {
210196,
},
["공허의 형상 3"] = {
210197,
},
["공허의 형상 2"] = {
210198,
},
["공허의 형상 1"] = {
210199,
},
["광기 1 레벨"] = {
210203,
},
["광기 2 레벨"] = {
210204,
},
["망치질"] = {
210205,
210206,
329839,
329844,
329853,
1275843,
1309608,
},
["감염된 정신 - 면역 오라"] = {
210207,
},
["어둠감시자 소환"] = {
210208,
210209,
210210,
210211,
},
["박살내는 중"] = {
210213,
210214,
289302,
289316,
},
["Cosmetic - Tahu Spirit Channeling"] = {
210218,
},
["대화: 릿신의 연설"] = {
210221,
},
["막는 중"] = {
210222,
215980,
},
["환호"] = {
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
["아군에게 일반 트리거 15"] = {
210225,
},
["악몽 방출"] = {
210234,
210236,
},
["독 맺힌 송곳니"] = {
210229,
1280935,
},
["고통의 거미줄"] = {
210242,
210245,
210254,
215303,
218656,
},
["자신 신호"] = {
210243,
},
["대화: 골라브의 연설"] = {
210244,
},
["카야 껴안는 중"] = {
210246,
},
["모든 추종자 소환 해제"] = {
210247,
},
["봉화 비활성화"] = {
210253,
},
["비활성화됨"] = {
210257,
350270,
},
["아군에게 일반 트리거 20"] = {
210259,
},
["비전 성장"] = {
210260,
},
["경보 소리"] = {
210261,
441287,
441288,
444298,
},
["악몽 죽음"] = {
210262,
},
["우두머리 드러내기 장면: 방어 성기사"] = {
210269,
},
["물에 젖은 두루마리"] = {
210270,
211087,
},
["취소/완료 장면: 방어 성기사 우두머리 드러내기"] = {
210271,
},
["고대의 안전장치"] = {
210272,
226021,
227115,
227116,
302664,
},
["사지 마비 가루"] = {
210381,
},
["악몽의 하늘"] = {
210278,
},
["거미 시작"] = {
210284,
},
["악몽 공포 소환"] = {
210289,
},
["악몽 가시나무"] = {
210311,
210312,
210316,
210331,
},
["새 변신"] = {
210293,
226039,
228513,
283537,
},
["신의 은총"] = {
210294,
210303,
460422,
1270916,
},
["광기 순환"] = {
210297,
},
["캐릭터 업그레이드 2.0 [사냥꾼|야수] - BW 재사용 대기시간 설정"] = {
210298,
},
["공허의 형상 기본"] = {
210299,
},
["부서지지 않은 고리 - 순간이동 포기"] = {
210300,
},
["부서지지 않은 고리 - 포기"] = {
210301,
},
["가시나무 군락"] = {
210302,
},
["부상자 운반"] = {
210304,
355176,
375817,
},
["거대한 냉기 집중"] = {
210306,
},
["어둠날개 변신"] = {
210308,
},
["변신 해제"] = {
210309,
1269186,
},
["황금 유령 시각효과 V2"] = {
210310,
},
["황혼의 무아경"] = {
210313,
},
["최상의 복수"] = {
210318,
},
["파도 거수 처치"] = {
210325,
},
["그물 거미"] = {
210327,
210644,
224833,
},
["훼손"] = {
210329,
210330,
},
["문양: 야성 카멜레온"] = {
210333,
},
["시간 팽창"] = {
233296,
233297,
233298,
361029,
393828,
},
["공포의 가시"] = {
210340,
210601,
},
["제조법: 문양: 타오르는 불꽃"] = {
210344,
},
["가열로 불길"] = {
325694,
325702,
325719,
},
["마나 고양이 소환"] = {
210348,
},
["추종자: 젠타브라"] = {
210349,
},
["추종자: 나랄렉스"] = {
210350,
},
["추종자: 브롤 베어맨틀"] = {
210351,
},
["추종자: 실렌드라 글레이드송"] = {
210352,
},
["파티 참여 - 제이스"] = {
210353,
212211,
},
["추종자: 빛나래"] = {
210354,
},
["추종자: 마일룬"] = {
210355,
},
["추종자: 하뮬 룬토템"] = {
210356,
},
["추종자: 레물로스"] = {
210357,
},
["달라란으로 귀환"] = {
210358,
210359,
210360,
211980,
213022,
},
["아군에게 일반 트리거 99"] = {
210364,
211697,
},
["투명?"] = {
210365,
},
["새 변신 시전 초기"] = {
210366,
},
["새끼거미 잡기"] = {
210367,
},
["여명 전의 암흑"] = {
210378,
210391,
},
["맹공의 빛"] = {
210379,
},
["스미는 고통"] = {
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
["나를 따르라, 앙증맞고 귀여운 생물이여"] = {
210389,
},
["메마른 포로 소환"] = {
210392,
},
["요정용 소환"] = {
210393,
219201,
},
["맹독 영약"] = {
210397,
},
["화살 제거 중"] = {
210402,
},
["제릭시아 변신"] = {
210403,
},
["빛의 귀환 - 순간이동 포기"] = {
210419,
},
["아나리스 여성 행위자 소환"] = {
210420,
},
["빛의 귀환 - 포기"] = {
210424,
},
["순간이동: 황혼의 왕좌"] = {
210431,
},
["아나리스 남성 행위자 소환"] = {
210432,
},
["순간이동: 황혼의 심연"] = {
210434,
},
["경계하는 어둠감시자 소환"] = {
210435,
},
["맹렬한 어둠감시자 소환"] = {
210436,
},
["굴단을 막아라!: 크러셔 죽음 01"] = {
210439,
},
["멀른 어스퓨리"] = {
210443,
},
["2단계 종료"] = {
210457,
1306904,
},
["굴단을 막아라!: 힘 빼앗기 02"] = {
210461,
},
["제이스 돕기"] = {
210468,
},
["수정 활성화"] = {
210469,
233555,
240614,
},
["heal10"] = {
210470,
},
["목표 2 완료"] = {
210474,
},
["3단계 시작"] = {
210475,
},
["탈출의 대가"] = {
210476,
},
["파티 참여 - 보야"] = {
210481,
212214,
},
["불에 벼려진: 이몰란스 죽음 01"] = {
210483,
},
["불에 벼려진: 힘 빼앗기 02"] = {
210486,
},
["자유를 가로막는 자: 바스틸락스 죽음 01"] = {
210493,
},
["Between Us and Freedom: Bastillax Dies 02"] = {
210496,
},
["자유를 가로막는 자: 힘 빼앗기 02"] = {
210500,
},
["악마의 힘"] = {
210508,
},
["명사수 임시 화살통 지속효과"] = {
210509,
},
["목표 3 우두머리 처치 대화"] = {
210511,
},
["3단계 - 우두머리 패배"] = {
210512,
},
["달빛 수호자 포로 소환"] = {
210513,
},
["지옥 오브젝트 활성화"] = {
210514,
},
["아나리스 퀘스트 남성 우두머리 소환"] = {
210521,
},
["아나리스 퀘스트 여성 우두머리 소환"] = {
210522,
},
["중독!"] = {
210524,
},
["잔 들어 올리기 가능"] = {
210531,
},
["어둠감시자 집결"] = {
210543,
210554,
},
["아나리스 남성 신호"] = {
210545,
},
["칼날 날개"] = {
212842,
222140,
222142,
222143,
228743,
317908,
319275,
},
["조건 오라"] = {
210548,
212732,
304219,
305537,
309551,
309559,
315471,
315994,
315998,
317637,
317638,
341899,
},
["야생의 의식"] = {
210552,
},
["본능 강화"] = {
210557,
},
["Create Shipment - Troop - Warlock - Acolyte - Black Harvest Initiate"] = {
210560,
},
["병력 생산 - 흑마법사 A - 암흑의 수확 수행사제"] = {
210562,
},
["Create Shipment - Troop - Warlock - Imp - Imp"] = {
210565,
},
["병력 생산 - 임프 - 임프"] = {
210566,
},
["Build Troop - Felguard Demons"] = {
210567,
},
["Create Shipment - Troop - Warlock - Felguard Demons"] = {
210568,
},
["날 선 송곳니"] = {
210570,
},
["야만의 힘"] = {
210571,
},
["아샤메인의 힘"] = {
210579,
210583,
},
["아나리스 여성 신호"] = {
210587,
},
["피부 찢기"] = {
210593,
},
["아나리스 수호자 오라"] = {
210596,
},
["봄맞이 대청소"] = {
210598,
},
["절 클릭하세요"] = {
210599,
},
["보호됨"] = {
210600,
},
["안마당 쓸기"] = {
210605,
},
["마나 허기"] = {
210615,
},
["파괴적인 악몽"] = {
210617,
},
["에메랄드 관문"] = {
210625,
},
["아에시나의 축복"] = {
210633,
},
["망치 휘두르기"] = {
210635,
},
["견고한 뿌리"] = {
210638,
},
["말로른 대사"] = {
210647,
},
["폭풍술"] = {
210648,
},
["아샤메인의 보호"] = {
210650,
210655,
213557,
214274,
},
["어둠의 난타"] = {
210676,
210686,
},
["무작위 대상에게 시선 고정"] = {
210685,
210744,
210746,
},
["자색 공생충"] = {
210692,
},
["노란 무리거미"] = {
210693,
},
["아샤메인의 이빨"] = {
210702,
},
["그림자 조이기"] = {
210703,
},
["샤이 신호"] = {
210708,
},
["성스러운 추방"] = {
210715,
210718,
},
["힘의 방벽"] = {
210716,
227173,
1213815,
},
["아샤메인의 광기"] = {
210722,
210723,
217363,
217364,
},
["구속 해제의 의식"] = {
210724,
210763,
210768,
},
["비전의 여파"] = {
210725,
343215,
},
["알루네스의 징표"] = {
210726,
},
["감속 확산"] = {
210730,
210732,
},
["투우레"] = {
210734,
},
["2단계 - 크리스탈 파괴됨"] = {
210735,
},
["Boost 2.0 [Shaman|Ele] - Advanced Combat A - Watcher"] = {
210736,
},
["Boost 2.0 [Shaman|Ele] - Advanced Combat B - Watcher"] = {
210737,
},
["도입부"] = {
210739,
239847,
1226841,
1281808,
1281978,
},
["에필로그"] = {
210742,
},
["여우의 상"] = {
210751,
1219162,
1223907,
},
["용매의 상"] = {
210752,
},
["원숭이의 상"] = {
210753,
435533,
},
["독사의 상"] = {
210754,
},
["강철매의 상"] = {
210759,
},
["룬의 일격"] = {
210764,
274773,
316239,
},
["신성 성기사 획득 시나리오 준비"] = {
210769,
},
["파도의 의식"] = {
210773,
210876,
},
["퀘스트 포기 - 신성 성기사"] = {
210779,
210784,
},
["어두운 악몽"] = {
210786,
},
["뒤틀리는 그림자"] = {
316632,
316642,
316644,
316645,
316647,
316648,
},
["천둥오름"] = {
210804,
},
["물 오라"] = {
210809,
},
["제조법: 이세랄린 씨앗 대량 제분"] = {
210810,
},
["제조법: 에이트릴 대량 제분"] = {
210811,
},
["제조법: 꿈잎사귀 대량 제분"] = {
210812,
},
["제조법: 여우꽃 대량 제분"] = {
210813,
},
["제조법: 피아른스카글 대량 제분"] = {
210814,
},
["제조법: 별빛 장미 대량 제분"] = {
210815,
},
["제조법: 지옥나물 대량 제분"] = {
210816,
},
["사다리 소환"] = {
210821,
},
["파도의 의식 지진"] = {
210823,
},
["마지막 우두머리 처치 대화"] = {
210828,
},
["군단 낚시"] = {
210829,
271672,
271673,
},
["마지막 우두머리 대화 완료"] = {
210834,
214499,
},
["재활성화 중"] = {
210836,
210841,
237220,
},
["안에 있음"] = {
210837,
},
["일반 개인 모험 확인 대화"] = {
210839,
},
["라일레스 신호 03"] = {
210843,
},
["뼈 맞추기"] = {
210849,
211926,
221991,
},
["Create Shipment - Troop - Mage - Apprentice"] = {
210851,
},
["아케루스 외투"] = {
210862,
},
["정령의 맹공"] = {
210853,
},
["뱀의 수호물 집중"] = {
210855,
247571,
},
["지옥의 상처"] = {
210860,
246989,
},
["글 읽기"] = {
210871,
210872,
},
["Build Troop - Mage Water Elementals"] = {
210878,
},
["Build Troop - Mage Apprentice"] = {
210881,
},
["병력 생산 - 마법사 C"] = {
210882,
},
["병력 생산 - 죽음의 기사 - 구울"] = {
210883,
},
["Build Troop - Death Knight - Ebon Knights"] = {
210884,
},
["병력 생산 - 죽음의 기사 C"] = {
210885,
},
["Build Troop - Demon Hunter - Ashtongue Warriors"] = {
210886,
},
["Build Troop - Demon Hunter Illidari Adept"] = {
210887,
},
["병력 생산 - 악마사냥꾼 C"] = {
210888,
},
["병력 생산 - 드루이드 드리아드"] = {
210889,
},
["Build Troop - Druid of the Claw"] = {
210890,
},
["제일의 뿔피리"] = {
210983,
},
["Build Troop - Druid Keepers of the Grove"] = {
210892,
},
["병력 생산 - 사냥꾼 궁수"] = {
210893,
},
["Build Troop - Hunter Trackers"] = {
210894,
},
["병력 생산 - 사냥꾼 C"] = {
210895,
},
["Build Troop - Paladin Silver Hand Squires"] = {
210898,
},
["Build Troop - Paladin - Silver Hand Knights"] = {
210899,
},
["병력 생산 - 성기사 C"] = {
210900,
},
["Build Troop - Priest - Acolytes"] = {
210901,
},
["Build Troop - Priest - Zealots"] = {
210902,
},
["병력 생산 - 사제 C"] = {
210903,
},
["Build Troop - Rogue - Thieves"] = {
210904,
},
["Build Troop - Rogue - Pirates"] = {
210905,
},
["병력 생산 - 도적 C"] = {
210906,
},
["병력 생산 - 주술사 A - 대지술사"] = {
210907,
},
["주둔지 건설 및 개인 모험 꾸러미 확인"] = {
210908,
},
["병력 생산 - 주술사 - 하급 정령"] = {
210909,
},
["Build Troop - Shaman C - Ascendants"] = {
210910,
},
["Build Troop - Warrior - Valajar Aspirant"] = {
210911,
},
["Build Troop - Warrior - Shieldmaidens"] = {
210912,
},
["병력 생산 - 전사 C"] = {
210914,
},
["Create Shipment - Troop - Mage - Water Elementals"] = {
210915,
},
["연결된 뿌리"] = {
210946,
},
["치료"] = {
210925,
210926,
242870,
381536,
},
["잠행 공격"] = {
210929,
212428,
},
["양조장이의 행운"] = {
210930,
},
["어둠의 심장"] = {
210932,
212352,
212458,
},
["오딘의 분노"] = {
210935,
211393,
354128,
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
["Create Shipment - Troop - Druid - A"] = {
210945,
},
["묘목 시각효과"] = {
210947,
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
["암흑의 속삭임 - 포기 - 순간이동"] = {
210981,
},
["암흑의 속삭임 - 포기"] = {
210982,
},
["정화 시작"] = {
210988,
},
["천둥불꽃 보호막"] = {
210993,
},
["장로 신호 2"] = {
210997,
},
["장로 신호 3"] = {
210998,
},
["심장 박동 상호작용 갱신"] = {
211024,
},
["어둠의 영혼"] = {
211026,
243329,
243330,
243331,
},
["장로 역순 시전 신호 2"] = {
211030,
},
["장로 역순 시전 신호 3"] = {
211031,
},
["공포의 군주 신호"] = {
211035,
},
["아이템 - 죽음의 기사 티어 19 혈기 2세트 효과"] = {
211039,
},
["아이템 - 죽음의 기사 티어 19 혈기 4세트 효과"] = {
211041,
},
["아이템 - 죽음의 기사 티어 19 냉기 2세트 효과"] = {
211042,
},
["탈것 타기 취소"] = {
211044,
211072,
234101,
},
["아이템 - 죽음의 기사 티어 19 냉기 4세트 효과"] = {
211045,
},
["아이템 - 죽음의 기사 - 티어 19 부정 2세트 효과"] = {
211047,
},
["아이템 - 죽음의 기사 - 티어 19 부정 4세트 효과"] = {
211050,
},
["아이템 - 악마사냥꾼 19단계 파멸 2P 보너스"] = {
211054,
},
["상태 시각효과 버그"] = {
211055,
},
["아담의 사냥꾼의 징표 모두"] = {
211059,
},
["말로른 도착"] = {
211069,
},
["정신 집중 시작"] = {
211070,
},
["말라비틀어진 발구르기"] = {
226816,
},
["아이템 - 악마사냥꾼 19단계 파멸 4P 보너스"] = {
211074,
},
["아이템 - 악마사냥꾼 19단계 복수 2P 보너스"] = {
211075,
},
["아이템 - 악마사냥꾼 19단계 복수 4P 보너스"] = {
211077,
},
["아이템 - 드루이드 T19 조화 2P 보너스"] = {
211092,
},
["고통의 보호"] = {
211096,
},
["어둠의 아귀"] = {
211099,
},
["아이템 - 드루이드 T19 조화 4P 보너스"] = {
211104,
},
["더러운 손"] = {
211105,
},
["아제로스의 파멸"] = {
211106,
},
["소환사의 기량"] = {
211108,
},
["Create Shipment - Troop - Monk - Celestials"] = {
211114,
},
["병력 생산 - 천신"] = {
211116,
},
["약해진 결속"] = {
294366,
294369,
294373,
345902,
1219550,
1219551,
1219554,
},
["불지옥 용광로"] = {
211119,
},
["순간이동 중"] = {
211121,
310060,
310062,
430447,
430448,
},
["치명적인 송곳니"] = {
211123,
215111,
},
["군단의 격노"] = {
211126,
},
["검은 떼까마귀 난투"] = {
211128,
211197,
211570,
220098,
},
["굳건한 결의"] = {
211131,
},
["요정 티끌"] = {
211134,
211364,
},
["부정한 바람"] = {
264572,
355127,
355128,
},
["아이템 - 드루이드 T19 야성 2P 보너스"] = {
211140,
},
["아이템 - 드루이드 T19 야성 4P 보너스"] = {
211142,
},
["만취한 마법사 소환"] = {
211143,
},
["고리 강화"] = {
211144,
},
["아이템 - 드루이드 T19 수호 2P 보너스"] = {
211149,
},
["아이템 - 드루이드 T19 수호 4P 보너스"] = {
211150,
},
["관통!"] = {
211153,
},
["안정시키기"] = {
211155,
211696,
408960,
1234024,
1264425,
1264462,
1264463,
},
["비늘감시관 부르기"] = {
211157,
211159,
211163,
211164,
211166,
211167,
211175,
211281,
},
["임프 폭동"] = {
211158,
416230,
},
["자연 방어"] = {
1233585,
},
["아이템 - 드루이드 T19 회복 2P 보너스"] = {
211165,
},
["반쯤 찬 비전주 병 제작"] = {
211168,
},
["아이템 - 드루이드 T19 회복 4P 보너스"] = {
211170,
232469,
},
["아이템 - 사냥꾼 T19 야수 2P 보너스"] = {
211172,
},
["악몽 강타"] = {
211180,
211182,
},
["아이템 - 사냥꾼 T19 야수 4P 보너스"] = {
211181,
},
["악마 탐색"] = {
211184,
},
["시간 속에 얼어붙음"] = {
211187,
229899,
424924,
},
["썩은 숨결"] = {
211188,
211189,
241879,
},
["비전 마력 대량 채우기"] = {
211201,
},
["비전 가르기"] = {
211204,
211217,
211221,
211424,
372218,
1277975,
1277978,
1277979,
1277980,
},
["비전 마력 소량 채우기"] = {
211206,
},
["5P-2x3D 점화"] = {
211207,
},
["전문화 강제 적용"] = {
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
["스톰하임 왕"] = {
211212,
211213,
},
["소모품"] = {
211218,
211219,
228906,
387601,
},
["다운로드 중"] = {
211257,
},
["펄볼그 탈것: 유지"] = {
211270,
},
["용사: 탈것 소환 (펄볼그)"] = {
211276,
},
["Boost 2.0 [Warrior|Arms] - Advanced Combat A - Watcher"] = {
211277,
},
["고대의 전쟁에서 순간이동 (발샤라)"] = {
211278,
234248,
234249,
234250,
},
["Boost 2.0 [Warrior|Arms] - Advanced Combat B - Watcher"] = {
211279,
},
["혈액 견본 획득"] = {
211284,
211467,
},
["Kill Credit: Speak to Empyrean Society"] = {
211287,
},
["날타니스 - 장식 마법부여"] = {
211288,
},
["곰 발톱"] = {
211290,
211292,
},
["흡수한 혈액"] = {
211291,
},
["이글거리는 시선"] = {
211303,
211304,
211305,
},
["아르케스락스 자세 취하기"] = {
211294,
},
["모드 오라 환영 - 퀘스트 지역 특정 2"] = {
211295,
},
["나이트 엘프 탈것: 유지"] = {
211301,
},
["용사: 탈것 소환 (나이트 엘프)"] = {
211302,
},
["인공 체력"] = {
211309,
},
["Q:42128 포기"] = {
211312,
},
["Sarah Test"] = {
211318,
237549,
},
["Debug - Clear Hati Debuff"] = {
211320,
},
["아이템 - 사냥꾼 T19 사격 4P 보너스"] = {
211322,
},
["아이템 - 사냥꾼 T19 사격 2P 보너스"] = {
211331,
},
["Sarah Test 2"] = {
211334,
},
["아이템 - 사냥꾼 T19 생존 2P 보너스"] = {
211340,
},
["불안한 기운 시각 효과"] = {
211341,
},
["융합 압착 장치"] = {
211343,
},
["엠피린 비전 광선 (장식)"] = {
211350,
},
["강제 읽기"] = {
211366,
},
["망치 유령 시각효과"] = {
211367,
},
["뒤틀린 생명의 손길"] = {
211462,
},
["못된 집사 능력 호출 01"] = {
211371,
},
["못된 집사 능력 호출 02"] = {
211372,
},
["좋은 집사 능력 호출 01"] = {
211376,
},
["소용돌이 지역 트리거 오라"] = {
211377,
},
["좋은 집사 능력 호출 05"] = {
211378,
},
["아이템 - 마법사 T19 비전 2P 보너스"] = {
211379,
},
["칼린드리스의 환영"] = {
211380,
},
["미치광이 능력 호출 01"] = {
211381,
},
["아이템 - 마법사 T19 비전 4P 보너스"] = {
211386,
},
["전투 동료"] = {
211390,
},
["큰 암석"] = {
211392,
211413,
211465,
},
["아이템 - 마법사 T19 화염 2P 보너스"] = {
211394,
},
["아이템 - 마법사 T19 화염 4P 보너스"] = {
211395,
},
["수라마르 추방자 소환"] = {
211396,
},
["용사: 탈것 소환 (드리아드)"] = {
211397,
},
["드리아드 탈것: 유지"] = {
211398,
},
["떠도는 불씨"] = {
402736,
402745,
},
["아이템 - 마법사 T19 냉기 4P 보너스"] = {
211404,
},
["아이템 - 마법사 T19 냉기 2P 보너스"] = {
211411,
},
["기만적 후퇴"] = {
211414,
211416,
},
["아이템 - 수도사 T19 양조 2P 보너스"] = {
211415,
},
["아이템 - 수도사 T19 양조 4P 보너스"] = {
211417,
},
["아이템 - 수도사 T19 운무 2P 보너스"] = {
211418,
},
["휘날리는 바람"] = {
211419,
},
["들어 올리는 중"] = {
211421,
280646,
287718,
386543,
409298,
424527,
445460,
},
["아이템 - 수도사 T19 운무 4P 보너스"] = {
211423,
},
["아이템 - 수도사 T19 풍운 2P 보너스"] = {
211427,
},
["아이템 - 수도사 T19 풍운 4P 보너스"] = {
211430,
},
["흰깃 부르기"] = {
211431,
},
["연계의 달인"] = {
211432,
401299,
401301,
},
["아이템 - 성기사 T19 신성 2P 보너스"] = {
211436,
},
["아이템 - 성기사 T19 신성 4P 보너스"] = {
211438,
},
["암석 놓기"] = {
211441,
},
["아이템 - 성기사 T19 징벌 2P 보너스"] = {
211444,
},
["말로른 소환"] = {
211445,
},
["숲과 하나"] = {
211446,
211447,
211580,
},
["아이템 - 성기사 T19 징벌 4P 보너스"] = {
211448,
},
["바위 떨어짐"] = {
211458,
211460,
},
["생명체 포식"] = {
211459,
},
["소용돌이 이동 신호"] = {
211468,
},
["이곳에 떨어뜨리기"] = {
211469,
1276274,
},
["경멸의 손길"] = {
211487,
},
["발샤라 고대의 전쟁 오라"] = {
211474,
},
["나무 탈것: 유지"] = {
211479,
},
["높은산 고대의 전쟁 오라"] = {
211481,
},
["스웬 등장 전환 자신"] = {
211482,
},
["용사: 탈것 소환 (나무)"] = {
211483,
},
["천둥 대포"] = {
211484,
211486,
},
["심각한 기능 장애"] = {
211485,
},
["인장 숙련"] = {
211489,
},
["승리 조건 지역 오라"] = {
211490,
},
["돌진 절단"] = {
211494,
},
["하얀 솜털 구름 변신"] = {
211500,
},
["신성 보주 반짝임"] = {
211502,
},
["도로시"] = {
211506,
},
["고독"] = {
211508,
211509,
211510,
},
["검은 떼까마귀 난투 - 순간이동"] = {
211514,
211576,
218880,
},
["맛있는 엘크 요리"] = {
211515,
211516,
},
["불안한 기운 승리 보상 (제단 01)"] = {
211517,
},
["양철나무꾼"] = {
211519,
},
["노파"] = {
211523,
},
["로밀로"] = {
211524,
},
["줄리엔"] = {
211525,
},
["오페라 극장 의상"] = {
211527,
},
["주문식: 유연성의 전언"] = {
211528,
},
["엘룬의 백일몽"] = {
211531,
},
["신비술사 의복"] = {
211534,
},
["타락한심장의 의복"] = {
211536,
},
["거인추적자 갑옷"] = {
211537,
},
["집행의 방어구"] = {
211538,
},
["세나리온 의복"] = {
211539,
},
["밤그림자 갑옷"] = {
211540,
},
["지각변동의 방어구"] = {
211541,
},
["계시의 의복"] = {
211542,
},
["1단계 의상"] = {
211544,
},
["달라란 시민"] = {
211548,
},
["모르하임 탈환"] = {
211549,
211550,
},
["충격 흡수"] = {
211551,
211552,
},
["아이템 - 성기사 T19 보호 2P 보너스"] = {
211553,
},
["아이템 - 성기사 T19 보호 4P 보너스"] = {
211554,
},
["안정화 광선"] = {
211555,
292595,
452989,
},
["아이템 - 사제 T19 수양 2P 보너스"] = {
211556,
},
["심판의 응시"] = {
213223,
221742,
226912,
314650,
},
["지옥 빙결 (장식)"] = {
211559,
},
["아이템 - 사제 T19 수양 4P 보너스"] = {
211563,
},
["다시 끌어올려라"] = {
211568,
211569,
},
["이사라 베릭스 소환"] = {
211572,
},
["이사라가 가까이에 있음"] = {
211573,
},
["수정 으드득으드득 먹기"] = {
211574,
},
["무기 시각효과 강화"] = {
211577,
},
["전장으로!"] = {
211585,
211586,
298583,
1233817,
},
["유물 대여"] = {
211587,
},
["일반 - 조건 - 완료"] = {
211590,
},
["유물 대여 효과"] = {
211594,
},
["유물 대여 취소"] = {
211600,
},
["완료: 조사에 따르면..."] = {
211602,
},
["목표 완료: 조사에 따르면..."] = {
211603,
},
["신성의 반짝임 소비"] = {
211605,
},
["탑승 중"] = {
211607,
250455,
250458,
399780,
},
["지맥벌레 굴"] = {
211611,
},
["회복의 뿌리"] = {
211612,
},
["마력 깃든 폭죽"] = {
211814,
211817,
},
["순차적 대화"] = {
211621,
},
["폭풍의 신전으로 날아가기"] = {
211623,
211624,
211655,
},
["차원의 균열 소환"] = {
211626,
},
["악몽 이동 무시 강제"] = {
211627,
},
["대화 강제 시전"] = {
211630,
},
["군단의 낙인"] = {
1231981,
1234402,
1234403,
1234404,
1234405,
1234406,
},
["아이템 - 사제 T19 신성 2P 보너스"] = {
211638,
},
["이로운 마법 시전"] = {
211639,
},
["아이템 - 사제 T19 신성 4P 보너스"] = {
211640,
},
["시간흉터 마귀 소환"] = {
211641,
},
["양자 포식자 소환"] = {
211642,
},
["이벤트 완료"] = {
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
["아이템 - 사제 T19 암흑 2P 보너스"] = {
211646,
},
["올빼미냥이 구역 (생성) 연습"] = {
211648,
},
["연맹 전당 트리 실행"] = {
211650,
},
["아이템 - 사제 T19 암흑 4P 보너스"] = {
211654,
},
["부패의 파열"] = {
242540,
},
["고장"] = {
211658,
246897,
246965,
254391,
278478,
302480,
355261,
459443,
},
["대화: 에레다르 쌍둥이"] = {
211660,
},
["아이템 - 도적 T19 잠행 2P 보너스"] = {
211661,
},
["피의 각인"] = {
211662,
},
["아이템 - 도적 T19 잠행 4P 보너스"] = {
211663,
},
["아이템 - 도적 T19 무법 2P 보너스"] = {
211667,
},
["아이템 - 도적 T19 무법 4P 보너스"] = {
211668,
},
["검술"] = {
211669,
},
["해골 구속"] = {
211683,
},
["아이템 - 도적 T19 암살 2P 보너스"] = {
211671,
},
["절단된 육신"] = {
211672,
340431,
381672,
394021,
},
["아이템 - 도적 T19 암살 4P 보너스"] = {
211673,
},
["찢긴 현실"] = {
211678,
458265,
460675,
},
["군단의 족쇄"] = {
211684,
211686,
211689,
},
["무기 회수 중..."] = {
211687,
},
["불안정한 비전 마력"] = {
211691,
211748,
211755,
},
["우두머리 1단계 발동"] = {
211700,
},
["추종자: 군주 히드락시스 - 추가됨"] = {
211708,
},
["부드러운 암습"] = {
211709,
},
["추종자: 폭풍소환사 마일라 - 추가됨"] = {
211711,
},
["흑마법사 주문 막대 할당"] = {
211718,
},
["탈키엘의 분노"] = {
211720,
211729,
},
["티탄의 승천"] = {
211739,
},
["대형 카메라 흔들기"] = {
211741,
},
["에레다르의 해골 - 소환"] = {
211743,
},
["비전 마력 1"] = {
211746,
236252,
},
["비전 마력 2"] = {
211747,
},
["어둠 들여다보기"] = {
211749,
},
["차원문: 아르거스"] = {
211758,
},
["제어"] = {
211759,
251387,
251566,
255574,
},
["알루네스 기본"] = {
211760,
},
["지옥 시작"] = {
211762,
232302,
237765,
1242137,
1245632,
},
["알루네스의 메아리 생성"] = {
211768,
},
["알루네스 제어"] = {
211770,
211772,
},
["괴수의 눈"] = {
211774,
},
["물의 의식"] = {
274341,
274343,
287795,
287813,
430686,
},
["이국의 고서"] = {
211791,
},
["기적의 생장"] = {
211798,
},
["불안정한 조각"] = {
214660,
214661,
214663,
226279,
},
["나가 상자"] = {
211803,
},
["분출 및 발현"] = {
211804,
},
["몬스터 소환 지역 주기적인 트리거, 생성"] = {
211807,
},
["나가 상자 던지기"] = {
211809,
},
["대화: 제어된 자매"] = {
211815,
},
["튜토리얼 선행퀘 시작"] = {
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
["Cosmetic - Cataclysm Cast State"] = {
211821,
},
["특이한 책 조사 중"] = {
211822,
},
["대상에게 일반 트리거 10"] = {
211825,
},
["문양: 타오르는 구원자"] = {
211829,
},
["은빛 손"] = {
211842,
},
["피를 부르는 도약"] = {
211845,
211846,
},
["아즈샤라의 분노: 골가네스의 해일석 크기 및 상태 시각 효과"] = {
211850,
},
["음울한 방어"] = {
211861,
211864,
},
["티르의 무덤 파괴됨"] = {
211862,
211867,
},
["Cosmetic - Falling Rocks"] = {
211871,
},
["차원의 균열 시각효과"] = {
211880,
},
["차원의 균열 닫기"] = {
211883,
},
["커다란 갈고리"] = {
211885,
},
["소멸 중"] = {
1269773,
},
["악마 해골 시각 효과"] = {
211888,
},
["청소"] = {
211897,
211907,
211948,
215238,
259904,
271691,
272097,
288850,
330275,
},
["문양: 심문관의 눈"] = {
211899,
},
["심문관의 눈"] = {
386389,
386393,
386396,
},
["대화: 혈석 사용"] = {
211902,
},
["투록스 소환"] = {
211908,
},
["문양: 악마의 눈"] = {
211910,
},
["차원 촉매 소환"] = {
211923,
},
["차원 촉매 소환 역순 시전"] = {
211924,
},
["추가 처치 점수: 조사에 따르면..."] = {
211925,
},
["양자 포식자 시각효과"] = {
211929,
},
["양자 포식자"] = {
211930,
},
["큰 장화"] = {
211931,
},
["고대의 꿈"] = {
211935,
216512,
},
["물건 던지기 기본"] = {
211950,
},
["아이템 - 주술사 T19 정기 2P 보너스"] = {
211951,
},
["책 던지기"] = {
211958,
233489,
316716,
473512,
1239289,
},
["아이템 - 주술사 T19 정기 4P 보너스"] = {
211963,
},
["대화 - 자매들"] = {
211966,
},
["전리품 운반"] = {
211968,
237290,
271613,
},
["PH - Rampage Fury Generation On Hit"] = {
211969,
211971,
},
["해방된 손길"] = {
211976,
},
["씨앗 주기"] = {
211977,
},
["아주어고스 엘프 변신 방지 오라"] = {
211978,
},
["아주어고스 엘프 변신 방지 오라 취소"] = {
211979,
},
["결속"] = {
211982,
211983,
},
["천둥의 결속"] = {
211985,
},
["아이템 - 주술사 T19 고양 2P 보너스"] = {
211987,
},
["아이템 - 주술사 T19 복원 2P 보너스"] = {
211992,
},
["아이템 - 주술사 T19 복원 4P 보너스"] = {
211993,
},
["담요 던지기"] = {
211995,
},
["대화 - TH - 4단계"] = {
211998,
},
["케이크 던지기"] = {
211999,
},
["우레폭풍 - 바람추적자의 성검 던지기"] = {
212001,
},
["아이템 - 흑마법사 T19 고통 2P 보너스"] = {
212002,
},
["아이템 - 흑마법사 T19 고통 4P 보너스"] = {
212003,
},
["아이템 - 흑마법사 T19 악마 2P 보너스"] = {
212005,
},
["아지노스의 전투검 던지기"] = {
212006,
},
["아이템 - 흑마법사 T19 악마 4P 보너스"] = {
212007,
},
["티탄분쇄자"] = {
212010,
212011,
212012,
212013,
},
["아이템 - 흑마법사 T19 파괴 4P 보너스"] = {
212017,
},
["아이템 - 흑마법사 T19 파괴 2P 보너스"] = {
212018,
},
["혼돈 포용"] = {
212019,
},
["충전 폭발"] = {
247704,
247707,
247711,
247727,
248254,
248968,
257197,
342204,
370455,
},
["용감한 일격"] = {
212033,
},
["비열한 속임수"] = {
212035,
212150,
213995,
},
["문양 시험"] = {
212038,
},
["얼라이언스 팀원 치유"] = {
212041,
},
["통 변신"] = {
212042,
218902,
},
["호드 팀원 치유"] = {
212043,
},
["알루네스의 갈증"] = {
212044,
212220,
228421,
},
["고대의 환영"] = {
1309117,
},
["창공 협회 문 대화"] = {
212052,
},
["지옥 구속"] = {
236724,
},
["창공의 원형 건물 대화"] = {
212055,
},
["새로운 피 - 포기"] = {
212062,
},
["의식 효과"] = {
212066,
},
["화상 치료"] = {
212067,
212068,
221989,
},
["시간의 강화"] = {
212074,
},
["폭파병 폭탄"] = {
212075,
212122,
},
["납치당한 영혼"] = {
212078,
212120,
},
["폭풍 정신 집중 (번개 내리침) - 장식"] = {
212079,
},
["건물 입장 대화"] = {
212080,
},
["도둑의 거래"] = {
212081,
213985,
354825,
354827,
},
["지옥 황폐"] = {
320639,
1227117,
},
["감응의 함성"] = {
212089,
},
["파론디스 점수"] = {
212092,
},
["이리스 점수"] = {
212093,
},
["가루호드 점수"] = {
212094,
},
["비전의 샘 지역 오라"] = {
212102,
212221,
212248,
228419,
},
["시간 강타"] = {
212109,
212115,
222283,
},
["주문식: 청소부의 은혜"] = {
212114,
},
["비전투 소환 해제"] = {
212121,
},
["화합"] = {
213804,
388478,
},
["전역 퀘스트 - 업적 시전"] = {
212128,
},
["주문식: 선택된 자의 은혜"] = {
212139,
},
["아이템 - 전사 T19 무기 2P 보너스"] = {
212149,
},
["아이템 - 전사 T19 무기 4P 보너스"] = {
212156,
},
["아이템 - 전사 T19 분노 2P 보너스"] = {
212157,
},
["아이템 - 전사 T19 분노 4P 보너스"] = {
212158,
},
["해일의 격노"] = {
212186,
260599,
260691,
265235,
272960,
388532,
},
["정화된 대지"] = {
212170,
212639,
212681,
},
["상호작용 갱신, 위상 변화, 지역 오라"] = {
212176,
},
["고통받음"] = {
212178,
312502,
},
["마력의 금고 최종 완료"] = {
212180,
},
["마법사 연맹 복귀 실행"] = {
212181,
},
["어둠파수꾼 점수 트리거"] = {
212189,
},
["에길 창"] = {
212196,
212969,
},
["창공 협회 문 대화 - 경비병"] = {
212202,
},
["제작: 진홍색 약병"] = {
212205,
},
["Cosmetic - Greater Holy Channeling"] = {
212206,
},
["광폭 발톱"] = {
212207,
256619,
256620,
270120,
275085,
288517,
},
["신성 보주 활성화"] = {
212208,
},
["비전의 샘 효과 - 작음"] = {
212209,
},
["파티 참여 - 보로스"] = {
212212,
},
["Cosmetic - Big Holy Explosion"] = {
212213,
258781,
},
["제어의 기세"] = {
212217,
354406,
354420,
},
["비전의 샘 효과 - 큼"] = {
212222,
},
["주문식: 채집가의 은혜"] = {
212226,
},
["지옥불 광선"] = {
212228,
},
["아이템 - 전사 T19 방어 2P 보너스"] = {
212237,
},
["드리아드 소환"] = {
212242,
212243,
},
["아이템 - 전사 T19 방어 4P 보너스"] = {
212244,
},
["결정적 방어"] = {
212245,
},
["허약한 석상"] = {
212246,
},
["황금빛 시선"] = {
212247,
},
["못된 집사 변신 호출 03"] = {
212259,
},
["못된 집사 변신 호출 04"] = {
212260,
},
["못된 집사 변신 호출 05"] = {
212261,
},
["미치광이 변신 호출 02"] = {
212263,
},
["미치광이 변신 호출 03"] = {
212264,
},
["미치광이 변신 호출 04"] = {
212265,
},
["미치광이 변신 호출 05"] = {
212266,
},
["우레정령의 가속"] = {
212270,
},
["모르도스 공허의 형상"] = {
212271,
},
["번뜩이는 무기"] = {
212272,
},
["인내의 시선"] = {
212273,
},
["Create Shipment - Troop - Monk - Niuzao - Ox Adept"] = {
212279,
},
["Cosmetic - Void Lightning 2"] = {
212280,
},
["병력 생산 - 니우짜오의 제자 - 흑우 숙련병"] = {
212281,
},
["죽음의 상징"] = {
212283,
227151,
247895,
319063,
328077,
},
["테라제인 반응 강제"] = {
212285,
262703,
},
["클릭할 수 있는 상자"] = {
212286,
279597,
},
["자기주의"] = {
212287,
},
["불타는 군단"] = {
212291,
},
["시간의 변동"] = {
212297,
212320,
},
["Cosmetic - Void Lightning 1"] = {
212300,
},
["좋은 집사 변신 호출 02"] = {
212308,
},
["좋은 집사 변신 호출 03"] = {
212309,
},
["좋은 집사 변신 호출 04"] = {
212310,
},
["잠든 책 마법부여"] = {
212315,
212360,
},
["광속 베기"] = {
212326,
},
["원형 건물 중간 우두머리 완료 위상"] = {
212330,
},
["베어내기"] = {
212333,
212335,
369409,
377806,
377807,
386111,
416748,
},
["문양: 삼지창"] = {
212339,
},
["마법부여된 물체 오라"] = {
212340,
},
["문양: 갈고리"] = {
212354,
},
["문양: 인간사냥꾼"] = {
212358,
},
["인간사냥꾼"] = {
212359,
411929,
411930,
1217788,
},
["지옥 불꽃 집중"] = {
212361,
},
["덩굴 확인"] = {
212362,
},
["잠든 상자 마법부여"] = {
212363,
212372,
212374,
},
["몬스터 중첩 취소"] = {
212369,
},
["심문당함"] = {
212370,
},
["부식과 부패"] = {
212371,
},
["유물 재설정 시각효과"] = {
212377,
},
["보호의 담즙"] = {
212384,
212385,
},
["만아리의 흡수"] = {
212391,
},
["잠든 펜 마법부여"] = {
212392,
},
["Create Shipment - Troop - Monk - Xuen - Tiger Adept"] = {
212394,
},
["병력 생산 - 쉬엔의 제자 - 백호 숙련병"] = {
212395,
},
["주문식: 마력 깃든 펜"] = {
212398,
},
["치유사 히로"] = {
212399,
213473,
},
["히로 맥주"] = {
212401,
},
["드리아드 소환 화살 시각효과"] = {
212402,
212409,
212432,
212433,
},
["지옥불정령 변신"] = {
212405,
},
["문양: 거미공포증"] = {
212407,
},
["거미공포증"] = {
1301593,
1301594,
},
["문양: 네싱워리의 숙적"] = {
212410,
},
["아담의 전부 제거"] = {
212413,
},
["룬도끼의 용사"] = {
212415,
},
["황천의 균열"] = {
437960,
1245582,
1245586,
1245591,
1245596,
1245725,
},
["폭풍의 손길 절벽산양 탈것"] = {
212421,
},
["잠복꾼 발사"] = {
212423,
248856,
},
["음영의 일격"] = {
212435,
},
["도살"] = {
212436,
1252539,
},
["몬스터 정령 소환"] = {
212450,
},
["문양: 고블린 반중력 섬광"] = {
212451,
},
["악몽 시작"] = {
212461,
},
["위습 소환 시각효과"] = {
212466,
212467,
},
["핏빛 구더기 소환"] = {
212473,
212475,
212476,
},
["투사된 환영"] = {
212474,
},
["감시초소 인근"] = {
212479,
212480,
},
["주문식: 군단 약초채집"] = {
212485,
},
["주문식: 군단 조사"] = {
212487,
},
["주문식: 군단 채광"] = {
212488,
},
["탑승 중 시전"] = {
212493,
},
["선원에게 안식을: 얼라이언스 퀘스트 실행"] = {
212516,
},
["선원에게 안식을: 호드 퀘스트 실행"] = {
212517,
},
["문양: 갈라진 얼음"] = {
212524,
},
["문양: 얼음 기화체"] = {
212526,
},
["애스트로릴의 순간이동기"] = {
212534,
},
["망령발톱의 부패"] = {
212536,
},
["밀수업자 지역 트리거 생성"] = {
212538,
},
["절멸의 구슬"] = {
212542,
},
["Boost 2.0 - Unkillable Target Dummy"] = {
212543,
},
["BUG - Hide Damage Absorb UI"] = {
212545,
},
["기상 신호"] = {
212546,
213689,
233141,
},
["대화 - TH - 5단계"] = {
212550,
},
["망령 걸음"] = {
212552,
212654,
218999,
219006,
219014,
223804,
},
["박치기 돌진"] = {
212554,
212555,
212556,
212557,
375944,
375945,
},
["지옥 격노 소환"] = {
212558,
},
["Boost 2.0 - Unkillable Target Dummy - Death Effect"] = {
212560,
},
["정화 종료"] = {
212562,
},
["악몽 종료"] = {
212563,
},
["심문의 응시"] = {
212564,
212565,
214957,
234425,
234426,
234427,
},
["고문의 구슬 소환"] = {
212567,
212569,
214970,
216934,
216935,
216936,
},
["바위피 포옹"] = {
212572,
},
["네싱워리의 함정 사냥 발보호대"] = {
212575,
},
["무거운 비전주 통"] = {
212578,
},
["통 떨어뜨리기"] = {
212582,
289034,
},
["이사라 소환 대사"] = {
212584,
},
["경기장 경계 A 단계"] = {
212585,
},
["폭풍날개 공격"] = {
212586,
},
["경기장 경계 B 단계"] = {
212588,
},
["경기장 경계 C 단계"] = {
212589,
},
["경기장 경계 D 단계"] = {
212590,
},
["경기장 경계 E 단계"] = {
212591,
},
["신화 광기 A 레벨"] = {
212592,
},
["신화 광기 B 레벨"] = {
212593,
},
["신화 광기 C 레벨"] = {
212594,
},
["신화 광기 D 레벨"] = {
212595,
},
["통 떨어뜨리기 (포도주 양조사)"] = {
212596,
},
["신화 광기 E 레벨"] = {
212597,
},
["마나주 운반"] = {
212598,
},
["섬광비룡 장면"] = {
212602,
},
["파멸 악마사냥꾼"] = {
212612,
462066,
1256955,
},
["복수 악마사냥꾼"] = {
212613,
462067,
1256959,
},
["바람 하늘상자 활성화"] = {
212614,
},
["싹쓸바람 하늘상자 활성화"] = {
212615,
},
["Empyrean Fel Frost Beam (Cosmetic)"] = {
212616,
},
["영차! 영차!"] = {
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
["고통 속의 기쁨"] = {
212618,
},
["대상 추적자"] = {
212622,
212624,
226953,
226954,
},
["대지 정화"] = {
212724,
214249,
295959,
},
["자갈"] = {
228353,
},
["문양: 자갈"] = {
212635,
},
["문양: 깜빡임"] = {
212636,
},
["깜빡임"] = {
228355,
1255530,
1255531,
1255556,
1269039,
},
["추적자의 그물"] = {
212638,
361127,
},
["치유 붕대"] = {
212640,
},
["달팽이 경주 참가자 업적 점수"] = {
212657,
},
["신나는 사냥"] = {
212658,
},
["Cosmetic - Wyrmtongue Carrying Whelps"] = {
212659,
},
["달라란의 총명함"] = {
292848,
},
["맹렬한 강타"] = {
212661,
212671,
212672,
309744,
385005,
387670,
},
["Empyrean Fel Aura (Cosmetic)"] = {
212662,
},
["남작 스칼디우스"] = {
212665,
},
["오라: 수호자 제거"] = {
212666,
213965,
234658,
236227,
},
["테린 먹이기"] = {
212674,
},
["비활성화된 용기 소환"] = {
212675,
},
["쌔앵!"] = {
212677,
334251,
334253,
},
["Cosmetic - SitChairMed and Read Scroll Breakable"] = {
212682,
},
["고대 연합: 포기"] = {
212684,
},
["잿그물 실타래"] = {
212685,
},
["실렌드라 글레이드송 소환"] = {
212689,
},
["마일룬 소환"] = {
212693,
219164,
},
["쾅브룰의 복장"] = {
212695,
},
["비전주 제조"] = {
212703,
},
["비전주 술통 제작"] = {
212705,
},
["술통 제거"] = {
212706,
},
["모여드는 구름"] = {
212707,
212708,
212709,
212710,
212711,
212712,
436201,
},
["이벨린의 분노"] = {
212713,
212714,
215416,
215420,
},
["힘의 깃발"] = {
212719,
},
["영혼의 불꽃 화살"] = {
212725,
},
["악몽의 세력"] = {
212976,
212978,
},
["지옥불 매"] = {
212737,
},
["금고 문 날리기"] = {
212745,
},
["새끼용들 풀어주기"] = {
212748,
},
["전역 퀘스트 - 업적 시전 - 강제 시전 포장"] = {
212759,
212761,
},
["대화: 토로크 도발"] = {
212760,
212762,
},
["고서 죽음"] = {
212766,
},
["식사 중인 폭풍 비룡"] = {
212768,
},
["사령탑으로 순간이동"] = {
212769,
},
["진압"] = {
262976,
262977,
264334,
351338,
418711,
431157,
1250040,
1270556,
},
["악마 정신 집중"] = {
212774,
236660,
249060,
},
["야를의 명령"] = {
212775,
},
["비전주 부대 채우기"] = {
212779,
},
["마법봉 연습"] = {
212782,
},
["가득 찬 비전주 부대 제작"] = {
212783,
},
["눈 폭풍"] = {
212790,
},
["뿌리 들기"] = {
212786,
212788,
287608,
418030,
1244277,
1244278,
1244316,
1244318,
},
["Boost 2.0 [Warrior|Arms] - Set CD for CS for practice"] = {
212789,
},
["아르거스의 낙인"] = {
213740,
215413,
220109,
},
["바다 올가미"] = {
212798,
212844,
},
["책장 사이"] = {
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
["튜토리얼 선행퀘 마스터 시작"] = {
212807,
},
["아얏!"] = {
212808,
},
["유목 처치 점수"] = {
212809,
},
["진주 보상"] = {
212810,
},
["악취 나는 해초"] = {
212811,
},
["???"] = {
212812,
459549,
},
["얼음 회오리 상태"] = {
212815,
},
["고통의 포용"] = {
212816,
},
["뜨거운 최후"] = {
212817,
389220,
},
["일리다리의 의지"] = {
212819,
389695,
},
["사정거리 내로 다시 들어옴"] = {
212823,
1290064,
},
["사정거리 확인기 - 원거리"] = {
212824,
228414,
},
["너무 가까움"] = {
212825,
},
["경계 중"] = {
212826,
346998,
1238644,
1238656,
},
["영혼 부수기"] = {
212827,
},
["발트와 전환 수호자 오라"] = {
212828,
},
["방어의 쐐기"] = {
212829,
212871,
},
["감지 범위 감소"] = {
212843,
},
["의회의 지혜"] = {
212846,
},
["얼음 마법 시전"] = {
212848,
},
["지옥화염 차원문 위상"] = {
212865,
},
["격렬한 고함"] = {
212868,
},
["지혜 전수"] = {
212869,
212923,
},
["타오르는 빨간 무력화기"] = {
236757,
},
["7.0 Pet Battles - Pet Supplies"] = {
212883,
},
["신비 대사"] = {
212890,
212891,
212892,
},
["조스의 시야"] = {
212893,
},
["악마의 불길"] = {
212894,
},
["현혹 위장 효과"] = {
212896,
},
["헬리아 대화"] = {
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
["책 점수 01"] = {
212912,
},
["책 점수 02"] = {
212913,
},
["책 점수 03"] = {
212914,
},
["전기 구슬 생성"] = {
212915,
},
["현혹 위장 은신"] = {
212922,
},
["고뇌의 인장"] = {
212931,
212932,
212934,
},
["보호의 선물"] = {
212929,
},
["살살라빔의 힘"] = {
383697,
},
["보호의 깃발"] = {
212936,
},
["로린 소환"] = {
212938,
},
["사일레사 소환"] = {
212939,
},
["사이릴 소환"] = {
212941,
},
["재흡수"] = {
382820,
},
["회복의 선물"] = {
212953,
212954,
},
["암살자 삼인조 소환"] = {
212955,
},
["상호작용 지연"] = {
212958,
},
["치유 담당 삼인조 소환"] = {
212959,
},
["공격 담당 삼인조 소환"] = {
212960,
},
["병색이 짙은 메릴과 대화"] = {
212961,
},
["물의 타락"] = {
212963,
},
["회복의 깃발"] = {
212964,
},
["노예사냥꾼의 그물"] = {
212968,
},
["미끼 함정"] = {
212970,
213002,
},
["라나텔의 애가"] = {
212975,
},
["들이받기 이동불가"] = {
212977,
},
["깜박깜박"] = {
212979,
212982,
212983,
},
["들이받기 밀쳐내기"] = {
212980,
327099,
},
["바구니 안에 숨기"] = {
212984,
213204,
},
["투명화 종료"] = {
212985,
213206,
},
["희미하게 빛나는 깃털"] = {
212986,
212992,
212993,
213064,
221913,
221993,
221994,
222004,
},
["바구니 소환"] = {
212990,
},
["아샤메인의 송곳니 회수"] = {
214714,
},
["바구니 신호"] = {
212995,
},
["대화 - 라니고사 협곡 도착"] = {
212996,
},
["탑승자 모두 추방 및 소환 해제"] = {
213007,
},
["엘드라고사의 주저하는 지혜"] = {
213008,
},
["대화 - 요툰 처치"] = {
213009,
},
["불타는 전투검"] = {
213010,
},
["바로덴의 결박"] = {
213019,
},
["확보 중"] = {
213015,
},
["씨앗 보호막 시각효과"] = {
213016,
},
["고통 주입"] = {
213017,
},
["대화 - 라니고사 전투 시작"] = {
213018,
},
["처치 점수: 요툰 처치"] = {
213020,
},
["대화 - 라니고사 전투 후"] = {
213021,
},
["거미줄 시각효과"] = {
213023,
},
["폭격 중단: 악마 수호물 방어 화살 02"] = {
213024,
},
["드리아드 소환 시각 화살"] = {
213025,
},
["거미 동작 교체"] = {
213027,
},
["비밀 지속효과"] = {
213028,
},
["비밀"] = {
213030,
},
["커다란 나쁜 늑대"] = {
213034,
},
["밀쳐내기 / 위로 밀쳐내기"] = {
213042,
},
["동력 추진기"] = {
213043,
},
["증기 청소"] = {
213045,
248782,
},
["증기 폭발"] = {
213046,
248781,
},
["무쇠 발차기"] = {
213047,
},
["휘두름"] = {
213050,
294645,
1241844,
},
["흑요석 주먹"] = {
213051,
},
["피오라의 룬 충전"] = {
213053,
},
["비틀비틀"] = {
213055,
},
["고무끈 광선 취소"] = {
213065,
},
["차원문 효과: 대마법사 바르고스의 은거지"] = {
213077,
},
["바위 탈것 던지기"] = {
213078,
252129,
372063,
387305,
387736,
440398,
1237850,
},
["의상 01"] = {
213080,
},
["의상 할당기"] = {
213081,
213091,
},
["의상 09"] = {
213089,
},
["고기!"] = {
213090,
},
["의상 02"] = {
213095,
},
["의상 03"] = {
213096,
},
["의상 04"] = {
213097,
},
["의상 05"] = {
213098,
},
["의상 06"] = {
213099,
},
["의상 07"] = {
213100,
},
["의상 08"] = {
213101,
},
["의상 10"] = {
213102,
},
["의상 11"] = {
213103,
},
["의상 12"] = {
213104,
},
["의상 13"] = {
213105,
},
["의상 14"] = {
213106,
},
["의상 15"] = {
213107,
},
["의상 16"] = {
213108,
},
["은둔 고수의 금지된 손길"] = {
213114,
},
["범의 분노"] = {
213116,
227679,
},
["증오갈퀴 대포 오라"] = {
213117,
},
["작살 날리기"] = {
213118,
282887,
1253023,
1256708,
},
["대마법사 바르고스의 은거지로 순간이동"] = {
213119,
},
["대마법사 바르고스의 은거지 밖으로 순간이동"] = {
213120,
},
["눈 소환"] = {
213122,
},
["검은 총알"] = {
419845,
},
["필마프의 지팡이"] = {
213128,
},
["고무끈 대화"] = {
213129,
},
["건강한 입맛"] = {
213133,
},
["고약한 냄새가 나는 고깃덩어리"] = {
213135,
},
["소가 아낀 자"] = {
213136,
227678,
},
["고기에 파묻히기"] = {
213138,
},
["길들이기 오라 1"] = {
213139,
},
["길들이기 오라 2"] = {
213140,
},
["길들이기 오라 3"] = {
213141,
},
["길들이기 오라 4"] = {
213142,
},
["짓뭉개기"] = {
213144,
388690,
},
["어둠의 눈길"] = {
308670,
},
["폭풍의 손길 검은늑대 탈것"] = {
213147,
},
["헬브린의 징표"] = {
213156,
},
["공평한 푸 잔"] = {
213160,
},
["굽이치는 강처럼"] = {
213161,
213177,
1263345,
1263346,
},
["코라 방출"] = {
213169,
},
["명령바"] = {
213170,
260534,
344857,
},
["Conversation: Arcane Communion Quest Accept"] = {
213171,
},
["감정 이입"] = {
213172,
},
["과잉"] = {
213180,
221772,
},
["용숨결 맥주"] = {
213183,
383994,
},
["길들이기 오라 5"] = {
213199,
},
["무리의 자유로움"] = {
213200,
},
["개인용 첩자 바구니 소환"] = {
213203,
},
["부수고 박살 내기"] = {
213208,
},
["깐토리 소환"] = {
213211,
},
["이아드레스 소환"] = {
213215,
},
["황혼 백합의 징표"] = {
213225,
},
["나이트본 변신"] = {
213228,
},
["호룩스 소환"] = {
213230,
},
["조룩스 소환"] = {
213231,
},
["불청객"] = {
213233,
213235,
340857,
343007,
343008,
},
["유물 보호막"] = {
213234,
},
["유물 보기"] = {
213246,
},
["이쉬피프와 사부의 대화"] = {
213247,
},
["변환식: 광석을 옷감으로"] = {
213248,
213259,
251310,
},
["변환식: 옷감을 가죽으로"] = {
213249,
213260,
251314,
},
["변환식: 가죽을 광석으로"] = {
213250,
213261,
},
["변환식: 광석을 약초로"] = {
213251,
213262,
251309,
},
["변환식: 옷감을 약초로"] = {
213252,
213263,
},
["변환식: 가죽을 약초로"] = {
213253,
213264,
},
["변환식: 생선을 보석으로"] = {
213254,
213266,
251822,
},
["변환식: 고기를 바지로"] = {
213255,
213267,
},
["변환식: 고기를 애완동물로"] = {
213256,
213268,
251808,
},
["변환식: 살게라스의 피"] = {
213257,
213271,
},
["이아드레스 신호 - 도입부"] = {
213265,
},
["이아드레스 신호 - 공세 1 완료"] = {
213269,
},
["이아드레스 신호 - 공세 2 완료"] = {
213270,
},
["이아드레스 신호 - 잡담 혼잣말"] = {
213272,
},
["지옥의 발구르기"] = {
213279,
219411,
219412,
219417,
221176,
230411,
230413,
237190,
238693,
249392,
249395,
417640,
},
["단서 할당"] = {
213280,
213285,
225474,
},
["지옥불 방출"] = {
213292,
237672,
},
["영광을 위하여!"] = {
213289,
},
["불 피우기"] = {
213293,
},
["Commander Area Trigger"] = {
213295,
},
["사령관 신호 오라 취소"] = {
213296,
},
["고기 요리"] = {
213297,
262246,
},
["타당한 분노"] = {
213304,
},
["흔들리는 눈빛"] = {
213305,
},
["푸짐한 스테이크"] = {
213308,
},
["아샤메인의 몰락지로 비행"] = {
213310,
},
["이아드레스 신호 - 호위 완료"] = {
213311,
},
["우두머리 엉겅퀴곰의 울부짖음"] = {
213312,
},
["까마귀곰 신호"] = {
213315,
},
["아샤메인의 몰락지로 날아가기"] = {
213317,
213321,
213322,
},
["꿈숲 히포그리프"] = {
213318,
213319,
213330,
213332,
},
["생존 실패"] = {
213323,
},
["폭발: 비전 보주"] = {
213390,
},
["꿈숲으로 날아가기"] = {
213335,
213336,
},
["구속"] = {
213343,
259711,
},
["타락 공포 탄생"] = {
213345,
},
["수라마르 악마 반응 신호 - 시민"] = {
213348,
},
["까마귀곰 의식"] = {
213351,
},
["기억 행위자 시각효과"] = {
213352,
},
["땅울림 격돌"] = {
213354,
213355,
213356,
},
["회전 중"] = {
213361,
},
["생존의 달인"] = {
213362,
},
["꿈결 신화 타이머"] = {
213364,
},
["춤 변경"] = {
213365,
},
["폭주꾼 시각효과"] = {
213366,
},
["춤 멈추기"] = {
213367,
},
["야성 드루이드 대화"] = {
213368,
},
["학의 치유"] = {
213370,
213373,
},
["춤 취소"] = {
213371,
},
["기억 떨쳐버리기"] = {
213372,
},
["기억 상호작용 오라 파상 공격 1"] = {
213374,
},
["이쪽이다!"] = {
213375,
},
["천둥의 포격"] = {
213379,
},
["의식 실패"] = {
213383,
235036,
311898,
},
["탁한 맥주 양조"] = {
213388,
},
["쫓기 덫"] = {
213396,
213401,
213402,
213406,
213412,
},
["두루마리 운반"] = {
213399,
310753,
328845,
341380,
},
["방랑하는 영혼"] = {
259485,
259616,
269834,
269840,
273825,
280204,
326404,
340516,
},
["탁한 맥주"] = {
213408,
},
["악마성"] = {
213410,
321453,
},
["나랄렉스의 결과"] = {
213419,
},
["영혼의 정수"] = {
450595,
450596,
1233447,
1284646,
1293072,
1293091,
},
["네싱워리 야영지 반응"] = {
213425,
},
["휩쓰는 폭발"] = {
213426,
360076,
360161,
360165,
360206,
360209,
367747,
},
["인공 피해"] = {
213428,
219655,
226829,
},
["아이템 제거"] = {
213429,
},
["걸신들린 독수리"] = {
213431,
},
["벌레 2 (하늘뿔 부족)"] = {
213433,
},
["벌레 1 (강물갈기 부족)"] = {
213439,
},
["벌레 3 (돌어둠 부족)"] = {
213440,
},
["조트스티크 뛰어내리기"] = {
213446,
},
["임프 소환 해제 초시계"] = {
213452,
},
["기억 오라"] = {
213454,
1225806,
1225807,
},
["탈리스라 신호 (기억의 잔상)"] = {
213455,
},
["Memory Interact Aura Wave 2"] = {
213459,
},
["Memory Interact Aura Wave 3"] = {
213461,
},
["가장무도회 변장 제거"] = {
232769,
},
["하늘뿔 공중 포격"] = {
213467,
213474,
241897,
},
["Memory Interact Aura Wave 4"] = {
213468,
},
["첸의 방어"] = {
213471,
},
["원숭이 마법"] = {
213472,
},
["다이아몬드 제작"] = {
213482,
},
["거미줄 조각"] = {
213484,
},
["악마의 시야"] = {
213486,
},
["악마 말살"] = {
213488,
},
["까마귀곰의 죽음"] = {
213489,
},
["맥주수염"] = {
213494,
213495,
214372,
214373,
},
["나룻배 타기"] = {
213507,
250886,
258957,
262440,
},
["용암 회오리"] = {
406160,
},
["저주받은 선원"] = {
213522,
213523,
213530,
249930,
},
["치유된 전쟁용사"] = {
213524,
},
["선원 박살내기"] = {
213533,
},
["비룡 죽음 오라"] = {
213536,
},
["피투성이 핀"] = {
213537,
},
["빠른 발사"] = {
213538,
256864,
},
["모르나스의 열쇠 회수"] = {
213558,
},
["유독성 소용돌이"] = {
1316351,
1316352,
1316353,
1316811,
},
["비룡 죽음 오라 효과"] = {
213561,
},
["Kill Credit: \"Estate Jewelery: Haute Claw-ture\""] = {
213562,
},
["Kill Credit: Murloc Finale"] = {
213563,
},
["뱃사람의 돌진"] = {
213580,
213581,
213584,
213588,
213590,
},
["절규의 폭발"] = {
213582,
238590,
},
["부패의 탄막"] = {
213585,
213586,
213591,
213592,
},
["창조의 근원 소환"] = {
213589,
},
["가면"] = {
213601,
1231362,
},
["처치 점수: 아렉시스 쪽지 발견"] = {
213603,
},
["암흑 소집"] = {
213637,
213639,
},
["기사 되살리기"] = {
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
["나무정령 폭파"] = {
213615,
},
["위험에 처한 성소"] = {
213616,
213675,
228497,
},
["문 소환 해제"] = {
213618,
214818,
},
["무자비한 분쇄"] = {
213620,
},
["흑우 유파 영입"] = {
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
["영적 정화"] = {
213654,
},
["끔찍한 포효"] = {
467639,
},
["양조: 민활주"] = {
213658,
289922,
},
["마지막 신호"] = {
213659,
},
["세 번째 신호"] = {
213660,
},
["두 번째 신호"] = {
213661,
},
["첫 번째 신호"] = {
213662,
},
["조여드는 거미줄"] = {
373027,
373048,
373085,
395306,
},
["민활주"] = {
354540,
},
["자신 드러내기"] = {
213668,
213683,
214677,
},
["순간이동 - 알로디의 금고"] = {
213681,
},
["섬광 증폭"] = {
213682,
},
["무리 부름"] = {
241494,
},
["Millhouse Intro Conversation"] = {
213695,
},
["Cosmetic Arcane Lightning"] = {
213696,
},
["파상 공격 4 시간 만료 오라"] = {
213700,
},
["창조된 원기 회복 음식 주기"] = {
213704,
225715,
225722,
},
["비전 교감 종료"] = {
213705,
},
["처치 점수: 라일레스 루나스트르"] = {
213706,
},
["모든 기억 소환 해제"] = {
213707,
},
["초록색 고무 검 장착"] = {
213715,
},
["네 번째 신호"] = {
213717,
},
["다섯 번째 신호"] = {
213718,
},
["여섯 번째 신호"] = {
213719,
},
["일곱 번째 신호"] = {
213720,
},
["운명과 행운 피 마시기 오라"] = {
213721,
},
["새끼거미 맹독"] = {
213741,
},
["무쇠 비늘"] = {
213742,
},
["전율하는 모래"] = {
213743,
},
["마나주 처치 점수"] = {
213751,
},
["백호 유파 영입"] = {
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
["오싹한 융합"] = {
213766,
},
["주학 유파 영입"] = {
213767,
213774,
213775,
},
["끈적이는 공포 생성"] = {
213773,
213776,
},
["정령 창조"] = {
213783,
},
["푸짐한 식사"] = {
213787,
273803,
},
["부글거리는 물"] = {
213794,
240480,
},
["보조 무기"] = {
213819,
384391,
384404,
},
["기묘한 기운을 발하는 반지"] = {
213821,
},
["거대한 비명"] = {
213822,
241876,
},
["게걸스러운 턱뼈"] = {
213823,
},
["희미한 의식 진"] = {
213837,
237784,
},
["위습의 은총"] = {
213838,
},
["광휘의 불꽃"] = {
213840,
1254661,
1254663,
1262418,
1283429,
},
["보조무기 들기"] = {
213845,
},
["보조무기 발사"] = {
213848,
},
["위습 경호원"] = {
213849,
},
["잔혹한 씹기"] = {
213851,
213856,
},
["냉기 마법부여"] = {
225729,
409686,
},
["화염 마법부여"] = {
225726,
409683,
},
["처치 점수: 집중하기"] = {
213880,
},
["카이르토스 최종 장식 단계"] = {
213881,
},
["시험용 화염구"] = {
213892,
},
["힘 방출"] = {
400852,
400853,
},
["아샤메인의 몰락지에 오신 것을 환영합니다"] = {
213906,
},
["굳은 결의"] = {
213907,
213908,
214374,
214376,
216424,
},
["망령/밴시 소환"] = {
213912,
},
["반발"] = {
213915,
},
["기억 적용 상호작용 쉐이더"] = {
213917,
},
["기사 되살리기 냉기의 오라"] = {
213919,
213920,
},
["위험에 처한 성소 - 포기"] = {
213922,
},
["Immortal Soul: Illidan Client-Side Scene - Altruis"] = {
213923,
},
["포식자의 송곳니 악마 반응 오라"] = {
213925,
},
["기사 되살리기 - 오라"] = {
213932,
215201,
217693,
220847,
},
["작살 휩쓸기"] = {
213933,
},
["로즈 워터와이즈 소환"] = {
213937,
214307,
},
["칠흑송곳니와 함께 이동"] = {
213939,
213940,
213968,
214609,
},
["말머리 도입부 (달내림 아래 무엇이 있을까)"] = {
213941,
},
["로즈 워터와이즈 소환 멈추기 오라"] = {
213943,
226404,
},
["팔라나아르로 이동"] = {
213944,
213945,
},
["코린 소환"] = {
213948,
},
["일반 트리거 20"] = {
213949,
},
["코린 추적자"] = {
213950,
},
["일반 트리거 21"] = {
213952,
},
["코린 추적자 제거"] = {
213953,
},
["쟁반 들기"] = {
213954,
312791,
},
["Q:42430 시작"] = {
213957,
},
["식사 중인 검은늑대"] = {
213961,
},
["발악의 일격"] = {
213962,
265754,
271768,
},
["Millhouse Summon Conversation"] = {
213964,
},
["밀하우스 마나스톰 소환"] = {
213966,
},
["밀하우스 마나스톰이 가까이에 있음"] = {
213967,
},
["유령 암살자"] = {
213986,
216883,
},
["비틀거리는 쇄도"] = {
213988,
},
["망가진 스위치"] = {
213989,
213996,
},
["조각 꿰뚫기"] = {
213990,
},
["문 강타"] = {
213997,
291852,
},
["까마귀 강하"] = {
214001,
214002,
},
["불장난"] = {
214004,
214005,
214006,
369846,
405874,
},
["오싹한 밤"] = {
214023,
214024,
},
["냄새의 흔적"] = {
214025,
214026,
},
["마력 집착"] = {
214029,
},
["희미한 마법"] = {
214030,
},
["얼음 왕국의 은총 v2"] = {
214031,
},
["폭발성 마나"] = {
474512,
1223001,
1223002,
},
["처치 점수: 다이오 도전 승리"] = {
214059,
},
["물고기 운반 중"] = {
214064,
},
["악몽 창조"] = {
214065,
},
["알루네스 충전 속삭임 30분 타이머"] = {
214074,
},
["비전 마력 보호막 오라"] = {
214075,
},
["알루네스 충전 속삭임"] = {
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
["장면: 달내림 도입부"] = {
214097,
},
["알루네스 충전 소환"] = {
214098,
},
["파로나아르로 날아가기"] = {
214099,
},
["갈고리 총 시각효과"] = {
214101,
},
["냉기 마법사 획득 시나리오 준비"] = {
214106,
},
["퀘스트 포기 - 냉기 마법사"] = {
214107,
214108,
},
["능력 위장"] = {
214111,
},
["Millhouse Artifact Vault Conversation"] = {
214113,
},
["그로그주 던지기"] = {
214117,
278702,
283125,
283138,
294902,
},
["그로그주에 흠뻑 젖음"] = {
214118,
},
["어린 비룡 소환"] = {
214119,
},
["Millhouse Artifact Vault Conversation 2"] = {
214132,
},
["통 운반 중"] = {
214133,
},
["소용돌이 폭탄"] = {
214145,
},
["무리 머스켄"] = {
214146,
},
["업그레이드 2.0 [전사] - 분노 가득 참"] = {
214148,
},
["진압 퀘스트: 달내림 저항지"] = {
214172,
214174,
},
["머스켄 이끌기"] = {
214176,
},
["Scene: Moonfall Outro OLD"] = {
214188,
},
["달내림 저항지 마무리 완료"] = {
214189,
},
["횃불 빛"] = {
214190,
},
["허수아비 시험용 주문"] = {
214192,
},
["계곡방랑자 전환 수호자 오라"] = {
214193,
},
["어둠의 화관"] = {
314536,
314569,
},
["빛 방출"] = {
220881,
},
["법의 통치"] = {
1249271,
1327766,
},
["삼위일체"] = {
214205,
},
["에텔 워터와이즈 대기 반복"] = {
214207,
},
["에텔 워터와이즈 이동 반복"] = {
214211,
225676,
},
["고문관 소환 01 (하급 임프)"] = {
214214,
},
["고문관 소환 02 (하급 임프)"] = {
214215,
},
["고문관 소환 03 (하급 임프)"] = {
214217,
},
["고문관 소환 04 (하급 임프)"] = {
214218,
},
["고문관 소환 (사티로스 우두머리)"] = {
214219,
},
["밤샘의 보호"] = {
214221,
},
["약자 먹어치우기"] = {
214229,
},
["곡선 칼날"] = {
262907,
262926,
},
["VO 트리거"] = {
214234,
},
["양동이 환영"] = {
214242,
},
["Immortal Soul: Illidan Client-Side Scene - Kayn"] = {
214243,
},
["거대한 의식 수호물"] = {
214246,
},
["지옥 감쇠 수호물 활성화"] = {
214247,
},
["알하아라 소환 대화"] = {
214250,
},
["알하아라 영혼 발동"] = {
214258,
},
["영혼 확장"] = {
214261,
},
["사악한 처형"] = {
214270,
},
["사악한 유혹"] = {
214271,
},
["무지 춤"] = {
214272,
},
["생성 중"] = {
214277,
214283,
355066,
355080,
355082,
1272745,
},
["작은 기름 웅덩이"] = {
214280,
214281,
},
["일리다리의 지도자: 일리다리 경례"] = {
214282,
},
["에텔 워터와이즈 서 있기 반복"] = {
214285,
},
["Conversation: Signal Flare"] = {
214287,
},
["회수한 무기 장착"] = {
214290,
},
["알하아라가 바다수염 부활시킴"] = {
214291,
},
["할머니 도착"] = {
214293,
},
["악마의 구속"] = {
217480,
},
["분출하는 어둠"] = {
260465,
260504,
1214634,
1214638,
},
["Millhouse Random Conversation Trigger"] = {
214306,
},
["에텔 소환 취소"] = {
214309,
},
["대화 - TH - 입구"] = {
214314,
},
["Kill Credit: Emmarel Shadewarden"] = {
214317,
},
["대화 - TH - 메마른 자 2단계"] = {
214318,
},
["잠 못 드는 바다 승리 보상 (제단 02)"] = {
214319,
},
["대화 - TH - 하나 전환 2단계"] = {
214321,
},
["시간을 달려서"] = {
214324,
},
["치명적인 기습"] = {
214328,
214339,
214346,
214348,
215215,
215219,
215253,
},
["스내글 신호"] = {
214329,
},
["해일의 홀 자리비움 오라"] = {
214330,
},
["Hunter - Mech Pet Chat"] = {
214331,
},
["악마의 차원문 시전"] = {
214332,
},
["Moose Round-Up Area Trigger Entered"] = {
214333,
214347,
},
["해일 감지"] = {
214334,
},
["Hunter - Treble Arrives"] = {
214343,
},
["수호자 신호"] = {
214344,
307794,
1248598,
1249172,
1258567,
1265597,
},
["우두머리 신호"] = {
214352,
231732,
},
["추종자: 라그느발드 드레이크본"] = {
214353,
},
["추종자: 핀나 비요른스도티르"] = {
214354,
},
["올가미 던지기"] = {
214357,
214542,
214544,
220419,
},
["사악한 올려치기"] = {
214358,
},
["지옥서리 고리"] = {
214359,
214364,
},
["올가미 발사대 테스트"] = {
214360,
},
["씨를 들고 있는 오라시스 시각효과"] = {
214362,
},
["암살 도적 획득 시나리오 준비"] = {
214363,
228927,
},
["암살자의 검"] = {
214368,
},
["비전술 비법서"] = {
214370,
},
["누구보다 빠르게 남들과는 다르게: 지옥 차원문"] = {
214378,
},
["상자 조사 중"] = {
214379,
},
["추종자: 어둠망토 스베르간"] = {
214381,
},
["추종자: 하임달"] = {
214382,
},
["추종자: 무쇠 드워프"] = {
214383,
},
["추종자: 왕 이미론"] = {
214384,
},
["추종자: 토림"] = {
214385,
},
["추종자: 호디르"] = {
214386,
},
["에레다르 순간이동으로 나가기"] = {
214390,
},
["녹아들기"] = {
214391,
345716,
},
["무기력 시선"] = {
214401,
},
["계곡방랑자 수호자 오라"] = {
214393,
},
["바다수염 부활"] = {
214395,
},
["대화 - TH - 폐허 입구"] = {
214398,
},
["바르고스 순간이동으로 나가기"] = {
214400,
},
["스텔라고사 수호자 + 장면 오라"] = {
214402,
},
["마그테리돈의 힘"] = {
214404,
},
["대화 - TH - 도약 종료"] = {
214405,
},
["계곡방랑자 수호자 소환"] = {
214406,
},
["소환 유지: 계곡방랑자 수호자"] = {
214407,
},
["천둥의 도약"] = {
214408,
214409,
},
["가득 찬 맥주통"] = {
214428,
},
["대화 - 메릴에게 도착"] = {
214432,
},
["라덴의 주먹 자리비움 오라"] = {
214438,
},
["폭풍의 수호자"] = {
214440,
},
["악마의 차원문 소환"] = {
214442,
},
["대화 - TH - 문 안내 2단계"] = {
214446,
},
["요동치는 뿔"] = {
214448,
214453,
},
["휘감는 악몽"] = {
214460,
214462,
214463,
},
["애달픈 짐승"] = {
214461,
},
["대화 - 알로디 대화 - 개 - JMC"] = {
214465,
},
["대화 - 알로디 대화 - 위쪽 지역 - JMC"] = {
214466,
},
["대화 - 알로디 대화 - 절벽 - JMC"] = {
214467,
},
["질풍에 휩쓸린 길 걷기"] = {
214468,
},
["맹렬한 폭풍 신호"] = {
214470,
},
["육중한 발구름"] = {
214472,
214541,
395936,
412283,
412614,
},
["대화 - TH - 거미 구역 입장 5단계"] = {
214474,
},
["불타는 올가미"] = {
214476,
220467,
},
["충전 (시간 증가, DNT)"] = {
214487,
},
["악몽 삼키기"] = {
214488,
214490,
},
["악몽 영혼"] = {
214497,
},
["대화 - 우두머리 처치"] = {
214498,
},
["Kill Credit: Unseen Protection"] = {
214504,
},
["메아리치는 별"] = {
214508,
214519,
},
["에본혼 신호"] = {
214509,
},
["악마의 투명화"] = {
214510,
},
["방벽 제거"] = {
214512,
220011,
334801,
1218640,
1235643,
1235644,
1288959,
},
["붉은 달"] = {
214513,
214518,
214520,
214521,
214523,
},
["하늘의 노여움"] = {
214514,
},
["지혜의 안개"] = {
214516,
},
["핀리의 의복"] = {
214517,
},
["악몽의 창"] = {
214529,
},
["누구보다 빠르게 남들과는 다르게: 상자 폭발"] = {
214531,
},
["Confrontation at the Black Temple: Teleport to the Black Temple Scenario - Altruis Version"] = {
214536,
},
["올가미 발사대 소환"] = {
214537,
214538,
219123,
},
["대화 - 알로디 대화 - 시나리오로 비행 - JMC"] = {
214546,
},
["바위 쐐기"] = {
214552,
448870,
448877,
448882,
},
["올가미 퀘스트 포기"] = {
214554,
},
["귀공견 소환"] = {
214555,
},
["귀공견이 가까이에 있음"] = {
214556,
},
["코린 호위 전투 신호"] = {
214558,
},
["오라 소환 취소"] = {
214562,
},
["Hunter - Rush Arrives"] = {
214563,
},
["코린 소환 해제"] = {
214568,
},
["룬뿔소 선동"] = {
214580,
214590,
},
["버스토크 사로잡기"] = {
214585,
},
["취소/완료 장면 - 버스토크 사로잡기"] = {
214586,
},
["얼어붙은 갑옷"] = {
289400,
},
["비전 집중 - 점수 시나리오"] = {
214592,
},
["의식 1 레벨"] = {
214595,
},
["영토 돌진"] = {
214596,
214597,
},
["물고기 통 던지기"] = {
214598,
},
["의식 2 레벨"] = {
214600,
},
["의식 3 레벨"] = {
214602,
},
["쇠스랑"] = {
214603,
},
["공허의 강화"] = {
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
["거대한 의식 주문 막대"] = {
214607,
},
["부서진 해변 전 하늘상자"] = {
214608,
226036,
},
["짜증나!"] = {
214613,
275370,
455062,
},
["비전 마력 덫"] = {
214615,
254084,
},
["꿈결 정수"] = {
214616,
214623,
424666,
},
["잠든 추적자"] = {
214617,
},
["더해가는 부패"] = {
214618,
},
["비전 마력 덫 룬"] = {
214619,
},
["전쟁군주의 인내"] = {
214624,
},
["암흑불길 폭발"] = {
1257799,
},
["부서지는 화살"] = {
214629,
},
["비전 마력 덫 오라"] = {
214630,
},
["문양 버그"] = {
214635,
},
["올가미 발사대 의자"] = {
214639,
},
["이아드레스 소환 해제"] = {
214640,
},
["검은 사원으로 가는 관문 소환"] = {
214642,
},
["전쟁군주의 탈진"] = {
214648,
},
["귀공견 수호자"] = {
214650,
},
["얼음의 한기"] = {
214664,
},
["말뚝 박는 중"] = {
214669,
},
["작은 북"] = {
214674,
},
["면도날 이빨"] = {
214675,
214676,
258798,
},
["미치광이 변신 붉은 하수인 호출 02"] = {
214678,
},
["미치광이 변신 붉은 하수인 호출 03"] = {
214679,
},
["미치광이 변신 붉은 하수인 호출 04"] = {
214680,
},
["미치광이 변신 붉은 하수인 호출 05"] = {
214681,
},
["연막 위장"] = {
214682,
},
["카드가 수호자"] = {
214684,
},
["부서질 듯한 철갑"] = {
214691,
},
["공명하는 판"] = {
214693,
214698,
},
["지옥 매복 차원문"] = {
214695,
},
["비전 열쇠"] = {
214696,
366834,
},
["줍기"] = {
214697,
405056,
},
["지옥 차원문 도착 폭발"] = {
214699,
},
["지옥 차원문 폭발"] = {
214701,
},
["열쇠 떨어뜨리기"] = {
214702,
},
["악몽 작렬 구원자"] = {
214706,
},
["고대 씨앗"] = {
214708,
1257875,
1257906,
1276152,
},
["반드로스 정신집중 시각 효과"] = {
214709,
},
["지옥 움켜잡기와 순간이동"] = {
214730,
214751,
},
["아샤메인의 송곳니 - 포기"] = {
214722,
214724,
214727,
},
["유물 파괴: 아샤메인의 송곳니"] = {
214725,
},
["나룻배 탑승"] = {
214728,
268925,
271618,
},
["대화 - 지옥 매복"] = {
214729,
},
["검은 날개의 시야"] = {
214733,
},
["분쇄의 송곳니"] = {
214736,
},
["마법사 발견"] = {
214741,
},
["헬브린의 무한한 징표"] = {
214742,
},
["떠오르는 별"] = {
388849,
},
["우두머리 드러내기 장면: 냉기 마법사"] = {
214758,
},
["북 소환"] = {
214759,
},
["자신을 북 단계로 설정"] = {
214760,
},
["취소/완료 장면 - 냉기 마법사 우두머리 드러내기"] = {
214762,
},
["고서 더미 생성"] = {
214763,
},
["고급 식기류 생성"] = {
214764,
},
["탈리스라의 로브 생성"] = {
214765,
},
["두루마리 수집"] = {
214767,
267240,
},
["Phase: \"An Ancient Secret\" Criteria Complete"] = {
214768,
},
["Millhouse Guardian Removal"] = {
214770,
},
["북 소환을 위협 목록에 추가"] = {
214772,
},
["대화 - 지팡이 분실"] = {
214773,
},
["학카르 등장"] = {
214774,
},
["서리 예보"] = {
214776,
},
["순간이동: 에레다르 세계 이탈"] = {
214778,
},
["대화 - 에레다르 세계 나가기"] = {
214780,
},
["거미 알 부화"] = {
214781,
266139,
},
["임시 오라 취소"] = {
214783,
},
["수락 대화"] = {
214784,
219986,
},
["드레스 대화"] = {
214785,
},
["고서 대화"] = {
214786,
},
["새끼 생성"] = {
214787,
214792,
470366,
470368,
},
["두루마리 대화"] = {
214788,
},
["커틀라스 베기"] = {
214794,
269996,
274957,
277300,
},
["혼돈의 전투검"] = {
214795,
},
["잉그바르의 포효"] = {
214802,
},
["스발라의 울부짖음"] = {
214803,
},
["팔라도라 신호 장치 활성화"] = {
214805,
},
["앵거보다의 진혼곡"] = {
214807,
},
["불꽃조랑말 XL"] = {
214813,
},
["무릎 꿇은 채 정신 집중"] = {
214819,
},
["지옥 정신 집중 중"] = {
214820,
215282,
},
["대화 완료"] = {
214822,
217774,
218316,
218318,
227830,
227836,
},
["신비한 초월"] = {
214824,
},
["제레미의 시험 지역 트리거"] = {
214833,
},
["Confrontation at the Black Temple: Step 01 Completed Conversation - Part 1"] = {
214835,
},
["타오르는 속박"] = {
214873,
},
["옭아매는 안개"] = {
214878,
225797,
},
["인격 전이"] = {
214880,
215065,
},
["비활성화된 피조물"] = {
214881,
},
["이중 인격"] = {
214882,
215066,
238059,
316528,
316529,
316536,
316600,
},
["Confrontation at the Black Temple: Malevolence's Door Beam"] = {
214885,
},
["Confrontation at the Black Temple: Eye Beam [Male]"] = {
214886,
},
["Confrontation at the Black Temple: Akama Captures the Illidari"] = {
214888,
},
["지옥 망치호로 가는 관문 소환"] = {
214890,
},
["Confrontation at the Black Temple: Teleport to the Fel Hammer"] = {
214891,
},
["탈키엘의 대화 - 공포사냥개"] = {
214902,
228747,
},
["굶주린 아귀"] = {
214903,
273254,
273255,
},
["영혼갉이"] = {
214904,
},
["살점소각자"] = {
214906,
},
["탈키엘의 대화 - 공포사냥개 차단"] = {
214908,
228746,
},
["영혼 탐닉자"] = {
214909,
},
["골드린의 격노"] = {
214910,
},
["첫 번째 송곳니"] = {
214911,
},
["우르속의 결속"] = {
214912,
},
["만개하는 그하니르"] = {
214913,
},
["바람질주 화살"] = {
214915,
},
["야생 신의 목소리"] = {
214916,
},
["강화된 마법단검"] = {
214918,
},
["마력의 혼"] = {
214919,
},
["방랑자의 강인함"] = {
214920,
},
["풍운의 일격"] = {
214922,
},
["은빛 손길"] = {
214923,
},
["부동의 빛"] = {
214924,
},
["금단의 불꽃"] = {
214925,
},
["어두운 속삭임"] = {
214927,
},
["시해자의 치밀함"] = {
214928,
},
["저주받은 강철"] = {
214929,
},
["군단칼날"] = {
214930,
},
["폭풍수호자의 힘"] = {
214931,
},
["대지를 가르는 강타"] = {
214932,
},
["해일의 흐름"] = {
214933,
382039,
},
["탈키엘의 잔존하는 힘"] = {
214935,
},
["불굴의 강철"] = {
214937,
},
["불굴의 보루"] = {
214939,
},
["지옥의 손아귀"] = {
214940,
235784,
},
["탈키엘의 대화 - 공포사냥개 소환"] = {
214941,
228745,
},
["멜리스 드러내기"] = {
214942,
},
["탈키엘의 대화 - 악마 지배"] = {
214944,
},
["탈키엘의 대화 - 악마 지배 차단"] = {
214945,
},
["탈키엘의 대화 - 악마 지배 소환"] = {
214946,
},
["탈키엘의 대화 - 킬로그의 눈"] = {
214947,
},
["탈키엘의 대화 - 킬로그의 눈 차단"] = {
214948,
},
["탈키엘의 대화 - 킬로그의 눈 소환"] = {
214949,
},
["탈키엘의 대화 - 악마의 관문 차단"] = {
214950,
},
["탈키엘의 대화 - 악마의 관문"] = {
214951,
},
["탈키엘의 대화 - 악마의 관문 소환"] = {
214952,
},
["스베르간의 분노"] = {
214954,
},
["전투 추적자"] = {
214955,
},
["적대적인 경비병"] = {
214959,
},
["처치 점수: 에비시안 회상"] = {
214960,
},
["피해 감소 투명화"] = {
214963,
},
["죽음의 기사 암흑 집중"] = {
214973,
},
["죽음의 기사 광선"] = {
214978,
227814,
231506,
},
["추종자: 대마법사 칼렉"] = {
214986,
},
["변장 취소"] = {
214987,
392120,
},
["생명체 섭취"] = {
214999,
215000,
215018,
},
["감시관 올빼미"] = {
214994,
},
["피투성이 앞발"] = {
214995,
},
["용사: 아카마"] = {
215001,
},
["탈키엘의 대화 - 소환 의식 차단"] = {
215002,
},
["탈키엘의 대화 - 소환 의식 소환"] = {
215003,
},
["탈키엘의 대화 - 소환 의식"] = {
215004,
},
["Conversation - Vrykul Missing"] = {
215006,
},
["지옥사냥개 가두기"] = {
215007,
215010,
},
["추종자: 대마법사 모데라"] = {
215009,
},
["냉기 마법사 퀘스트 완료"] = {
215019,
215095,
215520,
},
["저며내기"] = {
215025,
},
["악마 환영 생성 장식"] = {
215026,
},
["비활성화된 피조물 얼리기"] = {
215039,
},
["머무는 굶주림"] = {
215041,
215059,
215063,
},
["모형 고기 시전"] = {
215044,
},
["끈질긴 회로"] = {
215045,
},
["전체 비전 주문"] = {
215046,
},
["마력 오라 상태 01"] = {
215048,
},
["분쇄의 갈퀴 발톱"] = {
215056,
},
["바위 들기"] = {
215060,
322718,
},
["무쇠 발톱"] = {
215061,
},
["고깃덩이 소환"] = {
215067,
},
["타크테리트릭스의 명령"] = {
215069,
},
["시작 - 냄새의 흔적"] = {
215071,
},
["분노 정화"] = {
215072,
},
["후반 - 냄새의 흔적"] = {
215080,
},
["허수아비 돌진"] = {
215082,
},
["회피 도약"] = {
215084,
},
["대화: 노겐포저"] = {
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
["암사슴 운반"] = {
215087,
},
["통통한 허벅지 고기 먹기"] = {
215088,
},
["운명을 바꾸는 자"] = {
215157,
},
["실험"] = {
215093,
},
["나젠투스의 척추뼈"] = {
227201,
227203,
},
["순간이동: 알로디의 금고 이탈"] = {
215097,
},
["퀘스트 완료: 계곡방랑자의 짐"] = {
215108,
},
["국왕 시해자"] = {
215113,
215114,
215115,
},
["용사: 아카마의 망령"] = {
215116,
},
["용사: 모군주 말레볼런스"] = {
215117,
},
["강력 회복 소리"] = {
215121,
},
["강력 방어 소리"] = {
215122,
},
["강력 치명타 및 극대화 소리"] = {
215123,
},
["강력 무기 막기 소리"] = {
215124,
},
["용사: 고뇌의 알트루이스"] = {
215129,
},
["용사: 카인 선퓨리"] = {
215133,
},
["[DNT]Holding Pearl"] = {
215135,
},
["고운 모래 주기"] = {
215136,
},
["용사: 아샤 레이븐송"] = {
215138,
},
["긴 정신 집중"] = {
215141,
},
["신 달라란으로 이동"] = {
215144,
},
["장식 - 무릎 꿇은 채 읽기"] = {
215145,
},
["용사: 코르바스 블러드쏜"] = {
215148,
},
["앉아서 마시기"] = {
215150,
260152,
},
["추종자: 밀하우스 마나스톰"] = {
215152,
},
["씨를 가지고 중심지에 도착"] = {
215153,
},
["지맥벌레 미끼"] = {
215154,
},
["멀록 던지기"] = {
215156,
215161,
295723,
388563,
388572,
},
["추종자: 비전 정령"] = {
215164,
},
["덩어리에 맞음"] = {
215166,
},
["고깃덩이가 있는 엉성한 피 웅덩이"] = {
215167,
},
["추종자: 라반드위르"] = {
215168,
},
["추종자: 이사라 베릭스"] = {
215171,
},
["제레미의 시험용 문양"] = {
215180,
},
["화염 구덩이"] = {
215183,
},
["아옳옳아옳!"] = {
215186,
223412,
},
["물고기 손질 - 시각 효과"] = {
215190,
},
["이상한 보석"] = {
227164,
},
["변환 거미줄"] = {
215197,
215198,
},
["서리룬 두루마리"] = {
215199,
},
["치료를 부탁해"] = {
215211,
255806,
369407,
},
["악마의 지속력"] = {
215223,
},
["하늘빛 무기 상자"] = {
215229,
},
["악몽의 격노"] = {
215233,
215234,
},
["전복"] = {
215237,
},
["불꽃룬 두루마리"] = {
215239,
},
["Kill Credit: Blacksmith Kyriel"] = {
215242,
},
["NPC와 대화"] = {
215243,
},
["지맥룬 두루마리"] = {
215244,
},
["자동 청소로봇"] = {
215245,
215252,
},
["대모 샤라즈의 유혹"] = {
215250,
},
["크기 증가 -40%"] = {
215251,
},
["영혼 시야 덮어쓰기"] = {
215254,
},
["Confrontation at the Black Temple: Step 01 Completed Conversation - Part 2"] = {
215255,
},
["빛을 부르는 중..."] = {
215258,
},
["Confrontation at the Black Temple: Teleport Visual"] = {
215261,
},
["지역 이동 경로 이미 획득"] = {
215269,
},
["임프의 소각"] = {
215273,
},
["조준경"] = {
215274,
},
["혼돈의 균열"] = {
215276,
219117,
246887,
246898,
302256,
350394,
354642,
354849,
354867,
354887,
394243,
447444,
450193,
459314,
},
["단서 받음"] = {
215281,
},
["AI Cast - Forbidden Tome"] = {
215295,
},
["철창 속 재대결"] = {
215299,
215321,
},
["수정구"] = {
215301,
},
["금단의 고서 오라 취소"] = {
215304,
},
["AI Cast - Felblaze Oil"] = {
215308,
},
["강화된 감각"] = {
215313,
},
["돌진하는 바람"] = {
313425,
313430,
},
["수정 허수아비 오라 1"] = {
215316,
},
["수정 허수아비 오라 2"] = {
215325,
},
["수정 허수아비 오라 3"] = {
215326,
},
["수정 허수아비 오라 4"] = {
215327,
},
["수정 허수아비 오라 5"] = {
215328,
},
["좌표"] = {
215333,
},
["위험해 보이는 창"] = {
215337,
215342,
215346,
},
["들기"] = {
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
348492,
348493,
349292,
356345,
356349,
356350,
370480,
377924,
384768,
386739,
386777,
387177,
387435,
387794,
388711,
405471,
405911,
405947,
411996,
468174,
1268667,
1299250,
},
["AI Cast - Vrykul Spear"] = {
215339,
},
["Confrontation at the Black Temple: Eye Beam [Female]"] = {
215343,
},
["Confrontation at the Black Temple: Caught Visual"] = {
215344,
},
["기억 저편의 히포그리프 소환"] = {
215345,
},
["번개 찌르기"] = {
215348,
215349,
},
["AI Cast - Plate of Leftovers"] = {
215356,
},
["먹는 중"] = {
215357,
217242,
255474,
255477,
255481,
255778,
255779,
255859,
256394,
263160,
263834,
265362,
267585,
267840,
269655,
270678,
272045,
274636,
274639,
295751,
311325,
315112,
333793,
344208,
405450,
411802,
411803,
416237,
427853,
427856,
444653,
1309724,
},
["보호막 무효화"] = {
215359,
230934,
},
["뼈 소환"] = {
215363,
},
["강력 할퀴기"] = {
215364,
},
["타우르슨의 힘"] = {
215366,
215367,
},
["악마의 진보: 로라무스의 이야기 대화"] = {
215368,
},
["타우르슨의 주먹!"] = {
215373,
},
["아귀는 먹어야 한다"] = {
215377,
},
["원소의 무기"] = {
215381,
},
["포로 신호"] = {
215384,
},
["방어구 연마"] = {
215387,
},
["탄 소환"] = {
215389,
},
["에스티나 소환"] = {
215392,
},
["하급 영혼 파편"] = {
215393,
},
["차가운 맹타"] = {
215394,
},
["추적의 대가"] = {
215403,
},
["영혼의 괴성"] = {
215445,
215447,
215487,
},
["Confrontation at the Black Temple: Teleport to the Black Temple Scenario - Kayn Version"] = {
215411,
},
["마법부여 시작"] = {
215417,
},
["Confrontation at the Black Temple: Summon Shade of Akama"] = {
215422,
},
["Boost 2.0 [Priest|Disc] - Advanced Combat B - Watcher"] = {
215423,
},
["Boost 2.0 [Priest|Disc] - Advanced Combat A - Watcher"] = {
215424,
},
["가로나 소환"] = {
215426,
},
["기압 소용돌이"] = {
215431,
215434,
},
["대류"] = {
215440,
215441,
372083,
416715,
},
["괴저 맹독"] = {
215449,
215451,
215452,
215459,
215469,
218831,
331192,
358012,
},
["추종자: 이벨린"] = {
215453,
},
["마나주 잔 소환"] = {
215462,
},
["수라마르 - 라일레스 성 도입부 장면 - JSB"] = {
215465,
},
["암흑 방출"] = {
242475,
249994,
358241,
474107,
1290434,
},
["수라마르 도착 도입부"] = {
215470,
},
["칠흑한기 퀘스트 점수 설정"] = {
215477,
},
["베레네 소환"] = {
215481,
},
["AI Cast - Empyrean Society Brazier"] = {
215483,
},
["뿔 일격"] = {
215488,
},
["유령 같은 얼굴"] = {
215491,
},
["매달림"] = {
215504,
},
["새끼 땅거미 소환"] = {
215505,
215507,
215508,
},
["AI Cast - Vargoth's Retreat Doughnut"] = {
215522,
},
["AI Cast - Vargoth's Retreat Crystal Ball"] = {
215524,
},
["AI Cast - Vargoth's Retreat Scroll"] = {
215526,
},
["AI Cast - Vargoth's Retreat Journal"] = {
215529,
},
["핀 소환 해제"] = {
215531,
},
["핀 소환"] = {
215532,
},
["중증 외상"] = {
215537,
215538,
},
["냉기 마법사 외의 캐릭터 퀘스트 점수 설정"] = {
215539,
},
["오라: 칼렉 제거"] = {
215540,
},
["핀 신호 - 오른쪽 더미"] = {
215541,
},
["핀 신호 - 틀린 고치"] = {
215542,
},
["핀 신호 - 맞는 고치"] = {
215543,
},
["Kill Credit: Mrgls of Endearment"] = {
215544,
},
["리아나 보호: 참여 오라"] = {
215548,
},
["Kill Credit: Protect Lyana"] = {
215549,
},
["이벤트 종료"] = {
215554,
1230112,
},
["마법부여된 하늘빛 무기 상자"] = {
215561,
},
["아서스 신호"] = {
215563,
},
["유유상종"] = {
215564,
425109,
},
["가짜 황천 하늘상자"] = {
215565,
233573,
},
["파쇄추"] = {
215569,
215570,
},
["내면의 분노"] = {
215573,
422033,
},
["이벤트 보내기: 파상 공격 1"] = {
215575,
},
["이벤트 보내기: 파상 공격 2"] = {
215578,
},
["이벤트 보내기: 파상 공격 3"] = {
215580,
},
["고동치는 알"] = {
215581,
},
["Malace in Vrykul Land: Alliance - Unlearned Taxi Dalaran --> Valdisdall"] = {
215595,
},
["Malace in Vrykul Land: Horde - Unlearned Taxi Dalaran --> Valdisdall"] = {
215597,
},
["환영: 없음"] = {
215600,
},
["박쥐 유령 시각효과"] = {
215605,
},
["Legion Expansion Started Tracking Quest"] = {
215608,
},
["유령 화로"] = {
215620,
},
["불꽃 점화"] = {
215625,
},
["뼈 끓이기"] = {
215633,
215708,
},
["꿰뚫림 시각효과"] = {
215635,
},
["Kill Credit: Close Legion Portal"] = {
215642,
},
["경비병 소환 (전투)"] = {
215651,
},
["고결의 방패"] = {
215652,
},
["불안정한 정령 소환 허수아비 주문"] = {
215665,
},
["수라마르 도입부 개인 위상 미리 읽어오기"] = {
215671,
},
["증강 생성 - 병력 - 흑마법사 - 날뛰는 임프 무리"] = {
215673,
},
["병력 생산 - 임프 - 날뛰는 임프 무리"] = {
215674,
},
["퀘스트 포기: 탈리스라의 흔적"] = {
215675,
},
["핀 신호 - 고치 열기"] = {
215682,
},
["Conversation - God-King Scene"] = {
215685,
216972,
},
["불안정한 정령 소환"] = {
215691,
},
["바다 가르기"] = {
215697,
},
["Kill Credit: Archmage Khadgar"] = {
215704,
},
["증강 생성 - 병력 - 흑마법사 - 지옥 격노수호병 악마"] = {
215718,
},
["병력 생산 - 지옥 격노수호병 악마"] = {
215719,
},
["내장 가르기"] = {
215721,
},
["엘린나 걸으며 대화"] = {
215722,
},
["우서의 늑대인간 공물"] = {
215726,
},
["우서의 판다렌 공물"] = {
215728,
},
["무릎 꿇고 절하기"] = {
215731,
},
["장면: 달내림 마무리"] = {
215733,
},
["그롬의 고블린 공물"] = {
215734,
},
["그롬의 판다렌 공물"] = {
215735,
},
["지옥 눈"] = {
215737,
231985,
233560,
233677,
236261,
},
["고뇌의 비명"] = {
1243811,
1243813,
1243819,
1255898,
},
["악마 드러내기"] = {
215743,
},
["칼날 연마"] = {
215744,
1258357,
1258405,
},
["서펜트릭스의 새끼"] = {
215750,
},
["무력화 사격"] = {
215755,
215756,
},
["폭탄 폭파하기"] = {
215759,
},
["지옥 파열 보조 주문 02"] = {
215764,
},
["빛의 불꽃"] = {
215768,
220880,
355851,
356084,
},
["Strange Bedfellows: Spawn Lochaber Spacer Aura & Malace Met Kill Credit"] = {
215770,
},
["오라: 바르고스 구출"] = {
215772,
},
["악마사냥꾼 연맹 전당으로 순간이동"] = {
215782,
232170,
},
["죽음의 기사 연맹 전당으로 순간이동"] = {
215783,
},
["드루이드 연맹 전당으로 순간이동"] = {
215784,
},
["사냥꾼 연맹 전당으로 순간이동"] = {
215786,
},
["마법사 연맹 전당으로 순간이동"] = {
215787,
},
["수도사 연맹 전당으로 순간이동"] = {
215788,
},
["성기사 연맹 전당으로 순간이동"] = {
215789,
},
["사제 연맹 전당으로 순간이동"] = {
215790,
},
["도적 연맹 전당으로 순간이동"] = {
215791,
},
["아제로스의 심장으로 순간이동"] = {
215792,
},
["흑마법사 연맹 전당으로 순간이동"] = {
215793,
},
["전사 연맹 전당으로 순간이동"] = {
215794,
},
["화염의 아귀"] = {
215796,
},
["격한 포옹"] = {
215799,
},
["임프"] = {
215809,
215812,
215814,
},
["지옥수호병 악마"] = {
215822,
215824,
215826,
},
["지옥 격노수호병 악마"] = {
215827,
215828,
215829,
},
["암흑의 수확 수행사제"] = {
215832,
215833,
215834,
},
["이야기의 끝 퀘스트 점수 설정"] = {
215838,
},
["Zone Support - All Zones / Building Activation Manager"] = {
215843,
},
["지옥의 마귀"] = {
215847,
},
["여섯 영혼의 가방"] = {
215850,
218837,
},
["베시르 타기 취소"] = {
215851,
},
["진실의 탐구자"] = {
215854,
215903,
215907,
215951,
227259,
},
["이벤트: 플레이어가 바르고스에게"] = {
215862,
},
["오라: 바르고스 신호 플레이어"] = {
215863,
},
["솟구치는 파도"] = {
287519,
371425,
1283142,
1283343,
1283349,
1283350,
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
["영구 죽은 척하기 (불탐 v2)"] = {
215899,
},
["광포한 지구력"] = {
215911,
},
["탄로의 메아리"] = {
215912,
},
["Conversation - Vethir Flavor"] = {
215914,
},
["진실의 수호자 지역 트리거"] = {
215919,
227258,
364956,
},
["오리크 트루하트 보기"] = {
215922,
215924,
},
["트래바드 보기"] = {
215926,
215927,
},
["굶주린 돌진"] = {
215928,
215931,
266935,
304204,
304206,
318370,
318371,
467105,
467106,
},
["에프리나 보기"] = {
215930,
215932,
},
["타후 보기"] = {
215933,
215934,
},
["마법봉 불꽃"] = {
215937,
},
["장식 - 신성의 반짝임"] = {
215939,
},
["마법봉 불꽃 수호자 오라"] = {
215947,
},
["소환: 마법봉 불꽃 1"] = {
215948,
},
["소환: 마법봉 불꽃 2"] = {
215953,
},
["소환: 마법봉 불꽃 3"] = {
215954,
},
["발라리아르의 길"] = {
215964,
215965,
216010,
216011,
216012,
216013,
216014,
216015,
},
["이중 광선"] = {
215961,
},
["도취됨"] = {
215966,
234268,
},
["Boost 2.0 [Mage|Frost] - Frost Nova Refunder"] = {
215968,
},
["맹렬한 혈기폭발"] = {
215975,
},
["썩어가는 악몽"] = {
215973,
},
["셀리아 지역 트리거"] = {
215981,
},
["구원자의 영혼"] = {
215982,
217941,
},
["퀸엘 지역 트리거"] = {
215983,
},
["쿠라 지역 트리거"] = {
215984,
},
["불씨 생성 안 됨"] = {
215991,
},
["마나 가시"] = {
235984,
},
["메마른 자로 변신"] = {
215994,
},
["오딘의 시선"] = {
215997,
},
["소환: 마법봉 불꽃 4"] = {
216017,
},
["멀록 아비 복장"] = {
216018,
},
["멀록 어미 복장"] = {
216021,
},
["오르비스 광선"] = {
216022,
},
["신성 방벽"] = {
216023,
249365,
262248,
281780,
400608,
428691,
441897,
},
["황천 지대"] = {
216026,
465283,
},
["신속한 추격"] = {
216028,
},
["평온의 봉우리로 통하는 차원문"] = {
216029,
312010,
},
["용사: 벨라스 돈블레이드"] = {
216031,
},
["아이템 오라"] = {
230167,
230207,
230211,
},
["고통의 울음"] = {
216044,
},
["활성화됨"] = {
216047,
266233,
266234,
266235,
},
["구비에나 소환"] = {
216056,
216057,
},
["대마법사 바르고스 소환"] = {
216060,
},
["추적자의 그림자"] = {
216068,
216069,
216070,
216091,
216103,
},
["매서운 분노"] = {
216072,
216073,
},
["안개의 쇄도"] = {
216074,
},
["형제의 흔적 퀘스트 점수 설정"] = {
216077,
},
["지역 표시기 시작 (A)"] = {
216078,
},
["대마법사 바르고스가 가까이에 있음"] = {
216080,
},
["기계 폭탄 다람쥐"] = {
216092,
216093,
320793,
},
["광란의 격돌"] = {
216088,
},
["릿신 플레임스카울"] = {
216089,
},
["영역 정리"] = {
216112,
},
["핀 신호 - 쓸모없는 더미"] = {
216119,
},
["빛 부르기"] = {
216122,
220473,
220898,
220905,
},
["죽음의 냉기"] = {
216123,
216155,
216177,
450331,
},
["피의 타락"] = {
252600,
253579,
255045,
255705,
256892,
262987,
},
["장막수색꾼"] = {
216133,
},
["깃털 춤"] = {
216198,
216205,
},
["뜨거운 본성"] = {
216152,
},
["에레다르 쌍둥이"] = {
216153,
216156,
216162,
},
["여군주 사크로래쉬"] = {
216157,
},
["대흑마법사 알리테스"] = {
216160,
},
["오라: 나이트본 영혼석 사용 가능"] = {
216166,
},
["투명화 확인"] = {
216171,
},
["지옥 박쥐 구조 탈것 소환"] = {
216174,
225306,
},
["수 희 드러내기"] = {
216179,
},
["에너지 분출"] = {
216184,
216185,
},
["고동치는 수정 소환"] = {
216193,
},
["Conversation - Vydhar Flavor"] = {
216211,
},
["정조준 오두막으로 날아가기"] = {
216213,
216216,
},
["의식 집중점"] = {
216530,
216534,
},
["힘의 인장"] = {
216228,
},
["도안: 전쟁가죽 가면 (2 등급)"] = {
216231,
},
["도안: 전쟁가죽 장갑 (2 등급)"] = {
216232,
},
["도안: 전쟁가죽 바지 (2 등급)"] = {
216233,
},
["도안: 전투결속 손장갑 (2 등급)"] = {
216234,
},
["도안: 전투결속 전쟁투구 (2 등급)"] = {
216235,
},
["도안: 전투결속 다리보호구 (2 등급)"] = {
216236,
},
["수정의 힘"] = {
216248,
216252,
},
["클라이언트 측 흔적"] = {
216258,
221806,
344517,
},
["피에 물든 바다"] = {
216263,
270547,
276431,
276433,
279893,
279895,
297927,
297942,
},
["심오한 사색"] = {
216268,
},
["허용의 오라"] = {
216269,
},
["거친 베기"] = {
216273,
225466,
255931,
390864,
},
["수많은 자가 쓰러지리니"] = {
216274,
},
["Conversation: Champion Kira"] = {
216275,
},
["자갈 소환"] = {
216297,
},
["정수 쇄도"] = {
409899,
},
["나이트본 영혼석"] = {
216307,
235223,
},
["앉아서 먹기"] = {
216322,
262289,
},
["응징의 성전사"] = {
394088,
},
["감자 스튜"] = {
216334,
},
["퀘스트 초기화"] = {
216336,
241751,
},
["자연의 복수"] = {
216340,
},
["룬 장식"] = {
216341,
268207,
268210,
},
["통갈비"] = {
216354,
},
["비전 폭격"] = {
291230,
352556,
424951,
458423,
458438,
458439,
458444,
},
["물살이"] = {
216355,
},
["부서진 섬으로 떠나기 클라이언트 장면"] = {
216356,
225147,
},
["룬 아로새기기"] = {
216357,
216358,
},
["치솟는 지옥불"] = {
216359,
216369,
},
["유령 환영 장식"] = {
216360,
},
["신화 체력 분출 조율기"] = {
216362,
},
["소환 유지: 핀"] = {
216364,
},
["폭발 쇠뇌"] = {
216365,
},
["대지의 재기"] = {
216366,
},
["영원한 속박 주기적인 효과"] = {
216370,
},
["엑소다르 전투 실행기"] = {
216378,
220513,
},
["카트라나티르 장식용 광선"] = {
216381,
},
["정화하는 중"] = {
294449,
296278,
296292,
296315,
300203,
319184,
325356,
},
["통 두 개 운반"] = {
216397,
},
["어둠 정화"] = {
285677,
},
["불행"] = {
216412,
238558,
362189,
362190,
},
["비전 소멸"] = {
216414,
1295988,
},
["대화: 야리아의 외침"] = {
216415,
},
["수양 사제 주문 막대"] = {
216416,
},
["신성 사제 주문 막대"] = {
216419,
},
["불 펑"] = {
216427,
},
["통 운반 - 오른팔"] = {
216439,
},
["통 운반 - 왼팔"] = {
216440,
},
["아이트리그 소환"] = {
216443,
233790,
269222,
277385,
277386,
305920,
},
["아이트리그 오라 취소"] = {
216447,
},
["요리 접시 남성"] = {
216452,
},
["누구보다 빠르게 남들과는 다르게: 교활한 임프의 흔적"] = {
216454,
},
["짠 거품"] = {
216460,
216462,
},
["조각의 불안정성"] = {
216457,
},
["고통받는 영혼 생성"] = {
216459,
},
["미명 낚싯대"] = {
216461,
216487,
216489,
216490,
216491,
216492,
},
["조각 분열"] = {
216466,
},
["감정표현 - 손 맞잡기"] = {
216469,
},
["Conversation: Emmarel End Speech"] = {
216477,
218560,
},
["달톤 소환"] = {
216497,
},
["끝없는 공허"] = {
278442,
278473,
278477,
},
["달톤 오라 취소"] = {
216503,
},
["파괴의 파도"] = {
276984,
276985,
276986,
276988,
375385,
},
["Cosmetic - Kathra Beam State"] = {
216505,
},
["악마 해골 시각효과 시험용"] = {
216524,
},
["마지막 제의: 킬제덴 소환"] = {
216525,
},
["마지막 제의: 차원문 소환"] = {
216532,
},
["마지막 제의: 차원문 룬"] = {
216533,
},
["일반 - 지진 카메라 흔들기 - 4초 - 마술사에게만 보임"] = {
216537,
},
["장식 - 악마의 마법진 - 순간이동 시각효과 [생성]"] = {
216540,
},
["장식 - 악마의 마법진 - 순간이동 시각효과"] = {
216563,
},
["뜻밖의 방문객: 카리아과 베레디스 떠남"] = {
216609,
},
["The Invasion of Niskara: Teleport to the Niskara Scenario - Altruis Version"] = {
216677,
},
["The Invasion of Niskara: Scenario Start Client-Side Scene"] = {
216678,
},
["제어 장치 활성화"] = {
216679,
232566,
232591,
291272,
1231394,
},
["The Invasion of Niskara: Teleport to the Niskara Scenario - Kayn Version"] = {
216680,
},
["어둠의 끝"] = {
339341,
},
["얼음 수정"] = {
216696,
},
["죽은 척하고 되살아나기"] = {
216709,
},
["고통받는 영혼 소모"] = {
216714,
},
["황천의 파열"] = {
1235362,
},
["암흑의 고리"] = {
216725,
216728,
},
["여분의 힘"] = {
216746,
459275,
459276,
459282,
459320,
},
["메마른 유배자 소환"] = {
216747,
219220,
223091,
223745,
},
["메마른 광전사 소환"] = {
216750,
},
["메마른 마나전파자 소환"] = {
216752,
},
["메마른 주문선견자 소환"] = {
216753,
},
["암흑 물결"] = {
216756,
216866,
234685,
235047,
235048,
235049,
235050,
},
["에너지 축출"] = {
216765,
216766,
216770,
216771,
216772,
386077,
386338,
},
["라제르타 장식"] = {
216778,
},
["추종자: 로렌 스톰후프"] = {
216785,
},
["추종자: 렉사르"] = {
216787,
273025,
},
["추종자: 야수조련사 힐라이르"] = {
216788,
},
["추종자: 애디 피즐보그"] = {
216789,
},
["추종자: 헤멧 네싱워리"] = {
216790,
},
["추종자: 사냥꾼 블레이크"] = {
216791,
},
["시민 신호"] = {
216792,
},
["추종자: 할두런 브라이트윙"] = {
216793,
},
["핀 신호 - 집 확인"] = {
216795,
},
["광신자 집어삼키기"] = {
216797,
216826,
},
["알 도둑질"] = {
216800,
216809,
216811,
},
["대지의 수수께끼 완료"] = {
216801,
216840,
},
["사악한 도약"] = {
216808,
},
["영혼의 투영"] = {
216816,
},
["아쉴디르 갇힘"] = {
216818,
},
["대화 - H - 사울팽 비행"] = {
216838,
},
["수수께끼 완료"] = {
216839,
},
["꽃의 수수께끼 완료"] = {
216841,
216842,
},
["문 걷어차기"] = {
216844,
217035,
},
["정화의 수수께끼 완료"] = {
216845,
216846,
},
["지축붕괴 몽둥이"] = {
216847,
},
["나이트본 영혼석 지옥"] = {
216848,
},
["신성한 임무"] = {
216853,
},
["무리바퀴 집어삼키기"] = {
216854,
},
["오라: 바르고스 수호자 제거"] = {
216858,
},
["곰팡이 혼란"] = {
216859,
},
["정화의 심판"] = {
216860,
217848,
355858,
},
["Credit - Ritual Stone Destroyed"] = {
216863,
},
["에이트릴 흡수"] = {
216865,
},
["파리포식자 붙잡기"] = {
216874,
},
["대화 - A - 다나스 비행"] = {
216892,
},
["공허 시작"] = {
216900,
252489,
297330,
404172,
1221942,
1227907,
1236915,
1237943,
},
["시간 제한 피해"] = {
216902,
},
["아옳 사랑"] = {
216905,
},
["세계를 집어삼키는 힘"] = {
217039,
},
["공포의 파도"] = {
216911,
249246,
},
["7.0 Artifacts - Monk - Wyrmtounge - Carrying Grain"] = {
216921,
},
["곡물 떨어뜨리기"] = {
216922,
},
["추종자: 줄리아 셀레스트"] = {
216923,
},
["추종자: 델라스 문팽"] = {
216924,
},
["추종자: 구원자 아라토르"] = {
216925,
},
["추종자: 로스락시온"] = {
216926,
},
["The Invasion of Niskara: Fly"] = {
216927,
},
["메마른 사령관 - 대혼란 모드"] = {
216937,
},
["메마른 사령관 - 따라가기 모드"] = {
216938,
},
["나를 따르라!"] = {
216942,
},
["아수라장!"] = {
216943,
216958,
317773,
317789,
319564,
},
["Nightborne Civilian Trust [DNT]"] = {
216949,
},
["가마 의상"] = {
216951,
228113,
},
["Kill Credit: Requesting Reinforcements"] = {
216954,
},
["Kill Credit: Farstriders"] = {
216955,
},
["Kill Credit: Rexxar"] = {
216956,
},
["운반자 오른쪽 앞"] = {
216959,
},
["새끼 지옥사냥개"] = {
216962,
224201,
},
["정령 공명"] = {
216964,
216970,
1258895,
},
["보라색 에너지 바"] = {
216966,
},
["실그린 전환 수호자 오라"] = {
216971,
},
["Credit - God-King Scene"] = {
216973,
},
["Conversation: Vereesa Help"] = {
216975,
},
["Conversation - Havi's Task"] = {
216979,
},
["가마 소환"] = {
216980,
},
["춤추는 여우 오라"] = {
216982,
},
["공허의 눈동자 종료"] = {
216984,
},
["The Invasion of Niskara: Fade to Black"] = {
216986,
},
["불안정한 에너지 흡수"] = {
216998,
381574,
},
["잔혹한 질식"] = {
217002,
217007,
},
["수면 안개"] = {
217003,
217018,
249235,
249239,
354545,
356984,
},
["부활 초시계"] = {
217004,
},
["희생자"] = {
217005,
},
["지옥 붕괴"] = {
217013,
},
["카이르토스의 둥지로 순간이동"] = {
217015,
},
["증폭된 감각"] = {
217016,
},
["무뎌진 감각"] = {
217021,
},
["뿔로 들이받기"] = {
217023,
},
["화난 군중 하수인 소환"] = {
217028,
},
["망령 소멸"] = {
217038,
},
["그림자 환영"] = {
217044,
249242,
},
["파멸의 잔재"] = {
418950,
},
["Cosmetic - Kathra Explosion"] = {
217047,
},
["마나열매 밟기"] = {
217056,
217057,
217062,
},
["심판의 강타"] = {
217058,
},
["맥주통 운반"] = {
217059,
289024,
},
["도입부 하늘상자"] = {
217061,
},
["나이트본 영혼석 활성화"] = {
217063,
},
["비탄의 일격"] = {
217066,
},
["AI Cast - Empowered Runestone"] = {
217072,
},
["날벌레 수집"] = {
217074,
},
["강화된 룬석"] = {
217077,
},
["영광스러운 학살"] = {
217078,
},
["투명화 정신 집중"] = {
217084,
235739,
382195,
},
["수면 방어"] = {
217086,
},
["꿰뚫는 엄습"] = {
217091,
},
["사냥감 분석 완료"] = {
217094,
},
["허기의 분노"] = {
217095,
},
["The Invasion of Niskara: Step 01 - Summon Artillery Vehicle"] = {
217100,
},
["지옥 활력"] = {
217101,
},
["지옥 망치 대포"] = {
217102,
},
["따개비 운반"] = {
217103,
},
["The Invasion of Niskara: Step 01 - Channel at Artillery Vehicle Facing Target"] = {
217105,
},
["엄습하는 안개"] = {
217125,
},
["Cosmetic - Daze (Head Swirl, Looping)"] = {
217120,
},
["악몽 가시"] = {
217124,
},
["성전사 변신"] = {
217133,
},
["분노 전사 획득 시나리오 준비"] = {
217143,
},
["게임 시작"] = {
217144,
271446,
271585,
272999,
273000,
273001,
273002,
273003,
276200,
},
["The Invasion of Niskara: Step 01 - Legion Devastator - Fel Cannon Cast"] = {
217147,
},
["달의 활공"] = {
217155,
},
["The Invasion of Niskara: Step 01 - Legion Devastator - Fel Cannon Effect"] = {
217154,
},
["의식"] = {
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
["삐죽한 상처"] = {
217157,
311122,
313674,
},
["톱니 무기"] = {
217158,
},
["작살 사격"] = {
217160,
246286,
276198,
276252,
},
["비전 비난"] = {
217161,
},
["게임 완료"] = {
217162,
230907,
231959,
231960,
231961,
231962,
},
["꿈잎사귀의 타락"] = {
217164,
},
["사냥감 분석 완료 - 기계"] = {
217168,
},
["기계 사냥꾼"] = {
217170,
},
["메마른 자 붙잡기"] = {
217179,
220642,
220646,
220648,
},
["울라로그"] = {
217181,
},
["바람의 격류"] = {
217197,
},
["강화하지 않은 비전주 제조"] = {
217189,
223149,
},
["양조사 일더스 과일 밟기 대화 시작"] = {
217192,
},
["벽 때리기"] = {
217193,
217195,
},
["시음 중..."] = {
217194,
},
["과즙 점수"] = {
217199,
},
["비약 점수"] = {
217201,
},
["포도 밟기"] = {
217202,
},
["어둠열매 추가"] = {
217203,
},
["정화된 물 추가"] = {
217204,
},
["밤 백합 추가"] = {
217205,
},
["깨끗한 물 추가"] = {
217213,
217251,
},
["깨끗한 물 추가 - 첫 번째"] = {
217214,
},
["강렬한 단맛"] = {
217215,
},
["곡물 추가"] = {
217216,
},
["곡물 추가 - 첫 번째"] = {
217217,
},
["구린내 맥주 추가"] = {
217219,
},
["구린내 맥주 추가 - 첫 번째"] = {
217220,
},
["등불 강화"] = {
217223,
217231,
217275,
},
["바나나 추가"] = {
217224,
217296,
},
["바나나 추가 - 첫 번째"] = {
217225,
},
["아우셔!"] = {
217232,
},
["전투 도약"] = {
217233,
217234,
},
["Conversation - Helya"] = {
217241,
},
["Monkey King - General Trigger 49"] = {
217244,
},
["깨끗한 물"] = {
217245,
},
["깨끗한 물 점수"] = {
217248,
},
["실패 - 시간 만료 실패 텍스트"] = {
217252,
},
["깨끗한 수증기"] = {
217256,
},
["순간이동 - 검은돌 교각"] = {
217259,
},
["엉겅퀴잎 - 꿈잎사귀 떠받침"] = {
217268,
},
["부서진 해변 얼라이언스 입장"] = {
217273,
},
["실패 - 원숭이 왕 무작위 실패 대사 텍스트"] = {
217274,
},
["곡물"] = {
217278,
},
["곡물 점수"] = {
217280,
},
["비전주 제조 실패"] = {
217281,
},
["곡물 추가됨"] = {
217282,
},
["에틴 공격 건물"] = {
217284,
},
["구린내 맥주"] = {
217286,
},
["구린내 맥주 점수"] = {
217287,
},
["구린내 맥주 증기"] = {
217288,
},
["타사리안"] = {
217289,
},
["구린내 맥주 추가됨"] = {
217290,
},
["마르고스의 평판"] = {
217291,
219392,
},
["포도 밟기 중첩 제거"] = {
217292,
223159,
},
["바나나"] = {
217294,
},
["바나나 점수"] = {
217295,
},
["원숭이 왕의 도전 - 주"] = {
217297,
},
["이벤트 - 구아름의 이빨"] = {
217298,
},
["원숭이 왕 사부 소환"] = {
217302,
},
["구아름의 이빨"] = {
217303,
},
["추종자: 메릴 펠스톰"] = {
217305,
},
["사냥감 분석 완료 - 야수"] = {
217306,
},
["사냥감 분석 완료 - 악마"] = {
217308,
},
["마고 소환"] = {
217309,
},
["추종자: 대마법사 바르고스"] = {
217310,
},
["사냥감 분석 완료 - 용"] = {
217312,
},
["용 사냥꾼"] = {
217313,
},
["사냥감 분석 완료 - 정령"] = {
217314,
},
["사냥감 분석 완료 - 거인"] = {
217316,
},
["거인 사냥꾼"] = {
217317,
},
["사냥감 분석 완료 - 언데드"] = {
217318,
},
["언데드 사냥꾼"] = {
217319,
},
["사냥감 분석 완료 - 인간형"] = {
217320,
},
["맥주 힘 수치"] = {
217321,
},
["인간 사냥꾼"] = {
217322,
},
["포도 밟기 중첩 제거 트리거"] = {
217323,
},
["어둠열매 제거 트리거"] = {
217327,
},
["정화된 물 제거 트리거"] = {
217328,
},
["밤 백합 제거 트리거"] = {
217329,
},
["보급품 주기"] = {
217330,
218166,
},
["양조 완료"] = {
217331,
},
["양조 완료 오라"] = {
217332,
},
["포기 Q:42868"] = {
217333,
},
["맥주 힘 수치 채우기"] = {
217334,
},
["맥주 힘 수치 감소"] = {
217336,
217346,
},
["맥주 힘 수치 초기화"] = {
217337,
},
["강제 시전 실패"] = {
217339,
},
["썩은 거미줄"] = {
434828,
439205,
},
["아파타 소환하여 높은산으로 날아가기"] = {
217343,
},
["순간이동 - 공격자 시작 위치"] = {
217350,
},
["순간이동 - 방어자 시작 위치"] = {
217351,
},
["비전 상태이상"] = {
217354,
},
["일반 트리거 50"] = {
217356,
},
["아쉴디르 사정거리 트리거"] = {
217358,
},
["Aging Chamber Kill Credit"] = {
217359,
},
["순간이동기 스위치 열기 시각효과"] = {
217366,
},
["마고 신호 1"] = {
217367,
},
["압도적인 악몽"] = {
217368,
},
["마고 신호 2"] = {
217370,
},
["Orchard Kill Credit"] = {
217371,
},
["마고 신호 3"] = {
217372,
},
["Distribution Kill Credit"] = {
217374,
},
["압도적인 악몽 시각효과"] = {
217375,
},
["최종 메시지"] = {
217378,
217379,
217528,
217566,
217567,
217569,
217570,
},
["가시 돋친 돌진"] = {
217385,
},
["The Invasion of Niskara: Step 01 - Legion Devastator - Fel Cannon PC Effect"] = {
217393,
},
["대화: 무라딘"] = {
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
["물고기 들기"] = {
217400,
267970,
375027,
},
["대화: 폴스타트"] = {
217411,
217564,
217565,
},
["지옥 폭풍우"] = {
217421,
217424,
217729,
217730,
},
["숙성실 가속"] = {
217437,
217438,
},
["탁탁의 연"] = {
217441,
},
["판다리아로 날아가기"] = {
217442,
217444,
},
["휴식 적용 - 플레이어가 실내에 있음"] = {
217443,
},
["Test - Current Object Target"] = {
217445,
},
["현실의 틈새"] = {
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
426131,
472704,
472854,
472860,
472864,
1291303,
1291423,
},
["엘리아 위상"] = {
217472,
217619,
},
["차원의 감시자 콜리더스의 응시"] = {
226902,
},
["하티의 고함"] = {
217475,
217477,
217503,
},
["어둠열매 던지기 시각효과"] = {
217476,
},
["정화된 물 던지기"] = {
217482,
},
["은빛 재스민 던지기 시각효과"] = {
217485,
},
["지옥바위 비술사 소환"] = {
217486,
217487,
},
["지옥바위 야수 조련사 소환"] = {
217488,
},
["불안정한 폭풍"] = {
217491,
217556,
217562,
217575,
394866,
396821,
},
["조율 광선: 파란색"] = {
217492,
},
["배신자의 감옥 파편"] = {
217500,
},
["사악한 빛"] = {
217507,
},
["집착"] = {
217508,
},
["The Invasion of Niskara: Step 01 - Summon Fel Bat Rescue Vehicle"] = {
217513,
},
["분쇄의 망치"] = {
217515,
217516,
217542,
},
["어둠의 문 기둥"] = {
217551,
337096,
},
["The Invasion of Niskara: Step 01 - Felbat Rescue Exit Seat Spell"] = {
217520,
},
["수라마르 악마 반응 신호 - 악마"] = {
217538,
},
["풀려난 바위 비룡"] = {
217547,
},
["위치 선정 어린이 시험용"] = {
217552,
},
["혼돈의 지옥폭발"] = {
223428,
},
["고대의 분노: 화염"] = {
217563,
},
["핏빛토템 선조 장식"] = {
217572,
},
["최종 메시지: 퀘스트 포기"] = {
217576,
},
["고통받는 일격"] = {
217620,
217629,
},
["강어귀 칼날"] = {
217582,
217584,
217587,
217588,
},
["비전 고문"] = {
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
["증강 생성 - 병력 - 흑마법사 - 수행사제 - 암흑의 수확 기원사"] = {
217592,
},
["병력 생산 - 흑마법사 A - 암흑의 수확 기원사"] = {
217594,
},
["수수께끼 완료 - 유지"] = {
217606,
},
["양조사 - 일반 트리거 50"] = {
217608,
},
["수정 분쇄"] = {
391302,
},
["얼라이언스 추적기로 순간이동"] = {
217614,
},
["밤샘의 원천 - 투사체"] = {
217616,
},
["옥룡사로 이동"] = {
217618,
},
["Credit - Shield Examined"] = {
217623,
},
["엘리아 변신"] = {
217632,
},
["오비드의 겨울 손아귀"] = {
217647,
},
["밤샘의 원천 - 처치 점수"] = {
217636,
},
["환영의 고서: 아제로스"] = {
217637,
},
["정수 수집"] = {
217640,
221675,
229681,
409896,
},
["환영의 고서: 아웃랜드"] = {
217641,
},
["환영의 고서: 노스렌드"] = {
217644,
},
["환영의 고서: 대격변"] = {
217645,
},
["가격"] = {
217646,
218019,
252635,
265557,
265772,
269753,
270538,
275099,
},
["대지 부활"] = {
217648,
},
["환영의 고서: 정령 군주"] = {
217649,
},
["환영의 고서: 판다리아"] = {
217650,
},
["작은 지맥 수정"] = {
217652,
},
["시나리오 - 서머퍼틀 소환 1a"] = {
217659,
},
["엘리아 책 A"] = {
217664,
},
["엘리아 책 B"] = {
217665,
},
["시나리오 - 서머퍼틀 소환 2"] = {
217666,
},
["시나리오 - 원숭이 왕 소환 1a"] = {
217667,
},
["시나리오 - 원숭이 왕 소환 2"] = {
217669,
},
["비전주 주입 처치 점수"] = {
217672,
},
["다글롭 신호 - 퀘스트 NPC"] = {
217678,
},
["The Invasion of Niskara: Step 02 - Demon Hunters Jump"] = {
217680,
},
["암흑의 수확 기원사"] = {
217682,
217683,
217684,
224291,
224292,
224293,
},
["소시지 던지기 충격"] = {
217686,
},
["Credit - Shield Examined (Delay)"] = {
217696,
},
["나이트본 첩자 소환"] = {
217698,
},
["오팔색 수호자"] = {
217700,
},
["반동 효과"] = {
217706,
},
["탄환 지옥 시작"] = {
217709,
217711,
217712,
217713,
217714,
},
["살게라스의 무덤 VFX"] = {
217717,
},
["방패 추적자 소환"] = {
217718,
},
["탄환 지옥 종료"] = {
217720,
},
["_JKL - Transform Test 2"] = {
217722,
},
["지옥 불길 망토"] = {
217741,
},
["비전 찢기"] = {
217823,
290014,
},
["알 운반 중"] = {
217743,
298895,
},
["출발"] = {
217751,
221360,
308001,
333678,
346532,
364788,
386403,
},
["나이트본 하사관 소환"] = {
217753,
},
["지옥 엔진"] = {
217754,
225713,
226226,
235783,
240062,
241764,
241769,
},
["부관 피에트 소환"] = {
217755,
},
["엘바이어 말머리"] = {
217757,
},
["오큘레스 말머리"] = {
217758,
},
["포도밭 순간이동 및 처치 점수"] = {
217759,
},
["중심지 장면 재생: 1장"] = {
217760,
},
["비전주 공유"] = {
217761,
},
["주문식: 환영의 고서: 정령 군주"] = {
217762,
},
["버그 공격"] = {
217763,
},
["롤칸의 강렬한 밀주"] = {
217764,
},
["The Invasion of Niskara: Step 02 - Altruis/Kayn Give the Order Private Conversation"] = {
217767,
},
["점수 및 마나를 소비해 알루인 매수"] = {
217772,
},
["군단 사령부: 엔진 기둥"] = {
217773,
},
["정신 삼키기"] = {
217777,
217778,
},
["지옥불꽃 폭탄"] = {
217785,
},
["지옥박쥐에 올라타기"] = {
217798,
},
["줄리아 셀레스트 소환"] = {
217799,
224350,
},
["니스카란 지옥박쥐 기수 없음 주기적"] = {
217811,
},
["호디르의 운명"] = {
217812,
},
["푸 잔"] = {
217813,
},
["강화 도약"] = {
217815,
218028,
},
["파상 공격 이벤트 시작 준비"] = {
217816,
},
["파상 공격 이벤트 대화"] = {
217817,
},
["효과 생성"] = {
217822,
},
["줍기 트리거 대화"] = {
217829,
},
["고대의 분노: 냉기"] = {
217831,
},
["사원에서의 시험 - 포기"] = {
217833,
217862,
217863,
217864,
},
["고대의 분노: 비전"] = {
217834,
},
["밤샘의 마력 약병 제작"] = {
217843,
},
["비전주 점수 획득"] = {
217845,
},
["Kill Credit: Survival Failed"] = {
217847,
},
["정령의 무리"] = {
217850,
226888,
},
["감방 3-5x1 활성화"] = {
217865,
},
["석실 문 열기"] = {
217881,
},
["노 들기"] = {
217882,
217910,
245690,
250943,
278111,
},
["전설 힘 탄압 오라"] = {
217883,
},
["숨어 있는 애오세라"] = {
217885,
},
["애오세라 오라 제거"] = {
217886,
},
["생생한 마력"] = {
305361,
},
["노분도의 의식"] = {
217896,
},
["건설 중..."] = {
217898,
},
["노 젓기 시작"] = {
217904,
},
["노 젓기 멈춤"] = {
217906,
},
["택시 내리기"] = {
217915,
},
["나룻배 신호"] = {
217918,
},
["날카로운 물결"] = {
302153,
302170,
1254251,
},
["사정거리 벗어남 표시"] = {
217932,
228413,
},
["마력 전송"] = {
263336,
263349,
263350,
311264,
311265,
338704,
450631,
1236240,
1236243,
1236252,
},
["추가 퀘스트 정보 갱신"] = {
217935,
},
["통 2개 운반"] = {
217943,
},
["술통 버리기"] = {
217944,
},
["왼쪽 술통 버리기"] = {
217945,
},
["역병 통 잡기"] = {
217948,
},
["병 파괴"] = {
217960,
},
["지옥 망치호 부르기"] = {
217961,
219975,
},
["Kill Credit: New Blood"] = {
217962,
},
["The Invasion of Niskara: Fel Hammer Beam - Channel"] = {
217963,
},
["알 화석"] = {
217964,
},
["The Invasion of Niskara: Step 05 - Call in the Fel Hammer - Part 2"] = {
217965,
},
["파수병 생성 주문"] = {
217971,
},
["파도거품 고치"] = {
217976,
},
["무릎 꿇은 채 웅크리기"] = {
217977,
},
["첨탑 시각효과 모형 상태"] = {
217980,
235533,
},
["수호자 집결 명령"] = {
217984,
},
["고통의 감염"] = {
217990,
},
["The Invasion of Niskara: Step 06 - Kil'jaeden Base FX & Damaging Area Trigger"] = {
217988,
},
["감시관: 도입부 대화"] = {
217999,
},
["상자 회수 01"] = {
218002,
},
["비전 진동"] = {
299580,
299581,
},
["벨렌 상호작용 허수아비"] = {
218007,
},
["오른쪽 술통 제거"] = {
218008,
},
["감시자: 마무리 대화"] = {
218010,
},
["공명의 결정"] = {
218020,
218021,
},
["유명한 칼날"] = {
218022,
},
["영웅의 명예"] = {
218023,
218029,
218036,
218084,
218086,
328583,
328584,
},
["The Invasion of Niskara: Fel Hammer Beam - Effect"] = {
218052,
},
["독 품은 새끼거미 생성"] = {
218073,
},
["거인 격돌"] = {
218077,
},
["에틴 던지기"] = {
218080,
},
["달의 검"] = {
218081,
218085,
},
["상자 수집"] = {
218088,
},
["순수한 악몽"] = {
218108,
},
["감시자의 일격"] = {
218109,
254325,
},
["다진 고기"] = {
218111,
218167,
},
["감독관 투명화 감지"] = {
218116,
},
["짐마차 호위 죽음 오라"] = {
218120,
},
["심원의 영지 비행 도입부 장면"] = {
218125,
},
["상자 회수 02"] = {
218129,
},
["비전 활기"] = {
218136,
},
["상자 회수 03"] = {
218139,
},
["Conversation - Gryphon Argument"] = {
218147,
},
["태양 붕괴"] = {
218152,
223734,
},
["섬뜩한 자세"] = {
218158,
},
["밀가루 포대"] = {
218171,
},
["생성 - 2H를 2HL로 교체"] = {
218176,
},
["상급 심판"] = {
218178,
},
["추가 훈련"] = {
218182,
218185,
218186,
},
["오래된 곰 덫"] = {
218188,
},
["붕괴지: 입구로 순간이동"] = {
218193,
},
["온드리엘의 광폭화 투구"] = {
218196,
},
["악마 거미"] = {
218202,
},
["냉기 포화"] = {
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
["핀나 비요른스도티르 소환"] = {
218210,
},
["핀나 비요른스도티르가 가까이에 있음"] = {
218211,
},
["경비병 왼쪽 소환"] = {
218212,
},
["경비병 오른쪽 소환"] = {
218213,
},
["라그느발드 드레이크본 소환"] = {
218214,
},
["라그느발드 드레이크본이 가까이에 있음"] = {
218216,
},
["마력 방출"] = {
410083,
439491,
439492,
439493,
439494,
},
["오라: 핀나 수호자 행동"] = {
218221,
},
["오라: 라그느발드 수호자 행동"] = {
218223,
},
["폭풍부리 소환"] = {
218227,
223171,
},
["갈고리 밧줄 효과"] = {
218242,
219382,
219388,
414440,
},
["The Invasion of Niskara: Step 07 - Scenario End Client-Side Scene"] = {
218243,
},
["The Invasion of Niskara: Step 05 - Everyone Step Back"] = {
218244,
},
["북극의 격류"] = {
218245,
},
["아옳옳 아옳옳"] = {
218250,
218251,
},
["비전술사의 분노 가면"] = {
218257,
},
["유성 격돌"] = {
218258,
},
["주문선견자 델리안의 렌즈"] = {
218260,
},
["Conversation - Portal Destroyed"] = {
218265,
},
["The Invasion of Niskara: Felsoul Jailer Soul Prison - Missile"] = {
218266,
},
["Conversation - Last Portal Destroyed"] = {
218267,
},
["길잡이 서광"] = {
218269,
},
["Conversation - Skovald Defeated"] = {
218272,
},
["메마른 길잡이 소환"] = {
218276,
},
["무한의 정수"] = {
218277,
222542,
},
["업그레이드 2.0 [드루이드|야성] - 고급 전투 A - 감시자"] = {
218282,
},
["업그레이드 2.0 [드루이드|야성] - 고급 전투 B - 감시자"] = {
218283,
},
["Conversation - Havi Transform"] = {
218288,
},
["겁에 질린 시민 구출"] = {
218296,
},
["비행 경로"] = {
218299,
218950,
224318,
235063,
235102,
236301,
308187,
323773,
350813,
351457,
384289,
384300,
384307,
384308,
384309,
397464,
397465,
397470,
397471,
397491,
415805,
431393,
431396,
437303,
438477,
1243086,
},
["Create Shipment - Troop - Shaman - B - Greater Elementals"] = {
218300,
},
["Build Troop - Shaman - Greater Elementals"] = {
218301,
},
["Create Shipment - Troop - Shaman - Geomancers"] = {
218302,
},
["Build Troop - Shaman A - Geomancers"] = {
218303,
},
["기생의 속박"] = {
218357,
219259,
219278,
},
["하급 정령"] = {
218306,
218307,
218308,
},
["번쩍이는 칼날"] = {
218309,
},
["상급 정령"] = {
218313,
218314,
218315,
},
["지옥 룬 정신 집중"] = {
218319,
},
["셀레스토스 신호"] = {
218320,
},
["The Invasion of Niskara: Step 07 - Teleport to the Fel Hammer"] = {
218323,
},
["그렐에 대해 언급하기"] = {
218328,
},
["처치 점수: 어둠의 의회 정보"] = {
218330,
},
["대지술사"] = {
218331,
218332,
218334,
1254210,
},
["승천자"] = {
218339,
218340,
218341,
},
["기생의 시선"] = {
218342,
},
["지옥박쥐 교신"] = {
218347,
},
["밤의 장막"] = {
218351,
457063,
},
["녹색 묶음 집중 2"] = {
218355,
},
["군단 강타"] = {
218359,
},
["아르거스의 조각"] = {
218361,
218509,
248653,
248655,
},
["The Invasion of Niskara: Step 07 - Malevolence Reply for Teleport TH Private Conversation"] = {
218365,
},
["The Invasion of Niskara: Step 07 - Altruis/Kayn Call for Teleport Private Conversation"] = {
218366,
},
["뒤틀린 나무의 저주"] = {
218367,
},
["뗏목 시각효과, 낚시통, 어두움"] = {
218370,
},
["알린루스 낚시 뗏목"] = {
218371,
},
["The Invasion of Niskara: Step 07 - Illidari Teleport Out Visual"] = {
218372,
},
["유물 업그레이드 전환 시험 - 1 - 풍운"] = {
218373,
},
["유물 업그레이드 전환 시험 - 2 - 양조"] = {
218374,
},
["유물 업그레이드 전환 시험 - 3 - 냉기 죽음의 기사"] = {
218376,
},
["Val'sharah - Fall of the Awakened Scene - Wrap Up Event"] = {
218378,
},
["루라우라의 선물"] = {
218379,
},
["주술사 직업 전당에서 실리더스로"] = {
218380,
},
["실리더스에서 주술사 직업 전당으로"] = {
218381,
},
["노래하는 로우렌 장식"] = {
218383,
},
["물어뜯는 광기"] = {
218385,
218401,
},
["병영 문"] = {
218393,
},
["마일라와 심원의 영지로 이동"] = {
218394,
},
["플레이어 심원의 영지 비행 강제 시전 도입부 장면"] = {
218395,
},
["차원문: 보랏빛 요새"] = {
218398,
},
["절단 사격"] = {
218399,
218417,
},
["플레이어 서서히 어두워짐 취소 강제"] = {
218400,
},
["Boost 2.0 [Monk|Wind] - Advanced Combat A - Watcher"] = {
218402,
},
["Boost 2.0 [Monk|Wind] - Advanced Combat B - Watcher"] = {
218403,
},
["거리 대공황"] = {
218405,
},
["빈 그릇"] = {
218411,
420264,
},
["정수 집중"] = {
218414,
1255417,
},
["프리즘 물체"] = {
218418,
},
["돌진 중"] = {
218420,
218430,
253865,
293423,
293462,
293472,
300978,
306969,
306972,
},
["Conversation: Khadgar Speech"] = {
218421,
},
["불타버린 악마 시체"] = {
218423,
229744,
229745,
},
["통제된 혼돈"] = {
218447,
1276816,
},
["타락 이후의 이세라"] = {
218440,
},
["보호의 회오리"] = {
218441,
},
["비행 도입부 완료 - 스랄 대기"] = {
218443,
},
["가마 정지"] = {
218445,
},
["가마에서 도약 돌진"] = {
218446,
},
["억제됨"] = {
218452,
378278,
1240779,
},
["상자 회수 04"] = {
218455,
},
["상자 회수 05"] = {
218458,
},
["상자 회수 06"] = {
218460,
},
["상자 회수 07"] = {
218462,
},
["상자 회수 08"] = {
218465,
},
["상자 회수 09"] = {
218468,
},
["상자 회수 10"] = {
218471,
},
["상자 회수 11"] = {
218473,
},
["상자 회수 12"] = {
218475,
},
["상자 회수 13"] = {
218478,
},
["상자 회수 14"] = {
218480,
},
["상자 회수 15"] = {
218482,
},
["상자 회수 16"] = {
218485,
},
["상자 회수 17"] = {
218487,
},
["상자 회수 18"] = {
218489,
},
["차원문: 높은산"] = {
218490,
},
["상호작용 준비"] = {
218491,
361205,
},
["병영 소환 해제"] = {
218493,
},
["제레미의 파티 찾기 던전 순간이동"] = {
218495,
},
["병영 파괴"] = {
218496,
227775,
},
["덫에 걸린 모래삐삐"] = {
218497,
},
["도약 가능: 지옥영혼 요새의 사령부로 순간이동"] = {
218499,
},
["반복 공격"] = {
218502,
218503,
218508,
225736,
225739,
},
["게임 초기화"] = {
218511,
},
["피에 굶주린 도약"] = {
218514,
218515,
},
["군단 환영"] = {
218517,
},
["임시변통 쇠뇌 파괴"] = {
218518,
},
["모루 강타"] = {
218524,
408533,
410264,
},
["흙점쟁이"] = {
218525,
218526,
218527,
},
["경계 이탈 트리거"] = {
218530,
1278912,
},
["암흑 폭풍 장식"] = {
218536,
221588,
221600,
},
["경계 이탈 순간이동"] = {
218544,
1278911,
},
["제로쉬 변장"] = {
218545,
},
["죽음의 기사 - 모그레인"] = {
218547,
218550,
},
["파괴의 물"] = {
218556,
268029,
287521,
287524,
440296,
},
["영혼 가죽"] = {
218565,
218567,
},
["지옥 가죽 방어구"] = {
218566,
},
["파멸의 증폭"] = {
218571,
218572,
},
["칸토르의 마지막 저항"] = {
218578,
},
["거품 기절"] = {
218579,
218582,
},
["애오세라 구출 대화"] = {
218590,
},
["박쥐 - 탑승자에게 일반 트리거 5"] = {
218591,
},
["뒤틀린 나무의 저주 제거"] = {
218593,
},
["박쥐 시야"] = {
218598,
},
["박쥐 - 우두머리에게 일반 트리거 10"] = {
218600,
},
["마나 수집 광선"] = {
218601,
},
["베어맨틀의 분노"] = {
218602,
218803,
311736,
},
["알른의 균열 안개"] = {
218606,
},
["헤엄치는 대상 순간이동"] = {
218611,
225595,
290399,
290401,
},
["악마의 먹이"] = {
218612,
},
["잔혹한 칼날"] = {
218613,
236973,
258978,
274252,
},
["지옥의 강타"] = {
241189,
},
["탁탁의 연 소환"] = {
218623,
},
["2단계 장면"] = {
218626,
224947,
},
["[내부 주문 설명]"] = {
218628,
},
["라키쉬가 하수인에게 명령"] = {
218634,
},
["2단계 천리안"] = {
218636,
224983,
},
["명사수"] = {
218646,
218647,
218648,
378907,
},
["Create Shipment - Troop - Hunter - Marksmen"] = {
218653,
},
["Build Troop - Hunter Marksmen"] = {
218655,
},
["그을린 피부"] = {
264002,
336639,
336640,
},
["마지막으로 중요한 것: 개인 대화 퀘스트 수락"] = {
218658,
},
["Create Shipment - Troop - Hunter - Rangers"] = {
218661,
},
["Build Troop - Hunter Rangers"] = {
218662,
},
["순찰자"] = {
218666,
218667,
218668,
385695,
},
["용사: 가로나 하프오큰"] = {
218670,
},
["용암 물결"] = {
218674,
248761,
},
["용사: 영혼착취자 알라리"] = {
218681,
},
["용사: 제이스 다크위버"] = {
218682,
},
["지옥가시 분출"] = {
218683,
},
["비전 골렘"] = {
218692,
218693,
218694,
},
["Create Shipment - Troop - Mage - Arcane Golem"] = {
218695,
},
["Build Troop - Mage Arcane Golem"] = {
218696,
},
["수습생"] = {
218699,
218700,
218701,
},
["창조술사"] = {
218702,
218703,
218704,
},
["Create Shipment - Troop - Mage - Conjurer"] = {
218705,
},
["Build Troop - Mage Conjurer"] = {
218706,
},
["애오세라 탈것 소환"] = {
218707,
},
["원기 회복의 식탁"] = {
218708,
},
["Create Shipment - Troop - Druid - Treant"] = {
218709,
},
["Build Troop - Druid Treant"] = {
218710,
},
["자연 생활"] = {
218711,
},
["애오세라 오라 취소"] = {
218712,
},
["나무정령"] = {
218716,
218717,
218718,
224050,
},
["드리아드"] = {
218719,
218720,
218721,
},
["Create Shipment - Troop - Paladin - Silver Hand Phalanx"] = {
218725,
},
["Build Troop - Paladin - Silver Hand Phalanx"] = {
218726,
},
["Create Shipment - Troop - Paladin - Silver Hand Templar"] = {
218727,
},
["Build Troop - Paladin - Silver Hand Templar"] = {
218728,
},
["은빛 성기사단 종자"] = {
218729,
218730,
218731,
},
["은빛 성기사단 결사단원"] = {
218732,
218733,
218734,
},
["은빛 성기사단 기사"] = {
218735,
218736,
218737,
},
["은빛 성기사단 용사"] = {
218738,
218739,
218740,
},
["Create Shipment - Troop - Warrior - Stormforged Valajar"] = {
218742,
},
["Build Troop - Warrior - Stormforged Valarjar"] = {
218743,
},
["Create Shipment - Troop - Warrior - Valkyra Shieldmaiden"] = {
218744,
},
["I Am the Slayer!: Kill Credit & Send Event to Salute"] = {
218745,
},
["Build Troop - Warrior - Valkyra Shieldmaiden"] = {
218746,
},
["내가 바로 학살자다!: 개인 대화"] = {
218754,
},
["마력의 금고 출구"] = {
218764,
},
["지옥 벼림 중"] = {
218770,
218771,
218775,
218776,
218777,
221900,
221901,
221902,
},
["메트르의 두루마리"] = {
218773,
},
["수집 준비 완료"] = {
218779,
},
["발라리아르 지원자"] = {
218781,
218782,
218783,
},
["폭풍벼림 발라리아르"] = {
218784,
218785,
218786,
},
["방패여전사"] = {
218787,
218788,
218789,
},
["발키라 방패여전사"] = {
218790,
218791,
218792,
},
["피땀"] = {
218799,
},
["화염 시각효과"] = {
218802,
223748,
},
["엘룬의 구원"] = {
218805,
},
["밤의 부름"] = {
218820,
218821,
220249,
220250,
220251,
},
["_JKL - Pause Idle Animation"] = {
218808,
},
["공포마귀 박쥐 소환"] = {
218810,
218811,
},
["마력 수집"] = {
218813,
232379,
253407,
1228108,
1228140,
},
["폭풍 도약"] = {
218814,
},
["폭풍의 손길 큰사슴 탈것"] = {
218815,
},
["지맥 지점"] = {
218817,
},
["용 공격 대사"] = {
218818,
},
["지맥 마력 수집"] = {
218819,
218830,
},
["발키르의 응시"] = {
218822,
218834,
218835,
218836,
218850,
218877,
},
["전투의 시험장"] = {
218826,
},
["이미 수집된 지맥 마력"] = {
218827,
},
["모든 지맥 지점 활성화"] = {
218828,
},
["플레이어에게 용 공격 대사 강제 재생"] = {
218833,
},
["모든 지맥 지점 비활성화"] = {
218839,
},
["Boost 2.0 [DeathKnight|Unholy] - Advanced Combat A - Watcher"] = {
218840,
},
["Boost 2.0 [DeathKnight|Unholy] - Advanced Combat B - Watcher"] = {
218841,
},
["환영 활성화"] = {
218843,
218848,
},
["마력 가득 참"] = {
218847,
},
["가시바위 마무리 대화"] = {
218849,
},
["Boost 2.0 - Player Death Fake"] = {
218854,
},
["폭풍 질주"] = {
218855,
218856,
218857,
},
["처치 점수 - 목표 완료"] = {
218870,
},
["천리안 종료"] = {
218873,
},
["첸 스톰스타우트"] = {
218874,
218876,
},
["점치기"] = {
218879,
218942,
321374,
1223477,
1230351,
1231326,
},
["문 열기 시각 효과"] = {
218881,
},
["트리거 - 원숭이 왕 소환"] = {
218882,
},
["트리거 - 서머퍼틀 소환"] = {
218883,
},
["곰의 위압"] = {
218890,
385556,
385557,
385877,
385878,
},
["폭풍의 손길 전투곰 탈것"] = {
218891,
},
["암호화된 쪽지 읽기"] = {
218893,
},
["PvP 모험 지상 탈것"] = {
218901,
},
["전쟁 지원 집중"] = {
218904,
},
["Create Shipment - Troop - Demon Hunter - Naga Myrmidon"] = {
218905,
},
["Build Troop - Demon Hunter - Naga Myrmidon"] = {
218906,
},
["Create Shipment - Troop - Demon Hunter - Illidari Fury"] = {
218908,
},
["Build Troop - Demon Hunter - Illidari Fury"] = {
218909,
},
["통 구르기"] = {
218911,
218920,
401677,
1256058,
},
["잿빛혓바닥 전사"] = {
218914,
218915,
218916,
},
["나가 미르미돈"] = {
218917,
218918,
218919,
298291,
},
["일리다리 숙련병"] = {
218921,
218922,
218923,
},
["일리다리 격노"] = {
218924,
218925,
218926,
},
["강화된 혼돈의 회오리"] = {
218930,
219824,
219846,
},
["냉기의 칼날"] = {
218931,
},
["지맥 기지 최종 광선"] = {
218935,
},
["도리깨"] = {
218943,
240854,
240862,
},
["환영 감속"] = {
218944,
218948,
223311,
},
["티미르고스 초기화"] = {
218945,
},
["티미르고스 제거"] = {
218946,
},
["심원의 영지 시나리오 준비"] = {
218949,
},
["회상의 시간 처치 점수"] = {
218952,
},
["높은 지맥 기지 광선"] = {
218957,
},
["폭풍발톱"] = {
218964,
},
["마일룬의 멜로디"] = {
218965,
219192,
},
["Mylune's Melody - Critter Summon"] = {
218976,
},
["문양: 진홍빛 껍질"] = {
218979,
},
["취급 주의 그림"] = {
218986,
},
["나무심장 자동 공격 소리"] = {
218987,
218993,
},
["문양: 얼어붙은 껍질"] = {
218989,
},
["PvP 모험 비행 탈것"] = {
218994,
},
["대화 - D 구역 도입부"] = {
218995,
},
["구울 일으키기 - 오라"] = {
219005,
},
["양막대기 변신"] = {
219021,
},
["결의의 방어구"] = {
219024,
},
["취약한 방어구"] = {
219025,
},
["피의 돌격"] = {
219033,
219034,
219035,
465237,
465240,
1236822,
},
["차원문을 빨아들이는 공허"] = {
219036,
},
["어머니의 보살핌"] = {
227351,
},
["타이드스코른 추적: 포기"] = {
219050,
228622,
},
["벽 갈고리 시각효과"] = {
219063,
},
["대포 탈것 타기"] = {
219066,
},
["안광 추적자 소환"] = {
219067,
219074,
},
["회전 연사"] = {
219081,
},
["Mylune's Melody - AoE Critter Check"] = {
219082,
},
["그림자 복제"] = {
219085,
},
["동굴로 순간이동"] = {
219086,
},
["땅으로 순간이동"] = {
219089,
},
["문양: 숲길"] = {
219093,
},
["위력 감소"] = {
219097,
},
["Mylune's Melody - AoE Critter Despawn"] = {
219099,
},
["확인 신호"] = {
219103,
},
["칼날 방패"] = {
219115,
219122,
},
["격노의 포효"] = {
219121,
},
["포격 목표"] = {
219127,
},
["압도적인 휩쓸기"] = {
219128,
222469,
},
["포격 목표 제거"] = {
219130,
},
["은총의 웅덩이"] = {
219136,
},
["학 집어삼키기"] = {
219137,
},
["지옥 수정 활성화"] = {
219144,
},
["잡동사니 던지기"] = {
219146,
224707,
224709,
432540,
},
["말드레스 유인"] = {
219148,
},
["코볼트 청소부 장식"] = {
219149,
},
["그림 가면"] = {
219150,
221071,
},
["구울"] = {
219154,
219155,
219156,
},
["Create Shipment - Troop - Death Knight - Geists"] = {
219168,
},
["Build Troop - Death Knight - Geists"] = {
219169,
},
["Create Shipment - Troop - Death Knight - Ebon Ravager"] = {
219170,
},
["Build Troop - Death Knight - Ebon Ravager"] = {
219172,
},
["문양: 광포한 야수 우리"] = {
219183,
},
["칠흑의 기사단 기사"] = {
219185,
219186,
219187,
},
["칠흑의 용사"] = {
219188,
219189,
219191,
},
["발톱 격돌"] = {
278371,
},
["광포함"] = {
219197,
},
["번쩍이는 사격"] = {
219200,
219204,
219205,
219206,
219207,
277464,
},
["에메랄드 돌진"] = {
219210,
219261,
},
["수호자 레물로스 소환"] = {
219211,
},
["문양: 동물사술"] = {
219213,
},
["바람 달리기"] = {
219222,
219223,
},
["벨렌이 빛의 추종자에게 명령"] = {
219224,
},
["까마귀의 눈: 퀘스트 수락 대화의 감정표현"] = {
219225,
},
["황금 동전"] = {
219232,
1214649,
},
["황금 동전 곡선"] = {
219236,
},
["피투성이 유탄"] = {
219237,
219239,
219240,
219242,
},
["타락의 칼날"] = {
219238,
},
["어둠 분신"] = {
219251,
},
["타일"] = {
219246,
219250,
219262,
251308,
251313,
272971,
},
["수수께끼"] = {
219247,
219335,
1224854,
},
["투구 오라"] = {
219273,
},
["혼란의 시선"] = {
219274,
},
["왼쪽 어깨"] = {
219276,
},
["오른쪽 어깨"] = {
219277,
},
["방어구 착용 완료!"] = {
219279,
434522,
},
["시나리오 시작 대화"] = {
219280,
},
["결승점 도달"] = {
219295,
225461,
},
["불꽃 만들기"] = {
219297,
},
["무장 관리인"] = {
219298,
},
["후폭풍"] = {
1239041,
1239044,
},
["도둑"] = {
219300,
219301,
219302,
},
["데피아즈단 좀도둑"] = {
219303,
219304,
219305,
},
["결의의 돌진"] = {
219307,
},
["벨렌 목표 갱신"] = {
219309,
},
["최근 소환된 타란 주"] = {
219311,
},
["투구 오라 투사체"] = {
219312,
},
["Create Shipment - Troop - Rogue - Defias Thieves"] = {
219313,
},
["Build Troop - Rogue - Defias Bandits"] = {
219314,
},
["왼쪽 어깨 오라 투사체"] = {
219317,
},
["오른쪽 어깨 오라 투사체"] = {
219318,
},
["결투사들"] = {
219319,
219320,
219321,
},
["해적"] = {
219322,
219324,
219326,
391012,
},
["Create Shipment - Troop - Rogue - Duelists"] = {
219330,
},
["Build Troop - Rogue - Duelists"] = {
219332,
},
["탁자 아래"] = {
219337,
},
["순간이동: 바라딘 요새"] = {
219338,
},
["탄환 지옥 영역"] = {
219342,
},
["연맹 전당 - 전체 - 무장"] = {
219343,
},
["이갈이"] = {
219346,
219347,
},
["어머니 마음"] = {
219370,
},
["독수리 부르기"] = {
219376,
219377,
219380,
},
["달라란의 눈 시각효과"] = {
219391,
},
["사령관의 용맹"] = {
219410,
219565,
219567,
219568,
219634,
219650,
},
["차원 분할기"] = {
219415,
457025,
},
["응징자의 징표"] = {
219427,
219428,
219429,
219433,
},
["까마귀의 눈: 개인 대화"] = {
219438,
},
["심는 중"] = {
219448,
223210,
223213,
},
["폭발성 구슬"] = {
219462,
249439,
},
["조각의 여주인 정신 집중"] = {
219465,
},
["Eternal Unrest: Ghost Spawn Visual"] = {
219473,
},
["일반 트리거 99"] = {
219474,
234662,
},
["직선포"] = {
219475,
219477,
219482,
219483,
219496,
},
["일회용 겨울맞이 의복"] = {
219485,
222368,
},
["환영 폭발 지역 트리거"] = {
219489,
},
["환영이 스스로 폭발"] = {
219491,
},
["떠남"] = {
219499,
},
["도착 차원문 없음"] = {
219500,
},
["심원의 영지 비행 - 장면 취소"] = {
219501,
},
["몽술사 소집: 포기"] = {
219508,
},
["문양: 짜릿한 흑우 번개"] = {
219510,
},
["Artifact Upgrade Transition Test - 4 - Arms Warrior"] = {
219516,
},
["라키쉬가 차원문에 반응"] = {
219517,
219667,
},
["까다로운 임프"] = {
219519,
},
["지옥결속 분노군주 소환"] = {
219541,
219576,
},
["변화한 알루인 인사"] = {
219526,
},
["악몽 수액 던지기"] = {
219539,
219545,
219566,
},
["알루인 완료 대화"] = {
219543,
},
["알루인 시작 대화"] = {
219547,
},
["거미줄 올가미"] = {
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
448048,
448049,
458577,
},
["니스카라 - 오딘 - 말머리 01"] = {
219550,
},
["Conversation - Aegis Turn-In"] = {
219552,
},
["고통의 잎사귀"] = {
219554,
219579,
},
["문양: 위론의 은총"] = {
219557,
},
["위론의 은총"] = {
299725,
299810,
414131,
},
["티미르고스 찾기"] = {
219564,
},
["쓰레기 투척"] = {
219569,
223179,
241914,
294035,
294298,
337354,
440551,
1291933,
1291934,
1291935,
1306014,
1306127,
1306137,
1306145,
},
["미미론의 환영 임시 오라"] = {
219570,
},
["어둠의 타액"] = {
219577,
},
["그건 내 몫이오!"] = {
219578,
219590,
219637,
219640,
219652,
},
["Eternal Unrest: Soul Missile 02"] = {
219581,
},
["Eternal Unrest: Soul Missile 01"] = {
219582,
},
["Legion Invader Spawn Visual (Crash to Ground)"] = {
219584,
},
["트로그 폭발 효과"] = {
219587,
},
["지반 붕괴"] = {
219591,
219600,
},
["미미론 퀘스트 잠금 해제"] = {
219599,
},
["눈 치우기"] = {
219601,
219602,
219610,
219612,
219625,
},
["Valarjar Dungeon Boss Reputation"] = {
219605,
},
["트로그 폭발"] = {
219606,
},
["Highmountain Tribe Dungeon Boss Reputation"] = {
219607,
},
["Wardens Dungeon Boss Reputation"] = {
219609,
},
["랙스 주변 오라"] = {
219613,
},
["Boost 2.0 [All] - On Talk to Paragon"] = {
219615,
},
["Create Shipment - Troop - Warlock - Imp - Imp Tutorial"] = {
219621,
},
["실험용 물약"] = {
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
["눈수정구"] = {
219624,
246235,
246236,
253969,
253973,
},
["H-AV-0C 로켓"] = {
219838,
},
["파멸!"] = {
219642,
},
["파멸!!"] = {
219649,
},
["울두아르 최종 우두머리 대화"] = {
219658,
},
["부품 전달"] = {
219662,
},
["영웅 무기"] = {
219663,
222351,
},
["정수 교체 장치 전달"] = {
219664,
},
["강화된 타락"] = {
219665,
},
["애디 피즐보그"] = {
219671,
},
["수정 상태"] = {
219672,
},
["문양: 섬광 폭발"] = {
219678,
},
["눈 오라 취소"] = {
219684,
},
["나이트본 소형 비전 폭탄"] = {
219685,
},
["악몽 수정 소환"] = {
219695,
},
["에레다르 마술사 탈것 시각효과"] = {
219696,
},
["에마렐의 습격"] = {
219699,
},
["에마렐 셰이드워든 소환"] = {
219700,
},
["편지 해독: 클라이언트 편 장면"] = {
219701,
},
["자매들 소환"] = {
219703,
219704,
},
["달라란으로 통하는 악마의 차원문"] = {
219705,
221318,
},
["대화 - 시나리오 종료"] = {
219706,
219927,
},
["Legion Invader Spawn Visual (Sisters)"] = {
219709,
},
["시간에 바랜 유물 반납"] = {
219710,
},
["어두운 대지"] = {
219717,
},
["엿듣기"] = {
219722,
457345,
460991,
473360,
1236789,
1236790,
1236791,
1236793,
1236794,
1236795,
},
["캠페인: 튜토리얼 - 병력 생성"] = {
219728,
},
["Build Troop - Imp - Tutorial"] = {
219732,
},
["자연의 돌진"] = {
219733,
219734,
},
["Create Shipment - Troop - Shaman - B - Lesser Elementals Tutorial"] = {
219743,
},
["문양: 마나에 물든 영혼"] = {
219744,
},
["Build Troop - Shaman - Lesser Elementals Tutorial"] = {
219745,
},
["대화: 헬쿨라"] = {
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
["추종자: 칼리아 메네실"] = {
219756,
},
["추종자: 대여사제 이샤나"] = {
219757,
},
["추종자: 자브라 헥스"] = {
219758,
},
["추종자: 야리아 세이지위스퍼"] = {
219759,
},
["추종자: 빛의 정령"] = {
219761,
},
["추종자: 마리엘라 워드"] = {
219762,
},
["추종자: 나탈리 세린"] = {
219763,
},
["추종자: 알론서스 파올"] = {
219764,
},
["Create Shipment - Troop - Monk - Niuzao - Ox Initiate Tutorial"] = {
219765,
},
["Build Troop - Student of Niuzao - Ox Initiate Tutorial"] = {
219766,
},
["계곡방랑자 대화 2"] = {
219768,
},
["계곡방랑자 대화 3"] = {
219769,
},
["계곡방랑자 대화 4"] = {
219770,
},
["계곡방랑자 대화 1"] = {
219771,
},
["Create Shipment - Troop - Warrior - Valajar Aspirant Tutorial"] = {
219776,
},
["Build Troop - Warrior - Valajar Aspirant Tutorial"] = {
219777,
},
["계곡방랑자 소환"] = {
219778,
},
["저주받은 자의 행진"] = {
280011,
280143,
280149,
363116,
363133,
1316728,
1316797,
},
["저주받은 자의 행진 무적"] = {
219780,
},
["Create Shipment - Troop - Rogue - Bandits  Tutorial"] = {
219781,
},
["Build Troop - Rogue - Thieves Tutorial"] = {
219782,
},
["Create Shipment - Troop - Paladin - Silver Hand Squires Tutorial"] = {
219783,
},
["Build Troop - Paladin Silver Hand Squires Tutorial"] = {
219784,
},
["Create Shipment - Troop - Mage - Water Elementals Tutorial"] = {
219787,
},
["Build Troop - Mage Water Elementals Tutorial"] = {
219789,
},
["Create Shipment - Troop - Hunter - Archers Tutorial"] = {
219790,
},
["Build Troop - Hunter Archers Tutorial"] = {
219791,
},
["Create Shipment - Troop - Druid - Treant Tutorial"] = {
219792,
},
["Build Troop - Druid Treant Tutorial"] = {
219793,
},
["뒤안길 비행"] = {
219794,
219795,
},
["Create Shipment - Troop - Demon Hunter - Ashtongue Warriors Tutorial"] = {
219796,
},
["Build Troop - Demon Hunter - Ashtongue Warriors Tutorial"] = {
219797,
},
["타락의 분출"] = {
219800,
219804,
},
["Create Shipment - Troop - Death Knight - Ghouls Tutorial"] = {
219801,
},
["병력 생산 - 죽음의 기사 - 구울 튜토리얼"] = {
219802,
},
["시간 변칙"] = {
377826,
395552,
407552,
407569,
407570,
407572,
407602,
},
["지맥석 흡수"] = {
219813,
},
["심지 짧은 폭탄"] = {
219817,
219997,
220000,
},
["나룻배 지역 트리거"] = {
219822,
},
["나이트본 대형 비전 폭탄"] = {
219825,
},
["나룻배에 탐!"] = {
219828,
},
["흑마법사 홀 장면"] = {
219829,
},
["정화된 유령 승천"] = {
219857,
},
["발톱 폭풍"] = {
219858,
317846,
317847,
454367,
454370,
1320835,
1320837,
},
["희생자 찾기"] = {
219867,
},
["희생자 발견"] = {
219868,
},
["Kill Credit: Listened to Gul'dan"] = {
219870,
},
["희생자에게 도약"] = {
219872,
},
["경배의 오라"] = {
219873,
},
["최종 도착지로 날아가기"] = {
219877,
219917,
},
["수행사제"] = {
219878,
219879,
219880,
},
["꿈 씨앗 심기"] = {
219881,
},
["Create Shipment - Troop - Priest - Paragons"] = {
219886,
},
["Build Troop - Priest - Paragons"] = {
219887,
},
["Create Shipment - Troop - Priest - Acolytes Tutorial"] = {
219888,
},
["Build Troop - Priest - Acolytes Tutorial"] = {
219889,
},
["광전사"] = {
219896,
219897,
219898,
265311,
},
["암흑 광신도"] = {
219899,
219900,
219901,
},
["Create Shipment - Troop - Priest - Dark Zealots"] = {
219903,
},
["Build Troop - Priest - Dark Zealots"] = {
219905,
},
["[DND] Leave"] = {
219912,
223913,
272703,
272781,
},
["Abandon Quest - Dest Warlock - Ritual Ruination"] = {
219918,
219919,
},
["차원문 과부하"] = {
219920,
219923,
1290452,
},
["야채 던지기"] = {
219921,
},
["야채 던지기 탈것"] = {
219922,
},
["채소 충돌"] = {
219924,
},
["스튜 끼얹기"] = {
219925,
},
["채소 들기"] = {
219928,
},
["다시 불러오기"] = {
219929,
},
["채소 들기 취소"] = {
219931,
},
["게 던지기 탈것"] = {
219933,
},
["게 던지기"] = {
219935,
},
["게 충돌"] = {
219936,
},
["게 들기"] = {
219937,
},
["게 들기 취소"] = {
219938,
},
["계곡방랑자 대화 5"] = {
219942,
},
["곡물 던지기 탈것"] = {
219945,
},
["영양 많은 곡물 던지기"] = {
219946,
},
["곡물 충돌"] = {
219947,
},
["곡물 들기"] = {
219948,
252563,
},
["곡물 들기 취소"] = {
219949,
},
["계곡방랑자 소환 유지"] = {
219953,
},
["계곡방랑자 신호 1"] = {
219954,
},
["이세라 말퓨리온 대화"] = {
219955,
},
["계곡방랑자 신호 2"] = {
219956,
},
["정신 파괴"] = {
219963,
233171,
233174,
233186,
233187,
233212,
},
["Force Add Advert"] = {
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
["퀘스트 실행: 대모 오즈람"] = {
219969,
},
["유물 지식 연구"] = {
219976,
222454,
222455,
222456,
222457,
222458,
222459,
222460,
222461,
222462,
222463,
222464,
235765,
237255,
237256,
237257,
237258,
237259,
237262,
237263,
237264,
237265,
237266,
237267,
237268,
},
["까맣게 탄 로켓 소비"] = {
219977,
},
["지옥 불덩이 작렬"] = {
219980,
},
["지옥 불덩이 작렬 강제시전"] = {
219981,
},
["썩은내 갈퀴 발톱"] = {
219987,
},
["포병 다르갈 소환"] = {
219989,
220009,
228199,
},
["사령관 제로드 섀도송 소환"] = {
219993,
219994,
220055,
220056,
226685,
226686,
},
["기록가"] = {
219998,
},
["고정 함정 설치"] = {
220002,
220003,
},
["비전 조율"] = {
220004,
},
["냉기의 조율"] = {
220007,
411649,
},
["마법 방울"] = {
220014,
},
["무효화 마법 보호막"] = {
220015,
},
["떠다니는 비행 방울"] = {
220019,
228185,
},
["이아드레스 신호 - 전투 중"] = {
220020,
},
["마법의 뒤안길 잔칫상"] = {
220025,
},
["비행의 마법"] = {
220023,
},
["퀘스트 끝내기"] = {
220026,
228899,
230407,
230900,
},
["소환된 제이스 취소"] = {
220028,
},
["에너지 폭발 (장거리)"] = {
220029,
},
["에너지 폭발 (중거리)"] = {
220030,
},
["에너지 폭발 (단거리)"] = {
220031,
},
["이아드레스 신호 - 잡담"] = {
220033,
},
["비전 유물 획득"] = {
220034,
},
["비전 유물"] = {
220035,
},
["식사 중인 염소"] = {
220036,
},
["Conversation: Communication Orbs"] = {
220038,
},
["보호막 복원"] = {
220039,
220041,
},
["Drogbar Fishing Vendor Cosmetic"] = {
220042,
},
["보호막 오라 제거"] = {
220054,
},
["제로드와 탈것 소환"] = {
220057,
},
["카드가의 환영"] = {
220061,
},
["강화된 환영"] = {
220063,
},
["시간에 바랜 해안 유물 심장 박동"] = {
220068,
},
["시간에 바랜 유물"] = {
220069,
},
["깨어난 석상"] = {
220072,
},
["공허의 점액"] = {
1246983,
},
["보로스 신호"] = {
220077,
},
["부패 분무"] = {
376231,
},
["Conversation - Rogers Walk"] = {
220090,
220091,
},
["냉기의 권능"] = {
220092,
},
["일제 사격 지원"] = {
220096,
},
["부패의 안개"] = {
379409,
384659,
},
["에마렐 셰이드워든 광역 허수아비"] = {
220099,
},
["비전 노출"] = {
1292204,
1298978,
},
["말쥐 고삐"] = {
220124,
220208,
220218,
},
["대마법사 모데라의 도움"] = {
220126,
},
["타닥이는 폭풍"] = {
220130,
},
["기폭장치"] = {
220131,
},
["이벤트 - 용기병 경례"] = {
220142,
},
["거인의 일격"] = {
220145,
462974,
466824,
},
["소용돌이 분쇄"] = {
220148,
},
["시선을 끄는 데는 불이 최고!: 폭발 초시계"] = {
220149,
},
["시한 복어"] = {
220153,
},
["절규의 도약"] = {
220163,
220167,
},
["용사: 발리라 생귀나르"] = {
220172,
},
["십자 이동"] = {
220175,
},
["어둠의 위장"] = {
220180,
227635,
357419,
},
["날쌘돌이 소환"] = {
220182,
},
["노분도 도움 요청"] = {
220183,
},
["니센드라 목표 선택 오라"] = {
220189,
},
["십자 베기"] = {
220204,
},
["극지 격돌"] = {
220199,
},
["낙하산 배낭 시각효과"] = {
220202,
},
["저민 살"] = {
220205,
449567,
},
["노분도 상호작용"] = {
220206,
},
["되돌리기"] = {
221541,
221542,
421554,
436146,
436147,
436149,
442583,
},
["위협 강화 효과"] = {
220209,
1283720,
},
["분쇄의 물어 채기"] = {
220222,
},
["Heir Kill Credit W/Validator"] = {
220223,
},
["Heir Kill Credit - Force Cast"] = {
220224,
},
["문양: 지옥 날개"] = {
220225,
220228,
},
["지옥 날개"] = {
231981,
},
["문양: 지옥의 색"] = {
220240,
},
["문양: 어둠의 색"] = {
220244,
},
["장면 재생: 세나리우스의 패배"] = {
220254,
},
["악몽 용해 - 세나리우스 장면"] = {
220270,
},
["Conversation - Sylvanas Walk"] = {
220271,
220290,
},
["시선을 끄는 데는 불이 최고!: 클라이언트 편 장면"] = {
220272,
227076,
},
["대화 중인 실바나스"] = {
220274,
},
["실바나스 대화 중지"] = {
220275,
},
["바다 부랑자 추적자 소환"] = {
220277,
},
["문양: 연소"] = {
220279,
},
["독립 전투 지역"] = {
220282,
},
["도적 전력 질주 시 연기 주기적 효과"] = {
220284,
},
["진영 동력"] = {
220286,
},
["멀록 정신 지배"] = {
220292,
},
["야리아 구출"] = {
220294,
},
["잡동사니"] = {
220295,
1223513,
},
["이벤트 - 태터세일 대화"] = {
220296,
},
["쉬엔 폐허 도입부 대화 01"] = {
220319,
},
["쉬엔 폐허 도입부 대화 02"] = {
220320,
},
["쉬엔 폐허 도입부 대화 03"] = {
220321,
},
["쉬엔 폐허 도입부 대화 04"] = {
220322,
},
["쉬엔 폐허 도입부 대화 05"] = {
220323,
},
["우리 물어뜯기"] = {
220326,
},
["강하하는 갈퀴발톱"] = {
220332,
220333,
220336,
},
["지옥 마력 보호막 오라"] = {
220334,
220353,
},
["추가 목표 초기화"] = {
220345,
220466,
375900,
},
["날카로운 잔해"] = {
220352,
},
["스콘 죽음"] = {
220355,
},
["주학의 징표"] = {
220357,
228287,
},
["사로잡힌 첩보단장: 타오스 소환"] = {
220359,
},
["타오스"] = {
220360,
},
["인공지능 시전 - 저주받은 동전"] = {
220363,
},
["지옥어귀의 저주"] = {
220366,
},
["연속 할퀴기"] = {
220372,
220376,
},
["지면 쪼개기 장식"] = {
220373,
},
["크라서스 착륙장으로 통하는 악마의 차원문"] = {
220374,
},
["추가 목표 0으로 초기화"] = {
220375,
},
["무리 확장"] = {
220377,
220386,
220416,
},
["7.0 - Class Hall - All - Seal of Fate"] = {
220380,
},
["지면 쪼개기 장식 반경"] = {
220382,
},
["진동하는 뼈수액 소환"] = {
220385,
},
["칼렉 도착"] = {
220389,
220392,
220393,
220398,
222148,
222150,
222151,
222152,
225398,
225400,
},
["선장의 부름"] = {
220399,
220400,
220401,
220402,
220406,
},
["부패 줄기"] = {
220403,
},
["수수께끼 상자"] = {
220407,
},
["사로잡힌 첩보단장: 소멸 재사용 대기시간 제거"] = {
220408,
},
["헬리아의 은총"] = {
220409,
220411,
220414,
277062,
277063,
356892,
},
["수수께끼 풀기"] = {
220410,
},
["올가미 발사대 타기"] = {
220413,
},
["발톱 쪼개기"] = {
220418,
},
["퀘스트 시작자"] = {
220423,
},
["Boost 2.0 - Healer - Cleanse Infantry Special"] = {
220424,
},
["Boost 2.0 - Cleanse Me"] = {
220425,
},
["발톱 맹타"] = {
220426,
},
["선원 격려"] = {
220428,
220431,
},
["소환 열쇠 활성화"] = {
220430,
},
["희귀 악마 소환"] = {
220432,
},
["마법사 연대 이동망"] = {
220435,
220449,
220450,
220451,
220452,
220453,
220463,
220464,
220465,
223429,
223430,
},
["두개골 맹타"] = {
220436,
},
["어둠 물결"] = {
245083,
329845,
},
["파편의 결정"] = {
220445,
220523,
},
["Kill Credit: Velen's Vision"] = {
220446,
},
["심문 신호 오라"] = {
220448,
},
["경기"] = {
220454,
},
["벨렌의 환영"] = {
220461,
},
["터져 나오는 종기"] = {
220475,
220476,
220477,
},
["백호사 시나리오 준비"] = {
220479,
},
["칠흑의 기사단 죽음의 군마"] = {
220480,
},
["불안정한 보주"] = {
220482,
220498,
220502,
},
["나즈그림의 죽음의 군마"] = {
220484,
},
["열 받은 용"] = {
220486,
},
["트롤베인의 죽음의 군마"] = {
220488,
},
["화이트메인의 죽음의 군마"] = {
220489,
},
["모그레인의 죽음의 군마"] = {
220491,
},
["행복한 용"] = {
220496,
},
["노분도의 최후의 저항 실패"] = {
220503,
},
["은빛 성기사단 군마"] = {
220504,
220507,
281296,
},
["은빛 성기사단 코도"] = {
220505,
},
["은빛 성기사단 엘레크"] = {
220506,
},
["핏빛토템 안장 담요"] = {
233046,
},
["부서진 자 생명력 저하"] = {
220512,
220573,
},
["겨울맞이 축제 크로서스"] = {
220518,
290339,
290341,
290342,
290343,
290345,
290349,
290443,
},
["로저스 대화"] = {
220527,
},
["한바탕 몸풀기: 지옥 광선"] = {
220528,
},
["목표 적중"] = {
220529,
220531,
},
["쌍둥이 송곳니 일격"] = {
220530,
},
["감소"] = {
220532,
224433,
},
["탐욕의 깨물기"] = {
220534,
},
["혼합물 생성"] = {
220535,
},
["로저스 대화 중지"] = {
220536,
},
["혼합물 웅덩이 생성"] = {
220537,
},
["혼합물의 정령 소환"] = {
220544,
},
["만족을 모르는 뾰족털가죽 곰 장식"] = {
220546,
},
["Druid Root - Ground"] = {
220554,
},
["마나 호랑이 타기"] = {
220556,
},
["Druid Root - Flying Target"] = {
220557,
},
["얼음 소환"] = {
220571,
251562,
},
["치유 담당 생명력 저하 시야"] = {
220574,
},
["암흑내림"] = {
220575,
220576,
220578,
371023,
1231378,
1231379,
},
["장식 서서 사용"] = {
220577,
},
["무릎 꿇기에서 일어서기"] = {
220579,
},
["티라노의 포효"] = {
220580,
},
["파편 화살"] = {
220583,
},
["부패 폭발"] = {
423687,
},
["한바탕 몸풀기: 하수구 출구 순간이동"] = {
220588,
},
["벤에게"] = {
220589,
},
["대화 초시계 01"] = {
220590,
},
["대화 초시계 02"] = {
220591,
},
["수수께끼 상자 열기"] = {
220592,
},
["Hidden Appearance Unlock - Rogue, Combat"] = {
220593,
},
["수에쉬 소환"] = {
220595,
220614,
},
["스톰윈드 장례식"] = {
220598,
},
["정기감시 단계 불러오기"] = {
220619,
},
["성기사의 망치"] = {
220620,
},
["즉시 개인 위상 소환 해제 - 사냥꾼"] = {
220621,
},
["악마 섭취"] = {
220624,
221254,
},
["별 점술가 에트레우스"] = {
220629,
220630,
},
["암석 방패"] = {
220631,
},
["마법검사 알루리엘"] = {
220633,
220634,
},
["수호자의 발구르기"] = {
220635,
},
["박멸 광선"] = {
220641,
},
["흰깃 돌진 지원"] = {
220643,
},
["영원한 자기 기절 - 기절 감정 표현"] = {
220649,
},
["연막 가루"] = {
257793,
},
["칼렉고스의 분노"] = {
220680,
220906,
},
["화려한 귀족"] = {
220697,
},
["발리라의 교활함 물약"] = {
220698,
},
["타오스의 속도의 비약"] = {
220700,
},
["쥬라기 폭주"] = {
220702,
287510,
},
["테스의 민첩성 명약"] = {
220711,
},
["조라크의 전투 혼합물"] = {
220714,
},
["집행자의 의식"] = {
224834,
224835,
224844,
},
["가로나의 회피의 혼합물"] = {
220722,
},
["불타는 타액"] = {
220728,
237056,
},
["테시스의 끝없는 기력 물약"] = {
220730,
},
["Hidden Appearance Unlock - Death Knight, Blood"] = {
220737,
},
["Hidden Appearance Unlock - Death Knight, Frost"] = {
220740,
},
["Hidden Appearance Unlock - Death Knight, Unholy"] = {
220742,
},
["Hidden Appearance Unlock - Demon Hunter, Havoc"] = {
220744,
},
["Hidden Appearance Unlock - Demon Hunter, Vengeance"] = {
220745,
},
["Hidden Appearance Unlock - Druid, Balance"] = {
220747,
},
["Hidden Appearance Unlock - Druid, Feral"] = {
220748,
},
["Hidden Appearance Unlock - Druid, Guardian"] = {
220749,
},
["Hidden Appearance Unlock - Druid, Restoration"] = {
220750,
},
["Hidden Appearance Unlock - Hunter, Beastmaster"] = {
220751,
},
["Hidden Appearance Unlock - Hunter, Marksman"] = {
220752,
},
["Hidden Appearance Unlock - Hunter, Survival"] = {
220753,
},
["Hidden Appearance Unlock - Mage, Arcane"] = {
220754,
},
["Hidden Appearance Unlock - Mage, Fire"] = {
220755,
},
["Hidden Appearance Unlock - Mage, Frost"] = {
220756,
},
["Hidden Appearance Unlock - Monk, Brewmaster"] = {
220757,
},
["Hidden Appearance Unlock - Monk, Mistweaver"] = {
220758,
},
["Hidden Appearance Unlock - Monk, Windwalker"] = {
220759,
},
["Hidden Appearance Unlock - Paladin, Holy"] = {
220760,
},
["Hidden Appearance Unlock - Paladin, Protection"] = {
220761,
},
["Hidden Appearance Unlock - Paladin, Retribution"] = {
220762,
},
["영웅 추가 생성기"] = {
220763,
220788,
},
["Hidden Appearance Unlock - Priest, Discipline"] = {
220766,
},
["Hidden Appearance Unlock - Priest, Holy"] = {
220768,
},
["Hidden Appearance Unlock - Priest, Shadow"] = {
220770,
},
["Hidden Appearance Unlock - Rogue, Assassination"] = {
220771,
},
["Hidden Appearance Unlock - Rogue, Subtlety"] = {
220773,
},
["Hidden Appearance Unlock - Shaman, Elemental"] = {
220774,
},
["Hidden Appearance Unlock - Shaman, Enhancement"] = {
220776,
},
["Hidden Appearance Unlock - Shaman, Restoration"] = {
220777,
},
["Hidden Appearance Unlock - Warlock, Affliction"] = {
220778,
},
["Hidden Appearance Unlock - Warlock, Demonology"] = {
220779,
},
["Hidden Appearance Unlock - Warlock, Destruction"] = {
220780,
},
["Hidden Appearance Unlock - Warrior, Arms"] = {
220781,
},
["Hidden Appearance Unlock - Warrior, Fury"] = {
220782,
},
["Hidden Appearance Unlock - Warrior, Protection"] = {
220783,
},
["도둑맞은 유물 전승의 고서"] = {
220784,
},
["이중 분쇄"] = {
220786,
1267082,
},
["순간이동: 지옥화염 침투지"] = {
220787,
},
["독수리 정령의 축복 활성화"] = {
220789,
},
["7.0 World Quests - Launch Faction Quest Unlock"] = {
220790,
},
["Kill Credit: Eagle Blessing"] = {
220791,
},
["빛의 감시"] = {
220792,
220887,
},
["신성한 대지 문양 소환"] = {
220793,
},
["아포니 소환"] = {
220794,
},
["에마렐 셰이드워든 흰깃 광역 허수아비"] = {
220796,
},
["크로서스 - 애완동물 관리자"] = {
220799,
220802,
220848,
222702,
},
["문양: 무시무시한 탈태"] = {
220831,
},
["겨울맞이 축제 탈릭세이 플레임리스"] = {
220861,
},
["겨울맞이 축제 국왕 딥비어드"] = {
220862,
},
["의심스러운 상자 경고 효과"] = {
220865,
},
["영혼 형상 취소"] = {
220869,
},
["영혼 비행 형태 소환"] = {
220870,
220900,
226290,
},
["Putricide's Journal Area Trigger"] = {
221190,
221195,
},
["겨울맞이 축제 일리산나 레이븐크레스트"] = {
220873,
},
["Sylvanas Attack Conversation - Intro 03"] = {
220884,
},
["Sylvanas Attack Conversation - Outro 02"] = {
220885,
},
["Sylvanas Attack Conversation - Outro 03"] = {
220886,
},
["Greymane Attack Conversation - Intro 03"] = {
220888,
},
["Greymane Attack Conversation - Outro 03"] = {
220889,
},
["순간이동 + 환영 적용"] = {
220891,
},
["선술집으로 순간이동"] = {
220892,
},
["생존 사냥꾼 습득 시나리오 준비"] = {
220899,
},
["경호원 발구르기 소리"] = {
220902,
},
["썬더란 생성"] = {
220904,
},
["썬더란 소환 해제"] = {
220909,
},
["오염된 땅"] = {
220911,
221967,
221980,
1282643,
},
["야생의 벗"] = {
220923,
},
["동물 친구 - 미샤"] = {
220927,
},
["동물 친구 - 레오크"] = {
220929,
},
["군단 첩보"] = {
220935,
},
["단검 칠하기"] = {
220940,
},
["Conversation: Save Arator"] = {
220960,
222154,
},
["Conversation: Save Delas"] = {
220962,
},
["석화 주시"] = {
220963,
},
["석화된 관절"] = {
220969,
},
["소용돌이 강타"] = {
220970,
},
["곤충 소환"] = {
220978,
},
["지옥 점액"] = {
220979,
},
["까마귀 경비병"] = {
220982,
},
["두둘기기"] = {
220986,
220987,
},
["전투 시작!: 배밑살이 수호자 오라"] = {
220988,
},
["어느 쪽에 투표할지 결정"] = {
220991,
220992,
},
["비전술사 샬이만 - 3 레벨"] = {
220993,
},
["아르카벨루스 - 3 레벨"] = {
220994,
},
["브로고조그 - 3 레벨"] = {
220995,
},
["대장 볼로렌 - 3 레벨"] = {
220996,
},
["파멸의 군주 카즈로크 - 3 레벨"] = {
220997,
},
["지옥불정령 군주 - 3 레벨"] = {
220998,
},
["심문관 티보스 - 3 레벨"] = {
220999,
},
["퇴위된 노르만티스 - 3 레벨"] = {
221000,
},
["시포누스 - 3 레벨"] = {
221001,
},
["보르탁스 - 3 레벨"] = {
221002,
},
["전쟁인도자 목스나 - 3 레벨"] = {
221003,
},
["탐욕스러운 보다쉬 - 3 레벨"] = {
221004,
},
["엄습하는 어둠 - 3 레벨"] = {
221005,
},
["망치주먹 구르보그 - 3 레벨"] = {
221006,
},
["샤라 펠브레스 - 3 레벨"] = {
221007,
},
["인내하는 자 에길 - 3 레벨"] = {
221008,
},
["파스니르 - 3 레벨"] = {
221009,
},
["길마르 아이언피스트 - 3 레벨"] = {
221010,
},
["도살자 한느발 - 3 레벨"] = {
221011,
},
["망치 이셀 - 3 레벨"] = {
221012,
},
["이름 없는 왕 - 3 레벨"] = {
221013,
},
["영주 이르글로브 - 3 레벨"] = {
221014,
},
["실성한 팁톡 - 3 레벨"] = {
221015,
},
["약탈자 우르게브 - 3 레벨"] = {
221016,
},
["여왕 슈말리스 - 3 레벨"] = {
221017,
},
["사이릴린 - 3 레벨"] = {
221018,
},
["사나아르 - 3 레벨"] = {
221019,
},
["비스일레트 - 3 레벨"] = {
221020,
},
["키라니스 더스크위스퍼 - 3 레벨"] = {
221021,
},
["페렉스 - 3 레벨"] = {
221022,
},
["스컬브락스 - 3 레벨"] = {
221023,
},
["테리시아 - 3 레벨"] = {
221024,
},
["쏜드락스 - 3 레벨"] = {
221025,
},
["보조 무기 갈고리"] = {
221026,
},
["불안정한 부패"] = {
221030,
},
["길돼지 궁극기"] = {
221031,
},
["악취나는 무리"] = {
221035,
},
["7.0 Raid Nightmare Bonus Roll Loot - Boss 01"] = {
221037,
},
["너두호그 갈고리 징표"] = {
221038,
},
["7.0 Raid Nightmare Bonus Roll Loot - Boss 02"] = {
221039,
},
["7.0 Raid Nightmare Bonus Roll Loot - Boss 03"] = {
221040,
},
["7.0 Raid Nightmare Bonus Roll Loot - Boss 04"] = {
221041,
},
["7.0 Raid Nightmare Bonus Roll Loot - Boss 05"] = {
221042,
},
["7.0 Raid Nightmare Bonus Roll Loot - Boss 06"] = {
221044,
},
["7.0 Raid Nightmare Bonus Roll Loot - Boss 07"] = {
221045,
},
["7.0 Raid Nightmare - Bonus Roll Prompt - Boss 01"] = {
221046,
},
["7.0 Raid Nightmare - Bonus Roll Prompt - Boss 02"] = {
221047,
},
["7.0 Raid Nightmare - Bonus Roll Prompt - Boss 03"] = {
221048,
},
["7.0 Raid Nightmare - Bonus Roll Prompt - Boss 04"] = {
221049,
},
["7.0 Raid Nightmare - Bonus Roll Prompt - Boss 05"] = {
221050,
},
["갈고리 도약"] = {
221051,
},
["7.0 Raid Nightmare - Bonus Roll Prompt - Boss 06"] = {
221052,
},
["7.0 Raid Nightmare - Bonus Roll Prompt - Boss 07"] = {
221053,
},
["너두호그 갈고리 소환"] = {
221054,
},
["너두호그 갈고리 잡아당기기"] = {
221055,
},
["너두호그 갈고리 사슬"] = {
221056,
221060,
},
["너두호그 갈고리 강제"] = {
221058,
},
["길돼지 갈고리 되돌리기"] = {
221061,
},
["방패 보호"] = {
221070,
},
["그림 사격"] = {
221075,
},
["총 떨어뜨리기"] = {
221082,
221083,
221084,
},
["Cosmetic - Human Male Kneeling + Spyglass"] = {
221085,
},
["케이크 먹기"] = {
221086,
},
["은밀한 움직임: 스톰윈드로 순간이동"] = {
221088,
},
["동물원 최종 장식 단계"] = {
221099,
},
["비전 룬 토대"] = {
221101,
},
["작은 남자 나이트본 춤꾼의 환영"] = {
221103,
},
["작은 여자 나이트본 춤꾼의 환영"] = {
221104,
},
["란드릴 소환"] = {
221118,
},
["점액 생성"] = {
221123,
257681,
},
["추가 수액괴물 소환"] = {
221124,
},
["군단의 귀환 실행"] = {
221136,
},
["군단 사전 패치 퀘스트 실행"] = {
221137,
},
["사에퍼 소환"] = {
221138,
},
["광포화"] = {
221145,
},
["벨렌이 오로스에게"] = {
221150,
},
["공허 해방"] = {
274710,
274711,
},
["방출된 마나"] = {
221157,
227296,
228066,
230141,
231935,
232271,
232273,
288443,
},
["공허 수축"] = {
221162,
},
["무기 형상 퀘스트 가능"] = {
221161,
},
["도약 발구르기"] = {
221163,
221165,
},
["헬가르 퀘스트 가능"] = {
221168,
},
["날갯바람"] = {
221186,
},
["폭탄 양"] = {
221198,
222362,
222529,
224365,
},
["이미론 소문 점수"] = {
221201,
},
["구속 트리거"] = {
221203,
221248,
},
["아델리의 지팡이"] = {
221207,
},
["아델리의 일지"] = {
221214,
},
["책 교정"] = {
221224,
221229,
},
["교정 중"] = {
221230,
},
["신비술사 구출 처치 점수"] = {
221233,
},
["차원문 안전 활공기 지급"] = {
221234,
},
["단서 02 대화"] = {
221252,
},
["인공지능 시전"] = {
221256,
223321,
223450,
224157,
224358,
259573,
339418,
342343,
},
["환호!"] = {
221257,
311926,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
