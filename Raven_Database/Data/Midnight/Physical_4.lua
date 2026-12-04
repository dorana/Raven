local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Cancel Commander Ping Aura"] = {
213296,
},
["Cook Meat"] = {
213297,
262246,
},
["Chopping"] = {
213301,
219181,
252705,
289638,
323015,
323019,
398911,
450830,
1232311,
1243821,
},
["Righteous Indignation"] = {
213304,
},
["Shifty Eyes"] = {
213305,
},
["Hearty Steak"] = {
213308,
},
["Flight to Ashamane's Fall"] = {
213310,
},
["Iadreth Ping - Escort Complete"] = {
213311,
},
["Den Mother's Roar"] = {
213312,
},
["Ping Ravenbear"] = {
213315,
},
["Fly to Ashamane's Fall"] = {
213317,
213321,
213322,
},
["Dreamgrove Hippogryph"] = {
213318,
213319,
213330,
213332,
},
["Survival Failed"] = {
213323,
},
["Detonate: Arcane Orb"] = {
213390,
},
["Fly to Dreamgrove"] = {
213335,
213336,
},
["Lockdown"] = {
213343,
259711,
296019,
302004,
355153,
},
["Corruption Horror Birth"] = {
213345,
},
["Suramar Demon Reaction Ping - Citizen"] = {
213348,
},
["Ravenbear Ritual"] = {
213351,
},
["Memory Actor Visual"] = {
213352,
},
["Ground-shaking Slam"] = {
213354,
213355,
213356,
},
["Flapping"] = {
213357,
},
["Survival Expert"] = {
213362,
},
["The Dreaming Mythic Timer"] = {
213364,
},
["Change Dance"] = {
213365,
},
["Roadhog Visual"] = {
213366,
},
["Stop Dancing"] = {
213367,
},
["Feral Druid Conversation"] = {
213368,
},
["Crane Heal"] = {
213370,
213373,
},
["Cancel Dance"] = {
213371,
},
["Dismiss Memory"] = {
213372,
},
["Memory Interact Aura Wave 1"] = {
213374,
},
["Get Over Here"] = {
213375,
},
["Thundering Shot"] = {
213379,
},
["Fail Ritual"] = {
213383,
},
["Conjure Murky Brew"] = {
213388,
},
["Scatter Traps"] = {
213396,
213401,
213402,
213406,
213412,
},
["Wandering Soul"] = {
259485,
259616,
269834,
269840,
273825,
280204,
326404,
340516,
},
["Murky Brew"] = {
213408,
},
["Demonic"] = {
213410,
321453,
},
["Naralex's Results"] = {
213419,
},
["Tentacle Bash"] = {
213420,
},
["Nesingwary Camp Reaction"] = {
213425,
},
["Sweeping Blast"] = {
213426,
360076,
360161,
360165,
360206,
360209,
367747,
},
["Artificial Damage"] = {
213428,
219655,
226829,
},
["Remove Items"] = {
213429,
},
["Gnawing Eagle"] = {
213431,
},
["Battle Worm 2 (Skyhorn)"] = {
213433,
},
["Battle Worm 1 (Rivermane)"] = {
213439,
},
["Battle Worm 3 (Stonedark)"] = {
213440,
},
["Zotstik Jump Down"] = {
213446,
},
["Imp Despawn Timer"] = {
213452,
},
["Memory Aura"] = {
213454,
1225806,
1225807,
},
["Ping Thalyssra (Scenes from a Memory)"] = {
213455,
},
["Memory Interact Aura Wave 2"] = {
213459,
},
["Memory Interact Aura Wave 3"] = {
213461,
},
["Remove Masquerade"] = {
232769,
},
["Skyhorn Strafing Run"] = {
213467,
213474,
241897,
},
["Memory Interact Aura Wave 4"] = {
213468,
},
["Chen's Defense"] = {
213471,
},
["Monkey Magic"] = {
213472,
},
["Create Diamond"] = {
213482,
},
["Web Patch"] = {
213484,
},
["Demonic Vision"] = {
213486,
},
["Destroy Demon"] = {
213488,
},
["Ravenbear Death"] = {
213489,
},
["Brew-Stache"] = {
213494,
213495,
214372,
214373,
},
["Ride Boat"] = {
213507,
258957,
262440,
287703,
287749,
287750,
},
["Cursed Crew"] = {
213522,
213523,
213530,
249930,
},
["Warbrave Healed"] = {
213524,
},
["Shatter Crewmen"] = {
213533,
},
["Drake Dead Aura"] = {
213536,
},
["Bloody Pin"] = {
213537,
},
["Quickshots"] = {
213538,
},
["Retrieve Mornath's Key"] = {
213558,
},
["Toxic Whirl"] = {
1316351,
1316352,
1316353,
1316811,
},
["Drake Dead Aura Effect (2)"] = {
213561,
},
["Kill Credit: \"Estate Jewelery: Haute Claw-ture\""] = {
213562,
},
["Kill Credit: Murloc Finale"] = {
213563,
},
["Seadog's Scuttle"] = {
213580,
213581,
213584,
213588,
213590,
},
["Screaming Blast"] = {
213582,
238590,
},
["Corruption Barrage"] = {
213585,
213586,
213591,
213592,
},
["Summon Pillar of Creation"] = {
213589,
},
["Mask"] = {
213601,
1231362,
},
["Kill Credit: Arrexis Note Found"] = {
213603,
},
["Convocation of Shadow"] = {
213637,
213639,
},
["Raise Horseman"] = {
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
["Detonate Sapling"] = {
213615,
},
["The Shrine in Peril"] = {
213616,
213675,
228497,
},
["Despawn Door"] = {
213618,
214818,
},
["Cruel Slice"] = {
213620,
},
["Ox Recruit"] = {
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
["Spiritual Cleansing"] = {
213654,
},
["Craft: Nimble Brew"] = {
213658,
289922,
},
["Last Bunny Ping"] = {
213659,
},
["Third Bunny Ping"] = {
213660,
},
["Second Bunny Ping"] = {
213661,
},
["First Bunny Ping"] = {
213662,
},
["Suffocating Webs"] = {
373027,
373048,
373085,
395306,
},
["Nimble Brew"] = {
354540,
},
["Reveal Self"] = {
213668,
213683,
214677,
},
["Teleport: Alodi's Vault"] = {
213681,
},
["Sunblind"] = {
213682,
},
["Beckoning Brood"] = {
241494,
},
["Millhouse Intro Conversation"] = {
213695,
},
["Cosmetic Arcane Lightning"] = {
213696,
},
["Wave 4 Timeout Aura"] = {
213700,
},
["Give Conjured Refreshment"] = {
213704,
225715,
225722,
},
["End Arcane Communion"] = {
213705,
},
["Kill Credit:Ly'leth Lunastre"] = {
213706,
},
["Despawn All Memories"] = {
213707,
},
["Equip Green Foam Sword"] = {
213715,
},
["Fourth Bunny Ping"] = {
213717,
},
["Fifth Bunny Ping"] = {
213718,
},
["Sixth Bunny Ping"] = {
213719,
},
["Seventh Bunny Ping"] = {
213720,
},
["Fate and Fortune Blood Drinking Aura"] = {
213721,
},
["Spiderling Venom"] = {
213741,
},
["Iron Scale"] = {
213742,
},
["Quaking Sands"] = {
213743,
},
["Mana Wine Kill Credit"] = {
213751,
},
["Tiger Recruit"] = {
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
["Burn Away"] = {
450148,
},
["Creeping Amalgamation"] = {
213766,
},
["Crane Recruit"] = {
213767,
213774,
213775,
},
["Spawn Creeping Horror"] = {
213773,
213776,
},
["Conjur Elemental"] = {
213783,
},
["Hearty Meal"] = {
213787,
273803,
},
["Bubbling Water"] = {
213794,
240480,
},
["Sidearm"] = {
213819,
384391,
384404,
},
["Curiously Charged Ring"] = {
213821,
},
["Massive Screech"] = {
213822,
241876,
},
["Devouring Mandibles"] = {
213823,
},
["Rending Pounce"] = {
213824,
},
["Splashing Water"] = {
213828,
},
["Carry Bag"] = {
213834,
239803,
},
["Faint Ritual Circle"] = {
213837,
237784,
},
["Wisp's Grace"] = {
213838,
},
["Radiant Flames"] = {
213840,
},
["Hold Sidearm"] = {
213845,
},
["Shoot Sidearm"] = {
213848,
},
["Wisp Protector"] = {
213849,
},
["Grinding Crunch"] = {
213851,
213856,
},
["Kill Credit: Focus Taken"] = {
213880,
},
["Kyrtos Finale Cosmetic Phase"] = {
213881,
},
["Test Fireball"] = {
213892,
},
["Welcome to Ashamane's Fall"] = {
213906,
},
["Obstinate Determination"] = {
213907,
213908,
214374,
214376,
216424,
},
["Summon Wraith/Banshee"] = {
213912,
},
["Rebound"] = {
213915,
},
["Memories Apply Interact Shader"] = {
213917,
},
["Raise Horseman Frost Aura"] = {
213919,
213920,
},
["The Shrine in Peril - Abandon"] = {
213922,
},
["Immortal Soul: Illidan Client-Side Scene - Altruis"] = {
213923,
},
["Fangs of the Devourer Demon React Aura"] = {
213925,
},
["Raise Horseman - Aura"] = {
213932,
215201,
217693,
220847,
},
["Harpoon Swipe"] = {
213933,
},
["Summon Rose Waterwise"] = {
213937,
214307,
},
["Travel with Ebonfang"] = {
213939,
213940,
213968,
214609,
},
["Talking Head Intro (What Lies in Moonfall)"] = {
213941,
},
["Rose Waterwise Summon Stopper Aura"] = {
213943,
226404,
},
["Travel to Falanaar"] = {
213944,
213945,
},
["Summon Corine"] = {
213948,
},
["General Trigger 20"] = {
213949,
},
["Corine Tracker"] = {
213950,
},
["General Trigger 21"] = {
213952,
},
["Remove Corine Tracker"] = {
213953,
},
["Hold Tray"] = {
213954,
},
["Q:42430 Start"] = {
213957,
},
["Call Mount"] = {
213960,
270237,
270239,
1220959,
},
["Worg Eating"] = {
213961,
},
["Desperate Strike"] = {
213962,
265754,
271768,
},
["Millhouse Summon Conversation"] = {
213964,
},
["Summon Millhouse Manastorm"] = {
213966,
},
["Millhouse Manastorm is near"] = {
213967,
},
["Phantom Assassin"] = {
213986,
216883,
},
["Shambling Surge"] = {
213988,
},
["Ruined Switch"] = {
213989,
213996,
},
["Shard Bore"] = {
213990,
},
["Door Punch"] = {
213997,
},
["Raven's Dive"] = {
214001,
214002,
},
["Playing With Fire"] = {
214004,
214005,
214006,
},
["Creepy Night"] = {
214023,
214024,
},
["Scent Trail"] = {
214025,
214026,
},
["Obsessed"] = {
214029,
},
["Faint Magic"] = {
214030,
},
["Let it Go v2"] = {
214031,
},
["Arcane Charged"] = {
1270169,
},
["Volatile Mana"] = {
474512,
1223001,
1223002,
},
["Kill Credit: Daio Challenge Won"] = {
214059,
},
["Carrying Fish"] = {
214064,
},
["Nightmare Birth"] = {
214065,
},
["Aluneth Charge Whispers Half-Hour Timer"] = {
214074,
},
["Arcane Energy Barrier Aura"] = {
214075,
},
["Aluneth Charge Whispers"] = {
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
["Scene: Moonfall Intro"] = {
214097,
},
["Summon Aluneth Charge Bunny"] = {
214098,
},
["Fly to Faronaar"] = {
214099,
},
["Grapple Gun Visual"] = {
214101,
},
["Warm Up For Frost Mage Acquisition Scenario"] = {
214106,
},
["Abandon Quest - Frost Mage"] = {
214107,
214108,
},
["Ability Cover"] = {
214111,
},
["Millhouse Artifact Vault Conversation"] = {
214113,
},
["Throw Grog"] = {
214117,
294902,
},
["Soaked in Grog"] = {
214118,
},
["Summon Young Drake"] = {
214119,
},
["Millhouse Artifact Vault Conversation 2"] = {
214132,
},
["Carriyng Keg"] = {
214133,
},
["Vortex Bomb"] = {
214145,
},
["Pack Musken"] = {
214146,
},
["Boost 2.0 [Warrior] - Full Rage"] = {
214148,
},
["Push Quest: Moonfall Holdout"] = {
214172,
214174,
},
["Spectral Vision"] = {
214175,
},
["Leading Musken"] = {
214176,
},
["Scene: Moonfall Outro OLD"] = {
214188,
},
["Moonfall Holdout Outro Complete"] = {
214189,
},
["Torchlight"] = {
214190,
},
["Dummy Test Spell"] = {
214192,
},
["Valewalker Transition Guardian Aura"] = {
214193,
},
["Shadow Wreath"] = {
314536,
314569,
},
["Rule of Law"] = {
1249271,
1327766,
},
["Trinity"] = {
214205,
},
["Ethel Waterwise Idle Loop"] = {
214207,
},
["Ethel Waterwise Moving Loop"] = {
214211,
225676,
},
["Summon Tormentor 01 (Imp Minion)"] = {
214214,
},
["Summon Tormentor 02 (Imp Minion)"] = {
214215,
},
["Summon Tormentor 03 (Imp Minion)"] = {
214217,
},
["Summon Tormentor 04 (Imp Minion)"] = {
214218,
},
["Summon Tormentor (Satyr Boss)"] = {
214219,
},
["Nightwell's Protection"] = {
214221,
},
["Arc Blade"] = {
262907,
262926,
},
["VO Trigger"] = {
214234,
},
["Bucket Illusion"] = {
214242,
},
["Immortal Soul: Illidan Client-Side Scene - Kayn"] = {
214243,
},
["Giant Ritual Ward"] = {
214246,
},
["Fel Dampening Ward Activated"] = {
214247,
},
["Alha'ara Summoning Conversation"] = {
214250,
},
["Alha'ara Triggers Spirits"] = {
214258,
},
["Expend Soul"] = {
214261,
},
["Demonic Execution"] = {
214270,
},
["Demonic Seduction"] = {
214271,
},
["Moozy Jig"] = {
214272,
},
["Conjuring"] = {
214277,
214283,
355066,
355080,
355082,
},
["Small Oil Puddle"] = {
214280,
214281,
},
["Leader of the Illidari: Illidari Salute"] = {
214282,
},
["Ethel Waterwise Standing Loop"] = {
214285,
},
["Conversation: Signal Flare"] = {
214287,
},
["Equip Salvaged Weapon"] = {
214290,
},
["Alha'ara Raises Brinebeard"] = {
214291,
},
["Grandma's Here"] = {
214293,
},
["Millhouse Random Conversation Trigger"] = {
214306,
},
["Cancel Ethel Summon"] = {
214309,
},
["Conversation - TH - Entrance"] = {
214314,
},
["Kill Credit: Emmarel Shadewarden"] = {
214317,
},
["Conversation - TH - Withered Stage 2"] = {
214318,
},
["Restless Sea Victory Reward (Shrine 02)"] = {
214319,
},
["Conversation - TH - One Switch Stage 2"] = {
214321,
},
["Slip Through Time"] = {
214324,
},
["Vile Ambush"] = {
214328,
214339,
214346,
214348,
215215,
215219,
215253,
},
["Ping Snaggle"] = {
214329,
},
["Scepter of Tides AFK Aura"] = {
214330,
},
["Hunter - Mech Pet Chat"] = {
214331,
},
["Demonic Portal Cast"] = {
214332,
},
["Moose Round-Up Area Trigger Entered"] = {
214333,
214347,
231608,
231609,
},
["Minding the Tides"] = {
214334,
},
["Amplified"] = {
214337,
},
["Hunter - Treble Arrives"] = {
214343,
},
["Ping Guardians"] = {
214344,
307843,
312028,
312075,
314887,
1248598,
1249172,
1258567,
1265597,
},
["Follower: Ragnvald Drakeborn"] = {
214353,
},
["Follower: Finna Bjornsdottir"] = {
214354,
},
["Demonic Explosion"] = {
214355,
},
["Launch Bolas"] = {
214357,
214542,
214544,
220419,
},
["Demonic Uppercut"] = {
214358,
},
["Ring of Felfrost"] = {
214359,
214364,
},
["Bolas Launcher Test"] = {
214360,
},
["Orathis Holding Seed Visual"] = {
214362,
},
["Warm Up Assassination Rogue Acquisition Scenario"] = {
214363,
228927,
},
["Assassin's Blades"] = {
214368,
},
["Grimoire of Arcane Ways"] = {
214370,
},
["Move Like No Other: Fel Portal"] = {
214378,
},
["Inspecting Crate"] = {
214379,
},
["Follower: Svergan Shadowcloak"] = {
214381,
},
["Follower: Hymdall"] = {
214382,
},
["Follower: Iron Dwarf"] = {
214383,
},
["Follower: King Ymiron"] = {
214384,
},
["Follower: Thorim"] = {
214385,
},
["Follower: Hodir"] = {
214386,
},
["Eredar Teleport Out"] = {
214390,
},
["Blending In"] = {
214391,
345716,
},
["Lethargic Glare"] = {
214401,
},
["Valewalker Guardian Aura"] = {
214393,
},
["Brinebeard Resurrected"] = {
214395,
},
["Conversation - TH - Ruin Entrance"] = {
214398,
},
["Vargoth Teleport Out"] = {
214400,
},
["Stellagosa Guardian + Scene Aura"] = {
214402,
},
["Magtheridon's Might"] = {
214404,
},
["Conversation - TH - Jump End"] = {
214405,
},
["Summon Valewalker Guardian"] = {
214406,
},
["Maintain Summon: Valewalker Guardian"] = {
214407,
},
["Thundering Leap"] = {
214408,
214409,
},
["Full Keg"] = {
214428,
},
["Conversation - Arrived at Meryl"] = {
214432,
},
["Fist of Ra-Den AFK Aura"] = {
214438,
},
["Keeper of Storms"] = {
214440,
},
["Demonic Portal Summon"] = {
214442,
},
["Conversation - TH - Door Instructions Stage 2"] = {
214446,
},
["Thrashing Horns"] = {
214448,
214453,
},
["Entangling Nightmares"] = {
214460,
214462,
214463,
},
["Heartbreaking Bleat"] = {
214461,
},
["Conversation - Alodi Talk - Dogs - JMC"] = {
214465,
},
["Conversation - Alodi Talk - Upper Area - JMC"] = {
214466,
},
["Conversation - Alodi Talk - Cliff - JMC"] = {
214467,
},
["Walking the Galebroken Path"] = {
214468,
},
["Ping Raging Tempests"] = {
214470,
},
["Weighty Stomp"] = {
214472,
},
["Conversation - TH - Enter Arachnid Section Stage 5"] = {
214474,
},
["Flaming Bolas"] = {
214476,
220467,
},
["Energize (Longer, DNT)"] = {
214487,
},
["Devour Nightmare"] = {
214488,
214490,
},
["Nightmare Souls"] = {
214497,
},
["Conversation - Boss Defeated"] = {
214498,
},
["Kill Credit: Unseen Protection"] = {
214504,
},
["Echoing Stars"] = {
214508,
214519,
},
["Ping Ebonhorn"] = {
214509,
},
["Demonic Invisibility"] = {
214510,
},
["Remove Barrier"] = {
214512,
220011,
334801,
1235643,
1235644,
},
["Crimson Moon"] = {
214513,
214518,
214520,
214521,
214523,
},
["Skywrath"] = {
214514,
},
["Mists of Wisdom"] = {
214516,
},
["Finley's Attire"] = {
214517,
},
["Spear of Nightmares"] = {
214529,
},
["Move Like No Other: Crate Explodes"] = {
214531,
},
["Confrontation at the Black Temple: Teleport to the Black Temple Scenario - Altruis Version"] = {
214536,
},
["Summon Bolas Launcher"] = {
214537,
214538,
219123,
},
["Heavy Stomp"] = {
214541,
395936,
412283,
412614,
},
["Conversation - Alodi Talk - Flying To Scenario - JMC"] = {
214546,
},
["Upheave"] = {
214552,
},
["Abandon Bolas Quest"] = {
214554,
},
["Summon Baron"] = {
214555,
},
["Baron is Near"] = {
214556,
},
["Corine Escort Combat Ping"] = {
214558,
},
["Cancel Summon Aura"] = {
214562,
},
["Hunter - Rush Arrives"] = {
214563,
},
["Despawn Corine"] = {
214568,
},
["Rile Runehorn"] = {
214580,
214590,
},
["Verstok's Capture"] = {
214585,
},
["Cancel/Complete Scene - Verstok's Capture"] = {
214586,
},
["Frigid Armor"] = {
289400,
},
["Arcane Channeling - Credit Scenario"] = {
214592,
},
["Ritual Level 1"] = {
214595,
},
["Territorial Charge"] = {
214596,
214597,
},
["Throw Barrel of Fish"] = {
214598,
},
["Ritual Level 2"] = {
214600,
},
["Ritual Level 3"] = {
214602,
},
["Pitchfork"] = {
214603,
},
["Void Empowerment"] = {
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
["Giant Ritual Spell Bar"] = {
214607,
},
["Pre-Broken Shore Skybox"] = {
214608,
226036,
},
["Riled Up!"] = {
214613,
275370,
455062,
},
["Arcane Energy Trap"] = {
214615,
254084,
},
["Dream Essence"] = {
214616,
214623,
424666,
},
["Tracker Asleep"] = {
214617,
},
["Festering Decay"] = {
214618,
},
["Arcane Energy Trap Rune"] = {
214619,
},
["Warlord's Fortitude"] = {
214624,
},
["Shadowflame Burst"] = {
1257799,
},
["Shattering Bolts"] = {
214629,
},
["Arcane Energy Trap Aura"] = {
214630,
},
["Decal Bug"] = {
214635,
},
["Red Fog"] = {
214638,
},
["Bolas Launcher Seat"] = {
214639,
},
["Despawn Iadreth"] = {
214640,
},
["Summon Gateway to the Black Temple"] = {
214642,
},
["Pass Out"] = {
214644,
214646,
214647,
251597,
251598,
251600,
},
["Warlord's Exhaustion"] = {
214648,
},
["Baron Guardian"] = {
214650,
},
["Ice Nine"] = {
214664,
},
["Bless"] = {
214667,
},
["Staking"] = {
214669,
},
["Small Drum"] = {
214674,
},
["Razorsharp Teeth"] = {
214675,
214676,
258798,
},
["Maniac Transform Red Minion Callout 02"] = {
214678,
},
["Maniac Transform Red Minion Callout 03"] = {
214679,
},
["Maniac Transform Red Minion Callout 04"] = {
214680,
},
["Maniac Transform Red Minion Callout 05"] = {
214681,
},
["Smoke Cover"] = {
214682,
},
["Khadgar Guardian"] = {
214684,
},
["Summon Guardians"] = {
214687,
},
["Brittle Plating"] = {
214691,
},
["Resonating Plate"] = {
214693,
214698,
},
["Fel Ambush Portal"] = {
214695,
},
["Arcane Keys"] = {
214696,
},
["Fel Portal Arrival Explosion"] = {
214699,
},
["Fel Portal Explosion"] = {
214701,
},
["Drop Keys"] = {
214702,
},
["Nightmare Blast Saver"] = {
214706,
},
["Ancient Seed"] = {
214708,
1257875,
},
["Vandros Cosmetic Channel"] = {
214709,
},
["Fel Grip and Teleport"] = {
214730,
214751,
},
["The Fangs of Ashamane - Abandon"] = {
214722,
214724,
214727,
},
["Destroy Artifact: Fangs of Ashamane"] = {
214725,
},
["Board Boat"] = {
214728,
268925,
271618,
},
["Conversation - Fel Ambush"] = {
214729,
},
["Vision of Ebon Wings"] = {
214733,
},
["Shredder Fangs"] = {
214736,
},
["Mages Found"] = {
214741,
},
["Infinite Marker of Helbrine"] = {
214742,
},
["Tormented Souls"] = {
214744,
216695,
},
["Rising Star"] = {
388849,
},
["Boss Reveal Scene: Frost Mage"] = {
214758,
},
["Summon Drum"] = {
214759,
},
["Set Self to Drum Phase"] = {
214760,
},
["Cancel/Complete Scene - Frost Mage Boss Reveal"] = {
214762,
},
["Create Stack of Tomes"] = {
214763,
},
["Create Fine Tableware"] = {
214764,
},
["Create Thalyssra's Robe"] = {
214765,
},
["Scrolls Collected"] = {
214767,
},
["Phase: \"An Ancient Secret\" Criteria Complete"] = {
214768,
},
["Millhouse Guardian Removal"] = {
214770,
},
["Drum Summon to Threat List"] = {
214772,
},
["Conversation - Lose the Staff"] = {
214773,
},
["Hakkar Appears"] = {
214774,
},
["It's Cold Outside"] = {
214776,
},
["Teleport: Out of Eredar Realm"] = {
214778,
},
["Conversation - Get Out of Eredar Realm"] = {
214780,
},
["Hatch Spider Egg"] = {
214781,
266139,
},
["Cancel Temp Aura"] = {
214783,
},
["Accept Conversation"] = {
214784,
219986,
243507,
243537,
},
["Dress Conversation"] = {
214785,
},
["Tomes Conversation"] = {
214786,
},
["Spawn Hatchlings"] = {
214787,
214792,
470366,
470368,
},
["Scrolls Conversation"] = {
214788,
},
["Vigilant"] = {
214793,
225489,
254338,
},
["Cutlass Slash"] = {
214794,
269996,
274957,
277300,
},
["Warglaives of Chaos"] = {
214795,
},
["Bloody Blades"] = {
214797,
214801,
},
["Howl of Ingvar"] = {
214802,
},
["Wail of Svala"] = {
214803,
},
["Fal'adora Beacon Activated"] = {
214805,
},
["Dirge of Angerboda"] = {
214807,
},
["Sparklepony XL"] = {
214813,
},
["Kneeling Use Channel"] = {
214819,
},
["Fel Channeling"] = {
214820,
215282,
228243,
229992,
230001,
230860,
234145,
234149,
236484,
237888,
240638,
241024,
242061,
242679,
243513,
244481,
245270,
245915,
247596,
248541,
249157,
249172,
249179,
251154,
253390,
255246,
418037,
},
["Complete Conversation"] = {
214822,
217774,
227830,
227836,
242827,
245541,
250343,
},
["Orphic Shift"] = {
214824,
},
["Wind Arrows"] = {
214826,
},
["Jeremy's Test Area Trigger"] = {
214833,
},
["Confrontation at the Black Temple: Step 01 Completed Conversation - Part 1"] = {
214835,
},
["Burning Bond"] = {
214873,
},
["Beasts of Nightmare"] = {
214876,
},
["Gripping Fog"] = {
214878,
225797,
},
["Personality Transference"] = {
214880,
215065,
},
["Deactivated Construct"] = {
214881,
},
["Dual Personalities"] = {
214882,
215066,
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
["Lightning Entrapment"] = {
214889,
},
["Summon Gateway to the Fel Hammer"] = {
214890,
},
["Confrontation at the Black Temple: Teleport to the Fel Hammer"] = {
214891,
},
["Thal'kiel's Chatter - Dreadstalker"] = {
214902,
228747,
},
["The Hungering Maw"] = {
214903,
},
["Soulbiter"] = {
214904,
},
["Fleshsearer"] = {
214906,
},
["Thal'kiel's Chatter - Dreadstalker BLOCKER"] = {
214908,
228746,
},
["Soulgorger"] = {
214909,
},
["Goldrinn's Fury"] = {
214910,
},
["Fangs of the First"] = {
214911,
},
["Ursoc's Bond"] = {
214912,
},
["G'Hanir's Bloom"] = {
214913,
},
["Windflight Arrows"] = {
214915,
},
["Voice of the Wild Gods"] = {
214916,
},
["Empowered Spellblade"] = {
214918,
},
["Spellborne"] = {
214919,
},
["Wanderer's Hardiness"] = {
214920,
},
["Windborne Blows"] = {
214922,
},
["Silver Touch"] = {
214923,
},
["Unrelenting Light"] = {
214924,
},
["Forbidden Flame"] = {
214925,
},
["Darkening Whispers"] = {
214927,
},
["Slayer's Precision"] = {
214928,
},
["Cursed Steel"] = {
214929,
},
["Legionblade"] = {
214930,
},
["Stormkeeper's Power"] = {
214931,
},
["Earthshattering Blows"] = {
214932,
},
["Flow of the Tides"] = {
214933,
382039,
},
["Thal'kiel's Lingering Power"] = {
214935,
},
["Unbreakable Steel"] = {
214937,
},
["Unbreakable Bulwark"] = {
214939,
},
["Infernal Grip"] = {
214940,
},
["Thal'kiel's Chatter - Dreadstalker Summon"] = {
214941,
228745,
},
["Melris Reveal"] = {
214942,
},
["Thal'kiel's Chatter - Enslave Demon"] = {
214944,
},
["Thal'kiel's Chatter - Enslave Demon BLOCKER"] = {
214945,
},
["Thal'kiel's Chatter - Enslave Demon Summon"] = {
214946,
},
["Thal'kiel's Chatter - Eye of Kilrogg"] = {
214947,
},
["Thal'kiel's Chatter - Eye of Kilrogg BLOCKER"] = {
214948,
},
["Thal'kiel's Chatter - Eye of Kilrogg Summon"] = {
214949,
},
["Thal'kiel's Chatter - Demonic Gateway BLOCKER"] = {
214950,
},
["Thal'kiel's Chatter - Demonic Gateway"] = {
214951,
},
["Thal'kiel's Chatter - Demonic Gateway Summon"] = {
214952,
},
["Svergan's Rage"] = {
214954,
},
["Combat Tracker"] = {
214955,
},
["Hostile Guards"] = {
214959,
},
["Kill Credit: Ebyssian Flashback"] = {
214960,
},
["Invisible Damage Reduction"] = {
214963,
},
["Bloody Blade"] = {
214967,
},
["DK Shadow Channel"] = {
214973,
},
["Death Knight beam"] = {
214978,
227814,
},
["Follower: Archmage Kalec"] = {
214986,
},
["Cancel Disguise"] = {
214987,
392120,
},
["Consume the Living"] = {
214999,
215000,
215018,
},
["Warden Owl"] = {
214994,
},
["Champion: Akama"] = {
215001,
},
["Thal'kiel's Chatter - Ritual of Summoning  BLOCKER"] = {
215002,
},
["Thal'kiel's Chatter - Ritual of Summoning Summon"] = {
215003,
},
["Thal'kiel's Chatter - Ritual of Summoning"] = {
215004,
},
["Conversation - Vrykul Missing"] = {
215006,
},
["Trap Felhound"] = {
215007,
215010,
},
["Follower: Archmage Modera"] = {
215009,
},
["Turning"] = {
215012,
452007,
},
["Frost Mage Questing Complete"] = {
215019,
215095,
215520,
},
["Carve Off"] = {
215025,
},
["Demon Illusion Spawn Cosmetic"] = {
215026,
},
["Deactivated Construct Cosmetic Freeze"] = {
215039,
},
["Lingering Hunger"] = {
215041,
215059,
215063,
},
["Dummy Meat Cast"] = {
215044,
},
["Resilient Circuits"] = {
215045,
},
["Arcane Cast Omni"] = {
215046,
},
["Energy Aura state 01"] = {
215048,
},
["Rending Rake"] = {
215056,
},
["Hold Rock"] = {
215060,
},
["Iron Claws"] = {
215061,
},
["Summon Meat Chunk"] = {
215067,
},
["Tak'theritrix's Command"] = {
215069,
},
["Entrance - Scent Trail"] = {
215071,
},
["Second Half - Scent Trail"] = {
215080,
},
["Dummy Charge"] = {
215082,
},
["Averting Leap"] = {
215084,
},
["Conversation: Noggenfogger"] = {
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
["Carry Doe"] = {
215087,
},
["Eat Meat Haunch"] = {
215088,
},
["Destiny Driver"] = {
215157,
},
["Experiment"] = {
215093,
},
["Naj'entus's Vertebrae"] = {
227201,
227203,
},
["Teleport: Out of Alodi's Vault"] = {
215097,
},
["Quest Complete: Valewalker's Burden"] = {
215108,
},
["The Kingslayers"] = {
215113,
215114,
215115,
},
["Champion: Shade of Akama"] = {
215116,
},
["Champion: Matron Mother Malevolence"] = {
215117,
},
["Sound Super Regen"] = {
215121,
},
["Sound Super Block"] = {
215122,
},
["Sound Super Crit"] = {
215123,
},
["Sound Super Parry"] = {
215124,
},
["Fel Wind"] = {
215125,
215142,
},
["Champion: Altruis the Sufferer"] = {
215129,
},
["Champion: Kayn Sunfury"] = {
215133,
},
["[DNT]Holding Pearl"] = {
215135,
},
["Give Fine Sand"] = {
215136,
},
["Champion: Asha Ravensong"] = {
215138,
},
["Long Channel"] = {
215141,
},
["Travel to New Dalaran"] = {
215144,
},
["Cosmetic - Kneel and Read"] = {
215145,
},
["Stabilizing"] = {
215146,
215147,
233342,
284298,
284739,
284742,
284975,
360173,
1217320,
1219667,
},
["Champion: Kor'vas Bloodthorn"] = {
215148,
},
["Drink While Sitting"] = {
215150,
},
["Follower: Millhouse Manastorm"] = {
215152,
},
["Arrive in Hub With Seed"] = {
215153,
},
["Leyworm Bait"] = {
215154,
},
["Throw Murloc"] = {
215156,
215161,
295723,
388563,
388572,
},
["Follower: Arcane Elemental"] = {
215164,
},
["Hit By Chunk"] = {
215166,
},
["Meat Chunk Sloppy Blood Pool"] = {
215167,
},
["Follower: Ravandwyr"] = {
215168,
},
["Follower: Esara Verrix"] = {
215171,
},
["Jeremy's Test Decal"] = {
215180,
},
["Flames of the Pit"] = {
215183,
},
["Lob Spear"] = {
215185,
259603,
259608,
},
["Gurglrgmrgl!"] = {
215186,
223412,
},
["Gut Fish - Visual"] = {
215190,
},
["Strange Gem"] = {
227164,
},
["Phased Webbing"] = {
215197,
215198,
},
["Frostrune Scroll"] = {
215199,
},
["Heal me"] = {
215211,
},
["Demonic Durability"] = {
215223,
},
["Crate of Azure Weaponry"] = {
215229,
},
["Nightmarish Fury"] = {
215233,
215234,
},
["Capsize"] = {
215237,
},
["Cleaning Duty"] = {
215238,
},
["Scorchrune Scroll"] = {
215239,
},
["Kill Credit: Blacksmith Kyriel"] = {
215242,
},
["Speak to NPC"] = {
215243,
},
["Leyrune Scroll"] = {
215244,
},
["Automated Sweeper"] = {
215245,
215252,
},
["Mother Shahraz's Seduction"] = {
215250,
},
["Mod Scale -40%"] = {
215251,
},
["Spectral Sight Override"] = {
215254,
},
["Confrontation at the Black Temple: Step 01 Completed Conversation - Part 2"] = {
215255,
},
["Bringing the Light..."] = {
215258,
},
["Confrontation at the Black Temple: Teleport Visual"] = {
215261,
},
["Zone Breadcrumb Already Obtained"] = {
215269,
},
["Impish Incineration"] = {
215273,
},
["Scope"] = {
215274,
},
["Chaos Tear"] = {
215276,
219117,
394243,
},
["Clue Given"] = {
215281,
},
["Raging Storm"] = {
371331,
371332,
376323,
383106,
395962,
405290,
},
["AI Cast - Forbidden Tome"] = {
215295,
},
["Cage Rematch"] = {
215299,
215321,
},
["Scrying Orb"] = {
215301,
},
["Cancel Forbidden Tome Aura"] = {
215304,
},
["AI Cast - Felblaze Oil"] = {
215308,
},
["Applying"] = {
319666,
319697,
319698,
319699,
445523,
1255295,
1261058,
1266227,
},
["Abundant Growth"] = {
215312,
223518,
223603,
280551,
},
["Hardened Senses"] = {
215313,
},
["Rush of Air"] = {
313425,
313430,
},
["Crystal Dummy Aura 1"] = {
215316,
},
["Crystal Dummy Aura 2"] = {
215325,
},
["Crystal Dummy Aura 3"] = {
215326,
},
["Crystal Dummy Aura 4"] = {
215327,
},
["Crystal Dummy Aura 5"] = {
215328,
},
["Coordinate"] = {
215333,
},
["Wicked-Looking Spear"] = {
215337,
215342,
215346,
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
["Summon Long-Forgotten Hippogryph"] = {
215345,
},
["Lightning Jabs"] = {
215348,
215349,
},
["AI Cast - Plate of Leftovers"] = {
215356,
},
["Dispel Barrier"] = {
215359,
230934,
},
["Summon Bones"] = {
215363,
},
["Carpal Claw"] = {
215364,
},
["Taurson's Might"] = {
215366,
215367,
},
["Demonic Improvements: Loramus' Story Conversation"] = {
215368,
},
["Punch Out!"] = {
215373,
},
["The Maw Must Feed"] = {
215377,
},
["Weapons of the Elements"] = {
215381,
},
["Ping Captive"] = {
215384,
287473,
312519,
320264,
343966,
345401,
},
["Summan Than"] = {
215389,
},
["Summan Estynna"] = {
215392,
},
["Lesser Soul Fragment"] = {
215393,
},
["Stony Wallop"] = {
215394,
},
["Staggering Slam"] = {
215395,
357862,
},
["Master Tracker"] = {
215403,
},
["Bellow of Spirits"] = {
215445,
215447,
215487,
},
["Confrontation at the Black Temple: Teleport to the Black Temple Scenario - Kayn Version"] = {
215411,
},
["Begin Enchanting"] = {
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
["Summon Garona"] = {
215426,
},
["Cyclogenesis"] = {
215431,
215434,
},
["Convection"] = {
215440,
215441,
372083,
416715,
},
["Necrotic Venom"] = {
215449,
215451,
215452,
215459,
215469,
218831,
331192,
358012,
},
["Follower: Yvelyn"] = {
215453,
},
["Summon Mana Wine Glass"] = {
215462,
},
["Suramar - Ly'leth City Intro Scene - JSB"] = {
215465,
},
["Arrive in Suramar Intro"] = {
215470,
},
["Set Quest Credit for Ebonchill"] = {
215477,
},
["Shuffle"] = {
215479,
322120,
},
["Summon Verene"] = {
215481,
},
["AI Cast - Empyrean Society Brazier"] = {
215483,
},
["Legion Ship"] = {
215486,
225710,
226225,
235074,
241214,
},
["Horned Strike"] = {
215488,
},
["Ghostly Visage"] = {
215491,
},
["Hanging On"] = {
215504,
},
["Summon Skittering Spiderling"] = {
215505,
215507,
215508,
},
["Jagged Quills"] = {
215506,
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
["Despawn Phin"] = {
215531,
},
["Summon Phin"] = {
215532,
},
["Trauma"] = {
215537,
215538,
},
["Set Quest Credit for non Frost Mages"] = {
215539,
},
["Aura: Kalec Removal"] = {
215540,
},
["Phin Ping - Right Pile"] = {
215541,
},
["Phin Ping - Wrong Cocoon"] = {
215542,
},
["Phin Ping - Right Cocoon"] = {
215543,
},
["Kill Credit: Mrgls of Endearment"] = {
215544,
},
["Protect Lyana: Participation Aura"] = {
215548,
},
["Kill Credit: Protect Lyana"] = {
215549,
},
["End Event"] = {
215554,
},
["Crate of Enchanted Azure Weaponry"] = {
215561,
},
["Ping Arthas"] = {
215563,
283766,
},
["Birds of a Feather"] = {
215564,
425109,
},
["Fake Nether Skybox"] = {
215565,
233573,
},
["Inner Rage"] = {
215573,
},
["Send Event: Wave 1"] = {
215575,
},
["Mistwalk"] = {
353110,
353111,
},
["Send Event: Wave 2"] = {
215578,
},
["Send Event: Wave 3"] = {
215580,
},
["Pulsing Egg Cosmetic"] = {
215581,
},
["Raking Talons"] = {
269256,
},
["Malace in Vrykul Land: Alliance - Unlearned Taxi Dalaran --> Valdisdall"] = {
215595,
},
["Malace in Vrykul Land: Horde - Unlearned Taxi Dalaran --> Valdisdall"] = {
215597,
},
["Illusion: None"] = {
215600,
},
["Bat Ghost Visual"] = {
215605,
},
["Legion Expansion Started Tracking Quest"] = {
215608,
},
["Ghostly Brazier"] = {
215620,
},
["Kindle Fire"] = {
215625,
},
["Bone Boil"] = {
215633,
215708,
},
["Impaled Visual"] = {
215635,
},
["Kill Credit: Close Legion Portal"] = {
215642,
},
["Summon Guard (Combat)"] = {
215651,
},
["Shield of Virtue"] = {
215652,
},
["Summon Unstable Elemental Dummy Spell"] = {
215665,
},
["Preload Suramar Intro Personal Phase"] = {
215671,
},
["Create Shipment - Troop - Warlock - Imp - Pack of Wild Imps"] = {
215673,
},
["Build Troop - Imp - Pack of Wild Imps"] = {
215674,
},
["Abandon Quest: Trail of Echoes"] = {
215675,
},
["Phin Ping - Open Cocoon"] = {
215682,
},
["Conversation - God-King Scene"] = {
215685,
216972,
},
["Summon Unstable Elemental"] = {
215691,
},
["Seaward Slash"] = {
215697,
},
["Hidden"] = {
215703,
270504,
311989,
316903,
326945,
335793,
343082,
343084,
355461,
372191,
431015,
463324,
463325,
470781,
471118,
471138,
1234057,
1283334,
},
["Kill Credit: Archmage Khadgar"] = {
215704,
},
["Cosmetic Lava Eruption"] = {
215716,
},
["Create Shipment - Troop - Warlock - Fel Wrathguard Demons"] = {
215718,
},
["Build Troop - Fel Wrathguard Demons"] = {
215719,
},
["Gut Slash"] = {
215721,
},
["Elinna Walking Conversation"] = {
215722,
},
["Uther's Worgen Tribute"] = {
215726,
},
["Uther's Pandaren Tribute"] = {
215728,
},
["Kneel and HoldBow"] = {
215731,
},
["Scene: Moonfall Outro"] = {
215733,
},
["Grom's Goblin Tribute"] = {
215734,
},
["Grom's Pandaren Tribute"] = {
215735,
},
["Fel Eyes"] = {
215737,
231985,
233560,
233677,
236261,
},
["Reveal Demon"] = {
215743,
},
["Sharpen Sword"] = {
215744,
},
["Spawn of Serpentrix"] = {
215750,
},
["Demonic Transform"] = {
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
["Siphoning"] = {
215749,
219647,
239477,
255111,
294129,
294162,
339469,
346490,
392250,
392254,
399312,
409907,
409908,
416111,
1231833,
1244330,
},
["Disabling Shot"] = {
215755,
215756,
},
["Blaster Bomb"] = {
215759,
},
["Fel Implosion"] = {
215762,
},
["Fel Implosion Sub Spell 02"] = {
215764,
},
["Blaze of Light"] = {
215768,
355851,
356084,
},
["Strange Bedfellows: Spawn Lochaber Spacer Aura & Malace Met Kill Credit"] = {
215770,
},
["Aura: Vargoth Rescued"] = {
215772,
},
["Beast Master"] = {
215779,
378007,
},
["Teleport to Demon Hunter Order Hall"] = {
215782,
232170,
},
["Teleport to Death Knight Order Hall"] = {
215783,
},
["Teleport to Druid Order Hall"] = {
215784,
},
["Teleport to Hunter Order Hall"] = {
215786,
},
["Teleport to Mage Order Hall"] = {
215787,
},
["Teleport to Monk Order Hall"] = {
215788,
},
["Teleport to Paladin Order Hall"] = {
215789,
},
["Teleport to Priest Order Hall"] = {
215790,
},
["Teleport to Rogue Order Hall"] = {
215791,
},
["Teleport to the Heart of Azeroth"] = {
215792,
},
["Teleport to Warlock Order Hall"] = {
215793,
},
["Teleport to Warrior Order Hall"] = {
215794,
},
["Big Mouth"] = {
215796,
},
["Bear Hug"] = {
215799,
},
["Imp"] = {
215809,
215812,
215814,
},
["Felguard Demon"] = {
215822,
215824,
215826,
},
["Fel Wrathguard Demon"] = {
215827,
215828,
215829,
},
["Black Harvest Acolyte"] = {
215832,
215833,
215834,
},
["Set Quest Credit for End of Saga"] = {
215838,
},
["Zone Support - All Zones / Building Activation Manager"] = {
215843,
255686,
},
["Fel Familiar"] = {
215847,
},
["Six Soul Bag"] = {
215850,
218837,
},
["Cancel Ride Vethir"] = {
215851,
},
["Truthseeker"] = {
215854,
215903,
215907,
215951,
227259,
},
["Burning Earth"] = {
215856,
215872,
},
["Event: Player to Vargoth"] = {
215862,
},
["Aura: Vargoth Ping Player"] = {
215863,
},
["Rising Tides"] = {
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
["Cosmetic Fel Eruption"] = {
215882,
},
["Permanent Feign Death (Burned v2)"] = {
215899,
},
["Volatile Energy"] = {
215908,
451303,
},
["Dire Longevity"] = {
215911,
},
["Revealing Echo"] = {
215912,
},
["Conversation - Vethir Flavor"] = {
215914,
},
["Truthguard Area Trigger"] = {
215919,
227258,
254055,
364956,
},
["See Orik Trueheart"] = {
215922,
215924,
},
["See Travard"] = {
215926,
215927,
},
["Ravenous Charge"] = {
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
["See Efrina"] = {
215930,
215932,
},
["See Tahu"] = {
215933,
215934,
},
["Soul Sap"] = {
304164,
},
["Wand Spark"] = {
215937,
},
["Cosmetic - Holy Glow"] = {
215939,
},
["Wand Spark Guardian Aura"] = {
215947,
},
["Summon: Wand Spark 1"] = {
215948,
},
["Summon: Wand Spark 2"] = {
215953,
},
["Summon: Wand Spark 3"] = {
215954,
},
["Valarjar's Path"] = {
215964,
215965,
216010,
216011,
216012,
216013,
216014,
216015,
},
["Double Beam"] = {
215961,
},
["Enraptured"] = {
215966,
234268,
},
["Boost 2.0 [Mage|Frost] - Frost Nova Refunder"] = {
215968,
},
["Violent Bloodburst"] = {
215975,
},
["Carrion Nightmare"] = {
215973,
},
["Selia Area Trigger"] = {
215981,
},
["Spirit of the Redeemer"] = {
215982,
217941,
},
["Quin'el Area Trigger"] = {
215983,
},
["Coura Area Trigger"] = {
215984,
},
["No Ember Spawns"] = {
215991,
},
["Mana Sting"] = {
235984,
},
["Transform to Withered"] = {
215994,
},
["Odyn's Gaze"] = {
215997,
},
["Summon: Wand Spark 4"] = {
216017,
},
["Murloc Dad Attire"] = {
216018,
},
["Murloc Mom Attire"] = {
216021,
},
["Orbyth Beam"] = {
216022,
},
["Holy Barrier"] = {
216023,
249365,
262248,
281780,
400608,
428691,
441897,
},
["Nether Zone"] = {
216026,
465283,
},
["Rapid Pursuit"] = {
216028,
},
["Portal to Peak of Serenity"] = {
216029,
312010,
},
["Champion: Belath Dawnblade"] = {
216031,
},
["Item Aura"] = {
230167,
230207,
230211,
},
["Cry of the Tormented"] = {
216044,
},
["Summon Guviena"] = {
216056,
216057,
},
["Summon Archmage Vargoth"] = {
216060,
},
["Seeker's Shadow"] = {
216068,
216069,
216070,
216091,
216103,
},
["Thrashing Rage"] = {
216072,
216073,
},
["Surge of Mist"] = {
216074,
},
["Set Quest Credit for Brother's Trail"] = {
216077,
},
["Starting Area Marker (A)"] = {
216078,
},
["Archmage Vargoth is near"] = {
216080,
},
["Mechanical Bomb Squirrel"] = {
216092,
216093,
320793,
},
["Rampaging Slam"] = {
216088,
},
["Ritssyn Flamescowl"] = {
216089,
},
["Clear Area"] = {
216112,
},
["Phin Ping - Bad Pile"] = {
216119,
},
["Invoke the Light"] = {
216122,
},
["Deathly Chill"] = {
216123,
216155,
216177,
},
["Blood Corruption"] = {
252600,
253579,
255045,
255705,
262987,
},
["Shroudseeker"] = {
216133,
},
["Feather Dance"] = {
216198,
216205,
},
["Fiery Nature"] = {
216152,
},
["Eredar Twins"] = {
216153,
216156,
216162,
},
["Lady Sacrolash"] = {
216157,
},
["Grand Warlock Alythess"] = {
216160,
},
["Aura: Nightborne Soulstone Useable"] = {
216166,
},
["Invis Check"] = {
216171,
},
["Masterful Strikes"] = {
216172,
},
["Summon Fel Bat Rescue Vehicle"] = {
216174,
225306,
},
["Su Hee Reveal"] = {
216179,
},
["Energy Rupture"] = {
216184,
216185,
},
["Summon Pulsing Crystals"] = {
216193,
},
["Decoy"] = {
216209,
440553,
440562,
},
["Conversation - Vydhar Flavor"] = {
216211,
},
["Fly to Trueshot Lodge"] = {
216213,
216216,
},
["Ritual Focus"] = {
216530,
216534,
},
["Sigil of Power"] = {
216228,
},
["Recipe: Warhide Mask (Rank 2)"] = {
216231,
},
["Recipe: Warhide Gloves (Rank 2)"] = {
216232,
},
["Recipe: Warhide Pants (Rank 2)"] = {
216233,
},
["Recipe: Battlebound Grips (Rank 2)"] = {
216234,
},
["Recipe: Battlebound Warhelm (Rank 2)"] = {
216235,
},
["Recipe: Battlebound Leggings (Rank 2)"] = {
216236,
},
["Crystal Might"] = {
216248,
216252,
},
["Bound in Flame"] = {
216256,
216257,
221429,
221430,
},
["Client-Side Trail"] = {
216258,
221806,
},
["Deep Contemplation"] = {
216268,
},
["Allowance Aura"] = {
216269,
},
["Wild Slashes"] = {
216273,
390864,
},
["Many Will Fall"] = {
216274,
},
["Conversation: Champion Kira"] = {
216275,
},
["Summon Gravel"] = {
216297,
},
["Summon Shard"] = {
216298,
},
["Nightborne Soulstone"] = {
216307,
235223,
},
["Eat While Sitting"] = {
216322,
262289,
},
["Avenging Crusader"] = {
394088,
},
["Potato Stew"] = {
216334,
},
["Legion Invasion Spawn Cosmetic"] = {
216335,
222514,
},
["Reset Quest"] = {
216336,
241751,
283843,
},
["Nature's Reprisal"] = {
216340,
},
["Runecarving"] = {
216341,
268207,
268210,
288097,
469379,
},
["Rack of Ribs"] = {
216354,
},
["Arcane Bombardment"] = {
291230,
352556,
424951,
458423,
458438,
458439,
458444,
},
["Waterborne"] = {
216355,
},
["Leave for Broken Shore Client Scene"] = {
216356,
225147,
},
["Rune Etch"] = {
216357,
216358,
},
["Rising Inferno"] = {
216359,
216369,
},
["Mythic HP Overflow Adjustor"] = {
216362,
},
["Maintain Summon: Phin"] = {
216364,
},
["Exploding Ballista"] = {
216365,
},
["Earth's Resurgence"] = {
216366,
},
["Eternal Tether Periodic"] = {
216370,
},
["Battle for the Exodar Launcher"] = {
216378,
220513,
},
["Kathra'natir Cosmetic Beam"] = {
216381,
},
["Purifying"] = {
294449,
296278,
296292,
296315,
300203,
319184,
325356,
},
["Carrying Two Barrels"] = {
216397,
217943,
},
["Misery"] = {
216412,
238558,
362189,
362190,
},
["Arcane Banish"] = {
216414,
},
["Conversation: Yalia Yells"] = {
216415,
},
["Disc Priest Spell Bar"] = {
216416,
},
["Holy Priest Spell Bar"] = {
216419,
},
["Fire Boom"] = {
216427,
},
["Carrying Barrel - Right Arm"] = {
216439,
},
["Carrying Barrel - Left Arm"] = {
216440,
},
["Summon Eitrigg"] = {
216443,
233790,
269222,
277385,
277386,
305920,
},
["Cancel Eitrigg Aura"] = {
216447,
},
["Move Like No Other: Sneaky Imp's Trail"] = {
216454,
},
["Briny Bubble"] = {
216460,
216462,
297324,
297335,
297338,
297398,
297402,
303276,
},
["Shard Instability"] = {
216457,
},
["Tormented Soul Spawn"] = {
216459,
},
["Underlight Angler"] = {
216461,
216487,
216489,
216490,
216491,
216492,
},
["Shard Split"] = {
216466,
},
["Emote - HandsClosed"] = {
216469,
},
["Conversation: Emmarel End Speech"] = {
216477,
218560,
},
["Oath"] = {
216483,
216502,
},
["Summon Dalton"] = {
216497,
},
["Cancel Dalton Aura"] = {
216503,
},
["Crushing Wave"] = {
276984,
276985,
276986,
276988,
375385,
},
["Cosmetic - Kathra Beam State"] = {
216505,
},
["Demonology Skull Visual Test"] = {
216524,
},
["A Final Offer: Summon Kil'jaeden"] = {
216525,
},
["A Final Offer: Summon Portal"] = {
216532,
},
["A Final Offer: Portal Runes"] = {
216533,
},
["Generic - Earthquake Camera Shake - 4 sec - Only Seen By Caster"] = {
216537,
},
["Cosmetic - Demonic Circle - Teleport Visual [Spawn]"] = {
216540,
},
["Cosmetic - Demonic Circle - Teleport Visual"] = {
216563,
},
["Unexpected Visitors: Caria & Varedis Leave"] = {
216609,
},
["The Invasion of Niskara: Teleport to the Niskara Scenario - Altruis Version"] = {
216677,
},
["The Invasion of Niskara: Scenario Start Client-Side Scene"] = {
216678,
},
["Activating Control Console"] = {
216679,
232566,
232591,
},
["The Invasion of Niskara: Teleport to the Niskara Scenario - Kayn Version"] = {
216680,
},
["End of Night"] = {
339341,
},
["Ice Crystal"] = {
216696,
},
["Feign and Come Back to Life"] = {
216709,
},
["Tormented Soul Consume"] = {
216714,
},
["Nether Burst"] = {
1235362,
},
["Ring of Shadows"] = {
216725,
216728,
},
["Excess Power"] = {
216746,
459275,
459276,
459282,
459320,
},
["Summon Withered Exile"] = {
216747,
219220,
223091,
223745,
},
["Summon Withered Berserker"] = {
216750,
},
["Summon Withered Mana-Rager"] = {
216752,
},
["Summon Withered Spellseer"] = {
216753,
},
["Dark Wave"] = {
216756,
216866,
234685,
235047,
235048,
235049,
235050,
},
["Energy Expulsion"] = {
216765,
216766,
216770,
216771,
216772,
386077,
386338,
},
["Specter"] = {
216764,
},
["Legertha Cosmetics"] = {
216778,
},
["Follower: Loren Stormhoof"] = {
216785,
},
["Follower: Rexxar"] = {
216787,
273025,
},
["Follower: Beastmaster Hilaire"] = {
216788,
},
["Follower: Addie Fizzlebog"] = {
216789,
},
["Follower: Hemet Nesingwary"] = {
216790,
},
["Follower: Huntsman Blake"] = {
216791,
},
["Ping Citizen"] = {
216792,
334278,
},
["Follower: Halduron Brightwing"] = {
216793,
},
["Phin Ping - Check House"] = {
216795,
},
["Devour Fanatic"] = {
216797,
216826,
},
["Recall Glaives"] = {
216799,
},
["Stealing Egg"] = {
216800,
216809,
216811,
},
["Riddle of the Land Complete"] = {
216801,
216840,
},
["Wicked Leap"] = {
216808,
},
["Spiritual Projection"] = {
216816,
},
["Ashildir Trapped"] = {
216818,
},
["Summon Construct"] = {
216835,
252240,
313731,
365779,
},
["Conversation - H - Saurfang Flight"] = {
216838,
},
["Riddles Complete"] = {
216839,
},
["Riddle of the Flower Complete"] = {
216841,
216842,
},
["Kick Door"] = {
216844,
217035,
},
["Riddle of Purity Complete"] = {
216845,
216846,
},
["Earthshaking Club"] = {
216847,
},
["Nightborne Soulstone Fel"] = {
216848,
},
["Sacred Duty"] = {
216853,
},
["Devour Locust"] = {
216854,
},
["Guarded by the Light"] = {
216855,
},
["Aura: Vargoth Guardian Removal"] = {
216858,
},
["Fungal Bewilderment"] = {
216859,
},
["Judgments of the Pure"] = {
216860,
217848,
355858,
},
["Credit - Ritual Stone Destroyed"] = {
216863,
},
["Absorb Aethril"] = {
216865,
},
["Grab Flyeater"] = {
216874,
},
["Avatar of Shadow"] = {
216885,
216887,
216888,
},
["Conversation - A - Danath Flight"] = {
216892,
},
["Power of the Light"] = {
216894,
},
["Void Dissolve In"] = {
216900,
252489,
297330,
404172,
1221942,
1227907,
1236915,
1237943,
},
["Timed Damage"] = {
216902,
},
["Mrlglr Love"] = {
216905,
},
["World-Devouring Force"] = {
217039,
},
["Wave of Dread"] = {
216911,
249246,
},
["7.0 Artifacts - Monk - Wyrmtounge - Carrying Grain"] = {
216921,
},
["Drop Grain"] = {
216922,
},
["Follower: Julia Celeste"] = {
216923,
},
["Follower: Delas Moonfang"] = {
216924,
},
["Follower: Arator the Redeemer"] = {
216925,
},
["Follower: Lothraxion"] = {
216926,
},
["The Invasion of Niskara: Fly"] = {
216927,
},
["Withered Commander - Mayhem Mode"] = {
216937,
},
["Withered Commander - Follow Mode"] = {
216938,
},
["Follow Me!"] = {
216942,
},
["Mayhem!"] = {
216943,
216958,
317773,
317789,
319564,
},
["Nightborne Civilian Trust [DNT]"] = {
216949,
},
["Palenquin Costume"] = {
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
["Bearer Front Right"] = {
216959,
},
["Felhound Fledgling"] = {
216962,
224201,
},
["Elemental Resonance"] = {
216964,
216970,
1258895,
},
["Purple Energy Bar"] = {
216966,
},
["Silgryn Transition Guardian Aura"] = {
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
["Summon Palanquin"] = {
216980,
},
["Dancing Fox Aura"] = {
216982,
},
["Eye of the Void Dissolve"] = {
216984,
},
["The Invasion of Niskara: Fade to Black"] = {
216986,
},
["Absorb Unstable Energy"] = {
216998,
381574,
},
["Bestial Choke"] = {
217002,
217007,
},
["Slumber Fog"] = {
217003,
217018,
249235,
249239,
356984,
},
["Res Timer"] = {
217004,
},
["Victim"] = {
217005,
},
["Felplosion"] = {
217013,
},
["Teleport to Legion Ship"] = {
217014,
},
["Teleport to Kyrtos's Lair"] = {
217015,
},
["Amplified Senses"] = {
217016,
},
["Slumber"] = {
229596,
},
["Dulled Senses"] = {
217021,
},
["Antler Gore"] = {
217023,
},
["Call Angry Crowd Minions"] = {
217028,
},
["Specter Vanish"] = {
217038,
},
["Shadow Illusion"] = {
217044,
249242,
},
["Cosmetic - Kathra Explosion"] = {
217047,
},
["Stomp Manafruit"] = {
217056,
217057,
217062,
},
["Judgment Strike"] = {
217058,
},
["Carrying Barrel"] = {
217059,
289024,
},
["Intro Skybox"] = {
217061,
},
["Activating Nightborne Soulstone"] = {
217063,
},
["Sorrowful Snap"] = {
217066,
},
["AI Cast - Empowered Runestone"] = {
217072,
},
["Collect Locust"] = {
217074,
},
["Empowered Runestone"] = {
217077,
},
["Glory Kills"] = {
217078,
},
["Invisible Channel"] = {
217084,
235739,
382195,
},
["Slumber Protection"] = {
217086,
},
["Puncturing Stab"] = {
217091,
},
["Know Your Prey"] = {
217094,
},
["Starving Rage"] = {
217095,
},
["Dazzle"] = {
217096,
},
["The Invasion of Niskara: Step 01 - Summon Artillery Vehicle"] = {
217100,
},
["Fel Vigor"] = {
217101,
},
["Fel Hammer Artillery"] = {
217102,
},
["Carrying Barnacle"] = {
217103,
},
["The Invasion of Niskara: Step 01 - Channel at Artillery Vehicle Facing Target"] = {
217105,
},
["Creeping Mist"] = {
217125,
},
["Cosmetic - Daze (Head Swirl, Looping)"] = {
217120,
},
["Nightmare Thorns"] = {
217124,
},
["Transform Crusader"] = {
217133,
},
["Warm Up For Fury Warrior Acquisition Scenario"] = {
217143,
},
["Start Game"] = {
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
["Lunar Glide"] = {
217155,
},
["The Invasion of Niskara: Step 01 - Legion Devastator - Fel Cannon Effect"] = {
217154,
},
["Ritual"] = {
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
["Jagged Wound"] = {
217157,
311122,
313674,
},
["Jagged Weapons"] = {
217158,
},
["Harpoon Barrage"] = {
217160,
246286,
276198,
276252,
},
["Arcane Rebuke"] = {
217161,
},
["Clear Game"] = {
217162,
},
["Dreamleaf Corruption"] = {
217164,
},
["Know Your Prey - Mechanical"] = {
217168,
},
["Mechanical Hunter"] = {
217170,
},
["Grab Withered"] = {
217179,
220642,
220646,
220648,
},
["Ularogg Cosmetic"] = {
217181,
},
["Torrent of Wind"] = {
217197,
},
["Making Unfortified Arcwine"] = {
217189,
223149,
},
["Vintner Iltheux Fruit Stomp Start Conversation"] = {
217192,
},
["Bonk Wall"] = {
217193,
217195,
},
["Sampling..."] = {
217194,
},
["Nectar Credit"] = {
217199,
},
["Draught Credit"] = {
217201,
},
["Stomp Grapes"] = {
217202,
},
["Add Shadefruit"] = {
217203,
},
["Add Purified Water"] = {
217204,
},
["Add Night Lily"] = {
217205,
},
["Add Pure Water"] = {
217213,
},
["Add Pure Water - First"] = {
217214,
},
["Intensely Sweet"] = {
217215,
},
["Add Grain"] = {
217216,
},
["Add Grain - First"] = {
217217,
},
["Add Smelly Brew"] = {
217219,
},
["Add Smelly Brew - First"] = {
217220,
},
["Empower Lantern"] = {
217223,
217231,
217275,
},
["Add Bananas"] = {
217224,
},
["Add Bananas - First"] = {
217225,
},
["Sour!"] = {
217232,
},
["Intro Jump"] = {
217233,
217234,
},
["Conversation - Helya"] = {
217241,
},
["Monkey King - General Trigger 49"] = {
217244,
},
["Pure Water Credit"] = {
217248,
},
["Pure Water Added"] = {
217251,
},
["Fail - Timeout Failure Text"] = {
217252,
},
["Pure Waters Vapor"] = {
217256,
},
["Teleport - Blackstone Span"] = {
217259,
},
["Thistleleaf - Hold Up Dreamleaf"] = {
217268,
},
["Enter Broken Shore Alliance"] = {
217273,
},
["Fail - Monkey King Says Random Failure Text"] = {
217274,
},
["Grain"] = {
217278,
},
["Grain Credit"] = {
217280,
},
["Making Arcwine Failed"] = {
217281,
},
["Grain Added"] = {
217282,
},
["Ettin Attack Building"] = {
217284,
},
["Smelly Brew"] = {
217286,
},
["Smelly Brew Credit"] = {
217287,
},
["Smelly Brew Vapor"] = {
217288,
},
["Thassarian"] = {
217289,
},
["Smelly Brew Added"] = {
217290,
},
["Margoss' Reputation"] = {
217291,
219392,
},
["Remove Stack of Stomp Grapes"] = {
217292,
223159,
},
["Banana"] = {
217294,
},
["Banana Credit"] = {
217295,
},
["Banana Added"] = {
217296,
},
["The Monkey Kings Challenge - Main"] = {
217297,
},
["Event - Guarm Chomp"] = {
217298,
},
["Summon Monkey King Master"] = {
217302,
},
["Guarm Chomp"] = {
217303,
},
["Follower: Meryl Felstorm"] = {
217305,
},
["Know Your Prey - Beast"] = {
217306,
},
["Beast Hunter"] = {
217307,
},
["Know Your Prey - Demon"] = {
217308,
},
["Summon Margaux"] = {
217309,
},
["Follower: Archmage Vargoth"] = {
217310,
},
["Know Your Prey - Dragon"] = {
217312,
},
["Dragon Hunter"] = {
217313,
},
["Know Your Prey - Elemental"] = {
217314,
},
["Elemental Hunter"] = {
217315,
},
["Know Your Prey - Giant"] = {
217316,
},
["Giant Hunter"] = {
217317,
},
["Know Your Prey - Undead"] = {
217318,
},
["Undead Hunter"] = {
217319,
},
["Know Your Prey - Humanoid"] = {
217320,
},
["Brew Power Meter"] = {
217321,
},
["Humanoid Hunter"] = {
217322,
},
["Trigger Remove Stack of Stomp Grapes"] = {
217323,
},
["Trigger Remove Shadefruit"] = {
217327,
},
["Trigger Remove Purified Water"] = {
217328,
},
["Trigger Remove Night Lily"] = {
217329,
},
["Give Supplies"] = {
217330,
218166,
},
["Brew Complete"] = {
217331,
},
["Brew Complete Aura"] = {
217332,
},
["Abandon Q:42868"] = {
217333,
},
["Fill Brew Power Meter"] = {
217334,
},
["Lower Brew Power Meter"] = {
217336,
217346,
},
["Clear Brew Power Meter"] = {
217337,
},
["Force Cast Failure"] = {
217339,
},
["Vile Webbing"] = {
434828,
439205,
},
["Summon Apata Companion to Fly to Highmountain"] = {
217343,
},
["Teleport - Attacker Starting Location"] = {
217350,
},
["Teleport - Defender Starting Location"] = {
217351,
},
["Arcane Malfunctioning"] = {
217354,
},
["Ashildir Range Trigger"] = {
217358,
},
["Aging Chamber Kill Credit"] = {
217359,
},
["Teleporter Switch Open Visual"] = {
217366,
},
["Ping Margaux 1"] = {
217367,
},
["Overwhelming Nightmare"] = {
217368,
},
["Ping Margaux 2"] = {
217370,
},
["Orchard Kill Credit"] = {
217371,
},
["Ping Margaux 3"] = {
217372,
},
["Distribution Kill Credit"] = {
217374,
},
["Overwhelming Nightmare Visual"] = {
217375,
},
["Sentence to Death"] = {
217376,
217377,
},
["The Final Message"] = {
217378,
217379,
217528,
217566,
217567,
217569,
217570,
},
["Barbed Lunge"] = {
217385,
},
["Soul Missiles"] = {
217386,
233447,
},
["Sentenced to Death"] = {
217389,
},
["The Invasion of Niskara: Step 01 - Legion Devastator - Fel Cannon PC Effect"] = {
217393,
},
["Conversation: Muradin"] = {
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
["Hold Fish"] = {
217400,
267970,
375027,
},
["Throw Fish"] = {
217402,
240780,
240781,
240793,
269927,
373945,
399941,
399943,
},
["Conversation: Falstad"] = {
217411,
217564,
217565,
},
["Arcane Whirl"] = {
225091,
225094,
225095,
},
["Fel Tempest"] = {
217421,
217424,
217729,
217730,
},
["Aging Chamber Acceleration"] = {
217437,
217438,
},
["Summon Tak-Tak's Kite (Blackout Taxi)"] = {
217441,
},
["Fly to Pandaria"] = {
217442,
217444,
},
["Apply Resting - Player is Indoors"] = {
217443,
},
["Test - Current Object Target"] = {
217445,
},
["Reality Tear"] = {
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
1291303,
1291423,
},
["Elya Phase"] = {
217472,
217619,
},
["Collidus the Warp-Watcher's Gaze"] = {
226902,
},
["Hati's Howl"] = {
217475,
217477,
217503,
},
["Throw Shadefruit Visual"] = {
217476,
},
["Fel Subjugation"] = {
217480,
},
["Throw Purified Water Visual"] = {
217482,
},
["Throw Silver Jasmine Visual"] = {
217485,
},
["Summon Felrock Mystic"] = {
217486,
217487,
},
["Summon Felrock Beast Tamer"] = {
217488,
},
["Volatile Tempest"] = {
217491,
217556,
217562,
217575,
},
["Attune Beam: Blue"] = {
217492,
},
["End Game"] = {
217493,
217972,
272069,
},
["Burning Armor"] = {
334417,
},
["Fragment of the Betrayer's Prison"] = {
217500,
},
["Tich Light"] = {
217507,
},
["Fixation"] = {
217508,
},
["The Invasion of Niskara: Step 01 - Summon Fel Bat Rescue Vehicle"] = {
217513,
},
["Bonesnapper"] = {
217515,
217516,
217542,
},
["Pillars of the Dark Portal"] = {
217551,
337096,
},
["The Invasion of Niskara: Step 01 - Felbat Rescue Exit Seat Spell"] = {
217520,
},
["Suramar Demon Reaction Ping - Demon"] = {
217538,
},
["Stone Drake Freed"] = {
217547,
},
["Positioner Child Test"] = {
217552,
},
["Chaotic Felburst"] = {
223428,
},
["Ancient Rage: Fire"] = {
217563,
},
["Bloodtotem Ancestor Cosmetic"] = {
217572,
},
["The Final Message: Abandon Quest"] = {
217576,
},
["Tortured Strike"] = {
217620,
217629,
},
["Brackish Blade"] = {
217582,
217584,
217587,
217588,
},
["Arcane Torment"] = {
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
["Create Shipment - Troop - Warlock - Acolyte - Black Harvest Invokers"] = {
217592,
},
["Build Troop - Warlock A - Black Harvest Invokers"] = {
217594,
},
["Riddles Complete - Maintain"] = {
217606,
},
["Brewmaster - General Trigger 50"] = {
217608,
},
["Teleport To Alliance Stalker"] = {
217614,
228799,
290398,
},
["Nightwell Font - Missile"] = {
217616,
},
["Travel to Temple of the Jade Serpent"] = {
217618,
},
["Knock down"] = {
217621,
},
["Credit - Shield Examined"] = {
217623,
},
["Elya Transform"] = {
217632,
},
["Ovyd's Winter Wrap"] = {
217647,
},
["Nightwell Font - Kill Credit"] = {
217636,
},
["Tome of Illusions: Azeroth"] = {
217637,
},
["Collecting Energy"] = {
217640,
218813,
},
["Tome of Illusions: Outland"] = {
217641,
},
["Tome of Illusions: Northrend"] = {
217644,
},
["Tome of Illusions: Cataclysm"] = {
217645,
},
["Resurrecting Earth"] = {
217648,
},
["Tome of Illusions: Elemental Lords"] = {
217649,
},
["Tome of Illusions: Pandaria"] = {
217650,
},
["Small Ley Crystals"] = {
217652,
},
["Scenario - Summon Summerpetal 1a"] = {
217659,
},
["Elya Books A"] = {
217664,
},
["Elya Books B"] = {
217665,
},
["Scenario - Summon Summerpetal 2"] = {
217666,
},
["Scenario - Summon Monkey King 1a"] = {
217667,
},
["Scenario - Summon Monkey King 2"] = {
217669,
},
["Infuse Arcwine Kill Credit"] = {
217672,
},
["Ping Daglop - Questgiver"] = {
217678,
},
["Empowering"] = {
217679,
222208,
251357,
251581,
251586,
257877,
263653,
276223,
276224,
276225,
280303,
305541,
306817,
309650,
316918,
316920,
321073,
321930,
322332,
322334,
329907,
343291,
343292,
343766,
346298,
349900,
350504,
350516,
350524,
350551,
350620,
350621,
350782,
350783,
350785,
350786,
350787,
350788,
352185,
355654,
355655,
355656,
355657,
355658,
355659,
355660,
359271,
359279,
362547,
362548,
362549,
362550,
362551,
362552,
372868,
372869,
372870,
372871,
372872,
372873,
372874,
407542,
420891,
465339,
469069,
},
["The Invasion of Niskara: Step 02 - Demon Hunters Jump"] = {
217680,
},
["Black Harvest Invokers"] = {
217682,
217683,
217684,
224291,
224292,
224293,
},
["Throw Sausage Impact"] = {
217686,
},
["Credit - Shield Examined (Delay)"] = {
217696,
},
["Summon Nightborne Spy"] = {
217698,
},
["Opalescent Guardian"] = {
217700,
},
["Rendezvous Effect"] = {
217706,
},
["Start Bullet Hell"] = {
217709,
217711,
217712,
217713,
217714,
},
["Tomb of Sargeras VFX"] = {
217717,
},
["Summon Shield Stalker"] = {
217718,
},
["End Bullet Hell"] = {
217720,
},
["_JKL - Transform Test 2"] = {
217722,
},
["Orbital Bombardment"] = {
217734,
217736,
222182,
},
["Cloak of Fel Flames"] = {
217741,
},
["Arcane Tear"] = {
217823,
290014,
},
["Carrying Eggs"] = {
217743,
},
["Depart"] = {
217751,
221360,
},
["Summon Nightborne Sergeant"] = {
217753,
},
["Fel Engine"] = {
217754,
225713,
226226,
235783,
240062,
241764,
241769,
},
["Summon Lieutenant Piet"] = {
217755,
},
["Elvire Talking Head"] = {
217757,
},
["Oculeth Talking Head"] = {
217758,
},
["Vineyard Teleport and Kill Credit"] = {
217759,
},
["Play Hub Scene: Chapter 1"] = {
217760,
},
["Share Arcwine"] = {
217761,
},
["Formula: Tome of Illusions: Elemental Lords"] = {
217762,
},
["Bug Zap"] = {
217763,
},
["Lorcan's Wild Moonshine"] = {
217764,
},
["The Invasion of Niskara: Step 02 - Altruis/Kayn Give the Order Private Conversation"] = {
217767,
},
["Bribe Arluin Credit/Mana Spend"] = {
217772,
},
["Legion Command Center: Engine Plume"] = {
217773,
},
["Devour Mind"] = {
217777,
217778,
},
["Phase Update"] = {
217781,
259239,
332832,
},
["Felfire Bomb"] = {
217785,
},
["Leap on Felbat"] = {
217798,
},
["Summon Julia Celeste"] = {
217799,
224350,
},
["Niskaran Felbat No Rider Peridoic"] = {
217811,
},
["The Fate of Hodir"] = {
217812,
},
["Fu Zan"] = {
217813,
},
["Empowered Leap"] = {
217815,
218028,
1285695,
},
["Wave Event Start Ready"] = {
217816,
},
["Wave Event Conversation"] = {
217817,
},
["Fly to Wandering Isle"] = {
217819,
217820,
},
["Spawn Effects"] = {
217822,
},
["Pickup Trigger Convo"] = {
217829,
},
["Ancient Rage: Frost"] = {
217831,
},
["The Trial at the Temple - Abandon"] = {
217833,
217862,
217863,
217864,
},
["Ancient Rage: Arcane"] = {
217834,
},
["Create Phial of Nightwell Energy"] = {
217843,
},
["Pickup Arcwine Credit"] = {
217845,
},
["Kill Credit: Survival Failed"] = {
217847,
},
["Spirit Pack"] = {
217850,
226888,
},
["Activate CellBlock 3-5x1"] = {
217865,
},
["Open Cell Door"] = {
217881,
},
["Hold Oars"] = {
217882,
217910,
},
["Legendary Power Suppression Aura"] = {
217883,
},
["Aeosera Hidden"] = {
217885,
},
["Clear Aeosera Aura"] = {
217886,
},
["Boundless Quintessence"] = {
218277,
222542,
},
["Raw Energies"] = {
305361,
},
["Nobundo's Ritual"] = {
217896,
},
["Constructing..."] = {
217898,
},
["Start Rowing"] = {
217904,
},
["Stop Rowing"] = {
217906,
},
["Exit Taxi"] = {
217915,
},
["Ping Rowboat"] = {
217918,
},
["Icy Comet"] = {
217920,
},
["Rip Current"] = {
302153,
302170,
1254251,
},
["Hellstomp"] = {
217931,
248506,
},
["Out of Range Indicator"] = {
217932,
228413,
},
["Update Quest Extra data"] = {
217935,
},
["Discard Casks"] = {
217944,
},
["Discard Cask Left"] = {
217945,
},
["Nightmare Spawn"] = {
217953,
218629,
218630,
218632,
},
["Destroy Bottle"] = {
217960,
},
["Call in the Fel Hammer"] = {
217961,
219975,
},
["Kill Credit: New Blood"] = {
217962,
},
["The Invasion of Niskara: Fel Hammer Beam - Channel"] = {
217963,
},
["Fossilized Egg"] = {
217964,
},
["The Invasion of Niskara: Step 05 - Call in the Fel Hammer - Part 2"] = {
217965,
},
["Sentry Spawn Spell"] = {
217971,
},
["Seafoam Cocoon"] = {
217976,
},
["Kneel and Cower"] = {
217977,
},
["Spire Visual Bunny State"] = {
217980,
235533,
},
["Rally the Defenders"] = {
217984,
},
["Tormenting Infection"] = {
217990,
},
["The Invasion of Niskara: Step 06 - Kil'jaeden Base FX & Damaging Area Trigger"] = {
217988,
},
["Wardens: Intro Conversation"] = {
217999,
},
["Retrieve Chest 01"] = {
218002,
},
["Arcanopulse"] = {
299580,
299581,
},
["Velen Interact Dummy"] = {
218007,
},
["Discard Cask Right"] = {
218008,
},
["Wardens: Outro Conversation"] = {
218010,
},
["Crystalline Resonance"] = {
218020,
218021,
},
["Renowned Blades"] = {
218022,
},
["Hero's Honor"] = {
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
["Venomous Spiderling Summoned Spider Spawn"] = {
218073,
},
["Giant Slam"] = {
218077,
},
["Cosmetic ettin throw"] = {
218080,
},
["Moonblade"] = {
218081,
218085,
},
["Gather Chest"] = {
218088,
},
["Pure Nightmare"] = {
218108,
},
["Watcher's Strike"] = {
218109,
254325,
},
["Mince Meat"] = {
218111,
218167,
},
["Detect Overseer Invis"] = {
218116,
},
["Quest Invis"] = {
218119,
245408,
},
["Caravan Escort Death Aura"] = {
218120,
},
["Deepholm Fly In Intro Scene"] = {
218125,
},
["Retrieve Chest 02"] = {
218129,
},
["Arcane Invigoration"] = {
218136,
},
["Retrieve Chest 03"] = {
218139,
},
["Conversation - Gryphon Argument"] = {
218147,
},
["Solar Collapse"] = {
218152,
223734,
},
["Pilgrimage"] = {
218156,
},
["Unearthly Pose"] = {
218158,
},
["Flour Sack"] = {
218171,
},
["Spawn - Replace 2H with 2HL"] = {
218176,
},
["Greater Judgment"] = {
218178,
},
["Further Training"] = {
218182,
218185,
218186,
},
["Destroy Portal"] = {
218184,
220176,
245882,
247315,
},
["Old Bear Trap"] = {
218188,
},
["The Collapse: Teleport Back to Entrance"] = {
218193,
},
["Berserking Helm of Ondry'el"] = {
218196,
},
["Demon Spider"] = {
218202,
},
["Frost Barrage"] = {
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
["Summon Finna Bjornsdottir"] = {
218210,
},
["Finna Torbjornsdottir is near"] = {
218211,
},
["Summon Guard Left"] = {
218212,
},
["Summon Guard Right"] = {
218213,
},
["Summon Ragnvald Drakeborn"] = {
218214,
},
["Summon Guards"] = {
218215,
},
["Ragnvald Drakeborn is near"] = {
218216,
},
["Unleash Energy"] = {
439491,
439492,
439493,
439494,
},
["Aura: Finna Guardian Actions"] = {
218221,
},
["Aura: Ragnvald Guardian Actions"] = {
218223,
},
["Drain Energy"] = {
218224,
},
["Summon Stormbeak"] = {
218227,
223171,
},
["Grappling Hook Rope Effect"] = {
218242,
219382,
219388,
286604,
286620,
414440,
},
["The Invasion of Niskara: Step 07 - Scenario End Client-Side Scene"] = {
218243,
},
["The Invasion of Niskara: Step 05 - Everyone Step Back"] = {
218244,
},
["Arctic Torrent"] = {
218245,
},
["Flrgl Drgl Drgl Grgl"] = {
218250,
218251,
},
["Mask of Arcanists' Fury"] = {
218257,
},
["Meteor Slam"] = {
218258,
},
["Lenses of Spellseer Dellian"] = {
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
["Starcaller Disc"] = {
218269,
},
["Conversation - Skovald Defeated"] = {
218272,
},
["Summon Withered Starcaller"] = {
218276,
},
["Boost 2.0 [Druid|Feral] - Advanced Combat A - Watcher"] = {
218282,
},
["Boost 2.0 [Druid|Feral] - Advanced Combat B - Watcher"] = {
218283,
},
["Conversation - Havi Transform"] = {
218288,
},
["Safeguard Terrified Citizen"] = {
218296,
},
["Flight Path"] = {
218299,
218950,
351457,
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
["Parasitic Fetter"] = {
218357,
219259,
219278,
},
["Lesser Elemental"] = {
218306,
218307,
218308,
},
["Dazzling Blades"] = {
218309,
},
["Greater Elemental"] = {
218313,
218314,
218315,
},
["Conversation Complete"] = {
218316,
218318,
228511,
},
["Fel Rune Channel"] = {
218319,
},
["Ping Celestos"] = {
218320,
},
["The Invasion of Niskara: Step 07 - Teleport to the Fel Hammer"] = {
218323,
},
["Burst Into Flames"] = {
218325,
},
["Advert to Grell"] = {
218328,
},
["Kill Credit: Shadow Council Information"] = {
218330,
},
["Earthcaller"] = {
218331,
218332,
218334,
},
["Ascendant"] = {
218339,
218340,
218341,
},
["Parasitic Fixate"] = {
218342,
},
["Felbat Messaging"] = {
218347,
},
["Bound by Fel"] = {
218354,
248659,
252624,
},
["Veil of Night"] = {
218351,
},
["Green Braid Channel 2"] = {
218355,
},
["Legion Smash"] = {
218359,
},
["Fragment of Argus"] = {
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
["Curse of the Crooked Tree"] = {
218367,
},
["Rafting Visual, Fishing Barrel, Shadowy"] = {
218370,
},
["Alynrus' Fishing Raft"] = {
218371,
},
["The Invasion of Niskara: Step 07 - Illidari Teleport Out Visual"] = {
218372,
},
["Artifact Upgrade Transition Test - 1 - Windwalker"] = {
218373,
},
["Artifact Upgrade Transition Test - 2 - Brewmaster"] = {
218374,
},
["Artifact Upgrade Transition Test - 3 - Frost DK"] = {
218376,
},
["Val'sharah - Fall of the Awakened Scene - Wrap Up Event"] = {
218378,
},
["Luraura's Gift"] = {
218379,
},
["Shaman Class Hall to Silithus"] = {
218380,
},
["Silithus to Shaman Class Hall"] = {
218381,
},
["Rauren Cosmetic Singing"] = {
218383,
},
["Bite Frenzy"] = {
218385,
218401,
},
["Light's Call"] = {
218391,
218392,
},
["Barracks Door"] = {
218393,
},
["Travel to the Deepholm with Mylra"] = {
218394,
},
["Force Player to Cast Deepholm Fly In Intro Scene"] = {
218395,
},
["Portal: Violet Hold"] = {
218398,
},
["Severing Shot"] = {
218399,
218417,
},
["Force Player to Cancel Fade to Black"] = {
218400,
},
["Boost 2.0 [Monk|Wind] - Advanced Combat A - Watcher"] = {
218402,
},
["Boost 2.0 [Monk|Wind] - Advanced Combat B - Watcher"] = {
218403,
},
["Panic in the Streets"] = {
218405,
},
["Empty Vessel"] = {
218411,
},
["Channel Essence"] = {
218414,
},
["Prism Thing"] = {
218418,
},
["Conversation: Khadgar Speech"] = {
218421,
},
["Fel Marred Corpse"] = {
218423,
229744,
229745,
},
["Controlled Chaos"] = {
218447,
1276816,
},
["Ysera Post-Corrupted"] = {
218440,
},
["Protective Vortex"] = {
218441,
},
["Flight Intro Complete - Cue Thrall"] = {
218443,
},
["Palanquin Halt"] = {
218445,
},
["Jump Charge from Palanquin"] = {
218446,
},
["Contained"] = {
218452,
378278,
},
["Retrieve Chest 04"] = {
218455,
},
["Retrieve Chest 05"] = {
218458,
},
["Retrieve Chest 06"] = {
218460,
},
["Retrieve Chest 07"] = {
218462,
},
["Retrieve Chest 08"] = {
218465,
},
["Retrieve Chest 09"] = {
218468,
},
["Retrieve Chest 10"] = {
218471,
},
["Retrieve Chest 11"] = {
218473,
},
["Retrieve Chest 12"] = {
218475,
},
["Retrieve Chest 13"] = {
218478,
},
["Retrieve Chest 14"] = {
218480,
},
["Retrieve Chest 15"] = {
218482,
},
["Retrieve Chest 16"] = {
218485,
},
["Retrieve Chest 17"] = {
218487,
},
["Retrieve Chest 18"] = {
218489,
},
["Portal: Highmountain"] = {
218490,
},
["Ready For Interaction"] = {
218491,
},
["Despawn Barracks"] = {
218493,
},
["Jeremy's LFG Dungeon Teleport"] = {
218495,
},
["Destroy Barracks"] = {
218496,
227775,
},
["Trapped Sandpiper"] = {
218497,
},
["Jump-Capable: Teleport to Command Center @ Felsoul Hold"] = {
218499,
},
["Recursive Strikes"] = {
218502,
218503,
218508,
225736,
225739,
},
["Reset Game"] = {
218511,
},
["Predatory Leap"] = {
218514,
218515,
},
["Legion Image"] = {
218517,
},
["Kill Makeshift Ballista"] = {
218518,
},
["Anvil Strike"] = {
218524,
408533,
410264,
},
["Geomancer"] = {
218525,
218526,
218527,
},
["Out of Bounds Trigger"] = {
218530,
1278912,
},
["Dark Storm Cosmetic"] = {
218536,
221588,
221600,
},
["Out of Bounds Teleport Cosmetic"] = {
218544,
1278911,
},
["Guise of Jergosh"] = {
218545,
},
["Death Knight - Mograine"] = {
218547,
218550,
},
["Crushing Waters"] = {
218556,
268029,
287521,
287524,
440296,
},
["Soul Skin"] = {
218565,
218567,
},
["Fel Skin"] = {
218566,
},
["Doom, Doubled"] = {
218571,
218572,
},
["Kanthor's Final Stand"] = {
218578,
},
["Bubble Stun"] = {
218579,
218582,
},
["Aeosera Rescue Conversation"] = {
218590,
},
["Bat - General Trigger 5 to Passengers"] = {
218591,
},
["Remove Crooked Tree Curse"] = {
218593,
},
["Heavy Chain"] = {
218597,
},
["Bat Vision"] = {
218598,
},
["Bat - General Trigger 10 to Boss"] = {
218600,
},
["Mana Collector Beam"] = {
218601,
},
["Fury of the Bearmantle"] = {
218602,
218803,
311736,
},
["Rift of Aln Fog"] = {
218606,
},
["Tiger Claws"] = {
218607,
},
["Swimmer Teleport"] = {
218611,
225595,
290399,
290401,
},
["Feed the Demon"] = {
218612,
},
["Fel Smash"] = {
241189,
},
["Summon Tak-Tak's Kite"] = {
218623,
},
["Stage 2 Scene"] = {
218626,
224947,
},
["[DND]"] = {
218628,
},
["Rakeesh Commands Minions"] = {
218634,
},
["Stage 2 Far Sight"] = {
218636,
224983,
},
["Destructive Flames"] = {
218651,
248767,
},
["Marksmen"] = {
218646,
218647,
218648,
},
["Create Shipment - Troop - Hunter - Marksmen"] = {
218653,
},
["Build Troop - Hunter Marksmen"] = {
218655,
},
["Charred Flesh"] = {
264002,
336639,
336640,
},
["Last, But Not Least: Quest Accept Private Conversation"] = {
218658,
},
["Create Shipment - Troop - Hunter - Rangers"] = {
218661,
},
["Build Troop - Hunter Rangers"] = {
218662,
},
["Trackers"] = {
218663,
218664,
218665,
},
["Rangers"] = {
218666,
218667,
218668,
},
["Charred"] = {
413904,
467454,
},
["Champion: Garona Halforcen"] = {
218670,
},
["Lava Waves"] = {
218674,
248761,
},
["Champion: Allari the Souleater"] = {
218681,
},
["Champion: Jace Darkweaver"] = {
218682,
},
["Felspike Eruption"] = {
218683,
},
["Water Elemental"] = {
218689,
218690,
218691,
},
["Arcane Golem"] = {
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
["Apprentice"] = {
218699,
218700,
218701,
},
["Conjurer"] = {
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
["Summon Aeosera Mount"] = {
218707,
},
["Refreshment Table"] = {
218708,
},
["Create Shipment - Troop - Druid - Treant"] = {
218709,
},
["Build Troop - Druid Treant"] = {
218710,
},
["Natural Living"] = {
218711,
},
["Cancel Aeosera Aura"] = {
218712,
},
["Treant"] = {
218716,
218717,
218718,
},
["Dryad"] = {
218719,
218720,
218721,
},
["Keeper of the Grove"] = {
218722,
218723,
218724,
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
["Silver Hand Squire"] = {
218729,
218730,
218731,
},
["Silver Hand Phalanx"] = {
218732,
218733,
218734,
},
["Silver Hand Knight"] = {
218735,
218736,
218737,
},
["Silver Hand Champion"] = {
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
["I Am the Slayer!: Private Conversation"] = {
218754,
},
["Nexus Vault Exit"] = {
218764,
},
["Fel-Forging"] = {
218770,
218771,
218775,
218776,
218777,
221900,
221901,
221902,
},
["Scrolls of Meitre"] = {
218773,
},
["Ready to be Collected"] = {
218779,
},
["Valarjar Aspirants"] = {
218781,
218782,
218783,
},
["Stormforged Valarjar"] = {
218784,
218785,
218786,
},
["Shieldmaiden"] = {
218787,
218788,
218789,
},
["Valkyra Shieldmaiden"] = {
218790,
218791,
218792,
},
["Blood Sweat"] = {
218799,
},
["Fiery Visual"] = {
218802,
223748,
},
["Elune's Redemption"] = {
218805,
},
["Call of Night"] = {
218820,
218821,
220249,
220250,
220251,
},
["_JKL - Pause Idle Animation"] = {
218808,
},
["Summon Terrorfiend Bat"] = {
218810,
218811,
},
["Storm Leap"] = {
218814,
},
["Storm's Reach Greatstag Mount"] = {
218815,
},
["Ley Line Node"] = {
218817,
},
["Dragon Attack Conversation"] = {
218818,
},
["Collect Ley Energy"] = {
218819,
218830,
},
["Gaze of the Val'kyr"] = {
218822,
218834,
218835,
218836,
218850,
218877,
},
["Trial by Combat"] = {
218826,
},
["Ley Energy Already Collected"] = {
218827,
},
["Activate all Ley Line Nodes"] = {
218828,
},
["Force Player to Play Dragon Attack Conversation"] = {
218833,
},
["Deactivate All Ley Line Nodes"] = {
218839,
},
["Boost 2.0 [DeathKnight|Unholy] - Advanced Combat A - Watcher"] = {
218840,
},
["Boost 2.0 [DeathKnight|Unholy] - Advanced Combat B - Watcher"] = {
218841,
},
["Activate Illusions"] = {
218843,
218848,
},
["Open Door"] = {
218846,
218863,
218864,
218865,
218867,
218868,
222329,
230980,
254073,
286415,
340866,
},
["Energy Full"] = {
218847,
},
["Needlerock Wrapup Conversation"] = {
218849,
},
["Cosmetic Arrival"] = {
218852,
},
["Boost 2.0 - Player Death Fake"] = {
218854,
},
["Tempest Rush"] = {
218855,
218856,
218857,
},
["Clairvoyance"] = {
218869,
},
["Kill Credit - Objective Complete"] = {
218870,
},
["End Clairvoyance"] = {
218873,
},
["Chen Stormstout"] = {
218874,
218876,
},
["Scry"] = {
218879,
218942,
321374,
1223477,
1230351,
1231326,
},
["Open Door FX"] = {
218881,
},
["Trigger - Monkey King Summon"] = {
218882,
},
["Trigger - Summerpetal Summon"] = {
218883,
},
["Storm's Reach Warbear Mount"] = {
218891,
},
["Read Coded Message"] = {
218893,
},
["PvP Adventure Ground Mount"] = {
218901,
},
["Focused War Effort"] = {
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
["Barrel Roll"] = {
218911,
218920,
401677,
1256058,
},
["Ashtongue Warrior"] = {
218914,
218915,
218916,
},
["Naga Myrmidon"] = {
218917,
218918,
218919,
298291,
},
["Illidari Adept"] = {
218921,
218922,
218923,
},
["Illidari Fury"] = {
218924,
218925,
218926,
},
["Ending Conversation"] = {
218929,
},
["Empowered Chaos Nova"] = {
218930,
219824,
219846,
},
["Blades of Frost"] = {
218931,
},
["Twinblades of the Deceiver"] = {
218932,
218933,
218936,
},
["Leystation Final Beam"] = {
218935,
},
["Flail"] = {
218943,
240854,
240862,
258203,
275168,
289539,
317511,
},
["Illusory Snare"] = {
218944,
218948,
223311,
},
["Initialize Timirgos"] = {
218945,
},
["Clear Timirgos"] = {
218946,
},
["Warm Up Deepholm Scenario"] = {
218949,
},
["A Time to Reflect Kill Credit"] = {
218952,
},
["Ley Station Beam High"] = {
218957,
},
["Stormtalon"] = {
218964,
},
["Mylune's Melody"] = {
218965,
219192,
},
["Raise Ghouls"] = {
218968,
},
["Mylune's Melody - Critter Summon"] = {
218976,
},
["Glyph of the Crimson Shell"] = {
218979,
},
["Fragile Painting"] = {
218986,
},
["Oakheart Auto Attack Sounds"] = {
218987,
218993,
},
["Glyph of the Chilled Shell"] = {
218989,
},
["PvP Adventure Flying Mount"] = {
218994,
},
["Conversation - D-Block Intro"] = {
218995,
},
["Raise Ghouls - Aura"] = {
219005,
},
["Flame Fissure"] = {
219056,
},
["Sheepstick Transform"] = {
219021,
},
["Resolute Armor"] = {
219024,
},
["Vulnerable Armor"] = {
219025,
},
["Blood Rush"] = {
219033,
219034,
219035,
465237,
465240,
1236822,
},
["Void Sucking Portal"] = {
219036,
},
["Mother's Embrace"] = {
227351,
},
["Tracking the Tideskorn: Abandon"] = {
219050,
228622,
},
["Wall Hook Visual"] = {
219063,
},
["Ride Artillery Vehicle"] = {
219066,
},
["Summon Eye Beam Stalker"] = {
219067,
219074,
},
["FIRE!"] = {
219072,
219080,
},
["Spinning Salvo"] = {
219081,
},
["Mylune's Melody - AoE Critter Check"] = {
219082,
},
["Port to Cave"] = {
219086,
},
["Port to Land"] = {
219089,
},
["Glyph of the Forest Path"] = {
219093,
},
["Increase Power"] = {
219096,
},
["Decrease Power"] = {
219097,
},
["Mylune's Melody - AoE Critter Despawn"] = {
219099,
},
["Razor Shield"] = {
219115,
219122,
},
["Enraged Roar"] = {
219121,
},
["Cosmetic Portal Visual"] = {
219124,
},
["Artillery Target"] = {
219127,
},
["Overpowering Swipe"] = {
219128,
222469,
},
["Clear Artillery Target"] = {
219130,
},
["Pool of Grace"] = {
219136,
},
["Devour Crane"] = {
219137,
},
["Activate Fel Crystal"] = {
219144,
},
["Junk Toss"] = {
219146,
},
["Attract Mal'Dreth"] = {
219148,
},
["Kobold Scavenger Cosmetic"] = {
219149,
},
["Grimm Mask"] = {
219150,
221071,
},
["Siphon Fel Energy"] = {
219151,
},
["Fel Might"] = {
219153,
},
["Ghouls"] = {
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
["Glyph of the Dire Stable"] = {
219183,
},
["Ebon Knights"] = {
219185,
219186,
219187,
},
["Ebon Champions"] = {
219188,
219189,
219191,
},
["Claw Slam"] = {
278371,
},
["Dire"] = {
219197,
},
["Glittering Blast"] = {
219200,
219204,
219205,
219206,
219207,
277464,
},
["Summon Faerie Dragons"] = {
219201,
},
["Hold Rifles"] = {
219208,
},
["Emerald Charge"] = {
219210,
219261,
},
["Summon Keeper Remulos"] = {
219211,
},
["Glyph of Critterhex"] = {
219213,
},
["Windrunning"] = {
219222,
219223,
},
["Velen Commands Light's Chosen"] = {
219224,
},
["The Raven's Eye: Chat Emote from Quest Accept Conversation"] = {
219225,
},
["Gold Coin"] = {
219232,
1214649,
},
["Gold Coin Arc"] = {
219236,
},
["Bloody Ricochet"] = {
219237,
219239,
219240,
219242,
},
["Blackened Blade"] = {
219238,
},
["Shadow Double"] = {
219251,
},
["Tile"] = {
219246,
219250,
219262,
251308,
251313,
272971,
},
["Helm Aura"] = {
219273,
},
["Mayhem Fixate"] = {
219274,
},
["Left Shoulder"] = {
219276,
},
["Right Shoulder"] = {
219277,
},
["Armored Up!"] = {
219279,
434522,
},
["Scenario Start Conversation"] = {
219280,
},
["Goal Reached"] = {
219295,
225461,
230336,
251307,
},
["Armored Up Handler"] = {
219298,
},
["Theives"] = {
219300,
219301,
219302,
},
["Defias Bandits"] = {
219303,
219304,
219305,
},
["Ironwilled Charge"] = {
219307,
},
["Velen Objective Update"] = {
219309,
},
["Recently Summoned Taran Zhu"] = {
219311,
},
["Helm Aura Missile"] = {
219312,
},
["Create Shipment - Troop - Rogue - Defias Thieves"] = {
219313,
},
["Build Troop - Rogue - Defias Thieves"] = {
219314,
},
["Left Shoulder Aura Missile"] = {
219317,
},
["Right Shoulder Aura Missile"] = {
219318,
},
["Duelists"] = {
219319,
219320,
219321,
},
["Pirates"] = {
219322,
219324,
219326,
},
["Create Shipment - Troop - Rogue - Duelists"] = {
219330,
},
["Build Troop - Rogue - Duelists"] = {
219332,
},
["Under the Table"] = {
219337,
},
["Teleport: Baradin Hold"] = {
219338,
},
["Bullet Hell Field"] = {
219342,
},
["7.0 - Class Hall - All - Armaments"] = {
219343,
},
["Bone Gnasher"] = {
219346,
219347,
},
["Maternal Instinct"] = {
219370,
},
["Call to the Eagles"] = {
219376,
219377,
219380,
},
["Eye of Dalaran Visual"] = {
219391,
},
["Eagle Dive"] = {
219397,
390253,
390278,
},
["Commander's Valor"] = {
219410,
219565,
219567,
219568,
219634,
219650,
},
["Dimension Ripper"] = {
219415,
457025,
},
["Failure"] = {
219420,
259471,
271695,
},
["Mark of the Punisher"] = {
219427,
219428,
219429,
219433,
},
["The Raven's Eye: Private Conversation"] = {
219438,
},
["Explosive Orb"] = {
219462,
249439,
},
["Shardmaiden Channel"] = {
219465,
},
["Eternal Unrest: Ghost Spawn Visual"] = {
219473,
},
["Streetsweeper"] = {
219475,
219477,
219482,
219483,
219496,
},
["Disposable Winter Veil Suit"] = {
219485,
222368,
},
["Illusions Explode Area Trigger"] = {
219489,
},
["Illusion Blow Self Up"] = {
219491,
},
["Cosmetic Exit"] = {
219499,
},
["Cosmetic Arrival No Portal"] = {
219500,
},
["Deepholm Fly-In - Cancel Scene"] = {
219501,
},
["Gathering the Dreamweavers: Abandon"] = {
219508,
},
["Glyph of Crackling Ox Lightning"] = {
219510,
},
["Artifact Upgrade Transition Test - 4 - Arms Warrior"] = {
219516,
},
["Rakeesh Reacts to Portals"] = {
219517,
219667,
},
["Impin' Ain't Easy"] = {
219519,
},
["Summon Felbound Wrathlord"] = {
219541,
219576,
},
["Venomous Claws"] = {
255754,
},
["Phased Arluin Greeting"] = {
219526,
},
["Light Pillar"] = {
219538,
},
["Throw Nightmare Blob"] = {
219539,
219545,
219566,
},
["Arluin Completion Dialog"] = {
219543,
},
["Arluin Start Dialog"] = {
219547,
},
["Niskara - Odyn - Talking Head 01"] = {
219550,
},
["Conversation - Aegis Turn-In"] = {
219552,
},
["Tormenting Foliage"] = {
219554,
219579,
},
["Glyph of Yu'lon's Grace"] = {
219557,
},
["Yu'lon's Grace"] = {
414131,
},
["Search for Timirgos"] = {
219564,
},
["Throw Junk"] = {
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
["Image of Mimiron Dummy Aura"] = {
219570,
},
["Shadow Drool"] = {
219577,
},
["That One's Mine!"] = {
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
["Blasted Trogg Effect"] = {
219587,
},
["Foundational Collapse"] = {
219591,
219600,
},
["Unlock Mimiron Quests"] = {
219599,
},
["Snow Plow"] = {
219601,
219602,
219610,
219612,
219625,
},
["Valarjar Dungeon Boss Reputation"] = {
219605,
},
["Blast Troggs"] = {
219606,
},
["Highmountain Tribe Dungeon Boss Reputation"] = {
219607,
},
["Wardens Dungeon Boss Reputation"] = {
219609,
},
["Ley Infusion"] = {
219611,
219836,
},
["Near Rax Aura"] = {
219613,
},
["Haywire!"] = {
219614,
219623,
219628,
219629,
243926,
},
["Boost 2.0 [All] - On Talk to Paragon"] = {
219615,
},
["Create Shipment - Troop - Warlock - Imp - Imp Tutorial"] = {
219621,
},
["Experimental Potion"] = {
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
["Snowglobe"] = {
219624,
246235,
246236,
253969,
253973,
},
["Light the Fuse"] = {
268412,
428464,
441545,
},
["H-AV-0C Rockets"] = {
219838,
},
["Doom!"] = {
219642,
},
["DOOOOOOOOOOOM!!!!!"] = {
219649,
},
["Ulduar Final Boss Conversation"] = {
219658,
},
["Giving Parts"] = {
219662,
},
["Heroic Weapons"] = {
219663,
222351,
},
["Give Essence Swapper"] = {
219664,
},
["Harnessed Corruption"] = {
219665,
},
["Plant the Charge"] = {
219666,
},
["Addie Fizzlebog"] = {
219671,
},
["Crystal State"] = {
219672,
247715,
},
["Glyph of Flash Bang"] = {
219678,
},
["Cancel Eye Aura"] = {
219684,
},
["Cosmetic Nightborne Small Arcane Bomb"] = {
219685,
},
["Summon Nightmare Crystal"] = {
219695,
},
["Eredar Sorcerer Vehicle Visual"] = {
219696,
},
["Emmarel's Assault"] = {
219699,
},
["Summon Emmarel Shadewarden"] = {
219700,
},
["Deciphering the Letter: Client-Side Scene"] = {
219701,
},
["Summon Sisters"] = {
219703,
219704,
},
["Demonic Portal to Dalaran"] = {
219705,
221318,
},
["Conversation - End Scenario"] = {
219706,
219927,
},
["Legion Invader Spawn Visual (Sisters)"] = {
219709,
},
["Timeworn Artifact Turn-in"] = {
219710,
},
["Darkened Earth"] = {
219717,
},
["Grasp of Horror"] = {
219719,
219720,
},
["Dropping Some Eaves"] = {
219722,
},
["Campaign: Tutorial - Troops Built"] = {
219728,
},
["Build Troop - Imp - Tutorial"] = {
219732,
},
["Nature's Charge"] = {
219733,
219734,
},
["Create Shipment - Troop - Shaman - B - Lesser Elementals Tutorial"] = {
219743,
},
["Glyph of Mana Touched Souls"] = {
219744,
},
["Build Troop - Shaman - Lesser Elementals Tutorial"] = {
219745,
},
["Conversation: Helcular"] = {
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
["Follower: Calia Menethil"] = {
219756,
},
["Follower: High Priestess Ishanah"] = {
219757,
},
["Follower: Zabra Hexx"] = {
219758,
},
["Follower: Yalia Sagewhisper"] = {
219759,
},
["Follower: Lightspawn"] = {
219761,
},
["Follower: Mariella Ward"] = {
219762,
},
["Follower: Natalie Seline"] = {
219763,
},
["Follower: Alonsus Faol"] = {
219764,
},
["Create Shipment - Troop - Monk - Niuzao - Ox Initiate Tutorial"] = {
219765,
},
["Build Troop - Student of Niuzao - Ox Initiate Tutorial"] = {
219766,
},
["Valewalker Conversation 2"] = {
219768,
},
["Valewalker Conversation 3"] = {
219769,
},
["Valewalker Conversation 4"] = {
219770,
},
["Valewalker Conversation 1"] = {
219771,
},
["Create Shipment - Troop - Warrior - Valajar Aspirant Tutorial"] = {
219776,
},
["Build Troop - Warrior - Valajar Aspirant Tutorial"] = {
219777,
},
["Summon Valewalker"] = {
219778,
},
["March of the Damned"] = {
280011,
280143,
280149,
363116,
363133,
1316728,
1316797,
},
["March of the Damned Immunity"] = {
219780,
},
["Create Shipment - Troop - Rogue - Bandits  Tutorial"] = {
219781,
},
["Build Troop - Rogue - Bandits Tutorial"] = {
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
["Underflight"] = {
219794,
219795,
},
["Create Shipment - Troop - Demon Hunter - Ashtongue Warriors Tutorial"] = {
219796,
},
["Build Troop - Demon Hunter - Ashtongue Warriors Tutorial"] = {
219797,
},
["Tainted Eruption"] = {
219800,
219804,
},
["Create Shipment - Troop - Death Knight - Ghouls Tutorial"] = {
219801,
},
["Build Troop - Death Knight - Ghouls Tutorial"] = {
219802,
},
["Absorb Leystones"] = {
219813,
},
["Short-fused Bomb"] = {
219817,
219997,
220000,
},
["Boat Area Trigger"] = {
219822,
},
["Cosmetic Nightborne Large Arcane Bomb"] = {
219825,
},
["I'm on a Boat!"] = {
219828,
},
["Warlock Scepter Scene"] = {
219829,
},
["Might of the Silver Hand"] = {
219853,
},
["Purified Ghost Ascend"] = {
219857,
},
["Find Victim"] = {
219867,
},
["Found Victim"] = {
219868,
},
["Kill Credit: Listened to Gul'dan"] = {
219870,
},
["Jump to Victim"] = {
219872,
},
["Aura of Reverence"] = {
219873,
},
["Fly to Finale"] = {
219877,
219917,
},
["Acolyte"] = {
219878,
219879,
219880,
},
["Plant Dream Seed"] = {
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
["Zealot"] = {
219896,
219897,
219898,
},
["Dark Zealot"] = {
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
["Aura of Defilement"] = {
219909,
},
["Defilement"] = {
219911,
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
["Portal Overload"] = {
219920,
219923,
},
["Throw Vegetable"] = {
219921,
},
["Throw Veggie Vehicle"] = {
219922,
},
["Veggie Impact"] = {
219924,
},
["Stew Splash"] = {
219925,
},
["Hold Veggie"] = {
219928,
},
["Reload"] = {
219929,
287766,
386921,
461796,
464587,
},
["Cancel Hold Veggie"] = {
219931,
},
["Throw Crabs Vehicle"] = {
219933,
},
["Throw Crab"] = {
219935,
},
["Crab Impact"] = {
219936,
},
["Hold Crab"] = {
219937,
},
["Cancel Hold Crab"] = {
219938,
},
["Valewalker Conversation 5"] = {
219942,
},
["Throw Grain Vehicle"] = {
219945,
},
["Throw Hearty Grains"] = {
219946,
},
["Grain Impact"] = {
219947,
},
["Hold Grains"] = {
219948,
},
["Cancel Hold Grains"] = {
219949,
},
["Maintain Valewalker Summon"] = {
219953,
},
["Ping Valewalker 1"] = {
219954,
},
["Ysera Malfurion Conversation"] = {
219955,
},
["Ping Valewalker 2"] = {
219956,
},
["Broken Mind"] = {
219963,
},
["Launch Quest: Mother Ozram"] = {
219969,
},
["Artifact Knowledge Research"] = {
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
["Consume Charred Locket"] = {
219977,
},
["Fel Pyroblast"] = {
219980,
},
["Forcecast Fel Pyroblast"] = {
219981,
},
["Vile Rake"] = {
219987,
},
["Summon Cannoneer Dargal"] = {
219989,
220009,
228199,
},
["Summon Commander Jarod Shadowsong"] = {
219993,
219994,
220055,
220056,
226685,
226686,
},
["Cosmetic Cannibalize"] = {
219996,
225476,
},
["Chronicler"] = {
219998,
},
["Drop Static Traps"] = {
220002,
220003,
},
["Arcane Attunement"] = {
220004,
},
["Frost Attunement"] = {
220007,
411649,
},
["Magic Bubble"] = {
220014,
},
["Null-Magic Barrier"] = {
220015,
},
["Floating Flight Bubble"] = {
220019,
228185,
},
["Iadreth Ping - In Combat"] = {
220020,
},
["Underbelly Banquet"] = {
220025,
},
["The Magic of Flight"] = {
220023,
},
["End Quest"] = {
220026,
228899,
230407,
230900,
},
["Cancel Summoned Jace"] = {
220028,
},
["Explosive Blast (Long)"] = {
220029,
},
["Explosive Blast (Medium)"] = {
220030,
},
["Explosive Blast (Short)"] = {
220031,
},
["Iadreth Ping - Banter"] = {
220033,
},
["Recover Arcane Artifact"] = {
220034,
},
["Arcane Artifact"] = {
220035,
},
["Goat Eating"] = {
220036,
},
["Conversation: Communication Orbs"] = {
220038,
},
["Restore Barrier"] = {
220039,
},
["Drift Barrier"] = {
220041,
},
["Drogbar Fishing Vendor Cosmetic"] = {
220042,
},
["Remove Barrier Auras"] = {
220054,
},
["Summon Jarod and Mount"] = {
220057,
},
["Image of Khadgar"] = {
220061,
},
["Enhanced Illusion"] = {
220063,
},
["Timeworn Strand Artifact Heartbeat"] = {
220068,
},
["Timeworn Artifact"] = {
220069,
},
["The Statue Awakens"] = {
220072,
},
["Void Slime"] = {
1246983,
},
["Ping Boros"] = {
220077,
},
["Spellbreak"] = {
220081,
},
["Conversation - Rogers Walk"] = {
220090,
220091,
},
["Frost Empowerment"] = {
220092,
},
["Fire Empowerment"] = {
220093,
},
["Multi-Shot Cover"] = {
220096,
},
["Emmarel Shadewarden AoE Dummy"] = {
220099,
},
["Arcane Exposure"] = {
1292204,
1298978,
},
["Ratstallion Harness"] = {
220124,
220218,
},
["Archmage Modera's Assistance"] = {
220126,
},
["Crackling Tempest"] = {
220130,
},
["Detonator"] = {
220131,
},
["Placing Bombs"] = {
220137,
220215,
220216,
220217,
474546,
1233414,
},
["Event - Salute Dragoons"] = {
220142,
},
["Collossal Strike"] = {
220145,
},
["Spiral Slice"] = {
220148,
},
["A Burning Distraction: Explosive Timer"] = {
220149,
},
["Putterfish"] = {
220153,
},
["Shrieking Leap"] = {
220163,
220167,
},
["Champion: Valeera Sanguinar"] = {
220172,
},
["Cross Shift"] = {
220175,
},
["Cover of Shadows"] = {
220180,
},
["Summon Speeder"] = {
220182,
},
["Nobundo Call for Help"] = {
220183,
},
["GoGoGo!"] = {
220185,
322447,
},
["Nythendra Targeting Aura"] = {
220189,
},
["Cross Slash"] = {
220204,
},
["Arctic  Slam"] = {
220199,
},
["Parachute Pack Visual"] = {
220202,
},
["Fillet"] = {
220205,
449567,
},
["Nobundo Interact"] = {
220206,
},
["Rewind"] = {
421554,
436146,
436147,
436149,
442583,
},
["Ratstallion Harnesses"] = {
220208,
},
["Threat Buff"] = {
220209,
1283720,
},
["Millhouse Manastorm"] = {
220213,
},
["Rending Snap"] = {
220222,
},
["Heir Kill Credit W/Validator"] = {
220223,
},
["Heir Kill Credit - Force Cast"] = {
220224,
},
["Glyph of Fel Wings"] = {
220225,
220228,
},
["Fel Wings"] = {
231981,
},
["Glyph of Fel-Enemies"] = {
220240,
},
["Glyph of Shadow-Enemies"] = {
220244,
},
["Play Scene: Cenarius Lost"] = {
220254,
},
["Nightmare Dissolve - Cenarius Scene"] = {
220270,
},
["Conversation - Sylvanas Walk"] = {
220271,
220290,
},
["A Burning Distraction: Client-Side Scene"] = {
220272,
227076,
},
["Sylvanas Talking"] = {
220274,
},
["Sylvanas Talking Stop"] = {
220275,
},
["Summon Jetsam Stalker"] = {
220277,
},
["Glyph of Burnout"] = {
220279,
},
["Free For All PvP"] = {
220282,
},
["Rogue Sprint Drop Smoke Periodic"] = {
220284,
},
["Faction Driver"] = {
220286,
},
["Murloc Mind Control"] = {
220292,
},
["Rescue Yalia"] = {
220294,
},
["Jetsam"] = {
220295,
},
["Event - Tattersail Talk"] = {
220296,
},
["Xuen Ruins Intro Conversation 01"] = {
220319,
},
["Xuen Ruins Intro Conversation 02"] = {
220320,
},
["Xuen Ruins Intro Conversation 03"] = {
220321,
},
["Xuen Ruins Intro Conversation 04"] = {
220322,
},
["Xuen Ruins Intro Conversation 05"] = {
220323,
},
["Chew Cage"] = {
220326,
},
["Diving Talons"] = {
220332,
220333,
220336,
},
["Fel Energy Barrier Aura"] = {
220334,
220353,
},
["Reset Bonus Objectives"] = {
220345,
220466,
375900,
},
["Jagged Debris"] = {
220352,
},
["Skarn Death"] = {
220355,
},
["Mark of the Crane"] = {
220357,
228287,
},
["Cyclone Strikes"] = {
220358,
},
["The Captive Spymaster: Summon Taoshi"] = {
220359,
},
["Taoshi"] = {
220360,
},
["AI Cast - Cursed Coins"] = {
220363,
},
["Curse of the Helmouth"] = {
220366,
},
["Double Claw"] = {
220372,
220376,
},
["Getsam Cosmetic"] = {
220373,
},
["Demonic Portal to Krasus Landing"] = {
220374,
},
["Reset Bonus Objectives to Zero"] = {
220375,
},
["Brood Expansion"] = {
220377,
220386,
220416,
},
["7.0 - Class Hall - All - Seal of Fate"] = {
220380,
},
["Getsam Cosmetic Radius"] = {
220382,
},
["Call Undulating Boneslime"] = {
220385,
},
["Kalec Arrives"] = {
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
["Captain's Call"] = {
220399,
220400,
220401,
220402,
220406,
},
["Stream of Corruption"] = {
220403,
},
["Hungover"] = {
220404,
},
["Puzzle Box"] = {
220407,
},
["The Captive Spymaster: Clear Vanish Cooldown"] = {
220408,
},
["Helya's Boon"] = {
220409,
220411,
220414,
277062,
277063,
356892,
},
["Puzzling"] = {
220410,
},
["Ride Bolas Launcher"] = {
220413,
},
["Cleaving Claws"] = {
220418,
},
["Quest Starter"] = {
220423,
},
["Boost 2.0 - Healer - Cleanse Infantry Special"] = {
220424,
},
["Boost 2.0 - Cleanse Me"] = {
220425,
},
["Claw Pound"] = {
220426,
},
["Inspire Crew"] = {
220428,
220431,
},
["Activate Summoning Key"] = {
220430,
},
["Summon Rare Demon"] = {
220432,
},
["Mage-Ring Network"] = {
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
["Skullcracking Wallop"] = {
220436,
},
["Wake of Shadows"] = {
245083,
329845,
},
["Crystalline Shrapnel"] = {
220445,
220523,
},
["Kill Credit: Velen's Vision"] = {
220446,
},
["Interrogation Ping Aura"] = {
220448,
},
["Match"] = {
220454,
},
["Velen's Vision"] = {
220461,
},
["Awaken Light"] = {
220473,
220898,
220905,
},
["Boil Back"] = {
220475,
220476,
220477,
},
["Warm Up Tiger Temple Scenario"] = {
220479,
},
["Ebon Blade Deathcharger"] = {
220480,
},
["Destabilized Orb"] = {
220482,
220498,
220502,
},
["Nazgrim's Deathcharger"] = {
220484,
},
["Pissed Off Dragon"] = {
220486,
},
["Trollbane's Deathcharger"] = {
220488,
},
["Whitemane's Deathcharger"] = {
220489,
},
["Mograine's Deathcharger"] = {
220491,
},
["Happy Dragon"] = {
220496,
},
["Nobundo's Last Stand Failed"] = {
220503,
},
["Silver Hand Charger"] = {
220504,
220507,
281296,
},
["Silver Hand Kodo"] = {
220505,
},
["Silver Hand Elekk"] = {
220506,
},
["Bloodtotem Saddle Blanket"] = {
233046,
},
["Broken Low Health"] = {
220512,
220573,
},
["Winter Veil Krosus"] = {
220518,
290339,
290341,
290342,
290343,
290345,
290349,
290443,
},
["Rogers Talking"] = {
220527,
},
["Picking a Fight: Fel Beam"] = {
220528,
},
["Target Hit"] = {
220529,
220531,
},
["Twin Fangs Strike"] = {
220530,
},
["Decrement"] = {
220532,
224433,
},
["Insatiable Bite"] = {
220534,
},
["Animate Mixtures"] = {
220535,
},
["Rogers Talking Stop"] = {
220536,
},
["Create Concoction Pool"] = {
220537,
},
["Summon Concoction Elemental"] = {
220544,
},
["Insatiable Bristlefur Cosmetic"] = {
220546,
},
["Druid Root - Ground"] = {
220554,
},
["Ride Mana Saber"] = {
220556,
},
["Druid Root - Flying Target"] = {
220557,
},
["Summon Ice"] = {
220571,
251562,
},
["Healer Low Health Vision"] = {
220574,
},
["Shadowfall"] = {
220575,
220576,
220578,
371023,
1231378,
1231379,
},
["Cosmetic Use Standing"] = {
220577,
},
["Cosmetic Kneel Down to Stand Up"] = {
220579,
},
["Display Dominance"] = {
220580,
},
["Shardbolt"] = {
220583,
},
["Picking a Fight: Sewer Exit Teleport"] = {
220588,
},
["For Ben"] = {
220589,
},
["Speak Timer 01"] = {
220590,
},
["Speak Timer 02"] = {
220591,
},
["Open Puzzle Box"] = {
220592,
},
["Hidden Appearance Unlock - Rogue, Combat"] = {
220593,
},
["Summon Su'esh"] = {
220595,
220614,
},
["Pre-Launch - Funeral - Stormwind - Fly 3"] = {
220598,
},
["Poison Expulsion"] = {
220606,
220608,
220613,
},
["Load Spiritwatch Phase"] = {
220619,
},
["Paladin Hammer"] = {
220620,
},
["Instantly Despawn Personal Phase - Hunter"] = {
220621,
},
["Decaying Strike"] = {
313213,
330697,
},
["Devour Demon"] = {
220624,
221254,
},
["Star Augur Etraeus"] = {
220629,
220630,
},
["Shield of Stone"] = {
220631,
},
["Spellblade Aluriel"] = {
220633,
220634,
},
["Guardian Stomp"] = {
220635,
},
["Eradication Beam"] = {
220641,
},
["Snowfeather Charge Cover"] = {
220643,
},
["Self Stun Forever - Stun Emote"] = {
220649,
},
["Ping Guardian"] = {
220659,
1228106,
},
["Smoke Powder"] = {
257793,
},
["Kalecgos' Fury"] = {
220680,
220906,
},
["Fancy Noble"] = {
220697,
},
["Valeera's Cunning Potion"] = {
220698,
},
["Taoshi's Elixir of Speed"] = {
220700,
},
["Run Riot"] = {
220702,
220725,
287510,
},
["Tess' Tonic  of Agility"] = {
220711,
},
["Jorach's Battle Mixture"] = {
220714,
},
["Garona's Evasive Mixture"] = {
220722,
},
["Burning Spittle"] = {
220728,
},
["Tethys' Endless Energy Potion"] = {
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
["Heroic Add Spawner"] = {
220763,
220788,
},
["Hook Line"] = {
220764,
220769,
220772,
220775,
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
["Stolen Book of Artifact Lore"] = {
220784,
},
["Double Crush"] = {
220786,
1267082,
},
["Teleport: Felblaze Ingress"] = {
220787,
},
["Eagle Spirit Blessing Enabled"] = {
220789,
},
["7.0 World Quests - Launch Faction Quest Unlock"] = {
220790,
},
["Kill Credit: Eagle Blessing"] = {
220791,
},
["Light's Watch"] = {
220792,
220887,
},
["Summon Sanctified Ground Decal"] = {
220793,
},
["Summon Aponi"] = {
220794,
},
["Emmarel Shadewarden Snowfeather AoE Dummy"] = {
220796,
},
["Krosus - Pet Keeper"] = {
220799,
220802,
220848,
222702,
},
["The Chosen"] = {
220803,
220807,
220839,
220840,
},
["Icy Hand"] = {
220817,
},
["Glyph of Fearsome Metamorphosis"] = {
220831,
},
["Vigil"] = {
220842,
220843,
},
["Winter Veil Talixae Flamewreath"] = {
220861,
},
["Winter Veil King Deepbeard"] = {
220862,
},
["Suspicious Box"] = {
220865,
},
["Cancel Spirit Form"] = {
220869,
},
["Summon Spirit Flight Form"] = {
220870,
220900,
226290,
},
["Winter Veil Illysanna Ravencrest"] = {
220873,
},
["Wisp of Light"] = {
220880,
},
["Release Light"] = {
220881,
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
["Teleport + Apply Illusion"] = {
220891,
},
["Teleport to Tavern"] = {
220892,
},
["Warm Up For Surv Hunter Acquisition Scenario"] = {
220899,
},
["Guardian Stomp Cosmetic Sound"] = {
220902,
},
["Thunderaan Spawn"] = {
220904,
},
["Thunderaan Despawn"] = {
220909,
},
["Tainted Ground"] = {
220911,
221967,
221980,
1282643,
},
["Hatch Abomination"] = {
220921,
},
["Animal Companion"] = {
220923,
267116,
},
["Animal Companion - Misha"] = {
220927,
},
["Animal Companion - Leokk"] = {
220929,
},
["Legion Intelligence"] = {
220935,
},
["Coat Daggers"] = {
220940,
},
["Conversation: Save Arator"] = {
220960,
222154,
},
["Conversation: Save Delas"] = {
220962,
},
["Petrifying Leer"] = {
220963,
},
["Petrified Joints"] = {
220969,
},
["Whirling Blow"] = {
220970,
},
["Summon Insect"] = {
220978,
},
["Fel Phlegm"] = {
220979,
},
["Round 1, Fight!: Sternfathom Guardian Aura"] = {
220988,
},
["Deciding Vote"] = {
220991,
220992,
},
["Arcanist Shal'iman - Level 3"] = {
220993,
},
["Arcavellus - Level 3"] = {
220994,
},
["Brogozog - Level 3"] = {
220995,
},
["Captain Volo'ren - Level 3"] = {
220996,
},
["Doomlord Kazrok - Level 3"] = {
220997,
},
["Infernal Lord - Level 3"] = {
220998,
},
["Inquisitor Tivos - Level 3"] = {
220999,
},
["Normantis the Deposed - Level 3"] = {
221000,
},
["Syphonus - Level 3"] = {
221001,
},
["Vorthax - Level 3"] = {
221002,
},
["Warbringer Mox'na - Level 3"] = {
221003,
},
["Bodash the Hoarder - Level 3"] = {
221004,
},
["Devouring Darkness - Level 3"] = {
221005,
},
["Gurbog da Basher - Level 3"] = {
221006,
},
["Shara Felbreath - Level 3"] = {
221007,
},
["Egyl the Enduring - Level 3"] = {
221008,
},
["Fathnyr - Level 3"] = {
221009,
},
["Glimar Ironfist - Level 3"] = {
221010,
},
["Hannval the Butcher - Level 3"] = {
221011,
},
["Isel the Hammer - Level 3"] = {
221012,
},
["Nameless King - Level 3"] = {
221013,
},
["Thane Irglov - Level 3"] = {
221014,
},
["Tiptog the Lost - Level 3"] = {
221015,
},
["Urgev the Flayer - Level 3"] = {
221016,
},
["Broodmother Shu'malis - Level 3"] = {
221017,
},
["Cyrilline - Level 3"] = {
221018,
},
["Sanaar - Level 3"] = {
221019,
},
["Vis'ileth - Level 3"] = {
221020,
},
["Kiranys Duskwhisper - Level 3"] = {
221021,
},
["Perrexx - Level 3"] = {
221022,
},
["Skul'vrax - Level 3"] = {
221023,
},
["Theryssia - Level 3"] = {
221024,
},
["Thondrax - Level 3"] = {
221025,
},
["Offhand Hook"] = {
221026,
},
["Unstable Decay"] = {
221030,
},
["Streetpig Ult"] = {
221031,
},
["Putrid Swarm"] = {
221035,
},
["7.0 Raid Nightmare Bonus Roll Loot - Boss 01"] = {
221037,
},
["Streetpig Hook Mark"] = {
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
["Grapple Jump"] = {
221051,
},
["7.0 Raid Nightmare - Bonus Roll Prompt - Boss 06"] = {
221052,
},
["7.0 Raid Nightmare - Bonus Roll Prompt - Boss 07"] = {
221053,
},
["Streetpig Hook Summon"] = {
221054,
},
["Streetpig Hook Pull"] = {
221055,
},
["Streetpig Hook Chain"] = {
221056,
221060,
},
["Streetpig Hook Force"] = {
221058,
},
["Streetpig Hook Reverse"] = {
221061,
},
["Hammer Smash"] = {
221069,
266933,
266962,
272188,
},
["Shield Protect"] = {
221070,
},
["Grimm Shoot"] = {
221075,
},
["Drop Guns"] = {
221082,
221083,
221084,
},
["Cosmetic - Human Male Kneeling + Spyglass"] = {
221085,
},
["Cosmetic Eat Cake"] = {
221086,
},
["Under Cover of Darkness: Teleport to Stormwind City"] = {
221088,
},
["Cosmetic Drink Wine"] = {
221091,
},
["Menagerie Finale Cosmetic Phase"] = {
221099,
},
["Cosmetic Arcane Rune Base"] = {
221101,
},
["Tiny Illusory Nightborne Male Dancer"] = {
221103,
},
["Tiny Illusory Nightborne Female Dancer"] = {
221104,
},
["Summon Randril"] = {
221118,
},
["Slime Spawn"] = {
221123,
},
["Summon Slime Add"] = {
221124,
},
["Launch The Legion Returns"] = {
221136,
225763,
},
["Legion Pre-Launch Patch Quest Launch"] = {
221137,
},
["Summon Saepher"] = {
221138,
},
["Velen to O'ros"] = {
221150,
},
["Compress the Void"] = {
221162,
},
["Questing Enabled for Arms Appearance"] = {
221161,
},
["Leaping Stomp"] = {
221163,
221165,
},
["Mana Blast"] = {
221166,
},
["Helgar Quest Available"] = {
221168,
},
["Flap Wings"] = {
221186,
},
["Putricide's Journal Area Trigger"] = {
221190,
221195,
},
["Exploding Sheep"] = {
221198,
222362,
222529,
224365,
},
["Ymiron Gossip Credit"] = {
221201,
},
["Leash Trigger"] = {
221203,
221248,
},
["I am Adelee's Staff"] = {
221207,
},
["I am Adelee's Journal"] = {
221214,
},
["Reform Book"] = {
221224,
221229,
},
["Reforming"] = {
221230,
},
["Arcanist Rescue Kill Credit"] = {
221233,
},
["Give Portal Safety Glider"] = {
221234,
},
["Cleaver Smash"] = {
301818,
},
["Clue 02 Conversation"] = {
221252,
},
["Cheer!"] = {
221257,
311926,
},
["Clap!"] = {
221258,
},
["Time Flux"] = {
299146,
299147,
299458,
305818,
305820,
310068,
310069,
395062,
395065,
395066,
395068,
395069,
408950,
413580,
417477,
417478,
417479,
},
["Inspect Crate"] = {
221263,
},
["Crate Transform"] = {
221264,
},
["Shut Down Nobundo"] = {
221266,
},
["Select Captain"] = {
221272,
},
["Su'esh Greeting Trigger"] = {
221273,
},
["Rescue Apostate"] = {
221274,
},
["Su'esh Adventure Exit Port"] = {
221275,
},
["Start Nobundo"] = {
221276,
},
["Call for Shield"] = {
221277,
},
["Animal Companion - Huffer"] = {
221278,
},
["Cosmetic - Arcane Lightning"] = {
221279,
},
["Animal Companion - Spirit"] = {
221280,
},
["Kill Credit: Onslaught Apostate"] = {
221281,
},
["Secrets of the Kirin Tor"] = {
221282,
221321,
},
["Instantly Despawn Personal Phase - Warlock - Tomb of Sargeras"] = {
221286,
},
["Call for Strike"] = {
221288,
},
["Clear Brew Power Meter - Self"] = {
221291,
},
["Hurl Crate"] = {
221293,
1259129,
},
["Tree FX Torrent"] = {
221294,
},
["O'ros Explode"] = {
221301,
},
["Leokk's Insight"] = {
221310,
221332,
},
["The Imposter: Grapple Point Interact 01"] = {
221311,
},
["Apocalyptic Empowerment"] = {
221315,
221334,
},
["The Imposter: 1st Grapple Point Interact 02"] = {
221316,
},
["Chaos Seed"] = {
221317,
221326,
221336,
221337,
221382,
},
["Siphon Nightwell"] = {
221319,
},
["Tree FX Manastorm Crackle"] = {
221320,
},
["Summon Phantomflame Infernal"] = {
221323,
},
["Brutish Roar"] = {
221328,
},
["Summon Mariella"] = {
221330,
},
["Mariella is Near"] = {
221331,
},
["Pillar Smash"] = {
221338,
},
["The Imposter: Quest Accept"] = {
221342,
},
["Charrrrrrge!"] = {
221348,
221350,
228826,
228827,
1264243,
},
["Cut the Flank"] = {
221352,
},
["Tormenting Roar"] = {
221355,
},
["Conversation: War Council"] = {
221359,
},
["Speak to Delas"] = {
221361,
},
["Berate"] = {
221362,
},
["Thrown Off"] = {
221364,
1287717,
1292702,
},
["Hungry Bear"] = {
221365,
221367,
},
["Cancel Conversation: War Council"] = {
221366,
},
["Su'esh Ping - Done"] = {
221369,
},
["The Imposter: SI:7 - Unshareable Personal Phase"] = {
221370,
},
["Malfurion Ping - Poof"] = {
221373,
},
["Malfurion Ping - Satyr 2"] = {
221374,
},
["Malfurion Ping - Dead Druid"] = {
221375,
},
["Summon Satyr"] = {
221379,
},
["Slicing Flurry"] = {
221383,
221384,
},
["Wanted: Dead!"] = {
221385,
},
["Rise of Skovald"] = {
221387,
221390,
221576,
},
["Cliffwalker Aspect"] = {
221392,
},
["Conversation - End of Nightmare Raid Shadow Priest"] = {
221393,
},
["Captain Selected"] = {
221396,
222957,
},
["Infernal Spawn Cosmetics"] = {
221410,
224174,
240367,
},
["Summon Spectral Mortar"] = {
221411,
},
["Army of Frogs"] = {
221412,
},
["Stormworg Aspect"] = {
221413,
},
["Stormstag Aspect"] = {
221415,
},
["Warbear Aspect"] = {
221416,
},
["Conversation - Monk Upgrade"] = {
221417,
},
["Unrelenting"] = {
221419,
370086,
386332,
1248169,
1249646,
},
["UNUSED - Summon Shadow Dagger History Bunny"] = {
221426,
},
["Bat Ping - Return"] = {
221428,
},
["Call of Ice"] = {
373818,
},
["Under Cover of Darkness/The Imposter: Summon SI:7 Sniper"] = {
221448,
},
["Tyrande Approaches Shala'nir"] = {
221449,
},
["First Objective Approach (Malf only)"] = {
221450,
},
["UNUSED - Shadow Dagger History - Bunny Talks"] = {
221451,
},
["First Objective Complete"] = {
221452,
},
["First Objective Exit"] = {
221453,
},
["Fourth Objective Complete - A"] = {
221454,
},
["Fourth Objective Complete - H"] = {
221455,
},
["Second Objective Complete"] = {
221456,
},
["Second Objective Exit"] = {
221457,
},
["Third Objective Complete"] = {
221458,
},
["Chaotic Energies"] = {
221460,
221464,
221465,
},
["Malfurion Ping - Satyr 1"] = {
221466,
},
["Conversation - Death Knight Upgrade"] = {
221469,
},
["Conversation - DH - Altruis Upgrade"] = {
221470,
},
["Conversation - DH - Kayn Upgrade"] = {
221471,
},
["Conversation - Druid Upgrade"] = {
221473,
},
["Artifact XP"] = {
221475,
},
["The Imposter: SI:7 Sniper Shot 01"] = {
221479,
},
["The Imposter: SI:7 Sniper Shot 02"] = {
221480,
},
["The Imposter: Hay Bale - 01. Interact Charge"] = {
221481,
},
["The Imposter: Hay Bale - 02. Area Trigger"] = {
221482,
},
["Hidden & Protected"] = {
221483,
},
["Spellcasting"] = {
221485,
},
["Hypnotic Water Lily"] = {
221492,
},
["Call of Flames"] = {
251411,
251412,
251413,
},
["Conversation - Hunter Upgrade"] = {
221494,
},
["Conversation - Mage Upgrade"] = {
221495,
},
["Vanessa VanCleef"] = {
221497,
},
["Conversation - Paladin Upgrade"] = {
221498,
},
["Conversation - Priest Upgrade"] = {
221499,
},
["Conversation - Rogue Upgrade"] = {
221500,
},
["Conversation - Shaman Upgrade"] = {
221501,
},
["Conversation - Warlock Upgrade"] = {
221503,
},
["Conversation - Warrior Upgrade"] = {
221505,
},
["The Imposter: 2nd Grapple Point Interact 02"] = {
221506,
},
["The Imposter: Stormwind City Guard Stealth Detection Circle"] = {
221508,
},
["Return to Skyhold"] = {
221509,
231348,
},
["Teleport: Netherlight Temple"] = {
221513,
},
["Niskara - Hymdall - Talking Head 01"] = {
221517,
},
["Heart of Zin-Azshari"] = {
221520,
},
["Minstrel Channel"] = {
221522,
},
["Trapped by Nagaz"] = {
221523,
},
["Commune with the Stars"] = {
221529,
},
["Enchantment Spirit"] = {
221530,
221531,
221532,
221537,
221538,
221539,
221555,
},
["Item - 7.0 Order Hall - Strength - Class Set - 6P Bonus"] = {
221533,
},
["Item - 7.0 Order Hall - Intellect - Class Set - 6P Bonus"] = {
221534,
},
["Item - 7.0 Order Hall - Agility - Class Set - 6P Bonus"] = {
221535,
},
["Redirect"] = {
221541,
221542,
},
["Arc Bolt"] = {
221552,
},
["Barrel Roll Cover Spell"] = {
221559,
},
["Activate Constructs"] = {
221560,
221612,
},
["Summon Shadow Dagger General  Bunny"] = {
221565,
228236,
},
["General Trigger 1 to Shadow Dagger Bunny"] = {
221569,
},
["Warp Shield Energize"] = {
221572,
},
["Warp Shield"] = {
221573,
},
["Kill Credit: Queen Bretta"] = {
221574,
},
["Flag Quest - Tree Stage 02"] = {
221575,
},
["Flag Quest - Tree Stage 03"] = {
221578,
},
["Emerald Ring Achievement Complete"] = {
221583,
},
["Make the Sky Fall"] = {
221584,
},
["Emerald Winds"] = {
221631,
421027,
},
["General Trigger 2 to Shadow Dagger Bunny"] = {
221590,
},
["Flag Quest - Tree Stage 04"] = {
221593,
},
["UNUSED - Shadow Dagger Kill - Attempt Buff"] = {
221594,
},
["Storm's Reach Cliffwalker"] = {
221595,
},
["Heir's Mark"] = {
221598,
},
["Flag Paladin Charger Mount"] = {
221601,
},
["General Trigger 3 to Shadow Dagger Bunny"] = {
221607,
},
["Heroic Invigoration"] = {
221615,
221616,
},
["Heroic Fortitude"] = {
221617,
221618,
223338,
},
["Achievement Failed Aura"] = {
221619,
},
["Deathlord's Might"] = {
221620,
221621,
},
["Thick as Thieves"] = {
221622,
},
["Flag DK Dreadsteed Mount"] = {
221623,
},
["Vindicator Boros"] = {
221626,
},
["Torrential Geyser"] = {
221627,
221629,
},
["Fel Fervor"] = {
221632,
221633,
},
["Emerald Invigoration"] = {
221636,
221637,
},
["Emerald Alacrity"] = {
221638,
221639,
},
["Movement Speed Buff"] = {
221640,
},
["Huntmaster's Ferocity"] = {
221642,
221643,
},
["Grandmaster's Wisdom"] = {
221651,
221652,
},
["Blessing of the Silver Hand"] = {
221653,
221654,
},
["Wrath of the Vindicator"] = {
221657,
},
["Reset Mana"] = {
221658,
},
["Shadowstalker's Avidity"] = {
221662,
221663,
},
["Might of the Maelstrom"] = {
221664,
221665,
},
["Vent Mana"] = {
221666,
226019,
226077,
226080,
},
["Netherlord's Fury"] = {
221667,
221668,
},
["Hand of Odyn"] = {
221669,
221670,
},
["Storm's Reach Warbear"] = {
221671,
},
["Storm's Reach Greatstag"] = {
221672,
},
["Storm's Reach Worg"] = {
221673,
},
["Sky Damage Buff"] = {
221674,
},
["Collect Essence"] = {
221675,
229681,
},
["Calming Waters"] = {
221677,
221678,
293865,
293911,
298265,
},
["Health Buff"] = {
221679,
},
["Bubblebelly"] = {
221686,
},
["Arcane Shower"] = {
221687,
221693,
},
["Bubble Buff"] = {
221689,
},
["Silvery Salve"] = {
221691,
221692,
},
["Passenger Teleport to Vashj'ir"] = {
221700,
},
["Detonate Construct"] = {
221702,
},
["Casting Circle"] = {
221705,
236801,
},
["Strength of the Vindicator"] = {
221707,
},
["Terror of the Vindicator"] = {
221708,
},
["Gyrocopter Sound Effects"] = {
221709,
},
["Essence Drain"] = {
221711,
265658,
265660,
265664,
265666,
275553,
275554,
},
["Arator the Redeemer"] = {
221714,
},
["7.0 Stormheim - Nashal's Watch - Achievement Trigger - TSH"] = {
221718,
},
["Redemptor"] = {
221722,
},
["Pop Egg Sac"] = {
221726,
223438,
},
["Shadow Dagger Dungeons - Try Talking"] = {
221735,
},
["Abomination"] = {
221737,
224831,
},
["Flag 1"] = {
221740,
},
["Judgment's Gaze"] = {
221742,
226912,
},
["Whirling Rush"] = {
221749,
},
["Vault Rare Item Show Scroll"] = {
221750,
},
["Vault Rare Item Show Crate"] = {
221751,
},
["Teleportation"] = {
221753,
},
["Summon Whitemane"] = {
221756,
444251,
454389,
},
["Dark Stampede"] = {
221757,
221761,
},
["Feathery Stab"] = {
221759,
},
["The Imposter: Demonic Teleport 02"] = {
221760,
},
["Summon Trollbane"] = {
221762,
444254,
454390,
},
["Iron Talons"] = {
221773,
},
["Sanguinary Affinity"] = {
221775,
},
["The Imposter: Return Teleport to Dalaran"] = {
221776,
},
["Champion: Taoshi"] = {
221778,
},
["Champion: Master Mathias Shaw"] = {
221779,
},
["Combat Ally Suppression"] = {
221782,
228953,
},
["Create Legend"] = {
221788,
},
["AI Cast - Incanting"] = {
221789,
},
["Sacred Bones"] = {
221790,
221793,
},
["The Helarjar Have Surfaced"] = {
221794,
221795,
},
["Summon Garona Halforcen"] = {
221798,
},
["Violent Gale"] = {
221800,
},
["Arcane Explosion Impact"] = {
221801,
},
["Might of the Legion"] = {
221809,
},
["Flag 2"] = {
221810,
},
["Plague Swarm"] = {
326136,
},
["Flag 3"] = {
221813,
},
["Flag 4"] = {
221814,
},
["Flag 5"] = {
221817,
},
["Conversation: D"] = {
221818,
},
["Conversation: E"] = {
221819,
},
["Guardian Wings"] = {
221820,
},
["Flag A"] = {
221821,
},
["Flag B"] = {
221822,
},
["Flag C"] = {
221823,
},
["Flag D"] = {
221824,
},
["Flag E"] = {
221825,
},
["Flag F"] = {
221826,
},
["Flag G"] = {
221827,
},
["Flag H"] = {
221828,
},
["Shadowy Ghost Visual, Bright"] = {
221829,
},
["Overloaded Shot"] = {
221831,
221833,
},
["Delivery"] = {
221834,
311516,
322138,
},
["Nightmare Mycology"] = {
221835,
},
["Void Shadows"] = {
221836,
},
["Erunak's Bubble"] = {
221840,
},
["Truthguard's Light"] = {
221841,
},
["Shadow Fangs"] = {
221856,
},
["Quest Return Conversation"] = {
221858,
},
["Crystalline Shadows"] = {
221862,
},
["Twisting Shadows Fixate"] = {
221877,
},
["Conversation: B"] = {
221881,
},
["Breath of Thal'kiel"] = {
221882,
},
["Arms Crossed"] = {
221884,
},
["Clear Rogue Vault Quest"] = {
221896,
},
["Imperial Arrival"] = {
221898,
},
["Cancel Ride Aura"] = {
221899,
221905,
},
["Timeworn Strand Population Tally"] = {
221904,
},
["Conversation: Paladin Appears"] = {
221910,
},
["Holy Precast Uber"] = {
221911,
},
["Thunderheart Set"] = {
222815,
},
["Rakeesh Taunts Velen"] = {
221995,
},
["Cosmetic - Moonwell Visual State"] = {
221996,
},
["Culling the Storm"] = {
221999,
222000,
},
["Snort"] = {
222002,
222011,
},
["Brooding"] = {
222005,
222006,
},
["Nightmarish Ichor"] = {
222027,
},
["Shipment Pick Up"] = {
222033,
},
["Dark Shielding Prevention Aura"] = {
222034,
},
["Queen's Frenzy"] = {
222038,
},
["Trainee Stealth"] = {
222044,
},
["Spider Egg"] = {
222045,
222047,
1216760,
1216762,
1216763,
},
["Request Empowerment"] = {
222048,
},
["Felburned"] = {
222051,
},
["Sanctify Ground"] = {
222053,
233797,
234687,
},
["Run!"] = {
222054,
246541,
471242,
},
["Web Walker"] = {
222063,
},
["Flag I"] = {
222064,
},
["Arcing Strike"] = {
222065,
},
["Catch Your Breath"] = {
222066,
},
["Flag J"] = {
222067,
},
["Zabra Hexx"] = {
222071,
},
["Felweaver Cosmetics"] = {
222073,
},
["Hanging"] = {
222077,
222093,
250549,
255159,
255160,
326416,
359817,
359842,
359857,
359872,
440305,
1290353,
1290376,
},
["Sol"] = {
222081,
},
["Alonsus Faol"] = {
222094,
222095,
},
["Player is Brawling"] = {
222097,
},
["Seed of Flame"] = {
423261,
424978,
425403,
},
["Underwater Breathing Buff"] = {
222105,
},
["Water Walking Buff"] = {
222106,
},
["Flash of Heaven"] = {
222109,
225992,
},
["Invigorating Pollen"] = {
252056,
},
["Nightmare Fog"] = {
222115,
},
["Horrific Fog"] = {
222121,
223016,
},
["Abandon Quest - Dest Warlock - Scenario"] = {
222123,
},
["Floor Aura - Holy"] = {
222127,
},
["SI:7 Intel"] = {
222129,
222132,
222147,
223309,
223310,
223360,
},
["Phase 2 Conversation"] = {
222130,
},
["Nether Rift"] = {
437960,
1245582,
1245586,
1245591,
1245596,
1245725,
},
["Phase 3 Conversation"] = {
222133,
},
["Phase 4 Conversation"] = {
222134,
},
["Timeworn Strand Population Tally Verdit"] = {
222135,
},
["Summon Unbound Naga Elemental"] = {
222139,
},
["State Rune - Holy"] = {
222144,
},
["Request Summon"] = {
222146,
},
["Sparkledome - Holy"] = {
222158,
},
["Fel Dissolve In & Random Scale (90-120)"] = {
222159,
},
["Ke'lorin Unlocked"] = {
222160,
225691,
},
["Spawn Arcanist Ke'lorin Buff Trigger"] = {
222163,
},
["Horrific Appendages"] = {
222166,
},
["Horrific Slam"] = {
222168,
},
["Conversation: G"] = {
222170,
222767,
},
["Il'gynoth Kill Whisper"] = {
222173,
},
["Death from the Shadows"] = {
222177,
},
["Delirium"] = {
233396,
},
["Silver Hand Anim Replacement Set"] = {
222181,
},
["Drake Bomb"] = {
222185,
},
["Call Imp Legion"] = {
222186,
222188,
222195,
},
["Thorn"] = {
222199,
222213,
},
["Spirit Healer's Reprieve"] = {
222201,
},
["Portal Summon Effect"] = {
222203,
},
["Mark of Thassarian"] = {
222204,
222205,
222226,
222245,
222308,
222313,
},
["In Boss Room"] = {
222210,
},
["Bladestormer Periodic Check"] = {
222214,
},
["Enter the Vrykul"] = {
222220,
},
["Hargol's Impact"] = {
222221,
},
["Fertilize"] = {
222433,
223104,
},
["Expel"] = {
403270,
403427,
463247,
463248,
},
["Oh, Ship!"] = {
222228,
222232,
},
["Fel Annihilator Spawn"] = {
222234,
},
["Ping Hurt Murlocs"] = {
222248,
},
["Blingtron Party Port"] = {
222249,
},
["Interrupting Roar"] = {
222250,
342135,
},
["The Invasion of Niskara: Step 07 - Kil'jaeden Despawn"] = {
222254,
},
["Rocket Fishing Credit"] = {
222261,
},
["Grim Resolve"] = {
222278,
},
["Vindictiveness"] = {
227747,
},
["Tranquil Presence"] = {
222294,
},
["Utterly Twisted"] = {
222302,
},
["Blessing"] = {
227727,
227728,
333946,
340421,
455059,
},
["Dawnlight"] = {
222277,
},
["Punt Nest"] = {
222281,
},
["Going for the Eyes"] = {
222288,
},
["Ow! My Eyes!"] = {
222289,
},
["Summon Crab Pet"] = {
222290,
},
["7.0 - Class Hall - Tech Tree - Death Knight - WQ Nuke"] = {
222296,
},
["Anim Override - FlyAttackUnarmed -> AttackUnarmed"] = {
222297,
},
["Polymorph Proc - Azsuna"] = {
222298,
},
["Aluneth Dungeon Whispers Two-Hour Timer"] = {
222299,
},
["Runecrazed"] = {
222300,
},
["Exit the Vrykul"] = {
222303,
},
["Speak to Liadrin"] = {
222307,
},
["Aura Short - Purple"] = {
222309,
},
["O'ros Fel Annihilation"] = {
222310,
},
["Conversation - DH - Chooser"] = {
222314,
},
["Drop Helgar's Axe"] = {
222316,
},
["Void Attunement"] = {
222319,
282913,
},
["Teleport: Meredil"] = {
222327,
},
["Velen Heals O'ros"] = {
222328,
},
["Despawn Axe"] = {
222332,
},
["Polymorph Proc - Highmountain"] = {
222337,
},
["Polymorph Proc - Val'sharah"] = {
222339,
242115,
},
["Maelstrom's Healing"] = {
222342,
},
["Murloc Strike"] = {
222343,
},
["Polymorph Proc - Stormheim"] = {
222344,
},
["Polymorph Proc - Suramar"] = {
222347,
},
["Summon Volatile Sheep"] = {
222349,
222352,
},
["Summon Kayn"] = {
222353,
},
["Seal of Ravenholdt"] = {
222357,
222717,
},
["Holiday Costumes"] = {
222360,
},
["Black Sheep?"] = {
222361,
},
["Hargal's Final Leap"] = {
222363,
},
["Slow Fall Buff"] = {
222364,
},
["Summon Koltira Deathweaver"] = {
222366,
},
["The Earthfury Set"] = {
222369,
},
["Gather Venom"] = {
222371,
222413,
222415,
222470,
},
["Despawn Riders"] = {
222373,
},
["Lothraxion: Fel Chain"] = {
222376,
222377,
},
["Currency Increase - Feeding Shal'Aran"] = {
222380,
},
["Currency Increase - The Valewalker's Burden"] = {
222381,
},
["Currency Increase - Thalyssra's Abode"] = {
222383,
},
["Currency Increase - How It's Made: Arcwine"] = {
222384,
},
["Currency Increase - Make Your Mark"] = {
222385,
264454,
},
["Lens of the Tides"] = {
222386,
},
["Boulder Explode"] = {
222388,
},
["7.0 - Class Hall - Tech Tree - Warlock - WQ Nuke"] = {
222391,
},
["Acid Bite"] = {
263863,
},
["Aluneth Dalaran Whispers (Voice)"] = {
222395,
},
["Summon Aluneth Dalaran Bunny"] = {
222398,
},
["Punt Murloc"] = {
222400,
},
["Aluneth Dalaran Whispers Control"] = {
222401,
},
["Aluneth Dalaran Whispers Four-Hour Timer"] = {
222412,
},
["AI Cast - Gazing"] = {
222420,
},
["Terrified!"] = {
325426,
371842,
406326,
1234800,
1236609,
1251885,
1265020,
1286549,
},
["Aluneth General  Whispers One-Hour Timer"] = {
222423,
},
["Portalize"] = {
222425,
},
["Aluneth OOM Whispers (Voice)"] = {
222426,
},
["Summon Aluneth OOM  Bunny"] = {
222427,
},
["Cast Fear on Trolls"] = {
222428,
},
["Aluneth Invis Whispers (Voice)"] = {
222430,
},
["Summon Aluneth Invis  Bunny"] = {
222431,
},
["Unseen Path"] = {
222432,
},
["Boost 2.0 [DeathKnight|Unholy] - On Scourge Strike with Festering Wounds"] = {
222434,
},
["7.0 - Class Hall - Tech Tree - Mage  - WQ Nuke"] = {
222436,
},
["Boost 2.0 [DeathKnight|Unholy] - Basic Combat - Festering Wounds / Scourge Strike - Watcher"] = {
222437,
},
["Summon Broodlings"] = {
222445,
222449,
},
["Maggot Spawn"] = {
222450,
},
["Tenderizing Stomp"] = {
222467,
},
["ImmunePC"] = {
222468,
398697,
},
["Shadowy Reflection"] = {
222485,
},
["Sea Quake"] = {
222482,
222483,
},
["Foul Slash"] = {
396325,
},
["Warn Players of Sea Quake"] = {
222486,
},
["Pack Mentality"] = {
222489,
222490,
222492,
392248,
452157,
472358,
},
["Severing Strike"] = {
222494,
222499,
},
["Conversation: Freeing the Stranger"] = {
222497,
},
["Saber Rattle"] = {
222501,
412346,
},
["Flashes of Steel"] = {
222502,
222503,
},
["Call of the Seas"] = {
222504,
},
["Rakeesh Enters Annihilator"] = {
222505,
222506,
},
["Volatile Outpouring"] = {
222507,
222510,
},
["Feral Frenzy"] = {
222509,
274837,
274838,
412269,
412271,
412279,
},
["Send Sheep Spawn Event"] = {
222516,
225670,
},
["Cleansed Ancient's Blessing"] = {
222517,
},
["Cleansed Wisp's Blessing"] = {
222518,
},
["Cleansed Sister's Blessing"] = {
222519,
},
["Preload TRex World Quest Phase"] = {
222521,
},
["Rakeesh Intro"] = {
222522,
},
["Summon Debilitating Eye"] = {
222523,
},
["Explosive Geyser"] = {
222524,
222530,
},
["Il'gynoth Recovery Teleport"] = {
222531,
},
["Freezing Mist"] = {
222532,
},
["Class Checker"] = {
222534,
222613,
},
["Freezing"] = {
222536,
370088,
463407,
1294342,
},
["Felspreader"] = {
222554,
},
["Teleport: Lunastre Estate"] = {
222545,
},
["Teleport: Parade Grounds"] = {
222546,
},
["Teleport: Tel'anor"] = {
222547,
},
["Teleport: Moon Guard"] = {
222548,
},
["Teleport: Sanctum of Order"] = {
222549,
229237,
},
["Teleport: Felsoul Hold"] = {
222550,
},
["7.0 - Class Hall - Tech Tree - Paladin - WQ Nuke"] = {
222574,
},
["7.0 - Class Hall - Priest - Tech Tree - Prayer of Fortitude"] = {
222577,
},
["7.0 - Class Hall - Tech Tree - Warrior  - WQ Nuke"] = {
222579,
},
["7.0 - Class Hall - Tech Tree - Demon Hunter  - WQ Nuke"] = {
222580,
},
["Wardens' Boon"] = {
222583,
},
["Threat 5000%"] = {
222584,
},
["Threat 10000%"] = {
222585,
},
["Heal Cover"] = {
222586,
},
["Rejuvenation Cover"] = {
222587,
},
["Glaive Anim Replacement"] = {
222589,
},
["The Ten Storms Set"] = {
222590,
},
["Essence Orb"] = {
222591,
222592,
222597,
332191,
},
["Stormcaller's Set"] = {
222598,
},
["Revil Spawned"] = {
222599,
},
["Aluneth Food Whispers (Voice)"] = {
222601,
},
["Summon Aluneth Food  Bunny"] = {
222602,
},
["The Earthshatterer"] = {
222603,
},
["Create Shipment - Troop - Druid - Ancient of War"] = {
222606,
},
["Ancient of War"] = {
222607,
},
["Build Troop - Ancient of War"] = {
222608,
},
["Aluneth Spellsteal Whispers (Voice)"] = {
222609,
},
["Summon Aluneth Spellsteal Bunny"] = {
222610,
},
["Aluneth Portal Whispers (Voice)"] = {
222611,
},
["Summon Aluneth Portal Bunny"] = {
222612,
},
["Cyclone Set"] = {
222614,
},
["Button On"] = {
222616,
},
["Order Champions Appear"] = {
222618,
},
["Blood Vanguard"] = {
222619,
222621,
},
["Summon Blood Knight (Left 1)"] = {
222624,
},
["Roll Buff"] = {
222625,
},
["Summon Blood Knight (Left 2)"] = {
222626,
},
["Summon Blood Knight (Right 1)"] = {
222627,
},
["Summon Blood Knight (Right 2)"] = {
222628,
},
["Chaos Pyre"] = {
222629,
222631,
},
["Doomhammer Pings Guards"] = {
222632,
},
["Credit Check"] = {
222633,
},
["Cataclysm Set"] = {
222635,
},
["Doomhammer Capital Cities Aura"] = {
222638,
},
["Skyshatter Set"] = {
222639,
},
["Pied Piper Targeter"] = {
222640,
},
["Pied Piper Charm"] = {
228512,
},
["[DND]Threat"] = {
222642,
},
["Heroes' Earthshatter Set"] = {
222643,
},
["Nature's Vigor"] = {
222644,
},
["Valorous Worldbreaker Set"] = {
222645,
},
["Follower of the Light"] = {
222646,
},
["Nobundo's Conquest Set"] = {
222647,
},
["Virtues of the Light"] = {
222648,
},
["Summon Thal'kiel General Bunny"] = {
222651,
},
["General Trigger 2 to Thal'kiel Bunny"] = {
222653,
},
["Thrall's Conquest Set"] = {
222654,
},
["Frost Witch Set"] = {
222655,
},
["Combat Time Controller"] = {
222657,
222666,
223012,
},
["Thal'kiel Dungeons - Try Talking"] = {
222659,
243585,
243586,
},
["Summon Thal'kiel History Bunny"] = {
222660,
228387,
},
["Scythe of Elune Visual"] = {
222661,
},
["Pied Piper Buff"] = {
222664,
},
["Consume Madness"] = {
222665,
},
["Combat Timeout"] = {
222668,
222669,
},
["Grouper Trigger"] = {
222684,
},
["Tur Ragepaw"] = {
222696,
222697,
222752,
222762,
222763,
},
["Summon Thalyssra"] = {
222712,
228697,
229263,
300640,
301778,
301781,
},
["Dream Conversation 1"] = {
222713,
},
["Dream Conversation 2"] = {
222714,
},
["Befoulment"] = {
222719,
222725,
},
["Xavius Intro"] = {
222726,
},
["Grow Tree"] = {
418094,
},
["Award Honor"] = {
222730,
275379,
275473,
299649,
1262703,
1270835,
},
["Conversation - Azsuna Imp"] = {
222733,
},
["Conversation - Azsuna Voidwalker"] = {
222735,
},
["Conversation - Azsuna Succubus"] = {
222741,
},
["Fel Annihilator OnEnterCombat"] = {
222744,
},
["Conversation - Azsuna"] = {
222746,
},
["Rakeesh Death"] = {
222748,
},
["Thal'kiel's Conversation"] = {
222749,
222825,
222844,
222869,
222899,
222921,
239576,
252928,
},
["Portal: Netherlight Temple"] = {
222754,
},
["Cenarion Raiment Set"] = {
222759,
},
["Blistering Vapors"] = {
222764,
},
["Stormrage Raiment Set"] = {
222766,
},
["Horrific Mortal Wounds"] = {
222771,
},
["Scare Bear"] = {
222772,
},
["Charged Slime"] = {
222774,
222788,
},
["Nightmarish Roar"] = {
222776,
},
["Genesis Raiment Set"] = {
222777,
},
["Return to Netherlight Temple"] = {
222779,
},
["Dreamwalker Raiment"] = {
222780,
},
["Cut to the Bone"] = {
222789,
1270709,
1270840,
},
["Malorne Set"] = {
222792,
},
["Dread Riposte"] = {
222794,
},
["Conversation - Azsuna Felguard"] = {
222800,
},
["Gotta Ketchum"] = {
222801,
},
["Rakeesh Flees"] = {
222803,
},
["Conversation - Azsuna Shivarra"] = {
222804,
},
["Rakeesh Dies"] = {
222805,
},
["Conversation - Azsuna Terrorguard"] = {
222806,
},
["Conversation - Azsuna Voidlord"] = {
222808,
},
["Conversation - Azsuna Observer"] = {
222811,
},
["Nordrassil Set"] = {
222812,
},
["Cosmetic Felstalker Eat"] = {
222818,
},
["Consumed by Fel"] = {
222819,
},
["Sparky Caught"] = {
222823,
},
["Dvalen Ironrune"] = {
222828,
},
["Cosmetic Brimstone"] = {
222830,
},
["Heroes' Dreamwalker Set"] = {
222831,
},
["Turbax Caught"] = {
222832,
},
["Conversation - Highmountain Imp"] = {
222833,
},
["Conversation - Highmountain Voidwalker"] = {
222834,
},
["Conversation - Highmountain Succubus"] = {
222835,
},
["Conversation - Highmountain Felguard"] = {
222836,
},
["Conversation - Highmountain Shivarra"] = {
222837,
},
["Conversation - Highmountain Terrorguard"] = {
222838,
},
["Conversation - Highmountain Voidlord"] = {
222839,
},
["Conversation - Highmountain Observer"] = {
222840,
},
["Summon Shade of Akama"] = {
222841,
},
["Conversation - Highmountain"] = {
222843,
},
["Whipsnap Caught"] = {
222845,
},
["Blaze Caught"] = {
222846,
},
["Slinky Caught"] = {
222847,
},
["Sticky Caught"] = {
222848,
},
["Conversation: Finale"] = {
222849,
},
["Conversation - Stormheim Imp"] = {
222850,
},
["Boon of the Salvager"] = {
222854,
},
["Boon of the Manaseeker"] = {
222855,
},
["Boon of the Bloodhunter"] = {
222856,
},
["Dis Guys Fancy"] = {
222857,
},
["Death Knights Stunned"] = {
222858,
},
["Conversation - Stormheim Voidwalker"] = {
222860,
},
["Conversation - Stormheim Succubus"] = {
222861,
},
["Conversation - Stormheim Felguard"] = {
222862,
},
["Conversation - Stormheim Shivarra"] = {
222864,
},
["Conversation - Stormheim Terrorguard"] = {
222865,
},
["Conversation - Stormheim Voidlord"] = {
222866,
},
["Conversation - Stormheim Observer"] = {
222867,
},
["Conversation - Stormheim"] = {
222868,
},
["_JKL - Healer Damage Me"] = {
222870,
},
["Disc"] = {
222874,
226635,
},
["Valorous Nightsong Set"] = {
222878,
},
["Nightmare Devilsaur"] = {
222879,
},
["Inferno Bolt"] = {
222880,
},
["Conversation - Val'sharah Imp"] = {
222882,
},
["Conversation - Val'sharah Voidwalker"] = {
222884,
},
["Conversation - Val'sharah Succubus"] = {
222885,
},
["Conversation - Val'sharah Felguard"] = {
222886,
},
["Conversation - Val'sharah Shivarra"] = {
222887,
},
["Conversation - Val'sharah Terrorguard"] = {
222888,
},
["Conversation - Val'sharah Voidlord"] = {
222890,
},
["Conversation - Val'sharah Observer"] = {
222893,
},
["Conversation - Val'sharah"] = {
222894,
},
["Malfurion's Conquest Set"] = {
222896,
},
["Conversation - Suramar Imp"] = {
222901,
},
["Minstrel Passive"] = {
222904,
},
["Minstrel Periodic"] = {
222905,
},
["Rakeesh Enters Combat"] = {
222908,
},
["Dreadlord Teleport"] = {
222909,
222910,
},
["Conversation - Suramar Voidwalker"] = {
222911,
},
["Mod Scale 175%"] = {
309994,
},
["Rainbow Thing"] = {
222913,
},
["Conversation - Suramar Succubus"] = {
222914,
},
["Conversation - Suramar Felguard"] = {
222915,
},
["Conversation - Suramar Shivarra"] = {
222916,
},
["Conversation - Suramar Terrorguard"] = {
222917,
},
["Conversation - Suramar Voidlord"] = {
222918,
},
["Conversation - Suramar Observer"] = {
222919,
},
["Conversation - Suramar"] = {
222920,
},
["Runetotem's Conquest Set"] = {
222922,
},
["Lasherweave Set"] = {
222923,
},
["Titanic Strike"] = {
222926,
},
["Death's Dance"] = {
222928,
222952,
},
["Winds of the North"] = {
222931,
222936,
},
["Hodir's Flash Freeze"] = {
222933,
},
["A Change in Scenery"] = {
222937,
},
["Revis Captain"] = {
222949,
},
["Velen and Rakeesh"] = {
222953,
},
["Advanced Telemancy Beacon 1 (Commons)"] = {
222959,
},
["Giantstalker Armor Set"] = {
222960,
},
["Kill Credit: \"Leying Lines: 02\""] = {
222961,
},
["Kill Credit: \"Leying Lines: Moonwhisper Gulch\""] = {
222962,
},
["Kill Credit: \"Leying Lines: 05\""] = {
222963,
},
["Summon Belath Dawnblade"] = {
222965,
},
["Advanced Telemancy Beacon 2 (Bazaar)"] = {
222966,
},
["Advanced Telemancy Beacon 3 (Vigil)"] = {
222968,
},
["Dragonstalker Armor Set"] = {
222969,
},
["Striker's Garb Set"] = {
222970,
},
["Cryptstalker Armor"] = {
222972,
},
["Demon Stalker Armor Set"] = {
222974,
},
["General Trigger 1 to Thal'kiel Bunny"] = {
222975,
228385,
},
["Rift Stalker Armor Set"] = {
222976,
},
["Advanced Telemancy Beacon"] = {
222982,
223070,
223078,
},
["Gronnstalker's Armor Set"] = {
222979,
},
["Heroes' Cryptstalker Battlegear Set"] = {
222980,
},
["Valorous Scourgestalker Battlegear Set"] = {
222989,
},
["Windrunner's Battlegear of Conquest Set"] = {
222990,
},
["Windrunner's Pursuit of Conquest Set"] = {
222991,
},
["Ahn'Kahar Blood Hunter's Battlegear Set"] = {
222993,
},
["dummy aoe"] = {
222994,
},
["Gathering Winds"] = {
222998,
222999,
223000,
},
["Conversation: Gallywix"] = {
223001,
223003,
223004,
223080,
223081,
223083,
223085,
223086,
223087,
223088,
223090,
223092,
223096,
223097,
223099,
223103,
223105,
223106,
223123,
223124,
223125,
223127,
223128,
223129,
},
["Black Lotus Grow Slow"] = {
223002,
},
["Fatally Wounded"] = {
223008,
},
["Wretched Ambush"] = {
223009,
223013,
223014,
223015,
223020,
223022,
223023,
223024,
223026,
223028,
223029,
},
["Poison Dagger"] = {
223010,
},
["Vile Belch"] = {
226976,
},
["Call Weird Growth"] = {
223019,
},
["Under Cover of Darkness: Quest Accept"] = {
223025,
},
["Pestilence Trigger"] = {
223032,
},
["The Imposter: The Old Barracks - Unshareable Personal Phase"] = {
223035,
},
["Chaos Sphere"] = {
223036,
},
["Players Enter Moonglade"] = {
223040,
},
["Summon Meryl"] = {
223042,
224331,
},
["Check for Two Vargoths"] = {
223043,
},
["Staff Vargoth Active"] = {
223044,
},
["Ping Meryl"] = {
223046,
224337,
},
["Vargoth and Vargoth Conversation"] = {
223053,
},
["Meryl Cloned"] = {
223059,
},
["Whisper to Players"] = {
223063,
},
["Plunder the Cove: Treasure Chest Looted"] = {
223095,
},
["Meryl Spawned"] = {
223102,
},
["Void Bunny"] = {
223113,
},
["Unleash the Hounds"] = {
223115,
223116,
223118,
},
["Sparks"] = {
223131,
384738,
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
["Titans Wrath"] = {
223133,
},
["Thorim's Colossal Might"] = {
223135,
},
["Mother's Caress"] = {
223136,
223137,
},
["Dreadlord Death"] = {
223141,
},
["Hide 2nd Choice NPCs"] = {
223142,
},
["Summon Graddoc"] = {
223144,
225442,
225444,
},
["Void Wispy State"] = {
223145,
},
["Cosmetic Boss Intro Stance"] = {
223146,
},
["Margaux Fruit Stomp Start Conversation"] = {
223150,
},
["Question Stelleris Libertine"] = {
223151,
},
["Earth-Shattering Shockwave"] = {
223155,
},
["Arcanist Regalia Set"] = {
223156,
},
["Cosmetic Fel Bolt"] = {
223157,
},
["Boss Ride Vehicle"] = {
223162,
},
["Netherwind Regalia Set"] = {
223168,
},
["A Jarl's Feast"] = {
223172,
223174,
},
["Fair Game"] = {
223176,
},
["Gift of Emeriss"] = {
223178,
},
["Gift of Lethon"] = {
223180,
},
["Gift of Taerar"] = {
223181,
},
["Glaive Cleave"] = {
223182,
},
["Frostfire Regalia Set"] = {
223183,
},
["Storm Crow"] = {
223184,
223185,
},
["Aldor Regalia Set"] = {
223186,
},
["Tirisfal Regalia Set"] = {
223187,
},
["Tempest Regalia Set"] = {
223188,
},
["Heroes' Frostfire Garb Set"] = {
223189,
},
["O'ros Rebirth"] = {
223190,
},
["Valorous Kirin Tor Garb Set"] = {
223191,
},
["Khadgar's Regalia of Conquest Set"] = {
223192,
},
["Sunstrider's Regalia of Conquest Set"] = {
223194,
},
["Bloodmage's Regalia Set"] = {
223195,
},
["Time Stop Aura"] = {
223207,
},
["O'ros Death Effect"] = {
223208,
},
["Planted Dirt Mound 1 Tracking Aura"] = {
223211,
},
["Planted Dirt Mound 2 Tracking Aura"] = {
223212,
},
["Teleport to Rift"] = {
223217,
223237,
225811,
247087,
247213,
247232,
},
["Brewhouse"] = {
223218,
},
["Blessed"] = {
223220,
278680,
},
["Lawbringer Armor Set"] = {
223231,
},
["Judgment Armor Set"] = {
223238,
},
["Redemption Armor"] = {
223247,
},
["Justicar Set"] = {
223252,
},
["Crystalforge Set"] = {
223255,
},
["Resto"] = {
223260,
226750,
226776,
},
["Lightbringer Set"] = {
223262,
},
["Heroes' Redemption Set"] = {
223263,
},
["Suramar Portal Column Effect"] = {
223264,
225997,
},
["Valorous Aegis Set"] = {
223265,
},
["Turalyon's Conquest Set"] = {
223266,
},
["Liadrin's Conquest Set"] = {
223267,
},
["Lightsworn Set"] = {
223268,
},
["Rune Drawing: Arcane 01"] = {
223278,
},
["Rune Drawing: Arcane 02"] = {
223279,
},
["Rune Drawing: Arcane 03"] = {
223280,
},
["Rune Drawing: Arcane 04"] = {
223281,
},
["Rune Drawing: Fire 01"] = {
223282,
},
["Rune Drawing: Fire 02"] = {
223283,
},
["Rune Drawing: Fire 03"] = {
223284,
},
["Rune Drawing: Fire 04"] = {
223285,
},
["Rune Drawing: Frost 01"] = {
223286,
},
["Rune Drawing: Frost 02"] = {
223287,
},
["Rune Drawing: Frost 03"] = {
223288,
},
["Rune Drawing: Frost 04"] = {
223289,
},
["Pinchshank's Blade"] = {
223290,
},
["Find Bone"] = {
223305,
},
["Bestow Faith"] = {
343618,
},
["Meteor Cleave"] = {
359812,
360378,
},
["Enter the Illidari: Shivarra - Sacrificing Sevis Brightflame 03"] = {
223315,
},
["Breaksam"] = {
223317,
},
["Absorbing Essence"] = {
223322,
223451,
404157,
404219,
404221,
},
["Activate Northern Surveying Pylon"] = {
223324,
},
["Activate Western Surveying Pylon"] = {
223325,
},
["Activate Eastern Surveying Pylon"] = {
223326,
},
["Activate Southern Surveying Pylon"] = {
223327,
},
["Glaive Blast"] = {
242780,
250913,
},
["Nightfallen Hunger Update"] = {
223334,
263159,
},
["Guest of Odyn"] = {
223335,
},
["Dummy Consume Fruit"] = {
223340,
},
["Launch Return Quest"] = {
223342,
},
["Fruit in Hand"] = {
223343,
},
["Enchanted Pen Periodic"] = {
223345,
},
["Enchanted Pen Passive"] = {
223346,
},
["Cured"] = {
223347,
},
["Summon Bubble to Vashj'ir"] = {
223348,
},
["Determine Bubble Destination"] = {
223353,
},
["Oozing Bile"] = {
223357,
223361,
},
["Summon Khadgar's Beacon"] = {
223356,
},
["Summon Erunak's Bubble to Vashj'ir"] = {
223369,
},
["Teleportal Lens Transform"] = {
223370,
},
["Planted Dirt Random Plant 1 Aura"] = {
223375,
223453,
},
["Planted Dirt Random Plant 2 Aura"] = {
223376,
223454,
},
["Planted Dirt Random Plant 3 Aura"] = {
223377,
223456,
},
["Planted Dirt Random Plant 4 Aura"] = {
223378,
223457,
},
["Planted Dirt Random Plant 5 Aura"] = {
223379,
223458,
},
["Planted Dirt Random Plant 6 Aura"] = {
223380,
223459,
},
["Planted Dirt Random Plant 7 Aura"] = {
223382,
223460,
},
["Planted Dirt Rare  Plant 8 Aura"] = {
223383,
223461,
},
["Planted Dirt Rare  Plant 9 Aura"] = {
223384,
223462,
},
["Planted Dirt Rare  Plant 10 Aura"] = {
223385,
},
["Tainted Bloodpetal"] = {
223400,
},
["Flag All"] = {
223405,
},
["7.0 Artifacts - 2nd and 3rd Artifact Failsafe"] = {
223406,
},
["Nightmare Energy"] = {
223408,
223410,
223482,
224200,
},
["Teleportation Nexus"] = {
223413,
},
["Cosmetic Nightmare Shadowy Appearance"] = {
223416,
},
["Summon Dread Spirit"] = {
223417,
},
["Feasting Plate"] = {
223418,
},
["Dread Charge"] = {
223419,
223504,
},
["Rumbling Slam"] = {
223420,
},
["Blood Trail"] = {
223426,
223520,
1284567,
},
["Blazing Leap"] = {
1298300,
1298301,
},
["Vestments of Prophecy Set"] = {
223436,
},
["Over Celebrated"] = {
223439,
},
["Vestments of Transcendence Set"] = {
223448,
},
["Vestments of Faith"] = {
223449,
},
["Helya Conversation - Post Helheim for Fury Warriors"] = {
223464,
},
["Incarnate Set"] = {
223465,
},
["Avatar Set"] = {
223466,
},
["Absolution Set"] = {
223467,
},
["Faith Set"] = {
223468,
},
["Sanctification Set"] = {
223469,
},
["Velen's Conquest Set"] = {
223470,
},
["Zabra's Conquest Set"] = {
223471,
},
["Crimson Acolyte Set"] = {
223472,
},
["Pay Respects"] = {
223475,
251372,
1293465,
1300043,
1300054,
},
["Nightslayer Armor Set"] = {
223477,
},
["Raise Mug"] = {
223478,
},
["Insult"] = {
223479,
225659,
1217479,
},
["Bloodfang Armor Set"] = {
223480,
},
["Bonescythe Armor Set"] = {
223481,
},
["Netherblade Set"] = {
223483,
},
["Deathmantle Set"] = {
223484,
},
["Slayer's Armor Set"] = {
223485,
},
["Heroes' Bonescythe Battlegear Set"] = {
223486,
},
["Valorous Terrorblade Battlegear Set"] = {
223487,
},
["Windfall Totem"] = {
223491,
},
["VanCleef's Battlegear of Conquest Set"] = {
223492,
},
["Atiesh to Khadgar"] = {
223494,
},
["Garona's Battlegear of Conquest Set"] = {
223495,
},
["Shadowblade's Battlegear Set"] = {
223496,
},
["Summon Khadgar's Gryphon"] = {
223501,
},
["Pamphlet"] = {
223505,
241997,
},
["Dread Impact"] = {
223506,
},
["Brulfist Idol"] = {
223507,
},
["IAAD"] = {
223508,
224003,
},
["Wisp"] = {
223509,
223510,
276240,
1265882,
},
["Sludge Crawl"] = {
223511,
},
["Spread Corruption"] = {
223519,
},
["Druid Order Hall Plant Plot 1 Looted"] = {
223523,
},
["Oreth the Vile - Level 3"] = {
223524,
},
["Siegemaster Aedrin - Level 3"] = {
223525,
},
["Guardian Thor'el - Level 3"] = {
223526,
},
["Mal'Dreth the Corruptor - Level 3"] = {
223527,
},
["Cadraeus - Level 3"] = {
223529,
},
["Apothecary Faldren - Level 3"] = {
223530,
},
["Magister Phaedris - Level 3"] = {
223531,
},
["Lieutenant Strathmar - Level 3"] = {
223532,
},
["Hertha Grimdottir - Level 3"] = {
223533,
},
["Shal'an - Level 3"] = {
223534,
},
["Spreading Nightmare"] = {
223541,
},
["Druid Order Hall Plant Plot 2 Looted"] = {
223542,
},
["Fury of the Vrykul"] = {
223543,
},
["Felheart Raiment Set"] = {
223544,
},
["Black Rook Hold Time of Day"] = {
223545,
},
["Nemesis Raiment Set"] = {
223546,
},
["Doomcaller's Attire Set"] = {
223547,
},
["Plagueheart Raiment"] = {
223548,
},
["Throw Arcflame"] = {
223556,
},
["Voidheart Raiment Set"] = {
223550,
},
["Corruptor Raiment Set"] = {
223551,
},
["Malefic Raiment Set"] = {
223552,
},
["Heroes' Plagueheart Garb Set"] = {
223553,
},
["Valorous Deathbringer Garb Set"] = {
223554,
},
["Kel'Thuzad's Regalia of Conquest Set"] = {
223555,
},
["Gul'dan's Regalia of Conquest Set"] = {
223558,
},
["Dark Coven's Regalia Set"] = {
223560,
},
["Free Kayn & Altruis: New"] = {
223563,
},
["Nut Crack"] = {
223564,
},
["Torch TEST"] = {
223566,
},
["Conjure Flask of Arcflame"] = {
223570,
},
["Vicious War Elekk"] = {
279150,
},
["Finna, Personal Phalanx"] = {
223580,
},
["Growing Mushroom"] = {
223581,
},
["Recently Summoned Finna"] = {
223583,
},
["Withered Presence"] = {
223599,
},
["Enter Book: Kobold A"] = {
223604,
},
["Enter Book: Kobold B"] = {
223605,
},
["Enter Book: Kobold C"] = {
223606,
},
["Enter Book: Skrog A"] = {
223607,
},
["Enter Book: Skrog B"] = {
223608,
},
["Enter Book: Skrog C"] = {
223609,
},
["Enter Book: Dragon A"] = {
223610,
},
["Enter Book: Dragon B"] = {
223611,
},
["Enter Book: Dragon C"] = {
223612,
},
["Legion Shield"] = {
223626,
},
["Arcane Construct Spawn Effect"] = {
223629,
},
["Throw Hypnotic Water Lily"] = {
223631,
},
["Lightbound Object Crash Visual"] = {
223638,
},
["Glob of Fel"] = {
223640,
223644,
223645,
},
["Oozing Rush"] = {
223671,
},
["Running Aground"] = {
223656,
223663,
},
["Stop Gul'dan: Quest Accept"] = {
223661,
},
["No Leaving"] = {
223664,
},
["Reverse Cast: Reveal"] = {
223672,
},
["Cancel Holy Wrath"] = {
223683,
},
["Cancel Arcane Bar"] = {
223684,
},
["Ping Harbor Citizens"] = {
223696,
},
["Withered Existence"] = {
223698,
223702,
},
["Battlegear of Might Set"] = {
223700,
},
["Gruesome Cleave"] = {
223704,
324323,
},
["Battlegear of Wrath Set"] = {
223705,
},
["Unstable Manashard"] = {
223707,
},
["Conqueror's Battlegear Set"] = {
223709,
},
["Bursting Slime"] = {
223710,
223714,
223716,
},
["Dreadnaught's Battlegear"] = {
223711,
},
["Warbringer Armor Set"] = {
223717,
},
["Death Cosmetic State"] = {
223721,
},
["Beastmaster"] = {
223727,
},
["Marksmanship"] = {
223728,
226328,
},
["Limb Smash"] = {
223731,
},
["Cosmetic - Carrying Basket 1"] = {
223738,
},
["Destroyer Armor Set"] = {
223739,
},
["Cosmetic - Carrying Basket 2"] = {
223741,
},
["Onslaught Set"] = {
223743,
},
["Summon Withered Shambler"] = {
223744,
},
["Heroes' Dreadnaught Set"] = {
223746,
},
["Valorous Siegebreaker Set"] = {
223749,
},
["Wrynn's Conquest Set"] = {
223752,
},
["Hellscream's Conquest Set"] = {
223759,
},
["Ymirjar Lord's Set"] = {
223760,
},
["Increased Damage"] = {
223761,
},
["Boost 2.0 [All] - Check For Pet"] = {
223763,
},
["Enigma Vestments Set"] = {
223765,
},
["Boost 2.0 [All] - Check For Poison"] = {
223767,
},
["Throw Poop"] = {
223769,
},
["Avenger's Battlegear Set"] = {
223770,
},
["Garments of the Oracle Set"] = {
223771,
},
["Deathdealer's Embrace"] = {
223772,
},
["In A Book"] = {
223773,
223774,
},
["Arcane Trap Detonation"] = {
223786,
232990,
},
["Dark Thoughts"] = {
223802,
223994,
1240388,
},
["Legion Attacks"] = {
223803,
224043,
},
["Advanced Dimensional Rifting"] = {
223806,
223807,
223808,
223809,
223810,
223811,
223812,
},
["Quest Credit: Legion Attacks"] = {
223813,
},
["Divine Purpose"] = {
223817,
408459,
},
["Calm Fox"] = {
223825,
},
["Branch of the Arcan'dor"] = {
223827,
223845,
223871,
},
["Tracking Quest - Stormheim Teleport"] = {
223834,
},
["Tracking Quest - Azsuna Teleport"] = {
223835,
},
["Tracking Quest - Val'sharah  Teleport"] = {
223836,
},
["Tracking Quest - Suramar Teleport"] = {
223837,
},
["Archaeology Project"] = {
223844,
223846,
223848,
223849,
223850,
223851,
223852,
223853,
223854,
223855,
223856,
223857,
223858,
},
["Charmed Withered Advanced"] = {
223847,
},
["Withered Guardian Aura Timer Advanced"] = {
223862,
},
["Azuregos Summoned"] = {
223863,
},
["Azuregos Summoned Cancel"] = {
223864,
},
["Summon Stalker Cosmetic Aura"] = {
223870,
},
["Call Assassins"] = {
223924,
223925,
223926,
},
["Turn Ally"] = {
223892,
223943,
},
["Give In To Darkness"] = {
223898,
},
["Illusionary Guise"] = {
223901,
223931,
},
["Azuregos Channel"] = {
223908,
},
["Frail Mind"] = {
223915,
},
["Skull of the Manari Wander Aura"] = {
223917,
},
["Corrupted Totem"] = {
223918,
},
["Ritual of Doom"] = {
1223521,
1224070,
},
["Cave Light"] = {
223928,
228548,
228557,
1301271,
1301279,
1303724,
1315029,
1315030,
1315031,
},
["Soul Dissolve"] = {
223932,
},
["Wavering Allegiances"] = {
223934,
},
["Ally of Darkness"] = {
223935,
},
["Trilliax Dead Cosmetic"] = {
223945,
},
["Jugulating Strike"] = {
223948,
},
["Soul Consume"] = {
223949,
},
["Sludge Eruption"] = {
223955,
223958,
},
["Fly to Acherus"] = {
223962,
},
["Kill Credit: \"The Fox and the Hound, Part 2, Defend Fox\""] = {
223969,
},
["Kill Credit: \"The Fox and the Hound, Part 2, Confront Fox Starter\""] = {
223970,
},
["Hunter's Rush"] = {
223971,
247145,
},
["[DND] Resume Step Pointer"] = {
223973,
},
["Gaze of the Damned"] = {
223974,
},
["Place"] = {
223976,
},
["Cosmetic - Reading Book"] = {
223977,
417397,
425593,
435565,
441838,
448184,
450339,
1214683,
1224600,
},
["Heroes' Scourgeborne Set"] = {
223981,
},
["Valorous Darkruned Set"] = {
223982,
},
["Thassarian's Conquest Set"] = {
223983,
},
["Koltira's Conquest Set"] = {
223984,
},
["Scourgelord's Set"] = {
223986,
},
["Magma Plated Set"] = {
223988,
},
["Elementium Deathplate Set"] = {
223989,
},
["Necrotic Boneplate Set"] = {
223990,
},
["Threat 1 - 15 Yards"] = {
223991,
},
["Lost Catacomb Set"] = {
223992,
},
["All-Consuming Maw Set"] = {
223993,
},
["Cyclopean Dread Set"] = {
223995,
},
["Conversation: Quest Complete"] = {
224002,
231268,
},
["Threat 1 - 40 Yards"] = {
224006,
},
["Red Crane Set"] = {
224011,
},
["Fire-Charm Set"] = {
224012,
},
["Sunrunner Summon"] = {
224013,
},
["Seven Sacred Seals Set"] = {
224014,
},
["Animkit - Kneel and Pet"] = {
224016,
},
["Somber Gaze Set"] = {
224017,
},
["Hurrcane's Eye"] = {
224019,
},
["Demon Hunter Tier 19"] = {
224022,
},
["Virinya Unlocked"] = {
224027,
225693,
},
["Spawn Tempomancer Virinya Buff Trigger"] = {
224029,
},
["Tempomancer's Grace"] = {
224030,
},
["100% Damage Reduction"] = {
224031,
},
["Transform Timer"] = {
224032,
},
["Ovin Unlocked"] = {
224045,
225696,
},
["Spawn Flameweaver Ovin Buff Trigger"] = {
224046,
},
["Sapling"] = {
224050,
},
["Krosus Submerge"] = {
224051,
},
["Cosmetic - Warden Cave Light (Scale x0.15)"] = {
224052,
},
["Cosmetic - Warden Orange Cave Light (Scale x0.50)"] = {
224054,
},
["Devilsaur's Stampede"] = {
224060,
224061,
},
["Loot Corpse"] = {
224063,
},
["Wake of Blood"] = {
224067,
224070,
249259,
249264,
},
["Valorous Worldbreaker"] = {
224068,
},
["Candle Light"] = {
224071,
449487,
464059,
},
["Devilsaur's Bite"] = {
224074,
},
["Eliminate Bug"] = {
224083,
},
["Exterminate Bug"] = {
224084,
},
["Lightbound Object Spotted"] = {
224097,
},
["Power of the Horsemen"] = {
224099,
224100,
224101,
224104,
},
["Velen Lays Rakeesh Down"] = {
224102,
},
["Clarity of Vision"] = {
224106,
},
["Take"] = {
224108,
},
["Instantly Despawn Personal Phase - Warlock - Caer Darrow"] = {
224110,
},
["Sausage On a Stick"] = {
224113,
369912,
},
["Lightning Burst Arming Aura"] = {
224117,
},
["Lightning Burst Control"] = {
224118,
},
["Ley Breath"] = {
224120,
},
["Lightning Burst Aura"] = {
224121,
},
["Icy Edge"] = {
247240,
},
["Red Burst"] = {
224129,
},
["Scrolls, Sigils, and the Nightborne Way"] = {
224130,
},
["Cosmetic Watering"] = {
224131,
},
["Twisted Runebindings"] = {
224132,
},
["Feral Aura"] = {
224134,
224581,
224587,
224597,
224628,
224636,
},
["Flowing Mists"] = {
224141,
224142,
},
["Swift Hunt"] = {
224143,
},
["Instantly Despawn Personal Phase - Frost Mage"] = {
224152,
},
["Grant Flight Path"] = {
224156,
},
["Absorbing Power"] = {
224159,
224360,
},
["Curious Manasaber Unlocked"] = {
224163,
225698,
},
["Ettin's Brawn"] = {
224165,
224167,
},
["Ping Palanquin"] = {
224168,
},
["Huntmaster's Infusion"] = {
224170,
224172,
224173,
},
["Run Wild"] = {
224176,
},
["Instantly Despawn Personal Phase - Holy Paladin"] = {
224180,
},
["Launch Quest - A Forgotten Enemy"] = {
224183,
224220,
},
["Launch Quest - Eyes of the Dragon"] = {
224184,
224221,
},
["Coldarra Questgiver Backup"] = {
224185,
},
["Warpwalking"] = {
224186,
224187,
},
["Leyline Mastery"] = {
224189,
224565,
},
["Troop Shipment Spawn Suppression"] = {
224190,
},
["Ravencrest's Legacy Launcher"] = {
224191,
},
["Moth"] = {
224192,
},
["Cloud Serpent"] = {
224195,
},
["Jellyfish"] = {
224198,
299587,
299613,
},
["Mana Kitten"] = {
224202,
},
["Dreamway Spirit"] = {
224203,
224207,
},
["Fish"] = {
224208,
},
["Blessing of Incineration"] = {
224210,
},
["Launch Quest - Harnessing the Holy Fire"] = {
224212,
},
["Launch Quest - Unleashing Judgement"] = {
224213,
},
["Launch Quest - The Nexus Vault"] = {
224215,
224224,
},
["Fel  Energy"] = {
224219,
},
["Launch Quest - Harnessing the Arcane"] = {
224222,
},
["Launch Quest - Arcane Unleashed"] = {
224223,
},
["Blessing of the Mountain"] = {
224226,
},
["Blessing of Swiftness"] = {
224228,
},
["Talfurion Cast"] = {
224231,
},
["Vineyard Minigame Tracking Aura"] = {
224237,
},
["Remove Stack of Vineyard Minigame Tracking Aura"] = {
224238,
},
["7.0 Order Campaign - Dalaran Aura"] = {
224240,
},
["Shadow Cracks"] = {
224241,
},
["Return to the Fel Hammer: Asha Ravensong 02 - Summon"] = {
224244,
},
["Tracking the Enemy A"] = {
224245,
},
["Summon Danica the Reclaimer"] = {
224250,
},
["Tracking the Enemy B"] = {
224251,
},
["Tracking the Enemy C"] = {
224252,
},
["Return to the Fel Hammer: Quest Accept 01"] = {
224255,
},
["Golem Activation"] = {
224256,
},
["Puckshot"] = {
224265,
},
["Void Seed"] = {
224269,
},
["Celestial"] = {
224270,
224271,
224272,
},
["Kill Credit: Meet Khadgar in Karazhan"] = {
224275,
},
["Shadow Demons"] = {
224277,
},
["Cosmetic Dissolve - Farthing"] = {
224283,
},
["Return to the Chamber of Shadows: Valeera Sanguinar 02 - Summon"] = {
224286,
},
["Return to the Chamber of Shadows: Quest Accept 01"] = {
224288,
},
["Abandon Quest - Priest - Light and Void"] = {
224295,
},
["Night Energy"] = {
224299,
224303,
},
["Push Item - Pestilential Hide of Nythendra"] = {
233902,
},
["Unfinished Totem"] = {
228494,
},
["Taxi Path"] = {
224318,
308187,
323773,
},
["Imp Summons"] = {
224319,
235119,
},
["Shield Slam!"] = {
224324,
},
["Cosmetic Arc Well Look"] = {
224325,
},
["Summon Acolyte"] = {
224338,
},
["Summon Hooded Priest"] = {
224339,
},
["Empower Duskwatch"] = {
224348,
},
["Quest Abandon"] = {
224352,
300148,
},
["Minion Butler Ability Callout 02"] = {
224355,
},
["Cancel Nights"] = {
224357,
},
["Preload PvE Appearance Personal Phase"] = {
224367,
},
["Instantly Despawn PvE Appearance Personal Phase"] = {
224368,
},
["Maniac Minion Ability Callout 01"] = {
224386,
},
["Ulthalesh Appearance"] = {
224395,
224396,
224405,
224651,
224652,
224653,
228646,
},
["Conversation: TEST"] = {
224400,
},
["Buff Me - Warpwalking"] = {
224404,
},
["Paddlefoot Noodle Soup"] = {
224406,
},
["Grilled Gamalost and Arcway Bisque"] = {
224407,
},
["Fish Fingers"] = {
224408,
},
["Maize Wrapped Ground Musken"] = {
224409,
},
["Vintner's Yeast and Spice Paste on Toast"] = {
224410,
},
["Individual Round Cheesy Frybread"] = {
224411,
},
["Buff Me -  Leyline Mastery 01"] = {
224414,
},
["Buff Me -  Leyline Mastery 02"] = {
224415,
},
["Buff Me -  Leyline Mastery 03"] = {
224416,
},
["Buff Me -  Leyline Mastery 04"] = {
224417,
},
["Buff Me -  Leyline Mastery 05"] = {
224418,
},
["Buff Me -  Leyline Mastery 06"] = {
224419,
},
["Buff Me -  Leyline Mastery 07"] = {
224420,
},
["Buff Me -  Leyline Mastery 08"] = {
224421,
},
["Suppress Vantus Runes"] = {
224422,
},
["Ancient Axe"] = {
224426,
224427,
},
["Ancient Blade"] = {
224428,
},
["Cosmetic Use Standing Loop"] = {
224439,
},
["Change Faction"] = {
224443,
},
["Summon Broodling"] = {
224445,
},
["Leeching"] = {
255725,
},
["Spitting Venom"] = {
224464,
},
["Energy Aura"] = {
224470,
},
["Energy Aura state 02"] = {
224472,
},
["Teleport Out of Lake Wintergrasp"] = {
224517,
},
["Glaive Attack"] = {
224518,
},
["Teleport - AFK"] = {
224520,
},
["Ping Iron Defenders"] = {
224545,
},
["Worgen Conversation"] = {
224546,
},
["Celestial Brand"] = {
224560,
},
["Empower Mana Wyrm"] = {
224562,
},
["Heating Up Warning"] = {
224592,
},
["Fel Dash"] = {
224596,
},
["Warglaive L"] = {
224622,
224623,
},
["Heavenly Crash"] = {
224632,
},
["Upheaving Stomp"] = {
224646,
},
["Update Titles"] = {
224648,
},
["Nightborne Astrologer Views Planets"] = {
224655,
},
["Call of the Brood"] = {
224661,
438877,
438879,
438883,
},
["Vicious Spiderling Venom"] = {
224663,
},
["Teleport: Falanaar"] = {
224669,
},
["Teleport: The Waning Crescent"] = {
224670,
},
["Hammer Strike"] = {
224673,
},
["Teleport: Twilight Vineyards"] = {
224674,
},
["Ping Ranzana"] = {
224676,
},
["Cosmetic - Stun (Permanent - Head Swirl Only, Attached to Top of Head)"] = {
224686,
},
["Blue Burst"] = {
224690,
},
["Green Burst"] = {
224691,
},
["Darting Slash"] = {
224698,
},
["Hurl Jetsam"] = {
224707,
224709,
},
["Lava Fountain Burst"] = {
224710,
},
["Dummy Ailen Ping"] = {
224714,
},
["Spinning Scythe"] = {
224718,
},
["Cavalry Charge"] = {
224732,
},
["Reverberating Strike"] = {
244321,
248475,
254926,
257997,
343209,
},
["Bribe Arluin Credit/Mana Spend 2"] = {
224742,
},
["Analyze"] = {
261376,
261377,
},
["Leyline Rift"] = {
224760,
224761,
233023,
233091,
233092,
},
["Bird of Prey"] = {
224764,
},
["Ward of the First Arcanist"] = {
224772,
},
["Executioner's Call"] = {
224776,
224778,
224779,
},
["Ping Skeleton"] = {
224780,
},
["Kalecgos Leaving"] = {
224784,
},
["Daglop Riding Visual"] = {
224785,
},
["Aura: Interrogated Cooldown"] = {
224789,
},
["Arcane Glow"] = {
224792,
},
["Light's Heart Stasis"] = {
224793,
224802,
},
["Celestial Calf Passive"] = {
224796,
},
["Celestial Calf Periodic"] = {
224797,
},
["Astral Breath"] = {
387401,
},
["For the Horde!"] = {
251500,
261586,
264299,
289061,
425747,
472305,
},
["Cosmetic Nightborne Reading Book"] = {
224814,
},
["Enraged Stomp"] = {
224817,
},
["Well Flush"] = {
224820,
},
["Blightburst"] = {
1254552,
},
["Containment Field"] = {
224825,
224829,
332452,
347254,
366171,
366173,
366179,
373780,
373781,
373783,
373968,
},
["Summon Earth"] = {
224826,
},
["Buff Me - Ward of the First Arcanist"] = {
224828,
},
["Ritual of the Executioner"] = {
224834,
224835,
224844,
},
["Call the Storm"] = {
224842,
224846,
224847,
224848,
246243,
381305,
},
["Mana Orb Visual"] = {
224840,
},
["Grace of the Sea"] = {
224841,
},
["Illidari Stand Summoned Demon Hunters: Teleport Visual"] = {
224843,
},
["Nether Imprisonment"] = {
224851,
224853,
224855,
224872,
},
["Elemental Raptor Transform"] = {
224854,
428470,
},
["Shadowy Ghost Visual State, Blue"] = {
224864,
264067,
283907,
294848,
},
["Search the Body"] = {
224870,
224876,
224883,
},
["Teleport to Un'goro"] = {
224877,
},
["Teleport to Thunder Bluff"] = {
224878,
},
["Teleport to Emerald Dreamway"] = {
224879,
294044,
},
["Teleport to Grizzly Hills"] = {
224880,
},
["Arcane Channel Missile"] = {
224885,
},
["Trol'kalar Cleave"] = {
224888,
},
["Teleport from Un'goro"] = {
224889,
225589,
},
["Teleport from Thunder Bluff"] = {
224891,
},
["Teleport from Emerald Dreamway"] = {
224893,
},
["Teleport from Grizzly Hills"] = {
224894,
},
["Azgalor Intro Yell"] = {
224899,
},
["Azgalor Lands Conversation"] = {
224906,
},
["Fel Meteor Swarm"] = {
224908,
224912,
},
["Azgalor Combat Conversation"] = {
224909,
},
["Azgalor 25% Conversation"] = {
224910,
},
["Azgalor Death Conversation"] = {
224911,
},
["Queue for Walled City"] = {
224915,
},
["Queue for Arcane Sanctum"] = {
224916,
},
["Queue for Imperator's Rise"] = {
224917,
},
["Queue for Slagworks"] = {
224918,
},
["Queue for Black Forge"] = {
224919,
},
["Queue for Iron Assembly"] = {
224920,
},
["Queue for Blackhand's Crucible"] = {
224921,
},
["Queue for Hellbreach"] = {
224922,
},
["Queue for Halls of Blood"] = {
224923,
},
["Queue for Bastion of Shadows"] = {
224924,
},
["Queue for Destructor's Rise"] = {
224925,
},
["Queue for The Black Gate"] = {
224926,
},
["Summon Earthen Ring Shaman"] = {
224927,
},
["Summon Darkspear Headhunters"] = {
224928,
},
["Il'gynoth Knockback Trigger"] = {
224929,
},
["Il'gynoth Knockback"] = {
224930,
},
["Summon Illidan"] = {
224931,
224932,
226792,
},
["Ride Coralback"] = {
224935,
},
["Corrupted Power Crystal"] = {
224936,
},
["CHANGE FINAL WORLD TAB LOC TO 1220 Teleport from Ravencrest's Legacy"] = {
224940,
},
["At Death's Door"] = {
224941,
},
["Will of the Legion"] = {
224944,
},
["Move to Sylvanas Conversation"] = {
224946,
},
["Thrall Crystal Hint Conversation"] = {
224950,
},
["Summon Thunder Bluff Braves"] = {
224952,
},
["Summon Dark Rangers"] = {
224954,
},
["Infinite Abyss"] = {
224976,
},
["Glaives"] = {
224980,
225197,
289465,
},
["Fel Glare"] = {
224982,
248486,
},
["Falanaar Echo"] = {
224986,
224987,
},
["Queue for Arcway Scenario"] = {
224994,
},
["Spider"] = {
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
["Below Decks"] = {
225004,
},
["Aluneth is Hostile Aura"] = {
225015,
},
["Flight to Dreamgrove"] = {
225016,
},
["Spiders!"] = {
225017,
},
["Aegwynn's Crystals of Binding"] = {
225020,
225027,
225028,
225030,
},
["Bug Zapping"] = {
225024,
},
["Placing Ancient Scroll of Meitre"] = {
225023,
225025,
225026,
},
["Summon Verstok"] = {
225029,
},
["Maintain Summon: Iadreth"] = {
225034,
},
["Nightmare Taint"] = {
225048,
},
["Illidan Test Spell 01"] = {
225054,
},
["Treesploshun"] = {
225058,
},
["Champion: Marin Noggenfogger"] = {
225061,
},
["Treestorm 1"] = {
225063,
},
["Treestorm 2"] = {
225064,
},
["Treestorm 3"] = {
225065,
},
["Apply Treestorm Auras"] = {
225066,
},
["Infuse with Life Essence"] = {
225068,
},
["Krosus 75% Conversation"] = {
225069,
},
["Krosus 50% Conversation"] = {
225070,
},
["Krosus 25% Conversation"] = {
225071,
},
["Warm Up For Prot Warrior Acquisition Scenario"] = {
225072,
},
["Lock Player Interface"] = {
225074,
},
["Mind Blank"] = {
225076,
},
["Champion: Fleet Admiral Tethys"] = {
225077,
},
["Warm Up For Arms Warrior Acquisition Scenario"] = {
225086,
},
["Champion: Lord Ravenholdt"] = {
225088,
},
["Aura: Hodir Move Up 1"] = {
225090,
},
["Embrace of the Aspects"] = {
225092,
},
["Horde Aggro Area Trigger Large"] = {
225098,
},
["Alliance  Aggro Area Trigger Large"] = {
225099,
},
["Fel Teleport"] = {
225103,
},
["Krosus Death Conversation"] = {
225106,
},
["Stage 5 Chasm Conversation"] = {
225109,
},
["Tyrande Conversation"] = {
225111,
},
["Skyjump to Val'sharah"] = {
225114,
225115,
},
["_JKL - SQL Reference"] = {
225121,
},
["Crystalline Shockwave"] = {
225716,
1233411,
1233416,
1243721,
1279371,
},
["Accelerando"] = {
225719,
},
["Delicious Cake!"] = {
225723,
231290,
},
["Arcane Swipe"] = {
385343,
},
["Nightwell Tranquility"] = {
225724,
},
["Nefarious Pact"] = {
225774,
},
["Enter Broken Shore Horde"] = {
225143,
},
["Enter Broken Shore"] = {
225144,
},
["All In: Oculeth Teleport"] = {
225154,
},
["Quest Accept: All In"] = {
225159,
},
["Skyjump to Azsuna"] = {
225162,
225163,
},
["Summon Fire Dogs"] = {
225164,
225165,
225174,
225175,
},
["Felblaze Eruption"] = {
225166,
225169,
225171,
},
["Summon Fire Lord"] = {
225172,
225178,
},
["Demon Within"] = {
225198,
},
["Growing Egg Sac Cosmetic"] = {
225204,
225259,
},
["Unwavering Assault"] = {
225207,
225208,
},
["Abandon Quest - Grommash Pre-Launch"] = {
225209,
},
["Immunity - Arcane"] = {
225210,
},
["Vehicle Boot Spell - Cancel Immunity"] = {
225211,
},
["Trigger Shadefruit Visual"] = {
225213,
},
["Trigger Purified Water Visual"] = {
225216,
},
["Trigger Night Lily Visual"] = {
225217,
},
["Dark Multishot"] = {
225218,
},
["Skyjump to Stormheim"] = {
225219,
225220,
},
["Wicked Slice"] = {
225222,
},
["Rockets!"] = {
225228,
225229,
},
["Arcane  Orb"] = {
225231,
},
["Skyjump to Suramar"] = {
225232,
225233,
},
["Finale Conversation"] = {
225234,
225236,
225242,
},
["Wave 1 Dead Conversation"] = {
225239,
},
["Turbo Cleave"] = {
225240,
225241,
},
["Arluin Bribe Checker"] = {
225244,
225245,
},
["Activate Nearby Ley Line Nodes"] = {
225246,
},
["Theryn Fed Checker"] = {
225248,
},
["Aluneth Freed Explosion"] = {
225253,
},
["AI Cast Mana Spend"] = {
225257,
},
["Summon Venomous Spiderling"] = {
225260,
225261,
225262,
},
["AI Cast Mana Spend 2"] = {
225264,
},
["AI Cast Feed Theryn"] = {
225265,
},
["Song of Flame"] = {
1228226,
},
["Voluntary Vehicle Exit Spell - Cancel Immunity"] = {
225293,
},
["Cancel Aura: Collecting Energy"] = {
225299,
},
["Warlock Tomb Scene"] = {
225301,
},
["Tomb of Sargeras: Fell Off Teleport Back"] = {
225303,
},
["Scrivening"] = {
225305,
},
["Deep Slash"] = {
225309,
225310,
225312,
},
["Cosmetic - Chaos Portal"] = {
225314,
},
["Teach Eagle Taxi Nodes"] = {
225315,
},
["Drake's Wrath"] = {
225324,
225325,
},
["Scaly Caught"] = {
225326,
},
["Scaly Hit By Fish"] = {
225327,
},
["Solace in the Light"] = {
225328,
},
["Maintain Summon: Thalyssra Guardian 01"] = {
225331,
},
["Summon Thalyssra Guardian 01"] = {
225332,
},
["Summon Arluin Guardian 01"] = {
225333,
},
["Maintain Summon: Arluin Guardian 01"] = {
225334,
},
["Illidan Stormrage"] = {
225336,
},
["Arluin 01 Area Trigger"] = {
225337,
},
["Thalyssra 01 Area Trigger"] = {
225338,
},
["Safety in the Shadows"] = {
225339,
},
["Sightless Eyes"] = {
225342,
},
["Siphoned Corpse"] = {
225345,
},
["Book Aura 1"] = {
225351,
},
["Book Aura 2"] = {
225352,
225353,
},
["Max Moon Guard Rep"] = {
225354,
},
["Threatening Roar"] = {
225358,
},
["Echo Aura 1"] = {
225359,
},
["Echo Aura 2"] = {
225360,
225361,
},
["Energy Tracker Initial Bird Transform"] = {
225364,
},
["Cannot Daze"] = {
225367,
},
["Barrier Aura 1"] = {
225369,
},
["Barrier Aura 2"] = {
225370,
225371,
},
["Energy Tracker Bird Transform"] = {
225375,
},
["Spider Transform Cast"] = {
225376,
},
["Stage 02: Guardians Run to Door"] = {
225377,
225378,
},
["Spit Blood"] = {
225379,
225380,
225381,
225382,
225383,
225384,
225385,
},
["Bird Transform Cast"] = {
225386,
},
["Energy Tracker Spider Transform"] = {
225387,
},
["Protective Shield"] = {
1226097,
},
["Fel Green Light"] = {
225392,
},
["Skyjumping - Vehicle State Done - JMC"] = {
225394,
},
["Ride Manasaber"] = {
225401,
},
["Placing..."] = {
225402,
449461,
1283828,
},
["Ping Blink Victim"] = {
225403,
},
["Delas' Vow"] = {
225421,
},
["Magical Plushie"] = {
225422,
},
["Rise, Paladin"] = {
225423,
225426,
},
["Find Frenzy Target"] = {
225424,
},
["Hungering Frenzy"] = {
225425,
225509,
225511,
},
["Self-Stun + Visual"] = {
225431,
},
["Violent Winds Cosmetic"] = {
225437,
225438,
225439,
225441,
},
["Wild Slash"] = {
225466,
255931,
},
["Time Echo Wait State - Arcanetic Ring"] = {
225471,
},
["Everything on Fire!"] = {
225479,
},
["Magical Scroll"] = {
225480,
},
["Grievous Rip"] = {
225484,
427635,
446779,
},
["Target Exclusion Aura"] = {
225486,
},
["Magical Book"] = {
225491,
},
["Launch Temple of Elune Scenario"] = {
225492,
},
["Llorian Unlocked"] = {
225493,
227086,
},
["Time Echo Wait State - Delphuric Beams"] = {
225494,
},
["Artifact Lootable"] = {
225496,
},
["Corrupted Infusion"] = {
225497,
225503,
},
["Can Cast Bad Ritual"] = {
225498,
},
["Conversation - Warrior Havi Intro"] = {
225499,
},
["Cancel Wounds All Around"] = {
225504,
},
["Time Echo Wait State - Permeliative Torment"] = {
225507,
},
["Time Echo Wait State - Epocheric Orb"] = {
225508,
},
["Vigilant Shot"] = {
225510,
},
["Glyph of Autumnal Bloom"] = {
233059,
},
["Frenzy Stalker Summon"] = {
225566,
},
["Teleportal Lens Transform SMALL"] = {
225569,
},
["Stalker Ping Hungerer"] = {
225570,
},
["Failed to Summon Sheep"] = {
225572,
},
["Champion: Thassarian"] = {
225575,
},
["Ridge of Laughing Winds"] = {
225576,
},
["Champion: Nazgrim"] = {
225577,
},
["Imbibe Nightwell"] = {
225579,
},
["Champion: Koltira"] = {
225580,
},
["Storm Brew: Abandon"] = {
225581,
},
["Suramar Portal Prevention 04"] = {
225584,
},
["Champion: Thoras Trollbane"] = {
225587,
},
["Priority Target"] = {
225591,
1242343,
},
["Teleport To Horde Stalker"] = {
225594,
228798,
290400,
},
["Magical Chair"] = {
225612,
},
["Writhing Egg Sac Ping"] = {
225618,
},
["Flag Credit: Aerodel"] = {
225625,
},
["Death Knight Pedestal"] = {
225626,
},
["Summon Aerodel"] = {
225628,
},
["Placing E.M.P."] = {
225629,
},
["EMP Visual State"] = {
225630,
225631,
225632,
226022,
},
["Speak to Allari"] = {
225648,
},
["Black Rook Rumble - Teleport Out Gate"] = {
225651,
},
["Treasure"] = {
225652,
257826,
344042,
344043,
344044,
344045,
344046,
344047,
344048,
344049,
},
["Greetings"] = {
225656,
461559,
},
["Threaten Gnome"] = {
225658,
},
["Hero Power"] = {
225660,
},
["Cancel Finale Cutscene"] = {
225661,
},
["Glitterfur"] = {
225664,
},
["Suramar Portal Prevention 05"] = {
225666,
},
["Zooooom!"] = {
225668,
},
["Reverse Cast Roc Trigger (DEMON CREATOR)"] = {
225671,
},
["Suramar Portal Prevention 06"] = {
225674,
},
["Feed Nightborne Wretch"] = {
225677,
225690,
},
["Marker"] = {
225681,
229939,
278475,
345080,
423422,
423444,
423450,
423454,
},
["Behold, A Weapon of the Ancients"] = {
225684,
},
["Nothing to See Here"] = {
225685,
},
["Druid Weapon Reaction"] = {
225686,
},
["Scythe Chat"] = {
225689,
},
["Champion: High Inquisitor Whitemane"] = {
225692,
},
["Claws of Ursoc Chat"] = {
225694,
225707,
},
["Fangs of Ashamane Chat"] = {
225695,
225709,
},
["G'hanir Chat"] = {
225697,
225714,
},
["Champion: Rottgut"] = {
225701,
},
["Contain Demon"] = {
225702,
},
["Champion: Amal'thazad"] = {
225703,
},
["Champion: Darion Mograine"] = {
225705,
},
["Cosmetic - Imp Summon"] = {
225706,
},
["Summon of Asher"] = {
225708,
},
["Time Echo Wait State - Conflexive Burst"] = {
225711,
},
["Time Echo Wait State - Spanning Singularity"] = {
225712,
},
["Fiery Enchant"] = {
225726,
},
["Activate Warden Owl"] = {
225728,
463466,
},
["Frost Enchant"] = {
225729,
},
["Arcane Enchant"] = {
225730,
},
["Strike Down"] = {
225732,
},
["Squirky's Bubble"] = {
225740,
},
["Squirky's Bubble Removal"] = {
225741,
},
["Exit Portal Convo"] = {
225742,
},
["Niskara Legion Portal"] = {
225745,
},
["Teleport to Warspear"] = {
225747,
},
["Teleport to Stormshield"] = {
225748,
},
["Anxious for Battle"] = {
225750,
225751,
},
["Squirky Passive"] = {
225755,
},
["Squirky Find Target"] = {
225756,
},
["Squirky Targeted"] = {
225757,
},
["Ysera Visuals"] = {
225758,
},
["Safety Exit Teleport"] = {
225759,
226060,
274682,
275024,
},
["Ebonhorn Barrel Exit"] = {
225760,
},
["Defense Matrix Unlocked"] = {
225773,
225775,
},
["Devil's Due"] = {
225776,
},
["Worker Intro Ebonhorn Convo"] = {
225779,
},
["Spellshard"] = {
225780,
},
["Cosmetic Channel Visual"] = {
225783,
},
["Ally Attack 01"] = {
225785,
},
["Ally Attack 02"] = {
225786,
225789,
225791,
225793,
},
["Sign of the Warrior"] = {
225787,
},
["Ally Attack 03"] = {
225792,
},
["Ebonhorn Leaves"] = {
225794,
},
["Pillars of Night"] = {
225805,
225806,
},
["Arcano-Wash"] = {
225820,
},
["Scatter Fawn"] = {
225827,
253715,
},
["Nightglow Wisp"] = {
225836,
},
["Waking Dream"] = {
225835,
225838,
225839,
278958,
392221,
392223,
},
["Where Arthas killed his father"] = {
225841,
},
["Manastorm FX Tornado"] = {
225842,
},
["Manastorm FX Crackle"] = {
225844,
},
["Send Reset Event"] = {
225849,
},
["Illidan Crash to Ground"] = {
225850,
},
["Push Active Ability to Bar"] = {
225860,
225862,
225863,
225864,
225865,
225866,
225867,
225868,
225869,
225870,
225872,
225873,
225874,
225875,
225876,
225877,
225878,
225879,
225880,
225881,
225882,
225883,
225884,
225885,
225886,
225887,
225888,
225889,
225890,
225891,
225892,
225893,
225894,
},
["Arrival Event"] = {
225918,
},
["Teleport: Altar of Kron"] = {
225920,
},
["Cosmetic - Chef's Hat visual for Hozen"] = {
225922,
},
["_JKL - Global Player Test"] = {
225924,
},
["Teleport Dalaran"] = {
225925,
},
["Arru - Level 3"] = {
225930,
},
["Bristlemaul - Level 3"] = {
225931,
},
["Crawshuk the Hungry - Level 3"] = {
225932,
},
["Spiritual Infusion"] = {
225934,
},
["Sekhan - Level 3"] = {
225935,
},
["Slumber - Level 3"] = {
225936,
},
["Iris Cosmetic"] = {
225937,
},
["Majestic Elderhorn - Level 3"] = {
225941,
},
["Teleport to the Emerald Dream"] = {
225949,
},
["Cosmetic - Secret Weapon Channeling"] = {
225950,
},
["Cosmetic Spirit Font Look"] = {
225952,
},
["Xavius Teleport to the Emerald Dream"] = {
225954,
},
["Tracking Quest - W2 - Dalaran - Talked to Khadgar"] = {
225957,
},
["Spellcaster"] = {
225958,
},
["Abandon - Clear Quest"] = {
225959,
226345,
232282,
},
["AI Cast - Vargoth's Retreat Magic Book"] = {
225961,
},
["Bloodthirsty Leap"] = {
225962,
225963,
},
["Arrived at Odyn's Forge"] = {
225964,
},
["Squirky Summon Bunny"] = {
225965,
},
["7.0 - Class Hall - All - Armaments - Hunter"] = {
225966,
},
["7.0 - Class Hall - All - Armaments - Death Knight"] = {
225967,
},
["7.0 - Class Hall - All - Armaments - Demon Hunter"] = {
225968,
},
["7.0 - Class Hall - All - Armaments - Druid"] = {
225969,
},
["7.0 - Class Hall - All - Armaments - Mage"] = {
225970,
},
["7.0 - Class Hall - All - Armaments - Monk"] = {
225971,
},
["7.0 - Class Hall - All - Armaments - Paladin"] = {
225972,
},
["7.0 - Class Hall - All - Armaments - Priest"] = {
225974,
},
["7.0 - Class Hall - All - Armaments - Rogue"] = {
225975,
},
["7.0 - Class Hall - All - Armaments - Shaman"] = {
225977,
},
["7.0 - Class Hall - All - Armaments - Warlock"] = {
225978,
},
["7.0 - Class Hall - All - Armaments - Warrior"] = {
225979,
},
["7.0 - Class Hall - All - Seal of Fate - Death Knight"] = {
225980,
},
["7.0 - Class Hall - All - Seal of Fate - Demon Hunter"] = {
225981,
},
["7.0 - Class Hall - All - Seal of Fate - Druid"] = {
225982,
},
["7.0 - Class Hall - All - Seal of Fate - Hunter"] = {
225983,
},
["7.0 - Class Hall - All - Seal of Fate - Mage"] = {
225984,
},
["7.0 - Class Hall - All - Seal of Fate - Monk"] = {
225985,
},
["7.0 - Class Hall - All - Seal of Fate - Paladin"] = {
225986,
},
["7.0 - Class Hall - All - Seal of Fate - Priest"] = {
225987,
},
["7.0 - Class Hall - All - Seal of Fate - Rogue"] = {
225988,
},
["7.0 - Class Hall - All - Seal of Fate - Shaman"] = {
225989,
},
["7.0 - Class Hall - All - Seal of Fate - Warlock"] = {
225990,
},
["7.0 - Class Hall - All - Seal of Fate - Warrior"] = {
225991,
},
["Exiting the Ingress"] = {
225993,
},
["Removed from the Circle"] = {
225994,
},
["Celestial Calf Passive 2"] = {
225996,
},
["Evacuate"] = {
226000,
278684,
278753,
279114,
279116,
290514,
290515,
434244,
434245,
},
["Celestial Calf Passive 2 Removal"] = {
226001,
},
["Testing Energize"] = {
226004,
},
["Cosmetic Ley Ward Visual"] = {
226007,
},
["Temple of the Jade Serpent Exit"] = {
226008,
},
["Elerethe Intro Convo"] = {
226009,
},
["Dreadbog - Level 3"] = {
226010,
},
["Darkshade - Level 3"] = {
226011,
},
["Seersei - Level 3"] = {
226012,
},
["Bahagar - Level 3"] = {
226013,
},
["Arcane Recall"] = {
226016,
},
["Druid Initial Transform"] = {
226017,
},
["Shield of the Magi"] = {
226023,
226024,
},
["Druid  Form"] = {
226025,
},
["Arcane Defense"] = {
226033,
},
["Holy Fire Aura - Cosmetic"] = {
226035,
},
["Voice of Thunder - Abandon Teleport"] = {
226042,
},
["Voice of Thunder - Abandon"] = {
226043,
},
["Shivarran Symmetry"] = {
226318,
},
["Druid Transform"] = {
226046,
},
["Hammer in the Deep - Abandon"] = {
226049,
},
["Hammer in the Deep - Abandon Teleport"] = {
226050,
},
["Burning Plate of the Worldbreaker check"] = {
226053,
},
["Skull of the Executed"] = {
226054,
},
["Override Interact Radius - 15 Yards"] = {
226058,
},
["Wardens: Outro Conversation (Humanoid)"] = {
226059,
},
["Arcing Crash"] = {
226061,
},
["Aiding the Elements"] = {
226064,
},
["Screeching Call"] = {
226070,
226079,
},
["Thicket Expulsion"] = {
226074,
},
["Waking Nightmares"] = {
226075,
},
["Allow Ground Slam Aura"] = {
226086,
},
["Place Seaforium Charge - Horde"] = {
226090,
},
["Arluin Interact"] = {
226092,
},
["Place Seaforium Charge - Alliance"] = {
226094,
},
["Heroic Weapons: Paladin"] = {
226101,
},
["Light Scale Gloves"] = {
226105,
},
["Light Scale Bracers"] = {
226106,
},
["Light Scale Belt"] = {
226107,
},
["Light Scale Jerkin"] = {
226108,
},
["Light Scale Boots"] = {
226109,
},
["Shamanic Treads"] = {
226110,
},
["Light Scale Pants"] = {
226111,
},
["Chain Hauberk"] = {
226112,
},
["Chain Boots"] = {
226113,
},
["Crackling Scale Breastplate"] = {
226114,
},
["Blue Chain Leggings"] = {
226115,
},
["Chain Bracers"] = {
226116,
},
["Chain Leggings"] = {
226117,
},
["Chain Gauntlets"] = {
226118,
},
["Chain Belt"] = {
226119,
},
["Spritescale Epaulets"] = {
226120,
},
["Chain Pauldrons"] = {
226121,
},
["Element Grips"] = {
226122,
},
["Heavy Scale Gauntlets"] = {
226123,
},
["Heavy Scale Wraps"] = {
226124,
},
["Spritescale Britches"] = {
226125,
},
["Heavy Scale Pants"] = {
226126,
},
["Spritescale Cinch"] = {
226127,
},
["Heavy Scale Shirt"] = {
226128,
},
["Heavy Scale Pauldrons"] = {
226129,
},
["Spritescale Jerkin"] = {
226130,
},
["Spritescale Gloves"] = {
226131,
},
["Heavy Scale Belt"] = {
226132,
},
["Spritescale Wraps"] = {
226133,
},
["Heavy Scale Boots"] = {
226134,
},
["Heavy Scale Hood"] = {
226135,
},
["Spritescale Circlet"] = {
226136,
},
["Spritescale Boots"] = {
226137,
},
["Give Demon Stone to Player"] = {
226138,
},
["Reforge Familiar"] = {
226140,
},
["Conversation: Train Troop A"] = {
226143,
},
["Ley Infusion Ping"] = {
226152,
},
["Boost 2.0 [Hunter|Beast] - Pacify Pet"] = {
226154,
},
["Boost 2.0 [InfantrySpecial] - Force Exit Combat"] = {
226155,
},
["Mark of the Moonspirit"] = {
226156,
226157,
226158,
},
["Maximum Repair"] = {
226159,
},
["Arrive in Meredil"] = {
226160,
226161,
},
["The Missing Vessel: Abandon"] = {
226162,
},
["Spiritual Infusion Cover"] = {
226163,
},
["Spiritual Infusion Ping"] = {
226164,
},
["Static"] = {
253866,
264785,
},
["All The Missiles"] = {
226166,
226167,
226168,
},
["Omegaplugg Spawn"] = {
226171,
},
["Kill Credit: Lord Maxwell Tyrosus"] = {
226173,
},
["Forceitem Owlcat Feather"] = {
226176,
},
["Unleashed Torrent"] = {
226181,
226195,
226196,
},
["Roll Trigger"] = {
226179,
226418,
},
["Xavius Energize Phase 1"] = {
226184,
},
["Xavius Energize Phase 3"] = {
226185,
},
["Cosmetic Naga Weapon Rack Form"] = {
226188,
},
["Arcway Scenario Finale: Enter Shal'Aran"] = {
226189,
},
["7.0 Paladin Order Hall Cosmetic - See World Quest Nuke Templar"] = {
226190,
},
["Xavius Energize Start"] = {
226192,
},
["Xavius Energize Phase 2"] = {
226193,
},
["Writhing Deep"] = {
226194,
},
["Summon Khadgar's Head"] = {
226201,
226202,
},
["Cosmetic - Large Arcane Explosion"] = {
226204,
},
["Dark Miasma"] = {
226207,
335699,
335711,
337180,
},
["Combat Ally - Cancel"] = {
226208,
},
["Overrun Cancel Aura"] = {
226213,
},
["Manifest"] = {
226218,
243010,
261783,
284986,
285246,
286529,
288688,
323871,
355701,
355845,
355906,
429043,
1257647,
1259816,
1264221,
},
["Forceitem First Book"] = {
226223,
},
["Forceitem Reward Book"] = {
226224,
},
["Volatile Resonance"] = {
1228446,
},
["Codex of the Tranquil Mind"] = {
226234,
},
["Stefan Frostbeard - Knockback"] = {
226235,
},
["Doom!!!"] = {
226243,
},
["Knock Stefan Frostbeard Back"] = {
226247,
},
["Skyhorn"] = {
226252,
226255,
226260,
226268,
},
["Cancel Snowfeather Aura"] = {
226253,
},
["Tracking Quest - W2 - Dalaran - Talked to Brann"] = {
226254,
},
["Suramar Portal Column Effect (Boathouse)"] = {
226261,
},
["Xe'ra Skybox"] = {
226265,
},
["Final Message: Holy Beam"] = {
226266,
},
["Mighty Mess Remover"] = {
226270,
},
["Codex of Command: Chains"] = {
226272,
},
["Release Felbound Manasaber"] = {
226280,
226289,
},
["AI Cast - Fel Portal"] = {
226282,
},
["1,000,000 Siege Damage"] = {
226283,
},
["Horde Teleport"] = {
226286,
},
["7.0 Demon Hunter Order Hall Cosmetic - See World Quest Nuke Core"] = {
226288,
},
["Banshee Pointlight"] = {
226299,
},
["Leystone Corruption"] = {
226307,
},
["Pet Stag"] = {
226308,
},
["Powered Module"] = {
226461,
},
["Eagle Spirit Form"] = {
226319,
},
["Soul Flame of Fortification"] = {
226323,
},
["Soul Flame of Alacrity"] = {
226333,
},
["Soul Flame of Insight"] = {
226334,
},
["Soul Flame of Rejuvenation"] = {
226335,
},
["Soul Flame of Castigation"] = {
226336,
},
["Demon Hunter Buff 6"] = {
226330,
},
["Demon Hunter Implementation 6"] = {
226337,
},
["Demon Hunter Implementation 7"] = {
226338,
},
["Demon Hunter Buff 7"] = {
226341,
},
["Broken Isles Pathfinder"] = {
226342,
233368,
329288,
},
["Cosmetic Nightborne Goober Visual"] = {
226343,
},
["Stone Shatter"] = {
226347,
},
["Dusty Boot Credit"] = {
226348,
},
["Stag Death"] = {
226356,
},
["Escape the Menagerie Credit"] = {
226358,
},
["7.0 Paladin Order Hall Cosmetic - See World Quest Nuke - Shipment State"] = {
226360,
},
["Tracking Quest - W2 - Dalaran - Jaina Leaves"] = {
226363,
},
["Glaiving"] = {
226365,
},
["Fel-Etched Glaives"] = {
226367,
226454,
},
["Holding the Tears of Elune"] = {
226373,
},
["To the Great Dark Beyond"] = {
226374,
226375,
},
["Pet Mechanical"] = {
226391,
},
["Pet Hydra"] = {
226395,
},
["Pet Rylak"] = {
226397,
},
["Pet Riverbeast"] = {
226398,
},
["Pet Direhorn"] = {
226399,
},
["Pet Clefthoof"] = {
226400,
},
["Dalaran Scene Skybox - Legion"] = {
226402,
},
["Dalaran Scene Skybox - Clear"] = {
226403,
},
["Ember Swipe"] = {
226406,
315740,
},
["Nightfire"] = {
357451,
422535,
},
["Cancel Priest Breadcrumb"] = {
226410,
226413,
},
["Summon Victim"] = {
226411,
},
["Ebonhorn Vault Door Convo"] = {
226416,
},
["Frostfire Portal Primed"] = {
226417,
},
["Treasure Chest Loc Detection"] = {
226419,
},
["Molten Ground"] = {
369117,
},
["Corrupted Wisp's Malevolence"] = {
226446,
},
["Astral Projection"] = {
226448,
},
["AI Cast - Nightmare Crystal"] = {
226449,
},
["Harnessing"] = {
373493,
},
["Cosmetic Nightborne Goober Visual (Closed)"] = {
226453,
},
["Leycarving"] = {
226455,
},
["AI Cast - Inferno Water"] = {
226456,
},
["Arcane Shocker"] = {
226458,
226460,
},
["Inferno Water"] = {
226478,
},
["Sanguine Ichor"] = {
226489,
},
["Fel-Etched Glaive 2"] = {
226501,
},
["Play Client-Side Scene: Broxigar Wrecks Face"] = {
226502,
},
["Unseen Protection: Abandon"] = {
226507,
},
["Teleport Meal"] = {
226508,
},
["Enemies of Air: Abandon"] = {
226509,
},
["7.0 Dungeon - Darkheart Thicket - Bonus Roll Loot - Boss 01"] = {
226523,
},
["7.0 Dungeon - Darkheart Thicket - Bonus Roll Loot - Boss 02"] = {
226524,
},
["7.0 Dungeon - Darkheart Thicket - Bonus Roll Loot - Boss 03"] = {
226525,
},
["7.0 Dungeon - Darkheart Thicket - Bonus Roll Loot - Boss 04"] = {
226526,
},
["THIEF!"] = {
226527,
},
["7.0 Dungeon - Black Rook Hold - Bonus Roll Loot - Boss 01"] = {
226533,
},
["7.0 Dungeon - Black Rook Hold - Bonus Roll Loot - Boss 02"] = {
226535,
},
["7.0 Dungeon - Black Rook Hold - Bonus Roll Loot - Boss 03"] = {
226536,
},
["7.0 Dungeon - Black Rook Hold - Bonus Roll Loot - Boss 04"] = {
226538,
},
["Meal Visual"] = {
226540,
},
["7.0 Dungeon - Court of Stars - Bonus Roll Loot - Boss 01"] = {
226550,
},
["7.0 Dungeon - Court of Stars - Bonus Roll Loot - Boss 02"] = {
226552,
},
["7.0 Dungeon - Court of Stars - Bonus Roll Loot - Boss 03"] = {
226553,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Loot - Boss 05"] = {
226555,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Loot - Boss 02"] = {
226557,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Loot - Boss 03"] = {
226558,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Loot - Boss 04"] = {
226560,
},
["Meat Transform"] = {
226562,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Loot - Boss 01"] = {
226564,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Loot - Boss 01"] = {
226565,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Loot - Boss 02"] = {
226566,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Loot - Boss 03"] = {
226567,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Loot - Boss 04"] = {
226568,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Loot - Boss 05"] = {
226569,
},
["7.0 Dungeon - Maw of Souls - Bonus Roll Loot - Boss 01"] = {
226570,
},
["7.0 Dungeon - Maw of Souls - Bonus Roll Loot - Boss 02"] = {
226571,
},
["7.0 Dungeon - Maw of Souls - Bonus Roll Loot - Boss 03"] = {
226572,
},
["7.0 Dungeon - Neltharion's Lair - Bonus Roll Loot - Boss 01"] = {
226573,
},
["7.0 Dungeon - Neltharion's Lair - Bonus Roll Loot - Boss 02"] = {
226574,
},
["7.0 Dungeon - Neltharion's Lair - Bonus Roll Loot - Boss 03"] = {
226575,
},
["7.0 Dungeon - Neltharion's Lair - Bonus Roll Loot - Boss 04"] = {
226576,
},
["7.0 Dungeon - The Arcway - Bonus Roll Loot - Boss 01"] = {
226577,
},
["7.0 Dungeon - The Arcway - Bonus Roll Loot - Boss 02"] = {
226578,
},
["7.0 Dungeon - The Arcway - Bonus Roll Loot - Boss 03"] = {
226579,
},
["7.0 Dungeon - The Arcway - Bonus Roll Loot - Boss 04"] = {
226580,
},
["7.0 Dungeon - The Arcway - Bonus Roll Loot - Boss 05"] = {
226581,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Loot - Boss 01"] = {
226582,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Loot - Boss 02"] = {
226583,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Loot - Boss 03"] = {
226584,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Loot - Boss 04"] = {
226585,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Loot - Boss 05"] = {
226586,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Loot - Boss 01"] = {
226587,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Loot - Boss 02"] = {
226588,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Loot - Boss 03"] = {
226589,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Loot - Boss 04"] = {
226590,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Loot - Boss 05"] = {
226591,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Loot - Boss 06"] = {
226592,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Loot - Boss 07"] = {
226593,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Loot - Boss 08"] = {
226594,
},
["7.0 Dungeon - Black Rook Hold - Bonus Roll Prompt - Boss 01"] = {
226595,
},
["7.0 Dungeon - Black Rook Hold - Bonus Roll Prompt - Boss 02"] = {
226599,
},
["7.0 Dungeon - Black Rook Hold - Bonus Roll Prompt - Boss 03"] = {
226600,
},
["7.0 Dungeon - Black Rook Hold - Bonus Roll Prompt - Boss 04"] = {
226603,
},
["7.0 Dungeon - Court of Stars - Bonus Roll Prompt - Boss 01"] = {
226605,
},
["7.0 Dungeon - Court of Stars - Bonus Roll Prompt - Boss 02"] = {
226607,
},
["7.0 Dungeon - Court of Stars - Bonus Roll Prompt - Boss 03"] = {
226608,
},
["7.0 Dungeon - Darkheart Thicket - Bonus Roll Prompt - Boss 01"] = {
226610,
},
["7.0 Dungeon - Darkheart Thicket - Bonus Roll Prompt - Boss 02"] = {
226611,
},
["7.0 Dungeon - Darkheart Thicket - Bonus Roll Prompt - Boss 03"] = {
226613,
},
["7.0 Dungeon - Darkheart Thicket - Bonus Roll Prompt - Boss 04"] = {
226615,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Prompt - Boss 01"] = {
226618,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Prompt - Boss 02"] = {
226619,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Prompt - Boss 03"] = {
226621,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Prompt - Boss 04"] = {
226622,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Prompt - Boss 05"] = {
226624,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Prompt - Boss 05"] = {
226625,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Prompt - Boss 02"] = {
226626,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Prompt - Boss 03"] = {
226627,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Prompt - Boss 04"] = {
226629,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Prompt - Boss 01"] = {
226636,
},
["7.0 Dungeon - Maw of Souls - Bonus Roll Prompt - Boss 01"] = {
226637,
},
["7.0 Dungeon - Maw of Souls - Bonus Roll Prompt - Boss 02"] = {
226638,
},
["7.0 Dungeon - Maw of Souls - Bonus Roll Prompt - Boss 03"] = {
226639,
},
["7.0 Dungeon - Neltharion's Lair - Bonus Roll Prompt - Boss 01"] = {
226640,
},
["7.0 Dungeon - Neltharion's Lair - Bonus Roll Prompt - Boss 02"] = {
226641,
},
["7.0 Dungeon - Neltharion's Lair - Bonus Roll Prompt - Boss 03"] = {
226642,
},
["7.0 Dungeon - Neltharion's Lair - Bonus Roll Prompt - Boss 04"] = {
226643,
},
["7.0 Dungeon - The Arcway - Bonus Roll Prompt - Boss 01"] = {
226644,
},
["7.0 Dungeon - The Arcway - Bonus Roll Prompt - Boss 02"] = {
226645,
},
["7.0 Dungeon - The Arcway - Bonus Roll Prompt - Boss 03"] = {
226646,
},
["7.0 Dungeon - The Arcway - Bonus Roll Prompt - Boss 04"] = {
226647,
},
["7.0 Dungeon - The Arcway - Bonus Roll Prompt - Boss 05"] = {
226648,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Prompt - Boss 01"] = {
226649,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Prompt - Boss 02"] = {
226652,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Prompt - Boss 03"] = {
226653,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Prompt - Boss 04"] = {
226654,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Prompt - Boss 05"] = {
226655,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Prompt - Boss 01"] = {
226656,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Prompt - Boss 02"] = {
226657,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Prompt - Boss 03"] = {
226658,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Prompt - Boss 04"] = {
226659,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Prompt - Boss 05"] = {
226660,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Prompt - Boss 06"] = {
226661,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Prompt - Boss 07"] = {
226662,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Prompt - Boss 08"] = {
226663,
},
["Focused Fel"] = {
226668,
},
["Kill Credit: Prophet Velen"] = {
226669,
},
["Servant Transform"] = {
226677,
},
["Teleport Self - Visual Only"] = {
226678,
},
["Weakening Blow"] = {
226679,
311019,
},
["Fel Fingers"] = {
226680,
},
["Crash"] = {
226689,
226695,
247996,
247997,
257279,
261527,
298587,
298588,
472834,
},
["Demon High Alert Ping"] = {
226697,
},
["On a Mission"] = {
226701,
},
["See Short Target A"] = {
226702,
},
["See Short Target B"] = {
226703,
},
["See Short Target C"] = {
226704,
},
["See Short Switch"] = {
226705,
},
["See Tall Target A"] = {
226706,
},
["See Tall Target B"] = {
226707,
},
["See Tall Target C"] = {
226708,
},
["See Tall Switch"] = {
226709,
},
["Speak to Sylvannas"] = {
226711,
},
["Summon Broxigar the Red"] = {
226712,
226714,
},
["Bumper Ping"] = {
226715,
},
["Fel Burst"] = {
226717,
239573,
1216839,
1253497,
},
["General Trigger 1 to Self"] = {
226721,
237874,
},
["Khadglobe Answer"] = {
226723,
},
["Ettin Rage"] = {
226737,
},
["Kill Credit: Plan Made"] = {
226758,
},
["New Blood: Abandon"] = {
226762,
},
["Stabilize Portal"] = {
234818,
235023,
352411,
},
["Hilt Smack"] = {
226770,
},
["Generic - 2s Fade In"] = {
226777,
},
["Cosmetic Knockback"] = {
226781,
1228475,
},
["Ladder Ride"] = {
226789,
},
["Wing Breaker"] = {
226794,
226796,
233229,
},
["Despawn Greathoof"] = {
226800,
},
["Returned from Great Dark Beyond"] = {
226811,
},
["Reinhardt Shield"] = {
226825,
},
["Conversation - Mograine Intro"] = {
226844,
},
["Blood of Our Enemy: Abandon"] = {
226849,
},
["When There's a Will, There's a Way: Abandon"] = {
226850,
},
["Following In His Footsteps: Abandon"] = {
226851,
},
["Pit Lord Reveal Complete"] = {
226853,
},
["Pit Lord Reveal"] = {
226854,
228117,
},
["Shal'Aran Leyline Feed"] = {
226856,
},
["Arcwine Connoiseur"] = {
226857,
},
["Kill Credit: Dreadlord"] = {
226858,
},
["Kill Credit: Pit Lord"] = {
226859,
},
["Thrall and Demon Trash Talk"] = {
226861,
},
["Arcane Amplification"] = {
226862,
},
["Force Player to Start Trash Talk"] = {
226864,
},
["Touch of the Arcan'dor"] = {
226865,
},
["Durant's Manaflask"] = {
226869,
},
["Dragon Transform Cancel"] = {
226871,
},
["Xe'ra's Call"] = {
226875,
226878,
},
["Harpoon Kill Credit"] = {
226883,
},
["Thrall Waxes"] = {
226886,
},
["Force Player to Start Thrall Waxing"] = {
226887,
},
["Bugfix"] = {
226904,
},
["Kill Credit: Campfire"] = {
226913,
},
["Forceitem Dalaran Hearhstone"] = {
226914,
},
["Kill Credit: Sword"] = {
226915,
},
["Kill Credit: Statue"] = {
226916,
},
["Erunak and Adelee Talk About Scepter"] = {
226917,
},
["Bedridden Meryl"] = {
226918,
},
["Combat Ally - Cancel Passive Bonus Buffs"] = {
226919,
},
["Energy Zap"] = {
226931,
},
["Conversation: Khadgar - Delay"] = {
226933,
},
["Energy Explosion"] = {
226937,
229496,
376772,
},
["Trench Run"] = {
226938,
},
["Ancient Mana Scavenging"] = {
226941,
226945,
226946,
},
["Odd Energy"] = {
226944,
},
["Cosmetic - Drink Mug"] = {
226952,
},
["Call to Xe'ra"] = {
226956,
226962,
226964,
226968,
226973,
228309,
},
["Ancient Memory"] = {
226957,
226961,
226965,
226969,
226972,
},
["Visions of the Dark Titan"] = {
226979,
226980,
226982,
226988,
227002,
227004,
227007,
227014,
227015,
227016,
227018,
227019,
227020,
227024,
227031,
227032,
},
["Demonic Ferocity"] = {
226991,
},
["Boost 2.0 [Druid|Balance] - Wait for Moonfire"] = {
227003,
},
["Boost 2.0 [Druid|Balance] - Wait for Solar Wrath Astral Power"] = {
227012,
},
["Ley Spark"] = {
227023,
},
["Severed"] = {
1312815,
},
["Tome of the Tranquil Mind"] = {
227041,
},
["Illidan Auto Attack"] = {
227044,
},
["Repair Portal"] = {
227048,
227050,
},
["Leave for Broken Shore Queue"] = {
227058,
},
["Summon Moon Guard Acolyte"] = {
227059,
227060,
227062,
227063,
227064,
227066,
227604,
227605,
227606,
227607,
},
["IGC Sarg spell test"] = {
227065,
},
["Fel Domination"] = {
227072,
474380,
},
["Moon Fall"] = {
227083,
},
["Mana Checker"] = {
227090,
},
["Stormrage"] = {
227102,
},
["Faint Arcane Echo Visual"] = {
227109,
},
["Blinking Arcane Echo Visual"] = {
227110,
},
["Pulsing Arcane Echo Visual"] = {
227111,
},
["7.0 Raid World Boss Bonus Roll"] = {
227117,
227118,
227119,
227120,
227121,
227122,
227123,
227124,
227125,
227126,
227127,
},
["7.0 Raid World Boss - Bonus Roll Prompt"] = {
227128,
227129,
227130,
227131,
227132,
227133,
227134,
227135,
227136,
227137,
227138,
},
["Spark-l"] = {
227149,
},
["Periodic Trigger Dummy"] = {
227152,
227163,
227552,
},
["Fury of the Cosmos"] = {
227154,
},
["Spear Toss"] = {
227158,
1300409,
},
["Warhawk"] = {
227160,
},
["[DNT] Cosmetic - Heart State - Love Canoe"] = {
227166,
},
["Summon Alodi"] = {
227167,
},
["Abscond"] = {
227172,
},
["Barrier of Force"] = {
227173,
},
["Fallout"] = {
227174,
},
["Boost 2.0 [Shaman|Enh] - Advanced Combat B - Watcher"] = {
227175,
},
["Boost 2.0 [Druid|Balance] - Advanced Combat B - Watcher"] = {
227176,
},
["Ryan's Test Aura"] = {
227182,
},
["[UNUSED]The Right Weapon for the Job: In Oceanus Cove Cave Micro"] = {
227204,
},
["Stage 04 Complete"] = {
227205,
},
["2nd Portal Opened"] = {
227210,
},
["Use Fury of the Cosmos"] = {
227211,
},
["Children's Week - Magni Conv"] = {
227222,
},
["Grommash Hold Invisibility"] = {
227223,
},
["Children's Week - Sylvanas Conv"] = {
227224,
},
["Siegebreak"] = {
227237,
227328,
},
["Teleport Up Stairs"] = {
227244,
227245,
},
["Teleport Down Stairs"] = {
227246,
227247,
},
["Segacedi Obscuration Aura"] = {
227248,
},
["Create Segacedi Obscuration Field"] = {
227249,
},
["Quick Mount"] = {
227252,
},
["Withered Commander"] = {
227261,
},
["Abandon Quest - Karazhan Pre-Launch"] = {
227271,
},
["Override Interact Radius - 4 Yards"] = {
227273,
},
["Cosmetic Gwindle Wand"] = {
227276,
},
["Summon Nightorb"] = {
227282,
227283,
},
["Coalesce Power"] = {
227297,
230210,
230212,
230225,
},
["World Quests"] = {
227303,
273743,
273746,
304905,
304906,
338946,
344241,
},
["DNT - Rudaux's Dance Floor"] = {
227309,
},
["Ravencrest Advances"] = {
227311,
},
["Disrupted Energy"] = {
227312,
},
["Poisonous Shank"] = {
227319,
},
["Summon Mackay Firebeard"] = {
227324,
},
["Gluttony"] = {
227327,
227330,
264004,
},
["Flight Master's Whistle"] = {
227334,
227343,
272863,
299200,
299319,
},
["Cosmetic Quest Highlight [INTERNAL ONLY]"] = {
227335,
},
["Riderless"] = {
227338,
},
["Summon Thalanor"] = {
227342,
},
["Magic Magnificent"] = {
227346,
227347,
227538,
232235,
},
["[DNT] Perma Stunned Till Death"] = {
227355,
},
["Capturing the Gateway: Abandon"] = {
227357,
},
["Spectral Charge"] = {
227365,
227367,
227587,
306818,
306823,
},
["Mod Scale +10% [DNT]"] = {
227369,
},
["Encounter Bounds Aura (Broken Room)"] = {
227371,
},
["Quest Launch: Suramar Breadcrumb"] = {
227373,
},
["Lethal On Board"] = {
227389,
227390,
},
["The Coin"] = {
227392,
227395,
},
["Top Decking"] = {
227393,
227396,
},
["Full Hand"] = {
227394,
227397,
},
["Defy Gravity"] = {
227406,
227444,
227447,
},
["Odyn Energy Controller - Holy"] = {
227407,
},
["New Growth"] = {
227408,
},
["Wondrous Radiance"] = {
227410,
},
["Odyn Energy Controller - Thunder"] = {
227411,
},
["Mana Infuse"] = {
227413,
},
["Shimmering"] = {
227422,
},
["Winged Assistant Wings"] = {
227450,
},
["Mana Devourer Energize"] = {
227451,
232066,
},
["Whirling Edge"] = {
227463,
227469,
227472,
227473,
285020,
},
["[DNT] Fire"] = {
227464,
413811,
466398,
1224510,
1224513,
1253629,
1253651,
1253653,
1253655,
1253659,
1253671,
1253681,
},
["Absorb Loose Mana"] = {
227466,
},
["[DNT] Kill Credit - Prot Ritual Complete"] = {
227470,
},
["Dismounted"] = {
227474,
269318,
401278,
1295040,
},
["Vandros Intro Conversation"] = {
227476,
},
["Candle Hat"] = {
227497,
},
["Maid Attire"] = {
227505,
},
["Multi-Headed"] = {
227512,
227642,
},
["Flashing Fangs"] = {
227514,
256390,
256391,
269624,
269625,
270651,
},
["Boost 2.0 - Abandon broken shore 3b quest"] = {
227516,
},
["Boost 2.0 - Flag intro quests 1 and 2 complete"] = {
227517,
},
["Energy Void"] = {
227523,
},
["Teleport from Lost Wisp [DNT]"] = {
227533,
},
["Acquisition Spec Confirmation Dialogue"] = {
227534,
228033,
228034,
228035,
228036,
228037,
228038,
228039,
228040,
228041,
228042,
228043,
228044,
228045,
228046,
228047,
228081,
228082,
228083,
228084,
228085,
228087,
228089,
228090,
228091,
228092,
228093,
228094,
228095,
228096,
228097,
228098,
228099,
228100,
228101,
228103,
},
["[DNT] Kill Credit - Allaris Killed"] = {
227537,
},
["Buff Cover H"] = {
227540,
},
["Tome of the Clear Mind"] = {
227563,
},
["Codex of the Clear Mind"] = {
227565,
227569,
},
["Guardian's Breath"] = {
227573,
227658,
227660,
227666,
227667,
227669,
227673,
228187,
232773,
232774,
232775,
232776,
232801,
232802,
232803,
232804,
232805,
232806,
232807,
232808,
232809,
232810,
232811,
},
["Warn Players of Magic Magnificent"] = {
227589,
},
["Basic Primer"] = {
227599,
},
["Intermission"] = {
227601,
1273410,
},
["Intermission end"] = {
227603,
},
["Unlimited"] = {
227613,
},
["Karazhan Naughty Opera Enters Combat"] = {
227619,
},
["Cover of Darkness"] = {
227635,
357419,
},
["Mounted Strike"] = {
227636,
272523,
},
["Iron Whirlwind"] = {
227637,
227643,
227646,
227651,
},
["Stamp"] = {
227638,
},
["Light Bound"] = {
227829,
},
["_JKL - SQL Helper"] = {
227668,
},
["Arcane Flight"] = {
227671,
},
["Jarod Dummy [DNT]"] = {
227708,
},
["Broxigar Dummy [DNT]"] = {
227710,
},
["Calling of the Council"] = {
227740,
},
["Spy Followed Credit"] = {
227748,
},
["Mod Scale 0%"] = {
227770,
},
["Global - Replace Stand With Ready1h (Spawn)"] = {
227771,
},
["Global - Replace Stand With Ready2h (Spawn)"] = {
227772,
},
["Global - Replace Stand With Ready Rifle (Spawn)"] = {
227773,
},
["Global - Replace Stand With Ready Bow (Spawn)"] = {
227774,
},
["Destroy Gateway"] = {
227788,
},
["Stage 2 Teleport"] = {
227791,
227792,
},
["Execution Scene"] = {
227801,
227803,
},
["Storm of Justice"] = {
227802,
232250,
},
["Spear of Light Immunity"] = {
227815,
},
["Headlong Charge"] = {
227816,
227833,
228344,
229480,
},
["Ping Crone"] = {
227819,
},
["Ride Broom"] = {
227821,
},
["Coat Check"] = {
227844,
227845,
227846,
},
["Already Has Artifact"] = {
227842,
227849,
262852,
},
["Artifact Knowledge"] = {
227850,
238562,
},
["Teleport Dalaran Scene Viewed"] = {
227857,
},
["Legion Launch Day - Auto Teleport"] = {
227858,
227859,
228934,
228968,
228969,
},
["Play Teleport Dalaran Scene"] = {
227861,
},
["7.1 Opera Naughty Intro Conversation"] = {
227864,
},
["Odyn Intro Completed"] = {
227865,
},
["Pre-Launch Khadgar State"] = {
227866,
},
["Cooking Research - Silver Mackerel"] = {
227867,
},
["In the Blink of an Eye"] = {
227871,
319651,
},
["Ghastly Purge"] = {
227872,
},
["Fallen Steeds: Abandon"] = {
227873,
},
["Unholy Attainment: Abandon"] = {
227874,
},
["Legion Launch Patch Quest Launch"] = {
227875,
258792,
265316,
281351,
},
["Winds"] = {
227878,
},
["Working with the Wardens: Abandon"] = {
227879,
},
["Preparations for Invasion: Abandon"] = {
227880,
},
["Leap into Battle"] = {
227882,
228688,
},
["Roaring Leap"] = {
227883,
227894,
227902,
229350,
},
["Reverser"] = {
227884,
},
["Awakening the Light: Abandon"] = {
227885,
},
["Power Tap Whisper"] = {
227888,
},
["Throwing SI:7 Off the Trail: Abandon"] = {
227890,
},
["Where in the World is Mathias?: Abandon"] = {
227893,
},
["Return to the Firelands: Abandon"] = {
227895,
},
["Empowering the Soul: Abandon"] = {
227897,
},
["Cauldron Dressing"] = {
227898,
},
["The Fallen Lion"] = {
227899,
},
["Ghost Trap"] = {
227900,
227908,
227909,
227960,
228685,
228691,
228692,
228693,
232685,
},
["Preparing for War: Abandon"] = {
227901,
},
["Fate of the Horde"] = {
227911,
},
["Freya's Spring: Abandon"] = {
227916,
},
["Poetry Slam"] = {
227917,
},
["In The Spotlight"] = {
227931,
},
["Clear Temporary Effects"] = {
227936,
},
["Skip Broken Shore Introduction"] = {
227951,
227952,
},
["Punch Ticket"] = {
227965,
},
["Bilewater Breath"] = {
228851,
},
["Despawn Volatile Energy"] = {
227968,
},
["Summon Khadgar's Upgraded Servant 1"] = {
227969,
},
["Summon Khadgar's Upgraded Servant 2"] = {
227971,
},
["Bookstorm"] = {
227978,
},
["General Trigger 1 (AE)"] = {
227979,
301348,
},
["Rabid Fan"] = {
227983,
},
["Dent Armor"] = {
227985,
},
["Pennies From Heaven"] = {
227999,
228000,
228008,
228009,
},
["Summon Khadgar's Upgraded Servant 3"] = {
228002,
},
["Charitable Donation"] = {
228010,
228017,
},
["Dead Broke"] = {
228014,
},
["Leftovers"] = {
228015,
},
["Valarjar's Bond"] = {
228016,
228018,
229469,
229529,
229530,
},
["Mist Infusion"] = {
228021,
},
["Val'kyr's Might"] = {
228022,
},
["Valarjar's Might"] = {
228024,
},
["Already Has Key"] = {
228031,
},
["Orb of Corrosion"] = {
228057,
228059,
228061,
},
["Aura: Hodir Thorim Room Entry"] = {
228071,
},
["Aura: Hodir Thorim Room Exit"] = {
228072,
},
["Warning: Anarchy"] = {
228116,
1306585,
},
["[DNT] Suramar Nightborn At Attention"] = {
228118,
228119,
231655,
},
["Warm Up Seamless Scenario"] = {
228122,
228123,
228124,
228126,
228129,
},
["Mistcaster"] = {
228125,
231736,
231852,
232327,
},
["Dungeon Preparation"] = {
228128,
},
["Start Boss 2 Intro Conversation"] = {
228134,
},
["Boon of the Nether"] = {
228138,
},
["Incensed"] = {
228142,
},
["No Man's Land"] = {
228157,
},
["In Depot"] = {
228158,
},
["On Grimrail"] = {
228159,
},
["Hammer Down"] = {
228164,
},
["(DNT) Tyrande Talks to Elothir 1"] = {
228169,
},
["Teleport from Destiny Unfulfilled"] = {
228170,
},
["Wait 3 Seconds then Phase Shift"] = {
228172,
},
["Cosmetic - Alpha State 75%"] = {
228176,
},
["[DNT] Check for Shadow Artifact"] = {
228179,
},
["Warden Tower PvP Flag"] = {
228181,
},
["Kill Credit: Ancient Mana Node"] = {
228183,
},
["Growing Egg Sac Cosmetic [DO NOT TRANSLATE]"] = {
228192,
},
["Called to Battle"] = {
228194,
},
["Off the Leash"] = {
228201,
},
["Create Mana Divining Stone"] = {
228203,
},
["Arena Starting Area Marker"] = {
228212,
},
["Severe Dusting"] = {
228213,
228221,
232165,
},
["Protected Energy"] = {
228217,
},
["Spell Blocker"] = {
228219,
},
["7FX Nightborne Arcane Portal State"] = {
228230,
},
["Signature Primer"] = {
228237,
},
["Runic Brand - Clean Up"] = {
228242,
},
["Rehgar Intro [DNT]"] = {
228263,
},
["Mae Stance Cosmetic"] = {
228268,
},
["Collecting Sample"] = {
401397,
},
["Phase 1 - Stormforged Periodic"] = {
228296,
},
["Phase 1 - Draw Power Periodic"] = {
228297,
},
["Mending Nether"] = {
228304,
},
["Unyielding Rend"] = {
228305,
},
["Learn Broken Isles Pathfinder"] = {
228311,
233367,
},
["Void Rain"] = {
228314,
},
["Near Brazier"] = {
228317,
},
["Volatile Charge"] = {
228328,
228331,
283570,
287642,
291184,
291185,
368969,
},
["Grab Fire"] = {
228341,
228359,
},
["Arcane Dissolve In"] = {
228343,
},
["Winter's Chill"] = {
371776,
385305,
},
["Breath of Dread"] = {
228370,
},
["Mists of Helheim"] = {
228372,
},
["Treasure Corpse"] = {
228375,
228392,
},
["Anchor"] = {
228376,
258873,
259397,
273694,
280993,
283380,
436334,
},
["Glyph of Falling Thunder"] = {
228378,
},
["Bind Spirit Res"] = {
228393,
},
["Mark of the Heavy Hide"] = {
228398,
228399,
},
["Mark of the Ancient Priestess"] = {
228400,
228401,
},
["Ping Felguard Marauders"] = {
228412,
},
["Arcane Font FX - Medium"] = {
228420,
},
["Spell Override: First Arcanist's Token"] = {
228427,
},
["Charging Bash"] = {
228431,
},
["Cosmetic: Nightborne Omni Cast"] = {
228432,
},
["The Imposter: Hay Bale - 03. Hay Bale Explosion"] = {
228433,
},
["Chain used aura"] = {
228434,
},
["Altar Area Dummy"] = {
228435,
},
["Stabilized Energy"] = {
228451,
228452,
228453,
228454,
228455,
228456,
228457,
228458,
228459,
228460,
},
["Signet of Melandrus"] = {
233001,
233005,
},
["Brysngamen, Torc of Helheim"] = {
228464,
},
["Bjorn's Instincts"] = {
228465,
},
["Good Tile Passed (DNT)"] = {
228480,
},
["Log Visual"] = {
228482,
},
["Flaming Demonheart"] = {
228489,
},
["Shadowy Demonheart"] = {
228490,
},
["Coercive Demonheart"] = {
228491,
},
["Whispering Demonheart"] = {
228492,
},
["Immense Demonheart"] = {
228493,
},
["Nightborne Wrath"] = {
228495,
},
["Conversation: Hakkar Appears"] = {
228506,
},
["Conversation: Hakkar Attacks"] = {
228510,
},
["Securing Ward"] = {
228517,
},
["Anchor Slam"] = {
228519,
230997,
283190,
},
["Flirt"] = {
228526,
},
["Ysera Corruption Movie"] = {
228531,
},
["Mark of Aquaos"] = {
228538,
},
["Shapeshift Form"] = {
228545,
},
["Reform Visual"] = {
228558,
272405,
},
["Reform Visual State 1"] = {
228568,
},
["Reform Visual State 2"] = {
228569,
},
["Allured"] = {
228576,
356129,
},
["Engulfing Power"] = {
228577,
},
["Lured"] = {
228578,
228607,
334772,
},
["Sylendra Talking Head"] = {
228586,
},
["Saving Foreman Oslow: Despawn Subdued Ettin on Kill Credit [DNT]"] = {
228623,
},
["Summon Karazhan Upside Down Trash Vehicle"] = {
228677,
},
["IGC_Movie_test"] = {
228679,
},
["Demon Questioned"] = {
228682,
},
["Volatile Foam"] = {
228824,
},
["Principles of War"] = {
228696,
},
["Kal'dorei Light Globe"] = {
228704,
228705,
},
["Cosemtic Phase Aura"] = {
228706,
},
["Return to the Black Temple: Play Movie"] = {
228721,
298916,
},
["Tentacle Strike"] = {
228728,
228767,
1262008,
},
["AICast Dye Fabric [DNT]"] = {
228732,
},
["Spear Transition - Holy"] = {
228734,
},
["Spear Transition - Thunder"] = {
228740,
},
["Goblin Jets Kit"] = {
228764,
},
["Goblin Jets"] = {
228765,
286109,
},
["Waylay Citizens"] = {
228771,
},
["Zap Civilian"] = {
228774,
},
["Create Conversation: Valewalker's Burden Outro"] = {
228777,
},
["Immune All"] = {
228779,
326701,
},
["Flowing Power"] = {
228789,
270638,
270640,
400836,
},
["Gripping Tentacle"] = {
228797,
228828,
229334,
},
["Warp In FX"] = {
228802,
},
["Cannon Blast!"] = {
228812,
228815,
},
["Fuse Fire"] = {
228816,
228822,
228823,
1264333,
1264334,
},
["Will of the Mountain King"] = {
228825,
},
["Burning Bones"] = {
228830,
},
["Jagged Shards"] = {
228834,
},
["Rappel Down"] = {
228841,
263705,
},
["Frenzy of the Worgen"] = {
228850,
},
["Moose Run"] = {
228855,
228856,
228857,
228860,
228866,
},
["Mana Generator Active"] = {
228861,
},
["Main Shield Active"] = {
228865,
},
["Chained Together"] = {
228876,
312383,
324194,
},
["Front of the Line"] = {
228878,
},
["Unholy Reckoning"] = {
228884,
},
["_JKL - DEBUG - Print Success"] = {
228888,
},
["Area Trigger Controller"] = {
228907,
366145,
366146,
366147,
},
["Examine Beacon"] = {
228908,
228989,
228990,
},
["Permanent Feign Death (Burned, Partial HP, Fel)"] = {
228909,
},
["Stormforged Spear"] = {
228932,
},
["Gather Vase"] = {
228922,
229000,
},
["Cage Release Ping"] = {
228926,
240791,
},
["Available"] = {
228943,
1247553,
},
["Summon Soul Fragment"] = {
228950,
},
["Summon Nightborne Gondola"] = {
228951,
},
["Dreamrunner Death Cry"] = {
228965,
},
["Oculeth's Message"] = {
228966,
},
["Evan O'Shivers - Burnt Aura"] = {
228970,
},
["Gate Siege - Cutscene"] = {
228972,
},
["Water Orb"] = {
228975,
228977,
},
["Coldmist Stalker Spawn"] = {
228976,
},
["Coldmist Stalker Web Spawn"] = {
228980,
},
["Wyrmtounge Eating Meat"] = {
228997,
228999,
},
["Cancel Maintain Summon: Thalyssra"] = {
229001,
},
["Cancel Maintain Summon: Arluin"] = {
229002,
},
["Transform: Siegemaster Mar'tak"] = {
229008,
},
["Targeting - Being Fixated"] = {
229011,
},
["Transform: Kormrok"] = {
229014,
},
["Nightborne Boat Ride"] = {
229015,
},
["An Elven Problem Completion Conversation"] = {
229017,
229073,
},
["2H Ready Paddle"] = {
229019,
},
["Ember Shield"] = {
229025,
},
["Transform: Kilrogg Deadeye"] = {
229033,
},
["Warm Up Suramar Siege Scenario"] = {
229034,
},
["Transform: Gurtogg Bloodboil"] = {
229036,
},
["Transform: Tyrant Velhari"] = {
229040,
},
["Imbued Silkweave Bag"] = {
229062,
},
["Transform: Xhul'horac"] = {
229046,
},
["Transform: Mannoroth"] = {
229057,
},
["Transform: Archimonde"] = {
229058,
},
["Boat Ride"] = {
229059,
229549,
},
["Summon Dazzle"] = {
229065,
},
["Cancel Aura: Carry Oculeth"] = {
229067,
},
["A Familiar Face Accept Conversation"] = {
229069,
},
["Medivh's Echo"] = {
229074,
234508,
234820,
},
["Medivh's Presence"] = {
229077,
},
["Wyrmtongue Butchering"] = {
229080,
229081,
},
["Throw Arcwine"] = {
229082,
},
["Structure Credit"] = {
229088,
},
["Wicked Soul"] = {
1286653,
},
["Revive Dazzle"] = {
229111,
229143,
229146,
},
["BUG - Immune: Knockback causing grey cast bars"] = {
229118,
},
["Powershot"] = {
229120,
229123,
229124,
229125,
229127,
270535,
},
["Gate Siege - Aftermath Scene"] = {
229128,
},
["Slippy Slain"] = {
229130,
},
["Summon Slippy"] = {
229131,
},
["Medivh Interact"] = {
229132,
},
["Recently Fixated"] = {
229135,
},
["Disintegrate"] = {
229153,
229933,
362357,
366738,
366739,
369694,
369787,
405391,
405413,
1239288,
1264151,
},
["Sit Down"] = {
229152,
},
["High Noon"] = {
229154,
279070,
},
["Send Jailer Event"] = {
229155,
},
["Transform: Gorefiend"] = {
229167,
},
["Test for Players"] = {
229168,
229169,
},
["Transform: Fel Lord Zakuun"] = {
229172,
},
["Volley Clean Up"] = {
229173,
},
["Vantus Rune: Odyn"] = {
229186,
},
["Vantus Rune: Guarm"] = {
229187,
},
["Vantus Rune: Helya"] = {
229188,
},
["Inverted Arcanymo"] = {
229190,
},
["Legion Portal Credit"] = {
229191,
},
["Nagrand Crowd Reaction Trigger"] = {
229193,
229194,
},
["Teleport LFG Dungeon: Eye of Eternity"] = {
229196,
},
["Nagrand Low Health Cooldown Aura"] = {
229205,
},
["Withered Dissolve In"] = {
229208,
301810,
},
["Nagrand Arena - Team Warsong"] = {
229211,
},
["Nagrand Arena - Team Frostwolf"] = {
229212,
},
["Electrifying the Dance Floor"] = {
229215,
229223,
229227,
229316,
229317,
229318,
229319,
229320,
229321,
229322,
229324,
229625,
229626,
229628,
229629,
229630,
229631,
229632,
229633,
229634,
229635,
229636,
229637,
229638,
229640,
229641,
229642,
229686,
236033,
236034,
236035,
236036,
236037,
236038,
236039,
236040,
236041,
236042,
},
["FLAME CRASH NEXT"] = {
229216,
},
["SOULSEVER NEXT"] = {
229219,
},
["Sound Wave"] = {
229221,
231710,
},
["Abandon Quest - Suramar Finale Scenario"] = {
229222,
},
["Siege Complete"] = {
229224,
},
["Void Dissolve Out"] = {
229225,
259767,
270699,
276692,
277050,
328572,
},
["Nightbane Transform"] = {
229226,
},
["Hologram"] = {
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
466883,
467255,
474042,
1221340,
},
["Cosmetic - Stunned State"] = {
229230,
},
["Identify Memory"] = {
229233,
229234,
229235,
},
["Mysterious Runebound Scroll"] = {
229239,
229240,
229268,
229274,
229440,
230391,
230394,
},
["Command: Fel Beam"] = {
229242,
},
["Fel Beam Visual"] = {
229245,
229246,
},
["Dreadmaw Cosmetic"] = {
229257,
229259,
},
["Moroes"] = {
229260,
},
["Presence of the First Arcanist"] = {
229266,
},
["Infused Mind"] = {
229267,
},
["Snobold Cosmetic"] = {
229271,
229272,
},
["Magma Rageling Cosmetic"] = {
229275,
229276,
},
["Winter Rageling Cosmetic"] = {
229277,
229278,
},
["Runeforged Servitor Cosmetic"] = {
229280,
229281,
229282,
},
["Command: Bombardment"] = {
229284,
},
["Knight Move"] = {
229298,
},
["Access Granted"] = {
229299,
1280667,
},
["Arcanist's Invisibility"] = {
229301,
229881,
},
["Raising Undead"] = {
229302,
},
["Boneshard Cosmetic"] = {
229303,
229304,
},
["Mana Generator Explosion"] = {
229306,
},
["Cowering"] = {
229308,
381959,
442431,
},
["Blightbreath Cosmetic"] = {
229309,
229310,
},
["Drudge Ghoul Cosmetic"] = {
229311,
229312,
},
["Stardust Cosmetic"] = {
229314,
229315,
},
["Step to This"] = {
229323,
229405,
229513,
},
["Horizontal Dummy"] = {
229325,
},
["Vertical Dummy"] = {
229326,
},
["Rook Move"] = {
229567,
229569,
229570,
},
["Upper Promenade Thalyssra Ping"] = {
229340,
},
["City Entrance Thalyssra Ping"] = {
229341,
},
["Terrace of Order Thalyssra Ping"] = {
229342,
},
["Artisan's Gallery Thalyssra Ping"] = {
229343,
},
["Bazaar Thalyssra Ping"] = {
229344,
},
["Waning Crescent Thalyssra Ping"] = {
229345,
},
["Gained Acces"] = {
229348,
},
["Make Dazzle Visible"] = {
229351,
},
["Feeding Birds"] = {
229353,
},
["Dazzle Fixate"] = {
229357,
},
["Teleport: Lighthouse"] = {
229361,
},
["Siege Scenario Wrap Up Scene"] = {
229362,
},
["Khadgar and Oculeth Banter"] = {
229368,
},
["Andaris Teleport"] = {
229369,
},
["Bishop Move"] = {
229544,
229546,
229557,
229558,
229560,
229561,
},
["Archmage's Prismatic Disc"] = {
229376,
241854,
287982,
},
["High Priest's Lightsworn Seeker"] = {
229377,
240981,
},
["Ban-Lu, Grandmaster's Companion"] = {
240963,
},
["Huntmaster's Loyal Wolfhawk"] = {
239829,
},
["Deathlord's Vilebrood Vanquisher"] = {
241411,
},
["Battlelord's Bloodthirsty War Wyrm"] = {
241491,
},
["TEMP Vashj'ir Intro Workaround"] = {
229390,
},
["Rando Conversation 01"] = {
229391,
},
["Cosmetic - Teleport"] = {
229397,
231577,
238689,
460889,
1214985,
1286511,
},
["7.X - Fix boosted characters who abandon Broken Shore"] = {
229399,
},
["Andaris Force Shield"] = {
229401,
229885,
},
["Throw Seed of Ruin"] = {
229403,
229406,
229412,
},
["Acquiring the Appearance"] = {
229414,
234765,
},
["Challenger's Triumph"] = {
229415,
229416,
229418,
229907,
229932,
229970,
234764,
},
["Slayer's Felbroken Shrieker"] = {
229417,
241856,
},
["Hungry Hungry"] = {
229419,
},
["Kill Credit - Secured Breach"] = {
229421,
},
["Royal Slash"] = {
229427,
229429,
229574,
},
["Flight to Thorim's Peak"] = {
229431,
},
["Teleport: Astravar Harbor"] = {
229432,
},
["Enchanted Cloud"] = {
229433,
463615,
463617,
463618,
},
["Arm Rebellious Citizen"] = {
229434,
},
["Teleport: Back to Shal'Aran"] = {
229436,
},
["Kill Credit - Spoke with Valtrois"] = {
229437,
},
["Chess Piece"] = {
229442,
229470,
},
["Pandaren Slain"] = {
229447,
},
["Huln Flashback: Summon Vehicle TEST"] = {
229448,
},
["Teleport from Huln Flashback TEST"] = {
229449,
},
["Player Cart Wins"] = {
229450,
235816,
},
["Enemy Cart Wins"] = {
229452,
},
["Ride Cloud"] = {
229453,
},
["Pull Coldbrew Rickshaw"] = {
229460,
229464,
229497,
},
["Dance Off"] = {
229465,
},
["Block Coldbrew Rickshaw"] = {
229475,
229476,
},
["Mythic: Call Add"] = {
229478,
},
["Nightborne Weaponry - Staff"] = {
229488,
},
["Royalty"] = {
229489,
458027,
464941,
464942,
},
["King's Court"] = {
229490,
229493,
},
["Brewmaster's Kick"] = {
229491,
229492,
},
["Placing Trap"] = {
229498,
},
["Midnight"] = {
248959,
259350,
361175,
},
["Teleport: The Purple Parlor"] = {
229500,
},
["Ring Bell"] = {
229516,
335055,
335200,
},
["Dwarven Pride"] = {
229518,
229519,
230363,
},
["Kill Credit: Talk to Kalec"] = {
229520,
},
["Kill Credit: Talk to Meryl"] = {
229521,
},
["Despawn Bird Clone"] = {
229523,
},
["Kill Credit: Talk to Ari"] = {
229525,
},
["Learn Track Mechanicals"] = {
229536,
},
["Place Wine"] = {
229537,
},
["Holding Grog"] = {
229539,
},
["Boss Aura"] = {
229540,
},
["Pouring Grog"] = {
229542,
229547,
},
["Nightborne Weaponry - Spellbreaker"] = {
229543,
},
["Teleport to Lighthouse"] = {
229548,
229550,
},
["Archaeology Trap - Highborne - Quest"] = {
229553,
},
["Give Grog"] = {
229554,
},
["Summon Angry Rock Spirit"] = {
229555,
},
["Knight  Move"] = {
229562,
229564,
229565,
},
["Clear Board"] = {
229566,
},
["Move Pieces"] = {
229572,
},
["Sweet Moves"] = {
229573,
229578,
229586,
},
["Mocking Laughter"] = {
229585,
},
["Indecision"] = {
229589,
},
["Fel FX"] = {
229590,
},
["Portal Transform"] = {
229598,
},
["Inanimate"] = {
229606,
},
["Short Temper"] = {
229621,
},
["Summon Nightborne Rebel"] = {
229624,
},
["Summon Nightfallen Rebel"] = {
229627,
},
["Training Rebels"] = {
229643,
},
["Energy Portal"] = {
229650,
229651,
},
["Frost Fire"] = {
229652,
},
["Kill Credit - Big Talk Done"] = {
229653,
},
["Apprentice Hat"] = {
229654,
},
["Odyn Achievement - Purple Tell"] = {
229656,
},
["Hippo Power"] = {
229657,
},
["Odyn Achievement - Red Tell"] = {
229658,
},
["Odyn Achievement - Yellow Tell"] = {
229659,
},
["Odyn Achievement - Blue Tell"] = {
229660,
},
["Odyn Achievement - Green Tell"] = {
229661,
},
["Lighting"] = {
229662,
237552,
243470,
255343,
306589,
307868,
320162,
376963,
382657,
391586,
414138,
416271,
416273,
418485,
418488,
427062,
427552,
1218313,
1226758,
1226761,
1228430,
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
1269492,
1287865,
1303345,
1315946,
},
["Apprentice Mantle"] = {
229663,
},
["Apprentice Robe"] = {
229664,
},
["Burn Robes"] = {
229666,
230961,
230963,
},
["Telemancy Ward"] = {
229667,
},
["Remove Dummy Aura"] = {
229675,
},
["Gleeful Immoliation"] = {
229679,
229680,
229683,
229943,
229949,
},
["Frayfeather Hatchling"] = {
229687,
237356,
237359,
},
["Ping Medivh"] = {
229688,
},
["Scratch"] = {
229692,
256337,
257258,
277623,
316511,
328291,
330399,
340627,
392466,
428669,
429932,
434526,
437289,
437829,
448818,
450188,
458361,
1219383,
},
["Nightborne Arcane Beam (Cosmetic)"] = {
229695,
},
["Hatching Frayfeather"] = {
229699,
},
["Suppressing Fire"] = {
278012,
},
["Spawn Hologram"] = {
229702,
},
["Save Wienhaus"] = {
229707,
229708,
},
["Skinning Splat"] = {
229710,
},
["Follower: Moroes"] = {
229712,
},
["Track Essence"] = {
229713,
},
["Teleport Goods"] = {
229718,
},
["Melee DPS"] = {
229721,
},
["AoE"] = {
229722,
},
["End Ritual Ping"] = {
229724,
},
["Steal Weaponry"] = {
229725,
},
["Dummy Ping - Vignette 1"] = {
229727,
},
["Ritual 1 Complete Ping"] = {
229728,
},
["Ritual 2 Complete Ping"] = {
229729,
},
["Place Cheese"] = {
229732,
},
["Exploding Demon Punch"] = {
229733,
},
["Place Rib Roast"] = {
229734,
},
["Sonny/Wes Slain"] = {
229736,
},
["Felfire Gate"] = {
229742,
245590,
},
["Channel Earth Energy"] = {
229748,
},
["Raid Door Shield"] = {
229749,
},
["Fortified Arcshield"] = {
229750,
},
["General Zeonar Spawn"] = {
229752,
},
["Charge Portal"] = {
229753,
},
["Teleport: Violet Citadel"] = {
229754,
},
["Spell Warning"] = {
229757,
229758,
229759,
229760,
229761,
229762,
229763,
229764,
268942,
327415,
},
["Trolling Them - Kill Credit"] = {
229765,
},
["Flawed Programming"] = {
229768,
229769,
229770,
229821,
},
["Shadow-Imbued Gem"] = {
229771,
},
["Fire-Imbued Gem"] = {
229772,
},
["Arcane-Imbued Gem"] = {
229773,
},
["Volunteer City Guard"] = {
229774,
231163,
231193,
},
["Frost-Imbued Gem"] = {
229777,
},
["Skyjump to Helheim"] = {
236618,
},
["Aura: 7.2 Helheim"] = {
229810,
},
["Shadow Activated"] = {
229815,
},
["Drudge Explosion"] = {
229816,
},
["Fire Activated"] = {
229817,
},
["Arcane Activated"] = {
229818,
},
["Frost Activated"] = {
229819,
},
["Splintering Crate"] = {
229820,
229966,
},
["Savage Willpower"] = {
229822,
},
["Boost 2.0 [Mage|Frost] - Watch for Flurry and  Brainfreeze"] = {
229823,
},
["Boost 2.0 [Mage|Frost] - On Flurry with Brainfreeze"] = {
229824,
},
["Multi Shot"] = {
229826,
229876,
},
["Rescue Refugee"] = {
229827,
229909,
229916,
229919,
},
["Create Missiles"] = {
229828,
},
["Fly to Black Rock Hold"] = {
229829,
},
["Wine Placed"] = {
229830,
},
["Meat Placed"] = {
229831,
234066,
},
["Cheese Placed"] = {
229832,
},
["Oil-Stained"] = {
229835,
229867,
},
["Drudge Fluid"] = {
229869,
229870,
},
["Big Red Rays"] = {
229871,
229872,
},
["Refugee Tracker Aura"] = {
229839,
},
["Cancel One Refugee Tracker Aura"] = {
229840,
},
["Puzzle Failed"] = {
229841,
},
["Moroes Intro"] = {
229842,
},
["Whirling Kick"] = {
229843,
},
["Fly Up Black Rock Hold"] = {
229844,
},
["Anti-Aircraft Guns"] = {
229845,
229846,
},
["Moroes Ability Callout Coat Check"] = {
229847,
229848,
},
["Moroes Ability Callout Ghastly Purge"] = {
229849,
229850,
},
["Storm, Earth, Fire"] = {
229853,
229855,
229856,
236177,
236178,
236179,
},
["Moment of Zen"] = {
229866,
},
["Zen Orb"] = {
229878,
229884,
},
["Go Go Go"] = {
229882,
},
["Terminate"] = {
403535,
403810,
1284932,
},
["Leaping Claw"] = {
229888,
229890,
},
["Fragment Destroyed"] = {
229894,
},
["Warning Squawk"] = {
229895,
},
["Frozen in Time"] = {
229899,
424924,
},
["Summon Weapon"] = {
229903,
},
["Brawl: Warsong Scramble"] = {
229908,
},
["Khadgar's Here!"] = {
229913,
229914,
},
["Temporal Defenses"] = {
229920,
},
["Lunelli Earth/Wind Channel"] = {
229922,
},
["Talon Rend"] = {
229923,
263852,
},
["Teleport: Back to Post Siege Khadgar"] = {
229931,
},
["Burnt Tips"] = {
229934,
},
["Progression Conversation"] = {
229935,
},
["Place Sigil"] = {
229941,
},
["The Oculeth Special"] = {
229942,
},
["Between Times"] = {
229958,
},
["Disquieted Mind"] = {
229961,
},
["Protected by Khadgar"] = {
229964,
},
["Summon Shield"] = {
229965,
},
["Pass the Orb!"] = {
229977,
229978,
},
["\"Mother's Orders\" Complete"] = {
229979,
},
["General Trigger 10 to Khadgar"] = {
229981,
},
["Legion Console"] = {
229982,
229986,
},
["Scorching Flames"] = {
229985,
},
["Orb Passed"] = {
229987,
},
["Helya's Horn"] = {
233883,
233975,
233980,
233984,
240186,
},
["Calling Mists"] = {
229999,
279731,
},
["Call Prisoners"] = {
230000,
230106,
},
["Check for Active Shield"] = {
230006,
},
["Devour Fel"] = {
230009,
},
["Time Check"] = {
230049,
},
["Powerless"] = {
230013,
},
["Boat Eject Prisoners"] = {
230014,
},
["Free Zeppelin Rides"] = {
230018,
},
["Free Drinks!"] = {
230023,
},
["Free Potions!"] = {
230025,
},
["Brawler's Spirit Healer"] = {
230027,
},
["Financial Participation Incentive"] = {
230029,
},
["Ring Servants Bell"] = {
230030,
},
["Random Fights"] = {
230033,
},
["Arrival Conversation"] = {
230037,
},
["Dummy Ping Silgryn and Kal"] = {
230051,
},
["Falcosaur Frenzy"] = {
230059,
},
["Boat Oar"] = {
230062,
},
["Summon Nightborne Prisoner"] = {
230071,
230099,
},
["Snowfeather Hatchling"] = {
230073,
230433,
},
["Direbeak Hatchling"] = {
230074,
230434,
},
["Sharptalon Hatchling"] = {
230075,
230435,
},
["Bloodgazer Hatchling"] = {
230076,
230437,
},
["Invasion Objective Complete"] = {
230077,
},
["Nullification"] = {
230083,
230094,
230098,
230115,
},
["Stabilize Rift"] = {
230086,
230089,
230258,
},
["Reinvigorated"] = {
230087,
},
["Inside Shrine Phase Area"] = {
230092,
},
["Summon Fel Crystal"] = {
230093,
230111,
230112,
230192,
},
["[DNT] Cosmetic - Heart State - Love Canoe - Periodic"] = {
230095,
},
["Learn Snowfeather Hatchling"] = {
230100,
},
["Dinner Bell"] = {
265407,
},
["Quite Satisfied"] = {
230102,
230103,
230104,
230105,
},
["Summon Rescue Gondola"] = {
230107,
},
["Learn Sharptalon Hatchling"] = {
230108,
},
["Learn Direbeak Hatchling"] = {
230109,
},
["Learn Bloodgazer Hatchling"] = {
230110,
},
["Apprentice Aggro"] = {
230113,
},
["Ogrewatch Hero Slain"] = {
230116,
},
["Ping Crystal"] = {
230117,
},
["Teleport: Karazhan"] = {
230118,
373515,
},
["Portal Activated"] = {
230119,
},
["Guardian's Familiar"] = {
230166,
},
["Wardens: Intro Conversation (Falcosaurs)"] = {
230126,
},
["Wardens: Outro Conversation (Falcosaurs)"] = {
230137,
},
["Surprise"] = {
230138,
1222228,
},
["Hydra Shot"] = {
230139,
230143,
232753,
240427,
242997,
},
["Preload Personal Phase"] = {
230145,
281307,
473639,
},
["Legion's Gaze"] = {
230152,
},
["Faithful Steward"] = {
230155,
},
["Clean House"] = {
230199,
},
["Falcosaur Sleep"] = {
230200,
},
["Hexagon Spell FX"] = {
230204,
},
["Kill Credit: Portal Activated"] = {
230205,
},
["Fel Enhanced"] = {
230217,
},
["Playing HexSweeper"] = {
230220,
},
["No Falcosaur Quest Aura"] = {
230230,
},
["Brawler's Gold"] = {
230231,
},
["General Trigger 1 On Falcosaur"] = {
230233,
},
["General Trigger 2 On Falcosaur"] = {
230234,
},
["General Trigger 3 On Falcosaur"] = {
230235,
},
["Kill Credit: Nightborne Prisoner"] = {
230243,
},
["Coalesce Souls"] = {
230247,
},
["Shadow Corruption"] = {
230248,
},
["Challenger's Purse"] = {
230250,
},
["Coalesced Soul"] = {
230251,
},
["Wounded Druid - Credit Aura"] = {
230253,
},
["Wounded Druid - Kill Credit"] = {
230256,
},
["Air Dash"] = {
230263,
230346,
232039,
245072,
245074,
320535,
471074,
},
["Fel Imbued"] = {
230269,
},
["Stranglethorn Streaker"] = {
230272,
},
["Dark Depths"] = {
230274,
240274,
},
["Leyline Manipulation"] = {
230275,
},
["Intro Conversation Cover"] = {
230283,
230428,
231364,
},
["Outro Conversation Cover"] = {
230284,
230432,
231368,
},
["Tank"] = {
230287,
},
["TEST KMS"] = {
230290,
},
["Stellagosa Taxi"] = {
230291,
},
["Turn on Energy Fields"] = {
230293,
230453,
230454,
230455,
230456,
},
["Ranged DPS"] = {
230322,
},
["Dual Boss"] = {
230326,
},
["Negative Energy Field"] = {
230328,
},
["Return to Start Position"] = {
230334,
},
["CC"] = {
230335,
},
["Ping Ship"] = {
230337,
},
["Goal Energy Field"] = {
230338,
},
["Crashing Comet"] = {
230339,
232254,
233024,
244580,
244581,
},
["Hybrid"] = {
230340,
},
["Talon's Vengeance Intro Complete"] = {
230349,
},
["Boss RP Convo Cover"] = {
230353,
},
["Set Self to Battleship Phase"] = {
230354,
},
["Fire RP Conversation"] = {
230355,
},
["Thundering Shock"] = {
230360,
},
["Vehicle Seat Cosmetic"] = {
230361,
},
["Arcfence"] = {
230371,
231968,
231969,
},
["Jump Pack"] = {
230373,
230374,
},
["HexSweeper Board"] = {
230378,
},
["Shriek"] = {
251719,
256526,
370225,
397216,
397726,
},
["Mark of Prey"] = {
282208,
282209,
},
["Successful Hunt"] = {
230382,
},
["Hunted"] = {
230383,
284586,
313193,
315043,
346188,
431332,
1225784,
1235035,
1237918,
1250947,
1293476,
1296161,
},
["Consuming Hunger"] = {
230384,
230855,
230920,
234459,
234661,
467239,
},
["Phloem's Mantle"] = {
230388,
},
["Create Mantle"] = {
230395,
230447,
},
["Helarjar World Quests"] = {
230408,
},
["Runebearer Spawn"] = {
230415,
},
["Legion Invasion Spawn (Imp)"] = {
230417,
},
["Mistvale Leap"] = {
230424,
230425,
},
["Devastating Strike"] = {
230438,
296976,
},
["Infernal Spike"] = {
230439,
233019,
233050,
233055,
233514,
241872,
},
["Checkpoint"] = {
230440,
272975,
276709,
328615,
377625,
377626,
1285728,
},
["Devastating Swipe"] = {
230442,
},
["Ping Withered"] = {
230445,
231699,
},
["Small Failure"] = {
230446,
},
["Ping Apprentice"] = {
230457,
},
["Starting a HexSweeper Game"] = {
230460,
},
["Forging Darkspear"] = {
230470,
},
["Kill Credit: Fel Energy expended"] = {
230473,
},
["Tracking Quest"] = {
230474,
230874,
230909,
230933,
231868,
231933,
231934,
232823,
247027,
247077,
247115,
247140,
247169,
247204,
247337,
262290,
277319,
277320,
277321,
277322,
277323,
277324,
277325,
277326,
277327,
277328,
277329,
277393,
277830,
277831,
277832,
277833,
277834,
277835,
277836,
277837,
277838,
277839,
277840,
277841,
277842,
277843,
277844,
277845,
277846,
277847,
277848,
277849,
277850,
277851,
277852,
277853,
277854,
277855,
277856,
277857,
277858,
277859,
277860,
277861,
278276,
278279,
278280,
278281,
281261,
281267,
281268,
281269,
281270,
281271,
281272,
281273,
281274,
281275,
281276,
281277,
281278,
281279,
281280,
281281,
281282,
281283,
281284,
281511,
281512,
281513,
303424,
309049,
309050,
312116,
317233,
332198,
332588,
343829,
343926,
343943,
345776,
345777,
345778,
345779,
350866,
350867,
350868,
350869,
350870,
357754,
359465,
366093,
366094,
366095,
366096,
366806,
366807,
366808,
366809,
377997,
399940,
400630,
400632,
403674,
403675,
430702,
435105,
438423,
438424,
438425,
438426,
438427,
438428,
438429,
438430,
438431,
438432,
438433,
470833,
473042,
1281070,
},
["Raethas'  Robe"] = {
230478,
},
["Longboat"] = {
230479,
230480,
230481,
230483,
},
["Rumbling Blow"] = {
230482,
},
["Rumbling Ground"] = {
230488,
406026,
},
["Destroy Fel Crystal"] = {
230489,
},
["Lobos'  Hat"] = {
230498,
},
["Blessing of Purification"] = {
230499,
},
["Boost 2.0 - Default Talent Driver"] = {
230503,
},
["Captured Drake"] = {
230506,
},
["Boastful Channel"] = {
230507,
},
[""] = {
278838,
309529,
353816,
421179,
421180,
421801,
},
["Destroy Fel Cannon"] = {
230670,
242721,
},
["Felsoul Experiments"] = {
230671,
},
["Summon Withered"] = {
230673,
230674,
230850,
230851,
230853,
230854,
231026,
231027,
231028,
231865,
},
["7.0 Professions - Fishing - Drop Fish"] = {
230773,
},
["Round Start"] = {
230842,
},
["Begin Experiment"] = {
230843,
230969,
},
["Boastful Squire Trinket"] = {
230846,
},
["Boastful Gruntling Trinket"] = {
230847,
},
["Create Hat"] = {
230849,
},
["Cancel the Game"] = {
230858,
},
["Experiment 1 Aura"] = {
230868,
},
["Experiment 2 Aura"] = {
230870,
},
["Experiment 3 Aura"] = {
230871,
},
["Time Remaining"] = {
230872,
230885,
230886,
230887,
231668,
232557,
293510,
452815,
},
["Torm Attack Door 2h"] = {
230873,
},
["Correct Barrel Selected"] = {
230877,
},
["Wrong Barrel Selected"] = {
230878,
},
["Torm Attack Door 1h"] = {
230880,
},
["Select Barrel"] = {
230882,
},
["Advanced Experimentation"] = {
230883,
},
["Start a Round"] = {
230884,
230891,
},
["On Quest"] = {
230893,
231640,
},
["Boastful Pony"] = {
230894,
},
["Round Success"] = {
230902,
},
["Boastful Wolf"] = {
230904,
},
["Game Complete"] = {
230907,
231959,
231960,
231961,
231962,
},
["Despawn Board"] = {
230908,
},
["Round Failure"] = {
230910,
},
["Conversation: Enter Survey Area"] = {
230918,
},
["Conversation: Survey Complete"] = {
230919,
},
["Credit - Apprentice Questioned"] = {
230921,
},
["Conversation: Experiments Complete"] = {
230922,
},
["Bonus Time"] = {
230923,
350441,
},
["Credit - Kyla Questioned"] = {
230924,
},
["Credit - Elaine Questioned"] = {
230925,
},
["Credit - Girrum Questioned"] = {
230926,
},
["Credit - Ku'ash Questioned"] = {
230927,
},
["Credit - Wix Questioned"] = {
230928,
},
["Credit - Kimzi Questioned"] = {
230929,
},
["Credit - Neal Questioned"] = {
230930,
},
["Orb"] = {
230932,
265315,
265348,
269487,
269756,
326713,
326769,
326770,
329249,
334774,
423277,
423278,
423279,
423280,
423281,
423282,
423283,
423284,
423285,
459829,
1232134,
1303580,
1303583,
},
["Deactivate Crystals"] = {
230937,
},
["Book"] = {
230940,
465654,
},
["Moo"] = {
230942,
},
["Call Servants"] = {
274255,
274256,
},
["Mana Probe"] = {
230948,
},
["Prereq - Xylem's Tower"] = {
230952,
},
["Ley Lightning"] = {
230953,
},
["Bull Horn"] = {
230957,
},
["Chains of Banishment"] = {
230958,
231147,
231155,
231157,
231158,
},
["The Secret Cow Level"] = {
230964,
230965,
},
["Permanent Feign Death (Burned, Fel, Drowned AnimKit)"] = {
230967,
},
["Banish Shadow"] = {
230968,
232750,
},
["Fel Resistance"] = {
230970,
},
["Temporal Alacrity"] = {
252472,
},
["Xylem Channeling"] = {
230977,
},
["Summon Portal to Cow Level"] = {
230979,
},
["Dummy Aura: ON A BOAT"] = {
230985,
},
["Get In"] = {
230986,
},
["Credit - Xylem Escapes"] = {
230991,
},
["Shadow Wrap"] = {
230994,
230995,
230996,
231632,
},
["The Master's Vase"] = {
231000,
},
["Cosmetic Shadow Wrap Spawn Spell"] = {
231001,
},
["Barbed Talons"] = {
231003,
},
["Ping Summons"] = {
231010,
286676,
311221,
312444,
314499,
322241,
364093,
386929,
386932,
},
["Withered Trainer"] = {
231014,
},
["Spell Chooser"] = {
231045,
},
["Conjure Elemental"] = {
231053,
231670,
},
["Analyzing Ley Energy"] = {
231062,
},
["Lightning Reflexes"] = {
231065,
},
["Boulder Strike"] = {
231086,
231124,
},
["Summon Resistant Withered"] = {
231090,
231093,
},
["Demon Hunter Setup"] = {
231104,
},
["Treasures of Broken Shore"] = {
231115,
},
["Tiny Pack"] = {
300933,
},
["Fel Shield Aura"] = {
231145,
},
["Creature Fel Shield"] = {
231153,
},
["Sky Jump"] = {
231167,
231168,
231173,
231179,
},
["Lesser Fel Radiation"] = {
231186,
},
["Felfire Cannon"] = {
231187,
231189,
231216,
231217,
231218,
231219,
231220,
231221,
},
["Bandage Matriarch"] = {
231191,
231197,
231198,
231199,
},
["Summon Invader"] = {
231192,
},
["Teleport Precast"] = {
231202,
237661,
361505,
},
["Arcane Rush"] = {
297910,
},
["Lunar Rune State"] = {
231210,
231236,
231239,
},
["Shadow  Rune State"] = {
231211,
231235,
231238,
},
["Drain Fel"] = {
231212,
231232,
231234,
234437,
},
["Cascading Strikes"] = {
231222,
231514,
},
["Ping Rune"] = {
231224,
243860,
},
["Rune Shift"] = {
231227,
231237,
231246,
243858,
243864,
243867,
},
["TEMP - CHANGE ME"] = {
231241,
},
["Bolstering Incantation"] = {
231248,
},
["Arcane Bolstering"] = {
231250,
},
["Arcane Meteor"] = {
231254,
},
["Has Minion"] = {
231259,
},
["Fog of War"] = {
231275,
239469,
284312,
286851,
301197,
354076,
},
["Accept Cover"] = {
231289,
},
["Ping Arluelle"] = {
231292,
},
["Thalyssra and Arluelle Conversation"] = {
231294,
},
["Shells"] = {
231301,
},
["Toolbox"] = {
231302,
},
["Soul of the Second Sight"] = {
231306,
},
["Summon Bone Servant"] = {
231312,
},
["Despawn Pet"] = {
231313,
},
["Arcanetic Lashing"] = {
231314,
},
["Instakill Self"] = {
231320,
296832,
326096,
455323,
1253906,
1255709,
},
["Copter"] = {
231322,
},
["Tome"] = {
231323,
433920,
433921,
433922,
434007,
434008,
434009,
434011,
434012,
434013,
434461,
},
["Retrieve Punch Card"] = {
231326,
},
["Terminal Explosion"] = {
231330,
231528,
},
["Fel Immersion"] = {
231336,
},
["Nightwell Discharge"] = {
231352,
},
["Transform Valarjar"] = {
231360,
231451,
},
["Breaking Out: Hidden Kill Credits to Player on Login Area-Assigned Aura"] = {
231371,
},
["Sentinel Strike"] = {
231381,
278214,
278215,
424217,
424241,
},
["Divine Retribution"] = {
406155,
},
["Divine Bolt"] = {
251614,
},
["Tentacle Slam Activate"] = {
231386,
},
["Soul Shield Prevention Aura"] = {
231387,
232760,
},
["_JKL - test merge"] = {
231389,
},
["Sever the Bond"] = {
231391,
},
["Burning Eruption"] = {
233025,
},
["Teleportation Aura"] = {
231399,
231402,
},
["Teleport: Evermoon Terrace"] = {
231400,
231401,
},
["Enslaved Soul"] = {
231409,
},
["Small Charm of Life"] = {
1239922,
},
["Small Charm of Inertia"] = {
1239917,
},
["Charm of Strength"] = {
1239915,
},
["Charm of Dexterity"] = {
1239913,
},
["Larry Soul"] = {
231425,
},
["Shadowblade's Murderous Omen"] = {
240982,
},
["Highlord's Golden Charger"] = {
241853,
},
["Archdruid's Lunarwing Form"] = {
241857,
243612,
243616,
243619,
243719,
},
["Farseer's Raging Tempest"] = {
241852,
},
["Defiant Blow"] = {
231448,
},
["Armor Preview Gold"] = {
231449,
},
["Radiant Barrage"] = {
231452,
},
["Destroy Spire of Woe"] = {
231457,
},
["Arcano Cleave"] = {
231461,
},
["Harvester Spawn"] = {
231490,
},
["Spire of Woe - Damage Effect"] = {
231492,
231517,
},
["Enslave Soul"] = {
231497,
233874,
240235,
},
["Spire of Woe Beam"] = {
231498,
231516,
},
["Serpent's Grand Charm"] = {
1239909,
},
["Stalwart's Grand Charm"] = {
1239903,
},
["Death Knight Beam"] = {
231506,
},
["Placing Bomb"] = {
231508,
},
["Boost Experience - Gryphon Safety Timer"] = {
231511,
},
["Boost Experience - Gryphon Safety Timer - Teleport"] = {
231515,
},
["Conversation: Nerus Appears"] = {
231520,
},
["Armor Cosmetic Spawn-In"] = {
231521,
},
["Purple Dunkball"] = {
231529,
},
["Rune of Torture"] = {
231531,
},
["Disrupt Rune"] = {
231534,
},
["Temp Cutscene"] = {
231536,
234237,
326547,
326550,
},
["Force Reaction Demons"] = {
231537,
},
["Tripwire"] = {
231539,
231540,
231553,
},
["Mending Light"] = {
231542,
},
["Long Range Trigger"] = {
231557,
},
["Helyatosis"] = {
231561,
235130,
},
["Progress Update"] = {
231566,
},
["Kro'nak Appears"] = {
231569,
},
["Drake's Breath"] = {
231572,
231573,
231574,
231575,
},
["Statuesque"] = {
231576,
231591,
231597,
231599,
285948,
},
["Teleport LFG Dungeon"] = {
231585,
232526,
232536,
233379,
233380,
234517,
284249,
306975,
324186,
337212,
361511,
},
["Victoire Intro Conversation"] = {
231593,
},
["Placing Offering"] = {
231600,
1239490,
},
["AI Cast - Placing Offering"] = {
231601,
},
["Ch 5 Intro Event Complete"] = {
231607,
231693,
},
["Cosmetic - lift off"] = {
231613,
},
["Summon Karam"] = {
231614,
231615,
},
["Unsummon Karam"] = {
231616,
},
["Slowfall Area Trigger"] = {
231617,
},
["Slowfall"] = {
231618,
359746,
360328,
360329,
408948,
},
["Hidden Threats"] = {
231621,
},
["Shot Taken Marker"] = {
231624,
},
["Sound Wave Trigger"] = {
231625,
},
["Horn of the Frostwyrm"] = {
231629,
},
["Drop the Bass! Wave"] = {
231631,
},
["Essence Font"] = {
353937,
},
["Scored"] = {
231636,
},
["Questioning"] = {
231637,
295773,
295775,
295776,
1244409,
1244418,
},
["Create Manifesto"] = {
231641,
},
["Drop the Bass! Trigger"] = {
231643,
},
["Simulate Life"] = {
231734,
233144,
},
["Dunk Range Trigger"] = {
231650,
},
["Dunk"] = {
231651,
},
["[DNT] Harbor Nightborne At Attention"] = {
231654,
},
["Long Range Override"] = {
231658,
},
["Dunk Range Override"] = {
231660,
},
["Drop the Bass!"] = {
231662,
},
["Design Life"] = {
231664,
231936,
231983,
232008,
232009,
},
["Rozzeleth is Near"] = {
231666,
},
["Improved Sprint"] = {
231691,
},
["Flight to Broken Shore"] = {
231695,
},
["RP Seen"] = {
231697,
},
["Cosmetic Rising Souls"] = {
231700,
},
["Elements of Fire"] = {
231704,
},
["Ari Event"] = {
231706,
},
["Arcane Beam (Cosmetic)"] = {
231707,
235204,
236337,
},
["Sound Wave Passive"] = {
231711,
},
["Drop the Bass! Passive"] = {
231713,
},
["Dispersing Fire Energy"] = {
231717,
237279,
},
["Deadened Nerves"] = {
231719,
},
["Inspect Duskwatch Scrying Orb"] = {
231720,
},
["Simulated Life"] = {
231724,
231767,
232355,
232362,
232363,
232365,
232366,
232367,
232369,
232370,
234172,
},
["Summon Assassin Boss"] = {
231728,
},
["Disorienting Smoke"] = {
231730,
},
["Ping Karam - Assassin Boss"] = {
231733,
},
["Devour Soul"] = {
240014,
},
["Ping Karam - Run to Broken Shore"] = {
231739,
},
["Teleport to Lunar Crucible"] = {
231740,
},
["Nightborne Soulstone Fel - Imprisoned"] = {
231745,
},
["Arcane Winds"] = {
231747,
231759,
},
["Pleading"] = {
231748,
},
["Awaiting Judgment"] = {
231751,
},
["Remind Player"] = {
231758,
},
["Dispel Runes"] = {
231761,
},
["Portal Effect: The Broken Shore"] = {
231763,
},
["Precision Sensors"] = {
231764,
},
["Scathing Bite"] = {
231772,
},
["Blackfeather Messenger Kill Credit"] = {
231776,
},
["Demonic Rage"] = {
474197,
1223533,
},
["Meatball Hungry"] = {
231779,
231782,
},
["Felwing Swarm"] = {
231781,
},
["Kill Phase"] = {
231783,
244525,
},
["Dunk Shot"] = {
231789,
},
["Fire Wave 01"] = {
231797,
},
["kill credit"] = {
231798,
},
["Ly'leth Message 1"] = {
231801,
},
["Ly'leth Message 2"] = {
231802,
},
["Ly'leth Message 3"] = {
231803,
},
["Ly'leth Message 4"] = {
231804,
},
["Fire Wave 02"] = {
231805,
},
["Fire Wave 03"] = {
231806,
},
["Fire Wave 04"] = {
231807,
},
["Fire Wave 05"] = {
231808,
},
["Memory Drain"] = {
231810,
},
["Summon Fire Elemental - Wave 01"] = {
231812,
},
["Green Dunkball"] = {
231813,
},
["Orange Dunkball"] = {
231814,
},
["Cultist Drown"] = {
231815,
},
["Cultist Pull"] = {
231816,
},
["Judgment Awaits: Creature Invis"] = {
231819,
},
["Levia Location Credit"] = {
231820,
},
["Levia Information  Credit"] = {
231821,
},
["Flailing"] = {
231823,
314878,
},
["Holy Channel"] = {
231825,
245688,
279250,
468602,
},
["Ping Karam - Run to 3rd Loc"] = {
231826,
},
["Blade of Wrath"] = {
281178,
},
["Place Arcane Bomb"] = {
231839,
231840,
},
["Art of War"] = {
231843,
},
["Guarm's Chew Toy"] = {
231846,
235900,
},
["Use Gem"] = {
231849,
},
["Dimension Fall"] = {
231851,
},
["Unchecked Rage"] = {
231854,
231881,
231896,
247403,
1286945,
1301000,
1301007,
},
["Teleport - Violet Citadel"] = {
231855,
},
["Teleport - Twisting Nether"] = {
231857,
237663,
361504,
},
["Activated Gem"] = {
231864,
232268,
232269,
232270,
},
["Withered Protection"] = {
231866,
},
["Unpleasant Seepage"] = {
231867,
231875,
231879,
},
["Wikket Bond"] = {
231869,
},
["Drop the Bone"] = {
231874,
231913,
232036,
235737,
},
["Dispersing Fire Energy - Fire Beam"] = {
231877,
},
["Teleport - New Dalaran"] = {
231880,
},
["Teleport - Broken Shore"] = {
231882,
},
["Fire Wave 01 - Missile 01"] = {
231891,
},
["Fire Wave 01 - Missile 02"] = {
231892,
},
["Fire Wave 01 - Missile 03"] = {
231893,
},
["Fire Wave 01 - Missile 04"] = {
231894,
},
["Fel-Crazed Transform"] = {
231897,
},
["Fire Disc - Uninteractible Effect"] = {
231898,
},
["Mood Swings"] = {
231903,
231905,
},
["Tend Wounds"] = {
239950,
},
["Meatball Swipe"] = {
231908,
},
["Cancel Elements of Fire Application"] = {
231909,
},
["Permanent Feign Death (Arcane Burned v2)"] = {
231918,
},
["Landmine Shield"] = {
231919,
},
["Ocular Implants"] = {
231921,
},
["Summon Fire Elemental - Wave 02"] = {
231922,
},
["Fire Wave 02 - Missile 01"] = {
231923,
},
["Teleport Demon"] = {
231927,
465783,
},
["Liftoff"] = {
231930,
1232705,
},
["Sparking"] = {
231940,
231965,
},
["Empower Portal"] = {
231942,
334994,
353540,
358684,
},
["Placing Disruptor"] = {
231944,
},
["Lesser Arc"] = {
231945,
},
["Even Arc"] = {
231946,
},
["Greater Arc"] = {
231947,
},
["Azsuna 03 - Update"] = {
231949,
},
["Arinor Appears"] = {
231951,
},
["7.1.5 Class Hall - Brawlers - Fight One Success - Kill Credit"] = {
231964,
},
["Sky Box"] = {
231970,
281846,
},
["Summon Fire Disc"] = {
231972,
},
["Summon Frost Disc"] = {
231973,
},
["Summon Arcane Disc"] = {
231974,
},
["Arcane Barrier of Replenishment"] = {
231982,
},
["Felstone Pendant"] = {
231984,
},
["Elements of Arcane"] = {
231986,
},
["Arcane Disc - Uninteractible Effect"] = {
231987,
},
["Cancel Elements of Arcane Application"] = {
231988,
},
["Holy Destruction"] = {
231989,
232001,
},
["Elements of Frost"] = {
231992,
},
["Frost Disc - Uninteractible Effect"] = {
231993,
},
["Cancel Elements of Frost Application"] = {
231994,
},
["Glyph of the Trusted Steed"] = {
231996,
},
["Jagged Abrasion"] = {
231998,
},
["Cancel Design Life"] = {
232005,
},
["Summon Fire Elemental - Wave 03"] = {
232011,
},
["Summon Fire Elemental - Wave 04"] = {
232012,
},
["Fly to Mardum"] = {
232013,
},
["Fire Wave 03 - Missile 01"] = {
232014,
},
["Fire Wave 03 - Missile 02"] = {
232015,
},
["Fire Wave 03 - Missile 03"] = {
232016,
},
["Fire Wave 04 - Missile 01"] = {
232018,
},
["Fire Wave 04 - Missile 02"] = {
232019,
},
["Summon Fire Elemental - Wave 05"] = {
232022,
},
["Fire Wave 05 - Missile 01"] = {
232024,
},
["Cloak of Glittering Runes"] = {
232025,
},
["Frost Wave 01"] = {
232029,
},
["Frost Wave 02"] = {
232030,
},
["Frost Wave 03"] = {
232031,
},
["Frost Wave 04"] = {
232032,
},
["Frost Wave 05"] = {
232033,
},
["Dispersing Frost Energy"] = {
232034,
237283,
},
["Launch Up Field"] = {
232041,
245081,
},
["Splintering Bone"] = {
232048,
232050,
},
["Plagued Grip"] = {
232051,
232052,
232053,
},
["Energy Wall"] = {
232058,
},
["Energy Floor"] = {
232059,
},
["Draw In"] = {
232061,
247026,
},
["Holy Empowerment"] = {
232067,
},
["Freed Spirit"] = {
232069,
},
["Shelved Book"] = {
232070,
},
["Overly Large Book"] = {
232071,
},
["Kill Credit: Legion Portal Closed"] = {
232078,
},
["Terrie - Decal Test"] = {
232081,
},
["Activate Leypulse Beacon"] = {
232082,
},
["Shelving"] = {
232083,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 01"] = {
232088,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 02"] = {
232089,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 03"] = {
232090,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 04"] = {
232091,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 05"] = {
232092,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 06"] = {
232093,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 07"] = {
232094,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 08"] = {
232095,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 09"] = {
232096,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 10"] = {
232097,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 11"] = {
232098,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 01"] = {
232099,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 02"] = {
232100,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 03"] = {
232101,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 04"] = {
232102,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 05"] = {
232103,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 06"] = {
232104,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 07"] = {
232105,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 08"] = {
232106,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 09"] = {
232107,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 10"] = {
232108,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 11"] = {
232109,
},
["Find Dash Target"] = {
232110,
},
["Firelands Portal"] = {
232116,
232119,
232120,
},
["Current Complete Thalyssra Ping"] = {
232117,
},
["Crown Visual"] = {
232122,
},
["Hydmall Aggro VO"] = {
232131,
},
["Hyrja Aggro VO"] = {
232132,
},
["Transform: Fel"] = {
232133,
232140,
},
["Bloody Jab"] = {
232135,
},
["Flashing Forks"] = {
232137,
232142,
232144,
},
["Spawn Rockcrawler Spider"] = {
232138,
},
["Summon Frost Elemental - Wave 01"] = {
232139,
},
["Frost Wave 01 - Missile 01"] = {
232141,
},
["Demonic Senses"] = {
232143,
},
["Frost Wave 01 - Missile 02"] = {
232145,
},
["Frost Wave 01 - Missile 03"] = {
232146,
},
["Frost Wave 01 - Missile 04"] = {
232147,
},
["Frost Wave 01 - Missile 05"] = {
232148,
},
["Frost Wave 01 - Missile 06"] = {
232149,
},
["Kara Kazham!"] = {
232153,
232154,
},
["Library Phase Area Trigger"] = {
232155,
},
["Spectral Service"] = {
232156,
},
["Start Conversation: Fel Hammer in Trouble"] = {
232164,
},
["AI Cast - Illidari Gateway"] = {
232171,
},
["Berserk Charge"] = {
232173,
},
["Waning Refuge Complete Conversation"] = {
232179,
},
["Investigate Ritual Credit"] = {
232181,
},
["Ravenous Maw"] = {
232183,
232184,
},
["Investigate Levia Notes Credit"] = {
232187,
},
["Investigate Succubi Book Credit"] = {
232188,
},
["Crystal Wave Event Credit"] = {
232189,
},
["_JKL - Targeting Test"] = {
232190,
},
["Commanding Roar"] = {
232192,
239425,
239426,
239427,
448847,
1300220,
1300229,
1300245,
},
["Berserk Trample"] = {
232197,
232224,
},
["Teleport: Oculeth's Test Chamber"] = {
232201,
},
["Summon Tidemenders"] = {
232204,
},
["Despawn Frost Elementals - Wave 01"] = {
232205,
},
["Worthy"] = {
232214,
356415,
},
["Soul Beam Trap"] = {
232218,
},
["Close Unstable Rift"] = {
232228,
},
["Spirit Rend"] = {
1273097,
},
["On High Alert"] = {
232234,
1224465,
},
["Burying"] = {
232238,
275166,
},
["Dominate Soul"] = {
232246,
},
["Twelve-String Guitar"] = {
232247,
232596,
232597,
232598,
232599,
},
["Breaking Out: Illlidari Prison Explosion"] = {
232248,
},
["Summon Bad Withered"] = {
232251,
},
["Dino Dash"] = {
232252,
232261,
232267,
1259083,
1259085,
},
["Force Summoner To Summon Bad Withered"] = {
232253,
},
["Titan Essence"] = {
232255,
232258,
},
["7.1 Suramar Chapter Quests"] = {
232262,
},
["Find Target Behind Player"] = {
232263,
},
["Dash Buff"] = {
232266,
},
["Motorized Gear Clockwise"] = {
232276,
},
["Gear Counter-Clockwise"] = {
232280,
},
["Teleport to Elisande"] = {
232284,
},
["Gear Clockwise"] = {
232283,
},
["Dino Daze"] = {
232285,
},
["Teleport to Chambers"] = {
232287,
},
["Teleport to Gul'dan"] = {
232292,
},
["Dino Determination"] = {
232293,
},
["Travel to Eye of Eternity"] = {
232296,
},
["Speak with Kalec Credit"] = {
232298,
},
["View Distance"] = {
232299,
},
["View Distance Cancel"] = {
232300,
},
["Test of the Chosen"] = {
232301,
},
["Azsuna 04 - Update"] = {
232303,
},
["Inside"] = {
232304,
},
["Abyssal Crush"] = {
232305,
232306,
},
["Conversation - Felsoul Experiments Intro"] = {
232311,
},
["Conversation: Nerus Champion"] = {
232312,
},
["Conversation - Felsoul Experiments Final"] = {
232313,
},
["V.O Controller"] = {
232314,
},
["Fel Contagion"] = {
232326,
233070,
233074,
233376,
235860,
},
["Gate Siege - Intro"] = {
232328,
},
["Gate Siege - Intro, Clean Up"] = {
232329,
},
["Summon Frost Elemental - Wave 02"] = {
232335,
},
["Frost Wave 02 - Missile 01"] = {
232336,
},
["Frost Wave 02 - Missile 02"] = {
232337,
},
["Frost Wave 02 - Missile 03"] = {
232338,
},
["Frost Wave 02 - Missile 04"] = {
232339,
},
["Storm Born"] = {
232341,
},
["Into the fray"] = {
232342,
235105,
240256,
},
["Healing Flume Totem"] = {
232343,
232383,
},
["Warding Totem"] = {
232344,
232377,
},
["Invigorating Totem"] = {
232345,
232387,
},
["Rally of the Kvaldir"] = {
232346,
},
["Summon Kor'vas"] = {
232347,
},
["Kor'vas Bloodthorn is near"] = {
232348,
},
["Totem of Ferocity"] = {
232349,
232380,
},
["Summon Vandel"] = {
232351,
},
["Lady S'theno"] = {
232353,
235506,
235507,
235508,
235509,
},
["Magma Fist"] = {
298969,
298971,
338331,
},
["Dark Reflection"] = {
232388,
232390,
324094,
},
["Astral Harmony"] = {
232378,
},
["Gather Energy"] = {
232379,
253407,
1228108,
1228140,
},
["Guarm's Favorite Bone"] = {
232391,
232393,
},
["Battle Camera"] = {
232392,
},
["Summon Wave Event Controller"] = {
232395,
},
["Legion Skybox"] = {
232407,
},
["Netherlord's Chaotic Wrathsteed"] = {
232412,
241851,
},
["Disrupting Ley Lines"] = {
232413,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 01"] = {
232424,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 02"] = {
232426,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 03"] = {
232427,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 04"] = {
232428,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 05"] = {
232429,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 06"] = {
232430,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 07"] = {
232431,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 08"] = {
232432,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 09"] = {
232433,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 10"] = {
232434,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 01"] = {
232436,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 02"] = {
232437,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 03"] = {
232438,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 04"] = {
232439,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 05"] = {
232440,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 06"] = {
232441,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 07"] = {
232442,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 08"] = {
232443,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 09"] = {
232444,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 10"] = {
232445,
},
["Corrupted Axion"] = {
232449,
232452,
},
["Leave Seamless Instance"] = {
232456,
},
["Teleport: The Nighthold"] = {
262338,
265577,
},
["Summon Minerva"] = {
232458,
236456,
},
["Ping Mother"] = {
232459,
},
["Minerva is Near"] = {
232460,
},
["Apprentice Hover Disc"] = {
232461,
},
["7.1 Raid Trial of Valor - Bonus Roll Loot - Boss 01"] = {
232462,
},
["7.1 Raid Trial of Valor - Bonus Roll Loot - Boss 02"] = {
232463,
},
["7.1 Raid Trial of Valor - Bonus Roll Loot - Boss 03"] = {
232464,
},
["7.1 Raid Trial of Valor - Bonus Roll Prompt - Boss 01"] = {
232466,
},
["7.1 Raid Trial of Valor - Bonus Roll Prompt - Boss 02"] = {
232467,
},
["7.1 Raid Trial of Valor - Bonus Roll Prompt - Boss 03"] = {
232468,
},
["Teleport: Raid Entrance"] = {
232470,
},
["Nighthold Conversation"] = {
232475,
},
["Play Scene 1"] = {
232480,
232486,
},
["Cancel Auras and Clean Up"] = {
232481,
},
["Camera 01 Aura - Graveyard"] = {
232487,
},
["Camera 02 Aura - North Road"] = {
232489,
},
["Switch Camera"] = {
232490,
232524,
},
["Brian's LFG Dungeon Teleport"] = {
232492,
},
["Missile Area Trigger"] = {
232503,
},
["Summon Shadow Torch"] = {
232505,
},
["Shadow Torch Area Trigger"] = {
232506,
},
["Find Shadow Torches"] = {
232507,
},
["Missile Charge to Torch"] = {
232509,
},
["Play Scene 2"] = {
232515,
232516,
},
["Raise Daumyr"] = {
232517,
236415,
},
["Cancel Timer Bar"] = {
232518,
},
["Get Player Unit"] = {
232522,
233508,
234363,
},
["Dying Stars"] = {
232546,
410544,
410559,
},
["Astromancer Stars Pre-Combat Visual [DO NOT TRANSLATE]"] = {
232550,
},
["Teleport from Ship [DNT]"] = {
232558,
234203,
},
["Backup if Quest Complete"] = {
232560,
},
["Minerva Ride Broodmother"] = {
232561,
},
["Play Scene 3"] = {
232562,
232563,
},
["Skyfire Deck Gun Check"] = {
232564,
},
["Force Cast: Skyfire Deck Gun Check"] = {
232565,
},
["Fire Wave 01 - Missile 05"] = {
232567,
},
["Fire Wave 01 - Missile 06"] = {
232568,
},
["Scorching Ray"] = {
236885,
355495,
355496,
1253539,
1253540,
},
["Rain of Embers"] = {
232574,
},
["Door Lock"] = {
232575,
},
["Invigorating Totem Channel Visual"] = {
232577,
},
["Totem of Ferocity Channel Visual"] = {
232578,
},
["Warding Totem Channel Visual"] = {
232579,
},
["Odyn Teleport"] = {
232580,
232581,
},
["Chosen Teleport"] = {
232582,
232583,
},
["Play Scene 4"] = {
232589,
232590,
},
["Ready for Takeoff"] = {
232595,
},
["Illidan Spawn Visual Helheim"] = {
232611,
},
["Soul Prism Visual"] = {
232616,
},
["Kor'vas on Balcony Visibility"] = {
232619,
},
["Kor'vas on Balcony Visibility - Cancel Aura"] = {
232620,
},
["Tamper With Soulshard"] = {
232626,
},
["Tamper with Soulshard"] = {
232627,
},
["Follower: Lady S'theno"] = {
232628,
},
["Pet Battle Dungeon: Wailing Caverns"] = {
232629,
},
["Dimension Fall Mid Fall"] = {
232630,
},
["Scenario: Wailing Critters"] = {
232631,
},
["Rain of Embers - Area Creator"] = {
232638,
},
["Masquerade: Manasaber"] = {
232641,
},
["Arcanist's Manasaber Disguise"] = {
232644,
},
["Soulshard Stun"] = {
232651,
232655,
},
["Paranoid"] = {
233292,
290021,
},
["One Night in Karazhan"] = {
232663,
},
["Headmaster Title"] = {
232676,
},
["Ghost Equipment Cosmetic"] = {
232686,
},
["Ping Soul Well 0"] = {
232688,
},
["Ping Soul Well 1"] = {
232689,
},
["Ping Soul Well 2"] = {
232690,
},
["Ping Soul Well 3"] = {
232691,
},
["Ping Soul Well 4"] = {
232693,
},
["Ping Soul Well 5"] = {
232694,
},
["Ghost Beam Cosmetic"] = {
232695,
232715,
232716,
250528,
250625,
},
["Teleport to Courtyard"] = {
232703,
},
["Teleport to Catacombs"] = {
232705,
},
["Transform - Warchief"] = {
232710,
},
["Transform - Necrolyte"] = {
232711,
},
["Transform - Warlock"] = {
232712,
},
["Transform - Wolf"] = {
232713,
},
["Vrykul Boss Ride Drake"] = {
232714,
},
["Slicing Tornado"] = {
232723,
232732,
234548,
234809,
234821,
},
["Fire Wave 03 - Missile 04"] = {
232734,
},
["Fire Wave 03 - Missile 05"] = {
232735,
},
["Fire Wave 03 - Missile 06"] = {
232736,
},
["Fire Wave 03 - Missile 07"] = {
232737,
},
["Fire Wave 03 - Missile 08"] = {
232738,
},
["Devouring Maw"] = {
232745,
232819,
232884,
232886,
233389,
244561,
247116,
247117,
247120,
287509,
},
["Summon Ossunet"] = {
232756,
},
["Call Vellius"] = {
232757,
},
["Dominated Mind"] = {
232759,
},
["Decrement Soul Shield"] = {
232763,
},
["Kill Credit - Entered Breach Portal"] = {
232766,
},
["Masquerade Completed - Criteria Check"] = {
232768,
},
["Reclaimed Felstone"] = {
232778,
232815,
232817,
},
["First Aid - Singed Note Credit"] = {
232783,
},
["First Aid - Singed Letter Credit"] = {
232784,
},
["First Aid - Singed Plea Credit"] = {
232785,
},
["First Aid - Fevered Note Credit"] = {
232786,
},
["First Aid - Fevered Letter Credit"] = {
232787,
},
["First Aid - Fevered Plea Credit"] = {
232788,
},
["First Aid - Fevered Prayer Credit"] = {
232789,
},
["First Aid - Fevered Request Credit"] = {
232790,
},
["First Aid - Crumpled Letter Credit"] = {
232791,
},
["First Aid - Crumpled Note Credit"] = {
232792,
},
["First Aid - Crumpled Request Credit"] = {
232793,
},
["First Aid - Bloody Letter Credit"] = {
232794,
},
["First Aid - Bloody Note Credit"] = {
232795,
},
["First Aid - Bloody Plea Credit"] = {
232796,
},
["First Aid - Bloody Prayer Credit"] = {
232797,
},
["First Aid - Bloody Request Credit"] = {
232799,
},
["Felstone Aura"] = {
232813,
},
["7.0 Raid Nighthold - Determination Line Push Loot - Boss 06"] = {
232816,
},
["I Pick You!"] = {
232828,
232831,
},
["Reset Hati Appearance"] = {
232830,
},
["Curious Shimmer"] = {
232847,
},
["Fist Bumped"] = {
232854,
},
["Safe Landing"] = {
232856,
338335,
},
["Fury of the Heavens"] = {
232861,
},
["Complete Flight - Speak Trigger"] = {
232862,
},
["Complete Flight"] = {
232863,
232864,
},
["Clear Power Meter - Self"] = {
232865,
},
["Crackers"] = {
232871,
},
["Summon Fel Creep Area Triggers"] = {
232869,
},
["Teleport: Broken Shore"] = {
232870,
},
["7.1 Raid Trial of Valor - Artifact Power - Boss 01"] = {
232873,
},
["Flare Gun - Aura"] = {
232874,
232875,
},
["Niuzao's Essence"] = {
232876,
232877,
},
["Remove Crackers"] = {
232878,
},
["Fully Charged"] = {
401169,
409539,
},
["Devour Whole"] = {
232885,
240430,
240438,
243005,
},
["Wall Area Trigger"] = {
232887,
},
["[DND] Cleanup"] = {
232895,
252318,
},
["Felfire Shot"] = {
232897,
233733,
233753,
},
["Felfire Bombardment"] = {
232898,
233743,
233751,
},
["Screen Effect - Saturated"] = {
232900,
},
["Screen Effect - Night Vision"] = {
232901,
},
["Befouling Ink"] = {
232902,
232903,
232918,
233302,
234178,
},
["Hide Kor'vas"] = {
232904,
},
["Start Conversation: Stormstout Brewery in Trouble"] = {
232906,
},
["Snowfall Cloud"] = {
232907,
},
["Snowfall Cloud (Large)"] = {
232908,
},
["Fly to Stormstout Brewery"] = {
232910,
},
["[DNT] Arluelle Interact"] = {
232911,
},
["Disgusting Ink"] = {
232919,
},
["Generic Winter Veil Hat Red"] = {
232920,
},
["Travel to Stormstout Brewery on Kite"] = {
232926,
},
["Boost 2.0 [Hunter|Survival] - Watcher"] = {
232927,
},
["Summon Tak-Tak's Kite (TO Stormstout Brewery Scenario)"] = {
232928,
},
["Set Spell Template"] = {
232953,
},
["Something's Not Quite Right Cleanup"] = {
232976,
},
["Stomp Adacic Grub"] = {
232981,
},
["Brewfest Hat"] = {
232983,
},
["Cosmetic - Magic Channel Omni"] = {
232992,
},
["Draw Power - Mythic - Clean Up"] = {
233002,
},
["Felflame Aura"] = {
251414,
},
["Pointing"] = {
233007,
387778,
391541,
422992,
},
["Summon Pandaren Cooper"] = {
233014,
},
["Temp Fel Shader"] = {
233026,
},
["Corpse Containment"] = {
233033,
},
["7.1 PTR Only Suramar Catchup"] = {
233032,
},
["Fel-loc"] = {
233034,
233040,
233041,
233114,
237547,
},
["Fel-loc Hunter"] = {
233039,
},
["Summon Murgulis"] = {
233047,
233049,
},
["Brewery Door Explosion"] = {
233051,
},
["[DNT] Quest Fix for Broken Warlock Dest Artifacts"] = {
233056,
},
["Infernal Burning"] = {
233078,
},
["Fel-loc Hunter Flying"] = {
233063,
},
["Abrasive Armor"] = {
233071,
},
["Tainted Cod"] = {
233072,
},
["Tainted Cod Area Check"] = {
233073,
},
["Hide Ward A"] = {
233076,
},
["Ward Visual"] = {
233077,
},
["Ping Almai"] = {
233079,
},
["Burn It Up!"] = {
233080,
},
["Goroth Spawn Aura"] = {
233081,
},
["Eye of Aman'thul Ward Tracing"] = {
233087,
},
["Legion Explode Spawn"] = {
233089,
},
["Spawn Aura"] = {
233090,
308571,
},
["Shadow Word"] = {
233095,
},
["Untested Cure"] = {
233099,
233100,
233105,
233106,
},
["Fish Detected"] = {
233109,
},
["Drop Murloc Food"] = {
233115,
233116,
},
["Uncertain Reminder"] = {
233117,
},
["Malfurion Ride Malorne"] = {
233118,
},
["Burning Tainted Cod"] = {
233120,
},
["Zemorath Appears"] = {
233125,
},
["Battle Pet Transform"] = {
233130,
},
["Eyes of the Triumverate"] = {
233136,
},
["Storm Brewed"] = {
233137,
},
["Archaeology Quests"] = {
233138,
233149,
},
["Secret Exit Teleport"] = {
233151,
233152,
},
["Ping Naga Brute"] = {
233157,
},
["Spawn Timer"] = {
233166,
},
["Mage - Follower Visibility Aura"] = {
233169,
},
["Mind Break"] = {
233171,
233174,
233186,
233187,
233212,
},
["Summon Brewer Almai"] = {
233172,
},
["Brewer Almai"] = {
233173,
},
["Ping Almai - Upstairs 1"] = {
233178,
},
["Bristled"] = {
233179,
},
["Ping Almai - Upstairs 2"] = {
233180,
},
["Ping Almai - Downstairs 1"] = {
233181,
},
["Ping Almai - Downstairs 2"] = {
233182,
},
["Ping Almai - Stage 3 Door"] = {
233183,
},
["Ping Almai - Stage 3 Ready to Exit"] = {
233184,
},
["Spawn of Gzzaj"] = {
233185,
233197,
233198,
233199,
},
["Drinking Storm Brew"] = {
233188,
},
["Ping Almai - Stage 3 Start"] = {
233189,
},
["Shadow Fade"] = {
234705,
239454,
},
["Summon Sigryn"] = {
233207,
233208,
240397,
240503,
},
["Ping Almai - Stage 4 Start"] = {
233215,
},
["Skovald's Legacy"] = {
233222,
},
["Gossip Option 1 Aura"] = {
233223,
},
["Horrific Pursuit"] = {
233224,
233225,
233227,
236110,
236111,
},
["Assassin's Net"] = {
233230,
},
["Balcony Jump"] = {
233233,
233238,
},
["Armed!"] = {
233239,
},
["Demon Spawn"] = {
233240,
241409,
251298,
},
["Drink Storm Brew"] = {
233241,
},
["A Temporary Truce"] = {
233251,
236683,
},
["Summon Fire Elemental Add - Wave 05"] = {
233252,
},
["Fire Add - Wave 05 - Missile 01"] = {
233253,
},
["Fire Add - Wave 05 - Missile 02"] = {
233254,
},
["Fire Add - Wave 05 - Missile 03"] = {
233255,
},
["Fire Add - Wave 05 - Missile 04"] = {
233256,
},
["Fire Add - Wave 05 - Missile 05"] = {
233257,
},
["Fire Add - Wave 05 - Missile 06"] = {
233258,
},
["Fire Add - Wave 05 - Missile 07"] = {
233259,
},
["Fire Add - Wave 05 - Missile 08"] = {
233260,
},
["Credit - Talk to Priestess"] = {
233262,
},
["Aviana's Grace"] = {
233265,
},
["Rain of Brimstone"] = {
233266,
238587,
238659,
},
["Uninteractable Aura - Fire Boss"] = {
233267,
},
["Shattering Star"] = {
233269,
233272,
233274,
233279,
233289,
233290,
235943,
},
["Screen Effect - Red"] = {
233271,
},
["Glyph of Twilight Bloom"] = {
233275,
},
["Screen Effect - B&W"] = {
233276,
},
["Shattering Nova"] = {
304230,
},
["Glider"] = {
233286,
233287,
384739,
387566,
401643,
},
["Fire Disc - Dissolve In"] = {
233300,
},
["Rift Tear"] = {
233303,
1264465,
1264496,
},
["Lame Grooves"] = {
233307,
233309,
},
["Screen Effect Cover"] = {
233311,
},
["Strange Behemoth"] = {
233313,
},
["Screen Effect - Pen & Ink"] = {
233320,
},
["Screen Effect - Nether"] = {
233321,
},
["Screen Effect - Death"] = {
233322,
},
["Screen Effect - Yellow"] = {
233323,
},
["Screen Effect - Purple"] = {
233326,
},
["Screen Effect - Icy"] = {
233327,
},
["Pump-Action Distraction Contraption"] = {
233329,
},
["Conversation - Enter Vault"] = {
233336,
},
["Vis Controller"] = {
233338,
},
["Vis Controller Cancel"] = {
233339,
},
["Is Actually Druid"] = {
233340,
},
["Ping Almai - Stage 5 Trigger 1"] = {
233341,
},
["Despawn Clones"] = {
233347,
269293,
278263,
283611,
283981,
334281,
339330,
339416,
341336,
341400,
341634,
342037,
344636,
384155,
425859,
448260,
458807,
464572,
472757,
1230703,
},
["Dispel Aura - Fire"] = {
233349,
},
["Quest Check"] = {
233350,
233352,
237678,
237679,
286785,
},
["Dispel Aura - Arcane"] = {
233351,
},
["Dispel Aura - Frost"] = {
233353,
},
["Conversation - Eyir RP"] = {
233354,
233846,
233847,
},
["Sigryn - Run and Kneel"] = {
233355,
},
["Sigryn - Clear RP"] = {
233356,
},
["Sigryn - Exit Vault"] = {
233357,
},
["Reboot Computer"] = {
233369,
},
["Leaking Gunpowder Barrel"] = {
233370,
},
["Gaze of Aman'thul"] = {
233373,
233378,
},
["Gaze of Aman'Thul"] = {
233375,
233377,
},
["Phase Prereq - Runeseer"] = {
233381,
},
["Strange Horse"] = {
233392,
},
["Mythical Protection"] = {
233393,
},
["Overpowered Rune Weapon"] = {
233394,
},
["Fury of Gull'dan"] = {
233398,
},
["Remove Fel Creep"] = {
233399,
239147,
},
["Fel Flurry"] = {
233407,
251322,
465607,
},
["Last Dance"] = {
233412,
},
["Bone Scythe"] = {
233420,
233423,
},
["Dispersing Arcane Energy"] = {
233424,
237271,
},
["Scythe Sweep"] = {
233426,
},
["Kill Phase - Runeseer"] = {
233427,
},
["Frigid Blows"] = {
233429,
233548,
233553,
},
["Unbearable Torment"] = {
233430,
243324,
},
["Calcified Quills"] = {
233431,
233432,
233435,
},
["Phase Prereq - Drekirjar"] = {
233437,
},
["[DNT] Feltotem Cosmetics"] = {
233439,
},
["Lightning Smoke"] = {
233440,
233442,
},
["Kalec Talking Head - First Wave Complete"] = {
233445,
},
["Dark Reformation"] = {
233449,
},
["Trigger Minerva"] = {
233450,
237673,
},
["Summon Barrel of Storm Brew"] = {
233452,
},
["Barrel of Storm Brew"] = {
233453,
235818,
237331,
},
["Kill Phase - Drekirjar"] = {
233454,
},
["Weary"] = {
233455,
233509,
1287972,
},
["Battle Pet Companion Resummon"] = {
233470,
233471,
},
["Wrath of Kruul"] = {
233472,
237381,
237382,
},
["Kill Scenario"] = {
233480,
233501,
233793,
234400,
},
["Kill Credit: Talk to Maximillian"] = {
233491,
},
["Kill Credit: Kneel to Maximillian"] = {
233493,
},
["Mists Timewalking Marker"] = {
233840,
1214654,
},
["Death Tracker"] = {
233500,
},
["Overload Engine Generators"] = {
233505,
},
["Teleport - Xylem's Tower"] = {
233510,
},
["Conversation: Become Champion"] = {
233513,
},
["Teleport In Visual"] = {
233522,
255534,
},
["Drenching Slough"] = {
233526,
},
["Let's Get Really Weird"] = {
233527,
233536,
},
["Conversation - Part II"] = {
233528,
},
["Power Returned"] = {
233531,
233533,
233552,
},
["Cancel Aura Stack (Override Points)"] = {
233532,
},
["Siren's Call"] = {
233535,
},
["Hold Book"] = {
233538,
338341,
},
["BOOM"] = {
233546,
},
["Activate Pylon"] = {
233555,
},
["Noromonde Appears"] = {
233557,
},
["Summon Sleeping Clone"] = {
233561,
},
["Clone Player"] = {
233562,
255571,
255572,
255573,
262594,
342876,
},
["Applying Manaroot"] = {
233571,
},
["Frost Wave 01 - Missile 07"] = {
233574,
},
["Frost Wave 01 - Missile 08"] = {
233575,
},
["Frost Wave 01 - Missile 09"] = {
233576,
},
["Entrenched in Flame"] = {
233581,
},
["Quest Update"] = {
233587,
239329,
},
["Incite Panic Immunity"] = {
233600,
},
["Item Visual - Katoom's Mask"] = {
233616,
},
["Souls For The Soulstone: Soulstone Ping"] = {
233619,
},
["Souls For The Soulstone: Soul Missile"] = {
233622,
},
["Tess is Near"] = {
233627,
},
["Summon Tess"] = {
233637,
291975,
291976,
292216,
292457,
292467,
292468,
428720,
428722,
},
["Summon Lilian"] = {
233638,
273875,
420880,
420887,
421845,
421846,
},
["Lilian is Near"] = {
233639,
},
["Clean Sweep"] = {
233640,
401071,
401072,
},
["Legionfall Commander"] = {
233641,
},
["Broken Shore Assistance Proc"] = {
233642,
},
["Credit - Torvald Found"] = {
233646,
},
["Cosmetic - Fel Ball Channeling"] = {
233661,
},
["Fly Down Black Rock Hold"] = {
233668,
},
["Dinner Party"] = {
233669,
233671,
233676,
},
["Vulnerable to Fire"] = {
233672,
},
["Guardian to Top of Ramp"] = {
233678,
},
["Dissolve Teleport"] = {
233684,
},
["Override Energy Bar Color"] = {
233685,
241486,
245029,
245753,
272625,
272626,
272627,
272830,
284225,
284429,
290273,
290392,
290536,
292658,
299970,
301659,
301660,
301661,
321255,
341160,
360944,
388184,
},
["Summon Small Frost Elemental - Wave 03"] = {
233686,
},
["Frost Wave 03 - Missile 01"] = {
233687,
},
["Summon Big Frost Elemental - Wave 03"] = {
233688,
},
["Frost Wave 03 - Missile 02"] = {
233689,
},
["Frost Wave 03 - Missile 03"] = {
233691,
},
["Frost Wave 03 - Missile 04"] = {
233692,
},
["Frost Wave 03 - Missile 05"] = {
233694,
},
["Frost Wave 03 - Missile 06"] = {
233695,
},
["Summon Big Frost Elemental - Wave 04"] = {
233711,
},
["Summon Small Frost Elemental - Wave 04"] = {
233712,
},
["Frost Wave 04 - Missile 01"] = {
233713,
},
["Frost Wave 04 - Missile 02"] = {
233714,
},
["Frost Wave 04 - Missile 03"] = {
233715,
},
["Frost Wave 04 - Missile 04"] = {
233716,
},
["Frost Wave 04 - Missile 05"] = {
233717,
},
["Frost Wave 04 - Missile 06"] = {
233718,
},
["Frost Wave 04 - Missile 07"] = {
233720,
},
["Frost Wave 04 - Missile 08"] = {
233721,
},
["Jump to Halls of Valor"] = {
233729,
233730,
},
["Eyir's Guidance"] = {
233731,
233869,
},
["Summon Servant"] = {
233734,
233776,
239505,
241445,
395674,
},
["Transform: Queen"] = {
233735,
233745,
},
["Self-Destruct Code A"] = {
233736,
},
["Self-Destruct Code B"] = {
233738,
},
["Trigger Malfunction"] = {
233749,
},
["Ironfeather Armor"] = {
233752,
},
["Celestial Guardian"] = {
233754,
234081,
},
["Grapple Weapon"] = {
233759,
},
["Summon Big Frost Elemental - Wave 05"] = {
233761,
},
["Frost Wave 05 - Large Missile"] = {
233762,
},
["Summon Rage of Frost"] = {
233763,
},
["Summon Small Frost Elemental - Wave 05"] = {
233764,
},
["Control the Mists"] = {
233765,
233766,
233954,
},
["Frost Wave 05 - Small Missile - North"] = {
233767,
},
["Frost Wave 05 - Small Missile - South"] = {
233768,
},
["Frost Wave 05 - Small Missile - East"] = {
233769,
},
["Frost Wave 05 - Small Missile - West"] = {
233770,
},
["Summon Sparks of Frost"] = {
233771,
},
["Summon Final Boss - Wave 05"] = {
233772,
},
["Frost Wave 05 - Missile 01"] = {
233773,
},
["Un-Disperse"] = {
233774,
},
["Remove Leaking Gunpowder Barrel"] = {
233775,
},
["Felfire Assault"] = {
233778,
240517,
240819,
240823,
252502,
252503,
},
["Conversation - Bloodtotem Shout"] = {
233779,
},
["Champions: Summon Vehicle TEST"] = {
233781,
},
["Kill Credit -  Encountered Final Boss Outside [DNT]"] = {
233789,
},
["Summon Lord Darius"] = {
233791,
},
["Kill Credit: Rally the Troops"] = {
233802,
234540,
234541,
},
["Fire Add - Wave 05 - Return Missile"] = {
233803,
},
["Teleport to Dual Boss Scenario [DNT]"] = {
233804,
},
["Fire Boss - Reform"] = {
233806,
},
["Attack Barrier"] = {
233807,
233809,
264330,
264331,
},
["Teleport to Dual Boss Scenario Free [DNT]"] = {
233808,
361510,
},
["Fel Jump"] = {
233812,
},
["Trashy Cosmetic"] = {
233813,
233815,
233819,
},
["Leyline"] = {
233817,
},
["_JKL - Transform suppression test"] = {
233818,
},
["Tomb Raid Music Controller"] = {
233824,
},
["Manaroot"] = {
233829,
},
["Burning Nest"] = {
233833,
},
["Maximillian of Northshire"] = {
233834,
233972,
234868,
234870,
234871,
234872,
},
["General Trigger 99 to Navarroggs"] = {
233836,
},
["[DNT]Teleport: To Navarrogg"] = {
233837,
},
["Leyline Fracture"] = {
233841,
},
["Rubbish"] = {
233842,
324354,
},
["Clones Into Cave"] = {
233843,
},
["Transform - Sigryn Normal"] = {
233848,
},
["Eitrigg"] = {
233853,
234904,
234905,
234906,
234908,
},
["Lord Darius Crowley"] = {
233854,
},
["Cleansing Protocol"] = {
234755,
241008,
316972,
},
["Eitrigg Rescued"] = {
233857,
},
["Falcosaur Nest Explode"] = {
233858,
},
["Dispel Cloaking"] = {
233859,
},
["Credit - Sigryn"] = {
233860,
},
["Cinnamon Hat"] = {
233861,
},
["Enhanced Dragonsbreath"] = {
233871,
233880,
},
["Dispatching"] = {
233864,
},
["Jump to Eyir's Vault"] = {
233866,
233867,
},
["[DNT] Kill Credit - Dual Boss Scenario Complete"] = {
233870,
},
["Conversation - End RP"] = {
233876,
},
["Binding Beam"] = {
233878,
},
["[DNT]Teleport: Out of Dual Boss Scenario"] = {
233879,
},
["Fire Disc Clue"] = {
233884,
},
["Priest Mount Scenario"] = {
233888,
},
["Summon Kvaldir"] = {
233891,
240175,
},
["Kvaldir Beserker"] = {
233892,
},
["Lord Darius Rescued"] = {
233896,
},
["Protected Ground"] = {
233897,
},
["Squish Roach Aura"] = {
233898,
},
["Stomp Roach"] = {
233899,
},
["Kalec Talking Head - Second Fire Wave Complete"] = {
233904,
},
["Kalec Talking Head - Fourth Fire Wave Complete"] = {
233905,
},
["Kalec Talking Head - Second Frost Wave Complete"] = {
233906,
},
["Kalec Talking Head - Fourth Frost Wave Complete"] = {
233907,
},
["Kalec Talking Head - Second Arcane Wave Complete"] = {
233908,
},
["Kalec Talking Head - Fourth Arcane Wave Complete"] = {
233909,
},
["Summon Arcane Elemental - Wave 01"] = {
233910,
},
["Arcane Wave 01 - Missile 01"] = {
233911,
},
["Arcane Wave 01"] = {
233912,
},
["Arcane Wave 02"] = {
233913,
},
["Arcane Wave 03"] = {
233914,
},
["Arcane Wave 04"] = {
233915,
},
["Arcane Wave 05"] = {
233916,
},
["Arcane Wave 01 - Missile 02"] = {
233918,
},
["Arcane Wave 01 - Missile 03"] = {
233919,
},
["Arcane Wave 01 - Missile 04"] = {
233920,
},
["Arcane Wave 01 - Missile 05"] = {
233921,
},
["Arcane Wave 01 - Missile 06"] = {
233922,
},
["Summon Arcane Elemental - Wave 02"] = {
233927,
},
["Arcane Wave 02 - Missile 01"] = {
233928,
},
["Summon Arcane Elemental - Wave 03 - Small"] = {
233929,
},
["Summon Arcane Elemental - Wave 03 - Big"] = {
233930,
},
["Arcane Wave 03 - Missile 01"] = {
233931,
},
["Arcane Wave 03 - Missile 02"] = {
233932,
},
["Arcane Wave 03 - Missile 03"] = {
233933,
},
["Arcane Wave 03 - Missile 04"] = {
233934,
},
["Arcane Wave 03 - Missile 05"] = {
233935,
},
["Summon Arcane Elemental - Wave 04"] = {
233936,
},
["Arcane Wave 04 - Missile 01"] = {
233937,
},
["Arcane Wave 04 - Missile 02"] = {
233938,
},
["Summon Arcane Elemental - Wave 05"] = {
233939,
},
["Arcane Wave 05 - Missile 01"] = {
233940,
},
["Dominance of the Arcane"] = {
233941,
},
["Dominance of Fire"] = {
233942,
},
["Dominance of Frost"] = {
233943,
},
["Teleport: Thousand Needles"] = {
233947,
},
["Light Prison Dissolve"] = {
233948,
},
["Call Kvaldir"] = {
233949,
233967,
233969,
234652,
240177,
},
["Bring To Task"] = {
233951,
},
["Fire Aura"] = {
233958,
298616,
},
["Matrix Empowerment"] = {
233961,
},
["Vent"] = {
310649,
},
["Summon Honor Guard"] = {
233968,
},
["Jump to Marshlands"] = {
233982,
233985,
233988,
},
["Scene: Mephistroth Arrives"] = {
233986,
},
["Ping Kvaldir"] = {
233987,
233990,
233991,
},
["Summon Keys"] = {
233989,
},
["Destabilize Portals"] = {
233993,
},
["Kalec Talking Head - First Disc Complete"] = {
233998,
},
["Kalec Talking Head - Two Discs Complete"] = {
233999,
},
["Kalec Talking Head - All Discs Complete"] = {
234000,
},
["Lingering Focus"] = {
234002,
},
["Resonating Energy - Cosmetic Aura 01"] = {
234004,
},
["Touch of Sargeras"] = {
240834,
240840,
},
["Resonating Energy - Cosmetic Aura 02"] = {
234010,
},
["Driven Assault"] = {
234016,
234039,
234128,
240789,
},
["Resonating Energy - Cosmetic - Send Event"] = {
234017,
},
["Spawn Arcane Mount"] = {
234020,
},
["Player Force Cast - Summon Mount"] = {
234027,
},
["Favor of Odyn"] = {
234030,
},
["Arena Low Health Cooldown Aura"] = {
234031,
},
["Blade's Edge Arena Reaction Trigger"] = {
234032,
},
["Blade's Edge Arena Game Event"] = {
234033,
},
["Spawn Fire Mount"] = {
234035,
},
["Spawn Frost Mount"] = {
234036,
},
["Travel to Mage Order Hall"] = {
234037,
},
["Eye of Odyn is upon you"] = {
234040,
},
["Avatar of Odyn"] = {
234043,
234044,
},
["Volley of Arrows"] = {
234051,
234058,
},
["Kill Credit -  Found Marshlands [DNT]"] = {
234056,
},
["Unbound Chaos"] = {
234057,
239482,
275147,
347461,
347462,
},
["Ally of Odyn"] = {
234070,
},
["Rupture Realities"] = {
234085,
234090,
235413,
235471,
},
["Stormforged Leap"] = {
234086,
234091,
234092,
234093,
234096,
234097,
234098,
234099,
234100,
},
["Confronted"] = {
234095,
},
["Barbed Rebuke"] = {
234108,
},
["Shame"] = {
282115,
},
["Burden of Power"] = {
234119,
234121,
234327,
451035,
451049,
},
["Teleport to Broken Shore"] = {
234123,
},
["Travel to Stratholme"] = {
234130,
},
["Run Home"] = {
234132,
},
["Fel Stun"] = {
234136,
},
["AI Cast AoE"] = {
234139,
280221,
280224,
280226,
280231,
280233,
280234,
280235,
280237,
280242,
280247,
280266,
280272,
280281,
280347,
280356,
280363,
280648,
280649,
280650,
280651,
280652,
280803,
280994,
280997,
280999,
281002,
281004,
281005,
281006,
281010,
281016,
281017,
281018,
281019,
281020,
413834,
413896,
413900,
417035,
428461,
428785,
428793,
430475,
445785,
448180,
453175,
472214,
1226424,
1233799,
1233818,
1233820,
1233878,
1253645,
1258596,
1258854,
1258863,
1266559,
1266988,
1286838,
1308373,
1308374,
1308397,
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
1321603,
1326068,
},
["Raid: Gul'dan Outro"] = {
234147,
240316,
},
["Cannot Interact"] = {
234151,
},
["Pop Slime Aura"] = {
234156,
},
["Shwayder Test"] = {
234159,
234164,
},
["Normal Phase"] = {
234160,
},
["Set Target to Normal Phase"] = {
234166,
},
["Summon Blacksail Ship"] = {
234173,
234174,
234201,
},
["Teleport from Blacksail Ship"] = {
234176,
},
["Azsuna 01 - Update"] = {
234183,
},
["Rally of the Valarjar"] = {
234187,
},
["Out of the Pool"] = {
234190,
},
["Reprieve"] = {
355459,
},
["7.2 Broken Shore - Hub - Mage - Flavor - Hammer NPC (JAK)"] = {
234197,
},
["Ride Hippogryph"] = {
234200,
234209,
332635,
},
["_JKL - Test Visual Placer"] = {
234202,
},
["7.2 Class Hall - Maximillian of Northshire - Acquisition - Kickoff Mail"] = {
234211,
234212,
},
["Dummy String ID"] = {
234223,
},
["Overload Energy"] = {
234224,
239157,
},
["Squire, Peon Class"] = {
234227,
},
["Kill Credit: Squires Training Progress - 5"] = {
234228,
},
["Ping Beholder"] = {
234232,
},
["Catgar"] = {
234234,
},
["Felforge Laborer Pick"] = {
234238,
},
["Brann Response"] = {
234255,
},
["Overpowered Doomstone"] = {
234258,
234260,
},
["Follower: Maximillian of Northshire"] = {
234259,
},
["Exit Pad"] = {
234261,
234262,
},
["Melted Armor"] = {
242217,
},
["Follower: Almai"] = {
234265,
},
["Cyclone Storm"] = {
234266,
234272,
},
["Travel to Broken Shore on Kite"] = {
234273,
},
["Summon Tak-Tak's Kite (TO Broken Shore)"] = {
234274,
},
["Calling State"] = {
234276,
},
["Holy Ground Effect"] = {
234277,
234279,
},
["Light Infusion"] = {
234281,
1266837,
},
["Dark Vision"] = {
234288,
},
["Soul Razor"] = {
338088,
},
["Ping Warlock"] = {
234296,
},
["Fist of Justice"] = {
234299,
},
["Conversation: Revealed"] = {
234304,
},
["Grizzly Leap"] = {
234305,
234361,
234365,
234371,
},
["Dark Possession"] = {
234312,
333360,
},
["Clawstrophobic"] = {
234313,
},
["Summon Guardian - Vindicator Dran'aan"] = {
234321,
},
["Vindicator Dran'aan"] = {
234322,
},
["Scenario Complete"] = {
263948,
263949,
263950,
286662,
299154,
342657,
1286378,
},
["Fel Centrum Cosmetic"] = {
234331,
},
["Summon Guardian - Fiona Stormwell"] = {
234333,
},
["Summon Guardian - Vindicator Edhri"] = {
234334,
},
["Summon Guardian - Kralgon Lightbeard"] = {
234335,
},
["Summon Guardian - Phillip Stormwell"] = {
234336,
},
["Summon Guardian - Thelsia Oakthorn"] = {
234337,
},
["Summon Guardian - Rasean Lightfall"] = {
234338,
},
["Summon Guardian - Alawa Wisebrace"] = {
234339,
},
["Summon Guardian - Guldek Stoneshield"] = {
234340,
},
["Summon Guardian - Nalenn Heartreaver"] = {
234341,
},
["Summon Guardian - Melhen Lightfury"] = {
234342,
},
["Summon Guardian - Tayen Steelhide"] = {
234343,
},
["Alawa Wisebrace"] = {
234344,
},
["Fiona Stormwell"] = {
234345,
},
["VPP Phasing"] = {
234347,
},
["Fel Eruption Missile"] = {
234348,
234381,
},
["Guldek Stoneshield"] = {
234349,
},
["Kralgon Lightbeard"] = {
234350,
},
["Lava Periodic Dummy"] = {
234351,
},
["Melhen Lightfury"] = {
234352,
},
["Nalenn Heartreaver"] = {
234353,
},
["Phillip Stormwell"] = {
234354,
},
["Rasean Lightfall"] = {
234355,
},
["Tayen Steelhide"] = {
234356,
},
["Thelsia Oakthorn"] = {
234357,
},
["Vindicator Edhri"] = {
234358,
},
["Illidan's Gaze"] = {
234359,
234393,
},
["Fel Eruption Telegraph"] = {
234366,
234367,
234368,
},
["Dismiss Fiona Stormwell"] = {
234372,
},
["Dismiss Kralgon Lightbeard"] = {
234373,
},
["Dismiss Phillip Stormwell"] = {
234374,
},
["Dismiss Thelsia Oakthorn"] = {
234375,
},
["Dismiss Vindicator Dran'aan"] = {
234376,
},
["Dismiss Vindicator Edhri"] = {
234377,
},
["Ravenous Fixation"] = {
234378,
234379,
},
["Fel Periodic Trigger"] = {
234380,
234383,
234386,
},
["Lava Periodic Missile"] = {
234384,
234387,
},
["Recover"] = {
378146,
413961,
},
["Cosmetic - Earth Beam"] = {
234403,
},
["Cosmetic - Earth Elemental Channel"] = {
234412,
377808,
},
["Cosmetic - Water Elemental Channel"] = {
234414,
},
["Allow Talent Swapping"] = {
234415,
},
["Rain of the Destroyer"] = {
236674,
241036,
241039,
241040,
},
["Squired"] = {
234419,
},
["Free Suramar Citizen"] = {
234420,
},
["Cosmetic - Healing"] = {
234429,
437712,
},
["Cosmetic - Water Beam Channel"] = {
234431,
},
["Cosmetic - Earth Beam Channel"] = {
234433,
},
["[DNT] Kill Credit - Fel Worm Egg"] = {
234435,
},
["Cosmetic - Fire Beam Channel"] = {
234436,
240108,
},
["Kill Credit: Squires Training Progress - 10"] = {
234438,
},
["Kill Credit: Squires Training Progress - 20"] = {
234439,
},
["Kill Credit: Squires Training - Level Up To Apprentice"] = {
234442,
},
["Kill Credit: Squires Training - Level Up To Journeyman"] = {
234443,
},
["Kill Credit: Squires Training - Level Up To First"] = {
234444,
},
["Boating"] = {
1261791,
1261792,
},
["Squire, Apprentice Class"] = {
234455,
},
["Squire, Journeyman Class"] = {
234456,
},
["Squires Training"] = {
234457,
},
["Boat Day"] = {
234458,
},
["Boating Visual"] = {
234460,
},
["Velen Visual"] = {
234462,
},
["Quaking Strike"] = {
234472,
234473,
},
["Infernal Spike Protection Aura"] = {
234475,
},
["Dismiss Alawa Wisebrace"] = {
234477,
},
["Dismiss Guldek Stoneshield"] = {
234478,
},
["Dismiss Melhen Lightfury"] = {
234479,
},
["Dismiss Nalenn Heartreaver"] = {
234480,
},
["Dismiss Rasean Lightfall"] = {
234481,
},
["Dismiss Tayen Steelhide"] = {
234482,
},
["Shotgun Roar"] = {
234489,
234492,
},
["Fel Interrogation"] = {
234498,
},
["Launch Val'sharah DS Scenario"] = {
234499,
},
["Fel Spawn"] = {
234516,
},
["Summon Felbat (To Tomb of Sargeras)"] = {
234519,
},
["Squire, First Class"] = {
234522,
},
["Keep Ups Credit"] = {
234524,
},
["Summon NPC Felbat (To Tomb of Sargerus)"] = {
234525,
},
["Keep Ups"] = {
234526,
},
["Activate Spawngroup"] = {
234530,
},
["Rally the Troops"] = {
234538,
241055,
241056,
},
["Choice: Rogue"] = {
234551,
},
["Choice: Mage"] = {
234553,
},
["Cancel: Summon Felbat (To Tomb of Sargeras)"] = {
234554,
},
["Choice: Warrior"] = {
234557,
},
["Choice: Priest"] = {
234558,
},
["Island Healing Potion"] = {
234564,
},
["Moon Area Trigger"] = {
234565,
},
["Rakeeshi Floating Disc"] = {
234567,
234569,
},
["Cosmetic - Path of Cenarius"] = {
234568,
421896,
},
["Choice: Paladin"] = {
234570,
},
["Cosmetic Arcane Channel"] = {
234572,
},
["Cosmetic Portal Look"] = {
234574,
},
["Unbeleyvable Cleanup"] = {
234575,
},
["Choice: Shaman"] = {
234576,
},
["Cosmetic Arcane Wall Visual"] = {
234577,
303979,
},
["Choice: Demon Hunter"] = {
234578,
},
["Rune Visual (Rux)"] = {
234579,
},
["Permanent Feign Death (Desaturate, Fel Dissolve)"] = {
234586,
},
["Moon Area Trigger Waning"] = {
234587,
},
["Patient Sniper"] = {
234588,
234610,
},
["Rune Visual (Zrul)"] = {
234589,
},
["Rune Visual (Talar)"] = {
234591,
},
["Riding Transport"] = {
234592,
245787,
268991,
269037,
269046,
272623,
278429,
278430,
278544,
278554,
278560,
278566,
278581,
278585,
278596,
278611,
278618,
278622,
278628,
278640,
278646,
278648,
278649,
278652,
278653,
279988,
279999,
280781,
},
["Rune Visual (Dregla)"] = {
234594,
},
["Choice: Druid"] = {
234596,
},
["CooldownAll"] = {
234597,
},
["Inscribed Charm"] = {
234598,
},
["Choice: Hunter"] = {
234599,
},
["Choice: Monk"] = {
234600,
},
["Climb Rope Ladder"] = {
234602,
},
["Choice: Warlock"] = {
234603,
},
["Choice: Death Knight"] = {
234604,
},
["7.1 Tavern District Peaceful Phase"] = {
234608,
},
["7.1 Tavern District Attack Phase"] = {
234609,
},
["Felreaver Test Phase"] = {
234612,
},
["Rune Visual (Taam)"] = {
234613,
},
["Rune Visual (Cyiq)"] = {
234615,
},
["Latch Fel Reaver"] = {
234616,
234624,
234625,
234627,
234640,
},
["Rune Visual (Xiur)"] = {
234617,
},
["Rune Visual (Igannok)"] = {
234618,
},
["Fel Discharge"] = {
234628,
234629,
234630,
234635,
234655,
},
["Venting"] = {
234633,
234698,
310648,
},
["Playtime!"] = {
234638,
},
["Adopted Puppies Despawn"] = {
234641,
},
["Azerite Gain"] = {
234643,
271605,
277098,
277099,
277100,
277101,
277102,
277103,
277104,
281037,
},
["Near Boat"] = {
234645,
290836,
},
["Bonespike Trap"] = {
234646,
},
["Mogu Crypt Teleport"] = {
234649,
250613,
},
["Play Scene - Val'sharah Legion Ship"] = {
234656,
243430,
243545,
},
["Moon Area Trigger Darkside"] = {
234657,
},
["Moon Area Trigger Darkside Waning"] = {
234659,
},
["Light Side of the Moon"] = {
234664,
},
["Artifact Trait Unlock"] = {
234667,
234681,
},
["Acquire the Gift"] = {
234670,
234679,
},
["Door Effect - Cosmetic"] = {
234671,
},
["Netherstomp"] = {
234672,
234673,
},
["Cancel/Complete Scene - Artifact Trait Unlock"] = {
234684,
},
["Follower: Eitrigg/Darius"] = {
234688,
},
["Shadow Rupture"] = {
322566,
322571,
},
["Val'sharah Assault - Conversation"] = {
234697,
},
["Play Scene - Maximillian Artifact Unlock"] = {
234706,
},
["Fel Fall"] = {
234718,
},
["Forward Camp"] = {
234719,
234727,
235088,
},
["Regatta"] = {
234720,
234721,
},
["Boat Party!"] = {
234722,
},
["Cool Boat Trick"] = {
234726,
},
["Make a Racket"] = {
234730,
},
["Celebratory Depth Charge"] = {
234731,
},
["Borrowed Vanishing Powder"] = {
234734,
234778,
234779,
},
["Stealthy-kinda"] = {
234736,
},
["Ritual Effects Aura"] = {
234737,
},
["Flying Disc"] = {
234740,
238602,
},
["Portal Effect: Crimson Thicket"] = {
234743,
},
["Rakeeshi Flying Disc"] = {
234745,
},
["Massive"] = {
234758,
456648,
459050,
459054,
459059,
472185,
1232624,
},
["Sharp Claws"] = {
234761,
},
["Bony Carapace"] = {
234763,
},
["Holy Ritual - Cosmetic"] = {
234772,
},
["Credit - Wand Shop"] = {
234773,
},
["Imbuing"] = {
234775,
236812,
236813,
315611,
326093,
1251017,
1251416,
1288903,
},
["Holy Ritual - Cosmetic (Short Cast)"] = {
234782,
},
["Follower Manager"] = {
234787,
},
["Summon Sweepers"] = {
234788,
234789,
},
["Fall Back"] = {
234791,
234792,
},
["To My Side"] = {
234795,
234796,
},
["Bifrost Visual"] = {
234799,
},
["Skyjump Cosmetic"] = {
234800,
},
["Fel Energy Drain"] = {
234806,
},
["Tormenting Eyes"] = {
234810,
234811,
},
["Dark Solitude"] = {
234819,
},
["Wave Event Tracker"] = {
234828,
},
["Wave Event Start"] = {
234829,
},
["Balloon Teleport"] = {
234831,
},
["Wave Event Complete"] = {
234840,
243066,
243067,
243068,
},
["Skeletons Stand Up"] = {
234860,
},
["Jarod Climb Tower Conversation"] = {
234861,
},
["Jarod Eliminate Lieutenant Conversation"] = {
234863,
},
["Souldrain"] = {
234864,
234987,
241674,
},
["Cenarius Ship Transport Conversation"] = {
234865,
},
["Cosmetic - Lightning Paw"] = {
234866,
},
["Spark of the Dark Titan"] = {
234873,
239309,
242883,
},
["Necrotic Siphon"] = {
234874,
},
["Summon Inquisitor"] = {
234888,
},
["Wrath of the Creators"] = {
235014,
237339,
},
["Activate: Zrul"] = {
234900,
},
["Deactivate: Zrul"] = {
234902,
},
["Cosmetic Fel Centrum Channel"] = {
234903,
},
["Darius Crowley"] = {
234913,
234914,
234915,
234916,
},
["Summon Balloon: Uldum"] = {
234937,
},
["Attract Crane"] = {
234938,
},
["Cosmetic Fiery Brand"] = {
234939,
},
["Waiting for Balloon"] = {
234941,
},
["Balloon: Find Players"] = {
234944,
},
["Ride Balloon"] = {
234947,
},
["Waylay"] = {
234955,
260046,
265941,
},
["Skeleton Summon"] = {
234956,
},
["Shadowy Figure Summon"] = {
234957,
},
["Scenario Tower Shield"] = {
234958,
},
["Boorish Behavior"] = {
234965,
},
["Wand of Dispelling"] = {
243043,
},
["Activate: Talar"] = {
234967,
},
["Deactivate: Telaar"] = {
234968,
},
["Activate: Rux"] = {
234969,
},
["Deactivate: Rux"] = {
234970,
},
["Activate: Dregla"] = {
234971,
},
["Deactivate: Dregla"] = {
234972,
},
["Activate: Taam"] = {
234973,
},
["Deactivate: Taam"] = {
234974,
},
["Activate: Cyiq"] = {
234975,
},
["Deactivate: Cyiq"] = {
234976,
},
["Activate: Xiur"] = {
234977,
},
["Deactivate: Xiur"] = {
234978,
},
["Activate: Igannok"] = {
234979,
},
["Deactivate: Igannok"] = {
234980,
},
["Leave Scenario - Exit Portal"] = {
234986,
},
["Summon Balloon: Suramar"] = {
234993,
},
["Launch Broken Shore Intro"] = {
234997,
240476,
243588,
},
["Iron Protection"] = {
235006,
},
["Enhanced Enslave Demon"] = {
235004,
},
["Skeleton Boss Summon"] = {
235005,
},
["Price of Progress"] = {
235012,
},
["Skeleton Boss Summon - 02"] = {
235013,
},
["Melon-choly"] = {
235016,
},
["Master Assassin's Initiative"] = {
235027,
},
["Titanic Bulwark"] = {
236069,
413024,
413026,
413027,
},
["Summon Syaith"] = {
235030,
},
["Loaner Demon"] = {
235031,
},
["Ping Controller"] = {
235034,
316956,
400124,
408769,
437008,
},
["Ritual Failed"] = {
235036,
311898,
},
["Brittle Guardian"] = {
235037,
254702,
},
["Push Crate"] = {
235038,
},
["Pack Tactics"] = {
235043,
260224,
367510,
367511,
469766,
469771,
},
["AI Cast - Placing"] = {
235044,
},
["Ritual Reset"] = {
235045,
},
["The Emperor's Capacitor"] = {
235054,
337291,
393039,
},
["Rupturing Singularity"] = {
312724,
},
["Taxi"] = {
235063,
235102,
236301,
350813,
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
397508,
415805,
431393,
431396,
437303,
438477,
1243086,
},
["Felhound Eating"] = {
235068,
235069,
},
["SHIP LASER"] = {
235073,
235075,
},
["Ship Bombardment"] = {
235076,
},
["Summon Hound"] = {
235079,
256912,
},
["Warn Players of Fel Bombardment"] = {
235086,
},
["Fel Bomber Cosmetic Visual"] = {
235087,
},
["Shadowy Energies"] = {
235091,
},
["Play Scene - Stormheim Legion Ship"] = {
235096,
},
["Summon Balloon: Stormheim"] = {
235098,
},
["Cosmetic Spawn - Shadow Portal In"] = {
235104,
281474,
},
["Spiritual Barrier"] = {
235113,
235620,
235732,
235734,
},
["Portal Effect: The Dalaran Spire"] = {
235118,
},
["Empowered Shield"] = {
235121,
},
["Legion Assault"] = {
235122,
},
["Spawn Fhambar"] = {
235126,
},
["Summon Balloon: Highmountain"] = {
235127,
},
["Vehicle Talk 1"] = {
235128,
},
["Summon Balloon: Azsuna"] = {
235131,
},
["Teleport: Faronaar"] = {
235132,
},
["Summon Balloon: Crystalsong Forest"] = {
235136,
},
["Geist - Hang on Wall"] = {
235143,
},
["Cordana"] = {
235150,
},
["Dantalionax"] = {
235151,
},
["Bertrug"] = {
235152,
},
["Sael'orn"] = {
235153,
},
["Ship to Tower Escape"] = {
235154,
},
["Empowered Life Tap"] = {
235157,
},
["Summon Balloon: Nagrand"] = {
235158,
},
["Fel Crystal Fragment"] = {
235168,
},
["1st Stop Trigger"] = {
235177,
},
["2nd Stop Trigger"] = {
235178,
},
["3rd Stop Trigger"] = {
235179,
},
["Summon Fhambar"] = {
235180,
235181,
},
["Unummon Fhambar"] = {
235182,
},
["Summon Manasaber"] = {
235183,
},
["Fel Empowered"] = {
235186,
239495,
},
["Depleted Fel Crystals"] = {
235187,
},
["Investigate the Broken Shore: Abandon"] = {
235190,
},
["Crunch Crunch Crunch"] = {
235192,
235193,
},
["Teleport to Healer Scenario Free [DNT]"] = {
235194,
361508,
},
["Nightborne Soulstone Fel - Shielded - Large"] = {
235195,
},
["Sarah Test Beam"] = {
235196,
},
["Geist Summon"] = {
235197,
},
["Aura Test"] = {
284904,
346687,
370268,
},
["Fshoo Grow"] = {
235202,
},
["Levia Chained"] = {
235211,
},
["Geist Summon Missile"] = {
235217,
},
["Cold Snap"] = {
321699,
},
["Event - Spawn Imp Mother"] = {
235225,
},
["Arming Dalaran Trigger"] = {
235226,
},
["Illusion Broken"] = {
235229,
},
["Fel Squall"] = {
235237,
},
["Direct Damage"] = {
235231,
},
["Raemien Vanish"] = {
235234,
},
["Follower: Aelthalyste"] = {
235243,
},
["Pungent Truffle"] = {
235264,
},
["Lunar Ghost"] = {
235268,
},
["Lunar Ghost (Cat)"] = {
235270,
},
["Remnant of Hope"] = {
235272,
235301,
243560,
248739,
},
["Follower: Aethas Sunreaver"] = {
235274,
},
["Thrice Fortified"] = {
235275,
},
["Dark State"] = {
235277,
},
["Shadow Zone State"] = {
235278,
},
["Follower: Thisalee"] = {
235279,
},
["Geist Boss Summon"] = {
235280,
},
["Geist Boss Summon - 02"] = {
235281,
},
["Follower: Nerus Moonfang"] = {
235283,
},
["Shadowfiend Spawn"] = {
235284,
},
["Zombie Boss Summon - 02"] = {
235287,
},
["Zombie Boss Summon"] = {
235288,
},
["In the Shadow Realm"] = {
235289,
},
["Anvil & Stave"] = {
235299,
236605,
},
["Follower: Kanrethad Ebonlocke"] = {
235302,
},
["Bone Collection"] = {
235303,
},
["Follower: Nighthuntress Syrenne"] = {
235304,
},
["Jagged Bone Wings"] = {
235306,
235307,
},
["Cry For Help"] = {
235310,
},
["Shadowspawn Spawn Aura"] = {
235312,
},
["Summon Murgly"] = {
235315,
},
["Follower: Minerva"] = {
235318,
},
["Holy Dome"] = {
235319,
},
["Summon Guardian - Grayson Shadowbreaker"] = {
235320,
},
["Lord Grayson Shadowbreaker"] = {
235321,
},
["Summon Birbit"] = {
235322,
},
["Summon Grubster"] = {
235323,
},
["Summon Gribbl"] = {
235324,
},
["Summon Bubbles"] = {
235325,
},
["Summon Bloop"] = {
235326,
},
["Summon Flops"] = {
235327,
},
["Summon Salty"] = {
235328,
},
["Summon Lrmrgrmr"] = {
235329,
},
["Summon Scales"] = {
235330,
},
["Summon Tiny-Briny"] = {
235331,
},
["Summon Schmurky"] = {
235332,
},
["Summon Plunker"] = {
235333,
},
["Summon Sploosh"] = {
235334,
},
["Summon Loogie"] = {
235335,
},
["Summon Li'l Gill"] = {
235336,
},
["Summon Loco"] = {
235337,
},
["Summon Glr-Glr"] = {
235338,
},
["Summon Splishy"] = {
235339,
},
["Summon Tim"] = {
235340,
},
["Summon Steve"] = {
235341,
},
["Summon Murky Jr."] = {
235343,
},
["Summon Berbert"] = {
235344,
},
["Summon Bjorrgl"] = {
235345,
},
["Summon Ariel"] = {
235346,
},
["Summon Lalla"] = {
235347,
},
["Summon Coral"] = {
235348,
},
["Summon Glrglia"] = {
235349,
},
["Summon Shelly"] = {
235350,
},
["Summon Dorgly"] = {
235351,
},
["Summon Grrlgmr"] = {
235352,
},
["Tavern Portal"] = {
235372,
},
["Kanrethad Ebonlocke"] = {
235386,
235387,
235388,
235389,
},
["Magatha Grimtotem"] = {
235392,
235393,
235394,
235395,
},
["Lilian Voss"] = {
235397,
235398,
235399,
235400,
},
["PreCombat Moon Trigger"] = {
235401,
},
["Tess Greymane"] = {
235402,
235403,
235404,
235405,
},
["Aelthalyste"] = {
235407,
235408,
235409,
235410,
},
["Teleport to Being Strangled [DNT]"] = {
235412,
},
["Follower: Magatha"] = {
235414,
},
["Dismiss Grayson Shadowbreaker"] = {
235415,
},
["Dismiss Summon Grayson - Spawn Grayson 02"] = {
235416,
},
["Curator Soul Fragment"] = {
235417,
},
["Guest Chambers Soul Fragment"] = {
235418,
},
["Banquet Hall Soul Fragment"] = {
235419,
},
["Fel Munition"] = {
235420,
},
["Servant Quarters Soul Fragment"] = {
235421,
},
["Opera Hall Soul Fragment"] = {
235422,
},
["Felrage Gaze"] = {
235561,
235566,
},
["Anim Replacement - Idle -> Stun"] = {
235427,
},
["Viking Hat"] = {
235430,
},
["Bristleback Boar"] = {
235431,
},
["Squid Hat"] = {
235432,
},
["Shadow Effect - Skeleton Pile - Cosmetic"] = {
235433,
},
["Mustache"] = {
235434,
},
["Manaroot Salve"] = {
235436,
},
["Fel-Infected"] = {
235438,
235504,
235517,
},
["Tear Rift"] = {
235456,
235457,
337001,
337008,
337010,
337012,
352472,
352493,
367528,
},
["Nerus Moonfang"] = {
235451,
235452,
235454,
235455,
},
["Arcane Channel 2"] = {
235453,
},
["Legionfall Mender Spawn"] = {
235459,
},
["Almai"] = {
235464,
235465,
235466,
235467,
},
["Follower: Lilian or Tess"] = {
235468,
},
["Steal Aegis RP Finale"] = {
241384,
},
["Fragment of Creation Cosmetic"] = {
235477,
},
["Earth Dust Cloud, Small"] = {
235478,
},
["Fragment of Obliteration Cosmetic"] = {
235479,
},
["PH - Soul Fragments Reduce Cooldown of Empower Wards"] = {
235480,
},
["Rockfang Howler"] = {
235483,
},
["Improved Between the Eyes"] = {
235484,
},
["The Great Akazamzarak"] = {
235488,
235489,
235490,
235491,
},
["Aethas Sunreaver"] = {
235492,
235493,
235494,
235495,
236219,
},
["Nighthuntress Syrenne"] = {
235496,
235497,
235498,
235499,
},
["Bloodbeak Falcon"] = {
235505,
},
["Minerva Ravensorrow"] = {
235513,
235514,
235515,
235516,
},
["Fragment Pop Cover"] = {
235521,
},
["Shaman in the Hub"] = {
235522,
},
["[DNT] Kill Credit - Healer Scenario Complete"] = {
235526,
},
["Teleport - Imp Mother's Den"] = {
235527,
237660,
361506,
},
["Titanic Empowerment"] = {
315793,
316451,
372719,
384999,
},
["Druid in the Hub"] = {
235530,
},
["Felbound Prowler"] = {
235531,
},
["Felbound Boar"] = {
235532,
},
["Hunter in the Hub"] = {
235535,
},
["Rogue in the Hub"] = {
235537,
},
["Demon's Vigor"] = {
1250230,
},
["Flight Escape"] = {
235541,
},
["Undead Respawn Cosmetic"] = {
235544,
},
["Fragment of Creation Explosion (Cosmetic)"] = {
235554,
},
["Fragment of Obliteration Explosion (Cosmetic)"] = {
235555,
},
["Teleport to Healer Scenario [DNT]"] = {
235557,
},
["Haemostasis"] = {
235559,
},
["Summon Shadowmane"] = {
235563,
},
["Place Barding"] = {
235564,
},
["Contain Shadowmane"] = {
235565,
},
["Grayson Place Holy Water"] = {
235567,
},
["Port to Paladin Order Hall"] = {
235568,
},
["Hammer of Creation"] = {
241624,
241635,
},
["Hammer of Obliteration"] = {
241634,
241636,
250793,
},
["7.1.5 Test Bonus Roll Prompt"] = {
235574,
235575,
},
["7.1.5 Test Bonus Roll Loot"] = {
235576,
},
["Summon Hippogryph Taxi"] = {
235579,
},
["Hand from Beyond"] = {
235580,
235602,
235607,
235609,
235619,
237562,
},
["Sword Aura"] = {
235582,
},
["[DNT]Teleport: To Shadowsong"] = {
235584,
},
["Miracle Worker"] = {
235587,
},
["Turn In"] = {
235588,
},
["Spirit Presence"] = {
235589,
235629,
},
["Corporeal Realm"] = {
235590,
},
["Chilled Heart"] = {
299848,
},
["Death Knight  in the Hub"] = {
235598,
},
["Delas' Judgment"] = {
235600,
},
["Monk  in the Hub"] = {
235601,
},
["Paladin in the Hub"] = {
235604,
},
["Mage in the Hub"] = {
235606,
},
["Warrior in the Hub"] = {
235608,
},
["Demon Hunter in the Hub"] = {
235610,
},
["Warlock in the Hub"] = {
235611,
},
["Jump Charge to Platform"] = {
235613,
},
["No Armor"] = {
235615,
235961,
},
["TEMP TELEPORT"] = {
235616,
},
["Cenarius Ship Evac Conversation"] = {
235618,
},
["Key"] = {
265256,
277864,
334269,
339458,
341337,
344640,
367715,
},
["Rise"] = {
235628,
},
["Veil of Beyond"] = {
235631,
},
["AI Brain - AI Advert - Add Advertisement - Allow Dupes (Override Points)"] = {
235640,
},
["Furious Strides"] = {
235641,
235642,
},
["Kill Credit: Relics collected"] = {
235648,
},
["Fade to Black To Transition"] = {
235649,
263421,
},
["Venomous Poison"] = {
235652,
},
["Adaptation: Poisonous Skin"] = {
235654,
},
["Adaptation: Adrenaline"] = {
235655,
},
["Adaptation: Heavy Footed"] = {
235656,
},
["Adaptation: Spores"] = {
235658,
},
["Adaptation: Caustic Blood"] = {
235659,
},
["Adaptation: Chronometric Instability"] = {
235660,
},
["Exploding Rabbit!"] = {
235683,
},
["Shock Wave"] = {
235673,
},
["Spawn-in Stalker Visual"] = {
235674,
},
["Explosive Spores"] = {
235675,
235676,
1291881,
1291884,
1291895,
1291900,
},
["Cenarius's Boon"] = {
235680,
235682,
235685,
235686,
},
["Intangible"] = {
235684,
235707,
235708,
419844,
},
["Stormheim Assault - Conversation"] = {
235687,
235690,
238607,
},
["Pick a Card!"] = {
235688,
},
["Artifact Strike"] = {
235710,
},
["Gyroscopic Stabilization"] = {
235712,
},
["Ruins Archeologist"] = {
235720,
},
["The Mantle of Command"] = {
247993,
},
["Smithing Assistant"] = {
235723,
},
["Launch Stormheim DS Scenario"] = {
235724,
},
["Ping Stheno"] = {
235729,
},
["Boon of the Builder"] = {
237293,
},
["Send Event: Fel Hammer in Trouble"] = {
235733,
},
["Freeing Drake"] = {
235735,
},
["Advert: I'm a Player"] = {
235738,
255490,
},
["Jump Charge Dest Ground"] = {
235740,
},
["Complete Bombing Scene 2"] = {
235743,
},
["Complete Bombing Scene"] = {
235744,
},
["Timber Smash"] = {
235751,
},
["Rune Reset Tracker"] = {
235760,
},
["Summon Command Center"] = {
235763,
},
["Tavern Finery"] = {
235773,
235776,
235925,
236394,
236395,
236396,
236397,
236398,
236399,
236400,
236401,
236402,
236403,
236404,
236405,
236406,
236407,
236408,
236409,
236410,
236411,
236412,
236413,
236414,
},
["Premeditation"] = {
235777,
343160,
343170,
343173,
},
["Schematic: Rechargeable Reaves Battery"] = {
235779,
},
["Rainfall"] = {
235781,
},
["Grasping Fel"] = {
235784,
},
["Gaseous Fel"] = {
235791,
},
["Wave Started"] = {
235793,
},
["Boon of the Zookeeper"] = {
235795,
},
["Set on Fel Fire"] = {
235819,
},
["Cosmetic Legion Console Screen"] = {
235821,
},
["Start Wave 01"] = {
235822,
},
["Portal Trigger 01"] = {
235827,
243458,
},
["Bloodletting Strike"] = {
235832,
241070,
},
["Deadeye Shot"] = {
235837,
241066,
270506,
},
["Alexius Defeated"] = {
235848,
},
["Fel Affliction"] = {
235851,
},
["Essence Fragments"] = {
235859,
236061,
250500,
},
["Start Wave 02"] = {
235862,
},
["Start Wave 03"] = {
235863,
},
["Open Portal 04"] = {
235864,
},
["Lilian Response"] = {
235872,
236005,
},
["Demon Ship Point Marker"] = {
235880,
},
["Portal Trigger 02"] = {
235881,
},
["Portal Trigger 03"] = {
235882,
243140,
},
["Portal Trigger 04"] = {
235883,
},
["Collapsing Fissure"] = {
235885,
235889,
},
["Call Pack"] = {
235886,
235887,
235888,
},
["First of the Illidari"] = {
235893,
},
["Arcane Floating Area"] = {
235895,
},
["Potion of Flesh-Melting"] = {
235896,
},
["Faith of the Brotherhood"] = {
235897,
235898,
},
["Guard Points Driver"] = {
235902,
},
["Demonic Inspiration"] = {
235908,
235909,
},
["Crazed Strikes"] = {
235926,
235928,
},
["Travel to Halls of Valor"] = {
235929,
1277827,
},
["Whispers"] = {
235930,
235931,
306128,
306132,
306138,
},
["Barrel Ride Ping"] = {
235936,
},
["Master and Commander"] = {
235941,
},
["Consume Rot"] = {
235942,
},
["Multi-shot"] = {
235944,
235945,
},
["Summon Hellions"] = {
235948,
235949,
},
["Sun's Fury"] = {
235953,
235954,
235955,
},
["Fel Snare"] = {
235957,
235958,
235962,
},
["To the Halls of Valor"] = {
235971,
235972,
},
["Felblood Fury"] = {
235977,
},
["Cosmetic Portal Channel"] = {
235981,
235987,
},
["Fel Bombardment - Projectile"] = {
235986,
},
["Tormented Cries"] = {
235988,
236065,
238570,
},
["Kil'jaeden's Burning Wish"] = {
237665,
},
["Poison Volley"] = {
235993,
235995,
235996,
460008,
1298253,
},
["Cosmetic Fel Orb"] = {
235994,
},
["Dis Guy's a Turtle"] = {
235997,
},
["Damrul Fight - Scene"] = {
236004,
},
["Halls of Valor"] = {
236006,
},
["Client Scene - Fade In/Out"] = {
236007,
259864,
343478,
},
["Damrul Fight - Setup"] = {
236009,
},
["Malorne's Swiftness"] = {
236012,
236147,
},
["Free VIP Room"] = {
236013,
},
["Teleport Damrul"] = {
236017,
},
["Strength of the Wild"] = {
236019,
236440,
236716,
289045,
},
["Ferocious Wound"] = {
236020,
236021,
},
["Damrul Fight - Begin Fighting"] = {
236022,
},
["Enraged Maim"] = {
236025,
236026,
},
["Damrul Defeated"] = {
236028,
},
["Cosmetic - Player Move To"] = {
236029,
383923,
},
["Omanawkwa Fight - Scene"] = {
236030,
},
["Omanawkwa Fight - Setup"] = {
236031,
},
["Omanawkwa Fight - Begin Fighting"] = {
236032,
},
["Omanawkwa Defeated"] = {
236043,
},
["Asrea Defeated"] = {
236044,
},
["Asrea Fight - Scene"] = {
236045,
},
["Asrea Fight - Setup"] = {
236046,
},
["Asrea Fight - Begin Fighting"] = {
236047,
},
["Damrul Challenged"] = {
236048,
},
["Omanawkwa Challenged"] = {
236049,
},
["Larva"] = {
236054,
236055,
236057,
},
["Conversation Intro"] = {
236056,
243645,
243989,
246498,
249020,
249940,
250196,
},
["Harnessing the Fel"] = {
236059,
},
["Cosmetic Drake Channel"] = {
236063,
236064,
},
["Moment of Clarity"] = {
236068,
307530,
360428,
},
["Vile Pollen"] = {
236070,
236071,
},
["Shadowsong's Assistance"] = {
236078,
236079,
},
["Ship Spawned"] = {
236082,
},
["Ashes to Dust"] = {
383283,
},
["Broken Shore Intro Conversation"] = {
236107,
},
["Crystal Vine"] = {
236108,
},
["Play Scene - Stormheim Legion Ship Spawn"] = {
236109,
},
["Incorporeal Teleport"] = {
236115,
236224,
},
["Cosmetic Rune Channel"] = {
236116,
236117,
},
["Cosmetic Fel Sparks"] = {
236118,
237390,
},
["Energize Vine"] = {
236119,
},
["Consume Vine"] = {
236120,
236124,
},
["Cosmetic Altar Channel"] = {
236121,
236122,
},
["Cosmetic Fel Lightning Orb"] = {
236123,
},
["Conversation - Ready for Assault"] = {
236125,
},
["Summon vine"] = {
236126,
236127,
},
["Energized Spores"] = {
236128,
},
["Restart"] = {
236132,
236134,
423795,
},
["Fel Corrupted"] = {
250631,
},
["Jeremy's Flight Aura"] = {
236139,
},
["Reaver Explosion"] = {
236141,
},
["Master Shapeshifter"] = {
236144,
236185,
236188,
289237,
290640,
295966,
411143,
411144,
411146,
411231,
411266,
411267,
411269,
411270,
},
["Stitches' Hook"] = {
236146,
236159,
},
["Roaring Speed"] = {
236148,
},
["Cosmetic Periodic Fel Scorch"] = {
236149,
236151,
},
["Raging Frenzy"] = {
236153,
236665,
},
["[DNT] Kill Credit - Entered Heroes' Rest"] = {
236166,
},
["Cosmetic Fel Cannon Channel"] = {
236168,
236169,
},
["Hub Moon Beam"] = {
236171,
},
["Lessons of Space-Time"] = {
236176,
},
["Cleansing Light"] = {
269310,
274737,
304553,
305490,
318960,
},
["Demonic Infusion"] = {
236189,
},
["Summon Pterodactyl"] = {
236192,
},
["_JKL - Local Game Event Test"] = {
236195,
},
["Spew Bile"] = {
236210,
236211,
},
["Wakener's Loyalty"] = {
236200,
},
["Brawler's Purse - Ash'katzuum"] = {
236201,
},
["Brawler's Purse - Beat Box"] = {
236202,
},
["Brawler's Purse - a Seagull"] = {
236203,
},
["Brawler's Purse - Bruce"] = {
236205,
},
["Brawler's Purse - Goredome"] = {
236206,
},
["Brawler's Purse - Unguloxx"] = {
236207,
},
["Brawler's Purse - Hexos"] = {
236208,
},
["Make Available"] = {
236209,
},
["Asrea Challenged"] = {
236212,
},
["Death Watcher"] = {
236213,
},
["Summon Triceratops"] = {
236214,
},
["Collect Units Pulse"] = {
236216,
},
["Summon Aethas Sunreaver"] = {
236218,
},
["Convert Souls"] = {
236228,
252689,
},
["Primal Shout"] = {
236230,
},
["Launch Scenario"] = {
236232,
236350,
237735,
},
["Brute Reveal"] = {
236234,
},
["Soul Rot"] = {
323718,
323733,
337444,
},
["Protector's Shield"] = {
236240,
},
["Teleport to Light's Hammer"] = {
236243,
},
["Teleport to The Frozen Throne"] = {
236244,
},
["Bug 485783 - Positioner difference depending on caster"] = {
236246,
},
["Level Scaling"] = {
236254,
},
["Shadowsong Runs Off"] = {
236265,
},
["Chaos Infusion"] = {
236272,
},
["Devastator"] = {
236279,
236282,
458006,
458008,
},
["Belac's Prisoner"] = {
236283,
},
["Odyn Talking Head - Damrul Defeated"] = {
236286,
},
["Odyn Talking Head - Omanawkwa Defeated"] = {
236287,
},
["Odyn Talking Head - Asrea Defeated"] = {
236288,
},
["Odyn Talking Head - Final Fight 01"] = {
236289,
},
["Odyn Talking Head - Final Fight 02"] = {
236290,
},
["Odyn Talking Head - Final Fight 03"] = {
236291,
},
["Hrefna Fight - Scene"] = {
236292,
},
["Hrefna Fight - Setup"] = {
236293,
},
["Hrefna Fight - Begin Fighting"] = {
236294,
},
["Hrefna Defeated"] = {
236295,
},
["Tar Pit"] = {
236297,
},
["Incorporeal Shot"] = {
236304,
236305,
237570,
},
["Storm of Destruction"] = {
236308,
424597,
},
["AI Cast - Dalaran Spire Crystal"] = {
236313,
},
["Seep"] = {
236314,
236315,
236316,
},
["Junior Ballooner Preparedness Kit"] = {
236318,
236323,
},
["Travel to Warrior Order Hall"] = {
236319,
},
["Corporeal Ghost (Mount)"] = {
236324,
},
["Astral Vulnerability"] = {
236330,
},
["Absorb Tar"] = {
236335,
236339,
243931,
},
["Harden Tar"] = {
236336,
},
["Boiling Tar"] = {
236338,
},
["Saberleap"] = {
236344,
236345,
},
["Schnottz Has To Go"] = {
236346,
236349,
236371,
},
["Bound Essence"] = {
236351,
238580,
238585,
},
["Unintimidated"] = {
236352,
},
["Flames of Xoroth"] = {
429657,
},
["Font of Elune"] = {
236357,
},
["Tar Strike"] = {
236358,
},
["Encased in Tar"] = {
236360,
},
["Summon Felblight"] = {
236362,
},
["Sorrowful Wail"] = {
241597,
},
["Intro Briefing"] = {
236382,
236383,
},
["Colossal Swipe"] = {
236387,
},
["Avatar of Eyir"] = {
238434,
},
["Last Call"] = {
236391,
236392,
242684,
468942,
468945,
468949,
470974,
1250126,
},
["Raise Daumyr Spawn"] = {
236416,
},
["Lost & Found: Hats"] = {
236417,
},
["Aegwynn's Ward"] = {
236420,
241565,
241569,
241593,
},
["Odyn Free Drakes Conversation"] = {
236425,
},
["Odyn Bombing Run Conversation"] = {
236426,
},
["Odyn Sabotage Ship Conversation"] = {
236427,
},
["Odyn Weaken Ship Conversation"] = {
236428,
},
["Odyn Final Congrats Conversation"] = {
236429,
},
["Burned Ground"] = {
236434,
},
["Create Shipment - Troop - Mage - Guardians"] = {
236443,
},
["Build Troop - Mage Guardian"] = {
236444,
},
["Butcher's Bone Apron"] = {
236446,
},
["Lord Commander Alexius Spawn Taunt Conversation"] = {
236451,
},
["Janitor's Revenge"] = {
236452,
},
["Cosmetic - Starfall State Channel"] = {
236462,
},
["Stormheim Scenario In Phase 2"] = {
236463,
},
["Pearlescent Clam"] = {
236467,
265135,
},
["Thing of Nightmare"] = {
236470,
},
["Summon Balloon: Valley of the Four Winds"] = {
236472,
},
["Deathball Start"] = {
236473,
},
["Wailing Reflection"] = {
236475,
252715,
},
["Felfire Leap"] = {
236476,
},
["Oakheart's Puny Quods"] = {
236479,
},
["Glaive Storm"] = {
239378,
239379,
239381,
239382,
239383,
239384,
239385,
239386,
1264586,
1264588,
1264589,
1264630,
},
["Portal Trigger Finale"] = {
236481,
},
["Ride Freed Drake & Set Phase"] = {
236485,
},
["Empowered Demon Soul"] = {
236492,
},
["Demon Essence"] = {
236493,
},
["Desolate"] = {
236494,
},
["Ultimate Radiance"] = {
236499,
},
["Tidebringer"] = {
236501,
236502,
},
["Demon Essence Absorber"] = {
236503,
},
["Quietus"] = {
236673,
236678,
242620,
449634,
},
["Bonecage Armor"] = {
236513,
},
["Moon Burn"] = {
236518,
},
["Poisonous Spores"] = {
308279,
373761,
},
["De-Stone"] = {
236525,
},
["Twilight Glaive"] = {
236529,
237561,
},
["Mod Scale +25%"] = {
236530,
327601,
},
["Set Ship on Fire"] = {
236531,
},
["Sack of Salvage"] = {
236535,
},
["Kill Credit: Power Source"] = {
236536,
},
["Drop Salvage Sack"] = {
236538,
},
["Cosmetic Stormheim Portal Look"] = {
236539,
},
["Moon Glaive"] = {
236547,
},
["Discorporate"] = {
236550,
},
["Elemental Storm"] = {
236558,
392768,
},
["Cosmetic - Army of the Dead Channel"] = {
236565,
240012,
},
["Warden's Charge"] = {
236569,
236609,
},
["Shadowy Blades"] = {
236573,
236577,
236591,
236593,
238460,
239422,
241588,
242004,
},
["Demon Soul Detection"] = {
236578,
},
["Void Channeling"] = {
245344,
276941,
287009,
299214,
305531,
310255,
417495,
447099,
1226122,
},
["_JKL - Collect Game Objects"] = {
236621,
},
["Skyjump to Broken Shore"] = {
236624,
},
["Floral Fulmination"] = {
240839,
},
["Treasure Translocation"] = {
236629,
},
["Teleport: Maelstrom"] = {
236635,
},
["Demonified"] = {
236636,
},
["Neutral"] = {
236637,
244531,
},
["Wyrmtongue Transformation"] = {
236638,
},
["Fel Shatter"] = {
236642,
},
["Gold"] = {
236648,
246829,
308005,
415567,
466240,
1216292,
1216293,
},
["Purple"] = {
236649,
291525,
},
["Soul Warp"] = {
236658,
},
["Demonify"] = {
236661,
},
["Polymorph Me"] = {
236664,
},
["Mogu Magic"] = {
236667,
},
["Shoot down a Bat"] = {
236676,
},
["Bare Bones"] = {
236686,
},
["Demon Chains"] = {
236687,
},
["Fragment of Creation Cosmetic Missile"] = {
236690,
},
["Dummy - Interrogate"] = {
236691,
},
["Open Portal 05"] = {
236692,
},
["Cosmetic - Warlock Summon Channeling"] = {
236693,
},
["Call Moontalon"] = {
236694,
},
["Portal Trigger 05"] = {
236695,
},
["Disrupted"] = {
236707,
395751,
},
["Fragment of Obliteration Cosmetic Missile"] = {
236708,
},
["Lunar Barrage"] = {
236726,
},
["Kill Credit: \"The Fox and the Hound, Part 3, Calm the Fox\""] = {
236718,
},
["Opened Power Up"] = {
236721,
},
["Gift of the Emperor"] = {
236722,
},
["Legion Chains"] = {
236727,
},
["Auditing"] = {
236729,
},
["Discovered!"] = {
236733,
},
["Ritual Threat"] = {
236734,
},
["Blade's Edge Arena King VO Cooldown Aura"] = {
236744,
},
["Bare Bones - Bolt"] = {
236749,
},
["Bare Bones - Ground Bolt"] = {
236755,
},
["Credit - Huntsman Questioned"] = {
236764,
},
["Credit - Priestess Questioned"] = {
236765,
},
["Credit - Watcher Questioned"] = {
236767,
},
["Mental Strength"] = {
236771,
},
["Summoning  Rune"] = {
236773,
},
["Silver Hand Knight Blessing of Kings Trigger"] = {
236774,
},
["Transition to Battlefield"] = {
236778,
},
["Cake Explosion 01"] = {
236781,
},
["Cake Explosion 02"] = {
236782,
},
["Meat Explosion 01"] = {
236784,
},
["Meat Explosion 02"] = {
236786,
},
["7.2 Class Hall - Maximillian of Northshire - Aqcuisition - 03 - Force Completion"] = {
236797,
},
["Rip Apart"] = {
236802,
},
["Summon Plague Zombies"] = {
236803,
236805,
},
["No Take Candle!"] = {
236804,
236844,
1291938,
},
["Sargeras Sangria"] = {
236821,
396592,
},
["Steelhoof Shield"] = {
236828,
238039,
},
["Steelhoof Slam"] = {
236829,
236830,
236831,
},
["Path of Eyir"] = {
238465,
},
["Soothing Light"] = {
236846,
},
["Cosmetic Fel Bomb"] = {
236852,
236853,
236865,
},
["Seat 1"] = {
236858,
},
["Sky Jump 01"] = {
236866,
236867,
},
["Sky Jump 02"] = {
236868,
236869,
},
["Sky Jump 03"] = {
236870,
236871,
},
["Sky Jump 04"] = {
236872,
236873,
},
["Klunk"] = {
236886,
236894,
236932,
},
["Summon Scorchlings"] = {
236889,
236891,
236892,
},
["Cosmetic Fel Lightning Channel (Self)"] = {
236902,
},
["Crackling Might"] = {
236907,
236909,
},
["Dribble Up"] = {
236923,
},
["Dribble Down"] = {
236924,
},
["Ball in Play"] = {
236926,
},
["Capture Point 1"] = {
236931,
},
["Slam!"] = {
236945,
419840,
419841,
},
["Chaos Throw"] = {
236947,
},
["Sweeping Spear"] = {
236948,
236972,
238448,
238451,
238453,
378950,
},
["Sinister Fangs"] = {
236952,
},
["Blazing Death"] = {
236966,
},
["Alliance Controlled Territory"] = {
236968,
},
["Capture Point 2"] = {
236976,
},
["Sweeping Spear - Visual"] = {
236990,
},
["Pet Battle Dungeon: Deadmines"] = {
237003,
},
["Mod Scale 90-100%"] = {
237007,
322791,
345408,
372691,
},
["Summon Sparks"] = {
237041,
237042,
237043,
},
["Burning Spit"] = {
237056,
},
["7.2 Broken Shore - Buildings - Mage Tower - Set Tracking Currency to 0"] = {
237065,
},
["Returning"] = {
237066,
273482,
374292,
1287705,
},
["Thunder Shock"] = {
237068,
237069,
},
["Burning Legion Ship"] = {
237072,
},
["Mystic Vitality"] = {
237076,
},
["Sorting Mail"] = {
237081,
261854,
},
["Quit"] = {
237082,
},
["Launch Azsuna DS Scenario"] = {
237126,
},
["Research Available"] = {
237128,
237133,
237387,
237389,
},
["Dissipating"] = {
237134,
307746,
307771,
},
["7.2 Broken Shore - Buildings - Enable Mage Tower Buff for Player"] = {
237135,
},
["General Trigger 19 (Target Self and Summons)"] = {
237136,
},
["Knowledgeable"] = {
237137,
},
["NONE"] = {
237140,
240978,
240983,
240984,
240990,
},
["Bat Frenzy"] = {
237172,
},
["Unstable Fel Explosion"] = {
237173,
237174,
237654,
},
["Risen Scout"] = {
237177,
237185,
},
["Panicked"] = {
333215,
},
["Shy Eyes"] = {
237180,
237181,
},
["Risen Mage"] = {
237184,
},
["Risen Archer"] = {
237186,
},
["Blade Dance: Cosmetic Attacks"] = {
237195,
},
["Illidari Reinforcements: Hearbeat Ping"] = {
237214,
237999,
},
["Spawn with Stun (Until Cancelled) w/ Stun Anim"] = {
237219,
},
["Harvest Crystal"] = {
237240,
237241,
},
["Harvested Crystal"] = {
237242,
},
["Tainted Winds"] = {
237247,
},
["Arcane Boss - Missile"] = {
237269,
},
["Roll the Dice"] = {
237270,
237273,
237274,
237275,
251841,
263629,
1259750,
1304225,
},
["Summon Arcane Boss"] = {
237272,
},
["Pulverizing Cudgel"] = {
237276,
},
["Fire Boss - Missile"] = {
237278,
},
["Dreadsteed Portal"] = {
237280,
},
["Summon Frost Boss"] = {
237281,
},
["Frost Boss - Missile"] = {
237282,
},
["Melee Override [DNT]"] = {
237284,
},
["Hyena Mount White (PH)"] = {
237285,
},
["Reins of the Onyx War Hyena"] = {
288378,
},
["Carrying Loot"] = {
237290,
271613,
},
["Carrying Supplies"] = {
237292,
369548,
369550,
369835,
1239428,
},
["Flicker"] = {
1255530,
1255531,
1255556,
1269039,
},
["Complete Artifact Research (Do not Localize)"] = {
237310,
237311,
237313,
237314,
237315,
237316,
237317,
237318,
237319,
237321,
237322,
237323,
},
["Create Artifact Knowledge Shipment - Hunter (Do Not Localize)"] = {
237329,
},
["Goroth Energize"] = {
237333,
},
["Barrel Ride Achievement Credit"] = {
237348,
},
["Out of Control"] = {
1231030,
},
["Create Artifact Knowledge Shipment - Death Knight (Do Not Localize)"] = {
237358,
},
["Create Artifact Knowledge Shipment - Demon Hunter (Do Not Localize)"] = {
237360,
},
["Create Artifact Knowledge Shipment - Druid (Do Not Localize)"] = {
237361,
},
["Create Artifact Knowledge Shipment - Mage (Do Not Localize)"] = {
237362,
},
["Create Artifact Knowledge Shipment - Monk  (Do Not Localize)"] = {
237363,
},
["Create Artifact Knowledge Shipment - Paladin (Do Not Localize)"] = {
237364,
},
["Create Artifact Knowledge Shipment - Priest (Do Not Localize)"] = {
237365,
},
["Create Artifact Knowledge Shipment - Rogue (Do Not Localize)"] = {
237366,
},
["Create Artifact Knowledge Shipment - Shaman (Do Not Localize)"] = {
237367,
},
["Create Artifact Knowledge Shipment - Warlock (Do Not Localize)"] = {
237368,
},
["Create Artifact Knowledge Shipment - Warrior (Do Not Localize)"] = {
237369,
},
["Complete Artifact Knowledge Shipments - Master (Do Not Localize)"] = {
237374,
},
["Cosmetic Construct Channel"] = {
237378,
},
["Cosmetic Crystal Channel"] = {
237380,
},
["AI Cast - Destroying"] = {
237385,
},
["Cosmetic Ley-Powered Crystal Channel"] = {
237392,
},
["Kirin Tor Sky Ward Aura"] = {
237553,
},
["Mod Scale -25%"] = {
237554,
},
["FX Test - Terrie - EdgeFade Hack"] = {
237555,
},
["Hunter Mount Scenario"] = {
237559,
},
["Blistering Rain"] = {
237566,
237567,
},
["Performing Ritual"] = {
237572,
321072,
321075,
321087,
},
["Fel Burn (Cosmetic)"] = {
237579,
},
["Credit - Bloodbringer Gossip"] = {
237580,
},
["Fel-Touched"] = {
237582,
},
["Fel Blood - Cosmetic"] = {
237586,
},
["Earth Cyclone Visual"] = {
237592,
},
["Searing Rend"] = {
240293,
240294,
245858,
245859,
1253950,
1253953,
1255208,
1255348,
1257701,
1257721,
1257722,
1257736,
1278803,
1278866,
1278878,
},
["Scared Cosmetic"] = {
237597,
},
["Print Threat Per Target Periodic"] = {
237598,
},
["Summon War Eagle"] = {
237603,
},
["Light Ray Sound Bunny"] = {
237604,
},
["Skyhorn Protection"] = {
237606,
},
["Brew Carry"] = {
237608,
},
["Call War Eagle"] = {
237609,
},
["Summon Stormstout Brewer"] = {
237610,
237612,
237614,
},
["Stormstout Brewer"] = {
237611,
237613,
237615,
},
["Ping Passenger"] = {
237617,
303754,
307171,
350753,
366464,
444988,
},
["Ping Brewer 1"] = {
237619,
},
["Ping Brewer 2"] = {
237620,
},
["Ping Brewer 3"] = {
237621,
},
["Teleport to God Queen Scenario [DNT]"] = {
237622,
237664,
241107,
},
["Dummy Ping Defender"] = {
237626,
},
["Cosmetic Fireball"] = {
237639,
},
["Cosmetic Pyroblast"] = {
237640,
},
["Cosmetic Fire Blast"] = {
237641,
},
["Cosmetic Meteor"] = {
237642,
},
["Cosmetic Arcane Blast"] = {
237643,
},
["Cosmetic Arcane Barrage"] = {
237644,
},
["Cosmetic Arcane Missile (Missile)"] = {
237645,
},
["Cosmetic Arcane Missile (Channel)"] = {
237646,
},
["Cosmetic Arcane Orb"] = {
237647,
},
["7.2 Scenario - Azsuna - Fel Fireball Stalker Cosmetic - RZN"] = {
237648,
},
["Cosmetic Frostbolt"] = {
237649,
},
["Cosmetic Ice Lance"] = {
237650,
},
["Cosmetic Flurry"] = {
237651,
},
["Generate Fel Imps Gauntlet"] = {
237653,
},
["Greater Fel Radiation"] = {
237655,
},
["Deadly Fel Radiation"] = {
237656,
},
["resuse"] = {
237659,
},
["Fel Fire Ejector 3-Piece Cosmetic"] = {
237667,
},
["Mage Amalg"] = {
237668,
},
["Bind to the Bones"] = {
237669,
},
["Fel-Fire Ejection"] = {
237672,
},
["Ping Almai - WI"] = {
237682,
},
["Fel-Fire Ejector Controller"] = {
237684,
},
["Holding Thorim's Flame"] = {
237685,
},
["Hold Vertical"] = {
237686,
},
["Fenryr Eating State"] = {
237687,
},
["Gobbo"] = {
237693,
},
["BS World Quest Mode"] = {
237707,
},
["Odyn Beer State"] = {
237709,
},
["Arcane Stun Grenade"] = {
237721,
},
["Ping Almai - Balcony 1"] = {
237719,
},
["Blowback"] = {
267836,
267842,
387793,
},
["Scornful Gaze"] = {
237726,
},
["Dark Wings"] = {
237730,
237759,
237769,
237772,
237833,
239089,
469188,
469189,
469193,
469198,
469202,
469204,
},
["Highmountain's Defense"] = {
237734,
},
["Hotmogu"] = {
237738,
},
["Summon Daumyr Vehicle"] = {
237749,
237885,
},
["Farondis Assist Blue Drakes Conversation"] = {
237750,
237753,
},
["Farondis Orders Extraction Conversation"] = {
237754,
},
["Xeritas Stage 4 Orders Felweaver Conversation"] = {
237756,
},
["Xeritas Stage 5 Taunts Party Conversation"] = {
237757,
},
["Shadow Dissolve In"] = {
237758,
244331,
},
["Swooping Strike"] = {
237762,
237763,
},
["Teleport: Summoning Platform"] = {
237767,
},
["Ping Construct"] = {
237783,
},
["Vantus Rune: Fallen Avatar"] = {
237795,
},
["Vantus Rune: Goroth"] = {
237796,
},
["Vantus Rune: Sisters of the Moon"] = {
237797,
},
["Vantus Rune: Maiden of Vigilance"] = {
237798,
},
["Vantus Rune: Harjatan"] = {
237799,
},
["Vantus Rune: Kil'jaeden"] = {
237800,
},
["Vantus Rune: Mistress Sassz'ine"] = {
237801,
},
["Vantus Rune: The Desolate Host"] = {
237802,
},
["Vantus Rune: Demonic Inquisition"] = {
237803,
},
["Ping Almai - Boss Dead"] = {
237835,
},
["Almai Guardian Removal"] = {
237836,
},
["Vrykul Beer State"] = {
237837,
},
["Fixated on Goldrinn"] = {
237839,
},
["Scenario: The Deadmines"] = {
237840,
},
["Blue Ghost"] = {
237848,
},
["Patrolling"] = {
237851,
},
["Ogre Magi Tower"] = {
237852,
},
["Deck Cannons"] = {
243589,
},
["Wrath Dialog Delay"] = {
237856,
},
["Client Scene: All NPCs Cheer"] = {
237858,
},
["Clear All Shapeshifts, Transforms and Mirror Images, Then Mount"] = {
237859,
},
["Fel Haze"] = {
237872,
},
["Fel Poisoned"] = {
237887,
},
["Scornful Charge"] = {
237891,
238462,
238469,
},
["Shadowcrash"] = {
237892,
237893,
237894,
237895,
237901,
237902,
},
["Calmed Spirit"] = {
237897,
},
["Daumyr's Wrath"] = {
237898,
237899,
237905,
237906,
},
["Corruption Shield"] = {
237907,
},
["Runic Detonation"] = {
239021,
},
["Start Channeling"] = {
237909,
},
["\"We Ride!\" Complete Dummy"] = {
237916,
},
["Pursuing"] = {
237938,
},
["Client Scene: All NPCs Cheer IGC"] = {
237944,
},
["Blood of the Father"] = {
237945,
},
["Berserker's Rage"] = {
237947,
1236727,
1236728,
1241723,
},
["Ancestral Knowledge"] = {
237949,
},
["Drogbar Idol"] = {
237951,
237953,
237954,
},
["Fall Damage Reduction"] = {
237956,
274236,
},
["Steelhoof Ancestor"] = {
237974,
237976,
237992,
238022,
238023,
238025,
},
["Rare Reinforcements"] = {
237993,
},
["Substandard Sapper"] = {
237995,
},
["Weak Sap"] = {
237997,
},
["Spirit Visual State"] = {
238002,
238663,
},
["Vehicle Dummy 1"] = {
238007,
},
["Vehicle Dummy 2"] = {
238008,
},
["Minerva Ride Daumyr Bombing Run"] = {
238009,
},
["Summon Rivermane Shaman"] = {
238013,
},
["Orb of Valor"] = {
238014,
238017,
238019,
238020,
243584,
},
["Warn Players of Force Nova"] = {
238016,
},
["Skyhorn Eagles Standing By"] = {
238034,
},
["Mor'zul Channeling"] = {
238036,
},
["Carrion Feast"] = {
238042,
},
["Runefrost"] = {
238043,
},
["Lash of Shadows"] = {
238044,
},
["Wide Eyes"] = {
238045,
},
["Lingering Ordeal"] = {
238046,
},
["Light of the Evening Star"] = {
238047,
},
["Thrashing Claws"] = {
238048,
},
["Scintillating Moonlight"] = {
238049,
},
["Eternal Restoration"] = {
238050,
},
["Slithering Serpents"] = {
238051,
},
["Unerring Arrows"] = {
238052,
},
["Jaws of the Mongoose"] = {
238053,
},
["Aegwynn's Intensity"] = {
238054,
},
["Pre-Ignited"] = {
238055,
},
["Obsidian Lance"] = {
238056,
},
["Draught of Darkness"] = {
238057,
},
["Tendrils of Revival"] = {
238058,
},
["Split Personality"] = {
238059,
316528,
316529,
316536,
316600,
},
["Tyr's Munificence"] = {
238060,
},
["Holy Aegis"] = {
238061,
385515,
},
["Righteous Verdict"] = {
238062,
238996,
267610,
},
["Lenience"] = {
238063,
},
["Caress of the Naaru"] = {
238064,
},
["Fiending Dark"] = {
238065,
},
["Strangler"] = {
238066,
},
["Sabermetrics"] = {
238067,
},
["Weak Point"] = {
238068,
},
["Elemental Destabilization"] = {
238069,
},
["Crashing Hammer"] = {
238070,
},
["Tidewalker"] = {
238071,
},
["Winnowing"] = {
238072,
},
["Left Hand of Darkness"] = {
238073,
238998,
},
["Storm of Swords"] = {
238075,
261581,
261583,
385512,
388903,
439601,
},
["Pulse of Battle"] = {
238076,
},
["Bastion of the Aspects"] = {
238077,
},
["Runic Chills"] = {
238079,
},
["Death's Harbinger"] = {
238080,
},
["Erupting Souls"] = {
238082,
243160,
},
["Wax and Wane"] = {
238083,
239952,
},
["Fury of Ashamane"] = {
238084,
240670,
},
["Fleshknitting"] = {
238085,
},
["Joy of Spring"] = {
238086,
240484,
},
["Thunderslash"] = {
238087,
},
["Feet of Wind"] = {
238088,
240777,
},
["Talon Bond"] = {
238089,
},
["Aluneth's Avarice"] = {
238090,
},
["Warmth of the Phoenix"] = {
238091,
240671,
},
["Freezing Rain"] = {
238092,
240555,
373131,
389604,
389620,
389637,
389966,
389971,
390180,
390186,
390191,
390205,
394074,
395191,
},
["Stave Off"] = {
238093,
},
["Effusive Mists"] = {
238094,
},
["Master of Combinations"] = {
238095,
240672,
},
["Defender of Truth"] = {
238097,
240059,
},
["Blessing of the Ashbringer"] = {
238098,
},
["Tyranny of Pain"] = {
238099,
},
["Angel's Mercy"] = {
238100,
},
["Dense Concoction"] = {
238102,
240523,
},
["Dreadblade's Vigor"] = {
238103,
},
["Swelling Maelstrom"] = {
238105,
381707,
},
["Winds of Change"] = {
238106,
},
["Sinister Seeds"] = {
238108,
},
["Jaws of Shadow"] = {
238109,
},
["Soul of the Slaughter"] = {
238111,
240432,
},
["Oathblood"] = {
238112,
},
["Gleaming Scales"] = {
238113,
},
["Souldrinker"] = {
238114,
240558,
},
["Thronebreaker"] = {
238115,
},
["Black Claws"] = {
238116,
},
["Chaotic Onslaught"] = {
238117,
},
["Flaming Soul"] = {
238118,
},
["Circadian Invocation"] = {
238119,
},
["Bloodletter's Frailty"] = {
238120,
},
["Pawsitive Outlook"] = {
238121,
},
["Deep Rooted"] = {
238122,
},
["Cobra Commander"] = {
238123,
243042,
},
["Cyclonic Burst"] = {
238124,
},
["Echoes of Ohn'ara"] = {
238125,
},
["Time and Space"] = {
238126,
},
["Glacial Eruption"] = {
238128,
},
["Quick Sip"] = {
238129,
383764,
388505,
},
["Whispers of Shaohao"] = {
238130,
},
["Sacred Dawn"] = {
238132,
243174,
},
["Blessed Stalwart"] = {
238133,
242869,
},
["Judge Unworthy"] = {
238134,
},
["Eternal Barrier"] = {
238135,
},
["Cosmic Ripple"] = {
238136,
},
["Lash of Insanity"] = {
238137,
},
["Sinister Circulation"] = {
238138,
},
["Loaded Dice"] = {
238139,
240837,
256170,
256171,
1216708,
},
["Seismic Storm"] = {
238141,
},
["Lashing Flames"] = {
238142,
},
["Deep Waters"] = {
238143,
295530,
295531,
295570,
1284945,
1284952,
},
["Thal'kiel's Ascendance"] = {
238145,
},
["Flame Rift"] = {
238146,
242983,
243045,
423874,
423884,
1280875,
},
["Executioner's Precision"] = {
238147,
242188,
262128,
272867,
272870,
386633,
386634,
},
["Death and Glory"] = {
238148,
},
["Neltharion's Thunder"] = {
238149,
},
["Create Item"] = {
238215,
238216,
238217,
238225,
238226,
238233,
238235,
238240,
238241,
238278,
238280,
238290,
238291,
238293,
238294,
238295,
238436,
239910,
305183,
306454,
},
["Pylon Beam"] = {
238244,
238335,
240630,
},
["Wild Thrash"] = {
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
["Gripping Chain"] = {
238253,
},
["Difficult Terrain"] = {
369336,
369337,
},
["Summon Docile Highborne Spirit"] = {
238301,
},
["Mod Scale 100%"] = {
238309,
362346,
},
["Summon Lucrative Node"] = {
238314,
238404,
},
["Highborne Transform"] = {
238317,
},
["Whirlstorm"] = {
238319,
},
["Pet Battle Dungeon: Gnomeregan"] = {
238324,
285637,
286154,
},
["White Banish State - No Sound"] = {
238325,
},
["Clean Up"] = {
238407,
290622,
290708,
291565,
334976,
344584,
344585,
344667,
363040,
418032,
1250159,
},
["Summon Disturbed Highborne Spirit"] = {
238409,
238411,
238412,
238414,
},
["Player Cover Aura"] = {
238413,
},
["Summon Mass Grave"] = {
238415,
},
["Summon Journal"] = {
238421,
},
["Tribes of Highmountain"] = {
238423,
},
["Player Cover Aura - Heal Ping"] = {
238425,
281997,
},
["Call Up"] = {
238427,
},
["Cinematics Test Lighting"] = {
238433,
},
["Mega Kick"] = {
238437,
},
["Player Cover Aura - Resurrect Ping"] = {
238438,
},
["Summon Succubi"] = {
238439,
238440,
238441,
},
["Give Antidote"] = {
238444,
},
["Summon Reanimated Pit Lord"] = {
238447,
},
["Summon Pit Lord Skull"] = {
238456,
},
["Summon Horn"] = {
238457,
},
["Soul Residue"] = {
238459,
},
["Rune of Valor"] = {
238466,
},
["Light of the Dreamweaver"] = {
238467,
},
["AK"] = {
238474,
},
["Wondrous Library"] = {
238477,
238479,
243488,
243489,
243490,
243491,
243492,
243493,
243600,
243601,
243602,
243603,
243606,
243607,
243608,
243823,
},
["Into the Shadowlands"] = {
238478,
},
["Summon Felsteed"] = {
238481,
},
["Intro Complete"] = {
238491,
},
["Summon Demonic Nodes"] = {
238494,
238495,
238496,
},
["Sigil of the Dusk Lily"] = {
238497,
238507,
238508,
},
["Arcane Dissolve Out"] = {
238504,
255976,
256395,
256543,
},
["Resistance Dissolve In"] = {
238506,
},
["Throw Wyrmtongue Crate"] = {
238520,
238522,
},
["Mark of the Resistance"] = {
238521,
},
["Travel to Felwing Ledge"] = {
238529,
},
["Warping"] = {
238532,
},
["Absorbing Elune's Power"] = {
238533,
},
["Launch Highmountain DS Scenario"] = {
238536,
},
["Warm Up Shine of Aviana Scenario"] = {
238539,
},
["Demon Possession"] = {
238540,
238647,
284011,
291799,
},
["Ancient Manashards"] = {
238541,
238542,
},
["Burrowed Worm Fixate"] = {
238544,
},
["Blanche Spirit Spawn-out"] = {
238545,
},
["Steal Felsteed"] = {
238547,
},
["Artifact Research Note Looted"] = {
238548,
},
["Begin Phase 2"] = {
238549,
},
["Summon Intro War Eagle"] = {
238554,
},
["[DNT] Activate Hidden Artifact Forge"] = {
238556,
},
["Conversation - Part I"] = {
238557,
},
["Ringed Neck"] = {
238561,
},
["Guardian RP Aura"] = {
238564,
},
["Bat Handler - Chain Wild Felwing"] = {
238567,
},
["Azeroth's Warning Scenario Launch"] = {
238571,
},
["Teleport to Marshlands"] = {
238581,
},
["Mindwrack"] = {
316711,
316713,
},
["Hateful Smash"] = {
238586,
253613,
},
["Ripper Blade"] = {
238594,
253610,
},
["Gyrocopter Taxi"] = {
238596,
},
["Leap 01"] = {
238597,
238638,
268820,
},
["Leap 02"] = {
238599,
},
["Heartbeat Slow"] = {
238600,
},
["Grappled"] = {
238603,
},
["Vethir Greeting"] = {
238604,
},
["Final Kill Credit"] = {
238608,
},
["Mount Wild Felwing - Safe"] = {
238609,
},
["Scenario Complete Credit"] = {
238610,
},
["Travel to the Fel Hammer"] = {
238611,
},
["First Kill Credit"] = {
238612,
},
["Second Kill Credit"] = {
238613,
},
["Periodic Bleed"] = {
238614,
238615,
},
["Greet Wolfhawk"] = {
238625,
},
["Doug Test - new Spell"] = {
238631,
},
["Revel The Night Away"] = {
238633,
238635,
},
["Cosmetic Drogbar Fist Blocker"] = {
238634,
},
["Cosmetic Nature Cast (Instant)"] = {
238636,
},
["Ping Ryanna"] = {
238644,
},
["Wild Bellow"] = {
238657,
241758,
},
["Wild Swipe"] = {
238660,
401366,
},
["Wild Spawn"] = {
238664,
238665,
238670,
238671,
},
["Escape from Tugar"] = {
238667,
},
["Fel Arcane Beam (Cosmetic)"] = {
238672,
},
["Wild Winds"] = {
238676,
238680,
241755,
357896,
357903,
357907,
357908,
385748,
428907,
},
["Update"] = {
238683,
243478,
431791,
},
["Final Battle"] = {
238684,
},
["Spear of Vengeance"] = {
238690,
},
["Planting Explosive"] = {
238699,
},
["Thisalee is Near"] = {
238702,
239119,
239202,
},
["Transform Burrowed Worm"] = {
238703,
},
["Dusty Pockets"] = {
238986,
},
["Players In Instance Check"] = {
238987,
346150,
},
["Untameable"] = {
238989,
},
["Barbed Thorns"] = {
238990,
},
["Vrykul Rage"] = {
238992,
},
["Death FX"] = {
238993,
288542,
288556,
},
["Priest Hover Test"] = {
238997,
},
["Arcane Biology"] = {
239000,
243307,
},
["Corporeal"] = {
239002,
464371,
},
["Dissonance"] = {
239014,
239015,
288572,
312855,
409126,
},
["Summon Captive Tauren's War Eagle"] = {
239009,
},
["8.0 Prototype - Despawn Ecology Controller"] = {
239011,
},
["RShwayder Test 01"] = {
239012,
},
["Lightforged Warframe"] = {
250830,
251486,
251487,
254808,
},
["Soul Pallor"] = {
239016,
239978,
},
["Destroy Legion Ship"] = {
239017,
241543,
241682,
},
["Guardian Cosmetics"] = {
239018,
},
["Ping Thisalee - Questgiver"] = {
239019,
239127,
},
["Spear in Back"] = {
239020,
},
["Look Out"] = {
239023,
},
["Illidan Cosmetic Combat"] = {
239024,
243271,
},
["Concordance of the Legionfall"] = {
239042,
242583,
242584,
242586,
243096,
},
["Offering to Aviana placed"] = {
239044,
},
["Lasan Stage 0 Intro Conversation"] = {
239045,
},
["Mayla Stage 2 Assistant Request Conversation"] = {
239046,
},
["Aura: Ready for Portal"] = {
239051,
},
["Spider Call"] = {
239052,
239053,
},
["Stomp - Credit"] = {
239055,
},
["Fel Skein"] = {
239056,
363299,
363301,
},
["Doom Guard LT Ambush Convo"] = {
239059,
},
["Fel Haze Not Visible"] = {
239060,
},
["\"Lone Wolf\" Accepted"] = {
239061,
},
["Lasan & Mayla Stage 5 Escort Conversation"] = {
239066,
},
["Fragment Burst"] = {
239068,
},
["Lasan, Mayla & Commander Stage 9 Eliminate Conversation"] = {
239073,
},
["Kill Credit: Spotter Location"] = {
239087,
},
["Giant Hat"] = {
239090,
},
["Lasan & Mayla Stage 6 Review Orders Conversation"] = {
239091,
},
["_JKL - Async"] = {
239092,
},
["Spontaneous Creation Spawn"] = {
239105,
},
["Kill Demon Boss"] = {
239108,
},
["Spontaneous Obliteration Spawn"] = {
239111,
},
["Highmountain Assault - Conversation"] = {
239115,
},
["Lasan Stage 10 Escape Conversation"] = {
239116,
},
["Treasure Hunting Tracking Quest"] = {
239121,
},
["_JKL - Async Test"] = {
239122,
},
["Portal Callout"] = {
239123,
},
["Conversation - Arax'ath TH"] = {
239124,
},
["Return Trigger"] = {
239125,
},
["Goldrinn Callout"] = {
239126,
},
["Travel to Skywall"] = {
239128,
},
["_JKL - Async Setup"] = {
239133,
},
["Lasan Stage 6 Leaves Conversation"] = {
239134,
},
["Tormented Eruption"] = {
239136,
},
["Felessence"] = {
239137,
},
["Felessence Upgrade"] = {
239138,
},
["Thisalee Return to Shrine"] = {
239148,
239241,
},
["Spontaneous Fragmentation"] = {
239159,
},
["Fel Dissolve Out"] = {
239160,
254220,
257307,
1242968,
},
["Choose Book"] = {
239165,
},
["\"Nature's Advance\" Accepted"] = {
239170,
},
["Molten Fel"] = {
240363,
241556,
250907,
},
["Apply Moonglade Combat Phase"] = {
239174,
},
["Extracting"] = {
251866,
301058,
311512,
311513,
363865,
385032,
400315,
400841,
412603,
412604,
435110,
1219044,
1219046,
},
["Cosmetic Fire Patch Visual"] = {
239182,
},
["Repairing"] = {
258877,
272322,
272811,
272813,
279604,
286562,
293702,
313599,
314204,
317723,
320080,
323768,
336034,
338876,
338878,
338879,
338880,
338881,
338882,
338883,
338884,
338885,
338886,
338887,
359362,
392129,
398284,
407181,
412192,
412197,
412228,
412563,
412564,
429256,
445817,
450541,
472378,
1226292,
1268929,
1271768,
},
["Oiling"] = {
468258,
},
["Lingering Darkness"] = {
457056,
457273,
},
["Fel Combustion"] = {
239213,
},
["Blinding Glare"] = {
239232,
},
["Thunderaan's Protection"] = {
239222,
},
["Create Shipment - Troop - Warrior - Strike Force"] = {
239228,
},
["Build Troop - Warrior - Strike Force"] = {
239229,
},
["Fly to Safety"] = {
239231,
},
["Focused Destruction"] = {
239236,
239237,
},
["Cosmetic Whirlwind"] = {
239239,
},
["Platform Jump - East > North"] = {
239240,
},
["Platform Jump - North > East"] = {
239252,
},
["Flaming Orb"] = {
250746,
250754,
250760,
},
["Platform Jump - East > South"] = {
239257,
},
["Platform Jump - North > West"] = {
239258,
},
["Platform Jump - West > North"] = {
239259,
},
["Platform Jump - West > South"] = {
239260,
},
["Platform Jump - South > West"] = {
239261,
},
["Platform Jump - South > East"] = {
239262,
},
["Platform Jump - Land Cosmetic"] = {
239263,
},
["Venom Storm"] = {
239265,
239269,
1309418,
},
["Aquaclease"] = {
239270,
298290,
310557,
1328463,
},
["Create Shipment - Troop - Death Knight - Ebon Knight Frostreavers"] = {
239273,
},
["Build Troop - Death Knight - Ebon Knight Frostreavers"] = {
239274,
},
["Dread Felfire"] = {
239275,
},
["Viscous Webs"] = {
239278,
239281,
},
["Throw Globule"] = {
239284,
},
["Kill Credit: Fire"] = {
239289,
},
["Karla Transform"] = {
239299,
},
["Return to Aquaclease"] = {
239300,
298308,
},
["Teleport: Akazamzarak's Hat"] = {
239303,
},
["\"Grovebound\" Accepted"] = {
239311,
},
["Create Shipment - Troop - Demon Hunter - Shivarra"] = {
239312,
},
["Build Troop - Demon Hunter - Shivarra"] = {
239313,
},
["Create Shipment - Troop - Druid - Dreamgrove Wardens"] = {
239318,
},
["Build Troop - Druid - Dreamgrove Wardens"] = {
239319,
},
["Create Shipment - Troop - Hunter - Nightborne Hunters"] = {
239321,
},
["Build Troop - Hunter - Nightborne Hunters"] = {
239322,
},
["Create Shipment - Troop - Monk - Masters of Serentiy"] = {
239324,
},
["Build Troop - Monk - Masters of Serenity"] = {
239325,
},
["Helya's Horn Soul Funnel"] = {
239328,
},
["Filter Fel"] = {
239331,
},
["Cleansing Presence"] = {
239336,
},
["Summon Champion"] = {
239341,
239346,
},
["Summon Daglop"] = {
239342,
},
["Infazzar Escaped"] = {
239345,
},
["Curious Fel Energy"] = {
239351,
},
["Gambler Intro Conversation"] = {
239355,
},
["Champion Chow"] = {
239356,
},
["Aberrant Light Cosmetic"] = {
239359,
},
["Aberrance Pop Cover"] = {
239360,
},
["Aberrant Fel Cosmetic"] = {
239361,
},
["Delicious Bufferfish"] = {
239369,
239388,
239393,
239403,
},
["Swift Spectral Hippogryph"] = {
239363,
},
["Create Shipment - Troop - Paladin  - Silver Hand Crusaders"] = {
239365,
},
["Build Troop - Paladin - Silver Hand Crusaders"] = {
239366,
},
["Create Shipment - Troop - Priest - Hooded Priests"] = {
239367,
},
["Build Troop - Priest - Hooded Priests"] = {
239368,
},
["Create Shipment - Troop - Rogue - Ravenholdt Assassins"] = {
239370,
},
["Build Troop - Rogue - Ravenholdt Assassins"] = {
239371,
},
["Cast Shadow Elune Spell"] = {
239372,
},
["Create Shipment - Troop - Shaman - Earthen Ring Protectors"] = {
239373,
},
["Build Troop - Shaman - Earthen Ring Protectors"] = {
239374,
},
["Build Troop - Warlock - Felguard Demons"] = {
239377,
},
["Bound by the Ancient Shard"] = {
239380,
239437,
},
["Drop Bucket"] = {
239389,
239410,
},
["Ancient Shard of Binding"] = {
239390,
},
["20% Buff"] = {
239395,
},
["10% Mitigation Buff"] = {
239396,
},
["Warm Up You Can't Take the Sky from Me Scenario"] = {
239400,
},
["Stinging Vortex"] = {
239406,
240919,
240920,
242482,
},
["Healing Swell"] = {
239404,
239455,
239456,
},
["Celumbra, the Night's Dichotomy"] = {
239412,
},
["The Sentinel's Eternal Refuge"] = {
239413,
241846,
},
["Vigilance Perch"] = {
239414,
242066,
},
["Rethu's Incessant Courage"] = {
239415,
242597,
242599,
242601,
},
["Thunderaan Kill Credit"] = {
239416,
},
["Black Winds"] = {
242002,
242008,
},
["Finale Events"] = {
239421,
},
["Dread Shark"] = {
239423,
239424,
239430,
239434,
239435,
239436,
},
["Obliterating Smash"] = {
251921,
},
["Cosmetic - Giant Demonic Circle"] = {
239440,
},
["Archerus Portal"] = {
239443,
239445,
},
["Portal Sound"] = {
239449,
},
["Tempest of Frost"] = {
239450,
},
["Soothing Winds"] = {
239457,
261525,
},
["Destroy Bucket"] = {
239463,
},
["Hide Player Scene"] = {
239464,
278009,
285779,
291516,
},
["Inexplicable Feeling"] = {
239465,
},
["Sandstorm Cyclone - Random"] = {
239467,
},
["Rohash Kill Credit"] = {
239472,
},
["Nezir Kill Credit"] = {
239478,
},
["Anshal Kill Credit"] = {
239479,
},
["Iceburg Scene"] = {
239480,
},
["Icy Spectral"] = {
239481,
},
["Camera Grab"] = {
239483,
},
["Illidan Spawns"] = {
239484,
},
["Illidan Leaves"] = {
239485,
},
["Wolf  Eating"] = {
239490,
},
["Scenario Quest Available"] = {
239493,
},
["Lethecus Kill Credit"] = {
239516,
},
["Reaction Aura"] = {
239517,
240207,
},
["Bronze Dragon Conversation"] = {
239518,
},
["Send Event - Distressed NPC"] = {
239521,
},
["General Trigger 1 to Jarod"] = {
239542,
},
["Controlled Chaos Visual"] = {
239551,
239552,
239553,
},
["Red Dragon Conversation 2"] = {
239555,
},
["Death Knight Mount Scenario 1"] = {
239557,
},
["Death Knight Mount Scenario 1 Exit"] = {
239571,
},
["Met Up With Thisalee"] = {
239572,
},
["Blocker"] = {
239578,
243910,
253348,
274298,
276735,
280183,
280261,
406824,
465786,
465788,
465794,
1217192,
1217196,
1217197,
1218099,
1218100,
1218101,
1271771,
1271774,
1272150,
1272151,
1286085,
1293179,
1308090,
},
["Conversation - Broken Shore 1"] = {
239585,
},
["Conversation - Broken Shore 2"] = {
239588,
},
["Conversation - Broken Shore 3"] = {
239593,
},
["Conversation - Broken Shore 4"] = {
239594,
},
["Legion 7.2 Patch Quest Launch"] = {
239624,
},
["Conversation - Broken Shore 5"] = {
239626,
},
["Conversation - Broken Shore 6"] = {
239627,
},
["Conversation - Broken Shore 7"] = {
239628,
},
["Conversation - Broken Shore 8"] = {
239629,
},
["Conversation - Broken Shore 9"] = {
239630,
},
["Redeemed Essence"] = {
239638,
},
["Bosses - Energy Regen"] = {
239643,
},
["Fel Treasures"] = {
239645,
},
["Epic Hunter"] = {
239647,
},
["Forces of the Order"] = {
239648,
},
["Ley Strike"] = {
239654,
239655,
},
["Mephistroth Defeated"] = {
239658,
},
["Send Demonology Warlock Mephistroth Defeated Event"] = {
239659,
},
["Summon Grimtotem"] = {
239662,
239664,
239678,
239679,
239680,
},
["Soul Detonation"] = {
256899,
},
["Call of the Pack"] = {
239669,
239671,
},
["Wisp Explosion"] = {
239672,
},
["Something's Fishy"] = {
239673,
},
["Intensification"] = {
239676,
239695,
239696,
239698,
239699,
239700,
239701,
239702,
239703,
239704,
239705,
239706,
239707,
239708,
239709,
239710,
239711,
239712,
239713,
239714,
239715,
239716,
239719,
239720,
239722,
239723,
239724,
239725,
239726,
239727,
239728,
239729,
239730,
239731,
239732,
239733,
},
["Gambler Flavor Conversation"] = {
239682,
239683,
239684,
239685,
239686,
},
["Throw Bag"] = {
239690,
},
["Legion Encampment Infiltrated"] = {
239691,
239692,
},
["Life Funnel"] = {
239768,
239771,
},
["Soul Wrap"] = {
239697,
},
["Dark Mark"] = {
239824,
239825,
239828,
},
["Kil'jaeden Defeated"] = {
239747,
239763,
},
["Send Demonology - Kil'jaeden Defeated Event"] = {
239748,
},
["Surging Fel"] = {
239754,
239755,
239788,
239789,
239791,
239792,
239793,
239794,
249969,
},
["Axe React"] = {
239758,
},
["Send Blood DK - Kil'jaeden Defeated Event"] = {
239764,
},
["Purple Qiraji War Tank"] = {
239769,
},
["Black Qiraji War Tank"] = {
239770,
},
["Kvaldir Seamender"] = {
239777,
},
["Don't Cast Life Funnel"] = {
239779,
},
["Great Swipe"] = {
239782,
},
["Trash Add - Summon Cosmetic"] = {
239784,
},
["Unholy Animation"] = {
239786,
},
["Zephyrs of Rejuvenation"] = {
239787,
},
["Unstable Bonerot"] = {
239790,
},
["Cosmetic - Bird in Mouth"] = {
239799,
},
["Orbcaster Channel"] = {
239800,
},
["Altar Ping"] = {
239805,
},
["Dispelled"] = {
239809,
},
["Death Knight Mount Scenario 2"] = {
239820,
},
["Tattered Felbat Wings"] = {
245779,
246465,
},
["Hittin' Ya!"] = {
239827,
239830,
},
["Outro  Conversation"] = {
239842,
},
["Intro"] = {
239847,
1226841,
1281808,
1281978,
},
["Cancel Healing Swell"] = {
239881,
},
["Blessing of Thunderaan"] = {
239882,
},
["Fel and Frost Beam"] = {
239883,
},
["Fel and Air Beam"] = {
239892,
},
["Fel and Fire Beam"] = {
239893,
},
["Hozen Vaulting"] = {
239897,
},
["Infernal Aura"] = {
239898,
},
["Booster Brew"] = {
239899,
},
["Feral Undead Summon"] = {
239900,
239901,
},
["Intro Beam"] = {
239903,
239904,
},
["Hozen Vaulting Staff"] = {
242065,
},
["Dripping Blade"] = {
239907,
239915,
},
["Glacier Skybox"] = {
239911,
},
["Cutscene"] = {
239912,
260706,
260707,
261031,
265351,
315716,
316231,
},
["Central Stalker Aura"] = {
239913,
239914,
},
["Hidden Wyrmtongue Cache Looted"] = {
239916,
},
["Fel Containment Protocol"] = {
239917,
239925,
239985,
239986,
},
["7.2 Broken Shore - Buildings - Mage Tower - Unlock Kill Credit"] = {
239922,
},
["Cancel Drenched Aura"] = {
239926,
},
["Cancel Intro Aura (Right)"] = {
239929,
},
["Felclaws"] = {
239931,
239932,
245509,
},
["Ancient Shrine"] = {
239933,
},
["Ancient Fortitude"] = {
239934,
},
["Ancient Wisdom"] = {
239936,
},
["Ancient Winds"] = {
239937,
},
["Cancel Intro Aura (Left)"] = {
239938,
},
["Burrowed Worm Chase Timer"] = {
239942,
},
["PvP Rune Random Visual"] = {
239945,
242756,
},
["Play Scene - Mage Tower Unlocked"] = {
239949,
},
["7.2 Broken Shore - Buildings - Mage Tower - Unlock Kill Credit and Cinematic"] = {
239955,
},
["Play Scene - Command Center Unlocked"] = {
239956,
},
["Thunderaan's Cyclone"] = {
239957,
242401,
242402,
242403,
242404,
242405,
242406,
242407,
},
["Cosmetic Cyclone"] = {
239958,
},
["Moontalon Dissolve In"] = {
239960,
},
["7.2 Broken Shore - Buildings - Nether Disruptor - Unlock Kill Credit and Play Scene"] = {
239961,
},
["Play Scene - Nether Disruptor Unlocked"] = {
239962,
},
["War Effort"] = {
239966,
},
["Seal Your Fate"] = {
239967,
},
["Fate Smiles Upon You"] = {
239968,
},
["Netherstorm"] = {
239969,
258515,
258583,
},
["Teleport To Deliverance Point"] = {
239973,
244591,
},
["Draconic Secrets Accept Conversation"] = {
239979,
},
["All Dragons Done Conversation"] = {
239980,
},
["DEBUG - Output PvP Template"] = {
239984,
},
["Codex Read  Kill Credit"] = {
239987,
},
["Call Frost Wyrm"] = {
239989,
},
["Summon Rideable Aleifir"] = {
239994,
},
["Summon Rideable Hrafsir"] = {
239996,
},
["Summon Rideable Erilar"] = {
239997,
},
["Mystic Rune"] = {
239998,
},
["Codex Read Conversation"] = {
239999,
},
["Teleport Back to Order Hall - Shaman"] = {
240001,
},
["Cosmetic Fire Orb State"] = {
240002,
},
["Ride Stage 2 Bombing Drake"] = {
240003,
},
["pattymack - Test - Hunter - Cobra Shot"] = {
240007,
},
["Felbat Pup Fear"] = {
240008,
},
["Banishing"] = {
240010,
},
["Xeritas Shield"] = {
240016,
},
["7.2 Broken Shore - Buildings - Activation Buff - Manager"] = {
240022,
},
["Summon Magatha"] = {
240023,
},
["AI Test - Nearby Unit Tracker"] = {
240025,
},
["Bug - Area Trigger Server Crash"] = {
240026,
},
["Throw Boulder- Damage"] = {
240027,
},
["Frightened"] = {
240028,
294404,
410289,
1256201,
},
["Magatha is Near"] = {
240030,
},
["Play Scene - Azsuna  Legion Ship"] = {
240031,
},
["7.2 PVP Weekly Quest - Bonus Roll Loot - Arena (2v2)"] = {
240041,
},
["7.2 PVP Weekly Quest - Bonus Roll Prompt - Arena (2v2)"] = {
240042,
},
["Ley Current"] = {
240043,
},
["Cosmetic Bone Shield"] = {
240046,
},
["7.2 PVP Weekly Quest - Bonus Roll Loot - Arena (3v3)"] = {
240047,
},
["7.2 PVP Weekly Quest - Bonus Roll Prompt - Arena (3v3)"] = {
240048,
},
["7.2 PVP Weekly Quest - Bonus Roll Loot - Arena (10v10)"] = {
240051,
},
["7.2 PVP Weekly Quest - Bonus Roll Prompt - Arena (10v10)"] = {
240052,
},
["Turn Gold Light On"] = {
240055,
},
["Shadow Crash Lockout"] = {
240067,
},
["Trigger Self and Summons 1"] = {
240068,
365884,
},
["Trigger Self and Summons 2"] = {
240069,
},
["Trigger Self and Summons 3"] = {
240070,
},
["The Reputable"] = {
240072,
},
["Careful Shot"] = {
240075,
},
["Trigger Self and Summons 4"] = {
240076,
},
["Trigger Self and Summons 5"] = {
240077,
397504,
},
["Trigger Self and Summons 6"] = {
240078,
391578,
},
["Trigger Self and Summons 7"] = {
240079,
},
["PattyMack - Test - Shoot"] = {
240080,
},
["Trigger Self and Summons 8"] = {
240082,
},
["Use Queen's Grace Loom"] = {
240092,
},
["The Doomstone"] = {
240093,
240142,
},
["Create Starweave and Shadowcloth"] = {
241430,
},
["Chaos Visions"] = {
240104,
},
["Play Scene - Highmountain Legion Ship"] = {
240118,
},
["Throw Fel Bomb"] = {
240119,
},
["Dismiss Champion"] = {
240122,
},
["Antaen Reaction"] = {
240124,
},
["Follower Join Party"] = {
240128,
},
["Shadow Brand"] = {
297054,
319305,
},
["Dust"] = {
240139,
240140,
240141,
246032,
},
["Magni Conversation"] = {
240143,
240289,
240291,
240292,
240557,
243522,
},
["Trigger Self and Summons 9"] = {
240145,
},
["Magni Communication Crystal"] = {
240146,
},
["Tuning"] = {
240153,
240178,
240179,
361481,
362281,
362284,
362285,
362289,
448976,
},
["Seamless Transfer to Broken Shore Scenario"] = {
240161,
240189,
243582,
},
["Warm Up Transfer to Broken Shore Scenario"] = {
240162,
},
["Mending Wounds"] = {
325222,
},
["Trigger Self and Summons 10"] = {
240174,
},
["Black Out"] = {
240183,
},
["Doomstone Overload"] = {
240185,
},
["Trigger Self and Summons 11"] = {
240187,
},
["Elune's Grace"] = {
240192,
241002,
},
["Summon Felbound Spirit"] = {
240201,
},
["Ride Daumyr"] = {
240211,
},
["Squelch Fel Reaver Warning Sound"] = {
240214,
},
["Loa Visual - Gold"] = {
240215,
},
["Something's Fishy (HIDDEN)"] = {
240223,
},
["Use Hrul's Dwelling"] = {
240234,
},
["Play Scene: Village Intro"] = {
240239,
},
["Transform: Red Dragon"] = {
240244,
},
["Aegwynn's Ward Visual"] = {
240255,
249136,
249161,
},
["Sanctum Infiltrated Conversation"] = {
240260,
},
["Cosmetic Water Entrance"] = {
240261,
},
["Iceburg Scene Kill Credit"] = {
240267,
},
["Carry Dead"] = {
240286,
},
["Kill Credit - Ancient Pylon"] = {
240287,
250216,
},
["Capture Owl Response"] = {
240290,
},
["Stormheim 03 - Update"] = {
240296,
},
["Diminishing Soul"] = {
240317,
240324,
240325,
240326,
240348,
240356,
240358,
240359,
240365,
},
["Dragon Massacre"] = {
240318,
},
["Ensemble: Battleplate of the Silver Hand"] = {
240328,
},
["Titanic Anomaly Spawn"] = {
240330,
240351,
},
["General Trigger 4 to Self"] = {
240334,
},
["Kill all Naga Brute Adds"] = {
240336,
},
["General Trigger 5 to Self"] = {
240338,
},
["Starter Area Trigger"] = {
240341,
},
["Lower Area Trigger"] = {
240342,
},
["Ping Mythic Eggs Controller"] = {
240343,
},
["Upper Area Trigger"] = {
240344,
},
["Hatch Red Mythic Egg"] = {
240345,
},
["Fly Away"] = {
240346,
242654,
347576,
420197,
},
["Warn Players of Hatching Eggs"] = {
240347,
},
["Kill Credit - Shield Power Crystal"] = {
240355,
},
["Hatch Mythic Red Murloc Tadpole"] = {
240360,
},
["Spawn Crab"] = {
240362,
},
["Protect The Young"] = {
240369,
240370,
},
["Kill Legionfall Cosmetic"] = {
240371,
240373,
},
["Give Holy Water"] = {
240372,
},
["Distressing Vision Spawn"] = {
240374,
},
["Coalescing Nightmares"] = {
240375,
},
["Use Firmament Stone Aura"] = {
240383,
},
["Arne's Test Pet Summon"] = {
240385,
},
["Use Celea Aura"] = {
240387,
},
["Learn Arne's Test Pet"] = {
240388,
},
["Warp In"] = {
240389,
241767,
246888,
246896,
247214,
248891,
},
["Vrykul Horn"] = {
240391,
},
["Escort Trigger 01"] = {
240399,
},
["Sparkling"] = {
240402,
},
["Generic Retrigger"] = {
240405,
},
["Escort Trigger 02"] = {
240409,
},
["Beacon Impact"] = {
240425,
},
["Tehd's Soul Stone"] = {
240426,
},
["Army of Light Arrival"] = {
240434,
},
["Seafood Buffet"] = {
240435,
},
["Summon Monstrosity"] = {
1266486,
},
["Warn Players of Incoming Murloc Adds"] = {
240440,
},
["Explosives"] = {
240444,
243110,
243175,
243180,
341671,
},
["Ready to Fly to the Legion Ship"] = {
240452,
240610,
},
["Berserk Buff Visual"] = {
240461,
},
["Speed Buff Visual"] = {
240462,
},
["Food Buff Visual"] = {
240463,
},
["Teach Taxi Node: Vindicaar"] = {
240469,
},
["Egg-Sploder"] = {
240472,
240490,
243660,
},
["Flight Path: Exodar -> Broken Village"] = {
240474,
},
["Waterball"] = {
240478,
},
["Ride Waterslide"] = {
240482,
},
["Cosmetic - Archimonde Fel Orb State"] = {
240486,
},
["Waterslide"] = {
240488,
},
["Ping Passing Villagers"] = {
240492,
},
["Ping Passing Villagers - 2"] = {
240493,
},
["Consume Fel"] = {
240495,
},
["Return to Sender"] = {
240496,
240499,
1270067,
1270068,
},
["Draw Energy"] = {
240497,
250497,
252042,
261351,
261356,
261357,
261358,
307014,
310016,
371449,
371540,
},
["Ping Passing Villagers - 3"] = {
240500,
},
["Place Bomb"] = {
240502,
240697,
},
["Flight Path: Broken Village -> Exodar"] = {
240506,
},
["Crate Expectations"] = {
240507,
240520,
},
["Waxing"] = {
240526,
},
["Bingo!"] = {
240527,
240530,
240531,
240535,
240536,
240537,
240538,
},
["Waning"] = {
240528,
1315300,
},
["Moonlight Beam"] = {
240529,
},
["Mega Beam"] = {
240533,
},
["Generic - Spawn Alpha (70%)"] = {
240534,
},
["Mana Bombs Acquired"] = {
240541,
},
["Exterminators: Hunter's Mark"] = {
240542,
},
["Mega Beam Explosion"] = {
240544,
},
["Velen Bubble"] = {
240545,
},
["Kill Credit: \"Whispers of a Frightened World\""] = {
240546,
},
["Whispers of a Frightened World Push"] = {
240549,
},
["Magni Sholazar Conversation"] = {
240552,
},
["Feet Aura for Ely"] = {
240553,
},
["North Barrens 4.x - DGK - Quest Caravan \"Crossroads Caravan Pickup\" - Hold Rifle (ELM)"] = {
240565,
},
["Serpent Rush"] = {
240580,
240592,
},
["Turn In Tokens"] = {
240590,
240730,
240731,
240732,
240733,
240734,
320244,
},
["Ilyssia of the Waters"] = {
240593,
},
["Ban-Lu Intro"] = {
240596,
},
["Unstable Portal State Visual"] = {
240600,
},
["Teleport inside Shado-pan Monastery"] = {
240602,
},
["Teleport to Mid Command Ship"] = {
240603,
},
["Disrupting Nether Portal"] = {
240605,
},
["Conversation: Player Arrives in Stormwind Throne Room"] = {
240612,
},
["Activate Pylons"] = {
240614,
},
["Angry Feet"] = {
240621,
},
["Expulsion of Anger"] = {
240624,
},
["Blessing of Rezan"] = {
240625,
271726,
},
["Brute Stomp"] = {
240627,
},
["Brute Shout"] = {
240632,
},
["Rain of Fel"] = {
248326,
248332,
250554,
},
["7.2 Raid - Tomb of Sargeras - Push Loot - Boss 09"] = {
240639,
},
["The Shadow of the Sentinax"] = {
240640,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 01"] = {
240641,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 02"] = {
240643,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 03"] = {
240644,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 04"] = {
240645,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 05"] = {
240646,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 06"] = {
240647,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 07"] = {
240648,
},
["Ping (20y Radius)"] = {
240649,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 08"] = {
240650,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 09"] = {
240651,
},
["Expulsion of Anger - Small Missiles"] = {
240654,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 01"] = {
240655,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 02"] = {
240656,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 03"] = {
240657,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 04"] = {
240658,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 05"] = {
240659,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 06"] = {
240660,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 07"] = {
240661,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 08"] = {
240662,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 09"] = {
240663,
},
["Grab Bombs"] = {
240664,
412247,
},
["Expulsion of Anger - Big Missile"] = {
240665,
},
["Expulsion of Anger - Summon Sha"] = {
240666,
},
["Cancel Angry Feet Stacks"] = {
240667,
},
["Summon Legionfall Combatant"] = {
240668,
},
["Akule Riverhorn"] = {
240677,
},
["Impus"] = {
240678,
},
["Keeper Raynae"] = {
240679,
},
["Sha'leth"] = {
240680,
},
["Corbyn"] = {
240681,
},
["Ping Brute"] = {
240682,
},
["Brute Visuals"] = {
240683,
},
["Footprint 1"] = {
240684,
},
["7.2 Broken Shore - Buildings - Enable Command Center Buff for Player"] = {
240685,
},
["7.2 Broken Shore - Buildings - Enable Nether Disruptor Buff for Player"] = {
240686,
},
["Aegwynn's Trap"] = {
240700,
240704,
240705,
240822,
240825,
},
["Footprint 2"] = {
240691,
},
["Footprint 4"] = {
240693,
},
["Footprint 3"] = {
240694,
},
["Commune with the Water"] = {
240695,
},
["Bird Summoned Khadgar Conversation"] = {
240699,
},
["Warn Players of Incoming Murlocs"] = {
240724,
},
["Aqueous Burst Immunity"] = {
240726,
},
["Polymorph Bomb"] = {
418591,
418717,
},
["Tectonic Fury"] = {
240740,
},
["Soul Engine Explosion"] = {
240741,
},
["Fel Zap"] = {
240742,
240744,
},
["Beast of Burden"] = {
240743,
297181,
},
["Dungeon Steps 3 Intro Convo"] = {
240747,
},
["Dungeon Maiev Steps Outro Convo"] = {
240749,
},
["Kill Eredar"] = {
240762,
},
["Seed of Xoroth"] = {
240830,
240831,
},
["Warn Players of Incoming Naga"] = {
240765,
},
["Holy Pummel"] = {
240768,
},
["Warn Fixated Player"] = {
240771,
246440,
},
["Exterminators: Energize"] = {
240772,
},
["Plant FeederBotanist RP"] = {
240773,
240779,
240787,
},
["Exterminators: De-Energize"] = {
240775,
241791,
},
["pattymack - test - Hunter - Aimed Shot"] = {
240776,
},
["xxOLD -Beast of Burden"] = {
240778,
},
["Master Bu Finale"] = {
240783,
240785,
},
["Driven Assault Immunity"] = {
240792,
255483,
},
["Assault Quest Started"] = {
240795,
},
["Citadel -> Nexus Teleport"] = {
240796,
},
["Nexus -> Citadel Teleport"] = {
240797,
},
["Stage 5 - Illidan's Arrival"] = {
240805,
},
["Stage 2 - Secure the Beach"] = {
240807,
},
["Stage 3 - Take Deliverance Point"] = {
240808,
},
["Stage 3 - Boss Start"] = {
240809,
},
["Stage 4 - Start"] = {
240810,
},
["Stage 4 - Maiev/Velen Arrive"] = {
240811,
},
["Stage 4 - Arganoth 1"] = {
240812,
},
["Stage 4 - Arganoth 2"] = {
240813,
},
["Stage 4 - Arganoth 50%"] = {
240814,
},
["Stage 4 - Arganoth Death"] = {
240815,
},
["Stage 4 - Arganoth Combat Start"] = {
240816,
},
["Stage 6 - Gate"] = {
240817,
},
["Exterminators: Summon"] = {
240818,
241820,
241825,
249047,
},
["Stage 7 - Arcane Bomb Intro"] = {
240820,
},
["Prevention"] = {
240821,
},
["Stage 7 - Raven Arrival"] = {
240826,
},
["Odyn's Hammer"] = {
240828,
240861,
},
["Stage 8 - Mephistroth Start"] = {
240833,
},
["Stage 8 - Get Ready"] = {
240835,
},
["Stage 3 - Boss Dead"] = {
240838,
},
["Stage 3 - End"] = {
240841,
},
["Troll Trader Ping"] = {
240844,
},
["See Troll Trader"] = {
240845,
},
["Sentinax Destruction Zone"] = {
240852,
240865,
},
["Master Bu"] = {
240853,
},
["Wyrmtongue  RP"] = {
240859,
},
["Imp Book RP"] = {
240864,
240892,
240905,
},
["Foul Concoction"] = {
240868,
240869,
},
["Stormwind Harbor to Boralus Transition"] = {
240872,
240873,
240876,
240881,
269767,
293939,
293941,
},
["Volatile Catalyst"] = {
240880,
240883,
},
["Crash of Light"] = {
240893,
240925,
241000,
},
["Master Bu Snow"] = {
240896,
},
["Exterminators: Stacks"] = {
240898,
},
["Velen Conversation 01"] = {
240899,
},
["Velen Conversation 02"] = {
240900,
},
["Velen Conversation 03"] = {
240901,
},
["Jakra'zet Conversation"] = {
240902,
},
["Exterminators: Increase Stacks"] = {
240904,
},
["Open Rift"] = {
240906,
416882,
},
["Armageddon Hail"] = {
240916,
},
["Lunar Ghost Trash Mount"] = {
240917,
},
["Umbra Ghost Trash Mount"] = {
240918,
},
["Fel Growth"] = {
240926,
240927,
},
["Trail of Ban-Lu Quest Accept"] = {
240929,
240930,
240931,
},
["Kill Phase - Xylem's Tower"] = {
240932,
},
["Bloodstrike"] = {
240937,
240939,
},
["Cosmetic - Velen Phase Transition"] = {
240938,
},
["Master Bu Intro Kill Credit"] = {
240940,
},
["Reveal Spirits"] = {
240941,
},
["Monk Finale Cinematic"] = {
240942,
},
["Dungeon Steps 3 Outro Convo"] = {
240949,
},
["Remove Hardened Shell"] = {
240957,
},
["Andrew Test"] = {
240959,
},
["Conversation Test"] = {
240960,
370266,
370671,
},
["Post Boat Ride Teleport"] = {
240964,
},
["Frothing Fel"] = {
240965,
},
["Electroport"] = {
240967,
},
["Shield Aura"] = {
240968,
},
["Kill Self and Ping Shield"] = {
240975,
},
["Reputable"] = {
240979,
},
["Light As a Feather"] = {
240980,
241538,
},
["Reinforced Reins"] = {
240985,
241540,
},
["Worthy Champions"] = {
240986,
},
["Well Prepared"] = {
240987,
},
["Heavily Augmented"] = {
240989,
},
["Domatrax Dissolve In"] = {
241001,
},
["Release Sha"] = {
241003,
241061,
},
["Infuse"] = {
319481,
320467,
323924,
344528,
},
["In Bounds Checker"] = {
241012,
},
["Legion 7.3 Patch Quest Launch"] = {
241013,
246048,
},
["Shadow Flurry"] = {
241014,
243389,
253235,
253510,
},
["Summon Rivermane Tauren"] = {
241016,
241017,
},
["Fortitude of the Ebon Blade"] = {
241018,
},
["Naga Transform"] = {
241022,
},
["Holy Precast Base"] = {
241026,
},
["Desolation of the Moon"] = {
241027,
241028,
},
["Carousel Ride Cheer - Stop"] = {
241035,
},
["Collect Drum"] = {
241046,
},
["Ferocity of the Ebon Blade"] = {
241047,
},
["Cunning of the Ebon Blade"] = {
241050,
},
["Star Barrage"] = {
241058,
241060,
},
["Release Sha - Summon Sha"] = {
241063,
},
["Golden Retriever"] = {
241072,
},
["Pit Spawn"] = {
241081,
},
["Illidan's Flight"] = {
241089,
},
["Illidari Ferocity"] = {
241090,
},
["Illidari Durability"] = {
241091,
},
["Moon Strike"] = {
241097,
241104,
},
["Radiance of the Cenarion Circle"] = {
241099,
},
["Ferocity of the Cenarion Circle"] = {
241100,
},
["Fortitude of the Cenarion Circle"] = {
241101,
},
["Grace of the Cenarion Circle"] = {
241102,
},
["Avatar Transition VO"] = {
241103,
},
["Impaling Harpoon"] = {
241108,
241116,
271893,
},
["Bond of the Unseen Path"] = {
241110,
},
["Cosmetic Facing Channel"] = {
241112,
},
["Acuity of the Unseen Path"] = {
241114,
},
["Ferocity of the Unseen Path"] = {
241115,
},
["Summon Echo"] = {
241119,
},
["Intensity of the Tirisgarde"] = {
241121,
},
["Instability of the Tirisgarde"] = {
241124,
},
["Frigidity of the Tirisgarde"] = {
241125,
},
["Portal to Highmountain"] = {
241129,
},
["Endurance of the Broken Temple"] = {
241131,
},
["Mists of the Broken Temple"] = {
241134,
},
["Ferocity of the Broken Temple"] = {
241136,
},
["Portal to Val'sharah"] = {
241139,
429286,
433025,
},
["Portal to Stormheim"] = {
241140,
417836,
},
["Echo Trash"] = {
241141,
},
["Portal to Suramar"] = {
241142,
259125,
1234254,
},
["Light of the Silver Hand"] = {
241145,
},
["Bulwark of the Silver Hand"] = {
241146,
},
["Ferocity of the Silver Hand"] = {
241147,
},
["Will of the Conclave"] = {
241148,
},
["Light of the Conclave"] = {
241149,
},
["Darkness of the Conclave"] = {
241150,
},
["Silence of the Uncrowned"] = {
241152,
},
["Bravado of the Uncrowned"] = {
241153,
},
["Shadows of the Uncrowned"] = {
241154,
},
["Umbra Destruction"] = {
241168,
},
["Lunar Bomb"] = {
241171,
},
["Astral Leap"] = {
241174,
},
["Grand Cleave"] = {
303453,
},
["Grip of the Pit King"] = {
241185,
241194,
},
["Hide Light's Chosen"] = {
241188,
},
["Fel Zone"] = {
241190,
},
["Audience with the King"] = {
241199,
273061,
},
["Power of the Earthen Ring"] = {
241202,
},
["Might of the Earthen Ring"] = {
241203,
},
["Echo of the Earthen Ring"] = {
241205,
},
["Daumyr Transform"] = {
241209,
},
["Pre-Finale Intro Conversation"] = {
241210,
},
["Summoning the Horde"] = {
241211,
284196,
},
["Static Orb"] = {
241215,
265482,
303375,
},
["Play Scene: Exodar Arrives"] = {
241217,
},
["Empowered Felblast"] = {
241242,
241244,
241250,
241255,
241256,
},
["Calling Home"] = {
241236,
},
["Flag Garrison Dog Quest"] = {
241239,
},
["Mgarglgargl"] = {
241240,
},
["Swarms of the Black Harvest"] = {
241252,
},
["Flames of the Black Harvest"] = {
241253,
},
["Degradation of the Black Harvest"] = {
241257,
},
["Enlistment Bonus"] = {
241260,
},
["Shocking Squall"] = {
241263,
241285,
},
["Arms of the Valarjar"] = {
241264,
},
["Rally Visual"] = {
241266,
},
["Fury of the Valarjar"] = {
241269,
},
["Protection of the Valarjar"] = {
241270,
},
["Champion: The Great Akazamzarak"] = {
241277,
},
["Silence Akazamzarak"] = {
241282,
241493,
},
["Un-silence Akazamzarak"] = {
241283,
},
["Naxxramas Challenge"] = {
241296,
},
["Contingency"] = {
241302,
241303,
247966,
},
["Lob Lightning"] = {
241306,
},
["Sign of the First"] = {
241318,
},
["Set Daumyr to Phase"] = {
241319,
},
["Luis' Test Spell"] = {
241322,
},
["Fake Cleave"] = {
241323,
},
["Cosmetic Mini Lightning Storm"] = {
241327,
},
["Exterminators: Searchlight Visual"] = {
241328,
},
["Summoning Storm"] = {
241329,
377414,
377426,
},
["Exterminators: Area Trigger Aura"] = {
241333,
},
["The Night's Dichotomy"] = {
242600,
},
["Exterminators: Warning"] = {
241338,
},
["Deafening Wail"] = {
241347,
},
["Quest Tracker"] = {
241349,
},
["Clear Quest Tracker"] = {
241350,
},
["Cover Spell - Kill Credit"] = {
241352,
},
["Teleport Asrea"] = {
241356,
},
["Encounter End Bug"] = {
241357,
},
["Grand Fin-ale Achievement Aura"] = {
241361,
},
["Summon Fiends"] = {
241364,
},
["Hammer Placed VO"] = {
241365,
241366,
},
["Anguishing Strike"] = {
241385,
360284,
362711,
366629,
366631,
},
["Tears Placed VO"] = {
241368,
241370,
},
["Tidestone Placed VO"] = {
241372,
241373,
},
["All Pillars Placed VO"] = {
241376,
241378,
},
["Return To Aegwynn VO"] = {
241380,
},
["Naga Wing Intro VO"] = {
241386,
},
["Night Elf Wing VO"] = {
241388,
},
["Life to Death"] = {
241389,
241391,
1258906,
},
["Stalactite swirly visual"] = {
241395,
},
["Sentinax Portal Visual"] = {
241397,
},
["Sentinax Laser"] = {
241399,
241400,
241403,
241404,
241405,
241406,
241407,
},
["Teleport to"] = {
241402,
241410,
},
["Odyn Talking Head - Final Fight 04"] = {
241408,
},
["Elder's Rage"] = {
241415,
241416,
},
["Sentinax Portal Dissolve In"] = {
241418,
},
["Sentinax Portal Dissolve In: Boss"] = {
241419,
},
["Deeploc"] = {
241420,
},
["Burning Spear"] = {
241422,
},
["Tidestone of Golganneth"] = {
241423,
},
["Kill all Active Murlocs"] = {
241425,
},
["Nether Disruptor Dissolve In"] = {
241426,
},
["Blessing of the Earthmother"] = {
241427,
241428,
},
["Stage 02: The Burning Hordes"] = {
241435,
},
["Sonic Wave Strike"] = {
241436,
},
["Stage 01: The March of the Felguard"] = {
241437,
},
["Velen Escort 1"] = {
241443,
},
["Permanent Feign Death (Frozen)"] = {
241444,
},
["Boon of Eyir"] = {
241450,
241451,
},
["To Argus!"] = {
243785,
},
["Stand at Attention"] = {
241457,
474053,
},
["Unstable Nether Portal Activated"] = {
241467,
},
["Felfire Boulder"] = {
241473,
241477,
},
["Deep Crack"] = {
241474,
},
["Steam Elemental"] = {
241478,
},
["7.2 Broken Shore - Buildings - Activation Buff - Nether Disruptor - Seal Your Fate - Day 2 - Trackin"] = {
241482,
},
["Return To Archerus"] = {
241483,
},
["Launch Trial of Style"] = {
241487,
},
["Brimstone Infernal Spawn Aura"] = {
241488,
},
["7.2 Broken Shore - Buildings - Activation Buff - Nether Disruptor - Seal Your Fate - Day 3 - Trackin"] = {
241489,
},
["7.2 Broken Shore - Buildings - Activation Buff - Nether Disruptor - Seal Your Fate - Day 1 - Trackin"] = {
241490,
},
["Felstorm Breach"] = {
241499,
241500,
},
["Adherent Fragment"] = {
241510,
},
["Put a Ring On It"] = {
241519,
},
["Frenzy Check"] = {
241520,
},
["Crystal Spike Check"] = {
241522,
},
["Objective Complete: Lady Katherine's Court"] = {
241525,
},
["Teleport to Tol Dagor"] = {
241526,
},
["You Can't Take the Sky from Me"] = {
241539,
241541,
},
["Norgabbon's Totem"] = {
241542,
241553,
},
["Void Arrow"] = {
306756,
306861,
},
["Flight Path: Exodar -> Darkfall Ridge"] = {
241548,
},
["Flight Path: Darkfall Ridge -> Exodar"] = {
241550,
},
["Hatch Blue Mythic Egg"] = {
241558,
},
["Hatch Green Mythic Eggs"] = {
241559,
},
["Hatch Mythic Blue Murloc Tadpole"] = {
241562,
},
["Hatch Mythic Green Murloc Tadpole"] = {
241563,
},
["Absorb Ancient Knowledge"] = {
241575,
245143,
245144,
245145,
245146,
},
["Player Detected"] = {
241571,
247177,
247178,
},
["Searchlight Detection"] = {
241572,
},
["Dripping Wet"] = {
241573,
241574,
},
["Spiritual Font"] = {
241576,
241577,
},
["Summon Wave 1"] = {
241578,
},
["Reset Gauntlet"] = {
241579,
},
["Start Wave 2"] = {
241580,
},
["Summon Krokul 1"] = {
241581,
},
["Start Wave 3"] = {
241582,
},
["Start Wave 4"] = {
241583,
},
["Summon Void Broken 1"] = {
241584,
},
["Summon Wave 4"] = {
241585,
},
["Gauntlet Complete"] = {
241586,
},
["Lead Feet"] = {
241595,
},
["Uninteractible Check"] = {
241596,
},
["Sickly Fixate"] = {
241600,
},
["Ping Cultist"] = {
241601,
241602,
},
["Cosmetic - Velen's Staff"] = {
241605,
},
["Searing Presence"] = {
251801,
},
["Summon Wave 2"] = {
241614,
},
["Summon Krokul 2"] = {
241615,
},
["Summon Krokul 3"] = {
241616,
},
["Summon Void Broken 2"] = {
241617,
},
["Summon Wave 3"] = {
241618,
},
["Velen Channel 1"] = {
241621,
},
["Velen Channel 2"] = {
241628,
},
["Velen Channel 3"] = {
241630,
},
["Velen Channel 4"] = {
241631,
},
["Dense Waters"] = {
241637,
},
["Capacitant Burst"] = {
241639,
241642,
242699,
},
["Summon Beacon"] = {
241647,
248612,
},
["Soul Portal Spawn"] = {
241648,
},
["Dream Vortex"] = {
241649,
},
["Azsuna Scenario Commander Defeated Credit"] = {
241650,
},
["Val'sharah Scenario Commander Defeated Credit"] = {
241651,
},
["Highmountain Scenario Commander Defeated Credit"] = {
241652,
},
["Stormheim Scenario Commander Defeated Credit"] = {
241653,
},
["Glyph of the Shadow Succubus"] = {
241658,
},
["Portal to Alturus' Sanctum"] = {
241659,
},
["Portal to Karazhan"] = {
241660,
},
["Brood of Senegos"] = {
241670,
241684,
},
["Alturus Credit"] = {
241692,
},
["Protection of the Court"] = {
241695,
},
["Event Start"] = {
241696,
},
["Arcane Feedback"] = {
241711,
},
["Spontaneous Fragmentation Fixate"] = {
241713,
241727,
},
["Tri-Disc of Frost - Cosmetic"] = {
241715,
},
["PTR Flying Cheat"] = {
241726,
},
["Lasan & Mayla Stage 5 Escort Conversation pt 2"] = {
241730,
},
["Heroic Trigger Mistress Speaking to Naga"] = {
241736,
},
["Harjatan Introduction Conversation"] = {
241744,
},
["Trigger Mistress Speaking on Harjatan Death"] = {
241745,
},
["Dresanoth Hiding"] = {
241747,
241777,
},
["Lunarwing Owl"] = {
241754,
},
["Holy Fade In (Spawn)"] = {
241756,
},
["Exterminator Brute Spawn"] = {
241757,
},
["Broken Shore Flight Path"] = {
241761,
},
["Jade Orb"] = {
241762,
241770,
},
["Unearthy Howl"] = {
241772,
},
["Valkyra Lance"] = {
241779,
241783,
241800,
241802,
},
["Exterminators"] = {
241781,
241821,
241826,
},
["Summon Alleria"] = {
241786,
251382,
251384,
258930,
258931,
439073,
468564,
1233163,
1233164,
},
["Post Gauntlet RP"] = {
241789,
},
["Dogged Rush"] = {
241792,
241793,
},
["Step Through the Void"] = {
241796,
},
["Ping Clones"] = {
241805,
312135,
367420,
369420,
369425,
369426,
369428,
369429,
},
["[DNT] Nazmir Trail Beacon Visual"] = {
241806,
},
["Summon Void Rift"] = {
241812,
},
["Spirit of the Wolfhawk"] = {
241813,
},
["Wolfhawk Finale Visual"] = {
241814,
241816,
},
["Dresanoth Appearance"] = {
241815,
},
["Mephistroth Dissolve In"] = {
241817,
},
["Step 3 Conversation"] = {
241818,
},
["Step 5 Conversation"] = {
241819,
},
["Console Scene Active"] = {
241823,
},
["Talanji's Guidance"] = {
241824,
241827,
242590,
},
["Escorting Talanji"] = {
241830,
241832,
257091,
},
["Pre-Contest Robes"] = {
241834,
},
["Starlight of Celumbra"] = {
241835,
},
["Shadow of Celumbra"] = {
241836,
},
["Valkyra Aspirant Spawn"] = {
241839,
},
["On Stage"] = {
241844,
243100,
243530,
},
["Valkyra"] = {
241847,
},
["Teleport Stage Left"] = {
241848,
},
["Valkyra Aspirant Leave"] = {
241850,
},
["Teleport Stage Right"] = {
241865,
},
["Voting"] = {
241866,
},
["Bone Bash"] = {
241867,
},
["Vote: Contestant A"] = {
241868,
},
["Vote: Contestant B"] = {
241870,
},
["Iron Hoof"] = {
241882,
241883,
258801,
},
["Whispering Void"] = {
241884,
},
["Vote!"] = {
241886,
},
["Chaotic Horn"] = {
241890,
},
["Equine of Chaos"] = {
241891,
},
["Rivermane Shaman"] = {
241895,
},
["Show of Force"] = {
241898,
241899,
241906,
241908,
339818,
339825,
385842,
385843,
},
["Shadowsoul Warning Visual"] = {
241905,
},
["Eye of the Kirin Tor"] = {
241910,
},
["Selection Circle: Left"] = {
241912,
},
["Selection Circle: Right"] = {
241913,
},
["Dummy - Hanging Broken"] = {
241916,
},
["Nexus -> Eonar"] = {
241922,
},
["Eonar -> Nexus"] = {
241923,
},
["Owen Test Aura"] = {
241926,
},
["Warden"] = {
241927,
241929,
241930,
},
["Skyjump to the Broken Shore"] = {
241928,
241931,
},
["Battle for Azsuna Complete"] = {
241938,
},
["Inject Eggs"] = {
241939,
241940,
},
["Broodling Burst"] = {
241941,
241944,
},
["Heartbeat Fast"] = {
241942,
},
["Engineer -> Shivan"] = {
241948,
},
["Shivan -> Engineer"] = {
241949,
},
["Giant Wakened!"] = {
241957,
},
["Arcane Visual"] = {
241967,
275470,
275472,
275475,
},
["Anti-Grav"] = {
241971,
},
["Fel Cannon"] = {
241974,
241975,
241977,
},
["Challenger - Clean Up"] = {
241976,
},
["Engines to Full"] = {
241978,
},
["Disc Mount"] = {
241993,
},
["Item - Paladin T20 Protection 2P Bonus"] = {
242263,
},
["7.2 Broken Shore - Buildings - Activation Buff - Mage Tower - Knowledgeable - On Loot Effect"] = {
241995,
},
["7.2 Broken Shore - Buildings - Activation Buff - Mage Tower - Knowledgeable - On Loot Create Item"] = {
241996,
},
["Teleport Players to TK Arcatraz"] = {
241998,
},
["Teleport Players to Argus Vindicaar"] = {
241999,
254282,
},
["Item - Death Knight T20 Blood 2P Bonus"] = {
242001,
},
["Undying Chi Burst"] = {
242007,
242011,
},
["Item - Death Knight T20 Blood 4P Bonus"] = {
242009,
},
["Gravewarden"] = {
242010,
},
["Kill Phase - Outcast"] = {
242020,
243155,
},
["Transform into Colicky Egg"] = {
242027,
},
["Transform into Drippy Egg"] = {
242030,
},
["Transform into Sickly Egg"] = {
242031,
},
["Stone Glare"] = {
242038,
242042,
},
["Colicky Egg Aura"] = {
242039,
},
["Drippy Egg Aura"] = {
242040,
},
["Sickly Egg Aura"] = {
242041,
},
["Credit - Jarl Velbrand"] = {
242045,
},
["Player Taxi"] = {
242053,
},
["Rune Empowered"] = {
242057,
},
["Item - Death Knight T20 Frost 2P Bonus"] = {
242058,
},
["Demon Bloodhound Master Search"] = {
242059,
},
["Fel Blood - Steam Effect"] = {
242060,
},
["Item - Death Knight T20 Frost 4P Bonus"] = {
242063,
},
["Item - Death Knight T20 Unholy 2P Bonus"] = {
242064,
},
["Cosmetic - Shadow Portal"] = {
242067,
},
["Chaos Glare"] = {
242077,
},
["Spirit Owl Form"] = {
242070,
242072,
242105,
242110,
},
["Fel Bat Flight - Intro"] = {
242079,
},
["Fel Bat Flight - Outro"] = {
242080,
},
["Oro's Overlook 7.2: Event Start"] = {
242082,
},
["NPC Taxi Effect"] = {
242083,
},
["Left Contestant"] = {
242086,
},
["Right Contestant"] = {
242087,
},
["Laser State"] = {
242089,
},
["Teleport Stage Center"] = {
242091,
},
["Aegis Safety Clear"] = {
242097,
},
["Scenario End"] = {
242101,
},
["Doomfire Blast"] = {
242102,
},
["Luis - Test 01"] = {
242104,
},
["Luis' Test Spell - Eyes"] = {
242106,
},
["Title Card"] = {
242127,
},
["Take Vindicator's Stone"] = {
242143,
},
["Legion Ship Visual"] = {
242144,
242333,
},
["First Place"] = {
242146,
},
["Second Place"] = {
242147,
},
["Third Place"] = {
242148,
},
["Consolation Prize"] = {
242149,
},
["Caustic Burst"] = {
1318849,
},
["Daglop Ride Vehicle"] = {
242163,
},
["Spawn Ambush"] = {
242169,
},
["Broken Shore World Quests"] = {
242180,
},
["Cenarius Fel Centrum Conversation"] = {
242198,
},
["Nature's Infusion"] = {
242199,
},
["Cenarius Taunt Legion Conversation"] = {
242200,
},
["Infernal Skin"] = {
242209,
},
["Item - Death Knight T20 Unholy 4P Bonus"] = {
242225,
},
["Item - Demon Hunter T20 Havoc 2P Bonus"] = {
242226,
},
["Item - Demon Hunter T20 Havoc 4P Bonus"] = {
242227,
},
["Item - Demon Hunter T20 Vengeance 2P Bonus"] = {
242228,
},
["Item - Demon Hunter T20 Vengeance 4P Bonus"] = {
242229,
},
["Item - Druid T20 Balance 2P Bonus"] = {
242231,
},
["Astral Acceleration"] = {
1299499,
1299500,
},
["Item - Druid T20 Balance 4P Bonus"] = {
242233,
},
["Item - Druid T20 Feral 2P Bonus"] = {
242234,
},
["Item - Druid T20 Feral 4P Bonus"] = {
242235,
},
["Item - Druid T20 Guardian 2P Bonus"] = {
242236,
},
["Item - Druid T20 Guardian 4P Bonus"] = {
242237,
},
["Item - Druid T20 Restoration 2P Bonus"] = {
242238,
},
["Item - Hunter T20 Beast Mastery 2P Bonus"] = {
242239,
},
["Item - Hunter T20 Beast Mastery 4P Bonus"] = {
242240,
},
["Item - Hunter T20 Marksmanship 4P Bonus"] = {
242241,
242242,
},
["Critical Aimed"] = {
242243,
},
["Item - Hunter T20 Survival 2P Bonus"] = {
242244,
},
["Item - Hunter T20 Survival 4P Bonus"] = {
242245,
},
["Item - Mage T20 Arcane 2P Bonus"] = {
242246,
242248,
},
["Item - Mage T20 Fire 2P Bonus"] = {
242249,
},
["Item - Mage T20 Fire 4P Bonus"] = {
242250,
},
["Item - Mage T20 Frost 2P Bonus"] = {
242252,
},
["Item - Mage T20 Frost 4P Bonus"] = {
242254,
},
["Item - Monk T20 Brewmaster 2P Bonus"] = {
242255,
},
["Item - Monk T20 Brewmaster 4P Bonus"] = {
242256,
},
["Item - Monk T20 Mistweaver 2P Bonus"] = {
242257,
},
["Item - Monk T20 Mistweaver 4P Bonus"] = {
242258,
},
["Item - Monk T20 Windwalker 2P Bonus"] = {
242259,
},
["Item - Monk T20 Windwalker 4P Bonus"] = {
242260,
},
["Item - Paladin T20 Holy 2P Bonus"] = {
242261,
},
["Item - Paladin T20 Holy 4P Bonus"] = {
242262,
},
["Item - Paladin T20 Protection 4P Bonus"] = {
242264,
},
["Item - Paladin T20 Retribution 2P Bonus"] = {
242266,
},
["Item - Paladin T20 Retribution 4P Bonus"] = {
242267,
},
["Item - Priest T20 Discipline 2P Bonus"] = {
242268,
},
["Item - Priest T20 Discipline 4P Bonus"] = {
242269,
},
["Item - Priest T20 Holy 2P Bonus"] = {
242270,
},
["Item - Priest T20 Holy 4P Bonus"] = {
242271,
},
["Item - Priest T20 Shadow 2P Bonus"] = {
242272,
},
["Item - Priest T20 Shadow 4P Bonus"] = {
242273,
},
["Item - Rogue T20 Assassination 4P Bonus"] = {
242274,
},
["Item - Rogue T20 Assassination 2P Bonus"] = {
242275,
},
["Item - Rogue T20 Outlaw 2P Bonus"] = {
242276,
},
["Headshot"] = {
242277,
},
["Item - Rogue T20 Outlaw 4P Bonus"] = {
242278,
},
["Item - Rogue T20 Subtlety 2P Bonus"] = {
242279,
},
["Item - Rogue T20 Subtlety 4P Bonus"] = {
242280,
},
["Item - Shaman T20 Elemental 2P Bonus"] = {
242281,
},
["Item - Shaman T20 Elemental 4P Bonus"] = {
242282,
},
["Item - Shaman T20 Enhancement 2P Bonus"] = {
242283,
},
["Item - Shaman T20 Enhancement 4P Bonus"] = {
242285,
},
["Crashing Lightning"] = {
242286,
},
["Item - Shaman T20 Restoration 2P Bonus"] = {
242287,
},
["Item - Shaman T20 Restoration 4P Bonus"] = {
242288,
},
["Item - Warlock T20 Affliction 2P Bonus"] = {
242290,
},
["Item - Warlock T20 Affliction 4P Bonus"] = {
242291,
},
["Item - Warlock T20 Demonology 2P Bonus"] = {
242293,
},
["Item - Warlock T20 Demonology 4P Bonus"] = {
242294,
},
["Item - Warlock T20 Destruction 2P Bonus"] = {
242295,
},
["Item - Warlock T20 Destruction 4P Bonus"] = {
242296,
},
["Item - Warrior T20 Arms 4P Bonus"] = {
242297,
},
["Item - Warrior T20 Arms 2P Bonus"] = {
242298,
},
["Item - Warrior T20 Fury 2P Bonus"] = {
242299,
},
["Raging Thirst"] = {
242300,
},
["Item - Warrior T20 Fury 4P Bonus"] = {
242301,
},
["Item - Warrior T20 Protection 2P Bonus"] = {
242302,
},
["Protection Rage"] = {
242303,
},
["Activate Fake Exodar Device"] = {
242310,
},
["Item - Druid T20 Restoration 4P Bonus"] = {
242313,
},
["Dreadful Charge"] = {
242326,
242328,
242329,
242330,
},
["Creature - Acceleration"] = {
242331,
242332,
},
["Backup Kill Credit"] = {
242341,
377977,
},
["Blazing Divide"] = {
242358,
},
["[DNT] General Trigger 1"] = {
242361,
},
["[DNT] General Trigger 10"] = {
242362,
},
["[DNT] General Trigger 15"] = {
242363,
},
["[DNT] General Trigger 25"] = {
242364,
},
["Earthmother Totems Visual"] = {
242369,
},
["Cosmetic Tornado"] = {
242371,
},
["Torando Flight - Intro"] = {
242372,
},
["Item - Warrior T20 Protection 4P Bonus"] = {
242373,
},
["Thunderaan Talking Head - Intro"] = {
242374,
},
["Kil'jaeden Take Off Sound"] = {
242377,
},
["Highmountain Scene Visual"] = {
242380,
},
["Cosmetic - Void Shader"] = {
242383,
281446,
},
["Shadow Phase"] = {
242392,
},
["Flame Barrier"] = {
426990,
467655,
467657,
},
["Void Exhaust"] = {
242397,
},
["Brawl Quest Marker"] = {
242399,
},
["Expel Shadows Ended Convo"] = {
242456,
},
["Expel Shadows Started Convo 01"] = {
242457,
},
["Spit Bile"] = {
242468,
242566,
},
["Exude Shadow"] = {
242475,
},
["Fel Petal Oil"] = {
242477,
},
["Overspark Talking Head"] = {
242483,
242484,
},
["Poisoning Strike"] = {
257436,
},
["Confirmation"] = {
242522,
310190,
311572,
313504,
313505,
372077,
372094,
},
["Accelerated Pace"] = {
242523,
242527,
},
["Terror From Below"] = {
251526,
275621,
279897,
1233592,
},
["Rescue Puppies"] = {
242529,
},
["[DNT] General Trigger 30"] = {
242531,
},
["[DNT] General Trigger 35"] = {
242532,
},
["[DNT] General Trigger 40"] = {
242537,
},
["Horde Flag Glow Visual"] = {
242539,
},
["Fel-touched Herb Cosmetic"] = {
242546,
},
["Void Toll"] = {
242547,
},
["Righteous Thunder"] = {
242548,
},
["Fel Focus"] = {
1215355,
1215360,
1215387,
1215388,
},
["Blood Prison"] = {
242552,
},
["Deploy Ground Targets"] = {
242559,
242787,
},
["Alliance Flag Glow Visual"] = {
242562,
},
["[DNT] General Trigger 50"] = {
242567,
},
["Kill Credit - Examine Crystal"] = {
242579,
},
["Demon Escape"] = {
252309,
},
["Arkhaan Talking Heads"] = {
242596,
},
["Fragment of Vigor"] = {
242613,
242614,
243627,
243628,
243629,
243630,
244584,
244585,
244586,
244587,
},
["Bulwark of Grace"] = {
242618,
},
["Sickly Fixate Hidden Aura"] = {
242631,
},
["Stolen Warriors Visible"] = {
242634,
},
["Strength of Will"] = {
242642,
},
["Overwhelming Anguish"] = {
242641,
},
["Pitter-Patter"] = {
242652,
},
["Out"] = {
242656,
},
["Last Call Aura"] = {
242657,
242658,
},
["Port to Arena Center"] = {
242659,
},
["Fading Souls"] = {
242661,
},
["Bloop"] = {
242664,
242665,
242671,
242672,
242678,
},
["Ring of Valor"] = {
242667,
},
["Cosmetic - Memory Crystal State"] = {
242681,
},
["Summon Talanji's Ride (DNT)"] = {
242682,
},
["Reverse Cast Ride Seat 1 (Talanji)"] = {
242683,
},
["Dispel Manifestation"] = {
255460,
},
["Void Effusion"] = {
242691,
242692,
},
["[DNT] General Trigger 55"] = {
242706,
},
["Shadow's Whisper"] = {
242707,
},
["Sinister Gaze"] = {
242708,
242709,
242713,
},
["Arkhaan Summon"] = {
242716,
},
["Alleria Summon"] = {
242718,
},
["Cover Spell - Arkhaan's Plan"] = {
242719,
},
["Rapid Reinforcement"] = {
242722,
},
["Shock Forces"] = {
242725,
242731,
242732,
242736,
242737,
242738,
},
["King Anduin"] = {
242726,
},
["Talon Slash"] = {
242735,
263144,
271873,
386107,
},
["Torched"] = {
242745,
},
["Destination: Argus Surface"] = {
242746,
244805,
},
["Remove Shoulder"] = {
242748,
},
["Remove Helm"] = {
242749,
353385,
},
["Remove Shield"] = {
242750,
},
["Felguard Brute"] = {
242751,
242752,
242753,
},
["Greater Avenger's Shield"] = {
242754,
},
["Spawn Cosmetic"] = {
242755,
253695,
253756,
275412,
420106,
},
["Earthen Ring Protectors"] = {
242761,
242762,
242763,
},
["Ravenholdt Assassins"] = {
242764,
242765,
242766,
},
["Vile Roots"] = {
242779,
},
["Wave 1 Event"] = {
242773,
},
["Wave 2 Event"] = {
242774,
},
["Wave 3 Event"] = {
242775,
},
["Hooded Priest"] = {
242776,
242777,
242778,
},
["Silver Hand Crusaders"] = {
242781,
242782,
242783,
},
["Destination: Eredath"] = {
242784,
244809,
},
["Masters of Serenity"] = {
242789,
242790,
242791,
},
["Kirin Tor Guardians"] = {
242793,
242794,
242795,
},
["Nightborne Hunters"] = {
242802,
242803,
242804,
},
["Illusion: Demonic Tyranny"] = {
242835,
},
["Dreamgrove Wardens"] = {
242807,
242809,
242810,
},
["Destination: World Core"] = {
242808,
244810,
},
["Quest Accept Conversation"] = {
242814,
},
["One Thousand Lashes"] = {
242815,
242816,
},
["Ebon Knight Frostreavers"] = {
242817,
242819,
242820,
},
["Escort Conversation 1"] = {
242818,
},
["Escort Conversation 2"] = {
242821,
},
["Escort Conversation 3"] = {
242822,
},
["Dire Thrash"] = {
242828,
},
["Ping Alleria"] = {
242829,
},
["Raven's Walk"] = {
242843,
242844,
},
["Void Empowered"] = {
242846,
424259,
},
["Battle for Highmountain Complete"] = {
242849,
},
["Battle for Val'sharah Complete"] = {
242850,
},
["Void Crazed"] = {
242853,
},
["Credit - Torvald Killed"] = {
242865,
},
["Cure"] = {
242870,
},
["Criteria Complete Conversation"] = {
242871,
243541,
246939,
},
["Sentinax Cooldown"] = {
242872,
},
["Bloody Expulsion"] = {
242877,
},
["AI Test - Ability Test"] = {
242888,
},
["Kil'jaden Intro Conversation"] = {
242902,
},
["Arc Fury"] = {
242903,
},
["Infernal Cosmetics"] = {
242907,
},
["Drum Sticks"] = {
242908,
},
["Searing Beam"] = {
242918,
},
["Hazards: Storm Visual"] = {
242919,
248407,
},
["Fan of Virulent Knives"] = {
242926,
},
["Microphone"] = {
242932,
},
["Disguised"] = {
242933,
251833,
251835,
254045,
256026,
256028,
276773,
293965,
294042,
294047,
308079,
349098,
373011,
373785,
413258,
1218508,
},
["Update Phase Shift (Self) and Zone Aura (Self)"] = {
242941,
},
["Murloc Mash"] = {
242945,
242946,
},
["Kanrethad Power Bar"] = {
242947,
},
["Kanrethad Energize Aura"] = {
242948,
242949,
},
["Holy Beam Visual"] = {
242959,
},
["PvP Brawl Quest"] = {
242961,
243673,
246267,
306738,
306739,
369856,
369857,
1286457,
},
["One With the Void"] = {
242962,
242963,
},
["7.2 Raid World Boss Bonus Roll"] = {
242965,
242966,
242967,
242968,
},
["7.2 Raid World Boss - Bonus Roll Prompt"] = {
242969,
242970,
242971,
242972,
},
["Fel Storm Lightning"] = {
242974,
242979,
},
["Saucer Removed"] = {
242976,
242977,
},
["Blood Cursed"] = {
242988,
},
["Dark Solitude Safety Clear"] = {
242991,
},
["Reinforcements"] = {
242992,
242993,
},
["Putrid Fog"] = {
243004,
},
["Completing Construction"] = {
243007,
243008,
243009,
},
["Conversation DNT"] = {
243013,
},
["Prevention Aura DNT"] = {
243014,
243015,
243343,
},
["Alleria's Embrace"] = {
243019,
243020,
245314,
253055,
253056,
253057,
},
["Locus Walker Convo 1"] = {
243026,
},
["[DNT] Spawn Holograms"] = {
243030,
},
["Locus Walker Convo 2"] = {
243031,
},
["Locus Walker Convo 3"] = {
243032,
},
["Locus Walker Convo 4"] = {
243033,
},
["Fel Titan Intro VO"] = {
243036,
},
["Set Can't Talk to 1"] = {
243040,
},
["Set Can't Talk to 0"] = {
243041,
},
["Captain Yathae Becomes Active Conversation"] = {
243044,
},
["Searing Bolts"] = {
243046,
423885,
1280879,
},
["Lunaspyre Becomes Active Conversation"] = {
243047,
},
["Ultimate Time Conversation"] = {
243048,
},
["Kasparian Kill Conversation A"] = {
243051,
},
["Kasparian Kill Conversation B"] = {
243052,
},
["Kasparian Kill Conversation C"] = {
243053,
},
["Teleport to Wailing Caverns"] = {
243054,
},
["MoonStrike Kill Conversation A"] = {
243056,
},
["MoonStrike Kill Conversation B"] = {
243057,
},
["MoonStrike Kill Conversation C"] = {
243058,
},
["Lunaspyre Kill Conversation A"] = {
243059,
},
["Lunaspyre Kill Conversation B"] = {
243060,
},
["Lunaspyre Kill Conversation C"] = {
243061,
},
["Summon Unstable Portal Boss DNT"] = {
243064,
243065,
243076,
243077,
243078,
243080,
243081,
243082,
243083,
243084,
243085,
},
["Unstable Tether"] = {
243069,
},
["Victory Conversation"] = {
243071,
246087,
246088,
},
["Death Conversation"] = {
243072,
329617,
},
["Nether Dissolve Out DNT"] = {
243075,
},
["4 Second Can't Talk"] = {
243079,
},
["Graveyard Tracker"] = {
243087,
},
["Detection Aura"] = {
243088,
249044,
307393,
436330,
},
["Shadow of Mephistroth Dissolve Out"] = {
243090,
},
["Squad Leader"] = {
243097,
243103,
243105,
},
["AI Test - Skill Marker Aura"] = {
243098,
},
["Deploy Squad 1"] = {
243099,
},
["Teleport off Stage"] = {
243101,
243528,
248241,
248242,
},
["Deploy Squad 2"] = {
243102,
},
["Deploy Squad 3"] = {
243104,
},
["Squad Leader - SPAWNS ARE NOT DONE YET, USE AT OWN RISK"] = {
243106,
},
["Boom Bloom"] = {
243109,
},
["Rotten Emission Death Aura"] = {
243115,
},
["Haste Test"] = {
243119,
},
["Heave Cudgel"] = {
243124,
243153,
},
["Tomb of Sargeras - Thal'kiel - 01"] = {
243125,
243130,
},
["Portal Trigger 02 (Red)"] = {
243137,
},
["Happy Feet"] = {
243138,
246050,
},
["Tomb of Sargeras - Thal'kiel - 02"] = {
243141,
243142,
},
["Tomb of Sargeras - Thal'kiel - 03"] = {
243143,
243144,
},
["Tomb of Sargeras - Thal'kiel - 04"] = {
243145,
243146,
},
["Tomb of Sargeras - Thal'kiel - 05"] = {
243147,
243148,
243151,
},
["Pillar Cosmetic"] = {
243149,
},
["Tomb of Sargeras - Thal'kiel - 06"] = {
243150,
},
["Conversation - Wave Start"] = {
243162,
},
["Tomb of Sargeras - Thal'kiel - 07"] = {
243169,
243170,
},
["Tehd's Portal"] = {
243172,
},
["Old K'zlotec"] = {
243181,
243186,
},
["Hozen Vaulting DNT"] = {
243185,
},
["Bladedancer's Grace"] = {
243188,
},
["Discovered Lost Knowledge"] = {
243189,
},
["[DNT] Aluneth - Whispers About Aegwynn"] = {
243191,
243204,
243206,
243250,
243253,
243263,
243268,
},
["Agressive"] = {
243192,
243193,
243557,
243559,
},
["Intro Conversation DNT"] = {
243194,
},
["Outro Conversation DNT"] = {
243195,
},
["Guitar"] = {
243196,
350654,
},
["Odyn"] = {
243199,
},
["Ward of Legionfall"] = {
243202,
},
["Shadow Dome State"] = {
243207,
},
["Pilfered Sweeper"] = {
243222,
},
["Wrath Cannon"] = {
243211,
243235,
243437,
},
["Summon Blood Troll"] = {
243213,
},
["Scale K'zlotec"] = {
243216,
},
["World - Send General Trigger 1 To Self - 5s"] = {
243218,
},
["Field Promotion - Player Killed Enemy"] = {
243225,
},
["Field Promotion"] = {
243226,
439403,
},
["Soldier"] = {
243229,
},
["Officer"] = {
243230,
},
["Kill Credit - Activate Drop Pod"] = {
243239,
},
["A Steamy Romance Saga"] = {
243244,
},
["Stylish Eyepatch"] = {
243247,
},
["Stylish Eyepatch Tracker"] = {
243249,
},
["Mildly Amused"] = {
243256,
},
["Moderately Stirred"] = {
243258,
},
["Fairly Excited"] = {
243259,
},
["Totally Tantalized"] = {
243261,
},
["Elune's Empowerment"] = {
243262,
},
["Velen's Light"] = {
1227286,
},
["Teleport: Azuremyst Isle"] = {
243270,
247215,
247217,
},
["Aegwynn Intro RP"] = {
243273,
},
["Khadgar Spawn Cosmetic"] = {
243274,
},
["Contagion Counteragent"] = {
243277,
},
["Knock off all players from Legion Ship"] = {
243278,
243279,
},
["Cosmetic Fel Beam"] = {
243287,
},
["Cosmetic Holy Beam"] = {
243288,
},
["Fury of the Ages"] = {
243290,
},
["Beam Conflict State"] = {
243291,
},
["Fel Slicer"] = {
243292,
243295,
243296,
243297,
},
["Virtos"] = {
243308,
},
["Field Promotion - Promote Generals"] = {
243309,
},
["Teleport to Exodus Point"] = {
243310,
254664,
},
["Warfront General"] = {
243311,
},
["Stage 4 Conversation"] = {
243312,
265211,
},
["Eredar Spirits After Death"] = {
243314,
},
["Stage 2 Room 1 Conversation"] = {
243316,
},
["Bony Xuk Backup DNT"] = {
243318,
},
["Sharpen Weapon"] = {
243322,
333484,
369521,
},
["Brown Battle Bear"] = {
243323,
},
["Shadow Spirits"] = {
243329,
243330,
243331,
},
["Post Trash Explosion Effect"] = {
243332,
},
["All Phases [DNT]"] = {
243335,
},
["Portal to Forward Command"] = {
243337,
},
["Teleport to Triumvirate's End"] = {
243339,
},
["Legionfall"] = {
243341,
},
["Ship Bell"] = {
243342,
},
["Coalescing Terror"] = {
243346,
},
["Surmounting Terror"] = {
243349,
},
["Grin and Bear It"] = {
243355,
},
["Ping Player Aura - 10 seconds DNT"] = {
243368,
},
["Larry Test, Lightbloom"] = {
243372,
},
["Void Dash"] = {
243392,
276779,
276780,
},
["Shadow Snare"] = {
243395,
243396,
},
["Summon Nethershard Mass"] = {
243403,
},
["Summon Direhorn Hatchling"] = {
243426,
},
["Taeshalach's Reach"] = {
243431,
244675,
245990,
252584,
},
["Direhorn Hatchling"] = {
243432,
243434,
},
["The Beam (DNT)"] = {
243436,
},
["Whisper Trigger"] = {
243441,
243442,
},
["Vindicator's Stone Security Blast"] = {
243443,
},
["Direhorn Guardian"] = {
243445,
243446,
243447,
},
["Phase Update Aura"] = {
243449,
},
["Phase Update + Fire Event"] = {
243450,
},
["Ping Direhorn Hatchling"] = {
243453,
},
["Bug 485783 - Positioner difference depending on caster 7.2"] = {
243457,
},
["Whispers of a Frightened World Phasing"] = {
243462,
},
["Putrid Bolt"] = {
243463,
},
["Direhorn Training - Summon Vehicle"] = {
243475,
281189,
},
["Chaotic Infusion"] = {
243476,
243483,
},
["Werebear"] = {
243479,
243595,
},
["Cosmetic Shadow Sky"] = {
243480,
},
["Sholazar Guardian Conversation"] = {
243481,
243482,
},
["Night Time"] = {
243502,
},
["Shrieking Hellbat Non-Target Aura"] = {
243504,
},
["Void Presence"] = {
243508,
431239,
434208,
},
["Quest Abandon DNT"] = {
243515,
},
["[DNT] General Trigger 53"] = {
243519,
},
["Ride!"] = {
243520,
},
["Font of Light"] = {
243532,
},
["Peer Into the Void"] = {
243535,
},
["Learn Black Qiraji War Tank"] = {
243538,
},
["Teleport to Shadowguard Incursion"] = {
243543,
},
["Spirit Sight"] = {
243544,
},
["Faction"] = {
243548,
249707,
249751,
253673,
260913,
},
["Trial of Style"] = {
243549,
470923,
},
["Destroy Legion Portal"] = {
243550,
},
["Horde Grunt"] = {
243551,
281584,
},
["Holy Missiles"] = {
243555,
},
["Objective 3 Complete"] = {
243558,
},
["Q:47241 - 47244 Abandon"] = {
243562,
245123,
},
["Idle Actions DNT"] = {
243565,
},
["Cosmetic - Skull Hat DNT"] = {
243567,
},
["Carry Basket of Plants"] = {
243569,
243572,
},
["Sticky Starfish"] = {
243576,
264742,
},
["Create Speed Trigger"] = {
243583,
},
["Dungeon Finale Convo"] = {
243591,
},
["Skirmish Test Buff"] = {
243594,
},
["Cancel Aura DNT"] = {
243609,
},
["Tomb Scene [DNT]"] = {
243614,
},
["Welcome to Zuldazar"] = {
243620,
273059,
},
["Wailing Grasp"] = {
243626,
},
["Mogu Rune"] = {
243632,
248005,
},
["Teleporter Arrival"] = {
243634,
243787,
},
["Spirit Skybox"] = {
243635,
},
["Graveyard Investigated"] = {
243638,
},
["Sisters Intro Conversation"] = {
243640,
},
["Conversation Outro"] = {
243646,
243990,
246499,
249941,
250197,
},
["Eat Food"] = {
441949,
},
["Cull the Soul"] = {
243653,
},
["VPP Glide Mount Test"] = {
243676,
},
["Hold Torch"] = {
243679,
247256,
261692,
261772,
282578,
314644,
318431,
406084,
424548,
424678,
430245,
},
["Mod Scale -25% - -35%"] = {
243685,
},
["Quiver Visual"] = {
243691,
},
["Summon Read"] = {
243695,
},
["Direhorn Combat Training"] = {
243698,
},
["Summon Mace"] = {
243701,
245271,
},
["Launch Personal Phase Event"] = {
243703,
},
["Summon Abby Lewis"] = {
243704,
},
["Abby is Near"] = {
243706,
},
["Dark Grasp"] = {
243716,
243717,
343509,
343521,
345832,
},
["Snowblind"] = {
243724,
},
["Activate Cheat Death Aura"] = {
243748,
},
["Red Statue Aura"] = {
243752,
252903,
},
["Blue Statue Aura"] = {
243753,
252902,
},
["Yellow Statue Aura"] = {
243754,
252904,
},
["Zandalar Zone Choice"] = {
243756,
},
["Interact - Apply/Remove Red"] = {
243758,
243760,
252865,
252866,
},
["Blue"] = {
243761,
261138,
291522,
},
["Interact - Apply/Remove Blue"] = {
243763,
243764,
252859,
252860,
},
["Interact - Apply/Remove Yellow"] = {
243768,
252873,
},
["Interact- Apply/Remove Yellow"] = {
243769,
252872,
},
["Orange Aura Bun"] = {
243772,
},
["Green Aura Bun"] = {
243773,
},
["Purple Aura Bun"] = {
243774,
},
["Objective 3 - Ambush"] = {
243776,
},
["Hopeless Refelection Dissolve Out"] = {
243778,
},
["Credit - Agatha"] = {
243786,
},
["Bleeding"] = {
243791,
243792,
267064,
320147,
361410,
371794,
374862,
375416,
464181,
},
["Cursed Soul"] = {
243794,
243803,
243827,
243838,
243839,
243847,
243884,
247118,
287017,
353453,
},
["Fel Volcano Bomb"] = {
243796,
},
["Map Marker"] = {
243801,
},
["Map Marker (100 Yds)"] = {
243802,
},
["Temp Fire Visuals"] = {
243804,
},
["Destroying Idol"] = {
243807,
},
["Convoy Escort"] = {
243817,
},
["Summon Random Favorite Battle Pet"] = {
243819,
},
["Outro Scene (DNT)"] = {
243824,
},
["Defending Captain Longhammer"] = {
243826,
},
["Panicked Sprint"] = {
243830,
},
["Rapid Growth"] = {
243831,
243832,
246881,
282500,
319367,
347528,
353787,
353832,
353833,
353834,
},
["Feeding..."] = {
244020,
274235,
},
["The Deaths of Chromie"] = {
243836,
245930,
245947,
},
["Laser Field - Visual"] = {
243837,
246789,
},
["Summon Direhorn Juvenile"] = {
243840,
},
["Direhorn Juvenile"] = {
243841,
},
["Soul Shimmer"] = {
243844,
243845,
},
["Direhorn Training - Teleport Upon Vehicle Abandon"] = {
243848,
245697,
},
["Cursed Soul - Ping"] = {
243852,
},
["Death's Shroud"] = {
243853,
331971,
},
["1st Ambush"] = {
243854,
},
["Escort Start Trigger"] = {
243856,
},
["Safe Rune State 02"] = {
243857,
},
["Hazard Rune State 02"] = {
243863,
},
["Hazard Rune State 01"] = {
243866,
},
["Safe Rune State 01"] = {
243868,
},
["Hazard Rune State 03"] = {
243871,
},
["Safe Rune State 03"] = {
243872,
},
["Convo - 1st Ambush"] = {
243873,
},
["Firing Catapult"] = {
243874,
},
["Panicking!"] = {
243881,
442436,
},
["2nd Ambush"] = {
243882,
},
["Fly Wyvern"] = {
243885,
},
["Summon Yorrick"] = {
243887,
},
["Pool Pony Blue"] = {
243888,
347874,
347887,
347891,
},
["Summon Shadowstalker"] = {
243890,
248305,
254588,
254589,
254590,
},
["Conversation: Escort Kaja"] = {
243892,
},
["To The Other Side"] = {
243894,
243895,
244951,
},
["Teleport to Andorhal"] = {
243905,
},
["Teleport to Stratholme"] = {
243907,
302185,
321674,
},
["Teleport to Well of Eternity"] = {
243911,
246179,
},
["Pool Pony Orange"] = {
243913,
},
["Pool Pony Green"] = {
243914,
},
["REUSE ME"] = {
243916,
259865,
293073,
298610,
356884,
},
["Teleport to Wyrmrest"] = {
243918,
247195,
247992,
},
["Pterrordax"] = {
262818,
1266370,
},
["Curse of the Bound Soul"] = {
243924,
},
["Control Aura"] = {
243957,
},
["Asleep"] = {
243958,
},
["Distance Check"] = {
243959,
},
["Disturbing"] = {
243962,
299491,
346076,
},
["Alone in the Darkness"] = {
244326,
},
["Temp Torment Flame Visual"] = {
243969,
},
["Temp Torment Frost Visual"] = {
243970,
},
["Temp Torment Fel Visual"] = {
243971,
},
["Temp Torment Shadow Visual"] = {
243972,
},
["Kill Credit: Moonkin Dance Instructor"] = {
243985,
},
["Kill Credit: Moonkin Moonfire Instructor"] = {
243986,
},
["Kill Credit: Moonkin Naptime Instructor"] = {
243987,
},
["Decapitated"] = {
243993,
},
["Calmed State"] = {
243995,
},
["Dark Eruption"] = {
296753,
},
["Marking..."] = {
244009,
},
["Summon Notley"] = {
244010,
283398,
},
["Flaming Pitch"] = {
255247,
255783,
},
["Purple Dance Sticks"] = {
246218,
},
["Gateway: Xoroth"] = {
244017,
244073,
244075,
244111,
244112,
248538,
257939,
},
["Bursting Darkness"] = {
314777,
},
["Summon Void Lord Pet"] = {
244022,
253698,
},
["Command Ship Bombardment"] = {
244031,
},
["Flame Rend"] = {
244208,
},
["Naptime Instructor"] = {
244036,
},
["[DNT] General Trigger 16"] = {
244039,
},
["Marked Prey"] = {
244522,
257156,
},
["Summon Mine Cart A"] = {
244045,
},
["Summon Mine Cart B"] = {
244046,
},
["Summon Mine Cart C"] = {
244047,
},
["Mine Cart FX"] = {
244048,
},
["Soultouched"] = {
244053,
251444,
},
["Flametouched"] = {
453699,
},
["Siphon Corruption"] = {
244578,
},
["Enflame Corruption"] = {
244471,
},
["Desolate Gaze"] = {
244064,
244441,
244768,
},
["Madness of the Betrayer"] = {
244067,
},
["Weight of Darkness"] = {
244069,
244071,
244679,
254429,
254444,
340691,
},
["Molten Touch"] = {
244072,
244084,
244086,
244095,
249119,
249241,
},
["Physical Realm"] = {
244074,
},
["Moonfire Instructor"] = {
244076,
},
["Dance Instructor"] = {
244079,
},
["Creature - Summon Direhorn Hatchling"] = {
244080,
},
["Shimmering Aura"] = {
244081,
},
["Physical Realm (Cosmetic)"] = {
244087,
},
["Screen Shake"] = {
244088,
345525,
362049,
419124,
423303,
425482,
437959,
472050,
1226538,
1245710,
1251161,
1251162,
1251163,
1308245,
},
["Eredar Brute After Death"] = {
244090,
},
["Mine Cart FX End"] = {
244096,
},
["Thick Plating"] = {
244101,
},
["Warfronts - Barrens - Day Manager"] = {
244102,
},
["Summon Rifu"] = {
244104,
},
["Consuming Sphere"] = {
244107,
244115,
244159,
},
["Direhorn Training - Reset Course"] = {
244117,
},
["Memento of Tyrande"] = {
244120,
},
["Worm State"] = {
244121,
},
["Kill Credit - Beacon Placed"] = {
244123,
},
["Conversation - Notley Grabbed"] = {
244127,
},
["Gateway: Rancora"] = {
244129,
244136,
244137,
244138,
244139,
248539,
257941,
},
["Consuming Detonation"] = {
251366,
},
["Bwu'ja Inspired"] = {
244140,
},
["Enter Pod"] = {
244141,
},
["Hostile Skies"] = {
244143,
},
["Gateway: Nathreza"] = {
244144,
244145,
244146,
244148,
244149,
248537,
257942,
},
["Moonkin Hatchlings"] = {
244151,
244155,
244157,
244158,
},
["Molten Flare"] = {
244160,
244162,
244169,
},
["7.2.5 Raid World Boss - Bonus Roll Prompt"] = {
244164,
244165,
244166,
244182,
244183,
244184,
},
["Abandon - Q47242"] = {
244167,
244462,
244463,
},
["7.2.5 Raid World Boss Bonus Roll"] = {
244168,
244170,
244171,
244185,
244186,
244187,
},
["Targeting Prox Dummy"] = {
244173,
244181,
},
["Air Drop"] = {
291874,
291880,
291916,
291918,
291922,
291930,
361595,
361596,
371090,
381677,
384380,
},
["Faction Override (Purple Team)"] = {
244192,
},
["Faction Override (Gold Team)"] = {
244196,
},
["Run Speed Rune"] = {
244198,
468984,
1285615,
},
["Necropolis Summon Bwu'ja"] = {
244201,
},
["Soothing Lilybud"] = {
244203,
251122,
},
["Clearing Scene"] = {
244285,
},
["Foe Breaker"] = {
244291,
245458,
256224,
258686,
},
["Velen Escort 2"] = {
244295,
},
["Convo - 2nd Ambush"] = {
244306,
},
["Splintering Charge"] = {
244307,
245718,
245719,
},
["Teleport to Deadmines"] = {
244311,
},
["Forging Strike"] = {
244312,
254919,
257978,
},
["Fire Mine"] = {
244313,
},
["Portal: Xoroth"] = {
244393,
254507,
254508,
},
["Spirit Trap"] = {
244322,
244323,
1287156,
},
["Eyes of the Shadowhunter"] = {
244324,
},
["Summon Rokhan"] = {
244325,
262138,
262139,
262140,
285776,
285777,
},
["Is Camp Contested"] = {
244333,
244702,
244703,
},
["3rd Ambush"] = {
244334,
},
["Lightning Glow"] = {
244339,
},
["Inspect"] = {
244342,
258116,
395870,
396032,
410189,
412632,
},
["Throw Toy"] = {
244343,
},
["End Trigger"] = {
244347,
},
["Trespassing"] = {
244350,
1245416,
1245761,
},
["Necropolis Maintain Bwu'ja"] = {
244351,
},
["Barrier Destroyed"] = {
244380,
},
["Despawn All"] = {
244382,
262561,
272567,
276080,
283351,
296987,
445908,
},
["Stinging Brambles"] = {
244384,
},
["Psychic Scarring"] = {
253417,
},
["Fel Injector"] = {
244390,
244414,
},
["Barrier Is Breaking"] = {
244394,
245192,
},
["Searing Barrage"] = {
244395,
244398,
246360,
246368,
246369,
454868,
},
["Decimation"] = {
244399,
245338,
245768,
245790,
246686,
246691,
252793,
252798,
387176,
387180,
454873,
456985,
},
["Portal: Nathreza"] = {
244401,
254514,
254515,
},
["Portal: Rancora"] = {
244404,
244730,
254510,
254511,
},
["Training Course Finale"] = {
244413,
},
["Direhorn Training - Course Complete"] = {
244417,
},
["Chaos Pulse"] = {
257976,
257977,
},
["Umbra Shift"] = {
247576,
274665,
},
["Direhorn Training - Update Auras"] = {
244446,
},
["Platform: Nexus"] = {
244450,
},
["Carry Wood"] = {
244453,
258648,
268469,
329640,
},
["Platform: Xoroth"] = {
244454,
244455,
251144,
},
["Credit - Captain Read"] = {
244456,
},
["Interacting with Wardkeeper Malo"] = {
244461,
},
["Enflamed"] = {
248815,
413488,
},
["Dismissed"] = {
244474,
},
["Null Palm (DEPRECATED)"] = {
244479,
244483,
244503,
},
["Credit - Quartermaster Notley"] = {
244482,
},
["Credit - Ensign Yorrick"] = {
244484,
},
["Credit - Lieutenant Mace"] = {
244485,
},
["Direhorn Training - Complete"] = {
244491,
},
["Moonkissed Antidote"] = {
247409,
},
["Grid Test"] = {
244498,
},
["Kill Credit - Training Course Complete"] = {
244499,
},
["Manapoof Link: Westfall"] = {
244502,
},
["Manapoof Link: Wailing Caverns"] = {
244506,
},
["Sorority of the Sargerei"] = {
244509,
},
["Calming Wave"] = {
244510,
},
["Platform: Rancora"] = {
244512,
244515,
251145,
},
["Platform: Nathreza"] = {
244513,
245055,
251146,
},
["Void Infested"] = {
244519,
251649,
296692,
300204,
304166,
307279,
},
["Convo - Walk Through Gate"] = {
244520,
},
["Vis Prevention"] = {
244521,
},
["Vis Prevention - Cancel"] = {
244523,
},
["Ceremonial Drum"] = {
244524,
244527,
244528,
},
["Rastakhan Greeting"] = {
244534,
258384,
},
["Rastakhan Throne Approach Conversation"] = {
244535,
},
["Questgiver"] = {
244542,
},
["Summon Prickly Fruit"] = {
244545,
},
["Mortal Strike Test"] = {
244546,
},
["Chromie"] = {
244549,
},
["The Future!"] = {
244550,
},
["Blessing of Akunda - TEMP"] = {
244553,
},
["Soul Remnant Death"] = {
244558,
},
["Q: 47248 Accepted"] = {
244564,
},
["Q: 47248 Objective"] = {
244565,
},
["Love is to die completed"] = {
244568,
244569,
},
["Drum of Spirits"] = {
244573,
},
["Cosmetic - Raptor Plushie Hat DNT"] = {
244577,
},
["Siphoned"] = {
248819,
392253,
},
["Void Sludge"] = {
1251533,
1251534,
},
["Desolate Path"] = {
244589,
244831,
},
["Credit - Escape into Gol Inath"] = {
244592,
},
["Challenge"] = {
244594,
283789,
459803,
},
["Dark Expulsion"] = {
358241,
1290434,
},
["Coalesced Void"] = {
244602,
246139,
1277350,
},
["Coalesced Void Spawn In"] = {
244603,
},
["Ryuli - Clone Prevention Aura"] = {
244604,
},
["Ryuli Area Trigger Aura"] = {
244605,
},
["[DNT] - Credit Ritualists Dead"] = {
244606,
},
["Summon Spirit - Drum Beat"] = {
244609,
},
["DEBUG"] = {
244611,
},
["Everburning Flames"] = {
245211,
245277,
},
["Raise Shield"] = {
244617,
},
["Hold Polearm Upright"] = {
244622,
},
["Fusillade"] = {
257257,
},
["Soul Empowerment"] = {
338924,
347054,
347055,
347058,
353744,
356854,
},
["Foresight"] = {
342968,
345324,
345345,
384861,
384862,
384863,
384864,
384865,
},
["Fixate Phase Aura"] = {
244646,
},
["Summon Revenant"] = {
244652,
244654,
244655,
257680,
},
["Mask of Gee'dae"] = {
244658,
},
["Legion Cruiser Cosmetic"] = {
244660,
},
["Send Event: Alleria Appears"] = {
244662,
},
["Calming Crystal Draenei Spawn"] = {
244666,
},
["Boss DEBUG Script"] = {
244669,
},
["Vision of Gee'dae"] = {
244671,
},
["Slowing Sands"] = {
244672,
244707,
244726,
377838,
},
["Alleria Peers into the Void"] = {
244673,
250677,
},
["Debug Weather"] = {
244674,
},
["Transport Portal"] = {
244687,
244692,
244706,
245485,
245486,
246192,
246194,
},
["[DNT] - Credit Talk To Tokka"] = {
244683,
},
["[DNT] - Credit Talk To Javani"] = {
244685,
},
["Taeshalach Technique"] = {
244688,
256208,
},
["Kill Credit - Inspect Abandoned Altar"] = {
244691,
},
["Wake of Flame"] = {
247158,
254257,
},
["Zeroing In"] = {
244696,
},
["Energy Gain"] = {
244697,
280467,
280557,
280572,
382062,
396431,
404561,
408411,
408446,
409574,
409579,
422983,
440613,
445999,
464949,
1217173,
},
["Kill Credit - Inspect Naaru Figurine"] = {
244698,
},
["Teleport To Scenario DNT"] = {
244700,
},
["Kill Credit - Inspect Wall Scrawling"] = {
244701,
248862,
},
["Calming Beam Helper Version"] = {
244708,
},
["Summon Lightforged Battery"] = {
244710,
255314,
255315,
},
["Q: 47250 Accepted"] = {
244715,
244723,
},
["Kil'jaeden Outro"] = {
244719,
246240,
},
["AI Cast - Unlocking"] = {
244720,
244727,
244873,
244876,
},
["Umbral Ejection"] = {
244731,
244732,
1272074,
1286735,
1286736,
},
["Torment of Khaz'goroth"] = {
244733,
250333,
259066,
},
["Piercing Light"] = {
244738,
254303,
254312,
278236,
288488,
289128,
},
["Torment of Norgannon"] = {
244740,
250334,
259069,
},
["Enter Zo'bal"] = {
244741,
},
["Drekal Is Near"] = {
244746,
},
["Summon Drekal"] = {
244747,
248832,
},
["Shadow Hunting"] = {
244749,
246658,
},
["Howling Dark"] = {
245538,
},
["Flight to Zul'jan"] = {
244752,
269365,
},
["Arkhaan's Prayers"] = {
244754,
244755,
244757,
244759,
244760,
244822,
},
["Torment of Golganneth"] = {
244756,
249793,
259070,
},
["Gallywix & Nathanos Conversation - Zocalo"] = {
244765,
},
["Soulbound Begin"] = {
244766,
},
["Umbral Tentacles"] = {
244769,
},
["Summon Tentacles"] = {
244770,
245038,
},
["Summon Tentacle Immunity"] = {
244771,
},
["Remove Summon Tentacle Immunity"] = {
244772,
},
["Snapping Slice"] = {
244776,
260651,
388897,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Loot - Boss 01"] = {
244777,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Loot - Boss 02"] = {
244778,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Loot - Boss 03"] = {
244779,
},
["Area Farclip Override"] = {
244780,
245258,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Loot - Boss 04"] = {
244781,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Prompt - Boss 01"] = {
244782,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Prompt - Boss 02"] = {
244783,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Prompt - Boss 03"] = {
244784,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Prompt - Boss 04"] = {
244786,
},
["Rokhan Talking Head"] = {
244788,
},
["Direhorn Training - Vehicle Abandon - Ping Controller"] = {
244791,
},
["\"Your Next Move\" OnAbandon"] = {
244796,
},
["Hatchling Hitchhikers"] = {
244797,
},
["Blackening Inferno"] = {
244798,
244801,
},
["Anim Replacement - New Drunk"] = {
244807,
282999,
},
["Everybody Scream AoE Dummy"] = {
244815,
},
["Nether Gale"] = {
244834,
},
["Pulsing Void"] = {
244841,
244842,
244843,
428428,
},
["8.0 Town Crier - Offhand Scroll"] = {
244848,
274049,
},
["8.0 Town Crier - Offhand Scroll Open"] = {
244851,
274048,
},
["Caustic Detonation"] = {
244864,
},
["Shattering Smite"] = {
244854,
244857,
244858,
},
["8.0 Carry Barrel New Anim"] = {
244863,
},
["Knockdown Area Trigger Ping Creator"] = {
244865,
},
["Knockdown Area Trigger"] = {
244866,
252305,
},
["8.0 Carry Sack New Anim"] = {
244867,
},
["Scrubbing Floor (w/ brush + bubbles)"] = {
244868,
314143,
},
["Q47529 Abandon"] = {
244871,
},
["8.0 Carry Crate New Anim"] = {
244874,
303500,
},
["Reckless Lunge"] = {
244884,
244885,
},
["Corrupt Aegis"] = {
244894,
},
["Update Interactions DNT"] = {
244897,
},
["Precision Shot"] = {
244900,
428377,
},
["Felshield Emitter"] = {
244902,
255140,
},
["Activate Felshield"] = {
244907,
},
["Felshield"] = {
1217415,
1217989,
},
["Leech Essence"] = {
244918,
},
["Conversation: Into the Dunes"] = {
244919,
246649,
246651,
246652,
246665,
280354,
},
["Hellfire Rune Visual"] = {
244921,
},
["Umbral Lasher Base Visual"] = {
244924,
},
["Felsilk Wrap"] = {
244942,
244946,
244948,
},
["Void Warp"] = {
244934,
244940,
1242840,
1282348,
},
["Summon Empowered Tentacles"] = {
244943,
},
["Summon Pyromancer"] = {
244944,
},
["Summon Defender"] = {
244947,
318031,
},
["Grand Entrance"] = {
244950,
330708,
330709,
454769,
},
["Wailing Wall"] = {
244953,
244955,
245001,
},
["Reinforcements Counter"] = {
244958,
},
["Slithering Plains"] = {
244960,
244961,
},
["Soul Be Going On"] = {
244963,
},
["Draggin' Wagon"] = {
244964,
},
["Void Core"] = {
244965,
},
["Succumb to the Darkness"] = {
244968,
},
["Given to the Void"] = {
244970,
},
["Soul Orb"] = {
244977,
},
["Soul Absorbed"] = {
244978,
},
["Mounting Check Aura"] = {
244981,
},
["Enable PvP Talents"] = {
244983,
},
["Azerite Credit"] = {
244990,
},
["Plant Bomb Trigger"] = {
244995,
246354,
246355,
246356,
},
["Kill Bat Trigger"] = {
244997,
},
["Plant Bomb Override"] = {
245003,
},
["Void Tentacle Proc"] = {
245006,
},
["Slippery Peel"] = {
245009,
},
["Brewmaster's Balance"] = {
245013,
},
["Nazmir loa Choice"] = {
245019,
},
["Shadow Summon"] = {
245020,
},
["Withering Fire"] = {
245292,
466990,
},
["Gathering Void"] = {
245028,
249346,
1266823,
},
["Power Chords"] = {
245031,
245032,
245140,
},
["Mind Blown"] = {
245034,
288933,
},
["Summon Ember"] = {
245042,
245056,
},
["Blood Dissolve In"] = {
245044,
292316,
324504,
},
["Cosmetic - Raptor Eating - DNT"] = {
245047,
},
["Heal Gryphon"] = {
245048,
},
["Create Army of the Light Codebook"] = {
245051,
},
["Call the Shadow"] = {
245052,
245054,
},
["Create 2nd Missive"] = {
245053,
},
["Dark Destruction"] = {
245059,
},
["Casual Fan"] = {
245063,
},
["Serious Fan"] = {
245065,
},
["Hardcore Fan"] = {
245066,
},
["Engorged"] = {
335367,
1240377,
1285031,
},
["Shadowscar"] = {
245077,
245151,
},
["Dismiss Urchin Wagon"] = {
245084,
},
["Water Boss Cosmetic"] = {
245091,
},
["Dusty"] = {
245092,
},
["Releasing Spirit"] = {
254041,
},
["Number One Fan"] = {
245102,
},
["Cloying Shadows"] = {
245104,
},
["Stage Dive"] = {
245105,
246701,
246702,
470094,
470095,
470099,
470100,
},
["Shift"] = {
245106,
245107,
245109,
245390,
346613,
346614,
1223215,
1223229,
1223231,
1223255,
1223256,
1223303,
1223309,
1223377,
1223411,
1234796,
1234814,
1234818,
1242880,
},
["Shattering Slam"] = {
447204,
447232,
447243,
1233583,
},
["[DNT]Conversation - Post Fight With Jhasan"] = {
245110,
},
["[DNT] - Credit Rescue Mutumba"] = {
245112,
},
["Receiving Message"] = {
245120,
},
["Abandon - Q47241 - 47244"] = {
245122,
},
["Cannon Chooser"] = {
245124,
},
["Transform Invisible Cannon"] = {
245125,
},
["Rise, Antaen"] = {
245132,
},
["Cursed Treasure of Zem'lan"] = {
245147,
},
["In the Crowd"] = {
245148,
},
["Yeaaaah"] = {
245152,
},
["Woooh Yeah!"] = {
245154,
},
["Whooooooah!"] = {
245155,
},
["Kill Credit TK Lahzarrun"] = {
245158,
},
["Entropic Mine"] = {
245159,
245161,
245304,
257262,
},
["Bass"] = {
245160,
},
["Oppressive Gloom"] = {
245240,
},
["Fragment of Despair"] = {
245164,
245165,
1261647,
},
["Set Vignette Record Override Points DNT"] = {
245171,
},
["Void Tear Open"] = {
245176,
},
["Intro Convo DNT"] = {
245182,
},
["On Wyrmrest"] = {
245183,
},
["Crash Targeting Aura"] = {
245187,
},
["Create Slippery Peel"] = {
245195,
},
["Void Sky"] = {
245196,
1296936,
},
["Void Tendrils 01"] = {
245197,
},
["Void Tendrils 02"] = {
245198,
},
["Sunfire Dive"] = {
245199,
},
["Ping Mace"] = {
245201,
},
["Void Tendrils 03"] = {
245202,
},
["Void Tendrils 04"] = {
245203,
},
["Crossing Over"] = {
245205,
245213,
250841,
},
["Void Decimation"] = {
245206,
},
["Attack2H"] = {
245207,
},
["Send Portal Open Event"] = {
245209,
},
["Dummy Ping Boss"] = {
245210,
},
["Boss Stalker Transform"] = {
245212,
},
["Crash Targeting Aura (No Players)"] = {
245216,
},
["Cannon Shield State"] = {
245222,
},
["Assume Command"] = {
245227,
245229,
},
["Soulbound - Mambu"] = {
245232,
},
["From the Void"] = {
245235,
245236,
247911,
},
["Void Despair Visual Aura"] = {
245238,
},
["Remnant of Anguish"] = {
245241,
249057,
1263543,
1263544,
1263545,
},
["Dark Resonance"] = {
245246,
307357,
},
["Cancel Void Walking"] = {
245248,
253034,
},
["Tea Party"] = {
245251,
},
["Kill Credit: Any Cannon Destroyed"] = {
245252,
255261,
255262,
},
["Deathly Pallor"] = {
245255,
},
["Prophet's Wrath"] = {
245262,
246222,
},
["Harvesting..."] = {
245269,
},
["Mace Vis Controller"] = {
245273,
},
["Mace Vis Controller Cancel"] = {
245274,
},
["Void Trap"] = {
245278,
245873,
246027,
470698,
},
["Credit - Crossbows Active"] = {
245279,
},
["Void Collapse"] = {
245280,
245282,
245347,
309466,
309771,
},
["Chromie RP: All Convos Done"] = {
245283,
},
["Mining Pick"] = {
245284,
},
["Empowered Annihilation"] = {
245288,
},
["Empowered Decimation"] = {
245294,
},
["Event - Guards Attack"] = {
245297,
},
["Create Arena Trigger"] = {
245306,
265940,
},
["Storm of Darkness"] = {
252861,
},
["Suspicious"] = {
245308,
309746,
338580,
},
["Pouring Tea"] = {
245309,
},
["GDI Pedestal - Cloth Vendor"] = {
245311,
},
["Q: 47248 Guranteed Urn"] = {
245318,
},
["Hanged"] = {
245319,
},
["GDI Pedestal - Leather Vendor"] = {
245320,
},
["GDI Pedestal - Mail Vendor"] = {
245321,
},
["GDI Pedestal - Plate Vendor"] = {
245322,
},
["GDI Pedestal - Trinket Vendor"] = {
245323,
},
["GDI Pedestal - Accessories Vendor"] = {
245324,
},
["GDI Pedestal - Legendary Vendor"] = {
245326,
},
["Metal Health"] = {
245327,
},
["Nether Shift"] = {
1223426,
},
["Fel Orb Shield"] = {
245334,
},
["Holy Bombardment"] = {
245335,
},
["GDI Pedestal - Relic Vendor"] = {
245339,
},
["GDI Pedestal - General Vendor"] = {
245340,
},
["GDI Pedestal - Enchants Vendor"] = {
245341,
},
["Feed Moonkin Hatchling (Visual)"] = {
245342,
},
["Feed Moonkin Hatchling (Visual - Poo)"] = {
245345,
},
["Titanic Focus"] = {
245346,
245704,
245825,
251086,
},
["Ancient Troll Spirit - Visual"] = {
245352,
},
["GDI Pedestal - Tier Vendor"] = {
245353,
},
["Headhunter Jo Aftermath"] = {
245356,
},
["Growing Despair"] = {
245360,
245362,
329619,
},
["Void Well"] = {
245361,
245365,
245373,
},
["Tally Scores"] = {
245363,
},
["Grand Barrage"] = {
245366,
245368,
},
["Collect Glowfly"] = {
245367,
340097,
},
["Banner Offhand"] = {
245369,
},
["Darkfall Ridge"] = {
245370,
245371,
250546,
250547,
},
["Timewalking Artifact Mod"] = {
245372,
},
["Blood Spirit Cosmetic Spell with Hover"] = {
245374,
},
["Near Boat Trigger"] = {
245380,
},
["Toxic Blade"] = {
257281,
},
["Naaru's Lament"] = {
245393,
248535,
},
["Mark for Attack!"] = {
245398,
},
["Attack!"] = {
245399,
245400,
277702,
292151,
292154,
354339,
392274,
392290,
392428,
392431,
392433,
432511,
444424,
1233584,
1262291,
},
["Credit - Captain Denholm"] = {
245401,
},
["Conversation - Enter Drustvar"] = {
245407,
},
["Destroying Soul Jar"] = {
245409,
},
["Summon Training Controller"] = {
245427,
},
["Patch - Mod Aura Vision - Quest Zone-Specific 1"] = {
245428,
},
["Maintain Controller Bunny"] = {
245429,
},
["Channeled Spell (Template)"] = {
245430,
},
["Patch Stand"] = {
245432,
},
["Summon Combat 1 Entry Gate"] = {
245433,
},
["Cancel Aura and Update Phase"] = {
245434,
},
["Open Combat 1 Entry Gate"] = {
245435,
},
["Summon Combat 1 Exit Gate"] = {
245436,
},
["Billboard RP"] = {
245441,
},
["Conversation - Billboard"] = {
245443,
},
["Infernal Tower 1"] = {
245447,
},
["Summon Devilsaur"] = {
245450,
267282,
},
["Training Course - Ping Devilsaur & Handlers"] = {
245454,
},
["Dispel Action"] = {
245455,
},
["Throw Frost Trap"] = {
245456,
245457,
},
["Summon Handler 1"] = {
245460,
},
["Summon Finale Handler"] = {
245461,
},
["Summon Handler 3"] = {
245462,
},
["Making Offering To Frog Loa"] = {
245464,
},
["Searching for Zulsan"] = {
245465,
},
["Zulsan Summoned"] = {
245466,
},
["Sand Pile"] = {
245476,
280298,
280357,
280414,
280471,
},
["Storm's Strike"] = {
388979,
389812,
},
["Aegwynn Intro Conversation"] = {
245480,
},
["Dark Experimentation"] = {
245483,
252680,
252681,
252683,
252684,
252685,
},
["[DNT] Frog Loa Offering Event Tracking Aura"] = {
245488,
},
["Shadow Dissolve In (Slow)"] = {
245490,
},
["Release Glowflies"] = {
245491,
},
["GDI Pedestal - Keystone Vendor"] = {
245492,
},
["Ethereal Beam"] = {
245493,
461141,
1227306,
1245450,
},
["Offering Event Failed"] = {
245494,
},
["Trigger Remove Stack of Throw Meat"] = {
245496,
},
["Trigger Remove Stack of Release Glowflies"] = {
245497,
},
["Dragon Crash"] = {
245501,
245503,
},
["Remove Stack of Offering Event Aura"] = {
245502,
},
["Lightning Trapped"] = {
245507,
},
["Infernal Tower Visual"] = {
245508,
},
["Corrupting Void"] = {
246591,
284395,
},
["Umbral Empowerment"] = {
245512,
245519,
},
["Decimator Cannon Eject"] = {
245515,
},
["Reset Encounter"] = {
245516,
},
["Update Phase - Delay 10s"] = {
245521,
399010,
},
["Annihilator Cannon Eject"] = {
245527,
},
["[DNT] Trigger Remove Meat"] = {
245528,
},
["[DNT] Trigger Remove Flies"] = {
245529,
},
["Update Phase - SendEvent + UpdatePhase"] = {
245531,
},
["Cosmetic Transform"] = {
245534,
253847,
253853,
},
["Lich Aura"] = {
245535,
},
["Unsummon Escort"] = {
245536,
},
["Chromie Interact OK"] = {
245539,
},
["Fel Adaptation"] = {
245542,
},
["GDI Pedestal - Teleport NPC"] = {
245545,
},
["50,000 Gold"] = {
245547,
},
["GDI Pedestal - Gold Vendor"] = {
245548,
},
["Head Bash"] = {
245549,
},
["[DNT] Summon a Bunch of Glowflies"] = {
245553,
},
["[DNT] Trigger Throw Meat Visual"] = {
245554,
},
["[DNT] Throw Meat Visual"] = {
245555,
},
["Open Combat 1 Exit Gate"] = {
245560,
},
["Aggressive Blow"] = {
245561,
},
["Queue for Timewalking: Black Temple"] = {
245562,
},
["Play Bite"] = {
245563,
},
["Smash Reade"] = {
245564,
},
["Close Combat 1 Entry Gate"] = {
245567,
},
["Krokuun"] = {
245568,
245569,
},
["Lightforged Beacon Arrival"] = {
245570,
},
["Smash Others"] = {
245576,
},
["Dreadlord Aura"] = {
245577,
},
["Satyr Aura"] = {
245578,
},
["Void God Aura"] = {
245579,
},
["Player Check Aura"] = {
245580,
},
["Flames of Taeshalach"] = {
245581,
245582,
245583,
},
["Close Combat 1 Exit Gate"] = {
245589,
},
["Energetic Rip"] = {
245591,
},
["AI Regen / Crit"] = {
245594,
264071,
281824,
284397,
292578,
292657,
292758,
292780,
295235,
295334,
296952,
297414,
413873,
420130,
420181,
430526,
430779,
458019,
472912,
1232713,
},
["Pyresoul Rune Visual"] = {
245596,
},
["Pyresoul Cannon"] = {
245598,
},
["Imploding Collapse"] = {
245599,
245602,
},
["Accelerated Aggression"] = {
245600,
247750,
247760,
247902,
247904,
},
["Umbral Bolt"] = {
1275583,
},
["Dragon's Determination"] = {
245604,
},
["Chrono Charisma Passive"] = {
245607,
247099,
},
["Cover Spell"] = {
245608,
250053,
250055,
250057,
250059,
254449,
255054,
255132,
256868,
273838,
282783,
282791,
283571,
283763,
283879,
296098,
307173,
314705,
},
["Broken Shore Treasure Daily [DNT]"] = {
245609,
},
["Coins of Air"] = {
245645,
},
["Island Complete"] = {
245618,
},
["Ceiling Spider Descend"] = {
245624,
},
["Whirling Saber"] = {
245630,
246486,
},
["Cosmetic - Question Mark White"] = {
245633,
},
["Purple Team Alliance"] = {
245635,
},
["Absolved"] = {
245637,
},
["Shuriken Combo"] = {
245639,
245640,
},
["Void Rage"] = {
245647,
},
["Snakes in a Crate"] = {
245654,
},
["Arcing Void"] = {
245655,
},
["Placing Tablet"] = {
245666,
245667,
245668,
245669,
245670,
},
["Dark Shadow"] = {
245687,
},
["Hold Oar"] = {
245690,
250943,
278111,
},
["Summon Breakable Barrier 1"] = {
245695,
},
["Door Visuals"] = {
245696,
249432,
},
["Legion Assault Scenario Quest Reset [DNT]"] = {
245699,
245700,
245701,
245702,
},
["Ruinous Strike"] = {
246660,
246671,
254578,
254579,
},
["Direhorn Training - Vehicle Abandon"] = {
245711,
},
["Cancel Infusions"] = {
245713,
},
["Summon Breakable Barrier 2"] = {
245714,
},
["Open Barrier"] = {
245716,
245717,
},
["Dump Auras"] = {
245726,
252910,
},
["Direhorn Training - Clear Quest"] = {
245733,
},
["Dark Withering"] = {
245735,
},
["Void Rend"] = {
245736,
254583,
},
["Stylish!"] = {
245743,
},
["Full Strength"] = {
245759,
},
["Nomi Snacks Visual"] = {
245761,
},
["Essence of the Lifebinder"] = {
245764,
253875,
},
["Void Clash"] = {
245773,
},
["Dark Break"] = {
245774,
},
["Starting Line Fireworks"] = {
245776,
},
["Pod Spawn Transition Cosmetic Missile"] = {
245777,
245785,
},
["Umbral Effusion"] = {
245778,
},
["Surge of Life"] = {
245781,
245782,
245786,
253874,
254506,
255079,
},
["Dark Shift"] = {
245783,
245784,
254070,
254071,
254072,
},
["Hardened Defenses"] = {
245788,
},
["Pod Retreat Transition Cosmetic Missile"] = {
245791,
245793,
},
["Void Harpoon"] = {
245795,
245796,
},
["Ravaging Darkness"] = {
245800,
245801,
245802,
},
["Umbral Flanking"] = {
245819,
245820,
245821,
245829,
245837,
247245,
247246,
},
["Sean's Test Spell"] = {
245828,
},
["Power of the Frog Loa"] = {
245831,
245832,
265126,
265128,
},
["Jump Off"] = {
245833,
265670,
274956,
},
["Broken Shore Nether Portal onDeath [DNT]"] = {
245834,
245846,
},
["Umbral Flanking Immunity"] = {
245840,
},
["Ticker Timer"] = {
245845,
},
["Cancel Ticker Timer"] = {
245847,
},
["Launch Emerald Dragonshrine Quest"] = {
245850,
},
["Belly Smash"] = {
245852,
245855,
},
["Quest Launch: Fangcaller Sk'eth"] = {
245867,
},
["Dark Leap"] = {
273657,
324842,
324849,
1215313,
},
["Wreck of the Libation"] = {
245876,
245878,
},
["Devastator Blast"] = {
245879,
248395,
252097,
},
["Planetary Shift"] = {
245881,
245887,
249347,
},
["Electrocuting Strike"] = {
245884,
},
["The Libation's Landing - Abandon"] = {
245893,
},
["Fel Channel Omni"] = {
245899,
248706,
},
["Spectral Army of Norgannon"] = {
245904,
},
["Point Jump"] = {
245925,
245929,
245974,
245976,
},
["Grand Strike"] = {
245932,
245986,
},
["Fury of Golganneth"] = {
245933,
246488,
246739,
246769,
},
["Kruul's Resolve"] = {
245941,
},
["Shoddy Parachute"] = {
245942,
245943,
},
["Broken Shore Nether Portal Daily [DNT]"] = {
245944,
},
["Rapid Decompression"] = {
245946,
245950,
245954,
},
["World Boss Damage Reduction"] = {
245948,
1308596,
1308726,
},
["Reckless Descent"] = {
245952,
},
["Teleport Disconnected Highmountain Scenario Player"] = {
245959,
},
["[DNT] General Trigger 1 If Quest Complete"] = {
245961,
},
["Red Dragonshrine Gossip Complete"] = {
245962,
},
["Black Dragonshrine Gossip Complete"] = {
245963,
},
["Green Dragonshrine Gossip Complete"] = {
245964,
},
["Blue Dragonshrine Gossip Complete"] = {
245965,
},
["Dispel Illusion"] = {
245966,
312596,
312616,
312701,
312716,
315737,
321213,
321435,
},
["Rickety Plank"] = {
245968,
279979,
279980,
279982,
279985,
},
["Cup of Water"] = {
245972,
},
["Two Cups of Water"] = {
245975,
},
["Direct Runners"] = {
245979,
245980,
1279528,
},
["Hunted Phase Aura"] = {
245982,
},
["Dark Shroud"] = {
260237,
},
["Arcane Orb Deflection"] = {
246005,
},
["From the Fel"] = {
246009,
},
["Arcane Orb Volleyball 1"] = {
246010,
},
["Arcane Orb Volleyball 2"] = {
246011,
},
["Restore Health"] = {
246012,
357514,
},
["Umbral Shroud Removal"] = {
246013,
},
["Summon Captured Loot"] = {
246015,
},
["Captured Loot Visual"] = {
246017,
246018,
246020,
},
["Broken Bottle"] = {
246021,
279087,
},
["8.0 Town Crier - Bell and Scroll"] = {
246022,
},
["Training Course - Ping Devilsaur"] = {
246024,
},
["Direhorn Combat Training - Immunity"] = {
246028,
},
["Crystal Matrix"] = {
246031,
},
["Spirit Rune"] = {
246033,
},
["[DNT] General Trigger 99"] = {
246040,
262416,
1244115,
},
["Generic - Instakill Self - Bloody"] = {
246041,
},
["Kill Credit Speak to Romuul"] = {
246044,
},
["Kill Credit Vindicator's Stone History"] = {
246045,
},
["Essence Consumption"] = {
246047,
247784,
},
["Eredar Spirit Death State"] = {
246059,
},
["Brawler's Purse - Splat"] = {
246061,
},
["Brawler's Purse - The Bear and the Lady Fair"] = {
246064,
},
["Brutal Wildlife"] = {
246066,
},
["Brawler's Purse - Big Badda Boom"] = {
246067,
},
["Brawler's Purse - Ty'thar"] = {
246068,
},
["Race Gate Fireworks"] = {
246069,
1279765,
},
["Finish Line Fireworks"] = {
246070,
},
["Brawler's Purse - Razorgrin"] = {
246071,
},
["Artillery Setup"] = {
246076,
},
["Summon Artillery"] = {
246078,
272111,
},
["Brawler's Purse - Grandpa Grumplefloot"] = {
246080,
},
["Applying Salve"] = {
431794,
1238193,
},
["Brawler's Purse - Mecha-Bruce"] = {
246099,
},
["Brawler's Purse - Dippy & Doopy"] = {
246100,
},
["Reverse Ride ARTILLERY SPECIAL"] = {
246101,
},
["Ride Artillery"] = {
246102,
},
["Brawler's Purse - Ro-Shambo"] = {
246104,
},
["Brawler's Purse - Blingtron 3000"] = {
246106,
},
["Felslate Anchor - Cancel Aura"] = {
246107,
},
["Brawler's Purse - Mingus Diggs"] = {
246108,
},
["Hold Bouquet"] = {
246112,
},
["Naga Credit Dummy"] = {
246114,
},
["Bestial Rage"] = {
246116,
},
["Brawler's Purse - Blind Hero"] = {
246119,
},
["Item - Hunter T20 Beast Mastery 2P Bonus Driver"] = {
246126,
},
["Deadly Whirl"] = {
246127,
},
["God Ray"] = {
246130,
},
["Null Palm"] = {
246133,
246135,
259982,
},
["Beam Down"] = {
246141,
246866,
},
["Cover Spell - Delay Event"] = {
246142,
},
["Kill Credit - Event"] = {
246143,
},
["Stableing"] = {
246145,
},
["Felbat Swarm"] = {
246160,
},
["Gaze of Destruction"] = {
246171,
},
["Might of Argus"] = {
246172,
},
["Vile Wrath"] = {
246173,
},
["Haywire Crystal"] = {
246174,
246184,
},
["Fel Eruption Channel"] = {
246176,
},
["Teleport to Queen Azshara's Throne"] = {
246178,
},
["Ping Artillery - Cluster"] = {
246181,
},
["Goldtusk Visions"] = {
246186,
},
["Teleport to Kil'jaeden"] = {
246189,
},
["Deathnote Reaper"] = {
246191,
},
["Ping Artillery - AP"] = {
246200,
},
["Azerite Empowered Shell"] = {
246203,
},
["Brawler's Purse - Klunk"] = {
246212,
},
["Holy Barrage"] = {
246214,
246219,
246254,
},
["Performance Echo"] = {
246215,
},
["Grobathan Credit Dummy"] = {
246217,
},
["Item - Mage T20 Arcane 4P Bonus"] = {
246225,
},
["Summon Water"] = {
246232,
},
["Alleria Wave Event Starter Conversation"] = {
246234,
},
["Naxxy Cosmetic"] = {
246238,
246239,
},
["Infernal Tower 2"] = {
246252,
},
["Profit-O-Matic"] = {
246255,
259503,
259504,
},
["Argus Dungeon Wave Event Portal Visual Marker"] = {
246258,
},
["Ping Artillery - Default"] = {
246259,
},
["Artillery - Switch to Seat 2"] = {
246268,
},
["Chromie Form"] = {
246269,
},
["Eternal Curse of Zem'lan"] = {
246270,
248425,
254366,
},
["Artillery - Switch to Seat 3"] = {
246271,
},
["We're Under Attack!"] = {
246278,
246279,
246298,
246300,
246314,
248631,
248632,
248755,
248756,
},
["Zeb'ahari Cannons"] = {
246285,
},
["Deck-O-Matic"] = {
246290,
},
["Improved Card Pack"] = {
246292,
},
["Set Up Board"] = {
246293,
},
["Pack Up"] = {
246294,
},
["Fel Wrath"] = {
246296,
246297,
},
["Play Match"] = {
246308,
246343,
},
["Paraxis Artillery"] = {
246313,
248836,
},
["Negation Blade"] = {
246317,
},
["AI Cast - Opening"] = {
246323,
},
["Entropic Force"] = {
246324,
},
["Surge of Mists"] = {
246328,
},
["Swift Feet"] = {
246330,
},
["Whisper all players"] = {
246342,
},
["Death of a Titan"] = {
246344,
},
["Owner Wins"] = {
246346,
},
["Guest Wins"] = {
246347,
},
["Kill Credit: Hakasi rescued"] = {
246349,
},
["Kill Credit: Mekaru rescued"] = {
246358,
},
["Kill Credit: Kinaki rescued"] = {
246359,
},
["Kill Credit: Nisha rescued"] = {
246361,
},
["Hunter's Sight (Hunter Found)"] = {
246363,
},
["Hunter's Sight"] = {
246364,
},
["Hunter's Sight (Hunter Missing)"] = {
246365,
},
["Break Web"] = {
246388,
328317,
},
["Skeleton Sleep"] = {
246409,
},
["Eredun Scroll"] = {
246415,
},
["Defiler's Guile"] = {
246423,
},
["Varimathras' Hunger"] = {
246424,
},
["Activate Bodyguard and Vindicator's Stone"] = {
246431,
},
["Warn Players of Fragment of Despair"] = {
246435,
249905,
},
["Volcano Camera Shake - 4 sec"] = {
246439,
},
["8.0 Wheelbarrow New Anim"] = {
246441,
},
["Activate Shortcut"] = {
246443,
},
["Spiderling Squish Aura"] = {
246448,
},
["Crackling Strike"] = {
246450,
},
["Ticker Leaves"] = {
246452,
},
["Q47599 Abandon"] = {
246453,
},
["Fueled by Torment"] = {
246454,
246455,
247141,
},
["Q 47597 Abandon"] = {
246456,
},
["Hand-Painted War Mask"] = {
246457,
},
["Q47601 Accepted - NPC 1"] = {
246468,
},
["Q47601 Accepted - NPC 2"] = {
246469,
},
["Q47601 Accepted - NPC 3"] = {
246470,
},
["Void Slip"] = {
1232918,
},
["Dump Auras - Current Complete"] = {
246477,
},
["Music"] = {
397477,
419584,
419588,
442606,
442607,
442608,
442609,
466941,
473880,
1223523,
1285130,
},
["Q47601 Accepted - NPC 4"] = {
246480,
},
["Q47601 Accepted - NPC 5"] = {
246484,
},
["Q47601 Accepted"] = {
246485,
247967,
247969,
247970,
247971,
},
["In a Versatile State"] = {
246487,
},
["Hardened Shell (Red Visual)"] = {
246491,
},
["Hardened Shell (Blue Visual)"] = {
246492,
},
["Hardened Shell (Green Visual)"] = {
246493,
},
["Activate Heartwell Target"] = {
246494,
},
["Image Cosmetics"] = {
246495,
},
["Nether Beacon"] = {
246514,
},
["Destroy 7ER Inn Medium"] = {
246515,
},
["Apocalypse Protocol"] = {
246516,
},
["Sabotaging - Summon Horde Researcher"] = {
246517,
},
["Sabotaging - Summon Alliance Surveyor"] = {
246518,
},
["Penitent"] = {
246519,
341421,
},
["Tortollan Guard Stance"] = {
246529,
},
["Move Feet"] = {
246546,
},
["Heavy Iron Plating"] = {
246547,
},
["Electrokinetic Defense Grid"] = {
246548,
},
["AI Warsong Gulch - Unit Has Flag AI Need Aura"] = {
246549,
},
["Experimental Alchemy Reagent"] = {
246553,
},
["Lesser Adrenaline Rush"] = {
246558,
},
["Patch Greeting"] = {
246565,
},
["AI Cast - Drinking"] = {
246577,
},
["Guitarist"] = {
246583,
},
["Bassist"] = {
246584,
},
["Drummer"] = {
246585,
350657,
},
["Vocals"] = {
246586,
},
["Skeleton Sleep On Spawn"] = {
246588,
},
["Focused Elements"] = {
246594,
},
["Light's Judgment"] = {
247985,
248091,
248152,
248408,
251465,
251483,
251986,
254807,
257588,
286550,
288652,
},
["Apocalypse Blast"] = {
246599,
246629,
250533,
},
["Entropic Mine Radius Cosmetic"] = {
246601,
},
["Skeletal Fade"] = {
246622,
},
["Ping Rune - Despawn"] = {
246627,
},
["Cancel All Auras"] = {
246628,
353819,
},
["We're Under Attack, Again!"] = {
246635,
246636,
246637,
248753,
248754,
},
["Field Evaluation - Abandon"] = {
246639,
},
["Endless Halls"] = {
246640,
247796,
},
["Dark Shard"] = {
246653,
254619,
419936,
},
["Down Below"] = {
246642,
},
["Void Tear Visual"] = {
246643,
},
["Prisoner's Pass"] = {
246644,
},
["Sethrak Empire"] = {
246647,
},
["Titanic Orb"] = {
246648,
},
["Chromie Scenario Timer Aura"] = {
246650,
},
["Titanic Explosion"] = {
246656,
},
["Gripping Void"] = {
246669,
246672,
246673,
246684,
},
["Teleport Players to Argus Vindicaar on Abandon"] = {
246683,
},
["Carrying Pumpkin"] = {
246693,
},
["Saurolisk Burst"] = {
246694,
},
["Summon Mobile Area Trigger (R to L)"] = {
246695,
},
["Carrying Carrots"] = {
246699,
},
["Laser Field - Area Trigger Visual"] = {
246700,
},
["Carrying Turnips"] = {
246703,
},
["Summon Light Shield"] = {
246709,
248515,
},
["Cora's Rocket Pack"] = {
246712,
247445,
},
["Dunewing Burst"] = {
246713,
},
["Summon Mobile Area Trigger (L to R)"] = {
246718,
},
["Blast Off! DNT"] = {
246720,
},
["Summon Mobile Area Trigger (F to B)"] = {
246721,
},
["Rocket Pack Return"] = {
246727,
255387,
},
["Summon Mobile Area Trigger (B to F)"] = {
246728,
},
["Hangover Fixer"] = {
246730,
},
["Item - Shaman T20 Restoration 2P Bonus Dummy Crit Marker"] = {
246733,
},
["Collecting Artifact"] = {
246734,
},
["King Rastakhan"] = {
246736,
246737,
},
["Carrying Yak Meat"] = {
246738,
291074,
},
["Carry Water"] = {
246740,
},
["South Rocks Phase"] = {
246741,
},
["North Rocks Phase"] = {
246742,
},
["East Rocks Phase"] = {
246743,
},
["West Rocks Phase"] = {
246744,
},
["Purifiier"] = {
246745,
},
["Diabolic Bomb"] = {
246746,
246754,
248214,
},
["Stabilized Essence"] = {
246747,
},
["Critically Amped Up"] = {
246749,
},
["Arcane Death Ball"] = {
246752,
},
["Edge of Oblivion"] = {
246765,
336037,
},
["Adrenaline is Pumping"] = {
246766,
},
["Arise Rastakhan"] = {
246768,
246781,
246782,
},
["Spirit Rain"] = {
246771,
},
["Chaos Mind"] = {
246774,
},
["Smaller Bloody Explosion"] = {
246777,
246838,
258108,
},
["Ping Start Rune"] = {
246778,
},
["Direct Runners Dance"] = {
246780,
},
["Disable Wards"] = {
246783,
},
["Light Snow"] = {
246784,
281429,
},
["Door Visual"] = {
246786,
332242,
333058,
},
["Cosmetic Flies"] = {
246790,
},
["Heavy Snow"] = {
246791,
},
["Ruiner"] = {
246793,
246798,
246833,
255617,
},
["Light Ash"] = {
246796,
},
["Heavy Ash"] = {
246797,
},
["Item - Warrior T20 Arms 2P Bonus Target Finder"] = {
246799,
},
["Location"] = {
246803,
},
["Juggle Sphere (Other, Slow)"] = {
246810,
},
["Juggle Sphere (Other, Medium)"] = {
246811,
},
["Juggle Sphere (Other, Fast)"] = {
246812,
},
["Sphere Toss (Shadow), Fast"] = {
246813,
},
["Sphere Toss (Shadow), Medium"] = {
246814,
},
["Sphere Toss (Shadow), Slow"] = {
246815,
},
["Sphere Toss (Shadow), Self"] = {
246816,
},
["Juggle Sphere (Self)"] = {
246817,
},
["Timewarped Badges"] = {
246818,
},
["Scene: Out Like Flynn Jailbreak"] = {
246821,
},
["Juggle Sphere (Catch)"] = {
246823,
},
["Warfronts Prototype - Troops Spawner"] = {
246825,
},
["Priest Rescue"] = {
246842,
},
["Splashy Drowning"] = {
246844,
},
["Capturing Location"] = {
246845,
246979,
246986,
246993,
247010,
},
["Move Alleria Area Trigger"] = {
246858,
},
["Wave Rift Missile"] = {
246859,
246860,
246861,
1262304,
1266430,
},
["Direct Runners Dance (Left Hand)"] = {
246862,
},
["Direct Runners (Left Hand)"] = {
246864,
},
["Juggle Sphere (Missed, Explosion Visual)"] = {
246873,
},
["Tormented Spirit Emerge"] = {
246875,
},
["Saprish Calls in Reinforcements 01"] = {
246876,
},
["Saprish Calls in Reinforcements 02"] = {
246878,
},
["Saprish Calls in Reinforcements 03"] = {
246879,
},
["Saprish Appears"] = {
246880,
},
["Mindcraft"] = {
246882,
},
["Ice Wall Explosion"] = {
246883,
},
["Legion Ship - Large"] = {
246885,
},
["Chaotic Rift"] = {
246887,
246898,
302256,
350394,
},
["Trigger Nearby Rounds"] = {
246894,
260105,
},
["Activate Spotlights"] = {
246899,
},
["Create Ground Target"] = {
246901,
},
["Ancient Binding"] = {
246902,
},
["Draw Flames"] = {
246903,
},
["Smoldering Rend"] = {
246904,
289355,
},
["Channel Spotlight Ground Target"] = {
246905,
},
["Inside Rift Boundary"] = {
246906,
},
["Cursed"] = {
246908,
246932,
247182,
248423,
248917,
258625,
262911,
262912,
278677,
288023,
1283470,
1283474,
},
["Calcified Axe"] = {
246912,
246914,
},
["Void Phased"] = {
246913,
},
["Fade to Black - 2 Seconds - Client Scene"] = {
246915,
},
["Haywire Decimation"] = {
246919,
},
["Kevin's Test Spell"] = {
246921,
},
["Void Containment"] = {
246922,
},
["Eyecraft"] = {
246924,
},
["Binding: Nathreza"] = {
246929,
},
["Maintain Summon: Flynn Prison Escape"] = {
246931,
},
["Summon Flynn Guardian"] = {
246933,
255486,
},
["Open Lock - Current Target"] = {
246934,
280003,
},
["Teleport to Neltharion Back Entrance"] = {
246936,
},
["Teleport Neltharion Back Entrance"] = {
246937,
},
["Wave Event - Upper Nether Gate"] = {
246953,
},
["Wave Event - Lower Nether Gate"] = {
246954,
},
["Wave Event - Lower Void Breach"] = {
246955,
},
["Wave Event - Upper Void Breach"] = {
246956,
},
["Wave Event - Ruined Overlook"] = {
246957,
},
["Wave Event - Template Foundation"] = {
246958,
},
["Dreaded Haste"] = {
246962,
},
["Vile Thorns"] = {
246966,
},
["Urok Devour"] = {
246967,
},
["Glyph of Floating Shards"] = {
246972,
},
["Sacred Judgment"] = {
246973,
253806,
},
["Glyph of Ember Shards"] = {
246975,
},
["Warn the Tribes Kill Credit"] = {
246977,
},
["Time Dragon Port In"] = {
246980,
},
["Fel Wounds"] = {
246989,
},
["Huge Impact"] = {
246994,
},
["Glyph of Fel-Touched Shards"] = {
246997,
},
["Summon TEST"] = {
247000,
},
["Exploding"] = {
266471,
285993,
286029,
},
["The Race Must Go On!"] = {
247005,
},
["Keepsake Box"] = {
247020,
247021,
247022,
247023,
247024,
247025,
},
["Phase Aura"] = {
247030,
},
["Accept TH"] = {
247035,
247132,
249010,
249018,
249022,
249025,
249026,
249028,
249030,
249032,
249034,
249036,
249038,
249040,
249042,
249988,
250125,
253441,
253444,
253446,
253449,
253451,
253453,
253456,
253458,
253460,
253462,
253464,
253466,
253468,
253470,
253472,
253474,
253476,
253478,
253480,
253482,
253484,
253486,
253488,
253490,
253492,
263435,
263452,
263566,
263660,
263752,
263797,
264273,
264283,
264393,
265158,
265325,
265340,
265425,
265604,
266046,
267121,
268921,
269080,
269577,
270181,
270204,
270249,
270251,
270257,
270260,
270262,
270550,
270552,
270554,
270556,
286003,
},
["Complete TH"] = {
247036,
247134,
249011,
249019,
249023,
249024,
249027,
249029,
249031,
249033,
249035,
249037,
249039,
249041,
249043,
250126,
253442,
253445,
253447,
253450,
253452,
253454,
253455,
253457,
253459,
253461,
253463,
253465,
253467,
253469,
253471,
253473,
253475,
253477,
253479,
253481,
253483,
253485,
253487,
253489,
253491,
263437,
263454,
263567,
263661,
263754,
263826,
264274,
264284,
264395,
265159,
265328,
265343,
265426,
265607,
266048,
268922,
269082,
269578,
270182,
270206,
270250,
270252,
270259,
270261,
270263,
270551,
270553,
270555,
270558,
},
["Maddened Frenzy"] = {
247038,
},
["Getaway Boat Interact"] = {
247045,
},
["Ghost State V2 (Purple)"] = {
247046,
},
["Carrying Bomb"] = {
247050,
454619,
1279688,
},
["Arming Bomb"] = {
247056,
},
["Reverse Cast Threat"] = {
247058,
},
["Enter Rift"] = {
247069,
},
["Pick Me Up!"] = {
247072,
247080,
},
["Spew Goblin"] = {
247081,
},
["Chromie - Player Periodic Aura"] = {
247086,
},
["Dragon Crash Passive"] = {
247089,
247090,
},
["Accelerated Aggression Passive"] = {
247092,
},
["Dragon's Determination Passive"] = {
247093,
},
["Fortuitous"] = {
247094,
247689,
},
["Teleport from Rift"] = {
247095,
247203,
247234,
},
["Rapid Recovery Passive"] = {
247096,
247097,
},
["Cannonfire"] = {
247098,
247775,
280587,
},
["Insight Passive"] = {
247101,
},
["Time Stop Passive"] = {
247102,
247103,
},
["Acceleration Passive"] = {
247104,
247105,
},
["Manipulate Time Passive"] = {
247107,
},
["Infinite Velocity"] = {
247108,
247110,
},
["Summon Yak Meat"] = {
247109,
},
["Blessing of the Bronze Dragonflight Passive"] = {
247111,
},
["Time Stopped"] = {
247125,
248586,
},
["Manipulate Time"] = {
247128,
},
["Provisioning Azeroth"] = {
247129,
},
["Create Crystal + Kill Credit"] = {
247137,
},
["Communed"] = {
247139,
},
["First Ever Chronoshard Complete"] = {
247144,
},
["Soul Reveal"] = {
247148,
},
["Ambient Scene - Frog Lair"] = {
247150,
},
["Burn Flag"] = {
247156,
},
["Jobber Kill Credit"] = {
247160,
},
["Anchoring Crystal Kill Credit"] = {
247161,
},
["Corpse Dissolve"] = {
247163,
},
["Rift Closing Conversation"] = {
247164,
},
["Exit Camera Shake Periodic"] = {
247165,
247166,
},
["Cosmetic Rift Closing Missile"] = {
247168,
},
["Spotlight Ground Bunny"] = {
247170,
},
["Hammer Placed"] = {
247171,
},
["Tears Placed"] = {
247172,
},
["Tidestone Placed"] = {
247173,
},
["Brutish Charge"] = {
247183,
247186,
},
["Hold Utensils"] = {
247184,
247185,
},
["8.0 Blowdart Anim Replacement"] = {
247187,
},
["Reclaiming Shalamayne"] = {
247188,
},
["Kil'Jaeden's Assault"] = {
247190,
},
["Surviving Kalimdor"] = {
247191,
},
["Opening the Tomb"] = {
247192,
},
["Potion of Monstrous Growth"] = {
247193,
},
["Confronting the Deceiver"] = {
247194,
},
["Potionmaster"] = {
247198,
},
["Hanzabu's Exit"] = {
247199,
},
["Hanzabu's Exit Remove"] = {
247200,
},
["Overload Trap"] = {
247206,
},
["Walking Kalimdor with the Earthmother"] = {
247212,
},
["Blood Troll Army Scene"] = {
247216,
},
["Raging Strike"] = {
247218,
1251714,
},
["Empty Mind"] = {
247226,
},
["The Azeroth Campaign"] = {
247227,
},
["Getaway Boat Conversation 01"] = {
247230,
},
["Legion Scout Ship"] = {
247233,
250380,
},
["Spotted by the Legion"] = {
247235,
},
["Achievement Summon"] = {
247238,
},
["Dire Beast: Frog"] = {
247242,
},
["Near Camp"] = {
247243,
247906,
},
["Pressure Point"] = {
247255,
337482,
393053,
},
["Volatile Vials"] = {
247257,
247283,
},
["Hatch Mythic Egg Cover"] = {
247258,
},
["Summoning..."] = {
247259,
},
["[DNT] Reverse Cast Ride Seat 1 (Mutumba)"] = {
247263,
},
["Back to Work"] = {
247266,
247296,
247298,
247300,
248389,
248392,
248394,
248707,
248711,
248718,
256100,
257504,
259061,
},
["Walk"] = {
247268,
248454,
322703,
348309,
1220994,
1231458,
1247949,
1248469,
1249458,
1329899,
},
["Scene: Out Like Flynn Getaway Boat"] = {
247271,
281331,
},
["Getaway Boat Conversation 02"] = {
247275,
},
["Opening..."] = {
247277,
257819,
311691,
311692,
311716,
},
["Miniboss Kill Credit"] = {
247278,
},
["Warn Players of Missed Unchecked Rage"] = {
247281,
},
["Summon Turalyon"] = {
247282,
},
["Ambusher Swipe"] = {
247284,
},
["Maintain Summon"] = {
247287,
284103,
307986,
307991,
307993,
307995,
307997,
307999,
317523,
},
["Rear"] = {
247291,
},
["Creeping Sludge"] = {
247292,
247306,
},
["Summon Kimbul Visual"] = {
247293,
247304,
},
["Ooze Covered Skull"] = {
247294,
},
["Ooze Covered Knife"] = {
247301,
},
["Ooze Covered Bone"] = {
247302,
},
["Ancient Mojo"] = {
247309,
},
["Vunanju Summon Visual"] = {
247311,
},
["Kill Credit Search Arcatraz"] = {
247313,
},
["Absorb Avoidable Damage"] = {
247317,
},
["Red Orb"] = {
247321,
},
["Blue Orb"] = {
247322,
},
["Yellow Orb"] = {
247323,
},
["Purple Orb"] = {
247324,
},
["Green Orb"] = {
247326,
},
["Canter"] = {
247327,
248455,
},
["Cursed Beasts"] = {
247328,
},
["Blue Rune"] = {
247331,
},
["Red Rune"] = {
247333,
},
["Yellow Rune"] = {
247334,
},
["Purple Rune"] = {
247335,
},
["Green Rune"] = {
247336,
},
["Red Orb Phase"] = {
247338,
},
["Blue Orb Phase"] = {
247339,
},
["Green Orb Phase"] = {
247340,
},
["Purple Orb Phase"] = {
247341,
},
["Yellow Orb Phase"] = {
247342,
},
["Red Rune Phase"] = {
247343,
},
["Blue Rune Phase"] = {
247344,
},
["Green Rune Phase"] = {
247345,
},
["Purple Rune Phase"] = {
247346,
},
["Yellow Rune Phase"] = {
247347,
},
["Teleport To Final Room"] = {
247348,
},
["Main Room North"] = {
247350,
},
["Main Room South"] = {
247351,
},
["Main Room East"] = {
247352,
},
["Main Room West"] = {
247353,
},
["Beat Da Drums"] = {
247356,
247359,
247538,
247562,
},
["Unleash Chronoshard"] = {
247357,
247364,
247365,
247366,
},
["Teleport: Conservatory of the Arcane"] = {
247363,
},
["Pulse Grenade"] = {
247373,
247375,
247376,
247381,
247386,
247397,
247668,
248223,
},
["Seal Stasis Door"] = {
247377,
},
["Slumbering Gasp"] = {
247379,
247382,
},
["Dreadtick Infect"] = {
247383,
},
["Empowered Pulse Grenade"] = {
247398,
247400,
248154,
248155,
248156,
},
["Spear Stabbed"] = {
247394,
},
["Interrogating"] = {
1282106,
},
["Permanent Feign Death (Submerged Anim)"] = {
247399,
},
["Scorching Presence"] = {
247401,
},
["Show Chronoportals POI"] = {
247405,
},
["Hyjal Clear"] = {
247406,
},
["Stratholme Clear"] = {
247407,
},
["Well of Eternity Clear"] = {
247408,
},
["Citadel"] = {
247434,
},
["Nausea"] = {
247441,
},
["Active Coil"] = {
247446,
},
["Blight Gas"] = {
247450,
247569,
249013,
282199,
282242,
282614,
},
["Captain's Hat"] = {
247462,
},
["[DNT] Summon Frog Loa for Death Ritual"] = {
247470,
},
["Stealing Hat"] = {
247471,
},
["Seafaring Hat"] = {
247472,
},
["Return to the Frogs"] = {
247475,
247478,
247482,
},
["Complete"] = {
247476,
287862,
290379,
290382,
290384,
290386,
290388,
290390,
1286799,
1286803,
1290785,
1290786,
1298544,
1299083,
},
["Xenedar"] = {
247479,
},
["Jostling"] = {
247481,
},
["Tigereye Brew"] = {
247483,
248643,
248646,
248689,
1261703,
1261724,
1261844,
1261849,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Loot - Boss 01"] = {
247484,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Loot - Boss 02"] = {
247485,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Loot - Boss 03"] = {
247486,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Loot - Boss 04"] = {
247487,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Prompt - Boss 01"] = {
247488,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Prompt - Boss 02"] = {
247489,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Prompt - Boss 03"] = {
247490,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Prompt - Boss 04"] = {
247491,
},
["Sow"] = {
259857,
259859,
259861,
337577,
340814,
341124,
345428,
345433,
345684,
},
["Clear Threat"] = {
247500,
248097,
267725,
395114,
},
["Clear My Threat"] = {
247501,
247504,
354207,
},
["Placing Incense"] = {
261418,
267183,
},
["Set Up Mortar"] = {
247514,
},
["Heart Breaker"] = {
449447,
},
["Make Bounds"] = {
247519,
},
["Summoning Book"] = {
247522,
},
["Dump Auras Lite"] = {
247527,
},
["Summon Taelia Guardian"] = {
247528,
265766,
277352,
},
["Maintain Summon: Taelia Hub Tour"] = {
247532,
},
["Beat Da Drums - Drum Beat"] = {
247539,
},
["Void Elf"] = {
247541,
262062,
},
["Entangling Bark"] = {
247543,
},
["Rastakhan Vision"] = {
247545,
},
["Activating Totems"] = {
247581,
247789,
247790,
},
["Hub Tour Conversation 01"] = {
247583,
},
["Check For Miners"] = {
247606,
},
["Debug Wave Portal Teleport"] = {
247626,
},
["Eredar Spirit Death State (Large)"] = {
247636,
},
["Ferry Dock Objective Complete"] = {
247639,
},
["Ashvane Disguise"] = {
266248,
266466,
},
["Shadow of Azeroth"] = {
247647,
},
["Subdue and Capture"] = {
247651,
},
["Hub Tour Conversation 02"] = {
247652,
},
["Lethal Force"] = {
247653,
355479,
},
["Create Legion Portal"] = {
247654,
},
["Hub Tour Conversation 03"] = {
247655,
},
["Blood Troll Cannibalize"] = {
247656,
},
["General Trigger 1 to Spider"] = {
247660,
},
["Charred Boulder Spawn"] = {
247661,
},
["Hub Tour Conversation 00"] = {
247663,
},
["Play Song"] = {
247666,
308656,
},
["End Song"] = {
247667,
},
["Hub Tour Conversation Ferry"] = {
247669,
},
["Create Rift Foozle"] = {
247670,
},
["Rift Completion Tracking"] = {
247671,
},
["Upgrade Rift Foozle"] = {
247672,
},
["Blood Troll Eating Bone"] = {
247682,
},
["Keepsake Continuum"] = {
247692,
247693,
},
["Astral Alchemist Stone"] = {
247697,
},
["Charged Blasts"] = {
247704,
247707,
247711,
247727,
248254,
248968,
257197,
},
["Over the Shoulder"] = {
247705,
},
["Client Scene"] = {
247706,
250914,
255921,
255979,
257835,
260407,
261530,
261637,
261852,
261853,
262196,
265706,
268649,
268650,
268732,
271136,
271528,
271529,
274083,
274084,
278754,
279529,
281026,
281694,
281963,
290404,
292173,
298180,
398147,
398148,
},
["Empyrial Breastplate"] = {
248870,
},
["Gravitational Reduction Slippers - Jump"] = {
247719,
247720,
247721,
247722,
247723,
247724,
247725,
247726,
247728,
247729,
},
["Aura of the Devout"] = {
247735,
},
["Blessing of the Devout"] = {
247736,
},
["Create Nightmare-Catcher"] = {
247738,
},
["Alterac Valley Mob Scaling Aura"] = {
247743,
307483,
},
["Arrive in Andorhal Conversation B"] = {
247747,
},
["Bank Objective Complete"] = {
247748,
},
["Hub Tour Conversation Bank"] = {
247749,
},
["Flight Master Objective Complete"] = {
247752,
},
["Hub Tour Conversation Flight Master"] = {
247753,
},
["Run for Gnomeregan"] = {
247759,
247768,
},
["Chrono Charisma"] = {
247769,
247770,
},
["Lingering Aether"] = {
247788,
},
["Release Devilsaur"] = {
247794,
},
["Frog Talk 1"] = {
247797,
},
["Absorb Avoidable Damage (Raid)"] = {
247798,
},
["Cancel Absorb Avoidable Damage (Raid)"] = {
247799,
},
["Frog Talk 2"] = {
247806,
},
["Frog Talk Complete"] = {
247810,
},
["Shoak Stabbed"] = {
247811,
},
["Astral Glory"] = {
247812,
247813,
247814,
247827,
},
["Herbalism Technique: Astral Glory (Rank 1)"] = {
247815,
},
["Herbalism Technique: Astral Glory (Rank 2)"] = {
247817,
},
["Herbalism Technique: Astral Glory (Rank 3)"] = {
247818,
},
["Crowd Cheer"] = {
247821,
1279763,
1279764,
1279768,
1279769,
},
["SkyJump"] = {
247825,
247832,
247865,
247953,
319738,
319741,
319746,
355017,
},
["Enter Tavern Objective Complete"] = {
247828,
},
["Summon Greater Rift Warden"] = {
247831,
},
["Astral Glory - Heal Effect"] = {
247833,
},
["Void Bound"] = {
247835,
},
["Argus Dungeon Portal Visual"] = {
247840,
},
["Fiendish Leather"] = {
247842,
247843,
247844,
},
["Skinning Technique: Fiendish Leather (Rank 1)"] = {
247845,
},
["Skinning Technique: Fiendish Leather (Rank 2)"] = {
247846,
},
["Skinning Technique: Fiendish Leather (Rank 3)"] = {
247847,
},
["Empyrium Deposit"] = {
247848,
247849,
247850,
},
["Empyrium Seam"] = {
247851,
247852,
247853,
},
["Mining Technique: Empyrium Deposit"] = {
247854,
247855,
247856,
},
["Mining Technique: Empyrium Seam"] = {
247857,
247858,
247859,
},
["Warrior Skyjumped"] = {
247860,
},
["Recipe: Mass Mill Astral Glory"] = {
247862,
},
["Cosmetic Blood Channel"] = {
247863,
},
["Blood Torture"] = {
247864,
},
["Set Health % (Uses Override Points) (No Health Regen)"] = {
247866,
},
["Check for Unbound Rifts/Cast Dark Torrent"] = {
247870,
},
["Examining..."] = {
247874,
251293,
263729,
303574,
371783,
429832,
},
["Crab Trap"] = {
247882,
},
["Void Sever"] = {
247878,
},
["Empower Familiar"] = {
247879,
},
["Capture Point"] = {
247883,
247884,
},
["Teleport to Obsidian Dragonshrine"] = {
247885,
},
["Teleport to Azure Dragonshrine"] = {
247887,
},
["Dance of Mists"] = {
247891,
},
["Hub Tour Conversation Inn"] = {
247894,
},
["Summon Kaja"] = {
247900,
256629,
258379,
},
["Summon Waning Voids"] = {
247909,
},
["Islands Health And Damage Increase"] = {
247910,
},
["Weapons"] = {
247917,
247922,
247928,
},
["Shield Summoner"] = {
247919,
},
["Lura Phase Picker"] = {
247920,
},
["Play Scene - Goroth Intro"] = {
247931,
},
["Adventuring Destinations of Kalimdor"] = {
247933,
},
["Eastern Kingdoms Travel Guide"] = {
247936,
},
["Void Decimation Scene"] = {
247942,
},
["Rift Teleport"] = {
247950,
247951,
250466,
251190,
251210,
251213,
251215,
251222,
251226,
251594,
251595,
251674,
251675,
251676,
251677,
251678,
255190,
255214,
255215,
255216,
255217,
255218,
},
["Jal'aya Cannibalize"] = {
247952,
},
["Blastwire"] = {
247955,
248237,
},
["Accept"] = {
247958,
253289,
287861,
290380,
290381,
290383,
290385,
290387,
290389,
306519,
395768,
395773,
395775,
395776,
395777,
395778,
395779,
395780,
397890,
397894,
397902,
397905,
424007,
424011,
424017,
424021,
},
["Lightforged Dissolve In"] = {
247963,
359006,
},
["Pull Object"] = {
247965,
},
["Q47601 - Newt maintain"] = {
247968,
},
["Ping Area"] = {
247972,
253944,
254142,
254145,
256030,
256601,
265155,
},
["Choice: Highmountain Tauren"] = {
247978,
},
["Choice: Nightborne"] = {
247980,
},
["Conversation: Randall Moves"] = {
247981,
},
["Choose Ally"] = {
247982,
251726,
},
["Kill Credit: Warguard Rakera"] = {
247986,
248498,
},
["Lightforged Beacon Departure"] = {
247987,
},
["Here Piggy"] = {
247991,
},
["Chromie Leash/Teleporter"] = {
248024,
},
["Verdant Sphere Expertise"] = {
248026,
},
["Tortaka Spirit Aura"] = {
248038,
},
["Purging Protocol"] = {
248048,
258020,
354742,
456948,
456952,
456986,
},
["Essence Split"] = {
248049,
248232,
},
["War-Adept Essence Visual"] = {
248052,
},
["Igneous Shell"] = {
248053,
453493,
},
["Blessing of Pa'ku"] = {
248054,
},
["Dark Advance"] = {
248055,
248059,
254600,
},
["8.0 Wheelbarrow New Anim (Vehicle)"] = {
248056,
},
["Flynn's Pistol"] = {
248062,
248082,
248115,
274574,
420187,
},
["Blessing of Torcali"] = {
248063,
},
["Rifts Exit Point Storage"] = {
248064,
},
["Empowered Shrapnel Blast"] = {
248076,
248077,
248079,
248080,
248309,
},
["Chaos Theory"] = {
389687,
390195,
},
["Deactivate Heartwell"] = {
248078,
},
["Fury of Nature"] = {
248521,
370695,
370701,
370704,
},
["Parsel's Tongue"] = {
248085,
},
["Blessing of Gonk"] = {
248086,
},
["Celerity of the Windrunners"] = {
248088,
},
["Unseen Predator's Cloak"] = {
248212,
},
["Barrel Visual"] = {
248090,
},
["King of the Pits"] = {
248092,
},
["Nether Summoning"] = {
248093,
},
["Summon Melee Lieutenant"] = {
248095,
},
["Summon Caster Lieutenant"] = {
248096,
},
["Shattered Fragments of Sindragosa"] = {
248176,
},
["Scarlet Inquisitor's Expurgation"] = {
248289,
},
["Valor of the Horde"] = {
248104,
},
["The Empty Crown"] = {
248201,
},
["Send Event Delay"] = {
248108,
},
["The First of the Dead"] = {
248210,
},
["Death Screamers"] = {
248119,
},
["Dispel Ritual"] = {
248123,
248125,
},
["Rune Shielded"] = {
248127,
},
["Darkened Remnant"] = {
248128,
248129,
},
["ANIM TEST"] = {
248131,
248991,
248992,
248993,
},
["Stir Anim Test"] = {
248132,
},
["Stygian Blast"] = {
331689,
356206,
356207,
},
["Sharpen Anim Test"] = {
248138,
},
["Pour Anim Test"] = {
248140,
},
["Snap to Ground"] = {
248141,
},
["Tornado's Eye"] = {
248142,
248145,
},
["Near Wave Event Aura"] = {
248143,
},
["Wave Marker Aura Tall"] = {
248144,
},
["Witnessing"] = {
248160,
249810,
249916,
255198,
275581,
276103,
276106,
276107,
},
["Ride Rezan"] = {
248162,
},
["Release Rezan"] = {
248164,
272998,
},
["Cone of Death"] = {
364644,
},
["Death Fog"] = {
266981,
},
["Drakefang Butcher"] = {
248172,
},
["Rage of the Frost Wyrm"] = {
248177,
},
["Valarjar Berserking"] = {
248179,
},
["Rezan"] = {
248180,
},
["Profane Aura"] = {
248187,
},
["Activate Vindicaar Target"] = {
248188,
},
["Conversation with Rezan and Rastakhan"] = {
248189,
},
["Islands"] = {
259547,
286094,
286491,
298511,
},
["Credit - fetish interact"] = {
248192,
},
["Scroll of Inferno"] = {
253210,
},
["Jetpacks"] = {
248194,
248995,
},
["Kil'jaeden Farclip Aura"] = {
248197,
},
["Tomb of Sargeras - Spirit of Netrezaar - 2"] = {
248202,
},
["Dance Music"] = {
248203,
248207,
},
["Near Harbor"] = {
248204,
},
["Reunite"] = {
248205,
},
["Tomb of Sargeras - Spirit of Netrezaar"] = {
248206,
},
["Conversation: Reunited"] = {
248213,
},
["Update Phase Shift Zone Aura"] = {
248216,
452571,
474395,
1245303,
1245706,
},
["Scroll of Guidance"] = {
248217,
256812,
},
["Tortollan Guidance Trail"] = {
248220,
},
["Dark Feedback"] = {
248221,
},
["Jump Pad"] = {
248222,
361924,
361925,
378306,
378390,
386209,
386213,
388481,
1239212,
},
["PH - Teleport to Foundry"] = {
248234,
248235,
},
["Sludge Burst"] = {
248236,
},
["Mire Mist"] = {
248243,
},
["Choose Light's Judgment"] = {
248244,
},
["Score Up"] = {
248246,
},
["Score Down"] = {
248247,
},
["Infernal Landing"] = {
248250,
255472,
},
["General Trigger 22 to Self"] = {
248258,
},
["Drowning Waters"] = {
248270,
},
["Summon Lightforged Warframe"] = {
248272,
248273,
255492,
},
["The Alabaster Lady"] = {
335928,
},
["Kin'garoth Energize Periodic"] = {
248303,
248316,
},
["Wild Summon"] = {
248304,
254592,
281218,
},
["Summon Skyfin"] = {
248306,
},
["Summon Warp Stalker"] = {
248307,
467807,
},
["Destroy Eggs"] = {
248310,
},
["Blooming Fungus Explosion"] = {
248318,
},
["Consume Energy 100%"] = {
248319,
},
["Conversation - Mayor's Bulletin"] = {
248322,
},
["Credit - Farmer's Journal"] = {
248323,
},
["Credit  - Ava's Note"] = {
248324,
},
["Credit - Rancher's Letter"] = {
248325,
},
["Build Stables"] = {
248331,
248337,
248341,
248378,
248379,
248380,
},
["Warfront Command Bar"] = {
248343,
},
["Carry Mushroom"] = {
248344,
313155,
},
["Sign of the Second"] = {
248362,
},
["PPLP Active"] = {
248363,
},
["Fel Wake"] = {
248365,
250151,
250170,
},
["Iron"] = {
248366,
259942,
260801,
282542,
282546,
},
["Engulfing Doom"] = {
248370,
},
["Naga Spear"] = {
248371,
},
["Credit - Charm Removed"] = {
248372,
},
["Purchase"] = {
248377,
248531,
248532,
248533,
248545,
248546,
248822,
248823,
248824,
248825,
248826,
250010,
250724,
250725,
250726,
250727,
406588,
},
["Recipe: Lightblood Elixir"] = {
248381,
},
["Use Nightmare-Catcher"] = {
248398,
},
["Recipe: Tears of the Naaru"] = {
248402,
},
["Recipe: Astral Alchemist Stone"] = {
248403,
},
["Unstable Trap"] = {
248411,
248412,
248413,
254595,
254596,
254597,
},
["Charm Visual"] = {
248415,
},
["Active Charm Visual"] = {
248416,
},
["Pour Hold Anim Test"] = {
248418,
},
["Witch Circle Visual"] = {
248420,
},
["Using Scroll of Inferno..."] = {
248421,
},
["Burn It With Fire"] = {
248422,
},
["Gathering Power"] = {
353288,
355049,
},
["Ride Horse"] = {
248426,
248440,
},
["Generic Fire Dissolve Out"] = {
248427,
},
["Credit - Eastern Effigy"] = {
248428,
},
["Credit - Southern Effigy"] = {
248429,
},
["Credit - Western Effigy"] = {
248430,
},
["Stratholme Intro Scene"] = {
248435,
},
["Scroll of Miracle Heal"] = {
248438,
},
["Ranger's Finesse"] = {
248443,
408518,
408579,
},
["Spawn Tick"] = {
248447,
},
["Andorhal Intro Scene"] = {
248448,
},
["Hyjal Intro Scene"] = {
248449,
},
["Well of Eternity Intro Scene"] = {
248450,
},
["Open L'ura's Door Conversation"] = {
248451,
},
["Door Barrier Visual"] = {
248453,
},
["Open Door Barrier"] = {
248460,
248461,
1265989,
1270790,
},
["Credit - Lesser Effigy"] = {
248462,
},
["Guide Xe'ra"] = {
248463,
},
["Thunder Bluff Fireworks"] = {
248464,
},
["Mistress Ssin Intro"] = {
248465,
},
["Celebration Fireworks"] = {
248469,
1252155,
},
["Flight to Gloom Hollow"] = {
248470,
},
["Cosmetic - Kneel and Channel"] = {
248472,
305529,
},
["Battleground Insight"] = {
248473,
},
["Deathcursed"] = {
248476,
255674,
271231,
271919,
278242,
},
["Teleport: Death Realm (Fake)"] = {
248477,
248560,
},
["Summon Saprish's Staff"] = {
248480,
1266451,
},
["Saprish's Staff Look"] = {
248481,
},
["Summon Jump Marker"] = {
248482,
},
["Dreadlord Spawn"] = {
248493,
},
["Sweeping Scythe"] = {
248499,
342050,
342581,
},
["Old God Sky"] = {
248514,
},
["Interlope"] = {
248518,
},
["Talgath Appears"] = {
248520,
},
["Shadowy Illusion Visual"] = {
248524,
},
["Deadly Swimmer"] = {
248528,
},
["Cancel Shark Form"] = {
248530,
265418,
265556,
345123,
},
["Offering of Gral"] = {
248534,
},
["Teleport to Vindicaar"] = {
248543,
250329,
250362,
250365,
250367,
251898,
251906,
251907,
258297,
258298,
},
["The Arrival"] = {
248544,
257565,
},
["Legion Flying Disc"] = {
248550,
},
["Summon Crypt Deceiver"] = {
248551,
},
["Teleport: Fallhaven"] = {
248554,
248561,
},
["Reverse Cast Chromie Ride"] = {
248555,
},
["Ride Cooper"] = {
248559,
},
["Spire of Woe Trigger"] = {
248564,
},
["Kill Credit: Any Spire Dismantled"] = {
248565,
},
["Chest of Gold"] = {
248568,
248571,
248573,
},
["Step 2 Start Conversation"] = {
248574,
},
["Warfront Cleanup"] = {
248575,
},
["Ebonhorn Old God Subued"] = {
248576,
249007,
},
["Step 3 Start Conversation"] = {
248577,
},
["Step 3 End Conversation"] = {
248578,
},
["Boost 2.0 - Healer - Trigger Heal Event"] = {
248581,
},
["Plans: Felslate Anchor"] = {
248582,
},
["Krubbs Carapace"] = {
248584,
},
["Plans: Empyrial Breastplate"] = {
248589,
},
["Binding Waters"] = {
273276,
},
["Schematic: Gravitational Reduction Slippers"] = {
248600,
},
["Summon Bound Tide Elemental"] = {
248605,
272257,
278986,
},
["Check for Baddies"] = {
248607,
248608,
248611,
267844,
},
["Holy Beam (Base to Base)"] = {
248610,
},
["Talgath Conversation"] = {
248614,
},
["Velen Flashback: Sargeras Appears to the Triumvirate"] = {
248615,
248617,
},
["Despawn Personal Phase"] = {
248618,
254370,
279110,
281308,
284079,
285750,
294169,
295156,
295611,
296680,
298541,
309824,
313650,
325979,
325980,
325993,
326578,
326591,
326592,
340029,
343583,
346996,
353002,
364970,
365083,
367020,
407400,
430781,
},
["Spin Up Personal Phase"] = {
248619,
},
["In For The Kill"] = {
248621,
248622,
},
["Final Prayer"] = {
248628,
},
["Gang's back together"] = {
248630,
},
["Rocket Flight out of Sundered Span"] = {
248633,
},
["Newt sets up Rocket"] = {
248634,
},
["Reveal Rocket"] = {
248635,
},
["Cull the Weak"] = {
315832,
316037,
316077,
329395,
351686,
453056,
},
["Q47596 Turn-in"] = {
248647,
248649,
},
["Tigereye Brew!"] = {
248648,
},
["Schematic: Wormhole Generator: Argus"] = {
248661,
},
["Grenja Skull: Gossip Option 1"] = {
248666,
},
["Light's Zeal"] = {
248667,
},
["TEST Ride Vehicle"] = {
248670,
},
["Grenja Skull: Gossip Option 2"] = {
248673,
},
["Summon Azerite Capture Node"] = {
248674,
262748,
262749,
},
["Grenja Skull: Gossip Option 3"] = {
248677,
},
["Grenja Skull: Gossip Option 4"] = {
248678,
},
["Volni Skull: Gossip Option 1"] = {
248680,
},
["Volni Skull: Gossip Option 2"] = {
248681,
},
["Volni Skull: Gossip Option 3"] = {
248682,
},
["Volni Skull: Gossip Option 4"] = {
248683,
},
["Man'zul Skull: Gossip Option 1"] = {
248684,
},
["Man'zul Skull: Gossip Option 2"] = {
248685,
},
["Man'zul Skull: Gossip Option 3"] = {
248686,
},
["Man'zul Skull: Gossip Option 4"] = {
248687,
},
["Activate Azerite"] = {
248688,
305698,
},
["Talgath Encounter End"] = {
248692,
248693,
},
["Song of the Sea"] = {
248694,
289974,
289975,
1240083,
},
["Objective Complete: Barrel Shot"] = {
248699,
},
["Ride Donkey"] = {
248703,
},
["Shoot Barrel Conversation"] = {
248704,
},
["_JKL - Behavior Tree - Apply Marker Aura - X"] = {
248723,
},
["Echoes of Doom"] = {
248835,
},
["7.3 Argus Dungeon - Void Brute Mythic Image"] = {
248727,
},
["Barrel of Fish"] = {
248728,
},
["Burning Call"] = {
248729,
},
["The Siren's Call: Force Cast Play Scene"] = {
248731,
},
["Rope a Dope"] = {
248734,
},
["The Siren's Call: Teleport 2"] = {
248738,
},
["Warn Players of Eternal Twilight"] = {
248742,
},
["Nara Wildmane Credit"] = {
248746,
},
["Kador Cloudsong Credit"] = {
248751,
},
["Design: Lightweave Breeches (Rank 1)"] = {
248752,
},
["Thieves' Gambit"] = {
248762,
},
["Shroud of Arcane Echoes"] = {
250832,
251491,
251492,
254809,
},
["Spear of Doom"] = {
248789,
},
["Design List: Argus Gemcutting"] = {
248792,
},
["Aponi Brightmane Credit"] = {
248793,
},
["Design List: Argus Crowns"] = {
248797,
},
["Pattern List: Argus Leatherworking"] = {
248798,
},
["Crusader Rush"] = {
248802,
249982,
},
["Ping Da White Shark"] = {
248805,
},
["Applause"] = {
248806,
452458,
452461,
452471,
1266754,
},
["Cut Onions"] = {
248808,
250130,
},
["Summon Nickel"] = {
248809,
},
["Permanent Feign Death (Stun, Untrackable, Force Var 0)"] = {
248811,
},
["Eligible for Personal Phase"] = {
248816,
254937,
},
["Consuming Silence"] = {
248818,
},
["Hunting Dog"] = {
248828,
},
["Spawn Event 1 Check"] = {
248834,
},
["Bananas of Invisibility"] = {
248838,
283930,
},
["Spawn Clone"] = {
248840,
},
["Spawn Event 2 Check"] = {
248852,
},
["Spawn Event 3 Check"] = {
248853,
},
["Spawn Event 4 Check"] = {
248854,
},
["Gateway Mastery"] = {
248855,
},
["Magic Siphon"] = {
248857,
250179,
},
["Water of Vision"] = {
248858,
},
["Empyrial Rivets"] = {
248864,
},
["Cosmetic - Ball On Horn DNT"] = {
248866,
},
["Empyrial Chest Plate"] = {
248867,
},
["Cosmetic - Flowers On Head DNT"] = {
248868,
},
["Empyrial Back Plate"] = {
248869,
},
["Prototype Gravitational Reduction Slippers"] = {
248873,
248874,
248875,
},
["Calibrating Slippers"] = {
248876,
248877,
},
["Prototype Gravitational Reduction Slippers - Jump 01"] = {
248879,
},
["Prototype Gravitational Reduction Slippers - Jump 02"] = {
248880,
},
["Prototype Gravitational Reduction Slippers - Jump 03"] = {
248881,
},
["Netted!"] = {
248883,
},
["Carry Satchel"] = {
248886,
},
["Warp Out"] = {
248893,
},
["Holy Fade In with Light Beam (Spawn)"] = {
248895,
},
["Teleport To Recall Beacon"] = {
248899,
},
["A Harsh Mistress - Clear Auras"] = {
248903,
},
["Empowerment Potion"] = {
248905,
},
["A Harsh Mistress - Text Aura 01"] = {
248907,
},
["A Harsh Mistress - Text Aura 02"] = {
248908,
},
["Destroy Mats - Abandon - Empyrial Breastplate"] = {
248916,
},
["Play Client Scene"] = {
248923,
248955,
258631,
258633,
279570,
281154,
},
["Feeding Dinos DNT"] = {
248924,
},
["Abandon Vehicle Teleport"] = {
248935,
249937,
249939,
},
["Voodoo of Freedom"] = {
248936,
},
["Empyrial Circlet"] = {
248937,
},
["Empyrial Hesselian Setting"] = {
248938,
},
["Empyrial Florid Malachite Setting"] = {
248939,
},
["Empyrial Crown"] = {
248940,
},
["Destroy Mats - Abandon - Empyrial Crown"] = {
248943,
},
["Crying"] = {
248944,
},
["Ground Cracks"] = {
248946,
288423,
},
["Holy Form"] = {
248948,
},
["Seared Corpse"] = {
248949,
},
["Horde Spawner"] = {
248950,
},
["Grant Light's Judgment Trigger"] = {
248952,
},
["Periodic"] = {
248957,
272952,
328005,
328759,
331360,
336104,
1236817,
},
["Biting Insects"] = {
248961,
},
["Animation Test - Cauldron"] = {
248963,
},
["Shattering..."] = {
248964,
313950,
},
["Abandon Scenario - Felwing Ledge"] = {
248966,
},
["Abandon Scenario - Dispersion of the Discs"] = {
248967,
},
["Abandon Scenario - Stirring in the Shadows"] = {
248969,
},
["Abandon Scenario - Throne of the Four Winds"] = {
248971,
},
["Abandon Scenario - Trial of Rage"] = {
248973,
},
["Animation Test - Sharpening Stone"] = {
248975,
},
["Animation Test - Jar Hold"] = {
248977,
},
["Felbroken"] = {
248978,
248979,
},
["Voidbroken"] = {
248980,
248981,
},
["Army of the Light"] = {
248982,
248983,
},
["Grant Call to the Light"] = {
248997,
},
["Animation Test - Troll Wheelbarrow"] = {
248998,
},
["Grant Vindicaar Cloaking Device"] = {
249000,
},
["Grant Vindicaar Teleport Beacon"] = {
249001,
},
["Choose Vindicaar Teleport Beacon"] = {
249002,
},
["Choose Lightforged Warframe"] = {
249003,
},
["Grant Lightforged Mech Suit"] = {
249004,
},
["Spawn Door"] = {
249005,
249915,
249950,
},
["Grand Shift"] = {
249009,
},
["Create Onion"] = {
249012,
},
["Feedback - Burning Embers"] = {
249015,
},
["Placed Kill Credit"] = {
249046,
249938,
250116,
258232,
258613,
},
["Apocalypse Blast Trigger"] = {
249048,
},
["+2 Victory Points!"] = {
249049,
},
["+1 Victory Point!"] = {
249050,
},
["+16 Victory Points!"] = {
249051,
},
["+12 Victory Points!"] = {
249052,
},
["Empowerment - Yellow"] = {
249053,
249907,
},
["Empowerment - Red"] = {
249054,
249908,
},
["Empowerment - Green"] = {
249055,
249909,
},
["Empowerment - Blue"] = {
249056,
249910,
},
["Cancel Aura and Update Phase Shift"] = {
249059,
392769,
},
["Area Trigger - On Enter Cast Spell On Area Trigger Creator (Only Own Summons)"] = {
249061,
},
["Area Trigger - On Leave Cast Spell On Area Trigger Creator (Only Own Summons)"] = {
249062,
},
["Let It Out"] = {
249063,
256204,
},
["7.3 Test (Area Trigger Range Check Summons) - ELM"] = {
249064,
},
["Frogs Captured"] = {
249076,
},
["Speak to Zul Loyalist"] = {
249083,
277176,
277177,
},
["Messenger Beast"] = {
249092,
249093,
},
["Teleporter"] = {
249094,
1224523,
1230515,
1230526,
1230527,
1264244,
1264261,
1264267,
},
["Mod Scale +40 %"] = {
249096,
1271264,
},
["Battle Suit Cosmetic Field of Fire"] = {
249099,
249100,
},
["Credit - Onion Looted"] = {
249102,
},
["Breaching the Gates"] = {
249106,
249107,
},
["Release Bloodflies"] = {
249108,
250131,
},
["Administering Venom"] = {
249110,
250132,
},
["Boss Fell Reaver Approach"] = {
249111,
249112,
},
["Boss Fel Reaver Defeated"] = {
249117,
},
["Drain Sapped Voidlord Cosmetic"] = {
249120,
},
["Final Doom"] = {
249121,
467900,
},
["Boss Portal Keeper Approach"] = {
249124,
},
["Boss Portal Keeper Defeated"] = {
249125,
},
["Disease Shield"] = {
249129,
},
["Famished Broken Cannibalize Ooze Cosmetic"] = {
249133,
},
["Boss Hounds Approach"] = {
249145,
249424,
},
["Boss Hounds Defeated"] = {
249147,
},
["Boss War Council Approach"] = {
249152,
},
["Boss War Council Defeated"] = {
249154,
},
["Payload Attached"] = {
249197,
249524,
},
["Boss Eonar Approach"] = {
249247,
},
["Burning Rift"] = {
249253,
249254,
},
["Fel Rift"] = {
249265,
},
["Counter"] = {
249279,
249821,
253683,
255342,
385256,
},
["Summon Demon Combatant"] = {
249280,
},
["Eonar Transform"] = {
249296,
},
["Maddened Strike"] = {
249298,
},
["Summon Lightforged Combatant"] = {
249321,
255706,
},
["Attunement - Yellow"] = {
249323,
},
["Attunement - Red"] = {
249324,
},
["Attunement - Green"] = {
249325,
},
["Attunement - Blue"] = {
249326,
},
["Reforging Armory Key"] = {
249330,
},
["Summon Ethereal Guards"] = {
249335,
249336,
},
["Cruising Speed"] = {
249352,
},
["Wraith Mode"] = {
249359,
249362,
},
["Bandaging..."] = {
249366,
},
["Boss Eonar Saved"] = {
249373,
},
["War Supply Cache"] = {
249376,
249378,
},
["Cosmetic Heal Channel"] = {
249402,
1294294,
},
["Ruination"] = {
249425,
249429,
249430,
249453,
428522,
434635,
434636,
},
["Wing 01 Cleared"] = {
249441,
249674,
},
["Vindicaar Departure"] = {
249454,
},
["Vindicaar Arrival"] = {
249456,
},
["Fragment Cosmetic Cover"] = {
249470,
},
["Hard to Port!"] = {
249489,
},
["Hard to Starboard!"] = {
249490,
},
["Full Speed Ahead!"] = {
249491,
},
["Kul Tiran Corvette"] = {
249498,
},
["Generic - Town Advert - Socialize with passerby (target self)"] = {
249526,
},
["Demolished"] = {
249535,
356039,
},
["Engines"] = {
249536,
},
["Blasting Run"] = {
249544,
},
["Port Cannons, Fire!"] = {
249592,
},
["Starboard Cannons, Fire!"] = {
249594,
},
["Tailwind"] = {
249597,
308200,
374154,
375556,
378105,
},
["Generic - Town NPC - Worker - Push Need - Carry Load to Drop Point, Self"] = {
249650,
},
["Armory Seal"] = {
249655,
},
["Open the Armory"] = {
249656,
},
["Reverberating Decimation"] = {
249680,
249686,
},
["Generic - Town NPC - Worker - Remove Need - Carry Load to Drop Point, Self"] = {
249683,
},
["Start Match"] = {
249685,
249862,
253671,
253672,
},
["Switch Seat"] = {
249695,
},
["Chopping Food"] = {
249697,
},
["Reset Faction"] = {
249708,
253674,
260915,
},
["Propeller"] = {
249716,
249725,
},
["Carry Barrel"] = {
249732,
260516,
302318,
306708,
312430,
317266,
317397,
1235262,
1241997,
},
["Boss Bounty Hunter Approach"] = {
249794,
},
["Boss Engineer Approach"] = {
249802,
},
["Commander Atalaa Killed"] = {
249805,
},
["Boss Engineer Defeated"] = {
249807,
},
["Attack Aura"] = {
249865,
},
["Winner"] = {
249868,
255320,
255335,
369809,
369810,
412514,
},
["Donkey Kick"] = {
249869,
},
["Micronax"] = {
249889,
},
["Searing Claws"] = {
249875,
},
["Blistering Wave"] = {
249880,
249881,
},
["Micronax Focus"] = {
249888,
},
["Holy Retribution"] = {
249897,
250366,
254521,
254523,
},
["Holy Retribution Cosmetic"] = {
249898,
249899,
},
["Summon Breakable Barrier 3"] = {
249906,
},
["Training Course - Ping Controller"] = {
249911,
},
["Weapons Upgrade"] = {
249920,
},
["Fel Leak"] = {
249922,
},
["Witch Doctor Mask"] = {
249925,
},
["Soulspawn"] = {
249926,
},
["Dissolve Out"] = {
249944,
262165,
},
["Start the Shadowguard Assault Conversation"] = {
249945,
},
["Destroy the Wall, Start the Assault"] = {
249952,
},
["Primal Obliterum"] = {
249954,
249956,
249957,
249958,
249959,
249960,
249961,
249962,
249964,
249965,
249966,
},
["Summon Locus Walker After Boss 2"] = {
249955,
},
["Locus Walker Takes the Staff Pt 1 Conversation"] = {
249963,
},
["Despawn Saprish's Staff"] = {
249967,
},
["Holy Weapon"] = {
249976,
},
["Blazing Sky"] = {
249984,
270758,
},
["No Azerite Residue"] = {
249986,
},
["Alleria Initial Conversation"] = {
249987,
},
["Dark Ejection"] = {
249994,
},
["Ridiculous Speed"] = {
249998,
},
["Leeching Power Step 02 Convo"] = {
249999,
},
["Alleria Describes L'ura Conversation"] = {
250011,
},
["Echoes of Shadra"] = {
250020,
256116,
257066,
257074,
257291,
258611,
263092,
263094,
},
["Leeching Power Intro Convo"] = {
250014,
},
["Leeching Power Step 03 Convo"] = {
250015,
},
["Leeching Power Step Outro Convo"] = {
250016,
},
["Start Final Argus Dungeon Scene (No Cutscene)"] = {
250018,
},
["Alleria Transforms Conversation (No Cutscene)"] = {
250019,
},
["Start Final Argus Dungeon Scene (With Cutscene)"] = {
250021,
},
["Alleria Transforms Conversation (With Cutscene) Pt 1"] = {
250024,
},
["Alleria Transforms Conversation (With Cutscene) Pt 2"] = {
250025,
},
["Flame Conversation"] = {
250026,
},
["Void Alleria Form"] = {
250027,
},
["Determine Argus Dungeon Ending"] = {
250029,
},
["Draining Blood"] = {
250031,
},
["VT"] = {
250035,
},
["ADRPVT Ended"] = {
250038,
},
["Defenseless"] = {
250044,
360415,
},
["Create Etching"] = {
250052,
250054,
250056,
250058,
},
["Sessile On"] = {
250061,
},
["Sessile Off"] = {
250062,
},
["Kajosh Scroll Guidance"] = {
250082,
},
["Credit - Lucille Waycrest"] = {
250087,
},
["Explosive Charge"] = {
250090,
271451,
329598,
},
["Ping Reade"] = {
250098,
},
["Conversation - Area Secured"] = {
250099,
},
["Vigilant Activated"] = {
250100,
},
["Skeletal Swing"] = {
250102,
},
["Credit - Villager 01 Questioned"] = {
250105,
},
["Credit - Villager 02 Questioned"] = {
250106,
},
["Credit - Villager 03 Questioned"] = {
250107,
},
["Credit - Villager 04 Questioned"] = {
250108,
},
["Credit - Villager 05 Questioned"] = {
250109,
},
["Credit - Villager Questioned"] = {
250110,
},
["Lo'gwush the Valiant"] = {
250115,
},
["Blast Off! Impact"] = {
250117,
},
["Ping Lucille"] = {
250118,
},
["Tell Rebecca to Move to Loc C"] = {
250119,
},
["Touch of Krag'wa Dispell"] = {
250134,
},
["Foul Steps"] = {
314361,
314364,
},
["Azerite Grenade"] = {
250141,
258672,
274680,
},
["Vantus Rune: Aggramar"] = {
250143,
250144,
},
["Vantus Rune: Argus the Unmaker"] = {
250145,
250146,
},
["Vantus Rune: Kin'garoth"] = {
250147,
250148,
},
["Vantus Rune: Eonar the Lifebinder"] = {
250149,
250150,
},
["Vantus Rune: Garothi Worldbreaker"] = {
250152,
250153,
},
["Blood Bags"] = {
250154,
},
["Vantus Rune: Felhounds of Sargeras"] = {
250155,
250156,
},
["Vantus Rune: Imonar the Soulhunter"] = {
250157,
250158,
},
["Vantus Rune: Portal Keeper Hasabel"] = {
250159,
250160,
},
["Vantus Rune: The Coven of Shivarra"] = {
250162,
250163,
},
["Vantus Rune: Varimathras"] = {
250164,
250165,
},
["Vantus Rune: War Council"] = {
250166,
250167,
},
["Velen Flashback: Escape from Argus"] = {
250174,
254671,
},
["Lightforged Satchel Charge"] = {
250175,
},
["Despawn Velen"] = {
250178,
},
["Amplify Void Tear"] = {
250182,
250185,
251115,
251116,
},
["Blasting Beam"] = {
250186,
253000,
},
["Max Energy"] = {
250189,
290275,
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
["Reanimation Totem"] = {
253626,
},
["Summon Blood Beast, On Fire"] = {
250198,
},
["Collect Earworm"] = {
250199,
},
["Burned with Fire"] = {
250201,
},
["The Child of Light and Shadow"] = {
250203,
254677,
1270272,
},
["Warp-In Complete"] = {
250204,
},
["Soul Totem"] = {
250210,
255642,
},
["Astralfall"] = {
250225,
250226,
},
["Soul Anchor"] = {
250229,
256675,
259537,
},
["Event - Onions Cut"] = {
250231,
},
["Event - Flies Released"] = {
250232,
},
["Event - Toxin Given"] = {
250233,
},
["Obliteration Beam"] = {
250234,
250235,
250236,
250237,
250239,
250242,
252459,
279896,
280935,
},
["Rapid Decay"] = {
250694,
250696,
250697,
},
["Power Dilation"] = {
250244,
},
["Waning Power"] = {
250246,
427626,
},
["Void Portal Channel"] = {
250250,
},
["Temporal Precognition"] = {
250252,
250253,
252488,
},
["ReadyWeapon"] = {
250254,
},
["Empowered Shock Lance"] = {
250255,
},
["Toxic Leap"] = {
250708,
395961,
},
["Dragon to Humanoid Transform"] = {
250260,
},
["Drop It!"] = {
250261,
267134,
},
["Stolen Scrolls"] = {
250265,
},
["Generic Energize 50 Energy"] = {
250274,
},
["Submerged - NYI"] = {
250277,
},
["Poisoned Blowdarts"] = {
250278,
},
["Damaged Suit"] = {
250279,
250286,
},
["Fury of the Light"] = {
250281,
250282,
250283,
},
["Scroll of Illusion: Scamp"] = {
250284,
},
["Recently Poisoned"] = {
250291,
},
["Light's Judgment Cooldown"] = {
250300,
},
["Check if both quests are completed"] = {
250304,
},
["Drop Blood Bag"] = {
250308,
250310,
},
["Free Lightforged"] = {
250325,
},
["Lightforged Ally"] = {
250327,
250336,
250339,
250341,
},
["Torment of Aman'Thul"] = {
250335,
252479,
259068,
},
["Summon Spirit Zombie"] = {
250338,
},
["Nature Dissolve Out DNT"] = {
250344,
},
["Bwonsamdi Follower"] = {
250354,
},
["Dust to Dust"] = {
250355,
},
["NPC Burning Corpses"] = {
250358,
},
["Cave Dweller"] = {
250364,
},
["Noxious Stench"] = {
301826,
},
["Heart of Light"] = {
250383,
},
["Refractive Shell"] = {
250386,
},
["Summon Earworms"] = {
250387,
},
["Feline Rush"] = {
250396,
250397,
250398,
250399,
},
["Test Armor"] = {
250400,
},
["Evacuating"] = {
250404,
319079,
319295,
319760,
1239742,
},
["Raw Meat"] = {
294947,
},
["Destroyed Suit"] = {
250427,
},
["Drunk Anims"] = {
250429,
},
["Matrix Fire Up"] = {
250430,
},
["Matrix Bunny"] = {
250431,
},
["Lightforged Warframe Activated"] = {
250437,
},
["Consume Food"] = {
250438,
250439,
250493,
},
["Blood Morph"] = {
250451,
258080,
},
["Earthbreaker"] = {
250453,
418119,
433216,
435020,
435022,
435024,
},
["Blood Communication"] = {
250465,
},
["A Colorful Key - Kill Credit - Blue Gem"] = {
250468,
},
["A Colorful Key - Kill Credit - Red Gem"] = {
250469,
},
["A Colorful Key - Kill Credit - Green Gem"] = {
250470,
},
["A Colorful Key - Kill Credit - Orange Gem"] = {
250471,
},
["A Colorful Key - Kill Credit - Purple Gem"] = {
250472,
},
["A Colorful Key - Kill Credit - Yellow Gem"] = {
250473,
},
["Buff Ground Visual"] = {
250476,
},
["Spike Tile"] = {
250477,
},
["Mogu Traps"] = {
250480,
},
["Island Healing And Damage Increase"] = {
250483,
},
["AI Avoidance Stalker"] = {
250496,
},
["Taxi Node"] = {
250498,
},
["[DNT] Q: 47696 General Trigger 1"] = {
250506,
},
["[DNT] Q: 47696 General Trigger 2"] = {
250508,
},
["AI Cast - Blue Gem"] = {
250512,
},
["AI Cast - Green Gem"] = {
250513,
},
["AI Cast - Orange Gem"] = {
250514,
},
["AI Cast - Purple Gem"] = {
250515,
},
["AI Cast - Red Gem"] = {
250516,
},
["AI Cast - Yellow Gem"] = {
250517,
},
["Landing Shake"] = {
250519,
250520,
},
["Lightning Shake"] = {
250521,
},
["Yellow Beam"] = {
250525,
},
["Orange Beam"] = {
250526,
},
["Spirit Essence"] = {
1233447,
1284646,
1293072,
1293091,
},
["Lich Shield"] = {
250532,
},
["Final Beam"] = {
250534,
},
["Anim Replacement - Siren Stand"] = {
250535,
},
["Class Hall - Brawlers - Fight 04 - Clear Overmax Reward Credit"] = {
250536,
},
["Class Hall - Brawlers - Fight 03 - Clear Overmax Reward Credit"] = {
250537,
},
["Class Hall - Brawlers - Fight 02 - Clear Overmax Reward Credit"] = {
250538,
},
["Class Hall - Brawlers - Fight 01 - Clear Overmax Reward Credit"] = {
250539,
},
["Class Hall - Brawlers - Intro - Clear Reward Credit"] = {
250540,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 01"] = {
250541,
},
["[DNT] Q: 47696 General Trigger 3"] = {
250542,
},
["Lugeia's Song"] = {
250543,
},
["Poke Lich"] = {
250544,
},
["Teach Taxi Node: Vindicaar 1"] = {
250545,
},
["Players Cast Ending"] = {
250553,
},
["Bwonsamdi's Ritual"] = {
250560,
},
["Lighting Torch..."] = {
250572,
},
["Stupefying Roar"] = {
250573,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 02"] = {
250574,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 03"] = {
250575,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 04"] = {
250576,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 05"] = {
250577,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 06"] = {
250578,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 07"] = {
250579,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 08"] = {
250580,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 09"] = {
250581,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 10"] = {
250582,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 11"] = {
250583,
},
["Stasis Channel"] = {
250584,
251046,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 01"] = {
250588,
},
["Cosmetic - Emote Eat (Blood)"] = {
250594,
},
["Battle Incense"] = {
250595,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 02"] = {
250598,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 03"] = {
250600,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 04"] = {
250601,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 05"] = {
250602,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 06"] = {
250603,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 07"] = {
250604,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 08"] = {
250605,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 09"] = {
250606,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 10"] = {
250607,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 11"] = {
250608,
},
["Kill Credit: Chronicler Arnlek (H)"] = {
250612,
},
["Placeholder Pacing Quest"] = {
250614,
250615,
},
["Summon Turalyon and Event Validation"] = {
250620,
},
["Soul Collapse"] = {
250624,
},
["Phylactery Explode"] = {
250626,
},
["Validated Quest Accept"] = {
250633,
253274,
254816,
254831,
258666,
262110,
272917,
273440,
289392,
298984,
325309,
329079,
330507,
352591,
},
["Coalesced Flame"] = {
250634,
250676,
253082,
},
["Black Hole Channel"] = {
250635,
},
["Board Vehicle - Trip 001"] = {
250636,
},
["Periodic Void Missile"] = {
250640,
250643,
250644,
254745,
254746,
},
["Chieftain's Salve"] = {
251088,
},
["Void Orb Channel"] = {
250649,
},
["Encounter Start"] = {
250650,
332151,
},
["General Trigger 1:  Chronicler Arnlek (H)"] = {
250651,
},
["Void Affliction Channel"] = {
250654,
},
["Xibala Spawned DNT"] = {
250657,
},
["Xibala Ping Player"] = {
250659,
},
["Rift Smash"] = {
250660,
250661,
250730,
250850,
251679,
251680,
251681,
},
["Ghostly Haunting"] = {
250665,
255281,
255364,
255468,
},
["Soulburst"] = {
1226093,
1226112,
1239729,
},
["Plague Tinged"] = {
250674,
250678,
},
["Something Stirs"] = {
250687,
250688,
250689,
250690,
},
["Arrival at Wing 03"] = {
250695,
},
["Enter Holy Area"] = {
250698,
},
["Aggramar Boss Approach"] = {
250700,
250728,
},
["Pyrox Trigger Aura"] = {
250705,
},
["Summon Trigger"] = {
250710,
},
["Animate Sphere"] = {
250715,
250717,
},
["Ribbon of Souls Fountain"] = {
250719,
256668,
},
["Teach Taxi Node: Krokul Hovel"] = {
250720,
},
["Smoldering Rift"] = {
250722,
},
["Check World State"] = {
250731,
251553,
},
["Gravebloom Salve"] = {
250733,
},
["Copy Appearance"] = {
250738,
319431,
319542,
460992,
},
["Grave Vision"] = {
250741,
},
["Force Cast Copy Appearance"] = {
250743,
},
["Searchlight"] = {
250744,
},
["Sealed Void Cache Visual"] = {
250745,
},
["Cosmic Glare"] = {
250752,
250755,
250757,
250758,
250763,
250824,
250900,
},
["Released Sludge"] = {
250764,
},
["Leeching Void"] = {
251498,
},
["Void Leech"] = {
451311,
},
["Holding an Apple"] = {
250769,
},
["Holding a Potion"] = {
250770,
},
["Explosive Munitions"] = {
250771,
250772,
},
["Loading Cannon"] = {
252505,
},
["Chadwick Paxton Forsaken Bleeding"] = {
250778,
},
["Fixing Chadwick"] = {
250780,
254820,
},
["Recovering legs..."] = {
250782,
},
["Exothermic Rift"] = {
250789,
},
["Alleria Breaks Free"] = {
250791,
},
["Windrunner's Resolve"] = {
250792,
250794,
},
["Check if all quests are completed"] = {
250795,
},
["Approach Varimathras"] = {
250797,
254650,
},
["Launch Void Elf Unlock Scenario"] = {
250798,
},
["Soul Beam Impact"] = {
250799,
},
["Pyrochlastic Burst"] = {
250805,
250807,
250808,
},
["Boss Coven Defeated"] = {
250806,
},
["Enter Ruins Talking Head"] = {
250810,
},
["Brainsucker"] = {
250811,
},
["Eat Fly"] = {
250812,
},
["Hold Hammer and Nail"] = {
250817,
362776,
},
["Breaking..."] = {
250819,
252030,
264391,
},
["Purifying Flame"] = {
267795,
267802,
268173,
268176,
268392,
268393,
268789,
274192,
},
["Incited"] = {
250826,
250828,
},
["Fel Heart of Argus"] = {
250827,
251493,
251494,
254810,
},
["Vindicaar Teleport Beacon"] = {
250831,
},
["Current Complete Talking Head"] = {
250833,
},
["Void Tendril"] = {
277652,
277654,
453395,
},
["Introducing Yourself"] = {
250837,
},
["Completion Event"] = {
250838,
},
["Current Complete Delay"] = {
250839,
},
["Completion Event Delay"] = {
250842,
250843,
},
["Skycaller Gem"] = {
250845,
250849,
250996,
},
["Evaporated"] = {
250847,
},
["Destroyed Ship"] = {
250851,
},
["Crashing Ship"] = {
250852,
},
["Cave Glow"] = {
250854,
},
["Summon Wicker Man"] = {
250858,
251555,
},
["Range Check Area Trigger"] = {
250861,
},
["Summon Joan escort NPC"] = {
250862,
},
["Reckless Stomp"] = {
250863,
250868,
290543,
290544,
},
["Ambush 1"] = {
250864,
},
["Favor of the Sea"] = {
250865,
250866,
255452,
},
["Coastal Healing Potion"] = {
252382,
252383,
},
["Coastal Mana Potion"] = {
252385,
252386,
},
["Coastal Rejuvenation Potion"] = {
252388,
252389,
},
["Phase Exclusion Aura"] = {
250874,
258437,
},
["Phase Exclusion Aura Cancel"] = {
250875,
},
["Water Cast"] = {
250876,
},
["Vindicaar"] = {
250877,
},
["Lightfoot Potion"] = {
252394,
252395,
},
["Netherlight Fortification"] = {
250879,
},
["Felshock Bombardment"] = {
250880,
250887,
250888,
290546,
290548,
290549,
},
["Soul Beam Visible DNT"] = {
250881,
},
["Cancel Aura: Soul Beam Visible DNT"] = {
250882,
},
["Kill Credit - Crest of Knowledge"] = {
250884,
},
["Ride Rowboat"] = {
250886,
},
["Vindicaar Goes Gold"] = {
250890,
250892,
},
["Light's Protection"] = {
250893,
250895,
414382,
416799,
461243,
},
["Ambush 2"] = {
250894,
},
["PH Wicker Man Transform"] = {
250902,
},
["Bloody Leap"] = {
250904,
250909,
},
["Teach Taxi Node: Destiny Point"] = {
250905,
},
["Call of the Void Stalker"] = {
251035,
251121,
},
["Lovesick"] = {
250911,
},
["Rocket Parachute"] = {
250917,
250921,
361929,
},
["Fel Sludge Immunity"] = {
250924,
},
["Sundering Crash"] = {
251276,
},
["Ambient"] = {
250928,
250930,
},
["Taint of the Blood God"] = {
250932,
},
["Rusty Claws"] = {
250937,
250938,
},
["Cancel Ride Rowboat"] = {
250940,
},
["Overloaded Skycaller Gem"] = {
250942,
250959,
250995,
},
["Soulorb"] = {
250944,
},
["Cancel Target Hold Oar"] = {
250945,
},
["Advert: I'm a Critter"] = {
250946,
},
["Instakill: Critter"] = {
250948,
},
["Judgment Bolt"] = {
250949,
},
["Vile Expulsion"] = {
269836,
269842,
},
["Reaping Blades"] = {
250951,
250953,
},
["Lingering Essence"] = {
250954,
},
["Potion of Concealment"] = {
250960,
252400,
252401,
},
["Dread Crush"] = {
250961,
250962,
},
["Overpowering Flurry"] = {
250963,
254432,
},
["Reverse Cast Judgment Bolt"] = {
250965,
},
["Introduction Conversation"] = {
250967,
250968,
250969,
250970,
250973,
250974,
250975,
250976,
250977,
250978,
250979,
250980,
250981,
250982,
250983,
250984,
250986,
250987,
250988,
250989,
250990,
250991,
250992,
250993,
251003,
251004,
251005,
251006,
251010,
251011,
251012,
251013,
251014,
251015,
251016,
},
["Establishing Base"] = {
250994,
},
["Warn about Skycaller Gem"] = {
250997,
},
["Armor Up"] = {
250999,
},
["Ritual Circle Drawing"] = {
251002,
},
["Step Advance Conversation"] = {
251008,
},
["Credit - Cairn interact"] = {
251019,
},
["Deliver Fish"] = {
251025,
},
["Summon Lightforged Combatant Battleground"] = {
251036,
},
["Summon Flynn Escort"] = {
251037,
},
["Void Ethereal Spawn"] = {
251038,
},
["Rending Clip"] = {
251040,
254320,
},
["Teleport: The Vindicaar"] = {
251041,
},
["Dread Rush"] = {
251042,
251043,
},
["Explosive Fel Rune"] = {
251047,
},
["Pig Heart"] = {
251049,
},
["Explosions"] = {
251052,
251060,
},
["Tunnelport"] = {
251053,
251054,
251055,
251056,
},
["Seeping Claws"] = {
251058,
},
["Flynn Throws Flask"] = {
251065,
},
["Circle of Light"] = {
251076,
251077,
348540,
},
["Dark Visions"] = {
251083,
},
["Grind Ingredients"] = {
251087,
},
["Crash Down"] = {
251089,
282245,
283394,
287796,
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
["Order Bombardment"] = {
251091,
},
["Dread Swing"] = {
251094,
},
["Purple Path"] = {
251095,
},
["Orange Path"] = {
251097,
},
["Green Path"] = {
251098,
},
["Purple Path Cat Marks"] = {
251101,
},
["Beat Da Drums - Ritual"] = {
251106,
},
["Plant Bomb"] = {
251112,
251174,
251175,
},
["Embedded Spores"] = {
251123,
},
["Glacial Sphere"] = {
251128,
},
["Righteous Shield"] = {
251133,
},
["Void Elf Void Storm"] = {
251139,
262605,
},
["Serving Platter"] = {
251140,
280936,
299038,
301745,
312783,
317289,
317830,
318386,
318435,
321977,
323470,
323621,
323634,
333084,
333834,
337506,
466054,
},
["Sea Mist Potion"] = {
252397,
252398,
},
["Whoosh!"] = {
275329,
275330,
},
["Spore Stalk"] = {
251153,
},
["Fel Wave"] = {
251155,
},
["Unstable Concoctions"] = {
251164,
},
["Downward Smash"] = {
251166,
316954,
},
["Override"] = {
251167,
267009,
338480,
397828,
397829,
397835,
397836,
397837,
397839,
397840,
397841,
397845,
406532,
431710,
431712,
431797,
461552,
461554,
461564,
461565,
461566,
461567,
461624,
461626,
461627,
},
["Crackling Fel"] = {
251170,
251173,
},
["Turalyon Talkie 1"] = {
251171,
},
["Turalyon Talkie 2"] = {
251177,
},
["Turalyon Talkie 3"] = {
251178,
},
["Turalyon Talkie 4"] = {
251179,
},
["Turalyon Talkie 5"] = {
251180,
},
["Turalyon Talkie 6"] = {
251181,
},
["Turalyon Talkie 7"] = {
251182,
},
["8.0 Nazmir Hand-off - Summons Aura"] = {
251183,
},
["Maintain Rokhan Summoning"] = {
251184,
251236,
},
["Leaping Thrash"] = {
251187,
251188,
257969,
257970,
257971,
264682,
264683,
323107,
323110,
330693,
330694,
427292,
427293,
428096,
428097,
454629,
454630,
454634,
},
["Shipyard Explosion"] = {
251189,
},
["Unleash the Light"] = {
251192,
},
["Sorvos State"] = {
251193,
},
["Maintain Jo'Chunga Summoning"] = {
251195,
256335,
},
["Summon Narez"] = {
251196,
},
["Maintain Bwu'ja Summoning"] = {
251197,
},
["Maintain Narez Summoning"] = {
251200,
},
["Maintain Zel'duk Summoning"] = {
251201,
},
["Summon Zel'duk"] = {
251202,
},
["Cosmetic - Demonic Circle (scale x2; Visual in Front)"] = {
251204,
},
["Tell Rebecca to Move onto the Path for the Escort"] = {
251207,
},
["Void Elf Voidwraith Portal Visual"] = {
251208,
},
["Trawler Totem"] = {
251216,
},
["Rift Boss Spawn"] = {
251212,
},
["Tear Down"] = {
251218,
},
["Poke Rokhan"] = {
251221,
},
["Unstable Fel Crystal"] = {
251225,
251233,
},
["Baldrazar Intro Convo"] = {
251227,
},
["Reanimate construct"] = {
251229,
251237,
},
["Steelskin Potion"] = {
252334,
252335,
},
["Cancel Rokhan Summon"] = {
251239,
},
["Cancel Aura: Critter Advert"] = {
251241,
},
["Dread Inspiration"] = {
251245,
},
["Brutish Slam"] = {
251246,
},
["Destroying Soul Coffer"] = {
251249,
},
["Keula's Helper"] = {
251253,
251257,
},
["Scare Pterrordax"] = {
251262,
251263,
},
["Fel Backdraft"] = {
251265,
},
["Ghostly Troll Child - Complete"] = {
251270,
},
["Pterrorfying Roar"] = {
251274,
},
["Screaming Pterrordax"] = {
251275,
},
["Corrupted Blades"] = {
251279,
251280,
251282,
},
["Come to me"] = {
251283,
},
["Obey"] = {
251284,
},
["Void Tentacles"] = {
251285,
},
["Arrow (Miss)"] = {
251287,
},
["Take Copper"] = {
251289,
251297,
},
["Claw Hands"] = {
251292,
},
["Give Copper"] = {
251294,
},
["Maze"] = {
251301,
251304,
},
["Colossal Blowback"] = {
251302,
330461,
338362,
},
["Transmute: Herbs to Ore"] = {
251305,
},
["Transmute: Herbs to Cloth"] = {
251306,
},
["Transmute: Ore to Gems"] = {
251311,
},
["Potion of Bursting Blood"] = {
252341,
252342,
265514,
},
["Imperious Beam"] = {
251317,
251318,
},
["Form of the Great Eagle"] = {
251320,
},
["Caustic Leakage"] = {
251324,
},
["Spit Tar"] = {
251329,
},
["Oily Slap"] = {
251330,
},
["Dusk Strike"] = {
251337,
251338,
},
["Unearthly Howl"] = {
251341,
},
["Flynn's Spyglass"] = {
251342,
280097,
},
["Bloodform"] = {
251344,
254119,
},
["_JKL - EF test"] = {
251351,
},
["Focusing Power"] = {
251356,
},
["Shadowy Ghost Visual Angry"] = {
251361,
},
["Construct Building"] = {
251362,
251407,
251410,
251476,
251477,
255867,
255868,
255869,
259031,
259176,
259559,
259560,
259992,
260017,
260024,
260039,
264536,
273957,
273964,
274325,
274328,
274331,
274333,
274334,
274378,
274381,
274535,
274537,
},
["Staff of the Frosty Cavedweller"] = {
251364,
253705,
265287,
265693,
265694,
265695,
},
["Teleport A- Start"] = {
251367,
},
["Teleport B - Dismantled Portal"] = {
251368,
},
["Teleport C - Image of Saprish"] = {
251369,
},
["Teleport D - Voidforge"] = {
251370,
},
["Seaweed Credit"] = {
251371,
},
["Quad Strike"] = {
251386,
251399,
},
["Old God Dissolve Out"] = {
251389,
},
["Destroy Door"] = {
251391,
258059,
},
["Frenzied"] = {
251392,
461978,
},
["Ethereal Talkie 01"] = {
251393,
},
["Ethereal Talkie 02"] = {
251394,
},
["Ethereal Talkie 03"] = {
251395,
},
["Ethereal Talkie 04"] = {
251396,
},
["Summon Finale Gate"] = {
251397,
},
["Close Finale Gate"] = {
251398,
},
["Carry Scythe"] = {
251400,
},
["Uncontrollable"] = {
251401,
},
["Carry Bundle"] = {
251405,
},
["Kill Credit: Peon"] = {
251415,
},
["Summon Peon"] = {
251420,
258411,
},
["Legion Ship Invasion Spawn"] = {
251446,
},
["Pit Slag"] = {
251452,
251455,
251456,
},
["Abyssal Embrace"] = {
442422,
},
["Void Stalking"] = {
251459,
251461,
},
["Training Course - Ping Devilsaur & Finale Handler"] = {
251460,
},
["Throw Wreckage"] = {
251462,
},
["Vindicaar Matrix Crystal"] = {
251463,
255529,
},
["Credit - Evelyn Pare"] = {
251464,
},
["Druid Transform Visual"] = {
251471,
},
["Complete Scenario / Teleport To Deliverance Point"] = {
251472,
},
["Restriction Aura [DNT]"] = {
251474,
282270,
},
["Vindicaar Destroys Door"] = {
251475,
},
["Vile Spew"] = {
1286778,
1286869,
1286974,
},
["Protective Shielding"] = {
251501,
},
["Absorbing Lifeforce"] = {
251503,
},
["Upgrade Building"] = {
251511,
251512,
259524,
259525,
260082,
260085,
274329,
274330,
274525,
274526,
274547,
274550,
},
["Holy Onslaught"] = {
251521,
},
["Arcanetic Blowback"] = {
251529,
},
["Send Event - Vindicaar Destroys Door"] = {
251530,
},
["Summon Hunter's Freed Ghost"] = {
251536,
},
["Call Sar'jun"] = {
251537,
},
["Locus-Walker's Gift"] = {
251538,
251539,
251543,
251561,
},
["Anti-Eject"] = {
251540,
},
["Tell Riders to Abandon Vehicle"] = {
251544,
},
["Credit - Wicker Burned"] = {
251545,
},
["Brazier's Warmth"] = {
251547,
},
["Hunter Phase Exclusion Aura"] = {
251551,
},
["Hunter Phase Exclusion Aura Cancel"] = {
251552,
},
["Kill Credit - Dangerous Dino"] = {
251554,
},
["Phase Exclusion"] = {
251556,
253002,
253872,
254186,
254939,
259526,
264152,
},
["Cancel Phase Exclusion"] = {
251557,
253003,
254179,
254187,
254940,
259528,
264156,
},
["Ping Wicker Man"] = {
251558,
},
["Current Complete Conversation"] = {
251560,
},
["Crippling Cold"] = {
251563,
},
["Purple Team"] = {
251567,
251578,
},
["Aura of Dissipation"] = {
251568,
},
["Priest Phase Exclusion Aura"] = {
251573,
},
["Priest Phase Exclusion Aura Cancel"] = {
251574,
},
["Tell Mercy to Move to Loc B"] = {
251576,
},
["Purple Team Horde"] = {
251579,
},
["Cosmetic - Infected Corpse"] = {
251583,
},
["Burst of Shadow"] = {
251585,
},
["Divine Barrage"] = {
251590,
251591,
251593,
},
["Burnt Corpse"] = {
251596,
},
["On Fire, Dissolve"] = {
251602,
},
["Worship"] = {
251603,
307003,
337359,
},
["Dead Infected Corpse"] = {
251604,
},
["Dead Infected Corpse On Fire"] = {
251607,
},
["Velen's Staff"] = {
251608,
},
["Summon Stoat"] = {
251610,
},
["Siphoning Souls"] = {
251615,
251663,
},
["Blood Bond"] = {
251616,
337957,
1267028,
1267044,
},
["Rite of Binding"] = {
251630,
},
["Searing Power"] = {
254457,
},
["Poke Urok"] = {
251639,
},
["Light's Radiance"] = {
251640,
251643,
252712,
252717,
},
["Leave Wicker Man"] = {
251647,
251648,
},
["Loti's Totem"] = {
251650,
251652,
272027,
},
["Wicker Man Eject"] = {
251653,
251655,
251669,
},
["Update Zone Auras and Phase Shift - 1 Second Delay"] = {
251654,
},
["Sur'jan's Might"] = {
251664,
},
["Check if part 1 quests have all been accepted"] = {
251670,
255816,
},
["Insignia of the Grand Army"] = {
251671,
},
["Fury of the Grand Army"] = {
251673,
251926,
},
["Voidforge Active"] = {
251686,
251688,
},
["Check if part 1 quests have all been completed"] = {
251687,
},
["Matron's Rage"] = {
251689,
},
["Azerite Powder Keg"] = {
251693,
251694,
280820,
280821,
280833,
},
["Training Course - Ping Finale Handler - Bait Event"] = {
251710,
},
["Tar Expulsion"] = {
251714,
251715,
},
["Pa'ku Pet"] = {
251717,
},
["Tackle"] = {
251723,
},
["Choice: Void Elf"] = {
251724,
},
["Choice: Lightforged Draenei"] = {
251725,
},
["Ancient Ward"] = {
251727,
297051,
297114,
297115,
297305,
300822,
300825,
300826,
389170,
389438,
389442,
},
["Ancient Blessing"] = {
251729,
},
["Fel Orbs"] = {
251731,
251732,
},
["Winds of Torment"] = {
251739,
},
["Oppressive Darkness"] = {
447023,
447025,
447042,
447047,
447049,
447075,
447104,
447107,
447112,
447119,
447120,
447150,
447154,
447236,
447237,
450633,
450635,
463083,
},
["Mass Fel Eruption"] = {
251745,
251747,
},
["Ata the Winglord"] = {
251746,
252916,
257179,
289965,
289967,
},
["Item - Hunter T21 Survival 2P Bonus"] = {
251751,
},
["Item - Hunter T21 Survival 4P Bonus"] = {
251752,
},
["Item - Hunter T21 Marksmanship 4P Bonus"] = {
251753,
},
["Item - Hunter T21 Marksmanship 2P Bonus"] = {
251754,
},
["Item - Hunter T21 Beast Mastery 2P Bonus"] = {
251755,
},
["Item - Hunter T21 Beast Mastery 4P Bonus"] = {
251756,
},
["Item - Shaman T21 Elemental 2P Bonus"] = {
251757,
},
["Item - Shaman T21 Elemental 4P Bonus"] = {
251758,
},
["Dread Scythe"] = {
251759,
251763,
251766,
251768,
},
["Blood Drainer Death"] = {
251760,
251775,
251784,
},
["Item - Shaman T21 Enhancement 4P Bonus"] = {
251761,
},
["Item - Shaman T21 Enhancement 2P Bonus"] = {
251762,
},
["Item - Shaman T21 Restoration 2P Bonus"] = {
251764,
},
["Item - Shaman T21 Restoration 4P Bonus"] = {
251765,
},
["Item - Demon Hunter T21 Havoc 2P Bonus"] = {
251767,
},
["Item - Demon Hunter T21 Havoc 4P Bonus"] = {
251769,
},
["Item - Demon Hunter T21 Vengeance 2P Bonus"] = {
251770,
},
["Volatile Lava"] = {
251772,
251916,
252649,
},
["Item - Demon Hunter T21 Vengeance 4P Bonus"] = {
251774,
},
["Item - Rogue T21 Assassination 2P Bonus"] = {
251776,
},
["Item - Rogue T21 Assassination 4P Bonus"] = {
251777,
},
["Item - Rogue T21 Outlaw 2P Bonus"] = {
251778,
},
["Edge of Obliteration"] = {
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
["Bloody Pool"] = {
251781,
251782,
252019,
252024,
},
["Item - Rogue T21 Outlaw 4P Bonus"] = {
251783,
},
["Item - Rogue T21 Subtlety 2P Bonus"] = {
251785,
},
["Pilot Warframe"] = {
251786,
251807,
},
["Item - Rogue T21 Subtlety 4P Bonus"] = {
251788,
},
["Item - Druid  T21 Feral 2P Bonus"] = {
251789,
},
["Item - Druid  T21 Feral 4P Bonus"] = {
251790,
},
["Item - Druid  T21 Guardian 2P Bonus"] = {
251791,
},
["Item - Druid  T21 Guardian 4P Bonus"] = {
251792,
},
["Teach Taxi Node: Xenedar"] = {
251793,
},
["Wounded Rage"] = {
251797,
},
["Rending Flurry"] = {
251798,
251799,
},
["Item - Druid  T21 Balance 2P Bonus"] = {
251803,
},
["Cragscaler Steed"] = {
251804,
},
["Destroying..."] = {
251805,
1301132,
},
["Item - Druid  T21 Balance 4P Bonus"] = {
251809,
},
["Sorrow"] = {
251810,
},
["Wisdom of the Grand Army"] = {
251812,
251930,
},
["Item - Druid  T21 Restoration 2P Bonus"] = {
251813,
},
["Item - Druid  T21 Restoration 4P Bonus"] = {
251814,
},
["Urgency of the Grand Army"] = {
251817,
251929,
},
["Breakable WALean 02 (Female Only, No Weapon Flip)"] = {
251818,
},
["Breakable WALean 02 (Female Only)"] = {
251819,
},
["Breakable WALean 01"] = {
251820,
},
["Item - Monk T21 Windwalker 2P Bonus"] = {
251821,
},
["Item - Monk T21 Windwalker 4P Bonus"] = {
251823,
},
["Item - Monk T21 Mistweaver 2P Bonus"] = {
251825,
},
["Item - Monk T21 Mistweaver 4P Bonus"] = {
251826,
},
["Item - Monk T21 Brewmaster 2P Bonus"] = {
251829,
},
["Item - Monk T21 Brewmaster 4P Bonus"] = {
251830,
},
["Item - Priest T21 Holy 2P Bonus"] = {
251831,
},
["Transmute: Expulsom"] = {
251832,
},
["Flask of the Currents"] = {
252348,
252349,
},
["Flask of Endless Fathoms"] = {
252351,
252352,
},
["Flask of the Vast Horizon"] = {
252354,
252355,
},
["Flask of the Undertow"] = {
252357,
252358,
},
["Followed"] = {
251840,
},
["Item - Priest T21 Holy 4P Bonus"] = {
251842,
},
["Item - Priest T21 Discipline 2P Bonus"] = {
251843,
},
["Item - Priest T21 Discipline 4P Bonus"] = {
251844,
},
["Item - Priest T21 Shadow 2P Bonus"] = {
251845,
},
["Item - Priest T21 Shadow 4P Bonus"] = {
251846,
},
["Item - Warlock T21 Affliction 2P Bonus"] = {
251847,
},
["Item - Warlock T21 Affliction 4P Bonus"] = {
251849,
},
["Item - Warlock T21 Demonology 2P Bonus"] = {
251851,
},
["Item - Warlock T21 Demonology 4P Bonus"] = {
251852,
},
["Breakable WASit"] = {
251853,
},
["Item - Warlock T21 Destruction 2P Bonus"] = {
251854,
},
["Item - Warlock T21 Destruction 4P Bonus"] = {
251855,
},
["Breakable WAGuardStand 01"] = {
251856,
},
["Item - Mage T21 Fire 2P Bonus"] = {
251857,
},
["Item - Mage T21 Fire 4P Bonus"] = {
251858,
},
["Item - Mage T21 Frost 2P Bonus"] = {
251859,
},
["Item - Mage T21 Frost 4P Bonus"] = {
251860,
},
["Item - Mage T21 Arcane 2P Bonus"] = {
251861,
},
["Item - Mage T21 Arcane 4P Bonus"] = {
251862,
},
["Item - Paladin T21 Holy 2P Bonus"] = {
251863,
},
["Breakable WAGuardStand 01 (Casual Head)"] = {
251864,
},
["Item - Paladin T21 Holy 4P Bonus"] = {
251865,
},
["Item - Paladin T21 Retribution 2P Bonus"] = {
251867,
},
["Item - Paladin T21 Retribution 4P Bonus"] = {
251868,
},
["Item - Paladin T21 Protection 2P Bonus"] = {
251869,
},
["Item - Paladin T21 Protection 4P Bonus"] = {
251870,
},
["Item - Death Knight T21 Unholy 2P Bonus"] = {
251871,
},
["Item - Death Knight T21 Unholy 4P Bonus"] = {
251872,
},
["Item - Death Knight T21 Frost 2P Bonus"] = {
251873,
},
["Beam Up"] = {
251874,
},
["Item - Death Knight T21 Frost 4P Bonus"] = {
251875,
},
["Item - Death Knight T21 Blood 2P Bonus"] = {
251876,
},
["Item - Death Knight T21 Blood 4P Bonus"] = {
251877,
},
["Item - Warrior T21 Arms 2P Bonus"] = {
251878,
},
["Item - Warrior T21 Arms 4P Bonus"] = {
251879,
},
["Item - Warrior T21 Fury 2P Bonus"] = {
251880,
},
["Item - Warrior T21 Fury 4P Bonus"] = {
251881,
},
["Item - Warrior T21 Protection 2P Bonus"] = {
251882,
251883,
},
["Fire Enchanted"] = {
251888,
251917,
},
["Fiery Release"] = {
251891,
},
["Fel Chitin"] = {
251892,
},
["Burning Steps"] = {
251896,
251900,
251918,
474231,
},
["Farseer Totem"] = {
251899,
},
["Molten Lava"] = {
252735,
},
["Shoot Bola"] = {
251909,
},
["Return to the Terrace"] = {
251903,
},
["Thistlevine Seedling"] = {
251905,
},
["Launch Nightborne Unlock Scenario"] = {
251908,
},
["Imminent Apocalypse"] = {
251910,
253054,
},
["Searing Runes"] = {
251919,
},
["Fiery Mortars"] = {
251924,
251931,
},
["Winds of Kareth"] = {
251927,
251928,
251939,
},
["Petrified Forest World Quests"] = {
251934,
},
["Wave of Flame"] = {
410629,
},
["Vile Bite"] = {
1282244,
},
["Voice of Pa'ku"] = {
251956,
251978,
},
["Eye of Shatug"] = {
251967,
256718,
},
["Eye of F'harg"] = {
251968,
256719,
},
["Rescue Trooper"] = {
251973,
},
["Flamewreathed"] = {
251974,
},
["Drag Trooper"] = {
251976,
},
["Torndao"] = {
251979,
},
["Dripping Venom"] = {
251980,
},
["Ashvane Cannon Visual"] = {
251983,
},
["Attack Prey"] = {
251988,
},
["Workshop"] = {
251998,
274619,
282599,
285162,
},
["Eonar Cosmetic Wisp"] = {
252003,
},
["Infected Beast"] = {
252004,
},
["Skeletal Infection"] = {
252006,
},
["Fel Emanations"] = {
252010,
},
["Wrangled"] = {
252012,
316323,
377613,
},
["Boss Spawned"] = {
252015,
},
["Ritual Stone Area Trigger"] = {
252016,
},
["Empowering Ritual"] = {
252020,
252028,
252047,
},
["Eonar Cosmetic Fireflies"] = {
252021,
},
["Conduit of Zem'lan"] = {
252022,
},
["Swap Hounds"] = {
252025,
252074,
},
["Check if part 2 quests have all been completed"] = {
252026,
253241,
},
["Consume Spore Stalk"] = {
252029,
},
["Succor"] = {
252031,
},
["Scattering Blast"] = {
252035,
252123,
260495,
},
["Majestic Roar"] = {
252037,
},
["Sovereign's Tear"] = {
252038,
},
["Eonar Cosmetic Bird"] = {
252039,
},
["Check if part 3 quests have all been completed"] = {
252043,
},
["Invigorating Mushroom"] = {
252048,
252052,
},
["Broken Soul Fragment"] = {
252060,
},
["Cleansing Fire"] = {
1312161,
},
["7.3 Rifts - Blood - Blood Vial Stalker"] = {
252068,
},
["Cosmetic - Interactable"] = {
252082,
},
["Sacred Vines"] = {
252083,
252085,
252086,
},
["Rustling"] = {
252092,
},
["Exposed Flank"] = {
252094,
},
["In for the Kill"] = {
252095,
},
["Warm Hearth"] = {
252096,
},
["Void Stream Effect"] = {
252102,
252104,
},
["Anti-Air Fire"] = {
252107,
},
["Shadow Fragment"] = {
252108,
},
["Blood Sacrifice to Zem'lan"] = {
252110,
},
["Spore Filled"] = {
252113,
},
["Targeted Focus"] = {
252118,
},
["Spore Pool"] = {
252120,
252289,
},
["Maddening Spores"] = {
252121,
252122,
252338,
},
["AI Cast - Blood Sacrifice to Zem'lan"] = {
252124,
},
["Red Rune State"] = {
252125,
},
["Check if part 2 quests have been accepted"] = {
252127,
},
["Knockoff"] = {
252128,
},
["Throwing Rock"] = {
252130,
},
["Blue Rune State"] = {
252133,
},
["Spore Laden"] = {
252135,
},
["Edge of Obliteration Warning Vis"] = {
252136,
},
["Fel Enraged"] = {
252137,
},
["Earthen Strength"] = {
252141,
},
["Summon Manabound Familiar"] = {
252145,
},
["Overload Familiar"] = {
252146,
},
["Exposed Elements"] = {
252151,
260694,
269808,
},
["Ritual Trance"] = {
252155,
252156,
},
["Summon Bat"] = {
252163,
},
["Betrayer's Fury"] = {
252165,
},
["Kill Credit: Northeastern Foothold"] = {
252167,
},
["Kill Credit: Southern Foothold"] = {
252168,
},
["Energized Vine"] = {
252176,
252183,
},
["Corrupt Spore Stalk"] = {
252177,
},
["Crystalline Defense Grid"] = {
252184,
252186,
252187,
252188,
},
["Taxi Node: Conservatory of the Arcane"] = {
252192,
},
["Lightforged Beacon: Conservatory of the Arcane"] = {
252193,
},
["Lightforged Beacon: Prophet's Reflection"] = {
252194,
},
["Taxi Node: Prophet's Reflection"] = {
252195,
},
["Lightforged Beacon: Shadowguard Incursion"] = {
252196,
},
["Taxi Node: Shadowguard Incursion"] = {
252197,
},
["Lightforged Beacon: Triumvirate's End"] = {
252199,
},
["Taxi Node: Triumvirate's End"] = {
252200,
},
["Lightforged Beacon: Krokul Hovel"] = {
252201,
},
["Lightforged Beacon: Destiny Point"] = {
252203,
},
["Steel Weapons"] = {
252214,
},
["Tiger Dash"] = {
252216,
},
["Taxi Node: City Center"] = {
252219,
254089,
},
["Lightforged Beacon: City Center"] = {
252220,
},
["Azerite Cannonball"] = {
252231,
},
["Ignore Snare Effects"] = {
252235,
},
["Consume Azerite Cannonball"] = {
252238,
},
["Urok Stomp"] = {
252239,
},
["Pull Fire"] = {
252241,
},
["Defensive Matrix"] = {
252242,
},
["Choose Matrix"] = {
252243,
},
["Offensive Matrix"] = {
252245,
},
["Neutral ForceReaction"] = {
252246,
},
["Temporal Instability"] = {
252249,
252263,
},
["Teach Taxi Node: Hope's Landing"] = {
252251,
},
["Teach Taxi Node: Northeastern Camp"] = {
252252,
},
["Teach Taxi Node: Southern Camp"] = {
252253,
},
["Carry Bomb"] = {
252260,
464637,
},
["Quaking Ground"] = {
252262,
257624,
375021,
376267,
378037,
},
["Frost Patch"] = {
282410,
341920,
341923,
},
["Snow Orb"] = {
252268,
},
["Strange Scent"] = {
252275,
},
["Virulent Poisons"] = {
381543,
},
["Volatile Soul"] = {
252280,
},
["Unleashed Familiars"] = {
252282,
},
["Sharpened Sabers"] = {
252285,
},
["Revealing Howl"] = {
252286,
},
["Reverse Cast Ride Ashvane Cannon"] = {
252287,
},
["Hold Up"] = {
252290,
},
["Reforging Armory Key Trigger"] = {
252293,
},
["Conversation: Wagon Departs"] = {
252294,
},
["Conversation: Jorak Confronted"] = {
252299,
},
["Conversation: Jorak Spotted"] = {
252306,
},
["TEST  - Dripping Wet"] = {
252307,
},
["Test - Decal Wet"] = {
252308,
},
["Eldritch Crash"] = {
252311,
252312,
},
["Energy Breach"] = {
252315,
252317,
},
["Teach Taxi Node: Stygian Wake"] = {
252319,
},
["Stabbed"] = {
252321,
252323,
258898,
258900,
258912,
1249336,
},
["Credit Pulse- Stuck in P Phase"] = {
252325,
},
["Doug Test - Dancing Blade"] = {
252326,
},
["Bloody Channel Cosmetic"] = {
252327,
},
["Cross Strike"] = {
252329,
329764,
329765,
},
["Potion of Replenishment"] = {
252337,
252339,
},
["Potion of Rising Death"] = {
252344,
252345,
},
["Endless Tincture of Renewed Combat"] = {
252361,
252362,
265476,
},
["Inoculation"] = {
252364,
433290,
},
["Siren's Alchemist Stone"] = {
252368,
252369,
},
["Endless Tincture of Fractional Power"] = {
252376,
252377,
},
["Surging Alchemist Stone"] = {
252379,
252380,
},
["Demitri's Draught of Deception"] = {
252391,
252392,
},
["Urchin Teleport"] = {
252404,
},
["Riverbud"] = {
252405,
252406,
252407,
},
["Star Moss"] = {
252408,
252409,
252410,
},
["Akunda's Bite"] = {
252411,
252412,
252413,
},
["Winter's Kiss"] = {
252415,
252416,
252417,
},
["Siren's Pollen"] = {
252418,
252419,
252420,
},
["Sea Stalk"] = {
252421,
252422,
252423,
},
["Anchor Weed"] = {
252424,
252425,
252426,
},
["Herbalism Technique: Riverbud (Rank 1)"] = {
252427,
},
["Herbalism Technique: Riverbud (Rank 2)"] = {
252428,
},
["Herbalism Technique: Riverbud (Rank 3)"] = {
252429,
},
["Herbalism Technique: Star Moss (Rank 1)"] = {
252430,
},
["Herbalism Technique: Star Moss (Rank 2)"] = {
252431,
},
["Herbalism Technique: Star Moss (Rank 3)"] = {
252432,
},
["Herbalism Technique: Akunda's Bite (Rank 1)"] = {
252433,
},
["Herbalism Technique: Akunda's Bite (Rank 2)"] = {
252434,
},
["Herbalism Technique: Akunda's Bite (Rank 3)"] = {
252435,
},
["Herbalism Technique: Winter's Kiss (Rank 1)"] = {
252436,
},
["Herbalism Technique: Winter's Kiss (Rank 2)"] = {
252437,
},
["Herbalism Technique: Winter's Kiss (Rank 3)"] = {
252439,
},
["Herbalism Technique: Siren's Pollen (Rank 1)"] = {
252440,
},
["Herbalism Technique: Siren's Pollen (Rank 2)"] = {
252441,
},
["Herbalism Technique: Siren's Pollen (Rank 3)"] = {
252442,
},
["Herbalism Technique: Sea Stalk (Rank 1)"] = {
252443,
},
["Herbalism Technique: Sea Stalk (Rank 2)"] = {
252444,
},
["Herbalism Technique: Sea Stalk (Rank 3)"] = {
252445,
},
["Herbalism Technique: Anchor Weed (Rank 1)"] = {
252446,
},
["Herbalism Technique: Anchor Weed (Rank 2)"] = {
252447,
},
["Herbalism Technique: Anchor Weed (Rank 3)"] = {
252448,
},
["Cosmetic - Chef's Hat visual for Troggs"] = {
252449,
},
["Crushing Blast"] = {
252450,
252453,
},
["Zealot's Strike"] = {
252454,
},
["Legion's Might"] = {
252455,
},
["Felhunter's Blow"] = {
252461,
},
["Cosmetic Fade In"] = {
252464,
},
["Executioner's Cleave"] = {
252465,
},
["Bunker Call Down"] = {
252471,
},
["Dark Force"] = {
330890,
},
["Touch of the Void"] = {
310956,
310967,
1266856,
},
["Dread Bolt"] = {
288966,
288970,
289973,
},
["Moving"] = {
252477,
272075,
275871,
319693,
330076,
330078,
},
["AI Cast - Moving"] = {
252478,
330066,
},
["Tethered Goods Visual (Barrel)"] = {
252480,
},
["Kul Tiras Rope Beam"] = {
252481,
252554,
},
["Tethered Goods"] = {
252484,
},
["Permanent Feign Death (Blood Pool and Flies, no anim)"] = {
252486,
},
["Synchronicity"] = {
252490,
},
["Start Attack Run"] = {
252493,
},
["Return to Hope's Landing"] = {
252494,
},
["Cancel Piloting Aura"] = {
252495,
},
["Enter Antorus Credit"] = {
252497,
},
["Acid Globule"] = {
252498,
326020,
326021,
},
["Acid Infusion"] = {
252501,
},
["Light's Shield"] = {
252509,
252832,
252973,
},
["Gaze of the Titan"] = {
252514,
252515,
},
["The Discs of Norgannon"] = {
252516,
},
["The Ritual of Bat"] = {
252517,
252780,
},
["Activate Smoldering Rift"] = {
252518,
},
["Void Shot"] = {
470747,
470750,
1220965,
1220966,
1233772,
1260724,
},
["Activate Exothermic Rift"] = {
252522,
},
["Make Interactible Area"] = {
252525,
},
["Hidden Quest"] = {
252527,
},
["Void Bleating"] = {
252529,
},
["Abandon - Sneaking into Shaldra'mah"] = {
252535,
252853,
252855,
},
["Tethered Goods Visual (Pool Pony)"] = {
252537,
},
["Umbral Vortex"] = {
252539,
1259772,
1259779,
},
["Talon Swipe"] = {
252540,
454539,
},
["Leafblower"] = {
252542,
},
["Light of Absolarn"] = {
252543,
252546,
252547,
},
["Tethered Goods Visual (Crate)"] = {
252548,
},
["Flames of Ruvaraad"] = {
252549,
252551,
252552,
},
["Tethered Goods Visual (Bobber)"] = {
252553,
},
["Tethered Goods Complete"] = {
252558,
},
["Hold Herbs"] = {
252561,
},
["Hold Entrails"] = {
252562,
},
["Hold Grain"] = {
252563,
},
["Hold Wicker"] = {
252564,
},
["Tethered Goods Pulled - Barrel"] = {
252565,
},
["Hold Bones"] = {
252566,
},
["Hold Scrolls"] = {
252568,
},
["Transition Over"] = {
252570,
},
["Hold Fruit"] = {
252572,
},
["Krokuun World Quests"] = {
252573,
},
["Nath'raxas Hold World Quests"] = {
252574,
},
["Antoran Wastes World Quests"] = {
252576,
},
["Signal Gryphons"] = {
252583,
},
["Force Cast: Summon Tethered Barrel"] = {
252587,
},
["Hexlord Raal Conversation"] = {
252588,
},
["Summon: Flopping Fish"] = {
252592,
},
["Flopping Fish Visual"] = {
252594,
},
["Zardrax's Blessing"] = {
252597,
252601,
},
["Summon Eddie Norwington"] = {
252598,
},
["Eddie is Near"] = {
252599,
},
["Bloody Birth"] = {
252603,
266269,
},
["Zardrax Worship"] = {
252605,
},
["Fly to Sentinax"] = {
252613,
},
["Blood Empower"] = {
252618,
253682,
261517,
271577,
271578,
},
["Restless Energy"] = {
1214947,
1215040,
},
["Knockdown Totem"] = {
252627,
},
["Eredath World Quests"] = {
252632,
},
["Remove Offerings"] = {
252633,
},
["Trounce"] = {
252635,
},
["Warpack"] = {
252636,
252638,
275792,
},
["Tethered Goods Pulled - Pool Pony"] = {
252639,
},
["Pony Bounce"] = {
252642,
},
["Force Cast: Pony Bounce"] = {
252643,
},
["Empower Zardrax"] = {
252644,
},
["Tethered Goods Pulled - Crate"] = {
252645,
},
["Force Cast: Summon Crate Contents"] = {
252646,
},
["Terrie - Decal Test - For Engineering"] = {
252647,
},
["Summon: Crate Contents"] = {
252650,
},
["Tethered Goods Pulled - Bobber"] = {
252652,
},
["Summon: Crab"] = {
252653,
},
["Mole Machine"] = {
252654,
265225,
381847,
381852,
389798,
389835,
1223742,
},
["Summon Godray"] = {
252655,
},
["Worshipper Empower"] = {
252658,
},
["Credit - Offering Given"] = {
252667,
},
["Offering - Entrails"] = {
252671,
},
["Offering - Wicker"] = {
252675,
},
["Terrie - Decal Test - For Engineering (Blendadd)"] = {
252676,
},
["Offering - Bones"] = {
252677,
},
["Offering - Fruit"] = {
252678,
},
["Offering - Herbs"] = {
252679,
},
["Offering - Grain"] = {
252682,
},
["Offering - Scrolls"] = {
252686,
},
["Venomfang Strike"] = {
252687,
},
["Ride Saurolisk"] = {
252688,
},
["Waylaying Jab"] = {
252692,
265678,
},
["Drums"] = {
252693,
},
["Blood Gather"] = {
252696,
254762,
261751,
},
["Rift Collapse"] = {
252699,
},
["Totem Blood Burst"] = {
252700,
},
["Colossal Uppercut"] = {
252701,
},
["Empower Witch"] = {
252706,
},
["Void Conduit"] = {
252714,
299180,
299181,
299215,
299216,
299217,
299226,
299265,
299266,
},
["Sense Vitals"] = {
252719,
},
["Wheelbarrow of Mojo"] = {
252724,
},
["Blazing Aegis"] = {
374839,
374842,
377165,
377170,
377172,
377175,
377186,
392626,
},
["Weaken"] = {
336060,
},
["Shadow Gestures"] = {
252732,
257945,
},
["Honor Guard Sleep"] = {
252737,
},
["Persistance"] = {
252749,
},
["Bloody Gash"] = {
252750,
},
["Apex Predator"] = {
252752,
255984,
1223813,
1277025,
},
["Kil'jaeden's Terrace World Quests"] = {
252755,
},
["Talon Firing at Battle Suit Cosmetic"] = {
252756,
252759,
},
["Loa Choice"] = {
252757,
},
["Western Eredath World Quests"] = {
252761,
},
["Choosing Gonk"] = {
252763,
279561,
},
["Choosing Pa'ku"] = {
252764,
279560,
},
["Solar Solstice"] = {
252767,
},
["Void Step"] = {
252771,
450480,
450483,
450497,
450958,
461040,
1246916,
},
["Dark Assault"] = {
252773,
},
["Fire Tamer"] = {
252778,
},
["Refuse Zardrax"] = {
252782,
},
["Crunch"] = {
252783,
320655,
330636,
389572,
393609,
460977,
471185,
1295398,
},
["Ping: Elemental to Water Totem"] = {
252786,
},
["Battle Suit Cosmetic Bombardment"] = {
252787,
252789,
252791,
252792,
},
["Jo'chunga Speaks"] = {
252788,
},
["Jo'chunga Done"] = {
252800,
},
["Follow Jo'chunga"] = {
252802,
},
["Weaken Voodoo"] = {
252829,
},
["Light's Momentum"] = {
252827,
252828,
},
["Event - Wickerite Chant"] = {
252836,
},
["Zardrax Mirror Image"] = {
252840,
},
["Zardrax's Projections"] = {
252842,
},
["Summon Mirror Images"] = {
252843,
252851,
252852,
315111,
},
["Rapid Dash"] = {
252847,
},
["Radiant Focus"] = {
252848,
454559,
454560,
454782,
},
["Sign of the Consular"] = {
252858,
},
["Sign of the Scholar"] = {
252863,
},
["Sign of the Wakener"] = {
252869,
},
["Grab Grub"] = {
252871,
449228,
},
["Buff Randomizer"] = {
252876,
},
["Covered in Bees!"] = {
252877,
},
["Battle Suit Firing at Talon Cosmetic"] = {
252878,
252880,
},
["Credit - Edwin Saved"] = {
252881,
},
["Chaotic Darkness"] = {
252888,
},
["Summon Mirror Image"] = {
252908,
315121,
315122,
315123,
315124,
315125,
},
["Ghostly Projection"] = {
252911,
1250975,
1285430,
},
["Mirror Image Destroyed"] = {
252913,
},
["Experimental Draught"] = {
252914,
},
["Dark Sorrows"] = {
252922,
},
["Calling down"] = {
252924,
},
["Conviction of the Coven"] = {
252929,
},
["Snake Cosmetic"] = {
252930,
},
["Argus - Thal'kiel - 01"] = {
252935,
252937,
},
["Thun'ka's Trap"] = {
252939,
},
["Argus - Thal'kiel - 02"] = {
252940,
252941,
},
["Argus - Thal'kiel - 03"] = {
252942,
252943,
},
["Argus - Thal'kiel - 04"] = {
252944,
252945,
},
["Seat - Thal'kiel - 01"] = {
252947,
252948,
},
["Banish From the Void"] = {
252949,
},
["Seat - Thal'kiel - 02"] = {
252951,
252952,
},
["Seat - Thal'kiel - 03"] = {
252953,
252954,
},
["Raid - Thal'kiel - 01"] = {
252955,
252956,
},
["Raid - Thal'kiel - 02"] = {
252957,
252958,
},
["Generic - Spawn Alpha w/ Yellow Vertex Glow (50%)"] = {
252959,
},
["Raid - Thal'kiel - 03"] = {
252960,
252961,
},
["Raid - Thal'kiel - 04"] = {
252962,
252963,
},
["Raid - Thal'kiel - 05"] = {
252964,
252965,
},
["Raid - Thal'kiel - 06"] = {
252966,
252967,
},
["War Raptor"] = {
252968,
},
["Argus - Xal'atath - 01"] = {
252969,
252970,
},
["Argus - Xal'atath - 02"] = {
252971,
252972,
},
["Argus - Xal'atath - 03"] = {
252974,
252975,
},
["Argus - Xal'atath - 04"] = {
252976,
252977,
},
["Argus - Xal'atath - 05"] = {
252978,
252979,
},
["Seat - Xal'atath - 01"] = {
252980,
252981,
},
["Seat - Xal'atath - 02"] = {
252982,
252983,
},
["Seat - Xal'atath - 03"] = {
252984,
252985,
},
["Raid - Xal'atath - 01"] = {
252986,
252987,
254913,
254914,
254915,
254916,
254917,
254918,
254921,
254922,
254923,
254925,
},
["Raid - Xal'atath - 02"] = {
252988,
252993,
},
["Raid - Xal'atath - 03"] = {
252989,
252994,
},
["Raid - Xal'atath - 04"] = {
252990,
252995,
},
["Raid - Xal'atath - 05"] = {
252991,
252996,
},
["Raid - Xal'atath - 06"] = {
252992,
252997,
},
["Bug ID: 501763"] = {
252998,
},
["AI Cast - Summon Thun'ka the Witherer"] = {
253009,
},
["Desecrate Shrine"] = {
253010,
},
["Alleria Reaction Enable"] = {
253013,
},
["Rage of Gul'dan"] = {
253014,
257926,
},
["Inevitability"] = {
279720,
305128,
321432,
407343,
407347,
411784,
},
["Bloodseeking Slash"] = {
253028,
},
["Harpoon Jab"] = {
253030,
},
["Join Summoner's Party"] = {
253031,
},
["Call Pterrordax"] = {
253041,
281048,
},
["Practice Charge"] = {
253044,
},
["Praise Thun'ka"] = {
253045,
},
["Skinned"] = {
253046,
},
["Freeing RP"] = {
253047,
},
["Colossus Trigger"] = {
253053,
253067,
253091,
},
["Battle Suit Firing at Fel Reaver Cosmetic"] = {
253060,
253062,
253066,
},
["AI Cast - Communing"] = {
253063,
253766,
},
["Vulture Bow"] = {
253064,
},
["Expose Wound"] = {
253077,
},
["Ferocious Cleave"] = {
253079,
},
["Hero of the Horde"] = {
253081,
},
["Ride Rose"] = {
253086,
290230,
},
["Rekindled"] = {
253101,
},
["Return to Dazar'alor"] = {
253104,
},
["Fishing Rod"] = {
253105,
253128,
377829,
454446,
454447,
457186,
457311,
457312,
457313,
457314,
457315,
457316,
1237759,
},
["Monel-Hardened Hoofplates"] = {
253110,
267557,
286015,
},
["Monel-Hardened Stirrups"] = {
253112,
267559,
286017,
286018,
},
["Monel-Hardened Shield"] = {
253113,
},
["Stormsteel Shield"] = {
253116,
253117,
},
["Magnetic Discombobulator"] = {
253122,
},
["Monel-Hardened Cutlass"] = {
253125,
},
["9.0 Blacksmithing - Modified Crafting Reagent 02"] = {
253129,
},
["Monel-Hardened Deckpounder"] = {
253132,
},
["Monel-Hardened Claymore"] = {
253135,
},
["Monel-Hardened Shanker"] = {
253138,
},
["Monel-Hardened Polearm"] = {
253141,
},
["Honorable Combatant's Spellblade"] = {
256786,
},
["Precision Attitude Adjuster"] = {
253150,
253151,
},
["Stormsteel Dagger"] = {
253156,
253157,
},
["Stormsteel Spear"] = {
253159,
253160,
},
["Monel-Hardened Breastplate"] = {
253162,
},
["Monel-Hardened Boots"] = {
253165,
},
["Monel-Hardened Gauntlets"] = {
253168,
},
["Monel-Hardened Helm"] = {
253171,
},
["Monel-Hardened Greaves"] = {
253174,
},
["Monel-Hardened Pauldrons"] = {
253177,
},
["Monel-Hardened Waistguard"] = {
253180,
},
["Monel-Hardened Armguards"] = {
253183,
},
["Stormsteel Legguards"] = {
253186,
},
["Stormsteel Girdle"] = {
253190,
},
["Close Gateways"] = {
253199,
},
["Anger Skytalon"] = {
253204,
},
["Khaz'gorian Hammer - Aura (DNT)"] = {
296048,
},
["Ping Priestess"] = {
253208,
253209,
253212,
},
["Consume Flame"] = {
253211,
444088,
},
["Battle Suit Landing"] = {
253214,
253832,
},
["Pyro Flash"] = {
253217,
},
["Indoors"] = {
253226,
327177,
330891,
},
["Suit Up"] = {
253231,
258649,
},
["Alleria Void Elf Cast Transform"] = {
253233,
253234,
},
["Summon Majo"] = {
253237,
},
["Merciless Assault"] = {
253239,
253279,
344956,
344957,
409983,
},
["Gutting"] = {
253245,
},
["Summon Joma"] = {
253247,
},
["Legion Bombardment"] = {
256327,
},
["Reeling"] = {
253249,
253270,
454445,
1216089,
},
["Arctic Blast"] = {
253257,
420171,
},
["Cycle of the Legion"] = {
253260,
},
["Fervor of the Legion"] = {
253261,
},
["Expanding Mind"] = {
253262,
},
["Rupturing Singularity Stalker Visual"] = {
253267,
},
["Feedback Loop"] = {
405633,
1270061,
1270062,
1270064,
},
["Fear of Poz'ga"] = {
253271,
253272,
},
["Give Fish"] = {
253283,
454448,
},
["Majo Ride Horse"] = {
253294,
},
["Board Vehicle - Trip 002"] = {
253298,
},
["Quick Thinker"] = {
253299,
},
["Teleport Visuals"] = {
253303,
},
["Lightning Jolt"] = {
381817,
},
["Fire Mines"] = {
253320,
256025,
},
["Harpoon Jab Visual"] = {
253319,
},
["Gorshalach's Legacy"] = {
255987,
},
["Vindicator's Shield"] = {
253331,
},
["Monelite Deposit"] = {
253333,
253334,
253335,
},
["Storm Silver Deposit"] = {
253336,
253337,
253338,
},
["Platinum Deposit"] = {
253339,
253340,
253341,
},
["Monelite Seam"] = {
253342,
253343,
253344,
},
["Storm Silver Seam"] = {
253345,
253346,
253347,
},
["Mining Technique: Monelite Deposit (Rank 1)"] = {
253349,
},
["Mining Technique: Monelite Deposit (Rank 2)"] = {
253350,
},
["Mining Technique: Monelite Deposit (Rank 3)"] = {
253351,
},
["Mining Technique: Storm Silver Deposit (Rank 1)"] = {
253352,
},
["Mining Technique: Storm Silver Deposit (Rank 2)"] = {
253353,
},
["Mining Technique: Storm Silver Deposit (Rank 3)"] = {
253354,
},
["Mining Technique: Platinum Deposit (Rank 1)"] = {
253355,
},
["Mining Technique: Platinum Deposit (Rank 2)"] = {
253356,
},
["Mining Technique: Platinum Deposit (Rank 3)"] = {
253357,
},
["Mining Technique: Monelite Seam (Rank 1)"] = {
253358,
},
["Mining Technique: Monelite Seam (Rank 2)"] = {
253359,
},
["Mining Technique: Monelite Seam (Rank 3)"] = {
253360,
},
["Mining Technique: Storm Silver Seam (Rank 1)"] = {
253361,
},
["Mining Technique: Storm Silver Seam (Rank 2)"] = {
253362,
},
["Mining Technique: Storm Silver Seam (Rank 3)"] = {
253363,
},
["Krokuun Equipment"] = {
253365,
},
["Krokuun Missions"] = {
253368,
},
["Eredath Equipment"] = {
253369,
},
["Eredath Missions"] = {
253370,
},
["Lightforged Equipment"] = {
253375,
},
["Lightforged Missions"] = {
253376,
},
["Rune Master"] = {
253381,
},
["War Veteran"] = {
253382,
},
["Weighted Blade"] = {
253383,
347227,
},
["Slaughter"] = {
253384,
1258602,
},
["Cancel Psychic Assault"] = {
253386,
},
["Curse of Jani"] = {
253391,
253420,
262388,
262414,
262574,
262575,
263002,
263003,
266309,
266311,
268290,
268291,
273416,
},
["Communing with Jani"] = {
253397,
262169,
262409,
262563,
262918,
262933,
262954,
262971,
262978,
262998,
266123,
266165,
266189,
266283,
268252,
289079,
294105,
},
["Bite Nokano"] = {
253398,
},
["Destroyed"] = {
253406,
377941,
390443,
438437,
},
["Lightforged Beacon: Shattered Fields"] = {
253409,
},
["Lightforged Beacon: Antoran Wastes"] = {
253410,
},
["Eonar Cosmetic Globe"] = {
253411,
},
["Lightforged Beacon: Light's Purchase"] = {
253412,
},
["Lightforged Beacon: The Veiled Den"] = {
253413,
},
["Curse of Jani Wrap Up"] = {
253414,
253415,
268292,
268293,
},
["Holo-Projector"] = {
253416,
253435,
},
["Ping Dog to Fetch"] = {
253419,
},
["Cancel Aggramar Boss Approach"] = {
253426,
},
["Kill Credit: Meerah"] = {
253427,
265470,
},
["Wall of Iron"] = {
253428,
},
["Awakened"] = {
365575,
375476,
},
["Answered Prayers"] = {
253437,
391387,
394289,
},
["Create Netherwalker's Portal Generator"] = {
253439,
},
["Everlasting Hope"] = {
253443,
},
["Throw Bolas Visual"] = {
253495,
},
["Advert: I'm a Player, Follow Me"] = {
253496,
},
["Summon Lord Kennings"] = {
253497,
},
["Style"] = {
253498,
},
["Communing with Jani Clean-up"] = {
253499,
262170,
262203,
262410,
262564,
262919,
262921,
262934,
262935,
262955,
262956,
262973,
262974,
262979,
262981,
262999,
266125,
266126,
266166,
266168,
266194,
266196,
266284,
268284,
},
["Summon Cooper"] = {
253500,
284350,
},
["Kennings is Near"] = {
253501,
},
["_JKL - Mirror Player Visual Test"] = {
253503,
},
["Warpack Empowerment"] = {
253507,
},
["Hexabite"] = {
253516,
},
["Vigilant's Blow"] = {
253527,
},
["Defender's Wall"] = {
253528,
253535,
},
["Reverse Cast Ride Cooper"] = {
253529,
},
["Summon Corruption Target - War Side"] = {
253533,
},
["Infernal Bombardment"] = {
253537,
253541,
253542,
253559,
253560,
253561,
},
["Loaded Up"] = {
253539,
253546,
253547,
253549,
253550,
},
["Horse Show Master Aura"] = {
253540,
},
["Gnoll Target Points"] = {
253551,
253591,
},
["General Trigger 22"] = {
253556,
363443,
},
["General Trigger 33"] = {
253557,
},
["General Trigger 44"] = {
253558,
},
["Doom Star"] = {
253568,
},
["Summon Bella"] = {
253565,
253720,
},
["Carry Spore Cap"] = {
253566,
},
["Bargain"] = {
253567,
},
["Class Interaction"] = {
253572,
},
["Spore Stalk Interaction"] = {
253573,
},
["Ranishu Rolling"] = {
253574,
262456,
},
["Regenerative Fur"] = {
253575,
},
["Summon Acolyte Spirit"] = {
253576,
},
["Summon Corruption Target - Caster Side"] = {
253577,
},
["Jorak's Offering"] = {
253587,
},
["Hologram Spawn"] = {
253589,
},
["Inexorable Assault"] = {
253593,
253594,
281043,
},
["Magura's Passing"] = {
253596,
},
["Achievement Trigger"] = {
253604,
},
["Argus Dungeon WQ Dungeon Creature Intro 01"] = {
253608,
},
["Argus Dungeon WQ Dungeon Creature Intro 02"] = {
253615,
},
["Argus Dungeon WQ Dungeon Creature Intro 03"] = {
253616,
},
["Argus Dungeon WQ Dungeon Rift Intro 01"] = {
253617,
},
["Argus Dungeon WQ Dungeon Rift Intro 02"] = {
253618,
},
["Argus Dungeon WQ Dungeon Creature Outro 01"] = {
253619,
},
["Argus Dungeon WQ Dungeon Creature Outro 02"] = {
253620,
},
["Argus Dungeon WQ Dungeon Creature Outro 03"] = {
253621,
},
["Argus Dungeon WQ Dungeon Rift Outro 01"] = {
253622,
},
["Argus Dungeon WQ Dungeon Rift Outro 02"] = {
253623,
},
["Dummy - Can Fite"] = {
253630,
253635,
},
["Marching Legion Teleport"] = {
253636,
},
["Hanging Fiend Trigger"] = {
253642,
253732,
},
["Launch Unlock Scenario"] = {
253643,
253751,
255266,
273325,
274462,
279496,
279743,
279815,
},
["Teleport Players to Eredath Surface"] = {
253646,
254212,
254899,
},
["Lightly Roasted Cleanup"] = {
253658,
},
["Begin Show"] = {
253659,
},
["Close Fissure"] = {
253663,
364952,
},
["Summon P Vis Vehicle"] = {
253668,
255337,
},
["Despawn Ping"] = {
253670,
275248,
405791,
},
["Score"] = {
253689,
376285,
},
["Thunderous"] = {
253694,
},
["Glyph of Torture"] = {
253699,
},
["Bone Climber"] = {
253702,
},
["Banish Doombringer"] = {
253706,
253727,
},
["Bindings of Torture"] = {
253708,
},
["Cowardly"] = {
253714,
253723,
253873,
259911,
263115,
},
["Credit - Supplies Recovered"] = {
253716,
},
["Credit - Barrel Recovered"] = {
253717,
},
["Credit - Lockbox Recovered"] = {
253718,
},
["Credit - Bucket Recovered"] = {
253719,
},
["Bulwark of Juju"] = {
253721,
258653,
268931,
},
["Get Score From Rider"] = {
253722,
},
["Summon Gnoll Target"] = {
253726,
},
["Reorigination Module"] = {
253729,
256389,
},
["Frostchill"] = {
253730,
},
["Oversight"] = {
253877,
253882,
253885,
253886,
253887,
355989,
},
["Inside Dark Ritual Rune 1"] = {
253740,
},
["Hanging Fiend Cosmetic"] = {
253741,
253742,
},
["Inside Dark Ritual Rune 2"] = {
253743,
},
["Inside Dark Ritual Rune 3"] = {
253744,
},
["Mass Summon Gnoll Targets"] = {
253746,
},
["Pebble Toss"] = {
253749,
},
["Achievment"] = {
253750,
254759,
},
["Orb of Life"] = {
253754,
254155,
254156,
254157,
254158,
},
["Talk Blocker"] = {
253762,
},
["000"] = {
253764,
},
["Doug Test - Reorigination Module"] = {
253769,
},
["Akunda Speaks"] = {
253770,
},
["Control Active 1"] = {
253775,
},
["Control Inactive 1"] = {
253779,
},
["Control Active 2"] = {
253780,
},
["Control Active 3"] = {
253781,
},
["Control Inactive 2"] = {
253782,
},
["Control Inactive 3"] = {
253783,
},
["A Void Dance"] = {
253789,
},
["Permanent Feign Death (SitGround, Untrackable, Immune)"] = {
253798,
},
["Void Hunter"] = {
1215372,
},
["Flow of the Blood"] = {
253803,
},
["Void's Embrace"] = {
312933,
445902,
449625,
},
["Stormcalling"] = {
253815,
},
["Calling Battlesuit"] = {
253829,
253830,
253935,
253936,
},
["Cook-Cook"] = {
253831,
},
["Twilight's End"] = {
253849,
253850,
},
["Battlehorn of the Mountain"] = {
253908,
272923,
},
["Kill Credit: Enter The Eternal Spring"] = {
253856,
},
["Eating Contest Champion"] = {
253860,
},
["Accuse"] = {
253861,
253864,
},
["King Munchi-Munchi"] = {
253863,
},
["WRONG"] = {
253869,
},
["Choose Longfang"] = {
253870,
},
["Touch of G'huun"] = {
253876,
262972,
},
["Choose Breakwater"] = {
253878,
},
["Dissolve In/Out Test"] = {
253883,
},
["Debilitating Barrage"] = {
253890,
253891,
},
["Gift of the Sea"] = {
257306,
},
["Breakwater Dies"] = {
253892,
},
["Stolen Ranishu Mask"] = {
253893,
},
["Longfang Dies"] = {
253899,
},
["Rebellious Drudge Aura"] = {
253904,
},
["Trigger Drudge"] = {
253905,
254077,
},
["Teleport to Vishax's Ship"] = {
253910,
},
["Teleport from Vishax's Ship"] = {
253911,
},
["Destroy Wildlife"] = {
253919,
253920,
253922,
253923,
253943,
253945,
253946,
253959,
},
["Return to the Dark"] = {
253933,
253934,
},
["Dark Slobber"] = {
253939,
253940,
},
["Reveal"] = {
253947,
254382,
263655,
312732,
362962,
365803,
373128,
376656,
376663,
394292,
412237,
418492,
425627,
1255211,
},
["Kill Credit: Trial Passed"] = {
253954,
},
["The Burning Throne"] = {
253955,
},
["Cosmetic - Water Beam Channel (with Anim)"] = {
253961,
},
["Kill Goat"] = {
253962,
},
["Hanging Around"] = {
253963,
},
["Eonar Cosmetic Flower Growth"] = {
253964,
},
["Yeti Dead"] = {
253965,
},
["Wicker Ritual"] = {
253970,
},
["Terror Howl"] = {
253971,
},
["Unstable Portal Emitter"] = {
253992,
},
["Bookcase Visual"] = {
253981,
},
["Hold Meat"] = {
253985,
},
["Ranishu Eater's Mask"] = {
253986,
},
["Kicking Up Dust"] = {
253988,
253989,
269184,
},
["Charmed"] = {
253996,
},
["Feed King Munchi-Munchi"] = {
254010,
},
["Warn Players of Nether Eruption"] = {
253999,
},
["Enthralled"] = {
254001,
257881,
259634,
259635,
259712,
259716,
273813,
281391,
414396,
},
["Dalaran Sewers Pet Teleport"] = {
254013,
},
["Blood Bind"] = {
254017,
},
["Cancel Missile"] = {
254019,
},
["Darkened Shroud"] = {
254020,
},
["Summon Ranishu Swarmer"] = {
254023,
},
["Kill Credit: Trolls Questioned"] = {
254025,
},
["Create Fiend Bone"] = {
254030,
},
["Create Ur'zul Bone"] = {
254031,
},
["Avenging Wave"] = {
254036,
},
["Create Imp Bone"] = {
254033,
},
["Create Bone Effigy"] = {
254037,
},
["Shattering Screech"] = {
254044,
411309,
},
["Break Tusk"] = {
254053,
},
["Muffin Top Hat"] = {
254059,
},
["Muffin Us!"] = {
254060,
254061,
},
["Winter Veil Saprish"] = {
254068,
},
["Winter Veil Varimathras"] = {
254076,
},
["Disgusting Feast Spawn Visual"] = {
254078,
},
["Umbral Crush"] = {
254079,
254091,
254092,
272478,
272485,
272488,
},
["Augari Rune"] = {
254086,
},
["Conversation: Directions"] = {
254087,
},
["Conversation: Zombies"] = {
254088,
},
["Push Bloodstained Fur"] = {
254090,
},
["Tentacle Base"] = {
254095,
271955,
},
["Mother Rosula Hint Area"] = {
254098,
},
["Summon Zeppelin Target"] = {
254103,
281187,
},
["Box of Void-Tainted Entities"] = {
254110,
254112,
254113,
254114,
254115,
254116,
254117,
254118,
},
["Sample Disgusting Feast"] = {
254109,
},
["Netherlight Crucible"] = {
254111,
},
["Kill Credit: Ranah"] = {
254120,
},
["Dungeon: Seat of the Triumvirate"] = {
254121,
},
["Spawn Elementals"] = {
254124,
},
["Maintain Summon - Alleria"] = {
254126,
},
["Sealed Scroll"] = {
254129,
},
["Pod Passenger Cover"] = {
254132,
},
["Summon Mythic Bats Periodic"] = {
254133,
},
["Poisoned Mojo"] = {
254134,
},
["Summon Ranishu Swarmer Follower"] = {
254138,
},
["Ping Threat List"] = {
254139,
256031,
},
["High Priestess Zenja"] = {
254140,
},
["Ping Arkhaan"] = {
254146,
255192,
},
["Dinner on the Run"] = {
254152,
},
["Skinned Grizzly"] = {
254159,
},
["Lifebinder Construct Visual"] = {
254167,
},
["Seismic Stomp"] = {
254168,
333827,
1257517,
1260175,
},
["Summon Lucille"] = {
254171,
},
["Scroll of Combustion"] = {
254184,
254726,
267321,
279534,
},
["Blood Ritual Explode"] = {
254189,
},
["Trogg Tied"] = {
254193,
},
["Roped"] = {
254203,
275757,
275758,
372280,
},
["Drag Trogg Damage"] = {
254205,
},
["Blood Grasp"] = {
254207,
254241,
254246,
254247,
254248,
},
["See To The Fallen"] = {
254208,
},
["Drag Trogg Damage Periodic"] = {
254209,
},
["Out of Sight"] = {
254214,
},
["Stay of Execution Lifted"] = {
254223,
},
["Glyph of the Lightspawn"] = {
254225,
},
["Voidling"] = {
1244618,
1244619,
},
["Glyph of the Voidling"] = {
254233,
},
["Glyph of Dark Absolution"] = {
254236,
},
["Boon of the Titans"] = {
254239,
},
["Determined"] = {
254250,
288021,
},
["Summon Torga"] = {
254254,
},
["Ravenous Scream"] = {
254266,
},
["Bloody Swipe"] = {
254268,
292179,
},
["PTR End Game Cheat"] = {
254274,
},
["Vents"] = {
254275,
254277,
},
["Slavering Maw"] = {
254278,
},
["Jagged Maw"] = {
254280,
256715,
277309,
453947,
},
["Mojo Jar"] = {
254283,
},
["Check if part 5 quests have been accepted"] = {
254284,
},
["Striking Viper"] = {
254285,
},
["Board Vehicle - Trip 003"] = {
254300,
},
["Check if part 6 quests have been accepted"] = {
254305,
},
["Force of the Mountain"] = {
254308,
},
["Augari Protection"] = {
254310,
},
["Titans Assemble Movie"] = {
254311,
},
["Event - Frostmange Engaged"] = {
254313,
},
["Aggramar Boss Defeated"] = {
254315,
},
["Spider Conversation"] = {
254321,
},
["Soul Transfer Cosmetic"] = {
254322,
},
["Check if part 7 quests have been accepted"] = {
254324,
},
["Death Barrier"] = {
254326,
},
["Sanctifying Totem Placed"] = {
254330,
},
["Tower Fire Visual"] = {
254336,
},
["Stand Your Ground"] = {
254339,
298193,
298204,
298351,
298352,
299274,
299277,
},
["Leap on Hir'eek"] = {
254343,
},
["Holy Purge"] = {
254345,
254349,
},
["Play Scene: Vindicaar Shoots Wall"] = {
254355,
},
["Poke Ju'ngo"] = {
254358,
},
["Touch of the Blood God"] = {
254359,
},
["Add Spawn"] = {
254363,
352557,
},
["Ju'ngo Explode"] = {
254367,
},
["Laser Blast"] = {
254377,
254378,
267897,
275450,
275451,
275737,
275738,
},
["Learn Explore Argus"] = {
254390,
},
["Argus Explorer"] = {
254392,
1262734,
},
["Unleash Darkness"] = {
474107,
},
["Gravebloom"] = {
254395,
},
["Scroll of Eternal Return"] = {
268031,
},
["Become Torga"] = {
254401,
},
["Eternal Return"] = {
254404,
},
["Cube of Discovery"] = {
254406,
},
["Major Corrupting Circle Credit"] = {
254407,
},
["Become Baby Torga"] = {
254408,
},
["Ping Elemental Spawn"] = {
254426,
},
["Grave Vision Transition"] = {
254433,
},
["7.3 Raid World Boss Bonus Roll"] = {
254434,
254436,
254438,
254440,
254442,
254445,
},
["7.3 Raid World Boss - Bonus Roll Prompt"] = {
254435,
254437,
254439,
254441,
254443,
254446,
},
["Yell Passed Points 0"] = {
254447,
356498,
},
["Felfire Ward"] = {
254448,
},
["Flight Whistle Upgraded"] = {
254462,
},
["Befouled Pool"] = {
254463,
},
["Valorous Charger's Bridle"] = {
254465,
},
["Vengeful Charger's Bridle"] = {
254467,
},
["Vigilant Charger's Bridle"] = {
254469,
},
["Golden Charger's Bridle"] = {
254475,
},
["Stolen Booty"] = {
254484,
},
["Purple Rune of Power"] = {
254487,
},
["Green Rune of Power"] = {
254488,
},
["Orange Rune of Power"] = {
254489,
},
["Flight Out of Hir'eek's Lair"] = {
254490,
},
["Minor Corrupting Circle Credit"] = {
254492,
},
["Defiled Bwonsamdi Worshipper"] = {
254493,
},
["Fearsome Leap"] = {
254496,
254500,
254501,
254502,
},
["Dive Down"] = {
254497,
259946,
},
["1Raid Transition 01"] = {
254498,
},
["Raid Transition 02"] = {
254499,
},
["Return Lightsphere"] = {
254504,
},
["Return to Zo'bal"] = {
254505,
},
["Dwarven Cannon"] = {
254516,
},
["Glimmering Sand"] = {
254519,
},
["Hostile Territory"] = {
254536,
},
["Ascended Vindicator"] = {
254539,
},
["7.3 Raid - Antorus - Push Loot - Boss 11"] = {
254540,
},
["7.3 Raid - Antorus - Push Loot - Boss 05"] = {
254542,
},
["Shatter Effigy"] = {
254551,
},
["Cancel Deathcursed"] = {
254558,
255675,
271509,
278243,
},
["Conversation: Fire!"] = {
254561,
},
["Conversation: Assassins Spotted"] = {
254563,
},
["Summon Whisper Stalker"] = {
254569,
},
["Ride Battlebeast"] = {
254571,
254832,
},
["Murloc Shield Hat"] = {
254572,
},
["Prophet's Penance"] = {
254573,
},
["The Sigil of Awakening"] = {
254576,
},
["Boon of the Steadfast"] = {
254591,
},
["+6 Fishing"] = {
254605,
},
["Event Throttle"] = {
254627,
},
["Credit - Feed Burned"] = {
254647,
},
["Teleport to Observer's Locus"] = {
254665,
},
["Teleport from Observer's Locus"] = {
254666,
254669,
},
["Conversation: Last Time, On Eredath"] = {
254668,
},
["Pet Cosmetic"] = {
254675,
254676,
254678,
254679,
254680,
254681,
254682,
254683,
254684,
254685,
254686,
254687,
254688,
254689,
254690,
254691,
254692,
254693,
254829,
255032,
255390,
255391,
256642,
256643,
260472,
260613,
},
["Summon Subdued Exile"] = {
254704,
},
["Boon of the Lightbearer"] = {
254707,
},
["Shield Bash Summoned Combatant"] = {
254708,
},
["Extracting Core"] = {
254710,
},
["Downward Strike"] = {
254711,
317894,
},
["Trick Smoke"] = {
254716,
},
["Malfunctioning Nova"] = {
254718,
},
["Summon Soultainted Cobra"] = {
254721,
},
["Attuning Crystal"] = {
254722,
},
["Flanking"] = {
254724,
},
["Dark Lashing"] = {
254727,
254732,
260256,
},
["Murmurs of the Realm"] = {
254730,
},
["Vindicate"] = {
254736,
},
["Cosmetic - Yellow Crystal Cosmetic Aura"] = {
254737,
},
["Open Rocks"] = {
254743,
},
["Void Release"] = {
254744,
1278148,
},
["S.F.E. Interceptor Passive"] = {
254753,
},
["Backpack Credit"] = {
254754,
},
["Journal Found Credit"] = {
254755,
},
["Uuna"] = {
260548,
260576,
260578,
262319,
},
["Argus Intro"] = {
254765,
},
["Xe'ra's Resurrection"] = {
254766,
},
["Alleria's Encounter"] = {
254768,
},
["Tell Marcus to Move to Loc B"] = {
254770,
},
["Empowered Reverberating Strike"] = {
254795,
},
["Empowered Diabolic Bomb"] = {
254796,
},
["Empowered Ruiner"] = {
254797,
},
["COSMETIC - Arcane Dissolve Out"] = {
254799,
1244360,
},
["Anger of Ancients"] = {
254801,
},
["Credit - Trap Sprung"] = {
254804,
},
["Free T'paartos"] = {
254819,
255084,
},
["Set ImmuneNPC ON"] = {
254815,
},
["Gutrip's Tusks"] = {
254818,
},
["Spawn Relic Elementals"] = {
254821,
},
["Relic Spawn"] = {
254822,
},
["Leave Combat"] = {
254823,
290601,
},
["Will of Thunder"] = {
254871,
},
["Holding Empty Mug"] = {
254878,
267324,
},
["Fresh Catch"] = {
384842,
384847,
384848,
385492,
},
["Raid - Aluneth  - 01"] = {
254902,
},
["Raid - Aluneth - 01"] = {
254903,
},
["Revitalize Spirit Obelisk"] = {
254904,
},
["Raid - Aluneth  - 02"] = {
254905,
},
["Raid - Aluneth  - 03"] = {
254906,
},
["Raid - Aluneth  - 04"] = {
254907,
},
["Raid - Aluneth  - 05"] = {
254908,
},
["Raid - Aluneth - 02"] = {
254909,
},
["Raid - Aluneth - 03"] = {
254910,
},
["Raid - Aluneth - 04"] = {
254911,
},
["Raid - Aluneth - 05"] = {
254912,
},
["Triple Bite"] = {
330676,
330677,
388688,
1248434,
1248436,
},
["Cursed Sausage Vendor"] = {
254930,
},
["Spirits Watch Over You"] = {
254931,
255728,
},
["Makeshift Rope"] = {
254941,
},
["Rope Snare"] = {
254942,
254949,
254950,
254951,
254954,
254955,
},
["Petrified Bones"] = {
254945,
},
["Giant Skeleton T-Rex Suicide"] = {
254947,
},
["Soulforged Construct"] = {
254973,
},
["Coin Splash"] = {
254960,
},
["Pickpocket Mastery"] = {
254975,
},
["Lightning Ball"] = {
254976,
254985,
254986,
254987,
254988,
254989,
258209,
471323,
471333,
471337,
},
["Pocket Flying Machine"] = {
254977,
},
["Lightning Shot"] = {
260740,
},
["Spawn Skeleton - NOT USED"] = {
254984,
},
["Arena Bonus Reward"] = {
254990,
255025,
},
["Testing"] = {
254997,
},
["Old Rotana"] = {
254998,
271238,
},
["Memory of Zem'lan"] = {
255000,
255027,
},
["Tristab"] = {
255009,
},
["Slitherskin"] = {
255012,
},
["Carry Crate Cosmetic"] = {
255013,
},
["Credit - Jar Found"] = {
255014,
},
["Burning Effigy"] = {
255031,
255033,
255036,
},
["Kul Tiran Herbalism"] = {
265833,
},
["Kul Tiran Mining"] = {
265852,
},
["Hologram-ify (Blue, 70% Alpha, No Fade In)"] = {
255042,
},
["Moon Frenzy"] = {
255046,
},
["Zardrax's Calling"] = {
255052,
},
["Empowered Foe Breaker"] = {
255059,
255060,
},
["Kul Tiran Skinning"] = {
265870,
},
["Swift Hearthing"] = {
255067,
},
["Faster Crafting"] = {
255069,
},
["Seal of Critical Strike"] = {
255086,
},
["Seal of Haste"] = {
255087,
},
["Seal of Mastery"] = {
255088,
},
["Seal of Versatility"] = {
255089,
},
["Pact of Critical Strike"] = {
255090,
},
["Pact of Haste"] = {
255091,
},
["Pact of Mastery"] = {
255092,
},
["Pact of Versatility"] = {
255093,
},
["External Link Aura"] = {
255081,
},
["Zardrax Vanish"] = {
255083,
},
["Paraxis Incoming"] = {
255102,
},
["Coastal Surge"] = {
255104,
255148,
},
["9.0 Blacksmithing - Modified Crafting Reagent 03"] = {
255106,
},
["9.0 Blacksmithing - Modified Crafting Reagent 04"] = {
255107,
},
["Wanderer's Endurance"] = {
255114,
},
["Imparting Power"] = {
255125,
},
["Orange"] = {
291528,
466242,
},
["Torrent of Elements"] = {
255130,
255150,
267685,
},
["AI Cast - Zem'lan Bone Pile"] = {
255133,
},
["Gale-Force Striking"] = {
255142,
255151,
267612,
},
["Severing Strikes"] = {
255144,
255146,
277312,
277315,
},
["Open Augari Chest"] = {
255145,
},
["Battlefield: Blood Gate"] = {
255154,
},
["Ping Vehicle Units"] = {
255156,
},
["Remove Inferno Voodoo"] = {
255174,
},
["Grasp of Terror"] = {
255189,
},
["Lightforging"] = {
255191,
},
["Blast Doors"] = {
255193,
},
["Ping Adds"] = {
255195,
},
["Pirate-King Zem'lan"] = {
255196,
},
["Avatar of Aggramar"] = {
255199,
},
["Aggramar's Boon"] = {
255200,
},
["Aggramar's Sacrifice"] = {
255201,
},
["Sacrifice Jamboya"] = {
255202,
},
["Blood Gather, Zardrax Empowerer"] = {
255204,
},
["8.0 Carry Log"] = {
255205,
430135,
},
["Talon Flurry"] = {
255211,
},
["Battle Scene Static"] = {
255219,
},
["Siphon Blood"] = {
1295229,
},
["Polymorphed"] = {
386368,
393769,
459457,
1259621,
1259622,
1259623,
1259624,
1292634,
1292635,
1292636,
1292637,
1292638,
1292644,
},
["Reflective Skin"] = {
255229,
},
["Argus Outro"] = {
255233,
255235,
1249365,
1287397,
},
["Summon Steed"] = {
255236,
},
["Give Kill Credit"] = {
255238,
257755,
276022,
},
["Blood Feasting"] = {
255239,
},
["Soggy Groggy Joggy"] = {
255243,
},
["Exploding Aura"] = {
255250,
},
["F.R.I.E.D."] = {
255392,
255393,
},
["Rowing (Left)"] = {
255263,
269246,
},
["Battle Scene War Council Alive"] = {
255264,
},
["Pirate Crew (Bicorne, Blue)"] = {
255267,
},
["Phylactery Projection"] = {
255268,
},
["Quartermaster Tulmac"] = {
255272,
},
["Pirate Captain (Blue)"] = {
255273,
},
["Pirate Crew (Eyepatch)"] = {
255275,
},
["Cannibal Rage"] = {
255276,
},
["Pirate Crew (Eyepatch, Left)"] = {
255277,
},
["Kel'vax Dissolve"] = {
255278,
},
["Whirling Spin"] = {
255279,
255282,
255307,
255308,
337351,
337352,
},
["Pirate First Mate (Blue)"] = {
255280,
},
["Battle Scene War Council Defeated"] = {
255287,
},
["Draining Essence"] = {
255289,
},
["Battle Scene Portal Keeper Defeated"] = {
255291,
},
["Holding Pirate Sign"] = {
255292,
},
["Bound to Bwonsamdi"] = {
255293,
},
["Bwonsamdi Follower Dissolve"] = {
255295,
},
["Flying Roundhouse"] = {
255300,
255303,
255305,
},
["Aman'thul Energy Controller"] = {
255306,
},
["Self Combat Ping"] = {
255333,
255334,
255340,
},
["Block Ping"] = {
255338,
},
["Grapple Ping"] = {
255339,
},
["AI Cast - Sumber's Totem"] = {
255346,
},
["Jug"] = {
255351,
},
["Ancient Dry Bones"] = {
255365,
255444,
},
["Sethrak - Combat Ready"] = {
255367,
},
["Summon Dolly"] = {
255368,
},
["Dolly Is Near"] = {
255369,
},
["Sethrak Melee Attack"] = {
255370,
},
["Terrifying Visage"] = {
282521,
},
["Summon Dot"] = {
255376,
},
["Dot Is Near"] = {
255377,
},
["Withering Touch"] = {
318865,
},
["Pirate Crew Hippo"] = {
255382,
},
["Murloc Tiki Mask"] = {
255383,
},
["Sethrak Melee Attack Spar"] = {
255385,
},
["Follow"] = {
255386,
1233996,
},
["Ferriny's  Rocket Pack"] = {
255389,
},
["Thermo-Accelerated Plague Spreader"] = {
255395,
255396,
},
["Organic Discombobulation Grenade"] = {
255407,
255408,
},
["Shoot Wickerman"] = {
255416,
},
["Bizmo's Bountiful Bag of Bombs Aura"] = {
255417,
},
["Physical Vulnerability"] = {
255418,
},
["Holy Vulnerability"] = {
255419,
283476,
},
["Warstomp"] = {
255424,
},
["Shoot Wickerman Trigger"] = {
255426,
},
["Shadow Vulnerability"] = {
255430,
283493,
},
["Arcane Vulnerability"] = {
255433,
283494,
303673,
366381,
},
["Serrated Teeth"] = {
255434,
454587,
},
["Grogmaster"] = {
255443,
},
["Corrupt Blood"] = {
255446,
},
["Credit - large Cairn interact"] = {
255450,
},
["Elemental Cosmetic Channel"] = {
255451,
},
["Finely-Tuned Stormsteel Destroyer"] = {
255457,
255458,
},
["Rebellious Strike"] = {
255461,
},
["Bouncer Area Trigger"] = {
255462,
},
["Chat Emote Passed Points 0 @ Target"] = {
255466,
},
["Stomp Skittering Spiderling"] = {
255469,
403230,
},
["Blood Spawn"] = {
255470,
},
["Interdimensional Companion Repository"] = {
256080,
256082,
},
["Blades of the Eternal"] = {
255478,
},
["Born of Blood"] = {
255479,
},
["Maintain Summon: Flynn Guardian"] = {
255485,
},
["Ping Flynn Guardian"] = {
255487,
},
["Credit - Egg sac interact"] = {
255489,
},
["XA-1000 Surface Skimmer"] = {
256073,
256074,
},
["Random Run Speed"] = {
255494,
},
["Time of Day"] = {
255495,
264875,
267914,
267915,
274810,
274811,
274812,
313254,
1231593,
1231596,
1231597,
1231599,
},
["Sword of the Cosmos"] = {
255496,
},
["Zombie Interact"] = {
255501,
},
["Torch Erupt"] = {
255508,
},
["Egg Hatch Spawn In"] = {
255509,
},
["Greater Invasion Points"] = {
255510,
},
["Bwonsamdi's Presence"] = {
255512,
341843,
},
["Zo'bal Ruins"] = {
255519,
},
["Kel'vax Death"] = {
255524,
},
["Golem Good"] = {
255527,
},
["Golem Bad"] = {
255531,
},
["Zardrax Power Expelled"] = {
255532,
},
["Glittering Scrap Musket"] = {
255538,
255539,
},
["Wind Channel"] = {
255540,
},
["Check For Players [DNT]"] = {
255547,
},
["Cut Rope"] = {
255548,
},
["Dark Spear"] = {
255553,
255845,
},
["Heavy Rope"] = {
255561,
255562,
255563,
255564,
272520,
272840,
284448,
},
["Frenzied Charge"] = {
255567,
265541,
357512,
},
["Lashing Tail"] = {
255569,
},
["Kill Credit: Speak to Vorrik"] = {
255570,
},
["Enter Wicker Man Vehicle"] = {
255578,
255621,
},
["Gilded Claws"] = {
255579,
255581,
},
["Expulsion"] = {
255580,
362174,
1230581,
1230592,
},
["Molten Gold"] = {
255583,
255584,
255591,
265915,
377017,
1218157,
1310759,
},
["Rastari Skull Whistle"] = {
256090,
263018,
263597,
263598,
},
["Monocle Spawn"] = {
255590,
},
["Temp"] = {
255596,
},
["Barricade Destroyed"] = {
255598,
},
["Boss Emote Passed Points 0 @ Target"] = {
255600,
},
["Grasping"] = {
255608,
},
["Mongoose Bite"] = {
255616,
259387,
265888,
282222,
},
["Lightning Torrent"] = {
255618,
444034,
444044,
444123,
464868,
1214322,
1238691,
},
["Blood-Tainted Cauldron of Gold"] = {
255619,
},
["Emote Use"] = {
255623,
},
["Wrath of Lei Shen"] = {
255625,
},
["Piercing Thrust"] = {
255627,
271841,
},
["Thundering Blast"] = {
255630,
265496,
265497,
265512,
265519,
273748,
273750,
273751,
273756,
273757,
281100,
},
["Use Salve"] = {
255633,
},
["Forge of Light"] = {
255650,
},
["Light's Reckoning"] = {
255652,
},
["Pride of Ironhorn"] = {
255655,
},
["Waste Not, Want Not"] = {
255656,
258851,
},
["Allowed to Flee"] = {
255657,
414042,
},
["Mountaineer"] = {
255658,
},
["Rugged Tenacity"] = {
255659,
},
["Ancient History"] = {
255663,
},
["Magical Affinity"] = {
255665,
},
["Ethereal Connection"] = {
255667,
},
["Chill of Night"] = {
255668,
},
["Entropic Embrace"] = {
255669,
470224,
1270087,
},
["Preternatural Calm"] = {
255670,
},
["Breaking Will"] = {
255671,
},
["Hunter Focus -40%"] = {
255677,
257280,
},
["Rupturing Note"] = {
255680,
},
["Credit - Seething Cache"] = {
255681,
},
["Ping String ID"] = {
255682,
264756,
271308,
272101,
273039,
274370,
275321,
277229,
277230,
277231,
280495,
287516,
},
["Forceful Spout"] = {
255687,
},
["Spell Vis Debug"] = {
255694,
},
["Expel Worms"] = {
255697,
},
["Summon Sandcharger"] = {
255703,
},
["Credit - Wicker Man Charmed"] = {
255707,
},
["Spawn Incited Sandcharger"] = {
255708,
},
["Wavesmash"] = {
255709,
},
["Da Voodoo"] = {
255717,
},
["Ready"] = {
255719,
271571,
272909,
285203,
290227,
290229,
369984,
369986,
369987,
369988,
414062,
419346,
419347,
419348,
419349,
437885,
439061,
468544,
1231189,
1276189,
1279080,
1279082,
},
["Summon Mindsucker"] = {
255721,
},
["Force Driver to Switch to Seat 2"] = {
255734,
296351,
},
["Hive Splat"] = {
255735,
312484,
},
["Cosmetic - Vile Corruption"] = {
255739,
257894,
257896,
257898,
257907,
257909,
257910,
},
["Brutality of the Legion"] = {
255742,
},
["Dispel Desecration"] = {
255743,
},
["Malice of the Legion"] = {
255744,
},
["Force Driver to Abandon Vehicle"] = {
255748,
},
["Ride Hozen Hang Bunny"] = {
255749,
},
["Wailing Torrent"] = {
255751,
255752,
255753,
},
["Cosmetic - WASit02 and Drink Breakable"] = {
255756,
},
["Cosmetic - Vile Corruption Burst"] = {
255757,
},
["Naja Spit"] = {
255759,
},
["Invocation of Thunder"] = {
255765,
},
["Grasp of G'huun"] = {
255767,
},
["Create Lumber +50"] = {
255774,
},
["Flaming Charge"] = {
255780,
263244,
419196,
419203,
},
["Create Iron +50"] = {
255786,
},
["Marred Corpse"] = {
255789,
255791,
255961,
255963,
290737,
},
["GM - Hidden"] = {
255792,
},
["Anchor Me"] = {
255801,
},
["Heal Me"] = {
255806,
369407,
},
["Necropolis Ghost Scene"] = {
255807,
},
["Siren Chooser"] = {
255808,
},
["Rending Maul"] = {
255814,
270845,
319145,
472196,
1295737,
},
["0"] = {
463715,
463724,
},
["Fanatic's Rage"] = {
255824,
},
["Squished!"] = {
255828,
255833,
},
["Rakera's Journal"] = {
255829,
},
["Poke G'huun"] = {
255850,
},
["Butcher Torga"] = {
255853,
},
["Nullification Totem Periodic"] = {
255862,
},
["Nullification Totem"] = {
255863,
},
["Summon Brannon"] = {
255864,
},
["Crawg Devour"] = {
255865,
1229945,
},
["Nullification Totem Aura Credit"] = {
255866,
},
["Trigger A"] = {
255871,
},
["Trigger B"] = {
255872,
},
["Trigger C"] = {
255873,
},
["Kill Credit: Tortollan Freed"] = {
255874,
},
["Kill Credit: Ranishu Food"] = {
255877,
},
["Koloa Cage Accept"] = {
255885,
},
["Chronicler 1"] = {
255892,
},
["Poisoned Claws"] = {
450442,
},
["Remove Chronicler 1"] = {
255896,
},
["Shackling"] = {
350491,
355138,
1250411,
},
["Sethrak Prisoner"] = {
255900,
255902,
},
["Stinging Vulnerability"] = {
255909,
},
["Guard 1"] = {
255912,
},
["Remove Guard 1"] = {
255913,
},
["Guard 2"] = {
255922,
},
["Remove Guard 2"] = {
255923,
},
["Cosmic Power"] = {
364821,
431125,
},
["Belt Enchant: Holographic Horror Projector"] = {
269205,
},
["Belt Enchant: Personal Space Amplifier"] = {
269208,
},
["Illidan's Message"] = {
255942,
},
["Personal Clone Despawn"] = {
255944,
255950,
333776,
},
["Release Drekal"] = {
255947,
},
["Charrrrrge"] = {
255952,
},
["Personal Space Amplifier"] = {
255974,
},
["Steal Trinket"] = {
255977,
337356,
},
["Placing Skull"] = {
255997,
},
["Vile Bombardment"] = {
256000,
256005,
256035,
256040,
256042,
257272,
257273,
278992,
278993,
},
["Illidan Crystal"] = {
256006,
256012,
256015,
},
["Electroshock Mount Motivator"] = {
256070,
256071,
},
["Anim Replacement: 1H to 1H Pierce"] = {
256013,
},
["Conversation: Heart of Sethraliss"] = {
256027,
},
["Arrival of the Fleet"] = {
256032,
256033,
256081,
},
["Joy!"] = {
256043,
},
["Trigger Poop"] = {
256052,
},
["Spawn Parrot"] = {
256056,
},
["Cross Ignition"] = {
256057,
256078,
256079,
265161,
},
["Revitalizing Brew"] = {
256064,
263274,
263292,
263296,
},
["Horde Raider"] = {
256063,
281590,
},
["Gut Shot"] = {
256076,
273470,
384343,
384353,
},
["Spirits' Call"] = {
256086,
},
["AI Cast - Goldtusk Visions"] = {
256093,
},
["AI Cast - Goldtusk Visions (After Quest)"] = {
256094,
},
["Horde Shaman"] = {
256097,
281589,
},
["Viceroy Nezhar Death Transform [DNT]"] = {
256104,
},
["Azerite Powder Shot"] = {
256107,
},
["Spearhead Shot"] = {
256108,
},
["PH Goblin Hovercraft (Blue)"] = {
256121,
},
["PH Goblin Hovercraft (Red)"] = {
256124,
},
["PH Goblin Hovercraft (Green)"] = {
256125,
},
["Whistlebloom Burst"] = {
256127,
},
["Carry Crate (Zandalari) With Kneeling"] = {
256129,
},
["Carry Crate Stack (Zandalari) With Kneeling"] = {
256130,
},
["Potion of Specter Swiftness"] = {
256133,
},
["Potion of Soul Purity"] = {
256134,
},
["Fervent Strike"] = {
256138,
},
["Don't See Jo'Chunga"] = {
256139,
},
["Cancel Don't See Jo'Chunga"] = {
256140,
},
["Conversation: Confront Jakra'zet"] = {
256141,
},
["Covered in Honey"] = {
256142,
},
["Dispel Disguise"] = {
256150,
256152,
256168,
},
["Deployable Attire Rearranger"] = {
256154,
256155,
},
["Drekal Confronted"] = {
256157,
},
["Carry Barrel (Zandalari) With Kneeling"] = {
256160,
},
["Blazing Azerite"] = {
256493,
},
["Blinding Powder"] = {
256165,
291490,
1253884,
1253888,
},
["Summon Bladeguard Tarkaj"] = {
256166,
},
["AI Cast - Give Water"] = {
256173,
},
["Releasing..."] = {
256174,
258544,
408028,
},
["Offer Bandages"] = {
256175,
},
["AI Cast - Give Bandages"] = {
256176,
},
["AI Cast - Give Food"] = {
256178,
},
["Offer Bed"] = {
256179,
},
["AI Cast - Offer Bed"] = {
256180,
},
["Retractable Hook"] = {
256188,
},
["Void Hands Cosmetic"] = {
256197,
},
["Azerite Rounds: Incendiary"] = {
256198,
},
["Azerite Rounds: Blast"] = {
256199,
},
["Heartstopper Venom"] = {
256200,
256474,
263116,
},
["Jetpack"] = {
256205,
322353,
326791,
326793,
329046,
329047,
448487,
},
["Blast Rounds"] = {
256207,
256227,
},
["Sloppy Eater"] = {
256210,
},
["Deploy Barrel"] = {
256212,
},
["Footbomb Launcher"] = {
256214,
},
["Mass Mill Riverbud"] = {
256217,
},
["Mass Mill Star Moss"] = {
256218,
},
["Mass Mill Akunda's Bite"] = {
256219,
},
["Mass Mill Winter's Kiss"] = {
256220,
},
["Mass Mill Siren's Pollen"] = {
256221,
},
["Bleat"] = {
256222,
275569,
},
["Mass Mill Sea Stalk"] = {
256223,
},
["Codex of the Quiet Mind"] = {
256229,
256232,
256233,
},
["Tome of the Quiet Mind"] = {
256231,
256235,
256236,
},
["Darkmoon Card of War"] = {
256245,
278527,
},
["Inscribed Vessel of Mysticism"] = {
256247,
256248,
},
["Viridium Staff of Alacrity"] = {
256253,
},
["Rubellite Staff of Intuition"] = {
256254,
},
["Laribole Staff of Alacrity"] = {
256255,
256256,
},
["Scarlet Diamond Staff of Intuition"] = {
256258,
256259,
},
["Hexxed Sight"] = {
256274,
},
["Contract: Proudmoore Admiralty"] = {
256275,
},
["Contract: Order of Embers"] = {
256278,
},
["Contract: Storm's Wake"] = {
256281,
},
["Contract: Zandalari Empire"] = {
256284,
},
["Contract: Talanji's Expedition"] = {
256287,
},
["Contract: Voldunai"] = {
256290,
},
["Contract: Tortollan Seekers"] = {
256294,
},
["Contract: Champions of Azeroth"] = {
256297,
},
["Sanguine Feather Quill of Lana'thel"] = {
256301,
},
["Mass Mill Anchor Weed"] = {
256308,
},
["Health Cut"] = {
256309,
},
["Barbed Strike"] = {
256314,
},
["Hir'eek's Fury"] = {
256316,
256328,
256530,
256531,
256917,
},
["Volatile Drum"] = {
256317,
256318,
256319,
},
["Hardened Belly"] = {
256320,
256670,
},
["Check if Q48800 and Q49078 are completed"] = {
256326,
},
["The Coup"] = {
256332,
256345,
279079,
279082,
},
["Gift of the Lifebinder"] = {
256351,
257619,
261239,
},
["Pointed Carapace"] = {
256339,
256340,
},
["Within Blood Pool"] = {
256341,
},
["Poke Jo'Chunga"] = {
256348,
},
["Hir'eek Ride"] = {
256352,
256353,
},
["Major Dinofication"] = {
256354,
},
["Vicious Chomp"] = {
256355,
392006,
444972,
465820,
},
["Shark Toss"] = {
256358,
256420,
256424,
256584,
},
["Objective Complete: Have Drink"] = {
256360,
},
["Ripper Punch"] = {
256363,
},
["Poison Stab"] = {
256364,
256367,
},
["Right Shark Riding"] = {
256368,
},
["Hir'eek Diving Vehicle"] = {
256373,
},
["Minor Dinofication"] = {
256384,
},
["Temple Grounds"] = {
256385,
256386,
},
["Initialization Sequence"] = {
256388,
258029,
},
["Conversation: The Keepers' Keys"] = {
256392,
270489,
},
["Hir'eek Ride Cancel"] = {
256400,
},
["Left Shark Riding"] = {
256402,
},
["Shark Tornado"] = {
256405,
256546,
},
["Armory Research"] = {
256413,
283318,
285243,
},
["Check Player Possessed Aura (Hexxed Sight)"] = {
256414,
},
["\"Testing\""] = {
256416,
},
["Check Player Possessed Aura (Unnerving Howl)"] = {
256417,
},
["Check Player Possessed Aura (Pallid Glare)"] = {
256418,
},
["Check Player Possessed Aura (Cursed Hoof)"] = {
256419,
},
["Steel Weapons Upgrade"] = {
256433,
},
["Conversation: Singing"] = {
256435,
},
["Summon Shadow Trigger"] = {
256436,
},
["Habutu"] = {
256437,
},
["Zolani"] = {
256438,
},
["Tied Down"] = {
256441,
262096,
},
["Cannon Lob"] = {
256446,
256447,
},
["Steel Armor Upgrade"] = {
256449,
},
["Steel Armor"] = {
256454,
264740,
},
["Beat Wings"] = {
256469,
},
["Trigger Golganneth Ability"] = {
256471,
},
["Blowgun"] = {
256478,
},
["Scare Tadpole"] = {
256481,
},
["Rearm"] = {
256489,
256490,
256494,
256588,
256706,
348124,
},
["Carrying Munitions"] = {
256496,
285497,
348494,
1241255,
},
["Blood Horror"] = {
256548,
},
["Kyanite Ring"] = {
256501,
272230,
},
["Arf Arf"] = {
256506,
},
["Solstone Ring"] = {
256507,
272226,
},
["Golden Beryl Ring"] = {
256508,
272227,
},
["Kubiline Ring"] = {
256509,
272228,
},
["Amberblaze Loop"] = {
256510,
256514,
},
["Owlseye Loop"] = {
256511,
256516,
},
["Tidal Amethyst Loop"] = {
256512,
256518,
},
["Royal Quartz Loop"] = {
256513,
256520,
},
["Fredfall"] = {
256527,
256528,
},
["Conversation Delay Aura"] = {
256533,
},
["Falling on Jo'chunga Conversation"] = {
256534,
},
["Fake Cower"] = {
256540,
256547,
256549,
},
["End of All Things"] = {
256544,
1287477,
},
["Flailing Shark"] = {
256550,
256551,
256553,
256555,
},
["Poke Jo'Chunga to Highlight"] = {
256554,
},
["Left Blood Pool"] = {
256556,
},
["Poke Jo'Chunga to remove highlight"] = {
256557,
},
["Finished Gryphon Dummy"] = {
256558,
},
["Eaten by Hir'eek"] = {
256560,
},
["Hir'eek Eat Sacrifice"] = {
256562,
},
["Summon Gryphon Vehicle"] = {
256566,
256729,
},
["Death Fog Warning Visual"] = {
256570,
},
["In Spawned WMO"] = {
256571,
},
["Mark of the Damned"] = {
256573,
350505,
350837,
351376,
},
["Pig Top Hat"] = {
256574,
},
["Pig Goggles"] = {
256576,
},
["Put Down Gently"] = {
256578,
348496,
},
["Ranishu Escape"] = {
256580,
},
["Stomp!"] = {
256581,
441012,
448351,
472345,
1233454,
},
["Pig Dock Hat"] = {
256582,
},
["Barrel Smash"] = {
256589,
256594,
},
["reuseme"] = {
256596,
268707,
268727,
296744,
},
["Pig Belt"] = {
256598,
},
["Point Blank Blast"] = {
256600,
},
["Drust Skeleton Helm"] = {
256604,
},
["Pile of Bones"] = {
256606,
256608,
256634,
256708,
256720,
260679,
324083,
},
["Ride Cannon"] = {
256609,
272137,
},
["Mass Prospect Monelite"] = {
256611,
},
["Mass Prospect Storm Silver"] = {
256613,
},
["Shock Baton"] = {
256615,
},
["Tooth Breaker"] = {
256616,
},
["Outrigger Harpoon"] = {
256617,
256618,
},
["Mass Prospect Platinum"] = {
256622,
},
["Slobber Knocker"] = {
256627,
},
["Kaja Is Near"] = {
256628,
258378,
},
["Summon Rakera"] = {
256630,
},
["Rakera is Near"] = {
256631,
280396,
},
["Reanimated Raptor"] = {
256633,
257525,
},
["AI Controller - Remove Need"] = {
256646,
},
["Don't See Jomubu"] = {
256654,
},
["Cancel Don't See Jomubu"] = {
256655,
},
["Soulcatcher Totem"] = {
256725,
},
["Soul Siphon Ping"] = {
256662,
},
["Soulless Husk"] = {
256665,
},
["Outrigger Harpoon Dummy"] = {
256669,
260493,
260494,
},
["Summon Kenzou"] = {
256672,
},
["Hanging Pig"] = {
256677,
},
["Summon Tacha NOT USED"] = {
256680,
},
["Summon Omi"] = {
256684,
},
["Deadly Solstone"] = {
256689,
},
["Versatile Kyanite"] = {
256690,
},
["Straddling Viridium"] = {
256691,
},
["Masterful Kubiline"] = {
256692,
},
["Natant Rubellite"] = {
256693,
},
["Quick Golden Beryl"] = {
256694,
},
["Versatile Royal Quartz"] = {
256695,
},
["Deadly Amberblaze"] = {
256696,
},
["Masterful Tidal Amethyst"] = {
256698,
},
["Quick Owlseye"] = {
256699,
},
["Kraken's Eye of Strength"] = {
256700,
},
["Kraken's Eye of Agility"] = {
256701,
},
["Kraken's Eye of Intellect"] = {
256702,
},
["Cancel Spirit Journey"] = {
256704,
},
["Singing Steel"] = {
256709,
},
["Burning Arsenal"] = {
265688,
},
["Go"] = {
256712,
},
["Ancient Vision"] = {
256714,
},
["Sunwell (Void)"] = {
256717,
256876,
256877,
},
["Ping Summons String ID"] = {
256721,
},
["Ancient Vision, Heretic"] = {
256722,
},
["Conversation: Friends"] = {
256726,
},
["Ping String ID NOT USED"] = {
256727,
},
["Conversation: That's Mine!"] = {
256728,
},
["Retrieve Phylactery"] = {
256733,
},
["Poking"] = {
292181,
292191,
292192,
294932,
326640,
326643,
326664,
},
["Coarse Leather Barding"] = {
256790,
},
["Drums of the Maelstrom"] = {
256791,
},
["Focusing Crystal"] = {
256741,
256743,
256744,
256746,
256747,
},
["Shimmerscale Diving Suit"] = {
256792,
},
["Shimmerscale Diving Helmet"] = {
256793,
},
["Coarse Leather Treads"] = {
256748,
},
["Coarse Leather Vest"] = {
256749,
},
["Coarse Leather Gauntlets"] = {
256750,
},
["Coarse Leather Helm"] = {
256751,
},
["Coarse Leather Leggings"] = {
256752,
},
["Shadow Dissolve Out"] = {
256753,
264928,
},
["Coarse Leather Pauldrons"] = {
256754,
},
["Coarse Leather Waistguard"] = {
256755,
},
["Coarse Leather Armguards"] = {
256756,
},
["Shimmerscale Armguards"] = {
256757,
},
["Shimmerscale Waistguard"] = {
256758,
},
["Shimmerscale Pauldrons"] = {
256759,
},
["Shimmerscale Leggings"] = {
256760,
},
["Shimmerscale Helm"] = {
256761,
},
["Shimmerscale Gauntlets"] = {
256762,
},
["Shimmerscale Vest"] = {
256763,
},
["Shimmerscale Treads"] = {
256764,
},
["Hardened Tempest Boots"] = {
256765,
},
["Hardened Tempest Leggings"] = {
256768,
},
["Mistscale Boots"] = {
256771,
},
["Mistscale Leggings"] = {
256774,
},
["Shimmerscale Striker"] = {
256777,
},
["Coarse Leather Cestus"] = {
256778,
},
["Mistscale Knuckles"] = {
256779,
256780,
},
["Hardened Tempest Knuckles"] = {
256782,
256783,
},
["Ride Construct"] = {
256785,
272690,
},
["Recurve Bow of the Strands"] = {
256787,
256788,
},
["Curved Diamond Awl Blade"] = {
256794,
},
["Conversation: Discovery"] = {
256795,
},
["Ping Death"] = {
256797,
},
["Surv 8 - Flanking Strike"] = {
256802,
},
["Ghost Beam"] = {
256804,
},
["Shadow Dissolve In (Very Slow)"] = {
256808,
},
["Revealing Gaze"] = {
256811,
370223,
370754,
371042,
397215,
},
["Keg of Caustic Grog"] = {
256813,
},
["Mark of the Pantheon"] = {
257233,
},
["Celestial Bulwark"] = {
256816,
},
["Glimpse of Enlightenment"] = {
256818,
},
["Emerald Blossom"] = {
257503,
365261,
},
["Rush of Knowledge"] = {
256828,
},
["Pantheon's Gaze"] = {
256829,
},
["Path of the Titans"] = {
256830,
},
["Aggramar's Fortitude"] = {
256831,
},
["Aman'Thul's Grandeur"] = {
256832,
},
["Abandon Keula"] = {
256837,
},
["Golem: Summon Spirit"] = {
256841,
},
["Assign Need"] = {
256843,
},
["Golem: Spirit Summon to Threat List"] = {
256845,
},
["Deadeye Aim"] = {
256846,
},
["Jo'Chunga Ride Along"] = {
256847,
},
["Dino Might"] = {
256850,
},
["Tumbling Down"] = {
256852,
},
["Warboard - Neutral"] = {
256856,
},
["Ping Jo'chunga to appear"] = {
256858,
},
["Animate Golem"] = {
256859,
256860,
},
["Jo'chunga appears on Hir'eek"] = {
256861,
},
["Keula's Call"] = {
256862,
},
["Vehicle Safe Fall"] = {
256863,
},
["Quickshot"] = {
256864,
},
["Iron Ambush"] = {
256866,
257270,
},
["Heavy Hitter"] = {
256867,
273681,
381885,
},
["Bone Splinter"] = {
256880,
266035,
},
["Refugee Cower"] = {
256883,
},
["Runic Mark"] = {
354926,
354927,
354928,
357046,
1224842,
1224845,
1225787,
1268925,
},
["Feasting"] = {
396959,
417308,
1217217,
},
["Summon Hungering Soul"] = {
256891,
},
["Blood Corrupt"] = {
256892,
},
["Hungering Soul"] = {
256894,
},
["Clamping Jaws"] = {
256897,
256928,
},
["Summon Deathkeeper Chala"] = {
256898,
},
["Hold Helmet"] = {
256902,
257943,
},
["Sic' em"] = {
256903,
256910,
256961,
},
["Throw Crates"] = {
256911,
256967,
},
["Barbed Blade"] = {
256913,
256914,
},
["Hammer Shark"] = {
256918,
},
["Sawtooth Shark"] = {
256923,
},
["Summon Thornhound"] = {
256930,
},
["Summon Boss Tak"] = {
256933,
},
["Boss Tak is Near"] = {
256934,
},
["Summon Brambleguard"] = {
256936,
},
["Pantheon Intro Movie"] = {
256945,
},
["Void Boss Dissolve In"] = {
256946,
},
["Spatial Rift"] = {
256948,
257034,
257040,
1247312,
1297867,
},
["Cinderflame"] = {
256953,
257016,
},
["Bad Voodoo - Dummy"] = {
256956,
},
["Watertight Shell"] = {
256957,
},
["Rotting Decay"] = {
258722,
258724,
258725,
258726,
},
["Thorned Barrage"] = {
256962,
256964,
256965,
265760,
265761,
},
["Beast Master Dies"] = {
256972,
},
["Beast Dies"] = {
256974,
},
["Carrying Contained Soul"] = {
256975,
},
["Powder Shot"] = {
256979,
274830,
},
["Frightened Stomp"] = {
256981,
256983,
256991,
256992,
256995,
256996,
262606,
},
["Gather Cargo"] = {
256985,
},
["Soul Restored"] = {
256987,
},
["Spirit Cosmetic Spell with Hover Lower Body"] = {
256988,
},
["Jump Charge Landing"] = {
256989,
},
["Grapeshot"] = {
256990,
258381,
347366,
347367,
347371,
347373,
347375,
348246,
348247,
348317,
348318,
348322,
348323,
348324,
348325,
348327,
348328,
},
["Cosmetic Dead Hanging"] = {
257012,
},
["Splinter Spike"] = {
257017,
257020,
265757,
265758,
},
["Cosmetic Dead Hanging While Kneeling"] = {
257018,
},
["Cosmetic Dead Drowned (Drowned Frozen) (DNT)"] = {
257022,
},
["Island Initialization"] = {
257025,
},
["Fuselighter"] = {
259273,
271839,
271840,
},
["Cosmetic Dead While Chanting"] = {
257029,
},
["Dread Call"] = {
257032,
},
["Blubbering Charge"] = {
257037,
257038,
},
["Feral Bond"] = {
257042,
257043,
},
["Rain of Decay"] = {
257047,
257060,
257061,
},
["Pecking Fury"] = {
257054,
},
["Larry Bug Test"] = {
257057,
},
["Armament"] = {
257068,
262327,
263052,
263053,
},
["Dominate the Weak"] = {
257070,
},
["Dagger Foot Cosmetic"] = {
257071,
},
["Summon Barbed Goliath"] = {
257085,
},
["Tidespray Linen Sandals"] = {
257095,
},
["Tidespray Linen Mittens"] = {
257096,
},
["Tidespray Linen Hood"] = {
257097,
},
["Tidespray Linen Pants"] = {
257099,
},
["Cleaving Smack"] = {
257100,
},
["Tidespray Linen Spaulders"] = {
257101,
},
["Tidespray Linen Belt"] = {
257102,
},
["Tidespray Linen Bracers"] = {
257103,
},
["Tidespray Linen Robe"] = {
257104,
},
["Tidespray Linen Cloak"] = {
257107,
},
["Embroidered Deep Sea Cloak"] = {
257114,
257115,
},
["Embroidered Deep Sea Gloves"] = {
257118,
},
["Embroidered Deep Sea Breeches"] = {
257122,
},
["Deep Sea Bag"] = {
257125,
257126,
},
["Battle Flag: Spirit of Freedom"] = {
257131,
257132,
},
["Battle Flag: Phalanx Defense"] = {
257134,
257135,
},
["Battle Flag: Rallying Swiftness"] = {
257137,
257138,
},
["REUSE ME (DNT)"] = {
257140,
282721,
283036,
283037,
283096,
290660,
},
["Pet - Hot Air Balloon (DNT)"] = {
257141,
},
["Da Mojo"] = {
257142,
},
["Earthen Hold"] = {
257143,
275821,
387657,
},
["Leather Gathering"] = {
257146,
257147,
257148,
},
["Scale Gathering"] = {
257149,
257150,
257151,
},
["Bone Gathering"] = {
257152,
257153,
257154,
},
["Skinning Technique: Leather Gathering (Rank 1)"] = {
257155,
},
["Skinning Technique: Leather Gathering (Rank 2)"] = {
257158,
},
["Skinning Technique: Leather Gathering (Rank 3)"] = {
257159,
},
["Skinning Technique: Bone Gathering (Rank 1)"] = {
257162,
},
["Skinning Technique: Bone Gathering (Rank 2)"] = {
257163,
},
["Skinning Technique: Bone Gathering (Rank 3)"] = {
257164,
},
["Skinning Technique: Scale Gathering (Rank 1)"] = {
257165,
},
["Skinning Technique: Scale Gathering (Rank 2)"] = {
257166,
},
["Skinning Technique: Scale Gathering (Rank 3)"] = {
257167,
},
["Update Phase Shift and Zone Auras and Despawn Summons"] = {
257177,
},
["Mount is Dead"] = {
257180,
},
["Summon Lumberjack Guardian"] = {
257194,
257198,
281891,
281892,
},
["Lavacore Bomb"] = {
257201,
257202,
},
["Dirty Horse Costume"] = {
257204,
257205,
},
["Holy Cremation"] = {
257206,
},
["Check if all quests are accepted (DNT)"] = {
257210,
},
["Khaz'goroth Energy Bar"] = {
257213,
},
["Titanforging"] = {
257214,
},
["Titanforged"] = {
257215,
},
["Shooing"] = {
257217,
279313,
295626,
1219657,
1262675,
},
["Bag"] = {
257219,
},
["Swooping Charge"] = {
257221,
257222,
257224,
266988,
266989,
},
["Jagged Fangs"] = {
257223,
},
["Thorned Claw"] = {
257225,
264140,
277395,
},
["Zeecha is Dead"] = {
257227,
257245,
},
["Barbed Explosion"] = {
257228,
},
["Blow the Man Down!"] = {
257229,
},
["Talanji Running Off"] = {
257248,
257249,
},
["Bramblepelt"] = {
257250,
257251,
},
["Play Chapter 1 Movie (DNT)"] = {
257255,
},
["Summon Lumberjack"] = {
257259,
257261,
},
["Swiftwind Saber"] = {
257269,
413139,
413140,
413143,
413147,
413149,
},
["Dread Roar"] = {
257275,
},
["Targeted"] = {
309312,
},
["Mysterious Whispers"] = {
257290,
},
["Wolf Eating"] = {
257295,
},
["Ember of Rage"] = {
257298,
257300,
},
["Black Powder Bomb"] = {
257314,
},
["The Dazar'ai Complete"] = {
257323,
},
["Gore Crash"] = {
257326,
},
["Soulguard"] = {
274459,
314797,
},
["You Were Warned"] = {
257329,
257331,
257335,
262038,
305442,
305443,
},
["Shocking Claw"] = {
1217295,
},
["Deer Eating"] = {
257341,
},
["Dauntless Strike"] = {
257345,
},
["Warcry"] = {
257383,
265081,
276699,
},
["Closed"] = {
257386,
},
["Hold Bow State"] = {
257389,
},
["Pointed Smash"] = {
257396,
},
["Golem's Wrath"] = {
257400,
257401,
},
["Loaded Dice: All Hands!"] = {
257402,
},
["Hook Despawn"] = {
257406,
257439,
},
["Brutal Backhand"] = {
257412,
257426,
},
["Jetpack Flames"] = {
257416,
448491,
1219172,
},
["Thorned Javelin"] = {
257429,
},
["Summon Skeleon"] = {
257432,
},
["All hands!"] = {
257435,
},
["Sethrak - Guarding"] = {
257441,
},
["Verdant Embrace"] = {
1242514,
},
["On the Hook"] = {
257452,
257459,
321768,
},
["Pterrordax Released"] = {
257456,
},
["Throw Fishbones"] = {
257457,
},
["Rapid Strike"] = {
257462,
},
["Sethrak - Combat Ready, Boss"] = {
257463,
},
["Summon Pterrordax Hatchling"] = {
257466,
},
["Soul's Gaze"] = {
257467,
},
["Empowering Skycaller Gem"] = {
257469,
257486,
257487,
},
["Encrusted Shell"] = {
257477,
},
["Charged Spear Throw"] = {
257492,
257493,
},
["Cutwater Wake"] = {
257494,
},
["Forest Guardian"] = {
257499,
1217474,
1217484,
},
["Grand Howl"] = {
257502,
},
["Cosmetic - WASit02 and Fish Breakable"] = {
257507,
280186,
},
["Release Rak'jani"] = {
257509,
266203,
},
["Skycaller's Subjugation"] = {
257512,
},
["Find All Piles"] = {
257513,
},
["Restless Bones"] = {
257515,
},
["Rotten Strike"] = {
257518,
},
["Rabbit Eating"] = {
257529,
},
["Quilboar Trap"] = {
257539,
},
["Jagged Cut"] = {
257543,
257544,
},
["Cosmetic - Boar Eating"] = {
257545,
},
["Summon Scion of Rakjan"] = {
257547,
},
["Deathly Howl"] = {
257548,
},
["Rocky Bash"] = {
257549,
},
["Client Scene Start"] = {
257550,
264095,
264346,
},
["Client Scene Aura Cancel"] = {
257551,
},
["Whirling Stone"] = {
257553,
},
["Whack"] = {
257556,
},
["[NOT USED] Summon Hatchling (Orange)"] = {
257557,
},
["[NOT USED] Summon Black Hatchling"] = {
257560,
},
["[NOT USED] Summon Hatchling (Brown)"] = {
257562,
},
["Tainted Guardian Idle (DNT)"] = {
257566,
},
["Skeleton Death"] = {
257569,
257573,
257574,
257576,
},
["Add All Players in 300 yards to Tap List (Dead or Alive)"] = {
257581,
},
["Raging Gaze"] = {
257582,
271526,
},
["Escape From Argus"] = {
257586,
},
["The Triumvirate's Decision"] = {
257587,
},
["Windrunner's Sight"] = {
257589,
},
["Earthen Animation"] = {
257590,
257592,
},
["Crown's Gift"] = {
257591,
},
["Earthrager Spawn"] = {
257595,
},
["Azerite Infusion"] = {
257596,
271698,
275807,
275808,
275813,
275814,
275817,
275818,
276102,
276104,
276105,
},
["Pterrordax Rescued"] = {
257599,
},
["Chaud's Chariot"] = {
257604,
},
["Argus Summoning"] = {
257605,
},
["Argus Leaving"] = {
257606,
},
["Soaked"] = {
257607,
257854,
},
["Upheaval"] = {
257608,
257612,
257615,
259717,
259718,
259720,
272511,
274213,
280568,
375943,
376343,
376484,
376487,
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
["Haunting Expulsion"] = {
257610,
},
["Trick Shots"] = {
257621,
257622,
1220290,
1220309,
1220353,
1220370,
1222788,
1225925,
1225935,
},
["Witch Doctor Spoken"] = {
257623,
},
["Earthen Crash"] = {
257629,
},
["Ping Summons: End Rak'jan Bombing Run"] = {
257646,
},
["Savage Hook"] = {
257647,
},
["Drop the Grog"] = {
257648,
257699,
},
["Boiling Rage"] = {
257649,
257650,
283206,
283207,
283208,
},
["Choking Smoke"] = {
257651,
},
["Grounded Rage"] = {
257659,
257660,
257661,
},
["Summon Rak'jan the Unbroken Vehicle"] = {
257668,
},
["Breakable WAHammer 01"] = {
257669,
257888,
258240,
260439,
390427,
},
["G'huun's Fury"] = {
257670,
},
["Life Energy"] = {
257673,
},
["Spawn Oozes"] = {
257681,
},
["Ping Ooze Spawn"] = {
257682,
},
["Tiki Mask"] = {
257685,
277065,
},
["See Venrik Cower Emote"] = {
257686,
},
["Venrik Cower Emote"] = {
257687,
},
["Dropped Mug of Caustic Grog"] = {
257698,
},
["Teleport to Atal'Dazar"] = {
275277,
293667,
},
["Thesis Pages on Boar tusk"] = {
257706,
},
["8.0 Blacksmithing"] = {
257709,
},
["8.0 Blacksmithing - Teach"] = {
257710,
},
["Ceremonial Bonesaw"] = {
257715,
},
["Ancient Runebound Tome"] = {
257716,
},
["Disembowling Sickle"] = {
257717,
},
["Jagged Blade of the Drust"] = {
257718,
},
["Ritual Fetish"] = {
257719,
},
["Akun'Jar Vase"] = {
257720,
},
["Urn of Passage"] = {
257721,
},
["Rezan Idol"] = {
257722,
},
["High Apothecary's Hood"] = {
257723,
},
["Bwonsamdi Voodoo Mask"] = {
257724,
},
["Cross da Veil"] = {
257731,
},
["Shattering Bellow"] = {
257732,
},
["Under The Table"] = {
257735,
},
["Blind Rage"] = {
257739,
257741,
343371,
343372,
420525,
420531,
420604,
422139,
455549,
455551,
455555,
},
["Grappling Shot"] = {
261233,
},
["Goin' Bananas"] = {
257756,
257757,
},
["Diplomacy: Amani"] = {
257758,
},
["Vial of Wild Mojo"] = {
257770,
},
["Wicker Man Idle"] = {
257771,
},
["Plague Step"] = {
257774,
},
["Diplomacy: Sandfury"] = {
257779,
},
["Getting Ugly"] = {
257780,
},
["Mojo of Wraithstrike"] = {
257782,
},
["Flashing Daggers"] = {
257785,
263019,
263020,
265503,
},
["Freehold Arena Personal Phase"] = {
257786,
},
["Barge Ride"] = {
257788,
257789,
},
["Disabled Portal Visual"] = {
257792,
},
["Barge Ride, Summon Troll"] = {
257794,
},
["Vampiric Brew"] = {
257798,
},
["Cutwater Regalia"] = {
257800,
},
["Despawn Freehold Arena Personal Phase"] = {
257801,
},
["Azshara"] = {
257809,
},
["Preparing Barge"] = {
257811,
},
["Release Prisoner"] = {
257814,
265644,
326925,
},
["Under One Banner"] = {
257821,
},
["[DNT] Summon Ungo"] = {
257822,
},
["[DNT] Despawn Cauldron + WD"] = {
257824,
},
["[DNT] Summon Cauldron"] = {
257825,
257838,
257844,
},
["Greasy"] = {
257829,
257950,
},
["Ring of Boot Round 1 Intro"] = {
257830,
282337,
282338,
282339,
282340,
282341,
282342,
},
["Grabbing..."] = {
257831,
318682,
409680,
1302187,
},
["Squeal!"] = {
257832,
},
["Worshipper Empower (DNT)"] = {
257836,
},
["Untying"] = {
257837,
413109,
},
["[DNT] Summon Iri"] = {
257839,
},
["General Trigger - 132 - Self"] = {
257843,
},
["[DNT] Summon Kor"] = {
257845,
},
["Ring of Boot Round 2 Intro"] = {
257850,
},
["Witch Channel"] = {
257853,
},
["Sargeras' Rage"] = {
257869,
},
["Barge Phase"] = {
257873,
},
["Enrage Skeletons"] = {
257874,
},
["No Good, Dirty, Rotten, Candy Stealer!"] = {
257875,
},
["Ring of Boot Round 4 Intro"] = {
257876,
},
["Break Water"] = {
257884,
395168,
},
["Summon Escape Gryphon"] = {
257897,
},
["Painful Motivation"] = {
257899,
},
["Shell Bounce"] = {
257900,
257901,
257904,
257905,
257906,
},
["Set Trap"] = {
257903,
},
["Unleashed Rage"] = {
284883,
},
["Mother's Spirit"] = {
257912,
},
["Destroy Effigy"] = {
257913,
1257871,
1257903,
},
["Pickup Pig"] = {
257915,
257917,
},
["Valiant Defense"] = {
257916,
},
["Urn of Voices"] = {
257918,
277739,
277740,
},
["Breakable WAScrubbing 01"] = {
257925,
314020,
},
["Sargeras' Fear"] = {
257931,
258739,
},
["Harlan Dice Boss Whisper 01"] = {
257934,
},
["Harlan Dice Boss Whisper 02"] = {
257935,
},
["Matriarch's Call"] = {
257936,
257951,
261467,
261475,
},
["Harlan Dice Boss Whisper 03"] = {
257937,
},
["Harlan Dice Boss Whisper 04"] = {
257940,
},
["Thrill of the Hunt"] = {
257944,
257946,
312365,
1265051,
},
["Wispy Effect"] = {
257948,
},
["Kill Credit: Voice"] = {
257953,
},
["Kill Credit: Eyes"] = {
257954,
},
["Fel Reaver Hover"] = {
257955,
},
["Tiki Mask (Zandalari)"] = {
257957,
258061,
},
["Death Titan Floating in Space Visual"] = {
257967,
},
["Blood Spatter"] = {
257983,
},
["Hydrate"] = {
257982,
431683,
},
["Thwarting"] = {
257988,
},
["Create Leather"] = {
257993,
},
["Create Mail"] = {
257994,
},
["Create Plate"] = {
257995,
},
["Zuvembi Haze"] = {
257998,
259060,
},
["Search for Puddles"] = {
258002,
},
["Sanguine Pool"] = {
1301052,
},
["Fury Subsides"] = {
258006,
258069,
},
["Apocalypsis Module"] = {
258007,
258206,
258207,
},
["Elevator Audio"] = {
258008,
},
["Dredging the Deep"] = {
258010,
258011,
},
["Barge Ride, Summon Skeletal Troll"] = {
258019,
},
["Bilewing Hive Breaks"] = {
258023,
},
["Doug Test - Undesaturate Aura"] = {
258028,
},
["AI Whisper Points 0 @ Target"] = {
258031,
314967,
},
["Energy Fill [DNT]"] = {
258032,
265249,
276280,
},
["Energy Drain [DNT]"] = {
258033,
265250,
274558,
274561,
},
["Deadly Scythe"] = {
258039,
},
["Titanic Essence"] = {
258040,
},
["Argus P1 Energy Controller"] = {
258041,
},
["Argus P2 Energy Controller"] = {
258042,
},
["Bursting Soul"] = {
258043,
},
["Argus P4 Energy Controller"] = {
258044,
},
["Blood Troll Dive (DNT)"] = {
258048,
},
["Barge Ride, Summon Bat Rider"] = {
258049,
},
["Ping Eel Aggro"] = {
258056,
},
["Kill Credit: Zul"] = {
258057,
},
["Hanzabu's Mojo Fetish"] = {
258062,
},
["A Tribute for Death"] = {
258063,
},
["Barge Ride, Summon Talanji"] = {
258064,
},
["Trigger Talanji Death Beam (DNT)"] = {
258067,
},
["Sargeras' Gaze"] = {
258068,
},
["Itchy Bite"] = {
258075,
260016,
},
["Effigy Beam"] = {
258077,
},
["Chilling Roar"] = {
258078,
259854,
},
["Massive Chomp"] = {
258079,
326909,
},
["Cosmetic - Ready Thrown Anim Kit"] = {
258081,
},
["Icy Claws"] = {
258082,
},
["Mythic P1 Cleanup"] = {
258083,
},
["Conversation: Healed"] = {
258091,
},
["Fire Mojo"] = {
258092,
},
["Argus Mythic Transform"] = {
258104,
},
["Detonation Warning"] = {
258123,
},
["Effigy Knockback Event"] = {
258127,
},
["8FX Bonfire (With Sound)"] = {
258131,
},
["Lashers Attack"] = {
258132,
},
["Darkstep"] = {
258133,
389424,
391642,
420886,
1286169,
1286173,
},
["Makeshift Shiv"] = {
258134,
},
["Draining Grip"] = {
258136,
258137,
258140,
},
["Phase Prereq - Helena's House"] = {
258145,
},
["Wounding Bite"] = {
258147,
},
["Salt Blast"] = {
271046,
},
["Taz'dingo!"] = {
258154,
265319,
},
["Wardrums"] = {
258156,
258159,
},
["Pencil In Ear - Gnome - Cosmetic"] = {
258161,
},
["Conversation: Wagon Ready"] = {
258163,
},
["Twin Cleave"] = {
258183,
258184,
265323,
265324,
265332,
265341,
},
["Trigger Spell"] = {
258185,
},
["Crushing Cleave"] = {
258186,
},
["Earth Fracture"] = {
258188,
},
["Fury of the Phoenix"] = {
258189,
258191,
},
["Irontide Hat"] = {
258192,
},
["Credit - Cyril White"] = {
258198,
},
["Impaling Quills"] = {
258200,
258201,
258204,
277415,
},
["Rubble"] = {
322778,
},
["Leap to Hir'eek"] = {
258213,
258217,
259111,
},
["Zala'marTalking - 01"] = {
258214,
},
["Throw Sap"] = {
258223,
},
["Throw Mine"] = {
258224,
472633,
},
["Summit Ward"] = {
258225,
},
["Weighted Glove"] = {
258230,
},
["Sleeping Quill Dart"] = {
258236,
259226,
261567,
},
["Stone Rush"] = {
258237,
},
["Zala'mar Talking - 02"] = {
258238,
},
["Digging Through The Past - Deliver Book Credit"] = {
258239,
},
["Here, Boy!"] = {
259592,
},
["combat test"] = {
258243,
},
["Zala'mar Talking - 03"] = {
258244,
},
["Subdue Tainted Guardian"] = {
258246,
},
["Perched"] = {
258247,
466036,
},
["AI Cast - Give Weapon: Swords"] = {
258248,
},
["AI Cast - Give Helmet"] = {
258251,
},
["AI Cast - Give Banner"] = {
258253,
},
["Keyholder"] = {
258254,
},
["Vile Corruption Burst"] = {
258255,
},
["Quillbomb"] = {
258258,
260148,
260149,
},
["Quest Credit - The Sea Shrine - Investigate"] = {
258263,
},
["Nisha is Near"] = {
258265,
309504,
},
["Nisha Guardian Spawn - Equipment Check"] = {
258267,
},
["Has Swords"] = {
258271,
},
["Pumpkin"] = {
258273,
258292,
},
["Pistol Shot - Kul Tiran Axe Spell Visual"] = {
258274,
},
["Has Staff"] = {
258275,
},
["Has Scythe"] = {
258276,
},
["Has Helmet"] = {
258277,
},
["Has Banner"] = {
258279,
},
["Summon Lil' Tika"] = {
258280,
},
["Nisha Guardian - Helmet"] = {
258281,
},
["Maintain Summon - Lil' Tika"] = {
258282,
},
["Ping Raptor Baby - Quest Complete"] = {
258283,
},
["Nisha Guardian - Banner"] = {
258284,
},
["Phase Prereq - Tea Party"] = {
258286,
},
["AI Cast - Give Weapon: Staff"] = {
258287,
},
["AI Cast - Give Weapon: Sethrak Scythe"] = {
258289,
},
["Kill Credit (DNT)"] = {
258293,
1288339,
258294,
258307,
268043,
321013,
321341,
321668,
323023,
324465,
324491,
331681,
332813,
332925,
333328,
334085,
356617,
356768,
356780,
356858,
356882,
356903,
357395,
363281,
374266,
375409,
376602,
377275,
377424,
377529,
381898,
382011,
389187,
390559,
390731,
390735,
390739,
390743,
394755,
396389,
396398,
398146,
398429,
398457,
403837,
432811,
468759,
1225313,
1225314,
1226358,
1226409,
1226603,
1226701,
1226722,
1226735,
1226771,
1226775,
1226791,
1226912,
1226959,
1226965,
1227070,
1227392,
1227752,
1228089,
1228090,
1228112,
1228118,
1228121,
1228122,
1228123,
1228232,
1228275,
1228276,
1228277,
1228309,
1228310,
1228311,
1228312,
1228346,
1228434,
1228730,
1229022,
1229023,
1229025,
1229027,
1229068,
1229069,
1229070,
1229180,
1229182,
1229184,
1229259,
1229350,
1229355,
1229707,
1229738,
1230191,
1230303,
1230337,
1230348,
1230559,
1230614,
1230991,
1231205,
1231302,
1231419,
1231421,
1231422,
1231423,
1231512,
1231562,
1231563,
1231564,
1231565,
1231666,
1231728,
1231781,
1231905,
1231957,
1231958,
1231960,
1231961,
1231963,
1231973,
1231977,
1231998,
1232381,
1232583,
1232594,
1232595,
1232642,
1232805,
1232827,
1232889,
1233063,
1233068,
1233089,
1233161,
1233180,
1233279,
1233510,
1233658,
1233810,
1233811,
1233812,
1233889,
1233914,
1233961,
1234007,
1234008,
1234081,
1234198,
1234203,
1234711,
1235084,
1235085,
1235086,
1235087,
1235304,
1235697,
1235699,
1235700,
1235702,
1235800,
1235980,
1235981,
1235982,
1235983,
1235991,
1237005,
1237229,
1237243,
1237248,
1237249,
1237250,
1237296,
1237705,
1237733,
1237820,
1237841,
1237946,
1238003,
1238011,
1238148,
1238357,
1238448,
1238690,
1238864,
1238992,
1238993,
1239055,
1239056,
1239060,
1239061,
1239064,
1239102,
1239104,
1239105,
1239165,
1239453,
1239561,
1239566,
1239624,
1239636,
1239637,
1239687,
1239690,
1239692,
1239695,
1239698,
1239808,
1240007,
1240230,
1240572,
1240825,
1241055,
1241062,
1241063,
1241071,
1241072,
1241074,
1241081,
1241258,
1241608,
1242360,
1242511,
1242516,
1242538,
1242748,
1243098,
1243099,
1243100,
1243101,
1243269,
1243645,
1243754,
1243869,
1244044,
1244488,
1244522,
1244938,
1245106,
1245107,
1245108,
1245109,
1245172,
1245185,
1245374,
1245451,
1245488,
1245491,
1245494,
1245512,
1245718,
1245737,
1245738,
1245739,
1245740,
1245799,
1245800,
1245801,
1245804,
1245805,
1245806,
1245807,
1245808,
1245809,
1245810,
1245811,
1245812,
1245813,
1245814,
1245815,
1245816,
1245817,
1245818,
1245819,
1245820,
1245821,
1245822,
1246063,
1246064,
1246339,
1246356,
1246533,
1246534,
1246535,
1246547,
1246624,
1246658,
1246872,
1246994,
1246995,
1246996,
1247023,
1247024,
1247277,
1247541,
1247543,
1247567,
1247680,
1248017,
1248632,
1248767,
1248779,
1248838,
1249532,
1249904,
1250022,
1250474,
1250488,
1250641,
1250643,
1250645,
1250647,
1250863,
1250946,
1251076,
1251078,
1251404,
1251648,
1251810,
1251994,
1252014,
1252015,
1252536,
1252537,
1252562,
1252563,
1252568,
1252569,
1252571,
1252573,
1252583,
1252792,
1253077,
1253955,
1253956,
1254001,
1254003,
1254005,
1254006,
1254009,
1254011,
1254012,
1254014,
1254027,
1254028,
1254029,
1254031,
1254033,
1254267,
1254862,
1254866,
1254868,
1255181,
1255458,
1255561,
1256084,
1256088,
1256094,
1256114,
1256297,
1256377,
1256513,
1256514,
1256515,
1256633,
1256634,
1256662,
1256663,
1256668,
1256670,
1256721,
1257277,
1257331,
1257568,
1257787,
1257805,
1257881,
1257899,
1258000,
1258002,
1258029,
1258059,
1258094,
1258111,
1258187,
1258249,
1258250,
1258259,
1258262,
1258387,
1258388,
1258390,
1258399,
1258477,
1258628,
1258779,
1258785,
1258791,
1258793,
1258795,
1258796,
1258855,
1258943,
1258982,
1258985,
1258999,
1259267,
1259268,
1259269,
1259385,
1259401,
1259414,
1259435,
1259473,
1259506,
1259759,
1260002,
1260014,
1260053,
1260065,
1260240,
1260391,
1260392,
1260433,
1260437,
1260438,
1260468,
1260721,
1260802,
1261054,
1261277,
1261580,
1261581,
1261646,
1261955,
1261964,
1262153,
1262259,
1262874,
1263312,
1263402,
1263418,
1263437,
1263503,
1263596,
1263609,
1264667,
1264672,
1264793,
1264907,
1265373,
1265410,
1266092,
1266114,
1266463,
1266477,
1266550,
1266552,
1266629,
1266812,
1266824,
1266990,
1268719,
1268777,
1268778,
1268779,
1268780,
1269003,
1269296,
1270183,
1270434,
1270785,
1270861,
1270971,
1271200,
1271219,
1271330,
1271345,
1271403,
1271404,
1271591,
1271845,
1272066,
1272303,
1272313,
1272619,
1272654,
1272656,
1272657,
1272659,
1272836,
1272861,
1272954,
1272964,
1273304,
1276194,
1276245,
1276251,
1276254,
1276255,
1277023,
1277435,
1277791,
1277792,
1277850,
1277977,
1278085,
1278120,
1278804,
1278900,
1279061,
1279135,
1279727,
1279733,
1279735,
1279787,
1280100,
1280635,
1281436,
1281898,
1282627,
1282657,
1282867,
1282949,
1283050,
1283784,
1284953,
1284985,
1285011,
1285047,
1285426,
1285654,
1285672,
1285674,
1285679,
1285721,
1285797,
1285806,
1285852,
1285953,
1285959,
1285960,
1285963,
1285967,
1286063,
1286067,
1286101,
1286116,
1286117,
1286157,
1286162,
1286163,
1286230,
1286256,
1286296,
1286300,
1286311,
1286346,
1286376,
1286379,
1286380,
1286382,
1286393,
1286418,
1286494,
1286507,
1286508,
1286548,
1286552,
1286558,
1286575,
1286659,
1286673,
1286692,
1286710,
1286910,
1286975,
1286977,
1287033,
1287039,
1287089,
1287103,
1287307,
1287309,
1287310,
1287341,
1287356,
1287394,
1287417,
1287418,
1287419,
1287699,
1287744,
1287748,
1287777,
1288644,
1288645,
1288650,
1288663,
1289301,
1290164,
1290455,
1290483,
1290484,
1290487,
1290948,
1290951,
1291264,
1291325,
1291422,
1291479,
1291586,
1291666,
1292284,
1292346,
1292462,
1292491,
1293283,
1293621,
1293785,
1293935,
1294045,
1294075,
1294421,
1294538,
1294758,
1295054,
1295375,
1295376,
1295733,
1297669,
1298114,
1298702,
1298703,
1298704,
1298705,
1298706,
1298708,
1298709,
1298710,
1298711,
1298712,
1299978,
1300060,
1300179,
1300182,
1300183,
1300184,
1300203,
1300315,
1300319,
1300368,
1300370,
1300632,
1300688,
1300693,
1300731,
1300758,
1300832,
1300887,
1301985,
1302386,
1303212,
1307879,
1308088,
1308098,
1308099,
1308120,
1310364,
1310368,
1310370,
1313550,
1314944,
1316979,
1316980,
1317220,
1318904,
1318906,
1320859,
1320958,
1320968,
1320988,
1327717,
1288831,
1291625,
1291626,
1291627,
1291628,
1293453,
1293625,
1301251,
1301262,
1301305,
1301321,
1301409,
1301419,
1301542,
1301545,
1301569,
1302021,
1302050,
1302164,
1302168,
1302240,
1308934,
1309753,
1310202,
},
["NOT THE FACE"] = {
258295,
258296,
259375,
272143,
},
["Call Osprey"] = {
258299,
},
["Playing Hard to Get"] = {
258301,
258330,
258331,
258332,
},
["Despawn Tika"] = {
258302,
},
["Natal'hakata's Directions"] = {
258308,
},
["Bwonsamdi Final Convo (DNT)"] = {
258311,
},
["Summon Salton"] = {
258312,
},
["Handcuff"] = {
258313,
},
["Kill Credit Loti"] = {
258314,
},
["Teleport to Scenario"] = {
258315,
304327,
},
["Hold Arm"] = {
258316,
},
["Riot Shield"] = {
258317,
},
["Opened Bwonsamdi's Gate (DNT)"] = {
258319,
313730,
},
["Hold Leg"] = {
258320,
},
["Filthy Blade"] = {
258321,
},
["Quest Credit - Jewel of the Tides - Talk to Salton"] = {
258322,
},
["Sea Shrine - Glow Effect"] = {
258325,
},
["Enraging Vapors"] = {
258329,
},
["Freehold Keyring"] = {
258333,
},
["Abandon - Remove Tracking Quests"] = {
258335,
},
["Blackout Barrel"] = {
258337,
258338,
258874,
258875,
258878,
},
["Gorilla Sleep On Spawn"] = {
258343,
},
["Event - Witch Trial Started"] = {
258345,
},
["Teleport Despawn"] = {
258351,
},
["End Fight Conversation"] = {
258353,
},
["Despawn Tortollan Summons"] = {
258358,
},
["Throw Wood"] = {
258362,
443803,
443804,
},
["Pile o' Scrap"] = {
258365,
},
["Death Titan Test"] = {
258369,
},
["Grasp of the Unmaker"] = {
258373,
258375,
},
["Trick Shots Aimed Shot Targeting"] = {
258374,
},
["Trick Shots Rapid Fire Targeting"] = {
258376,
},
["Quest Credit - The Violet Shrine - Investigate"] = {
258377,
},
["Rakera Spotted"] = {
258380,
},
["Conversation: Rakera Spotted"] = {
258382,
},
["Photographer State"] = {
258389,
258395,
258396,
},
["Mill Foreman"] = {
258391,
},
["Armor Scraps"] = {
258393,
258397,
},
["Kill Credit - Armor Scraps - Normal"] = {
258394,
},
["Barge Ride, Summon T-Rex"] = {
258400,
},
["Blood Barrage"] = {
258401,
258405,
323156,
},
["Wicker Man Aura"] = {
258402,
},
["Titan Forging"] = {
258408,
258419,
258420,
258422,
258423,
258424,
258425,
258431,
258432,
258433,
258434,
258435,
258436,
},
["General Trigger 4"] = {
258414,
321878,
},
["Summon Blood Troll Bat"] = {
258426,
},
["Rainbow Connection"] = {
258428,
},
["Lumberjack's Axe"] = {
258430,
259001,
289744,
290150,
},
["Trigger Talanji Take a Breather (DNT)"] = {
258438,
},
["Barge Ride, Summon Blood Witch Cazex"] = {
258439,
},
["Summon Final T-Rex"] = {
258440,
258460,
},
["Trigger Talanji Trigger Finale (DNT)"] = {
258443,
},
["Quest Backup"] = {
258444,
258445,
399651,
},
["Kill Credit - Armor Scraps - Knights"] = {
258446,
},
["Kill Credit - Armor Scraps - Riflemen"] = {
258447,
},
["Kill Credit - Armor Scraps - Harthan Lightblade"] = {
258448,
},
["Kill Credit - Armor Scraps - Delen Brightwood"] = {
258449,
},
["Escort Phase Exclusion Aura Cancel"] = {
258450,
},
["Tell Joan to Start Escort"] = {
258451,
},
["Recently Petrified"] = {
258453,
},
["Troop Production"] = {
258456,
},
["Despawn Blood Troll Ambusher Summons"] = {
258457,
},
["Despawn All Riverboat Summons"] = {
258458,
},
["Update Phase Shift - 25s Delay"] = {
258459,
},
["Quest Credit - The Storm Shrine - Investigate"] = {
258461,
},
["Akunda Freed"] = {
258462,
281152,
},
["Queue for Timewalking: Ulduar"] = {
258464,
},
["Island"] = {
258467,
},
["Remember"] = {
258470,
258471,
},
["Conversation: Rakera Remembers"] = {
258476,
},
["Northern Barrens"] = {
258477,
},
["Ashenvale"] = {
258479,
258553,
},
["Subdue Elements"] = {
258480,
},
["Stonetalon Mountains"] = {
258481,
258555,
},
["Southern Barrens"] = {
258482,
258557,
},
["Desolace"] = {
258483,
258558,
},
["Thousand Needles"] = {
258484,
258559,
},
["Feralas"] = {
258485,
258560,
},
["Dustwallow Marsh"] = {
258486,
258561,
},
["Tanaris"] = {
258487,
258562,
},
["Felwood"] = {
258488,
258563,
1288386,
},
["Winterspring"] = {
258489,
258564,
},
["Un'Goro Crater"] = {
258490,
258565,
},
["Silithus"] = {
258491,
258566,
},
["Silverpine Forest"] = {
258492,
},
["Ghostlands"] = {
258493,
},
["Hillsbrad Foothills"] = {
258495,
},
["Arathi Highlands"] = {
258497,
258567,
},
["Northern Stranglethorn"] = {
258498,
258568,
},
["Hinterlands"] = {
258499,
258569,
},
["Cape of Stranglethorn"] = {
258500,
258570,
},
["Western Plaguelands"] = {
258501,
258571,
},
["Swamp of Sorrows"] = {
258502,
258572,
},
["Badlands"] = {
258503,
258573,
},
["Searing Gorge"] = {
258504,
258574,
},
["Blasted Lands"] = {
258505,
258575,
},
["Burning Steppes"] = {
258508,
258576,
},
["Eastern Plaguelands"] = {
258509,
258577,
},
["Hellfire Peninsula"] = {
258510,
258578,
},
["Zangarmarsh"] = {
258511,
258579,
},
["Terokkar Forest"] = {
258512,
258580,
},
["Nagrand"] = {
258513,
258541,
258581,
258608,
455237,
},
["Blade's Edge Mountains"] = {
258514,
258582,
},
["Shadowmoon Valley"] = {
258516,
258584,
258604,
455234,
},
["Dragonblight"] = {
258519,
258587,
},
["Grizzly Hills"] = {
258520,
258588,
455238,
},
["Zul'Drak"] = {
258521,
258589,
},
["Mount Hyjal"] = {
258526,
258593,
455229,
},
["Vashj'ir"] = {
258527,
258594,
},
["Deepholm"] = {
258528,
258595,
},
["Uldum"] = {
258529,
258596,
455232,
},
["Twilight Highlands"] = {
258530,
258597,
300078,
300079,
455233,
},
["Jade Forest"] = {
258531,
258598,
450734,
},
["Valley of the Four Winds"] = {
258532,
258599,
455553,
},
["Krasarang Wilds"] = {
258533,
258600,
},
["Kun-Lai Summit"] = {
258534,
258601,
451776,
},
["Townlong Steppes"] = {
258535,
258602,
},
["Dread Wastes"] = {
258536,
258603,
},
["Frostfire Ridge"] = {
258537,
},
["Gorgrond"] = {
258538,
258605,
455236,
},
["Talador"] = {
258539,
258606,
},
["Spires of Arak"] = {
258540,
258607,
},
["Exit Barge Phase (DNT)"] = {
258545,
258547,
},
["Conversation: Jakra'zet's Plan"] = {
258546,
},
["Darkshore"] = {
258548,
285803,
285804,
285805,
288172,
288174,
290266,
290268,
},
["Westfall"] = {
258549,
},
["Loch Modan"] = {
258550,
},
["Bloodmyst Isle"] = {
258551,
},
["Redridge Mountains"] = {
258552,
},
["Duskwood"] = {
258554,
1263003,
},
["Wetlands"] = {
258556,
},
["Conscript Bell"] = {
258609,
},
["Magic Channel"] = {
258616,
},
["Quest Credit - Shrine of the Sands - Investigate"] = {
258619,
},
["Quest Credit - The Shrine of Nature - Investigate"] = {
258620,
},
["Quest Credit - The Crimson Shrine - Investigate"] = {
258621,
},
["Prisoner Intro Conversation"] = {
258623,
},
["Prisoner Outro Conversation"] = {
258624,
},
["Quest Credit - Not All That Glitters - First Objective"] = {
258641,
},
["Rubellite - Swim Speed Bonus +5% (DNT)"] = {
258645,
},
["Release Saurolisk"] = {
258655,
},
["Sarah's Second Spell Test"] = {
258658,
},
["Research"] = {
258665,
404647,
404658,
},
["Climbing Ring"] = {
258668,
258669,
259768,
},
["Cosmetic Red Gem - Aura"] = {
258671,
},
["Cosmetic Green Gem - Aura"] = {
258679,
},
["REUSEME"] = {
258680,
372720,
372752,
},
["Cosmetic Blue Gem - Aura"] = {
258682,
},
["Jeremy's Test Spell"] = {
258813,
},
["Spirit Twist"] = {
258689,
259075,
259228,
},
["Chopping Meat"] = {
258691,
},
["Backup Credit - Find Edwin"] = {
258692,
},
["Backup Credit - Save  Edwin"] = {
258693,
},
["Reset Ping"] = {
258694,
258708,
259789,
261929,
266062,
266138,
280243,
319442,
},
["Area Death (Non-Players)"] = {
258702,
},
["Corrupted Gold"] = {
258703,
277072,
},
["Backup Credit - Save  Edwin, Again"] = {
258710,
},
["Spirit Flow"] = {
258712,
},
["Rescue Scratchy"] = {
258717,
},
["Scratched!"] = {
258718,
},
["Giant Jewel - Cosmetic"] = {
258720,
},
["Hanging Pig Fetish"] = {
258721,
},
["Vehicle Production"] = {
258728,
},
["Background Filter"] = {
258730,
},
["Might of Sargeras"] = {
258731,
},
["Military Whistle"] = {
261734,
},
["Bandaged"] = {
258742,
},
["Lighting Charge"] = {
258746,
},
["Firelands Filter"] = {
258749,
258820,
},
["Frostmourne Filter"] = {
258750,
258818,
},
["Sha Filter"] = {
258751,
258819,
},
["Twilight Filter"] = {
258752,
258815,
},
["Shoulder Check"] = {
258756,
},
["Throw Paddle"] = {
258757,
},
["Green Jewel - Bunny - Cosmetic"] = {
258759,
},
["Blue Jewel - Bunny - Cosmetic"] = {
258760,
},
["Cosmetic - Ground Smoke Blue (50% scale)"] = {
258761,
},
["Red Jewel - Bunny - Cosmetic"] = {
258762,
},
["Summon Baine"] = {
258763,
258764,
285361,
},
["Vault Gem - Blue Beam"] = {
258765,
},
["Vault Gem - Green Beam"] = {
258766,
},
["Vault Gem - Red Beam"] = {
258767,
},
["Splitting Slash"] = {
258768,
},
["Shattered Emerald"] = {
258774,
},
["Shattered Sapphire"] = {
258775,
},
["Sea Spout"] = {
258777,
},
["First 3 Shrines Complete - Samuel RP"] = {
258784,
},
["Popcorn Impact"] = {
258786,
},
["Lumberjack Outfit"] = {
258788,
259335,
259337,
259338,
},
["Summon Taelia"] = {
258789,
268414,
268418,
269760,
271253,
272200,
363882,
363883,
363889,
363892,
},
["Summon Pike"] = {
258790,
264664,
264784,
283298,
},
["Cosmetic - Reading Book, Standing"] = {
258793,
273259,
389531,
393603,
397765,
},
["Brightfly"] = {
258796,
258797,
},
["Design: Jewelhammer's Focus"] = {
258800,
},
["Argus Filter"] = {
258803,
258811,
258817,
},
["Bubbling Cauldron"] = {
1285455,
1288466,
},
["You have it!"] = {
258812,
},
["Da'jul's Fire Stance (DNT)"] = {
258816,
},
["Testing Testing 123"] = {
258821,
},
["Edge of Annihilation"] = {
258832,
258833,
258834,
258835,
329613,
},
["Rent Soul"] = {
258836,
258839,
258939,
260899,
},
["Soulrending Scythe"] = {
258838,
},
["Cosmetic Dead Drowned (DNT)"] = {
258840,
434531,
},
["Cosmetic Blood Melt Away (DNT)"] = {
258842,
},
["GENERIC - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
258843,
290609,
397462,
409843,
411364,
430251,
430944,
452761,
453579,
454480,
1236771,
1238692,
1245559,
1245893,
1261541,
1269821,
1288320,
1288340,
1291833,
1317512,
},
["Set Threat -1 [DNT]"] = {
258847,
263146,
},
["Old Diving Helmet"] = {
258852,
},
["Clean up Ghosts"] = {
258853,
},
["Quest Credit - The Missing Chapter - Search for Clues"] = {
258856,
},
["Essence Break"] = {
258860,
320338,
1245759,
},
["Create Translation"] = {
258861,
},
["Search Shattered Construct"] = {
258862,
},
["Suppression Fire"] = {
265624,
},
["Prophet's Intervention"] = {
258870,
},
["Sit and Talk"] = {
258872,
},
["The Chief's Enforcer"] = {
258880,
258884,
},
["Trail of Ruin"] = {
258881,
},
["Mourning"] = {
258882,
},
["Cycle of Hatred"] = {
258887,
1214887,
1214890,
},
["Piercing Bullet"] = {
258901,
},
["POW-R Amp Platform"] = {
258902,
},
["Oops."] = {
258909,
},
["Summon Lt. Cleardawn"] = {
258940,
263740,
},
["Maintain Summons"] = {
258941,
263741,
263759,
263768,
274729,
275696,
283608,
298086,
305503,
305958,
325456,
343589,
1286170,
1286185,
1286422,
1286424,
1287926,
1287939,
},
["The Hand of Antu'sul"] = {
258943,
},
["Kill Credit: Entranced Soldiers rescued"] = {
258944,
},
["First 3 Shrines Complete - Seshuli RP (DNT)"] = {
258947,
},
["Entranced"] = {
258951,
267825,
471086,
1214598,
1253318,
},
["Mask Interact 1"] = {
258952,
258961,
},
["Mask Interact 2"] = {
258953,
258962,
},
["Mask Interact 3"] = {
258955,
258963,
},
["Summon Brother Pike"] = {
258958,
269633,
272446,
},
["Abandon Ping"] = {
258959,
},
["Cosmetic State Effects"] = {
258964,
},
["(TEST) Legion Blacksmithing"] = {
258965,
},
["(TEST) Legion Blacksmith"] = {
258966,
},
["Azerite Catalyst"] = {
258971,
258973,
258983,
},
["JKL - Missile Test"] = {
258975,
},
["Cruel Blade"] = {
258978,
},
["Special Duty Assignment"] = {
258997,
259058,
259067,
259078,
259080,
259081,
},
["Broken Gate Approach Boss Whisper"] = {
259021,
},
["Ping Pike"] = {
259024,
},
["Cancel Avatar of Aggramar"] = {
259033,
},
["Cosmetic - Osprey in Mouth"] = {
259034,
},
["Pass Water Bucket"] = {
259036,
},
["Summon Corpse"] = {
259040,
347053,
356282,
},
["Teach Taxi Node: K3, Storm Peaks"] = {
259042,
},
["Forlorn Toll"] = {
270297,
270298,
270299,
277747,
278062,
279222,
},
["Gates Reached"] = {
259045,
},
["Carry Crate (Troll Male)"] = {
259046,
259050,
},
["Has Soul"] = {
259048,
277758,
277762,
284212,
325662,
340489,
},
["Chuck Crate"] = {
259049,
},
["Sharpen Weapon (Troll Male)"] = {
259051,
},
["Water Dissolve Out"] = {
259053,
1253646,
1291651,
},
["Water Impact"] = {
259054,
278761,
451052,
},
["Grabbing"] = {
259055,
272612,
278103,
338755,
338757,
361898,
387990,
1282839,
},
["Carry Cannon"] = {
259056,
},
["Taking"] = {
259057,
267328,
329193,
361728,
361814,
361821,
361827,
420810,
},
["Removing"] = {
259059,
306360,
417934,
432925,
434634,
453348,
464275,
1253508,
},
["Bonus Roll 3.0"] = {
259072,
},
["Summon Battalion Laborer"] = {
259073,
},
["Grab Cannon"] = {
259076,
},
["Igniting..."] = {
259082,
},
["Lumberjack"] = {
259083,
259340,
1233533,
1233534,
1233636,
1266232,
},
["Warfront NPC"] = {
259089,
265395,
265398,
265399,
265400,
266161,
277207,
277209,
277210,
277211,
277214,
279514,
},
["Zuldazar Finale"] = {
259090,
},
["Zuldazar Finale - Final Stage"] = {
259091,
},
["Kill Credit: Evidence collected"] = {
259093,
},
["Teleport to Lordaeron"] = {
259094,
},
["Set Random Health, 30-50%"] = {
259095,
},
["COSMETIC - Bonfire (DNT)"] = {
259096,
280981,
},
["Bringing Hexy Back"] = {
259103,
259107,
259108,
259109,
259112,
259113,
259114,
259115,
},
["Tiki Mask Death"] = {
259116,
},
["Conversation: Rikal Reacts"] = {
259117,
},
["Portal to Thunder Totem"] = {
259122,
},
["Fatally Corrupted"] = {
259123,
},
["Harassing"] = {
259126,
},
["Heavyweight [DNT]"] = {
259134,
},
["Crystal Destruction"] = {
259135,
},
["Place Cannon"] = {
259137,
},
["DEBUG - Get Cursor Loc"] = {
259142,
},
["Growth Reversal"] = {
259143,
},
["Call of the Abyss"] = {
259148,
264595,
264940,
446079,
446081,
464931,
},
["Holding a Drink"] = {
259149,
},
["Unlocking..."] = {
259152,
370789,
370881,
},
["Boost 2.0 [DemonHunter|Havoc] - Set CD for Eye Beam for practice"] = {
259153,
},
["Enraging..."] = {
259154,
},
["Summon Lieutenant Bauer"] = {
259155,
},
["Summon Specialist Wembley"] = {
259156,
},
["Bauer is Near"] = {
259157,
},
["Wembley is Near"] = {
259158,
},
["Summon Allies"] = {
259159,
},
["Gore Rush"] = {
259160,
},
["Speed of Gonk"] = {
259161,
},
["Explosive Landing"] = {
259163,
},
["Ready to Row"] = {
259164,
},
["Mystery-ified"] = {
259167,
259229,
281670,
},
["Credit - Witch Stuff  Destroyed"] = {
259169,
},
["Credit - Carved Stone Clue One"] = {
259170,
},
["Credit - Carved Stone Clue Two"] = {
259171,
},
["Credit - Carved Stone Clue Three"] = {
259172,
},
["Zeth'jir Harpoon"] = {
259173,
259276,
259305,
259312,
259314,
259316,
},
["Construction Table"] = {
259175,
},
["Warlord Zul-ka Slain"] = {
259177,
},
["Atal'Dazar"] = {
259178,
},
["Recruiting"] = {
259179,
275953,
276694,
351895,
351905,
},
["Boost 2.0 [DemonHunter|Havoc] - Advanced Combat B - Watcher"] = {
259181,
},
["Kill Credit: Urn"] = {
259183,
259211,
},
["Kill Credit: Potion"] = {
259184,
},
["Kill Credit: Gong"] = {
259185,
},
["Kill Credit: Urn 2"] = {
259192,
},
["Tidal Kris Looted"] = {
259193,
},
["Abyssal Beacon Looted"] = {
259196,
},
["Wavecaller's Mantle Looted"] = {
259197,
},
["Kill Credit: Kraken slain"] = {
259198,
},
["All Souls Recovered"] = {
259199,
},
["Credit - Carved Stone Clue Four"] = {
259200,
},
["Wavecaller's Mantle"] = {
259203,
259475,
},
["All Moors Destroyed"] = {
259204,
},
["Spirit of Gold"] = {
259205,
},
["Lady Stormsong Killed"] = {
259206,
},
["Soul Recovered"] = {
259207,
331146,
},
["Moor Destroyed"] = {
259208,
},
["Summon Spirit of Gold"] = {
259209,
},
["Constellar Combat Checker"] = {
259210,
},
["Despawn Summons and Update Phase"] = {
259215,
262123,
},
["Vol'Jamba Phasing"] = {
259221,
},
["Ride Har'leena"] = {
259223,
},
["Set Health 10% (DNT)"] = {
259227,
1261556,
},
["Wavebreaker"] = {
259232,
277216,
426762,
},
["Jin'Tiki's Fetish"] = {
259234,
},
["Titan Keeper Malfunction (DNT)"] = {
259237,
},
["Dummy Poof"] = {
259240,
},
["8.0 Carry Barrel New Anim (Upper Body Anim Kit)"] = {
259244,
},
["_JKL - WoS Visual Test"] = {
259245,
},
["Void Rift Incoming Visual"] = {
259248,
},
["Credit - Recruit Inducted"] = {
259251,
},
["Ding!"] = {
259253,
},
["Credit - Captain Cleardawn"] = {
259256,
},
["Credit - Ensign Mace"] = {
259257,
},
["Credit - Ensign Sterntide"] = {
259258,
},
["Credit - Lieutenant Yorrick"] = {
259259,
},
["Credit - Falconter Notley"] = {
259260,
},
["Blood Absorb (DNT)"] = {
259265,
},
["Blood Infuse (DNT)"] = {
259266,
},
["It's Lit!"] = {
259287,
259289,
},
["Summon Pterrordax"] = {
259268,
},
["Clear Taxi Aura"] = {
259269,
},
["Flanking Strike"] = {
259272,
259278,
259516,
269751,
269752,
269754,
462037,
462038,
462039,
462041,
1249903,
},
["Leave Area RP"] = {
259274,
},
["PRINT ALL INCOMING SPELL DAMAGE"] = {
259280,
},
["Player Objective Advert"] = {
259286,
},
["General Trigger 7"] = {
259288,
270111,
270112,
},
["Delayed Eject"] = {
259292,
},
["Credit - Notes Taken"] = {
259297,
},
["Headcrush"] = {
259298,
},
["Handful of Quills"] = {
259300,
},
["Wide Swing"] = {
259302,
295492,
295493,
316855,
344935,
},
["Alleria Rift Beam"] = {
259307,
},
["Arcane Rift Beam"] = {
259308,
},
["Reverse Cast Ride Vigil Hill Cannon"] = {
259310,
},
["Gluttonous Rage"] = {
259313,
},
["Fire Rift Beam"] = {
259317,
},
["Abyssal Might"] = {
259318,
},
["Harpoon Attacks"] = {
259319,
},
["Azerite Cluster"] = {
259326,
},
["Gory Whirl"] = {
259328,
},
["Freezing Torrent"] = {
259352,
},
["Sand Zone"] = {
259330,
},
["Design: Sanguine Feather Quill of Lana'thel"] = {
259346,
},
["Samuel Noticed"] = {
259347,
},
["Orders to Samuel"] = {
259348,
},
["Send Pike Home"] = {
259351,
},
["Cancel Brother Pike"] = {
259354,
},
["Credit - Ritual Circle"] = {
259356,
},
["Proudmoore Battle Standard"] = {
259360,
},
["Awaken Stones"] = {
259359,
},
["Ping Raptor Baby - Discover Chief's Corpse"] = {
259371,
},
["Kill Credit - Rescue Tika"] = {
259372,
},
["Throw Fish Head"] = {
259378,
},
["Commander's Strike"] = {
259380,
},
["Check if part 2 quests have been accepted (DNT)"] = {
259381,
},
["Shell Slash"] = {
259382,
303215,
},
["Tidal Wakening"] = {
259386,
259576,
},
["Mongoose Fury"] = {
259388,
282223,
1252708,
},
["Chakrams"] = {
259391,
259396,
259398,
260420,
267605,
267617,
267666,
},
["Don't See Second Titan Keeper (DNT)"] = {
259392,
},
["Cancel Don't See Second Titan Keeper (DNT)"] = {
259393,
},
["Check if part 2 quests have been completed (DNT)"] = {
259394,
},
["Credit - Cellar Explored"] = {
259401,
},
["Spatial Rift - HIDER"] = {
259407,
},
["Galley Banquet"] = {
259418,
259419,
},
["Bountiful Captain's Feast"] = {
259421,
},
["Kul Tiramisu"] = {
259411,
259412,
},
["Honey-Glazed Haunches"] = {
259414,
259415,
},
["Ravenberry Tarts"] = {
259424,
259425,
},
["Swamp Fish 'n Chips"] = {
259427,
259428,
},
["Grilled Catfish"] = {
259430,
259431,
},
["Seasoned Loins"] = {
259433,
259434,
},
["Loa Loaf"] = {
259436,
259437,
},
["Sailor's Pie"] = {
259439,
259440,
},
["Mon'Dazi"] = {
259442,
259443,
},
["Spiced Snapper"] = {
259445,
259446,
},
["Titan Blaster"] = {
259461,
259677,
},
["T-Rex Explode"] = {
259463,
},
["T-Rex Explode - BONE MISSILE (DNT)"] = {
259464,
},
["T-Rex Explode - Spawn Bones (DNT)"] = {
259466,
},
["Gonk's Gift"] = {
259473,
},
["Tidal Kris"] = {
259476,
265336,
},
["Abyssal Beacon"] = {
259477,
264864,
265601,
},
["Pa'ku's Gift"] = {
259480,
},
["Allied Captain"] = {
259481,
},
["Disguised Essence"] = {
259488,
},
["Greased Chops"] = {
259494,
259498,
},
["Wildfire Bomb"] = {
259495,
265163,
282214,
282216,
390382,
1253171,
},
["Present Regalia"] = {
259515,
274958,
},
["Titan Conversation (DNT)"] = {
259508,
},
["Make Chum"] = {
259509,
},
["Guardian of the Spring"] = {
259510,
275263,
},
["Songstone"] = {
259513,
260814,
},
["Display Songstone"] = {
259514,
259518,
},
["Bolster Portal"] = {
259517,
},
["The Warpack"] = {
259522,
259567,
259755,
263514,
263518,
},
["Sealing"] = {
473270,
1247800,
},
["Event - Cleardawn Leaves"] = {
259530,
},
["Spirit of the Loa"] = {
259535,
},
["Teleport In Arrival"] = {
259544,
},
["Summon Gral"] = {
259548,
},
["Harold's Fishing Chair"] = {
259549,
259566,
},
["Mighty Punch"] = {
259551,
},
["Bloodbound Ledger - Kill Credit"] = {
259555,
},
["Shadowdelving"] = {
259562,
266115,
283105,
301168,
},
["Client Scene Start (DNT)"] = {
262199,
262205,
281409,
335769,
},
["Titan Keeper Shield"] = {
259570,
},
["Blood Troll Army Scene (DNT)"] = {
259571,
},
["Titan Hezrel Ride (STM)"] = {
259577,
},
["Argus Mythic Heal"] = {
259581,
},
["Siege Setup"] = {
259585,
},
["Bloodbound Ledger - Missile - Left Hand - SCS"] = {
259588,
},
["Accepted"] = {
259589,
282727,
},
["Wrath of Azshara"] = {
259590,
},
["Bloodbound Ledger - Missile - Right Hand - SCS"] = {
259591,
},
["Go Get Them!"] = {
259593,
},
["Awake!"] = {
259594,
},
["Trigger Self and Summons"] = {
259596,
},
["Man the Cannons"] = {
259605,
259607,
},
["Hezrel's Protection"] = {
259611,
},
["Writ of Sacrifice"] = {
259624,
259628,
},
["Prisoner's Dilemma"] = {
259614,
260263,
266463,
266465,
266472,
267601,
},
["Siege Attack"] = {
259615,
264290,
270875,
274125,
},
["Warn about Bloody Apocalypse (DNT)"] = {
259617,
},
["Gruesome Tear"] = {
259618,
},
["Pengling Sledding"] = {
259622,
281133,
},
["Ateena Kill Credit (DNT)"] = {
259629,
},
["Lucky Break"] = {
259630,
},
["Penguin Slide Override"] = {
259631,
},
["Rastakhan's Favor"] = {
259654,
},
["Falloff (Dest)"] = {
259655,
},
["Summon Guardian - Avatar of Sacrifice"] = {
259663,
},
["Blood Contract: Sacrifice"] = {
259665,
259666,
},
["Summon Talanji to ride Hezrel (DNT)"] = {
259667,
},
["Slowed by Snow"] = {
259669,
},
["Soak (Dest)"] = {
259671,
},
["Kite Beam (Highmountain, Triangle)"] = {
259680,
},
["Kite Beam (Highmountain, Eagle)"] = {
259681,
},
["Empowering..."] = {
259684,
},
["Carry Crate (Horde) With Kneeling"] = {
259686,
},
["Yeti Chase"] = {
259687,
},
["Honey Crazed"] = {
259688,
},
["Cancel Yeti Chase"] = {
259689,
},
["Gral's Blessing"] = {
259690,
262556,
299760,
299761,
299763,
299765,
299775,
299782,
},
["Toss Fruit"] = {
259698,
},
["Teleport to Pengling Sledding Start"] = {
259699,
},
["Area Denial"] = {
259704,
},
["Caravan Brutosaur"] = {
259705,
},
["Dog Ping"] = {
259713,
},
["Decaying Spores"] = {
324883,
},
["Hop Off"] = {
259715,
},
["Gral's Shiver"] = {
259722,
},
["Destroy Binding Circle"] = {
259726,
263864,
},
["Haulin'"] = {
259729,
279678,
429733,
429969,
443076,
},
["Raise Berserker"] = {
259733,
},
["Plugged Ears"] = {
259737,
},
["Zone Aura - Screen Effect - Pen and Ink"] = {
259738,
},
["Stone Claws"] = {
259739,
343159,
},
["Scroll of Fate's Hand"] = {
259742,
259876,
263714,
},
["Black Slime - Aggro Visual"] = {
259743,
},
["Fortress Gate"] = {
259745,
},
["Uppercut of Fate"] = {
259747,
259770,
},
["Black Ink - Aggro Player"] = {
259748,
},
["Fate's Rock"] = {
259752,
},
["Summon Panicked Quilboar"] = {
259757,
},
["Fate's Scissor"] = {
259759,
},
["Sharpening Stone"] = {
259761,
448794,
},
["Client Scene - Intro - Setup"] = {
259762,
},
["Fate's Paper"] = {
259764,
259818,
},
["Beckon the Hand of Fate"] = {
259769,
},
["Holy Charge"] = {
259772,
259773,
},
["Unstable Detonation"] = {
259780,
},
["Fate's Fortune"] = {
259779,
259781,
},
["Rune 01 - Cosmetic"] = {
259790,
},
["[DNT] Data Analysis"] = {
259791,
259813,
260112,
267615,
},
["Refreshment of Fate"] = {
259794,
},
["Scrub Brush"] = {
259795,
},
["Lucky (Remove Aura)"] = {
259796,
},
["Doomed (Remove Aura)"] = {
259797,
},
["Honey Soaked"] = {
259798,
},
["[DNT] Entered Central Platform"] = {
259799,
},
["Rune 02 - Cosmetic"] = {
259803,
},
["Rune 03 - Cosmetic"] = {
259804,
},
["Rune 04 - Cosmetic"] = {
259805,
},
["Vulpera Fireflask"] = {
259814,
259949,
},
["Trigger Hand of Fate to Stop (DNT)"] = {
259808,
},
["Hand of Fate Appear (DNT)"] = {
259809,
},
["Maintain Summon: Humphrey"] = {
259810,
},
["Hand of Fate Vanish (DNT)"] = {
259811,
},
["Conjured Ancient Trample (DNT)"] = {
259815,
},
["Carrying Jug"] = {
259816,
},
["Skykiller Ballista"] = {
259819,
286399,
},
["Gently Sifting"] = {
259820,
260035,
268805,
},
["Holding Jug"] = {
259822,
},
["Slashing Claw"] = {
259825,
},
["Kill Credit - Dirt Pile"] = {
259826,
},
["Ritual Complete - Kill Credit"] = {
259828,
},
["Massive Glaive"] = {
259832,
277373,
},
["Pa'ku Announcement"] = {
259834,
},
["Rezan Conversation"] = {
259835,
},
["Rune Activated"] = {
259838,
},
["Bloody Orb"] = {
259839,
},
["Making Alchemical Fire"] = {
259841,
},
["S.E.L.F.I.E Pose (Blood Elf Male)"] = {
259842,
},
["Teleport Back to Surface"] = {
259843,
},
["Flex Pose (Blood Elf Female)"] = {
259844,
},
["Dissipate (DNT)"] = {
259847,
337933,
},
["Reverberating Clap"] = {
265969,
265976,
265980,
265981,
265982,
265983,
265984,
265985,
},
["Fang"] = {
259855,
389112,
},
["Spore Pod hit by Boss Ability"] = {
259862,
},
["Raw Chicken"] = {
259863,
259866,
259871,
259881,
},
["Lost Confidence"] = {
259869,
},
["Trigger Remove Saltpeter"] = {
259877,
},
["Add Saltpeter"] = {
259878,
},
["Making Alchemical Fire Failed"] = {
259879,
},
["Falconhurst Alchemist Minigame Tracking Aura"] = {
259884,
},
["Buzzing Swarm"] = {
259885,
259886,
},
["Remove a Stack of Falconhurst Alchemist Minigame Tracking Aura"] = {
259887,
},
["Head Cosmetic - Idej"] = {
259889,
},
["Installing Core"] = {
259890,
473406,
1216649,
},
["Roasting Fire"] = {
259893,
259894,
273270,
},
["Summon Sweeper"] = {
259901,
},
["Trigger Remove Hearthbloom"] = {
259902,
},
["Gravy Spray"] = {
259912,
},
["Add Hearthbloom"] = {
259905,
},
["Summon Penny Hardwick"] = {
259908,
},
["Escorting Penny Hardwick"] = {
259909,
},
["Trigger Remove Sulfur"] = {
259910,
},
["Add Sulfur"] = {
259914,
},
["Add Volatile Sap"] = {
259915,
},
["Trigger Remove Volatile Sap"] = {
259916,
},
["Cancel Sweeper Aura"] = {
259917,
263031,
},
["Carry Plate (Taco) With Work - Zandalari Female"] = {
259920,
},
["Carry Plate (Pepper) With Work - Zandalari Female"] = {
259922,
},
["Recruit Peons"] = {
259923,
},
["Queue for Battle of Stromgarde"] = {
259925,
275149,
},
["Cancel Escort Penny"] = {
259926,
},
["Ping Gravy Target"] = {
259927,
},
["Mixing"] = {
279940,
427179,
464885,
464887,
464889,
},
["Delicious Chicken"] = {
259932,
},
["Falconry Orders"] = {
259934,
},
["Cancel Falconry Orders"] = {
259935,
},
["Summon Delicious Chicken"] = {
259936,
},
["Steel Boot"] = {
259939,
},
["Propellant Blast"] = {
1217672,
1217674,
1233590,
},
["Throw Fireflask"] = {
259941,
},
["Krag'wa's Touch"] = {
259947,
},
["Void Summons (DNT)"] = {
259951,
263065,
},
["Bone Missile"] = {
259952,
},
["Carry Bottle (Monkey) With Work - Zandalari Female"] = {
259954,
},
["Carry Bottle (Skull) With Work - Zandalari Female"] = {
259955,
},
["Aggro Winston"] = {
259961,
},
["Cursed Falcon Area Trigger"] = {
259962,
},
["Attack Winston"] = {
259963,
},
["Eject Falcon"] = {
259967,
},
["Spore Pod Beam"] = {
259968,
},
["Crawgling Validate"] = {
259969,
},
["Urok Fake Devour (DNT)"] = {
259970,
},
["Drum (Goblin Male)"] = {
259972,
},
["Punish"] = {
259973,
275334,
275335,
277208,
309776,
},
["Drum (Zandalari Male)"] = {
259974,
},
["Urok Chewing (DNT)"] = {
259976,
},
["Flaming Torrent"] = {
259978,
259981,
},
["Gryphon Summonings"] = {
259988,
},
["Dreadtick Burst (DNT)"] = {
259989,
259991,
260003,
267941,
},
["Talon Rush"] = {
259994,
},
["Crawgling bond"] = {
259996,
},
["Call of the Sand Queen"] = {
260001,
},
["Book Binding"] = {
260002,
260004,
260358,
},
["Drum (Orc Female)"] = {
260005,
},
["Tempest Shock"] = {
260008,
},
["Cosmetic - SitHigh and Drink Breakable (Zandalari Bottle)"] = {
260010,
265886,
},
["Vulnerable to Hungering Souls"] = {
260022,
},
["Trigger Saltpeter Visual"] = {
260027,
},
["Trigger Hearthbloom Visual"] = {
260028,
},
["Trigger Sulfur Visual"] = {
260029,
},
["Trigger Volatile Sap Visual"] = {
260030,
},
["Throw Hearthbloom Visual"] = {
260038,
},
["Don't See New Corpses - (DNT)"] = {
260041,
},
["Cancel Don't See New Corpses - (DNT)"] = {
260042,
},
["Rebellious Roar"] = {
260047,
},
["Brush With Death - Begin Scene A"] = {
260049,
},
["Hold Palm Leaf"] = {
260050,
},
["Entropic Cascade"] = {
260051,
},
["Fel Edge"] = {
260059,
260063,
},
["Dreadtick Bomb (DNT)"] = {
260061,
},
["Vicious Mauling"] = {
260067,
260266,
267108,
272237,
},
["Throw Sulfur Visual"] = {
260071,
},
["Throw Saltpeter Visual"] = {
260076,
},
["Throw Volatile Sap Visual"] = {
260077,
},
["Crawgling call"] = {
260078,
},
["Dreadtick Bomb Pull (DNT)"] = {
260080,
260081,
},
["Crossbow Bolt"] = {
260094,
260095,
260144,
},
["Targeting"] = {
260096,
278390,
288422,
293859,
},
["Cursed Crossbowman Area Trigger"] = {
260097,
},
["Tearing Rampage"] = {
260100,
260101,
},
["Charged Cannonballs"] = {
260104,
},
["Sur'jan Not Geared (DNT)"] = {
260107,
},
["Sur'jan Left Shoulder (DNT)"] = {
260108,
},
["Sur'jan Both Shoulders (DNT)"] = {
260109,
},
["Sur'jan Fully Geared (DNT)"] = {
260110,
},
["Honey-Stained Notebook"] = {
260114,
},
["Brush With Death - Cancel Scene"] = {
260115,
},
["Brush With Death - Cancel Scene - Targeted"] = {
260116,
},
["Enchanted Pen - Vehicle"] = {
260117,
},
["Brush With Death - Begin Scene C"] = {
260118,
},
["Brush With Death - Slow Speed"] = {
260119,
},
["Drustvar Intro"] = {
260120,
260121,
},
["Death Realm Phase Out"] = {
260122,
265739,
},
["Check if part 3 quests have all been accepted"] = {
260124,
},
["Gluttonous Honey Slime Credit Pulse"] = {
260125,
260126,
},
["Mead Barrel Credit"] = {
260127,
},
["Cave Warning"] = {
260128,
},
["Iridescent Pearl"] = {
260130,
299098,
},
["Hanging Man Aura"] = {
260133,
},
["Shaved"] = {
260134,
},
["Blemished Pearl"] = {
260146,
},
["Siege Over, Move Cleardawn to Mayor"] = {
260150,
},
["Sit and Drink"] = {
260152,
},
["Armed and Ready"] = {
260153,
260167,
276149,
},
["Check if part 2 quests have all been accepted (DNT)"] = {
260155,
},
["Tell Cleardawn to Make clone then move to Loc B"] = {
260156,
},
["Sacred Space"] = {
260157,
},
["Stop Shooting"] = {
260158,
},
["Manic Slice"] = {
260163,
},
["Proudmoore Horse 2"] = {
260176,
},
["Brush With Death - Rune 01 Credit"] = {
260178,
},
["Brush With Death - Rune 02 Credit"] = {
260179,
},
["Brush With Death - Rune 03 Credit"] = {
260180,
},
["Brush With Death - Begin Scene B"] = {
260181,
},
["Brush With Death - Eject Player"] = {
260187,
},
["Configuration: Drill"] = {
260189,
},
["Configuration: Combat"] = {
260190,
},
["Brush With Death - Quest Abandon"] = {
260192,
},
["Drill Smash"] = {
260193,
260194,
260202,
261657,
270926,
271456,
},
["Loa Dissolve In (DNT)"] = {
260195,
},
["Inevitable Fate"] = {
260197,
},
["Loa Dissolve Out (DNT)"] = {
260198,
},
["Call of the Loa"] = {
260203,
271985,
271987,
274920,
},
["Summon Torga (DNT)"] = {
260204,
},
["Tell player to summon Torga (DNT)"] = {
260206,
},
["Summon Krag'wa  (DNT)"] = {
260207,
},
["Summon Hir'eek  (DNT)"] = {
260208,
},
["Summon Bwonsamdi  (DNT)"] = {
260209,
},
["Tell player to summon Krag'wa  (DNT)"] = {
260210,
},
["Tell player to summon Hir'eek  (DNT)"] = {
260211,
},
["Tell player to summon Bwonsamdi  (DNT)"] = {
260212,
},
["Lingering Void"] = {
1270371,
},
["Summon Brug"] = {
260219,
},
["Guerrilla Tactics"] = {
260221,
},
["Advert"] = {
260225,
260406,
262185,
272862,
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
},
["Volatile Mixture"] = {
260230,
},
["Precise Shots"] = {
260240,
260242,
270436,
270437,
1257703,
},
["Hydra's Bite"] = {
282908,
},
["Training Dummy - Zandalari Mask 01"] = {
260245,
},
["Bloodseeker"] = {
260248,
260249,
},
["Training Dummy - Night Elf Mask"] = {
260250,
290181,
},
["Training Dummy - Orc Mask"] = {
260251,
},
["Training Dummy - Zandalari Mask 02"] = {
260252,
},
["Training Dummy - Troll Female Mask"] = {
260253,
281565,
},
["Training Dummy - Troll Male Mask"] = {
260254,
290182,
},
["Skulking..."] = {
260255,
260261,
},
["Wicker Beast Vignette Start"] = {
260260,
260296,
},
["Void Swipe"] = {
260269,
260272,
260273,
},
["Goldfield's War Cleanup"] = {
260278,
},
["Gatling Gun"] = {
260279,
260280,
266171,
266172,
1214798,
1214809,
1214813,
1225115,
},
["Cosmetic - Sit + Sleep Zzz"] = {
260284,
},
["Tip of the Spear"] = {
260285,
260286,
381654,
381657,
460852,
471536,
1280140,
},
["Rending Cut"] = {
260291,
},
["Fan of Needles"] = {
260293,
},
["Arctic Bola"] = {
260297,
390231,
},
["Soul Weave"] = {
260302,
},
["Master Marksman"] = {
260309,
269576,
},
["Spell Training Test"] = {
260314,
},
["Wicker Beast Vignette Reset"] = {
260319,
},
["Wardruid Loti"] = {
260328,
262083,
},
["Mark of the Warpack"] = {
260329,
262084,
},
["Birds of Prey"] = {
260331,
},
["Kill Credit: Weapon Looted"] = {
260345,
},
["Swiftwind"] = {
260347,
},
["Test Targeting Spell"] = {
260350,
},
["Summon Blood Tick"] = {
260353,
260768,
},
["Nullifying Singularity"] = {
260359,
},
["Missile Impact Effect"] = {
260357,
},
["Talon Lunge"] = {
260365,
260366,
265528,
},
["Streamline"] = {
260367,
342076,
},
["Summon Blood Tick - Tantrum"] = {
260368,
},
["Force Shield"] = {
300011,
},
["Buster Shot"] = {
260372,
465939,
},
["Hold Dynamite"] = {
260377,
},
["War Trike Keys"] = {
260379,
},
["Azerite  Empowerment"] = {
260380,
},
["Quickdraw"] = {
260381,
260382,
473380,
},
["Aggro Outrigger"] = {
260383,
},
["Jump Off Ferry"] = {
260388,
},
["Summon Larva - Tantrum"] = {
260390,
},
["Summon Larva"] = {
260391,
260411,
},
["Barricade Credit"] = {
260392,
},
["Lethal Shots"] = {
260393,
260395,
269502,
},
["Lumber Credit"] = {
260394,
},
["Cosmetic - Hanging Skull"] = {
260396,
},
["Cosmetic - SitGround and Talk Breakable"] = {
260397,
},
["Cosmetic - Sit and Talk Breakable Effect"] = {
260398,
},
["Cosmetic - WASit01 and Talk Breakable"] = {
260399,
435509,
},
["Calling the Shots"] = {
260404,
},
["Speech Over"] = {
260408,
263478,
},
["Vinegared Batch"] = {
260428,
},
["Goblin Sapper"] = {
260413,
},
["Tell Listeners to Disperse"] = {
260417,
},
["Auto Attack Override"] = {
260422,
305739,
305740,
308613,
354295,
355796,
390757,
390761,
471484,
},
["Chakrams Missile"] = {
260426,
267933,
279797,
},
["Frantic Charge"] = {
260430,
},
["Doppel Strike"] = {
260431,
},
["Hurl the Void"] = {
260432,
},
["Cosmetic - SitLow and Drink Breakable (Zandalari Bottle)"] = {
260433,
280988,
},
["Primal Instincts"] = {
260440,
265952,
279807,
279810,
},
["Summon Larva - Charge"] = {
260441,
},
["Primal Instinct: Ferocity"] = {
260442,
267104,
},
["Primal Instinct: Rapidity"] = {
260443,
267133,
},
["Large Fetish Credit"] = {
260444,
},
["Small Fetish Credit"] = {
260445,
281299,
},
["Summon Blood Tick - Charge"] = {
260446,
},
["Fragments of Uul"] = {
260448,
260449,
260451,
},
["Cosmetic - SitLow and Throw Seeds Breakable (Zandalari Sack)"] = {
260450,
},
["Cosmetic - Sit and Throw Seeds Breakable Effect"] = {
260452,
},
["Serrated Fangs"] = {
260455,
314870,
314871,
},
["Tendrils of Uul"] = {
260459,
260460,
260461,
260467,
},
["Erupting Darkness"] = {
260465,
260504,
1214634,
1214638,
},
["Destroying Circle Credit"] = {
260469,
},
["Cosmetic - SpecialUnarmed (With Target)"] = {
260470,
},
["Cosmetic - AttackUnarmed (With Target)"] = {
260471,
340726,
},
["Scroll Shipment"] = {
260473,
},
["AI Cast - Collecting"] = {
260489,
},
["Tell Questgivers to Move"] = {
260492,
},
["Blood Tick Spawn Visual"] = {
260496,
},
["Analyze Portal"] = {
260497,
303795,
303874,
},
["Breakable WAStandEat 01"] = {
260503,
},
["Brineshot"] = {
260505,
260511,
},
["Battle of Bloodfire Ravine - Start"] = {
260507,
},
["Kill Credit: Defend the Hatching Egg"] = {
260510,
},
["Summon Concerned Child"] = {
260514,
},
["Maintain Summon: Concerned Child"] = {
260515,
},
["Cancel Summon: Concerned Child"] = {
260517,
},
["Summon Otto"] = {
260518,
},
["Otto Is Near"] = {
260519,
},
["Otto is Anxious"] = {
260523,
},
["Lightning Rod Cosmetic"] = {
260528,
},
["Target Lightning Rod"] = {
260529,
},
["Fishy Hands"] = {
260537,
},
["Lightning Rod Controller"] = {
260540,
266513,
},
["Burning Brush"] = {
260541,
},
["Shadow Realm"] = {
260542,
441868,
},
["Nuu"] = {
260543,
},
["Wand"] = {
260544,
},
["Crown"] = {
260545,
},
["Storm Barrier"] = {
1314519,
},
["Soul Thorns"] = {
260551,
267907,
267911,
267912,
},
["Soul Thorns (DEPRECATED)"] = {
260552,
260553,
},
["Interactible"] = {
260565,
},
["Fire Totem Transform"] = {
260571,
},
["Honey-Stained Notebook Discovered"] = {
260574,
260583,
},
["Battle of Bloodfire Ravine - Start Event"] = {
260584,
},
["Hymn of Binding"] = {
260589,
260595,
260596,
},
["Pilot Farmhand"] = {
260590,
},
["Ride Winston Vehicle"] = {
260591,
},
["Honey-Soaked Boot Discovered"] = {
260592,
260594,
},
["Kill Credit: Speak with Chronicler Kugro"] = {
260597,
},
["Abyssal Wrath"] = {
260598,
},
["Cancel Summon on Creator"] = {
260600,
},
["Scouting Marker"] = {
260601,
290484,
},
["Remove Honey-Stained Notebook"] = {
260603,
},
["Reactive Catalyst"] = {
260607,
},
["Mind-numbing Extract"] = {
260616,
},
["Throw Mud"] = {
260618,
},
["Set Self to Phase"] = {
260620,
270767,
301743,
},
["Cosmetic - Parrot Pirate Hat"] = {
260621,
},
["Bile Spit"] = {
320651,
326746,
},
["Skullsplitter"] = {
260643,
427040,
447261,
447268,
},
["Mayor Phase Exclusion Aura"] = {
260656,
},
["Mayor Phase Exclusion Aura Cancel"] = {
260657,
},
["Goggles on Gorilla"] = {
260676,
},
["Tell Alchemist to Move"] = {
260680,
},
["Cosmetic Explosion - Casting the First Stone"] = {
260682,
},
["Bone Quake"] = {
260683,
},
["Noxious Mixture"] = {
315807,
},
["Battle Ping"] = {
260689,
260690,
},
["Helping"] = {
260693,
342888,
351499,
410175,
430626,
449764,
},
["Bramble Bolt"] = {
260697,
260701,
},
["Soul-Eater State"] = {
260704,
},
["Wave 0 Stack"] = {
260711,
},
["Spawn Wave 1"] = {
260715,
284791,
},
["Heritage of Highmountain"] = {
260718,
},
["Wave 1 Stack"] = {
260719,
},
["Spawn Wave 2"] = {
260721,
},
["Kaja'mite Empowerment"] = {
260722,
260865,
260868,
260877,
261432,
262045,
287171,
},
["Heritage of the Shal'dorei"] = {
260723,
},
["Heritage of the Ren'dorei"] = {
260724,
},
["Heritage of the Lightforged"] = {
260725,
},
["Uuna Campfire Periodic"] = {
260726,
260727,
260730,
},
["Cosmetic Explosion - Ocular Extracts"] = {
260729,
},
["Cosmetic Explosion - Changing the Scenery"] = {
260731,
},
["Release Squirrel"] = {
260732,
},
["Cosmetic Effects - Elric Whalgrene"] = {
260736,
260739,
},
["Cosmetic Effects - Smoky"] = {
260737,
},
["Azerite Residue"] = {
260738,
273413,
282921,
282980,
282981,
282982,
298499,
},
["Jagged Nettles"] = {
260741,
},
["Mortal Shroud"] = {
260750,
265067,
281706,
},
["Enraged Hive Guardian"] = {
260751,
},
["Attack1H>Parry [DNT]"] = {
260752,
450618,
1216534,
1284955,
},
["Cosmetic - CombatAbility1H01 (Target Parry)"] = {
260754,
},
["Cosmetic - CombatAbility1H01Off (With Target)"] = {
260755,
},
["Cosmetic - CombatAbility1HBig01 (With Target)"] = {
260756,
},
["Shrubbery Bubble - Loot"] = {
260757,
},
["Jinson Rescued"] = {
260759,
260761,
},
["Metamorphosis - Stage 2"] = {
260766,
},
["Metamorphosis - Stage 3"] = {
260767,
},
["Transmute: Shrubs to Bubbles"] = {
260770,
},
["Unerring Shot"] = {
260771,
},
["Spirit Mark"] = {
260775,
},
["Hanging Spider"] = {
260777,
260778,
320532,
328118,
372846,
413182,
413184,
},
["Kill Credit: Find Jinson"] = {
260781,
260784,
},
["Summon Jinson"] = {
260788,
},
["Campfire Go Out"] = {
260794,
},
["Break Cocoon"] = {
260795,
},
["Soul Eater Actionset"] = {
260796,
261121,
},
["Free Pacifist Gorilla"] = {
260797,
262099,
},
["Starshot"] = {
260799,
},
["Honorary Queen Bee"] = {
260800,
},
["Iron Deposit - Medium"] = {
260803,
},
["Focusing Iris"] = {
260805,
},
["Update Phase"] = {
260807,
},
["Summon Blood Tick - Breath"] = {
260809,
},
["Summon Larva - Breath"] = {
260812,
},
["Honorary Queen Bee No More"] = {
260818,
},
["Defender's Threat"] = {
260824,
},
["Control Panel"] = {
260832,
},
["Totem Dissolve"] = {
260833,
},
["Vigilant Strike"] = {
260834,
289642,
},
["Sweet Boots!"] = {
260841,
},
["[DND] Adventure Calls Flagging"] = {
260842,
},
["Sprinkling"] = {
260843,
},
["Channel Songstone"] = {
260844,
},
["Examine Songstone"] = {
260845,
},
["Hold Songstone"] = {
260846,
},
["Gather Deathshroom"] = {
260849,
},
["Destroy Songstone"] = {
260850,
},
["Claim the Iris"] = {
260852,
},
["Drop the Iris"] = {
260853,
260854,
},
["Free Tsunga"] = {
260858,
},
["Bat Scene Static (DNT)"] = {
260860,
264222,
},
["Resting"] = {
260861,
421448,
1224911,
1273314,
1285174,
},
["Battle of Bloodfire Ravine - Transition Smoother"] = {
260864,
},
["Summon Lost Farmer"] = {
260869,
261841,
},
["Maintain Summon: Lost Farmer"] = {
260870,
261842,
},
["Cancel Summon: Lost Farmer"] = {
260871,
261843,
},
["Summon Miner"] = {
260872,
280496,
},
["Spirit Wolf"] = {
260878,
260881,
260882,
},
["Storm Wing"] = {
260880,
260908,
260989,
},
["Void Suppression"] = {
260888,
470126,
},
["Creeping Rot"] = {
260889,
260891,
260894,
261496,
},
["Unlimited Power"] = {
260895,
272737,
},
["Soul Manipulation"] = {
260907,
260923,
},
["Slow Test"] = {
260909,
},
["Hex Grid"] = {
260911,
337355,
},
["Chill Out!"] = {
260918,
260950,
261103,
},
["Steel Tempest"] = {
260924,
},
["Candle Back"] = {
260927,
},
["Cosmetic - Penguin Sled Flurry"] = {
260945,
},
["Uuna Finale"] = {
260947,
261160,
261161,
261188,
},
["Cosmetic - Missle"] = {
260948,
},
["Iron Gaze"] = {
260953,
260954,
},
["Caster Mask"] = {
260975,
},
["Head Lantern"] = {
260980,
},
["Scuttling Charge - Engine room"] = {
260981,
},
["Stinky Boot"] = {
260988,
},
["Bring the Thunder"] = {
260990,
},
["Ravasaur Riding"] = {
260992,
},
["Cosmetic - Frozen Orb"] = {
260996,
},
["Nechala"] = {
261005,
261006,
},
["Ravasaur Racing - Jump Override"] = {
261019,
},
["Soul Drinker"] = {
294332,
294333,
295005,
},
["Zan'ya Attacks!"] = {
261024,
},
["Brilliantly Glowing Candle"] = {
261025,
261189,
},
["Wondrous Whirl"] = {
261028,
},
["Summon Boot"] = {
261030,
},
["Stinkburst"] = {
261033,
},
["Annoyed"] = {
261037,
302895,
326761,
338796,
},
["The Storm Cometh"] = {
261040,
},
["Frantic Dig"] = {
261043,
261054,
},
["Distant Gaze"] = {
261055,
},
["Summon Leon"] = {
261058,
261155,
},
["Up"] = {
261065,
1240840,
},
["Down"] = {
261066,
1240841,
},
["Awful Stench"] = {
261082,
},
["Hurricane Crash"] = {
261088,
261092,
261107,
261167,
261186,
},
["The Torcanata"] = {
261089,
},
["Reach Top Deck - Stage 2"] = {
261094,
},
["Summon Vermin"] = {
261096,
261098,
},
["Credit - Chest Looted"] = {
261097,
261229,
},
["Training Dummy - Ogre Male Mask"] = {
261607,
},
["Teleport To Ambush Scenario (Alliance)"] = {
261105,
},
["Hangman's Noose"] = {
261106,
261108,
261428,
},
["Spare Spears"] = {
261116,
},
["Fantastic Phantasm"] = {
261117,
},
["Scuttling Charge - Main Gun"] = {
261119,
},
["Torcanata"] = {
261133,
279269,
},
["Green"] = {
261139,
291526,
},
["Get on bat"] = {
261145,
},
["Hunting Net"] = {
261148,
261150,
},
["The Hunt Is On"] = {
261149,
},
["Deathwall"] = {
261156,
261158,
274232,
290686,
1299379,
},
["Flame of Torcali"] = {
261157,
},
["Scuttling Charge - Command"] = {
261159,
},
["Berserker Strike"] = {
261163,
},
["Gnomebliteration"] = {
261164,
261740,
},
["Bat Ride End"] = {
261176,
},
["Crackling Frost"] = {
261183,
},
["Throw Dirt"] = {
261193,
},
["Army of the Frozen Dead"] = {
261194,
261197,
},
["Hearty Grog"] = {
261196,
},
["Summon Demon Creator"] = {
261202,
},
["Exquisite Evisceration"] = {
261219,
},
["Gob Squad - Roxie"] = {
261224,
},
["Gob Squad - Bloxie"] = {
261225,
},
["Gob Squad - Loxie"] = {
261226,
},
["Hardy Pick"] = {
261227,
},
["Ghost Tracker"] = {
261228,
1290382,
},
["Grapple Rifle"] = {
261230,
261244,
},
["Grapple Rifle Cosmetic"] = {
261240,
},
["Stellar Refraction"] = {
261247,
261255,
},
["Blue Stellar Refraction"] = {
261248,
},
["Green Stellar Refraction"] = {
261249,
},
["Red Stellar Refraction"] = {
261250,
},
["Yellow Stellar Refraction"] = {
261251,
},
["Round Stellar Refractor"] = {
261252,
},
["Angular Stellar Refractor"] = {
261253,
},
["Jagged Stellar Refractor"] = {
261254,
},
["Azerite Detector"] = {
261256,
},
["Soul Armor"] = {
261264,
271590,
},
["Ironbark Shield"] = {
261265,
},
["Runic Ward"] = {
261266,
},
["Flask of Go-Go Mojo"] = {
261269,
261271,
},
["Reverse General Trigger 9"] = {
261281,
289891,
291941,
},
["Success"] = {
261290,
265181,
265182,
271696,
440730,
},
["Torcanata Checkpoint 01"] = {
261300,
},
["Torcanata Checkpoint 02"] = {
261303,
},
["Torcanata Checkpoint 03"] = {
261304,
},
["Torcanata Checkpoint 04"] = {
261305,
},
["Torcanata Checkpoint 05"] = {
261306,
},
["TORCANATA!"] = {
261315,
},
["Uuna Light Beam"] = {
261316,
},
["Fusion Thrust"] = {
261331,
},
["Uuna Trigger"] = {
261332,
261333,
261334,
261335,
261336,
261338,
261339,
261340,
},
["Warboard"] = {
261341,
},
["Exit Fusion Core"] = {
261345,
261738,
261775,
316691,
316694,
316705,
},
["Purring"] = {
261364,
},
["Manascratch"] = {
261365,
},
["Manakitten"] = {
261366,
261367,
261368,
261369,
},
["Analysis Pulse"] = {
261378,
},
["The Hivemind"] = {
261400,
},
["Joined Hivemind"] = {
261396,
292555,
},
["Despawn Shroom"] = {
261404,
},
["Hide Shroom"] = {
261405,
},
["Hug"] = {
261407,
},
["Update Gorilla Gorge Phase"] = {
261419,
},
["Offering Meal"] = {
261420,
},
["Create Larva"] = {
261422,
},
["Spiritual Rejuvenation Potion"] = {
261423,
},
["Potion of the Hidden Spirit"] = {
261424,
},
["Love Voodoo"] = {
261425,
},
["Bloodfire Ravine Talanji"] = {
261426,
},
["Talanji at Bloodfire"] = {
261427,
},
["Silver Bolt"] = {
261429,
1248605,
1248694,
1248695,
1283542,
1283576,
1283577,
1283578,
1289561,
1289579,
1289613,
1297726,
1327403,
1327458,
},
["Crawg Validation"] = {
261430,
},
["Love Voodoo Cover Spell"] = {
261436,
},
["Virulent Pathogen"] = {
261439,
261441,
},
["Silver Inlay"] = {
261442,
},
["Silvered Strike"] = {
261443,
},
["Cosmetic - SitGround and Drink Breakable (Tankard)"] = {
261444,
},
["Wracking Bolt"] = {
268281,
},
["Vitality Transfer"] = {
261446,
267953,
},
["Putrid Vitality"] = {
261447,
},
["Cosmetic Spark"] = {
261457,
261458,
},
["Cosmetic Resonance"] = {
261459,
261460,
261489,
},
["Cosmetic Transformation"] = {
261461,
},
["Create Area Trigger - Transformation Credit"] = {
261462,
261566,
},
["Recipe: Silas' Sphere of Transmutation"] = {
261463,
},
["First Kaja'mite Steam Vent"] = {
261469,
},
["Witchrend"] = {
262094,
},
["Silver Shrapnel"] = {
261482,
261483,
263231,
},
["Falconhurst Storytime Aura"] = {
261484,
},
["Summon Talanji - Harbor Tour"] = {
261485,
},
["Talanji is Near"] = {
261486,
},
["General Trigger 6 to Self"] = {
261490,
},
["Ask for Help"] = {
261499,
},
["Q: 50138 Ping Talanji - 3"] = {
261500,
},
["Q: 50138 Ping Talanji - 2"] = {
261503,
},
["Q: 50138 Ping Talanji - 1"] = {
261505,
},
["Big Shot"] = {
261507,
261787,
},
["Clutch"] = {
261509,
261512,
281472,
345955,
},
["Blood Troll Rope Beam"] = {
261513,
},
["Rock-It! Turret"] = {
261516,
},
["Cage Drop"] = {
261520,
},
["Gently Scraping"] = {
261533,
261534,
},
["Throw Barrel (Zandalari)"] = {
261535,
},
["Trigger Mead Barrel"] = {
261537,
},
["Carry Barrel (Zandalari)"] = {
261538,
},
["Talanji Exposition"] = {
261541,
261549,
265711,
},
["Minty-Fresh Breath"] = {
261542,
},
["Create Empty Vial"] = {
261543,
},
["Destroy Empty Vial"] = {
261544,
},
["Collect Slime"] = {
261545,
},
["Mental Silence"] = {
261547,
},
["Terror Wail"] = {
261560,
261718,
},
["Bubblin'"] = {
261553,
},
["Collecting Foam"] = {
261554,
261555,
},
["Grav-O-Bomb 3000"] = {
261623,
},
["Cosmetic - SitHigh and Talk Breakable"] = {
261557,
},
["Summon Hulk Wave"] = {
261559,
},
["Ping Villager"] = {
261569,
263649,
},
["Clear Tracking Quests"] = {
261573,
261643,
271851,
273248,
273885,
273886,
273888,
273938,
273939,
273940,
326081,
},
["Coalesced Essence"] = {
261575,
278225,
},
["Carrying Water Bucket"] = {
261577,
417326,
},
["toy on golem"] = {
261590,
},
["Cosmetic Despawn"] = {
261596,
},
["Simple 200 Threat"] = {
261599,
262207,
},
["Outhouse Fire"] = {
261603,
},
["Consuming Spirits"] = {
261630,
},
["Cage Break"] = {
261606,
},
["Exploding Shell"] = {
261609,
},
["You're Doing Great!"] = {
261613,
357646,
},
["Post-Haste"] = {
261616,
390599,
1230335,
},
["Stampwhistle Check"] = {
261617,
},
["Cosmetic - Reading Pandaren Book (Zandalari)"] = {
261619,
},
["Hologram-ify (Purple, 90% Alpha, No Fade In)"] = {
261627,
},
["Cutting Beam"] = {
295904,
1226680,
},
["Seeker Shot"] = {
261649,
},
["Stoneshield Potion"] = {
261635,
},
["Feed Pterrordax"] = {
261639,
261647,
},
["Warboard - Alliance"] = {
261654,
},
["Warboard - Horde"] = {
261655,
},
["Amative Philter"] = {
261656,
},
["Viscous Resin"] = {
261658,
261660,
261662,
},
["Sethrak Ritual"] = {
261661,
},
["Create Stolen Azerite"] = {
261663,
},
["Wood"] = {
269789,
282590,
},
["Void Suppression 2"] = {
261666,
},
["Skyscorcher Smashed"] = {
261668,
},
["Dark Swell"] = {
261672,
},
["Artillery Burst"] = {
261676,
261690,
},
["Earthshatter"] = {
261677,
263114,
270411,
270414,
319292,
443499,
456254,
468626,
},
["Stygian Maelstrom"] = {
261680,
261681,
},
["Airship Cannon Blast Cosmetic Effect"] = {
261696,
},
["Validated Completion Event"] = {
261698,
},
["Prickly Fruit"] = {
261699,
},
["Cosmetic Stun"] = {
261700,
},
["Choking Vortex"] = {
261771,
},
["Mail Sorting Credit Small"] = {
261702,
},
["Mail Sorting Credit Large"] = {
261703,
},
["Meat Cart"] = {
261705,
},
["Zandalari Spear Throw"] = {
261709,
},
["Head Slam"] = {
261711,
264587,
264596,
},
["Blight Canister"] = {
261723,
261724,
},
["Bee Enlargement Field"] = {
261727,
261733,
261800,
},
["Setting Signal Flare"] = {
261729,
261736,
},
["Shovel Slice"] = {
261730,
},
["Buzz SAW"] = {
261731,
},
["Blinding Sand"] = {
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
["Scouring Sand"] = {
261735,
274207,
278711,
1299241,
1310302,
},
["Shifting Tide"] = {
261742,
},
["Tempest Conduit"] = {
261746,
261747,
},
["Cala Strategize Kill Credit"] = {
261749,
},
["Jangalar Strategize Kill Credit"] = {
261750,
},
["Poor Defenseless Person"] = {
261754,
261757,
},
["Sitting + Fishing"] = {
261761,
266042,
281526,
1282907,
},
["Track Warboards"] = {
261764,
},
["Inner Strength"] = {
261767,
261769,
272347,
},
["Veil of the Loa"] = {
261768,
},
["Kill Credit - Essence of Storms - POI Boss"] = {
261781,
},
["Serpentstalker Guise"] = {
261782,
},
["[PH] Temporary Boss Emote"] = {
261784,
407193,
1237119,
1237183,
},
["Motivate Prospector"] = {
261785,
},
["Summon Lesser Air Elemental"] = {
261799,
},
["Cosmetic - Water Splash on Landing Interrupt (Large)"] = {
261802,
},
["Hir'eek - Switch to Seat 3"] = {
261803,
},
["Hir'eek's Throw"] = {
261805,
},
["Evacuate!"] = {
261807,
261808,
283805,
283970,
308046,
},
["The Falconer's Pact"] = {
261809,
},
["Extracting Strike"] = {
261811,
},
["Call Leonard"] = {
261812,
},
["Summon Major Air Elemental"] = {
261813,
},
["Summon Greater Air Elemental"] = {
261814,
},
["Summon Lesser Sand Elemental"] = {
261815,
},
["Summon Major Sand Elemental"] = {
261816,
},
["Summon Greater Sand Elemental"] = {
261817,
},
["Eye of Aman'thul Credit"] = {
261818,
},
["I'm Wearing an Amulet proc"] = {
261819,
},
["I'm Wearing an Amulet Aura"] = {
261820,
},
["Saber Slice"] = {
261827,
277399,
},
["Strong Guard"] = {
261828,
},
["Green Orb State"] = {
261831,
},
["Falcon's Grace"] = {
261834,
},
["Give Whistle"] = {
261837,
},
["Winston Injured"] = {
261839,
},
["Charged Strike"] = {
359203,
},
["Scouting Complete"] = {
261844,
},
["Queen Bee Dead"] = {
261847,
},
["Barricades Destroyed"] = {
261849,
},
["Mail Sorting Credit Mythic"] = {
261855,
},
["Windcalling"] = {
261858,
},
["Song of Fate"] = {
261859,
},
["Carving Blow"] = {
261861,
},
["AI Cast - Summon Hungry Pterrordax Vehicle - Outside City"] = {
261862,
},
["AI Cast - Summon Hungry Pterrordax Vehicle - Inside City"] = {
261863,
},
["Raging Rush"] = {
261867,
},
["Give Small Donation"] = {
261869,
},
["Give Medium Donation"] = {
261870,
},
["Give Large Donation"] = {
261871,
},
["Throw Trap"] = {
261874,
261878,
276006,
287210,
},
["AI Cast - Small Donation"] = {
261875,
},
["AI Cast - Medium Donation"] = {
261876,
},
["AI Cast - Large Donation"] = {
261877,
},
["Steel Jaw Trap"] = {
261882,
},
["Cage Open Credit"] = {
261885,
},
["Gently Squeezing"] = {
261890,
261891,
},
["Abrasion"] = {
261894,
},
["Encased in Honey"] = {
261895,
},
["Faking Injury"] = {
261896,
},
["Shatter Honey"] = {
261898,
},
["Voodoo Aggression Formula"] = {
261899,
},
["Key Obtained Credit"] = {
261903,
},
["Reinforce Carapace"] = {
261904,
},
["Cosmetic - Crawg Sleep"] = {
261905,
},
["Bestial Claws"] = {
261907,
261924,
},
["Create Honey Slime Vial"] = {
261908,
},
["Cutting Slash"] = {
261910,
},
["Azeroth Scaling Aura"] = {
261912,
},
["Sharp Reflexes"] = {
261917,
},
["Cosmetic - Stage Fire"] = {
261918,
},
["Cosmetic - Stage Spotlight"] = {
261923,
},
["Summon Huiteco"] = {
261930,
261937,
},
["Clear Huiteco"] = {
261931,
},
["Cancel Huiteco Aura"] = {
261933,
},
["Jump Charge Point"] = {
261940,
272747,
},
["Rotten Meat"] = {
261942,
261945,
384953,
384961,
},
["Cosmetic - SitGround - Lower Body Anim Kit - Breakable"] = {
261943,
},
["Credit - Ballaster Rescued"] = {
261946,
},
["Fist of the White Tiger"] = {
261947,
261977,
261978,
},
["Silithid Charge"] = {
261949,
261950,
261958,
},
["Scoop up Spitzy"] = {
261952,
},
["Brutal Whirlwind"] = {
261962,
},
["Cosmetic - In Love Heart State (No Sound)"] = {
261964,
},
["Cosmetic - ArtBowLoop - Full Body No Head Anim Kit - Breakable"] = {
261965,
},
["Cosmetic - SitMed and Laugh Breakable"] = {
261969,
},
["Cosmetic - Sit and Laugh Breakable Effect"] = {
261970,
},
["Give Gear"] = {
261972,
},
["Wild Swipes"] = {
261973,
},
["Jagged Mandible"] = {
261976,
264209,
264210,
},
["Spitzy"] = {
1224434,
},
["Ferocity of the Pack"] = {
261983,
},
["Blacksmith Working"] = {
261985,
},
["Ping Elsie"] = {
261987,
},
["The Beauty of Marketing Fail Conversation"] = {
261990,
},
["Player Advert"] = {
261992,
},
["Silithus Airships Quest Invisibility 27"] = {
261999,
},
["Cunning of the Pack"] = {
262001,
},
["Cancel Soothe"] = {
262005,
},
["Full of Harpoons"] = {
262008,
},
["Summon Hostile Citizen"] = {
262010,
},
["Boots Obtained Credit"] = {
262012,
},
["Gauntlet Obtained Credit"] = {
262013,
},
["Sword Obtained Credit"] = {
262015,
},
["Grease Gun"] = {
262019,
267980,
280455,
463777,
463780,
},
["Curiass Obtained Credit"] = {
262020,
},
["Hold Witchrend"] = {
262021,
},
["Out of Bounds - 02 - Summon Visual: You Were Warned"] = {
262033,
},
["Kaja'mite Withdrawl"] = {
262036,
},
["Despawn Taelia Clone"] = {
262039,
},
["8.0 Carry Hay"] = {
262042,
},
["Tectonic Readjustment"] = {
262047,
},
["Kick Catfish"] = {
262049,
},
["Event Delay"] = {
262050,
262051,
262052,
262053,
},
["Hand Cannon"] = {
262058,
},
["Freshwater Hermit Tracking Aura"] = {
262059,
},
["Caught a Fish"] = {
262060,
},
["Nightborne"] = {
262061,
},
["Highmountain Tauren"] = {
262063,
},
["Lightforged Draenei"] = {
262064,
},
["Locomotion via Ballistic Trajectory"] = {
262069,
262070,
},
["Nosebleed"] = {
262076,
},
["Placing Head"] = {
262077,
},
["Totem Link"] = {
262081,
},
["Uncharted Territory"] = {
262086,
262087,
262088,
262141,
284674,
292374,
292375,
},
["Leave POW-R Amp Platform"] = {
262091,
},
["Inhale Vapors"] = {
262092,
},
["Butcher Meat"] = {
262093,
262095,
},
["Essence of Storms"] = {
262103,
287111,
},
["Take Heart"] = {
262104,
},
["Ping Allies"] = {
262106,
},
["Death Realm Banish"] = {
262109,
262148,
},
["Mastery: Deep Wounds"] = {
262111,
},
["Calling the Storm"] = {
262113,
262116,
},
["Bee Seeing You Quest Complete"] = {
262118,
},
["Tied Together"] = {
262121,
},
["Cosmetic - Love Brutosaur"] = {
262124,
},
["Murloc Prod"] = {
262126,
},
["Ember Burst"] = {
262127,
},
["Crawg Growl"] = {
262129,
},
["Crawg Reposition 1"] = {
262130,
},
["Death Rattle"] = {
262131,
1299053,
1299080,
},
["Amaka Eaten"] = {
262132,
},
["Crawg Leap Boss"] = {
262133,
262134,
262135,
262137,
},
["Break Crawgs Free"] = {
262136,
},
["Ravenous Claws"] = {
262142,
262143,
1306333,
1306335,
1306338,
1306341,
1306342,
},
["Dreadnaught"] = {
262150,
315961,
315962,
},
["Exit Conversation"] = {
262160,
},
["See Other"] = {
262163,
},
["Summon Bloodswarmer"] = {
262167,
},
["No Mana Regen"] = {
262173,
1226737,
},
["Servitor Break"] = {
262175,
},
["Tophat"] = {
262182,
262273,
},
["Jani Cache 01 - Wrap Up 01"] = {
262193,
262961,
266145,
},
["Tenacity of the Pack"] = {
262197,
},
["Hammers - Forgemaster Zak'aal"] = {
262201,
},
["Amorous Very Large"] = {
262204,
},
["Interact Toggle"] = {
262209,
},
["Wrath of Rezan"] = {
262210,
},
["Blood Summons"] = {
262212,
262214,
262215,
},
["Crushing Tendrils"] = {
262216,
},
["Remove"] = {
262217,
262218,
276923,
449262,
1237887,
},
["Blood Command"] = {
262219,
},
["Talanji Phase Toggle"] = {
262223,
262224,
},
["Mindsteal Curse"] = {
262229,
},
["Under Assault"] = {
262230,
274901,
282669,
288752,
},
["War Machine"] = {
262231,
262232,
},
["Blinded by the Light"] = {
1230926,
},
["Thrashing Terror"] = {
262255,
262256,
},
["Cooked Meat"] = {
262257,
},
["Honey Elemenetal"] = {
262261,
},
["Volatile Blood"] = {
1225044,
1225046,
1226528,
},
["Cosmetic - Cowering with Seagull on Head"] = {
262264,
262267,
},
["Alleria Creates Rift"] = {
262272,
},
["Terrible Thrash"] = {
262274,
262277,
},
["What I Think of You"] = {
262275,
},
["Tidal Vitality"] = {
262276,
},
["Hexed"] = {
264840,
272229,
},
["Stromgarde Mortar"] = {
275761,
},
["Shockwave Stomp"] = {
262288,
},
["Chimaera Energy Controller"] = {
262293,
},
["Credit: First Statue"] = {
262294,
},
["Credit: Second Statue"] = {
262295,
},
["Credit: Third Statue"] = {
262296,
},
["Pack Crawg"] = {
262297,
},
["Cosmetic - Alpha State 75% (Allow While Dead)"] = {
262298,
},
["Credit: First Statue Totem"] = {
262299,
},
["Credit: Second Statue Totem"] = {
262300,
},
["Credit: Third Statue Totem"] = {
262301,
},
["Cosmetic - Explode, then Burn (Small)"] = {
262302,
},
["Credit - Flask of Viscous Mojo"] = {
262306,
},
["Malodorous Miasma"] = {
274409,
},
["Putrid Paroxysm"] = {
274417,
},
["Push Skyraptor Feather"] = {
262320,
},
["Push Deer Hide"] = {
262321,
},
["Ritual  Fetish Credit One"] = {
262322,
},
["Ritual  Fetish Credit Two"] = {
262323,
},
["Ritual  Fetish Credit Three"] = {
262325,
},
["Talanji Credit"] = {
262328,
},
["The Storm Fades"] = {
262329,
},
["Baine's Helm"] = {
262331,
},
["Trespass"] = {
262334,
},
["Final Question - Hammering Out Information"] = {
262344,
},
["Static Pulse"] = {
434604,
434611,
434612,
},
["Corrupting Totem"] = {
262351,
},
["Skydive Blackout Area Trigger Marker"] = {
262358,
},
["No Falling Damage"] = {
262359,
284310,
},
["Enticing Essence"] = {
262364,
},
["Search for Ripe Pods"] = {
262368,
},
["Consume Corruption"] = {
262370,
},
["Mine Detection - Fixating"] = {
262372,
275097,
},
["Summon Pillar Fragments"] = {
262373,
},
["Pillar Fragment Missile"] = {
262374,
},
["Ride Demolisher"] = {
265117,
},
["Fetid Frenzy"] = {
262378,
},
["Mine Detection - Emerge"] = {
262380,
463696,
},
["Despawn Fragments"] = {
262381,
},
["Deploy Crawler Mine"] = {
262382,
262383,
262384,
},
["Grotesque Feast"] = {
262390,
262393,
262411,
},
["Shadow Channelling V2"] = {
262394,
275020,
286727,
},
["Give Ashton Potion Credit"] = {
262403,
},
["Thumper Thump - Small Add"] = {
262415,
},
["Cosmetic - Spellcast (With Target)"] = {
262427,
},
["Cosmetic - MountSpecial (With Target)"] = {
262428,
1299097,
},
["Mead Beam"] = {
262429,
267465,
},
["Jump Jet"] = {
262436,
},
["Language Shalassian"] = {
262439,
},
["Hop on Zandalari Boat Service"] = {
262441,
},
["The Postmaster's Office"] = {
262442,
},
["Thumper Thump"] = {
262444,
},
["Carrying Stink Bombs"] = {
262445,
},
["Voodoo Cauldron"] = {
262446,
},
["Voodoo Cauldron Kill Credit"] = {
262447,
},
["Targeting Circle"] = {
262448,
},
["Despawn Rastakhan"] = {
262450,
262598,
},
["Rastakhan Area Trigger"] = {
262451,
262599,
},
["Language Thalassian Alliance"] = {
262454,
},
["Thumper Thump - Despawn Bunny"] = {
262455,
},
["Dead"] = {
262458,
265629,
405307,
408284,
415697,
440307,
456679,
},
["Big Hunter Mon Wrap Up"] = {
262459,
262460,
},
["Rastakhan Vis Aura"] = {
262461,
},
["Cancel Rastakhan Vis Aura"] = {
262462,
},
["Bug Zapper"] = {
262465,
},
["Roughrider Portable Bunker"] = {
262578,
262585,
},
["Summon Small Worm"] = {
262468,
},
["Worm Spawn"] = {
262474,
262475,
},
["Calling... Dreadpearl"] = {
262476,
278239,
},
["Calling... The Mugambala"] = {
262477,
278394,
},
["Bunny Dust Cosmetic"] = {
262478,
},
["Validate Dreadpearl"] = {
262479,
},
["Validate Rastari"] = {
262480,
},
["Exit Rastari"] = {
262481,
},
["Exit Dreadpearl"] = {
262482,
},
["Jarkadiax's Gaze"] = {
262492,
},
["Cosmetic - Stink Bomb 30 sec (RMV)"] = {
262495,
},
["Sur'jan's Sacred Armor"] = {
262496,
},
["Cacophonous Roar"] = {
262503,
335250,
382954,
},
["Azerite Captured - Alliance Cosmetic FX"] = {
262508,
},
["Azerite Heartseeker"] = {
262510,
262513,
262515,
262516,
281534,
},
["Azerite Captured - Horde Cosmetic FX"] = {
262512,
},
["Experienced Lookout"] = {
262518,
},
["Ping Slum Dweller"] = {
262520,
},
["Automatic Explosive Ejector"] = {
262523,
},
["Summon Slum Dweller"] = {
262527,
},
["[NOT USED] AI Cast - Summon Gonk Vehicle - In Lair of Gonk"] = {
262528,
},
["[NOT USED] Accompany Gonk"] = {
262529,
262842,
},
["Launch Falcon"] = {
262530,
262553,
263339,
263340,
263355,
},
["Hold Falcon"] = {
262531,
262532,
262626,
263337,
263342,
},
["Summon Falcon"] = {
262550,
313620,
},
["Summon Rastakhan"] = {
262555,
274243,
279795,
279796,
279808,
},
["Purge Corruption"] = {
269373,
},
["Taunting Stance"] = {
262560,
},
["Gral Departs"] = {
262562,
},
["Bubble Hover"] = {
262566,
},
["Troll Merchant's Hat"] = {
262567,
262583,
},
["Deadliest Cache: Summon Hook"] = {
262570,
262651,
262704,
278520,
},
["Summon Bailey"] = {
262572,
},
["Cancel Rope"] = {
262576,
453125,
},
["Toss Rabbit"] = {
262579,
262584,
262586,
},
["Duel Start!"] = {
262581,
262754,
},
["Leave Roughrider Portable Bunker"] = {
262587,
},
["Bite Caravan Brutosaur"] = {
262592,
},
["Hanging Hare"] = {
262595,
},
["Ping Units 03"] = {
262596,
},
["Sundered Armor"] = {
262600,
},
["Holding the Upper Spar"] = {
262602,
},
["Cancel Duel Aura"] = {
262603,
},
["Weighted Net"] = {
262610,
276096,
358642,
},
["Oil Bomb"] = {
262611,
},
["Maintain Summon: Mankrik"] = {
262620,
},
["Cancel Summon: Mankrik"] = {
262623,
},
["Elemental Spirits"] = {
262624,
262629,
262717,
},
["Silithus Epilogue Alliance"] = {
262638,
},
["Silithus Epilogue Horde"] = {
262640,
},
["Dump Off Passenger"] = {
262643,
},
["Initial Duel Set Up"] = {
262645,
},
["Steal Merchant's Hat"] = {
262646,
},
["Bubble Visual"] = {
262650,
},
["Deadliest Cache: Desummon Hook"] = {
262654,
},
["The Great Hat Robbery Wrap Up"] = {
262659,
262660,
},
["Summon Hank"] = {
262662,
262864,
},
["Pushed Back"] = {
262664,
262726,
},
["Bellow"] = {
262668,
274299,
316853,
466716,
},
["Keelhaul"] = {
262673,
262674,
262678,
278540,
},
["Reckless Blow"] = {
262684,
},
["Grand Finale"] = {
262695,
262853,
},
["IGC - Suppress Transform Test"] = {
262698,
},
["Hank is Near"] = {
262705,
},
["Barrel is Near"] = {
262706,
},
["Dizzy's Decoy Disengage"] = {
262707,
},
["Deadliest Cache: Summon Line"] = {
262709,
262710,
278521,
},
["[NOT USED] Summon Gonk"] = {
262711,
},
["Go Fishin' Credit"] = {
262712,
},
["Ormhun Captured - Cosmetic Aura"] = {
262715,
},
["Summon Child of Gonk 1"] = {
262716,
},
["Summon Child of Gonk 2"] = {
262718,
},
["Tenebrous Onslaught"] = {
277468,
},
["Ping Duelist"] = {
262720,
},
["Anvil Captured - Cosmetic Aura"] = {
262721,
},
["Deadliest Cache: Desummon Line"] = {
262724,
275262,
},
["Remembering"] = {
262729,
262730,
283185,
283803,
},
["Detect Quilboar"] = {
262731,
},
["Kill Credit: Vajera the Huntress"] = {
262734,
},
["Cosmetic - Sleep - Lower Body Anim Kit - Breakable"] = {
262738,
},
["Repair Demolisher"] = {
262740,
262747,
},
["[NOT USED] Summon Blessed Hatchling 1"] = {
262741,
},
["[NOT USED] Summon Blessed Hatchling 2"] = {
262742,
},
["[NOT USED] Summon Blessed Hatchling 3"] = {
262743,
},
["Kill Credit: Place Egg"] = {
262745,
262795,
},
["[NOT USED] Raptors Defend Zajera"] = {
262746,
},
["Plucking"] = {
262751,
},
["Big Wrench"] = {
262753,
262781,
285196,
285197,
},
["Generic - Heart over Head Cast"] = {
262755,
},
["No Experience"] = {
262759,
292242,
},
["Miner's Cap"] = {
262763,
},
["Screeching Pterrordax"] = {
262764,
},
["Cancel Aura - Pterrordax Hatchling"] = {
262765,
262821,
},
["Pick Up"] = {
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
346732,
365920,
365938,
365945,
439016,
439017,
1231621,
1240806,
1241211,
1253756,
1286986,
1290975,
},
["Alert The Denizens"] = {
262768,
},
["Ping Hatchling"] = {
262770,
265947,
},
["Unbalanced!"] = {
262777,
},
["Final Seat Ping"] = {
262778,
},
["Equip Rifle"] = {
262784,
1220876,
},
["[NOT USED] Ping Gonk - Time To Rampage"] = {
262786,
},
["Mountain of Fish Created Credit"] = {
262787,
},
["Diving Helm"] = {
262788,
276114,
},
["Bubble Head"] = {
262790,
},
["Polymorphing"] = {
262793,
},
["Ormhun Chosen"] = {
262796,
},
["Gonk Buff + Vehicle Area Trigger"] = {
262797,
},
["Anvil Chosen"] = {
262798,
},
["Gonk Knockback"] = {
262805,
},
["Acolyte Mali"] = {
262806,
262807,
},
["Lonely: Return to Nest"] = {
262808,
},
["Summon Hareth"] = {
262812,
},
["Kill Credit: Invading Headhunter"] = {
262813,
},
["Summon Barry"] = {
262814,
},
["Summon Saraleigh"] = {
262815,
},
["Feed Dino"] = {
262816,
266016,
266089,
},
["Summon Fishfood"] = {
262817,
},
["Summon Guardsman"] = {
262825,
269454,
},
["Ping Guardsman"] = {
262826,
262830,
},
["Rain of Fish"] = {
262827,
262828,
},
["Ping Duelist for Finale"] = {
262829,
},
["Mankrik Witnesses Pooka"] = {
262831,
},
["The Great Hat Robbery Abandon"] = {
262832,
},
["Rescue Pa'ku"] = {
262834,
},
["Trigger Mankrik Travel"] = {
262836,
},
["[NOT USED] Ping Gonk - Boss is Dead"] = {
262843,
},
["General Trigger to Rain of Fish"] = {
262844,
},
["Order Whirlwind Movement"] = {
262857,
262873,
262874,
267072,
},
["Alliance Wins Point FX"] = {
311051,
},
["Horde Wins Point FX"] = {
311040,
},
["Hold Food and Drink"] = {
262862,
},
["Update Phases On Expire"] = {
262867,
},
["Colossus Spawn"] = {
262868,
262870,
},
["Papercut"] = {
262875,
},
["Kill Credit Delay"] = {
262877,
262882,
387268,
},
["Cast the Line"] = {
262883,
275733,
275735,
},
["Fiendish Hide"] = {
262885,
},
["Seal the Deal"] = {
262887,
262909,
275235,
},
["Anvil Chosen - Quest Complete"] = {
262891,
},
["Anvil Chosen - Clear Quest"] = {
262893,
},
["Deadliest Cache: Summon Sinker"] = {
262895,
262914,
278522,
},
["Ready to Jump"] = {
262896,
},
["Mph"] = {
262897,
262913,
},
["Deadliest Cache: Desummon Sinker"] = {
262899,
275603,
278774,
281336,
},
["Mph Mph"] = {
262900,
262901,
},
["Ping Bee Farm Guardian on Death"] = {
262915,
},
["Jani Cache 04 - Wrap Up 01"] = {
262922,
},
["Ping Ancel on Farm Discovery"] = {
262927,
},
["Carry Rocks"] = {
262928,
263662,
267664,
1229416,
},
["Jani Cache 05 - Wrap Up 01"] = {
262936,
},
["Toxic Pounce"] = {
262938,
262939,
},
["Thump"] = {
262944,
},
["Touch"] = {
262948,
},
["Phase Shift - Shrine of Shadra - Clean Up"] = {
262949,
},
["Yazma Stage"] = {
262950,
},
["Cosmetic - Explosive Timer"] = {
262967,
},
["Cosmetic - Dynamite Fuse"] = {
262969,
},
["Jani Cache 02 - Wrap Up 01"] = {
262975,
266170,
},
["Blood Barrier"] = {
262980,
269281,
322766,
323482,
},
["Jani Cache 03 - Wrap Up 01"] = {
262982,
266199,
},
["Conjure Lightning"] = {
309727,
},
["Cosmetic - Grilling"] = {
262988,
},
["Azerite-Infused Dynamite"] = {
263796,
},
["Burning Torch"] = {
262991,
262992,
},
["Page Whirlwind"] = {
262994,
},
["Animated Spellbook - Totem - Aura"] = {
262996,
},
["Gift from Below"] = {
262997,
},
["Ping Ancel on Gluttonous Slime"] = {
263001,
},
["Classic Blacksmithing"] = {
263004,
},
["Outland Blacksmithing"] = {
263005,
264436,
264437,
},
["Northrend Blacksmithing"] = {
263006,
264438,
264439,
},
["Cataclysm Blacksmithing"] = {
263007,
264440,
264441,
},
["Pandaria Blacksmithing"] = {
263008,
264442,
264443,
},
["Legion Blacksmithing"] = {
263010,
264446,
264447,
},
["Listen to Ashton Credit"] = {
263011,
},
["Tell Baby Torga to Despawn (DNT)"] = {
263012,
},
["Holding Baby Torga (DNT)"] = {
263013,
289936,
},
["Carrying Coin"] = {
263014,
},
["Training Dummy - Darkspear Troll Mask 01"] = {
263015,
},
["Training Dummy - Darkspear Troll Mask 02"] = {
263016,
},
["Training Dummy - Darkspear Troll Mask 03"] = {
263017,
},
["Prison Ingenuity"] = {
263022,
},
["Animated Spellbook - Whirlwind - Area Trigger"] = {
263023,
},
["Remove Carrying Coin"] = {
263024,
},
["Taking the Loa Road Wrap Up"] = {
263025,
263026,
},
["Sarah Buff Test"] = {
263028,
},
["Conversation: First Dirt Pile Removed"] = {
263034,
268806,
},
["Cosmetic - MountSpecial (With AOE Target)"] = {
263035,
},
["Whistlebloom Hive Breaks"] = {
263036,
},
["Feed Bloodlasher"] = {
263042,
},
["Remove Stink Bombs"] = {
263050,
},
["Void Summon (DNT)"] = {
263051,
},
["Void Dissolve Out W/ Special Script to make invis (DNT)"] = {
263054,
},
["Cosmetic - Plant in Mouth"] = {
263057,
},
["Cosmetic Teleport"] = {
263071,
263072,
},
["Void Pull (DNT)"] = {
263075,
},
["Carry Shield"] = {
263076,
},
["Mind Slave"] = {
263077,
},
["Cosmetic Spirit Channel"] = {
263078,
263079,
263081,
263121,
},
["Cosmetic Boss Channel"] = {
263082,
},
["Channel Fire Beam"] = {
263084,
},
["Alchemical Experimentation"] = {
263086,
264309,
},
["Carrying Boot"] = {
263090,
},
["Bootless"] = {
263097,
},
["Create Scene"] = {
263099,
263101,
344604,
344826,
344940,
345167,
345177,
},
["Steal Nesingwary's Boots"] = {
263104,
},
["Grimoire of the Other Side"] = {
263111,
},
["Carry Scrolls"] = {
263118,
310753,
328845,
},
["Cosmetic - Unarmed Drumming - Breakable"] = {
263119,
},
["Hunter Spear"] = {
263120,
},
["Sandfury Spear Throw"] = {
263122,
},
["Call Tentacle"] = {
263123,
263124,
},
["Surging Darkness"] = {
268916,
297822,
297875,
},
["[NOT USED] Summon Rhan'ka"] = {
263130,
},
["Hezrel's mount ride (DNT)"] = {
263133,
267567,
},
["Mastery: Spirit Bond"] = {
263135,
459722,
459726,
},
["Giant Banana (Right Hand)"] = {
263136,
},
["Zulsan's Skull (Head)"] = {
263137,
},
["Hezrel Slam Onto Ground (DNT)"] = {
263147,
},
["Release Fettered Spirit"] = {
263158,
},
["Big Hunter Mon Abandon"] = {
263175,
},
["Carry Stone"] = {
263184,
263203,
282906,
298319,
409788,
},
["Enter Briarback Kraul Credit"] = {
263192,
},
["Entangled"] = {
263196,
265277,
412051,
463278,
1237380,
1247202,
1252101,
1259356,
1303827,
},
["Mining Flurry"] = {
263199,
263211,
},
["Rock Lance"] = {
1215943,
},
["Spiritual Awakening"] = {
263204,
392051,
392066,
1270375,
},
["Denied Entry"] = {
263205,
},
["[NOT USED] Ping Rhan'ka Guardian"] = {
263210,
263273,
},
["Ride Goblin Pummeler (DNT)"] = {
263213,
},
["Order Blast"] = {
263214,
264648,
},
["Cursed Coin Prison"] = {
263219,
},
["Mark of the Blood God"] = {
263224,
},
["Putrid Blood"] = {
269303,
300965,
},
["Sandstinger Hive Breaks"] = {
263232,
},
["Push Keepsake"] = {
263251,
},
["The Stormwind Extraction Scenario Launch"] = {
263252,
342623,
},
["Hunker Down"] = {
263272,
1235022,
},
["Drust King's Shadow kill credit"] = {
263279,
},
["Cosmetic - Cower Breakable"] = {
263280,
},
["Borrowing"] = {
263282,
},
["Phoenix Burst"] = {
263285,
},
["Hold Palm Frond"] = {
263286,
},
["Spirit Released"] = {
263291,
},
["Summon Wicker Beast"] = {
263293,
263294,
263299,
},
["Order Blast (DNT)"] = {
263301,
263306,
264650,
284391,
288100,
289154,
289158,
338000,
},
["Leave A.M.O.D"] = {
263302,
},
["Leave Mech"] = {
263303,
264649,
264744,
},
["Conversation: Desert History"] = {
263305,
},
["Credit - Cage Opened"] = {
263308,
},
["Send Event - Rhan'ka Jump Out of Hiding"] = {
263311,
},
["Ride Eagle"] = {
263312,
273183,
1258004,
},
["Tell South Forest Questgivers to Move"] = {
263322,
},
["Honey Shattered"] = {
263324,
},
["Conversation: Temple Spotted"] = {
263327,
},
["Free Sam Robinson"] = {
263329,
},
["Tethered"] = {
263330,
333229,
337114,
337727,
347929,
347930,
1312429,
1312464,
1312486,
1312488,
},
["Summon Fettered Deluge"] = {
263331,
},
["Death Realm Phase In"] = {
263332,
263802,
},
["Alarm Bot Location Ping location"] = {
263348,
},
["Witch Curse"] = {
263352,
},
["Firing..."] = {
263353,
},
["Signal the Cannons"] = {
263356,
},
["Circle of Elements"] = {
263357,
275109,
},
["Heat Visual"] = {
263359,
},
["General Trigger 3 to Current Target"] = {
263363,
},
["General Trigger 6 to Current Target"] = {
263364,
},
["Send Event - Spawn Spirits"] = {
263366,
},
["Ghastly Regurgitation"] = {
263380,
263384,
},
["Resource"] = {
263369,
1284946,
},
["Taking a Break"] = {
263370,
},
["Power Matrix"] = {
263418,
274174,
274559,
274566,
},
["Deposit Power Matrix"] = {
263373,
},
["Breakable Standing Scrubbing 01"] = {
263379,
},
["Alarmbot Alarm Pulse"] = {
263381,
266996,
},
["Kill Credit: Padlock"] = {
263382,
},
["Teleport: Stockades"] = {
263386,
269934,
},
["Arc Dash"] = {
263389,
263391,
263424,
263425,
263432,
263751,
274322,
274342,
},
["Water Channel"] = {
263390,
269328,
269330,
269346,
269386,
271314,
277994,
299063,
},
["Kill Credit: Gate"] = {
263392,
},
["Horn Throw"] = {
263398,
},
["Read More"] = {
263400,
},
["Credit - Cannon Fired"] = {
263402,
},
["Standby"] = {
263404,
},
["Gelatinous Cocoon - Deprecated"] = {
263407,
},
["Cosmetic - Hold Mug Kul Tiras Tankard"] = {
263410,
369877,
},
["Tan Stone"] = {
263411,
},
["Locust Swarm Player Counter"] = {
263422,
},
["Lock Jaw"] = {
263423,
},
["Generate Locusts"] = {
263428,
263430,
263431,
},
["Cosmetic - Drink Bamboo Mug"] = {
263434,
},
["Imperfect Physiology"] = {
273214,
},
["Cosmetic - Eat Sethrak Kebab (Worm)"] = {
263438,
},
["Burning Up"] = {
263439,
},
["Electric Core"] = {
263445,
},
["Cosmetic - WAHang01 Breakable - With Dead"] = {
263460,
},
["Quest Spell"] = {
263465,
},
["Grant Wrex Found Credit"] = {
263466,
},
["Sacrificed Soul"] = {
263469,
},
["Summon Wrex"] = {
263470,
},
["Water Shield (DNT)"] = {
263479,
},
["Summon Creature"] = {
263480,
263486,
},
["Reorigination Blast"] = {
263482,
263504,
267761,
269439,
},
["Summon Critter (Rabbit)"] = {
263488,
},
["Summon Monster (Honey Slime)"] = {
263490,
},
["Mod Scale -60%"] = {
263498,
},
["Activate Conduit"] = {
263499,
},
["Shadowell Visual"] = {
263500,
},
["Collect Intelligence"] = {
263505,
},
["Wavebending"] = {
263509,
},
["6FX Small Fire Purple (Base)"] = {
263515,
},
["Screen Shake + Knockdown"] = {
263516,
},
["Kill Credit + Update Interactions"] = {
263517,
},
["Rocket Impact"] = {
263519,
263520,
263521,
},
["Sewer Pipe Interact"] = {
263522,
263523,
263524,
},
["City of Gold"] = {
263525,
263526,
291619,
},
["Curve Ball (DNT)"] = {
263528,
},
["Curve Ball"] = {
263529,
},
["Bot AI Follow Advert"] = {
263532,
305743,
306160,
307245,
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
["Darting Charge"] = {
263533,
},
["Bolstering Current"] = {
263534,
263541,
269641,
269642,
},
["Soul Ward"] = {
263535,
364591,
1250096,
},
["Collect Ink"] = {
263543,
},
["Water Form"] = {
263545,
},
["Direhorn Training Course Bystanders"] = {
263547,
},
["Collect Ink Grip"] = {
263548,
},
["Mod Scale -75%"] = {
263551,
},
["Jellyfish Despawn"] = {
263559,
},
["Swift Steed"] = {
263560,
},
["Can Be Pulled"] = {
263568,
},
["Unkillable"] = {
263570,
263572,
},
["Carry a Sign"] = {
263582,
},
["Grab Food"] = {
263584,
420252,
420315,
},
["Crushing Stampede"] = {
263588,
270823,
},
["Desperate Measures"] = {
263601,
},
["Mount Kodo"] = {
263606,
},
["Ambush!"] = {
263608,
322055,
322056,
322058,
322059,
332414,
332416,
332417,
1272296,
},
["Summon War Kodo"] = {
263609,
},
["Anim Override"] = {
263611,
263612,
342429,
360249,
360250,
376629,
},
["King's Prerogative"] = {
263613,
263615,
},
["Conversation: Raal v Loti"] = {
263614,
263625,
},
["Mad Wolf"] = {
263616,
263618,
263620,
},
["Restoring Skycaller Gem"] = {
267376,
},
["Ashes of Theramore"] = {
263623,
},
["Mask Death"] = {
263624,
},
["Icy Glare"] = {
263626,
},
["Update Phase Shift and Zone Aura"] = {
263631,
344473,
},
["Excavating"] = {
263632,
267499,
267500,
291447,
315350,
403456,
408911,
411817,
413411,
413542,
421122,
421310,
432613,
432620,
457514,
457517,
457518,
457695,
457705,
457709,
457716,
457738,
457739,
457744,
457745,
457746,
457747,
457748,
457749,
457750,
457751,
457752,
457753,
457802,
464613,
464631,
467704,
},
["Drop Food"] = {
263634,
},
["Clothesline"] = {
263635,
263636,
263637,
},
["General Defensive Passive - Cloth"] = {
263643,
281832,
288257,
290092,
451472,
456228,
},
["General Defensive Passive - Plate"] = {
263644,
281825,
288261,
290476,
290533,
413766,
463152,
1223210,
1226381,
},
["Clear Rotten Food"] = {
263645,
},
["Roiling Blood"] = {
263688,
265385,
},
["Kill Credit: Gem Collected"] = {
263663,
},
["Witch's Boon: Excellence"] = {
263664,
264815,
},
["Create Totem + Kill Credit"] = {
263666,
},
["Ventilator"] = {
263673,
},
["Sulthis Tablet #1"] = {
263674,
},
["Nutrients"] = {
263675,
},
["Sulthis Tablet #2"] = {
263676,
},
["Sulthis Tablet #3"] = {
263677,
},
["Sulthis Tablet #4"] = {
263678,
},
["Sulthis' Tablet"] = {
263680,
},
["Herbal Remedy"] = {
263681,
},
["Clear Quests"] = {
263683,
284187,
311763,
323458,
},
["Banana Launch Pattern Alpha"] = {
263684,
},
["Choking Poison"] = {
263685,
},
["Wasting Disease"] = {
263690,
},
["Gorilla Science"] = {
263696,
263699,
263702,
},
["Create Whistle + Kill Credit"] = {
263697,
},
["Witch's Boon: Fortitude"] = {
263708,
264811,
},
["Leave Canals"] = {
263709,
},
["Cancel Scroll of Fate"] = {
263710,
},
["Witch's Curse: Inebriation"] = {
263721,
264812,
},
["Summon Enraged Water Elemental (DNT)"] = {
263730,
},
["Summon Tortollan Monster  (DNT)"] = {
263733,
},
["Poke Tortollan Summoner (DNT)"] = {
263734,
},
["Smoke Plume"] = {
263744,
},
["Cancel Check if all quests are accepted (DNT)"] = {
263747,
263749,
},
["Spawn Missile"] = {
263748,
263755,
311348,
311349,
},
["Talanji's Barrier"] = {
263750,
},
["Summon Master Ashton"] = {
263760,
},
["Summon Apprentice Marten Webb"] = {
263767,
},
["Rotating Ring"] = {
263769,
},
["Ring Head"] = {
263770,
},
["Holding Crate"] = {
263771,
299356,
407149,
},
["Intimidating Presence"] = {
263781,
288642,
288644,
288653,
288654,
},
["AI Cast - Sethrak Cannon"] = {
263782,
},
["General Defensive Passive - Mail"] = {
263784,
281829,
284216,
290393,
295529,
456227,
},
["Ominous Roar"] = {
263789,
},
["Ancestral Reach"] = {
263790,
382732,
},
["Lightningburn"] = {
263792,
},
["Honey Bear Vignette Chest Credit"] = {
263793,
},
["Storm's Eye"] = {
263795,
387620,
},
["Control Demolisher Kill Credit"] = {
263798,
},
["Bloodfeast"] = {
263801,
},
["Create Dart + Kill Credit"] = {
263810,
264406,
},
["Medicinal Poultice"] = {
263811,
},
["Arrowstorm"] = {
263814,
},
["Durability Loss Reduction"] = {
263815,
},
["Noodle No More"] = {
263816,
},
["Vigorous Wings"] = {
263818,
},
["Summon War Trike"] = {
263820,
},
["Incapacitated"] = {
263822,
329508,
465696,
1225131,
},
["AI Cast - Sethrak Banner (DNT)"] = {
263825,
},
["Burn War Banner"] = {
263827,
},
["Dorp - Visual Passive"] = {
263828,
},
["Azerite  Beam Channel"] = {
263830,
},
["Witch's Boon: Rage"] = {
263831,
264814,
},
["Witch's Boon: Extra Pep"] = {
263833,
264813,
},
["Deathspeaker Spawn"] = {
263835,
},
["Furious Bite"] = {
263840,
303183,
},
["Credit - Journal Read"] = {
263842,
263849,
},
["General Defensive Passive - Leather"] = {
263843,
281831,
288254,
288259,
288260,
290270,
456226,
},
["Wicker Servitor Ground Trap"] = {
263844,
},
["AI Cast - Sethrak Supplies (DNT)"] = {
263847,
},
["Toxic Sting"] = {
263858,
},
["Scale Shield"] = {
263865,
},
["Obsidian Skin"] = {
263867,
315198,
},
["Bristle"] = {
263869,
},
["AI Cast - Krolusk Feed"] = {
263875,
},
["Collecting NOT USED"] = {
263876,
},
["Dragon's Guile"] = {
263887,
},
["Frenzied Thrash"] = {
263889,
263893,
},
["Holding Down"] = {
272896,
272897,
},
["Jagged Scratch"] = {
263899,
},
["Serpent's Swiftness"] = {
263904,
},
["Terror of the Kraul"] = {
263906,
},
["Cosmetic - ChannelCastDirected Breakable"] = {
263907,
},
["Kill Credit - Writings"] = {
263913,
},
["Feather Flurry"] = {
263916,
},
["Gruff"] = {
263920,
263921,
},
["Wicker Servitor Standby  Trap"] = {
263923,
},
["Standing By"] = {
263924,
},
["Thick Fur"] = {
263926,
263934,
},
["Cursed Grip"] = {
263928,
},
["Barbed Roots"] = {
263930,
263931,
},
["Send Event: Stage Complete"] = {
263935,
263936,
},
["Silverback"] = {
263938,
263939,
},
["Living Waters"] = {
263944,
},
["Unstable Energies"] = {
263956,
},
["A Knot of Snakes"] = {
1290029,
1290030,
1290031,
},
["Warding Candles"] = {
263961,
264027,
},
["Resounding Protection"] = {
263962,
269279,
270568,
},
["Healing Zalu'To (DNT)"] = {
263967,
},
["Zalu'To Injured (DNT)"] = {
263969,
},
["Summon O'no"] = {
263973,
},
["Despawn O'no"] = {
263974,
},
["Latent Fire Power (DNT)"] = {
263976,
},
["Azerite Empowered"] = {
263978,
270813,
271993,
298725,
298732,
},
["Coalescence"] = {
263980,
450529,
469101,
1257987,
},
["Venom Wave"] = {
263985,
263986,
1287330,
1298376,
1298377,
1298378,
1298379,
1300451,
1300452,
1300453,
1300457,
1300458,
1300459,
1309406,
1315241,
},
["Elemental Whirl"] = {
270667,
},
["Heed My Call"] = {
271681,
443444,
},
["Summoning Her Wrath"] = {
263990,
},
["Theoretical Mathematics"] = {
263991,
},
["Relocate"] = {
263992,
263997,
264298,
264300,
347427,
353219,
354263,
354264,
367351,
417952,
417954,
418021,
418022,
1252702,
},
["Credit - East Gate Opened"] = {
263993,
},
["Credit - South Gate Opened"] = {
263994,
},
["Credit - West Gate Opened"] = {
263995,
},
["Busy"] = {
263998,
273302,
286945,
286975,
},
["Creeping Death"] = {
264000,
},
["Cosmetic - UseStanding (Sethrak Crystal) Breakable"] = {
264005,
},
["Zandalar Finale Scenario Launch"] = {
264009,
},
["Skeleton Freeze State"] = {
264011,
264097,
},
["Waterfall"] = {
264014,
403529,
},
["Coursing Torrent"] = {
264016,
},
["Apply Boots"] = {
264018,
},
["Ride Raptor"] = {
264019,
267373,
285742,
285743,
286011,
286012,
286020,
286025,
286138,
286139,
286580,
286588,
286971,
},
["Summon Zul'Ajin (DNT)"] = {
264020,
264021,
264231,
},
["Niuzao's Fortitude"] = {
264022,
264023,
},
["Maintain Summon - O'no"] = {
264030,
},
["Crawling Swarm"] = {
264032,
},
["Ride Winston"] = {
264036,
},
["Reverse Cast Ride Winston"] = {
264037,
},
["Shadowy Decoy Disengage"] = {
264045,
},
["Check"] = {
264048,
304378,
326953,
327044,
327861,
355690,
383378,
444765,
444766,
1262934,
1262938,
},
["Dismiss Magma Elemental"] = {
264051,
},
["AI Cast - Spy on Korthek"] = {
264054,
},
["8.0 PH Reputation - Nazmir"] = {
264060,
},
["8.0 PH Reputation - Zuldazar - FIX FACTION"] = {
264061,
},
["8.0 PH Reputation - Vol'dun"] = {
264062,
},
["8.0 PH Reputation - Tiragarde"] = {
264063,
},
["Grant Clue Credit"] = {
264065,
},
["8.0 PH Reputation - Drustvar"] = {
264066,
},
["King Freeze State"] = {
264068,
},
["8.0 PH Reputation - Stormsong"] = {
264069,
},
["Axe Frenzy"] = {
264070,
264074,
264075,
},
["8.0 PH Reputation - Tortollan"] = {
264072,
},
["8.0 PH Reputation - Magni"] = {
264073,
},
["8.0 PH Reputation - War Effort - Horde"] = {
264076,
},
["8.0 PH Reputation - War Effort - Alliance"] = {
264077,
},
["Cosmetic - Thorn State"] = {
264079,
},
["Mysterious Scroll"] = {
264081,
},
["Horn Slash"] = {
264084,
},
["Raise Hell"] = {
264090,
264275,
},
["Kill Credit: Korthek Meeting"] = {
264093,
},
["Weapon Specialist"] = {
264096,
},
["Powerful  Headbutt"] = {
264098,
},
["Wave of Fire"] = {
264099,
264282,
},
["Speed + Transform"] = {
264100,
},
["Surging Rush"] = {
264102,
274260,
274261,
313169,
462234,
462235,
462236,
462237,
},
["Fire Empowered Fetish"] = {
264107,
264142,
},
["Darkened Blade"] = {
264110,
},
["Flames of the Forefathers"] = {
264113,
},
["Summon Vilefiend"] = {
474408,
},
["Electropotence"] = {
264121,
},
["I'm a Cobra"] = {
264124,
},
["Enthrall"] = {
264127,
264204,
},
["Event - First Witch"] = {
264128,
},
["Kill Witch"] = {
264132,
264133,
},
["Event - Second Witch"] = {
264134,
},
["Arc"] = {
264135,
264138,
264151,
267792,
},
["Event - Third Witch"] = {
264136,
},
["In Combat With Players"] = {
264139,
},
["Direhorn Defeated"] = {
264143,
264157,
},
["Abyssal Binding"] = {
264147,
264148,
},
["_JKL - Scaling Damage Test"] = {
264154,
},
["(TEST) Legion Engineering"] = {
264160,
264161,
},
["Dinomancy: Direhorn"] = {
264164,
},
["Despawn Personal Clones"] = {
264165,
},
["Burnt (DNT)"] = {
264167,
},
["Undead  Transform (DNT)"] = {
264168,
},
["Courtyard Scene"] = {
264169,
264171,
},
["Burned Soul"] = {
264170,
},
["Fatal Witchbolt"] = {
264174,
},
["Summon Jin'Tiki  (DNT)"] = {
264175,
},
["Summon Zalu'To (DNT)"] = {
264176,
264228,
},
["Summon Jin'Tiki (DNT)"] = {
264179,
264229,
},
["Summon Zalu'To  (DNT)"] = {
264180,
},
["Out of Juice"] = {
264181,
},
["(TEST) Pandaria Engineering"] = {
264190,
264191,
},
["Ride Raptor (DNT)"] = {
264193,
},
["Rotting Jaws"] = {
264195,
},
["In The Rhythm"] = {
272733,
},
["Whirling Rebound"] = {
264199,
},
["Ping Lumberjack"] = {
264203,
},
["Zandalar Finale Ambient Scene"] = {
264207,
},
["Outland Alchemy"] = {
264213,
264214,
},
["Weakening Potion"] = {
264216,
},
["Northrend Alchemy"] = {
264220,
264221,
},
["Ride Old K'zlotech"] = {
264223,
264839,
},
["Wild Fire Blast"] = {
264224,
264225,
264226,
},
["Cancel All Summons (DNT)"] = {
264227,
264237,
264242,
267568,
270574,
271803,
283180,
283262,
283342,
283400,
283402,
283897,
284756,
285234,
285748,
286111,
287859,
287864,
287867,
288233,
288252,
288255,
288355,
288628,
288664,
288707,
289173,
289969,
289970,
292635,
294028,
298000,
298005,
300729,
305071,
321993,
321994,
322077,
344257,
345379,
345380,
350842,
376336,
376337,
377403,
1226349,
1230294,
},
["[NOT USED] NYI Sethrin Saps OOC Target"] = {
264230,
},
["Attack mode"] = {
264232,
},
["Cataclysm Alchemy"] = {
264243,
264244,
},
["Pandaria Alchemy"] = {
264245,
264246,
},
["Draenor Alchemy"] = {
264247,
264248,
},
["Legion Alchemy"] = {
264250,
264251,
},
["Kul Tiran Alchemy"] = {
264255,
264256,
},
["Cosmetic - Combat Attack 2HL 02"] = {
264278,
},
["Cosmetic - Sethrak Cleave 2HL - With Impact"] = {
264279,
},
["Force Player Into Seat 4 (DNT)"] = {
264287,
283230,
},
["Force Player Into Seat 1 (DNT)"] = {
264289,
},
["Conversation: Julwaba Found"] = {
264295,
},
["Cosmetic - Sleep"] = {
264296,
1225513,
},
["Attack Command"] = {
264302,
},
["Boar Taxi"] = {
264303,
},
["Savage Backhand"] = {
264305,
},
["Conversation: Unlikely Allies"] = {
264308,
},
["Lethal Deduction"] = {
264311,
},
["Horde Assassin"] = {
264314,
},
["Board Vehicle"] = {
264319,
270271,
272961,
286659,
},
["Ping Raimond on Quest Complete"] = {
264322,
},
["Prickly Ice"] = {
264324,
},
["Summon Invisible Bunny (DNT)"] = {
264329,
},
["Turtle Slam"] = {
264333,
},
["Put Out"] = {
264334,
},
["Maimed"] = {
264335,
},
["Cosmetic - Attack1H (Target CombatWound)"] = {
264336,
},
["Cosmetic - Attack2H (Target CombatWound)"] = {
264337,
},
["Cosmetic - SitGround and Use - Breakable"] = {
264338,
281130,
},
["Cosmetic - SitGround and Eat Breakable (Sethrak Kebab, Right Hand)"] = {
264339,
},
["Teleport: Start Loc"] = {
264340,
},
["Ping Prisoner"] = {
264341,
271978,
272022,
},
["Sethrak Carry Sack"] = {
264342,
},
["Kill Credit: Korthek Market"] = {
264347,
},
["Tiger Tail Sweep"] = {
264348,
},
["Thrakne Guardian Spawn - Give Staff to Self"] = {
264356,
},
["[NOT USED] Ping Rak'jani Hatchling Guardian"] = {
264357,
},
["Inora Talking Head"] = {
264358,
},
["Moving Barrier"] = {
264359,
},
["Winged Agility"] = {
264360,
},
["Embers"] = {
1278780,
1291113,
},
["Burning Ember"] = {
377469,
377473,
377477,
377519,
377531,
},
["Clutch Empathy"] = {
264368,
},
["Client Scene Start: Korthek Floating"] = {
264370,
},
["Kill Credit: Korthek Spire"] = {
264373,
},
["Kill Credit: West Spire"] = {
264374,
},
["Blazing Sconce"] = {
264379,
264389,
},
["Kill Credit: East Spire"] = {
264380,
},
["Consume Fragments"] = {
264384,
264385,
},
["Vulnerable(+200%) to Commander Abilities (Encounter 3; Hidden)"] = {
264386,
},
["Consumed Soul Fragment"] = {
264387,
},
["Hoppy Finish"] = {
264399,
},
["Spectral Talisman"] = {
264396,
},
["Forceful Siphoning"] = {
264397,
},
["Shell Slam"] = {
264400,
},
["Barrel Aged"] = {
264401,
308346,
},
["West Spire Lightning"] = {
264405,
},
["Soldier of the Horde"] = {
264408,
},
["Tracking Explosive"] = {
264411,
264456,
},
["Alliance Assassin"] = {
264415,
},
["Soldier of the Alliance"] = {
264420,
},
["Cancel Aura: Nullification Barrier"] = {
264423,
},
["East Spire Lightning"] = {
264426,
},
["Qiraji Warrior Fixate Controller"] = {
264428,
264570,
264701,
},
["Monelite Armor"] = {
264430,
264519,
},
["Monelite Weapons"] = {
264431,
264514,
},
["Kul Tiran Blacksmithing"] = {
264448,
264449,
},
["Storm Silver Weapons"] = {
264450,
264513,
},
["Storm Silver Armor"] = {
264451,
264517,
},
["Platinum Armor"] = {
264452,
264516,
},
["Platinum Weapons"] = {
264453,
264515,
},
["Outland Enchanting"] = {
264460,
264461,
},
["Northrend Enchanting"] = {
264462,
264463,
},
["Cataclysm Enchanting"] = {
264464,
264466,
},
["Pandaria Enchanting"] = {
264467,
264468,
},
["Draenor Enchanting"] = {
264469,
264470,
},
["Legion Enchanting"] = {
264471,
264472,
},
["Kul Tiran Enchanting"] = {
264473,
264474,
},
["Grasp from the Depths"] = {
264522,
},
["Outland Engineering"] = {
264479,
264480,
},
["Northrend Engineering"] = {
264481,
264482,
},
["Cataclysm Engineering"] = {
264483,
264484,
},
["Pandaria Engineering"] = {
264485,
264486,
},
["Draenor Engineering"] = {
264487,
264488,
},
["Release Malak"] = {
264489,
},
["Legion Engineering"] = {
264490,
264491,
},
["Kul Tiran Engineering"] = {
264492,
264493,
},
["Outland Inscription"] = {
264496,
264497,
},
["Northrend Inscription"] = {
264498,
264499,
},
["Cataclysm Inscription"] = {
264500,
264501,
},
["Pandaria Inscription"] = {
264502,
264503,
},
["Draenor Inscription"] = {
264504,
264505,
},
["Legion Inscription"] = {
264506,
264507,
},
["Kul Tiran Inscription"] = {
264508,
264509,
},
["Irregular Feedback"] = {
264512,
},
["[NOT USED] Ping Sethrin + Thrakne Guardians"] = {
264518,
},
["Ping Raimond on Quest Start"] = {
264523,
},
["Disembodied Red Ocular Nightvision Extender"] = {
264524,
},
["Shrapnel Trap"] = {
264525,
264527,
264529,
},
["Creep Tendrils"] = {
264528,
264552,
268165,
268166,
268168,
},
["Outland Jewelcrafting"] = {
264534,
264535,
},
["Northrend Jewelcrafting"] = {
264537,
264538,
},
["Cataclysm Jewelcrafting"] = {
264539,
264541,
},
["Pandaria Jewelcrafting"] = {
264542,
264543,
},
["Legion Jewelcrafting"] = {
264546,
264547,
},
["Kul Tiran Jewelcrafting"] = {
264548,
264549,
},
["Shattering Shard"] = {
264550,
},
["Attack1H>CombatWound [DNT]"] = {
264554,
391582,
1262593,
},
["Sethrak - 1h Combat Ready (DNT)"] = {
264555,
},
["Tearing Strike"] = {
264556,
},
["Choking Brine"] = {
264703,
264714,
},
["Town Crier"] = {
264567,
},
["Sethrak Cannon Aura"] = {
264575,
},
["Outland Leatherworking"] = {
264579,
264580,
},
["Northrend Leatherworking"] = {
264581,
264582,
},
["Cataclysm Leatherworking"] = {
264583,
264584,
},
["Pandaria Leatherworking"] = {
264585,
264586,
},
["Legion Leatherworking"] = {
264590,
264591,
},
["Kul Tiran Leatherworking"] = {
264592,
264593,
},
["Tending Bar"] = {
264605,
},
["Invigorating Freehold Brew"] = {
264608,
264715,
265056,
},
["Ride Old K'zlotec"] = {
264610,
},
["Blind Eye"] = {
264611,
264612,
264614,
},
["Ping Event"] = {
264615,
265378,
317720,
},
["Outland Tailoring"] = {
264618,
264619,
},
["Northrend Tailoring"] = {
264620,
264621,
},
["Cataclysm Tailoring"] = {
264622,
264623,
},
["Pandaria Tailoring"] = {
264624,
264625,
},
["Legion Tailoring"] = {
264628,
264629,
},
["Kul Tiran Tailoring"] = {
264630,
264631,
},
["Classic Cooking"] = {
264632,
},
["Outland Cooking"] = {
264634,
264635,
},
["Northrend Cooking"] = {
264636,
264637,
},
["Cataclysm Cooking"] = {
264638,
264639,
},
["Pandaria Cooking"] = {
264640,
264641,
},
["Draenor Cooking"] = {
264642,
264643,
},
["Legion Cooking"] = {
264644,
264645,
},
["Kul Tiran Cooking"] = {
264646,
264647,
},
["Client Scene - Spire Lightning"] = {
264653,
},
["Crushing Tides"] = {
1287513,
1287522,
1287552,
},
["Ships Enters Dungeon"] = {
264659,
},
["Rotten Bandages"] = {
264660,
},
["Predator's Thirst"] = {
264663,
284301,
},
["Circle of Life"] = {
387228,
},
["Fetid Mandibles"] = {
264669,
},
["Don't Fixate Me Aura"] = {
264671,
},
["Client Scene Start: Korthek Fall"] = {
264674,
},
["Unleashed Justice"] = {
264677,
264685,
},
["Ship Enters Dungeon"] = {
264678,
},
["Shadow-Touched"] = {
284556,
},
["Hefty Stomp"] = {
264686,
},
["Goring Tusk"] = {
264688,
},
["8.0 Town Crier - Offhand Goblin Wanted Poster"] = {
264692,
},
["Rotten Expulsion"] = {
264693,
264697,
},
["Timer Bar"] = {
264699,
},
["Adapt"] = {
264702,
274073,
274075,
274076,
274079,
},
["Toughened Scales"] = {
264705,
},
["Reflective Scales"] = {
264706,
},
["Growth Event"] = {
264708,
},
["Krag'wa"] = {
264709,
274970,
},
["Toxic Claws"] = {
264713,
},
["Armor Visual - Grunt - Rank 1"] = {
264720,
},
["Consume All"] = {
264730,
},
["Eye Beam Stalker Transform"] = {
264738,
264865,
},
["Wartime Ability"] = {
264739,
},
["Ride AFMOD (DNT)"] = {
264743,
},
["Sanguine Feast"] = {
264747,
264753,
},
["Channel Lightning From Staff - DO NOT USE"] = {
264748,
},
["Cut Down"] = {
264755,
},
["Event - Inquisitors Charge"] = {
264758,
},
["War-Scroll of Intellect"] = {
264766,
},
["War-Scroll of Battle Shout"] = {
264767,
},
["Incendiary Ammunition"] = {
265097,
265098,
},
["Spark Step"] = {
264765,
267287,
},
["War-Scroll of Fortitude"] = {
264769,
},
["Genn Arrives"] = {
264770,
264771,
264772,
},
["Ultramarine Ink"] = {
264776,
},
["Crimson Ink"] = {
264777,
},
["Viridescent Ink"] = {
264778,
},
["Blessing of Akunda"] = {
264780,
265774,
265775,
265776,
272329,
},
["Swallow Hole"] = {
264794,
},
["Ping Drone"] = {
264806,
318297,
},
["Leave A.F.M.O.D"] = {
264810,
},
["General Proc Aura"] = {
264817,
281826,
},
["Witch's Boon: All Stat Buff Picker"] = {
264819,
},
["Witch's Boon: Extra Pep Buff Picker"] = {
264821,
},
["Witch's Curse: Damage Buff Picker"] = {
264823,
},
["Witch's Curse: Sluggish Rage Buff Picker"] = {
264827,
},
["Witch's Curse: Inebriation Buff Picker"] = {
264828,
},
["Armor Visual - Grunt - Rank 2"] = {
264832,
},
["Armor Visual - Grunt - Rank 3"] = {
264833,
},
["Kill Credit: Krag'wa"] = {
264834,
},
["Binding Talisman"] = {
264836,
264860,
},
["Combat Player Damage Check"] = {
264841,
},
["Ride Pa'ku"] = {
264845,
},
["West Spire Active"] = {
264861,
},
["East Spire Active"] = {
264862,
},
["Lightning Dissolve In"] = {
264866,
},
["Holding A Foul-Smelling Potion"] = {
264870,
},
["Testing Gunpowder (DNT)"] = {
264872,
},
["Crow's Nest Scope (DND)"] = {
264876,
},
["Crow's Nest Scope"] = {
264878,
264960,
264961,
},
["Bone Horrorr Construction"] = {
264879,
},
["Dummy Aura: Small Fire"] = {
264882,
},
["Lesser Healing Potion (Not For Combat)"] = {
264883,
},
["Dummy Aura: Medium Fire"] = {
264884,
},
["Dummy Aura: Short Vertical Fire"] = {
264885,
},
["Summon Lorash"] = {
264886,
264887,
275297,
},
["Brutal Liquidation"] = {
264893,
264906,
264907,
},
["Bone Horror"] = {
264895,
},
["Horrifying Visage"] = {
1255584,
},
["Really Ornery"] = {
264897,
},
["Jump To Dest"] = {
264901,
},
["Erupting Waters"] = {
264911,
264912,
264913,
264941,
264943,
265030,
},
["Summon Bone Horror"] = {
264905,
},
["Frozen Assets"] = {
264909,
},
["Drop Piglet"] = {
264910,
},
["Trigger Raimond Conversation"] = {
264915,
},
["Punching"] = {
264918,
},
["Rescued"] = {
264920,
},
["Blood Mojo"] = {
264924,
},
["Summon Moxi Lockspinner"] = {
264925,
264926,
},
["Water Dissolve In"] = {
264929,
},
["Destroy Tentacle"] = {
264930,
},
["Call Servant"] = {
264931,
264936,
},
["Don't Stalk me - Complete"] = {
264935,
267122,
},
["Cosmetic - Dragon Stomp"] = {
264937,
},
["AI Aggro VO Tag"] = {
264939,
},
["Sethrak Bow"] = {
264946,
},
["Gruesome Slash"] = {
264947,
},
["Consume Servant Ping"] = {
264948,
},
["Cosmetic Titan Spark"] = {
264950,
},
["Titan Spark"] = {
265061,
266470,
267019,
},
["Monelite Scope of Alacrity"] = {
264957,
264964,
264966,
},
["Monelite Scope of Alacrity (DND)"] = {
264958,
},
["Order Vehicle to Eject All Passengers"] = {
264963,
},
["Ping Flynn Guardian 3"] = {
264965,
},
["Suppress Pain"] = {
264968,
},
["Old God FX"] = {
264974,
264976,
269587,
269618,
274647,
},
["Flashback Effect"] = {
264975,
265459,
},
["Soldier's Assistance"] = {
264982,
},
["Human Corpse Visual"] = {
264983,
265068,
},
["Loa's Prayer: Barrier"] = {
264994,
283977,
287466,
287581,
},
["Consume Servant"] = {
265002,
},
["Well-Fed"] = {
265005,
},
["Signal Gryphons Credit"] = {
265008,
},
["Geyser Cosmetic"] = {
265012,
},
["Blood Harvest"] = {
265015,
265016,
},
["Armor Visual - Axe Thrower - Rank 3"] = {
265017,
},
["Armor Visual - Axe Thrower - Rank 2"] = {
265022,
},
["Armor Visual - Axe Thrower - Rank 1"] = {
265026,
},
["Armor Visual - Tauren Warrior - Rank 1"] = {
265033,
},
["Brewing Potion"] = {
265035,
265063,
},
["Armor Visual - Tauren Warrior - Rank 2"] = {
265038,
},
["Armor Visual - Tauren Warrior - Rank 3"] = {
265039,
},
["Focus Fire Target"] = {
265040,
},
["Blood Sacrifice"] = {
265042,
265283,
268973,
268978,
269003,
269010,
1306517,
1306549,
1306550,
1306641,
1306657,
},
["Call Crustacean"] = {
265044,
265048,
265050,
},
["Bot Leader Designation"] = {
265053,
},
["Hold Flowers"] = {
265055,
},
["Talisman of Servitude"] = {
265062,
},
["Confidence-Boosting Freehold Brew"] = {
265085,
265086,
265088,
},
["Incendiary Ammunition (DND)"] = {
265090,
},
["Gift of G'huun"] = {
265091,
265160,
},
["Flames of the Dark Prophet"] = {
265093,
265120,
265121,
265122,
},
["Frost-Laced Ammunition (DND)"] = {
265094,
},
["Frost-Laced Ammunition"] = {
265100,
265101,
},
["Enchanted Twilight Wand"] = {
265105,
},
["Enchanter's Umbral Wand"] = {
265106,
},
["Enchanter's Sorcerous Scepter"] = {
265110,
265111,
},
["World PvP Currency"] = {
265114,
},
["Unstable Temporal Time Shifter"] = {
283914,
},
["RP Trigger"] = {
265118,
},
["Pillar FX"] = {
265123,
},
["Coin Missile 3"] = {
265125,
474131,
474135,
},
["Explode!"] = {
265131,
},
["Armed to Explode"] = {
265132,
},
["Moxi Bomb Comment"] = {
265134,
},
["Teleport: Brennadam"] = {
265136,
},
["Cosmetic - Mine Armed"] = {
265142,
},
["Wintry Blast"] = {
265146,
},
["Constricting Coils"] = {
265150,
},
["Heartless"] = {
265152,
},
["Add Warp In Cosmetic"] = {
265164,
},
["Charging Gore"] = {
265165,
265166,
},
["Caustic Freehold Brew"] = {
265168,
265171,
},
["[DNT] Send Event - RTC Complete"] = {
265191,
},
["Clear Weapons"] = {
265195,
},
["Summon Blood Orb"] = {
265196,
},
["Normalcy"] = {
265197,
},
["Periodic Shield Beam"] = {
265198,
},
["Dummy Aura: Large Fire"] = {
265200,
},
["Dummy Aura: Smoke Cloud"] = {
265201,
},
["Moxi's Explosives"] = {
265204,
},
["Stormwind Burning"] = {
265207,
},
["Pa'ku Flight"] = {
265210,
},
["Stage 5 Conversation"] = {
265213,
},
["Stage 7 Conversation"] = {
265214,
},
["Zandalar Finale Scenario - Opening Scene"] = {
265216,
},
["Liquefy"] = {
321786,
321813,
321814,
321815,
440883,
440900,
452395,
},
["Summon AlarmBot"] = {
265218,
265411,
},
["Drust King's Might"] = {
265220,
},
["Fireblood"] = {
265221,
265226,
273104,
},
["Mass Production"] = {
265222,
},
["Dungeon Delver"] = {
265223,
},
["Forged in Flames"] = {
265224,
},
["Whisper Threat List Points0"] = {
265228,
},
["Throw the Bones"] = {
265241,
},
["Tell Cleardawn to Move to Gol Osigr"] = {
265242,
},
["Stage 1"] = {
265244,
},
["Teleport: Stormsong Valley"] = {
265247,
},
["Teleport - Fallhaven"] = {
265251,
},
["Moxi Magnet comment"] = {
265257,
},
["Rescue Grubby Beard"] = {
265262,
},
["AI Cast - Pterrodax Egg"] = {
265263,
},
["Blood Transfusion"] = {
265267,
272463,
1301672,
1301677,
},
["Sewer Slime"] = {
265271,
},
["Helm Visual"] = {
265286,
265289,
},
["Wind Rider"] = {
265288,
265290,
376246,
},
["Liquefy Cancel Cosmetic"] = {
265291,
281103,
},
["[NOT USED] Summon Kiro Guardian"] = {
265298,
265505,
265526,
},
["[NOT USED] Summon Nisha Guardian"] = {
265302,
265500,
},
["Summon Seedling"] = {
265304,
},
["Summon Bad Plant"] = {
265305,
},
["Berserker"] = {
265311,
},
["Dread Pirate's Hat"] = {
265313,
},
["Wrath of Azshara Object"] = {
265329,
},
["Reading Dismissal Orders"] = {
265330,
},
["Snout Smack"] = {
265337,
},
["Imp Swarm"] = {
434474,
434476,
434479,
},
["Tainted Burial"] = {
265342,
},
["Toad Blight"] = {
265354,
},
["Summon K'thir"] = {
265355,
},
["Cleanse Underrot Taint"] = {
265356,
},
["Roiling Deceit"] = {
265402,
265437,
},
["Sandblasting"] = {
265367,
275364,
},
["Spirited Defense"] = {
265368,
},
["Released"] = {
265373,
272117,
289188,
302489,
},
["Rake of Kimbul"] = {
265375,
},
["Hooked Snare"] = {
265377,
1266374,
1266378,
1266381,
},
["Over Here!"] = {
265379,
},
["Marching Death Trigger"] = {
265381,
},
["Loa's Prayer: Regeneration"] = {
265382,
},
["Winds of Winter"] = {
265383,
},
["From Death Comes Life"] = {
265384,
},
["Pain Zone"] = {
265386,
},
["Ritual Sacrifice"] = {
265387,
279968,
279972,
279974,
1259785,
1265767,
1270245,
},
["Sacrificial Stance"] = {
265389,
},
["Throw Scrap"] = {
265390,
461315,
474438,
},
["Meaty Rampage"] = {
265391,
265392,
265393,
},
["Freezing Traps"] = {
265394,
},
["Petrified Willow"] = {
265413,
},
["Blackhand Doomcutter"] = {
265414,
},
["Hunting Naga"] = {
265417,
265564,
268597,
273574,
},
["Bleakblade of Shahram"] = {
265419,
},
["Plans Acquired"] = {
265424,
},
["Shark Attack"] = {
265430,
},
["Add Shield Block Flat"] = {
265432,
},
["Roiling Deceit Stalker Transform"] = {
265434,
265435,
},
["Kiro Complete"] = {
265436,
},
["Stinky Meat"] = {
265438,
},
["Scatter Shot Protection Aura"] = {
265441,
},
["Tincture of the Currents"] = {
265442,
},
["Tincture of Endless Fathoms"] = {
265443,
},
["Tincture of the Vast Horizon"] = {
265444,
},
["Tincture of the Undertow"] = {
265446,
},
["Permanent Feign Death On Spawn"] = {
265448,
},
["Clone Kid"] = {
265453,
},
["Language Gnomish Binary"] = {
265460,
},
["Language Goblin Binary"] = {
265461,
},
["Language Kalimag"] = {
265462,
},
["Language Moonkin"] = {
265463,
},
["Language Murloc"] = {
265464,
},
["Language Shath'Yar"] = {
265465,
},
["Language Sprite"] = {
265466,
},
["Language Zombie"] = {
265467,
},
["Rak'jan Ride (DNT)"] = {
265471,
265472,
265548,
273976,
273985,
},
["Mod Language Shath'Yar"] = {
265473,
},
["Kid Run Away"] = {
265483,
},
["Moxi's Explosion"] = {
265484,
},
["Button Trigger"] = {
265485,
268867,
340508,
362860,
},
["Kid Perimeter"] = {
265486,
280904,
},
["Despawn Kid Ping"] = {
265492,
},
["Ping Trigger Target"] = {
265494,
268863,
},
["Fire Crossbow"] = {
265499,
329020,
376942,
},
["Thornshape"] = {
265501,
},
["[NOT USED] Summon Vorrik Guardian"] = {
265507,
},
["Eat Trash"] = {
265509,
},
["Credit - Ceremony Observed"] = {
265513,
},
["To Zandalar"] = {
265516,
265517,
},
["Grasp of the Abyss"] = {
265518,
265520,
},
["Raptor Form"] = {
283966,
},
["Direhorn Form"] = {
284018,
},
["Run"] = {
265531,
286061,
286062,
1254165,
1254166,
1254167,
286032,
},
["Blood Maw"] = {
265533,
},
["Rotten Bile"] = {
265537,
265538,
},
["Stab1"] = {
265545,
},
["Stab2"] = {
265546,
},
["HitReact1"] = {
265547,
},
["Rak'jan Ride, Clear (DNT)"] = {
265549,
273981,
},
["Ping Summons (DNT)"] = {
265550,
284557,
1226332,
},
["Vorrik's Barrage"] = {
265551,
},
["Electric Rush"] = {
265552,
265553,
265555,
},
["Summon Hatchling Questgiver [NOT USED]"] = {
265565,
},
["Crashing Charge"] = {
265566,
368032,
368034,
368048,
368060,
},
["HitReact2"] = {
265571,
},
["AttackMelee1"] = {
265572,
},
["AttackCast1"] = {
265573,
},
["Reveal Past"] = {
265576,
},
["Bubble Barrage"] = {
445412,
},
["Grasping Claw"] = {
265583,
},
["Chameleon Skin"] = {
265585,
},
["Placeholder IGC"] = {
265586,
265587,
},
["Abandon WQ"] = {
265588,
265589,
265590,
265592,
},
["Scenario Start FTB"] = {
265595,
342622,
},
["Conversation: Temple Arrival"] = {
265599,
},
["Cosmetic: Reclaiming Spear"] = {
265600,
},
["Akunda"] = {
265605,
265623,
272212,
272214,
272215,
},
["Credit - Carved Stone Clue Five"] = {
265606,
},
["Call Young"] = {
265613,
265616,
},
["Icy Charge"] = {
265614,
265615,
},
["Drowning Pool"] = {
265621,
265634,
},
["Water Missiles"] = {
265626,
},
["Summon Vorrik (DNT)"] = {
265628,
},
["Mastiff Disease"] = {
265630,
},
["Victory1"] = {
265631,
},
["Rak'jan Ride, Clear, No teleport  (DNT)"] = {
265632,
},
["Corpse Transform"] = {
265635,
},
["Bone-breaking Thrash"] = {
265636,
265638,
},
["Victory2"] = {
265637,
},
["Dissolve Corpse"] = {
265640,
},
["Summon Cleaner"] = {
265641,
},
["Maokka Chest Interac"] = {
265643,
},
["Kill Credit: Ask Pa'ku for Help"] = {
265645,
},
["Code Phrase"] = {
265652,
265756,
},
["Drain Target"] = {
265653,
},
["Negation Gasp"] = {
265667,
},
["Power of Krag'wa"] = {
265655,
265657,
},
["Summon Spy"] = {
265659,
307330,
},
["Cleaner incoming!"] = {
265671,
},
["Growth Bar"] = {
265674,
265746,
265762,
265768,
268244,
275583,
275593,
275605,
},
["Varigg - Visual Passive"] = {
265675,
},
["[DNT] WQ: 50786 General Trigger 3"] = {
265676,
},
["Darting Daggers"] = {
265679,
329916,
389245,
},
["Noxious Fog"] = {
265682,
325836,
},
["Flag Quest and Add Rep"] = {
265692,
265710,
},
["Pokin' Stick"] = {
265699,
},
["Azerite Energy"] = {
265701,
265702,
267276,
298757,
298758,
298759,
299678,
299679,
299680,
300062,
300063,
300064,
302924,
302926,
302927,
},
["Blocker Aura"] = {
265714,
280066,
314028,
314986,
330360,
345050,
351822,
352921,
354327,
356509,
362592,
362595,
362596,
362597,
368394,
374966,
375608,
383482,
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
["Tideblood Impact"] = {
265717,
},
["7.3.5 Boost 110 - Artifact Quest Credit Per Spec [DNT]"] = {
265719,
265727,
265996,
282728,
},
["Nether Test"] = {
265728,
},
["Grenade Flurry"] = {
265729,
265730,
265733,
265744,
},
["Vorrik Mount"] = {
265732,
},
["Drain Soul Essence"] = {
265741,
},
["Scrapping"] = {
265742,
291207,
},
["Drain Goliath Essence"] = {
265743,
},
["_JKL - item expansion test"] = {
265745,
},
["[DNT] WQ: 50613 General Trigger 1"] = {
265747,
},
["Devastator Cannon"] = {
265751,
267172,
279516,
279517,
280324,
280325,
288289,
},
["Reclaimed Orb"] = {
265755,
},
["Spit Gold"] = {
1306736,
},
["Goliath Drain Flavor"] = {
265777,
265778,
265779,
},
["Skitter"] = {
265780,
448836,
448838,
},
["Azerite Presence"] = {
265782,
288187,
},
["Ping Crestfallen Villager"] = {
265785,
},
["Ping Nisha Guardian"] = {
265786,
},
["Zandalari Alchemy"] = {
265787,
265788,
},
["Awaken Stones creature"] = {
265790,
},
["Blue Sandstorm"] = {
265794,
},
["Captured Villager Channeled Beam"] = {
265797,
},
["Dissolve the Storm"] = {
265801,
},
["Zandalari Blacksmithing"] = {
265803,
265804,
},
["Zandalari Enchanting"] = {
265805,
265806,
},
["Zandalari Engineering"] = {
265807,
265808,
},
["Zandalari Inscription"] = {
265809,
265810,
},
["Zandalari Jewelcrafting"] = {
265811,
265812,
},
["Zandalari Leatherworking"] = {
265813,
265814,
},
["Zandalari Tailoring"] = {
265815,
265816,
},
["Zandalari Cooking"] = {
265817,
265818,
},
["Outland Herbalism"] = {
265822,
},
["Northrend Herbalism"] = {
265824,
},
["Cataclysm Herbalism"] = {
265826,
},
["Pandaria Herbalism"] = {
265828,
},
["Draenor Herbalism"] = {
265830,
},
["Zandalari Herbalism"] = {
265836,
},
["Outland Mining"] = {
265840,
},
["Northrend Mining"] = {
265842,
},
["Cataclysm Mining"] = {
265844,
},
["Pandaria Mining"] = {
265846,
},
["Draenor Mining"] = {
265848,
},
["Zandalari Mining"] = {
265854,
},
["Outland Skinning"] = {
265858,
},
["Northrend Skinning"] = {
265860,
},
["Cataclysm Skinning"] = {
265862,
},
["Pandaria Skinning"] = {
265864,
},
["Draenor Skinning"] = {
265866,
},
["Zandalari Skinning"] = {
265872,
},
["Generic - Spawn Alpha (10%)"] = {
265873,
},
["Empower Captain"] = {
265874,
},
["Spy Transform"] = {
265875,
},
["Mortar Setup"] = {
265884,
},
["Zeth'jir Cannon Aura"] = {
265890,
},
["Gored to Death"] = {
265891,
},
["Korthek Finale Scene (DNT)"] = {
265894,
},
["Blood Stain Credit"] = {
265897,
},
["Instantly Despawn Personal Phase (DNT)"] = {
265899,
},
["Tether"] = {
265901,
265994,
267300,
267302,
268629,
268643,
268645,
},
["Teleport for Korthek Scene (DNT)"] = {
265902,
},
["Board"] = {
265904,
269221,
273850,
277194,
278047,
283196,
286328,
289785,
},
["Emote to Player: Stand var 1"] = {
265907,
},
["Accumulate Charge"] = {
265912,
},
["Client Scene: Exposing Ashvane"] = {
265916,
},
["Client Scene Complete/Cancel"] = {
265917,
},
["Lucre's Call"] = {
265923,
},
["Vulpera Banner"] = {
265929,
},
["Hooded Lantern"] = {
265934,
},
["Offer Fish"] = {
265936,
},
["9.0 Blacksmithing - Crafted Reagent 05"] = {
265938,
},
["9.0 Blacksmithing - Crafted Reagent 06"] = {
265939,
},
["Credit - Flowers Placed"] = {
265944,
},
["Denticulated"] = {
265948,
},
["Serrated Devilsaur Teeth"] = {
265950,
},
["Credit - Speak to Lord Waycrest"] = {
265951,
},
["Touch of Gold"] = {
265953,
},
["Ping Roarke on Quest Accept"] = {
265955,
},
["Out in the Open"] = {
265960,
},
["Cosmetic - Attack2H (Target CombatWound - Emote)"] = {
265961,
},
["Energy Level"] = {
265970,
265971,
265972,
366484,
},
["Induction"] = {
1291817,
1309525,
},
["Lightning Spire"] = {
265977,
265979,
265986,
265988,
265990,
274006,
1290378,
1291597,
1291618,
1309413,
1309426,
1309488,
1309491,
},
["Energy Core"] = {
265989,
313104,
313106,
313107,
},
["Absorbing Lifeforce (DNT)"] = {
265993,
},
["Spawn Maggots"] = {
265997,
266003,
278437,
278438,
},
["Azerite Test Missile Chest"] = {
266007,
},
["Digging..."] = {
266014,
},
["Fountain"] = {
266017,
428001,
},
["Chaotic Spark"] = {
266022,
},
["Slime Explosion"] = {
266023,
},
["Disgusting Smell"] = {
266033,
},
["Hanging Corpse Visual"] = {
266038,
},
["Sewage Eruption"] = {
266043,
},
["Hanging Corpse Rope Visual"] = {
266051,
},
["Turtle Cry"] = {
266052,
},
["Decaying Corpse Visual"] = {
266057,
266084,
},
["Charged Bolt Protection Aura"] = {
266060,
},
["Shadowy Image"] = {
266073,
},
["Place Fish"] = {
266075,
},
["Credit - Lady Waycrest Found"] = {
266085,
},
["Holding a Skull"] = {
266088,
},
["Spawn Corpse Worms"] = {
266090,
},
["Current Eat Target Tracker"] = {
266092,
},
["Jump Nearby Random"] = {
266093,
},
["Add 700 Rep"] = {
266094,
},
["Tell Attackers to Disperse"] = {
266096,
},
["Destroy Smoking Payload"] = {
266098,
},
["Ping Barricade Guard"] = {
266100,
},
["Hammock Sleeping"] = {
266101,
},
["Thirst For Blood"] = {
266107,
266108,
266124,
},
["Taxi to the Golden Throne"] = {
266110,
},
["Weapon Collect"] = {
266111,
},
["Soapy Bubbles"] = {
266112,
},
["Whispering Horror Spawn Cosmetics"] = {
266113,
},
["Stone Spit"] = {
266114,
266965,
},
["Extra-Hot Torch"] = {
266117,
},
["Vortex Barrier"] = {
266119,
266290,
266292,
},
["Credit - Assassin Boss Killed"] = {
266131,
},
["Tend to Egg"] = {
266133,
},
["Cosmetic - Goblin with a Flamethrower"] = {
266140,
},
["Warchanter"] = {
266143,
},
["Rope Channel (current target, Chest caster, base target)"] = {
266148,
},
["Azerite Test Missile Bar"] = {
266149,
},
["Haunted Beam"] = {
266150,
},
["Bristling Power"] = {
266163,
279634,
281853,
282474,
284517,
284518,
},
["Clearing Snow"] = {
266169,
},
["Dread Essence"] = {
272829,
},
["Crossfire Missiles"] = {
266182,
284270,
},
["Alchemical Fire"] = {
266188,
266198,
266211,
},
["Crossfire Missiles Protection Aura"] = {
266193,
},
["Rope Channel (current target, Chest caster, Chest target)"] = {
266195,
},
["Rope Aura (current target, Chest caster, Chest target)"] = {
266197,
},
["AI Cast - Vorrik Release"] = {
266202,
},
["Kul Tiras: Tiragarde Sound; Region: Prison - Sodden Depths - Bloody Explosion Breath"] = {
266205,
},
["Summon Juvenile"] = {
266212,
},
["Provide Alchemical Fire"] = {
266214,
266217,
266219,
},
["Clear All"] = {
266215,
266218,
266272,
266274,
267092,
267095,
267097,
267098,
267100,
267145,
267146,
277171,
},
["Ping Juvie"] = {
266221,
},
["Positive Ping"] = {
266222,
267086,
},
["Avatar of Sethraliss"] = {
266223,
1301347,
1302942,
},
["Teleport Back to Roost"] = {
266224,
267094,
},
["Dueler's Guild"] = {
266226,
266242,
266243,
272354,
272410,
273777,
},
["Area Trigger Visual - Positive 1"] = {
266227,
},
["Area Trigger Visual - Positive 2"] = {
266228,
},
["Severing Axe"] = {
266231,
},
["Duelers Guild"] = {
266236,
266239,
273180,
273386,
},
["Debilitating Backhand"] = {
266237,
266240,
266241,
},
["Disturb Graves"] = {
266244,
266247,
266250,
266251,
},
["Completion Ping"] = {
266246,
266254,
267173,
272583,
},
["Periodic Energize"] = {
266255,
415092,
},
["Summon Deathtouched Slaver"] = {
266258,
266260,
266264,
266266,
},
["Trust Issues"] = {
266259,
},
["Rough Air"] = {
266261,
},
["Negative Area Trigger Visual"] = {
266262,
},
["Drust King Portal Visual"] = {
266263,
},
["Ping Pterro"] = {
266268,
266270,
267088,
267091,
},
["Farming Stimulator Cleanup"] = {
266271,
},
["Friendly Unit Monitor"] = {
266282,
},
["Webbing Charge"] = {
266287,
266289,
266293,
},
["Keeper's End"] = {
266294,
},
["Cosmetic - Goblin Supply Pile"] = {
266295,
},
["Back to Start"] = {
266296,
266297,
267113,
267114,
274187,
},
["Saurid Surprise Abandon"] = {
266303,
},
["Tell Cleardawn and Webb to Move to Ashton"] = {
266305,
},
["Warn Players of Alchemical Fire"] = {
266307,
},
["Depleted Soul"] = {
266316,
},
["Restrain"] = {
266319,
334533,
},
["Deathtouched"] = {
266453,
},
["Throwing Flames"] = {
266455,
},
["Acquire Alchemist Phase Exclusion Aura"] = {
266456,
},
["Acquire Alchemist Phase Exclusion Aura Cancel"] = {
266458,
},
["Azerite Absorption"] = {
266461,
267655,
284977,
284979,
},
["Ping Sezahjin"] = {
266462,
},
["Cannon Bash"] = {
266464,
},
["Summon Bone Growth"] = {
266468,
},
["Death Lens"] = {
266474,
266478,
266482,
266485,
266489,
},
["Summon Swarm"] = {
266476,
266477,
},
["Summon Swarm Ability"] = {
266481,
},
["Steal Chef's Hat"] = {
266484,
},
["Infusion: Battle"] = {
266486,
},
["Explain to Ashton Credit"] = {
266487,
},
["Essence of Storm"] = {
266491,
},
["Ashton spoken to Credit"] = {
266492,
},
["Stomp Out"] = {
266495,
},
["Wisp Visual"] = {
266497,
},
["Empowered Soul Shard"] = {
266504,
},
["Rending Claw"] = {
266505,
289848,
374865,
396476,
1258136,
},
["Reset Soul Shard"] = {
266507,
},
["Coordinated Assault"] = {
266779,
360969,
361735,
377572,
1249769,
1249986,
1249989,
},
["Spawn Silithid Warrior"] = {
266913,
},
["Summon Proudmoore Charger"] = {
266914,
},
["Saurid Surprise Wrap Up"] = {
266915,
266916,
},
["Doug Test - Rep Bar"] = {
266919,
},
["Subadult Mount"] = {
266922,
},
["Cannot Mark Benjin"] = {
266928,
},
["Totem Tell Player To Create Area Trigger"] = {
266930,
},
["Woah!"] = {
266931,
},
["Azerite Globules"] = {
279955,
},
["Sniffed Out!"] = {
266938,
},
["Barrel Through"] = {
266939,
266940,
266941,
266951,
267494,
429117,
429120,
429124,
429128,
429930,
1305749,
1305752,
1310760,
1310761,
},
["Vicious Lunge"] = {
266946,
266947,
334939,
334942,
334945,
334953,
389054,
389055,
},
["Blacktooth Regalia"] = {
266950,
},
["Bilge Rat Regalia"] = {
266952,
},
["Carrying Criminal"] = {
266955,
},
["Tell Cleardawn to go back to Mayor"] = {
266956,
},
["Blood Gate Cinematic"] = {
266958,
266959,
},
["Making Alchemical Fire Failed: Jumping"] = {
266960,
},
["Saurid Quest Invisibility 1"] = {
266961,
},
["Storm Infused"] = {
266980,
278583,
},
["Pulling Rope"] = {
266984,
421505,
421507,
421514,
421517,
421518,
421537,
421538,
},
["Collect Water"] = {
266986,
431693,
},
["Statue Toppled"] = {
266997,
},
["Statue Beam"] = {
266990,
},
["Reverse Cast Statue Beam"] = {
266991,
},
["Brawl Intro Conversation"] = {
266995,
281338,
},
["Fist Blast"] = {
267000,
267001,
},
["Rift Blade"] = {
267005,
},
["Cosmetic - SitGround and Cry Breakable"] = {
267006,
},
["Cry (Upper Body) Breakable Effect"] = {
267007,
},
["Slow Horse"] = {
267011,
},
["Statue Impact"] = {
267012,
},
["Feign Death With Reverse Death AnimKit After"] = {
267016,
},
["Event - Treadward Appears"] = {
267017,
268000,
},
["Stranglevines"] = {
267024,
267039,
},
["Animal Trap"] = {
267025,
267042,
},
["Giant Flower"] = {
267026,
267043,
},
["Bright Lantern"] = {
267028,
267044,
},
["Glowing Seed"] = {
267029,
267040,
},
["Heavy Crate"] = {
267030,
267041,
286791,
},
["Gutted"] = {
267032,
},
["Expectorate"] = {
267035,
},
["Door Knocked"] = {
267036,
267073,
267074,
267075,
267076,
267078,
267679,
267681,
},
["Summon Subadult"] = {
267046,
},
["Shadowy Sabers"] = {
270565,
},
["Shadowy Sabers - Visual"] = {
267056,
},
["Void Creature - Whirlwind - Area Trigger"] = {
267061,
},
["Failure: Aura Removal Delay"] = {
267062,
},
["Failure: Aura Cancellation"] = {
267063,
},
["Heart of Azeroth Scene (DNT)"] = {
267070,
268798,
},
["Blight of G'huun"] = {
267080,
267103,
},
["Move to Arena"] = {
267082,
},
["Minigame Failure Visual"] = {
267084,
},
["Ping Sub"] = {
267093,
},
["Ping Vulpera Boss Fight Allies - End Fight"] = {
267106,
},
["Power Restored"] = {
267107,
},
["Create Garrison: Zandalar"] = {
267109,
},
["Flashover"] = {
267115,
},
["Footsteps"] = {
267119,
},
["Closer"] = {
267128,
},
["Hold Hammer"] = {
267132,
279952,
1265374,
1312024,
},
["Kick Bottle"] = {
267135,
},
["Summon Mechanostrider"] = {
267136,
},
["Coin Spray"] = {
267138,
},
["Armoring"] = {
267140,
267141,
},
["Summon Ptero Vehicle"] = {
267142,
},
["Summon Raal and Ata"] = {
267143,
},
["Raal Aura"] = {
267147,
267148,
267149,
},
["Defector Found"] = {
267150,
},
["Dark Inspiration"] = {
267157,
274264,
},
["Shark Dead"] = {
267174,
},
["Tortollan Child Reaction"] = {
267175,
},
["SCS - SQL"] = {
267176,
},
["Place Incense"] = {
267184,
355202,
400696,
},
["Coin Spray Missle"] = {
267185,
},
["Tiger's Wrath"] = {
267188,
267254,
},
["Anub'ar Caster Summon Cosmetic Beam"] = {
267191,
},
["Spawn Nerubian Caster"] = {
267192,
278194,
278196,
},
["Tidespray Linen Bandage"] = {
267201,
},
["Deep Sea Bandage"] = {
267202,
},
["Bilescourge Bombers"] = {
267211,
267212,
282248,
},
["Sacrificed Souls"] = {
267214,
272591,
},
["Demonic Consumption"] = {
267215,
267971,
267972,
},
["Validate Isle 1 Complete"] = {
267219,
},
["Kneel/Use Standing Channel"] = {
267221,
},
["Calming Charm"] = {
267225,
},
["N'Zoth Stalker Transform"] = {
267236,
},
["N'Zoth Ability Stalker Transform"] = {
267238,
},
["Collect Scroll"] = {
267240,
},
["8.0 Carry Planks"] = {
267243,
},
["Zandalar Forever - Closing Scene"] = {
267245,
267247,
283883,
289366,
},
["Despawn Silithid Warrior"] = {
267249,
},
["Air Ship Bombardment"] = {
267250,
267289,
267378,
},
["Toss Azerite"] = {
267252,
},
["Hold Plunder"] = {
267263,
},
["Drop Plunder"] = {
267265,
},
["Kua'fon"] = {
301841,
},
["Cart Obstacle"] = {
267281,
281615,
},
["Obstacle Hit"] = {
267286,
},
["Teleport to Start"] = {
267294,
342669,
},
["Summon Ghost Dog"] = {
267296,
},
["FTB"] = {
267297,
},
["Fleet Return"] = {
267298,
},
["Plank Obstacle"] = {
267307,
},
["Might of the Void"] = {
267312,
},
["Mastery: Highlord's Judgment"] = {
267316,
},
["Nazmir Template Fix"] = {
267317,
267673,
},
["Kul Tiran Barge"] = {
267320,
},
["Wood Pile Obstacle"] = {
267323,
},
["Sweete's Sweet Dice"] = {
267337,
},
["Cancel Scroll of Combustion"] = {
267338,
},
["Priscilla Shoot"] = {
267339,
},
["Vorrik's Bulwark"] = {
267347,
},
["Bilge Rat Brew"] = {
267351,
281357,
},
["Keg Obstacle"] = {
267355,
281617,
},
["Bilge Rat Party Animals"] = {
267358,
},
["Grasp of the Sunken City"] = {
267425,
267442,
267542,
274556,
278209,
},
["Vorrik's Recharge"] = {
267361,
},
["Veiled Communion"] = {
267362,
},
["[NOT USED] Lightning Orb Collector"] = {
267366,
},
["Silence of the Loa"] = {
267369,
},
["Forest's Embrace"] = {
267374,
},
["Sticky Honey"] = {
267379,
438980,
438997,
439003,
439005,
},
["Image of Lord Stormsong"] = {
267384,
},
["Interact (Summon Korthek's Krolusk)"] = {
267386,
},
["Hold Beggar Mug"] = {
267387,
},
["Witch Doctor Summon Visual"] = {
267388,
},
["Time to Fight!"] = {
267389,
},
["Headhunter Summon Visual"] = {
267394,
},
["Berserker Summon Visual"] = {
267395,
},
["Cosmetic Pistol"] = {
267396,
},
["Pavise (DNT)"] = {
267400,
},
["Highlander (DNT)"] = {
267401,
},
["AOE Knockback + Eject All Passengers"] = {
267403,
},
["Haymaker  (DNT)"] = {
267405,
},
["AOE Knockback"] = {
267411,
279950,
301880,
316883,
},
["Cosmetic Missile Transform"] = {
267413,
267669,
},
["Kill Credit to Tap List"] = {
267416,
},
["Wheelbarrow of Cabbages"] = {
267417,
281626,
},
["Kill Credit AOE"] = {
267420,
},
["Summon Jangalar's Projection Ben'jin"] = {
267421,
},
["Boss 1 Assist"] = {
267422,
},
["Cradle Baby"] = {
267424,
},
["Cradle Cat"] = {
267426,
269579,
},
["Cradle Basket"] = {
267429,
268034,
268057,
268058,
268060,
268083,
},
["Brutosaur Channelling"] = {
267431,
},
["Activate Mech"] = {
267433,
1213893,
},
["Send Witches on their way"] = {
267436,
},
["Boss 2 Assist"] = {
267437,
},
["Summon Jangalar's Projection Maka'fon"] = {
267440,
269497,
},
["Serrated Axe"] = {
267441,
407120,
456653,
},
["Waycrest Manor - Horde Intro RP"] = {
267446,
},
["JKL - Grow"] = {
267450,
},
["Ride Battle Krolusk - Player (Reverse Cast)"] = {
267451,
},
["Waycrest Manor - Alliance Intro RP Part 01"] = {
267460,
},
["Electrocuted to Death"] = {
267463,
},
["Waycrest Manor - Alliance Intro RP Part 02"] = {
267469,
},
["Loose Sparks"] = {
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
["Summon Debris Pile (PH)"] = {
267475,
},
["'X' Marks the Spot"] = {
267481,
},
["Destruction FX"] = {
267485,
},
["Berserker Assist Teleport"] = {
267491,
273051,
},
["Mead Blast"] = {
267507,
},
["Directing"] = {
267497,
324798,
324800,
},
["Cancel Elemental Aura"] = {
267502,
},
["Give Weapon"] = {
267503,
267577,
329920,
},
["Thousand Maws"] = {
267509,
278827,
278830,
278834,
},
["Waycrest Manor - First Boss Defeated (Alliance)"] = {
267510,
},
["Waycrest Manor - First Boss Defeated (Horde)"] = {
267512,
},
["Waycrest Manor - Second Boss Defeated (Alliance)"] = {
267514,
},
["Waycrest Manor - Second Boss Defeated (Horde)"] = {
267516,
},
["Waycrest Manor - Third Boss Defeated (Alliance)"] = {
267518,
},
["Witchdoctor Assist Teleport"] = {
267519,
273050,
},
["Waycrest Manor - Third Boss Defeated (Both)"] = {
267520,
},
["Cutting Surge"] = {
267522,
267523,
},
["The Sunken City"] = {
267524,
267525,
},
["Cosmetic - WABound01 (With Shackles) Breakable"] = {
267527,
462839,
},
["Apply Charge"] = {
267529,
},
["Whirlpool of Blades"] = {
267531,
272377,
},
["Stupefied"] = {
267534,
},
["Korthek's Lightning Aura"] = {
267536,
},
["Check Progress"] = {
267538,
},
["Kill Credit to Player"] = {
267539,
267540,
275739,
275750,
278461,
327938,
327939,
340862,
345221,
1242144,
1242145,
},
["Kul Tiran Cannon Visual"] = {
267541,
},
["Pony Up"] = {
267546,
},
["Insufficient Funds"] = {
267547,
},
["Leviathan's Wake"] = {
267548,
},
["Disturbingly Divine Presence"] = {
267552,
268275,
},
["Pollen Frenzy"] = {
267553,
},
["_JKL - Item Enchantment Test"] = {
267554,
},
["_JKL - Item Enchantment Test - Enchantment A"] = {
267555,
},
["Shredder"] = {
267562,
351976,
},
["Medic Camp"] = {
267563,
},
["Gnome Mage"] = {
267564,
},
["Cannonballs"] = {
267565,
},
["Shredder Credit"] = {
267566,
},
["Waycrest Manor - Waycrests Defeated (Horde)"] = {
267595,
267609,
},
["Waycrest Manor - Waycrests Defeated (Alliance)"] = {
267597,
},
["Rejuvenating"] = {
267608,
300409,
},
["Achievement Success"] = {
267613,
270325,
1276229,
},
["Empowering Branch"] = {
267614,
},
["Teleport: Silithus"] = {
269799,
453374,
},
["AI Cast - Destroy Suppression Gate"] = {
267623,
},
["Destroy Suppression Gate"] = {
267624,
},
["Mark of Ash"] = {
267627,
},
["Waycrest Manor - Gorak Tul Approach"] = {
267628,
},
["Magni World Quests"] = {
267630,
},
["Kill Credit: Iron"] = {
267632,
275921,
},
["Strip"] = {
267633,
},
["Nazmir Intro Done"] = {
267635,
},
["Storm Ritual"] = {
267644,
},
["Shadowy Portal - Visual"] = {
267638,
},
["Organ Missiles"] = {
267643,
267646,
},
["Absorbing Azerite"] = {
267647,
268335,
269702,
269704,
277418,
284236,
},
["Knollden Joins the Fight"] = {
267651,
267652,
},
["Grix Working At Forge"] = {
267653,
},
["Grix Working At Anvil"] = {
267658,
281608,
},
["Calling Peon"] = {
267661,
},
["Iron Deposits"] = {
267662,
},
["Knollden's Charge"] = {
267668,
267670,
},
["Winds of War"] = {
269214,
270675,
},
["Claws of Thorns"] = {
267676,
},
["Blinding Mists"] = {
267682,
},
["Azerite Veins"] = {
270673,
270674,
283311,
},
["Chase End Conversation"] = {
267689,
},
["Priscilla Talking Head 1"] = {
267691,
},
["Priscilla Talking Head 2"] = {
267692,
},
["Priscilla Talking Head 3"] = {
267693,
},
["Waycrest Manor - Lady Waycrest Approach Conversation"] = {
267694,
},
["Carry Cannonballs"] = {
267695,
273601,
275815,
},
["Waycrest Manor - Gorak Tul Defeated"] = {
267696,
},
["Arena Leash Area Trigger 100 yds / 80 yds"] = {
267699,
},
["Leash Protection"] = {
267701,
},
["Clonk Credit"] = {
267703,
},
["Fixi Credit"] = {
267704,
},
["Kane Credit"] = {
267705,
},
["Klause Credit"] = {
267706,
},
["Open Coffin"] = {
267758,
271290,
1316958,
1316960,
},
["Taint"] = {
267759,
},
["Warning Ranged Protection"] = {
267760,
},
["Dreadful Axe"] = {
267762,
},
["Struggle"] = {
267764,
},
["Teach Taxi Node: Ferry - Eastpoint Station"] = {
267765,
},
["Brackish Void Base Cosmetic"] = {
267766,
},
["Iron Stores"] = {
267773,
282551,
},
["Arena Leash Area Trigger 70 yds / 50 yds"] = {
267779,
},
["Arcane Haste Missile"] = {
267780,
},
["Xun Xun Question Credit"] = {
267781,
},
["Bristling with the Essence"] = {
267784,
281186,
},
["Dreadful Shot"] = {
267786,
},
["Azerite Corruption"] = {
267788,
267921,
268351,
271960,
272044,
272174,
275981,
276067,
},
["Kul Tiran Rowboat"] = {
267794,
270468,
271202,
277551,
},
["Bot AI Regroup Advert"] = {
267808,
},
["Defense Grid"] = {
267810,
267831,
267832,
267833,
279687,
279692,
},
["Cosmetic Dark Etching"] = {
267811,
267812,
},
["Blood Host"] = {
268099,
268103,
},
["1st Room Occupant"] = {
267814,
},
["Dark Purpose"] = {
268074,
269507,
},
["2nd Room Occupant"] = {
267817,
},
["3rd Room Occupant"] = {
267819,
},
["Nahjeen's Song"] = {
267822,
},
["Azerite Wound"] = {
285629,
},
["Cosmetic - WAHang01 (With Shackles) Breakable"] = {
267827,
},
["Zauljin Bottle"] = {
267828,
},
["Set Keystone Map: Darkheart Thicket"] = {
1237297,
},
["Cave Knockback"] = {
267837,
},
["Mark as Bad"] = {
267843,
1316988,
},
["Salvaged Helmet"] = {
267876,
},
["Woundbinder"] = {
270677,
},
["Concentrated Mending"] = {
272258,
},
["Savior"] = {
270679,
},
["Bracing Chill"] = {
272275,
},
["Ephemeral Recovery"] = {
272570,
272572,
289362,
},
["Swiftness Ward"] = {
267902,
},
["Blessed Portents"] = {
271818,
},
["Synergistic Growth"] = {
272087,
},
["Ping Bilgewater"] = {
267893,
},
["Hindering Cleave"] = {
267899,
},
["Dynamite Trigger"] = {
267900,
},
["Blessing of Ironsides"] = {
267901,
},
["Reinforcing Ward"] = {
267903,
},
["Zombie Appear (DNT)"] = {
267906,
267908,
267909,
267910,
},
["Heart of Azeroth"] = {
271170,
271184,
271378,
275824,
275825,
275828,
277282,
277286,
277336,
277384,
280027,
283189,
285628,
285630,
285649,
285651,
285657,
292125,
292126,
292136,
295053,
296709,
302869,
305260,
305270,
311981,
471443,
1264161,
1264163,
},
["Eternal Guardian"] = {
269351,
269361,
},
["Leatherback Scroll"] = {
267925,
},
["Eat Me!"] = {
267926,
267929,
435132,
435134,
1282210,
},
["Alpha Flagging Area Trigger Script"] = {
267927,
},
["Staff"] = {
267928,
},
["Ferry Departure"] = {
267932,
},
["Summon  Mole Machine"] = {
267936,
},
["Cosmetic Lord Waycrest Knockdown"] = {
267937,
},
["Ping Miranda"] = {
267939,
},
["Urok Dreadtick Burst (DNT)"] = {
267940,
},
["Restart Defenses"] = {
267957,
},
["Next Wind Tunnel: East"] = {
267967,
},
["Next Wind Tunnel: West"] = {
267968,
},
["Intertwined Essence"] = {
267979,
},
["Climb Wall"] = {
268003,
},
["Rending Strike"] = {
268007,
303501,
375937,
442442,
},
["Electrocuted"] = {
413567,
},
["Iron Stores - Can Collect"] = {
268026,
282550,
},
["Abandon Krag'wa the Terrible."] = {
268032,
},
["Burning Souls"] = {
268045,
268047,
},
["Teleport to Nazmir"] = {
268064,
274186,
},
["Cancel Summons (DNT)"] = {
268066,
284562,
284607,
287445,
287452,
},
["Tell Cesi to Move into Cove"] = {
268073,
},
["Aura of Apathy"] = {
268077,
268080,
},
["Cleansing Purge"] = {
268089,
269051,
279200,
},
["Commune"] = {
268094,
424689,
424696,
424748,
424749,
424884,
424885,
427386,
427396,
430931,
436699,
},
["Error - Too Much Iron"] = {
268096,
},
["Error - No Iron to Collect"] = {
268101,
},
["Aura of Thorns"] = {
268122,
268125,
268126,
},
["Waning Strength"] = {
268140,
268144,
},
["Cleanup Rope Cannnon"] = {
268153,
},
["Carry Treasure Chest (Zandalari, Iron)"] = {
268158,
},
["Rope Cannon"] = {
268167,
},
["Ritual Tormenting"] = {
268170,
268672,
},
["Tormenting Ritual"] = {
268171,
268673,
},
["Carry Gold Nugget (Large)"] = {
268172,
},
["Void Reaver"] = {
268175,
},
["Carry Statue (Mogu Golden)"] = {
268179,
},
["Wind Ritual"] = {
268195,
274440,
297981,
298006,
},
["Hatch Green Eggs"] = {
268199,
},
["Hatch Brown Eggs"] = {
268200,
},
["Read Scrolls"] = {
268205,
},
["Grim Portal"] = {
268208,
},
["Witness Vision of the Past"] = {
268369,
268371,
},
["General Trigger 'A\" (Self and Summons - 50 Yds)"] = {
268213,
},
["Rockchain"] = {
268215,
},
["Dig in Sand"] = {
268225,
},
["Carry Treasure Chest (Zandalari, Gold)"] = {
268227,
},
["Crimson Swipe"] = {
268230,
},
["Recording Location"] = {
268232,
},
["Nazmani Messenger Bat"] = {
268235,
268410,
},
["Shipbreaker Storm"] = {
268236,
},
["Shout Down"] = {
268240,
1214144,
1214213,
},
["First Mate Jamboya"] = {
268241,
},
["Uldir Defensive Beam"] = {
268245,
269827,
274921,
275228,
275441,
277717,
277742,
277961,
277973,
280436,
281412,
281642,
281644,
284632,
284633,
},
["Outside Arena"] = {
268247,
268269,
},
["Summon Stalker that Pings Summoner"] = {
268249,
},
["Phase 2"] = {
268251,
1224404,
1224405,
},
["Summon Spawn of G'huun"] = {
268262,
268266,
268268,
271813,
},
["Wracking Bolt Ping"] = {
268272,
},
["Deep Smash"] = {
268279,
},
["Strength of Purity"] = {
268286,
},
["Recovering Dog Tags"] = {
268295,
},
["Bite Quartermaster"] = {
268297,
},
["Start Wave Event"] = {
268302,
},
["Shoo!"] = {
268303,
407808,
445247,
},
["Dropping"] = {
268304,
},
["Discordant Cadenza"] = {
268306,
268307,
},
["Shifting Guise"] = {
268312,
274305,
},
["Raptor Devour"] = {
268313,
},
["Flight of the Bumblebees"] = {
268330,
268331,
268333,
268334,
},
["Cosmetic - WAHang01 (With Shackles + Chain) Breakable"] = {
268342,
},
["Bounding Retreat"] = {
269036,
272418,
},
["Tape"] = {
268349,
},
["Fury of the Sea"] = {
268350,
},
["NLC Game Object Test"] = {
268360,
},
["Flying?"] = {
268372,
},
["Flying is Hard"] = {
268374,
},
["Ping Dread Captain"] = {
268383,
},
["Abandon Quest: Out Like Flynn"] = {
268384,
},
["Contagious Remnants"] = {
268385,
},
["Activate Extractor"] = {
268389,
285835,
285853,
},
["Mental Assault"] = {
296537,
},
["Reverse Cast Ride Vehicle, Seat 3"] = {
268396,
},
["Template Secondary Stat Proc"] = {
268399,
},
["Template Secondary Stat Buff"] = {
268400,
},
["Template Primary Stat Proc"] = {
268401,
},
["Template Primary Stat Buff"] = {
268402,
},
["Ride Landing Craft"] = {
268407,
272323,
},
["Shrinking-Shot Hand Cannon"] = {
268409,
},
["Shrinking-Shot"] = {
268411,
},
["Power Through"] = {
268415,
268417,
473214,
},
["Sand Blaster"] = {
268422,
},
["Landing Craft - Eject"] = {
268425,
},
["Vehicle - Switch to Seat 7"] = {
268426,
},
["Summon Victoria"] = {
268430,
},
["Azerite Fortification"] = {
268435,
270658,
270659,
},
["Stormstriker's Crossbow"] = {
268436,
},
["Impassive Visage"] = {
268437,
270117,
270654,
},
["Beneficial Vibrations"] = {
268439,
},
["Range Check Prevention"] = {
268442,
},
["Dread Volley"] = {
268928,
268933,
268944,
273557,
273558,
273660,
273661,
273662,
273663,
279568,
},
["Lingering Blight"] = {
268450,
},
["Wave 1 Start"] = {
268451,
},
["Shrapnel Ping"] = {
268457,
272604,
},
["Thirst for Adventure"] = {
268462,
},
["Thirst for Treasure"] = {
268464,
},
["Possession Bolt"] = {
268465,
268470,
},
["Thirst for Brew"] = {
268468,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Loot - Boss 01"] = {
268471,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Prompt - Boss 01"] = {
268472,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Loot - Boss 02"] = {
268476,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Prompt - Boss 02"] = {
268477,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Loot - Boss 03"] = {
268478,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Prompt - Boss 03"] = {
268479,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Loot - Boss 04"] = {
268480,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Prompt - Boss 04"] = {
268481,
},
["Summon Escortees"] = {
268482,
},
["Throw Log"] = {
268483,
},
["Equip Mask"] = {
268485,
},
["Ol' Bonebite"] = {
268490,
},
["Pickaxe"] = {
268499,
277865,
},
["Viper's Venom"] = {
268501,
268552,
},
["Galewind Chimes"] = {
268518,
},
["Bargain For Power"] = {
268519,
},
["Relic of the Makers"] = {
268520,
},
["Troll Intimidator"] = {
268521,
},
["Primalist's Kelpling"] = {
268522,
},
["Sound Barrier"] = {
268532,
314323,
314332,
314384,
},
["Want For Nothing"] = {
268534,
},
["Best In Show"] = {
268536,
},
["Azerite Empowerment"] = {
268539,
268632,
280769,
},
["Exposure"] = {
268547,
},
["Luminous Honey Jar"] = {
268558,
},
["Rikal's Ritual Beads"] = {
268567,
},
["Prevent Fleeing"] = {
268582,
},
["Interactable Info"] = {
268585,
},
["Blade Combo"] = {
268586,
268587,
268589,
268590,
268591,
269503,
1303205,
},
["Longstrider"] = {
268594,
270621,
270653,
},
["Bulwark of the Masses"] = {
270655,
270656,
270657,
309366,
},
["Gemhide"] = {
268596,
270576,
270579,
},
["Vampiric Speed"] = {
268599,
269238,
269239,
270652,
434029,
},
["Self Reliance"] = {
268600,
270660,
270661,
309352,
},
["Master's Sight"] = {
268602,
},
["Goblin Catalyzer"] = {
268607,
},
["Potency Manipulator"] = {
268609,
},
["Bilefang Poison"] = {
268611,
},
["Dozebug Curse"] = {
268612,
},
["Parafly Magic"] = {
268613,
},
["Swell of Voodoo"] = {
268616,
},
["Heavily Injured"] = {
268618,
},
["Diemetradon Frenzy"] = {
268619,
},
["PH Verse Buff - Zuldazar"] = {
268622,
},
["Shark's Bite"] = {
268623,
},
["1st Room Occupant Smoke Bomb"] = {
268625,
},
["Summon Driller"] = {
268626,
},
["Red Queen - Room One"] = {
268631,
284585,
},
["2nd Room Occupant Smoke Bomb"] = {
268634,
},
["3rd Room Occupant Smoke Bomb"] = {
268636,
},
["Red Queen - Room Two"] = {
268637,
284587,
},
["Red Queen - Room Three"] = {
268638,
284592,
},
["Combat Check Fail"] = {
268639,
},
["Combat Check"] = {
268640,
},
["Ranishu Swarmshooter"] = {
268642,
269038,
},
["Combat Check Pass"] = {
268644,
},
["Wave 2 Start"] = {
268646,
},
["Ranishu Swarm"] = {
268647,
},
["Flame Light"] = {
268648,
},
["Wrath of Storms"] = {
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
},
["Burn Canoe"] = {
268666,
},
["Portal to Beyond"] = {
268674,
268685,
},
["Wave 3 Start"] = {
268675,
},
["Sansfishing Pole"] = {
268692,
},
["Zul Reveal"] = {
268693,
268738,
},
["Summon Black Sheep"] = {
268694,
},
["Feed Hyena"] = {
268695,
268802,
},
["Offer Treat"] = {
268696,
354098,
},
["Cancel Summon: Black Sheep"] = {
268697,
},
["Spawn Gunpowder"] = {
268698,
},
["Hub Tour Conversation 04"] = {
268699,
},
["Trigger Dive Bomb"] = {
268711,
},
["Bag of Bombs"] = {
268712,
},
["Ride Jamboya's Boat"] = {
268716,
268881,
},
["NOT USED"] = {
272714,
276706,
319936,
319939,
323410,
325023,
327890,
327892,
327894,
330020,
330061,
330074,
333908,
339972,
340112,
438768,
460616,
},
["Jamboya's Boat"] = {
268720,
},
["Summon First Mate Jamboya Guardian"] = {
268731,
},
["Send Event - Pirates Swim to Boat"] = {
268733,
},
["Horde Attack"] = {
268750,
275098,
},
["Despawn Victoria"] = {
268751,
},
["Conversation: Enter Harbormaster's Office"] = {
268759,
},
["Whirling Torrent"] = {
268779,
},
["Jump off Ship"] = {
268770,
},
["Despawn Victoria & Taelia"] = {
268773,
},
["Unstable Ordnance"] = {
268963,
268976,
268986,
268995,
},
["Amani Battle Armor"] = {
268776,
},
["Scooping"] = {
268782,
},
["Eject Captain From Ship"] = {
268784,
},
["Launch  Spear"] = {
268794,
},
["Carry Grain Sack"] = {
268799,
279563,
1232067,
},
["Sharp Fang"] = {
268803,
},
["Spiritual Hammer"] = {
268807,
268809,
268813,
},
["Unstable Mutation"] = {
409876,
},
["Drustvar Dungeon WQ Controller"] = {
268814,
},
["Azerite Channel"] = {
268817,
},
["Quick Slash"] = {
268818,
},
["Fearful Aura"] = {
268819,
},
["Waycrest Manor - WQ Conversation 01 (Alliance)"] = {
268823,
},
["Waycrest Manor - WQ Conversation 02 (Alliance)"] = {
268824,
},
["Rejuvenating Breath"] = {
268826,
268848,
269498,
},
["Waycrest Manor - WQ Conversation 03 (Alliance)"] = {
268827,
},
["Waycrest Manor - WQ Conversation 01 (Horde)"] = {
268829,
},
["Collecting Milk"] = {
276716,
},
["Waycrest Manor - WQ Conversation 02 (Horde)"] = {
268832,
},
["Conversation: Cyrus Scene"] = {
268834,
},
["Waycrest Manor - WQ Conversation 03 (Horde)"] = {
268835,
},
["Dark Ailment"] = {
268837,
},
["Dynamite Backpack"] = {
268838,
},
["Milked"] = {
268840,
},
["Temp Phase Aura (DNT)"] = {
268841,
},
["Wrong Goat!"] = {
268845,
},
["Echo Blade"] = {
268846,
473261,
},
["Despawn Taelia"] = {
268847,
},
["Versatile Navigation"] = {
268854,
268855,
268856,
268878,
},
["Corrupted Blood Clone"] = {
268853,
268871,
268875,
279675,
279694,
},
["Swift Wing"] = {
268857,
},
["Waycrest Manor - WQ Conversation 03 Outro (Horde)"] = {
268859,
},
["Waycrest Manor - WQ Conversation 03 Outro (Alliance)"] = {
268860,
},
["Visual Test Dummy"] = {
268862,
},
["Waycrest Manor - WQ Conversation 02 Outro (Horde)"] = {
268864,
},
["Waycrest Manor - WQ Conversation 02 Outro (Alliance)"] = {
268866,
},
["Ping Jamboya Guardian"] = {
268868,
},
["Waycrest Manor - WQ Conversation 01 Outro (Horde)"] = {
268869,
},
["Waycrest Manor - WQ Conversation 01 Outro (Alliance)"] = {
268870,
},
["Bridge FX"] = {
268874,
},
["Bridge"] = {
268876,
},
["Jamboya's Treasure (On Boat)"] = {
268882,
},
["Flute Playing"] = {
268883,
268885,
333270,
409872,
},
["Bone Chilling Roar"] = {
268886,
},
["Quick Navigation"] = {
268887,
268888,
268893,
268895,
},
["Marie's Package Collected"] = {
268889,
},
["Masterful Navigation"] = {
268898,
268899,
268900,
268902,
},
["Deadly Navigation"] = {
268904,
268905,
268906,
268908,
},
["Stalwart Navigation"] = {
268910,
268911,
268912,
268914,
},
["Summon First Mate Jamboya"] = {
268920,
274170,
},
["Pick Up Treasure"] = {
268929,
},
["Quaking Leap"] = {
268932,
268936,
392087,
392088,
435455,
435461,
435511,
435512,
435731,
435733,
435758,
435762,
1303323,
1303324,
1303325,
1303326,
1303327,
1303328,
},
["First Mate Jamboya Spawn - Treasure Check"] = {
268937,
},
["Quartermaster Tulmac Spawn - Treasure Check"] = {
268939,
},
["Jukanga the Snitch Spawn - Treasure Check"] = {
268941,
},
["Gunner Bosanya Spawn - Treasure Check"] = {
268943,
},
["Summon Quartermaster Tulmac"] = {
268946,
274181,
},
["Defend Rear"] = {
268947,
},
["Summon Gunner Bosanya"] = {
268957,
274185,
},
["Summon Jukanga the Snitch"] = {
268961,
274183,
},
["Planting Seeds"] = {
268962,
398599,
418615,
},
["Tidespray Linen Net"] = {
268982,
},
["Hooked Deep Sea Net"] = {
268983,
},
["Earthen Claw"] = {
268967,
268974,
},
["Carry Gold Nugget (Large) - Anim Kit Upper Body"] = {
268968,
},
["Soulreaping Totem Periodic"] = {
268977,
269074,
},
["Soulreaping Totem"] = {
269060,
269084,
},
["Cannon Sequence"] = {
268981,
286326,
286387,
},
["Camp Lastwind Entrance"] = {
268992,
},
["Skeletons Join Vulpera"] = {
268997,
},
["Defend Left"] = {
269000,
},
["Defend Right"] = {
269004,
},
["Controlling Cannon"] = {
269008,
},
["Summon Meat"] = {
269013,
269018,
269019,
269020,
269024,
269025,
269026,
269027,
},
["Defend Active Aura"] = {
269016,
},
["Crystallized Honey"] = {
269017,
},
["Waken the Void"] = {
269094,
269095,
},
["Raptor Spawn Splash"] = {
269023,
},
["Cyrus Guardian Aura"] = {
269028,
},
["Clear the Deck"] = {
269029,
281579,
},
["Genn Guardian Aura"] = {
269030,
},
["Heavy Ordnance"] = {
273710,
273715,
441960,
441990,
442421,
442440,
442452,
442531,
464212,
},
["Player Clone"] = {
269041,
269042,
361669,
},
["Claimed"] = {
269043,
269626,
272575,
273024,
},
["Experimental Concoction"] = {
269045,
376193,
},
["Blazing Toss"] = {
269047,
269048,
269052,
269061,
269070,
},
["Sand Explosion"] = {
269049,
296432,
},
["Find Cyrus Objective Complete"] = {
269054,
},
["Dazar Pre-fight Visual"] = {
269055,
},
["Zul Shadowform"] = {
269058,
},
["Jamboya's Treasure (On Land)"] = {
269059,
},
["Monelite Skeleton Key"] = {
269064,
},
["Scroll of Unlocking"] = {
269063,
269065,
},
["Viq'Goth's Wrath"] = {
269073,
277528,
277529,
277534,
},
["Zul->Dazar Shadow Channel"] = {
269077,
},
["Enlisted"] = {
269083,
282559,
289954,
},
["Void Lash Missile"] = {
269098,
},
["Rod of Tides"] = {
269101,
269102,
269277,
269307,
276701,
278788,
},
["Quest Bang - Zone Choice Map"] = {
269105,
274053,
1235365,
},
["Scouting Map - Choice Complete"] = {
269106,
},
["Kick Nest"] = {
269109,
367358,
367407,
367408,
367409,
},
["Orb of Corruption Soak Visual"] = {
269113,
269114,
269117,
},
["Cosmetic Missile Transform (Lady Waycrest)"] = {
269118,
},
["Cosmetic Beguiled"] = {
269121,
},
["Belt Enchant: Miniaturized Plasma Shield"] = {
269126,
},
["Throw Pickaxe"] = {
269125,
269127,
460288,
460289,
460290,
},
["Cosmetic Beguiling Villager Channel"] = {
269128,
},
["Accumulated Charge"] = {
269129,
1215774,
},
["Ancient Mindbender"] = {
269309,
},
["Bonebeak Egg Trigger"] = {
269141,
},
["Adam's Clone Test"] = {
269147,
},
["Call of the Stromgarde Fallen"] = {
269148,
269152,
269161,
269165,
269166,
269167,
269171,
269173,
269280,
269283,
269284,
269285,
269286,
269287,
269288,
},
["Carry Hay Bale"] = {
269149,
},
["Cosmetic - Lloyd with Leonard"] = {
269150,
},
["Cosmetic Witch Frog Usage"] = {
269151,
},
["Travel to Vol'dun"] = {
269154,
273827,
},
["Fire Puddle"] = {
269155,
269402,
},
["Rope Sea Mine"] = {
269156,
},
["Zul Animate State"] = {
269157,
},
["Summon Slide Bunny"] = {
269160,
},
["Jagged Hew"] = {
269169,
293089,
},
["Cosmetic - Osprey Take-Off"] = {
269175,
},
["Ping Eggs"] = {
269178,
},
["Portal Effect: Zuldazar"] = {
269181,
271203,
292890,
},
["Titan Translocator"] = {
269183,
295439,
318381,
318384,
},
["Holographic Horror Projector"] = {
269186,
},
["Client Scene: A Nation Divided"] = {
269191,
},
["Summon Grunt"] = {
269197,
},
["Summon Axe Thrower"] = {
269198,
},
["Summon Shaman"] = {
269199,
278964,
},
["Summon Wolf Raider"] = {
269200,
},
["Create Beetle"] = {
269202,
},
["Fire Sprayer"] = {
269206,
},
["Cosmetic Cut Up"] = {
269213,
},
["Abandon - 51170"] = {
269215,
},
["Cosmetic Cooking Fire"] = {
269216,
},
["Feed Rakataka"] = {
269219,
269223,
},
["Summon Gallywix"] = {
269224,
},
["Hunting Leap"] = {
269230,
269231,
269232,
270500,
270502,
270503,
277802,
277804,
277805,
1303039,
1303155,
1310473,
1314883,
1314884,
1314885,
},
["Rowing (Right)"] = {
269236,
269240,
},
["Righteous Bastion"] = {
269245,
},
["Andre Zaren"] = {
269263,
},
["Andre Zaren Cancel"] = {
269264,
},
["Vantus Rune: Taloc"] = {
269268,
269276,
},
["Vantus Rune: MOTHER"] = {
269269,
269405,
},
["Vantus Rune: Zek'voz"] = {
269270,
269407,
},
["Vantus Rune: Fetid Devourer"] = {
269271,
269408,
},
["Vantus Rune: Vectis"] = {
269272,
269409,
},
["Vantus Rune: Zul"] = {
269273,
269411,
},
["Vantus Rune: Mythrax"] = {
269274,
269412,
},
["Vantus Rune: G'huun"] = {
269275,
269413,
},
["Caught in a Bear Trap"] = {
269290,
},
["Blood Visages"] = {
269291,
269292,
},
["Cosmetic - Trap Armed"] = {
269294,
},
["Shared Event"] = {
269296,
},
["Swashbuckler"] = {
269297,
438036,
},
["Oil Spray"] = {
269304,
269306,
331140,
331143,
331158,
331159,
},
["Contaminant"] = {
269308,
270627,
},
["Keula's Farewell"] = {
269311,
},
["Final Blast"] = {
269314,
},
["Horse"] = {
269316,
},
["Summon Riding Wolf"] = {
269317,
},
["Covered in Oil"] = {
346523,
},
["Quest Credit AOE Backup"] = {
269326,
269327,
},
["Water  Channel"] = {
269329,
},
["Harvesting Timber"] = {
269331,
},
["Summon Treant"] = {
269333,
},
["Doug Test - Client Scene Test"] = {
269337,
},
["Cancel - Keula's Helper"] = {
269339,
},
["Seize the Initiative"] = {
269343,
},
["Summon Trike"] = {
269348,
},
["Summon All"] = {
269350,
},
["Brazier"] = {
269353,
},
["Trike Guardian Aura"] = {
269354,
},
["Eitrigg Guardian Aura"] = {
269356,
},
["Gallywix Guardian Aura"] = {
269358,
},
["Floor FX"] = {
269362,
269363,
},
["Cosmetic Rotten Feast"] = {
269364,
},
["Devour Feast"] = {
269367,
},
["Knife Juggling"] = {
269370,
},
["Feast Pings Raal"] = {
269371,
},
["Witch Boss Dead Phase Exclusion Aura Cancel"] = {
269374,
},
["Witch Boss Dead Phase Exclusion Aura"] = {
269375,
},
["Spike Pattern Controller"] = {
269377,
},
["Long Night"] = {
269379,
269380,
270611,
389781,
},
["Bridge Creation FX"] = {
269388,
},
["Carrying Feast"] = {
269398,
},
["Place Feast"] = {
269400,
},
["Manning a Cannon"] = {
269403,
283765,
},
["Feast Ping Revelers"] = {
269404,
},
["Cleanup Event"] = {
269410,
},
["Steam Hiss"] = {
269417,
},
["Honorable Combatant's Plate Gauntlets"] = {
269421,
},
["Honorable Combatant's Plate Boots"] = {
269424,
},
["Vacuum Swirl"] = {
269427,
},
["Fire Puddle - UNUSED"] = {
269428,
},
["Gryphon Ride Periodic Energize Trigger"] = {
269436,
},
["Gryphon Grip Periodic Controller Aura"] = {
269437,
},
["Gryphon Ride Grip Aura"] = {
269438,
},
["Fire Starter"] = {
309983,
},
["Eye of Sethraliss"] = {
269443,
1225647,
1225650,
1225651,
},
["Honorable Combatant's Plate Greaves"] = {
269444,
},
["Gryphon Buck"] = {
269445,
},
["Honorable Combatant's Plate Waistguard"] = {
269448,
},
["Honorable Combatant's Plate Armguards"] = {
269451,
},
["Honorable Combatant's Shield"] = {
269458,
},
["Honorable Combatant's Cutlass"] = {
269464,
},
["Honorable Combatant's Deckpounder"] = {
269470,
},
["Honorable Combatant's Shanker"] = {
269476,
},
["Honorable Combatant's Polearm"] = {
269479,
},
["Flutterby Catcher"] = {
269482,
277376,
277402,
277433,
278562,
},
["Hearth"] = {
269483,
},
["Bronc Buster"] = {
269491,
},
["Pull the Reins"] = {
269492,
368621,
},
["Jungle Web Victim Freed"] = {
269499,
},
["Conversation and Summons"] = {
269500,
},
["Volatile Rat"] = {
269501,
},
["Honorable Combatant's Leather Treads"] = {
269516,
},
["Honorable Combatant's Leather Gauntlets"] = {
269519,
},
["Honorable Combatant's Leather Leggings"] = {
269522,
},
["Honorable Combatant's Leather Waistguard"] = {
269525,
},
["Honorable Combatant's Leather Armguards"] = {
269528,
},
["Honorable Combatant's Mail Treads"] = {
269531,
},
["Honorable Combatant's Mail Gauntlets"] = {
269534,
},
["Honorable Combatant's Mail Leggings"] = {
269537,
},
["Honorable Combatant's Mail Waistguard"] = {
269540,
},
["Honorable Combatant's Mail Armguards"] = {
269543,
},
["Honorable Combatant's Bow"] = {
269552,
},
["Torment of Torments"] = {
269555,
},
["Shout out"] = {
269557,
},
["Feathery Spellthread"] = {
279184,
},
["Discreet Spellthread"] = {
269559,
279183,
},
["Bindings of Fate"] = {
269561,
270649,
270650,
},
["Teleport to Gorak Tul"] = {
269562,
},
["Healing Way"] = {
269567,
},
["Striker's Grace"] = {
269570,
},
["Drink Kul Tiran Cup"] = {
269572,
281876,
},
["Teleport to Organ Room"] = {
269573,
},
["Abandon Q:51229"] = {
269574,
},
["Summon Dark Iron Elementalist"] = {
269575,
},
["Anchors Aweigh!"] = {
269580,
},
["Kill Credit: Report to Anduin"] = {
269581,
},
["Placeholder: Vision of Sailor's Memory"] = {
269582,
},
["Summon Goblin"] = {
269584,
},
["Grub Stomp"] = {
269586,
269589,
274726,
274727,
},
["Repair Parts"] = {
269588,
269948,
},
["Meteoric Flare"] = {
269594,
270647,
},
["Honorable Combatant's Satin Cloak"] = {
269596,
},
["Honorable Combatant's Satin Boots"] = {
269599,
},
["Honorable Combatant's Satin Mittens"] = {
269602,
},
["Honorable Combatant's Satin Pants"] = {
269605,
},
["Honorable Combatant's Satin Belt"] = {
269608,
},
["Honorable Combatant's Satin Bracers"] = {
269611,
},
["Wind's Redemption Abandoned"] = {
269614,
},
["Hexing"] = {
269615,
},
["Zul Summon Visual"] = {
269619,
269623,
},
["Pick Onion"] = {
269620,
},
["Invigorating Brew"] = {
270639,
},
["Azerite Blast"] = {
269630,
269631,
272032,
272033,
272736,
274734,
281441,
281451,
281458,
283211,
283362,
283384,
298207,
},
["Weighing Anchor"] = {
269646,
},
["Tell Cleardawn and Webb to go into the Woods"] = {
269653,
},
["Fresh Cookies"] = {
269654,
270676,
},
["Pathogen Bomb"] = {
269676,
},
["Crack"] = {
270539,
},
["Azerite - Poor Loot"] = {
269685,
283255,
},
["Player Force Cast - Azerite Poor Loot"] = {
269687,
270333,
},
["Rain of Toads"] = {
1257155,
1257156,
1257158,
},
["Azerite - Rare Loot"] = {
269694,
},
["Azerite - Poor Loot, Current Target"] = {
269695,
},
["Azerite - Uncommon Loot"] = {
269697,
},
["Oil Alert"] = {
269699,
},
["Ping Golems"] = {
281046,
281047,
},
["Stonestorm"] = {
269706,
},
["Azerite - Common Loot, Current Target"] = {
269707,
},
["\"Magic\" Dust"] = {
269708,
},
["Azerite - Uncommon Loot, Current Target"] = {
269709,
},
["Azerite - Rare Loot, Current Target"] = {
269710,
},
["Basement Sanctuary"] = {
269714,
},
["Honorable Combatant's Sorcerous Scepter"] = {
269715,
},
["PH Crit Buff - Zuldazar 2"] = {
269717,
},
["Honorable Combatant's Discombobulator"] = {
269724,
},
["Honorable Combatant's Stormsteel Destroyer"] = {
269727,
},
["Teleport to Drustvar"] = {
269730,
},
["Honorable Combatant's Intuitive Staff"] = {
269734,
},
["Alpha Predator"] = {
269737,
},
["Event - Spawn Villagers"] = {
269738,
},
["Honorable Combatant's Etched Vessel"] = {
269740,
},
["Cleaning"] = {
269743,
404056,
406949,
406951,
419747,
420363,
430976,
445071,
446761,
467219,
1271602,
},
["Summon Bees!"] = {
269749,
},
["Aromatic Pollen - Dummy Kill Credit"] = {
269750,
},
["Oily Pickup"] = {
269758,
},
["Chilling Flurry"] = {
269763,
269764,
},
["Summon Samuel Williams"] = {
269765,
272447,
},
["Armed Escort"] = {
269772,
},
["Teleport Off Ship"] = {
269775,
281460,
},
["Kaja'mite Boost"] = {
269783,
},
["Blood Wave"] = {
274040,
274050,
1225117,
1225146,
1225156,
1226527,
},
["Soul-Piercing Gaze"] = {
269797,
},
["No Wildfire Cooldown"] = {
269802,
},
["No Wildfire Cooldown Proc Trigger"] = {
269804,
},
["Explosive Corruption"] = {
269805,
277082,
},
["Fungal Infection"] = {
269806,
269809,
269830,
},
["Leave for Lordaeron Queue"] = {
269807,
},
["Wicker Army Client Scene Aura"] = {
269812,
},
["Cancel Grip Checker"] = {
269814,
},
["Periodic Vomit"] = {
269819,
},
["Player Force Cast - Azerite Poor Loot, Demon Creator"] = {
269820,
},
["Azerite - Poor Loot from Empowerment"] = {
269821,
},
["Conversation: Nisha's Bargain"] = {
269826,
},
["Teleport: Thalyssra"] = {
269829,
276290,
},
["Cancel Grip Bar"] = {
269835,
},
["Darting Shank"] = {
269837,
},
["Cookie Quest Started"] = {
269839,
},
["Hold Cookies"] = {
269841,
},
["Hardened Iron"] = {
269851,
},
["Blessing of the Deep"] = {
269854,
},
["Scrap Helper (DO NOT DISPLAY)"] = {
269857,
},
["Scrapper Attunement"] = {
269858,
},
["Teleport to Jaina"] = {
269865,
288627,
},
["Summon Wicker Dog"] = {
269867,
},
["Cosmetic - Vulpera Mining"] = {
269870,
},
["Overpowering Strike"] = {
269882,
274511,
},
["Unbound Power of Zem'lan"] = {
269883,
},
["Residual Viciousness"] = {
269885,
},
["Boiling Time"] = {
269887,
},
["Flailing Punch"] = {
269890,
},
["Spore Cast Picker"] = {
269895,
},
["Embryonic Vigor"] = {
269896,
},
["Nourishing Roots"] = {
269902,
},
["One with the Sea"] = {
269904,
},
["Zul Trash Event State"] = {
269905,
},
["Fungal Bloom"] = {
287545,
287546,
287549,
317502,
320156,
320254,
415297,
415368,
415369,
1222473,
},
["Decaying Mushroom"] = {
269909,
269913,
},
["Drink Warm Milk"] = {
269920,
270466,
},
["Vigilant Defense"] = {
269928,
1257546,
},
["MOTHER's Mayhem"] = {
269929,
280982,
},
["Brennadam Square Phasing"] = {
269933,
},
["Direflame"] = {
269940,
},
["Fish on a Stick"] = {
269944,
},
["Ping Hartman"] = {
269946,
},
["Send General Trigger 90"] = {
269953,
270109,
},
["Hut A Credit"] = {
269959,
},
["Hut B Credit"] = {
269961,
},
["Hut D Credit"] = {
269963,
},
["Hut E Credit"] = {
269964,
},
["Pit of Despair"] = {
269965,
},
["Gripping Repair Parts"] = {
269974,
},
["Destroy Boat Ping"] = {
269982,
},
["Release Repair Parts"] = {
269983,
},
["Kyanite-Laser Embiggener"] = {
269985,
269987,
269989,
269991,
269992,
},
["Standing"] = {
269988,
269990,
},
["Gripping Cannon"] = {
269993,
},
["Release Cannon"] = {
269995,
269997,
},
["Suppression Slam"] = {
270002,
270003,
},
["Fixate on Kisha"] = {
270004,
},
["Defense Barrage"] = {
288753,
},
["Teleport to Zuldazar"] = {
270014,
275049,
279510,
285575,
1321389,
},
["Dust Devils"] = {
270018,
},
["Released Inihibitors"] = {
270016,
},
["Enforcing Strike"] = {
270017,
},
["Witch FX"] = {
270027,
270401,
},
["Beat the Drum"] = {
270031,
270077,
270082,
270093,
270095,
270096,
270097,
270098,
270102,
270105,
270106,
270134,
},
["Spark Trail"] = {
270039,
1222936,
},
["Trampling Leap"] = {
270040,
270043,
275374,
275375,
},
["Summon Spark Bunny"] = {
270041,
},
["Abandon Quest: Lady Katherine's Court"] = {
270046,
},
["Cannon Count"] = {
270048,
},
["Summon Abomination"] = {
270050,
308590,
308591,
308764,
308765,
308766,
308767,
308813,
308820,
312083,
314036,
315108,
318917,
319017,
319020,
338380,
339224,
339242,
339253,
339256,
339361,
340320,
340336,
340877,
342617,
342626,
342637,
342958,
342971,
342972,
342973,
342986,
343136,
343228,
343233,
343253,
343351,
343436,
343917,
345063,
345937,
347166,
347260,
347263,
347599,
385988,
},
["AI Cast - Give Shield"] = {
270055,
},
["Has Shield"] = {
270060,
},
["Hidden Blades"] = {
270061,
270070,
280718,
},
["Kill Credit: Helmet Found"] = {
270072,
},
["Kill Credit: Banner Found"] = {
270074,
},
["Kill Credit: Shield Found"] = {
270076,
},
["Wake Up in Tol Dagor"] = {
270081,
281057,
281332,
},
["Jagged Axes"] = {
270084,
},
["Right-Click"] = {
270101,
},
["Rotting Spore Spawn"] = {
270104,
},
["Rotting Spore Fixate"] = {
270107,
},
["Cosmetic - SitMed and Drink Breakable (Zandalari Bottle)"] = {
270114,
},
["Dead Ringer Cooldown"] = {
270115,
},
["Rotting  Death"] = {
270116,
},
["Smarter than Average"] = {
270118,
},
["Rummage"] = {
270119,
473996,
473997,
},
["Off with their head!"] = {
270124,
},
["Heavy Backhand"] = {
270132,
271448,
277295,
},
["Overwhelming Charge"] = {
270137,
},
["Keen Eye"] = {
270143,
},
["General PVP Damaged Aura"] = {
270144,
},
["Ping Raven"] = {
270147,
},
["Door FX"] = {
270154,
},
["Soul Pillar"] = {
270158,
270159,
},
["The Siren's Call: Teleport 1"] = {
270164,
},
["Summon Ravenous Grouper"] = {
270172,
},
["The Siren's Call: Play Scene"] = {
270175,
280060,
},
["Magni Teleport In"] = {
270180,
},
["One Hundred Strikes"] = {
270190,
270191,
},
["Portal Effect: Silithus"] = {
270192,
278490,
},
["Bubble Totem"] = {
297902,
},
["Elemental Bindings"] = {
297713,
},
["GG-118 Micro-Jetpack"] = {
270198,
296420,
296426,
},
["Fear of Rats"] = {
270211,
},
["No NPC Damage Below 75%"] = {
270214,
},
["No NPC Damage Below 50%"] = {
270216,
},
["No NPC Damage Below 25%"] = {
270217,
1299008,
},
["Blood Dissolve"] = {
270218,
281563,
},
["Double Jab"] = {
270219,
270220,
},
["No NPC Damage Below 5%"] = {
270221,
281961,
},
["Shadows of Death"] = {
270223,
},
["Blood Ravager"] = {
270225,
270321,
270326,
270337,
307521,
307523,
307526,
},
["Trigger Conversation Bunny"] = {
270226,
},
["Ping Nisha"] = {
270228,
},
["Ride Wagon"] = {
375603,
1235621,
},
["Magni Communication"] = {
270230,
},
["Vile Ward"] = {
298020,
},
["Desummon Sam Williams"] = {
270240,
},
["Desummon Taelia"] = {
270242,
},
["Desummon Brother Pike"] = {
270243,
},
["Shadowrend"] = {
270244,
},
["Riding a Drill"] = {
270268,
},
["Deployable Attire Rearranger Cosmetic"] = {
270274,
},
["Conversation: Friends in Strange Places"] = {
270275,
},
["Purification Beam"] = {
270284,
},
["Blood Storm"] = {
270288,
1330867,
1331075,
},
["Witch Ground FX"] = {
270291,
},
["Stabbed, Ghostly"] = {
270294,
},
["Interdimensional Companion Repository Cosmetic"] = {
270307,
},
["Summon Holographic Bear"] = {
270309,
},
["Stand Loop"] = {
270311,
},
["Azerite Precast"] = {
270314,
},
["Quill Rain"] = {
270316,
270435,
},
["Summon Sea Mine"] = {
270317,
270319,
},
["Pheromone Bomb"] = {
270327,
271015,
},
["Snake Eater"] = {
270324,
},
["Summon Holographic Cat"] = {
270344,
},
["Summon Holographic Wolf"] = {
270345,
},
["Summon Holographic Raptor"] = {
270346,
},
["Summon Holographic Chicken Mech"] = {
270347,
},
["Destroy Dead Ringer"] = {
270350,
},
["Distancing Strike"] = {
270358,
270359,
},
["Swing Drill"] = {
270364,
},
["Goblin Grinder"] = {
270375,
270376,
},
["Sundering Strike"] = {
270378,
307577,
316859,
376429,
377900,
390548,
390718,
390720,
390721,
390724,
411439,
},
["Whirling Pick"] = {
270379,
271441,
},
["Zul Pre Boss 2 Convo"] = {
270382,
},
["Summon Ai'twen"] = {
270384,
270389,
},
["Lightcrystal"] = {
297227,
297259,
},
["Summon Ai'twen, Reset"] = {
270391,
},
["Play RTC: SSC"] = {
270393,
},
["Prisoner Wagon Visual"] = {
270396,
},
["Spirit Waters"] = {
297903,
},
["Unleashed Roots"] = {
297595,
},
["Bladed Leaves"] = {
270404,
},
["Fire Grenade"] = {
270418,
},
["Temple Defense Started"] = {
270420,
},
["On Land"] = {
270426,
},
["Death Phase"] = {
297169,
},
["Winter's Kiss - Quest Kill Credit"] = {
270441,
},
["Nourishing Mixture"] = {
270442,
277288,
},
["Kill Credit: Speak to James"] = {
270446,
},
["Growing Corruption"] = {
270447,
},
["Inquisitor's Strike"] = {
270448,
},
["Hag Channel Omni"] = {
270452,
},
["Rending Thrust"] = {
270458,
},
["Stone Eruption"] = {
273772,
273773,
377394,
387045,
},
["Seismic Force"] = {
375015,
378053,
},
["Decrepit Touch"] = {
270469,
},
["Zul'jin Statue Spell"] = {
270470,
},
["Summon Footman"] = {
270472,
},
["Serrated Arrows"] = {
270473,
418009,
},
["Spirit Missile"] = {
270475,
1214659,
1214661,
1214671,
1214788,
1214824,
1214825,
1214856,
1214858,
1214859,
1214881,
1214888,
1214901,
1214978,
1214979,
1214981,
1214982,
1215035,
1219156,
1219159,
1219160,
1219168,
1219169,
1219170,
},
["Warbanner"] = {
270477,
},
["Mighty Strike"] = {
270478,
},
["Demonfire"] = {
1232612,
1232641,
1232701,
},
["Violent Lunge"] = {
270482,
270485,
},
["Serrated Steel"] = {
270486,
},
["Severing Blade"] = {
270487,
},
["Winter's Kiss - Switch"] = {
270512,
},
["Seismic Upheaval"] = {
270514,
334338,
334498,
337595,
342569,
},
["Azerite Barrage"] = {
456896,
456897,
456977,
},
["Quest Start"] = {
270517,
416858,
426093,
426129,
426140,
426165,
432022,
433233,
436876,
},
["Paratrooper Spawn"] = {
270518,
},
["Move Ashton to proper phase"] = {
270519,
},
["Akunda's Bite - Switch"] = {
270521,
},
["Akunda's Bite - Quest Kill Credit"] = {
270522,
},
["51402 Outro"] = {
270523,
},
["Head Chop"] = {
270524,
},
["Gary's Hearthstone"] = {
270525,
},
["Portal Effect: Kul'tiras"] = {
270530,
},
["Magni Intro"] = {
270534,
270541,
274757,
},
["Azeroth Stabbed"] = {
270537,
},
["Book-nado"] = {
270540,
277520,
},
["Cursed Bite"] = {
270546,
},
["Tentacle Emerge"] = {
308349,
316347,
316348,
},
["Fading Veil"] = {
270566,
270567,
},
["Bot Buster Bomb Combine"] = {
270570,
},
["Zandalar Foothold Zone Choice"] = {
270571,
},
["Sea Mine Toss"] = {
270572,
},
["Maintain Summon Talanji's Ride (DNT)"] = {
270573,
},
["Wolfercycle"] = {
270575,
},
["Bubbles Under Water"] = {
270578,
},
["Ping Gryphon for Ride"] = {
270580,
},
["Wide Chomp"] = {
270582,
},
["Champion of Azeroth"] = {
270583,
270584,
270586,
270643,
280712,
280713,
},
["Time Left to Defend"] = {
270587,
},
["Hull Cracker"] = {
270590,
},
["Spiny Leaves"] = {
270594,
},
["Giving Back to Nature: Summon Starving Hornet"] = {
270602,
},
["Summon Demolisher"] = {
270605,
277454,
279586,
300735,
},
["Play Scene: Jaina Procession"] = {
270608,
},
["Toki Talk Intro"] = {
270612,
},
["Storm's Wake"] = {
270616,
},
["Crushing Embrace"] = {
270623,
270624,
270626,
280485,
328429,
328431,
328432,
329197,
329201,
329220,
329222,
329223,
329224,
329225,
329226,
329227,
329228,
334290,
335090,
345429,
},
["Terror from Below"] = {
270625,
279901,
1234397,
},
["Summon Ai'twen Spell U.I."] = {
270629,
},
["Global - 2h Ready"] = {
270630,
},
["Embedded Crystals"] = {
270631,
},
["Embedded Crystal"] = {
270632,
270633,
},
["Summon Ai'twen's Full Gear"] = {
270636,
},
["Foul Tidewater"] = {
270645,
270646,
},
["Summon Ai'twen's Half Gear"] = {
270664,
},
["Arcane Pummeling"] = {
270670,
270671,
},
["Hag Ritual"] = {
270672,
},
["Read Scroll + Talk"] = {
270680,
},
["Calling... Atal'Gral"] = {
270681,
},
["Calling... Harbor"] = {
270683,
},
["Azerite Shard"] = {
270684,
},
["Typhus"] = {
270686,
},
["Entrance Teleport"] = {
270687,
},
["Elevator Teleport"] = {
270688,
},
["Mythrax Teleport"] = {
270689,
},
["G'huun Teleport"] = {
270690,
},
["Zul Despawn Cosmetic Trash"] = {
270692,
},
["Venomous Shiv"] = {
270698,
271329,
},
["Summoned Horror"] = {
270700,
},
["Spirit Whirl"] = {
270718,
},
["Frozen Wave"] = {
288504,
},
["Soul-Bonded Army"] = {
270708,
270709,
},
["Curse-bound Soul Cosmetic"] = {
270710,
},
["Ravenous Buzzards"] = {
270711,
},
["Summon Buzzard"] = {
270713,
270714,
},
["Will of the Corruptor Beam"] = {
270717,
},
["On Boat"] = {
270719,
},
["Teleport to Xibala"] = {
275287,
280214,
},
["Ping Buzzards"] = {
270724,
},
["Camp Goods"] = {
270727,
},
["Soul-Bonded"] = {
270785,
},
["Pirate Garb"] = {
270820,
},
["Cutwater Corsair"] = {
270824,
},
["Drawn to Death"] = {
270829,
},
["Zealous Strike"] = {
270833,
},
["Ride Minecart"] = {
270834,
},
["Sharp Fangs"] = {
270836,
},
["Bilge Rat"] = {
270837,
},
["Dissolve FX"] = {
270841,
},
["Cart Crash"] = {
270842,
459589,
},
["Pearl FX"] = {
270843,
},
["Irontide Raider"] = {
270844,
},
["Jeweled Pincher"] = {
270866,
},
["Lingering Poison"] = {
270869,
},
["Bejeweled"] = {
270870,
},
["Eroded Crust"] = {
270871,
270877,
270879,
},
["Caster Cosmetic"] = {
270873,
},
["Bombard Stromgarde"] = {
270874,
},
["Ferocious Gore"] = {
270878,
279136,
},
["Blacktooth Brawler"] = {
270881,
},
["Channel Lightning"] = {
270890,
},
["Summon Flock"] = {
270899,
270902,
270903,
270904,
270905,
270960,
270961,
270962,
270963,
270964,
},
["Dead Ringer Text Cooldown"] = {
270900,
},
["Sea Weed Offering"] = {
270934,
},
["Big Bada Boom"] = {
270935,
},
["Near Cave"] = {
270936,
},
["R.A.D.A.R."] = {
270938,
270939,
},
["Hide Door"] = {
270953,
},
["Nisha"] = {
270955,
},
["Phasing: Broken Tusk"] = {
270966,
},
["Birthed in Flame"] = {
270969,
},
["Vine Blast"] = {
270970,
},
["Trident Throw"] = {
270972,
},
["Kodo War Beast"] = {
270983,
},
["Boomerang Test"] = {
270985,
},
["Call the Beast"] = {
270987,
},
["Echo of the Call"] = {
270991,
},
["Pirate Up"] = {
270994,
},
["Oil Leak"] = {
270996,
},
["Venture Co. Sea Mine Chain"] = {
271000,
},
["Rocket Landing Scene"] = {
271003,
},
["Rocket Landing Scene Teleport"] = {
271004,
},
["Rejuvenating Torrent"] = {
271006,
271010,
},
["Shadow Whirl"] = {
271007,
271008,
},
["Blightcaller's Easy Death"] = {
271018,
},
["Threatening"] = {
271017,
},
["Summon Wasps!"] = {
271019,
},
["Kill Credit: Loot Potion"] = {
271021,
},
["Change Seats"] = {
271022,
285924,
286475,
287043,
287348,
287834,
322434,
322448,
322456,
322739,
322747,
322748,
333256,
348940,
348944,
348949,
1238809,
1238813,
1238828,
1238829,
1238830,
1238831,
1238832,
1238833,
1238835,
1238837,
},
["Spirit of the Lynx"] = {
271024,
},
["Lynx Fury"] = {
271036,
271043,
},
["Teleport to Gorak Tul Area Trigger"] = {
271039,
},
["Teleport to Basement Area Trigger"] = {
271040,
},
["Eat Standing"] = {
271042,
},
["Passenger"] = {
271044,
},
["Secret Tunnel"] = {
271051,
271056,
},
["Credit - Cairn Kill"] = {
271062,
},
["Carry Scroll Case"] = {
271063,
},
["Cosmetic Crossbow Shot"] = {
271068,
},
["Near Wagon"] = {
271069,
},
["Conch of Dark Whispers"] = {
271071,
},
["Salted Wound"] = {
271077,
},
["Flame Exhausts"] = {
271078,
277587,
277594,
277598,
},
["Cosmetic Focusing Iris Look"] = {
271079,
},
["Cosmetic Organ Missile Transform"] = {
271080,
},
["Cosmetic - Human Male Kul Tiran Spyglass"] = {
271087,
},
["Cleansing Font"] = {
271094,
},
["Rezan's Gleaming Eye"] = {
271102,
271103,
},
["Butcher's Eye"] = {
271105,
},
["Spiking"] = {
271108,
271114,
271186,
272378,
},
["Boulder Drop"] = {
271138,
},
["Escorting Roughneck"] = {
271157,
},
["Retch"] = {
360092,
360450,
360451,
364906,
366087,
},
["Ravaging Leap"] = {
271175,
271178,
313733,
313734,
333739,
442592,
},
["Turtle Drift"] = {
271177,
271179,
},
["Pirate Captain (Green)"] = {
271188,
},
["Pirate Captain (Grey)"] = {
271189,
},
["Unspeakable Presence"] = {
271193,
275724,
},
["Carry Book Stack"] = {
271195,
370041,
1271439,
},
["Explosion Large"] = {
271199,
348750,
397440,
411092,
463024,
},
["Pirate Master Quartermaster/Bos'n"] = {
271200,
},
["Pirate Master Gunner"] = {
271201,
},
["System Override"] = {
271207,
},
["Portal Effect: Kul Tiras"] = {
271208,
},
["Pirate Crew (Bandana, Red)"] = {
271209,
},
["Pirate Crew (Bandana, Black)"] = {
271212,
},
["Full Refill Fuel"] = {
271218,
},
["Dont Interupt Me"] = {
271221,
},
["Siege Up"] = {
271223,
},
["Talanji Dispels Barrier"] = {
271226,
},
["Pirate Crew (Bandana, Blue)"] = {
271228,
},
["Cleansing Chant"] = {
271229,
},
["Footlocker"] = {
271230,
},
["Touch of Death Amplifier"] = {
271232,
271233,
},
["Client Scene: Cyrus and Genn"] = {
271234,
},
["Effigy Credit"] = {
271248,
272430,
},
["Kill Credit + Knockback Explosion"] = {
271251,
},
["Beastly Ritual"] = {
271255,
},
["Uncertainty"] = {
271258,
271260,
271263,
271266,
271267,
},
["Template Stacking Azerite Power"] = {
271259,
271261,
271262,
},
["AI Cast - Ringing"] = {
271264,
317241,
},
["Trolling"] = {
271265,
277350,
277351,
277354,
277355,
},
["Serrated Strike"] = {
271272,
315711,
1247058,
},
["Tell Zallestrasza to Begin"] = {
271275,
},
["Water Barrier"] = {
277769,
},
["QA Visual Debug Enchant"] = {
271277,
},
["Everybody Out!"] = {
271280,
271284,
271311,
271312,
271860,
271861,
271862,
271863,
},
["Lost Relic"] = {
271281,
},
["Golden Strike"] = {
271285,
},
["Treasured Bash"] = {
271286,
},
["Summon Ravenous Crab"] = {
271289,
},
["Flowing Currents"] = {
271293,
271294,
271330,
},
["Cudgel of Gore"] = {
271519,
271636,
271714,
},
["Teleport to Stormsong"] = {
271304,
},
["Cosmetic - SitGround and Drink Breakable (Zandalari Bottle)"] = {
271307,
},
["Flowing Current"] = {
271313,
},
["Cosmetic - Teaching from a Book"] = {
271317,
272187,
292924,
},
["Assault Trooper Collar"] = {
271318,
},
["Get going!"] = {
271320,
},
["Jump 01"] = {
271321,
271322,
271323,
271324,
},
["Jump 02"] = {
271325,
271326,
271327,
271328,
},
["Shadowy Ghost Visual - Sound"] = {
271331,
},
["Rounded Slash"] = {
271332,
},
["Cosmetic - Taking Notes"] = {
271334,
397499,
424726,
},
["Tentacle Spike"] = {
271335,
271336,
271339,
271481,
},
["Cosmetic - Reading over Table"] = {
271364,
},
["Safe Hearthing"] = {
271365,
},
["Cancel Aura: Blind Eye"] = {
271368,
},
["Hearth Shield"] = {
271370,
292182,
},
["Malfunction!"] = {
271372,
271380,
271382,
271385,
271390,
271786,
271787,
271801,
299436,
1213474,
},
["Gate Open"] = {
271375,
},
["Bouquet"] = {
271377,
},
["Shell Game"] = {
271379,
},
["Kill Credit: Question Sister Adrianna"] = {
271383,
},
["Kill Credit: Question Brother Darrel"] = {
271386,
},
["Kill Credit: Question Sister Celicia"] = {
271387,
},
["Kill Credit: Question Brother Alen"] = {
271388,
},
["Horrid Expulsion"] = {
271389,
},
["Travel to Monastery Kill Credit"] = {
271391,
},
["Sprinkling Powder"] = {
271399,
},
["PvP Supply Drop Open"] = {
271400,
},
["Travel to Stormsong Kill Credit"] = {
271402,
},
["Wedding Gift Credit"] = {
271403,
},
["PvP Supply Drop Open - Alliance Wins (Drustvar)"] = {
271404,
},
["Dialog"] = {
271405,
271407,
271408,
271413,
271414,
271415,
271417,
271418,
271419,
271420,
271421,
271422,
271423,
271424,
271425,
271426,
271453,
271454,
271458,
271459,
271460,
275133,
278327,
278329,
278330,
278331,
278333,
278335,
278336,
278337,
278339,
278340,
278342,
278348,
278352,
278358,
278360,
278361,
278362,
278363,
334620,
},
["Torrential Downpour"] = {
271410,
271416,
},
["PvP Supply Drop Open - Horde Wins (Drustvar)"] = {
271427,
},
["Spawn Neutral Crate On Ground"] = {
271429,
},
["Cooled Hearthing"] = {
271431,
},
["Spawn Air Drop (Crate with Parachute)"] = {
271436,
},
["Bomb Drop"] = {
271439,
282730,
282731,
286616,
},
["Shovel Smack"] = {
271442,
273604,
},
["Downward Crash"] = {
271449,
277294,
},
["Select"] = {
271450,
},
["Credit - All Offerings"] = {
271461,
},
["Place Offering Marker"] = {
271463,
},
["Shoot Hand Cannon"] = {
271766,
},
["Discomforting Gaze"] = {
271489,
},
["Create Bot Buster Bomb"] = {
271490,
},
["Create Item: Pendant"] = {
271499,
274735,
},
["Use"] = {
271500,
332130,
366784,
},
["Harvest Slash"] = {
271508,
},
["Scaling By Player Count"] = {
271511,
271533,
271620,
},
["Cosmetic - Carry Sail Canvas"] = {
271518,
},
["Shul-Nagruth Tentacle Visuals"] = {
271520,
},
["Fly to Stormsong Valley"] = {
271530,
},
["Mastery: Grace"] = {
271534,
},
["Crystalline Carapace"] = {
271537,
271538,
271539,
},
["Ablative Shielding"] = {
271542,
271543,
271544,
},
["Blight Resistant Gas Mask"] = {
271541,
},
["Kill Credit: Blockade Cleared"] = {
271549,
},
["Shimmering Haven"] = {
271559,
},
["Upwelling"] = {
271558,
271560,
274963,
274964,
},
["Embalming Fluid"] = {
271563,
1306083,
},
["Splash Fluid"] = {
271566,
},
["Update Interactions - Current Target"] = {
271573,
},
["Wild Shell"] = {
271574,
271575,
},
["Cosmetic - Pest Remover Fireball Always misses"] = {
271576,
},
["One With the Sea"] = {
271584,
},
["Make Loh Go!"] = {
271587,
273013,
273014,
273015,
273016,
273017,
276195,
},
["Summon Loh"] = {
271589,
},
["Queue for Islands (Heroic Difficulty)"] = {
271591,
271592,
},
["Queue for Islands (Mythic Difficulty)"] = {
271593,
271594,
},
["Send Event - Quests Accepted - Shealds"] = {
271597,
},
["Golden Serpent Emerge State"] = {
271598,
},
["Despawn Loh"] = {
271599,
276437,
279626,
},
["Move Forward"] = {
271600,
272080,
},
["Turn Right 30"] = {
271603,
},
["Turn Left 30"] = {
271604,
},
["Turn Right 45"] = {
271606,
},
["Turn Left 45"] = {
271607,
},
["Scroll of Blasting"] = {
271608,
271781,
271938,
292149,
},
["Tentacle Eruption"] = {
271609,
},
["Summon Kul Tiran Combatant"] = {
271610,
},
["Loh, Go!"] = {
271611,
271760,
},
["Credit - Northern Effigy"] = {
271619,
},
["Spread Fire Small"] = {
271621,
},
["Spread Fire Vertical"] = {
271622,
},
["Spread Fire Medium"] = {
271623,
},
["Dummy Aura: Tar Puddle"] = {
271635,
},
["Shul-Nagruth Eye Tentacle Visuals"] = {
271639,
},
["Dummy Aura: Medium Fire Low Slow"] = {
271642,
},
["World - Meteor Unsoaked Visual (Self, Until Cancelled)"] = {
271647,
},
["Dummy Aura: Fire Low Area"] = {
271650,
},
["World - Meteor Soaked Visual (Self, Until Cancelled)"] = {
271651,
},
["Don't Target Me"] = {
271653,
},
["Maw of Shul-Nagruth Death"] = {
271654,
},
["Fel Bobber"] = {
271655,
},
["Outland Fishing"] = {
271656,
271657,
},
["Northrend Fishing"] = {
271658,
271659,
},
["Cataclysm Fishing"] = {
271660,
271661,
},
["Pandaria Fishing"] = {
271662,
271663,
},
["Crab"] = {
271666,
},
["School of Fish"] = {
271667,
},
["Jelly Fish"] = {
271669,
},
["Goal"] = {
271674,
276663,
276664,
292001,
372267,
1295293,
1295331,
1299355,
1299362,
},
["Kul Tiran Fishing"] = {
271675,
271719,
},
["Zandalari Fishing"] = {
271677,
271720,
},
["Dummy Aura: Smoldering Fire"] = {
271680,
},
["Dummy Aura: Tall Vertical Fire"] = {
271687,
},
["Seafarer's Dubloon"] = {
271688,
},
["Dummy Aura: Smoke Plume 2x"] = {
271690,
},
["Shark"] = {
271697,
},
["Failure - Reset Position"] = {
271699,
},
["Ride Wooden Horse"] = {
271704,
},
["Tieing a Prisoner Cosmetic"] = {
271706,
},
["Jaina Talking Head"] = {
271717,
271718,
},
["Dissolve In"] = {
271721,
336481,
336553,
358125,
1223872,
1301414,
},
["Boost Razdunk's Ride"] = {
271722,
},
["Jousting Attack"] = {
271723,
},
["Uprooting Sapling"] = {
271725,
},
["Uproot Sapling Complete"] = {
271727,
},
["Retrieve Cudgel"] = {
271728,
271729,
271864,
271885,
},
["Screeching Halt"] = {
271730,
407831,
407837,
407840,
},
["Push Item"] = {
271733,
},
["Oil Geyser"] = {
271735,
},
["Conversation: Nisha Arrives"] = {
271736,
},
["Commandeer War Machine"] = {
271738,
},
["Tell Zallestrasza to transform"] = {
271739,
},
["Ping Dragon for Ride"] = {
271742,
},
["Brennadam Square Tank Phasing"] = {
271745,
},
["Azerite Explosion"] = {
271748,
271751,
271753,
283718,
},
["Return Home END Aura"] = {
271750,
},
["Soaring Strike"] = {
271754,
},
["Loot up"] = {
271755,
},
["Flightmaster's Essence"] = {
271756,
},
["Azerite Breath"] = {
271757,
},
["Recharge Laser"] = {
271758,
},
["Rocket Reserves"] = {
271761,
},
["Crate"] = {
271767,
271773,
},
["Tantrum Energy Bar"] = {
271771,
},
["Azerite Smash"] = {
271779,
},
["Throw Coins"] = {
271784,
271785,
271796,
1217286,
},
["Sentry Protection"] = {
271789,
},
["Summon Spirit of Zalazane"] = {
271791,
271792,
},
["Concussion Grenade"] = {
271793,
},
["Battle Field Repair"] = {
271797,
271800,
},
["Click"] = {
271798,
311324,
},
["Clack"] = {
271799,
},
["Flashing Knives"] = {
271806,
},
["Arrange Game Board"] = {
271807,
},
["Processing"] = {
271809,
},
["Hopeful Hymn"] = {
271810,
},
["Siren's Blast"] = {
271812,
},
["Refilling Fuel"] = {
271819,
},
["Big Sword"] = {
271821,
},
["Sheathe"] = {
271827,
},
["Choice: Zuldazar"] = {
271828,
},
["Choice: Vol'dun"] = {
271829,
},
["Choice: Nazmir"] = {
271830,
},
["Withered"] = {
271835,
},
["Jump Off Boat"] = {
271838,
273578,
273581,
},
["Toxic Concoction"] = {
271845,
},
["Pricklevine Juice"] = {
271847,
},
["Return Home Remove END Aura"] = {
271848,
},
["Credit - Ferry Taken"] = {
271850,
},
["Summon Ai'twen, Exit End"] = {
271853,
},
["Pay to Win"] = {
271859,
271867,
},
["Bless Storm Silver Ingots"] = {
271871,
274894,
},
["Bone Spirit Aura"] = {
271872,
},
["Coin Magnet"] = {
271874,
271898,
271903,
271904,
271905,
474665,
1217551,
},
["Release the Beast"] = {
271883,
},
["Lateral Swipe"] = {
271886,
},
["Abyssal Barrage"] = {
271888,
},
["Sanguine Static"] = {
271890,
},
["End Escort"] = {
271892,
},
["Cosmetic - SitGround + UseStanding (Sethrak Crystal) Breakable"] = {
271897,
},
["Send Event - Quests Accepted - Maokka"] = {
271900,
},
["Cosmetic - SitGround and Eat Breakable (Sethrak Kebab)"] = {
271901,
},
["Taunt Talanji Target"] = {
271908,
},
["Taunt Thalyssra Target"] = {
271909,
},
["Taunt Rokhan Target"] = {
271910,
},
["Taunt Sansa Target"] = {
271911,
},
["Taunt Nathanos Target"] = {
271912,
},
["Taunt Malcolm Target"] = {
271913,
},
["Caught"] = {
271918,
444432,
444436,
1251414,
},
["Teleport: Thros"] = {
271921,
1285987,
},
["Azerite Cannon"] = {
273378,
277750,
282689,
284398,
284576,
286917,
304191,
},
["Frozen Fate"] = {
271927,
},
["Witch Power FX"] = {
271928,
},
["Dummy Frost Aura"] = {
271929,
},
["Self Destruct Armed"] = {
271932,
},
["War Machine Cleanup"] = {
271935,
},
["Retrieving Dog Tags"] = {
271936,
},
["Push Dog Tag"] = {
271937,
},
["Beachhead"] = {
271940,
292060,
},
["End"] = {
271942,
292829,
293109,
293630,
},
["Surging Darkness VO"] = {
271943,
},
["Leave Combat VO"] = {
271945,
},
["Summon Treasure Sack"] = {
271947,
},
["Kill Player VO"] = {
271949,
271950,
},
["Ambush - Rexxar"] = {
271951,
},
["Defeated VO"] = {
271957,
},
["Mark Cannon Target"] = {
271958,
},
["Aggro VO"] = {
271959,
271961,
},
["Dirt Pile"] = {
271969,
},
["Spawn Turtles"] = {
271972,
292075,
},
["Will of Rezan"] = {
271975,
271976,
},
["Spawn Birds"] = {
271980,
},
["Will of the Banshee Queen"] = {
271981,
271982,
},
["Reverse Time"] = {
271984,
369719,
},
["Fishing Journal"] = {
271990,
},
["Summon Vulpera Kid (Pink)"] = {
271995,
},
["Summon Vulpera Kid (Red)"] = {
271996,
},
["Summon Vulpera Kid (Orange)"] = {
271997,
},
["Summon Vulpera Kid (White)"] = {
271998,
},
["Devour Turtle"] = {
272003,
272050,
292201,
292277,
292850,
},
["Fury of the Vulpera"] = {
272007,
},
["Spawn Crabs"] = {
272010,
},
["Pool of Darkness"] = {
272024,
273360,
},
["Summon Treasure Sack Activate"] = {
272020,
},
["Corruptor's Pact Previs and Whisper"] = {
272023,
},
["Crashing"] = {
272028,
},
["Send Event - Vorrik Runs to Rakjan Peak"] = {
272029,
},
["Safety Parachute"] = {
272031,
},
["8.0 Town Crier - Just Scroll"] = {
272039,
},
["Post Boss 3 Cinematic"] = {
272049,
},
["Check if quests have all been accepted"] = {
272051,
},
["Ankunda's Bite Charging 1"] = {
272052,
},
["Ankunda's Bite Charging 2"] = {
272053,
},
["Snake"] = {
272054,
272070,
272085,
272086,
},
["AZ3-R1-T3 Synthetic Specs"] = {
272056,
},
["AZ3-R1-T3 Gearspun Goggles"] = {
272059,
},
["AZ3-R1-T3 Bionic Bifocals"] = {
272062,
},
["AZ3-R1-T3 Orthogonal Optics"] = {
272065,
},
["Lasting Light"] = {
272073,
},
["Void Wail Previs"] = {
272074,
},
["Coin Missile 1"] = {
272078,
},
["Drunk Cosmetic"] = {
272079,
},
["Move Left"] = {
272081,
292057,
346940,
},
["Move Right"] = {
272082,
292058,
346938,
},
["Blessed Banner"] = {
272084,
272099,
},
["Equip Helm"] = {
272088,
},
["Bashing Blow"] = {
272098,
},
["Summon Patches"] = {
272108,
272194,
},
["Send Event - Quests Completed - Moxie"] = {
272112,
},
["Cannon Setup"] = {
272113,
},
["Releasing Lost Soul"] = {
272116,
},
["Boon of Gonk"] = {
272118,
277236,
},
["Boon of Pa'ku"] = {
272119,
277124,
285976,
},
["Banner's Blessing"] = {
272120,
},
["Boon of Akunda"] = {
272121,
277146,
},
["Boon of Kimbul"] = {
272123,
277163,
285978,
},
["Dragon Fruit"] = {
272124,
},
["Magical Intrusion Dampener"] = {
280732,
280733,
280734,
},
["Boon of Krag'wa"] = {
272128,
277119,
278297,
285979,
},
["Leave for Lordaeron"] = {
272129,
272130,
},
["Space"] = {
272134,
},
["Game Object Position Finder"] = {
272135,
},
["Iron Volley"] = {
272140,
272168,
272231,
272232,
272236,
272252,
277429,
277432,
277434,
277435,
277436,
277437,
},
["Reverse Ride Cannon SPECIAL"] = {
272138,
},
["Activate Mythic Eggs"] = {
272139,
},
["Hazy Vision"] = {
272145,
},
["Despawn Brother Alen"] = {
272152,
},
["AI Cast - Drain Power"] = {
272153,
},
["Send Event: Start Boss Fight"] = {
272154,
272155,
},
["Credit Dummy"] = {
272169,
},
["Multi-Slash"] = {
272172,
},
["Slide Jump"] = {
272173,
},
["Ready for Combat"] = {
272184,
},
["De Way is Clear"] = {
272185,
},
["Azerite Burst"] = {
272190,
272191,
274310,
277317,
277345,
285237,
},
["Gluttonous Bite"] = {
272192,
},
["Shrink and regrow (2.5 sec)"] = {
272195,
},
["Summon Vengeful Ghost"] = {
272201,
},
["Investigation Target Visual"] = {
272204,
272217,
272218,
},
["Investigation Target Mirror Image"] = {
272206,
272208,
272210,
272219,
272220,
272221,
272222,
},
["Pulling Tuber"] = {
272207,
},
["Uproot Tuber Complete"] = {
272209,
},
["Questionable Tuber"] = {
272211,
},
["Farmhand Ping"] = {
272223,
},
["AI Cast - Unlocking Cage"] = {
272224,
},
["Unlock"] = {
272225,
352846,
360198,
364397,
364411,
395826,
403008,
1251085,
1251086,
1251087,
1251088,
},
["Protect the Nest"] = {
272235,
},
["Maw of the Deep"] = {
272243,
},
["Get Shipwrecked"] = {
272245,
},
["Rolling Fangs"] = {
272249,
},
["Rattling Earth"] = {
272250,
272255,
},
["Dwarven Grudge"] = {
272259,
},
["Warmother's Fury"] = {
272266,
},
["Hardened Tempest Hide"] = {
272278,
},
["Get out of the cannon"] = {
272286,
},
["Unwanted Memory"] = {
272287,
272371,
},
["Bounty Hunted"] = {
272295,
272296,
},
["Cosmetic - Guard Stance while Walking"] = {
272298,
273268,
275258,
},
["Rakjan the Unbroken"] = {
272299,
273979,
},
["Return to Rakjan's Peak"] = {
272300,
273983,
280980,
},
["Vorrik's Charge"] = {
272305,
},
["Kill Credit: Burn Stockpiles"] = {
272306,
},
["Sethrak Missiles (Spiral Vortex)"] = {
272307,
},
["Sethrak Explosion (Final Barrier Death)"] = {
272308,
},
["Create Items"] = {
272309,
},
["Seal of Implacable Fate"] = {
272311,
272314,
},
["Zul's Ire"] = {
272313,
},
["Guzzle Potion"] = {
272315,
},
["Teleport to Leviathan Span"] = {
272316,
},
["Dragon RP Flight Exclusion Aura"] = {
272317,
},
["Dragon RP Flight Exclusion Aura Cancel"] = {
272318,
},
["Send Event - Vorrik Gets Charged Up"] = {
272319,
},
["Kill Credit: Meijani Protected"] = {
272321,
},
["React"] = {
272327,
290744,
290867,
300039,
300041,
300046,
},
["Conversation: Akunda's Blessing"] = {
272330,
},
["Cancel Carry"] = {
272334,
},
["Fractured Memory"] = {
272339,
},
["Post Boss 3 Convo"] = {
272340,
},
["Vent Azerite"] = {
272349,
},
["Siegebreaker's Fists"] = {
272353,
},
["Overflowing With Power"] = {
272360,
},
["Soul Reclamation"] = {
272365,
},
["Tell Zallestrasza to Stop Channel"] = {
272372,
},
["Dagger Toss"] = {
272379,
},
["Ankunda's Bite Charging 0"] = {
272381,
},
["In Queue"] = {
272386,
},
["Hold Cannon"] = {
272389,
},
["Summon War Crawgs"] = {
272390,
272391,
},
["Call War Crawgs"] = {
272392,
},
["Forgotten Hollow"] = {
272395,
},
["Kill Credit: Jamil"] = {
272400,
},
["Kill Credit: Jol"] = {
272401,
},
["Ricocheting Throw"] = {
272402,
},
["Shadow of Bwonsamdi"] = {
272403,
},
["Reform State"] = {
272406,
272408,
},
["Dragging Harpoon"] = {
272412,
272413,
272416,
},
["Akunda's Bite Spawn Dummy Visual"] = {
272414,
},
["Despawn Bwonsamdi and Torga Summons"] = {
272417,
272833,
},
["Teleport to Elevator Top"] = {
272419,
281598,
284953,
},
["Sighted Artillery"] = {
304913,
},
["Summon League of Arathor"] = {
272423,
272424,
},
["Orb Kill"] = {
272431,
},
["Overhead Assault"] = {
272432,
403573,
403612,
403734,
},
["Fel Bite"] = {
272435,
},
["Shredder Blade"] = {
272437,
272444,
},
["Many Faced Bite"] = {
272439,
},
["Embroidered Deep Sea Satin"] = {
272440,
},
["Summon Questgivers"] = {
272448,
},
["Conductive Blades"] = {
272452,
272453,
},
["Goal (Kelp)"] = {
272459,
},
["Bony Uppercut"] = {
272461,
},
["Obscuring Sands"] = {
272462,
272464,
},
["Summon Krolusk Mount"] = {
272465,
},
["Call of the Fang"] = {
272473,
272474,
},
["AE Credit"] = {
272479,
},
["Rooted Onslaught"] = {
272486,
272489,
272490,
},
["Call Witch Wraith"] = {
272494,
272500,
},
["Clear Barricade"] = {
272499,
272509,
272514,
},
["Return Home START Aura"] = {
272501,
},
["Return Home Remove START Aura"] = {
272503,
},
["Herbalism Trap - Ship Wreckage"] = {
272510,
},
["Prisoner"] = {
272512,
325639,
325699,
325704,
},
["Kill Credit: Pull Lever"] = {
272515,
},
["Kill Credit: Get Dressed"] = {
272517,
},
["Crimson Bite"] = {
272518,
},
["Credit Conversation"] = {
272519,
},
["Fail Conversation"] = {
272521,
},
["Dismount Elevator"] = {
272524,
},
["Carveable"] = {
272529,
323964,
},
["Carved"] = {
272530,
},
["Cancel Bad Markings"] = {
272532,
},
["Unnatural Darkness"] = {
272537,
},
["Rakera's Shield"] = {
272545,
},
["Banana Rampage"] = {
272546,
272547,
274936,
274941,
274942,
275132,
},
["Aura: Can Click Pot"] = {
272549,
},
["Aura: Can Click Small Bowls"] = {
272550,
},
["Aura: Can Click Powder"] = {
272551,
},
["Aura: Can Click Sea Urchin Brine"] = {
272552,
},
["Aura: Can Click Scroll"] = {
272553,
},
["Kill Credit: Big Jar"] = {
272555,
},
["Bridgeport Scene"] = {
272556,
},
["Kill Credit: Scroll"] = {
272557,
},
["Kill Credit: Spices"] = {
272558,
},
["Kill Credit: Urchin Brine"] = {
272559,
},
["Kill Credit: Pot"] = {
272560,
},
["Summon Jol"] = {
272561,
},
["Cosmetic - WAHang01 Breakable - With Shackles"] = {
272562,
},
["Summon Jamil"] = {
272563,
},
["Toki Talk Leave End"] = {
272565,
},
["Volatile Fuel"] = {
272568,
273199,
444355,
},
["Eat Chum"] = {
272569,
},
["Trigger Lilian"] = {
272573,
},
["Crawg Chomp"] = {
272576,
},
["Signaling"] = {
272578,
272580,
},
["Combustible Fuel"] = {
272584,
277735,
},
["Steel's Bite"] = {
272585,
},
["Sea Mine Toss Activate"] = {
272589,
},
["A Ping"] = {
272595,
},
["B Ping"] = {
272596,
},
["Abandon Q:51696"] = {
272597,
273127,
273128,
},
["Sea Mine Activate Remove Aura"] = {
272598,
},
["Criteria 1 Complete"] = {
272599,
},
["Criteria 2 Complete"] = {
272600,
},
["Criteria 3 Complete"] = {
272601,
},
["Criteria 4 Complete"] = {
272602,
},
["Criteria 5 Complete"] = {
272603,
},
["Reverse Cast Ride Vehicle, Seat 2 (Do Not Face)"] = {
272606,
},
["Maddening Gaze"] = {
272635,
272653,
},
["Toki Talk Leave Early"] = {
272624,
},
["Summon Tortollan Child"] = {
272629,
272630,
},
["Battering Maul"] = {
272631,
},
["Teleport to Tiragarde"] = {
272636,
274191,
},
["Summon Kiro"] = {
272637,
317991,
},
["Cosmetic - Alpha State 20%"] = {
272638,
},
["Cosmetic - Alpha State 30%"] = {
272639,
},
["Cosmetic - Alpha State 35%"] = {
272640,
},
["Cosmetic - Alpha State 15%"] = {
272641,
275236,
},
["Chicken Kick"] = {
272645,
},
["Turn This Battle Around"] = {
272649,
272650,
},
["Command Pet"] = {
272651,
},
["Administer Potion"] = {
272656,
},
["Bilge Rat Party Intro Conversation"] = {
272660,
281340,
},
["Warn Players of Soul Harvest"] = {
272661,
},
["Iron Hook"] = {
272662,
454546,
},
["Blood Clone Cosmetic"] = {
272663,
340292,
},
["Burning Soul Cosmetic Visual"] = {
272666,
},
["Blood Clone Cosmetic Death"] = {
272667,
},
["Hemet Nesingwary"] = {
272671,
},
["Override Command Pet"] = {
272676,
},
["Fortitude of the Bear"] = {
272679,
388035,
392956,
},
["Blood Vapor"] = {
272680,
},
["Deep Cuts"] = {
272685,
1267216,
},
["Summon Rastakhan's Spirit"] = {
272687,
},
["Restore Spirit"] = {
272688,
272694,
},
["Leave Crimson Demolisher"] = {
272691,
272692,
},
["[DNT] Flight to Leave Boost Scenario"] = {
272701,
},
["Cancel Aura: Rastakhan's Spirit"] = {
272702,
},
["Summon Voodoo Vengeance"] = {
272706,
},
["Board Krolusk"] = {
272715,
},
["Serrated Jaws"] = {
272726,
},
["Icy Citadel"] = {
272719,
272721,
272723,
},
["Start Conversation - Kiro Mount"] = {
272720,
},
["Arrived at Vorrik's Sanctum"] = {
272727,
},
["Interact (Summon Battle Krolusk WAT)"] = {
272729,
},
["Ride WAT Battle Krolusk - Player (Reverse Cast)"] = {
272730,
},
["Festering Doom"] = {
272739,
272741,
},
["Kill Credit: Kiro In Camp"] = {
272740,
},
["Wildfire Cluster"] = {
272743,
272744,
272760,
336896,
336900,
},
["Primordial Rage"] = {
272748,
272749,
272753,
},
["Summon Thorns"] = {
272752,
},
["Boss Emote + Screen Shake"] = {
272754,
},
["Heartblood"] = {
272762,
272763,
272764,
},
["Summon Coffin"] = {
272765,
278170,
278171,
},
["Consumer Servant Ping"] = {
272768,
},
["Trigger Attack Me"] = {
272769,
272849,
},
["8.0 Underrot Dungeon - Sporecaller Zancha -  Achievement Add Visual"] = {
272773,
},
["Rallying Call"] = {
272774,
272972,
272973,
272974,
273004,
},
["Sun Totem"] = {
272779,
272784,
},
["Sun's Blessing"] = {
272785,
},
["Boiling Brew"] = {
272797,
},
["Summon Defilers"] = {
272800,
272803,
},
["Summon Arathor Defender"] = {
272808,
},
["Summon Arathor Arbalest"] = {
272809,
},
["Summon Arathor Faithful"] = {
272810,
},
["AI Cast - Repairing"] = {
272812,
272814,
320085,
323767,
338877,
338888,
338890,
338891,
338892,
338893,
338894,
338895,
338896,
338897,
338898,
},
["Deafening Crash"] = {
272825,
279006,
339415,
383613,
},
["Loa Strike"] = {
272826,
},
["Viscous Slobber"] = {
272828,
},
["Send Event - Rhan'ka Runs Into Dead Man's Pass"] = {
272832,
},
["Send Event - Rhan'ka Runs into Dead Man's Pass"] = {
272835,
},
["Trample the Weak"] = {
272837,
272838,
},
["Soul Count - First Check"] = {
272839,
},
["Summon Defiler Arbalest"] = {
272841,
},
["Summon Defiler Footman"] = {
272842,
},
["Summon Defiler Shadow Priest"] = {
272843,
},
["Send Event - Rhan'ka Runs out of Dead Man's Pass"] = {
272845,
},
["Mistress of Lies Accept"] = {
272846,
},
["Trigger Prototype Shredder"] = {
272850,
},
["Call Overseer"] = {
272852,
272854,
},
["Free Miner"] = {
272855,
},
["Cosmetic Thin Man Begging"] = {
272860,
},
["Call Buddies"] = {
272861,
},
["Thousand Fold Blade"] = {
272864,
272865,
456790,
456791,
},
["Streaking Stars"] = {
272872,
},
["Instruction Display - Left"] = {
272876,
},
["Instruction Display - Forward"] = {
272878,
},
["Instruction Display - Right"] = {
272879,
},
["Instruction Display - Shoot"] = {
272882,
},
["Tapped Keg"] = {
272884,
272900,
},
["Instruction Display - Clear"] = {
272886,
},
["Approaching Gonk"] = {
272889,
},
["Wracking Brilliance"] = {
272892,
},
["Chain Shot"] = {
272902,
272905,
},
["Loot Rifle"] = {
272907,
},
["Shared Strength"] = {
272908,
},
["Brakes"] = {
272910,
372217,
},
["Set Post-Fight Phase"] = {
272912,
},
["Jungleweb Victim Freed (Reverse Cast)"] = {
272914,
},
["Credit - Alliance  Stuff  Destroyed"] = {
272918,
},
["Slow Fall + Safe Fall"] = {
272921,
310963,
323459,
342286,
348053,
1285736,
},
["Blood Belch"] = {
273666,
273668,
273678,
},
["Flames of Alacrity"] = {
272933,
272934,
},
["Queue for Islands (PvP)"] = {
272946,
272947,
},
["Stocked House"] = {
272948,
272949,
},
["PvP"] = {
272950,
},
["Effect"] = {
272951,
414859,
},
["Zulsan's Skull (On Scorpid)"] = {
272953,
},
["Activate Treasure Puzzle"] = {
272954,
},
["Accelerant"] = {
272956,
272957,
},
["Packed Ice"] = {
272969,
272970,
},
["Bulwark of Light"] = {
272977,
},
["Volcanic Lightning"] = {
272980,
272981,
},
["Bubble Trap"] = {
354625,
},
["Revel in Pain"] = {
272985,
272986,
343011,
343014,
1265857,
},
["Send Sisters on their way"] = {
272984,
},
["Greater Serpent Totem"] = {
272988,
285172,
},
["Soothing Waters"] = {
273018,
400975,
},
["8.0 Carry Cannon Ball"] = {
272990,
},
["Portal Creation"] = {
272991,
},
["Primal Primer"] = {
273005,
273006,
},
["Mogu Rune Wall"] = {
273020,
},
["Doug Test - Akunda"] = {
273021,
},
["Azerite"] = {
273023,
273459,
273460,
},
["Martyr's Breath"] = {
273032,
273034,
},
["Mogu Rune Purple"] = {
273041,
},
["Delete Last Command"] = {
273042,
},
["Gather Fuel"] = {
273043,
273044,
},
["Maintain Shredder Summon"] = {
273049,
},
["Headhunter Assist Visual"] = {
273052,
273053,
},
["Boss Defeated Dissolve"] = {
273054,
},
["Breakfast Buffet"] = {
273057,
},
["Goldtusk Guest"] = {
273058,
},
["Ritual Spell"] = {
273060,
},
["Summon Zolani"] = {
273064,
},
["Summon Rezan"] = {
273065,
},
["Cover: Summon All"] = {
273066,
},
["Rude Ping to Zallestrasza"] = {
273067,
},
["Zallestrasza Stuns Rude DK"] = {
273068,
},
["Ping Units 01"] = {
273069,
},
["Ping Units 02"] = {
273070,
},
["Summon Treasure Hunter"] = {
273071,
273072,
273079,
273080,
273091,
273092,
},
["Watch The Tail"] = {
273073,
},
["Ritual Effects"] = {
273087,
},
["Non DK Finale Ping to Zallestrasza"] = {
273094,
},
["8.0 Carry Large Chest"] = {
273097,
},
["8.0 Carry Two Chest Stack"] = {
273098,
},
["Toothless Eddard comment"] = {
273099,
},
["Chopper Darry comment"] = {
273100,
},
["Big Find Balor comment"] = {
273101,
},
["Moxi Irontide Treasure comment"] = {
273102,
},
["Iron Wakeup"] = {
273103,
},
["Hidden Tracking Explosive Aura"] = {
273106,
},
["RowStand- Right  (DNT)"] = {
273107,
},
["RowStand- Left  (DNT)"] = {
273108,
},
["Energy Bar Costmetic"] = {
273111,
},
["Empowered Blood Simulacrum"] = {
273114,
274411,
},
["Distance Test"] = {
273117,
},
["Sinkhole Totem"] = {
273118,
},
["Sink Hole"] = {
273125,
},
["Peaceful"] = {
273126,
},
["Inspiring Beacon"] = {
273130,
},
["Rejuvenating Grace"] = {
273131,
},
["UINUSED"] = {
273132,
},
["Eel Zap"] = {
273133,
},
["Fortifying Auras"] = {
273134,
},
["King's Shield"] = {
273139,
},
["Healing Hammer"] = {
273142,
},
["Teleport: Uncharted Island"] = {
273144,
273688,
},
["Searing Blades"] = {
273145,
},
["Furious Wrath"] = {
273148,
},
["Rezan's Fury"] = {
273153,
273792,
273794,
281834,
429229,
429233,
},
["Rezan's Command"] = {
273154,
},
["Free"] = {
273161,
279573,
285868,
},
["Archaeology Test FX"] = {
273162,
},
["Blessed Leap"] = {
273164,
273170,
273174,
},
["Teleport: Warfront Horde Queue Table"] = {
273166,
},
["Rescue NOT USED"] = {
273168,
},
["Auto-Complete"] = {
273169,
275988,
278037,
283830,
293929,
293995,
293997,
360711,
360712,
360715,
360722,
360724,
360744,
360748,
},
["Furious Blood"] = {
273172,
},
["Cosmetic - SitGround (With Shackles) Breakable"] = {
273175,
},
["Slough Off"] = {
273197,
275686,
},
["Garona Sheathe"] = {
273190,
273201,
},
["Shaking"] = {
273193,
307743,
428780,
428783,
428784,
},
["Hanging Cosmetic"] = {
273194,
},
["Summon Eagle"] = {
273196,
},
["Coalesced Blood"] = {
273198,
},
["Sound Spell Template"] = {
273200,
},
["Wave Wall Creation"] = {
273202,
},
["Open Skies"] = {
273216,
},
["Sympathetic Vigor"] = {
273217,
},
["Bubble Release"] = {
273219,
},
["Savage Blood"] = {
273220,
},
["Kul Tiras  Foothold Zone Choice"] = {
273227,
},
["Choice: Tiragarde Sound"] = {
273228,
},
["Choice: Drustvar"] = {
273229,
},
["Choice: Stormsong Valley"] = {
273230,
},
["Furious Gaze"] = {
273232,
343311,
343312,
},
["Infernal Armor"] = {
273237,
273238,
320331,
},
["Wall of Sparks"] = {
273241,
273242,
273252,
},
["Claim Embassy - Cancel Scene"] = {
273246,
347126,
},
["Spark Walls"] = {
273249,
},
["Hungering Maw"] = {
273254,
273255,
},
["Bubbling Totem"] = {
273358,
},
["Analyzing"] = {
273257,
},
["Dueling Teleport"] = {
273260,
273269,
274374,
277819,
277820,
277821,
},
["Dead Chicken Look"] = {
273261,
},
["Haze of Rage"] = {
273263,
273264,
},
["Volatile Pods"] = {
273271,
273285,
287928,
},
["Polarized Field"] = {
273272,
273274,
1311792,
},
["Summon Animal Companion"] = {
273277,
},
["Nazmir Melee Add Energy Controller"] = {
273281,
},
["Latent Poison"] = {
273284,
273286,
},
["Approach"] = {
273287,
355114,
1262747,
1294585,
1294587,
1294588,
},
["Thrumming Pulse"] = {
273288,
},
["Sunrise Technique"] = {
273292,
273298,
273299,
275673,
},
["Taking the Loa Road Abandon"] = {
273303,
},
["Ride Bubble Bunny"] = {
273305,
},
["Bubble Bunny"] = {
273306,
},
["Weal and Woe"] = {
390786,
},
["Activate Object - Custom0"] = {
273317,
},
["Activate Object - Custom1"] = {
273318,
},
["Brain Storm"] = {
273327,
273330,
288460,
},
["Overflowing Mists"] = {
273334,
273348,
388511,
388512,
388513,
},
["Preheat"] = {
273332,
273333,
},
["No Siege Tower Target"] = {
273336,
},
["Untamed Ferocity"] = {
273339,
},
["Raking Ferocity"] = {
273340,
},
["Remove ImmunePC"] = {
273342,
},
["Masterful Instincts"] = {
273349,
},
["Winter's Reach"] = {
273347,
},
["Activate Left Eye"] = {
273351,
},
["Activate Right Eye"] = {
273352,
},
["Coordinated Restoration"] = {
273353,
},
["Arcane Interception"] = {
273356,
},
["Power of the Moon"] = {
273389,
273390,
},
["Erupting Totem"] = {
273373,
273377,
},
["Jaina and Zul RTC"] = {
273374,
273375,
},
["Fix Heart of Azeroth"] = {
273376,
},
["Claim Embassy - Thalyssra"] = {
273380,
},
["Trigger Goblins"] = {
273383,
},
["Preview of Zandalar"] = {
273387,
273603,
},
["Drakewing Bonds"] = {
273392,
},
["Teleport to Stormsong, Seawatch Hold"] = {
273408,
279495,
279579,
},
["Night's Vengeance"] = {
273419,
273424,
},
["Collecting Oil Drums"] = {
273427,
},
["Ground Crack"] = {
273439,
1235784,
1261412,
1261413,
1261416,
},
["Azerite Residue Credit"] = {
273441,
},
["Remove Troll Merchant's Hat"] = {
273447,
},
["Mulching Strike"] = {
273450,
},
["Storm of Steel"] = {
273454,
273455,
382953,
},
["Malfunctioning Jolt"] = {
273457,
},
["Summon Canoe"] = {
273458,
},
["Staggering Strikes"] = {
273468,
273469,
387624,
387625,
389975,
},
["Wrench"] = {
273471,
413733,
1216845,
},
["Expurgation"] = {
339371,
383344,
},
["Random Shrink"] = {
273474,
},
["Power of Wind"] = {
273484,
273535,
},
["Power of Wind (DNT)"] = {
273487,
},
["Activate Void Essence"] = {
273494,
},
["Obliteration Blast"] = {
273675,
},
["Cosmetic Candle Rune"] = {
273497,
},
["Refreshing Spores"] = {
273498,
273500,
},
["Raging Tornado (DNT)"] = {
273503,
},
["Ride Elemental"] = {
273518,
273519,
},
["Inevitable Demise"] = {
273522,
334319,
363466,
364452,
364453,
},
["Umbral Blaze"] = {
273524,
405798,
},
["Burrow Strike"] = {
273527,
273534,
273566,
1233144,
1233159,
1233184,
},
["Orc Peon: Sneak"] = {
273528,
},
["Burrow Strike Submerge"] = {
273531,
},
["Burning Ward"] = {
273533,
},
["Abyssal Portal"] = {
273544,
273587,
277607,
277608,
314032,
},
["Ichor Transfusion"] = {
273556,
},
["Oily Collection"] = {
273562,
},
["Large Azerite Sack"] = {
273564,
},
["Killing"] = {
273567,
},
["Powered By Blood"] = {
273568,
},
["Whacking"] = {
273569,
},
["Frenzied Swipes"] = {
273570,
273577,
},
["Standard Shot - Loaded"] = {
273571,
},
["Cluster Shot - Loaded"] = {
273573,
},
["Carry Azerite"] = {
273583,
},
["Summon Guardian Cobra Hatchling"] = {
273600,
},
["Bone Digger"] = {
273605,
},
["Sentinel's Strike"] = {
273610,
},
["Islands Scene - Horde Start"] = {
273613,
},
["Teleport: Zuldazar"] = {
273617,
274051,
278127,
281344,
281350,
281352,
},
["Islands Scene - Horde End"] = {
273618,
},
["Rotmaw Cosmetic Spawn in Burrow"] = {
273620,
},
["Rotmaw Cosmetic Spawn in Burrow Cancel"] = {
273621,
},
["Reclaim de Powa!"] = {
273690,
273691,
},
["Consume Energy"] = {
273628,
},
["Horde Intro Conversation"] = {
273629,
},
["Horde Outro Conversation"] = {
273631,
},
["Wooden Mallet"] = {
273634,
},
["Guardian Self Ping"] = {
273635,
},
["Alliance Outro Conversation"] = {
273636,
},
["Alliance Intro Conversation"] = {
273637,
},
["Rocket to Barrowknoll"] = {
273645,
},
["Thorn Spray"] = {
273650,
301940,
},
["Seismic Leap"] = {
273654,
273656,
320789,
1215242,
},
["Corpse"] = {
273655,
273659,
},
["Parasitic Attachement"] = {
273667,
},
["Kill Credit: Tend Plants"] = {
273669,
},
["Summon Crawg"] = {
273670,
273687,
274791,
},
["AI Cast - Watering"] = {
273679,
},
["Meticulous Scheming"] = {
273684,
273685,
273703,
},
["Burning Spiders"] = {
273689,
273693,
273698,
},
["Bloodthirsty Crawg Spawn Vis"] = {
273692,
},
["Teleport: Boralus"] = {
273695,
274093,
275056,
281354,
281355,
281356,
287200,
292017,
307320,
},
["Islands Scene - Alliance Start"] = {
273696,
},
["Islands Scene - Alliance End"] = {
273697,
},
["Lord Waycrest Dummy Absorb"] = {
273699,
},
["Watering"] = {
273700,
274500,
1242776,
1253015,
},
["Summon Melee Add"] = {
273707,
273708,
},
["Nazmani Crusher Spawn Vis"] = {
273711,
},
["Seize the Moment!"] = {
273714,
},
["Cistern Explosion"] = {
273725,
273726,
273729,
273730,
273737,
273738,
},
["Island Expeditions"] = {
273741,
},
["Self Destruct Check"] = {
273744,
},
["Update Player Phase/Auras After 3 Sec"] = {
273752,
},
["Drustvar Credit"] = {
273758,
},
["Tiragarde Credit"] = {
273759,
},
["Stormsong Credit"] = {
273760,
},
["Zuldazar Credit"] = {
273761,
},
["Nazmir Credit"] = {
273762,
},
["Vol'dun Credit"] = {
273763,
},
["Void Font"] = {
273780,
277591,
},
["Void Absorption"] = {
273783,
273786,
273788,
},
["Ping Nathanos"] = {
273795,
273796,
285189,
289249,
},
["Maokka's Carving"] = {
273798,
},
["Teleport out of building"] = {
273804,
273805,
273806,
273807,
273808,
276698,
281840,
},
["Blowgun of the Sethra"] = {
273812,
},
["Follower: Falstad Wildhammer"] = {
273814,
},
["Croak Crock"] = {
273815,
},
["Follower: Arcanist Valtrois"] = {
273816,
},
["Intact Direhorn Hatchling"] = {
273817,
},
["Child of Rezan"] = {
273818,
273821,
273828,
},
["Sanguinating Totem"] = {
273819,
},
["Cancel Aura: Maintain Lost Farmer (CAM)"] = {
273820,
},
["Summon Nathanos"] = {
273822,
277445,
289953,
},
["Nathanos is Near"] = {
273824,
},
["Secrets of the Deep"] = {
273830,
273832,
273833,
273840,
273841,
273842,
273843,
273856,
273857,
},
["Filthy Transfusion"] = {
273835,
},
["Soul Coffer"] = {
273851,
},
["Dance of the Dead"] = {
273852,
},
["Restored Revenant"] = {
273854,
},
["Fetish of the Tormented Mind"] = {
273855,
},
["Nazmani Bloodhexer Spawn Vis"] = {
273861,
},
["Summon Caster Add"] = {
273862,
273863,
},
["Charged Spire"] = {
273864,
},
["Shredding Claws"] = {
273871,
273892,
1238247,
1241217,
1257364,
1260191,
1264341,
1290568,
1294338,
},
["Summon Stone"] = {
273876,
},
["Call of Blood"] = {
273889,
273893,
274098,
274099,
274119,
274122,
},
["Summon Nathanos and Trigger"] = {
273895,
},
["Bramble Swipe"] = {
273900,
},
["Create Flask of Abandoned Brew"] = {
273903,
},
["Steelclaw Traps"] = {
273904,
},
["Steelclaw Trap"] = {
273905,
273908,
273909,
},
["Lightning Visual 1"] = {
273906,
},
["Water Visual 1"] = {
273912,
},
["The Other Side"] = {
273917,
},
["Exit Jamboya Boat Early"] = {
273923,
277514,
},
["Cosmetic - Perched Pterrordax"] = {
273924,
},
["Hindering Cut"] = {
273930,
},
["Follower: Shadow Hunter Ty'jin"] = {
273931,
},
["Recipe Step"] = {
273932,
},
["Creaming"] = {
273934,
},
["Disarm Cosmetic"] = {
273943,
},
["Void Volley"] = {
1230903,
1242171,
},
["Hemostasis"] = {
273947,
},
["Visions of Madness"] = {
1282609,
},
["Alchemical Tolerance"] = {
273956,
},
["Gore Splatter"] = {
273958,
273961,
277089,
277090,
},
["Beat Eggs"] = {
273960,
273962,
},
["Vanilla Spray"] = {
273963,
},
["Flour Cloud"] = {
273967,
273968,
},
["Whirling Milk"] = {
273969,
},
["Follower: Hobart Grapplehammer"] = {
273971,
},
["Follower: Magister Umbric"] = {
273972,
},
["Follower: John J. Keeshan"] = {
273973,
},
["Will of the Loa"] = {
273974,
},
["Crystal Breaking"] = {
273986,
315146,
352836,
},
["Speed of the Spirits"] = {
273992,
},
["I'm Going Fishing"] = {
273993,
},
["Over The Shoulder"] = {
273994,
},
["Crystal Aura"] = {
273998,
284731,
315145,
},
["Firestick Cosmetic"] = {
273999,
},
["Call Irontide"] = {
274002,
},
["Molten Magnitude"] = {
274003,
},
["Curse of Jani Clean-up"] = {
274010,
274011,
},
["Follower: Kelsey Steelspark"] = {
274013,
},
["Follower: Lilian Voss"] = {
274015,
},
["Ping Summons: End Rakjan WQ"] = {
274026,
},
["Sureshot Shrink Ray"] = {
274031,
},
["Trigger Blood Wave"] = {
274033,
274039,
},
["Cosmetic - Tidesage Book"] = {
274046,
},
["Lady's Fate Reset on Abandon"] = {
274058,
},
["Rippen Zap"] = {
274059,
},
["The King's Gambit"] = {
274060,
},
["Monstrous Roar"] = {
274065,
303192,
399024,
1262497,
},
["The King's Gambit - Abandon"] = {
274066,
},
["Taloc Barrier Visual"] = {
274067,
},
["Glacial Contagion"] = {
274071,
},
["Cactus Sting"] = {
274077,
},
["Festermight"] = {
274373,
},
["Despawn Blood Tick"] = {
274082,
},
["Bladed Whirlwind"] = {
274090,
},
["Mushroom Visual Aura"] = {
274091,
294496,
347529,
},
["Cosmetic Self - Roll -> Run"] = {
274096,
},
["Loa Energy"] = {
274097,
},
["Siege Engine Setup"] = {
274101,
},
["Consume Whole"] = {
274105,
303895,
},
["Horde Choice"] = {
274107,
},
["Repair Siege Engine"] = {
274109,
279276,
279277,
},
["Conductive Orbs"] = {
274110,
274111,
},
["Drop Glider"] = {
274116,
274139,
274189,
},
["Siege Cannon Bombardment"] = {
274117,
279478,
},
["Sea Priest's Death"] = {
274130,
},
["Offer Blacktooth Bloodwine"] = {
274131,
},
["Offer Whitegrove Pale Ale"] = {
274132,
},
["Offer Mildenhall Mead"] = {
274133,
},
["Offer Hook Point Schnapps"] = {
274134,
},
["Offer Brennadam Apple Brandy"] = {
274135,
},
["Offer Bitter Darkroot Vodka"] = {
274136,
},
["Offer \"Aurora Borealis\""] = {
274137,
},
["Offer Major's Frothy Coffee"] = {
274138,
},
["Summon Swainbeak"] = {
274146,
},
["Swainbeak"] = {
274150,
},
["Murky Water"] = {
274152,
},
["Waterstep"] = {
274154,
274157,
274159,
276907,
276908,
},
["Direhorn Studded Belt"] = {
274162,
},
["Ride Boat (Horde)"] = {
274161,
},
["Controlling Waters"] = {
274163,
274164,
},
["Take Aim"] = {
274165,
1273128,
1273129,
1273132,
},
["Deactivate Conduit"] = {
274166,
},
["Impending Darkness"] = {
274169,
},
["Earth Visual 1"] = {
274171,
},
["Earth Visual 2"] = {
274173,
},
["Summon Storm Feather"] = {
274176,
274178,
},
["Nature Visual 1"] = {
274177,
},
["Permanent Feign Death (Blood Pool)"] = {
274182,
347289,
},
["Nature Visual 2"] = {
274188,
},
["World Quest Boat (Horde)"] = {
274193,
},
["Boat Ride (Exit)"] = {
274194,
274497,
},
["Release Depth Charges"] = {
274197,
},
["Zul P1 Energy Controller"] = {
274198,
},
["Zul Override Display Power"] = {
274199,
},
["Summon Storm Feathers Spell U.I."] = {
274200,
1250311,
1290940,
},
["Summon Storm Feather, Reset"] = {
274204,
1250312,
1290942,
},
["Depleted Energy"] = {
274205,
},
["Depth Charges (On Boat)"] = {
274211,
},
["Depth Charges (On Land)"] = {
274214,
},
["Void Ritual"] = {
274215,
287788,
309697,
422265,
458180,
1214720,
1227312,
1227313,
},
["Tailwind Regalia"] = {
274216,
},
["Sea Sisters' Cunning"] = {
274218,
},
["Venombite Garb"] = {
274219,
},
["Sundered Loa"] = {
274221,
},
["Validated Complete"] = {
274222,
274223,
},
["Ranishu Exit"] = {
274224,
},
["Thundercrash Armor"] = {
274225,
},
["Rastakhan Escort Control"] = {
274227,
},
["Sandstorm Plate"] = {
274233,
},
["Shifting Sands"] = {
277440,
375655,
375657,
375664,
},
["Ride the Ranishu"] = {
274238,
},
["Frenzied Battleplate"] = {
274239,
},
["Wild Frenzy"] = {
451276,
},
["The King's Gambit - Clean up"] = {
274241,
},
["Kill Credit: Vision of Sailor's Memory"] = {
274244,
},
["Corrupted Void"] = {
274247,
},
["Storm Feather Return Home Aura"] = {
274250,
1250376,
1290943,
},
["Storm Feather Return Home Remove Aura"] = {
274251,
1250377,
1290944,
},
["Static Expulsion"] = {
274258,
},
["Thorns Visual 1"] = {
274263,
},
["Essence of Rakera"] = {
274266,
},
["Essence of Kaja"] = {
274267,
},
["Thorns Visual 1 Target"] = {
274268,
},
["Essence of Vorrik"] = {
274269,
},
["Blood Waves"] = {
274270,
},
["Lilian's Prey"] = {
274273,
},
["Riding Boar"] = {
274275,
},
["Aggro Ping"] = {
274286,
373732,
373749,
373755,
373758,
409705,
433867,
433893,
1287216,
},
["Sanguine Ward"] = {
274288,
274301,
},
["Shape Azerite"] = {
274300,
274319,
},
["Fire Visual Pygmy 1"] = {
274303,
},
["Fire Visual Pygmy 2"] = {
274304,
},
["Hopper"] = {
274306,
},
["8.0 Nazmir - Uldir Raid Exterior - Fog Creature - Cosmetic"] = {
274307,
},
["Summon Footmen"] = {
274308,
},
["Bloody Ravager"] = {
274309,
274312,
274313,
274314,
},
["Summon Riflemen"] = {
274316,
},
["Summon Priest"] = {
274317,
},
["Spell Picker"] = {
274318,
},
["Summon Knight"] = {
274320,
},
["Blood Spray"] = {
465856,
465859,
},
["Riding Rocket"] = {
274332,
274510,
},
["Loa Combat"] = {
274335,
},
["Ping Nest"] = {
274340,
363373,
363383,
},
["Soulmonger"] = {
274344,
274345,
274346,
389711,
391234,
},
["Tidesage Void Impact"] = {
274347,
},
["You're Next!"] = {
274350,
390925,
},
["Rage of Rezan"] = {
274351,
274352,
},
["Summon Taptaf"] = {
274427,
},
["Cannon Target"] = {
274354,
},
["Rupturing Blood"] = {
274358,
},
["Requiem of the Abyss"] = {
274359,
274364,
274365,
274367,
},
["Brine Shield"] = {
274360,
},
["Fear Trigger"] = {
274361,
},
["Ruptured Blood"] = {
274363,
},
["Sanctum"] = {
274366,
274368,
274369,
},
["Cannon Ball Shot"] = {
274372,
},
["Marie's Fresh Baked Cookies"] = {
274375,
274376,
},
["Fighting Dirty"] = {
274377,
314599,
},
["Eldritch Warding"] = {
274379,
},
["Rat Traps"] = {
274383,
274384,
274386,
274389,
295942,
295943,
295944,
295945,
},
["Sunblaze"] = {
274398,
},
["Duelist Dash"] = {
274400,
281074,
1214778,
1214779,
1214784,
},
["Summon Halford"] = {
274402,
},
["Water Visual 2"] = {
274403,
},
["Water Visual 2 Target"] = {
274404,
},
["Water Visual 3"] = {
274405,
},
["Flame Cosmetic"] = {
274407,
},
["Rising Sand"] = {
274410,
},
["Serene Spirit"] = {
274412,
274416,
274823,
},
["Cast Spell - Return to Shore"] = {
274415,
274504,
},
["Jungle Fury"] = {
274425,
274426,
},
["Idej Death"] = {
274428,
},
["Void Ground Cracks"] = {
274439,
},
["Dance of Death"] = {
274442,
274443,
390713,
459567,
459572,
},
["Unerring Vision"] = {
274445,
274446,
274447,
386876,
386877,
386878,
474738,
},
["Get Threat List and Gain Power"] = {
274449,
},
["Drink Alot"] = {
274451,
274469,
},
["Hold Scissors"] = {
274457,
},
["Chamber of Heart"] = {
274461,
296042,
301770,
304236,
},
["Zul Test Aura"] = {
274468,
},
["Trash Chute Visual State"] = {
274470,
},
["Pests"] = {
274473,
},
["Riding Bat"] = {
274474,
},
["Summon Skeletal Raptor"] = {
274478,
},
["Servants of the Darkness: Huln Highmountain Transform while in Vehicle for Voice"] = {
274479,
},
["Skeletal Raptor"] = {
274480,
},
["Minions of the Darkness: Oenia Skyhorn Transform while in Vehicle for Voice"] = {
274481,
},
["Roll Dash UNUSED"] = {
274482,
},
["Water Visual 4"] = {
274489,
},
["Ride Boat (Alliance)"] = {
274492,
},
["World Quest Boat (Alliance)"] = {
274495,
},
["Lasher Snack"] = {
274498,
},
["Get In My Belly!"] = {
274499,
},
["Summon Sergeant Ermey"] = {
274506,
},
["Summon Private James"] = {
274508,
},
["Quest Launch"] = {
279267,
280217,
318308,
325642,
339093,
345483,
345488,
345734,
345735,
348733,
349867,
360028,
362891,
365454,
389706,
394401,
398560,
410292,
439987,
},
["Pester"] = {
274514,
274515,
},
["Mutated Mass Cast Slow"] = {
274517,
},
["Warchief's Command: Thousand Needles!: Horde - Unlearned Taxi Orgrimmar --> Mudsprocket"] = {
274518,
},
["Corruption Pod Death Visual"] = {
274519,
},
["Cosmetic, Mining State"] = {
274524,
},
["Dynamite - Override Aura"] = {
274528,
},
["Flamethrower - Override Aura"] = {
274529,
},
["Dynamite - Cancel Override Aura"] = {
274531,
},
["Flamethrower - Cancel Override Aura"] = {
274532,
},
["You Taste Gross!"] = {
274533,
},
["Warchief's Command: Tanaris!: Horde - Unlearned Taxi Orgrimmar --> Gadgetzan"] = {
274538,
},
["Old Tongue"] = {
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
["Plantsplosion!"] = {
274541,
},
["Scabrous Bite"] = {
274555,
},
["INTERNAL BOT - 30 Sec Drain"] = {
274557,
},
["Shock Launch"] = {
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
["Tempest Strike"] = {
274583,
274585,
},
["Roll Dash"] = {
274584,
},
["Invigorating Mists"] = {
274586,
},
["Crash Override"] = {
274587,
274588,
288949,
288950,
},
["Warchief's Command: Silithus!: Horde - Unlearned Taxi Orgrimmar --> Cenarion Hold"] = {
274589,
},
["Lasher Destruction"] = {
274592,
},
["Honoring"] = {
274595,
381256,
},
["Blaster Master"] = {
274597,
274598,
},
["Troll Canoe"] = {
274600,
274602,
279476,
290634,
290635,
290876,
292912,
},
["Summon Valkyr"] = {
274601,
},
["Vengeance for Vol'jin - Wrap Up 01"] = {
274604,
},
["Taloc Blood Shield Knockback"] = {
274607,
283842,
},
["Death Link"] = {
274611,
},
["Vengeance for Vol'jin - Wrap Up 02a: Summon Talanji"] = {
274613,
},
["Vengeance for Vol'jin - Wrap Up 02b: Summon Rokhan"] = {
274614,
},
["Tidesage Officer's Blessing"] = {
274615,
274618,
},
["Forsaken Transform"] = {
274626,
},
["Carry Azerite Crate"] = {
274627,
},
["Lesser Blessing of Ironsides"] = {
274631,
},
["Blacksmith Research"] = {
274637,
},
["Enraged Blast"] = {
274645,
274648,
},
["Cosmetic Wind State"] = {
274649,
},
["Black Cable Beam"] = {
274671,
},
["Wall of Iron - Abandon"] = {
274684,
},
["Symbol of Fear"] = {
274685,
},
["Footpad"] = {
274692,
274694,
274695,
274696,
},
["Divining Location"] = {
274699,
},
["Dust Trail"] = {
274702,
},
["Lectric Charging"] = {
274704,
},
["Cosmetic - SitGround and Eat Breakable (Sethrak Kebab, Left Hand)"] = {
274705,
},
["Vorrik's Staff (Right Hand)"] = {
274706,
},
["Ping Summons: End Ranishu Control"] = {
274707,
},
["Stolen Skycaller Staff"] = {
274708,
},
["Skycaller Strike"] = {
274709,
},
["Release Void"] = {
274710,
274711,
},
["Twisting Void"] = {
274712,
},
["Call of the Queen"] = {
274715,
},
["Cosmetic - Water Channel (Stormsage)"] = {
274717,
281119,
},
["Breaking Chains (VISUAL)"] = {
274718,
},
["Veil of Secrets"] = {
274719,
},
["Ferry Pass"] = {
274724,
},
["Summon Arthur Tradewind"] = {
274728,
},
["Blood Corruption Cosmetic"] = {
274732,
},
["Dark Arrival"] = {
274733,
},
["Moxi Grogtok death comment"] = {
274736,
},
["Rictus of the Laughing Skull"] = {
274739,
},
["Zeal of the Burning Blade"] = {
274740,
},
["Ferocity of the Frostwolf"] = {
274741,
},
["Might of the Blackrock"] = {
274742,
},
["Send Earl-E Home"] = {
274745,
},
["Barrel Buster Bomb"] = {
278654,
},
["Cancel Mind Vision"] = {
274759,
},
["Rum Buster Explosion"] = {
274770,
},
["Massive Claw"] = {
274772,
330455,
},
["Poke with Stick"] = {
274779,
},
["8.0 Nazmir - Zone Finale - Blood Clone Threat"] = {
274781,
},
["Summon Shandris"] = {
274783,
274931,
276790,
286084,
286085,
302530,
302531,
420747,
420748,
},
["Nisha's Explosives"] = {
274788,
},
["Dismiss Tradewind"] = {
274789,
},
["Use Fire"] = {
274793,
},
["Attention"] = {
274800,
353845,
},
["Warchief's Command: Dustwallow Marsh!: Horde - Unlearned Taxi Orgrimmar --> Brackenwall Village"] = {
274808,
},
["Reawakening"] = {
274813,
274814,
},
["Soothing Grasp"] = {
274819,
},
["Carrying Ashes of Vol'jin"] = {
274821,
},
["Spirit of Freedom"] = {
274826,
},
["Call of Kings"] = {
274831,
},
["Azurethos' Fury"] = {
274839,
274841,
},
["Vision: The Bargain"] = {
274843,
},
["Vision: The Horde"] = {
274844,
},
["Vision: The Warchief"] = {
274845,
},
["Anchored - Return Teleport"] = {
274846,
},
["Warchief's Command: Southern Barrens!: Horde - Unlearned Taxi Orgrimmar --> Malaka'jin"] = {
274848,
},
["Vol'jin Procession"] = {
274850,
283061,
283062,
},
["Master Gadrin"] = {
274851,
},
["Princess Talanji"] = {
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
["Shattering Toss"] = {
274860,
274861,
274862,
274890,
},
["Glacial Breath"] = {
274891,
393417,
393443,
},
["Permafrost Spike"] = {
274896,
},
["Teleport: Abyss"] = {
274897,
},
["Summon Krag'wa"] = {
274898,
274899,
},
["Despawn Permafrost Spikes"] = {
274903,
},
["Rising Mist"] = {
274909,
},
["Toothless Eddard comment nedly"] = {
274915,
},
["Alliance Support"] = {
274919,
},
["Hold an Apple"] = {
274923,
},
["Despawn Sheep"] = {
274927,
},
["Endless Abyss"] = {
274928,
274929,
},
["Bomb - Polymorph"] = {
274930,
},
["Summon Sentinel"] = {
274933,
275634,
275655,
},
["Kill Shredder Aura"] = {
274934,
274962,
281066,
},
["Summon Randomizer"] = {
274935,
},
["Threat Generator"] = {
274938,
},
["Outpost Portal"] = {
274940,
},
["Cosmetic - Boat Target"] = {
274943,
},
["Krag'wa's Aid"] = {
274944,
},
["Chef's Hat - TEST"] = {
274945,
},
["Ride upon Krag'wa"] = {
274946,
},
["Launch Operation Royalty"] = {
274947,
},
["Ping Night Elf Refugee RP"] = {
274959,
},
["Coming Soon!"] = {
274960,
},
["Permafrost Spike Visual"] = {
274961,
},
["Raging Stomp"] = {
274965,
368379,
},
["Resilient Spellthread"] = {
279182,
},
["Conflagrant Transference"] = {
274975,
},
["Health Globe"] = {
274978,
274980,
274982,
},
["Combat Interruption"] = {
274987,
},
["Empower Blood"] = {
274994,
},
["Summon Katherine"] = {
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
["Rum Vomit"] = {
275003,
},
["Armor Visual - Shaman - Rank 3"] = {
275005,
},
["Ping Gilnean Refugee RP"] = {
275016,
},
["Pool of Gore"] = {
275017,
},
["Hold Pistol"] = {
275018,
},
["Ride Gryphon"] = {
275021,
298495,
298497,
326307,
373563,
421770,
},
["Barreling Charge"] = {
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
["Monstrous Chomp"] = {
275026,
},
["Coagulated Corruption"] = {
275027,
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
["8.0 Carry Barrel - Hozen"] = {
275033,
},
["Bestial Howl"] = {
275034,
333929,
1223079,
},
["Danger Area"] = {
275039,
},
["Bwonsamdi's Ire"] = {
275046,
},
["Bwonsamdi's Word"] = {
275047,
301757,
},
["Adherent of the Abyss"] = {
275050,
275116,
},
["Teleport: Plunder Harbor"] = {
275058,
},
["Stonebloom"] = {
275059,
},
["Blood Swell"] = {
275065,
},
["Ultra-Safe Electrified Alpaca Lasso"] = {
275071,
275073,
},
["Hardened Carapace"] = {
275082,
275186,
296650,
296861,
297240,
297299,
300672,
445528,
448050,
450447,
},
["Healing Essence"] = {
275083,
},
["Sentinel Support"] = {
275093,
},
["Face Dest"] = {
275101,
},
["Generate Event"] = {
275104,
275106,
287332,
339487,
345336,
359500,
374063,
},
["Vugthuth Cosmetic Skirt"] = {
275108,
},
["General Trigger 66"] = {
275117,
},
["General Trigger 88"] = {
275119,
},
["Invisibility Flask"] = {
280850,
280863,
280864,
280871,
},
["Really Go Fishin' Credit"] = {
275125,
},
["Vampiric Invisibility"] = {
275127,
280355,
},
["Bear With Fish"] = {
275128,
},
["Harli the Swift"] = {
275131,
},
["General Trigger 89"] = {
275134,
},
["General Trigger 90"] = {
275136,
},
["Summon Flicka"] = {
275139,
275202,
280616,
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
["Jaina Cutscene"] = {
275145,
275146,
281359,
281361,
},
["Alliance Choice"] = {
275150,
285975,
},
["Call of Zujothgul"] = {
275348,
275349,
},
["Ping Jaina"] = {
275167,
},
["Drill, Baby, Drill (Up)"] = {
275169,
},
["Sonic Bellow"] = {
275175,
275177,
},
["Drill, Baby, Drill (Down)"] = {
275176,
},
["Rocky Spit"] = {
275178,
},
["Jeweled Spit"] = {
275179,
275181,
},
["Sandy Spit"] = {
275183,
},
["Malfurion Returns"] = {
275185,
},
["Ping Night Elf Refugee RP (Bank)"] = {
275187,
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
["Bisecting Strike"] = {
275212,
},
["Vampiric Barrier"] = {
275214,
},
["Vampiric Blast"] = {
275221,
275674,
280340,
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
["Liberate Villager"] = {
275237,
},
["Untangling"] = {
275240,
1266024,
},
["Bramble Cage"] = {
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
["Drop Azerite"] = {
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
["Propellant"] = {
275264,
},
["Fire Visual Yaungol 2"] = {
275267,
},
["Shadow Visual Mogu 1"] = {
275268,
},
["Dissolving"] = {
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
["Collecting Azerite"] = {
275278,
},
["Collecting..."] = {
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
["Void Portal Opened"] = {
275282,
},
["Cosmetic - Void Hands + UseStanding"] = {
275283,
},
["Atal'Dazar Arrival"] = {
275288,
},
["Carry Treasure Chest (Zandalari, Gold) - Goblin"] = {
275293,
},
["Summon Delaryn"] = {
275294,
},
["Teleport to Pleasure Palace"] = {
275299,
},
["Found Gallywix"] = {
275303,
},
["Summon Gallywix's Hobgoblin (Wild)"] = {
275304,
},
["Summon Gallywix (Wild)"] = {
275305,
},
["Untying..."] = {
275306,
281256,
281257,
},
["Try to Open Sweete's Chest"] = {
275309,
},
["Summon Magister Umbric"] = {
275312,
},
["Winds of Nature"] = {
275322,
275323,
},
["Removing Shell"] = {
275331,
},
["Push Sea Shells"] = {
275332,
},
["Menace"] = {
275338,
},
["Rigid Carapace"] = {
275351,
275352,
275354,
},
["Thunderous Tantrum"] = {
275363,
275365,
},
["Cascading Calamity"] = {
275376,
275378,
},
["Echo of the Elementals"] = {
462864,
},
["Ping Night Elf Refugee RP (Tavern)"] = {
275392,
},
["Explosive Potential"] = {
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
["Abyss Aura"] = {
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
["Flashpoint"] = {
275429,
387259,
387263,
},
["Lesser Ghoul"] = {
1242998,
1255830,
},
["Increased Block Chance"] = {
275434,
},
["Carry Drink Tray"] = {
275437,
275444,
278078,
281012,
371549,
386130,
1269901,
},
["Volcanic Howl"] = {
275453,
275455,
},
["Ravenous Dead"] = {
275460,
},
["Fleshbeast Trap"] = {
275464,
275465,
},
["Summon Fleshbeast"] = {
275467,
308209,
327207,
},
["Inner Light"] = {
342809,
342813,
344009,
},
["Plunging"] = {
275479,
},
["Troll Forest Cafe: Zandalari Mask Eyes"] = {
275482,
},
["Surprise!"] = {
275486,
318791,
318859,
318873,
320566,
},
["Rot of G'huun"] = {
275487,
},
["Cosmetic - Water Splash on Landing Interrupt (Small)"] = {
275508,
},
["Orbital Precision"] = {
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
["Post Blood Elemental"] = {
275515,
275516,
},
["Spawn Bwonsamdi"] = {
275522,
},
["Wardrobe Malfunction"] = {
275524,
275565,
},
["Presence of Bwonsamdi"] = {
275525,
},
["Test of Might"] = {
275531,
275532,
275540,
385008,
385009,
385012,
385013,
},
["Costume Remnants"] = {
275530,
},
["Ping Night Elf Refugee RP (Auction House)"] = {
275535,
},
["Summon Gyrocopter Vehicle"] = {
275538,
},
["Calibrate Comm Channel"] = {
275547,
},
["Confirm Instrument Orientation"] = {
275548,
},
["Move With Porpoise"] = {
275550,
},
["General Trigger 3 to Vehicle"] = {
275551,
},
["Spirit Call"] = {
275555,
},
["G'huun Whispers"] = {
275556,
},
["Vol'dun Explodes Scene"] = {
275559,
},
["Blazing Adrenaline"] = {
275560,
},
["Hop"] = {
275564,
287804,
355450,
415845,
415846,
437116,
438678,
438680,
},
["Numb Hands"] = {
275566,
},
["Binding Crystal Zap"] = {
275567,
},
["Thick Coat"] = {
275573,
},
["Keeshan - Hold  Rifle"] = {
275575,
},
["Armed to the Teeth"] = {
275576,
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
["Toad Missile"] = {
275585,
},
["Enter the Void"] = {
275587,
280944,
},
["Teleport to Wind's Redemption"] = {
275590,
},
["Cosmetic - Ready Rifle Upper (Breakable)"] = {
275595,
},
["\"Ascended\""] = {
275598,
},
["Summon Gebish Togglebot"] = {
275599,
},
["Trigger Whale Shark Attack"] = {
275600,
},
["Kill Credit: Kua'fon"] = {
275601,
},
["Prayerful Litany"] = {
391209,
},
["Sheer Terror"] = {
275607,
},
["Graze"] = {
275610,
},
["Throw Bubble"] = {
275615,
},
["Troll Forest Cafe: Lightning & Thunder"] = {
275618,
},
["Deadliest Cache: Summon Finale"] = {
275622,
},
["Guzbert Return Scene"] = {
275625,
},
["Shrine's Breath"] = {
275630,
275640,
275646,
275660,
275661,
275662,
275666,
},
["Pulverizing Blows"] = {
275670,
275672,
275689,
387951,
387952,
387953,
387954,
},
["_JKL - Scaling Test"] = {
275635,
},
["Throw Leaves"] = {
275641,
},
["Throw Fireball"] = {
275649,
},
["Cosmetic - Stand and Drink Breakable (Tankard)"] = {
275652,
},
["Rocky Throw"] = {
275665,
},
["Tremendous Roar"] = {
275671,
},
["Lever Test"] = {
275676,
},
["Stolen Chest"] = {
275679,
},
["Bouldered Smash"] = {
275680,
},
["Unbridled Fury"] = {
275681,
},
["Award Conquest"] = {
275682,
},
["Ping Night Elf Refugee RP (Landscaper Ed)"] = {
275683,
},
["Goat Kick"] = {
275688,
},
["Maddening Dreams"] = {
275717,
275718,
},
["Summon Galeheart Taxi"] = {
275691,
278168,
},
["Summon Flynn Fairwind"] = {
275695,
283812,
283813,
430243,
430244,
},
["Grow Pumpkin"] = {
275714,
},
["Fire Bow"] = {
275719,
},
["Activate Teleporter"] = {
275721,
310196,
},
["Play Scene: Arrival at Daelin's Gate"] = {
275723,
275728,
},
["Deadliest Cache: Desummon Finale"] = {
275730,
},
["Rocketeer NX-01 High Jumpers"] = {
275731,
},
["Hold Pumpkin"] = {
275732,
},
["Cosmetic - House Smoke"] = {
275734,
},
["Summon Galeheart"] = {
275741,
},
["Venomous Spray"] = {
1288231,
1288236,
},
["Sickle"] = {
275746,
},
["Paralyzing Fang"] = {
275748,
},
["Check if Ingrid's quest is completed"] = {
275751,
},
["Explosive Corrupton"] = {
275756,
275759,
275781,
},
["Rocket Boots: Smoke & Ground Effect"] = {
275763,
},
["Skittering Swarm"] = {
275772,
},
["Sethrak Missiles (Spiral Vortex - FINAL EXPLOSION)"] = {
275780,
},
["Ping Night Elf Refugee RP (Farmer Wollerton)"] = {
275787,
},
["Boon of Gonk: Hearbeat Ping"] = {
275788,
},
["Krag'wa Mojo"] = {
275790,
},
["Cancel Krag'wa Mojo"] = {
275791,
},
["Molten Aura"] = {
275797,
345521,
},
["Teleport: Proudmoore Keep"] = {
275801,
},
["Bolstering Shout"] = {
275826,
},
["Rocketeer NX-02 High Jumpers"] = {
275827,
},
["Cosmetic - Smoking Feet"] = {
275830,
},
["Ping Questgivers"] = {
275833,
},
["Stinging Venom Coating"] = {
275835,
},
["Cosmetic - SitHigh and Cheer/Applaud/Shout Breakable"] = {
275842,
},
["Tidefury Zap"] = {
275843,
},
["Cosmetic - SitHigh and Cheer/Applaud/Shout Effect"] = {
275845,
},
["Summon Spirit Vehicle"] = {
275851,
},
["Ar'gorok Mortar"] = {
275852,
275870,
},
["Winds of Pa'ku"] = {
275857,
286408,
},
["Reinforced Plating"] = {
275864,
275867,
1220894,
},
["Energy Bar Cosmetics"] = {
275872,
},
["Rocket Boots: Coda's Rockets"] = {
275875,
},
["Unknown Device"] = {
275876,
},
["Zandalari Mask 01"] = {
275878,
},
["Sit + Hold Sign"] = {
275879,
},
["Slicing Wind"] = {
275880,
},
["Ping Flynn, Reached Chest"] = {
275890,
},
["Duel Surrender"] = {
275891,
},
["Rend of Kimbul"] = {
275895,
},
["Blade In The Shadows"] = {
279752,
279754,
},
["Simon Confronted"] = {
275902,
},
["Corpse Found"] = {
275904,
},
["Twisted Claws"] = {
275908,
275909,
},
["Ping Flynn, Take Chest"] = {
275910,
},
["Turbo Truffle"] = {
275911,
},
["Ping Undead Refugee RP"] = {
275912,
},
["Bargain of Bwonsamdi"] = {
275915,
275916,
},
["Door Click Prevention"] = {
275920,
},
["Embrace of the Darkfallen"] = {
275926,
},
["Jagged Whirlwind"] = {
275927,
275993,
},
["Harrowing Decay"] = {
275930,
},
["Seething Power"] = {
275935,
275936,
},
["Plunder Harbor to Flagship"] = {
275954,
},
["Plunder Harbor to Ship"] = {
275955,
},
["Flagship to Plunder Harbor"] = {
275956,
},
["Ship to Plunder Harbor"] = {
275957,
},
["Ship to Flagship"] = {
275958,
},
["Flagship to Ship"] = {
275959,
},
["Bone Spew"] = {
275960,
},
["Spawn Scaling"] = {
275961,
},
["Earthen Spit"] = {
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
["Smoky Belch"] = {
275967,
},
["Misty Peaks"] = {
280386,
388682,
},
["Noxious Smoke"] = {
275982,
275985,
},
["Gushing Catalyst"] = {
275992,
},
["Nature Visual 3 - Grow Flowers Nearby"] = {
276001,
},
["Nature Visual 3 - Target"] = {
276002,
},
["Nature Visual 4 - Flower Footsteps"] = {
276004,
},
["Nature Visual 5 - Petals"] = {
276005,
},
["Excoriate"] = {
276007,
276027,
},
["Steam Geyser"] = {
276008,
276011,
276015,
},
["Devastating Volley"] = {
276010,
276016,
276017,
276035,
},
["Iron Jaws"] = {
276026,
410973,
410978,
410980,
410981,
},
["Harbinger of Doom"] = {
276023,
},
["Wild Swings"] = {
276036,
283900,
283901,
395841,
395842,
1315567,
1315568,
},
["Skeletal Rumble"] = {
276037,
276038,
},
["Decadence"] = {
276040,
},
["Summon Tidebreaker"] = {
276045,
},
["Shake Loose"] = {
276046,
276053,
276055,
},
["Venomous Outburst"] = {
276048,
276054,
},
["Troll Skull"] = {
276066,
276089,
},
["Nature Visual 6 - Nature Missiles"] = {
276069,
},
["Nature Visual 6 - Target"] = {
276070,
},
["Skull in Mouth"] = {
276071,
334812,
344717,
},
["Poisoned Wire"] = {
276076,
},
["Summon Troll Skull"] = {
276074,
},
["Summon Pterro Juvie"] = {
276078,
},
["Drilling"] = {
276081,
276082,
},
["Arcane Visual - Moonkin"] = {
276085,
276086,
276101,
},
["Dowsing Stone"] = {
276090,
276168,
276169,
276170,
281396,
281398,
},
["Snow Mound"] = {
276092,
1237804,
},
["Sanguine Presence"] = {
276093,
276094,
},
["Slashing Daggers"] = {
276099,
},
["Will of the Corruptor Cosmetic"] = {
276115,
},
["The True Leader of Zandalar"] = {
276119,
},
["Glyph of the Humble Flyer"] = {
281323,
},
["Ace of Squalls"] = {
276124,
},
["Two of Squalls"] = {
276125,
},
["Three of Squalls"] = {
276126,
},
["Four of Squalls"] = {
276127,
},
["Five of Squalls"] = {
276128,
},
["Six of Squalls"] = {
276129,
},
["Seven of Squalls"] = {
276130,
},
["Eight of Squalls"] = {
276131,
},
["Ping Taelia for Ride"] = {
276133,
},
["Area Trigger Suppression"] = {
276134,
},
["Ace of Tides"] = {
276136,
},
["Two of Tides"] = {
276137,
},
["Three of Tides"] = {
276138,
},
["Four of Tides"] = {
276139,
},
["Five of Tides"] = {
276140,
},
["Six of Tides"] = {
276141,
},
["Seven of Tides"] = {
276142,
},
["Eight of Tides"] = {
276143,
},
["Rejuvenating Tides (KILL THIS DNT)"] = {
276145,
},
["Dawning Sun"] = {
276153,
276154,
},
["Craggy Bark"] = {
276156,
276157,
},
["Goggle Cosmetic"] = {
276158,
},
["Distance Triggers"] = {
276171,
350477,
},
["Carrying Rug"] = {
276172,
},
["Keep Away"] = {
276173,
276174,
296988,
296992,
334819,
334820,
},
["Take Skull"] = {
276175,
334821,
},
["Ace of Fathoms"] = {
276187,
},
["Two of Fathoms"] = {
276188,
},
["Three of Fathoms"] = {
276189,
},
["Four of Fathoms"] = {
276190,
},
["Five of Fathoms"] = {
276191,
},
["Six of Fathoms"] = {
276192,
},
["Seven of Fathoms"] = {
276193,
},
["Eight of Fathoms"] = {
276194,
},
["Fathom Fall"] = {
276196,
276199,
},
["Sacred Power"] = {
276197,
},
["Offer Ice Cream"] = {
276201,
},
["Throw Cabbage"] = {
276203,
277335,
331465,
331472,
},
["Ace of Blockades"] = {
276204,
},
["Two of Blockades"] = {
276205,
},
["Three of Blockades"] = {
276206,
},
["Four of Blockades"] = {
276207,
},
["Five of Blockades"] = {
276208,
},
["Six of Blockades"] = {
276209,
},
["Seven of Blockades"] = {
276210,
},
["Eight of Blockades"] = {
276211,
},
["Ride Swiftwing"] = {
276220,
276221,
276906,
276909,
277173,
277175,
280789,
280790,
280791,
280792,
},
["Ride Swiftwing (DNT)"] = {
276222,
281079,
},
["Horde Boat"] = {
276232,
},
["Can't See Kelsey"] = {
276235,
},
["Can't See Keeshan"] = {
276236,
},
["River Clam Meat"] = {
276237,
},
["Cancel Can't See Kelsey"] = {
276238,
},
["Cancel Can't See Keeshan"] = {
276239,
},
["Rowing (Right, Undead Male)"] = {
276241,
},
["Rowing (Left, Undead Male)"] = {
276242,
},
["Event"] = {
276251,
281395,
298250,
308214,
442739,
1230108,
},
["TESTING"] = {
276253,
},
["Cannon Shot - Aura"] = {
276254,
},
["Tempest Hide Pouch"] = {
276256,
},
["Pulling Leg"] = {
276257,
317509,
},
["Squid Tentacle Beam"] = {
276261,
},
["Squid Splats"] = {
276264,
},
["Squid Pull Complete"] = {
276267,
430022,
},
["Heaving Blow"] = {
276268,
312884,
},
["Search offices credit"] = {
276275,
},
["Ping Flynn, Show Contract"] = {
276279,
276295,
276296,
},
["Whirling Slam"] = {
276292,
},
["Read Contract"] = {
276293,
276298,
},
["Squid Rescue"] = {
276300,
},
["Penny For Your Thoughts"] = {
276304,
},
["Reading Contract in Detail"] = {
276305,
},
["Skimming Contract"] = {
276306,
},
["Reading the Highlights"] = {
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
["Place False Documents"] = {
276423,
},
["Ping Nightborne"] = {
276430,
},
["Decaying Flesh"] = {
276432,
},
["Abyssal Residue"] = {
276440,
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
["Emergency Glider"] = {
276964,
276967,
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
["Bonds of Blood"] = {
276655,
276667,
277162,
},
["Alliance Boss 03 Approach Convo"] = {
276656,
},
["Stromgarde Bombardment"] = {
276658,
276715,
},
["Blood Recall"] = {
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
["Has Stormsurge"] = {
276673,
281450,
281454,
},
["Flask of Invisibility"] = {
276676,
276702,
},
["Squid on me Explodes"] = {
276678,
},
["The Bloodied Glaive of Vol'jin"] = {
276686,
},
["Purify Fallhaven Citizens"] = {
276687,
},
["Kneel and Water Heal"] = {
276690,
},
["Blood-Curdling Roar"] = {
276691,
},
["Clearing the Fog"] = {
276693,
},
["Bounds"] = {
276697,
281859,
},
["Swiftwing Ride"] = {
276700,
278321,
},
["Pa'ku Laughs"] = {
276703,
},
["Checkpoints"] = {
276705,
},
["Ping Dark Iron"] = {
276708,
},
["Celebrate"] = {
276711,
423788,
423790,
},
["Cosmetic - Alpha State 15% With Stealth"] = {
276713,
279802,
1282379,
},
["Swiftwing - Exit Vehicle"] = {
276714,
},
["No Phase"] = {
276723,
},
["Inert"] = {
276725,
314838,
319522,
398267,
401329,
404657,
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
["Teleport to the Great Sea"] = {
276740,
},
["Titanic Rage"] = {
394329,
},
["Summon Swiftwing"] = {
276752,
277452,
278338,
279726,
},
["Ping Self - 1. Intro"] = {
276753,
},
["Swing at Monkey"] = {
276757,
},
["Swing at Monkeys"] = {
276758,
},
["Setting Loose"] = {
276760,
},
["Lava Storm"] = {
276762,
408583,
408585,
},
["Consumed Void"] = {
1228003,
1322634,
},
["Let's Chat"] = {
276770,
},
["Summon Falstad"] = {
276782,
},
["Summon Pirate Combatant"] = {
276786,
},
["Arcing Discharge"] = {
276794,
276795,
276825,
276833,
276836,
},
["Summon Gryphon Rider 1"] = {
276792,
},
["Pull it off"] = {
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
["Crude Boomerang"] = {
276804,
276810,
},
["Gloomspore Shroom"] = {
276805,
276814,
},
["Stoutthistle"] = {
276806,
276813,
},
["Crude Net"] = {
276807,
276811,
},
["Heavy Boulder"] = {
276808,
276812,
},
["Crude Spear"] = {
276809,
276815,
},
["Deep Water"] = {
276816,
313173,
313186,
},
["Generic Ping to Self"] = {
342313,
372251,
372252,
372253,
372255,
1244495,
},
["Headlamp Off"] = {
276819,
287239,
},
["Swiftwing Abilities - Empty"] = {
276820,
},
["Headlamp"] = {
276821,
287238,
},
["Head to the Goal"] = {
276822,
},
["Kill Credit: Tap List"] = {
276823,
},
["POW-R Amp Platform Visual Passive"] = {
276828,
},
["Return to Boralus"] = {
276830,
278273,
},
["Riding Eagle"] = {
276831,
276910,
},
["Ping Lordaeron Scenario RP (Child)"] = {
276832,
},
["Gnomish Stealth Parachute"] = {
276835,
},
["Army of the Damned"] = {
276837,
},
["Emergency Parachute"] = {
276838,
339156,
},
["Silvered Weapons"] = {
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
["Robo Goblin Defense"] = {
276851,
},
["Ping Genn and Katherine, Suggest Flynn"] = {
276856,
},
["Harvest Thresher"] = {
276858,
281384,
},
["Tome of Silver and Ash"] = {
276859,
276891,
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
["Inquisitor's Vigor"] = {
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
["Amber Bolt"] = {
304376,
},
["Summon Zelling"] = {
276895,
284460,
},
["Zelling is Near"] = {
276897,
},
["Is Underwater"] = {
276916,
},
["Is On A Boat"] = {
276918,
},
["Strained"] = {
276919,
},
["Summon Swiftwing - Extra Action Button"] = {
276920,
},
["Signal Falstad"] = {
276935,
},
["Sadistic"] = {
276939,
},
["Ride Swiftwing - Player (Reverse Cast)"] = {
276942,
},
["Lost Cause"] = {
276943,
},
["Create Canteen"] = {
276947,
},
["Can't See Halford"] = {
276949,
},
["Cancel Can't See Halford"] = {
276951,
},
["Create Empty Canteen"] = {
276952,
},
["Frozen in Terror"] = {
276953,
},
["Delete Canteen"] = {
276956,
},
["Cannon Barrage w/ Shot FX"] = {
276960,
},
["Fade to Blood"] = {
276962,
},
["Surging Confidence"] = {
276969,
},
["Mystical Cauldron"] = {
276971,
276975,
},
["Ping Self - 2. Before Shandris Leaves"] = {
276978,
},
["Ritual of Unlocking"] = {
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
["Clarity"] = {
276989,
349029,
},
["Chest Exclusion Aura Cancel and Update"] = {
276990,
},
["Bursting Boil"] = {
276994,
277005,
},
["Indicator Aura"] = {
277002,
},
["The Stage is Set"] = {
277013,
},
["The Banshee's Wail"] = {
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
["Cancel Chair Aura"] = {
277033,
},
["See Dark Iron Dwarves Running In"] = {
277051,
},
["Ping Self - 3. Need Banshee's Wail"] = {
277052,
},
["Summon Halford Wyrmbane"] = {
277053,
277054,
},
["Summon Bursting Boil"] = {
277057,
277071,
},
["Cancel Ping Halford Aura"] = {
277067,
},
["Can't See Halford at Lower Decks"] = {
277068,
},
["Speed Trail (Cosmetic)"] = {
277078,
277687,
},
["Reaping"] = {
377514,
1242654,
1244519,
},
["Ping Katherine, RP"] = {
277095,
},
["Cosmetic - Reciting a Spell"] = {
277096,
433541,
},
["Carp Water Validate"] = {
277110,
},
["Spinal Strike"] = {
277114,
},
["Rot Slime Cosmetic"] = {
277117,
},
["Living Infection"] = {
277131,
},
["Deep Sea Diving"] = {
277129,
279891,
},
["Descent Anim Replacement"] = {
277136,
},
["Seeping Rot"] = {
277147,
},
["Cosmetic - Corrupting the Waters"] = {
277156,
},
["Cancel Halford Summon"] = {
277159,
},
["Ping Zul Loyalist"] = {
277160,
284337,
},
["Dismount and Teleport"] = {
277168,
277172,
277174,
277184,
},
["Corrupting"] = {
277169,
277170,
294262,
294263,
294273,
299674,
},
["Ride Old K'zlotech (Force Cast 05)"] = {
277178,
},
["Ping Flynn and Taelia, RP"] = {
277180,
},
["Wild Hammer"] = {
277188,
},
["Radiant Nova"] = {
430226,
},
["Ping Orphan"] = {
277200,
},
["Cance Flask of Invisibility"] = {
277205,
},
["Wildbend River"] = {
277212,
},
["Mista Nice Abandon"] = {
277213,
},
["Set Vignette Icon"] = {
277217,
277222,
},
["Living Infection Death Cosmetic"] = {
277219,
},
["Living Infection Self Damage"] = {
277220,
},
["Spellstrike"] = {
277221,
},
["Biolumi-Nuisance"] = {
277227,
},
["Claimed by Corruption"] = {
277232,
},
["Blood Orb Jump Charge"] = {
277240,
},
["Sturdy Diving Helm"] = {
277241,
279190,
},
["Symbiote of G'huun"] = {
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
["Nazmir Raid Blood Orb Cosmetic Visual"] = {
277246,
},
["Corrupting Bolt"] = {
364649,
},
["Summon Pike & Taelia"] = {
277256,
277257,
277263,
},
["Explosion 1"] = {
277258,
},
["Explosion 2"] = {
277262,
},
["Explosion 3"] = {
277265,
},
["Final Conversation"] = {
277266,
},
["Explosion 4"] = {
277267,
},
["Chapter 2"] = {
277270,
},
["Shadowy Destruction"] = {
277275,
317545,
},
["Natural Destruction"] = {
277276,
},
["Solar Destruction"] = {
277278,
},
["Arcanetic Destruction"] = {
277280,
},
["Lean on Garden Scythe"] = {
277283,
},
["Improvised Explosive"] = {
277289,
},
["Rusted Shiv"] = {
277301,
},
["Bouncing Hammer"] = {
277305,
},
["Ground Cracker"] = {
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
["Yellow Glow"] = {
277331,
},
["Ping Undead Refugee RP (Auction House)"] = {
277333,
},
["Dead Cosmetic"] = {
277337,
},
["Hunted by the Crew"] = {
277341,
},
["Relief"] = {
277343,
},
["Minor Azerite Burst"] = {
277344,
},
["Ping Undead Refugee RP (Cleft of Shadows)"] = {
277346,
},
["Examine the Books"] = {
277348,
},
["Ping Undead Refugee RP (Valley of Spirits)"] = {
277349,
},
["Summon Poodad"] = {
277360,
},
["Personal Anchor"] = {
277362,
277406,
},
["Trap Triggered"] = {
277367,
319446,
354273,
},
["Drag Dust"] = {
277372,
},
["Ride Trap - Demon Creator (Reverse Cast)"] = {
277374,
},
["Quest Cleared"] = {
277378,
277379,
277381,
277382,
},
["Azerite Bomb"] = {
277387,
277390,
277686,
277946,
281161,
},
["Summon Geya'rah"] = {
277388,
277389,
},
["Spellcrash"] = {
277391,
},
["Shadowbinding Arrows"] = {
277392,
},
["Seeking Charge"] = {
277397,
277403,
277404,
277405,
},
["Summon Pursuit 1"] = {
277398,
},
["Azerite Missile Absorb"] = {
277401,
278690,
278701,
287807,
},
["Azerite Missile Absorption"] = {
277408,
277410,
277411,
278740,
278741,
278745,
278749,
278750,
278762,
278763,
280430,
280451,
},
["Impaling Azerite Quills"] = {
277414,
277417,
},
["Zenbaro's Note"] = {
277416,
},
["Ping Wartime Cities RP (Father/Son)"] = {
277420,
},
["Trapped! (Cancel)"] = {
277421,
},
["Volatile Rum Volley"] = {
277422,
277423,
},
["Hunter Toxin"] = {
277424,
},
["Azerite Shot"] = {
277441,
299723,
},
["Shade of Gorak Tul"] = {
277443,
},
["Summon Bunny Trap"] = {
277444,
},
["Rebellion"] = {
277447,
},
["Azerite Artillery"] = {
277450,
277465,
},
["Overtime!"] = {
277451,
1213139,
1213656,
},
["Summon Bounty Object"] = {
277453,
277456,
},
["Baa'l"] = {
278060,
278061,
},
["Hero's Bane"] = {
277463,
},
["Produce Air"] = {
277467,
},
["Meat Smash"] = {
277475,
277477,
},
["Severance"] = {
277476,
},
["Thrashing Leap"] = {
1239651,
1239652,
},
["Unstable Growth"] = {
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
["Crippling Strike"] = {
277491,
},
["Thrashing"] = {
277501,
277507,
1239653,
1239659,
},
["Ping Self - 4. Rescue Trapped Player"] = {
277502,
},
["Summon Falstad (Rescue)"] = {
277504,
},
["Teleport to Great Sea"] = {
277510,
},
["Final Scene"] = {
277512,
},
["Surprise Smash"] = {
277515,
},
["Waycrest's Legacy"] = {
277522,
},
["Touching Wings"] = {
277531,
},
["8.0 Raid - Uldir - Push Loot - Boss 02"] = {
277539,
},
["Conversation - Hammer Throw"] = {
277543,
},
["Light the Fuse!"] = {
277549,
277550,
289588,
289591,
},
["Large Add Warp In Cosmetic"] = {
277557,
},
["Alchemical Exhaustion"] = {
277558,
},
["Boss Warp In Cosmetic"] = {
277559,
},
["Ping Brother Pike to move"] = {
277561,
},
["Landing Boat"] = {
277563,
},
["Cosmetic - Stun Permanent (Freeze Anim - other, Do Not Face)"] = {
277565,
},
["Bloodthirsty Rend"] = {
277569,
},
["Vrykul Male Shield"] = {
277570,
449827,
},
["Murderous Volley"] = {
277577,
277579,
},
["Chili Burns"] = {
277583,
},
["Sanguine Expulsion"] = {
277589,
277590,
},
["Quaking Stomp"] = {
277599,
277734,
295741,
295742,
},
["Unearthing"] = {
277606,
294479,
},
["Push Runestone"] = {
277609,
},
["Water Wall (Caster Only)"] = {
277612,
},
["Knock"] = {
277615,
1254510,
},
["Grapplehammer Blast"] = {
277617,
},
["Kill Credit: Defend Spies"] = {
277619,
277620,
},
["Axe You a Question"] = {
277622,
277627,
277629,
277707,
277709,
},
["Ping Brother Pike 09/10 Quest Accept RP"] = {
277624,
},
["Burn Wood"] = {
277628,
},
["Cobra's Bite"] = {
277634,
277635,
},
["Brace for Impact"] = {
278122,
278124,
},
["Infinite Fury"] = {
278130,
278134,
},
["Seismic Wave"] = {
278495,
278497,
278506,
358970,
425027,
},
["Powerful Placeholder"] = {
277641,
},
["Crashing Chaos"] = {
277705,
277706,
387355,
417234,
},
["Steady Aim"] = {
277957,
277959,
},
["Blur of Talons"] = {
277966,
277969,
},
["Overflowing Shores"] = {
278077,
383222,
},
["Cancel Conversations"] = {
277662,
},
["Tunnel of Ice"] = {
277902,
277904,
},
["Ancestral Resonance"] = {
277926,
277942,
277943,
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
299913,
316827,
318202,
320642,
335397,
337177,
339271,
339496,
345174,
348222,
349051,
349205,
353941,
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
["Swift Roundhouse"] = {
278707,
278710,
},
["Drown the Past"] = {
277670,
277924,
281255,
},
["Synapse Shock"] = {
277958,
277960,
},
["Summoned NPC for Ritual"] = {
277672,
},
["Perforate"] = {
277719,
277720,
},
["Brigand's Blitz"] = {
277723,
277724,
277725,
},
["Void Tentacle Cosmetic Base"] = {
277677,
},
["Everlasting Light"] = {
1249233,
},
["MOTHER Trash Start"] = {
277688,
},
["Bell Toll"] = {
277689,
281716,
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
["Iron Lightseeker"] = {
277704,
},
["Swiftwing Abilities - Start Bombing Run"] = {
277710,
},
["Ritual Garb"] = {
277712,
},
["Waterskin"] = {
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
["Stormwind Hearthstone"] = {
277745,
},
["Mother Override Display Power"] = {
277746,
306226,
},
["Light on the Waters"] = {
277749,
278064,
},
["Maybe Not So Bad After All"] = {
277753,
},
["Dragonreaver's Will"] = {
277755,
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
["Smoldering Fire (Cosmetic)"] = {
277771,
},
["Leonine Aspect"] = {
277773,
},
["Primordial Ooze"] = {
277775,
},
["Accipitrene Aspect"] = {
277776,
},
["Theropodan Aspect"] = {
277777,
},
["Paw Swipe"] = {
277794,
},
["End Bombing Run - Go to Crimson Gale"] = {
277798,
},
["Roar of the Pride"] = {
277799,
},
["Send Event - Shandris Runs Into Cabin"] = {
277815,
},
["Savage Blades"] = {
277817,
277818,
},
["Arctic Orb"] = {
277824,
},
["Rimed Daggers"] = {
277829,
},
["Antivenom"] = {
277863,
},
["Knife"] = {
277866,
279413,
282785,
},
["Icy Venom"] = {
388304,
},
["Valero"] = {
277873,
},
["Brunold"] = {
277874,
},
["Aerin"] = {
277875,
},
["Spooner"] = {
277876,
},
["Royston"] = {
277877,
},
["Tinny"] = {
277878,
},
["Tweets"] = {
277879,
},
["Gimzy"] = {
277880,
},
["Frankie"] = {
277881,
},
["TwoSocks"] = {
277882,
},
["Karyn"] = {
277883,
},
["Grubby"] = {
277885,
},
["Sylvester"] = {
277886,
},
["Deshi"] = {
277887,
},
["Flickerwick"] = {
277888,
},
["Burgle"] = {
277889,
},
["Vizio"] = {
277890,
},
["Gregg"] = {
277891,
},
["Old Li"] = {
277892,
},
["Yuke"] = {
277893,
},
["Longpaws"] = {
277894,
},
["Nizhoni"] = {
277895,
},
["Taz'anga"] = {
277896,
},
["Manape"] = {
277897,
},
["Arwan"] = {
277898,
},
["Increased Auto Attack Crit"] = {
277903,
},
["Lenience's Reward"] = {
277906,
},
["Leash Zone"] = {
277908,
277919,
},
["Summon Siege Engine"] = {
277910,
279618,
303496,
},
["Carry Azerite Chuck"] = {
277918,
279668,
279682,
},
["War Supply Chest Looted Credit"] = {
277923,
},
["Shuriken Tornado"] = {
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
["Turtle Soup Pot"] = {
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
390894,
},
["8.0 Stormsong - AOE Effect [DNT] - 03- (MDE)"] = {
277937,
},
["Rag Dolls"] = {
277940,
},
["8.0 Carry Crab Trap"] = {
277941,
},
["Galeheart"] = {
277945,
},
["Unbearable Burden"] = {
277971,
},
["Disc Boss Achievement Tester"] = {
277978,
277979,
277988,
},
["Drop of Blood"] = {
277982,
278059,
},
["Cosmetic - Blood Channel (Breakable)"] = {
277983,
},
["Summon Achievement Yogg-Saron Puzzle Box"] = {
277987,
},
["Summon San'layn"] = {
277993,
},
["Power Overload"] = {
278008,
302201,
},
["Activate Puzzle Box of Yogg-Saron"] = {
278000,
278001,
},
["Award Fetid Devourer Achievement"] = {
278002,
},
["Fetid Devourer Achievement Checker"] = {
278003,
},
["Hunted by the San'layn"] = {
278004,
},
["Send Event: Galeheart Arrives"] = {
278005,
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
["Ritual Garb Cancel"] = {
278016,
},
["Live-Wired Servo Arm"] = {
278017,
},
["Override Display Power"] = {
278021,
279748,
279749,
310957,
310958,
317552,
324062,
324185,
327013,
391554,
407698,
},
["Remove Helmet"] = {
278025,
},
["Rune 01 Activated"] = {
278030,
402879,
},
["Rune 02 Activated"] = {
278031,
402878,
},
["Cosmetic - Raider Dummy Pirate Hat"] = {
278032,
},
["Rune 03 Activated"] = {
278033,
402882,
},
["Rune 04 Activated"] = {
278034,
402880,
},
["8.0 Carry Cannonball New Anim"] = {
278036,
},
["Boat to Fate's End"] = {
278041,
},
["Magni's Repel"] = {
278042,
435178,
},
["Credit - Effigy Placed"] = {
278043,
},
["Lightbound Arrival"] = {
278046,
},
["Death Catch-All"] = {
278050,
278051,
},
["Actionset"] = {
278054,
},
["Charged Bloodshaper's Orb"] = {
278055,
},
["Rocket Boots"] = {
278058,
291588,
292586,
457424,
},
["Titanic Overcharge"] = {
278070,
},
["Dreven Personal Phase"] = {
278071,
},
["Lightning Bite"] = {
1290797,
},
["Rune 01 State Toggle"] = {
278073,
},
["Share the Burden"] = {
278075,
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
["TEST - Always Clear Sky - Debug Mode"] = {
278091,
},
["Knife Toss"] = {
278092,
278093,
278096,
328969,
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
["Val'kyr"] = {
278107,
},
["Remove Val'kyr"] = {
278114,
},
["Learn Val'kyr"] = {
278116,
},
["Chamber of Heart Dimmed"] = {
278129,
283760,
},
["Stormsteel Saber"] = {
278131,
278132,
},
["Stormhammer Strike"] = {
278137,
278189,
278191,
},
["Personal Anchor Drag Dust"] = {
278141,
},
["Frenetic Frenzy"] = {
278144,
},
["Frenetic Blow"] = {
278148,
},
["Heavy Hoof"] = {
278149,
},
["Lingering Power of Xalzaix"] = {
278155,
},
["Xalzaix's Gaze"] = {
279924,
293822,
},
["Vanquished Tendril of G'huun"] = {
278163,
279667,
},
["Search Area Credit"] = {
278162,
},
["Boat From Fate's End"] = {
278165,
},
["Thorned Fur"] = {
278173,
278174,
},
["Bramble Claw"] = {
278175,
},
["Calling... Zeb'ahari"] = {
278187,
},
["Calling... Return to Atal'Gral"] = {
278197,
},
["Protection of the San'layn"] = {
278208,
},
["San'layn Flight"] = {
278211,
},
["Heavy Strike"] = {
278213,
},
["Reins"] = {
278216,
285621,
286334,
},
["Lead"] = {
278217,
},
["Void Calling"] = {
307376,
},
["Check Bobber"] = {
278221,
},
["Ping Self - 7. Need Crimson Gale"] = {
278240,
},
["The Crimson Squall"] = {
278245,
},
["Alliance Boss 04 Defeated Convo 02"] = {
278247,
},
["Razorleaf Tempest"] = {
278249,
},
["Event - Taelia Arrives"] = {
278250,
},
["Accelerating"] = {
278253,
},
["Blessing of the Eternal Light"] = {
278254,
},
["Ping Self - 8. Boss Is Dead"] = {
278256,
},
["Dummy Will of the Corruptor Expires"] = {
278262,
},
["Dead Pig to Villager - Cosmetic Explosion"] = {
278266,
},
["Fire Dissolve In"] = {
278268,
},
["Tweets' Plane"] = {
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
["Choosing Bwonsamdi"] = {
278278,
},
["Choosing Krag'wa"] = {
278282,
},
["Teleport Players Out of Dungeon"] = {
278283,
470968,
470969,
1217414,
1258907,
},
["Kraulok's Strength"] = {
278288,
},
["Abyssal Summons"] = {
278289,
278294,
},
["Walk Replacement"] = {
278291,
},
["Rotten Corn"] = {
278292,
},
["Summon Earthen Messenger"] = {
278293,
278315,
},
["Teleport Horde Players Out of Dungeon"] = {
278298,
},
["Rotten Potato"] = {
278299,
},
["Rotten Apple"] = {
278300,
312264,
312310,
313135,
},
["Rotten Pumpkin"] = {
278301,
},
["Rotten Orange"] = {
278302,
},
["Rotten Melon"] = {
278304,
},
["Rotten Garlic"] = {
278305,
},
["Rotten Turnip"] = {
278306,
},
["Rotten Squash"] = {
278307,
},
["Rotten Banana"] = {
278308,
},
["Grave Bite"] = {
278316,
},
["Goblin Captain Yell"] = {
278319,
},
["Covered in Monkeys"] = {
278320,
},
["Mighty Slash"] = {
278322,
400439,
},
["Hunting Spear"] = {
278323,
},
["Void Push"] = {
312712,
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
["Blood Hatred"] = {
278359,
},
["Dim Light"] = {
278369,
401503,
},
["Black As Pitch"] = {
278373,
},
["Augmented Ruthlessness"] = {
278377,
},
["Dark Intensity"] = {
278379,
},
["Seaborne Tempest"] = {
278381,
},
["Cold-Hearted Instincts"] = {
278388,
},
["Calling... Xibala"] = {
278391,
},
["Calling... Zuldazar Harbor"] = {
278395,
},
["Sever Artery"] = {
278396,
},
["Warlock - Demonology - Shadow Dissolve In FX"] = {
278398,
},
["Teleport Shredder to Start"] = {
278399,
},
["Teleport to the Great Sea (Backup)"] = {
278404,
279728,
},
["Ping Luci to Move"] = {
278405,
},
["Weather - Heavy Rain (Unique)"] = {
278408,
},
["Shuffling Swipe"] = {
278409,
},
["Monelite Fish Finder"] = {
278413,
},
["Rough-hooked Tidespray Linen"] = {
278414,
},
["Storm Silver Spurs"] = {
278415,
},
["Magnetic Mining Pick"] = {
278416,
},
["Platinum Whetstone"] = {
278417,
},
["Disenchanting Rod"] = {
278418,
},
["Kaleidoscopic Lens"] = {
278419,
},
["Potion of Herb Tracking"] = {
278420,
},
["Misplaced Funereal Offering"] = {
278421,
},
["Crimson Ink Well"] = {
278422,
},
["Amber Rallying Horn"] = {
278423,
},
["Ping Luci and Cleardawn"] = {
278424,
},
["Collect Bug Zapper"] = {
278425,
},
["Ping Luci for Cleanup"] = {
278426,
},
["Chemist's Notes"] = {
278428,
},
["Parasitic"] = {
278431,
},
["Endless Void"] = {
278442,
278473,
278477,
},
["Choosing Kimbul"] = {
278446,
278797,
},
["Choosing Akunda"] = {
278447,
278471,
},
["Lightning FX"] = {
278455,
},
["Ward Channel"] = {
278457,
},
["Cancel Game"] = {
278472,
},
["Effigy Reconstruction"] = {
278476,
},
["Broken Down"] = {
278478,
459443,
},
["Eternal Rune Weapon"] = {
278534,
278543,
},
["Killer Frost"] = {
278603,
},
["Toll"] = {
278483,
},
["Bones of the Damned"] = {
279502,
279503,
},
["Thirsting Blades"] = {
278729,
278736,
},
["Cosmetic - Sit (WASit01) - Kmart"] = {
278498,
},
["Eyes of Rage"] = {
279442,
},
["Cycle of Binding"] = {
278766,
278769,
389718,
},
["Ascension Ritual"] = {
278503,
},
["Lunar Shrapnel"] = {
415169,
},
["Surgeon's Hands"] = {
278508,
},
["Gushing Lacerations"] = {
279468,
279471,
},
["Gory Regeneration"] = {
279536,
279537,
},
["Guardian's Wrath"] = {
279540,
279541,
},
["Midnight Salmon"] = {
278517,
},
["Grab Kaja'Cola"] = {
278518,
},
["Extra-Strength Kaja'Cola"] = {
278524,
},
["Throw Extra-Strength Kaja'Cola"] = {
278525,
278526,
},
["Rapid Reload"] = {
431156,
},
["Wilderness Survival"] = {
279589,
},
["Up Close And Personal"] = {
279591,
279593,
},
["Galvanizing Spark"] = {
279080,
279081,
},
["Duplicative Incineration"] = {
279084,
},
["Firemind"] = {
383499,
},
["The Sand Bar"] = {
278545,
},
["Carrying War Trike Battery"] = {
278547,
},
["Soul Fetish"] = {
278556,
278563,
278567,
},
["All Hands!"] = {
278552,
278555,
1239350,
1239859,
},
["Training of Niuzao"] = {
278767,
383714,
383733,
},
["Boils and Sores"] = {
278570,
},
["Elusive Footwork"] = {
279605,
387046,
387047,
},
["Weak Arms"] = {
278572,
},
["Steel-Toed Boots"] = {
278575,
},
["Uplifted Spirits"] = {
279603,
388551,
},
["Bribe With Candy"] = {
278578,
},
["Slide Tackle"] = {
278579,
278621,
278644,
},
["Meridian Strikes"] = {
391330,
},
["Tooltip Test"] = {
278588,
},
["Boarding Grasp"] = {
278601,
},
["Breaking Dawn"] = {
1253363,
1253370,
},
["Soaring Shield"] = {
378457,
},
["Ping Treasure Chest"] = {
278606,
},
["Transform - Druid Bear Form - Night Elf"] = {
278608,
},
["Inspiring Vanguard"] = {
393022,
},
["Cosmetic - Stand and Drink Breakable (Meat)"] = {
278613,
},
["Personal Clone Desummon"] = {
278616,
280853,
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
["Taloc Override Display Power"] = {
278647,
},
["Boon of Jani"] = {
278650,
},
["Sacred Flame"] = {
444548,
},
["Red Card"] = {
278660,
278669,
278673,
},
["Shrouded Suffocation"] = {
279703,
385478,
394664,
},
["Feathery Onslaught"] = {
278672,
278679,
331047,
331048,
},
["Punch Carentan"] = {
278674,
},
["Paradise Lost"] = {
278962,
},
["Ace Up Your Sleeve"] = {
279712,
279714,
381828,
394120,
1257886,
},
["Soggy Groggy"] = {
278678,
},
["The First Dance"] = {
278981,
382505,
470677,
470678,
},
["Natural Harmony"] = {
279027,
281823,
443442,
},
["Profane Strength"] = {
278698,
},
["Grog Toss"] = {
278702,
},
["Zandalar Arena VO Cooldown Aura"] = {
278700,
},
["Abyssal Surge"] = {
278704,
},
["Abhorrent Constitution"] = {
278714,
},
["Spouting Spirits"] = {
279504,
288384,
462383,
},
["Fast Energize"] = {
278716,
},
["Grasp of Gore"] = {
278717,
278724,
278742,
278746,
},
["Pressure Point (Passive)"] = {
278718,
},
["Sudden Onset"] = {
1260209,
},
["Achievement Failed"] = {
278726,
},
["Dreadful Calling"] = {
279650,
},
["Bug Zapper Override"] = {
278728,
},
["Make an Offering"] = {
278730,
},
["Sonic Echo"] = {
278731,
},
["Sharp Blade"] = {
278734,
312415,
318001,
},
["Demonic Meteor"] = {
387396,
},
["Forbidden Knowledge"] = {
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
["Flour Bomb Override"] = {
278739,
},
["Siren's Chorus"] = {
278744,
},
["Rolling Havoc"] = {
387569,
},
["Chaotic Inferno"] = {
279672,
279673,
},
["Lord of War"] = {
279202,
279203,
},
["Empowered Heart of Azeroth"] = {
278756,
},
["Simmering Rage"] = {
278840,
278841,
},
["Reckless Flurry"] = {
279632,
283810,
293104,
293105,
1279954,
},
["Bee Pheromones Override"] = {
278759,
},
["Callous Reprisal"] = {
278991,
278999,
},
["Iron Fortress"] = {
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
["Arena Reaction Trigger - Low Health"] = {
278775,
},
["Arena Reaction Trigger"] = {
278776,
},
["Examine the Coral"] = {
278778,
},
["Drink Deep"] = {
278779,
},
["Gnomish Twisting Device"] = {
278780,
279275,
},
["Gurgling Blood"] = {
278781,
},
["Collect Bee Pheromones"] = {
278782,
},
["Collect Dynamite"] = {
278791,
},
["Kill Soul Thorn"] = {
278792,
},
["Cancel All Azeroth Scene Spells"] = {
278793,
},
["Ping Amaki Trolls"] = {
278798,
},
["The Lichen King's Command"] = {
278802,
},
["Activate Projector"] = {
278800,
278801,
403791,
403815,
403819,
403821,
403823,
403824,
},
["Poisoned Water"] = {
278811,
},
["Lion's Grace"] = {
278812,
},
["Heavy Net"] = {
278822,
},
["Battle for Azeroth Pathfinder"] = {
278833,
281576,
},
["Sanguine Eruption"] = {
278848,
278850,
278857,
},
["Book Signing"] = {
278858,
},
["Chill of the Runes"] = {
278862,
},
["Tideblood Reaction"] = {
278863,
},
["Turbo-Chaged"] = {
278865,
},
["Carve and Spit"] = {
278866,
},
["Razorpetal"] = {
278883,
},
["Milk Pail Override"] = {
278892,
},
["Herbalism Trap - Siren's Sting - Alliance"] = {
278896,
},
["Summon Blood Bugs"] = {
278899,
},
["Herbalism Trap - Siren's Sting - Horde"] = {
278900,
},
["Bioluminescent"] = {
278905,
291111,
291113,
291115,
291118,
291120,
441340,
},
["Trueflight Fletching"] = {
278930,
},
["Finely Serrated Tooth"] = {
278909,
},
["Battle for Azeroth Archaeology"] = {
278912,
},
["Heyman's Hearthstone"] = {
278916,
278949,
},
["Send Pike Event"] = {
278921,
},
["Offer Trolwhip"] = {
278922,
},
["Offer Grotto Punch"] = {
278923,
},
["Offer Bwonzombie"] = {
278924,
},
["Offer Zul's Gin"] = {
278925,
},
["Kul Tiras Arena Crowd Boos (Sound Only)"] = {
278926,
},
["Offer Mojo'ito"] = {
278928,
},
["Offer Jani Juice"] = {
278929,
},
["Offer Amani Mule"] = {
278932,
},
["Kul Tiras Arena Crowd Cheers (Sound Only)"] = {
278937,
305253,
},
["Spiteful Illusion"] = {
278938,
278995,
},
["Static Mushroom"] = {
278939,
},
["Heavy Swipe"] = {
278947,
},
["Pouncing Claws"] = {
278948,
278950,
},
["Eradicated"] = {
278959,
},
["Lightning Dissolve Out"] = {
278965,
283844,
},
["Winged Charge"] = {
278967,
},
["Jaina Vanish"] = {
278970,
278983,
278984,
},
["Daunting Presence"] = {
278972,
278974,
},
["Blow the Horn"] = {
278987,
280120,
},
["Bloodshot Rage"] = {
278990,
},
["Follower: Shandris Feathermoon"] = {
278996,
},
["Heart Attack"] = {
341966,
382803,
},
["Teleport + Abandon"] = {
279018,
},
["Summon Sorceress"] = {
279025,
280244,
280273,
280275,
},
["Natural Harmony: Fire"] = {
279028,
},
["Natural Harmony: Frost"] = {
279029,
},
["Fuel Torrent"] = {
279032,
292902,
},
["Natural Harmony: Nature"] = {
279033,
},
["Zem'lan Canoe Flag"] = {
279038,
},
["G6 Rockets!"] = {
279040,
279041,
},
["L3 Elite Repair Drones"] = {
279044,
},
["World Quest Boat (Empty)"] = {
279046,
},
["Arena Low Health Dying Trigger"] = {
279047,
},
["Summon Riding Macaw"] = {
279049,
300175,
},
["Ship Enters Dungeon 2"] = {
279050,
},
["Remove Flask of Invisibility"] = {
279053,
},
["Surging Crude"] = {
279055,
279064,
},
["Mug Bash"] = {
279060,
303467,
305027,
},
["Listening to the Rhythm of the Music"] = {
279069,
279074,
279075,
281789,
291109,
291116,
},
["Akunda Sparked Fire"] = {
279077,
},
["Traveler's Skull"] = {
281781,
281782,
281783,
281784,
281785,
281787,
281788,
},
["In the Zocalo"] = {
279085,
},
["Trapped Loa"] = {
279086,
},
["Terrace of Crafters"] = {
279088,
},
["Begin the End"] = {
279089,
},
["Deep Dive"] = {
279090,
},
["Anchored Down"] = {
279091,
},
["Is Alliance"] = {
279099,
},
["Show Vorrik In Cave"] = {
279102,
},
["Rescue Pterrordax"] = {
279103,
},
["Break Stealth"] = {
279104,
},
["Cancel/Start Conversation"] = {
279108,
},
["Despawn (with Delay)"] = {
279109,
332271,
},
["Summon Deckhand"] = {
279111,
287763,
},
["Mount Elekk"] = {
279119,
},
["Summon Explosive Device"] = {
279120,
},
["Skybox Aura"] = {
279122,
},
["Ride Submarine"] = {
279130,
279131,
},
["Trumpeting Call"] = {
279139,
279144,
},
["Summon War Elekk"] = {
279148,
},
["Deadliest Cache: Desummon Vehicle"] = {
279149,
},
["Battle Potion of Intellect"] = {
279162,
279163,
},
["Battle Potion of Agility"] = {
279159,
279160,
},
["Battle Potion of Strength"] = {
279168,
279169,
},
["Battle Potion of Stamina"] = {
279165,
279166,
},
["Crawg Eating"] = {
279156,
},
["Heyman's Hideaway"] = {
279158,
},
["Bloodsport"] = {
279193,
279194,
},
["Siege of Boralus"] = {
279174,
},
["Summon Iron Crate"] = {
279175,
279176,
},
["Fore!"] = {
279177,
},
["Kings' Rest"] = {
279178,
},
["Dynamite Explosion"] = {
279186,
311818,
},
["Let the Past Die"] = {
279198,
},
["Wrenching Smack"] = {
279199,
},
["Accursed Hexxer"] = {
372390,
},
["Torga's Tavern"] = {
279229,
},
["Boom More"] = {
279235,
},
["Boom Debris"] = {
279236,
},
["Scourge of Zem'lan"] = {
279324,
},
["Champion of the Vulpera"] = {
279327,
},
["Dune Rider"] = {
279328,
},
["By de Power of de Loa!"] = {
279251,
280779,
},
["Radiating Heat"] = {
279252,
},
["Calcified Carapace"] = {
279254,
},
["The Coup, Replay"] = {
279255,
},
["Zandalar Forever - Closing Scene, Replay"] = {
279256,
},
["Shimmering Shale"] = {
279259,
},
["Blood Gate Cinematic, Replay"] = {
279261,
},
["Replay Blood Troll Threat"] = {
279263,
279493,
},
["Flag Rosaline Story"] = {
279265,
279798,
279799,
},
["Open Web Door"] = {
279271,
},
["Puncturing Digit"] = {
279272,
},
["How To Ptrain Your Pterrordax"] = {
279273,
},
["Paku'ai"] = {
279274,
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
315379,
315791,
316955,
317311,
320152,
321298,
321439,
325714,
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
359596,
359609,
359644,
360353,
361411,
361497,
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
406782,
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
432461,
433814,
433942,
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
444520,
444846,
446013,
449565,
450709,
451264,
455389,
455969,
456449,
459810,
459821,
459926,
459959,
460081,
462294,
462367,
462405,
462412,
463014,
463191,
463230,
463304,
463310,
463311,
463315,
464474,
464651,
465563,
465889,
465901,
467100,
468683,
468684,
468685,
468686,
468697,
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
1215762,
1216144,
1219175,
1219237,
1219719,
1220470,
1220697,
1220704,
1221760,
1221817,
1229473,
1230617,
1231427,
1231429,
1235670,
1239449,
1241849,
1243841,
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
1286451,
1287469,
1288589,
1289673,
1290460,
1291033,
1291093,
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
},
["[DNT] Cancel Aura"] = {
279286,
289656,
305424,
306240,
306446,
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
1239365,
1268740,
1270374,
1270388,
1270389,
1270390,
1272291,
1284812,
1288755,
1290693,
1291711,
1291864,
1293595,
1294047,
1295194,
1296171,
1300592,
1302387,
1315463,
1318911,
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
345037,
},
["[DNT] Cosmetic - Paintbrush in Mouth"] = {
279293,
},
["[DNT] Aura Test"] = {
279300,
},
["Frostwyrm's Fury"] = {
279306,
279307,
1229418,
1229441,
1256635,
1256655,
},
["Torcanata Setup"] = {
279304,
},
["Hungry, Hungry Ranishu"] = {
279305,
279310,
},
["Thornspeaker Moonshine"] = {
279308,
},
["Life Finds a Way... To Die!"] = {
279309,
},
["7th Legion Spycatcher"] = {
279311,
},
["Mushroom Harvest"] = {
279314,
},
["Zandalari Spycatcher"] = {
279315,
279377,
279378,
279380,
},
["Carved in Stone, Written in Blood"] = {
279316,
},
["It's Really Getting Out of Hand"] = {
279317,
279376,
},
["Revenge is Best Served Speedily"] = {
279318,
279375,
},
["A Most Efficient Apocalypse"] = {
279319,
279374,
},
["A Moment of Respite"] = {
279320,
},
["Bow to Your Masters"] = {
279321,
},
["Eat Your Greens"] = {
279322,
},
["Adept Sandfisher"] = {
279323,
},
["Vorrik's Champion"] = {
279325,
},
["Flag Ancel Chat"] = {
279326,
},
["Scavenger of the Sands"] = {
279329,
},
["Clever Use of Mechanical Explosives"] = {
279330,
},
["These Hills Sing"] = {
279333,
},
["Every Day I'm Truffling"] = {
279335,
},
["Swarm of Flies"] = {
279336,
},
["The Dark Essence of Achieving"] = {
279337,
},
["Teleport to Stromgarde"] = {
279340,
279518,
279519,
285403,
285404,
},
["First Responder"] = {
279341,
},
["About To Break"] = {
279342,
},
["+20 Zandalari Engineering"] = {
279349,
},
["The Long Con"] = {
279353,
},
["Bless the Rains Down in Freehold"] = {
279358,
},
["Legends of the Tidesages"] = {
279360,
},
["Dishonorable Discharge"] = {
279364,
},
["Enthralling"] = {
281875,
1242467,
1242485,
},
["Deadliest Cache"] = {
279369,
},
["Sabertron Assemble"] = {
279373,
},
["Shiny!"] = {
279379,
},
["Eerie Feeling"] = {
279381,
},
["Teleport to Ar'gorok"] = {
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
["Backup Spell"] = {
279389,
279390,
279391,
279392,
279393,
279394,
279395,
280758,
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
358670,
358671,
358672,
358673,
358674,
396940,
396941,
400068,
426816,
426861,
},
["Flag Icon Unlock"] = {
279398,
},
["Ancient Hide"] = {
279399,
279400,
},
["Throw Grenade!"] = {
279404,
279409,
},
["Tough"] = {
279411,
},
["Soothing Melody"] = {
279412,
},
["Warfront: The Battle for Stromgarde"] = {
279414,
279443,
},
["Butcher Cut"] = {
279416,
},
["Seasoned Soldier"] = {
279423,
},
["Earthshaking Smash"] = {
279438,
279439,
},
["Strike Through"] = {
279447,
},
["Hold Accountable"] = {
279448,
},
["Camera Flash"] = {
279451,
},
["Lost Flute"] = {
279458,
},
["Dazzling Visage"] = {
279463,
},
["Salty Strikes"] = {
279470,
279472,
},
["Time Disruption"] = {
279482,
},
["Flashback"] = {
360819,
365972,
369285,
369483,
},
["A Witch!"] = {
279509,
279545,
},
["Gut"] = {
279511,
279512,
},
["Teleport to Boralus"] = {
279520,
},
["Blood Mist"] = {
279525,
1263743,
},
["Genn"] = {
279530,
},
["Sunken Stroll"] = {
279535,
381321,
},
["Brinewater Swell"] = {
279542,
},
["Anchoring Strike"] = {
279544,
},
["Shadow Visual State"] = {
279551,
},
["Layered Mane"] = {
279555,
340605,
384721,
},
["King's Blade"] = {
279554,
},
["Fire Nearby"] = {
279562,
},
["Revolving Blades"] = {
279582,
279584,
},
["Blooming Star Moss Visual (DNT)"] = {
279583,
280159,
},
["Blooming Star Moss Credit (DNT)"] = {
279587,
},
["Bombard Ar'gorok"] = {
279612,
},
["Twin Moons"] = {
279620,
281847,
},
["Portal Effect: Astranaar"] = {
279623,
},
["Bar Tend Stand"] = {
279639,
281819,
},
["Lively Spirit"] = {
279646,
279648,
289335,
},
["Nazmir Raid - Disc Boss - Temp Teleport"] = {
279644,
},
["Pow"] = {
279658,
},
["Shredding"] = {
279670,
420504,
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
["Laser Pointer"] = {
279711,
279713,
312050,
340811,
},
["Teleport to the Wind's Redemption (Fly In Backup)"] = {
279727,
},
["Summon Elemental Guardian"] = {
279730,
279755,
279756,
279757,
},
["Prepare for Battle!"] = {
279737,
290165,
},
["Energy Gain [DNT]"] = {
279747,
},
["Exit Mole Machine"] = {
279753,
288162,
},
["Dread Gladiator's Bounty"] = {
279772,
},
["Dread Duelist's Bounty"] = {
279773,
281083,
281087,
281091,
281804,
},
["Dread Rival's Bounty"] = {
279774,
281085,
281089,
281093,
281802,
},
["Dread Challenger's Bounty"] = {
279775,
281084,
281088,
281092,
281803,
},
["Grove Tending"] = {
279779,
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
["Bone Throw"] = {
279791,
},
["Glaive Sweep"] = {
279788,
},
["Abandon Quest: Rig Robbing"] = {
279789,
},
["Dread Combatant's Bounty"] = {
279790,
281086,
281090,
281094,
281801,
},
["Ram Harder"] = {
279803,
},
["Wildhammer Raider"] = {
279817,
},
["Summon Spud"] = {
279820,
},
["Gryphon Rider"] = {
279823,
},
["Igneous Potential"] = {
279830,
},
["Summon Donk"] = {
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
["Crashing Leap"] = {
279847,
453585,
453586,
453589,
},
["Summon Tree of Life"] = {
279849,
281466,
281467,
281518,
281519,
},
["Glacial Assault"] = {
279855,
},
["Supreme Commander"] = {
279879,
279884,
279885,
305599,
},
["Crankchug's Brew"] = {
279888,
},
["Return to Sea Wall"] = {
279892,
},
["Launch Underwater Quests"] = {
279894,
},
["Holding Keys"] = {
279898,
},
["Wicker Form"] = {
279903,
},
["Grant Flask of Invisibility"] = {
279905,
},
["8.0 Carry Small Turtle"] = {
279906,
},
["Bursting Flare"] = {
279911,
279913,
},
["Crash Landing"] = {
279912,
1281745,
},
["Open Palm Strikes"] = {
279921,
279922,
392970,
392972,
392973,
},
["Shut Down Scenario"] = {
279919,
279920,
},
["Earthlink"] = {
279927,
},
["Sporonite Bomb Achievement Credit"] = {
279931,
},
["Discordant Cadenza Trigger Aura"] = {
279933,
},
["Just Right"] = {
279935,
},
["Elevator Height"] = {
279936,
},
["Summon Anvil-Thane"] = {
279938,
279939,
},
["Create Formula"] = {
279944,
},
["Little Friend"] = {
279945,
},
["Un-refuseable Offer"] = {
279946,
},
["Teleport to Elevator Bottom"] = {
279964,
},
["Noxious Rot"] = {
279994,
},
["Empower the Heart"] = {
279969,
279970,
279971,
295708,
},
["Empty Feed Sack"] = {
279984,
},
["Throw Magic Fun Rock"] = {
279995,
},
["Empowering the Heart"] = {
280083,
280100,
280150,
280153,
280156,
280424,
},
["Kul Tiras: Skip Intro"] = {
279998,
293943,
},
["Conducting Ritual"] = {
280004,
280067,
280068,
},
["Conducting Ritual: step 1"] = {
280005,
},
["Conducting Ritual: Step 2"] = {
280006,
},
["Flame-Tempered Plating"] = {
280009,
},
["Duck and Cover"] = {
280014,
280169,
280170,
},
["Sweep the Leg"] = {
280016,
280182,
280184,
280187,
},
["Twist Magic"] = {
280018,
},
["Cancel Shredder Summon"] = {
280019,
},
["Shrouded Mantle"] = {
280020,
},
["Pack Spirit"] = {
280021,
280203,
},
["Moment of Glory"] = {
280023,
280209,
280210,
311206,
311207,
311209,
},
["Empower Heart"] = {
304787,
},
["Tenderize Aura"] = {
280030,
},
["Remove Brutosaur Food and Grant Kill Credit"] = {
280038,
280054,
280055,
},
["Rappelling Rope - Up"] = {
280042,
},
["Rappelling Rope Beam"] = {
280043,
},
["Snake Statue [DNT]"] = {
280045,
},
["Unlock Chest"] = {
280046,
376925,
},
["Echo of Time"] = {
280057,
281224,
281225,
281629,
},
["Fetid Limb"] = {
297580,
},
["Kor'kron Iron Star"] = {
280076,
},
["Stop Toll"] = {
280077,
},
["Stop Lantern"] = {
280078,
},
["Stop Blood"] = {
280079,
},
["Abandoned Signet"] = {
280081,
},
["Val'kyr Form"] = {
280082,
},
["Witherbark Gong"] = {
280086,
},
["Heart Empowerment"] = {
280087,
},
["Heart of Azeroth Item Level Increase"] = {
280094,
295720,
},
["Teleport to Talanji's Rebuke"] = {
280096,
},
["Ping Vulpera Boss Fight Allies - Start Fight"] = {
280099,
},
["Kelsey Arrives"] = {
280103,
},
["Tracking Spell"] = {
280105,
},
["Soulbinding Mist"] = {
297160,
},
["Quest"] = {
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
346511,
385659,
385660,
385662,
385666,
385667,
385668,
385669,
385670,
385671,
385672,
385674,
385675,
385676,
385677,
385678,
385679,
385680,
385682,
385683,
385684,
385685,
385686,
385687,
385688,
385689,
385690,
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
426020,
426021,
426022,
426023,
426024,
426025,
444381,
444382,
444383,
444385,
444386,
444387,
444388,
444389,
444390,
444391,
444392,
444393,
444394,
444395,
444396,
444397,
444398,
444399,
444400,
444402,
444403,
444404,
444405,
444406,
456530,
466688,
466689,
466690,
466691,
471806,
471807,
471808,
471809,
},
["Discarded Cell Key"] = {
280118,
280124,
},
["Machines of War"] = {
280125,
},
["Bury the Hatchet"] = {
280128,
280211,
280212,
},
["8.0 Fishmonger - Fish and Scroll"] = {
280129,
},
["Trained Falcon"] = {
280130,
},
["Summon Kelsey"] = {
280131,
311852,
},
["Wings of Iron"] = {
280135,
280136,
},
["Summon Sethrak Cannon"] = {
280145,
},
["Dune Strider"] = {
280151,
},
["Heartsbane Scroll"] = {
280152,
280158,
},
["Council of Captains Intro Conversation"] = {
280162,
},
["Barrage Of Many Bombs"] = {
280163,
280662,
},
["Wicker Charm"] = {
280164,
280171,
289319,
289320,
289327,
},
["Ricocheting Inflatable Pyrosaw"] = {
280168,
},
["Auto-Self-Cauterizer"] = {
280172,
},
["Synaptic Spark Capacitor"] = {
280174,
},
["Relational Normalization Gizmo"] = {
280178,
},
["Spawn Wreckage"] = {
280179,
280180,
},
["Personal Absorb-o-Tron"] = {
280181,
280660,
280661,
},
["Cosmetic - SitGround and Drink Breakable (Vulpera Gourd)"] = {
280194,
},
["Teleport to Gral's Call"] = {
280215,
},
["Loot Azerite"] = {
280216,
},
["Respec Azerite Empowered Item"] = {
280220,
},
["Teleport to Boralus Harbor"] = {
280222,
},
["Clean Bird Summon"] = {
280225,
},
["Teleport to Port of Zandalar"] = {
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
["Clean Bird"] = {
280239,
},
["Improved Raging Blow"] = {
280270,
383854,
},
["Hexwurst"] = {
280271,
},
["Shoot Firework"] = {
280277,
280278,
},
["Revitalizing Aura"] = {
280279,
},
["Dagger in the Back"] = {
280285,
280286,
},
["Sailor Interact"] = {
280300,
},
["Send Event - Meerah + Kiro Leave Vorrik's Sanctum"] = {
280305,
},
["Obliterate Wisp"] = {
280309,
},
["Darkened Bite"] = {
280311,
},
["Council of Captains Outro Conversation"] = {
280314,
280341,
280342,
},
["Nathaniel Test FullScreen FX"] = {
280316,
},
["Explodanator 5000"] = {
280327,
280328,
},
["Vulpera Kid - Helmet"] = {
280349,
},
["Spirit Wrack"] = {
280358,
},
["Ghostly Possession"] = {
280360,
},
["Remove Ghostly Possession"] = {
280364,
},
["Comrade in Arms"] = {
280366,
280376,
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
["Thunderous Blast"] = {
280383,
},
["Building Pressure"] = {
280385,
},
["Ghostly Possession Beam"] = {
280388,
},
["Cosmetic - Void Tendrils"] = {
280390,
},
["Meat Cleaver"] = {
280392,
},
["Kaja is Near"] = {
280395,
},
["Kul Tiran Up The Dance Floor"] = {
280401,
280535,
280537,
280538,
},
["Possessing"] = {
280406,
},
["Blood Rite"] = {
280408,
280409,
},
["Incite the Pack"] = {
280411,
280412,
280413,
},
["Heritage of the Mag'har"] = {
280416,
},
["Heritage of the Dark Iron"] = {
280417,
},
["Azerite Salvo"] = {
280437,
280613,
288145,
},
["Repair Black Anvil"] = {
280420,
},
["Crushing Dread"] = {
281439,
},
["Ghoulish Monstrosity"] = {
280428,
},
["Swirling Sands"] = {
280432,
280433,
},
["Unleash Heart of Azeroth"] = {
280431,
},
["Bane of the Drust King"] = {
280434,
280435,
280445,
},
["Ping Cogbutton"] = {
280438,
},
["Ship on Horizon"] = {
280448,
280449,
},
["Sliding with Style"] = {
280456,
},
["Frozen Freestyle"] = {
280457,
},
["Slippery Slopes"] = {
280458,
},
["Teleport to the Wind's Redemption (Deck)"] = {
280459,
},
["Orb of Harmony"] = {
280461,
280490,
},
["Carrying Glaive"] = {
280464,
},
["Set Energy"] = {
280465,
},
["Practice Run"] = {
280466,
},
["Last Stand: Krennan Aranas Guardian Aura - Bug fix WOW8-28953"] = {
280468,
},
["Needs Banshee's Wail"] = {
280477,
},
["Set Energy to 0"] = {
280479,
},
["Quest RP"] = {
280480,
},
["Cut the Deck"] = {
280487,
},
["Piercing Glaive"] = {
280488,
},
["Drag Race Counter"] = {
280498,
},
["Drag Race Credit"] = {
280499,
},
["Umbric's Appearance"] = {
280511,
},
["Light Fuse"] = {
280513,
},
["Bob and Weave"] = {
280515,
},
["World - Generic (Cut to Black - 5 seconds)"] = {
280527,
},
["Hold Kul Tiran Cup"] = {
280529,
},
["Umbric Teleport"] = {
280536,
},
["Reinforced Hide"] = {
280541,
},
["Lightstep Insole"] = {
280542,
},
["Folded Steel Plating"] = {
280543,
},
["Spring-Loaded Spikes"] = {
280544,
280545,
},
["Enscorcelled Runes"] = {
280546,
},
["Rainbow Shell Pendant"] = {
280547,
},
["Attack Nearby Enemy"] = {
280548,
},
["Capacity Draught"] = {
280549,
},
["Set Health (Random 30%-55%)"] = {
280552,
},
["Sturdy Armor Plating"] = {
280553,
},
["Archive of the Titans"] = {
280708,
280709,
},
["Laser Matrix"] = {
280702,
280703,
280706,
},
["Abyssal Scepter Preview"] = {
280562,
},
["Energy Color Override"] = {
280563,
},
["Pecking Order"] = {
280564,
},
["That Sweete Booty"] = {
280566,
281850,
281852,
281986,
},
["Reorigination Array"] = {
280573,
281237,
},
["Skyscorcher Death"] = {
280575,
280576,
280589,
},
["Glory in Battle"] = {
280778,
280780,
},
["Credit - Bloodfly"] = {
280578,
},
["Retaliatory Fury"] = {
280785,
280787,
280788,
},
["Combined Might"] = {
280848,
},
["Collective Will"] = {
280830,
280837,
},
["Battlefield Focus"] = {
280816,
280817,
282724,
},
["Throw Bottles"] = {
280585,
280586,
},
["Torch Lit"] = {
280588,
280590,
280591,
},
["All Torches Lit"] = {
280592,
281061,
},
["Adjusting Torch"] = {
280593,
280594,
280595,
281039,
},
["Sylvanas' Resolve"] = {
280806,
280809,
280810,
},
["Summon Tidesage"] = {
280599,
280600,
},
["Flash Flood"] = {
280614,
280615,
},
["Liberator's Might"] = {
280851,
280852,
},
["Last Gift"] = {
280860,
280861,
280862,
},
["Stronger Together"] = {
280865,
},
["Stand As One"] = {
280856,
280858,
},
["Battlefield Precision"] = {
280854,
280855,
282720,
},
["Anduin's Dedication"] = {
280872,
280874,
280876,
},
["Jitterplant"] = {
280635,
},
["Crapopolis Special"] = {
280639,
},
["Greengob Heartstoppers"] = {
280640,
},
["Vision of Time"] = {
280641,
},
["Normalization Increase"] = {
280653,
},
["Normalization Decrease"] = {
280654,
},
["9.0 Blacksmithing - Crafted Reagent 08"] = {
280657,
},
["M.E.N.D."] = {
280658,
},
["9.0 Blacksmithing - Crafted Reagent 07"] = {
280659,
},
["Barrage of Many Bombs"] = {
280663,
},
["Lunar Channel"] = {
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
["Barbaric Iron Hauberk"] = {
280671,
},
["Careful Guard"] = {
280675,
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
373396,
},
["INTERNAL BOT - 2 Minute Drain"] = {
280701,
},
["Hidden Shurikens"] = {
280717,
},
["Secret Technique"] = {
280719,
280720,
281786,
282480,
},
["Hearthy Out"] = {
280726,
},
["Legion Legendary - Reduces Damage Taken"] = {
280738,
},
["Legion Legendary - Increase Healing Done"] = {
280739,
},
["Legion Legendary - Reduce Damage Taken and Increase Damage Done"] = {
280741,
},
["Energizing"] = {
280751,
1219680,
},
["Siegebreaker"] = {
280772,
280773,
},
["Attaching..."] = {
280825,
},
["Recovering..."] = {
280834,
375339,
},
["Sabotaging..."] = {
280835,
},
["Might of the Orcs"] = {
280841,
},
["Might of the Trolls"] = {
280842,
},
["Might of the Tauren"] = {
280843,
},
["Might of the Sin'dorei"] = {
280845,
},
["Spinning Dazar'alor Disk Scene"] = {
280857,
},
["Strength of the Humans"] = {
280866,
},
["Strength of the Night Elves"] = {
280867,
},
["Strength of the Dwarves"] = {
280868,
},
["Strength of the Draenei"] = {
280869,
},
["Strength of the Gnomes"] = {
280870,
},
["Tales of de Loa"] = {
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
["Barrage Of Many Bombs - Random (DNT)"] = {
280983,
},
["Sorry Bud"] = {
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
["Rage Subsides"] = {
281038,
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
["Skip"] = {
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
["Mariner's Beacon"] = {
281073,
281082,
281097,
},
["Use Greater Control Charm"] = {
281095,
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
["Alliance Control"] = {
281114,
281115,
},
["Horde Control"] = {
281116,
281117,
},
["Mole Machine DNT"] = {
281124,
},
["[DNT] Revenant Inactive"] = {
281127,
},
["Piece of Eight"] = {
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
397378,
440547,
},
["PvP Supply Drop Open - Alliance Wins"] = {
281159,
397377,
440545,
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
["Mission Improbable: Krokk Guardian Aura"] = {
281172,
},
["Summon Thornspeaker"] = {
281173,
},
["[DNT] Norwington Aura"] = {
281175,
},
["Summon Highmountain Protector"] = {
281176,
},
["Torment of G'huun"] = {
281181,
},
["Quest Complete: Loaded For Bear"] = {
281183,
},
["Azerite Wound Force Cast (DNT)"] = {
281185,
},
["Summon Pack Horse"] = {
281192,
281193,
},
["Glorious Pennant"] = {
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
["Lil' Siege Tower Focus (DNT)"] = {
281221,
},
["Lil' Siege Tower (DNT)"] = {
281222,
},
["Cosmetic - On Fire (DNT)"] = {
281226,
},
["Banana Hoard"] = {
281227,
},
["Cart o' Cutlasses"] = {
281228,
},
["Blacktooth Brew"] = {
281229,
},
["Sweete's Feast"] = {
281230,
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
["Swift Landing"] = {
281240,
281413,
},
["Exotic Taste"] = {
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
340509,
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
["Yaungol Oil Stove"] = {
281286,
},
["Play Scene: Pirates Fall Back"] = {
281292,
},
["[DNT] The Secret Weapon"] = {
281294,
},
["Create Perfectly Ripe Banana"] = {
281306,
},
["Port"] = {
281309,
281310,
281313,
281498,
},
["[DNT] Blood Gate Cinematic"] = {
281321,
},
["Cancel Client Scene (DNT)"] = {
281322,
},
["Trade Wind's Vigor"] = {
281329,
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
["On Jaina's Ship"] = {
281378,
},
["Cleanup: Loaded For Bear"] = {
281379,
},
["Farmhand Cleanup"] = {
281380,
},
["[DNT] Alpha State 0%"] = {
281387,
},
["Times and Measures"] = {
281390,
},
["Drust Echo"] = {
281392,
},
["Portal Effect: Boralus"] = {
281405,
283145,
},
["Portal Effect: Dazar'alor"] = {
281406,
},
["Battleboar Cleanup"] = {
281408,
},
["Brug Check"] = {
281417,
},
["Binding"] = {
285939,
285954,
300416,
312168,
318408,
318410,
321040,
321413,
321920,
326568,
328903,
335729,
335731,
335795,
335796,
335844,
335847,
335981,
336858,
337304,
337305,
343059,
343070,
343076,
348587,
348588,
348595,
348596,
350400,
374539,
440761,
1233302,
},
["[DNT] Phase"] = {
281435,
410914,
410915,
411025,
411028,
411032,
411034,
411043,
411044,
411148,
411151,
465784,
1224557,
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
424987,
},
["Benevolent Spirits"] = {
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
["[DNT] Boat to Fate's End Exclusion Aura"] = {
281480,
},
["[DNT] Boat to Fate's End Exclusion Aura Cancel and Update"] = {
281481,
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
["Detonation!"] = {
281510,
},
["Unstable Catalyst"] = {
281514,
281515,
281516,
281517,
},
["Uldir Control Node - 01"] = {
281523,
},
["Uldir Control Node - 02"] = {
281524,
},
["Uldir Control Node - 03"] = {
281525,
},
["[DNT] Viq'Goth Attack Scene"] = {
281533,
},
["Talking Head"] = {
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
["Uncontested"] = {
281561,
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
283857,
283858,
285447,
285449,
285450,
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
["Learn Battle for Azeroth  Pathfinder"] = {
281577,
},
["Blood Screen Effect"] = {
281578,
},
["Start Shell Game [DNT]"] = {
281580,
},
["Adding"] = {
281581,
336124,
417162,
417164,
417165,
417169,
1256170,
1283695,
},
["Recruit Grunts"] = {
281582,
},
["Nazmir Stairs Scene"] = {
281583,
},
["BFA Launch Patch Magni Quest Launch"] = {
281585,
},
["Horde Axe Thrower"] = {
281594,
281596,
},
["Show's Over!"] = {
281601,
281602,
281603,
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
["Bartender"] = {
281632,
},
["Anduin Throne Sit"] = {
281643,
},
["Battleborn Essence"] = {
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
1282573,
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
["Alliance Footman"] = {
281653,
281656,
},
["Alliance Rifleman"] = {
281658,
281660,
},
["Alliance Priest"] = {
281662,
281664,
},
["Alliance Knight"] = {
281666,
281668,
},
["Recruit Troops"] = {
281669,
},
["[DNT] Finale Summons"] = {
281674,
281675,
281676,
281678,
281679,
281682,
281684,
281685,
281686,
281688,
281805,
},
["Cosmetic Scene - Ships Attacking Daelin's Gate"] = {
281681,
},
["Silver Hand Dummy"] = {
281695,
},
["Zul Jump Pad Visual [DNT]"] = {
281703,
},
["Wartorn Essence"] = {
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
["Force Cast Fail State Spells [DNT]"] = {
281710,
},
["Cut of Death"] = {
281711,
},
["Restlessness"] = {
281736,
281738,
281739,
281744,
},
["Flask of Invisibility (DNT)"] = {
281790,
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
["\"Cities in Dust\" Quest Accept [DNT]"] = {
281811,
},
["Under Cover of Darkness/The Imposter: Mod Stealth Level [DNT]"] = {
281836,
},
["Tradewinds"] = {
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
["[DNT] Death Trigger"] = {
281867,
281869,
},
["7.0 Artifacts - Warlock Order Formation - Start Scenario - Backup Area Trigger Teleport [DNT]"] = {
281868,
},
["Flight Master's Whistle Upgrade: Warfronts"] = {
281872,
},
["Blood Troll Cannibalize (DNT)"] = {
281885,
},
["_JKL - Mod Stat Test [DNL]"] = {
281896,
},
["Grizzek Rocket Hop"] = {
281901,
281902,
281917,
281920,
281921,
281922,
},
["Azerite Charge"] = {
281906,
454437,
454438,
},
["Taunt Proc Aura"] = {
281908,
},
["Secret Fish"] = {
345099,
},
["Murderous Swipes"] = {
281913,
281914,
},
["Queue for Darkshore"] = {
281915,
},
["Shadows of the Hunt"] = {
281919,
},
["Super Heroic Landing"] = {
281923,
},
["Zeppelin Burning"] = {
281924,
},
["Clear Weather"] = {
281929,
},
["Fatal Ambush"] = {
281932,
},
["Angry Ape"] = {
281938,
},
["Carrying Chibo"] = {
281941,
281945,
},
["Proper Recklessness"] = {
281942,
},
["Bot Scrambler"] = {
281944,
281947,
290091,
},
["Drop Chibo"] = {
281946,
},
["Civilized Slap"] = {
281950,
},
["Pterrordax Swoop"] = {
281954,
289674,
},
["FX - Test - Mind Blast + Stun (5 sec)"] = {
281958,
},
["Combined Power"] = {
281959,
},
["Poisonous Pufferfish"] = {
281964,
281976,
281977,
281988,
},
["Disable Landmine"] = {
281966,
},
["Tantalizing Flames"] = {
281980,
281981,
281982,
281989,
281995,
},
["Piranhado"] = {
281983,
281984,
281985,
281990,
},
["Chibo Hurt"] = {
281994,
},
["Crashing Heal"] = {
281998,
284505,
},
["[DNT] Despawn and Slow Fall"] = {
282006,
282008,
},
["Rejoin Fight"] = {
282015,
},
["Love is in the Arrow"] = {
282024,
},
["Off-Hand Strike"] = {
282028,
},
["Niuzao's Iron Hoof"] = {
282029,
},
["Multi-Sided Strike"] = {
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
["Fire in the Mist"] = {
282031,
288639,
},
["Ring of Hostility"] = {
282032,
284146,
284656,
284668,
297568,
},
["Jade Serpent"] = {
282033,
284157,
284159,
290721,
},
["Fire Thrower"] = {
282034,
},
["Blazing Phoenix"] = {
282040,
},
["Spirit Reflections"] = {
282048,
284173,
284174,
284425,
284426,
284427,
284428,
},
["Expose"] = {
282050,
282085,
432965,
435401,
438845,
},
["Unexposed"] = {
282070,
},
["Righteous Hammer"] = {
282073,
},
["Divine Mallet"] = {
287439,
},
["Philip Carter Tracey - Send Event"] = {
282075,
},
["Loa's Pact"] = {
282079,
282080,
},
["Bestial Combo"] = {
282082,
289556,
},
["Bestial Smash"] = {
282083,
283078,
},
["BOOM-O-MATIC 9000"] = {
282086,
282123,
282125,
286694,
377676,
383995,
383996,
},
["Cloth Scrap"] = {
282088,
},
["Hammer of Vengeance"] = {
282092,
282097,
282108,
},
["Gift of Wind"] = {
282098,
288305,
290570,
},
["Stripstorm"] = {
282099,
282100,
282101,
282102,
282103,
},
["Pa'ku's Wrath"] = {
282107,
282118,
282827,
283690,
},
["Embody Hero: Plague Knight"] = {
282111,
},
["Infiltrating"] = {
303381,
303398,
327354,
360337,
440319,
},
["Restore Alternate Power"] = {
282120,
},
["Abominable Enrage"] = {
282122,
},
["Carry Sack (Peasant)"] = {
282130,
},
["Keen Eyes"] = {
282133,
303372,
323554,
362738,
},
["Tantalizing Musk"] = {
282137,
},
["Tempting Offer"] = {
282138,
},
["Fast and Flatulent"] = {
282141,
},
["Titillating Proposition"] = {
282145,
},
["Plague Rot"] = {
282146,
329112,
341565,
},
["Emergency Evacuation"] = {
282150,
},
["Buster Cannon"] = {
283004,
287851,
287890,
288166,
289928,
290502,
290704,
},
["Divine Siegebreaker"] = {
282154,
},
["Gonk's Wrath"] = {
282155,
282830,
290700,
},
["Void Stone"] = {
282158,
284684,
284716,
285885,
286764,
286765,
286766,
287240,
},
["Tempest Caller"] = {
282162,
284569,
284597,
285884,
286748,
286749,
286750,
287233,
},
["Sinister Combatant's Satin Bracers"] = {
282164,
},
["Sinister Combatant's Satin Belt"] = {
282168,
},
["Trident of Deep Ocean"] = {
282171,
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
1230804,
},
["Kaldorei Sentinel"] = {
282173,
282274,
},
["Sinister Combatant's Satin Pants"] = {
282175,
},
["Reverberating Slam"] = {
282179,
282180,
289055,
311116,
372971,
372973,
},
["Sabotage Plague Bombs"] = {
282189,
},
["Megatomic Seeker Missile"] = {
282190,
282212,
282213,
},
["Sinister Combatant's Satin Mittens"] = {
282191,
},
["Sinister Combatant's Satin Boots"] = {
282194,
},
["Carry Plague Bomb"] = {
282197,
282232,
313308,
},
["Potion of Tides"] = {
282198,
},
["Abomination In Combat Spells"] = {
282201,
},
["Sinister Combatant's Satin Cloak"] = {
282204,
},
["Burned Out"] = {
282207,
},
["Potion of Tempest"] = {
282219,
},
["Pandaria Human Peasant Box Carry"] = {
282221,
},
["Potion of Storms"] = {
282224,
},
["Grant Abomination In Combat Spells"] = {
282226,
},
["Abomination Out of Combat Spells"] = {
282231,
},
["Darktide Harpoon"] = {
282234,
282239,
282240,
},
["Apetagonizer 3000"] = {
282236,
282247,
},
["WA Carry Bomb Thunder Hold New Peasant"] = {
282237,
},
["Plague Bomb Toss"] = {
282238,
},
["Apetagonize"] = {
282243,
},
["Push Mine Cart"] = {
282244,
},
["Kaldorei Archer"] = {
282251,
282267,
},
["Kaldorei Hunter"] = {
282253,
282273,
},
["Druid of the Branch"] = {
282256,
282272,
},
["Forsaken Alchemist"] = {
282258,
282279,
},
["Forsaken Lancer"] = {
282260,
282280,
},
["Forsaken Deathguard"] = {
282262,
282282,
},
["Forsaken Deadshot"] = {
282265,
282283,
},
["Keeper of the Grove Out of Combat Spells"] = {
282266,
},
["Keeper of the Grove In Combat Spells"] = {
282268,
},
["Moonglaive"] = {
282269,
282271,
286274,
},
["Sinister Combatant's Bow"] = {
282277,
},
["Embody Hero: Keeper of the Grove"] = {
282284,
},
["Sinister Combatant's Mail Armguards"] = {
282287,
},
["Sinister Combatant's Mail Waistguard"] = {
282290,
},
["Darktide Orb"] = {
282295,
},
["Abominable Enrage Ready"] = {
282297,
},
["Summon Kaldorei Chimaera"] = {
282300,
},
["Kaldorei Chimaera"] = {
282304,
},
["Sinister Combatant's Mail Leggings"] = {
282302,
},
["Sinister Combatant's Mail Gauntlets"] = {
282306,
},
["Sinister Combatant's Mail Treads"] = {
282309,
},
["Sinister Combatant's Leather Armguards"] = {
282312,
},
["Sinister Combatant's Leather Waistguard"] = {
282318,
},
["Sinister Combatant's Leather Leggings"] = {
282321,
},
["Sinister Combatant's Leather Gauntlets"] = {
282324,
},
["Sinister Combatant's Leather Treads"] = {
282327,
},
["Pouch of Smoke Bombs"] = {
282333,
282350,
},
["Sea Giant Form"] = {
282336,
287619,
},
["Sinister Combatant's Intuitive Staff"] = {
282343,
},
["Grunt Guardian"] = {
282348,
},
["Abomination: Summon Vehicle"] = {
282355,
},
["Pressure Release"] = {
282362,
473245,
},
["Summon Proudmore Gyrphon"] = {
282366,
282369,
},
["Proudmore Gryphon - Exit at Ship"] = {
282367,
},
["Embody Hero: Abomination"] = {
282374,
},
["Proudmore Gryphon - Exit at Target"] = {
282375,
},
["Cosmetic - Ice Bridge"] = {
282376,
},
["Enraged Ape"] = {
282379,
},
["Furious Ape"] = {
282380,
},
["Sentinel's Glaive"] = {
282381,
284213,
290163,
290164,
290174,
},
["Naga Witch Form"] = {
282383,
},
["Shear Mind"] = {
282384,
},
["Makrura Form"] = {
282385,
287686,
},
["Crab Pirate Form"] = {
282387,
287613,
},
["Huntress"] = {
282388,
},
["Servo-Claws"] = {
282393,
282394,
},
["Contribute Iron"] = {
282396,
282455,
282457,
282461,
282492,
282501,
282529,
282971,
},
["Contribute Wood"] = {
282397,
282456,
282458,
282462,
282496,
282503,
282531,
282972,
},
["Death Knell"] = {
282399,
},
["Gnomish Force Shield"] = {
282401,
},
["Spark Pulse"] = {
282406,
284283,
},
["Combat Phase Aura"] = {
282421,
353039,
},
["Storm Scales"] = {
283687,
},
["Ripe Green Cabbage"] = {
282426,
},
["Yummy Veggies"] = {
282429,
},
["Lacerating Claws"] = {
282444,
289560,
1244632,
},
["Train Troops"] = {
282445,
284910,
},
["Kimbul's Wrath"] = {
282446,
282447,
282597,
282834,
283500,
283508,
283691,
290617,
},
["Summon Short-Fused Bomb Bots"] = {
282554,
282555,
282556,
},
["Shadowy Ghost Visual State, Purple"] = {
282464,
299145,
},
["Voodoo Blast"] = {
282467,
282468,
282469,
},
["Summon Wavecrest Gyrphon"] = {
282470,
282600,
},
["Wavecrest Gryphon - Exit at Target"] = {
282472,
282601,
290064,
},
["Altar of Elders"] = {
282478,
282849,
},
["Spears"] = {
282481,
1288800,
1293620,
},
["Chronal Acceleration"] = {
282482,
},
["Crippling Gash"] = {
282484,
},
["Summon Glaive Thrower"] = {
282490,
},
["Requisition Troops"] = {
282494,
},
["Ping Assassin"] = {
282504,
},
["Temporal Recall"] = {
282505,
},
["Vine Grab"] = {
282507,
},
["Miranda's Test Aura"] = {
282512,
},
["Time Portal"] = {
282513,
411957,
1220764,
},
["Visage from Beyond"] = {
287817,
},
["Death Specter"] = {
282523,
282526,
},
["Invent!"] = {
282525,
282539,
},
["Death Empowerment"] = {
282533,
},
["Synchronous Thread - Mend Rift - Effect"] = {
282534,
294228,
},
["Agent of Demise"] = {
282540,
},
["Deathly Slam"] = {
282543,
282544,
},
["Armory"] = {
282557,
285157,
},
["Unlearn First Aid Bandages - Tailoring Not Present"] = {
282563,
},
["Unlearn First Aid Anti-Venoms - Alchemy Not Present"] = {
282564,
},
["Mooncrazed"] = {
282574,
},
["Summon Siege Cannon"] = {
282575,
318237,
},
["Wood Stores - Can Collect"] = {
282576,
},
["Resource Stores"] = {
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
["Bonfire Glow"] = {
282583,
},
["Delormi's Glitter"] = {
282587,
},
["Bleeding Wounds"] = {
282592,
},
["Summon Siege Cannon - Aura - Cancel"] = {
282593,
},
["Cosmetic - ChannelCastDirected Breakable (With Arcane)"] = {
282595,
},
["Altar"] = {
282598,
285156,
},
["Plague Bomb Barrage"] = {
282602,
282612,
},
["Unstable Azerite Flare"] = {
282604,
},
["Thick Skinned"] = {
282605,
},
["Unlearn Feathered Luffa - Tailoring Not Present"] = {
282606,
},
["Tree of Ages"] = {
282607,
},
["Tree of Eternity"] = {
282608,
},
["Eldritch Revelation"] = {
282623,
},
["Unstable Azerite Blast"] = {
282624,
},
["Incomplete Form"] = {
361934,
362020,
},
["Krag'wa's Wrath"] = {
282633,
282635,
282636,
282683,
284709,
},
["Glow Owl"] = {
282662,
282663,
},
["Gear Pile Effect"] = {
282665,
},
["Unlearn Inscription Recipes - Draenor Inscription Not Learned (DNT)"] = {
282677,
},
["Grove Gallop"] = {
282687,
},
["Restore the Trident"] = {
282688,
},
["Azerite Burning"] = {
282691,
},
["Synchronous Thread - Mend Rift - Visual"] = {
282697,
},
["Hurl Lightning"] = {
282700,
},
["Enlist Soldier"] = {
282701,
282704,
},
["Void Stone Combat Area"] = {
282705,
},
["Breathe Deep Marker Buff"] = {
282707,
},
["Summon Krackleboom's Balloon"] = {
282708,
},
["Pirate Den"] = {
282711,
},
["Into the Dagger"] = {
282717,
},
["Take the Portal"] = {
282722,
282987,
},
["Taxi Path Test"] = {
282725,
},
["Holding Horde War Banner"] = {
282732,
299384,
},
["Breathe Deep Marker Periodic"] = {
282733,
},
["Breathe Deep Marker Search"] = {
282734,
},
["Blight-Coated"] = {
282735,
},
["Loa's Wrath"] = {
282736,
},
["Embrace of the Void"] = {
283156,
283665,
284734,
286769,
},
["Zanchul Seance Phase"] = {
282739,
},
["Local Transportation - Boralus [DNT]"] = {
282740,
},
["Umbral Shell"] = {
295179,
1258176,
},
["Local Transportation - Zuldazar [DNT]"] = {
282744,
},
["The Fabric of Time"] = {
282746,
},
["Custody of the Deep"] = {
283066,
283070,
283075,
283092,
284772,
284801,
284803,
284806,
286696,
286698,
286701,
292653,
},
["Faerie Dragon Out of Combat Spells"] = {
282754,
},
["Embody Hero: Faerie Dragon"] = {
282756,
},
["Faerie Dragon In Combat Spells"] = {
282757,
},
["Altar Combat Area"] = {
282758,
},
["Horde War Banner (Small)"] = {
282759,
},
["Bombs Ready"] = {
282760,
},
["Bombs Gone"] = {
282761,
282762,
},
["Inert Golem Stun"] = {
282764,
},
["Re-enchanting Tide Watcher"] = {
282765,
},
["Enchant Tide Watcher"] = {
282769,
},
["Naga Hide"] = {
298466,
300797,
300800,
301076,
},
["Tank Shot"] = {
282776,
},
["Cutting"] = {
282784,
327194,
},
["Permanent Feign Death (Stun, Untrackable, Immune, Special Visual)"] = {
282787,
},
["Trigger Pa'ku's Wrath"] = {
282789,
},
["Loa Wrath Controller"] = {
282792,
},
["Trigger Akunda's Wrath"] = {
282793,
},
["Administer Cure-all"] = {
282794,
},
["Volatile Cure-all"] = {
282796,
287420,
},
["Defender - Has Discovered Attacker's Portal Camp"] = {
282797,
},
["Flight of the Faeries"] = {
282799,
},
["Platinum Plating"] = {
282801,
},
["Sinister Combatant's Etched Vessel"] = {
282803,
},
["Sinister Combatant's Discombobulator"] = {
282806,
},
["Sinister Combatant's Stormsteel Destroyer"] = {
282809,
},
["Severed Anguish"] = {
282812,
282813,
282814,
},
["Fire - large Cosmetic"] = {
282821,
},
["Summon Pa'ku"] = {
282822,
},
["Cry of the Fallen"] = {
282823,
286211,
286212,
286213,
},
["Stolen Stealthman 55"] = {
282824,
},
["Summon Crawler Mine"] = {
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
["Power Walk"] = {
282832,
},
["[REUSE ME] MTMM"] = {
282836,
},
["Crawler Mine - Abandon Vehicle"] = {
282837,
285734,
287345,
},
["Build Glaive Thrower"] = {
282838,
},
["Kul Tiran Orphan Whistle"] = {
282840,
},
["Arctic Armor"] = {
287282,
287284,
287418,
},
["Summon Akunda Caster"] = {
282846,
},
["Harpoon Launcher - Naga Visual"] = {
282848,
},
["Attacker - Has Gone Through Portal"] = {
282850,
},
["Sinister Combatant's Sorcerous Scepter"] = {
282851,
},
["Darktide Cannon Death"] = {
282852,
},
["Summon Crawler Mine - Aura"] = {
282856,
},
["Sinister Combatant's Polearm"] = {
282859,
},
["Sinister Combatant's Shanker"] = {
282862,
},
["Sinister Combatant's Spellblade"] = {
282865,
},
["Sinister Combatant's Deckpounder"] = {
282868,
},
["Sinister Combatant's Cutlass"] = {
282871,
},
["Glaive Bombardment"] = {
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
["Sinister Combatant's Shield"] = {
282876,
},
["Mine Stopper"] = {
282888,
},
["Sinister Combatant's Plate Armguards"] = {
282889,
},
["Throw Stone"] = {
282893,
1214711,
},
["Summon Crawler Mine - Aura - Bridge Approach"] = {
282897,
},
["Buzz Saw"] = {
282898,
282945,
291263,
450580,
452715,
452716,
},
["Portal Available"] = {
282899,
},
["Piston Smasher"] = {
282900,
282942,
282943,
},
["Capture Point Credit"] = {
282911,
334875,
},
["Relic of Antiquity"] = {
282912,
283157,
},
["Storm Attunement"] = {
282915,
},
["Oceanic Attunement"] = {
282916,
},
["Fill 'er up!"] = {
282917,
},
["Summon Dori'thur"] = {
282919,
282920,
},
["Trigger Gonk's  Wrath"] = {
282922,
},
["No Touching"] = {
282924,
},
["Cancel Dori'thur"] = {
282925,
},
["Flavor Spell"] = {
282928,
},
["Shatter Azerite"] = {
282929,
282933,
282956,
282958,
282959,
282960,
282961,
},
["Example"] = {
363587,
},
["Summon Timeweaver Delormi"] = {
282931,
},
["Timeweaver Delormi is Near"] = {
282932,
},
["Trigger Kimbul's  Wrath"] = {
282937,
283523,
},
["Summon Azerite Chest"] = {
282941,
},
["Saboteur Nearby"] = {
282951,
},
["Inspecting..."] = {
282953,
282954,
282955,
},
["Hide-No-More 2000"] = {
282957,
},
["Spy Reveal Enabled"] = {
282967,
347937,
},
["Ocean's Release"] = {
282968,
},
["Carry Crates"] = {
282973,
454194,
470659,
470660,
},
["The Ub3r-Spanner"] = {
282975,
},
["Chronal Aura"] = {
282977,
},
["Always Fail Aura"] = {
282984,
},
["Summon Goblin Hellion"] = {
282988,
},
["Goblin Hellion - Exit at Target"] = {
282989,
},
["Summon Riding Bat"] = {
282990,
},
["Summon Rusty Seafinch"] = {
282991,
282992,
},
["Summon Russel the Bard"] = {
282993,
282994,
},
["Melodic Barrage"] = {
282995,
282996,
},
["Summon Erma Milforth"] = {
282997,
282998,
},
["Ravasaur Leash"] = {
283000,
},
["On Deck Cosmetic"] = {
283003,
},
["Summon Reconfigured Perimeter Sentry"] = {
283007,
},
["Shocking Strike"] = {
283013,
},
["Puddle Stomp"] = {
283017,
},
["Spray Brine"] = {
283024,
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
["Trigger Infinite Shade of Delormi Exit"] = {
283047,
},
["Summon Hades Prescott"] = {
283057,
283058,
},
["Decrypt"] = {
283065,
},
["Phasing Aura"] = {
283068,
283937,
},
["Summon Time Rift"] = {
283074,
},
["Discombobulator Beam"] = {
283076,
},
["Sea Salt Shield"] = {
283080,
},
["Order Cannoneers"] = {
283082,
283083,
},
["Horde Cannoneers Waiting"] = {
283084,
},
["Increase Size - Cosmetic"] = {
283095,
426033,
449967,
},
["Ub3r-Module: Short-Fused Bomb Bots"] = {
283399,
},
["Timeweaver Delormi Channel"] = {
283099,
},
["Holding Treasure Sack + Pirate Flag (Vulpera Male)"] = {
283103,
},
["Mech Explosion"] = {
283113,
},
["Venture Co. Grill-Gun"] = {
283118,
},
["Embody Hero: Banshee"] = {
283121,
},
["Banshee Out of Combat Spells"] = {
283122,
},
["Banshee In Combat Spells"] = {
283123,
},
["Toss Grog"] = {
283125,
283138,
},
["Deathly Wail"] = {
286919,
286920,
},
["Planting Azerite Bomb"] = {
283128,
},
["Time Portal Increase"] = {
283131,
},
["Time Portal Decrease"] = {
283132,
},
["Empower Relic"] = {
283139,
},
["Magneto-Arm"] = {
283143,
283146,
283551,
295699,
305278,
305281,
},
["On Deck"] = {
283144,
},
["Anguished Momentum"] = {
283147,
},
["Summon Alliance Gyrocopter"] = {
283148,
283162,
},
["Mount Chimaera"] = {
283150,
},
["Alliance Gyro Copter - Exit at Target"] = {
283158,
},
["Ride Gryphon Hatchling"] = {
283160,
},
["Giant Crab"] = {
283161,
283164,
},
["Riverboat Machine Gun"] = {
283165,
283166,
},
["Timeweaver Delormi Pre-Portal Channel: Caverns of Time"] = {
283168,
},
["Ping Timeweaver Delormi - Activate Channel"] = {
283169,
},
["Ping Timeweaver Delormi - Deactivate Channel"] = {
283170,
},
["Ride Misha"] = {
283171,
283172,
},
["Summon Rexxar  (DNT)"] = {
283175,
},
["Summon Zelling   (DNT)"] = {
283176,
},
["Timeweaver Delormi 3 Sec Channel"] = {
283177,
},
["Ride Misha  (DNT)"] = {
283178,
},
["Arcing Leap"] = {
283182,
283183,
},
["Fistful of Axes"] = {
283186,
283203,
283205,
},
["SMaSH Tun"] = {
283188,
},
["Reading Scroll"] = {
283191,
},
["Spent Grains"] = {
283192,
286161,
},
["Kill Credit: Declaration Witnessed"] = {
283194,
},
["Conversation: Declaration"] = {
283195,
},
["Delay"] = {
283197,
332778,
345449,
415243,
439107,
461613,
469599,
},
["Cancel Conversation: Declaration"] = {
283198,
},
["Cold Crash"] = {
286117,
},
["Cargo Rope"] = {
283200,
283201,
283204,
},
["Leave"] = {
283202,
302724,
387078,
407845,
440945,
447223,
},
["Azerite Missile Blast (DNT)"] = {
283210,
},
["Directed Azerite Blast"] = {
283213,
283214,
283220,
283221,
},
["Guarded Stance"] = {
283216,
},
["Hold Purple Flame"] = {
283217,
284718,
},
["Rallying Cry!"] = {
283222,
283223,
305509,
305510,
},
["Embody Hero: Dryad"] = {
283225,
},
["Dryad Out of Combat Spells"] = {
283226,
},
["Dryad In Combat Spells"] = {
283227,
},
["Conversation: Instructions"] = {
283228,
},
["Hand of the Sea"] = {
283235,
284525,
},
["Sinister Combatant's Plate Waistguard"] = {
283239,
},
["Sinister Combatant's Plate Greaves"] = {
283242,
},
["Sinister Combatant's Plate Gauntlets"] = {
283245,
},
["Anims: Stand/Run/Fly/Swim/Walk/Sprint -> Hover"] = {
283246,
},
["Sinister Combatant's Plate Boots"] = {
283249,
},
["Conversation: On Strike"] = {
283253,
},
["Boat to Anglepoint Wharf"] = {
283254,
283607,
},
["Witch Doctor Channel"] = {
283256,
},
["Spiritwalker Channel"] = {
283257,
},
["Creepy Crab"] = {
283261,
},
["Rp Credit"] = {
283263,
289993,
290041,
290098,
290202,
290252,
290306,
290309,
291568,
291955,
294591,
},
["Rp Event Trigger"] = {
283265,
287646,
},
["Exit Iron Star (Teleport)"] = {
283267,
},
["Iron Star Spells"] = {
283268,
},
["Seance - Zanchul"] = {
283269,
283270,
},
["Nature's Empowerment"] = {
283277,
},
["Call of Nature"] = {
283278,
283279,
},
["Cosmetic - Sethrak Wear Radar Dish Helm"] = {
283281,
},
["Hex Priestess Channel"] = {
283283,
},
["Summon Advisor Belgrum"] = {
283284,
},
["Taxi Nodes"] = {
283288,
},
["Maintain Advisor Belgrum Summon"] = {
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
["Summon Trained Pterrodax"] = {
283313,
283317,
},
["Well Equipped"] = {
283315,
},
["Crowned Crab"] = {
283316,
},
["Boatride Credit"] = {
283319,
},
["Ride G.M.O.D"] = {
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
["Quantum Storm"] = {
283323,
283344,
},
["Up!"] = {
283327,
301912,
369954,
370397,
},
["Water Flight"] = {
283328,
283346,
283357,
},
["Push Arrow"] = {
283329,
},
["Rumbler's Purse"] = {
283330,
},
["Flying to Drustvar"] = {
283331,
292469,
},
["Iron Star Area Trigger - Damage"] = {
283332,
},
["Lord Admiral's Favor"] = {
283339,
},
["Player Credit Aura"] = {
283343,
316670,
},
["Dragonhawk Ride"] = {
283348,
285614,
},
["Swift Leaf"] = {
283349,
},
["Brawler's Purse - G.G. Engineering"] = {
283354,
},
["Brawler's Purse - Lord Sylysthrel"] = {
283364,
},
["Brawler's Purse - Xan-Sallish"] = {
283365,
},
["Inquisitor Notley"] = {
283366,
},
["Heart of Thorns"] = {
283370,
},
["Void Monster Visual"] = {
283369,
},
["Misha Charge"] = {
283373,
283641,
},
["Azerite Stomp"] = {
283374,
283382,
283385,
},
["Summon Augustus Hawks"] = {
283378,
283379,
},
["Azerite Massacre"] = {
283395,
283396,
},
["Ub3r-Module: Ub3r S3ntry Mk. X8.0"] = {
283401,
},
["Ub3r-Module: Ub3r-Improved Target Dummy"] = {
283403,
},
["Aviash - Exit at Target"] = {
283415,
290088,
},
["Teleport Madoran's Study"] = {
283416,
},
["Teleport Old Ironforge"] = {
283418,
},
["Maximum Thrust"] = {
283421,
283422,
283565,
283593,
},
["Send Trigger 42"] = {
283428,
},
["Engineering Expertise"] = {
283430,
},
["Launch T-Shirt"] = {
283434,
283451,
285329,
},
["Summon Sign"] = {
354894,
},
["Plague Vulnerability"] = {
283495,
},
["Commandeered Goblin Wrench"] = {
283502,
},
["Repair Siege Vehicle"] = {
283506,
},
["Infinite Delormi Exit Visual"] = {
283519,
},
["Infinite Dragonflight Transition"] = {
283531,
},
["Elk Form"] = {
283536,
},
["Bird Form"] = {
283537,
},
["Seal Form"] = {
283539,
},
["Infinite Delormi Channel"] = {
283545,
},
["Ultimate Demise"] = {
283548,
},
["Frontal Area Trigger"] = {
283549,
290295,
},
["Infinite Delormi Channel (3 SEC)"] = {
283550,
},
["Curse of Demise"] = {
283552,
283554,
},
["Ejection"] = {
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
283591,
},
["Ride Gyrocopter"] = {
283594,
283599,
386968,
},
["Summon Jaina to Ride Boat"] = {
283603,
},
["Soaring Dragon Kite"] = {
283613,
},
["Check if part 4 quests have all been accepted"] = {
283615,
},
["Zandalari Orphan Whistle"] = {
283620,
},
["Sparring Ping"] = {
283622,
283632,
},
["Spring-Loaded Flipper"] = {
283653,
},
["Springing Slam"] = {
283654,
283657,
291327,
},
["_JKL - SQL Helper 2"] = {
283656,
},
["Summon Darkforged Crusader"] = {
283663,
},
["Summon Anointed Disciple"] = {
283664,
},
["All Units Attack"] = {
283666,
},
["Crimson Tempest"] = {
283668,
1247227,
},
["Chimaera's Call"] = {
283683,
283684,
},
["Akunda's Wrath"] = {
283692,
},
["Flap Faster"] = {
283688,
289072,
},
["Teleport Ulduar"] = {
283696,
},
["Makarian Undertow"] = {
283701,
},
["Summon Targets"] = {
283704,
283707,
283725,
283758,
},
["Peon Rank 2"] = {
283705,
},
["Senior Peon"] = {
283710,
},
["Lead Peon"] = {
283711,
},
["Cosmetic - MountFlightIdle"] = {
283756,
},
["Peon Hideout"] = {
283761,
},
["Chained by Arthas"] = {
283767,
},
["Storm Spout"] = {
283769,
283793,
283794,
},
["Banshee Summon"] = {
283782,
},
["Kill Credit: Spirit of Vol'jin"] = {
283785,
},
["Black-out"] = {
283786,
284602,
},
["Spirit of Vol'jin"] = {
283791,
283797,
283902,
284773,
284774,
285366,
285368,
287950,
},
["Champion's Light"] = {
283795,
},
["Baine Bloodhoof"] = {
283798,
},
["Consume the Void"] = {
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
["Black-body Radiation"] = {
283809,
},
["Summon Leeroy Jenkins"] = {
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
["Embody Hero: AzerMEK Prototype"] = {
283824,
},
["AzerMEK Prototype In Combat Spells"] = {
283825,
},
["Experimental Locomotion"] = {
283826,
},
["Awaken Ancient"] = {
283827,
},
["Nanocombustion"] = {
283838,
},
["Engage Thrusters"] = {
283840,
},
["Summon Alliance Prisoner"] = {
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
298406,
298498,
305506,
305921,
},
["Shrapnel Blasta"] = {
283868,
283869,
},
["Arboreal Annihilation"] = {
283877,
288660,
},
["DRILL KILL"] = {
283880,
},
["Summon Mekkatorque"] = {
283885,
311853,
},
["Force Player Into Seat 3 (DNT)"] = {
283887,
283888,
},
["Vaporize Cannon"] = {
283893,
},
["Disenchant Interrupted"] = {
283896,
},
["Spirit of Vol'jin - Clean Up"] = {
283898,
},
["Xal Talk 01"] = {
283906,
},
["Call Xal"] = {
283908,
},
["Flight Master's Whistle Upgrade: Darkshore Warfront"] = {
283919,
285261,
},
["Carry Bowl"] = {
283920,
},
["Lancer's Charge"] = {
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
["Defending Jaina Proudmoore"] = {
283931,
283932,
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
["Summon Exploding Magmite"] = {
283956,
},
["Summon Horde Prisoner"] = {
283963,
283964,
},
["Hold Disenchantable Item (DNT)"] = {
283967,
283968,
},
["Scenario Teleport"] = {
283975,
294631,
},
["Betting Slip"] = {
283982,
},
["Stolen Supplies"] = {
283983,
},
["Blood-Soaked Top Hat"] = {
283984,
},
["Love Triangle"] = {
283987,
291791,
},
["Cover-Up"] = {
283988,
291792,
},
["Deep in Debt"] = {
283989,
291793,
},
["Lord Sylysthrel"] = {
283990,
},
["Thrall"] = {
283991,
},
["Huge Bag of Souls"] = {
283993,
},
["Shadowy Scroll"] = {
283994,
},
["Signed Confession"] = {
283995,
},
["Talanji Dispel"] = {
283998,
},
["Heart"] = {
284000,
291795,
},
["Hat"] = {
284001,
291796,
421635,
},
["Highest Bidder"] = {
284002,
},
["Lich King"] = {
284003,
},
["Invisible Shadow Monster"] = {
284004,
},
["Jeweled Sword"] = {
284005,
},
["Half-Eaten Amberseed Bun"] = {
284006,
},
["Red Dress Fibers"] = {
284007,
},
["Alliance Spy"] = {
284010,
},
["Bored"] = {
284012,
291800,
417892,
},
["Brutosaur Form"] = {
284013,
},
["Forgery"] = {
284014,
291801,
},
["Platysaur Form"] = {
284015,
},
["Fade to Black and Teleport"] = {
284016,
284019,
284222,
284450,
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
["Shoplifting"] = {
284017,
291802,
},
["Zeppelin Spit"] = {
284020,
},
["Pit Boss Buxdoggle"] = {
284022,
},
["Shadowmaster Skrizzik"] = {
284023,
},
["Libbiara Blightrunner"] = {
284024,
},
["Testimony"] = {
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
["I Don't Know"] = {
284026,
291807,
},
["Deploy Spark Bot"] = {
284042,
284049,
287691,
288410,
},
["Fire Lob Aura"] = {
284054,
},
["Fire Lob"] = {
284055,
},
["Play RTC: [TSW] Tyrande's Denial Credit"] = {
284056,
},
["Play RTC: [TSW] Tyrande's Denial"] = {
284057,
},
["Ancient Drust Relic Visual (DNT)"] = {
284060,
},
["Walking the Shadows"] = {
284063,
},
["Nature's Roots"] = {
284071,
284109,
284110,
284122,
},
["Hiding in Barrel"] = {
284080,
},
["Ruby Beam"] = {
284081,
284105,
284422,
},
["AzerMEK Beam"] = {
284082,
284127,
284128,
284133,
},
["Out of Hiding"] = {
284085,
},
["Watery Base"] = {
284086,
},
["Successful Defense"] = {
284089,
},
["Sunwell Corruption"] = {
284090,
},
["Heritage of the Zandalari"] = {
284091,
294134,
},
["Send Event - Recruit Ignis"] = {
284092,
},
["Heritage of Kul Tiras"] = {
284093,
294135,
},
["Dive to Safety"] = {
284095,
286123,
},
["Gaze of the Loa"] = {
284098,
},
["Trial"] = {
284099,
291770,
},
["Summon Talanji"] = {
284104,
285363,
},
["Summon Roots"] = {
284111,
},
["Lithia Respawn Event [DNT]"] = {
284114,
},
["Conversation: Commander Mokor"] = {
284115,
},
["Conversation: Bladeguard Sonji"] = {
284119,
},
["Thunderous Boom"] = {
284120,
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
["Car"] = {
284132,
},
["Sinister Challenger's Bounty"] = {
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
["Open Treasure"] = {
284143,
},
["Heavy Thrusters"] = {
284145,
},
["Shinies!"] = {
284147,
284148,
},
["Summon Fractured Memory"] = {
284150,
},
["Quest Credit: Gloomtide Strand Captured"] = {
284156,
},
["Circular Saw"] = {
284158,
},
["Fade Out + In (Until Canceled)"] = {
284160,
409090,
461977,
},
["Voltaic Flash Visual"] = {
284161,
},
["Voltaic Flash"] = {
284262,
288938,
288968,
},
["Genn Leaves War Room"] = {
284170,
},
["Kill AzerMEK Beam Endpoint"] = {
284172,
},
["Zeppelin Explosion"] = {
284178,
},
["Ping Kimbul"] = {
284181,
},
["Discouraging Swipe"] = {
284185,
},
["Kill Credit: Roles Collect"] = {
284186,
},
["Bilge Rat for a Day"] = {
284195,
},
["Bilge Rats Banner"] = {
284199,
284343,
},
["Sinister Combatant's Bounty"] = {
284207,
284208,
284209,
284210,
284211,
},
["Azala Guardian Aura"] = {
284229,
},
["Liam Guardian Aura"] = {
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
["Climbing"] = {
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
["Nomi's Wine"] = {
284238,
},
["Corpse Fling"] = {
284241,
284242,
284246,
284247,
},
["Wine Glass"] = {
284243,
345895,
},
["Opening Statements Conversation"] = {
284244,
291828,
},
["Bwonsamdi's Bargain"] = {
284245,
289422,
289424,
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
["Summon Brynja"] = {
284261,
284413,
286656,
},
["Bouncing Blade"] = {
284263,
285028,
285047,
285050,
285055,
285056,
285058,
285134,
},
["Carrying Baby Torga"] = {
284265,
},
["Cancel Summon Brynja"] = {
284272,
},
["Summon Vorrik"] = {
284274,
},
["Contract: 7th Legion"] = {
284292,
},
["Bind Souls"] = {
284276,
284280,
297020,
297021,
},
["Contract: The Honorbound"] = {
284295,
},
["Embody Hero Dummy Aura"] = {
284278,
},
["Conversation: Welcome"] = {
284281,
},
["Summon Second Pet"] = {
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
["Summon Sethraliss"] = {
284300,
},
["Storm Lash"] = {
284302,
284305,
},
["Inspiring Charge"] = {
284308,
286193,
287870,
460033,
},
["Bilge Rat Frenzy"] = {
284309,
},
["Kill Credit - Body Exhumed (DNT)"] = {
284314,
},
["Cooking: Impossible Drop Flag When Stunned Trigger"] = {
284315,
},
["Clear Storm"] = {
284317,
},
["Sinister Rival's Bounty"] = {
284318,
284319,
284320,
284321,
284322,
},
["Sinister Duelist's Bounty"] = {
284323,
284324,
284325,
284326,
284327,
},
["Sinister Elite Bounty"] = {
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
["Summon Jani"] = {
284339,
},
["Cleanse Remains"] = {
284340,
},
["Glowing Red Eyes"] = {
284344,
},
["No Pull"] = {
284348,
},
["Command Brynja"] = {
284351,
286658,
286667,
},
["Raise Dark Ranger"] = {
284353,
284364,
284386,
284387,
291133,
291135,
},
["Murloc Mining"] = {
284355,
284356,
},
["Words of Akunda"] = {
284358,
299653,
},
["Sea Storm"] = {
284360,
284361,
284367,
284370,
},
["Invisible Man Transform Cancel"] = {
284368,
},
["Dust Puff (DNT)"] = {
284372,
},
["Death's Presence"] = {
284376,
},
["Unliving"] = {
284377,
},
["Bwonsamdi Energize"] = {
284380,
},
["Night Warrior Skybox"] = {
284382,
290853,
},
["Sea's Temptation"] = {
284383,
289160,
289178,
},
["Crescent Moon Skybox"] = {
284385,
291501,
},
["Tempting Song"] = {
284404,
284405,
284406,
284410,
284616,
},
["Sea's Demise"] = {
284407,
},
["Enchant Runic Power Core"] = {
284415,
},
["Scorching Ground"] = {
425438,
},
["Summon Frost Orb"] = {
284435,
},
["Seal of Reckoning Generate Stack"] = {
284437,
},
["Vol'jin's Death Scene"] = {
284444,
},
["Bwonsamdi's Boon"] = {
284446,
284568,
288189,
290373,
},
["Teleport Loch Modan"] = {
284452,
},
["Realm of Death"] = {
284455,
},
["Three's Company"] = {
284456,
},
["Beacon"] = {
284464,
330889,
},
["Unleashed Earth"] = {
398883,
398941,
},
["Aura of Retribution"] = {
284468,
},
["Spirit Vortex"] = {
284475,
284478,
284479,
},
["Void Stone Combat Area End"] = {
284477,
},
["Free Harvester"] = {
284482,
},
["Chatter"] = {
284483,
},
["Loa Wrath Controller (Mythic)"] = {
284484,
},
["Teleport to Death Realm"] = {
284486,
},
["Green Shield"] = {
284487,
},
["Trigger Krag'wa's Wrath"] = {
284490,
},
["Disable Green Shield"] = {
284491,
},
["Trigger Bwonsamdi's Wrath"] = {
284492,
284690,
},
["Cancel Death Phase"] = {
284494,
},
["Spawn Nugg/Jussho"] = {
284497,
},
["Mass Teleport Effect"] = {
284498,
},
["Cosmetic - Void Base"] = {
284499,
},
["Bolt Spitter"] = {
284501,
284503,
292691,
},
["Xal Finish"] = {
284504,
},
["Repair Protocol"] = {
284507,
286309,
},
["Disable Red Shield"] = {
284509,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 2 - Ping"] = {
284510,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 1 - Ping"] = {
284515,
},
["Quickened Pulse"] = {
1266845,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 3 - Ping"] = {
284520,
},
["Spirit Expulsion"] = {
284521,
},
["Woodland Poison Notify Caster"] = {
284523,
},
["Call To Arms"] = {
284524,
},
["End Multi-Sided Strike"] = {
284526,
},
["Diamond of the Unshakeable Protector"] = {
284527,
},
["Blinding Faith Call"] = {
284528,
},
["Purple Shield"] = {
284532,
},
["Disable Purple Shield"] = {
284534,
},
["Summon Phantom of Retribution"] = {
284540,
},
["Summon Phantom of Rage"] = {
284542,
},
["Summon Phantom of Slaughter"] = {
284543,
},
["Summon Phantom of Ruin"] = {
284544,
284545,
},
["Depleted Diamond"] = {
284546,
},
["Solar Bulwark"] = {
284548,
284552,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 1 - Ping for Last Question"] = {
284550,
},
["Yellow Shield"] = {
284551,
},
["Disable Yellow Shield"] = {
284553,
},
["Blue Shield"] = {
284555,
},
["Amethyst of the Shadow King"] = {
284558,
},
["Disable Blue Shield"] = {
284560,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 2 - Ping for Last Question"] = {
284564,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 3 - Ping for Last Question"] = {
284566,
},
["Orange Shield"] = {
284570,
},
["Play Scene, Lightforged Support (DNT)"] = {
284571,
},
["Disable Orange Shield"] = {
284572,
},
["For Anasterian!"] = {
284579,
},
["Trigger Aura"] = {
284580,
284581,
296335,
296352,
435417,
},
["Wild Azerite Shot"] = {
284589,
289994,
},
["Azerite Bombardment"] = {
284590,
},
["Relinquish Power"] = {
284598,
},
["Disenchanting Carefully"] = {
284604,
},
["Black-out Conversation"] = {
284605,
},
["Ping Quest Complete (DNT)"] = {
284606,
},
["Raise Spirit"] = {
284608,
},
["Ruby of Focused Animus"] = {
284611,
},
["Focused Animus"] = {
284614,
284624,
},
["Rumbly Dirts"] = {
284623,
},
["Hand Free"] = {
284626,
},
["Disenchant Drust Relic"] = {
284627,
285279,
285506,
},
["Xal Leaves Dagger"] = {
284629,
},
["Placing Trident"] = {
284634,
},
["Placing Crown"] = {
284635,
},
["Placing Stone"] = {
284636,
},
["Manning a Harpoon Gun"] = {
284637,
},
["Flames of A'lar"] = {
284639,
},
["Return with Bombs Credit"] = {
284641,
},
["Dagger Empty"] = {
284646,
},
["Aura of Krag'wa"] = {
284650,
284655,
},
["Summon Ash'alah"] = {
284649,
285209,
},
["Test Team Up 1"] = {
284651,
},
["Airship Showdown"] = {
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
["Seal of Purification"] = {
286537,
},
["Bwonsamdi's Wrath"] = {
284663,
284666,
284673,
284687,
},
["Summon Rideable Ship A Pterrordax"] = {
284665,
},
["Create Dwarven Stout"] = {
284667,
},
["Flash of Phoenixes"] = {
284669,
},
["Cancel Summon Wisp"] = {
284670,
},
["Ping Sira"] = {
285188,
286729,
},
["Meteor Leap"] = {
284686,
284715,
293439,
296039,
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
["Naga Banner"] = {
284698,
},
["Empowered Stoneform"] = {
284699,
284913,
285650,
},
["Bombardment Controller"] = {
284714,
284717,
},
["Summon Lumberjack (DNT)"] = {
284732,
},
["Grievous Axe"] = {
284740,
284781,
290955,
},
["Shade Spawn"] = {
284743,
284745,
},
["Necrotic Overflow"] = {
284748,
284749,
285252,
},
["Learn Battle for Azeroth Pathfinder"] = {
284751,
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
["Catastrophic Tides"] = {
284760,
288696,
},
["Tidal Empowerment"] = {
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
["Convo Cooldown"] = {
284775,
},
["Crackling Power Cosmetic Beam"] = {
284782,
},
["Altar of Storms"] = {
284792,
},
["Exit"] = {
284794,
284795,
287486,
291531,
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
392327,
404786,
404798,
423793,
424700,
428108,
459439,
460683,
461052,
469212,
470340,
470341,
1221147,
1221205,
1221206,
1226554,
1239286,
1249798,
1252129,
1252447,
1253288,
1262407,
1262617,
1285790,
1285792,
},
["Grossly Incandescent!"] = {
284798,
},
["Derek Proudmoore Revived (DNT)"] = {
284800,
},
["Brilliant Aura"] = {
284802,
},
["Proto Layered Optimal Titan Armor"] = {
284811,
},
["Leave G.M.O.D"] = {
284813,
},
["Emerald of Earthen Roots"] = {
284814,
},
["Build Forsaken Blight Thrower"] = {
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
["Escorting Sef Iwen"] = {
284829,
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
["Blight Bombardment"] = {
284849,
284853,
284855,
284861,
284866,
285049,
288926,
},
["Ability Callout Gift of Wind Convo 03"] = {
284850,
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
["Greater Tidal Empowerment"] = {
284864,
},
["Tidepriest Soul Visual"] = {
284867,
289247,
},
["Mist Wall"] = {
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
["Ship Controller"] = {
284880,
},
["Opal of Unleashed Rage"] = {
284881,
},
["Ghostly Sight"] = {
284884,
},
["Self-Trimming Hedge"] = {
284885,
292332,
292333,
292985,
294954,
},
["Void Ring"] = {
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
["Larry Rep Dude 1"] = {
284896,
},
["Sira's Glaive Swipe Visual"] = {
284899,
},
["Deep Horde - Rep Dude Reputation 1"] = {
284900,
},
["Avatar of Suffering"] = {
284901,
284902,
284909,
},
["Eyepatch"] = {
284907,
},
["Carry Ancient Metal"] = {
284908,
},
["Meteor Step"] = {
284960,
},
["Nazjatar Rep Dude 1 - XP Bar"] = {
284916,
},
["Plague of Toads"] = {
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
["Translocation Pedestal Visual (Brackish Orb)"] = {
284931,
},
["Mass Suffering"] = {
284935,
284936,
},
["Warden's Prison"] = {
284946,
284947,
284948,
284949,
315383,
},
["Maiev's Glaive"] = {
284951,
284952,
},
["Dead Parrot"] = {
284954,
},
["Carry Molten Metal"] = {
284955,
},
["Maiev's Guide"] = {
284956,
},
["An End to Suffering"] = {
284957,
},
["Leave the Shadows"] = {
284962,
284963,
},
["Vol'jin Escorted"] = {
284964,
},
["Teleport to Elevator"] = {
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
["Level Up: Training Complete"] = {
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
["Move Laminaria to Position"] = {
284993,
},
["Zombie Dust"] = {
284994,
284995,
292269,
},
["Larry Rep Dude 1 Is Near"] = {
284996,
},
["Kelp-Wrapped Fists"] = {
284997,
285378,
},
["Forge!"] = {
284999,
285001,
},
["Kelp-Wrapped"] = {
285002,
},
["Zombie Dust Totem"] = {
285003,
},
["Walking Through Memories"] = {
285004,
},
["Larry Rep Dude 1 - Interact Credit"] = {
285008,
},
["Signal Nathanos"] = {
285012,
285013,
},
["Coin Shower"] = {
285014,
285027,
285046,
405493,
405616,
405617,
},
["Cancel Signal Nathanos"] = {
285016,
},
["Ire of the Deep"] = {
285017,
285070,
285071,
285072,
288061,
288109,
288113,
},
["Shiny Shard of the Scale - Equip Effect - New Version 8.1"] = {
285023,
},
["Larry Rep Dude 2 - Interact Credit"] = {
285033,
},
["Larry Rep Dude 2"] = {
285035,
},
["Larry Rep Dude 2 Is Near"] = {
285036,
},
["Cancel Auras (DNT)"] = {
353496,
354014,
354301,
363285,
},
["Create Unsanctified Storm Silver Ore"] = {
285051,
},
["Silence, Mortal!"] = {
285057,
},
["Locked in Awe"] = {
285059,
},
["Gift of N'Zoth"] = {
285061,
},
["Gift Given"] = {
285062,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
