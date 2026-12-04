local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "ruRU" then return end

local spells = {
["Вызов шамана из клана Драконьей пасти"] = {
81684,
81686,
},
["Оскверняющее сокрушение"] = {
81685,
81689,
},
["Force Cue: Summon Shaman Male"] = {
81687,
},
["Force Cue: Summon Shaman Female"] = {
81688,
},
["Лобовая атака свинобраза"] = {
81691,
},
["Воин из клана Драконьей Пасти освобожден или убит"] = {
81692,
},
["Шаман из клана Драконьей Пасти освобожден или убит"] = {
81693,
},
["Brashtide Crew: Transform John"] = {
81696,
},
["Brashtide Crew: Transform Shawn"] = {
81697,
},
["Brashtide Crew: Transform Mary"] = {
81698,
},
["Brashtide Crew: Transform Back to Human"] = {
81699,
},
["Архангел"] = {
81700,
84594,
197862,
},
["Дубильный раствор"] = {
81702,
81704,
},
["Tanning Solution Periodic Trigger"] = {
81703,
},
["Срезание скальпа"] = {
81705,
},
["Ядовитое бешенство"] = {
81706,
},
["Dominion Portal Beam"] = {
81709,
},
["Doomsday Messenger Visual"] = {
81712,
81718,
81719,
81721,
81723,
81726,
81727,
81728,
81729,
81731,
81732,
81733,
81734,
81735,
81736,
81737,
81738,
81739,
81740,
81741,
1273363,
1273364,
},
["Порочность"] = {
81713,
148903,
},
["Армированные биооптические защитные очки"] = {
81714,
},
["Специализированные биооптические защитные очки"] = {
81715,
},
["Смертоносные биооптические защитные очки"] = {
81716,
},
["Generic Quest Invisibility 14"] = {
81717,
86877,
},
["Заряженные биооптические защитные очки"] = {
81720,
},
["Повышающие проворство биооптические защитные очки"] = {
81722,
},
["Маскировочные биооптические защитные очки"] = {
81724,
},
["Облегченные биооптические защитные очки"] = {
81725,
},
["Generic Quest Invisibility Detection 14"] = {
81742,
},
["Doublerum: Apply Phase Aura with Boom"] = {
81743,
},
["Орда"] = {
81744,
193864,
195838,
244530,
245597,
285861,
},
["Summon Dominion Stalker (East)"] = {
81745,
},
["Summon Dominion Stalker (South)"] = {
81746,
},
["Summon Dominion Stalker (West)"] = {
81747,
},
["Альянс"] = {
81748,
193863,
195843,
227577,
244529,
273398,
285860,
},
["Dominion Portal Trigger"] = {
81752,
},
["Пролитая кровь Древнего бога"] = {
81757,
81761,
81771,
},
["Веревка - косметическая"] = {
81759,
},
["Пламя фонаря"] = {
81767,
},
["Worgen Combat Transform FX"] = {
81768,
108142,
},
["Статический звук"] = {
81769,
},
["Громокамень"] = {
81770,
},
["Дополнительные усилия"] = {
81772,
},
["Finale Explosion"] = {
81774,
},
["Оскверняющий укус"] = {
81775,
81777,
102224,
102226,
260147,
},
["Открытие палаты Илгалара"] = {
81776,
},
["Trial of the Crypt: Set Argent Dawn Faction To Min Revered"] = {
81778,
},
["Summon Wyvern"] = {
81779,
},
["Force Cast Summon Wyvern"] = {
81780,
},
["Damsel's Bad Luck: Summon Boarding Bunny"] = {
81783,
},
["Damsel's Bad Luck: Summon Disembarking Bunny"] = {
81784,
},
["Damsel's Bad Luck: Force Board"] = {
81785,
},
["Damsel's Bad Luck: Force Disembark"] = {
81786,
},
["Damsel's Bad Luck: Rope Visual"] = {
81787,
},
["Damsel's Bad Luck: Force Rope"] = {
81788,
},
["Damsel's Bad Luck: Cancel Rope"] = {
81789,
},
["За Гилнеас!"] = {
81790,
},
["Doane Credit"] = {
81791,
},
["Detect: Quest Invis Zone 15"] = {
81794,
85513,
},
["Apply Quest Invis Zone 15"] = {
81795,
85514,
},
["Teleport (LF)"] = {
81796,
},
["Teleport (RF)"] = {
81798,
},
["Teleport (RB)"] = {
81799,
},
["Teleport (LB)"] = {
81800,
},
["Сминающий рывок"] = {
81801,
81816,
81828,
},
["Detect: Quest Invis Zone 16"] = {
81804,
85598,
},
["Apply Quest Invis Zone 16"] = {
81805,
81806,
85599,
},
["Вызов осадного танка команды \"Браво\""] = {
81808,
},
["Earth Beam"] = {
81810,
},
["Summon Spirit of Farseer Gadra Timer Aura"] = {
81811,
},
["Spirit Vision 3"] = {
81812,
},
["Make Interactible Cone"] = {
81813,
},
["AoBB: Cannon Fire NE 01"] = {
81815,
},
["AoBB: Cannon Fire NE 02"] = {
81818,
},
["AoBB: Cannon Fire NE 03"] = {
81819,
},
["Reverse Cast Ride Camera Bunny (Seat 3)"] = {
81820,
84301,
},
["AoBB: Cannon Fire NW 01"] = {
81821,
},
["AoBB: Cannon Fire NW 02"] = {
81822,
},
["AoBB: Cannon Fire NW 03"] = {
81823,
},
["Ride Camera - Seat 3"] = {
81824,
84780,
98707,
},
["AoBB: Cannon Fire SW 01"] = {
81825,
},
["AoBB: Cannon Fire SW 02"] = {
81826,
},
["AoBB: Cannon Fire SW 03"] = {
81827,
},
["Порча: тошнота"] = {
81829,
81831,
82235,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 08"] = {
81832,
},
["AoBB: Cannon Fire from Cape"] = {
81833,
},
["Разворот в случайную сторону"] = {
81834,
1261762,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 10"] = {
81835,
},
["Порча: ускорение"] = {
81836,
81943,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 12"] = {
81837,
},
["Thrashing Charge Teleport"] = {
81838,
81839,
81864,
},
["Ride Submarine Chase Vehicle"] = {
81849,
},
["Рассекающий удар Морского Рога"] = {
81850,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 15"] = {
81859,
},
["Alliance Submarine Camera Tracking Beam"] = {
81860,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 17"] = {
81862,
},
["Anim Kit Replacement"] = {
81865,
},
["Horde Submarine Camera Tracking Beam"] = {
81867,
},
["Summon Hippogryph"] = {
81877,
},
["Kill Credit Blackrock Invader"] = {
81878,
},
["Update Interactions"] = {
81882,
94482,
95926,
107829,
111845,
125433,
134730,
161006,
186527,
336671,
},
["The Final Voyage of the Brashtide: Summon Wind Rider"] = {
81883,
},
["Final Voyage of the Brashtide: Explosives Impact"] = {
81885,
},
["Бросок ручных гранат"] = {
81886,
},
["Возвращение в Пиратскую Бухту"] = {
81887,
},
["Summon Camera Channel Test Case"] = {
81889,
},
["Final Voyage of the Brashtide: Force AoBB Phase"] = {
81890,
},
["Final Voyage of the Brashtide: Strip AoBB Phase Aura"] = {
81891,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 19"] = {
81892,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 21"] = {
81893,
},
["Final Voyage of the Brashtide: Explosives Effect"] = {
81895,
},
["Wyvern Exit Spell"] = {
81896,
},
["Apply Quest Invis Zone 17"] = {
81897,
},
["Detect: Quest Invis Zone 17"] = {
81898,
},
["Bloodsail's End: Summon Explosion 01"] = {
81909,
},
["Bloodsail's End: Huge Explosion"] = {
81912,
},
["Bloodsail's End: Summon Explosion 02"] = {
81916,
},
["Bloodsail's End: Summon Explosion 03"] = {
81918,
},
["Bloodsail's End: Summon Explosion 04"] = {
81920,
},
["Bloodsail's End: Summon Explosion 05"] = {
81921,
},
["Bloodsail's End: Summon Explosion 06"] = {
81922,
},
["Bloodsail's End: Summon Explosion 07"] = {
81923,
},
["Bloodsail's End: Summon Explosion 08"] = {
81924,
},
["Bloodsail's End: Summon Explosion 09"] = {
81925,
},
["Bloodsail's End: Summon Explosion 10"] = {
81926,
},
["Место 2"] = {
81927,
},
["Force Cast Seat 2"] = {
81928,
},
["Гномский рентгеноскоп"] = {
81932,
84428,
},
["Угрозодетектор R19"] = {
81933,
84408,
},
["Набор для снятия ограничителя"] = {
81934,
84410,
},
["Личный разрушитель миров"] = {
81937,
84412,
},
["Движение вуду"] = {
81944,
},
["Оглушающий наскок"] = {
81949,
81957,
},
["Summon Personal Guardian (Friendly)"] = {
81950,
},
["Reverse Cast Ride - Seat 2"] = {
81951,
},
["Ride Submarine Chase Vehicle - Seat 2"] = {
81952,
},
["Вызов Темного Пламени"] = {
81953,
82097,
},
["Оскверненный щит земли"] = {
81954,
},
["Showdown Phase Shift"] = {
81955,
},
["Cosmetic - Panic Arms"] = {
81959,
},
["Bloodsail's End: Summon Explosion Self"] = {
81963,
},
["Free Wil'hai: Shrunken Tentacle Horror - Constrict Cover"] = {
81965,
},
["Веревка 1"] = {
81974,
},
["Bloodsail's End: Stun Self"] = {
81981,
},
["Bloodsail's End: Spacer Aura"] = {
81986,
},
["Bloodsail's End: Teleport"] = {
81991,
},
["Веревка 2"] = {
81992,
},
["Summon Personal Guardian (Keeshan)"] = {
82002,
82091,
},
["Summon Personal Guardian (Messner)"] = {
82004,
82090,
},
["Summon Personal Guardian (Jorgensen)"] = {
82005,
82089,
},
["Summon Personal Guardian (Danforth)"] = {
82007,
82088,
},
["Summon Personal Guardian (Krakauer)"] = {
82008,
82087,
},
["Решающее сражение"] = {
82010,
82086,
},
["Высший класс"] = {
82020,
},
["Player Summon Naga HORDE"] = {
82021,
},
["Final Confrontation: Ultimate Footbomb Uniform Aura 01"] = {
82022,
},
["Final Confrontation: Ultimate Footbomb Uniform Aura 02"] = {
82023,
},
["Taking Care of Business: Sassy's Incentive"] = {
82025,
},
["Bloodsail's End: Summon Yell"] = {
82026,
},
["Close Escort: Summon Needlerock Pummeller"] = {
82027,
},
["Джуджу вуду"] = {
82028,
},
["Призыв Сталвана"] = {
82029,
},
["Гигантомания Скверны"] = {
82033,
},
["Удар по хребту"] = {
82036,
82040,
},
["Something that Burns: Summon Magmatooth"] = {
82043,
},
["Тотем огня Клондацка"] = {
82044,
},
["Катапульта земельников"] = {
82046,
82261,
},
["Vertex Color Black (100%)"] = {
82047,
},
["Мощный удар Мор'гора"] = {
82048,
82049,
82050,
},
["Bloodsail's End: Summon Wind Rider"] = {
82051,
},
["Target Warning"] = {
82052,
},
["Bloodsail's End: Sleeping"] = {
82054,
},
["Summon Oliver Harris"] = {
82055,
},
["Вызов Трясунчика"] = {
82056,
},
["Summon Guillotine"] = {
82057,
},
["Ампула Харриса"] = {
82058,
294343,
},
["Apply Quest Invis Zone 18"] = {
82059,
},
["Detect: Quest Invis Zone 18"] = {
82060,
},
["Bravo Company Broadcast"] = {
82065,
},
["Вызвать Темное Пламя"] = {
82066,
},
["Darkblaze Transform"] = {
82067,
},
["Темное Пламя"] = {
82068,
82069,
},
["Stitches Attacks - Fire Skybox"] = {
82071,
},
["Darkblaze Defeated"] = {
82077,
},
["Clear Darkblaze Aura"] = {
82092,
},
["Summon Periscope Vehicle"] = {
82093,
},
["Trigger to Keeshan"] = {
82095,
},
["Darkblaze Kill Credit"] = {
82096,
},
["Mount Darkblaze"] = {
82098,
},
["Apply Quest Invis Zone 19"] = {
82099,
},
["Detect: Quest Invis Zone 19"] = {
82100,
},
["Earth Shake"] = {
82102,
},
["Sub Camera Beam"] = {
82103,
},
["Shandris' Mark"] = {
82108,
},
["Лунный луч"] = {
82109,
145312,
204066,
204069,
280664,
414613,
1270292,
},
["Пылающий столб судьбы"] = {
82119,
},
["Shadra Taunt Aura"] = {
82121,
},
["Taunt Pulse"] = {
82122,
},
["Порча: уродство"] = {
82125,
82167,
},
["Крик о помощи"] = {
82137,
158590,
173233,
218535,
235310,
249306,
299784,
299903,
325716,
330039,
338471,
342378,
364986,
1227400,
1318983,
},
["Призыв заклинателя земли Торунскара"] = {
82138,
},
["Therazane Ping 000"] = {
82141,
},
["Therazane Ping 000, Master"] = {
82142,
},
["Therazane Ping 001"] = {
82143,
},
["Therazane Ping 001, Master"] = {
82144,
},
["Therazane Ping 002"] = {
82145,
},
["Therazane Ping 002, Master"] = {
82146,
},
["Therazane Ping 003"] = {
82147,
},
["Therazane Ping 003, Master"] = {
82148,
},
["Therazane Ping 004"] = {
82149,
},
["Therazane Ping 004, Master"] = {
82150,
},
["Therazane Ping 005"] = {
82152,
},
["Therazane Ping 005, Master"] = {
82153,
},
["Therazane Ping 006"] = {
82154,
},
["Therazane Ping 006, Master"] = {
82155,
},
["Therazane Ping 007"] = {
82156,
},
["Therazane Ping 007, Master"] = {
82157,
},
["Therazane Ping 008"] = {
82159,
},
["Therazane Ping 008, Master"] = {
82160,
},
["Therazane Ping 009"] = {
82161,
},
["Therazane Ping 009, Master"] = {
82162,
},
["Therazane Ping 010"] = {
82164,
},
["Therazane Ping 010, Master"] = {
82165,
},
["Бросок якоря"] = {
82166,
262924,
262925,
262930,
269509,
269649,
274885,
339422,
1217871,
},
["Молитва богине Луны"] = {
82169,
88813,
1270773,
},
["Порча: перевоплощение"] = {
82170,
82193,
},
["Отклик Элуны"] = {
82171,
1270774,
},
["Elune's Response Effect"] = {
82172,
},
["Обезоруженный механический спутник"] = {
82173,
84413,
},
["Flaming Flask"] = {
82178,
},
["Шприц с лечебным зельем"] = {
82184,
82200,
},
["Мана-ингалятор Z50"] = {
82186,
},
["Вызов жука"] = {
82188,
82190,
},
["Облако упокоения"] = {
82194,
},
["Плач Тьмы"] = {
82195,
82197,
82203,
82425,
82533,
},
["Soothing Incense Cloud"] = {
82198,
82199,
},
["Разрывающий налет"] = {
82202,
391308,
},
["Мл. инженер"] = {
82204,
},
["Разрывные болты"] = {
82207,
},
["Stone Dragon Attack Me Ping"] = {
82208,
},
["Soothing Incense Threat Transfer Reaction"] = {
82211,
},
["Spared From Madness: Summon Berrin"] = {
82212,
},
["Spared From Madness: Summon Junis"] = {
82213,
},
["Spared From Madness: Summon Osborn"] = {
82214,
},
["Stone Drake Ping Master"] = {
82222,
},
["Телепорт в Лагерь Повстанцев."] = {
82223,
},
["Удар Огрского Клинка"] = {
82228,
82247,
82248,
82249,
82250,
},
["Naz'jar vs. Sub 00"] = {
82229,
},
["Force Player to Summon Guillotine"] = {
82231,
},
["Generic Quest Invisibility 1 Cancel (CURRENT TARGET)"] = {
82232,
},
["A Lashtail Hatchling: Approach Basilisk Meat"] = {
82233,
},
["Force Player to Summon Oliver Harris"] = {
82234,
},
["Force Player to Summon Jitters"] = {
82236,
},
["Обновление фазового сдвига"] = {
82238,
134715,
1285945,
1299477,
},
["Chapter III Phase Shift Aura"] = {
82239,
},
["Camera Transform - Vashj'ir - Naz'jar vs Submarine"] = {
82251,
},
["Удар по резонирующему кристаллу"] = {
82260,
},
["Слившиеся души"] = {
82263,
},
["Duskwood - Choked By Sven"] = {
82266,
},
["Призыв Эмерины"] = {
82269,
},
["Strip See Quest Invis 1"] = {
82270,
},
["Summon Zaela Finale and Update Invis"] = {
82273,
},
["Summon Krogg Finale"] = {
82274,
},
["Generic - Dummy to Demon Creator"] = {
82279,
},
["Update Phase Shift and Summon NPCs"] = {
82283,
},
["Стихийный стазис"] = {
82285,
},
["Cry For The Moon - Regain Quest Invis Detection"] = {
82286,
},
["Raven Hill Questgiver Vision (Quest 01)"] = {
82288,
},
["Raven Hill Questgiver Vision (Quest 02)"] = {
82289,
},
["Player Cues Garrosh 01"] = {
82290,
},
["Player Cues Garrosh 02"] = {
82291,
},
["Force Garrosh Cue 01"] = {
82292,
},
["Cry For The Moon Quest Invis - Accept Cancel"] = {
82293,
},
["Огненная катапульта"] = {
82294,
124017,
},
["Flying Drake Death"] = {
82295,
},
["Force Garrosh Cue 02"] = {
82296,
},
["Взрывающийся громокамень"] = {
82297,
},
["Keep Them off the Front: Fire Catapult - NPC A"] = {
82298,
},
["Заражение крови"] = {
82299,
82337,
140051,
140052,
},
["Alliance Sub Camera Bunny Beam"] = {
82302,
},
["Reverse Cast Ride - Seat 2 - Generic"] = {
82315,
},
["Ride Vehicle - Seat 2 - From Generic Reverse Cast"] = {
82316,
},
["A Lashtail Hatchling: Approach Buried Fetish (A)"] = {
82323,
},
["A Lashtail Hatchling: Create Fetish (A)"] = {
82324,
},
["Cue Dragonmaw Minions to Despawn"] = {
82325,
},
["A Lashtail Hatchling: Fetish in Mouth Visual (A)"] = {
82328,
},
["Teleport (Earth)"] = {
82329,
},
["Teleport (Air)"] = {
82330,
},
["Teleport (Fire)"] = {
82331,
},
["Teleport (Water)"] = {
82332,
},
["Разложившаяся кровь"] = {
82333,
},
["Orc Carrying Stone Block"] = {
82334,
},
["Bloodlord Mandokir: Summon Mandokir Running (A)"] = {
82340,
},
["Generic Quest Invisibility 4"] = {
82343,
},
["Слияние здоровья"] = {
82344,
},
["Keep Them off the Front: Fire Catapult - NPC B"] = {
82351,
},
["Shadow Siphon"] = {
82354,
82355,
},
["Corruption of the Old God Visual"] = {
82356,
},
["Настроение"] = {
82357,
1270849,
},
["Generic Quest Invisibility 6"] = {
82358,
},
["Deactivated"] = {
82360,
},
["Ледяное сокрушение"] = {
82376,
133262,
133263,
222282,
283199,
286117,
286167,
396388,
1279412,
},
["Грязь"] = {
82383,
304765,
351589,
351591,
351603,
464536,
1287579,
},
["Остановка сердца"] = {
82393,
415623,
415624,
415636,
426420,
426447,
},
["Post-Sub Drown Effect"] = {
82398,
},
["See Raptor: Teleport Out A"] = {
82399,
},
["Transfer to Neptulon Event - Alliance"] = {
82400,
},
["See Raptor: Teleport Out H"] = {
82401,
},
["Магнит!"] = {
82403,
},
["See Raptor: Teleport Out Master"] = {
82404,
},
["Cosmetic - Chain Lightning (single)(long pre-cast)"] = {
82405,
},
["Щит обратного действия"] = {
82406,
},
["Болезненный шок"] = {
82407,
},
["Ослабляющий луч"] = {
82411,
324744,
346257,
},
["Смутные творения"] = {
82414,
82433,
},
["Оглушающая волна"] = {
82415,
106739,
},
["Flying Drake Death, Ground"] = {
82418,
},
["Post-Sub Drown Effect (Alliance)"] = {
82440,
},
["Teleport Alliance Camera Vehicle 01"] = {
82449,
},
["Dragonmaw Portal to Orgrimmar"] = {
82450,
},
["Transform Eye Tentacle"] = {
82451,
},
["Therazane Audience Credit"] = {
82453,
},
["Portal to Orgrimmar Visual"] = {
82454,
},
["Summon Riverboat"] = {
82457,
},
["Sprout No More: Ground Eruption then Despawn Aura"] = {
82458,
},
["Dragonmaw Port Celebration"] = {
82472,
},
["Dragonmaw Portal Visibility"] = {
82477,
},
["Above My Pay Grade: Taxi Flight"] = {
82501,
},
["Раскопки Лиги исследователей: полет на транспорте"] = {
82504,
},
["Пятьдесят ударов кнутом"] = {
82506,
},
["Взгляд Чо"] = {
82518,
86028,
},
["Пять ударов кнутом"] = {
82522,
},
["Взгляд Галла"] = {
82523,
86029,
},
["Неистовство Чо'Галла"] = {
82524,
86027,
},
["Cosmetic - Earth Channel (Omni w/World effects)"] = {
82526,
},
["Submarine Bubbles Sideways"] = {
82527,
},
["Каменящий удар"] = {
82528,
82534,
},
["Лучи из глаз"] = {
82529,
},
["Разворот к случайному игроку"] = {
82530,
82532,
1304503,
},
["Окутывающая тьма"] = {
82531,
125760,
220308,
287876,
404171,
404173,
404176,
1226844,
1244997,
1264505,
1264522,
},
["Sprout No More: Summon War Guardian"] = {
82535,
},
["Боевой страж"] = {
82537,
},
["OLD_Kill Command"] = {
82538,
},
["Фетиш Мейвики"] = {
82540,
},
["Безнаказанность Сумеречного Молота"] = {
82548,
},
["Summon Zoltrik + Drake"] = {
82553,
},
["Boulder Aura"] = {
82555,
82556,
},
["Camera Channel Beam"] = {
82557,
106506,
},
["Canyon Ettin Spawn Spell"] = {
82558,
},
["Canyon Ettin Despawns"] = {
82561,
},
["Снижение скорости"] = {
82562,
126159,
},
["Отрезать кусок мяса"] = {
82563,
106020,
442615,
},
["Lift Boulder Ride"] = {
82566,
},
["Generic Guardian Aura, Trigger 98"] = {
82568,
},
["Make Pet Wait"] = {
82569,
},
["Make Pet Follow"] = {
82570,
},
["Cosmetic - Shaman Rocks"] = {
82571,
},
["Twilight Snare North"] = {
82572,
},
["Twilight Snare West"] = {
82573,
},
["Twilight Snare South"] = {
82574,
},
["Twilight Snare East"] = {
82575,
},
["Twilight Snare Beam"] = {
82576,
},
["Reverse Cast Ride Camera Bunny (Seat 4)"] = {
82581,
84318,
},
["Ride Camera - Seat 4"] = {
82582,
94066,
},
["Kraken Camera Bunny Beam"] = {
82583,
},
["Ride Vehicle (Kraken vs Neptulon)"] = {
82584,
},
["Призыв каменного дракона"] = {
82586,
90287,
94614,
},
["Удушье от дымовой шашки"] = {
82589,
},
["Forcecast Summon Drakes"] = {
82590,
},
["Cancel Bravo Company Field Kit"] = {
82591,
82592,
},
["Агрессивная стойка"] = {
82604,
},
["High Priest Venoxis: Summon Balloon (H)"] = {
82605,
},
["High Priest Venoxis: Summon Plane (A)"] = {
82606,
},
["High Priest Venoxis: Teleport Out A"] = {
82607,
},
["Биплан Лиги исследователей"] = {
82609,
},
["Рывок свинобраза"] = {
82610,
},
["Мстительный удар"] = {
82611,
},
["Orc Carrying Hay Bail"] = {
82612,
},
["Bailing Hay"] = {
82614,
},
["Сосредоточенные удары"] = {
82615,
82616,
124982,
124983,
255628,
255632,
384760,
},
["Portal to Dragonmaw Visual"] = {
82620,
},
["Orgrimmar Portal to Dragonmaw"] = {
82621,
},
["Вековечная чума"] = {
82622,
82637,
82640,
},
["Rescue the Stonefather... and Flint: Left Hand Chains"] = {
82623,
},
["Rescue the Stonefather... and Flint: Right Hand Chains"] = {
82624,
},
["Заземленный плазменный щит"] = {
82626,
84427,
},
["Forcecast Despawn Trigger"] = {
82628,
},
["Повышенный урон по башне"] = {
82629,
},
["Поглощение крови Древнего бога"] = {
82630,
82634,
82659,
},
["Пламенная эгида"] = {
82631,
244383,
246707,
},
["Огненный прыжок"] = {
82635,
173220,
173221,
},
["Занимающееся пламя"] = {
82636,
82639,
82643,
163284,
282037,
},
["Sauranok is Visible"] = {
82638,
},
["Огненный слизнюк"] = {
82644,
94730,
},
["Элементиевый дракончик"] = {
82645,
84418,
},
["Be Raptor: Freeze Hatchling"] = {
82646,
},
["Weather - Heavy Rain"] = {
82651,
},
["Ride Vehicle (Force Owner to Ride, No Restrictions)"] = {
82653,
88197,
213174,
},
["Пылающая кровь"] = {
82660,
82662,
96326,
96330,
98957,
105401,
105408,
131040,
143781,
143782,
143783,
143784,
213686,
238988,
353236,
390213,
},
["Печать огня"] = {
82663,
98006,
204513,
204596,
204598,
208710,
228973,
320794,
389787,
389810,
425672,
430644,
430645,
430646,
430647,
430648,
},
["Сердце льда"] = {
82665,
82667,
209707,
209721,
287460,
287461,
289220,
289221,
},
["Шипованный щит"] = {
82671,
},
["Неправильная телепортация"] = {
82674,
1220498,
},
["Teleport (DND)"] = {
82677,
82678,
82679,
82680,
82681,
94962,
95063,
95064,
95065,
95066,
95067,
95068,
95069,
95070,
95071,
95072,
95073,
95074,
95075,
95076,
95077,
95078,
95079,
95080,
95081,
95082,
95083,
95084,
95085,
95086,
95087,
95088,
95089,
95090,
95091,
95092,
95093,
95094,
95095,
95096,
95097,
95098,
95099,
95100,
95101,
95102,
95103,
95104,
95105,
95106,
95107,
95108,
95109,
95110,
95111,
95112,
95113,
95114,
95115,
95116,
95117,
95118,
95119,
95120,
95121,
95122,
95123,
95124,
95125,
95126,
95127,
95128,
95129,
95130,
95131,
95132,
95133,
95134,
95135,
95136,
95137,
95138,
95139,
95140,
95141,
95142,
95143,
95144,
95145,
95146,
95147,
95148,
95149,
95150,
95151,
95152,
95153,
95154,
95155,
95156,
95157,
95158,
95159,
95160,
95161,
95162,
147465,
147467,
147468,
147469,
147470,
147471,
147472,
147473,
147475,
210765,
210767,
210771,
210775,
210776,
210778,
210782,
210785,
210793,
},
["Бросок динамитной шашки"] = {
82698,
},
["Взрыв противопехотной мины"] = {
82702,
278944,
},
["Притяжение приливов"] = {
82703,
},
["Удар с броском"] = {
82704,
},
["Микстура Пипа"] = {
82705,
91106,
},
["Крепкий сон"] = {
82706,
169668,
},
["Placeholder's Teleport Start"] = {
82709,
128799,
301011,
301062,
},
["Мозговой слизнюк"] = {
82710,
},
["Бегство в тень"] = {
82715,
},
["Создание водянчиков"] = {
82718,
},
["Spawn Waterling"] = {
82719,
},
["Reverse Cast Ride Vehicle (HC) on Demon Creator"] = {
82721,
203470,
},
["Око шторма"] = {
82724,
89107,
136824,
192304,
192305,
200682,
200715,
200901,
200902,
200906,
200911,
203955,
203963,
263795,
295919,
296393,
300498,
300499,
372963,
376129,
387620,
1235836,
1235840,
1239315,
},
["Сумеречная атака"] = {
82725,
82743,
},
["Twilight Strafe Master"] = {
82727,
},
["Дыхание сумеречного огня"] = {
82730,
85349,
},
["Twilight Flame Breath Aura"] = {
82740,
85350,
},
["Twilight Flame Breath Timer"] = {
82741,
},
["Клеймо немоты"] = {
82744,
},
["Вымораживание"] = {
82746,
92548,
388316,
388379,
388381,
388459,
391804,
1247798,
},
["Топор раскола земли"] = {
82747,
},
["Зелье мучений"] = {
82750,
93585,
277111,
},
["Гидрокопье"] = {
82752,
106097,
106098,
106241,
106250,
125988,
396904,
396906,
397801,
397888,
},
["Ритуал кровопролития"] = {
82753,
93587,
},
["Нечестивые пиявки"] = {
82754,
},
["Вызов нечестивых пиявок"] = {
82757,
},
["Twilight Flame Breath Timer, Short"] = {
82758,
},
["Микстура управляемой ярости"] = {
82759,
},
["Прыжок Левиафана"] = {
82761,
},
["Инфекция чумы"] = {
82768,
82769,
},
["Flight Start Trigger"] = {
82770,
},
["Deepholm - Stormstone Visual"] = {
82771,
82780,
},
["Flight Start Yell Trigger"] = {
82773,
},
["Инженерное дело (прославленный мастер)"] = {
82775,
},
["Драконий прыжок!"] = {
82776,
82779,
93807,
93808,
},
["Огненный натиск"] = {
82777,
88558,
100794,
100795,
1249530,
},
["Reverse Cast Ride Vehicle, Seat 2"] = {
82778,
106617,
319954,
},
["Recover the Fallen: Loot FX"] = {
82781,
},
["Очень смешно"] = {
82783,
},
["Выпивоха"] = {
82784,
},
["Резиновость"] = {
82785,
},
["Naz'jar's Beam 01"] = {
82787,
},
["Искусная маскировка под растение"] = {
82788,
},
["Mouth Tunnel"] = {
82790,
},
["Вызов кроколиска"] = {
82791,
},
["Вызов сокола"] = {
82792,
},
["Огненный веер"] = {
82794,
277113,
},
["Очень сильные ожоги"] = {
82795,
},
["Смертельная хватка"] = {
82796,
},
["Прыжок с укусом"] = {
82797,
98701,
248471,
},
["Глаза навыкате"] = {
82798,
},
["Мощный феромон мурлоков"] = {
82799,
},
["Кирка штейгера"] = {
82801,
},
["Шквальное иссечение"] = {
82802,
82803,
207658,
207659,
415568,
415570,
},
["Anduin Wrynn Quest Invis"] = {
82804,
},
["Murloc Pheromone Mass Trigger"] = {
82805,
},
["Сопровождение принца"] = {
82806,
},
["Великолепие"] = {
82807,
82808,
},
["Андуин в тронном зале"] = {
82809,
},
["Дикая спора"] = {
82810,
},
["Видения скверны"] = {
82811,
},
["Wind-devil Escort Credit"] = {
82814,
},
["Ледяное сопротивление"] = {
82817,
},
["Face Away From Current Target"] = {
82818,
},
["Face Away From Me"] = {
82819,
},
["Поле невидимости"] = {
82820,
84348,
84424,
},
["Summon Anduin [Throne Room]"] = {
82823,
},
["Recover the Fallen: Summon Laughing Sister's Corpse"] = {
82824,
},
["Force Player to Update Auras"] = {
82826,
103068,
},
["Call Lightning Impact"] = {
82827,
},
["Удушающая пыль"] = {
82829,
192799,
192800,
},
["Dust Explosion State"] = {
82831,
},
["Токсикология"] = {
82832,
82833,
},
["Sand Vortex (Double w/ Offset)"] = {
82835,
},
["Уязвимость"] = {
82840,
118676,
124802,
160734,
170967,
179512,
183239,
229495,
238247,
282010,
286004,
286186,
307197,
337666,
344742,
373702,
373705,
383891,
389976,
1253045,
1257011,
1289510,
1292190,
},
["Каменный налом"] = {
82841,
},
["Ride Rocket Rescue Balloon"] = {
82842,
},
["Uldum Lightning Storm Cloud (Large)"] = {
82843,
},
["Токсичный выстрел"] = {
82844,
},
["The Axe of Earthly Sundering: Axe Return"] = {
82845,
},
["Апокалиптические видения"] = {
82846,
},
["Cosmetic - Target Impact Emote - Point (Animation Only)"] = {
82849,
},
["Пылающий закрепитель"] = {
82850,
},
["One With the Ground: Summon Ground Vehicle"] = {
82852,
},
["Единое целое с землей"] = {
82853,
},
["Разрушение поля"] = {
82854,
},
["Инфернальный прыжок"] = {
82856,
82857,
87645,
87647,
87650,
87653,
1242371,
1242378,
1277058,
1277094,
},
["Инфернальный рывок"] = {
82859,
82860,
88579,
},
["Summon Stickbone Berserker"] = {
82861,
},
["One With the Ground: Ground Vehicle Burrow Aura"] = {
82863,
},
["Impaling Slam Protection"] = {
82864,
},
["Превращение в элементаля воздуха"] = {
82865,
},
["Рождение после смерти"] = {
82866,
85981,
},
["Ловушка Сумеречного Молота"] = {
82869,
83852,
},
["Summon Anduin's Gryphon"] = {
82870,
},
["Caustic Slime Targeting"] = {
82871,
},
["Summon Stickbone Berserker: Missile"] = {
82875,
},
["Закрытие трещины"] = {
82878,
},
["Ближняя атака Химерона"] = {
82879,
},
["Shadowflame State"] = {
82880,
},
["Godfrey's Glasses"] = {
82888,
},
["Смертность"] = {
82890,
82934,
},
["Summon Vashj'ir Whirlpool Vehicle"] = {
82891,
},
["Update Bind to Greymane Manor"] = {
82892,
},
["Update Zone Auras - AoE"] = {
82896,
},
["Телепортация в зону вихря"] = {
82903,
},
["Способности Химерона"] = {
82904,
},
["Summon Vashj'ir Whirlpool Vehicle Trigger"] = {
82905,
},
["Caustic Slime Missile"] = {
82913,
},
["Зараженная кровь"] = {
82914,
156368,
},
["Телепорт 2"] = {
82916,
},
["Respect for the Fallen: Loot FX - Delgren the Purifier"] = {
82917,
},
["Фонтан порчи"] = {
82919,
},
["Ураганный обстрел"] = {
82921,
106729,
106866,
106885,
147088,
147122,
147131,
147132,
147133,
147135,
147138,
147139,
147140,
156640,
156641,
156657,
156659,
156660,
156821,
197786,
197787,
197788,
229283,
229285,
229286,
229287,
229288,
229290,
229291,
235077,
235078,
240230,
249666,
249667,
249668,
249671,
254996,
262521,
262548,
},
["Ever So Lonely: Rope Channel"] = {
82922,
},
["Living Bomb Explosion"] = {
82923,
},
["Twin Peaks Instakill"] = {
82927,
135352,
135354,
},
["A Little Oomph: Cauldron Explosion"] = {
82933,
},
["A Little Oomph: Cauldron Projectile"] = {
82936,
},
["Пиратство"] = {
82942,
},
["Cosmetic Ice Block"] = {
82950,
},
["AoBB: Drunken Singing Worgen Pirate"] = {
82951,
},
["Пружины"] = {
82952,
},
["Чернила Озумата"] = {
82953,
},
["Призыв подводного ловчего Азжентуса"] = {
82956,
},
["Sira'kess Ping 000"] = {
82957,
},
["Sira'kess Ping 000 (Master)"] = {
82958,
},
["The Wolf - Player Switches Seats"] = {
82959,
},
["Ulthok Intro Jump"] = {
82960,
},
["Has Candy"] = {
82961,
82962,
82966,
},
["Durak Trigger"] = {
82963,
},
["Lady Naz'jar Ping 000"] = {
82964,
},
["Lady Naz'jar Ping 000 (Master)"] = {
82965,
},
["Lady Naz'jar Ping 001"] = {
82967,
},
["Lady Naz'jar Ping 001 (Master)"] = {
82968,
},
["Durak's Transform"] = {
82969,
},
["Has Candy - Can I Has Some?"] = {
82970,
},
["Spirit of Agamaggan"] = {
82971,
},
["Бьющееся окно"] = {
82974,
},
["Summon Zin'jatar Fathom-Stalker"] = {
82975,
},
["Summon Idra'kess Slaver"] = {
82976,
},
["Summon Sira'kess Tide Priestess"] = {
82977,
},
["Cosmetic - Alpha State 25%"] = {
82978,
110277,
110533,
},
["Generic Quest Invisibility, Magic"] = {
82979,
},
["Submarine Ambient"] = {
82983,
},
["Northern Tunnel Exlusion Aura"] = {
82990,
},
["Northwest Terrace Exlusion Aura"] = {
82991,
},
["Liam Camera"] = {
82993,
},
["Forcecast Liam Camera"] = {
82994,
},
["Summon Rescue Balloon, Horde"] = {
82995,
},
["Ride Tentacle"] = {
82996,
83040,
},
["Forcecast Summon Rescue Balloon, Horde"] = {
82997,
},
["Sambino's Air Supply Rope"] = {
82998,
},
["See Quest Invis 14"] = {
82999,
83365,
84035,
84501,
86876,
89153,
91947,
98352,
98549,
105157,
106475,
119306,
124264,
},
["Defending the Rift Kill Credit"] = {
83000,
},
["Зараженное оружие"] = {
83011,
},
["Предвкушение битвы"] = {
83020,
83022,
225750,
225751,
},
["Shapeshift Check"] = {
83023,
},
["Naz'jar vs. Sub 01"] = {
83024,
},
["Surveyor Dies"] = {
83025,
},
["Camera Transform - Vashj'ir - Naz'jar vs HORDE Sub"] = {
83026,
},
["Teleport HORDE Camera Vehicle"] = {
83028,
},
["Horde Sub Camera Bunny Beam"] = {
83029,
},
["Horde Sub Camera Bunny Beam 01"] = {
83030,
},
["Post-Sub Drown Effect (HORDE)"] = {
83031,
},
["Transfer to Neptulon Event - HORDE"] = {
83032,
},
["Phase 20 - Neptulon Event - Alliance"] = {
83033,
},
["AOE Summon Player Camera HORDE"] = {
83034,
},
["Summon Camera Bunny - HORDE"] = {
83035,
},
["Naz'jar Camera Bunny Beam H"] = {
83036,
},
["Kraken Camera Bunny Beam HORDE"] = {
83037,
},
["Naz'jar's Beam HORDE 00"] = {
83038,
},
["Ride Vehicle (Kraken vs Neptulon) HORDE"] = {
83039,
},
["Naz'jar's Beam 01 HORDE"] = {
83041,
},
["Quest Invisibility Detection 6"] = {
83042,
102612,
},
["Invisibility Detection 8"] = {
83043,
},
["AOE See Quest Invis 8"] = {
83044,
},
["AOE See Quest Invis 6"] = {
83045,
},
["Выброс облака"] = {
83048,
83051,
83790,
124065,
420115,
420119,
420120,
420129,
420131,
420133,
},
["Dun Morogh - Coldridge Valley - Judgment Credit Force Cast"] = {
83052,
},
["Dun Morogh - Coldridge Valley - Judgment Credit Periodic"] = {
83053,
},
["Cosmetic Frost Effect"] = {
83056,
},
["Cosmetic Frost Cloud Effect"] = {
83065,
},
["Baby Back"] = {
83072,
109810,
},
["Player Bails Cue"] = {
83075,
96614,
96746,
115558,
},
["I Ain't Sayin'...: Corn Aura"] = {
83076,
},
["I Ain't Sayin'...: Apple Aura"] = {
83079,
},
["Generic Quest Invisibility 15"] = {
83080,
},
["See Quest Invis 15"] = {
83081,
83671,
84712,
86879,
89184,
91948,
98361,
98550,
105158,
106493,
119307,
124265,
},
["Summon Zombies"] = {
83086,
},
["Слизистая кожа"] = {
83088,
410933,
410936,
},
["Moonfire Spam"] = {
83091,
},
["Earth Burrow"] = {
83095,
118646,
281397,
},
["Грозовой разрядник"] = {
83099,
89666,
89667,
89668,
89690,
96698,
105342,
105343,
109180,
116569,
123489,
156498,
156501,
156505,
156507,
156509,
156733,
168391,
168466,
197209,
197568,
210689,
211466,
211499,
212943,
356703,
359032,
372142,
372839,
374873,
374875,
385313,
385314,
385316,
386178,
386179,
386180,
443471,
443472,
443473,
443498,
443503,
1249381,
1316412,
1316413,
1316415,
},
["Cancel Mod Aura Vision"] = {
83102,
85559,
131366,
},
["Latent Disease: Summon Plague Tangle"] = {
83105,
},
["Ручная граната"] = {
83108,
},
["The Endless Flow: Kill Credit"] = {
83109,
},
["Tol'vir Land Mine Visual"] = {
83110,
},
["Land Mine Player Search Trigger"] = {
83111,
},
["Land Mine Player Search Effect"] = {
83112,
},
["Злые намерения"] = {
83113,
},
["Irresistible Pool Pony: Summon Naga Hatchling 03"] = {
83115,
},
["Irresistible Pool Pony: Summon Naga Hatchling 04"] = {
83116,
},
["I am a Twilight Portal"] = {
83117,
},
["Ozumat Ride Aura"] = {
83119,
},
["Ozumat Globe Impact"] = {
83120,
},
["Summon Andorhal Deathguard"] = {
83121,
},
["Бросок противопехотных мин"] = {
83122,
},
["Ozumat Globe Impact Periodic"] = {
83126,
},
["Shockwave Stalker Visual"] = {
83127,
},
["Shockwave Visual Periodic Summon Effect"] = {
83128,
},
["Shockwave Visual Periodic Summon Trigger"] = {
83129,
},
["Summon Shockwave Target N"] = {
83131,
},
["Summon Shockwave Target S"] = {
83132,
},
["Summon Shockwave Target E"] = {
83133,
},
["Summon Shockwave Target W"] = {
83134,
},
["Summon Andorhal Defender"] = {
83135,
},
["Брутальный рассекающий удар"] = {
83136,
83939,
},
["Mod Speed 100%"] = {
83141,
},
["Irresistible Pool Pony: Loot FX"] = {
83142,
},
["Forsaken Trooper Master Script"] = {
83149,
83997,
84139,
84140,
},
["Forsaken Trooper (Male, Human 01)"] = {
83150,
},
["Поглощение шторма"] = {
83151,
},
["Forsaken Trooper (Female, Human 01)"] = {
83152,
},
["Скорость плавания 65"] = {
83159,
},
["Forsaken Trooper (Male, Human 02)"] = {
83163,
},
["Forsaken Trooper (Male, Human 03)"] = {
83164,
},
["Forsaken Trooper (Male, Human 04)"] = {
83165,
},
["Forsaken Trooper (Female, Human 02)"] = {
83166,
},
["Forsaken Trooper (Female, Human 03)"] = {
83167,
},
["Forsaken Trooper (Female, Human 04)"] = {
83168,
},
["Грозовая буря"] = {
83170,
83406,
83414,
83446,
84512,
84616,
188212,
},
["Магическая ловушка"] = {
83171,
83644,
},
["Поиск белохвостой лисицы"] = {
83172,
},
["Воскрешение Отрекшегося"] = {
83173,
83993,
84143,
84197,
85197,
85411,
85950,
274625,
},
["Аура поиска белохвостой лисицы"] = {
83174,
},
["Попятиться"] = {
83175,
177586,
177958,
248724,
250247,
262090,
},
["Установка бочонка Дитерса"] = {
83176,
},
["Who Needs Cauldrons: Drum Placed"] = {
83230,
},
["Felstone Field - Green Radiation (Very Large)"] = {
83234,
},
["Hurl"] = {
83235,
83236,
},
["Cosmetic - Purple Vertex State"] = {
83237,
},
["White Black Hole"] = {
83238,
},
["Рывок к окну"] = {
83240,
83653,
},
["Прыжок на землю"] = {
83241,
83652,
162742,
355533,
359091,
359099,
1285628,
},
["Призыв питомца 2"] = {
83242,
},
["Призыв питомца 3"] = {
83243,
},
["Призыв питомца 4"] = {
83244,
},
["Призыв питомца 5"] = {
83245,
},
["See Quest Invis 11"] = {
83304,
83937,
84890,
84907,
85356,
85753,
85806,
85967,
86836,
87007,
87425,
87692,
89700,
90845,
91868,
97466,
98510,
102400,
106472,
109100,
117501,
124261,
127678,
129211,
131438,
151381,
},
["Generic Quest Invisibility 11"] = {
83305,
},
["See Quest Invis 12"] = {
83322,
83938,
85797,
86837,
87428,
97523,
98512,
102521,
106473,
124262,
127679,
},
["Generic Quest Invisibility 12"] = {
83323,
},
["Сильный удар об стену"] = {
83339,
},
["Summon Murloc Add Periodic"] = {
83357,
83416,
},
["Summon Murloc Add Effect"] = {
83358,
},
["Summon Murloc Add Trigger"] = {
83360,
},
["Тотем огня"] = {
83361,
120217,
},
["Deepholm - Intro Camera"] = {
83362,
},
["Generic Dummy Channel"] = {
83363,
},
["See Quest Invis 13"] = {
83364,
84019,
85818,
86875,
91898,
98344,
98513,
105156,
106474,
119305,
124263,
127680,
},
["Рев деметродона"] = {
83367,
224933,
},
["Throw Visual"] = {
83371,
},
["Тотем земли"] = {
83373,
120218,
},
["Тотем воды"] = {
83374,
97499,
120214,
},
["Тотем воздуха"] = {
83375,
120219,
443880,
},
["Место 3"] = {
83376,
},
["Force Cast Seat 3"] = {
83377,
},
["Место 4"] = {
83379,
},
["Force Cast Seat 4"] = {
83380,
},
["Паровая скважина"] = {
83382,
83383,
92399,
92401,
147865,
147866,
153160,
222091,
222092,
293602,
393751,
393752,
393997,
},
["Welcome to Silverpine Credit"] = {
83384,
},
["Forcecast Intro Camera"] = {
83390,
},
["Maruut Conversation Credit"] = {
83407,
},
["I Ain't Sayin': Summon Thrashing Pumpkin"] = {
83409,
},
["I Ain't Sayin': Summon Pome Wraith"] = {
83410,
},
["I Ain't Sayin': Summon Corn Stalker"] = {
83411,
},
["Force Flying"] = {
83412,
},
["Dark Ranger Velonara Shadow Channel Cathedral gjc"] = {
83413,
},
["Подчинение воли"] = {
83432,
84246,
154527,
188177,
406771,
},
["Summon Lt Add Effect"] = {
83435,
},
["Summon Lt Add Periodic"] = {
83436,
},
["Summon Lt Add Trigger"] = {
83437,
},
["Summon Caster Add Periodic"] = {
83440,
},
["Summon Caster Add Trigger"] = {
83441,
},
["Summon Caster Add Effect"] = {
83442,
},
["Освободить дракона"] = {
83447,
83589,
83590,
83591,
},
["Aquatic Form (Visual)"] = {
83448,
},
["Force Player to Summon Anduin"] = {
83451,
},
["Сопровождение Зен'Кики"] = {
83456,
83819,
},
["Без затрат маны, восстановление маны"] = {
83458,
},
["Опутывающая хватка"] = {
83463,
159068,
169632,
169635,
},
["Волшебные цепи"] = {
83464,
83467,
84238,
86802,
86803,
86805,
},
["Shockwave Summon Search"] = {
83466,
},
["Elemental Spawn Effecct"] = {
83469,
},
["Инструктор по чародейским стрелам"] = {
83470,
},
["Хлещущие ветра"] = {
83472,
83498,
375569,
},
["Cyclone Aggro"] = {
83475,
},
["Eject Passengers 3-8"] = {
83477,
},
["Water Explosion (Down)"] = {
83479,
},
["Stormcaller Ping"] = {
83483,
},
["The Worst Druid: Wildlife Kill"] = {
83484,
},
["Zen'Kiki Guardian Aura"] = {
83485,
},
["Sharpbeak Taxi - Camp to Jintha'Alor - Force Cast"] = {
83486,
},
["Цепь"] = {
83487,
90106,
122071,
144171,
152686,
154200,
154201,
155751,
155753,
159528,
159531,
169946,
175770,
175774,
178670,
179847,
182257,
182383,
191992,
192104,
202024,
202025,
211409,
234022,
234023,
237616,
255821,
255822,
321096,
347160,
347637,
1311852,
1311853,
1311854,
},
["Расстрел"] = {
83489,
83490,
306740,
},
["Вызов ветров"] = {
83491,
},
["Благословение Ал'акира"] = {
83493,
},
["Taxi: Aerie Peak to Stormfeather Outpost"] = {
83496,
},
["Стеклянная шкура"] = {
83497,
},
["Кружащиеся ветра"] = {
83500,
160948,
167203,
296389,
328576,
359592,
},
["Вечное пламя"] = {
83503,
156322,
187053,
187054,
337516,
461432,
},
["Гниль Озумата"] = {
83506,
83518,
83525,
83561,
83585,
83607,
83608,
83672,
},
["Безудержная мощь"] = {
83507,
299150,
299151,
},
["Без затрат маны"] = {
83511,
},
["Вылечите меня!"] = {
83514,
83517,
84281,
},
["Freeing Slave"] = {
83522,
},
["Погибельный дурман"] = {
83523,
},
["Вызов гнили Озумата"] = {
83524,
83606,
},
["Искрящиеся пески"] = {
83567,
},
["[DND] Falling"] = {
83569,
},
["Отвар гнили"] = {
83573,
83575,
},
["Кислотные выделения"] = {
83574,
},
["Допрос с пристрастием"] = {
83577,
},
["Заземление"] = {
83581,
116610,
139252,
194899,
428829,
428852,
428854,
428860,
443957,
1233239,
},
["Summon Forsaken Bat"] = {
83584,
},
["Блуждание в забытьи"] = {
83586,
},
["Допросить раба"] = {
83588,
},
["Появление служителя Земли"] = {
83593,
},
["Движение сквозь тень"] = {
83599,
},
["Forsaken Bat Aura"] = {
83600,
},
["Растяжение времени"] = {
83601,
210339,
210345,
233296,
233297,
233298,
357170,
361029,
393828,
396194,
410352,
410355,
413924,
414356,
},
["Throw Land Mines Summon"] = {
83602,
},
["Каменящее прикосновение"] = {
83603,
},
["Summon Hearthglen Mustang"] = {
83604,
},
["Ржание"] = {
83605,
},
["Атрофический яд"] = {
83609,
381637,
392388,
},
["Human Carrying a Barrel"] = {
83610,
},
["Слепящая Пустота"] = {
83611,
},
["Порывистые ветра"] = {
83612,
84092,
},
["Human Carrying a Plank"] = {
83615,
},
["Spider Slay"] = {
83621,
},
["Электроудар"] = {
83624,
83625,
164072,
164073,
},
["Кровавая баня"] = {
83639,
83640,
90394,
90395,
90923,
90925,
113344,
169492,
186727,
186728,
197039,
335096,
461288,
473995,
474335,
},
["Spider Slay Kill Credit"] = {
83642,
},
["Ледяная пена"] = {
83643,
83645,
},
["Throw Land Mines Target Trigger"] = {
83646,
},
["Summon Kite Add Effect"] = {
83647,
},
["Summon Kite Add Trigger"] = {
83648,
},
["Summon Kite Add Periodic"] = {
83649,
},
["Яростный удар"] = {
83650,
121445,
129564,
159035,
166783,
256607,
276707,
277593,
293580,
310032,
310033,
310103,
310104,
341349,
344980,
361204,
361208,
361209,
361288,
361327,
375929,
400959,
1251714,
},
["Kite Add Spawn Speed"] = {
83651,
},
["Могучий кулак"] = {
83654,
83655,
117219,
141104,
},
["Вызов пылающих духов"] = {
83656,
},
["Огненный сглаз"] = {
83657,
},
["Summon Temple Finale Camera"] = {
83659,
},
["Вызов дракона"] = {
83660,
105748,
105749,
105750,
105916,
190708,
},
["Test Missile"] = {
83663,
},
["Дыхание Користразы"] = {
83664,
},
["Kte Add Visual"] = {
83665,
},
["Проверка Хладовея"] = {
83674,
},
["Cue Anduin Interrogation"] = {
83679,
},
["Set Health (Random 75-100%)"] = {
83680,
},
["Огненный хлыст"] = {
83690,
170080,
171084,
},
["Прелюдия к огненному хлысту"] = {
83694,
},
["Temple Finale Camera Timer"] = {
83696,
},
["Ящик трогга"] = {
83699,
},
["Phase Shift: Temple Completion"] = {
83700,
},
["Призыв берсерков"] = {
83701,
},
["Cosmetic - Uldum Statue Anim Kit"] = {
83702,
87617,
87640,
},
["На поверхности"] = {
83704,
},
["Допрос Андуина"] = {
83708,
},
["Fiery Wings"] = {
83729,
},
["Cosmetic - Fire Beam State Base"] = {
83740,
},
["Cosmetic - Frost Beam State Base"] = {
83741,
},
["Cosmetic - Lightning Beam State Base"] = {
83742,
},
["Cosmetic - Twilight Fire Beam State Base"] = {
83743,
},
["Защита от магии воды"] = {
83745,
},
["Защита от магии воздуха"] = {
83746,
},
["Грибное уменьшение"] = {
83747,
},
["Summon Deathstalker Yorick"] = {
83751,
},
["Summon Crowley"] = {
83752,
84055,
85877,
},
["Summon Bloodfang"] = {
83753,
84054,
85878,
90209,
},
["Despawn All Summons"] = {
83754,
83770,
83840,
83935,
84011,
84065,
84066,
84173,
84174,
84940,
85080,
85165,
85166,
85520,
85865,
88763,
88794,
89294,
89982,
90127,
90131,
90204,
90414,
90749,
91357,
91392,
91606,
94430,
97583,
110766,
129857,
168608,
},
["Cancel Summon"] = {
83755,
},
["Summon Hiding Spot"] = {
83756,
},
["Fight Fire and Water and Air with...: Haethen Kaul - Dummy Waterbolt"] = {
83757,
},
["Fight Fire and Water and Air with...: Haethen Kaul - Dummy Firebolt"] = {
83758,
},
["Fight Fire and Water and Air with...: Haethen Kaul - Dummy Airbolt"] = {
83759,
},
["Spider Slay Aura"] = {
83761,
},
["Summon Crowley/Bloodfang Master"] = {
83762,
},
["Armoire Camera"] = {
83763,
83764,
84103,
84111,
},
["Fight Fire and Water and Air with...: Haethen Kaul - Dummy Earthbolt"] = {
83765,
},
["Bear Form (Visual)"] = {
83766,
},
["Armore Camera"] = {
83768,
83769,
84104,
84112,
},
["Мустанг Дольного Очага"] = {
83771,
},
["Conversation Trigger 01"] = {
83773,
83774,
83782,
84076,
},
["Conversation Trigger 02"] = {
83775,
83777,
83955,
84077,
85602,
},
["Conversation Trigger 03"] = {
83779,
83787,
85604,
},
["Дротик с токсичным ядом"] = {
83780,
},
["Reverse Cast Ride Vehicle"] = {
83781,
83904,
84109,
84470,
84898,
91945,
119963,
183933,
192549,
198177,
211703,
255427,
255428,
258344,
289028,
292278,
296886,
304226,
305113,
},
["Conversation Trigger 04"] = {
83784,
85202,
85606,
},
["Kill Credit Yorick"] = {
83786,
},
["Hide in Armoire"] = {
83788,
},
["Stamp On Mushroom"] = {
83789,
},
["Воздушная стрела"] = {
83791,
83822,
},
["Наполнение мешочка верлокской чудоросли"] = {
83792,
},
["Armoire Invis"] = {
83793,
},
["Грибная мания"] = {
83796,
},
["Kirtonos Spit"] = {
83797,
},
["Стрела Земли"] = {
83799,
},
["Gargoyle Spit Aura"] = {
83800,
},
["Лужегриб"] = {
83803,
},
["Гриб-ловушка"] = {
83804,
},
["Грибег"] = {
83805,
},
["Cosmetic - Air Channel"] = {
83809,
},
["Cosmetic - Water Channel"] = {
83810,
237594,
279908,
},
["Cosmetic - Fire Channel"] = {
83811,
},
["Captive Plaguebear Freed"] = {
83813,
},
["Крошащаяся земля"] = {
83824,
165314,
165346,
},
["Skitterweb Web"] = {
83826,
83827,
},
["Cow Innards Visible"] = {
83828,
},
["Пьяный морской волк"] = {
83829,
83831,
83832,
},
["Cosmetic Wildhammer Fog"] = {
83830,
},
["Summon Orc Crate"] = {
83835,
},
["Summon Twilight Striker"] = {
83836,
},
["Подобрать орочий ящик"] = {
83837,
83838,
},
["Орк-юнга"] = {
83839,
},
["Kill Credit Sea Dog Crate"] = {
83843,
},
["End Ambush"] = {
83846,
},
["Размещение мяса василиска"] = {
83851,
},
["North Tide's Fire"] = {
83859,
},
["Каменный шип"] = {
83861,
170925,
170926,
170927,
170928,
263180,
263185,
263189,
343060,
343063,
343067,
369674,
},
["Sea Pup Trigger"] = {
83865,
},
["Random Aggro"] = {
83878,
},
["Idle 1.25 sec - Explode"] = {
83880,
83881,
},
["Разрушение ворот"] = {
83883,
},
["Twilight Gate Complete"] = {
83886,
},
["Elemental Gate Complete"] = {
83887,
},
["Mulgore - Coldridge Valley - Judgment Credit Periodic"] = {
83888,
},
["Idle 1.50 sec - Explode"] = {
83890,
83891,
},
["Idle 1.75 sec - Explode"] = {
83892,
83893,
},
["Idle 2 sec - Explode"] = {
83894,
83895,
},
["Consumption Effect"] = {
83900,
},
["Бросок бочки"] = {
83901,
131406,
131851,
155437,
156282,
203574,
334334,
1237849,
},
["Release Diseased Mutant Bush Chicken"] = {
83902,
},
["Взрыв цыпленка-бройлера!"] = {
83903,
},
["Ettin's Mouth"] = {
83907,
},
["Clear Tidal Surge"] = {
83909,
},
["Cancel Consumption Ride"] = {
83911,
},
["Entering Aura"] = {
83912,
},
["Leaving Aura"] = {
83913,
},
["Пронзание разума"] = {
83915,
126919,
145550,
154415,
157043,
171852,
175812,
194519,
194527,
201038,
201039,
204028,
235825,
451391,
451392,
451393,
451394,
},
["Eavesdropping Credit"] = {
83916,
},
["Бросок сюрикэна"] = {
83918,
114014,
118914,
193411,
193412,
1269343,
1269680,
},
["Free Webbed Victim"] = {
83919,
83921,
83927,
},
["Обработанный грогом клинок"] = {
83930,
},
["Призыв Визгуна Младшего"] = {
83932,
},
["Разместить знамя Служителей Земли"] = {
83934,
},
["Скорое возвращение"] = {
83944,
},
["Быстрый и мертвый"] = {
83950,
84559,
},
["Гильдейская почта"] = {
83951,
},
["Теневой покров"] = {
83952,
1272271,
1272582,
},
["Во имя справедливости"] = {
83953,
118483,
},
["Жгучее дыхание"] = {
83956,
163332,
163333,
170457,
170458,
},
["Танцующее пламя"] = {
83957,
83962,
84106,
120348,
149975,
149980,
150529,
217603,
217607,
246654,
},
["Мобильный банк"] = {
83958,
},
["Дело чести"] = {
83959,
83960,
},
["Реплика Агаты"] = {
83978,
},
["Узы валь'кир"] = {
83979,
84204,
},
["Призыв небесного долгонога"] = {
83980,
},
["Summon Agatha"] = {
83982,
85152,
85870,
91768,
},
["Едкий сок"] = {
83983,
120269,
120778,
128359,
},
["Skystrider Exhaust Flames"] = {
83984,
},
["Брызги гнили"] = {
83985,
83986,
88945,
88946,
89440,
89441,
96365,
96366,
192613,
192614,
394649,
394654,
394659,
},
["Clear Spirit Power"] = {
83987,
},
["Уведомить Агату"] = {
83990,
},
["Наклонное скольжение"] = {
83991,
},
["Summon Ebon Gargoyle"] = {
83994,
},
["Diagonal Slide Effect"] = {
83995,
},
["Summon FTM 01"] = {
83998,
},
["Summon FTM 02"] = {
83999,
},
["Summon FTM 03"] = {
84000,
},
["Summon FTM 04"] = {
84001,
},
["Summon FTF 01"] = {
84002,
},
["Summon FTF 02"] = {
84003,
},
["Summon FTF 03"] = {
84004,
},
["Summon FTF 04"] = {
84005,
},
["Ride Gargoyle"] = {
84006,
},
["Forcecast Ride Gargoyle"] = {
84007,
},
["Elementium Grapple Line Break"] = {
84008,
},
["Release Ebon Gargoyle"] = {
84009,
},
["Нечестивая тьма"] = {
84013,
},
["Нечестивая кара"] = {
84014,
},
["Summon Enthralled Val'kyr"] = {
84016,
84149,
84198,
},
["Полет валь'киры"] = {
84017,
84691,
84692,
84693,
84695,
85073,
85074,
1252190,
1252191,
1252192,
1252516,
1252517,
1252527,
},
["Щит воздуха"] = {
84018,
},
["Generic Quest Invisibility 13"] = {
84020,
},
["Восстань!"] = {
84022,
113143,
113144,
195699,
},
["Close Escort: Earthen Catapult Arm"] = {
84023,
},
["Close Escort: Earthen Catapult Trunk 01"] = {
84024,
},
["Close Escort: Earthen Catapult Trunk 02"] = {
84025,
},
["Close Escort: Earthen Catapult Wheel"] = {
84026,
},
["Close Escort: Earthen Catapult Beam 01"] = {
84027,
},
["Close Escort: Earthen Catapult Beam 02"] = {
84028,
},
["Rise! Summon Effect"] = {
84029,
},
["Пронзание позвоночника"] = {
84031,
96099,
},
["Samuelson Unmasked"] = {
84033,
},
["Update Zone Auras and Phase Shift (Demon Creator)"] = {
84034,
},
["Выплавка обсидиана"] = {
84038,
},
["Diamant Ping 000"] = {
84040,
},
["Diamant Ping 000, Master"] = {
84041,
},
["Diamant Ping 001"] = {
84042,
},
["Diamant Ping 001, Master"] = {
84043,
},
["Diamant Ping 002"] = {
84044,
},
["Diamant Ping 002, Master"] = {
84045,
},
["Diamant Ping 003"] = {
84046,
},
["Diamant Ping 003, Master"] = {
84047,
},
["Diamant Ping 004"] = {
84048,
},
["Diamant Ping 004, Master"] = {
84049,
},
["Diamant Ping 005"] = {
84050,
},
["Diamant Ping 005, Master"] = {
84051,
},
["Сумеречный щит"] = {
84052,
},
["Summon Fenris Actors"] = {
84053,
},
["Summon Phin Odelic"] = {
84056,
},
["Summon Bartolo Ginsetti"] = {
84057,
},
["Summon Loremaster Dibbs"] = {
84058,
},
["Summon Magistrate Henry Maleb"] = {
84059,
},
["Summon Caretaker Smithers"] = {
84060,
},
["Summon Sophia"] = {
84061,
},
["Emote State - Applause / Cheer"] = {
84062,
},
["Cosmetic - State Dead (Animation Kit)"] = {
84063,
359824,
},
["Взрыв каменного шипа"] = {
84064,
},
["Summon Fenris Camera"] = {
84068,
},
["Призыв Теразан"] = {
84069,
},
["Emote State - Shout / Cheer"] = {
84070,
},
["Emote State - Exclaim / No"] = {
84072,
},
["Deepholm Intro Teleport"] = {
84073,
},
["Summon Chest Visual"] = {
84074,
},
["General Trigger 08"] = {
84078,
},
["General Trigger 09"] = {
84079,
},
["Бросок ножа"] = {
84088,
103597,
197131,
278092,
278093,
278096,
328969,
419460,
440105,
440107,
445906,
448030,
1222072,
1222086,
},
["Место 02"] = {
84090,
84091,
90791,
90792,
},
["Forcecast Teleport"] = {
84093,
},
["Headhunter Spears"] = {
84100,
},
["Deepholm Intro Taxi"] = {
84101,
},
["General Trigger 10"] = {
84102,
84107,
},
["Slimesplosion Blob"] = {
84105,
},
["Ozumat Channel Backwards"] = {
84110,
},
["Force Cast Fenris Camera"] = {
84113,
},
["General Trigger 11"] = {
84114,
253555,
263800,
281053,
},
["Crystal Absorb Channel"] = {
84115,
},
["Set Therazane Faction Neutral"] = {
84116,
},
["See Quest Invis 16"] = {
84117,
87015,
89340,
91970,
98415,
98539,
105160,
106494,
124266,
},
["Sit Ground / Sit Loop / Ground Up on fade"] = {
84119,
},
["Cosmetic - Strike Impact (Visual Only - Base - no sound)"] = {
84121,
},
["Вызов скорпида"] = {
84126,
89424,
},
["Призыв лордеронских актеров"] = {
84127,
},
["Summon Sylvanas + Horse"] = {
84128,
},
["Summon FT Felstone 01"] = {
84129,
},
["Summon FT Felstone 02"] = {
84130,
},
["Summon FT Felstone 03"] = {
84131,
},
["Summon FT Andorhal 01"] = {
84132,
},
["Summon FT Andorhal 02"] = {
84133,
},
["Summon FT Andorhal 03"] = {
84134,
},
["Summon FT Andorhal 04"] = {
84135,
},
["Смертоносные продукты"] = {
84136,
84138,
84141,
84142,
84144,
},
["Notify Val'kyr"] = {
84145,
84195,
},
["Вихрь лезвий"] = {
84146,
},
["Облучающая винтовка"] = {
84148,
},
["Токсичный остаток"] = {
84150,
},
["Песнь сирены"] = {
84152,
},
["Petrified Delicacies Complete Trigger"] = {
84153,
},
["Призыв к оружию"] = {
84155,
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
258372,
283662,
284524,
338387,
339625,
339626,
339637,
339646,
345917,
348123,
356684,
364858,
395266,
395268,
397251,
},
["Cancel Pebble Summon Aura"] = {
84156,
},
["Павший дракон"] = {
84160,
},
["Захват энергии"] = {
84163,
},
["Summon Forsaken Warhorse"] = {
84164,
},
["Ride Sylvanas Horse"] = {
84166,
},
["Rope Beam"] = {
84167,
84168,
84171,
84172,
87490,
96190,
146113,
146126,
150725,
152312,
152315,
152316,
152317,
228846,
234103,
234112,
337285,
},
["Призыв опустошенного тотема"] = {
84169,
},
["Depleted Totem Credit"] = {
84170,
},
["Отрекшийся-боец"] = {
84177,
},
["Petrified Gloom Bat Cover"] = {
84178,
},
["General Trigger 01"] = {
84179,
84194,
270887,
287761,
},
["Убей меня"] = {
84180,
84181,
244898,
},
["Lordaeron Complete"] = {
84185,
},
["Stand Anim w/ No Variants"] = {
84188,
110851,
},
["Lordaeron Area Aura"] = {
84189,
},
["Despawn Enthralled Val'kyr Guardian"] = {
84191,
},
["Колода ремесел"] = {
84193,
},
["Dreadguard Salute"] = {
84199,
84200,
},
["The Reckoning: Summon Sylvanas"] = {
84208,
},
["The Reckoning: Summon Koltira"] = {
84209,
},
["Символ отражения"] = {
84210,
84212,
},
["The Reckoning: Summon Camera"] = {
84211,
},
["Гномское искусство"] = {
84213,
194543,
},
["The Reckoning: Channel Target Sylvanas"] = {
84214,
},
["Naga Worship"] = {
84216,
},
["Twilight Sermon Completion Credit"] = {
84217,
},
["The Reckoning: Summon Portal"] = {
84218,
},
["The Reckoning: Channel Target Koltira"] = {
84219,
},
["The Reckoning: Channel Target Portal"] = {
84221,
},
["Vehicle - Switch to Seat 1"] = {
84223,
281427,
},
["Vehicle - Switch to Seat 2"] = {
84224,
},
["Vehicle - Switch to Seat 3"] = {
84225,
},
["Vehicle - Switch to Seat 4"] = {
84226,
},
["Связь с духом природы"] = {
84230,
84231,
84236,
84237,
},
["The Reckoning: Chain 01"] = {
84239,
},
["Summon Crocolisk"] = {
84242,
105309,
},
["Stealthed"] = {
84244,
},
["Fel Spores"] = {
84245,
},
["The Reckoning: Force Phase"] = {
84252,
},
["The Reckoning: Master Script"] = {
84255,
},
["Ломание черепов"] = {
84256,
},
["The Reckoning: Cancel Phase and Teleport"] = {
84257,
},
["The Reckoning: Summon Your Doppelganger"] = {
84258,
},
["Ползучая лапка"] = {
84263,
92137,
},
["Бочонок с порохом"] = {
84265,
196318,
196321,
196322,
205236,
205237,
205238,
205239,
205291,
396301,
},
["Summon Horse"] = {
84267,
},
["Summon Lady Humps"] = {
84268,
86753,
},
["Reverse Cast Ride - CUSTOM"] = {
84273,
},
["Ride Bunny - Seat 2"] = {
84275,
},
["Dust Explosion State Small"] = {
84277,
},
["Summon Harrison"] = {
84278,
87673,
89360,
90384,
90727,
91527,
92855,
94010,
94051,
94249,
94276,
94576,
},
["Summon Chest 00"] = {
84279,
},
["Summon Chest 01"] = {
84280,
},
["Режущий удар Плети"] = {
84282,
},
["Summon Brazier Bunny"] = {
84284,
},
["Summon Cloned Image"] = {
84285,
85911,
86266,
86782,
87668,
90717,
94055,
94141,
},
["Reverse Cast Mirror Image"] = {
84287,
85913,
86271,
86783,
87669,
90745,
91429,
93995,
97281,
97650,
98066,
98580,
111233,
153034,
},
["Release Ebon Gargoyle Credit"] = {
84289,
},
["A Different Approach: Bunny to Zen'Kiki"] = {
84290,
},
["Призыв пигмея"] = {
84291,
},
["Phase Timer"] = {
84292,
},
["Phase Quest 1 and Transform"] = {
84293,
},
["Ping All Summons 01"] = {
84295,
},
["Поджигание запала"] = {
84299,
137472,
137481,
142072,
280513,
288201,
428464,
441545,
},
["Fuse Mod Aura Vision"] = {
84300,
},
["Ping All Summons 02"] = {
84302,
},
["Ping Harrison 00"] = {
84303,
},
["Reverse Cast - Ping Harrison"] = {
84304,
},
["Ледяная пропитка"] = {
84305,
},
["Вымачивание"] = {
84306,
},
["Темное воскрешение"] = {
84307,
332697,
332830,
333031,
1252852,
},
["Бросок кошелька"] = {
84309,
84766,
145552,
214726,
},
["The Good People of Hearthglen: Vant Credit"] = {
84312,
},
["The Good People of Hearthglen: Mendelev Credit"] = {
84313,
},
["Summon Chests"] = {
84314,
},
["The Good People of Hearthglen: Bree Credit"] = {
84315,
},
["The Good People of Hearthglen: Alphus Credit"] = {
84316,
},
["Ride Vehicle - Seat 4"] = {
84319,
},
["Player Spawn Nuke"] = {
84320,
},
["Summon Nuke Bunny"] = {
84322,
},
["Play Alarm Sound"] = {
84326,
},
["Огненная жертва"] = {
84327,
147422,
298952,
},
["Player Spawn Chests Vehicle"] = {
84328,
},
["Chests Invisible Beam"] = {
84329,
},
["Summon Chests Vehicle"] = {
84330,
},
["Облик Скверны"] = {
84331,
},
["Metamorphosis Visual"] = {
84332,
},
["Призыв Молота Ужаса"] = {
84333,
},
["Teleport Camera"] = {
84334,
84830,
86952,
89322,
89351,
90802,
91427,
93475,
93944,
93948,
94018,
94056,
94190,
94250,
95489,
97399,
98080,
},
["Reverse Cast Ride Camera Bunny (Seat 5)"] = {
84335,
},
["Ride Vehicle - Seat 5"] = {
84336,
},
["Eject Demon Creator"] = {
84337,
},
["Teleport Player"] = {
84338,
89349,
90093,
90341,
90496,
90812,
91747,
91820,
92101,
94546,
94670,
94689,
95222,
97003,
97410,
97629,
97665,
97714,
97932,
97937,
98063,
98156,
98823,
102784,
102835,
104421,
104548,
105056,
106009,
110360,
110535,
110778,
110998,
113741,
114601,
116373,
116602,
117759,
125382,
129944,
236016,
290972,
},
["Camera Bunny Eject"] = {
84339,
},
["Летучий сефориевый взрывпакет"] = {
84340,
84409,
},
["Eject Self"] = {
84341,
},
["Собиратель трофеев"] = {
84342,
84421,
140736,
225762,
},
["Луч улучшения взаимоотношений"] = {
84343,
},
["Голографический проектор"] = {
84349,
},
["Назойливая жужжалка"] = {
84350,
},
["Гоблинское барбекю"] = {
84351,
84352,
84429,
87915,
87916,
},
["Крайнее удовлетворение"] = {
84354,
},
["Stone Visual"] = {
84355,
},
["Create Portal (Blue Portal)"] = {
84358,
},
["Синий портал"] = {
84359,
},
["Верхом на Клюве Бури"] = {
84362,
},
["Without Captain or Crew Completion"] = {
84363,
},
["Camera 1"] = {
84364,
},
["Camera 2"] = {
84365,
},
["Телепортация - крепость Барадин"] = {
84367,
},
["Магические кандалы"] = {
84368,
210603,
399025,
452448,
452451,
},
["Призвать горы золота"] = {
84369,
},
["Взрыв мана-бомбы"] = {
84370,
},
["Zeppy Cosmetic"] = {
84371,
},
["Потрескивающее пламя"] = {
84372,
99088,
99089,
105340,
128880,
151151,
151152,
219832,
},
["Призвать барабаны и пламя"] = {
84373,
},
["Summon Water Elementals"] = {
84374,
},
["Священное кадило"] = {
84375,
},
["Water Explosion"] = {
84376,
},
["Uther's Blessing: Area Aura"] = {
84377,
},
["Благословение Утера"] = {
84378,
85752,
187359,
},
["Collect Forsaken Insignia"] = {
84379,
},
["Телепортация - Шлакозавод"] = {
84380,
},
["Телепортация - Пост Стража"] = {
84381,
},
["Телепортация - Железный гарнизон"] = {
84382,
},
["Телепортация - Восточный шпиль"] = {
84383,
},
["Телепортация - Южный шпиль"] = {
84384,
},
["Телепортация - Западный шпиль"] = {
84385,
},
["Ореол Офелии"] = {
84388,
},
["Tawn Winterbluff Credit"] = {
84397,
},
["Stormcaller Mylra Credit"] = {
84398,
},
["Hargoth Dimblaze Credit"] = {
84399,
},
["Ophelia's Transform"] = {
84400,
},
["Skull Shoulders"] = {
84401,
},
["Горсть обсидиановых болтов"] = {
84403,
},
["Подлинные очки мл. инженера"] = {
84406,
},
["Высокомощный крепежный пистолет"] = {
84411,
},
["Ящик для рыболовной снасти мастера приманки"] = {
84415,
},
["Элементиевый ящик с инструментами"] = {
84416,
},
["Летучий громоотвод"] = {
84417,
},
["Тонко отлаженный шприцевик"] = {
84420,
},
["Картонная дурилка"] = {
84425,
94548,
},
["Термостойкая вращающаяся наживка"] = {
84430,
95244,
},
["Куробойка повышенной мощности"] = {
84431,
},
["Откат 5000"] = {
84432,
},
["Launch Quest"] = {
84437,
85968,
86592,
87965,
93079,
93217,
96356,
97334,
97335,
97336,
101618,
102470,
102796,
103090,
105423,
106467,
111622,
112086,
118019,
118577,
124050,
128267,
129199,
129202,
129207,
129209,
129214,
130044,
130057,
130058,
130059,
130064,
130072,
130565,
130566,
130567,
130568,
130570,
130572,
130578,
130582,
131745,
131749,
175328,
175354,
175363,
176352,
180189,
180190,
180191,
180194,
180201,
180206,
227326,
231367,
235106,
235665,
235715,
235716,
235722,
235858,
236050,
236051,
236052,
236053,
254294,
264733,
273245,
273250,
275292,
278113,
279850,
279851,
281532,
284076,
285147,
285241,
285242,
285244,
285249,
285251,
285782,
310656,
321200,
321201,
325496,
326143,
349792,
},
["Face Rip"] = {
84440,
89217,
},
["Felbreath Effect"] = {
84443,
},
["Bloody Explosion (Green) (World)"] = {
84444,
},
["Кристаллический барьер"] = {
84445,
153326,
},
["Создание древка Звезд"] = {
84446,
},
["Lash to the Mash"] = {
84447,
},
["Summon Provincial Minuteman 1 (Pet)"] = {
84452,
},
["General Trigger 1 on Rocks"] = {
84453,
},
["Кровавое омовение"] = {
84454,
90946,
},
["Summon Provincial Minuteman 2"] = {
84456,
},
["Summon Provincial Minuteman 3"] = {
84457,
},
["Summon Provincial Minuteman 4"] = {
84458,
},
["Detect Sparkle Aura"] = {
84459,
},
["Боевые учения"] = {
84460,
323071,
343235,
},
["Sparkle Aura"] = {
84461,
89097,
93096,
},
["Earth Commune"] = {
84462,
},
["Портал в Водоворот"] = {
84463,
84464,
},
["Бросить бомбу"] = {
84467,
84468,
273204,
275557,
},
["General Trigger 2 to Current Target"] = {
84471,
},
["Escort Harrison Initialize"] = {
84473,
},
["Summon Harrison 00"] = {
84475,
},
["Harrison Escort Periodic"] = {
84476,
},
["Harrison Aura"] = {
84477,
},
["Harrison Ping Self Applied"] = {
84478,
},
["Harrison Ping Self Removed"] = {
84479,
},
["Крестьянское ополчение"] = {
84480,
},
["Generic Quest Invisibility Detection 10"] = {
84481,
96718,
},
["Summon Provincial Minuteman 1 (Guardian)"] = {
84482,
},
["The Depravity of the Forsaken: Summon Camera"] = {
84483,
},
["The Depravity of the Forsaken: Summon Aradne"] = {
84484,
},
["Камешек"] = {
84492,
243631,
},
["Кристаллический импульс"] = {
84493,
},
["General Trigger 4 to Current Target"] = {
84494,
},
["Взвесь Скверны"] = {
84497,
84498,
},
["The Depravity of the Forsaken: Summon Val'kyr 2"] = {
84503,
},
["Forcecast Trapcap"] = {
84508,
},
["Teleport to Deepholm"] = {
84513,
84515,
},
["Бочонок взрывоопасного эля"] = {
84514,
84516,
84517,
},
["Громовой разряд"] = {
84521,
84522,
188644,
},
["[DND] Immune"] = {
84523,
},
["The Depravity of the Forsaken: Force Phase"] = {
84525,
},
["Электрическая нестабильность"] = {
84526,
84527,
84529,
},
["Пивная лихорадка"] = {
84528,
},
["Generic Camera Channeling Beam"] = {
84530,
88168,
},
["Cosmetic Net"] = {
84531,
84536,
112838,
160214,
},
["The Depravity of the Forsaken: Aradne Lightning"] = {
84532,
},
["Ride Orc Demolisher"] = {
84549,
84569,
},
["Lying Wounded 1"] = {
84557,
},
["Lying Wounded 2"] = {
84558,
},
["Кровавая вода"] = {
84563,
128014,
142212,
153237,
153248,
175378,
175379,
},
["Клинковая ограда"] = {
84567,
103419,
149661,
149664,
149696,
},
["Phase-Twist"] = {
84568,
},
["Покинуть разрушитель"] = {
84573,
272691,
272692,
},
["Отражающие ветра"] = {
84589,
},
["[DND] Branching Death"] = {
84592,
},
["Область шторма"] = {
84596,
84603,
88055,
88056,
136498,
447996,
456045,
456046,
456047,
456048,
456049,
},
["Содрогание"] = {
84597,
},
["Summon Harrison 01"] = {
84600,
},
["Бросок посоха Харрисона"] = {
84602,
},
["Defender Control Bonus"] = {
84606,
},
["Живая крепость"] = {
84608,
199128,
},
["Ледяной залп"] = {
84618,
84623,
},
["Summon Staff Bunny"] = {
84624,
},
["On To Something Quest Complete"] = {
84625,
},
["Staff Impact"] = {
84639,
},
["Ледяной дождь"] = {
84644,
86367,
166723,
166726,
166913,
258754,
258755,
337415,
337416,
337417,
337418,
1286760,
1286762,
1286763,
1286769,
1286788,
1286949,
1287414,
},
["Холодный ветер"] = {
84645,
239549,
449731,
},
["Vehicle Timer Aura"] = {
84648,
},
["Norsala Interact Credit"] = {
84649,
},
["Transform Staff"] = {
84656,
},
["Часовой Фераласа"] = {
84657,
},
["Храбрец заставы Вольного Ветра"] = {
84658,
},
["Moonbeam Visual"] = {
84660,
96433,
98717,
128281,
193218,
240200,
240977,
},
["Generic Quest Invisibility 16"] = {
84667,
},
["Phase Shift 1"] = {
84676,
},
["Staff Camera Beam"] = {
84681,
},
["Ride Vehicle - Seat 1 - From Generic Reverse Cast"] = {
84683,
},
["Reverse Cast Ride S2"] = {
84686,
},
["Player Cast Beam"] = {
84688,
},
["Short Circuit Visual"] = {
84689,
93530,
94659,
},
["Short Circuit Visual 01"] = {
84690,
},
["[DND] Create Item - Sapta (H)"] = {
84694,
},
["[DND] Create Item - Sapta (A)"] = {
84696,
},
["[DND] Create Item - Totem (H)"] = {
84697,
},
["[DND] Create Item - Totem (A)"] = {
84698,
},
["Teleport to Therazane's Throne"] = {
84699,
},
["Teleport to Temple of Earth"] = {
84700,
},
["Попадание молнии"] = {
84701,
111544,
},
["Голубое свечение"] = {
84702,
},
["Staff to Watcher Beam"] = {
84703,
},
["See Quest Invis 17"] = {
84704,
90941,
91971,
94680,
98218,
105161,
109067,
124267,
},
["See Quest Invis 18"] = {
84707,
87236,
89216,
94477,
98071,
105162,
124268,
175590,
},
["Образ Кенария"] = {
84708,
86464,
},
["Токсичный яд"] = {
84713,
114873,
287505,
},
["Контроль над береговым плацдармом"] = {
84719,
84720,
},
["Изменение реальности"] = {
84737,
84838,
},
["Синяя светящаяся подставка"] = {
84744,
},
["Staff to Watcher Beam Backup"] = {
84750,
},
["Ископаемый ящер"] = {
84751,
90619,
},
["Ископаемый детеныш"] = {
84752,
89693,
},
["Quest Invisibility 10"] = {
84753,
348617,
},
["Ride Tol Barad Vehicle"] = {
84754,
},
["Quest Invisibility 15"] = {
84755,
},
["Quest Invisibility 5"] = {
84756,
88195,
},
["Quest Invisibility 20"] = {
84757,
},
["Invisibility Detection Quest 5"] = {
84758,
89521,
89531,
89559,
91416,
},
["Invisibility Detection Quest 10"] = {
84759,
},
["Invisibility Detection Quest 20"] = {
84760,
},
["Invisibility Detection Quest 1"] = {
84761,
},
["Beam Test"] = {
84764,
},
["Invisibility Detection Quest 10 PLAYER"] = {
84771,
},
["Invisibility Detection Quest 5 PLAYER"] = {
84772,
},
["Timer Aura - Invis Detect 10"] = {
84773,
},
["Invisibility Detection Quest 15 PLAYER"] = {
84774,
},
["Timer Aura - Invis Detect 20"] = {
84775,
},
["Invisibility Detection Quest 20 PLAYER"] = {
84777,
},
["Timer Aura - Cancel See Invis 5 and 10"] = {
84778,
},
["Reverse Cast Ride S3 (DEMON CREATOR)"] = {
84779,
101334,
},
["Camera to Statue Beam"] = {
84781,
85333,
},
["Timer Aura - Add See Invis 15"] = {
84787,
},
["Fleshburner Cosmetic Fire Aura"] = {
84788,
},
["Fleshburner Cosmetic Fire Start"] = {
84789,
},
["Переговорное устройство Отрекшихся"] = {
84793,
},
["Дворфийский кубок 2"] = {
84796,
},
["Парализующий дротик"] = {
84799,
263206,
277356,
},
["Ауг"] = {
84805,
84808,
84809,
},
["Orc Blade"] = {
84818,
},
["Female Dwarf Carrying a Twilight Barrel"] = {
84823,
},
["Sound FX 00"] = {
84826,
},
["Мастерское владение щитом"] = {
84827,
169688,
184927,
},
["Долой оружие"] = {
84832,
207777,
},
["Полет клинка"] = {
84834,
},
["Incoming Artillery"] = {
84841,
},
["Клинок души"] = {
84849,
84850,
189188,
200084,
},
["Темное озеро"] = {
84853,
},
["Голодные тени"] = {
84856,
84859,
103021,
103023,
},
["Острый каменный осколок"] = {
84857,
},
["Артиллерийский огонь"] = {
84858,
84864,
108040,
108041,
130495,
130496,
130497,
175840,
175856,
175858,
175859,
175860,
175861,
175862,
175863,
175870,
175874,
177852,
177864,
177876,
177877,
177878,
177879,
177880,
177881,
177882,
177900,
246110,
269089,
269090,
269091,
269092,
285669,
285670,
285929,
442710,
467424,
467426,
467427,
},
["Tentacle Ground Burst Effects"] = {
84860,
},
["Tentacle of Isorath Transform"] = {
84861,
},
["Золотая стрела"] = {
84869,
},
["Start Quest: Master Sergeant Zaren"] = {
84870,
},
["Топь"] = {
84873,
128128,
128129,
},
["Generic Quest Invisibility 1 (Vehicle)"] = {
84877,
},
["Протолуч"] = {
84878,
},
["Взбешенность"] = {
84881,
139324,
139325,
},
["Gilneas Camera 01"] = {
84882,
84884,
},
["Gilneas Camera 02"] = {
84885,
},
["Generic Quest Invisibility 9"] = {
84886,
},
["Темная встряска"] = {
84887,
84888,
},
["See Quest Invis 9"] = {
84889,
84894,
94050,
98115,
99040,
102398,
108842,
108879,
114608,
131437,
},
["Earthen Wing Flight Aura (ADD AREA RESTRICT)"] = {
84895,
},
["Summon Fiona's Caravan"] = {
84897,
85066,
85393,
},
["Нагноение"] = {
84900,
390220,
1244030,
1247378,
1255821,
1270443,
1270475,
1277016,
},
["Группа путешественников"] = {
84901,
},
["Summon Tarenar Sunstrike"] = {
84902,
85217,
85402,
85405,
},
["The Rattle of Bones: Summon Arikara"] = {
84903,
},
["The Writ of History: Summon Arikara"] = {
84905,
},
["The Drums of War: Summon Arikara"] = {
84906,
},
["Generic Quest Invisibility 2 (Vehicle)"] = {
84908,
},
["Охотничий клинок Джозефа"] = {
84910,
},
["Lava Seed"] = {
84911,
},
["Лавовое оперение"] = {
84912,
166516,
166518,
166519,
},
["Лавовый ливень"] = {
84913,
97536,
97544,
97545,
97549,
97551,
97552,
280441,
280443,
280444,
393332,
393333,
395408,
},
["Жидкий лед"] = {
84914,
84915,
84917,
},
["Криогенная аура"] = {
84918,
},
["Место 03"] = {
84920,
84921,
90794,
90795,
},
["Артефакты шу'хало"] = {
84925,
},
["Место 01"] = {
84926,
84927,
},
["Quest Credit: What Tomorrow Brings"] = {
84929,
},
["Teleport to Telescope"] = {
84930,
},
["Summon Gilneas Camera"] = {
84936,
},
["Summon Arthura"] = {
84941,
85154,
85869,
},
["Arthura/Belmont Broadcast"] = {
84942,
},
["Gilneas Summon Master Aura"] = {
84943,
},
["Summon Belmont"] = {
84944,
85079,
},
["Invoking the Serpent: The Rattle of Bones"] = {
84949,
},
["Invoking the Serpent: The Writ of History"] = {
84953,
},
["Invoking the Serpent: The Drums of War"] = {
84954,
},
["See Quest Invis 19"] = {
84955,
94478,
94683,
98070,
108694,
124269,
},
["Обращение к небесам"] = {
84956,
90750,
90755,
},
["Generic Quest Invisibility 19"] = {
84957,
},
["Amidst Death, Life: Flower Aura"] = {
84961,
},
["Дознание"] = {
84963,
111341,
204239,
219697,
},
["Семена Райны"] = {
84964,
},
["Воздушный поток"] = {
84965,
84978,
84980,
84988,
84989,
85016,
85017,
85021,
85063,
85394,
85395,
85396,
85397,
87713,
87740,
87742,
89498,
89499,
89500,
89501,
95911,
95912,
207065,
207067,
207090,
207095,
207119,
207146,
212034,
212058,
214244,
215315,
236457,
255809,
309840,
309841,
309842,
313425,
313430,
322893,
388569,
415041,
441257,
1254359,
1285641,
1285646,
1285779,
},
["Призыв к победе"] = {
84966,
92224,
99713,
99740,
102434,
105133,
126679,
},
["Зов господства"] = {
84968,
92225,
99712,
99741,
102437,
105134,
126683,
339536,
},
["Призыв к завоеваниям"] = {
84969,
92226,
99711,
99739,
102441,
105132,
126690,
},
["Форсаж"] = {
84971,
88481,
88484,
148579,
159199,
219087,
285569,
298626,
298651,
299057,
299060,
299164,
299261,
389635,
389642,
390128,
390150,
},
["Overcharge Effect"] = {
84972,
},
["Режим осады"] = {
84974,
175032,
},
["General Trigger 01 => Belmont"] = {
84975,
},
["Tower Range Finder"] = {
84979,
},
["No Weapons for You!: Weapon Rack Fire"] = {
84981,
},
["Буря"] = {
84982,
84983,
84986,
84987,
196870,
196871,
272331,
274435,
274437,
274438,
286452,
286453,
345898,
386024,
386025,
396249,
396250,
396251,
418784,
419920,
419923,
419924,
452201,
454009,
454015,
1218182,
1218183,
1223147,
1241106,
1256648,
1256649,
1256650,
1287059,
1287072,
1287073,
1287078,
1287083,
1307324,
},
["Creator See Invis"] = {
84984,
},
["Cosmetic - Chains (Base -> Left Hand)"] = {
84990,
},
["Cosmetic - Chains (Base -> Right Hand)"] = {
84991,
},
["Превращение Райна"] = {
84995,
},
["Метка рейда 1"] = {
84996,
},
["Метка рейда 2"] = {
84997,
},
["Метка рейда 3"] = {
84998,
},
["Метка рейда 4"] = {
84999,
},
["Метка рейда 5"] = {
85000,
},
["Аконитовое масло"] = {
85003,
},
["Волна завоеваний"] = {
85011,
85022,
92216,
92220,
92221,
99717,
99718,
99748,
99749,
102439,
102440,
105135,
105136,
126707,
126708,
182059,
182060,
182068,
182072,
190026,
190028,
},
["Initialize Event"] = {
85012,
},
["Всплеск господства"] = {
85013,
85024,
85027,
92218,
92219,
99719,
99720,
99742,
99743,
102435,
102436,
105137,
105138,
126705,
126706,
182057,
182058,
182067,
182070,
190027,
190030,
},
["Волна побед"] = {
85014,
85032,
85034,
92217,
99721,
99722,
99746,
99747,
102432,
102433,
105139,
105140,
126700,
126702,
182062,
182063,
182069,
182071,
190025,
190029,
},
["Summon Harrison 02"] = {
85018,
},
["Summon Watcher 00"] = {
85019,
},
["Godfrey Quest Credit"] = {
85036,
},
["Update Godfrey Interactions"] = {
85037,
},
["Телепорт в Вайш'ир"] = {
85040,
221694,
},
["Великий воин Света"] = {
85043,
85416,
},
["Harrison's Rope Beam"] = {
85051,
},
["Thunderbrew's Hard Ale Grow"] = {
85070,
},
["Соткавшиеся тени"] = {
85072,
},
["Generic Quest Invisibility 3 (Vehicle)"] = {
85076,
},
["Выход из режима осады"] = {
85078,
},
["General Trigger 02"] = {
85081,
},
["Воющая буря"] = {
85084,
85085,
85086,
85136,
85137,
85158,
85159,
129963,
129964,
217966,
217967,
217968,
},
["Quest Credit: The Great Escape"] = {
85091,
},
["Update Player Auras"] = {
85092,
},
["Honor and Strength: Summon Rogues"] = {
85093,
},
["Honor and Strength: Summon Rogue SW"] = {
85094,
},
["Honor and Strength: Summon Rogue SE"] = {
85095,
},
["Generic Quest Invisibility 7"] = {
85096,
},
["See Quest Invis 7"] = {
85097,
90431,
91950,
92033,
94704,
97747,
98542,
102396,
102875,
105307,
105396,
118028,
127437,
},
["Creator Summon Debris"] = {
85116,
},
["Thrown Visual"] = {
85118,
},
["Осадная пушка"] = {
85122,
85123,
85125,
85167,
183699,
224969,
235536,
235542,
260164,
263277,
1237746,
},
["Маскировка под сектанта Смерти"] = {
85141,
},
["Summon Watcher Mount Bunny MAIN"] = {
85142,
},
["Проба жидкости"] = {
85144,
},
["Summon Neferset Infantry 1"] = {
85148,
},
["Summon Forsaken Front Actors"] = {
85149,
},
["Summon Cromush"] = {
85151,
85868,
90407,
90408,
},
["Summon Daschla"] = {
85153,
85871,
},
["Summon Walden"] = {
85155,
85518,
85926,
},
["Summon Godfrey"] = {
85156,
85517,
85925,
},
["Summon Ashbury"] = {
85157,
85519,
},
["Watcher Ride Bunny"] = {
85160,
},
["Summon Neferset Infantry 2"] = {
85162,
},
["Summon Neferset Infantry 3"] = {
85163,
},
["Summon Forsaken Front Camera"] = {
85164,
},
["Summon Neferset Watcher 1"] = {
85168,
},
["Summon Neferset Watcher 2"] = {
85169,
},
["Шоковая оборона"] = {
85170,
86611,
86613,
86614,
86618,
86630,
86635,
94490,
96042,
},
["Nahom Battle Master"] = {
85171,
},
["Cosmetic - Cauldron Explosion (AOE)"] = {
85172,
},
["Cosmetic - BIG Cauldron Explosion (AOE)"] = {
85173,
},
["Cold Flames"] = {
85174,
},
["Godfrey Kill Credit"] = {
85177,
},
["Summon Ramkahen Infantry 1"] = {
85180,
},
["Искры из горна"] = {
85185,
},
["Ping Ramkahen Infantry"] = {
85187,
},
["Перемещение рамкахенов-пехотинцев"] = {
85188,
},
["Orc Carrying Red Dragon Egg"] = {
85193,
},
["False Start"] = {
85194,
},
["Orc Shouldering Red Dragon Egg"] = {
85196,
},
["Godfrey Transform"] = {
85198,
},
["Превращение Эшбери"] = {
85200,
},
["Walden Transform"] = {
85201,
},
["Target Demon Creator"] = {
85203,
},
["Forcecast Nahom Battle Master"] = {
85204,
},
["Cancel 85149"] = {
85206,
},
["Summon Nahom Battle Camera"] = {
85208,
},
["Move Ramkahen Infantry"] = {
85212,
},
["Quest Invis 12"] = {
85213,
},
["Summon Axebite Grunt"] = {
85214,
},
["Despawn Same Creator"] = {
85215,
},
["Summon Gidwin Goldbraids"] = {
85218,
85404,
},
["Свет зари"] = {
85222,
185984,
200920,
210376,
295710,
295712,
295736,
},
["Summon Ramkahen Archers 1"] = {
85224,
},
["Ping Light Bunny"] = {
85225,
},
["Передвижение рамкахенов-лучников"] = {
85226,
},
["Солнцесвет"] = {
85227,
90113,
92728,
131695,
},
["Human Carrying Red Dragon Egg"] = {
85229,
},
["Human Shouldering Red Dragon Egg"] = {
85230,
},
["Dwarf Carrying Red Dragon Egg"] = {
85231,
},
["Зловонное дыхание"] = {
85234,
135499,
135500,
142994,
161509,
183051,
184464,
188476,
200781,
200786,
200789,
208504,
208505,
215820,
215825,
219583,
219598,
221303,
221304,
251355,
253679,
261716,
290241,
397401,
},
["Трупное гниение"] = {
85236,
331651,
},
["Действие скачка"] = {
85237,
},
["Dust Explosion"] = {
85238,
94026,
133874,
138970,
},
["Summon Dust Bunny 00"] = {
85239,
},
["Призыв звенящего роя"] = {
85243,
},
["Клеймо воргенов"] = {
85244,
98531,
98532,
},
["Ловкость пигмея"] = {
85246,
},
["Magic Burst Impact"] = {
85249,
134651,
},
["Закопать клинок"] = {
85252,
},
["Вонь гниения"] = {
85253,
85254,
},
["Вердикт храмовника"] = {
85256,
138165,
138169,
192218,
213842,
224266,
267346,
283585,
339538,
383302,
404427,
},
["Чары Лукана"] = {
85262,
},
["Summon Argent Warden NW"] = {
85263,
},
["Summon Argent Warden NE"] = {
85264,
},
["Summon Argent Warden SE"] = {
85265,
},
["Summon Argent Warden SW"] = {
85266,
},
["Подхват"] = {
85268,
85269,
85274,
85275,
85282,
89517,
89522,
89524,
89525,
89526,
214109,
214110,
255634,
255635,
255636,
255637,
391049,
},
["Призыв Лирастразы"] = {
85270,
},
["Lirastrasza High Elf Transform"] = {
85271,
},
["Portal Cosmetic Beam"] = {
85273,
97703,
},
["Portal Beam Periodic Effect Summon"] = {
85276,
},
["Яд Шадры"] = {
85278,
},
["Удар двумя кулаками"] = {
85279,
85280,
},
["Скрытое воскрешение"] = {
85281,
},
["Ride Watcher - Foot Seat"] = {
85286,
},
["Transport Phase Aura"] = {
85287,
},
["Яростный выпад"] = {
85288,
85384,
96103,
316452,
316453,
},
["Pooled Blood Puddle Visual"] = {
85290,
102254,
},
["Скрытие - поиск"] = {
85291,
85294,
86456,
86493,
},
["Vermillion Sentinel Grab State"] = {
85292,
},
["Drake Swoop"] = {
85293,
},
["Призыв гранатового часового"] = {
85295,
},
["Summon Ride Bunny - Foot"] = {
85296,
},
["Load Screen Phase Aura"] = {
85297,
},
["Ping Foot Seat"] = {
85298,
},
["Reverse Cast Ride Seat 1"] = {
85299,
192114,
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
328162,
330655,
},
["Summon Ride Bunny - Calf"] = {
85300,
},
["Ping Calf Seat"] = {
85301,
},
["Summon Ride Bunny - Hand"] = {
85302,
},
["Ping Hand Seat"] = {
85303,
},
["Summon Ride Bunny - Arm"] = {
85304,
},
["Ping Arm Seat"] = {
85305,
},
["Summon Ride Bunny - Neck"] = {
85306,
},
["Ping Neck Seat"] = {
85307,
},
["Испытание в склепе"] = {
85308,
},
["Watcher Ping Head Seat"] = {
85309,
},
["Ping Head Seat"] = {
85310,
},
["Summon Ride Bunny - Head"] = {
85312,
},
["Ping Jump Seat"] = {
85313,
},
["Generic Quest Invisibility 4 (Vehicle)"] = {
85314,
},
["Harrison's Rope Beam 01"] = {
85316,
94020,
},
["Портал в Даларанский кратер"] = {
85317,
},
["Портал в Гробницу"] = {
85318,
},
["Summon Jump Seat"] = {
85321,
},
["Открыть портал"] = {
85322,
162408,
189995,
199495,
199952,
203523,
217643,
298360,
323840,
323857,
421526,
421579,
},
["Harrison's Rope Beam 02"] = {
85323,
94021,
},
["Forcecast Summon Lirastrasza"] = {
85324,
},
["Сюрприз из коробки Ландро"] = {
85325,
1216746,
},
["Ping Watcher Mount"] = {
85326,
},
["Destroy Thresh'jin's Body"] = {
85327,
},
["Поражающая вспышка"] = {
85328,
},
["Camera to Harrison Beam"] = {
85329,
},
["Creator Summon Camera"] = {
85331,
},
["Lirastrasza Credit"] = {
85332,
},
["Summon Vex'tul"] = {
85334,
},
["Vex'tul Death"] = {
85337,
},
["Summon Chest Target"] = {
85338,
},
["Draconic Mending"] = {
85340,
85343,
85344,
85345,
},
["Ping Dust Bunnies"] = {
85341,
},
["Cosmetic - Alpha State 0% - Allow While Dead"] = {
85342,
},
["Summon Dust Bunny 01"] = {
85346,
},
["Ping Watcher Rider"] = {
85347,
},
["Summon Dust Bunny 02"] = {
85348,
},
["Серьезное ранение"] = {
85352,
130854,
148491,
204237,
208093,
210985,
211699,
307887,
431918,
1251027,
},
["Vermillion Mender Credit"] = {
85353,
},
["Иглодыхание"] = {
85354,
91722,
},
["Ping Finale Actors"] = {
85357,
},
["Transport Phase Bunny Spell"] = {
85358,
},
["Worgen Druid Form"] = {
85359,
},
["Portal to the Ambermill"] = {
85360,
},
["Переход в другое измерение"] = {
85361,
},
["Неистовство Ал'акира"] = {
85365,
85367,
},
["Blowdart Anim Replacement"] = {
85370,
},
["Спасение выжившего"] = {
85372,
},
["Dimensional Beam"] = {
85373,
},
["Skeleton Spawn Effect"] = {
85374,
},
["Summon Lightning"] = {
85375,
109062,
},
["Kill Credit: TD Warfare Chapter III"] = {
85376,
},
["Sand Burst"] = {
85377,
85843,
},
["Summon Thordun"] = {
85378,
},
["Kill Credit for Wildhammer Escort"] = {
85382,
},
["Посадка рубиновых семян"] = {
85389,
},
["Update Player Phase/Auras"] = {
85398,
85954,
89457,
94634,
134209,
150096,
152542,
153431,
387852,
1228505,
},
["Generic Quest Invisibility 5 (Vehicle)"] = {
85399,
},
["Dimensional Collapse"] = {
85400,
},
["Всепожирающее пламя"] = {
85401,
100673,
100675,
100679,
100691,
100692,
100876,
100941,
180776,
221093,
221269,
221270,
286541,
298891,
298905,
298963,
358013,
358017,
358018,
358042,
358070,
421315,
421316,
423610,
423614,
},
["Detect: Quest Invis Zone 20 (Ambermill Shield)"] = {
85406,
},
["Ogres & Ettins: Cosmetic Throw Boulder - South"] = {
85407,
},
["Gravely Wounded Sleep State"] = {
85408,
},
["Ambermill Mage Transform"] = {
85409,
},
["Archmage Altaeric Transform"] = {
85410,
},
["Озеро крови"] = {
85412,
85470,
85471,
85476,
},
["Pooled Blood Grow Visual"] = {
85413,
85414,
},
["See Thordun in the Shores"] = {
85426,
},
["See Thordun in Highbank"] = {
85427,
},
["Изменение озера крови"] = {
85430,
},
["Сигнальная ракета для Тенекрыла"] = {
85431,
},
["Duskwing's Flare Visual"] = {
85432,
},
["Проклятие хранителя гробниц"] = {
85434,
},
["Коробка Ландро"] = {
85435,
},
["Гибельный клинок"] = {
85436,
115024,
333376,
333387,
344230,
350422,
350448,
},
["Summon Flower, Red"] = {
85439,
},
["Summon Flower, Red Stemmed"] = {
85440,
},
["Summon Flower, Blurple"] = {
85441,
},
["Summon Flower, Blurple Stemmed"] = {
85442,
},
["Summon Flower, Green"] = {
85443,
},
["Summon Flower, Green Stemmed"] = {
85444,
},
["Чары Нарианны"] = {
85447,
},
["Detonation Master"] = {
85450,
},
["Stray Land Mine - Summon Explosion Bunny"] = {
85452,
},
["Scourge Siege Engineer Information"] = {
85453,
},
["Ogres & Ettins: Cosmetic Throw Boulder - North"] = {
85465,
},
["Скрытие"] = {
85467,
},
["Hand Cast Visual"] = {
85469,
85475,
},
["Laser Beam Force Reset"] = {
85472,
},
["[DND] Hide Text"] = {
85474,
},
["Запекшаяся кровь"] = {
85477,
258525,
311145,
},
["Артиллерийская сигнальная ракета"] = {
85478,
85481,
},
["Call in the Artillery: Cannonball - South"] = {
85485,
},
["Call in the Artillery: Cannonball - Southwest"] = {
85486,
},
["Call in the Artillery: Cannonball - Northeast"] = {
85489,
},
["Force Vermillion Egg"] = {
85491,
},
["Call in the Artillery: Cannonball - North"] = {
85493,
},
["Скорость Света"] = {
85499,
306396,
1227878,
1253055,
},
["Uldum Mercenary Kit"] = {
85500,
},
["Vermillion Flame Breath Timer"] = {
85501,
},
["Vermillion Flame Breath Aura"] = {
85502,
},
["Vermillion Flame Breath"] = {
85503,
},
["Гранатовый залп"] = {
85505,
85506,
},
["Vermillion Strafe Master"] = {
85507,
},
["Battlefront Broadcast"] = {
85515,
},
["Battlefront Summon Master Aura"] = {
85516,
},
["Эгида мерзости"] = {
85521,
},
["Land Mine Periodic"] = {
85523,
},
["Сила Отрекшихся"] = {
85524,
416272,
},
["Зов Лордерона"] = {
85525,
},
["Создание портала"] = {
85528,
85529,
111633,
114567,
1279693,
},
["Portal to Stormwind Visual"] = {
85530,
},
["Prefight Visual: North"] = {
85532,
},
["See Portal in Highbank"] = {
85533,
},
["Порочный удар"] = {
85534,
186692,
248353,
273913,
337178,
},
["Smothering Overgrowth"] = {
85535,
},
["Призрачный порыв"] = {
85536,
},
["Prefight Visual: West"] = {
85537,
},
["Prefight Visual: East"] = {
85538,
},
["Stormwind Portal to Highbank"] = {
85545,
},
["Портал Высокого берега в Штормград"] = {
85546,
},
["Mod Aura Vision - Scout's Journal"] = {
85548,
},
["Cosmetic - Loot Sparkles (Mod Aura Vision 1)"] = {
85549,
112882,
116228,
},
["Reanimate Corpsebeast"] = {
85550,
},
["Призыв удушающих буйных зарослей"] = {
85551,
},
["SI:7 Drop: Summon Wildhammer Gryphon"] = {
85552,
},
["Полет из пушки"] = {
85557,
},
["The Baron's Cannon - Force Cast Fall Aura"] = {
85558,
},
["Loot Sparkles (Mod Aura Vision 1)"] = {
85560,
},
["Portal to Highbank Visual"] = {
85561,
},
["Смещенная реальность"] = {
85564,
93055,
291411,
},
["Summon Baron's Cannon Bunny"] = {
85565,
},
["Оглушительный ветер"] = {
85573,
89136,
93166,
},
["Исцеляющие тени"] = {
85575,
85577,
176516,
205099,
205100,
207166,
},
["Иссушающий ветер"] = {
85576,
89137,
93168,
},
["Леденящие ветра"] = {
85578,
89135,
93163,
198348,
198484,
202062,
235224,
},
["Quest Credit: Of No Consequence"] = {
85580,
},
["Of No Consequence Dummy"] = {
85581,
},
["Парашют Хитрой Шестеренки"] = {
85582,
},
["Призыв серебряного колодца Света"] = {
85590,
},
["Сияние колодца Света"] = {
85591,
},
["Светоносный залп"] = {
85593,
258051,
258052,
258055,
288481,
312631,
312632,
312633,
455905,
455906,
459194,
1254706,
1266210,
1266212,
1266223,
1271228,
1271229,
1271233,
1271234,
},
["Holy Overload"] = {
85594,
},
["Light Barrage Visual"] = {
85601,
},
["Force Trigger"] = {
85603,
85605,
85607,
85744,
},
["Камень возвращения Гидвина"] = {
85609,
},
["Левая веревка Фионы"] = {
85610,
},
["Правая веревка Фионы"] = {
85611,
},
["Счастливый талисман Фионы"] = {
85612,
},
["Оружейная смазка Гидвина"] = {
85613,
},
["Талисман Таренара"] = {
85614,
},
["Кукла Памелы"] = {
85615,
},
["Поручи Векс'тула"] = {
85616,
},
["Дневник Аргуса"] = {
85617,
},
["Камень Римблата"] = {
85618,
},
["Шестеренка Бизила"] = {
85619,
},
["Карта Таро алхимика"] = {
85621,
85857,
85858,
85859,
85860,
},
["Особый бургер Янса"] = {
85624,
},
["Quest Invis 7"] = {
85629,
},
["Slower Tentacle Stand"] = {
85630,
85632,
85633,
},
["Kor'kron Drop: Summon Crushblow Wind Rider"] = {
85631,
},
["Взрыв Света"] = {
85634,
428011,
448158,
450923,
450926,
450928,
452204,
452206,
1230609,
1230612,
1230640,
1246549,
1282897,
1284126,
1284176,
},
["Сила Векс'тула"] = {
85635,
},
["Доверие духа земли"] = {
85636,
},
["Companion Periodic Heal"] = {
85642,
},
["Копье Тьмы"] = {
85644,
85645,
89555,
89556,
},
["GFR: Summon Gidwin Goldbraids"] = {
85649,
},
["GFR: Summon Baroness Anastari"] = {
85650,
},
["GFR: Summon Tarenar Sunstrike"] = {
85651,
},
["GFR: Summon Fiona"] = {
85652,
},
["GFR: Summon Rimblat Earthshatter"] = {
85653,
},
["Azil Visual"] = {
85654,
},
["GFR: Summon Argus Highbeacon"] = {
85655,
},
["GFR: Summon Vex'tul (Live)"] = {
85656,
},
["GFR: Summon Lord Raymond George"] = {
85657,
},
["GFR: Summon Vex'tul (Dead)"] = {
85658,
},
["GFR: Summon Pamela Redpath"] = {
85659,
},
["GFR: Summon Camera"] = {
85663,
},
["Move the Mountain: Hidden Explosives Detonated"] = {
85665,
},
["Guardian Taunt"] = {
85667,
},
["Удар ногой с разворота"] = {
85668,
115156,
121250,
128304,
128305,
138708,
165553,
182680,
},
["Agro Protectors Script"] = {
85670,
},
["Tower Range Finder Periodic"] = {
85671,
},
["Agro Protectors"] = {
85672,
},
["Торжество"] = {
85673,
150631,
280098,
315921,
},
["Summon Dempsey"] = {
85678,
},
["GFR: Summon Doppelganger"] = {
85680,
},
["Метание ботинка"] = {
85681,
},
["GFR: Mirror Image Aura"] = {
85682,
},
["GFR: Script Effect Player Cast Mirror Image"] = {
85683,
},
["Stand Anim Variation 0 Only"] = {
85684,
},
["Summon Infernal Dummy"] = {
85686,
},
["Agro Protectors Aura"] = {
85688,
},
["Верткость лисы"] = {
85690,
},
["Общение с духами"] = {
85695,
85707,
85708,
85781,
85782,
85783,
140251,
},
["Обнаружение сапфиров"] = {
85697,
},
["Move the Mountain: Summon Skullcrusher the Mountain"] = {
85698,
},
["Удар Драконьей Пасти"] = {
85700,
146704,
146747,
},
["Move the Mountain: Purple Cloud"] = {
85701,
},
["Cancel Sapphire Sight"] = {
85703,
},
["Энергия Света!"] = {
85705,
},
["Благословение духов огня"] = {
85709,
},
["Благословение духов воздуха"] = {
85711,
},
["Благословение духов земли"] = {
85712,
},
["Огнецвет"] = {
85717,
85718,
99017,
166489,
166490,
166491,
166492,
166560,
166562,
166567,
166572,
},
["Обрушивающееся небо"] = {
85719,
87850,
124084,
189634,
189635,
},
["Сигнал к атаке"] = {
85720,
329006,
},
["Выброс зерна"] = {
85723,
85724,
85729,
},
["Мощный удар без оружия"] = {
85732,
},
["Гнилостный сок"] = {
85733,
},
["Атака тыквой"] = {
85735,
},
["Глубокое гниение"] = {
85737,
},
["Conversation Trigger 06"] = {
85743,
},
["Crowley Subdued and Captured"] = {
85750,
},
["Summon Enraged Trogg"] = {
85754,
},
["Winds Distance Checker"] = {
85763,
},
["Облако чумных выделений"] = {
85764,
85765,
},
["TAD Tractor Beam"] = {
85771,
},
["Ride TAD"] = {
85772,
},
["Гоблинский обстрел"] = {
85773,
85774,
},
["Force Cast Ride TAD"] = {
85775,
},
["Summon Mortar Bunny"] = {
85778,
},
["Cosmetic - Alpha State 50% (Allow While Dead)"] = {
85779,
},
["Песнь агонии"] = {
85780,
},
["Призыв Хет'Жатара"] = {
85784,
},
["Рунический свиток стойкости II"] = {
85785,
},
["Осквернитель душ"] = {
85788,
},
["Ярость Темного Облака"] = {
85791,
},
["Разбитая душа"] = {
85792,
295327,
308340,
312155,
315664,
315672,
315675,
318349,
319015,
344662,
344663,
344664,
391090,
391092,
1218617,
1218619,
1218620,
1317484,
1317487,
1317490,
1317491,
1317564,
},
["Create Scout's Journal"] = {
85796,
},
["Create Broken Spectacles"] = {
85798,
},
["Потустороннее горение"] = {
85799,
},
["DPS Caster Crit Damage Bonus"] = {
85801,
},
["Самоотверженный целитель"] = {
85804,
114250,
128863,
216777,
469434,
469435,
},
["Cancel Summon Tarenar Sunstrike"] = {
85807,
},
["Generic Quest Invisibility 6 (Vehicle)"] = {
85809,
},
["See Quest Invis 20"] = {
85810,
87867,
89215,
89949,
91953,
98304,
99354,
107027,
108695,
152426,
},
["Призыв вождя"] = {
85812,
85814,
85815,
292314,
},
["Generic Quest Invisibility 20"] = {
85813,
},
["GFR: Summon Beezil Linkspanner"] = {
85833,
},
["Стойкость предков"] = {
85838,
85856,
},
["Глубокая медведация"] = {
85847,
},
["Companion Chat Spell"] = {
85848,
},
["Pamela's Doll - Summon"] = {
85849,
},
["Душа Бездны"] = {
85850,
85852,
85853,
140521,
140522,
175816,
},
["Chain Visual 2"] = {
85861,
},
["Mortar Being Fired"] = {
85862,
},
["Summon Slyvanas"] = {
85864,
},
["Затрещина троглодита"] = {
85867,
},
["Silverpine Finale Master Summon Script"] = {
85872,
85955,
},
["Поток благодарности"] = {
85873,
},
["Sparking Console With Smoke"] = {
85875,
},
["Призыв Змеевержца"] = {
85879,
},
["Silverpine Finale Master Summon Script (Bad Guys)"] = {
85880,
},
["AICast Bad Guy Summon"] = {
85881,
},
["Powder Keg Mod Aura Vision"] = {
85884,
},
["Summon Watcher 01"] = {
85885,
},
["Deathblade Shredder - Missile Launcher Visual"] = {
85886,
},
["Summon Watcher Mount Bunny 01"] = {
85887,
},
["Argent Flare Visual"] = {
85888,
},
["Серебряная сигнальная ракета"] = {
85889,
},
["Ping Watcher Mount 01"] = {
85890,
},
["Camera to Statue Beam 01"] = {
85893,
},
["Summon Watcher 02"] = {
85895,
},
["Summon Watcher Mount Bunny 02"] = {
85896,
},
["Сигнал эксперту по металлолому"] = {
85897,
},
["Summon Highbank Skirmisher"] = {
85899,
},
["Up to the Citadel: Summon SI:7 Squad Commander"] = {
85902,
},
["Up to the Citadel: Summon SI:7 Agent"] = {
85903,
},
["Ping Finale Actors 01"] = {
85905,
},
["Summon Watcher 03"] = {
85907,
},
["Summon Watcher Mount Bunny 03"] = {
85908,
},
["Summon Deathblade Shredder"] = {
85914,
},
["Смертоносный ракетный залп"] = {
85915,
},
["Up to the Citadel: Summon Kor'kron Squad Commander"] = {
85916,
},
["Up to the Citadel: Summon Kor'kron Assassin"] = {
85917,
},
["Защита крошшера"] = {
85921,
},
["Pre-Tipping Aura"] = {
85923,
},
["Silverpine Finale Master Summon Script (Godfrey+)"] = {
85924,
},
["Призыв Эшбери"] = {
85927,
},
["AICast Godfrey+ Summon"] = {
85928,
},
["Transform Creator"] = {
85929,
},
["Summon Falling Rocks 00"] = {
85930,
},
["Sylvanas Trigger 01"] = {
85931,
},
["Reverse Cast Summon Rocks"] = {
85932,
},
["Summon Rocks Script"] = {
85933,
},
["Щит валь'киры"] = {
85934,
},
["Summon Falling Rocks 01"] = {
85935,
},
["Summon Falling Rocks 02"] = {
85936,
},
["Summon Dust Bunny 03"] = {
85937,
},
["Summon Dust Bunny 04"] = {
85938,
},
["Summon Dust Bunny 05"] = {
85939,
},
["Summon Dust Bunny 06"] = {
85940,
},
["Summon Dust Bunny 07"] = {
85941,
},
["Summon Dust Bunny 08"] = {
85942,
},
["Summon Dust Bunny 09"] = {
85943,
},
["See Invis 10"] = {
85945,
152674,
},
["Creator Cast See Invis"] = {
85947,
},
["Удар разложения"] = {
85948,
220622,
277043,
295871,
295893,
330697,
373912,
373915,
373917,
1240994,
},
["Camera Eject"] = {
85949,
},
["Ping Clone"] = {
85951,
86841,
87399,
87686,
97653,
},
["Cities in Dust"] = {
85952,
},
["AICast Arthura & Co. Summon"] = {
85956,
},
["Cancel Daschla"] = {
85957,
},
["Cancel Arthura"] = {
85958,
},
["Cancel Agatha"] = {
85959,
},
["Cancel Cromush"] = {
85960,
},
["BFF Finale Zone Aura"] = {
85961,
},
["Summon Air Ravagers 01"] = {
85969,
},
["Summon Air Ravagers 02"] = {
85970,
},
["Summon Air Ravagers 03"] = {
85971,
},
["Summon Ramkahen Infantry 0"] = {
85972,
},
["Summon Sandstorm Elemental 01"] = {
85973,
},
["Summon Sandstorm Elemental 02"] = {
85974,
},
["Scorched Expanse Battle Master"] = {
85975,
},
["Forcecast Scorched Expanse Battle Master"] = {
85976,
},
["Summon Scorched Expanse Camera"] = {
85977,
},
["Camera Invisibility 19"] = {
85978,
},
["Up to the Citadel: Summon Cho'gall - Alliance"] = {
85998,
},
["Защитное зловонное облако"] = {
86002,
},
["Мрачно-коричневые чернила"] = {
86004,
},
["Чернила Преисподней"] = {
86005,
},
["Начертание (прославленный мастер)"] = {
86009,
},
["Сумеречный метеорит"] = {
86013,
86014,
88518,
},
["Up to the Citadel: Cho'gall's Backhand"] = {
86032,
},
["Рука Гул'дана"] = {
86040,
105174,
176725,
194227,
196282,
206844,
209125,
209126,
210015,
212256,
212258,
212262,
212721,
212722,
215736,
215738,
215739,
270215,
464890,
464895,
1250188,
1250273,
},
["Высвободить чары земли"] = {
86042,
99708,
},
["Колода Вулканов"] = {
86043,
},
["Cancel See Invis 11"] = {
86060,
},
["Up to the Citadel: Summon Cho'gall - Horde"] = {
86062,
},
["Блуждающие тени"] = {
86064,
86065,
},
["Ранцевый огнемет"] = {
86066,
158495,
},
["Decontaminate Stage 1"] = {
86075,
},
["Яростный рассекающий удар"] = {
86076,
},
["Generic Bravo Company Tech"] = {
86078,
},
["Вспарывание земли"] = {
86079,
},
["Clean Cannon Clean Burst"] = {
86080,
},
["Lightning Nova Periodic"] = {
86083,
},
["Decontaminate Stage 2"] = {
86084,
},
["Decontaminate Stage 3"] = {
86086,
},
["Сверхмощный выстрел"] = {
86090,
},
["Магия Пустоты"] = {
86091,
},
["Специализация на кожаной броне"] = {
86092,
86093,
86096,
86097,
86104,
120224,
120225,
120227,
178976,
226359,
1277734,
},
["Decontaminate Stage 2 (alternate)"] = {
86098,
},
["Специализация на кольчужных доспехах"] = {
86099,
86100,
86108,
86538,
366524,
},
["Специализация на латных доспехах"] = {
86101,
86102,
86103,
86110,
86113,
86535,
86536,
86537,
86539,
},
["Санобработка"] = {
86106,
1216631,
},
["Область мерзлоты"] = {
86107,
86111,
86122,
},
["Summon Southsea Parrots"] = {
86109,
86114,
86196,
86197,
86198,
},
["Hillbreaker AoE"] = {
86112,
},
["Summon Southsea Engineer"] = {
86115,
86225,
},
["Summon Southsea Grenadier"] = {
86116,
86117,
86186,
86187,
86188,
},
["Summon Southsea Burnmaster"] = {
86118,
86119,
86120,
86178,
86179,
},
["Открыть"] = {
86131,
86306,
151824,
232354,
232397,
235647,
238601,
256838,
257387,
289932,
291165,
312418,
317780,
324813,
352932,
355776,
356030,
356634,
358867,
368867,
383606,
395826,
403008,
404574,
421833,
421860,
421862,
1216653,
1219095,
1219488,
1251085,
1251086,
1251087,
1251088,
},
["Закрыть"] = {
86135,
86312,
257388,
289933,
291164,
324814,
352977,
},
["Гнетущая чума"] = {
86137,
},
["Greymane Combat Transform FX"] = {
86141,
},
["Spin"] = {
86142,
},
["Shake"] = {
86145,
},
["Секущий ветер"] = {
86182,
239432,
},
["Воронки"] = {
86189,
},
["Вызов торнадо"] = {
86192,
},
["A Fiery Reunion: Initiate Goldmine Channel at Magmatooth"] = {
86201,
},
["Мягкий ветерок"] = {
86204,
86205,
86206,
86207,
86208,
95217,
95218,
184907,
185098,
290654,
374426,
},
["Зона сумерек"] = {
86210,
86214,
93553,
},
["Колода Ураганов"] = {
86217,
},
["Сумеречное угасание"] = {
86226,
86227,
87945,
},
["Колода Землетрясений"] = {
86229,
},
["Колода Цунами"] = {
86241,
},
["Right Check, Master"] = {
86252,
},
["Left Check, Master"] = {
86253,
},
["Speed Check, Master"] = {
86254,
},
["Buck Left Warning"] = {
86255,
},
["Buck Right Warning"] = {
86256,
},
["Speed Warning"] = {
86257,
},
["Сфера Звезд"] = {
86263,
89314,
},
["Активация маяка телепортации"] = {
86264,
},
["Maximus Shoot"] = {
86265,
87021,
},
["Охранный смерч"] = {
86267,
86292,
414573,
},
["Camera to Clone Beam"] = {
86269,
},
["Apply Dummmy Aura"] = {
86272,
},
["Teleport to Surface"] = {
86278,
},
["Move the Mountain: Skullcrusher's Jump Anim Kit"] = {
86283,
},
["Грозовой фронт"] = {
86284,
86295,
86299,
86309,
86310,
86311,
86329,
87621,
87652,
87855,
87856,
87860,
88779,
88781,
91104,
91110,
91115,
91129,
95757,
413156,
},
["Liam Camera Channel"] = {
86285,
},
["Кромсающий выпад"] = {
86286,
},
["Разрушающийся сумеречный портал"] = {
86291,
86296,
},
["[DND] Vehicle Force Passenger 1 Send Event Points"] = {
86294,
},
["Refresh Gnomeregan Zone Aura"] = {
86297,
},
["Force Cast Refresh Gnomeregan Zone Aura"] = {
86298,
},
["Forged Documents Trigger Spell"] = {
86300,
},
["Нестабильный мрак"] = {
86301,
86302,
86305,
103766,
337918,
337919,
337920,
337922,
},
["Накопление силы"] = {
86307,
245754,
248424,
353288,
355049,
1300670,
},
["Portal Overload: Lightning Xplosion"] = {
86313,
},
["Portal Overload: Dust Xplosion"] = {
86322,
},
["Portal Overload: Frost Xplosion"] = {
86323,
},
["Click to Ride Trigger"] = {
86324,
},
["Smuggler's Hole Kill Credit"] = {
86325,
},
["Gimme Shelter Qualification Aura"] = {
86326,
},
["Signal Adarrah"] = {
86327,
},
["Peck Pufferfish"] = {
86328,
},
["Unbinding: Enslaved Inferno On Death"] = {
86333,
},
["Заклятье пылающего ада"] = {
86334,
},
["Unbinding: Enslaved Tempest On Death"] = {
86335,
},
["Благословение бури"] = {
86336,
248918,
257773,
267830,
1289229,
1310311,
},
["Unbinding: Enslaved Waterspout On Death"] = {
86337,
},
["Благословение изводня"] = {
86338,
},
["Вызов вихря"] = {
86340,
398707,
398710,
398711,
398712,
413150,
413151,
413152,
413153,
413154,
413155,
},
["Warden's Game: Summon Pawn"] = {
86342,
},
["Warden's Game: Summon Controller"] = {
86343,
},
["Sparking Console With Less Smoke"] = {
86348,
},
["Seahorse Mount Instruction"] = {
86358,
},
["Знамя клана Драконьей Пасти"] = {
86366,
},
["Warden's Game: Teleport Effect"] = {
86368,
},
["Украшение из ракушек"] = {
86370,
},
["Erunak Success Ping"] = {
86372,
},
["Ult Checker"] = {
86373,
},
["Стремительный вихрь"] = {
86374,
158485,
158488,
160435,
160436,
},
["Начертание быстростали"] = {
86375,
},
["Знамя Громового Молота"] = {
86376,
86393,
},
["Шокирующее разрушение"] = {
86379,
86380,
86386,
86406,
86408,
93063,
},
["Dazzling Destruction Stalker Visual"] = {
86383,
},
["Distract Them for Me: Alys Finnsson's Worgen Transform"] = {
86384,
},
["Вызов шокирующего разрушения"] = {
86385,
},
["Присутствие Хаккара"] = {
86387,
86390,
},
["Правой, левой"] = {
86392,
},
["Warden's Game: Despawn All Summons"] = {
86394,
},
["SUMMON DRAGONSPAWN VEHICLE (RENAME)"] = {
86399,
},
["Leper Gnome Slime Drip"] = {
86400,
},
["Начертание львиной гривы"] = {
86401,
},
["Начертание принца земли"] = {
86402,
},
["Начертание пламени Скверны"] = {
86403,
},
["Опаловая ловушка"] = {
86407,
},
["Знамя клана Драконей Пасти"] = {
86409,
},
["Выброс пузырьков"] = {
86411,
86412,
86413,
},
["Leper Gnome Zombie Anim"] = {
86414,
},
["Twilight Protection Buff"] = {
86415,
},
["Разбор ядер"] = {
86416,
},
["Cayden Ambush Quest Credit"] = {
86417,
},
["Summon Fusion Core"] = {
86418,
},
["Ядро синтеза"] = {
86419,
86427,
},
["Fusion Core Aura"] = {
86420,
},
["Fusion Core Trample"] = {
86422,
},
["Gnaws to Bait Beam Ping"] = {
86423,
},
["Козлобласт"] = {
86425,
},
["Sentinel's Game: Summon Start Pawn"] = {
86429,
},
["Sentinel's Game: Summon Complete Pawn"] = {
86430,
},
["Sentinel's Game: Summon Pawn 01"] = {
86431,
},
["Sentinel's Game: Beam"] = {
86432,
},
["Gnaws Wince"] = {
86433,
},
["Sentinel's Game: Validated Beam"] = {
86435,
},
["Teleport Grub"] = {
86436,
},
["Observe Gnaws 02"] = {
86437,
},
["БОЛЬШОЙ кровавый взрыв"] = {
86438,
105920,
},
["Ураганный ветер"] = {
86453,
86454,
86455,
136577,
403706,
1288864,
1288869,
1288873,
1288874,
1288885,
1289754,
1289755,
1289756,
1289758,
1289761,
1310720,
1311805,
1311808,
},
["Mount Speed Mod: Standard Ground Mount"] = {
86457,
},
["Mount Speed Mod: Epic Ground Mount"] = {
86458,
},
["Mount Speed Mod: Standard Flying Mount"] = {
86459,
},
["Mount Speed Mod: Epic Flying Mount"] = {
86460,
},
["Mount Speed Mod: Legendary Flying Mount"] = {
86461,
},
["Launch Shark Weak Aura"] = {
86462,
},
["Launch Shark Weak"] = {
86463,
},
["Топор из элементия"] = {
86466,
},
["Undearwater Breath"] = {
86482,
},
["Single Rainbow"] = {
86483,
},
["[DND] Gossip NPC Master Appearance"] = {
86484,
442190,
},
["Coup de Grace: Lirastrasza's Fireball - Trigger"] = {
86485,
},
["Coup de Grace: Lirastrasza's Fireball - Effect"] = {
86486,
},
["Великое пламя"] = {
86495,
86497,
86503,
86505,
86506,
},
["Mount Speed Mod: Walking Speed Ground Mount"] = {
86496,
86518,
},
["Живая вода"] = {
86499,
196994,
263944,
308296,
308303,
},
["Gnaws II Timer"] = {
86509,
},
["Mount Speed Mod: Epic Swimming Mount"] = {
86510,
},
["Gnaws II to Bait Beam Ping"] = {
86511,
},
["Ping Self"] = {
86515,
95842,
147307,
155739,
161564,
161565,
190267,
190910,
210243,
265932,
307906,
311099,
376877,
},
["Gnaws Stun Player"] = {
86517,
},
["Invisible Beam - track channel target"] = {
86520,
},
["Оседлать Костеглода"] = {
86521,
},
["Смертный приговор Костеглода"] = {
86523,
},
["Loot Coilshell Sifter Ping"] = {
86527,
},
["Надутый воздушный шар"] = {
86533,
},
["Coup de Grace: Loot FX + Stun"] = {
86540,
},
["Summon Harpoon Chain Bunny"] = {
86542,
},
["Ramkahen Prisoner Credit"] = {
86544,
},
["Sentinel's Game: Summon Pawn 02"] = {
86546,
},
["Sentinel's Game: Summon Pawn 03"] = {
86547,
},
["Sentinel's Game: Summon Pawn 04"] = {
86548,
},
["Sentinel's Game: Summon Pawn 05"] = {
86549,
},
["Sentinel's Game: Summon Pawn 06"] = {
86550,
},
["Sentinel's Game: Summon Pawn 07"] = {
86551,
},
["Sentinel's Game: Summon Pawn 08"] = {
86552,
},
["Sentinel's Game: Summon Pawn 09"] = {
86553,
},
["Sentinel's Game: Despawn All Summons"] = {
86555,
},
["Summon Nar'shola Ward Bunny"] = {
86556,
},
["TDDC 1: Summon Theldurin"] = {
86557,
},
["Bloody Explosion (HUGE - Purple)"] = {
86558,
},
["Kill Me!"] = {
86559,
},
["Detect Exclamation!"] = {
86560,
89811,
},
["Кулак Тельдарина"] = {
86561,
},
["TDDC 1: Knockback Elemental"] = {
86563,
},
["TDDC 1: Destroy Rock Heap"] = {
86564,
},
["Телепортация на Лунную поляну"] = {
86565,
86587,
224881,
311897,
},
["Модифицированный элементаль земли"] = {
86566,
},
["Cancel Spirit Vision"] = {
86567,
},
["Background Aura"] = {
86568,
86576,
},
["Крошечные зубки!"] = {
86569,
86593,
},
["Сланцевый шквал"] = {
86570,
86571,
},
["Багровое свечение"] = {
86572,
},
["Стряхивание кроколисков"] = {
86573,
},
["Грибное буйство"] = {
86574,
},
["Fungal Strike"] = {
86575,
},
["Ride Aura"] = {
86577,
},
["Ящик кроколисков"] = {
86578,
},
["Деревянный плот"] = {
86579,
},
["Потусторонняя броня"] = {
86583,
},
["Kill Captured Gryphon"] = {
86586,
},
["Ping Caimas"] = {
86588,
},
["Forcecast Ping Caimas"] = {
86590,
},
["Вылупливание из яйца"] = {
86594,
},
["Caimas Periodic"] = {
86595,
},
["Cancel Phase Binding"] = {
86596,
},
["See MacHurley's Ambush"] = {
86597,
},
["Kill Credit Backup"] = {
86598,
},
["Ping Budd"] = {
86599,
},
["Dwarf Carrying a Keg"] = {
86600,
},
["Сжечь тело орка из клана Драконьей Пасти"] = {
86601,
},
["Порочный рассекающий удар"] = {
86604,
87337,
1223111,
},
["Громыхающий рывок"] = {
86606,
},
["Engulfing Magic"] = {
86607,
},
["Таинственная карта удачи"] = {
86609,
},
["Удар кристаллического великана"] = {
86610,
},
["TDDC 1: Skybox Effect"] = {
86612,
},
["Карта Новолуния: разрушение"] = {
86615,
},
["Книга крови"] = {
86616,
},
["Изумрудный дождь"] = {
86617,
86639,
86651,
420907,
420908,
420911,
422597,
},
["Сводящий с ума крик"] = {
86620,
117708,
470610,
470611,
470615,
470616,
470617,
470618,
470619,
470620,
1223112,
},
["TDDC 1: Theldurin Transform"] = {
86621,
},
["Избыточная магия"] = {
86622,
86631,
},
["Mr. Goldmine's Wild Ride: Summon Mine Cart"] = {
86625,
},
["TDDC 1: Summon Deathwing"] = {
86628,
},
["SOTS Targeting"] = {
86632,
},
["Книга лорда Гниллинтона из прессованных духов"] = {
86640,
},
["Руководство по исследованию подземелий"] = {
86641,
},
["Божественный спутник"] = {
86642,
},
["Боевой фолиант"] = {
86643,
},
["Слизень-оригами"] = {
86644,
89211,
},
["Камень-оригами"] = {
86645,
89201,
},
["Жук-оригами"] = {
86646,
89187,
89188,
},
["Ключ к иным мирам"] = {
86648,
},
["Рунический посох"] = {
86649,
},
["Покрытый шипами посох"] = {
86652,
},
["Инкрустированный серебром посох"] = {
86653,
},
["Поддельные документы"] = {
86654,
89244,
},
["Древний защитник"] = {
86657,
360879,
},
["SOTS Summon"] = {
86658,
},
["Защитник древних королей"] = {
86659,
174535,
175548,
212641,
337851,
393108,
},
["Halthar Sends His Mount Away"] = {
86671,
},
["TDDC 3: Summon Martek's Hog"] = {
86675,
},
["Свет древних королей"] = {
86678,
},
["TDDC 3: Martek's Hog Transform"] = {
86680,
},
["TDDC 2: Summon Deathwing"] = {
86681,
},
["Vehicle - Switch to Seat 5"] = {
86683,
},
["Summon Baron's Cannon Bunny (South)"] = {
86685,
},
["Полет из пушки в сторону Бабы Тиночерп"] = {
86686,
},
["The Baron's Cannon - Force Cast Fall Aura (South To Baba's)"] = {
86687,
},
["Древний рыцарь"] = {
86701,
86703,
},
["Древняя ярость"] = {
86704,
405316,
406172,
},
["Мощный размах"] = {
86709,
389567,
},
["Сумеречный удар"] = {
86713,
93551,
95362,
203112,
456751,
},
["TDDC 2: Channel to Deathwing"] = {
86714,
},
["Великая сила бури"] = {
86715,
86930,
87328,
87518,
87521,
87553,
413191,
},
["Драконья пагуба"] = {
86717,
},
["TDDC 2: Weather"] = {
86723,
},
["Поднимающаяся земля"] = {
86725,
},
["Беспорядочные удары"] = {
86726,
86727,
},
["Расщепление души"] = {
86728,
154835,
190753,
322557,
340707,
1306147,
},
["Mr. Goldmine's Wild Ride: Summon Initiate Goldmine QG"] = {
86730,
},
["Cosmetic - Thin Rope (Base -> Left Hand)"] = {
86731,
},
["Cosmetic - Thin Rope (Base -> Right Hand)"] = {
86732,
},
["Град ударов живодера"] = {
86733,
86734,
},
["Посвященный Клондацк"] = {
86735,
},
["Сильнейший ушиб"] = {
86738,
},
["Mr. Goldmine's Wild Ride: Resummon Initiate Goldmine QG"] = {
86739,
},
["Грязный прием"] = {
86740,
},
["Mr. Goldmine's Wild Ride: Mine Cart Sound 02"] = {
86742,
},
["Крюк на цепи"] = {
86744,
170574,
302173,
320678,
343369,
346608,
},
["Begin Croc Pit Event"] = {
86746,
},
["Tahet Freed Credit"] = {
86747,
},
["Initialize Uldum Intro"] = {
86748,
},
["Player Prep"] = {
86750,
},
["Summon Caravan"] = {
86752,
87170,
93641,
118780,
},
["Summon Pack Mule"] = {
86754,
},
["Summon Budd's Camel"] = {
86755,
},
["Summon Samir's Camel"] = {
86756,
},
["Summon Mack's Camel"] = {
86757,
},
["Summon Adarrah's Camel"] = {
86758,
},
["Проверка ожидающих"] = {
86762,
87143,
},
["Вызов штормградского стражника"] = {
86764,
},
["Ртутное поглощение"] = {
86766,
},
["Прочтение обращения короля"] = {
86767,
},
["Show Me Your Papers Completion Inquiry"] = {
86775,
87190,
},
["Fiery Alesplosion"] = {
86776,
},
["Создание подозрительной записки"] = {
86779,
},
["Говорить"] = {
86781,
},
["Протекающая ртуть"] = {
86785,
},
["Ртутная лужа"] = {
86790,
},
["Cosmetic - Nature Beam State Base"] = {
86794,
},
["Кристаллический стрелы"] = {
86798,
86799,
},
["Дикая энергия"] = {
86800,
136738,
232017,
232020,
232021,
232023,
389007,
1225834,
},
["Wild Energy Passive"] = {
86801,
},
["Притягивание"] = {
86804,
142499,
142505,
142506,
164579,
351060,
351320,
351328,
351330,
395744,
395745,
441481,
},
["Отталкивающее поле"] = {
86806,
166892,
173922,
},
["Ride Horde Hauler"] = {
86807,
},
["Кипящее извержение"] = {
86808,
},
["Поджечь"] = {
86809,
123729,
255010,
255053,
256870,
},
["Ртутный дождь"] = {
86810,
86811,
},
["Player Transform"] = {
86813,
},
["Ping Camera 00"] = {
86815,
},
["Погибель великанов"] = {
86816,
},
["Защита от заклинаний"] = {
86817,
390667,
},
["Безумный порыв"] = {
86820,
161088,
161089,
161090,
161102,
162160,
169225,
175726,
},
["Talk (With UseStanding impact)"] = {
86823,
},
["[DND] Cloned Cultist - 01 - Summon"] = {
86828,
},
["Трезвость"] = {
86829,
},
["Неминуемая судьба"] = {
86830,
86838,
86851,
},
["[DND] Cloned Cultist - 02 - Visual Appearance"] = {
86831,
},
["Арест сектанта"] = {
86839,
87355,
},
["Экспериментальное закапывание"] = {
86842,
},
["Ping All Actors 00"] = {
86843,
},
["Извержение темной магии"] = {
86845,
86846,
86849,
170181,
179155,
317782,
317783,
373513,
413012,
413059,
457446,
457448,
1226917,
1226918,
1226919,
1244599,
1244600,
1315574,
1315575,
1315576,
},
["Начертание неразрушимого кварца"] = {
86847,
},
["Master Ping All Actors"] = {
86848,
},
["Cosmetic Green Cloud"] = {
86853,
},
["Великое начертание неразрушимого кварца"] = {
86854,
},
["Пьютеровый кубок"] = {
86857,
},
["Керамическая погребальная урна"] = {
86864,
},
["Иссеченный охотничий нож"] = {
86865,
},
["Игральные кости"] = {
86866,
},
["Пытка растрескавшейся земли"] = {
86867,
},
["Summon Beak"] = {
86868,
},
["Beak Guardian Aura"] = {
86869,
},
["Пульт управления порталом огня"] = {
86873,
},
["Подлость"] = {
86878,
},
["Эскиз ювелирного изделия"] = {
86887,
},
["Выкройка для кожевников"] = {
86889,
},
["Заклинание для наложения чар"] = {
86891,
},
["[DND] Arrested Cultist Credit"] = {
86897,
},
["Начертание заряженного магнита"] = {
86898,
},
["Великое начертание заряженного магнита"] = {
86899,
},
["Начертание зазубренного камня"] = {
86900,
},
["Великое начертание зазубренного камня"] = {
86901,
},
["Начертание разбитого кристалла"] = {
86906,
86909,
},
["Великое начертание разбитого кристалла"] = {
86907,
},
["[DND] Arrest Cultist Credit Aura"] = {
86910,
},
["Нестабильное заземляющее поле"] = {
86911,
},
["Take Off Anim Kit"] = {
86915,
92569,
},
["Storm Rune Beam A"] = {
86921,
},
["Storm Rune Beam B"] = {
86923,
},
["[DND] Arrested Cultist Delivery Credit"] = {
86924,
},
["Storm Rune Beam C"] = {
86925,
},
["SOTS Trigger"] = {
86926,
},
["Магический знак Служителей Земли"] = {
86931,
},
["Магический знак Хиджала"] = {
86932,
},
["Магический знак Нагорья"] = {
86933,
},
["Магический знак рамкахенов"] = {
86934,
},
["Под арестом"] = {
86938,
87177,
99365,
},
["Прочитать дневник"] = {
86939,
},
["Размещение свечки сектанта"] = {
86940,
},
["Summon Beam Target Bunny"] = {
86942,
105109,
105270,
105668,
},
["Ping Camera 01"] = {
86943,
},
["Ping Beam Target"] = {
86944,
},
["Rune Ruination: Twilight Rune of Fire"] = {
86945,
},
["Rune Ruination: Twilight Rune of Air"] = {
86946,
},
["Ping Detained Cultist"] = {
86950,
},
["Detained Cultist Credit"] = {
86951,
},
["Ping All Actors 01"] = {
86953,
},
["Ejection Spell"] = {
86954,
},
["Rune Ruination: Twilight Rune of Water"] = {
86955,
},
["Rune Ruination: Twilight Rune of Earth"] = {
86957,
},
["Master Summon Beam Target 02"] = {
86960,
},
["Полезный опыт"] = {
86963,
},
["Summon Beam Target Bunny 02"] = {
86964,
},
["Switch to Seat 3"] = {
86967,
},
["Forcecast Switch to Seat 3"] = {
86968,
},
["Ping Camera 02"] = {
86970,
97927,
},
["Pre-Forcecast Switch to Seat 3"] = {
86971,
},
["Знаток местности"] = {
86972,
},
["Зона свободных полетов"] = {
86973,
},
["Драконье проклятье"] = {
86975,
},
["Огонь и вода"] = {
86976,
},
["Коленодроб"] = {
86977,
},
["Invisible Beam TEST"] = {
86979,
},
["Смертельная прогулка"] = {
86980,
},
["Storm Rune Beam AA"] = {
86981,
},
["Способности к механике"] = {
86982,
},
["28 глав спустя"] = {
86983,
},
["Tol'vir Stoneform"] = {
86985,
},
["Ритуал порталов"] = {
86986,
87149,
},
["Donnelly Ping"] = {
86987,
},
["Вечная жизнь"] = {
86988,
},
["Teleport Lady Humps"] = {
86990,
},
["Великая охота"] = {
86992,
},
["Teleport Adarrah's Camel"] = {
86993,
},
["Cosmetic - Goblin Lightbulb"] = {
86994,
},
["Teleport Mule"] = {
86995,
},
["Donnelly Ping from Player"] = {
86996,
},
["Teleport Caravan"] = {
86997,
},
["Donnelly Ping from Player, Master"] = {
86998,
},
["Teleport Mack's Camel"] = {
86999,
},
["Teleport Samir's Camel"] = {
87001,
},
["Teleport Budd's Camel"] = {
87002,
},
["Dwarf Pushing a Wheelbarrow [Looks bad - don't use]"] = {
87005,
},
["Master Summon Skarf"] = {
87010,
},
["Beak Timer Aura"] = {
87011,
},
["Summon Skarf"] = {
87012,
},
["Epicus Shrink"] = {
87016,
},
["Summon Holographic Projector"] = {
87017,
87018,
87019,
87020,
},
["Произведено прижигание"] = {
87024,
},
["Уничтожающая турель"] = {
87027,
},
["Troggish Troubles: Summon Ruffian (Random)"] = {
87029,
},
["Troggish Troubles: Summon Goon (Random)"] = {
87031,
},
["Hacking the Gibson Visual"] = {
87032,
},
["Hacking the Gibson Animkit"] = {
87033,
},
["Master Summon Pygmies"] = {
87035,
},
["Summon Pygmy 00"] = {
87036,
},
["Summon Pygmy 01"] = {
87037,
},
["Summon Pygmy 02"] = {
87039,
},
["Summon Pygmy 03"] = {
87040,
},
["Summon Pygmy 04"] = {
87041,
},
["Summon Pygmy 05"] = {
87042,
},
["Hacking the Gibson FX 01"] = {
87043,
},
["Summon Hyena 00"] = {
87044,
},
["Summon Hyena 01"] = {
87045,
},
["Summon Hyena 02"] = {
87046,
},
["Summon Hyena 03"] = {
87047,
},
["Hacking the Gibson FX 02"] = {
87048,
},
["Summon Hyena 04"] = {
87049,
},
["Summon Hyena 05"] = {
87050,
},
["Summon Hyena 06"] = {
87051,
},
["Hacking the Gibson FX 03"] = {
87052,
},
["Ледяная буря"] = {
87053,
87055,
87103,
87406,
87408,
87469,
87470,
87472,
88239,
91020,
105256,
159475,
190201,
190203,
190204,
213083,
213085,
213130,
213131,
214191,
230330,
239450,
239595,
239640,
239641,
239896,
278487,
301737,
301742,
372851,
372961,
376657,
376658,
376659,
383925,
383984,
384001,
384002,
384097,
385518,
385621,
389158,
389159,
389287,
389289,
393914,
393915,
393917,
395186,
396399,
396400,
396401,
397023,
397076,
397077,
401848,
1235656,
1235658,
1235684,
1243575,
1243596,
1294028,
1297738,
1297739,
1297740,
1297749,
1307308,
1311543,
1312759,
1312760,
1312761,
},
["Прерывание ритуала: квартал дворфов"] = {
87054,
},
["Прерывание ритуала: Соборная площадь"] = {
87056,
},
["Прерывание ритуала: Парк"] = {
87058,
},
["Cosmetic - Gift of the Water Spirit"] = {
87062,
},
["Periodic Water Visual"] = {
87063,
},
["Portal Backfire"] = {
87064,
},
["Cancel Hacking the Gibson Visual"] = {
87072,
},
["Troggish Troubles: KC1"] = {
87073,
},
["Troggish Troubles: KC2"] = {
87074,
},
["Troggish Troubles: KC3"] = {
87075,
},
["Troggish Troubles: KC4"] = {
87076,
},
["Summon Pygmy 06"] = {
87078,
},
["Summon Pygmy 07"] = {
87079,
},
["Призыв паучонка"] = {
87082,
98893,
98895,
99281,
203499,
217622,
221381,
239946,
260892,
260893,
266141,
},
["Призыв паучат"] = {
87084,
155215,
227307,
257498,
339540,
394918,
394920,
},
["Гоблинский трицикл"] = {
87090,
},
["Гоблинский турботрицикл"] = {
87091,
},
["Скорость синтеза"] = {
87094,
},
["В сетях"] = {
87097,
134111,
278820,
294329,
296135,
397022,
},
["Мощь Лордерона"] = {
87104,
},
["Marshtide Knight - Kill Ogre Instantly"] = {
87105,
},
["Stonard Ogre - Kill Knight Instantly"] = {
87106,
},
["Fade to Black"] = {
87107,
88267,
88629,
89147,
89315,
89321,
90060,
90092,
91102,
93371,
93481,
93488,
93949,
94044,
94053,
94198,
94642,
95942,
97526,
97710,
98819,
98894,
99989,
100025,
100039,
100046,
100047,
100139,
102687,
102846,
102852,
104363,
104948,
104982,
105129,
105278,
111015,
114426,
125471,
130411,
154008,
},
["Teleport Camera 01"] = {
87108,
94096,
94279,
},
["Master Summon Scene"] = {
87109,
},
["Summon Beam Target Bunny 03"] = {
87110,
},
["Ping Camera 03"] = {
87111,
},
["Teleport Clone"] = {
87112,
91569,
97652,
},
["Ritual of Summoning - Summon Portal"] = {
87116,
},
["Summon Prince Nadun"] = {
87119,
89077,
},
["Summon Final Pygmy 00"] = {
87120,
},
["Summon Final Pygmy 01"] = {
87121,
},
["Holographic Projector Effect - Eredar"] = {
87122,
},
["Summon Neferset Guardian 00"] = {
87123,
},
["Summon Neferset Guardian 01"] = {
87124,
},
["Holographic Projector Effect - Strider"] = {
87125,
},
["Holographic Projector Effect - Shark"] = {
87126,
},
["Summon Warden"] = {
87127,
},
["Summon Samir FINAL"] = {
87128,
},
["Summon Adarrah FINAL"] = {
87129,
},
["Summon Mack FINAL"] = {
87130,
},
["Summon Budd FINAL"] = {
87131,
},
["Ping All Actors 02"] = {
87132,
},
["Master Ping All Actors 02"] = {
87133,
},
["Ancient Protectors: Guardian Freeze Aura"] = {
87134,
},
["Прочтение обращения вождя"] = {
87140,
},
["Прерывание ритуала: Волок"] = {
87144,
},
["Прерывание ритуала: аллея Чести"] = {
87145,
},
["Прерывание ритуала: Западные врата"] = {
87146,
},
["Ancient Protectors: Awaken"] = {
87147,
},
["Вызов оргриммарского рубаки"] = {
87148,
},
["Summon Tanzar FINAL"] = {
87150,
},
["Summon Harkor FINAL"] = {
87157,
},
["Ping All Actors 03"] = {
87165,
},
["Caravan Ready"] = {
87167,
},
["Nyxondra's Prison"] = {
87169,
},
["Длинная рука закона"] = {
87172,
87173,
205279,
205280,
},
["Enable Caravan Event"] = {
87181,
},
["Summon Bandit"] = {
87183,
},
["Player Summon Bandit Aura"] = {
87184,
},
["Return to Blam: Summon Whelp Corpse + Aura"] = {
87186,
},
["Return to Blam: Summon Wild Egg"] = {
87196,
},
["Return to Blam: Summon Nyxondra's Egg"] = {
87197,
},
["Return to Blam: Eye Visual"] = {
87199,
},
["Return to Blam: Summon Eye"] = {
87203,
},
["Грех и кара"] = {
87204,
131556,
292485,
},
["Return to Blam: Corruption Visual"] = {
87206,
},
["Return to Blam: Summon Corruption 1"] = {
87207,
},
["Return to Blam: Summon Corruption 2"] = {
87208,
},
["Return to Blam: Summon Corruption 3"] = {
87209,
},
["I am a Wheelbarrow"] = {
87211,
},
["Наклониться влево!"] = {
87217,
},
["Return to Blam: Summon Viable Egg"] = {
87218,
},
["Наклониться вправо!"] = {
87219,
},
["Twilight Power"] = {
87220,
},
["Жгучая решимость"] = {
87221,
425653,
},
["Бросок клинка волшебника"] = {
87222,
},
["Призыв волкоидов"] = {
87223,
87224,
},
["Призыв Судьбоскала"] = {
87225,
},
["Overseer Idra'kess: Nespirah Abscess"] = {
87227,
},
["Огненный барьер"] = {
87229,
87231,
95791,
106723,
},
["Copy Damage"] = {
87230,
180331,
},
["Beam Clash"] = {
87234,
},
["Generic Quest Invisibility 18"] = {
87237,
},
["Нулевая мощность"] = {
87239,
123476,
},
["Волна тайной магии"] = {
87249,
385958,
1214081,
1223859,
1227631,
1242071,
1242088,
1249133,
},
["Тушение огней"] = {
87250,
87269,
161761,
313232,
313464,
},
["Water of Life: Ribbon of Souls"] = {
87254,
},
["Water of Life: Loot FX + Ghost State"] = {
87256,
},
["Cancel Event"] = {
87258,
},
["Permanent Feign Death (Drowned Anim Kit)"] = {
87259,
153706,
167503,
195137,
231580,
},
["Aggro Bandit"] = {
87260,
87261,
},
["The Lost Vikings: Summon Eric"] = {
87262,
},
["The Lost Vikings: Summon Baelog"] = {
87263,
},
["The Lost Vikings: Summon Olaf"] = {
87264,
},
["Lost Vikings: Guardian Aura - Alliance"] = {
87265,
},
["The Hammer of Twilight: Hammer Visual State + Invis"] = {
87266,
},
["Has Water Bucket"] = {
87268,
87270,
},
["Player Water Bucket Check"] = {
87271,
},
["Give Player Water Bucket"] = {
87272,
},
["Могучий рев Олафа"] = {
87274,
87283,
},
["Глухая защита Олафа"] = {
87275,
87282,
},
["Выстрел Бейлога"] = {
87276,
87281,
},
["Боевой крик Бейлога"] = {
87277,
87280,
87285,
},
["Рывок Эрика"] = {
87278,
},
["Карманное зелье Эрика"] = {
87279,
87284,
},
["Stonard Attack - Skybox"] = {
87292,
},
["Предстоящее спасение"] = {
87293,
87296,
},
["Gasping for Breath"] = {
87294,
87295,
},
["Play Sound: Rock Loop"] = {
87297,
},
["Рог рамкахенов"] = {
87298,
},
["Only Swimming/Surface Swimming Mounts Underwater"] = {
87300,
},
["Harrison Cast Sound Foot Seat"] = {
87301,
},
["Harrison Foot Seat Sound"] = {
87302,
},
["Harrison Cast Sound Calf Seat"] = {
87303,
},
["Harrison Calf Seat Sound"] = {
87304,
},
["Harrison Cast Sound Hand Seat"] = {
87306,
},
["Harrison Hand Seat Sound"] = {
87307,
},
["Harrison Cast Sound Shoulder Seat"] = {
87308,
},
["Harrison Arm Seat Sound"] = {
87311,
},
["Harrison Shoulder Seat Sound"] = {
87312,
},
["Harrison Head Seat Sound"] = {
87313,
},
["Harrison Cast Sound Head Seat"] = {
87314,
},
["[PH] Enchanted Lantern Passive"] = {
87315,
},
["Holographic Projector Periodic - Shark"] = {
87316,
},
["Holographic Projector Periodic - Eredar"] = {
87317,
},
["Holographic Projector Periodic - Strider"] = {
87318,
},
["Rock Fall Sound"] = {
87319,
},
["Rock Fall Timer"] = {
87320,
},
["Пелена мерцающего песка"] = {
87322,
},
["Пиррова аура"] = {
87323,
},
["Harrison Rope Sound"] = {
87331,
},
["Force Player to Ride Goldrinn"] = {
87332,
},
["Harrison Cast Sound Calf Seat EXIT"] = {
87333,
},
["Harrison Calf Seat Exit Sound"] = {
87334,
},
["Harrison Long Swing Sound"] = {
87340,
},
["Духовая трубка"] = {
87341,
193258,
248988,
256478,
270302,
270510,
},
["Harrison Cast Sound Calf Seat EXIT 02"] = {
87343,
},
["Смертокрылыш"] = {
87344,
},
["Harrison Calf Seat ROPE Sound"] = {
87345,
},
["Statue Impact Sound 02"] = {
87348,
},
["Statue Impact Sound 03"] = {
87349,
},
["Statue Impact Sound 04"] = {
87350,
},
["[DND] Cloned Cultist - 02 - Summon"] = {
87353,
},
["Астральный облик"] = {
87354,
208258,
236067,
296497,
},
["Skullcrusher the Mountain: Summon Skullcrusher the Mountain"] = {
87357,
},
["Skullcrusher the Mountain: Summon Cho'gall"] = {
87358,
},
["Удар топтателя гробниц"] = {
87360,
},
["Skullcrusher the Mountain: Cast Mirror Image"] = {
87361,
},
["Skullcrusher the Mountain: Summon Mirror Image"] = {
87362,
},
["Skullcrusher the Mountain: Summon Camera Vehicle"] = {
87363,
},
["Disarm Bomb Bot"] = {
87365,
},
["Шифрователь управляющих команд"] = {
87368,
},
["Starting Emote"] = {
87371,
},
["Victory Emote"] = {
87372,
},
["Quest Invisibility 25"] = {
87375,
90510,
},
["I am a Twilight Cage"] = {
87380,
},
["Могильное проклятье"] = {
87382,
},
["Шлем викинга"] = {
87391,
235430,
},
["Сапфировый взгляд"] = {
87396,
},
["Star Power"] = {
87397,
},
["Master Cast See Invis"] = {
87400,
},
["Invisibility Detection Quest 25"] = {
87401,
89323,
90511,
93947,
94259,
},
["Натиск искателей приключений"] = {
87402,
},
["Взрывающаяся звезда"] = {
87405,
136800,
227161,
227236,
306989,
307772,
307795,
311957,
311960,
311985,
312733,
350799,
353632,
353635,
},
["Siphon Stars"] = {
87409,
},
["Summon Worgen Vandal 01"] = {
87411,
},
["Summon Worgen Vandal 02"] = {
87412,
},
["Summon Worgen Vandal 03"] = {
87413,
},
["Summon Worgen Vandal 04"] = {
87414,
},
["Summon Worgen Vandal 05"] = {
87415,
},
["Summon Worgen Vandal 06"] = {
87416,
},
["Invisibility Detection Quest 24"] = {
87418,
},
["Выброс пламени Тьмы"] = {
87420,
169020,
184724,
184725,
407290,
},
["Dash n' Kill"] = {
87421,
},
["Camera Dummmy Aura"] = {
87422,
},
["Camera to Big Beam"] = {
87423,
},
["RG: Summon Rhea"] = {
87433,
},
["RG: Summon Player Mirror Image"] = {
87434,
},
["RG: Summon Camera"] = {
87435,
},
["RG: Master Force Phase/Invis"] = {
87436,
},
["RG: Cancel Phase and Teleport"] = {
87437,
},
["RG: Mirror Image Aura"] = {
87439,
},
["RG: Script Effect Player Cast Mirror Image"] = {
87440,
},
["RG: Summon Deathwing"] = {
87442,
},
["Древесина"] = {
87443,
269789,
282590,
291925,
},
["RG: Channel to Deathwing"] = {
87444,
},
["RG: Trigger to Deathwing"] = {
87445,
},
["RG: Channel to Player Mirror Image"] = {
87446,
},
["Skullcrusher the Mountain: Skullcrusher's Backhand"] = {
87448,
},
["RG: Summon Note"] = {
87456,
},
["RG: Hold Egg"] = {
87457,
},
["Deathwing FlySitGround"] = {
87458,
},
["RG: Summon Egg"] = {
87460,
},
["Cosmetic - Emote State: Fall"] = {
87462,
},
["Cosmetic - Stand Variation 2"] = {
87463,
},
["HOLY POWWAAAAA"] = {
87464,
},
["Stormwind Citizen: Update Interacitons"] = {
87473,
},
["Заземляющее поле"] = {
87474,
87514,
87725,
87726,
411914,
},
["Released Gryphon Ping"] = {
87475,
},
["Orgrimmar Citizen: Update Interacitons"] = {
87476,
},
["Bloody Mouth"] = {
87478,
},
["Periodic Player Search Trigger"] = {
87482,
},
["Periodic Player Search Effect"] = {
87483,
},
["Periodic Player Search Event"] = {
87484,
},
["Summon Goldrinn Hub Ysera"] = {
87486,
},
["Exodar Portal State"] = {
87488,
},
["Mullan Gryphon Credit"] = {
87513,
},
["Summon Tortolla Hub Ysera"] = {
87516,
},
["Grounding Field Visual Beams"] = {
87517,
},
["Ленточка принцессы"] = {
87519,
},
["Summon Aviana Hub Ysera"] = {
87522,
},
["Extreme Unction"] = {
87524,
},
["Rise to the Light"] = {
87525,
},
["Remember the Light - Master Summon Trigger"] = {
87530,
},
["Remember the Light - Summon Anchorite Avuun"] = {
87534,
},
["Remember the Light - Summon Prophet Velen"] = {
87536,
},
["Remember the Light - Summon Magtoor"] = {
87538,
},
["Harrison Anim Replacement"] = {
87541,
},
["Shadow Volley Boss Emote"] = {
87542,
},
["Shadowstride"] = {
87543,
},
["Мороз по коже"] = {
87569,
294293,
},
["Shadow's Orders Periodic Trigger"] = {
87576,
},
["Flame's Orders Periodic Trigger"] = {
87581,
},
["Создание активирующего устройства титанов"] = {
87585,
},
["Ex-KEF: Summon Amakkar"] = {
87589,
},
["Ex-KEF: Summon Gargal"] = {
87590,
},
["Ex-KEF: Summon Jurrix"] = {
87591,
},
["Ex-KEF: Active Aura"] = {
87592,
},
["Огневая вспышка Джаррикса"] = {
87593,
87612,
},
["Искажение времени Джаррикса"] = {
87596,
87598,
87611,
},
["Shadowstride Reversecast"] = {
87600,
},
["Summon Shadowstride Bunny"] = {
87605,
},
["Могучий рев Гаргала"] = {
87606,
87614,
},
["Осадный щит Гаргала"] = {
87607,
87613,
},
["Удар Амаккара по почкам"] = {
87608,
},
["Карманное зелье Амаккара"] = {
87609,
87610,
},
["Огненный шар стража титанов"] = {
87620,
},
["Пробуждение стража"] = {
87623,
},
["Цепкие тени"] = {
87624,
87629,
186350,
190482,
190736,
221208,
221217,
249465,
249466,
249467,
274245,
455662,
458840,
459541,
1225385,
},
["Gripping Shadows Search Periodic"] = {
87625,
},
["[DNT] Cancel"] = {
87626,
367625,
368565,
372676,
375202,
398955,
399791,
406226,
406248,
407340,
416274,
416724,
417267,
417305,
417389,
417719,
417850,
419515,
419525,
421498,
421582,
421871,
422231,
423091,
423112,
423492,
429367,
429369,
430449,
434238,
434239,
434392,
434882,
434959,
434988,
435545,
437220,
444464,
445472,
455965,
455999,
456009,
456014,
456015,
456016,
456019,
456484,
456921,
463336,
1231193,
1231269,
1231791,
1239462,
1239465,
1239796,
1239921,
1240087,
1241607,
1241891,
1246646,
1266226,
1276886,
1279776,
1281346,
1282102,
1286030,
1286031,
1286032,
},
["Печенье с предсказанием"] = {
87628,
88019,
},
["Bloodlust State"] = {
87631,
},
["Оглушительный взрыв"] = {
87632,
87638,
212127,
273388,
336875,
367975,
400296,
1296247,
1297860,
1299947,
},
["Concussive Blast Search Periodic"] = {
87633,
},
["Remember the Light - Reapply Quest Invis"] = {
87639,
},
["Угощение из жареного дракона"] = {
87643,
87763,
88011,
},
["Волшебное угощение из морепродуктов"] = {
87644,
87806,
88036,
},
["Перьевая наживка"] = {
87646,
88017,
},
["Эспрессо Звездного огня"] = {
87648,
88045,
},
["Удовлетворение"] = {
87649,
1276012,
},
["Ex-KEF: Guardian Aura - Horde"] = {
87651,
},
["Сумеречный панцирь"] = {
87654,
},
["Сумеречное вливание"] = {
87655,
95564,
},
["Ветхие руины"] = {
87656,
},
["Боевой запал"] = {
87657,
202316,
316045,
},
["Почти смертельное падение"] = {
87658,
},
["Обжигающий взгляд"] = {
87659,
87660,
87661,
87662,
87663,
87665,
89001,
89002,
89013,
89208,
194312,
209254,
209255,
209263,
209268,
209278,
209282,
211293,
211296,
211297,
211298,
211299,
211300,
211303,
211304,
211305,
343912,
343913,
410126,
410201,
1282105,
1308818,
},
["Tailgunner Initialize"] = {
87664,
},
["Notify Stalker of Presence"] = {
87674,
},
["Summon Burly Sea Trooper"] = {
87675,
},
["Размашистая атака"] = {
87680,
88102,
88105,
},
["Summon Unconscious Trooper"] = {
87681,
},
["Summon Bomber"] = {
87682,
319344,
},
["Месть дракона"] = {
87683,
},
["Skullcrusher the Mountain: Lightning Storm Cloud"] = {
87685,
},
["Reverse Cast Generic Invisible Beam"] = {
87687,
},
["Phase Player"] = {
87688,
88111,
130750,
},
["Harrison Ping Plane"] = {
87695,
},
["Clone Ping Plane"] = {
87696,
},
["Reverse Cast Ride S2 (Current Target)"] = {
87700,
},
["Biker Helmet"] = {
87703,
},
["Brawler Explosion"] = {
87705,
},
["Brawler Parts 00"] = {
87706,
},
["Brawler Parts 01"] = {
87708,
},
["Brawler Parts 02"] = {
87711,
},
["Телепорт к Итару"] = {
87712,
},
["[DND] Summon Mossflayer Abducter"] = {
87714,
87715,
95995,
},
["Тотем бури"] = {
87720,
114569,
114675,
127010,
210651,
210652,
262396,
262397,
304673,
382765,
},
["Beam A"] = {
87721,
},
["Beam B"] = {
87722,
},
["Beam C"] = {
87723,
},
["Prism Beams"] = {
87724,
},
["Summon Officer"] = {
87730,
},
["Summon Sea Troops"] = {
87731,
},
["Transform Player"] = {
87734,
},
["TDDC 2: Summon Lucien"] = {
87737,
},
["Summon Trooper 01"] = {
87738,
},
["Helgrum - Master Summon Trigger"] = {
87739,
},
["TDDC 2: Lucien Transform 1"] = {
87741,
},
["Сжатие мира"] = {
87743,
},
["Summon Trooper 02"] = {
87744,
},
["Walk (Anim Replacement)"] = {
87745,
361671,
},
["Put It On: Camera Channel"] = {
87746,
},
["Launch Meteor"] = {
87747,
},
["TDDC 2: Lucien Transform 2"] = {
87748,
},
["Put It On: Summon Quartermaster Rallings"] = {
87752,
},
["Извержение пламени"] = {
87753,
87754,
87755,
89547,
157467,
244912,
288491,
300852,
300853,
300865,
300868,
300910,
375059,
375061,
376783,
394652,
413005,
454837,
},
["Обнаружение Трона Приливов"] = {
87758,
},
["Put It On: Summon Darkbreak Guard"] = {
87760,
},
["Cloud Visual"] = {
87769,
},
["Верный удар"] = {
87771,
103693,
},
["Diamant Ping 006"] = {
87773,
},
["Diamant Ping 006, Master"] = {
87774,
},
["Diamant Ping 007"] = {
87775,
},
["Diamant Ping 007, Master"] = {
87776,
},
["Обыск облака"] = {
87777,
},
["Отчаянное ускорение"] = {
87780,
},
["Summon Turret"] = {
87781,
},
["Ride Vehicle Seat 3 - JSB"] = {
87782,
},
["TDDC 2: Ride Vehicle - Seat 8"] = {
87783,
},
["See Quest Invis 1 - Vehicle"] = {
87785,
},
["TDDC 2: Lucien Boss Whisper 08"] = {
87786,
},
["Put It On: Summon Taley"] = {
87787,
},
["TDDC 2: Sunny Weather Effect"] = {
87788,
},
["Put It On: Summon Innkeeper Nerius"] = {
87789,
},
["TDDC 2: Summon the Sun"] = {
87790,
},
["Put It On: Summon Cavern Grunt"] = {
87792,
},
["Cancel Transform"] = {
87797,
},
["Reverse Cast Ride Tailgun"] = {
87798,
},
["TDDC 2: Lucien Boss Whisper 09"] = {
87799,
},
["TDDC 2: Lucien Boss Whisper 10"] = {
87800,
},
["TDDC 2: Summon Cowardly Deathwing"] = {
87802,
},
["Spider Egg Aura"] = {
87803,
},
["TDDC 2: Helm Visual"] = {
87808,
},
["TDDC 2: Lucien Boss Whisper 11"] = {
87809,
},
["TDDC 2: Lucien Boss Whisper 12"] = {
87810,
},
["TDDC 2: Eject Passenger 8"] = {
87811,
},
["TDDC 2: Force Summon Cowardly Deathwing"] = {
87814,
},
["Free Wil'hai: Tentacle Horror - Base Effect"] = {
87815,
},
["Lens of the Sun - Completion Effect"] = {
87817,
},
["TDDC 2: Deathwing Falling Effect"] = {
87818,
},
["Ignition Completion Spell"] = {
87819,
},
["Script See invis 10"] = {
87821,
},
["TDDC 3: Summon Attractive Night Elf"] = {
87823,
},
["TDDC 3: Summon Attractive Human"] = {
87824,
},
["TDDC 3: Summon Attractive Orc"] = {
87825,
},
["TDDC 3: Summon Attractive Blood Elf"] = {
87826,
},
["TDDC 3: Ride Vehicle - Seat 5 (BE)"] = {
87830,
},
["Скорость невидимости"] = {
87833,
},
["Звериная прыть"] = {
87840,
94098,
223350,
262421,
},
["TDDC 3: Ride Vehicle - Seat 5 (NE)"] = {
87847,
},
["TDDC 3: Ride Vehicle - Seat 5 (Human)"] = {
87848,
},
["TDDC 3: Ride Vehicle - Seat 5 (Orc)"] = {
87849,
},
["TDDC 3: Fly"] = {
87853,
},
["TDDC 3: Summon Theldurin"] = {
87857,
},
["TDDC 3: Summon Lucien"] = {
87858,
},
["Ледяные кулаки"] = {
87861,
87899,
87900,
87901,
},
["Death State Visual"] = {
87862,
},
["Съешь яйцо"] = {
87863,
},
["See Quest Invis 21"] = {
87868,
89950,
90742,
99355,
107028,
129240,
152492,
152494,
},
["See Quest Invis 22"] = {
87869,
89951,
94525,
97995,
107032,
129241,
},
["Generic Quest Invisibility 21"] = {
87871,
},
["Generic Quest Invisibility 22"] = {
87872,
},
["Бушующий ураган"] = {
87875,
87880,
453405,
},
["TDDC 3: Martek Boss Whisper 04a"] = {
87876,
},
["TDDC 3: Martek Boss Whisper 04b"] = {
87877,
},
["TDDC 3: Martek Boss Whisper 04c"] = {
87878,
},
["TDDC 3: Martek Boss Whisper 04d"] = {
87879,
},
["TDDC 3: Martek Boss Whisper 05"] = {
87881,
},
["TDDC 3: Martek Boss Whisper 06"] = {
87882,
},
["TDDC 3: Martek Boss Whisper 07"] = {
87883,
},
["TDDC 3: Martek Boss Whisper 08"] = {
87885,
},
["TDDC 3: Martek Boss Whisper 09a"] = {
87886,
},
["TDDC 3: Martek Boss Whisper 09b"] = {
87888,
},
["TDDC 3: Martek Boss Whisper 09c"] = {
87889,
},
["TDDC 3: Martek Boss Whisper 09d"] = {
87890,
},
["TDDC 3: Martek Boss Whisper 10"] = {
87892,
},
["TDDC 3: Martek Boss Whisper 11"] = {
87893,
},
["TDDC 3: Martek Boss Whisper 12"] = {
87894,
},
["TDDC 3: Martek Boss Whisper 13"] = {
87895,
},
["Порыв огня"] = {
87898,
382565,
390908,
408478,
408483,
},
["Ярость вулкана"] = {
87903,
87910,
260876,
},
["Буревик"] = {
87905,
87906,
87907,
87908,
87913,
87914,
87919,
88272,
},
["TDDC 3: Martek Boss Whisper Empty"] = {
87911,
},
["TDDC 3: Punch Deathwing"] = {
87912,
},
["Уплотнение кожи"] = {
87917,
},
["Подземные толчки"] = {
87920,
87931,
125176,
265349,
315761,
376257,
376258,
376260,
390554,
},
["Ambassador Kill Credit"] = {
87924,
},
["Cosmetic Rope"] = {
87926,
},
["Tremors"] = {
87932,
},
["Кольцо ветра"] = {
87933,
},
["Gentleman Kill Credit"] = {
87936,
},
["Artist Kill Credit"] = {
87938,
},
["Starlet Kill Credit"] = {
87939,
},
["Cancel Whirly-wind Guardian Aura"] = {
87940,
},
["Lorvarius' Whirly-wind, Summoned Red"] = {
87941,
},
["Inform Controller of Jump"] = {
87942,
},
["Teleport: Temple Completion"] = {
87943,
},
["Temple Finale Phase Timer"] = {
87944,
},
["Light Show"] = {
87949,
},
["Mr. Goldmine's Wild Ride: Mine Cart Visual"] = {
87955,
},
["Ракета до Бесплодных земель"] = {
87956,
142902,
},
["Create Desert Fox"] = {
87960,
},
["Create Desert Fox Cover"] = {
87961,
},
["See Desert Fox Sparkles"] = {
87962,
},
["Create Fox"] = {
87963,
},
["Desert Fox Interact"] = {
87964,
},
["Вскармливание потомства"] = {
87966,
},
["Activation Beam"] = {
87968,
},
["Release Beam"] = {
87970,
87979,
87980,
},
["Fashionism Interact"] = {
87974,
},
["Create Uniform Cover"] = {
87975,
},
["Яйцо ползуна"] = {
87978,
434558,
},
["See Trooper Sparkles"] = {
87981,
},
["Creeper Juice"] = {
87982,
},
["Dead Trooper Transform 01"] = {
87983,
},
["Dead Trooper Transform 02"] = {
87984,
},
["Dead Trooper Transform 03"] = {
87986,
},
["Dead Trooper Transform 04"] = {
87987,
},
["Crate State"] = {
87992,
},
["Залп из ЛППУ"] = {
87996,
},
["Запеченный морской окунь"] = {
88003,
},
["Ливер-дог из василиска"] = {
88004,
},
["Вымоченный в пиве кроколиск"] = {
88005,
},
["Почерневший сюрприз"] = {
88006,
},
["Тайный огонь"] = {
88007,
},
["Плав-тоник Сереблекса"] = {
88008,
88026,
88416,
},
["Жареная горная форель"] = {
88012,
},
["Шоколадное печенье"] = {
88013,
},
["Кроколиск о-гратен"] = {
88014,
},
["Крепкое пиво Темновара"] = {
88015,
},
["Деликатесный хвост шалфокуня"] = {
88016,
},
["Жареная рыбка"] = {
88018,
},
["Дракон на гриле"] = {
88020,
},
["Сытный суп из морепродуктов"] = {
88021,
},
["Настойка нагорья"] = {
88022,
},
["Золотой саван"] = {
88023,
},
["Филе лавочешуйчатой рыбы"] = {
88024,
},
["Минестроне с лавочешуйчатой рыбой"] = {
88025,
},
["Слегка поджаренный скрытень"] = {
88028,
},
["Обед со скрытнем"] = {
88030,
},
["Ильная рыба в грибном соусе"] = {
88031,
},
["Маринованная гуппи"] = {
88033,
},
["Суши с чернобрюхом"] = {
88034,
},
["Засоленный глаз"] = {
88035,
},
["Краб с приправами"] = {
88037,
},
["Украденный \"Лед Сереблекса\""] = {
88038,
},
["Отрубленная голова шалфокуня"] = {
88039,
},
["Аметистовый осадок"] = {
88041,
88049,
},
["Угорь на вертеле"] = {
88042,
},
["Чай со льдом с Южных островов"] = {
88044,
},
["Нежное печеное черепашье мясо"] = {
88046,
},
["Белопенная морская похлебка"] = {
88047,
},
["Статический взрыв"] = {
88048,
247378,
},
["Attack Me Ping"] = {
88051,
},
["Attack Me Aura"] = {
88052,
116459,
},
["Кулинария (прославленный мастер)"] = {
88054,
},
["Усиливающийся ветер"] = {
88057,
88058,
195263,
},
["Мантавр"] = {
88059,
88062,
88069,
88070,
},
["Ураганный удар"] = {
88060,
88061,
115753,
115754,
122838,
122839,
122842,
122850,
122853,
122854,
125579,
125580,
125689,
125690,
125692,
261088,
261092,
261107,
261167,
261186,
274583,
274585,
276899,
276902,
286973,
306289,
307041,
307047,
310205,
323777,
396415,
397109,
444957,
458075,
458076,
471200,
472662,
1259804,
},
["Усиление элементаля"] = {
88065,
372665,
408678,
409188,
425867,
},
["Create Uniform"] = {
88068,
},
["Arcane Fire Beam"] = {
88072,
},
["Хлесткие ветра"] = {
88081,
},
["Summon Possessed Mullan Gryphon"] = {
88083,
},
["Arcane Frost Beam"] = {
88093,
},
["Перенести маленького Древобрюха"] = {
88095,
},
["Miss Me Aura"] = {
88103,
},
["Miss Me Ping"] = {
88104,
},
["Сумеречная молния"] = {
88106,
88209,
88255,
},
["Gobbles Initialize"] = {
88107,
},
["Summon Schnottz 00"] = {
88108,
},
["Summon Ve'vah"] = {
88109,
},
["Firebeard's Attack Flight Aura"] = {
88110,
},
["See Invis Q1"] = {
88112,
},
["Creator Summon Gobbles"] = {
88116,
},
["Summon Gobbles"] = {
88117,
},
["Fire LPAC at Gobbles"] = {
88118,
},
["Gobbles Ping"] = {
88119,
},
["Schnottz Ping"] = {
88121,
},
["Forgotten Hill - Force Cast"] = {
88122,
},
["Static Charge Boss Emote"] = {
88125,
},
["Clean-up Ping"] = {
88128,
96450,
96451,
},
["Крутящиеся клинки"] = {
88133,
88136,
90396,
90397,
90960,
90962,
209378,
273910,
273911,
273916,
273922,
313160,
313631,
327270,
327296,
327336,
343692,
343698,
417430,
417511,
417512,
417513,
417514,
417516,
417517,
417540,
},
["Teleport to Cutscene"] = {
88139,
91616,
},
["Blossom Targetting"] = {
88140,
},
["Clean-up"] = {
88143,
},
["Сумеречная сущность"] = {
88146,
89284,
89288,
},
["Forgotten Hills Summons"] = {
88149,
},
["Spider Bite"] = {
88151,
},
["Summon Lunk"] = {
88152,
88166,
88212,
88291,
88292,
88450,
},
["Яд на животе"] = {
88154,
},
["Firebeard's Attack Objective Check"] = {
88156,
},
["Firebeard's Attack Boss Elibility Ping"] = {
88158,
},
["Fire Blossom Visual"] = {
88164,
},
["Frost Blossom Visual"] = {
88165,
},
["Searing Gorge Guardian Aura"] = {
88167,
},
["Ледяной цветок"] = {
88169,
88177,
},
["Грозовая сфера"] = {
88170,
100714,
100751,
100756,
100758,
100759,
138856,
395260,
426748,
426757,
436742,
436789,
436794,
},
["Faction Override -> Horde"] = {
88172,
},
["Faction Override -> Alliance"] = {
88174,
},
["Асфиксия"] = {
88175,
93422,
93423,
93424,
108194,
221562,
285266,
457934,
457937,
457959,
457975,
},
["Цепенящий удар"] = {
88178,
},
["Teleport from Cutscene"] = {
88179,
89484,
93065,
},
["Каменный грифон"] = {
88180,
},
["Крученое серебряное ожерелье"] = {
88181,
},
["Летаргический яд"] = {
88182,
88184,
273124,
440162,
465813,
},
["Туманный облик"] = {
88186,
320116,
324599,
329413,
},
["Взрыв от статической перегрузки"] = {
88190,
88208,
},
["Жестокие удары"] = {
88192,
124292,
124296,
276710,
302209,
302211,
392777,
453788,
453790,
453792,
},
["Ледяные крылья"] = {
88194,
},
["Captured"] = {
88200,
},
["Колодец исцеления"] = {
88201,
411910,
411911,
},
["Чародейские кулаки"] = {
88204,
},
["Скрытие за растениями"] = {
88205,
},
["Plant Cover Periodic"] = {
88206,
},
["Униформа"] = {
88210,
},
["Static Flux Reversecast"] = {
88216,
},
["Пылающий сумрак"] = {
88218,
88219,
},
["Призыв проекции эрцгерцога Кальциндера"] = {
88220,
},
["Calcinder Fire Visual"] = {
88221,
},
["Static Flux Boss Emote"] = {
88222,
},
["Wild Mine Cart Ride: Mine Cart Visual"] = {
88223,
},
["Make Yourself Useful - Uniform 01"] = {
88225,
},
["Багровое пламя"] = {
88226,
88231,
88232,
88233,
387352,
394275,
},
["Подлатанная военная форма"] = {
88236,
},
["Carrying the Eye of Twilight"] = {
88237,
},
["Ping Slacker"] = {
88240,
},
["Призыв ветра"] = {
88244,
88276,
88772,
255540,
375329,
},
["Boss Landing Ping"] = {
88245,
},
["Boss Landing Rider Ping"] = {
88246,
},
["Пришествие Ветряного Ужаса"] = {
88247,
},
["Ветряной Ужас"] = {
88248,
},
["Force Cast Ping Slacker"] = {
88249,
},
["Прикрепленная к груди бомба"] = {
88250,
88352,
},
["Cho'gall Glares"] = {
88252,
},
["Кража меда"] = {
88254,
},
["Проворство ночного дракона"] = {
88257,
},
["Summon Possessed Firebeard Gryphon"] = {
88258,
},
["Создание сумеречного триоцита"] = {
88259,
},
["Зандаларская кукла вуду"] = {
88262,
},
["Summon Bomb"] = {
88265,
},
["Throw Bomb Targetting"] = {
88268,
},
["Water Bucket Quest Aura"] = {
88269,
},
["Ride Oaf"] = {
88277,
},
["Force Player to Ride Oaf"] = {
88278,
},
["Наветренная сторона"] = {
88282,
},
["Cosmetic - Chains (Base -> Right Hand, Thinner)"] = {
88283,
},
["Cosmetic - Chains (Base -> Left Hand, Thinner)"] = {
88284,
},
["Подветренная сторона Альтаирия"] = {
88286,
413319,
},
["Oaf Grab Targetting"] = {
88289,
},
["Кислотный дождь"] = {
88290,
88301,
91216,
134378,
139845,
139847,
139848,
139850,
378443,
378463,
378597,
474168,
474175,
474180,
474184,
474187,
474188,
1308801,
1308835,
1308839,
1308841,
},
["Cancel Water Bucket Quest Aura"] = {
88293,
},
["Gauntlent Started Event 01"] = {
88294,
},
["Destroy Meara's Roses"] = {
88297,
},
["Destroy Aprika's Doll"] = {
88298,
},
["Destroy Parlan's Hammer"] = {
88299,
},
["Сокрушающий болванчик"] = {
88300,
},
["Gauntlent Started Event 02"] = {
88302,
},
["Summon Warlock Guide"] = {
88303,
},
["Гильдейский сундук"] = {
88304,
88306,
},
["Cranky Little Dwarfs: Suffocating"] = {
88305,
},
["Twister Aura"] = {
88313,
128463,
132669,
},
["Завихрения ветра"] = {
88314,
128462,
132668,
414574,
},
["Arming Visual Yellow"] = {
88315,
},
["Arming Visual Orange"] = {
88316,
},
["Arming Visual Red"] = {
88317,
},
["Mirror Item Level"] = {
88318,
},
["Sticky Bomb Armed State"] = {
88319,
},
["Поживиться добычей"] = {
88320,
117990,
},
["Снова в деле"] = {
88323,
},
["Summon Warrior Guide"] = {
88326,
},
["Summon Rogue Guide"] = {
88328,
},
["Sticky Bomb Periodic Trigger"] = {
88329,
},
["Заколдованный бесовский мешок"] = {
88330,
88354,
},
["Вулканический дракон"] = {
88331,
},
["Усмирение огров Гар'гола"] = {
88334,
},
["Дракон восточного ветра"] = {
88335,
},
["Portal Effect: Tol Barad - Fail - Too Low Level"] = {
88336,
},
["Helix Ride"] = {
88337,
},
["Portal Effect: Tol Barad"] = {
88339,
88341,
},
["Summon Mage Guide"] = {
88340,
},
["Телепортация: Тол Барад"] = {
88342,
88344,
89597,
89598,
218595,
},
["Loot"] = {
88343,
},
["Портал на Тол Барад"] = {
88345,
88346,
121860,
121861,
333312,
},
["Summon Priest Guide"] = {
88347,
},
["Выключен"] = {
88348,
91732,
},
["Ride Face Targetting"] = {
88349,
},
["Helix Ride Face Timer Aura"] = {
88351,
},
["Force Cast Eject Passenger 1"] = {
88353,
},
["Master Ping Ve'vah 01"] = {
88355,
},
["Summon Bodyguard"] = {
88356,
},
["Ping Ve'vah"] = {
88358,
},
["Перенос бревна"] = {
88361,
},
["Master Ping Ve'vah 02"] = {
88364,
},
["Ping Ve'vah 02"] = {
88365,
},
["Барьер Скверны"] = {
88366,
157297,
181966,
184053,
185249,
202955,
202971,
234222,
235424,
235639,
416251,
1250238,
1250240,
},
["Демоническое отталкивание"] = {
88367,
},
["Duel Aura Check"] = {
88368,
192124,
},
["Hold Thrown"] = {
88373,
},
["Attack Thrown"] = {
88374,
},
["Анализатор смертоносности"] = {
88375,
},
["Вызов подрывного отряда"] = {
88409,
},
["See Garona in Bloodgulch"] = {
88413,
},
["See Eye in Bloodgulch"] = {
88414,
},
["See Eye in Black Sunder"] = {
88415,
},
["Create Silversnap Swim Tonic"] = {
88417,
},
["Наполнение огнеупорной колбы"] = {
88418,
},
["Удар бревном"] = {
88421,
220955,
235751,
},
["Природный целитель"] = {
88423,
173406,
311698,
426186,
},
["Пчелы! ПЧЕЛЫ!!!"] = {
88425,
},
["Splash Bees"] = {
88426,
},
["Summon Nespirah Fluid"] = {
88429,
},
["Иммунитет"] = {
88431,
},
["Намагниченный сборщик металлолома"] = {
88434,
},
["Перенос в Пустоту"] = {
88438,
},
["Призыв укрощенного землетряса"] = {
88439,
},
["Scraps"] = {
88440,
88441,
88442,
},
["Scrap Master Summon"] = {
88443,
},
["Перерождение демона"] = {
88448,
88461,
},
["Наживка"] = {
88449,
123799,
355131,
355181,
},
["Lunk's Infectious Dance"] = {
88451,
88586,
},
["Криопушка \"Морозко\""] = {
88452,
},
["Freezing the Pipes: I-Scream Cryocannon Backpack"] = {
88454,
},
["Location Marker (Green)"] = {
88455,
95474,
},
["Создание гильдейского котла - Орда"] = {
88456,
},
["Summon Dancer 1"] = {
88457,
},
["Location Marker (Yellow)"] = {
88458,
},
["Summon Dancer 2"] = {
88459,
},
["Summon Dancer 3"] = {
88460,
},
["Summon Baited Black Drake"] = {
88463,
},
["Астральный поводок"] = {
88465,
},
["Imp Explosion"] = {
88468,
},
["Summon Phaseleashed Imp"] = {
88471,
},
["Раздающий задания"] = {
88476,
},
["Cancel Questgiver"] = {
88477,
88574,
},
["We All Scream for Ice Cream... and then Die!: Hook Dead Employee"] = {
88478,
},
["We All Scream for Ice Cream... and then Die!: Tow Hook"] = {
88479,
},
["Down in the Deeps: Speedbarge Diving Helm - Underwater Secondary"] = {
88480,
},
["Twilight's Hammer Wagon, 4 Wheel Covered"] = {
88483,
},
["Twilight's Hammer Wagon, 4 Wheel"] = {
88485,
},
["Twilight's Hammer Wagon, 2 Wheel"] = {
88486,
},
["Summon Ramkahen Traitor 01"] = {
88487,
},
["Summon Ramkahen Traitor 02"] = {
88488,
},
["Summon High Prophet"] = {
88489,
},
["Удар жнеца"] = {
88490,
91723,
},
["Dragonmaw Straggler Attack Ping"] = {
88494,
},
["Жатва"] = {
88495,
88497,
88501,
154992,
155734,
184476,
184478,
184479,
184558,
184632,
184635,
184652,
202509,
202511,
247492,
259848,
275196,
275197,
277079,
278063,
328994,
332866,
332867,
337392,
337576,
342559,
343187,
345447,
345448,
364319,
377514,
391760,
434412,
1220859,
1223815,
1223830,
1223832,
1223838,
1223839,
1223840,
1223870,
1225823,
1226019,
1226731,
1228053,
1228055,
1228056,
1235261,
1242654,
1244519,
1261679,
1295749,
1301136,
1301137,
1301138,
1301139,
1301140,
1311839,
1311840,
1311841,
},
["Summon Brotherhood Flying Machine"] = {
88498,
},
["Dragonmaw Straggler Mercy Ping"] = {
88499,
},
["Holding Lance Test Aura"] = {
88500,
},
["Summon Cauldron Defender"] = {
88502,
},
["Knockback (hw)"] = {
88504,
},
["Lost City Intro"] = {
88505,
},
["Summon Dragonmaw Weapon"] = {
88506,
},
["Terrifying Rainbow"] = {
88509,
89620,
},
["Summon Lost City Intro Betrayal Camera"] = {
88510,
},
["Forcecast Uldum Intro Betrayal Master"] = {
88513,
},
["Hittin' Ya Proc Effect"] = {
88519,
},
["Hittin' Ya Proc Trigger"] = {
88520,
},
["Хороший урожай"] = {
88521,
},
["Снятие ограничений"] = {
88522,
},
["Summon Ramkahen Traitor 03"] = {
88523,
},
["Жидкое пламя"] = {
88524,
},
["Forcecast Summon Lost City Intro Betrayal Camera"] = {
88525,
},
["Освобождение детеныша гордокрыла"] = {
88527,
},
["Twilight Sermon Screen Effect"] = {
88528,
},
["Free the Pridelings: Summon Highperch Prideling"] = {
88532,
},
["Прыжок Йетиана"] = {
88533,
},
["Мощный удар Йетиана"] = {
88535,
},
["Heavy Hands"] = {
88537,
},
["Summon Skeletal Steed"] = {
88542,
},
["Ride Skeletal Steed"] = {
88543,
},
["From Whence He Came: Banish Effect"] = {
88545,
},
["Священный триоцит"] = {
88547,
},
["Subduer Rope"] = {
88548,
},
["From Whence He Came: Summon Banish Visual"] = {
88549,
},
["Red Dragon Strafe Cosmetic Aura"] = {
88550,
},
["Generic Camera Channel - LAB"] = {
88552,
107340,
107341,
},
["Открытие сундука каравана Сумеречного Молота"] = {
88553,
},
["Free the Pridelings: Loot FX"] = {
88554,
},
["We All Scream for Ice Cream... and then Die!: Loot FX"] = {
88556,
},
["Summon Dumass"] = {
88559,
88564,
},
["Summon Orkus"] = {
88560,
88575,
89983,
90000,
90132,
90205,
},
["Lost City - Transform Channel"] = {
88561,
},
["Summon Johnny Awesome"] = {
88562,
},
["Summon High Executor Darthalia"] = {
88563,
},
["Betrayal Dummy"] = {
88565,
},
["Free the Pridelings: Prideling Diving Helm Visual"] = {
88567,
},
["Trigger to Dumass"] = {
88571,
},
["Summon Johnny"] = {
88576,
89296,
},
["Trigger to Orkus"] = {
88577,
},
["Trigger to Johnny"] = {
88581,
},
["The Twilight Skymaster: Summon Heartrazor 1b"] = {
88591,
},
["The Twilight Skymaster: Summon Heartrazor 2b"] = {
88592,
},
["The Twilight Skymaster: Cower Anim Kit"] = {
88598,
},
["The Twilight Skymaster: Summon Richtofen's Wind Rider"] = {
88601,
},
["The Twilight Skymaster: Richtofen's Hover"] = {
88602,
},
["I am a Firelands Egg"] = {
88604,
},
["Отталкивающий удар"] = {
88605,
},
["Mounting a Guardian"] = {
88606,
},
["Изрыгание"] = {
88607,
88609,
95001,
95002,
272239,
282071,
282104,
306803,
306805,
336230,
336240,
336244,
459015,
459016,
1276185,
1276193,
1276220,
1278054,
1278055,
1278056,
},
["Floating Death"] = {
88613,
},
["Чумной взрыв"] = {
88614,
183246,
183252,
236150,
287732,
327439,
},
["Vehicle Camera Channel - Camera 3"] = {
88621,
},
["Vehicle Camera Channel - Camera 4"] = {
88623,
},
["The Twilight Skymaster: Summon Aerie Gunner Wind Rider"] = {
88624,
},
["Слово Света: Наказание"] = {
88625,
135925,
200196,
200200,
290110,
},
["Мягкая посадка"] = {
88632,
401799,
465117,
465118,
467053,
1266289,
},
["Summon Baron's Cannon Bunny (Ship to Shore)"] = {
88633,
},
["Статуя"] = {
88636,
88637,
88638,
88639,
88640,
88641,
88642,
88643,
88644,
200924,
210319,
211130,
309993,
310594,
},
["Operation: Stir the Cauldron: Plane Boss Whisper"] = {
88645,
},
["Поджог сена"] = {
88646,
},
["Remember the Light - Drop Player from Invis"] = {
88647,
},
["Sit Throne"] = {
88648,
},
["Big Gate Explosion"] = {
88649,
},
["Противовоздушная самонаводящаяся ракета"] = {
88650,
},
["Dragonmaw Gate Invis Switch/Credit"] = {
88652,
},
["Summon Turret SCRIPT"] = {
88659,
88892,
},
["Молитва Замеля"] = {
88663,
},
["Дурацкий танец Роумбо"] = {
88665,
},
["Narkrall's Dragon Beam"] = {
88681,
},
["Phase Feedback"] = {
88692,
},
["Glorious Harvest Dummy"] = {
88694,
},
["Create Creeper Egg"] = {
88695,
},
["Удар Тихондрия"] = {
88697,
},
["Machine Gun Impact"] = {
88698,
93479,
},
["Выпить из красной бутылки"] = {
88699,
},
["Выпить из синей бутылки"] = {
88700,
},
["See Narkrall in Bloodgulch"] = {
88701,
},
["See Zaela in Bloodgulch"] = {
88702,
},
["Master Summon Fighter Planes 00"] = {
88705,
},
["Summon Schnottz Fighter Plane 00"] = {
88706,
},
["Summon Highbank Sniper"] = {
88707,
},
["Summon Highbank Demolitionist"] = {
88708,
},
["Summon Highbank Lieutenant"] = {
88709,
},
["Summon Highbank Medic"] = {
88710,
},
["Summon Highbank Marine"] = {
88711,
},
["Alliance Squad Master Summon"] = {
88712,
},
["Crying Violet Attunement"] = {
88713,
},
["Травокамуфляж"] = {
88715,
88728,
},
["Herbalism Transform Extra Effect"] = {
88717,
},
["Светящийся дракон"] = {
88718,
},
["Slime State"] = {
88729,
},
["Patch Action Record Switch"] = {
88730,
},
["Break Them Out: Summon Twilight Jailer"] = {
88738,
},
["Дракон западного ветра"] = {
88741,
},
["Дракон северного ветра"] = {
88742,
},
["Дракон южного ветра"] = {
88744,
},
["Камнешкурый дракон"] = {
88746,
},
["Дикий гриб"] = {
88747,
88751,
324846,
361724,
392996,
},
["Темный ездовой верблюд"] = {
88748,
},
["Палевый ездовой верблюд"] = {
88749,
},
["Серый ездовой верблюд"] = {
88750,
},
["Туман"] = {
88755,
88768,
88783,
106100,
126429,
126430,
126435,
165644,
179354,
180699,
261776,
284088,
312242,
316246,
336237,
1230358,
1240553,
},
["Cosmetic - Twilight Fire Channel"] = {
88757,
},
["See Torth Attack Bloodgulch"] = {
88758,
},
["Cancel Creeper Ride Aura"] = {
88759,
},
["Бросок паутины"] = {
88760,
},
["Огненное дыхание Торза"] = {
88761,
},
["Голодный пещерный ползун"] = {
88762,
},
["Specimen Collected"] = {
88769,
},
["Winna Slime Room State"] = {
88770,
},
["Сумеречный жертвенный огонь"] = {
88771,
95390,
},
["Winna's Slime Drips"] = {
88774,
},
["Телепортация на Вершину Смерча"] = {
88775,
88776,
},
["Lieutenant: Rifle Ready"] = {
88777,
},
["Lieutenant: Rifle Unready"] = {
88778,
},
["Демоническая цепь"] = {
88780,
182690,
182765,
201237,
201242,
201266,
226150,
226174,
226183,
226198,
226200,
},
["Быстрое лечение"] = {
88788,
88789,
},
["In Chains"] = {
88791,
88795,
94956,
},
["Плененный житель Хилсбрада"] = {
88793,
88799,
88800,
88801,
88802,
88803,
88804,
88805,
88807,
},
["Маскировочное одеяние"] = {
88796,
},
["See Zaela in Gullet"] = {
88798,
},
["Behind You!: Bulwark Disguise 02"] = {
88806,
},
["Grim Batol Completion Credit"] = {
88808,
},
["CSA Area Trigger Dummy Timer Aura"] = {
88811,
92571,
100340,
151266,
},
["Trigger Action"] = {
88815,
88816,
},
["Уровень шума"] = {
88824,
89683,
},
["Sound Bar Increase"] = {
88827,
},
["Summon Vermillion Skyscreamer Vehicle"] = {
88829,
},
["Vermillion Skyscreamer Flight Aura"] = {
88830,
},
["Summon Vapor"] = {
88831,
},
["Cancel Vermillion Skyscreamer Flight Aura"] = {
88832,
},
["Summon Vapor Targeting"] = {
88833,
},
["Sound Bar Decrease"] = {
88834,
},
["Wind Bosses All Dead"] = {
88835,
},
["Хватай за горло!"] = {
88836,
104750,
199179,
199182,
212670,
459550,
},
["The Elder Crone: Invisibility & Anim Kit"] = {
88837,
},
["Go For the Throat Targeting"] = {
88838,
104751,
},
["Прижигающий удар"] = {
88844,
},
["Заряд силы шторма"] = {
88845,
},
["See Quest Invis 23"] = {
88847,
89952,
92835,
95525,
107033,
129242,
},
["Blitzkrieg Initialize"] = {
88851,
},
["Системная ошибка"] = {
88853,
},
["Lightning Slurp"] = {
88856,
},
["The Elder Crone: Controller Disabled"] = {
88857,
},
["Острая клешня"] = {
88859,
},
["Перенаправление энергии"] = {
88861,
298655,
1261944,
1277898,
},
["Зов гадюки"] = {
88862,
88864,
},
["Беспощадная буря"] = {
88866,
89104,
201643,
201652,
201672,
201848,
201852,
201865,
398526,
398527,
398528,
398530,
398531,
398532,
398533,
398534,
398535,
398536,
398592,
398594,
398595,
398806,
398807,
398810,
398811,
398812,
398813,
398814,
399953,
},
["Анестезия"] = {
88867,
},
["Рыбная ловля (прославленный мастер)"] = {
88869,
},
["Summon Siege Tank"] = {
88870,
},
["Summon Siege Tank Turret"] = {
88871,
},
["Распри"] = {
88872,
},
["Cookie's Hat"] = {
88873,
},
["Summon Siege Tank Driver"] = {
88874,
},
["Relentless Storm Channel"] = {
88875,
},
["To the Withering: Invisibility, See Invisibility & Storm Cloud"] = {
88877,
},
["Вызов скорпиона"] = {
88879,
},
["The Elder Crone: Chain - Left"] = {
88880,
},
["The Elder Crone: Chain - Right"] = {
88881,
},
["Сцеживание яда"] = {
88882,
1302969,
1302981,
1302984,
},
["Пакт тьмы"] = {
88883,
88884,
89560,
89561,
91804,
},
["Reverse Cast Ride Seat 1 (DEMON CREATOR)"] = {
88885,
256487,
335273,
335879,
396761,
416113,
},
["Send General Trigger to Tapper"] = {
88889,
},
["Крепкие бинты из угольного шелка"] = {
88893,
},
["Coastal Delicacies Credit"] = {
88894,
},
["Unbound: Bound Fury Fire Beam"] = {
88895,
},
["Devour Murloc"] = {
88898,
},
["Storm Distance Check"] = {
88899,
88903,
},
["Reverse Cast Ride Seat 1 (MASTER)"] = {
88905,
},
["Cosmetic - Stand Variation 0"] = {
88906,
},
["Амулет Хир'ика"] = {
88907,
},
["Амулет из лапки ящерицы"] = {
88908,
},
["Деревянный свисток"] = {
88909,
},
["Пряжка с гербом Старой Наковальни"] = {
88910,
},
["Грубое одеяние Сумеречного Молота"] = {
88911,
},
["Портал в Лагерь Дикого Сердца"] = {
88912,
},
["Summon Portal to Wildheart Point"] = {
88913,
},
["Крюки охотника на драконов"] = {
88914,
},
["Passthrough for Kill Credit"] = {
88918,
},
["Cosmetic - Frosty Circle"] = {
88919,
},
["Cosmetic - Frosty Circle Fire"] = {
88920,
},
["Cosmetic - Frosty Circle Nature"] = {
88921,
},
["Cosmetic - Frosty Circle Sand"] = {
88922,
},
["Cosmetic - Twilight's Hammer Portal (Vertical)"] = {
88923,
},
["Cosmetic - Twilight's Hammer Portal (Horizontal)"] = {
88924,
},
["Unbound: Bound Vortex Air Beam"] = {
88925,
},
["Нейтрализатор стихий"] = {
88928,
},
["Черный трилобит"] = {
88929,
},
["Законсервированный прекрасный папоротник"] = {
88930,
},
["Crude Twilight Disguise 2"] = {
88931,
},
["Riding Chain"] = {
88947,
},
["Meteor Slash Visual"] = {
88949,
217951,
},
["Meteor Slash Visual Effect"] = {
88950,
217950,
},
["The Doomstone: Animus Enlarge"] = {
88953,
},
["Всепожирающая тьма"] = {
88954,
109196,
109198,
308061,
364448,
364449,
1280076,
},
["See Quest Invis 10 (Gnomer)"] = {
88957,
},
["See Quest Invis 11 (Gnomer)"] = {
88958,
},
["Neferset Obelisk"] = {
88960,
88966,
},
["Illidan - Transform"] = {
88967,
},
["Огненная буря Скверны"] = {
88972,
88973,
88977,
88987,
88996,
103888,
103889,
103894,
103895,
103896,
150643,
150644,
150645,
176573,
176574,
186752,
186754,
186755,
186757,
188210,
188211,
197817,
197818,
208731,
208732,
208998,
208999,
209008,
209179,
224548,
224726,
224821,
414628,
414629,
},
["The Doomstone: Doomstone Visual"] = {
88978,
},
["Carrying Light of Souls Aura"] = {
88980,
},
["Мир духов"] = {
88981,
96689,
98861,
144145,
155161,
188023,
235621,
239003,
1266238,
},
["Light of Souls Target Spell"] = {
88982,
},
["Очищающий Свет"] = {
88983,
103565,
103578,
183962,
},
["Призыв Бууну"] = {
88984,
},
["Summon Loading Room Guide"] = {
88988,
},
["Set Quest Invis 11"] = {
88989,
},
["Темный феникс"] = {
88990,
},
["Cosmetic - Blacksmith Smoke (World - scale x0.10)"] = {
88997,
},
["Item Level: 359"] = {
88998,
},
["Pharaoh's Mark"] = {
89005,
},
["Summon Obsidian Whelp"] = {
89006,
},
["Материнское пламя"] = {
89008,
},
["Шкатулка высокорожденных"] = {
89009,
},
["Инкрустированный гребень из бивневой кости"] = {
89012,
},
["Откровенная шелковая ночная сорочка"] = {
89014,
},
["Summon Ramkahen Soldier"] = {
89016,
89017,
},
["Summon King Phaoris"] = {
89018,
},
["AI Clear Target"] = {
89020,
161356,
202588,
202599,
208743,
208744,
228191,
294330,
},
["Mod Speed 5%"] = {
89025,
},
["Mod Speed 8%"] = {
89026,
},
["Mod Speed 10%"] = {
89027,
},
["Mod Speed 13%"] = {
89028,
},
["Mod Speed 15%"] = {
89029,
},
["Mod Speed 18%"] = {
89030,
},
["Mod Speed 20%"] = {
89031,
},
["Obsidian Whelp Spawn"] = {
89033,
},
["AE Mirror Item Level"] = {
89034,
},
["Tol Barad - The Hole Teleport"] = {
89035,
},
["Forcecast Despawn Same Creator"] = {
89036,
},
["Tol Barad - D-Block Teleport"] = {
89037,
},
["Tol Barad - Cursed Depths Teleport"] = {
89038,
},
["Птенец темного феникса"] = {
89039,
},
["Слеза Алекстразы"] = {
89040,
},
["Growing Flower, Redish 1"] = {
89041,
},
["Growing Flower, Redish 2"] = {
89042,
},
["Growing Flower, Green 1"] = {
89043,
},
["Growing Flower, Green 2"] = {
89044,
},
["Growing Flower, Blurple 1"] = {
89045,
},
["Growing Flower, Blurple 2"] = {
89046,
},
["Flower Scaling"] = {
89047,
},
["Благословение пылающей дикости"] = {
89049,
89050,
},
["Создание гильдейского котла - Альянс"] = {
89051,
},
["Прожектор Тол Барада"] = {
89054,
},
["Summon Lost City Intro MANTAUR Camera"] = {
89074,
},
["Summon Mantaur 01"] = {
89075,
},
["Summon Mantaur 02"] = {
89076,
},
["Толбарадское лечебное зелье"] = {
89078,
},
["Forcecast Uldum Intro MANTAUR Master"] = {
89080,
},
["Lost City Intro MANTAUR Master"] = {
89081,
},
["MANTAUR Custom Ride"] = {
89082,
},
["Толбарадское зелье маны"] = {
89083,
},
["Вулкан"] = {
89088,
99207,
99571,
176144,
192520,
192622,
248598,
248601,
251935,
252140,
265580,
277003,
277004,
},
["Лопата"] = {
89089,
244389,
266066,
316688,
316712,
},
["Вулканическое разрушение"] = {
89091,
},
["Fade to Black - LAB"] = {
89092,
89120,
89404,
91966,
228590,
},
["Despawn Same Creator with Fade to Black"] = {
89093,
89414,
},
["Summon Mantaur Camera Target 01"] = {
89094,
},
["Do the Right Thing"] = {
89095,
89197,
},
["Seedling Anim Replacement"] = {
89098,
},
["Vehicle Exit Safe Fall"] = {
89099,
122154,
132011,
},
["Assassination Event Initialize"] = {
89100,
},
["Summon Adarrah - Mantaur Event"] = {
89101,
},
["Summon Mantaur Smoke"] = {
89106,
},
["Summon Explosion Bunny 01"] = {
89108,
94156,
},
["Summon Explosion Bunny 02"] = {
89109,
94172,
},
["Summon Explosion Bunny 03"] = {
89110,
94173,
},
["Summon Explosion Bunny 04"] = {
89111,
94175,
},
["Relentless Storm Guard"] = {
89112,
},
["Summon Explosion Bunny 05"] = {
89113,
94176,
},
["Summon Explosion Bunny 06"] = {
89114,
94177,
},
["Убийственный взрыв"] = {
89115,
},
["Teleport to Ramkahen"] = {
89116,
},
["Forcecast Fade to Black Passenger 1"] = {
89117,
89405,
},
["Item Level Cheat"] = {
89118,
},
["Assassination Kill Credit and Knockback"] = {
89119,
},
["On-line"] = {
89121,
89198,
},
["Micro Mechachicken: Grow"] = {
89125,
},
["Археология (подмастерье)"] = {
89129,
},
["Return to Base"] = {
89134,
},
["Lightning Beam Bunny: Lightning Beam"] = {
89138,
},
["Lightning Impact Bunny: Lightning Impact"] = {
89139,
},
["Время восстановления перерождения демона"] = {
89140,
},
["Player Eject Self"] = {
89141,
},
["Вынос мозга"] = {
89142,
469119,
},
["Generic Camera Channel"] = {
89143,
},
["Summon Sludge Fields Camera"] = {
89144,
},
["7-й сейф гильдейского банка"] = {
89145,
},
["8-й сейф гильдейского банка"] = {
89146,
},
["Teleport to Sludge Fields Lab"] = {
89148,
},
["Sludge Field Camera"] = {
89149,
},
["Повязка Греховодника"] = {
89151,
89152,
},
["No One Here Gets Out Alive Credit"] = {
89154,
},
["Эгида энергии"] = {
89159,
},
["Nomarch Conversation Credit"] = {
89162,
},
["Sun Priest Conversation Credit"] = {
89163,
},
["The Slave Pits: Summon Footbomb Uniform"] = {
89164,
},
["Asaq Conversation Credit"] = {
89165,
},
["Summon Vermillion Skyscreamer 1"] = {
89166,
},
["Summon Vermillion Skyscreamer 2"] = {
89167,
},
["Summon Vermillion Skyscreamer 3"] = {
89168,
},
["Summon Vermillion Skyscreamer 4"] = {
89169,
},
["Summon Vermillion Skyscreamer 5"] = {
89170,
},
["Summon Vermillion Skyscreamer 6"] = {
89171,
},
["Summon Vermillion Skyscreamer 7"] = {
89172,
},
["Summon Vermillion Skyscreamer 8"] = {
89173,
},
["Футбомбная униформа"] = {
89174,
},
["Red Flight Master Summon"] = {
89175,
},
["Cosmetic - Channel Cast Omni (Anim Kit)"] = {
89176,
122011,
},
["Missed Me Initialize"] = {
89177,
},
["Summon Commander Schnottz"] = {
89178,
},
["Update Zone Auras DEMON CREATOR"] = {
89180,
},
["Мощное землетрясение"] = {
89181,
},
["Гигантская волна"] = {
89182,
},
["Кража"] = {
89185,
262501,
262504,
347785,
347787,
1217117,
},
["Smoking Schnottz"] = {
89186,
},
["Eat Face"] = {
89189,
89190,
89271,
89272,
},
["Up in Flames"] = {
89191,
},
["Summon Nespirah Seahorse"] = {
89192,
},
["Voice of Nespirah State"] = {
89194,
},
["Summon Tamed Sea Horse"] = {
89195,
91114,
91172,
91200,
},
["Anim Kit Dead"] = {
89196,
},
["Dirt Explosion"] = {
89199,
},
["Electric Charge"] = {
89202,
},
["Isorath Blackout"] = {
89203,
},
["Falling Into Iso'rath"] = {
89204,
},
["Isorath Nightmare Phase"] = {
89206,
},
["Isorath Nightmare Phase Timer"] = {
89207,
},
["Up in Ooze"] = {
89209,
},
["Стремительные ветра"] = {
89210,
},
["Isorath Awakened Phase"] = {
89213,
},
["Runestones of Binding: Compelled Elemental Transform 2"] = {
89214,
},
["Summon Writer"] = {
89218,
},
["Summon Artist"] = {
89219,
},
["Summon Socialite"] = {
89220,
},
["Summon Businessman"] = {
89221,
},
["Summon Gentleman"] = {
89222,
},
["Summon Starlet"] = {
89223,
},
["Polymorph Poof"] = {
89224,
},
["The Great Escape Initialize"] = {
89225,
},
["Очистка организма"] = {
89226,
},
["All that Rises: Hallazeal's Anim Kit"] = {
89227,
},
["Кровь Изо'рата"] = {
89228,
},
["Призыв пламерожденного разрушителя"] = {
89242,
89245,
},
["Ripsnarl's Fog Aura"] = {
89247,
},
["Кислота Изо'рата"] = {
89248,
},
["Котел Пирожка"] = {
89250,
},
["Cookie's Cauldron Spawn Visual"] = {
89251,
},
["Жар от котла"] = {
89252,
89262,
},
["Маскировка под орка Черной горы"] = {
89253,
89254,
},
["Маскировка под огра из клана Огненного Чрева"] = {
89255,
89256,
},
["Маскировка под гоблина-наемника"] = {
89257,
89258,
},
["Маскировка под тролля из племени Тлеющего Терновника"] = {
89259,
89260,
},
["Маскировочный костюм пособника орков Черной горы"] = {
89261,
},
["Бросок едой"] = {
89263,
89739,
90555,
90556,
90557,
90559,
90560,
90602,
90603,
90604,
90605,
90606,
90680,
121725,
121726,
121727,
121728,
121729,
263595,
330968,
348575,
386061,
},
["Throw Food"] = {
89264,
89266,
89269,
89736,
89737,
89738,
90566,
90567,
90568,
90569,
90570,
90571,
90572,
90573,
90574,
90575,
90576,
90577,
90578,
90579,
90580,
90587,
90588,
90589,
90590,
90591,
90592,
90593,
90594,
90595,
90596,
90597,
90598,
90599,
90600,
90601,
90682,
90683,
90684,
},
["Throw Food Targeting - Corn"] = {
89268,
},
["Mod Aura Vision - Quest Zone-Specific 01"] = {
89270,
91982,
91983,
94011,
157882,
163468,
172457,
245482,
290971,
},
["Winna's Slime State"] = {
89273,
},
["Вербовка работника"] = {
89278,
},
["Преследовать дичь"] = {
89281,
},
["Vomit Slime"] = {
89282,
},
["Summon Purged Slime"] = {
89287,
},
["Sludge Field Summon Controller"] = {
89292,
},
["Lydon/Johnny Broadcast"] = {
89293,
},
["Summon Lydon"] = {
89295,
},
["Показать ушное колечко"] = {
89297,
},
["Салхет"] = {
89298,
},
["Сумеречный плевок"] = {
89299,
},
["Hyena Ping Salhet"] = {
89300,
},
["Hyena Kill Credit"] = {
89301,
},
["Generic Quest Invisibility 27"] = {
89302,
},
["Generic Quest Invisibility 28"] = {
89303,
},
["Generic Quest Invisibility 29"] = {
89304,
},
["Quest Invisibility Detection 27"] = {
89305,
100616,
},
["Quest Invisibility Detection 28"] = {
89306,
100615,
},
["Quest Invisibility Detection 29"] = {
89307,
89981,
},
["See Invis Auras"] = {
89308,
},
["Cancel See Invis 27"] = {
89309,
},
["Cancel See Invis 28"] = {
89310,
},
["Cancel See Invis 29"] = {
89311,
},
["Salhet Periodic Aura"] = {
89312,
},
["Strip See Invis Auras"] = {
89313,
},
["Camera to Beam Beam"] = {
89316,
},
["Uldum - Siphon Stars"] = {
89317,
},
["Quest Invisibility 22"] = {
89319,
},
["Invisibility Detection Quest 22 TEMP"] = {
89320,
},
["Summon Neferset Jailer"] = {
89325,
},
["Adarrah's Breakout"] = {
89326,
},
["Summon Adarrah - Breakout"] = {
89327,
},
["Adarrah's Breakout Cage Master"] = {
89328,
},
["Uldum Activate Adarrah Cage"] = {
89329,
},
["Uldum - Forcecast - Activate Adarrah Cage"] = {
89330,
},
["Хватка лозы"] = {
89332,
89333,
89334,
200826,
282507,
1221105,
1221154,
1221156,
1287797,
1287798,
1300328,
1306206,
1306214,
1311007,
1311017,
1311031,
1311035,
1311075,
1311080,
},
["Felwood 4.x - RVM Test Camera"] = {
89336,
},
["Tyrande Event Camera"] = {
89337,
},
["Summon Seedling Protector"] = {
89338,
},
["Кто это?"] = {
89339,
},
["Луч демонической энергии"] = {
89348,
},
["Совершенствование"] = {
89352,
205786,
223052,
},
["Боеготовность"] = {
89353,
210418,
372612,
395793,
397476,
403063,
405552,
405707,
406511,
406720,
407700,
409251,
409984,
410006,
410677,
414169,
420989,
423326,
423328,
423386,
427238,
427241,
427242,
429853,
429854,
430872,
431589,
437151,
464099,
464110,
1216470,
1216472,
1216873,
1217335,
1217792,
1224727,
1234834,
1241649,
1241654,
1241655,
},
["Усилитель тайной магии"] = {
89354,
},
["Идеальная регулировка"] = {
89355,
},
["Summon Sapling Protector"] = {
89356,
89558,
},
["Summon Fluorishing Protector"] = {
89357,
},
["Strip See Harrison"] = {
89359,
},
["Тренировка"] = {
89361,
136941,
140667,
140700,
140702,
258859,
372353,
408413,
411113,
1214210,
1224699,
1224707,
},
["Irontree Woods Guardian Aura"] = {
89362,
},
["Only Swimming/Surface Swimming/Ground Mounts"] = {
89363,
},
["Johnny & Twinkles"] = {
89364,
89365,
},
["Свиток интеллекта IX"] = {
89368,
},
["Свиток силы IX"] = {
89369,
},
["Свиток ловкости IX"] = {
89370,
},
["Свиток универсальности IX"] = {
89371,
},
["Свиток выносливости IX"] = {
89372,
},
["Свиток защиты IX"] = {
89373,
},
["Восстановление материала для свитка"] = {
89375,
},
["Summon Adarrah CAGE - Breakout"] = {
89382,
},
["Trigger Chiseled Golem"] = {
89383,
},
["Summon Wasp Glob Bunny"] = {
89387,
},
["Release Wisp"] = {
89399,
},
["Lost City Intro Betrayal"] = {
89400,
},
["Вылить воду из Лунного колодца"] = {
89406,
},
["Teleport to Twilight Highlands"] = {
89412,
},
["Create War Reaver Parts AB"] = {
89413,
},
["Create War Reaver Parts AC"] = {
89416,
},
["Create War Reaver Parts AD"] = {
89417,
},
["Create War Reaver Parts BC"] = {
89418,
},
["Exit Tailgun"] = {
89419,
},
["Смятие"] = {
89421,
89435,
249126,
249128,
},
["Send General Trigger 5 => Lydon"] = {
89422,
89423,
},
["Unmasked"] = {
89425,
},
["Send General Trigger 1 => Lydon/Johnny"] = {
89426,
89427,
},
["Relentless Storm Initial Vehicle Visual"] = {
89428,
},
["Колотушка!"] = {
89431,
89442,
89445,
},
["Pygmy Knockback"] = {
89432,
89433,
89434,
},
["SI:7 Drop: Target Visual"] = {
89436,
},
["Kor'kron Drop: Target Visual"] = {
89437,
},
["Iso'rath Death Prevention Aura"] = {
89444,
},
["Бритвенно-острое жало скорпида"] = {
89447,
},
["Мощнейший удар"] = {
89450,
111662,
111666,
157005,
173582,
173918,
175011,
292903,
320734,
347091,
433708,
},
["Iso'rath Fake Death Aura"] = {
89458,
},
["Summon Boot Spiders - 50% Hit"] = {
89465,
},
["Summon Boot Spiders"] = {
89466,
},
["Iso'rath Fake Death Aura 2"] = {
89470,
},
["Maelstrom Nightmare Teleport"] = {
89471,
},
["Растбергская чайка"] = {
89472,
90268,
90270,
},
["Thrall Post Death Ping"] = {
89473,
},
["Cosmetic - Freeze at Stand 0.0 sec Anim Kit"] = {
89476,
1284961,
},
["Рог призывателей"] = {
89477,
},
["Боевой штандарт гильдии"] = {
89479,
89481,
90216,
90626,
90628,
90631,
90632,
90633,
90708,
},
["Summon Guild Battle Standard"] = {
89482,
},
["See Eye in Thundermar"] = {
89486,
},
["Iso'rath Fake Death Aura 3"] = {
89487,
},
["Разрушительный удар земли"] = {
89497,
},
["Разрушительный удар молнии"] = {
89507,
},
["Преображение Заравана"] = {
89515,
},
["Рывок Салхета"] = {
89516,
},
["Devoured By Flame"] = {
89519,
},
["Малый гоблинский хотрод"] = {
89520,
},
["Relentless Storm Initial Vehicle Ride"] = {
89527,
89661,
90654,
90655,
90656,
90657,
},
["Relentless Storm Initial Vehicle Ride Trigger"] = {
89528,
},
["Морской циклон"] = {
89529,
89530,
},
["Summon Salhet's Lions"] = {
89532,
},
["Summon Salhet Lion Camera"] = {
89533,
},
["Salhet Lion Master"] = {
89534,
},
["Forcecast Salhet Lion Master"] = {
89535,
},
["Призыва Бахрума"] = {
89537,
},
["Ella Ping 000, Master"] = {
89540,
},
["Ella Ping 000"] = {
89541,
},
["Rich Soil"] = {
89545,
},
["Vine Drink"] = {
89546,
},
["Rune of Healing"] = {
89549,
},
["Проклятие заклинателя рун"] = {
89551,
},
["Seedling Grows to Sapling"] = {
89552,
},
["Рунический колун"] = {
89554,
},
["Переносной дракобой"] = {
89557,
},
["Дисциплинирующая дубинка Черной горы"] = {
89562,
},
["Грозовые облака"] = {
89564,
89565,
89567,
89569,
89575,
89577,
89583,
89584,
89587,
89588,
89592,
89628,
89639,
95783,
},
["Разодрать лицо"] = {
89566,
},
["Дисциплинированный воин"] = {
89568,
},
["Подготовленный выстрел"] = {
89571,
89574,
262522,
262593,
269099,
269100,
269429,
289820,
289843,
289844,
302040,
},
["Battle Camera Custom Ride"] = {
89573,
},
["Summon Hyenas Left"] = {
89578,
},
["Forcecast Summon Hyenas Left"] = {
89579,
},
["Summon Salhet's Lion Controller"] = {
89585,
},
["Омовение Светом"] = {
89590,
122858,
},
["Unmask Effect"] = {
89594,
},
["Перевязка ран на Тол Бараде"] = {
89595,
},
["Разоблачение"] = {
89596,
},
["Дикий рык"] = {
89599,
89600,
},
["Create Tents"] = {
89602,
},
["Maelstrom Nightmare Credit"] = {
89606,
},
["Summon Thrall"] = {
89607,
99891,
134061,
},
["Bloodsnarl Scavenger Credit"] = {
89608,
},
["Forcecast Bloodsnarl Scavenger Credit"] = {
89609,
},
["Summon Aggra"] = {
89610,
99887,
},
["Summon Muln"] = {
89611,
},
["Summon Nobundo"] = {
89612,
},
["Summon Deathwing"] = {
89613,
97724,
},
["Maelstrom Nightmare Master Summon"] = {
89614,
},
["Maelstrom Nightmare Despawn"] = {
89615,
},
["Summon Hyenas Right"] = {
89616,
},
["The Rattle of Bones: Rattle of Bones Visual Aura"] = {
89617,
},
["Forcecast Summon Hyenas Right"] = {
89618,
},
["Призыв радуги"] = {
89622,
132610,
132615,
258635,
},
["Summon Hyenas Left - SINGLE"] = {
89623,
},
["Forcecast Summon Hyenas Left - SINGLE"] = {
89624,
},
["Summon Hyenas Right - SINGLE"] = {
89625,
},
["Forcecast Summon Hyenas Right - SINGLE"] = {
89626,
},
["Зов Воды"] = {
89629,
},
["Большой папочка"] = {
89637,
95707,
},
["Periodic Flame Aura"] = {
89643,
},
["Огненный шаг"] = {
89645,
},
["Muln Teleport"] = {
89647,
},
["Aggra Teleport"] = {
89649,
},
["Nobundo Teleport"] = {
89650,
},
["Deathwing Teleport"] = {
89651,
},
["Огрский стимул"] = {
89652,
92747,
},
["Maelstrom Death Prevention Aura"] = {
89655,
},
["Maelstrom Fake Death Aura"] = {
89656,
},
["Maelstrom Fake Death Aura 2"] = {
89657,
},
["Maelstrom Fake Death Aura 3"] = {
89658,
},
["Iso'rath Awakening Teleport"] = {
89659,
},
["Yevaa Post Death Ping"] = {
89660,
},
["Опаляющая свеча"] = {
89663,
},
["Fel Portal"] = {
89664,
},
["Forcecast Summon Salhet Lion Camera"] = {
89665,
},
["Молодой броненосец"] = {
89670,
96452,
96453,
},
["Burning Steppes Guardian Aura (A)"] = {
89672,
},
["Generic Quest Invisibility Detection 1 to Demon Creator"] = {
89673,
},
["Summon Personal Guardian (Keeshan 01)"] = {
89674,
},
["Summon Blood of Iso'rath"] = {
89675,
89676,
89677,
89678,
},
["Summon Blood of Iso'rath Aura 1"] = {
89679,
},
["Summon Blood of Iso'rath Aura 2"] = {
89680,
},
["Summon Blood of Iso'rath Aura 3"] = {
89681,
},
["Summon Blood of Iso'rath Aura 4"] = {
89682,
},
["Summon Blood of Iso'rath Timer Aura 2"] = {
89686,
},
["Summon Blood of Iso'rath Timer Aura 3"] = {
89687,
},
["Summon Blood of Iso'rath Timer Aura 4"] = {
89688,
},
["Uldum Elite Mercenary Kit"] = {
89695,
},
["Фибула с орнаментом из оленьих рогов"] = {
89696,
},
["Бросок ядра"] = {
89697,
89757,
91788,
95491,
95495,
135337,
135349,
135400,
135602,
160095,
261821,
338734,
},
["Ветряной туннель"] = {
89698,
173915,
267878,
267885,
267945,
275919,
281715,
286394,
373023,
373074,
373124,
373173,
},
["Нефритовая змейка с глазами-рубинами"] = {
89701,
},
["Anti-Magic Zone (Cosmetic, Green, Giant)"] = {
89703,
},
["Lit Candle"] = {
89706,
},
["Worgen Ambush"] = {
89707,
89708,
},
["Salhet's Miss Aura"] = {
89709,
},
["Золотая серьга с перьями"] = {
89711,
},
["Прыжок с ударом когтей"] = {
89712,
},
["IT'S THE ONLY WAY"] = {
89713,
},
["Hose Pulse"] = {
89715,
},
["Firehose"] = {
89716,
},
["Инкрустированный кубок Литого Кулака"] = {
89717,
},
["Археология (умелец)"] = {
89723,
},
["Археология (искусник)"] = {
89724,
},
["Археология (мастер)"] = {
89725,
},
["Археология (великий мастер)"] = {
89726,
},
["Археология (прославленный мастер)"] = {
89727,
},
["Delicious Aura"] = {
89730,
},
["Тошнота"] = {
89732,
148247,
247441,
271174,
1216076,
1223590,
1223594,
},
["Аура гнили"] = {
89734,
89735,
},
["Throw Food Targeting - Rotten Corn"] = {
89740,
},
["Волшебство"] = {
89744,
},
["Мистицизм"] = {
89745,
},
["Буря Скверны"] = {
89751,
89753,
131447,
181862,
181863,
183701,
183703,
183704,
183879,
184006,
184279,
184280,
187086,
200949,
206363,
206558,
206564,
211917,
211919,
211921,
211933,
216038,
216039,
216720,
217810,
221078,
221079,
221080,
221081,
231915,
231917,
242873,
242985,
385111,
442949,
1262250,
1262252,
1264106,
1264110,
},
["Сбор образцов"] = {
89752,
},
["Iso'roth Maw Credit"] = {
89754,
},
["Teleport to Ruins of Constellas"] = {
89755,
},
["Исчерпание"] = {
89756,
180177,
383412,
},
["Forcecast Iso'rath Fall Aura"] = {
89761,
},
["Summon Battle Camera Melee Move Bunny"] = {
89763,
},
["Player Vehicle"] = {
89770,
},
["Свежеватель воргов"] = {
89776,
},
["Сжечь книгу Сумеречного Молота"] = {
89777,
},
["Summon Small Fire"] = {
89779,
},
["Summon Flourishing Protector"] = {
89780,
},
["Release Wisps"] = {
89782,
},
["Slime Anger"] = {
89783,
89784,
89785,
},
["Победа на Тол Бараде"] = {
89789,
89791,
94763,
99337,
99338,
},
["I'm an Oil Balloon"] = {
89790,
},
["Поражение на Тол Бараде"] = {
89793,
},
["Успешная защита Тол Барада"] = {
89794,
},
["Повреждение башни Тол Барада"] = {
89795,
},
["Уничтожение башни Тол Барада"] = {
89796,
},
["Награда Главного Путешественника"] = {
89798,
},
["Summon Battle Camera Ranged Move Bunny"] = {
89799,
},
["Thrall Quest Ready Ping"] = {
89800,
},
["Thrall Quest Ready Aura"] = {
89801,
},
["Summon Battle Camera Ranged Target Bunny"] = {
89802,
},
["Огненные стрелы"] = {
89803,
92715,
92721,
146763,
146764,
146765,
147438,
147552,
164234,
164628,
164632,
164635,
166186,
166805,
166903,
172810,
186006,
186008,
186012,
},
["Осколок метеорита"] = {
89804,
172073,
172110,
245729,
265353,
},
["Взрывные стрелы"] = {
89805,
89816,
},
["Ping Ramkahen Archers - Shoot"] = {
89806,
},
["I'm an Oil Gusher!"] = {
89807,
},
["Опаляющая магия"] = {
89808,
119905,
132411,
137178,
212620,
212623,
375684,
1276623,
},
["Сигнальная свеча"] = {
89809,
},
["Cancel Thrall Quest Ready Aura"] = {
89810,
},
["Украдка"] = {
89812,
},
["Romo's Death Grip Effect"] = {
89819,
},
["Romo's Death Grip Jump Charge"] = {
89820,
},
["Жезл Гелькулара"] = {
89821,
},
["Притягивание нефтяного шара"] = {
89822,
},
["Summon Earthen Ring Gryphon Exit"] = {
89823,
},
["Гнев Гелькулара"] = {
89824,
},
["Create Irontree Oilcan"] = {
89825,
},
["Romo's Vaporizing Explosion"] = {
89826,
},
["Forcecast Iso'rath Exit"] = {
89827,
},
["Смазать крошшер"] = {
89828,
},
["Хорошая смазка"] = {
89829,
},
["Пощечина паникующему рабочему"] = {
89830,
},
["Flame Geyser"] = {
89833,
},
["Cosmetic - Flame Patch 1.0 (WhileDead)"] = {
89834,
},
["Summon High Council Event Camera"] = {
91628,
},
["Рекомендательный значок защитников Тол Барада"] = {
89835,
},
["Заслуги перед батальоном Адского Крика"] = {
89836,
},
["Power Drain"] = {
89840,
},
["Power Gain"] = {
89841,
89898,
},
["Поднос с напитками"] = {
89842,
90909,
278657,
279180,
},
["Teleport To Center (North)"] = {
89843,
},
["Teleport To Center (West)"] = {
89844,
},
["Summon Personal Guardian (Keeshan 02)"] = {
89868,
},
["Summon Personal Guardian (Keeshan 03)"] = {
89869,
},
["Summon Personal Guardian (Troteman)"] = {
89871,
},
["Зловещий идол племени Тлеющего Терновника"] = {
89890,
},
["Окрашенное киноварью украшение"] = {
89891,
},
["Монета Эльдре'Таласа"] = {
89893,
},
["Обломок глефы"] = {
89894,
},
["Спиральная раковина аммонита"] = {
89895,
},
["Кольцо с зеленым драконом"] = {
89896,
},
["Power Gain Periodic"] = {
89897,
},
["Правосудие справедливых"] = {
89899,
},
["Grolvitar Hides"] = {
89903,
},
["Удар гадюки"] = {
89904,
},
["Правосудие отважных"] = {
89906,
198798,
},
["Elemental Gate State"] = {
89907,
},
["Гоблинский коктейль"] = {
89908,
},
["Item - Priest T11 Healer 2P Bonus"] = {
89910,
},
["Item - Priest T11 Healer 4P Bonus"] = {
89911,
},
["Раскрытие чакр"] = {
89912,
},
["Прощение покаявшегося"] = {
89913,
},
["Дыхание Кенария"] = {
89914,
},
["Item - Priest T11 Shadow 2P Bonus"] = {
89915,
},
["AODR: Summon Xi'lun"] = {
89916,
},
["Nature Zone State"] = {
89917,
98676,
},
["Бубух"] = {
89918,
},
["AODR: Summon Neeralak"] = {
89919,
},
["AODR: Summon Thorg'izog"] = {
89921,
},
["Item - Priest T11 Shadow 4P Bonus"] = {
89922,
},
["Item - Hunter T11 2P Bonus"] = {
89923,
},
["Мунч"] = {
89924,
},
["Item - Hunter T11 4P Bonus"] = {
89925,
},
["Шумный скальчонок"] = {
89929,
},
["Вертящийся ветерок"] = {
89930,
},
["Вихреватый волноход"] = {
89931,
},
["Линия разлома"] = {
89932,
89933,
89936,
90078,
96619,
96620,
96621,
141418,
141419,
141420,
},
["Item - Warlock T11 2P Bonus"] = {
89934,
},
["Item - Warlock T11 4P Bonus"] = {
89935,
},
["Защита разрушителя миров"] = {
89942,
90055,
101309,
},
["Summon Colin to Summit"] = {
89943,
},
["AODR: Summon Camera/Phase"] = {
89947,
},
["Generic Quest Invisibility 23"] = {
89954,
},
["Whisperwind Lasher Trigger Spell"] = {
89960,
},
["Force Update Auras"] = {
89963,
},
["Очистка символа"] = {
89964,
90647,
111621,
},
["Two Tents Completion"] = {
89965,
},
["Smoking Neeralak"] = {
89966,
},
["Arms Behind Back"] = {
89967,
},
["Invisibility Detection Quest 6"] = {
89969,
},
["Orkus Camera"] = {
89970,
},
["Summon Orkus Camera"] = {
89971,
},
["Summon Sullah"] = {
89973,
},
["Призыв Пламегона"] = {
89975,
},
["Forcecast Summon Baleflame"] = {
89976,
},
["AODR: Summon Hellmondath"] = {
89977,
},
["GRANT TRACKING QUEST CREDIT"] = {
89979,
},
["See Two Tents"] = {
89980,
},
["Summon Vanndar"] = {
89984,
90001,
90210,
},
["Summon Kasha"] = {
89985,
90002,
90123,
90278,
},
["Summon Balinda"] = {
89986,
90003,
90211,
},
["Cancel Cinematic"] = {
89987,
90061,
90128,
90711,
91358,
91383,
91607,
91657,
94625,
94681,
},
["Освобождение сущности"] = {
90028,
},
["Ogre - Owie Tummy Cosmetic"] = {
90043,
},
["Неукротимость"] = {
90044,
90045,
108007,
108008,
109785,
109786,
126533,
202095,
316643,
331743,
331745,
431863,
},
["Штормовое завихрение"] = {
90046,
371423,
371459,
},
["Мощь отступника"] = {
90047,
91009,
},
["Торпедный залп"] = {
90048,
90084,
},
["Dragon Fall"] = {
90049,
},
["Fire Torpedo Trigger"] = {
90050,
},
["This is Southshore!"] = {
90057,
},
["The Nothing"] = {
90065,
},
["Quest Invisibility 29"] = {
90066,
},
["AODR: Summon Obsidian-Cloaked Dragon"] = {
90069,
},
["Move Alliance Occupants Blackout"] = {
90070,
},
["Obsidian-Cloaked Dragon Flight"] = {
90071,
},
["Ozumat Cavern Attack"] = {
90072,
},
["Призыв красного дракона"] = {
90079,
383285,
},
["Red Exclamation"] = {
90080,
},
["AoDR: Player Teleport"] = {
90081,
},
["Summon Harrison Jones"] = {
90082,
94201,
},
["Tol'vir Backpack"] = {
90085,
},
["Реактор душ – призыв"] = {
90086,
},
["Реактор душ"] = {
90087,
90168,
},
["Move Horde Occupants Blackout"] = {
90088,
},
["Reduced Productivity Completion Check"] = {
90089,
},
["Missing Pieces Completion Check"] = {
90090,
},
["Chapter 1 Completion Event"] = {
90091,
},
["Go Bananas"] = {
90094,
},
["Axe to the Head Targeting"] = {
90097,
},
["Головы с плеч"] = {
90098,
},
["Слежение за противником"] = {
90099,
},
["Watch Targeting"] = {
90100,
},
["Scorch Mark Animkit"] = {
90101,
},
["Squirrel Scrubber Vehicle Aura"] = {
90102,
},
["Squirrel Gets Scrubbed"] = {
90103,
},
["Squirrel Scrubber Forcecast to Squirrel"] = {
90104,
},
["Squirrel Scrubber Vehicle Aura (No Summon)"] = {
90105,
},
["Explosion (Fire) (3.00)"] = {
90109,
},
["Summon Battle Camera Light Bunny"] = {
90110,
},
["Warning Timer"] = {
90111,
},
["Захватить огонька"] = {
90112,
90114,
90156,
},
["Sun's Radiance Effect"] = {
90118,
},
["Ride to Purgation"] = {
90122,
},
["Taxi: Whisperwind Grove to Irontree Clearing"] = {
90126,
},
["Orkus Broadcast"] = {
90129,
},
["Drizle Escapes"] = {
90133,
},
["Myzerian Stealth Detection"] = {
90136,
},
["Покров Творцов"] = {
90139,
},
["Threat Periodic"] = {
90141,
},
["Chapter 2 Completion Event"] = {
90142,
},
["Summon Nahom Battle Controller"] = {
90143,
},
["Forcecast Summon Neferset Infantry 1"] = {
90144,
},
["Hurl Rock"] = {
90146,
},
["Sindweller's Summon"] = {
90147,
},
["Forcecast Summon Neferset Infantry 2"] = {
90149,
},
["Forcecast Summon Neferset Infantry 3"] = {
90150,
},
["Deputy Clunky Force Cast"] = {
90152,
},
["Forcecast Summon Colossus 1"] = {
90153,
},
["Forcecast Summon Colossus 2"] = {
90154,
},
["Taxi: Whisperwind Grove to Talonbranch Glade"] = {
90155,
},
["Item - Druid T11 Restoration 2P Bonus"] = {
90157,
},
["Item - Druid T11 Restoration 4P Bonus"] = {
90158,
},
["Цветение духа"] = {
90159,
},
["Item - Druid T11 Balance 2P Bonus"] = {
90160,
},
["Generic Quest Invisibility Detection 4"] = {
90161,
},
["Item - Druid T11 Feral 2P Bonus"] = {
90162,
},
["Item - Druid T11 Balance 4P Bonus"] = {
90163,
},
["Item - Druid T11 Feral 4P Bonus"] = {
90165,
},
["Сила пантеры"] = {
90166,
},
["Нещадное месиво"] = {
90207,
90208,
},
["Summon Purgation Actors"] = {
90213,
},
["<INTERNAL>Old Friends: On Exit Back Seat"] = {
90246,
},
["Generic - Stop Playing Current Music"] = {
90247,
},
["Hotfix Prep"] = {
90248,
},
["Send General Trigger 1"] = {
90252,
90253,
146292,
149695,
149922,
150120,
150169,
150172,
150178,
150180,
150374,
151722,
155697,
157593,
159041,
},
["Send General Trigger 2"] = {
90254,
149714,
149961,
150171,
150183,
155561,
285968,
},
["Summon Mountaineer"] = {
90258,
},
["Detect Invisibility 20"] = {
90260,
},
["Glopgut Rescue Phase"] = {
90261,
},
["Fire State - Chest"] = {
90263,
},
["No Gloves/Bracers/Tabard/Shirt"] = {
90264,
},
["Мастер верховой езды"] = {
90265,
90266,
},
["Лицензия мастера воздушных путей"] = {
90267,
90269,
},
["Send General Trigger 3"] = {
90276,
90277,
150191,
},
["Благословение огня"] = {
90279,
90280,
},
["Flight, Quest Invis"] = {
90281,
},
["Send Event 27246"] = {
90283,
},
["Cancel Quest Invisibility 9"] = {
90284,
},
["Force Cast Blessing of Fire"] = {
90285,
},
["Summon Elder Twilight Pyremaw"] = {
90288,
},
["Item - Mage T11 2P Bonus"] = {
90290,
},
["Item - Mage T11 4P Bonus"] = {
90291,
},
["Освобождение огнестража"] = {
90292,
},
["Item - Warrior T11 DPS 2P Bonus"] = {
90293,
},
["Вековая ярость"] = {
90294,
236983,
},
["Item - Warrior T11 DPS 4P Bonus"] = {
90295,
},
["Item - Warrior T11 Protection 2P Bonus"] = {
90296,
},
["Item - Warrior T11 Protection 4P Bonus"] = {
90297,
},
["Item - Paladin T11 Retribution 2P Bonus"] = {
90298,
},
["Item - Paladin T11 Retribution 4P Bonus"] = {
90299,
},
["Item - Paladin T11 Protection 2P Bonus"] = {
90301,
},
["Item - Paladin T11 Protection 4P Bonus"] = {
90306,
},
["Item - Paladin T11 Holy 2P Bonus"] = {
90310,
},
["Сияние духа"] = {
90311,
414307,
414308,
414309,
},
["Item - Paladin T11 Holy 4P Bonus"] = {
90313,
},
["Do it Yourself: Cat's Mark - Jack"] = {
90316,
},
["Do it Yourself: Cat's Mark - Bruno"] = {
90317,
},
["Do it Yourself: Cat's Mark - Frankie"] = {
90318,
},
["Summon Elder Twilight Pyremaw, Master"] = {
90324,
},
["Phase Push Aura"] = {
90330,
},
["Phase Qualifying Aura"] = {
90331,
},
["Уничтожение оружия"] = {
90332,
},
["Магматический выброс"] = {
90333,
90334,
90335,
},
["Grinch Sled"] = {
90336,
},
["Укрепление панциря"] = {
90339,
261904,
438706,
465758,
1214238,
},
["Put Them to Rest - Completion Event"] = {
90340,
},
["Delete Plans"] = {
90343,
},
["Лунный кристалл"] = {
90344,
},
["Share Health"] = {
90345,
90346,
94676,
103057,
103058,
109547,
109548,
},
["Играть"] = {
90347,
},
["Criteria Complete"] = {
90349,
125470,
243037,
},
["Summon - Farson Prisoner"] = {
90350,
92141,
},
["Lute on Back"] = {
90353,
90699,
90716,
131771,
},
["Summon - Farson Horse"] = {
90354,
92206,
},
["Force Cast - Farson Horse"] = {
90356,
92227,
},
["Guardian Phase Aura"] = {
90357,
},
["Ping - Farson Prisoner"] = {
90358,
},
["Permanent Feign Death (Orkus Special)"] = {
90359,
},
["Swim State"] = {
90360,
},
["Apply Quest Invis Zone 20"] = {
90362,
},
["Remove Blackrock Disguise"] = {
90365,
},
["Necessary Roughness: Spawned Bilgewater Buccaneer Invisibility"] = {
90366,
},
["Summon Freed Red Whelpling"] = {
90368,
},
["Summon Freed Green Whelpling"] = {
90369,
},
["Summon Freed Blue Whelpling"] = {
90370,
},
["Summon Freed Bronze Whelpling"] = {
90371,
},
["Река лавы"] = {
90373,
},
["Summon Slider Cider-Marinated Meat"] = {
90374,
},
["Summon Clear Glass Orb"] = {
90375,
},
["Summon Bag of Sleeping Flamekin"] = {
90376,
},
["Falling Dust A"] = {
90377,
},
["Падающий камень"] = {
90378,
},
["Quest Complete 28400"] = {
90379,
},
["Falling Dust B"] = {
90380,
},
["Угнетающий заряд"] = {
90381,
},
["Bad Datas Initialize"] = {
90383,
},
["Поле ярости"] = {
90385,
90932,
},
["Ping Harrison"] = {
90386,
},
["Bad Datas Abandon"] = {
90388,
},
["Blood Channeling"] = {
90389,
180561,
274496,
},
["Лунное сердце"] = {
90393,
},
["Волнение моря"] = {
90398,
101687,
285118,
285125,
287900,
288258,
290692,
290693,
290694,
},
["Master Summon Tho'kesh"] = {
90400,
},
["Summon Tho'kesh"] = {
90402,
},
["Shut Down"] = {
90405,
},
["Activate Pools"] = {
90409,
},
["Сломанный меч Тунадила Искупителя"] = {
90410,
},
["Потрясающий дверной молоток"] = {
90411,
},
["Украшенный резьбой каблук"] = {
90412,
},
["Золотая ночная ваза"] = {
90413,
},
["Крылатый шлем Молота Глубин"] = {
90415,
},
["Eject Passenger All"] = {
90416,
},
["Отравить запасы хлеба"] = {
90417,
},
["Volcanic Skybox"] = {
90418,
},
["Окаменевший щит Железной Звезды"] = {
90419,
},
["Горшок для цветов в форме черепа"] = {
90420,
},
["Браслет из нефрита и монет"] = {
90421,
},
["Рассечение титана"] = {
90422,
},
["Статуэтка Газ'риллы"] = {
90423,
},
["Glubtok Transition Invisibility"] = {
90424,
},
["Carried by Cromush"] = {
90427,
},
["Скипетр племени Атал'ай"] = {
90429,
},
["Зуб дьявозавра"] = {
90432,
},
["Кусочек янтаря с насекомым внутри"] = {
90433,
},
["Лунный удар"] = {
90434,
90435,
90437,
90439,
140346,
237632,
241097,
241104,
241105,
241155,
282486,
282487,
282488,
282489,
282491,
292673,
292700,
},
["Master See Harrison"] = {
90438,
},
["Generic Quest Invisibility 17"] = {
90442,
},
["Quest Accept"] = {
90450,
195353,
356686,
},
["Калдорайская амфора"] = {
90451,
},
["Челюсти древней акулы"] = {
90452,
},
["Серебряная заколка для волос с малахитом"] = {
90453,
},
["Item - Death Knight T11 Blood 2P Bonus"] = {
90454,
},
["Item - Death Knight T11 Blood 4P Bonus"] = {
90456,
},
["Item - Death Knight T11 DPS 2P Bonus"] = {
90457,
},
["Изящная музыкальная шкатулка"] = {
90458,
},
["Item - Death Knight T11 DPS 4P Bonus"] = {
90459,
},
["Item - Rogue T11 2P Bonus"] = {
90460,
},
["Зеркало души высокорожденных"] = {
90464,
},
["Убийственный замысел"] = {
90472,
},
["Item - Rogue T11 4P Bonus"] = {
90473,
},
["Summon Personal Guardian (Ariok 01)"] = {
90481,
},
["Summon Personal Guardian (Ariok 02)"] = {
90482,
},
["Summon Personal Guardian (Ariok 03)"] = {
90483,
},
["Summon Personal Guardian (Eitrigg)"] = {
90485,
},
["The Makers' Engine - Completion Event"] = {
90492,
},
["Статуэтки женщины-друида и мужчины-жреца"] = {
90493,
},
["Item - Shaman T11 Restoration 2P Bonus"] = {
90494,
},
["Прилив душевных сил"] = {
90498,
278713,
279181,
279187,
},
["Item - Shaman T11 Restoration 4P Bonus"] = {
90499,
},
["Item - Shaman T11 Enhancement 2P Bonus"] = {
90501,
},
["Item - Shaman T11 Enhancment 4P Bonus"] = {
90502,
},
["Item - Shaman T11 Elemental 2P Bonus"] = {
90503,
},
["Пробитый щит Хоруза Вранобоя"] = {
90504,
},
["Item - Shaman T11 Elemental 4P Bonus"] = {
90505,
},
["Обугленный посох жреца Тьмы Анунда"] = {
90506,
},
["Пожиратель смерти"] = {
90507,
},
["Burning Steppes Guardian Aura (H)"] = {
90508,
},
["Скипетр Чарлги Остробок"] = {
90509,
},
["Мифриловая цепь Кузни Гнева"] = {
90518,
},
["Тенегорнский посох с черепом"] = {
90519,
},
["Заводной гном"] = {
90521,
90523,
},
["Водная оболочка"] = {
90522,
103686,
103688,
103744,
124428,
124653,
},
["Болванчик-страж"] = {
90546,
},
["Чаша Горных королей"] = {
90553,
},
["Зуб с золотой пломбой"] = {
90558,
},
["Throw Food Targeting - Melon"] = {
90561,
},
["Throw Food Targeting - Steak"] = {
90562,
},
["Throw Food Targeting - Mystery Meat"] = {
90563,
},
["Throw Food Targeting - Loaf"] = {
90564,
},
["Throw Food Targeting - Bun"] = {
90565,
},
["Жертвенный нож Драккари"] = {
90581,
},
["Throw Food Targeting - Rotten Melon"] = {
90582,
},
["Throw Food Targeting - Rotten Steak"] = {
90583,
},
["Throw Food Targeting - Rotten MM"] = {
90584,
},
["Throw Food Targeting - Rotten Loaf"] = {
90585,
},
["Throw Food Targeting - Rotten Bun"] = {
90586,
},
["Зин-Рок, Разрушитель Миров"] = {
90608,
},
["Нитка мелкого розового жемчуга"] = {
90609,
},
["Сундук с маленькими стеклянными фигурками животных"] = {
90610,
},
["Треснувший хрустальный флакон"] = {
90611,
},
["Скипетр Ксавия"] = {
90612,
},
["Калдорайская \"песня ветра\""] = {
90614,
},
["Fourth and Goal: Character Earthquake"] = {
90615,
},
["Пеньюар королевы Азшары"] = {
90616,
},
["Оперенная лапка ящера"] = {
90617,
},
["Хищная древняя рыба"] = {
90618,
},
["Enormous Gyreworm State"] = {
90620,
},
["Золотистый лев"] = {
90621,
},
["Маленький бронзовый скорпион"] = {
90622,
},
["Falling Rock, Anim 0"] = {
90624,
},
["Enormous Gyreworm Spawn/Death"] = {
90627,
},
["Enormous Gyreworm Transform"] = {
90629,
},
["Fourth and Goal: Panicked Citizen Invis"] = {
90636,
},
["Лисенок"] = {
90637,
93698,
93699,
},
["Ruby Crystal Cluster Interaction"] = {
90644,
},
["Summon Fallen Flamekin"] = {
90645,
},
["AOE Kill Credit"] = {
90646,
1215758,
},
["Summon Whirlpool Camera Bunny"] = {
90648,
},
["Whirlpool Camera Timer"] = {
90649,
},
["Generic Loot FX - Quest Zone-Specific 1 Vision Required"] = {
90650,
},
["Отбрасывание при приближении"] = {
90658,
},
["Сильный удар"] = {
90662,
127425,
246994,
285255,
328003,
},
["Too Close Knockback Effect"] = {
90663,
},
["Vortex Water Splash"] = {
90670,
},
["Create Flamefly"] = {
90672,
},
["Водяная преграда"] = {
90677,
297267,
377402,
},
["Благословение Вечерней Зари"] = {
90679,
90685,
},
["Throw Food Targeting - Murloc"] = {
90681,
},
["Взрыв олененка"] = {
90686,
},
["Боевой штандарт защитников Тол Барада"] = {
90687,
90718,
},
["Боевой штандарт батальона Адского Крика"] = {
90688,
90725,
},
["Исцеление Дженет"] = {
90694,
},
["Обновление Дженет"] = {
90696,
},
["Launch Arcane Sphere"] = {
90701,
},
["Кара Дженет"] = {
90702,
},
["Чародейское отталкивание"] = {
90709,
392075,
},
["Summon Tarren Mill Camera"] = {
90713,
},
["Tarren Mill Camera"] = {
90714,
},
["Молот каменного стража Мур'ога"] = {
90720,
},
["Серый огарок свечи"] = {
90728,
},
["Ржавый мясницкий нож"] = {
90730,
},
["Скипетр Некроса Дробителя Черепов"] = {
90732,
},
["Vortex Blackout"] = {
90733,
},
["Фигурка свирепого волка"] = {
90734,
},
["Восстанавливающее поле"] = {
90736,
133147,
},
["Vortex Teleport"] = {
90740,
},
["Fire Patch"] = {
90743,
90751,
90752,
},
["Cancel Vortex Water Splash"] = {
90748,
},
["Область лавы"] = {
90754,
370034,
370036,
370042,
370049,
393562,
393563,
396748,
401368,
401374,
404848,
412199,
447917,
449337,
454810,
464198,
},
["Горящий клинок"] = {
90759,
185839,
185840,
185841,
201077,
224603,
241095,
313085,
},
["Ride Confiscated Artillery"] = {
90763,
},
["Пищеварительный сок"] = {
90765,
91078,
213242,
},
["Hovering Anim State"] = {
90766,
},
["Переваривание"] = {
90782,
150989,
181295,
189862,
312814,
},
["Vortex Exit"] = {
90784,
},
["Pet Flight"] = {
90786,
},
["Transform: Wisp"] = {
90793,
},
["Seat 04"] = {
90796,
90797,
91662,
91663,
},
["Released Highborne"] = {
90798,
},
["Reverse Cast Ride ARTILLERY SPECIAL"] = {
90799,
},
["Summon Artillery Vehicle"] = {
90800,
},
["Digestive Screen Effect 1"] = {
90803,
},
["Digestive Screen Effect 2"] = {
90804,
},
["Digestive Screen Effect 3"] = {
90805,
},
["Summon Personal Guardian (Hargoth)"] = {
90813,
},
["The New You: Cat's Mark - Gappy Silvertooth"] = {
90814,
},
["Isorath Squad Team Aura"] = {
90815,
},
["The New You: Cat's Mark - Szabo"] = {
90816,
},
["Earth Ring Team Broadcast"] = {
90817,
},
["The New You: Cat's Mark - Missa Spekkies"] = {
90818,
},
["Summon Personal Guardian (Jalara)"] = {
90820,
},
["Summon Personal Guardian (Duarn)"] = {
90822,
},
["Summon Personal Guardian (Mylra)"] = {
90823,
},
["Демонический бич"] = {
90831,
},
["Глазурованная глиняная плитка"] = {
90832,
},
["Кубок из черепа"] = {
90833,
},
["Скорость разума"] = {
90842,
},
["Головной убор Первого шамана"] = {
90843,
172459,
},
["Item - Proc Spell Power"] = {
90848,
90897,
90990,
90993,
91048,
},
["Ножной браслет с золотыми колокольчиками"] = {
90853,
},
["Item - Stacking Spell Power"] = {
90855,
},
["Резная арфа из экзотических пород дерева"] = {
90860,
},
["Странное серебристое пресс-папье"] = {
90861,
},
["Натрезимский скипетр"] = {
90864,
},
["Carried by Banshee"] = {
90873,
90874,
},
["Hooked Net Summon Effect"] = {
90882,
},
["Hooked Net Summon Trigger"] = {
90883,
},
["Время волшбы"] = {
90885,
90887,
},
["Item - Proc Haste Rating"] = {
90886,
91142,
91822,
92044,
92125,
92343,
92350,
95763,
},
["Ведьмовские песочные часы"] = {
90888,
},
["Неистовство земельников"] = {
90889,
},
["Item - Proc Crit Rating"] = {
90892,
92054,
92127,
92353,
144202,
},
["Поцелуй смерти"] = {
90895,
105582,
151384,
241798,
336133,
345267,
1303585,
},
["Нить темноты"] = {
90896,
90898,
},
["Щупальца тьмы"] = {
90899,
},
["Взгляд банши"] = {
90903,
},
["Steaming"] = {
90911,
},
["Quest Credit: Hargoth"] = {
90922,
},
["Quest Credit: Jalara"] = {
90926,
},
["Подавитель миров"] = {
90927,
},
["Quest Credit: Duarn"] = {
90934,
},
["Quest Invisibility 17"] = {
90940,
},
["Quest Credit: Mylra"] = {
90942,
},
["Item - Proc Stacking Spell Power"] = {
90943,
91031,
92326,
},
["Ogre Mage Diving Helmet(s)"] = {
90948,
},
["Мертвые ветра"] = {
90953,
90985,
90986,
},
["Расписные ножны"] = {
90968,
},
["Cancel Invisibility Detection"] = {
90969,
},
["Spirit Absorb"] = {
90971,
},
["Изящный канделябр из кристаллов"] = {
90974,
},
["Величавый портрет"] = {
90975,
},
["Summon Spiritspeaker"] = {
90977,
},
["Свидетельство визита Наару"] = {
90983,
91752,
},
["Последняя реликвия Аргуса"] = {
90984,
},
["Стрекало для элекков"] = {
90987,
},
["Изящный ключ от сундука с сокровищами"] = {
90988,
},
["Гимн силы"] = {
90989,
90992,
},
["Крещендо страдания"] = {
90996,
91002,
},
["Ниффлварский бородовидный топор"] = {
90997,
},
["Песнь скорби"] = {
90998,
330648,
330650,
330686,
330861,
330862,
330863,
330864,
330869,
330870,
330872,
344850,
},
["Кульминация страдания"] = {
91003,
},
["Страшная магия"] = {
91007,
92318,
},
["Скрамсакс"] = {
91008,
},
["Item - Proc Spell Power On Dmg"] = {
91011,
92319,
},
["Огниво"] = {
91012,
},
["Временной якорь"] = {
91013,
},
["Украшенная клыками булавка для плаща"] = {
91014,
},
["Духовная сила"] = {
91019,
195147,
1315556,
},
["Combat Check Aura"] = {
91022,
},
["Откровение"] = {
91024,
92320,
},
["Item - Proc Mastery"] = {
91025,
92322,
177085,
177098,
},
["Откровение сердца"] = {
91027,
92325,
},
["Сердечное правосудие"] = {
91041,
92328,
},
["Боевая магия"] = {
91047,
},
["Указать цель"] = {
91055,
166573,
166947,
170526,
263214,
},
["Summon Twilight Hatchling"] = {
91058,
},
["Bloody Explosion - Hands"] = {
91061,
},
["Рубящие когти"] = {
91064,
454922,
},
["Призыв Мау'ари"] = {
91073,
},
["Коварный росток"] = {
91075,
91076,
},
["Яростный прыжок"] = {
91077,
117407,
200618,
263142,
263143,
306642,
306644,
357828,
1241641,
1241644,
1241647,
},
["Item - Proc Wandering DoT"] = {
91080,
},
["Бешенство джуджу"] = {
91082,
},
["Ожерелье острых шипов"] = {
91084,
},
["Размещение гоблинской ядерной бомбы"] = {
91085,
},
["Скелет протодракона"] = {
91089,
},
["Update Phase Shift (Current Target)"] = {
91098,
},
["Гниющая желчь"] = {
91099,
167533,
167534,
167535,
186302,
228571,
260138,
277037,
},
["Бурлящий пищеварительный сок"] = {
91100,
},
["Струя огня из огнемета"] = {
91101,
},
["Digestive Burst"] = {
91105,
91109,
},
["Artillery Impact"] = {
91108,
},
["Cosmetic - Xplosion"] = {
91117,
148006,
},
["Cosmetic - Immolation (Whole Body) 20 Sec"] = {
91119,
},
["Тектонический взрыв"] = {
91121,
212989,
},
["Disable Flying Mounts"] = {
91124,
},
["Infantryman KC Dummy"] = {
91126,
},
["Summon Old God Brain"] = {
91131,
},
["Отпечаток щупальца кракена"] = {
91132,
},
["Паучьи солнечные часы"] = {
91133,
},
["Левиафан"] = {
91135,
179830,
},
["Мудрость левиафана"] = {
91136,
429221,
},
["Item - Proc Versatility On Crit"] = {
91137,
},
["Очищающие слезы"] = {
91138,
91139,
91140,
},
["Гимн"] = {
91141,
},
["Текучий гимн"] = {
91143,
},
["Песнь дождя"] = {
91144,
},
["Infantryman Suicide"] = {
91146,
},
["Благословение Изисет"] = {
91147,
91149,
},
["Item - Proc Versatility"] = {
91148,
91150,
91186,
92333,
146316,
},
["Restricted Enable Flying Mounts"] = {
91151,
},
["Открытая душа"] = {
91155,
},
["Self Stun Forever - Cower Emote"] = {
91166,
},
["Скипетр Незар'азрет"] = {
91170,
},
["Teleport to Yeti Cave"] = {
91178,
},
["Небесный Огонь"] = {
91179,
91180,
91181,
91185,
91189,
91195,
91196,
95248,
95249,
},
["Yeti Ambush"] = {
91183,
},
["Земная душа"] = {
91184,
92332,
},
["Отвратительное рубиновое кольцо"] = {
91188,
},
["Yeti Knockdown"] = {
91190,
},
["Ларец тяжелого сердца"] = {
91191,
},
["Светлотканая вышивка"] = {
91192,
},
["Item - Proc Intellect"] = {
91193,
126268,
138896,
146183,
},
["Cosmetic - Stealth Anims"] = {
91194,
},
["Лепнина в виде шестипалого существа"] = {
91197,
},
["Мудрость ветерана"] = {
91198,
},
["Yeti Cave - Teleport Timer Aura"] = {
91204,
},
["Бутылка с кровью йормунгара"] = {
91209,
},
["Послание визиря"] = {
91211,
},
["Благословение древнего бога"] = {
91214,
},
["Головоломка Йогг-Сарона"] = {
91215,
},
["Серебряный кривой кинжал Корла"] = {
91219,
},
["Боевой молот Пылающего Ока"] = {
91221,
},
["Дрожь"] = {
91222,
106423,
116345,
128050,
128053,
128055,
153717,
153786,
153793,
153808,
172871,
179632,
228801,
261984,
324084,
334872,
334874,
353614,
362336,
369660,
369662,
369663,
369664,
369665,
369725,
391147,
455622,
1218266,
1218487,
1249735,
1287402,
},
["Шипованные рукавицы Ярости Горна"] = {
91223,
},
["Слово императрицы Зои"] = {
91224,
},
["Скипетр Бронзобородов"] = {
91225,
},
["Дочь трактирщика"] = {
91226,
94719,
94727,
255210,
},
["Посох тана-чародея Тауриссана"] = {
91227,
},
["Жестокий швырок"] = {
91233,
},
["Waltz Right In: Beam to Left Hand"] = {
91234,
},
["Waltz Right In: Beam to Breath"] = {
91235,
},
["Waltz Right In: Beam to Chest"] = {
91236,
},
["Waltz Right In: Beam to Base"] = {
91237,
},
["Wintergrasp - Inactive Enable Flying Mounts"] = {
91262,
},
["Детонация ловушек"] = {
91263,
},
["Summon Earthen Ring Gryphon"] = {
91271,
},
["Transition Restricted Enable Flying Mounts"] = {
91276,
},
["Пылающая душа"] = {
91277,
144689,
144690,
189536,
189944,
189945,
204754,
205704,
216040,
216041,
238118,
274289,
280012,
337547,
352325,
352572,
391144,
},
["Огненночревое чили"] = {
91278,
91279,
},
["Сопровождение гонца Громового Молота"] = {
91281,
91282,
},
["Wintergrasp - Active Enable Flying Mounts"] = {
91285,
},
["Знак отваги рамкахенов"] = {
91290,
},
["Яичная скорлупа"] = {
91296,
91308,
},
["Призыв дракончиков"] = {
91297,
93679,
296120,
},
["Cosmetic - Sit (Lower/Upper Body - High/Low Priority) (Anim Kit)"] = {
91298,
},
["Призыв огненного цветка"] = {
91301,
},
["Summon Frost Blossom"] = {
91302,
},
["Обращение в веру"] = {
91303,
},
["Мистическое яйцо"] = {
91305,
91306,
91310,
91311,
},
["Насмешка тьмы"] = {
91307,
},
["Дурное предчувствие"] = {
91315,
253657,
},
["Поклонение"] = {
91317,
251603,
307003,
337359,
},
["Вход на поле боя"] = {
91318,
309649,
},
["Внутреннее око"] = {
91320,
92329,
},
["Item - Proc Stacking Versatility"] = {
91321,
92330,
},
["Слепое пятно"] = {
91322,
92331,
},
["Прикосновение тьмы"] = {
91324,
},
["Вихрь теней"] = {
91325,
119927,
119928,
150146,
218419,
218426,
313723,
},
["Порочная преданность"] = {
91331,
},
["Summon Drek'thar/Crew"] = {
91332,
},
["Тяжеловес"] = {
91336,
410257,
},
["Улучшенное питание"] = {
91338,
},
["Item - Proc Stacking Strength"] = {
91339,
91811,
138758,
},
["Благословение Хозяина Приливов"] = {
91340,
},
["Сланцевый паучок"] = {
91343,
},
["В бой!"] = {
91344,
165796,
},
["Фаворит"] = {
91345,
},
["Поляризация"] = {
91351,
91352,
},
["Item - Proc Haste On Crit"] = {
91353,
92056,
},
["Aid of the Frostwolf Camera"] = {
91354,
},
["Фатум"] = {
91355,
383703,
},
["Summon Aid of the Frostwolf Camera"] = {
91356,
},
["See Decorations in Kirthaven"] = {
91359,
},
["Summon Drek'Thar/Crew"] = {
91360,
},
["Item - Proc Strength"] = {
91361,
91814,
91817,
92346,
126583,
138701,
138871,
146247,
146251,
148901,
},
["Стоп"] = {
91362,
248417,
248457,
322712,
},
["Воодушевление"] = {
91363,
91364,
91365,
192262,
228294,
228295,
229270,
233844,
235727,
235728,
243486,
251542,
256539,
259938,
274294,
281449,
301972,
308887,
309799,
324812,
325937,
325942,
343503,
353215,
353260,
433115,
463931,
467003,
1217475,
1224481,
1225919,
1263289,
1264102,
1289853,
1293623,
},
["Item - Proc Strength On Crit"] = {
91366,
91369,
},
["Summon Phaoris"] = {
91367,
91630,
},
["Око судьбы"] = {
91368,
91370,
210984,
},
["Summon Nadun"] = {
91372,
},
["Колесо"] = {
91373,
},
["Боевое искусство"] = {
91374,
91376,
},
["Summon Post-Orsis Event Camera"] = {
91377,
},
["Cosmetic - Shaman Unleash Frost State"] = {
91378,
},
["Post-Orsis Master"] = {
91379,
},
["Forcecast Post-Orsis Master"] = {
91380,
},
["General Trigger Self"] = {
91382,
},
["Ring 1"] = {
91384,
},
["Ring 2"] = {
91385,
},
["Ring 3"] = {
91386,
},
["Reset Ring List"] = {
91389,
},
["Cosmetic - Custom 01 State (Self)"] = {
91390,
},
["Lilith Summon Controller"] = {
91391,
},
["Summon Lilith"] = {
91393,
},
["Облик агента ШРУ"] = {
91395,
},
["SI:7 Operative Transform"] = {
91396,
},
["Water!"] = {
91399,
},
["Утолить жажду"] = {
91400,
256172,
},
["Обезглавливание"] = {
91414,
134912,
134916,
134919,
134990,
134992,
135000,
135549,
274778,
314847,
319334,
356923,
410252,
410254,
410255,
410258,
451060,
451067,
451070,
1224827,
1224828,
1224840,
1224855,
1224857,
1224858,
1224859,
1224860,
1224862,
1224864,
1225055,
1225056,
1225057,
1225058,
1225059,
1225060,
1228364,
1239101,
1239109,
1247216,
1298810,
1298811,
1309940,
1309944,
},
["Ping Vehicle"] = {
91417,
104508,
105131,
115050,
267295,
339176,
},
["Completion"] = {
91422,
},
["Teleport Timer Aura"] = {
91424,
},
["Smoke From Fire Fast"] = {
91462,
110942,
},
["Cosmetic - Immolation (Whole Body) Until Canceled"] = {
91512,
},
["Темное прикосновение"] = {
91522,
},
["Teleport Harrison"] = {
91534,
91570,
},
["Fire From the Sky Initialize"] = {
91549,
},
["Ключи от хотрода"] = {
91551,
},
["Ping Camera"] = {
91552,
93998,
94058,
94140,
97267,
97654,
97730,
102858,
},
["Invisible Beam"] = {
91553,
93476,
},
["Смрадное облако"] = {
91554,
},
["Summon Beam Target"] = {
91558,
97416,
97780,
98568,
105995,
202003,
},
["Player Summon Beam Target"] = {
91560,
},
["Обстрел крошшера"] = {
91571,
130162,
130629,
130973,
130994,
282537,
282538,
1253131,
1253132,
},
["Helix Chest Bomb Emote"] = {
91572,
},
["Баллистический заряд"] = {
91574,
},
["Summon Darnell"] = {
91576,
91938,
92229,
},
["Loot Cannon Powder Ping"] = {
91586,
},
["Force Cannon Powder"] = {
91587,
},
["Summon The Bloody Wave (NPC)"] = {
91588,
},
["General Trigger (Override Points) (AE)"] = {
91589,
195331,
295385,
413171,
},
["General Trigger (Override Points)"] = {
91590,
132677,
},
["Summon Old Puttery"] = {
91591,
},
["Force Cast Summon the Bloody Wave"] = {
91592,
},
["Wedding Phase Aura"] = {
91594,
},
["Дозаправка"] = {
91595,
282917,
440104,
440147,
442108,
},
["Switch Passenger 1 to Seat (Override Points)"] = {
91596,
},
["Wrap-up"] = {
91597,
},
["Teleport Player - Final"] = {
91598,
},
["Fail Quest"] = {
91599,
},
["Neferset Defiler"] = {
91600,
},
["Instant Boulder Poof Spawn"] = {
91601,
},
["Kill Credit - Race 1"] = {
91602,
},
["Subject Nine: Gizmo Helmet"] = {
91603,
},
["Карта трассы"] = {
91605,
},
["Summon Stormpike Apocalypse"] = {
91608,
},
["Stormpike Apocalypse Camera"] = {
91609,
},
["Змеи Закана"] = {
91614,
},
["Мутировавший зверь"] = {
91615,
},
["Global Thermonuclear War"] = {
91617,
},
["Arcane Barrage (Impact)"] = {
91618,
},
["The Lightning and the Thunder"] = {
91619,
},
["Force Cast Fail Quest"] = {
91621,
},
["Fade to Black - DGK"] = {
91627,
101901,
},
["Stormpike Apocalypse"] = {
91632,
91648,
},
["Earthsurge"] = {
91633,
},
["Summon High Priest"] = {
91634,
},
["Summon High Commander"] = {
91635,
},
["Summon Magruder"] = {
91636,
},
["Summon Pixin"] = {
91637,
},
["Summon Goblin Pocket Nuke"] = {
91638,
91640,
91641,
91642,
},
["Quest Invisibility Detection 10"] = {
91639,
102595,
},
["Summon Vizier"] = {
91643,
},
["High Council Master"] = {
91645,
},
["Посадить подсолнух"] = {
91646,
},
["Перезарядка тотема"] = {
91647,
},
["Посадить дрызгун"] = {
91649,
257184,
},
["Frightened Provincial Soldier"] = {
91650,
92999,
},
["Progress Bar"] = {
91651,
92259,
92321,
92597,
92598,
},
["Forcecast High Council Master"] = {
91653,
},
["Summon Skyshredder Landing Bunny"] = {
91654,
},
["Forcecast Fade to Black Current Target"] = {
91656,
},
["Seat 02"] = {
91658,
91659,
},
["Seat 03"] = {
91660,
91661,
},
["Ride Skyshredder Landing Bunny"] = {
91666,
},
["Lilith's Demonstration"] = {
91667,
},
["Нестабильная сила"] = {
91668,
},
["Skyshredder Landing Eject, Passenger 1"] = {
91669,
},
["Skyshredder Eject Aura, Passenger 1"] = {
91670,
},
["Lilith's Demonstration (Final Blow)"] = {
91671,
},
["Landing Impact Visual"] = {
91672,
},
["Пустулезный плевок"] = {
91677,
},
["Flintlocke Cannon Prep Teleport"] = {
91679,
},
["Create Lawnmower"] = {
91680,
},
["Flintlocke Cannon Prep Stun"] = {
91681,
},
["Flintlocke Cannon Trigger"] = {
91682,
},
["Призыв ботаника"] = {
91683,
},
["Trapped Upside Down"] = {
91684,
},
["Flintlocke Cannon Flying Effect"] = {
91685,
},
["Ice Block"] = {
91686,
240133,
},
["Получить солнечную энергию"] = {
91687,
94068,
},
["Создание солнечной вспышки"] = {
91688,
},
["Personal Invisibility - Yeti Cave"] = {
91691,
},
["Coffer Shield Camo"] = {
91694,
},
["Present Egg"] = {
91696,
},
["Сопровождение замерзающего гоблина"] = {
91698,
},
["Посадить орешень"] = {
91704,
},
["Sun Sphere"] = {
91707,
},
["Summon Envoy"] = {
91708,
},
["Forcecast Summon Envoy"] = {
91709,
},
["Посадить душащую лозу"] = {
91710,
},
["Flintlocke Cannon Trigger 2"] = {
91725,
},
["Рывок жнеца"] = {
91726,
},
["Избыточное давление"] = {
91727,
},
["Forcecast Cannon Prep"] = {
91729,
},
["Обсидиановый сплав"] = {
91731,
},
["Возгорание!"] = {
91737,
124521,
171065,
405677,
},
["Explosive Suicide"] = {
91738,
},
["Создать зомби"] = {
91739,
},
["Create Goal Stalker"] = {
91740,
},
["Фонтан мудрости"] = {
91743,
},
["Тень души"] = {
91744,
137650,
},
["Coffer of Promise Completion Event"] = {
91746,
91882,
},
["Песня ветра"] = {
91749,
},
["Жульничество при помощи солнечного сока"] = {
91750,
},
["Зрение Первого Шамана"] = {
91751,
},
["Последняя реликвия"] = {
91753,
},
["Получить благословение древнего бога"] = {
91754,
},
["Шепот"] = {
91756,
170992,
170993,
180980,
180981,
216716,
216717,
235930,
235931,
300259,
306128,
306132,
306138,
},
["Любимая кукла Тиранды"] = {
91757,
},
["Signal Flare Camo"] = {
91758,
105945,
},
["Взрыв Небокрошшера"] = {
91759,
},
["Продлить преображение"] = {
91760,
},
["Кости перерождения"] = {
91761,
},
["Ожерелье сотни магов"] = {
91762,
},
["Accept Spells"] = {
91763,
},
["See Invis 11"] = {
91764,
},
["See Invis 12"] = {
91765,
},
["Серебряный футляр для свитков"] = {
91766,
},
["See Invis 13"] = {
91767,
},
["Серповидный клинок теней"] = {
91769,
},
["Signal Flare 01"] = {
91770,
},
["Облик светлячка"] = {
91771,
},
["Амулет-огонек"] = {
91773,
},
["Signal Flare 01 Kill Credit"] = {
91774,
},
["Песочный замок"] = {
91775,
},
["Tirisfal Guardian Aura"] = {
91777,
},
["Зазубренные когти"] = {
91778,
200409,
231003,
273624,
286673,
286674,
334971,
1237601,
1269908,
1278150,
},
["Статуэтка кошки с глазами-изумрудами"] = {
91779,
},
["Ожерелье со скарабеями из мыльного камня"] = {
91780,
},
["Signal Flare 02"] = {
91781,
},
["Маленькая оазисная мозаика"] = {
91782,
},
["Signal Flare 03"] = {
91783,
},
["Signal Flare 02 Kill Credit"] = {
91784,
},
["Гравированная рукоять ятагана"] = {
91785,
},
["Задушить цель"] = {
91786,
},
["Закладывание взрывчатки Кремневого Затвора"] = {
91787,
},
["Канопа"] = {
91790,
},
["Эскиз Дворца Пустыни"] = {
91792,
},
["Трубка Франклорна Искусника"] = {
91793,
},
["Signal Flare 03 Kill Credit"] = {
91794,
},
["Skyshredder Cosmetic Explosion"] = {
91795,
},
["Чудовищный удар"] = {
91797,
342618,
1238114,
},
["Неуклюжий рывок"] = {
91802,
91807,
264951,
264952,
264956,
319266,
1258473,
},
["Abandon Spell"] = {
91808,
262803,
279105,
},
["Убийца"] = {
91810,
315237,
335567,
},
["Литой щит"] = {
91815,
91819,
},
["Яростное сердце"] = {
91816,
92345,
},
["Three if by Air Completion Event"] = {
91818,
},
["Наперегонки со смертью"] = {
91821,
92342,
},
["Shadow Teleport"] = {
91823,
91854,
},
["Defense of Nahom Credit"] = {
91824,
},
["Forcecast Defense of Nahom Credit"] = {
91825,
},
["Completion Check"] = {
91826,
104507,
},
["Kilram's Chop"] = {
91827,
},
["Трель победы"] = {
91828,
},
["Fixate Targeting"] = {
91831,
97487,
},
["Чистая ярость"] = {
91832,
},
["Item - Proc Stacking Activator (5)"] = {
91833,
},
["Создать вурдалака"] = {
91834,
},
["Воплощенная ярость"] = {
91836,
},
["Гнилостный покров"] = {
91837,
},
["Summon Molten Slag"] = {
91839,
91841,
91842,
91843,
},
["Grundy Goes Berserk"] = {
91844,
},
["Life Savings: Quest Complete"] = {
91847,
},
["Faceless Transformation"] = {
91848,
},
["Create Glacier Ice"] = {
91850,
},
["Holding a Bouquet"] = {
91852,
},
["Wearing a Wreath"] = {
91855,
},
["Коса разрушения"] = {
91856,
251779,
251815,
252049,
252152,
255826,
255839,
258687,
342066,
342067,
342068,
342585,
342586,
342587,
342658,
343027,
},
["Перегруженный генератор энергии"] = {
91857,
91858,
},
["Summon Marshal Redpath"] = {
91873,
},
["Wedding Fight Phase Aura"] = {
91875,
},
["Summon Valdred Moray"] = {
91876,
},
["Summon Ranger Captain"] = {
91877,
},
["Summon Rangers"] = {
91878,
},
["Чародейская обратная вспышка"] = {
91879,
},
["Rocking Out with Lute"] = {
91920,
},
["Neferset Ambush Threat"] = {
91934,
},
["Slumped Over"] = {
91935,
},
["Frak's Flamethrower"] = {
91940,
91943,
},
["Flamethrower Stream 2.0"] = {
91941,
},
["Select Scarlet Corpse"] = {
91942,
},
["Smoke From Fire Slow, Large"] = {
91946,
},
["Wedding Celebration Phase Aura"] = {
91949,
},
["Kill Credit and Phase Update"] = {
91955,
},
["Summon Fall of Neferset Camera"] = {
91956,
},
["Ping Signal Flare"] = {
91957,
},
["Signal Flare 01 - Current Target"] = {
91958,
},
["Krazzworks Zeppelin Blackout"] = {
91959,
},
["Signal Flare 02 - Current Target"] = {
91960,
},
["Summon Falling Immortal"] = {
91961,
},
["Teleport to Krazzworks Attack Zeppelin"] = {
91962,
},
["Signal Flare 03 - Current Target"] = {
91963,
},
["Forcecast Summon Falling Immortal"] = {
91964,
},
["Ping Fall of Neferset City Camera"] = {
91967,
},
["Forcecast Ping Fall of Neferset City Camera"] = {
91968,
},
["Пока смерть не разлучит нас"] = {
91969,
},
["Призыв рамкахенов-легионеров"] = {
91972,
},
["Forcecast Summon Ramkahen Legionnaires"] = {
91973,
},
["Summon High Commander Kamses"] = {
91974,
},
["Forcecast Summon Kamses"] = {
91975,
},
["Закладывание взрывчатки Тиккера"] = {
91976,
},
["Сорвавшаяся свадьба"] = {
91977,
},
["Свадебные колокольчики"] = {
91979,
},
["Ticker Bomb Invis Removal"] = {
91981,
},
["Teleport to Highbank"] = {
91984,
},
["Create Spitter Target"] = {
91988,
},
["Инстинкт джуджу"] = {
91991,
},
["Исцеление джуджу"] = {
91992,
},
["Щит заклинателя"] = {
92001,
},
["Рассеянность"] = {
92002,
391567,
},
["Клубящийся пар"] = {
92007,
},
["Сгущающийся пар"] = {
92008,
},
["Морозный пар"] = {
92011,
},
["Конденсат"] = {
92013,
92017,
92021,
1300642,
},
["Конденсация"] = {
92014,
92016,
92018,
92020,
92029,
92031,
171060,
},
["Remove Condense Aura"] = {
92015,
92019,
92030,
},
["Обездвиживающие тени"] = {
92023,
101087,
101116,
},
["Стирающий порошок"] = {
92026,
},
["Cancel Trap Aura"] = {
92028,
},
["Мгновенная смерть других"] = {
92032,
126810,
147153,
223636,
1287274,
},
["Generic Quest Invisibility 7 (Vehicle)"] = {
92034,
},
["Зловредные испарения"] = {
92038,
},
["Fixate OnHit Passive"] = {
92039,
92040,
92041,
},
["Усиленная концентрация"] = {
92045,
},
["Quest Invisibility Detection 11"] = {
92046,
102613,
105098,
105674,
},
["Проводник тьмы"] = {
92051,
92053,
},
["Глашатай судьбы"] = {
92052,
92087,
144201,
},
["Отличный механизм!"] = {
92055,
},
["Summon Cenarius Event Camera"] = {
92064,
},
["Последний довод"] = {
92069,
92091,
},
["Item - Proc Agility"] = {
92070,
126552,
138700,
146309,
146311,
148895,
148904,
150233,
},
["Верткий"] = {
92071,
116710,
},
["Гравитационное ядро"] = {
92075,
92076,
},
["Firing Squad Completion Event"] = {
92082,
},
["Чумной газ"] = {
92084,
247450,
247569,
249013,
262252,
279769,
279776,
282199,
282242,
282614,
},
["Милость"] = {
92085,
92089,
92090,
},
["Item - Proc Stacking Agility"] = {
92086,
92105,
138757,
},
["Милость глашатая"] = {
92088,
},
["Lifebinder Foci - Off"] = {
92092,
},
["Последний элемент"] = {
92093,
},
["Око мщения"] = {
92094,
92096,
},
["Item - Proc Agility On Crit"] = {
92095,
92097,
},
["Река смерти"] = {
92104,
},
["Бездумная резня"] = {
92108,
},
["Lifebinder Foci - Red"] = {
92109,
},
["Nefarious Conductor Linked"] = {
92110,
},
["Эликсир ночных кошмаров"] = {
92113,
},
["Предмет - повышение силы атаки (прок)"] = {
92114,
},
["Lifebinder Foci - Twilight"] = {
92115,
},
["Зажигание"] = {
92118,
92119,
92121,
92128,
92129,
92131,
92134,
99919,
165979,
246261,
254480,
254482,
255343,
319047,
324972,
324973,
324974,
324975,
324976,
324977,
324978,
414138,
416271,
416273,
421668,
427062,
427552,
1218313,
1228430,
1254756,
1269492,
1270918,
1287865,
1303345,
1315946,
},
["Vanessa's Blackout Aura"] = {
92120,
},
["Загадочность"] = {
92123,
1263918,
},
["Гнусный план"] = {
92124,
92349,
},
["Summon Ysera"] = {
92130,
99881,
},
["Circle of Life Preparation"] = {
92132,
},
["Summon Jarod"] = {
92133,
},
["Summon Presence of Cenarius"] = {
92136,
},
["Summon Goldrinn"] = {
92138,
},
["Посох Аммунаэ"] = {
92139,
},
["Summon Aviana"] = {
92140,
},
["Summon Twilight Dragons"] = {
92142,
},
["Quality Construction: Oil Leak"] = {
92143,
},
["Огненный взмах"] = {
92144,
163662,
163664,
163665,
163668,
163669,
163670,
183268,
407544,
407547,
1249338,
},
["Подвеска нашествия скарабеев"] = {
92145,
},
["Стая скарабеев"] = {
92146,
94037,
94038,
},
["Alexstrasza Humanoid Transform"] = {
92147,
},
["Скипетр Аз'Акира"] = {
92148,
},
["Mole Machine Anim"] = {
92149,
},
["Cenarius Event Master"] = {
92151,
},
["Forcecast Cenarius Event Master"] = {
92152,
},
["Ультрамариновый киражский боевой танк"] = {
92155,
},
["Cancel Phase - Zone-Specific 02"] = {
92156,
},
["Посадить тыквомбу"] = {
92157,
},
["Restore All Mana"] = {
92158,
},
["Тыквенный взрыв"] = {
92159,
},
["Поездка на буровой установке Пипа"] = {
92160,
92161,
92247,
},
["Внутренний настрой"] = {
92162,
},
["Ятаган сирокко"] = {
92163,
},
["Item - Proc Mastery Rating"] = {
92164,
95878,
144204,
},
["Укрепленный панцирь"] = {
92166,
128406,
129787,
144203,
210282,
256069,
265169,
330500,
366202,
389258,
389271,
423200,
423228,
423323,
426181,
426215,
426251,
429976,
439600,
445409,
452837,
452840,
1232738,
},
["Save Current HP"] = {
92167,
},
["Кольцо маленького императора"] = {
92168,
},
["Пламя кошмаров"] = {
92169,
92171,
},
["Set Saved HP"] = {
92170,
},
["Великая стойкость"] = {
92172,
},
["Адаптация краба"] = {
92174,
92175,
},
["Calen Humanoid Transform"] = {
92178,
},
["Свинцовая обшивка"] = {
92179,
92184,
92185,
},
["Item - Proc Armor"] = {
92180,
126237,
126534,
},
["Apply Quest Invis Zone 25"] = {
92181,
},
["Detect: Quest Invis Zone 25"] = {
92183,
},
["Ошеломляющая стойкость"] = {
92186,
92187,
1256126,
},
["Мастер клинка"] = {
92199,
92200,
133969,
202628,
202631,
202633,
},
["Force Ride to Blackrock"] = {
92204,
},
["Дуэлянт"] = {
92205,
92207,
92208,
141153,
141751,
},
["Item - Proc Dodge"] = {
92209,
},
["Icicle Targeting"] = {
92210,
},
["Память о бессмертии"] = {
92213,
92357,
},
["Кажущееся бессмертие"] = {
92222,
},
["Создать аберрацию"] = {
92228,
},
["Cosmetic - Yellow Arrow (Mod Aura Vision 1)"] = {
92230,
},
["Призрачный скакун"] = {
92231,
},
["Тектонический сдвиг"] = {
92233,
},
["Item - Proc Dodge Below 35%"] = {
92234,
},
["Наш ответ"] = {
92235,
92355,
},
["Item - Proc Mastery Below 35%"] = {
92236,
92356,
},
["Summon Tarindrella Aura"] = {
92237,
},
["Summon Tarindrella"] = {
92238,
99021,
},
["Tarindrella Guardian Aura"] = {
92239,
},
["Термолента"] = {
92245,
},
["Клич жизни"] = {
92249,
},
["Кристальная буря"] = {
92251,
92265,
92300,
92301,
92305,
92306,
197798,
},
["Сила 90"] = {
92252,
},
["Сила 70"] = {
92253,
},
["Повышенная устойчивость 400"] = {
92254,
},
["Интеллект 90"] = {
92255,
92260,
},
["Интеллект 70"] = {
92256,
92261,
},
["Ловкость 90"] = {
92257,
},
["Ловкость 70"] = {
92258,
},
["Универсальный шлем Пипа для ныряния"] = {
92263,
},
["Item - Collecting Mana"] = {
92272,
},
["Дрызгун"] = {
92276,
},
["Spark"] = {
92279,
},
["Seril's Strikes"] = {
92280,
},
["Summon Statue Stalker"] = {
92281,
},
["Quest Bang"] = {
92282,
96766,
134265,
},
["Flag Night Elf Class Skill Tracker Quest"] = {
92298,
},
["Deathwing's Wall of Fire"] = {
92304,
},
["Group Taunt"] = {
92308,
},
["Deathwing Appears"] = {
92313,
},
["Worshipping Linked"] = {
92314,
},
["Спасательный надувной пони"] = {
92317,
92335,
465122,
465123,
},
["Player Summon Camel Aura"] = {
92323,
},
["Summon Camel"] = {
92324,
},
["Призыв павшего пехотинца"] = {
92336,
},
["Призыв павшего рубаки"] = {
92337,
},
["Summon the Captain"] = {
92338,
},
["Получить семена душащей лозы"] = {
92339,
},
["Мешок семян душащей лозы"] = {
92340,
},
["Summon Cenarius"] = {
92347,
},
["Forcecast Summon Cenarius"] = {
92352,
},
["Forcecast Summon Cyclone"] = {
92354,
},
["Transform Meat"] = {
92365,
},
["Защита Алекстразы"] = {
92367,
},
["Summon Brann"] = {
92368,
},
["The Heart of the Matter Accept"] = {
92369,
},
["Orc Carrying Horde Crate"] = {
92372,
},
["Лучи жизни"] = {
92374,
},
["Cyclone Effect"] = {
92377,
},
["Ride Magma Vehicle"] = {
92378,
92379,
},
["+5k Baradin's Wardens"] = {
92385,
},
["-5k Baradin's Wardens"] = {
92386,
},
["Curing Ivveron"] = {
92388,
},
["Гильдейский паж"] = {
92395,
92396,
},
["Гильдейский глашатай"] = {
92397,
92398,
},
["Феерия жизни"] = {
92402,
},
["Cosmetic - Loot Sparkles (3.00)"] = {
92406,
},
["Tarindrella's Nature Teleport"] = {
92420,
},
["Раскаленная магма"] = {
92424,
92425,
},
["Получить семена леденюки"] = {
92434,
},
["Мешок семян леденюки"] = {
92435,
},
["Magma Trap Throw To Location"] = {
92438,
},
["Посадить леденюку"] = {
92440,
},
["Выстрел леденюки"] = {
92441,
},
["Cenarius Entrance Dummy"] = {
92444,
},
["Forcecast Magma Trap Throw"] = {
92489,
},
["Sonar Pulse Trigger"] = {
92519,
},
["Ysera Transform"] = {
92540,
},
["Звуковая бомба"] = {
92553,
92557,
123021,
123029,
123057,
123065,
128112,
},
["Nightmare Slow"] = {
92559,
},
["Nightmare Aura"] = {
92563,
92565,
92566,
92567,
92568,
},
["Cancel Iverron Mod Aura Vision"] = {
92570,
},
["Призыв жала природы"] = {
92573,
},
["Cannon Dead Fire State"] = {
92574,
},
["Quest - Break Icicle"] = {
92577,
},
["Портал в Андорал"] = {
92580,
92581,
},
["Summon Tortolla"] = {
92582,
},
["Cancel Nightmare Aura"] = {
92583,
},
["Cancel Nightmare Aura (Glubtok)"] = {
92584,
},
["Cancel Nightmare Aura (Helix)"] = {
92585,
},
["Cancel Nightmare Aura (Mechanical)"] = {
92586,
},
["Cancel Nightmare Aura (Ripsnarl)"] = {
92587,
},
["Summon Portal to Andorhal"] = {
92590,
92591,
},
["Forcecast Summon Tortolla"] = {
92592,
},
["Gigantic Splash"] = {
92593,
},
["Start Over"] = {
92595,
243865,
},
["Sonar Aggro"] = {
92599,
},
["Конец кошмара"] = {
92603,
},
["Адреналин"] = {
92604,
93822,
97238,
185997,
235667,
262200,
},
["Создать поганище"] = {
92606,
},
["Destroy Shield"] = {
92607,
138903,
},
["Cancel Nightmare Elixir"] = {
92609,
},
["Котел войны"] = {
92612,
92635,
92643,
92645,
92649,
},
["Summon Enforcer"] = {
92616,
},
["Summon Blood Wizard"] = {
92617,
},
["Summon Shadowguard"] = {
92618,
},
["Удар из тени"] = {
92619,
159796,
206867,
},
["Backslash Targeting"] = {
92620,
},
["Сумеречный огненная стрела"] = {
92621,
},
["Смертоносные клинки"] = {
92622,
},
["Life Savings: Last Chance Yacht Boarding Mortar - Cover"] = {
92629,
},
["Last Chance Yacht Boarding Mortar"] = {
92633,
},
["Великий котел войны"] = {
92652,
92654,
92688,
92712,
},
["Player Summon Gyrocopter Aura"] = {
92675,
93052,
},
["Несносность"] = {
92677,
},
["Abandon Vehicle"] = {
92678,
116559,
159424,
161563,
165117,
182693,
},
["Эликсир битвы"] = {
92679,
},
["Исследователь"] = {
92682,
},
["Что за напасть!"] = {
92685,
},
["Full Ride Credit"] = {
92686,
},
["Вспышка гнева"] = {
92700,
99362,
103953,
103955,
155221,
155222,
155520,
162275,
185733,
185734,
195388,
195392,
195394,
241590,
241591,
241592,
248330,
281936,
281940,
328910,
328929,
354049,
354223,
355432,
356004,
364002,
364010,
364639,
364641,
365646,
386477,
386478,
390781,
390782,
422964,
422970,
1214254,
1225227,
1259020,
1276165,
},
["Everything But the Kitchen Sink: Storm Hammer Toss"] = {
92705,
},
["Summon Imp Portal"] = {
92707,
},
["Summon Imp Missile"] = {
92708,
92709,
},
["Sky Mine Visual"] = {
92710,
},
["Развеивающий бег"] = {
92711,
},
["Наделение Тьмой"] = {
92716,
92749,
},
["Tentacle One"] = {
92718,
},
["Tentacle Two"] = {
92719,
},
["Губительные нечистоты"] = {
92720,
92724,
92732,
92737,
92741,
},
["Обстрел всякой всячиной"] = {
92733,
92742,
92743,
92744,
92745,
},
["Взрывчатые вещества"] = {
92734,
},
["Поглощающий мрак"] = {
92754,
92787,
443831,
443833,
443842,
445980,
451409,
451411,
451412,
},
["Создать надзирателя Штилльца"] = {
92767,
},
["Заложить бомбу Рикет"] = {
92786,
},
["Churning Dirt"] = {
92788,
},
["Взрыв кристаллического образования"] = {
92789,
},
["Summon Alabster Crystal"] = {
92791,
},
["Темный туман"] = {
92792,
102054,
126433,
126443,
358101,
358102,
358103,
358104,
},
["Психхопушка"] = {
92793,
},
["Обмен душ"] = {
92795,
399680,
},
["Сбор данных: искусность"] = {
92806,
92807,
92808,
92809,
92810,
92811,
92812,
},
["Jolt Aura"] = {
92813,
},
["Сотрясающая молния"] = {
92814,
},
["Flame Breath"] = {
92815,
},
["Создать батарею"] = {
92816,
},
["Summon Celestite Crystal"] = {
92817,
},
["Summon Amethyst Crystal"] = {
92818,
},
["Summon Garnet Crystal"] = {
92819,
},
["Bomb Tick Sound"] = {
92825,
},
["Выпить из черной бутылки"] = {
92828,
},
["Throw Black Bottle"] = {
92831,
92837,
},
["Quest Invis 23"] = {
92836,
},
["Everything But the Kitchen Sink: NPC Fire Stuff - Food Container"] = {
92845,
},
["Everything But the Kitchen Sink: NPC Fire Stuff - Fuelcell"] = {
92846,
},
["Everything But the Kitchen Sink: NPC Fire Stuff - Kaja'Cola Can"] = {
92847,
},
["Everything But the Kitchen Sink: NPC Fire Stuff - Pool Pony"] = {
92848,
},
["Everything But the Kitchen Sink: NPC Fire Stuff - Tire"] = {
92849,
},
["Сумеречное иссечение"] = {
92851,
92852,
},
["Поставить обелиск"] = {
92862,
93023,
93024,
93030,
},
["Обелиск"] = {
92871,
1252098,
1252633,
},
["Морская баллада"] = {
92895,
},
["Crazy Goggles"] = {
92906,
},
["Ping Brann"] = {
92911,
},
["Slime Imbued"] = {
92917,
},
["Завершающий удар"] = {
92918,
409931,
},
["Summon Vermillion Vanguard"] = {
92932,
},
["Порочный выпад"] = {
92933,
},
["Лютый тычок"] = {
92935,
},
["Pebble Escort Credit"] = {
92936,
},
["Закоснелость"] = {
92937,
},
["Выпал рапирой"] = {
92945,
},
["Мутаген"] = {
92964,
93049,
176469,
176504,
178095,
178109,
},
["Ping Brann 02"] = {
92992,
},
["Health Trigger"] = {
93006,
},
["Разрушающий разрыв"] = {
93019,
},
["Lightning Impact State"] = {
93021,
},
["Place Obelisks"] = {
93025,
},
["Halls of Origination Completion Event"] = {
93026,
},
["Teleport Players"] = {
93027,
286090,
286114,
297567,
},
["Summon Twilight Sentry"] = {
93029,
93034,
93035,
},
["Сумеречное терзание"] = {
93044,
},
["Миазмы отчаяния"] = {
93045,
},
["Дыхание чумы"] = {
93050,
},
["Turn into Invisible Camera"] = {
93066,
},
["Get Our Boys Back Dummy"] = {
93072,
},
["Воды Элуны"] = {
93073,
},
["Мощь земельников"] = {
93074,
},
["Шепот джинна"] = {
93075,
},
["Секреты тол'виров"] = {
93076,
},
["Строительный план"] = {
93077,
},
["Мщение Громового Молота"] = {
93078,
},
["Стратегический план дворфов Черного Железа"] = {
93080,
},
["Launch Quest Aura"] = {
93081,
93216,
97328,
111623,
281530,
281531,
285139,
349791,
},
["Общая слабость"] = {
93082,
},
["Burgy Blackheart's Pirate Hat"] = {
93083,
},
["Тоннель в Тенегорн"] = {
93084,
93087,
},
["Тоннель в Жилой квартал"] = {
93085,
93088,
},
["Туннель к входу"] = {
93086,
93089,
},
["Tied to a Chair"] = {
93090,
},
["Милая фуражечка Углика Черносерда"] = {
93095,
},
["Обновленная жизнь"] = {
93097,
345497,
},
["Создать удобрение"] = {
93100,
93102,
},
["Fertilizer"] = {
93101,
},
["Ярость джуджу"] = {
93157,
},
["Мороз джуджу"] = {
93164,
},
["Документы Сумеречного Молота"] = {
93167,
},
["Cosmetic - Stun Permanent (Freeze Anim - other)"] = {
93199,
110550,
},
["Объятия света"] = {
93215,
95216,
239646,
247237,
253111,
253216,
412791,
452693,
1304508,
1304524,
1304525,
1304526,
1304529,
},
["Война с ветряными мельницами"] = {
93224,
93225,
},
["Последнее прости"] = {
93229,
},
["Bucket Head"] = {
93230,
},
["Kick Impact"] = {
93235,
},
["Dormus Hold Camels Anim"] = {
93237,
},
["Leaking Guts"] = {
93244,
},
["Рог предателя"] = {
93248,
},
["Верблюжий удар"] = {
93249,
93252,
},
["Создать обелиск"] = {
93253,
},
["Completion Event - Alliance"] = {
93268,
},
["Гнев Дормуса"] = {
93269,
},
["Hunter Pet Exotic Marker (DND)"] = {
93273,
},
["Summon Taylor"] = {
93274,
125942,
130522,
150556,
},
["Ping Gilnean Crow"] = {
93275,
},
["Огненные доспехи"] = {
93276,
},
["Summon Nazgrim"] = {
93300,
102498,
102948,
102954,
105974,
106181,
106192,
106409,
119719,
125717,
131468,
131592,
},
["Completion Event - Horde"] = {
93302,
},
["Улетучивание"] = {
93306,
},
["Fargo Flintlocke Quest Invis A"] = {
93307,
},
["Fargo Flintlocke Quest Invis B"] = {
93308,
},
["Flintlocke in Harbor A (Prelude)"] = {
93309,
},
["Flintlocke in Harbor B (Seaplane)"] = {
93310,
},
["Anim Kit - Injured Orc"] = {
93314,
},
["Summon Spiked Tentacle Trigger"] = {
93315,
},
["Summon Spiked Tentacle"] = {
93316,
93317,
},
["Summon Flintlocke's Seaplane"] = {
93320,
},
["Summon Gyrocopter Exit Taxi"] = {
93323,
},
["Cosmetic - Stand Variation 1"] = {
93324,
},
["Песчаниковый дракон"] = {
93326,
},
["Погребение"] = {
93327,
218142,
232238,
267702,
267707,
271555,
271556,
271569,
311069,
311080,
331225,
395798,
},
["Фиал песков"] = {
93328,
},
["Bear Roar"] = {
93330,
},
["Морозный вихрь"] = {
93331,
93340,
},
["Ледяной покров"] = {
93335,
207126,
209304,
388716,
388717,
388858,
388920,
388949,
390306,
},
["Аура возгорания"] = {
93336,
},
["Защитник рамкахенов"] = {
93337,
},
["Swagger Walk"] = {
93338,
},
["Защитник Служителей Земли"] = {
93339,
},
["Защитник Стражей Хиджала"] = {
93341,
},
["Zuni Lvl 1 Trigger Aura"] = {
93342,
},
["After-Market Burners"] = {
93346,
},
["Защитник Теразан"] = {
93347,
},
["Огненный ответный удар"] = {
93352,
},
["Open Tesseract Effect"] = {
93361,
},
["Защитник Громового Молота"] = {
93368,
},
["Tesseract Arc"] = {
93369,
},
["Blackout Timing Aura"] = {
93374,
},
["Управление демоном"] = {
93375,
93376,
119898,
},
["Сумеречный пробой"] = {
93377,
93378,
93379,
},
["Морозное прикосновение"] = {
93381,
},
["Teleport to New Twilight Highlands Start"] = {
93390,
},
["Запечатывание портала"] = {
93392,
},
["Crashed Seaplane FX"] = {
93393,
},
["Closed Tesseract Effect"] = {
93394,
},
["[DND] Love Heart - Generic"] = {
93397,
389296,
},
["Teleport Away"] = {
93416,
},
["Образец добродетели"] = {
93417,
93418,
},
["Update Zone Auras"] = {
93425,
118854,
245418,
259321,
269632,
305124,
306576,
309742,
309743,
344330,
344479,
},
["Umbranse Arc"] = {
93427,
},
["Состояние Умбранса"] = {
93429,
},
["Eclipse Visual (Solar)"] = {
93430,
},
["Eclipse Visual (Lunar)"] = {
93431,
},
["Атака из-под земли"] = {
93433,
95711,
95714,
361873,
},
["Дворфийские детские носочки"] = {
93440,
},
["Ожерелье с подвеской Элуны"] = {
93441,
},
["Осколок окаменевшего дерева"] = {
93442,
},
["Странный бархатистый червь"] = {
93443,
},
["Изысканный обеденный прибор Кровавого Скальпа"] = {
93444,
},
["Возвращение к Хале"] = {
93445,
},
["Raise Undead"] = {
93446,
},
["Summon Risen Dead"] = {
93447,
},
["Given Right Click Instruction"] = {
93450,
},
["Offhand Book Visual"] = {
93451,
},
["Carcass Collection: Create Carcass"] = {
93455,
},
["Risen Dead Transform"] = {
93460,
},
["Разрушитель XXS-002 Ландро"] = {
93461,
93624,
},
["Cosmetic - Shoot Bow"] = {
93465,
166682,
205562,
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
["Отложенная расправа"] = {
93468,
93706,
96988,
97145,
254222,
},
["Sandstorm"] = {
93470,
},
["Cosmetic - Shoot"] = {
93474,
168050,
},
["Противопехотная пушка"] = {
93478,
},
["Фиал яда"] = {
93486,
93487,
169174,
169175,
177932,
177935,
404903,
},
["Водоросли"] = {
93490,
93491,
192483,
217128,
},
["Кильватер"] = {
93494,
93495,
},
["Cosmetic - Throw Axe"] = {
93496,
},
["Лопающиеся пузыри"] = {
93497,
93498,
},
["Обузданное пламя"] = {
93499,
93539,
},
["Бегство по морю"] = {
93502,
93504,
},
["Eoin's Keg"] = {
93503,
},
["Сотворение ледяной смеси"] = {
93505,
},
["Пистолетный обстрел"] = {
93520,
93557,
93558,
93564,
93566,
96343,
96344,
96345,
219848,
219849,
219990,
},
["Cannon Camera"] = {
93522,
},
["Summon Possessed Moore Gryphon"] = {
93523,
},
["Багровый сокрушитель"] = {
93524,
},
["Бросок кристалла"] = {
93525,
93526,
193128,
219162,
335398,
408541,
408542,
408550,
},
["Багровое землетрясение"] = {
93528,
93529,
},
["Алый заряд"] = {
93531,
305214,
},
["Глинистое лезвие"] = {
93540,
},
["Глинистый щит"] = {
93541,
},
["Ледяной разлом"] = {
93548,
93549,
93552,
330953,
330954,
330956,
341854,
1287337,
1287343,
1287347,
1287351,
1306285,
},
["Ярость сумеречных драконов"] = {
93554,
},
["Forcecast Cannon Camera"] = {
93555,
},
["Каменная мантия"] = {
93561,
94965,
},
["Создание таинственного токсина"] = {
93562,
93563,
93695,
},
["Взрыв механизма"] = {
93569,
},
["Токсичный коагулянт"] = {
93572,
93599,
93617,
},
["Toxic Catalyst"] = {
93573,
93594,
93607,
},
["Гнев песков"] = {
93574,
93575,
93576,
94941,
94946,
},
["Summon Frost Instruction Bunny"] = {
93577,
},
["Пески времени"] = {
93578,
93579,
105215,
177570,
225124,
225720,
229333,
229457,
246822,
246874,
373770,
373771,
373921,
374224,
374228,
374334,
374844,
374845,
374847,
395153,
413525,
1247642,
1247667,
1247668,
1247699,
1254697,
},
["Punting Season: Turtled Anim Kit"] = {
93588,
},
["Punting Season: Summon Punted Turtle"] = {
93591,
},
["Армагедиллон"] = {
93592,
93595,
93596,
},
["Отпустить черепашку"] = {
93593,
},
["Pistols Visual Passive"] = {
93597,
},
["Удар шипами"] = {
93598,
},
["Сворачивание"] = {
93600,
},
["Summon Fire Instruction Bunny"] = {
93601,
},
["Summon Shadow Instruction Bunny"] = {
93602,
},
["Summon Arcane Instruction Bunny"] = {
93603,
},
["Столкнуть черепашку"] = {
93604,
},
["Мощная ударная волна"] = {
93610,
93760,
148810,
148815,
314191,
314193,
340134,
},
["Черное дыхание"] = {
93611,
93612,
94633,
94635,
},
["Зачаровывающий взгляд"] = {
93620,
94662,
94663,
94664,
94682,
96137,
},
["Пятнистый дракон"] = {
93623,
},
["Проклятые пули"] = {
93629,
},
["Мрачный костер"] = {
93636,
},
["Кор'кронский уничтожитель"] = {
93644,
},
["Ride Sullah's Caravan"] = {
93649,
},
["Свадебный марш"] = {
93653,
93715,
},
["Зарубцевавшаяся гнилая плоть"] = {
93654,
},
["Окончательное загустение"] = {
93660,
},
["Two Tents Completion Event"] = {
93684,
},
["Пагубный удар"] = {
93685,
183209,
416341,
431491,
},
["Токсичный катализатор"] = {
93689,
},
["Щит вероломства"] = {
93693,
93722,
196186,
196187,
},
["Generic Quest Invisibility 29 (Vehicle)"] = {
93696,
},
["Создание ядовитой смеси"] = {
93697,
},
["Призыв кровожадных вурдалаков"] = {
93707,
93709,
93714,
93727,
},
["Нестерпимая боль"] = {
93720,
100865,
101221,
101257,
101258,
104876,
250096,
265148,
273045,
329181,
329183,
335372,
345010,
361689,
365126,
367670,
},
["Shredder Round, NPC"] = {
93724,
},
["Destroyer Round, NPC"] = {
93725,
},
["Teleport to Blasted Lands"] = {
93726,
93733,
},
["Расшвыривающий топот"] = {
93738,
},
["Мистер Козявс"] = {
93739,
93748,
},
["Вяленая оленина"] = {
93741,
},
["Рунический свиток мощи"] = {
93743,
},
["Прыжок мистера Козявса"] = {
93746,
},
["Слава Чурбана"] = {
93749,
},
["Explosive Sheep State"] = {
93751,
},
["Клетка Суллы для пигмеев"] = {
93753,
},
["Небесный коготь"] = {
93756,
300747,
},
["Обличие темного архангела"] = {
93757,
93766,
},
["Верблюжья упряжь"] = {
93759,
},
["Кулак Чо'Галла"] = {
93764,
},
["Удар по земле"] = {
93767,
93768,
133238,
142640,
150770,
150790,
150793,
150794,
155294,
160432,
162675,
166977,
170905,
173587,
173588,
176186,
176187,
176615,
177605,
178623,
193056,
193088,
193093,
200776,
208689,
212723,
217326,
218793,
218794,
218795,
220396,
221126,
221127,
224665,
226423,
244986,
244987,
247914,
252617,
265966,
270527,
295985,
295988,
298531,
298534,
303202,
309674,
310617,
314326,
320028,
320408,
320409,
320530,
320531,
320544,
335549,
361211,
373637,
377583,
377584,
377586,
378039,
378047,
394777,
425107,
425974,
449295,
449300,
449308,
449317,
460102,
1215102,
1215103,
1234586,
1245778,
1315268,
},
["Приманка для гиены"] = {
93770,
},
["Выравнивание размера"] = {
93773,
},
["Обращение к морозу"] = {
93780,
93781,
93782,
},
["Сотворение волшебной кружки"] = {
93785,
},
["Обращение к воздуху"] = {
93786,
93787,
93788,
},
["Обращение к земле"] = {
93789,
93790,
93792,
},
["Пушинка"] = {
93791,
446435,
},
["Волшебная кружка"] = {
93793,
},
["Благословенный мед"] = {
93794,
},
["Чемпион Штормграда"] = {
93795,
},
["Заклятье тьмы"] = {
93796,
93797,
93798,
},
["Барабаны клана Драконьей Пасти"] = {
93800,
},
["Summon Explosion Bunny 11"] = {
94182,
},
["Трубящий рог Громового Молота"] = {
93801,
},
["Выбивающее из седла нападение"] = {
93802,
},
["Stone Dragon Dismount Me Ping"] = {
93803,
},
["Stone Drake Dismount Me Ping Aura"] = {
93804,
},
["Чемпион Стальгорна"] = {
93805,
},
["Чемпион Дарнаса"] = {
93806,
},
["Радужный генератор"] = {
93809,
95224,
203534,
219585,
1280276,
},
["Катастрофа"] = {
93810,
93812,
124845,
143491,
143493,
143544,
241611,
300076,
356624,
356649,
361682,
361683,
361684,
361688,
361693,
361852,
361854,
365070,
365071,
372290,
372299,
385572,
387897,
412822,
412823,
412824,
412825,
412826,
412827,
419229,
419230,
419231,
419232,
1234556,
1234561,
1235770,
1235771,
1236163,
1236164,
1242496,
1253769,
1255662,
1255663,
1256667,
1256676,
1258021,
1258039,
1273068,
},
["Чемпион Экзодара"] = {
93811,
},
["Маленький огнежук"] = {
93813,
},
["Пузырьки"] = {
93815,
168922,
390302,
411145,
411168,
411169,
411568,
411569,
421484,
452485,
463209,
463233,
},
["Защитник Гилнеаса"] = {
93816,
},
["Улитка Шустрень"] = {
93817,
},
["Лиззи"] = {
93818,
},
["Чемпион Гномрегана"] = {
93821,
},
["Поющий подсолнух"] = {
93823,
},
["Чемпион Оргриммара"] = {
93825,
},
["Защитник Черного Копья"] = {
93827,
},
["Чемпион Луносвета"] = {
93828,
},
["Защитник картеля Трюмных Вод"] = {
93830,
},
["Благословение Чо'Галла"] = {
93835,
94491,
},
["Зачарованный фонарь"] = {
93836,
93841,
},
["Волшебная лампа"] = {
93837,
93843,
333923,
},
["Элементиевая жеода"] = {
93838,
},
["Расплющить грибы"] = {
93839,
},
["Растоптать грибы"] = {
93840,
},
["Осмеять грибы"] = {
93842,
},
["Нечистое могущество"] = {
93844,
},
["Высмеять грибы"] = {
93845,
},
["Накричать на грибы"] = {
93846,
},
["Сбежать от грибов"] = {
93847,
},
["Напасть на грибы"] = {
93848,
},
["Попрыгать на грибах"] = {
93849,
},
["Взорвать грибы"] = {
93850,
},
["Раздавить грибы"] = {
93851,
},
["Слово бесчестия"] = {
93852,
},
["Cosmetic - Multicolor Ghost Aura"] = {
93853,
},
["Призыв духа воргена"] = {
93857,
1217421,
},
["Summon Spirit of Odo the Blindwatcher"] = {
93858,
93859,
93860,
93864,
},
["Update Zone Auras and Phase Shift"] = {
93862,
105318,
108387,
120004,
129394,
},
["DGK String Placeholder"] = {
93865,
93866,
93867,
93868,
93869,
93870,
93871,
93872,
93873,
93874,
93875,
93876,
93877,
93878,
93879,
93880,
93881,
93882,
93883,
93884,
93885,
93886,
93887,
93888,
93889,
93890,
93891,
93892,
93893,
93894,
},
["Summon Spirit of Wolf Master Nandos"] = {
93895,
93896,
93897,
93899,
},
["AODR: Teleport to Morgan's Vigil"] = {
93898,
},
["AODR: Teleport to Flame Crest"] = {
93900,
},
["AODR: Teleport Back Master"] = {
93901,
},
["AODR: Force Teleport Back"] = {
93902,
},
["Dummy Self"] = {
93903,
93904,
93905,
93906,
93907,
93908,
93909,
93910,
93911,
93912,
93913,
93915,
93916,
93917,
93918,
93919,
163887,
182735,
187439,
294870,
},
["Призрачный наскок"] = {
93914,
},
["Summon Spirit of Razorclaw the Butcher"] = {
93921,
93922,
93923,
93924,
},
["Summon Spirit of Rethilgore"] = {
93925,
93926,
93927,
93929,
},
["Призрачное опустошение"] = {
93928,
93930,
},
["Глоток войны"] = {
93935,
},
["Ignition Completion Aura"] = {
93939,
},
["Teleport Player to Harrison"] = {
93943,
},
["Reverse Cast Ride S2 (DEMON CREATOR)"] = {
93945,
101335,
},
["Quill State"] = {
93946,
},
["Ослепляющие тени"] = {
93952,
},
["Пелена проклятья"] = {
93956,
},
["Пускание корней"] = {
93960,
106649,
106741,
106822,
110521,
112080,
149633,
194215,
265650,
281509,
355868,
},
["Zombie Growl"] = {
93961,
},
["Ghoul Growl"] = {
93962,
},
["Abomination Growl"] = {
93963,
},
["Boss Growl"] = {
93965,
},
["Super Zombie Growl"] = {
93966,
},
["Солнечный свет"] = {
93968,
},
["Lawnmower Startup Sound (DND)"] = {
93969,
},
["Sunflower (DND)"] = {
93971,
},
["Singing Sunflower (DND)"] = {
93972,
},
["Summon Schnottz"] = {
93979,
94395,
},
["Summon Menacing Emissary 00"] = {
93980,
},
["Summon Menacing Emissary 01"] = {
93981,
94333,
},
["Firing Squad Initialize"] = {
93984,
},
["Лобовая атака"] = {
93985,
106839,
142657,
221514,
259478,
292596,
292598,
292599,
314330,
},
["Update Phase DEMON CREATOR"] = {
93997,
},
["Ping All Actors"] = {
93999,
97412,
97666,
97931,
98155,
102785,
},
["Dragon Smoke"] = {
94004,
},
["Dragon Transform"] = {
94005,
},
["Dragon Transform Aura"] = {
94008,
94094,
},
["Отдых"] = {
94019,
103959,
126364,
129985,
143484,
260861,
299902,
384058,
387379,
421448,
427525,
427560,
427679,
430202,
1224911,
1273314,
1283251,
1285174,
1285583,
1298312,
},
["Summon Harrison Swing Vehicle"] = {
94023,
},
["Reverse Cast Ride Seat 1 (CURRENT TARGET)"] = {
94024,
325860,
},
["Highlight (DND)"] = {
94025,
},
["Неактивность"] = {
94028,
138089,
139352,
139752,
139767,
139769,
},
["Beehive State"] = {
94029,
},
["Rocknut Highlight (DND)"] = {
94030,
},
["Summon Schnottz Knockback Vehicle"] = {
94031,
},
["Sunflower Highlight (DND)"] = {
94032,
},
["Quest Kill Credit (DND)"] = {
94033,
94035,
94036,
94040,
125192,
125253,
127427,
127428,
127429,
127430,
127431,
127432,
127453,
127472,
140169,
176806,
176814,
176815,
176816,
176817,
176818,
176819,
176820,
},
["Бросить ружье Шнотца"] = {
94039,
},
["Lady Lala's Vestaments"] = {
94048,
},
["Security Alert Initialize"] = {
94054,
},
["Player Summon Scene"] = {
94057,
94135,
94196,
94240,
94280,
94543,
94595,
98097,
102838,
},
["Summon Camera Target Bunny"] = {
94059,
94143,
94192,
},
["Summon Overseer"] = {
94060,
},
["Mod Aura Vision, Quest Zone-Specific 02"] = {
94062,
},
["Security Alert Phase Aura"] = {
94063,
},
["Bees!"] = {
94064,
},
["Reverse Cast Ride S4 (DEMON CREATOR)"] = {
94065,
98816,
},
["Смертик"] = {
94070,
},
["Summon Elite 01"] = {
94071,
},
["Player Summon Scene 02"] = {
94072,
102849,
},
["Ping Myzerian"] = {
94076,
},
["Summon Myzerian"] = {
94080,
94153,
},
["Stay Chill Achievement Credit"] = {
94119,
},
["Sharpbeak Taxi - Jintha'Alor to Camp"] = {
94120,
},
["Hittin Ya (15 Seconds)"] = {
94131,
94132,
243593,
},
["Obelisk Explosion Initialize"] = {
94133,
},
["Shoot [TXT - Do not localize]"] = {
94142,
},
["Achievement Fail"] = {
94148,
},
["Summon Twilight Fiend Summon"] = {
94149,
},
["Summon Twilight Fiend Periodic Trigger"] = {
94150,
},
["Camera Shake - Demon Creator"] = {
94157,
},
["Защитник клана Драконьей Пасти"] = {
94158,
},
["Фляга текущей воды"] = {
94160,
94162,
},
["Cancel Doomsday Messenger"] = {
94161,
},
["Create Elemental Fire for the Soul"] = {
94163,
},
["Create What Does the End..."] = {
94164,
},
["Create Finding Security and Comfort..."] = {
94166,
},
["Force Cast Create Elemental Fire for the Soul"] = {
94167,
},
["Force Cast Create What Does the End..."] = {
94168,
},
["Force Cast Create Finding Security and Comfort..."] = {
94169,
},
["Grab Neptulon"] = {
94170,
94171,
},
["Explosion (Fire) (Enormous)"] = {
94174,
},
["Summon Explosion Bunny 07"] = {
94178,
},
["Summon Explosion Bunny 08"] = {
94179,
},
["Summon Explosion Bunny 09"] = {
94180,
},
["Summon Explosion Bunny 10"] = {
94181,
},
["Quest Invisibility Detection 23 SPECIAL"] = {
94184,
},
["Cancel See Invis 23"] = {
94185,
},
["Teleport to Arthas"] = {
94187,
},
["Schnottz So Fast Initialize"] = {
94188,
},
["Krazzworks Ground Blackout"] = {
94191,
},
["Summon Zeppelin Camera Bunny"] = {
94193,
},
["Summon Reprisal Zeppelin"] = {
94194,
},
["Reprisal Zeppelin Aura Timer"] = {
94195,
},
["Zeppelin Visual Aura"] = {
94197,
},
["Призыв призрака волка"] = {
94199,
},
["Player Summon Scene 01"] = {
94202,
},
["Aerie Determination"] = {
94203,
},
["Lunge Animation [INTERNAL ONLY]"] = {
94204,
},
["Attack Animation [INTERNAL ONLY][Loud]"] = {
94205,
},
["Twilight Skies: Engine Startup Sound"] = {
94206,
},
["Emote State: Fall"] = {
94208,
},
["Twilight Skies: Engine Loop Sound"] = {
94209,
},
["Twilight Skies: Engine Loop Sound - Zep 2"] = {
94212,
},
["Twilight Skies: Engine Loop Sound - Zep 3"] = {
94213,
},
["Grow"] = {
94214,
120782,
},
["Place Swoop Egg"] = {
94215,
},
["Cancel Wedding Auras"] = {
94216,
},
["Twilight Skies: Main Squadron Loop Sound"] = {
94217,
},
["Ранцевый огнемет Грита"] = {
94218,
},
["Twilight Skies: Main Squadron Veer Away Sound"] = {
94219,
},
["Twilight Skies: Left Squadron Loop Sound"] = {
94220,
},
["Twilight Skies: Right Squadron Loop Sound"] = {
94221,
},
["Generic Quest Invisibility 26"] = {
94222,
},
["Generic Quest Invisibility 25"] = {
94223,
},
["Generic Quest Invisibility 24"] = {
94224,
},
["Twilight Skies: Zep Ambient Loop Sound"] = {
94225,
},
["See Quest Invis 26"] = {
94226,
115449,
},
["See Quest Invis 27"] = {
94227,
115448,
123317,
},
["See Quest Invis 28"] = {
94228,
115447,
},
["See Calen at Circle of Life [INTERNAL ONLY]"] = {
94231,
},
["Summon Calen [INTERNAL ONLY]"] = {
94232,
94327,
95196,
},
["Summon Possessed Firebeard Gryphon, Boss Exit"] = {
94234,
},
["Forcecast Servias Windterror Exit"] = {
94235,
},
["Sentinel's Game: Bunny Beam"] = {
94236,
},
["Do It By Hand Initialize"] = {
94237,
},
["Charged Stormhammer Boss Emote"] = {
94241,
},
["Summon Camera Target"] = {
94242,
101900,
110989,
111188,
111257,
},
["Summon Clone"] = {
94243,
94273,
94537,
94573,
97244,
97631,
},
["Summon Funeral Event Camera [INTERNAL]"] = {
94244,
},
["Gilneas Funeral Custom Ride [INTERNAL]"] = {
94245,
},
["Summon Genn [INTERNAL]"] = {
94246,
},
["Forcecast Summon Genn [INTERNAL]"] = {
94247,
},
["See Invis 25"] = {
94248,
97039,
97041,
109242,
109249,
},
["Gilneas Funeral Camera Channel - LAB [INTERNAL]"] = {
94251,
},
["Summon Crowley [INTERNAL]"] = {
94252,
},
["Forcecast Summon Crowley [INTERNAL]"] = {
94253,
},
["Summon Lorna [INTERNAL]"] = {
94254,
},
["Forcecast Summon Lorna [INTERNAL]"] = {
94255,
},
["Summon Clone [INTERNAL]"] = {
94256,
},
["Forcecast Summon Clone [INTERNAL]"] = {
94257,
},
["Small Threat Towards Ambushers"] = {
94258,
},
["Funeral Exit Spell [INTERNAL]"] = {
94260,
},
["Summon Sun's Radiance [INTERNAL]"] = {
94261,
},
["Summon Cinematic Fight [INTERNAL ONLY]"] = {
94263,
},
["Altar of Shadow State"] = {
94265,
},
["Vile Fin Guardian Aura"] = {
94266,
},
["Temple of Uldum Initialize"] = {
94267,
},
["Twilight Skies: Engine Out-of-Control Start Sound"] = {
94268,
},
["Altar of Air State"] = {
94269,
},
["Altar of Flame State"] = {
94271,
},
["Altar of Frost State"] = {
94272,
},
["Twilight Skies: Explosion Sound"] = {
94274,
},
["Altar of Earth State"] = {
94275,
},
["Twilight Skies: Engine Out-of-Control Loop Sound"] = {
94277,
},
["Twilight Skies: Klaxon Loop Sound"] = {
94278,
},
["Teleport Camera 02"] = {
94287,
},
["Защитник добра"] = {
94289,
},
["Twilight Skies: Dragon Attack Sound"] = {
94290,
},
["Teleport Actor"] = {
94291,
},
["Twilight Skies: Deathwing Aggro Sound"] = {
94292,
},
["Изменение облика"] = {
94293,
97709,
100937,
},
["Shadow Port"] = {
94294,
},
["Summon Camera Target Bunny [INTERNAL ONLY]"] = {
94295,
},
["Frost Port"] = {
94296,
},
["Air Port"] = {
94298,
},
["Fire Port"] = {
94299,
},
["Earth Port"] = {
94300,
},
["Teleport to Cutscene [INTERNAL ONLY]"] = {
94301,
},
["See Coffer and Schnottz"] = {
94304,
},
["Absorb Essence <DND>"] = {
94306,
95792,
},
["Twilight Skies: Dragon Attacks Zeppelin Sound"] = {
94308,
},
["Twilight Skies: Dragon Attacks Zeppelin Breath Sound"] = {
94309,
},
["Golden Orb Visual"] = {
94316,
},
["Create Slitherblade Charm"] = {
94325,
},
["Create Slitherblade Trident"] = {
94326,
},
["Coffer Sparkle, Large"] = {
94329,
},
["Coffer Sparkle"] = {
94330,
},
["Summon Schnottz Balloon"] = {
94332,
},
["Summon Menacing Emissary 02"] = {
94334,
},
["Deathwing Aflame [INTERNAL ONLY]"] = {
94341,
},
["Summon Alexstrasza [INTERNAL ONLY]"] = {
94344,
95195,
},
["Forcecast Phase Shift 2: Intro Cave, Self"] = {
94346,
},
["Cancel Spirit Vision, Self"] = {
94347,
},
["Mirror Image Aura [INTERNAL ONLY]"] = {
94348,
},
["Summon Drake Double [INTERNAL ONLY]"] = {
94350,
},
["Summon Player Stunt Double [INTERNAL ONLY]"] = {
94351,
95198,
},
["Summon Brann Bunny"] = {
94352,
},
["Ride Vehicle - Wellson Boat Quest"] = {
94354,
},
["Creature Sparkles (Bigger)"] = {
94357,
},
["Trogg Kill Credit"] = {
94359,
},
["Twilight Minion Kill Credit"] = {
94360,
},
["Forcecast Trogg Kill Credit"] = {
94361,
},
["Summon Alexstrasza Voice Bubble [INTERNAL ONLY]"] = {
94362,
},
["Summon Cofffer Bunny"] = {
94363,
},
["Forcecast Twilight Minion Kill Credit"] = {
94364,
},
["<INTERNAL>Unlimited Potential: Cage"] = {
94365,
},
["<INTERNAL>Unlimited Potential: Boss Whisper to Tap List"] = {
94367,
},
["Banish State Large Yellow"] = {
94368,
},
["Coffer of Promise Beam"] = {
94392,
},
["Fade to Black - DGK [INTERNAL ONLY]"] = {
94394,
},
["<INTERNAL>Put it On: Reverse Cast Ride"] = {
94397,
},
["Creator Summon Schnottz"] = {
94398,
},
["Призыв дренея"] = {
94400,
},
["<INTERNAL>Skullcrusher the Mountain: Reverse Cast Ride"] = {
94422,
},
["Cosmetic - White Smoke"] = {
94423,
122100,
},
["Banish State Small Yellow"] = {
94424,
94602,
},
["<INTERNAL>Skullcrusher the Mountain: Fade to Black"] = {
94425,
},
["Coffer Beam Death"] = {
94426,
},
["Обуздание верблюда"] = {
94428,
},
["Wild Camel Master Script"] = {
94429,
},
["Пойманный дикий верблюд"] = {
94431,
94435,
94437,
},
["Captured Wild Camel"] = {
94432,
94436,
94438,
},
["Schnottz to Skeleton Transform"] = {
94433,
},
["Brann Transform"] = {
94434,
},
["Update Phase Shift (Current Target) and Zone Aura (Demon Creator)"] = {
94440,
},
["Twilight Speech Linked Aura [INTERNAL]"] = {
94441,
},
["Портал на боевой корабль"] = {
94442,
},
["Arrival of the Naaru - summon naaru"] = {
94443,
},
["Arrival of the Naaru - summon visual"] = {
94444,
},
["Призыв полководца Крогга"] = {
94446,
},
["Deathwing Massive Crash [INTERNAL ONLY]"] = {
94448,
},
["Create Tablets of Earth"] = {
94449,
},
["Force Cast Create Tablets of Earth"] = {
94450,
},
["Create Tablets of Fire"] = {
94451,
},
["Force Cast Create Tablets of Fire"] = {
94452,
},
["Призыв Матиаса Шоу"] = {
94461,
},
["Чемпион Подгорода"] = {
94462,
},
["Чемпион Громового Утеса"] = {
94463,
},
["Force Cast Inspect Waiting Citizen"] = {
94464,
},
["Brew Barrel Aura Canceller"] = {
94465,
},
["Stun-Kneel (Skullcrusher)"] = {
94469,
},
["Replace Recruit's Robe"] = {
94470,
},
["Life Blast [INTERNAL ONLY]"] = {
94471,
},
["Мертвое щупальце"] = {
94479,
},
["See Alexstrasza at Grim Batol [INTERNAL ONLY]"] = {
94480,
},
["Ulthok VO"] = {
94481,
94483,
94484,
},
["I am a Worgen Minecart [INTERNAL ONLY]"] = {
94489,
},
["Ride Vehicle: Tentacle of Iso'rath"] = {
94496,
},
["Destroy Recruit's Robe"] = {
94497,
},
["Forcecast Iso'rath Tentacle Grab"] = {
94498,
},
["Iso'rath Tentacle Exit Path"] = {
94499,
},
["Forcecast Iso'rath Tentacle Exit"] = {
94500,
},
["Summon Wildhammer Horn"] = {
94502,
},
["Coffer Activation Visual"] = {
94503,
},
["Play Gilneas Finale C [INTERNAL]"] = {
94504,
},
["Play Gilneas Finale D [INTERNAL]"] = {
94505,
},
["Play Gilneas Finale E [INTERNAL]"] = {
94506,
},
["Play Hyjal Intro Flight A [INTERNAL]"] = {
94508,
},
["Play Hyjal Intro Flight B [INTERNAL]"] = {
94509,
},
["Play Hyjal Intro Flight C [INTERNAL]"] = {
94510,
},
["Play Hyjal Intro Flight D [INTERNAL]"] = {
94511,
},
["Green Fuelbot Transform"] = {
94513,
},
["Forcecast Iso'rath Fall Aura, Master"] = {
94515,
},
["Clean Up Toxic Pool (2)"] = {
94516,
},
["Smoke - Dragon Corpse"] = {
94523,
},
["Tentacle Stomach Ground Effects"] = {
94524,
},
["Despawn Goblin Surveyor"] = {
94526,
},
["Выпить настой маны"] = {
94527,
},
["Cancel Detect: Quest Invis Zone 1"] = {
94529,
},
["Cancel Detect: Quest Invis Zone 2"] = {
94530,
},
["Cancel Detect: Quest Invis Zone 3"] = {
94531,
},
["Cancel Detect: Quest Invis Zone 4"] = {
94532,
},
["Voluntary Exit"] = {
94533,
94545,
94668,
102783,
},
["Update Phase Shift (Self) and Zone Aura (Demon Creator)"] = {
94535,
},
["Summon Jock's Chopper"] = {
94538,
},
["Summon Flare Bunny 01"] = {
94539,
},
["Summon Flare Bunny 02"] = {
94540,
},
["Summon Flare Bunny 03"] = {
94541,
},
["Three if by Air Initialize"] = {
94542,
},
["Jock's Signal Flare"] = {
94544,
},
["Quest Abandon Aura"] = {
94547,
},
["Осечка плазменного щита!"] = {
94549,
},
["Holy Light Targeting"] = {
94556,
},
["Нажми меня"] = {
94557,
94558,
95514,
95527,
98702,
110468,
110469,
113995,
127931,
144833,
147479,
147481,
147483,
},
["Электростатический конденсатор"] = {
94559,
95703,
},
["Summon Dragonmaw Drum"] = {
94560,
},
["Heal Targeting"] = {
94561,
},
["Dummy Aura"] = {
94562,
156897,
157433,
165023,
165024,
165029,
165030,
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
["Stun Self"] = {
94563,
191863,
},
["Teleport to Uldum [INTERNAl]"] = {
94564,
},
["Teleport to Hyjal [INTERNAl]"] = {
94565,
},
["Generic Quest Invisibility Detection 5"] = {
94566,
},
["Generic Quest Invisibility Detection 6"] = {
94567,
},
["Generic Quest Invisibility Detection 7"] = {
94568,
},
["Generic Quest Invisibility Detection 8"] = {
94569,
},
["Generic Quest Invisibility Detection 9"] = {
94570,
},
["Coffer of Promise Initialize"] = {
94571,
},
["Summon Brann Bronzebeard"] = {
94575,
},
["Summon Laser Emitter LEFT"] = {
94578,
},
["Summon Laser Emitter RIGHT"] = {
94579,
},
["Summon Laser Target"] = {
94581,
},
["[DND] Rock"] = {
94590,
},
["[DND] Scissors"] = {
94591,
},
["[DND] Paper"] = {
94592,
},
["[DND] Win"] = {
94593,
},
["[DND] Evaluate"] = {
94594,
94615,
},
["[DND] Search"] = {
94596,
94597,
},
["[DND] Busy"] = {
94598,
},
["Set Tracking Quest"] = {
94599,
},
["Titan to Coffer Beam"] = {
94600,
},
["Holy Impact State"] = {
94603,
},
["Quest Abandon Aura - Coffer of Promise"] = {
94605,
},
["Death? 2"] = {
94606,
},
["[DND] Paired Up"] = {
94608,
},
["ReadyUnarmed"] = {
94610,
331507,
331508,
},
["Become Tapped by Target (1 dmg effect)"] = {
94619,
},
["Aeonaxx - Push Loot To Passenger"] = {
94621,
},
["Cancel Bat Mod Aura Vision"] = {
94624,
},
["Швырок скалолаза"] = {
94627,
},
["Brushfire Pre-Start Periodic"] = {
94630,
},
["Quest Aggro Check - Forcecast [Internal]"] = {
94646,
},
["Quest Aggro Check [Internal]"] = {
94649,
},
["Aeonaxx Whelp Summon"] = {
94652,
},
["Aeonaxx Fall Animation"] = {
94653,
},
["Deathwing Attack Looming"] = {
94656,
},
["Red Glow Silent"] = {
94657,
},
["Aeonaxx Whelp Damage Reduction Aura"] = {
94658,
},
["Tol Barad Victory"] = {
94665,
},
["Timer Aura"] = {
94669,
94688,
97406,
97662,
98158,
98285,
114187,
170322,
},
["Eject Passenger 3"] = {
94673,
95204,
290115,
},
["Despawn Expedition Event [INTERNAL]"] = {
94684,
},
["Camel Tow Completion"] = {
94685,
},
["Воды предвидения"] = {
94687,
},
["Танец с мечами"] = {
94690,
},
["Summon Sword Dancers"] = {
94691,
},
["ATTACK ME"] = {
94712,
94725,
},
["Maelstrom Movie"] = {
94713,
},
["Activate Movie Object"] = {
94714,
},
["Through the Dream Abandoned (INTERNAL)"] = {
94715,
},
["Элементиевый брюхорез"] = {
94718,
},
["Cinematic Timer"] = {
94720,
},
["Maelstrom Fade to Black"] = {
94721,
},
["Return Teleport Aura"] = {
94722,
},
["Teleport Stormwind"] = {
94723,
},
["Teleport Orgrimmar"] = {
94724,
},
["Закаленный элементиевый мозголом"] = {
94732,
},
["Ozumat Special"] = {
94733,
},
["Abandon Script"] = {
94734,
95706,
},
["Despawn Companions"] = {
94735,
95704,
},
["Player Summon Sub - ALLIANCE"] = {
94736,
},
["Player Summon Sub - HORDE"] = {
94737,
},
["Fire Xplosion (DND)"] = {
94738,
},
["Frost Xplosion (DND)"] = {
94739,
},
["Hydro Lance Cosmetic (DND)"] = {
94740,
},
["Summon Bloodfang Stalker [INTERNAL]"] = {
94741,
},
["Forcecast Summon Bloodfang Stalker [INTERNAL]"] = {
94742,
},
["Грезы о разрушении"] = {
94743,
},
["Врачеватель душ"] = {
94744,
},
["Смертошелк"] = {
94745,
},
["Power Torrent (DND)"] = {
94746,
},
["Hurricane (DND)"] = {
94747,
},
["Искрящийся эфир"] = {
94748,
},
["За пределами"] = {
94754,
118397,
118399,
128795,
128796,
152374,
152375,
156738,
156739,
166613,
166614,
225470,
228160,
232719,
266308,
266312,
266314,
267186,
267187,
273157,
274142,
274144,
281599,
281610,
327419,
327420,
330262,
335858,
339747,
372535,
377810,
377868,
382607,
382609,
382612,
382613,
431390,
442297,
460058,
1226971,
1226974,
1235107,
1235109,
1240191,
1240196,
1248155,
1277739,
1278913,
},
["Submarine Sonar Sound"] = {
94758,
95526,
},
["See Fanny in Thundermar [INTERNAL ONLY]"] = {
94765,
},
["See Fanny in Kirthaven"] = {
94767,
},
["Camel Figurine Spell Effect"] = {
94793,
},
["Утечка ракетного топлива"] = {
94794,
},
["Transform: Camel Dust Pile"] = {
94799,
},
["Dusty Suicide"] = {
94824,
},
["Зелье повелителя огня"] = {
94825,
94826,
},
["Forcecast Update Zone Auras (Passenger 1) [INTERNAL]"] = {
94828,
},
["Missile Impact"] = {
94829,
95658,
},
["Missile Impact 01"] = {
94830,
94887,
},
["Prarie Dog Soldier"] = {
94831,
},
["Rabbit Soldier"] = {
94833,
},
["Escape from the Lost City Exit Spell [INTERNAL]"] = {
94834,
347686,
},
["Mouse Soldier"] = {
94839,
},
["Wild Missile 01"] = {
94873,
},
["Speak to Fallen Spirit [INTERNAL]"] = {
94878,
94879,
},
["Missile Impact 02"] = {
94888,
},
["Wild Missile 02"] = {
94889,
},
["Missile Impact 03"] = {
94894,
},
["Wild Missile 03"] = {
94895,
},
["Missile Impact 04"] = {
94912,
},
["Wild Missile 04"] = {
94913,
},
["Missile Impact 05"] = {
94914,
},
["Wild Missile 05"] = {
94915,
},
["Missile Impact 06"] = {
94926,
},
["Wild Missile 06"] = {
94927,
},
["Exit Cutscene Early [Ally][Internal Only]"] = {
94940,
},
["Exit Cutscene Early [Horde][Internal Only]"] = {
94942,
},
["Despawn Spawn of Smolderos [INTERNAL]"] = {
94947,
},
["Escape from Cutscene [INTERNAL ONLY]"] = {
94952,
95484,
},
["[DND] Cosmetic Heroic Leap (Dest)"] = {
94954,
},
["Camera Shake"] = {
94955,
151230,
151232,
151239,
151240,
220434,
252041,
},
["Teleport to Baradin Hold"] = {
94963,
},
["Предупреждение о закрытии крепости Барадин"] = {
94964,
},
["Forcecast See Dormus Aura"] = {
94966,
},
["Engineering Discovery (DND)"] = {
94979,
},
["Dwarf Carrying Sack of Herbs [INTERNAL ONLY]"] = {
94980,
},
["Azshara Event Credit [INTERNAL]"] = {
94981,
},
["Lightning Channeling with Impact"] = {
94982,
},
["[DND] Vashj'ir Ghost"] = {
94993,
},
["See Tortolla's Camp [INTERNAL ONLY]"] = {
94997,
},
["Grab Targetting"] = {
94999,
},
["AI Clear Targets"] = {
95000,
100246,
136517,
},
["Herbouflage (DND)"] = {
95003,
95004,
},
["Morbidus Kill Credit [DND]"] = {
95006,
},
["Cosmetic - Alpha State 50% (DND)"] = {
95008,
},
["Soul Mirror (DND)"] = {
95010,
95011,
},
["Smoke From Fire Slow, HUGE"] = {
95034,
},
["Маскировка под яйцо"] = {
95035,
},
["Призыв стража улья Аши"] = {
95036,
},
["Romo's Generic Summon Trigger (Radius 0050)"] = {
95037,
},
["Взгляд за пределы видимого"] = {
95061,
110896,
110897,
},
["[DND] Dismounting Shot"] = {
95163,
},
["Dragon to Humanoid Transform [INTERNAL ONLY]"] = {
95164,
},
["Dismount Target Aura"] = {
95167,
},
["Поедание"] = {
95169,
106929,
163871,
352628,
405450,
406991,
411802,
411803,
427853,
427856,
450047,
450048,
1271301,
},
["Cancel Grinding Consumption"] = {
95170,
},
["Alexstreasza to Humanoid Transform Step 1 [INTERNAL ONLY]"] = {
95171,
},
["Alexstreasza to Humanoid Transform Step 2 [INTERNAL ONLY]"] = {
95174,
},
["Nahom Battle Camera Death Tracker [INTERNAL]"] = {
95182,
},
["Ребенок Реа"] = {
95185,
},
["Отключенный телепорт трона Четырех Ветров"] = {
95200,
},
["Отключенный телепорт Сумеречного бастиона"] = {
95201,
},
["Отключенный телепорт твердыни Крыла Тьмы"] = {
95202,
},
["Irradiated (NPC)"] = {
95205,
},
["Уменьшитель Подай-Ключа"] = {
95227,
},
["Расколоть яйцо"] = {
95228,
},
["Nahom Battlecamera Quest Failed [INTERNAL]"] = {
95231,
},
["Teleport Ozumat"] = {
95234,
},
["Cancel Nahom Death Tracker [INTERNAL]"] = {
95236,
95749,
},
["[DND] Instance Check"] = {
95237,
},
["Reverse Cast Ride S5 (DEMON CREATOR)"] = {
95238,
},
["Reverse Cast Ride S6 (DEMON CREATOR)"] = {
95239,
},
["Ride Vehicle - Seat 6"] = {
95240,
},
["Calen to Humanoid Transform Step 1 [INTERNAL ONLY]"] = {
95241,
},
["Calen to Humanoid Transform Step 2 [INTERNAL ONLY]"] = {
95242,
},
["Neptulon Submerge Visual"] = {
95250,
},
["Hive'Ashi Clue Credit Spell"] = {
95266,
},
["Pebble Ledge Jump"] = {
95267,
},
["Force Pebble Ledge Jump"] = {
95268,
},
["Force Force Pebble Ledge Jump"] = {
95269,
},
["[DND] Instance Check M"] = {
95270,
},
["Summon Deathwing [INTERNAL ONLY]"] = {
95273,
},
["Pet Hack 1"] = {
95278,
},
["Deathwing Explosion Effects [INTERNAL ONLY]"] = {
95279,
},
["Deathwing Explosion Aura [INTERNAL ONLY]"] = {
95281,
},
["Deathwing Transform to Dragon [INTERNAL ONLY]"] = {
95282,
},
["Deathwing Fire Effects [INTERNAL ONLY]"] = {
95292,
},
["Teleporter Base Visual"] = {
95293,
95299,
},
["Cenarion Hold Skybox <PH>"] = {
95294,
},
["Teleporter Active Visual"] = {
95296,
95298,
},
["See Deathwing's Fires [INTERNAL ONLY]"] = {
95297,
},
["Teleport to Great Hall"] = {
95300,
},
["Teleport to Chapel"] = {
95303,
},
["Teleport to Ramparts"] = {
95304,
},
["Teleport to Laboratory"] = {
95305,
},
["Ping Self [INTERNAL ONLY]"] = {
95306,
},
["Rename Voidwalker"] = {
95307,
},
["Rename Imp"] = {
95308,
},
["Rename Succubus"] = {
95309,
},
["Rename Felhunter"] = {
95310,
},
["Rename Felguard"] = {
95312,
},
["Quake"] = {
95317,
95318,
},
["Ground Rupture"] = {
95321,
},
["Cooldown: Creature Special 1 (5s)"] = {
95323,
143813,
290733,
},
["Взрыв головы"] = {
95328,
98233,
98235,
},
["Толстый слой ржавчины"] = {
95330,
},
["Elementium Bulwark"] = {
95331,
},
["Elementium Spike Shield"] = {
95333,
95334,
95336,
},
["Paralyze"] = {
95341,
95343,
95344,
},
["Rupture"] = {
95346,
95348,
},
["Twilight Buffet Forcecast"] = {
95357,
},
["Therazane Base"] = {
95366,
},
["Cenarion Hold - Blackout"] = {
95378,
},
["Twilight Buffet Targeting"] = {
95385,
},
["Summon Chest"] = {
95386,
101095,
106999,
178237,
178238,
178239,
},
["Summon Quicksilver Submersion Camera [INTERNAL]"] = {
95391,
},
["Neptulon Emerge Visual"] = {
95392,
},
["Чародейское очищение"] = {
95393,
187313,
},
["Arcane Purgation - Threat Pulse"] = {
95394,
},
["Reverse Cast Ride S7 (DEMON CREATOR)"] = {
95395,
},
["Ride Vehicle - Seat 7"] = {
95396,
},
["Summon Millhouse [INTERNAL]"] = {
95397,
},
["Forcecast Summon Millhouse [INTERNAL]"] = {
95398,
},
["Summon Azil [INTERNAL]"] = {
95403,
},
["Forcecast Summon Azil [INTERNAL]"] = {
95404,
},
["Forcecast Summon Quicksilver Submersion Camera [INTERNAL]"] = {
95405,
},
["Ripsnarl Cannon Kill"] = {
95408,
},
["Lava Bomb"] = {
95422,
},
["Inferno"] = {
95454,
},
["Deathwing Fireburst Effects [INTERNAL ONLY]"] = {
95470,
},
["Avalanche (DND)"] = {
95472,
},
["See Deathwing's Fires 2 [INTERNAL ONLY]"] = {
95473,
},
["Tailgunner Music 01"] = {
95475,
},
["Tailgunner Music 02"] = {
95476,
},
["Quest Invis 5"] = {
95478,
332513,
},
["[DND] Hold Guild Pennant, Alliance"] = {
95479,
295077,
},
["[DND] Hold Guild Pennant, Horde"] = {
95480,
},
["Humanoid to Dragon Transform [INTERNAL ONLY]"] = {
95481,
},
["Teleport from Cutscene [INTERNAL ONLY]"] = {
95482,
},
["See Lirastrasza at Circle of Life [INTERNAL ONLY]"] = {
95483,
},
["Ping Periscope"] = {
95485,
},
["Перископ"] = {
95486,
},
["Summon Periscope Bunny"] = {
95487,
},
["Periscope Initialize"] = {
95488,
},
["Teleport (Horde Sub) - Demon Creator"] = {
95490,
},
["Electrical Discharge Trigger"] = {
95499,
},
["Steam Aura"] = {
95503,
},
["+3 к навыку горного дела"] = {
95521,
},
["Ружейный выстрел"] = {
95522,
188164,
},
["Ace: Play Goblin Movie"] = {
95523,
},
["Bounce Achievement Aura"] = {
95529,
},
["Bounce Achievement Apply Aura"] = {
95531,
},
["Transform: Scorch Mark"] = {
95533,
},
["Achievement Check - Fungalophobia"] = {
95540,
},
["Achievement Check Clear - Fungalophobia"] = {
95541,
},
["Месть ван Клиф"] = {
95542,
},
["Ripsnarl Achievement Aura"] = {
95647,
},
["Remove Ripsnarl Achievement Aura"] = {
95648,
},
["Cookie Achievement Aura"] = {
95650,
},
["Remove Cookie Achievement Aura"] = {
95651,
},
["Heartsong (DND)"] = {
95653,
},
["Vanessa Achievement Spell"] = {
95654,
},
["Колонна света"] = {
95660,
},
["Выпивание всех бутылок"] = {
95662,
},
["Нестабильная смесь"] = {
95663,
130154,
183005,
184836,
184837,
208007,
294847,
294856,
350901,
441362,
441368,
441375,
441379,
443003,
461756,
461760,
1246605,
},
["Mount Speed Mod: Advanced Swimming Mount"] = {
95664,
},
["Clear Invis Detection"] = {
95670,
},
["Темная марка"] = {
95671,
240127,
},
["Большая волна"] = {
95672,
1307045,
1307047,
1307048,
1307049,
1307062,
},
["Дар Черноводья"] = {
95675,
},
["See Invis"] = {
95676,
},
["Стойкий эффект страха"] = {
95677,
},
["Темнейшая ночь"] = {
95678,
127890,
},
["Bind to Stagecoach Crash Site [INTERNAL]"] = {
95679,
},
["Flame Breath [INTERNAL ONLY]"] = {
95681,
},
["Attack Animation DW [INTERNAL ONLY][Loud]"] = {
95691,
},
["Flame Breath DW [INTERNAL ONLY]"] = {
95692,
},
["Lunge Animation DW [INTERNAL ONLY]"] = {
95693,
},
["Wound Animation DW [INTERNAL ONLY][Loud]"] = {
95694,
},
["Wound Animation [INTERNAL ONLY][Loud]"] = {
95695,
},
["Play Movie [INTERNAL]"] = {
95696,
},
["Гномский гравитационный колодец"] = {
95705,
},
["Coffer of Promise Initialize - from gossip"] = {
95708,
},
["Mending (DND)"] = {
95709,
},
["Рентгеновское наведение"] = {
95712,
},
["Gnomish X-Ray (DND)"] = {
95713,
},
["Twilight Portal Visual"] = {
95716,
},
["Summon Baited Black Drake Vehicle [INTERNAL ONLY]"] = {
95722,
},
["Emergency Fire Ward [INTERNAL ONLY]"] = {
95730,
},
["Повторное столкновение"] = {
95732,
},
["Вихрь клинков (левая рука)"] = {
95738,
225307,
},
["Instakill Valiona"] = {
95741,
},
["Instakill Theralion"] = {
95742,
},
["Clear Achievement Credit"] = {
95745,
98840,
},
["Энергия затмения"] = {
95746,
},
["Player Summon Camera"] = {
95747,
},
["Battlecamera Threat [INTERNAL]"] = {
95748,
},
["Воскрешение камнем души"] = {
95750,
152364,
},
["Despawn All Summons LAB [INTERNAL]"] = {
95752,
},
["Forcecast Despawn All Summons LAB [INTERNAL]"] = {
95753,
},
["Неподатливый угасающий топаз"] = {
95754,
},
["Прозрачный угасающий топаз"] = {
95755,
},
["Глянцевый угасающий топаз"] = {
95756,
},
["Learn Enable Worgen Altered Form [INTERNAl]"] = {
95758,
},
["Learn Darkflight [INTERNAL]"] = {
95759,
},
["Podium Invisibility [INTERNAL]"] = {
95761,
},
["Муки агонии"] = {
95762,
},
["Телепорт в мачтовую мастерскую"] = {
95770,
},
["Телепорт в цех"] = {
95771,
},
["Телепорт на корабль"] = {
95772,
234580,
251381,
},
["Artillery Setup Aura"] = {
95785,
},
["Лунный совушек"] = {
95786,
95909,
243333,
243348,
244869,
247428,
247429,
},
["Рагнароша"] = {
95787,
},
["Twilight Xplosion (DND)"] = {
95789,
},
["Twilight Xplosion Birth (DND)"] = {
95790,
},
["Learning (DND)"] = {
95794,
},
["Blitzkrieg Initialize PREVENT SPELL 01"] = {
95795,
},
["Moonkin Hatchling Sit [DND]"] = {
95800,
},
["Moonkin Hatchling Dance [DND]"] = {
95801,
},
["[DND] LR"] = {
95802,
},
["[DND] LR 1"] = {
95803,
},
["[DND] LR 2"] = {
95804,
},
["[DND] Summon Basic Campfire"] = {
95811,
},
["Moonkin Hatchling Passive [DND]"] = {
95812,
},
["[DND] Despawn Basic Campfire"] = {
95813,
},
["Moonkin Hatchling Flower [DND]"] = {
95815,
},
["Winds Distance Checker, Reset Check"] = {
95816,
},
["Nazgrim's Re-Breather"] = {
95819,
},
["Ride Vehicle vashj'ir HORDE"] = {
95820,
},
["Оскверненный Чо'Галл"] = {
95821,
},
["Flames (DND)"] = {
95823,
},
["Lava Visual (DND)"] = {
95824,
},
["4.1 - ZG Event Phase - Cat Hunter"] = {
96751,
},
["Reverse Cast Ride Seat 1 (DEMON CREATOR) - WITH WATER BREATHING"] = {
95829,
},
["Ride Vehicle WITH WATER BREATHING"] = {
95830,
},
["Cancel Water Breathing"] = {
95831,
},
["Vashj'ir Vehicle Water Breathing Aura"] = {
95833,
},
["Worgen Enabler Cheat [INTERNAl]"] = {
95834,
},
["Отмена подводного дыхания"] = {
95835,
},
["Summon Stunt Double [INTERNAL ONLY]"] = {
95837,
},
["Force Player to Cast Double [INTERNAL ONLY]"] = {
95838,
},
["Gilneas Quest Invisibility Detection - 10 min - 10 [INTERNAL]"] = {
95840,
},
["Smoke From Fire Slow (.3) [INTERNAL ONLY]"] = {
95843,
},
["Water Splash Timer Aura"] = {
95844,
},
["Dark Scout Tracker [INTERNAL]"] = {
95845,
},
["Enter Fight Phase Script"] = {
95848,
},
["Phase Aura - Briny Cutter and Honor's Tomb"] = {
95849,
},
["Phase Aura - Immortal Coil"] = {
95850,
},
["Killing Spree (DND)"] = {
95851,
96430,
101879,
101880,
101881,
101882,
109833,
110661,
110662,
140188,
140190,
140191,
140192,
143342,
148590,
},
["Нейтрализатор конфет"] = {
95853,
},
["Телепортация игрока"] = {
95856,
129947,
137541,
139936,
140740,
141259,
141311,
170303,
170392,
217765,
246089,
272114,
305326,
305597,
316718,
319082,
347277,
347295,
},
["Телепортация игрока ОРДА"] = {
95857,
},
["Update Auras"] = {
95863,
140428,
},
["Открытие затонувшего ордынского сундука"] = {
95864,
},
["Парящий составной кадавр"] = {
95868,
},
["Молния в бутылке"] = {
95870,
261636,
261642,
261644,
272696,
272697,
272698,
277659,
277660,
277661,
},
["Метеорный магнит"] = {
95871,
},
["Негаснущее пламя"] = {
95872,
105238,
},
["Item - Proc Crit Rating - hw"] = {
95873,
},
["Обжигающие слова"] = {
95874,
223956,
235007,
235008,
},
["Душевная искра"] = {
95875,
},
["Песня Ла-Ла"] = {
95877,
},
["Желудок Пожирателя"] = {
95879,
},
["Оберег лазутчика"] = {
95880,
},
["Дар Омариона"] = {
95881,
},
["Жвало владыки подземелий"] = {
95882,
},
["Fall of Neferset City Check"] = {
95908,
},
["Cosmetic - Ring of Frost Sound"] = {
95910,
},
["The Biggest Egg Ever: Mechachicken's Idle Sound"] = {
95913,
},
["The Biggest Egg Ever: Egg's Idle Sound"] = {
95914,
},
["Ping Brann 03"] = {
95915,
},
["AI Cast Summon Lunk"] = {
95916,
},
["HMC Test Spell - Powerful Mage Channel"] = {
95918,
},
["Cancel See Invis"] = {
95919,
99648,
103052,
},
["Создание печати синей чешуи"] = {
95921,
},
["Summon Test Pet"] = {
95925,
},
["Bullet Time Credit (Achievement)"] = {
95929,
},
["Bullet Time Reset (Achievement)"] = {
95930,
},
["Blackout Instant"] = {
95941,
},
["Удар когтей"] = {
95948,
},
["Детеныш ледопарда 1.25"] = {
95951,
},
["Детеныш ледопарда 1.50"] = {
95952,
},
["Детеныш ледопарда 1.75"] = {
95953,
},
["Взять детеныша ледопарда"] = {
95954,
95955,
97178,
},
["Remove Negotiator Aura (Self)"] = {
95956,
},
["Hold Torch Visual"] = {
95957,
},
["Force Cast Throw Torch Visual"] = {
95960,
},
["Гасящее вещество"] = {
95964,
96022,
},
["Cancel Flight Aura with Parachute"] = {
95965,
},
["Недавнее исступление"] = {
95966,
},
["Накормить детеныша ледопарда"] = {
95968,
95994,
},
["Призыв детеныша ледопарда Зимних Ключей"] = {
95971,
},
["Поклонение огню"] = {
95988,
1248648,
},
["[DND] Force Cast - Reverence for the Flame"] = {
95989,
},
["Stormwind Wickerman Worgen Transform Spell"] = {
95999,
},
["Gilnean Worgen Transform - Male"] = {
96001,
},
["Gilnean Worgen Transform - Female"] = {
96002,
},
["Подготовка к запуску"] = {
96003,
},
["Телепорт в Штормград"] = {
96006,
100028,
133568,
135384,
192757,
208514,
298252,
},
["Genn Greymane Worgen Transform"] = {
96008,
},
["Wintersaber Cub Aura Periodic"] = {
96009,
},
["[DND] Hallow's End Event"] = {
96010,
100043,
},
["Wintersaber Cub Aura"] = {
96011,
},
["Burrow Credit to Master"] = {
96012,
},
["Забрать детенышей из логова"] = {
96013,
},
["Исчезновение логова"] = {
96015,
},
["Возвращение домой"] = {
96017,
100030,
234229,
271747,
272495,
272496,
274249,
321572,
325738,
332639,
365638,
369282,
383151,
1225211,
1227883,
1227964,
1252789,
},
["Apply Burrow Aura to Cub"] = {
96018,
},
["Cancel Burrow Aura on Cub"] = {
96019,
},
["Тыквовинский призыв"] = {
96020,
100042,
},
["Snowball Impact Visual (Large)"] = {
96023,
},
["Force Cast Horde Embers Buff"] = {
96025,
},
["Rabbit Quest Query"] = {
96031,
},
["Мытье"] = {
96040,
1247051,
1284084,
},
["Жертва бомбы-вонючки"] = {
96041,
},
["+12 к рыбной ловле"] = {
96043,
},
["Огненное перерождение"] = {
96047,
101363,
101378,
},
["Сделать игрушку для детеныша ледопарда"] = {
96048,
},
["Бросить игрушку детеныша ледопарда"] = {
96059,
},
["Wintersaber Toy - Signal to Cub"] = {
96060,
},
["Dismount Taxi Poof (Cosmetic)"] = {
96086,
},
["Накормить"] = {
96087,
123803,
},
["Огненная глыба кошмага"] = {
96088,
},
["Поджигание Плетеного человека"] = {
96090,
},
["Наказ Темной Госпожи"] = {
96092,
96165,
},
["Wintersaber Toy State"] = {
96093,
},
["Look for Children - Make them Run"] = {
96094,
},
["Присмотреть за детьми"] = {
96095,
},
["Нести игрушку детеныша ледопарда"] = {
96096,
},
["Откачать нефть"] = {
96106,
96107,
},
["Wintersaber Cub Spawn Check"] = {
96108,
},
["Wintersaber Cub Daily Counter"] = {
96110,
},
["Force Cast Clear Aura and Growth Credit"] = {
96111,
},
["Launch [INTERNAL]"] = {
96114,
96185,
},
["Хихиканье"] = {
96116,
},
["[DND] Toss Stink Bomb Credit"] = {
96117,
},
["Собрать кокосы"] = {
96120,
},
["Teleport to Fungalmancer"] = {
96121,
},
["Aggra Ping [INTERNAL]"] = {
96122,
},
["Forcecast Aggra Ping [INTERNAL]"] = {
96123,
},
["Использовать спасательное устройство"] = {
96125,
96132,
},
["Samuelson Killed"] = {
96126,
},
["Вареный мурглонос"] = {
96133,
},
["Ринн с тоником"] = {
96145,
},
["Гаррош со льдом"] = {
96146,
},
["Маскировка под официанта"] = {
96147,
},
["Увеличение дистанции оплетения"] = {
96148,
},
["Wyrmrest Guardian: Instant Kill Flame Breath"] = {
96150,
},
["Информация о сумеречном шпионе"] = {
96151,
},
["Допросить гостя"] = {
96153,
},
["Спасение питомца"] = {
96159,
1301889,
1323513,
},
["Решимость Седогрива"] = {
96161,
96168,
},
["Force Cast Decree of the Dark Lady 80-85"] = {
96164,
},
["Force Cast Decree of the Dark Lady 1-79"] = {
96166,
},
["Aeosera Kill Credit"] = {
96167,
},
["Force Cast Greymane's Resolve 1-79"] = {
96169,
},
["Force Cast Greymane's Resolve 80-85"] = {
96170,
},
["Оскверненная яичная скорлупа"] = {
96173,
},
["Portal Effect: Orgrimmar"] = {
96177,
278496,
},
["Portal Effect: Stormwind"] = {
96178,
278492,
},
["Imprisoned Trigger [INTERNAL]"] = {
96180,
},
["Faerie Circle Base"] = {
96181,
},
["Сердечный дар"] = {
96184,
},
["Faerie Circle Wind Chimes"] = {
96186,
},
["Faerie Dragon's Song"] = {
96187,
101485,
},
["Fungalmancer Kill Credit"] = {
96188,
},
["Sled Spray"] = {
96194,
},
["Sled Impact"] = {
96195,
},
["Сеть Мертвого Ветра"] = {
96198,
96199,
},
["Whisper to my Controller"] = {
96200,
},
["Swabbing Duty: Credit (Cheating)"] = {
96202,
},
["Автограф Гарроша"] = {
96205,
},
["Emote State - ReclinedMount"] = {
96214,
},
["Алмазная душа"] = {
96219,
},
["Начальная фаза"] = {
96220,
192612,
},
["Призыв огненного поджигателя"] = {
96221,
},
["След поджигателя"] = {
96222,
},
["Run Speed Marker"] = {
96223,
},
["Firestarter Trail Effect"] = {
96224,
},
["Force Reaction Gelkis (SELF)"] = {
96225,
},
["Насыщенный изумруд грез"] = {
96226,
},
["Start Quest: Good News... Bad News"] = {
96232,
},
["Питомец - жук"] = {
96233,
},
["Питомец - собака"] = {
96234,
},
["Питомец - лисица"] = {
96235,
},
["Питомец - обезьяна"] = {
96236,
},
["Питомец - сланцевый паук"] = {
96237,
},
["Joust Lance Cleanup"] = {
96238,
},
["Sub Cavern Kill Credit 2"] = {
96240,
},
["Forcecast Move Horde Occupants to Land 2"] = {
96241,
},
["Магический знак изощренного интеллекта"] = {
96245,
},
["Магический знак изощренной ловкости"] = {
96246,
},
["Магический знак изощренной силы"] = {
96247,
},
["Twilight Totem Despawn"] = {
96248,
},
["Великое начертание изощренного интеллекта"] = {
96249,
},
["Великое начертание изощренной силы"] = {
96250,
},
["Великое начертание изощренной ловкости"] = {
96251,
},
["Неустойчивый алхимический камень"] = {
96252,
},
["Резонирующий алхимический камень"] = {
96254,
},
["Звонкий мглистый алмаз"] = {
96255,
},
["Рокочущий мглистый алмаз"] = {
96256,
},
["Горящий мглистый алмаз"] = {
96257,
},
["Призыв кольца падающих звезд"] = {
96260,
},
["Сила VI"] = {
96261,
104419,
},
["Интеллект VI"] = {
96262,
},
["Рывок и обездвиживание"] = {
96273,
},
["Earthquake Camera Shake - Only Seen By Caster"] = {
96274,
96275,
},
["Передышка - эффект"] = {
96276,
},
["Время вышло - беги"] = {
96277,
},
["Молодая поросль"] = {
96278,
},
["Vanessa Cosmetic Bomb State"] = {
96280,
},
["Взрыв пороха"] = {
96283,
},
["+1 к рыбной ловле"] = {
96285,
},
["Крепкая рыболовная леска"] = {
96286,
},
["Нулевое восстановление маны"] = {
96301,
},
["Сверкающий крючок-приманка"] = {
96302,
},
["Дитя Тортоллы"] = {
96303,
97984,
},
["Заколдованный медальон Калифы"] = {
96312,
},
["Призыв \"Счастливой бадьи\""] = {
96315,
},
["Эликсир воскрешения Занзила"] = {
96316,
96317,
96319,
96470,
},
["Lucky Bucket Quest Credit"] = {
96318,
},
["Tol Barad - Farson Hold Escort - Grant Credit Horde2"] = {
96322,
},
["Tol Barad - Farson Hold Escort - Grant Credit Alliance2"] = {
96323,
},
["Раствор обжигающего холода"] = {
96325,
96331,
96449,
96844,
},
["Lucky Bucket Trigger 01"] = {
96327,
},
["Едкая щелочь"] = {
96328,
},
["Камень возвращения героя"] = {
96333,
},
["Камень возвращения ветерана"] = {
96334,
},
["Кладбищенский газ Занзила"] = {
96335,
96338,
96339,
},
["Стрела вуду"] = {
96346,
},
["Отвратительный тоник"] = {
96348,
},
["Призыв Огнеклюва"] = {
96352,
96360,
},
["Аура портала: Хиджал"] = {
96353,
},
["Огнеупорные поводья"] = {
96354,
},
["[DND] Quest Credit - Wickerman"] = {
96355,
},
["Маневры"] = {
96357,
},
["Создание яйца Хаккара"] = {
96358,
},
["Создание свитка Хаккара"] = {
96359,
},
["Археологический контейнер"] = {
96362,
},
["С легким паром"] = {
96372,
},
["Эффект портала: Гномреган"] = {
96380,
},
["Предмет - бонус для охотника T11 4P"] = {
96411,
},
["Кровавые слезы"] = {
96422,
96435,
96438,
96439,
96440,
},
["Brain of Iso'rath Kill Credit"] = {
96428,
},
["Fiery Barrier (DND)"] = {
96431,
},
["Сломанный зуб"] = {
96432,
},
["Термический скачок"] = {
96441,
96443,
98132,
98506,
98574,
98832,
101848,
101852,
},
["Темная дрема"] = {
96446,
},
["Бодрящий яд"] = {
96454,
},
["Ядовитый котел"] = {
96456,
},
["Волна агонии"] = {
96457,
96459,
96460,
96461,
96465,
96532,
96542,
98269,
98270,
346829,
346831,
},
["Тепловой очаг"] = {
96463,
},
["Шепот Хетисса"] = {
96466,
96469,
},
["Призыв чудовищного слякоча"] = {
96474,
},
["Губительная связь"] = {
96475,
96476,
96477,
96478,
},
["Изучение грязных следов"] = {
96479,
},
["Аура Повелителя Крови"] = {
96480,
},
["Осушить красный котел"] = {
96486,
},
["Осушить зеленый котел"] = {
96487,
},
["Осушить синий котел"] = {
96488,
},
["Бронированный ящер Раззаши"] = {
96491,
},
["Месть духа"] = {
96493,
96494,
115549,
},
["Fire Portal Visual"] = {
96495,
},
["Присутствие Малорна"] = {
96498,
101376,
},
["Стремительная зульская пантера"] = {
96499,
},
["Аманийский дракондор"] = {
96503,
},
["Punting Season: Child of Tortolla On Interact"] = {
96504,
},
["Сесть за руль арендованного чоппера"] = {
96505,
},
["Предупреждение о ветрах"] = {
96508,
},
["Дыхание Хетисса"] = {
96509,
96744,
96752,
96753,
},
["Сумка с припасами"] = {
96510,
447392,
},
["Благословение змеиного бога"] = {
96512,
97019,
},
["Призыв Пылающего клинка"] = {
96513,
96786,
},
["Маленькой злобный желудь"] = {
96514,
},
["Лужа едких слез"] = {
96515,
96520,
96521,
96754,
96755,
96756,
},
["Телепорт к Котельнику"] = {
96522,
},
["Hyjal Blossom Forcecast"] = {
96523,
},
["Hyjal Blossom Visual"] = {
96524,
},
["Hyjal Blossom Effect"] = {
96525,
},
["Призыв \"Серебряной пули\" X-831"] = {
96526,
104960,
104966,
104969,
104970,
105042,
},
["Cosmetic - Entangling Roots Visual (Large, Instant)"] = {
96527,
},
["Святилище Бетекк"] = {
96528,
},
["Thermal Pocket Visual State"] = {
96529,
},
["Внезапное пробуждение"] = {
96530,
96892,
},
["Ярость предков"] = {
96531,
96896,
129427,
144585,
269976,
},
["Глаза змеи"] = {
96533,
141967,
275846,
275858,
275863,
},
["Тотем яда"] = {
96534,
1287207,
1287362,
},
["4.1 - ZG Event Phase"] = {
96535,
98688,
},
["Venom Totem Beam Left"] = {
96536,
96936,
},
["Venom Totem Beam Right"] = {
96537,
96937,
},
["Pipe Flush Knockback Search Effect"] = {
96538,
},
["Pipe Flush Knockback Search Trigger"] = {
96539,
},
["Mount Caravan Kodo (Part 03)"] = {
96541,
},
["Sethria's Roost Squad Aura"] = {
96543,
},
["Summon Hyjal Protector (Tank)"] = {
96544,
},
["Summon Hyjal Protector (Melee)"] = {
96545,
},
["Summon Hyjal Protector (Ranged)"] = {
96546,
},
["Summon Hyjal Protector (Healer)"] = {
96547,
},
["Слово Хетисса"] = {
96560,
},
["В седло"] = {
96561,
161197,
212966,
},
["Призыв Гидвина Златокоса"] = {
96564,
},
["Summon Kodo Part 3"] = {
96566,
},
["Зияющая рана"] = {
96569,
96570,
97355,
97357,
440576,
440577,
1253269,
},
["Детеныш пантеры"] = {
96571,
},
["Змеиный яд"] = {
96572,
},
["Питомец: сидит или спит"] = {
96573,
},
["Сонная зверушка (не храпит)"] = {
96577,
},
["Призыв командира флота Морского Рога"] = {
96584,
},
["Призыв Максимилиана Североземского"] = {
96585,
},
["Призыв Линкена"] = {
96586,
},
["Призыв Тони Два Клыка"] = {
96587,
},
["Призыв верховного полководца Кромуша"] = {
96588,
},
["Призыв стража смерти Дарнелла"] = {
96589,
},
["Призыв Манкрика"] = {
96590,
262622,
},
["4.1 - ZG Event Phase - Bwemba"] = {
96591,
},
["Удар отмщения"] = {
96593,
},
["Призыв Зен'Кики"] = {
96595,
},
["Призыв Пейлтресс"] = {
96596,
},
["Призыв Норсалы"] = {
96597,
},
["Призыв Мргла-Мргла"] = {
96598,
},
["Призыв Мог'дорга"] = {
96599,
},
["Призыв Ната Пэгла"] = {
96600,
202775,
},
["Призыв Чурбана"] = {
96601,
},
["Remove Dodge/Parry"] = {
96602,
},
["Призыв Ваниры"] = {
96603,
},
["Призыв Таренара"] = {
96604,
},
["Призыв Прыгуна"] = {
96606,
},
["Призыв Тельдарина"] = {
96607,
},
["Призыв Клондацка"] = {
96608,
},
["Призыв Гаргтока"] = {
96610,
},
["Призыв Джонни Потрясного"] = {
96611,
},
["Призыв Крадли"] = {
96612,
},
["Помощь Бвембы"] = {
96613,
},
["Westfall Tour Credit"] = {
96615,
},
["[ph] Bwemba Cleanse Serpent Poison"] = {
96616,
99138,
},
["Transform Removal Primer"] = {
96617,
},
["Призыв Чолуны"] = {
96622,
157942,
170413,
},
["Призыв Хеминга"] = {
96623,
},
["Призыв Ксилема"] = {
96624,
},
["Призыв Варгота"] = {
96625,
},
["Призыв Лан'далока"] = {
96626,
},
["Призыв Хроми"] = {
96627,
343485,
343486,
},
["Призыв Калдера"] = {
96628,
202264,
202548,
},
["Призыв Хобарта"] = {
96629,
},
["[ph] Bwemba Cleanse Serpent Poison 2"] = {
96630,
},
["Venoxis Ult Cosmetic Missile"] = {
96634,
},
["Поиск"] = {
96643,
102222,
102223,
102225,
166330,
179341,
179343,
179787,
208755,
208765,
215011,
246732,
259487,
263249,
265602,
265608,
265609,
265611,
265612,
285910,
289700,
292082,
300172,
300335,
301946,
302471,
304621,
309513,
312265,
324243,
326881,
327700,
331218,
331220,
340626,
343348,
349924,
359845,
359881,
359882,
359883,
370300,
383419,
398208,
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
404923,
428111,
430471,
432272,
442126,
444380,
460176,
464741,
468263,
469257,
472833,
1213822,
1220866,
1225738,
1226635,
1234109,
1235128,
1242632,
1243143,
1243147,
1243150,
1243817,
1268691,
1286603,
1290260,
1290360,
},
["Нехватка яда"] = {
96653,
1302018,
1302078,
},
["Засада Пылающего Клинка"] = {
96655,
96656,
96692,
},
["Напустить кошмары"] = {
96658,
},
["Force Cast Summon Burning Blade"] = {
96659,
},
["Сеть Пылающего Клинка"] = {
96661,
},
["Вызов и управление вихрем"] = {
96663,
},
["Украсть караванную повозку"] = {
96664,
},
["Sand Vortex w/Whirlwind Anim"] = {
96665,
},
["Похищение Балгора Хлыстонога"] = {
96677,
96701,
},
["Ядовитые испарения"] = {
96678,
96680,
96681,
96685,
136644,
142797,
},
["4.1 - ZG Event - FL/Bam - Summon Venoxis"] = {
96695,
},
["Молниеносная стремительность"] = {
96697,
418592,
447982,
},
["Summoned Entrance Effect"] = {
96705,
},
["Слизнюки атакуют!"] = {
96706,
},
["Air to Ground Lightning Visual"] = {
96708,
96709,
},
["Отражающий щит 2"] = {
96715,
104730,
245170,
},
["Призвать Огана"] = {
96717,
},
["Снять сеть Пылающего Клинка"] = {
96719,
},
["Состояние атаки слизнюков"] = {
96720,
},
["Приказания Огану"] = {
96721,
96722,
},
["Оживить Огана"] = {
96724,
},
["Конец атаки слизнюков"] = {
96726,
},
["Ohgan Heart Visual"] = {
96727,
},
["Дикий огонь"] = {
96728,
96731,
116793,
151506,
171026,
171027,
171031,
240431,
253562,
260564,
260566,
260569,
260570,
264224,
264225,
264226,
270835,
271227,
273294,
288755,
288795,
288800,
288803,
375871,
375872,
375873,
375874,
375875,
377896,
380182,
381352,
383489,
383490,
383492,
383493,
389605,
389692,
398872,
412875,
412876,
412879,
414678,
414679,
414686,
414693,
414695,
420422,
421883,
422376,
426836,
429940,
430958,
432443,
432444,
432445,
432495,
433356,
1254828,
},
["Постоянная ложная смерть (оглушение)"] = {
96733,
108806,
135781,
},
["Усмирить стражей"] = {
96734,
},
["Generic Quest Invisibility Detection 11"] = {
96737,
105362,
},
["4.1 - ZG Event - Nessingwary - Summon Big Cat Vehicle"] = {
96747,
},
["Mount Caravan Kodo (Part 04)"] = {
96748,
},
["Summon Kodo Part 4"] = {
96749,
},
["Guise of the Venom Priestess"] = {
96759,
},
["Подать сигнал отважному стражу"] = {
96763,
},
["Возложить цветы"] = {
96765,
},
["Выстрел тени"] = {
96767,
},
["Furnace Fire Visual"] = {
96769,
97407,
97408,
99667,
99669,
},
["Подать сигнал советнику Белграму"] = {
96770,
},
["4.1 - ZG Event - Nessingwary - Big Cat Knockdown"] = {
96773,
},
["4.1 - ZG Event - Nessingwary - Big Cat Root"] = {
96775,
},
["Подать сигнал Малфуриону Ярости Бури"] = {
96787,
},
["Mor'shan Delivery Credit"] = {
96788,
},
["Благословение Бетекк"] = {
96790,
96802,
97559,
126297,
},
["Бросок ядом"] = {
96797,
107113,
196039,
},
["Tiki Lord Visual"] = {
96798,
96851,
96853,
97147,
97148,
97236,
97237,
},
["Огненная руна Ксилема"] = {
96801,
96808,
},
["Кипящее варево"] = {
96804,
},
["Signal to Malfurion Stormrage 2"] = {
96805,
},
["Малфурион окрыляет!"] = {
96807,
},
["Tiki Torch Visual"] = {
96811,
96994,
97377,
},
["Ледяная руна Ксилема"] = {
96813,
96814,
},
["Темная руна Ксилема"] = {
96815,
96816,
},
["Личонок Ландро"] = {
96817,
},
["Детеныш ночного саблезуба"] = {
96819,
},
["Spirit's Vengeance Cancel"] = {
96821,
},
["Generic Quest Invisibility Detection 12"] = {
96823,
},
["Пламя горна"] = {
96824,
97375,
100613,
100614,
283529,
},
["Таинственная поросль"] = {
96825,
},
["Сбрасывание валунов"] = {
96826,
96833,
},
["Rolling Boulders Summon Left"] = {
96827,
},
["Rolling Boulders Summon Center"] = {
96828,
},
["Rolling Boulders Summon Right"] = {
96829,
},
["Rolling Boulders Visual"] = {
96831,
},
["Generic Quest Invisibility Detection 13"] = {
96832,
},
["Взрывной валун"] = {
96836,
},
["Rolling Boulders Search Effect"] = {
96839,
},
["След ракеты"] = {
96840,
255019,
},
["Vehicle Passenger 1 Dummy"] = {
96841,
},
["[DND] Interaction Spell"] = {
96843,
96921,
},
["Generic Quest Invisibility Detection 15"] = {
96845,
98392,
},
["Blue Doll State"] = {
96847,
},
["Содержимое игрушечной тележки"] = {
96850,
},
["4.1 - ZG Event - Nessingwary - Summon Big Cat Vehicle - Force"] = {
96852,
},
["Ожог тики"] = {
96859,
96861,
},
["[DND] Launch Quest"] = {
96862,
},
["Призыв воздушного змея"] = {
96863,
96866,
199559,
266200,
267038,
},
["Использовать упаковку с двумя воздушными змеями"] = {
96864,
97584,
},
["Blue Cauldron Skybeam"] = {
96867,
},
["Green Cauldron Skybeam"] = {
96868,
},
["Red Cauldron Skybeam"] = {
96869,
},
["Kite String (ACW)"] = {
96870,
},
["Направленный огонь"] = {
96872,
96873,
96882,
96883,
96884,
96886,
97212,
97213,
187110,
187112,
195638,
277469,
277470,
},
["Отражающий щит 3"] = {
96877,
},
["Remove See Quest Invis 10"] = {
96878,
149131,
},
["Вес перышка"] = {
96879,
96881,
97117,
},
["Весы жизни"] = {
96880,
},
["Глаза тики"] = {
96885,
},
["Нестабильный конденсатор молний"] = {
96887,
97119,
},
["Исцеление отряда"] = {
96888,
96893,
96898,
96899,
96900,
96901,
96902,
96903,
96904,
96905,
},
["Вкуснейшая рыба"] = {
96894,
96895,
},
["Вкуснейшее мясо"] = {
96897,
},
["4.1 - ZG Event - Nessingwary - Summon Dirt Mound"] = {
96906,
},
["Тоскливый вой"] = {
96909,
306523,
},
["Ненасыть"] = {
96910,
97126,
},
["Ядожалый иглокол"] = {
96912,
},
["Обжигающие тени"] = {
96913,
150615,
150616,
153224,
153233,
186889,
},
["Огонь Занзила"] = {
96914,
96916,
},
["4.1 - ZG Event - Nessingwary - Create Direhammer's Boots"] = {
96915,
},
["Панцирь Туги"] = {
96919,
},
["Глаза Оку'тара"] = {
96920,
96931,
96932,
97004,
97005,
},
["Гнев Немесиса"] = {
96922,
},
["Титаническая мощь"] = {
96923,
202612,
211740,
214938,
},
["Устройство Каз'горота"] = {
96924,
},
["Призыв летуна Пылающего Клинка"] = {
96925,
},
["4.1 - ZG Event - Nessingwary - Summon Kilnara (Gossip)"] = {
96926,
},
["Благословение Творца"] = {
96927,
96928,
96929,
},
["4.1 - ZG Event - Nessingwary - Summon Kilnara"] = {
96933,
},
["Благословение Каз'горота"] = {
96934,
97127,
},
["Взгляд Оку'тара"] = {
96942,
96946,
97028,
97029,
},
["Тень судьбы"] = {
96945,
96947,
97129,
97130,
},
["Рога Малорна"] = {
96960,
},
["Средоточие некромантии"] = {
96963,
97132,
},
["The Power of Malorne: Summon Stag"] = {
96965,
},
["Пламя жизни"] = {
96966,
97136,
},
["Око пылающей энергии"] = {
96967,
97137,
},
["Разрушения от Оку'тара"] = {
96968,
},
["The Power of Malorne: Stag Light Visual"] = {
96969,
},
["Broken Ground Animkit"] = {
96974,
},
["Рестабилизатор матрицы"] = {
96976,
97138,
},
["Рестабилизированная матрица"] = {
96977,
96978,
96979,
97139,
97140,
97141,
116591,
},
["Сосуд ускорения"] = {
96981,
97143,
},
["Сияние грязных следов"] = {
96982,
},
["4.1 - ZG Event - RC/GG - Summon Bloodlord Mandokir"] = {
96983,
98003,
98477,
98478,
},
["Состояние ледяной завесы"] = {
96986,
},
["Взрыв чудовищного слякоча"] = {
96989,
},
["The Power of Malorne: Guardian's Staff Lightning"] = {
96990,
},
["The Power of Malorne: Guardian's Staff Launch"] = {
96991,
},
["Час настал!"] = {
96993,
},
["Eye of Occu'thar Visual"] = {
96995,
},
["Защитник Лагеря Повстанцев"] = {
96998,
96999,
97011,
97828,
97904,
97917,
98023,
98466,
},
["Йогическое пламя"] = {
97000,
97001,
},
["Призыв Анахроноса"] = {
97006,
97251,
},
["Знак Повелителя Огня"] = {
97007,
97146,
450325,
},
["Квинтэссенция огня"] = {
97008,
97176,
},
["Древнее окаменевшее семечко"] = {
97009,
97177,
},
["Субстанция неугасимого пламени"] = {
97010,
97179,
},
["Посох стража"] = {
97012,
},
["Теневое самопожертвование"] = {
97013,
243260,
346847,
},
["Габ ловит рыбу"] = {
97014,
},
["Cosmetic - Rope (Base -> Right Hand)"] = {
97015,
},
["Большое страшное колдунство"] = {
97016,
133892,
133896,
133898,
},
["Съесть \"Конус холода\""] = {
97020,
97602,
},
["Благоприятная среда"] = {
97021,
101039,
101040,
101041,
101042,
101043,
101044,
101045,
101046,
101047,
},
["Цепи Хаккара"] = {
97022,
97091,
},
["Маска эльфийки крови"] = {
97026,
},
["Маска эльфа крови"] = {
97030,
},
["Sunder Rift Visual"] = {
97031,
},
["Женская маска дренея"] = {
97033,
},
["Мужская маска дренея"] = {
97034,
},
["Женская маска дворфа"] = {
97035,
},
["Sunder Rift Periodic Visual Effect"] = {
97036,
},
["Проклятый артефакт"] = {
97040,
97060,
},
["Мужская маска дворфа"] = {
97054,
},
["Женская маска гнома"] = {
97055,
},
["Мужская маска гнома"] = {
97056,
},
["Женская маска гоблина"] = {
97057,
},
["Мужская маска гоблина"] = {
97058,
},
["Женская маска"] = {
97059,
},
["Мужская маска"] = {
97061,
},
["Маска ночной эльфийки"] = {
97062,
},
["Маска ночного эльфа"] = {
97063,
},
["Горячий нрав"] = {
97064,
98958,
},
["Раскол артефакта"] = {
97065,
},
["Сочащийся яд"] = {
97079,
99130,
172066,
172069,
},
["Оскверненный портал"] = {
97081,
},
["Anachronos Vision Initialize"] = {
97090,
},
["Страшная маска тики"] = {
97095,
100315,
},
["Женская маска орка"] = {
97096,
},
["Мужская маска орка"] = {
97097,
228687,
},
["Venom Totem Beam Center"] = {
97098,
},
["Ruby Rides Vehicle"] = {
97101,
},
["Угощение для Рубишки"] = {
97102,
},
["Женская маска таурена"] = {
97107,
},
["Мужская маска таурена"] = {
97108,
},
["Женская маска тролля"] = {
97109,
},
["Мужская маска тролля"] = {
97111,
},
["Женская маска нежити"] = {
97112,
},
["Мужская маска нежити"] = {
97113,
},
["Женская маска воргена"] = {
97115,
470377,
},
["Мужская маска воргена"] = {
97116,
},
["Egg Satchel"] = {
97118,
98924,
98955,
99264,
},
["Fire Attacker Portal"] = {
97124,
},
["Опаляющее перо"] = {
97128,
98734,
98761,
},
["Большая и страшная маска из тыквы"] = {
97133,
},
["Страшная шляпа ведьмы"] = {
97134,
},
["Children's Costume Aura"] = {
97135,
},
["Страшная маска из тыквы"] = {
97144,
},
["Женская маска мурлока"] = {
97150,
},
["Clean Up Stink Bomb Quest Credit"] = {
97157,
},
["Мужская маска мурлока"] = {
97159,
},
["Женская маска наги"] = {
97162,
},
["Мужская маска наги"] = {
97163,
},
["Женская маска огра"] = {
97165,
},
["Мужская маска огра"] = {
97166,
},
["Женская маска врайкула"] = {
97167,
},
["Fire Revenant Spawn"] = {
97168,
},
["Мужская маска врайкула"] = {
97169,
},
["Мертвая зона"] = {
97170,
97171,
97600,
101360,
135147,
137226,
137227,
137228,
137229,
137230,
137231,
137232,
159952,
},
["Тени Хаккара"] = {
97172,
97173,
},
["Powder Keg TEST"] = {
97175,
},
["Зеленый газ"] = {
97180,
},
["Паутинная нить"] = {
97182,
97196,
98148,
98149,
98153,
98623,
100535,
},
["Накормить детеныша леопарда"] = {
97188,
},
["Тролль бдыжь!"] = {
97198,
97199,
97252,
118650,
118651,
127342,
},
["hotfixmejjs5"] = {
97200,
},
["Пряжа огненной паутины"] = {
97202,
99615,
99616,
99617,
99822,
208498,
212057,
},
["Silver Bullet X-831 Rocket Loop Sound"] = {
97203,
},
["Сильный взрыв"] = {
97206,
},
["Анимация парения"] = {
97207,
},
["Освобождение Хаккара"] = {
97209,
},
["Grimfeather Kill Credit"] = {
97214,
},
["Ехать по ракетной дороге"] = {
97227,
},
["Клич стаи"] = {
97240,
100841,
100846,
100847,
100848,
1214078,
1214084,
},
["Перо королевы птиц"] = {
97241,
97324,
100893,
},
["Call the Flock: Summon Goldwing Hawk"] = {
97242,
},
["Опаляющий топот"] = {
97243,
},
["Call the Flock: Fly"] = {
97249,
},
["Щит души"] = {
97250,
109964,
114908,
157017,
231388,
232761,
352994,
},
["Призыв Дозорного Времени"] = {
97257,
},
["New Class Passive Resource Transform"] = {
97263,
},
["Сконцентрированность"] = {
97265,
},
["[DND] Voodoo Zombie - 00"] = {
97266,
98042,
},
["[DND] Voodoo Zombie - 01"] = {
97268,
},
["Call the Flock: Summon Alpine Songbird"] = {
97269,
},
["Call the Flock: Summon Forest Owl"] = {
97270,
},
["[DND] Voodoo Zombie Survivor - 01"] = {
97273,
98044,
},
["[DND] Voodoo Zombie Survivor - 02"] = {
97274,
},
["Call the Flock: Spin"] = {
97280,
},
["Shade Visual"] = {
97285,
},
["Потустороннее присутствие"] = {
97291,
},
["Initialization Timer Aura"] = {
97292,
},
["[ph] Bwemba Cleanse Serpent Poison Credit"] = {
97295,
},
["[DND] Voodoo Zombie - XX"] = {
97296,
},
["Призвать искаженного духа"] = {
97297,
97302,
},
["Обжигающий плевок"] = {
97306,
100516,
119433,
119434,
142650,
152183,
152184,
229398,
280439,
392471,
},
["Boss Emote Anachronos 01"] = {
97310,
},
["Boss Emote Anachronos 02"] = {
97311,
},
["Boss Emote Anachronos 03"] = {
97312,
},
["Lava Burster Transform"] = {
97313,
97562,
},
["Boss Emote Anachronos 04"] = {
97314,
},
["Призыв аманийского похитителя"] = {
97316,
},
["Похищенный"] = {
97318,
177132,
},
["Поглощение искаженного духа"] = {
97321,
},
["[DND] Ring"] = {
97322,
98383,
99072,
99111,
99113,
99394,
99406,
99585,
99630,
99636,
99637,
99651,
99797,
230296,
230299,
230300,
230301,
230302,
230303,
230304,
230305,
230306,
230307,
230308,
230309,
230310,
230311,
230312,
230313,
230314,
230315,
230316,
230317,
230318,
230319,
230320,
281099,
290802,
290809,
296124,
296125,
296130,
296131,
319477,
319478,
319479,
319480,
319482,
319483,
319484,
319485,
},
["Eye of the Inferno Effect"] = {
97325,
},
["Нестабильный пламенный щит"] = {
97329,
97333,
},
["Unstable Flame Shield Visual"] = {
97331,
},
["Малая жреческая маска"] = {
97332,
},
["Нейтрализатор зелий"] = {
97337,
},
["Защитник гильдии"] = {
97340,
97341,
},
["HMC - Test Spell"] = {
97343,
},
["Сильные ветра"] = {
97344,
455631,
},
["Treants Aflame"] = {
97345,
},
["Поглощающие ветра"] = {
97346,
},
["Управление орком-сиротой"] = {
97353,
},
["Огненный сторожевой гиппогриф"] = {
97359,
},
["4.1 - ZG Event - FL/Bam - Summon Venoxis - Force Cast"] = {
97365,
},
["Призыв поглощающих ветров"] = {
97366,
},
["4.1 - ZG Event - FL/Bam - Summon Venoxis - Gossip Trigger"] = {
97367,
},
["Пауки атакуют"] = {
97369,
},
["Укус паука"] = {
97370,
154447,
202914,
202933,
233022,
},
["Rocketway Quest Credit"] = {
97376,
},
["Подать сигнал леди Сильване"] = {
97381,
},
["Signal to Lady Sylvanas 2"] = {
97382,
},
["Подать сигнал послу Печаль Солнца"] = {
97384,
},
["Размять травы"] = {
97386,
97603,
},
["Упряжной конь"] = {
97390,
},
["Коновязь боевого отряда"] = {
97394,
},
["Призыв жаб"] = {
97398,
126244,
},
["Использовать коновязь"] = {
97401,
},
["Призыв коня к коновязи"] = {
97402,
},
["Добровольный выход"] = {
97405,
97661,
97928,
98154,
},
["Signal to Lady Sylvanas 3"] = {
97413,
},
["Ping All Actors II"] = {
97414,
},
["Player Summon Time Watcher"] = {
97415,
},
["Зыбкий барьер"] = {
97417,
},
["Оседлать жадного кобольда"] = {
97418,
},
["Boss Emote Anachronos 05"] = {
97419,
},
["Boss Emote Anachronos 06"] = {
97420,
},
["Remove Climbing Tree Aura (Tree)"] = {
97422,
},
["Призвать жадного кобольда"] = {
97423,
},
["Парение Килнары"] = {
97428,
97459,
},
["Player Summon Azeroth"] = {
97458,
},
["Remove See Quest Invis 11"] = {
97467,
},
["Has Quest Invis 11"] = {
97468,
},
["Accept Kill Cat? Quest"] = {
97473,
},
["[DND] Complete Quest"] = {
97478,
97856,
},
["Чистокровный огнеястреб"] = {
97493,
},
["Огнеястреб Скверны"] = {
97501,
},
["Освежающий поток"] = {
97502,
97505,
},
["Кокон пеплопряда"] = {
97503,
97535,
97539,
},
["Сверхкороткая задержка перед катапультированием"] = {
97504,
},
["[DND] 4.1 - ZG Event - Flight"] = {
97506,
98026,
},
["Усиленное сокрушение"] = {
97510,
},
["Стрела с кипящим ядом"] = {
97515,
},
["Благословение Эссины"] = {
97517,
210633,
},
["Призыв плененного хиджальского друида"] = {
97518,
97986,
},
["Halazzi Achievement Spell"] = {
97519,
},
["Has Quest Invis 12"] = {
97522,
},
["Remove See Quest Invis 12"] = {
97525,
},
["4.1 - ZG Event - Booty Bay - Ghaliri Aura"] = {
97528,
},
["4.1 - ZG Event - Booty Bay - Ghaliri Aura Pulse"] = {
97529,
},
["4.1 - ZG Event - Booty Bay - Ghaliri Aura Result"] = {
97530,
},
["Способности Налоракка"] = {
97531,
},
["Урон кокону пеплопряда"] = {
97532,
},
["Boss Emote Anachronos 07"] = {
97533,
},
["Ping Azeroth"] = {
97534,
},
["Summon Lava Parasite Timer, NW"] = {
97540,
},
["Summon Lava Parasite Timer, N"] = {
97541,
},
["Summon Azeroth Bunny"] = {
97542,
},
["Summon Lava Parasite Timer, NE"] = {
97543,
},
["Азерот в огне"] = {
97546,
},
["Summon Azeroth Burning"] = {
97548,
},
["Говорить/сказать"] = {
97553,
},
["Использовать \"золото дураков\""] = {
97554,
},
["Золото дураков"] = {
97555,
473841,
473857,
473883,
473885,
},
["Порочный огнеястреб"] = {
97560,
},
["Призыв темной стражницы"] = {
97561,
},
["Boss Emote Anachronos 08"] = {
97563,
},
["Охранная ловушка с цепями"] = {
97564,
},
["Ловушка с цепями"] = {
97565,
},
["Boss Emote Anachronos 09"] = {
97566,
},
["Boss Emote Anachronos 10"] = {
97567,
},
["Boss Emote Anachronos 11"] = {
97568,
},
["Boss Emote Anachronos 12"] = {
97569,
},
["Boss Emote Anachronos 13"] = {
97570,
},
["Огонь свечи кобольда"] = {
97571,
276422,
},
["Lava Burster Base"] = {
97572,
},
["Class Specific Boss Emote"] = {
97573,
},
["360 Defensive Abilities"] = {
97574,
},
["Player Summon Big Clone"] = {
97575,
},
["Summon Big Clone"] = {
97576,
},
["Состояние корзины"] = {
97577,
},
["Reverse Cast Mirror Image II"] = {
97578,
},
["Ping Camera Target"] = {
97580,
},
["Дикий ящер"] = {
97581,
},
["4.1 - ZG Event - Bravo Company Tech"] = {
97582,
},
["Bwemba Broadcast"] = {
97585,
},
["Оковы стража"] = {
97586,
97607,
97991,
97994,
97996,
},
["Носитель посоха Ноздорму"] = {
97589,
},
["Boss Emote Anachronos 14"] = {
97594,
},
["Boss Emote Anachronos 15"] = {
97595,
},
["Ping Camera II"] = {
97596,
},
["Взгляд воина-призрака"] = {
97597,
},
["Самосозерцание"] = {
97606,
146323,
343729,
},
["[DND] 4.1 - ZG Event - FL/Bam - Sick Dwarf"] = {
97608,
},
["Отпустить сироту"] = {
97611,
98288,
98291,
},
["Kite Credit"] = {
97612,
97613,
},
["Ice Cream Credit"] = {
97614,
97615,
},
["Призвать Огнеплета"] = {
97617,
},
["Pyrachnis: Remove Poison"] = {
97623,
},
["Tarecgosa Scene Initialize"] = {
97624,
},
["[DND] 4.1 - ZG Event - Bwemba Ghost Aura"] = {
97625,
},
["[DND] 4.1 - ZG Event - Big Cat Glowing Eyes Aura"] = {
97626,
},
["Кровяные черви"] = {
97627,
97628,
97630,
},
["[DND] 4.1 - ZG Evet - Cat Hunter Spawn Check"] = {
97632,
},
["Призыв Таресгосы"] = {
97633,
98201,
99808,
99871,
100013,
},
["Summon Camera"] = {
97635,
97718,
98065,
98567,
102493,
102805,
105971,
},
["Детеныш ледопарда Зимних Ключей"] = {
97638,
},
["Ride Vehicle - Seat 2"] = {
97641,
},
["Хлещущий ветер"] = {
97647,
97648,
97824,
97826,
114089,
147051,
172343,
309418,
382817,
417748,
},
["Вызвать смерч"] = {
97649,
208037,
},
["Boss Emote Tarecgosa 00"] = {
97655,
},
["Ride Vehicle - Seat 3"] = {
97656,
133312,
},
["Boss Emote Tarecgosa 01"] = {
97657,
},
["Boss Emote Tarecgosa 02"] = {
97658,
},
["Boss Emote Tarecgosa 03"] = {
97659,
},
["Signal to Despawn Orphan (H)"] = {
97660,
},
["Тяжелые ожоги"] = {
97664,
156404,
},
["Completion Aura"] = {
97669,
},
["Зачарованная мазь"] = {
97670,
},
["Conclusion Timer Aura"] = {
97677,
},
["Облик огненной кошки"] = {
97678,
},
["Облик огненного скорпиона"] = {
97679,
},
["Force Cast Summon Orphan (A)"] = {
97680,
},
["Force Cast Summon Orphan (H)"] = {
97683,
},
["Сила пламени"] = {
97684,
},
["Призыв аманийской рыси"] = {
97686,
},
["Ледяная вспышка - наведение"] = {
97693,
},
["Periodic Ping Aura"] = {
97695,
},
["Ring Out Achievement"] = {
97696,
97697,
},
["Дым вулкана"] = {
97699,
},
["Ярость Рагнароса"] = {
97701,
97903,
101107,
101108,
101109,
101110,
},
["4.1 - ZG Event - Bwemba Says [DND]"] = {
97705,
},
["Cosmetic - Swing (High/High Mount/Sit Chair Low)"] = {
97706,
},
["EoE Cutscene Initialize"] = {
97707,
},
["Вневременное око"] = {
97708,
},
["Scene Summon Script AURA"] = {
97711,
},
["4.1 - ZG Event - EDL/HH - Summon Zanzil"] = {
97712,
},
["Teleport Timer"] = {
97713,
132032,
132034,
},
["Flashback Screen Effect"] = {
97715,
},
["Призвать Аригоса"] = {
97722,
98636,
},
["Teleport Deathwing"] = {
97726,
},
["Teleport Arygos"] = {
97727,
},
["[DND] Voodoo Zombie - 01a"] = {
97728,
98050,
},
["[DND] Voodoo Zombie - 02a"] = {
97731,
},
["Руна защиты от огня"] = {
97732,
97750,
97751,
97761,
97762,
97763,
97764,
97765,
97766,
97767,
97768,
97769,
97770,
97771,
97772,
100336,
100337,
},
["Призsd освобожденного огненного яростня"] = {
97733,
},
["Summon Unbound Flamerager Aura"] = {
97734,
},
["Нестабильное ядро"] = {
97735,
},
["Ohgan'aka Rope (LH)"] = {
97736,
},
["Ohgan'aka Rope (RH)"] = {
97737,
},
["4.1 - ZG Event - EDL/HH - Summon Zanzil - Force Cast"] = {
97739,
},
["Духовное направление"] = {
97749,
1250818,
1293772,
1293784,
},
["Сила солнца"] = {
97752,
165606,
171503,
222010,
242544,
303234,
305930,
1252877,
1258205,
},
["Interact With Rune 1"] = {
97753,
},
["Interact With Rune 2"] = {
97754,
},
["Interact With Rune 3"] = {
97755,
},
["Interact With Rune 4"] = {
97756,
},
["Interact With Rune 5"] = {
97757,
},
["Interact With Rune 6"] = {
97758,
},
["Flame Protection Runes Extinguished Credit"] = {
97773,
},
["Лавовый всплеск"] = {
97774,
97775,
},
["Детеныш кнутохвоста"] = {
97779,
},
["Сигнальное ружье"] = {
97795,
97796,
98311,
230007,
230270,
230342,
230344,
268951,
268959,
269514,
427994,
428000,
},
["Lashtail Hatchling: Bone in Mouth Visual"] = {
97801,
},
["Lashtail Hatchling: Throw Bone"] = {
97803,
},
["Ping Actors"] = {
97804,
285774,
292202,
},
["Lashtail Hatchling Passive"] = {
97809,
},
["Взрыв солнечного ядра"] = {
97820,
},
["Меченный Бездной"] = {
97821,
177303,
277754,
281184,
299171,
},
["Wave 1 Aggro Proc"] = {
97848,
},
["Wave 2 Aggro Proc"] = {
97849,
},
["Wave 3 Aggro Proc"] = {
97850,
},
["Wave 4 Aggro Proc"] = {
97851,
},
["4.1 - ZG Event - Booty Bay - Warning Booty Bay Quest Complete [DND]"] = {
97859,
},
["4.1 - ZG Event - Cancel Bwemba Aura [DND]"] = {
97864,
},
["Supplicant Channeling (Channel Anim)"] = {
97865,
},
["[DND] Ring Master"] = {
97866,
},
["Wounded Defender Healed Credit"] = {
97867,
},
["Wounded Defender Healing Tracker Proc"] = {
97868,
113376,
120152,
},
["Wounded Defender Heal Tracker Dummy"] = {
97869,
113377,
},
["Boss Emote Arygos 01"] = {
97878,
98657,
},
["Ping Deathwing 01"] = {
97879,
},
["Boss Emote Deathwing 01"] = {
97880,
},
["Boss Emote Deathwing 02"] = {
97881,
},
["Boss Emote Arygos 02"] = {
97883,
98660,
},
["Пылающие когти"] = {
97884,
99002,
395097,
},
["Central Flame Protection Shield"] = {
97885,
},
["Защита Старокрона"] = {
97890,
},
["Melissa (Adarrah) Achievement Aura"] = {
97905,
},
["Mawago (Mannuth) Achievement Aura"] = {
97906,
},
["Tyllan (Brennan) Achievement Aura"] = {
97907,
},
["Micah (Christian) Achievement Aura"] = {
97908,
},
["Arinoth (Darwen) Achievement Aura"] = {
97909,
},
["Kaldrick (Deez) Achievement Aura"] = {
97910,
},
["Lenzo (Fudgerick) Achievement Aura"] = {
97911,
},
["Melasong (Galathryn) Achievement Aura"] = {
97912,
},
["Harald (Gunter) Achievement Aura"] = {
97913,
},
["Relissa (Hollee) Achievement Aura"] = {
97914,
},
["Eulinda (Kyren) Achievement Aura"] = {
97915,
},
["Rosa (Mitzi) Achievement Aura"] = {
97916,
},
["4.1 - ZG Event Phase - Remove"] = {
97918,
},
["Furnace Fire A"] = {
97921,
},
["Ping Deathwing 02"] = {
97923,
},
["Boss Emote Deathwing 03"] = {
97924,
},
["Boss Emote Deathwing 04"] = {
97925,
},
["Boss Emote Deathwing 05"] = {
97926,
},
["Призыв пламерожденного разрушения"] = {
97935,
},
["[DND] Bwemba Root"] = {
97936,
},
["Deathwing Transform"] = {
97939,
},
["Arygos Transform"] = {
97940,
},
["Высокий огонь"] = {
97943,
97944,
},
["4.1 - ZG Event - Bwemba Says - Location [DND]"] = {
97946,
},
["4.1 - ZG Event - Bwemba Says - Location (Bunny)[DND]"] = {
97947,
},
["Возврат флага"] = {
97952,
},
["Сковывающая сеть"] = {
97955,
97959,
1292811,
1292817,
1293369,
1293454,
1293458,
},
["A Ritual of Flame: Power Bar (Player)"] = {
97956,
},
["Cosmetic Magic Aura"] = {
97960,
},
["Оплетающая сеть"] = {
97961,
},
["Пульсирующие теплые потоки"] = {
97963,
97966,
97968,
98579,
98586,
98835,
101851,
},
["Теплые потоки"] = {
97964,
97965,
97967,
98501,
98502,
98575,
98578,
98585,
98833,
98834,
},
["Слава племени Зандалар"] = {
97969,
97970,
97971,
97972,
},
["The Sanctuary Must Not Fall: Summon Malorne"] = {
97976,
},
["Благословение предков племени Зандалар"] = {
97977,
},
["Древний страж"] = {
97978,
97980,
},
["Enable Tower Assault Unit Frame"] = {
97982,
},
["Тектонические пластины"] = {
97987,
},
["Слабое землетрясение"] = {
97988,
},
["Suicide (No Log, Very Bloody, No Red State)"] = {
97997,
},
["Periodic Bloody Explosion Self Fear Suicide"] = {
97998,
},
["Зловещий блеск паутины"] = {
97999,
},
["Призывание предков"] = {
98000,
},
["Огненные каскады"] = {
98002,
98030,
98031,
98035,
100378,
114684,
114685,
114686,
120320,
120321,
120322,
120353,
127468,
},
["Защитник Гром'гола"] = {
98004,
98005,
98009,
98011,
98012,
98013,
98022,
98470,
},
["Тотем духовной связи"] = {
98007,
98008,
151175,
151203,
151211,
304273,
304278,
304281,
325174,
},
["Вулканическое рождение"] = {
98010,
99570,
},
["Ледяная печать"] = {
98015,
},
["Духовная связь"] = {
98017,
98020,
98021,
110548,
117543,
117544,
117545,
117546,
117547,
117548,
117549,
117687,
117688,
121068,
121070,
121071,
121072,
121089,
121091,
121111,
121112,
136763,
136765,
144226,
144227,
150771,
151191,
151231,
151293,
151294,
204314,
242479,
336726,
338060,
398337,
},
["Печать Смерти"] = {
98018,
},
["Взрыв печати"] = {
98024,
98028,
98037,
98039,
},
["See Kalecgos"] = {
98029,
},
["Глоток магмы"] = {
98034,
},
["Огненный дождь"] = {
98036,
99818,
100154,
248358,
393569,
393588,
393593,
399690,
426785,
426788,
426789,
426795,
426843,
426844,
426977,
},
["Forlorn Spire Assault Credit"] = {
98041,
},
["Fire Druid: Summon Hamuul"] = {
98046,
},
["Fire Druid: Summon Leyara"] = {
98047,
},
["Summon Forlorn Spire Assault Camera"] = {
98048,
},
["Fire Druid: Burn"] = {
98049,
},
["Weather - Blizzard"] = {
98051,
98062,
},
["Forlorn Spire Assault Phase Timer"] = {
98052,
},
["Teleport: Forlorn Spire, Post Assault"] = {
98053,
},
["Вливание пламени"] = {
98054,
98059,
},
["Emergency Extraction Initialize"] = {
98061,
},
["Тлеющие корни"] = {
98064,
98078,
100146,
100555,
100556,
100559,
100643,
100658,
},
["Ping 01"] = {
98074,
},
["Ногастик"] = {
98079,
},
["Fire Druid: Summon Hyjal Protector"] = {
98082,
},
["Flame Protection Rune Burst"] = {
98085,
},
["Boss Emote Kalecgos 01"] = {
98086,
98689,
},
["Temp Portal to Hyjal"] = {
98092,
},
["Разрушающая сила растений"] = {
98103,
},
["Summon Portal 00 (MAIN)"] = {
98105,
},
["Дыхание Цветика"] = {
98106,
98107,
98110,
98111,
},
["Summon Portal 01"] = {
98113,
},
["Призвать желудь"] = {
98114,
},
["Summon Portal 02"] = {
98116,
},
["Summon Portal 03"] = {
98117,
},
["Summon Portal 04"] = {
98118,
},
["Summon Portal 05"] = {
98119,
},
["Twilight Wyrmkin Transform"] = {
98120,
},
["Summon Wyrmkin Bunny (MAIN)"] = {
98121,
},
["Arcane Explosion Visual (Large)"] = {
98122,
},
["Summon Wyrmkin Bunny 01"] = {
98127,
},
["Summon Wyrmkin Bunny 02"] = {
98128,
},
["Summon Wyrmkin Bunny 03"] = {
98129,
},
["Summon Wyrmkin Bunny 04"] = {
98130,
},
["Summon Wyrmkin Bunny 05"] = {
98131,
},
["Twilight Spellweaver Transform"] = {
98134,
},
["Призыв фрагмента Риолита"] = {
98135,
98136,
},
["Разлом копья"] = {
98137,
98139,
99077,
99078,
99101,
99198,
},
["Сумеречный луч"] = {
98138,
105249,
105263,
107965,
110286,
434145,
},
["Boss Emote Kalecgos 02"] = {
98140,
98690,
},
["Молельщик - поддержание эффекта"] = {
98141,
},
["Призвать огненного плеточника"] = {
98144,
98212,
98220,
98298,
},
["[DND] 4.1 - ZG Event - Bwemba Float Aura"] = {
98145,
},
["Призыв каменных элементалей"] = {
98146,
},
["Призыв огонька"] = {
98151,
153013,
153029,
278179,
282627,
282628,
282631,
284643,
284658,
},
["Emergency Extraction Triggered Script"] = {
98152,
},
["Магматическая ловушка"] = {
98159,
98164,
98170,
98171,
98172,
98179,
282038,
284373,
284374,
},
["Wisp to Portal Pulse Aura"] = {
98161,
},
["Portal to Wisp Response"] = {
98162,
},
["Wyrmkin Pre-Beam Effect"] = {
98163,
},
["Twilight Beam - Left Front"] = {
98165,
},
["Twilight Beam - Right Front"] = {
98166,
},
["Twilight Beam - Rear"] = {
98167,
},
["Kalecgos Beam Impact"] = {
98173,
},
["Arcane Barrage Visual"] = {
98174,
},
["Взрыв магматической ловушки"] = {
98175,
},
["Создать крысу под прикрытием"] = {
98177,
},
["Создать крысу"] = {
98178,
},
["Бросить крысу"] = {
98181,
128806,
148092,
},
["Призыв лавового землероя"] = {
98182,
},
["Призыв поджарка"] = {
98183,
},
["Summon Firekin Aura"] = {
98184,
},
["Волна огня"] = {
98185,
98205,
98206,
98210,
100992,
264099,
264282,
369025,
395557,
395558,
},
["Portal Closed Credit"] = {
98186,
160712,
},
["Small Threat Towards Hyjal Wisp"] = {
98187,
},
["Lava Burster Flower"] = {
98189,
},
["Dead Anim"] = {
98190,
},
["Пыльца магмолии"] = {
98191,
},
["Portal Wisp Guardian Aura"] = {
98193,
},
["Twilight Bomb Cast Aura"] = {
98194,
},
["Boss Emote Twilight 01"] = {
98195,
},
["Arcane Blaster Orb"] = {
98196,
98199,
},
["Boss Emote Kalecgos Struggle"] = {
98197,
},
["Boss Emote Twilight 03"] = {
98198,
},
["Teleport Tarecgosa"] = {
98200,
},
["Reverse Cast Invis Beam"] = {
98202,
98828,
102532,
102816,
102841,
104558,
105273,
105286,
108021,
108073,
110342,
110991,
111037,
},
["Tarecgosa Transform"] = {
98203,
98610,
},
["Есть крыса"] = {
98208,
},
["Summon Bomb Bunny"] = {
98209,
},
["Вытягивание фиолетовой сущности"] = {
98213,
},
["Purple Lightning Periodic"] = {
98215,
},
["Крысиные земли"] = {
98216,
},
["Призыв удавливающей лозы"] = {
98217,
},
["Summon Bomb LIGHTNING Bunny"] = {
98225,
},
["Удержание равновесия"] = {
98226,
},
["Отбрасывание оружия в левой руке"] = {
98227,
},
["Bomb Pulse Visual"] = {
98230,
},
["Bomb Pulse"] = {
98231,
},
["Taunt Nearest Attacker"] = {
98234,
},
["Приманивание крысы"] = {
98238,
},
["Кровавое бешенство"] = {
98239,
143440,
143442,
144067,
147300,
149336,
156093,
156094,
156100,
160227,
185554,
198388,
203961,
203962,
209037,
214789,
216282,
221796,
250556,
250557,
250558,
250559,
253194,
254901,
265069,
265633,
269093,
277592,
278901,
317672,
340374,
340375,
377965,
378739,
407412,
444055,
453919,
467769,
1248073,
1248074,
1255765,
1256272,
1260192,
1260193,
1264342,
1264343,
1265063,
1270875,
1295071,
1331311,
1331312,
},
["Взрыв теней"] = {
98240,
118756,
156280,
184234,
204961,
208257,
273086,
442465,
},
["Схватить крысу"] = {
98241,
},
["Пережевывание крысы"] = {
98242,
},
["Smothering Grasp: Ride Vehicle"] = {
98243,
},
["Удушающая хватка"] = {
98244,
98246,
},
["Легендарная сосредоточенность"] = {
98245,
},
["Удушающее погружение"] = {
98248,
},
["Volcano Base"] = {
98250,
},
["Ride Vehicle (Bypass Immunities)"] = {
98251,
},
["Эпическая сосредоточенность"] = {
98252,
},
["Редкая сосредоточенность"] = {
98253,
},
["Необычная сосредоточенность"] = {
98254,
},
["Boss Emote Kalecgos 03"] = {
98257,
98692,
},
["Горькая пилюля"] = {
98261,
},
["Проток лавы"] = {
98265,
},
["Призыв смертного ложа Таресгосы"] = {
98267,
},
["Пылающий голод"] = {
98268,
98283,
98284,
99200,
196432,
364454,
},
["Жертва Таресгосы"] = {
98271,
98425,
},
["Атака Таресгосы"] = {
98273,
},
["Force Worgen Altered Form"] = {
98274,
},
["Bomb Explosion Pulse"] = {
98278,
},
["Сила Амани"] = {
98279,
98308,
},
["Легкое кровопускание"] = {
98282,
},
["Легкий рывок"] = {
98292,
},
["Призыв подземного магмачервя"] = {
98294,
},
["Бурление"] = {
98296,
261553,
300407,
420507,
},
["Призвать Авриллу"] = {
98299,
},
["Voluntary Exit Aura"] = {
98301,
100227,
102495,
102817,
104547,
108017,
108072,
110359,
110997,
111052,
113739,
},
["Camouflage Impact"] = {
98306,
98312,
},
["Линия огня"] = {
98315,
98316,
125391,
125392,
125399,
133606,
133607,
133609,
185886,
185897,
464431,
466658,
466663,
467419,
467423,
469940,
469943,
469944,
},
["Взрыв головы: Кровавое месиво"] = {
98328,
},
["Лавовое семя"] = {
98333,
98495,
98497,
98498,
98520,
100141,
},
["Has Quest Invis 13"] = {
98345,
},
["Pulse Quest Invis 13"] = {
98347,
},
["Remove See Quest Invis 13"] = {
98349,
},
["Сверкание детеныша ледопарда"] = {
98350,
},
["Summon Attachment Point 1"] = {
98351,
},
["Remove See Quest Invis 14"] = {
98353,
},
["Pulse Quest Invis 14"] = {
98354,
},
["[DND] Has Direhammer's Boots"] = {
98356,
},
["Pulse Quest Invis 15"] = {
98362,
},
["Has Quest Invis 15"] = {
98363,
},
["Remove See Quest Invis 15"] = {
98364,
},
["Summon Attachment Point 2"] = {
98368,
},
["Дикий шквал"] = {
98369,
98370,
98371,
100995,
100996,
1235623,
1235625,
1235635,
1235638,
1235641,
1270809,
1296649,
},
["Призыв возрожденного древа"] = {
98372,
},
["Summon Bunny Force Cast"] = {
98373,
},
["Облик скорпиона"] = {
98379,
},
["Мороженое сироты"] = {
98381,
},
["Оплели!"] = {
98384,
},
["Form Controller"] = {
98386,
},
["At One Phase Aura"] = {
98389,
},
["Проверка проходимости"] = {
98399,
143430,
147126,
147130,
},
["Призыв огнедышащей гончей"] = {
98401,
455476,
},
["Рост желудя"] = {
98403,
},
["Elemental Ice Cream 1"] = {
98404,
},
["Отрубленная голова лазурной селедки"] = {
98414,
},
["The Furnace: Summon Rappelling Bunny"] = {
98428,
},
["The Furnace: Rope Visual"] = {
98429,
},
["The Furnace: Force Rope Visual"] = {
98430,
},
["The Furnace: Cancel Rope Visual"] = {
98431,
},
["At One Initialize"] = {
98432,
},
["Generic Quest Invisibility Detection 16"] = {
98433,
},
["Эссенция дракона"] = {
98437,
},
["Эссенция Таресгосы"] = {
98439,
100169,
},
["[DND] Generate Threat"] = {
98442,
},
["Огненный циклон"] = {
98443,
},
["Врайкульский рог для вина"] = {
98444,
98569,
},
["Застыть в янтаре"] = {
98445,
},
["Заколдованный боевой барабан"] = {
98447,
98556,
},
["Пламенные семена"] = {
98450,
98620,
},
["Горящие шары"] = {
98451,
98565,
},
["Вулканический огонь"] = {
98462,
98463,
},
["Кипящая кислота"] = {
98471,
99647,
99934,
99974,
165669,
260021,
},
["Пылающая скорость"] = {
98473,
99414,
},
["Огненная коса"] = {
98474,
},
["Прыгучее пламя"] = {
98476,
98535,
101165,
101222,
369939,
370901,
370917,
389213,
394917,
403834,
403853,
404308,
404363,
404367,
404368,
404383,
},
["На привязи"] = {
98479,
103169,
111353,
111354,
261806,
294461,
317436,
333229,
337114,
337727,
347929,
347930,
},
["Summon Effect Vehicle"] = {
98480,
},
["Shield: Arcane Blue"] = {
98481,
},
["Изначальное изгнание"] = {
98482,
},
["Qualifying Aura"] = {
98486,
},
["Tarecgosa intro Triggered Script"] = {
98487,
},
["Нагретый вулкан"] = {
98493,
},
["Взрыв метеорита"] = {
98508,
98529,
98817,
},
["Термометр Толо"] = {
98511,
},
["How Hot: Northwestern Credit"] = {
98514,
},
["How Hot: Northeastern Credit"] = {
98515,
},
["How Hot: Central Credit"] = {
98516,
},
["Жаркое пекло"] = {
98518,
134664,
147878,
147879,
147880,
147881,
151675,
151680,
151701,
151742,
151744,
151774,
263440,
270021,
346506,
},
["Capture Point Flag Visual - Alliance Controlled"] = {
98519,
},
["How Hot: Northwestern Pool Trigger Aura"] = {
98521,
},
["How Hot: Northeastern Pool Trigger Aura"] = {
98522,
},
["How Hot: Central Pool Trigger Aura"] = {
98523,
},
["Рушащаяся скала"] = {
98524,
127256,
},
["Предупреждение о метеоре"] = {
98525,
},
["Capture Point Flag Visual - Horde Controlled"] = {
98527,
},
["Панцирь вымершей черепахи"] = {
98533,
},
["Горящий метеор"] = {
98534,
99071,
99073,
99076,
99083,
99133,
99146,
99566,
155158,
175396,
175811,
175814,
394776,
420219,
420220,
},
["Capture Point Flag Visual - Alliance Contested"] = {
98543,
},
["Invis Detection Swap"] = {
98544,
},
["Capture Point Flag Visual - Horde Contested"] = {
98545,
},
["Generic Quest Invisibility Detection 17"] = {
98546,
},
["Использовать заколдованный боевой барабан"] = {
98547,
},
["Призвать искру Риолита"] = {
98552,
98553,
},
["Capture Point Flag Visual - Neutral"] = {
98554,
},
["Capture Point Flag - Neutral State"] = {
98555,
},
["Призвать осколок брони"] = {
98557,
98558,
},
["Древний янтарь"] = {
98560,
},
["Alignment Initialize"] = {
98563,
},
["Generic Quest Invisibility Detection 18"] = {
98564,
},
["Птенец терродактиля"] = {
98571,
98576,
98577,
98582,
},
["Горящий шар"] = {
98583,
98584,
},
["Фигурка вуду"] = {
98587,
98588,
},
["Призвать Анрен"] = {
98590,
},
["Elemental Backwards Death"] = {
98591,
},
["Собрать сущность драконов Пустоты"] = {
98592,
},
["Ярость преисподней"] = {
98596,
},
["Alignment Skybox Effect"] = {
98599,
},
["Кольцо"] = {
98600,
98602,
98609,
98611,
98617,
98621,
98622,
98625,
98627,
98998,
305058,
305059,
305062,
305063,
305064,
305065,
356500,
356502,
356504,
426965,
},
["Заклинание Калесгоса"] = {
98603,
},
["Clone Transform Prep"] = {
98604,
},
["Kalecgos Transform"] = {
98612,
},
["Защита Тизали"] = {
98613,
},
["Защита Толо и Анрен"] = {
98614,
},
["Отметить местность"] = {
98616,
},
["Выброс паутины"] = {
98618,
434824,
434831,
439469,
441173,
},
["Огненные крылья"] = {
98619,
98624,
98630,
170819,
170820,
221844,
},
["Противоптичий гарпун"] = {
98628,
},
["Feather Explosion"] = {
98629,
},
["Действие противоптичьего гарпуна"] = {
98633,
},
["Призыв площадки Таресгосы"] = {
98634,
},
["Carry Fire Hawk Egg Cancel"] = {
98637,
},
["Яйцо огнеястреба"] = {
98638,
},
["Лужа огня"] = {
98639,
98658,
98659,
98714,
269155,
269402,
},
["Периодический рост"] = {
98640,
},
["The Sanctuary Must Not Fall: Summon Controller"] = {
98644,
},
["The Sanctuary Must Not Fall: Summon Rhyolith"] = {
98645,
},
["Ping Demon Creator"] = {
98647,
260521,
},
["Periodic Ping"] = {
98648,
},
["Helen's Test Spell 2"] = {
98656,
},
["Boss Emote Arygos 03"] = {
98661,
},
["Перевязка друида"] = {
98662,
},
["Boss Emote Arygos 04"] = {
98663,
},
["Boss Emote Arygos 05"] = {
98664,
},
["Boss Emote Arygos 06"] = {
98665,
},
["Injured Druid of the Talon Credit"] = {
98666,
},
["Boss Emote Arygos 07"] = {
98667,
},
["Boss Emote Arygos 08"] = {
98668,
},
["Boss Emote Arygos 09"] = {
98669,
},
["Boss Emote Arygos 10"] = {
98670,
},
["Boss Emote Arygos 11"] = {
98671,
},
["Boss Emote Arygos 12"] = {
98672,
},
["Копыта Малорна"] = {
98673,
98674,
},
["The Sanctuary Must Not Fall: Summon Camera"] = {
98677,
},
["Fire Hawk Egg Retrieved"] = {
98680,
},
["Чирикающая коробка"] = {
98681,
},
["Summon Storm Crow Rescue Vehicle"] = {
98693,
},
["Boss Emote Kalecgos 04"] = {
98694,
},
["Boss Emote Kalecgos 05"] = {
98695,
},
["Boss Emote Kalecgos 06"] = {
98696,
},
["Boss Emote Kalecgos 07"] = {
98697,
},
["Boss Emote Kalecgos 08"] = {
98698,
},
["Forcecast Summon Storm Crow Rescue"] = {
98699,
},
["Reverse Cast Generic Invisible Beam (DEMON CREATOR)"] = {
98700,
},
["Удар Сульфураса"] = {
98703,
98706,
98708,
98710,
98713,
414864,
452156,
458248,
458249,
458743,
},
["Camera Beam Target"] = {
98704,
},
["Interrupt (PBTable)"] = {
98715,
},
["Подчиненный морской конек"] = {
98718,
},
["Player Summon Moonbeams"] = {
98720,
},
["Summon Small Moonbeam 01"] = {
98721,
},
["Moonbeam Visual (small)"] = {
98722,
},
["FlySwimRun Anim"] = {
98723,
},
["Summon Small Moonbeam 02"] = {
98724,
},
["Force Fire Hawk Hatchling"] = {
98725,
},
["Loot Fire Hawk Hatchling Ping"] = {
98726,
},
["Крылатый страж"] = {
98727,
},
["Summon Small Moonbeam 03"] = {
98729,
},
["Summon Small Moonbeam 04"] = {
98730,
},
["Summon Small Moonbeam 05"] = {
98731,
},
["Summon Small Moonbeam 06"] = {
98732,
},
["Summon Small Moonbeam 07"] = {
98735,
},
["Детеныш крылатого стража"] = {
98736,
},
["Summon Rise Locale"] = {
98738,
},
["Summon Small Moonbeam 08"] = {
98739,
},
["Locket A: Summon Valstann"] = {
98741,
},
["Locket A: Summon Rajaxx"] = {
98742,
},
["See Quest Invis 29"] = {
98743,
100554,
115446,
128574,
},
["Locket B: Summon Leyara"] = {
98744,
},
["Locket B: Summon Fandral"] = {
98745,
},
["Locket B: Summon Istaria"] = {
98746,
},
["Locket C: Summon Leyara"] = {
98747,
},
["Locket C: Summon Fandral"] = {
98748,
},
["Reverse Cast Ride (First Available)"] = {
98749,
},
["Summon Large Moonbeam 02"] = {
98751,
},
["Locket A: Summon Controller"] = {
98752,
},
["Summon Large Moonbeam 03"] = {
98755,
},
["Trained Fire Hawk Flight Aura"] = {
98756,
101889,
},
["Призвать дрессированного огнеястреба"] = {
98757,
105002,
},
["Summon Large Moonbeam 04"] = {
98758,
},
["Locket B: Summon Controller"] = {
98759,
},
["Locket C: Summon Controller"] = {
98760,
},
["Moonbeam Visual (Large)"] = {
98763,
},
["Summon Large Moonbeam 05"] = {
98772,
},
["Summon Large Moonbeam 06"] = {
98773,
},
["Summon Large Moonbeam 07"] = {
98774,
},
["Замучан до смерти"] = {
98775,
},
["Summon Large Moonbeam 08"] = {
98776,
},
["Summon Large Moonbeam 09"] = {
98777,
},
["Summon Large Moonbeam 10"] = {
98778,
},
["Summon Large Moonbeam 11"] = {
98779,
},
["Summon Large Moonbeam 12"] = {
98780,
},
["Summon Large Moonbeam 13"] = {
98781,
},
["Cancel Fire Hawk Egg Retrieved"] = {
98782,
},
["Summon Large Moonbeam 14"] = {
98783,
},
["Summon Large Moonbeam 15"] = {
98784,
},
["Summon Large Moonbeam 16"] = {
98785,
},
["Summon Large Moonbeam 17"] = {
98786,
},
["Summon Large Moonbeam 18"] = {
98787,
},
["Summon Large Moonbeam 19"] = {
98788,
},
["Summon Large Moonbeam 20"] = {
98789,
},
["Summon Large Moonbeam 21"] = {
98790,
},
["Summon Large Moonbeam 22"] = {
98791,
},
["Summon Large Moonbeam 23"] = {
98792,
},
["Small Threat Towards Windcaller"] = {
98793,
},
["Призыв поджигателя-убийцы"] = {
98794,
},
["Summon Flamewaker Assassin AICast"] = {
98795,
},
["Summon Flamewaker Assassin AICast Periodic"] = {
98796,
},
["Summon Large Moonbeam 24"] = {
98797,
},
["Summon Small Moonbeam 09"] = {
98798,
},
["Summon Small Moonbeam 10"] = {
98799,
},
["Summon Small Moonbeam 11"] = {
98800,
},
["Summon Small Moonbeam 12"] = {
98801,
},
["Summon Small Moonbeam 13"] = {
98802,
},
["Summon Small Moonbeam 14"] = {
98803,
},
["Summon Small Moonbeam 15"] = {
98804,
},
["Summon Small Moonbeam 16"] = {
98805,
},
["Summon Small Moonbeam 17"] = {
98806,
},
["Summon Small Moonbeam 18"] = {
98807,
},
["Summon Small Moonbeam 19"] = {
98808,
},
["Summon Small Moonbeam 20"] = {
98809,
},
["Summon Small Moonbeam 21"] = {
98810,
},
["Summon Small Moonbeam 22"] = {
98811,
},
["Summon Small Moonbeam 23"] = {
98812,
},
["Summon Small Moonbeam 24"] = {
98813,
},
["Аспект Калесгоса"] = {
98814,
},
["Boss Emote Arygos 13"] = {
98815,
},
["Прицельная атака"] = {
98818,
},
["Alignment Completion"] = {
98820,
},
["Locket C: Fandral Transform"] = {
98821,
},
["Смертельный бросок копья"] = {
98822,
},
["Furnace Phase Update"] = {
98825,
},
["Furnace Assault Credit"] = {
98826,
},
["Облик огненного ворона"] = {
98827,
},
["Облик друида пламени"] = {
98829,
},
["Cancel Skybox"] = {
98830,
},
["Post-Alignment Phase Aura"] = {
98831,
},
["Disciplines Excluded Aura"] = {
98836,
},
["Сверкающие пятки"] = {
98837,
},
["Связать огненного элементаля"] = {
98838,
98999,
99044,
269918,
},
["Immune CC+Stun+Move"] = {
98844,
},
["Drone Hover"] = {
98845,
},
["Метание паутины"] = {
98847,
431473,
448362,
},
["Стеклянный поплавок"] = {
98849,
},
["Summon Descend Locale"] = {
98850,
99095,
99437,
},
["Призрачный двойник"] = {
98852,
98854,
98865,
98866,
185385,
201885,
201892,
},
["Hate Master's Threat List"] = {
98855,
},
["Base Visual"] = {
98860,
106814,
},
["Защитник Лагеря Повстанцев - задание провалено"] = {
98862,
},
["Локальное возгорание"] = {
98868,
98879,
98884,
98885,
428746,
},
["Оплавленная земля"] = {
98870,
98871,
131096,
212899,
371504,
371514,
412943,
},
["Призыв трутня"] = {
98872,
449074,
449077,
458273,
458274,
},
["Lava Wave (N)"] = {
98874,
},
["Lava Wave (E)"] = {
98875,
},
["Lava Wave (W)"] = {
98876,
},
["Призвать лейтенанта"] = {
98878,
},
["Foothold Credit, See Invis, and Phase Switch"] = {
98890,
},
["Магнитный стержень"] = {
98891,
},
["Training Dummy Marker"] = {
98892,
},
["Метеоритный дождь"] = {
98897,
138042,
138045,
138107,
139248,
165864,
214553,
214560,
214561,
214564,
214565,
284408,
357271,
357274,
1264126,
1264128,
1264129,
1264130,
1288400,
1291767,
1291769,
1291770,
1291771,
},
["HMC Dummy Effect Self 2"] = {
98901,
},
["HMC Dummy Effect Self 3"] = {
98902,
},
["HMC Dummy Effect Self 4"] = {
98904,
},
["HMC Dummy Effect Self 5"] = {
98905,
},
["Дым Фа Йаракка"] = {
98910,
},
["Дочь пламени"] = {
98912,
},
["HMC Dummy Effect Current Target 2"] = {
98915,
},
["HMC Dummy Effect Current Target 3"] = {
98916,
},
["HMC Dummy Effect Periodic Aura"] = {
98917,
133347,
133365,
133366,
},
["Магнитный заряд"] = {
98919,
399709,
399710,
399711,
399712,
399713,
},
["Generic Quest Invisibility Detection 19"] = {
98920,
},
["Кольцо палача"] = {
98921,
},
["Flag Druid Tree, Stage 2 Tracking Quest"] = {
98922,
100553,
},
["Подобрать Вальстанна"] = {
98923,
},
["Смена руки"] = {
98925,
},
["Убийство Вальстанна"] = {
98926,
},
["Invis"] = {
98929,
137106,
137189,
152540,
186932,
},
["Раздуть угли"] = {
98934,
99859,
},
["Призыв Малфуриона Ярости Бури"] = {
98935,
},
["HMC Dummy Effect Passenger 1"] = {
98936,
},
["HMC Dummy Effect Passenger 2"] = {
98937,
},
["HMC Dummy Effect Vehicle Hierarchy 1"] = {
98938,
},
["Hallegosa Summon Disc"] = {
98939,
99094,
},
["Призыв генерала Талдрис Закат Луны"] = {
98941,
},
["Cosmetic - Polymorph Impact (visual only - very large)"] = {
98942,
},
["Призыв площадки драконов"] = {
98943,
99098,
},
["Player Cast Disc Summon"] = {
98944,
99096,
},
["HMC Dummy Effect Vehicle Hierarchy 2"] = {
98945,
},
["Disc Summon Aura"] = {
98946,
},
["Рост обсидиановых шипов"] = {
98947,
98974,
98984,
98986,
},
["Halegosa Transform"] = {
98948,
},
["Разделяющий удар"] = {
98951,
98952,
98953,
99012,
400641,
408239,
408242,
},
["Вытягивание голубой сущности"] = {
98954,
},
["Item - Death Knight T12 Blood 2P Bonus"] = {
98956,
},
["Item - Death Knight T12 Blood 4P Bonus"] = {
98966,
},
["Item - Death Knight T12 DPS 2P Bonus"] = {
98970,
},
["Тлеющая руна"] = {
98971,
99055,
},
["Опустошающий обсидиан"] = {
98973,
98979,
},
["Платформа"] = {
98975,
230376,
232537,
},
["Leyara's Sorrow Skybox"] = {
98978,
},
["Invis Pre Visual"] = {
98983,
100153,
},
["Усиляющий посох луч"] = {
98985,
},
["Призвать обсидиановое чудовище"] = {
98987,
},
["Forcecast Summon Obsidian Monstrosity"] = {
98988,
},
["Phase Shift: Foothold Completion"] = {
98990,
},
["Foothold Completion Phase Timer"] = {
98991,
},
["Phase Shift: Foothold Completion + Extra"] = {
98992,
},
["Item - Death Knight T12 DPS 4P Bonus"] = {
98996,
},
["Clear Spiderweb Filament"] = {
98997,
},
["Пытка огнем"] = {
99000,
100136,
100797,
100799,
100802,
243967,
243968,
},
["Item - Druid T12 Feral 2P Bonus"] = {
99001,
},
["Tarecgosa Embodiment Beam 00"] = {
99003,
},
["Крылья"] = {
99004,
99005,
292875,
315502,
320816,
320818,
362973,
},
["Tarecgosa Embodiment Beam 01"] = {
99006,
},
["Сердечный огонь"] = {
99007,
408399,
408400,
408461,
},
["Tarecgosa Embodiment Beam 02"] = {
99008,
},
["Item - Druid T12 Feral 4P Bonus"] = {
99009,
},
["Tarecgosa Embodiment Beam 03"] = {
99010,
},
["Дымовая завеса"] = {
99011,
214682,
254716,
311743,
312266,
312715,
411614,
411623,
430709,
441640,
445872,
},
["Item - Druid T12 Restoration 2P Bonus"] = {
99013,
},
["Воззвание к сынам"] = {
99014,
99050,
99051,
99054,
99056,
},
["Item - Druid T12 Restoration 4P Bonus"] = {
99015,
},
["Remove Foot Hold Completion Phase on Demon Creator"] = {
99016,
},
["Bind Fire Elemental Stalker Spell 1"] = {
99018,
},
["Item - Druid T12 Balance 2P Bonus"] = {
99019,
},
["Призвать Гвен"] = {
99022,
},
["Призвать Бролла"] = {
99023,
},
["Призвать Тассариана"] = {
99024,
192281,
192282,
192283,
222219,
},
["Пульс Таресгосы"] = {
99025,
},
["Призвать Кишана"] = {
99027,
},
["Призыв Вертушки"] = {
99028,
},
["Призвать Фарго"] = {
99030,
},
["Start Foothold Completion Event"] = {
99031,
},
["Призыв Брауера"] = {
99032,
},
["Tarecgosa's Pulse Aura 00"] = {
99033,
},
["Tarecgosa's Pulse Aura 01"] = {
99034,
},
["Пылающий древень"] = {
99035,
},
["Tarecgosa's Pulse 01"] = {
99036,
},
["Блеск магнитного стержня"] = {
99037,
},
["Оживление магмы"] = {
99045,
100406,
100407,
100588,
269917,
},
["Bind Fire Elemental Stalker Spell 2"] = {
99046,
},
["Bind Fire Elemental Stalker Spell 3"] = {
99047,
},
["Тлеющее разрушение"] = {
99048,
99052,
},
["Item - Druid T12 Balance 4P Bonus"] = {
99049,
},
["Item - Hunter T12 2P Bonus"] = {
99057,
},
["Item - Hunter T12 4P Bonus"] = {
99059,
},
["Item - Mage T12 2P Bonus"] = {
99061,
},
["Item - Mage T12 4P Bonus"] = {
99064,
},
["Malfurion Guardian Aura"] = {
99066,
},
["Item - Paladin T12 Holy 2P Bonus"] = {
99067,
},
["Rune Aura"] = {
99068,
},
["Огонь небесный"] = {
99069,
},
["Item - Paladin T12 Holy 4P Bonus"] = {
99070,
},
["Item - Paladin T12 Protection 2P Bonus"] = {
99074,
},
["Праведное пламя"] = {
99075,
},
["Эгида пламени"] = {
99090,
},
["Item - Paladin T12 Protection 4P Bonus"] = {
99091,
},
["Огонь веры"] = {
99092,
},
["Item - Paladin T12 Retribution 2P Bonus"] = {
99093,
},
["Обезоруживание разделяющим ударом"] = {
99102,
},
["Вызов зеленого воздушного шара"] = {
99104,
},
["Cosmetic Javelin"] = {
99106,
},
["Темная песнь"] = {
99107,
334080,
334081,
335814,
335822,
},
["Пробирающая до костей песня"] = {
99108,
},
["Песня мира"] = {
99109,
},
["Зеленый воздушный шар сиротки"] = {
99110,
},
["Item - Paladin T12 Retribution 4P Bonus"] = {
99116,
},
["Зеленый воздушный шар - сигнал сиротке"] = {
99120,
},
["[DND] 4.1 - ZG Evet - Cat Hunter - Abandon Quest"] = {
99121,
},
["Тлеющий удар"] = {
99122,
99124,
99141,
},
["Пылающая западня"] = {
99127,
},
["Божественный огонь"] = {
99131,
99132,
},
["Item - Priest T12 Healer 2P Bonus"] = {
99134,
},
["Item - Priest T12 Healer 4P Bonus"] = {
99135,
},
["Модель движения вбок"] = {
99140,
},
["Искажающий сумрак"] = {
99142,
99483,
99502,
},
["Balloon String"] = {
99143,
},
["Item - Priest T12 Shadow 2P Bonus"] = {
99154,
},
["Item - Priest T12 Shadow 4P Bonus"] = {
99157,
},
["Огонь Тьмы"] = {
99158,
},
["Вызов желтого воздушного шара"] = {
99159,
},
["Желтый воздушный шар сироты"] = {
99160,
},
["Yellow Balloon Signal to Orphan"] = {
99161,
},
["Призвать воздушный шар Орды"] = {
99162,
},
["Сироткин воздушный шар Орды"] = {
99163,
},
["Horde Balloon Signal to Orphan"] = {
99164,
},
["Призвать воздушный шар Альянса"] = {
99165,
},
["Сироткин воздушный шар Альянса"] = {
99166,
},
["Alliance Balloon Signal to Orphan"] = {
99167,
},
["Жгучие раны"] = {
99173,
182115,
182180,
314802,
423376,
},
["Item - Rogue T12 2P Bonus"] = {
99174,
},
["Item - Rogue T12 4P Bonus"] = {
99175,
},
["Восстановление ветров"] = {
99176,
99177,
99178,
99179,
101854,
},
["Призыв восстановления ветров"] = {
99183,
99184,
},
["Burnt Tree Visual"] = {
99185,
},
["Будущее в огне"] = {
99186,
},
["Пылкое уничтожение"] = {
99187,
},
["Искусство управлять огнем"] = {
99188,
},
["Пламенная волна"] = {
99189,
},
["Item - Shaman T12 Restoration 2P Bonus"] = {
99190,
},
["Item - Shaman T12 Restoration 4P Bonus"] = {
99195,
},
["Присутствие Таресгосы"] = {
99197,
},
["Огненный ритуал"] = {
99199,
99208,
99751,
99759,
316087,
316090,
316092,
},
["Summon Enabler"] = {
99201,
},
["Приручение пламени"] = {
99202,
},
["100% снижение угрозы"] = {
99203,
282723,
},
["Item - Shaman T12 Elemental 2P Bonus"] = {
99204,
},
["Item - Shaman T12 Elemental 4P Bonus"] = {
99206,
},
["Item - Shaman T12 Enhancement 2P Bonus"] = {
99209,
},
["Item - Shaman T12 Enhancement 4P Bonus"] = {
99213,
},
["Раскаленный метеорит"] = {
99215,
99274,
99553,
99554,
100055,
100059,
102109,
102110,
105020,
105021,
105022,
105338,
108832,
110278,
261587,
333167,
333170,
333182,
},
["Engulfing Flames Near Visual"] = {
99216,
422191,
},
["Engulfing Flames Middle Visual"] = {
99217,
},
["Engulfing Flames Far Visual"] = {
99218,
},
["Item - Warlock T12 2P Bonus"] = {
99220,
},
["Огненный бес"] = {
99221,
135259,
},
["Summon Burnt Tree Controller"] = {
99227,
},
["Item - Warlock T12 4P Bonus"] = {
99229,
},
["Апокалипсис"] = {
99232,
202618,
202690,
214839,
220143,
256479,
275699,
316961,
343755,
343758,
1252004,
},
["Item - Warrior T12 DPS 2P Bonus"] = {
99234,
},
["Огненная атака"] = {
99237,
},
["Item - Warrior T12 DPS 4P Bonus"] = {
99238,
},
["Item - Warrior T12 Protection 2P Bonus"] = {
99239,
},
["Разгорание"] = {
99240,
202169,
1275858,
},
["Item - Warrior T12 Protection 4P Bonus"] = {
99242,
},
["Друид пламени"] = {
99244,
99245,
99246,
427655,
},
["Укради у своих - метка"] = {
99249,
},
["Пламя славы"] = {
99252,
146038,
146039,
153926,
167629,
167630,
177354,
373972,
373973,
373974,
373975,
373976,
373977,
385528,
1239970,
},
["Истязание"] = {
99257,
99489,
246115,
312502,
339901,
356598,
},
["Осколки мучений"] = {
99259,
99260,
},
["Истязающая волна"] = {
99261,
1271743,
},
["Целительная искра"] = {
99262,
},
["Целительное пламя"] = {
99263,
1262659,
1263408,
},
["Пылающий валун"] = {
99265,
99275,
99602,
99603,
175566,
175567,
252731,
252733,
252734,
315978,
315983,
315984,
315985,
332879,
372107,
372108,
372110,
372810,
372811,
372819,
372832,
384472,
384829,
401748,
401753,
401766,
402380,
402429,
402432,
402433,
402434,
402435,
402436,
402438,
402439,
402440,
402441,
402442,
402445,
402446,
402447,
402448,
402449,
1306272,
},
["Треснувший метеор"] = {
99266,
},
["Живой метеор"] = {
99267,
99268,
99269,
99279,
99317,
100277,
100278,
100910,
100911,
},
["Испаряющийся яд"] = {
99276,
99278,
99280,
},
["Исчезновение акулы"] = {
99285,
},
["Принести в дар освященные рисовые пироги"] = {
99290,
},
["Огненная бездна"] = {
99292,
388107,
390192,
390197,
428361,
428362,
428363,
428364,
},
["Meteor Impact Additional Missile"] = {
99293,
},
["Накормить шелкопряда"] = {
99294,
},
["Чародейское обуздание"] = {
99295,
398970,
1255224,
},
["Взрывоопасно"] = {
99296,
},
["Alliance Sub Door Teleport"] = {
99299,
},
["Horde Sub Door Teleport"] = {
99300,
},
["Трансформация живого метеора"] = {
99301,
},
["Разрушить преграду"] = {
99302,
296176,
},
["Предложить ребрышки"] = {
99307,
},
["Приготовить ребрышки"] = {
99309,
},
["Перемол риса"] = {
99314,
},
["Наживка - трупный червь"] = {
99315,
},
["AOE Ping"] = {
99320,
99344,
},
["Thrall's Air Aura"] = {
99324,
101161,
},
["Time for Slime: Create Slime Mold Cover"] = {
99325,
},
["Заряды прижигающего пламени"] = {
99326,
},
["Fire Worm Cosmetic"] = {
99327,
},
["Time for Slime: Create Slime Mold"] = {
99328,
},
["Ядовитый дождь"] = {
99333,
438343,
438353,
438656,
454350,
},
["Потрошение гигантской зубатки"] = {
99334,
},
["Подобрать осьминожка"] = {
99339,
99340,
},
["Отпустить элекка Кессела"] = {
99341,
},
["Клинки Бейлрока"] = {
99342,
},
["Elemental Bonds (Uldum): Summon Controller"] = {
99345,
},
["Адский клинок"] = {
99350,
},
["Адский удар"] = {
99351,
143962,
162322,
174509,
174510,
174511,
269072,
},
["Крушащее лезвие"] = {
99352,
},
["Крушащая атака"] = {
99353,
},
["Улитки прытки: создание укрытия улитки"] = {
99356,
},
["Улитки прытки: создание улитки"] = {
99357,
},
["Elemental Bonds (Uldum): Power Bar"] = {
99358,
},
["Elemental Bonds (Uldum): Event Trigger Script/Skybox"] = {
99360,
},
["Голод"] = {
99361,
129812,
134667,
142630,
143358,
144747,
146498,
152647,
165135,
180864,
181878,
191727,
204029,
213320,
252322,
280037,
280754,
280824,
302302,
310204,
312327,
312328,
313662,
327092,
332787,
333726,
334274,
338351,
359958,
360408,
427602,
437124,
437153,
438490,
439069,
439070,
439333,
439599,
1237847,
1275705,
1287956,
1301385,
1301386,
1301387,
1301388,
1307054,
1330111,
},
["Summon Rise Locale 2"] = {
99366,
},
["Lava Worm Trigger Spell"] = {
99367,
},
["Опаляющая душа"] = {
99369,
},
["Elemental Bonds (Uldum): Summon Whirling Vortex"] = {
99377,
},
["Slow Spin"] = {
99380,
},
["General Trigger 1 on Platform"] = {
99382,
},
["Double Cyclone Visual"] = {
99385,
},
["Remove Corpse Worm Bait"] = {
99387,
},
["Imprinted Targeting"] = {
99388,
100358,
},
["Запечатление"] = {
99389,
99390,
100359,
100360,
},
["Сущность синих драконов"] = {
99391,
214653,
},
["Сумеречное восстановление"] = {
99392,
329414,
339545,
339546,
339547,
1266580,
},
["Выплеск пламени"] = {
99400,
136925,
},
["Ледяное извержение"] = {
99407,
99408,
},
["Поглощение яда"] = {
99411,
},
["Elemental Bonds (Uldum): Summon Thrall"] = {
99415,
},
["Защитник Гром'гола - задание провалено"] = {
99420,
},
["Ловля раков"] = {
99424,
},
["Crayfish Ride Aura"] = {
99425,
},
["Обжигающее облако"] = {
99426,
99427,
},
["Выставить молодого сталезуба"] = {
99429,
},
["Покормить Трескунчика"] = {
99431,
},
["Выгорание"] = {
99432,
100399,
100412,
183445,
183446,
214141,
220280,
282041,
282207,
369571,
369576,
373087,
373614,
375801,
375802,
415311,
426897,
473756,
473757,
1271177,
1271335,
},
["Зеленая эссенция"] = {
99433,
},
["Шляпа рыболова"] = {
99434,
},
["Приманка Мрачнура"] = {
99435,
},
["Отмена действия приманки Мрачнура"] = {
99436,
},
["Потрошение слепоглазки"] = {
99438,
},
["Вечные элементиевые боевые рукавицы"] = {
99440,
},
["Рукавицы божественного пламени"] = {
99441,
},
["Перчатки пламени дракона"] = {
99443,
},
["Перчатки беспощадного огня"] = {
99445,
},
["Хватка зла"] = {
99446,
},
["Небесные перчатки луны"] = {
99447,
},
["Захваты искаженной реальности"] = {
99448,
},
["Инфернальные полуперчатки дона Тайо"] = {
99449,
},
["Отмена ловли раков"] = {
99451,
99466,
},
["Боевые сапоги могучих повелителей"] = {
99452,
},
["Зеркальные сапоги"] = {
99453,
},
["Углекованные элементиевые сапоги"] = {
99454,
},
["Башмаки из земляных чешуек"] = {
99455,
},
["Обмотки укрощенного огня"] = {
99456,
},
["Ботфорты темного ремесла"] = {
99457,
},
["Астральные шаги"] = {
99458,
},
["Сапоги бесконечного сна"] = {
99459,
},
["Сапоги Черного Пламени"] = {
99460,
},
["Пылающая энергия"] = {
99461,
99462,
100532,
100636,
},
["Кипящие брызги"] = {
99463,
},
["Линька"] = {
99464,
99465,
99504,
100836,
100839,
142651,
146889,
268301,
302578,
1307117,
},
["[DND] Poisoned Adventurer Sparkles"] = {
99467,
},
["Mod Aura Vision - Quest Zone Specific 1"] = {
99468,
},
["Remove Mod Aura Vision - Quest Zone Specific 1"] = {
99470,
},
["Craving Crayfish: Create Stonebull Crayfish Cover"] = {
99471,
},
["Craving Crayfish: Create Stonebull Crayfish"] = {
99473,
},
["Создание гномского блесн-о-матика"] = {
99474,
},
["4.1 - ZG Event - Abandon Quest 01 [DND]"] = {
99475,
},
["Поцелуй вдовы"] = {
99476,
99506,
1283623,
},
["Предложить угощение"] = {
99479,
},
["Sleep (Ultra-High Priority)"] = {
99480,
},
["Обратный портал"] = {
99481,
99482,
},
["Looping Stand Anim Kit, Variant 3"] = {
99484,
102428,
},
["Looping Stand Anim Kit, Variant 4"] = {
99485,
102427,
},
["Подобрать курицу"] = {
99486,
99487,
},
["Смена фаз в Нексусе"] = {
99488,
},
["Ледяной луч"] = {
99490,
170520,
191555,
232279,
1250168,
1250170,
1250382,
1281724,
1292229,
1293929,
1293931,
1293932,
1294119,
},
["Доставка пива"] = {
99491,
},
["Отмена доставки пива"] = {
99492,
},
["Отмена доставки пива (с целью)"] = {
99493,
},
["Луч Тьмы"] = {
99494,
173202,
173203,
173205,
173314,
186781,
246540,
320014,
331765,
},
["Искры"] = {
99495,
148893,
219574,
223131,
284432,
303194,
322812,
384738,
1237894,
1265002,
1265659,
1265660,
1265661,
1265662,
1265663,
1265664,
1265665,
1265666,
},
["Summon Beam Stalker"] = {
99499,
99501,
},
["Открыть мулгорскую кедровую шишку"] = {
99500,
},
["Подъем лавы"] = {
99503,
},
["Molten Feather Cosmetic"] = {
99507,
},
["Бросок жабы"] = {
99508,
332533,
332537,
346389,
},
["Имитировать представителя Альянса"] = {
99511,
},
["Испечь мулгорский хлеб с пряностями"] = {
99512,
},
["[DND] Throw Frog - Credit"] = {
99513,
},
["Перемол зерна"] = {
99514,
},
["Обратный отсчет"] = {
99515,
99516,
99517,
99518,
99519,
133933,
144718,
144732,
144753,
144754,
144755,
157867,
157884,
322436,
338309,
342689,
342891,
382003,
394884,
},
["Подобрать отличный картофель"] = {
99520,
},
["Выбрать душистые пряные травы"] = {
99521,
},
["Поиск свежей рыбы"] = {
99522,
},
["Поиск свежей дичи"] = {
99523,
},
["[DND] Give Frog"] = {
99524,
},
["[DND] Give Decoy Kit"] = {
99525,
},
["Призыв пылающей энергии"] = {
99528,
},
["Призвы опаляющих облаков"] = {
99529,
},
["Яростный кожаный плащ"] = {
99535,
},
["Яростный меховой плащ"] = {
99536,
},
["Яростная накидка из угольного шелка"] = {
99537,
},
["Призыв лавового потока"] = {
99538,
},
["Яростное сапфировое кольцо"] = {
99539,
},
["Яростный янтарный перстень"] = {
99540,
},
["Яростная рубиновая печатка"] = {
99541,
},
["Яростное сапфировое ожерелье"] = {
99542,
},
["Яростная янтарная подвеска"] = {
99543,
},
["Яростное рубиновое колье"] = {
99544,
},
["Blazing Talon Initiate Transform"] = {
99550,
100350,
},
["Лавовый поток"] = {
99552,
154932,
154938,
155402,
155847,
155849,
155852,
155890,
},
["Призыв лавовых потоков"] = {
99555,
},
["Портал друидов"] = {
99556,
99664,
},
["Телепортация в Огненные Просторы"] = {
99557,
},
["Падение метеорита"] = {
99558,
218258,
},
["Сумеречная тюрьма"] = {
99561,
},
["Cosmetic Fire Portal"] = {
99564,
},
["Blazing Power Prevention Aura"] = {
99565,
},
["Извержение лавы"] = {
99572,
99573,
99580,
99581,
99582,
148139,
148147,
200481,
200509,
200591,
207292,
207294,
270365,
274005,
274012,
346209,
346210,
346212,
359051,
374366,
374367,
375547,
375557,
378141,
378828,
403101,
403110,
403112,
406593,
406594,
428971,
428988,
428991,
432277,
446051,
447257,
},
["Timeless Orb Creation Effect"] = {
99577,
},
["Детеныш кенарийского гиппогрифа"] = {
99578,
},
["Полыхающая стрела"] = {
99579,
},
["Дозволение"] = {
99594,
306614,
306671,
306674,
},
["Alysrazor Anim Replacement Set"] = {
99595,
},
["Пылающее влечение"] = {
99598,
99599,
99614,
},
["Призвать огненных элементалей"] = {
99600,
99601,
},
["Alysrazor Run Loop"] = {
99604,
},
["Жгучий залп"] = {
99611,
},
["Отражение луны"] = {
99619,
},
["Снижение феникса"] = {
99620,
99738,
},
["Птицемет Кремневого Затвора"] = {
99621,
99623,
100587,
},
["Flintlocke's Woodchucker (DND)"] = {
99622,
},
["Белкомет"] = {
99624,
},
["Timeless Orb Beam"] = {
99627,
101026,
},
["Thrall's Water Aura"] = {
99628,
},
["Отчаянный прыжок"] = {
99629,
99633,
99646,
107526,
130188,
130189,
469646,
469773,
472052,
472053,
472054,
472081,
1253270,
1282139,
1282140,
1283244,
1283247,
1285968,
1296448,
},
["Timeless Orb Impact Effect"] = {
99632,
},
["Holy Nova Visual (Base)"] = {
99634,
},
["Elemental Bonds (Vashj'ir): Summon Controller"] = {
99635,
},
["Elemental Bonds (Vashj'ir): Power Bar"] = {
99642,
},
["Timeless Eye Invisibility Detection 15"] = {
99645,
},
["Возвратный огонь"] = {
99649,
99650,
},
["Мозгокус"] = {
99652,
},
["Элементиевый чародейский клинок искусной работы"] = {
99653,
},
["Элементиевый молот из светостали"] = {
99654,
},
["Тесак с лезвием из элементия"] = {
99655,
},
["Колчедановый противник заклятий"] = {
99656,
},
["Непреклонный страж"] = {
99657,
327787,
327788,
327828,
334842,
},
["Элементиевый клинок смерти искусной работы"] = {
99658,
},
["Гриб-стул"] = {
99659,
},
["Коса охотника на ведьм"] = {
99660,
},
["Elemental Bonds (Vashj'ir): Summon Thrall (Event A)"] = {
99661,
},
["Телепортация из Огненных Просторов в Молодой лес"] = {
99662,
},
["Хиджальский медвежонок"] = {
99663,
101673,
},
["Elemental Bonds (Vashj'ir): Summon Varian (Event A)"] = {
99665,
},
["Elemental Bonds (Vashj'ir): Generic Swim Anim Overrides"] = {
99666,
},
["Багровый плеточник"] = {
99668,
},
["Телепортация Таресгосы"] = {
99670,
},
["Fire Hawk Exit Blackout"] = {
99672,
},
["Обратный телепорт в Горнило"] = {
99673,
},
["Назад в Горнило"] = {
99674,
},
["Elemental Bonds (Vashj'ir): Summon Thrall (Event B)"] = {
99675,
},
["Elemental Bonds (Vashj'ir): Summon Aggra (Event B)"] = {
99676,
},
["Elemental Bonds (Vashj'ir): Summon Male Orc Kid (Event C)"] = {
99677,
},
["Elemental Bonds (Vashj'ir): Summon Female Orc Kid (Event C)"] = {
99678,
},
["Elemental Bonds (Vashj'ir): Summon Thrall (Event C)"] = {
99679,
},
["Elemental Bonds (Vashj'ir): Summon Aggra (Event C)"] = {
99680,
},
["Молот Рока"] = {
99681,
470132,
1229317,
},
["Elemental Bonds (Vashj'ir): Summon Doomhammer (Event A)"] = {
99682,
},
["Elemental Bonds (Vashj'ir): Camera Channel"] = {
99683,
},
["Вздымающиеся волны"] = {
99688,
286680,
376954,
376959,
376991,
376994,
1312843,
},
["Спасти Аггру."] = {
99689,
},
["Кушать подано"] = {
99693,
99694,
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
335105,
347399,
},
["See Kurdran in Kirthaven [Internal Only]"] = {
99696,
},
["Elemental Bonds (Vashj'ir): Summon Aggra (Event D)"] = {
99697,
},
["Elemental Bonds (Vashj'ir) - Dream State"] = {
99698,
},
["Elemental Bonds (Vashj'ir): Summon Thrall (Event D)"] = {
99701,
},
["Elemental Bonds (Vashj'ir): Summon Hydrius (Event D)"] = {
99703,
},
["Преклонись перед пламенем!"] = {
99705,
},
["Портал в Хладарру"] = {
99710,
},
["Сессил"] = {
99716,
},
["Призвать прожорливого птенца"] = {
99723,
100363,
},
["Прыгнуть"] = {
99724,
99726,
},
["Огненные семена"] = {
99727,
99728,
99729,
},
["Зов Милуны"] = {
99732,
100155,
},
["Blazing Broodmother Cosmetic"] = {
99734,
},
["Firelands Object Channel"] = {
99750,
},
["Пламя огненного ястреба"] = {
99752,
99762,
99802,
99804,
},
["Пламенный натиск"] = {
99756,
99757,
140378,
185500,
185501,
},
["Плетеный человечек"] = {
99767,
},
["Boss Emote Tarecgosa 04"] = {
99774,
},
["Неминуемая погибель"] = {
99781,
},
["Огненная воронка"] = {
99793,
99794,
},
["Пламя Фэндрала"] = {
99795,
99796,
},
["Camera Switch"] = {
99799,
},
["Player Trophy Initialize"] = {
99805,
99869,
},
["Ping Tarecgosa"] = {
99806,
99874,
},
["Огненные клешни"] = {
99811,
99812,
100768,
100769,
},
["Уничтожение копий"] = {
99815,
99873,
},
["Огненный торнадо"] = {
99816,
99817,
},
["Магический отток"] = {
99819,
},
["Mylune's Call - Summon Creature"] = {
99820,
},
["Слишком горячо!"] = {
99821,
},
["Зверства"] = {
99832,
},
["Бросок ловушки кристаллической тюрьмы"] = {
99836,
},
["Бросить обжигающую ловушку"] = {
99839,
},
["Прорыв магмы"] = {
99840,
99841,
99842,
100003,
},
["Пылающий коготь"] = {
99843,
99844,
398397,
},
["Cosmetic - Chains (Felbeast)"] = {
99858,
},
["Из морской пучины"] = {
99866,
},
["Lava Fire Ring"] = {
99870,
},
["Паутинка пеплопряда"] = {
99879,
},
["Призвать Алекстразу"] = {
99880,
399759,
},
["Призвать Ноздорму"] = {
99883,
},
["Далекое пламя"] = {
99899,
},
["Summon Whole Cast And Phase Shift"] = {
99900,
108994,
109918,
},
["Zero Power + Zero Regen"] = {
99905,
118357,
},
["Снимите их с меня!!!"] = {
99906,
99909,
},
["Алый поцелуй"] = {
99910,
99911,
},
["Непробиваемая корка"] = {
99913,
},
["Подбрасывание жерди"] = {
99915,
193346,
203689,
400788,
400796,
},
["Поджечь элементаля"] = {
99916,
},
["Мерцающее пламя"] = {
99917,
99918,
114474,
203949,
393308,
},
["Alysrazor Energy Full"] = {
99920,
},
["Разгорающееся пламя"] = {
99922,
135614,
337224,
415263,
415265,
415266,
415278,
428603,
},
["Blazing Talon Clawshaper Transform"] = {
99923,
},
["Blazing Talon Transform Removal"] = {
99924,
},
["Полная сила"] = {
99925,
207972,
207973,
207974,
207975,
207976,
207977,
245759,
},
["Прыжки за яблоками"] = {
99926,
},
["[DND] Dousing Agent - Quest Credit"] = {
99930,
},
["Wings of Flame Cancel Aura"] = {
99932,
},
["Molten Feather Aura Multi-Cancel"] = {
99933,
},
["Попадание жерди"] = {
99938,
193347,
203688,
},
["Сильный перегрев"] = {
99939,
99942,
},
["Overburn"] = {
99940,
},
["Разлом в земле"] = {
99944,
102124,
102127,
},
["Берегите лицо!"] = {
99945,
99947,
99948,
100129,
},
["Темные врата"] = {
99946,
99953,
158051,
307029,
307043,
307057,
},
["Призыв темных врат"] = {
99949,
99950,
},
["Cancel Shadow Gate Debuffs"] = {
99954,
},
["Elemental Bonds (Deepholm): Summon Controller"] = {
99955,
},
["Elemental Bonds (Deepholm): Power Bar"] = {
99961,
},
["Вылупливание яйца пеплопряда"] = {
99967,
},
["Костюм зловещей тыковки"] = {
99976,
},
["Гиблинг"] = {
99982,
131650,
},
["Elemental Bonds (Deepholm): Summon Thrall (Event D)"] = {
99983,
},
["Чуть теплые клешни"] = {
99984,
99987,
},
["Трамплин"] = {
99985,
1214633,
1214635,
1214639,
1214648,
},
["Spear Target"] = {
99988,
},
["Переменчивый взрыв"] = {
99990,
},
["Болезненное впрыскивание"] = {
99991,
},
["Сеть пеплопряда"] = {
99992,
99994,
100017,
},
["Cinder Web Prevention"] = {
99995,
},
["Smoldering Aura"] = {
99997,
},
["Огонь земной"] = {
99998,
100040,
},
["Elemental Bonds (Deepholm): Thrall Explosion"] = {
100004,
},
["Spear Visual"] = {
100005,
},
["Elemental Bonds (Deepholm): Thrall Explosion 2"] = {
100006,
},
["Призыв паучат-пеплопрядов"] = {
100009,
},
["Приручить щенка"] = {
100018,
},
["Приручить 10 щенков"] = {
100019,
},
["Дерзкий укус"] = {
100020,
},
["Alysrazor Berzerk Aura"] = {
100021,
},
["Alysrazor Berzerk Aura 2"] = {
100022,
},
["Imprinted Cancel"] = {
100023,
100362,
},
["Fetch Spear"] = {
100026,
},
["Разитель Алисры"] = {
100029,
100038,
},
["Test Spell"] = {
100037,
162734,
164003,
198406,
199342,
291861,
292994,
317743,
342465,
1219080,
},
["Generic Quest Invisibility Detection 22"] = {
100044,
},
["Boss Emote Tarecgosa Death"] = {
100045,
},
["Огненная шелковистая паутина"] = {
100048,
},
["Призвать гиблинга"] = {
100053,
100054,
},
["Телепорт в Огненные Просторы"] = {
100056,
100508,
},
["Дверь в паутине"] = {
100062,
},
["Преданное рвение"] = {
100064,
},
["Hyjal Bear Cub Bounce Effect"] = {
100067,
},
["Удар слева"] = {
100076,
100090,
394763,
},
["Удар справа"] = {
100078,
100091,
},
["Щекотка"] = {
100082,
100092,
},
["Отбрасывание вправо"] = {
100084,
},
["Отбрасывание влево"] = {
100085,
},
["Отбрасывание вперед"] = {
100086,
281171,
},
["Отбрасывание назад"] = {
100087,
462804,
},
["Generic Dummy Cast"] = {
100088,
},
["Поджигай!"] = {
100093,
175458,
175459,
203282,
439616,
439698,
},
["Пламенный порыв"] = {
100094,
101223,
},
["Град пылающих обломков"] = {
100095,
},
["Призыв тлеющего детеныша"] = {
100096,
},
["Molten Egg Trash Call"] = {
100097,
100098,
},
["Alysrazor Cosmetic Egg Xplosion"] = {
100099,
},
["Магнитный огненный шар Рикет"] = {
100100,
},
["Пытка пламенем"] = {
100102,
100247,
},
["Неистовый удар сплеча"] = {
100130,
187342,
202539,
221170,
231824,
},
["Aggro Demon Creator"] = {
100142,
135995,
},
["Mylune's Call - Summon Butterflies"] = {
100148,
},
["Mylune's Call - Summon Bunnies"] = {
100149,
},
["Mylune's Call - Summon Deer"] = {
100151,
},
["Благословение Матери-Скалы"] = {
100152,
},
["Пламенный топот"] = {
100156,
205828,
205829,
},
["Tarecgosa Whisper 00"] = {
100159,
},
["Мучения"] = {
100165,
100166,
136071,
136072,
136073,
136074,
233103,
233104,
234406,
235020,
241858,
267427,
267430,
272890,
280943,
297912,
1250739,
},
["Осторожность"] = {
100167,
172662,
172705,
193448,
354061,
},
["Elemental Bonds (Deepholm): Summon Therazane Controller"] = {
100168,
},
["Мир в огне"] = {
100171,
203280,
422061,
422172,
422185,
422187,
422188,
422189,
422190,
422192,
422193,
422232,
422234,
422242,
422243,
422495,
457441,
457586,
464411,
464412,
464413,
464414,
467394,
},
["Пламенный след"] = {
100191,
},
["Облик таурена"] = {
100200,
},
["Призвать ползучее пламя"] = {
100220,
},
["Ползучее пламя"] = {
100221,
100222,
100223,
100237,
},
["Creeping Inferno Master Aura"] = {
100224,
},
["Тропа Земли"] = {
100225,
},
["Elemental Bonds (Deepholm): Summon Path of Earth Vehicle"] = {
100226,
},
["Flame Druid Jump"] = {
100228,
},
["Legendary Portal Cosmetic"] = {
100233,
},
["Flame Druid Jump Cat Transform"] = {
100234,
},
["Flame Druid Jump Cat Transform Cancel"] = {
100235,
},
["Вернуть первоначальный облик"] = {
100236,
},
["Уязвимость к магматической ловушке"] = {
100238,
},
["Stand Anim w/ No Variants - low priority"] = {
100241,
},
["Смена облика"] = {
100242,
182519,
228545,
},
["Teleport Player to NEXUS LEGENDARY"] = {
100244,
},
["Branch of Nordrassil Boss Cosmetic"] = {
100255,
},
["Крутящийся панцирь"] = {
100263,
100273,
126820,
126821,
139178,
139182,
147427,
147429,
147570,
147571,
147590,
147591,
202291,
202292,
250212,
250213,
394701,
394707,
424744,
424746,
427189,
427190,
454375,
454377,
1291759,
1291777,
1291916,
1291917,
1291918,
1291919,
1296061,
1296062,
1296070,
},
["Растапливание"] = {
100265,
155223,
155224,
155225,
},
["Legendary Dummy Cast"] = {
100266,
},
["Телепорт в Обрыв над бездной"] = {
100268,
},
["Благословенный защитник Нордрассила"] = {
100274,
100275,
100276,
100298,
100325,
},
["Прокачка"] = {
100309,
100322,
155665,
},
["Смена облика (Малфурион)"] = {
100310,
},
["Смена облика (Хамуул)"] = {
100311,
},
["Погружение ног"] = {
100312,
},
["Elemental Bonds (Vashj'ir): Summon Hydrius (Opening)"] = {
100313,
},
["Elemental Bonds (Vashj'ir): Summon Hydrius Controller"] = {
100314,
},
["Магическая шляпа мага"] = {
100320,
},
["Классный цилиндр"] = {
100321,
127826,
},
["Жгучая ненависть"] = {
100324,
},
["Branch of Nordrassil Win Cosmetic"] = {
100326,
},
["Create Caster Legendary Phase 1"] = {
100327,
},
["Кошка-фамилиар"] = {
100330,
},
["Sparkle Hands"] = {
100331,
145496,
},
["Яростный боевой конь"] = {
100332,
},
["Яростный боевой волк"] = {
100333,
},
["Igneous Depths Area Credit"] = {
100334,
},
["Телепорт к трону Теразан"] = {
100335,
},
["Interact With Rune 7"] = {
100338,
},
["Interact With Rune 8"] = {
100339,
},
["Запуск вызывателя"] = {
100341,
},
["Вызвать Повелителя Пламени"] = {
100342,
100344,
100345,
},
["Праздничная песнь"] = {
100343,
100348,
},
["Исцеление ног"] = {
100346,
},
["Blessed Defender of Nordrassil Cancel"] = {
100347,
},
["Suppress Immediate Regen"] = {
100364,
},
["Изобильная пища"] = {
100365,
100374,
100376,
100379,
},
["Elemental Bonds (Deepholm): Thrall Stone Explosion A"] = {
100366,
},
["Изобильное питье"] = {
100367,
},
["Elemental Bonds (Deepholm): Thrall Stone Explosion B"] = {
100369,
},
["Elemental Bonds (Deepholm): Thrall Stone Explosion C"] = {
100370,
},
["Elemental Bonds (Deepholm): Thrall Stone Explosion D"] = {
100371,
},
["Bind Fire Elemental Whirl"] = {
100380,
},
["Призвать лунный колодец"] = {
100393,
100612,
100622,
100623,
100638,
},
["[DND] Summon Gift"] = {
100396,
},
["[DND] Burning"] = {
100397,
100398,
432508,
434060,
},
["Add Players to Threat List"] = {
100400,
100401,
140744,
},
["Благословение лунного колодца"] = {
100403,
},
["[DND] Fireball"] = {
100404,
100405,
},
["Стабилизация"] = {
100410,
211155,
211696,
215146,
215147,
221990,
233342,
247414,
284298,
284739,
284742,
284975,
360173,
408960,
435393,
1217320,
1219667,
1234024,
1264339,
1264425,
1264462,
1264463,
1264464,
},
["Elemental Bonds (Firelands): Air Beam"] = {
100417,
},
["Elemental Bonds (Firelands): Water Beam"] = {
100419,
},
["Elemental Bonds (Firelands): Earth Beam"] = {
100421,
},
["Elemental Bonds (Firelands): Fire Beam 4"] = {
100422,
},
["Пламенная мотивация"] = {
100423,
},
["Elemental Bonds (Firelands): Fire Beam 3"] = {
100428,
},
["Elemental Bonds (Firelands): Fire Beam 2"] = {
100429,
},
["Elemental Bonds (Firelands): Fire Beam 1"] = {
100430,
},
["Огненное рассечение"] = {
100431,
147702,
447395,
},
["Elemental Bonds (Firelands): Summon Controller"] = {
100432,
},
["Elemental Bonds (Firelands): Power Bar"] = {
100439,
},
["Wounded Defender Healed Aura"] = {
100444,
},
["Дикий жар"] = {
100445,
100566,
100593,
100594,
101304,
101377,
143856,
144040,
145347,
163776,
357222,
357223,
1219411,
1219412,
},
["Elemental Bonds (Firelands): Air Totem Arrow"] = {
100448,
},
["Сульфурас"] = {
100455,
100456,
},
["Дисциплинарные меры"] = {
100457,
1256562,
1256631,
},
["Агрессия ближайший"] = {
100462,
},
["Тусклый огнепанцирь"] = {
100463,
},
["Тусклый риолит"] = {
100464,
},
["Тусклый хитин"] = {
100465,
},
["Тусклый углекамень"] = {
100466,
},
["Elemental Bonds (Firelands): Water Totem Arrow"] = {
100469,
},
["Elemental Bonds (Firelands): Earth Totem Arrow"] = {
100470,
},
["Elemental Bonds (Firelands): Fire Totem Arrow"] = {
100471,
},
["Breadth of Frost Trigger"] = {
100472,
},
["Разместить тусклый риолит"] = {
100475,
},
["Призыв ледяного полотнища"] = {
100476,
},
["Трансформация: Заряженный риолит"] = {
100477,
},
["Ледяное полотнище"] = {
100478,
100479,
100503,
100567,
},
["Thrall's Fire Aura"] = {
100480,
},
["Заряженный риолит"] = {
100481,
},
["Elemental Bonds (Firelands): Summon Thrall (Air)"] = {
100482,
},
["Elemental Bonds (Firelands): Summon Thrall (Water)"] = {
100485,
},
["Elemental Bonds (Firelands): Summon Thrall (Earth)"] = {
100486,
},
["Elemental Bonds (Firelands): Summon Thrall (Fire)"] = {
100487,
},
["Разместить тусклый углекамень"] = {
100488,
},
["Разместить тусклый хитин"] = {
100489,
},
["Семя Малфуриона"] = {
100490,
},
["Разместить тусклый огнепанцирь"] = {
100491,
},
["Elemental Bonds (Firelands): Summon Thrall (Flesh)"] = {
100492,
},
["Великолепие природы"] = {
100494,
320668,
392288,
},
["Клокочущая магма"] = {
100495,
},
["Трансформация: Заряженный углекамень"] = {
100496,
},
["Трансформация: Заряженный огнепанцирь"] = {
100497,
},
["Трансформация: заряженный хитин"] = {
100498,
},
["Заряженный углекамень"] = {
100499,
},
["Заряженный огнепанцирь"] = {
100500,
},
["Заряженный хитин"] = {
100501,
},
["Призыв жуткого паука"] = {
100504,
100624,
100760,
100788,
},
["Дар Малфуриона"] = {
100507,
},
["Телепорт в Ульдум"] = {
100509,
},
["Призвать семя древа-стража"] = {
100510,
},
["Spider Invisibility 1"] = {
100512,
},
["Пироклазм"] = {
100515,
156937,
256109,
257234,
269650,
269651,
1231014,
},
["Создание фрагмента углекамня"] = {
100518,
},
["Создание фрагмента огнепанциря"] = {
100519,
},
["Создание фрагмента хитина"] = {
100520,
},
["Телепорт на Хиджал"] = {
100523,
243908,
},
["Опаляющие удары"] = {
100525,
232114,
335487,
},
["Пузырящаяся рана"] = {
100526,
},
["Открытие огненного портала"] = {
100528,
101067,
101068,
101069,
},
["Fencing the Goods Credit"] = {
100529,
},
["Призвать друида-ворона"] = {
100530,
},
["Призвать Повелителя небес Омнурона"] = {
100533,
},
["Призвать Тизали Ворону"] = {
100534,
158095,
158098,
158218,
},
["Elemental Bonds (Uldum): Summon Aggra's Whirling Vortex"] = {
100539,
},
["Призвать Сайну Нагоняющую Грозу"] = {
100540,
},
["Призыв стража Хиджала"] = {
100541,
100542,
100543,
100544,
},
["Призвать стражей"] = {
100545,
},
["Forcecast Summon Wardens"] = {
100547,
},
["Принесение жертвы пламени"] = {
100557,
100558,
},
["Elemental Bonds (Firelands): Summon Aggra"] = {
100560,
},
["Снятие тлеющих корней"] = {
100561,
},
["Cosmetic NPC Death Effect"] = {
100564,
},
["Трансформация Фэндрала"] = {
100565,
},
["Метла кошки-талисмана"] = {
100568,
368797,
},
["Зловонный перегар"] = {
100569,
193581,
},
["Alysrazor Start Spell"] = {
100570,
},
["Призвать Старокрона"] = {
100571,
},
["Призвать древнего защитника Хиджала"] = {
100572,
100573,
100574,
},
["Forlorn Spire Camera Blackout"] = {
100575,
},
["Малютка Таресгоса"] = {
100576,
},
["Shop Around Credit"] = {
100578,
},
["Cosmetic Earthquake"] = {
100582,
},
["Сумка королевского начертателя"] = {
100583,
},
["Elemental Bonds (Firelands): Thrall Fire Explosion"] = {
100584,
},
["Роскошная шелковая сумка для самоцветов"] = {
100585,
},
["Троекратно укрепленная шахтерская сумка"] = {
100586,
},
["Elemental Bonds (Firelands): Thrall Fire Wisp Aura"] = {
100589,
},
["Elemental Bonds (Firelands): Thrall Air Wisp Aura"] = {
100590,
},
["Elemental Bonds (Firelands): Thrall Water Wisp Aura"] = {
100591,
},
["Elemental Bonds (Firelands): Thrall Earth Wisp Aura"] = {
100592,
},
["Выпить зелье защиты"] = {
100597,
},
["Cripple State"] = {
100600,
},
["Призыв Рикета"] = {
100601,
},
["Призыв ракеты Рикет"] = {
100602,
},
["Высадка семени древа-стража"] = {
100603,
},
["Усиление Сульфураса"] = {
100604,
100605,
},
["Empower Sulfuras Visual Missile"] = {
100606,
},
["Ракета Рикет"] = {
100607,
},
["Furnace Fire B"] = {
100608,
},
["Furnace Fire C"] = {
100610,
},
["Spider Invisibility 2"] = {
100617,
},
["See Spider Invisibility 1"] = {
100618,
},
["See Spider Invisibility 2"] = {
100619,
},
["Призыв ребенка с воздушным шаром"] = {
100625,
100670,
},
["Усиленный Сульфурас"] = {
100628,
},
["Призвать Тенарона Хватку Бури"] = {
100629,
},
["Пламя Сульфураса"] = {
100630,
},
["Spider Trail State"] = {
100632,
},
["Создать лунные колодцы"] = {
100637,
100639,
},
["Сокрушающее пламя"] = {
100641,
100659,
},
["Призыв оплетающих корней"] = {
100644,
},
["Оплетающие корни"] = {
100645,
100646,
100647,
100653,
1246582,
1246728,
},
["Лавовая линия"] = {
100650,
},
["Жажда мяса"] = {
100655,
100656,
117891,
117892,
140608,
151934,
151935,
162418,
162424,
166627,
196501,
196524,
220733,
220735,
238140,
240836,
242705,
243454,
243455,
253295,
253804,
253857,
254003,
254016,
254148,
255585,
255593,
255605,
260087,
},
["Взрыв семени"] = {
100660,
290016,
290017,
390918,
454312,
1263876,
},
["Phase Shift: Leyara Confrontation Completion"] = {
100661,
},
["Leyara Confrontation Completion See Invis 28"] = {
100662,
},
["Призвать копье"] = {
100663,
},
["Call the Flock: Call Visual"] = {
100665,
},
["Призвать освобожденной Бездны"] = {
100668,
100789,
101379,
},
["Взрыв демона"] = {
100669,
100790,
101380,
268686,
276301,
312617,
},
["Ритуал Ансона"] = {
100671,
},
["Haunted Box Turnin"] = {
100674,
},
["Увидеть QZS 8"] = {
100676,
},
["Облик горгульи"] = {
100677,
},
["Страшный ящик"] = {
100684,
},
["Зов высокорожденных"] = {
100686,
100862,
100867,
102581,
105766,
},
["Прицельный перфоратор"] = {
100687,
},
["Облик дракончика"] = {
100694,
244979,
},
["Dreadflame Control Aura"] = {
100695,
100696,
100823,
100905,
100906,
100965,
100966,
},
["Инфицирование паразитами"] = {
100700,
166891,
},
["Призыв детенышей-пеплопрядов"] = {
100701,
},
["Горящая область"] = {
100702,
100703,
100704,
101225,
141373,
141393,
301911,
396870,
396911,
415134,
422266,
422305,
422310,
1297649,
},
["Elemental Bonds (Uldum): Thrall Lightning Explosion"] = {
100705,
},
["Weapon Pickup Credit"] = {
100706,
},
["Main Hand Weapon Equipped Credit"] = {
100707,
},
["Fire Hawk Smoke Cosmetic"] = {
100712,
},
["Грозовой дождь"] = {
100713,
100757,
},
["Жерло"] = {
100728,
100732,
},
["Защитная магия"] = {
100742,
},
["Аура неукротимости"] = {
100743,
100779,
},
["[DND] Summon Target"] = {
100747,
},
["Launch Starting Quest"] = {
100750,
},
["[DND] Despawn Target"] = {
100762,
},
["Гниющие стрелы"] = {
100763,
101401,
101547,
101549,
101552,
101567,
101581,
103171,
},
["Рекомендательная записка Гилнеаса"] = {
100764,
},
["Рекомендательная записка картеля Трюмных Вод"] = {
100765,
},
["Deluge Aura Cancel"] = {
100771,
},
["Коллекционер трофеев"] = {
100775,
},
["Трофей-гризли"] = {
100776,
},
["Магматический гейзер"] = {
100777,
100820,
100858,
100861,
},
["Спускай собак!"] = {
100778,
},
["Лапа тигра"] = {
100780,
110650,
120911,
130782,
165132,
203859,
209178,
212151,
242685,
282249,
283768,
331433,
346602,
458588,
1251114,
},
["Elemental Bonds (Firelands): Strip Aggra Vision"] = {
100783,
},
["Нокаутирующий удар"] = {
100784,
109080,
110651,
118166,
119071,
127733,
128631,
129112,
129113,
130783,
164394,
165146,
178338,
205523,
212143,
228649,
242688,
261916,
282263,
283770,
317496,
322517,
326474,
458589,
},
["Master Whisper Aura"] = {
100785,
},
["Whisper Timer Aura"] = {
100786,
},
["Ритуал Эдгара"] = {
100792,
},
["Elemental Bonds (Vow): Summon Controller"] = {
100807,
},
["Очищающий ветер"] = {
100816,
100818,
100819,
},
["Неистовый удар"] = {
100821,
144628,
223130,
278148,
328318,
394876,
400461,
456278,
456714,
},
["Клятва"] = {
100825,
216483,
216502,
},
["Терпение"] = {
100843,
209538,
},
["Стоик"] = {
100844,
},
["Удачный удар"] = {
100849,
},
["Summon Stunt Double"] = {
100859,
},
["Elemental Bonds (Firelands): Summon Totem Effect"] = {
100860,
},
["Рык Калесгоса"] = {
100863,
},
["Сковывающий удар"] = {
100864,
156160,
156171,
156197,
156257,
1295601,
},
["Cosmetic Strike"] = {
100870,
100871,
},
["Master Whisper Aura II"] = {
100873,
},
["Whisper Timer Aura II"] = {
100874,
},
["Alignment Completion Aura"] = {
100886,
},
["Вызов вурдалака N"] = {
100894,
},
["Снижение урона от живого метеора"] = {
100904,
},
["Summon Ghoul NE"] = {
100917,
},
["Summon Ghoul NW"] = {
100918,
},
["Summon Ghoul E"] = {
100919,
},
["Summon Ghoul W"] = {
100920,
},
["Summon Ghoul S"] = {
100921,
},
["Молния Саната"] = {
100922,
},
["Summon Ghoul SE"] = {
100923,
},
["Summon Ghoul SW"] = {
100924,
},
["Освобожденная ярость"] = {
100931,
173864,
173888,
174066,
174084,
174089,
174105,
190642,
},
["Zul'Aman 4.x Bear Mount Achievement"] = {
100938,
},
["Summon Malfurion (Crow Form)"] = {
100939,
},
["Атака страшного ящика"] = {
100945,
},
["Creepy Crate Find Target"] = {
100946,
},
["Creepy Crate Passive"] = {
100947,
},
["Creepy Crate Grab"] = {
100948,
},
["Хватка страшного ящика"] = {
100949,
100950,
},
["8-я годовщина World of Warcraft"] = {
100951,
},
["Malfurion Transform Aura"] = {
100953,
},
["Malfurion Transform Cosmetic"] = {
100954,
},
["Улучшенный щит молний"] = {
100956,
},
["Crate Grip (Signal to Target)"] = {
100958,
},
["Пивной пони"] = {
100959,
100960,
},
["[DND] Landing Result! - Kill Credit"] = {
100962,
},
["Creature Chomp"] = {
100963,
},
["Желудь"] = {
100964,
388485,
},
["Цокнутая"] = {
100970,
},
["Орехоголик"] = {
100972,
},
["Nut-Crack Aura"] = {
100973,
},
["Освобожденное пламя"] = {
100974,
101312,
101313,
101314,
101324,
134611,
134621,
134628,
137991,
139111,
139112,
139138,
139140,
190785,
190786,
254329,
},
["Волны стремления"] = {
100980,
},
["Призвать фонтан"] = {
100988,
},
["Сердечная боль"] = {
100993,
},
["Clear Wild Barrage"] = {
101003,
},
["[DND] Target Indicator - Quick Shot"] = {
101010,
},
["Meteor Cosmetic"] = {
101011,
},
["Бонус за скорострельность!"] = {
101012,
},
["Курящийся дымок"] = {
101013,
116362,
},
["Вызов воронки"] = {
101020,
},
["Meteor Smash Birth"] = {
101028,
},
["Legendary Portal Opening"] = {
101029,
},
["Molten Visual"] = {
101032,
},
["Trigger Bridge Cinematic"] = {
101034,
},
["Trigger Bridge Visual 1"] = {
101035,
},
["Trigger Bridge Visual 2"] = {
101036,
},
["Borean Beam Impact"] = {
101037,
},
["Объединение посоха со сферой"] = {
101053,
},
["Взаимодействие"] = {
101054,
180999,
189245,
189734,
204510,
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
343797,
346995,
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
1286677,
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
["Увидеть посох"] = {
101055,
},
["Ярость Таресгосы"] = {
101056,
101085,
},
["Generic Quest Invisibility 27 (Vehicle)"] = {
101058,
},
["Seated Reading"] = {
101059,
},
["Бросок посоха"] = {
101060,
101061,
},
["Ярость огня"] = {
101070,
163273,
},
["Метеоритный огонь"] = {
101071,
101072,
},
["Призвать таинственного незнакомца"] = {
101074,
},
["Summon Lackey 1"] = {
101075,
},
["Summon Lackey 2"] = {
101076,
},
["Summon Lackey 3"] = {
101077,
},
["Предупреждающий огонь"] = {
101078,
},
["Призвать всех плохих парней"] = {
101079,
},
["Meteor Smash Birth - Lackey"] = {
101080,
},
["Призвать Лиару"] = {
101081,
},
["Meteor Smash Birth - Leyara"] = {
101084,
101481,
},
["Force Player to Summon All the Bad Guys"] = {
101086,
},
["В лаве"] = {
101088,
},
["Emote State - Dance"] = {
101090,
1233951,
},
["Отключенный телепорт Огненных Просторов"] = {
101094,
},
["Tarecgosa Legendary Aura"] = {
101105,
},
["Непоколебимая решимость"] = {
101111,
211131,
327782,
327783,
327785,
329570,
1273148,
},
["Cinderslither Aura"] = {
101112,
},
["Нервная дрожь"] = {
101114,
},
["Отрыжка Пеплоуста"] = {
101117,
},
["Ragnaros KC"] = {
101118,
},
["Вспышка сомнения"] = {
101119,
},
["Выброс магмы"] = {
101121,
},
["Fire Druid: Abandon"] = {
101122,
},
["Сердце Рагнароса"] = {
101125,
101126,
101127,
101252,
101253,
101254,
},
["[PH]"] = {
101131,
1252873,
1252878,
1252881,
1253094,
1257684,
1257943,
1282629,
},
["Обезоружить игрока"] = {
101132,
},
["Elemental Bonds (Intro): Summon Thrall (Air)"] = {
101141,
},
["Elemental Bonds (Intro): Summon Thrall (Water)"] = {
101145,
},
["Elemental Bonds (Intro): Summon Thrall (Earth)"] = {
101147,
},
["Elemental Bonds (Intro): Summon Thrall (Fire)"] = {
101148,
},
["Master Whisper Aura FINAL"] = {
101151,
},
["Зерна сомнения"] = {
101152,
},
["Flame Druid Teleport Away"] = {
101153,
},
["Whisper Timer Aura FINAL"] = {
101154,
},
["Водяной покров"] = {
101156,
},
["Cosmetic - Closed State"] = {
101160,
},
["Пылающее руническое оружие"] = {
101162,
},
["General Trigger 221 to Self"] = {
101163,
},
["Aggra Channeling"] = {
101180,
101652,
101654,
101656,
},
["Медальон Лиары"] = {
101184,
101185,
101186,
},
["Istaria Aura"] = {
101187,
},
["Force Player to Cue Aggra's Line"] = {
101190,
},
["Призыв огнечара"] = {
101194,
},
["Клокочущая ярость"] = {
101195,
257649,
257650,
283206,
283207,
283208,
297126,
307128,
320702,
320703,
377384,
408835,
},
["See Thrall - Elemental Bonds Kickoff"] = {
101196,
},
["See Aggra - Elemental Bonds Kickoff"] = {
101197,
},
["Fixate Demon Creator"] = {
101199,
130357,
},
["Reset Portal"] = {
101211,
},
["Оглушение + ненависть"] = {
101224,
},
["Удар Мер'тилака"] = {
101226,
},
["Раскаленный панцирь"] = {
101227,
101261,
},
["Force Player to Drop Phase"] = {
101232,
108995,
},
["Пламенная воля"] = {
101255,
},
["Force Player to Start Cutscene"] = {
101256,
108996,
},
["Истощение"] = {
101259,
147383,
147861,
148424,
172140,
207689,
254360,
254361,
287863,
289019,
324378,
324448,
325953,
353259,
366855,
366856,
1269304,
1288858,
},
["На подготовительный плацдарм!"] = {
101260,
103582,
},
["Добро пожаловать на ярмарку!"] = {
101263,
},
["The Sanctuary Must Not Fall: Fail Quest"] = {
101264,
},
["Сумеречный дракон яростного гладиатора"] = {
101282,
},
["The Sanctuary Must Not Fall: Malorne Beam"] = {
101284,
},
["[DND] Root for Toy"] = {
101297,
},
["[DND] Darkmoon Dismount Check Aura"] = {
101300,
},
["[DND] Darkmoon Dismount"] = {
101301,
101308,
102169,
102170,
},
["Магмотоксин"] = {
101302,
},
["See Alysra - Before She's Killed"] = {
101311,
},
["Бой с оружием в каждой руке (активно)"] = {
101315,
},
["Живая огненная стрела"] = {
101325,
},
["Хаотический рост"] = {
101328,
101329,
170871,
170998,
170999,
171000,
171002,
171005,
171006,
296914,
304280,
},
["Серное облако"] = {
101331,
},
["Клинки холода"] = {
101337,
101338,
101339,
},
["Удушение жертвы"] = {
101340,
},
["Spirit's Vengeance Pet Saver"] = {
101349,
},
["Flag Quest"] = {
101358,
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
273167,
275710,
305258,
},
["Battle Pet Control Frames"] = {
101373,
},
["Удушенность"] = {
101385,
},
["Пирокластический заряд"] = {
101395,
},
["Целебный дым"] = {
101399,
},
["Убрать воздушный шарик"] = {
101402,
},
["Пылающее бешенство"] = {
101405,
422779,
},
["Месть Саурфанга"] = {
101406,
101407,
},
["Опаляющее перо - индикатор"] = {
101410,
},
["Нечестивый выстрел"] = {
101411,
},
["Обжигающая паутина"] = {
101413,
},
["[dnd] Toss Stink Bomb"] = {
101418,
},
["Обнаружение невидимых объектов"] = {
101419,
},
["Плененный Тахет"] = {
101422,
},
["Яркий калири"] = {
101424,
},
["[DND] Voodoo Zombie - XX - Death Proc"] = {
101428,
101429,
},
["Сброс цели"] = {
101438,
427732,
},
["Огненный Всплеск"] = {
101476,
101477,
},
["Meteor Smash Birth - Druid of the Flame"] = {
101480,
},
["Пламя господства"] = {
101482,
},
["Состояние горения"] = {
101486,
},
["Опутыватель"] = {
101489,
},
["Battle Pet Unlock Engine"] = {
101490,
},
["Токсичные испарения"] = {
101491,
385442,
385451,
426071,
},
["Вызов водяного покрова"] = {
101492,
},
["Пурпурный иглобрюх"] = {
101493,
},
["Призыв Алисразора"] = {
101494,
},
["Summon Splashing Waters Visual"] = {
101495,
},
["Аура безысходности"] = {
101497,
},
["Метательная морская звезда"] = {
101498,
},
["Cosmetic - Splashing Waters"] = {
101499,
},
["Изготовление метательной морской звезды"] = {
101500,
},
["Общее здоровье"] = {
101502,
101503,
104821,
167090,
167091,
167093,
167094,
172386,
172387,
172450,
172452,
173769,
173770,
173771,
173772,
185508,
185524,
185525,
185534,
185535,
186366,
212403,
212404,
228748,
228750,
229009,
229010,
235215,
235216,
235878,
235879,
236963,
236964,
245260,
245261,
248884,
248885,
282895,
282896,
309723,
335927,
337407,
337411,
365991,
365995,
365997,
370200,
370201,
420088,
455359,
455360,
467056,
467057,
470653,
470654,
},
["[DND] Apple Bob - Create Apples"] = {
101507,
},
["Кодекс Зеррата"] = {
101508,
},
["Valid Host"] = {
101513,
},
["Усиленные удары"] = {
101515,
361965,
361966,
374788,
406305,
406311,
406313,
406494,
407300,
1252117,
1260214,
1269300,
},
["Магнитный огненный шар"] = {
101518,
},
["Закрытие портала"] = {
101526,
178481,
178482,
186272,
233382,
233383,
236505,
240522,
289909,
295931,
342311,
374408,
418521,
419128,
453730,
},
["Wisp Shield"] = {
101529,
},
["Запрет поиска ловцом"] = {
101540,
},
["Пламенное Крыло Алисразор"] = {
101542,
},
["Удар летящего змея"] = {
101545,
115057,
118590,
119500,
120816,
123586,
127806,
127807,
131980,
131985,
206799,
229522,
344487,
373231,
397156,
397163,
397678,
397679,
397680,
397681,
397682,
397683,
397684,
397685,
397686,
},
["Танцующий журавль"] = {
101546,
107270,
114687,
116433,
117401,
117402,
118592,
118593,
119018,
119019,
125799,
125800,
127729,
127730,
128632,
129002,
129003,
129697,
130150,
130151,
130767,
130768,
131122,
131168,
131616,
131617,
138710,
138711,
148730,
148731,
162758,
162759,
178342,
207552,
207554,
211382,
212141,
212142,
241546,
282316,
282331,
283772,
283777,
291249,
291532,
322700,
322729,
330901,
330903,
343730,
458578,
458579,
1250997,
1250999,
},
["Темная опека"] = {
101568,
178819,
222863,
},
["Knockback with Knockdown"] = {
101569,
106061,
},
["Meteor Smash Birth - Prophet of the Flame"] = {
101570,
},
["Стремительный береговой долгоног"] = {
101573,
},
["Boss Fire Portal State"] = {
101580,
},
["Enjoying A Cold One"] = {
101582,
},
["Prophet of the Flame Transform 01"] = {
101583,
},
["Превращение Бейлрока"] = {
101584,
},
["Трамплин М2"] = {
101586,
},
["Жар пламенных недр"] = {
101587,
},
["Пламенные недра"] = {
101588,
101616,
101628,
101944,
},
["Запущенная сигнальная ракета"] = {
101589,
},
["Время вспять"] = {
101590,
101591,
213220,
244632,
404070,
415562,
},
["Временной удар"] = {
101592,
101593,
406183,
},
["Тотем Бейна"] = {
101594,
},
["Накладки для поножей из шкуры дракона"] = {
101598,
101599,
},
["Бросок тотема"] = {
101601,
101602,
101603,
101613,
101614,
101615,
107837,
160853,
400823,
},
["Шмяк!"] = {
101604,
102022,
426883,
432135,
448341,
456823,
473149,
473209,
1217638,
1233209,
1258149,
},
["Prophet of the Flame Transform 02"] = {
101605,
},
["Мурчабло"] = {
101606,
},
["Невидимость Магмаря"] = {
101608,
},
["Гноллобой!"] = {
101612,
110230,
},
["Legendary Quest Aura"] = {
101617,
},
["Baine Visuals"] = {
101624,
254729,
},
["Пробивание металла"] = {
101630,
},
["Призрачный коготь"] = {
101631,
131689,
136675,
},
["Резкий лунный свет"] = {
101632,
},
["Взрыв малой силы"] = {
101640,
},
["Облик Таресгосы"] = {
101641,
407555,
},
["Трансцендентность"] = {
101643,
282016,
282017,
282018,
282023,
282042,
282044,
287563,
292475,
434763,
434767,
434782,
},
["Update Bind Post-Sacrifices"] = {
101644,
},
["Взрыв большой силы"] = {
101655,
},
["Сфера тайного хранилища"] = {
101667,
},
["Сигнал о готовности"] = {
101668,
132286,
},
["Беспокойство"] = {
101678,
281735,
281736,
281738,
281739,
281744,
290019,
},
["Ошибочка"] = {
101679,
},
["Неуверенный удар"] = {
101680,
122009,
},
["Призыв смерча"] = {
101681,
128464,
132670,
143930,
},
["Сомнение"] = {
101682,
130267,
313189,
329438,
401492,
443438,
448562,
1278214,
},
["Плод желаний"] = {
101686,
},
["Бросить большой камень"] = {
101688,
},
["Бросить огромный камень"] = {
101689,
},
["Теряет терпение"] = {
101691,
},
["Туман времени"] = {
101694,
},
["Метание колец"] = {
101695,
101696,
101697,
101698,
101699,
101700,
101734,
101736,
101737,
101738,
101807,
102431,
109765,
181457,
181458,
181467,
},
["Обезьянка ярмарки Новолуния"] = {
101733,
},
["Прочный иолит Подземья"] = {
101735,
},
["Грозовой иолит Подземья"] = {
101740,
},
["Искрящийся иолит Подземья"] = {
101741,
},
["Цельный иолит Подземья"] = {
101742,
},
["Смутный эльфийский хризолит"] = {
101743,
},
["Прожигающий эльфийский хризолит"] = {
101744,
},
["Молниевый эльфийский хризолит"] = {
101745,
},
["Эльфийский хризолит сенсея"] = {
101746,
},
["Заряженный эльфийский хризолит"] = {
101747,
},
["Дзен-эльфийский хризолит"] = {
101748,
},
["Сбалансированный эльфийский хризолит"] = {
101749,
},
["Насыщенный эльфийский хризолит"] = {
101750,
},
["Померкший эльфийский хризолит"] = {
101751,
},
["Светозарный эльфийский хризолит"] = {
101752,
},
["Раздробленный эльфийский хризолит"] = {
101753,
},
["Усиленный эльфийский хризолит"] = {
101754,
},
["Зазубренный эльфийский хризолит"] = {
101755,
},
["Монарший эльфийский хризолит"] = {
101756,
},
["Мощный эльфийский хризолит"] = {
101757,
},
["Живой эльфийский хризолит"] = {
101758,
},
["Всевластный эльфийский хризолит"] = {
101759,
},
["Неизменный эльфийский хризолит"] = {
101760,
},
["Смертоносный лавовый коралл"] = {
101761,
},
["Коварный лавовый коралл"] = {
101762,
},
["Могущественный лавовый коралл"] = {
101763,
},
["Покрытый письменами лавовый коралл"] = {
101764,
},
["Полированный лавовый коралл"] = {
101765,
},
["Затвердевший лавовый коралл"] = {
101766,
},
["Стойкий лавовый коралл"] = {
101767,
},
["Лавовый коралл воителя"] = {
101768,
},
["Лавовый коралл проворства"] = {
101769,
},
["Гибельный лавовый коралл"] = {
101770,
},
["Тревожный лавовый коралл"] = {
101771,
},
["Броский лавовый коралл"] = {
101772,
},
["Лавовый коралл адепта"] = {
101773,
},
["Острый лавовый коралл"] = {
101774,
},
["Искусный лавовый коралл"] = {
101775,
},
["Тончайший лавовый коралл"] = {
101776,
},
["Мастерский лавовый коралл"] = {
101777,
},
["Прозрачный лавовый коралл"] = {
101778,
},
["Тонкий лавовый коралл"] = {
101779,
},
["Неподатливый лавовый коралл"] = {
101780,
},
["Великолепный лавовый коралл"] = {
101781,
},
["Глянцевый лавовый коралл"] = {
101782,
},
["Блистающая сумрачная шпинель"] = {
101783,
},
["Идеально ограненная сумрачная шпинель"] = {
101784,
},
["Сокрытая сумрачная шпинель"] = {
101785,
},
["Мстительная сумрачная шпинель"] = {
101786,
},
["Гравированная сумрачная шпинель"] = {
101787,
},
["Таинственная сумрачная шпинель"] = {
101788,
},
["Очищенная сумрачная шпинель"] = {
101789,
},
["Изменчивая сумрачная шпинель"] = {
101790,
},
["Сумрачная шпинель стража"] = {
101791,
},
["Вневременная сумрачная шпинель"] = {
101792,
},
["Сумрачная шпинель защитника"] = {
101793,
},
["Царственная сумрачная шпинель"] = {
101794,
},
["Хрупкий королевский гранат"] = {
101795,
},
["Ясный королевский гранат"] = {
101796,
},
["Сверкающий королевский гранат"] = {
101797,
},
["Блистательный королевский гранат"] = {
101798,
},
["Рельефный королевский гранат"] = {
101799,
},
["Гладкий светолит"] = {
101800,
},
["Изящный светолит"] = {
101801,
},
["Мягкий светолит"] = {
101802,
},
["Растрескавшийся светолит"] = {
101803,
},
["Мистический светолит"] = {
101804,
},
["Фолиант открытий"] = {
101805,
},
["Метание колец: сплетни"] = {
101808,
},
["Потратить жетон"] = {
101814,
},
["ЛАВА!"] = {
101818,
},
["Сумеречный дракон беспощадного гладиатора"] = {
101821,
},
["Отрицательный эффект: сопротивляемость ко всем школам магии"] = {
101822,
},
["Шмяк! Корень"] = {
101829,
},
["Положительный эффект: плащ теней"] = {
101830,
},
["Взять жирную лягушку"] = {
101832,
101833,
},
["Пылающий топор"] = {
101834,
101836,
},
["[DND] Whack-a-Gnoll Kill Credit"] = {
101835,
},
["Ремонт поврежденного танка"] = {
101838,
},
["В тени"] = {
101841,
411254,
411542,
449682,
461890,
469970,
1257880,
},
["Изготовление подковы"] = {
101845,
},
["Подковать Малышку"] = {
101847,
},
["Теплый поток"] = {
101849,
101850,
462679,
},
["Уничтожение портала"] = {
101856,
218184,
220176,
247315,
},
["Эффект уничтожения портала"] = {
101857,
},
["Снять с Малышки старые подковы"] = {
101858,
},
["Усыхание сердца"] = {
101860,
101873,
426643,
},
["Измельчение редких трав"] = {
101863,
},
["Схватить апельсин"] = {
102553,
121905,
},
["Начертание предсказания Воржея"] = {
101868,
},
["Постреляем-ка!"] = {
101871,
267022,
},
["Создать приз Новолуния"] = {
101874,
},
["Последняя песнь Лиары"] = {
101875,
101876,
},
["Промах по цели"] = {
101877,
},
["Лечение раненого работника"] = {
101883,
},
["Музыка видения Анахроноса"] = {
101884,
},
["Омерзительное сокрушение"] = {
101885,
101886,
},
["Tarecgosa Intro Music"] = {
101887,
},
["Пинок в лицо"] = {
101888,
158665,
199645,
306399,
433539,
1270770,
},
["Fire Hawk Bombing Run Song"] = {
101890,
},
["Плач мертвых"] = {
101891,
192651,
200663,
201686,
224171,
},
["EoE Scene Music"] = {
101892,
},
["Очистка ужасной ауры"] = {
101895,
},
["Foothold Assault Song"] = {
101896,
101897,
},
["Сход снегов"] = {
101907,
219493,
219497,
219520,
387683,
},
["Вызов странного снеговика"] = {
101909,
},
["Бросок чудного снеговика"] = {
101910,
},
["Вызов дерева Зимнего Покрова"] = {
101911,
},
["Нацеливание броска дерева Зимнего Покрова"] = {
101912,
},
["Визуальный эффект ловца с горящими глазами"] = {
101913,
},
["Emergency Extraction Music"] = {
101914,
},
["Нацеливание броска странного снеговика"] = {
101915,
},
["Alignment Music 01"] = {
101917,
},
["Метание упыря"] = {
101919,
},
["Штаны спасителя мира"] = {
101920,
},
["Бриджи лавового землетрясения"] = {
101921,
},
["Мечтательные повязки Света"] = {
101922,
},
["Наручи непобедимой силы"] = {
101923,
},
["Колчедановые ножные латы очищения от зла"] = {
101924,
},
["Ножные латы неудержимого разрушителя"] = {
101925,
},
["Ожог пламенных недр"] = {
101927,
},
["Основы храбрости"] = {
101928,
},
["Наручи спасителя душ"] = {
101929,
},
["Music 02 Aura"] = {
101930,
},
["Наручи разрушительной силы"] = {
101931,
},
["Наручи титанового стража"] = {
101932,
},
["Поножи защитника природы"] = {
101933,
},
["Поножи из смертоносной чешуи"] = {
101934,
},
["Поножи Тени Клинка"] = {
101935,
},
["Поножи расколотой земли"] = {
101936,
},
["Наручи вечной безмятежности"] = {
101937,
},
["Бросок дерева Зимнего Покрова"] = {
101938,
},
["Грозовые нарукавники из смертоносной чешуи"] = {
101939,
},
["Нарукавники Тени Клинка"] = {
101940,
},
["Наручи охотника-убийцы"] = {
101941,
},
["Throw Strange Snowman Trigger"] = {
101942,
},
["Throw Winter Veil Tree Trigger"] = {
101945,
},
["Alignment Music 03"] = {
101947,
},
["Legend Music 01"] = {
101949,
},
["Generic Camera Channeling Beam - Same Summoner"] = {
101975,
},
["Сияние пламенных недр"] = {
101980,
},
["Искажающая бомба"] = {
101983,
101984,
102516,
102652,
},
["Воздушный шар Альянса"] = {
101986,
},
["Создание шипучки из луноягоды"] = {
101988,
},
["Воздушный шар Орды"] = {
101989,
260462,
},
["Сплетни - создание ружья"] = {
101990,
101991,
},
["Установка флага ярмарки Новолуния"] = {
101992,
},
["Изготовление флага Новолуния"] = {
101993,
},
["Шмяк! Аура вызова"] = {
101994,
},
["Шмяк! Вызов держателя гноллов"] = {
101995,
},
["Аура гнолла - можно бить"] = {
101996,
},
["Установить флаг ярмарки Новолуния"] = {
102006,
},
["Molten Barrage Targeting 1"] = {
102023,
},
["Molten Barrage Targeting 2"] = {
102024,
},
["Шмяк! Призыв"] = {
102036,
102043,
102044,
},
["Опаление"] = {
102045,
102056,
102057,
134647,
242745,
269943,
411118,
417518,
424595,
1214695,
1220867,
1264205,
},
["Лягушки в панировке"] = {
102050,
},
["Dummy 5.0 Talent"] = {
102052,
},
["Приготовить хрустящую лягушку"] = {
102053,
},
["Метание кольца"] = {
102058,
},
["Frozen Servitor Spawn Missle"] = {
102059,
},
["Гнилостный плевок"] = {
102063,
153485,
153496,
153680,
153681,
1306381,
1308862,
},
["Ground Slam Primer"] = {
102117,
},
["Отмена волшебных крыльев"] = {
102120,
314773,
335494,
335716,
335717,
},
["Телепорт в Синее святилище драконов"] = {
102126,
},
["Извергающаяся лава"] = {
102131,
394607,
394614,
394616,
394623,
468574,
468615,
},
["Раскол доспехов"] = {
102132,
},
["Whack-a-Gnoll - Gnoll Spawn"] = {
102136,
},
["Whack-a-Gnoll - Player - action bar removed"] = {
102137,
},
["Лунное копье"] = {
102149,
102150,
102151,
102152,
},
["Обжигание плоти"] = {
102158,
126298,
126301,
},
["Выплавка призрачного железа"] = {
102165,
},
["Выплавка триллия"] = {
102167,
},
["Горное дело (дзен-мастер)"] = {
102168,
},
["Танк!"] = {
102178,
},
["Ливень сердец"] = {
102179,
},
["Очи богини"] = {
102181,
102248,
102605,
102606,
102608,
},
["Пронзающий взор Элуны"] = {
102182,
102183,
},
["Frozen Servitor Spawn Aura"] = {
102185,
},
["Призыв ледяного служителя"] = {
102187,
},
["Бросок молота - сплетни"] = {
102188,
102189,
},
["Призыв парового танка ярмарки Новолуния"] = {
102190,
},
["Gossip for Tonk Controller"] = {
102191,
102192,
},
["Лунная стрела"] = {
102193,
171336,
1261700,
1263137,
},
["Phase Shift: Training Master Completion"] = {
102195,
},
["Глыба льда"] = {
102198,
102199,
102480,
105432,
105433,
107848,
391203,
1258099,
},
["Обруч тайной магии"] = {
102206,
},
["Призыв живого воздуха"] = {
102207,
106299,
},
["Удушающий парфюм"] = {
102208,
102233,
},
["Вызов крови"] = {
102213,
102214,
102215,
102217,
},
["Снятие шкур (дзен-мастер)"] = {
102220,
},
["Изготовление сверкающего \"самоцвета\""] = {
102221,
},
["Оглушение смерти"] = {
102229,
},
["Агрессия"] = {
102230,
119626,
141183,
143754,
143771,
197954,
240786,
243192,
243193,
243557,
243559,
310471,
333432,
361017,
456291,
},
["Aggro Periodic"] = {
102231,
},
["Aggro Thrall"] = {
102232,
102235,
},
["Al'akir Knockback Fix"] = {
102234,
},
["Taunt Me"] = {
102236,
114915,
},
["Пронзающие шипы"] = {
102238,
102239,
356808,
359112,
359114,
415063,
},
["Сладкозвучная колыбельная"] = {
102240,
102245,
102247,
},
["Слезы Элуны"] = {
102241,
102242,
102243,
102244,
102249,
},
["Визуальный эффект - рост"] = {
102253,
102255,
},
["Сверкающий удар"] = {
102257,
248494,
},
["Сияние Элуны"] = {
102258,
102259,
},
["Клинок королевы"] = {
102260,
248496,
},
["CPR: Power Bar"] = {
102261,
},
["Компресс"] = {
102268,
},
["[DND] Player exits Tonk"] = {
102270,
},
["Визуальный эффект - щупальце"] = {
102279,
},
["Астральный скачок"] = {
102280,
137452,
410939,
410941,
},
["Зачарованное отражение"] = {
102284,
102288,
102291,
102293,
102294,
},
["Темная дымка"] = {
102286,
102287,
362399,
362400,
},
["HMC Dummy Effect Vehicle 1"] = {
102290,
},
["Порождение метательного щупальца"] = {
102296,
},
["Заглушка для заклинания"] = {
102298,
},
["Frozen Servitor Spawn Disable Aura"] = {
102300,
},
["Сценарий щупальца"] = {
102302,
},
["CPR: Choking Trigger"] = {
102303,
},
["CPR: Choking Effect"] = {
102304,
},
["Крест марионетки"] = {
102310,
},
["Веревочки марионетки"] = {
102312,
102315,
102318,
102319,
102333,
102345,
},
["Воздух"] = {
102313,
102314,
},
["Общительный грелль"] = {
102317,
},
["Earthen Ring Ride Vehicle"] = {
102322,
},
["Thrall Ride Vehicle"] = {
102323,
},
["Compress: Player Cast"] = {
102324,
},
["Electric Shock: Player Cast"] = {
102330,
},
["Air: Player Cast"] = {
102331,
},
["Слуга Королевы"] = {
102334,
},
["Служитель Земли - уход"] = {
102336,
},
["Метка!"] = {
102341,
264919,
267359,
275295,
303404,
360365,
385190,
},
["Железная кора"] = {
102342,
197061,
},
["Стремительный лесной долгоног"] = {
102346,
},
["Стремительный весенний долгоног"] = {
102349,
},
["Стремительная птица любви"] = {
102350,
},
["Щит Кенария"] = {
102351,
102352,
},
["Песочный скарабей"] = {
102353,
},
["Массовое оплетение"] = {
102359,
424495,
424496,
424497,
424498,
427566,
428695,
429683,
429685,
429686,
},
["Spawn Tentacle Trigger"] = {
102360,
},
["Костюм красного огра-мага"] = {
102362,
},
["Создание хрустящей лягушки"] = {
102363,
},
["Благословение бронзовых драконов"] = {
102364,
247100,
412830,
},
["Фальшивый саркофаг"] = {
102365,
},
["Туманная кожа"] = {
102366,
124627,
},
["Detect Quest Invis 9"] = {
102367,
},
["Detect Quest Invis 10"] = {
102368,
},
["Detect Quest Invis 11"] = {
102369,
},
["Quest Invis 9"] = {
102370,
},
["Quest Invis 10"] = {
102371,
102389,
},
["Пожар в саду"] = {
102372,
},
["Плевок сидром"] = {
102375,
},
["Временной взрыв"] = {
102381,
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
177092,
206612,
206613,
206614,
214049,
214050,
219982,
219984,
257645,
393031,
395023,
418202,
436345,
436696,
},
["Миска с фруктами"] = {
102386,
102426,
134299,
},
["Отмена задания Новолуния"] = {
102391,
},
["Отмена задания Мулгора"] = {
102392,
},
["Carry Keg (TEMP)"] = {
102402,
},
["Force Reaction Sparring Trainees"] = {
102403,
},
["Положить бочку"] = {
102404,
},
["Флакон духов"] = {
102408,
},
["Темный лунный свет"] = {
102414,
474658,
},
["Золотая миска"] = {
102415,
},
["Прочитать свиток летнего пламени"] = {
102419,
},
["Прочитать свиток осеннего бриза"] = {
102423,
},
["Прочитать свиток весеннего дождя"] = {
102424,
},
["Прочитать свиток серебристого тумана"] = {
102425,
},
["Force Reaction Jaomin Po"] = {
102429,
},
["Frozen Servitor Spawn Disable Effect"] = {
102443,
},
["Призыв мастера Ли Фэя"] = {
102445,
},
["Forcecast Summon Master Li Fei"] = {
102446,
},
["Cave of Scrolls Credit"] = {
102447,
},
["Спасти фермера Сладкого Ветерка"] = {
102451,
},
["Молот возмездия"] = {
102453,
102454,
204939,
204940,
282092,
282096,
282097,
282108,
282127,
282132,
},
["Portal Status: Active"] = {
102456,
},
["Portal Status: Shutting Down"] = {
102457,
},
["Призвать хозенского повара"] = {
102459,
},
["Summon Hozu Chief Assistant 1"] = {
102461,
},
["Summon Hozu Chief Assistant 2"] = {
102462,
},
["Ледяные клинки"] = {
102467,
102468,
102476,
160296,
178420,
178421,
178423,
178424,
218931,
},
["Fire Cave Fire Visual"] = {
102471,
},
["Покровительство луны"] = {
102472,
},
["The Art of War Initialize"] = {
102477,
},
["Бросок льдом"] = {
102478,
},
["Выживший страж сада"] = {
102481,
},
["Summon Hozu Chief: Controller"] = {
102487,
},
["Белый ездовой верблюд"] = {
102488,
},
["Отслеживание: достижение, связанное с Тирандой"] = {
102491,
},
["Orchard Survivor Turn-in"] = {
102492,
},
["Призвать Шпенни"] = {
102496,
},
["Призыв Гарроша"] = {
102497,
120753,
135783,
135857,
173940,
306773,
},
["Boss Emote - Spenny 01"] = {
102500,
},
["Boss Emote - Spenny 02"] = {
102501,
},
["Boss Emote - Spenny 03"] = {
102503,
},
["Boss Emote - Garrosh 01"] = {
102504,
},
["Boss Emote - Garrosh 02"] = {
102506,
},
["Благословение красного пламени"] = {
102508,
},
["Благословение синего пламени"] = {
102509,
},
["Благословение лилового пламени"] = {
102510,
},
["Создание гербовой накидки завоевания"] = {
102512,
102513,
},
["Оскверненный гиппогриф"] = {
102514,
},
["Fire Crash Phase Shift"] = {
102515,
},
["Призвать Мишку"] = {
102523,
107575,
113091,
119566,
119568,
125949,
},
["Boss Emote - Garrosh 03"] = {
102528,
},
["Boss Emote - Nazgrim 01"] = {
102529,
102903,
},
["Подавление песочных часов"] = {
102534,
},
["HMC Dummy Effect Vehicle 2"] = {
102536,
},
["CPR: Kill Credit"] = {
102537,
},
["Достижение, связанное с Тирандой: неудача"] = {
102539,
},
["Демон: замечен противник"] = {
102540,
},
["Отслеживание основных полезных аур"] = {
102541,
},
["Достижение, связанное с Тирандой: заклинание"] = {
102542,
},
["Воплощение: аватара Пеплошкурой"] = {
102543,
252071,
},
["CPR Target: Choking Aura"] = {
102549,
},
["Оплетение Тралла корнями"] = {
102550,
},
["Держит апельсин"] = {
102554,
102555,
},
["Boss Emote - Nazgrim 02"] = {
102556,
102904,
},
["Summon Ban Attacker"] = {
102557,
},
["Воплощение: Страж Урсока"] = {
102558,
394786,
},
["Воплощение: избранный Элуны"] = {
102560,
184747,
390414,
394013,
},
["Демоническая хватка"] = {
102561,
105720,
139142,
183872,
},
["Перенос ко входу"] = {
102564,
213344,
225796,
232294,
232295,
246190,
412024,
},
["Nazgrim Grant Vision 01"] = {
102566,
},
["Удар в один цунь"] = {
102568,
113833,
},
["Дыхание Бесконечности"] = {
102569,
216134,
216137,
347149,
350134,
351081,
354548,
412835,
414280,
},
["Boss Emote - Nazgrim 03"] = {
102570,
102907,
},
["Клонирование основного запаса здоровья"] = {
102571,
},
["Nazgrim Shake Camera"] = {
102575,
},
["Nazgrim Remove See Invis 10"] = {
102577,
},
["Перенос в Рубиновое святилище драконов"] = {
102579,
247886,
},
["Ледяные цепи"] = {
102582,
207997,
208003,
232730,
414191,
414192,
},
["Fiery Explosion Periodic Aura"] = {
102584,
},
["Бань провоцирует могу"] = {
102587,
},
["Ледяная длань"] = {
102593,
220817,
},
["Quest Invisibility Detection 5"] = {
102594,
},
["Quest Invisibility Detection 15 - CUSTOM"] = {
102596,
},
["Boss Emote - Nazgrim 04"] = {
102597,
},
["Nazgrim Grant Vision 02"] = {
102611,
},
["Quest Invisibility Detection 12"] = {
102614,
},
["Quest Invisibility Detection 13"] = {
102615,
},
["Quest Invisibility Detection 16"] = {
102616,
},
["Свиток летнего пламени"] = {
102617,
},
["Текст свитка осеннего бриза"] = {
102618,
},
["Текст свитка весеннего дождя"] = {
102619,
},
["Текст свитка серебристого тумана"] = {
102620,
},
["Timer Aura - LOSE See 11"] = {
102621,
},
["Quest Invisibility Detection 17"] = {
102622,
},
["Timer Aura - LOSE See 12"] = {
102623,
},
["Timer Aura - LOSE See 13"] = {
102624,
},
["Quest Invisibility Detection 18"] = {
102625,
},
["Nazgrim Shake Camera SELF"] = {
102628,
},
["Святая стена"] = {
102629,
},
["Благословение Хо"] = {
102630,
},
["Summon Undead Ship 01"] = {
102631,
},
["Призыв духа огня"] = {
102632,
108984,
128700,
},
["Summon Undead Ship 02"] = {
102633,
},
["Boss Emote - Garrosh 04"] = {
102635,
},
["Boss Emote - Garrosh 05"] = {
102638,
},
["Модификация видения ауры, праздник 1"] = {
102645,
},
["Perfection: Spell Bar"] = {
102646,
},
["Perfection: Kill Credit"] = {
102650,
},
["Remove Quest Invisibility Detection"] = {
102651,
},
["Boss Emote - Nazgrim 05"] = {
102654,
},
["Boss Emote - Nazgrim 06"] = {
102655,
},
["Призвать Свистолова"] = {
102656,
},
["Стрела времени"] = {
102658,
102659,
410819,
},
["Четки Света"] = {
102660,
102661,
110008,
203691,
},
["Грязный дар"] = {
102662,
102663,
109908,
},
["Брошь Варо'тена"] = {
102664,
102665,
},
["Пелена лжи"] = {
102666,
102667,
},
["Пески часов Времени"] = {
102668,
386475,
},
["Прекращение тренировки"] = {
102669,
106795,
},
["Boss Emote - Fizztrap 01"] = {
102679,
},
["Boss Emote - Fizztrap 02"] = {
102680,
},
["RP 1"] = {
102681,
191255,
},
["Boss Emote - Fizztrap 03"] = {
102682,
},
["Boss Emote - Fizztrap 04"] = {
102683,
},
["RP 2"] = {
102684,
},
["RP 3"] = {
102685,
},
["Player Summon Zeppelin Scene"] = {
102686,
},
["Стражи рощи"] = {
102693,
1226140,
},
["Бинты из ветрошерсти"] = {
102697,
},
["Плотные бинты из ветрошерсти"] = {
102698,
102699,
},
["Fiery Explosion Periodic Aura 02"] = {
102700,
},
["Boss Emote - Fizztrap 05"] = {
102704,
},
["Boss Emote - Fizztrap 06"] = {
102705,
},
["Boss Emote - Fizztrap 07"] = {
102707,
},
["Nazgrim Grant Vision 03"] = {
102709,
},
["Удаление ледяной гробницы"] = {
102722,
},
["Освобождение"] = {
102724,
111772,
123060,
146708,
154147,
154152,
155103,
159378,
168509,
178389,
188455,
188462,
189457,
192217,
192387,
192493,
193017,
194321,
195039,
202595,
207930,
208883,
212117,
222387,
222693,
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
253096,
254830,
254869,
254972,
254991,
255889,
256330,
257256,
257322,
257325,
257991,
258632,
258654,
260624,
261753,
262085,
264831,
265373,
272117,
272857,
275237,
276750,
285718,
286778,
289185,
289188,
291308,
294518,
296317,
297416,
300656,
302375,
302472,
302489,
303675,
312914,
317764,
319761,
327913,
327914,
330821,
332317,
338710,
340096,
341409,
341410,
342127,
344016,
345965,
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
374888,
374951,
375292,
376242,
383083,
385177,
386807,
386936,
388558,
400409,
417462,
430638,
430809,
433001,
433596,
440460,
445796,
449497,
453499,
457538,
461070,
461287,
461471,
468614,
470913,
473832,
474643,
474646,
1222952,
1224419,
1234215,
1235167,
1242230,
1244485,
1244486,
1244491,
1244492,
1254397,
1256761,
1257538,
1259357,
1272843,
1280243,
1287193,
1288072,
1313207,
},
["Знак немоты"] = {
102726,
},
["Призвать корабль"] = {
102727,
},
["Balance Pole Visual"] = {
102728,
},
["Player Summon Attack Planes"] = {
102729,
},
["Summon Attack Planes"] = {
102730,
},
["Remove Quest Invisibility Detection 20"] = {
102731,
},
["Summon Attack Planes 02"] = {
102733,
},
["Player Summon Attack Planes 02"] = {
102734,
},
["Ship Ping Zeppelins"] = {
102735,
},
["Fiery Explosion Periodic Aura 03"] = {
102736,
},
["Проклятье застенчивости"] = {
102737,
},
["Despawn Zeppelins"] = {
102739,
},
["Сила храброго"] = {
102740,
102775,
},
["Уклонение змеи"] = {
102741,
102778,
},
["Искусность проворного"] = {
102742,
102776,
},
["Ловкость тигра"] = {
102743,
102747,
},
["Скорость мангуста"] = {
102744,
102745,
102777,
},
["Дух мудрости"] = {
102746,
102780,
},
["Интеллект мудреца"] = {
102748,
102779,
},
["Boss Emote - Garrosh 06"] = {
102753,
},
["Спасение Метцена засчитано"] = {
102760,
},
["Boss Emote - Garrosh 07"] = {
102763,
},
["Boss Emote - Fizztrap 08"] = {
102764,
},
["Разъярен"] = {
102768,
},
["Boss Emote - Nazgrim 07"] = {
102769,
},
["Boss Emote - Garrosh 08"] = {
102770,
},
["Boss Emote - Garrosh 09"] = {
102771,
},
["Crack Shot! - Vehicle Test"] = {
102774,
},
["Возвращение украденных подарков"] = {
102781,
},
["Постреляем-ка! - Отображение состояния"] = {
102789,
},
["Вихрь Урсола"] = {
102793,
102794,
118283,
127797,
},
["Порча Смертокрыла"] = {
102797,
},
["Over the Deep Blue Initialize"] = {
102798,
},
["Призвать дирижабль"] = {
102811,
271907,
271916,
271917,
},
["The Great Banquet: Kill Credit"] = {
102819,
},
["The Great Banquet: Summon High Elder Cloudfall"] = {
102828,
},
["High Elder Guardian Aura"] = {
102834,
},
["Fade to Black INSTANT"] = {
102839,
112885,
129809,
281479,
},
["Призвать дирижабль Нефритового Леса"] = {
102840,
},
["Summon Camera 02"] = {
102842,
},
["Balance Pole Bell Credit"] = {
102843,
},
["The Great Banquet: Quest Complete"] = {
102844,
},
["Dragon Soul Cosmetic"] = {
102845,
108544,
109731,
},
["The Great Banquet: Knockdown Stone Fist"] = {
102847,
},
["Призвать корабль Альянса"] = {
102850,
},
["Intro Verification Aura"] = {
102851,
},
["Balance Pole Exit Jump"] = {
102854,
},
["Forcecast Balance Pole Exit Jump"] = {
102856,
},
["Выдавливание жизни"] = {
102860,
102861,
},
["Update Zone Auras + Boss Whisper"] = {
102863,
},
["На ярмарку!"] = {
102864,
},
["Бросить апельсин"] = {
102865,
115678,
},
["Xiao: Faction Change Players"] = {
102876,
},
["Xiao: Faction Reset Players"] = {
102877,
},
["Boiling Cauldron Aura"] = {
102878,
},
["Призвать кипящий котел"] = {
102879,
},
["Boiling Cauldron Threat"] = {
102880,
},
["Котел на привязи"] = {
102881,
},
["Тщательный сбор"] = {
102883,
1244624,
},
["Boss Emote - Officer 01"] = {
102884,
},
["Собрать экстракт краснолиста"] = {
102885,
102887,
},
["Boss Emote - Officer 02"] = {
102900,
},
["NPC Juggle Torch Aura"] = {
102905,
},
["Boss Emote - Goblin 01"] = {
102906,
},
["Cauldron Guardian Aura"] = {
102908,
},
["Светящийся покров"] = {
102915,
},
["Teleport Player to Jade Forest"] = {
102917,
},
["Demon Portal Cosmetic"] = {
102918,
},
["Dragon Soul Cosmetic Beam"] = {
102919,
},
["Портал в Круговерть Пустоты"] = {
102920,
225335,
228648,
},
["Скорость Скверны"] = {
102922,
},
["Тяжелый ларец"] = {
102923,
},
["High Elder Aura"] = {
102928,
},
["Player to Crash [TEMP]"] = {
102929,
},
["Teleport Player to Crash Site"] = {
102930,
},
["Демоническая хватка - корни"] = {
102937,
},
["Проклятие лягушки"] = {
102938,
109314,
},
["Проклятие скунса"] = {
102939,
},
["Проклятие черепахи"] = {
102940,
},
["Проклятие журавля"] = {
102941,
},
["Проклятие крокодила"] = {
102942,
},
["Вмешательство старейшины"] = {
102944,
},
["Shadowcloak Stalker Cosmetic"] = {
102951,
},
["The Rumpus: Summon Combatant"] = {
102952,
},
["В Румпус"] = {
102953,
},
["Forcecast Transform Crane"] = {
102955,
},
["Forcecast Transform Crocodile"] = {
102956,
},
["Forcecast Transform Fish"] = {
102957,
},
["Forcecast Transform Frog"] = {
102958,
},
["Forcecast Transform Skunk"] = {
102959,
},
["Forcecast Transform Turtle"] = {
102960,
},
["HMC Dummy Effect Demon Creator 1"] = {
102961,
},
["Отменить превращения"] = {
102962,
},
["The Rumpus: Aura Complete"] = {
102963,
},
["CPR: General Trigger to Mishka"] = {
102964,
},
["Summon Mishka: Text Aura"] = {
102968,
102969,
},
["Kiryn Rescue Script"] = {
102970,
},
["Призвать Кирин"] = {
102971,
105977,
125794,
131004,
},
["Flag Kiryn Tracking Quest"] = {
102972,
},
["Higher Ground Abandon"] = {
102973,
},
["Clear Kiryn Tracking Quest"] = {
102974,
},
["Рыщущие тени"] = {
102983,
102984,
102985,
},
["Rivett Rescue Script"] = {
102986,
},
["Flag Rivett Tracking Quest"] = {
102987,
},
["Призыв Риветта"] = {
102988,
105978,
106232,
113016,
125820,
131002,
},
["Прыжок риветта"] = {
102991,
},
["The Rumpus: Summon Brute"] = {
102993,
},
["Прогулка в тенях"] = {
102994,
103020,
158783,
158785,
158786,
193595,
284063,
1237880,
},
["Бросок риса"] = {
102998,
},
["Clear Rivett Tracking Quest"] = {
102999,
},
["Gorrok Rescue Script"] = {
103007,
},
["Высасывающие тени"] = {
103013,
103016,
},
["Flag Gorrok Tracking Quest"] = {
103014,
},
["Призвать Горрока"] = {
103015,
105980,
131003,
},
["Темный душитель"] = {
103018,
131262,
},
["Clear Gorrok Tracking Quest"] = {
103022,
},
["Shokia Rescue Script"] = {
103026,
},
["Flag Shokia Tracking Quest"] = {
103027,
},
["Призвать Шокию"] = {
103028,
105981,
125808,
},
["Clear Shokia Tracking Quest"] = {
103029,
},
["Forcecast Ride Vehicle"] = {
103031,
107050,
},
["Force Reaction Tushui Monks"] = {
103051,
},
["Generic Quest Invisibility Detection 25"] = {
103059,
},
["Rock Jump A"] = {
103069,
},
["Rock Jump B"] = {
103070,
},
["Forcecast Rock Jump A"] = {
103071,
},
["Forcecast Rock Jump B"] = {
103072,
},
["Instakill Spawn Group"] = {
103073,
},
["Черепаха ярмарки Новолуния"] = {
103074,
},
["Воздушный шар ярмарки Новолуния"] = {
103076,
140218,
},
["Rock Jump C"] = {
103077,
},
["Forcecast Rock Jump C"] = {
103078,
},
["Left Bag Aura"] = {
103080,
},
["Пляшущий медведь ярмарки Новолуния"] = {
103081,
},
["Right Bag Aura"] = {
103082,
},
["Электрическая аура"] = {
103105,
298612,
},
["Boss Emote - Unstable Solinoid"] = {
103106,
},
["Призвать соленоид"] = {
103107,
},
["Cosmetic Rope Beam"] = {
103109,
119901,
119959,
},
["Освободить цзинь-ю"] = {
103115,
},
["Выманить дух воды"] = {
103116,
},
["The Great Banquet: Summon Wu's Mug"] = {
103120,
},
["The Great Banquet: Despawn Wu's Mug"] = {
103121,
},
["Поймать дух воды"] = {
103124,
},
["Глыбик"] = {
103125,
},
["Наполнить бочку"] = {
103126,
184755,
396616,
396698,
396699,
},
["Flying Colors: Quest Complete"] = {
103138,
},
["See Fires Script"] = {
103143,
},
["Jade Forest - Wreck of the Sky Shark - Invisibility Detection 15"] = {
103144,
},
["Jade Forest - Wreck of the Sky Shark - Invisibility Detection 16"] = {
103145,
},
["Jade Forest - Wreck of the Sky Shark - Invisibility Detection 17"] = {
103146,
},
["Jade Forest - Wreck of the Sky Shark - Invisibility Detection 18"] = {
103147,
},
["Праведное рассечение"] = {
103149,
103151,
103161,
},
["Teleport to Playful Spirit Location 1"] = {
103152,
},
["Осадок краснолиста"] = {
103153,
},
["Teleport to Playful Spirit Location 2"] = {
103154,
},
["Teleport to Playful Spirit Location 3"] = {
103155,
},
["Teleport to Playful Spirit Location 4"] = {
103156,
},
["A Strong Back: Dragging Aura On"] = {
103157,
},
["A Strong Back: Dragging Aura Off"] = {
103158,
},
["Призыв духа воды"] = {
103163,
103538,
104017,
105891,
108983,
},
["Легкое опьянение"] = {
103164,
118101,
158559,
1300575,
1303890,
},
["Cancel See Eastern Fire"] = {
103165,
},
["Cancel See Western Fire"] = {
103166,
},
["Cancel See Southern Fire"] = {
103167,
},
["Cancel See Northern Fire"] = {
103168,
},
["Олень помощника"] = {
103170,
},
["Отмщение земли"] = {
103173,
103174,
103176,
103177,
103178,
},
["Сочащиеся тени"] = {
103175,
103182,
201037,
205014,
205015,
},
["Черная кровь земли"] = {
103180,
103785,
103851,
},
["Спасти детеныша"] = {
103181,
190286,
},
["Горный конь"] = {
103195,
},
["Стремительный горный конь"] = {
103196,
},
["Призыв самодельного динамита"] = {
103205,
},
["An Windfur Companion (Summon)"] = {
103206,
},
["Рискованное расстояние"] = {
103220,
},
["Разнефричивание"] = {
103224,
},
["Активация катапульты"] = {
103231,
122204,
},
["Призвать павшего солдата"] = {
103233,
},
["Ужасный взгляд"] = {
103236,
},
["The Debriefing 02: Summon Sully Vehicle"] = {
103237,
},
["The Debriefing 02: Teleport In"] = {
103239,
},
["Корабль Альянса"] = {
103240,
},
["Абсолютное повиновение"] = {
103241,
110096,
},
["Proximity Risk - TEST VERSION"] = {
103242,
},
["Spirit of Water Guardian Aura"] = {
103244,
},
["Water Spirit Guardian Aura"] = {
103245,
105890,
},
["Эффект вызова ледяной гробницы"] = {
103249,
},
["Icy Tomb Summon Trigger"] = {
103250,
},
["Сбор клетки енота"] = {
103253,
},
["Громовой нефрит"] = {
103254,
},
["Pickup Orc"] = {
103259,
},
["Update Zone Auras, Phase Shift, and Interactions"] = {
103261,
177502,
232929,
334265,
},
["Доклад Сулла"] = {
103274,
},
["The Debriefing 02: Assemble Raccoon Cage Effect"] = {
103290,
},
["Плащ теней: сброс уровня угрозы"] = {
103319,
},
["Содержимое тележки с воздушными шарами"] = {
103320,
},
["Thundering Jade (effect)"] = {
103323,
},
["Время Сумерек"] = {
103327,
106174,
106370,
106371,
106389,
},
["Generic Quest Invisibility Detection 20"] = {
103339,
},
["Сумеречное рассечение"] = {
103362,
103363,
103526,
},
["Активировать гоблинский автотранспортер"] = {
103366,
},
["Bungie Jump 01"] = {
103367,
},
["Summon Bungie Bunny 01"] = {
103368,
},
["Прыгающий луч"] = {
103397,
},
["Центр AOI"] = {
103399,
},
["Reverse Cast Bungie Beam"] = {
103401,
},
["Замена справочника ярмарки Новолуния"] = {
103413,
},
["Shadow Ambusher Stealth Buff"] = {
103420,
},
["Герой-защитник"] = {
103421,
},
["Доклад Релла"] = {
103422,
},
["The Debriefing 01: Summon Rell Vehicle"] = {
103425,
},
["The Debriefing 01: Teleport In"] = {
103428,
},
["An Windfur Companion Aura"] = {
103429,
},
["The Debriefing 01: Summon Sully"] = {
103430,
},
["The Debriefing 01: Summon Little Yu"] = {
103431,
},
["The Debriefing 01: Despawn Summons"] = {
103432,
},
["Reverse Cast Beam"] = {
103433,
},
["Разрушающие тени"] = {
103434,
103948,
},
["Bungie Beam 02"] = {
103436,
},
["The Debriefing 01: Summon Master"] = {
103437,
},
["Summon Bungie BEAM Bunny 01"] = {
103439,
},
["Cancel Beam"] = {
103442,
151134,
},
["Bungie Beam 03"] = {
103443,
},
["The Debriefing 01: Amber's Anim Aura"] = {
103444,
},
["The Debriefing 01: Summon Foe"] = {
103445,
},
["Призвать уцелевший сундук с припасами"] = {
103446,
},
["Player Summon Supply Crate"] = {
103447,
},
["Generic Quest Invisibility Detection 21"] = {
103458,
},
["Онефричивание"] = {
103475,
104147,
104563,
134216,
},
["Исследовать нефритовую статую"] = {
103487,
},
["Резонирующий кристалл"] = {
103494,
103545,
103640,
136970,
},
["Сфера рассоздания"] = {
103521,
103571,
103627,
103946,
104002,
105336,
109187,
110780,
},
["Распыленная сфера"] = {
103527,
104031,
106836,
},
["Проверка аггро плаща теней, незаметность"] = {
103530,
},
["The Debriefing 02: Southeastern Credit"] = {
103531,
},
["The Debriefing 02: Southwestern Credit"] = {
103532,
},
["The Debriefing 02: Northern Credit"] = {
103533,
},
["Опасность"] = {
103534,
250391,
257332,
262032,
280756,
305439,
327342,
327449,
359761,
},
["Trigger Water Spirit Completion"] = {
103535,
},
["Предупреждение"] = {
103536,
185015,
235767,
265750,
288906,
288907,
289944,
289945,
305413,
306541,
306585,
313270,
326155,
332966,
333238,
337377,
370437,
370580,
371319,
371321,
402708,
1214676,
1238836,
1257667,
},
["The Debriefing 02: Summon Amber"] = {
103537,
},
["The Debriefing 02: Summon Little Yu"] = {
103539,
},
["The Debriefing 02: Summon Rell"] = {
103540,
},
["Безопасность"] = {
103541,
291444,
291445,
317106,
327341,
327448,
336268,
},
["The Debriefing 02: Summon Master"] = {
103542,
},
["The Debriefing 02: Despawn Summons"] = {
103543,
},
["Паровой танк ярмарки Новолуния"] = {
103544,
},
["Дирижабль ярмарки Новолуния"] = {
103549,
},
["Cleanse Spirit Trigger"] = {
103551,
},
["Призвать адмирала Тейлора"] = {
103552,
},
["Цель очищения духа"] = {
103553,
},
["Нефритовая стрела"] = {
103554,
},
["Нефритовая кожа"] = {
103555,
},
["Удушающая дымовая бомба"] = {
103558,
103790,
1266593,
1266595,
},
["Прерывание \"Нефритовой кожи\""] = {
103560,
},
["Малая клинковая ограда"] = {
103562,
},
["The Debriefing 03: Teleport In"] = {
103563,
},
["The Debriefing 03: Summon Yu Vehicle"] = {
103564,
},
["The Debriefing 03: Summon Sully"] = {
103566,
},
["The Debriefing 03: Summon Amber"] = {
103567,
},
["The Debriefing 03: Summon Rell"] = {
103568,
},
["The Debriefing 03: Summon Master"] = {
103569,
},
["Доклад Ю"] = {
103570,
},
["Test - Fire Nova Aura"] = {
103574,
},
["The Debriefing 03: Sign Credit"] = {
103575,
},
["Torso Kill Credit"] = {
103576,
},
["Burning Puddle"] = {
103577,
},
["Purifying Light Grow"] = {
103579,
},
["The Debriefing 03: Despawn Summons"] = {
103580,
},
["Arm Kill Credit"] = {
103581,
},
["Purifying Light Summon 1"] = {
103584,
},
["Purifying Light Summon 2"] = {
103585,
},
["Purifying Light Summon 3"] = {
103586,
},
["Морской пони"] = {
103588,
},
["Frozen Servitor Spawn Missle 2"] = {
103589,
},
["Frozen Servitor Spawn Missle 3"] = {
103590,
},
["Призвать Здоровяка Кажаши"] = {
103592,
105882,
105899,
113087,
},
["Shoulder Kill Credit"] = {
103593,
},
["Появление ледяного служителя - визуальный эффект"] = {
103595,
},
["Head Kill Credit"] = {
103596,
},
["Purifying Light Targeting"] = {
103600,
},
["Закрыто!"] = {
103602,
},
["Подчинить Тейлора"] = {
103605,
},
["The Debriefing 04: Teleport In"] = {
103608,
},
["The Debriefing 04: Summon Amber Vehicle"] = {
103609,
},
["Summon Scroll Completion Controller"] = {
103610,
},
["The Debriefing 04: Summon Master"] = {
103611,
},
["The Debriefing 04: Despawn Summons"] = {
103615,
},
["Доклад Эмбер"] = {
103616,
103823,
103824,
},
["Blood Spurts Periodic"] = {
103617,
},
["Blood Spurt Eyes Visual"] = {
103618,
},
["The Debriefing 04: Summon Sniper Rifle"] = {
103619,
},
["The Debriefing 04: Sniper Rifle Teleport"] = {
103620,
},
["The Debriefing 04: Summon Sully"] = {
103623,
},
["Глубокая порча"] = {
103628,
105171,
105173,
107975,
107976,
107977,
108220,
109389,
109390,
116319,
117739,
217942,
1256276,
1256278,
},
["The Debriefing 04: Summon Hozen Guard, Idle"] = {
103629,
},
["Призвать обученного ездового носорога"] = {
103633,
},
["Проникающие испарения"] = {
103635,
103968,
105904,
108233,
108235,
},
["Призыв резонирующего кристалла"] = {
103639,
},
["Пятно слизи"] = {
103644,
151052,
151079,
152423,
152693,
152694,
250684,
417497,
},
["Оседлать"] = {
103646,
},
["Очищающая вспышка"] = {
103648,
103651,
295337,
295338,
295352,
295354,
295357,
295358,
295364,
295366,
299345,
299347,
303765,
323072,
323195,
334053,
389443,
454605,
469318,
469572,
1225025,
1247922,
},
["Сонный дым"] = {
103652,
},
["Очищенный"] = {
103653,
143523,
144452,
146022,
229279,
310362,
},
["Summon Lotus Completion Controller"] = {
103659,
},
["Удар чародейского огня"] = {
103669,
109888,
143431,
145563,
},
["[DND] Release Spirit"] = {
103672,
},
["Knockback Self 50 Vertical"] = {
103673,
},
["Волна благочестия"] = {
103676,
103677,
103678,
103680,
103681,
103684,
},
["Волна благочестия: рост"] = {
103683,
},
["The Debriefing 01: Force Summon Foe"] = {
103685,
},
["Vision Spirit"] = {
103691,
},
["[DND] Wailing Ancestor Transform"] = {
103694,
},
["Мастерский удар"] = {
103695,
},
["Двойной удар"] = {
103696,
118561,
130040,
193607,
219051,
257464,
257465,
260431,
270697,
271310,
271455,
277291,
277907,
317904,
317905,
329744,
329745,
389247,
413473,
413474,
446646,
446664,
470296,
470316,
},
["Призыв нефритовой ведьмы"] = {
103701,
},
["The Debriefing 01: Summon Leader"] = {
103702,
},
["The Debriefing 01: Force Summon Leader"] = {
103703,
},
["Кровь Го'рата"] = {
103704,
103932,
109352,
109361,
109365,
},
["[DND] Soul Visual TEMP"] = {
103708,
},
["Shadowbat Cosmetic"] = {
103714,
103756,
},
["An Windfur (Boss Fight summon)"] = {
103715,
},
["Asira Drake Force Asira to Dismount"] = {
103719,
},
["Спешивание Азиры"] = {
103720,
},
["Pandaren Cub Tree Climb"] = {
103721,
},
["The Debriefing 02: Rell Credit"] = {
103722,
},
["Cosmetic - Hydra Sleep"] = {
103723,
},
["Фейерверк Новолуния"] = {
103740,
},
["Пнуть пустующего разрушителя"] = {
103745,
},
["Cosmetic - Freeze at Stand 0.0 sec Anim Kit (Death Cancels)"] = {
103749,
},
["The Debriefing 03: Little Statue Aura"] = {
103752,
},
["The Debriefing 03: Big Statue Aura"] = {
103753,
},
["Явление Сумрака"] = {
103754,
103755,
},
["Обволакивающий сумрак"] = {
103762,
},
["Отмена смещения"] = {
103764,
},
["Оскверняющие сумерки"] = {
103767,
103769,
},
["Оскверняющие сумерки: наведение на цель"] = {
103768,
},
["Corrupting Twilight Summon 1"] = {
103770,
},
["Corrupting Twilight Summon 2"] = {
103771,
},
["Corrupting Twilight Summon 3"] = {
103772,
},
["Оскверняющие сумерки - рост"] = {
103773,
},
["Сумрак"] = {
103774,
103775,
243499,
},
["Волна сумрака"] = {
103778,
103780,
103781,
103782,
103783,
103784,
},
["Generic Quest Invisibility Detection 29"] = {
103786,
},
["Control GUID Script Cast Dest (Use Override Points)"] = {
103789,
},
["Проверка аггро - плащ теней; базовая"] = {
103793,
},
["The Debriefing 04: Hozen Guard Check"] = {
103794,
},
["The Debriefing 04: Spacer Aura 01"] = {
103811,
},
["The Debriefing 04: Spacer Aura 02"] = {
103812,
},
["Вздымающееся пламя"] = {
103813,
103817,
114410,
114435,
},
["The Debriefing 04: Spacer Aura 03"] = {
103814,
},
["The Debriefing 04: Spacer Aura 04"] = {
103815,
},
["The Debriefing 04: Spacer Aura 05"] = {
103816,
},
["Тотем вздымающегося пламени"] = {
103819,
108374,
},
["The Debriefing 04: Force Switch to Seat 1"] = {
103820,
},
["Земляной вихрь"] = {
103821,
104512,
109615,
163743,
},
["The Debriefing 04: Force Switch to Seat 2"] = {
103825,
},
["Удвоенное время"] = {
103827,
},
["Вестник войны"] = {
103828,
213427,
237744,
340718,
356353,
356356,
},
["The Debriefing 04: Summon Hozen Guard, Charge Stage 5"] = {
103839,
},
["Стреляющий Салли"] = {
103841,
},
["The Debriefing 04: Sully's Unit Frame"] = {
103843,
},
["The Jade Witch update"] = {
103845,
},
["Великая загадочная субстанция"] = {
103847,
},
["Простая загадочная субстанция"] = {
103848,
},
["The Debriefing 04: Summon 30 Second Timer"] = {
103849,
},
["Создание астрального осколка"] = {
103850,
},
["The Debriefing 04: Force Hozen Guard Check"] = {
103852,
},
["The Debriefing 04: Summon Hozen Guard, Wander"] = {
103854,
},
["Нефритовый бросок"] = {
103855,
},
["The Debriefing 04: Summon Hozen Guard, Patrol"] = {
103856,
},
["The Debriefing 04: Hozen Guard Check Backup"] = {
103858,
},
["Нефритовая вспышка"] = {
103859,
1262334,
},
["The Debriefing 04: Spacer Aura 06"] = {
103865,
},
["The Debriefing 04: Summon Barrel"] = {
103867,
},
["Перенос в Черное святилище драконов"] = {
103868,
},
["The Debriefing 04: Summon 35 Second Timer"] = {
103871,
},
["Призвать Зин'Джуна"] = {
103883,
},
["Усилить посох Пэй-Чжи"] = {
103884,
},
["Посох Пэй-Чжи"] = {
103885,
},
["Упокоение с миром"] = {
103897,
},
["The Debriefing 04: Copy Damage Aura"] = {
103898,
},
["The Debriefing 04: Body Aura"] = {
103899,
},
["Ping Zin'Jun 01"] = {
103900,
},
["Ping Zin'Jun 02"] = {
103901,
},
["Ping Zin'Jun 03"] = {
103902,
},
["Ping Zin'Jun 04"] = {
103903,
},
["Поток холода"] = {
103904,
103962,
104050,
104055,
104058,
204160,
204165,
204167,
204199,
305392,
426666,
427272,
},
["The Debriefing 04: Summon Hellscream's Vanguard"] = {
103906,
},
["The Debriefing 04: Summon Hozen Guard, Charge Stage 6"] = {
103907,
},
["Призыв нефритовой кошки"] = {
103910,
},
["Ping Zin'Jun 05"] = {
103912,
},
["Вселение страха"] = {
103913,
245231,
},
["Сразись со мной!"] = {
103920,
400385,
426561,
},
["Убийство ледяной гробницы"] = {
103921,
},
["Длительность боя"] = {
103925,
},
["Длительность празднования"] = {
103929,
},
["Даешь пьяное веселье!"] = {
103930,
},
["Празднуйте!"] = {
103931,
},
["Воды вечности"] = {
103952,
103954,
},
["Целительные воды"] = {
103956,
164887,
178661,
260874,
303437,
303545,
303546,
378056,
389312,
},
["Клинок Скверны"] = {
103966,
183016,
183019,
183210,
183226,
183370,
183641,
183643,
187015,
203557,
204497,
213241,
213243,
232893,
233710,
236167,
240945,
241197,
290286,
290287,
290288,
472802,
1225127,
1225130,
},
["Дар крови"] = {
103969,
},
["Сожжение Скверны"] = {
103972,
241262,
},
["Interrupt Ritual Completion"] = {
103975,
},
["Горячая головушка"] = {
103977,
103997,
},
["[DND] Spirit Catcher Visual"] = {
103979,
},
["Стойка разъяренного тигра"] = {
103985,
},
["Ox Cart Guardian Aura"] = {
103986,
},
["Пламя Бездны"] = {
103992,
245208,
295318,
431240,
431241,
431249,
431259,
434210,
434211,
1257572,
1257573,
1257578,
1257583,
1257646,
},
["The Debriefing 02: Summon Tiger"] = {
103994,
},
["The Debriefing 02: Force Summon Tiger"] = {
103995,
},
["Summon Ox"] = {
103999,
},
["Summon Ox Cart"] = {
104000,
},
["Ox Follow Trigger"] = {
104003,
},
["Ox Despawn Trigger"] = {
104004,
},
["Break Gong Credit"] = {
104012,
},
["Emote Stun"] = {
104015,
},
["Хорошая цель"] = {
104016,
198294,
},
["The Debriefing 02: Summon Raccoon"] = {
104021,
},
["Water Splash Credit"] = {
104023,
},
["Interrupt the Ritual - Summon Pei-Zhi"] = {
104030,
},
["Interrupt the Ritual - Summon Shan Jitong"] = {
104032,
},
["Portal Beam: Green, Connector"] = {
104034,
},
["Portal Beam: Green, Self"] = {
104038,
},
["Лунный фонарик"] = {
104047,
},
["Фестивальный фонарик"] = {
104049,
},
["The Debriefing 02: Summon Ambushing Hozen"] = {
104053,
},
["The Debriefing 02: Force Summon Hozen"] = {
104054,
},
["Стандартный манекен"] = {
104080,
},
["See Quest Invis 6 (Targeted)"] = {
104087,
},
["Свободный посох Пэй-Чжи"] = {
104105,
},
["The Debriefing 03: Summon Socks"] = {
104114,
},
["Выпустить духа огня"] = {
104115,
},
["Forcecast - Unleashed Staff of Pei-Zhi"] = {
104116,
},
["The Debriefing 03: Summon Widow"] = {
104119,
},
["Мудрое изречение обезьян"] = {
104126,
},
["Мудрость обезьян"] = {
104127,
},
["See Quest Invis 2 (Targeted)"] = {
104132,
},
["[DND] Shan Jitong's Ritual Magic"] = {
104149,
},
["The Mission: Forcecast Summon Cannon Bunny"] = {
104157,
},
["[DND] Ritual Magic Beam"] = {
104158,
},
["[DND] Ritual of Spiritbinding Bolt PZ"] = {
104173,
},
["[DND] Ritual of Spiritbinding Bolt Golem"] = {
104175,
},
["[DND] Trigger Ritual Bolt"] = {
104183,
},
["Пьяный укус"] = {
104195,
},
["REMOVE Quest Invis 3 (Targeted)"] = {
104196,
},
["Демонический порыв"] = {
104205,
188857,
},
["Unit Frame Test"] = {
104212,
},
["Лунный выстрел"] = {
104214,
104313,
104688,
423924,
},
["Образец токсина"] = {
104215,
},
["Отрава Кирин для хозенов"] = {
104236,
},
["Консоме из золотистого карпа"] = {
104237,
},
["Бросить яд Кирин"] = {
104238,
},
["[DND] Shan Escape"] = {
104241,
},
["Sobering Herb Effect"] = {
104244,
},
["Рыбный пирог"] = {
104297,
},
["Жаренный на углях стейк из тигриного мяса"] = {
104298,
},
["Рыба по-дольски"] = {
104299,
},
["Ребрышки с черным перцем и раками"] = {
104300,
},
["Пассерованная морковь"] = {
104301,
},
["Стир-фрай долины"] = {
104302,
},
["Рисовая лапша морских туманов"] = {
104303,
},
["Суп из клубящегося тумана"] = {
104304,
},
["Тушеное черепашье мясо"] = {
104305,
},
["Рыбная похлебка могу"] = {
104306,
},
["Клецки с раками-богомолами"] = {
104307,
},
["Лосось духов огня"] = {
104308,
},
["Крабовый сюрприз на пару"] = {
104309,
},
["Жареная дичь"] = {
104310,
},
["Блюдо из двух рыб"] = {
104311,
},
["Весенние рулетики монастыря Тянь"] = {
104312,
},
["Призыв зловещих охотников"] = {
104316,
193331,
193332,
196273,
196274,
196281,
334727,
364750,
364751,
418540,
418543,
464874,
464880,
464881,
474397,
474398,
474399,
},
["Дикий бес"] = {
104317,
215817,
215818,
215819,
279910,
296553,
464894,
1250204,
},
["Катапультируй всех"] = {
104321,
104325,
104327,
104328,
104329,
104331,
},
["Душевное истощение"] = {
104322,
104323,
207175,
207412,
},
["Испуганные ветра"] = {
104332,
},
["Frightened Winds Aura"] = {
104333,
},
["+9 ко всем характеристикам"] = {
104335,
},
["Доклад Рико"] = {
104342,
104344,
},
["Доклад Кирин"] = {
104343,
},
["Доклад Шокии"] = {
104345,
104474,
104475,
},
["Темный взор"] = {
104347,
109391,
206983,
213146,
308669,
308670,
308673,
1216093,
},
["Scouting Report 01: Summon Gorrok Vehicle"] = {
104348,
},
["Scouting Report 01: Summon Riko"] = {
104350,
},
["Scouting Report 01: Summon Shokia"] = {
104351,
},
["Scouting Report 01: Summon Kiryn"] = {
104353,
},
["Scouting Report 01: Teleport In"] = {
104354,
},
["Scouting Report 01: Summon Master"] = {
104355,
},
["Scouting Report 01: Despawn Summons"] = {
104357,
},
["Cosmetic - Loot Sparkles LARGE (Mod Aura Vision 1)"] = {
104361,
},
["Acid Rain Initialize"] = {
104362,
},
["Призыв механизма"] = {
104364,
207456,
207506,
207574,
207575,
209635,
290709,
365779,
},
["Scouting Report 02: Summon Kiryn Vehicle"] = {
104365,
},
["Призвать белушку"] = {
104366,
},
["Scouting Report 02: Summon Riko"] = {
104367,
},
["Scouting Report 02: Summon Shokia"] = {
104368,
},
["Scouting Report 02: Teleport In"] = {
104369,
},
["Scouting Report 02: Summon Master"] = {
104370,
},
["Scouting Report 02: Despawn Summons"] = {
104371,
},
["Черная кровь Го'рата"] = {
104377,
104378,
},
["Аура обжигающего жара"] = {
104379,
104387,
357289,
357290,
357291,
},
["Кулинария (дзен-мастер)"] = {
104382,
125322,
125354,
125356,
},
["Уклонение VI"] = {
104385,
},
["Интеллект VII"] = {
104389,
},
["Сила VII"] = {
104390,
},
["Сверхпрочная броня"] = {
104392,
},
["Универсальность VIII"] = {
104393,
},
["Пика Тьмы"] = {
104394,
},
["Все характеристики X"] = {
104395,
},
["Scouting Report 03: Summon Riko Vehicle"] = {
104399,
},
["Стена Тени"] = {
104400,
},
["Защита IV"] = {
104401,
},
["Критический удар III"] = {
104404,
},
["Точность II"] = {
104408,
},
["Стремительность движений"] = {
104409,
},
["Scouting Report 03: Summon Shokia"] = {
104410,
},
["Acid Rain Ejection Spell"] = {
104411,
},
["Scouting Report 03: Summon Kiryn"] = {
104412,
},
["Scouting Report 03: Teleport In"] = {
104413,
},
["Поступь пандарена"] = {
104414,
},
["Scouting Report 03: Summon Master"] = {
104415,
},
["Ускорение III"] = {
104416,
},
["Невероятное ускорение"] = {
104417,
},
["Scouting Report 03: Despawn Summons"] = {
104418,
},
["Искусность III"] = {
104420,
},
["Отрезвляющий всплеск"] = {
104422,
},
["Песнь ветра"] = {
104423,
104425,
104509,
104510,
125373,
126014,
},
["Нефритовый дух"] = {
104427,
104993,
},
["Elemental Force (DND)"] = {
104428,
},
["Сила стихий"] = {
104430,
116616,
154457,
154458,
198735,
398852,
},
["Acid Rain INVOLUNTARY Ejection Spell"] = {
104431,
},
["Танцующая сталь"] = {
104434,
118334,
118335,
120032,
272026,
408975,
408976,
},
["Колосс"] = {
104440,
116631,
},
["Flowing Water (DND)"] = {
104441,
},
["Песнь реки"] = {
104442,
116660,
},
["Scouting Report 03: Summon Jinyu"] = {
104443,
},
["Scouting Report 03: Summon Scout"] = {
104444,
},
["Scouting Report 03: Force Summon Jinyu"] = {
104446,
},
["Scouting Report 03: Force Summon Scout"] = {
104447,
},
["Призыв Цзи Огненной Лапы"] = {
104450,
105306,
117973,
},
["Scouting Report 04: Summon Shokia Vehicle"] = {
104462,
},
["Швырнуть метательную звезду"] = {
104463,
},
["Throwing Star Impact"] = {
104464,
},
["Вход в Скверну"] = {
104468,
},
["Scouting Report 04: Despawn Summons"] = {
104469,
},
["Взорвавшаяся рыба"] = {
104470,
},
["Scouting Report 04: Sniper Rifle Teleport"] = {
104471,
},
["Scouting Report 04: Summon Kiryn"] = {
104472,
},
["Остановить историю"] = {
104473,
},
["Scouting Report 04: Force Switch to Seat 1"] = {
104476,
},
["Scouting Report 04: Force Switch to Seat 2"] = {
104477,
},
["Зарядка дешифрующего кольца тайнописца"] = {
104480,
},
["Scouting Report 04: Teleport In"] = {
104481,
},
["Scouting Report 04: Summon Jinyu Guard, Idle"] = {
104484,
},
["Scouting Report 04: Summon Jinyu Guard, Patrol"] = {
104485,
},
["Scouting Report 04: Summon Jinyu Guard, Wander"] = {
104486,
},
["Trigger Ji Air Plateau Departure"] = {
104489,
},
["Forcecast Trigger Ji Air Plateau Departure"] = {
104490,
},
["Jeremy's Dummy Aura"] = {
104494,
},
["Дурманящие воды"] = {
104495,
},
["Scouting Report 04: Summon Riko"] = {
104505,
},
["Освежающая вода"] = {
104513,
367177,
},
["Пони ярмарки Новолуния"] = {
104515,
},
["Текучий Свет"] = {
104516,
104528,
},
["Казмоданский баран"] = {
104517,
},
["Reverse Cast Rope Beam"] = {
104526,
},
["Цветок яда"] = {
104527,
},
["Death Blossom 01"] = {
104529,
},
["Death Blossom 02"] = {
104530,
},
["Death Blossom 03"] = {
104531,
},
["Death Blossom 04"] = {
104532,
},
["Death Blossom 05"] = {
104533,
},
["Death Blossom 06"] = {
104535,
},
["Death Blossom 07"] = {
104536,
},
["Death Blossom 08"] = {
104538,
},
["Цветок смерти"] = {
104539,
114241,
114242,
119887,
119888,
119890,
119944,
119945,
215761,
215763,
215836,
218415,
219196,
},
["Град лавы"] = {
104540,
104545,
173480,
173482,
173484,
173489,
176356,
176357,
176358,
176369,
469713,
469716,
},
["Death Blossom Impact"] = {
104541,
},
["Передача нетрезвой панды"] = {
104542,
},
["Начать"] = {
104555,
143694,
196755,
208144,
217137,
218127,
342976,
472364,
1215063,
1215064,
},
["Пинг - птица"] = {
104560,
},
["Windsong (DND)"] = {
104561,
104562,
},
["Вручение игроку обгоревшего зашифрованного сообщения"] = {
104569,
},
["Cosmetic - Skipping Aura"] = {
104570,
},
["Призыв Аисы"] = {
104571,
106636,
114728,
115332,
115334,
115493,
117497,
118499,
120344,
126059,
},
["Play Movie - Deathwing 3"] = {
104574,
},
["Boss Emote - Jes-Tereth 01"] = {
104575,
},
["Boss Emote - Jes-Tereth 02"] = {
104576,
},
["Boss Emote - Varian 01"] = {
104577,
},
["Boss Emote - Varian 02"] = {
104578,
},
["Boss Emote - Varian 03"] = {
104579,
},
["Boss Emote - Varian 04"] = {
104580,
},
["Boss Emote - Varian 05"] = {
104582,
},
["Boss Emote - Jes-Tereth 03"] = {
104583,
},
["Boss Emote - Taylor 01"] = {
104584,
},
["Boss Emote - Taylor 02"] = {
104585,
},
["Boss Emote - Taylor 03"] = {
104587,
},
["Boss Emote - Taylor 04"] = {
104588,
},
["Boss Emote - Taylor 05"] = {
104592,
},
["Forcecast Summon Aysa, Wind Chamber"] = {
104593,
},
["Зов заклинателя духов"] = {
104596,
},
["Sentinel Eloria Credit"] = {
104609,
},
["Lumian Starwhisper Credit"] = {
104610,
},
["Nayeth Frostmoon Credit"] = {
104611,
},
["Trigger Aysa Wind Chamber Middle"] = {
104612,
},
["Finelar Mistwalker Credit"] = {
104613,
},
["Forcecast Trigger Aysa Wind Chamber Middle"] = {
104614,
},
["Trigger Aysa Wind Chamber Rear"] = {
104615,
},
["Forcecast Trigger Aysa Wind Chamber Rear"] = {
104616,
},
["Счастливая зверушка"] = {
104619,
},
["Управление качением"] = {
104621,
105036,
105740,
105773,
105777,
},
["Создать прошение торговца"] = {
104629,
},
["Взять прошение торговца"] = {
104644,
},
["Widow Greenpaw Death Sequence"] = {
104656,
},
["[DND] Absorb Wayward Ancestor Trigger"] = {
104659,
},
["Призвать Ночного Ветра"] = {
104670,
},
["Dreadlord Debilitator Cosmetic"] = {
104672,
},
["Scouting Report 02: Summon Harmless Raccoon"] = {
104676,
},
["Scouting Report 02: Force Summon Alliance Soldier"] = {
104679,
},
["Scouting Report 02: Force Summon Raccoon"] = {
104680,
},
["Jade Reversal"] = {
104681,
},
["Еще одну кружку"] = {
104685,
},
["[DND] Wayward Ancestor Transform/Visual"] = {
104689,
},
["Scouting Report 03: Kiryn Transform"] = {
104696,
},
["Дробление кристалла Водоворота"] = {
104698,
},
["Shin Kill Credit"] = {
104701,
},
["[DND] Back to Nature"] = {
104702,
},
["Сеть цзинь-юй"] = {
104716,
107355,
},
["Scouting Report 03: Summon Soldier"] = {
104719,
},
["Солдатский шлем"] = {
104720,
},
["Scouting Report 04: Summon Soldier"] = {
104721,
},
["Scouting Report 04: Summon Master"] = {
104722,
},
["An Windfur Companion (Initial Summon)"] = {
104723,
},
["Hawk Wing Fire Effect"] = {
104724,
107476,
107477,
117638,
},
["Инструменты убийцы"] = {
104726,
106283,
136033,
},
["Scouting Report 04: Summon Barrel"] = {
104728,
},
["Призвать мирный дух зверя"] = {
104732,
},
["Aysa Wind Chamber Guardian Aura"] = {
104734,
},
["Травяной настой"] = {
104735,
},
["Призвать разъяренного духа зверя"] = {
104736,
},
["Бросок сосуда духов"] = {
104737,
},
["Spirit Bottle Summon"] = {
104740,
},
["Scouting Report 04: Summon Jinyu Guard, Charge Stage 3"] = {
104741,
},
["Scouting Report 04: Summon Jinyu Guard, Charge Stage 4"] = {
104744,
},
["Демоническое зрение"] = {
104746,
186631,
213486,
},
["Погружение буровой машины"] = {
104747,
},
["Forcecast to Master for Aysa See Invis"] = {
104748,
},
["Captain Rufus Hardwick Credit"] = {
104755,
},
["Осколок души"] = {
104756,
104759,
123171,
136579,
152979,
224369,
224370,
224372,
247054,
281592,
334432,
357275,
},
["Телепорт в Изумрудное святилище драконов"] = {
104761,
247889,
},
["Phase Shift: Dragon Fight + Normal"] = {
104762,
},
["Телепорт в Бронзовое святилище драконов"] = {
104764,
},
["The Debriefing 04: Arrow"] = {
104766,
},
["Визуальный эффект: появление Аркуриона"] = {
104767,
},
["Scouting Report 04: Knock Out Soldier"] = {
104769,
},
["Призвать спутника Цзяня"] = {
104770,
},
["Collar State"] = {
104771,
},
["Твердая решимость"] = {
104773,
173189,
},
["Существо: собственная невидимость"] = {
104775,
},
["Summon Shadow Bunny"] = {
104782,
104866,
104867,
},
["Волшебный меч Варо'тена"] = {
104815,
104816,
104817,
104818,
104819,
},
["Всаженный клинок"] = {
104820,
104823,
109542,
},
["Магическая дуга"] = {
104822,
105523,
105524,
},
["Отрезвляющий огонь"] = {
104838,
},
["Крупный заряд фейерверка"] = {
104855,
},
["[DND] Polymorph Impact Only Visual"] = {
104857,
},
["Boss Emote - Alison Devay 01"] = {
104881,
},
["Ярость Шанго"] = {
104888,
},
["Черная кровь Шу'мы"] = {
104894,
110746,
},
["Зловещий отвар"] = {
104895,
},
["Осененная тенью кровь Шу'мы"] = {
104896,
110748,
},
["Алая кровь Шу'мы"] = {
104897,
110750,
},
["Едкая кровь Шу'мы"] = {
104898,
110743,
},
["Captain Ardan Blastbarrel Credit"] = {
104899,
},
["Кобальтовая кровь Шу'мы"] = {
104900,
105027,
110747,
},
["Светящаяся кровь Шу'мы"] = {
104901,
108221,
110753,
},
["Взрывающийся бочонок"] = {
104909,
},
["Сбор членов команды Взрывоствола"] = {
104910,
},
["Пандаренское угощение"] = {
104924,
104958,
105190,
},
["Оскверняющее прикосновение"] = {
104939,
108101,
203150,
203180,
245746,
245748,
254602,
254604,
},
["First Mate Williams Credit"] = {
104941,
},
["Meditate - Stun and Invis"] = {
104947,
104974,
114269,
},
["Набор парашютиста Души Дракона"] = {
104953,
105008,
},
["Жертва Скверны"] = {
104961,
},
["Аркан для рыжей панды"] = {
104962,
},
["Рыжая панда поймана"] = {
104971,
},
["Использовать на ходу"] = {
104975,
114246,
123475,
},
["Drunk Red Panda Credit"] = {
104976,
},
["Создать свечу"] = {
104979,
114248,
},
["Сесть"] = {
104980,
265579,
268930,
268934,
432644,
457550,
457551,
1282505,
},
["Призвать Ка Пао"] = {
104985,
105094,
105667,
105838,
114561,
},
["Summon Mogu Attacker"] = {
104986,
},
["Summon Mogu Attacker Force Cast"] = {
104987,
},
["Водой в лицо"] = {
104988,
105142,
105604,
105719,
},
["Дар Саргераса"] = {
104998,
105009,
180106,
233458,
233459,
233460,
233461,
233462,
233463,
233464,
233465,
233466,
233467,
233468,
233469,
},
["Вызов слизи"] = {
104999,
105537,
313024,
336359,
383069,
},
["Призыв элементаля"] = {
105000,
135279,
141872,
158365,
213783,
222149,
231053,
231670,
267496,
267535,
287517,
346132,
346134,
347796,
347797,
354554,
354555,
364507,
370332,
403268,
455814,
},
["Spawning Controller"] = {
105003,
},
["Разрушение призмы Скверны"] = {
105004,
},
["Пылающая комета"] = {
105007,
},
["Speak to Shen-zin Su Credit"] = {
105010,
},
["[DND] Cancel Shapeshift and Mounts"] = {
105011,
},
["Шкала увеличения на 50%"] = {
105014,
},
["Соединить землю и небо"] = {
105015,
},
["Summon Pei-Zhi Actor (To Bridge Earth and Sky)"] = {
105016,
},
["Summon Apprentice Ji Alerage Companion"] = {
105017,
},
["Fel Crystal Arc"] = {
105018,
},
["Force Cast - To Bridge Earth and Sky Intro"] = {
105019,
},
["See Quest Invis 2 (demon creator)"] = {
105029,
},
["Phase Transition (Fist)"] = {
105032,
},
["Пламенеющая кровь"] = {
105033,
108218,
},
["[ph] Undead"] = {
105037,
},
["Разрыв Пустоты"] = {
105041,
140138,
140258,
186953,
189891,
194232,
194235,
194668,
198724,
198726,
198727,
199457,
200304,
219057,
},
["Призма Скверны: свечение переключения"] = {
105046,
},
["Wisdom of the Ages ACCEPT"] = {
105049,
},
["Ping Ka Pao"] = {
105051,
},
["Summon Dust Bunny"] = {
105052,
105650,
194044,
},
["Призма Скверны: дуга, периодический эффект"] = {
105055,
},
["Ka Pao Smoke Cloud"] = {
105060,
},
["The Mission: Triggered Script"] = {
105062,
124897,
},
["The Mission: Summon Stealth Bomber 1"] = {
105063,
},
["Detect Quest Invis 4 Target"] = {
105064,
},
["Пылающая ненависть"] = {
105065,
105067,
105069,
320374,
444409,
444410,
444466,
},
["Tan-Chao State"] = {
105071,
},
["Длань Элуны"] = {
105072,
109546,
},
["Fel Crystal Arc Meltdown"] = {
105074,
},
["See Quest Invis 7 (Targeted)"] = {
105076,
},
["Призма Скверны: уничтожение преследователя"] = {
105079,
},
["Generic Ride Aura Seat 1"] = {
105080,
},
["Wisdom of the Ages Event Script"] = {
105087,
105660,
},
["Образец тени"] = {
105088,
},
["Stun Phase Summon"] = {
105089,
105262,
105664,
114258,
},
["Trigger Spirit of Fire at Temple"] = {
105090,
},
["Огненный эль"] = {
105091,
},
["Summon Personal Tan-Chao Bunny"] = {
105092,
},
["Кольцо пламени Скверны"] = {
105093,
189957,
192440,
},
["Player See Incense"] = {
105097,
},
["The Mission: Summon Stealth Seat"] = {
105099,
},
["The Mission: Summon Stealth Bomber 2"] = {
105100,
},
["The Mission: Summon Stealth Bomber 3"] = {
105101,
},
["The Mission: Summon Stealth Bomber 4"] = {
105102,
},
["Incense Smoke"] = {
105104,
},
["Clear Auras"] = {
105105,
105670,
270706,
271954,
283941,
},
["Meditation Script SEAT 02"] = {
105111,
105271,
114264,
},
["Дымка медитации"] = {
105112,
105272,
105716,
114266,
},
["Meditation: Power Bar"] = {
105113,
105274,
},
["Расслабление"] = {
105114,
415842,
1269152,
1269167,
1269168,
1269170,
1269171,
},
["Overseer Moxx Credit"] = {
105116,
},
["Открытие Тань-Чао"] = {
105117,
},
["Призма Скверны: преследователь уничтожен"] = {
105119,
},
["Tan-Chao Energize"] = {
105120,
},
["Детеныш саблезуба ярмарки Новолуния"] = {
105122,
},
["Meditation Bar Movement"] = {
105125,
105276,
114424,
},
["Periodic Meditation Check"] = {
105127,
105275,
105672,
114423,
},
["Meditation FAIL"] = {
105128,
105277,
114425,
},
["Преисподняя!"] = {
105141,
335528,
335532,
335538,
335544,
},
["Зеркало проницательности"] = {
105147,
},
["Изумрудный туман"] = {
105148,
209251,
},
["Ka Pao Strike"] = {
105153,
},
["Night Elf Spy Revealed"] = {
105159,
},
["Player Summon Critters"] = {
105164,
},
["To Bridge Earth and Sky: General Trigger to Tan-Chao"] = {
105165,
},
["Quest Win"] = {
105167,
105317,
105669,
},
["Tan-Chao Flash"] = {
105168,
},
["Uncovered Spy Threat"] = {
105169,
},
["Force Cast Summon Spy"] = {
105170,
},
["[DND] Spooky Vehicle Root"] = {
105172,
},
["Summon Butterfly 01"] = {
105175,
},
["Summon Butterfly 02"] = {
105176,
},
["Summon Butterfly 03"] = {
105178,
},
["Smash Wood"] = {
105179,
},
["Mirror of Truesight - Innocent"] = {
105180,
},
["Mirror of Truesight - Guilty"] = {
105181,
},
["Tan-Chao State Final"] = {
105182,
},
["Summon Squirrel 01"] = {
105183,
},
["Summon Squirrel 02"] = {
105184,
},
["Summon Rabbit 01"] = {
105186,
},
["Summon Rabbit 02"] = {
105187,
},
["Tan-Chao Flash Final"] = {
105188,
},
["Fel Crystal Connector Cosmetic"] = {
105192,
},
["Большое пандаренское угощение"] = {
105193,
105194,
},
["Соединение нарушено"] = {
105201,
},
["[DND] Spooky Ghost Aura"] = {
105202,
},
["Summon Butterfly 04"] = {
105203,
},
["Капанье"] = {
105204,
},
["Ultraxion Cosmetic"] = {
105211,
109414,
},
["Огнемет Бездны"] = {
105218,
},
["Призыв ночного эльфа - шпиона"] = {
105220,
},
["Осадок"] = {
105223,
120938,
122055,
145786,
145790,
248821,
295517,
323551,
323573,
328832,
},
["Night Elf Landing Boat Fire"] = {
105227,
},
["Зеленый воздушный шар"] = {
105228,
},
["Желтый воздушный шар"] = {
105229,
},
["Пульсирующая головная боль"] = {
105234,
},
["Impending Headache"] = {
105235,
},
["To Bridge Earth and Sky: Clear My Mogu Summons"] = {
105236,
},
["To Bridge Earth and Sky: Force Cast Clear Summons"] = {
105237,
},
["Схлопывание демонического портала"] = {
105239,
},
["Поглощение крови"] = {
105241,
105244,
279036,
},
["One Hand Clapping Initialize"] = {
105242,
},
["Призыв огненной стены"] = {
105243,
},
["Запал тотема мореплавания"] = {
105245,
},
["Взять тотем мореплавания"] = {
105246,
},
["Summon Fel Firewall Cosmetic PH"] = {
105247,
},
["Впитавшаяся кровь"] = {
105248,
},
["Summon Fel Firewall Cosmetic Pulse PH"] = {
105250,
},
["To Bridge Earth and Sky: Summon Shan Jitong Actor Outro"] = {
105251,
},
["To Bridge Earth and Sky: Summon Pei-Zhi Actor Outro"] = {
105252,
},
["The Mission: Horde Cannon"] = {
105253,
105257,
105258,
},
["Водяная капсула"] = {
105259,
110317,
113836,
},
["Shadow Hunter Urko'jin Credit"] = {
105264,
},
["Ледяная волна"] = {
105265,
105314,
111854,
120036,
120037,
},
["[DND] Shan Jitong Transform"] = {
105283,
},
["Нацеливание"] = {
105285,
471348,
474257,
},
["Расколотый лед"] = {
105289,
396667,
408763,
},
["Призвать вождя хозенов"] = {
105290,
},
["Удар вождя"] = {
105291,
},
["Captain Cartheron Credit"] = {
105292,
},
["Запуск репы"] = {
105296,
105511,
105513,
},
["Запуск арбуза"] = {
105301,
105519,
},
["Под охраной Цзи Юаня"] = {
105305,
},
["Кристаллическая привязь"] = {
105311,
105482,
},
["Кристаллическая перегрузка"] = {
105312,
1233917,
},
["The Mission: Summon Crash Seat"] = {
105319,
},
["[DND] Cancel Action Bars on Quest Complete"] = {
105326,
},
["Summon Questgiver Bunny"] = {
105330,
},
["Выкопать"] = {
105332,
176047,
285655,
286242,
286244,
286245,
},
["Призыв мастера Шана Си"] = {
105333,
106623,
126040,
},
["Поддержка заклинания охоты"] = {
105353,
},
["Аркан фермера"] = {
105355,
105402,
},
["Счетчик оленей"] = {
105356,
},
["Emote State Stun (VH Priority, Force Ground Tier)"] = {
105358,
},
["Пробой брони"] = {
105363,
105385,
198944,
},
["To Bridge Earth and Sky: Summon Shan Jitong Gate Bunny Outro"] = {
105364,
},
["Gate State"] = {
105365,
},
["Бронепластина: отвалиться налево"] = {
105366,
},
["Залп из орхидей"] = {
105368,
},
["Тычок орхидеей"] = {
105370,
},
["Петля"] = {
105374,
},
["Hunting Lock on Stalker"] = {
105375,
},
["Darkened Horror State"] = {
105378,
},
["Hunting Cosmetic Pulse"] = {
105379,
},
["Собрать лосося"] = {
105382,
},
["Очищение орхидеей"] = {
105383,
},
["Бронепластина: отвалиться направо"] = {
105384,
},
["Драконий рассекающий удар"] = {
105387,
},
["Cosmetic - Polution Aura"] = {
105389,
},
["Darkened Terror State"] = {
105390,
},
["Summon Crash Seat"] = {
105393,
},
["Quest - Teleport: Caverns of Time (LFD Compatible)"] = {
105394,
},
["Looping Ground Suck Animkit"] = {
105395,
},
["Драконий наскок"] = {
105398,
},
["Hunting Lock on Fixate"] = {
105399,
},
["Драконье поглощение"] = {
105400,
},
["Наэлектризованное масло"] = {
105406,
},
["Водяной щит"] = {
105409,
235976,
271486,
276163,
277827,
277976,
},
["Recently Shocked (DND)"] = {
105412,
},
["Кроколиска рвет"] = {
105414,
},
["The Mission: Summon Rell Nightwind"] = {
105415,
},
["Expelled Hozu Transform"] = {
105417,
},
["Feign Death (Drowned)"] = {
105419,
},
["Комбинация цветов"] = {
105420,
105435,
105436,
105437,
105439,
105440,
105441,
},
["Маннорот: финал, анимация"] = {
105422,
},
["Правосудие мудрых"] = {
105424,
105427,
},
["Strip Aura: Staff of Pei-Zhi (Target)"] = {
105428,
},
["Драконья глубокая рана"] = {
105429,
},
["Демон - оглушение"] = {
105430,
},
["Детеныши!"] = {
105434,
},
["Разместить ловушку"] = {
105447,
189038,
302587,
319980,
},
["Заполнить нору сурка"] = {
105450,
},
["Hyjal Wisp: Boss Emote 1"] = {
105452,
},
["Hyjal Wisp: Boss Emote 2"] = {
105453,
},
["Hyjal Wisp: Boss Emote 3"] = {
105454,
},
["Hyjal Wisp: Boss Emote 4"] = {
105455,
},
["Злой сурок"] = {
105457,
},
["Marmotic Aura"] = {
105459,
},
["Hunting Summon Circle Cosmetic"] = {
105460,
},
["Hunting Summon Circle Spawn"] = {
105462,
},
["Hunting Summon Circle Trigger"] = {
105463,
},
["Lightning Storm Cosmetic"] = {
105466,
},
["Аггро: огненный шар Скверны"] = {
105469,
105491,
},
["Доставить чрезвычайно пряный тофу Пана"] = {
105471,
105503,
105504,
},
["Aura Tall - Blue"] = {
105473,
126271,
135610,
},
["Aura Tall - Red"] = {
105474,
126276,
135608,
},
["Aura Tall - Green"] = {
105475,
126267,
135611,
},
["Aura Tall - Yellow"] = {
105476,
132482,
135603,
135997,
},
["Aura Tall - Purple"] = {
105477,
126272,
135609,
151531,
},
["Aura Tall - Black"] = {
105478,
},
["Жгучая плазма"] = {
105479,
109379,
},
["Пламенная хватка"] = {
105490,
},
["Отмена аггро огненного шара Скверны"] = {
105492,
},
["Легкая добыча"] = {
105493,
143275,
161733,
},
["Игрок замечен"] = {
105496,
},
["Удар Воздушного Меха"] = {
105497,
},
["Призвать ветрошкурый циклон"] = {
105498,
},
["Отрезвляющее тепло"] = {
105499,
},
["Состояние покоя"] = {
105501,
1241136,
1270180,
},
["Призвать Мисс Фанни"] = {
105508,
115583,
},
["Attack Me Peroth'arn"] = {
105509,
},
["Цепкие усики"] = {
105510,
105563,
},
["Пойманная рыжая панда"] = {
105512,
},
["Открыть ящик"] = {
105518,
155986,
200286,
},
["Спасти раненого матроса"] = {
105520,
129340,
},
["Бесконечное неистовство"] = {
105521,
},
["Запуск нового друга"] = {
105522,
},
["Стремительность Скверны"] = {
105526,
339130,
},
["Кобальтовая кровь древних богов"] = {
105527,
},
["Cosmetic - Polution Aura 2"] = {
105529,
},
["Cosmetic Roar"] = {
105533,
},
["Взрыв огненного шара Скверны"] = {
105538,
},
["Рассеивание маны"] = {
105539,
108228,
110742,
},
["Поглощение энергии Скверны"] = {
105543,
},
["Разложение Скверны"] = {
105544,
},
["Испорченность Скверной"] = {
105545,
},
["Создание жгучего щупальца"] = {
105549,
},
["Blistering Tentacle Ride Vehicle"] = {
105550,
},
["Создание жгучих щупалец"] = {
105551,
},
["Item - Death Knight T13 Blood 2P Bonus"] = {
105552,
},
["Добыть семена лотоса"] = {
105553,
},
["Героическая воля"] = {
105554,
106108,
106175,
},
["Back to the Pen: Create Jian"] = {
105557,
},
["Back to the Pen: Create Ling"] = {
105558,
},
["Back to the Pen: Create Smelly"] = {
105559,
},
["Алхимический дзен-камень"] = {
105574,
136197,
},
["Достижение, связанное с Манноротом: заклинание"] = {
105576,
115427,
116271,
},
["Соблазнительный напиток"] = {
105583,
127894,
},
["Призвать легкую дымку"] = {
105584,
},
["Item - Death Knight T13 Blood 4P Bonus"] = {
105587,
},
["Вампирский род"] = {
105588,
},
["Mouthwatering Brew - Stun and Invis"] = {
105589,
},
["Lightning Cosmetic"] = {
105592,
109405,
109406,
},
["Пьян"] = {
105594,
},
["Begin Dream Sequence"] = {
105597,
},
["Призвать хранителя истории Чо"] = {
105598,
120476,
124222,
124377,
},
["Элементиевый метеор"] = {
105599,
106242,
},
["Spawning Pool"] = {
105600,
105601,
105603,
},
["Item - Death Knight T13 DPS 2P Bonus"] = {
105609,
},
["Уборка Света – конец"] = {
105616,
},
["Алхимический настой"] = {
105617,
114786,
},
["Фетиш-шаман"] = {
105633,
105665,
105666,
},
["Reverse Death (Black Vertex)"] = {
105634,
},
["Возвращение в тень"] = {
105635,
1244601,
1250857,
},
["Оскверненные прислужники"] = {
105636,
105637,
},
["Item - Death Knight T13 DPS 4P Bonus"] = {
105646,
},
["Власть над рунами"] = {
105647,
229684,
376251,
},
["Элементиевая стрела"] = {
105651,
},
["Призыв элементиевого метеора"] = {
105658,
},
["Душевный разрыв"] = {
105671,
108922,
},
["Frightened Winds Offtime Aura"] = {
105678,
},
["Эликсир богомола"] = {
105681,
114755,
},
["Эликсир безумного хозена"] = {
105682,
114754,
},
["Эликсир вооружения"] = {
105683,
114756,
},
["Эликсир стремительности"] = {
105684,
114759,
},
["Эликсир спокойствия"] = {
105685,
114764,
},
["Эликсир безупречности"] = {
105686,
114762,
},
["Эликсир отражений"] = {
105687,
114763,
},
["Эликсир монаха"] = {
105688,
114758,
},
["Настой весенних цветов"] = {
105689,
114769,
116539,
},
["Штандарт Терамора"] = {
105690,
},
["Настой ласкового солнца"] = {
105691,
114771,
},
["Настой опадающих листьев"] = {
105693,
114772,
},
["Настой земли"] = {
105694,
114770,
},
["Настой кусачих морозов"] = {
105696,
114773,
},
["Укус гну-синя"] = {
105697,
114765,
},
["Зелье гор"] = {
105698,
114753,
},
["Большое зелье удачи"] = {
105699,
},
["Зелье внимательности"] = {
105701,
114782,
},
["Зелье Нефритовой Змеи"] = {
105702,
114757,
},
["Алхимическое зелье омоложения"] = {
105704,
114751,
},
["Зелье силы могу"] = {
105706,
114760,
},
["Зелье Темноводья"] = {
105707,
114774,
},
["Стремительный воин"] = {
105711,
},
["Стремительный целитель"] = {
105712,
},
["Item - Druid T13 Restoration 2P Bonus (Healing Touch and Rejuv)"] = {
105715,
},
["Item - Druid T13 Balance 4P Bonus (Starsurge)"] = {
105717,
},
["Реакция марширующего демона"] = {
105721,
},
["Item - Druid T13 Balance 2P Bonus (Insect Swarm)"] = {
105722,
},
["Элементиевый взрыв"] = {
105723,
110628,
110632,
},
["Rocket Radio"] = {
105724,
},
["Item - Druid T13 Feral 2P Bonus (Savage Defense and Blood In The Water)"] = {
105725,
},
["Mini Mana Bomb Visual"] = {
105729,
},
["Предмет - Рейдовый комплект охотника T13, бонус за 2 предмета (\"Верный выстрел\" и \"Выстрел кобры\")"] = {
105732,
},
["Item - Druid T13 Feral 4P Bonus (Might of Ursoc and Stampede)"] = {
105735,
},
["Мощь Урсока"] = {
105737,
},
["Массовое восстановление"] = {
105739,
},
["Сила святого"] = {
105742,
},
["Item - Paladin T13 Holy 2P Bonus (Avenging Wrath)"] = {
105743,
},
["Ping Hozu 03"] = {
106295,
},
["Item - Paladin T13 Protection 4P Bonus (Divine Guardian)"] = {
105744,
},
["The Onyx Serpent's Shadow"] = {
105745,
},
["Отрезание крыльев"] = {
105759,
},
["Easy Prey Cosmetic"] = {
105760,
},
["Вызов легкой добычи"] = {
105761,
},
["Духовный стимул"] = {
105763,
},
["Item - Shaman T13 Restoration 2P Bonus (Mana Tide)"] = {
105764,
},
["Item - Paladin T13 Retribution 2P Bonus (Judgment)"] = {
105765,
},
["Добродетельное могущество"] = {
105767,
},
["Item - Druid T13 Restoration 4P Bonus (Rejuvenation)"] = {
105770,
},
["Призвать порабощенного лесного хищника"] = {
105772,
107012,
},
["Мощь"] = {
105775,
138760,
403743,
1249169,
1249354,
1249355,
1249356,
1249357,
1249358,
1249572,
},
["Временная петля"] = {
105776,
105840,
109236,
383005,
413701,
417352,
452924,
},
["Отмена области действия нестерпимой боли"] = {
105778,
},
["Гнев предков"] = {
105779,
1250190,
},
["Item - Shaman T13 Elemental 2P Bonus (Elemental Mastery)"] = {
105780,
},
["Клубящийся туман"] = {
105781,
105782,
105783,
106234,
195576,
195577,
311648,
311730,
312546,
337043,
},
["Украденное время"] = {
105785,
105791,
246834,
247004,
247006,
247007,
248050,
248051,
248466,
377510,
377511,
406543,
},
["Item - Warlock T13 4P Bonus (Soulburn)"] = {
105787,
},
["Item - Mage T13 2P Bonus (Haste)"] = {
105788,
},
["Призвать туманный ужас"] = {
105789,
},
["Item - Mage T13 4P Bonus (Arcane Power, Combustion, and Icy Veins)"] = {
105790,
},
["Зона времени"] = {
105793,
105799,
105802,
105830,
105831,
106761,
106919,
107055,
107057,
108646,
},
["Бросить свиток"] = {
105794,
},
["Начало испытания перед Ультраксионом"] = {
105795,
},
["Item - Warrior T13 Arms and Fury 2P Bonus (Inner Rage)"] = {
105797,
},
["Item - Paladin T13 Holy 4P Bonus (Holy Radiance)"] = {
105798,
},
["Item - Paladin T13 Protection 2P Bonus (Judgment)"] = {
105800,
},
["Отложенное правосудие"] = {
105801,
},
["Схватить овцу"] = {
105804,
},
["Святой каратель"] = {
105809,
},
["Summon Shang 01"] = {
105810,
},
["Summon Shang 02"] = {
105811,
},
["Туманное сердце"] = {
105815,
},
["Предмет - Рейдовый комплект шамана T13, \"Стихии\", бонус за 4 предмета (\"Волнение стихий\")"] = {
105816,
},
["Предмет - Рейдовый комплект паладина, T13, \"Воздаяние\", бонус за 4 предмета (Фанатизм)"] = {
105820,
},
["Разлом во времени"] = {
105821,
},
["See Quest Invisibility 10"] = {
105822,
},
["Присутствие Ноздорму"] = {
105823,
106027,
411076,
411079,
},
["Присутствие Алекстразы"] = {
105825,
106028,
411069,
411071,
412351,
420291,
},
["Дар времени"] = {
105826,
},
["Item - Priest T13 Healer 2P Bonus (Power Word: Barrier and Divine Hymn)"] = {
105827,
},
["Summon Mostrasz Vehicle"] = {
105829,
},
["Item - Priest T13 Healer 4P Bonus (Holy Word and Power Word: Shield)"] = {
105832,
},
["Перегретое ядро"] = {
105834,
106264,
},
["Chen and Li Li: Summon Chen"] = {
105835,
},
["Chen and Li Li: Summon Li Li"] = {
105836,
},
["Chen and Li Li: Abandon"] = {
105837,
},
["Укус вырождения"] = {
105841,
105842,
},
["Предмет - Рейдовый комплект жреца T13, \"Тьма\", бонус за 2 предмета (\"Слово Тьмы: Смерть\")"] = {
105843,
},
["Item - Priest T13 Shadow 4P Bonus (Shadow Word: Pain)"] = {
105844,
},
["Ядерный взрыв"] = {
105845,
105846,
},
["Устранение пробоя брони"] = {
105847,
105848,
},
["Item - Rogue T13 2P Bonus (Tricks of the Trade)"] = {
105849,
},
["Лиловая окраска"] = {
105850,
},
["Призвать хмель глубоких раздумий"] = {
105852,
},
["Кровотечение"] = {
105853,
105861,
105862,
105863,
105875,
106767,
126398,
131061,
150103,
170116,
203204,
243791,
243792,
267064,
320147,
361410,
371794,
374862,
375416,
464181,
1284586,
1284607,
1327361,
},
["Хитрости Времени"] = {
105864,
},
["Item - Rogue T13 4P Bonus (Shadow Dance, Adrenaline Rush, and Vendetta)"] = {
105865,
},
["Item - Shaman T13 Enhancement 2P Bonus (Maelstrom Weapon)"] = {
105866,
},
["See Mostrasz in the Vermillion Redoubt"] = {
105867,
},
["Бросить нефрит"] = {
105868,
105912,
115363,
},
["Времеворот"] = {
105869,
},
["Нефрит в руке"] = {
105871,
},
["Item - Shaman T13 Enhancement 4P Bonus (Feral Spirits)"] = {
105872,
},
["Item - Shaman T13 Enhancement 4P Effect (Feral Spirits)"] = {
105873,
},
["Item - Shaman T13 Restoration 4P Bonus (Spiritwalker's Grace)"] = {
105876,
},
["Путешествие во времени"] = {
105877,
110134,
110135,
110136,
123979,
150683,
176111,
228447,
254169,
255152,
262016,
264606,
276824,
276827,
276950,
276954,
277427,
277430,
290245,
290246,
316193,
317785,
317928,
317931,
372329,
387377,
415082,
1213445,
1279798,
1279800,
},
["Trigger Spirit of Water at Farm"] = {
105881,
},
["Призвать Малыша Лу"] = {
105883,
},
["Призвать Салли"] = {
105884,
106179,
107543,
113094,
125965,
},
["Призыв Релла"] = {
105885,
119485,
},
["Despawn All Summons & Update Auras"] = {
105886,
120115,
},
["Item - Warlock T13 2P Bonus (Haste)"] = {
105888,
},
["Earth Spirit Guardian Aura"] = {
105889,
},
["Призыв духа земли"] = {
105892,
108982,
118036,
},
["Trigger Spirit of Earth at Temple"] = {
105893,
},
["Hot Air Balloon Credit"] = {
105895,
},
["Сущность снов"] = {
105900,
105996,
106047,
106049,
109342,
109344,
412884,
412885,
412886,
},
["Summon Jinyu Captive Tiger match"] = {
105901,
},
["Призвать Ки-Ки"] = {
105902,
},
["Магический источник"] = {
105903,
106048,
106050,
109346,
109347,
369459,
372571,
372581,
1289630,
},
["Веревка для пленного цзинь-юй"] = {
105906,
},
["Item - Warrior T13 Arms and Fury 4P Bonus (Colossus Smash)"] = {
105907,
},
["Предмет - Рейдовый комплект воина, T13, \"Защита\", бонус за 2 предмета (\"Реванш\")"] = {
105908,
},
["Щит ярости"] = {
105909,
},
["Предмет - Рейдовый комплект воина, T13, \"Защита\", бонус за 4 предмета (\"Глухая оборона\")"] = {
105911,
},
["Призвать нефритовую глыбу"] = {
105917,
},
["Drop Jade Cover Cast"] = {
105918,
},
["Хроноохотник"] = {
105919,
108687,
},
["Предмет - Рейдовый комплект охотника, T13, бонус за 4 предмета (\"Чародейский выстрел\")"] = {
105921,
},
["Forcecast Shadowcloak Stalker Cosmetic"] = {
105922,
},
["Плащ теней: вспомогательный для Иллидана"] = {
105923,
},
["Shadowcloak Illidan Stalker Cosmetic"] = {
105924,
},
["Гаснущий свет"] = {
105925,
105926,
109075,
109200,
129378,
405768,
405790,
},
["Уход в Сумрак"] = {
105927,
},
["Ultraxion Normal Realm Cosmetic Cancel"] = {
105928,
},
["Ultraxion Normal Realm Cosmetic"] = {
105929,
},
["Восстанавливающий сгусток крови"] = {
105932,
105934,
105937,
105969,
},
["Призвать старейшину Лушань-Ома"] = {
105938,
},
["Призвать воина цзинь-юй"] = {
105940,
},
["Perch"] = {
105944,
},
["Шадо-панский прыжок"] = {
105946,
105947,
105948,
105949,
105950,
105951,
105952,
105953,
105954,
105955,
105956,
105957,
105958,
105959,
105965,
105966,
106165,
106166,
106167,
106168,
106169,
106170,
115414,
115415,
115416,
},
["Signal Flare Initialize"] = {
105960,
},
["Посох говорящего с водой"] = {
105961,
105970,
},
["Initial Timer"] = {
105964,
},
["Увидеть Мостраза в пещере Черного Ворона"] = {
105968,
},
["Призыв посоха"] = {
105975,
105976,
120109,
},
["Призвать вспышку"] = {
105982,
},
["Кинуть посох"] = {
105983,
},
["Виток времени"] = {
105984,
105992,
394544,
},
["Поговорить с водой"] = {
105991,
106001,
240695,
},
["Водянистая расселина"] = {
105994,
105997,
106000,
},
["Увидеть хозена"] = {
105998,
},
["Бросить гоблина-рыбака"] = {
105999,
},
["Cosmetic - Splash"] = {
106003,
107021,
},
["Forcecast Player to Summon Self"] = {
106006,
},
["Призвать флаг"] = {
106007,
},
["Мостраз следит за вами"] = {
106015,
},
["Mann's Man: Rescue Hao"] = {
106017,
},
["Throw Scroll Impact"] = {
106018,
},
["Присутствие Калесгоса"] = {
106026,
106029,
},
["Blackout into Ship Cinematic"] = {
106037,
},
["Чароплет"] = {
106039,
},
["Чароплетение"] = {
106040,
},
["Чаровязь"] = {
106043,
},
["Шадо-панский поклон"] = {
106045,
106046,
106171,
106211,
106274,
119054,
119060,
119320,
},
["Телепорт всех - на корабль"] = {
106051,
},
["Dynamite Aura"] = {
106052,
},
["Телепорт - на спину Смертокрыла"] = {
106054,
},
["Оскверняющие воды"] = {
106055,
179538,
259320,
259751,
276166,
298760,
299271,
464607,
464633,
},
["Призвать рыбу"] = {
106057,
125640,
130498,
},
["Телепорт всех - к Водовороту"] = {
106058,
110758,
},
["Ping Splash"] = {
106059,
},
["Player Summon Fish"] = {
106060,
},
["Проникновение в поместье Черного Ворона"] = {
106067,
136227,
},
["Призыв Андуина"] = {
106077,
106176,
113714,
113825,
133981,
133992,
238700,
242028,
242160,
431921,
439072,
},
["Последний защитник Азерота"] = {
106080,
106182,
106218,
106224,
106226,
106227,
110327,
129873,
},
["Утешающий дух"] = {
106084,
},
["Play Movie - Deathwing 2"] = {
106085,
},
["Ping Splash 02"] = {
106086,
},
["Play Movie - Deathwing 1"] = {
106087,
},
["Призвать предка"] = {
106088,
},
["Play Movie - Deathwing 4"] = {
106090,
},
["Телепорт всех - к основанию Храма Драконьего Покоя"] = {
106092,
},
["Телепорт всех - на вершину Храма Драконьего Покоя"] = {
106093,
},
["Телепорт - в Око Вечности"] = {
106094,
},
["Спасение шахтера"] = {
106095,
155270,
},
["Despawn Fish"] = {
106099,
},
["Очищение Линь"] = {
106102,
},
["Всплеск оскверняющих вод"] = {
106104,
},
["Всплеск оскверненных вод"] = {
106105,
},
["Призвать Линь"] = {
106107,
},
["Дать волю сомнениям"] = {
106112,
},
["Осознание ничтожности"] = {
106113,
},
["Ling Completion Phase"] = {
106152,
106154,
},
["Forcecast Rescue Injured Sailor"] = {
106155,
},
["Blackout into Ship Cinematic Timer Aura"] = {
106157,
},
["Jade Mine Shale Spider Ping Miners"] = {
106158,
},
["Jade Mine Shale Spider Periodic"] = {
106159,
},
["Clear Phase Aura"] = {
106164,
},
["Launch A Prince's Decision"] = {
106172,
},
["Призыв Жэня Белой Лапы"] = {
106177,
},
["Призвать Лину Белую Лапу"] = {
106178,
},
["Призвать янтарь"] = {
106180,
},
["Назгрим где-то рядом"] = {
106188,
},
["Shokia Kill Credit"] = {
106189,
},
["Gorrok Kill Credit"] = {
106190,
},
["Kiryn Kill Credit"] = {
106191,
},
["Panda Archer Missle"] = {
106197,
106202,
},
["Повышенная готовность"] = {
106198,
182672,
201875,
213980,
216786,
232234,
246233,
254769,
386603,
1224465,
},
["Порча крови: смерть"] = {
106199,
},
["Порча крови: земля"] = {
106200,
},
["Кровь Смертокрыла"] = {
106201,
},
["Замах топором Назгрима"] = {
106203,
},
["Kah Kah Kill Credit"] = {
106204,
},
["Призыв повозчика"] = {
106205,
},
["Forcecast Summon Cart Driver"] = {
106206,
},
["Удар топором Назгрима"] = {
106209,
},
["Cancel Cart Driver See Invis"] = {
106210,
},
["Вовремя"] = {
106212,
109168,
109380,
},
["Кровь Нелтариона"] = {
106213,
},
["Shado-pan Gauntlet Cleanup"] = {
106214,
},
["Всплеск от гидрокопья"] = {
106216,
},
["Создать крыло янтарной мухи"] = {
106219,
},
["Teleport Back Timing Aura"] = {
106220,
109170,
109383,
},
["Skat Shooting Intro"] = {
106221,
},
["Покинуть Назгрима"] = {
106223,
},
["Ничтожность"] = {
106228,
151181,
},
["Spawn Ambusher"] = {
106229,
},
["Spawn Ambusher Aura"] = {
106230,
},
["Призвать оскверненную каплю"] = {
106233,
106762,
121517,
123983,
},
["Разъедающий дождь"] = {
106236,
106544,
},
["Вызов ловца из поместья Черного Ворона"] = {
106237,
},
["Призыв хвоста"] = {
106239,
106240,
},
["Грог Назгрима"] = {
106243,
},
["Alliance Camp Burning Credit"] = {
106245,
},
["Cosmetic - Burning Tent"] = {
106246,
},
["Дать Назгриму грог"] = {
106256,
},
["Jade Cart Visual"] = {
106257,
},
["Метание покрашенный в оранжевый репы"] = {
106263,
106266,
},
["Пульсация гидрокопья"] = {
106267,
106319,
},
["Event Initialize"] = {
106268,
},
["Превращение репы"] = {
106271,
},
["Плоскость сечения максимальной дальности"] = {
106272,
},
["Метка когтя"] = {
106273,
},
["Trigger Master Li Fei, Fight Completion"] = {
106275,
},
["Li Li's Day Off: Summon Li Li"] = {
106276,
132102,
},
["Remove Quest Invis Detection 3"] = {
106279,
},
["Summon Fire Central Temple Turn-in Controller"] = {
106282,
},
["Зачерпывание мутной воды"] = {
106284,
106318,
},
["Призвать хозенский туалет"] = {
106285,
},
["RC Ride Outhouse 01"] = {
106288,
},
["Ping Hozu 01"] = {
106289,
},
["Появление сомнения"] = {
106290,
},
["Ping Hozu 02"] = {
106291,
},
["Пролить мутную воду"] = {
106292,
},
["Собрать мутную воду"] = {
106294,
106309,
},
["Ping Hozu 04"] = {
106296,
},
["Попытка полетать"] = {
106297,
109169,
109381,
},
["Teleport Back Timing Aura - Fly"] = {
106298,
109171,
109384,
},
["Смертокрыл: разговор"] = {
106300,
},
["Cosmetic - Applaud"] = {
106301,
},
["Смертокрыл: рев"] = {
106302,
},
["Ping Hozu KILL"] = {
106303,
},
["Ping Hozu 05"] = {
106305,
},
["Бросит какашку"] = {
106306,
},
["Jade Mines Arrival Event: Summon Controller / Trigger Cooldown"] = {
106308,
},
["Jade Mines Arrival Event: Summon Fleeing Miner 1"] = {
106311,
},
["Summon Earth Central Temple Turn-in Controller"] = {
106313,
},
["Jade Mines Arrival Event: Summon Fleeing Miner 2"] = {
106316,
},
["Jade Mines Arrival Event: Summon Fleeing Miner 3"] = {
106317,
},
["Jade Mines Arrival Event: Summon Dust Bunny"] = {
106320,
},
["Summon Player Vehicle"] = {
106321,
188041,
},
["Player Enter Vehicle"] = {
106322,
},
["Бросок метановой бомбы"] = {
106323,
},
["Great Minds Drink Alike: Summon Chen"] = {
106324,
},
["Great Minds Drink Alike: Summon Li Li"] = {
106325,
},
["Смыть"] = {
106329,
106331,
106334,
115575,
220437,
220440,
},
["Тумак торнадо"] = {
106330,
106332,
106345,
106352,
},
["Great Minds Drink Alike: Summon Mudmug"] = {
106336,
},
["Jade Mines Arrival Event: Cooldown"] = {
106341,
},
["Jade Mines Arrival Event: Camera Shake"] = {
106346,
},
["Force Cast - Jade Mines Arrival Event"] = {
106347,
},
["Clawblade Visual Aura"] = {
106353,
},
["Aiyu Visual Aura"] = {
106354,
},
["Броня Чувы"] = {
106356,
},
["Нестабильное чудовище"] = {
106372,
106376,
106377,
106378,
106379,
106380,
106381,
106390,
},
["Растущая нестабильность"] = {
106373,
},
["Нестабильность Сумрака"] = {
106374,
106375,
109176,
},
["Summon Hozu with Fish 1"] = {
106386,
},
["Fish Event"] = {
106387,
344098,
},
["Извержение Сумрака"] = {
106388,
},
["Summon Hozu with Fish (forcecast)"] = {
106392,
},
["Максимальная нестабильность"] = {
106395,
},
["Натиск Сумрака"] = {
106401,
107586,
107588,
107589,
107927,
235815,
235846,
},
["Summon Hozu with Fish 2"] = {
106405,
},
["Summon Hozu with Fish 3"] = {
106406,
},
["Summon Hozu with Fish 2 (forcecast)"] = {
106407,
},
["Summon Hozu with Fish 3 (forcecast)"] = {
106408,
},
["Conversing with Anduin"] = {
106410,
},
["Summon Rivett EVENT"] = {
106411,
},
["Trigger Conversing with Anduin"] = {
106412,
},
["Methane Bomb Triggered Effect"] = {
106416,
},
["Привязанный к духу"] = {
106418,
214914,
},
["Удар ладонью"] = {
106421,
128435,
},
["Дрожащая ладонь"] = {
106422,
},
["Ready Methane Bomb 03"] = {
106424,
},
["Ready Methane Bomb 01"] = {
106426,
},
["Удар сотни рук"] = {
106427,
106428,
},
["Удар торнадо"] = {
106433,
106434,
182675,
182677,
196085,
196086,
196087,
},
["Парящий удар"] = {
106439,
110279,
110283,
110646,
110647,
114487,
114488,
118411,
124002,
196052,
197372,
271754,
},
["Presto Caster"] = {
106442,
},
["Быстрый разбойник"] = {
106443,
},
["Ready Methane Bomb 02"] = {
106445,
},
["Увертка"] = {
106447,
106454,
106844,
108208,
115192,
309003,
},
["Parry Effect"] = {
106455,
},
["Присутствие Изеры"] = {
106456,
106457,
411091,
411103,
},
["Spirit Grasp Summon"] = {
106458,
},
["Spirit Grasp Mimic"] = {
106459,
},
["Spirit Grasp Mimic Effect"] = {
106460,
},
["Призыв воды"] = {
106462,
106526,
195234,
246232,
},
["Дремлющая"] = {
106463,
},
["Trigger Cental Statue Fire Change"] = {
106465,
},
["An Windfur Cat prompt"] = {
106468,
},
["Призвать тактика цзинь-юй"] = {
106478,
106529,
106541,
106542,
106543,
},
["Summon Jinyu Aura 01"] = {
106479,
},
["Spirit Grasp Tractor Beam"] = {
106480,
},
["Skat Shoot FAIL"] = {
106481,
},
["Выстрел ската"] = {
106483,
},
["Legacy: Summon Chen"] = {
106484,
},
["Legacy: Summon Li Li"] = {
106485,
},
["Legacy: Summon Mudmug"] = {
106486,
},
["Legacy: Summon Clone"] = {
106487,
},
["Legacy: Summon Controller"] = {
106491,
},
["Cosmetic - Throw Knife"] = {
106492,
},
["Summon Jinyu Aura 02"] = {
106495,
},
["Summon Jinyu Aura 03"] = {
106496,
},
["Trigger Cental Brazier Fire Change"] = {
106497,
},
["Надвигающаяся тьма"] = {
106498,
109231,
160510,
262630,
262634,
262637,
274169,
277578,
277580,
277581,
436704,
1253325,
1253327,
},
["Cosmetic - Combat Attack 1H (Blocked)"] = {
106501,
},
["Cosmetic - Combat Attack Offhand (Blocked)"] = {
106502,
},
["Cosmetic - Combat Special (w Impact)"] = {
106504,
},
["Cosmetic - Combat Attack Offhand (w Impact)"] = {
106505,
},
["Cosmetic - Sit Zzz Breakable"] = {
106507,
},
["Повернитесь налево"] = {
106509,
},
["Повернитесь налево вполоборота"] = {
106510,
},
["Повернитесь направо вполоборота"] = {
106511,
},
["Повернитесь направо"] = {
106512,
},
["Face Trigger"] = {
106513,
},
["Хватка духов"] = {
106514,
106539,
},
["Summon Jinyu Aura 00a"] = {
106515,
},
["Summon Jinyu Aura 00b"] = {
106516,
},
["Summon Jinyu Aura 00c"] = {
106517,
},
["Оскверненный фонтан"] = {
106518,
},
["Осквернение фонтана"] = {
106519,
},
["Summon Shokia EVENT"] = {
106520,
},
["Player Summon Jinyu - SHOKIA TARGET"] = {
106528,
},
["Вернуть тело"] = {
106530,
},
["Ping Current Target"] = {
106531,
209670,
},
["Ping Shokia"] = {
106536,
},
["Shokia Initial Targets"] = {
106540,
},
["Broken Dreams: Teleport In"] = {
106552,
},
["Broken Dreams: Summon Master"] = {
106553,
},
["Broken Dreams: Summon Chen Vehicle"] = {
106554,
},
["Рассказ Чэня"] = {
106555,
},
["Shan Jitong Kill Credit"] = {
106557,
},
["Failure Timer Aura"] = {
106558,
},
["Фонтанирующий напиток"] = {
106560,
114379,
114380,
114381,
},
["Bigger Fish to Fry: Guardian Aura"] = {
106565,
},
["Вызов троса с захватом"] = {
106566,
},
["I am a Grappling Hook"] = {
106567,
},
["An Windfur Finale (Summon)"] = {
106570,
},
["Forcecast Summon An Windfur"] = {
106572,
},
["Bigger Fish to Fry: Summon Warrior"] = {
106573,
},
["Bigger Fish to Fry: Summon Healer"] = {
106574,
},
["Bigger Fish to Fry: Summon Caster"] = {
106575,
},
["Bigger Fish to Fry: Summon Melee"] = {
106576,
},
["Update Area Triggers"] = {
106584,
133355,
},
["Wall Off PH"] = {
106586,
},
["Пора охоты"] = {
106590,
106592,
106601,
106626,
106933,
106934,
},
["Li Li's Day Off: Summon Chen"] = {
106599,
},
["Spirit Grasp Valid Target Aura"] = {
106602,
},
["Summon Balloon Arrival Controller"] = {
106603,
},
["Forcecast Summon Balloon Arrival Controller"] = {
106604,
},
["Broken Dreams: Summon Gao"] = {
106605,
},
["Разрыв пузыря"] = {
106612,
411643,
},
["Поездка на бочке с пойлом"] = {
106614,
},
["Умиротворенный дух"] = {
106615,
},
["Beer Color (Cosmetic, Test)"] = {
106616,
},
["Broken Dreams: Summon Beer Elemental"] = {
106618,
},
["Beer Beam (Cosmetic, Test)"] = {
106619,
},
["Защита Нефритового Посоха"] = {
106620,
},
["Planting Stave Credit"] = {
106625,
},
["Broken Dreams: Force Summon Beer Elemental"] = {
106627,
},
["Broken Dreams: Summon Wuk-Wuk"] = {
106628,
},
["Broken Dreams: Force Summon Wuk-Wuk"] = {
106629,
},
["Broken Dreams: Summon Beer-Crazed Verming"] = {
106630,
},
["Broken Dreams: Force Summon Beer-Crazed Verming"] = {
106631,
},
["Крушение душ"] = {
106633,
191709,
191710,
},
["Освободить духов"] = {
106637,
},
["Обточка водой"] = {
106640,
},
["Стальной вихрь"] = {
106645,
106646,
106699,
106706,
162516,
174017,
174024,
174606,
174611,
450991,
451214,
},
["Rolling Barrel Cosmetic"] = {
106647,
233517,
},
["Взрыв пива"] = {
106648,
106784,
107351,
},
["Хозенская шипучка"] = {
106650,
},
["Помешательство"] = {
106651,
115978,
125361,
125362,
125363,
169710,
257756,
257757,
},
["Осадок ша"] = {
106653,
143459,
395828,
395829,
395838,
},
["Hozu Party Hat 1"] = {
106655,
},
["Попутные ветра"] = {
106663,
106664,
106666,
106668,
106669,
106670,
106671,
106672,
106673,
106674,
106675,
106676,
106677,
106678,
113025,
113167,
113168,
113169,
113170,
113171,
118331,
198369,
198370,
},
["Forcecast Fire Turn-in Statue/Brazier Change"] = {
106665,
},
["Trigger Cental Statue Earth Change"] = {
106667,
},
["Corrupt Water Cosmetic"] = {
106679,
},
["Освобождение Посоха"] = {
106680,
},
["Призыв Посоха"] = {
106681,
},
["Возврат посоха"] = {
106682,
239935,
},
["Trigger Spirit of Water BEFORE Temple"] = {
106683,
},
["Forcecast Water Spirit Turn-in Trigger"] = {
106684,
},
["Forcecast Earth Turn-in Statue Change"] = {
106686,
},
["Trigger Spirit of Water at Temple"] = {
106688,
},
["Школа \"Кулаки храбреца\""] = {
106695,
},
["\"Кулаки храбреца\""] = {
106696,
},
["Эффект удара"] = {
106697,
106983,
},
["Изворотливость"] = {
106709,
140759,
272471,
424269,
},
["Неизвестно"] = {
106727,
},
["Утрата воли"] = {
106736,
},
["Телепорт Шадо-Пан"] = {
106738,
106743,
106749,
106750,
},
["Зеркальное отражение Шадо-Пан"] = {
106742,
106747,
106748,
},
["Призвать бочонок с разъяренными духами"] = {
106751,
},
["Призвать разъяренного духа"] = {
106752,
},
["Pandriarch Alerage Defeated"] = {
106753,
},
["Taxi: Dawnblossom to Emperor's Omen"] = {
106758,
},
["General Trigger to Shen-zin Su"] = {
106759,
},
["Бросить ежевичный посох"] = {
106763,
},
["Корзина лотосов"] = {
106764,
130956,
},
["Вызов элементиевого ужаса"] = {
106765,
},
["Элементиевый ужас"] = {
106766,
},
["Brew Barrel Periodic Trigger"] = {
106768,
115868,
115907,
233418,
},
["Взрыв бочки"] = {
106769,
107016,
114952,
114953,
115875,
120843,
122191,
123937,
130248,
141465,
207536,
233414,
233417,
342979,
},
["Освобождение от ша"] = {
106770,
},
["Очищающие воды"] = {
106771,
117250,
117268,
117283,
117309,
204247,
204248,
333188,
},
["Brew Barrel Cosmetic"] = {
106772,
},
["Поединок"] = {
106773,
106774,
},
["Вызов пронзающего щупальца"] = {
106775,
},
["Пронзающее щупальце"] = {
106776,
106777,
197112,
197117,
197186,
197596,
197597,
},
["Оскверненные воды"] = {
106778,
115165,
115167,
117217,
117227,
239503,
270644,
270645,
270646,
},
["Carpe Diem: Summon Warrior"] = {
106779,
},
["Carpe Diem: Summon Healer"] = {
106780,
},
["Carpe Diem: Summon Caster"] = {
106781,
},
["Carpe Diem: Summon Melee"] = {
106782,
},
["Carpe Diem: Guardian Aura"] = {
106783,
},
["Дальняя плоскость сечения"] = {
106786,
},
["Перцовка"] = {
106787,
},
["Переливающееся сокровище"] = {
106788,
},
["Шрапнель"] = {
106789,
106791,
106794,
106818,
135593,
165951,
176306,
247044,
248238,
342690,
407313,
472712,
472727,
472728,
472751,
472755,
},
["Hoptallus Intro Sound"] = {
106790,
},
["Gauntlet Spell Right"] = {
106792,
},
["Unyielding Fists 01: Summon Vehicle"] = {
106796,
},
["Сущность нефрита"] = {
106797,
},
["Quest Invis 2"] = {
106809,
},
["Подмастерье Юйфи"] = {
106810,
},
["[DND] Dragonfly Visual"] = {
106813,
},
["Gauntlet Spell Left"] = {
106815,
},
["Сира Хмельная Ярость"] = {
106816,
},
["Мастер каллиграфии Вэй"] = {
106817,
},
["Bubble Shield Aura Canceller"] = {
106819,
128709,
},
["Бросок цзи"] = {
106825,
},
["Клинки дыма"] = {
106826,
106827,
127576,
},
["Разящий удар Нефритовой Змеи"] = {
106841,
398282,
},
["Активация Стража"] = {
106842,
106849,
106850,
},
["Сумматор порченой крови"] = {
106843,
},
["Поймать жабу в бутылку"] = {
106845,
},
["AICast: Bottle Toad"] = {
106846,
},
["Сногсшибательный напиток"] = {
106851,
114930,
},
["Удар неистовых кулаков"] = {
106854,
},
["Удар змеи"] = {
106856,
1293825,
1294982,
},
["Пьяный обморок"] = {
106857,
173039,
},
["Фермент"] = {
106859,
114451,
},
["Повергающий удар Нефритовой Змеи"] = {
106864,
},
["Шип ша"] = {
106871,
106877,
117010,
117011,
},
["Дезориентирующий удар"] = {
106872,
310830,
},
["Serpent Dance Trigger"] = {
106878,
},
["Jade Serpent Wave Stalker Periodic"] = {
106879,
},
["Dragon Setup, Shrink"] = {
106881,
110969,
},
["Jade Serpent Dance Trigger"] = {
106882,
},
["Jade Serpent Wave Stalker Search"] = {
106883,
},
["Dragon Setup, Stun"] = {
106884,
},
["Собрать яйцо императорской крачки"] = {
106890,
},
["Взять яйцо журавля"] = {
106892,
},
["Обнаружение противников"] = {
106894,
},
["Призыв Нефритовой Змеи"] = {
106895,
108107,
115974,
},
["Нефритовая душа"] = {
106909,
},
["Unyielding Fists: Summon Bamboo Stack"] = {
106911,
},
["Unyielding Fists: Summon Wood Stack"] = {
106912,
},
["Unyielding Fists: Summon Stone Stack"] = {
106913,
},
["Jade Serpent Health"] = {
106924,
},
["Shocking Aura"] = {
106926,
},
["Serpent Wave Summon (S)"] = {
106928,
},
["Serpent Wave Summon (E)"] = {
106930,
},
["Serpent Wave Summon (W)"] = {
106931,
},
["Фрагмент сомнения"] = {
106935,
106936,
106937,
117731,
},
["Волна змеи"] = {
106938,
},
["Serpent Wave Visual"] = {
106939,
},
["Trigger Concentration"] = {
106940,
},
["Тени уничтожения"] = {
106942,
},
["Trigger Aspect Buffs"] = {
106943,
},
["Тени разрушения"] = {
106944,
},
["Прочное сердце реки"] = {
106947,
},
["Грозовое сердце реки"] = {
106948,
},
["Искрящееся сердце реки"] = {
106949,
},
["Цельное сердце реки"] = {
106950,
},
["Смутный самородный нефрит"] = {
106953,
},
["Прожигающий самородный нефрит"] = {
106954,
},
["Молниевый самородный нефрит"] = {
106955,
},
["Самородный нефрит сенсея"] = {
106956,
},
["Лучезарный самородный нефрит"] = {
106957,
},
["Дзен-самородный нефрит"] = {
106958,
},
["Serpent Wave Periodic"] = {
106959,
},
["Сбалансированный самородный нефрит"] = {
106960,
},
["Насыщенный самородный нефрит"] = {
106961,
},
["Померкший самородный нефрит"] = {
106962,
},
["Фаза обновления; только в центральной комнате"] = {
106963,
},
["Trigger Denalan, Moss-Twined Heart Turn-in"] = {
106967,
},
["Trigger Denalan, Glowing Fruit Turn-in"] = {
106968,
},
["Trigger Denalan, Shimmering Frond Turn-in"] = {
106969,
},
["Trigger Denalan, Denalans Earth Turn-in"] = {
106970,
},
["Unyielding Fists: Break Bamboo Stack"] = {
106971,
},
["Показатель силы статического заряда"] = {
106974,
},
["Unyielding Fists: Break Wood Stack"] = {
106977,
},
["Unyielding Fists: Break Stone Stack"] = {
106978,
},
["Unyielding Fists 02: Summon Vehicle"] = {
106980,
},
["Unyielding Fists 03: Summon Vehicle"] = {
106981,
},
["Serpent Wave Summon Controller"] = {
106982,
},
["Unyielding Fists 01: Summon Master"] = {
106985,
},
["Unyielding Fists 02: Summon Master"] = {
106986,
},
["Unyielding Fists 03: Summon Master"] = {
106987,
},
["Quest Launch: This is Zit"] = {
106990,
},
["Преобразование элементиевого метеора"] = {
106991,
110663,
},
["Jade Serpent Wave Trail Summon"] = {
106993,
},
["Jade Serpent Wave Search"] = {
106994,
},
["Jade Serpent Wave Summon Controller"] = {
106995,
},
["Fort Grookin War Prep"] = {
106997,
},
["Jade Serpent Wave Visual"] = {
107002,
},
["See Red Bang: This is Zit"] = {
107005,
},
["Red Bang: This is Zit"] = {
107006,
},
["Kill Credit: The Scryer's Dilemma"] = {
107007,
},
["Cancel Aura - See Red Bang: This is Zit"] = {
107008,
},
["Атака на Аспекта"] = {
107018,
},
["Вышибала"] = {
107019,
114809,
114810,
147602,
243596,
244202,
446434,
1218468,
1219499,
1254486,
},
["Cosmetic - Throw Goblin Fisher"] = {
107020,
},
["Cosmetic - Exploded Fish"] = {
107023,
},
["Cosmetic - Dynamite Aura"] = {
107025,
},
["Пронзить Аспекта"] = {
107026,
107029,
},
["Ashyo's Vision: Summon Ashyo Actor (Escort)"] = {
107031,
},
["Скверна ша"] = {
107034,
107052,
111237,
111785,
115086,
117052,
120000,
123947,
124055,
124337,
124429,
125270,
125283,
126348,
126618,
126625,
127731,
127887,
128099,
128220,
131045,
131530,
142872,
142885,
142889,
142891,
142892,
142893,
143579,
143580,
143708,
143869,
143870,
146042,
146049,
397887,
},
["Нефритовый взрыв"] = {
107035,
107048,
},
["Бой - критический удар"] = {
107043,
},
["Водяная иллюзия"] = {
107044,
},
["Нефритовый огонь"] = {
107045,
107110,
127422,
127424,
},
["Волна Нефритовой Змеи"] = {
107053,
118540,
},
["Jade Serpent Wave Periodic"] = {
107054,
},
["Обучение призыву детеныша кнутохвоста"] = {
107066,
},
["Чешуйчатая стена"] = {
107068,
107069,
107070,
109910,
},
["Ослепительная искра"] = {
107071,
107135,
},
["Эпикуреизм"] = {
107072,
444970,
},
["Гурман"] = {
107073,
},
["Внутренняя гармония"] = {
107074,
118526,
128814,
195243,
197073,
338577,
338579,
397768,
},
["Прыгучесть"] = {
107076,
},
["Вязкая жидкость"] = {
107077,
107078,
107088,
107091,
107092,
107122,
},
["Сотрясающая ладонь"] = {
107079,
},
["Объятия Разрушителя"] = {
107082,
},
["Ненависть"] = {
107084,
107085,
118328,
118524,
190830,
190833,
190836,
202862,
289449,
335872,
335873,
382419,
384979,
384980,
384981,
},
["Обучение вызову детеныша пантеры"] = {
107086,
},
["Дымка ненависти"] = {
107087,
107217,
},
["Обучение вызову воздушного шара - АЛЬЯНС"] = {
107089,
},
["Обучение вызову воздушного шара - ОРДА"] = {
107090,
},
["Pick a Player"] = {
107097,
},
["Jade Fire Missile"] = {
107098,
},
["Jade Fire Summon"] = {
107103,
},
["Jade Fire Periodic"] = {
107108,
},
["Цветы"] = {
107117,
160083,
},
["Непробиваемый панцирь"] = {
107118,
},
["Kill ALL the Mantid Flyers!"] = {
107124,
},
["Faction Override"] = {
107132,
115621,
128361,
160505,
337140,
},
["Sha Amalgamation First Transformation"] = {
107134,
},
["Магнитный покров"] = {
107140,
},
["Light Wall Active"] = {
107141,
107145,
},
["Send Event to Lorna"] = {
107142,
},
["Лорна: проверка игроков"] = {
107143,
},
["Взрывчатка богомолов"] = {
107144,
107188,
},
["Разбитый панцирь"] = {
107146,
111742,
442992,
1241149,
},
["Лорна: убийца"] = {
107147,
},
["Детонация взрывчатки богомолов"] = {
107153,
107197,
107215,
113654,
113655,
120552,
},
["Перегрузка магнитного покрова"] = {
107174,
},
["Огненная иллюзия"] = {
107175,
},
["Sha Fountain Visual"] = {
107184,
},
["Invisible Stacking Move Speed Increase"] = {
107199,
},
["Move Speed Increase"] = {
107201,
},
["Скакун Тираэля"] = {
107203,
},
["Перечный взрыв"] = {
107205,
},
["Sha Fountain Shrink Cloud"] = {
107206,
},
["Взрыв взрывчатки богомолов"] = {
107216,
120551,
},
["Broken Rope Cosmetic (for bug)"] = {
107219,
},
["Rope Cosmetic"] = {
107221,
129157,
132777,
141148,
},
["Лучи солнечной ярости"] = {
107223,
},
["Призвать огнеполоха"] = {
107266,
107267,
},
["Sha Fountain Summon Add Missile"] = {
107269,
},
["Sha Fountain Cleansed"] = {
107271,
},
["Засасывающий внутрь вихрь"] = {
107272,
107273,
107274,
107275,
107279,
},
["Engulfing Winds Periodic Trigger"] = {
107278,
},
["Выкачивание энергии"] = {
107283,
111004,
111005,
155873,
155881,
182835,
228342,
228362,
274095,
406981,
},
["Авиаудар"] = {
107284,
107290,
107342,
107343,
116297,
116298,
133676,
133703,
133713,
133714,
260287,
360391,
375613,
1266151,
1266165,
},
["Clear Static Charge"] = {
107292,
},
["Банановый счетчик"] = {
107297,
},
["Разум улья"] = {
107314,
107324,
},
["Превращение в нефрит"] = {
107339,
116006,
116008,
116009,
125410,
131269,
},
["Призвать стража улья"] = {
107345,
107346,
},
["Убрать банановый счетчик"] = {
107347,
},
["Лежащий свиток"] = {
107350,
},
["Sha Fountain Summon Add"] = {
107353,
},
["Стрекочущий рой"] = {
107354,
111600,
111611,
111643,
111644,
},
["Раздувание ненависти"] = {
107356,
107357,
127471,
},
["Jinyu Bomb Practice"] = {
107358,
},
["Энергия нефрита"] = {
107384,
111452,
},
["Shoe on Head"] = {
107393,
},
["Парашют хозу"] = {
107394,
},
["Кувырок"] = {
107427,
109131,
109132,
110652,
113512,
127725,
131656,
131956,
131957,
131961,
132015,
132815,
147518,
170686,
173400,
173485,
194427,
271823,
286427,
286428,
290029,
290035,
301122,
301142,
327007,
361138,
361458,
361459,
363966,
364069,
427026,
436457,
439082,
458584,
458585,
},
["Удар восходящего солнца"] = {
107428,
125150,
127734,
130784,
138713,
164390,
165145,
172783,
178341,
185099,
190823,
203858,
242006,
262840,
282285,
282286,
283771,
288152,
458593,
458594,
1296687,
},
["Хранитель Земли"] = {
107455,
},
["Sha Amalgamation Second Transformation"] = {
107485,
},
["Sha Amalgamation Third Transformation"] = {
107486,
},
["Временной телепорт"] = {
107493,
471454,
},
["Sha Amalgamation North Missile"] = {
107494,
},
["Cancel See Quest Invis 1"] = {
107498,
},
["<DND> Monk Energy Driver"] = {
107500,
},
["Скорость теряется"] = {
107513,
},
["Набор скорости"] = {
107514,
},
["Evacuation Orders: Summon Wei Blacksoil"] = {
107515,
},
["Призрачный грифон"] = {
107516,
},
["Призрачный ветрокрыл"] = {
107517,
},
["1Marcio's Test Spell [DNL]"] = {
107520,
},
["Evacuation Orders: Summon Yoon"] = {
107524,
132044,
},
["Evacuation Orders: Summon Ying"] = {
107525,
},
["Evacuation Orders: Summon Huizhong"] = {
107527,
},
["Наказующее пламя"] = {
107532,
107536,
246209,
},
["Осадная ракета Морхока"] = {
107541,
110307,
},
["Призвать Узлика"] = {
107542,
},
["Evacuation Orders: Summon Zhang"] = {
107546,
},
["Mishka Credit"] = {
107548,
},
["Abandon: Against All Odds"] = {
107549,
},
["Затухание"] = {
107550,
279609,
307746,
307771,
386941,
394514,
411006,
411007,
1251061,
1265530,
},
["Удар громовержца"] = {
107570,
132169,
139275,
222897,
259867,
259870,
317277,
348599,
376725,
384273,
384292,
385310,
385553,
404681,
404697,
427114,
455990,
470204,
1240116,
},
["Защитить Храм Драконьего Покоя"] = {
107576,
110763,
},
["Атака на Храм Драконьего Покоя"] = {
107577,
110768,
},
["Натиск Клинка"] = {
107594,
107595,
124277,
124278,
124283,
124288,
124290,
124291,
124307,
124312,
124317,
124327,
124330,
128239,
216035,
216036,
},
["Сбалансированный александрит"] = {
107598,
},
["Лучезарный александрит"] = {
107599,
},
["Усиленный александрит"] = {
107600,
},
["Мощный александрит"] = {
107601,
},
["Зазубренный александрит"] = {
107602,
},
["Молниевый александрит"] = {
107604,
},
["Смутный александрит"] = {
107605,
},
["Живой александрит"] = {
107606,
},
["Прожигающий александрит"] = {
107607,
},
["Всевластный александрит"] = {
107608,
},
["Светозарный александрит"] = {
107609,
},
["Монарший александрит"] = {
107610,
},
["Александрит сенсея"] = {
107611,
},
["Раздробленный александрит"] = {
107612,
},
["Неизменный александрит"] = {
107613,
},
["Померкший александрит"] = {
107614,
},
["Насыщенный александрит"] = {
107615,
},
["Дзен-александрит"] = {
107616,
},
["Прочный лазурит"] = {
107617,
},
["Алекстраза: драконий луч души (положительный)"] = {
107618,
},
["Цельный лазурит"] = {
107619,
},
["Искрящийся лазурит"] = {
107620,
},
["Грозовой лазурит"] = {
107621,
},
["Рельефный пандарийский гранат"] = {
107622,
},
["Сверкающий пандарийский гранат"] = {
107623,
},
["Хрупкий пандарийский гранат"] = {
107624,
},
["Блистательный пандарийский гранат"] = {
107625,
},
["Ясный пандарийский гранат"] = {
107626,
},
["Идеально ограненный плутовской камень"] = {
107627,
},
["Плутовской камень защитника"] = {
107628,
},
["Гравированный плутовской камень"] = {
107630,
},
["Блистающий плутовской камень"] = {
107631,
},
["Плутовской камень стража"] = {
107632,
},
["Таинственный плутовской камень"] = {
107633,
},
["Очищенный плутовской камень"] = {
107634,
},
["Мстительный плутовской камень"] = {
107635,
},
["Изменчивый плутовской камень"] = {
107636,
},
["Царственный плутовской камень"] = {
107637,
},
["Вневременной плутовской камень"] = {
107638,
},
["Сокрытый плутовской камень"] = {
107639,
},
["Растрескавшийся солнечный камень"] = {
107640,
},
["Мистический солнечный камень"] = {
107641,
},
["Мягкий солнечный камень"] = {
107642,
},
["Гладкий солнечный камень"] = {
107643,
},
["Изящный солнечный камень"] = {
107644,
},
["Тигровый опал адепта"] = {
107645,
},
["Искусный тигровый опал"] = {
107646,
},
["Тигровый опал воителя"] = {
107647,
},
["Коварный тигровый опал"] = {
107648,
},
["Смертоносный тигровый опал"] = {
107649,
},
["Тигровый опал проворства"] = {
107650,
},
["Броский тигровый опал"] = {
107651,
},
["Тончайший тигровый опал"] = {
107652,
},
["Покрытый письменами тигровый опал"] = {
107653,
},
["Острый тигровый опал"] = {
107654,
},
["Прозрачный тигровый опал"] = {
107655,
},
["Полированный тигровый опал"] = {
107656,
},
["Могущественный тигровый опал"] = {
107657,
},
["Тревожный тигровый опал"] = {
107658,
},
["Затвердевший тигровый опал"] = {
107659,
},
["Глянцевый тигровый опал"] = {
107660,
},
["Мастерский тигровый опал"] = {
107661,
},
["Великолепный тигровый опал"] = {
107662,
},
["Стойкий тигровый опал"] = {
107663,
},
["Hozu Hanging Bunny: Ride Vehicle"] = {
107664,
},
["Тонкий тигровый опал"] = {
107665,
},
["Гибельный тигровый опал"] = {
107666,
},
["Неподатливый тигровый опал"] = {
107667,
},
["Луч души злого дракона"] = {
107668,
},
["Ashyo's Vision: Summon Yue Actor"] = {
107669,
},
["Hunting Lock on Player"] = {
107670,
},
["Hidden Master: Summon Lin"] = {
107673,
},
["Sleep Emote"] = {
107674,
112925,
},
["Пыльная буря"] = {
107675,
107677,
107682,
340831,
340832,
412387,
412388,
412390,
412391,
},
["Взрыв луча души злого дракона"] = {
107680,
},
["Teleport Players - Courtyard Portal 1"] = {
107686,
},
["Teleport Players - Courtyard Portal 2"] = {
107687,
},
["Teleport Players - Courtyard Portal 3"] = {
107688,
},
["Teleport Players - Courtyard Boss"] = {
107689,
},
["Teleport Players - Azshara's Palace"] = {
107690,
},
["Teleport Players - Well of Eternity"] = {
107691,
109885,
},
["Идеально ограненный императорский аметист"] = {
107693,
},
["Императорский аметист защитника"] = {
107694,
},
["Гравированный императорский аметист"] = {
107695,
},
["Блистающий императорский аметист"] = {
107696,
},
["Императорский аметист стража"] = {
107697,
},
["Таинственный императорский аметист"] = {
107698,
},
["Очищенный императорский аметист"] = {
107699,
},
["Мстительный императорский аметист"] = {
107700,
},
["Изменчивый императорский аметист"] = {
107701,
},
["Царственный императорский аметист"] = {
107702,
},
["Вневременной императорский аметист"] = {
107703,
},
["Сокрытый императорский аметист"] = {
107704,
},
["Рельефный первозданный рубин"] = {
107705,
},
["Сверкающий первозданный рубин"] = {
107706,
},
["Хрупкий первозданный рубин"] = {
107707,
},
["Блистательный первозданный рубин"] = {
107708,
},
["Ясный первозданный рубин"] = {
107709,
},
["Растрескавшийся солнцесвет"] = {
107710,
},
["Мистический солнцесвет"] = {
107711,
},
["Мягкий солнцесвет"] = {
107712,
},
["Гладкий солнцесвет"] = {
107713,
},
["Изящный солнцесвет"] = {
107714,
},
["Закатный оникс адепта"] = {
107715,
},
["Искусный закатный оникс"] = {
107716,
},
["Закатный оникс воителя"] = {
107717,
},
["Коварный закатный оникс"] = {
107718,
},
["Смертоносный закатный оникс"] = {
107719,
},
["Закатный оникс проворства"] = {
107720,
},
["Броский закатный оникс"] = {
107721,
},
["Тончайший закатный оникс"] = {
107722,
},
["Покрытый письменами закатный оникс"] = {
107723,
},
["Острый закатный оникс"] = {
107724,
},
["Прозрачный закатный оникс"] = {
107725,
},
["Полированный закатный оникс"] = {
107726,
},
["Могущественный закатный оникс"] = {
107727,
},
["Тревожный закатный оникс"] = {
107728,
},
["Затвердевший закатный оникс"] = {
107729,
},
["Глянцевый закатный оникс"] = {
107730,
},
["Мастерский закатный оникс"] = {
107731,
},
["Великолепный закатный оникс"] = {
107732,
},
["Стойкий закатный оникс"] = {
107733,
},
["Тонкий закатный оникс"] = {
107734,
},
["Гибельный закатный оникс"] = {
107735,
},
["Неподатливый закатный оникс"] = {
107736,
},
["Усиленный самородный нефрит"] = {
107737,
},
["Мощный самородный нефрит"] = {
107738,
},
["Зазубренный самородный нефрит"] = {
107739,
},
["Живой самородный нефрит"] = {
107740,
},
["Всевластный самородный нефрит"] = {
107742,
},
["Светозарный самородный нефрит"] = {
107743,
},
["Монарший самородный нефрит"] = {
107744,
},
["Раздробленный самородный нефрит"] = {
107745,
},
["Неизменный самородный нефрит"] = {
107746,
},
["Украденная выпивка"] = {
107747,
},
["Звонкий изначальный алмаз"] = {
107753,
},
["Неограненный изначальный алмаз"] = {
107754,
},
["Горящий изначальный алмаз"] = {
107756,
},
["Разрушительный изначальный алмаз"] = {
107757,
},
["Лучезарный изначальный алмаз"] = {
107758,
},
["Угасающий изначальный алмаз"] = {
107759,
},
["Загадочный изначальный алмаз"] = {
107760,
},
["Ускользнуть"] = {
107761,
},
["Вечный изначальный алмаз"] = {
107762,
},
["Стремительный изначальный алмаз"] = {
107763,
},
["Жалкий изначальный алмаз"] = {
107764,
},
["Бездушный изначальный алмаз"] = {
107765,
},
["Могучий изначальный алмаз"] = {
107766,
},
["Рокочущий изначальный алмаз"] = {
107767,
},
["Оживляющий изначальный алмаз"] = {
107768,
},
["Ashyo's Vision: Summon Ashyo Actor (Vision)"] = {
107771,
},
["Служители Земли: мгновенное убийство"] = {
107772,
107773,
},
["Запустить салют"] = {
107781,
107782,
107790,
111312,
130734,
},
["Summon Ox, Cursed Pools -> Farmlands"] = {
107783,
111798,
},
["Summon Ox Cart, Cursed Pools -> Farmlands"] = {
107784,
},
["Вспышка пламени"] = {
107785,
109871,
109872,
192003,
274022,
274023,
},
["Item - Dragon Soul - Proc - Agi Melee 1H Axe"] = {
107786,
},
["Потоп"] = {
107791,
107792,
107796,
107797,
192617,
192619,
192620,
393115,
407925,
1293792,
1294778,
1294880,
1294921,
},
["Пожар в машинном отделении"] = {
107799,
},
["Проливной дождь"] = {
107801,
},
["Замедляя пески"] = {
107804,
109842,
109844,
},
["Item - Dragon Soul - Proc - Int Versatile Staff"] = {
107805,
},
["Item - Dragon Soul - Proc - Str Melee 2H Sword"] = {
107810,
},
["Призыв игривого лазурного змея"] = {
107811,
},
["Призывание щупальца древних"] = {
107818,
109838,
109840,
},
["Слова ярости"] = {
107821,
109856,
109858,
},
["Item - Dragon Soul - Proc - Agi Ranged Gun"] = {
107822,
},
["Item - Dragon Soul - Proc - Agi Melee Polearm"] = {
107824,
},
["Никто не пройдет!"] = {
107825,
},
["Ashyo's Vision: Force Cast - Summon Yue Actor"] = {
107826,
},
["Взрыв порчи"] = {
107831,
109851,
109854,
203817,
203827,
203828,
207830,
225896,
228053,
},
["Item - Dragon Soul - Proc - Int Hit Dagger"] = {
107832,
},
["See Quest Invis 3 (Demon Creator)"] = {
107834,
},
["Item - Dragon Soul - Proc - Int Spirit Mace 1H"] = {
107836,
},
["Коленопреклоненный Асе"] = {
107838,
},
["See Ashyo Sitting"] = {
107839,
},
["Пылающий дракон"] = {
107842,
},
["Chat Emote Aura"] = {
107843,
},
["Сумеречный предвестник"] = {
107844,
},
["Служанка Хранительницы жизни"] = {
107845,
},
["Земельник-солдат: вытягивание энергии"] = {
107849,
},
["Скряга"] = {
107863,
},
["Волшебная аннигиляция"] = {
107865,
107867,
234728,
245263,
245265,
272927,
272929,
272930,
272931,
},
["Ярость Сумрака"] = {
107872,
},
["Тренированный заклинатель"] = {
107877,
},
["Бесконечная мана"] = {
107880,
245264,
},
["Легкость"] = {
107881,
108159,
1262242,
1262260,
1262634,
},
["Свежесть"] = {
107882,
176097,
335693,
358430,
},
["Проворство"] = {
107883,
107947,
109714,
109715,
126554,
170965,
1302091,
},
["Item - Dragon Soul - Proc - Str Tank Sword"] = {
107895,
},
["Вступить в бой с целью с наивысшей угрозой"] = {
107897,
},
["Демоническая защита"] = {
107900,
245268,
},
["Символ Тьмы"] = {
107906,
107907,
},
["Призвать книжных червей"] = {
107909,
},
["Launch Starting Quest, Monk"] = {
107915,
},
["Launch Starting Quest, Mage"] = {
107916,
},
["Launch Starting Quest, Hunter"] = {
107917,
},
["Волшебная смесь Паня"] = {
107918,
},
["Launch Starting Quest, Priest"] = {
107919,
},
["Launch Starting Quest, Rogue"] = {
107920,
},
["Launch Starting Quest, Shaman"] = {
107921,
},
["Launch Starting Quest, Warrior"] = {
107922,
},
["Просеивание зерна"] = {
107931,
107933,
},
["Телепорт игроков - вход во двор дворца"] = {
107934,
},
["Удар назад"] = {
107936,
},
["Отбрасывание ударом назад"] = {
107937,
},
["Морковная отрыжка"] = {
107943,
107944,
112944,
112945,
112956,
},
["Первичная мощь"] = {
107948,
109791,
109792,
113309,
},
["Титаническая сила"] = {
107949,
107966,
109746,
109747,
109748,
109750,
},
["Li Li Conversation"] = {
107950,
},
["Chen's Resolution: Summon Chen"] = {
107954,
},
["Chen's Resolution: Summon Li Li A"] = {
107955,
},
["The Golden Dream: Initialize"] = {
107957,
},
["The Golden Dream: Play Scene"] = {
107958,
},
["Вызов опустошителя земли"] = {
107959,
},
["Боевой транс"] = {
107960,
109717,
109719,
},
["Item - Dragon Soul Stacking Agility Trinket"] = {
107961,
109718,
109720,
},
["Item - Dragon Soul Stacking Healer Trinket"] = {
107963,
109812,
109814,
},
["The Golden Dream: Outro Transition"] = {
107964,
},
["Item - Dragon Soul Stacking Strength Trinket"] = {
107967,
109749,
109751,
},
["Сверхъестественное уклонение"] = {
107968,
109780,
109782,
},
["Item - Dragon Soul Stacking Dodge Trinket"] = {
107969,
109781,
109783,
},
["Разум воителя"] = {
107970,
109793,
109795,
},
["Item - Dragon Soul Stacking Caster Trinket"] = {
107971,
109794,
109796,
},
["The Golden Dream: Teleport"] = {
107972,
},
["Взрыв Души Дракона"] = {
107973,
},
["Глубокий мрак"] = {
107974,
},
["Телепорт игроков - обзорная площадка Азшары"] = {
107979,
},
["Поиск слабости"] = {
107988,
109742,
109744,
165515,
},
["Солодовый ячмень"] = {
107990,
130787,
},
["Появление конечности - визуальный эффект"] = {
107991,
},
["Вызов опустошителя земли, визуальный эффект"] = {
107996,
},
["Разрывающий вихрь"] = {
107997,
107998,
109752,
109753,
109754,
109755,
147642,
171537,
},
["В последний момент"] = {
108000,
108002,
109822,
109823,
109825,
109826,
},
["Вызов опустошителя, периодический эффект"] = {
108009,
},
["Тяжелое пушечное ядро"] = {
108010,
},
["Ярость зверя"] = {
108011,
109861,
109864,
},
["Вызов опустошителя земли, периодический эффект (косметический)"] = {
108012,
110160,
},
["Вызов опустошителя земли, косметический эффект"] = {
108013,
110161,
},
["Звериная ярость"] = {
108016,
109860,
109863,
},
["East Temple Arrival: Teleport Player"] = {
108018,
},
["Косметический эффект: детонация"] = {
108024,
108054,
108062,
},
["Оплот драконов"] = {
108035,
},
["Разрушительный рев"] = {
108044,
160838,
160845,
160847,
160848,
160850,
465881,
},
["Slow Fall B"] = {
108052,
},
["Убрать оружие"] = {
108055,
108056,
108057,
108058,
108059,
108060,
108061,
},
["Chen's Resolution: Summon Li Li B"] = {
108070,
},
["Chen's Resolution: Summon Mudmug"] = {
108071,
},
["Трансформация в фею"] = {
108074,
},
["Boss Emote - Jade Serpent 01"] = {
108083,
},
["Boss Emote - Jade Serpent 02"] = {
108084,
},
["Boss Emote - Jade Serpent 03"] = {
108085,
},
["Boss Emote - Jade Serpent 04"] = {
108086,
},
["Boss Emote - Jade Serpent 05"] = {
108087,
},
["Boss Emote - Jade Serpent 06"] = {
108088,
},
["Луч сумеречного портала"] = {
108096,
},
["Summon Rope Climber"] = {
108097,
},
["Summon Rope Rappel"] = {
108098,
},
["Boss Emote - Jade Serpent 07"] = {
108100,
},
["Force Cast Rope Channel"] = {
108104,
},
["Поливка сочного зеленого шпината"] = {
108106,
},
["Поливка огромной моркови"] = {
108108,
},
["Поливка капусты"] = {
108109,
},
["Поливка сахарной свеклы"] = {
108110,
},
["Поливка крупных дыней"] = {
108111,
},
["Поливка крупного чеснока"] = {
108112,
},
["Поливка краснолистового салата-латука"] = {
108114,
},
["Enchant Weapon - Ninja (TEST VERSION)"] = {
108115,
},
["Лейка"] = {
108123,
159431,
282241,
282420,
282423,
291403,
291405,
347910,
1303847,
},
["Разложение Скверны: исцеляющая аура"] = {
108124,
},
["Удар колосса"] = {
108126,
164491,
167105,
169587,
191100,
208086,
316411,
331288,
},
["Пандаренский язык - нейтральный"] = {
108127,
},
["Всплеск Скверны"] = {
108128,
184740,
184835,
186407,
211081,
239754,
239755,
239761,
239762,
239788,
239789,
239791,
239792,
239793,
239794,
241339,
242496,
246655,
246663,
246676,
249968,
249969,
249970,
250910,
},
["Поливка растений"] = {
108129,
},
["Пандаренский язык - Альянс"] = {
108130,
},
["Пандаренский язык - Орда"] = {
108131,
},
["Fire Crash Cover"] = {
108149,
},
["Fire Crash Invis"] = {
108150,
},
["Fire Crash Kick"] = {
108152,
},
["Cancel Fire Crash Phase Shift"] = {
108153,
},
["Cosmetic - Stand, 40%"] = {
108155,
},
["Неприятный шлепок"] = {
108156,
},
["Взять сорняк"] = {
108157,
},
["Weed War: Summon Nasty Weed 1"] = {
108158,
},
["Оберег Времени"] = {
108160,
},
["Оберег земли"] = {
108161,
},
["Оберег магии"] = {
108162,
},
["Оберег жизни"] = {
108163,
},
["Оберег снов"] = {
108164,
},
["Залп Сумрака"] = {
108172,
},
["Природное исцеление"] = {
108174,
461703,
},
["Cheer Up, Yi-Mo: Push"] = {
108175,
},
["Weed War: Summon Nasty Weed 2"] = {
108176,
},
["Weed War: Summon Nasty Weed 3"] = {
108177,
},
["Cheer Up, Yi-Mo: Roll Trigger"] = {
108178,
},
["Weed War: Summon Nasty Weed 4"] = {
108179,
},
["Подчинение Сумраку"] = {
108183,
},
["Weed War: Summon Ugly Weed 1"] = {
108184,
},
["Weed War: Summon Ugly Weed 2"] = {
108185,
},
["Weed War: Summon Ugly Weed 3"] = {
108186,
},
["Weed War: Summon Ugly Weed 4"] = {
108187,
},
["Weed War: Summon Tiny Weed 1"] = {
108188,
108205,
},
["Weed War: Summon Tiny Weed 2"] = {
108189,
},
["Weed War: Summon Tiny Weed 3"] = {
108191,
},
["Weed War: Summon Tiny Weed 4"] = {
108192,
},
["Смертельное поглощение"] = {
108196,
116783,
},
["Наступить на сорняк"] = {
108197,
},
["Хватка Кровожада"] = {
108199,
114869,
146599,
374050,
397268,
397269,
397270,
},
["Телепорт - к основанию Храма Драконьего Покоя"] = {
108202,
},
["Телепорт доступен - визуальный эффект"] = {
108203,
},
["Захват языком"] = {
108206,
},
["Anim Replacement - Walk to Whirlwind"] = {
108207,
},
["Теневая концентрация"] = {
108209,
112942,
187665,
},
["Болевые приемы"] = {
108210,
112947,
},
["Грязные приемы"] = {
108216,
},
["Война с сорняками"] = {
108219,
114494,
},
["Телепорт недоступен - визуальный эффект"] = {
108227,
},
["Газовая бомба \"Травомор\""] = {
108229,
108237,
},
["Summon Facing Check"] = {
108231,
},
["Sha Sky"] = {
108232,
124350,
124355,
135689,
},
["Поговорить с грустной пандой"] = {
108234,
},
["Ride Demon Creator - Seat 2"] = {
108236,
},
["Зарядка Души Дракона"] = {
108242,
108243,
108471,
108472,
108473,
108833,
108836,
108837,
108838,
},
["Weed War: Summon Gas Bomb"] = {
108244,
},
["Кружащийся удар"] = {
108262,
360875,
},
["Телепорт - на корабль"] = {
108263,
},
["Услада датамайнера"] = {
108267,
},
["Синяя расцветка"] = {
108268,
},
["Тотем каменной преграды"] = {
108270,
},
["Тотем ветроступа"] = {
108273,
114896,
},
["Summon Sha Haunt"] = {
108277,
},
["Тотем целительного прилива"] = {
108280,
127945,
143474,
145558,
146722,
146753,
270497,
343205,
},
["Наставления предков"] = {
108281,
114911,
291508,
305138,
305140,
},
["Эхо стихий"] = {
108283,
333919,
},
["Стойкость тотемов"] = {
108284,
},
["Возвращение тотемов"] = {
108285,
383256,
},
["Проецирование тотемов"] = {
108287,
},
["Сердце дикой природы"] = {
108291,
108292,
108293,
108294,
1261867,
1261868,
1261870,
1261872,
},
["Инстинкт убийцы"] = {
108299,
272369,
273887,
372555,
372556,
454625,
1310253,
},
["Phase Normal + Dungeon Encounter 2"] = {
108338,
},
["Mina Mudclaw Guardian Aura"] = {
108399,
},
["Seeing Orange: Summon Mina"] = {
108404,
},
["Темный пакт"] = {
108416,
151327,
200816,
441741,
441744,
441745,
1297684,
1297686,
},
["Lavaburst Trigger"] = {
108437,
},
["Бросить морковь"] = {
108444,
286684,
409408,
429970,
},
["Шелк-сырец"] = {
108448,
},
["Одиночный телепорт - к Водовороту"] = {
108449,
110658,
},
["Сильно бросить морковь"] = {
108458,
},
["Сокрушающий наскок"] = {
108474,
108479,
202910,
202934,
211953,
211957,
211964,
257662,
257679,
257688,
263043,
263046,
284719,
284725,
284730,
447139,
447141,
447145,
},
["Crushing Leap Visual"] = {
108481,
},
["Аггро - Храм Драконьего Покоя"] = {
108488,
},
["Зарядка"] = {
108490,
108491,
108492,
108493,
108494,
114578,
114579,
114589,
183365,
183367,
214670,
218420,
218430,
232309,
232866,
251137,
252171,
253865,
293423,
293462,
293472,
297318,
300978,
306969,
306972,
350637,
361570,
363154,
365637,
401364,
1215100,
},
["Бронзовый - возглас 1"] = {
108496,
},
["Тестовый игровой мир - телепорт к бою"] = {
108498,
108500,
},
["Гримуар служения"] = {
108501,
216187,
},
["Гримуар жертвоприношения"] = {
108503,
159024,
196099,
196100,
},
["Изрыгание шелка"] = {
108504,
},
["Бронзовый - возглас 2"] = {
108513,
},
["Бронзовый - возглас 3"] = {
108514,
},
["Бронзовый - возглас 4"] = {
108515,
},
["Прыжок в точку назначения"] = {
108516,
},
["Прыжок в точку назначения - форсированный"] = {
108517,
},
["Заряженная Душа Дракона"] = {
108530,
108531,
},
["Защитная ракета Храма Драконьего Покоя"] = {
108536,
},
["Кормление личинки шелкопряда"] = {
108554,
},
["Голова Грязной Кружки"] = {
108564,
},
["Украденная пушка для запуска фейерверков"] = {
108565,
127932,
},
["Sad Panda Town Weather - Light"] = {
108577,
},
["Поездка на драконе"] = {
108582,
149852,
149885,
210463,
},
["Force Summoner to Ride Vehicle"] = {
108583,
165986,
183066,
183432,
184069,
213505,
240481,
258827,
302158,
},
["Призыв дракона"] = {
108584,
108650,
108651,
149175,
149176,
212233,
212235,
262402,
316728,
319269,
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
["Cross Rocks to Pool of Reflection Credit"] = {
108590,
},
["Оскверняющий паразит"] = {
108597,
108601,
108649,
},
["Косметический эффект - полет"] = {
108599,
},
["Sad Panda Roll Effect"] = {
108607,
},
["Косметический эффект: шаг сквозь тень - визуальный эффект"] = {
108611,
108614,
},
["Изера: драконий луч души (положительный)"] = {
108615,
},
["Соридорми: драконий луч души (положительный)"] = {
108616,
},
["Ox Cart Rope Left"] = {
108627,
108877,
111809,
115269,
120795,
},
["Уменьшение средства передвижения"] = {
108628,
108641,
},
["Косметический фиолетовый луч лунного света"] = {
108642,
},
["Выдергивание тесьмы"] = {
108689,
},
["Ox Cart Rope Right"] = {
108691,
108878,
111810,
115270,
120801,
},
["Ox Cart Hay Bales"] = {
108692,
},
["Balance Pole Visual, Short"] = {
108696,
},
["Balance Pole Exit Me Aura"] = {
108697,
},
["Balance Pole Ejection"] = {
108698,
},
["Создать мерцающий лотос"] = {
108700,
},
["Луч души злого дракона (Смертокрыл)"] = {
108759,
},
["Прыжок сияния"] = {
108764,
108774,
},
["Извращено временем: косметический эффект"] = {
108780,
},
["Искажение временем"] = {
108781,
},
["Summon Stack of Reeds"] = {
108786,
},
["Месть паразита"] = {
108787,
},
["Метание бочки"] = {
108793,
108810,
109567,
},
["Извержение черной крови"] = {
108794,
108799,
},
["Jojo Headbash, Stack of Reeds Impact"] = {
108798,
},
["Разбить бочку"] = {
108800,
108803,
108816,
284268,
},
["Щит из шелка"] = {
108801,
},
["Dummy Nuke Unit String ID"] = {
108802,
},
["Призыв Йо-Йо Железной Брови"] = {
108808,
108830,
108845,
108857,
},
["Луч души злого дракона (древний бог)"] = {
108809,
},
["Освобождение истребителя мотыльков"] = {
108811,
},
["Нестабильная порча"] = {
108813,
214204,
214216,
214220,
214227,
214230,
214231,
312595,
429493,
429499,
1302756,
1302757,
1302761,
1314090,
1314091,
1314092,
1314093,
1315798,
},
["Призвать злобного шелкопряда"] = {
108815,
},
["Разбивание бочки"] = {
108817,
121975,
449127,
},
["Слезы Пандарии"] = {
108818,
},
["В бочку!"] = {
108825,
},
["Взрыв луча души злого дракона (древний бог)"] = {
108826,
},
["Summon Stack of Planks"] = {
108827,
},
["Jojo Headbash, Stack of Planks Impact"] = {
108831,
},
["Плавучая льдина"] = {
108839,
1246982,
1246984,
},
["Эффект образа Тиригосы"] = {
108841,
},
["Jojo Headbash, Stack of Blocks Impact"] = {
108846,
},
["Summon Stack of Blocks"] = {
108847,
},
["Sleep (Hozu)"] = {
108848,
},
["Taxi - Stair of Destiny to Thrallmar"] = {
108849,
},
["Смертокрыл: удар"] = {
108850,
},
["Summon Tiger Stand"] = {
108858,
},
["Бросить мантру"] = {
108863,
},
["Призвать мантру"] = {
108865,
},
["Громоподобный удар"] = {
108866,
387748,
},
["Вступление: Тиригоса"] = {
108867,
},
["Выход за грань"] = {
108868,
},
["Пруд с лягушками"] = {
108870,
},
["Призвать Чэня Буйного Портера"] = {
108871,
109483,
109507,
122969,
122974,
123010,
123066,
},
["Призвать Ли Ли"] = {
108872,
109484,
109508,
110414,
198322,
211890,
},
["Призвать Грязную Кружку"] = {
108873,
109485,
109509,
110431,
111635,
111707,
111708,
111710,
111711,
115466,
},
["Ox Cart Invisibility"] = {
108887,
},
["Cancel Ox Cart Invisibility"] = {
108888,
},
["Призвать Мудрого Асе"] = {
108889,
},
["Призвать Кана Ежевичного Посоха"] = {
108890,
110110,
110111,
111678,
111681,
},
["Призвать Кен-Кена"] = {
108891,
},
["Призвать Линь Мягкую Лапу"] = {
108892,
},
["Выбор фракции для пандарена"] = {
108897,
},
["Heal Shen-zin Su Credit"] = {
108898,
},
["Посох мастера Шан Си"] = {
108900,
126160,
126161,
},
["Последний удар колокола"] = {
108905,
108913,
},
["Generic Guardian Aura"] = {
108907,
132021,
},
["Начать схватку"] = {
108919,
113212,
113213,
113216,
113219,
113224,
113227,
113228,
},
["Завершить схватку"] = {
108923,
113246,
213414,
},
["Вызов проекции Тиригосы"] = {
108924,
},
["Teleporter Trigger"] = {
108925,
},
["Blackout into Healed Phase"] = {
108926,
},
["Blackout into Healed Phase Timer Aura"] = {
108927,
},
["Телепорт - Аркурион мертв"] = {
108928,
},
["Телепорт - Азира мертва"] = {
108929,
},
["Телепорт - Бенедикт"] = {
108930,
},
["Summon Ox, Skyfire Crash > Temple"] = {
108932,
},
["Summon Ox Cart, Skyfire Crash > Temple"] = {
108933,
},
["Летящий к земле ястреб"] = {
108935,
108955,
108971,
},
["Удар сквозь тень"] = {
108936,
108943,
108944,
},
["Слоненок купается"] = {
108937,
108938,
},
["Арена ярмарки Новолуния"] = {
108941,
},
["Божественный оплот"] = {
108945,
114214,
114216,
},
["Нога ярости"] = {
108957,
108958,
},
["Взлом и проникновение"] = {
108969,
},
["Вызов щупальца (косметический)"] = {
108970,
},
["Уровень экипировки изменен (Только тестовые игровые миры)"] = {
108972,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
