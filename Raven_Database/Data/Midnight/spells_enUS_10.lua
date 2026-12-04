local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Xalan the Feared's Clench"] = {
214620,
},
["Warlord's Fortitude"] = {
214622,
214624,
},
["Shadowflame Burst"] = {
214627,
214628,
242554,
242555,
242565,
242643,
242644,
406783,
1257799,
1257802,
},
["Shattering Bolts"] = {
214629,
},
["Arcane Energy Trap Aura"] = {
214630,
},
["Dejahna's Inspiration"] = {
214633,
214637,
281456,
},
["Ebonbolt"] = {
214634,
214851,
228599,
257537,
257538,
284752,
284815,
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
["Steely Scales"] = {
214643,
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
["Blessed Bandage"] = {
214689,
227820,
228760,
259483,
259484,
},
["Brittle Plating"] = {
214691,
},
["Resonating Plate"] = {
214693,
214698,
214700,
214704,
},
["Phyrix's Embrace"] = {
214694,
214705,
234689,
234693,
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
["Storm's Rage"] = {
214713,
217365,
},
["Fel Grip and Teleport"] = {
214719,
214730,
214751,
},
["The Fangs of Ashamane - Abandon"] = {
214722,
214724,
214727,
},
["Enter Stormwind"] = {
214723,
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
214747,
214748,
214749,
214757,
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
["Ebonchill"] = {
214775,
},
["It's Cold Outside"] = {
214776,
},
["Jagged Shard"] = {
214777,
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
470374,
},
["Scrolls Conversation"] = {
214788,
},
["Brinedeep Bottom-Feeder"] = {
214791,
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
214814,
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
237692,
237706,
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
["Drain Future"] = {
214834,
},
["Confrontation at the Black Temple: Step 01 Completed Conversation - Part 1"] = {
214835,
},
["Flaming Keg"] = {
214852,
},
["Dummy Tooltip and General Passive"] = {
214859,
214863,
214866,
214867,
},
["Burning Bond"] = {
214873,
},
["Beasts of Nightmare"] = {
214876,
},
["Gripping Fog"] = {
214877,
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
["Corrupt Allies of Nature"] = {
214884,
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
["Rite of Unbinding"] = {
214953,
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
["Sheathed in Frost"] = {
214962,
},
["Invisible Damage Reduction"] = {
214963,
},
["Bloody Blade"] = {
214967,
},
["Gaseous Bubble"] = {
214971,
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
214993,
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
["Pause Time"] = {
215005,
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
["Quest Accept: Valewalker's Burden"] = {
215021,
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
["Magical Remnants"] = {
215043,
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
["The Walls Fell"] = {
215057,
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
215068,
215069,
215074,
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
215090,
215157,
},
["Experiment"] = {
215093,
},
["Naj'entus's Vertebrae"] = {
215096,
227201,
227203,
},
["Teleport: Out of Alodi's Vault"] = {
215097,
},
["Javelin Toss"] = {
215106,
},
["Quest Complete: Valewalker's Burden"] = {
215108,
},
["The Kingslayers"] = {
215112,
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
["Congealing Goo"] = {
215120,
215126,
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
["Fetid Regurgitation"] = {
215127,
224437,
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
247414,
284298,
284739,
284742,
284975,
360173,
435393,
1217320,
1219667,
},
["Champion: Kor'vas Bloodthorn"] = {
215148,
},
["Raddon's Cascading Eyes"] = {
215149,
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
["Long-Forgotten Hippogryph"] = {
215159,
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
["Thundergod's Vigor"] = {
215176,
},
["Jeremy's Test Decal"] = {
215180,
},
["Flames of the Pit"] = {
215183,
},
["Lob Spear"] = {
215185,
215187,
259603,
259608,
259609,
},
["Gurglrgmrgl!"] = {
215186,
223412,
},
["Gut Fish - Visual"] = {
215190,
},
["Strange Gem"] = {
215193,
227164,
},
["Phased Webbing"] = {
215196,
215197,
215198,
},
["Frostrune Scroll"] = {
215199,
215208,
},
["Hinder"] = {
215204,
},
["Gathering Arcane Water"] = {
215207,
},
["Anund's Last Breath"] = {
215209,
215210,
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
["Capsize Blast"] = {
215236,
},
["Capsize"] = {
215237,
215283,
231200,
},
["Cleaning Duty"] = {
215238,
},
["Scorchrune Scroll"] = {
215239,
215240,
},
["Kill Credit: Blacksmith Kyriel"] = {
215242,
},
["Speak to NPC"] = {
215243,
},
["Leyrune Scroll"] = {
215244,
215246,
215249,
},
["Automated Sweeper"] = {
215245,
215252,
},
["Shroud of the Naglfar"] = {
215247,
215248,
},
["Mother Shahraz's Seduction"] = {
215250,
236523,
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
["Fragile Echoes"] = {
215266,
225281,
225292,
225294,
225297,
225298,
225366,
429020,
},
["Fragile Echo"] = {
215267,
215270,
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
215293,
215296,
215314,
371331,
371332,
376323,
377322,
378449,
383106,
385569,
388094,
392797,
395962,
405290,
1240856,
1240857,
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
["Boost 2.0 - Creatre - Pyroblast Caster - Spawn Actions"] = {
215305,
},
["Pain Lash"] = {
215306,
},
["AI Cast - Felblaze Oil"] = {
215308,
},
["Applying"] = {
215309,
298668,
319666,
319697,
319698,
319699,
445523,
1255295,
1261058,
1266227,
},
["Felblaze Oil"] = {
215310,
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
215315,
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
["Inconspicuous Crate"] = {
215329,
},
["Coordinate"] = {
215333,
},
["Nether Touch"] = {
215334,
254066,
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
426061,
426063,
426064,
426066,
428943,
429491,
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
["Withered Woe"] = {
215369,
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
215410,
215415,
215427,
215432,
215445,
215446,
215447,
215487,
226530,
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
["Sentinel's Watch"] = {
215435,
215448,
},
["Convection"] = {
215440,
215441,
372083,
372085,
372086,
416715,
},
["Necrotic Venom"] = {
215443,
215449,
215451,
215452,
215459,
215460,
215461,
215464,
215469,
218831,
233434,
259369,
331192,
358012,
},
["Crystal Breath"] = {
215450,
309420,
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
["Expel Shadows"] = {
215466,
215471,
215475,
234217,
234283,
234529,
234875,
},
["Collapsing Shadow"] = {
215467,
215476,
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
["Spirit Well"] = {
215484,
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
["Ensemble: Brutal Gladiator's Plate Armor"] = {
215490,
238953,
},
["Ghostly Visage"] = {
215491,
},
["Violent Rupture"] = {
215503,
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
["Draenor Challenger's Armaments"] = {
215536,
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
["Mastercraft Gravewing"] = {
215545,
},
["Protect Lyana: Participation Aura"] = {
215548,
},
["Kill Credit: Protect Lyana"] = {
215549,
},
["Ghastly Allure"] = {
215552,
},
["End Event"] = {
215554,
},
["Ratstallion"] = {
215558,
},
["Pygmy Owl"] = {
215560,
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
215576,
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
215582,
222037,
222996,
222997,
269256,
},
["Malace in Vrykul Land: Alliance - Unlearned Taxi Dalaran --> Valdisdall"] = {
215595,
},
["Malace in Vrykul Land: Horde - Unlearned Taxi Dalaran --> Valdisdall"] = {
215597,
},
["Holy Enchantment"] = {
215598,
215601,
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
220288,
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
217824,
},
["Justicar's Vengeance"] = {
215661,
408394,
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
["Murky Secretion"] = {
215678,
215683,
215717,
},
["Phin Ping - Open Cocoon"] = {
215682,
},
["Conversation - God-King Scene"] = {
215685,
216972,
},
["Enter The Violet Hold"] = {
215687,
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
["Howling Souls"] = {
215710,
215712,
329978,
342207,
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
["Create Arcane Amplifier"] = {
215740,
},
["Anguished Wail"] = {
215742,
},
["Reveal Demon"] = {
215743,
},
["Sharpen Sword"] = {
215744,
},
["Spawn of Serpentrix"] = {
215745,
215750,
358859,
},
["Confounding Cry"] = {
215746,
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
255110,
255111,
255112,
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
455471,
1231833,
1244330,
1244510,
1245248,
},
["Particle Arranger"] = {
215751,
},
["Disabling Shot"] = {
215755,
215756,
},
["Petey"] = {
215757,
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
["Flamescale"] = {
215766,
215767,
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
["Summon Fel Familiars"] = {
215842,
},
["Zone Support - All Zones / Building Activation Manager"] = {
215843,
255686,
},
["Fel Familiar"] = {
215844,
215847,
},
["Dispersed Spores"] = {
215845,
},
["Six Soul Bag"] = {
215850,
215853,
215858,
215865,
215866,
215867,
215868,
215869,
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
215860,
215872,
215876,
},
["Stalking Shadows"] = {
215861,
215873,
215883,
436950,
436996,
},
["Event: Player to Vargoth"] = {
215862,
},
["Aura: Vargoth Ping Player"] = {
215863,
},
["Rising Tides"] = {
215874,
218554,
242458,
268027,
440293,
1283141,
1283142,
1283144,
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
["Matron of Imps - Build Random Imp"] = {
215892,
},
["Permanent Feign Death (Burned v2)"] = {
215899,
},
["Volatile Energy"] = {
215902,
215908,
215913,
215917,
230236,
230241,
230242,
451303,
1255489,
},
["Fel Orb Explosion"] = {
215905,
},
["Iresoul's Healthstone"] = {
215909,
},
["Khadgar's Wand v2"] = {
215910,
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
["Boots of Efficiency"] = {
215915,
},
["Emergency Pirate Outfit"] = {
215916,
},
["Truthguard Area Trigger"] = {
215919,
227258,
254055,
364956,
},
["Guardian Nova"] = {
215921,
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
["Rupturing Skitter"] = {
215929,
},
["See Efrina"] = {
215930,
215932,
},
["See Tahu"] = {
215933,
215934,
},
["Slightly Chewed Insult Book"] = {
215935,
},
["Soul Sap"] = {
215936,
215938,
215940,
304164,
},
["Wand Spark"] = {
215937,
},
["Cosmetic - Holy Glow"] = {
215939,
},
["Diseased Pustule"] = {
215943,
215945,
215946,
215950,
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
215956,
215964,
215965,
216010,
216011,
216012,
216013,
216014,
216015,
},
["Xaviers Curiosity"] = {
215957,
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
215971,
215975,
},
["Carrion Nightmare"] = {
215973,
215988,
465266,
466079,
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
215993,
235984,
235992,
},
["Transform to Withered"] = {
215994,
},
["Odyn's Gaze"] = {
215997,
},
["_JKL - Aciton Set Focus Bug"] = {
215998,
},
["Corrupting Chaos"] = {
216009,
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
260585,
262248,
279035,
281780,
400608,
427468,
427474,
428691,
441897,
},
["Volatile Wound"] = {
216024,
},
["Nether Zone"] = {
216026,
216027,
465283,
465284,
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
216042,
230167,
230207,
230211,
},
["Dread Flame"] = {
216043,
},
["Cry of the Tormented"] = {
216044,
},
["Ensemble: Chain of the Scarlet Crusade"] = {
216045,
},
["Ensemble: Scale of the Scarlet Crusade"] = {
216046,
},
["Summon Guviena"] = {
216056,
216057,
},
["Perseverance of the Ebon Martyr"] = {
216059,
},
["Summon Archmage Vargoth"] = {
216060,
},
["Seeker's Shadow"] = {
216066,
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
["Starting Area Marker (H)"] = {
216079,
},
["Archmage Vargoth is near"] = {
216080,
},
["Mechanical Bomb Squirrel"] = {
216085,
216092,
216093,
320793,
320825,
320830,
},
["Rampaging Slam"] = {
216088,
},
["Ritssyn Flamescowl"] = {
216089,
},
["Aw, Nuts!"] = {
216099,
},
["Uncontrolled Blast"] = {
216110,
216111,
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
269973,
},
["Blood Corruption"] = {
216128,
252595,
252600,
253579,
255045,
255705,
262987,
277048,
454007,
},
["Corrupted Fang"] = {
216129,
},
["Summon Shriveled Eyestalk"] = {
216131,
216132,
},
["Shroudseeker"] = {
216133,
},
["Flamescowl"] = {
216139,
},
["Feather Dance"] = {
216142,
216198,
216205,
},
["Inifinite Warp"] = {
216146,
},
["Fiery Nature"] = {
216152,
216159,
},
["Eredar Twins"] = {
216153,
216156,
216162,
},
["Summon Eredar Twin"] = {
216154,
},
["Lady Sacrolash"] = {
216157,
},
["Grand Warlock Alythess"] = {
216160,
},
["Oculus Ground Teleport"] = {
216163,
},
["Felsoul Slam"] = {
216164,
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
216186,
},
["Summon Pulsing Crystals"] = {
216193,
},
["Consecrate"] = {
216200,
216220,
216221,
233903,
236730,
236731,
236732,
},
["Decoy"] = {
216209,
440553,
440562,
},
["Shadowsoul Bolt"] = {
216210,
},
["Conversation - Vydhar Flavor"] = {
216211,
},
["Fly to Trueshot Lodge"] = {
216213,
216216,
},
["Ritual Focus"] = {
216215,
216223,
216226,
216529,
216530,
216534,
346447,
},
["Blazing Resolution"] = {
216227,
},
["Sigil of Power"] = {
216228,
216229,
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
["Crystal Bolt"] = {
216243,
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
["Flame Lick"] = {
216267,
228226,
228227,
228228,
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
["Restrict Vision"] = {
216277,
216289,
},
["Chill to the Bone"] = {
216291,
216294,
},
["Through to the End"] = {
216293,
},
["Frosty Blast"] = {
216296,
216304,
},
["Summon Gravel"] = {
216297,
},
["Summon Shard"] = {
216298,
},
["Rush of Essence"] = {
216303,
},
["Nightborne Soulstone"] = {
216307,
233595,
233621,
235223,
},
["The Silver Hand"] = {
216318,
},
["Eat While Sitting"] = {
216322,
262289,
},
["Avenging Crusader"] = {
216331,
216371,
281465,
394088,
},
["Potato Stew"] = {
216333,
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
["Star Sign: Dragon"] = {
216344,
},
["Star Sign: Hunter"] = {
216345,
},
["Rack of Ribs"] = {
216347,
216354,
},
["Arcane Bombardment"] = {
216349,
216350,
216351,
291230,
332892,
352556,
384581,
424951,
424953,
458423,
458433,
458438,
458439,
458444,
472723,
472734,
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
216384,
251657,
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
["Purified Rune"] = {
216403,
216404,
251665,
251666,
},
["Foul Desecration"] = {
216408,
},
["Purging the Shadow"] = {
216409,
},
["Misery"] = {
216412,
238558,
243961,
356024,
360864,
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
["Imbuing the Light"] = {
216418,
},
["Holy Priest Spell Bar"] = {
216419,
},
["Fire Boom"] = {
216427,
216428,
216429,
},
["Earthshake Stomp"] = {
216430,
},
["\"Third Wind\""] = {
216431,
},
["Ice Fist"] = {
216432,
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
["Hand of Judgment"] = {
216444,
},
["Cancel Eitrigg Aura"] = {
216447,
},
["Move Like No Other: Sneaky Imp's Trail"] = {
216454,
},
["Briny Bubble"] = {
216456,
216460,
216462,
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
["Shard Instability"] = {
216457,
1260264,
1260269,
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
["Make the Snow"] = {
216467,
},
["Saltwater Potion"] = {
216468,
},
["Emote - HandsClosed"] = {
216469,
},
["Conversation: Emmarel End Speech"] = {
216477,
218560,
},
["Energy Smash"] = {
216478,
216485,
216495,
216498,
},
["Oath"] = {
216483,
216502,
},
["Summon Dalton"] = {
216497,
},
["Unending Void"] = {
216501,
},
["Cancel Dalton Aura"] = {
216503,
},
["Crushing Wave"] = {
216504,
216507,
216517,
276984,
276985,
276986,
276988,
375385,
},
["Cosmetic - Kathra Beam State"] = {
216505,
},
["The Black Flame's Gamble"] = {
216506,
216509,
216992,
216995,
217000,
217006,
},
["Celestial Fortune"] = {
216519,
216521,
},
["Demonology Skull Visual Test"] = {
216524,
},
["A Final Offer: Summon Kil'jaeden"] = {
216525,
},
["Synthebrew Goggles XL"] = {
216526,
},
["Waterspeaker's Blessing"] = {
216528,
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
["Ensemble: Warmongering Gladiator's Plate Set"] = {
216541,
216542,
},
["Ensemble: Warmongering Gladiator's Dreadplate Set"] = {
216543,
216544,
},
["Ensemble: Warmongering Gladiator's Scaled Set"] = {
216545,
216546,
},
["Ensemble: Warmongering Gladiator's Ringmail Armor"] = {
216547,
216548,
},
["Ensemble: Warmongering Gladiator's Chain Armor"] = {
216549,
216550,
},
["Ensemble: Warmongering Gladiator's Dragonhide Armor"] = {
216551,
216552,
},
["Ensemble: Warmongering Gladiator's Ironskin Armor"] = {
216553,
216554,
},
["Ensemble: Warmongering Gladiator's Leather Armor"] = {
216555,
216556,
},
["Ensemble: Warmongering Gladiator's Silk Armor"] = {
216557,
216558,
},
["Ensemble: Warmongering Gladiator's Satin Armor"] = {
216559,
216560,
},
["Ensemble: Warmongering Gladiator's Felweave Armor"] = {
216561,
216562,
},
["Cosmetic - Demonic Circle - Teleport Visual"] = {
216563,
},
["Ensemble: Primal Combatant's Chain Armor"] = {
216565,
216566,
},
["Ensemble: Primal Combatant's Dragonhide Armor"] = {
216567,
216568,
},
["Ensemble: Primal Combatant's Dreadplate Set"] = {
216569,
216570,
},
["Ensemble: Primal Combatant's Felweave Armor"] = {
216571,
216572,
},
["Ensemble: Primal Combatant's Ironskin Armor"] = {
216573,
216574,
},
["Ensemble: Primal Combatant's Leather Armor"] = {
216575,
216576,
},
["Ensemble: Primal Combatant's Plate Set"] = {
216577,
216578,
},
["Ensemble: Primal Combatant's Ringmail Armor"] = {
216579,
216580,
},
["Ensemble: Primal Combatant's Satin Armor"] = {
216581,
216582,
},
["Ensemble: Primal Combatant's Scaled Set"] = {
216583,
216584,
},
["Ensemble: Primal Combatant's Silk Armor"] = {
216585,
216586,
},
["Ensemble: Primal Gladiator's Chain Armor"] = {
216587,
216588,
},
["Ensemble: Primal Gladiator's Dragonhide Armor"] = {
216589,
216590,
},
["Ensemble: Primal Gladiator's Dreadplate Set"] = {
216591,
216592,
},
["Ensemble: Primal Gladiator's Felweave Armor"] = {
216593,
216594,
},
["Ensemble: Primal Gladiator's Ironskin Armor"] = {
216595,
216596,
},
["Ensemble: Primal Gladiator's Leather Armor"] = {
216597,
216598,
},
["Ensemble: Primal Gladiator's Plate Set"] = {
216599,
216600,
},
["Ensemble: Primal Gladiator's Ringmail Armor"] = {
216601,
216602,
},
["Ensemble: Primal Gladiator's Satin Armor"] = {
216603,
216604,
},
["Ensemble: Primal Gladiator's Scaled Set"] = {
216605,
216606,
},
["Ensemble: Primal Gladiator's Silk Armor"] = {
216607,
216608,
},
["Unexpected Visitors: Caria & Varedis Leave"] = {
216609,
},
["Ensemble: Warmongering Combatant's Chain Armor"] = {
216610,
216611,
},
["Ensemble: Warmongering Combatant's Dragonhide Armor"] = {
216612,
216613,
},
["Ensemble: Warmongering Combatant's Dreadplate Set"] = {
216614,
216615,
},
["Ensemble: Warmongering Combatant's Felweave Armor"] = {
216616,
216617,
},
["Ensemble: Warmongering Combatant's Ironskin Armor"] = {
216618,
216619,
},
["Ensemble: Warmongering Combatant's Leather Armor"] = {
216620,
216621,
},
["Ensemble: Warmongering Combatant's Plate Set"] = {
216622,
216623,
},
["Ensemble: Warmongering Combatant's Ringmail Armor"] = {
216624,
216625,
},
["Ensemble: Warmongering Combatant's Satin Armor"] = {
216626,
216627,
},
["Ensemble: Warmongering Combatant's Scaled Set"] = {
216628,
216629,
},
["Ensemble: Warmongering Combatant's Silk Armor"] = {
216630,
216631,
},
["Ensemble: Wild Combatant's Chain Armor"] = {
216632,
216633,
},
["Ensemble: Wild Combatant's Dragonhide Armor"] = {
216634,
216635,
},
["Ensemble: Wild Combatant's Dreadplate Set"] = {
216636,
216637,
},
["Ensemble: Wild Combatant's Felweave Armor"] = {
216638,
216639,
},
["Ensemble: Wild Combatant's Ironskin Armor"] = {
216640,
216641,
},
["Ensemble: Wild Combatant's Leather Armor"] = {
216642,
216643,
},
["Ensemble: Wild Combatant's Plate Set"] = {
216644,
216645,
},
["Ensemble: Wild Combatant's Ringmail Armor"] = {
216646,
216647,
},
["Ensemble: Wild Combatant's Satin Armor"] = {
216648,
216649,
},
["Ensemble: Wild Combatant's Scaled Set"] = {
216650,
216651,
},
["Ensemble: Wild Combatant's Silk Armor"] = {
216652,
216653,
},
["Ensemble: Wild Gladiator's Chain Armor"] = {
216654,
216655,
},
["Ensemble: Wild Gladiator's Dragonhide Armor"] = {
216656,
216657,
},
["Ensemble: Wild Gladiator's Dreadplate Set"] = {
216658,
216659,
},
["Ensemble: Wild Gladiator's Felweave Armor"] = {
216660,
216661,
},
["Ensemble: Wild Gladiator's Ironskin Armor"] = {
216662,
216663,
},
["Ensemble: Wild Gladiator's Leather Armor"] = {
216664,
216665,
},
["Ensemble: Wild Gladiator's Plate Set"] = {
216666,
216667,
},
["Ensemble: Wild Gladiator's Ringmail Armor"] = {
216668,
216669,
},
["Ensemble: Wild Gladiator's Satin Armor"] = {
216670,
216671,
},
["Ensemble: Wild Gladiator's Scaled Set"] = {
216672,
216673,
},
["Ensemble: Wild Gladiator's Silk Armor"] = {
216674,
216675,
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
216688,
339341,
},
["Ice Crystal"] = {
216696,
},
["Frigid Pulse"] = {
216697,
460623,
},
["Reap Souls"] = {
216698,
},
["Feign and Come Back to Life"] = {
216709,
},
["Tormented Soul Consume"] = {
216714,
},
["Nether Burst"] = {
216718,
1235362,
},
["Ring of Shadows"] = {
216723,
216725,
216726,
216727,
216728,
},
["Arsenal: Primal Combatant's Weapons"] = {
216729,
216730,
},
["Arsenal: Warmongering Combatant's Weapons"] = {
216731,
216732,
},
["Arsenal: Wild Combatant's Weapons"] = {
216733,
216734,
},
["Arsenal: Primal Gladiator's Weapons"] = {
216735,
216736,
},
["Arsenal: Wild Gladiator's Weapons"] = {
216738,
216739,
},
["Arsenal: Warmongering Gladiator's Weapons"] = {
216740,
216741,
},
["Excess Power"] = {
216745,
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
234686,
235047,
235048,
235049,
235050,
345067,
},
["Energy Expulsion"] = {
216763,
216765,
216766,
216770,
216771,
216772,
216779,
386077,
386338,
},
["Specter"] = {
216764,
468317,
},
["Fel Ember"] = {
216768,
216781,
216794,
227446,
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
["Dance of Thorns"] = {
216796,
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
["Potion of Defiance"] = {
216802,
},
["Potion of Trivial Invisibility"] = {
216805,
},
["Wicked Leap"] = {
216808,
216834,
},
["Potion of Heightened Senses"] = {
216810,
},
["Spiritual Projection"] = {
216816,
},
["You Go Bang!"] = {
216817,
216822,
},
["Ashildir Trapped"] = {
216818,
},
["Bushel of Apples"] = {
216827,
},
["Nightosis"] = {
216830,
216832,
216877,
216878,
219334,
},
["Summon Construct"] = {
216835,
252240,
313731,
365779,
},
["Remnant of Light"] = {
216837,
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
1266403,
},
["Devour Locust"] = {
216854,
},
["Guarded by the Light"] = {
216855,
216857,
},
["Aura: Vargoth Guardian Removal"] = {
216858,
},
["Fungal Bewilderment"] = {
216859,
},
["Judgments of the Pure"] = {
216860,
216869,
217848,
355858,
355867,
356047,
},
["Credit - Ritual Stone Destroyed"] = {
216863,
},
["Absorb Aethril"] = {
216865,
},
["Temporal Sedative"] = {
216867,
},
["Grab Flyeater"] = {
216874,
},
["Avatar of Shadow"] = {
216885,
216887,
216888,
},
["Destruct"] = {
216891,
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
216909,
217039,
},
["Wave of Dread"] = {
216911,
216917,
216919,
249246,
249248,
},
["Waves of Dread"] = {
216916,
249250,
},
["Kel'danath's Manaflask"] = {
216918,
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
["Grasp Power Core"] = {
216932,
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
["Internal Only - Create Warlock Troops"] = {
216989,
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
["Slumber Cloud"] = {
217012,
249240,
356985,
360229,
360235,
360239,
360260,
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
217017,
229596,
249238,
355561,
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
217040,
217043,
217044,
249242,
249244,
249245,
},
["Devouring Remnant"] = {
217046,
217048,
217054,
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
["Mana Burst"] = {
217085,
225404,
405870,
1226383,
1226431,
},
["Slumber Protection"] = {
217086,
},
["Twinblade Strike"] = {
217087,
},
["Puncturing Stab"] = {
217091,
},
["Shadow Madness"] = {
217093,
249228,
},
["Know Your Prey"] = {
217094,
},
["Starving Rage"] = {
217095,
},
["Dazzle"] = {
217096,
374563,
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
["Thunderdome"] = {
217114,
217115,
217116,
217117,
217118,
},
["Creeping Mist"] = {
217119,
217121,
217122,
217125,
217126,
217130,
},
["Cosmetic - Daze (Head Swirl, Looping)"] = {
217120,
},
["Living Wind"] = {
217123,
217127,
217129,
217131,
217139,
217141,
},
["Nightmare Thorns"] = {
217124,
217132,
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
["Tome of Illusions - Azeroth"] = {
217151,
},
["Lunar Glide"] = {
217153,
217155,
281521,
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
1264014,
1264044,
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
["Disentangle"] = {
217165,
},
["Know Your Prey - Mechanical"] = {
217168,
},
["Torrent of Shadows"] = {
217169,
217176,
277060,
277061,
},
["Mechanical Hunter"] = {
217170,
},
["Tome of Illusions - Outland"] = {
217171,
},
["Tome of Illusions - Northrend"] = {
217172,
},
["Tome of Illusions - Cataclysm"] = {
217173,
},
["Tome of Illusions - Elemental Lords"] = {
217174,
},
["Tome of Illusions - Pandaria"] = {
217175,
},
["Tome of Illusions - Secrets of the Shado-Pan"] = {
217177,
},
["Rewind Wounds"] = {
217178,
},
["Grab Withered"] = {
217179,
220642,
220646,
220648,
},
["Tome of Illusions - Draenor"] = {
217180,
},
["Ularogg Cosmetic"] = {
217181,
},
["Torrent of Wind"] = {
217182,
217190,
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
["Sting Ray Pup"] = {
217218,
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
["Rampaging Torrent"] = {
217229,
},
["Sour!"] = {
217232,
},
["Intro Jump"] = {
217233,
217234,
},
["Unleashed Cyclone"] = {
217239,
217276,
217279,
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
["Massive Spout"] = {
217249,
217277,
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
["Illusion: Sunfire"] = {
217257,
},
["Illusion: Soulfrost"] = {
217258,
},
["Teleport - Blackstone Span"] = {
217259,
},
["Illusion: Blade Ward"] = {
217261,
},
["Illusion: Colossus"] = {
217265,
},
["Illusion: Mark of Shadowmoon"] = {
217267,
},
["Thistleleaf - Hold Up Dreamleaf"] = {
217268,
},
["Illusion: Mark of the Shattered Hand"] = {
217269,
},
["Illusion: Mark of the Bleeding Hollow"] = {
217270,
},
["Illusion: Mark of Blackrock"] = {
217271,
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
["Thistleleaf Cluster Guard - Conversation"] = {
217293,
},
["Banana"] = {
217294,
255123,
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
["Focused Gust"] = {
217338,
217340,
217341,
217345,
241773,
241775,
},
["Force Cast Failure"] = {
217339,
},
["Vile Webbing"] = {
217342,
256401,
261911,
434828,
434830,
435466,
439205,
},
["Summon Apata Companion to Fly to Highmountain"] = {
217343,
},
["Electrify"] = {
217344,
217352,
247542,
250078,
294239,
297861,
304746,
304747,
},
["Strength of the Wind"] = {
217347,
217348,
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
["Turbulent Vortex"] = {
217360,
217361,
217362,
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
["Howling Strikes"] = {
217398,
217401,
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
430332,
},
["Conversation: Falstad"] = {
217411,
217564,
217565,
},
["Arcane Whirl"] = {
217414,
225091,
225094,
225095,
424359,
},
["Fel Tempest"] = {
217417,
217421,
217424,
217425,
217728,
217729,
217730,
217731,
},
["Illusion: Nightmare"] = {
217435,
},
["Aging Chamber Acceleration"] = {
217437,
217438,
},
["Illusion: Chronos"] = {
217440,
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
["Illusion: Deathfrost"] = {
217453,
},
["Reality Tear"] = {
217458,
217719,
217723,
244016,
245628,
261417,
261421,
261431,
274849,
274904,
274916,
274918,
308995,
311830,
315765,
315766,
426131,
426133,
426136,
1291303,
1291423,
},
["Spirit Spirits"] = {
217461,
},
["Elya Phase"] = {
217472,
217619,
},
["Collidus the Warp-Watcher's Gaze"] = {
217473,
217474,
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
["Storming Saison"] = {
217481,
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
["Gordok Bock"] = {
217489,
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
217495,
231363,
334417,
},
["Fragment of the Betrayer's Prison"] = {
217496,
217500,
},
["Mannoroth's Blood Red Ale"] = {
217504,
},
["Stomp Fruit Success Dialog Trigger"] = {
217506,
223158,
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
["Overflowing Taint"] = {
217517,
217518,
217527,
217529,
},
["Pillars of the Dark Portal"] = {
217519,
217551,
337065,
337096,
346499,
346500,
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
["Volatile Font"] = {
217553,
},
["Chaotic Felburst"] = {
217554,
217555,
217590,
217715,
223421,
223422,
223424,
223425,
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
217581,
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
217583,
395650,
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
["Living Felflame"] = {
217593,
217595,
217600,
},
["Build Troop - Warlock A - Black Harvest Invokers"] = {
217594,
},
["Mystical Frosh Hat"] = {
217597,
},
["Riddles Complete - Maintain"] = {
217606,
},
["Brewmaster - General Trigger 50"] = {
217608,
},
["Crystal Grinding"] = {
217613,
},
["Teleport To Alliance Stalker"] = {
217614,
228799,
290398,
},
["Nightwell Font - Missile"] = {
217616,
},
["Nightwell Font"] = {
217617,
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
217634,
217642,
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
["Tome of Illusions: Secrets of the Shado-Pan"] = {
217651,
},
["Small Ley Crystals"] = {
217652,
},
["Tome of Illusions: Draenor"] = {
217655,
},
["Nightwell Bunny Spawn"] = {
217656,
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
["Request the Master Call on You"] = {
217668,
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
222192,
222200,
222208,
235111,
235115,
251357,
251581,
251586,
257877,
263653,
276223,
276224,
276225,
278427,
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
["Throw Sausage"] = {
217685,
},
["Throw Sausage Impact"] = {
217686,
},
["Meryl's Conjured Refreshment"] = {
217687,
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
["Extra Homework"] = {
217704,
217821,
},
["Rendezvous Effect"] = {
217706,
},
["Detention!"] = {
217707,
},
["Gravil Goldbraid's Famous Sausage Hat"] = {
217708,
},
["Start Bullet Hell"] = {
217709,
217711,
217712,
217713,
217714,
},
["Expelled!"] = {
217710,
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
["Incineratus"] = {
217724,
217726,
217732,
217737,
},
["Orbital Bombardment"] = {
217734,
217736,
222182,
},
["Cloak of Fel Flames"] = {
217735,
217741,
},
["Arcane Tear"] = {
217739,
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
["Illusion: Rune of Razorice"] = {
217776,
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
217786,
217787,
217788,
219638,
},
["Leap on Felbat"] = {
217798,
},
["Summon Julia Celeste"] = {
217799,
224350,
},
["Fel Gravity Well"] = {
217809,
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
["Retrieving Fu Zan"] = {
217814,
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
["Volatile Pulse"] = {
217826,
217940,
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
["Hypermagnetic Lure"] = {
217835,
},
["Auriphagic Sardine"] = {
217836,
},
["Glob of Really Sticky Glue"] = {
217837,
},
["Micro-Vortex Generator"] = {
217838,
},
["Wish Crystal"] = {
217839,
},
["Alchemical Bonding Agent"] = {
217840,
},
["Wand of Siphoning"] = {
217841,
225104,
},
["Starfish on a String"] = {
217842,
},
["Create Phial of Nightwell Energy"] = {
217843,
},
["Tiny Little Grabbing Apparatus"] = {
217844,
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
["Unravel the Runes"] = {
217857,
},
["Runes of Shielding"] = {
217858,
217859,
},
["Activate CellBlock 3-5x1"] = {
217865,
},
["Mark of Sigvid"] = {
217866,
217867,
217873,
},
["Burning Bomb"] = {
217874,
217877,
217879,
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
["Brinebolt"] = {
217884,
},
["Aeosera Hidden"] = {
217885,
},
["Clear Aeosera Aura"] = {
217886,
},
["Boundless Quintessence"] = {
217887,
218277,
222542,
},
["Raw Energies"] = {
217892,
217899,
305361,
},
["Wrathful Flames"] = {
217893,
217897,
217900,
217903,
217907,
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
["Exquisite Grommash Costume"] = {
217917,
},
["Ping Rowboat"] = {
217918,
},
["Icy Comet"] = {
217919,
217920,
217921,
217922,
217925,
217928,
217929,
218390,
},
["Fevered Burst"] = {
217923,
},
["Rip Current"] = {
217926,
302153,
302170,
1254251,
},
["Hellstomp"] = {
217931,
217934,
248505,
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
218631,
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
217987,
217989,
217990,
},
["The Invasion of Niskara: Step 06 - Kil'jaeden Base FX & Damaging Area Trigger"] = {
217988,
},
["Brine Bolt"] = {
217991,
298820,
},
["Wardens: Intro Conversation"] = {
217999,
},
["Retrieve Chest 01"] = {
218002,
},
["Arcanopulse"] = {
218003,
218005,
218012,
299580,
299581,
},
["Kil'jaeden's Perdition"] = {
218004,
},
["Glowing Rune Axe"] = {
218006,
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
["Rune Whirl"] = {
218017,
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
["Pocket Pet Portal"] = {
218078,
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
["Deepwater Bellow"] = {
218090,
218112,
},
["Kramer Test MC"] = {
218106,
219447,
},
["Pure Nightmare"] = {
218108,
},
["Watcher's Strike"] = {
218109,
254325,
},
["Torch Blaze"] = {
218110,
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
["Conjure Arcane Rune"] = {
218128,
},
["Retrieve Chest 02"] = {
218129,
},
["Banshee Costume"] = {
218131,
218132,
},
["Uldgar's Vengence"] = {
218133,
218134,
218135,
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
218148,
218152,
218155,
223734,
225134,
225746,
229737,
},
["Pilgrimage"] = {
218156,
},
["Unearthly Pose"] = {
218158,
},
["Summon Wine Caravan Escorts"] = {
218159,
},
["Rockbiter"] = {
218165,
226885,
295546,
309688,
309711,
},
["Flour Sack"] = {
218171,
},
["Ox Kick"] = {
218174,
},
["Spawn - Replace 2H with 2HL"] = {
218176,
},
["Greater Judgment"] = {
218178,
231644,
231663,
414019,
},
["Further Training: Kill Credit"] = {
218179,
218180,
218181,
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
["Withered Berserker Unlock"] = {
218195,
},
["Berserking Helm of Ondry'el"] = {
218196,
},
["Demon Spider"] = {
218202,
},
["Frost Barrage"] = {
218206,
218207,
264969,
264972,
264973,
264986,
264987,
264988,
264989,
264990,
264991,
264992,
264998,
264999,
387652,
387655,
449871,
449873,
1257605,
1257608,
1257614,
1257644,
1259277,
1260307,
1273023,
1273024,
1280104,
1280115,
1280117,
1280118,
1310270,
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
218217,
252283,
439488,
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
293024,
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
218246,
258747,
258748,
},
["Flrgl Drgl Drgl Grgl"] = {
218250,
218251,
},
["Soothing Leystone Shard"] = {
218252,
},
["Band of Calming Whispers"] = {
218254,
},
["Mask of Arcanists' Fury"] = {
218257,
},
["Meteor Slam"] = {
218258,
},
["Mana-Rager Unlock"] = {
218259,
},
["Lenses of Spellseer Dellian"] = {
218260,
},
["The Invasion of Niskara: Felsoul Jailer Soul Prison - Channel"] = {
218264,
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
["Spellseer Unlock"] = {
218270,
},
["Starcaller Unlock"] = {
218271,
},
["Conversation - Skovald Defeated"] = {
218272,
},
["Leech Life"] = {
218274,
229706,
},
["Summon Withered Starcaller"] = {
218276,
},
["Ominous Pet Treat"] = {
218279,
},
["Shield of Blood"] = {
218281,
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
218304,
218357,
218424,
219259,
219278,
219340,
223414,
},
["Lesser Elemental"] = {
218306,
218307,
218308,
},
["Dazzling Blades"] = {
218309,
},
["Aspect of the Bear"] = {
218310,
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
["Dragged to Helheim"] = {
218321,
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
["Daring Aegis"] = {
218329,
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
218350,
218352,
218353,
218354,
248656,
248657,
248658,
248659,
252621,
252622,
252623,
252624,
},
["Veil of Night"] = {
218351,
},
["Green Braid Channel 2"] = {
218355,
},
["Felfury Assault"] = {
218356,
},
["Legion Smash"] = {
218359,
},
["Fragment of Argus"] = {
218361,
218362,
218363,
218509,
248651,
248653,
248654,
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
["Attaching Buoy"] = {
218377,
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
["Felblaze Arc"] = {
218404,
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
["Siphon Magic"] = {
218427,
218429,
218432,
},
["Violent Discharge"] = {
218435,
},
["Controlled Chaos"] = {
218438,
218447,
218463,
218466,
218470,
219950,
1276816,
},
["Stormbeak Assault"] = {
218439,
227431,
227468,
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
406069,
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
["Azure Breath"] = {
218498,
218500,
411657,
},
["Jump-Capable: Teleport to Command Center @ Felsoul Hold"] = {
218499,
},
["Recursive Strikes"] = {
218502,
218503,
218508,
225135,
225736,
225739,
},
["Reset Game"] = {
218511,
},
["Spirit of the Eagle"] = {
218513,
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
["Wind Burn"] = {
218519,
},
["Plasma Sphere"] = {
218520,
223243,
},
["Anvil Strike"] = {
218524,
401306,
408533,
408578,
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
["I Have A Claw!"] = {
218538,
},
["I Have A Shell!"] = {
218540,
},
["I Have An Oil!"] = {
218541,
},
["I Have A Sand!"] = {
218542,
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
["Healing Splash"] = {
218549,
},
["Crushing Waters"] = {
218555,
218556,
268028,
268029,
287521,
287522,
287524,
440296,
440297,
},
["Runic Gyre"] = {
218562,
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
["Terrorfiend Discharge"] = {
218592,
218594,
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
["Noose of the Wrongly Accused"] = {
218599,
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
218620,
241189,
},
["Fel Whirlwind"] = {
218622,
241098,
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
218639,
218651,
248767,
248768,
},
["Marksmen"] = {
218646,
218647,
218648,
},
["Destructive Flame"] = {
218652,
248764,
},
["Create Shipment - Troop - Hunter - Marksmen"] = {
218653,
},
["Build Troop - Hunter Marksmen"] = {
218655,
},
["Charred Flesh"] = {
218657,
218659,
264002,
336639,
336640,
},
["Last, But Not Least: Quest Accept Private Conversation"] = {
218658,
},
["Aria's Shriek"] = {
218660,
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
218669,
227177,
413904,
467454,
},
["Champion: Garona Halforcen"] = {
218670,
},
["Lava Waves"] = {
218672,
218674,
218680,
218688,
248758,
248759,
248760,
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
375049,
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
1236556,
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
["Corruption Pool"] = {
218759,
},
["Mass Incineration"] = {
218763,
},
["Nexus Vault Exit"] = {
218764,
},
["Ensemble: Felforged Plate Armor"] = {
218766,
},
["Ensemble: Fel-Chain Mail Armor"] = {
218767,
},
["Ensemble: Felshroud Leather Armor"] = {
218768,
},
["Ensemble: Fel-Infused Cloth Armor"] = {
218769,
},
["Fel-Forging"] = {
218770,
218771,
218772,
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
["Summon Plasma Spheres"] = {
218774,
},
["Ready to be Collected"] = {
218779,
},
["Plasma Explosion"] = {
218780,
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
["Elunes Protection"] = {
218798,
218804,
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
218807,
218809,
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
["Arcane Eclipse"] = {
218838,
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
["Starlance Vigil"] = {
218844,
218845,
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
["Storm Leap Damage"] = {
218851,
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
218859,
},
["Clairvoyance"] = {
218858,
218869,
428940,
},
["Found Timirgos"] = {
218860,
},
["Arcane Lure"] = {
218861,
},
["Illusory Blast"] = {
218862,
},
["Plagued Ground"] = {
218866,
218878,
},
["Kill Credit - Objective Complete"] = {
218870,
},
["Lost Wail"] = {
218871,
},
["End Clairvoyance"] = {
218873,
},
["Chen Stormstout"] = {
218874,
218876,
},
["Whispering Curse"] = {
218875,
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
["Impish Flames"] = {
218888,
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
["Effuse"] = {
218907,
218912,
218913,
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
431883,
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
["Grace of Nature"] = {
218927,
219009,
219023,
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
225525,
},
["Crimson Shell"] = {
218983,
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
225524,
},
["Chilled Shell"] = {
218991,
},
["PvP Adventure Flying Mount"] = {
218994,
},
["Conversation - D-Block Intro"] = {
218995,
},
["Candle Strike!"] = {
219002,
},
["Raise Ghouls - Aura"] = {
219005,
},
["Flame Fissure"] = {
219013,
219048,
219056,
219059,
248770,
248771,
248772,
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
219037,
465237,
465240,
1236822,
},
["Void Sucking Portal"] = {
219036,
},
["Ennervating Field"] = {
219038,
219042,
219043,
219044,
},
["Mother's Embrace"] = {
219045,
219068,
227351,
},
["Tracking the Tideskorn: Abandon"] = {
219050,
228622,
},
["Wall Hook Visual"] = {
219063,
},
["Mark of the Sentinel"] = {
219064,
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
["Dazzling Light"] = {
219075,
219077,
219100,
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
225533,
},
["The Forest Path"] = {
219094,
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
["Eye of Darkness"] = {
219112,
219118,
249067,
249068,
},
["Razor Shield"] = {
219115,
219122,
},
["Enraged Roar"] = {
219121,
394423,
},
["Cosmetic Portal Visual"] = {
219124,
},
["Fishy Vomit"] = {
219126,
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
219135,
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
1245381,
},
["Malorne's Grace"] = {
219147,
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
387338,
},
["Ghouls"] = {
219154,
219155,
219156,
},
["WoW's 12th Anniversary"] = {
219159,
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
["Secrete Shadows"] = {
219176,
219178,
219180,
249069,
249070,
249071,
},
["Glyph of the Dire Stable"] = {
219183,
225538,
},
["Dire Stable"] = {
219184,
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
219190,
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
["Breaking Hook"] = {
219203,
},
["Hold Rifles"] = {
219208,
},
["Emerald Charge"] = {
219209,
219210,
219261,
219372,
219373,
219408,
},
["Summon Keeper Remulos"] = {
219211,
},
["Glyph of Critterhex"] = {
219213,
225550,
},
["Critterhex"] = {
219214,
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
219243,
219244,
219245,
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
["Expensive Distraction"] = {
219256,
},
["Icefury Overload"] = {
219271,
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
["Promise of Calamity"] = {
219292,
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
["Blast Back"] = {
219299,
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
["Eyes Up"] = {
219306,
219315,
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
["Felfrost Bolt"] = {
219341,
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
["Corroding Spray"] = {
219349,
},
["Caustic Webs"] = {
219364,
219366,
},
["Maternal Instinct"] = {
219370,
},
["Ball of Spiders"] = {
219374,
219375,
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
390241,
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
219430,
219433,
},
["Hati Scale Aura"] = {
219435,
},
["Grimoire of the Shivarra"] = {
219437,
225556,
},
["The Raven's Eye: Private Conversation"] = {
219438,
},
["Kramer Test MC Summon"] = {
219439,
},
["Grimoire of the Voidlord"] = {
219446,
225558,
},
["Grimoire of the Abyssal"] = {
219460,
225553,
},
["Explosive Orb"] = {
219462,
219464,
240445,
249439,
},
["Shardmaiden Channel"] = {
219465,
},
["Grimoire of the Wrathguard"] = {
219468,
225559,
},
["Summon Explosive Orbs"] = {
219469,
249440,
},
["Eternal Unrest: Ghost Spawn Visual"] = {
219473,
},
["Streetsweeper"] = {
219475,
219477,
219482,
219483,
219488,
219496,
219498,
},
["Felbound Infernal"] = {
219479,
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
["Felfrost Blizzard"] = {
219505,
219506,
},
["Darkheart Nova"] = {
219507,
},
["Gathering the Dreamweavers: Abandon"] = {
219508,
},
["Crackling Ox Lightning"] = {
219509,
219511,
},
["Glyph of Crackling Ox Lightning"] = {
219510,
232274,
},
["Crackling Crane Lightning"] = {
219512,
219514,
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
219522,
219541,
219576,
},
["Venomous Claws"] = {
219523,
255754,
},
["Rotting Plague"] = {
219524,
412990,
},
["Phased Arluin Greeting"] = {
219526,
},
["Valarjar Insignia"] = {
219527,
228617,
240032,
241226,
1249738,
},
["Dreamweaver Insignia"] = {
219528,
228614,
240033,
241223,
1249744,
},
["Court of Farondis Insignia"] = {
219529,
228613,
240034,
241222,
1249745,
},
["Highmountain Tribe Insignia"] = {
219530,
228615,
240035,
241224,
1249742,
},
["Warden Insignia"] = {
219531,
228618,
240036,
241221,
1249736,
},
["Nightfallen Insignia"] = {
219532,
228616,
240037,
241225,
1249739,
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
225547,
},
["Yu'lon's Grace"] = {
219558,
414131,
414143,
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
["Felfrost Deathblast"] = {
219571,
},
["Throw Felflame Imp"] = {
219575,
241917,
241918,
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
["Tormenting Pollen"] = {
219580,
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
["Felflame Implosion"] = {
219586,
241919,
},
["Blasted Trogg Effect"] = {
219587,
},
["Foundational Collapse"] = {
219591,
219600,
},
["Glyph of Smolder"] = {
219592,
225546,
},
["Throw Trickster Imp"] = {
219593,
241921,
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
225976,
226002,
},
["Near Rax Aura"] = {
219613,
},
["Haywire!"] = {
219614,
219618,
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
1216698,
},
["Errupting Corruption Spear"] = {
219627,
},
["Glyph of Polymorphic Proportions"] = {
219630,
225545,
},
["Light the Fuse"] = {
219631,
223215,
268412,
428464,
441545,
},
["Polymorphic Proportions"] = {
219632,
219641,
},
["H-AV-0C Rockets"] = {
219635,
219639,
219833,
219838,
},
["Erupting Corruption"] = {
219636,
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
219675,
},
["Plant the Charge"] = {
219666,
},
["Ghostly Fade"] = {
219670,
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
225549,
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
219698,
219699,
},
["Summon Emmarel Shadewarden"] = {
219700,
},
["Deciphering the Letter: Client-Side Scene"] = {
219701,
},
["Summon Sisters"] = {
219702,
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
["Test Enslave"] = {
219707,
},
["Demon's Skull"] = {
219708,
},
["Legion Invader Spawn Visual (Sisters)"] = {
219709,
},
["Timeworn Artifact Turn-in"] = {
219710,
},
["Fel Touched Souls"] = {
219714,
},
["Darkened Earth"] = {
219717,
219718,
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
219735,
219736,
219737,
219738,
},
["Create Shipment - Troop - Shaman - B - Lesser Elementals Tutorial"] = {
219743,
},
["Glyph of Mana Touched Souls"] = {
219744,
225529,
},
["Build Troop - Shaman - Lesser Elementals Tutorial"] = {
219745,
},
["Mana Touched Souls"] = {
219746,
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
["Sustained Sanity"] = {
219772,
},
["Crystallized Bough Cover Spell"] = {
219773,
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
219779,
280011,
280143,
280149,
363116,
363133,
363233,
364020,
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
["Released Anguish"] = {
219785,
},
["Ossuary"] = {
219786,
219788,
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
219798,
},
["Create Shipment - Troop - Demon Hunter - Ashtongue Warriors Tutorial"] = {
219796,
},
["Build Troop - Demon Hunter - Ashtongue Warriors Tutorial"] = {
219797,
},
["Tainted Eruption"] = {
219799,
219800,
219804,
219805,
},
["Create Shipment - Troop - Death Knight - Ghouls Tutorial"] = {
219801,
},
["Build Troop - Death Knight - Ghouls Tutorial"] = {
219802,
},
["Ice Hurl"] = {
219803,
},
["Initialize - Heroic"] = {
219806,
},
["Chronomate"] = {
219808,
},
["Tombstone"] = {
219809,
},
["Absorb Leystones"] = {
219813,
},
["Temporal Orbs"] = {
219815,
},
["Short-fused Bomb"] = {
219817,
219997,
219999,
220000,
220001,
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
["Scepter of Sargeras"] = {
219839,
},
["A'dals Light"] = {
219840,
},
["Might of the Silver Hand"] = {
219853,
},
["Wisp Bond"] = {
219856,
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
["Fel Focusing Crystal"] = {
219871,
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
224471,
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
["Shadow Meteor"] = {
219934,
219939,
219940,
219944,
223066,
223119,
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
["Mark of Baldrazar"] = {
219957,
219958,
},
["Explosive Mark"] = {
219959,
},
["Broken Mind"] = {
219963,
405631,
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
["Vile Wound"] = {
219991,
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
["Fishnado"] = {
220008,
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
220021,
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
["Ley-Energy Discharge"] = {
220027,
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
["Conductive Charge"] = {
220043,
220048,
220049,
220053,
220059,
223920,
223921,
396983,
396993,
397051,
397052,
},
["Teleport: Court of Stars"] = {
220052,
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
220074,
1246983,
1246985,
},
["Ping Boros"] = {
220077,
},
["Spellbreak"] = {
220081,
},
["Thunder Peal"] = {
220082,
},
["Curse of Ursaaj"] = {
220084,
},
["Stagnant Spray"] = {
220089,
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
["Rotting Mists"] = {
220097,
220100,
220102,
220105,
},
["Emmarel Shadewarden AoE Dummy"] = {
220099,
},
["Arcane Exposure"] = {
220114,
1292204,
1298978,
},
["Ratstallion Harness"] = {
220123,
220124,
220218,
},
["Archmage Modera's Assistance"] = {
220126,
},
["Crackling Tempest"] = {
220129,
220130,
220132,
220133,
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
220192,
},
["A Burning Distraction: Explosive Timer"] = {
220149,
},
["Putterfish"] = {
220153,
},
["Fallow Wings"] = {
220158,
},
["Massive Discharge"] = {
220162,
},
["Shrieking Leap"] = {
220163,
220167,
},
["Violent Slam"] = {
220168,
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
["Golden Bananas"] = {
220181,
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
["Floki's Walking Flames"] = {
220190,
},
["Cross Slash"] = {
220191,
220204,
220220,
},
["Summon Lightspawn"] = {
220193,
},
["Master Plan"] = {
220195,
},
["Floki's Walking Flame"] = {
220196,
},
["Arctic  Slam"] = {
220197,
220199,
220200,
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
220207,
220214,
296101,
363534,
363558,
384089,
395012,
395013,
421554,
436146,
436147,
436149,
442583,
},
["Ratstallion Harnesses"] = {
220208,
220229,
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
225527,
},
["Fel Wings"] = {
220230,
231981,
},
["Tattered Wings"] = {
220231,
},
["Summon Astrix"] = {
220235,
},
["Young Mutant Warturtles"] = {
220236,
},
["Fel Chum"] = {
220237,
},
["Glyph of Fel-Enemies"] = {
220240,
225528,
},
["Fel-Enemies"] = {
220241,
},
["Glyph of Shadow-Enemies"] = {
220244,
225530,
},
["Shadow-Enemies"] = {
220245,
},
["Croc Flusher"] = {
220253,
},
["Play Scene: Cenarius Lost"] = {
220254,
},
["Falling Rainbow"] = {
220255,
},
["Screecher Whistle"] = {
220260,
},
["Imp-Binding Contract"] = {
220265,
},
["Widowsister Contract"] = {
220266,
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
["Wild Mana Wand"] = {
220273,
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
["Light's Protector"] = {
220278,
},
["Glyph of Burnout"] = {
220279,
225548,
},
["Free For All PvP"] = {
220282,
},
["Slash of Light"] = {
220283,
},
["Rogue Sprint Drop Smoke Periodic"] = {
220284,
},
["Faction Driver"] = {
220286,
},
["Summon Faceless One"] = {
220287,
},
["Murloc Mind Control"] = {
220292,
},
["Rescue Yalia"] = {
220294,
},
["Jetsam"] = {
220295,
220354,
},
["Event - Tattersail Talk"] = {
220296,
},
["Arcane Munition"] = {
220297,
220298,
},
["Drawn to Shadows"] = {
220306,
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
["Fel Energy Barrier"] = {
220324,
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
["Getsam"] = {
220340,
220367,
1247653,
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
["Essence of the Light"] = {
220356,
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
["Cosmetic - Water Splash on Landing Interrupt 02 - Splash"] = {
220362,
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
277064,
356892,
356897,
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
["Wake of Shadow"] = {
220441,
},
["Wake of Shadows"] = {
220443,
245069,
245083,
245087,
329841,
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
220478,
},
["Warm Up Tiger Temple Scenario"] = {
220479,
},
["Ebon Blade Deathcharger"] = {
220480,
},
["Destabilized Orb"] = {
220481,
220482,
220498,
220500,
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
["Touch of the Occult"] = {
220492,
},
["Fel Cloud"] = {
220494,
220495,
231828,
231829,
},
["Happy Dragon"] = {
220496,
},
["Lure Jorhuttam"] = {
220497,
},
["7.0 DK Order Hall Mount Dummy"] = {
220499,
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
["7.0 Paladin Order Hall Mount Dummy"] = {
220508,
},
["Bloodtotem Saddle Blanket"] = {
220510,
220511,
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
["Conjure Concoction"] = {
220522,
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
["Corrupted Mist"] = {
220572,
},
["Healer Low Health Vision"] = {
220574,
},
["Shadowfall"] = {
220575,
220576,
220578,
261988,
261993,
261996,
262002,
371023,
1231378,
1231379,
1231521,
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
["Emanation of the Winds"] = {
220584,
},
["Stagnant Blast"] = {
220585,
277041,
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
["Read the Stars"] = {
220618,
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
220622,
277043,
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
220639,
220641,
},
["Snowfeather Charge Cover"] = {
220643,
},
["Twisting Anima of Souls"] = {
220645,
},
["Self Stun Forever - Stun Emote"] = {
220649,
},
["Runes of the Darkening"] = {
220651,
},
["The Bonereaper's Hook"] = {
220655,
},
["Guise of the Deathwalker"] = {
220658,
},
["Ping Guardian"] = {
220659,
1228106,
},
["Bulwark of the Iron Warden"] = {
220662,
},
["The Sunbloom"] = {
220663,
},
["Slick Shoes"] = {
220664,
},
["Smoke Powder"] = {
220665,
257793,
},
["Feather of the Moonspirit"] = {
220670,
},
["Mark of the Glade Guardian"] = {
220676,
},
["Acorn of the Endless"] = {
220679,
},
["Kalecgos' Fury"] = {
220680,
220906,
220912,
},
["Designs of the Grand Architect"] = {
220681,
},
["Debilitating Knives"] = {
220682,
},
["Syriel Crescentfall's Notes: Ravenguard"] = {
220683,
},
["Last Breath of the Forest"] = {
220684,
},
["The Woolomancer's Charge"] = {
220688,
},
["The Stars' Design"] = {
220690,
},
["Everburning Crystal"] = {
220691,
},
["Legend of the Monkey King"] = {
220692,
},
["Breath of the Undying Serpent"] = {
220693,
},
["The Stormfist"] = {
220694,
},
["Lost Secrets of the Watcher"] = {
220696,
},
["Fancy Noble"] = {
220697,
},
["Valeera's Cunning Potion"] = {
220698,
},
["Spark of the Fallen Exarch"] = {
220699,
},
["Taoshi's Elixir of Speed"] = {
220700,
},
["Heart of Corruption"] = {
220701,
},
["Run Riot"] = {
220702,
220725,
287510,
},
["Writings of the End"] = {
220703,
},
["Staff of the Lightborn"] = {
220705,
224310,
},
["Claw of N'Zoth"] = {
220706,
},
["The Cypher of Broken Bone"] = {
220708,
},
["Tome of Otherworldly Venoms"] = {
220709,
},
["Lost Codex of the Amani"] = {
220710,
},
["Tess' Tonic  of Agility"] = {
220711,
},
["The Warmace of Shirvallah"] = {
220712,
},
["Jorach's Battle Mixture"] = {
220714,
},
["Coil of the Drowned Queen"] = {
220715,
},
["Rite of the Executioner"] = {
220718,
},
["Garona's Evasive Mixture"] = {
220722,
},
["Visage of the First Wakener"] = {
220724,
},
["Aponi's Journal Page"] = {
220726,
},
["Burning Spittle"] = {
220728,
220736,
252526,
252528,
252531,
252533,
},
["The Burning Jewel of Sargeras"] = {
220729,
},
["Tethys' Endless Energy Potion"] = {
220730,
},
["Strom'kar, the Bladebreaker"] = {
220731,
},
["The Dragonslayers"] = {
220732,
228132,
},
["Burning Blood of the Worldbreaker"] = {
220734,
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
["Scroll of Teleport: Ravenholdt"] = {
220746,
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
["Shadow Dash"] = {
220765,
220894,
},
["Hidden Appearance Unlock - Priest, Discipline"] = {
220766,
},
["Teleport: Niskara"] = {
220767,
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
["Blessing of the High Vindicator"] = {
220785,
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
["NPC Joins Your Party"] = {
220846,
},
["Suspicious Crate"] = {
220856,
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
220916,
221967,
221980,
363965,
363970,
363982,
1282643,
1282656,
},
["Overwhelming Release"] = {
220918,
220919,
220922,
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
["Toxic Poison"] = {
220941,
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
["Flag Rogue Vault Looted Quest"] = {
220965,
221763,
221765,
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
220983,
220984,
221122,
},
["Mana Breath"] = {
220980,
},
["Round 1, Fight!: Sternfathom Guardian Aura"] = {
220988,
},
["Thal'kiel's Consumption SKULL TEST"] = {
220990,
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
["Streetpig Shoot"] = {
221027,
},
["Unstable Decay"] = {
221028,
221029,
221030,
},
["Streetpig Ult"] = {
221031,
221032,
},
["Putrid Swarm"] = {
221033,
221034,
221035,
221036,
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
["Wave of Decay"] = {
221059,
265668,
278789,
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
221076,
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
["Arcane Overcharge"] = {
221131,
221132,
222215,
222216,
470010,
470012,
470014,
470020,
470059,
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
["Frighted"] = {
221147,
},
["Velen to O'ros"] = {
221150,
},
["Velen Holds Light's Heart"] = {
221152,
},
["Release the Void"] = {
221156,
221158,
},
["Compress the Void"] = {
221160,
221162,
},
["Questing Enabled for Arms Appearance"] = {
221161,
},
["Leaping Stomp"] = {
221163,
221165,
},
["Fulminate"] = {
221164,
},
["Mana Blast"] = {
221166,
221174,
},
["Rect Area Fill Bug"] = {
221167,
},
["Helgar Quest Available"] = {
221168,
},
["Scatter"] = {
221172,
221173,
221189,
221191,
286894,
289170,
},
["Temporal Storm"] = {
221185,
221192,
221194,
},
["Flap Wings"] = {
221186,
221188,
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
["Wave of Shadows"] = {
221205,
221206,
},
["I am Adelee's Staff"] = {
221207,
},
["I am Adelee's Journal"] = {
221214,
},
["Bile Spray"] = {
221215,
221218,
452651,
},
["Reform Book"] = {
221224,
221229,
},
["Reforming"] = {
221230,
260384,
},
["Arcanist Rescue Kill Credit"] = {
221233,
},
["Give Portal Safety Glider"] = {
221234,
},
["Cleaver Smash"] = {
221243,
221244,
301818,
},
["Doom Guard's Curse"] = {
221246,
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
["Summon Timolain"] = {
221259,
},
["Teleport: Shal'aran"] = {
221260,
},
["Time Flux"] = {
221261,
299146,
299147,
299458,
305818,
305820,
310068,
310069,
395024,
395025,
395062,
395064,
395065,
395066,
395068,
395069,
395311,
408950,
413580,
414086,
414090,
414096,
415851,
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
["Tidal Strike"] = {
221287,
},
["Call for Strike"] = {
221288,
},
["Clear Brew Power Meter - Self"] = {
221291,
},
["Nightshield"] = {
221292,
},
["Hurl Crate"] = {
221293,
1259129,
},
["Tree FX Torrent"] = {
221294,
},
["Icy Breath"] = {
221297,
},
["Bulwark of Azzinoth"] = {
221299,
221408,
221414,
},
["O'ros Explode"] = {
221301,
},
["Mental Conditioning"] = {
221302,
398077,
},
["Manastorm Crackle"] = {
221305,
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
221340,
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
["Annihilating Orb"] = {
221329,
221333,
221344,
221345,
},
["Summon Mariella"] = {
221330,
},
["Mariella is Near"] = {
221331,
},
["Archmage Vargoth's Arcane Intellect"] = {
221335,
},
["Pillar Smash"] = {
221338,
},
["Quest Accept: A Change of Seasons"] = {
221339,
},
["The Imposter: Quest Accept"] = {
221342,
},
["A Tiny Pair of Goggles"] = {
221346,
},
["Release Nightwell Energy"] = {
221347,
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
["Rupturing Poison"] = {
221363,
221371,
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
["Summon Plagued Rats"] = {
221377,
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
["Burst of Felflame"] = {
221388,
221389,
},
["Cliffwalker Aspect"] = {
221392,
},
["Conversation - End of Nightmare Raid Shadow Priest"] = {
221393,
},
["Fel Pyroclast Barrage"] = {
221394,
230114,
},
["Poisonous Molt"] = {
221395,
},
["Captain Selected"] = {
221396,
222957,
},
["Explode Rats"] = {
221401,
},
["Rat Explosion"] = {
221406,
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
["Vision of Odyn"] = {
221427,
},
["Bat Ping - Return"] = {
221428,
},
["Replicate: Gift of Mannoroth"] = {
221439,
221444,
221459,
221610,
},
["Spectral Mortar Shot"] = {
221442,
},
["Howling Frost"] = {
221443,
},
["Call of Ice"] = {
221446,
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
["Underlight"] = {
221477,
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
["Purified Essence"] = {
221486,
227013,
},
["Call to the Stars"] = {
221487,
},
["Essence of Destruction"] = {
221489,
},
["Hypnotic Water Lily"] = {
221492,
},
["Call of Flames"] = {
221493,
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
["Call of Magic"] = {
221511,
277056,
},
["Teleport: Netherlight Temple"] = {
221513,
},
["Niskara - Hymdall - Talking Head 01"] = {
221517,
},
["Scream of the Dead - Build Random Troop"] = {
221518,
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
["Swiftpad Brew"] = {
221526,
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
["Skysinger Brew"] = {
221543,
},
["Stoutheart Brew"] = {
221544,
},
["Bubblebelly Brew"] = {
221545,
},
["Lungfiller Brew"] = {
221547,
},
["Seastrider Brew"] = {
221548,
},
["Featherfoot Brew"] = {
221549,
},
["Tumblerun Brew"] = {
221550,
},
["Arc Bolt"] = {
221552,
221554,
241290,
283097,
},
["Gift of Mannoroth"] = {
221556,
},
["Badgercharm Brew"] = {
221558,
},
["Barrel Roll Cover Spell"] = {
221559,
},
["Activate Constructs"] = {
221560,
221612,
},
["Enervating Touch"] = {
221563,
225201,
},
["Magical Mastery"] = {
221564,
},
["Summon Shadow Dagger General  Bunny"] = {
221565,
228236,
},
["Detonate: Gift of Mannoroth"] = {
221566,
221568,
221609,
221611,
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
["Whirling Felblades"] = {
221579,
},
["Emerald Ring Achievement Complete"] = {
221583,
},
["Make the Sky Fall"] = {
221584,
},
["Emerald Winds"] = {
221585,
221631,
421024,
421027,
421097,
},
["General Trigger 2 to Shadow Dagger Bunny"] = {
221590,
},
["Swing Weapon"] = {
221591,
221604,
221614,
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
221685,
},
["Incanting"] = {
221628,
},
["Fel Fervor"] = {
221632,
221633,
},
["Whirl of Flame"] = {
221634,
221659,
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
226057,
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
338002,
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
["Horde Fanatic"] = {
221683,
},
["Alliance Enthusiast"] = {
221684,
},
["Bubblebelly"] = {
221686,
},
["Arcane Shower"] = {
221687,
221693,
221697,
},
["Overwhelming Detonation"] = {
221688,
},
["Bubble Buff"] = {
221689,
},
["Silvery Salve"] = {
221690,
221691,
221692,
},
["Wild God's Fury"] = {
221695,
},
["Water Shot"] = {
221698,
},
["Passenger Teleport to Vashj'ir"] = {
221700,
},
["Detonate Construct"] = {
221702,
},
["Casting Circle"] = {
221703,
221705,
236800,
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
221715,
265658,
265660,
265664,
265666,
275553,
275554,
330407,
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
["Aura of Lethargy"] = {
221736,
221738,
},
["Abomination"] = {
221737,
224831,
},
["Mana Blink"] = {
221739,
},
["Flag 1"] = {
221740,
},
["Judgment's Gaze"] = {
221742,
221743,
221745,
221747,
226912,
},
["Animate: Gift of Mannoroth"] = {
221746,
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
["Fleshrending"] = {
221767,
},
["Storm, Earth, and Fire: Fixate"] = {
221771,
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
["Writing a Legend"] = {
221777,
},
["Champion: Taoshi"] = {
221778,
},
["Champion: Master Mathias Shaw"] = {
221779,
},
["Desolate Ground"] = {
221781,
},
["Combat Ally Suppression"] = {
221782,
228953,
},
["Bloodthirsty Instinct"] = {
221786,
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
["Poisoned Vial"] = {
221797,
},
["Summon Garona Halforcen"] = {
221798,
},
["Violent Gale"] = {
221800,
221802,
},
["Arcane Explosion Impact"] = {
221801,
},
["Leeching Pestilence"] = {
221805,
},
["Might of the Legion"] = {
221808,
221809,
252932,
},
["Flag 2"] = {
221810,
},
["Plague Swarm"] = {
221811,
221812,
326135,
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
["Disorienting Gas"] = {
221830,
221832,
221838,
},
["Overloaded Shot"] = {
221831,
221833,
},
["Delivery"] = {
221834,
311516,
311517,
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
["Tormenting Cyclone"] = {
221845,
221857,
221865,
},
["Shadow Fangs"] = {
221856,
236740,
},
["Quest Return Conversation"] = {
221858,
},
["Crystalline Shadows"] = {
221862,
},
["Nether Traversal"] = {
221875,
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
["Cleansing Wisp"] = {
221903,
221992,
},
["Timeworn Strand Population Tally"] = {
221904,
},
["Transmutant"] = {
221906,
},
["Untethered Wyrmling"] = {
221907,
},
["Lurking Owl Kitten"] = {
221908,
},
["Conversation: Paladin Appears"] = {
221910,
},
["Holy Precast Uber"] = {
221911,
},
["Fel Singe"] = {
221912,
},
["7.0 Follower Equipment - All - Green - Order Hall Resources"] = {
221914,
},
["7.0 Follower Equipment - All - Blue - Order Hall Resources"] = {
221915,
},
["7.0 Follower Equipment - All - Purple - Order Hall Resources"] = {
221916,
},
["7.0 Follower Equipment - All - Green - World Quest Gold"] = {
221917,
},
["7.0 Follower Equipment - All - Blue - World Quest Gold"] = {
221918,
},
["7.0 Follower Equipment - All - Purple - World Quest Gold"] = {
221919,
},
["7.0 Follower Equipment - All - Green - Mission Duration"] = {
221920,
},
["7.0 Follower Equipment - All - Blue - Mission Duration"] = {
221921,
},
["7.0 Follower Equipment - All - Purple - Mission Duration"] = {
221922,
},
["7.0 Follower Equipment - All - Green - Success Chance"] = {
221923,
},
["7.0 Follower Equipment - All - Blue - Success Chance"] = {
221924,
},
["7.0 Follower Equipment - All - Purple - Success Chance"] = {
221925,
},
["7.0 Follower Equipment - All - Legendary - Order Hall Resources World Quest Gold"] = {
221926,
},
["7.0 Follower Equipment - All - Legendary - Order Hall Resources Mission Duration"] = {
221927,
},
["7.0 Follower Equipment - All - Legendary - Order Hall Resources Success Chance"] = {
221928,
},
["7.0 Follower Equipment - All - Legendary - World Quest Gold Order Hall Resources"] = {
221929,
},
["7.0 Follower Equipment - All - Legendary - World Quest Gold Mission Duration"] = {
221930,
},
["7.0 Follower Equipment - All - Legendary - World Quest Gold Success Chance"] = {
221931,
},
["7.0 Follower Equipment - All - Legendary - Mission Duration Order Hall Resources"] = {
221932,
},
["7.0 Follower Equipment - All - Legendary - Mission Duration World Quest Gold"] = {
221933,
},
["7.0 Follower Equipment - All - Legendary - Mission Duration Success Chance"] = {
221934,
},
["7.0 Follower Equipment - All - Legendary - Success Chance Order Hall Resources"] = {
221935,
},
["7.0 Follower Equipment - All - Legendary - Success Chance World Quest Gold"] = {
221936,
},
["7.0 Follower Equipment - All - Legendary - Success Chance Mission Duration"] = {
221937,
},
["7.0 Follower Equipment - Rogue - Green - Troop Affinity A"] = {
221938,
},
["7.0 Follower Equipment - Rogue - Purple - Troop Affinity A"] = {
221939,
},
["7.0 Follower Equipment - Rogue - Blue - Troop Affinity B"] = {
221940,
},
["7.0 Follower Equipment - Rogue - Purple - Troop Affinity B"] = {
221941,
},
["7.0 Follower Equipment - Demon Hunter - Green - Troop Affinity A"] = {
221942,
},
["7.0 Follower Equipment - Demon Hunter - Purple - Troop Affinity A"] = {
221943,
},
["7.0 Follower Equipment - Demon Hunter - Blue - Troop Affinity B"] = {
221944,
},
["7.0 Follower Equipment - Demon Hunter - Purple - Troop Affinity B"] = {
221945,
},
["7.0 Follower Equipment - Shaman - Green - Troop Affinity A"] = {
221946,
},
["7.0 Follower Equipment - Shaman - Purple - Troop Affinity A"] = {
221947,
},
["7.0 Follower Equipment - Shaman - Blue - Troop Affinity B"] = {
221948,
},
["7.0 Follower Equipment - Shaman - Purple - Troop Affinity B"] = {
221949,
},
["7.0 Follower Equipment - Mage - Green - Troop Affinity A"] = {
221950,
},
["7.0 Follower Equipment - Mage - Purple - Troop Affinity A"] = {
221951,
},
["7.0 Follower Equipment - Mage - Blue - Troop Affinity B"] = {
221952,
},
["7.0 Follower Equipment - Mage - Purple - Troop Affinity B"] = {
221953,
},
["7.0 Follower Equipment - Hunter - Green - Troop Affinity A"] = {
221954,
},
["Thunderheart Set"] = {
222815,
},
["7.0 Follower Equipment - Hunter - Purple - Troop Affinity A"] = {
221955,
},
["7.0 Follower Equipment - Hunter - Blue - Troop Affinity B"] = {
221956,
},
["7.0 Follower Equipment - Hunter - Purple - Troop Affinity B"] = {
221957,
},
["7.0 Follower Equipment - Warrior - Green - Troop Affinity A"] = {
221958,
},
["7.0 Follower Equipment - Warrior - Purple - Troop Affinity A"] = {
221959,
},
["7.0 Follower Equipment - Warrior - Blue - Troop Affinity B"] = {
221960,
},
["7.0 Follower Equipment - Warrior - Purple - Troop Affinity B"] = {
221961,
},
["7.0 Follower Equipment - Warlock - Green - Troop Affinity A"] = {
221962,
},
["7.0 Follower Equipment - Warlock - Purple - Troop Affinity A"] = {
221963,
},
["7.0 Follower Equipment - Warlock - Blue - Troop Affinity B"] = {
221964,
},
["7.0 Follower Equipment - Warlock - Purple - Troop Affinity B"] = {
221965,
},
["7.0 Follower Equipment - Monk - Green - Troop Affinity A"] = {
221966,
},
["7.0 Follower Equipment - Monk - Purple - Troop Affinity A"] = {
221968,
},
["7.0 Follower Equipment - Monk - Blue - Troop Affinity B"] = {
221969,
},
["7.0 Follower Equipment - Monk - Purple - Troop Affinity B"] = {
221970,
},
["7.0 Follower Equipment - Druid - Green - Troop Affinity A"] = {
221971,
},
["7.0 Follower Equipment - Druid - Purple - Troop Affinity A"] = {
221972,
},
["7.0 Follower Equipment - Druid - Blue - Troop Affinity B"] = {
221973,
},
["7.0 Follower Equipment - Druid - Purple - Troop Affinity B"] = {
221974,
},
["7.0 Follower Equipment - Paladin - Green - Troop Affinity A"] = {
221975,
},
["7.0 Follower Equipment - Paladin - Purple - Troop Affinity A"] = {
221976,
},
["7.0 Follower Equipment - Paladin - Blue - Troop Affinity B"] = {
221977,
},
["7.0 Follower Equipment - Paladin - Purple - Troop Affinity B"] = {
221978,
},
["7.0 Follower Equipment - Priest - Green - Troop Affinity A"] = {
221979,
},
["7.0 Follower Equipment - Priest - Purple - Troop Affinity A"] = {
221981,
},
["7.0 Follower Equipment - Priest - Blue - Troop Affinity B"] = {
221982,
},
["7.0 Follower Equipment - Priest - Purple - Troop Affinity B"] = {
221983,
},
["7.0 Follower Equipment - Death Knight - Green - Troop Affinity A"] = {
221984,
},
["7.0 Follower Equipment - Death Knight - Purple - Troop Affinity A"] = {
221985,
},
["7.0 Follower Equipment - Death Knight - Blue - Troop Affinity B"] = {
221986,
},
["7.0 Follower Equipment - Death Knight - Purple - Troop Affinity B"] = {
221987,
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
222003,
222007,
222009,
222011,
280333,
},
["Brooding"] = {
222005,
222006,
},
["Lightning Crush"] = {
222008,
},
["The Prophet's Gift"] = {
222014,
222137,
233796,
},
["Nightmarish Ichor"] = {
222015,
222023,
222025,
222027,
},
["Nature Infusion"] = {
222020,
397356,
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
["Intrepid"] = {
222040,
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
["Heavenly Bound"] = {
222057,
222058,
},
["Web Walker"] = {
222063,
},
["Flag I"] = {
222064,
},
["Arcing Strike"] = {
222065,
387135,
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
["Infernal Blade"] = {
222078,
},
["Sol"] = {
222081,
},
["Hateful Rebuke"] = {
222082,
222085,
222086,
222103,
222104,
},
["Alonsus Faol"] = {
222094,
222095,
},
["Player is Brawling"] = {
222097,
},
["Seed of Flame"] = {
222101,
222102,
422333,
422426,
423261,
423302,
424665,
424978,
425403,
430582,
430584,
},
["Underwater Breathing Buff"] = {
222105,
},
["Water Walking Buff"] = {
222106,
},
["Roiling Flame"] = {
222108,
222111,
},
["Flash of Heaven"] = {
222109,
225992,
},
["Invigorating Pollen"] = {
222114,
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
["Corrosive Maw"] = {
222125,
222126,
222136,
222374,
241109,
241111,
241113,
241117,
241278,
250548,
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
222131,
222153,
232692,
437620,
437839,
437960,
463609,
464259,
1245582,
1245586,
1245591,
1245594,
1245595,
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
["Mass Mind Blast"] = {
222145,
249260,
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
222167,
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
["Leywoven Bulwark"] = {
222174,
222176,
},
["Death from the Shadows"] = {
222177,
},
["Delirium"] = {
222178,
233396,
233397,
249256,
},
["Silver Hand Anim Replacement Set"] = {
222181,
},
["Drake Bomb"] = {
222185,
222404,
},
["Call Imp Legion"] = {
222186,
222188,
222195,
},
["Volatile Ichor"] = {
222187,
222191,
222194,
222197,
},
["Suffocating Cloud"] = {
222189,
222190,
222193,
},
["Thorn"] = {
222198,
222199,
222213,
222217,
1296120,
1296145,
1296146,
1296152,
1296153,
1296154,
1296156,
1296157,
1296159,
1296176,
1296177,
1296178,
1296179,
},
["Spirit Healer's Reprieve"] = {
222201,
},
["Prestigious Bronze Courser"] = {
222202,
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
222317,
},
["Playing with Matches"] = {
222206,
},
["In Boss Room"] = {
222210,
},
["Bladestormer Periodic Check"] = {
222214,
},
["Trap Rune Daze"] = {
222218,
},
["Enter the Vrykul"] = {
222220,
},
["Hargol's Impact"] = {
222221,
},
["Blazing Breath"] = {
222224,
222229,
226690,
226691,
241180,
252673,
402344,
405626,
409093,
409094,
409238,
410684,
},
["Fertilize"] = {
222225,
222433,
223104,
255875,
},
["Expel"] = {
222227,
362316,
403270,
403309,
403371,
403427,
448143,
448146,
450137,
451405,
463247,
463248,
},
["Oh, Ship!"] = {
222228,
222232,
},
["Venom Zest"] = {
222231,
},
["Fel Annihilator Spawn"] = {
222234,
},
["Prestigious Royal Courser"] = {
222236,
},
["Prestigious Forest Courser"] = {
222237,
},
["Prestigious Ivory Courser"] = {
222238,
},
["Prestigious Azure Courser"] = {
222240,
},
["Prestigious Midnight Courser"] = {
222241,
},
["Iceshard Fists"] = {
222243,
222244,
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
["Stormbringer"] = {
222251,
},
["The Invasion of Niskara: Step 07 - Kil'jaeden Despawn"] = {
222254,
},
["Rocket Fishing Credit"] = {
222261,
},
["Grim Resolve"] = {
222267,
222278,
},
["Dawnlight Righteousness"] = {
222268,
},
["Maelstrom's Guidance"] = {
222269,
},
["Sylvan Walker"] = {
222270,
},
["Vindictiveness"] = {
222271,
227747,
},
["Tranquil Presence"] = {
222272,
222294,
},
["Subtle Advantage"] = {
222273,
},
["Utterly Twisted"] = {
222274,
222302,
},
["Blessing"] = {
222275,
227727,
227728,
287643,
333946,
340421,
455059,
},
["Wanton Sorcery"] = {
222276,
},
["Dawnlight"] = {
222277,
431377,
431380,
431381,
431382,
431399,
431460,
431522,
431581,
},
["Tainted Spew"] = {
222279,
222280,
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
["Hargal's Axe of Bladestorming"] = {
222331,
},
["Despawn Axe"] = {
222332,
},
["Ancient Mana Crystal"] = {
222333,
233126,
},
["Ancient Mana Fragments"] = {
222334,
},
["Ancient Mana Gem"] = {
222335,
222336,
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
["Clothes Chest: Disposable Holiday Outfits"] = {
222367,
},
["The Earthfury Set"] = {
222369,
},
["Gather Venom"] = {
222371,
222375,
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
["Maggot"] = {
222382,
222406,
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
222394,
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
["Power Word: Aegis"] = {
222403,
},
["Unwritten Legend"] = {
222408,
},
["Aluneth Dalaran Whispers Four-Hour Timer"] = {
222412,
},
["Solar Flash"] = {
222419,
},
["AI Cast - Gazing"] = {
222420,
},
["Terrified!"] = {
222421,
325426,
371842,
406326,
1234800,
1236609,
1251885,
1265020,
1286549,
},
["Surrounded by Trolls!"] = {
222422,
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
["Cinderwing's Gaze"] = {
222446,
222447,
222448,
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
["Corrosive Spew"] = {
222473,
222474,
387012,
391800,
394620,
394622,
1218066,
1218067,
},
["Vengeful Wail"] = {
222477,
344776,
345559,
},
["Shadowy Reflection"] = {
222478,
222479,
222481,
222485,
},
["Sea Quake"] = {
222482,
222483,
},
["Foul Slash"] = {
222484,
277035,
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
222508,
222510,
222511,
},
["Feral Frenzy"] = {
222509,
274837,
274838,
412269,
412271,
412279,
},
["Allies of Nature"] = {
222512,
},
["Outpouring Eyes"] = {
222513,
222515,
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
["Cleansed Drake's Breath"] = {
222520,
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
222528,
222530,
},
["Debilitating Blast"] = {
222526,
222527,
},
["Il'gynoth Recovery Teleport"] = {
222531,
},
["Freezing Mist"] = {
222532,
222537,
},
["Class Checker"] = {
222534,
222613,
},
["Corrupted Interrogation"] = {
222535,
},
["Freezing"] = {
222536,
233583,
239639,
312752,
370088,
391419,
396050,
397045,
411308,
463407,
463426,
1221389,
1294342,
},
["7.0 - Class Hall - Monk - Troop Unlock - Ox Initiate - Destroy Item Creator"] = {
222539,
},
["Felspreader"] = {
222540,
222544,
222554,
223006,
},
["Fel Corruptor"] = {
222541,
223005,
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
["7.0 - Class Hall - Rogue - Troop Unlock - Lonika Stillblade - Destroy Item Creator"] = {
222551,
},
["Fel Corruptor's Boon"] = {
222552,
},
["7.0 - Class Hall - Demon Hunter - Tech Tree Unlock - Destroy Item Creator"] = {
222553,
},
["Teleport: Shal'Aran"] = {
222816,
},
["7.0 - Class Hall - Shaman - Troop Unlock - Elementals - Destroy Item Creator"] = {
222555,
},
["7.0 - Class Hall - Shaman - Tech Tree Unlock - Destroy Item Creator"] = {
222556,
227784,
},
["7.0 - Class Hall - Mage - Troop Unlock - Archmage Omniara - Destroy Item Creator"] = {
222557,
},
["7.0 - Class Hall - Mage - Tech Tree Unlock - Destroy Item Creator"] = {
222558,
},
["7.0 - Class Hall - Hunter - Troop Unlock - Troop A - Destroy Item Creator"] = {
222559,
},
["7.0 - Class Hall - Warrior - Troop Unlock - Troop A - Destroy Item Creator"] = {
222560,
},
["7.0 - Class Hall - Warrior - Tech Tree Unlock - Destroy Item Creator"] = {
222561,
},
["7.0 - Class Hall - Druid - Troop Unlock - Troop A - Destroy Item Creator"] = {
222562,
},
["7.0 - Class Hall - Druid - Tech Tree Unlock - Destroy Item Creator"] = {
222563,
},
["7.0 - Class Hall - Paladin - Troop Unlock - Troop A - Destroy Item Creator"] = {
222564,
},
["7.0 - Class Hall - Paladin - Tech Tree Unlock - Destroy Item Creator"] = {
222565,
},
["7.0 - Class Hall - Priest - Troop Unlock - Troop A - Destroy Item Creator"] = {
222566,
},
["7.0 - Class Hall - Priest - Tech Tree Unlock - Destroy Item Creator"] = {
222567,
},
["7.0 - Class Hall - Death Knight - Troop Unlock - Troop A - Destroy Item Creator"] = {
222568,
},
["7.0 - Class Hall - Death Knight - Tech Tree Unlock - Destroy Item Creator"] = {
222569,
},
["7.0 - Class Hall - Tech Tree - Paladin - WQ Nuke"] = {
222574,
},
["7.0 - Class Hall - Priest - Tech Tree - Prayer of Fortitude"] = {
222577,
},
["Blessing of the Order"] = {
222578,
},
["7.0 - Class Hall - Tech Tree - Warrior  - WQ Nuke"] = {
222579,
},
["7.0 - Class Hall - Tech Tree - Demon Hunter  - WQ Nuke"] = {
222580,
},
["Fel Impaled"] = {
222581,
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
222593,
222595,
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
["Stormforged Vrykul Horn"] = {
222630,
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
222641,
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
["Thal'kiel Main Area Talk Buff"] = {
222649,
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
["Exploding Cask"] = {
222667,
},
["Combat Timeout"] = {
222668,
222669,
},
["Optic Corruption"] = {
222671,
222672,
222673,
222674,
222675,
},
["Exit Wisp"] = {
222680,
},
["Grouper Trigger"] = {
222684,
},
["Shade Link"] = {
222685,
},
["Dalaran Hearthstone"] = {
222695,
450410,
1245828,
},
["Tur Ragepaw"] = {
222696,
222697,
222752,
222762,
222763,
},
["Sound the Gjallarhorn"] = {
222701,
},
["Poisoned Dreams"] = {
222705,
222706,
222711,
222715,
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
["Terror Barrage"] = {
222716,
},
["Befoulment"] = {
222719,
222725,
222760,
365300,
},
["Xavius Intro"] = {
222726,
},
["Enter Netherlight Temple"] = {
222727,
},
["Grow Tree"] = {
222728,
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
222769,
222770,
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
222778,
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
["Noxious Tincture"] = {
222781,
222784,
},
["Cut to the Bone"] = {
222789,
1270709,
1270840,
},
["Malorne Set"] = {
222792,
},
["Torturous Leer"] = {
222793,
222824,
329376,
329377,
},
["Dread Riposte"] = {
222794,
},
["Conversation - Azsuna Felguard"] = {
222800,
},
["Gotta Ketchum"] = {
222801,
222898,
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
222851,
222854,
},
["Boon of the Manaseeker"] = {
222852,
222855,
},
["Boon of the Bloodhunter"] = {
222853,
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
222895,
227615,
227621,
228249,
228958,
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
["Brimstone Blade"] = {
222906,
},
["Narcissa's Mirror"] = {
222907,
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
222912,
242845,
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
222935,
222936,
},
["Radiating Nightmare"] = {
222932,
222934,
},
["Hodir's Flash Freeze"] = {
222933,
},
["A Change in Scenery"] = {
222937,
},
["100 Ancient Mana"] = {
222942,
},
["300 Ancient Mana"] = {
222945,
},
["150 Ancient Mana"] = {
222947,
},
["Revis Captain"] = {
222949,
},
["200 Ancient Mana"] = {
222950,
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
["Teleport: Vault of Eyir"] = {
222967,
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
222978,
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
["Triumph of the Light"] = {
222992,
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
223011,
223017,
226976,
248157,
248158,
276316,
276317,
},
["Fathom Dweller"] = {
223018,
},
["Call Weird Growth"] = {
223019,
},
["Under Cover of Darkness: Quest Accept"] = {
223025,
},
["Hungering Claw"] = {
223027,
},
["Pestilence Trigger"] = {
223032,
},
["Summon Chaos Spheres"] = {
223034,
},
["The Imposter: The Old Barracks - Unshareable Personal Phase"] = {
223035,
},
["Chaos Sphere"] = {
223036,
},
["Erupting Terror"] = {
223038,
},
["Players Enter Moonglade"] = {
223040,
},
["Arcane Remnant of Falanaar"] = {
223041,
241232,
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
["Refracting Strike"] = {
223047,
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
["River Calf"] = {
223110,
},
["Void Bunny"] = {
223113,
},
["Unleash the Hounds"] = {
223115,
223116,
223118,
},
["Final Torpor"] = {
223121,
},
["Light Overload"] = {
223126,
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
["Prismatic Bauble"] = {
223143,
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
["Gift of Argus"] = {
223163,
223164,
223165,
223173,
},
["Overloaded with Light"] = {
223166,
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
["Suramar Portal 01"] = {
223209,
223229,
},
["Planted Dirt Mound 1 Tracking Aura"] = {
223211,
},
["Planted Dirt Mound 2 Tracking Aura"] = {
223212,
},
["Teleport to Rift"] = {
223216,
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
["Summon Chaotic Spheres of Nature"] = {
223219,
},
["Blessed"] = {
223220,
278680,
},
["7.0 - Class Hall - Warrior - Loyalty of the Valarjar Troop Grant"] = {
223224,
},
["Lawbringer Armor Set"] = {
223231,
},
["Judgment Armor Set"] = {
223238,
},
["Suramar Portal 02"] = {
223245,
223257,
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
["Burn!"] = {
223299,
},
["Crab Shank"] = {
223303,
},
["Find Bone"] = {
223305,
},
["Bestow Faith"] = {
223306,
343618,
},
["Searing Flesh"] = {
223307,
223308,
},
["Meteor Cleave"] = {
223312,
359812,
360378,
},
["Suramar Portal 03"] = {
223313,
223314,
},
["Enter the Illidari: Shivarra - Sacrificing Sevis Brightflame 03"] = {
223315,
},
["Breaksam"] = {
223317,
},
["Houndmaster's Rope"] = {
223318,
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
223333,
226670,
240958,
241714,
242780,
244623,
250913,
},
["Nightfallen Hunger Update"] = {
223334,
263159,
},
["Guest of Odyn"] = {
223335,
},
["Firebat Pup"] = {
223339,
},
["Dummy Consume Fruit"] = {
223340,
},
["Vicious Gilnean Warhorse"] = {
223341,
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
["Vicious War Trike"] = {
223354,
},
["Oozing Bile"] = {
223355,
223357,
223361,
223364,
},
["Summon Khadgar's Beacon"] = {
223356,
},
["Corgnelius"] = {
223359,
},
["Vicious Warstrider"] = {
223363,
},
["Summon Erunak's Bubble to Vashj'ir"] = {
223369,
},
["Teleportal Lens Transform"] = {
223370,
},
["Nether Affinity"] = {
223371,
223372,
},
["Yaksam"] = {
223373,
223374,
223391,
223401,
223403,
223404,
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
["Dreadful Wrath"] = {
223381,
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
["Chaotic Nature"] = {
223386,
223387,
223389,
},
["Dread Wrath Volley"] = {
223392,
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
["Lagan"] = {
223409,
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
420128,
428130,
},
["Blood Trail"] = {
223426,
223520,
1284567,
},
["Blazing Leap"] = {
223433,
223435,
1298300,
1298301,
1298302,
},
["Vestments of Prophecy Set"] = {
223436,
},
["Collapse of Night"] = {
223437,
},
["Over Celebrated"] = {
223439,
},
["Pollute"] = {
223441,
},
["Mobile Telemancy Beacon Return"] = {
223444,
},
["Home-Made Party Mask"] = {
223446,
},
["Core of Depravity"] = {
223447,
223513,
223514,
223515,
223516,
223517,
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
472782,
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
["Windfall"] = {
223488,
},
["Windfall Totem"] = {
223491,
223493,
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
["Skyhorn War Harness"] = {
223497,
},
["Rivermane War Harness"] = {
223498,
},
["Bloodtotem War Harness"] = {
223499,
},
["Highmountain War Harness"] = {
223500,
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
223594,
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
["Wave of Depravity"] = {
223521,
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
223549,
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
["Falling Sky"] = {
223567,
223568,
223597,
},
["Conjure Flask of Arcflame"] = {
223570,
},
["Spirit Berries"] = {
223573,
},
["Vicious War Elekk"] = {
223578,
279150,
279155,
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
["Mystical Blast"] = {
223585,
223588,
1278011,
1278012,
},
["Darkfall"] = {
223589,
223590,
223596,
},
["Sunfruit"] = {
223595,
},
["Mana Cords"] = {
223598,
},
["Withered Presence"] = {
223599,
223632,
},
["Dreamberries"] = {
223602,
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
["Nightshifted Bolts"] = {
223623,
223624,
223627,
223628,
223634,
223646,
223708,
},
["Legion Shield"] = {
223626,
227142,
},
["Arcane Construct Spawn Effect"] = {
223629,
},
["Throw Hypnotic Water Lily"] = {
223631,
},
["Slimy Strike"] = {
223633,
},
["Lightbound Object Crash Visual"] = {
223638,
},
["Pocket Fel Spreader"] = {
223639,
},
["Glob of Fel"] = {
223640,
223642,
223644,
223645,
},
["Haunting Burst"] = {
223647,
223650,
},
["Oozing Rush"] = {
223655,
223668,
223671,
223674,
234585,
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
["Stylish Spy Glasses"] = {
223665,
},
["Thornstalk"] = {
223667,
},
["G'Hanir's Blossom"] = {
223670,
},
["Reverse Cast: Reveal"] = {
223672,
},
["Perfect Dreamgrove Blossom"] = {
223676,
},
["75 Ancient Mana"] = {
223677,
},
["A Falling Star"] = {
223679,
223694,
},
["Cancel Holy Wrath"] = {
223683,
},
["Cancel Arcane Bar"] = {
223684,
},
["Nightstable Energy"] = {
223685,
223686,
223688,
223689,
},
["Sudden Insanity"] = {
223687,
},
["A Falling Star for Dan"] = {
223690,
},
["True Chaos"] = {
223693,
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
223712,
223714,
223716,
223718,
},
["Dreadnaught's Battlegear"] = {
223711,
},
["More... MORE MORE MORE!"] = {
223715,
223723,
223725,
223737,
},
["Warbringer Armor Set"] = {
223717,
},
["Death Cosmetic State"] = {
223721,
},
["Sunblossom Pollen"] = {
223722,
},
["Beastmaster"] = {
223727,
},
["Marksmanship"] = {
223728,
226328,
},
["Rumbling Roar"] = {
223730,
1283721,
},
["Limb Smash"] = {
223731,
},
["Ancient Branch"] = {
223733,
},
["Cosmetic - Carrying Basket 1"] = {
223738,
},
["Destroyer Armor Set"] = {
223739,
},
["Increase Damage"] = {
223740,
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
["Crest of Heroism"] = {
223753,
223756,
},
["Crest of Carnage"] = {
223754,
223757,
},
["Crest of Devastation"] = {
223755,
223758,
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
235918,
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
223805,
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
["Mechanized Lumber Extractor"] = {
223814,
},
["Divine Purpose"] = {
223817,
223819,
408458,
408459,
},
["Calm Fox"] = {
223825,
},
["Branch of the Arcan'dor"] = {
223826,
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
["Teleport to Karazhan"] = {
223838,
},
["Pet Rock"] = {
223839,
},
["Alluring Toxin"] = {
223843,
223873,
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
["Spellfire Missiles"] = {
223866,
223869,
},
["Summon Stalker Cosmetic Aura"] = {
223870,
},
["Call Assassins"] = {
223874,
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
223922,
224235,
224677,
227892,
342601,
342607,
342609,
1223521,
1224070,
1273004,
},
["Twisted Nova"] = {
223923,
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
["Songs of the Horde"] = {
223937,
223940,
},
["Songs of the Alliance"] = {
223938,
223941,
},
["Murkmouth Holds Light's Heart"] = {
223942,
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
["Unleashed Vitriol"] = {
223957,
},
["7.0 Follower Equipment - All - Blue - Short Duration"] = {
223959,
},
["7.0 Follower Equipment - All - Green - Short Duration"] = {
223960,
},
["7.0 Follower Equipment - All - Purple - Short Duration"] = {
223961,
},
["Fly to Acherus"] = {
223962,
},
["Corrupting Dark"] = {
223965,
223966,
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
["7.0 Follower Equipment - All - Green - Long Duration"] = {
223978,
},
["7.0 Follower Equipment - All - Blue - Long Duration"] = {
223979,
},
["7.0 Follower Equipment - All - Purple - Long Duration"] = {
223980,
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
["Defiled Augmentation"] = {
224001,
284307,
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
["7.0 - Class Hall - Hunter - Tech Tree Unlock - Destroy Item Creator"] = {
224034,
},
["7.0 - Class Hall - Warlock - Tech Tree Unlock - Destroy Item Creator"] = {
224038,
},
["Ultradark Beam"] = {
224039,
224040,
},
["Fel Fists"] = {
224041,
224042,
},
["Ovin Unlocked"] = {
224045,
225696,
},
["Spawn Flameweaver Ovin Buff Trigger"] = {
224046,
},
["Flameweaver's Fury"] = {
224047,
},
["Sucking Void"] = {
224049,
224053,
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
["Explosion of Blood"] = {
224056,
},
["Devilsaur's Stampede"] = {
224059,
224060,
224061,
},
["Loot Corpse"] = {
224063,
},
["Wake of Blood"] = {
224067,
224069,
224070,
249259,
249263,
249264,
},
["Valorous Worldbreaker"] = {
224068,
},
["Candle Light"] = {
224071,
441994,
449487,
464059,
1266684,
},
["Devilsaur's Bite"] = {
224073,
224074,
},
["Devilsaur Shock Leash"] = {
224076,
224078,
},
["Eliminate Bug"] = {
224083,
},
["Exterminate Bug"] = {
224084,
},
["Mind Wrack"] = {
224087,
224088,
},
["Narcolepsy"] = {
224091,
249257,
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
["Mark of the Doe"] = {
224123,
},
["Tending Cosmetic"] = {
224124,
},
["Icy Edge"] = {
224126,
247240,
},
["Crackling Surge"] = {
224127,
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
["Nightwell Arcanum"] = {
224146,
224147,
},
["Jacin's Ruse"] = {
224148,
224149,
},
["Traitor's Oath"] = {
224150,
224151,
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
224164,
224165,
224167,
},
["Ping Palanquin"] = {
224168,
},
["Huntmaster's Infusion"] = {
224169,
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
["Stellar Crush"] = {
224181,
224194,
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
["Ley Shatter"] = {
224199,
},
["Mana Kitten"] = {
224202,
},
["Dreamway Spirit"] = {
224203,
224207,
},
["Arcing Shatter"] = {
224205,
},
["Fish"] = {
224208,
443066,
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
["Decide Fate"] = {
224229,
},
["Talfurion Cast"] = {
224231,
},
["Ill-Fated"] = {
224234,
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
["Arc Well"] = {
224246,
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
["Slow Heal"] = {
224267,
},
["Void Seed"] = {
224268,
224269,
276297,
},
["Celestial"] = {
224270,
224271,
224272,
},
["Teleport: Lunar Crucible"] = {
224273,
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
["Owen Test"] = {
224300,
},
["Sunbloom"] = {
224301,
},
["Push Item - Pestilential Hide of Nythendra"] = {
224308,
233902,
},
["Unfinished Totem"] = {
224309,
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
["Solemnity"] = {
224346,
224347,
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
["Chronos Beam"] = {
224359,
224366,
224383,
},
["Inconceivably Volatile Polymorph"] = {
224362,
},
["Preload PvE Appearance Personal Phase"] = {
224367,
},
["Instantly Despawn PvE Appearance Personal Phase"] = {
224368,
},
["Luminous Bolt"] = {
224378,
},
["Enchanted Burial Urn"] = {
224379,
},
["Krytos's Research Notes"] = {
224380,
},
["Volatile Leyline Crystal"] = {
224381,
},
["Infinite Stone"] = {
224382,
},
["Maniac Minion Ability Callout 01"] = {
224386,
},
["Starstrike"] = {
224387,
225374,
},
["Aura of Shimmering Heat"] = {
224388,
224389,
},
["Arc Bomb"] = {
224390,
224394,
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
["Stuffed Elekk Souvenir"] = {
224397,
},
["Pick up Elekk"] = {
224398,
},
["Conversation: TEST"] = {
224400,
},
["Stuffed Raptor Souvenir"] = {
224401,
},
["Pick up Raptor"] = {
224402,
},
["Court Scribe"] = {
224403,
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
["Devilsaur Lunch"] = {
224412,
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
["Arcburst"] = {
224436,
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
224447,
255725,
},
["Spitting Venom"] = {
224464,
224465,
},
["Energy Aura"] = {
224470,
},
["Energy Aura state 02"] = {
224472,
},
["Venomhide"] = {
224481,
},
["Reverse Wounds"] = {
224488,
},
["Firestone Walker's Vintage Brew"] = {
224489,
},
["Warped Blast"] = {
224515,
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
["1 Ancient Mana"] = {
224531,
224533,
},
["3 Ancient Mana"] = {
224534,
},
["5 Ancient Mana"] = {
224535,
},
["Nightmare Lasher"] = {
224536,
},
["Create Armaments"] = {
224540,
},
["Ping Iron Defenders"] = {
224545,
},
["Worgen Conversation"] = {
224546,
},
["Zevrim's Hunger"] = {
224550,
},
["Frigid Pool"] = {
224558,
224559,
},
["Celestial Brand"] = {
224560,
224561,
},
["Empower Mana Wyrm"] = {
224562,
},
["Flame-Wreathed Weapon"] = {
224567,
224569,
260062,
260064,
},
["Mass Suppress"] = {
224568,
},
["Heating Up Warning"] = {
224592,
},
["Fel Dash"] = {
224596,
224600,
1293021,
1293022,
1293023,
},
["Warglaive L"] = {
224622,
224623,
},
["Heavenly Crash"] = {
224632,
224638,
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
["Felfire Missile"] = {
224656,
384657,
},
["Call of the Brood"] = {
224659,
224661,
225227,
438877,
438879,
438883,
},
["Vicious Spiderling Venom"] = {
224662,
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
["Condensed Fel Energy"] = {
224679,
},
["Cosmetic - Stun (Permanent - Head Swirl Only, Attached to Top of Head)"] = {
224686,
},
["Skycrash"] = {
224689,
224694,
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
["Lava Fountain"] = {
224702,
},
["Summary Judgment"] = {
224704,
},
["Hurl Jetsam"] = {
224707,
224708,
224709,
},
["Lava Fountain Burst"] = {
224710,
},
["Dummy Ailen Ping"] = {
224714,
},
["Cook the Books"] = {
224716,
},
["Spinning Scythe"] = {
224718,
},
["Phantom Executioner"] = {
224725,
224727,
224728,
},
["Drain Time"] = {
224731,
},
["Cavalry Charge"] = {
224732,
},
["Felflame Blades"] = {
224734,
},
["Reverberating Strike"] = {
224738,
244321,
248475,
254926,
257997,
343209,
},
["Enchant: Wind"] = {
224739,
},
["Enchant: Flames"] = {
224741,
},
["Bribe Arluin Credit/Mana Spend 2"] = {
224742,
},
["Analyze"] = {
224743,
261376,
261377,
329904,
370874,
},
["Living Ledgers"] = {
224745,
224746,
},
["Rending Bones"] = {
224751,
224752,
},
["The Sea!"] = {
224753,
},
["Leyline Rift"] = {
224760,
224761,
224762,
233023,
233091,
233092,
},
["Bird of Prey"] = {
224764,
224765,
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
["+15 Fishing"] = {
224781,
},
["Dark Shot"] = {
224782,
},
["Kalecgos Leaving"] = {
224784,
},
["Daglop Riding Visual"] = {
224785,
},
["Nightmare Treant"] = {
224786,
},
["Aura: Interrogated Cooldown"] = {
224789,
},
["Libram of Truth"] = {
224791,
},
["Arcane Glow"] = {
224792,
},
["Light's Heart Stasis"] = {
224793,
224802,
},
["Sludge Trail"] = {
224794,
224798,
224799,
},
["Astral Strike"] = {
224795,
},
["Celestial Calf Passive"] = {
224796,
},
["Celestial Calf Periodic"] = {
224797,
},
["Astral Breath"] = {
224801,
374361,
387401,
454361,
},
["Celestial Calf Visual"] = {
224808,
},
["For the Horde!"] = {
224811,
251500,
261586,
264299,
289061,
425747,
472305,
},
["Pile of Bones and Bits - Build Abberation"] = {
224813,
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
224823,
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
["Portal: Hall of the Guardian (Teleport)"] = {
224836,
},
["Pristine Proto-Scale Girdle"] = {
224837,
224852,
},
["Call the Storm"] = {
224839,
224842,
224846,
224847,
224848,
224856,
224857,
224858,
224859,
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
224884,
224887,
224892,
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
["Teleport: Dalaran - Broken Isles"] = {
224869,
},
["Search the Body"] = {
224870,
224876,
224883,
},
["Portal: Dalaran - Broken Isles"] = {
224871,
224873,
},
["Radiance of Light"] = {
224874,
},
["Credit - Essence of the Executioner"] = {
224875,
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
["Overwhelming Brilliance"] = {
224882,
},
["Arcane Channel Missile"] = {
224885,
},
["Trol'kalar's Might"] = {
224886,
},
["Trol'kalar Cleave"] = {
224888,
},
["Teleport from Un'goro"] = {
224889,
225589,
},
["Shatter Fel Prison"] = {
224890,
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
224913,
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
["Dreaded Nightmare"] = {
224937,
},
["Worst Nightmare"] = {
224938,
},
["Become Nightmare"] = {
224939,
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
224974,
224975,
224976,
224978,
},
["Glaives"] = {
224980,
225197,
289465,
},
["Fel Glare"] = {
224982,
224984,
239201,
248486,
248542,
},
["Falanaar Echo"] = {
224986,
224987,
224989,
},
["Projection of a Future Fal'dorei"] = {
224992,
},
["Queue for Arcway Scenario"] = {
224994,
},
["Dark Suppression"] = {
224995,
},
["Iridi's Empowerment"] = {
224999,
},
["Spider Toss"] = {
225000,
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
["Burning Energy"] = {
225019,
},
["Aegwynn's Crystals of Binding"] = {
225020,
225027,
225028,
225030,
},
["See What You Want To"] = {
225021,
},
["Bug Zapping"] = {
225022,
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
["Living Carapace"] = {
225033,
},
["Maintain Summon: Iadreth"] = {
225034,
},
["Aegisjalmur, the Armguards of Awe"] = {
225036,
225056,
},
["Nightmare Taint"] = {
225048,
},
["Focuses Senses"] = {
225049,
},
["Focused Senses"] = {
225051,
},
["Prune"] = {
225052,
},
["Illidan Test Spell 01"] = {
225053,
225054,
},
["Treesploshun"] = {
225058,
},
["Augmented Armor"] = {
225059,
225060,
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
["Corrupting Poison"] = {
225067,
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
["Despoiling Roots"] = {
225073,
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
["Raining Filth"] = {
225079,
225081,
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
["Portal: Leaving Ulduar (Teleport)"] = {
225097,
},
["Horde Aggro Area Trigger Large"] = {
225098,
},
["Alliance  Aggro Area Trigger Large"] = {
225099,
},
["Charging Station"] = {
225100,
},
["Fel Teleport"] = {
225103,
},
["Arcanic Release"] = {
225105,
225583,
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
["Arcane Assault"] = {
225119,
},
["_JKL - SQL Reference"] = {
225121,
},
["Crystalline Shockwave"] = {
225123,
225716,
1224414,
1226823,
1233411,
1233416,
1243721,
1279371,
},
["Accelerando"] = {
225125,
225719,
},
["Delicious Cake!"] = {
225126,
225723,
231290,
},
["Arcane Swipe"] = {
225127,
225721,
385343,
},
["Nightwell Tranquility"] = {
225128,
225724,
225725,
229670,
},
["Triumvirate"] = {
225129,
},
["Constellations"] = {
225136,
},
["Star Gate"] = {
225137,
},
["Prescience"] = {
225139,
409311,
410089,
},
["Infernal Contract"] = {
225140,
},
["Fel-Crazed Rage"] = {
225141,
225777,
},
["Nefarious Pact"] = {
225142,
225774,
},
["Enter Broken Shore Horde"] = {
225143,
},
["Enter Broken Shore"] = {
225144,
},
["See What You Don't Want To"] = {
225151,
},
["All In: Oculeth Teleport"] = {
225154,
},
["Frizzo's Fingertrap"] = {
225155,
281262,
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
["Imp Pact"] = {
225167,
},
["Summon Fire Lord"] = {
225172,
225178,
},
["Ghoul Tombstone"] = {
225173,
},
["Ashtongue Beacon"] = {
225179,
},
["Enchanted Bark"] = {
225181,
},
["Bowmen's Orders"] = {
225182,
},
["Ox Initiate's Pledge"] = {
225185,
},
["Squire's Oath"] = {
225186,
},
["Acolyte's Vows"] = {
225187,
},
["Bandit Wanted Poster"] = {
225188,
},
["Earthen Mark"] = {
225189,
},
["Runed Aspirant's Band"] = {
225190,
},
["Demon Within"] = {
225198,
},
["Benax"] = {
225200,
},
["Growing Egg Sac Cosmetic"] = {
225204,
225259,
},
["Teleport to Acherus"] = {
225206,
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
344226,
},
["Rockets!"] = {
225228,
225229,
277458,
457432,
460864,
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
["Flames!"] = {
225235,
225237,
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
["Lingering Terror"] = {
225263,
},
["AI Cast Mana Spend 2"] = {
225264,
},
["AI Cast Feed Theryn"] = {
225265,
},
["Legion's Flames"] = {
225268,
225269,
225270,
},
["Putricide's Secret Lab"] = {
225276,
225295,
},
["Flaming Bite"] = {
225286,
},
["Song of Flame"] = {
225290,
1228226,
},
["Voluntary Vehicle Exit Spell - Cancel Immunity"] = {
225293,
},
["Rotting Gasp"] = {
225296,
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
["Random Chaos Bolts"] = {
225318,
},
["Drake's Wrath"] = {
225324,
225325,
225329,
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
225389,
225391,
225399,
1226097,
},
["Stellar Dust"] = {
225390,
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
["Food Fusion"] = {
225405,
225406,
},
["Mournful Howl"] = {
225407,
},
["Withering Volley"] = {
225410,
},
["Mass Siphon"] = {
225412,
},
["Curse of the Nocturnal"] = {
225414,
225415,
},
["Drain the Living"] = {
225420,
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
["Town Portal: Shala'nir"] = {
225428,
},
["Self-Stun + Visual"] = {
225431,
},
["Town Portal: Sashj'tar"] = {
225434,
},
["Town Portal: Kal'delar"] = {
225435,
},
["Town Portal: Faronaar"] = {
225436,
},
["Violent Winds Cosmetic"] = {
225437,
225438,
225439,
225441,
},
["Town Portal: Lian'tril"] = {
225440,
},
["Extract Blood of Sargeras"] = {
225443,
},
["March of the Highlord"] = {
225455,
},
["Wild Slash"] = {
225466,
255931,
},
["Time Echo Wait State - Arcanetic Ring"] = {
225471,
},
["Ride Fel Cannon"] = {
225477,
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
["Gift of the Elements"] = {
225506,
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
["Charge Spellbomb"] = {
225513,
},
["Glyph of the Doe"] = {
225531,
},
["Glyph of Autumnal Bloom"] = {
225534,
233059,
},
["Blood Metamorphosis"] = {
225562,
},
["Frenzy Stalker Summon"] = {
225566,
},
["Badge of Honor"] = {
225567,
},
["Teleportal Lens Transform SMALL"] = {
225569,
},
["Stalker Ping Hungerer"] = {
225570,
},
["Suramar Portal 04"] = {
225571,
225582,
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
["Conjure Glacier Water"] = {
225586,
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
["Thal'kiel's Chatter - Skull Summon"] = {
225633,
225634,
225636,
225639,
225640,
225641,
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
["Squirky"] = {
225663,
1294165,
},
["Glitterfur"] = {
225664,
},
["Suramar Portal 05"] = {
225665,
225667,
},
["Suramar Portal Prevention 05"] = {
225666,
},
["Zooooom!"] = {
225668,
},
["Improved Quality"] = {
225669,
},
["Reverse Cast Roc Trigger (DEMON CREATOR)"] = {
225671,
},
["Suramar Portal 06"] = {
225673,
225675,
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
["Promises of N'ero"] = {
225683,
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
["Pick up Murloc"] = {
225687,
},
["Stuffed Murloc Souvenir"] = {
225688,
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
["Dargrul Background Knockback"] = {
225704,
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
253582,
253583,
253654,
253664,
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
["Sign of the Hippo"] = {
225749,
},
["Anxious for Battle"] = {
225750,
225751,
},
["Sign of the Hare"] = {
225752,
},
["Sign of the Dragon"] = {
225753,
},
["Dalaran Deathgate"] = {
225754,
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
["Nether Meteor"] = {
225764,
},
["Leyfeather Hippogryph"] = {
225765,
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
225781,
225784,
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
["Extra Thick Mojo"] = {
225798,
},
["Greater Time Warp"] = {
225800,
},
["Sealed Magic"] = {
225801,
225802,
225803,
},
["Pillars of Night"] = {
225804,
225805,
225806,
225807,
},
["Time Reversal"] = {
225809,
},
["Mana Catalyst"] = {
225818,
},
["Create Mana Basin"] = {
225819,
},
["Arcano-Wash"] = {
225820,
},
["Create Arcano-Shower"] = {
225821,
},
["Spark-ly"] = {
225822,
},
["Deploy Light Globe"] = {
225824,
},
["Summon Astral Anomaly"] = {
225825,
},
["Scatter Fawn"] = {
225827,
253715,
},
["Opening Powder Box"] = {
225828,
},
["Summon Colossal Infernal"] = {
225830,
},
["Colossal Infernal Dummy"] = {
225831,
},
["Nightglow Wisp"] = {
225832,
225836,
},
["Waking Dream"] = {
225835,
225838,
225839,
278513,
278958,
392221,
392223,
},
["Shimmering Reflection"] = {
225840,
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
["Chosen Fate"] = {
225845,
225846,
},
["Send Reset Event"] = {
225849,
},
["Illidan Crash to Ground"] = {
225850,
},
["Force Repel"] = {
225851,
},
["Poison Brambles"] = {
225856,
225858,
},
["Torrent of Water"] = {
225859,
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
["Mass Prospect Leystone"] = {
225902,
},
["Mass Prospect Felslate"] = {
225904,
},
["Soul Venom"] = {
225908,
225909,
},
["Internal Rupture"] = {
225917,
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
["Absorbed Essence"] = {
225953,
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
["Angry Post"] = {
226040,
},
["Voice of Thunder - Abandon Teleport"] = {
226042,
},
["Voice of Thunder - Abandon"] = {
226043,
},
["Shivarran Symmetry"] = {
226045,
226318,
},
["Druid Transform"] = {
226046,
},
["Happy Post"] = {
226047,
},
["Thoughtful Post"] = {
226048,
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
226066,
},
["Aiding the Elements"] = {
226064,
},
["Joel's Transport Port"] = {
226065,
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
["Shadow-tinged Ground"] = {
226081,
},
["Flame-tinged Ground"] = {
226082,
},
["Allow Ground Slam Aura"] = {
226086,
},
["Electro-Jolt XLC"] = {
226087,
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
["Forge Sabercat"] = {
226095,
},
["Forge Hippogryph"] = {
226097,
},
["Heroic Weapons: Paladin"] = {
226101,
},
["Night Bolt"] = {
226102,
431303,
463455,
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
["Ley Infusion Cover"] = {
226147,
},
["Electro-Jolt XLH"] = {
226148,
},
["Electro-Jolt XLR"] = {
226149,
},
["Electro-Jolt XLA"] = {
226151,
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
229877,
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
226165,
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
["Vial of Green Goo"] = {
226175,
},
["Forceitem Owlcat Feather"] = {
226176,
},
["Unleashed Torrent"] = {
226177,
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
["Arcane Reconstitution"] = {
226206,
},
["Dark Miasma"] = {
226207,
335699,
335711,
337180,
1246231,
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
1286140,
1286141,
1286219,
1286642,
},
["Fel orb"] = {
226220,
},
["Forceitem First Book"] = {
226223,
},
["Forceitem Reward Book"] = {
226224,
},
["Volatile Resonance"] = {
226229,
1228446,
1228453,
},
["Faint Hope"] = {
226231,
},
["Codex of the Tranquil Mind"] = {
226234,
226241,
226248,
227239,
227240,
},
["Stefan Frostbeard - Knockback"] = {
226235,
},
["Doom!!!"] = {
226243,
},
["Withering Void"] = {
226246,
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
226267,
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
["Demonic Ascension"] = {
226285,
226362,
226383,
},
["Horde Teleport"] = {
226286,
},
["7.0 Demon Hunter Order Hall Cosmetic - See World Quest Nuke Core"] = {
226288,
},
["Lost Research Notes"] = {
226297,
},
["Banshee Pointlight"] = {
226299,
},
["Befriended Manasaber"] = {
226306,
},
["Leystone Corruption"] = {
226307,
},
["Pet Stag"] = {
226308,
},
["Powered Module"] = {
226310,
226461,
},
["Eagle Spirit Form"] = {
226319,
},
["Soul Flame of Fortification"] = {
226322,
226323,
},
["Soul Flame of Alacrity"] = {
226325,
226333,
},
["Soul Flame of Insight"] = {
226326,
226334,
},
["Soul Flame of Rejuvenation"] = {
226327,
226335,
},
["Soul Flame of Castigation"] = {
226329,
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
394795,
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
["Curse of Night"] = {
226407,
},
["Nightfire"] = {
226408,
357451,
357454,
422535,
422536,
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
226425,
226426,
226427,
289513,
289514,
358464,
358465,
369117,
369118,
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
226450,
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
226469,
226478,
},
["Sanguine Ichor"] = {
226489,
226510,
226512,
340299,
340324,
342073,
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
["Duskbolt"] = {
226511,
267169,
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
["Wondrous Wisdomball"] = {
226682,
},
["Consuming Night"] = {
226687,
262809,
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
463316,
472834,
1291226,
1293117,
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
["Corrupted Detonate"] = {
226713,
},
["Bumper Ping"] = {
226715,
},
["Fel Burst"] = {
226717,
239573,
242733,
1216839,
1253497,
1311579,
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
226764,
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
["Downfall"] = {
226812,
},
["Rescued Fawn"] = {
226813,
},
["Reinhardt Shield"] = {
226825,
},
["Wyrm Bile"] = {
226837,
},
["Magnetized Blasting Cap Launcher"] = {
226841,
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
["Mana Beam"] = {
226868,
},
["Durant's Manaflask"] = {
226869,
},
["Dragon Transform Cancel"] = {
226871,
},
["Charring Blast"] = {
226874,
},
["Xe'ra's Call"] = {
226875,
226878,
},
["Plucky"] = {
226876,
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
["TEMP"] = {
226891,
226892,
226893,
226894,
226895,
226896,
226897,
226898,
226899,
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
["Spew Ichor"] = {
226936,
271498,
304799,
304800,
304804,
304806,
317500,
},
["Energy Explosion"] = {
226937,
229496,
376772,
1232843,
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
["Detonate 2.0"] = {
226949,
},
["Cosmetic - Drink Mug"] = {
226952,
},
["Parasitic Expulsion"] = {
226955,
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
226975,
226979,
226980,
226982,
226988,
227002,
227004,
227007,
227008,
227014,
227015,
227016,
227018,
227019,
227020,
227021,
227024,
227025,
227031,
227032,
},
["Demonic Ferocity"] = {
226991,
},
["Boost 2.0 [Druid|Balance] - Wait for Moonfire"] = {
227003,
},
["Magebane Shielding"] = {
227553,
},
["Boost 2.0 [Druid|Balance] - Wait for Solar Wrath Astral Power"] = {
227012,
},
["Ley Spark"] = {
227023,
231941,
},
["Furious Kick"] = {
227033,
},
["Neutralize Anomalous Energies"] = {
227039,
},
["Severed"] = {
227040,
1312815,
},
["Tome of the Tranquil Mind"] = {
227041,
227043,
},
["Illidan Auto Attack"] = {
227044,
},
["Infernal Storm"] = {
227047,
},
["Repair Portal"] = {
227048,
227050,
},
["Suramar Portal"] = {
227049,
},
["Legionnaire Murky"] = {
227051,
},
["Knight-Captain Murky"] = {
227052,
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
333889,
474380,
},
["Essence of the Arcane"] = {
227077,
227387,
227608,
227609,
227705,
},
["Moon Fall"] = {
227082,
227083,
},
["Charged Spellbomb"] = {
227088,
227092,
},
["Low Mana"] = {
227089,
227091,
},
["Mana Checker"] = {
227090,
},
["Snowfang"] = {
227093,
},
["Shadowfiend Fixate"] = {
227101,
},
["Stormrage"] = {
227102,
227104,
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
["Noblegarden Bunny Egg Drop"] = {
227112,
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
["Arcane Empowered +4"] = {
227144,
},
["Arcane Empowered +12"] = {
227145,
},
["Arcane Empowered +30"] = {
227146,
228207,
},
["Area Secured"] = {
227147,
},
["Spark-l"] = {
227149,
},
["Periodic Trigger Dummy"] = {
227152,
227163,
227552,
},
["Focused Deflection"] = {
227153,
},
["Fury of the Cosmos"] = {
227154,
227232,
},
["Spear Toss"] = {
227158,
1300409,
},
["Arcane Empowered +16"] = {
227159,
},
["Warhawk"] = {
227160,
227231,
},
["Nether Phased"] = {
227162,
},
["Arcane Empowered +8"] = {
227165,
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
["Amplified Darkness"] = {
227178,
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
["Corrupted Bellow"] = {
227233,
227234,
227235,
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
["Summon Volatile Energy"] = {
227267,
234416,
},
["Volatile Energy Passive"] = {
227268,
},
["Abandon Quest - Karazhan Pre-Launch"] = {
227271,
},
["Override Interact Radius - 4 Yards"] = {
227273,
},
["Concentrated Alluring Perfume Spill - Visual Test"] = {
227275,
},
["Cosmetic Gwindle Wand"] = {
227276,
},
["Power Discharge"] = {
227278,
227279,
227285,
227289,
227465,
},
["Summon Nightorb"] = {
227282,
227283,
},
["Slick Husk"] = {
227292,
},
["Coalesce Power"] = {
227297,
230210,
230212,
230225,
},
["Arcanetic Eruption"] = {
227300,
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
["Ley Energy"] = {
227305,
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
227325,
228065,
},
["Summon Mackay Firebeard"] = {
227324,
},
["Gluttony"] = {
227327,
227330,
264004,
349627,
},
["Flight Master's Whistle"] = {
227334,
227343,
248906,
253937,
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
["Mezair"] = {
227339,
227693,
254644,
},
["Flashy Bolt"] = {
227341,
},
["Summon Thalanor"] = {
227342,
},
["Surging Mist"] = {
227344,
},
["Magic Magnificent"] = {
227346,
227347,
227538,
227776,
232235,
},
["IGC dissolve test"] = {
227352,
},
["[DNT] Perma Stunned Till Death"] = {
227355,
},
["Capturing the Gateway: Abandon"] = {
227357,
},
["Mana Explosion"] = {
227364,
},
["Spectral Charge"] = {
227365,
227367,
227587,
227645,
288959,
288960,
306818,
306822,
306823,
329753,
329757,
},
["Mod Scale +10% [DNT]"] = {
227369,
},
["Encounter Bounds Aura (Broken Room)"] = {
227371,
},
["Mother's Woe"] = {
227372,
},
["Quest Launch: Suramar Breadcrumb"] = {
227373,
},
["Opening Hand"] = {
227388,
233428,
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
227405,
227406,
227444,
227447,
},
["Odyn Energy Controller - Holy"] = {
227407,
},
["New Growth"] = {
227408,
227409,
},
["Wondrous Radiance"] = {
227410,
227416,
},
["Odyn Energy Controller - Thunder"] = {
227411,
},
["Love Potion No. 13"] = {
227412,
},
["Mana Infuse"] = {
227413,
227414,
},
["Shimmering"] = {
227422,
},
["Dashing Flame Gale"] = {
227449,
227452,
227453,
227467,
227471,
},
["Winged Assistant Wings"] = {
227450,
},
["Mana Devourer Energize"] = {
227451,
232066,
},
["Throw \"Stuff\""] = {
227461,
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
["Flame Gale"] = {
227480,
230213,
230215,
230226,
231952,
231963,
231978,
},
["Bursting Void"] = {
227492,
},
["Candle Hat"] = {
227497,
},
["Maid Attire"] = {
227505,
},
["Decimating Essence"] = {
227507,
},
["Mass Repentance"] = {
227508,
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
269787,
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
227524,
227528,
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
["Fiery Phlegm"] = {
227539,
228758,
232777,
357619,
357634,
357640,
},
["Buff Cover H"] = {
227540,
},
["Dreary Bolt"] = {
227543,
},
["Ablative Shield"] = {
227548,
},
["Fel Scythe"] = {
227550,
227551,
227554,
227557,
227571,
227574,
228163,
243518,
243521,
},
["Fury of the Fel"] = {
227556,
},
["Tome of the Clear Mind"] = {
227561,
227563,
},
["Codex of the Clear Mind"] = {
227562,
227564,
227565,
227569,
},
["Salty Spittle"] = {
227566,
228768,
232798,
357620,
357636,
357644,
},
["Burning Leg Sweep"] = {
227568,
},
["Dark Discharge"] = {
227570,
228769,
232800,
357626,
357635,
357643,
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
357628,
357630,
358834,
358835,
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
["Empowered Arms"] = {
227616,
},
["Karazhan Naughty Opera Enters Combat"] = {
227619,
},
["Odyn's Test"] = {
227626,
228911,
},
["Piercing Missiles"] = {
227628,
227641,
227644,
},
["Unerring Blast"] = {
227629,
229644,
230989,
230990,
231277,
231278,
303878,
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
227640,
},
["Light Bound"] = {
227656,
227822,
227829,
228900,
},
["_JKL - SQL Helper"] = {
227668,
},
["Arcane Flight"] = {
227671,
},
["Illidan's Soul"] = {
227674,
227677,
231213,
231226,
231256,
231262,
231263,
231264,
},
["Jarod Dummy [DNT]"] = {
227708,
},
["Broxigar Dummy [DNT]"] = {
227710,
},
["Mixed Elements"] = {
227720,
227721,
227735,
},
["Mana Divining Stone"] = {
227723,
},
["Shimmering Ancient Mana Cluster"] = {
227729,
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
["Thunder Ritual"] = {
227777,
227780,
230222,
230224,
230228,
},
["Ceaseless Winter"] = {
227779,
227806,
228222,
228232,
228588,
},
["Destroy Gateway"] = {
227788,
},
["Sacred Ground"] = {
227789,
227793,
227848,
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
227807,
227808,
227959,
232250,
238021,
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
["Holy Bulwark"] = {
227817,
253072,
432459,
432496,
432607,
432800,
},
["Ping Crone"] = {
227819,
},
["Ride Broom"] = {
227821,
},
["Coat Check"] = {
227832,
227844,
227845,
227846,
227851,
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
["Epocheric Vulnerability"] = {
227856,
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
["Six-Feather Fan"] = {
227868,
227869,
},
["Wind Bolt"] = {
227870,
410760,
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
["Felfrenzy"] = {
227913,
},
["Freya's Spring: Abandon"] = {
227916,
},
["Poetry Slam"] = {
227917,
},
["Static Bond"] = {
227919,
227928,
227932,
227935,
},
["Final Curtain"] = {
227925,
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
["Gjallar's Horn"] = {
227953,
228136,
},
["Arcadian War Turtle"] = {
227956,
},
["Igneous Flameling"] = {
227964,
},
["Punch Ticket"] = {
227965,
},
["Bilewater Breath"] = {
227967,
228851,
230216,
230229,
},
["Despawn Volatile Energy"] = {
227968,
},
["Summon Khadgar's Upgraded Servant 1"] = {
227969,
},
["Bilewater Sludge"] = {
227970,
227972,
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
["Bilewater Redox"] = {
227982,
},
["Rabid Fan"] = {
227983,
},
["Dent Armor"] = {
227985,
},
["Vindictive Gladiator's Storm Dragon"] = {
227986,
},
["Dinner Bell!"] = {
227987,
},
["Fearless Gladiator's Storm Dragon"] = {
227988,
},
["Cruel Gladiator's Storm Dragon"] = {
227989,
},
["Bilewater Liquefaction"] = {
227990,
227992,
227993,
228984,
},
["Ferocious Gladiator's Storm Dragon"] = {
227991,
},
["Fierce Gladiator's Storm Dragon"] = {
227994,
},
["Dominant Gladiator's Storm Dragon"] = {
227995,
},
["Bilewater Corrosion"] = {
227998,
},
["Pennies From Heaven"] = {
227999,
228000,
228001,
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
["Soup Spray"] = {
228011,
},
["Dead Broke"] = {
228014,
},
["Leftovers"] = {
228015,
228019,
244819,
244820,
254895,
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
228627,
228854,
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
["Guardian of the Forgotten Queen"] = {
228048,
228049,
},
["Tainted Explosion"] = {
228053,
},
["Orb of Corrosion"] = {
228056,
228057,
228058,
228059,
228060,
228061,
228062,
228063,
230267,
232496,
235206,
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
228139,
},
["Observing the Cosmos"] = {
228140,
},
["Marfisi's Giant Censer"] = {
228141,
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
["Arcane Tablet of Falanaar"] = {
228211,
241228,
},
["Arena Starting Area Marker"] = {
228212,
},
["Severe Dusting"] = {
228213,
228215,
228221,
232165,
},
["Solving Puzzle"] = {
228214,
},
["Protected Energy"] = {
228217,
},
["Spell Blocker"] = {
228219,
},
["Preserving Light"] = {
228223,
},
["Sultry Heat"] = {
228225,
},
["7FX Nightborne Arcane Portal State"] = {
228230,
},
["Signature Primer"] = {
228237,
},
["Terrifying Wail"] = {
228239,
},
["Cursed Touch"] = {
228241,
},
["Runic Brand - Clean Up"] = {
228242,
},
["Frost Lick"] = {
228246,
228247,
228248,
},
["Shadow Lick"] = {
228250,
228251,
228253,
},
["Rehgar Intro [DNT]"] = {
228263,
},
["Soul Explulsion"] = {
228267,
},
["Mae Stance Cosmetic"] = {
228268,
},
["Collecting Sample"] = {
228271,
401397,
},
["Shackles of Servitude"] = {
228277,
},
["Personal Egg"] = {
228290,
},
["Nether Cleave"] = {
228293,
},
["Phase 1 - Stormforged Periodic"] = {
228296,
},
["Phase 1 - Draw Power Periodic"] = {
228297,
},
["Cleansing Void"] = {
228299,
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
228315,
253069,
253074,
272755,
272757,
308838,
310784,
},
["Nether Bolt"] = {
228316,
},
["Near Brazier"] = {
228317,
},
["Volatile Charge"] = {
228320,
228328,
228331,
228333,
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
368959,
368960,
368969,
},
["Krota's Shield"] = {
228323,
},
["Guardian's Image"] = {
228334,
228338,
228339,
},
["Discharge Essence"] = {
228337,
230239,
},
["Grab Fire"] = {
228341,
228359,
},
["Arcane Dissolve In"] = {
228343,
1278930,
},
["Winter's Chill"] = {
228358,
361156,
371776,
385305,
},
["Light's Heart"] = {
228367,
231242,
231243,
231244,
231245,
},
["Breath of Dread"] = {
228368,
228370,
228371,
},
["Mists of Helheim"] = {
228372,
},
["Horror of the Drowned"] = {
228374,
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
446202,
446207,
446210,
},
["Glyph of Falling Thunder"] = {
228378,
228381,
},
["Falling Thunder"] = {
228379,
},
["Bind Spirit Res"] = {
228393,
},
["Mark of the Heavy Hide"] = {
228398,
228399,
228402,
228403,
228404,
},
["Mark of the Ancient Priestess"] = {
228400,
228401,
228408,
228409,
228410,
},
["Mark of the Trained Soldier"] = {
228405,
228406,
228407,
},
["Access to the Ruins of Falanaar"] = {
228411,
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
["Journey Through Time"] = {
228447,
},
["Fortitude of the Nightborne"] = {
228448,
228449,
},
["Stabilized Energy"] = {
228450,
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
["Taste of Mana"] = {
228461,
},
["Signet of Melandrus"] = {
228462,
233001,
233005,
},
["Brysngamen, Torc of Helheim"] = {
228463,
228464,
},
["Bjorn's Instincts"] = {
228465,
},
["Shards of Power"] = {
228467,
228468,
},
["Good Tile Passed (DNT)"] = {
228480,
},
["Log Visual"] = {
228482,
},
["Flaming Demonheart"] = {
228483,
228489,
},
["Shadowy Demonheart"] = {
228484,
228490,
},
["Coercive Demonheart"] = {
228485,
228491,
},
["Whispering Demonheart"] = {
228486,
228492,
},
["Immense Demonheart"] = {
228487,
228493,
},
["Nightborne Wrath"] = {
228495,
},
["7.0 - Class Hall - Mage - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228500,
},
["7.0 - Class Hall - Death Knight - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228501,
},
["7.0 - Class Hall - Demon Hunter - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228502,
},
["7.0 - Class Hall - Paladin - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228503,
},
["7.0 - Class Hall - Warlock - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228504,
},
["7.0 - Class Hall - Warrior - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228505,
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
["Charming Perfume"] = {
228559,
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
["Haunted Urn"] = {
228626,
348723,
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
228684,
228809,
228817,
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
["Channel Bug"] = {
228711,
},
["Return to the Black Temple: Play Movie"] = {
228721,
298916,
},
["Tentacle Strike"] = {
228728,
228730,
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
["Flaming Volatile Foam"] = {
228744,
228794,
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
270641,
400835,
400836,
},
["Ignite Soul"] = {
228796,
228800,
237188,
237189,
403403,
404385,
},
["Gripping Tentacle"] = {
228797,
228828,
229334,
},
["Warp In FX"] = {
228802,
},
["Building Storm"] = {
228803,
},
["Briney Volatile Foam"] = {
228810,
228811,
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
["Shadowy Volatile Foam"] = {
228818,
228819,
},
["Will of the Mountain King"] = {
228825,
},
["Burning Bones"] = {
228829,
228830,
228844,
},
["Mod Scale Increase"] = {
228831,
228832,
},
["Jagged Shards"] = {
228834,
},
["Cosmetic Mana Drain"] = {
228840,
},
["Rappel Down"] = {
228841,
263705,
},
["Shatterbone Shield"] = {
228845,
},
["Shatterbone Shield Detonation"] = {
228848,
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
["It's Lit"] = {
228867,
},
["Corrosive Nova"] = {
228872,
},
["Unconsecrated Blow"] = {
228875,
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
228883,
228884,
},
["Display Sigil"] = {
228886,
},
["_JKL - DEBUG - Print Success"] = {
228888,
},
["Dark Undertow"] = {
228889,
},
["Frigid Spray"] = {
228891,
},
["_JKL - History Test"] = {
228901,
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
228914,
228915,
228918,
228932,
239142,
},
["Darkwater Skate"] = {
228919,
},
["Gather Vase"] = {
228922,
229000,
},
["Cage Release Ping"] = {
228926,
240791,
},
["Corpse Defile"] = {
228941,
},
["Available"] = {
228943,
1247553,
},
["Test Periodic Proc Visual"] = {
228945,
228946,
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
["Teleport: Waning Crescent"] = {
228971,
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
["Throw Water Orb"] = {
228982,
},
["Caustic Pool"] = {
228993,
228994,
},
["Caustic Venom"] = {
228995,
1286000,
1290036,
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
["Gather Soul Essence"] = {
229007,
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
["Aargoss Talking Head"] = {
229016,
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
229041,
229043,
229045,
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
229061,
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
["Dreadmaw"] = {
229090,
},
["Snobold Runt"] = {
229091,
},
["Nerubian Swarmer"] = {
229092,
},
["Magma Rageling"] = {
229093,
},
["Ironbound Proto-Whelp"] = {
229094,
},
["Runeforged Servitor"] = {
229095,
},
["Sanctum Cub"] = {
229096,
},
["Winter Rageling"] = {
229097,
},
["Snaplasher"] = {
229098,
},
["G0-R41-0N Ultratonk"] = {
229099,
},
["Creeping Tentacle"] = {
229100,
},
["Boneshard"] = {
229101,
},
["Blightbreath"] = {
229103,
},
["Soulbroken Whelpling"] = {
229104,
},
["Drudge Ghoul"] = {
229105,
},
["Wicked Soul"] = {
229106,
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
["Arcane Reversal"] = {
229145,
},
["Disintegrate"] = {
229151,
229153,
229933,
250443,
356995,
362355,
362357,
366738,
366739,
369093,
369503,
369694,
369787,
369819,
369841,
369842,
377214,
387189,
405391,
405392,
405413,
405423,
405457,
424128,
430825,
1236949,
1239288,
1264151,
1264159,
1264196,
},
["Sit Down"] = {
229152,
},
["High Noon"] = {
229154,
278505,
279070,
},
["Send Jailer Event"] = {
229155,
},
["Barrier Field"] = {
229156,
229893,
},
["Summon Angry Withered"] = {
229158,
229203,
},
["Chaotic Shadows"] = {
229159,
},
["Transform: Gorefiend"] = {
229167,
},
["Test for Players"] = {
229168,
229169,
},
["Planting Ward"] = {
229170,
},
["Transform: Fel Lord Zakuun"] = {
229172,
},
["Volley Clean Up"] = {
229173,
},
["Vantus Rune: Odyn"] = {
229174,
229177,
229180,
229183,
229186,
},
["Vantus Rune: Guarm"] = {
229175,
229178,
229181,
229184,
229187,
},
["Vantus Rune: Helya"] = {
229176,
229179,
229182,
229185,
229188,
},
["Inverted Arcanymo"] = {
229190,
},
["Legion Portal Credit"] = {
229191,
},
["Graviton Surge"] = {
229192,
},
["Nagrand Crowd Reaction Trigger"] = {
229193,
229194,
},
["Teleport LFG Dungeon: Eye of Eternity"] = {
229196,
},
["Illuminate Tile"] = {
229202,
229289,
229295,
229296,
229297,
},
["Illuminate Black Tiles"] = {
229204,
},
["Nagrand Low Health Cooldown Aura"] = {
229205,
},
["Potion of Prolonged Power"] = {
229206,
229217,
229218,
229220,
},
["Withered Dissolve In"] = {
229208,
301810,
},
["Illuminate White Tiles"] = {
229210,
},
["Nagrand Arena - Team Warsong"] = {
229211,
},
["Nagrand Arena - Team Frostwolf"] = {
229212,
},
["Throw Telemancy Orb"] = {
229213,
230839,
231094,
},
["Initialize Tiles"] = {
229214,
},
["Electrifying the Dance Floor"] = {
229215,
229223,
229227,
229232,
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
["Grant Order Resources (200)"] = {
229238,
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
["Arcing Storm"] = {
229254,
229255,
229256,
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
229292,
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
["Reverberating Shadows"] = {
229307,
},
["Cowering"] = {
229308,
381959,
442431,
453858,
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
229329,
229331,
229335,
229567,
229568,
229569,
229570,
},
["Wyrmtongue Disguise"] = {
229332,
231046,
},
["7.1 - Class Hall - Build Troop - Moroes - Random Dinner Guest"] = {
229338,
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
229371,
229372,
229544,
229545,
229546,
229557,
229558,
229559,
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
["Queen Move"] = {
229380,
229382,
229384,
229392,
229411,
},
["Ban-Lu, Grandmaster's Companion"] = {
229385,
240963,
},
["Huntmaster's Loyal Wolfhawk"] = {
229386,
239829,
},
["Deathlord's Vilebrood Vanquisher"] = {
229387,
241411,
},
["Battlelord's Bloodthirsty War Wyrm"] = {
229388,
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
["Lava Puddle"] = {
229402,
458662,
},
["Throw Seed of Ruin"] = {
229403,
229406,
229412,
},
["[DNT] Withered Drain Andaris"] = {
229409,
},
["Stormburst"] = {
229413,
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
["King  Moves"] = {
229423,
},
["King Move"] = {
229424,
},
["Royal Slash"] = {
229425,
229426,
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
233234,
},
["Teleport: Back to Shal'Aran"] = {
229436,
},
["Kill Credit - Spoke with Valtrois"] = {
229437,
},
["Huntmaster's Fierce Wolfhawk"] = {
229438,
},
["Huntmaster's Dire Wolfhawk"] = {
229439,
},
["Chess Piece"] = {
229442,
229467,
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
["Teleport - Cloud Puzzle"] = {
229462,
},
["Dance Off"] = {
229465,
},
["Move Piece"] = {
229468,
},
["Andaris Teleport v2"] = {
229473,
},
["Block Coldbrew Rickshaw"] = {
229475,
229476,
},
["Mythic: Call Add"] = {
229478,
},
["Vicious War Bear"] = {
229486,
229487,
},
["Nightborne Weaponry - Staff"] = {
229488,
},
["Royalty"] = {
229489,
303348,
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
229499,
248959,
259350,
361175,
1242486,
1250088,
1250094,
1263514,
1266382,
1266622,
1266623,
},
["Teleport: The Purple Parlor"] = {
229500,
},
["Vicious War Lion"] = {
229512,
},
["[DNT] Shield Link"] = {
229514,
},
["Ring Bell"] = {
229516,
335055,
335200,
346845,
346874,
346883,
346884,
346885,
346886,
346887,
346888,
346889,
346890,
},
["Rising Mountain Spear"] = {
229517,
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
229563,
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
["Ogronwash"] = {
229587,
},
["Triggered Explosion"] = {
229588,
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
291372,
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
["Gleeful Immolation"] = {
229682,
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
["Poison Fang"] = {
229693,
265722,
389515,
},
["Nightborne Arcane Beam (Cosmetic)"] = {
229695,
},
["Hatching Frayfeather"] = {
229699,
},
["Suppressing Fire"] = {
229701,
278012,
},
["Spawn Hologram"] = {
229702,
},
["Save Wienhaus"] = {
229707,
229708,
},
["Extend Hatchling Duration"] = {
229709,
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
["Cascadent Star"] = {
229738,
229739,
229740,
229741,
423617,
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
["Arcane Nullification"] = {
229751,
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
["Drudge Sludge"] = {
229797,
},
["Drudge Expulsion"] = {
229802,
},
["Skyjump to Helheim"] = {
229808,
236618,
},
["Drudge Bolt"] = {
229809,
271143,
},
["Aura: 7.2 Helheim"] = {
229810,
},
["Drudge Bolt Volley"] = {
229812,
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
["Activate Arachnodrone"] = {
229833,
},
["Oil-Stained"] = {
229835,
229867,
229868,
},
["Drudge Fluid"] = {
229836,
229869,
229870,
},
["Big Red Rays"] = {
229837,
229871,
229872,
},
["Arcane Death Ray"] = {
229838,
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
229851,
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
["Ensemble: Blackened Defias Armor"] = {
229863,
},
["Moment of Zen"] = {
229865,
229866,
},
["Camera Shake Test"] = {
229873,
229874,
},
["Zen Orb"] = {
229878,
229884,
},
["Fly to Black Rook Hold"] = {
229879,
},
["Go Go Go"] = {
229882,
},
["Terminate"] = {
229886,
229887,
229889,
403535,
403810,
1284932,
1284934,
1286276,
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
["Demon Barrier"] = {
229900,
235139,
},
["Summon Weapon"] = {
229903,
},
["Brawl: Warsong Scramble"] = {
229908,
},
["Soul Harvest Visual"] = {
229911,
},
["Khadgar's Here!"] = {
229913,
229914,
},
["Infernal  Torment"] = {
229917,
},
["Path of Despair"] = {
229918,
229926,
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
["Funnel Energy"] = {
229928,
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
["Rumble Card: Grief Warden"] = {
229936,
},
["Place Sigil"] = {
229941,
},
["The Oculeth Special"] = {
229942,
},
["Rumble Card: Penguin Stampede"] = {
229955,
},
["Rumble Card: Battle of the Brew"] = {
229956,
},
["Rumble Card: Senya"] = {
229957,
},
["Between Times"] = {
229958,
},
["Rumble Card: Rumble 05"] = {
229959,
},
["Rumble Card: Rumble 06"] = {
229960,
},
["Disquieted Mind"] = {
229961,
},
["Rumble Card: Rumble 07"] = {
229962,
},
["Rumble Card: Rumble 08"] = {
229963,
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
229983,
229984,
229985,
},
["Orb Passed"] = {
229987,
},
["Burning Tile"] = {
229988,
229989,
},
["Helya's Horn"] = {
229991,
233883,
233975,
233980,
233984,
240186,
},
["Frag Launcher"] = {
229993,
229994,
234683,
},
["Control Fel Mortar"] = {
229995,
},
["Maniacal Laugh"] = {
229998,
302181,
},
["Calling Mists"] = {
229999,
279731,
},
["Call Prisoners"] = {
230000,
230106,
},
["Blazing Hamstring"] = {
230002,
},
["Check for Active Shield"] = {
230004,
230006,
230053,
},
["Devour Fel"] = {
230008,
230009,
230845,
230848,
230971,
230973,
},
["Time Check"] = {
230010,
230049,
},
["Cruel Garrote"] = {
230011,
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
["Imp Mother Spawn Spell"] = {
230021,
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
["Volatile Plague"] = {
230034,
230096,
230097,
},
["Volatile Shadow"] = {
230035,
},
["Arrival Conversation"] = {
230037,
},
["Brawler's Potion of Prolonged Power"] = {
230039,
},
["Spiced Falcosaur Omelet"] = {
230046,
},
["Feathered Luffa"] = {
230047,
},
["Luffa Scrub"] = {
230048,
},
["Force Blade"] = {
230050,
},
["Dummy Ping Silgryn and Kal"] = {
230051,
},
["Energy Lance"] = {
230057,
},
["Falcosaur Frenzy"] = {
230059,
230400,
},
["Boat Oar"] = {
230062,
},
["Shadow Phlegm"] = {
230066,
230067,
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
313460,
1279657,
},
["Stabilize Rift"] = {
230084,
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
230101,
239990,
265407,
345553,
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
230121,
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
230150,
230152,
},
["Faithful Steward"] = {
230155,
},
["Imp Mother Trigger"] = {
230158,
},
["Power Thrust"] = {
230160,
},
["Summon Imp Horde"] = {
230163,
230164,
230165,
230351,
230359,
236681,
242995,
242998,
242999,
243000,
243001,
},
["Initiating Test"] = {
230193,
230492,
},
["Dark Waters"] = {
230197,
},
["Clean House"] = {
230199,
},
["Falcosaur Sleep"] = {
230200,
},
["Burden of Pain"] = {
230201,
230214,
234747,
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
["Absorbed Mana"] = {
230221,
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
["Shadowbite"] = {
230237,
230238,
},
["Kill Credit: Nightborne Prisoner"] = {
230243,
},
["Arcane Reaper"] = {
230244,
232665,
232667,
},
["Coalesce Souls"] = {
230247,
},
["Shadow Corruption"] = {
230248,
456718,
},
["Challenger's Purse"] = {
230250,
},
["Coalesced Soul"] = {
230251,
230254,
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
["Create Blackrock Ruby"] = {
230264,
},
["Fel Imbued"] = {
230269,
},
["Stranglethorn Streaker"] = {
230272,
},
["Dark Depths"] = {
230273,
230274,
240273,
240274,
},
["Leyline Manipulation"] = {
230275,
},
["Jaws from the Deep"] = {
230276,
240275,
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
["Lava Skin"] = {
230286,
},
["Tank"] = {
230287,
},
["Fel Plating"] = {
230289,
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
["Blazing Ember Bling"] = {
230295,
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
["Cavalier"] = {
230332,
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
230345,
232249,
232254,
233024,
244548,
244580,
244581,
244582,
},
["Hybrid"] = {
230340,
},
["Talon's Vengeance Intro Complete"] = {
230349,
},
["Agatha's Fury"] = {
230350,
242878,
242879,
242880,
242885,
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
["Ivory Talon"] = {
230357,
},
["Thundering Shock"] = {
230358,
230360,
230362,
},
["Vehicle Seat Cosmetic"] = {
230361,
},
["Barrier Projector"] = {
230366,
230369,
},
["Arcfence"] = {
230371,
231948,
231968,
231969,
},
["Jump Pack"] = {
230373,
230374,
},
["Wailing Bolt"] = {
230377,
},
["HexSweeper Board"] = {
230378,
},
["Shriek"] = {
230379,
251719,
256526,
270722,
370225,
397216,
397726,
},
["Mark of Prey"] = {
230381,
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
1235030,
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
467237,
467239,
},
["Stepped on a Mine"] = {
230386,
},
["Build Nest"] = {
230387,
},
["Phloem's Mantle"] = {
230388,
},
["Create Mantle"] = {
230395,
230447,
},
["Regurgitated Leaf"] = {
230396,
},
["Ivory Feather"] = {
230398,
},
["Ivory Hawkstrider"] = {
230401,
},
["A Winner Is You"] = {
230406,
230448,
230449,
230450,
230451,
320672,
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
["Seeping Fel Power"] = {
230431,
},
["Jealous Lover"] = {
230436,
},
["Devastating Strike"] = {
230438,
296976,
},
["Infernal Spike"] = {
230439,
233019,
233021,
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
237599,
},
["Dutiful Squire"] = {
230443,
},
["Dutiful Gruntling"] = {
230444,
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
230459,
230460,
230461,
230462,
230463,
293516,
},
["Break Down Darkspear"] = {
230467,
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
1221476,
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
317808,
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
230508,
269039,
278838,
309529,
353816,
414785,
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
["Gorgrond - Maddening Whorl Visual - PRK"] = {
230677,
},
["Shadowmoon Dungeon - Ner'zhul - Ritual of Bones Area Trigger - CRT"] = {
230678,
},
["6.0 - Shadowmoon Dungeon - Shadow Rune 4 - CRT"] = {
230679,
},
["Demon Vanguard - Boss - Malevolent Crash 2. Create Fel Pool"] = {
230680,
},
["Mage - Arcane Orb"] = {
230681,
},
["Foundry Raid - Beastmaster - Flame Infusion - KLH"] = {
230682,
},
["Foundry Raid - Beastmaster - Superheated Shrapnel - KLH"] = {
230683,
},
["Foundry Raid - Beastmaster - Inferno Breath - KLH"] = {
230684,
},
["Foundry Raid - Iron Maidens - Rogue - Withering Shadows 3. Area Trigger"] = {
230685,
},
["Gorgrond 6.0: zto - Goren Acid Pool"] = {
230686,
},
["Talador - Zorkra's Fall - Shadow Rift"] = {
230687,
},
["6.0 - Shadowmoon Dungeon - Shadow Rune 1 (Cosmetic) - CRT"] = {
230688,
},
["6.0 - Shadowmoon Dungeon - Shadow Rune 2 (Cosmetic) - CRT"] = {
230689,
},
["6.0 - Shadowmoon Dungeon - Shadow Rune 3 (cosmetic) - CRT"] = {
230690,
},
["6.0 - Shadowmoon Dungeon - Shadow Rune 3 (cosmetic SIDEWAYS) - CRT"] = {
230691,
},
["6.0 - Shadowmoon Dungeon - Shadow Rune 1 (Cosmetic SIDEWAYS) - CRT"] = {
230692,
},
["Talador 6.0 - Mage Tower - Nature Resist Mushroom - GJC"] = {
230693,
},
["Talador 6.0 - Mage Tower - Launch Up Mushroom - GJC"] = {
230694,
},
["Frostfire Ridge - Gronn Grotto - Slowfall - KLH"] = {
230695,
},
["Talador 6.x - Hami - Dash - 03 Area Trigger - Left - MRN"] = {
230696,
},
["TEST GJC"] = {
230697,
},
["Shadowmoon Valley 6.x:LWB - The Shimmering Mor - Vignette - The Crystal Blade of Torvath - Area Tri"] = {
230698,
},
["Foundry Raid - Shaman - Zerk - Cosmetic Fire Wave Right - MRN"] = {
230699,
},
["Foundry Raid - Shaman - Zerk - Cosmetic Fire Wave Left - MRN"] = {
230700,
},
["Talador 6.x - Hami - Dash - 03 Area Trigger - Right - MRN"] = {
230701,
},
["Ostrich - Tier 3 - Flap - 01 Area Trigger - MRN"] = {
230702,
},
["Highmaul Raid - DEBUG - Arena Teleport"] = {
230703,
},
["Auchindoun 6.0 - Azzakel - Demon Pool"] = {
230704,
},
["Blackrock Train Depot - Environment - Teleport To Train Trigger - KJD"] = {
230705,
},
["Spires of Arak:(LWB) - Vignette - The Egg of Varasha - Active VFX"] = {
230706,
},
["Shadowmoon Rune Trap - MRN"] = {
230707,
},
["Spires of Arak:(LWB) - Incense VFX"] = {
230708,
},
["6.0 Ashran - Toy - Proxy Bot"] = {
230709,
},
["Overgrown Outpost - Boss 1 - Trash Cosmetics - 0Xb Area Trigger - MRN"] = {
230710,
},
["Highmaul Raid - House Fire"] = {
230711,
},
["Shadowmoon POI - Safe Area - 5-man Zone - MRN"] = {
230712,
},
["Shadowmoon POI - Safe Area - Entry Point - MRN"] = {
230713,
},
["Shadowmoon POI - Safe Area - 3-man Area - MRN"] = {
230714,
},
["Ashran - Graveyard Immunity - Hallowed Ground (Alliance)"] = {
230715,
},
["Legendary 6.0 - Trail of Garona"] = {
230716,
},
["Sparring Arena - Thundering Heartbeats"] = {
230717,
},
["Ashran - Graveyard Immunity - Hallowed Ground (Horde)"] = {
230718,
},
["Everbloom - Big Fire"] = {
230719,
},
["Everbloom - Small Fire"] = {
230720,
},
["The Coliseum - Teleport to Coliseum Floor Battle Not Started"] = {
230721,
},
["Stormheim: (DLA) - Intro - Static Field Trap"] = {
230722,
},
["Isle of Conquest- Graveyard Immunity - Hallowed Ground (Horde)"] = {
230723,
},
["Isle of Conquest - Graveyard Immunity - Hallowed Ground (Alliance)"] = {
230724,
},
["6.2 Hellfire Raid - Gorefiend - Stomach Exit Trigger - MRN"] = {
230725,
},
["Spires of Arak - Lost Veil Anzu - Entrance Area Trigger"] = {
230726,
},
["6.2 Tanaan - Treasure 000 - Shadow Effect - LWB"] = {
230727,
},
["Broken Shore 7.0 - Ashbringer - Dest Avoidance - Fel Fire Area Trigger - GJC"] = {
230728,
},
["Legion Dungeon - Fel Stream Visual"] = {
230729,
},
["Legion Dungeon - Fel Stream Visual 2"] = {
230730,
},
["Legion Dungeon - Portal Visual"] = {
230731,
},
["6.2 Hellfire Raid - Kilrogg Deadeye - Fel Pool"] = {
230732,
},
["7.0 Legion - Fel - Fel Slagblast"] = {
230733,
},
["Foundry Raid - Hanz & Franz - Smoke Visual"] = {
230734,
},
["7.0 Kirin Tor Shore - Protective Dome - CRT"] = {
230735,
},
["Legion Dungeon - Fel Fire Visual"] = {
230736,
},
["7.0 Azsuna - Rift 01 - East Chasm -> West Chasm"] = {
230737,
},
["7.0 Azsuna - Rift 01 - West Chasm -> East Chasm"] = {
230738,
},
["7.0 Legion Invasion - Impassible Shield"] = {
230739,
},
["7.0 Highmountain - Thunder Totem - Teleport top to base"] = {
230740,
},
["7.0 Artifacts - DH - Havoc - Acquisition - Interrogation - Violet Hold Entrance - GJC"] = {
230741,
},
["7.0 Artifacts - DH - Havoc - Acquisition - Interrogation - Violet Hold Exit - GJC"] = {
230742,
},
["Fel Fire Area Trigger"] = {
230743,
},
["7.0 - Azsuna - Demon Invasion - Fel Beam - CRT"] = {
230744,
},
["7.0 Artifacts - Icecrown - Mal'Ganis Movement Aura - LWB"] = {
230745,
},
["7.0 Naga Dungeon - Wrath of Azshara - Tidal Wave - KLH"] = {
230746,
},
["Warden Dungeon - Trash - Boss 4 - Elune's Light - Ambient"] = {
230748,
},
["7.0 Artifacts - Monk - Start Order Formation - Dust Fall VFX"] = {
230749,
},
["7.0 Artifact - Demon Hunter - Varedis - Throw Glaive (2) Area Trigger 2 - CRT"] = {
230750,
},
["7.0 Artifacts - Druid Shrine - Toy - Aviana's Feather - GJC"] = {
230751,
},
["7.0 Artifacts - Hunter - Surv - Mist Damage - JMC"] = {
230752,
},
["Item - Stormheim - Static Field Trap"] = {
230753,
},
["7.0 Professions - Herbalism - Foxflower Scraps"] = {
230754,
},
["7.0 Artifacts - Frost Mage - Ebonchill Power - Frozen Orb Area Trigger"] = {
230755,
},
["Warden Dungeon - Trash - Spiderling - Barbed Web"] = {
230756,
},
["Creature - Holy Word: Sanctuary"] = {
230757,
},
["Legion Invasion - Legion Creep Test"] = {
230758,
},
["7.0 Artifact - Fury Warr - Thick Fog Area Trigger - CRT"] = {
230759,
},
["Valhallas - Teleporter - From Hunting Grounds - MRN"] = {
230760,
},
["Avenger's Shield (Creature, Scalable, Area Trigger Out and Return)"] = {
230761,
},
["7.0 Helheim Dungeon - Cosmetic - Soul Cage Visuals A - KJD"] = {
230762,
},
["7.0 Helheim Dungeon - Cosmetic - Soul Cage Visuals B - KJD"] = {
230763,
},
["Broken Shore Scenario 7.0 - Area Effects X"] = {
230764,
},
["Warden Dungeon - Boss 4 - Walkway"] = {
230765,
},
["Warden Dungeon - Boss 4 - Door Balcony"] = {
230766,
},
["7.0 Artifacts - Hunter - Surv - Boss Damage Mists - JMC"] = {
230767,
},
["7.0 Suramar: (DLA) - Teleporter Puzzle - Drift Charge"] = {
230768,
},
["7.0 Artifacts - Deadwind Harvester (Warlock) - Ariden Knockback Trigger - TSH"] = {
230769,
},
["PvP Talent - Monk - Ride the Wind"] = {
230772,
},
["7.0 Professions - Fishing - Drop Fish"] = {
230773,
},
["Darkbrul Arena - Deep Shadows"] = {
230774,
},
["7.0 Adventure - PvP Towers - Arcane Orb - DWAB"] = {
230775,
},
["Darkbrul Arena Exit"] = {
230776,
},
["Darkbrul Arena Exit (Visual Only)"] = {
230777,
},
["7.0 Highmountain - Adventure (\"Mists Take You\", Mistladen Windfury 00, Area Trigger ) - ZtO"] = {
230778,
},
["Azsuna Finale - Khadgar's Shield - PRK"] = {
230779,
},
["7.0 Artifact - Druid - Rest - Acquisition - Emerald Dream - Choking Fog Area Trigger - GJC"] = {
230780,
},
["7.0 Artifacts - Nexus Vault - Heated Ground Trigger - TSH"] = {
230781,
},
["Suramar Raid - Dooomlord - Treasure Trest Visuals - MRN"] = {
230782,
},
["7.0 Artifacts - Druid - Guardian - Claws of Ursoc Barrier - Active VFX - LWB"] = {
230783,
},
["7.0 Artifacts - Nexus Vault - Arcane Ground Trigger (Narrow) (CSA)"] = {
230784,
},
["7.0 Artifacts - Nexus Vault - Unstable Ground Trigger (CSA)"] = {
230785,
},
["7.0 Artifacts - Rogue - Subtlety - Stage 1 - Center Damage Trigger - GJC"] = {
230786,
},
["7.0 Artifacts - Rogue - Subtlety - Stage 4 - Center Damage Trigger - GJC"] = {
230787,
},
["7.0 Val'Sharah - Temple of Elune - Moonbeam Visual (JAK)"] = {
230788,
},
["7.0 Order Hall - Mage - Ch 3 - Nightborn Vault - Arcane Gate Trap Large - SBV"] = {
230789,
},
["7.0 Artifacts - Monk - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230790,
},
["7.0 Artifact - Holy Paladin - Light Sphere - CRT"] = {
230791,
},
["7.0 - Destiny Unfulfilled - Raid Marker Red  - CRT"] = {
230792,
},
["7.0 - Destiny Unfulfilled - Raid Marker Blue  - CRT"] = {
230793,
},
["7.0 - Destiny Unfulfilled - Raid Marker Purple - CRT"] = {
230794,
},
["Stormheim - Southern Coast - Drake Food - RZN"] = {
230795,
},
["7.0 Highmountain: zto - Skyhorn Strafing Run"] = {
230796,
},
["7.0 Artifacts - Rogue - Assass - Acquisition - Stage All - Crowd Concealment - GJC"] = {
230797,
},
["Stormheim - Gates of Valhallas - Holy Fog (Small)"] = {
230798,
},
["Stormheim - Gates of Valhallas - Holy Fog (Large)"] = {
230799,
},
["7.0 - Destiny Unfulfilled - Raid Marker Orange - CRT"] = {
230800,
},
["7.0 Suramar - Moon Guard - Bubble Visual (JAK)"] = {
230801,
},
["7.0 Azsuna Adventure - Rare Elite Forever Rise - Hippogryph - 03 Area Trigger - Right - KLH"] = {
230802,
},
["7.0 Azsuna Adventure - Rare Elite Forever Rise - Hippogryph - Left - KLH"] = {
230803,
},
["Mage - Frozen Orb <PvP Talent Version>"] = {
230804,
},
["7.0 Artifacts - Priest - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230805,
},
["7.0 Val'sharah: zto - \"Lost Wisp\" - Grouper Trigger"] = {
230806,
},
["7.0 Artifacts - Warrior - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230807,
},
["7.0 Artifacts - Shaman - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230808,
},
["7.0 Artifacts - Warlock - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230809,
},
["7.0 Val'sharah - Fog Beast Spawn Area Trigger (RKS)"] = {
230810,
},
["Mage - Frozen Orb"] = {
230811,
},
["7.0 Artifacts - Deadwind Executioner - Weapon Visual - TSH"] = {
230812,
},
["7.0 Artifacts - Paladin - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230813,
},
["7.0 Artifacts - DH - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230814,
},
["7.0 Nightmare Raid - UnGoro Trash - Nightmare Pool - SAN"] = {
230815,
},
["7.0 Nightmare Raid - Trash - Tainted Bloodpetal Lasher - Spores 1. Area Trigger - SAN"] = {
230816,
},
["7.0 Artifacts - Nexus Vault - Arcane Mage - Aluneth Scroll Area 1 (CSA)"] = {
230817,
},
["7.0 Artifacts - Nexus Vault - Arcane Mage - Aluneth Scroll Area 2 (CSA)"] = {
230818,
},
["7.0 Artifacts - Nexus Vault - Arcane Mage - Aluneth Scroll Area 3 (CSA)"] = {
230819,
},
["7.0 Order Hall - Mage - Ch 3 - Nightborn Vault - Arcane Gate Trap Rune - SBV"] = {
230820,
},
["7.0 Artifacts - DK - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230821,
},
["7.0 Artifacts - Rogue - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230822,
},
["7.0 Artifacts - Mage - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230823,
},
["7.0 Professions - Fishing - Margoss' Retreat - Glow - PRK"] = {
230824,
},
["7.0 Order Hall - Warrior - Ch 3 - Ulduar - Fel Barrier - SBV"] = {
230825,
},
["7.0 Order Hall - Warrior - Ch 3 - Ulduar - Fel Barrier Large - SBV"] = {
230826,
},
["7.0 Suramar - City - Chapter Four - Lightning Cloud Spell Visual (JAK)"] = {
230827,
},
["Suramar Raid - Doomlord - Fel Goop - MRN"] = {
230828,
},
["7.0 Artifacts - Order Hall Portal - Warrior (CSA)"] = {
230829,
},
["7.0 Val'Sharah - Black Rook Rumble - Damage Powerup "] = {
230830,
},
["7.0 Val'Sharah - Black Rook Rumble - Speed Powerup "] = {
230831,
},
["7.0 Val'Sharah - Black Rook Rumble - Defense Powerup "] = {
230832,
},
["7.0 Val'Sharah - Black Rook Rumble - Healing Powerup "] = {
230833,
},
["7.0 Val'Sharah - Black Rook Rumble - Stealth Powerup "] = {
230834,
},
["7.0 Suramar: (DLA) - Arcway Scenario - Thalyssra's Barrier"] = {
230835,
},
["7.0 Artifacts - Druid - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230836,
},
["7.0 Artifacts - Hunter - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230837,
},
["7.0 Order Hall - Mage - Ch 3 - Nightborn Vault - Arcane Gate Trap - SBV"] = {
230838,
},
["Summon Hungering Withered"] = {
230840,
230841,
},
["Round Start"] = {
230842,
},
["Begin Experiment"] = {
230843,
230969,
},
["Brawler's Burly Basilisk"] = {
230844,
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
["Infernal Bonds"] = {
230869,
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
["Fel Soul"] = {
230901,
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
["Drums of the Mountain"] = {
230935,
230936,
230954,
230955,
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
["Summon Imp Servant"] = {
230943,
230944,
},
["Call Servants"] = {
230945,
274255,
274256,
},
["Mana Probe"] = {
230946,
230948,
},
["Probe Ground Effect"] = {
230949,
},
["Concealing Murk"] = {
230950,
230959,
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
230975,
252472,
},
["Xylem Channeling"] = {
230977,
},
["Summon Portal to Cow Level"] = {
230979,
},
["Imp Dummy Aura"] = {
230983,
},
["Imp Counter"] = {
230984,
},
["Dummy Aura: ON A BOAT"] = {
230985,
},
["Get In"] = {
230986,
},
["Arcanist's Manasaber"] = {
230987,
},
["Vicious War Scorpion"] = {
230988,
},
["Credit - Xylem Escapes"] = {
230991,
},
["Shadow Wrap"] = {
230993,
230994,
230995,
230996,
231632,
},
["Leysight Spectacles"] = {
230998,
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
["Arcane Emanations"] = {
231005,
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
["Torn Sack of Pet Supplies"] = {
231015,
},
["Albino Buzzard"] = {
231017,
},
["Freezing Strike"] = {
231029,
},
["Improved Regrowth"] = {
231032,
},
["Lingering Healing"] = {
231040,
},
["Fire  Blast"] = {
231043,
231044,
},
["Spell Chooser"] = {
231045,
},
["Improved Sunfire"] = {
231050,
},
["Improved Prowl"] = {
231052,
405834,
},
["Conjure Elemental"] = {
231053,
231670,
},
["Analyzing Ley Energy"] = {
231062,
},
["Merciless Claws"] = {
231063,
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
["Purple Blossom"] = {
231129,
},
["Tiny Pack"] = {
231142,
300933,
},
["Dirty Spoon"] = {
231143,
},
["Fake Teeth"] = {
231144,
},
["Fel Shield Aura"] = {
231145,
},
["Creature Fel Shield"] = {
231153,
},
["Sky Jump"] = {
231166,
231167,
231168,
231173,
231179,
},
["Arcane Languor"] = {
231174,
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
["Soul Steal Cosmetic"] = {
231206,
},
["Command Withered"] = {
231207,
},
["Arcane Rush"] = {
231208,
231209,
297909,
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
231240,
234437,
},
["Sun Darter Hatchling"] = {
231215,
},
["Cascading Strikes"] = {
231222,
231225,
231233,
231514,
231518,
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
["Rune of Rending"] = {
231251,
},
["Arcane Meteor"] = {
231254,
231258,
231406,
231407,
231408,
},
["Has Minion"] = {
231259,
},
["Hot Sour Goat Milk"] = {
231260,
},
["Fog of War"] = {
231275,
239469,
284312,
286851,
301197,
354076,
},
["Area Trigger Visual - Twilight's Hammer Vertical Portal Persistent"] = {
231276,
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
231316,
},
["Flattering Compulsion"] = {
231315,
231331,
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
["Ultimate Pyroblast"] = {
231324,
},
["Caustic Bile"] = {
231325,
231327,
275156,
275159,
275170,
},
["Retrieve Punch Card"] = {
231326,
},
["Terminal Explosion"] = {
231330,
231332,
231528,
},
["Skyhold"] = {
231335,
},
["Fel Immersion"] = {
231336,
},
["Ride Nightsaber"] = {
231347,
},
["Radiant Smite"] = {
231350,
231355,
},
["Nightwell Discharge"] = {
231352,
231737,
231741,
231742,
233545,
},
["Echo of Radiance"] = {
231357,
},
["Transform Valarjar"] = {
231360,
231451,
},
["Breaking Out: Hidden Kill Credits to Player on Login Area-Assigned Aura"] = {
231371,
},
["Power of the Highlord"] = {
231372,
},
["Summon Memory Cube"] = {
231375,
},
["Sentinel Strike"] = {
231381,
278214,
278215,
424217,
424241,
},
["Rending Gust"] = {
231382,
},
["Divine Retribution"] = {
231383,
406155,
},
["Divine Bolt"] = {
231385,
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
231395,
233025,
381774,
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
231415,
1239922,
1239923,
},
["Corrosive Slicer"] = {
231416,
231417,
231418,
231420,
},
["Small Charm of Inertia"] = {
231422,
1239917,
1239918,
},
["Charm of Strength"] = {
231423,
1239915,
1239916,
},
["Charm of Dexterity"] = {
231424,
1239913,
1239914,
},
["Larry Soul"] = {
231425,
},
["Smoldering Ember Wyrm"] = {
231428,
},
["Flamecrash"] = {
231431,
231441,
231446,
},
["Shadowblade's Murderous Omen"] = {
231434,
240982,
},
["Highlord's Golden Charger"] = {
231435,
241853,
},
["Night Fire"] = {
231436,
},
["Archdruid's Lunarwing Form"] = {
231437,
241857,
243612,
243616,
243619,
243719,
},
["Farseer's Raging Tempest"] = {
231442,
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
231455,
},
["Destroy Spire of Woe"] = {
231457,
},
["Arcano Cleave"] = {
231461,
},
["Hailshower"] = {
231464,
231467,
231469,
231552,
},
["Elisande Teleport"] = {
231470,
},
["Snow Volley"] = {
231487,
},
["Harvester Spawn"] = {
231490,
},
["Spire of Woe - Damage Effect"] = {
231492,
231517,
},
["Class Hall - Brawlers - Fight 01 - Overmax Reward Credit"] = {
231494,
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
231502,
1239909,
1239911,
},
["Stalwart's Grand Charm"] = {
231503,
1239903,
1239905,
},
["Town Portal"] = {
231504,
231505,
350944,
471236,
1277185,
},
["Death Knight Beam"] = {
231506,
},
["Placing Bomb"] = {
231508,
},
["Charm of Venom"] = {
231510,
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
["Shadowblade's Lethal Omen"] = {
231523,
},
["Shadowblade's Baneful Omen"] = {
231524,
},
["Shadowblade's Crimson Omen"] = {
231525,
},
["Purple Dunkball"] = {
231529,
},
["Rune of Torture"] = {
231531,
},
["Shocking Bolt"] = {
231532,
},
["Disrupt Rune"] = {
231534,
},
["Chastising Strike"] = {
231535,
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
1242834,
},
["Mending Light"] = {
231542,
},
["Improved Exhilaration"] = {
231546,
},
["Divine Blade"] = {
231547,
251605,
},
["Improved Harpoon"] = {
231550,
},
["Long Range Trigger"] = {
231557,
},
["Break Focus"] = {
231559,
231563,
231920,
243820,
243821,
243822,
},
["Helyatosis"] = {
231561,
235130,
},
["Arcing Cleave"] = {
231564,
},
["Progress Update"] = {
231566,
},
["Kro'nak Appears"] = {
231569,
},
["Drake's Breath"] = {
231570,
231571,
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
["Highlord's Vengeful Charger"] = {
231587,
},
["Highlord's Vigilant Charger"] = {
231588,
},
["Highlord's Valorous Charger"] = {
231589,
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
["Improved Vivify"] = {
231602,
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
["Chest Armor Bonus"] = {
231626,
},
["Horn of the Frostwyrm"] = {
231628,
231629,
363344,
},
["Drop the Bass! Wave"] = {
231631,
},
["Essence Font"] = {
231633,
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
295816,
295826,
295827,
1244409,
1244418,
},
["Ensemble: Vestment of the Chosen Dead"] = {
231638,
231671,
231672,
231673,
},
["Create Manifesto"] = {
231641,
},
["Tower of Radiance"] = {
231642,
},
["Drop the Bass! Trigger"] = {
231643,
},
["Simulate Life"] = {
231649,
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
["Radiant Onslaught"] = {
231667,
},
["Ensemble: Garb of the Chosen Dead"] = {
231674,
231675,
231676,
231677,
1218722,
1218723,
1218724,
1218725,
},
["Ensemble: Chains of the Chosen Dead"] = {
231678,
231679,
231680,
231681,
1218726,
1218727,
1218728,
1218729,
},
["Ensemble: Funerary Plate of the Chosen Dead"] = {
231683,
231684,
231685,
231686,
1218730,
1218731,
1218732,
1218733,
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
["Searing Slice"] = {
231708,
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
231735,
240013,
240014,
240019,
304254,
334884,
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
["Portal: The Broken Shore"] = {
231757,
},
["Remind Player"] = {
231758,
},
["Ready For Broken Shore"] = {
231760,
},
["Dispel Runes"] = {
231761,
},
["Portal: The Broken Shore (Teleport)"] = {
231762,
},
["Portal Effect: The Broken Shore"] = {
231763,
},
["Precision Sensors"] = {
231764,
},
["Drenching Waters"] = {
231768,
},
["Infernal Shield"] = {
231769,
},
["Scathing Bite"] = {
231772,
231774,
},
["Blackfeather Messenger Kill Credit"] = {
231776,
},
["Demonic Rage"] = {
231778,
240934,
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
["Crown Co. \"Kure-Everything\" Tonic"] = {
231784,
},
["Dunk Shot"] = {
231789,
},
["Improved Conflagrate"] = {
231793,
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
231832,
281178,
},
["Place Arcane Bomb"] = {
231839,
231840,
},
["Art of War"] = {
231843,
267344,
317912,
406064,
406086,
1299636,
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
1286946,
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
["Bleak Eruption"] = {
231862,
231863,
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
231884,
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
["Dry Mouth"] = {
231901,
242395,
},
["Mood Swings"] = {
231903,
231905,
},
["Tend Wounds"] = {
231904,
239950,
},
["Meatball Swipe"] = {
231908,
},
["Cancel Elements of Fire Application"] = {
231909,
},
["Prismatic Shock"] = {
231914,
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
["Mana Spark"] = {
231939,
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
["Fluctuating Arc Capacitor"] = {
231943,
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
["Chest of the Foreseen"] = {
231953,
},
["Gloves of the Foreseen"] = {
231954,
},
["Helm of the Foreseen"] = {
231955,
},
["Leggings of the Foreseen"] = {
231956,
},
["Shoulders of the Foreseen"] = {
231957,
},
["Cloak of the Foreseen"] = {
231958,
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
["Class Hall - Brawlers - Fight 02 - Overmax Reward Credit"] = {
231979,
},
["Time Acceleration"] = {
231980,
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
["Class Hall - Brawlers - Fight 03 - Overmax Reward Credit"] = {
231991,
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
232275,
},
["Trusted Steed"] = {
231997,
},
["Jagged Abrasion"] = {
231998,
},
["Class Hall - Brawlers - Fight 04 - Overmax Reward Credit"] = {
232002,
},
["Cancel Design Life"] = {
232005,
},
["Class Hall - Brawlers - Intro - Reward Credit"] = {
232010,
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
241048,
241062,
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
["Heroic Resolve"] = {
232043,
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
["Arcanic Eruption"] = {
232080,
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
["Give Fruit"] = {
232112,
},
["Scorching Strikes"] = {
232114,
335487,
},
["Firelands Portal"] = {
232115,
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
["Frosty Discharge"] = {
232174,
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
["Summon Small Time Elementals"] = {
232193,
232194,
},
["Strange Ball of Energy"] = {
232195,
},
["Fel Powder"] = {
232196,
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
["Demonic Slice"] = {
232212,
},
["Worthy"] = {
232214,
355794,
356415,
},
["Soul Beam Trap"] = {
232218,
},
["Fel Strikes"] = {
232220,
232223,
},
["Fel  Strikes"] = {
232221,
},
["Boil Over"] = {
232225,
},
["Refrigerate"] = {
232226,
},
["Close Unstable Rift"] = {
232228,
},
["Spirit Rend"] = {
232231,
232236,
232237,
1259255,
1273097,
1297110,
},
["On High Alert"] = {
232234,
1224465,
},
["Burying"] = {
232238,
275166,
463196,
},
["Dominate Soul"] = {
232246,
},
["Twelve-String Guitar"] = {
232247,
232592,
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
["Fel Magic Attack"] = {
232259,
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
["Fel Tainted Blood"] = {
232272,
},
["Motorized Gear Clockwise"] = {
232276,
},
["Gear Counter-Clockwise"] = {
232280,
},
["Teleport to Elisande"] = {
232281,
232284,
},
["Gear Clockwise"] = {
232283,
},
["Dino Daze"] = {
232285,
},
["Teleport to Chambers"] = {
232286,
232287,
},
["Teleport to Gul'dan"] = {
232291,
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
["Fel Flame Blast"] = {
232315,
},
["Fel Flame Spit"] = {
232316,
232317,
232318,
232319,
232320,
},
["Binding Diabolic Tome"] = {
232323,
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
["Ancient Flare"] = {
232332,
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
232396,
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
["Scott's Fireball"] = {
232356,
},
["Magma Fist"] = {
232360,
298969,
298971,
338331,
372311,
372372,
393520,
393528,
},
["Scott's Fire Nova"] = {
232372,
},
["Stinging Winds"] = {
232373,
},
["Dark Reflection"] = {
232374,
232386,
232388,
232390,
324094,
},
["Glacial Wave"] = {
232376,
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
["Dark Reflection Cosmetic"] = {
232389,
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
["Primal Flamesaber"] = {
232405,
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
232450,
232452,
},
["Sound the Mrgrglhjorn"] = {
232454,
},
["Leave Seamless Instance"] = {
232456,
},
["Teleport: The Nighthold"] = {
232457,
232539,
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
["Dark Hatred"] = {
232488,
},
["Camera 02 Aura - North Road"] = {
232489,
},
["Switch Camera"] = {
232490,
232524,
},
["Time Ripple"] = {
232491,
},
["Brian's LFG Dungeon Teleport"] = {
232492,
},
["Flame Absorption"] = {
232498,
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
["Abyss Worm"] = {
232519,
},
["Get Player Unit"] = {
232522,
233508,
234363,
},
["Vicious War Turtle"] = {
232523,
232525,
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
232569,
233295,
236880,
236885,
236955,
355495,
355496,
1253538,
1253539,
1253540,
1253541,
1253542,
1253543,
1253544,
1253908,
},
["Rain of Embers"] = {
232574,
232634,
236921,
236929,
236934,
},
["Door Lock"] = {
232575,
},
["Healing Flume Totem Channel Visual"] = {
232576,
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
["Soul Prism of the Illidari"] = {
232607,
},
["Illidan Spawn Visual Helheim"] = {
232611,
},
["Wooden Pepe Bobber"] = {
232613,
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
["Rodent of Usual Size"] = {
232648,
},
["Soulshard Stun"] = {
232651,
232655,
},
["Phenomenal Power"] = {
232656,
267179,
280351,
361364,
},
["Teleport: The Fel Hammer"] = {
232657,
},
["Paranoid"] = {
232658,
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
232702,
232703,
},
["Teleport to Catacombs"] = {
232704,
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
232722,
232723,
232732,
234547,
234548,
234809,
234821,
},
["Bilebloat"] = {
232726,
},
["Pit of Saron Death Gate"] = {
232727,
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
234621,
244561,
247116,
247117,
247120,
287509,
},
["Beckon Sarukel"] = {
232746,
},
["Hydra Acid"] = {
232754,
234332,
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
["Fel Diseased"] = {
232812,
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
["Wrathful Strike"] = {
232858,
},
["Fury of the Heavens"] = {
232859,
232860,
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
232867,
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
232880,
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
["Teleport: Trial of Valor"] = {
232892,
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
1297693,
1297694,
1297695,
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
232905,
232913,
232916,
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
["D'Bynn"] = {
232980,
233541,
236560,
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
233004,
241990,
242012,
251414,
251418,
252013,
253611,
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
["Pinky Out"] = {
233027,
},
["Corpse Containment"] = {
233029,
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
233062,
233078,
},
["Fel-loc Hunter Flying"] = {
233063,
},
["Champion's Salute"] = {
233069,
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
234814,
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
233139,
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
["Seed of Darkness"] = {
233164,
233248,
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
["Demonic Upheaval"] = {
233196,
233201,
233205,
233963,
236370,
243152,
243161,
243164,
243165,
243168,
},
["Shadow Fade"] = {
233206,
234705,
239428,
239429,
239454,
},
["Summon Sigryn"] = {
233207,
233208,
240397,
240503,
},
["Felshard Meteors"] = {
233213,
235855,
247925,
},
["Felshard Meteor"] = {
233214,
233216,
235853,
235854,
247924,
247926,
1247011,
1270409,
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
233226,
233227,
236110,
236111,
},
["Scorching Swipe"] = {
233228,
},
["Assassin's Net"] = {
233230,
},
["Leyscale Koi"] = {
233232,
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
["Embrace of the Eclipse"] = {
233263,
233264,
},
["Aviana's Grace"] = {
233265,
},
["Rain of Brimstone"] = {
233266,
233285,
238587,
238588,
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
233281,
233289,
233290,
235943,
1265804,
},
["Screen Effect - Red"] = {
233271,
},
["Glyph of Twilight Bloom"] = {
233275,
233278,
},
["Screen Effect - B&W"] = {
233276,
},
["Twilight Bloom"] = {
233277,
},
["Shattering Nova"] = {
233283,
304228,
304229,
304230,
},
["Umbra Detonation"] = {
233284,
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
1262240,
1262244,
1262246,
1262248,
1263546,
1264465,
1264496,
1264499,
1264512,
},
["Lame Grooves"] = {
233307,
233308,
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
["Damp Pet Supplies"] = {
233325,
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
["Everliving Spore"] = {
233331,
},
["Cavern Moccasin"] = {
233333,
},
["Young Venomfang"] = {
233335,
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
["Leywoven Flying Carpet"] = {
233364,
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
["Felbrew"] = {
233384,
},
["Fel Brew"] = {
233385,
243641,
},
["Strange Army"] = {
233386,
233387,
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
233405,
233407,
251322,
251323,
465606,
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
233520,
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
["Apply Counteragent"] = {
233438,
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
["Fel Corruptor's Bane"] = {
233474,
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
["Return  Power"] = {
233492,
},
["Kill Credit: Kneel to Maximillian"] = {
233493,
},
["Unstable Affliction - Contagion"] = {
233494,
285149,
},
["Mists Timewalking Marker"] = {
233495,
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
["Crashing Embers"] = {
233515,
233516,
233519,
},
["Storm Brew Breath"] = {
233521,
},
["Teleport In Visual"] = {
233522,
255534,
},
["Paracord"] = {
233525,
},
["Drenching Slough"] = {
233526,
233530,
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
["Corrupted Matrix"] = {
233556,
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
["Incite Panic"] = {
233568,
233569,
233570,
237178,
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
["Ensemble: Dreadful Gladiator's Chain Armor"] = {
233578,
},
["Ensemble: Dreadful Gladiator's Dragonhide Armor"] = {
233580,
},
["Entrenched in Flame"] = {
233581,
233582,
},
["Quest Update"] = {
233587,
239329,
},
["Ensemble: Dreadful Gladiator's Dreadplate Set"] = {
233588,
},
["Felblaze Detonation"] = {
233593,
},
["Red Dragon Head Costume"] = {
233594,
},
["Red Dragon Body Costume"] = {
233598,
},
["Red Dragon Tail Costume"] = {
233599,
},
["Incite Panic Immunity"] = {
233600,
},
["Fel Power Infusion"] = {
233601,
},
["Ensemble: Dreadful Gladiator's Felweave Armor"] = {
233602,
},
["Ensemble: Dreadful Gladiator's Ironskin Armor"] = {
233603,
},
["Ensemble: Dreadful Gladiator's Leather Armor"] = {
233604,
},
["Ensemble: Dreadful Gladiator's Plate Set"] = {
233605,
},
["Ensemble: Dreadful Gladiator's Ringmail Armor"] = {
233606,
},
["Ensemble: Dreadful Gladiator's Satin Armor"] = {
233607,
},
["Ensemble: Dreadful Gladiator's Scaled Set"] = {
233608,
},
["Ensemble: Dreadful Gladiator's Silk Armor"] = {
233609,
},
["Ensemble: Grievous Gladiator's Chain Armor"] = {
233610,
233611,
},
["Ensemble: Grievous Gladiator's Dragonhide Armor"] = {
233612,
233651,
},
["Ensemble: Grievous Gladiator's Dreadplate Set"] = {
233613,
233653,
},
["Ensemble: Grievous Gladiator's Felweave Armor"] = {
233615,
233654,
},
["Item Visual - Katoom's Mask"] = {
233616,
},
["Ensemble: Grievous Gladiator's Ironskin Armor"] = {
233617,
233655,
},
["Ensemble: Grievous Gladiator's Leather Armor"] = {
233618,
233656,
},
["Souls For The Soulstone: Soulstone Ping"] = {
233619,
},
["Souls For The Soulstone: Soul Missile"] = {
233622,
},
["Ensemble: Grievous Gladiator's Plate Set"] = {
233624,
233657,
},
["Ensemble: Grievous Gladiator's Ringmail Armor"] = {
233625,
233658,
},
["Tess is Near"] = {
233627,
},
["Ensemble: Grievous Gladiator's Satin Armor"] = {
233628,
233659,
},
["Ensemble: Grievous Gladiator's Scaled Set"] = {
233630,
233660,
},
["Ensemble: Grievous Gladiator's Silk Armor"] = {
233632,
233662,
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
["Felborne Renewal"] = {
233645,
},
["Credit - Torvald Found"] = {
233646,
},
["Dibbler"] = {
233647,
},
["Felborne Rage"] = {
233648,
},
["Naxxy"] = {
233649,
},
["Hearthy"] = {
233650,
},
["Cosmetic - Fel Ball Channeling"] = {
233661,
},
["Frigid Barrier"] = {
233667,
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
["Enhanced Living Bomb"] = {
233727,
233728,
233742,
233787,
233788,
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
["Glacial Bolt"] = {
233760,
259324,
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
233777,
233778,
240517,
240819,
240823,
243117,
245376,
245377,
252502,
252503,
},
["Conversation - Bloodtotem Shout"] = {
233779,
},
["Pyromantic Channelling"] = {
233780,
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
["Trashy"] = {
233805,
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
["TEST DNT"] = {
233811,
},
["Fel Jump"] = {
233812,
},
["Trashy Cosmetic"] = {
233813,
233815,
233819,
},
["Horde War Effort Credit"] = {
233814,
},
["Leyline"] = {
233817,
},
["_JKL - Transform suppression test"] = {
233818,
},
["Corrosive Fel Ooze"] = {
233820,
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
["Virulent Infection"] = {
233850,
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
233856,
234755,
241008,
316970,
316971,
316972,
319349,
319350,
319351,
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
233862,
233863,
233871,
233880,
237677,
},
["Dispatching"] = {
233864,
},
["Coilskar Brute - Build Troop"] = {
233865,
},
["Jump to Eyir's Vault"] = {
233866,
233867,
},
["[DNT] Kill Credit - Dual Boss Scenario Complete"] = {
233870,
},
["Grimtotem Warrior - Build Troop"] = {
233875,
},
["Conversation - End RP"] = {
233876,
},
["Binding Beam"] = {
233877,
233878,
240628,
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
["Lucky Rabbits Foot"] = {
233893,
},
["Suffocating Dark"] = {
233894,
233895,
233901,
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
["Infernal Detonation"] = {
233900,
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
233962,
310649,
},
["Summon Honor Guard"] = {
233968,
},
["Kam Xi'raff"] = {
233978,
233997,
281457,
},
["Jump to Marshlands"] = {
233982,
233985,
233988,
},
["Echoing Anguish"] = {
233983,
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
["Fel Expulsion"] = {
234003,
234005,
251326,
},
["Resonating Energy - Cosmetic Aura 01"] = {
234004,
},
["Touch of Sargeras"] = {
234008,
234009,
234012,
234013,
239057,
239058,
239204,
239205,
239206,
239207,
239287,
240827,
240834,
240840,
243280,
243281,
},
["Resonating Energy - Cosmetic Aura 02"] = {
234010,
},
["Tormenting Burst"] = {
234015,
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
["Throw Abyssal Crest"] = {
234024,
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
["Shadow of Mephistroth Cosmetic"] = {
234034,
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
["Remnant of Corruption"] = {
234041,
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
234059,
234062,
239482,
275144,
275147,
275148,
347461,
347462,
},
["Ally of Odyn"] = {
234070,
},
["Rupture Realities"] = {
234074,
234085,
234090,
235413,
235471,
235572,
236419,
239132,
239152,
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
234106,
234108,
},
["Shame"] = {
234109,
282115,
},
["Swelter"] = {
234110,
234111,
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
["Splashy Cleave"] = {
234129,
},
["Travel to Stratholme"] = {
234130,
},
["Run Home"] = {
234132,
},
["Fel Carving"] = {
234133,
234135,
238310,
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
["Tech Art Test"] = {
234162,
},
["Stomp Slime"] = {
234163,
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
["Intro Start"] = {
234181,
},
["Twilight Cultist Robe"] = {
234182,
},
["Azsuna 01 - Update"] = {
234183,
},
["Twilight Cultist Cowl"] = {
234184,
},
["Twilight Cultist Mantle"] = {
234185,
},
["Rally of the Valarjar"] = {
234187,
},
["Out of the Pool"] = {
234190,
},
["Reprieve"] = {
234193,
355459,
},
["Frosty Spittle"] = {
234194,
271858,
275973,
277826,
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
234264,
242217,
242219,
401399,
403782,
},
["Follower: Almai"] = {
234265,
},
["Cyclone Storm"] = {
234266,
234271,
234272,
},
["Hungering Flame"] = {
234269,
234284,
234285,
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
235213,
235214,
240218,
241315,
1230304,
1258661,
1266837,
},
["Dark Vision"] = {
234288,
},
["Flesh to Dust"] = {
234290,
},
["Soul Razor"] = {
234292,
234293,
236010,
338088,
},
["Armageddon Rain"] = {
234295,
234309,
234310,
240832,
},
["Ping Warlock"] = {
234296,
},
["Fist of Justice"] = {
234299,
},
["Temporal Flux"] = {
234302,
},
["Energy Jolt"] = {
234303,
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
["Call \"Precious\""] = {
234314,
234315,
},
["Summon Guardian - Vindicator Dran'aan"] = {
234321,
},
["Vindicator Dran'aan"] = {
234322,
},
["Scenario Complete"] = {
234324,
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
["Consumptive Bite"] = {
234385,
},
["Recover"] = {
234399,
378146,
413961,
},
["Cosmetic - Earth Beam"] = {
234403,
},
["Stone to Dust"] = {
234404,
},
["Holy Fissure"] = {
234408,
},
["Dark Bomb"] = {
234409,
234411,
},
["Open Legion Cage"] = {
234410,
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
234417,
234418,
236674,
240396,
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
["Aura of Decay"] = {
234421,
234422,
241743,
363569,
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
234449,
1261691,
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
["Psytalons"] = {
234461,
},
["Velen Visual"] = {
234462,
},
["Fel Resonation"] = {
234464,
234476,
241654,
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
["Commendation of The Klaxxi"] = {
234502,
},
["Commendation of the Shado-Pan"] = {
234503,
},
["Commendation of the Golden Lotus"] = {
234504,
},
["Commendation of The August Celestials"] = {
234505,
},
["Commendation of the Sunreaver Onslaught"] = {
234506,
},
["Commendation of the Kirin Tor Offensive"] = {
234507,
},
["Commendation of The Tillers"] = {
234509,
},
["Commendation of the Order of the Cloud Serpent"] = {
234510,
},
["Commendation of the Dominance Offensive"] = {
234511,
},
["Commendation of Operation: Shieldwall"] = {
234512,
},
["Commendation of the Shado-Pan Assault"] = {
234513,
},
["Commendation of The Anglers"] = {
234514,
},
["Commendation of Emperor Shaohao"] = {
234515,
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
["Choose Order Hall"] = {
234552,
},
["Choice: Mage"] = {
234553,
},
["Cancel: Summon Felbat (To Tomb of Sargeras)"] = {
234554,
},
["Infinite Hatchling"] = {
234555,
},
["Paradox Spirit"] = {
234556,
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
["Gathering Heat"] = {
234573,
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
["Earth Shock (Test: Small)"] = {
234581,
},
["Earth Shock (Test: Medium)"] = {
234582,
},
["Earth Shock (Test: Large)"] = {
234583,
},
["Earth Shock (Test: Finisher)"] = {
234584,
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
234634,
234635,
234636,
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
["The Broken Shore (Teleport)"] = {
234642,
235553,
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
244908,
},
["Shipwrighting"] = {
234647,
},
["Mogu Crypt Teleport"] = {
234649,
250613,
},
["Saruan's Resolve"] = {
234653,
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
["Dread Beam"] = {
234660,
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
234674,
234675,
},
["Cancel/Complete Scene - Artifact Trait Unlock"] = {
234684,
},
["Follower: Eitrigg/Darius"] = {
234688,
},
["Shadow Rupture"] = {
234694,
322564,
322566,
322571,
424493,
431299,
},
["Val'sharah Assault - Conversation"] = {
234697,
},
["Play Scene - Maximillian Artifact Unlock"] = {
234706,
},
["Rammal's Ulterior Motive"] = {
234710,
234711,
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
["Ensemble: Prideful Gladiator's Chain Armor"] = {
234729,
234753,
},
["Make a Racket"] = {
234730,
},
["Celebratory Depth Charge"] = {
234731,
},
["Ensemble: Prideful Gladiator's Dragonhide Armor"] = {
234732,
234754,
},
["Ensemble: Prideful Gladiator's Dreadplate Set"] = {
234733,
234757,
},
["Borrowed Vanishing Powder"] = {
234734,
234778,
234779,
},
["Ensemble: Prideful Gladiator's Felweave Armor"] = {
234735,
234759,
},
["Stealthy-kinda"] = {
234736,
},
["Ritual Effects Aura"] = {
234737,
},
["Ensemble: Prideful Gladiator's Ironskin Armor"] = {
234738,
234760,
},
["Ensemble: Prideful Gladiator's Leather Armor"] = {
234739,
234766,
},
["Flying Disc"] = {
234740,
238602,
},
["Portal: Crimson Thicket (Teleport)"] = {
234742,
},
["Portal Effect: Crimson Thicket"] = {
234743,
},
["Portal: Crimson Thicket"] = {
234744,
},
["Rakeeshi Flying Disc"] = {
234745,
},
["Ensemble: Prideful Gladiator's Plate Set"] = {
234748,
234767,
},
["Ensemble: Prideful Gladiator's Ringmail Armor"] = {
234749,
234768,
},
["Ensemble: Prideful Gladiator's Satin Armor"] = {
234750,
234769,
},
["Ensemble: Prideful Gladiator's Scaled Set"] = {
234751,
234770,
},
["Ensemble: Prideful Gladiator's Silk Armor"] = {
234752,
234771,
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
417962,
1251017,
1251416,
1288903,
},
["Dino Mojo"] = {
234781,
},
["Holy Ritual - Cosmetic (Short Cast)"] = {
234782,
},
["Little Flame Breath"] = {
234785,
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
234817,
234819,
234824,
234830,
},
["Raging Embers"] = {
234825,
234826,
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
["Maraad's Dying Breath"] = {
234848,
234862,
340458,
340459,
388018,
388019,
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
347062,
},
["Bane of Shadows"] = {
234877,
236615,
},
["Ensemble: Tyrannical Gladiator's Chain Armor"] = {
234883,
234924,
},
["Ensemble: Tyrannical Gladiator's Dragonhide Armor"] = {
234887,
234925,
},
["Summon Inquisitor"] = {
234888,
},
["Wrath of the Creators"] = {
234891,
234896,
234917,
235014,
236432,
236433,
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
["Ensemble: Tyrannical Gladiator's Dreadplate Set"] = {
234907,
234926,
},
["Ensemble: Tyrannical Gladiator's Felweave Armor"] = {
234909,
234927,
},
["Ensemble: Tyrannical Gladiator's Satin Armor"] = {
234910,
234934,
},
["Ensemble: Tyrannical Gladiator's Ironskin Armor"] = {
234911,
234928,
},
["Ensemble: Tyrannical Gladiator's Leather Armor"] = {
234912,
234930,
},
["Darius Crowley"] = {
234913,
234914,
234915,
234916,
},
["Ensemble: Tyrannical Gladiator's Plate Set"] = {
234918,
234932,
},
["Ensemble: Tyrannical Gladiator's Ringmail Armor"] = {
234919,
234933,
},
["Ensemble: Tyrannical Gladiator's Scaled Set"] = {
234921,
234935,
},
["Ensemble: Tyrannical Gladiator's Silk Armor"] = {
234923,
234936,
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
["Ensemble: Malevolent Gladiator's Silk Armor"] = {
234940,
},
["Waiting for Balloon"] = {
234941,
},
["Ensemble: Malevolent Gladiator's Scaled Set"] = {
234942,
},
["Ensemble: Malevolent Gladiator's Plate Set"] = {
234943,
},
["Balloon: Find Players"] = {
234944,
},
["Ensemble: Malevolent Gladiator's Ironskin Armor"] = {
234945,
},
["Ride Balloon"] = {
234947,
},
["Ensemble: Malevolent Gladiator's Leather Armor"] = {
234948,
},
["Ensemble: Malevolent Gladiator's Dragonhide Armor"] = {
234949,
},
["Ensemble: Malevolent Gladiator's Satin Armor"] = {
234950,
},
["Ensemble: Malevolent Gladiator's Felweave Armor"] = {
234951,
},
["Ensemble: Malevolent Gladiator's Ringmail Armor"] = {
234952,
},
["Ensemble: Malevolent Gladiator's Dreadplate Set"] = {
234953,
},
["Ensemble: Malevolent Gladiator's Chain Armor"] = {
234954,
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
["Fel Disintegration"] = {
234959,
},
["Boorish Behavior"] = {
234965,
},
["Wand of Dispelling"] = {
234966,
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
["Lunar Suffusion"] = {
234995,
},
["Umbra Suffusion"] = {
234996,
},
["Launch Broken Shore Intro"] = {
234997,
240476,
243588,
},
["Astral Purge"] = {
234998,
},
["Corporeal Ghost"] = {
234999,
},
["Iron Protection"] = {
235003,
235006,
},
["Enhanced Enslave Demon"] = {
235004,
235010,
},
["Skeleton Boss Summon"] = {
235005,
},
["Price of Progress"] = {
235011,
235012,
1233429,
},
["Skeleton Boss Summon - 02"] = {
235013,
},
["Melon-choly"] = {
235015,
235016,
},
["Fermenting Furuncle"] = {
235017,
235018,
},
["Master Assassin's Initiative"] = {
235022,
235027,
},
["Titanic Bulwark"] = {
235028,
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
["Intro Flight"] = {
235032,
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
["X'oni's Caress"] = {
235039,
235040,
},
["Pack Tactics"] = {
235043,
260224,
321014,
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
235053,
235054,
337291,
393039,
},
["Rupturing Singularity"] = {
235058,
235059,
312724,
1226649,
1226710,
},
["Taxi"] = {
235063,
235102,
236301,
337456,
350813,
384289,
384300,
384307,
384308,
384309,
397463,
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
["Skorn"] = {
235097,
},
["Summon Balloon: Stormheim"] = {
235098,
},
["Cosmetic Spawn - Shadow Portal In"] = {
235104,
281474,
},
["Summon Aberration"] = {
235108,
},
["Nether Horrors"] = {
235110,
},
["Smoldering Infernal"] = {
235112,
},
["Spiritual Barrier"] = {
235113,
235620,
235732,
235734,
},
["Portal: The Dalaran Spire (Teleport)"] = {
235116,
},
["Portal Effect: The Dalaran Spire"] = {
235118,
},
["Erupting Dreadflame"] = {
235120,
},
["Empowered Shield"] = {
235121,
},
["Legion Assault"] = {
235122,
},
["Portal: Dalaran Spire"] = {
235124,
236231,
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
["Arsenal: Malevolent Gladiator's Weapons"] = {
235129,
},
["Summon Balloon: Azsuna"] = {
235131,
},
["Teleport: Faronaar"] = {
235132,
},
["Arsenal: Tyrannical Gladiator's Weapons"] = {
235134,
235135,
},
["Summon Balloon: Crystalsong Forest"] = {
235136,
},
["Arsenal: Prideful Gladiator's Weapons"] = {
235137,
235141,
},
["Agatha's Vengeance"] = {
235140,
},
["Arsenal: Grievous Gladiator's Weapons"] = {
235142,
235144,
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
235156,
235157,
},
["Summon Balloon: Nagrand"] = {
235158,
},
["Fel Crystal Fragment"] = {
235168,
},
["Archimonde's Hatred Reborn"] = {
235169,
235188,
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
235200,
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
["Agatha's Rage"] = {
235212,
},
["Geist Summon Missile"] = {
235217,
},
["Cold Snap"] = {
235219,
269771,
321699,
358894,
358897,
358898,
358899,
},
["Event - Spawn Imp Mother"] = {
235225,
},
["Arming Dalaran Trigger"] = {
235226,
},
["Ice Time"] = {
235227,
},
["Illusion Broken"] = {
235229,
},
["Fel Squall"] = {
235230,
235236,
235237,
},
["Direct Damage"] = {
235231,
},
["Raemien Vanish"] = {
235234,
},
["Shadow Stab"] = {
235241,
235242,
},
["Follower: Aelthalyste"] = {
235243,
},
["Plague  Bolt"] = {
235255,
},
["Sporeggium"] = {
235258,
},
["Fel Lava Blast"] = {
235259,
235261,
},
["Pungent Truffle"] = {
235260,
235264,
1232260,
},
["Fungal Lifestalk"] = {
235265,
},
["Mass Instability"] = {
235267,
243243,
243266,
},
["Lunar Ghost"] = {
235268,
},
["Rimecap"] = {
235269,
},
["Lunar Ghost (Cat)"] = {
235270,
},
["Remnant of Hope"] = {
235272,
235293,
235295,
235301,
241604,
243560,
248739,
},
["Gravity Spiral"] = {
235273,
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
["Sack of Healing Spores"] = {
235292,
},
["Shadow Dome"] = {
235294,
},
["Unending Torment"] = {
235296,
235298,
},
["Glacial Insulation"] = {
235297,
},
["Anvil & Stave"] = {
235299,
235300,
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
["The Legion's Prisoner"] = {
235305,
247174,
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
["Blazing Barrier"] = {
235313,
235314,
255714,
255715,
295238,
295239,
414662,
1265927,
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
235769,
235770,
278459,
278460,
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
364255,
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
235423,
},
["Servant Quarters Soul Fragment"] = {
235421,
},
["Opera Hall Soul Fragment"] = {
235422,
},
["Felrage Gaze"] = {
235425,
235561,
235562,
235566,
},
["Rising Dragon"] = {
235426,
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
235446,
235447,
235456,
235457,
235525,
237563,
239130,
239214,
240020,
243982,
336868,
337001,
337008,
337010,
337012,
352472,
352493,
367528,
},
["Prismatic Barrier"] = {
235450,
414663,
1239672,
1240881,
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
235472,
241382,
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
["Spirit of the Darkness Flame"] = {
235524,
235543,
235551,
337541,
337542,
337543,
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
235528,
315793,
315808,
315858,
316451,
372719,
384999,
408183,
},
["Empowered Spark"] = {
235529,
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
["Creator's Grace"] = {
235534,
},
["Hunter in the Hub"] = {
235535,
},
["Rogue in the Hub"] = {
235537,
},
["Demon's Vigor"] = {
235538,
1250230,
},
["Flight Escape Fade"] = {
235539,
},
["Flight Escape"] = {
235540,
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
["Death March"] = {
235556,
},
["Teleport to Healer Scenario [DNT]"] = {
235557,
},
["Skullflower's Haemostasis"] = {
235558,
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
235569,
241624,
241635,
},
["Ride Brute"] = {
235570,
},
["Hammer of Obliteration"] = {
235573,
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
["Grasp from Beyond"] = {
235578,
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
["Fade Complete"] = {
235591,
},
["Chilled Heart"] = {
235592,
299819,
299848,
342905,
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
["Consort's Cold Core"] = {
235605,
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
235627,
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
["Felrage Flame"] = {
235663,
},
["Lipophilic Alkaloid"] = {
235666,
},
["Exploding Rabbit!"] = {
235669,
235683,
235792,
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
235677,
269872,
269880,
269893,
1291881,
1291883,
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
235689,
235790,
},
["MKII Gyroscopic Stabilizer"] = {
235691,
},
["Mark of the Master"] = {
235695,
235699,
235703,
},
["Mark of the Versatile"] = {
235696,
235700,
235704,
},
["Mark of the Quick"] = {
235697,
235701,
235705,
},
["Mark of the Deadly"] = {
235698,
235702,
235706,
},
["Charged Card"] = {
235709,
},
["Artifact Strike"] = {
235710,
},
["Chrono Shift"] = {
235711,
236298,
236299,
},
["Gyroscopic Stabilization"] = {
235712,
},
["Shelter of Rin"] = {
235719,
235750,
281301,
},
["Ruins Archeologist"] = {
235720,
},
["The Mantle of Command"] = {
235721,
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
235731,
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
235741,
},
["Complete Bombing Scene 2"] = {
235743,
},
["Complete Bombing Scene"] = {
235744,
},
["Shock Lightning"] = {
235745,
},
["Timber Smash"] = {
235751,
},
["Tailored Skullblasters"] = {
235753,
},
["Rugged Skullblasters"] = {
235754,
},
["Chain Skullblasters"] = {
235755,
},
["Heavy Skullblasters"] = {
235756,
},
["Sturdy Love Fool"] = {
235759,
},
["Rune Reset Tracker"] = {
235760,
},
["Summon Command Center"] = {
235763,
},
["Darkspore Mana Ray"] = {
235764,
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
["Rechargeable Reaves Battery"] = {
235775,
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
252154,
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
235794,
235795,
},
["Twilight Totem"] = {
235814,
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
["Twilight Surge"] = {
235856,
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
["Alexstrasza's Fury"] = {
235870,
334277,
},
["Shadow Conjuring"] = {
235871,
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
235890,
235907,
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
["Fel Etching"] = {
235901,
},
["Guard Points Driver"] = {
235902,
},
["Demonic Inspiration"] = {
235908,
235909,
386858,
386861,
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
["Pyrotex Ignition Cloth"] = {
235940,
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
["Bone Cage"] = {
235952,
},
["Sun's Fury"] = {
235953,
235954,
235955,
236423,
},
["Fel Snare"] = {
235957,
235958,
235959,
235960,
235962,
235970,
},
["Velen's Future Sight"] = {
235966,
235967,
},
["Grasping Darkness"] = {
235968,
458099,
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
235989,
236011,
236065,
238018,
238570,
},
["Fertile Toxin"] = {
235990,
},
["Kil'jaeden's Burning Wish"] = {
235991,
235999,
236062,
237665,
},
["Poison Volley"] = {
235993,
235995,
235996,
460008,
460031,
1298253,
},
["Cosmetic Fel Orb"] = {
235994,
},
["Dis Guy's a Turtle"] = {
235997,
},
["Visage of Terror"] = {
236003,
242668,
242677,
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
["Abolish Corruption"] = {
236024,
236643,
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
["Frenetic Speed"] = {
236058,
236060,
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
236073,
236074,
},
["Withered Soul"] = {
236076,
346913,
},
["Shadowsong's Assistance"] = {
236078,
236079,
},
["Ship Spawned"] = {
236082,
},
["Ashes to Dust"] = {
236106,
383283,
383300,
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
["Reap and Sow"] = {
236114,
281494,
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
["Imp Energy Aura"] = {
236136,
},
["Fel Corrupted"] = {
236137,
239088,
239444,
250631,
},
["Jeremy's Flight Aura"] = {
236139,
},
["Fire Imp Overload"] = {
236140,
236143,
},
["Reaver Explosion"] = {
236141,
},
["Master Shapeshifter"] = {
236144,
236185,
236187,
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
["Plague Zone"] = {
236161,
236163,
243095,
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
236174,
236176,
281496,
},
["Flame Reaver"] = {
236175,
236223,
},
["Sun Reaver"] = {
236182,
236225,
},
["Cleansing Light"] = {
236186,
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
236197,
236210,
236211,
},
["Wakener's Loyalty"] = {
236199,
236200,
281495,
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
236235,
236241,
237588,
323693,
323718,
323733,
323734,
325640,
331623,
337444,
340655,
358272,
386997,
386998,
440348,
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
["Creep Camp - On All Killed"] = {
236267,
},
["Shadow Imp Overload"] = {
236269,
236274,
236275,
},
["Chaos Infusion"] = {
236272,
},
["Fel Obliteration"] = {
236277,
241589,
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
["Portable Yak Wash"] = {
236284,
},
["Tylarr Gronnden"] = {
236285,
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
259035,
},
["Incorporeal Shot"] = {
236304,
236305,
236306,
237570,
248911,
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
["Star Burn"] = {
236329,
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
["Crush Mind"] = {
236340,
241566,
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
236354,
236355,
236356,
244607,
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
["Felmaw Venom"] = {
236372,
},
["Shadow Reflection: Wailing"] = {
236378,
},
["Sorrowful Wail"] = {
236381,
241564,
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
236390,
238434,
},
["Last Call"] = {
236391,
236392,
242684,
468942,
468945,
468949,
468952,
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
["Aegis Power Bar"] = {
236421,
},
["Aegis Drained"] = {
236424,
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
236447,
},
["Fortification Protocol"] = {
236450,
},
["Lord Commander Alexius Spawn Taunt Conversation"] = {
236451,
},
["Janitor's Revenge"] = {
236452,
236453,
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
236478,
236479,
},
["Glaive Storm"] = {
236480,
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
329455,
329574,
},
["Discover A Tale of Odyn"] = {
236495,
},
["Shadow Reflection: Malignant"] = {
236498,
},
["Ultimate Radiance"] = {
236499,
},
["Malignant Reflection"] = {
236500,
},
["Tidebringer"] = {
236501,
236502,
},
["Demon Essence Absorber"] = {
236503,
},
["Quietus"] = {
236507,
236595,
236673,
236678,
242620,
449634,
},
["Discover A Tale of the Valarjar"] = {
236508,
},
["Bonecage Armor"] = {
236513,
},
["Moon Burn"] = {
236518,
236519,
},
["Poisonous Spores"] = {
236524,
244338,
308279,
373761,
},
["De-Stone"] = {
236525,
},
["Fulminating Lashers"] = {
236527,
236592,
239756,
},
["Ripple of Darkness"] = {
236528,
},
["Twilight Glaive"] = {
236529,
236541,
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
["Sundering Doom"] = {
236542,
236563,
236564,
},
["Doomed Sundering"] = {
236544,
236567,
236568,
},
["Zeks Exterminatus"] = {
236545,
236546,
},
["Moon Glaive"] = {
236547,
},
["Discorporate"] = {
236550,
},
["Deceiver's Veil"] = {
236555,
241983,
242696,
},
["Elemental Storm"] = {
236558,
392768,
},
["Shackles of the Illidari"] = {
236559,
236576,
},
["Cosmetic - Army of the Dead Channel"] = {
236565,
240012,
},
["Warden's Charge"] = {
236569,
236609,
},
["Cosmetic - Army of the Dead - 2 - Periodic Effect"] = {
236570,
},
["Shadowy Blades"] = {
236571,
236573,
236577,
236591,
236593,
236604,
237666,
238460,
239419,
239422,
240970,
241588,
242004,
},
["Demon Soul Detection"] = {
236578,
},
["Acid Surge"] = {
236582,
236583,
236587,
},
["Malignant Anguish"] = {
236597,
236631,
244392,
},
["Soul Anguish"] = {
236602,
},
["Void Channeling"] = {
236616,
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
236627,
238673,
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
["Succulent Lashers"] = {
236639,
},
["Toxic Sap"] = {
236640,
239037,
},
["Fel Shatter"] = {
236642,
},
["Gold"] = {
236648,
246829,
308005,
384520,
415567,
466240,
1216292,
1216293,
},
["Purple"] = {
236649,
291525,
},
["Arcane  Blast"] = {
236652,
236657,
},
["Soul Warp"] = {
236658,
},
["Demonify"] = {
236661,
},
["Ice Caller"] = {
236662,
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
["Baneling Jump"] = {
236680,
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
["Deathly Screech"] = {
236697,
},
["Disrupted"] = {
236707,
395751,
},
["Fragment of Obliteration Cosmetic Missile"] = {
236708,
},
["Shadow Reflection: Erupting"] = {
236710,
},
["Erupting Reflection"] = {
236711,
},
["Lunar Beacon"] = {
236712,
},
["Lunar Barrage"] = {
236717,
236726,
237351,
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
["Pustule Plague"] = {
236761,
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
["High Explosive Trap"] = {
236775,
236776,
236777,
},
["Transition to Battlefield"] = {
236778,
},
["7.2 Class Hall - Maximillian - Aqcuisition - Kickoff - Pickup Item"] = {
236779,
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
["Toxic Crash"] = {
236793,
236794,
236796,
236808,
236809,
},
["Inferno Crash"] = {
236795,
},
["7.2 Class Hall - Maximillian of Northshire - Aqcuisition - 03 - Force Completion"] = {
236797,
},
["Furious Crash"] = {
236798,
236799,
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
["Rotting Noose"] = {
236811,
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
236834,
236835,
236836,
237094,
238465,
},
["Suncharge"] = {
236837,
236838,
236843,
236895,
236901,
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
236875,
236886,
236894,
236913,
236914,
236932,
},
["Summon Scorchlings"] = {
236888,
236889,
236890,
236891,
236892,
384139,
384140,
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
238449,
238450,
238451,
238453,
378950,
},
["Sinister Fangs"] = {
236952,
236954,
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
["Pat Test Frostbolt"] = {
236977,
},
["Ancient Mending"] = {
236982,
},
["Sweeping Spear - Visual"] = {
236990,
},
["Voidstrike"] = {
236992,
},
["Pet Battle Dungeon: Deadmines"] = {
237003,
},
["Glacial Spear"] = {
237004,
237005,
237012,
237026,
},
["Mod Scale 90-100%"] = {
237007,
322791,
345408,
372691,
},
["Biting Shard"] = {
237033,
},
["Summon Sparks"] = {
237040,
237041,
237042,
237043,
237044,
},
["Burning Spit"] = {
237055,
237056,
252637,
},
["7.2 Broken Shore - Buildings - Mage Tower - Set Tracking Currency to 0"] = {
237065,
},
["Returning"] = {
237066,
273482,
292764,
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
411006,
411007,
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
237179,
237182,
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
["Drake Barrier Visual"] = {
237248,
},
["Bloodbrood Whelpling"] = {
237250,
},
["Frostbrood Whelpling"] = {
237251,
},
["Vilebrood Whelpling"] = {
237252,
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
["Dune Scavenger"] = {
237286,
},
["Alabaster Hyena"] = {
237287,
},
["Reins of the Onyx War Hyena"] = {
237288,
288378,
},
["Return to Xoroth"] = {
237289,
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
237294,
324701,
345339,
441762,
1255530,
1255531,
1255533,
1255550,
1255556,
1269039,
1269222,
1271951,
1272852,
1291873,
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
237357,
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
["Planar Rip"] = {
237370,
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
["Sweep of Thorns"] = {
237386,
},
["Alluring Aroma"] = {
237391,
242022,
},
["Cosmetic Ley-Powered Crystal Channel"] = {
237392,
},
["Ensemble: Vindictive Combatant's Silk Armor"] = {
237402,
237404,
},
["Ensemble: Vindictive Combatant's Scaled Set"] = {
237405,
237406,
},
["Ensemble: Vindictive Combatant's Satin Armor"] = {
237407,
237408,
},
["Ensemble: Vindictive Combatant's Ringmail Armor"] = {
237409,
237410,
},
["Ensemble: Vindictive Combatant's Plate Set"] = {
237411,
237412,
},
["Ensemble: Vindictive Combatant's Leather Armor"] = {
237413,
237414,
},
["Ensemble: Vindictive Combatant's Ironskin Armor"] = {
237415,
237416,
},
["Ensemble: Vindictive Combatant's Felweave Armor"] = {
237417,
237418,
},
["Ensemble: Vindictive Combatant's Dreadplate Set"] = {
237419,
237420,
},
["Ensemble: Vindictive Combatant's Dragonhide Armor"] = {
237421,
237422,
},
["Ensemble: Vindictive Combatant's Chain Armor"] = {
237423,
237424,
},
["Ensemble: Vindictive Gladiator's Felweave Armor"] = {
237425,
237426,
},
["Ensemble: Vindictive Gladiator's Satin Armor"] = {
237427,
237428,
},
["Ensemble: Vindictive Gladiator's Silk Armor"] = {
237429,
237430,
},
["Ensemble: Vindictive Gladiator's Leather Armor"] = {
237431,
237432,
},
["Ensemble: Vindictive Gladiator's Ironskin Armor"] = {
237433,
237434,
},
["Ensemble: Vindictive Gladiator's Dragonhide Armor"] = {
237435,
237436,
},
["Ensemble: Vindictive Gladiator's Chain Armor"] = {
237437,
237438,
},
["Ensemble: Vindictive Gladiator's Ringmail Armor"] = {
237439,
237440,
},
["Ensemble: Vindictive Gladiator's Scaled Set"] = {
237441,
237442,
},
["Ensemble: Vindictive Gladiator's Dreadplate Set"] = {
237443,
237444,
},
["Ensemble: Vindictive Gladiator's Plate Set"] = {
237445,
237446,
},
["Ensemble: Fearless Combatant's Cloth Armor"] = {
237451,
237452,
},
["Ensemble: Fearless Combatant's Plate Set"] = {
237455,
237456,
},
["Ensemble: Fearless Combatant's Leather Armor"] = {
237457,
237458,
},
["Ensemble: Fearless Combatant's Mail Armor"] = {
237467,
237468,
},
["Ensemble: Fearless Gladiator's Felweave Armor"] = {
237469,
237470,
},
["Ensemble: Fearless Gladiator's Satin Armor"] = {
237471,
237472,
},
["Ensemble: Fearless Gladiator's Silk Armor"] = {
237473,
237474,
},
["Ensemble: Fearless Gladiator's Leather Armor"] = {
237475,
237476,
},
["Ensemble: Fearless Gladiator's Ironskin Armor"] = {
237477,
237478,
},
["Ensemble: Fearless Gladiator's Dragonhide Armor"] = {
237479,
237480,
},
["Ensemble: Fearless Gladiator's Chain Armor"] = {
237481,
237482,
},
["Ensemble: Fearless Gladiator's Ringmail Armor"] = {
237483,
237484,
},
["Ensemble: Fearless Gladiator's Scaled Set"] = {
237485,
237486,
},
["Ensemble: Fearless Gladiator's Dreadplate Set"] = {
237487,
237488,
},
["Ensemble: Fearless Gladiator's Plate Set"] = {
237489,
237490,
},
["Ensemble: Elite Fearless Gladiator's Felweave Armor"] = {
237491,
237492,
},
["Ensemble: Elite Fearless Gladiator's Satin Armor"] = {
237493,
237494,
},
["Ensemble: Elite Fearless Gladiator's Silk Armor"] = {
237495,
237496,
},
["Ensemble: Elite Fearless Gladiator's Leather Armor"] = {
237497,
237498,
},
["Ensemble: Elite Fearless Gladiator's Ironskin Armor"] = {
237499,
237500,
},
["Ensemble: Elite Fearless Gladiator's Dragonhide Armor"] = {
237501,
237502,
},
["Ensemble: Elite Fearless Gladiator's Chain Armor"] = {
237503,
237504,
},
["Ensemble: Elite Fearless Gladiator's Ringmail Armor"] = {
237505,
237506,
},
["Ensemble: Elite Fearless Gladiator's Scaled Set"] = {
237507,
237508,
},
["Ensemble: Elite Fearless Gladiator's Dreadplate Set"] = {
237509,
237510,
},
["Ensemble: Elite Fearless Gladiator's Plate Set"] = {
237511,
237512,
},
["Ensemble: Elite Fearless Gladiator's Felskin Armor"] = {
237513,
237514,
},
["Ensemble: Elite Vindictive Gladiator's Felweave Armor"] = {
237515,
237516,
},
["Ensemble: Elite Vindictive Gladiator's Satin Armor"] = {
237517,
237518,
},
["Ensemble: Elite Vindictive Gladiator's Silk Armor"] = {
237519,
237520,
},
["Ensemble: Elite Vindictive Gladiator's Leather Armor"] = {
237521,
237522,
},
["Ensemble: Elite Vindictive Gladiator's Ironskin Armor"] = {
237523,
237524,
},
["Ensemble: Elite Vindictive Gladiator's Dragonhide Armor"] = {
237525,
237526,
},
["Ensemble: Elite Vindictive Gladiator's Chain Armor"] = {
237527,
237528,
},
["Ensemble: Elite Vindictive Gladiator's Ringmail Armor"] = {
237529,
237530,
},
["Ensemble: Elite Vindictive Gladiator's Scaled Set"] = {
237531,
237532,
},
["Ensemble: Elite Vindictive Gladiator's Dreadplate Set"] = {
237533,
237534,
},
["Ensemble: Elite Vindictive Gladiator's Plate Set"] = {
237535,
237536,
},
["Ensemble: Elite Vindictive Gladiator's Felskin Armor"] = {
237537,
237538,
},
["Ensemble: Vindictive Combatant's Felskin Armor"] = {
237539,
237540,
},
["Ensemble: Vindictive Gladiator's Felskin Armor"] = {
237541,
237542,
},
["Ensemble: Fearless Gladiator's Felskin Armor"] = {
237545,
237546,
},
["Delving the Void"] = {
237551,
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
["Fel Rejuvenation"] = {
237558,
},
["Hunter Mount Scenario"] = {
237559,
},
["Blistering Rain"] = {
237565,
237566,
237567,
237568,
},
["Performing Ritual"] = {
237572,
321072,
321075,
321087,
},
["Burning Celerity"] = {
237573,
237577,
237583,
},
["Fel Burn (Cosmetic)"] = {
237579,
},
["Credit - Bloodbringer Gossip"] = {
237580,
},
["Fel-Touched"] = {
237582,
239407,
1293510,
1293546,
},
["Fel Blood - Cosmetic"] = {
237586,
},
["Shadow Reflection: Hopeless"] = {
237590,
},
["Earth Cyclone Visual"] = {
237592,
},
["Air Elemental Channel"] = {
237595,
},
["Searing Rend"] = {
237596,
240293,
240294,
240295,
245857,
245858,
245859,
245861,
1253950,
1253953,
1255208,
1255335,
1255348,
1257701,
1257721,
1257722,
1257736,
1257745,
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
["Spectral Glaive"] = {
237633,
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
237671,
237672,
},
["Ping Almai - WI"] = {
237682,
},
["Defiler"] = {
237683,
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
237711,
237714,
237721,
},
["Ping Almai - Balcony 1"] = {
237719,
},
["Blowback"] = {
237722,
248812,
267836,
267838,
267841,
267842,
273706,
290025,
387627,
387793,
391382,
395501,
395624,
395725,
395736,
395742,
463499,
463500,
},
["Hopeless Reflection"] = {
237724,
},
["Scornful Gaze"] = {
237726,
},
["Dark Wings"] = {
237730,
237759,
237761,
237769,
237772,
237833,
239089,
469184,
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
["Lunar Detonation"] = {
237782,
},
["Ping Construct"] = {
237783,
},
["Vantus Rune: Fallen Avatar"] = {
237795,
237820,
},
["Vantus Rune: Goroth"] = {
237796,
237821,
},
["Vantus Rune: Sisters of the Moon"] = {
237797,
237822,
},
["Vantus Rune: Maiden of Vigilance"] = {
237798,
237823,
},
["Vantus Rune: Harjatan"] = {
237799,
237824,
},
["Vantus Rune: Kil'jaeden"] = {
237800,
237825,
},
["Vantus Rune: Mistress Sassz'ine"] = {
237801,
237826,
},
["Vantus Rune: The Desolate Host"] = {
237802,
237827,
},
["Vantus Rune: Demonic Inquisition"] = {
237803,
237828,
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
["Perseverence of the Ebon Martyr"] = {
237844,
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
237853,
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
["Valorous Healing Potion"] = {
237875,
},
["Valorous Potion of Armor"] = {
237876,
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
237896,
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
238001,
},
["Fel Surge Totem"] = {
237903,
243224,
},
["Cosmetic - Red Ghost Aura State"] = {
237904,
},
["Corruption Shield"] = {
237907,
},
["Runic Detonation"] = {
237908,
237910,
237911,
237912,
237914,
239021,
},
["Start Channeling"] = {
237909,
},
["Daumyr's Deluge"] = {
237915,
},
["\"We Ride!\" Complete Dummy"] = {
237916,
},
["Pursuing"] = {
237938,
},
["Fel Earthbind Totem"] = {
237942,
},
["Client Scene: All NPCs Cheer IGC"] = {
237944,
},
["Blood of the Father"] = {
237945,
237946,
},
["Berserker's Rage"] = {
237947,
1236727,
1236728,
1241723,
},
["Ancestral Knowledge"] = {
237949,
237952,
},
["Drogbar Idol"] = {
237951,
237953,
237954,
237955,
},
["Fall Damage Reduction"] = {
237956,
274236,
},
["Fel Aegis"] = {
237957,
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
["Light Remanence"] = {
237994,
238028,
},
["Substandard Sapper"] = {
237995,
},
["Smoldering Felflame"] = {
237996,
238000,
238003,
},
["Weak Sap"] = {
237997,
},
["Spirit Visual State"] = {
238002,
238663,
},
["Cataclysmic Force Nova"] = {
238005,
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
["Light Echoes"] = {
238035,
238037,
238041,
238311,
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
405300,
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
316473,
316481,
316484,
316510,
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
267611,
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
243234,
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
270232,
270233,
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
242981,
},
["Tyranny of Pain"] = {
238099,
242094,
},
["Angel's Mercy"] = {
238100,
},
["Dense Concoction"] = {
238102,
240523,
240525,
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
381517,
381518,
383059,
},
["Sinister Seeds"] = {
238108,
},
["Jaws of Shadow"] = {
238109,
242922,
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
240606,
240607,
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
242712,
},
["Echoes of Ohn'ara"] = {
238125,
},
["Time and Space"] = {
238126,
240689,
240692,
},
["Glacial Eruption"] = {
238128,
242851,
},
["Quick Sip"] = {
238129,
383764,
388505,
},
["Whispers of Shaohao"] = {
238130,
242400,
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
243241,
},
["Lash of Insanity"] = {
238137,
240843,
344838,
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
240842,
334046,
334168,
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
242832,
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
272866,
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
243016,
},
["Create Item"] = {
238151,
238153,
238154,
238155,
238156,
238157,
238158,
238159,
238160,
238161,
238162,
238163,
238164,
238165,
238166,
238167,
238168,
238169,
238170,
238171,
238172,
238173,
238174,
238175,
238176,
238177,
238178,
238179,
238180,
238181,
238182,
238183,
238184,
238185,
238186,
238187,
238188,
238189,
238190,
238191,
238192,
238193,
238194,
238195,
238196,
238197,
238198,
238199,
238200,
238201,
238202,
238203,
238204,
238205,
238206,
238207,
238208,
238209,
238210,
238211,
238212,
238213,
238214,
238215,
238216,
238217,
238218,
238219,
238220,
238221,
238222,
238223,
238224,
238225,
238226,
238227,
238228,
238229,
238230,
238231,
238232,
238233,
238235,
238236,
238237,
238238,
238239,
238240,
238241,
238242,
238243,
238254,
238255,
238256,
238257,
238258,
238259,
238260,
238261,
238262,
238263,
238264,
238265,
238266,
238267,
238268,
238269,
238270,
238271,
238272,
238273,
238274,
238275,
238276,
238277,
238278,
238279,
238280,
238281,
238282,
238283,
238284,
238285,
238286,
238287,
238288,
238289,
238290,
238291,
238292,
238293,
238294,
238295,
238296,
238297,
238298,
238436,
239581,
239583,
239584,
239586,
239587,
239589,
239590,
239591,
239592,
239596,
239597,
239598,
239599,
239600,
239601,
239602,
239603,
239604,
239605,
239606,
239607,
239608,
239609,
239610,
239611,
239612,
239613,
239614,
239615,
239616,
239617,
239618,
239619,
239620,
239621,
239622,
239910,
243727,
243728,
243729,
243730,
243731,
243732,
243733,
243734,
243735,
243736,
243738,
243740,
243741,
243742,
243743,
243744,
243745,
243746,
244352,
244353,
244354,
244355,
244356,
244357,
244358,
244359,
244360,
244363,
244365,
244367,
244369,
244370,
244372,
244374,
244375,
244376,
244377,
244378,
244379,
244423,
244424,
244425,
244426,
244427,
244428,
244429,
244430,
244431,
244432,
244434,
244435,
244436,
244437,
244438,
305183,
306454,
449788,
},
["Pylon Beam"] = {
238244,
238335,
240630,
},
["Wild Thrash"] = {
238250,
240547,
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
238300,
369336,
369337,
},
["Summon Docile Highborne Spirit"] = {
238301,
},
["Test Insignia"] = {
238308,
},
["Mod Scale 100%"] = {
238309,
362346,
},
["Summon Lucrative Node"] = {
238314,
238404,
},
["Fel Remanence"] = {
238316,
238408,
},
["Highborne Transform"] = {
238317,
},
["Whirlstorm"] = {
238319,
238326,
238327,
238334,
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
1240460,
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
["Fel Echoes"] = {
238416,
238417,
238419,
238420,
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
["7.2 Broken Shore: zto - Drogbar Fists (RKS)"] = {
238426,
},
["Call Up"] = {
238427,
},
["Bursting Dreadflame"] = {
238429,
238430,
238455,
250918,
250919,
340796,
342560,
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
["Netherlord's Brimstone Wrathsteed"] = {
238452,
},
["Netherlord's Accursed Wrathsteed"] = {
238454,
},
["Summon Pit Lord Skull"] = {
238456,
},
["Summon Horn"] = {
238457,
},
["Soul Residue"] = {
238459,
358495,
},
["Rune of Valor"] = {
238466,
},
["Light of the Dreamweaver"] = {
238467,
},
["Fel Hardened Scales"] = {
238471,
243184,
},
["Extinguish Life"] = {
238472,
238475,
},
["Harden Fel Scales"] = {
238473,
},
["AK"] = {
238474,
},
["Weakened Scales"] = {
238476,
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
["Fettering Fiction"] = {
238480,
},
["Summon Felsteed"] = {
238481,
},
["Beguiling Biography"] = {
238483,
238484,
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
["Dreadstone"] = {
238498,
},
["Shadow's Strike"] = {
238499,
},
["Shadow Master"] = {
238500,
},
["Focused Dreadflame"] = {
238502,
238505,
},
["Focused Dreadburst"] = {
238503,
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
["March of the Withered"] = {
238509,
238510,
238511,
238512,
},
["Throw Wyrmtongue Crate"] = {
238520,
238522,
},
["Mark of the Resistance"] = {
238521,
},
["Fel Barbs"] = {
238523,
238524,
},
["Horse Race Portal Visual"] = {
238525,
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
["Grease the Gears"] = {
238534,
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
238546,
},
["Demonic Mending"] = {
238543,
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
["Wildbrew"] = {
238550,
},
["Hunter's  Feast"] = {
238551,
},
["Fling Bone"] = {
238552,
238553,
},
["Summon Intro War Eagle"] = {
238554,
},
["Vantus Rune: Tomb of Sargeras"] = {
238555,
238577,
238578,
238579,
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
["Black Bile"] = {
238563,
},
["Guardian RP Aura"] = {
238564,
},
["Poisoned by Fel"] = {
238565,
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
238584,
316711,
316713,
},
["Hateful Smash"] = {
238586,
251626,
253613,
},
["Dark Bargain"] = {
238591,
267407,
267409,
273405,
273406,
442184,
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
["Curse of Worms"] = {
238626,
238628,
238629,
},
["Doug Test - new Spell"] = {
238631,
},
["Doug test - new spell for visuals"] = {
238632,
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
["IAQ Looting"] = {
238640,
},
["Ping Ryanna"] = {
238644,
},
["Wild Bellow"] = {
238657,
241758,
},
["Wild Spirit"] = {
238658,
328520,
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
428816,
428907,
428915,
428918,
},
["Stifling Satire"] = {
238678,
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
238691,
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
["Ensemble: Cataclysmic Gladiator's Felweave Armor"] = {
238704,
},
["Ensemble: Cataclysmic Gladiator's Satin Armor"] = {
238706,
},
["Ensemble: Cataclysmic Gladiator's Silk Armor"] = {
238708,
},
["Ensemble: Cataclysmic Gladiator's Leather Armor"] = {
238710,
},
["Ensemble: Cataclysmic Gladiator's Dragonhide Armor"] = {
238712,
},
["Ensemble: Cataclysmic Gladiator's Chain Armor"] = {
238714,
},
["Ensemble: Cataclysmic Gladiator's Ringmail Armor"] = {
238716,
},
["Ensemble: Cataclysmic Gladiator's Scaled Set"] = {
238718,
},
["Ensemble: Cataclysmic Gladiator's Dreadplate Set"] = {
238720,
},
["Ensemble: Cataclysmic Gladiator's Plate Set"] = {
238722,
},
["Ensemble: Elite Cataclysmic Gladiator's Felweave Armor"] = {
238724,
},
["Ensemble: Elite Cataclysmic Gladiator's Satin Armor"] = {
238726,
},
["Ensemble: Elite Cataclysmic Gladiator's Silk Armor"] = {
238728,
},
["Ensemble: Elite Cataclysmic Gladiator's Leather Armor"] = {
238730,
},
["Ensemble: Elite Cataclysmic Gladiator's Dragonhide Armor"] = {
238732,
},
["Ensemble: Elite Cataclysmic Gladiator's Chain Armor"] = {
238734,
},
["Ensemble: Elite Cataclysmic Gladiator's Ringmail Armor"] = {
238736,
},
["Ensemble: Elite Cataclysmic Gladiator's Scaled Set"] = {
238738,
},
["Ensemble: Elite Cataclysmic Gladiator's Dreadplate Set"] = {
238740,
},
["Ensemble: Elite Cataclysmic Gladiator's Plate Set"] = {
238742,
},
["Ensemble: Ruthless Gladiator's Felweave Armor"] = {
238744,
},
["Ensemble: Ruthless Gladiator's Satin Armor"] = {
238746,
},
["Ensemble: Ruthless Gladiator's Silk Armor"] = {
238748,
},
["Ensemble: Ruthless Gladiator's Leather Armor"] = {
238750,
},
["Ensemble: Ruthless Gladiator's Dragonhide Armor"] = {
238752,
},
["Ensemble: Ruthless Gladiator's Chain Armor"] = {
238754,
},
["Ensemble: Ruthless Gladiator's Ringmail Armor"] = {
238756,
},
["Ensemble: Ruthless Gladiator's Scaled Set"] = {
238758,
},
["Ensemble: Ruthless Gladiator's Dreadplate Set"] = {
238760,
},
["Ensemble: Ruthless Gladiator's Plate Set"] = {
238762,
},
["Ensemble: Elite Ruthless Gladiator's Felweave Armor"] = {
238764,
},
["Ensemble: Elite Ruthless Gladiator's Satin Armor"] = {
238766,
},
["Ensemble: Elite Ruthless Gladiator's Silk Armor"] = {
238768,
},
["Ensemble: Elite Ruthless Gladiator's Leather Armor"] = {
238770,
},
["Ensemble: Elite Ruthless Gladiator's Dragonhide Armor"] = {
238772,
},
["Ensemble: Elite Ruthless Gladiator's Chain Armor"] = {
238774,
},
["Ensemble: Elite Ruthless Gladiator's Ringmail Armor"] = {
238776,
},
["Ensemble: Elite Ruthless Gladiator's Scaled Set"] = {
238778,
},
["Ensemble: Elite Ruthless Gladiator's Dreadplate Set"] = {
238780,
},
["Ensemble: Elite Ruthless Gladiator's Plate Set"] = {
238782,
},
["Ensemble: Vicious Gladiator's Felweave Armor"] = {
238784,
},
["Ensemble: Vicious Gladiator's Satin Armor"] = {
238786,
},
["Ensemble: Vicious Gladiator's Silk Armor"] = {
238788,
},
["Ensemble: Vicious Gladiator's Leather Armor"] = {
238790,
},
["Ensemble: Vicious Gladiator's Dragonhide Armor"] = {
238792,
},
["Ensemble: Vicious Gladiator's Chain Armor"] = {
238794,
},
["Ensemble: Vicious Gladiator's Ringmail Armor"] = {
238796,
},
["Ensemble: Vicious Gladiator's Scaled Set"] = {
238798,
},
["Ensemble: Vicious Gladiator's Dreadplate Set"] = {
238800,
},
["Ensemble: Vicious Gladiator's Plate Set"] = {
238802,
},
["Ensemble: Bloodthirsty Gladiator's Felweave Armor"] = {
238804,
},
["Ensemble: Bloodthirsty Gladiator's Satin Armor"] = {
238806,
},
["Ensemble: Bloodthirsty Gladiator's Silk Armor"] = {
238808,
},
["Ensemble: Bloodthirsty Gladiator's Leather Armor"] = {
238810,
},
["Ensemble: Bloodthirsty Gladiator's Dragonhide Armor"] = {
238812,
},
["Ensemble: Bloodthirsty Gladiator's Chain Armor"] = {
238814,
},
["Ensemble: Bloodthirsty Gladiator's Ringmail Armor"] = {
238816,
},
["Ensemble: Bloodthirsty Gladiator's Scaled Set"] = {
238818,
},
["Ensemble: Bloodthirsty Gladiator's Dreadplate Set"] = {
238820,
},
["Ensemble: Bloodthirsty Gladiator's Plate Set"] = {
238822,
},
["Ensemble: Wrathful Gladiator's Felweave Armor"] = {
238824,
},
["Ensemble: Wrathful Gladiator's Satin Armor"] = {
238826,
},
["Ensemble: Wrathful Gladiator's Silk Armor"] = {
238828,
},
["Ensemble: Wrathful Gladiator's Leather Armor"] = {
238830,
},
["Ensemble: Wrathful Gladiator's Dragonhide Armor"] = {
238832,
},
["Ensemble: Wrathful Gladiator's Chain Armor"] = {
238834,
},
["Ensemble: Wrathful Gladiator's Ringmail Armor"] = {
238836,
},
["Ensemble: Wrathful Gladiator's Scaled Armor"] = {
238838,
},
["Ensemble: Wrathful Gladiator's Dreadplate Armor"] = {
238840,
},
["Ensemble: Wrathful Gladiator's Plate Armor"] = {
238842,
},
["Ensemble: Relentless Gladiator's Felweave Armor"] = {
238844,
},
["Ensemble: Relentless Gladiator's Satin Armor"] = {
238846,
},
["Ensemble: Relentless Gladiator's Silk Armor"] = {
238848,
},
["Ensemble: Relentless Gladiator's Leather Armor"] = {
238850,
},
["Ensemble: Relentless Gladiator's Dragonhide Armor"] = {
238852,
},
["Ensemble: Relentless Gladiator's Chain Armor"] = {
238854,
},
["Ensemble: Relentless Gladiator's Ringmail Armor"] = {
238856,
},
["Ensemble: Relentless Gladiator's Scaled Armor"] = {
238858,
},
["Ensemble: Relentless Gladiator's Dreadplate Armor"] = {
238860,
},
["Ensemble: Relentless Gladiator's Plate Armor"] = {
238862,
},
["Ensemble: Furious Gladiator's Felweave Armor"] = {
238864,
},
["Ensemble: Furious Gladiator's Satin Armor"] = {
238866,
},
["Ensemble: Furious Gladiator's Silk Armor"] = {
238868,
},
["Ensemble: Furious Gladiator's Leather Armor"] = {
238870,
},
["Ensemble: Furious Gladiator's Dragonhide Armor"] = {
238872,
},
["Ensemble: Furious Gladiator's Chain Armor"] = {
238874,
},
["Ensemble: Furious Gladiator's Ringmail Armor"] = {
238876,
},
["Ensemble: Furious Gladiator's Scaled Armor"] = {
238878,
},
["Ensemble: Furious Gladiator's Dreadplate Armor"] = {
238880,
},
["Ensemble: Furious Gladiator's Plate Armor"] = {
238882,
},
["Ensemble: Deadly Gladiator's Felweave Armor"] = {
238884,
},
["Ensemble: Deadly Gladiator's Satin Armor"] = {
238886,
},
["Ensemble: Deadly Gladiator's Silk Armor"] = {
238888,
},
["Ensemble: Deadly Gladiator's Leather Armor"] = {
238890,
},
["Ensemble: Deadly Gladiator's Dragonhide Armor"] = {
238892,
},
["Ensemble: Deadly Gladiator's Chain Armor"] = {
238894,
},
["Ensemble: Deadly Gladiator's Ringmail Armor"] = {
238896,
},
["Ensemble: Deadly Gladiator's Scaled Armor"] = {
238898,
},
["Ensemble: Deadly Gladiator's Dreadplate Armor"] = {
238900,
},
["Ensemble: Deadly Gladiator's Plate Armor"] = {
238902,
},
["Ensemble: Hateful Gladiator's Felweave Armor"] = {
238904,
},
["Ensemble: Hateful Gladiator's Satin Armor"] = {
238906,
},
["Ensemble: Hateful Gladiator's Silk Armor"] = {
238908,
},
["Ensemble: Hateful Gladiator's Leather Armor"] = {
238910,
},
["Ensemble: Hateful Gladiator's Dragonhide Armor"] = {
238912,
},
["Ensemble: Hateful Gladiator's Chain Armor"] = {
238914,
},
["Ensemble: Hateful Gladiator's Ringmail Armor"] = {
238916,
},
["Ensemble: Hateful Gladiator's Scaled Armor"] = {
238918,
},
["Ensemble: Hateful Gladiator's Dreadplate Armor"] = {
238920,
},
["Ensemble: Hateful Gladiator's Plate Armor"] = {
238922,
},
["Ensemble: Savage Gladiator's Felweave Armor"] = {
238924,
},
["Ensemble: Savage Gladiator's Satin Armor"] = {
238926,
},
["Ensemble: Savage Gladiator's Silk Armor"] = {
238928,
},
["Ensemble: Savage Gladiator's Leather Armor"] = {
238930,
},
["Ensemble: Savage Gladiator's Dragonhide Armor"] = {
238932,
},
["Ensemble: Savage Gladiator's Chain Armor"] = {
238934,
},
["Ensemble: Savage Gladiator's Ringmail Armor"] = {
238936,
},
["Ensemble: Savage Gladiator's Scaled Armor"] = {
238938,
},
["Ensemble: Savage Gladiator's Dreadplate Armor"] = {
238940,
},
["Ensemble: Savage Gladiator's Plate Armor"] = {
238942,
},
["Ensemble: Brutal Gladiator's Felweave Armor"] = {
238944,
},
["Ensemble: Brutal Gladiator's Satin Armor"] = {
238945,
},
["Ensemble: Brutal Gladiator's Silk Armor"] = {
238946,
},
["Ensemble: Brutal Gladiator's Leather Armor"] = {
238947,
},
["Ensemble: Brutal Gladiator's Dragonhide Armor"] = {
238948,
},
["Ensemble: Brutal Gladiator's Chain Armor"] = {
238949,
},
["Ensemble: Brutal Gladiator's Ringmail Armor"] = {
238950,
},
["Ensemble: Brutal Gladiator's Scaled Armor"] = {
238951,
},
["Ensemble: Brutal Gladiator's Dreadplate Armor"] = {
238952,
},
["Ensemble: Vengeful Gladiator's Felweave Armor"] = {
238954,
},
["Ensemble: Vengeful Gladiator's Satin Armor"] = {
238955,
},
["Ensemble: Vengeful Gladiator's Silk Armor"] = {
238956,
},
["Ensemble: Vengeful Gladiator's Leather Armor"] = {
238957,
},
["Ensemble: Vengeful Gladiator's Dragonhide Armor"] = {
238958,
},
["Ensemble: Vengeful Gladiator's Chain Armor"] = {
238959,
},
["Ensemble: Vengeful Gladiator's Ringmail Armor"] = {
238960,
},
["Ensemble: Vengeful Gladiator's Scaled Armor"] = {
238961,
},
["Ensemble: Vengeful Gladiator's Dreadplate Armor"] = {
238962,
},
["Ensemble: Vengeful Gladiator's Plate Armor"] = {
238963,
},
["Ensemble: Merciless Gladiator's Felweave Armor"] = {
238964,
},
["Ensemble: Merciless Gladiator's Satin Armor"] = {
238965,
},
["Ensemble: Merciless Gladiator's Silk Armor"] = {
238966,
},
["Ensemble: Merciless Gladiator's Leather Armor"] = {
238967,
},
["Ensemble: Merciless Gladiator's Dragonhide Armor"] = {
238968,
},
["Ensemble: Merciless Gladiator's Chain Armor"] = {
238969,
},
["Ensemble: Merciless Gladiator's Ringmail Armor"] = {
238970,
},
["Ensemble: Merciless Gladiator's Scaled Armor"] = {
238971,
},
["Ensemble: Merciless Gladiator's Dreadplate Armor"] = {
238972,
},
["Ensemble: Merciless Gladiator's Plate Armor"] = {
238973,
},
["Ensemble: Gladiator's Felweave Armor"] = {
238974,
},
["Ensemble: Gladiator's Satin Armor"] = {
238975,
},
["Ensemble: Gladiator's Silk Armor"] = {
238976,
},
["Ensemble: Gladiator's Leather Armor"] = {
238977,
},
["Ensemble: Gladiator's Dragonhide Armor"] = {
238978,
},
["Ensemble: Gladiator's Chain Armor"] = {
238979,
},
["Ensemble: Gladiator's Ringmail Armor"] = {
238980,
},
["Ensemble: Gladiator's Scaled Armor"] = {
238981,
},
["Ensemble: Gladiator's Dreadplate Armor"] = {
238982,
},
["Ensemble: Gladiator's Plate Armor"] = {
238983,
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
238991,
},
["Vrykul Rage"] = {
238992,
},
["Death FX"] = {
238993,
288542,
288556,
},
["Withering Felfire"] = {
238994,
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
239006,
239007,
239014,
239015,
288572,
312855,
343090,
364447,
409126,
1249584,
1249585,
1267201,
1268666,
1295191,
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
239013,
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
["Arsenal: Gladiator's Weapons"] = {
239038,
},
["Arsenal: Merciless Gladiator's Weapons"] = {
239039,
},
["Arsenal: Vengeful Gladiator's Weapons"] = {
239040,
},
["Arsenal: Brutal Gladiator's Weapons"] = {
239041,
},
["Concordance of the Legionfall"] = {
239042,
242583,
242584,
242586,
243096,
},
["Arsenal: Savage Gladiator's Weapons"] = {
239043,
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
["Obsidian Krolusk"] = {
239049,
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
239069,
239071,
248801,
},
["Lasan, Mayla & Commander Stage 9 Eliminate Conversation"] = {
239073,
},
["Shadow Conduit"] = {
239084,
239085,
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
["Throw Arcane Tome"] = {
239101,
239113,
240429,
242836,
242837,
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
239135,
239136,
239144,
},
["Felessence"] = {
239137,
},
["Felessence Upgrade"] = {
239138,
239139,
239140,
239141,
},
["Book of Eternal Winter"] = {
239145,
239156,
242838,
},
["Throw Frost Tome"] = {
239146,
240380,
240384,
242839,
},
["Thisalee Return to Shrine"] = {
239148,
239241,
},
["Spontaneous Fragmentation"] = {
239153,
239158,
239159,
241697,
241728,
},
["Gravity Squeeze"] = {
239154,
239155,
},
["Fel Dissolve Out"] = {
239160,
254220,
257307,
1242968,
},
["Tome of Everlasting Silence"] = {
239161,
239162,
240556,
242840,
},
["Throw Silence Tome"] = {
239163,
240554,
242841,
},
["Choose Book"] = {
239165,
},
["\"Nature's Advance\" Accepted"] = {
239170,
},
["Molten Fel"] = {
239172,
239178,
240249,
240363,
240364,
241556,
241557,
250907,
},
["Apply Moonglade Combat Phase"] = {
239174,
},
["Extracting"] = {
239181,
239183,
239195,
251866,
301058,
311512,
311513,
363865,
385032,
400315,
400841,
407051,
407054,
412603,
412604,
435110,
1219044,
1219046,
},
["Cosmetic Fire Patch Visual"] = {
239182,
},
["Unstitching"] = {
239184,
239186,
},
["Dyeing"] = {
239185,
},
["Repairing"] = {
239187,
239189,
250209,
258877,
272322,
272811,
272813,
279604,
286562,
287523,
289067,
289068,
289069,
289070,
291491,
293702,
313599,
314204,
316364,
316372,
316373,
316374,
316375,
317723,
320080,
323768,
333306,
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
404322,
407181,
412192,
412197,
412228,
412563,
412564,
429256,
445817,
450541,
459302,
459305,
459308,
459309,
459310,
472378,
1226292,
1241817,
1268929,
1271768,
},
["Polishing"] = {
239188,
258630,
},
["Disassembling"] = {
239190,
239194,
303378,
304000,
},
["Hammersmithing"] = {
239191,
239192,
239193,
},
["Oiling"] = {
239196,
468258,
},
["Re-Stitching"] = {
239197,
},
["Lingering Darkness"] = {
239212,
420588,
442577,
442580,
442581,
457056,
457273,
1280075,
},
["Fel Combustion"] = {
239213,
},
["Blinding Glare"] = {
239215,
239217,
239232,
},
["Teleport to the Super Secret Cave"] = {
239218,
},
["Teleport Out of Super Secret Cave"] = {
239219,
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
239235,
239236,
239237,
239238,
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
239253,
239254,
239256,
244856,
250723,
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
["Lunar Fire"] = {
239264,
},
["Venom Storm"] = {
239265,
239266,
239268,
239269,
1309418,
},
["Flaming Detonation"] = {
239267,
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
["Roaring Torrent"] = {
239277,
239279,
},
["Viscous Webs"] = {
239278,
239281,
},
["Throw Globule"] = {
239284,
239286,
},
["Burning Strands"] = {
239288,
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
["Drenching Punch"] = {
239310,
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
["Infernal Blast"] = {
239330,
},
["Filter Fel"] = {
239331,
},
["Banish Nightmares"] = {
239334,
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
["Anguished Outburst"] = {
239358,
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
239362,
239369,
239375,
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
["Pangs of Guilt"] = {
239401,
},
["Stinging Vortex"] = {
239402,
239405,
239406,
240919,
240920,
240922,
242482,
},
["Healing Swell"] = {
239404,
239455,
239456,
239909,
},
["Light-Touched"] = {
239408,
},
["Celumbra, the Night's Dichotomy"] = {
239412,
},
["The Sentinel's Eternal Refuge"] = {
239413,
241331,
241846,
},
["Vigilance Perch"] = {
239414,
241332,
242066,
},
["Rethu's Incessant Courage"] = {
239415,
241330,
242597,
242599,
242601,
},
["Thunderaan Kill Credit"] = {
239416,
},
["Black Winds"] = {
239417,
239418,
241988,
242002,
242008,
242017,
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
239439,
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
239595,
239640,
239641,
239896,
},
["Freezing Gale"] = {
239451,
239452,
239527,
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
["Conjure Vision Guide"] = {
239466,
},
["Sandstorm Cyclone - Random"] = {
239467,
},
["Language Aura"] = {
239470,
},
["Rohash Kill Credit"] = {
239472,
},
["Release Your Spirit"] = {
239475,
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
["Chaotic Eruption"] = {
239486,
241004,
241005,
245017,
},
["Wolf  Eating"] = {
239490,
},
["Scenario Quest Available"] = {
239493,
},
["Plague Fang"] = {
239504,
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
["Call Infernal"] = {
239546,
414748,
},
["Call Voidwalker"] = {
239547,
},
["Prepared Ingredients"] = {
239550,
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
["Fel Geyser Pool"] = {
239562,
},
["Demonic Insight"] = {
239564,
},
["Death Knight Mount Scenario 1 Exit"] = {
239571,
},
["Met Up With Thisalee"] = {
239572,
},
["Fel Energy Globe"] = {
239574,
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
["Summon All-Seeing Eye"] = {
239623,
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
239757,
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
239657,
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
239666,
256899,
},
["Enkindler's Curse"] = {
239667,
239670,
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
433170,
433650,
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
239694,
239768,
239771,
},
["Soul Wrap"] = {
239697,
},
["Dark Mark"] = {
239739,
239742,
239819,
239824,
239825,
239828,
240398,
256915,
341900,
341903,
},
["Nihil Blast"] = {
239746,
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
239761,
239762,
239788,
239789,
239791,
239792,
239793,
239794,
246655,
246663,
246676,
249968,
249969,
249970,
250910,
},
["Axe React"] = {
239758,
},
["Send Blood DK - Kil'jaeden Defeated Event"] = {
239764,
},
["Blue Qiraji War Tank"] = {
239766,
},
["Red Qiraji War Tank"] = {
239767,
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
["Fel Pounce"] = {
239780,
239783,
},
["Essence Blast"] = {
239781,
},
["Great Swipe"] = {
239782,
},
["Trash Add - Summon Cosmetic"] = {
239784,
},
["Demonic Obelisk"] = {
239785,
239852,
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
["Soulcage Armor"] = {
239808,
},
["Dispelled"] = {
239809,
},
["Therazane Earth Thing"] = {
239815,
239831,
239832,
},
["Festering Beak"] = {
239817,
},
["Death Knight Mount Scenario 2"] = {
239820,
},
["Desecrated Runeblast"] = {
239821,
239836,
},
["Tattered Felbat Wings"] = {
239826,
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
["Fulminating Sphere"] = {
239871,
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
242670,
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
239905,
242065,
},
["Storm Brew Grenades"] = {
239906,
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
["Corruptive Burn"] = {
239940,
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
["Fel brew Empowerment"] = {
239959,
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
["Campaign Cooldown"] = {
239972,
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
240000,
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
["Howl from Beyond"] = {
240009,
},
["Banishing"] = {
240010,
},
["Broken Shore - Cosmetic - Army of the Dead - 2 - Periodic Effect"] = {
240011,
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
["Legionfall  Insignia"] = {
240039,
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
["Ley Bolt"] = {
240050,
},
["7.2 PVP Weekly Quest - Bonus Roll Loot - Arena (10v10)"] = {
240051,
},
["7.2 PVP Weekly Quest - Bonus Roll Prompt - Arena (10v10)"] = {
240052,
},
["Fulminating Lasher"] = {
240054,
},
["Turn Gold Light On"] = {
240055,
},
["Succulent Secretion"] = {
240061,
240063,
240065,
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
240094,
241430,
},
["Searing Curse"] = {
240100,
},
["Weariness"] = {
240102,
},
["Chaos Visions"] = {
240103,
240104,
},
["Plague Volley"] = {
240110,
240115,
369135,
369158,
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
["Domination Portal"] = {
240123,
},
["Antaen Reaction"] = {
240124,
},
["Dark Brand"] = {
240127,
},
["Follower Join Party"] = {
240128,
},
["Shadow Brand"] = {
240131,
297054,
297146,
297148,
310024,
310025,
319304,
319305,
},
["Dust"] = {
240139,
240140,
240141,
246032,
249989,
},
["Magni Conversation"] = {
240143,
240289,
240291,
240292,
240557,
243522,
},
["Nugget"] = {
240144,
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
["Enter Broken Shore Scenario"] = {
240156,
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
240165,
325222,
342600,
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
443046,
},
["Summon Fel Spreader"] = {
240194,
240195,
},
["Summon Felbound Spirit"] = {
240201,
},
["Fel Volley"] = {
240205,
240206,
240208,
251408,
},
["Ride Daumyr"] = {
240211,
},
["Chaos Flames"] = {
240213,
},
["Squelch Fel Reaver Warning Sound"] = {
240214,
},
["Loa Visual - Gold"] = {
240215,
},
["Create Wisp-Touched Elderhide"] = {
240220,
},
["Something's Fishy (HIDDEN)"] = {
240223,
},
["Use Hrul's Dwelling"] = {
240234,
},
["Blinding Rage"] = {
240236,
},
["Play Scene: Village Intro"] = {
240239,
},
["Blinding Rage - Light Fog"] = {
240241,
},
["Blinding Rage - Medium Fog"] = {
240242,
},
["Blinding Rage - Heavy Fog"] = {
240243,
},
["Transform: Red Dragon"] = {
240244,
},
["Aegwynn's Ward Visual"] = {
240255,
249136,
249161,
},
["Capture Owl"] = {
240257,
},
["Incinerate Wounds"] = {
240259,
},
["Sanctum Infiltrated Conversation"] = {
240260,
},
["Cosmetic Water Entrance"] = {
240261,
},
["Summon Fel Succubus"] = {
240263,
},
["Summon Shadow Succubus"] = {
240266,
},
["Iceburg Scene Kill Credit"] = {
240267,
},
["Orb of the Fel Temptress"] = {
240268,
},
["Grimoire of the Shadow Succubus"] = {
240271,
240272,
},
["Apocalypse Drive"] = {
240277,
244152,
253300,
},
["Captured Spirit of the Father of Owls"] = {
240284,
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
["Greater Domination Portal"] = {
240297,
},
["Summon Than'otalion"] = {
240298,
},
["Firestorm Portal"] = {
240299,
},
["Greater Firestorm Portal"] = {
240300,
},
["Summon Skulguloth"] = {
240301,
},
["Carnage Portal"] = {
240302,
},
["Greater Carnage Portal"] = {
240303,
},
["Summon General Xillious"] = {
240304,
},
["Warbeast Portal"] = {
240305,
},
["Greater Warbeast Portal"] = {
240306,
},
["Summon An'thyna"] = {
240307,
},
["Engineering Portal"] = {
240308,
},
["Greater Engineering Portal"] = {
240309,
},
["Summon Fel Obliterator"] = {
240310,
},
["Torment Portal"] = {
240311,
},
["Greater Torment Portal"] = {
240312,
},
["Summon Illisthyndria"] = {
240313,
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
["Fel Stab"] = {
240323,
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
["Create Hammer of Forgotten Heroes"] = {
240353,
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
["Create Prime Wardenscale"] = {
240386,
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
["Cosmetic - Vision Orb State"] = {
240392,
},
["Escort Trigger 01"] = {
240399,
},
["Rotten Core"] = {
240400,
240401,
240403,
240404,
},
["Sparkling"] = {
240402,
245987,
},
["Generic Retrigger"] = {
240405,
},
["Escort Trigger 02"] = {
240409,
},
["AI Gulch"] = {
240424,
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
240439,
242942,
242944,
243107,
1266486,
},
["Warn Players of Incoming Murloc Adds"] = {
240440,
},
["Magni Cosmetic"] = {
240441,
240442,
},
["Explosives"] = {
240444,
243110,
243175,
243180,
341671,
},
["Defiled Waterbolt"] = {
240451,
},
["Ready to Fly to the Legion Ship"] = {
240452,
240610,
},
["Briny Barrel"] = {
240453,
240454,
},
["Haunting Wail"] = {
240460,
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
["Imp Vomit"] = {
240468,
},
["Teach Taxi Node: Vindicaar"] = {
240469,
},
["Egg-Sploder"] = {
240472,
240473,
240490,
240519,
243660,
},
["Flight Path: Exodar -> Broken Village"] = {
240474,
},
["Waterball"] = {
240478,
247041,
257968,
258050,
},
["Ride Waterslide"] = {
240482,
},
["Identify Legendary"] = {
240485,
240487,
240508,
240509,
240510,
240511,
240512,
240513,
240514,
240515,
240516,
240518,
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
["Sticky Caveslime"] = {
240498,
},
["Ping Passing Villagers - 3"] = {
240500,
},
["Place Bomb"] = {
240502,
240697,
},
["AI Gulch Start"] = {
240504,
},
["AI Gulch Stop"] = {
240505,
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
240532,
},
["Mega Beam"] = {
240533,
},
["Generic - Spawn Alpha (70%)"] = {
240534,
},
["Aggressive Mrrgrlrgr"] = {
240540,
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
["Embrace of the Tides"] = {
240599,
240604,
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
["Tainted Matrix"] = {
240623,
240631,
240675,
240746,
240748,
240758,
240760,
},
["Expulsion of Anger"] = {
240624,
},
["Blessing of Rezan"] = {
240625,
271726,
},
["Glob"] = {
240626,
},
["Brute Stomp"] = {
240627,
},
["Brute Shout"] = {
240632,
},
["Rain of Fel"] = {
240637,
240642,
240652,
248326,
248329,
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
240690,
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
["Fires of Doom"] = {
240696,
240702,
240703,
240799,
},
["Bird Summoned Khadgar Conversation"] = {
240699,
},
["Teleporter Activation Sequence"] = {
240708,
},
["Smelly's Luckydo"] = {
240713,
},
["Chest of the Foregone"] = {
240716,
},
["Gloves of the Foregone"] = {
240717,
},
["Helm of the Foregone"] = {
240718,
},
["Leggings of the Foregone"] = {
240719,
},
["Shoulders of the Foregone"] = {
240720,
},
["Cloak of the Foregone"] = {
240721,
},
["Warn Players of Incoming Murlocs"] = {
240724,
},
["Aqueous Burst Immunity"] = {
240726,
},
["Norgabbon's Totem of Tectonic Fury"] = {
240729,
},
["Polymorph Bomb"] = {
240735,
240737,
418585,
418589,
418591,
418614,
418717,
418720,
418740,
418757,
421541,
425410,
427258,
427259,
427262,
429121,
429123,
},
["Hand of Arax'ath"] = {
240736,
240750,
240751,
240752,
240753,
},
["Mephistroth Dissolve Out"] = {
240738,
241909,
243384,
},
["Tectonic Fury"] = {
240739,
240740,
240755,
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
240764,
240767,
240769,
240829,
240830,
240831,
},
["Warn Players of Incoming Naga"] = {
240765,
},
["Dissonant Magic"] = {
240766,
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
["Ban-Fu, Cub of Ban-Lu"] = {
240794,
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
["Enchanted Bobber"] = {
240800,
},
["Demon Noggin"] = {
240801,
},
["Floating Totem"] = {
240802,
},
["Carved Wooden Helm"] = {
240803,
},
["Replica Gondola"] = {
240804,
},
["Stage 5 - Illidan's Arrival"] = {
240805,
},
["Face of the Forest"] = {
240806,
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
["Wall of Doom"] = {
240846,
240847,
240848,
240849,
241298,
241299,
241300,
241301,
},
["Splashes"] = {
240850,
},
["Sentinax Destruction Zone"] = {
240852,
240865,
},
["Master Bu"] = {
240853,
},
["Flail Applicator"] = {
240856,
240863,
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
252925,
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
240890,
240893,
240925,
241000,
},
["Master Bu Snow"] = {
240896,
},
["Awaken!"] = {
240897,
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
333020,
416882,
},
["Fel Fog"] = {
240907,
},
["Armageddon Blast"] = {
240908,
},
["Armageddon Hail"] = {
240911,
240912,
240915,
240916,
},
["Lunar Ghost Trash Mount"] = {
240917,
},
["Umbra Ghost Trash Mount"] = {
240918,
},
["Fel Growth"] = {
240924,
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
["Burning Slice"] = {
240935,
},
["Bloodstrike"] = {
240936,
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
240966,
},
["Electroport"] = {
240967,
240969,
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
["Teleport: Cathedral of Eternal Night"] = {
240988,
},
["Heavily Augmented"] = {
240989,
},
["Teleport: Tomb of Sargeras"] = {
240991,
},
["Teleport: Harjatan the Bludger"] = {
240992,
},
["Teleport: Mistress Sassz'ine"] = {
240993,
},
["Teleport: Sisters of the Moon"] = {
240994,
},
["Teleport: The Desolate Host"] = {
240995,
},
["Teleport: Demonic Inquisition"] = {
240996,
},
["Teleport: Maiden of Vigilance"] = {
240997,
},
["Teleport: Fallen Avatar"] = {
240998,
},
["Teleport: Kil'jaeden"] = {
240999,
},
["Domatrax Dissolve In"] = {
241001,
},
["Release Sha"] = {
241003,
241061,
},
["Infuse"] = {
241007,
319481,
320467,
323924,
344528,
387618,
387619,
454691,
1264047,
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
241015,
243389,
243390,
253235,
253236,
253509,
253510,
404747,
404748,
404750,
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
241032,
},
["Carousel Ride Cheer - Stop"] = {
241035,
},
["Lunar Blast"] = {
241043,
},
["Toroidal Detonation"] = {
241044,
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
241057,
241058,
241059,
241060,
},
["Release Sha - Summon Sha"] = {
241063,
},
["Golden Retriever"] = {
241072,
},
["Velen's Flight Orb"] = {
241078,
},
["Pit Spawn"] = {
241081,
},
["Khadgar's Flight Disk"] = {
241084,
},
["Fel Torment"] = {
241087,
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
["Fel  Whirlwind"] = {
241096,
},
["Moon Strike"] = {
241097,
241104,
241105,
241155,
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
["Fel Fang"] = {
241106,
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
241169,
},
["Lunar Bomb"] = {
241170,
241171,
241172,
},
["Umbra Cleave"] = {
241173,
},
["Astral Leap"] = {
241174,
},
["Astral Wound"] = {
241175,
},
["Grand Cleave"] = {
241179,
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
241191,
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
["Grace of Elune"] = {
241204,
241206,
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
["Astral Shot"] = {
241213,
},
["Static Orb"] = {
241215,
265482,
265493,
265495,
286833,
286838,
303375,
},
["Play Scene: Exodar Arrives"] = {
241217,
},
["Static Zone"] = {
241220,
},
["Empowered Felblast"] = {
241233,
241242,
241244,
241250,
241255,
241256,
},
["Darkening Shot"] = {
241234,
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
["Frost-Fingered Fear"] = {
241254,
241258,
},
["Degradation of the Black Harvest"] = {
241257,
},
["Lingering Mist"] = {
241259,
241261,
},
["Enlistment Bonus"] = {
241260,
},
["Shocking Squall"] = {
241263,
241265,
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
["Cry of the Damned"] = {
241275,
363179,
},
["Champion: The Great Akazamzarak"] = {
241277,
},
["Soulsunder"] = {
241280,
},
["Mist Filled Pool"] = {
241281,
241286,
},
["Silence Akazamzarak"] = {
241282,
241493,
},
["Un-silence Akazamzarak"] = {
241283,
},
["Mist Filled Pools"] = {
241289,
},
["Fel Gout"] = {
241294,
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
241312,
},
["Soul Crash"] = {
241310,
},
["Spirit Chain Volley"] = {
241311,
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
241334,
242600,
},
["Exterminators: Warning"] = {
241338,
},
["Bile Spew"] = {
241343,
241344,
316254,
316257,
},
["Cleansing Blast"] = {
241345,
},
["Deafening Wail"] = {
241347,
241348,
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
["Mass Curse of Exhaustion"] = {
241354,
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
241367,
241385,
360284,
360287,
360288,
362711,
366629,
366631,
366632,
},
["Tears Placed VO"] = {
241368,
241370,
},
["Tidestone Placed VO"] = {
241372,
241373,
},
["Luminescent Barrier"] = {
241374,
241379,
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
["Slag Boulder"] = {
241390,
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
["7.2 Broken Shore - Buildings - Command Center - Buff - Follower Token - Tracking Quest"] = {
241421,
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
241454,
243785,
},
["Stand at Attention"] = {
241457,
474053,
},
["Unstable Nether Portal Activated"] = {
241467,
},
["Reconstitution Matrix"] = {
241468,
241469,
},
["Felfire Boulder"] = {
241473,
241475,
241477,
241502,
241523,
243570,
},
["Deep Crack"] = {
241474,
},
["Steam Elemental"] = {
241478,
},
["Summon Steam Elemental"] = {
241480,
361083,
361123,
},
["Burst of Steam"] = {
241481,
241485,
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
["Drain Nether"] = {
241495,
},
["Felfire Missiles"] = {
241497,
241498,
241503,
241506,
241507,
241508,
253912,
253914,
},
["Felstorm Breach"] = {
241499,
241500,
},
["Adherent Fragment"] = {
241505,
241510,
},
["Deploy Reconstitution Matrix"] = {
241512,
},
["Put a Ring On It"] = {
241519,
},
["Frenzy Check"] = {
241520,
},
["Harrowing Reconstitution"] = {
241521,
},
["Crystal Spike Check"] = {
241522,
},
["Explosive Anguish"] = {
241524,
},
["Objective Complete: Lady Katherine's Court"] = {
241525,
},
["Teleport to Tol Dagor"] = {
241526,
},
["Arsenal: Cataclysmic Gladiator's Weapons"] = {
241527,
},
["Arsenal: Deadly Gladiator's Weapons"] = {
241528,
},
["Arsenal: Furious Gladiator's Weapons"] = {
241529,
},
["Arsenal: Hateful Gladiator's Weapons"] = {
241530,
},
["Arsenal: Relentless Gladiator's Weapons"] = {
241531,
},
["Arsenal: Ruthless  Gladiator's Weapons"] = {
241532,
},
["Arsenal: Vicious Gladiator's Weapons"] = {
241533,
},
["Arsenal: Wrathful Gladiator's Weapons"] = {
241534,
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
241544,
243388,
253232,
306756,
306758,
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
241567,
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
["Rotten Emission"] = {
241603,
},
["Cosmetic - Velen's Staff"] = {
241605,
},
["Crescendo"] = {
241606,
328214,
328217,
330723,
336161,
336162,
336396,
336444,
341662,
341663,
351734,
},
["Searing Presence"] = {
241607,
241609,
251800,
251801,
251802,
1258480,
1258481,
1258482,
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
["Approaching Doom"] = {
241622,
},
["Blistering Energy"] = {
241625,
241626,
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
241638,
241639,
241641,
241642,
242699,
242700,
},
["Mod Scale -40% to -60%"] = {
241643,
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
241663,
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
["Splashing Waters"] = {
241680,
},
["Alturus Credit"] = {
241692,
},
["Protection of the Court"] = {
241695,
241699,
},
["Event Start"] = {
241696,
},
["Purge Arcane"] = {
241700,
},
["Shadowsoul"] = {
241701,
241718,
},
["Destabilized Shadowsoul"] = {
241702,
242074,
},
["_JKL - Search Test word1word2"] = {
241707,
},
["Anger Field"] = {
241709,
},
["Water Stone"] = {
241710,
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
["Jormog's Fury"] = {
241719,
},
["Illidan's Sightless Gaze"] = {
241721,
},
["PTR Flying Cheat"] = {
241726,
},
["Ravaged Soul"] = {
241729,
},
["Lasan & Mayla Stage 5 Escort Conversation pt 2"] = {
241730,
},
["Heroic Trigger Mistress Speaking to Naga"] = {
241736,
},
["Curse of Gul'dan"] = {
241742,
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
241765,
241770,
241771,
},
["Cursed Sight"] = {
241768,
},
["Unearthy Howl"] = {
241772,
},
["Fel-Touched Fangs"] = {
241778,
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
["Cosmetic - Nightmare State"] = {
241782,
245004,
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
["Choking Shadow"] = {
241822,
},
["Console Scene Active"] = {
241823,
},
["Talanji's Guidance"] = {
241824,
241827,
242590,
},
["Trampling Stomp"] = {
241828,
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
["Wafting Filth"] = {
241837,
241838,
243777,
},
["Valkyra Aspirant Spawn"] = {
241839,
},
["On Stage"] = {
241844,
243100,
243530,
},
["Dream Sedation Protocol"] = {
241845,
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
["Summon Burrowed Worm"] = {
241893,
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
["Summon Shadowsoul"] = {
241901,
},
["Shadowsoul Warning Visual"] = {
241905,
},
["Eye of the Kirin Tor"] = {
241910,
241911,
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
["Bitter Embrace"] = {
241924,
},
["Jormog Self Stun"] = {
241925,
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
["Bonechill"] = {
241943,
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
["Using Legion Invasion Simulator"] = {
241968,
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
["Cremation Torch"] = {
241992,
250353,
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
["Shadowfrost Nova"] = {
242021,
242023,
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
["Summon Shadow Reflection: Erupting"] = {
242032,
},
["Caustic Spittle"] = {
242033,
256362,
276945,
276946,
294552,
294553,
308932,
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
["Son of Skum"] = {
242047,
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
242069,
242077,
309817,
309821,
309826,
},
["Spirit Owl Form"] = {
242070,
242072,
242105,
242110,
},
["Imps!"] = {
242071,
242073,
242075,
253692,
253693,
253696,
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
242145,
},
["Luis - Test 01"] = {
242104,
},
["Luis' Test Spell - Eyes"] = {
242106,
},
["7.2 Follower Equipment - All - Legendary - Order Hall Resources Artifact Power"] = {
242121,
},
["7.2 Follower Equipment - All - Legendary - Success Chance Bonus vs Hazard"] = {
242122,
},
["7.2 Follower Equipment - All - Legendary - Success Chance Bonus vs Minions"] = {
242123,
},
["7.2 Follower Equipment - All - Legendary - Success Chance Bonus vs Spells"] = {
242124,
},
["7.2 Follower Equipment - All - Legendary - Success Chance Mission Duration"] = {
242125,
},
["7.2 Follower Equipment - All - Legendary - World Quest Gold Artifact Power"] = {
242126,
},
["Title Card"] = {
242127,
},
["7.2 Follower Equipment - All - Legendary - World Quest Gold Order Hall Resources"] = {
242128,
},
["7.2 Follower Equipment - Warrior - Purple - Troop Affinity C"] = {
242131,
},
["7.2 Follower Equipment - Warlock - Purple - Troop Affinity C"] = {
242132,
},
["7.2 Follower Equipment - Shaman - Purple - Troop Affinity C"] = {
242133,
},
["7.2 Follower Equipment - Rogue - Purple - Troop Affinity C"] = {
242134,
},
["7.2 Follower Equipment - Priest - Purple - Troop Affinity C"] = {
242135,
},
["7.2 Follower Equipment - Paladin - Purple - Troop Affinity C"] = {
242136,
},
["7.2 Follower Equipment - Monk - Purple - Troop Affinity C"] = {
242137,
},
["7.2 Follower Equipment - Mage - Purple - Troop Affinity C"] = {
242138,
},
["7.2 Follower Equipment - Hunter - Purple - Troop Affinity C"] = {
242139,
},
["7.2 Follower Equipment - Druid - Purple - Troop Affinity C"] = {
242140,
},
["7.2 Follower Equipment - Demon Hunter - Purple - Troop Affinity C"] = {
242141,
},
["7.2 Follower Equipment - Death Knight - Purple - Troop Affinity C"] = {
242142,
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
["_JKL - Movement Test - Watcher"] = {
242150,
},
["Caustic Burst"] = {
242153,
242156,
242157,
242161,
242162,
1318849,
1318850,
1318851,
},
["Hybrid Kinship"] = {
242155,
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
["Sweeping Light"] = {
242185,
250340,
},
["Hit Stalactite"] = {
242187,
243674,
243692,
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
242207,
242209,
},
["Infernal Cinders"] = {
242215,
242218,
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
["Sigil of Versatility"] = {
242230,
},
["Item - Druid T20 Balance 2P Bonus"] = {
242231,
},
["Astral Acceleration"] = {
242232,
1299499,
1299500,
1299501,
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
["Deadly Presence"] = {
242247,
},
["Item - Mage T20 Fire 2P Bonus"] = {
242249,
},
["Item - Mage T20 Fire 4P Bonus"] = {
242250,
},
["Critical Massive"] = {
242251,
},
["Item - Mage T20 Frost 2P Bonus"] = {
242252,
},
["Frozen Mass"] = {
242253,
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
["Avenger's Protection"] = {
242265,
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
471363,
1277558,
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
["Demonic Speed"] = {
242292,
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
["Sable Ruinstrider"] = {
242305,
},
["Molten Chaos"] = {
242306,
242308,
242309,
},
["Activate Fake Exodar Device"] = {
242310,
},
["Salty Barrage"] = {
242311,
242312,
242314,
},
["Item - Druid T20 Restoration 4P Bonus"] = {
242313,
},
["Blossoming Efflorescence"] = {
242315,
},
["Spittle"] = {
242324,
},
["Guilty Conscience"] = {
242325,
242327,
424856,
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
["Blazing Lance"] = {
242360,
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
["Portal: Darnassus (Sarah's Test Teleport)"] = {
242365,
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
["Summon Bile Spitter"] = {
242379,
243167,
},
["Highmountain Scene Visual"] = {
242380,
},
["Shadow Winds"] = {
242382,
242388,
271868,
271869,
},
["Cosmetic - Void Shader"] = {
242383,
281446,
},
["Shadow Phase"] = {
242392,
},
["Flame Barrier"] = {
242393,
426990,
467655,
467657,
},
["Void Exhaust"] = {
242397,
242466,
},
["Brawl Quest Marker"] = {
242399,
},
["Ensemble: Elite Cruel Gladiator's Dreadplate Set"] = {
242408,
242409,
},
["Ensemble: Cruel Gladiator's Dreadplate Set"] = {
242410,
242411,
},
["Ensemble: Elite Cruel Gladiator's Felskin Armor"] = {
242412,
242413,
},
["Ensemble: Cruel Gladiator's Felskin Armor"] = {
242414,
242415,
},
["Ensemble: Elite Cruel Gladiator's Dragonhide Armor"] = {
242416,
242417,
},
["Ensemble: Cruel Gladiator's Dragonhide Armor"] = {
242418,
242419,
},
["Ensemble: Elite Cruel Gladiator's Chain Armor"] = {
242420,
242421,
},
["Ensemble: Cruel Gladiator's Chain Armor"] = {
242422,
242423,
},
["Ensemble: Elite Cruel Gladiator's Silk Armor"] = {
242424,
242425,
},
["Ensemble: Cruel Gladiator's Silk Armor"] = {
242426,
242427,
},
["Ensemble: Elite Cruel Gladiator's Ironskin Armor"] = {
242428,
242429,
},
["Ensemble: Cruel Gladiator's Ironskin Armor"] = {
242430,
242431,
},
["Ensemble: Elite Cruel Gladiator's Scaled Set"] = {
242432,
242433,
},
["Ensemble: Cruel Gladiator's Scaled Set"] = {
242434,
242435,
},
["Ensemble: Elite Cruel Gladiator's Satin Armor"] = {
242436,
242437,
},
["Ensemble: Cruel Gladiator's Satin Armor"] = {
242438,
242439,
},
["Ensemble: Elite Cruel Gladiator's Leather Armor"] = {
242440,
242441,
},
["Ensemble: Cruel Gladiator's Leather Armor"] = {
242442,
242443,
},
["Ensemble: Elite Cruel Gladiator's Ringmail Armor"] = {
242444,
242445,
},
["Ensemble: Cruel Gladiator's Ringmail Armor"] = {
242446,
242447,
},
["Ensemble: Elite Cruel Gladiator's Felweave Armor"] = {
242448,
242449,
},
["Ensemble: Cruel Gladiator's Felweave Armor"] = {
242450,
242451,
},
["Ensemble: Elite Cruel Gladiator's Plate Set"] = {
242452,
242453,
},
["Ensemble: Cruel Gladiator's Plate Set"] = {
242454,
242455,
},
["Expel Shadows Ended Convo"] = {
242456,
},
["Expel Shadows Started Convo 01"] = {
242457,
},
["Ocean's Embrace"] = {
242459,
242460,
242461,
242462,
242463,
242464,
242465,
242467,
242474,
303301,
},
["Spit Bile"] = {
242468,
242472,
242566,
},
["Animal Biscuit"] = {
242473,
},
["Exude Shadow"] = {
242475,
242476,
},
["Fel Petal Oil"] = {
242477,
},
["Glaring Bolt"] = {
242481,
},
["Overspark Talking Head"] = {
242483,
242484,
},
["Poisoning Strike"] = {
242488,
257436,
257437,
},
["Cry of the Lost Souls"] = {
242494,
},
["Ceaseless Toxin"] = {
242497,
},
["Ensemble: Cruel Combatant's Dreadplate Set"] = {
242498,
242499,
},
["Ensemble: Cruel Combatant's Felskin Armor"] = {
242500,
242501,
},
["Ensemble: Cruel Combatant's Dragonhide Armor"] = {
242502,
242503,
},
["Ensemble: Cruel Combatant's Chain Armor"] = {
242504,
242505,
},
["Ensemble: Cruel Combatant's Silk Armor"] = {
242506,
242507,
},
["Ensemble: Cruel Combatant's Ironskin Armor"] = {
242508,
242509,
},
["Ensemble: Cruel Combatant's Scaled Set"] = {
242510,
242511,
},
["Ensemble: Cruel Combatant's Satin Armor"] = {
242512,
242513,
},
["Ensemble: Cruel Combatant's Leather Armor"] = {
242514,
242515,
},
["Ensemble: Cruel Combatant's Ringmail Armor"] = {
242516,
242517,
},
["Ensemble: Cruel Combatant's Felweave Armor"] = {
242518,
242519,
},
["Ensemble: Cruel Combatant's Plate Set"] = {
242520,
242521,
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
242524,
242525,
246560,
251526,
251531,
275621,
279897,
1233592,
1233594,
1233595,
1233596,
1261118,
},
["Rescue Puppies"] = {
242529,
242727,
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
["Void Meld"] = {
242538,
},
["Horde Flag Glow Visual"] = {
242539,
},
["Chalice of Moonlight"] = {
242541,
},
["Lunar Infusion"] = {
242543,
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
242551,
1215355,
1215360,
1215387,
1215388,
1215708,
},
["Blood Prison"] = {
242552,
},
["Umbral Glaive Storm"] = {
242553,
242556,
242561,
364271,
},
["Shattering Umbral Glaives"] = {
242557,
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
["Partial World Shift"] = {
242569,
},
["Spectral Owl"] = {
242570,
},
["Spectral Bolt"] = {
242571,
255999,
270493,
315076,
318773,
388741,
1295122,
1295125,
},
["Immolation Orb"] = {
242574,
242576,
242577,
242578,
},
["Kill Credit - Examine Crystal"] = {
242579,
},
["Escaping Imp"] = {
242587,
242588,
242589,
242594,
},
["Escaping Felstalker"] = {
242591,
242592,
242593,
},
["Demon Escape"] = {
242595,
252309,
},
["Arkhaan Talking Heads"] = {
242596,
},
["Nethercluster"] = {
242598,
242627,
},
["Greater Legionfall Insignia"] = {
242603,
},
["Demonic Vigor"] = {
242611,
242612,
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
["Grace of the Creators"] = {
242616,
242617,
},
["Bulwark of Grace"] = {
242618,
},
["Cleansing Matrix"] = {
242619,
},
["Guiding Hand"] = {
242622,
248747,
},
["Fruitful Machinations"] = {
242623,
},
["Cunning of the Deceiver"] = {
242628,
242629,
242630,
},
["Sickly Fixate Hidden Aura"] = {
242631,
},
["Stolen Warriors Visible"] = {
242634,
},
["Strength of Will"] = {
242640,
242642,
317138,
},
["Overwhelming Anguish"] = {
242641,
},
["Fevered Touch"] = {
242650,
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
["Bloopy"] = {
242666,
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
242689,
255460,
},
["Void Effusion"] = {
242691,
242692,
},
["Dispel Shadows"] = {
242695,
},
["Empowered Breath of Fire"] = {
242698,
},
["Mindshear"] = {
242704,
243289,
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
242710,
242713,
},
["Holy Flare"] = {
242715,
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
["Dread Scream"] = {
242724,
303543,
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
1264205,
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
242757,
},
["Spawn Cosmetic"] = {
242755,
253695,
253756,
275412,
420106,
},
["Lumbering Crash"] = {
242760,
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
["Kul Tiras Zone Choice"] = {
242771,
},
["Vile Roots"] = {
242772,
242779,
242792,
333214,
333217,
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
["Sanctified Barrage"] = {
242785,
242786,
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
["Echo of Ohn'ara"] = {
242798,
},
["Nightborne Hunters"] = {
242802,
242803,
242804,
},
["Illusion: Demonic Tyranny"] = {
242806,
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
["Discover!"] = {
242826,
},
["Dire Thrash"] = {
242828,
},
["Ping Alleria"] = {
242829,
},
["Bulging Fel Sacs"] = {
242830,
},
["Raven's Walk"] = {
242843,
242844,
},
["Void Empowered"] = {
242846,
306733,
424259,
1257582,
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
["The Felstorm"] = {
242873,
},
["Highmountain Elderhorn"] = {
242874,
},
["Wild Dreamrunner"] = {
242875,
},
["Bloody Expulsion"] = {
242877,
1302013,
1302048,
1302695,
},
["Cloudwing Hippogryph"] = {
242881,
},
["Valarjar Stormwing"] = {
242882,
},
["AI Test - Ability Test"] = {
242888,
},
["Vicious War Fox"] = {
242896,
242897,
},
["Shadow Burst Volley"] = {
242901,
},
["Kil'jaden Intro Conversation"] = {
242902,
},
["Arc Fury"] = {
242903,
242905,
},
["Infernal Cosmetics"] = {
242907,
},
["Drum Sticks"] = {
242908,
},
["Deviate Spores"] = {
242916,
},
["Searing Beam"] = {
242918,
242920,
1294422,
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
294043,
294047,
306920,
308079,
349098,
373011,
373785,
397488,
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
["Empowered Corruption"] = {
242954,
318970,
},
["Demon Bolt"] = {
242955,
418539,
},
["Greater Drain Soul"] = {
242956,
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
242982,
243869,
243886,
243889,
},
["Magical Saucer"] = {
242975,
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
["Riddler's Mind-Worm"] = {
243025,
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
["Salt-Hardened Shell"] = {
243055,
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
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
