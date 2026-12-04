local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Garrison - Attack - Boss Intro Sound - Breakers"] = {
165789,
},
["Garrison - Attack - Boss Intro Sound - minions -  Breakers"] = {
165790,
},
["Commune with the Void"] = {
165791,
1248050,
1248055,
1248060,
1262475,
1263376,
1263378,
},
["Void Missile"] = {
165792,
165793,
275584,
307268,
1242161,
1242387,
},
["Char Ritual"] = {
165795,
},
["Into the Fray"] = {
165796,
202602,
202603,
288281,
288524,
},
["Give Ritual Participant Quest Credit"] = {
165799,
},
["Telaari Talbuk"] = {
165803,
},
["Warmaster's Firestick"] = {
165804,
},
["Summon Beatface"] = {
165805,
172365,
172380,
},
["Void Storm"] = {
165806,
165812,
165815,
165818,
167039,
167040,
171689,
171714,
244922,
244925,
244928,
260226,
260229,
260509,
260524,
260525,
286294,
286301,
316011,
316013,
316014,
316016,
426806,
426819,
427353,
427354,
1263532,
1265030,
},
["Upgrade Weapon"] = {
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
["Incinerator"] = {
165813,
165823,
165829,
464149,
464163,
464164,
464165,
467802,
467811,
467817,
467821,
467822,
1221385,
},
["Unholy Veil"] = {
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
["Upgrade Armor"] = {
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
225158,
225160,
225161,
239242,
239245,
239246,
239247,
239248,
},
["Penetrating Vines"] = {
165839,
},
["Item - Attacks Proc Versatility"] = {
165840,
},
["Vengeance of Earth"] = {
165843,
},
["Gladiator's Distinction"] = {
165844,
181201,
344883,
365043,
396081,
1307761,
1317188,
},
["Enveloping Night"] = {
165846,
165876,
},
["Voidbolt"] = {
165847,
214771,
262802,
439553,
470219,
1245175,
1283530,
},
["Gasp"] = {
165851,
169714,
217745,
},
["Spell of Wind Binding"] = {
165859,
},
["Ready for Raiding"] = {
165860,
},
["Turog Area Trigger"] = {
165861,
},
["Arena Preview"] = {
165862,
},
["Summon Dionor"] = {
165863,
},
["Swept Away"] = {
165865,
165868,
},
["Break Bridge"] = {
165867,
},
["Void Vacuum"] = {
165871,
},
["Choose Companion To Summon"] = {
165872,
},
["Load"] = {
165873,
1214013,
1214027,
},
["Void Bolt Volley"] = {
165874,
165875,
269282,
303627,
309812,
311046,
311576,
314149,
314763,
314771,
315916,
317507,
463104,
1239448,
1239451,
1240722,
1240735,
},
["Abandon \"Flame On\""] = {
165882,
},
["Summon - Alliance Marine 001"] = {
165883,
},
["Infernova"] = {
165884,
},
["Item - Paladin WoD PvP Retribution 2P Bonus"] = {
165886,
},
["Righteous Determination"] = {
165889,
},
["Summon - Alliance Marine 002"] = {
165890,
},
["Summon - Alliance Marine 003"] = {
165891,
},
["Shimmershroom Aura"] = {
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
["Highmaul Hardiness"] = {
165898,
},
["Primal Life"] = {
165899,
},
["Cover of Elune"] = {
165900,
},
["Brutality"] = {
165901,
188010,
198114,
1292193,
},
["Item - Paladin WoD PvP Protection 2P Bonus"] = {
165905,
},
["Earthrending Slam"] = {
165907,
},
["Earthshattering Slam"] = {
165908,
},
["Carrying Container"] = {
165913,
},
["Toss Crate"] = {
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
["Shinri's Aura"] = {
165916,
},
["Magnify... Enhance"] = {
165918,
},
["I Saw Solis"] = {
165919,
},
["Remove Powerup Bunny (forward cone)"] = {
165928,
},
["Sporesplosion"] = {
165929,
173737,
427710,
441502,
441504,
445910,
1217589,
1280006,
},
["Learn Garrison Specialization: Mining Carts"] = {
165930,
},
["Test Camera Shake Spell 1"] = {
165931,
},
["Goblin Rocket"] = {
165932,
},
["Earthdevastating Slam"] = {
165934,
165935,
166174,
166175,
},
["Goblin Rocket Landing"] = {
165936,
},
["Test Camera Shake Spell"] = {
165937,
165938,
},
["Powerup Visual - Fork - Beams (garrison)"] = {
165940,
},
["Powerup Visual - Fork - Find Valid Fork Targets (garrison), parent"] = {
165941,
},
["Arm"] = {
165943,
165946,
171934,
},
["Powerup Visual - Fork (garrison)"] = {
165948,
178732,
178733,
},
["Deep Roots"] = {
165950,
206852,
233755,
287610,
},
["Cancel Deep Roots"] = {
165953,
},
["Activating Goblin Rocket"] = {
165955,
},
["Jump to Powerup (Get Target) - Fork, Long, (garrison)"] = {
165958,
},
["Item - Warlock WoD PvP Demonology 4P Bonus"] = {
165967,
},
["Demonic Fury"] = {
165968,
176777,
176780,
176782,
234397,
234398,
},
["Event - AO - PRIMITIVE - Jump to Powerup  (garrison) cooldown"] = {
165969,
},
["Item - Warlock WoD PvP Destruction 4P Bonus"] = {
165970,
189209,
},
["Telekinetic Throw"] = {
165971,
},
["Goblin Ghostbuster Beam"] = {
165972,
},
["Magical Flying Cat"] = {
165974,
},
["Morgak's Overwatch Portal to Start"] = {
165975,
},
["Item - Mage WoD PvP Fire 2P Bonus"] = {
165977,
},
["Telekinetic Crush"] = {
165978,
},
["Kimzee's Flying Machine"] = {
165982,
166065,
},
["Ride Flying Machine"] = {
165984,
183067,
},
["Powerup - Area Trigger - Generic - OnSpawn (garrison)"] = {
165987,
},
["Destroy Spore"] = {
165989,
165990,
},
["Trail of Flame Visual (Large)"] = {
165991,
},
["Cancel Trail of Flame Visual"] = {
165993,
},
["Item - Rogue WoD PvP 2P Bonus"] = {
165995,
},
["Ogre Rune Circle"] = {
165998,
},
["Spectral Speed"] = {
165999,
},
["Telekinetic Orb"] = {
166000,
166069,
},
["Item - Hunter WoD PvP 2P Bonus"] = {
166005,
},
["Tunnel Vision"] = {
166007,
},
["Morgak's Overwatch Portal to End"] = {
166011,
},
["Item - Hunter WoD PvP Survival 4P Bonus"] = {
166012,
},
["Burning Mitts"] = {
166013,
},
["Sleeping"] = {
166014,
169479,
204765,
207221,
258336,
265229,
274520,
284190,
307464,
370501,
421213,
422429,
427307,
429729,
451743,
452305,
462833,
1223892,
1270851,
1292086,
1292092,
},
["Mulched"] = {
166019,
},
["Item - Death Knight WoD PvP 2P Bonus"] = {
166020,
},
["Morbid Strike"] = {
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
["Void Glow"] = {
166027,
},
["Repair Item"] = {
166030,
166153,
166156,
166460,
166481,
166487,
166507,
166509,
166513,
166520,
166526,
166529,
166531,
166574,
166578,
166582,
166586,
166589,
166593,
166599,
166600,
166606,
166611,
166619,
166739,
166744,
166764,
166770,
166788,
166796,
166800,
166801,
166900,
166905,
166909,
166915,
166980,
166985,
167089,
167096,
},
["Crush!"] = {
166031,
},
["Shatter Ground Visuals"] = {
166042,
},
["Garrison - Construct - Power Up Control Visual"] = {
166043,
},
["Treasure Map: Shadowmoon Valley"] = {
166046,
170681,
},
["Treasure Map: Gorgrond"] = {
166047,
170682,
},
["Treasure Map: Talador"] = {
166048,
170683,
},
["Treasure Map: Spires of Arak"] = {
166049,
170684,
},
["Treasure Map: Nagrand"] = {
166050,
170685,
},
["Treasure Map: Tanaan Jungle"] = {
166051,
},
["Ride Vehicle (garrison toy)"] = {
166052,
},
["Jump From Plane"] = {
166053,
},
["Follower: Goldmane the Skinner"] = {
166054,
},
["Moss Filler"] = {
166055,
},
["Item - Death Knight WoD PvP Frost 4P Bonus"] = {
166056,
},
["Rocket Assisted Launch"] = {
166058,
},
["Summon Maraad (Blasted Lands Boss Fight)"] = {
166059,
},
["Item - Death Knight WoD PvP Unholy 4P Bonus"] = {
166061,
},
["Death Dealer"] = {
166062,
387223,
387235,
408376,
},
["Item - Shaman WoD PvP Restoration 4P Bonus"] = {
166063,
},
["Rivett Ride Vehicle"] = {
166064,
},
["Paintbrush"] = {
166067,
294174,
},
["Kimzee's Flying Machine - Rivett"] = {
166068,
},
["Elekk Plushie"] = {
166071,
168849,
},
["Summon Away Team"] = {
166072,
},
["Summon Away Team (Reverse Cast)"] = {
166073,
},
["Placing Beacon"] = {
166074,
1259434,
},
["Activating Glider"] = {
166083,
166091,
},
["Blazing Whirl"] = {
166085,
396856,
},
["Vengeance of Storm"] = {
166087,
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
["Ancestral Focus"] = {
166100,
},
["Cromaug Dead - General Trigger 10"] = {
166101,
},
["A- Check if Viziers Dead (Cromaug)"] = {
166102,
166119,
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
263113,
287602,
287612,
},
["Follower: Artificer Romuul"] = {
166111,
},
["Powerup Visual - Fork - Beams (garrison), While Moving"] = {
166112,
},
["Follower: Fiona"] = {
166113,
},
["Powerup Visual - Fork - (garrison), Track State, NOT moving"] = {
166115,
},
["Follower: Gidwin Goldbraids"] = {
166116,
},
["Follower: Tarenar Sunstrike"] = {
166117,
},
["Cosmetic - Fiery Explosion + Nova"] = {
166124,
},
["Empower Spawning Pool"] = {
166125,
},
["Follower: Roona"] = {
166126,
},
["Follower: Shelly Hamby"] = {
166127,
},
["Holding Ball"] = {
166129,
376312,
377111,
396319,
},
["Follower: Apprentice Artificer Andren"] = {
166130,
},
["Knockthrough"] = {
166131,
166132,
},
["Cosmetic - Knockdown"] = {
166134,
166447,
},
["Follower: Rangari Chel"] = {
166135,
},
["Follower: Vindicator Onaala"] = {
166136,
},
["Ancient Pearltusk"] = {
166137,
},
["Blinding Radiance"] = {
166138,
166139,
166140,
309398,
316996,
316997,
},
["Follower: Rulkan"] = {
166141,
},
["Interact Spell (Freeing)"] = {
166144,
},
["Toss Relic"] = {
166145,
354616,
354620,
354637,
354694,
354695,
354701,
},
["Char the Burning"] = {
166146,
},
["Butcher"] = {
166147,
200554,
474002,
474003,
},
["The Butcher"] = {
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
["Follower: Abatha, the Alchemist"] = {
166167,
},
["Power Conduit Hangover"] = {
166169,
},
["Balance"] = {
166176,
169482,
200576,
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
["Shield Blocking"] = {
166177,
},
["Vengeance of Light"] = {
166184,
},
["Ritual of Binding: Play Scene - Into the Underpale"] = {
166190,
},
["Reshad Illusion"] = {
166203,
},
["Ogron Boulders"] = {
166206,
166208,
166209,
},
["Shatter Illusion"] = {
166211,
166212,
},
["Free Prisoner"] = {
166213,
166214,
167022,
167023,
172630,
197448,
197449,
211429,
236504,
240591,
241438,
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
["Disrupt the Bloodmaul"] = {
166220,
166222,
},
["Enhanced Weapons"] = {
166221,
195777,
},
["Boar's Rush"] = {
166224,
166225,
166226,
166288,
239772,
239773,
239774,
239776,
},
["Botani Channeling"] = {
166228,
},
["Botani Sun"] = {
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
["Personal Phase"] = {
166243,
166254,
166256,
275195,
275198,
283674,
283694,
284681,
290300,
331052,
348194,
},
["Carry Relic"] = {
166244,
},
["Remove Personal Phase"] = {
166245,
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
["Abandon Roona"] = {
166248,
},
["Carry Relic Bunny"] = {
166249,
},
["Soulgrinder Portal"] = {
166250,
},
["Spiritbinding"] = {
166253,
},
["Wave Event Killed"] = {
166257,
},
["Send Event - Inn Greeting"] = {
166287,
194624,
},
["Rabid Bite"] = {
166290,
174896,
328273,
372557,
383452,
394287,
1251539,
},
["Ice Stone"] = {
166295,
166301,
},
["Summon Adherent Blacktalon"] = {
166297,
},
["Cancel All Targeting Auras"] = {
166299,
},
["Gleaming Wing"] = {
166300,
},
["Killing Time"] = {
166302,
},
["Brilliant Edge"] = {
166303,
166311,
166312,
166327,
166332,
166344,
166345,
},
["Ecto Breath Summon"] = {
166307,
},
["Ectoplasm Spew"] = {
166308,
166309,
},
["Void Lurker"] = {
166310,
408063,
},
["Talents Unlocked"] = {
166315,
},
["Morph Powerup: Fork (garrison)"] = {
166316,
},
["Powerup Visual - Fork - (garrison), Track Stage, moving"] = {
166318,
},
["Under Portal Credit"] = {
166319,
},
["Soulgrinder Missile"] = {
166320,
166321,
},
["Learn Garrison Specialization: Rock Crusher"] = {
166323,
},
["Soulgrinder State"] = {
166325,
},
["[INTERNAL] - Destroy Toxin Barrel"] = {
166326,
},
["Search"] = {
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
["Spawn Waves"] = {
166333,
},
["Free Gul'dan Credit"] = {
166334,
},
["Trigger Cho'gall"] = {
166337,
},
["Thunder Zone"] = {
166340,
166341,
166346,
},
["Set Off Mana Bombs Credit"] = {
166343,
},
["Bloodletting Bite"] = {
166347,
166348,
330443,
330445,
},
["Garrison - Attack - Make Sergeant Ignore Combat"] = {
166349,
},
["Scouting Ahead"] = {
166350,
},
["Garrison - Attack - Force Cast Make Sergeant Ignore Combat"] = {
166351,
},
["Soulstealer"] = {
166353,
214934,
},
["Powertap"] = {
166355,
},
["Crystalfire Spellstaff"] = {
166356,
},
["Ogreblood"] = {
166357,
},
["Quest Credit - Start Ritual [INTERNAL ONLY]"] = {
166358,
},
["Etched-Blade Warstaff"] = {
166359,
},
["Quest Credit - Finish Ritual [INTERNAL ONLY]"] = {
166360,
},
["Goren Burrow Visual"] = {
166362,
},
["Shadowtome"] = {
166363,
},
["Summon Khaano At Dead Heart"] = {
166365,
173161,
175849,
},
["Weapon Crystal"] = {
166366,
},
["Greater Weapon Crystal"] = {
166367,
},
["Grimrail Supplies"] = {
166368,
166370,
},
["Summon Khaano to Finale"] = {
166383,
171553,
},
["Phase Transition Pet Saver"] = {
166384,
},
["Loot Bee Hive"] = {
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
["Burying the Dead"] = {
166394,
},
["Wave Event: Summon Reshad"] = {
166395,
},
["Arcane Blitz"] = {
166397,
166398,
166399,
166404,
197797,
200248,
219536,
235833,
236704,
241069,
1219700,
},
["Bursting Flames"] = {
166400,
},
["Dark Portal: Power Spires S"] = {
166402,
},
["Burning Radiance"] = {
166403,
166405,
1277557,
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
["Khadgar Conversation"] = {
166416,
},
["Grommash Conversation"] = {
166417,
},
["Empower Fortified"] = {
166418,
},
["Rune"] = {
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
["Toxic Strike"] = {
166421,
166428,
175465,
282069,
284737,
},
["BIC Dummy Effect 1"] = {
166423,
},
["Sound -  Loose File Test zZ-TEST ONLY-Zz"] = {
166424,
},
["Fortification Rune Active"] = {
166429,
},
["Inscribed Crystal"] = {
166430,
},
["Advert (Horde)"] = {
166431,
},
["Volatile Crystal"] = {
166432,
},
["Debug - Garrison - Push Need , Fras' Need"] = {
166433,
},
["Twisting Spear"] = {
166436,
166440,
},
["Cancel No NPC Damage Below 45-90%"] = {
166438,
166439,
},
["Fallen Crusader"] = {
166441,
333117,
},
["Suppression Relic"] = {
166444,
},
["Crippling Arrow"] = {
166449,
},
["Summon Taxi Raven Mother - Master"] = {
166450,
},
["Gul'dan's Souls Visual"] = {
166453,
},
["Summon Faerie Dragon Flight to Outpost"] = {
166454,
},
["Syth's Secret: Summon Reshad"] = {
166455,
},
["Storm of Doubt"] = {
166456,
166458,
},
["Weapontrail - Warrior - Fury"] = {
166457,
},
["Configuring"] = {
166459,
166470,
},
["Bloom of Malevolence"] = {
166461,
166462,
},
["Corrupted Spray"] = {
166463,
},
["Parasitic Evolution: Fire"] = {
166467,
},
["Parasitic Evolution: Frost"] = {
166468,
},
["Parasitic Evolution: Arcane"] = {
166469,
},
["Return to Ravenspeaker Camp"] = {
166471,
},
["Summon Hateful Animate"] = {
166472,
},
["Thought Chrysalis"] = {
166474,
},
["Fire Affinity"] = {
166475,
},
["Frost Affinity"] = {
166476,
},
["Unleashed Torment"] = {
166478,
183788,
183804,
183806,
185008,
344913,
344914,
},
["Ug'lok's Ice Tomb"] = {
166480,
178346,
},
["Nullification Rune Empowered"] = {
166482,
},
["5X Alliance 02 Currency Turn-in"] = {
166483,
},
["Echo Hunters: Summon Reshad"] = {
166486,
},
["Launch Rocket"] = {
166494,
273417,
286298,
293998,
294011,
294012,
294013,
294014,
294069,
396182,
},
["Terrifying Presence"] = {
166495,
166496,
307282,
307284,
307588,
307613,
307615,
313273,
399061,
},
["Fel Aura"] = {
166497,
231284,
},
["Cancel Follower Auras"] = {
166876,
},
["Flag Tracking Quest - Enavra Varandi"] = {
166501,
},
["Cosmetic Ogre Sword"] = {
166506,
},
["Issuing Challenge"] = {
166508,
},
["To the Quarry!"] = {
166511,
169259,
},
["To the Stadium!"] = {
166512,
169258,
},
["Deliver Peace Offering"] = {
166515,
},
["A Gathering of Shadows: Summon Reshad"] = {
166521,
},
["Shredding Vines"] = {
166522,
170025,
361589,
},
["A Gathering of Shadows: Summon Percy"] = {
166527,
},
["Ruptured Earth"] = {
166530,
166533,
166534,
166535,
172078,
196553,
407015,
407086,
422583,
1237858,
},
["Toasted Roach Crunchies"] = {
166532,
166684,
},
["Rat Skewers"] = {
166536,
},
["Cart (Alliance)"] = {
166537,
},
["Cart (Horde)"] = {
166538,
},
["Fel Prison"] = {
166539,
180415,
180418,
181288,
182994,
183017,
184955,
185153,
185185,
185223,
204605,
204607,
204608,
204631,
226405,
241398,
},
["Charred Boar Chops"] = {
166540,
166687,
},
["Garrison - Push Advert - Narrative - Guard Gather"] = {
166541,
},
["Shrapnel Cannon"] = {
166543,
166545,
166595,
},
["Farsight"] = {
166546,
166846,
166847,
166848,
},
["A Gathering of Shadows: Summon Iskar"] = {
166548,
},
["Abandon Battle of the Spires"] = {
166549,
},
["Flip Card"] = {
166550,
},
["A Gathering of Shadows: Summon Raastok"] = {
166552,
},
["A Gathering of Shadows: Summon Kura"] = {
166553,
},
["Cannibalize Loop"] = {
166556,
},
["Locking On!"] = {
166559,
166561,
293480,
293599,
},
["Leeroy Jenkins w/ Devout Shoulders"] = {
166563,
},
["Slag Blast"] = {
166565,
166570,
166571,
167370,
},
["Summon Enavra Boss"] = {
166575,
},
["Enavra Summon Cosmetics"] = {
166576,
},
["Summon Ravenspeaker Acolyte"] = {
166577,
168216,
168249,
},
["Carrying Empowered Ore"] = {
166579,
},
["Ride Summoner's Vehicle"] = {
166581,
168344,
},
["Deadly Calm"] = {
166587,
262228,
314522,
},
["Vindicator's Armor Polish Kit"] = {
166592,
},
["Serrated Leaves"] = {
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
["Forceful Winds"] = {
166603,
262647,
262652,
},
["Whirl of Thorns"] = {
166605,
},
["Rabid"] = {
166607,
202476,
204581,
204582,
256085,
},
["Pet Active"] = {
166615,
},
["Vile Spray"] = {
166620,
},
["Magma Channeling"] = {
166622,
166816,
},
["Amateur Soldier"] = {
166626,
},
["Poisonous Bile"] = {
166629,
},
["Echo Hunters: Summon Percy"] = {
166630,
},
["Ablative Impact Shield"] = {
166634,
},
["Item - Druid T17 Feral 4P Bonus Proc Driver"] = {
166639,
},
["The Fate of Shadowmoon"] = {
166644,
},
["Garrison - Attack - Terrified Townie1 - Current Target"] = {
166645,
},
["Wave Event: Summon Percy"] = {
166647,
},
["Bloodmaul Cache"] = {
166648,
},
["Demonic Bulwark"] = {
166650,
},
["Garrison - Terrified NPC"] = {
166651,
},
["Destroying Crystal"] = {
166653,
167628,
},
["Garrison - Terrified NPC, Post"] = {
166654,
},
["Flying Rocks"] = {
166656,
166667,
},
["Syth's Secret: Summon Percy"] = {
166657,
},
["Ropey Vines"] = {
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
["Card of Omens"] = {
166669,
},
["The Others: Arbiter Khan Gossip Kill Credit"] = {
166671,
},
["Socrethar Transform"] = {
166672,
},
["1H Melee Swing"] = {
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
["Burning Bridge"] = {
166683,
166685,
166721,
166730,
},
["Pickled Rat Skewers"] = {
166686,
},
["Allowed Rockets"] = {
166688,
},
["Allowed Bullets"] = {
166689,
},
["Allowed Grenades"] = {
166690,
},
["Demonic Rift"] = {
166692,
214254,
214255,
214257,
214631,
242647,
242648,
242649,
},
["Decisive Strike"] = {
166693,
166695,
166845,
166993,
166994,
},
["Elevator Sound Trigger"] = {
166694,
},
["Tattered Journal Page"] = {
166697,
},
["Debug - Garrison - Terrified Townie2"] = {
166699,
},
["\"Build your Barracks\" - Backup"] = {
166700,
},
["Othaar's Phase"] = {
166705,
},
["Finale Kill Credit 1 [INTERNAL ONLY]"] = {
166709,
},
["Finale Kill Credit 2 [INTERNAL ONLY]"] = {
166710,
},
["Throw Ore"] = {
166711,
174877,
},
["Debug - Garrison - Terrified Townie1 Random Townie"] = {
166713,
},
["Summon Belly Frog"] = {
166717,
166718,
},
["Living Organism"] = {
166719,
},
["Burning Magma"] = {
166720,
398804,
},
["Molten Weapon"] = {
166722,
224125,
271924,
272664,
272665,
},
["Frozen Rain"] = {
166723,
166726,
166913,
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
["Arcane Blossom"] = {
166751,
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
["Bloody Cleave"] = {
166767,
273316,
348385,
},
["Debug - Garrison - Terrified Townie3 (Following Player)"] = {
166775,
},
["Lawful Words"] = {
166780,
},
["Savage Strike"] = {
166783,
256607,
276707,
277593,
344980,
375929,
},
["Alliance Racer"] = {
166784,
236928,
},
["Raketalon"] = {
166786,
},
["Zephyr Wind"] = {
166789,
166811,
176265,
176266,
177139,
177142,
},
["Raketalon Summon"] = {
166790,
},
["Sister of Secrets Phase"] = {
166791,
},
["Raketalon Call Babies"] = {
166792,
166793,
166807,
},
["Nether Torrent"] = {
166797,
166799,
},
["Collect Living Wind"] = {
166798,
},
["Ghostogrifier 12000"] = {
166806,
},
["Baby Love"] = {
166808,
},
["Summon Ancient Blademaster"] = {
166809,
},
["Bombing Run Doppleganger"] = {
166810,
},
["Wind Walk"] = {
166812,
166841,
166842,
175362,
175367,
175368,
},
["Shadowflames"] = {
166813,
376473,
},
["Vestiges of Fel"] = {
166814,
},
["Horde Racer"] = {
166819,
236920,
},
["Chained Up"] = {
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
["Blazing Resolve"] = {
166831,
},
["Fel Tracking"] = {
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
["Carrying Crate (Dwarf Male)"] = {
166852,
},
["Peeling"] = {
166853,
166857,
166858,
},
["Arena Teleport: In"] = {
166854,
},
["Grabbing the Fishing Rod"] = {
166856,
167103,
},
["Vul'gor Dies Crowd Sound"] = {
166860,
},
["Kargath Dies Crowd Sound"] = {
166861,
},
["Inner Demon"] = {
166862,
181606,
181608,
242951,
253765,
272176,
272178,
272182,
337313,
389693,
390137,
390139,
390145,
},
["Summon Nobundo At Throne"] = {
166863,
},
["Abandonment Issues"] = {
166867,
},
["Pyromaniac"] = {
166868,
205020,
451466,
},
["Vindicator Nobundo is following you"] = {
166870,
},
["Arcane Instability"] = {
166872,
390661,
},
["Psybeam"] = {
166873,
166874,
166887,
166889,
167284,
167285,
167286,
},
["Deceit"] = {
166878,
},
["Lightwell Renew"] = {
166879,
302500,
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
["Skull-Splitter Rage"] = {
166898,
},
["Blazing Strike"] = {
166902,
166926,
166927,
403443,
403450,
435148,
435165,
456275,
},
["Slicing Chakram"] = {
166904,
166907,
166908,
176625,
176626,
176627,
176630,
},
["Pinning Shot"] = {
166906,
260749,
},
["Trigger Multi Spells- Summoned Rylak - Quest Accept - Q34354"] = {
166912,
},
["Savage"] = {
166917,
166918,
207872,
},
["Volcano Burrow"] = {
166919,
},
["Summon Ka'alu the Raven Mother - Ravenspeaker 1"] = {
166921,
168571,
},
["Summon Ka'alu the Raven Mother - Ravenspeaker 2"] = {
166922,
168573,
},
["Summon Ka'alu the Raven Mother"] = {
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
["Dingy Iron Coins"] = {
166929,
166935,
166937,
166946,
166948,
166949,
166951,
166952,
166955,
166956,
166957,
166959,
166961,
166962,
166963,
178704,
},
["Summon Ka'alu the Raven Mother - Ravenspeaker 3"] = {
166931,
168575,
},
["Battle Song"] = {
166932,
},
["Light's Reunion"] = {
166933,
166939,
168035,
},
["Invigorating Winds"] = {
166938,
},
["Dummy Aura - See Rexxar Quest Giver 002(Darktide Roost)"] = {
166964,
},
["Rummaging..."] = {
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
["Furious Gale"] = {
166976,
1299561,
1299626,
1299628,
1299646,
1303627,
},
["Exarch Blade"] = {
166978,
},
["Slicing Zephyr"] = {
166981,
266029,
},
["Summon Anima (Ride to the top of Darktide Roost)"] = {
166983,
},
["Howling Tornado"] = {
166984,
166986,
},
["Summon The Lunker"] = {
166987,
},
["Nuke Picker"] = {
166989,
},
["Sunder"] = {
166997,
167006,
167007,
167544,
198496,
268091,
350732,
400417,
1235552,
1235554,
1235555,
},
["Haunting Presence"] = {
167009,
167010,
},
["Command Lightning"] = {
167014,
},
["Shackle Key"] = {
167020,
},
["Grisly Banner"] = {
167024,
167025,
167026,
},
["Explosive Storm"] = {
167028,
167029,
167031,
167032,
},
["Cosmetic Void Storm Missile"] = {
167033,
},
["Slag Tanker"] = {
167034,
167035,
167036,
167038,
167041,
},
["Sorcerer King Spawn"] = {
167047,
},
["King's Teleport to Arena"] = {
167048,
},
["Arena Intro Conversation"] = {
167052,
},
["Frenzy for Blood"] = {
167057,
167058,
},
["Vul'gor Defeated Conversation"] = {
167059,
},
["Low Pounce"] = {
167063,
167064,
167066,
167067,
},
["Double Charge"] = {
167065,
},
["Ancient Smash"] = {
167068,
},
["Twisted Breath"] = {
167071,
167072,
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
["Corrupted Winds"] = {
167085,
167086,
167087,
},
["Shadow Hunter Kajassa: 1H Melee Instakill"] = {
167099,
},
["Shadow Hunter Kajassa: 2H Melee Instakill"] = {
167101,
},
["Burn Ancient Corpse"] = {
167108,
169216,
170769,
},
["Terminal Sting"] = {
167109,
175675,
},
["Colossal Crash"] = {
167110,
167111,
},
["Taxi: Shadowmoon Garrison to Darktide Roost, Shadowmoon Valley"] = {
167114,
},
["Summon Trixxy Weldblast"] = {
167116,
167154,
167160,
},
["Summon Dilbert Tinkertoss"] = {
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
["Void Glow Small"] = {
167127,
},
["The Talon King: Begin"] = {
167128,
},
["Buzzing Frenzy"] = {
167130,
},
["Carving Meat"] = {
167133,
},
["Protect the Queen!"] = {
167136,
167137,
},
["The Talon King"] = {
167138,
},
["The Talon King: Summon Vehicle"] = {
167140,
},
["Stabbed in the Back!"] = {
167142,
},
["See Laser Apparatus"] = {
167144,
},
["Taxi: Frostfire Garrison to Darktide Roost, Shadowmoon Valley"] = {
167149,
},
["Summon Azuka"] = {
167157,
},
["The Talon King: Exit Teleport"] = {
167162,
},
["Summon Client-Side Scene: Crows"] = {
167163,
},
["Seismic Tackle"] = {
167164,
},
["Rylak's Cunning"] = {
167165,
},
["Summon Conversation Bunny"] = {
167166,
},
["Control Point Credit"] = {
167168,
168792,
},
["Teleport to Sunspring"] = {
167169,
},
["Summon Sunspring Brutalizer"] = {
167176,
167177,
},
["Compression"] = {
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
["Cluster Bomb Explosion"] = {
167185,
},
["Arcane Bash"] = {
167186,
387067,
422813,
},
["Wor'var: Motivate Peon"] = {
167189,
},
["Item - Death Knight T17 Blood 2P Bonus"] = {
167192,
},
["Back to Base!"] = {
167193,
169295,
},
["Channel Storm"] = {
167196,
289437,
470205,
},
["Grow Vines"] = {
167197,
},
["Hydro Blast"] = {
167199,
170874,
275937,
289472,
289478,
289479,
289482,
},
["Arcane Wound"] = {
167200,
225857,
},
["Focus of the Elements"] = {
167205,
},
["Med Yellow Arrow"] = {
167209,
1225181,
},
["Finale: Horde Boat"] = {
167212,
},
["Finale: Alliance Boat"] = {
167213,
},
["Follower: Bruto"] = {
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
["Follower: Pitfighter Vaandaam"] = {
167225,
},
["Summon Bruto"] = {
167226,
},
["Zaela - General Trigger 4 to Passengers"] = {
167228,
},
["Great Fury"] = {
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
["Leg Shot"] = {
167240,
},
["Cancel Dummy Aura - See Shelly Hamby"] = {
167243,
},
["Summon Pitfighter Vaandaam"] = {
167245,
},
["Cursed Souls"] = {
167247,
351752,
},
["Stabbed with Spears"] = {
167248,
},
["Steel Hooks"] = {
167252,
167255,
},
["Ashes of A'kumbo"] = {
167253,
},
["Test Axis State"] = {
167256,
},
["Garrison - Attack - Terrified Townie in Tow"] = {
167258,
},
["Obsidian Frostwolf Petroglyph"] = {
167262,
},
["Summon Flint Shadowmore"] = {
167263,
},
["Kill Credit: Saw Warlord's Meeting"] = {
167265,
},
["Ba'ruun's Bountiful Bloom"] = {
167268,
},
["Striker"] = {
167269,
168988,
},
["Heavy Strikes"] = {
167272,
168989,
366823,
},
["Whispers of Rai'Vosh"] = {
167273,
},
["Summon Gorepetal"] = {
167274,
},
["Spirit of Shinri"] = {
167275,
174004,
},
["Talbuk Guardian"] = {
167276,
},
["Debug Facing"] = {
167278,
},
["Reckless Strike"] = {
167287,
},
["Teleport Back"] = {
167288,
},
["Summon Y'kish Cage"] = {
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
["Launch Forward"] = {
167299,
},
["Removing Crystals"] = {
167301,
},
["General Trigger 70 to Self and Summons"] = {
167303,
},
["Ride Ravager Broodmother"] = {
167307,
},
["Proximity Mine Explode"] = {
167308,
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
["Kill Your Hundred: Summon Combatant"] = {
167314,
},
["Horde Base Defended"] = {
167315,
167425,
},
["Terokk's Fall: Begin"] = {
167316,
},
["The Avatar of Terokk: Begin"] = {
167317,
},
["Crushed"] = {
167318,
254875,
285671,
289858,
294928,
300895,
342396,
361941,
364000,
364015,
442242,
442296,
1234251,
1244367,
},
["Bombing Run - Capture Point Target 1"] = {
167320,
},
["Bombing Run - Capture Point Target 2"] = {
167321,
},
["Bombing Run - Capture Point Target 3"] = {
167322,
},
["Bombing Run - Capture Point Target 4"] = {
167323,
},
["Bombing Run - Capture Point Target 5"] = {
167324,
},
["Bombing Run - Capture Point Target 6"] = {
167325,
},
["Lobstrokomancy"] = {
167326,
},
["Flight from Outpost to Shadow's Defiance"] = {
167328,
167360,
},
["Windfang Bite"] = {
167329,
167334,
},
["Brawler Charge"] = {
167331,
},
["Chain Lightning test"] = {
167332,
},
["Terokk's Fall"] = {
167333,
},
["Terokk's Fall: Summon Vehicle"] = {
167335,
},
["Zomstrok"] = {
167336,
},
["Kill Credit: Tanaan Gates"] = {
167337,
},
["Summon Whitesea"] = {
167338,
},
["Summon Highwayman"] = {
167339,
167340,
},
["Debilitating Gas"] = {
167344,
},
["Passive Uber DoT"] = {
167347,
},
["Juan's Aura of Goodness"] = {
167349,
},
["Catching Fire"] = {
167356,
},
["Gorgrond - Mill Treasure Barrier - B1 - Force Cast on Vehicle"] = {
167359,
},
["Tiny Iron Star"] = {
167362,
},
["Summon Molten Ooze"] = {
167372,
167376,
167377,
167378,
},
["Confusing Incense"] = {
167379,
},
["Dummy Strike"] = {
167381,
},
["Summon Dark Ranger Velonara"] = {
167382,
176056,
176074,
},
["Summon Hulda Shadowblade"] = {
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
["Uber Strike"] = {
167385,
335642,
1255962,
},
["Summon Spawn of Magmire"] = {
167386,
167387,
167388,
},
["Autumnal Sproutling"] = {
167389,
},
["Forest Sproutling"] = {
167390,
},
["Summon Spawn of Spawn of Magmire"] = {
167391,
167393,
167396,
},
["Kelp Sproutling"] = {
167392,
},
["Nightshade Sproutling"] = {
167394,
},
["Sassy Sproutling"] = {
167395,
},
["Sun Sproutling"] = {
167397,
},
["Smoldering"] = {
167398,
193209,
193210,
195188,
253018,
335099,
343642,
343646,
464538,
},
["Make Like A Tree"] = {
167399,
},
["Spines"] = {
167401,
167402,
167428,
167472,
},
["Front Kick"] = {
167404,
},
["Terokk's Fall: Transform to Cursed"] = {
167408,
},
["Versatility Buff"] = {
167409,
},
["Khadgar's Watch"] = {
167410,
167421,
167459,
167461,
},
["Time-Locked"] = {
167413,
419132,
},
["Cauldron of Power"] = {
167414,
},
["Gorgrond - Mill Treasure Barrier - Open Method and Validate"] = {
167416,
},
["Tectonic Slam"] = {
167417,
372735,
388211,
418121,
455251,
1264503,
},
["Summon Kajassa"] = {
167418,
},
["Trembling Roar"] = {
167427,
240577,
},
["Add Incense"] = {
167443,
},
["Incense Added"] = {
167444,
},
["Incense"] = {
167448,
198730,
290725,
397747,
},
["Fail - Krika Says Random Failure Text"] = {
167450,
},
["Incense Credit"] = {
167452,
},
["Terokk's Fall: Blackout"] = {
167454,
},
["Shadowburst"] = {
167458,
176236,
269833,
1242075,
1242076,
1242089,
},
["Cosmetic - Void Explosion Self"] = {
167460,
183185,
1287554,
},
["Void Crystal Interact"] = {
167462,
},
["Trigger Rokhan"] = {
167464,
},
["Destroyer Cannon"] = {
167466,
167467,
167468,
167471,
},
["Command Earth"] = {
167470,
199207,
},
["Stuck with Spear"] = {
167473,
},
["Read Sacred Scroll"] = {
167475,
167476,
167745,
},
["Sacred Scroll Chosen"] = {
167481,
},
["Scroll Credit"] = {
167482,
},
["Throw Sacred Feathers"] = {
167488,
167489,
},
["Sacred Feathers"] = {
167490,
},
["Feathers Credit"] = {
167491,
},
["Add Blessed Water"] = {
167493,
},
["Blessed Waters Added"] = {
167494,
},
["Blessed Waters Credit"] = {
167495,
},
["Blessed Waters"] = {
167496,
},
["Speak with Grimjaw Credit"] = {
167500,
176304,
},
["Play Client-Side Scene: Mangled Gronn"] = {
167506,
},
["Summon Krikka"] = {
167507,
},
["Play Client-Side Scene: Mangled Gronn Quest Credit"] = {
167509,
},
["Force Cast Summon Krikka"] = {
167511,
},
["Play Client-Side Scene: Mangled Gronn Cancel"] = {
167512,
},
["In Irons"] = {
167513,
167515,
167524,
},
["Abilities Fully Unlocked"] = {
167517,
167518,
168021,
},
["Rylak Trap"] = {
167520,
},
["Summon Shattered Hand"] = {
167521,
},
["Talon King's Command"] = {
167522,
},
["Eyes"] = {
167536,
},
["Blood Orb Impact"] = {
167540,
},
["Carrying Wood"] = {
167542,
186005,
349048,
},
["Unhooking"] = {
167545,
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
["Bleeding Hollow Altar FX (Vert)"] = {
167552,
},
["Found Bone"] = {
167557,
},
["Shadow Slash"] = {
167558,
167559,
170466,
174433,
211473,
212028,
212030,
212071,
220304,
224607,
224611,
224612,
270601,
272012,
387607,
457502,
1311941,
1311942,
},
["Wracking Poison"] = {
167565,
167566,
167569,
167728,
168589,
168606,
},
["Peckers the Majestic"] = {
167568,
},
["Injured Elekk"] = {
167570,
},
["Frostflurry Focus"] = {
167572,
},
["Prying Open"] = {
167573,
},
["Terokk's Fall: Summon Talon Guard"] = {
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
["Summon Ka'alu"] = {
167580,
168579,
174120,
},
["Force Cast Summon Ka'alu"] = {
167581,
},
["Primal Howl"] = {
167583,
},
["Overheated Blast"] = {
167589,
},
["Shove"] = {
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
["Rending Nails"] = {
167597,
},
["Garrison - Attack - Stage 3 - End Scenario Stage"] = {
167601,
},
["Mechashredder Custom Ride"] = {
167608,
},
["Firefly Scene"] = {
167611,
},
["Garrison - Push Need - Lumberjack Exit"] = {
167612,
},
["Sharp Beak"] = {
167614,
278139,
},
["Resonant Strike"] = {
167616,
},
["Fight to the Death"] = {
167624,
167751,
167776,
},
["Blood Feather"] = {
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
["Exit the Grimrail"] = {
167638,
167639,
167644,
167645,
},
["Blood Splatter"] = {
167641,
185017,
188852,
188863,
188864,
188870,
386187,
},
["Spike Burst"] = {
167642,
},
["Follower: Blook"] = {
167643,
},
["Loose Quills"] = {
167647,
167648,
167649,
167650,
},
["Activate All Piles of Ash"] = {
167651,
},
["Elemental Ruination"] = {
167652,
167653,
167654,
},
["Item - Death Knight T17 Frost 4P Driver"] = {
167655,
170205,
},
["Sleep While Sitting"] = {
167659,
279653,
},
["The Grimrail"] = {
167663,
167665,
174943,
174944,
387368,
387369,
},
["Arcane Missile"] = {
167669,
},
["Breaking the Darktide"] = {
167673,
},
["Solar Breath"] = {
167679,
167687,
1242138,
},
["Boulder Explosion"] = {
167681,
472370,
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
["Clear Thoughts"] = {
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
["Harmony of the Elements"] = {
167703,
},
["Trigger Hansel"] = {
167704,
},
["Garrison - Walla Generator - Tavern"] = {
167705,
178678,
},
["Solar Radiation"] = {
167708,
167710,
},
["Garrison - Walla Generator - Get NPC Density"] = {
167713,
},
["Item - Druid T17 Restoration 4P Bonus"] = {
167714,
},
["Nature's Wisdom"] = {
167715,
177794,
},
["Chi-ji's Guidance"] = {
167717,
},
["Item - Monk T17 Mistweaver 4P Bonus"] = {
167718,
},
["Boulders"] = {
167720,
226230,
},
["Iron Trap"] = {
167724,
180609,
},
["Ghastly Kid"] = {
167731,
},
["Armed Trap"] = {
167733,
},
["Wounded!"] = {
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
["Scorching Aura"] = {
167738,
167739,
},
["Item - Paladin T17 Protection 4P Bonus"] = {
167740,
},
["Defender of the Light"] = {
167742,
},
["Blessed Waters Vapor"] = {
167744,
},
["A Potential Ally: Scene Flusher"] = {
167747,
},
["Alliance Victory"] = {
167748,
177783,
},
["Horde Victory"] = {
167749,
177782,
},
["Decapitating Blow"] = {
167753,
},
["Lugging Large Rock"] = {
167754,
},
["Gore Seeker"] = {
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
["Draw Wind"] = {
167763,
},
["Ping Gore Seeker Stalker"] = {
167766,
},
["Play Khadgar's Intro"] = {
167768,
173155,
},
["Teleport to Tanaan"] = {
167771,
},
["Garrison - Standard Bearer - Set New Spot"] = {
167773,
},
["Blinding Blast"] = {
167774,
396520,
},
["Garrison - Standard Bearer - Set New Spot (interact spell)"] = {
167778,
},
["Garrison - Standard Bearer - Horde (self)"] = {
167779,
},
["Ogre Sunglasses"] = {
167780,
},
["Gale Slash"] = {
167781,
268403,
268419,
},
["Painting Visual"] = {
167790,
},
["Hurricane Blade"] = {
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
["Summon Razorback Hog"] = {
167802,
},
["Jennica Visual"] = {
167804,
},
["Summon Velonara"] = {
167805,
},
["Mercy Kill"] = {
167806,
171961,
},
["Ping Boss for Jump Charge"] = {
167813,
},
["Yell"] = {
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
["Azuka Bladefury"] = {
167816,
},
["Summon Hulda"] = {
167818,
},
["Ogre Weapon Sheath"] = {
167820,
},
["Portal to Ashran"] = {
167821,
167840,
},
["Goren Eating Meat"] = {
167829,
167836,
},
["Destroy Soul Crystal"] = {
167832,
},
["Hypnosis Goggles"] = {
167833,
},
["Portal to Gorgrond"] = {
167835,
373516,
},
["Allow Tormmok Follower Quest"] = {
167837,
},
["Hypnotize Critter"] = {
167839,
},
["Follower: Tormmok the High Centurion"] = {
167843,
},
["Taxi: Shadowmoon Garrison to Broken Precipice, Nagrand"] = {
167848,
},
["Unit Frame"] = {
167854,
177684,
244310,
252157,
262260,
},
["Garrison - Standard Bearer Loc Aura"] = {
167858,
},
["Portal to Talador"] = {
167859,
},
["Portal to Nagrand"] = {
167861,
1223329,
},
["Tog the Earthrender"] = {
167863,
},
["Garrison - Set Ignmore Combat"] = {
167864,
},
["Moan of Murmur"] = {
167865,
},
["Pillage and Loot"] = {
167874,
167875,
167876,
},
["Chain Drag"] = {
167879,
167880,
167881,
167882,
172860,
176287,
},
["Darktalon Strike"] = {
167883,
176227,
177134,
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
["Logging"] = {
167895,
167896,
167897,
168641,
258409,
},
["Find Garrison Timber"] = {
167898,
167924,
},
["Broken Soul"] = {
167899,
167926,
340784,
340786,
344919,
},
["Despawn Adds"] = {
167900,
},
["Terokk's Fall: Longer Blackout"] = {
167901,
},
["Fel Flame-Retardant"] = {
167909,
},
["Kvaldir Longboat"] = {
167910,
230464,
230491,
},
["Apprentice Logging"] = {
167911,
},
["Demonic Codex"] = {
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
["Kill Summoned Combatant"] = {
167921,
254705,
254709,
273037,
365893,
},
["Power"] = {
167922,
204277,
282002,
282003,
283845,
283846,
289667,
289668,
289669,
289670,
289671,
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
289749,
289750,
289751,
289752,
289753,
289754,
289755,
289756,
289757,
289758,
289759,
289760,
289761,
289762,
289763,
289764,
289920,
306206,
309006,
309010,
341429,
341430,
342788,
343483,
343518,
343868,
344613,
344687,
344831,
344871,
344902,
345279,
345280,
345366,
346061,
346418,
346514,
347675,
347725,
347979,
348400,
348401,
358653,
358654,
358655,
358656,
358657,
358732,
369889,
369890,
403743,
1249354,
1249355,
1249356,
1249357,
1249358,
1249572,
},
["Meet Me in the Cavern: Quest Accept"] = {
167925,
},
["Snap Shut"] = {
167929,
167933,
169163,
169164,
169441,
169443,
169444,
182829,
},
["Summon Cavalry Combatant"] = {
167930,
167938,
},
["A Worthy Vessel: Phase Aura"] = {
167934,
},
["Summon Homer"] = {
167936,
169166,
169168,
},
["Summon Tommy Joe"] = {
167937,
169167,
169169,
},
["Start Shipment"] = {
167940,
},
["A Worthy Vessel: Teleport"] = {
167941,
},
["Cosmetic - Ogre LavaPillar Impact Base (scale x3.00)"] = {
167943,
},
["Journeyman Logging"] = {
167946,
},
["Expert Logging"] = {
167947,
},
["Research: Warbinder's Ink"] = {
167948,
167950,
},
["Riding"] = {
167949,
168144,
168147,
256439,
261141,
263139,
272577,
352560,
362462,
375097,
},
["Tormented Soul Death"] = {
167951,
199383,
},
["Peon Axe Visual"] = {
167957,
},
["Kill Your Hundred: Teleport to Center"] = {
167960,
},
["Summon Horde Peon Lumberjack"] = {
167961,
168043,
168200,
170206,
170501,
},
["Summon Lumberjack Faction Picker"] = {
167962,
167970,
168202,
170162,
170499,
},
["Early Cave-In Phase Time"] = {
167963,
},
["Bramble Patch"] = {
167966,
167967,
167977,
177497,
},
["Gold Star"] = {
167971,
289409,
},
["Lumberjack Rappel"] = {
167972,
167974,
},
["Ambush Area"] = {
167973,
},
["Tippy Top of Tank"] = {
167976,
},
["Jagged Edge"] = {
167978,
},
["Delicious Brew"] = {
167982,
},
["Thwart the Arakkoa"] = {
167990,
},
["Post Wave Event Conversation"] = {
167991,
},
["Call Vindicator Mo'mor"] = {
167995,
},
["The Avatar of Terokk: Summon Vehicle"] = {
167996,
},
["Call Shadow Hunter Kajassa"] = {
167997,
},
["Gearworks Flamethrower"] = {
168000,
},
["Drop Off"] = {
168001,
168107,
198413,
198420,
330923,
330924,
377135,
426657,
},
["Landed"] = {
168007,
168106,
},
["Might of the Warsong"] = {
168008,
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
["Commandojack Backpack"] = {
168026,
170069,
},
["Commandojack Handsaw"] = {
168028,
},
["Burning Challenge"] = {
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
["Briarskin"] = {
168041,
168491,
},
["Excavation"] = {
168044,
168045,
168046,
168057,
168058,
168060,
168061,
168062,
168066,
168073,
169127,
455799,
459344,
},
["Battle of the Spires - Spawn Boss"] = {
168047,
306859,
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
["Shadowy Blessing of Shango"] = {
168063,
},
["Cosmetic - Shoot B"] = {
168064,
},
["Call the Heroes"] = {
168065,
},
["Cosmetic - HoldRifle and Shoot A"] = {
168068,
},
["Cosmetic - Shoot A"] = {
168069,
},
["Call the Elements"] = {
168070,
},
["Heal Cosmetic"] = {
168074,
168075,
168076,
},
["Battle of the Spires - Summon Champion"] = {
168077,
},
["Rupturing Shout"] = {
168085,
},
["Annihilation Barricade"] = {
168086,
168203,
169202,
},
["Annihilation Tower B"] = {
168087,
168090,
168091,
},
["Overburdened"] = {
168088,
239661,
353464,
1243947,
},
["Arcane Wall"] = {
168089,
168098,
168099,
192933,
373290,
},
["Annihilation Tower A"] = {
168093,
168094,
168096,
},
["Shredder Bomb"] = {
168097,
},
["Spore Burner Area Trigger"] = {
168100,
},
["Unnerving Howl"] = {
168104,
178522,
196543,
255899,
357943,
},
["Rapid Tides"] = {
168105,
},
["Tier 2 Talents Unlocked"] = {
168109,
},
["Tier 3 Talents Unlocked"] = {
168110,
},
["Tier 4 Talents Unlocked"] = {
168111,
},
["Tier 5 Talents Unlocked"] = {
168113,
},
["Tier 6 Talents Unlocked"] = {
168114,
},
["Create Glove"] = {
168115,
168686,
168709,
168722,
168735,
168748,
168761,
181724,
185212,
187902,
187914,
187922,
187930,
240422,
242858,
252889,
254634,
254635,
254636,
254777,
294406,
},
["Establish Your Garrison"] = {
168116,
},
["Cosmetic - Emote Eat (Bread)"] = {
168117,
},
["OLD - Restore Dionor"] = {
168119,
},
["Didi's Delicate Assembly"] = {
168121,
169078,
},
["Take Keys"] = {
168122,
233981,
},
["Charge!"] = {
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
382431,
1259633,
},
["Naplam"] = {
168126,
},
["Napalm Thrower"] = {
168127,
},
["Crystalsmith Staff"] = {
168130,
},
["Avatar of Terokk"] = {
168131,
174708,
},
["Set Phase"] = {
168136,
271239,
271820,
273047,
273063,
},
["The Avatar of Terokk: Despawn Phase AICast"] = {
168140,
178794,
},
["Set Level"] = {
168143,
168150,
168151,
168242,
168243,
168244,
168245,
168389,
},
["Cockroach Scene"] = {
168145,
},
["Increase Level"] = {
168154,
168155,
168156,
168157,
168158,
168159,
168160,
168161,
168162,
168235,
168236,
168237,
168238,
168239,
168240,
168241,
168246,
168395,
189387,
},
["Carrying Squash"] = {
168166,
172879,
246680,
},
["Gronn Smash"] = {
168167,
168227,
},
["Cosmetic - Dionor Spawning FX"] = {
168170,
},
["Bat"] = {
168171,
168173,
189823,
},
["Salvage"] = {
168178,
168179,
168180,
174798,
176598,
220971,
220972,
220973,
474222,
},
["Arena Credit"] = {
168182,
},
["Trigger Charge"] = {
168185,
},
["Carrying Sack"] = {
168189,
172964,
370753,
},
["Resurrecting Dionor"] = {
168190,
},
["Grave Visual"] = {
168193,
},
["Necromancer Channeling"] = {
168194,
},
["Carrying Squash 2"] = {
168195,
},
["Necromancer Channeling Missile"] = {
168196,
},
["XD-57 \"Bullseye\" Guided Rocket"] = {
168207,
378089,
},
["Taxi: Frostfire Garrison to Broken Precipice, Nagrand"] = {
168209,
},
["Summon Jump Target"] = {
168211,
},
["Iron Star Collision"] = {
168217,
168218,
179530,
179531,
},
["Preserved Discombobulator Ray"] = {
168224,
},
["Rocket Fuel"] = {
168225,
194021,
},
["Broken Wing"] = {
168230,
},
["Give Loot"] = {
168231,
},
["Summon Disposable Pocket Flying Machine"] = {
168232,
170407,
},
["Iron Mooring"] = {
168251,
168252,
},
["Blast Off!"] = {
168253,
184194,
246719,
},
["Pulling"] = {
168254,
168256,
254149,
254166,
307271,
307840,
313684,
324361,
324363,
345892,
345964,
462615,
464746,
468185,
468294,
468295,
1270894,
},
["Ogre Raise Visual"] = {
168260,
},
["Ping Thunderblade"] = {
168262,
},
["Periodic Thunderblade Ping"] = {
168263,
},
["Garrison - Attack - Victory - Horde - Medium"] = {
168265,
},
["Garrison - Attack - Victory - Horde - Low"] = {
168266,
},
["Activate Forgotten Warden"] = {
168267,
},
["Cosmetic Channeling"] = {
168271,
},
["Forgotten Construct"] = {
168272,
168276,
},
["Summoned Dionor Perma FX"] = {
168277,
},
["Kargath Chanting Sound"] = {
168278,
},
["Activate Forgotten Energizer"] = {
168281,
},
["Ping Acolyte"] = {
168282,
},
["Hover Charge Unit"] = {
168283,
},
["Trinket Visual"] = {
168285,
},
["The Avatar of Terokk: Kargath's Kill"] = {
168287,
170424,
170439,
},
["Archaeology Template Spell"] = {
168289,
},
["Fang-Scarred Frostwolf Axe"] = {
168290,
},
["Frostwolf Ancestry Scrimshaw"] = {
168291,
},
["Wolfskin Snowshoes"] = {
168292,
},
["Warsinger's Drums"] = {
168293,
},
["Screaming Bullroarer"] = {
168294,
},
["Warsong Ceremonial Pike"] = {
168295,
},
["Metalworker's Hammer"] = {
168296,
},
["Elemental Bellows"] = {
168297,
184919,
},
["Blackrock Razor"] = {
168298,
},
["Weighted Chopping Axe"] = {
168299,
},
["Hooked Dagger"] = {
168300,
},
["Barbed Fishing Hook"] = {
168301,
},
["Calcified Eye In a Jar"] = {
168302,
},
["Ceremonial Tattoo Needles"] = {
168303,
},
["Cracked Ivory Idol"] = {
168304,
},
["Ancestral Talisman"] = {
168305,
},
["Flask of Blazegrease"] = {
168306,
},
["Gronn-Tooth Necklace"] = {
168307,
},
["Doomsday Prophecy"] = {
168308,
},
["Stonemaul Succession Stone"] = {
168309,
},
["Stone Manacles"] = {
168310,
},
["Ogre Figurine"] = {
168311,
},
["Pictogram Carving"] = {
168312,
},
["Gladiator's Shield"] = {
168313,
},
["Mortar and Pestle"] = {
168314,
},
["Eye of Har'gunn the Blind"] = {
168315,
},
["Stone Dentures"] = {
168316,
},
["Rylak Riding Harness"] = {
168317,
},
["Imperial Decree Stele"] = {
168318,
},
["Sorcerer-King Toe Ring"] = {
168319,
},
["Warmaul of the Warmaul Chieftain"] = {
168320,
},
["Dreamcatcher"] = {
168321,
},
["Burial Urn"] = {
168322,
},
["Decree Scrolls"] = {
168323,
},
["Solar Orb"] = {
168324,
313017,
1254323,
1254326,
1254353,
1254355,
},
["Sundial"] = {
168325,
},
["Talonpriest Mask"] = {
168326,
},
["Outcast Dreamcatcher"] = {
168327,
},
["Apexis Crystal"] = {
168328,
},
["Apexis Hieroglyph"] = {
168329,
},
["Apexis Scroll"] = {
168330,
},
["Beakbreaker of Terokk"] = {
168331,
},
["Craft Trinket"] = {
168339,
},
["Aggra Ghost Wolf"] = {
168340,
},
["\"Skyterror\" Personal Delivery System"] = {
168342,
168343,
},
["Roast Marshmallow"] = {
168346,
260079,
1294726,
},
["Unlearn Logging"] = {
168353,
},
["Capsule Launch"] = {
168354,
},
["Web Wrapped"] = {
168355,
168357,
168358,
178695,
178699,
178700,
178701,
212483,
212489,
212491,
212511,
212512,
212514,
212579,
212599,
212606,
212608,
212609,
212667,
215188,
226073,
461388,
461392,
},
["Drop Fish"] = {
168359,
202097,
202103,
214112,
},
["Capsule Impact"] = {
168360,
180855,
181326,
181363,
187996,
},
["GG-117 Micro-Jetpack"] = {
168362,
378090,
},
["Jet-Jump"] = {
168363,
270199,
296383,
404215,
},
["Caught Fish"] = {
168364,
373490,
1239108,
},
["Summon Birchus"] = {
168365,
177446,
},
["Bomb Frenzy"] = {
168367,
},
["Arrival at Beastwatch"] = {
168368,
},
["Claws in the Night"] = {
168369,
168371,
168372,
},
["Grasping Vine"] = {
168375,
168376,
168377,
168378,
},
["Fangs of the Predator"] = {
168392,
},
["Localized Rain Storm"] = {
168393,
},
["The Avatar of Terokk: Transform to Effigy"] = {
168397,
},
["Rapid Fire Targeting"] = {
168398,
},
["Berserker Leap"] = {
168399,
168400,
168964,
168965,
168970,
},
["Passive Zone Aura"] = {
168405,
312313,
},
["Robo-Rooster"] = {
168407,
168496,
168508,
},
["Horde Stables: Switch to Workshop 03"] = {
168411,
},
["Private"] = {
168413,
},
["Sergeant"] = {
168415,
168432,
},
["Master Sergeant"] = {
168416,
},
["Sergeant Major"] = {
168417,
},
["Knight"] = {
168418,
},
["Knight-Lieutenant"] = {
168419,
},
["Knight-Captain"] = {
168420,
},
["Knight-Champion"] = {
168421,
},
["Lieutenant Commander"] = {
168422,
},
["Commander"] = {
168423,
243231,
},
["Marshal"] = {
168424,
},
["Field Marshal"] = {
168425,
},
["Grand Marshal"] = {
168426,
},
["City Protector"] = {
168427,
168428,
168444,
},
["Grunt"] = {
168431,
},
["Senior Sergeant"] = {
168433,
},
["First Sergeant"] = {
168434,
},
["Stone Guard"] = {
168435,
},
["Blood Guard"] = {
168436,
},
["Legionnaire"] = {
168437,
},
["Centurion"] = {
168438,
},
["Champion"] = {
168439,
277789,
278584,
283792,
},
["Lieutenant General"] = {
168440,
},
["General"] = {
168441,
},
["Warlord"] = {
168442,
},
["High Warlord"] = {
168443,
},
["Horde Workshop: Switch to Stables 03"] = {
168445,
},
["Icespine Stinger Bait"] = {
168448,
},
["Alliance Stables: Switch to Workshop 03"] = {
168449,
},
["Alliance Workshop: Switch to Stables 03"] = {
168452,
},
["Broken Armor"] = {
168460,
},
["Summon Iron Horde Capsule Collision"] = {
168461,
168462,
},
["Summon Iron Horde Skirmisher"] = {
168463,
168464,
},
["Catch Fish"] = {
168465,
},
["Fall"] = {
168467,
400153,
400455,
412452,
},
["Ancient Frenzy"] = {
168468,
},
["Garrison - Force Banter - Guard - Danger - Cone - Get Guard"] = {
168483,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 4 Enter]"] = {
168485,
},
["Home Away from Home"] = {
168487,
168499,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 2 Wave 1 Killed] Breakers"] = {
168488,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 3 Intro] Breakers"] = {
168490,
},
["Get the Light!"] = {
168492,
},
["Draw Souls"] = {
168493,
168526,
252017,
252018,
270804,
270808,
357119,
},
["Explosion Trigger"] = {
168494,
194040,
},
["Chest"] = {
168498,
417624,
418005,
418006,
418007,
418259,
418309,
418312,
418320,
418321,
418323,
418324,
418325,
418326,
418327,
418367,
418381,
418383,
418384,
418385,
418386,
418387,
418388,
418389,
418390,
419778,
419781,
419783,
419784,
420068,
420069,
420070,
420071,
420623,
420626,
420760,
420761,
421191,
421192,
423150,
423152,
423213,
423214,
423217,
423220,
423985,
423986,
424078,
424079,
424270,
424271,
424278,
424280,
428383,
428384,
433669,
1281682,
},
["Garrison Building Skip Construction Test"] = {
168505,
},
["Ancient Artifact"] = {
168506,
176722,
},
["Create Lumber Shipment"] = {
168507,
169082,
},
["Replace Fishing Bait"] = {
168510,
169212,
},
["Finish Taxi"] = {
168512,
},
["Arcane Impact"] = {
168513,
168516,
168518,
300359,
},
["Turret Fire"] = {
168517,
185186,
194408,
},
["Test Sentry Turret"] = {
168519,
},
["Shaper's Fortitude"] = {
168520,
},
["Create Timber +05"] = {
168523,
},
["Create Timber +10"] = {
168524,
},
["Create Timber +20"] = {
168525,
},
["Force Explosion"] = {
168528,
},
["Quest - Mage Portal Explosion Part 2"] = {
168529,
},
["Summon Ka'alu the Raven Mother - Reshad"] = {
168530,
168567,
},
["Expel Souls"] = {
168532,
168533,
},
["Mastery: Elemental Overload"] = {
168534,
},
["Megapunch Power Glove"] = {
168538,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 2 Wave 2 Killed] Primals"] = {
168546,
},
["Sentry Turret"] = {
168549,
168550,
173498,
},
["Sentry Turrets"] = {
168551,
},
["Pneumatic Power Gauntlet"] = {
168555,
168653,
},
["Send Event - On Ebon Wings Complete"] = {
168558,
},
["Gor'vosh Vengeance"] = {
168559,
},
["We Will Protect You! Horde"] = {
168560,
},
["Gor'vosh Vengeance Vulnerability"] = {
168561,
},
["Ashmaul Vengeance"] = {
168564,
},
["Ashmaul Vengeance Vulnerability"] = {
168565,
},
["Flame Shroud"] = {
168566,
},
["Fel Bound"] = {
168569,
},
["Eat Ogre"] = {
168570,
},
["Flagquest 36294"] = {
168572,
},
["Flagquest 36295"] = {
168574,
},
["Summon Limbflayer"] = {
168576,
},
["Fel Shacked"] = {
168577,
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
["Summon Reshad"] = {
168584,
168918,
181338,
},
["Start Converstion: Thorn vs Burning Blade Assassin 001"] = {
168585,
},
["Strength of the Warsong"] = {
168586,
168587,
},
["Wailing Blade"] = {
168590,
168591,
168592,
},
["Slash and Burn"] = {
168593,
168594,
168599,
168603,
},
["Destructor Vengeance"] = {
168595,
},
["Shaper Vengeance"] = {
168596,
},
["Play Client-Side Scene: Spirit Sight"] = {
168597,
},
["+10 Timber"] = {
168600,
},
["Shaper Vengeance Vulnerability"] = {
168601,
},
["Destructor Vengeance Vulnerability"] = {
168602,
},
["Administering"] = {
168609,
168610,
311013,
388502,
388504,
},
["Garrison - Attack -  Building Burning - High (Burning) Force Cast on Ground Target"] = {
168611,
},
["Summon Kolrigg Stoktron"] = {
168612,
},
["Summon Lunzul"] = {
168613,
},
["Cannon Collision"] = {
168618,
168619,
279578,
279580,
},
["Warsong Raiders!"] = {
168626,
170185,
},
["Soul Slice"] = {
168629,
},
["Brimstone"] = {
168630,
168633,
168637,
168638,
},
["Ring of Trials: Varamhu - Cosmetic Aura"] = {
168631,
},
["Air Totem Activated"] = {
168632,
},
["Deactivate Totems"] = {
168635,
},
["Skybeam, Lightning"] = {
168640,
},
["Vertex Color Bright Red (Less Awful)"] = {
168642,
},
["Hire Ulna Thresher"] = {
168643,
},
["Alpha Ghost Cosmetic Spawn Spell Blue"] = {
168644,
},
["Hire Bruma Swiftstone"] = {
168645,
176946,
},
["Slither"] = {
168646,
},
["Create Timber"] = {
168647,
168942,
168954,
258427,
},
["Regroup Horde"] = {
168651,
},
["Logging Work Order Credit"] = {
168652,
},
["Flame Toss"] = {
168654,
168656,
},
["Bubble Wand"] = {
168657,
},
["Cosmetic - Ghost"] = {
168665,
},
["Meadowstomper Calfling"] = {
168668,
},
["Kirin Tor Control Aura"] = {
168673,
},
["Create Weapon"] = {
168677,
168700,
168713,
168726,
168739,
168752,
181733,
185222,
187910,
400693,
421776,
1261787,
},
["Create Trinket"] = {
168678,
168701,
168714,
168727,
168740,
168753,
181732,
185220,
240421,
242864,
252882,
254782,
400691,
421775,
1270703,
},
["Create Neck"] = {
168680,
168703,
168716,
168729,
168742,
168755,
181729,
185218,
187908,
240419,
242861,
252894,
254784,
},
["Create Legs"] = {
168684,
168707,
168720,
168733,
168746,
168759,
181726,
185214,
187904,
187916,
187924,
187932,
240415,
242860,
252886,
254628,
254629,
254630,
254779,
294414,
454411,
469457,
},
["Create Boot"] = {
168687,
168710,
168723,
168736,
168749,
168762,
181720,
185210,
187901,
187913,
187921,
187929,
240413,
242855,
294416,
},
["Create Chest"] = {
168688,
168711,
168724,
168737,
168750,
168763,
181722,
185209,
187900,
187912,
187920,
187928,
240412,
242856,
252891,
254641,
254642,
254645,
254775,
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
["Web Spit"] = {
168689,
168690,
434578,
},
["Annihilation Barricade Garrosh"] = {
168692,
168693,
},
["Rooby Reat"] = {
168697,
},
["Summon Rooby"] = {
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
["Destructive Force"] = {
168770,
175061,
},
["Stun Players"] = {
168771,
},
["Fel Infused"] = {
168772,
186204,
190145,
230294,
233482,
233994,
233995,
234402,
237733,
240368,
240909,
241181,
242973,
1214966,
1290882,
},
["Earth Totem Activated"] = {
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
["Water Totem Activated"] = {
168780,
},
["Fire Totem Activated"] = {
168781,
},
["Ping Players"] = {
168782,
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
294854,
296217,
296299,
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
["Fel Reconstitution"] = {
168791,
},
["Sigil of Death Grip"] = {
168793,
},
["Tome of Blink"] = {
168795,
},
["Book of Flight Form"] = {
168796,
},
["Scroll of Touch of Fatality"] = {
168797,
},
["Pickpocketer's Handbook"] = {
168798,
},
["Tablet of Ghost Wolf"] = {
168799,
},
["Grimoire of Convert Demon"] = {
168800,
},
["Manual of Heroic Leap"] = {
168801,
},
["The Jailer's Libram"] = {
168802,
},
["Codex of Ascension"] = {
168803,
},
["Vines Cosmetic Channel"] = {
168807,
},
["Go Home Roody"] = {
168813,
},
["Rooby Treat"] = {
168815,
},
["Follower: Kimzee Pinchwhistle"] = {
168816,
171588,
},
["Summon - Buring Blade Assassin 003"] = {
168817,
},
["Flytrap Toxins"] = {
168827,
168829,
},
["Force Cast - Summon Burning Blade Assassin 003"] = {
168830,
},
["Inebriated Courage"] = {
168832,
},
["[DND]Stacked The Deck"] = {
168834,
177839,
178541,
178542,
183895,
},
["Hexweave Cloth"] = {
168835,
169669,
},
["Hexweave Embroidery"] = {
168836,
168864,
},
["Hexweave Mantle"] = {
168837,
},
["Hexweave Cowl"] = {
168838,
},
["Hexweave Leggings"] = {
168839,
},
["Hexweave Gloves"] = {
168840,
},
["Hexweave Robe"] = {
168841,
},
["Hexweave Bracers"] = {
168842,
},
["Hexweave Slippers"] = {
168843,
},
["Hexweave Belt"] = {
168844,
},
["Powerful Hexweave Cloak"] = {
168845,
},
["Nimble Hexweave Cloak"] = {
168846,
},
["Brilliant Hexweave Cloak"] = {
168847,
},
["Hexweave Bag"] = {
168848,
},
["Creeping Carpet"] = {
168850,
169952,
},
["Miniature Flying Carpet"] = {
168851,
},
["Sumptuous Cowl"] = {
168852,
},
["Sumptuous Robes"] = {
168853,
},
["Sumptuous Leggings"] = {
168854,
},
["Hexweave Essence"] = {
168855,
},
["Greater Hexweave Essence"] = {
168856,
},
["Stacking the Deck"] = {
168857,
168899,
},
["Terrace of Dawn"] = {
168858,
},
["Windswept Terrace"] = {
168859,
},
["Subtract 5 Currency"] = {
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
["Moonshell Claw Bait"] = {
168868,
},
["Remove Clone"] = {
168869,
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
["Elemental Shield Activated"] = {
168886,
},
["Acidic Silk"] = {
168892,
168893,
},
["Cosmetic - Love is in the Air Heart State"] = {
168896,
233822,
},
["Rumble Earth"] = {
168897,
},
["Krikka Ritual Channel"] = {
168898,
},
["Portal: Stormshield"] = {
168900,
176246,
176247,
},
["Portal Effect: Stormshield"] = {
168901,
176245,
},
["Portal Effect: Warspear"] = {
168904,
176241,
},
["Fire Spores"] = {
168905,
},
["Frost Spores"] = {
168906,
},
["Force Cast Summon Reshad"] = {
168919,
},
["Summon Percy"] = {
168920,
},
["Force Cast Summon Percy"] = {
168921,
},
["Summon Talon Guards"] = {
168924,
},
["Force Cast Summon Talon Guards"] = {
168925,
},
["Tactical Kick"] = {
168930,
169413,
401065,
401067,
401069,
},
["Explosive Bolas"] = {
168931,
168932,
168946,
168953,
},
["Poisonous Mist"] = {
168933,
},
["And Justice for Thrall: End of Cinematic 01 - Heal Full"] = {
168934,
},
["Cosmetic Flame Thrower"] = {
168937,
177621,
},
["Shattering Blade"] = {
168939,
168955,
169073,
172538,
172891,
207057,
},
["Aimed Shot Copy"] = {
168941,
},
["Leader's Boon"] = {
168947,
},
["Larry Test Polymorph Saberon"] = {
168949,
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
["Air Defense Crystal"] = {
168958,
169398,
169399,
169458,
169459,
169496,
170921,
},
["Sacred Earth Totem"] = {
168960,
168962,
168972,
},
["Cosmetic - Cauldron"] = {
168966,
178564,
},
["Summon Citizen"] = {
168973,
},
["Zep Crash"] = {
168974,
},
["Sea Calf"] = {
168977,
},
["Reshad"] = {
168978,
},
["Demonic Burst"] = {
168985,
},
["Award Loot"] = {
168990,
},
["Ping Aggra"] = {
168991,
},
["No Retreat"] = {
168992,
},
["Warrior's Death"] = {
168993,
},
["Demonic Field"] = {
168995,
173604,
173714,
173795,
173885,
175168,
177959,
},
["Firestorm V2 Periodic"] = {
168996,
},
["Torrent of Blades"] = {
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
["Iron Star"] = {
169005,
169006,
},
["Fel Fireblast"] = {
169017,
169019,
222570,
222571,
239759,
239760,
240456,
240457,
242356,
242357,
},
["Summon Felfire Familiar"] = {
169021,
178577,
},
["Summon Shadowflame Familiar"] = {
169026,
178578,
},
["Summon Burning Familiar"] = {
169027,
178576,
},
["Prototype Mekgineer's Chopper"] = {
169029,
},
["Exploding Ejector Seat"] = {
169032,
},
["Ejector Seat Parachute"] = {
169034,
},
["Prototype Mechano-Hog"] = {
169037,
},
["Big Blackrock Boot"] = {
169041,
},
["Iron Star Eruption"] = {
169045,
169066,
169067,
},
["Noxious Bomb"] = {
169048,
169058,
169059,
175647,
175650,
175657,
},
["Carrying Noxious Bomb"] = {
169049,
},
["Carrying Smoke Bomb"] = {
169050,
},
["Carrying Psych Bomb"] = {
169051,
},
["Tracking Quest - Garrison Attack - Hide old Baros / Thorn / Brightstone"] = {
169052,
},
["Carrying Flash Bomb"] = {
169053,
},
["Clear Tracking Quest- Garrison Attack - Hide old Baros / Thorn / Brightstone"] = {
169054,
},
["Trigger Multi Spells - Cancel Dummy Auras - Abandon Q36160 (Every Rose has its Thorn)"] = {
169055,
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
["Linkgrease Locksprocket"] = {
169076,
},
["Morden's Magnificent Contraption"] = {
169077,
},
["Gearspring Parts"] = {
169080,
178242,
},
["War Paints"] = {
169081,
178240,
},
["Luminous Shard"] = {
169091,
},
["Temporal Crystal"] = {
169092,
178241,
},
["Fury of Wind"] = {
169095,
},
["Fury of Fire"] = {
169096,
},
["Fury of Earth"] = {
169097,
},
["Fury of Water"] = {
169098,
},
["Poison Impact Chest"] = {
169099,
},
["Vivifying Blood"] = {
169101,
169102,
169214,
176138,
},
["Bowling Achievement"] = {
169103,
169104,
169105,
},
["Spider Silk"] = {
169107,
169109,
169111,
169114,
169115,
169116,
},
["Collateral Damage"] = {
169108,
169110,
334779,
334783,
},
["Font of Life"] = {
169120,
169121,
169123,
279875,
337209,
},
["Genesis"] = {
169124,
169126,
169390,
169613,
173537,
173539,
175974,
175975,
175976,
175977,
175978,
175979,
175980,
177548,
1302255,
},
["Lasher Genesis"] = {
169125,
337558,
337561,
},
["Leaping Legs"] = {
169133,
169137,
169138,
},
["Leaping Gorger Residue"] = {
169134,
},
["Leaping Gorger"] = {
169135,
},
["Anchorite's Leap"] = {
169139,
},
["Create Rope Ladder"] = {
169141,
},
["Rope Ladder Visual"] = {
169142,
},
["Ashran Zone Aura"] = {
169143,
},
["Welcome to Ashran"] = {
169144,
169146,
},
["Stormwind Portal"] = {
169147,
},
["Putrid Dive"] = {
169148,
169149,
169150,
},
["Electrified Stinger"] = {
169152,
},
["Summon Shadowflame Scamp"] = {
169153,
},
["Summon Felfire Trickster"] = {
169154,
},
["Summon Burning Trickster"] = {
169155,
},
["Demonic Breath"] = {
169159,
169184,
169185,
173208,
173209,
176337,
176339,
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
["Venomous Strike"] = {
169170,
169171,
169172,
215319,
278090,
317443,
1302841,
1302843,
1307185,
},
["Magaron Smash Scene"] = {
169173,
},
["Force Player to Deal Final Damage to Blackhand"] = {
169176,
},
["Colossal Blow"] = {
169179,
169755,
169756,
175964,
175973,
},
["Ogron Exit Scene"] = {
169181,
},
["Poisonous Gas"] = {
169182,
169186,
},
["Entanglement"] = {
169192,
169237,
169240,
169247,
169251,
170124,
170126,
170127,
170132,
180836,
180837,
180838,
182591,
269678,
269679,
269680,
269681,
},
["Leather Item 1"] = {
169193,
},
["Leather Item 2"] = {
169194,
},
["Searching Body"] = {
169195,
263761,
},
["Annihilation Tower D"] = {
169198,
169199,
},
["Thorn Wolfs Out"] = {
169200,
},
["Dummy Aura - Garrison Attack 002"] = {
169210,
},
["Cancel Dummy Aura - Dummy Aura - Garrison Attack 002"] = {
169211,
},
["Seed Tender Tomen - Sale"] = {
169213,
},
["Deathwatch Hatchling"] = {
169220,
},
["Calling Beatface"] = {
169222,
},
["Achievement - Check Militaristic, Expansionist"] = {
169226,
169227,
},
["Ping Durotan Finale"] = {
169228,
},
["Might of the Horde"] = {
169230,
},
["Time Prison"] = {
169235,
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
["Flag Tanaan Boots"] = {
169254,
},
["Flag Tanaan Ring"] = {
169255,
},
["Flag Tanaan Hands"] = {
169256,
},
["Flag Tanaan Wrist"] = {
169257,
},
["Germinate Arborblade"] = {
169265,
169266,
169306,
169320,
},
["Hypercharged Jumper Cables 9000-XL"] = {
169268,
},
["Web Crawl"] = {
169271,
169293,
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
["Power Geode"] = {
169281,
172062,
},
["Demolisher Volley Cosmetic"] = {
169282,
169285,
169286,
},
["Beast Burned"] = {
169283,
},
["Revitalizing Growth"] = {
169287,
},
["Generic Tracking Aura [INTERNAL ONLY]"] = {
169289,
169290,
},
["Pneumatic Exoskeletal Armor"] = {
169292,
},
["Portal: Warspear"] = {
169294,
176243,
176244,
},
["Garrison - Attack - Primals - Spawn Plant Aura"] = {
169299,
},
["Garrison - Attack - Primals - Spawn Plant Visual Aura GetHit"] = {
169301,
},
["Stun Durotan"] = {
169305,
169450,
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
["Earthspike"] = {
169317,
381358,
381360,
381361,
381362,
},
["Summon Orc Ancestor"] = {
169321,
},
["Descend - Beam"] = {
169326,
},
["Summon Ancient Ogre"] = {
169327,
},
["Summon Ghostly Arakkoa"] = {
169328,
},
["Forcecast Ghostly Arakkoa Ancestor"] = {
169329,
},
["Forcecast Summon Ancient Ogre"] = {
169330,
},
["Earthclap"] = {
169331,
169332,
},
["And Justice for Thrall: Garrosh's Feign Death"] = {
169333,
},
["Cracked Earth"] = {
169334,
169342,
169343,
},
["Salvage Armor"] = {
169335,
},
["Fel Beacon"] = {
169338,
},
["Touch of Fatality"] = {
169340,
},
["Victory Smash"] = {
169344,
},
["Fel Pillar"] = {
169350,
},
["Fel Spike"] = {
169352,
169354,
169362,
169364,
169377,
171239,
171240,
171241,
171243,
199104,
203330,
203331,
203335,
203338,
204075,
218146,
218311,
218322,
218335,
233219,
240107,
240109,
240222,
240224,
240225,
243163,
248696,
248697,
248701,
248702,
},
["Adventuring Desi and Pug"] = {
169353,
},
["Song Flower"] = {
169355,
},
["Pure Songflower Serenade"] = {
169356,
},
["Garrison - Attack - Primals - Vines attacking Structure"] = {
169357,
},
["Kill Credit and Summon Conversation Bunny"] = {
169363,
},
["Blessing of the Naaru"] = {
169365,
186555,
},
["Garrison - Attack - Primals - Vines on Structure"] = {
169366,
},
["Boulder Shield"] = {
169372,
169373,
172038,
226236,
226237,
452546,
},
["Classy"] = {
169374,
},
["Venomous Sting"] = {
169376,
256468,
366418,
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
["Gaseous Volley"] = {
169382,
169383,
},
["Create Conversation"] = {
169385,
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
["Free Stoneshaper"] = {
169386,
},
["Wizard-in-Training Hat"] = {
169394,
},
["Summon Kairoz (Boss)"] = {
169396,
},
["Stoneshaper Teleport"] = {
169397,
},
["Placing"] = {
169400,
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
367299,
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
411849,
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
["Gronnling Smash"] = {
169401,
169402,
},
["Blood Stone"] = {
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
["Triple Attack"] = {
169418,
169424,
169577,
169579,
176292,
176293,
},
["Siegebreaker Blast"] = {
169419,
169420,
169423,
288372,
288374,
288377,
288379,
288380,
},
["Claiming"] = {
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
274140,
276746,
276747,
1233250,
1294640,
},
["Siegebreaker Missile"] = {
169427,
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
233282,
236418,
256010,
284473,
288127,
292109,
301486,
360723,
360731,
360732,
360735,
360736,
360739,
360741,
367495,
367529,
438009,
443939,
445743,
445749,
470395,
1244523,
1261247,
1271435,
1285773,
1293121,
1293317,
1293324,
1293860,
1293861,
1293862,
1293865,
1295906,
1311814,
1312151,
},
["Fur Item 1"] = {
169437,
},
["Fur Item 2"] = {
169438,
},
["Noxious Eruption"] = {
169445,
174921,
175997,
177145,
},
["Shadow Wings"] = {
169451,
},
["Improved Iron Trap"] = {
169454,
180610,
},
["Deadly Iron Trap"] = {
169456,
180606,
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
["Burning Legion Missive"] = {
169464,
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
["Star Chart"] = {
169468,
177938,
},
["Summon Khadgar - Upgrade Ring"] = {
169473,
},
["Destroy Cannon"] = {
169474,
},
["Channel Shadow"] = {
169475,
440253,
},
["Touch of Shadow"] = {
169476,
170216,
177950,
259998,
279253,
},
["Flames of Azuka"] = {
169485,
169578,
169625,
},
["Hataaru Encounter"] = {
169487,
},
["Steel Maw"] = {
169488,
},
["Goblin Rocket Pack"] = {
169489,
169490,
},
["Devour Essence"] = {
169491,
184773,
184777,
187042,
239833,
239843,
251340,
253102,
253103,
299499,
299504,
328864,
333612,
333616,
333619,
367428,
394333,
394334,
422277,
424367,
455649,
455651,
1215999,
1216000,
1216002,
},
["Blood Bathed"] = {
169492,
},
["Living Leaves"] = {
169494,
169495,
169497,
},
["Deafening Shout"] = {
169498,
191527,
},
["Crowd Scene"] = {
169501,
},
["Speak to Gurgthock"] = {
169505,
179941,
},
["Kill Credit: Damek Bloombeard"] = {
169506,
},
["Blood Powered"] = {
169507,
},
["Imbue Cloth"] = {
169508,
170566,
},
["Start The Trial of Faith"] = {
169509,
},
["Spawn Check"] = {
169510,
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
["Disrupt Frost Enchant"] = {
169515,
},
["Summon Torag Stonefury"] = {
169517,
},
["Poison Barrage"] = {
169519,
169522,
270507,
270508,
449888,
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
["Hurl Seed"] = {
169567,
},
["Blastwave Strike"] = {
169569,
},
["Garrison - Attack - Primals - Leaf Blow"] = {
169573,
},
["Annihilate Armor"] = {
169581,
},
["Enchantment Shatter"] = {
169582,
},
["Red Arrow"] = {
169583,
},
["Serrated Spines"] = {
169584,
},
["Poison Barrel"] = {
169586,
},
["Veil Terokk to Talon Watch"] = {
169588,
},
["Melt Success"] = {
169589,
},
["Clamorous Shriek"] = {
169590,
},
["Maraad Arrival"] = {
169591,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 2 Wave 2 Killed] Breakers"] = {
169592,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 2 Wave 1 Killed] Primals"] = {
169594,
},
["Slippery Slime"] = {
169595,
169597,
},
["Maraad Encounter"] = {
169600,
169646,
},
["Chasten"] = {
169601,
},
["Dragoon"] = {
169605,
},
["Silver Dollar Club"] = {
169606,
},
["Master Scout"] = {
169607,
},
["Swift Recovery"] = {
169608,
169647,
},
["Survivor"] = {
169612,
1306651,
},
["Contender"] = {
169616,
177374,
178854,
178856,
178857,
178858,
},
["Final Gate Horde"] = {
169620,
},
["Garrison - Attack - Primal - Spawn Plant - Trigger Thornbloom"] = {
169624,
},
["Play DP Scene"] = {
169627,
},
["Shadow Dance"] = {
169629,
169630,
185313,
185422,
394029,
394929,
},
["King of the Hill"] = {
169633,
},
["Garrison - Attack - Victory - No Buildings Damaged"] = {
169636,
},
["Garrison - Attack - Victory - No Buildings Damaged - Primals"] = {
169637,
},
["Garrison - Attack - Victory - No Buildings Damaged - Breakers"] = {
169638,
},
["Garrison - Attack - Victory - No Buildings Damaged - Thunderlords"] = {
169639,
},
["Garrison - Attack - Victory - No Buildings Damaged - Shadowmoon"] = {
169640,
},
["Garrison - Attack - Victory - No Buildings Damaged - Iron Horde"] = {
169641,
},
["Garrison - Attack - Victory - No Buildings Damaged - Ogre"] = {
169642,
},
["Garrison - Attack - Victory - No Buildings Damaged - Shadow Council"] = {
169644,
},
["Garrison - Attack - Primal - Spawn Plant - Trigger Thornbloom (Self)"] = {
169645,
},
["Garrison - Attack - Victory - Ecology Primals"] = {
169648,
},
["Garrison - Attack - Victory - Ecology Breakers"] = {
169649,
},
["Mounted"] = {
169650,
227584,
244457,
261963,
270265,
375372,
1229466,
},
["Garrison - Attack - Victory - Ecology Thunderlords"] = {
169651,
},
["Garrison - Attack - Victory - Ecology Shadowmoon"] = {
169652,
},
["Garrison - Attack - Victory - Ecology Iron Horde"] = {
169653,
},
["Betsi Boombasket"] = {
169654,
},
["Garrison - Attack - Victory - Ecology Ogre"] = {
169655,
},
["Garrison - Attack - Victory - Ecology Shadow Council"] = {
169656,
},
["Poisonous Claws"] = {
169657,
169658,
172734,
177141,
},
["Follower: Phylarch the Evergreen"] = {
169659,
169661,
169663,
169664,
},
["Garrosh Intro Horde"] = {
169660,
},
["Reverse Cast Ride Yrel"] = {
169662,
},
["Shield of Flames"] = {
169665,
},
["Draenei Micro Defender"] = {
169666,
},
["Fel Lava Pillar Cosmetic"] = {
169682,
181298,
195751,
208435,
},
["Throw Chakram"] = {
169687,
169689,
169690,
},
["Burning Power"] = {
169691,
169698,
169700,
},
["Whole Pot-Roasted Elekk"] = {
169692,
},
["Molten Corgi"] = {
169695,
},
["Marinated Elekk Steak"] = {
169697,
},
["Seasoned Elekk Ribeye"] = {
169701,
},
["Southshore Mob Scaling Aura"] = {
169704,
},
["Cranky"] = {
169710,
},
["Phylarch Camo"] = {
169713,
},
["Invasive Thornbloom"] = {
169715,
},
["Cosmetic: Dummy Aura - See Thrall Static 002"] = {
169717,
},
["HEADBUTTS!"] = {
169720,
169721,
},
["Volcanic Explosion"] = {
169722,
},
["Volcanic Ground"] = {
169723,
169724,
397505,
},
["Lava Burst Volley"] = {
169725,
},
["Summon - Thrall (Running deeper into Blasted Lands)"] = {
169726,
},
["Trigger Multi Spell - Breadcrumb (Deeper into the Blasted Lands)"] = {
169727,
},
["Primal Spawn"] = {
169728,
},
["Hollowed Shard of the Mountain"] = {
169729,
},
["Brutal Bash"] = {
169733,
},
["Cosmetic: Dummy Aura - See Maraad Static 002"] = {
169735,
},
["Summon - Maraad (Running deeper into Blasted Lands)"] = {
169738,
},
["Trigger Multi Spell - Breadcrumb (Deeper into the Blasted Lands) (Maraad)"] = {
169739,
},
["Blazing Flames"] = {
169741,
169742,
442186,
},
["Spore Controlled"] = {
169743,
},
["Summon Khadgar - Scrying Game"] = {
169745,
},
["Spore Contagion"] = {
169747,
169828,
169829,
},
["Summon Deema"] = {
169748,
},
["Solar Channeling"] = {
169751,
170594,
},
["Righteous Grip"] = {
169754,
},
["Targeted for Elimination"] = {
169759,
},
["Unlocking Alliance Supply Chest"] = {
169760,
},
["Unlocking Horde Supply Chest"] = {
169761,
178292,
},
["Teleport: Iron Docks"] = {
169763,
},
["Teleport: Auchindoun"] = {
169764,
},
["Teleport: Skyreach"] = {
169765,
},
["Teleport: Grimrail Depot"] = {
169766,
},
["Teleport: Overgrown Outpost"] = {
169767,
},
["Teleport: Shadowmoon Burial Grounds"] = {
169768,
396131,
},
["Teleport: Upper Blackrock Spire"] = {
169769,
},
["Teleport: Highmaul"] = {
169770,
},
["Teleport: Blackrock Foundry"] = {
169771,
},
["Wipe Teleport"] = {
169772,
169773,
169977,
169978,
286663,
288396,
288397,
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
["Leg Slash"] = {
169779,
},
["Cosmetic - HoldBow and Shoot C"] = {
169780,
},
["Cosmetic - HoldBow and Shoot A"] = {
169781,
},
["Party"] = {
169785,
247167,
},
["Attack Highest Threat"] = {
169791,
},
["The Trial of Champions: Abandon"] = {
169794,
},
["Catch Up Teleport"] = {
169795,
},
["Fel Fissure"] = {
169797,
169798,
197542,
197573,
197574,
197589,
197765,
197776,
200586,
200587,
212269,
215092,
218885,
218960,
223637,
},
["Under Elevator Teleport"] = {
169799,
169800,
},
["Waning Control"] = {
169801,
},
["Scale 300%"] = {
169802,
},
["Sunburst"] = {
169810,
},
["Copy Image Onto Target"] = {
169817,
},
["Spore Image Spawn Spell"] = {
169818,
169819,
169820,
169821,
169822,
169884,
},
["Release Spores"] = {
169834,
169835,
169836,
169837,
169838,
208939,
208940,
},
["Fel Lava Burst"] = {
169846,
},
["Frozen Snap"] = {
169847,
169848,
169850,
},
["Retrieve Belongings"] = {
169853,
},
["Spore Infection"] = {
169854,
1280873,
1280874,
1280877,
},
["Sha'tari Belongings"] = {
169855,
175616,
},
["Floating Spores"] = {
169856,
169877,
},
["Summon Dr. Hadley Ricard"] = {
169857,
},
["Summon Podlings - 0"] = {
169864,
},
["Transformation Sickness"] = {
169869,
},
["Dark Void Aura"] = {
169870,
},
["Void Explosion Self"] = {
169871,
},
["Summon Pickles"] = {
169875,
},
["Cosmetic Void Omni"] = {
169882,
},
["Spore Evolution"] = {
169885,
169886,
169887,
169888,
169889,
169890,
169891,
},
["All-Seeing Eye"] = {
169902,
185295,
},
["Annihilation Barricade Alliance"] = {
169904,
},
["Annihilation Barricade Garrosh Alliance"] = {
169907,
},
["Annihilation Tower A Alliance"] = {
169908,
},
["Annihilation Tower B Alliance"] = {
169909,
},
["Annihilation Tower D Alliance"] = {
169910,
},
["Demolisher Volley Alliance Cosmetic"] = {
169911,
169912,
},
["We Will Protect You! Alliance"] = {
169914,
},
["Fel Slam"] = {
169917,
169918,
169919,
171236,
171237,
171238,
184334,
187994,
187995,
194979,
205090,
1216947,
},
["Final Gate Alliance"] = {
169921,
},
["Garrosh Intro Alliance"] = {
169922,
},
["Draenor Blacksmithing"] = {
169923,
263009,
264444,
264445,
},
["Draenor Tailoring"] = {
169924,
264626,
264627,
},
["Draenor Leatherworking"] = {
169925,
264588,
264589,
},
["Draenor Jewelcrafting"] = {
169926,
264544,
264545,
},
["Holding Meat"] = {
169927,
},
["Override Interact Radius - 10 Yards"] = {
169928,
},
["Lumbering Swipe"] = {
169929,
169930,
277482,
},
["Spawn Tectus Shards"] = {
169931,
},
["Regroup Alliance"] = {
169934,
},
["Mutated Defender"] = {
169935,
},
["Orukai's Staff"] = {
169936,
},
["Stun Yrel"] = {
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
["Ping Yrel"] = {
169941,
},
["Rocket Boots XTreme"] = {
169942,
},
["Fel Stream"] = {
169943,
},
["Oru'kai's Staff"] = {
169944,
},
["Fungal Enlargement"] = {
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
["Summon Penny"] = {
169953,
172890,
},
["Holding Quill"] = {
169954,
},
["Summon Fungal Brain"] = {
169955,
},
["Anchorite's Rise Kill Credit"] = {
169956,
169957,
169959,
169960,
169961,
},
["Iron Horde Munitions"] = {
169964,
},
["Destroy Pollen Pod"] = {
169965,
},
["Demonic Portal"] = {
169967,
174035,
183004,
186459,
189169,
189170,
189816,
189817,
196982,
226321,
229591,
229599,
229607,
229610,
231809,
247189,
384645,
},
["Temporal Draw"] = {
169970,
},
["Disrupt Time Enchant Target"] = {
169973,
},
["Enter Mole Machine"] = {
169974,
169975,
169983,
170105,
170110,
176639,
176641,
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
280928,
281049,
281586,
281698,
288150,
398460,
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
["Might of the Alliance"] = {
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
["Follower: Admiral Taylor"] = {
169987,
169991,
},
["Disrupt Time Enchant Cast"] = {
169990,
},
["Orukai's Time Anomaly"] = {
169996,
},
["Garrison - Attack - Primals - Mutated Defender Start"] = {
169999,
},
["Cosmetic Ice Thrower"] = {
170002,
},
["Summon Lok'lub"] = {
170004,
170005,
170006,
},
["Cosmetic Frozen Wolves"] = {
170008,
},
["Captive"] = {
170010,
252803,
253048,
259703,
316908,
413100,
1225297,
},
["Soul Crystal"] = {
170011,
171966,
},
["Eat Fruit"] = {
170013,
1285000,
},
["Glowbulb Pollen"] = {
170016,
170017,
170018,
170348,
170349,
},
["Gorgrond - Vine Obstacle - A - Force Cast on Vehicle"] = {
170026,
},
["Summon Duna"] = {
170031,
},
["Golden Lion's Bloom"] = {
170033,
170043,
170075,
},
["Phylarch Escape"] = {
170034,
},
["Blood Ritual Orb Beam"] = {
170044,
187398,
},
["Garrison - Attack - Primals - Mutated Defender Dies"] = {
170045,
},
["TEST Logging (NEW VISUAL)"] = {
170048,
},
["Azuka"] = {
170050,
170056,
},
["Summon Glirin"] = {
170051,
172892,
},
["Dynamite Interstitial"] = {
170055,
},
["Horde 01 Currency Turn-in Everything"] = {
170057,
},
["Smash Crate"] = {
170058,
},
["Override Interact Radius - 7 Yards"] = {
170060,
},
["Flame Charge"] = {
170061,
170063,
170067,
170068,
174873,
174874,
174875,
174876,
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
["Rune Channel"] = {
170070,
170071,
170072,
170073,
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
["Violet Hold Incarceration Rune"] = {
170076,
},
["Summon Stump"] = {
170079,
258413,
},
["Summon Crewman"] = {
170082,
},
["Fire Orchid Pollen"] = {
170083,
170084,
170085,
},
["Time-Tested Knowledge"] = {
170086,
},
["Statue Effect"] = {
170087,
186895,
187967,
1280251,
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
["Force Summoner to Trigger Event"] = {
170090,
},
["Durn Chain Released"] = {
170093,
},
["Summon Kimzee"] = {
170096,
},
["Smuggling Run!"] = {
170097,
170108,
},
["Summon Hotrod"] = {
170100,
},
["Kimzee Transition"] = {
170101,
},
["Oru'kai's Scepter"] = {
170103,
},
["Orukai's Frost Anomaly"] = {
170104,
},
["Orukai's Scepter"] = {
170106,
},
["Durn Chain Left"] = {
170112,
},
["Screen Effect Test - For Tina"] = {
170113,
},
["Burning Trail"] = {
170114,
170118,
170772,
},
["Invisible Targetting Aura"] = {
170115,
},
["Durn Crushes Orcs"] = {
170130,
},
["Draenic Pear"] = {
170131,
},
["Enforce LOD 1"] = {
170133,
},
["Enforce LOD 2"] = {
170134,
},
["Gem Dust"] = {
170140,
},
["Duna Tracking Aura"] = {
170142,
},
["Considering Ice Block"] = {
170144,
},
["Shadowblade Oil"] = {
170145,
},
["Generic - Scale NPC by -50%"] = {
170147,
},
["Disrupt Frost Enchant Cast"] = {
170149,
},
["Boulder Breaking Anim"] = {
170151,
172371,
},
["Shadowblade Blast"] = {
170152,
},
["Lava Slimed"] = {
170153,
},
["Durn Root"] = {
170154,
},
["Ice Channel"] = {
170157,
},
["Feed Void Wolves"] = {
170158,
170168,
},
["Lick"] = {
170159,
256350,
259235,
444946,
},
["Duna Returns to Father"] = {
170160,
},
["Spore Colony Cosmetic"] = {
170165,
170166,
170172,
},
["Despawn Duna"] = {
170167,
},
["Petrified Ancient"] = {
170169,
},
["Ready to Shred"] = {
170174,
},
["Shatter Channel"] = {
170175,
},
["Enveloping Shadows"] = {
170178,
238104,
266216,
298097,
414003,
457902,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 3 Intro] Primals"] = {
170179,
},
["Cold Weather Knowledge"] = {
170184,
},
["Deadly Aim Driver"] = {
170186,
},
["Rending Whirl"] = {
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
["Shrine Proximity"] = {
170198,
},
["Trading Pact"] = {
170200,
},
["Grim Thrust"] = {
170201,
},
["Oru'kai's Frost Aura"] = {
170203,
},
["Oru'kai Frostbolt"] = {
170209,
},
["Cancel Shadow Sight"] = {
170210,
},
["Oru'kai's Arcane Bolt"] = {
170212,
},
["Oru'kai's Temporal Aura"] = {
170213,
},
["Shadow Imposion"] = {
170215,
},
["Lumberjack Disintegration"] = {
170217,
},
["Spreading Darkness"] = {
170218,
170220,
170415,
170420,
},
["Khadgar is Recovering"] = {
170219,
},
["Elemental Fragment"] = {
170221,
},
["Play Legends of Azeroth"] = {
170229,
1296033,
1296060,
},
["Frosty Breath"] = {
170230,
},
["Garrison - Attack - Gronnling Intro Sound"] = {
170231,
},
["Play The Burning Legion"] = {
170232,
1296080,
1296081,
},
["Play Wrath of the Lich King"] = {
170233,
1296090,
1296091,
},
["Play The Shattering"] = {
170234,
1296096,
1296097,
},
["Play Heart of Pandaria"] = {
170257,
1296100,
1296101,
},
["Play A Siege of Worlds"] = {
170264,
1296103,
1296104,
1296112,
},
["Play Stormwind"] = {
170265,
},
["Play High Seas"] = {
170266,
},
["Hogs"] = {
170267,
},
["Hatespark the Tiny"] = {
170268,
},
["Netherspawn, Spawn of Netherspawn"] = {
170269,
},
["Ikky"] = {
170270,
177399,
},
["Sky Fry"] = {
170271,
},
["Dread Dandelion"] = {
170272,
},
["Hydraling"] = {
170273,
},
["Frostwolf Ghostpup"] = {
170274,
},
["Eye of Observation"] = {
170275,
234155,
},
["Soul of the Forge"] = {
170276,
177169,
},
["Son of Sethe"] = {
170277,
},
["Servant of Demidos"] = {
170278,
},
["Puddle Terror"] = {
170279,
},
["Ore Eater"] = {
170280,
},
["Frostwolf Pup"] = {
170281,
},
["Stonegrinder"] = {
170282,
},
["Veilwatcher Hatchling"] = {
170283,
},
["Pygmy Cow (G4BC)"] = {
170284,
},
["Fruit Hunter"] = {
170285,
},
["Bone Wasp"] = {
170286,
},
["Albino River Calf"] = {
170287,
},
["Mechanical Scorpid"] = {
170288,
176732,
},
["Stormwing"] = {
170289,
},
["Pygmy Cow (BSG)"] = {
170290,
},
["Firewing"] = {
170291,
},
["Sky-Bo"] = {
170292,
},
["Garrison - Attack - Gronnling Intro Sound 0"] = {
170294,
},
["Displaced"] = {
170295,
170298,
},
["Create Boombox"] = {
170296,
},
["Double Stomp"] = {
170299,
},
["Stump Stomp"] = {
170300,
},
["Stomp Stump"] = {
170302,
},
["Void Phase Screen Effect"] = {
170304,
},
["Fossil the Petrified"] = {
170309,
},
["Ammunition"] = {
170310,
},
["Yrel Conversation"] = {
170315,
176838,
178710,
},
["Saw Grommash"] = {
170316,
},
["Infernal Impact"] = {
170317,
170318,
170350,
170351,
180954,
185293,
223394,
},
["Accelerated Decay"] = {
170319,
},
["Infection Cure Dummy"] = {
170321,
},
["+5 Ammunition!"] = {
170323,
172874,
},
["+15 Ammunition!"] = {
170324,
},
["Scything Whirl"] = {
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
["Bat Collar"] = {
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
["Summon Kuruk (Shadowmoon)"] = {
170341,
},
["Alliance 00 Currency Turn-in Everything"] = {
170342,
},
["Horde 00 Currency Turn-in Everything"] = {
170343,
},
["Laughing Skull Mask"] = {
170345,
},
["Loot Gavel"] = {
170346,
},
["Core Hound"] = {
170347,
},
["Consuming Nothingness"] = {
170353,
},
["Summon Ore Protector"] = {
170356,
185498,
185776,
},
["Vicious Throw"] = {
170367,
},
["Femur of Improbability"] = {
170368,
},
["Bramble Whirl"] = {
170369,
},
["Cart Summon"] = {
170370,
},
["Earthen Rage"] = {
170374,
170377,
170379,
391632,
451837,
},
["Wield Chakrams"] = {
170378,
},
["[DND]Raise Alchemy Skill"] = {
170380,
},
["Summon Rakthoth"] = {
170382,
},
["Rise of the Flora"] = {
170383,
},
["Forcecast Summon Ore Protector"] = {
170384,
},
["Teleporter Recharging..."] = {
170385,
},
["Engineering TP Aura - Quest Completed - TP Activated"] = {
170386,
},
["Baby Bird: Completion Event"] = {
170387,
},
["Summon Shadowglen Thornshooter"] = {
170388,
},
["Summon Shadowglen Spitter"] = {
170391,
},
["Soul Funnel"] = {
170394,
170396,
175688,
175690,
175691,
},
["Sorka's Prey"] = {
170395,
},
["Rapid Adaptation"] = {
170397,
182073,
},
["Kowalski's Music Box"] = {
170398,
170410,
},
["Diamonds Are Forever Quest Credit"] = {
170399,
},
["Vine Pull"] = {
170400,
170404,
},
["Soul Shackle"] = {
170402,
321005,
321006,
321010,
321952,
},
["Ashran Health Potion"] = {
170403,
},
["Marak's Bloodcalling"] = {
170405,
},
["Personal Rocket Courier"] = {
170406,
},
["Item - Mage T17 Frost 4P Proc Driver"] = {
170408,
},
["Spore Breath"] = {
170411,
},
["Capsule Explosion"] = {
170412,
},
["Foul Totem"] = {
170414,
170416,
170417,
170426,
174845,
},
["Wicked Slash"] = {
170418,
},
["Durotan Conversation"] = {
170419,
},
["Spore Covered"] = {
170421,
},
["Treessassin's Guise"] = {
170425,
},
["Infesting"] = {
170427,
},
["Ogre Boot"] = {
170433,
170450,
},
["Oru'kai's Chill"] = {
170434,
},
["Cutting Loose"] = {
170436,
},
["Create Luminous Shard"] = {
170440,
},
["Arkonite Pylon"] = {
170441,
},
["Create Temporal Crystal"] = {
170443,
},
["Smoke Ring"] = {
170445,
172847,
419731,
419829,
},
["Steam Roll"] = {
170448,
170449,
170464,
170475,
170483,
172351,
},
["Recruit Sappy"] = {
170451,
},
["LeBlanc's Recorder"] = {
170453,
178408,
},
["Shatter Arkonite"] = {
170454,
},
["Talador Tree Illusion"] = {
170455,
},
["Clumsy Swipe"] = {
170456,
},
["Tempest of Blades"] = {
170459,
},
["Arkonite Crystal"] = {
170461,
170462,
},
["Crimson Slash"] = {
170465,
190133,
},
["And Justice for Thrall: Summon Warsong Hit Arrow"] = {
170467,
},
["Spectral Slash"] = {
170468,
189288,
1255570,
1255577,
1262577,
},
["Combine Elemental Runes"] = {
170470,
},
["And Justice for Thrall: Warsong Hit Arrow 01"] = {
170471,
},
["Elixir of Shadows Screen Effect"] = {
170472,
},
["And Justice for Thrall: Warsong Hit Arrow 02"] = {
170473,
},
["Garrison - Attack - Damage Building"] = {
170476,
},
["Entropic Whirl"] = {
170480,
312831,
312832,
312836,
},
["And Justice for Thrall: Warsong Miss Arrow"] = {
170492,
},
["Honorbound"] = {
170493,
},
["Flask of Conquest"] = {
170494,
},
["Swift Riding Crop"] = {
170495,
},
["Grenade Cluster"] = {
170496,
170497,
170498,
},
["Summon Alexi Barov"] = {
170502,
},
["Summon Weldon Barov"] = {
170503,
},
["Bouncing Spore"] = {
170504,
170507,
170508,
170510,
342069,
},
["Garrison: Pet Menagerie"] = {
170506,
},
["And Justice for Thrall: Summon Warsong Miss Arrow"] = {
170513,
},
["Noxious Haze"] = {
170515,
170519,
342109,
342110,
},
["Barov Dummy Visual"] = {
170516,
},
["Flimsy X-Ray Goggles"] = {
170522,
},
["Feral Spirit Windfury Driver"] = {
170523,
},
["X-Ray Vision"] = {
170524,
170525,
177609,
},
["Kill Credit - Grom'kar Dispatch"] = {
170527,
},
["N.U.K.U.L.A.R. Explosion"] = {
170529,
466892,
466957,
},
["Swirling Ashran Potion"] = {
170530,
},
["Summon Frostweed Herb Protector"] = {
170531,
},
["Ashran Prowess"] = {
170532,
170535,
170536,
170537,
170538,
},
["Creature - Fail 95"] = {
170534,
},
["Summon Fireweed Herb Protector"] = {
170539,
},
["Forcecast Summon Fireweed Herb Protector"] = {
170540,
},
["Summon Starflower Herb Protector"] = {
170541,
},
["Forcecast Summon Starflower Herb Protector"] = {
170542,
},
["Summon Talador Orchid Herb Protector"] = {
170543,
},
["Forcecast Summon Talador Orchid Herb Protector"] = {
170544,
},
["Summon Gorgond Flytrap Herb Protector"] = {
170545,
},
["Forcecast Summon Gorgond Flytrap Herb Protector"] = {
170546,
},
["Summon Nagrand Arrowbloom Herb Protector"] = {
170547,
},
["Forcecast Summon Nagrand Arrowbloom Herb Protector"] = {
170548,
},
["Follower: Alexi Barov"] = {
170550,
},
["Follower: Weldon Barov"] = {
170551,
},
["Create Copper"] = {
170552,
},
["Krixel's Wonder Serum"] = {
170553,
170554,
},
["Penny's Flare"] = {
170555,
},
["Flowing Shadows"] = {
170558,
},
["Soul Battery"] = {
170559,
170561,
170576,
},
["Trigger Creature Special 5 Sec"] = {
170560,
},
["Play Scene - Cosmetic Rylak"] = {
170562,
},
["Demi"] = {
170563,
170564,
},
["Arching Swipe"] = {
170565,
},
["Punt Egg"] = {
170568,
170570,
},
["Egged"] = {
170569,
203253,
},
["Chain Grab"] = {
170574,
320678,
},
["Frozen Runeblade Visual"] = {
170575,
},
["Rock Call"] = {
170577,
170603,
170606,
},
["Reaving Shadows"] = {
170578,
},
["Dark Barrier"] = {
170580,
365890,
445013,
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
["Blade Quickening"] = {
170584,
},
["Maelstrom"] = {
170585,
170586,
170587,
170588,
187828,
255832,
255834,
255837,
299785,
343725,
},
["S.O.S. Flare"] = {
170591,
170593,
226748,
285052,
},
["Master's Stance"] = {
170595,
},
["Summon Altauur"] = {
170600,
},
["Call Lumberjacks"] = {
170601,
},
["Heavy Slam"] = {
170607,
357096,
},
["Summon Khadgar - Garona Scene"] = {
170609,
},
["Summon Alexi Barov and Peasants"] = {
170611,
},
["Summon Peons/Lumberjacks Master"] = {
170612,
},
["S.O.S. Flare Visual"] = {
170613,
170649,
},
["Pet Deserter"] = {
170616,
},
["Consuming Void"] = {
170617,
177307,
276767,
306645,
1231327,
1245068,
},
["Malefic Grasp"] = {
170619,
235155,
1261149,
1261153,
1279659,
},
["Reduction in Force Area Trigger"] = {
170623,
},
["Howling Roar"] = {
170625,
},
["Garrison - Attack - Shadowmoon - Summoning Circle 1"] = {
170626,
},
["Glory of the Thunderlord"] = {
170627,
},
["Glory of the Shadowmoon"] = {
170628,
},
["Glory of the Blackrock"] = {
170629,
},
["Glory of the Warsong"] = {
170630,
},
["Glory of the Frostwolf"] = {
170631,
},
["Shrieking Souls"] = {
170633,
},
["0Garrison - Attack - Shadowmoon - Building Void Vortex"] = {
170634,
},
["Dragging Body"] = {
170638,
},
["Penny Quests Complete"] = {
170641,
},
["Glirin Quests Complete"] = {
170642,
},
["Head Hunter"] = {
170644,
170645,
},
["Breaking Apart"] = {
170648,
},
["Void Orb"] = {
170657,
170660,
216455,
216479,
250955,
264902,
264904,
264908,
273467,
273502,
275685,
305524,
314202,
314296,
434950,
448138,
1220602,
1236783,
1236786,
1236787,
1252428,
},
["Generic - Small Cammera Shake on Cast (Players only - 150 yard radius)"] = {
170662,
},
["Water Toss"] = {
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
["Throw Axes"] = {
170673,
},
["Void Channel"] = {
170677,
207512,
207866,
207873,
244806,
274285,
313454,
448586,
},
["Chain Volley"] = {
170679,
170680,
171041,
173043,
},
["Gorgrond - Vine Obstacle - A - Riding Shredder Check"] = {
170688,
},
["Envenomed Blade"] = {
170689,
177940,
177943,
},
["Cosmetic - Earth Dustcloud State"] = {
170690,
},
["Play Anim Kit Mill Treasure Obstacle"] = {
170692,
},
["Create Herb Shipment"] = {
170693,
178655,
},
["Create Mine Shipment"] = {
170696,
178656,
},
["Taladite Crystal"] = {
170700,
170832,
},
["Taladite Recrystalizer"] = {
170701,
173016,
178351,
178381,
178382,
178383,
},
["Taladite Amplifier"] = {
170702,
},
["Greater Taladite Amplifier"] = {
170703,
},
["Glowing Iron Band"] = {
170704,
},
["Shifting Iron Band"] = {
170705,
},
["Whispering Iron Band"] = {
170706,
},
["Glowing Iron Choker"] = {
170707,
},
["Shifting Iron Choker"] = {
170708,
},
["Whispering Iron Choker"] = {
170709,
},
["Glowing Blackrock Band"] = {
170710,
},
["Shifting Blackrock Band"] = {
170711,
},
["Whispering Blackrock Band"] = {
170712,
},
["Glowing Taladite Ring"] = {
170713,
},
["Shifting Taladite Ring"] = {
170714,
},
["Whispering Taladite Ring"] = {
170715,
},
["Glowing Taladite Pendant"] = {
170716,
},
["Shifting Taladite Pendant"] = {
170717,
},
["Whispering Taladite Pendant"] = {
170718,
},
["Critical Strike Taladite"] = {
170719,
},
["Haste Taladite"] = {
170720,
170722,
},
["Mastery Taladite"] = {
170721,
},
["Versatility Taladite"] = {
170723,
},
["Stamina Taladite"] = {
170724,
},
["Greater Critical Strike Taladite"] = {
170725,
},
["Greater Haste Taladite"] = {
170726,
170728,
},
["Greater Mastery Taladite"] = {
170727,
},
["Greater Versatility Taladite"] = {
170729,
},
["Greater Stamina Taladite"] = {
170730,
},
["Upgrades"] = {
170733,
219866,
281376,
},
["Activate Bomb Bots"] = {
170736,
170737,
170739,
},
["Activate Bomb Bot"] = {
170745,
},
["Dark Entropy"] = {
170746,
170747,
170748,
170749,
},
["Enveloping Void"] = {
170752,
},
["Endemic Shadows"] = {
170753,
170754,
170765,
170766,
},
["Magma Crawler Disguise"] = {
170755,
},
["Breath of Shadows"] = {
170757,
219960,
219961,
221249,
221251,
},
["Pet Trainer"] = {
170758,
},
["Goren Egg Trigger"] = {
170760,
},
["Necrosis"] = {
170761,
207346,
216974,
337982,
338085,
360618,
},
["Necrotic Bite"] = {
170762,
172720,
172723,
},
["Abandon Quest - Dirty Rats (Darktide Roost)"] = {
170768,
},
["Drink Flask"] = {
170770,
},
["Swarmleaf Visual"] = {
170771,
},
["Syd the Squid"] = {
170774,
},
["Distilled Essence"] = {
170776,
},
["Symbol of the Void"] = {
170781,
170782,
170783,
170813,
170854,
},
["Disengaging Barrage"] = {
170786,
},
["Ring of Broken Promises"] = {
170788,
},
["Shadowbark Visual"] = {
170789,
},
["Teleport to Shadowmoon Valley"] = {
170790,
},
["Heal Injured Target"] = {
170791,
},
["Essence Copy"] = {
170793,
170795,
170797,
},
["Item - Monk WoD PvP Mistweaver 2P Bonus"] = {
170799,
},
["Abandon Quest Rylak Rescue (Darktide Roost)"] = {
170805,
},
["Protection of Chi-Ji"] = {
170808,
},
["Free Arakkoa Outcast"] = {
170810,
},
["Pool of Pestilence"] = {
170811,
170812,
170867,
170868,
},
["Iron Horde Banner Carrier"] = {
170814,
},
["Summon Rings"] = {
170815,
170817,
203742,
420498,
},
["Cutter Is Near"] = {
170816,
},
["Wind"] = {
170818,
219113,
220515,
250683,
316460,
385446,
1300930,
},
["Void Tempest"] = {
170821,
170826,
},
["Dummy Aura - Hide Rylak - Quest \"A Good Death\""] = {
170822,
},
["Blazing Ring"] = {
170823,
},
["Cancel Dummy Aura - Dummy Aura - Hide Rylak - Quest \"A Good Death\""] = {
170829,
},
["Zorkra's Paranoia"] = {
170830,
},
["Breath of Talador"] = {
170833,
},
["Magma Crawler Illusion"] = {
170839,
},
["Draw Water"] = {
170840,
170849,
},
["Push Action Set to Self"] = {
170841,
},
["Dehydrated"] = {
170842,
},
["Desiccated"] = {
170843,
228105,
},
["Item - Druid WoD PvP Feral 2P Bonus"] = {
170848,
},
["Jealous Kiss"] = {
170852,
},
["Item - Druid WoD PvP Restoration 2P Bonus"] = {
170853,
},
["Item - Paladin WoD PvP Holy 2P Bonus"] = {
170860,
},
["Dessicus Death"] = {
170861,
},
["10 Ring Win Spell"] = {
170862,
},
["25 Ring Win Spell"] = {
170863,
},
["50 Ring Win Spell"] = {
170864,
},
["Adrian Throw Boulder Test Copy"] = {
170865,
},
["Blazing Wings"] = {
170869,
},
["Aqua Eruption"] = {
170872,
},
["Rotting Bolt"] = {
170873,
},
["Blazegrease"] = {
170875,
170876,
},
["Item - Rogue WoD PvP Subtlety 4P Bonus"] = {
170877,
},
["Void Breath"] = {
170878,
215797,
215798,
401448,
401449,
407823,
1231468,
1231470,
1241864,
1241880,
1242353,
1242376,
1242814,
1242816,
1242819,
1242820,
1242821,
1243775,
1243850,
1243853,
1256762,
1256855,
1257607,
1257629,
1259921,
1259923,
1283430,
1286266,
},
["Shadow Shift"] = {
170879,
308575,
334973,
334975,
335269,
},
["Cold Blood"] = {
170882,
182304,
213981,
213983,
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
["+4 Fishing"] = {
170885,
},
["Rook's Lucky Fishing Line"] = {
170886,
},
["Offer Soul"] = {
170887,
},
["Thrashing Maw"] = {
170889,
170890,
170891,
},
["Ango'rosh Sorcerer Stone"] = {
170895,
},
["Stone Empowerment"] = {
170896,
170897,
},
["2H Melee Swing"] = {
170899,
},
["Food & Drink"] = {
170906,
192002,
195472,
225743,
251232,
257427,
257428,
272819,
279739,
297098,
308429,
308433,
318086,
327786,
340109,
360640,
369166,
396921,
452389,
455961,
458739,
460938,
462179,
470284,
470480,
471335,
1232065,
1269916,
1269917,
1284472,
1284501,
1286537,
1290927,
1290928,
1291849,
1291850,
1291851,
1291852,
1291853,
1291854,
1291855,
1291856,
1291857,
1291858,
1291859,
1291860,
1291940,
1291941,
1291942,
1291943,
1291944,
1291945,
1291946,
},
["Tasty Talador Lunch"] = {
170908,
},
["Flight from Outpost to Pinchwhistle Gearworks"] = {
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
["All Wrapped Up"] = {
170932,
246387,
},
["Renewing Radiance"] = {
170934,
171052,
171053,
171055,
},
["Talador Venom"] = {
170935,
170936,
},
["Saberon Cat-Sip"] = {
170937,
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
["Topple Runestone"] = {
170943,
171449,
},
["Transform into Illusion Effigy"] = {
170944,
},
["Summon Raastok Transition"] = {
170945,
},
["Call of the Timewalker"] = {
170946,
},
["Kairoz is Summoned Animation"] = {
170951,
},
["Ping Cutter"] = {
170959,
},
["Time on Our Side"] = {
170962,
},
["Nimbleness"] = {
170965,
},
["The Void"] = {
170969,
361241,
361242,
361501,
361832,
361834,
400659,
},
["The Herd"] = {
170970,
170976,
},
["The Warp"] = {
170971,
},
["The Barbarian"] = {
170972,
},
["Dew Warping"] = {
170973,
},
["Victory Cleanup"] = {
170977,
},
["Sonic Strikes"] = {
170983,
170984,
},
["Sethe"] = {
170985,
170986,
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
["Sething Blood"] = {
170991,
},
["Time Heals All Wounds"] = {
170994,
171004,
},
["A Stitch in Time"] = {
171001,
171003,
},
["General Trigger 6"] = {
171007,
179206,
179396,
259270,
},
["Force Summoner to Trigger Event 6"] = {
171008,
},
["Malignant Growth"] = {
171009,
171010,
274576,
274577,
274582,
274664,
322304,
1322739,
1322745,
1322788,
1323021,
1323041,
},
["Burning Presence"] = {
171011,
171012,
417806,
418974,
418978,
418985,
423463,
1297064,
1297065,
1305901,
1305902,
},
["Invigorating Growth"] = {
171013,
171016,
},
["Wrecked Hotrod State"] = {
171015,
},
["Archmagi Armor"] = {
171019,
},
["Fungal Smash"] = {
171020,
},
["Torch Magic"] = {
171021,
},
["Mighty Roar"] = {
171022,
235748,
270628,
273074,
377347,
392435,
416868,
416870,
},
["Blaze Magic"] = {
171023,
},
["Fiery Nether Blast"] = {
171030,
},
["Flee Cleanup"] = {
171035,
},
["Iron Warcry"] = {
171036,
173042,
},
["Smoldering Charge"] = {
171037,
171038,
171040,
},
["Deck-Clearing Barrage"] = {
171039,
},
["Impaling Thrust"] = {
171047,
},
["Update Phase Shift and Interactions"] = {
171048,
240879,
240882,
264261,
1290177,
},
["Pet Battles - Blessed Hammer"] = {
171050,
},
["Devouring Void"] = {
171057,
450801,
1228179,
1228181,
1228182,
1228184,
1228194,
1236689,
1236690,
1236991,
1258585,
1258586,
1267104,
1267105,
1267111,
},
["Void Implosion"] = {
171059,
},
["Rising Heat"] = {
171063,
311362,
311364,
357194,
371955,
},
["Call Abyssal"] = {
171064,
},
["Fel Immolation Aura"] = {
171067,
171328,
},
["Entropic Shield"] = {
171070,
},
["Snake Firework"] = {
171074,
171083,
171100,
171101,
},
["Cancel Entropic Shield"] = {
171075,
},
["Exsteaminate"] = {
171078,
},
["Improved Revive Battle Pets"] = {
171081,
},
["Coalesce the Void"] = {
171088,
171089,
171091,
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
1246506,
1288868,
},
["Water Globe"] = {
171102,
171106,
225183,
},
["Black Fire"] = {
171103,
},
["Aqua Splash"] = {
171107,
},
["Reverse Cast Copy Threat List to Target"] = {
171108,
233140,
},
["Item - Shaman WoD PvP Elemental 2P Bonus"] = {
171109,
},
["Flame Pillar"] = {
171110,
171111,
},
["Fiery Heat"] = {
171112,
},
["Garrison - Attack - Shadowmoon - Summon Circle Beam"] = {
171113,
174808,
},
["Lovebird Hatchling"] = {
171118,
},
["Ogre Traps Sound"] = {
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
["Jagged Spear"] = {
171132,
},
["Elemental Welder"] = {
171133,
},
["Garrison - Attack - Shadowmoon - Summoning Circle Spawn In"] = {
171137,
},
["Shadow Lock"] = {
171138,
171139,
171140,
},
["Item - Priest WoD PvP Discipline 4P Bonus"] = {
171141,
},
["Item - Priest WoD PvP Holy4P Bonus"] = {
171142,
},
["Void Skies"] = {
171143,
171144,
171145,
},
["Item - Priest WoD PvP Shadow 2P Bonus"] = {
171146,
},
["Garrison - Attack - Shadowmoon - Void attacking Structure"] = {
171147,
},
["Garona's Fel Poisoning"] = {
171149,
176091,
},
["Item - Priest WoD PvP Shadow 4P Bonus"] = {
171151,
},
["Item - Priest WoD PvP Holy 2P Bonus"] = {
171158,
},
["Crushing Vines"] = {
171159,
},
["Summon Weldon Barov and Peasants"] = {
171160,
},
["Holy Focus"] = {
171162,
},
["Red Wooden Sled"] = {
171164,
192060,
},
["Wilting Incandescence"] = {
171166,
171168,
},
["Item - Mage WoD PvP Fire 4P Bonus"] = {
171169,
},
["Firestarter"] = {
171170,
205026,
378963,
425153,
},
["Immolating Embers"] = {
171171,
171174,
171177,
171179,
171181,
},
["Poison Antidote"] = {
171173,
},
["Perky Blaster"] = {
171182,
171184,
},
["Garrison - Attack - Shadowmoon - Summoning Circle Controller"] = {
171188,
},
["Garrison - Attack - Shadowmoon - Summon Circle - Despawn Nearby Nodes"] = {
171190,
},
["Toxis Slimemold Squished"] = {
171191,
},
["Follower: Soulbinder Tuulani"] = {
171192,
},
["Absolute Inferno"] = {
171194,
171196,
},
["Engineering TP Aura - Flavor - Player Left Elodor"] = {
171195,
},
["Wicked Curse"] = {
171197,
171486,
171488,
},
["Intensified Embers"] = {
171200,
},
["Follower: Aeda Brightdawn"] = {
171202,
},
["Garrison - Attack - Shadowmoon - Summoning Circle Spawn Aura"] = {
171203,
},
["Remove Hide"] = {
171204,
},
["Load Crate"] = {
171209,
},
["Follower: Defender Illona"] = {
171221,
},
["Mystical Spring Bouquet"] = {
171222,
},
["Portal Effect: Shattered Landing, Horde"] = {
171229,
},
["Summon Kenos - Mid Point Cosmetics"] = {
171230,
},
["Scroll of Storytelling"] = {
171234,
},
["Garrison - Shadowmoon - Spawn Skeleton 1"] = {
171235,
},
["[DND] Embedded Gold Icon"] = {
171242,
},
["Follower: Ahm"] = {
171244,
},
["Scroll of Invisibility"] = {
171245,
255878,
},
["Scroll of Town Portal"] = {
171247,
259731,
270819,
278212,
299697,
299699,
302809,
302810,
1263901,
},
["Portal Effect: Shattered Beachhead, Alliance"] = {
171248,
},
["Scroll of Protection"] = {
171249,
},
["Scroll of Speed"] = {
171250,
},
["Garrison - Attack - Shadowmoon - Summon Building Damaged Tracker"] = {
171251,
},
["Launch Daily Max-Level Choice"] = {
171252,
172141,
},
["Garrison Hearthstone"] = {
171253,
},
["Tracking Quest - Frostfire Bloodmaul Compound"] = {
171254,
171312,
},
["Tracking Quest - Shadowmoon Darktide Roost"] = {
171255,
171318,
},
["Launch Choice: Frostfire Bloodmaul vs. Shadowmoon Rylak"] = {
171257,
},
["Journeying Helm"] = {
171260,
},
["Journeying Robes"] = {
171261,
},
["Journeying Slacks"] = {
171262,
},
["Traveling Helm"] = {
171263,
},
["Traveling Tunic"] = {
171264,
},
["Traveling Leggings"] = {
171265,
},
["Leather Refurbishing Kit"] = {
171266,
173362,
},
["Powerful Burnished Cloak"] = {
171267,
},
["Nimble Burnished Cloak"] = {
171268,
},
["Brilliant Burnished Cloak"] = {
171269,
},
["Supple Shoulderguards"] = {
171270,
},
["Supple Helm"] = {
171271,
},
["Supple Leggings"] = {
171272,
},
["Supple Gloves"] = {
171273,
},
["Supple Vest"] = {
171274,
},
["Supple Bracers"] = {
171275,
},
["Supple Boots"] = {
171276,
},
["Supple Waistguard"] = {
171277,
},
["Wayfaring Shoulderguards"] = {
171278,
},
["Wayfaring Helm"] = {
171279,
},
["Wayfaring Leggings"] = {
171280,
},
["Wayfaring Gloves"] = {
171281,
},
["Wayfaring Tunic"] = {
171282,
},
["Wayfaring Bracers"] = {
171283,
},
["Wayfaring Boots"] = {
171284,
},
["Wayfaring Belt"] = {
171285,
},
["Burnished Essence"] = {
171286,
},
["Greater Burnished Essence"] = {
171287,
},
["Burnished Leather Bag"] = {
171288,
},
["Burnished Mining Bag"] = {
171289,
},
["Burnished Inscription Bag"] = {
171290,
},
["Riding Harness"] = {
171291,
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
["Shadow Spit"] = {
171329,
330435,
1261180,
},
["Kenos Summon - Cosmetic Vortex"] = {
171330,
},
["Pillaging Flames"] = {
171331,
171332,
171335,
},
["Lunar Bolt"] = {
171336,
1261700,
1263137,
},
["Cosmetic - Kenos Summon - MRN"] = {
171337,
},
["Call Peons"] = {
171338,
},
["Hydra Egg"] = {
171339,
265554,
},
["Destroy Trap"] = {
171340,
},
["Twist Reality"] = {
171342,
302669,
302670,
},
["Negate"] = {
171343,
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
["Molten Path"] = {
171352,
},
["Sledgehammer"] = {
171353,
299438,
314611,
},
["Enflame"] = {
171354,
171430,
351109,
351110,
},
["Cured Ride Vehicle"] = {
171356,
},
["Kimzee's Flying Machine - Cured Infected"] = {
171357,
},
["Generic - Anim Replacement Set (Run/Sprint --> Roll)"] = {
171358,
},
["Shredding Bite"] = {
171359,
171371,
387049,
},
["Kimzee's Flying Machine - Cured Infected 2"] = {
171360,
},
["Painted Egg"] = {
171361,
171363,
171376,
},
["Sulfur Cloud"] = {
171362,
171364,
},
["Garrison - Attack - Shadowmoon - Summon Circle Controller Beam"] = {
171365,
},
["Arcane Prison"] = {
171366,
171368,
171369,
171370,
174850,
229150,
238318,
238320,
238321,
238322,
238323,
398947,
1237728,
},
["Replace Glowing Hearthstone"] = {
171367,
},
["Gorebound Fetish"] = {
171374,
},
["Item - Warlock WoD PvP Affliction 2P Bonus"] = {
171377,
},
["Item - Warlock WoD PvP Affliction 4P Bonus"] = {
171379,
},
["Demonic Empowerment"] = {
171380,
172681,
172682,
193396,
253430,
},
["Item - Shaman WoD PvP Restoration 2P Bonus"] = {
171381,
},
["Spiritual Vigor"] = {
171382,
},
["Item - Warlock WoD PvP Destruction 2P Bonus"] = {
171383,
},
["Destroy Rope"] = {
171387,
},
["Punt Podling"] = {
171389,
174732,
},
["Burnished Leather"] = {
171391,
171713,
},
["Item - Warlock WoD PvP Demonology 2P Bonus"] = {
171393,
174610,
},
["Rope Spike"] = {
171395,
},
["Demonic Fortitude"] = {
171397,
386617,
},
["Chain Myself"] = {
171399,
181963,
182255,
},
["Chains"] = {
171401,
184656,
241787,
241803,
246367,
248226,
255910,
267947,
286374,
286375,
287512,
287514,
298148,
298158,
298213,
298215,
317648,
319991,
324505,
326933,
331010,
334216,
334223,
334252,
334254,
346089,
346090,
346091,
346092,
346093,
346094,
347493,
347500,
351696,
370868,
370872,
370873,
376032,
},
["Summon Rope Spike"] = {
171403,
},
["Item - Warlock WoD PvP Demonology 2P Bonus (Low HP Buff)"] = {
171404,
},
["Crashing Stone"] = {
171405,
171407,
171410,
184062,
184063,
413387,
},
["Item - Druid WoD PvP Guardian 2P Bonus"] = {
171408,
},
["Interrupt Channeling Players"] = {
171413,
},
["Booty Bomb"] = {
171415,
171416,
171417,
171423,
171424,
171426,
171428,
171437,
171439,
},
["Destroy Rope Cosmetic"] = {
171419,
},
["Gear Grease Fried Filet"] = {
171421,
},
["Fiery Detonation"] = {
171425,
244709,
249210,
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
["Gorestrider Gronnling"] = {
171436,
},
["Kalandrios' Winds"] = {
171441,
},
["Molten Bite"] = {
171444,
},
["Item - Monk WoD PvP Brewmaster 4P Bonus"] = {
171445,
},
["Sea Mine Visual"] = {
171447,
},
["High Explosive Grenade"] = {
171448,
171451,
172620,
172666,
177123,
177124,
177125,
178296,
178297,
178298,
178299,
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
["The Eye of Aman'thul"] = {
171458,
206508,
206509,
206978,
209107,
227081,
227302,
227304,
227310,
227320,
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
227743,
227745,
227749,
227750,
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
["Fel Charge"] = {
171459,
171461,
171466,
219294,
232215,
235919,
235920,
},
["Summon Goblins"] = {
171464,
},
["Sliver Barrage"] = {
171467,
171468,
171469,
},
["\"Mad Alchemist\" Costume"] = {
171470,
},
["Flying Machine Dismount - Kimzee"] = {
171472,
},
["Empty Void Crystal"] = {
171473,
},
["Logging Relearn Master"] = {
171474,
},
["Void Essence"] = {
171477,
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
["Item - Hunter WoD PvP Beast Mastery 4P Bonus"] = {
171478,
171481,
171482,
171483,
171484,
174519,
174520,
},
["\"Lil' Starlet\" Costume"] = {
171479,
},
["Sea Mine Explosion"] = {
171485,
177814,
},
["Consuming Arc"] = {
171487,
},
["Item - Druid WoD PvP Guardian 4P Bonus"] = {
171489,
},
["Solar Infusion Beam Only"] = {
171490,
},
["Savage Mending"] = {
171491,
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
["Solar Infusion Beam w/ Target State"] = {
171497,
},
["Call Aqua Spirits"] = {
171498,
171499,
},
["Bush Chicken"] = {
171500,
},
["Play Client-Side Scene: Bony Xuk vs. Magnaron"] = {
171501,
},
["Climb Ladder"] = {
171502,
1263385,
1263386,
},
["Aqua Detonation"] = {
171504,
},
["Pirate Hat Visual"] = {
171506,
},
["Cosmetic Solar Explosion"] = {
171507,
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
["Summon Luma"] = {
171512,
},
["6.0 Pet Battles - Pet Supplies"] = {
171513,
178508,
},
["Aquatic Battle-Training Stone"] = {
171515,
},
["Dragonkin Battle-Training Stone"] = {
171516,
},
["Humanoid Battle-Training Stone"] = {
171517,
},
["Flying Battle-Training Stone"] = {
171518,
},
["Undead Battle-Training Stone"] = {
171519,
},
["Critter Battle-Training Stone"] = {
171520,
},
["Magic Battle-Training Stone"] = {
171521,
},
["Elemental Battle-Training Stone"] = {
171522,
},
["Mechanical Battle-Training Stone"] = {
171523,
},
["Flawless Battle-Training Stone"] = {
171525,
},
["Acid Pool"] = {
171530,
171533,
239208,
239209,
239210,
313672,
316047,
316049,
438956,
},
["Summon Shadowmoon Ancestor"] = {
171531,
171532,
},
["Gate Teleport 01"] = {
171534,
},
["Gate Teleport 02"] = {
171535,
},
["Lunar Shower"] = {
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
["Reaping Whirl"] = {
171537,
},
["Cancel Summon Dummy Aura"] = {
171538,
},
["Redeeming Soul"] = {
171541,
},
["Worker's Solidarity"] = {
171543,
171545,
},
["Thistle Tail Fruit"] = {
171548,
},
["Cozy Bonfire"] = {
171549,
},
["Rylak Egg Smashed"] = {
171550,
},
["Blazing Cindercrawler"] = {
171552,
},
["Burning Defender"] = {
171554,
},
["Raid Marker 6"] = {
171555,
},
["Raid Marker 7"] = {
171556,
},
["Raid Marker 8"] = {
171557,
},
["Spirit of Vengeance"] = {
171567,
185296,
185304,
185312,
185318,
185320,
197442,
197803,
197804,
},
["Spring-loaded Spike Trap"] = {
171571,
171572,
},
["Spirit of Sorrow"] = {
171573,
},
["Spirit of Peace"] = {
171574,
},
["Spirit of Anxiety"] = {
171575,
},
["Throw Massive Ammo Cache"] = {
171580,
171583,
},
["Firestorm Breath"] = {
171581,
171582,
171590,
},
["Kimzee Spawn"] = {
171587,
},
["Summon Faerie Dragon Flight Taxi to Scenario"] = {
171589,
},
["Crescent Moon"] = {
171591,
171592,
401122,
},
["Summon Laughing Ravager Flight Taxi to Scenario"] = {
171593,
},
["Remove Flying Machine"] = {
171594,
},
["Portal to Shadowmoon Valley"] = {
171595,
396417,
},
["Portal to Frostfire Ridge"] = {
171596,
},
["Portal to Spires of Arak"] = {
171597,
1277390,
},
["Warm Up Gorgrond Scenario"] = {
171598,
},
["Ritual of Siphoning"] = {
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
["Rapid Disassembly Tag"] = {
171603,
},
["Rapid Disassembly"] = {
171604,
},
["Love Ray"] = {
171607,
},
["Sound"] = {
171608,
193726,
237731,
255362,
334416,
371041,
378212,
378219,
},
["Gorgrond Finale"] = {
171610,
172526,
172535,
176740,
176741,
176743,
},
["Creeping Soul"] = {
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
["Inferno Totem"] = {
171613,
},
["Lovely Fireworks"] = {
171615,
},
["Witherhide Cliffstomper"] = {
171616,
},
["Trained Icehoof"] = {
171617,
},
["Ancient Leatherhide"] = {
171618,
},
["Tundra Icehoof"] = {
171619,
},
["Bloodhoof Bull"] = {
171620,
},
["Ironhoof Destroyer"] = {
171621,
},
["Mottled Meadowstomper"] = {
171622,
},
["Trained Meadowstomper"] = {
171623,
},
["Shadowhide Pearltusk"] = {
171624,
},
["Dusty Rockhide"] = {
171625,
},
["Armored Irontusk"] = {
171626,
},
["Blacksteel Battleboar"] = {
171627,
},
["Rocktusk Battleboar"] = {
171628,
},
["Armored Frostboar"] = {
171629,
},
["Armored Razorback"] = {
171630,
},
["Frostplains Battleboar"] = {
171632,
},
["Wild Goretusk"] = {
171633,
},
["Domesticated Razorback"] = {
171634,
},
["Giant Coldsnout"] = {
171635,
},
["Great Greytusk"] = {
171636,
},
["Trained Rocktusk"] = {
171637,
},
["Trained Riverwallow"] = {
171638,
},
["Cosmetic - Dead Bird"] = {
171639,
},
["50 Aura Win Spell"] = {
171643,
},
["25 Aura Win Spell"] = {
171644,
},
["10 Aura Win Spell"] = {
171645,
},
["Font of Power"] = {
171646,
171651,
227054,
227055,
},
["Iron Cannon Debris"] = {
171650,
},
["Rapid-Fire Rockets"] = {
171654,
171659,
},
["Choose Follower: Rangari Chel"] = {
171655,
},
["Choose Follower: Apprentice Artificer Andren"] = {
171656,
},
["Choose Follower: Vindicator Onaala"] = {
171657,
},
["Toxic Chomp"] = {
171658,
1217336,
},
["Filled with Power"] = {
171660,
},
["Choose Follower: Abandon Quest"] = {
171661,
178302,
},
["Choose Follower: Finalize Choice"] = {
171662,
178301,
},
["Generate Cannon Debris"] = {
171663,
171667,
171670,
},
["Iron Cannon Debris Missile"] = {
171665,
171668,
171671,
},
["PRINT ALL INCOMING SPELLS"] = {
171687,
},
["Truesteel Ingot"] = {
171690,
171718,
},
["Smoldering Helm"] = {
171691,
},
["Smoldering Breastplate"] = {
171692,
},
["Smoldering Greaves"] = {
171693,
},
["Steelforged Greataxe"] = {
171694,
},
["Steelforged Saber"] = {
171695,
},
["Steelforged Dagger"] = {
171696,
},
["Steelforged Hammer"] = {
171697,
},
["Steelforged Shield"] = {
171698,
},
["Truesteel Grinder"] = {
171699,
173347,
},
["Truesteel Pauldrons"] = {
171700,
},
["Truesteel Helm"] = {
171701,
},
["Truesteel Greaves"] = {
171702,
},
["Truesteel Gauntlets"] = {
171703,
},
["Truesteel Breastplate"] = {
171704,
},
["Truesteel Armguards"] = {
171705,
},
["Truesteel Boots"] = {
171706,
},
["Truesteel Waistguard"] = {
171707,
},
["Truesteel Essence"] = {
171708,
},
["Greater Truesteel Essence"] = {
171709,
},
["Steelforged Essence"] = {
171710,
},
["Greater Steelforged Essence"] = {
171711,
},
["Grenade Explosion"] = {
171719,
},
["Lob Grenade"] = {
171720,
},
["Demonic Ascendance"] = {
171721,
},
["Wand of Neutralization"] = {
171722,
},
["Wand of Mana Stealing"] = {
171723,
173001,
},
["Zone Aura - Test Aura"] = {
171724,
},
["Wand of Lightning Shield"] = {
171725,
},
["Apexis Turret Exit Spell"] = {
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
["Summon Ahm"] = {
171734,
},
["Poodad Fling"] = {
171739,
},
["Nat's Hookshot Bait"] = {
171740,
},
["Cancel Hookshot Bait Aura"] = {
171741,
},
["Follower: Nat Pagle"] = {
171742,
},
["Virulent Toxin"] = {
171747,
},
["Lost Spirit Visual"] = {
171748,
},
["Shatter Darkstone"] = {
171749,
},
["Darkstone Feedback"] = {
171750,
},
["Shard of Hatred"] = {
171751,
171762,
171763,
},
["Ritual of the Void"] = {
171754,
171755,
171757,
},
["Stout Alemental"] = {
171758,
},
["Steamworks Sausage Grill"] = {
171760,
},
["Brewfest Banner"] = {
171761,
},
["[DND] Seal"] = {
171765,
},
["Flying State Check Aura"] = {
171766,
},
["Reading"] = {
171767,
172524,
172694,
180437,
188192,
188872,
210401,
215272,
215278,
215298,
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
303993,
310659,
312393,
317901,
343890,
352486,
353824,
354222,
356203,
356208,
356214,
356215,
356216,
356258,
356373,
356615,
356716,
359657,
359658,
359706,
366983,
371883,
376362,
377712,
383901,
383902,
383903,
383904,
383905,
383906,
383907,
383908,
383909,
383910,
383911,
389743,
395613,
396727,
426210,
427693,
450934,
450935,
450936,
450937,
450938,
450940,
450942,
450943,
450944,
450945,
450947,
470494,
1228282,
1254495,
1255692,
1259300,
1259301,
1259302,
1259303,
1259305,
1259306,
1259307,
1259308,
1259309,
1259310,
1259313,
1303861,
},
["Incantation of Protection"] = {
171768,
171781,
},
["Join Ritual"] = {
171770,
},
["Blixthraz Cannon"] = {
171772,
},
["Pineapple Lounge Cushion"] = {
171775,
},
["Fuzzy Green Lounge Cushion"] = {
171776,
},
["Roardan Tier Checker"] = {
171778,
},
["Zhevra Lounge Cushion"] = {
171779,
},
["Safari Lounge Cushion"] = {
171780,
},
["Crashin' Thrashin' Shredder Controller"] = {
171782,
},
["Incantation of Supremacy"] = {
171783,
},
["Stored Projection"] = {
171785,
},
["Poison Belch"] = {
171786,
171790,
171904,
174990,
174992,
},
["Incantation of Rapidity"] = {
171787,
},
["Stun Stored Projection"] = {
171789,
},
["Deactivate"] = {
171796,
244026,
244027,
244028,
334072,
432242,
1277830,
1286388,
1291481,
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
["Glyph of the Sun"] = {
171803,
182158,
},
["Positive"] = {
171804,
},
["Sapphire Riverbeast"] = {
171824,
},
["Mosshide Riverwallow"] = {
171825,
},
["Mudback Riverbeast"] = {
171826,
},
["Hellfire Infernal"] = {
171827,
},
["Solar Spirehawk"] = {
171828,
},
["Shadowmane Charger"] = {
171829,
},
["Swift Breezestrider"] = {
171830,
},
["Trained Silverpelt"] = {
171831,
},
["Breezestrider Stallion"] = {
171832,
},
["Pale Thorngrazer"] = {
171833,
},
["Vicious War Ram"] = {
171834,
},
["Vicious War Raptor"] = {
171835,
},
["Garn Steelmaw"] = {
171836,
},
["Warsong Direfang"] = {
171837,
},
["Armored Frostwolf"] = {
171838,
},
["Ironside Warwolf"] = {
171839,
},
["Coldflame Infernal"] = {
171840,
},
["Trained Snarler"] = {
171841,
},
["Swift Frostwolf"] = {
171842,
},
["Smoky Direwolf"] = {
171843,
},
["Dustmane Direwolf"] = {
171844,
},
["Warlord's Deathwheel"] = {
171845,
},
["Champion's Treadblade"] = {
171846,
},
["Cindermane Charger"] = {
171847,
},
["Challenger's War Yeti"] = {
171848,
},
["Sunhide Gronnling"] = {
171849,
},
["Llothien Prowler"] = {
171850,
},
["Garn Nighthowl"] = {
171851,
},
["Rally!"] = {
171853,
171855,
177847,
177848,
},
["Demonspeaker Visual"] = {
171854,
},
["Stinging Bolt"] = {
171859,
},
["Destroying Supplies"] = {
171860,
},
["Meddle"] = {
171864,
},
["Poison Gas"] = {
171871,
175187,
},
["Grasping Thorns"] = {
171873,
263891,
},
["Servo-Jump"] = {
171874,
171875,
},
["Create Shipment - Blacksmithing - Intro Quest"] = {
171885,
173056,
},
["Tainted Heal"] = {
171886,
},
["Force LOD low"] = {
171887,
},
["Solar Slam"] = {
171889,
},
["The Sun"] = {
171891,
},
["Shredding Net"] = {
171892,
},
["Big Frostfire Gun Kill Credit"] = {
171895,
},
["Summon Nisha Flight to Fissure of Fury"] = {
171896,
171898,
},
["Create Garrison"] = {
171903,
171910,
171976,
171977,
309391,
316229,
322277,
},
["Upgrade Garrison"] = {
171905,
171913,
},
["Touch the Void"] = {
171907,
},
["Shadowy Defenses"] = {
171908,
},
["Cursed Birman"] = {
171912,
},
["Widget the Departed"] = {
171915,
},
["Earth! Rise!"] = {
171923,
},
["Temporal Anomaly FX"] = {
171925,
},
["Shattered Hand Trap"] = {
171927,
171931,
171932,
171994,
},
["Bone Cleaver"] = {
171928,
},
["\"Yipp-Saron\" Costume"] = {
171930,
},
["Learn Blueprints"] = {
171936,
171939,
171940,
171954,
171955,
},
["Finalize Buildings"] = {
171942,
171944,
172384,
172385,
174881,
174882,
},
["Flesh Rend"] = {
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
["Ride Iron Demolisher"] = {
171956,
},
["Exquisite Lich King Costume"] = {
171958,
},
["Create Shipment - Blacksmithing - Shipment"] = {
171959,
173066,
},
["Summon Private Tristan"] = {
171960,
},
["Magic Quill"] = {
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
["Crystal Death"] = {
171969,
},
["Grant Followers"] = {
171971,
171972,
171978,
171979,
},
["The Crystal Blade of Torvath"] = {
171973,
},
["Taxi: Shadowmoon Garrison to Ashran Staging Area"] = {
171974,
},
["Grimoire of Synergy"] = {
171975,
},
["Demonic Synergy"] = {
171982,
},
["Untieing"] = {
171983,
},
["Channel Arcane"] = {
171984,
204625,
366750,
},
["Consume Rylak"] = {
171985,
171986,
171988,
},
["Hold Potion"] = {
171987,
175959,
333186,
1232222,
},
["Indoctrinate"] = {
171991,
172013,
},
["Rylak Egg Bloody Explosion (Green, target Object)"] = {
171995,
},
["Large Rylak Egg Bloody Explosion (Green, target Object)"] = {
171996,
},
["Slime Costume"] = {
172003,
172004,
},
["Blistering Bolt"] = {
172005,
264971,
},
["Ghoul Costume"] = {
172006,
172008,
},
["Abomination Costume"] = {
172009,
172010,
},
["Consume Void"] = {
172011,
},
["Choking Fumes"] = {
172014,
172024,
},
["Geist Costume"] = {
172015,
172017,
},
["Enslaver Spawn Cosmetics"] = {
172016,
},
["Stingtail Venom"] = {
172019,
172023,
},
["Spider Costume"] = {
172020,
172022,
},
["Blooming Rose"] = {
172027,
172045,
},
["Hold Bread Basket"] = {
172032,
},
["Have Not completed Quest 34355 Invisiblity 25"] = {
172036,
},
["Climb Rope"] = {
172037,
191253,
291202,
},
["Luchador Costume"] = {
172039,
},
["Destroying Portal"] = {
172041,
184693,
200598,
},
["Bone Skewer"] = {
172042,
},
["Final Strike"] = {
172046,
328927,
1259096,
},
["Purple Phantom"] = {
172047,
172048,
},
["Santo's Sun"] = {
172049,
172050,
},
["Night Demon"] = {
172051,
172052,
},
["Snowy Owl"] = {
172053,
172054,
},
["Have Not completed Quest 34355 See Invisible 25"] = {
172055,
},
["Quick Punch"] = {
172057,
172614,
},
["Stonebolt Volley"] = {
172058,
},
["Summon Reanimated Bones"] = {
172059,
},
["Carry Broken Sword"] = {
172063,
},
["Summon Iron Ambusher"] = {
172064,
172065,
},
["Radiating Poison"] = {
172066,
172069,
},
["Carry Heated Sword"] = {
172067,
},
["Amorphic Cognitor"] = {
172068,
172709,
172945,
173250,
178901,
},
["Carry New Sword"] = {
172072,
},
["Meteoric Earthspire"] = {
172073,
172110,
},
["Boomstick Boom"] = {
172074,
172075,
},
["Have completed Quest 34355 Invisiblity 26"] = {
172076,
},
["Crystalline Burst"] = {
172077,
172108,
172109,
339693,
},
["Summon Nightshade Wraith"] = {
172079,
},
["Have completed Quest 34355 See Invisible 26"] = {
172080,
},
["Borrowed Thoughts"] = {
172084,
},
["Stored Thoughts"] = {
172089,
},
["Reality Bubble"] = {
172090,
},
["Cancel Aura 172076"] = {
172091,
},
["Play Quest Intro"] = {
172095,
},
["Peon's Mining Pick"] = {
172100,
},
["Activate Ziri'ak"] = {
172102,
},
["Advance Scenario"] = {
172103,
},
["Gorepetal's Gentle Grasp"] = {
172107,
},
["Mana Volley"] = {
172111,
172112,
},
["Free Prisoners"] = {
172113,
1249239,
},
["Earthen Thrust"] = {
172115,
},
["Reconstitution"] = {
172116,
172126,
1260918,
1260919,
},
["Cloying Incense"] = {
172117,
},
["Lean Against Shovel"] = {
172121,
},
["Laughing Skull Mask Visual"] = {
172123,
295918,
},
["Summon Post"] = {
172124,
},
["Rope Binds"] = {
172125,
},
["I'm Being Attacked!"] = {
172134,
},
["Night-Twisted Covenant"] = {
172138,
},
["Shivarra"] = {
172143,
172144,
242811,
},
["Summon Void Fragment"] = {
172151,
},
["Unstable Void Portal"] = {
172152,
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
},
["Awaken the Dead"] = {
172158,
172436,
172437,
178433,
178434,
266167,
266176,
},
["Atrophying Energy"] = {
172159,
},
["Void Shards"] = {
172161,
172162,
175175,
175176,
176875,
371834,
1266647,
1266648,
},
["Extract Charge"] = {
172175,
174399,
},
["Charge Extracted"] = {
172177,
174408,
},
["Temporal Juxtaposition - OnAbandon"] = {
172180,
},
["Aqua Ball"] = {
172182,
},
["A Nakada Special"] = {
172183,
},
["Test Subject"] = {
172184,
192478,
},
["Jettison"] = {
172192,
172195,
},
["Providing Assistance..."] = {
172258,
},
["Eye of Anzu"] = {
172318,
172665,
172668,
179202,
181492,
181496,
185128,
},
["Seraphim"] = {
172320,
172321,
},
["Teleport Down"] = {
172323,
},
["Rylak-Seeking-Missiles"] = {
172324,
179948,
},
["Botani Nature Cosmetic Channel"] = {
172325,
},
["Ride Darktide Rylakinator-3000"] = {
172326,
},
["Set Self to Normal Phase"] = {
172329,
},
["Crate Exposion"] = {
172331,
},
["Follower: Meatball"] = {
172335,
232004,
330698,
},
["Furious Winds"] = {
172336,
172337,
184920,
221202,
221204,
228887,
},
["Bend Reality"] = {
172338,
172339,
},
["Ride Cannon Controls"] = {
172340,
},
["Call Furious Winds"] = {
172341,
},
["Ride Iron Turret"] = {
172342,
},
["Play Third Clue"] = {
172344,
},
["Sterilize"] = {
172345,
172346,
208499,
208500,
208501,
208506,
211615,
211617,
214582,
214583,
218247,
},
["Ride Iron Star"] = {
172348,
283274,
},
["Launch Iron Star"] = {
172349,
},
["A Choice to Make: Workshop Tracking Event Quest Complete - Horde 02"] = {
172353,
},
["A Choice to Make: Workshop Tracking Event Quest Complete - Alliance 02"] = {
172354,
},
["Animate Old Bones"] = {
172355,
},
["A Choice to Make: Stables Tracking Event Quest Complete - Alliance 02"] = {
172356,
},
["A Choice to Make: Stables Tracking Event Quest Complete - Horde 02"] = {
172358,
},
["Dusty Stomp"] = {
172362,
},
["Play Fourth Clue"] = {
172363,
},
["Gorgrond - Arena Treasure Barrier - Open Method and Validate"] = {
172364,
},
["Jagged Slash"] = {
172366,
218506,
270463,
450176,
451246,
},
["Call of the Raven Mother - Complete Event"] = {
172367,
},
["Blackwater Anti-Venom"] = {
172368,
172541,
},
["Abandon \"Call of the Raven Mother"] = {
172369,
},
["Straight to Jail!"] = {
172370,
172372,
},
["Tendon Snap"] = {
172374,
},
["Call of the Raven Mother - Summon"] = {
172375,
},
["Fire Ammonite Oil"] = {
172376,
172542,
},
["Choking Vapors"] = {
172379,
172382,
387582,
387584,
387589,
},
["Summon SH-33p"] = {
172381,
},
["Test Poison"] = {
172389,
},
["Venom Spew"] = {
172390,
1283385,
},
["Follower: Abu'gar"] = {
172392,
},
["Carrying Ammo"] = {
172396,
172469,
172581,
462521,
},
["Handbook: Vanish"] = {
172399,
},
["Drop Ammo"] = {
172407,
},
["Void Shadowy State"] = {
172408,
413720,
},
["Ping Rider"] = {
172409,
},
["Test Disease"] = {
172410,
},
["Shattering Crystal"] = {
172411,
},
["Void Infused"] = {
172412,
220335,
420876,
1227471,
1233734,
1255429,
1261356,
},
["Pitch Tent"] = {
172413,
172501,
172502,
172503,
172504,
172505,
172507,
172508,
172509,
172510,
172511,
172512,
172513,
172514,
172515,
172516,
172517,
172518,
172519,
172520,
172521,
172522,
172523,
},
["Tornado Gale"] = {
172415,
},
["Void Touched: Tornado Gale"] = {
172416,
},
["Test Effect - Poison"] = {
172418,
},
["Collapsing Void"] = {
172421,
188267,
189210,
244789,
244906,
303926,
448403,
448405,
1263529,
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
222119,
230389,
},
["Well-Rested"] = {
172425,
222116,
230390,
},
["Disorienting Blast"] = {
172426,
},
["Taxi: Frostfire Garrison to Ashran Staging Area, Ashran"] = {
172428,
},
["Void Touched: Disorienting Blast"] = {
172429,
},
["Intro Effect 2"] = {
172430,
},
["Force Send Event 2.0"] = {
172431,
},
["Taxi: Shadowmoon Garrison to Bloodmaul Slag Mines, Frostfire Ridge"] = {
172432,
},
["Force Send Event 3"] = {
172433,
},
["Intro Effect 3"] = {
172434,
},
["Test Magic Debuff"] = {
172435,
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
["Frost Wyrm Egg"] = {
172445,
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
["Test Magic Debuff - Enemy"] = {
172447,
},
["Fel Breaker Frost Channel"] = {
172448,
},
["Ghostly Howl"] = {
172449,
172451,
172453,
174555,
},
["Thunder Stomp"] = {
172454,
},
["Fel Breaker Fire Channel"] = {
172455,
},
["Cosmetic Void Whirl"] = {
172456,
},
["Ancient Nest Guardian"] = {
172460,
172632,
},
["Reshad Tracking"] = {
172461,
},
["Ancient Frostwolf Fang"] = {
172466,
},
["Teleport to Library"] = {
172475,
},
["Reshad Start Ebon"] = {
172481,
},
["Follower: Croman"] = {
172483,
345915,
345962,
},
["Burn Training Manual"] = {
172496,
},
["Can see Kairoz's True Form"] = {
172506,
},
["Sheeplosion"] = {
172525,
},
["General Trigger 55"] = {
172530,
253734,
},
["Drop Manual"] = {
172531,
172532,
},
["Force general trigger 55"] = {
172533,
},
["Antiseptic Bandage"] = {
172539,
},
["Scroll of Replenishment"] = {
172548,
},
["Nat Pagle Spawn Controller Aura"] = {
172552,
},
["Talon King's Fury"] = {
172553,
},
["Hold Kitten"] = {
172554,
},
["Holly-looyah!"] = {
172566,
},
["Cancel Nat Pagle Spawn Controller Aura"] = {
172569,
},
["Ghost Truffle"] = {
172571,
},
["Bounding Whirl"] = {
172576,
172577,
172578,
172579,
},
["Goren Flavor Burrow"] = {
172580,
},
["Chicken Timer"] = {
172584,
},
["Hold Elekk Plushie"] = {
172587,
},
["Summon Private Stomphoof"] = {
172590,
},
["Strong Sweep"] = {
172602,
172615,
},
["Melting Touch"] = {
172607,
},
["Subversive Infestation"] = {
172609,
},
["Clinging Droplets"] = {
172612,
},
["Disrupting Gale"] = {
172613,
},
["Spawn Good Guys"] = {
172617,
},
["Unrelenting Flames"] = {
172618,
175854,
},
["Gore Bolt"] = {
172619,
179362,
},
["Luchador Achievement Tracker"] = {
172621,
185307,
},
["Torrential Waters"] = {
172622,
},
["Shrieking Winds"] = {
172624,
},
["Grease Bottle"] = {
172625,
},
["Praise the Light"] = {
172626,
173487,
},
["Divine Barrier"] = {
172627,
},
["Grease Vial"] = {
172628,
172629,
172649,
},
["Knocked Down"] = {
172631,
227567,
282514,
296829,
297911,
378118,
451306,
471265,
471269,
1293353,
},
["Sethekk Hollow: Summon Kurekk Guardian"] = {
172633,
},
["Sethekk Hollow: Kurekk Guardian"] = {
172634,
},
["Jagged Thorn"] = {
172635,
},
["Slippery Grease"] = {
172636,
},
["Attachment Point Axis Check State"] = {
172637,
},
["Toxic Breath"] = {
172640,
177909,
276315,
298502,
315980,
1306668,
1306669,
},
["Wand of Death"] = {
172641,
},
["Test Duration Reduction"] = {
172642,
},
["Draenor Archaeologist's Lodestone"] = {
172644,
},
["Draenor Archaeologist's Map"] = {
172645,
},
["Puncturing Claw"] = {
172650,
},
["Peculiar Spores"] = {
172652,
},
["Sporeburst"] = {
172655,
},
["Serrated Edge"] = {
172657,
192315,
298739,
298756,
313673,
344311,
344312,
},
["Start Intro Conversation"] = {
172658,
},
["Garrison - Attack - Ogre Spawn in, Pre-"] = {
172663,
},
["Fel Breaker Fel Channel"] = {
172664,
},
["Shocking Touch"] = {
172667,
386722,
},
["Garrison - Attack - Ogre Spawn in"] = {
172671,
},
["Access Artifact"] = {
172674,
},
["Rune of Earth"] = {
172684,
172687,
172812,
172815,
172821,
},
["Start Post-Trash Convo"] = {
172686,
},
["Jump Override"] = {
172689,
},
["Unbound Charge"] = {
172690,
172692,
},
["Frostfire Reflector"] = {
172693,
},
["Land Shark"] = {
172695,
},
["Kurekk Guardian: Nest Lines Controller"] = {
172699,
},
["Nat's Catch-All Fishing Bait"] = {
172700,
},
["Fling Hammer"] = {
172703,
},
["Power Conservation"] = {
172707,
},
["Annul"] = {
172716,
},
["Rumbling Stone"] = {
172721,
},
["Stone Slam"] = {
172722,
},
["Venom Spray"] = {
172727,
173052,
202411,
202414,
310245,
1264265,
1264303,
},
["Brood Mother's Cry"] = {
172729,
172730,
172731,
},
["Follower: Penny Clobberbottom"] = {
172735,
},
["Primal Vengeance"] = {
172738,
172739,
172740,
},
["Limb Ripper"] = {
172744,
172754,
},
["\"Let the Hunt Begin\" - Personal Phase Pre-Load"] = {
172745,
},
["Divine Shield Bolt"] = {
172755,
},
["Pepe"] = {
172762,
179795,
181943,
188244,
188245,
188246,
188247,
192473,
221341,
241731,
242014,
275094,
275443,
303586,
316936,
433945,
433973,
433977,
438544,
},
["Incendiary Slug"] = {
172771,
176281,
176902,
},
["Ground Shatter"] = {
172774,
258199,
314524,
314530,
314540,
314546,
336127,
343125,
343131,
343132,
343134,
343137,
374427,
374428,
374429,
397338,
399065,
465828,
1270860,
},
["Gong Spiders"] = {
172776,
},
["Blood Shards"] = {
172788,
},
["Primal Channeling"] = {
172789,
},
["Fill Ritual Power Meter"] = {
172790,
},
["Ritual Power Meter"] = {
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
["Incendiary Slugs"] = {
172802,
},
["Cosmetic Green Fire - JSB"] = {
172804,
},
["Turn Statue"] = {
172805,
179469,
180514,
},
["Garrison Attack - Max Level Quest"] = {
172806,
},
["Follower: Glirin"] = {
172808,
},
["Ignite Bonfire"] = {
172809,
},
["Cool-Up Aura"] = {
172811,
},
["Racing Arch"] = {
172820,
},
["Racing Speed"] = {
172822,
},
["Web Blast"] = {
172827,
172828,
172832,
172850,
372124,
372129,
385083,
450597,
453110,
453114,
458087,
},
["Ride Troop Launcher"] = {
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
["Primal Artifact"] = {
172862,
172875,
173905,
},
["Ammo Sled"] = {
172863,
172867,
},
["Bonfire's Reprieve"] = {
172868,
},
["Tremble"] = {
172871,
1287402,
},
["Charging Slash"] = {
172885,
172889,
1258449,
1258450,
1258451,
},
["Follower: Spirit of Bony Xuk"] = {
172894,
},
["Expel Magic: Fel"] = {
172895,
172915,
172917,
},
["Periodically Cast Flare"] = {
172896,
},
["Summon NPCs"] = {
172900,
172927,
},
["Spiderling Swarm"] = {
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
["Arachnid Infestation"] = {
172913,
},
["Infested Burst"] = {
172914,
309403,
},
["Follower: Rangari Erdanii"] = {
172916,
},
["Elemental Barrier Shock"] = {
172918,
},
["Summon Gazlowe"] = {
172926,
296876,
297516,
299856,
},
["Relic of Rukhmar"] = {
172929,
},
["Add Incense - First"] = {
172930,
},
["Deactivating Waygate"] = {
172931,
172937,
173802,
173810,
173814,
173818,
190371,
},
["Spirit Channel"] = {
172932,
},
["Summon Rangari Erdanii"] = {
172933,
},
["Phylarch Channel (Revit Growth)"] = {
172936,
},
["LeCraft Enchant Visual Test"] = {
172938,
},
["World Shatterer's Roar"] = {
172942,
},
["Brutal Inspiration"] = {
172943,
},
["Detonate Iron Grenade"] = {
172944,
},
["Would You Like a Pamphlet?"] = {
172946,
},
["Throw Gatecrasher"] = {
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
["Take From Them Everything"] = {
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
["Gatecrasher"] = {
172963,
},
["Shattering Strike"] = {
172982,
172983,
174930,
176296,
177182,
248375,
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
["Rigged Rifle Shot"] = {
172992,
},
["Gun Blast"] = {
172995,
},
["Drink Beer"] = {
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
["Forbidden Tome"] = {
172997,
},
["Lanticore Spawnling"] = {
172998,
},
["Trip Wire"] = {
172999,
173007,
},
["Electrostatic Distortion"] = {
173000,
173015,
},
["General Trigger 50"] = {
173004,
217356,
},
["Summon Awbee"] = {
173012,
173013,
},
["Zealot Ritual Channel"] = {
173019,
},
["Summon Zealot 1"] = {
173030,
},
["Summon Zealot 2"] = {
173031,
},
["Electrostatic Discharge"] = {
173033,
173034,
283808,
},
["Summon Zealot 3"] = {
173036,
},
["Smashed"] = {
173037,
213050,
294645,
428887,
1241844,
},
["Summon Zealot 4"] = {
173038,
},
["Roben - Field Cook - Conversation"] = {
173041,
},
["Ground Marker"] = {
173048,
173073,
},
["Gripping Vines"] = {
173050,
},
["Inhaling Incense"] = {
173053,
},
["Lightning Staff and Vortex"] = {
173074,
},
["Whirling Chains"] = {
173075,
173105,
173108,
},
["Champion's Presence"] = {
173091,
177188,
},
["Lingering Essence of Aegwynn"] = {
173101,
},
["Bees! BEES! BEEEEEEEEEEES!"] = {
173102,
},
["Conjured Food"] = {
173110,
},
["Summon Void Alpha"] = {
173119,
},
["Frost Storm"] = {
173120,
233579,
233584,
233585,
233586,
363535,
363544,
364544,
},
["AUGH"] = {
173125,
},
["Rumbling Tremors"] = {
173128,
173130,
278709,
279522,
279523,
279553,
279556,
},
["Owl Teleport"] = {
173136,
},
["Germinate"] = {
173138,
173146,
173152,
210866,
210971,
210974,
212174,
212175,
388796,
388797,
388798,
388799,
419697,
419710,
419724,
419732,
419759,
419797,
419803,
419863,
419894,
419895,
1256732,
1256734,
1256739,
1256741,
1256743,
1256750,
1256751,
1256753,
1256754,
1256759,
},
["Teleport to Ashran - Alliance"] = {
173140,
},
["Sethe: Quest Accept"] = {
173141,
},
["Teleport to Ashran - Horde"] = {
173143,
176802,
},
["Flaming Arrows"] = {
173148,
173149,
173150,
},
["Rejuvenating Vines"] = {
173159,
},
["Portal Effect: Talador"] = {
173162,
},
["Portal: Talador"] = {
173163,
},
["Elodor Elder Dinner - Conversation"] = {
173171,
},
["Steam Detonation"] = {
173172,
},
["Rending Claws"] = {
173173,
173876,
174820,
184025,
185425,
194639,
258143,
304538,
1284583,
},
["Twinflame Bite"] = {
173174,
222049,
},
["Elemental Blast: Haste"] = {
173183,
},
["Elemental Blast: Mastery"] = {
173184,
},
["Follower: Benjamin Gibb"] = {
173193,
},
["Red Zangar State"] = {
173194,
},
["Summon Benjamin Gibb"] = {
173199,
},
["Rescue Citizen"] = {
173200,
},
["Burning Images"] = {
173217,
173218,
173219,
},
["Burning Leap"] = {
173220,
173221,
},
["Prototype Weapon"] = {
173223,
173224,
},
["Prototype Weapon Visual"] = {
173225,
},
["Burning Blade Crystal"] = {
173226,
},
["Taxi: Shadowmoon Garrison to Pinchwhistle Gearworks, Spires"] = {
173227,
},
["Sharp Talons"] = {
173230,
},
["Brutal Cleave"] = {
173237,
174491,
},
["Iron Battle-Rage"] = {
173238,
},
["Grievous Strike"] = {
173240,
221139,
339975,
},
["Summon Amorphic Cognitor"] = {
173242,
},
["Smash Smash!"] = {
173243,
},
["Popping Pustules"] = {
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
344507,
344510,
344992,
345047,
345220,
345526,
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
["Ghastly Strike"] = {
173253,
1261758,
},
["Call Spirits"] = {
173254,
173255,
},
["Fleeting Corporeality"] = {
173256,
},
["Unholy Command"] = {
173257,
316941,
},
["Ashran Taxi Path"] = {
173259,
},
["Shieldtronic Shield"] = {
173260,
173309,
},
["Disrepair"] = {
173261,
},
["Fate of the Grove"] = {
173262,
173263,
173298,
},
["Powered Up"] = {
173264,
173676,
297318,
365637,
},
["Zap!"] = {
173265,
247424,
284182,
295303,
366684,
391261,
456414,
1216805,
1294992,
1294995,
},
["Mecha-Blast Rocket"] = {
173266,
173308,
},
["Bone-Rattling Howl"] = {
173267,
},
["Teleport to Ashran"] = {
173268,
176807,
176809,
},
["Ravaging Slice"] = {
173269,
173270,
173271,
214430,
},
["Spinal Shards"] = {
173275,
173276,
173277,
173278,
},
["Volatile Discharge"] = {
173280,
267156,
277511,
450731,
},
["Summon Volatile Sludge"] = {
173282,
},
["Holographic Energy"] = {
173283,
},
["Spore-Laden Dust"] = {
173284,
},
["Hemet's Heartseeker (DND)"] = {
173286,
},
["Hemet's Heartseeker"] = {
173287,
173288,
173289,
},
["Morphed Sentient"] = {
173305,
},
["Serrated Spear"] = {
173307,
},
["Reckoning"] = {
173313,
175366,
211348,
247676,
247677,
284449,
343724,
392885,
},
["Mark of Bleeding Hollow"] = {
173321,
173322,
173323,
},
["Jagged Caltrops"] = {
173324,
173325,
173336,
1272285,
1272289,
1272299,
1272346,
1289621,
},
["Artillery"] = {
173327,
173332,
173334,
182093,
182094,
182095,
182108,
182280,
182328,
186539,
191455,
},
["Place Conjured Food"] = {
173333,
},
["Charged Ground"] = {
173341,
173344,
258231,
258234,
368476,
368715,
},
["Create Conqueror's Tribute"] = {
173348,
},
["Trampling Stampede"] = {
173350,
173351,
173352,
173384,
},
["Truesteel Reshaper"] = {
173353,
173355,
},
["Ice Bomb"] = {
173357,
201960,
201961,
201986,
201989,
201993,
201994,
214584,
},
["Scary Ogre"] = {
173359,
},
["Overhead Smash Ping"] = {
173361,
},
["Garrison - Add Vignette Icon - Enemy Invader"] = {
173364,
},
["Cold as Stone"] = {
173365,
175397,
},
["Ready Unarmed"] = {
173366,
},
["Pet Toy - Fetch Ball - Has Ball (Rubber Duck)"] = {
173369,
},
["Pet Toy - Fetch Ball (Rubber Duck) - Change Action Trigger"] = {
173371,
},
["Savage Thrash"] = {
173374,
173375,
173376,
},
["Energizing Brew"] = {
173377,
422031,
},
["Rending Bite"] = {
173378,
263900,
265536,
285874,
285875,
365336,
366275,
375475,
},
["Holy Radiance"] = {
173379,
215433,
349923,
349929,
424431,
424432,
1259212,
},
["Botani Water Cosmetic Channel"] = {
173380,
},
["Sethe: Quest Complete"] = {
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
["Hunger Pains"] = {
173391,
},
["Kairoz's Power"] = {
173392,
},
["Sethe: Quest Complete 02"] = {
173393,
},
["General Trigger 3 (Target Self and Summons)"] = {
173394,
},
["Pet Toy - Fetch Ball (Muloc Plush) - Change Action Trigger"] = {
173396,
},
["Pet Toy - Fetch Ball - Throw Ball (Murloc Plush)"] = {
173397,
},
["Pet Toy - Fetch Ball - Has Ball (Murloc Plush)"] = {
173399,
},
["Zangarra Shortcut"] = {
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
["Arcane Rapture"] = {
173410,
},
["Scroll Flip [Internal Only]"] = {
173413,
},
["Small Football"] = {
173416,
},
["Create Broken Bone"] = {
173417,
173492,
},
["Arcane Rejuvenation"] = {
173422,
},
["Hold Artifact"] = {
173423,
},
["Spewed Pus"] = {
173427,
},
["Fiery Death"] = {
173428,
283333,
290044,
},
["Wall Knockback FX"] = {
173433,
},
["Maniacal"] = {
173434,
173435,
220974,
220975,
},
["GoGoGo"] = {
173436,
195355,
213818,
},
["Unstoppable Missile"] = {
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
180787,
180788,
},
["Summon Tormmok"] = {
173449,
},
["Maintain Tormmok"] = {
173450,
},
["Tormmok Tracking Quest"] = {
173452,
},
["Bloody Infusion"] = {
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
["Drain Ritual Power Meter"] = {
173465,
},
["Give Captain Brak Quest Credit"] = {
173466,
},
["Enchanted Armament"] = {
173467,
173472,
},
["Ritual Complete Aura"] = {
173469,
},
["Acid Maw"] = {
173471,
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
["Lower Ritual Power Meter"] = {
173486,
},
["Ogre Waygate Activation"] = {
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
["Bone Surgeon"] = {
173496,
},
["Ring Knockdown"] = {
173500,
174144,
},
["Activating Waygate"] = {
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
["Cast Time Spell"] = {
173511,
},
["Lingering Spirit"] = {
173519,
},
["Watch Commander Branson's Lapel"] = {
173520,
},
["Divine Plea"] = {
173521,
415244,
415246,
},
["Target Tracking Aura"] = {
173523,
},
["Summon Iron Star"] = {
173524,
173525,
283266,
},
["Shadow Watch"] = {
173528,
},
["Copy Threat List To Vehicle"] = {
173531,
},
["Zangar Spore"] = {
173532,
},
["Hold Your Ground"] = {
173534,
332754,
333083,
333085,
333087,
333089,
},
["Tower Defense"] = {
173541,
},
["Crimson Spore"] = {
173542,
},
["Umbrafen Spore"] = {
173543,
},
["Seaborne Spore"] = {
173544,
},
["Fel Firebombing"] = {
173546,
178633,
},
["Brilliant Spore"] = {
173547,
},
["Grim Toil"] = {
173548,
},
["Stand Fast!"] = {
173549,
},
["Rain of Fel Fire"] = {
173561,
},
["Celestial Alignment"] = {
173562,
194223,
383410,
390381,
395022,
},
["Lasher Venom"] = {
173563,
176000,
337566,
441510,
},
["Stoppable Force"] = {
173567,
},
["Equip Helmet"] = {
173568,
},
["Moth Balls"] = {
173569,
173570,
173573,
},
["Headcrack"] = {
173577,
269187,
269192,
},
["Booming Roar"] = {
173585,
},
["Travel to Pinchwhistle Gearworks, Spires"] = {
173589,
},
["Decaying Dust"] = {
173592,
173593,
},
["Rites of the Talonpriests"] = {
173594,
173610,
},
["Life Essence"] = {
173595,
330523,
330524,
330525,
330682,
},
["Fel Rune"] = {
173596,
173597,
173677,
173680,
173689,
173690,
173691,
173692,
173693,
173695,
173758,
173807,
177978,
180378,
227418,
},
["Selecting Human Nemesis"] = {
173598,
},
["Selecting Dwarf Nemesis"] = {
173599,
},
["Selecting Gnome Nemesis"] = {
173600,
},
["Selecting Night Elf Nemesis"] = {
173601,
},
["Selecting Draenei Nemesis"] = {
173602,
},
["Selecting Worgen Nemesis"] = {
173603,
},
["Selecting Pandaren Nemesis"] = {
173605,
174263,
},
["Summon Master Script"] = {
173606,
},
["Glimmer Shot"] = {
173607,
173608,
173609,
},
["Wild Flames"] = {
173616,
173618,
173763,
173796,
173799,
173823,
173824,
173827,
400999,
401001,
401254,
401264,
406265,
406272,
1278896,
1278898,
1278901,
1278953,
1278955,
1278956,
1278958,
1278959,
},
["Nemesis All Cleared"] = {
173617,
173747,
174213,
},
["Stone Pillar"] = {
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
375991,
376014,
376015,
},
["Nemesis Fire"] = {
173620,
},
["Smoke Canister"] = {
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
["Summon Vivianne"] = {
173630,
175951,
},
["Summon Aeda Brightdawn"] = {
173631,
175949,
},
["Summon Talonpriest Ishaal"] = {
173632,
},
["Summon Delvar Ironfist"] = {
173633,
175947,
},
["Summon Defender Illona"] = {
173634,
175943,
},
["Maintain Vivianne"] = {
173635,
175952,
},
["Maintain Aeda Brightdawn"] = {
173636,
175950,
},
["Maintain Talonpriest Ishaal"] = {
173637,
},
["Maintain Delvar Ironfist"] = {
173638,
175948,
},
["Maintain Defender Illona"] = {
173639,
175945,
},
["Sentinel's Mark"] = {
173641,
1253601,
1266960,
},
["Drill Fist"] = {
173643,
},
["Summon Owl Companion"] = {
173644,
},
["Ogre Waygate - Activation"] = {
173646,
},
["Tormmok Defeated"] = {
173649,
173656,
},
["Defender Illona Defeated"] = {
173657,
173662,
},
["Delvar Ironfist Defeated"] = {
173658,
173664,
},
["Talonpriest Ishaal Defeated"] = {
173659,
173665,
},
["Aeda Brightdawn Defeated"] = {
173660,
173663,
},
["Vivianne Defeated"] = {
173661,
173666,
},
["Kill Credit:Senior Peon II"] = {
173673,
},
["Arcane Touched"] = {
173679,
},
["Defense of Karabor - End Scene"] = {
173681,
},
["Chrysalis"] = {
173684,
173696,
173715,
173733,
202424,
},
["Lasso"] = {
173686,
174070,
248722,
420910,
420912,
420914,
1218551,
1218555,
},
["Sekara Start Ralshiara's Demise"] = {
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
["Maturing"] = {
173700,
},
["Lasso Too Far Effect"] = {
173701,
224787,
},
["Lasso Break"] = {
173702,
224788,
},
["Fearsome Battle Standard"] = {
173703,
175077,
175087,
176302,
176314,
176316,
},
["Spore Strike"] = {
173711,
273489,
},
["Summon Scene - Chapter 09 Aftermath"] = {
173712,
},
["Illusion: Agility"] = {
173716,
},
["Illusion: Battlemaster"] = {
173717,
},
["Illusion: Berserking"] = {
173718,
},
["Illusion: Greater Spellpower"] = {
173719,
},
["Illusion: Crusader"] = {
173720,
},
["Illusion: Elemental Force"] = {
173721,
},
["Illusion: Executioner"] = {
173722,
217253,
},
["Illusion: Fiery Weapon"] = {
173723,
},
["Illusion: Hidden"] = {
173724,
},
["Illusion: Landslide"] = {
173725,
},
["Illusion: Lifestealing"] = {
173726,
},
["Illusion: Mongoose"] = {
173727,
217255,
},
["Illusion: Poisoned"] = {
173728,
217768,
},
["Illusion: Power Torrent"] = {
173729,
217263,
},
["Illusion: Spellsurge"] = {
173730,
},
["Illusion: Striking"] = {
173731,
},
["Illusion: Unholy"] = {
173732,
},
["Summon Keegan"] = {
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
["Activate"] = {
173741,
213850,
229575,
229694,
249972,
255679,
267589,
270010,
270054,
298542,
322999,
324713,
326089,
330426,
330427,
330432,
339485,
352830,
363752,
363754,
365986,
365987,
398092,
402701,
402702,
408296,
411401,
411402,
414310,
414311,
414343,
422263,
430331,
434222,
456426,
467383,
467385,
1229425,
1232433,
1240587,
1240588,
1241431,
1247306,
1247307,
1247318,
1247319,
1247320,
1247321,
1251282,
1254531,
1254532,
1254537,
1254538,
1254540,
1254541,
1261673,
1261674,
1263994,
1263996,
1264474,
1264475,
1266229,
1266231,
1266235,
1266457,
1266459,
1267151,
1267152,
1269774,
1269776,
1269777,
1269778,
1269779,
1269780,
1269782,
1269783,
1269923,
1269924,
1277566,
1277567,
1288478,
1299606,
},
["Light of Rukhmar"] = {
173742,
},
["Stalker Transform (2.0)"] = {
173743,
},
["Talbuk Kill Credit"] = {
173745,
},
["Superweapon"] = {
173748,
},
["Silk Shot"] = {
173749,
173750,
},
["Leafstorm"] = {
173751,
173757,
},
["K'ara's Triumph Visual - Fires"] = {
173752,
},
["Channel the Void"] = {
173753,
173754,
},
["Summon Aluneth Credit"] = {
173755,
},
["Dark Rift"] = {
173756,
249267,
249269,
249270,
254099,
254100,
254101,
},
["Kill Aluneth Credit"] = {
173765,
},
["Aluneth Scroll Text 01"] = {
173767,
},
["Aluneth Scroll Text 02"] = {
173774,
},
["Aluneth Scroll Text 03"] = {
173775,
},
["Aluneth Scroll Text 04"] = {
173776,
},
["Aluneth Scroll Text 05"] = {
173777,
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
["Fel Gasp"] = {
173788,
},
["Poison Cask"] = {
173793,
},
["Fury of Sanketsu"] = {
173794,
173822,
174722,
174727,
},
["Wild Ontogenesis"] = {
173798,
173801,
173804,
},
["Nemesis Total Quest Reset"] = {
173800,
},
["Free Soul"] = {
173803,
182355,
327185,
364592,
},
["Petrified Breath"] = {
173826,
},
["Blazing Slash"] = {
173828,
173829,
173830,
384597,
397011,
},
["ROLKOR SMASH"] = {
173834,
173835,
},
["Book of Garrison Blueprints"] = {
173838,
},
["Burning Blade"] = {
173839,
173842,
189363,
241095,
313085,
},
["Pool of Mists"] = {
173841,
},
["Apple"] = {
173844,
},
["Learn Garrison Blueprints level 1"] = {
173845,
},
["Drink Restoration Potion"] = {
173848,
},
["Test Agility"] = {
173850,
},
["Everburned"] = {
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
["Unearthed Fury"] = {
173864,
173888,
174066,
174084,
174089,
174105,
},
["Test Haste"] = {
173865,
},
["Katsou Spawn Cosmetics"] = {
173867,
174269,
},
["Intro Conversation (Ally)"] = {
173868,
},
["Twin Fangs"] = {
173869,
439518,
439520,
450162,
1272139,
},
["Fire Volley"] = {
173870,
173871,
173873,
173874,
},
["Rune Crystal: Fel Fire"] = {
173875,
173904,
173908,
},
["Blazing Dash"] = {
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
["Petrify Critter"] = {
173893,
},
["Spirit of Bashiok"] = {
173895,
},
["Bashiok Visual"] = {
173899,
},
["Volatile Blood Orb"] = {
173900,
},
["Volatile Bloodbath"] = {
173901,
},
["Volatile Bloodbolt"] = {
173902,
173911,
174045,
},
["Enhanced"] = {
173907,
214338,
},
["Summon Correct Conversation"] = {
173909,
},
["Ogre Brewing Kit"] = {
173910,
},
["No Power"] = {
173912,
},
["Garrison - Attack - Shadow Council - Spawn In"] = {
173913,
},
["Smashalupagus"] = {
173914,
},
["Magnified"] = {
173916,
},
["Rune of Trembling Earth"] = {
173917,
},
["Big Smash"] = {
173918,
},
["Rune Crystal: Fire"] = {
173921,
173923,
173925,
},
["Repulsor Field"] = {
173922,
},
["Repulsor Blast"] = {
173927,
},
["Garona's Cage"] = {
173928,
},
["Waygate Credit"] = {
173932,
},
["Garrison - Attack - ALL - Carrion Worm Skirt"] = {
173934,
},
["Khaano Mushroom Visuals"] = {
173936,
},
["Ogre Waygate Reset"] = {
173938,
},
["Trembling Earth"] = {
173939,
259598,
263845,
424368,
1218248,
},
["Hulking Blow"] = {
173942,
173943,
173944,
},
["Garona's Prison Beam"] = {
173945,
},
["Rune Crystal: Arcane"] = {
173948,
173955,
173957,
173960,
},
["Iron Horde Pirate Costume"] = {
173956,
},
["Create Human Heart"] = {
173961,
},
["Matter Transfer"] = {
173962,
173963,
},
["Vile Poison Vial"] = {
173964,
},
["Summon Murky"] = {
173966,
194088,
194089,
299286,
299382,
},
["Fangraal Birth"] = {
173967,
},
["Renewing Light"] = {
173969,
},
["Infusion of Flames!"] = {
173974,
173980,
},
["Leorajh Defeated"] = {
173976,
173977,
},
["Gift of Anzu"] = {
173981,
},
["Call of the Wolfmother"] = {
173982,
},
["Nagrand Wolf Guardian"] = {
173983,
},
["Recover Stolen Goods"] = {
173986,
},
["Leorajh Tracking Quest"] = {
173988,
},
["Rune Crystal: Souls"] = {
173989,
174005,
174006,
},
["Neutralization Zone"] = {
173990,
},
["Summon Leorajh"] = {
173993,
},
["Neutralize"] = {
173994,
174003,
174011,
239544,
339113,
403398,
403399,
403439,
403442,
},
["Maintain Leorajh"] = {
173995,
},
["Create Night Elf Heart"] = {
173996,
},
["Create Dwarf Heart"] = {
173997,
},
["Create Gnome Heart"] = {
173998,
},
["Create Draenei Heart"] = {
173999,
},
["Create Panda Heart"] = {
174000,
174290,
},
["Create Worgen Heart"] = {
174002,
},
["Warsong's Cry"] = {
174007,
},
["Piercing Dagger"] = {
174013,
},
["Void Shard"] = {
174014,
174015,
250639,
250641,
254748,
254750,
467575,
},
["Pale Vision Potion"] = {
174018,
},
["Rune Crystal: Arcane Nova"] = {
174019,
},
["Displacement Transform"] = {
174020,
174023,
},
["Echoing Betrayal"] = {
174021,
174038,
174076,
},
["Fortification Transform"] = {
174022,
},
["Rune Crystal: Fel Fire Nova"] = {
174025,
},
["Rune of Displacement Base Visual"] = {
174026,
},
["Rune Crystal: Fire Nova"] = {
174027,
},
["Rune Crystal: Soul Nova"] = {
174028,
174029,
},
["Raven Mother Offering"] = {
174031,
},
["Rune of Displacement Rune Visual"] = {
174033,
},
["Summon Soulbinder Aedraa"] = {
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
["Burn Wolf Den"] = {
174068,
},
["Replication Rune Active"] = {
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
["Summon Tormak"] = {
174093,
},
["Spawn Everything"] = {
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
["Foucsed Beam"] = {
174107,
},
["Burning Touch"] = {
174108,
373869,
},
["Burn Barracks"] = {
174109,
},
["Long Limbs"] = {
174110,
174111,
},
["Cosmetic Small Fireball"] = {
174115,
},
["Withering Venom"] = {
174118,
},
["Blood Beam"] = {
174119,
304591,
},
["Summon Windswept Ka'alu - Master"] = {
174121,
},
["Burn Tavern"] = {
174122,
177671,
},
["Hemophage"] = {
174123,
},
["Blood Rain"] = {
174124,
294576,
294577,
294579,
294584,
294590,
454024,
454030,
454032,
},
["Dominance Aura"] = {
174126,
174128,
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
["Unnerving Hiss"] = {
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
["Big Fire"] = {
174150,
},
["Cry of the Warsong"] = {
174151,
},
["Ichor Spray"] = {
174152,
},
["Subduing Shout"] = {
174162,
},
["Garrison - Attack - Mineral Thief"] = {
174175,
},
["Reputation Check"] = {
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
["Tormmok Ability: Avatar"] = {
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
["Radiant Grip"] = {
174205,
174206,
174207,
},
["Holy Breach"] = {
174214,
},
["Summon Snarler-In-Training"] = {
174216,
},
["Summon Icehoof-In-Training"] = {
174218,
},
["Summon Meadowstomper-In-Training"] = {
174219,
},
["Summon Riverwallow-In-Training"] = {
174220,
},
["Summon Rocktusk-In-Training"] = {
174221,
},
["Summon Silverpelt-In-Training"] = {
174222,
},
["Remove String_ID"] = {
174226,
},
["Retrain Follower"] = {
174254,
},
["Selecting Orc Nemesis"] = {
174255,
},
["Selecting Forsaken Nemesis"] = {
174256,
},
["Selecting Tauren Nemesis"] = {
174257,
},
["Selecting Troll Nemesis"] = {
174258,
},
["Selecting Blood Elf Nemesis"] = {
174260,
},
["Selecting Goblin Nemesis"] = {
174262,
},
["Blazing Cyclone"] = {
174265,
174543,
174715,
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
["Blitzing Charge"] = {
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
["Create Orc Heart"] = {
174285,
},
["Create Troll Heart"] = {
174286,
},
["Create Forsaken Heart"] = {
174287,
},
["Create Tauren Heart"] = {
174288,
},
["Create Blood Elf Heart"] = {
174289,
},
["Create Goblin Heart"] = {
174291,
},
["Recipe Idea: Grilled Gulper"] = {
174308,
},
["Recipe Idea: Skulker Chowder"] = {
174309,
},
["Recipe Idea: Feast of the Waters"] = {
174310,
},
["Recipe Idea: Feast of Blood"] = {
174311,
},
["Recipe Idea: Blackrock Ham"] = {
174312,
},
["Recipe Idea: Blackrock Barbecue"] = {
174313,
},
["Recipe Idea: Sturgeon Stew"] = {
174314,
},
["Recipe Idea: Pan-Seared Talbuk"] = {
174315,
},
["Recipe Idea: Frosty Stew"] = {
174316,
},
["Recipe Idea: Fat Sleeper Cakes"] = {
174317,
},
["Recipe Idea: Braised Riverbeast"] = {
174318,
},
["Recipe Idea: Sleeper Surprise"] = {
174319,
},
["Recipe Idea: Fiery Calamari"] = {
174320,
},
["Recipe Idea: Rylak Crepes"] = {
174321,
},
["Recipe Idea: Calamari Crepes"] = {
174322,
},
["Recipe Idea: Clefthoof Sausages"] = {
174323,
},
["Recipe Idea: Gorgrond Chowder"] = {
174324,
},
["Recipe Idea: Steamed Scorpion"] = {
174325,
},
["Recipe Idea: Hearty Elekk Steak"] = {
174326,
},
["Recipe Idea: Talador Surf and Turf"] = {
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
["Two-Handed Weapon Equipped"] = {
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
["Consume Moss"] = {
174393,
},
["Consume Mushroom"] = {
174396,
},
["Pick Weapons"] = {
174397,
},
["Shield Equipped"] = {
174398,
},
["Activate Sentinel"] = {
174400,
},
["Shield Throw"] = {
174401,
174406,
238038,
238152,
238251,
238303,
238304,
1262503,
1262504,
1262505,
},
["Fel Nova"] = {
174403,
192547,
206517,
220627,
223395,
237308,
238643,
474240,
1223906,
},
["Frozen Core"] = {
174404,
174405,
189179,
190509,
196913,
1292228,
1293880,
1293883,
},
["Massive Slash"] = {
174409,
},
["Deadshot"] = {
174411,
272935,
272936,
272940,
},
["Bullet Hail"] = {
174413,
},
["Hail of Bullets"] = {
174414,
184800,
184802,
184804,
},
["Combine Arcane Crystal Module"] = {
174418,
},
["Pinning Spines"] = {
174423,
},
["Iron Shackles"] = {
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
["Enrage Grublings"] = {
174427,
},
["Twisted Reality"] = {
174430,
403900,
},
["Nether Font"] = {
174434,
174435,
174437,
},
["Debilitating Vial"] = {
174436,
},
["Break Legs"] = {
174438,
},
["Fierce Bludgeoning"] = {
174439,
},
["Sigil of the Black Hand"] = {
174441,
174443,
174444,
},
["Unstoppable Charge"] = {
174461,
174462,
174465,
174466,
330962,
330963,
334948,
1243993,
},
["Face Punch"] = {
174467,
},
["Worm Supreme"] = {
174471,
},
["Corrupted Blood Shield"] = {
174474,
},
["Corrupted Blood Sphere"] = {
174480,
},
["Solar Pulse"] = {
174487,
174488,
174489,
174490,
},
["Shocking Blast"] = {
174499,
199686,
199687,
271148,
275384,
471303,
},
["Shreddinate X-5023"] = {
174501,
},
["L.E.A.P. Protocol"] = {
174502,
174504,
},
["Sublimega-Z Protocool"] = {
174506,
},
["Rally To Party"] = {
174507,
178158,
178159,
},
["Tap Unit"] = {
174508,
},
["Combine Auction Control Module"] = {
174513,
},
["Meld Universal Language Module"] = {
174515,
},
["Meld Super Cooling Module"] = {
174521,
},
["Meld Cyclical Power Module"] = {
174522,
},
["Fungal Root"] = {
174523,
174526,
174527,
},
["Awesome!"] = {
174524,
},
["Debug - Garrison - Attack - Cat Mark Red"] = {
174525,
},
["Griefer"] = {
174528,
},
["Illona Ability: Guardian of Ancient Kings"] = {
174537,
},
["Mushroom Spores"] = {
174539,
},
["Transcendence Teleport Visual Only"] = {
174542,
},
["Shower of Cinders"] = {
174547,
},
["Aeda Ability: Summon Infernal"] = {
174550,
},
["Fish Roe"] = {
174551,
},
["Delvar Ability: Breath of Sindragosa"] = {
174553,
},
["Destroy Warsong Totem"] = {
174554,
},
["Vivianne Ability: Meteor"] = {
174557,
},
["Ishaal Ability: Last Rites"] = {
174560,
},
["Leorajh Ability: Primal Bloodlust"] = {
174562,
},
["Mushroom Bloom"] = {
174563,
174565,
178952,
},
["Fungal Burst"] = {
174564,
1292177,
1292292,
1305618,
1305772,
1310992,
},
["Mend Armor"] = {
174566,
},
["Not So Fast!"] = {
174567,
174568,
174571,
},
["Rouse Trader"] = {
174569,
},
["Chop Chop"] = {
174570,
},
["Arcane Damage"] = {
174576,
},
["You have died"] = {
174577,
},
["Stoke the Flames"] = {
174579,
174580,
329425,
329426,
393827,
},
["World Broadcast Text Test"] = {
174582,
},
["Summon Porter"] = {
174583,
174603,
},
["Summon Shaman Totem"] = {
174584,
174585,
},
["Reaping Scythe"] = {
174586,
275355,
275359,
324079,
324424,
},
["Summon Beam Bunny"] = {
174588,
},
["Headsman's Blade"] = {
174589,
},
["Tail Laser"] = {
174590,
174591,
},
["Pestilent Splash"] = {
174593,
},
["Eat Ribs"] = {
174594,
},
["Eat Chicken"] = {
174598,
174778,
197742,
243870,
370740,
403448,
},
["Reaping Blade"] = {
174599,
},
["Summon Crate"] = {
174602,
256909,
369529,
369805,
},
["Soul of Flame"] = {
174604,
174612,
174623,
},
["Phantasmal Weapons Spawn"] = {
174605,
},
["Conjure Phantasmal Weapon"] = {
174608,
},
["Blind Palefish"] = {
174613,
},
["Wind Crack"] = {
174614,
},
["A Worthy Vessel: Terokk Transforms"] = {
174616,
},
["Follower: Thisalee Crow"] = {
174618,
},
["Follower: Choluna"] = {
174619,
},
["Spectral Pack"] = {
174620,
174621,
174622,
},
["Petrified!"] = {
174624,
200434,
461897,
},
["Spectral Return"] = {
174625,
174626,
},
["Highmaul Caravan"] = {
174630,
176184,
},
["Resonating Crystals"] = {
174634,
},
["Nesingwary's Lost Horn"] = {
174650,
},
["Scroll of Invoke Yu'lon, the Jade Serpent"] = {
174662,
},
["Invoke Yu'lon Visual"] = {
174691,
},
["Debug - Garrison - Spellbar - Test Walla"] = {
174705,
},
["Legion Chili"] = {
174707,
},
["Yu'lon's Revival"] = {
174710,
174711,
},
["Whirling Axes"] = {
174717,
174720,
264114,
264141,
266206,
1297311,
1300768,
1301203,
1301560,
},
["Fel Bomb"] = {
174721,
174724,
174725,
181753,
229618,
229619,
229620,
229677,
229678,
233620,
},
["Enkindle Bonfire"] = {
174723,
},
["Drop Lit Bombs"] = {
174726,
},
["Grab Gun"] = {
174728,
},
["Fel Fireball Barrage"] = {
174730,
174733,
},
["Cluster of Lit Bombs"] = {
174731,
},
["Axe to the Face!"] = {
174734,
},
["Fungal Tumor"] = {
174735,
174739,
174741,
174742,
174743,
},
["Axe-a-rang"] = {
174744,
174757,
},
["Death Bound"] = {
174745,
174746,
174747,
174748,
},
["Summon Burning Fiend"] = {
174749,
},
["Azuka Boss Whisper"] = {
174751,
},
["Summon Shadowflame Fiend"] = {
174753,
},
["Arcane Spheres"] = {
174755,
174756,
},
["Hulking Kick"] = {
174758,
198549,
},
["Pokhar's Axes"] = {
174759,
},
["Signal Horn"] = {
174760,
329686,
350199,
},
["Rylak Aura"] = {
174762,
174763,
},
["Earth Dust Cloud"] = {
174764,
246785,
454926,
464653,
},
["Burn Missive"] = {
174765,
},
["Sargerei Missive"] = {
174766,
},
["Coliseum Launcher"] = {
174767,
176148,
},
["Summon Scroll"] = {
174771,
174772,
},
["Exhaust Fumes"] = {
174773,
174774,
468147,
468149,
468713,
1216987,
},
["Putrid Belch"] = {
174775,
326175,
326177,
338679,
338706,
339347,
},
["Fetid Stomp"] = {
174777,
},
["Send Local Event 42929 to Headhunter"] = {
174783,
},
["Regenerative Growth"] = {
174787,
},
["Coliseum Debug"] = {
174789,
},
["Cavitation Blast"] = {
174793,
276785,
},
["Stampede Tremor"] = {
174797,
},
["Raider Sack Cosmetic"] = {
174799,
},
["Garrison - Attack - Shadowmoon - Summon Summoning Circle Parent"] = {
174800,
},
["Loot Explosion"] = {
174805,
175039,
175040,
175041,
},
["Void Expulsion"] = {
174811,
1233819,
1233822,
1233826,
1255368,
1264531,
1264532,
1264569,
1281383,
1282587,
1282625,
1283236,
1287354,
},
["Burn Possessions"] = {
175615,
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
["Black Claw of Sethe"] = {
174822,
},
["Garn-Tooth Necklace"] = {
174823,
},
["Garrison Magus"] = {
174827,
},
["Learn to Dance"] = {
174828,
},
["Hearthstone Pro"] = {
174829,
},
["Engulf"] = {
174830,
174831,
321392,
321396,
321397,
322174,
},
["Swim Attack"] = {
174836,
},
["Seed Cannon"] = {
174839,
},
["Thank you!"] = {
174841,
},
["Reactive Pollen"] = {
174842,
},
["Fel Lavabolt Volley"] = {
174843,
},
["Debilitating Slash"] = {
174844,
},
["Death Checker"] = {
174846,
},
["Abandon \"Salvaging the Situation\""] = {
174851,
},
["Infernal Strike"] = {
174858,
189110,
189111,
189112,
207965,
208461,
217392,
226778,
248664,
248715,
248716,
248720,
269778,
320791,
343016,
1220888,
1223602,
1223606,
1223608,
1223619,
1225483,
1227113,
1227115,
1227340,
1227380,
1230539,
1233670,
1233672,
1233674,
1246551,
},
["Core Detonation"] = {
174859,
},
["Raw Savage Piranha"] = {
174862,
},
["Smashing Eggs"] = {
174866,
174870,
175060,
},
["Carrying Ore"] = {
174871,
450692,
},
["Fire Channel"] = {
174883,
},
["Tormmok Perk: Master of Arms"] = {
174886,
},
["Illona Perk: Guiding Light"] = {
174887,
},
["Aeda Perk: Ritual of Summoning"] = {
174889,
},
["You're being moved"] = {
174890,
},
["Wibson Strike!"] = {
174891,
},
["Hide Behind Wibson"] = {
174895,
},
["Retched Acid"] = {
174898,
1262616,
1262645,
1262649,
1262653,
1262655,
},
["Wrath of Wibson"] = {
174899,
},
["Unstable Slag Mines"] = {
174900,
174901,
174902,
174903,
174911,
175199,
},
["Delvar Perk: Death Gate"] = {
174904,
},
["Coliseum Faction Override"] = {
174906,
},
["Garrosh's Shackles"] = {
174907,
},
["Vivianne Perk: Portal: Garrison"] = {
174909,
},
["Unstable Slag Mine"] = {
174910,
},
["Call Acidspine Gnawers"] = {
174912,
174929,
},
["Warsong Relics"] = {
174913,
},
["Power Up!"] = {
174914,
238485,
239221,
239223,
239224,
239227,
377060,
377061,
377062,
},
["Kill Command: Wibson"] = {
174915,
},
["Warsong Remains"] = {
174918,
},
["Garrison - Attack - Intro Sound - Terrified Townie, Alliance Male"] = {
174919,
},
["Stolen Draenei Tome"] = {
174920,
},
["Wolf Pup Remains"] = {
174922,
},
["Gnarled Bone"] = {
174924,
},
["Ishaal Perk: Courier Raven"] = {
174927,
},
["Leaf Blast"] = {
174931,
176291,
},
["Impaling Throw Extra Missile"] = {
174933,
},
["Rejuvenating Water"] = {
174934,
},
["Acid Slagged!"] = {
174935,
},
["Monsoon of Thorns"] = {
174936,
174937,
},
["Dirt Mound"] = {
174942,
},
["Summon Warsong Remains"] = {
174946,
},
["Fel Empowerment"] = {
174947,
180785,
181831,
183207,
183783,
183784,
183900,
183903,
183906,
185300,
186675,
193744,
219336,
220095,
234069,
245642,
251467,
362994,
},
["Summon Wolf Pup Remains"] = {
174948,
},
["Summon Gnarled Bone"] = {
174949,
},
["Runic Ritual"] = {
174950,
},
["Dark Medittation"] = {
174951,
},
["Curse of the Legion"] = {
174952,
181275,
181276,
183325,
},
["Diabolical Invocation"] = {
174953,
},
["Earthshakers Roar"] = {
174954,
},
["Garrison - Attack - Intro Sound - Shadowmoon Summoner"] = {
174960,
},
["Garrison - Attack - Intro Sound - Horde Opportunist"] = {
174963,
},
["Leorajh Perk: Windspeaker"] = {
174965,
},
["Unused"] = {
174966,
194092,
247820,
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
["Follower: Aknor Steelbringer"] = {
174973,
},
["Follower: Talonpriest Ishaal"] = {
174975,
},
["Unstable Tempest"] = {
174976,
174981,
},
["Garrison - Reset Guard Race"] = {
174977,
},
["Illusion: Blood Draining"] = {
174979,
217262,
},
["Slick Acid-Coating"] = {
174980,
174982,
},
["Smash 'n Grab"] = {
174983,
},
["Follower: Leeroy Jenkins"] = {
174984,
},
["Tormmok's Sword"] = {
174985,
175019,
},
["Fragmented Thoughts"] = {
174988,
},
["Swarming Slam"] = {
174989,
},
["Follower: Talon Guard Kurekk"] = {
174991,
},
["Summon Swarmleaf Stingers"] = {
174993,
},
["Caustic Air"] = {
174994,
},
["You Failed"] = {
174995,
},
["Cleansing Stream"] = {
174996,
},
["Buzzing Breath"] = {
174997,
},
["Tank Healing"] = {
175000,
},
["Uncontrolled Growth"] = {
175002,
175031,
175038,
},
["Enchanted Weapon"] = {
175007,
201828,
201829,
},
["Slurrrp"] = {
175008,
},
["Slurp"] = {
175009,
282087,
290290,
},
["Follower: Delvar Ironfist"] = {
175015,
176224,
},
["Follower: Leorajh"] = {
175017,
},
["Test Flask"] = {
175021,
},
["Reclaiming"] = {
175024,
303591,
412642,
},
["Follower: Ziri'ak"] = {
175025,
},
["Disgusting Spray"] = {
175027,
},
["Arcane Summoning"] = {
175028,
175029,
},
["Legendary Test Spell [INTERNAL ONLY]"] = {
175030,
},
["Siege Mode"] = {
175032,
},
["Warspear Outpost to Stormshield Hold"] = {
175042,
},
["Breaking Free"] = {
175051,
193017,
257256,
257322,
388558,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 3 Intro] Shadowmoon"] = {
175053,
},
["Grappling"] = {
175054,
175063,
347338,
347340,
347343,
347344,
347345,
347385,
347386,
347387,
347388,
347389,
347390,
347391,
347393,
347394,
347395,
440991,
441017,
449908,
470146,
470156,
470157,
470161,
470162,
470947,
470949,
1294153,
1294183,
1294184,
1294186,
1294188,
1295674,
},
["Champion of the Coliseum"] = {
175059,
176747,
},
["Bop"] = {
175062,
253396,
446024,
449347,
},
["Mince Finely"] = {
175064,
175066,
175067,
175068,
},
["Dance Off!"] = {
175065,
},
["Tick"] = {
175069,
274430,
},
["Illusion: Jade Spirit"] = {
175070,
217266,
},
["Illusion: Frostbrand"] = {
175071,
217448,
},
["Illusion: Flametongue"] = {
175072,
217447,
},
["Illusion: Windfury"] = {
175074,
217450,
},
["Goren Nibbler"] = {
175075,
},
["Illusion: Earthliving"] = {
175076,
217446,
},
["Illusion: Rockbiter"] = {
175078,
217449,
},
["Nibbler Submerge"] = {
175082,
},
["Illusion: Mending"] = {
175085,
217264,
},
["Illusion: River's Song"] = {
175086,
},
["Animate Slag"] = {
175088,
175089,
175091,
175941,
175954,
175963,
},
["Update Resources on Apply"] = {
175090,
},
["Commander's Battle Standard"] = {
175092,
175095,
},
["Reward"] = {
175093,
175094,
178365,
178366,
369830,
461316,
},
["Iron Hide"] = {
175097,
},
["Defiled Blood"] = {
175098,
175101,
},
["Dew Bolt"] = {
175099,
},
["Massive Rocket"] = {
175100,
175106,
182437,
},
["Gore Strike"] = {
175105,
},
["Personal Explosives"] = {
175109,
175114,
175137,
182438,
182443,
182453,
182699,
},
["Gulp"] = {
175112,
385525,
385551,
385555,
388245,
388248,
454622,
},
["Carry Sack"] = {
175121,
175394,
255711,
},
["Spiritfire Breath"] = {
175124,
},
["Mount Gronnling"] = {
175125,
},
["Coliseum Off-Limits"] = {
175126,
},
["Start P2 (Damaged Floor)"] = {
175127,
},
["Swarming Missiles"] = {
175128,
175130,
175131,
175133,
175134,
175138,
182439,
182440,
182454,
182455,
182456,
182457,
},
["Explosive Slime"] = {
175129,
175140,
175141,
},
["Infectious Rage"] = {
175142,
},
["When All Is Aligned - See Quest Invis 5"] = {
175143,
},
["Bladed Crusher"] = {
175147,
175148,
175149,
175150,
},
["Thousand Fangs"] = {
175151,
},
["Fangler Frenzy"] = {
175153,
},
["Bond of the Pack"] = {
175154,
},
["Ready 2HL"] = {
175155,
},
["Painful Pinch"] = {
175156,
},
["Stormshield Hold to Warspear Outpost"] = {
175157,
177799,
},
["Outcasts Exalted Quest Launch"] = {
175159,
},
["Outcasts Exalted Quest Pusher"] = {
175160,
},
["Bubble Spout"] = {
175161,
},
["Stone Blast"] = {
175162,
394800,
},
["Illusion: Flames of Ragnaros"] = {
175165,
217451,
},
["Feeding Time!"] = {
175169,
175170,
175171,
175172,
},
["Void Field"] = {
175174,
175177,
175181,
175183,
1235726,
},
["Destruction of the Terraces"] = {
175178,
178300,
},
["Acid Ground"] = {
175179,
},
["Disappear Maraad"] = {
175180,
},
["Forcecast Summon Ore Protector - Ashran"] = {
175185,
},
["Darkness Falling"] = {
175191,
175193,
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
["Savage Feast"] = {
175215,
},
["Poisoned Daggers"] = {
175236,
175240,
277989,
277990,
},
["Garrison - Standard Bearer - Alliance (self)"] = {
175237,
},
["Garrison - Standard Bearer - Alliance"] = {
175238,
},
["Paralytic Saliva"] = {
175241,
},
["Set Health (Random 65%-85%)"] = {
175248,
244972,
},
["Under Pressure"] = {
175256,
},
["Grown Goren Submerge"] = {
175258,
},
["Arcane Laceration"] = {
175270,
},
["Forcecast Summon Fireweed Herb Protector - Ashran"] = {
175277,
},
["Forcecast Summon Frostweed Herb Protector - Ashran"] = {
175278,
},
["Arcing Suppression"] = {
175279,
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
["Carrying Slag Containment Crate"] = {
175285,
},
["Void Armor"] = {
175286,
},
["Sean Whitesea Conversation"] = {
175288,
},
["Throw Slag Containment Crate"] = {
175290,
},
["Slag Explosion"] = {
175295,
},
["Darkness Falls: Instantly Despawn Personal Phase"] = {
175298,
},
["Breath of Cinders"] = {
175302,
},
["Dark Side of the Moon: Instantly Despawn Personal Phase"] = {
175304,
},
["Ashen Rain"] = {
175308,
175309,
},
["Azure Storm"] = {
175317,
175318,
175334,
},
["Kromog's Fury"] = {
175329,
175330,
175331,
},
["Rocket Sounds"] = {
175333,
},
["Blood Bash"] = {
175335,
178820,
472216,
1214897,
},
["\"Seeking the Truth\" - spawn check"] = {
175357,
},
["Bone Rattling Howl"] = {
175358,
228204,
},
["Enchanted Bones"] = {
175359,
},
["Dread Rattle"] = {
175360,
},
["The Talon King: Bonus Objective Blocker Aura"] = {
175361,
},
["Sanketsu"] = {
175364,
},
["Nat's Allure"] = {
175369,
},
["Sharp Teeth"] = {
175372,
},
["Corpse Clobber"] = {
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
["Ocean Tarot"] = {
175389,
},
["Laughing Tarot"] = {
175390,
},
["Tracking Quest - See Rexxar Quest Giver 002 (Complete Quest)"] = {
175391,
},
["Savage Tarot"] = {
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
["Iron Mauler"] = {
175400,
175401,
},
["Whirling Lava Breath"] = {
175407,
175408,
},
["Blessing of K'ure"] = {
175409,
},
["Incandescent Power"] = {
175410,
175411,
175412,
},
["Akatha Cosmetics"] = {
175413,
},
["DIG!!!"] = {
175415,
},
["A Clever Disguise"] = {
175416,
175819,
},
["Blazing Winds"] = {
175417,
175420,
175421,
175423,
175424,
},
["No Resurrect Aura"] = {
175422,
},
["Earth Shaker"] = {
175428,
257747,
},
["Blessing of K'ara"] = {
175431,
175432,
},
["Stout Augmentation"] = {
175439,
},
["Clear No Resurrect Aura"] = {
175440,
},
["Crushing Grip"] = {
175443,
175444,
175452,
204611,
204613,
204643,
204644,
204645,
204646,
204649,
204650,
204651,
204658,
258149,
258151,
258152,
},
["Blessing of D'ore"] = {
175446,
175448,
175449,
},
["Bone Grinder"] = {
175453,
175454,
204892,
204903,
},
["Salute"] = {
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
["Hyper Augmentation"] = {
175456,
},
["Focus Augmentation"] = {
175457,
},
["Flame On!"] = {
175458,
175459,
439616,
439698,
},
["Slave Helper"] = {
175460,
},
["Sadistic Slice"] = {
175461,
},
["Bashing Swipe"] = {
175462,
},
["Sadistic Frenzy"] = {
175463,
},
["Petting"] = {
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
["Potent Toxin"] = {
175467,
},
["Recover Artifacts"] = {
175470,
},
["Felfire Bolt"] = {
175479,
180327,
228930,
234497,
237865,
242355,
251044,
340760,
342534,
423464,
},
["Fel Rain"] = {
175480,
175484,
218760,
218761,
218762,
238306,
238307,
238312,
238313,
240231,
240232,
},
["Magma Burn"] = {
175481,
407354,
407357,
464362,
},
["Battle Commands"] = {
175482,
175485,
},
["Magma Smash"] = {
175483,
},
["Fel Flare"] = {
175487,
175488,
175489,
},
["Attack Pale"] = {
175491,
175505,
},
["Nearby Pale"] = {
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
["Twisted Flame"] = {
175495,
175497,
175501,
175506,
},
["Cancel Invalid Auras"] = {
175496,
},
["Blaze of the Legion"] = {
175507,
175512,
},
["A Worthy Vessel: Abandon"] = {
175508,
},
["Guiding Light"] = {
175509,
175511,
175516,
181197,
181198,
293726,
293727,
294216,
294219,
294371,
1248423,
},
["Autographed Hearthstone Card"] = {
175513,
},
["Pick Consume Target"] = {
175514,
},
["Player On Balcony A"] = {
175515,
},
["Player On Balcony B"] = {
175518,
},
["The Essence of Flame"] = {
175519,
175600,
},
["Murloc Rush"] = {
175520,
175521,
175523,
175524,
179088,
},
["Portal: Garrison"] = {
175522,
175525,
},
["Dummy Interact (Looting)"] = {
175534,
},
["Arcane Mending"] = {
175535,
},
["First Time in Garrison"] = {
175536,
},
["Get Down!"] = {
175537,
175538,
175889,
175890,
},
["Void Communion"] = {
175539,
},
["Firaga Kill Credit"] = {
175541,
},
["Divine Intervention"] = {
175552,
175553,
175893,
348505,
},
["Terokk's Embrace"] = {
175560,
175561,
175921,
},
["Rekindling..."] = {
175568,
},
["Burnt Out!"] = {
175569,
175602,
},
["Rain of Spears"] = {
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
["Void Touch"] = {
175581,
},
["Essence of Flame Dropped"] = {
175582,
},
["Living Blaze"] = {
175583,
175585,
},
["Essence of Flame Drop"] = {
175584,
},
["Call of the Void"] = {
175589,
201864,
201867,
251468,
251469,
261413,
271700,
276959,
293947,
293948,
293959,
293980,
293982,
403973,
403977,
1228192,
1228325,
1234230,
1234236,
1234237,
1234238,
1237837,
1237868,
1237869,
1237875,
1246134,
1246135,
1251405,
1251409,
1252408,
1252412,
1255462,
1255465,
1255470,
1256787,
1263866,
1263867,
1263868,
1270923,
},
["Quest Invis 18"] = {
175591,
},
["Arkonite Empowerment"] = {
175592,
},
["Council Supplies: Fortitude"] = {
175595,
175669,
},
["Council Supplies: Speed"] = {
175596,
175667,
},
["Council Supplies: Renewal"] = {
175597,
175662,
},
["Devouring Leap"] = {
175598,
},
["Tainted Claws"] = {
175601,
},
["Gripping Slag"] = {
175603,
175605,
},
["Ascend to Bladespire"] = {
175604,
},
["Picking Up..."] = {
175606,
423485,
423490,
426798,
426801,
466771,
466794,
466800,
466804,
},
["Dark Frenzy"] = {
175607,
178586,
1303260,
1303261,
},
["Ascend to Karabor"] = {
175608,
},
["Unbind Flame"] = {
175609,
},
["Arterial Slash"] = {
175611,
219182,
},
["Unleash Flame"] = {
175612,
175613,
},
["Frostfang"] = {
175617,
},
["Tentacle Slap"] = {
175619,
245005,
},
["Valor of the Council"] = {
175623,
},
["Grievous Mortal Wounds"] = {
175624,
},
["Fiery Headbutt"] = {
175626,
},
["Claw of the Outcasts"] = {
175630,
},
["Mocking Skull"] = {
175632,
175639,
},
["Inspiring Battle Standard"] = {
175637,
176252,
176300,
176303,
176313,
176315,
},
["Arcane Arrow"] = {
175641,
399033,
417699,
},
["Rune of Disintegration"] = {
175648,
175654,
1236583,
1236711,
},
["By Fire Be... Merged?"] = {
175655,
},
["Slagnarok"] = {
175659,
},
["Carry Scroll"] = {
175660,
213399,
341380,
},
["That Was Entirely Unnecessary"] = {
175661,
},
["Council Supplies"] = {
175663,
},
["Packing Explosive Ore"] = {
175670,
},
["Empty Sack"] = {
175671,
},
["Throw Explosive Ore"] = {
175672,
},
["Explosive Ore"] = {
175674,
},
["Stingtail Swarm"] = {
175676,
175677,
},
["Nature's Control"] = {
175682,
},
["Feral Knockback"] = {
175684,
},
["Stopping Power"] = {
175686,
},
["Soul Void"] = {
175694,
175695,
175696,
175698,
},
["Disabling Technique"] = {
175697,
},
["Emerald Drake"] = {
175700,
},
["Siege Blast"] = {
175703,
175704,
175705,
175706,
175709,
},
["Summon Burning Scamp"] = {
175711,
},
["Summon Felfire Scamp"] = {
175712,
},
["Summon Shadowflame Trickster"] = {
175713,
},
["Madness"] = {
175714,
175828,
175829,
175831,
201041,
255612,
305131,
305132,
305133,
305135,
305137,
305139,
311034,
312380,
324660,
1266768,
1269544,
},
["Pilfer"] = {
175715,
182747,
},
["Pilfered"] = {
175716,
175717,
175718,
},
["Tides of Blood"] = {
175721,
175723,
175728,
},
["Item - 6.0 Reputation - Frostwolf Orcs - Honored - Trinket Proc Summon Guardian"] = {
175724,
},
["Frostwolf"] = {
175725,
},
["Felfire Blast"] = {
175729,
175730,
175744,
175769,
},
["Item - 6.0 Reputation - Council of Exarchs - Honored - Trinket Proc Summon Guardian"] = {
175732,
},
["Paladin Protector"] = {
175733,
},
["Item - 6.0 Reputation - Outcast Arakkoa - Honored - Trinket Proc Summon Guardian"] = {
175734,
},
["Saberon Bodyguard"] = {
175735,
},
["Item - 6.0 Reputation - Steamwheedle Preservation Society - Honored - Trinket Proc Summon Guardian"] = {
175736,
},
["The Thumper"] = {
175737,
},
["Item - 6.0 Reputation - Laughing Skull Orcs - Honored - Trinket Proc Summon Guardian"] = {
175738,
},
["Laughing Skull Berserker"] = {
175739,
},
["Item - 6.0 Reputation - Sha'tari Defense - Honored - Trinket Proc Summon Guardian"] = {
175740,
},
["Sha'tari Golem"] = {
175741,
},
["Garrison - Standard Bearer - Set New Spot (Set Guards to Ignore Combat)"] = {
175746,
},
["Big Sharp Nasty Claws"] = {
175747,
},
["Slag Breath"] = {
175748,
175752,
196694,
207284,
226424,
},
["Wind Prison"] = {
175749,
},
["Blazing Crystal"] = {
175750,
},
["Mr. Pinchies"] = {
175753,
},
["Mr. Pinchy's Wild Ride"] = {
175754,
},
["Distribute Food Pellet"] = {
175758,
175794,
},
["Ticking Sound"] = {
175759,
},
["Garrison - Guard (Battle Standard)"] = {
175760,
},
["Arakkoa Idol"] = {
175761,
},
["Draenor Cartographer's Notes"] = {
175764,
},
["Might of the Ogron"] = {
175766,
176029,
},
["6.0 Pet Battles - Pet Supplies (Bulging)"] = {
175767,
},
["Wings of the Outcasts"] = {
175771,
},
["Boulder Pile"] = {
175772,
176610,
},
["Ultra-refined Nutrient Sphere Cosmetic"] = {
175773,
},
["Gems Revealed"] = {
175777,
175778,
},
["Chest Revealed"] = {
175782,
175783,
},
["Aggro Slimes"] = {
175786,
},
["Colossal Slam"] = {
175788,
175789,
175791,
175793,
225132,
232044,
268348,
450406,
450407,
468832,
},
["Draenic Swiftness Potion"] = {
175790,
175853,
},
["Free Arakkoa Laborer"] = {
175795,
},
["Super Well Fed"] = {
175797,
},
["Morale"] = {
175802,
178197,
},
["Bust"] = {
175803,
},
["Idol"] = {
175805,
},
["Necklace"] = {
175807,
},
["Void Mend"] = {
175809,
},
["Hungry Stomp"] = {
175810,
},
["Sea Giant Temp FX"] = {
175813,
},
["Draenic Living Action Potion"] = {
175817,
175867,
299260,
},
["Feast (AI Cast)"] = {
175818,
},
["Pure Rage"] = {
175821,
},
["Summon Hammer"] = {
175822,
},
["Summon Bust"] = {
175823,
},
["Summon Idol"] = {
175824,
},
["Summon Necklace"] = {
175825,
},
["Hungry Charge"] = {
175826,
175846,
354255,
354259,
465785,
465791,
},
["Apexis Energy"] = {
175838,
175843,
},
["Draenic Water Walking"] = {
175841,
},
["Illusory Nightmares"] = {
175847,
},
["Summon Grulkor At Dead Heart"] = {
175852,
},
["Mar'gok Teleport"] = {
175855,
},
["Crashing Lava"] = {
175857,
175878,
175882,
175883,
175886,
},
["Retake Faronaar: Libram of Fel Knowledge Impact"] = {
175864,
},
["Draenic Invisibility Potion"] = {
175865,
},
["Draenic Water Breathing Elixir"] = {
175866,
},
["Pure Rage Potion"] = {
175868,
},
["Draenic Water Walking Elixir"] = {
175869,
},
["Bloodthief"] = {
175875,
175877,
},
["Secrets of Draenor Alchemy"] = {
175880,
},
["Demonic Nova"] = {
175881,
},
["Destroy Trophy"] = {
175884,
},
["Floating Garmets"] = {
175885,
175908,
},
["Acquire Treasure Map: Frostfire"] = {
175887,
},
["Jump into Pit"] = {
175888,
},
["Acquire Treasure Map: Shadowmoon Valley"] = {
175894,
},
["Acquire Treasure Map: Gorgrond"] = {
175895,
},
["Acquire Treasure Map: Talador"] = {
175896,
},
["Acquire Treasure Map: Spires of Arak"] = {
175897,
},
["Acquire Treasure Map: Nagrand"] = {
175898,
},
["Rune of Unmaking"] = {
175899,
},
["Cosmetic - Sit and Cry Breakable"] = {
175902,
},
["Blazing Slayer"] = {
175905,
},
["Mar'gok Boredeom Meter"] = {
175907,
},
["Psych Bomb"] = {
175909,
175927,
},
["Captain's Whistle"] = {
175914,
},
["Secret Meeting Conversation"] = {
175916,
},
["Shredding Charge"] = {
175917,
175918,
175919,
175923,
},
["Breath of Annihilation"] = {
175922,
223204,
},
["Fel Comet"] = {
175928,
175929,
175930,
175933,
176044,
176045,
176046,
},
["Strained Tendons"] = {
175934,
175935,
},
["Stressed Muscles"] = {
175936,
175937,
},
["Giga Smash"] = {
175953,
},
["Summon Nat Pagle - Draenor Fishing - Garrison Perk"] = {
175955,
},
["Trembling Stomp"] = {
175956,
197816,
208730,
211186,
211190,
211193,
217733,
278595,
},
["Ping Summoner"] = {
175958,
240669,
249282,
273033,
316352,
},
["Venomous Fangs"] = {
175960,
254281,
274590,
316915,
316917,
369417,
369419,
},
["Cosmetic Axe Throw"] = {
175961,
175962,
},
["Clear Quest"] = {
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
378000,
409235,
1234949,
1248080,
},
["Rain of Slag"] = {
175981,
175982,
},
["Rain of Slag Visual"] = {
175983,
175985,
},
["Convert Demon"] = {
175984,
},
["Turned Demon Summon"] = {
175989,
},
["Big Grob's Big Beer"] = {
175990,
},
["Death Howl"] = {
175992,
},
["Lumbering Strength"] = {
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
["Savage Vines"] = {
176001,
176004,
},
["Cosmetic Axe Throw Kill"] = {
176007,
},
["Raise Fire Pillars"] = {
176008,
329419,
},
["Demonwrath"] = {
176009,
176932,
177888,
193439,
193440,
},
["Grow Untamed Mandragora"] = {
176013,
176014,
},
["Book of Rebirth"] = {
176021,
},
["Getting Angry"] = {
176023,
176024,
241594,
},
["Lava Wreath"] = {
176025,
176027,
192571,
192631,
193353,
193354,
213212,
213216,
},
["Invisible"] = {
176026,
228525,
246274,
250873,
283126,
302332,
307195,
310407,
336317,
345820,
356741,
358960,
360824,
363704,
371124,
392191,
395375,
420556,
428208,
441757,
1214685,
},
["Void Zephyr"] = {
176030,
176036,
},
["Flametongue"] = {
176031,
176032,
176033,
176034,
176038,
176039,
194084,
295541,
295543,
},
["Triple Strike"] = {
176043,
413487,
413489,
466446,
466449,
466452,
466456,
},
["Miner's Coffee"] = {
176049,
},
["Grob's Fancy Brew"] = {
176057,
},
["Secrets of Draenor Tailoring"] = {
176058,
},
["Unleashed Mania"] = {
176059,
},
["Preserved Mining Pick"] = {
176061,
},
["Give Ketya Shrediron Quest Credit"] = {
176063,
},
["Sinister Spores"] = {
176064,
},
["Phoenix Strike"] = {
176066,
176086,
282039,
282043,
284388,
284389,
284390,
284392,
284561,
287163,
},
["Back in Time: Blasted Lands"] = {
176068,
},
["Player Health Watcher"] = {
176073,
},
["Follower: Dark Ranger Velonara"] = {
176075,
},
["Targeted by the Tower Mage"] = {
176076,
},
["Cast Flash of Light"] = {
176077,
},
["Cast Lay on Hands"] = {
176078,
},
["Will Breaker"] = {
176079,
227670,
227672,
},
["Secrets of Draenor Jewelcrafting"] = {
176087,
},
["Secrets of Draenor Leatherworking"] = {
176089,
},
["Secrets of Draenor Blacksmithing"] = {
176090,
},
["Phoenix Flames"] = {
176098,
257541,
257542,
420182,
420183,
450463,
450506,
1251907,
1251908,
},
["Follower: Hulda Shadowblade"] = {
176101,
},
["Fixate on Maladaar"] = {
176102,
176103,
},
["Instructions"] = {
176104,
},
["Non-Rylak-Seeking-Missiles"] = {
176105,
},
["Brawler's Draenic Agility Potion"] = {
176107,
},
["Brawler's Draenic Intellect Potion"] = {
176108,
},
["Brawler's Draenic Strength Potion"] = {
176109,
},
["Transform: Genie"] = {
176110,
},
["Brawler's Healing Tonic"] = {
176114,
230038,
},
["Dire Hoof"] = {
176118,
326400,
},
["Stinging Sands"] = {
176119,
176461,
177462,
},
["Flurry of Knives"] = {
176120,
176122,
176135,
},
["Volatile Fire"] = {
176121,
176123,
230031,
},
["Venomous Shot"] = {
176124,
},
["Volcanic Activity"] = {
176130,
176132,
176149,
},
["Everbloom Peachick"] = {
176137,
},
["Sentinel's Companion"] = {
176140,
},
["Hardened Slag"] = {
176141,
},
["Slay Elemental"] = {
176143,
},
["Exposed"] = {
176145,
282055,
282056,
282057,
282058,
282059,
282060,
282062,
282063,
331989,
430199,
430240,
},
["Volcanic Fallout"] = {
176146,
176150,
},
["Whispers of Insanity"] = {
176151,
385481,
},
["Fortune Favors the Bold"] = {
176153,
176154,
},
["Flag Players for Freebie Queue"] = {
176155,
},
["Hammered"] = {
176156,
},
["Tanaan Intro Finale Cinematic"] = {
176159,
177078,
177079,
},
["Transform: Doubtfire"] = {
176161,
},
["Tower Mage Targeting Aura"] = {
176162,
},
["Freezing Field"] = {
176163,
176165,
176169,
},
["Ancient Rune"] = {
176164,
176216,
176229,
},
["Summon Voidcaller"] = {
176166,
1262523,
},
["Voidcaller Despawn"] = {
176167,
},
["Voidcaller Despawn Aura"] = {
176168,
},
["Molten Firestorm"] = {
176171,
176172,
176178,
176181,
176182,
176183,
},
["Doubt Fire"] = {
176175,
},
["Coliseum Kill Credit"] = {
176176,
176299,
},
["Gamon's Heroic Spirit"] = {
176179,
176197,
},
["Duplicate Millhouse"] = {
176180,
176196,
},
["Earth Smash"] = {
176186,
176187,
221126,
221127,
},
["Mystery Keg"] = {
176199,
176202,
176203,
176205,
176206,
176209,
176212,
},
["Quest Complete Fight/Kill/Salute"] = {
176200,
},
["Summon Mok'e"] = {
176201,
},
["Frozen Winds"] = {
176207,
176215,
},
["Charging Roll"] = {
176210,
},
["Charging Charge"] = {
176211,
},
["Ice Shard Cosmetic Frozen Wind"] = {
176213,
},
["Mighty!"] = {
176214,
},
["Kick Basket"] = {
176222,
},
["Send Loser Booby Prize"] = {
176223,
},
["Flag for Booby Prize"] = {
176226,
},
["Cheered Up"] = {
176234,
},
["Aftershocks"] = {
176237,
176240,
178441,
194431,
194432,
375494,
},
["Set Gladiator Triggers"] = {
176239,
},
["Teleport: Warspear"] = {
176242,
},
["Teleport: Stormshield"] = {
176248,
},
["Wooden Fists"] = {
176249,
},
["Quick Recovery"] = {
176253,
},
["Earthen Burst"] = {
176259,
178679,
178682,
},
["Northrend Winds"] = {
176267,
204088,
},
["Venom Strike"] = {
176271,
443397,
443401,
1287102,
1287116,
1287118,
1287121,
1287122,
},
["Shadow Wraith Visual"] = {
176272,
},
["Encroaching Void"] = {
176277,
178801,
},
["Revitalizing Waters"] = {
176280,
444127,
1246664,
},
["Aviana's Feather"] = {
176282,
176286,
},
["Knee Shot"] = {
176284,
},
["Controller Bunny Area Trigger"] = {
176294,
},
["Open Bombay Doors!"] = {
176298,
},
["Erupting Geysers"] = {
176305,
176307,
176308,
176311,
176317,
},
["Feral Lash"] = {
176309,
},
["Lilian's Warning Sign"] = {
176310,
},
["Infiltrating the Sargerei"] = {
176319,
},
["Battle for Shattrath Cinematic"] = {
176320,
176321,
176323,
176880,
},
["Ogre Cage Key"] = {
176324,
},
["Timeless Pact"] = {
176325,
},
["Objective Beam"] = {
176329,
},
["Create Foggy Noggin Brew"] = {
176348,
},
["Choking Powder"] = {
176354,
176355,
176361,
176368,
176370,
},
["Blazing Charge"] = {
176359,
176360,
176386,
176387,
176389,
176391,
233098,
375431,
375436,
375439,
375447,
375449,
375455,
375465,
375486,
},
["Has Foggy Noggin Elixir"] = {
176372,
},
["Foggy Noggin Brew"] = {
176375,
},
["Foggy Noggin Brew (Consume Brew)"] = {
176376,
},
["Drink Foggy Noggin Brew"] = {
176378,
},
["Greasy Mutton"] = {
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
["Second Mug"] = {
176390,
},
["Fine Blue and Gold Tent"] = {
176392,
},
["[DND]Upgrade Ring"] = {
176394,
176906,
177059,
177068,
177072,
177073,
178030,
178031,
178032,
178033,
178034,
178035,
178036,
178037,
178038,
},
["Shadowflame Axes"] = {
176395,
176396,
176400,
},
["Fine Blue and Purple Tent"] = {
176397,
},
["Spiked Collar"] = {
176398,
176428,
},
["Fine Blue and Green Tent"] = {
176399,
},
["Ironskin Tent"] = {
176401,
},
["Outcast's Tent"] = {
176402,
},
["Key Ring"] = {
176403,
176406,
},
["Enchanter's Tent"] = {
176404,
},
["Savage Leather Tent"] = {
176405,
},
["Archmage's Tent"] = {
176408,
},
["Brute's Tent"] = {
176409,
},
["Entangling Vines"] = {
176410,
178118,
207908,
284458,
284476,
362183,
387038,
},
["Sturdy Tent"] = {
176411,
},
["Crusader's Tent"] = {
176412,
},
["Blood Elven Tent"] = {
176413,
},
["High Elven Tent"] = {
176414,
},
["Deathweaver's Hovel"] = {
176415,
},
["Patchwork Hut"] = {
176416,
},
["Elune's Retreat"] = {
176417,
},
["Orgrimmar's Reach"] = {
176418,
},
["Simple Tent"] = {
176420,
},
["Distressingly Furry Tent"] = {
176421,
},
["Ornate Alliance Tent"] = {
176422,
},
["Ornate Horde Tent"] = {
176424,
},
["Voodoo Doctor's Hovel"] = {
176425,
},
["Nomad's Spiked Tent"] = {
176426,
},
["Moroes' Famous Polish"] = {
176438,
},
["End of Time"] = {
176439,
},
["Shadowflame Pyre"] = {
176440,
176441,
176442,
176445,
176446,
176449,
},
["World - No Pants, no Belt, no shirt"] = {
176443,
},
["Caustic Breath"] = {
176444,
176707,
298768,
298769,
},
["Rancid Talons"] = {
176451,
176454,
},
["Clear Mage Bonus Objective Auras"] = {
176452,
},
["Clear Bonus Priest Objective Credit"] = {
176453,
},
["Throw Apple"] = {
176457,
277339,
277938,
1284615,
},
["A Blip in Time"] = {
176459,
},
["Kyb's Foolish Perseverance"] = {
176460,
},
["Ripples in Time"] = {
176464,
},
["Arcane Supernova"] = {
176465,
176642,
177569,
},
["Arcane Manipulation"] = {
176466,
},
["Last Steps - Abandon"] = {
176477,
176478,
},
["Solar Prison"] = {
176479,
},
["Drafting Table Interact"] = {
176480,
176723,
},
["Facing Demons: Abandon"] = {
176481,
},
["Combine"] = {
176482,
176483,
176484,
176485,
176486,
176487,
176488,
176489,
176490,
176491,
176791,
176934,
1250167,
1250183,
1276358,
},
["Spiked Net"] = {
176502,
},
["Draenor Merchant Order"] = {
176513,
},
["Erupting Poison"] = {
176515,
},
["Spawn Spell Flames"] = {
176520,
},
["From the Shadows"] = {
176523,
176524,
184918,
192428,
192431,
192432,
192434,
192439,
193642,
320003,
},
["Growing Shadows"] = {
176525,
176533,
},
["Crushing Assault"] = {
176526,
176527,
176528,
278751,
278824,
278826,
},
["Shadow Shapes"] = {
176529,
176530,
},
["Collect Plans"] = {
176531,
},
["Sargerei Battle Plans"] = {
176532,
},
["Shadowy Shape"] = {
176534,
176536,
176541,
},
["Open Codex"] = {
176535,
},
["Eyes of the Abyss"] = {
176537,
},
["Gaze Range Indicator"] = {
176539,
},
["Shadow Claws"] = {
176542,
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
321249,
337246,
373509,
374273,
},
["Summon Iron Horde Ambusher"] = {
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
["Barbed Chain"] = {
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
["Price on your Head"] = {
176556,
176562,
176564,
},
["Swift Winds"] = {
176559,
},
["Summon Iron Horde Ambusher Prevention"] = {
176561,
},
["Spawn Smoke (Spirit Lion)"] = {
176563,
},
["Follower: Millhouse"] = {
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
["Guardian of the Forge"] = {
176588,
},
["Touch of the Naaru"] = {
176594,
180670,
},
["Firefury Totem"] = {
176595,
},
["Combustion Nova"] = {
176605,
176608,
},
["Sulfuric Acid"] = {
176606,
},
["Iron Shard"] = {
176607,
},
["Corroded Shard"] = {
176609,
},
["Fumarole"] = {
176611,
176612,
176613,
176614,
},
["Sanctified Nova"] = {
176617,
176636,
176667,
1295033,
},
["Sulfuric Acid Pool"] = {
176622,
176623,
},
["Eviscerating Strike"] = {
176628,
176631,
},
["Blackrock Flamethrower"] = {
176632,
176653,
176686,
177381,
177627,
177908,
},
["Unmatched Brutality"] = {
176633,
},
["Flesh Render"] = {
176634,
176635,
},
["Sanctified Charge"] = {
176637,
176638,
},
["Skulking"] = {
176643,
176645,
176661,
358696,
},
["Solace of the Forge"] = {
176644,
},
["Nether Attraction"] = {
176646,
176647,
176684,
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
318134,
344092,
451009,
},
["Summon Lava Fury"] = {
176663,
176664,
369129,
},
["Happy Fun Skull"] = {
176665,
},
["Tickle Totem"] = {
176668,
176669,
},
["Titan Ball"] = {
176674,
},
["Drops from Heaven"] = {
176675,
176677,
176680,
},
["Demonic Eye"] = {
176678,
},
["Shield of the Naaru"] = {
176679,
},
["Soul Inhale"] = {
176681,
176699,
176700,
178485,
178489,
178602,
},
["Summon Leorajh Actor"] = {
176682,
},
["Power Stomp"] = {
176683,
336666,
336667,
336668,
336669,
},
["Divine Smash"] = {
176689,
176694,
},
["Divine"] = {
176690,
},
["Shattrath Defense Crystal"] = {
176692,
},
["Shattrath Defense System"] = {
176693,
176697,
},
["Bone Fragments"] = {
176695,
},
["Phantom Bolt"] = {
176696,
},
["Tier 1 Kill Credit"] = {
176698,
},
["Chain Right"] = {
176703,
},
["Chain Left"] = {
176705,
},
["Summon Shattrath Defense Crystal"] = {
176706,
},
["Explosive Iron Stars"] = {
176714,
},
["Explosive Iron Star"] = {
176717,
176746,
177472,
},
["Screech Aura"] = {
176744,
},
["Black Whirlwind"] = {
176750,
},
["Crystal"] = {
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
1243781,
1246077,
},
["The Burning Blade"] = {
176755,
},
["Goren \"Log\" Roller"] = {
176759,
},
["Iron Star Roller"] = {
176762,
},
["Impact!"] = {
176763,
},
["Champion Stone"] = {
176764,
},
["Volatile Burst!"] = {
176765,
},
["Risky Recall"] = {
176766,
},
["Energy Field"] = {
176778,
230292,
245082,
},
["WARNING!"] = {
176781,
},
["Energy of Life"] = {
176783,
177479,
178073,
},
["Pain Field"] = {
176784,
},
["Soulsaver"] = {
176785,
176787,
},
["Soulmirror"] = {
176788,
176789,
},
["Portal: Ashran"] = {
176792,
},
["Energy of Rejuvenation"] = {
176793,
177480,
},
["Flaming Shot"] = {
176796,
257144,
},
["Forage Food"] = {
176797,
},
["Blessing of Spirits"] = {
176798,
},
["Fiery Crash"] = {
176800,
176803,
176804,
},
["Quest Complete: 37318"] = {
176801,
},
["Quest Accept: 37318"] = {
176808,
},
["Poke"] = {
176821,
310063,
310072,
395021,
417930,
422595,
422668,
422669,
},
["Ancestor's Memory"] = {
176832,
},
["Generic Play Temp Mono"] = {
176834,
},
["Fate of Karabor Music Timer"] = {
176835,
178705,
},
["No Hammer"] = {
176839,
},
["Jewelcrafting Quest Reward Amounts"] = {
176844,
},
["Spores"] = {
176847,
405648,
405649,
1294524,
},
["Spore Spray"] = {
176848,
333832,
},
["Malefic Slam"] = {
176851,
176852,
176854,
176855,
},
["Hyper"] = {
176853,
},
["Monstrous Vines"] = {
176856,
176857,
176858,
176860,
},
["Heaven's Wrath"] = {
176866,
176867,
176868,
176870,
176871,
421558,
},
["Faultless Defiance"] = {
176869,
},
["Play Fifth Clue"] = {
176872,
},
["Turnbuckle Terror"] = {
176873,
},
["Vision of the Cyclops"] = {
176876,
},
["Garrison - Attack - Ambient Light - Ogres"] = {
176877,
},
["Lub-Dub"] = {
176878,
},
["Caustic Healing"] = {
176879,
},
["Turbulent Emblem"] = {
176881,
},
["Turbulent Focusing Crystal"] = {
176882,
},
["Turbulent Vial of Toxin"] = {
176883,
},
["Turbulent Relic of Mendacity"] = {
176884,
},
["Turbulent Seal of Defiance"] = {
176885,
},
["Fixate on Yrel"] = {
176886,
},
["Angry Brewfest Letter"] = {
176887,
},
["Hearthstone Board"] = {
176888,
},
["Golden Hearthstone Card: Lord Jaraxxus"] = {
176889,
},
["Winning Hand"] = {
176890,
},
["Summon Spike"] = {
176893,
235342,
},
["Farondis' Journal"] = {
176894,
177080,
},
["Alliance Flag of Victory"] = {
176895,
},
["Horde Flag of Victory"] = {
176896,
},
["Warlord's Flag of Victory"] = {
176897,
},
["Gnomebulation"] = {
176898,
},
["Gladiator's Banner"] = {
176899,
176900,
},
["Warlord's Banner"] = {
176901,
},
["Fizzlebang's Folly"] = {
176903,
},
["Item - Attacks Proc Mastery [Fizzlebang's Folly]"] = {
176904,
},
["Super Sticky Glitter Bomb"] = {
176905,
},
["Decontamination Credit"] = {
176908,
},
["Bajheric Bangle"] = {
176912,
},
["Item - Attacks Proc Strength [Bajheric Bangle]"] = {
176913,
},
["Everblooming Thorny Hibiscus"] = {
176914,
},
["Item - Attacks Proc Haste [Everblooming Thorny Hibiscus]"] = {
176915,
},
["Serrated Dagger"] = {
176916,
},
["Pajeet-Nov's Perpetual Puzzle"] = {
176917,
},
["Item - Attacks Proc Agility [Pajeet-Nov's Perpetual Puzzle]"] = {
176918,
},
["Winter Veil Beastlord Darmac"] = {
176919,
},
["Winter Veil Flamebender Ka'graz"] = {
176920,
},
["The Merry Butcher"] = {
176921,
},
["Winter Veil Commander Tharbek"] = {
176922,
},
["Winter Veil Ner'zhul"] = {
176923,
},
["Winter Veil Oshir"] = {
176924,
},
["Winter Veil Gug'rokk"] = {
176925,
},
["Winter Veil Soulbinder Nyami"] = {
176926,
},
["Bronzed Elekk Statue"] = {
176928,
},
["Item - Attacks Proc Versatility [Bronzed Elekk Statue]"] = {
176930,
},
["Formidable Fang"] = {
176935,
},
["Item - Attacks Proc Mastery [Formidable Fang]"] = {
176936,
},
["Formidable Relic of Blood"] = {
176937,
},
["Item - Attacks Proc Haste [Formidable Relic of Blood]"] = {
176938,
},
["Formidable Jar of Doom"] = {
176939,
},
["Item - Attacks Proc Mastery [Formidable Jar of Doom]"] = {
176940,
},
["Formidable Orb of Putrescence"] = {
176941,
},
["Item - Attacks Proc Mastery [Formidable Orb of Putrescence]"] = {
176942,
},
["Formidable Censer of Faith"] = {
176943,
},
["Item - Attacks Proc Haste [Formidable Censer of Faith]"] = {
176944,
},
["Delvar Ironfist"] = {
176948,
},
["Ranger Kaalya"] = {
176949,
},
["Rangari Chel"] = {
176950,
},
["Roona"] = {
176951,
},
["Arificer Romuul"] = {
176952,
},
["Vindicator Onaala"] = {
176953,
},
["Artificer Andren"] = {
176954,
},
["Shelly Hamby"] = {
176955,
},
["Qiana Moonshadow"] = {
176956,
},
["Daleera Moonfang"] = {
176957,
},
["Rulkan"] = {
176958,
},
["Fiona"] = {
176959,
},
["Admiral Taylor"] = {
176960,
},
["Defender Illona"] = {
176961,
},
["Meatball"] = {
176962,
231702,
},
["Dagg"] = {
176963,
},
["Nat Pagle"] = {
176964,
},
["Archmage Vargoth"] = {
176965,
},
["Phylarch the Evergreen"] = {
176966,
},
["Aknor Steelbringer"] = {
176967,
},
["Tormmok"] = {
176969,
},
["Blook"] = {
176970,
},
["Milhouse Manastorm"] = {
176971,
},
["Lantresor of the Blade"] = {
176972,
},
["Goldmane"] = {
176973,
},
["Abu'gar"] = {
176975,
},
["Item - Attacks Proc Versatility [Mote of the Mountain]"] = {
176976,
},
["Croman"] = {
176977,
},
["Immaculate Living Mushroom"] = {
176978,
},
["Item - Attacks Proc Critical Strike [Immaculate Living Mushroom]"] = {
176979,
},
["Heart of the Fury"] = {
176980,
},
["Item - Attacks Proc Haste [Heart of the Fury]"] = {
176981,
},
["Stoneheart Idol"] = {
176982,
},
["Item - Attacks Proc Critical Strike [Stoneheart Idol]"] = {
176983,
},
["Blackheart Enforcer's Medallion"] = {
176984,
},
["Kimzee Pinchwhistle"] = {
176985,
},
["Kurekk"] = {
176986,
},
["Item - Attacks Proc Haste [Blackheart Enforcer's Medallion]"] = {
176987,
},
["Talonpriest Ishaal"] = {
176988,
},
["Ziri'ak"] = {
176990,
},
["Leorajh"] = {
176991,
},
["Pleasure-Bot 8000"] = {
176992,
},
["Soulbinder Tuulani"] = {
176993,
},
["Ahm"] = {
176994,
},
["Leeroy Jenkins"] = {
176996,
},
["Choluna"] = {
176997,
},
["Thisalee Crow"] = {
176998,
235500,
235501,
235502,
235503,
239109,
239110,
292100,
},
["Alexi Barov"] = {
176999,
},
["Weldon Barov"] = {
177000,
},
["Penny Clobberbottom"] = {
177002,
},
["Glirin"] = {
177003,
},
["Bruto"] = {
177004,
},
["Pitfighter Vaandaam"] = {
177005,
},
["Spirit of Bony Xuk"] = {
177006,
},
["Rangari Erdanii"] = {
177007,
},
["Cleric Maluuf"] = {
177008,
},
["Karg Bloodfury"] = {
177009,
},
["Professor Felblast"] = {
177010,
},
["Dawnseeker Rukaryx"] = {
177011,
},
["Cacklebone"] = {
177012,
},
["Vindicator Heluun"] = {
177013,
},
["Dark Ranger Velonara"] = {
177014,
},
["Hulda Shadowblade"] = {
177015,
},
["Magister Krelas"] = {
177017,
},
["Magister Serena"] = {
177018,
},
["Vivianne"] = {
177019,
},
["Lokra"] = {
177020,
},
["Blademaster Na'Shra"] = {
177021,
},
["Gronnstalker Rokash"] = {
177022,
},
["Mulverick"] = {
177024,
},
["Ka'la"] = {
177025,
},
["Olin Umberhide"] = {
177027,
},
["Shadow Hunter Rala"] = {
177028,
},
["Kaz the Shrieker"] = {
177029,
},
["Benjamin Gibb"] = {
177030,
},
["Aeda Brightdawn"] = {
177031,
},
["Meaty Dragonspine Trophy"] = {
177035,
},
["Item - Attacks Proc Haste [Meaty Dragonspine Trophy]"] = {
177036,
},
["Velen's Memorial [INTERNAL ONLY]"] = {
177037,
},
["Balanced Fate"] = {
177038,
},
["Item - Attacks Proc Mastery [Balanced Fate]"] = {
177039,
},
["Tectus' Heartbeat"] = {
177040,
},
["Item - Attacks Proc Critical Strike [Tectus' Beating Heart]"] = {
177041,
},
["Screaming Spirits"] = {
177042,
},
["Secrets of Draenor Enchanting"] = {
177043,
},
["Item - Attacks Proc Mastery [Screaming Spirits]"] = {
177044,
},
["Secrets of Draenor Inscription"] = {
177045,
},
["Howling Soul"] = {
177046,
},
["Item - Attacks Proc Critical Strike [Howling Soul]"] = {
177047,
},
["Item - Attacks Proc Haste [Instability]"] = {
177052,
},
["Gazing Eye"] = {
177053,
297314,
297316,
297811,
297843,
359625,
},
["Secrets of Draenor Engineering"] = {
177054,
},
["Item - Attacks Proc Versatility [Gazing Eye]"] = {
177055,
},
["Blast Furnace"] = {
177056,
188252,
192039,
194487,
194522,
375510,
},
["Item - Attacks Proc Mastery [Blast Furnace]"] = {
177057,
},
["Wives and Family [INTERNAL ONLY]"] = {
177058,
},
["Squeak Squeak"] = {
177060,
},
["Item - Attacks Proc Spirit [Squeak Squeak]"] = {
177062,
},
["Item - Attacks Proc Critical Strike [Elemental Shield]"] = {
177064,
},
["Tier 3 Kill Credit"] = {
177069,
},
["Detonating"] = {
177070,
189132,
189134,
189135,
189137,
},
["Pouring Slag"] = {
177083,
},
["Sanitizing"] = {
177086,
1284159,
},
["Cleansing Steam"] = {
177087,
},
["Rapid Dagger Throw"] = {
177094,
},
["Forgemaster's Vigor"] = {
177096,
},
["Hammer Blows"] = {
177099,
},
["Battering"] = {
177102,
},
["Cracks!"] = {
177103,
},
["Special - Expansion Post-Launch Patch Quest Launch [DND] - JSB"] = {
177111,
},
["Pureshot Aura"] = {
177112,
},
["Call Beast"] = {
177129,
177136,
178409,
261913,
261919,
},
["Divine Purity"] = {
177146,
},
["Gladiator Leap"] = {
177148,
177149,
177151,
},
["Booming Shout"] = {
177150,
},
["Ravager Switfness"] = {
177153,
},
["Savage Remedy"] = {
177154,
},
["Ravager Swiftness"] = {
177156,
177162,
},
["MASSIVE Kick!"] = {
177157,
},
["Archmage's Incandescence"] = {
177159,
177160,
177161,
},
["Item - Attacks Proc Archmage's Incandescence"] = {
177163,
},
["Boon of Kor'lok"] = {
177164,
},
["Blade Twister"] = {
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
["Item - Attacks Proc Archmage's Greater Incandescence"] = {
177171,
},
["Archmage's Greater Incandescence"] = {
177172,
177175,
177176,
},
["Time Stomp"] = {
177179,
},
["Throw Worldbreaker"] = {
177183,
177184,
177186,
},
["Sulfur Spit"] = {
177185,
},
["Worldbreaker"] = {
177187,
},
["Sword Technique"] = {
177189,
},
["Morketh Bladehowl"] = {
177190,
},
["Miall"] = {
177191,
},
["Sha'tari Defender's Medallion"] = {
177192,
},
["Sha'tari Defender"] = {
177193,
177194,
177195,
},
["Magma Elemental Spawn Cosmetic"] = {
177196,
178451,
},
["Taunt Flag Targeting Alliance"] = {
177197,
},
["Taunt Flag Targeting Horde"] = {
177198,
},
["Taunt Flag Targeting Warlord"] = {
177199,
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
["Headhunter's Mark"] = {
177203,
},
["Summon Bat Companion"] = {
177204,
},
["Create Overcharged Demolisher"] = {
177205,
},
["Path of the Void"] = {
177206,
},
["Botani Camouflague"] = {
177207,
},
["Create Overcharged Siege Engine"] = {
177208,
},
["Path of the Void Flames"] = {
177211,
},
["Albino Chimaeraling"] = {
177212,
},
["Path of Flame"] = {
177214,
201909,
210621,
},
["Kaliri Hatchling"] = {
177215,
},
["Pygmy Cow"] = {
177216,
},
["Snapper"] = {
177217,
},
["Young Talbuk"] = {
177218,
},
["Littlehoof"] = {
177219,
},
["Nethaera's Light"] = {
177220,
184978,
},
["Mischievous Zephyr"] = {
177221,
},
["Playful Frostkin"] = {
177222,
},
["Slithershock Elver"] = {
177223,
},
["Laughing Stonekin"] = {
177224,
},
["Giggling Flame"] = {
177225,
},
["Thistlebrush Bud"] = {
177226,
},
["Sunfire Kaliri"] = {
177227,
},
["Deathsting Scorpid"] = {
177228,
},
["Sandshell Chitterer"] = {
177229,
},
["Tinder Pup"] = {
177230,
},
["False Knucklebump"] = {
177231,
},
["Argi"] = {
177232,
},
["Trunks"] = {
177233,
},
["Grommloc"] = {
177234,
},
["Craghoof Kid"] = {
177235,
},
["Kindleweb Spiderling"] = {
177236,
},
["Sparkleshell Sandcrawler"] = {
177237,
},
["Bone Serpent"] = {
177238,
},
["Inky"] = {
177239,
},
["Octopode Fry"] = {
177240,
},
["Poro"] = {
177241,
},
["Barnaby"] = {
177242,
},
["Captain Nibs"] = {
177243,
},
["Scuttle"] = {
177244,
209679,
209681,
},
["Path of Flames Flames"] = {
177245,
},
["Overcharged Siege Engine"] = {
177246,
},
["Overcharged Demolisher"] = {
177247,
},
["Gut Punch"] = {
177248,
},
["Abandon Scenario Quest"] = {
177249,
},
["Training Shoes"] = {
177250,
},
["Create Whistle"] = {
177251,
177252,
177253,
177254,
177255,
177256,
},
["Training Wheels"] = {
177257,
},
["Giant Ogre Head"] = {
177258,
},
["Horrible Acid"] = {
177260,
},
["Magical Misdirection"] = {
177261,
},
["Soulsever"] = {
177262,
206232,
206986,
208229,
208830,
211109,
220957,
221064,
221065,
227070,
227293,
227294,
},
["Soulweaving"] = {
177263,
},
["Arakkoa's Agility"] = {
177265,
},
["Improved Backstab"] = {
177266,
319949,
},
["Heroic Proclamation"] = {
177267,
},
["Trueshot"] = {
177269,
211327,
288613,
},
["Everbloom"] = {
177270,
392167,
1244286,
1244315,
1244331,
1244341,
1244470,
},
["Limbcleaver"] = {
177271,
177577,
},
["Titanic Defense"] = {
177272,
},
["Fling Dagger"] = {
177273,
},
["Hydro Smasher 10000"] = {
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
["Void Realm"] = {
177297,
244061,
244620,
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
["Use Effigy"] = {
177301,
},
["Create Effigy"] = {
177302,
},
["Shadowberry Juice"] = {
177304,
},
["Void Lantern"] = {
177305,
},
["Anti-Critter Cannon"] = {
177309,
},
["Ancestral Dialog Aura"] = {
177313,
},
["AoE - Dummy - 60"] = {
177316,
},
["Camera Shake - Large"] = {
177317,
201795,
201797,
209055,
},
["Rock Explosion"] = {
177318,
1303963,
},
["Waterfall Mist"] = {
177321,
},
["TEST - DND"] = {
177322,
177323,
177324,
177325,
177326,
177327,
},
["Quest Complete - Ping Questgiver"] = {
177329,
},
["Eye of Shirrak"] = {
177342,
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
["Summon Wild Mushroom"] = {
177348,
177349,
},
["Remove Illusion"] = {
177355,
},
["True Iron Trigger"] = {
177363,
},
["Blackrock Rifling"] = {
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
["Artifacts Collected"] = {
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
["Freezing Trap Targeting Spell"] = {
177419,
},
["Raven Form"] = {
177425,
187983,
229645,
},
["Garrison - Summon Lightning Strike, MANY"] = {
177426,
},
["Dragon Form"] = {
177428,
306556,
419117,
1240864,
},
["Feather Fall"] = {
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
["Darkscryer's Dome"] = {
177437,
},
["Mount-In-Training Whistle: Talbuk"] = {
177440,
},
["Mount-In-Training Whistle: Clefthoof"] = {
177441,
},
["Mount-In-Training Whistle: Boar"] = {
177442,
},
["Mount-In-Training Whistle: Riverbeast"] = {
177443,
},
["Mount-In-Training Whistle: Elekk"] = {
177444,
},
["Mount-In-Training Whistle: Wolf"] = {
177445,
},
["Summon Sands of Time"] = {
177447,
177448,
177463,
177620,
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
["Final Rite"] = {
177459,
266207,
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
["Healer"] = {
177474,
230325,
},
["Loading End [DNT]"] = {
177482,
},
["Garrison - Attack - Summon Hungry Goren Kill Credit"] = {
177486,
},
["Shattered Floor"] = {
177487,
},
["Gak's Mercury Tincture"] = {
177488,
177821,
},
["Avatar of Terokk Visual"] = {
177490,
},
["Jaluk's Ginger Brew"] = {
177491,
177841,
},
["Tracking Quest - See Qiana Moonshadow - Follower Quest (Complete Quest)"] = {
177492,
},
["Tracking Quest - See Qiana Moonshadow - Follower Quest (Clear Quest)"] = {
177493,
},
["Frisky's Firewater"] = {
177495,
},
["Grom'kar Sipping Cider"] = {
177496,
177836,
},
["Kill Credit: Use Banner"] = {
177498,
},
["Summon Qiana Moonshadow - Garrison Intro - Complete Delegating Draenor"] = {
177499,
},
["Trigger Multispells - Complete quest - 34692 (Delegating on Draenor)"] = {
177500,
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
["Grow Vine Beast"] = {
177541,
177542,
},
["Iyun Pustules"] = {
177543,
177544,
177545,
},
["Healing Salve"] = {
177563,
177564,
342277,
},
["Noxious Sting"] = {
177575,
313744,
},
["Blood Toxin"] = {
177576,
},
["Eat Elekk"] = {
177580,
},
["Capture the Risen Spirits"] = {
177583,
},
["Capture Risen Spirit"] = {
177584,
},
["Captured Risen Spirits"] = {
177585,
},
["Garrison - Attack - Flame Tank Spawn Sound"] = {
177588,
},
["Magma Channeling [INTERNAL ONLY]"] = {
177589,
},
["Sudden Clarity"] = {
177594,
},
["\"Lucky\" Flip"] = {
177597,
},
["Summon Ice Shard"] = {
177598,
177599,
},
["Wind Rush"] = {
177600,
177602,
192082,
260633,
260634,
},
["Summon Pocket Flying Machine"] = {
177610,
177611,
},
["100X Horde 99 Currency Turn-in"] = {
177612,
},
["Lesser Sands of Time"] = {
177619,
},
["Despawn Time Bombs"] = {
177624,
},
["Summon Flamethrower"] = {
177628,
},
["Superheated Flamethrower"] = {
177635,
177636,
},
["Burning Arrow"] = {
177641,
177642,
177644,
},
["Alpha"] = {
177646,
},
["Rejuvenate"] = {
177647,
},
["Spell 8"] = {
177648,
},
["Spell 9"] = {
177649,
},
["Noixous Burst"] = {
177652,
},
["Bubbling Moss"] = {
177653,
},
["Kor'kron Warrior's Guise"] = {
177655,
},
["Kor'kron Foot Soldier Costume"] = {
177656,
177657,
},
["Jump Down [DNT]"] = {
177662,
177663,
1241960,
},
["Gladiator's Might"] = {
177666,
},
["Fumigation"] = {
177669,
},
["Fumigate"] = {
177670,
},
["Rockworm Submerge"] = {
177694,
},
["Ga'nar Holds Skulls [INTERNAL ONLY]"] = {
177697,
},
["Killing Blow"] = {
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
["Heal Tree"] = {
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
["Explosive Slag Mine"] = {
177710,
177711,
177712,
177727,
177729,
177730,
177817,
},
["Memory A"] = {
177715,
},
["Explosive Slag Mine Kill Credit"] = {
177716,
},
["Farondis Channeling"] = {
177720,
},
["No Broken Bones"] = {
177721,
},
["Enchanted Waters"] = {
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
["Agitated Water"] = {
177731,
177732,
177733,
177734,
},
["Flag of Victory"] = {
177739,
177759,
},
["Doug Test - Script"] = {
177747,
},
["Durability Loss Reduction (Road of Glory)"] = {
177748,
},
["Awbee's Player Ping"] = {
177753,
},
["Summon Farondis"] = {
177755,
177816,
178100,
},
["Give Iyu Quest Credit"] = {
177758,
},
["Summon Murloc"] = {
177765,
202718,
296391,
1292066,
1292068,
},
["Ga'nar's Discarded Axe [INTERNAL ONLY]"] = {
177770,
},
["Farondis/Idri Guardian Aura"] = {
177771,
},
["Defense [DNT]"] = {
177773,
177774,
},
["Arena Sweeper"] = {
177776,
},
["Insignia of Vol'jin's Spear"] = {
177780,
},
["Insignia of Wrynn's Vanguard"] = {
177781,
},
["Flame Vent"] = {
177785,
260340,
269847,
269849,
305710,
307115,
307117,
307129,
},
["Cancel Ga'nar Invisibility [INTERNAL ONLY]"] = {
177786,
},
["Open Fur Shipment NPC L1"] = {
177787,
},
["Summon Mandragora Seed"] = {
177788,
},
["Memory C"] = {
177789,
},
["Memory D"] = {
177798,
},
["Warspear Outpost to Stromshield Stronghold"] = {
177801,
},
["Arena Sweeper Impact"] = {
177802,
},
["Furnace Flame"] = {
177806,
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
["Summon Hulk"] = {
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
["Frisky's Firewater Still"] = {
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
["Activate Esence Font (CustomSpell01: Start)"] = {
177834,
},
["Activate Esence Font (CustomSpell01: Stop)"] = {
177835,
},
["Garrison - Attack - Alliance Infiltrator"] = {
177842,
},
["Break Egg"] = {
177853,
227306,
},
["Ember in the Wind"] = {
177854,
177855,
177856,
177858,
177859,
177860,
},
["Eat Thistle Tail Fruit"] = {
177857,
},
["Sulfurous Blood"] = {
177866,
177873,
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
["Lightning Spit"] = {
177885,
},
["Shocking Breath"] = {
177887,
177898,
},
["Facing Control"] = {
177889,
},
["Rising Flame Kick"] = {
177891,
},
["Ritual of Destruction [DNT]"] = {
177893,
177894,
177895,
177899,
},
["Unlock Ogre Cage"] = {
177897,
},
["Belch Lightning"] = {
177901,
177902,
},
["Spawn [DNT]"] = {
177903,
1227896,
1255222,
},
["Shocking Ground"] = {
177904,
178601,
},
["Toxic Coating"] = {
177905,
177906,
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
["Summon Petey"] = {
177914,
},
["Summon Pete Jr."] = {
177915,
},
["Summon Lil' Peter"] = {
177916,
},
["Pillar of Power"] = {
177921,
177923,
177924,
},
["Free Slaves"] = {
177922,
222235,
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
["Shadow Residue"] = {
177929,
181205,
181208,
191453,
},
["By Fire Be Purged"] = {
177930,
177933,
298991,
},
["Missive Transmitter"] = {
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
["Opening Rusty Vault Door"] = {
177956,
},
["Empowered [DNT]"] = {
177957,
},
["Garrison - Attack - Ogron Intro Sound (Ogre Boss)"] = {
177961,
},
["Trippy Trounce"] = {
177962,
177964,
177965,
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
["Primal Mending"] = {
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
["Nagrand 6.0:JP3 - Launch Quest - News for Nixxie (Alliance)"] = {
177981,
},
["Whirlwind Prototype"] = {
177982,
178962,
178979,
178980,
179086,
188933,
},
["Vault Door Knockback E"] = {
177984,
},
["Garrison - Attack - Genesaur Intro Sound (Primals Boss)"] = {
177985,
},
["Vault Door Electricity"] = {
177987,
},
["Garrison - Attack - Wolf Intro Sound (Iron Horde Boss)"] = {
177988,
},
["Kill Credit - Nagrand 6.0:JP3 - Broken Precipice - Brokyo's Prized Possession"] = {
177989,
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
["Lava Burst Prototype"] = {
178009,
},
["Lightning Bolt Prototype"] = {
178010,
},
["Garrison - Attack - Intro Sound - Terrified Townie, Horde Male"] = {
178014,
},
["Forcecast Summon Razorfang"] = {
178016,
},
["Summon Razorfang"] = {
178017,
},
["Event: Collect Empowered Ore"] = {
178019,
},
["Event: Risen Spirits"] = {
178020,
},
["Event: Ogre Fires"] = {
178021,
},
["Event: Stadium Racing"] = {
178022,
},
["Eyesless"] = {
178027,
},
["Memory D: See Azshara"] = {
178029,
},
["Kill Credit [INTERNAL ONLY]"] = {
178041,
},
["Play Conversation"] = {
178049,
332225,
341653,
341654,
341655,
342178,
342450,
342451,
342452,
342515,
343631,
343735,
343736,
343921,
344681,
345166,
345173,
345751,
349551,
352734,
353141,
353285,
353939,
353940,
356905,
356907,
356961,
358851,
},
["Toss Anchor"] = {
178065,
178067,
178068,
271979,
},
["Random Infection [DNT]"] = {
178066,
},
["Teleport to Slave Cave"] = {
178078,
},
["Summon Athissa"] = {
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
["Begin Challenge Mode"] = {
178092,
},
["Chain Pacify"] = {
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
["Kill Naga"] = {
178105,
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
["Accelerated Learning"] = {
178119,
},
["Breakout"] = {
178120,
178124,
178126,
178128,
},
["Accumulated Power"] = {
178122,
},
["Boss Whalebelly's in Charge: Summon Brashtide Pirate"] = {
178127,
},
["Boss Whalebelly's in Charge: Summon Kul Tiras Marine Male"] = {
178133,
},
["Quest Complete - Tracking Quest - See Closed Chest - Horde - Garrison Attack"] = {
178136,
},
["Boss Whalebelly's in Charge: Summon Kul Tiras Marine Female"] = {
178137,
},
["Wolf Aggro"] = {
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
["Trigger Multi Spells - Accept Quest - The Stolen Heart"] = {
178146,
},
["Boss Whalebelly's in Charge: Summon Steamwheedle Rocketeer"] = {
178148,
},
["Abandon Quest Cleanup"] = {
178151,
178483,
178572,
179826,
},
["Enchant Aramament"] = {
178168,
},
["Botani Mutagen Cosmetic Channel"] = {
178171,
178172,
},
["Illusion: Butterflies"] = {
178174,
},
["Eat Crab"] = {
178181,
},
["Burst of Experience"] = {
178188,
223985,
227183,
227184,
227186,
227187,
227188,
227189,
227190,
227191,
227192,
227193,
227194,
227195,
227196,
227197,
227198,
227199,
227200,
233567,
241413,
286218,
287057,
1217705,
1303631,
},
["Hollowed Heart of the Mountain"] = {
178191,
},
["Exploding Bulb"] = {
178192,
},
["Midsize Tectus Damage Reduction"] = {
178193,
},
["Mote of Tectus Damage Reduction"] = {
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
["Drums of Fury"] = {
178207,
178208,
},
["Chest of Iron"] = {
178209,
178217,
178225,
178227,
},
["Legs of Iron"] = {
178210,
178218,
178221,
178228,
},
["Gloves of Iron"] = {
178211,
178219,
178222,
178229,
},
["Helm of Iron"] = {
178212,
178216,
178224,
178226,
},
["Shoulders of Iron"] = {
178213,
178220,
178223,
178230,
},
["Smart Alpha Fade Out (3 sec)"] = {
178233,
},
["Smart Alpha Fade Out"] = {
178234,
178235,
},
["Steelforged Axe"] = {
178243,
},
["Enter the Shadowlands"] = {
178244,
},
["Steelforged Aegis"] = {
178245,
},
["Tectus Mote Death [DO NOT LOCALIZE]"] = {
178246,
},
["Ensorcelled Tarot"] = {
178248,
},
["Greater Ensorcelled Tarot"] = {
178249,
},
["Spirit Shuffle"] = {
178251,
178252,
178253,
178254,
},
["Panicked Rush"] = {
178256,
},
["Ritual Stone Collision"] = {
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
["Bind at High Tinker Mekkatorque"] = {
178270,
},
["Round 1, Fight!: Sternfathom's Exit Seat Spell"] = {
178272,
},
["Mrgrgrgrgrll!"] = {
178273,
},
["Gul'dan SFX"] = {
178274,
},
["Cosmetic - Cloying Incense"] = {
178275,
},
["Summon Parjesh"] = {
178278,
},
["Bind at Vindicator Aldar"] = {
178280,
},
["Save Yourself: Summon Farondis Vehicle"] = {
178283,
},
["Farondis' Account"] = {
178284,
},
["Save Yourself: Teleport In, Start Loc"] = {
178285,
},
["Bind at Shadow Priest Sarvis"] = {
178287,
},
["Save Yourself: Summon Doppelganger"] = {
178288,
},
["Bind at Anvilmar"] = {
178289,
},
["Yrel's Hammer"] = {
178290,
},
["Follower: Greatmother Geyah"] = {
178303,
},
["Follower: Kal'gor the Honorable"] = {
178304,
},
["Warsong Orc Costume"] = {
178305,
178306,
178307,
},
["Illusion: Glorious Tyranny"] = {
178308,
217454,
},
["Illusion: Primal Victory"] = {
178309,
217455,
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
["Escort Complete"] = {
178327,
},
["Cosmetic: Cancel Dummy Aura - See Maraad Static 002"] = {
178328,
},
["Play Cho'Gall Scene"] = {
178333,
},
["Rescuing Sailor"] = {
178335,
},
["Cancel Maraad Escort Phase"] = {
178336,
},
["Boulder Crush"] = {
178337,
222378,
222397,
222417,
1306192,
},
["Summon Taxi"] = {
178339,
265029,
296011,
296024,
349039,
349804,
349884,
349885,
363915,
},
["Despawn Haratha"] = {
178340,
},
["Garrison Combat Throttle"] = {
178343,
},
["Maraad Escort Range Check"] = {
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
["Fangraal"] = {
178358,
},
["Kronus"] = {
178359,
},
["Alliance Captain"] = {
178360,
},
["Horde Captain"] = {
178361,
},
["Warspear Gladiators"] = {
178362,
},
["Stormshield Gladiators"] = {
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
["Kor'lok, the Ogre King"] = {
178380,
303877,
},
["Heartbeat"] = {
178384,
260817,
271708,
},
["Teleport to Khadgar's Tower"] = {
178386,
},
["Eye of the Archmage"] = {
178387,
205305,
},
["Grab Cage [DNT]"] = {
178388,
},
["Put Cage Down [DNT]"] = {
178391,
},
["A Rather Long Walk: Summon Aldryth"] = {
178392,
},
["Agonize"] = {
178393,
328593,
},
["Stoke Fire [DNT]"] = {
178396,
},
["What Must Be Done: Collect Remains Item Pickup Kill Credit"] = {
178397,
},
["Lukewarm Yak Roast Broth"] = {
178398,
},
["Stoke Fire B [DNT]"] = {
178399,
},
["The Avatar of Terokk: Trigger Despawn Phase"] = {
178401,
},
["The Avatar of Terokk: Bonus Objective Blocker Aura"] = {
178403,
},
["Timewalking Feather Fall"] = {
178404,
},
["Invasion Cooldown"] = {
178438,
},
["Goren Hole"] = {
178443,
},
["Create Armor Enhancement"] = {
178444,
212000,
240860,
},
["Create Weapon Boost"] = {
178445,
},
["Collapse Goren Hole"] = {
178446,
},
["Summon Acidback Roller"] = {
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
["Psionic Beam"] = {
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
["Nether Energy"] = {
178468,
224153,
224154,
224155,
344349,
},
["Pale Ritual [DNT]"] = {
178469,
},
["Activate Pale Ritual [DNT]"] = {
178470,
},
["Upgrade Follower"] = {
178473,
},
["Solo Pale Ritual [DNT]"] = {
178474,
},
["Fighter Chow"] = {
178475,
193399,
201514,
201541,
201561,
},
["Iron Star Pack"] = {
178477,
},
["Drinking Keg"] = {
178478,
},
["Close Portal"] = {
178481,
178482,
186272,
233382,
233383,
236505,
240522,
295931,
},
["Decree of Superiority"] = {
178487,
178488,
},
["Bronze Award"] = {
178490,
},
["Silver Award"] = {
178491,
},
["Gold Award"] = {
178492,
182787,
},
["Warbinder's Ink"] = {
178497,
},
["The Future of the Rockpool: Quest Launch Reverse Cast"] = {
178498,
},
["Raise Skeleton"] = {
178499,
288215,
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
["Frightful Presence"] = {
178524,
178525,
},
["Howl of Shadow"] = {
178526,
},
["Void Rune"] = {
178527,
178528,
434640,
},
["Rune of Nullification"] = {
178529,
},
["Rune Teleport"] = {
178530,
},
["Alliance Reward"] = {
178531,
},
["Horde Reward"] = {
178533,
},
["Warlock Gateways"] = {
178534,
178535,
},
["Wolf Riders"] = {
178536,
},
["Knight Riders"] = {
178537,
},
["Mage Portal"] = {
178538,
178539,
356697,
381642,
},
["King Prison"] = {
178540,
178546,
178547,
178548,
},
["Participation Award"] = {
178544,
},
["Guide: Sharpshooting"] = {
178545,
178549,
},
["Borrow Draenic Mortar"] = {
178550,
},
["Live Bomb"] = {
178551,
},
["Long Fuse"] = {
178554,
},
["Volatile Bomb"] = {
178557,
271045,
271047,
271048,
271049,
271050,
},
["Volatile Detonation"] = {
178558,
310288,
351694,
367903,
389627,
1225306,
},
["Rune of Nullification Base Visual"] = {
178559,
},
["Finale"] = {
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
["Eject Passenger 5 & Dispell"] = {
178566,
},
["Breaker of Shackles"] = {
178567,
},
["Force Beam [DNT]"] = {
178570,
},
["Shadows Awaken Music"] = {
178571,
},
["Detect Nearby Player"] = {
178573,
},
["Corpse [DNT]"] = {
178574,
},
["Key to the Hatecoil Offerings"] = {
178575,
},
["Frosty Bombardment"] = {
178579,
178580,
178581,
178585,
},
["Summon Arcane Weaponry"] = {
178582,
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
["Arcane Retreat"] = {
178590,
178591,
},
["Ping Self on Player Damage (Not Periodic Damage)"] = {
178592,
},
["Assassin's Target"] = {
178593,
},
["Debilitating Aura"] = {
178594,
178596,
},
["Downsizing the Darktide - Apply Aura \"Summon Haratha\""] = {
178595,
},
["Thundering  Bombardment"] = {
178597,
178598,
178599,
},
["Thundering Bombardment"] = {
178600,
},
["Grant Achievement"] = {
178605,
},
["Garrison Follower Invis"] = {
178606,
},
["Assassinating Strike"] = {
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
["Wounded 35%"] = {
178638,
},
["Wounded 20%"] = {
178639,
},
["Garrison - Attack - Shadowmoon Spawn in, Pre-"] = {
178645,
},
["Return to Reality"] = {
178648,
296300,
},
["Regrouping"] = {
178649,
},
["Enchanted Crystal of Freezing"] = {
178651,
178652,
},
["Enchanted Crystal of Replenishment"] = {
178653,
},
["Apexis Pylon [DNT]"] = {
178657,
},
["Quest Abandon Cleanup [INTERNAL ONLY]"] = {
178659,
},
["Enduring Vial of Swiftness"] = {
178660,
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
["Carrying Crate (Orc Male)"] = {
178683,
},
["Wounded Follower"] = {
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
["Summon Naga (Cover)"] = {
178714,
},
["Error If Too Many Players"] = {
178715,
},
["Cosmetic - Ball & Chain (Chain Breaking Sound on State Done)"] = {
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
["Sea-Brine Toxin"] = {
178755,
181390,
196059,
303439,
},
["Creature - Suicide (Head Explosion)"] = {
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
["Soul Trapped"] = {
178763,
},
["Cosmetic - Goblin Carrying O_Egg_05"] = {
178767,
},
["Shifting Teleport"] = {
178769,
},
["Queen's Reprisal Sailor: Forsaken Food Rides Mak'rana Elder Vehicle"] = {
178774,
},
["Runes of Power"] = {
178777,
},
["Cancel Spell - Trigger Multi Spell - Garrison Intro (Portal Summons)"] = {
178778,
},
["Death's Veil"] = {
178780,
178781,
},
["Quest Failed - Finding a foothold"] = {
178783,
},
["Queen's Reprisal Sailor: Forsaken Food Meat Chunks"] = {
178785,
},
["Soul Gem"] = {
178787,
},
["Dummy Aura - See Second Velen - backup for quest \"Finding a Foothold\""] = {
178788,
},
["Forcecast - Back up velen - Forces spell 160856 on player"] = {
178790,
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
["Tracking Quest Cleared - See Greblin Fastfizzle (Broken Precipice)"] = {
178846,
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
["Tracking Quest Cleared - See Shelly Hamby (Gloomshade Grove)"] = {
178855,
},
["Tracking Quest Cleared - See Thrall"] = {
178859,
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
["Reignite the Wards: Ward Reignited"] = {
178889,
},
["Cleanse Acog"] = {
178900,
178905,
},
["Jailer's Ward"] = {
178902,
},
["Stylish Bandana"] = {
178906,
},
["Okuna Longtusk: Cosmetic Stealth"] = {
178907,
},
["Morale Booster: Ooka Dooker Throw Bottle"] = {
178908,
},
["Spoiling Spores"] = {
178918,
},
["Amorphic Cognitor Swarm"] = {
178921,
},
["Dark Revelations: Summon Stellagosa Ride"] = {
178923,
188358,
},
["Nowhere to Hide (NYI)"] = {
178927,
},
["Sweeping Rush (NYI)"] = {
178928,
},
["Fel Machinations: Summon Demon Hunter - Blood Elf Female"] = {
178934,
},
["Shrink Vehicle"] = {
178935,
},
["Tunnels"] = {
178936,
},
["Ten Thousand Years Ago: Play Scene - The Council at Val'Sharah"] = {
178938,
},
["The Scythe of Souls: Scythe Beam"] = {
178939,
},
["Shattered Souls"] = {
178940,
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
328950,
328951,
328954,
328956,
1223445,
1223448,
1223450,
1227619,
1238732,
1238733,
1238734,
1270641,
1285387,
},
["Fungal Pull"] = {
178953,
178954,
178955,
178996,
179067,
},
["Has Mushrooms"] = {
178958,
},
["Saving Stellagosa: Summon Stellagosa"] = {
178960,
},
["Summon Idri"] = {
178969,
},
["The Scythe of Souls: Demon Soul 1 Released Dummy"] = {
178973,
},
["Demon Souls: Soul Gem Ping"] = {
178974,
},
["Stylish Bandana Tracker"] = {
178975,
},
["Chatter Heard"] = {
178984,
},
["Ride Vehicle [DNT]"] = {
178987,
334956,
354239,
355216,
1256079,
1281986,
},
["Deluge Strike"] = {
178988,
273394,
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
["Escape Portal"] = {
178997,
406141,
1244962,
},
["Gluttonous Giant"] = {
178998,
},
["Shadow Hulk"] = {
178999,
},
["Summon Barrel of Bandanas"] = {
179001,
},
["Radiant Ward"] = {
179005,
179015,
},
["Tidal Spear"] = {
179016,
179017,
179020,
179042,
},
["The Fate of Nar'thalas: Play Scene - Memory"] = {
179022,
},
["Pufferfish"] = {
179023,
179040,
179041,
218504,
218529,
299329,
299330,
299342,
301809,
},
["Safety Bubble"] = {
179038,
197875,
299344,
},
["Mindmeld"] = {
179052,
231114,
232200,
},
["March of the Murlocs"] = {
179062,
179063,
179064,
179066,
232451,
232453,
232455,
299362,
299363,
299365,
299366,
},
["Hatecoil Gonna Hate: Cosmetic Knockdown"] = {
179070,
},
["Pile of Weapons"] = {
179071,
281937,
},
["Subdued by Oublion"] = {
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
["Serpent Charge"] = {
179089,
},
["Call the Storms"] = {
179090,
},
["Rune of Alacrity"] = {
179092,
179093,
388334,
388335,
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
["Wave of Light"] = {
179112,
179113,
283587,
283590,
283598,
283617,
283619,
284530,
},
["Item - LFR T17 Leather Melee DPS 2P Bonus"] = {
179114,
},
["Item - LFR T17 Leather Melee DPS 4P Bonus"] = {
179115,
},
["Surge of Energy"] = {
179116,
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
["Adept Reflexes"] = {
179129,
},
["Item - LFR T17 Mail Agility 2P Bonus"] = {
179130,
},
["Item - LFR T17 Mail Agility 4P Bonus"] = {
179131,
},
["Converging Spikes"] = {
179132,
},
["Item - LFR T17 Mail Caster 2P Bonus"] = {
179133,
},
["Item - LFR T17 Mail Caster 4P Bonus"] = {
179134,
},
["Electric Orb"] = {
179135,
179136,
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
["Brute Strength"] = {
179141,
},
["Item - LFR T17 Plate Tank 2P Bonus"] = {
179142,
},
["Item - LFR T17 Plate Tank 4P Bonus"] = {
179143,
},
["Wall of Steel"] = {
179144,
203261,
},
["Item - LFR T17 Plate Healer 2P Bonus"] = {
179145,
},
["Item - LFR T17 Plate Healer 4P Bonus"] = {
179146,
},
["Ray of Light"] = {
179147,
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
["Fire Eruption"] = {
179154,
413060,
},
["Frost Eruption"] = {
179156,
377608,
},
["Presentation is Everything: Quest Complete - Summon Magister Garuhod"] = {
179162,
},
["Orb of Condensed Flame"] = {
179168,
179175,
},
["Jump-Capable: Quest Complete"] = {
179173,
},
["Wand Shot"] = {
179174,
179178,
},
["Award Honor - PvP - Battleground - Winner"] = {
179176,
},
["Award Honor - PvP - Battleground - Loser"] = {
179177,
},
["Lose Hat"] = {
179179,
},
["No Hat"] = {
179180,
},
["The Scythe of Souls: Cancel \"In the Soul Gem\" Aura"] = {
179182,
},
["In the Soul Gem"] = {
179183,
},
["The Scythe of Souls: Demon Soul 2 Released Dummy"] = {
179184,
},
["Nar'thalas Academy Robes"] = {
179186,
},
["Nar'thalas Academy Hat"] = {
179187,
},
["Nar'thalas Academy Wand"] = {
179188,
},
["Nar'thalas Academy Book"] = {
179189,
},
["Nar'thalas Academy Disguise"] = {
179190,
},
["Farondis Seat Switch"] = {
179195,
},
["Pinchwhistle \"Nitro Fuel\""] = {
179198,
179201,
},
["Dressing With Class: Quest Complete"] = {
179203,
},
["Pilot 1 Detected"] = {
179208,
},
["Pilot 2 Detected"] = {
179209,
},
["Left Propeller"] = {
179210,
},
["Right Propeller"] = {
179211,
},
["Boss Emote 1"] = {
179212,
},
["Chauffeured Mechano-Hog"] = {
179214,
},
["Boss Emote 2"] = {
179216,
},
["Phantasmal Obliteration"] = {
179218,
},
["Phantasmal Fel Bomb"] = {
179219,
181822,
},
["Ominous Portents: All-Seeing Eye's Moonbeam"] = {
179221,
},
["Efflovenn"] = {
179222,
},
["Glaive Spin"] = {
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
["Aquatic Diving Helm"] = {
179241,
},
["Spellbar - Rocketeer, Pedestrian, Basic"] = {
179242,
},
["Spellbar - Wanderluster, Pedestrian, Basic"] = {
179243,
},
["Summon Chauffeur"] = {
179244,
179245,
179247,
},
["Spellbar - Powermonger, Tallstrider, Basic"] = {
179246,
},
["Spellbar - Rocketeer, Mount, Basic"] = {
179248,
},
["Fire Walker"] = {
179249,
179261,
},
["Spellbar - Wanderluster, Tallstrider, Basic"] = {
179250,
},
["Powermonger"] = {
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
["Wanderluster"] = {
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
["State"] = {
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
["On a Trial - Timer Running (i.e. mobs and powerups enabled)"] = {
179308,
},
["Draenic Field Holographic Emitter"] = {
179311,
},
["Reroute Auxiliary Power"] = {
179325,
},
["Activate Repair Subsystem"] = {
179326,
},
["Emergency Auto-Repair"] = {
179327,
},
["Aim Laser"] = {
179328,
},
["Charge Laser"] = {
179329,
},
["Fire Laser"] = {
179330,
473957,
473958,
473979,
},
["Emergency Auto-Repair Ping"] = {
179332,
},
["Trident Equipped"] = {
179336,
202204,
267797,
},
["Credit"] = {
179340,
179708,
179722,
179723,
179726,
179728,
179729,
179730,
179736,
179754,
179757,
179759,
179789,
179931,
179932,
179933,
179940,
180027,
180095,
180096,
180097,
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
1214066,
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
["Summon Crystal Stalkers"] = {
179351,
179352,
179353,
},
["Form Crystals"] = {
179355,
},
["Spirit Flames"] = {
179356,
251131,
},
["Spirit Smoke"] = {
179357,
},
["Spirit Steam"] = {
179358,
},
["Crystal Stalker Aura"] = {
179360,
},
["Forge Effect"] = {
179361,
},
["_JKL Test Mount Suppress Transform"] = {
179363,
},
["Heating"] = {
179365,
179366,
183103,
1234200,
},
["Hammering"] = {
179367,
179368,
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
["Crystalline Cage"] = {
179369,
179372,
179373,
},
["Quenching"] = {
179370,
179371,
183104,
453118,
},
["Eat Clefthoof"] = {
179374,
},
["Interaction Update"] = {
179376,
},
["Undertow"] = {
179381,
179476,
179480,
179481,
182667,
195284,
195288,
195396,
264144,
264166,
265366,
268689,
289487,
289490,
299777,
299805,
299900,
355451,
388529,
389872,
389875,
389876,
396869,
427727,
427728,
1298212,
},
["Feeding Time Summon"] = {
179383,
},
["The Ashbringer"] = {
179397,
181511,
181513,
},
["Hailstorm"] = {
179400,
179411,
179447,
180046,
334195,
334196,
358895,
358896,
384547,
384548,
384550,
386757,
436565,
436566,
436567,
436568,
436569,
436571,
440862,
454670,
1249385,
1316440,
1316441,
1316444,
},
["Summon Frostburst Egg"] = {
179404,
},
["Spectral Saberon"] = {
179405,
},
["Disembodied"] = {
179407,
189163,
},
["Fresh Meat"] = {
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
1307703,
1307921,
1307924,
},
["Draenic Field Holographic Emitter - Ground Effect"] = {
179414,
},
["Crashing Tide"] = {
179415,
179416,
257861,
257862,
257866,
257868,
261563,
261564,
261565,
},
["See Post Arrows"] = {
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
["Rumbling Fissure"] = {
179428,
179582,
179648,
181937,
},
["_JKL Test Visual"] = {
179430,
},
["Launch The Legend of the Ashbringer Scenario"] = {
179431,
},
["Fel Geysers"] = {
179443,
},
["Completion Cleanup"] = {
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
["Solar Portal"] = {
179471,
179486,
},
["Turtle Rope"] = {
179472,
},
["Portal Summon"] = {
179475,
},
["Voidtalon of the Dark Star"] = {
179478,
},
["Portal Summon Impact"] = {
179479,
},
["Finger of Pain"] = {
179488,
192497,
192521,
194552,
194554,
},
["Frostburst Egg Area Trigger Setup"] = {
179489,
},
["Mana Rift"] = {
179500,
235903,
235904,
235905,
},
["Sealing the Rift"] = {
179501,
179502,
},
["Copy Damage from Yaeger 357 to 368"] = {
179506,
180566,
},
["Frost Ichor"] = {
179507,
},
["Power Beam"] = {
179508,
1213871,
1259985,
1259986,
1259987,
},
["Omega Relay"] = {
179509,
},
["Energize Servos"] = {
179510,
},
["Omega Slam"] = {
179511,
},
["Summon Iron Docks Worker"] = {
179513,
179781,
},
["Spirit Fire"] = {
179515,
197928,
251129,
},
["Rift Port: Floating Rock"] = {
179516,
},
["Rift Port: Ley-Ruins"] = {
179517,
},
["Throw Ashbringer"] = {
179518,
179519,
179521,
179522,
},
["Siegeyard"] = {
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
["Summon Icespine Drone"] = {
179528,
},
["Giant Leap"] = {
179533,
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
["Journal Reward"] = {
179541,
179543,
},
["PRINT ALL OUTGOING SPELLS"] = {
179542,
},
["Seal of the Ashbringer"] = {
179545,
179564,
},
["Ashes to Ashes"] = {
179546,
363677,
364370,
364371,
383276,
},
["onDash - Surface Me"] = {
179548,
},
["Wrath of the Ashbringer"] = {
179560,
180765,
183649,
183862,
184323,
186945,
},
["True Iron Bomb"] = {
179561,
179562,
},
["ResueMe 179563"] = {
179563,
},
["Sand Skirt"] = {
179565,
},
["Tangled!"] = {
179569,
179578,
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
["Sandswept Net"] = {
179576,
},
["Hatecoil Spitespeaker Ritual"] = {
179580,
},
["Rumbling Fissures"] = {
179583,
179741,
},
["Templar's Infusion"] = {
179584,
179586,
179588,
179589,
},
["Start Trial, Marker 1 (purple), Long"] = {
179585,
},
["Summon Murlocs"] = {
179587,
235774,
278462,
428088,
},
["Dust Breath"] = {
179590,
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
["Fel Crystals"] = {
179619,
181653,
188900,
},
["Fel Crystal"] = {
179620,
180619,
180621,
180622,
180623,
184036,
186467,
186537,
229165,
229166,
229171,
229428,
230194,
234853,
},
["Heirloom Upgrade Stone"] = {
179621,
},
["Fel Explosions"] = {
179622,
179664,
179743,
},
["Empowered Fel Explosion"] = {
179627,
179663,
},
["Battleship Health"] = {
179628,
},
["Captain Health"] = {
179647,
},
["Beam Trap"] = {
179650,
},
["Blind Charge"] = {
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
["Fel Swing"] = {
179652,
},
["Seek Magic"] = {
179654,
179751,
},
["Inferno Shot"] = {
179656,
179657,
180041,
},
["Disable ALL Mounts"] = {
179665,
407635,
421175,
421177,
1214501,
},
["Control Harbor Cannon"] = {
179666,
},
["Fel Axe"] = {
179669,
184929,
196894,
196984,
204723,
223538,
223557,
223575,
223613,
223618,
223619,
},
["Heavily Armed"] = {
179671,
179672,
259188,
},
["Recall Axe"] = {
179673,
179674,
179675,
184970,
},
["Barrier Effect"] = {
179676,
},
["Ley Line Energy"] = {
179677,
231950,
},
["Arcane Influx"] = {
179678,
179680,
179685,
},
["Tracking Quest - Ironhold Harbor"] = {
179679,
179904,
},
["Egg Hatch Targeting Cover"] = {
179682,
},
["Bomb Effect"] = {
179683,
},
["6.2 Tanaan - Launch Daily Max-Level Choice"] = {
179687,
179903,
},
["Event - AO - Test Explode"] = {
179689,
},
["Replace Unarmed Attack"] = {
179690,
189023,
},
["Begin Tanaan Invasion"] = {
179693,
},
["Eye of Darkoor"] = {
179694,
},
["Foul"] = {
179709,
},
["Foul Pyroclasm"] = {
179714,
179715,
179718,
179719,
},
["Carrying Bombs"] = {
179724,
179727,
},
["Drop Bombs"] = {
179725,
179732,
},
["Enveloping Flames"] = {
179737,
},
["Sneaking with Garona"] = {
179738,
},
["Conversation - Council Start"] = {
179739,
179784,
},
["Cancel Glider"] = {
179740,
399677,
399679,
},
["True Iron Plating"] = {
179742,
},
["Maximum Force"] = {
179747,
},
["Jump To Banner"] = {
179748,
},
["Powerup Visual - Pitstop - Tallstrider Advanced"] = {
179749,
},
["Fel Immunity: Magic"] = {
179752,
},
["Iron Chains"] = {
179753,
312080,
},
["Like the Wind"] = {
179768,
355119,
},
["Invasion Prototype Visual"] = {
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
["Receive Blessing"] = {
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
["Bloodying"] = {
179778,
179779,
179780,
},
["Bomb Sled"] = {
179786,
},
["Miall Transfer"] = {
179791,
},
["Morketh Bladehowl Transfer"] = {
179797,
},
["Burn the Body"] = {
179801,
},
["Jump To Racer"] = {
179804,
},
["Electrified Tripwire"] = {
179807,
},
["Tirion Initial Greeting"] = {
179808,
},
["Arcanic Prison"] = {
179809,
},
["Summon Whelpling"] = {
179810,
179816,
180722,
180728,
},
["Grotesque"] = {
179811,
179812,
},
["Reverse Cast Dest"] = {
179814,
},
["Follower: Zeros"] = {
179815,
},
["Zeros Transform"] = {
179817,
},
["Focused Mana Ray"] = {
179818,
},
["Portal to Light's Hope Sanctum"] = {
179819,
},
["Mana Flare Aura"] = {
179820,
},
["Look for Murder"] = {
179821,
},
["Blink Chargeup"] = {
179823,
},
["Statue Check"] = {
179824,
180517,
},
["Release Whelplings"] = {
179825,
},
["Draka's Assistance"] = {
179828,
179829,
179855,
},
["Abyssius"] = {
179831,
180549,
},
["Fragment of Anger"] = {
179832,
180639,
},
["Fragment of Suffering"] = {
179833,
180640,
},
["Fragment of Desire"] = {
179834,
180641,
},
["Sister of Temptation"] = {
179835,
180552,
},
["Stinkrot"] = {
179836,
180554,
},
["Hyjal Wisp"] = {
179837,
180556,
},
["Sunblade Micro-Defender"] = {
179838,
180559,
},
["Chaos Pup"] = {
179839,
180624,
},
["Wretched Servant"] = {
179840,
180519,
},
["K'ute"] = {
179841,
180666,
180667,
180668,
},
["Summon Normantis Corpse"] = {
179842,
},
["Summon Normantis Survivor"] = {
179843,
},
["Summon Guard"] = {
179845,
212830,
230903,
},
["Sacrificial Stone"] = {
179849,
},
["Khadgar's Got You"] = {
179851,
182266,
182694,
},
["Unlock Chain"] = {
179852,
},
["Launch Wander Cloud Variable Dest (Water Surface)"] = {
179854,
},
["Cancel Backup Aura"] = {
179856,
},
["Skull Visual"] = {
179857,
},
["Gather Lady Liadrin"] = {
179859,
},
["Erratic Visions"] = {
179860,
},
["Rusted Construct"] = {
179861,
},
["Summon Whelplings"] = {
179862,
},
["Sparkle Trail"] = {
179863,
179912,
},
["Gorefiend's Corruption"] = {
179867,
},
["Khadgar's Got Garona"] = {
179868,
},
["Gaze of the Darkmoon"] = {
179869,
},
["Gorefiend Death Mechanic"] = {
179871,
},
["Twice-Cursed Arakkoa Feather"] = {
179872,
},
["Darkmoon Gazer"] = {
179873,
},
["Darkmoon Gazer Passive"] = {
179874,
},
["Drop Crystal"] = {
179876,
},
["Ride Ravager"] = {
179877,
},
["Event - AO - Error Message - No tokens"] = {
179878,
},
["Powerup - Area Trigger - Start Arch, No Game Tokens"] = {
179879,
},
["Fling Rings"] = {
179880,
179884,
},
["Disrupting"] = {
179882,
189435,
291253,
305219,
305220,
305221,
305222,
344424,
374424,
421241,
},
["Whelpling De-Transform"] = {
179887,
},
["Crashin' Thrashin' Tonk Controller"] = {
179892,
},
["Event - AO - Spectators - Cheer"] = {
179893,
},
["Shadow Base"] = {
179906,
262863,
},
["Explosive Detonator"] = {
179911,
179921,
182629,
},
["Toss Crystal"] = {
179913,
},
["Toss Crystals"] = {
179915,
179916,
},
["Cosmetic - 2H Melee Attack - With Impact"] = {
179918,
},
["Solar Barrage"] = {
179919,
179920,
179926,
},
["Greatmother Geyah"] = {
179922,
},
["Kal'gor the Honorable"] = {
179923,
},
["Bruma Swiftstone"] = {
179925,
},
["Cosmetic - 1H Melee Attack Unarmed (With Blocked Impact)"] = {
179927,
},
["Mana Collector Explosion"] = {
179935,
180254,
},
["Delirious Strikes"] = {
179937,
179939,
},
["Delirious Charge"] = {
179938,
},
["Attraction Sign"] = {
179942,
179944,
},
["Injured Soldier - Credit Aura"] = {
179943,
},
["Treating Wounds"] = {
179945,
189084,
230266,
326969,
330012,
},
["Injured Soldier - Kill Credit"] = {
179946,
},
["Aura of Oppression"] = {
179947,
179949,
179951,
181683,
181718,
184990,
},
["Fire-Eater's Vial"] = {
179950,
},
["Race MiniZep"] = {
179954,
},
["_JKL Area Trigger Charge Test <Effect>"] = {
179955,
},
["_JKL Area Trigger Charge Test"] = {
179956,
},
["Felfire Brazier"] = {
179957,
180848,
180851,
181860,
181869,
181876,
},
["Drawn Power"] = {
179960,
},
["Cannon Exit Jump"] = {
179965,
},
["Gather Gryan Stoutmantle"] = {
179966,
},
["Well Greased Armor"] = {
179967,
},
["Grab Bottle"] = {
179968,
},
["Checkered Flag"] = {
179969,
},
["Blacksmith Hammer Visual"] = {
179970,
},
["Darkmoon Cannon"] = {
179971,
},
["Darkmoon Cannon Fire Cosmetic"] = {
179972,
},
["Igniting Banner"] = {
179974,
378156,
},
["Touch of Doom"] = {
179977,
179978,
182170,
185062,
186872,
189434,
},
["Aura of Contempt"] = {
179986,
179987,
180789,
180790,
180798,
180946,
180952,
355826,
355827,
1276929,
1276934,
},
["Gluttonous Shadows"] = {
179990,
206922,
222326,
},
["Aura of Malice"] = {
179991,
179993,
180804,
180806,
180810,
},
["Doom Well"] = {
179992,
179995,
},
["Markers"] = {
179994,
180103,
},
["Mana Syphon"] = {
179996,
},
["Conversation - Draka Near Bleeding Hollow"] = {
179998,
},
["Seal of Decay"] = {
179999,
180000,
184985,
184986,
},
["Meet Liadrin for Fly Out"] = {
180001,
},
["Garona is Sad"] = {
180002,
},
["Embellish"] = {
180003,
294459,
294467,
},
["Enforcer's Onslaught"] = {
180004,
},
["Conversation - Draka Near Cultists"] = {
180005,
},
["Cosmetic Add Death"] = {
180006,
},
["Reverberating Blow"] = {
180008,
182635,
},
["Garona Speaks"] = {
180009,
},
["Conversation - Tharguk Shouts Near Cannon"] = {
180010,
},
["Khadgar Brings You Home"] = {
180011,
},
["Shadow Rings"] = {
180012,
},
["Summon Victory Movie"] = {
180013,
},
["Crushing Darkness"] = {
180016,
180017,
181534,
182788,
182797,
185513,
185520,
185522,
185523,
186358,
222043,
229162,
229163,
229164,
250821,
254008,
277548,
430282,
430288,
432633,
1233074,
1247719,
1247720,
1247721,
},
["Summon Runas"] = {
180019,
180081,
},
["Runas Guardian Aura"] = {
180020,
},
["Harbinger's Mending"] = {
180025,
180826,
181989,
181990,
183523,
},
["Launch Broken Shore Scenario"] = {
180028,
},
["Teleport Vault"] = {
180029,
191484,
},
["Cluster Bombs Satchel"] = {
180030,
},
["Destroying Banner"] = {
180031,
},
["Cinder Breath"] = {
180033,
228785,
236561,
1283598,
1283600,
},
["Carrying Inferno Shot"] = {
180036,
},
["Sovereign's Ward"] = {
180040,
187355,
},
["Ghastly Guise"] = {
180042,
182533,
189608,
},
["Meet Archmage Khadgar at Dalaran"] = {
180043,
},
["Conversation - Mutumba Attracts Player"] = {
180044,
},
["Load Harbor Cannon"] = {
180045,
},
["Conversation - Mutumba At Hub"] = {
180049,
},
["Summon Mutumba To Run To Hub"] = {
180051,
},
["Dalaran Cinematic"] = {
180053,
},
["Bonus Objective Unlocked"] = {
180056,
},
["Follower: Garona Halforcen"] = {
180057,
},
["Fuse Crystal"] = {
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
188002,
188003,
190195,
190196,
190704,
190705,
199393,
199396,
219418,
219419,
219443,
219452,
239528,
239530,
239538,
},
["Summon Runas Guardian"] = {
180066,
},
["Runas the Shamed: Senegos Conversation"] = {
180074,
},
["Corruption Siphon"] = {
180076,
187448,
187655,
190735,
},
["Tracking Quest - Temple of Sha'naar"] = {
180078,
182393,
},
["Felfire Munitions"] = {
180079,
180145,
180147,
180226,
180230,
180236,
180264,
181431,
186016,
},
["Carrying Cannon Shot"] = {
180084,
},
["Drop Shot"] = {
180085,
},
["Mechagnome"] = {
180091,
},
["Drake Ride Conversation"] = {
180101,
},
["Absorb Mana"] = {
180104,
230218,
},
["Error Message Test"] = {
180105,
},
["Summon Mogor's Cache"] = {
180107,
180108,
},
["Summon Tune-o-tron Micro"] = {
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
["Destroy Pylon"] = {
180113,
},
["Summon Fel Pylon"] = {
180114,
},
["Explosive Energy"] = {
180116,
186880,
189198,
},
["Foul Energy"] = {
180117,
186881,
189199,
},
["Conversation - Draka at the Gates"] = {
180118,
},
["Explosive Shock"] = {
180119,
},
["Globule Trigger"] = {
180121,
},
["Blood Surge"] = {
180127,
438620,
438658,
438824,
443275,
443641,
461510,
461512,
461519,
461596,
461880,
461881,
461920,
},
["Edict of Condemnation"] = {
180128,
180156,
180160,
180161,
180167,
180686,
182425,
182429,
182459,
185241,
188670,
},
["Hunger for Life"] = {
180133,
180146,
180148,
185034,
185038,
},
["Imp Spawn"] = {
180134,
212787,
296558,
},
["Empower Spirits"] = {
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
},
["Fel Blood Surge"] = {
180143,
},
["Launch Kill Quest"] = {
180144,
},
["Questlog Cleanup"] = {
180151,
180152,
180196,
},
["Distributed Justice"] = {
180157,
},
["Bouncy Hammer of Justice Target Spell"] = {
180158,
},
["Tune-o-tron Micro Stinger 1"] = {
180162,
},
["Touch of Harm"] = {
180164,
180166,
180168,
180684,
185237,
185238,
188176,
},
["Tune-o-tron Micro Stinger 2"] = {
180165,
},
["Tune-o-tron Micro Stinger 3"] = {
180169,
},
["Swolen"] = {
180171,
},
["Runed"] = {
180172,
},
["Undulation"] = {
180173,
200071,
216251,
463865,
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
["Deplete"] = {
180177,
383412,
},
["Blood Pact"] = {
180178,
180180,
182230,
182231,
182232,
182233,
182237,
183861,
262213,
445257,
445272,
1288480,
},
["Legion Invasion"] = {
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
384666,
1240253,
},
["Heart of Flame"] = {
180182,
},
["Draw Power Trigger"] = {
180186,
},
["Haunted Effects"] = {
180188,
},
["Submerge when dying"] = {
180193,
},
["Taxi: H - From Vol'mar to Iron Front - JMC"] = {
180195,
},
["Bomb Cargo"] = {
180197,
},
["Shredded Armor"] = {
180200,
410167,
},
["Summon Senegos A"] = {
180208,
},
["Summon Senegos B"] = {
180209,
},
["Dreadfiend Bindings"] = {
180214,
},
["Volatile Fel Orb"] = {
180221,
182992,
189627,
},
["Mounted Gronn Cannons"] = {
180222,
184171,
},
["Volatile Felblast"] = {
180223,
},
["Fel Attunement"] = {
180227,
},
["Play Tinkertown"] = {
180228,
},
["Play Lament of the Highborne"] = {
180229,
},
["Play Night Song"] = {
180233,
},
["Play Gnomeregan"] = {
180235,
},
["Play Exodar"] = {
180237,
},
["Play Curse of the Worgen"] = {
180239,
},
["Play Way of the Monk"] = {
180240,
},
["Play Song of Liu Lang"] = {
180241,
},
["Play Angelic"] = {
180242,
1296122,
1296123,
},
["Fel Rupture"] = {
180243,
184556,
184560,
184564,
186382,
190694,
217459,
217463,
217464,
217466,
217494,
217497,
217499,
241664,
241665,
241666,
241667,
241668,
241669,
241676,
243382,
},
["Play Ghost"] = {
180245,
1296125,
1296126,
},
["Gather Felfire Munitions"] = {
180247,
},
["Fel Blood"] = {
180248,
215284,
},
["Play Jungle"] = {
180249,
},
["Play Magic"] = {
180250,
},
["Roaring Flames"] = {
180252,
345457,
358749,
393781,
393782,
},
["Play The Black Temple"] = {
180253,
},
["Play Invincible"] = {
180255,
},
["Annihilating Strike"] = {
180256,
180260,
183502,
187170,
},
["Construct is Evil"] = {
180257,
},
["Construct is Good"] = {
180258,
},
["Play Bronze Jam"] = {
180259,
},
["Grimoire of Haste"] = {
180265,
},
["Shadow Globule"] = {
180270,
},
["Purple Wave"] = {
180271,
180273,
180274,
180275,
180648,
180649,
180650,
180651,
},
["Empowered Healthstone"] = {
180272,
262031,
262080,
1271699,
},
["Fuse Crystal Impact"] = {
180276,
},
["Collect Crystal"] = {
180277,
},
["Summon Felwolf"] = {
180279,
},
["Maintain Summon: Felguard"] = {
180286,
},
["Maintain Summon: Imp"] = {
180287,
},
["Maintain Summon: Succubus"] = {
180288,
},
["Maintain Summon: Wolf"] = {
180289,
},
["Ashen Strike"] = {
180290,
193984,
193985,
193986,
193987,
},
["Saving Stellagosa: Fel Chain"] = {
180291,
},
["Agapanthus: Conversation"] = {
180292,
},
["Rip You To Pieces"] = {
180293,
180294,
},
["Tanaan Camu Seed"] = {
180297,
},
["Summon Gaiju Pearl"] = {
180299,
},
["Infernal Tempest"] = {
180300,
180309,
180312,
187592,
187593,
187594,
187595,
249854,
249855,
249856,
249857,
},
["Orange Wave"] = {
180301,
180302,
180303,
180304,
180652,
180653,
180654,
180655,
},
["Green Wave"] = {
180305,
180306,
180307,
180308,
180656,
180657,
180658,
180659,
},
["Throw Eye of Anzu"] = {
180310,
},
["Demonic Possession"] = {
180313,
180314,
190687,
190688,
},
["Teleport to Stomach"] = {
180315,
},
["Teleport to Stomach Exit"] = {
180318,
},
["Rallying Roar"] = {
180319,
189535,
},
["Hyldsmeet Proto-Drake No Rider Peridoic"] = {
180320,
},
["Tractor Beam"] = {
180326,
},
["Fel Fireburst"] = {
180328,
180329,
},
["Follower Contract: Harrison Jones"] = {
180332,
},
["Summon Felfire Imp"] = {
180333,
180334,
180339,
183286,
183287,
184292,
184294,
},
["Summon Khadgar - Free Garona Scene"] = {
180335,
},
["Summon Viscous Beast"] = {
180337,
180338,
180341,
},
["Summon Fel Trickster"] = {
180340,
},
["Giant Pearl"] = {
180342,
},
["Hold the Orb"] = {
180344,
},
["Fighting Shadow Garona [INTERNAL ONLY]"] = {
180346,
},
["Summon Shadow Garona"] = {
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
274651,
330005,
335911,
458456,
1216816,
1306371,
1322282,
},
["Summon Beholder"] = {
180352,
},
["Play Ironforge"] = {
180357,
},
["Play Default Garrison Music"] = {
180360,
180694,
},
["Heart Seeker"] = {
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
["Play Mountains"] = {
180363,
},
["Fel Scorch"] = {
180367,
252457,
},
["Flowing Strike"] = {
180368,
180369,
180371,
201024,
204573,
},
["Create Theramore Tabard"] = {
180373,
},
["Dread Blades"] = {
180374,
180376,
201027,
204086,
204087,
219653,
219654,
233404,
},
["Razor Net!"] = {
180380,
},
["Heavy Throw"] = {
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
["Felflame Orb"] = {
180391,
},
["Play Karazhan Opera House"] = {
180393,
},
["Curse of Torment"] = {
180395,
1258434,
1287484,
},
["Play The Argent Tournament"] = {
180397,
},
["Play Faerie Dragon"] = {
180398,
},
["Play Totems of the Grizzlemaw"] = {
180400,
},
["Play Mountains of Thunder"] = {
180401,
},
["Summon Dreadguard"] = {
180402,
},
["Play Darkmoon Carousel"] = {
180403,
},
["Summon Wrathbringer"] = {
180404,
},
["Play Shalandis Isle"] = {
180405,
},
["Felfire Volley"] = {
180417,
183449,
183452,
340793,
342532,
},
["Sun-Touched Feather of Rukhmar"] = {
180420,
},
["Larry Test Polymorph Dreadlord"] = {
180427,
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
["Legion Invasion Spawn"] = {
180433,
216240,
216241,
220433,
231533,
1241366,
},
["Dispel Rune"] = {
180434,
},
["Soul Shear"] = {
180435,
},
["Empowered Soulwell"] = {
180438,
},
["Rukhmar's Sacred Memory"] = {
180441,
},
["Unused Razor Net Trap"] = {
180454,
},
["Razor Net Trap"] = {
180455,
180485,
182875,
},
["Unholy Resurrection"] = {
180457,
226096,
},
["Champion of the Alliance"] = {
180458,
},
["Blood Globule Spawn"] = {
180459,
},
["Burn Scroll"] = {
180462,
},
["Resuscitating"] = {
180463,
180709,
180713,
210602,
420661,
420678,
424968,
426874,
},
["Dimensional Anchor Cosmetic"] = {
180465,
},
["Release the Whelplings"] = {
180466,
},
["Dancing Flames HD"] = {
180468,
},
["Summon Representative"] = {
180471,
180475,
180476,
181560,
181561,
181562,
181613,
},
["Rolling Boulder"] = {
180472,
180474,
},
["live update test"] = {
180479,
},
["Nexus of Souls"] = {
180491,
},
["Hexagon"] = {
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
["Legion Inferno"] = {
180493,
},
["Summon BH Channeler"] = {
180494,
180495,
},
["Summon Kirin Tor Mage"] = {
180496,
},
["Tracking Quest - Zeth'Gol"] = {
180499,
180501,
},
["Summon Stellagosa"] = {
180503,
180542,
180770,
},
["Gently Lifting"] = {
180515,
},
["Summon Hawk (Holder of Giant Eyes)"] = {
180518,
},
["Cosmetic - Emote Eat Crystal - Pet"] = {
180520,
},
["Font of Corruption"] = {
180526,
299463,
},
["Create Whelpling"] = {
180527,
},
["Toss Whelplings"] = {
180529,
180530,
},
["Toss Whelpling"] = {
180531,
},
["Tainted Shadows"] = {
180533,
180568,
180569,
189748,
},
["Corrupted Blast"] = {
180534,
},
["Summon Agapanthus"] = {
180535,
},
["Summon Agapanthus Follower A"] = {
180536,
},
["Summon Agapanthus Follower B"] = {
180537,
},
["Seeker's Sleep"] = {
180538,
},
["Transform to Dragon"] = {
180541,
},
["Hide n' Seek!"] = {
180543,
180544,
},
["Mystic Runesaber"] = {
180545,
},
["Fel Missile"] = {
180546,
194541,
194557,
},
["Fel Force"] = {
180547,
},
["Leviathan Hatchling"] = {
180548,
},
["Combat Stim"] = {
180550,
},
["Cosmetic - Infernal - Fall apart/Rebuild - Pet"] = {
180551,
},
["Cosmetic - Entice & Force Love Reaction - Pet"] = {
180553,
},
["Stinkbomb"] = {
180555,
},
["Cosmetic - Grow a Tiny Tree - Pet"] = {
180557,
},
["Aggramar's Blessing"] = {
180558,
197102,
197103,
},
["Sunblade Micro-Defender Fel Lightning"] = {
180560,
},
["Copy Damage from Yaeger 357 to 369"] = {
180562,
180567,
},
["Terrie's Awesome Bloodlust Test Spell"] = {
180574,
},
["Cosmetic - Bloody Ghost Aura"] = {
180576,
},
["Weather"] = {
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
["Bodyguard Miniaturization Device"] = {
180580,
181639,
181640,
181641,
181642,
181644,
181645,
181646,
},
["Play Cold Mountain"] = {
180581,
},
["Drop Book"] = {
180582,
180583,
180584,
180585,
180586,
180587,
180588,
},
["Carrying Instructional Book"] = {
180589,
},
["Sleeping Sleep - Battle Pet"] = {
180590,
},
["Freeze (no visual) - AWK"] = {
180591,
},
["Adored - Pet"] = {
180594,
279683,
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
["Bulwark of the Tyrant"] = {
180600,
180602,
181692,
},
["Spirit Count <NNF>"] = {
180601,
},
["Despoiled Ground"] = {
180604,
},
["Gavel of the Tyrant"] = {
180608,
189489,
189493,
229037,
229038,
229039,
},
["Recently Used Death Strike"] = {
180612,
},
["_JKL Hat on a cat test"] = {
180615,
},
["Play Orgrimmar"] = {
180616,
},
["Fel Crystal Inactive"] = {
180625,
180626,
180627,
},
["Fel Crystal Hide"] = {
180630,
180631,
180632,
},
["Enemy Line Broken"] = {
180634,
},
["Explosive Runes"] = {
180638,
180642,
181296,
187660,
},
["Enrage - Battle Pet"] = {
180643,
},
["Cleanched Fist"] = {
180644,
},
["Transponder Pack"] = {
180645,
224454,
},
["Whispers of Suffering"] = {
180646,
},
["Gathering Darkness"] = {
180660,
180661,
180678,
182273,
1255749,
1255750,
1261253,
},
["Summon Spirit of Renault"] = {
180673,
},
["Guardian Gaze"] = {
180675,
183198,
294537,
},
["Push Week 3 Quests"] = {
180679,
232604,
},
["Charged Scales"] = {
180681,
},
["Play War March"] = {
180682,
},
["Play Thunder Bluff"] = {
180683,
},
["Play Mulgore Plains"] = {
180685,
},
["Play Undercity"] = {
180687,
},
["Play Zul'Gurub Voodoo"] = {
180689,
},
["Play The Zandalari"] = {
180691,
},
["Play Silvermoon"] = {
180692,
},
["Play Rescue the Warchief"] = {
180693,
},
["Tormenting Haunt"] = {
180695,
},
["Boss Health"] = {
180696,
},
["Jeremy's Nova"] = {
180697,
},
["Unlock \"Legends of Azeroth\""] = {
180698,
},
["Whelpling Interact"] = {
180700,
},
["Broken Shore Screen Effects"] = {
180701,
},
["Retrain Follower Ability"] = {
180702,
},
["Retrain Follower Trait"] = {
180703,
},
["Rush Order Visual"] = {
180704,
},
["Legion Portal Destroyed"] = {
180705,
},
["Unlock \"The Burning Legion\""] = {
180706,
},
["Legion Bane"] = {
180707,
180782,
},
["Intro Conversation 1"] = {
180708,
225430,
},
["Invisible Dalaran"] = {
180710,
},
["Jukebox Visual"] = {
180711,
},
["Final Breath"] = {
180712,
183991,
183993,
1266500,
},
["Jukebox Player Visual"] = {
180714,
},
["Fel Corruption"] = {
180715,
180771,
182042,
182159,
184383,
184396,
184398,
184430,
184817,
184820,
184821,
184823,
184826,
184827,
185856,
188796,
189508,
193979,
227287,
227318,
228658,
230142,
232068,
232872,
236436,
237175,
237176,
237187,
237393,
237846,
237847,
239026,
239461,
240087,
241424,
241429,
416206,
422562,
1214370,
1272258,
},
["Entangled Starsurge"] = {
180716,
},
["Item - Druid WoD PvP Balance 4P Bonus"] = {
180717,
},
["Celestial Fury"] = {
180719,
},
["Popping Cork"] = {
180720,
},
["Item - Mage WoD PvP Frost 2P Bonus"] = {
180721,
180723,
},
["Slick Ice"] = {
180724,
180740,
327508,
327509,
327511,
382144,
382148,
382151,
},
["Progress Bar Check"] = {
180730,
},
["Energize Progress Bar"] = {
180732,
181044,
181050,
},
["Upgrade"] = {
180733,
180734,
180735,
180736,
246711,
247249,
247251,
293779,
293780,
296653,
345966,
345970,
345971,
356612,
361234,
361235,
370354,
385392,
385394,
385395,
385396,
387544,
397769,
397770,
397771,
404501,
404504,
411637,
411641,
411642,
412988,
413396,
413397,
425694,
425695,
425715,
425749,
425752,
441874,
441875,
441876,
441878,
441880,
459244,
459245,
459255,
459272,
459278,
470063,
470065,
470066,
470067,
470107,
1221089,
1221090,
1221094,
1221104,
1247097,
1247104,
1247116,
1247132,
1247133,
1257670,
1257671,
1257678,
1257679,
1271356,
1271360,
1271365,
1271368,
1271370,
1280766,
1280767,
1280768,
1280770,
1282785,
1282786,
1297712,
1297713,
1297714,
1297715,
1297716,
1309287,
1309289,
1309819,
1309821,
1309822,
1310580,
1310581,
1310585,
1310586,
},
["Releasing Static Field"] = {
180737,
},
["Item - Mage WoD PvP Frost 4P Bonus"] = {
180741,
},
["Item - Monk WoD PvP Windwalker 2P Bonus"] = {
180743,
},
["Lost Mission Orders"] = {
180744,
},
["Salty Squid Roll"] = {
180757,
},
["Pickled Eel"] = {
180758,
},
["Jumbo Sea Dog"] = {
180759,
},
["Whiptail Fillet"] = {
180760,
},
["Buttered Sturgeon"] = {
180761,
},
["Sleeper Sushi"] = {
180762,
},
["Betrayal"] = {
180763,
457030,
},
["Item - Paladin WoD PvP Holy 4P Bonus"] = {
180766,
},
["Faith Bunker"] = {
180767,
},
["Stellagosa"] = {
180768,
},
["Larry Test Polymorph High Arakkoa Warrior"] = {
180772,
},
["Summon Cellarman Voodani"] = {
180773,
},
["Overwhelming Flames"] = {
180776,
},
["Explosive Flames"] = {
180777,
},
["Call of Flame"] = {
180779,
180793,
180794,
180799,
338303,
1259712,
},
["Garden of Elune"] = {
180786,
},
["Teleport to Garrison"] = {
180791,
188792,
},
["Moonlight Channel"] = {
180792,
},
["Dark Bond"] = {
180796,
246943,
246944,
246945,
},
["Call Forsaken Dreadwing"] = {
180797,
185582,
},
["The Oracle Channel"] = {
180800,
},
["Destroy Sentry"] = {
180801,
},
["Fireworks Barrel"] = {
180802,
},
["Light of Salvation"] = {
180803,
180807,
180811,
},
["Summon Alexandros Mograine"] = {
180812,
337245,
},
["Push Week 1 Quests"] = {
180823,
},
["Sleepy Spore"] = {
180824,
180825,
},
["Runic Spike"] = {
180830,
180831,
180832,
},
["Garrison Scout Report"] = {
180833,
},
["You Scratch My Back: Conversation"] = {
180835,
},
["Fire Ascendance"] = {
180841,
},
["Air Ascendance"] = {
180842,
},
["Water Ascendance"] = {
180843,
},
["Summon Acidburst Goren"] = {
180845,
180879,
},
["Death of the Eldest: Accept Conversation"] = {
180847,
},
["Podling Swarm"] = {
180849,
180856,
180858,
180902,
},
["Retrieving the Ashbringer"] = {
180850,
182354,
199827,
225110,
},
["Scouting Missive: Magnarok"] = {
180852,
},
["Hellfire Assault"] = {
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
["Charged Transponder Pack"] = {
180860,
},
["Vision of Death"] = {
180861,
180866,
181488,
181517,
182030,
182428,
182433,
184320,
184329,
185458,
189242,
},
["Fel Puddle"] = {
180863,
184067,
184991,
185011,
189106,
244415,
},
["Hungering"] = {
180864,
1301385,
1301386,
1301387,
1301388,
1330111,
},
["See Runas on Mana"] = {
180865,
},
["Earthen Slam"] = {
180868,
223963,
394765,
394770,
},
["Enhanced Summoning Ritual"] = {
180873,
},
["Front Line Transport"] = {
180874,
},
["Chain Grasp"] = {
180880,
},
["Iron Leap"] = {
180885,
180888,
180889,
},
["Fel Taint"] = {
180893,
},
["Fel Barrage"] = {
180894,
182705,
192991,
199833,
200728,
200740,
200742,
200744,
200746,
211052,
211053,
222703,
222707,
235458,
241981,
241982,
242747,
258925,
258926,
388070,
400185,
},
["Tide Pool Splash State"] = {
180895,
},
["Tracking Quest Complete- Aggramar's Vault"] = {
180896,
},
["Hydra Head Spawn"] = {
180897,
180898,
},
["Tracking Quest Cleared- Aggramar's Vault"] = {
180900,
},
["Remove Shadow of Death Aura"] = {
180901,
},
["Retrieving The Ashbringer"] = {
180903,
181257,
},
["Rush Order: Barn"] = {
180905,
},
["Rush Order: Lumber Mill"] = {
180906,
},
["Summon Demon - Quest Razing Your Rivals"] = {
180907,
},
["Unleashed Energy"] = {
180908,
180909,
181825,
189276,
307818,
},
["Revive Wisp"] = {
180910,
},
["Summon Demon - Quest Captured Imp"] = {
180911,
},
["Tanaan Wave Event: Summon Reshad"] = {
180912,
},
["Burning Sky"] = {
180914,
189062,
193243,
},
["Will of the Nathrezim"] = {
180915,
},
["Fly to the Broken Shore"] = {
180919,
197545,
197552,
197878,
197881,
},
["Alexandros Mograine Avenged"] = {
180920,
},
["Four Horsemen Defeated"] = {
180921,
},
["Alexandros Mograine Defeated"] = {
180922,
180978,
},
["Summon Paladin"] = {
180925,
181905,
181908,
},
["Corrosive Burst"] = {
180926,
420791,
420795,
420796,
421014,
},
["Blackrock Boosters"] = {
180927,
},
["Force Item: Iskar's Tome of Shadows"] = {
180929,
},
["Whirling Void"] = {
180932,
180937,
},
["Awaken Druid"] = {
180935,
},
["Libram of Fel Knowledge"] = {
180938,
180941,
241545,
},
["Void Bomb"] = {
180939,
180940,
245903,
246026,
247175,
247176,
247180,
247197,
404027,
404033,
404035,
404040,
404042,
404046,
404048,
404059,
404060,
404062,
404167,
1220962,
1248138,
1248219,
},
["Dark Ascension - Abandon Cleanup"] = {
180942,
},
["Dark Ascension: Abandon Cleanup 1"] = {
180943,
},
["Siege Nova"] = {
180944,
180945,
180955,
181094,
187760,
188575,
188576,
188577,
188579,
188580,
189563,
189600,
},
["Fel Meteor (Large)"] = {
180947,
},
["Twist Mind"] = {
180950,
},
["Malinoth's Blood"] = {
180953,
},
["Tanaan Wave Event: Summon Scene 2"] = {
180957,
},
["Tanaan Wave Event: Scene"] = {
180958,
},
["Increased Healing Received"] = {
180959,
},
["Increased Health"] = {
180960,
223762,
},
["Increased Healing Regeneration"] = {
180961,
},
["Increased Critical Strike Chance"] = {
180962,
},
["Increased Haste"] = {
180963,
},
["Increased Critical Strike Damage"] = {
180964,
},
["Increased Run Speed"] = {
180965,
},
["Reduced Physical Damage Taken"] = {
180966,
},
["Reduced CC"] = {
180967,
},
["Increased Periodic Damage"] = {
180968,
},
["Increased Pet Damage"] = {
180969,
},
["Increased Power"] = {
180970,
},
["Shoulder Demon"] = {
180975,
180985,
181013,
239343,
239353,
},
["Fly to Light's Hope Sanctum"] = {
180977,
},
["Recognition"] = {
180982,
},
["Command Table"] = {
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
["Blessed by the Light"] = {
180984,
245272,
},
["Summon Blood Knights"] = {
181006,
185876,
186057,
186080,
186252,
},
["Dispel Petrification"] = {
181007,
},
["Follower: Maxwell Tyrosus"] = {
181009,
},
["Summon Eslasea"] = {
181010,
},
["Pillars of Creation Introduction"] = {
181011,
},
["Shoulder Demon - Clean-Up"] = {
181015,
239354,
},
["Summon Stones of Creation"] = {
181019,
181021,
181022,
181023,
181024,
181025,
181026,
181027,
},
["Summon Sharazaan"] = {
181029,
},
["Summon Tirion Fordring"] = {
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
["Rift Tether"] = {
181054,
},
["Ley Line Transfer"] = {
181055,
},
["Ley Line Magic"] = {
181056,
},
["Ley Line Rift"] = {
181057,
},
["Ultimate Battle-Training"] = {
181062,
},
["Call Minions"] = {
181063,
199817,
},
["Cloaked Shadowraider Visual"] = {
181064,
},
["See Shadowraiders"] = {
181065,
181066,
},
["Draining"] = {
181068,
314021,
325737,
326971,
326975,
332253,
333584,
336180,
336181,
336192,
336193,
337276,
337371,
352909,
360930,
365614,
469376,
},
["Den of the Sleepers"] = {
181069,
},
["Reshad's Volatile Concoction"] = {
181070,
181071,
},
["Heart of Oak"] = {
181072,
},
["Defense of Ancient Kings"] = {
181074,
},
["Summon Koda"] = {
181076,
},
["Drain Blood Moon"] = {
181077,
},
["Shadowy Pool"] = {
181079,
181082,
},
["Fiery Pool"] = {
181080,
186559,
},
["Foul Pool"] = {
181081,
186560,
},
["Runed Greatstone"] = {
181083,
},
["Bloodied Iron Horde Banner"] = {
181084,
},
["Graves"] = {
181086,
},
["Blood Moon Health"] = {
181087,
},
["Legion Beacon"] = {
181088,
254757,
},
["Encounter Event"] = {
181089,
},
["Arcane Highmaul Relic"] = {
181095,
},
["Blood Moon Boss Health"] = {
181097,
},
["Mark of Doom"] = {
181099,
184073,
},
["Tracking Quest - Ruins of Kra'nak"] = {
181101,
181117,
},
["Mark Eruption"] = {
181102,
190477,
},
["Encounter Spawn"] = {
181113,
},
["Conducted Shock Pulse"] = {
181114,
185806,
186762,
187052,
},
["Doom Spike"] = {
181116,
181119,
181122,
189717,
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
["Phase Blink"] = {
181138,
1218142,
1218148,
1220674,
1220679,
1228169,
1235054,
1235101,
1235102,
},
["Gaur Spawn In Visual"] = {
181139,
},
["Rainbow Power"] = {
181140,
},
["Summon Fairbanks"] = {
181142,
},
["Foul Trap"] = {
181152,
181153,
239663,
239665,
},
["Sand Eruption"] = {
181157,
},
["Trailing the Tidestone: Citizen A Conversation"] = {
181164,
},
["Rumbling Sands"] = {
181167,
},
["Gogg'nathog Spawn In Visual"] = {
181169,
},
["Unstable Sands"] = {
181177,
393043,
},
["Fleshsear Spawn In Visual"] = {
181181,
},
["Fleshsear Spawn in Finished"] = {
181182,
},
["Sand Splash"] = {
181183,
},
["Fel Streak Targeting Periodic Trigger"] = {
181184,
},
["Fel Streak Targeting"] = {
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
["Fel Hellfire"] = {
181191,
181192,
},
["Retake Faronaar: Legion Portal Explosion"] = {
181199,
},
["Dark Scryer"] = {
181207,
},
["Clear of Residue"] = {
181209,
},
["Grappling Hook Line"] = {
181211,
},
["Rush Order: Dwarven Bunker"] = {
181215,
},
["Taxi: Lion's Watch to Aktar's Post"] = {
181216,
},
["Rush Order: War Mill"] = {
181217,
},
["Portal to Azsuna"] = {
181218,
241132,
296901,
},
["Rush Order: Garden Shipment"] = {
181219,
181220,
},
["Rush Order: Mine Shipment"] = {
181221,
181222,
},
["Legion Gateway"] = {
181223,
},
["Taxi: Vol'mar to Aktar's Post"] = {
181225,
},
["Thunderous Crash"] = {
181227,
187030,
211083,
},
["Rush Order: Alchemy Lab"] = {
181228,
181229,
181507,
},
["Rush Order: The Forge"] = {
181230,
181231,
181520,
},
["Rush Order: Enchanter's Study"] = {
181232,
181233,
181524,
},
["Rush Order: Engineering Works"] = {
181234,
181235,
181525,
},
["Rush Order: Scribe's Quarters"] = {
181236,
181237,
181519,
},
["Rush Order: Gem Boutique"] = {
181238,
181239,
181522,
},
["Rush Order: The Tannery"] = {
181240,
181241,
181518,
},
["Rush Order: Tailoring Emporium"] = {
181242,
181243,
181521,
},
["Rush Order: Gladiator's Sanctum"] = {
181244,
},
["Rush Order: Trading Post"] = {
181245,
181246,
},
["Trailing the Tidestone: Farondis Arrives Conversation"] = {
181247,
},
["Nar'thalas Has Fallen: Farondis' Torment Conversation"] = {
181248,
},
["Rush Order: Gnomish Gearworks"] = {
181249,
},
["Rush Order: Goblin Workshop"] = {
181250,
},
["Mission Completion Orders"] = {
181253,
},
["Fel Imp-losion"] = {
181255,
229051,
229054,
237716,
},
["Barrow Wisp"] = {
181258,
181259,
},
["Spirit Aura"] = {
181260,
203950,
267881,
},
["TARGETING - Has Soul Link Aura"] = {
181262,
},
["Tidal Splash"] = {
181265,
181267,
181450,
181452,
},
["Create Lorestone"] = {
181271,
},
["Reshad Spawn"] = {
181272,
181279,
},
["Percy Spawn"] = {
181273,
181278,
},
["Unlock \"Wrath of the Lich King\""] = {
181277,
},
["Unlock \"The Shattering\""] = {
181280,
},
["Fel Fury"] = {
181282,
182601,
1235034,
1235048,
1235049,
},
["Blow Open the Train"] = {
181287,
183148,
},
["Summon Ariok 1"] = {
181289,
},
["Nether Crucible"] = {
181290,
},
["The Master's Promontory: Falling Catcher Area Trigger"] = {
181291,
},
["Fel Outpouring"] = {
181292,
},
["Empowered Fel Outpouring"] = {
181293,
},
["Digest"] = {
181295,
189862,
},
["Empowered Explosive Runes"] = {
181297,
},
["Grasping Hands"] = {
181299,
319558,
319567,
319585,
319589,
319639,
333710,
333712,
333713,
333714,
342691,
},
["Dragging Hands"] = {
181300,
},
["Hearthstone Flavor"] = {
181304,
},
["Explosive Burst"] = {
181306,
181324,
256101,
256105,
256128,
},
["Foul Crush"] = {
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
["Righteous Strength"] = {
181328,
181337,
181352,
181911,
},
["Yesterday's Worlds: Illidan Stormrage's Guardian Aura"] = {
181329,
},
["Yesterday's Worlds: Summon Illidan Stormrage"] = {
181330,
},
["Summon Old 'n' Oil"] = {
181332,
181333,
181334,
},
["Summon Ariok 2"] = {
181336,
},
["Summon Oozing Corruption"] = {
181342,
},
["Astrally Projected"] = {
181343,
},
["Test - Clear Spirit Targeting Aura"] = {
181344,
},
["Lacerating Swipe"] = {
181346,
288516,
308938,
311748,
},
["Grapple Gun"] = {
181347,
},
["Hungering Bite"] = {
181348,
},
["BH Ambush!"] = {
181350,
},
["Glaive Combo"] = {
181354,
},
["Energized Fist"] = {
181355,
},
["Glaive Thrust"] = {
181358,
183377,
},
["Massive Blast"] = {
181359,
183376,
263345,
365680,
365681,
365682,
369184,
369268,
},
["Summon Ambusher"] = {
181360,
291396,
},
["Volatile Reaction"] = {
181365,
181370,
181371,
240884,
252172,
252174,
252185,
},
["Note Found"] = {
181373,
},
["Ruin Found"] = {
181376,
},
["Shrine Found"] = {
181377,
},
["Unstable Pounce"] = {
181378,
181379,
181380,
},
["Shroud of Kil'Jaeden"] = {
181381,
181754,
},
["The Light Reveals"] = {
181382,
181387,
181707,
},
["Mana Fang"] = {
181383,
209515,
209516,
},
["Tome Found"] = {
181384,
},
["Leg Pinch"] = {
181386,
},
["Revealing Light"] = {
181388,
181389,
181764,
181766,
182506,
182508,
215385,
215386,
433919,
},
["Ley Line Infusion"] = {
181392,
},
["Salt Spray"] = {
181393,
228890,
},
["Call of the Highlord"] = {
181395,
},
["Tidestone's Fury"] = {
181402,
197936,
},
["Head of the Snake: Farondis Finale Conversation"] = {
181404,
},
["6.1 Pet Battles - Pet Supplies (Traveler's)"] = {
181405,
},
["Powerful Burnished Essence"] = {
181415,
},
["Powerful Steelforged Essence"] = {
181416,
},
["Powerful Truesteel Essence"] = {
181417,
},
["Powerful Hexweave Essence"] = {
181418,
},
["Powerful Taladite Amplifier"] = {
181419,
},
["Powerful Weapon Crystal"] = {
181420,
},
["Powerful Ensorcelled Tarot"] = {
181421,
},
["Precision Scope Tuning Kit"] = {
181422,
},
["Oglethorpe's Octagonal Lenses"] = {
181423,
},
["Banshee's Curse"] = {
181424,
},
["Unnerving Wail"] = {
181426,
},
["Has Taken Damage"] = {
181432,
},
["Expel Soul"] = {
181433,
213625,
213638,
213648,
272233,
272234,
272238,
288857,
288858,
288859,
290085,
319390,
319414,
319420,
319633,
},
["Fel Hellstorm"] = {
181434,
181557,
181563,
181566,
181567,
181571,
181572,
181961,
},
["Jump to Ground"] = {
181436,
},
["Sweeping Slash"] = {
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
["Excess Mana"] = {
181438,
181439,
},
["Ariok is here!"] = {
181440,
181441,
},
["Resonating Touch"] = {
181442,
},
["Lunar Tempest"] = {
181445,
181446,
181448,
181449,
298992,
298993,
},
["Darkmoon Tonk Achievement Spell"] = {
181451,
},
["Trident of Souls"] = {
181454,
},
["Remove Trident"] = {
181456,
210231,
},
["Vision of Azshara Despawn"] = {
181460,
},
["Cavitation"] = {
181461,
189009,
189964,
247415,
247416,
247417,
292079,
292083,
292084,
416154,
416157,
},
["Fel Swipe"] = {
181462,
181463,
238618,
250701,
250703,
},
["Ghastly Wail"] = {
181466,
215693,
221117,
221120,
329430,
329862,
455012,
},
["Frozen Tears"] = {
181468,
181469,
},
["Confound"] = {
181470,
},
["Kill Credit: Spoke with BH Ghost Chief"] = {
181472,
},
["Curse Soul"] = {
181473,
},
["Exposed Core"] = {
181477,
181479,
219102,
219104,
269898,
269899,
360409,
360412,
366514,
366556,
366608,
366609,
367224,
369931,
1224760,
1246761,
},
["Summon Malfurion"] = {
181481,
181853,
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
["Cursed Affliction"] = {
181486,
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
["Eye Spawn Spell"] = {
181493,
},
["Grappling Gun Button"] = {
181497,
},
["Wake of Destruction"] = {
181498,
181499,
183876,
184578,
184617,
184687,
210913,
210916,
234807,
234808,
247419,
247432,
247440,
254201,
},
["Seed of Destruction"] = {
181501,
181508,
181515,
210879,
210896,
247437,
247438,
},
["Growing Darkness"] = {
181504,
181509,
231817,
247915,
},
["Test - Inflict Shadow Damage"] = {
181514,
},
["Furious Assault"] = {
181516,
},
["Learn Ogre Buddy"] = {
181523,
},
["Follower: Fen Tao"] = {
181526,
},
["Defying Death"] = {
181528,
187034,
},
["Learn Bird Watcher"] = {
181529,
},
["Learn Wildling"] = {
181530,
},
["Learn Bird Mechano Afficionado"] = {
181531,
},
["Jagged Blade"] = {
181533,
277073,
365877,
},
["Tide Crush"] = {
181535,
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
["Khadgar Intro Convo"] = {
181544,
187989,
},
["Chaos Shield"] = {
181545,
},
["Stage 3 Port"] = {
181546,
224997,
},
["Let Loose"] = {
181547,
254972,
},
["Glorious Enchantment!"] = {
181551,
},
["Sha-Touched"] = {
181552,
},
["Summon Empress"] = {
181556,
},
["Summon Spore-addled Goblin"] = {
181558,
},
["Gaze of Sargeras"] = {
181559,
233457,
},
["Create Shipment - Mage Tower"] = {
181564,
181565,
181677,
},
["Unlock \"Heart of Pandaria\""] = {
181570,
},
["Anchor Drag"] = {
181573,
},
["Unlock \"A Siege of Worlds\""] = {
181575,
},
["Unlock \"Stormwind\""] = {
181576,
},
["Unlock \"High Seas\""] = {
181577,
},
["Unlock \"Ironforge\""] = {
181578,
},
["Unlock \"Cold Mountain\""] = {
181579,
},
["Unlock \"Night Song\""] = {
181580,
},
["Unlock \"Gnomeregan\""] = {
181581,
},
["Bellowing Shout"] = {
181582,
},
["Unlock \"Tinkertown\""] = {
181583,
},
["Unlock \"Exodar\""] = {
181584,
},
["Unlock \"Curse of the Worgen\""] = {
181585,
},
["Unlock \"Orgrimmar\""] = {
181586,
},
["Unlock \"War March\""] = {
181587,
},
["Unlock \"Undercity\""] = {
181588,
},
["Unlock \"Thunder Bluff\""] = {
181589,
},
["Unlock \"Mulgore Plains\""] = {
181590,
},
["Unlock \"Zul'Gurub Voodoo\""] = {
181591,
},
["Unlock \"The Zandalari\""] = {
181592,
},
["Remove Players from Death Phase"] = {
181595,
},
["Unlock \"Silvermoon\""] = {
181596,
},
["Mannoroth's Gaze"] = {
181597,
181617,
},
["Unlock \"Rescue the Warchief\""] = {
181598,
},
["Unlock \"Way of the Monk\""] = {
181599,
},
["Unlock \"Song of Liu Lang\""] = {
181600,
},
["Unlock \"Angelic\""] = {
181601,
},
["Unlock \"Ghost\""] = {
181602,
},
["Unlock \"Mountains\""] = {
181603,
},
["Unlock \"Magic\""] = {
181604,
},
["Unlock \"The Black Temple\""] = {
181605,
},
["Unlock \"Invincible\""] = {
181607,
},
["Unlock \"Karazhan Opera House\""] = {
181609,
},
["Unlock \"The Argent Tournament\""] = {
181611,
},
["Light's Vigor"] = {
181618,
181619,
181620,
},
["Lawful Healer"] = {
181621,
181622,
181623,
},
["Transmute: Sorcerous Fire to Earth"] = {
181625,
},
["Summon Blood Spirit"] = {
181626,
},
["Transmute: Sorcerous Fire to Air"] = {
181627,
},
["Transmute: Sorcerous Fire to Water"] = {
181628,
},
["Transmute: Sorcerous Water to Earth"] = {
181629,
},
["Transmute: Sorcerous Water to Air"] = {
181630,
},
["Transmute: Sorcerous Earth to Air"] = {
181631,
},
["Transmute: Sorcerous Earth to Fire"] = {
181632,
},
["Transmute: Sorcerous Air to Fire"] = {
181633,
},
["Transmute: Sorcerous Water to Fire"] = {
181634,
},
["Transmute: Sorcerous Earth to Water"] = {
181635,
},
["Transmute: Sorcerous Air to Water"] = {
181636,
},
["Transmute: Sorcerous Air to Earth"] = {
181637,
},
["Tome of Sorcerous Elements"] = {
181638,
},
["Transmute: Savage Blood"] = {
181643,
},
["Stone of Wind"] = {
181647,
},
["Stone of the Earth"] = {
181648,
},
["Stone of the Waters"] = {
181649,
},
["Stone of Fire"] = {
181650,
},
["Tome of the Elemental Stones"] = {
181651,
},
["Exploration Mission"] = {
181652,
},
["Unlock \"Lament of the Highborne\""] = {
181654,
},
["Unlock \"Faerie Dragon\""] = {
181655,
},
["Unlock \"Totems of the Grizzlemaw\""] = {
181656,
},
["Unlock \"Mountains of Thunder\""] = {
181657,
},
["Unlock \"Darkmoon Carousel\""] = {
181658,
},
["Unlock \"Shalandis Isle\""] = {
181659,
},
["Illusionary Outcast Spawn"] = {
181660,
},
["Pydarter - Costume Scale"] = {
181661,
},
["Conversation - BH Chief Ghost On Enter"] = {
181664,
},
["Felpounce"] = {
181670,
181674,
181675,
},
["Visions of Kilrogg"] = {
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
["Summon Scout"] = {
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
["Fiery Residue"] = {
181694,
185686,
191452,
419342,
},
["Foul Residue"] = {
181695,
185687,
191451,
},
["Ritual of Awakening"] = {
181703,
181850,
1289683,
1289734,
1295124,
},
["Free Whelp"] = {
181704,
},
["Kvaldir Disguise"] = {
181705,
193226,
},
["Savage Fortitude"] = {
181706,
},
["Helira's Gaze"] = {
181709,
},
["Event - Ariok To Guard Eye Cave"] = {
181713,
},
["Unlock Garrison Jukebox"] = {
181715,
},
["Cancel Ariok Bodyguard"] = {
181716,
},
["Summon Ariok 4"] = {
181727,
},
["Felseeker"] = {
181735,
181736,
181738,
181792,
181793,
427688,
434404,
438973,
},
["Item - Monk WoD PvP Windwalker 4P Bonus"] = {
181742,
},
["Fortitude of Xuen"] = {
181744,
},
["Gul'dan's Cup"] = {
181745,
181761,
181763,
},
["Fel Detonation"] = {
181748,
183353,
184537,
193610,
200619,
202473,
211464,
212551,
250169,
1216538,
1290812,
},
["Event - Ariok Sees Ritual Site"] = {
181755,
},
["Rescue Nightsaber Cub"] = {
181756,
},
["Fel Blood Globule Spawn"] = {
181757,
},
["Demonic Footprint"] = {
181760,
},
["Larry Test Polymorph - Iskar - Outcast"] = {
181762,
},
["S.E.L.F.I.E. Camera"] = {
181765,
286166,
},
["Sketch Filter"] = {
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
["Black and White Filter"] = {
181773,
},
["\"Ghost\" Track Loot"] = {
181774,
},
["Cancel S.E.L.F.I.E. Camera."] = {
181775,
257752,
262340,
385092,
1226562,
1231661,
},
["Angry Spirit Visual"] = {
181776,
},
["Fury of the Ashbringer2"] = {
181777,
},
["Death Filter"] = {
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
["Helira's Lantern"] = {
181790,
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
["Shadowforce"] = {
181799,
181838,
181839,
181841,
181847,
181849,
182112,
213503,
213506,
261659,
},
["Respond"] = {
181800,
},
["Phantasmal Radiance"] = {
181823,
},
["Phantasmal Corruption"] = {
181824,
187990,
},
["Fel Conduit"] = {
181827,
181864,
184452,
185297,
185298,
187998,
188438,
190426,
190429,
190430,
},
["Adam's Hunter's Mark Aura - Double Debug"] = {
181830,
},
["Fel Chain Lightning"] = {
181832,
241198,
},
["Take Selfie"] = {
181842,
257754,
262332,
385090,
1226560,
1231358,
},
["Summon Azurewing Drake"] = {
181843,
},
["Generic - Aura Blue Tall  (Large)"] = {
181846,
},
["Summon E'lothir"] = {
181855,
},
["Summon Koda Steelclaw"] = {
181856,
},
["Summon Ysera Event Bunny"] = {
181857,
},
["Destroying Armament"] = {
181858,
181859,
},
["\"Totems of the Grizzlemaw\" Track Loot"] = {
181866,
},
["Devour Energy"] = {
181868,
186575,
186577,
},
["Illusion: Holy Infusion"] = {
181870,
},
["_JKL Transform Suppression Test"] = {
181872,
},
["Shadow Escape"] = {
181873,
},
["Speak With Elalrea"] = {
181877,
},
["Summon Nyandra"] = {
181879,
},
["Reshad Leaves"] = {
181882,
},
["S.E.L.F.I.E. Lens Upgrade Kit"] = {
181883,
},
["S.E.L.F.I.E. Camera MkII"] = {
181884,
},
["Mounted Gronn Cannons - Disabled"] = {
181891,
},
["Fel Bomb Barrage"] = {
181892,
181893,
181894,
},
["Never Use This Aura"] = {
181895,
},
["Dark Inquisition"] = {
181899,
181900,
181901,
181902,
181903,
181904,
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
["Foul Explosion"] = {
181921,
},
["Ground Phase"] = {
181923,
},
["Stage 3 Scene"] = {
181926,
224998,
},
["Fuel Streak"] = {
181931,
181932,
182003,
182668,
185283,
},
["Hallowed Sanctum"] = {
181933,
181944,
},
["Fel Slagblast"] = {
181945,
181947,
202590,
},
["Soul Drain Channel"] = {
181946,
},
["Empowered Fel Hellstorm"] = {
181948,
181951,
181954,
189279,
189280,
189281,
},
["Guardian's Watch"] = {
181949,
181950,
},
["Phantasmal Winds"] = {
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
["Sargeras' Embrace"] = {
181958,
181960,
},
["Corrupting Slash"] = {
181962,
},
["Soul Beam Target"] = {
181967,
},
["Dark Revival"] = {
181969,
331605,
331607,
},
["Containment Unit"] = {
181970,
182151,
},
["Destroy Ichor"] = {
181971,
181972,
},
["Feast of Souls"] = {
181973,
182189,
185274,
188663,
188920,
207693,
207697,
218280,
449706,
450752,
1232310,
1237270,
},
["Remove Soul Energy"] = {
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
["Pump"] = {
181981,
182144,
287800,
310110,
},
["Dark Remains"] = {
181982,
},
["In Arena"] = {
181983,
340413,
},
["Lasting Retribution"] = {
181984,
182034,
182035,
},
["Lasting Guardian"] = {
181986,
},
["GJC"] = {
181995,
},
["Start Quest: New Goods"] = {
181996,
182175,
},
["Unstable Orb"] = {
182001,
185248,
185250,
187172,
303118,
303132,
},
["Empowered Mannoroth's Gaze"] = {
182006,
182011,
},
["Volatile Firebomb"] = {
182010,
182523,
182534,
},
["Max Health Increase"] = {
182012,
},
["Jump to Pool"] = {
182013,
},
["Dummy Interact (Kick)"] = {
182014,
},
["Spawn Portable Audiophone"] = {
182015,
},
["Felblaze"] = {
182365,
183737,
215311,
},
["Eye of Anzu Hidden Movement force canceling aura"] = {
182016,
},
["Phantasmal Winds cleanup"] = {
182019,
},
["Pumping"] = {
182021,
182139,
287799,
287860,
310107,
},
["Summon Drifting Jarl"] = {
182023,
},
["Despawn Scout"] = {
182029,
},
["Gazing Shadows"] = {
182031,
185072,
185092,
189425,
},
["Force Clear Advert"] = {
182036,
},
["Summon Senegos"] = {
182037,
},
["Shattered Defenses"] = {
182038,
209574,
209706,
248580,
248625,
266238,
321312,
427360,
},
["Shell Shocked"] = {
182039,
350454,
},
["Empowered Felseeker"] = {
182040,
182076,
182077,
182336,
},
["Destroy Bindings"] = {
182046,
193480,
193637,
},
["Surging Shadows"] = {
182049,
182052,
299471,
299485,
},
["Felfire Storm"] = {
182050,
182053,
},
["Felblaze Charge"] = {
182051,
182997,
184247,
190161,
},
["Full Charge"] = {
182055,
},
["Felfire Slagball"] = {
182056,
},
["Ashbringer - Jailer - Floating Flavor Scene"] = {
182061,
},
["Warm Up Azsuna Finale"] = {
182064,
},
["Falling Slam"] = {
182066,
182348,
182362,
182370,
186445,
186449,
187377,
},
["Swapblaster Explosion"] = {
182081,
},
["Empowered Shadowforce"] = {
182084,
182085,
182086,
182088,
185080,
},
["Hand of Gul'dan Ready!"] = {
182087,
},
["Shadowforce Protection"] = {
182090,
},
["Fel Corruption Channel"] = {
182091,
},
["Corruption Nova"] = {
182092,
187638,
},
["Crusty Claws"] = {
182096,
},
["Ride Dragon"] = {
182097,
182990,
182998,
226786,
},
["Ride Dragon Cast"] = {
182101,
},
["Task 85743"] = {
182102,
182103,
},
["Destroy Helira's Lantern"] = {
182107,
},
["Sneak by Guarm: Remove Kvaldir Disguise"] = {
182109,
},
["Legion Slash"] = {
182110,
182136,
182146,
},
["Elothir's Blessing"] = {
182111,
},
["Lingering Forces"] = {
182113,
},
["Gain Energy"] = {
182114,
185538,
193245,
200086,
201444,
223304,
},
["Riddle of Truesteel"] = {
182116,
},
["Rousing"] = {
182117,
280522,
325783,
334629,
},
["Fel Frenzy"] = {
182118,
217975,
237307,
254293,
417641,
},
["Primal Welding"] = {
182120,
},
["Spiritual Leathercraft"] = {
182121,
},
["Primal Weaving"] = {
182123,
},
["Crystal Explosion"] = {
182124,
},
["The Spirit of War"] = {
182125,
},
["Infectious Focusing Crystal"] = {
182126,
},
["Primal Gemcutting"] = {
182127,
},
["Temporal Binding"] = {
182129,
},
["Bile Belch"] = {
182132,
182134,
},
["Wretch"] = {
182142,
},
["Sickening Strike"] = {
182145,
},
["Cloud of Filth"] = {
182147,
},
["Plague Bolt"] = {
182148,
221285,
277812,
320120,
416747,
1262941,
},
["Plague Bolts"] = {
182150,
},
["Fel Claws"] = {
182153,
183678,
184419,
190679,
190680,
213575,
420668,
420669,
432789,
1262015,
},
["Conversation - Eredar and Teron on Enter"] = {
182163,
},
["Scene: Teron Defeated"] = {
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
["Blood of Mannoroth"] = {
182168,
182171,
420083,
},
["Fel Chakram"] = {
182173,
182178,
182198,
182200,
182202,
182216,
182244,
184874,
184941,
},
["World - No Shoes"] = {
182176,
},
["Steal Boots"] = {
182177,
},
["Gorefiend's Shield"] = {
182181,
},
["Warpstep"] = {
182184,
},
["Warpcleave"] = {
182185,
},
["Conversation - Gorefiend Defeated"] = {
182186,
},
["Fel Pup"] = {
182188,
184480,
},
["Cancel Gorefiend Scene"] = {
182190,
},
["Hellfire Blaze"] = {
182191,
182192,
},
["Please Recycle!"] = {
182201,
},
["Demon Portal Visual"] = {
182206,
},
["Fel Leap"] = {
182207,
182208,
182210,
183308,
},
["Getting Hit By Lasers"] = {
182211,
},
["Rally Prevention Aura"] = {
182213,
},
["Teron Out!"] = {
182214,
},
["Test Grid"] = {
182215,
},
["Felblaze Residue"] = {
182218,
},
["Disrupt Squall"] = {
182219,
},
["Portal to Vol'mar"] = {
182220,
},
["Spawn Gul'dan Visual"] = {
182221,
},
["Scene: Fel Cannon Explodes - Fel Cannon"] = {
182222,
},
["Scene: Fel Cannon Explodes"] = {
182223,
},
["Gul'dan Spire Cosmetic Channel Visual"] = {
182224,
},
["Bladebone Hook"] = {
182226,
},
["Portal to Lion's Watch"] = {
182228,
},
["Please Recycle"] = {
182229,
},
["Unbreakable Will"] = {
182234,
182496,
182497,
182531,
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
335629,
335635,
384073,
384074,
},
["Imbued Hands"] = {
182238,
182239,
182240,
},
["Deliver the Light"] = {
182241,
182242,
182243,
182479,
200294,
},
["Repel the Shadows"] = {
182245,
182246,
182247,
},
["Reach of the Highblade"] = {
182248,
183306,
},
["Cursebreaker"] = {
182249,
},
["Wrathbringer"] = {
182250,
},
["Demand for Justice (Mostly Works)"] = {
182251,
},
["Activate Portal"] = {
182252,
182253,
182256,
182260,
182261,
253909,
358845,
},
["Tracking Quest - W1 - Start Demon Attack"] = {
182254,
},
["Zap Mannoroth Visual"] = {
182258,
182259,
186648,
},
["P3 Transform"] = {
182263,
182264,
},
["Rocket Cheat Detection"] = {
182265,
},
["Dismiss Garona"] = {
182267,
},
["Gut Fish"] = {
182268,
},
["Quest Abandon Cleanup"] = {
182269,
},
["Scene Cancelled"] = {
182270,
},
["Power Color"] = {
182274,
325856,
},
["Sleeping Sleep - Leviathan Hatchling"] = {
182277,
},
["Cosmetic - Drum Stick Hand Visual"] = {
182278,
},
["Power Released On Contact"] = {
182282,
},
["Kill Credit: Destroyed Mortar"] = {
182283,
},
["Deep Murloc"] = {
182284,
},
["Fel Sunder"] = {
182285,
188909,
387399,
387402,
387417,
},
["Carry Plank"] = {
182286,
182301,
262418,
},
["Morgan Test 5"] = {
182288,
},
["Abyssal Smash"] = {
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
["Blade's Fury"] = {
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
245477,
347381,
},
["Item - Rogue WoD PvP Combat 4P Bonus"] = {
182303,
},
["Carry Plague Barrel"] = {
182305,
327657,
},
["Rated PvP Transform Suppression"] = {
182306,
},
["Against the Wind"] = {
182308,
},
["Hellfire Shot"] = {
182309,
183813,
183919,
183920,
183947,
183955,
183957,
229997,
230005,
233881,
233882,
233952,
},
["Untie"] = {
182313,
},
["Voracious Lunge"] = {
182314,
182315,
},
["Dark Ritual"] = {
182316,
253240,
306456,
306457,
306458,
308579,
309511,
309537,
309582,
309656,
309657,
322171,
322411,
322414,
455619,
455803,
455808,
1269285,
},
["6.2 - Tanaan Invasion - Boat Scene - Teleport Units"] = {
182317,
},
["Yrel's Assistance"] = {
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
["Phantasmal Wounds"] = {
182323,
182324,
182325,
},
["Chains of Despair Self Aura C"] = {
182326,
},
["Mrgggrrrll!"] = {
182327,
},
["Localized Storm"] = {
182333,
182334,
392400,
392917,
392918,
392919,
392920,
392921,
392922,
427404,
427439,
427455,
},
["Demonic Presence"] = {
182335,
200382,
},
["Infectious Bite"] = {
182338,
195303,
337945,
373581,
},
["Tracking Quest - The Fel Forge"] = {
182339,
182340,
},
["Thorny Shell"] = {
182341,
182342,
},
["Piccolo of the Flaming Fire"] = {
182346,
259875,
259892,
},
["Impaling Coral"] = {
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
["Reckless Power"] = {
182367,
},
["Summon Naielle To Run To Hub"] = {
182368,
},
["Conversation - Naielle Attracts Player"] = {
182371,
},
["Flame Vulnerability"] = {
182373,
376784,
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
["Summon Oldrin"] = {
182378,
},
["Summon Elalrea"] = {
182379,
},
["Word of Anguish"] = {
182384,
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
206576,
1271107,
},
["Arganoth Combat Conversation"] = {
182441,
},
["Carried By Valk"] = {
182460,
},
["Plague Arrow"] = {
182463,
182465,
182466,
},
["Portal to Garrison"] = {
182464,
},
["Contaminate"] = {
182472,
203401,
1284257,
1284258,
1294930,
1294931,
1294932,
},
["Soul Bolt"] = {
182473,
182498,
260698,
260699,
264024,
329322,
357086,
426596,
1239732,
1247403,
1247404,
1294971,
1294972,
1311494,
1314108,
},
["Grapple Point"] = {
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
439625,
441183,
441728,
1239130,
},
["Summon Oldrin (Moonrise Cavern)"] = {
182482,
},
["Blood Globule Slow"] = {
182500,
},
["PH Elevator Ride Down"] = {
182502,
},
["PH Elevator Ride Up"] = {
182503,
},
["Legion's Call"] = {
182510,
182511,
},
["Photo B.O.M.B."] = {
182512,
182563,
290843,
},
["Twisting Torment"] = {
182513,
},
["Call of the Highlord (NYI)"] = {
182514,
},
["Ravenbear Disguise"] = {
182517,
192999,
},
["Flash Fire"] = {
182522,
421326,
421456,
421461,
421462,
421467,
427299,
427319,
},
["Bursting Ulcer"] = {
182524,
182525,
182528,
183532,
183533,
186847,
186853,
},
["Summon Lady Liadrin"] = {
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
["Spiked Chain"] = {
182529,
},
["Digest Warning Aura"] = {
182530,
},
["Dark Delusions"] = {
182535,
},
["Moonwell Water"] = {
182536,
},
["Gul'dan Corruption"] = {
182537,
},
["Summon Bloodvalor"] = {
182539,
185878,
186060,
186077,
186250,
},
["Summon Bloodwrath"] = {
182540,
185879,
186062,
186079,
186251,
},
["Summon Kelerun"] = {
182541,
},
["Gul'dan Corruption Beam"] = {
182542,
},
["Summon Mehlar"] = {
182543,
},
["Tainted Wounds"] = {
182544,
182545,
},
["Jump to current Target"] = {
182558,
237347,
},
["Woeful Call"] = {
182561,
},
["Intro Convo"] = {
182564,
223950,
},
["Arcane Bite"] = {
182566,
232971,
},
["Call of Odyn"] = {
182568,
},
["Billowing Cloud"] = {
182571,
182579,
},
["Fel Elemental Barrier"] = {
182573,
},
["Lucid Prison"] = {
182578,
182581,
},
["Fel Incineration"] = {
182582,
182588,
182595,
184630,
184839,
219395,
230333,
233798,
236608,
238985,
},
["Captain Tattersail Leaves"] = {
182584,
},
["Soul Searching: Force Cast - Clone Target"] = {
182586,
},
["Maintain Summon: Drifting Jarl"] = {
182587,
},
["Fixated Incineration"] = {
182589,
},
["Riding Dust Trail"] = {
182590,
270973,
},
["Signing Contract"] = {
182592,
182593,
},
["Summon Darkstalker"] = {
182596,
184417,
},
["Summon Sunwalkers"] = {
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
["Kneel Before Helira"] = {
182599,
},
["Grapple Point Marker"] = {
182605,
182634,
182636,
},
["Area Dummy"] = {
182607,
182610,
},
["Grapple Marker"] = {
182612,
},
["Grave Golem Periodic"] = {
182625,
182626,
},
["Wrath of Nature"] = {
182627,
182654,
332350,
332351,
},
["Cenarion Assistance"] = {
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
469130,
470622,
},
["Dark Fate"] = {
182644,
182659,
182664,
},
["Arganoth Death Conversation"] = {
182647,
},
["Consume Magic"] = {
182657,
186562,
189215,
229714,
245000,
278326,
338834,
1277738,
1295135,
},
["Summon Ships Visual"] = {
182662,
},
["Aspect of Ursol"] = {
182665,
},
["Game Object Despawn Effect"] = {
182669,
402892,
469129,
470621,
},
["Inevitable"] = {
182670,
328934,
328935,
328936,
330182,
330217,
337783,
1280658,
},
["Summon Paladins"] = {
182673,
182674,
184627,
184705,
186152,
186172,
},
["Conversation - Flightmaster Shouts At Player"] = {
182676,
},
["Destroy Crystal"] = {
182678,
},
["Strange Brew"] = {
182681,
},
["Infernal Core"] = {
182692,
188989,
363744,
363812,
363814,
364630,
364638,
},
["Feather Cheat Detection"] = {
182695,
},
["Portal Closer Exists"] = {
182696,
},
["Setup Portal Closer Area Trigger"] = {
182697,
},
["Disrupt Portal"] = {
182698,
183102,
},
["Fishy Strike"] = {
182701,
},
["Infuse Death"] = {
182710,
189736,
189738,
},
["Iron Storm"] = {
182712,
182722,
},
["Scene: Gul'dan Steals Cipher"] = {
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
470173,
1294161,
1295675,
},
["Aspect of Shakama"] = {
182723,
},
["Aspect of Elune"] = {
182724,
},
["Launch Grapple"] = {
182725,
184306,
187766,
},
["Belly Slam"] = {
182728,
212878,
222239,
385531,
385691,
},
["Gul'dan Fire Channeling"] = {
182729,
},
["Curling Rope Cord"] = {
182730,
226390,
},
["Summon Carrion Bats"] = {
182731,
},
["Primal Charge"] = {
182732,
},
["Primal Stun"] = {
182733,
},
["Tighten Rope"] = {
182737,
226396,
},
["Scene: Gul'dan After Cyrukh Killed"] = {
182738,
},
["Rancor"] = {
182739,
224005,
226787,
335872,
335873,
384979,
384980,
384981,
},
["Protecting"] = {
182740,
361836,
},
["Primal Swipe"] = {
182741,
},
["Summoning Visual"] = {
182742,
},
["Grapple to Bunker"] = {
182745,
},
["I am a Coiled Rope"] = {
182746,
},
["Rope Down to Ground"] = {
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
["Escorting Roark"] = {
182755,
189973,
},
["Enlighten"] = {
182756,
},
["Tell Roark to Despawn"] = {
182757,
},
["Rampant Mandragora Area Trigger"] = {
182761,
},
["Scene: Gul'dan At Finale"] = {
182766,
},
["Scene: Gul'dan At Finale - Gul'dan"] = {
182767,
},
["Ghastly Fixation"] = {
182769,
},
["Ping Roark: Docks Flavor"] = {
182771,
},
["Ping Roark: Grapple Flavor"] = {
182772,
},
["Heavy Weaponry"] = {
182773,
},
["Wrynn's Vanguard"] = {
182775,
},
["Judgment Prototype"] = {
182776,
},
["Losing Steam"] = {
182777,
},
["Delusions"] = {
182778,
182780,
245050,
},
["Lose Steam"] = {
182779,
},
["Elune's Kiss Area Trigger"] = {
182781,
},
["Light"] = {
182782,
218349,
218358,
234294,
234783,
234929,
237246,
243893,
279610,
299685,
419658,
426766,
444346,
444419,
445876,
446053,
446065,
1265531,
1270211,
1284936,
1313973,
},
["Drained Infernal"] = {
182784,
},
["Roark's Rope"] = {
182785,
},
["Ping Roark: Use the Grapple"] = {
182786,
},
["Primal Roar"] = {
182789,
305894,
355417,
355418,
397096,
},
["Summon Roark's Victim"] = {
182790,
},
["Judgement Credit"] = {
182792,
182793,
182796,
},
["Splash of Spirits"] = {
182794,
},
["Primal Mangle"] = {
182795,
},
["Teleport to Mountain"] = {
182799,
182800,
},
["Nether Gate"] = {
182802,
},
["Interrupt Credit"] = {
182803,
182804,
182805,
},
["_JKL Test Item In Spell Cast"] = {
182810,
},
["Taste Spirits"] = {
182811,
},
["Age Spirits"] = {
182812,
},
["Stoneblood Poison"] = {
182815,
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
["Transmute Infernal Core"] = {
182825,
},
["Tayla's Rescue Trigger"] = {
182827,
},
["Drop Egg"] = {
182834,
1298273,
1298282,
1306390,
1306391,
1306392,
1312181,
1312195,
1316952,
},
["Leech Energy"] = {
182835,
},
["Stoneblood Swoop"] = {
182836,
},
["Draw Mana"] = {
182837,
},
["Stoneblood Geyser"] = {
182844,
182847,
},
["Summon Brimbil: Maintain Summon"] = {
182850,
},
["Summon Satyr Corruptor"] = {
182851,
},
["Unstable Infernal Servant"] = {
182852,
},
["Summon Beaver"] = {
182858,
374884,
},
["Kill Credit: Brimbil's Journey"] = {
182859,
},
["Rage of Blood"] = {
182860,
},
["Crystallized Fel Essence"] = {
182863,
182865,
},
["Follower: Oronok Torn-Heart"] = {
182864,
},
["Windrush"] = {
182869,
},
["Blessing of the Grove"] = {
182870,
},
["Stoneblood Charge"] = {
182871,
},
["Launch Bonus Objective"] = {
182873,
192414,
220051,
220065,
},
["Doomfire Fixate"] = {
182879,
},
["Portal Kill Credit"] = {
182881,
},
["Summon Infectious Grubs"] = {
182884,
182897,
183086,
183087,
},
["Flick"] = {
182885,
},
["Relic Infusion"] = {
182886,
},
["Plagued Grub"] = {
182893,
},
["Arcane Gaze"] = {
182894,
},
["Step through the Void"] = {
182895,
182896,
},
["Virulent Haunt"] = {
182900,
182901,
182925,
},
["Launch Docks Bonus Objective - Alliance"] = {
182902,
},
["Spew Nightmare"] = {
182906,
},
["Libram of Knowledge"] = {
182910,
},
["Nefarious Explosion"] = {
182911,
},
["Felsteel Annihilator"] = {
182912,
},
["Highlord of the Silver Hand"] = {
182913,
},
["Illusory Cosmetic Effect"] = {
182919,
},
["Ride Vethir"] = {
182921,
209076,
215846,
232855,
},
["Spawn Imp"] = {
182922,
},
["Illusory Spawn"] = {
182923,
182927,
184413,
},
["Light Up Alliance Map"] = {
182924,
},
["Leystone Armguards"] = {
182928,
182962,
182970,
},
["Leystone Waistguard"] = {
182929,
182963,
182971,
},
["Leystone Pauldrons"] = {
182930,
182964,
182972,
},
["Leystone Greaves"] = {
182931,
182965,
191931,
},
["Leystone Helm"] = {
182932,
182966,
191929,
},
["Leystone Gauntlets"] = {
182933,
182967,
191930,
},
["Leystone Boots"] = {
182934,
182968,
191928,
},
["Leystone Breastplate"] = {
182935,
182969,
182973,
},
["Test Glowing Eye"] = {
182936,
},
["Ping Attacker"] = {
182937,
},
["7.0 Vignette PH Fake Rares"] = {
182939,
},
["Ping Attacker Bunny"] = {
182940,
},
["Summon Ariok 3"] = {
182942,
},
["Demonsteel Armguards"] = {
182944,
182974,
182982,
235159,
},
["Demonsteel Waistguard"] = {
182945,
182975,
182983,
235160,
},
["Demonsteel Pauldrons"] = {
182946,
182976,
182984,
235161,
},
["Demonsteel Greaves"] = {
182947,
182977,
182985,
235162,
},
["Demonsteel Helm"] = {
182948,
182978,
182986,
235163,
},
["Demonsteel Gauntlets"] = {
182949,
182979,
182987,
235164,
},
["Demonsteel Boots"] = {
182950,
182980,
182988,
235165,
},
["Demonsteel Breastplate"] = {
182951,
182981,
182989,
235166,
},
["Harsh Lessons"] = {
182952,
},
["Summon Shadow Illusion"] = {
182953,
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
183972,
},
["Soul Sunder"] = {
182954,
189247,
247957,
452436,
},
["_JKL Shadowy Red"] = {
182955,
},
["_JKL Shadowy Blue"] = {
182956,
},
["Treasures of Stormheim"] = {
182957,
},
["Treasures of Azsuna"] = {
182958,
},
["Strict Discipline"] = {
182960,
},
["Ride Dragon Precast"] = {
182961,
},
["Leystone Hoofplates"] = {
182993,
182999,
233044,
},
["Attacker Grapple Area Trigger"] = {
182995,
},
["Fel Blade"] = {
183016,
183019,
183210,
183226,
183370,
183641,
183643,
187015,
240945,
241197,
},
["Fel Imprisonment"] = {
183020,
226382,
},
["Eject Soul"] = {
183022,
183023,
},
["Rending Lash"] = {
183025,
},
["Curse of Fragility"] = {
183026,
288104,
},
["Unleash Storm's Fury"] = {
183042,
},
["Fel Repulsion"] = {
183050,
184241,
},
["Sense Weakness"] = {
183052,
},
["Scene: Oronok and Allies Inside Refuge"] = {
183053,
},
["Scene: Oronok and Allies Inside Refuge - Oronok"] = {
183055,
},
["Event - Cipher Collected"] = {
183056,
},
["Gnomish Flying Machine"] = {
183057,
},
["Thunder's Bite"] = {
183058,
193338,
},
["Molten Claw"] = {
183059,
},
["Cancel Stuff At Finale"] = {
183063,
},
["Tempest's Call"] = {
183065,
191761,
},
["James Shadowy Test"] = {
183071,
},
["Tempest Damage"] = {
183072,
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
["Searing Blaze"] = {
183089,
183090,
185502,
185503,
},
["Force Arcanum"] = {
183098,
183099,
},
["Kicking Imps"] = {
183105,
183106,
},
["The Properties of Leystone: Play Scene - Explosion"] = {
183107,
},
["War Drums"] = {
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
["Corrupted Dreadwing"] = {
183117,
},
["Nightmare Corruption"] = {
183119,
208931,
212886,
217427,
224942,
226451,
},
["Augur's Vigor"] = {
183120,
},
["Launch Docks Bonus Objective - Horde"] = {
183121,
},
["Demonic Call"] = {
183122,
},
["Inscribing Your Name"] = {
183124,
183125,
183133,
183134,
191440,
191539,
191544,
},
["Might"] = {
183130,
1246347,
},
["Flip"] = {
183136,
183137,
},
["Titanfall"] = {
183143,
},
["Plagued Spit"] = {
183145,
183146,
183151,
183155,
184842,
},
["Use Forge"] = {
183149,
},
["Call of the Harpy"] = {
183150,
},
["Kill Credit and Cleanup - Horde"] = {
183152,
},
["Summon Remnant of Cindral"] = {
183154,
},
["Spawn Felguard"] = {
183157,
},
["Stoneblood Bolt"] = {
183160,
188660,
},
["Netherblade Drain"] = {
183168,
183169,
},
["Netherblade Oil"] = {
183170,
},
["_JKL Test Possess"] = {
183171,
},
["Open Bottle"] = {
183172,
},
["Dragon-Blood Brew"] = {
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
["Light Up Horde Map"] = {
183190,
},
["Teleport - Quest - Titan Vehicle - Teleport to Start"] = {
183193,
},
["Tracking Quest - Throne of Kil'jaeden"] = {
183200,
183203,
},
["Overhand Slash"] = {
183202,
},
["Pact of Agony"] = {
183205,
},
["Harmful Strike"] = {
183209,
},
["Barrel Ride"] = {
183213,
},
["Felfire Slam"] = {
183214,
},
["Set Invasion Type World State"] = {
183215,
},
["Summon Legion Portal"] = {
183217,
183340,
},
["Hand of Hindrance"] = {
183218,
},
["Legion Spawn"] = {
183219,
230280,
},
["Vrykul Explosion"] = {
183228,
},
["Destroy Fel Conduit"] = {
183229,
183230,
183231,
},
["Shadow Swipe"] = {
183233,
239558,
330437,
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
["Inspiring Light"] = {
183242,
183244,
183338,
184769,
},
["Hatchling Released"] = {
183245,
},
["Plague Burst"] = {
183246,
183252,
236150,
327439,
},
["Whitewater Typhoon Cosmetic"] = {
183247,
},
["Raging Torrent"] = {
183249,
},
["Aggro Party Animals"] = {
183250,
183253,
},
["Allure of Flames"] = {
183254,
183591,
190048,
190119,
},
["Consecrate Prototype Effect"] = {
183255,
},
["Scene: Aerial Diagnostic System"] = {
183258,
183259,
},
["Lap Sits"] = {
183260,
183261,
183310,
183311,
183312,
183313,
},
["Divine Inspiration"] = {
183262,
432964,
},
["Mighty Weapon"] = {
183264,
},
["Distress Signal"] = {
183266,
183267,
470354,
},
["Caustic Bite"] = {
183275,
},
["Leystone Slag"] = {
183278,
184181,
184308,
},
["Leystone Bar"] = {
183279,
},
["Heated Leystone Bar"] = {
183280,
},
["Leystone Cuffplate"] = {
183281,
},
["Ferocious Howl"] = {
183282,
286810,
290605,
471287,
473533,
},
["Leystone Fingerguard"] = {
183283,
},
["Shadow Lash"] = {
183288,
243509,
312908,
430717,
},
["Shortfuse Special"] = {
183289,
183293,
183299,
282359,
282360,
},
["Summon Tiza Battleforge"] = {
183294,
183295,
},
["God-King Scene"] = {
183296,
183300,
183301,
},
["Summon Brother Sammuel"] = {
183297,
183298,
},
["Shortfuse Explosion"] = {
183302,
252166,
282684,
},
["Shoeing"] = {
183315,
},
["Placing Sensor"] = {
183320,
190825,
},
["Demand for Justice"] = {
183321,
183403,
},
["Super Fel Casting"] = {
183322,
},
["Exert Dominance"] = {
183331,
},
["Soulfire"] = {
183333,
265321,
267549,
280302,
},
["Soulfire Aura"] = {
183334,
},
["Cannonballs Scene"] = {
183341,
225502,
},
["Nature Cosmetic Channel"] = {
183343,
},
["Soul Stab"] = {
183347,
},
["Blackfang Visual"] = {
183351,
},
["Break the Chains"] = {
183352,
},
["Fast Jump"] = {
183355,
1281788,
},
["Dynamic Corpse Transform"] = {
183358,
183360,
},
["Leystone Armor Set"] = {
183359,
},
["Fel Offering"] = {
183361,
183362,
183371,
183372,
},
["Reverse Cast Ride Dreadwing Dropoff"] = {
183364,
},
["Torrent of Shadow"] = {
183378,
207673,
233306,
},
["Fracturing Crash"] = {
183379,
},
["Titan Trip"] = {
183381,
},
["Quest Cleared - Titan Vehicle Bonus Objective"] = {
183384,
},
["Shredding Blades"] = {
183390,
},
["Tribal Knowledge: Conversation"] = {
183392,
},
["Ardent Blaze"] = {
183396,
183399,
},
["Force Blacksmithing"] = {
183400,
},
["Teleport: Light's Hope Chapel"] = {
183405,
},
["Summon Kirin Tor Magus"] = {
183406,
},
["Arcane Shielding"] = {
183409,
197868,
},
["Fel Tremors"] = {
183410,
183412,
183413,
183414,
183419,
},
["Merciful Auras"] = {
183415,
210291,
},
["Blessing of Dawn"] = {
183416,
210372,
210380,
210383,
333122,
337747,
385127,
462807,
463422,
1241948,
1266116,
},
["Hey Muirn!"] = {
183421,
},
["B-2 Personnel Relocator"] = {
183422,
},
["Static Maelstrom"] = {
183423,
183424,
183427,
183434,
183453,
183469,
183478,
259997,
260006,
260007,
260013,
260014,
260020,
},
["Unleashed Nightmare"] = {
183428,
211433,
211437,
306654,
312909,
313114,
},
["Big Boss Land"] = {
183429,
200460,
},
["Viscid Bile"] = {
183430,
183443,
183465,
},
["Ride the Rocket"] = {
183431,
},
["Emerge Test"] = {
183437,
},
["Distress Signal Visual"] = {
183439,
},
["Obliterum"] = {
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
["Summon Felstalker"] = {
183444,
202869,
202870,
202871,
202963,
202964,
202966,
205820,
205821,
205822,
223648,
224499,
224500,
224501,
233317,
233318,
233319,
234247,
},
["Burning Out"] = {
183445,
183446,
473756,
473757,
},
["Veil of Illusion"] = {
183447,
},
["Weak Legs"] = {
183456,
},
["Mighty Smash"] = {
183457,
184424,
188147,
202328,
202339,
202340,
202343,
452545,
1215741,
},
["Mod Damage Done -25%"] = {
183467,
},
["End Flight"] = {
183471,
191803,
191804,
},
["Sword"] = {
183472,
246038,
},
["Divine Prayer"] = {
183474,
},
["Mind Control Helmet"] = {
183481,
},
["Behind Schedule"] = {
183485,
},
["Brink of Death"] = {
183486,
191056,
},
["Crunch Time"] = {
183494,
},
["Vexing Power"] = {
183497,
},
["Orb of Destruction"] = {
183498,
183499,
188057,
188061,
205343,
205344,
205347,
205348,
205361,
221107,
225133,
229700,
},
["Rally Peasants"] = {
183500,
},
["Fizzy Mystery Tonic"] = {
183501,
183503,
183505,
},
["Clear Hate Attack Closest"] = {
183504,
},
["Elemental Infusion"] = {
183508,
218295,
288315,
304727,
},
["Imbue Fel: Sunder"] = {
183509,
},
["Summon Felguard Commander"] = {
183511,
},
["Dispelling"] = {
183513,
239806,
256361,
265007,
372187,
398121,
417524,
429890,
439848,
462808,
1245869,
1292531,
1297637,
},
["Fel Shielding"] = {
183514,
250555,
},
["Fel Manipulation"] = {
183515,
},
["Imbue Fel: Nova"] = {
183516,
},
["Shield Crystal Death"] = {
183518,
},
["Doomfire Shot"] = {
183529,
},
["Larry Test Polymorph Fel Siege Cannon"] = {
183530,
},
["Mace"] = {
183534,
},
["Barbed Tongue"] = {
183538,
183539,
183540,
194846,
194851,
194852,
204136,
},
["Teleport to Dest"] = {
183544,
321022,
},
["Luring the Direwing Alpha"] = {
183546,
},
["Worm Call"] = {
183548,
183554,
183573,
},
["Drain Removed Test"] = {
183552,
},
["Overspark's Controller"] = {
183557,
},
["Rancid Pool"] = {
183560,
183566,
193605,
320335,
},
["Handcrafted Leystone Gauntlets"] = {
183562,
},
["Tanaan 6.2 - Fel Forge - Engineer Carrying Crate"] = {
183563,
},
["Tanaan 6.2 - Fel Forge - Engineer Drop Crate"] = {
183564,
},
["Wracking Torment"] = {
183568,
335685,
338665,
},
["Summon Storm Dragon - Taxi to Gatekeeper"] = {
183570,
},
["Dreadfire"] = {
183571,
},
["Destroy Ironbound Crate"] = {
183572,
184470,
},
["Hellforged Plating"] = {
183574,
184322,
},
["Shadow Offering"] = {
183575,
183577,
},
["Dark Intent"] = {
183582,
},
["Vine Beam"] = {
183587,
183588,
317760,
},
["Shattering Crash"] = {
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
["Doomed"] = {
183610,
259793,
357543,
},
["Marked by the Night Haunter"] = {
183612,
192618,
},
["See Night Haunter"] = {
183613,
},
["Runed Scroll"] = {
183614,
},
["Rage of Eredar"] = {
183617,
183636,
},
["Zapmaster 9000"] = {
183621,
},
["Felsoul Inferno"] = {
183623,
183673,
},
["Corrupting Flames"] = {
183625,
419903,
},
["Summon Storm Dragon - Taxi to Portal"] = {
183627,
},
["Jagged Disc"] = {
183633,
},
["Carry Stack"] = {
183635,
},
["Re-Arm"] = {
183639,
184058,
184074,
},
["Haunting Soul Notification"] = {
183644,
},
["Ward of Sargeras"] = {
183650,
},
["Imbue Fel Effects"] = {
183659,
},
["Summon the Night Haunter"] = {
183664,
},
["Felflame Hammer"] = {
183665,
183671,
},
["Hellfire Cannons Periodic 1"] = {
183675,
224956,
},
["Fly to Broken Shore"] = {
183677,
183681,
184177,
193478,
195236,
195237,
197554,
197879,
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
232728,
233134,
233518,
233953,
},
["Kill Credit - Quest:Knocking on Valhalla's Door"] = {
183687,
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
["Strength of the Swamp"] = {
183693,
},
["Mysterious Swamp Fruit"] = {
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
["Motivating Roar"] = {
183698,
217470,
},
["Erupting Slam"] = {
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
["Summon Tirion"] = {
183717,
183738,
},
["Wyrmtongue Bone Kit - Tier 1"] = {
183718,
},
["Ultimate 1"] = {
183724,
},
["Ultimate 2"] = {
183725,
},
["Ultimate 3"] = {
183726,
},
["Summon Gryphon Rider"] = {
183727,
},
["Demon Taint"] = {
183728,
183729,
184431,
189235,
189986,
},
["Light of the Chosen"] = {
183730,
250384,
},
["Packhunter Portal"] = {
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
["Pollen Cloud"] = {
183744,
183747,
326703,
367180,
},
["Falling Stars"] = {
183745,
211285,
211286,
},
["Laser From Space"] = {
183746,
},
["See Rhodes Trapped"] = {
183750,
},
["Destroy Fel Shard"] = {
183753,
},
["_JKL No Items Test"] = {
183754,
},
["Summon Cosmetic Ysera at Nightmare"] = {
183755,
},
["Pollen Protection"] = {
183756,
},
["Felbloom"] = {
183759,
},
["Buff Cover A"] = {
183761,
},
["Bleakthorn"] = {
183764,
},
["Moongrass"] = {
183765,
},
["Chaos Clover"] = {
183766,
},
["Doom Shroom"] = {
183767,
270152,
270153,
270156,
327552,
327995,
328000,
330513,
415560,
415561,
1221975,
1221980,
},
["Throw Water"] = {
183769,
192336,
192337,
322891,
331255,
361921,
365330,
365433,
401112,
451050,
},
["Summon Random Invasion Demon (Small)"] = {
183770,
},
["Summon Felspark Imp"] = {
183771,
},
["Summon Family 1 - Master"] = {
183772,
},
["Summon Family 1 - Kid"] = {
183773,
},
["Desecrated Shadowmoon Insignia"] = {
183775,
},
["Family 1: Force Credit"] = {
183777,
},
["Disrupting Fury"] = {
183782,
},
["Anti-Matter"] = {
183786,
183799,
364885,
364904,
},
["Drop Hellfire Shell"] = {
183792,
},
["Carrying Hellfire Shell"] = {
183793,
},
["Summon Felguard Captain"] = {
183796,
},
["Shadow Pact"] = {
183797,
202623,
207421,
249700,
},
["Summon Eredar"] = {
183798,
184418,
210085,
},
["Summon Family 2 - Wife"] = {
183807,
},
["Spirit of Retribution"] = {
183809,
},
["Expediting Roar"] = {
183814,
185221,
},
["Fel Shaping"] = {
183815,
},
["Destroy Demon Portal"] = {
183816,
226984,
},
["Summon Penelope"] = {
183818,
186926,
},
["Family 3: Force Credit"] = {
183819,
},
["Burning Maw"] = {
183820,
210173,
251448,
254747,
},
["Holy Flurry"] = {
183823,
183824,
183825,
184959,
184960,
185016,
},
["1 Damage"] = {
183826,
},
["Hand of the Highlord"] = {
183827,
185269,
},
["Death Brand"] = {
183828,
187622,
189003,
190120,
},
["Hellfire Siege Tank Death"] = {
183829,
},
["Dreadstalker Teleport"] = {
183830,
186661,
},
["Sanctified Blows"] = {
183831,
183832,
183833,
},
["Legion Flames"] = {
183834,
213382,
},
["Path of the Templar"] = {
183835,
},
["Rifling"] = {
183838,
},
["Portal Despawn"] = {
183842,
},
["Voice of the Naaru"] = {
183844,
184756,
184757,
},
["Alexandros' Vengeance"] = {
183845,
},
["Felflame Shield"] = {
183847,
183849,
205826,
205827,
214716,
214717,
217805,
217806,
240376,
240377,
1270411,
1270412,
},
["Slaked Thirst"] = {
183848,
},
["Bloodthirsty Blade Transition"] = {
183850,
},
["Summon Taxi Ysera to Nightmare"] = {
183851,
},
["Volatile Toxin"] = {
183852,
},
["Felfire Detonation"] = {
183853,
183856,
183860,
},
["Change Name"] = {
183855,
466245,
466247,
466249,
},
["Demonblood Vial"] = {
183863,
},
["Demonic Havoc"] = {
183865,
183908,
},
["Demonic Bond"] = {
183866,
183884,
183891,
183892,
},
["Laughing Skull Mask On Top of Head"] = {
183867,
},
["Jubei's Target"] = {
183869,
183877,
},
["Poison Debuff Spam Test"] = {
183871,
},
["Curse  Debuff Spam Test"] = {
183873,
},
["Disease Debuff Spam Test"] = {
183874,
},
["Nightmare 01 Kill Credit"] = {
183875,
},
["Quench"] = {
183878,
209080,
224730,
1247244,
1247247,
1247251,
1247514,
},
["Cosmetic - Big Fire Explosion and Nova"] = {
183880,
},
["Blistering Slash"] = {
183881,
},
["Cosmetic - Blacksmith Water Steam Impact - In Front of You"] = {
183882,
},
["Howl of Rage"] = {
183883,
},
["Corrupt Vitality"] = {
183886,
},
["Vicious War Mechanostrider"] = {
183889,
},
["Bloody Business"] = {
183893,
},
["Stolen Strength"] = {
183901,
},
["Curse of Lethargy"] = {
183902,
351451,
351939,
351941,
420486,
},
["Stolen Speed"] = {
183904,
},
["Curse of Apathy"] = {
183905,
},
["Stolen Fervor"] = {
183907,
},
["Chains of Torment (NYI)"] = {
183909,
},
["Summon The Nameless King"] = {
183911,
},
["Rending Howl"] = {
183917,
186919,
189612,
216843,
},
["Challenging the Blackfang!"] = {
183918,
183973,
183975,
},
["Sign of the Dark Star"] = {
183924,
},
["Crevice Advance"] = {
183925,
},
["Countenance of Tyranny"] = {
183926,
},
["Malicious Censer"] = {
183927,
},
["Sudden Intuition"] = {
183929,
},
["Anzu's Flight"] = {
183931,
},
["Anzu's Cursed Plume"] = {
183932,
},
["Their Numbers Are Legion: King Voras Dies 02 - TH Conversation"] = {
183937,
},
["Infernal Smash"] = {
183938,
192142,
192709,
245866,
251470,
},
["Backpack Cosmetic"] = {
183939,
},
["Hungering Blows"] = {
183941,
},
["Unending Hunger"] = {
183942,
242536,
1222310,
},
["Limited Fuel"] = {
183945,
250001,
},
["Darklight Ray"] = {
183950,
},
["Sethe's Harsh Gaze"] = {
183951,
},
["Mod Scale -17 to -23%"] = {
183953,
},
["7.0 Artifact Treasure - Interact Effect - Good - Beam"] = {
183954,
},
["Summon Felblaze Infernal"] = {
183956,
184044,
},
["Injured Druid - Credit Aura"] = {
183958,
},
["Moonwater Vial"] = {
183959,
},
["Rumbling Smash"] = {
183960,
},
["7.0 Artifact Treasure - Summon Stalker - Good"] = {
183966,
184026,
},
["Shadow Channeler Notification"] = {
183971,
},
["Fel Immunity"] = {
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
["Spawn Whelpling"] = {
183986,
},
["Matriarch's Blind Rage"] = {
183987,
},
["Stage 1 Crystal Hint"] = {
183988,
224822,
},
["Mastery: Lightbringer"] = {
183997,
},
["Light of the Martyr"] = {
183998,
196917,
219562,
447985,
447988,
447998,
448005,
},
["Paying Respects"] = {
183999,
184000,
223415,
251373,
285525,
305185,
461042,
1243274,
},
["Place Flowers: AI Cast"] = {
184002,
},
["Summon Skeleton: AI Cast"] = {
184004,
},
["Despawn Images"] = {
184008,
420053,
},
["Enter Nightmare Combat Phase"] = {
184011,
},
["Blazing Wounds"] = {
184013,
184014,
184015,
184016,
},
["Fel Bargain"] = {
184017,
},
["Leave Combat Check"] = {
184019,
184020,
},
["Puncture Soul"] = {
184021,
},
["Timed Detonation"] = {
184022,
256137,
},
["Stomach Spirit Cosmetics"] = {
184024,
},
["Nightmare Explosion"] = {
184029,
209471,
210048,
},
["Disarm Bomb"] = {
184033,
},
["Protective Fury"] = {
184039,
},
["Activate Stomach Add"] = {
184040,
184041,
184042,
},
["Keen Edge"] = {
184046,
184050,
316422,
1272138,
},
["Spew Corruption"] = {
184049,
184928,
208928,
208929,
212850,
218755,
218756,
218757,
218758,
},
["_JKL GetVehiclePassengersTargetingTest"] = {
184051,
},
["Summon Maxwell Tyrosus"] = {
184052,
204822,
},
["Axe"] = {
184055,
281075,
351314,
356904,
410526,
},
["Destroy Totem"] = {
184060,
191525,
211828,
},
["Rumbling Earth"] = {
184064,
270494,
270498,
275339,
308971,
309031,
309318,
318122,
375384,
408388,
411593,
412644,
448948,
448953,
459120,
459152,
},
["Corruption Bolt"] = {
184065,
184072,
189598,
189599,
219807,
},
["Prophecy of Fear"] = {
184066,
},
["Restrict Targeting"] = {
184068,
271242,
313020,
},
["Ride Tendril"] = {
184070,
},
["Doom Nova"] = {
184075,
},
["Burning Smash"] = {
184077,
198597,
204982,
},
["Tendril Throw"] = {
184078,
184079,
},
["Interactive Object Callout"] = {
184080,
},
["Fly to Dalaran"] = {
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
212077,
217082,
217083,
217088,
217089,
224109,
},
["Summon Tirion and Tyrosus"] = {
184085,
184086,
184087,
},
["Harvest of Souls"] = {
184088,
},
["Bloody Arc"] = {
184090,
},
["Charm Rescue"] = {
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
["Unfettered Growth"] = {
184095,
184372,
184373,
},
["Residual Energy"] = {
184096,
184101,
186534,
298220,
393605,
393606,
},
["Primal Prowl"] = {
184097,
},
["Tracking Quest - The Iron Front"] = {
184099,
184106,
},
["Rescue Ally Area Trigger"] = {
184104,
},
["Primal Pounce"] = {
184105,
184109,
},
["Electro-Net"] = {
184110,
184111,
},
["Battlefield Rations"] = {
184112,
184115,
},
["Nitro Injectors"] = {
184114,
},
["Gift of the Man'ari"] = {
184124,
184125,
},
["Teleport Self - Grove of Cenarius"] = {
184131,
},
["Follower: Ariok"] = {
184133,
},
["Legion Forces Kill Credit via Player"] = {
184151,
},
["Fel Downdraft"] = {
184162,
184165,
},
["Wargronn Airburst"] = {
184163,
184192,
},
["Summon Glaciela"] = {
184169,
},
["Fragmented Soul"] = {
184170,
184186,
},
["Soul Image"] = {
184173,
303616,
303786,
307373,
307390,
313240,
329309,
},
["Rip Soul"] = {
184174,
189547,
334797,
},
["Primal Rake"] = {
184175,
},
["Primal Bite"] = {
184180,
},
["Hard Leystone Bar"] = {
184182,
184309,
},
["Heated Hard Leystone Bar"] = {
184183,
},
["Dull Hard Leystone Armguards"] = {
184184,
},
["Hard Leystone Armguards"] = {
184185,
},
["Gooey Refreshment"] = {
184187,
},
["THE IRON FRONT TEST"] = {
184191,
},
["Primal Moonfire"] = {
184196,
},
["Tormented Barrier"] = {
184198,
186786,
189683,
},
["Short-Range Missiles"] = {
184202,
},
["Summon Cosmetic Spirit"] = {
184203,
184685,
},
["Primal Starfire"] = {
184204,
},
["Felflame Gale"] = {
184206,
184209,
},
["Primal Starfall"] = {
184207,
},
["Shadow Hand Cosmetic"] = {
184210,
},
["Small Heated Scrap Metal"] = {
184214,
},
["Medium Heated Scrap Metal"] = {
184215,
},
["Large Heated Scrap Metal"] = {
184216,
},
["Scrapmetal Fingerplates"] = {
184217,
},
["Scrapmetal Palmplate"] = {
184218,
},
["Scrapmetal Handguard"] = {
184219,
},
["Scrapmetal Cuffplate"] = {
184220,
},
["Neutral Flag"] = {
184221,
},
["Free Tormentor Captives"] = {
184224,
},
["Fel Sear"] = {
184228,
184233,
217803,
217804,
240378,
240379,
251975,
},
["Sargerei Dominator Notification"] = {
184230,
},
["Goredrenched Vial"] = {
184231,
},
["Chaos Blade"] = {
184236,
},
["Cower!"] = {
184238,
190739,
},
["Shadow Word: Agony"] = {
184239,
},
["Simple Herbalist's Trowel"] = {
184240,
},
["Queue for Maw of Nashal"] = {
184245,
228712,
},
["Howling Madness"] = {
184249,
},
["Ysera's Wrath"] = {
184253,
184254,
184255,
185887,
185893,
187586,
187587,
187588,
187589,
187599,
187600,
187601,
187602,
193185,
193186,
193189,
193205,
193206,
193207,
193208,
193487,
193488,
},
["Fel Burn"] = {
184256,
217521,
217526,
217530,
218360,
222141,
224688,
231848,
239180,
239642,
243255,
248500,
248501,
248502,
251993,
},
["Pit Lord Blood Spray"] = {
184257,
},
["Juiced Up"] = {
184258,
428656,
},
["Rune of Protection"] = {
184260,
},
["Summon Knight-Lord Bloodvalor"] = {
184261,
},
["Summon Mehlar Dawnblade"] = {
184262,
},
["Wrought Chaos"] = {
184265,
186123,
186124,
},
["Victorious Rampage"] = {
184267,
},
["Toggle Finale"] = {
184269,
},
["Burning Mirror"] = {
184270,
184271,
184272,
184273,
184274,
},
["Felblaze Rush"] = {
184277,
184283,
184295,
185049,
193658,
193659,
193660,
222035,
222036,
},
["Breaking Binding"] = {
184285,
},
["Soul Capacitor"] = {
184291,
},
["I am a Goblin Map"] = {
184299,
},
["Tortured Breath"] = {
184302,
},
["Chaos Implosion"] = {
184303,
184305,
184318,
184321,
},
["Ysera's Aid"] = {
184304,
},
["Grapple!"] = {
184307,
351401,
351402,
352474,
352475,
352496,
352531,
354211,
},
["Leystone Shards"] = {
184310,
},
["Free Maiev"] = {
184311,
},
["Lumps of Leystone Slag"] = {
184312,
},
["Hard Leystone Ingots"] = {
184313,
},
["Heated Hard Leystone Ingot"] = {
184314,
},
["Hard Leystone Nail"] = {
184315,
},
["Dead Eye"] = {
184324,
},
["Vision of Death Summon"] = {
184326,
184594,
},
["Delirium's Descent"] = {
184327,
296262,
302468,
304726,
304728,
304731,
304733,
304735,
304792,
304794,
304797,
304812,
304814,
},
["Planting Worldseed"] = {
184332,
},
["Capture Point Kill Credit"] = {
184333,
},
["Red-Hot Leystone Bar"] = {
184336,
},
["Leystone Shinplate"] = {
184337,
},
["Leystone Heelguard"] = {
184338,
},
["Leystone Footguard"] = {
184339,
},
["Leystone Soleplate"] = {
184340,
},
["Leystone Faceguard"] = {
184341,
},
["Leystone Dome"] = {
184342,
},
["Leystone Neckplate"] = {
184343,
},
["Handmade Leystone Boots"] = {
184344,
},
["Handmade Leystone Helm"] = {
184345,
},
["Nightmare 02 Tracking Flag Complete"] = {
184349,
},
["Howling Axe"] = {
184350,
184369,
184370,
184379,
184392,
},
["Enraged Regeneration"] = {
184364,
316474,
397410,
397411,
397412,
},
["Demolishing Leap"] = {
184365,
184366,
185379,
185384,
185584,
188562,
},
["Draw Blood"] = {
184371,
},
["Spirit Cosmetics"] = {
184375,
184451,
},
["Simple Mining Pick"] = {
184376,
},
["Consume Spirit"] = {
184378,
422527,
1226303,
1226306,
1226355,
1226436,
1248698,
1248699,
1248701,
},
["Interrupting Slam"] = {
184381,
},
["Black Rook Hold Ghost Visual"] = {
184387,
},
["Permanent Feign Death (25 yds AoE, Stun, Untrackable, ImmunePC, ImmuneNPC)"] = {
184390,
},
["Sanguinary Stab"] = {
184399,
184411,
184415,
},
["Bonus Objective:Bone"] = {
184400,
},
["Engraved Leystone Armguards"] = {
184403,
},
["Brimstone-Covered Armguards"] = {
184405,
},
["Brimstone-Crusted Armguards"] = {
184407,
},
["Masterwork Leystone Armguards"] = {
184408,
},
["Coercion"] = {
184409,
348095,
348096,
},
["Plague Seed"] = {
184416,
1233900,
},
["Flak Blast"] = {
184420,
184427,
186304,
},
["Brittle Warrior:Ribcage"] = {
184423,
},
["Carrying Spears"] = {
184426,
},
["Makrura Water Cosmetic Channel"] = {
184432,
},
["Throwing Net"] = {
184433,
},
["Clean Up Cover"] = {
184434,
},
["Summon Missile"] = {
184435,
},
["Unstable Soul"] = {
184437,
186634,
201521,
235117,
235125,
235133,
235138,
240170,
240209,
243275,
243276,
249912,
254062,
272248,
318893,
318894,
339639,
1249198,
1281512,
},
["Demonsteel Bar"] = {
184442,
},
["Stone Titan"] = {
184443,
},
["Demon Hunter: Learn New Ability Spell Visual Test"] = {
184444,
},
["Shadow Beam Cosmetic"] = {
184445,
},
["Kick Paper"] = {
184446,
},
["Mark of the Necromancer"] = {
184449,
184450,
184676,
185065,
185066,
185074,
187183,
},
["Leystone Deposit"] = {
184454,
184456,
184457,
},
["Treasure Trap Explosion Spawn"] = {
184462,
},
["Summon - Soul Orb"] = {
184466,
},
["Trap Water Elemental"] = {
184467,
},
["Titan Beam"] = {
184468,
184523,
},
["Bolstered Spirit"] = {
184469,
210544,
210549,
},
["Void Haze"] = {
184471,
184472,
184473,
184475,
},
["Eredar Teleport"] = {
184474,
},
["Divine Retribution Damage Prototype"] = {
184477,
},
["Lost Netherpup"] = {
184481,
},
["Cinder Pup"] = {
184482,
},
["Jump to Ground Cosmetic"] = {
184483,
184768,
},
["Leystone Seam"] = {
184484,
184485,
184486,
},
["Living Leystone"] = {
184488,
184489,
184490,
},
["Felslate Deposit"] = {
184492,
184493,
184494,
},
["Felslate Seam"] = {
184496,
184497,
184498,
},
["Living Felslate"] = {
184500,
184501,
184502,
},
["Infernal Brimstone"] = {
184504,
184505,
191970,
},
["Pet Sit/Sleep/Dance/Use/Special"] = {
184506,
},
["Soul Orb - Despawn"] = {
184509,
},
["I am an Iron Horde Transport"] = {
184512,
},
["Pet Dance"] = {
184513,
},
["Pet Use"] = {
184514,
},
["Pet Special"] = {
184515,
},
["Create - Area Trigger (Soul Orb)"] = {
184516,
},
["Cooldown: Creature Special 1 (3s)"] = {
184517,
},
["Transport Explodes"] = {
184522,
},
["Falling Meteor"] = {
184524,
},
["Magic Burst Impact (Base / Offset up)"] = {
184536,
},
["Fel Shield"] = {
184538,
184949,
191170,
199103,
202311,
206638,
231831,
245218,
248623,
249131,
254364,
},
["Summon Spirit of the Crone"] = {
184539,
184541,
},
["Sinking"] = {
184544,
234214,
306149,
},
["The Veil"] = {
184546,
},
["The Veil cleanup"] = {
184547,
},
["Darkwater Dryad Channel"] = {
184548,
},
["Panic!"] = {
184549,
247279,
269278,
411635,
},
["Desecrated Remains"] = {
184550,
},
["Unholy Aegis"] = {
184552,
184554,
},
["Nightmare Portal"] = {
184555,
204617,
208738,
312722,
},
["Spirit Eruption"] = {
184559,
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
["Massive Siege Nova"] = {
184571,
},
["Aktar's Illusion"] = {
184572,
184581,
},
["Imbue Shadows"] = {
184573,
},
["Cloak of Bending Light"] = {
184574,
},
["Blade of Justice"] = {
184575,
283580,
294072,
327981,
357784,
357786,
363971,
404358,
},
["Turn Runestone"] = {
184579,
},
["Cancel Cosmetic Aura"] = {
184580,
},
["Summon Runestone"] = {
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
["Runestone Activated"] = {
184585,
},
["Touch of Mortality"] = {
184586,
184587,
},
["Activate Pillars Start"] = {
184588,
},
["Despawn Runestone"] = {
184589,
184796,
184797,
},
["Soul Fissure"] = {
184591,
184606,
184611,
184619,
184628,
184631,
188288,
239001,
239004,
336806,
336807,
336809,
338599,
338601,
342328,
344864,
},
["Planting"] = {
184593,
184604,
184605,
219448,
223210,
223213,
226504,
226505,
268950,
290794,
293884,
319376,
370892,
406701,
430927,
430930,
},
["Light Bomb Placement Hints"] = {
184598,
},
["Hellfire Blast"] = {
184607,
184608,
184621,
},
["Clear All Auras"] = {
184609,
189878,
},
["Enslave Mind"] = {
184614,
184615,
},
["Darkmoon Gnoll Achievement Spell"] = {
184616,
},
["Coalesce Spirits"] = {
184618,
},
["Hellfire Detonation"] = {
184623,
},
["Blessing of Fallen Kings"] = {
184624,
},
["Summon Hand of Argus"] = {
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
["Tainted Light"] = {
184629,
},
["Soothe Pet"] = {
184634,
},
["Ariok Death"] = {
184642,
},
["Val'sharah - Fall of the Awakened Scene - JSB"] = {
184643,
},
["Deadly Shot"] = {
184647,
221113,
221114,
},
["Demon Instigator"] = {
184648,
},
["Ysera (Circling) - OnSpellHit Ping - twh"] = {
184650,
},
["Nightmare Visage"] = {
184657,
184673,
184677,
184678,
203025,
203909,
204084,
},
["Demonic Barrier"] = {
184658,
184660,
},
["Cosmetic Water Explosion Toss (Large)"] = {
184659,
},
["Despawn Area Trigger"] = {
184666,
},
["Illusionary Form"] = {
184669,
},
["Shadowfel Emission"] = {
184670,
},
["Shadowfel Infusion"] = {
184671,
},
["Wailing Horror"] = {
184679,
184680,
184681,
184683,
184684,
},
["Ring of Destruction"] = {
184690,
184697,
185426,
},
["Glaciela Freeze"] = {
184691,
},
["Copy Name and Look"] = {
184694,
},
["Player Death Ping"] = {
184695,
184702,
},
["Clone Player Appearance"] = {
184701,
266179,
474022,
1286563,
},
["Burning Hands"] = {
184703,
221502,
221504,
260573,
260575,
},
["Allari Demon Interrogation: Scythe Beam"] = {
184710,
},
["Darkwater Keeper Channel"] = {
184716,
},
["Special"] = {
184717,
184718,
184719,
184786,
},
["Mythic Add Death"] = {
184722,
},
["Vial of Fel Cleansing"] = {
184727,
},
["Barrel"] = {
184728,
184741,
184751,
184752,
186818,
186821,
210265,
211063,
271182,
271183,
1258500,
},
["Fel Beam Cosmetic"] = {
184731,
187195,
218551,
},
["Load Barrel"] = {
184732,
184733,
},
["Hellfire Slash"] = {
184734,
},
["Firmament Stone"] = {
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
["Summon Portal Guardian"] = {
184739,
190402,
190403,
190404,
190405,
},
["Summon Portal Imp"] = {
184742,
},
["Summon Portal Hound"] = {
184743,
},
["Pinned Wrathguard Invader: Permanent Feign Death w/ Salute in Freeze Frame"] = {
184744,
},
["The Art of Demonsteel: Play Scene - Triple Hit"] = {
184749,
},
["Fill Barrel"] = {
184755,
396616,
396698,
396699,
},
["Sharpened Edge"] = {
184759,
},
["Kilrogg's Dead Eye"] = {
184762,
},
["Spirit Bear (Summon)"] = {
184765,
},
["Clone Me! (Self)"] = {
184766,
},
["Tyrant's Decree"] = {
184767,
},
["Tyrant's Immortality"] = {
184770,
},
["Vindicator's Vitality"] = {
184771,
},
["ForceCast - Clone Demon Creator"] = {
184772,
},
["Into the Fray: Summon Archmage Khadgar"] = {
184775,
},
["Ysera (Circling) - OnSpawn Periodic Aura - twh"] = {
184776,
},
["Ysera's Rejuvenation"] = {
184781,
},
["Temp - Cutscene"] = {
184782,
184790,
194132,
},
["Overrun and Overgrown Kill Credit"] = {
184789,
},
["Ariok Escape"] = {
184791,
184795,
},
["Agitate"] = {
184793,
184807,
184808,
184811,
184814,
184815,
184816,
255615,
299067,
299107,
},
["Activate Pillars Cancel"] = {
184798,
},
["Summon Elemental Defender"] = {
184803,
},
["Follower: Lady Liadrin"] = {
184818,
},
["Follower: Aponi Brightmane"] = {
184819,
},
["Reckless Vulnerability"] = {
184824,
},
["Follower: Vindicator Boros"] = {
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
["Irradiate"] = {
184832,
},
["Ashen"] = {
184833,
186015,
316820,
355559,
356198,
393785,
},
["Glowing Hands"] = {
184834,
335359,
},
["Hover Anim Replacement"] = {
184840,
},
["_JKL Hotfix Test - New Spell + Visual"] = {
184841,
},
["Righteous Blade"] = {
184843,
251628,
},
["Sanctified Blade"] = {
184848,
184849,
184850,
},
["Storm of Vengeance"] = {
184851,
184855,
},
["Radioactive"] = {
184852,
184853,
184854,
},
["VFX Bunny -  Spirit Chain"] = {
184856,
},
["Exposure - Shadow"] = {
184858,
},
["Radiation Sickness"] = {
184861,
184888,
184889,
304802,
304803,
469076,
},
["Rune Channeling"] = {
184862,
},
["Mod Damage % Done +100% (All Magic Schools)"] = {
184868,
},
["Twisted Souls"] = {
184870,
184871,
},
["Shrieking Skull"] = {
184872,
184873,
},
["Wildcat Celerity"] = {
184877,
},
["Stalwart Guardian"] = {
184878,
185321,
334993,
1225672,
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
["Exposure - Fire"] = {
184884,
},
["Exposure - Nature"] = {
184885,
},
["Legion Structure Spawn Cosmetic"] = {
184892,
},
["Unholy Coil"] = {
184897,
184968,
},
["Frozen Obliteration"] = {
184898,
184982,
},
["Beastlord"] = {
184900,
},
["Longview"] = {
184901,
},
["Blackness"] = {
184902,
},
["Wild Arcanist"] = {
184903,
},
["Pyrosurge"] = {
184904,
},
["Shatterlance"] = {
184905,
185058,
},
["Eluding Movements"] = {
184906,
},
["Furious Sun"] = {
184908,
},
["Magnifying Light"] = {
184909,
185100,
},
["Savior's Boon"] = {
184910,
185101,
},
["Focus of Vengeance"] = {
184911,
185102,
},
["Naaru's Discipline"] = {
184912,
185103,
},
["Complete Healing"] = {
184914,
},
["Mental Fatigue"] = {
184915,
185104,
},
["Toxic Mutilator"] = {
184916,
},
["Eviscerating Blade"] = {
184917,
},
["Low Tide"] = {
184921,
185201,
429045,
1242662,
},
["Epidemic"] = {
184922,
207317,
212739,
215969,
1237172,
},
["Swarm of Gul'dan"] = {
184923,
},
["Flamelicked"] = {
184924,
185229,
},
["Tactical Surge"] = {
184925,
186604,
},
["Berserker's Fury"] = {
184926,
185230,
},
["Shackled Torment"] = {
184931,
184942,
184943,
184964,
185005,
},
["Runic Protection"] = {
184932,
454788,
},
["Death Perception"] = {
184934,
469642,
},
["Control Earthservant"] = {
184935,
},
["Ocular Blast"] = {
184936,
184939,
184940,
359359,
1243769,
1243772,
1243774,
1243777,
1246923,
},
["Summon Kirin Tor Mages"] = {
184950,
},
["Summon Stormwind Knights"] = {
184951,
},
["7.0 Artifact Treasure - Altar - Prayer Puddle"] = {
184953,
},
["7.0 Artifact Treasure - Altar - Prayer Master"] = {
184961,
},
["7.0 Artifact Treasure - Altar - Prayer Lightning"] = {
184962,
},
["Tracker's Mark"] = {
184969,
},
["Chaos Orb"] = {
184972,
184974,
185001,
185024,
185028,
195050,
195052,
},
["Felstalker Spawn"] = {
184973,
},
["Nethaera's Light Periodic"] = {
184977,
},
["Wrathguard Spawn"] = {
184981,
},
["Amalgamation"] = {
184987,
331767,
331863,
},
["Chain Upper Right"] = {
184988,
264563,
},
["Chain Upper Left"] = {
184992,
264564,
},
["Chain Lower Right"] = {
184993,
264565,
},
["Break Spirit"] = {
184994,
185006,
305366,
305368,
305369,
1270278,
},
["Chain Lower Left"] = {
184995,
264566,
},
["Heal Detection"] = {
184998,
},
["Hellfire Cannon"] = {
185007,
},
["Scene: Velhari/Gorefiend Talk - Summon Velhari"] = {
185009,
},
["Sacrificial Pose"] = {
185010,
},
["Catapult A"] = {
185012,
},
["Focused Chaos"] = {
185014,
328438,
},
["7.0 Artifact Treasure - Detected DK/Paladin"] = {
185018,
},
["Call to Arms!"] = {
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
["Summoning"] = {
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
["Runeseer Confronted"] = {
185032,
},
["Helheim Teleport"] = {
185033,
185037,
},
["Hellfire Round"] = {
185042,
185044,
185067,
},
["A Favor for Mr. Shackle: Summon Seska Seafang"] = {
185045,
},
["Start Event"] = {
185051,
240961,
241025,
313103,
323514,
343000,
414211,
},
["Vicious War Kodo"] = {
185052,
},
["A Favor for Mr. Shackle: Summon Cleave Thunderhill"] = {
185054,
},
["Nightmare Bell"] = {
185055,
},
["A Favor for Mr. Shackle: Summon Gentle Rosh"] = {
185056,
},
["Deterioration"] = {
185057,
},
["Summon Warrior Spirit"] = {
185060,
253532,
},
["Break Spear"] = {
185061,
398998,
},
["Summon Mystic Spirit"] = {
185063,
},
["Summon Dragon-Rider Spirit"] = {
185064,
},
["Purified Ashbringer"] = {
185068,
198754,
199685,
},
["Thistleleaf Vines"] = {
185069,
},
["Summon Ashringer"] = {
185070,
},
["Release Lunarwing"] = {
185071,
225082,
234146,
},
["A Favor for Mr. Shackle: Summon Grace the Green"] = {
185073,
},
["Summon Released Lunarwing"] = {
185076,
},
["Summon Ashbringer"] = {
185078,
},
["Summon Sandfury Illusion"] = {
185079,
185081,
185082,
185084,
185085,
},
["Endless Resolve"] = {
185086,
},
["Blessing of the Ancient Watcher"] = {
185088,
},
["Inspiring Presence"] = {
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
["Fail"] = {
185094,
261123,
261125,
382142,
412478,
419581,
419590,
1323780,
},
["Sucker Punch"] = {
185096,
277375,
},
["Lit Torch"] = {
185109,
277541,
289578,
1281488,
1281490,
1281518,
1299520,
1299521,
},
["Ping Legion Invaders"] = {
185111,
},
["Mount Nightmane"] = {
185112,
},
["Throw Brambles"] = {
185113,
186638,
},
["Fel Rush"] = {
185117,
185118,
188669,
192611,
195072,
197514,
197515,
197518,
197520,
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
239812,
239813,
290322,
290323,
290332,
344865,
346123,
389659,
394564,
418000,
418625,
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
1223080,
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
["Felblade Slash"] = {
185119,
212950,
212951,
},
["Summon - Colborn the Unworthy 001"] = {
185120,
},
["Summon Gilnean Royal Guards"] = {
185122,
},
["Abhorrent"] = {
185124,
},
["Summon Gnomeregan Tinkerers"] = {
185125,
},
["Item - Monk T18 Mistweaver 2P Bonus"] = {
185126,
},
["Carry Rag"] = {
185132,
},
["Holy Beam Cosmetic"] = {
185133,
},
["Energy Arc"] = {
185144,
386135,
386141,
386240,
386242,
},
["Runic Frenzy"] = {
185151,
},
["Flame Binding"] = {
185152,
},
["Extend Life"] = {
185158,
185208,
},
["Summon Nightmaresaber"] = {
185161,
},
["Mastery: Demonic Presence"] = {
185164,
},
["Sea Dog Visual"] = {
185166,
},
["7.0 Val'sharah - BO: Faerie Pond - Monster - Sprite - twh"] = {
185174,
},
["Healed to Full"] = {
185176,
},
["Axe Swing"] = {
185177,
},
["Force Cast - Drain Soul"] = {
185179,
},
["Iron Turret"] = {
185184,
},
["Doom Lord Transform"] = {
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
["Bestial Affinity"] = {
185202,
},
["Leyfall: Play Scene - Dragon Lifts Big Crystal"] = {
185203,
},
["Dire Beast Activation"] = {
185204,
},
["Mercy Heal"] = {
185207,
},
["Force Cast - Kneel Before Helira"] = {
185211,
},
["Create Shoulder"] = {
185215,
187905,
187917,
187925,
187933,
189834,
240416,
242863,
252893,
254637,
254638,
254639,
254773,
289027,
289090,
289092,
289142,
289143,
289144,
454412,
469456,
},
["Timed Phase Update - 7 Seconds"] = {
185225,
},
["Radiance of Anzu"] = {
185239,
},
["Phantasmal Resonance Spawn"] = {
185243,
},
["General Trigger 1 to Target"] = {
185246,
},
["Drunk Sea Dog Visual"] = {
185247,
},
["Summon Phantasmal Resonance"] = {
185251,
},
["Waking"] = {
185252,
210035,
221582,
295432,
295506,
295507,
295509,
295510,
295511,
295512,
325543,
379695,
381472,
381473,
381474,
381860,
383171,
415182,
1261063,
1261064,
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
["Grommash"] = {
185263,
185578,
190734,
},
["Summon Nightmane - 2"] = {
185264,
},
["For the Alliance!"] = {
185265,
279533,
289062,
425720,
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
["Fel Wall Prop Breaking - Earth"] = {
185273,
},
["Chaos Storm"] = {
185277,
185278,
185279,
},
["Resuscitate Elindya"] = {
185285,
},
["Scene: Oronok Destroys Wall - A"] = {
185286,
},
["Extract Spirit"] = {
185287,
185722,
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
["Infernal Spawn v2"] = {
185302,
185303,
185309,
185310,
205266,
205267,
227657,
},
["Summon Darkfiend Satyr"] = {
185305,
},
["Summon Ashildir's Guard  001 - Quest Beat up Bloodbeard"] = {
185308,
},
["Crimson Vial"] = {
185311,
212198,
224557,
248774,
283672,
354494,
1293149,
},
["Deepening Shadows"] = {
185314,
197551,
197578,
212267,
213395,
213397,
213411,
213576,
213583,
216870,
216871,
216872,
216873,
216875,
226312,
1271702,
},
["Conversation - Finale Gul'dan Shouts at Player"] = {
185316,
},
["Scene: Gul'dan After Cyrukh Killed - Gul'dan"] = {
185317,
},
["Fel Chain"] = {
185322,
202825,
202826,
214625,
216819,
216821,
230875,
},
["Deceptive Strike"] = {
185325,
199232,
199235,
199250,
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
["Set Health 50% and State Dead"] = {
185341,
},
["Summon Sky-Marshal Stonebraid"] = {
185342,
},
["Shadow Riposte"] = {
185343,
185345,
185348,
185349,
},
["Freshly Boosted"] = {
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
["Ensorcelled"] = {
185354,
292111,
292115,
292116,
},
["On the Skyfire"] = {
185359,
},
["Shivering Ashmaw Cub Area Trigger"] = {
185363,
},
["Might of the Templar"] = {
185368,
},
["Tides of Shadow"] = {
185376,
185377,
185382,
185383,
185386,
},
["Darkmoon Adventurer"] = {
185381,
185387,
185391,
},
["Shadow Decoy"] = {
185385,
201885,
201892,
},
["Blooded Fury"] = {
185388,
},
["Shredder Stomp"] = {
185389,
185395,
257767,
257768,
},
["Inky Blackness"] = {
185394,
},
["Image Counter"] = {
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
["Artifact Weapon Visual Copy"] = {
185402,
},
["Stoneblood Poison Hidden"] = {
185403,
},
["Felstorm Gale"] = {
185405,
185406,
185407,
185408,
185410,
},
["Vignette Reward - Shivering Ashmaw Cub"] = {
185412,
},
["Holy Channeling Level 2"] = {
185414,
190933,
},
["Fel Wall Prop Breaking - Holy"] = {
185418,
190929,
},
["TEST LOL"] = {
185423,
},
["Volatile Eruption"] = {
185429,
286907,
307582,
307583,
307587,
307593,
308178,
314583,
314584,
331026,
453044,
453046,
453057,
453066,
455156,
460036,
462251,
462252,
462253,
462254,
462255,
464989,
465941,
474007,
1261067,
1261069,
1261070,
1277946,
1316812,
},
["Allow Shivering Bear Cub Quest"] = {
185439,
},
["Threat to Legion Invaders"] = {
185441,
},
["Nitro-Electric Jolt"] = {
185443,
185572,
185573,
},
["Tear to Pieces"] = {
185450,
185451,
},
["Teleport to Bottom"] = {
185453,
187745,
},
["Teleport to Middle"] = {
185454,
187744,
},
["Chains of Despair"] = {
185456,
},
["Warlock Summoning"] = {
185463,
},
["Supremacy Draught"] = {
185464,
},
["MRN Reuse"] = {
185466,
},
["Supremacy Tincture"] = {
185470,
},
["Flexibility Draught"] = {
185471,
},
["Flexibility Tincture"] = {
185472,
},
["Deflection Draught"] = {
185474,
},
["Deflection Tincture"] = {
185475,
},
["Deftness Tincture"] = {
185476,
},
["Deftness Draught"] = {
185477,
},
["Defense Draught"] = {
185478,
},
["Defense Tincture"] = {
185479,
},
["Divergence Draught"] = {
185480,
},
["Divergence Tincture"] = {
185481,
},
["Alacrity Draught"] = {
185482,
},
["Alacrity Tincture"] = {
185483,
},
["Precision Draught"] = {
185484,
},
["Precision Tincture"] = {
185485,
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
["Darkmoon Healing Tonic"] = {
185490,
},
["Gladiator's Healing Potion"] = {
185491,
},
["Mining Trap - Leystone Deposit"] = {
185496,
},
["Fiery Onslaught"] = {
185500,
185501,
},
["Engulfing Nightmare"] = {
185504,
},
["Summon Rethu A"] = {
185505,
},
["Create Garrison: Artifact"] = {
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
["Dark Bindings"] = {
185510,
409576,
409578,
409581,
409585,
413785,
413787,
},
["Small Fel Fire"] = {
185511,
},
["Med Fel Fire"] = {
185514,
},
["Chains of Despair Vehicle Detector"] = {
185516,
},
["Chains of Despair Targetting Aura A"] = {
185517,
185526,
185527,
185537,
},
["Chaotic Felblaze"] = {
185518,
186082,
},
["Fiery Globule"] = {
185519,
},
["Foul Globule"] = {
185521,
},
["Mining Trap - Leystone Seam"] = {
185528,
},
["Mining Trap - Living Leystone"] = {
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
["Rapid Rupture"] = {
185539,
197952,
},
["Stand-in And Bar"] = {
185540,
},
["Arresting Presence"] = {
185541,
185544,
185610,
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
["Bloodied Frenzy"] = {
185554,
265633,
},
["Rending Beak"] = {
185557,
},
["Powerful Swipe"] = {
185559,
326997,
},
["Antydas Nightcaller Interaction Tracking"] = {
185560,
},
["Undying Salvation"] = {
185563,
185577,
},
["Give Nitro-Electric Jumpstarter"] = {
185564,
},
["Poisoned Knife"] = {
185565,
291355,
},
["Conversation A"] = {
185566,
},
["Conversation B"] = {
185567,
},
["Conversation C"] = {
185568,
},
["Conversation D"] = {
185569,
},
["Conversation E"] = {
185570,
},
["Item - Paladin T18 Holy 4P Bonus"] = {
185571,
},
["Beacon's Tribute"] = {
185576,
},
["Item - Paladin T18 Retribution 2P Bonus"] = {
185581,
},
["UnPause"] = {
185583,
},
["Pound to a Pulp"] = {
185586,
},
["Day-Old Darkmoon Doughnut"] = {
185587,
},
["Pounded"] = {
185588,
},
["Ghostshell Crab"] = {
185591,
},
["Gateway Destruction Visual"] = {
185595,
},
["Hellfire Cannons"] = {
185596,
185597,
200461,
200463,
224955,
224957,
224959,
},
["Violent Eruption"] = {
185598,
185599,
185600,
185602,
185608,
185612,
185617,
219913,
405375,
405383,
407507,
407775,
408992,
409004,
},
["Blorp"] = {
185601,
},
["Build Destroyer"] = {
185603,
189658,
},
["Crippling Shot"] = {
185605,
},
["Bilge Pump"] = {
185606,
},
["Teleport: Wreck of the Skyfire"] = {
185613,
},
["Maw of Nashal Alliance Outro"] = {
185614,
},
["Teleport: Forsaken Fleet Wreck"] = {
185615,
},
["Maw of Nashal Horde Outro"] = {
185616,
},
["Death to Valhallas"] = {
185620,
185622,
},
["Buff Horde"] = {
185621,
228742,
},
["Buff Alliance"] = {
185623,
228741,
228836,
},
["Chains of Despair Dispel"] = {
185624,
185629,
},
["Fake Warrior Death"] = {
185627,
},
["Malwick's Bombs"] = {
185628,
186126,
},
["Abandoned Hope"] = {
185630,
},
["Creeping Void"] = {
185635,
207384,
314598,
314600,
314601,
1281635,
1281636,
},
["Grasp"] = {
185638,
185650,
188079,
188080,
367465,
1280590,
},
["Spear Butt"] = {
185641,
},
["Drag"] = {
185642,
185651,
434006,
434010,
474682,
},
["Wings of Liberty"] = {
185647,
239737,
239738,
1241704,
},
["Item - Paladin T18 Retribution 4P Bonus"] = {
185648,
},
["Attack Override"] = {
185654,
},
["Wings of Liberty Driver"] = {
185655,
},
["Shadowfel Annihilation"] = {
185656,
},
["Scene: Val'kyr Rescue Player"] = {
185673,
185674,
},
["Item - Paladin T18 Protection 2P Bonus"] = {
185675,
},
["Avenger's Reprieve"] = {
185676,
},
["Item - Paladin T18 Protection 4P Bonus"] = {
185677,
},
["Sweeping Strike"] = {
185684,
221354,
221356,
},
["Furious Peck"] = {
185685,
188894,
},
["Hardware Malfunction"] = {
185688,
},
["P4 Transform"] = {
185690,
190401,
},
["Imbue Arm"] = {
185691,
},
["Big Red Rocket"] = {
185696,
185697,
270276,
270277,
270278,
270279,
270281,
270282,
},
["Bloody Hack"] = {
185698,
},
["Skreech"] = {
185702,
},
["Lemon Herb Filet"] = {
185703,
185704,
},
["Fancy Darkmoon Feast"] = {
185705,
185706,
185707,
347524,
},
["Sugar-Crusted Fish Feast"] = {
185708,
185709,
185710,
347184,
},
["Seafarer's Slidewhistle"] = {
185712,
},
["Fel Energize"] = {
185713,
},
["Rending Talons"] = {
185715,
186319,
259836,
286313,
311811,
},
["More Power!"] = {
185717,
},
["Treasures of Val'sharah"] = {
185719,
},
["Charge v2"] = {
185720,
},
["Really Big Fel Explosion"] = {
185725,
},
["Momentum"] = {
185729,
185741,
198099,
198108,
201362,
261515,
261518,
261519,
261522,
261523,
322331,
375541,
1290695,
1290696,
},
["Improvised Transportation Device"] = {
185730,
185731,
},
["Signalling Bombers"] = {
185740,
185745,
185756,
},
["Event - Close to Gul'Dan"] = {
185744,
},
["Fel Beam Fixate"] = {
185747,
},
["Summon Skald"] = {
185749,
},
["Tank Add Exploit Protection"] = {
185753,
185754,
},
["Arcane Sneeze"] = {
185755,
},
["Mana Crush"] = {
185761,
},
["Pistol Shot"] = {
185763,
207820,
214779,
223933,
240073,
255966,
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
["Infused Mana"] = {
185765,
},
["Mining Trap - Felslate Deposit"] = {
185768,
},
["Mining Trap - Felslate Seam"] = {
185769,
},
["Mining Trap - Living Felslate"] = {
185770,
},
["Summon Rin'thissa"] = {
185772,
},
["Summon Lyrelle"] = {
185774,
},
["Summon Ondri"] = {
185775,
},
["Create Shipment - Shipyard - Destroyer"] = {
185781,
189246,
},
["Flaming Punch"] = {
185782,
},
["Felrune Barrier"] = {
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
["Wild Call"] = {
185789,
185791,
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
["Phantasmal Nova"] = {
185803,
187991,
},
["Item - Warrior T18 Arms 4P Bonus"] = {
185804,
},
["Item - Druid T18 Feral 2P Bonus"] = {
185805,
},
["Stomach Phase"] = {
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
["Fancy Feaster"] = {
185815,
185833,
185834,
185837,
},
["Fiery Slam"] = {
185819,
185823,
227097,
},
["Empowered Massive Blast"] = {
185821,
185826,
185830,
191581,
},
["Immolated"] = {
185822,
202662,
},
["Blazing Arc"] = {
185827,
},
["Scorching"] = {
185829,
225813,
},
["Empowered Glaive Thrust"] = {
185831,
185847,
},
["Build Submarine"] = {
185842,
189660,
},
["Tidal Armor"] = {
185843,
},
["Create Shipment - Shipyard - Submarine"] = {
185844,
189226,
},
["Transform: Malfurion Stag"] = {
185846,
},
["Wave Crush"] = {
185850,
185851,
185853,
212113,
212195,
212197,
212199,
212200,
},
["Nightmare Bomb"] = {
185854,
194450,
194456,
},
["Explosive Knockback"] = {
185859,
381991,
387654,
},
["Demon Citadel Explosion"] = {
185860,
188746,
},
["Enter Icecrown Credit"] = {
185861,
},
["Hunger For Mana"] = {
185862,
185863,
185864,
},
["Mana Thirst"] = {
185868,
},
["Teleport to Throne"] = {
185869,
},
["Ragged Roar"] = {
185870,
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
["Gorefiend's Command"] = {
185898,
185899,
},
["Diminishing Curse"] = {
185900,
},
["Disabling"] = {
185904,
201919,
203297,
206722,
235820,
240933,
251684,
285353,
298538,
298555,
298557,
314180,
322744,
332183,
362310,
439889,
440034,
1247229,
},
["Burnt World State"] = {
185906,
},
["Insanity 1"] = {
185908,
},
["Insanity 2"] = {
185909,
},
["Insanity 3"] = {
185910,
},
["Insanity 4"] = {
185911,
},
["Garrison Shipyard"] = {
185915,
186007,
},
["Silkweave Bracers"] = {
185918,
185934,
185942,
},
["Silkweave Cinch"] = {
185919,
185935,
185943,
},
["Silkweave Epaulets"] = {
185920,
185936,
185944,
},
["Silkweave Pantaloons"] = {
185921,
185937,
186020,
208353,
},
["Silkweave Hood"] = {
185922,
185938,
186023,
208351,
},
["Silkweave Gloves"] = {
185923,
185939,
186022,
208350,
},
["Silkweave Slippers"] = {
185924,
185940,
186021,
208352,
},
["Silkweave Robe"] = {
185925,
185941,
185945,
},
["Imbued Silkweave Bracers"] = {
185926,
185946,
185954,
186029,
},
["Imbued Silkweave Cinch"] = {
185927,
185947,
185955,
186031,
},
["Imbued Silkweave Epaulets"] = {
185928,
185948,
185956,
186032,
},
["Imbued Silkweave Pantaloons"] = {
185929,
185949,
185957,
186033,
186611,
},
["Imbued Silkweave Hood"] = {
185930,
185950,
185958,
186034,
},
["Imbued Silkweave Gloves"] = {
185931,
185951,
185959,
186035,
186603,
},
["Imbued Silkweave Slippers"] = {
185932,
185952,
185960,
186036,
},
["Imbued Silkweave Robe"] = {
185933,
185953,
185961,
186037,
186623,
},
["Imbued Silkweave"] = {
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
["Arrow of Light"] = {
185968,
185975,
186345,
232605,
},
["Item - Mage T18 Frost 2P Bonus"] = {
185969,
},
["Subduing Chains"] = {
185970,
185972,
},
["Item - Mage T18 Frost 4P Bonus"] = {
185971,
},
["Titan Defense Orb Lightning"] = {
185974,
},
["Firebomb Vulnerability"] = {
185978,
},
["Nightmare Aegis"] = {
185981,
},
["Gorebound Fortitude"] = {
185982,
449701,
},
["Cosmetic - Citadel Vortex"] = {
185983,
},
["Cavernous Tremors"] = {
185985,
185986,
},
["Rupturing Slam"] = {
185990,
185992,
235927,
235956,
238627,
},
["Phantasmal Delusions"] = {
185993,
},
["Docks Conversation (Horde)"] = {
185994,
},
["Blessed Bow"] = {
185998,
},
["Black Rook Micro Boss Fight Conversation 01"] = {
186003,
},
["Digest Screen Effect"] = {
186004,
},
["Fire Arrows"] = {
186006,
186008,
186012,
},
["Expunge Weaknesses"] = {
186009,
},
["Discard Volatile Flare"] = {
186010,
},
["Docks Conversation (Ally)"] = {
186011,
},
["Sudden Chaos"] = {
186013,
},
["Introduction to Silkweaving"] = {
186017,
},
["Beginner's Silkweaving"] = {
186018,
},
["Intermediate Silkweaving"] = {
186019,
186351,
},
["Advanced Silkweaving"] = {
186025,
},
["Introduction to Imbued Silkweave"] = {
186028,
186587,
},
["Arganoth Intro Yell"] = {
186030,
},
["Advanced Imbued Silkweave"] = {
186038,
},
["Icecrown Waygate"] = {
186039,
191275,
},
["Encounter Botanist TRACKING AURA"] = {
186043,
},
["Solar Chakram"] = {
186044,
186045,
186046,
309059,
309060,
401140,
},
["Plague Arrow Warning"] = {
186047,
},
["Sorcery and Suction Area Trigger"] = {
186050,
},
["Wasting Void"] = {
186051,
186063,
186896,
},
["Marking Target"] = {
186052,
300618,
416112,
},
["Claw Snap"] = {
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
["Breath of Senegos"] = {
186071,
186074,
186078,
186120,
},
["Felsinged"] = {
186073,
},
["Summon Representatives"] = {
186075,
},
["Burn Life"] = {
186081,
},
["Champion of Senegos"] = {
186083,
},
["Branch of Nordrassil"] = {
186087,
},
["Silkweave Shade"] = {
186091,
},
["Silkweave Flourish"] = {
186094,
},
["Silkweave Cover"] = {
186097,
},
["Silkweave Drape"] = {
186100,
},
["Imbued Silkweave Shade"] = {
186106,
186107,
186108,
},
["Imbued Silkweave Flourish"] = {
186109,
186110,
186111,
},
["Imbued Silkweave Cover"] = {
186112,
186113,
186114,
},
["Imbued Silkweave Drape"] = {
186115,
186116,
186117,
},
["Plague Bomb Visual"] = {
186119,
186121,
},
["Command: Kill!"] = {
186122,
186125,
274121,
},
["Damage Tracker Aura"] = {
186133,
},
["Feltouched"] = {
186134,
217009,
236622,
},
["Voidtouched"] = {
186135,
407430,
},
["Command: Charge!"] = {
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
["Soul Purge"] = {
186158,
},
["Summon Carrion Bat"] = {
186164,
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
["Icarus Uprising"] = {
186170,
},
["Conjure Phoenix"] = {
186181,
},
["Item - Rogue T18 Assassination 2P Bonus"] = {
186182,
},
["AI Brain - AI Need - Add Need (Override Points)"] = {
186184,
},
["Demonic Sacrifice"] = {
186185,
186187,
186188,
186197,
},
["Warm Up Temple of Elune Scenario"] = {
186186,
},
["Crunching Bite"] = {
186189,
195105,
312542,
},
["Interrupting Screech"] = {
186190,
471643,
},
["Bloodletting Slash"] = {
186191,
210013,
},
["Vision Aura"] = {
186196,
186425,
188521,
188709,
191575,
191576,
},
["Glyph of Ascendance"] = {
186199,
186200,
186201,
},
["The Blades of the Fallen Prince"] = {
186202,
190435,
190789,
201217,
},
["Retrieving the Twin Blades of Frostmourne"] = {
186203,
186209,
},
["What Could It Be This Time: Conversation"] = {
186210,
},
["DEBUG - 25 Demon Points"] = {
186212,
},
["Imp Holding Gem"] = {
186213,
},
["Fel Impact"] = {
186214,
186216,
197613,
197624,
206433,
208426,
423087,
423093,
423097,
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
["Build Battleship"] = {
186222,
189659,
},
["Build Transport"] = {
186223,
},
["Build Carrier"] = {
186225,
},
["Raging Fire"] = {
186227,
186237,
258785,
260873,
},
["Hyper Charge"] = {
186229,
},
["Mod Scale 50-150%"] = {
186243,
1264218,
},
["Event: Apexis Marks"] = {
186255,
},
["Dark Bonding"] = {
186262,
186273,
},
["Aspect of the Turtle"] = {
186265,
210761,
437461,
},
["Fel Drill Beam"] = {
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
["Rapid-Fire"] = {
186276,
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
["Aspect of the Eagle"] = {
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
["Grumpy"] = {
186299,
},
["Flurry of Feathers"] = {
186301,
186303,
186306,
186307,
186308,
286315,
286316,
286317,
286319,
286320,
311812,
311813,
311814,
311815,
311816,
},
["Rotting Bite"] = {
186302,
228571,
260138,
277037,
},
["Infernal Direwolf"] = {
186305,
},
["See Tiffany Cartier Working"] = {
186311,
},
["Apexis Mark of Redemption"] = {
186312,
189899,
},
["Testcast Felfire"] = {
186315,
186317,
},
["Arena Grand Master"] = {
186318,
},
["Grovewalker"] = {
186320,
},
["Champion's Fortitude"] = {
186323,
},
["Touch of Nature"] = {
186324,
186329,
186330,
186331,
},
["Champion's Diligence"] = {
186325,
},
["Brackish Bolt"] = {
186327,
228373,
228868,
257063,
272016,
278433,
356843,
},
["Botanist Darkgrove Despawn FX"] = {
186328,
},
["Furious Screech"] = {
186332,
311810,
},
["Void Surge"] = {
186333,
250801,
250802,
250803,
250804,
404152,
404154,
404231,
410644,
410710,
438625,
438629,
438633,
438634,
438636,
438637,
438638,
438639,
438641,
438643,
438644,
438645,
438646,
438688,
438689,
438690,
438691,
438692,
438693,
438694,
438695,
438697,
438698,
438700,
438701,
450077,
450078,
450079,
450080,
450081,
465438,
465439,
465440,
1221889,
1243637,
1243641,
},
["Honored Champion"] = {
186334,
},
["Summon Lyndras"] = {
186335,
186359,
186392,
186405,
},
["Generic - Instakill Self"] = {
186336,
},
["Unholy Spirit"] = {
186337,
},
["Ashran Mine Event Turnin Spell"] = {
186340,
},
["Event - Enter Combat with Gorefiend"] = {
186341,
189903,
},
["Rusty Cutlass"] = {
186343,
},
["Tidal Smash"] = {
186344,
286992,
286994,
388540,
455277,
464761,
471181,
},
["Anchor's Chain"] = {
186346,
},
["Wrath of Gul'dan"] = {
186348,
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
["Fel Grasp"] = {
186357,
},
["Cosmetic Explosion 03"] = {
186361,
},
["Sweeping Blade"] = {
186365,
},
["Prayer's Reprise"] = {
186367,
},
["Mark of Shifting"] = {
186370,
186372,
224392,
},
["AI Brain - AI Advert - Add Advertisement (Override Points)"] = {
186373,
},
["AI Brain - AI Advert - Remove Advertisement (Override Points)"] = {
186375,
},
["Item - Priest T18 Holy 4P Bonus"] = {
186378,
},
["Summoner Encounter Grid Fill"] = {
186379,
},
["Lethargic Toxin"] = {
186380,
196058,
},
["Numbing Toxin"] = {
186381,
196060,
275081,
},
["Restore the Balance"] = {
186385,
},
["Bursting Shot"] = {
186387,
205439,
224729,
238559,
250205,
250206,
250207,
256707,
},
["Silkweave Satchel"] = {
186388,
186390,
186391,
},
["Blades of the Fallen Prince"] = {
186389,
192436,
192437,
197962,
},
["Blooms of G'Hanir"] = {
186393,
},
["Fel Pentagram Beam"] = {
186394,
},
["Persistence"] = {
186396,
395134,
1251406,
1251407,
},
["Cosmetic - SitGround (Breakable)"] = {
186399,
},
["Sign of Apexis"] = {
186400,
},
["Sign of the Skirmisher"] = {
186401,
},
["Seeds of Life"] = {
186402,
},
["Sign of Battle"] = {
186403,
},
["Sign of the Emissary"] = {
186404,
225788,
415451,
},
["Sign of the Critter"] = {
186406,
},
["Wrath of Gul'dan Visual"] = {
186408,
},
["Severing Blow"] = {
186409,
},
["Immobilizing Bite"] = {
186410,
186647,
},
["Maintain Portal"] = {
186411,
},
["Warrior Fake Death Kill Credit"] = {
186412,
},
["Cosmetic - EmoteEat (Breakable)"] = {
186413,
},
["Whirling Blaze"] = {
186414,
186415,
186416,
},
["Call of the Nameless King"] = {
186417,
186418,
186419,
186420,
186421,
},
["[UNUSED]Fake Warrior Death"] = {
186422,
},
["Legion Command: Kill!"] = {
186423,
},
["Summon Argent Squire"] = {
186424,
},
["Chaotic Invulnerability"] = {
186427,
},
["Remove Shield Stack"] = {
186428,
},
["Jump Indicator"] = {
186430,
186431,
186432,
186434,
186435,
186436,
},
["Nameless Curse"] = {
186437,
},
["Cosmetic - EmoteWork (Breakable)"] = {
186438,
},
["Command Ship Cosmetic"] = {
186442,
},
["Air Phase"] = {
186443,
331409,
},
["Sickening Retch"] = {
186446,
},
["Jaina Crystal Hint Conversation"] = {
186447,
},
["Felblaze Flurry"] = {
186448,
186453,
},
["Cordana's Glaive Visual"] = {
186451,
},
["Phase Explosion"] = {
186458,
},
["Energize Visual"] = {
186465,
},
["Icky Ink"] = {
186468,
},
["Skyfire Cannon Barrage Right"] = {
186473,
},
["Summoned Creature - God-King Intro"] = {
186475,
},
["Flurry of Steel"] = {
186476,
277039,
455896,
},
["Item - Priest T18 Discipline 2P Bonus"] = {
186477,
},
["Reparation"] = {
186478,
},
["Felblind"] = {
186481,
},
["Permanent Feign Death (50 yds AoE, Stun, Untrackable, ImmunePC, ImmuneNPC)"] = {
186482,
},
["Skyfire Cannon Barrage Miss Left"] = {
186483,
},
["Cosmetic - Fel Fire"] = {
186484,
209797,
},
["Check Quest Progress"] = {
186487,
},
["Overhead Slash"] = {
186488,
247181,
277481,
277922,
320866,
320959,
320960,
320966,
1283402,
},
["Chains of Fel"] = {
186490,
186491,
186500,
186504,
},
["Item - Priest T18 Discipline 4P Bonus"] = {
186492,
},
["Glaive Thrower"] = {
186495,
},
["Tracking Quest - Complete Quest \"God King Intro\""] = {
186498,
},
["Skyfire Cannon Barrage Left"] = {
186502,
},
["Skyfire Cannon Barrage Miss Right"] = {
186503,
},
["Detonate Payload"] = {
186513,
203706,
241984,
},
["Silkweave Set"] = {
186514,
},
["Shoulder Tackle"] = {
186516,
217030,
294337,
294339,
},
["Ballista Shot"] = {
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
1266387,
},
["Petrifying Totem"] = {
186522,
202108,
226371,
},
["Render the Draenei Crowd"] = {
186525,
},
["Explosive Doom Spike"] = {
186526,
},
["Maw of Nashal Alliance Intro"] = {
186528,
},
["Briny Swell"] = {
186529,
186531,
186536,
},
["Rickety Glider"] = {
186530,
},
["Fel Orb"] = {
186532,
189951,
208275,
226219,
245266,
},
["Petrifying Cloud"] = {
186533,
186576,
470556,
},
["Area Trigger Scale Test - MRN"] = {
186535,
},
["Fel Poisoned Blade"] = {
186541,
},
["Fel Poison"] = {
186542,
188189,
205096,
},
["Belch Flame"] = {
186545,
186883,
186887,
188101,
188103,
188888,
},
["Thisteleaf Sprite Ride Dragon"] = {
186548,
},
["Summon Yotnar - Aggramar's Vault - Yotnar Enters Vault"] = {
186550,
},
["Maintain Summon Sylvanas"] = {
186552,
},
["Soul of Mist"] = {
186553,
188271,
217140,
277040,
},
["Unearth Relic"] = {
186556,
},
["Cancel Sylvanas Summon"] = {
186557,
},
["Dread Imbual"] = {
186558,
},
["Loom Credit"] = {
186564,
},
["Vrykul Soul"] = {
186565,
186567,
186568,
},
["Take Your Knee"] = {
186566,
186804,
},
["Permanent Feign Death (Burned, Fel)"] = {
186571,
236130,
239512,
241337,
},
["Stun (Kneeling)"] = {
186573,
},
["Release Survivor"] = {
186585,
},
["The Queen's Grace Loom: Completion Conversation"] = {
186586,
},
["Fel Chains"] = {
186589,
232717,
},
["Throw Enchanted Sand"] = {
186592,
},
["Laceration"] = {
186594,
205437,
459552,
459555,
459560,
1327340,
},
["Cosmetic - Fel Chain to demon"] = {
186595,
},
["Jump To Middle"] = {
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
332431,
},
["Sundering Stone"] = {
186608,
215350,
},
["Decaying Carrion"] = {
186609,
186610,
186612,
},
["Crippling Gloom"] = {
186620,
186622,
},
["Ashran Dominance Weekly"] = {
186626,
186829,
190538,
190539,
},
["Opening the Warder Stone"] = {
186628,
},
["Drain Summoners Visual"] = {
186632,
},
["Mrrgrl!"] = {
186636,
},
["Grrlmmggr..."] = {
186637,
},
["Big Sharp Nasty Teeth"] = {
186639,
277077,
},
["Quick-Fuse Firebomb"] = {
186652,
186660,
},
["Mythic Add Timer"] = {
186659,
},
["Heart of Argus"] = {
186662,
},
["Flames of Argus"] = {
186663,
216465,
216685,
218507,
248652,
253097,
},
["Blight Infection"] = {
186665,
},
["Burning Firebomb"] = {
186666,
186667,
},
["Call For Help"] = {
186668,
292217,
325716,
364986,
},
["Carry"] = {
186669,
186677,
186678,
360356,
368497,
369324,
1303023,
1303507,
},
["Lighting Storm - Aggramar's Vault \"Quest Accepted\""] = {
186670,
},
["Fly to Felsoul Hold"] = {
186671,
186709,
227214,
227218,
},
["Put Down"] = {
186672,
285498,
285683,
285711,
290293,
356358,
426814,
},
["Test Teleport"] = {
186673,
},
["Earthshaking Crash"] = {
186674,
454875,
454889,
454891,
},
["Reactive Firebomb"] = {
186676,
186684,
},
["Reactive Leap"] = {
186680,
},
["Reactive Destruction"] = {
186681,
},
["Warglaives"] = {
186685,
195304,
},
["Greater Enfeeblement"] = {
186687,
},
["Bugbear Eating Bird"] = {
186690,
},
["Tanaan Wave Event: Summon Scene 1"] = {
186698,
},
["Clear Crystal"] = {
186703,
},
["Blessed by K'ara"] = {
186708,
},
["Plague Pack"] = {
186725,
204400,
342850,
},
["Exposed Wounds"] = {
186730,
197381,
},
["Force Tailoring"] = {
186732,
},
["Handcrafted Silkweave Robe"] = {
186738,
},
["Ashbringer's Judgment"] = {
186742,
186743,
186744,
186753,
186759,
},
["Burning Plague Cache"] = {
186745,
186746,
186747,
186748,
},
["Knockaway"] = {
186751,
186761,
186807,
186808,
},
["Elemental Empowerment"] = {
186756,
263487,
303320,
303322,
},
["Play Client-Side Scene: DH Camp Explosion"] = {
186760,
},
["Rune-Threaded Silkweave Robe"] = {
186763,
},
["Rune-Threaded Silkweave Bracers"] = {
186764,
},
["Ashran Dominance Repeatable"] = {
186765,
186830,
190540,
190541,
},
["Holloway Event Tracking Aura"] = {
186769,
},
["Pool of Souls"] = {
186770,
},
["DH Camp Explosion (Event)"] = {
186771,
},
["Demonic Influence"] = {
186772,
186774,
186891,
187696,
187783,
192174,
},
["Divine Tempest"] = {
186773,
186775,
1272324,
},
["Gorebound Spirit Cosmetics"] = {
186776,
},
["Render the Orc Crowd"] = {
186782,
},
["Withering Gaze"] = {
186783,
186785,
},
["Forcecast - Summon Hawk (Holder of Giant Eyes)"] = {
186784,
},
["Echo of the Highlord"] = {
186788,
186800,
186802,
186811,
186825,
186878,
186902,
},
["Ashran Kill Quest"] = {
186789,
186806,
190536,
190537,
},
["Basic Silkweave Robe"] = {
186799,
},
["Embroidered Silkweave Robe"] = {
186801,
},
["Handcrafted Silkweave Bag"] = {
186803,
},
["Draenor's Blessing"] = {
186809,
},
["Double Punch"] = {
186814,
324779,
324781,
351972,
351975,
},
["Target Filter Aura"] = {
186817,
},
["Soul Collection"] = {
186819,
186910,
186913,
},
["Conversation"] = {
186822,
186823,
186824,
186832,
186834,
195173,
195174,
195180,
195190,
195192,
195193,
195194,
195195,
195196,
195198,
195199,
195200,
195201,
195202,
195203,
195204,
195205,
195206,
195207,
195210,
195211,
195229,
195261,
195262,
195274,
195275,
195276,
195277,
195278,
195280,
195281,
195414,
195466,
195469,
195496,
195522,
195524,
195563,
195565,
195569,
195629,
195788,
195887,
195889,
195890,
195891,
195892,
195946,
195951,
195952,
195953,
195954,
195955,
195956,
195957,
195958,
195960,
195961,
195963,
195964,
195965,
195966,
195967,
195968,
195969,
195971,
195972,
195973,
195976,
195977,
195979,
195980,
195981,
195982,
196109,
196110,
196112,
196113,
196119,
196124,
196139,
196140,
196141,
196165,
196377,
196378,
197402,
197580,
197583,
197592,
197658,
197659,
197660,
197661,
197662,
197663,
197664,
197668,
197675,
197837,
197838,
197840,
197841,
197842,
199066,
199068,
199069,
199070,
199071,
199072,
199073,
199074,
199076,
199077,
199078,
199079,
199080,
199211,
199218,
199222,
199225,
199244,
199320,
199321,
199322,
199323,
199493,
199588,
199611,
199628,
199633,
199634,
199636,
199647,
199648,
199669,
199670,
199729,
199730,
199731,
199732,
199733,
199774,
199924,
199925,
199926,
199927,
199928,
199929,
199930,
199931,
199933,
199934,
199936,
199937,
199938,
199939,
199940,
199941,
199943,
199945,
199946,
199947,
199949,
199950,
200012,
200118,
200119,
200120,
200121,
200123,
200124,
200125,
200130,
200131,
200132,
200133,
200140,
200142,
200233,
200234,
200235,
200455,
200519,
201650,
203291,
203989,
204941,
205328,
209578,
209822,
209823,
213487,
213493,
213514,
214091,
214094,
214100,
214296,
214300,
214703,
214710,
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
223706,
223788,
223789,
223790,
223791,
223792,
223793,
223794,
223795,
223796,
223797,
223798,
223987,
224010,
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
227746,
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
254520,
254522,
254524,
254525,
254526,
254527,
254528,
254529,
254530,
254531,
255003,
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
260423,
260429,
260435,
260436,
260437,
260438,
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
267698,
267708,
267709,
267710,
267711,
267712,
267713,
267714,
267715,
267716,
267717,
267718,
267719,
267720,
267721,
267722,
267723,
267724,
267726,
267727,
267728,
267729,
267730,
267731,
267732,
267733,
267734,
267735,
267736,
267737,
267738,
267739,
267740,
267741,
267742,
267743,
267744,
267745,
267746,
267747,
267748,
267749,
267750,
267751,
267752,
267753,
267754,
267755,
267756,
267757,
267767,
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
278238,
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
281693,
281697,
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
304050,
304052,
304053,
304054,
304057,
304058,
304059,
304060,
304061,
304069,
304071,
304072,
304073,
304078,
304080,
304082,
304084,
304085,
304090,
304091,
304092,
304920,
305624,
306156,
306188,
306205,
306231,
306438,
306550,
306555,
306780,
307035,
307820,
308254,
308255,
308256,
308440,
308465,
308564,
310680,
315251,
315354,
316681,
316682,
316819,
316876,
319488,
319489,
323082,
323083,
323084,
323085,
323086,
325071,
325287,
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
363492,
391860,
391861,
396546,
433220,
435027,
435036,
435037,
435038,
435039,
435040,
435042,
435043,
435045,
435046,
435047,
435048,
435049,
435050,
435051,
435052,
435053,
435054,
435056,
435057,
435058,
435059,
435060,
435061,
435062,
435063,
435064,
435065,
435066,
435067,
435068,
435069,
435070,
435071,
435072,
435073,
435074,
435075,
435076,
435077,
435078,
435079,
454221,
455677,
1229004,
1251302,
1251431,
1251460,
1251463,
1251468,
1251469,
1251471,
1251473,
1251483,
1251484,
1251485,
1251486,
1251487,
1251488,
1251489,
1251490,
1251491,
1251492,
1264967,
1286383,
1299936,
1307000,
},
["Primal Gladiator's Felblood Gronnling"] = {
186828,
},
["Cosmetic - Fel Barrier"] = {
186831,
},
["Pry"] = {
186839,
339586,
},
["Refining Crystal"] = {
186840,
},
["Flameorb"] = {
186841,
186843,
186845,
186848,
187159,
187160,
187162,
187164,
187883,
187884,
187885,
187886,
},
["Podling Disguise"] = {
186842,
},
["Poison Line"] = {
186844,
},
["Mark Target"] = {
186849,
186851,
186852,
186858,
186860,
186867,
186868,
252103,
333543,
432171,
},
["Shellshocked"] = {
186850,
186862,
186869,
},
["Curse of Lingering Doom"] = {
186861,
},
["Subdue Demon"] = {
186870,
},
["Summon Lightning Strike"] = {
186871,
},
["Summon Frostmourne Bunny"] = {
186886,
},
["Frostmourne Transition"] = {
186888,
},
["Frostmourne Aura"] = {
186892,
},
["Bradensbrook Arrival Conversation"] = {
186894,
},
["Mighty Splash"] = {
186897,
},
["Voice of the Lich King"] = {
186904,
},
["Council Teleport"] = {
186905,
},
["Restless Haste"] = {
186907,
},
["Corrupted Soul Energy Periodic"] = {
186908,
},
["Nexus Teleport"] = {
186909,
},
["Mannoroth Teleport"] = {
186911,
},
["Dark Portal Teleport"] = {
186912,
},
["Voidburst"] = {
186914,
206965,
214425,
214426,
214486,
},
["Zip Line"] = {
186915,
191711,
363650,
363673,
363926,
377862,
378064,
},
["1% Credit"] = {
186916,
},
["Frostmourne Fragment"] = {
186921,
},
["Construct Teleport"] = {
186922,
},
["Cosmetic - Void Beam"] = {
186924,
468961,
},
["Deliver the Justice"] = {
186927,
},
["Light's Grace"] = {
186930,
216327,
216328,
249891,
250290,
295706,
},
["Test Invisibility"] = {
186933,
},
["Embrace the Light"] = {
186934,
423664,
423665,
423682,
425011,
425014,
},
["An Audience With The King"] = {
186935,
200023,
},
["Freedom of the Ashbringer"] = {
186938,
186939,
186940,
},
["Highlord's Judgment"] = {
186941,
231738,
231790,
383271,
383921,
449198,
},
["Protector of the Ashen Blade"] = {
186944,
},
["Frost Death Knight - Dalaran Aura"] = {
186946,
},
["Docks Built Kill Credit"] = {
186948,
191501,
},
["Check if Docks are Already Built"] = {
186949,
191500,
},
["Wicked Strike"] = {
186950,
186979,
186993,
187969,
188180,
190605,
},
["Nether Banish"] = {
186952,
186961,
186978,
},
["Nether Death Plane"] = {
186954,
190798,
190799,
190802,
},
["Ashildir's Grace"] = {
186962,
187785,
},
["Dreamform"] = {
186963,
189483,
},
["Aspirant's Vigor"] = {
186964,
},
["Aspirant's Wisdom"] = {
186965,
},
["P2 Transform"] = {
186966,
},
["Aspirant's Might"] = {
186972,
},
["Eyir's Judgment"] = {
186973,
},
["Item - Priest T18 Shadow 2P Bonus"] = {
186980,
},
["Item - Priest T18 Shadow 4P Bonus"] = {
186981,
},
["Communing"] = {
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
327943,
327944,
327945,
327946,
327947,
327948,
336322,
336323,
343370,
343374,
343375,
357016,
361760,
407528,
456579,
1258333,
1289336,
},
["Fel Blades"] = {
186984,
},
["Holy Might"] = {
186986,
186987,
215970,
},
["Fan of Felblades"] = {
186988,
186990,
186991,
186992,
},
["Poison Arrow Death"] = {
186989,
},
["Exclusion"] = {
186995,
},
["Thisteleaf Sprite Capture Dragon"] = {
186996,
},
["Summon Thisteleaf Capture"] = {
186997,
},
["Queue for Maw of Nashal Horde"] = {
186998,
228560,
},
["High Intensity Fog Lights"] = {
187001,
},
["Trained Shark Tank"] = {
187002,
},
["Activate Fel Portal"] = {
187003,
190306,
},
["Activate Void Portal"] = {
187006,
190307,
},
["Face Target"] = {
187007,
433280,
},
["Maintain Summon Crowley"] = {
187009,
},
["Cancel Crowley Summon"] = {
187010,
},
["Fel Portal Active"] = {
187012,
},
["Void Portal Active"] = {
187013,
},
["Nature's Force"] = {
187017,
286510,
},
["Bone Explosion"] = {
187021,
1287854,
},
["Despawn Image"] = {
187024,
},
["Earthen Smash"] = {
187032,
187035,
188160,
410219,
},
["Big Fel Add Summon Projectile"] = {
187033,
},
["Big Fel Add Summon"] = {
187036,
},
["Big Void Add Summon"] = {
187039,
},
["Big Void Add Summon Projectile"] = {
187040,
},
["Devour Life"] = {
187047,
},
["Weight of the Void"] = {
187048,
187049,
},
["Mark of the Legion"] = {
187050,
187051,
188514,
190399,
},
["Dye Fabric"] = {
187055,
187061,
},
["Amber Dye"] = {
187056,
},
["Dye Bunny Visual"] = {
187057,
187063,
},
["Silkweave Hood Lining"] = {
187058,
},
["Silkweave Hood: Outer Layer"] = {
187059,
},
["Handcrafted Silkweave Hood"] = {
187060,
},
["Brimstone-Infused Green Dye"] = {
187062,
},
["Silkweave Bracer Lining"] = {
187064,
},
["Silkweave Bracer: Outer Layer"] = {
187065,
},
["Masterwork Silkweave Bracers"] = {
187066,
},
["Get Shavings"] = {
187067,
},
["Mythic Add Mana Periodic"] = {
187070,
},
["Item - LFR T18 Cloth DPS 2P Bonus"] = {
187075,
},
["Twisted Mind"] = {
187076,
307785,
},
["Item - LFR T18 Cloth DPS 4P Bonus"] = {
187079,
},
["Teleport: Azsuna"] = {
187087,
},
["TEST Undying Salvation TEST"] = {
187088,
},
["Cleansing Aura"] = {
187089,
239814,
},
["Bladesquall Cosmetics"] = {
187097,
},
["Residual Shadows"] = {
187099,
187100,
187103,
},
["Nether Focus Destroyed"] = {
187102,
},
["Citadel Kill Credit via Player"] = {
187104,
},
["Clear Assault Base Tracking Quests"] = {
187109,
},
["Infernal Doombringer Spawn"] = {
187111,
},
["Summon Nightmare Water Elemental"] = {
187116,
},
["Cleansing Cauldrons"] = {
187118,
},
["Teleport to Thunder Totem"] = {
187119,
207954,
207955,
},
["Teleport to Thunder Totem Base"] = {
187120,
},
["Primal Energies"] = {
187122,
187123,
187130,
1223479,
1223491,
},
["Purge Dead Marsh"] = {
187125,
},
["Erect Barrier"] = {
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
["Fel Bulwark"] = {
187145,
254342,
254356,
456193,
456204,
},
["Tome of Secrets"] = {
187146,
},
["Fel Winds"] = {
187147,
193906,
193907,
193908,
193909,
193910,
216681,
},
["Artifact Class Shrine Teleport Storage Aura I"] = {
187149,
},
["Jewel of Hellfire"] = {
187150,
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
["Little Fel Add Summon"] = {
187156,
},
["Little Fel Add Summon Projectile"] = {
187157,
},
["Item - LFR T18 Mail Healer 4P Bonus"] = {
187158,
},
["Little Void Add Summon"] = {
187161,
},
["Little Void Add Summon Projectile"] = {
187163,
},
["Blood Honor"] = {
187175,
187177,
},
["Blood Honor: Heartbeat Ping"] = {
187176,
},
["Blood Honor: Fulfilled"] = {
187178,
},
["Bloody Demon"] = {
187179,
},
["Demonic Feedback"] = {
187180,
187182,
189203,
},
["Light of Argus / Rising Dawn"] = {
187184,
},
["Light of Argus"] = {
187185,
187186,
},
["Light of Argus: Faded"] = {
187187,
},
["Dead Marsh Mist"] = {
187189,
},
["Hand of Sacrifice"] = {
187190,
},
["Brutal Slash"] = {
187191,
202028,
218613,
236973,
274252,
283720,
292625,
},
["Kill Credit - Cleansing the Fountain"] = {
187192,
},
["Force Cast - \"Cleansing the Fountains\" [WIP]"] = {
187193,
},
["Crippling Slash"] = {
187194,
194584,
212755,
277479,
381519,
455865,
},
["Fel Feedback"] = {
187196,
235051,
},
["Rising Dawn"] = {
187198,
187199,
},
["Rising Dawn: Risen"] = {
187200,
},
["Summon VFX - Cleansing the Fountain"] = {
187201,
},
["Devout Protection"] = {
187202,
187215,
},
["Overwhelming Chaos"] = {
187204,
187209,
},
["Thorim's Bolt"] = {
187207,
},
["Devout Protection: Heartbeat Ping"] = {
187211,
},
["Impatient Mind"] = {
187213,
},
["Devout Protection: Oathbound"] = {
187214,
},
["Impatience"] = {
187216,
},
["Summon Nathanos Taxi 1"] = {
187217,
},
["Frostmourne Finale Aura"] = {
187222,
},
["Whale Shark Nibble"] = {
187224,
297429,
},
["Purple Mode"] = {
187225,
},
["Summon Invisible Player Vehicle"] = {
187227,
187280,
},
["Killed by Spear"] = {
187234,
300998,
301170,
304956,
},
["Lodestone"] = {
187235,
187273,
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
["Archmage's Fortitude"] = {
187247,
},
["Nether Storm"] = {
187250,
187254,
187255,
188537,
188551,
188558,
188561,
189893,
240763,
240782,
240784,
240790,
260324,
260325,
260326,
260327,
},
["Amethyst Awakening"] = {
187251,
},
["Aura of Flame"] = {
187257,
},
["Blasting Rod"] = {
187258,
},
["Aegwynn's Imperative"] = {
187264,
},
["Light from Above"] = {
187267,
187268,
},
["Felblood Fountain - Impact"] = {
187270,
},
["Wicked Strike Test"] = {
187271,
},
["Ethereal Sensitivity"] = {
187276,
},
["Summon Theryssia"] = {
187279,
},
["Aegwynn's Fury"] = {
187287,
},
["Rule of Threes"] = {
187292,
215463,
264354,
264774,
},
["Summon Oakin"] = {
187296,
},
["Jale Rivermane is Near"] = {
187298,
},
["Everywhere At Once"] = {
187301,
},
["Torrential Barrage"] = {
187304,
},
["Volatile Barrel"] = {
187308,
187309,
1232751,
},
["Crackling Energy"] = {
187310,
224549,
246224,
321752,
391281,
391282,
1221071,
},
["Arcane Purification"] = {
187313,
},
["Might of the Guardians"] = {
187318,
},
["Aegwynn's Wrath"] = {
187321,
},
["Get to High Ground - Resolve"] = {
187324,
211009,
},
["Ribbon of Light"] = {
187326,
187407,
187428,
},
["Teleport: Hellfire Citadel"] = {
187328,
},
["Teleport: Tanaan Jungle (Alliance)"] = {
187329,
},
["Teleport: Tanaan Jungle (Horde)"] = {
187330,
},
["Kaboom"] = {
187331,
187333,
424907,
},
["Zap Wraith"] = {
187334,
},
["Phantasmal Cremation"] = {
187344,
},
["Summon -  Ashildir - Quest Defeat Gatekeeper"] = {
187345,
},
["Empowered Glaive Combo"] = {
187347,
},
["Power of the Ashbringer"] = {
187348,
187350,
192716,
192717,
192718,
192719,
192720,
192721,
},
["Spirit Shroud"] = {
187349,
},
["Kick Thistleleaf Snack"] = {
187351,
},
["Signalling Cannons"] = {
187352,
187353,
187354,
},
["Mystic Image"] = {
187356,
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
["Unstable Tear"] = {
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
["Glowing Sporebat"] = {
187376,
},
["Odyn's Horn - \"Defeat the Gatekeeper:Awaken the Gatekeeper\""] = {
187378,
},
["The Invasion Begins: Quest Accept"] = {
187379,
},
["The Invasion Begins: Summon Wrath Warrior"] = {
187382,
},
["Dusty Sporewing"] = {
187383,
},
["Bloodthorn Hatchling"] = {
187384,
},
["Chaos Barrage"] = {
187385,
187394,
187412,
387984,
387985,
387986,
1230298,
},
["Summon Windgore"] = {
187387,
},
["Fire Grappling Hook"] = {
187388,
187390,
187391,
},
["Attack Structure"] = {
187389,
},
["Fel Reaver Spawn Portal"] = {
187392,
},
["Fire Bunny Effect"] = {
187397,
},
["Indestructible Bone"] = {
187399,
},
["Soul Energies"] = {
187400,
187402,
188452,
},
["Bradensbrook - Dead Falcon Conversation"] = {
187401,
},
["6.2 - Tanaan Invasion - Boat Scene - A - Play Scene Leaving"] = {
187403,
},
["Visual"] = {
187404,
200882,
292930,
306443,
306939,
306950,
306951,
331034,
341569,
341939,
341942,
341964,
345131,
345264,
345678,
347559,
349330,
350437,
353076,
354329,
354640,
354679,
354683,
354728,
354729,
354730,
359929,
361486,
361575,
361623,
369907,
369917,
369962,
369963,
369978,
370269,
370331,
370446,
370569,
370869,
371101,
371291,
371734,
371933,
372000,
373591,
376874,
377054,
377055,
377059,
382611,
384198,
384378,
384403,
384674,
384675,
384678,
384680,
385038,
385044,
385045,
385133,
385138,
385140,
385144,
385146,
385148,
385155,
385160,
385163,
385164,
385198,
385199,
385200,
385202,
385203,
385204,
385205,
385206,
385208,
385209,
385246,
385247,
385248,
385249,
385250,
385251,
385252,
385254,
385255,
385257,
393888,
393890,
393906,
393918,
393929,
393932,
393934,
393936,
397366,
403244,
403245,
403246,
403247,
403248,
403249,
403250,
403251,
404995,
405008,
405009,
405010,
405011,
405012,
405013,
405014,
405909,
420620,
425969,
425971,
425972,
425975,
425977,
425978,
425982,
425983,
436657,
443004,
448990,
453931,
453935,
454220,
454282,
454288,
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
1219737,
1238039,
1238041,
1238043,
1238044,
1238083,
1238172,
1238854,
1239096,
1240234,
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
1286823,
1291361,
1291778,
1294468,
1294475,
1300789,
1300798,
1302773,
1302827,
1302832,
1302837,
1302864,
1302877,
1302883,
1302886,
1302896,
1302973,
1303045,
1304388,
1305911,
1306016,
1306019,
1306020,
1306021,
1306023,
1306026,
1306047,
1306051,
1306053,
1306054,
1306057,
1306971,
1307028,
1307031,
1307033,
1307200,
1307201,
1307203,
1307206,
1307214,
1307215,
1307216,
1307218,
1307270,
1307512,
1307513,
1307584,
1308354,
1308617,
1308618,
1308619,
1308622,
1308623,
1308626,
1308628,
1308629,
1308942,
1308943,
1308994,
1308996,
1308997,
1308999,
1309004,
1309019,
1309731,
1309732,
1309733,
1309735,
1309751,
1309778,
1309779,
1309780,
1309781,
1309783,
1310207,
1312207,
1312218,
1316858,
1316860,
1316861,
1316862,
1316863,
1316924,
1316925,
1316929,
1316930,
1317182,
},
["Summon Dargrul"] = {
187405,
},
["The Call of Icecrown"] = {
187409,
},
["Hulking Leap"] = {
187411,
187414,
},
["Begin Tanaan Invasion 2"] = {
187413,
},
["Reaver Impact"] = {
187420,
187421,
},
["Wraith Zapper"] = {
187422,
},
["Gryphon Melt"] = {
187423,
187424,
},
["Dog Fight"] = {
187425,
},
["Corrupt Power"] = {
187427,
},
["Horn of Hrydshal"] = {
187429,
},
["Item - LFR T18 Cloth Healer 4P Bonus"] = {
187430,
},
["Thistleleaf Surge"] = {
187432,
},
["Item - LFR T18 Leather Caster DPS 4P Bonus"] = {
187435,
},
["Fel Chaos"] = {
187436,
},
["Throw Nightmare Bomb Aura"] = {
187437,
},
["Reverse Cast Summon Nyandra"] = {
187438,
},
["Image of Aegwynn"] = {
187443,
},
["Artifact Power Slotted"] = {
187446,
187447,
191787,
191790,
},
["Skull of the Mad Chief"] = {
187451,
},
["Echoes of Aegwynn"] = {
187452,
},
["Supreme Doom"] = {
187466,
187471,
},
["Summon Drago Blackstone"] = {
187467,
},
["Executioner Portal"] = {
187478,
},
["6.2 - Tanaan Invasion - Boat Scene - H - Play Scene"] = {
187479,
},
["Soul Portal"] = {
187480,
241646,
},
["Lose Soul"] = {
187481,
},
["Skull Shatter"] = {
187486,
},
["Kick Mushroom"] = {
187487,
},
["Covered in Spores"] = {
187488,
},
["Mighty Burnished Essence"] = {
187489,
},
["Mighty Steelforged Essence"] = {
187490,
},
["Mighty Truesteel Essence"] = {
187491,
},
["Mighty Hexweave Essence"] = {
187492,
},
["Mighty Taladite Amplifier"] = {
187493,
},
["Mighty Weapon Crystal"] = {
187494,
},
["Mighty Ensorcelled Tarot"] = {
187495,
},
["Advanced Muzzlesprocket"] = {
187496,
},
["Bi-Directional Fizzle Reducer"] = {
187497,
},
["Charged Arc"] = {
187510,
},
["XP"] = {
187511,
187512,
},
["Savage Burnished Essence"] = {
187513,
},
["Savage Steelforged Essence"] = {
187514,
},
["Savage Truesteel Essence"] = {
187515,
},
["Savage Hexweave Essence"] = {
187516,
},
["Savage Taladite Amplifier"] = {
187517,
},
["Savage Weapon Crystal"] = {
187518,
},
["Savage Ensorcelled Tarot"] = {
187519,
},
["Taladite Firing Pin"] = {
187520,
},
["Infrablue-Blocker Lenses"] = {
187521,
},
["Discovery"] = {
187531,
256799,
256800,
317965,
317966,
317967,
317968,
317969,
317970,
317973,
317974,
317975,
318013,
318014,
318039,
318040,
319244,
319246,
319247,
},
["Corrupted Nest Guardian"] = {
187532,
},
["Vehicle and Rider Share Health"] = {
187533,
},
["6.2 Pet Battles - Pet Supplies (Fel-Touched)"] = {
187534,
},
["Mechanical Squirrel Form"] = {
187542,
},
["Planting Explosives"] = {
187547,
261765,
273176,
273177,
},
["Next Victim"] = {
187549,
187739,
188013,
188014,
},
["Periwinkle Calf"] = {
187555,
},
["Defiant"] = {
187556,
354055,
},
["Black Hole Beam Visual"] = {
187557,
},
["Rescue"] = {
187558,
188842,
190238,
200385,
210250,
239447,
252077,
268296,
272477,
272883,
273186,
273712,
286773,
308075,
308076,
321938,
328166,
355169,
367294,
370409,
370412,
370665,
370666,
370667,
374286,
383420,
383739,
397277,
411226,
420217,
425654,
455967,
1237051,
1257553,
},
["Nightmare Blast"] = {
187565,
203147,
203151,
203153,
213162,
214711,
277588,
},
["Restore Stability"] = {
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
["Fel-Touched Battle-Training Stone"] = {
187567,
},
["Collect Sample Aura"] = {
187597,
187662,
},
["Item - LFR T18 Leather Healer 4P Bonus"] = {
187604,
},
["Maalus"] = {
187605,
187615,
187620,
187623,
187626,
187806,
},
["Nithramus"] = {
187607,
187611,
187616,
187625,
},
["Thorasus"] = {
187608,
187614,
187619,
187624,
},
["Sanctus"] = {
187609,
187613,
187617,
187720,
187808,
},
["Etheralus"] = {
187610,
187612,
187618,
187805,
187807,
},
["Playing the Totem Game"] = {
187627,
},
["Totemic Influence"] = {
187628,
},
["Felshot"] = {
187630,
},
["Felfire Maw"] = {
187631,
},
["Explosive Doom"] = {
187632,
},
["Immaculate Critical Strike Taladite"] = {
187634,
187750,
},
["Immaculate Haste Taladite"] = {
187635,
187637,
187754,
187756,
},
["Immaculate Mastery Taladite"] = {
187636,
187755,
},
["Immaculate Versatility Taladite"] = {
187639,
},
["Immaculate Stamina Taladite"] = {
187640,
187757,
},
["Illusion Creation"] = {
187643,
187644,
187669,
187670,
187672,
187674,
},
["Bloodletting Pounce"] = {
187645,
187647,
},
["Fel Mending"] = {
187649,
},
["Felblaze Cleave"] = {
187653,
},
["Ignite Felblade"] = {
187656,
187661,
233563,
},
["Bomb Collected Credit"] = {
187657,
},
["Empowered Explosive Rune"] = {
187658,
},
["Apexis Crystal Credit"] = {
187666,
},
["Fire Focus"] = {
187673,
},
["The Perfect Blossom"] = {
187676,
},
["Aegwynn's Ascendance"] = {
187677,
187680,
210847,
},
["Summon Gemcutter Construct"] = {
187679,
},
["Fel Petal"] = {
187681,
},
["Felflame Crate"] = {
187682,
187683,
187692,
187721,
187722,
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
["Uncontrolled Radiance"] = {
187694,
},
["Uncontrolled Power"] = {
187701,
},
["Muzzle"] = {
187707,
282220,
},
["Carve"] = {
187708,
197924,
205435,
220913,
231006,
270544,
272502,
277483,
285681,
315910,
315913,
321334,
},
["NLC Fight Pacing Tester"] = {
187712,
},
["Harpies' Curse"] = {
187713,
},
["Feverful Thirst"] = {
187715,
},
["DH_Template_WeaponAndGlobal"] = {
187723,
},
["Allure"] = {
187726,
},
["Summon Valkyra"] = {
187735,
},
["Sylvanas Talk 02"] = {
187736,
},
["Binding Eyir"] = {
187740,
},
["Chaotic Flame"] = {
187741,
187773,
},
["Summon Dark Val'kyr"] = {
187746,
187747,
},
["Brazier of Awakening"] = {
187748,
187759,
187761,
},
["Trash Event Visual"] = {
187752,
},
["Trash Event Stalker Grow"] = {
187758,
},
["Knocked"] = {
187762,
},
["Shadow Channeling 2"] = {
187764,
},
["Drop Candle"] = {
187765,
},
["Nightmarish Visions"] = {
187767,
218533,
218534,
218543,
218546,
},
["Summon Vrykul Ghost"] = {
187771,
},
["I am a Thunderlord Spear"] = {
187772,
},
["A Hunter at Heart: Quest Complete"] = {
187774,
},
["Torment Missile"] = {
187775,
352632,
353045,
},
["Reawaken"] = {
187777,
212051,
},
["Item - LFR T18 Mail Caster 4P Bonus"] = {
187778,
},
["_JKL Guardian Death Bug"] = {
187779,
},
["Aspirant's Conviction"] = {
187780,
},
["Summon Spear Vehicle"] = {
187781,
},
["Cancel Aura - Area Trigger Cosmetics"] = {
187784,
},
["Neutral to Kurenai"] = {
187786,
},
["Garrison: Shipyard, Level 2"] = {
187787,
},
["Garrison: Shipyard, Level 3"] = {
187788,
},
["Frostfire Nova"] = {
187789,
},
["Jail Beam"] = {
187790,
187796,
},
["Holding a Spear"] = {
187792,
205449,
},
["Unfreeze Catapults"] = {
187794,
},
["Event - Start Amulet Fight"] = {
187795,
},
["Event - End Amulet Fight"] = {
187799,
},
["Jump to Prot Scenario"] = {
187803,
191216,
},
["Chosen Visual"] = {
187804,
225330,
},
["Raging Charge"] = {
187814,
187815,
},
["Curling Chain Cord"] = {
187817,
},
["Tighten Chain"] = {
187818,
},
["Break Moonwell Pot"] = {
187820,
},
["Scene: Demon Scout at Tomb"] = {
187822,
187823,
},
["Truce"] = {
187825,
},
["Ashildir's Blessing"] = {
187826,
},
["Summon Ashildir"] = {
187829,
187830,
187831,
187832,
187858,
192298,
192470,
},
["Xhul'horac Spawn Visual"] = {
187836,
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
["Crash Lightning"] = {
187874,
187878,
193730,
195592,
217856,
333964,
420301,
451456,
1252415,
1252433,
},
["Item - Druid T18 Balance 2P Bonus"] = {
187875,
},
["Item - Druid T18 Balance 4P Bonus"] = {
187877,
},
["Void Glare"] = {
187879,
310390,
310393,
310396,
310404,
310406,
1223666,
1223667,
1223671,
1223715,
},
["Shadow Beam Cosmetic 2"] = {
187882,
},
["Dazzling Bolt"] = {
187892,
432989,
},
["Frozen Wake"] = {
187894,
201142,
},
["Catastrophic Collapse"] = {
187896,
187897,
337336,
337337,
},
["Dazzling Rod"] = {
187935,
188095,
},
["Vault Phase Prereq"] = {
187962,
},
["Befoul"] = {
187964,
},
["Cosmetic Shoot"] = {
187966,
},
["Crazed Monstrosity"] = {
187970,
187981,
},
["Kill Credit: Spiritwalker Ebonhorn"] = {
187971,
},
["Dazzled"] = {
187973,
187982,
321192,
364863,
401905,
403202,
1271299,
},
["Dazzling Rod Score"] = {
187974,
},
["Ready to Forge Credit"] = {
187977,
},
["Seek the Fragments - Abandon Cleanup"] = {
187978,
},
["Dazzling Rod Size"] = {
187980,
},
["Charged Lodestone"] = {
187985,
187987,
187988,
280633,
280634,
404669,
},
["Destroyer Portal"] = {
187993,
},
["Destroy Candle"] = {
188001,
},
["Brutal Shout"] = {
188004,
188012,
},
["Nightmare Candle Aura"] = {
188005,
},
["Arcane Rebound"] = {
188006,
196028,
210817,
1223800,
1223801,
},
["Summon Nathanos Taxi 4"] = {
188007,
},
["Runewarden's Blast"] = {
188009,
},
["Ancient Healing Potion"] = {
188016,
188297,
188299,
188300,
},
["Ancient Mana Potion"] = {
188017,
188301,
188302,
188303,
},
["Ancient Rejuvenation Potion"] = {
188018,
188304,
188305,
188306,
},
["Draught of Raw Magic"] = {
188019,
188151,
188152,
188153,
188155,
188178,
188227,
188307,
188308,
188309,
188854,
188856,
},
["Sylvan Elixir"] = {
188020,
188310,
188311,
188312,
},
["Avalanche Elixir"] = {
188021,
188313,
188314,
188315,
188414,
188416,
},
["Icecrown - Mograine Ping"] = {
188022,
},
["Skystep Potion"] = {
188024,
188319,
188320,
188321,
},
["Cosmetic - Demon Cart"] = {
188025,
},
["Infernal Alchemist Stone"] = {
188026,
188322,
188323,
188324,
237235,
},
["Potion of Deadly Grace"] = {
188027,
188325,
188326,
188327,
208646,
208653,
},
["Potion of the Old War"] = {
188028,
188328,
188329,
188330,
233150,
},
["Unbending Potion"] = {
188029,
188331,
188332,
188333,
},
["Leytorrent Potion"] = {
188030,
188334,
188335,
188336,
},
["Flask of the Whispered Pact"] = {
188031,
188337,
188338,
188339,
},
["Cosmetic Dressing - Havi"] = {
188032,
},
["Flask of the Seventh Demon"] = {
188033,
188340,
188341,
188342,
},
["Flask of the Countless Armies"] = {
188034,
188343,
188344,
188345,
},
["Flask of Ten Thousand Scars"] = {
188035,
188346,
188347,
188348,
},
["Spirit Cauldron"] = {
188036,
188115,
188349,
188350,
188351,
},
["Summon Taldath"] = {
188037,
189977,
},
["Starshine"] = {
188038,
},
["Putrid Jar"] = {
188039,
188040,
223799,
},
["Underlight Blessing"] = {
188042,
188051,
201948,
},
["Soaked In Moonwater"] = {
188044,
},
["Fey Missile"] = {
188046,
},
["Dragon Takedown"] = {
188047,
},
["Demon Interrogation: Master Aura"] = {
188049,
},
["Summon Spikes Scene"] = {
188050,
},
["Send Trial Start Event"] = {
188052,
},
["Generic Quest Zone-Specific 23 Invisibility"] = {
188055,
},
["Searing Lash"] = {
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
["Chaos Storm Allowed"] = {
188062,
},
["Complete Trial"] = {
188064,
},
["Drenched In Moonwater"] = {
188066,
},
["Taking the Armaments"] = {
188067,
188068,
188074,
},
["Orb of Destruction Visual"] = {
188069,
},
["Fel Destruction"] = {
188072,
204452,
204453,
204876,
204878,
220501,
},
["Dimensional Outburst"] = {
188073,
},
["Harvest Marrow"] = {
188077,
},
["Grasping Hand"] = {
188078,
188082,
188088,
229022,
229023,
236751,
},
["Fey Moonwing"] = {
188083,
},
["Left Shark"] = {
188084,
188094,
188096,
},
["Hellweaving"] = {
188085,
188087,
},
["Faerie Blessing"] = {
188086,
},
["Deadly Grace"] = {
188091,
},
["Empowered Fel Strike"] = {
188092,
418464,
},
["Shield Leap Impact"] = {
188093,
},
["Shield Leap"] = {
188097,
188098,
},
["Fatal Wounds"] = {
188099,
287672,
},
["Spawn - Nature Explosion"] = {
188102,
},
["Localized Explosion"] = {
188104,
188106,
},
["Cosmetic - Wyrmtongue Pack Visual"] = {
188107,
},
["Unholy Forge"] = {
188108,
},
["Dimensional Weirding"] = {
188109,
},
["Ravencrest Cemetery"] = {
188110,
},
["Send Demon Boss Spawn Shout Event"] = {
188111,
},
["Spirit Flask"] = {
188116,
},
["Tyrande Whisperwind"] = {
188117,
},
["Demon Interrogation: Result 1"] = {
188118,
},
["Demon Interrogation: Result 2"] = {
188119,
},
["Demon Interrogation: Result 3"] = {
188120,
},
["End Scene"] = {
188121,
239198,
239200,
239497,
239498,
239499,
240181,
},
["Demon Interrogation: Result 4"] = {
188122,
},
["Build"] = {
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
190713,
191189,
191190,
191191,
191942,
191981,
410293,
},
["Flames of the Fallen"] = {
188154,
188161,
188167,
188170,
188171,
},
["Searing Lash Blocked"] = {
188157,
},
["Mule Kick"] = {
188165,
188166,
},
["Sudden Ember"] = {
188168,
},
["Razor Shards"] = {
188169,
188207,
197920,
209718,
},
["Personal Spotlight"] = {
188172,
},
["Bleeding Dreadlord Interact"] = {
188174,
},
["Personal Spot Light"] = {
188175,
},
["Dominate Will"] = {
188177,
},
["Tempest Bar"] = {
188179,
},
["Shadow Step"] = {
188181,
188185,
205094,
205095,
254993,
},
["Sylvanas Talk 03"] = {
188184,
},
["Tempest Controller Decreasing"] = {
188186,
},
["Tempest Power Decrease"] = {
188187,
},
["Tempest Power Increase"] = {
188188,
},
["Item - Hunter T18 Marksmanship 2P Bonus"] = {
188190,
},
["Item - Hunter T18 Marksmanship 4P Bonus"] = {
188191,
},
["Clue 3"] = {
188193,
228939,
},
["Cave Mushroom Chair"] = {
188194,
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
["Harvested Marrow"] = {
188209,
},
["Fel Cauterize"] = {
188213,
},
["Storm Shock"] = {
188214,
381530,
396206,
1246210,
1262602,
1278253,
},
["Jaina Proudmoore"] = {
188217,
283992,
},
["Marrow Toss"] = {
188218,
188219,
},
["Throw Explosive Crate"] = {
188221,
},
["_JKL Mushroom Test"] = {
188222,
},
["Explosive Crate Impact"] = {
188223,
},
["Fel Lava Beam"] = {
188225,
205118,
},
["A Tiny Viking Helmet"] = {
188226,
},
["Ironbeard's Hat"] = {
188228,
},
["A Tiny Ninja Shroud"] = {
188230,
},
["Fel Residue"] = {
188231,
221676,
221680,
1214079,
},
["Sword of Truth"] = {
188232,
188233,
188377,
},
["Mild Spotlight"] = {
188234,
},
["Mod Scale 125%"] = {
188236,
},
["Fel Beam Channel"] = {
188237,
},
["A Tiny Plated Helm"] = {
188239,
},
["A Tiny Pirate Hat"] = {
188241,
},
["Launch The Warglaives of Kil'Jaeden Scenario"] = {
188242,
},
["Diablo Cheer"] = {
188243,
},
["Hellfire Destruction"] = {
188248,
},
["Follower: Altruis the Sufferer"] = {
188249,
},
["Ammo Reserves"] = {
188250,
},
["Automated Sky Scanner"] = {
188251,
},
["Extra Quarters"] = {
188253,
},
["Felsmoke Launcher"] = {
188254,
},
["Food Storage Bay"] = {
188255,
},
["Ghostly Spyglass"] = {
188256,
},
["Gyroscopic Internal Stabilizer"] = {
188257,
},
["Ice Cutter"] = {
188258,
377105,
},
["Nitro Fuel Tanks"] = {
188259,
},
["Q-43 Noisemaker Mines"] = {
188260,
},
["Salty Crew"] = {
188261,
},
["Sonic Amplification Field"] = {
188262,
},
["True Iron Rudder"] = {
188263,
},
["Tuskarr Fishing Net"] = {
188264,
},
["Unsinkable"] = {
188265,
},
["Wreckage Recovery Module"] = {
188266,
},
["Charging Strike"] = {
188269,
},
["Bitter Screech"] = {
188270,
},
["USed for Fel Rangari Anaara so She Doesn't Re-sTealth"] = {
188274,
},
["Spectral Shot"] = {
188279,
},
["Sylvanas Windrunner"] = {
188280,
},
["Priestess Heal"] = {
188285,
1307233,
},
["Prince Arthas Menethil"] = {
188289,
},
["Ethereal Thrust"] = {
188291,
},
["Reinforced Firebomb"] = {
188293,
188294,
},
["Dead Marsh Spout"] = {
188295,
},
["Call Windgore"] = {
188296,
},
["Skaggldrynk"] = {
188316,
188317,
188318,
},
["Rotwood Beam"] = {
188354,
},
["[UNUSED]Dark Revelations: Summon Stellagosa Ride"] = {
188357,
},
["Fel Cauterize Target"] = {
188359,
},
["Shadow Aura"] = {
188360,
351470,
},
["Create Shipment - Shipyard - Transport - Both - Tutorial"] = {
188361,
},
["Dismiss"] = {
188362,
223766,
223815,
223868,
235317,
},
["Shhhhhh..."] = {
188363,
},
["Slag Trap"] = {
188364,
188367,
188373,
188376,
},
["Shadow Fire"] = {
188366,
},
["Tempest Energize"] = {
188372,
},
["Durotan Speaks"] = {
188374,
},
["Tempest Controller Increasing"] = {
188379,
},
["Aura of Truth"] = {
188381,
},
["Maladaar Speaks"] = {
188382,
},
["Pool of Truth"] = {
188383,
},
["Summon Altruis the Sufferer"] = {
188388,
188415,
222927,
},
["Summon Nethrandamus"] = {
188392,
188420,
188459,
188525,
188707,
188717,
188824,
},
["Deranged Rampage"] = {
188394,
188396,
188399,
},
["Felflame Campfire"] = {
188401,
188409,
},
["Storm Breath"] = {
188404,
192959,
192961,
192984,
192992,
192993,
212513,
212852,
213058,
231009,
237913,
311163,
311168,
311173,
371951,
376134,
391726,
391727,
392701,
394988,
394993,
},
["Launch The Blades of the Fallen Prince Scenario"] = {
188406,
},
["Taunt Shieldmaiden"] = {
188407,
},
["Summon Ravencrest Hologram"] = {
188412,
},
["Mount Assault Gryphon"] = {
188417,
},
["Summon Altruis"] = {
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
["Chest of Hellfire"] = {
188421,
},
["Gloves of Hellfire"] = {
188422,
},
["Helm of Hellfire"] = {
188423,
},
["Legs of Hellfire"] = {
188425,
},
["Shoulders of Hellfire"] = {
188426,
},
["Badge of Hellfire"] = {
188427,
},
["Release Eagle"] = {
188432,
},
["Shadow Vortex Hole"] = {
188433,
},
["Trapped Eagle"] = {
188434,
},
["Allari the Souleater: Scythe of Souls Beam"] = {
188437,
},
["Reality Ripple"] = {
188441,
},
["Drink With Rifle"] = {
188442,
},
["Massive Pincer"] = {
188446,
},
["Kick Carp"] = {
188447,
196798,
296563,
},
["Blazing Fel Touch"] = {
188448,
188450,
},
["Inferno Blast"] = {
188449,
202661,
215354,
394426,
438447,
},
["Nether Controller"] = {
188451,
},
["Fluttering Distraction"] = {
188453,
275769,
340674,
},
["WoW's 11th Anniversary"] = {
188454,
},
["Thorny Carapace"] = {
188456,
},
["Fragment Death"] = {
188457,
},
["Free Prisoner 3"] = {
188463,
},
["Creature: Epic Flight Form (NE)"] = {
188464,
235571,
},
["Bug Sprayer"] = {
188465,
188466,
190419,
190420,
204484,
},
["Power of the Blood Moon"] = {
188467,
},
["Nether Control Ping"] = {
188468,
},
["Thornstorm"] = {
188470,
188471,
},
["Play Client-Side Scene: 7.0 Camera Test"] = {
188473,
189230,
},
["Fel Infection"] = {
188479,
188482,
188483,
},
["Summon Enemy Grubs"] = {
188481,
188487,
190421,
},
["Fel Sickness"] = {
188484,
},
["Fel Channelling"] = {
188485,
195898,
232325,
232501,
233324,
237587,
},
["Heavy Felblast"] = {
188488,
},
["Chant of Fury"] = {
188489,
188491,
389275,
389276,
},
["Rancid Maw"] = {
188492,
188493,
188494,
205549,
205609,
215404,
215405,
},
["Summon Invasion Bat Taxi"] = {
188497,
188540,
},
["Spectral Sight"] = {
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
1251707,
1268900,
},
["Summon Allari"] = {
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
["Fel Boar"] = {
188507,
},
["Dispel Jarod Summon Aura"] = {
188509,
232600,
},
["Graggra Smash"] = {
188510,
188511,
188516,
},
["Explosive Blight"] = {
188515,
188574,
},
["Fel Sludge"] = {
188517,
188520,
234619,
},
["Chilling Glare"] = {
188519,
},
["Earthquake Totem Passive"] = {
188524,
},
["Summon Illidari"] = {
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
["NPC Smasher"] = {
188549,
},
["Cosmetic - Fel Fire Channel Omni [Allow While Invisible]"] = {
188553,
},
["Eredar Summoner: Fel Channel Omni"] = {
188560,
},
["Soul Prison"] = {
188567,
188568,
188573,
188609,
188873,
193125,
193166,
241207,
241208,
},
["Black Rook Micro Boss Health Dummy 01"] = {
188569,
},
["Capsize!"] = {
188570,
},
["Unleashed Madness"] = {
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
["Summon Jale Rivermane"] = {
188583,
},
["Charskin"] = {
188587,
},
["Fire Elemental"] = {
188592,
198067,
263819,
},
["Zan Mannoroth Spire"] = {
188611,
},
["Target Protection"] = {
188617,
},
["Nightmare Vision Birth"] = {
188620,
},
["Vengeance Cosmetic"] = {
188621,
},
["Corrupt the Wild"] = {
188622,
},
["Velhari Cosmetic"] = {
188623,
},
["Heavy Slash"] = {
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
["Toughness"] = {
188632,
194286,
201259,
},
["Vrykul Shield Training"] = {
188635,
},
["Shatter the Bones"] = {
188639,
},
["Strength of the Earth Aspect"] = {
188647,
},
["Tempest Totem Fire Surge"] = {
188650,
188653,
},
["Rumbling Voice"] = {
188651,
},
["Fixate Periodic"] = {
188654,
},
["Find Maiev"] = {
188657,
188684,
},
["Before We're Overrun: Brood Queen Tyranna's Teleport"] = {
188658,
},
["Follower: Allari the Souleater"] = {
188659,
},
["6.2 - Tanaan Invasion - Boat Scene - Taxi"] = {
188661,
},
["Eternal Hunger"] = {
188666,
203462,
208985,
216758,
270212,
270361,
337381,
1268903,
},
["Tormenting Swipe"] = {
188671,
205595,
224649,
},
["Reflective Plating"] = {
188672,
203234,
},
["Nightmare Torment"] = {
188673,
189958,
189960,
189966,
189967,
189975,
226227,
},
["Wildswater"] = {
188674,
},
["Elemental Distillate"] = {
188676,
},
["Generic - 1s Fade In"] = {
188678,
},
["Unstoppable Tenacity"] = {
188692,
},
["Apocalyptic Felburst"] = {
188693,
188703,
190651,
},
["Eye On the Prize: Doomguard Eradicator's Soul"] = {
188695,
},
["Bat Musk"] = {
188696,
},
["Deathly Shadows"] = {
188700,
340092,
341202,
350964,
},
["Floating Tauren Papoose"] = {
188702,
},
["Summon Tanaan Herb Protector"] = {
188705,
},
["Forcecast Summon Tanaan Herb Protector"] = {
188706,
},
["Shadow Channeling 2 Large"] = {
188711,
},
["6.2 - Tanaan Invasion - Boat Scene - A - Play Scene Arriving"] = {
188712,
},
["Blackfuse Bodyguard"] = {
188713,
188716,
},
["Summon Addie"] = {
188720,
194936,
194964,
194977,
},
["Addie Is Near"] = {
188723,
194937,
194963,
194978,
},
["Summoning Imp"] = {
188728,
188803,
188804,
188805,
188806,
188807,
188808,
188809,
188810,
188811,
188812,
},
["Carp"] = {
188729,
188740,
281597,
304618,
},
["Reckless Rockets"] = {
188732,
188733,
460587,
},
["Mechasuit"] = {
188739,
},
["Treasures of Highmountain"] = {
188741,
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
["Mad Bombs"] = {
188747,
188765,
},
["Carp Area Check"] = {
188748,
262756,
},
["Cosmetic - Citadel Explosion Missiles"] = {
188751,
},
["Distilled Essence of Zanzil"] = {
188755,
188756,
},
["Cosmetic - Structure Explosion Nova"] = {
188760,
},
["Willbreaker"] = {
188763,
237585,
253624,
322823,
323024,
323026,
1264367,
1296733,
},
["Blooded Tracker"] = {
188767,
},
["Tempest Lightning Bolt"] = {
188768,
},
["Candle Taker"] = {
188769,
},
["Tanaan Bonus"] = {
188772,
},
["Sunken Lob-omb"] = {
188773,
188777,
},
["Might of the Vrykul"] = {
188778,
188783,
189041,
189046,
},
["Premonition"] = {
188779,
428924,
443056,
450796,
},
["Eyir Visual Effect"] = {
188780,
},
["P4 Skybox"] = {
188781,
},
["Summon Gargoyle Pursuers"] = {
188785,
188786,
},
["Picking Up"] = {
188791,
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
386974,
387177,
387435,
387794,
388711,
405056,
405471,
405911,
405947,
411996,
468174,
1299250,
},
["Cancel Night Haunter Marks"] = {
188797,
188798,
},
["Force Alchemy"] = {
188799,
},
["Wild Transmutation"] = {
188800,
188801,
188802,
224505,
224506,
},
["Syndrelle's Vision"] = {
188817,
},
["Shadow Manacles"] = {
188818,
237584,
253625,
},
["Summon Hunter Pet"] = {
188819,
189436,
193916,
},
["[TEMP]Inferno Peak: Fel Lava Pillar Cosmetic"] = {
188827,
},
["Treasurefinding"] = {
188830,
188843,
188844,
},
["Sadism [PH Effects]"] = {
188831,
},
["Predatory Roar"] = {
188833,
},
["Megalomania [PH Effects]"] = {
188835,
},
["Mushroom Brew Side Effects"] = {
188840,
192489,
},
["Empowering Item"] = {
188845,
189832,
189833,
},
["Masochism [PH Effects]"] = {
188846,
188848,
},
["Blood Splatter Spawn"] = {
188847,
},
["Panic [PH Effects, PH Icon]"] = {
188849,
},
["Harrowing Wail"] = {
188851,
},
["Devouring Shadows"] = {
188858,
},
["Neltharion's Lair"] = {
188860,
219727,
},
["Portal to Legion World"] = {
188861,
},
["6.2 - Tanaan Invasion - Boat Scene - H - Play Scene Leaving"] = {
188862,
},
["Ghostly Aura"] = {
188874,
227526,
230196,
236752,
1286911,
},
["Summon Theryssia: AI Cast"] = {
188877,
},
["Summon Voracious Soulstalker"] = {
188890,
188891,
},
["Blasterbolt"] = {
188892,
},
["Summon Mechano-Peep"] = {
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
["Fel Artillery"] = {
188901,
188902,
192942,
192946,
192964,
207540,
207541,
212437,
223951,
225717,
225718,
228701,
232425,
232435,
233944,
233945,
241973,
},
["Retrofit"] = {
188903,
},
["Felmouth Frenzy Bait"] = {
188904,
},
["Critter Kill Credit"] = {
188906,
},
["Dread Strike"] = {
188907,
252027,
},
["Summon Harvest Watchers"] = {
188910,
},
["Skyhorn Fire"] = {
188911,
188914,
},
["Remove Syndrelle's Vision"] = {
188915,
},
["Summon Harvest Watcher"] = {
188916,
188917,
},
["Hold Gun"] = {
188921,
188943,
},
["Teleport to Felsoul Hold"] = {
188922,
210920,
},
["Immolating Bite"] = {
188924,
},
["Torment Bolt"] = {
188927,
},
["Cauldron Catalyst"] = {
188932,
188956,
188990,
188991,
188994,
189007,
},
["CastSpellAnimTest - ShaSpellPrecastBoth - ShaSpellCastBothFront"] = {
188935,
},
["Volatile Voidstep"] = {
188939,
224179,
},
["Cosmetic - Falling Green Motes"] = {
188940,
},
["Chaos Bomb"] = {
188944,
188945,
189054,
189119,
189120,
189122,
189642,
189643,
189644,
189702,
189703,
189704,
189712,
189716,
189719,
190205,
190234,
190263,
200819,
200820,
205726,
216812,
},
["CastSpellAnimTest - ShaSpellCastBothFront"] = {
188952,
},
["Quest Shadowsong Reunion Summon Maiev"] = {
188954,
},
["Quest Shadowsong Reunion Summon Jarod"] = {
188955,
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
["Exhausted Soul"] = {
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
["Blunderbuss Blast"] = {
189011,
189021,
},
["Greymane Check"] = {
189014,
},
["Sylvanas Check"] = {
189015,
},
["Secret of the Ooze"] = {
189016,
},
["Cosmetic Main Hand"] = {
189028,
},
["Greymane Combat"] = {
189033,
},
["Ner'zhul Empower Frostmourne"] = {
189034,
},
["Barbed Cutlass"] = {
189035,
},
["Cleansed Mooncaps"] = {
189036,
},
["Stealth Trap"] = {
189039,
189050,
},
["Curse of the Desecrated"] = {
189040,
},
["Wild Gladiator's Felblood Gronnling"] = {
189043,
},
["Warmongering Gladiator's Felblood Gronnling"] = {
189044,
},
["Scene Trigger"] = {
189045,
300906,
301870,
},
["Shadowfel Phasing"] = {
189047,
},
["Greymane Death"] = {
189051,
},
["Fading Strike"] = {
189052,
},
["Shoot Greymane"] = {
189058,
190054,
},
["Scales of Earth"] = {
189059,
189064,
203559,
},
["Fellust"] = {
189061,
},
["Cry of the Forgotten"] = {
189068,
219108,
},
["Binding Darkness"] = {
189071,
189072,
189073,
},
["Gathering Vortex"] = {
189078,
},
["Smash n Bash"] = {
189079,
189282,
189284,
189788,
189791,
189793,
189798,
189801,
},
["Cold as Ice"] = {
189080,
241554,
242100,
242151,
245025,
245026,
},
["Cosmetic - Fel Cloud"] = {
189081,
},
["Blast Radius"] = {
189086,
1248016,
},
["Zephycide"] = {
189089,
},
["Ambidexterity"] = {
189092,
284135,
341542,
381822,
},
["Over-Powered"] = {
189097,
},
["Grant Invasion Points by Max Health"] = {
189103,
},
["Bitter Slash"] = {
189108,
},
["Souls"] = {
189113,
189115,
},
["Acrobatic Strike"] = {
189116,
189121,
},
["Darting Soul"] = {
189117,
},
["Teleport Warrior to Nightmare"] = {
189125,
},
["Amulet Nightmare"] = {
189126,
},
["Cosmetic - Fel Crystal Explosion"] = {
189127,
229003,
},
["Cosmetic - Fel Crystal Explosion Nova"] = {
189128,
},
["Teleport Warrior Back to Amulet"] = {
189130,
},
["Resisting"] = {
189131,
},
["Legion Power Source Active Aura"] = {
189136,
},
["Destroy Legion Structure Test"] = {
189140,
},
["Nothing but the Boots"] = {
189144,
},
["Bad to the Bone"] = {
189147,
},
["Create Detonator"] = {
189152,
},
["AI Cast: Reading"] = {
189153,
},
["Ice in Your Veins"] = {
189154,
},
["Death Wail"] = {
189157,
194684,
},
["Walls"] = {
189161,
},
["Ship Proximity Aura"] = {
189162,
},
["Dead of Winter"] = {
189164,
287250,
287254,
289959,
},
["Despawn Structure"] = {
189167,
},
["Suppressing Wind"] = {
189168,
},
["The Sound of Inevitability"] = {
189173,
},
["Fire Plague Barrel"] = {
189176,
},
["Legion Kill Bar"] = {
189177,
},
["Hold Plague Barrel"] = {
189178,
217948,
},
["Mirror Ball"] = {
189180,
204917,
},
["Arise and Serve"] = {
189181,
},
["Totem of Winds"] = {
189182,
},
["Frozen Soul"] = {
189184,
204957,
204959,
},
["Crystalline Swords"] = {
189186,
205159,
205160,
205164,
205165,
214838,
243122,
},
["Soulblade"] = {
189188,
},
["Improved Logistics"] = {
189189,
},
["See Professor Pallin Working"] = {
189191,
},
["Launch Test Faction Scenario"] = {
189195,
},
["COMING SOON!!!!"] = {
189196,
189220,
},
["Rebounding Blades"] = {
189200,
189216,
},
["Ward Beam"] = {
189204,
189206,
189299,
189645,
200975,
291291,
},
["Trade Agreement: Arakkoa Outcasts"] = {
189205,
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
["Summon Portal to Draenor"] = {
189212,
},
["Encounter Botanist TRACKING"] = {
189214,
},
["Teleport Out Cover"] = {
189221,
},
["Darkfeather Valley Phase"] = {
189224,
},
["Firebird"] = {
189227,
},
["Soul Visual"] = {
189229,
},
["Phantasmic Armor"] = {
189231,
},
["World - Cancel All Camera Effects Scene"] = {
189232,
},
["Play Client-Side Scene: 7.0 Camera Test - Zoomed-Out"] = {
189240,
},
["Crossbow Shot"] = {
189241,
194155,
},
["Havi's Horn"] = {
189244,
},
["Trap Reset"] = {
189249,
189253,
},
["Mountain Prowler"] = {
189252,
235519,
239577,
},
["Necrotic Spittle"] = {
189255,
332902,
332952,
332953,
332954,
332956,
343050,
},
["Epilogue"] = {
189256,
210742,
},
["Tortured Essence Cosmetics"] = {
189257,
},
["Sweeping Flail"] = {
189259,
189262,
},
["Cloven Soul"] = {
189260,
247444,
434424,
},
["Enter the Illidari: Ashtongue - Play Scene"] = {
189261,
},
["Massive Inhalation"] = {
189264,
},
["Corrupted Primal Obelisk"] = {
189269,
189428,
},
["Greymane's Frenzy"] = {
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
["Launch The Legacy of the Icebreaker Scenario"] = {
189274,
},
["Skyfire Going Down"] = {
189275,
},
["NPC Control Aura"] = {
189283,
},
["Infernal Debris"] = {
189285,
189286,
},
["Grind"] = {
189287,
},
["Legion Fury"] = {
189291,
},
["Prince Malchezaar"] = {
189296,
},
["Illidari Satyr"] = {
189297,
},
["Vicious Hellhound"] = {
189298,
},
["King of the Jungle"] = {
189325,
189326,
203052,
203059,
203080,
429075,
},
["Shard of Cyrukh"] = {
189357,
},
["Coalfist Gronnling"] = {
189364,
},
["Rapid Mind"] = {
189375,
},
["Medallion of the Legion"] = {
189389,
},
["Convert to Oil"] = {
189419,
},
["Convert to Conquest"] = {
189420,
190471,
},
["Summon Void Tendril"] = {
189422,
},
["[DND] Launch"] = {
189423,
},
["Empowered Massive Blast Wave"] = {
189424,
},
["Uncreation"] = {
189426,
189427,
},
["Garrison Mine Marker"] = {
189437,
},
["Sails"] = {
189438,
},
["Summon Captain's Skiff"] = {
189439,
},
["Guardsmack"] = {
189441,
},
["Saber Visual Aura"] = {
189442,
},
["Current"] = {
189443,
189458,
},
["Razor Ice"] = {
189445,
189487,
189510,
211067,
232659,
232660,
232661,
},
["Font of Dreaming"] = {
189446,
210743,
210832,
},
["Legion - Spawn from Portal"] = {
189447,
},
["Nightmare Reverberations"] = {
189448,
},
["Dreaming Clone Aborb"] = {
189449,
},
["Blowdart"] = {
189453,
246146,
},
["Toss Net"] = {
189459,
399933,
399935,
},
["Small Treasure"] = {
189461,
},
["Summon Small Treasure"] = {
189462,
189485,
},
["Within Gorefiend Playspace"] = {
189465,
},
["Turn Kick"] = {
189469,
197250,
},
["Varedis Felsoul Reveal"] = {
189475,
189501,
},
["Twisted Dreams"] = {
189479,
189625,
},
["Bristlefur Bear"] = {
189481,
201285,
},
["Summon Towering Infernal"] = {
189491,
189494,
189495,
},
["Huge Wave"] = {
189492,
},
["Will Not be Targeted by Explosive Spear"] = {
189496,
189765,
},
["Addie Speaks: Cave"] = {
189499,
},
["Ogron Smash"] = {
189500,
},
["Burning Fire"] = {
189518,
260294,
260305,
280932,
417252,
457552,
1304362,
},
["The Twinblades of the Deceiver"] = {
189523,
189524,
189525,
189916,
201010,
201012,
},
["Deceiver's Wrath"] = {
189527,
},
["Soulbane"] = {
189531,
},
["Soulsear"] = {
189532,
189946,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
