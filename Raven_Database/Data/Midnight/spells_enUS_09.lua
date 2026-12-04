local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Soulblaze"] = {
189536,
189944,
189945,
},
["Sow Field"] = {
189542,
},
["Banner Visual"] = {
189543,
},
["Soul Eruption"] = {
189545,
189546,
205101,
205102,
236158,
236160,
266187,
270617,
340683,
},
["Devouring Spirit"] = {
189551,
},
["Unstable Shell"] = {
189552,
426351,
},
["Consuming Pain"] = {
189554,
189555,
},
["Vampiric Cleave"] = {
189557,
198894,
204947,
217134,
222165,
224008,
249226,
},
["Skoller's Bag of Squirrel Treats"] = {
189561,
189656,
189837,
},
["Torpor"] = {
189564,
189565,
},
["Empower Construct"] = {
189566,
},
["Torture"] = {
189572,
353682,
356955,
},
["Summon Kirin Tor Platform"] = {
189574,
},
["Ally Shipyard Construction"] = {
189575,
189576,
},
["Horde Shipyard Construction"] = {
189577,
189579,
},
["Summon Kirin Tor Pillar"] = {
189578,
},
["Horde Tanaan Hub Construction"] = {
189580,
189581,
},
["Alliance Tanaan Hub Construction"] = {
189582,
189583,
},
["Alliance Tanaan Invasion"] = {
189584,
189585,
},
["Horde Tanaan Invasion"] = {
189586,
189587,
},
["Raid: Archimonde Intro"] = {
189588,
189589,
189672,
},
["Raid: Archimonde Outro"] = {
189590,
189591,
189790,
},
["Protocol: Peacemaker"] = {
189592,
189593,
},
["Protocol: Destruction"] = {
189594,
},
["Protocol: Crowd Control"] = {
189595,
189596,
},
["Flames of the Forge"] = {
189601,
246645,
246646,
},
["Entrance -> Antechamber"] = {
189610,
},
["Sky Crash"] = {
189613,
},
["BOT - Stat Test 2"] = {
189615,
},
["BUG - effect redorder bug"] = {
189619,
},
["Entrance -> Halls of Blood"] = {
189620,
},
["Leyflame Burner Scene A"] = {
189621,
},
["Leyflame Burner Scene B"] = {
189622,
},
["Leyflame Burner Scene C"] = {
189623,
},
["Leyflame Burner"] = {
189624,
},
["Gorefiend -> Nexus"] = {
189638,
},
["Deceiver's Embrace"] = {
189640,
},
["Entrance -> Nexus"] = {
189647,
},
["Booted to Arena"] = {
189648,
},
["Nexus -> Mannoroth"] = {
189652,
},
["Force Cast - Kick to Arena"] = {
189653,
},
["Khadgar Channel"] = {
189654,
},
["Teleport: Illidari Stand"] = {
189662,
},
["Magic Acorn"] = {
189664,
},
["Entrance -> Mannoroth"] = {
189665,
},
["Entrance -> Black Gate"] = {
189666,
},
["Vrykul Flames"] = {
189667,
},
["Mannoroth -> Black Gate"] = {
189669,
},
["Holding Cell"] = {
189670,
},
["Smolderhide Firewater"] = {
189671,
},
["Zone In Teleport"] = {
189676,
},
["A Murder of Crows (Visuals)"] = {
189681,
},
["A Murder of Crows (Visual 002)"] = {
189682,
},
["Xavius Event TRACKING"] = {
189685,
},
["Harpy Bola"] = {
189689,
189700,
},
["To Skyhorn Tribe"] = {
189692,
},
["Smolderhide Thicket: Force Reaction"] = {
189693,
},
["Warrior Skyjump - Start"] = {
189695,
},
["Bramble Wall"] = {
189696,
},
["Demon Flaming Charge"] = {
189698,
},
["Flaming Explosion"] = {
189699,
},
["Retched Belch"] = {
189707,
197735,
323501,
323503,
},
["Spectral Smite"] = {
189708,
189709,
},
["Cancel/Complete Scene - Magnar Intro"] = {
189718,
},
["Earth Bolt"] = {
189720,
257181,
270453,
275820,
288729,
302275,
321188,
378155,
382249,
385166,
385171,
385652,
395594,
451261,
452888,
1226991,
1241214,
1278990,
1297935,
},
["Magnar Intro Scene"] = {
189721,
},
["Spectral Storm"] = {
189725,
189726,
},
["Demon Hunter Tank"] = {
189728,
},
["Imp Companion Test"] = {
189731,
},
["The Call of Icecrown - Abandon"] = {
189732,
189733,
192442,
},
["Tipping"] = {
189734,
204510,
},
["Vigfus Reveal Scene"] = {
189740,
},
["Cancel/Complete Scene - Vigfus"] = {
189741,
},
["Blessing of the World Tree"] = {
189744,
},
["Natural Mending"] = {
189749,
260386,
260387,
270581,
},
["Absorb Totems"] = {
189751,
},
["Armor of the Ancients"] = {
189754,
},
["Infusion of Nature"] = {
189757,
},
["Essence of Nordrassil"] = {
189760,
},
["Ysera Roar"] = {
189763,
},
["Meeting With the Queen: Play Scene"] = {
189767,
},
["Seeds of the World Tree"] = {
189768,
},
["Knowledge of the Ancients"] = {
189772,
},
["Empowered Chains of Fel"] = {
189775,
189776,
189777,
189778,
},
["Empowered Black Hole"] = {
189779,
189780,
},
["Empowered Singularity"] = {
189781,
},
["Felshard"] = {
189783,
},
["Akkelion Defeated Tracker [DO NOT TRANSLATE]"] = {
189784,
},
["Summon Drake to Fight"] = {
189785,
},
["Nature's Essence"] = {
189787,
189800,
},
["Omnus Defeated Tracker [DO NOT TRANSLATE]"] = {
189789,
},
["Earth Surge"] = {
189797,
217027,
217029,
217031,
355508,
},
["Flame Trail"] = {
189799,
227778,
393833,
393838,
},
["Skyjumping"] = {
189802,
},
["Malorne's Blessing"] = {
189803,
},
["Candle Toss"] = {
189805,
261179,
456746,
461836,
},
["Void Feedback"] = {
189806,
},
["You Took Candle"] = {
189807,
},
["Hidden Mythic Copydamage [DO NOT TRANSLATE]"] = {
189808,
},
["Mark of Mal'Ganis"] = {
189812,
},
["Invasion"] = {
189818,
277614,
279483,
280771,
280774,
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
291261,
291262,
291629,
295055,
295057,
},
["Mal'Ganis Credit"] = {
189819,
},
["Legion's Sight"] = {
189822,
},
["Grant 1 Invasion Point"] = {
189824,
},
["Burden of the Necromancer"] = {
189829,
},
["Firefighter"] = {
189830,
},
["Summon Screeching Felbat"] = {
189831,
},
["Shrieking Call"] = {
189835,
},
["Screeching Felbat Despawn Ping"] = {
189836,
},
["Teleport to Shipyard"] = {
189838,
189842,
189843,
},
["Elothir Dialog"] = {
189839,
189840,
189841,
},
["Ritual of Death"] = {
189844,
},
["Drogbar Weights - Bicep Curl"] = {
189845,
225363,
235911,
},
["Targeting Exclusion Aura"] = {
189846,
},
["Kill Credit: Demon Detainment"] = {
189847,
191833,
191987,
},
["Target Ally"] = {
189848,
},
["Drogbar Weights - Walking Bicep Curls"] = {
189850,
},
["Demon Detainment: Finished"] = {
189851,
},
["Arrowed"] = {
189852,
190076,
},
["Tranquil Mind"] = {
189857,
194850,
403521,
},
["Start Socrethar Ejection Convo [DO NOT TRANSLATE]"] = {
189861,
},
["Venture Co. Firefighter Backpack"] = {
189863,
},
["EFF Area Trigger Dummy Timer Aura A"] = {
189864,
},
["Aquabomb"] = {
189865,
257880,
374332,
374342,
378943,
378949,
},
["Vignette (Rally the Wilds) Buff Received"] = {
189866,
},
["Placing Meat"] = {
189867,
},
["Ate the Meat"] = {
189868,
},
["Power of the Archdruid"] = {
189870,
213121,
392302,
},
["Construct Detonation [DO NOT TRANSLATE]"] = {
189871,
},
["Memory of the Mother Tree"] = {
189877,
339064,
},
["Yrel VO Delay"] = {
189879,
},
["Void Star"] = {
189894,
1253759,
1253761,
1253763,
1254000,
},
["Void Star Fixate"] = {
189895,
190806,
190807,
190808,
},
["Void Detonation"] = {
189896,
1282899,
},
["Summon Deucus"] = {
189900,
},
["Summon Svena and Scene"] = {
189901,
},
["Reverse Cast Charm"] = {
189905,
190239,
197215,
},
["Drogbar Weights"] = {
189910,
},
["Poisoned and Vulnerable"] = {
189911,
},
["Carry Weights"] = {
189912,
189915,
191382,
},
["Nightmane's Slash"] = {
189913,
},
["Nightmare Prison"] = {
189914,
},
["Ritual of Soulbinding"] = {
189919,
189927,
},
["Rock Shredder"] = {
189920,
189929,
189983,
189988,
189989,
},
["Jeremy's Test Client Scene"] = {
189922,
},
["Druidic Touch"] = {
189923,
189924,
195823,
195893,
195896,
195899,
203206,
},
["Increased Threat"] = {
189926,
},
["Ritualist Summons"] = {
189930,
},
["Gaze of the Sufferer: Averted"] = {
189932,
},
["Gaze of the Sufferer"] = {
189933,
189934,
},
["Gaze of the Sufferer: Heartbeat Ping"] = {
189935,
},
["Souleater's Bond: Severed"] = {
189936,
},
["Souleater's Bond"] = {
189937,
189938,
},
["Darkweaver's Embrace"] = {
189939,
189942,
},
["Darkweaver's Embrace: Heartbeat Ping"] = {
189940,
},
["Darkweaver's Embrace: Released"] = {
189941,
},
["Kill Credit: Coven Bloodscreamer"] = {
189948,
},
["Standing Beside Train [INTERNAL ONLY]"] = {
189954,
},
["Summon Vengeful Harpy"] = {
189955,
},
["Fel Flame Impact"] = {
189956,
},
["Fel Meteor Explosion"] = {
189959,
189961,
},
["Rush Order: Shipyard"] = {
189962,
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
["Ritualist FX Bunny Ping"] = {
189965,
},
["Nightmare Torment Dungeon LEVEL 1 PH"] = {
189968,
},
["Remove Nightmare Torment Dungeon LEVEL 1 PH"] = {
189969,
},
["Nightmare Torment Dungeon LEVEL 2 PH"] = {
189970,
},
["Remove Nightmare Torment Dungeon LEVEL 2 PH"] = {
189971,
},
["Nightmare Torment Dungeon LEVEL 3 PH"] = {
189972,
},
["Remove Nightmare Torment Dungeon LEVEL 3 PH"] = {
189974,
},
["Ritualist Target Ping"] = {
189976,
},
["7.0 Val'sharah - TEST - twh SELF"] = {
189985,
},
["Summon Xavius"] = {
189993,
190934,
193120,
},
["Illidari Felstalker"] = {
189998,
},
["Grove Warden"] = {
189999,
},
["Create Shipment - Shipyard - Destroyer - Tutorial"] = {
190000,
190001,
},
["AOE Dummy"] = {
190005,
},
["Rock Burst"] = {
190008,
},
["Leeching Whirl"] = {
190017,
},
["Dark Pursuit"] = {
190018,
1267121,
1267122,
1267124,
},
["Nibbles"] = {
190020,
},
["Set Health 1 with Death Anim"] = {
190023,
},
["Nightmare Torment Dungeon LEVEL 4 PH"] = {
190031,
},
["Remove Nightmare Torment Dungeon LEVEL 4 PH"] = {
190032,
},
["Summon Brightpaw"] = {
190035,
},
["Summon Murkidan"] = {
190036,
},
["Felblood Strike"] = {
190043,
},
["Felblood Corruption"] = {
190044,
190045,
},
["Cosmetic Trash Fel Beam [DO NOT TRANSLATE]"] = {
190046,
},
["Cosmetic Trash Void Beam [DO NOT TRANSLATE]"] = {
190047,
},
["Nether Corruption"] = {
190049,
190341,
},
["Touch of Shadows"] = {
190050,
323727,
},
["Vale POI Event TRACKING"] = {
190055,
},
["EFF Area Trigger Dummy Timer Aura B"] = {
190056,
},
["Lava Imbued Weapons"] = {
190057,
190058,
},
["Shot By Sylvanas"] = {
190059,
190061,
},
["Deluded Rage"] = {
190060,
},
["Nightmare Eruption"] = {
190063,
190066,
200686,
},
["Fel Fire Elemental Boss Spawn"] = {
190065,
},
["Overflowing Fel Energy"] = {
190068,
190070,
190071,
190077,
},
["Call a Skyhorn Cyclone"] = {
190069,
},
["Bewitch"] = {
190074,
197905,
211470,
},
["Zephyrus Clean-Up"] = {
190075,
},
["Zephyrus Closing Scene"] = {
190079,
},
["Incomplete Binding"] = {
190087,
190466,
326503,
326534,
326557,
326561,
326564,
},
["Summon Death Gate"] = {
190089,
357781,
},
["Special - Frost Death Knight Quest Launch"] = {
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
["Bradensbrook - Thorntons Conversation"] = {
190116,
},
["Allow Phase 2 Spells"] = {
190117,
},
["Allow Phase 3 Spells"] = {
190118,
},
["Dreadguard Attack"] = {
190121,
},
["Poison Arrow"] = {
190122,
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
["Volatile Seaforium Charge"] = {
190169,
190174,
190175,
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
["Havi Transforms to Odyn"] = {
190176,
},
["Transform Trigger"] = {
190178,
},
["Kill Credit: Burn the Candle at Both Ends"] = {
190179,
},
["Acquire Treasure Map: Tanaan Jungle"] = {
190180,
},
["Magic Sap"] = {
190182,
},
["Ritualist Fel Orb Bunny Ping"] = {
190183,
},
["Death Gate Teleport Prep"] = {
190184,
},
["Legion Scaling Aura"] = {
190188,
},
["Summon Reward Chest"] = {
190189,
195706,
},
["Heavy Wrench"] = {
190190,
},
["Cosmetic - Fel Missiles"] = {
190191,
},
["Gnomish Repulsion Shield"] = {
190192,
},
["Nightmare Breath"] = {
190193,
190197,
190206,
192754,
197049,
197056,
197503,
204667,
208291,
208292,
215821,
218824,
315440,
412888,
},
["Fel Snapback"] = {
190194,
},
["Channel Totem"] = {
190199,
},
["Trap Saber"] = {
190200,
},
["Transform: Crystal Fury"] = {
190208,
},
["Nightmare Totem Aura"] = {
190209,
},
["Befriend Turtle"] = {
190210,
},
["Corrupted Moonclaw Aura"] = {
190211,
},
["Generic - Unarmed Attack Melee Instakill"] = {
190213,
},
["Gryphon Rider Dummy Aura"] = {
190215,
190219,
},
["Ping Gryphon Rider"] = {
190216,
190217,
190221,
190222,
},
["Doomfire Protection"] = {
190227,
},
["Call Bombardment!"] = {
190228,
},
["Vengeful Retreat"] = {
190229,
195327,
198793,
198795,
198813,
200899,
218205,
232709,
290291,
290292,
344866,
1227875,
1227882,
1227892,
},
["Take Flight"] = {
190236,
196617,
},
["Explosive Rounds"] = {
190240,
190242,
190243,
190249,
},
["6.2 Shipyard - Replace Destroyer Blueprint"] = {
190241,
},
["[UNUSED]"] = {
190245,
192343,
192382,
192554,
192555,
196678,
282847,
},
["6.2 Shipyard - Replace Blast Furnace Blueprint"] = {
190247,
},
["Dive Attack"] = {
190250,
190254,
196618,
196655,
324407,
324408,
},
["Rescue Townie Dummy Ping Self"] = {
190260,
},
["Storm Dragon's Heart"] = {
190276,
},
["Storm Dragon Heart Lightning FX"] = {
190285,
},
["Rescue Hatchling"] = {
190286,
},
["Summon Rescued Hatchling"] = {
190288,
192608,
},
["Rescued Hatchling Leave Periodic"] = {
190290,
},
["Test Charge"] = {
190293,
},
["Summon Stalker"] = {
190294,
223867,
272939,
},
["Leaping Swipe"] = {
190297,
190298,
194881,
207876,
1251569,
},
["Warden Salute"] = {
190299,
190318,
},
["Zip"] = {
190302,
190304,
},
["Brightpaw"] = {
190303,
},
["Mythic Phase Combat Channel"] = {
190310,
},
["Shalis Darkhunter"] = {
190311,
},
["Nether Ascension"] = {
190313,
190314,
190327,
},
["Shadowburn Shot"] = {
190315,
278027,
284051,
330062,
330063,
331254,
331416,
},
["Knockback [Do Not Translate]"] = {
190322,
},
["Gouging"] = {
190324,
},
["Tell Player to Gouge Out my Heart"] = {
190328,
},
["Helbrim's Special"] = {
190337,
},
["Portal to Tanaan"] = {
190343,
},
["Argent Banner"] = {
190349,
},
["Plague-Dipped Arrows"] = {
190351,
190353,
190354,
190364,
208027,
208050,
208054,
208055,
289718,
289720,
289721,
289722,
304523,
},
["Dummy to Elothir Bunny"] = {
190352,
},
["Argent War Horn"] = {
190359,
190360,
},
["Nightmare Corruption Spreading Melee ability [PH]"] = {
190361,
},
["Nightmare Corruption Spreading Ranged ability [PH]"] = {
190363,
},
["Subbed in Melee ability [PH]"] = {
190365,
},
["Subbed in Ranged ability [PH]"] = {
190366,
},
["Summon Jale"] = {
190369,
190370,
},
["11th Anniversary Test Spell"] = {
190378,
},
["Mass Mill Frostweed"] = {
190381,
},
["Mass Mill Fireweed"] = {
190382,
},
["Mass Mill Gorgrond Flytrap"] = {
190383,
},
["Mass Mill Starflower"] = {
190384,
},
["Mass Mill Nagrand Arrowbloom"] = {
190385,
},
["Mass Mill Talador Orchid"] = {
190386,
},
["Summoner -> Mannoroth"] = {
190393,
},
["Dark Conduit"] = {
190394,
190395,
190396,
190397,
},
["Focused Shadow"] = {
190398,
},
["Touch of the Legion"] = {
190400,
},
["Cries of Insanity"] = {
190406,
190407,
},
["Chakram in Flight - Right"] = {
190409,
},
["Spinning Glaive"] = {
190410,
203482,
203639,
290066,
290067,
314491,
},
["Chakram in Flight - Left"] = {
190412,
},
["Soul Regeneration"] = {
190413,
},
["Soul Conduit"] = {
190418,
190423,
190424,
215941,
215942,
362298,
362428,
362436,
362437,
},
["Spawn Set Health 1 and State Dead"] = {
190425,
},
["Chakram Arrived - Main Hand"] = {
190431,
},
["Chakram Arrived - Off Hand"] = {
190432,
},
["Ambrosia Haze"] = {
190434,
},
["Critter Toss"] = {
190436,
},
["Area Trigger"] = {
190437,
190438,
197825,
212757,
233540,
250444,
256048,
287902,
287903,
287904,
287905,
287906,
287907,
287908,
287909,
287910,
287911,
287912,
287913,
287953,
287954,
287955,
287956,
287957,
287958,
287959,
287960,
287961,
287962,
287963,
287964,
287965,
287966,
306441,
306442,
306937,
306938,
312089,
326959,
327954,
344233,
366492,
414860,
422349,
},
["Siphon Relic"] = {
190442,
},
["Shielding Chakram"] = {
190443,
},
["Unleash Mana"] = {
190450,
},
["Ignore Pain"] = {
190456,
316778,
1277297,
},
["Windrunner's Guidance"] = {
190457,
378905,
424571,
},
["The Backdoor"] = {
190465,
},
["Called Shot"] = {
190467,
324984,
352501,
352865,
1231995,
},
["Occulus"] = {
190476,
},
["Floating Fragment"] = {
190483,
},
["Soul 01"] = {
190484,
},
["Moozy"] = {
190491,
191226,
},
["Fulmination"] = {
190493,
193777,
260111,
},
["Work"] = {
190496,
421496,
421499,
425779,
1260503,
1286545,
1303769,
},
["Soul 02"] = {
190500,
},
["Soul 03"] = {
190501,
},
["Nether Portal FX"] = {
190502,
},
["Healing Shell"] = {
190503,
203924,
},
["Seething Corruption"] = {
190506,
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
190530,
190589,
190590,
223490,
224114,
224115,
224116,
316036,
316056,
316062,
},
["Tempest Totem Empower Lava"] = {
190507,
},
["Survival of the Fittest"] = {
190514,
190515,
203965,
264735,
281195,
400926,
},
["Summon Nether Portal"] = {
190517,
},
["Soulkeeper"] = {
190531,
317361,
317984,
318346,
318424,
321415,
324466,
324467,
324470,
327192,
330521,
335791,
335792,
339505,
339506,
343511,
343640,
343977,
343978,
344832,
346784,
350136,
},
["Potion of Bubbling Pustules"] = {
190532,
},
["Summon Baby"] = {
190545,
},
["Dragon Hologram Visual"] = {
190546,
},
["Harvesting Eggs"] = {
190547,
},
["Harvesting Murloc Parts"] = {
190548,
},
["Rulers Hologram Visual"] = {
190549,
},
["Bile"] = {
190551,
190552,
316258,
316259,
},
["Harvesting Spider Sacs"] = {
190554,
},
["Player Hologram"] = {
190556,
},
["Summon Kings Controller"] = {
190557,
},
["Cosmetic - Fel Beam"] = {
190558,
236739,
},
["Jar of Spiders"] = {
190559,
239943,
},
["Summon Warrior King"] = {
190560,
},
["Summon Mystic King"] = {
190561,
},
["Summon Dragon Rider King"] = {
190562,
},
["Summon Shieldmaiden Queen"] = {
190563,
},
["Kings Move Trigger"] = {
190564,
},
["Kings Point Trigger"] = {
190565,
},
["Kings Despawn Trigger"] = {
190566,
},
["Demoralized"] = {
190570,
228466,
1264094,
1264795,
},
["Pallas"] = {
190583,
},
["Dowser Goodwell"] = {
190584,
},
["Solar Priest Vayx"] = {
190585,
},
["Open Gateway"] = {
190586,
190587,
350470,
},
["Magnar Set All"] = {
190588,
},
["Gateway"] = {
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
253773,
253774,
254464,
257872,
323343,
1229522,
1230344,
1230597,
1230598,
},
["Ysera's Redemption"] = {
190595,
},
["Summon Nightmare Beast"] = {
190597,
},
["Engulfed Felstalker Cosmetics"] = {
190600,
},
["Experimental Fel Extract"] = {
190603,
},
["Felblaze Orb"] = {
190604,
190620,
239320,
239323,
239326,
},
["Build Oil Rig"] = {
190606,
},
["Fel Orb Cosmetics"] = {
190609,
},
["Assault on Mardum: Legion Portal Explosion"] = {
190610,
},
["Fel-Infused Webbing"] = {
190611,
190612,
190613,
192573,
},
["Corrosive Fel Poison"] = {
190616,
},
["Corrupted Overgrowth"] = {
190617,
190624,
192562,
192702,
},
["Nightmare Poison"] = {
190622,
},
["Temporal Power"] = {
190623,
},
["Soul Link Heal"] = {
190625,
},
["Creating Bundle"] = {
190626,
},
["Dowser Bigspark"] = {
190631,
},
["Trailblazer"] = {
190632,
199921,
231390,
261678,
441347,
441348,
441352,
441355,
441357,
444849,
},
["Saberon Teachings: Trailblazer"] = {
190633,
},
["Vol'jin's Headhunters Standard"] = {
190634,
},
["Hand of the Prophet Standard"] = {
190639,
},
["Saberstalkers Standard"] = {
190640,
},
["Order of the Awakened Standard"] = {
190641,
},
["Storm Enhanced Weapons"] = {
190648,
},
["Fire Enhanced Weapons"] = {
190649,
},
["Mark of the Lich King"] = {
190652,
191295,
},
["Ceremonial Karabor Guise"] = {
190653,
190657,
},
["Frostwolf Grunt's Battlegear"] = {
190655,
190660,
},
["Drogbar \"Fishing\" Throw"] = {
190671,
196121,
},
["Drogbar \"Fishing\" Smash"] = {
190672,
},
["Soulgorged"] = {
190674,
254341,
254347,
},
["Drogbar \"Fishing\" Mouth Fling"] = {
190675,
196123,
},
["Kaldorei Tome"] = {
190677,
},
["Powered"] = {
190678,
190765,
},
["Blazing Firehawk"] = {
190681,
},
["Savage Cub"] = {
190682,
},
["Mystic King Channel"] = {
190685,
},
["Summon Source of Chaos"] = {
190686,
190726,
},
["Bristling Hellboar"] = {
190690,
},
["Soul Vortex"] = {
190693,
204462,
204465,
204493,
204499,
206757,
206765,
206883,
206884,
206885,
208581,
295857,
},
["BOT - Stats - Enchants"] = {
190695,
},
["Fel Crash"] = {
190697,
190700,
190702,
200538,
200541,
200552,
200559,
251999,
252000,
},
["Source of Chaos"] = {
190698,
190703,
190706,
190721,
},
["Summon Dragons Controller"] = {
190707,
},
["Summon Dragon"] = {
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
["Enchanted Chicken"] = {
190710,
},
["Enhanced Fury"] = {
190712,
},
["Dragons Powered Visual"] = {
190715,
},
["Summon Bloodtotem Tauren"] = {
190716,
},
["Unstable Sled"] = {
190720,
},
["Summon Baine Bloodhoof"] = {
190729,
326294,
326295,
},
["Summon Spiritwalker Ebonhorn"] = {
190730,
191562,
},
["Mayla is Near"] = {
190731,
191564,
},
["Mastery: Savant"] = {
190740,
},
["Eye On the Prize: Inquisitor Baleful Dies 01"] = {
190742,
},
["Kings Powered Visual"] = {
190745,
},
["Powering"] = {
190746,
},
["Dragon Roar Trigger"] = {
190749,
},
["Dragon Breath Trigger"] = {
190750,
},
["Unbound Will"] = {
190751,
},
["Felshatter Weapon Oil"] = {
190755,
},
["Check for Players Aura - 30 Yards"] = {
190756,
},
["BOT - Universal Potion - 6.x"] = {
190757,
},
["Storm Visual"] = {
190758,
},
["Energize Death Rune"] = {
190759,
192559,
},
["Zeradar Spawn Visual"] = {
190760,
},
["Zeradar Focus"] = {
190761,
},
["Zeradar"] = {
190762,
},
["Watchers Powered Visual"] = {
190763,
},
["Psionic Shockwave"] = {
190764,
},
["Murkidan Passive"] = {
190766,
190767,
},
["Flying"] = {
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
434138,
434140,
434910,
446870,
455561,
455566,
455570,
455575,
455581,
455603,
455605,
455607,
},
["Hologram Activate"] = {
190773,
},
["Extracting Salve"] = {
190775,
},
["Socrethar's Contingency"] = {
190776,
},
["Ashbringer Credit"] = {
190777,
},
["Unleashed Storm"] = {
190782,
190783,
471382,
471394,
},
["Divine Steed"] = {
190784,
220509,
221883,
221885,
221886,
221887,
254471,
254472,
254473,
254474,
276111,
276112,
294133,
317911,
348489,
353094,
363608,
433693,
453804,
1253723,
1253874,
1253881,
1272854,
1289616,
1289617,
},
["Fel Eggs and Ham"] = {
190788,
190829,
190834,
},
["6.1 Legendary Cinematic"] = {
190791,
190792,
},
["Enter the Illidari: Coilskar - Play Scene"] = {
190793,
},
["The Blades of the Fallen Prince Scene End"] = {
190794,
},
["Corpse Catcher"] = {
190805,
1264787,
1275454,
},
["Seek Prey"] = {
190809,
190810,
190811,
299843,
},
["Rune Visual"] = {
190814,
223037,
320438,
320440,
320441,
320442,
376897,
376902,
376903,
376904,
},
["Carrion Blast"] = {
190816,
},
["Nether Trap"] = {
190820,
},
["Twisted Darkness"] = {
190821,
},
["Gnoll Costume"] = {
190826,
},
["Inflatable Thunderfury"] = {
190831,
},
["Exquisite VanCleef Costume"] = {
190837,
},
["3% Credit"] = {
190839,
},
["2% Credit"] = {
190840,
193190,
},
["Enter the Illidari: Shivarra - Play Scene"] = {
190851,
},
["Legacy of the Windrunners"] = {
190852,
190854,
406425,
406449,
},
["Call of the Storm"] = {
190863,
190865,
190881,
266977,
266978,
278582,
285259,
392382,
},
["Meet Wrathion"] = {
190864,
},
["Word of Critical Strike"] = {
190866,
190992,
191009,
},
["Word of Haste"] = {
190867,
190993,
191010,
},
["Word of Mastery"] = {
190868,
190994,
191011,
},
["Word of Versatility"] = {
190869,
190995,
191012,
211546,
},
["Binding of Critical Strike"] = {
190870,
190996,
191013,
},
["Binding of Haste"] = {
190871,
190997,
191014,
},
["Binding of Mastery"] = {
190872,
190998,
191015,
},
["Binding of Versatility"] = {
190873,
190999,
191016,
},
["Word of Strength"] = {
190874,
191000,
191017,
},
["Word of Agility"] = {
190875,
191001,
191018,
},
["Word of Intellect"] = {
190876,
191002,
191019,
},
["Binding of Strength"] = {
190877,
191003,
191020,
},
["Binding of Agility"] = {
190878,
191004,
191021,
},
["Binding of Intellect"] = {
190879,
191005,
191022,
},
["Chain Dummy Beam"] = {
190880,
},
["Kill Credit: Ebyssian"] = {
190885,
},
["Summon Lord Maxwell Tyrosus"] = {
190886,
216037,
216261,
},
["Mark of the Claw"] = {
190888,
190892,
190909,
191006,
191023,
},
["Mark of the Distant Army"] = {
190889,
190893,
191007,
191024,
191380,
},
["Mark of the Hidden Satyr"] = {
190890,
190894,
191008,
191025,
191080,
191259,
},
["Horn of Helheim"] = {
190895,
190896,
190906,
190911,
190916,
190920,
},
["Nightmare Shot"] = {
190897,
},
["Throwing Blade"] = {
190898,
191026,
191029,
},
["Summon Oakin Ironbull"] = {
190902,
190903,
},
["Yotnar's Blessing"] = {
190904,
190905,
},
["Trial of Might Credit"] = {
190908,
},
["See Lalla Brightweave Teleporting"] = {
190912,
},
["Ghost Form"] = {
190917,
199738,
199745,
207886,
267978,
},
["Vrykul Spirit Spawn Cosmetics"] = {
190918,
},
["Guardian Orbs"] = {
190919,
190921,
190940,
190942,
},
["Unbounded Power"] = {
190922,
190923,
},
["Red Shadowy Aura"] = {
190924,
},
["Summon Spider Pet"] = {
190926,
},
["Titan Defender Death"] = {
190930,
},
["Hold Yotnar's Head"] = {
190939,
},
["Throw Yotnar's Head"] = {
190941,
},
["Scene Tracker"] = {
190944,
190964,
},
["Create Area Trigger - XP"] = {
190946,
},
["Summon God-King"] = {
190947,
},
["God-King Portal"] = {
190948,
},
["Boon of the Scavenger"] = {
190949,
190954,
},
["Boon of the Gemfinder"] = {
190950,
190955,
},
["Boon of the Harvester"] = {
190951,
190956,
},
["Boon of the Butcher"] = {
190952,
190957,
},
["Create Area Trigger - Rep"] = {
190961,
},
["Create Area Trigger - Artifact XP"] = {
190962,
},
["Create Area Trigger - Trade Mats"] = {
190963,
},
["Teleport to Small Cave from Trial Cavern"] = {
190967,
190983,
196790,
},
["Mysterious Brew"] = {
190968,
},
["Mysterious Brew Removed"] = {
190969,
},
["Faster Herbalism"] = {
190970,
255034,
},
["Faster Mining"] = {
190971,
255037,
},
["Scythe of Souls"] = {
190972,
190975,
205350,
},
["Faster Skinning"] = {
190973,
255038,
},
["Faster Surveying"] = {
190974,
255039,
},
["Deathtusk Felboar"] = {
190977,
},
["Drogbar Fist Bump"] = {
190980,
},
["Legion Herbalism"] = {
190988,
265832,
},
["Legion Mining"] = {
190989,
265850,
},
["Legion Skinning"] = {
190990,
265868,
},
["Legion Surveying"] = {
190991,
},
["Activate Hallow's End"] = {
191036,
},
["Activate Winter Veil"] = {
191040,
},
["Deactivate Holidays"] = {
191041,
},
["Wind Arrow"] = {
191043,
},
["Lunar Power Controller"] = {
191046,
},
["test spell for patt"] = {
191047,
},
["Call of the Hunter"] = {
191048,
191070,
191323,
301722,
},
["Swim Run"] = {
191049,
},
["Sleeping Statue"] = {
191054,
191821,
},
["Shackled"] = {
191057,
229157,
230347,
264049,
291602,
291855,
319753,
327674,
335612,
335633,
344210,
430643,
},
["Call of the Hunter Periodic"] = {
191060,
},
["Wind Arrow Barrage"] = {
191061,
},
["Shadowy Ghost Cosmetic Spell Blue"] = {
191065,
},
["Tauren Drummer"] = {
191069,
},
["Enchanted Cauldron"] = {
191071,
191074,
},
["Enchanted Torch"] = {
191072,
191075,
},
["Enchanted Pen"] = {
191073,
191076,
},
["Ley Shocker"] = {
191077,
222924,
},
["Leylight Brazier"] = {
191078,
223297,
},
["Present Arms"] = {
191084,
191090,
},
["INTERNAL BOT - 10 Minute Drain"] = {
191085,
},
["Dripping"] = {
191087,
},
["Banish to Deepholm"] = {
191088,
},
["Give Me Sight Beyond Sight: Clear Spectral Sight Cooldown"] = {
191092,
},
["Give Me Sight Beyond Sight: Cancel Periodic Trigger Aura"] = {
191096,
},
["Throwing Flurry"] = {
191102,
},
["Echo of the Titans"] = {
191103,
},
["Winter Veil Tyrant Velhari"] = {
191105,
},
["Echo of Helheim"] = {
191106,
},
["The Merry Reaver"] = {
191107,
},
["Echo of the Storm"] = {
191108,
},
["Summon Navarrogg"] = {
191109,
191110,
192536,
192537,
206897,
206898,
233558,
233559,
},
["Give Me Sight Beyond Sight: Jace Darkweaver Option 1 Gossip"] = {
191126,
},
["Swirling Storms"] = {
191127,
191149,
191160,
191162,
210845,
},
["Winter Veil Ancient Enforcer"] = {
191128,
},
["Winter Veil Ancient Harbinger"] = {
191129,
},
["Winter Veil Ancient Sovereign"] = {
191130,
},
["Wolf Pack Attack: Critter Taunt 01"] = {
191133,
},
["Savage Snowball"] = {
191135,
},
["Spirit Lodge Conversation"] = {
191142,
195622,
},
["Generic Magic Invisibility"] = {
191143,
},
["Rescue Children"] = {
191145,
},
["Wolf Pack Attack: Critter Taunt 02"] = {
191147,
},
["Summon Mayla Highmountain"] = {
191148,
207991,
},
["Sacrificial Offering"] = {
191151,
},
["Morashu's Spirit"] = {
191152,
},
["OLD - Teleport Warrior to Suicide Mission"] = {
191154,
},
["Ebonhorn Escort Control"] = {
191155,
191156,
},
["Drain Orb Light"] = {
191159,
191166,
191169,
191171,
},
["Summon Fel Orb"] = {
191161,
},
["Critter Scatter"] = {
191163,
196973,
},
["Snow Globe"] = {
191165,
219626,
219643,
219644,
219645,
},
["Ebonhorn Escort Clean Up"] = {
191172,
},
["Drogbar Weights - Overhead Press"] = {
191173,
235912,
},
["Fel Invisibility"] = {
191174,
191175,
},
["Endothermic Blaster"] = {
191176,
},
["Kill Credit: Spoke with Odyn"] = {
191178,
},
["Tournament Rules Active"] = {
191180,
},
["Snow Blast"] = {
191181,
},
["Fel Creeper: Descend from Ceiling Web Channel"] = {
191183,
},
["Storm Nova"] = {
191186,
191187,
382434,
382449,
385120,
390463,
390464,
390465,
},
["Flaming Core"] = {
191192,
191193,
},
["Exquisite Deathwing Costume"] = {
191194,
},
["Gargoyle Costume"] = {
191204,
191210,
},
["Nerubian Costume"] = {
191205,
191211,
},
["Wight Costume"] = {
191206,
191208,
},
["Blazing Swipe"] = {
191207,
233048,
252005,
288368,
},
["Fizzy Apple Cider"] = {
191212,
},
["Yellow Snowball"] = {
191214,
},
["Illusion: Winter's Grasp"] = {
191215,
217452,
},
["Getting Heart Ripped Out"] = {
191217,
},
["Chieftain Escort Clean Up"] = {
191218,
},
["\"Merry Munchkin\""] = {
191219,
},
["Owl Statue Visual"] = {
191235,
191287,
191297,
},
["Introduction to Leystone Smithing"] = {
191237,
},
["Cosmetic - Emote - Eat Cookie"] = {
191242,
},
["Beginner's Leystone Smithing"] = {
191243,
},
["Speed of the Val'kyr"] = {
191245,
},
["Catching"] = {
191246,
191273,
208159,
248965,
260536,
290695,
295903,
317224,
318207,
339745,
360720,
369947,
374651,
381562,
396205,
417894,
443468,
451402,
463043,
470702,
1249075,
1253891,
1267204,
1269002,
},
["Banishment of Deathwing"] = {
191254,
194994,
},
["Create Shipment - Shipyard - Destroyer - Tutorial 2"] = {
191256,
191372,
},
["Clear Valgrin Action Buttons"] = {
191257,
},
["Nightmare Imp Spawn"] = {
191262,
},
["Cosmetic - Bomb in Disguise"] = {
191277,
},
["Cosmetic - Dynamite Robot"] = {
191280,
},
["Iron Nitrous"] = {
191282,
},
["Horn of Valor"] = {
191284,
228012,
228871,
228874,
},
["Odd Gift"] = {
191285,
191291,
191298,
191299,
},
["Flaming Mortar"] = {
191289,
191290,
},
["Activate Festive Fighters"] = {
191300,
},
["Activate Hallow's Glow"] = {
191301,
},
["Activate Ghastly Guests"] = {
191302,
},
["Activate Witch's Brew"] = {
191303,
},
["Activate Creepy Crawlers"] = {
191304,
},
["Light 'er Up Party Package"] = {
191305,
},
["Trees and Presents"] = {
191306,
},
["Sleigh and Snowfighters"] = {
191307,
},
["Guards and Criswold"] = {
191308,
},
["Mistletoe and Stockings"] = {
191309,
},
["Minion of Grumpus"] = {
191314,
},
["Orders for Your Captains: Play Scene - Ashtongue"] = {
191315,
},
["Horn of Valhallas"] = {
191318,
191322,
191327,
},
["Recipe: Leystone Breastplate"] = {
191324,
},
["Breath of Corruption"] = {
191325,
191326,
199329,
199332,
337741,
339393,
339397,
339398,
1305395,
},
["Recipe: Leystone Gauntlets"] = {
191330,
},
["Recipe: Leystone Hoofplates"] = {
191331,
},
["Kill Credit: Naval Equipment Gossip"] = {
191333,
},
["Mastery: Hunting Companion"] = {
191334,
},
["Hunting Companion"] = {
191335,
191336,
201096,
376280,
},
["Recipe List: Advanced Leysmithing"] = {
191338,
},
["Rapid Killing"] = {
191339,
191342,
},
["Spirit Bomb Effect"] = {
191340,
},
["Blast of Arcane Energy"] = {
191343,
},
["Vault Credit"] = {
191346,
},
["Kill Credit: Forged Weapon"] = {
191347,
},
["Recipe: Leystone Armguards"] = {
191348,
},
["Crystal Wrath"] = {
191350,
},
["Dreadlord Flight State"] = {
191351,
},
["Recipe: Leystone Greaves"] = {
191354,
},
["Lick Wounds"] = {
191379,
235060,
},
["Piercing Shards"] = {
191395,
191396,
191417,
191418,
191422,
226291,
226296,
226303,
226304,
226305,
259959,
259960,
370764,
370765,
},
["Bestial Cunning"] = {
191397,
},
["Play Scene: Gryan Tirion Funeral Speech"] = {
191398,
191399,
},
["Orders for Your Captains: Play Scene - Coilskar"] = {
191400,
},
["Snap Shot"] = {
191401,
},
["Orders for Your Captains: Play Scene - Shivarra"] = {
191402,
},
["Fel Rumblings"] = {
191403,
},
["Throw Ball Check"] = {
191404,
},
["Royal Summons"] = {
191405,
191467,
},
["Bestial Ferocity"] = {
191413,
},
["Bestial Tenacity"] = {
191414,
},
["And You Will Know Us By The Trail Of Our Dead"] = {
191415,
},
["Torment Beam"] = {
191416,
},
["Deadliest Coil"] = {
191419,
334949,
},
["Fel Sizzling"] = {
191423,
},
["Send Order Formation Celebration Event"] = {
191424,
},
["Ashmaw Cub"] = {
191425,
},
["Play Scene: Death Knight - Order Pronouncement Speech"] = {
191426,
},
["Summon Svena"] = {
191431,
},
["Rotten Touch"] = {
191442,
390275,
390276,
},
["Cleanup Clones"] = {
191445,
},
["Bang, Bang Bang!"] = {
191447,
191448,
191468,
},
["Stop the Bombardment: Legion Devastator Fire"] = {
191454,
},
["Quest Credit - Leyweaver Erenyi"] = {
191458,
},
["Ironhorn Leysmithing"] = {
191462,
},
["Blade Dancer Spawn"] = {
191463,
},
["Vantus Rune: Ursoc"] = {
191464,
192808,
192860,
192891,
208843,
},
["Flyover"] = {
191465,
},
["Illidari Reinforcements"] = {
191466,
236780,
237196,
238015,
},
["Skyjump to Dalaran"] = {
191473,
191474,
},
["Warrior Skyjump - Impact Visual"] = {
191477,
},
["Freeing Battlelord Gaardoun"] = {
191481,
},
["INTERNAL BOT - 5 Minute Drain"] = {
191482,
},
["Plaguebearer"] = {
191485,
},
["The Darkest Crusade"] = {
191488,
},
["Scourge the Unbeliever"] = {
191492,
191494,
265147,
269357,
},
["Call the Thunder"] = {
191493,
260897,
},
["The Ground Trembles"] = {
191499,
},
["Lava Imbued"] = {
191504,
},
["Blast of Light"] = {
191508,
228216,
235877,
358410,
},
["Elementalist"] = {
191512,
1260667,
},
["Cosmetic - Emote - Eat Snowball"] = {
191518,
},
["Follower: Highlord Darion Mograine"] = {
191521,
},
["Mastery: Bound Companions"] = {
191528,
191529,
},
["Black Hole Knockback"] = {
191536,
},
["Melee Override"] = {
191541,
191585,
230045,
296344,
301621,
},
["Helheim"] = {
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
["Ace of Dominion"] = {
191545,
},
["Dread Fertilizer"] = {
191546,
},
["Two of Dominion"] = {
191548,
},
["Three of Dominion"] = {
191549,
},
["Four of Dominion"] = {
191550,
},
["Five of Dominion"] = {
191551,
},
["Six of Dominion"] = {
191552,
},
["Seven of Dominion"] = {
191553,
},
["Eight of Dominion"] = {
191554,
},
["Dominion Deck"] = {
191563,
191654,
},
["Deadly Durability"] = {
191565,
},
["Stop the Bombardment: Devastator Frost State"] = {
191568,
},
["Protection of the Elements"] = {
191569,
},
["Shamanistic Healing"] = {
191580,
191582,
191591,
},
["Spawn Evil Saris"] = {
191583,
},
["Unholy Endurance"] = {
191584,
389682,
},
["Virulent Plague"] = {
191587,
263691,
441277,
},
["Runic Tattoos"] = {
191592,
191593,
191594,
224466,
224467,
224468,
239106,
239107,
},
["Nighmare Entangled"] = {
191596,
},
["Earthen Attunement"] = {
191598,
},
["Destroy Roots"] = {
191601,
},
["Ace of Hellfire"] = {
191603,
},
["Two of Hellfire"] = {
191604,
},
["Three of Hellfire"] = {
191605,
},
["Four of Hellfire"] = {
191606,
},
["Five of Hellfire"] = {
191607,
},
["Six of Hellfire"] = {
191608,
},
["Seven of Hellfire"] = {
191609,
},
["Eight of Hellfire"] = {
191610,
},
["Hellfire Deck"] = {
191611,
191655,
},
["Stein Smash"] = {
191614,
},
["Ace of Promises"] = {
191615,
},
["Two of Promises"] = {
191616,
},
["Three of Promises"] = {
191617,
},
["Four of Promises"] = {
191618,
},
["Five of Promises"] = {
191619,
},
["Six of Promises"] = {
191620,
},
["Seven of Promises"] = {
191621,
},
["Eight of Promises"] = {
191622,
},
["Promises Deck"] = {
191623,
191656,
},
["Ace of Immortality"] = {
191624,
},
["Two of Immortality"] = {
191625,
},
["Three of Immortality"] = {
191626,
},
["Four of Immortality"] = {
191627,
},
["Five of Immortality"] = {
191628,
},
["Six of Immortality"] = {
191629,
},
["Seven of Immortality"] = {
191630,
},
["Eight of Immortality"] = {
191631,
},
["Immortality Deck"] = {
191632,
191657,
},
["Soaring Skyterror"] = {
191633,
},
["Stormkeeper"] = {
191634,
205495,
214864,
320137,
350247,
383009,
392714,
392763,
},
["Portal to the Underworld"] = {
191636,
191637,
},
["Draenor Pathfinder"] = {
191645,
329284,
},
["Learn Draenor Pathfinder"] = {
191646,
},
["Demon Hunter Start"] = {
191649,
193284,
223536,
},
["Summon Adaira Forgeborn"] = {
191658,
},
["Darkmoon Card of the Legion"] = {
191659,
192859,
192890,
},
["Shuffle Aura"] = {
191661,
},
["Enter the Illidari: Summon Ashtongue Stalker"] = {
191662,
},
["Enter the Illidari: Shivarra - Soul Missiles 02"] = {
191664,
},
["The Gauntlet Event: Devastator Bombardment to Random StringID 01"] = {
191666,
},
["Devastator Bombardment"] = {
191667,
243699,
243700,
245035,
245036,
246223,
246231,
250915,
250916,
251186,
251205,
1238442,
},
["Enter the Illidari: Summon Coilskar Sea-Caller"] = {
191668,
},
["The Gauntlet Event: Devastator Bombardment to Player"] = {
191669,
},
["Enter the Illidari: Summon Shivarra Destroyer"] = {
191671,
},
["Stench"] = {
191672,
191673,
},
["Recipe: Leystone Waistguard"] = {
191674,
},
["The Invasion Begins: Banner Planted Client-Side Scene"] = {
191677,
},
["Hatching Harpy Egg Aura"] = {
191679,
},
["Stomp Hatching Harpy Egg"] = {
191681,
},
["Virulent Eruption"] = {
191685,
},
["Throw Stone Ring"] = {
191689,
},
["Recipe: Leystone Boots"] = {
191690,
},
["Purple Candle Flame"] = {
191695,
197784,
},
["Lumenstone: Abandon"] = {
191699,
205642,
},
["Recipe List: Grand Master Leysmithing"] = {
191704,
},
["Ride Canoe"] = {
191714,
},
["Fury of the Storms"] = {
191717,
},
["Gravitational Pull"] = {
191719,
191721,
205984,
214167,
214335,
1263403,
1263449,
1278245,
},
["Famine"] = {
191727,
327092,
},
["War"] = {
191728,
327096,
},
["Pestilence"] = {
191729,
233614,
233631,
277234,
316278,
316279,
327093,
333413,
344716,
},
["Armies of the Damned"] = {
191731,
},
["Shimmer"] = {
191738,
212653,
227423,
228521,
228524,
236645,
1294067,
},
["Double Doom"] = {
191741,
},
["Repeat Cast Arcane Intellect"] = {
191744,
},
["Scourge of Worlds"] = {
191747,
191748,
},
["Giant Growth - 200%"] = {
191749,
},
["CrossBow"] = {
191757,
},
["Necrobomb"] = {
191758,
},
["The Shambler"] = {
191760,
},
["Ping Scout"] = {
191763,
324529,
},
["Downwind"] = {
191769,
191770,
390865,
},
["Upwind"] = {
191771,
191772,
},
["6.2 Shipyard - Tutorial Part 4 - Summon - Alliance"] = {
191776,
191796,
},
["Scavenging"] = {
191778,
228929,
243707,
243711,
1296412,
},
["Mod Scale 200%"] = {
191779,
},
["Vethir Convo"] = {
191780,
},
["Summon Arator"] = {
191782,
1232071,
1232073,
},
["Wounded Guardian"] = {
191788,
},
["7.0 Dalaran - Apply Adverts to Player"] = {
191791,
},
["Violent Winds"] = {
191792,
191794,
191797,
191798,
191805,
192649,
217947,
218124,
218141,
218144,
218145,
218537,
218539,
225149,
367243,
451380,
451381,
451382,
451383,
451384,
},
["Duel 2"] = {
191793,
},
["Plague Idols"] = {
191795,
191810,
},
["Fel Spirits"] = {
191800,
191892,
201173,
207971,
234152,
240327,
240329,
240340,
},
["Vethir Talk Trigger"] = {
191801,
191802,
193485,
193493,
},
["Azsuna Chosen"] = {
191808,
},
["Val'Sharah Chosen"] = {
191809,
},
["Stormheim Chosen"] = {
191812,
},
["Highmountain Chosen"] = {
191813,
},
["Enable Rain Skybox"] = {
191815,
},
["Enable Lightning Skybox"] = {
191816,
},
["Silgryn Hunger State"] = {
191817,
},
["Exploding Bridge"] = {
191819,
},
["Sleeping Ghost"] = {
191820,
},
["Furious Blast"] = {
191823,
202765,
216833,
},
["Skull of Bossing Around"] = {
191824,
201095,
},
["Thalyssra Hunger State"] = {
191825,
},
["Stone Blitz"] = {
191826,
191834,
191836,
191852,
191854,
},
["Destroying Fel Spreader"] = {
191827,
207501,
},
["7.0 Dalaran - Angry Dog"] = {
191828,
},
["More Spirit!"] = {
191830,
},
["Grapple Credit"] = {
191831,
},
["7.0 Dalaran - Rince Winded - Summon Angry Dog"] = {
191832,
},
["Despawn Non-Holiday Guards"] = {
191838,
},
["Check For Tank"] = {
191842,
},
["Memorial Flower"] = {
191846,
},
["Shieldmaiden Spawn Cosmetics"] = {
191851,
},
["Furious Flames"] = {
191853,
202919,
394044,
394045,
394073,
},
["Toxic Wound"] = {
191855,
},
["Toxic Puddle"] = {
191856,
191858,
1285495,
1286082,
1286084,
1286086,
},
["7.0 Dalaran - Angry Dog Interact"] = {
191860,
},
["Power of the Maelstrom"] = {
191861,
191877,
},
["Molten Regeneration [NEEDS VISUAL]"] = {
191862,
},
["No Skull"] = {
191872,
},
["Summon Rosalyn"] = {
191874,
},
["Rosalyn Is Near"] = {
191875,
},
["Demon Detainment: Weaken Demon 02"] = {
191879,
},
["Demon Detainment: Weaken Demon 01"] = {
191880,
},
["Penta-Strike"] = {
191883,
191884,
191885,
},
["Storm of Blades"] = {
191893,
241954,
241955,
241956,
},
["Gust of Mists"] = {
191894,
328748,
343819,
347647,
},
["Animation Test - ArtMainLoop"] = {
191895,
192574,
},
["Olmyr The Enlightned - Spawn Cosmetics"] = {
191899,
},
["Jagged Shell"] = {
191904,
},
["Detainment"] = {
191905,
191925,
205596,
},
["Ronos' Pick"] = {
191910,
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
["Rotating"] = {
191917,
},
["Candy Cane"] = {
191920,
},
["Death Knight - Order Formation"] = {
191921,
218548,
},
["Transform: Earth Sunderer"] = {
191923,
},
["Mystic Empowerment: Holy"] = {
191924,
192133,
192152,
},
["Rune Effect"] = {
191926,
},
["Solsten - Spawn Cosmetics"] = {
191932,
192147,
},
["Amal'thazad Greeting"] = {
191936,
191984,
},
["Tame Arru"] = {
191937,
},
["Lady Alistra Greeting"] = {
191939,
191986,
},
["Lord Thorval Greeting"] = {
191940,
191985,
},
["Darkstrikes"] = {
191941,
204151,
215658,
215659,
363073,
},
["Mining Technique: Leystone Deposit"] = {
191943,
191947,
191950,
},
["Mining Technique: Leystone Seam"] = {
191944,
191951,
191952,
},
["Mining Technique: Living Leystone"] = {
191945,
191953,
191954,
},
["Darkstrike"] = {
191948,
191949,
},
["Foul Blast"] = {
191955,
191974,
194242,
201714,
214720,
214721,
215589,
215590,
215591,
215592,
215593,
},
["Mining Technique: Felslate Deposit"] = {
191956,
191957,
191958,
},
["Mining Technique: Felslate Seam"] = {
191959,
191961,
191963,
},
["Barbed Spear"] = {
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
["Siege Shard"] = {
191962,
},
["Mining Technique: Living Felslate"] = {
191964,
191965,
191966,
},
["Grumpling"] = {
191967,
},
["Mining Technique: Infernal Brimstone"] = {
191968,
191969,
191971,
},
["Arcing Bolt"] = {
191976,
191978,
218531,
},
["Warrior Fake Death and Summon"] = {
191979,
205720,
},
["Freezing Blast"] = {
191982,
191988,
191990,
285173,
285177,
285179,
285181,
285184,
336046,
336047,
336148,
336149,
336282,
336313,
352378,
352379,
352380,
352381,
356249,
},
["Warrior Teleport Dive"] = {
191983,
193446,
},
["Returning Spirit"] = {
191993,
191996,
},
["Chained Soul"] = {
191998,
305316,
305320,
307266,
307305,
308216,
},
["Dark Energies"] = {
191999,
204153,
204154,
},
["Mystic Empowerment: Thunder"] = {
192008,
192132,
192150,
},
["Amateur Hour: Hunter Invis"] = {
192009,
},
["Summon Hydra Spawn"] = {
192010,
},
["Station Follower: Lord Maxwell Tyrosus"] = {
192011,
},
["Station Follower: Vindicator Boros"] = {
192012,
},
["Station Follower: Aponi Brightmane"] = {
192013,
},
["Lantern of Darkness"] = {
192015,
192019,
195460,
199825,
228619,
228621,
},
["Shroud of Concentration"] = {
192016,
},
["Spear of Light"] = {
192017,
198058,
198059,
198060,
198072,
198284,
198285,
198396,
200988,
202054,
202055,
202058,
214203,
221872,
227697,
227712,
227785,
228870,
233270,
406977,
406978,
406979,
406980,
423111,
423113,
423115,
423116,
441717,
},
["Ysera Combat Check"] = {
192025,
192026,
},
["Swirling Souls"] = {
192032,
241118,
241645,
242898,
},
["Station Follower: Lady Liadrin"] = {
192036,
},
["Expel Light"] = {
192044,
192048,
192067,
192070,
192095,
192102,
214198,
214200,
228028,
228029,
228030,
},
["Spawn Sabletalon"] = {
192045,
},
["Ritual Aura"] = {
192051,
231328,
231333,
},
["Cries of Despair"] = {
192061,
},
["Bone Effect"] = {
192062,
},
["Mograine's Oath Quest Complete"] = {
192064,
},
["Magnar Conversation Finale"] = {
192065,
},
["Fleet of Foot"] = {
192066,
197166,
362510,
},
["Summon Bone Effect"] = {
192069,
},
["Guardian of Nature"] = {
192076,
192123,
192129,
},
["Wind Rush Totem"] = {
192077,
192078,
243002,
243003,
},
["Jump to Skyhold"] = {
192084,
192085,
216016,
},
["Nightmare Beast Throttle"] = {
192086,
},
["Searing Assault"] = {
192087,
268429,
},
["Graceful Spirit"] = {
192088,
},
["Inactive Shredder"] = {
192093,
},
["Unstable Elemental"] = {
192101,
},
["Retrieve Glaive"] = {
192105,
192107,
},
["Ritual Shatter"] = {
192110,
197731,
},
["Shattering Scream"] = {
192115,
192116,
235969,
236515,
236772,
238418,
255776,
},
["Kick Bait"] = {
192117,
},
["Get Back Up!"] = {
192118,
},
["Eat Rations"] = {
192119,
},
["Blessing of the Nightsaber"] = {
192122,
},
["Blessing of the Bear"] = {
192127,
},
["Mystic Empowerment Tracker"] = {
192130,
},
["On Felbat Wings: Unlearned Taxi Illidari Foothold --> The Fel Hammer"] = {
192136,
},
["Return to the Black Temple: Quest Completion"] = {
192140,
},
["Return to the Black Temple: Teleport"] = {
192141,
},
["Follower: Nazgrel"] = {
192144,
},
["Balnazzar Reveal"] = {
192145,
192146,
},
["Break Stone"] = {
192148,
286008,
286009,
},
["Follower: Lynore Windstryke"] = {
192151,
},
["OPEN PLEASE"] = {
192154,
193272,
},
["Cancel Runestone Summon"] = {
192159,
192160,
192161,
},
["Spectral Spinner"] = {
192162,
},
["Sack of Spiders"] = {
192164,
192165,
},
["Sack of Spectral Spiders"] = {
192166,
192167,
},
["Banish (Blue) Chest"] = {
192168,
},
["Havi Conversation"] = {
192170,
},
["Butchering"] = {
192171,
1234313,
1234317,
},
["Stirring"] = {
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
["Vicious Storm"] = {
192173,
},
["Stir Stew"] = {
192176,
},
["Shredding Cyclone"] = {
192177,
192179,
192180,
192181,
192182,
192183,
192184,
},
["Navarrogg Teleport"] = {
192186,
246961,
},
["AI Brain - AI Need - Remove Need (Override Points)"] = {
192187,
},
["Free Altruis: Master"] = {
192192,
},
["Fragment of Will"] = {
192197,
192207,
},
["Verifying Contents"] = {
192199,
},
["Teleport: Highmountain"] = {
192201,
},
["Wretch Soul"] = {
192209,
192212,
},
["Personal Clone Prevention Aura"] = {
192210,
192213,
239981,
239982,
},
["Summon Fragment"] = {
192211,
192487,
192490,
},
["Maintain Summon Fragment"] = {
192216,
192488,
192491,
},
["Releasing"] = {
192217,
192387,
192493,
195039,
212117,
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
254830,
254869,
255889,
256330,
257991,
258654,
261753,
264831,
285718,
289185,
294518,
297416,
300656,
302472,
327913,
327914,
330821,
332317,
352607,
362196,
369914,
370488,
372301,
440460,
470913,
1257538,
1287193,
},
["No Guards"] = {
192221,
223202,
},
["Liquid Magma Totem"] = {
192222,
192223,
192226,
},
["Coin of Many Faces"] = {
192225,
},
["Their Numbers Are Legion: Bridge TH Conversation + Kill Credit"] = {
192228,
},
["Sewer Guards"] = {
192229,
223203,
},
["Liquid Magma"] = {
192231,
},
["7.0 Dalaran - Apply Shopkeeper Greet Advert"] = {
192232,
},
["Potion of Fel Protection"] = {
192233,
},
["Elemental Fusion"] = {
192235,
},
["Recipe: Demonsteel Bar"] = {
192236,
},
["Recipe: Demonsteel Armguards"] = {
192239,
},
["Enable PvP"] = {
192243,
},
["Disable PvP"] = {
192244,
},
["Cosmetic Holding Barrier"] = {
192245,
},
["Crashing Storm"] = {
192246,
210797,
372524,
372526,
},
["Chained Fury"] = {
192247,
},
["Personal Clone Event A 1"] = {
192248,
},
["BOT - Player Health Regen"] = {
192251,
},
["Destroying Soul Harvester"] = {
192252,
201623,
231491,
},
["Their Numbers Are Legion: Soul Harvester Destroyed 02 - Missile"] = {
192256,
},
["Their Numbers Are Legion: Soul Fragment, Demon Variant"] = {
192258,
},
["Dummy Burrow"] = {
192259,
192301,
},
["Stalker's Mark"] = {
192260,
193548,
193564,
195696,
},
["Generic - Timer Aura - Duration from Points (Override in Milliseconds)"] = {
192261,
},
["Rallying"] = {
192262,
229270,
233844,
243486,
251542,
324812,
352145,
353215,
353260,
467003,
1238101,
},
["Dying Illidari"] = {
192264,
},
["Master's Rally"] = {
192265,
},
["Riverbend Approach"] = {
192268,
197459,
202106,
},
["Pilfering"] = {
192272,
210216,
210217,
1216621,
},
["Collecting Turtle Parts"] = {
192273,
},
["Enter the Illidari: Ashtongue - Quest Complete"] = {
192275,
},
["Collecting Blood Samples"] = {
192276,
},
["Dummy Burrow End"] = {
192277,
},
["Structure Stabilizer Presence Test"] = {
192279,
},
["Summon Koltira"] = {
192285,
192286,
192290,
},
["A Feast of Eyes"] = {
192287,
192333,
},
["Summon Death Knight Follower"] = {
192292,
},
["Teleport: Portrait Room"] = {
192293,
},
["Structure Explosion on Random Bunny"] = {
192294,
},
["Structure Explosion on All Bunnies"] = {
192296,
},
["Maintain Summon Ashildir"] = {
192299,
192471,
},
["Dummy Burrow (2nd Effect)"] = {
192302,
},
["Despawn Ashildir"] = {
192308,
},
["7.0 Dalaran - Apply Reaction Advert to Player"] = {
192309,
},
["Toxic Blades"] = {
192310,
269298,
269302,
1307348,
},
["Delivering Samples"] = {
192313,
192314,
},
["Fade into Shadows"] = {
192323,
},
["Balanced Blades"] = {
192326,
201470,
},
["Follower: Nazgrim"] = {
192332,
},
["Extracting Toxins"] = {
192334,
},
["Generic - Timer Aura - Duration from Points (Override in Seconds)"] = {
192338,
},
["Ping Test"] = {
192339,
},
["Follower: Thassarian"] = {
192341,
},
["Shadow Walker"] = {
192345,
},
["Master Assassin"] = {
192349,
255989,
256735,
470676,
},
["Their Numbers Are Legion: Soul Harvester - Soul Siphon"] = {
192352,
},
["Summon Lorna Taxi 1"] = {
192354,
},
["Summon Evan O'Shivers"] = {
192356,
},
["Larry Test 1"] = {
192360,
},
["Corrupted Seed"] = {
192361,
192371,
192383,
430046,
430047,
430048,
430050,
430426,
430430,
430431,
432845,
},
["Mesa Approach"] = {
192363,
213725,
},
["Summon Lorna Taxi 2"] = {
192364,
},
["Larry Test 2"] = {
192365,
},
["Summon Lorna Taxi 3"] = {
192368,
},
["Navarrogg Arrival Teleport"] = {
192369,
},
["Drag Object"] = {
192374,
},
["Explosion Ping"] = {
192375,
222056,
},
["Poison Knives"] = {
192376,
192380,
},
["Addie XP Bar"] = {
192381,
195742,
197877,
},
["Urge to Kill"] = {
192384,
242164,
},
["Follower Obtained"] = {
192385,
192386,
},
["Curse of the Depths"] = {
192388,
217146,
220565,
220570,
440622,
470588,
},
["Helya's Dominance"] = {
192395,
},
["Kill Credit: Level Up Journeyman"] = {
192396,
},
["Addie Journeyman Transform"] = {
192397,
},
["Demonic Link"] = {
192399,
},
["Gathering Blight Samples"] = {
192408,
},
["Tag"] = {
192409,
192411,
},
["You Lost"] = {
192413,
},
["Cosmetic - EmoteEat Rat - EJL"] = {
192416,
},
["Cosmetic - SitGround"] = {
192417,
},
["Shadow Swiftness"] = {
192422,
},
["Surge of Toxins"] = {
192424,
192425,
},
["Summon -  Charon's Key - Free Souls: Cursed Kvaldir"] = {
192426,
},
["Summon -  Charon's Key - Free Souls: Cursed Kvaldir - Follower"] = {
192429,
},
["Tag Player"] = {
192430,
},
["Despawn Charon's Key"] = {
192435,
},
["Summon Warmonger Challenger"] = {
192443,
192466,
},
["Tainted Dagger"] = {
192445,
192469,
},
["Teleport: Val'sharah"] = {
192446,
},
["Grim Perseverance"] = {
192447,
},
["Iron Heart"] = {
192450,
369684,
391395,
},
["Meat Shield"] = {
192453,
319289,
319290,
319357,
323190,
323249,
338435,
338438,
341977,
341983,
356240,
},
["Removing Tainted Blade"] = {
192456,
},
["Veinrender"] = {
192457,
},
["Coagulopathy"] = {
192460,
391477,
391481,
},
["All-Consuming Rot"] = {
192464,
},
["Teleport: The Skyfire"] = {
192465,
},
["Warbrave Oro Escort"] = {
192467,
192727,
205051,
},
["Dargrul's Escape"] = {
192468,
},
["A Tiny Scarecrow Costume"] = {
192472,
},
["Rotten Flank"] = {
192475,
},
["Teleport: The Dark Lady's Fleet"] = {
192477,
},
["Preparing for Ritual"] = {
192482,
},
["Seaweed"] = {
192483,
217128,
},
["Fel Transition"] = {
192484,
},
["Gathering Distilled Extract"] = {
192494,
},
["Carrying Distilled Extract"] = {
192496,
},
["Holding Odyn's Orb"] = {
192498,
},
["Throw Extract"] = {
192499,
},
["Ping Chain Bunnies"] = {
192500,
},
["Cancel Fragment of Will"] = {
192509,
},
["Cancel Fragment of Might"] = {
192510,
},
["Cancel Fragment of Valor"] = {
192512,
},
["Plagued"] = {
192513,
203315,
341792,
341793,
343652,
400163,
},
["Dance of Darkness"] = {
192514,
},
["Cancel Maintain Summon Ashildir"] = {
192518,
192684,
},
["Repurpose Underbelly Trash"] = {
192528,
},
["Cosmetic - Bear Swipe"] = {
192531,
},
["Grub Birth"] = {
192532,
192534,
},
["Removing Curse"] = {
192533,
},
["Fixing"] = {
192535,
290637,
333725,
407304,
445540,
446784,
473148,
},
["Bonebreaker"] = {
192538,
211936,
211941,
269188,
1220869,
},
["Ride Val'kyr"] = {
192541,
},
["Vampiric Fangs"] = {
192542,
192543,
192544,
208793,
208794,
208795,
238686,
238687,
},
["Blood Feast"] = {
192548,
219711,
263235,
263236,
263295,
263803,
280426,
391386,
391389,
433537,
433825,
433827,
433828,
465275,
1308607,
1308610,
1308698,
},
["Hallow's End Skybox"] = {
192556,
},
["Skeletal Shattering"] = {
192558,
225062,
},
["Free Altruis: Check"] = {
192560,
},
["Get Lit!"] = {
192561,
},
["Ping Rotting Jailer"] = {
192564,
},
["Unending Thirst"] = {
192567,
210081,
210083,
216019,
326982,
333119,
},
["Mouth of Hell"] = {
192570,
},
["Animation Test - ArtDualLoop"] = {
192576,
},
["Power of Aegwynn"] = {
192581,
193779,
211002,
},
["Inquisitor Beam"] = {
192596,
192597,
},
["Blisterbomb"] = {
192598,
},
["Reapplying Extract"] = {
192599,
},
["Spire of Woe"] = {
192603,
},
["Before We're Overrun: Spire of Woe - Area Trigger"] = {
192604,
},
["Conversation: Illidan's Chamber Arrival"] = {
192605,
},
["Ashildir Talk Trigger"] = {
192606,
},
["Val'kyr Periodic"] = {
192616,
},
["Massive Deluge"] = {
192617,
192619,
192620,
},
["Pyroclast"] = {
192621,
248604,
},
["Ra-den's Fury"] = {
192623,
192624,
192625,
210167,
},
["Conversation: Combat A"] = {
192626,
},
["Conversation: Combat B"] = {
192627,
},
["Conversation: Combat C"] = {
192628,
},
["Volcanic Inferno"] = {
192630,
205532,
205533,
},
["Surging Waters"] = {
192632,
192633,
216197,
288068,
289885,
314150,
314152,
314154,
314162,
},
["Kill Credit - Cursed Vrykul"] = {
192634,
},
["Bifrost"] = {
192635,
215634,
},
["Stormsmash"] = {
192636,
},
["Capturing Maggot"] = {
192638,
},
["Maggot Captured"] = {
192639,
},
["Plaguethrower"] = {
192641,
},
["Obliterum Test Conversation"] = {
192650,
},
["Bracer Explosion"] = {
192655,
},
["Elune's Light"] = {
192656,
197890,
197894,
197897,
197910,
197941,
197953,
198958,
201359,
204294,
204481,
204485,
204491,
204540,
213342,
214997,
215648,
215649,
228210,
228218,
},
["Bag of Tricks"] = {
192657,
192661,
312411,
318128,
},
["Empowered Slice"] = {
192658,
194528,
},
["Council Credit"] = {
192659,
},
["Council Conversation"] = {
192662,
},
["Conversation: Argument"] = {
192663,
},
["Before We're Overrun: Fel Beam"] = {
192664,
196652,
196653,
196654,
},
["Legion Aegis"] = {
192665,
221754,
},
["Leaving Helheim Effect"] = {
192668,
},
["Helheim Exit Teleport"] = {
192669,
192670,
192671,
192672,
},
["Mystic Tornado"] = {
192673,
192675,
192679,
192680,
192681,
193014,
304170,
304171,
304172,
304175,
304176,
},
["Fel Somethingorother"] = {
192674,
},
["Levitate Bunny Eject"] = {
192676,
},
["Pit Lord Portal"] = {
192682,
},
["Ashildir Run Trigger"] = {
192683,
},
["Cancel Aura - Holding Charon's Key"] = {
192685,
},
["Legion Buster Bomb"] = {
192686,
192687,
},
["Interact: Uriah"] = {
192690,
},
["Raging Storms"] = {
192696,
198361,
},
["Valkyra Fly Visual"] = {
192699,
},
["Torrent of Souls"] = {
192714,
199514,
199515,
199516,
199519,
},
["Their Numbers Are Legion: Torrent of Souls Beam"] = {
192715,
},
["REFUSE!"] = {
192724,
192725,
},
["Lightning Strikes"] = {
192728,
192732,
192736,
192737,
192741,
192796,
192989,
192990,
376126,
384450,
384451,
388629,
391402,
397577,
434969,
473333,
1223916,
},
["Scroll of Forgotten Knowledge"] = {
192729,
192730,
192731,
192748,
192749,
192802,
},
["Catapult AttackThrown"] = {
192733,
},
["Catapult Close"] = {
192734,
},
["Val'kyr Spawn Cosmetics"] = {
192735,
},
["Conversation: Gnome Pilot Banter"] = {
192738,
},
["Pool of Judgement: Play \"Harbingers\" Movie"] = {
192739,
},
["Pool of Judgement: Trigger Event"] = {
192740,
},
["Convincing Critter Disguise"] = {
192744,
194690,
194691,
194692,
194693,
195427,
},
["Helya's Hold"] = {
192747,
},
["Veiled in Shadow"] = {
192750,
204461,
},
["Signal Flare (Horde)"] = {
192755,
},
["Conversation: Khadgar"] = {
192756,
},
["Kingsbane"] = {
192759,
192760,
192853,
214320,
214905,
222062,
385627,
394095,
},
["Vantus Rune: Nythendra"] = {
192761,
192809,
192861,
192892,
208844,
},
["Vantus Rune: Il'gynoth, The Heart of Corruption"] = {
192762,
192810,
192862,
192893,
208845,
},
["Vantus Rune: Dragons of Nightmare"] = {
192763,
192811,
192863,
192894,
208846,
},
["Vantus Rune: Xavius"] = {
192764,
192812,
192864,
192895,
208847,
},
["Vantus Rune: Elerethe Renferal"] = {
192765,
192813,
192865,
192896,
208848,
},
["Vantus Rune: Cenarius"] = {
192766,
192814,
192866,
192897,
208849,
},
["Vantus Rune: Skorpyron"] = {
192767,
192815,
192867,
192898,
208850,
},
["Vantus Rune: Chronomatic Anomaly"] = {
192768,
192816,
192868,
192899,
208851,
},
["Vantus Rune: Trilliax"] = {
192769,
192817,
192869,
192900,
208852,
},
["Vantus Rune: Spellblade Aluriel"] = {
192770,
192818,
192870,
192901,
208853,
},
["Vantus Rune: Tichondrius"] = {
192771,
192819,
192871,
192902,
208854,
},
["Vantus Rune: High Botanist Tel'arn"] = {
192772,
192820,
192872,
192903,
208855,
},
["Vantus Rune: Krosus"] = {
192773,
192821,
192873,
192904,
208856,
},
["Vantus Rune: Star Augur Etraeus"] = {
192774,
192822,
192874,
192905,
208857,
},
["Vantus Rune: Grand Magistrix Elisande"] = {
192775,
192823,
192875,
192906,
208858,
},
["Vantus Rune: Gul'dan"] = {
192776,
192824,
192876,
192907,
208859,
235167,
},
["Steamy Romance Novel Kit"] = {
192804,
211981,
},
["Glyph of Ghostly Fade"] = {
192838,
219669,
},
["Grimoire of the Fel Imp"] = {
192839,
219425,
},
["Glyph of Sparkles"] = {
192840,
219573,
},
["Glyph of Blackout"] = {
192841,
219693,
},
["Glyph of the Sentinel"] = {
192842,
},
["Glyph of Crackling Crane Lightning"] = {
192843,
219513,
},
["Glyph of the Spectral Raptor"] = {
192844,
212631,
},
["Glyph of Stellar Flare"] = {
192845,
212462,
},
["Glyph of the Queen"] = {
192846,
212642,
},
["Glyph of Fel Touched Souls"] = {
192849,
219713,
},
["Glyph of Crackling Flames"] = {
192850,
219831,
},
["Glyph of Fallow Wings"] = {
192851,
220083,
220179,
},
["Glyph of Tattered Wings"] = {
192852,
220221,
220226,
},
["Prophecy Tarot"] = {
192854,
192855,
192856,
},
["Small Arcane Consumable"] = {
192857,
},
["Thalyssra Rep - Small"] = {
192858,
},
["10 Ancient Mana"] = {
192922,
},
["Blood of the Assassinated"] = {
192923,
192925,
},
["Sign the Contract"] = {
192924,
},
["Large Arcane Consumable"] = {
192926,
},
["Huge Arcane Consumable"] = {
192927,
},
["Teleport to Huln Flashback"] = {
192934,
193751,
},
["Grasp of Dargrul"] = {
192936,
195593,
195596,
195602,
},
["Fel Mastery"] = {
192939,
234244,
},
["Carrion Rush"] = {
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
["Recipe: Class Glyph"] = {
192962,
},
["Council Conversation - Quest Accept"] = {
192965,
},
["Lightning Strikes Targeted"] = {
192966,
},
["Master Strike"] = {
192967,
},
["Throw Frisbee"] = {
192968,
},
["Return Frisbee"] = {
192982,
},
["Add Currency"] = {
192983,
},
["Cry of Wrath"] = {
192985,
},
["Subtract Currency"] = {
192994,
},
["Huln Flashback: Summon Vehicle"] = {
192995,
193750,
194244,
},
["Wild Carve"] = {
192997,
193237,
321818,
321819,
},
["Red Aura - Self"] = {
193000,
},
["Blood-Crazed"] = {
193001,
214458,
},
["7.0 Dalaran - Mammoth Parade Initialize - BJI"] = {
193003,
},
["Recipe: Prophecy Tarot"] = {
193005,
193386,
193527,
},
["The Jailer's Prison"] = {
193006,
193009,
193010,
193057,
193059,
203923,
},
["Grove Defiler"] = {
193007,
},
["Harpoon Stomp"] = {
193008,
193718,
193719,
193722,
225478,
},
["Combat Stance"] = {
193011,
463906,
464877,
465221,
467598,
467600,
1272844,
},
["Gore Charge"] = {
193016,
193091,
194564,
452828,
452830,
454726,
},
["Gaseous Bubbles"] = {
193018,
},
["Obliterum Attunement"] = {
193020,
},
["Obliterum Helper (DO NOT DISPLAY)"] = {
193021,
},
["Channel Artifact Power"] = {
193025,
},
["Feed Thalyssra"] = {
193044,
193123,
223434,
},
["Empower Thalyssra"] = {
193045,
193126,
},
["Gaseous Explosion"] = {
193047,
214972,
},
["Recipe: Glyph of Fallow Wings"] = {
193049,
},
["Recipe: Glyph of Fel Touched Souls"] = {
193050,
},
["Call the Seas"] = {
193051,
193054,
193055,
},
["Summon Storm Drakes"] = {
193052,
},
["[DNT] Camera Shake"] = {
193053,
199586,
322075,
},
["Healing Storm"] = {
193058,
215257,
},
["Sand Dune"] = {
193060,
193061,
193064,
193066,
},
["Ping Thrall"] = {
193062,
193321,
1289576,
1289703,
},
["Protective Light"] = {
193063,
193065,
198745,
},
["Generic Dismount Flyer Area Aura"] = {
193068,
369240,
},
["Void Chamber Channel"] = {
193071,
193084,
193087,
},
["Reuse"] = {
193072,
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
["The Coming Storm"] = {
193073,
},
["Generic Teleport Safe Loc"] = {
193074,
},
["Generic Teleport Flying/Falling Player To Safe Loc Area Aura"] = {
193076,
},
["Dressing Wounds"] = {
193077,
},
["30 Ancient Mana"] = {
193080,
},
["70 Ancient Mana"] = {
193081,
},
["Bloodletting Sweep"] = {
193083,
193092,
},
["Baric's Ritual - See Runes"] = {
193086,
},
["Summon Finale Vehicle"] = {
193094,
265479,
},
["Dropping the Hammer"] = {
193100,
},
["TBC Timewalking Marker"] = {
193101,
196969,
472067,
},
["WLK Timewalking Marker"] = {
193102,
196970,
472068,
},
["Max-Level Quest Event Marker"] = {
193103,
},
["Skirmish Event Quest Marker"] = {
193104,
},
["Dungeon Event Quest Marker"] = {
193105,
},
["Battleground Event Quest Marker"] = {
193106,
},
["Pet Battle Event Quest Marker"] = {
193107,
196645,
},
["Empowered Maelstrom Pillar"] = {
193114,
},
["Blade of Light"] = {
193115,
214081,
288791,
},
["Searching for the Light"] = {
193116,
193117,
},
["Summon Darahir"] = {
193122,
},
["Destroy Ward"] = {
193124,
},
["Feed Silgryn"] = {
193129,
193130,
},
["Spawn Overseer Felorax"] = {
193131,
},
["Empower Silgryn"] = {
193132,
193133,
},
["Castigation"] = {
193134,
227854,
319212,
319215,
319221,
},
["Summon Mograine"] = {
193136,
193137,
312788,
312789,
325912,
444248,
454393,
},
["Petrified Tauren"] = {
193139,
},
["Station Follower: Highlord Darion Mograine"] = {
193140,
},
["Station Follower: Thassarian"] = {
193141,
},
["Station Follower: Koltira Deathweaver"] = {
193142,
},
["Idol of Rage"] = {
193143,
193144,
200933,
273809,
},
["Embolden"] = {
193145,
193146,
193151,
},
["Animation Test - ArtDualLoop - Sword + Shield"] = {
193156,
},
["Light's Resurgence"] = {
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
["Wolfpack Guardian"] = {
193170,
},
["Maelstrom-Powered Elemental Blast"] = {
193172,
193197,
},
["Mania"] = {
193173,
195290,
},
["Kill Credit: Illidari Prisoner"] = {
193174,
},
["7.0 Item - Vignette - Stormheim - Wolf Pack Proc"] = {
193179,
},
["What spell number are we on?"] = {
193181,
},
["Turbo Charge"] = {
193187,
193188,
465456,
465462,
465463,
465497,
465503,
465506,
465507,
466124,
},
["5% Credit"] = {
193191,
197885,
},
["Kick Cup"] = {
193194,
193203,
},
["Fortress of the Mind"] = {
193195,
},
["Storm Conduit"] = {
193196,
329530,
1217092,
1223529,
},
["Teleport: Out of Priest Void"] = {
193198,
},
["Teleport: Priest Void"] = {
193199,
},
["Tell Player to Cast Elemental Blast"] = {
193200,
},
["Barracks Destroyed Text"] = {
193201,
193204,
},
["Malfurion Holdout Kill Credit"] = {
193202,
},
["Tichondrius Kill Credit"] = {
193212,
232584,
232585,
},
["Umbilicus Eternus"] = {
193213,
193249,
193320,
391517,
391519,
391527,
},
["Dancing Blade"] = {
193214,
193233,
193234,
193235,
228003,
228004,
228006,
228007,
229115,
241859,
241860,
241861,
241862,
247261,
247262,
247264,
247269,
247270,
423082,
423086,
423089,
423092,
423100,
423103,
423106,
423107,
},
["Kvaldir Cage"] = {
193215,
204001,
204002,
204003,
204005,
204057,
204058,
204059,
204060,
},
["Felblood Cup"] = {
193217,
},
["Eche'ro Dummy"] = {
193220,
},
["Equip Warglaives"] = {
193228,
193780,
},
["Our Last Hope: On Abandon"] = {
193230,
},
["Deflecting Winds Of The Crane"] = {
193231,
193232,
},
["Refugee Conversation"] = {
193246,
},
["Test State Spell"] = {
193247,
},
["Crane Scrolls"] = {
193248,
193250,
},
["Get to High Ground - Abandon"] = {
193251,
},
["Prey Spotted"] = {
193252,
251987,
},
["Credit - Shard Collected"] = {
193253,
},
["Bleeding Profusely"] = {
193261,
},
["Credit - Vethir Freed"] = {
193262,
},
["Nature's Remembrance"] = {
193264,
},
["Transform - Seacursed Spearman"] = {
193266,
},
["Grabbing Smash"] = {
193268,
193276,
209824,
},
["Activate Essence Pool"] = {
193269,
193277,
193278,
},
["Wall Smash"] = {
193275,
209827,
},
["Son of Goredome"] = {
193279,
},
["Vyrkul Vigor"] = {
193283,
},
["Cancel Huln Charge"] = {
193286,
},
["Visage of the Vrykul"] = {
193287,
},
["Cosmetic - Alpha State 10%"] = {
193288,
272647,
},
["Mist Repulsion"] = {
193289,
},
["Herbalism Journal"] = {
193290,
},
["7.0 Stormheim - Vignette Reward - Head Squid - BJI"] = {
193291,
},
["Aethril"] = {
193292,
193293,
193294,
211262,
211268,
},
["Dreamleaf"] = {
193295,
193296,
193297,
211263,
211269,
},
["Foxflower"] = {
193298,
193299,
193300,
211085,
211264,
},
["Fjarnskaggl"] = {
193301,
193302,
193303,
211098,
211266,
},
["Starlight Rose"] = {
193304,
193305,
193306,
211100,
211267,
},
["Felwort"] = {
193307,
193308,
193309,
211090,
211265,
},
["Throw Vykrul Toy Boat"] = {
193310,
},
["Aviana's Gift"] = {
193313,
296240,
},
["Call Vethir"] = {
193327,
193328,
193329,
193330,
193336,
193341,
193342,
},
["Helheim Spirit Memory"] = {
193333,
},
["Jump to Fury Scenario"] = {
193334,
193335,
232639,
232731,
232825,
},
["Fenri's Bite"] = {
193339,
193340,
},
["Template - Cone AoE Weapon % Damage"] = {
193343,
},
["Chaosblast"] = {
193344,
},
["Barnacle-Encrusted Gem"] = {
193345,
},
["Ruthless Precision"] = {
193357,
},
["Grand Melee"] = {
193358,
315997,
1259469,
},
["True Bearing"] = {
193359,
},
["ABuczacki Test Spell"] = {
193360,
},
["Ping Vethir"] = {
193362,
},
["Recipe: Scroll of Forgotten Knowledge"] = {
193363,
},
["Absorbing"] = {
193365,
217184,
239492,
280636,
290822,
291566,
294032,
294034,
342342,
342345,
342346,
342347,
368709,
369028,
373154,
373155,
374068,
},
["Grounded Mana"] = {
193366,
},
["Crispin"] = {
193368,
},
["Arcane Orb Visual"] = {
193369,
},
["Tadpole Negotiations"] = {
193370,
194133,
},
["Call to the Void"] = {
193371,
247795,
281032,
281033,
316826,
1227304,
},
["Bellow of the Deeps"] = {
193375,
193376,
},
["Astral Portal"] = {
193377,
204688,
206486,
210252,
},
["Herbalism Trap - Aethril"] = {
193378,
},
["Herbalism Trap - Dreamleaf (Healthy)"] = {
193379,
},
["Herbalism Trap - Dreamleaf (Nightmare)"] = {
193380,
},
["Herbalism Trap - Foxflower"] = {
193381,
},
["Herbalism Trap - Fjarnskaggl"] = {
193382,
},
["Herbalism Trap - Starlight Rose"] = {
193383,
},
["Herbalism Trap - Felwort"] = {
193384,
},
["Pelted"] = {
193385,
},
["The Keystone: Quest Completion -  Play Metamorphosis Scene"] = {
193387,
},
["Emmigosa"] = {
193388,
},
["Clear Mirrors"] = {
193389,
},
["Started Turned Left"] = {
193390,
},
["Started Turned Right"] = {
193391,
},
["Tiny Fire"] = {
193401,
},
["Activate Object - Custom"] = {
193405,
},
["Player Tether"] = {
193407,
},
["Summon Restless Ancestor"] = {
193410,
},
["Player Teather Visual"] = {
193413,
},
["Ghost State V2 (Blue)"] = {
193414,
246418,
},
["Herbalism Technique: Aethril (Rank 1)"] = {
193415,
},
["Herbalism Technique: Aethril (Rank 2)"] = {
193416,
},
["Herbalism Technique: Aethril (Rank 3)"] = {
193417,
},
["Herbalism Technique: Dreamleaf (Rank 1)"] = {
193418,
},
["Herbalism Technique: Dreamleaf (Rank 2)"] = {
193419,
},
["Herbalism Technique: Dreamleaf (Rank 3)"] = {
193420,
},
["Herbalism Technique: Foxflower (Rank 1)"] = {
193421,
},
["Herbalism Technique: Foxflower (Rank 2)"] = {
193422,
},
["Herbalism Technique: Foxflower (Rank 3)"] = {
193423,
},
["Herbalism Technique: Fjarnskaggl (Rank 1)"] = {
193424,
},
["Herbalism Technique: Fjarnskaggl (Rank 2)"] = {
193425,
},
["Herbalism Technique: Fjarnskaggl (Rank 3)"] = {
193426,
},
["Herbalism Technique: Starlight Rose (Rank 1)"] = {
193427,
},
["Herbalism Technique: Starlight Rose (Rank 2)"] = {
193428,
},
["Herbalism Technique: Starlight Rose (Rank 3)"] = {
193429,
},
["Herbalism Technique: Felwort (Rank 1)"] = {
193430,
},
["Herbalism Technique: Felwort (Rank 2)"] = {
193431,
},
["Herbalism Technique: Felwort (Rank 3)"] = {
193432,
},
["Bleakwater Jelly"] = {
193434,
},
["Eche'ro Summon"] = {
193436,
193437,
},
["Fall of Ysera Kill Credit"] = {
193441,
193519,
},
["ABuczacki Test Spell 2 (AJB)"] = {
193442,
},
["Air Bubble Area Trigger"] = {
193447,
},
["Shaman Events Debug"] = {
193450,
},
["Gaze of the Legion"] = {
193456,
224804,
224805,
},
["Eche'ro's Entanglement"] = {
193464,
},
["Bow"] = {
193466,
197431,
197434,
433684,
1215002,
},
["Mastery: Sniper Training"] = {
193468,
},
["Eternal Call to the Void"] = {
193470,
336214,
336216,
344751,
344753,
},
["Mercenary Contract"] = {
193472,
193475,
1246360,
1246361,
1248320,
},
["I am THE DOOMHAMMER"] = {
193474,
},
["Shaft of Light"] = {
193476,
},
["Recipe: Darkmoon Card of the Legion"] = {
193479,
},
["Challenge King Tor"] = {
193481,
},
["Challenge King Ranulf"] = {
193482,
},
["Challenge King Bjorn"] = {
193483,
},
["Challenge King Haldor"] = {
193484,
},
["Tempest Attunement"] = {
193491,
197150,
197153,
211882,
},
["OLD -  Fly to Broken Shore"] = {
193492,
},
["Fathnyr's Revenge"] = {
193495,
},
["Rising Tide"] = {
193497,
201977,
201981,
264820,
264825,
268690,
268691,
270892,
287519,
371425,
},
["Fathnyr's Revenge Proc"] = {
193498,
},
["Queue for Ashran as Opposite Faction"] = {
193499,
},
["Damage Self 20%"] = {
193500,
},
["Return to Valhallas"] = {
193501,
},
["Doomhammer Rocks Visual"] = {
193503,
},
["Vethir Land Trigger"] = {
193504,
},
["Fel Bombardment"] = {
193506,
193507,
194689,
221129,
221130,
221133,
221134,
221135,
234067,
234068,
235083,
235084,
235085,
235982,
235998,
242723,
242728,
242729,
244150,
244532,
244533,
244536,
245219,
246220,
251092,
251093,
337775,
337849,
345604,
360850,
360852,
360854,
360855,
371764,
389969,
389972,
389973,
},
["Stinging Shards"] = {
193508,
193509,
193511,
193512,
193999,
},
["Stormborne Whelpling"] = {
193514,
},
["Valarjar Ghost Visual"] = {
193515,
},
["Summon Torgus"] = {
193516,
193699,
},
["Nightmare Flight Test"] = {
193517,
},
["Havi Transform"] = {
193518,
230410,
},
["Start: Demon Hunters - Play Scene"] = {
193525,
},
["Summon Tharillon"] = {
193528,
},
["Dead Wood"] = {
193529,
},
["Aspect of the Wild"] = {
193530,
},
["Deeper Stratagem"] = {
193531,
},
["Steady Focus"] = {
193533,
193534,
},
["Recipe: Steamy Romance Novel"] = {
193542,
},
["Doomhammer Approach Aura"] = {
193544,
},
["Iron Stomach"] = {
193546,
},
["Fel Crystal Infusion"] = {
193547,
},
["Bloodtotem War Harness Visual"] = {
193551,
},
["Mount Vehicle"] = {
193555,
},
["Summon Nightfallen"] = {
193560,
193561,
},
["Summon Nightmare Creeper"] = {
193562,
},
["Heavy Fish"] = {
193563,
},
["Arise, Fallen"] = {
193566,
193594,
203775,
},
["Foxflower Scraps"] = {
193567,
193568,
193569,
193570,
},
["Taunted!"] = {
193571,
},
["Energized Manafiend"] = {
193572,
},
["Summon Frenzied Fox"] = {
193573,
},
["Recall Glaive"] = {
193575,
211068,
},
["Skewering"] = {
193576,
193577,
227837,
},
["Soul Bind"] = {
193582,
212107,
212108,
212110,
212112,
212129,
212130,
215259,
},
["Crashing Tides"] = {
193584,
},
["Francis Serbacon's Instructions"] = {
193586,
},
["Empowered Manafiend"] = {
193588,
},
["Empyreal Manafiend"] = {
193589,
},
["Teleport: Suramar Intro"] = {
193590,
},
["Ping Havi"] = {
193593,
},
["Static Nova"] = {
193597,
220079,
},
["Tentacle Whirl"] = {
193598,
193599,
},
["Summon Archmage 2"] = {
193602,
},
["Ink Blot"] = {
193603,
},
["Arcane Shield Visual"] = {
193606,
245698,
},
["Double Strike"] = {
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
413473,
413474,
470296,
470316,
},
["Fel Seed"] = {
193612,
193613,
193615,
},
["Catalyzing Arcane Sequence"] = {
193618,
},
["Bill Spearshaker's Instructions"] = {
193621,
},
["Hammer of Khaz'goroth"] = {
193622,
},
["Shadowplay"] = {
193623,
},
["Excess Lightning"] = {
193624,
193625,
},
["Teleport: Stormshield Hold (PvP Zone)"] = {
193626,
},
["Teleport: Warspear Outpost (PvP Zone)"] = {
193627,
},
["Gloom Rush"] = {
193628,
193630,
193634,
},
["Watery Splash"] = {
193636,
233371,
240066,
241514,
241989,
},
["Dragon's Wrath"] = {
193638,
193692,
193693,
193791,
193792,
193793,
193794,
193819,
250251,
},
["Bone Chomp"] = {
193639,
},
["Elaborate Planning"] = {
193640,
193641,
},
["Mind Shattering"] = {
193643,
},
["To the Pain"] = {
193644,
},
["Thoughts of Insanity"] = {
193647,
},
["Cosmetic - Knocked Out"] = {
193649,
193650,
},
["Backwards dash prototype"] = {
193653,
},
["Flame of Woe"] = {
193661,
193662,
193706,
193708,
201149,
207509,
207510,
},
["Cursing Eagle"] = {
193666,
},
["Rowing"] = {
193667,
202034,
217888,
274493,
288893,
288908,
},
["Savage Blade"] = {
193668,
},
["Basic Dimensional Rifting"] = {
193669,
193671,
193672,
193673,
193674,
193675,
193676,
193677,
},
["Cursed Roc"] = {
193670,
},
["Backwards dash prototype B"] = {
193678,
},
["Whitewater Tsunami"] = {
193679,
},
["Skyhorn Nestling"] = {
193680,
},
["Spectre"] = {
193681,
195138,
243828,
243904,
244132,
},
["Beckon Storm"] = {
193682,
193683,
},
["Mist of the Watchers"] = {
193684,
},
["Fall of Ysera phase 2 to 3 play scene"] = {
193685,
},
["Ragged Slash"] = {
193686,
400941,
},
["Summon Sand Piper"] = {
193687,
},
["Generic Teleport Flying/Falling Player To Safe Loc Area Aura (Draenor)"] = {
193690,
},
["Generic Teleport Safe Loc (Draenor)"] = {
193691,
},
["Prestigious War Steed"] = {
193695,
},
["Thud!"] = {
193697,
},
["Curse of the Witch"] = {
193698,
193700,
193712,
193716,
193717,
193720,
194197,
},
["Holy Prayer"] = {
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
["Ready to Ride"] = {
193707,
293893,
},
["Warrior Order Formation Scene"] = {
193709,
},
["Cancel/Complete Scene - Order Formation"] = {
193711,
},
["Smoldering Infernal Core"] = {
193713,
193714,
241200,
241201,
},
["Zen Relocation"] = {
193721,
},
["Permanent Feign Death (Dead, untrackable, Immune, Burned Visual - Fel)"] = {
193723,
},
["Zen Travel"] = {
193724,
193733,
},
["Aggramar's Wrath"] = {
193735,
193736,
},
["Permanent Feign Death (Dead, untrackable, Immune, Burned Visual - Fel Flames)"] = {
193742,
},
["Aegis of Aggramar"] = {
193743,
193765,
193769,
193781,
193783,
193940,
193983,
193988,
193991,
194001,
194043,
194126,
194214,
202709,
202711,
234083,
234104,
234114,
234125,
235062,
235065,
235072,
235469,
235485,
235486,
235550,
235552,
238406,
238410,
239349,
239350,
241387,
},
["Retrieving the Doomhammer"] = {
193745,
193746,
193747,
193749,
},
["Recipe: Glyph of Tattered Wings"] = {
193748,
},
["Gateway: The Fel Hammer"] = {
193752,
203582,
},
["Dreamwalk"] = {
193753,
204874,
208746,
293887,
},
["Call Eagle Spirit"] = {
193756,
194058,
194059,
194060,
205362,
},
["Naaru Lightshift"] = {
193757,
205041,
},
["Ritual of Return"] = {
193758,
205573,
},
["Teleport: Hall of the Guardian"] = {
193759,
204287,
214991,
216920,
},
["Tainted Blade"] = {
193760,
},
["Extraction Point"] = {
193761,
202535,
},
["Wrath Expended"] = {
193763,
},
["Gaze of the Magna"] = {
193764,
},
["Spark Blast"] = {
193766,
193770,
},
["Cosmetic - Spell Visuals Test"] = {
193771,
},
["Shocked"] = {
193772,
194902,
244748,
250224,
291534,
355683,
358168,
1235615,
1240378,
1261905,
},
["Collect Root Samples"] = {
193775,
},
["Exctracting Samples"] = {
193776,
},
["Destroy Legion Structure"] = {
193782,
},
["Aethril Grow"] = {
193784,
193809,
},
["Dreamleaf Grow"] = {
193785,
193810,
},
["Foxflower Grow"] = {
193787,
193811,
},
["Fjarnskaggl Grow"] = {
193788,
193812,
},
["Starlight Rose Grow"] = {
193789,
193813,
},
["Felwort Grow"] = {
193790,
193814,
},
["Plant Aethril"] = {
193795,
},
["Plant Dreamleaf"] = {
193797,
},
["Plant Foxflower"] = {
193798,
},
["Plant Fjarnskaggl"] = {
193799,
},
["Plant Starlight Rose"] = {
193800,
},
["Plant Felwort"] = {
193801,
},
["Plant Seed"] = {
193802,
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
["Teleport: Stormshield PvP Vendors"] = {
193807,
},
["Teleport: Warspear PvP Vendors"] = {
193808,
},
["Recently Left Ashran"] = {
193816,
},
["Unleash Fury"] = {
193817,
196799,
},
["Ragnarok"] = {
193826,
193827,
193828,
193845,
202494,
},
["Spike-Toed Booterang"] = {
193832,
},
["Murloc Weapon"] = {
193834,
},
["Blessing of the Highfather"] = {
193837,
},
["Time-Lost"] = {
193838,
},
["Tattooing"] = {
193839,
},
["Odd Feeling"] = {
193841,
},
["Heartbroken Frenzy"] = {
193843,
},
["Brew Spray"] = {
193851,
},
["Divide"] = {
193852,
347249,
347414,
1245634,
},
["Bonespeaker Ink"] = {
193854,
},
["Kick Bowl"] = {
193856,
209991,
},
["Eonar's Grace"] = {
193857,
193859,
193871,
193873,
},
["Elune's Divine Grace"] = {
193860,
},
["Faded Grace"] = {
193867,
},
["Teleport in"] = {
193869,
},
["Runescribed Tattoos"] = {
193872,
},
["Abolish Magic"] = {
193874,
196297,
196352,
196360,
},
["Mind Quickness"] = {
193877,
195305,
213540,
213546,
213549,
213552,
213555,
},
["Initiation"] = {
193878,
213539,
213541,
213547,
213550,
213553,
213556,
225596,
},
["Train of Thought"] = {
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
["Disc of Norgannon"] = {
193880,
},
["Zen Escape"] = {
193889,
194151,
},
["Fel Stone Destruction"] = {
193890,
},
["DH_Template_Passive"] = {
193891,
},
["Shadow Clone"] = {
193892,
193893,
193894,
193895,
197701,
209233,
209234,
209235,
219083,
219085,
227652,
227653,
227654,
249072,
249073,
},
["Demon Reborn"] = {
193897,
},
["Summon Hunter Pet - Plainstrider"] = {
193917,
},
["A Final Offer: Kil'jaeden Base FX"] = {
193920,
},
["Impaling Shard"] = {
193941,
},
["Ooze Puddle"] = {
193942,
194006,
},
["Broot"] = {
193943,
},
["Create Static Field Trap"] = {
193945,
},
["Huln Flashback: Eche'ro Found"] = {
193946,
},
["Murloc Viking"] = {
193947,
193948,
193949,
193950,
},
["Barbed Spit"] = {
193951,
275113,
},
["Barbed Web"] = {
193953,
193956,
215023,
260044,
},
["Bear"] = {
193954,
1266182,
},
["Dust Bunny Visual"] = {
193955,
},
["Throw Vykrul Toy Boat Impact"] = {
193957,
},
["Kvaldir Bear Trap"] = {
193958,
},
["Forgotten History"] = {
193959,
},
["Golganneth's Fury"] = {
193960,
},
["Vrykul Armament"] = {
193965,
193971,
193974,
},
["Razors"] = {
193967,
193968,
193969,
193973,
207174,
},
["Mercenary Shapeshift"] = {
193970,
},
["Titanic Exhaustion"] = {
193972,
},
["Skovald Intro Conversation"] = {
193975,
201938,
},
["Winds of Northrend"] = {
193977,
},
["Summon Da-Nel"] = {
193978,
224344,
},
["Fire Effect"] = {
193981,
392736,
},
["The Coming Storm 1"] = {
193982,
},
["Cosmetic - Channel - Shackled Spirit Beam"] = {
193990,
},
["Bulwark of Khaz'goroth"] = {
193993,
194012,
},
["Rescinding Might"] = {
193996,
},
["Pull"] = {
193997,
193998,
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
["Creeping Shadows"] = {
194002,
232664,
232672,
234369,
234370,
234382,
},
["Tremble in Fear"] = {
194005,
},
["Test for the Aegis"] = {
194008,
},
["Test for Aegis"] = {
194009,
},
["Stalker's Handbook"] = {
194013,
},
["Ghost State V2 (Blue w/ Alpha)"] = {
194014,
310785,
},
["I had the Aegis"] = {
194015,
},
["Void Corruption"] = {
194016,
307019,
313283,
316821,
316822,
427329,
427433,
427461,
430511,
449292,
464919,
471002,
471024,
1237906,
1239052,
1256268,
1262937,
},
["Mental Fortitude"] = {
194018,
194022,
377065,
377066,
},
["Before the Storm Credit"] = {
194020,
},
["Thrive in the Shadows"] = {
194024,
194025,
},
["Sinister Thoughts"] = {
194026,
},
["7.0 Stalker's Mark Special Loot - JPCH"] = {
194028,
},
["Free Kayn: Master"] = {
194029,
},
["Attachment Test"] = {
194045,
},
["Swift Spectral Rylak"] = {
194046,
},
["Thalyssra's Bolt"] = {
194047,
},
["Arcane Smolder"] = {
194049,
237253,
},
["Mana Siphon"] = {
194050,
194617,
},
["Death's Frenzy"] = {
194053,
},
["Stalker's Vision"] = {
194054,
},
["Thalyssra's Bolt Barrage"] = {
194055,
195220,
195235,
},
["Stone Burst"] = {
194056,
},
["Pack Belongings"] = {
194057,
},
["Ping Nearby Stag"] = {
194061,
},
["Call Stag"] = {
194062,
},
["A Mother's Love"] = {
194064,
194070,
194071,
216319,
216320,
239859,
239860,
239863,
},
["Burned Corpse"] = {
194072,
},
["Fel Creep"] = {
194073,
194091,
203527,
211833,
216689,
218157,
232128,
232129,
232130,
247267,
},
["Gravity"] = {
194074,
194081,
213038,
213039,
213040,
1227548,
1228525,
1261173,
1261174,
1273103,
1273105,
},
["Potion of Cowardly Flight"] = {
194076,
},
["Nightmareburst"] = {
194080,
},
["Torment Dreams"] = {
194085,
},
["Cosmetic - Kvaldir Fog Shield"] = {
194087,
},
["Unleash the Shadows"] = {
194093,
377814,
},
["Huln Kill Stack"] = {
194094,
},
["Hell Burst"] = {
194098,
194100,
},
["Bile Breath"] = {
194099,
},
["Poisonous Sludge"] = {
194101,
194102,
},
["Poisonous Slam"] = {
194106,
},
["Skyhorn War Harness Visual"] = {
194109,
},
["Gift of the Storm"] = {
194110,
},
["Claim the Aegis!"] = {
194112,
},
["Huln Flashback: Huln Eche'ro Credit"] = {
194115,
},
["Cinderwitch Phase"] = {
194117,
},
["Frenzied Gore"] = {
194118,
},
["Self Slow"] = {
194125,
},
["7.0 Dalaran - Shoe Shiner Disappear"] = {
194127,
},
["Stormcaller Mylra"] = {
194134,
194212,
218153,
},
["Mylra Mount and Earth Shield Check Aura"] = {
194135,
},
["Disorienting Stomp"] = {
194136,
194138,
194139,
},
["Throw Grappling Rope"] = {
194137,
},
["Fel Stone Destruction Event"] = {
194141,
},
["Mod Scale -80%"] = {
194145,
},
["Legion Hologram"] = {
194150,
},
["Zen Escape Fade"] = {
194152,
},
["Ancient Emerge"] = {
194159,
},
["Stonehide Leather"] = {
194161,
194162,
194163,
},
["Stormscale"] = {
194164,
194165,
194166,
},
["Felhide"] = {
194167,
194168,
194169,
},
["Unbroken Tooth"] = {
194170,
},
["Unbroken Claw"] = {
194171,
},
["Nightmare Horror"] = {
194172,
},
["Legion Butchery"] = {
194173,
},
["Skinning Journal"] = {
194174,
},
["Summon Hologram"] = {
194177,
231698,
},
["Call Ancient Protector"] = {
194178,
},
["Sphere of Insanity"] = {
194179,
194182,
194200,
194225,
194230,
194238,
},
["Before the Storm - Abandon"] = {
194181,
197174,
197175,
},
["Mylra's Magma Totem"] = {
194183,
194188,
},
["Horrific Bite"] = {
194184,
},
["Mylra's Magma Totem Passive"] = {
194187,
},
["Spider Surprise"] = {
194189,
},
["It's You Surprise"] = {
194195,
},
["Taking the Warswords"] = {
194198,
194199,
194201,
},
["Cenarius Summon"] = {
194202,
},
["Legion Gutting"] = {
194203,
},
["6TD_Web_B03 State"] = {
194204,
},
["Chill of Icecrown"] = {
194206,
},
["Fel Spikes"] = {
194208,
194211,
194217,
194219,
194297,
199094,
199096,
199099,
199188,
199447,
},
["Fall of Ysera"] = {
194213,
232602,
298921,
},
["Cosmic Scythe"] = {
194216,
194218,
194666,
194667,
198580,
205330,
227038,
},
["Piercing Shard"] = {
194220,
194221,
1216204,
},
["Fire at Will"] = {
194224,
},
["Deathsong"] = {
194228,
194241,
215588,
},
["Summon Shackled Servitor"] = {
194231,
},
["Nether Rip"] = {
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
["Time-Lost Mirror"] = {
194233,
194812,
},
["Reignition Overdrive"] = {
194234,
},
["Interdimensional Mirror"] = {
194236,
194292,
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
["Pyroclasmic Paranoia"] = {
194239,
},
["Foul Aura"] = {
194243,
},
["Deathsinging"] = {
194245,
},
["Summon Aviash"] = {
194255,
194256,
194359,
198214,
198216,
283259,
283264,
},
["Summon Lasan Skyhorn"] = {
194258,
},
["Shackled Servitor"] = {
194259,
194260,
},
["The Witchqueen - Clean Up"] = {
194263,
},
["Capture Kodo"] = {
194264,
194271,
},
["Void Snap"] = {
194266,
},
["Seaforium Blasting Stick"] = {
194267,
194268,
194270,
194299,
194302,
194303,
194304,
194307,
194336,
194337,
},
["Writhing Pain"] = {
194273,
194274,
},
["Wyvern Hatchet Toss"] = {
194275,
},
["Caltrops"] = {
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
1315057,
},
["Dispell"] = {
194283,
195543,
},
["Summon Priestess Driana"] = {
194285,
},
["Reactivate Arcane Construct"] = {
194290,
},
["Fel Piglet"] = {
194294,
},
["Marked for Punishment"] = {
194296,
},
["Axe Impact"] = {
194300,
},
["Bestial Fury"] = {
194306,
256971,
256986,
},
["Great Balls of Fire"] = {
194313,
},
["Everburning Consumption"] = {
194314,
},
["Molten Skin"] = {
194315,
},
["Cauterizing Blink"] = {
194316,
194318,
280015,
280173,
280177,
},
["Horrid Breath"] = {
194317,
231340,
231351,
231353,
231354,
231356,
231359,
},
["Test Periodc"] = {
194322,
},
["Hidden No More: Eye Beam 01 [Male]"] = {
194326,
},
["Pyretic Incantation"] = {
194329,
194331,
},
["Plump Jelly"] = {
194330,
},
["Beamed"] = {
194333,
},
["Reward 1 Invasion Credit"] = {
194338,
},
["The Coming Storm 2"] = {
194339,
},
["The Coming Storm 3"] = {
194340,
},
["The Coming Storm 4"] = {
194341,
},
["Dismantling"] = {
194349,
237243,
248566,
248593,
248594,
248595,
251834,
1245653,
},
["Clear Focus"] = {
194350,
},
["Geth'xun Attempts to Grab Doomhammer - Scene"] = {
194353,
},
["Flamescowl Aura"] = {
194354,
},
["Dark Luck"] = {
194356,
},
["Nursery Spider"] = {
194357,
},
["Wreath of Flames"] = {
194360,
},
["Tend"] = {
194361,
194370,
342614,
},
["Scene Cleanup"] = {
194362,
228584,
},
["Hidden No More: Eye Beam 02"] = {
194366,
},
["Hidden No More: Quest Abandon"] = {
194376,
},
["Dream Mist"] = {
194377,
},
["Time-lost Echo"] = {
194380,
},
["Ley Affinity"] = {
194383,
},
["Infusing"] = {
194390,
238431,
315453,
326968,
326983,
329328,
329331,
329334,
329337,
332921,
359575,
359708,
373798,
1234208,
1246956,
1256227,
1256228,
1264909,
1269187,
},
["Time-Lost Echo"] = {
194391,
194671,
},
["Nightwatch Swooper"] = {
194393,
},
["Murky Slime Start"] = {
194394,
},
["Way of the Cobra"] = {
194397,
},
["Decaying Roots"] = {
194401,
373897,
373899,
},
["Spitting Cobra"] = {
194407,
237838,
257891,
},
["Deathwing Fiery Ghost Visual"] = {
194413,
},
["Soul Cage"] = {
194414,
194426,
200063,
304276,
304279,
307845,
307846,
324457,
324458,
327651,
},
["Suramar Cinematic"] = {
194415,
298925,
},
["Saylanna's Infusion"] = {
194417,
194418,
194419,
},
["Remove Saylanna's Infusion"] = {
194422,
},
["Skull Artifact Visual"] = {
194428,
},
["Nightmare Bomb [PH EFFECT]"] = {
194433,
},
["Plague-Ridden Stab"] = {
194436,
},
["Six Pound Barrel"] = {
194442,
194443,
},
["Eyir's Spear"] = {
194444,
194454,
},
["Vision of Scales"] = {
194448,
},
["Fel Spray"] = {
194452,
418034,
1253811,
1253813,
},
["Scatter Bomb"] = {
194457,
194458,
},
["Highblade's Will"] = {
194462,
},
["Eclipse Dragonhawk"] = {
194464,
},
["Convalesce"] = {
194465,
194507,
},
["Phoenix's Flames"] = {
194466,
224637,
},
["Waygate Transfer"] = {
194471,
194474,
194477,
194479,
},
["Teleport from Huln Flashback"] = {
194472,
194587,
231726,
},
["Infernal Cleave"] = {
194473,
219020,
239166,
252007,
},
["Holy Rune"] = {
194475,
194476,
1327807,
1327832,
1327833,
1327834,
1328016,
},
["Throw Bandage"] = {
194478,
},
["Mark of the Ashtongue"] = {
194481,
},
["Summon Belamy Brigands"] = {
194483,
},
["Force Players to Summon Mylra"] = {
194485,
},
["Encircling Winds"] = {
194486,
194493,
},
["Spear Leap"] = {
194489,
194490,
277495,
277496,
},
["Force Cast - Encircling Winds"] = {
194494,
},
["Shackle Soul"] = {
194497,
194531,
327080,
327499,
},
["Hurl Wrench"] = {
194498,
},
["Captured Shieldmaiden"] = {
194499,
},
["Devastating Stomp"] = {
194500,
225249,
313967,
},
["Tormenting Breath"] = {
194501,
},
["Shroud Strike"] = {
194506,
202174,
202434,
226245,
226493,
277046,
},
["Power Word: Radiance"] = {
194509,
218589,
},
["Focused Light"] = {
194513,
339984,
1238436,
1238705,
1238712,
1241688,
1280061,
1281669,
},
["Aspirant's Leap"] = {
194515,
194516,
},
["Will of the Vrykul"] = {
194524,
},
["Will of the Iron Dwarves"] = {
194525,
},
["Will of the Taunka"] = {
194526,
},
["Incite Madness"] = {
194529,
194533,
},
["Testing Lock"] = {
194530,
},
["Captured Runecarver"] = {
194532,
},
["Holy Word: Sanctuary"] = {
194536,
194537,
},
["Summon Brackish Deluge"] = {
194540,
},
["Remove Ley Affinity"] = {
194542,
},
["Will of Northrend"] = {
194544,
},
["Felbound"] = {
194546,
226203,
233757,
233795,
235009,
236632,
1266762,
},
["Scooch Left"] = {
194549,
},
["Scooch Right"] = {
194550,
},
["Set Self to Pit Lord Death Phase"] = {
194551,
},
["Commendation of the Kirin Tor"] = {
194553,
},
["Egg-splosion"] = {
194555,
},
["Summon Phoenix Egg"] = {
194556,
194567,
},
["Commendation of the Ebon Blade"] = {
194558,
},
["Commendation of the Argent Crusade"] = {
194559,
},
["Commendation of the Sons of Hodir"] = {
194561,
},
["Commendation of the Wyrmrest Accord"] = {
194562,
},
["Summon Warmonger Headbutt"] = {
194563,
},
["Love Seat"] = {
194565,
194582,
194623,
},
["Conversation: Khadgar & Saurfang"] = {
194566,
},
["Commendation of the Consortium"] = {
194568,
},
["Commendation of The Sha'tar"] = {
194569,
},
["Commendation of Thrallmar"] = {
194570,
},
["Infusion Credit"] = {
194572,
217196,
},
["Flames of Life"] = {
194573,
},
["Commendation of Honor Hold"] = {
194574,
},
["Commendation of the Cenarion Expedition"] = {
194575,
},
["Commendation of the Keepers of Time"] = {
194576,
},
["Item - Hourglass of Eternity Mirror Image"] = {
194577,
},
["Commendation of Lower City"] = {
194578,
},
["Item - Hourglass of Eternity Summon"] = {
194579,
},
["Replace Unarmed with 1H"] = {
194580,
},
["Item - Hourglass of Eternity Force Player Cast"] = {
194581,
},
["Bone Hammer"] = {
194583,
},
["Lock and Load"] = {
194594,
194595,
371952,
474190,
},
["Madness of Morphael"] = {
194596,
},
["Primal Torment"] = {
194598,
},
["Amateur Hour: Confront Hunter"] = {
194600,
},
["Taint of the Sea"] = {
194602,
197262,
197264,
197517,
198110,
215670,
215672,
215695,
227937,
228054,
228088,
228102,
228515,
230268,
231329,
231459,
232375,
},
["Soulless Scream"] = {
194603,
194841,
},
["Spear of Anguish"] = {
194604,
235923,
235924,
235932,
235933,
238442,
242605,
242606,
242607,
242608,
242796,
243644,
246708,
332251,
},
["Commendation of the Horde Expedition"] = {
194609,
},
["Shroud Bolt"] = {
194610,
},
["Agonizing Swipe"] = {
194612,
},
["Commendation of the Alliance Vanguard"] = {
194613,
},
["Wild Shot"] = {
194614,
},
["Harpy's Scream"] = {
194616,
},
["Conjure Baleful Eye"] = {
194620,
},
["Conjure Baleful Eyes"] = {
194621,
},
["Bug Testing - Tier Transition"] = {
194622,
},
["Beam TEST"] = {
194628,
},
["Expunge"] = {
194629,
194630,
194631,
244994,
245525,
329719,
329725,
329742,
329758,
365585,
432601,
},
["Mana Siphon Shrink"] = {
194634,
},
["Item - Hourglass of Eternity - Spawn Whisper"] = {
194635,
},
["Cursed Rend"] = {
194636,
},
["Curse of Hope"] = {
194640,
},
["Play drum 3, summon NPCs, kill credit"] = {
194647,
},
["Item - Hourglass of Eternity - Despawn Whisper"] = {
194652,
},
["Runic Longevity"] = {
194653,
},
["Mana Siphon Shrink Stack"] = {
194654,
},
["Rapid Decomposition"] = {
194662,
255203,
},
["Ghostly Rage"] = {
194663,
228611,
},
["Spirit Journey"] = {
194669,
208158,
214530,
256697,
368054,
368071,
368793,
368812,
},
["Temporal Fissure"] = {
194670,
194672,
},
["Through Fire and Flame"] = {
194676,
194677,
},
["Fire and Flame"] = {
194678,
194680,
},
["Foul Bile"] = {
194686,
194687,
194688,
208044,
},
["Warhide Bindings"] = {
194695,
194703,
194711,
},
["Warhide Belt"] = {
194696,
194704,
194716,
},
["Warhide Shoulderguard"] = {
194697,
194705,
194717,
},
["Warhide Pants"] = {
194698,
194706,
194712,
},
["Warhide Mask"] = {
194699,
194707,
194713,
},
["Warhide Gloves"] = {
194700,
194708,
194714,
},
["Warhide Footpads"] = {
194701,
194709,
194715,
},
["Warhide Jerkin"] = {
194702,
194710,
194718,
},
["Dreadleather Bindings"] = {
194719,
194727,
194787,
},
["Dreadleather Belt"] = {
194720,
194728,
194788,
},
["Dreadleather Shoulderguard"] = {
194721,
194729,
194789,
},
["Dreadleather Pants"] = {
194722,
194730,
194786,
},
["Dreadleather Mask"] = {
194723,
194731,
194784,
},
["Dreadleather Gloves"] = {
194724,
194732,
194790,
},
["Dreadleather Footpads"] = {
194725,
194733,
194785,
},
["Dreadleather Jerkin"] = {
194726,
194734,
194791,
},
["Battlebound Armbands"] = {
194735,
194743,
194751,
},
["Battlebound Girdle"] = {
194736,
194744,
194756,
},
["Battlebound Spaulders"] = {
194737,
194745,
194757,
},
["Battlebound Leggings"] = {
194738,
194746,
194752,
},
["Battlebound Warhelm"] = {
194739,
194747,
194753,
},
["Battlebound Grips"] = {
194740,
194748,
194754,
},
["Battlebound Treads"] = {
194741,
194749,
194755,
},
["Battlebound Hauberk"] = {
194742,
194750,
194758,
},
["Gravenscale Armbands"] = {
194759,
194767,
194796,
},
["Gravenscale Girdle"] = {
194760,
194768,
194797,
},
["Gravenscale Spaulders"] = {
194761,
194769,
194798,
},
["Gravenscale Leggings"] = {
194762,
194770,
194792,
},
["Gravenscale Warhelm"] = {
194763,
194771,
194794,
},
["Gravenscale Grips"] = {
194764,
194772,
194799,
},
["Gravenscale Treads"] = {
194765,
194773,
194793,
},
["Gravenscale Hauberk"] = {
194766,
194774,
194795,
},
["Flaming Hoop"] = {
194775,
213325,
},
["Leather Pet Bed"] = {
194776,
},
["Leather Pet Leash"] = {
194778,
213314,
445569,
},
["Leather Love Seat"] = {
194779,
},
["Elderhorn Riding Harness"] = {
194780,
},
["General Trigger 10 to Chained Stuff"] = {
194802,
},
["Play drum 2, summon NPC, kill credit"] = {
194804,
},
["Play drum 1, summon NPCs, kill credit"] = {
194805,
},
["Imp Mother"] = {
194806,
},
["Grizzlesnout's Fang"] = {
194807,
},
["Recipe List: Broken Isles Boots"] = {
194813,
},
["Drelanim Whisperwind"] = {
194814,
194816,
205733,
205737,
205738,
},
["Skinning Technique: Stonehide Leather (Rank 1)"] = {
194817,
},
["Skinning Technique: Stonehide Leather (Rank 2)"] = {
194818,
},
["Skinning Technique: Stonehide Leather (Rank 3)"] = {
194819,
},
["Skinning Technique: Stormscale (Rank 1)"] = {
194820,
},
["Skinning Technique: Stormscale (Rank 2)"] = {
194821,
},
["Skinning Technique: Stormscale (Rank 3)"] = {
194822,
},
["Skinning Technique: Felhide (Rank 1)"] = {
194823,
},
["Skinning Technique: Felhide (Rank 2)"] = {
194824,
},
["Skinning Technique: Felhide (Rank 3)"] = {
194825,
},
["Skinning Technique: Unbroken Tooth"] = {
194826,
},
["Skinning Technique: Unbroken Claw"] = {
194827,
},
["Skinning Technique: Legion Butchery"] = {
194828,
},
["Skinning Technique: Legion Gutting"] = {
194829,
},
["Recipe: Warhide Jerkin"] = {
194830,
},
["Exhume"] = {
194837,
},
["Test Legion Creep"] = {
194838,
},
["Bonestorm"] = {
194844,
196528,
196545,
264700,
273384,
285267,
285268,
285269,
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
["Energy Trap"] = {
194845,
194848,
194863,
194867,
},
["Start Scenario"] = {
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
389597,
389621,
397735,
401289,
405490,
412898,
1293798,
},
["Dragonsfire Grenade"] = {
194855,
194858,
},
["Ping Nearby Bear"] = {
194857,
},
["Dragonsfire Conflagration"] = {
194859,
},
["Recipe List: Warhide Armor"] = {
194862,
},
["Leap!"] = {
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
},
["Toxic Arrow"] = {
194868,
},
["Mana Siphon Controller"] = {
194869,
194870,
},
["Fall Down"] = {
194871,
210465,
287135,
287136,
346953,
},
["Risstyn Convo 01"] = {
194876,
},
["Test Legion Spike"] = {
194877,
},
["Icy Talons"] = {
194878,
194879,
241267,
},
["Summon drogbar for drum quest"] = {
194889,
},
["Recipe: Battlebound Armor"] = {
194891,
},
["Recipe: Battlebound Hauberk"] = {
194892,
},
["Gestate Dummy"] = {
194894,
},
["Crippling Howl"] = {
194896,
},
["Drum 3, summon NPC 2"] = {
194897,
},
["Recipe: Broken Isles Helms"] = {
194898,
},
["Dark Arrow"] = {
194900,
194943,
443605,
443617,
448569,
448571,
},
["Level Up: Apprentice"] = {
194901,
},
["Posess Fel Beast"] = {
194903,
},
["Play drum 3 summon drogbar"] = {
194905,
},
["Drum 3 aura"] = {
194906,
},
["Sub-Zero"] = {
194907,
195752,
},
["Without Remorse"] = {
194910,
},
["Biting Winds"] = {
194911,
289625,
314132,
314134,
},
["Gathering Storm"] = {
194912,
211805,
260084,
260086,
260090,
273409,
273412,
273414,
273415,
288131,
376098,
376117,
376118,
376144,
376151,
376154,
377705,
385312,
394864,
454907,
1251356,
1251357,
1251366,
1251367,
1254864,
1254867,
1254869,
1254870,
1264790,
1264791,
1264796,
},
["Glacial Advance"] = {
194913,
195975,
232752,
281491,
391892,
394500,
},
["All Will Serve"] = {
194916,
},
["Pestilent Pustules"] = {
194917,
220211,
},
["Blighted Rune Weapon"] = {
194918,
195758,
},
["Improved Icebound Fortitude"] = {
194920,
},
["Taunt Guards"] = {
194923,
194967,
194968,
},
["Beyond the Gates"] = {
194926,
},
["Fel Secrets: Choice - Havoc/Vengeance"] = {
194938,
},
["Fel Secrets: Havoc Spec Chosen"] = {
194939,
},
["Fel Secrets: Vengeance Spec Chosen"] = {
194940,
},
["Unchained Dominance"] = {
194947,
245058,
245061,
},
["Recipe: Warhide Shoulderguard"] = {
194948,
},
["Recipe List: Highmountain Leatherworking"] = {
194952,
},
["Genn Taunt Dreadguard 04"] = {
194954,
},
["Genn Taunt Dreadguard 01"] = {
194955,
},
["Reap Soul"] = {
194956,
256542,
258399,
259088,
287848,
288011,
288012,
288388,
},
["Level Up: Journeyman"] = {
194957,
},
["Recreant"] = {
194958,
},
["Recipe List: Azsunian Leatherworking"] = {
194959,
},
["Soul Echoes"] = {
194960,
194966,
194969,
194981,
330462,
},
["Ashran Tour of Duty"] = {
194961,
},
["Level Up: Expert"] = {
194962,
},
["Recipe: Battlebound Spaulders"] = {
194965,
},
["Play drum 2, summon NPC 2, cast"] = {
194974,
},
["Play drum 2, summon NPC 3"] = {
194975,
},
["Recipe: Warhide Jerkin (Rank 2)"] = {
194976,
},
["Roar of Battle"] = {
194980,
},
["Hammer of Khazgoroth"] = {
194984,
194985,
},
["Fallen Vrykul"] = {
194988,
203038,
203058,
},
["Play drum 1, summon NPC 2"] = {
194989,
},
["Fel Trap"] = {
194990,
194991,
214735,
214806,
254943,
},
["Cry Havoc and Let Slip the Illidari!: Allari Taught"] = {
194996,
},
["Recipe List: Advanced Highmountain Leatherworking"] = {
194997,
},
["Quest Complete: Exorcism"] = {
195002,
},
["Recipe List: Advanced Azsunian Leatherworking"] = {
195003,
},
["Teleport to Second"] = {
195009,
},
["Chi - Teleport to First"] = {
195010,
},
["Teleport to Third"] = {
195012,
},
["Cry Havoc and Let Slip the Illidari!: Cyana Taught"] = {
195019,
},
["Cry Havoc and Let Slip the Illidari!: Kayn Taught"] = {
195020,
},
["Cry Havoc and Let Slip the Illidari!: Kor'vas Taught"] = {
195021,
},
["Cry Havoc and Let Slip the Illidari!: Mannethrel Taught"] = {
195022,
},
["Time Seal"] = {
195023,
},
["Mayla's Ascension"] = {
195026,
},
["Billowing Smoke Cloud"] = {
195027,
},
["Salvaging"] = {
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
["Shredder Pilot"] = {
195029,
},
["Defiant Strike"] = {
195031,
195033,
195035,
195036,
195038,
224473,
260040,
},
["Radiation Level"] = {
195034,
},
["Rejuvenating Waters"] = {
195043,
195046,
195060,
267602,
267606,
300557,
},
["Summon Zinnin"] = {
195044,
195045,
},
["Terrifying Rake"] = {
195047,
},
["Navarrogg Exit Teleport"] = {
195048,
},
["Burrowing Grubs"] = {
195049,
},
["Beaming Gaze"] = {
195051,
195054,
195058,
195061,
210156,
210157,
210160,
210161,
235826,
235828,
235829,
235831,
253990,
253991,
253993,
253994,
},
["Slimeweed Trigger"] = {
195053,
206943,
},
["Ping Slimeweed"] = {
195055,
},
["Call of the Warblades"] = {
195057,
195151,
195154,
208338,
208464,
},
["Cosmetic - Channel - Helya Empowers Warswords"] = {
195062,
},
["Summon Jubeka"] = {
195065,
195066,
},
["Summon Shinfel"] = {
195067,
195068,
},
["Assuming Leadership of Earthen Ring"] = {
195070,
},
["Free Kayn & Altruis"] = {
195075,
},
["Order of the Earthen Ring"] = {
195078,
},
["Gnome Transform"] = {
195086,
},
["Rot Barrage"] = {
195087,
195088,
},
["Nurse Yang Greeting"] = {
195089,
195090,
},
["Destroy Soul Harvester"] = {
195091,
},
["Create Leatherworking Recipe"] = {
195093,
},
["Coral Slash"] = {
195094,
},
["Recipe List: Artisan Highmountain Leatherworking"] = {
195098,
},
["Scout It Out: Back to Camp"] = {
195100,
},
["Recipe List: Artisan Azsunian Leatherworking"] = {
195101,
},
["Place Defender's Cache"] = {
195102,
},
["Spiked Carapace"] = {
195103,
195104,
219171,
219174,
298909,
298938,
369823,
369826,
457872,
457873,
},
["Shade of Xavius"] = {
195106,
208728,
209014,
},
["Dungeon Temp Nightmare Shader"] = {
195110,
},
["Vision of the Hammer"] = {
195111,
},
["Vision of Hope"] = {
195117,
},
["Force General Trigger to Kayn"] = {
195124,
},
["Repairing Core"] = {
195130,
},
["Aldrachi Brand"] = {
195131,
},
["Call Spirits of the Earth"] = {
195132,
195134,
},
["The Invasion of Niskara: Quest Abandon"] = {
195133,
},
["Ebyssian Conversation"] = {
195135,
},
["Summon Red Cloud"] = {
195136,
},
["Call the Stonedark"] = {
195144,
195145,
},
["Call the Skyhorn"] = {
195146,
195148,
},
["Call the Rivermane"] = {
195149,
195150,
},
["Stop the Bombardment: Illidari Foothold Demon Ward Area Trigger"] = {
195152,
},
["Stop the Bombardment: Demon Ward Defense Missile 01"] = {
195153,
},
["Cosmetic - Skin Hippogryph"] = {
195156,
},
["Push Item - Hide of Icehowl"] = {
195157,
},
["Push Item - Hide of Occu'thar"] = {
195158,
},
["Push Item - Hide of Horridon"] = {
195159,
},
["Push Item - Hide of Fenryr"] = {
195160,
},
["Push Item - Scale of Drakol'nir"] = {
195161,
},
["Push Item - Scale of Netherspite"] = {
195162,
},
["Push Item - Scale of Sartharion"] = {
195163,
},
["Push Item - Scale of Garalon"] = {
195164,
},
["Push Item - Scale of Serpentrix"] = {
195165,
},
["Push Item - Enormous Hippogryph Scale"] = {
195166,
},
["Swirling Pool"] = {
195167,
},
["Aftermath"] = {
195170,
202145,
1239041,
1239044,
},
["Mighty Slam"] = {
195172,
257336,
277648,
296748,
360244,
},
["Pirate Hat"] = {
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
["Sashj'tar Trident"] = {
195179,
195186,
},
["Marrowrend"] = {
195182,
290541,
290558,
316746,
},
["Speak with Shipwrecked Captive"] = {
195183,
},
["Countermeasure"] = {
195189,
1298988,
},
["Aqua Spout"] = {
195212,
195217,
196027,
254172,
254173,
254175,
},
["Activate Countermeasures"] = {
195213,
196169,
200364,
},
["Eye Patch"] = {
195219,
},
["Startquest Choice 1"] = {
195221,
},
["Stormlash"] = {
195222,
207835,
213430,
},
["Startquest Choice 2"] = {
195223,
},
["Startquest Choice 3"] = {
195224,
},
["Stop the Bombardment: Legion Devastator Missile Visual"] = {
195226,
},
["Freeze Room"] = {
195227,
198229,
},
["Summon Archmage 3"] = {
195228,
},
["Permanent Feign Death (Burned, Stun, Untrackable, Uninteractible, Immune)"] = {
195230,
},
["Helya Emerges"] = {
195231,
},
["Souls Consumed"] = {
195233,
},
["Call Waters"] = {
195234,
},
["Mod Scale -90%"] = {
195239,
},
["Razor Gills"] = {
195240,
},
["Recipe: Flaming Hoop"] = {
195241,
},
["Souls Collected"] = {
195242,
},
["Light on Your Feet"] = {
195244,
199401,
199407,
},
["Interact demon vellum, summon NPCs, kill credit"] = {
195246,
},
["Double"] = {
195250,
219051,
},
["Imprisoning Bubble"] = {
195253,
},
["Swirling Scythe"] = {
195254,
196517,
},
["Larry Test Polymorph Blue Jewel"] = {
195257,
},
["Mother's Skinning Knife"] = {
195258,
195260,
},
["Archmage Modera's Summons"] = {
195264,
},
["Dark Skies"] = {
195265,
},
["Death Art"] = {
195266,
},
["Strength of Xuen"] = {
195267,
},
["Power of a Thousand Cranes"] = {
195269,
},
["Enter Whirlpool"] = {
195271,
196756,
},
["Reinforced Armor"] = {
195282,
212277,
232046,
232244,
253084,
267279,
},
["Hot Streak"] = {
195283,
1224108,
1224110,
},
["Summon Kor'vas Bloodthorn"] = {
195286,
},
["Summon Kayn Sunfury"] = {
195287,
222951,
},
["Fists of the Wind"] = {
195291,
},
["Death's Caress"] = {
195292,
282128,
290540,
290557,
391877,
391885,
},
["Debilitating Shout"] = {
195293,
219053,
258128,
},
["Good Karma"] = {
195295,
195312,
195318,
280195,
285594,
},
["Enter Greater Whirlpool"] = {
195296,
},
["Spiritual Focus"] = {
195298,
280197,
},
["Transfer the Power"] = {
195300,
195321,
395342,
},
["Arcane Projection"] = {
195301,
225212,
303674,
1303983,
},
["Swirling Water"] = {
195309,
},
["Erasmus Leap"] = {
195310,
},
["Interact Dormant Quill, kill credit"] = {
195313,
},
["Recipe: Leather Riding Harness"] = {
195314,
},
["Icy Caress"] = {
195315,
},
["Ice Age"] = {
195317,
},
["Interact Dormant Broom, kill credit"] = {
195319,
},
["Let It Go"] = {
195322,
},
["Purge Withered"] = {
195325,
197242,
},
["Recipe List: Fel Leatherworking"] = {
195326,
},
["Defender of the Weak"] = {
195329,
195330,
},
["Demonforged"] = {
195333,
},
["Interact Dormant Lantern, kill credit"] = {
195337,
},
["Finish druid quest, kill credit"] = {
195339,
},
["Artifact's Call"] = {
195343,
},
["Crystal Call"] = {
195344,
},
["Frozen Veins"] = {
195345,
},
["Blister"] = {
195346,
},
["Clarity of Thought"] = {
195351,
},
["The Storm Rages"] = {
195352,
},
["Shield of Alodi"] = {
195354,
},
["Mage Order Formation"] = {
195356,
},
["GoGoGo Cancel"] = {
195358,
},
["Oath of the Farseer"] = {
195359,
381785,
381786,
},
["Fly Plane"] = {
195361,
},
["Nightwell Energy"] = {
195362,
214571,
214572,
214577,
},
["Raging Fury"] = {
195363,
197156,
222266,
391078,
451327,
463457,
},
["Cancel Fly Plane"] = {
195364,
},
["Fetid Waveling"] = {
195368,
},
["Thistleleaf Adventurer"] = {
195369,
},
["Risen Saber Kitten"] = {
195370,
},
["Leave satyr at Felblaze, kill credit"] = {
195371,
},
["Leave satyr at temple, kill credit"] = {
195373,
},
["Demon Flyover Scene"] = {
195374,
},
["Periodic Bubble"] = {
195375,
},
["Speak to the Water Spirits"] = {
195376,
},
["Leylight Binder"] = {
195379,
},
["Murky Friendly to Murlocs"] = {
195382,
},
["Leylight Binder - Red"] = {
195384,
},
["Leylight Binder - Orange"] = {
195385,
},
["Tournament Favor"] = {
195386,
},
["Softened Blows"] = {
195389,
},
["Spawn Demons"] = {
195390,
},
["Jouster"] = {
195391,
214626,
},
["Create TH Conversation"] = {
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
208241,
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
215162,
215163,
215379,
215408,
215609,
216237,
218937,
218939,
228475,
228498,
228680,
228681,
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
309810,
},
["Gale Burst"] = {
195399,
195403,
356335,
},
["Shadow Blaze"] = {
195401,
},
["Shadow Retreat"] = {
195402,
196625,
},
["Mercenary PvP Trinket"] = {
195405,
},
["Tournament Show Off"] = {
195407,
},
["Channel Magic"] = {
195417,
195421,
196658,
196660,
196676,
196706,
196711,
196715,
200274,
200447,
},
["Denial of Service"] = {
195431,
195437,
},
["Runic Prison"] = {
195442,
195464,
},
["Chilled to the Core"] = {
195446,
195448,
288980,
338325,
},
["Nightblade"] = {
195452,
203867,
222018,
224991,
},
["Syxsehnz Rod Effects"] = {
195461,
},
["Thieving Thistleleaf Start Credit"] = {
195468,
},
["Deploy Trapped Chest"] = {
195470,
},
["Abrasive Slime"] = {
195473,
},
["Shattered Rune"] = {
195474,
195493,
198962,
228391,
277486,
},
["I am a Harpoon"] = {
195476,
},
["Leave Murky Vehicle"] = {
195477,
231127,
},
["Leave Murky Vehicle Condition"] = {
195478,
231161,
},
["Vim and Vigor"] = {
195483,
195488,
195497,
},
["Not So Innocent Chest"] = {
195484,
},
["Disarmed Treasure Chest Trap"] = {
195492,
},
["Summon Spiders"] = {
195494,
197408,
},
["Silver Gilnean Brooch"] = {
195498,
},
["Bilgewater Special"] = {
195499,
195500,
195502,
},
["Bar Vault"] = {
195501,
},
["Short Fuse"] = {
195505,
196326,
473115,
473117,
473119,
},
["Razorsharp Axe"] = {
195506,
195508,
},
["Corrupted Wounds"] = {
195507,
205631,
},
["Thistleleaf Disguise"] = {
195509,
},
["EJECT!"] = {
195510,
},
["The Invasion Begins: Throw Glaives"] = {
195514,
},
["Energy Burst"] = {
195516,
195523,
365835,
381308,
390329,
390487,
390500,
390506,
390526,
390565,
391656,
405267,
451498,
451500,
},
["Dark Rend"] = {
195520,
},
["Ride Sashj'tar Seahorse"] = {
195527,
},
["Storm Gale"] = {
195531,
195538,
},
["The Frozen Sun"] = {
195532,
195533,
195536,
},
["Summon Vampiric Felbat"] = {
195537,
},
["Wild Chop"] = {
195540,
},
["Mini Nightmare Totem"] = {
195545,
},
["Remove Passive Health Regen (70%)"] = {
195548,
},
["Teleport to Ice"] = {
195549,
},
["Despawn Council"] = {
195550,
196044,
},
["Respawn Council"] = {
195551,
196045,
},
["Nobundo is in motion"] = {
195552,
},
["Ping Council"] = {
195553,
196042,
199318,
},
["Summon Mage Portal"] = {
195555,
},
["A Weak Fear"] = {
195556,
},
["Phase Prereq"] = {
195557,
196043,
199195,
199876,
200488,
219076,
228629,
255080,
259785,
261016,
261927,
263954,
},
["Hammer of Supreme Justice"] = {
195558,
195583,
},
["Inner Renewal"] = {
195559,
195606,
},
["Fire Cloud"] = {
195560,
195566,
},
["Blinding Peck"] = {
195561,
233400,
258822,
291399,
394746,
},
["PB & J"] = {
195562,
},
["Banished"] = {
195564,
},
["Collapsing Portal"] = {
195570,
195572,
},
["Foul Smash"] = {
195571,
253987,
},
["Drowning Smash"] = {
195575,
},
["Whirling Mist"] = {
195576,
195577,
},
["Phantom Lance"] = {
195579,
},
["Spear of the Damned"] = {
195580,
},
["Helbite"] = {
195581,
198603,
},
["Ghost Lunge"] = {
195582,
},
["Smouldering Barrel"] = {
195586,
195598,
195603,
},
["Fiery Blink"] = {
195590,
195631,
195632,
195669,
},
["Water Ball"] = {
195595,
1297596,
},
["Swift as the Wind"] = {
195599,
195605,
},
["Black Icicle"] = {
195600,
195609,
195611,
},
["Open Legion Portal"] = {
195604,
},
["Push Mercenary Medallion"] = {
195607,
},
["Kill Credit: \"Bad Intentions\" Feathersong Quest Gossip"] = {
195612,
},
["Item - Pocket Portal Imp Summon"] = {
195613,
},
["Create Crate of Mail Armor"] = {
195614,
},
["Black Ice"] = {
195615,
},
["Mercenary Mount"] = {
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
["Path of Huln - Start Ping"] = {
195623,
},
["Spirit Journey Cancel"] = {
195624,
},
["Pocket Nightmare Portal Periodic"] = {
195626,
},
["Opportunity"] = {
195627,
279876,
473192,
1254567,
},
["Elusive Brawler"] = {
195630,
},
["Tricked Treasure"] = {
195633,
},
["Firework for Treasure Trap"] = {
195634,
},
["There and Back Again"] = {
195639,
},
["Disarmed Treasure Chest"] = {
195641,
},
["Dust Emerge"] = {
195642,
242050,
246559,
262758,
262845,
319737,
322346,
322910,
},
["The Gauntlet Event: The Gauntlet Event TH Warning Conversation"] = {
195644,
},
["Cancel Nobundo Aura"] = {
195648,
},
["Never Ending Treasure"] = {
195649,
},
["Crosswinds"] = {
195650,
195651,
195653,
196061,
196062,
388369,
388398,
388401,
388407,
388410,
388988,
},
["Next Treasure Chest"] = {
195654,
195664,
195665,
195666,
195667,
195668,
195671,
195674,
195675,
},
["Convergence Memory"] = {
195655,
},
["Treasure End"] = {
195663,
},
["Gateway Trigger"] = {
195670,
},
["Drum High"] = {
195672,
206155,
206159,
},
["Sharpened Horns"] = {
195673,
},
["Blazesight Occulus Summon Cosmetics"] = {
195678,
},
["Bloodworms"] = {
195679,
197531,
198494,
282157,
},
["Last Treasure Chest"] = {
195680,
},
["Drum Medium"] = {
195681,
},
["Burning Glare"] = {
195682,
195688,
195703,
},
["Drum Low"] = {
195685,
},
["Drum Lower"] = {
195686,
},
["Lower Drum Aura"] = {
195687,
},
["Low Drum Aura"] = {
195689,
},
["Medium Drum Aura"] = {
195690,
},
["High Drum Aura"] = {
195691,
},
["Deploy Never Ending Treasure"] = {
195692,
},
["Drum Jump Aura"] = {
195695,
},
["Fel Ascendance"] = {
195697,
195705,
},
["Drump Jump Aura"] = {
195698,
},
["Arise!"] = {
195699,
},
["Summon Fury Manifestation"] = {
195700,
},
["Locate Critter"] = {
195702,
},
["Found Critter"] = {
195704,
},
["Vision of the Green Aspect"] = {
195708,
},
["Honorable Medallion"] = {
195710,
},
["Summon Lohfal Riverhide"] = {
195711,
},
["Kill Credit: Level Up Expert"] = {
195713,
},
["Savage Claws"] = {
195720,
253984,
369157,
369160,
},
["Savage Maul"] = {
195724,
270121,
275086,
1303481,
1303488,
1303490,
},
["Item - Pocket Portal Imp Instakill"] = {
195733,
},
["Sargeras' Chosen"] = {
195734,
195735,
197436,
},
["Red Cloud Cosmetic"] = {
195736,
},
["Shadow Vol Fog"] = {
195741,
},
["Pink Beam"] = {
195743,
},
["Anti-Air Barrage"] = {
195744,
},
["Rivermane War Harness Visual"] = {
195746,
},
["Summon Halewa Lightwind"] = {
195749,
},
["Summon Worn Doll"] = {
195753,
},
["Summon Garuu Stonetail"] = {
195754,
},
["Eternal Tether"] = {
195755,
},
["Examining Body"] = {
195759,
},
["Titan Disks"] = {
195762,
195763,
},
["Purifier Blast"] = {
195764,
195770,
218842,
},
["Activate Guardian Orb"] = {
195765,
},
["Wrathion Conversation"] = {
195766,
},
["Dark Maul"] = {
195767,
},
["Titan Orb Cosmetics"] = {
195768,
},
["Maelstrom Power Decrease"] = {
195769,
},
["Fel Bonds"] = {
195772,
195773,
226351,
},
["Moonfeather Presence"] = {
195775,
},
["Moonfeather Fever"] = {
195776,
},
["Summon Moonfeather Statue"] = {
195782,
},
["Forlorn Tears"] = {
195784,
195786,
195787,
},
["Ping Jubeka"] = {
195785,
199213,
},
["Burning Slash"] = {
195789,
204669,
204694,
270368,
},
["Quarantine"] = {
195791,
195804,
195808,
195820,
195846,
},
["Drum 1 Visual Aura"] = {
195792,
},
["Drum 2 Visual Aura"] = {
195796,
},
["Drum 3 Visual Aura"] = {
195797,
},
["Whispering Winds Are Talking to the Player"] = {
195798,
},
["Lightforged Defense Matrix"] = {
195799,
195807,
195811,
195824,
},
["Moonkin Feather"] = {
195802,
},
["Summon Torgrul"] = {
195803,
},
["Moonkin Molting"] = {
195805,
},
["Waywatcher's Boon"] = {
195806,
},
["Jeweled Lockpick"] = {
195809,
195881,
},
["Feeling Moonkin"] = {
195810,
},
["Corpus Crystal"] = {
195814,
},
["Owlvercome wth the Fever"] = {
195816,
},
["Ping Zinnin"] = {
195817,
196041,
199209,
},
["Seat of Command: Jace's Demon Ward Area Trigger"] = {
195821,
},
["Lightforged Sentinel"] = {
195822,
},
["Kill Credit: \"End of the Line\" Feathersong Quest Gossip"] = {
195825,
},
["Shatter Quarantine"] = {
195826,
},
["Illidari Area Trigger"] = {
195834,
},
["Moonfeather Fever Spread"] = {
195837,
},
["Unused - Moonfeather Fever Spread"] = {
195839,
},
["Unused - Moonfeather Presence"] = {
195841,
},
["Hub Intro Ping"] = {
195844,
},
["Portal Reins"] = {
195847,
},
["Deadly Deep Amber"] = {
195848,
},
["Quick Azsunite"] = {
195849,
},
["Versatile Skystone"] = {
195850,
},
["Masterful Queen's Opal"] = {
195851,
},
["Deadly Eye of Prophecy"] = {
195852,
},
["Quick Dawnlight"] = {
195853,
},
["Versatile Maelstrom Sapphire"] = {
195854,
},
["Masterful Shadowruby"] = {
195855,
},
["Deep Amber Loop"] = {
195856,
195902,
195923,
},
["Skystone Loop"] = {
195857,
195903,
195924,
},
["Azsunite Loop"] = {
195858,
195904,
195925,
},
["Deep Amber Pendant"] = {
195859,
195905,
195926,
},
["Skystone Pendant"] = {
195860,
195906,
195927,
},
["Azsunite Pendant"] = {
195861,
195907,
195928,
},
["Prophetic Band"] = {
195862,
195908,
195929,
},
["Maelstrom Band"] = {
195863,
195909,
195930,
},
["Dawnlight Band"] = {
195864,
195910,
195931,
},
["Sorcerous Shadowruby Pendant"] = {
195865,
195911,
195932,
},
["Blessed Dawnlight Medallion"] = {
195866,
195912,
195933,
},
["Twisted Pandemonite Choker"] = {
195867,
195913,
195934,
},
["Subtle Shadowruby Pendant"] = {
195868,
195914,
195935,
},
["Tranquil Necklace of Prophecy"] = {
195869,
195915,
195936,
},
["Vindictive Pandemonite Choker"] = {
195870,
195916,
195937,
},
["Sylvan Maelstrom Amulet"] = {
195871,
195917,
195938,
},
["Intrepid Necklace of Prophecy"] = {
195872,
195918,
195939,
},
["Ancient Maelstrom Amulet"] = {
195873,
195919,
195940,
},
["Righteous Dawnlight Medallion"] = {
195874,
195920,
195941,
},
["Raging Furystone Gorget"] = {
195875,
195921,
195942,
},
["Grim Furystone Gorget"] = {
195876,
195922,
195943,
},
["Saber's Eye"] = {
195877,
},
["Saber's Eye of Strength"] = {
195878,
},
["Saber's Eye of Agility"] = {
195879,
},
["Saber's Eye of Intellect"] = {
195880,
},
["JewelCraft"] = {
195882,
196067,
},
["Chatterstone"] = {
195883,
},
["Mystic Fog"] = {
195886,
196026,
},
["Thalyssra Transition Guardian Aura"] = {
195888,
228954,
},
["Mission Map"] = {
195894,
},
["Adapted"] = {
195901,
336139,
},
["Blood Call"] = {
195947,
195959,
203381,
203405,
203452,
},
["Path of the Elothir Leaves"] = {
195948,
},
["Path of Elothir"] = {
195949,
},
["Frost Block"] = {
195962,
},
["Mist Vulpes Passive"] = {
195974,
},
["Blacksmith Hammer"] = {
195978,
389594,
},
["Fragile Ice"] = {
195983,
201155,
},
["Spectre Rush"] = {
195986,
195996,
197852,
197853,
},
["7.0 Stalker's Mark Special Loot Bomb- JPCH"] = {
195990,
},
["Pocket Friend"] = {
195991,
},
["Pocket Friended"] = {
195994,
},
["True Rogue"] = {
196000,
196001,
},
["Demon Hunter: Initial Spell"] = {
196002,
228520,
298915,
},
["The Invasion of Niskara: See phaseableMO Fel Hammer"] = {
196003,
},
["Flame Boulder Smash"] = {
196011,
},
["Fire Boulder 00"] = {
196012,
196014,
196016,
196018,
},
["Fire Boulder 01"] = {
196013,
196015,
196017,
196019,
},
["Grasp Felo'melorn"] = {
196020,
196021,
196022,
},
["Felo'melorn"] = {
196023,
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
["Ping Shinfel"] = {
196040,
},
["Feathersong's Elixir"] = {
196046,
},
["Suppression Protocol"] = {
196047,
196068,
196070,
196072,
196074,
196213,
245276,
},
["Interact: Fjolrik"] = {
196048,
203190,
},
["Interact: Stokalfr"] = {
196049,
203198,
},
["FOF Mirror Image"] = {
196050,
},
["FOF Visual Dummy"] = {
196051,
},
["Create Blue Dragon Scale"] = {
196054,
},
["Double Jump"] = {
196055,
205354,
371587,
396850,
396853,
404605,
404606,
},
["Huln Flashback: Longer Blackout"] = {
196056,
},
["Tearing Bite"] = {
196064,
277075,
322965,
},
["Recipe: Battlebound Hauberk (Rank 2)"] = {
196065,
},
["Collecting Cliffthorn"] = {
196069,
},
["Felstalker"] = {
196075,
196077,
},
["Call Souls"] = {
196078,
196925,
},
["Tornado Kicks"] = {
196082,
261683,
},
["Descend to Deepholm"] = {
196083,
207282,
},
["Portal Explosion"] = {
196084,
231916,
235046,
},
["Cleansing Force"] = {
196088,
196115,
},
["Pocket Friend Consume"] = {
196089,
},
["Kel'danath Note 01-02"] = {
196091,
},
["Kel'danath Note 03"] = {
196092,
},
["Teleport to Stonedark Grotto"] = {
196094,
196095,
},
["Holding Drogbarian Cauldron"] = {
196096,
},
["Writhe in Agony"] = {
196102,
},
["Absolute Corruption"] = {
196103,
260997,
},
["Contagion"] = {
196105,
267242,
337959,
337961,
453096,
},
["Mrrglrr!"] = {
196107,
196108,
},
["Jagged Claws"] = {
196111,
200409,
273624,
286673,
286674,
334971,
},
["Kill Credit for Scenario Completion"] = {
196116,
},
["Inspecting Journal"] = {
196117,
},
["Severing Swipe"] = {
196122,
275090,
},
["Burning Claws"] = {
196126,
401325,
401327,
401330,
401339,
403120,
417928,
424646,
1253519,
1253520,
1253521,
},
["Spray Sand"] = {
196127,
196129,
},
["Highmaul Bash"] = {
196130,
},
["Thunder Drum Stack"] = {
196131,
},
["Thunder Drum Circle Credit"] = {
196132,
},
["Tidal Flurry"] = {
196133,
196135,
},
["Foundry Assault"] = {
196134,
},
["Unstable Runeshaping"] = {
196136,
},
["Blackrock Breaker"] = {
196138,
},
["Blinding Sands"] = {
196154,
},
["Ashbringer Recognition"] = {
196163,
196168,
196193,
196212,
196323,
196324,
},
["Purify Soul"] = {
196166,
323436,
},
["Channeled Cower"] = {
196167,
},
["Kel'danath Note 04"] = {
196172,
},
["Kel'danath Note 07"] = {
196173,
},
["Kel'danath Note 08"] = {
196174,
},
["Armorshell"] = {
196175,
},
["Summon Guardian - Taldranis"] = {
196176,
},
["Maintained Summon Guardian - Taldranis"] = {
196177,
},
["Testing the Metal - Kill Credit"] = {
196182,
},
["Armorshell Shrapnel"] = {
196183,
},
["Assuming Control"] = {
196184,
203269,
203438,
203442,
203459,
1220421,
1231305,
1232586,
},
["Kel'danath Note Cover Spell"] = {
196185,
},
["Bloody Talons"] = {
196189,
239543,
239545,
},
["Jump from Bridge"] = {
196191,
},
["Fake Banish"] = {
196192,
},
["Thunderous Gasp"] = {
196198,
},
["Clobbering Claws"] = {
196201,
196203,
},
["Tearing Time and Space"] = {
196204,
},
["Resummon Council"] = {
196205,
},
["Master of Disaster"] = {
196211,
},
["Chaotic Instability"] = {
196217,
},
["Conversation: Rivermane Refugees 001"] = {
196219,
},
["Surging Blade"] = {
196220,
196221,
},
["Sow the Seeds"] = {
196226,
},
["Residual Flames"] = {
196227,
411895,
411896,
},
["Summoned Effect"] = {
196229,
199249,
238424,
},
["Soulsnatcher"] = {
196234,
196236,
},
["Throne of Command"] = {
196235,
196288,
196404,
},
["Improved Nature's Cure"] = {
196240,
392378,
},
["Conversation: Bloodtotem Civilians 001"] = {
196241,
},
["Improved Cleanse"] = {
196248,
393024,
},
["Improved Purify Spirit"] = {
196250,
383016,
},
["Summon Mistress of Misery"] = {
196251,
202726,
},
["Summon Grimguard"] = {
196252,
202728,
},
["Cleanse Soul"] = {
196257,
},
["Fire From the Sky"] = {
196258,
},
["Natural Cure"] = {
196259,
},
["Double Detox"] = {
196260,
},
["Rapid Detox"] = {
196261,
},
["Unholy Vigor"] = {
196263,
428921,
},
["Send Event - Objective Complete"] = {
196264,
199498,
200135,
200263,
},
["G'Hanir Recognition"] = {
196265,
},
["G'Hanir  Recognition"] = {
196266,
},
["Apple Toss"] = {
196267,
196268,
},
["Shadowy Inspiration"] = {
196269,
196606,
},
["Improved Dreadstalkers"] = {
196272,
196275,
},
["Hand of Doom"] = {
196283,
},
["Mod Scale 85-100%"] = {
196285,
},
["Clumsy Slash"] = {
196289,
},
["Chaotic Tempest"] = {
196290,
196292,
196293,
196294,
196295,
},
["Roiling Storm"] = {
196296,
196298,
196299,
278719,
279513,
279515,
},
["Demonbolt"] = {
196300,
264178,
280127,
280381,
403090,
464915,
},
["Devourer of Life"] = {
196301,
215165,
},
["Might of Earth"] = {
196302,
},
["Eternal Struggle"] = {
196304,
196305,
},
["Lacerating Talons"] = {
196313,
203578,
},
["Summon Collector"] = {
196315,
196405,
},
["Harvest Crops"] = {
196317,
},
["Diving Crash"] = {
196319,
},
["Phoenix Blast"] = {
196325,
},
["Phoenix Reborn"] = {
196327,
205393,
205409,
215773,
215775,
328736,
453123,
1219304,
1219305,
},
["Azuregale Delicacy"] = {
196328,
},
["Summon Killer"] = {
196329,
196407,
},
["Summon Killer's Dead Basilisk"] = {
196330,
},
["Magni Visits"] = {
196333,
},
["[PH] Mana Missile"] = {
196334,
196336,
},
["Roar of the Drake"] = {
196335,
},
["Summon Candle Dude"] = {
196337,
},
["Draught of Seawalking"] = {
196338,
196344,
206905,
},
["Exit Teleport"] = {
196340,
290763,
292712,
362201,
364414,
},
["Zanzil's Embrace"] = {
196342,
},
["Zanzil's Painful Embrace"] = {
196343,
},
["Grievous Leap"] = {
196346,
196348,
196354,
197709,
198095,
198269,
},
["Spellbind"] = {
196347,
264390,
},
["A Special Visit"] = {
196350,
},
["Eitrigg Visits"] = {
196351,
},
["Trust in the Light"] = {
196355,
196356,
},
["Say Your Prayers"] = {
196358,
391186,
},
["[PH] Arcane Nova"] = {
196359,
},
["Purifying Detox"] = {
196365,
196369,
},
["Summon Miner Dude"] = {
196367,
},
["Fel Channel"] = {
196368,
213626,
233436,
233446,
234798,
234859,
468600,
},
["Artifact Shrine XP Boost"] = {
196374,
},
["Shaved Stonehide Pelt"] = {
196375,
},
["Grievous Tear"] = {
196376,
},
["Tanned Stonehide Leather"] = {
196379,
},
["Basilisk Drag Rope"] = {
196380,
},
["Arcane Backlash"] = {
196381,
211773,
},
["Stonehide Leather Lining"] = {
196382,
},
["Stonehide Leather Vamp"] = {
196383,
},
["Stonehide Boot Exterior"] = {
196384,
},
["Stonehide Leather Strip"] = {
196385,
208615,
},
["Ping Player"] = {
196386,
196389,
220707,
223936,
234666,
235024,
235203,
235577,
241599,
244648,
247496,
250017,
317232,
},
["Shaved Felhide"] = {
196387,
},
["Tanned Fel Leather"] = {
196388,
},
["Basilisk Dust"] = {
196390,
},
["Overcharge Mana"] = {
196392,
296072,
296074,
296075,
299522,
299624,
299875,
299876,
},
["Fel Leather Strap"] = {
196395,
},
["Stonehide Leather Barding"] = {
196397,
196648,
208705,
},
["Wisdom of the Waves"] = {
196398,
196915,
},
["Summon Calydus"] = {
196400,
196401,
215979,
},
["Stone Disc"] = {
196402,
197483,
},
["Divine Miracle"] = {
196409,
226277,
},
["Eradication"] = {
196412,
196414,
224943,
244969,
246408,
249114,
269456,
269484,
1281727,
},
["Light in the Darkness"] = {
196415,
471668,
},
["Serenity Now"] = {
196416,
},
["Remove Tracking"] = {
196417,
},
["Reverence"] = {
196418,
219874,
},
["Focus in the Light"] = {
196419,
210979,
210980,
},
["Sunstriding"] = {
196420,
},
["Checking for Pulse"] = {
196421,
244630,
287942,
},
["Eternal Sacrifice"] = {
196423,
},
["Battle of Snowblind Mesa"] = {
196424,
},
["Stonehide Boot Base"] = {
196425,
},
["Candle Dude After Credit"] = {
196426,
},
["Sturdy Stonehide Boots"] = {
196427,
},
["Rough Warhide Mask"] = {
196428,
},
["Words of Healing"] = {
196430,
},
["Remove Tomes"] = {
196431,
196433,
196435,
196436,
},
["Holy Guidance"] = {
196434,
},
["Guardians of the Light"] = {
196437,
196463,
},
["Fury of the Flames"] = {
196438,
},
["Stonehide Leather Bed"] = {
196442,
},
["Recipe: Pet Bed"] = {
196443,
},
["Recipe: Pet Leash"] = {
196445,
},
["Bladefist"] = {
196446,
},
["Channel Demonfire"] = {
196447,
196448,
196449,
224322,
281362,
409889,
409890,
1217771,
1217786,
1217787,
},
["Helya"] = {
196450,
196522,
197022,
197067,
197088,
197710,
197717,
197734,
198180,
201126,
228546,
228772,
228778,
228847,
231269,
232229,
232230,
234204,
234205,
243200,
},
["Silver Squire Horn"] = {
196454,
},
["Fire - Intro Boss"] = {
196455,
},
["Felhide Bracers"] = {
196456,
},
["Fel Leather Cuff"] = {
196457,
},
["Swiftness of the Wind"] = {
196458,
},
["Siege Lob"] = {
196459,
196465,
},
["Latent Power"] = {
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
["Conversation: Torok Frag Taunt"] = {
196464,
},
["Conversation: Torok Kill Quest Taunt"] = {
196466,
},
["Stonehide Champron"] = {
196467,
},
["Stonehide Crinet"] = {
196468,
},
["Stonehide Caparison"] = {
196469,
},
["Violetglass Vessel"] = {
196470,
},
["Inert Leystone Charm"] = {
196471,
},
["Quietwine Vial"] = {
196472,
},
["Pre-War Highborne Tapestry"] = {
196473,
},
["Nobleman's Letter Opener"] = {
196474,
},
["Trailhead Drum"] = {
196475,
},
["Moosebone Fish-Hook"] = {
196476,
},
["Hand-Smoothed Pyrestone"] = {
196477,
},
["Drogbar Gem-Roller"] = {
196478,
},
["Stonewood Bow"] = {
196479,
},
["Imp's Cup"] = {
196480,
},
["Flayed-Skin Chronicle"] = {
196481,
},
["Malformed Abyssal"] = {
196482,
},
["Orb of Inner Chaos"] = {
196483,
},
["Houndstooth Hauberk"] = {
196484,
},
["Force Leatherworking"] = {
196485,
},
["Purified Renew"] = {
196487,
196488,
},
["Sanctified Prayers"] = {
196489,
196490,
},
["Sashj'tar Bubble"] = {
196491,
},
["Renew the Faith"] = {
196492,
196529,
196532,
210994,
},
["Channel Magic - Small Artifact XP"] = {
196493,
},
["Pierce Sashj'tar Bubble"] = {
196494,
},
["Ravenous Leap"] = {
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
["Restless Earth"] = {
196498,
366102,
366104,
366111,
366114,
366115,
395559,
395560,
395561,
395562,
395563,
395565,
},
["Channel Magic - Medium Artifact XP"] = {
196499,
},
["Channel Magic - Large Artifact XP"] = {
196500,
},
["Communing with the Earth"] = {
196505,
},
["Force Player to Commune with the Earth"] = {
196507,
},
["Claw Frenzy"] = {
196512,
213735,
213736,
283067,
283072,
467021,
},
["Magic Binding"] = {
196515,
},
["Fire - Boss Defeated"] = {
196520,
},
["Summon Starlight Focus"] = {
196521,
},
["Demon Detainment: Quest Complete"] = {
196523,
},
["Starlight Beacon"] = {
196525,
196531,
196535,
196554,
196572,
},
["Starlight Focus Visual"] = {
196527,
},
["Warden's Trap"] = {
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
["Save the Fallen"] = {
196537,
196539,
196547,
196548,
196551,
},
["Regard of the Sargerai"] = {
196540,
},
["Faith in One"] = {
196542,
},
["Conflagration of Chaos"] = {
196546,
219195,
387108,
},
["Withering Consumption"] = {
196549,
215884,
},
["Tending..."] = {
196556,
},
["Summon Raging Earth"] = {
196557,
},
["Rapid Mending"] = {
196559,
},
["Worm Sound"] = {
196560,
196564,
},
["Fire - Boss Fight"] = {
196561,
},
["Volatile Magic"] = {
196562,
196570,
196764,
215857,
215859,
444966,
444967,
},
["Abyssal Spawn"] = {
196565,
196568,
},
["Fire - Boss Shout"] = {
196571,
},
["Recipe: Stonehide Barding"] = {
196574,
},
["Soothing Beam"] = {
196577,
},
["Blessing of T'uure"] = {
196578,
196644,
},
["Crystalline Eye of Undravius"] = {
196583,
},
["Dimensional Rift"] = {
196586,
214869,
387976,
1280868,
},
["Soul Burst"] = {
196587,
239409,
257395,
270160,
270161,
307023,
},
["Summon Miniboss A"] = {
196588,
196619,
},
["Summon Miniboss B"] = {
196589,
196620,
},
["Summon Miniboss C"] = {
196590,
196646,
},
["Death Glare"] = {
196591,
237236,
},
["Bountiful Heal"] = {
196596,
},
["Faith Renewed"] = {
196601,
},
["Divine Attendant"] = {
196602,
},
["Power Trip"] = {
196605,
216125,
},
["Monsoon"] = {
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
["Delivered from Evil"] = {
196611,
},
["Conversation: Kor'vas Quest Accept"] = {
196626,
},
["Adventuring Anxieties - Kill Credit"] = {
196628,
},
["Kel'danath Note 06"] = {
196631,
},
["Kel'danath Note 05"] = {
196636,
},
["Raaaa-aaam"] = {
196637,
196638,
},
["Shadowy Tear"] = {
196639,
219107,
394235,
440208,
},
["Summon Pacified Earth"] = {
196640,
},
["Battle Ram"] = {
196641,
},
["Battle Kodo"] = {
196642,
},
["Smaaaa-aaaash"] = {
196647,
},
["Star Crossed"] = {
196649,
196663,
},
["A New Direction: Choice - Kayn/Altruis"] = {
196650,
},
["Strikethrough"] = {
196656,
226783,
315277,
315281,
315282,
320249,
},
["A New Direction: Chose Kayn"] = {
196661,
},
["A New Direction: Chose Altruis"] = {
196662,
},
["Magic Resonance"] = {
196665,
},
["Frost Resonance"] = {
196666,
},
["Stuff of the Universe"] = {
196667,
},
["Stuff of the Universe Trigger"] = {
196668,
},
["Purging Corruption"] = {
196669,
},
["Pluck"] = {
196672,
220599,
},
["Razor Talons"] = {
196673,
196682,
256261,
},
["Planeswalker"] = {
196674,
196675,
},
["Kill Credit: Hunting Skill"] = {
196679,
196680,
212840,
},
["Spirit of Eche'ro"] = {
196681,
},
["Invoke the Naaru"] = {
196684,
196685,
196687,
},
["Send Victory Ping"] = {
196689,
},
["Send Defeat Ping"] = {
196690,
},
["Level Up Eligible Shaman - Earth"] = {
196692,
},
["Psychic Voice"] = {
196704,
},
["Divine Image"] = {
196705,
336400,
336401,
392988,
392990,
405216,
405963,
409387,
409395,
},
["Aethas"] = {
196708,
},
["Lord of Flames"] = {
196710,
215320,
224103,
224105,
226802,
226804,
},
["Throw 50 Point"] = {
196712,
},
["50 Point Torch (Catch)"] = {
196713,
},
["Keg Smash!"] = {
196720,
},
["Light Brewing"] = {
196721,
325093,
},
["Sacrificing Mystic's Soul"] = {
196724,
},
["Special Delivery"] = {
196730,
196732,
196733,
196734,
287049,
287054,
1217874,
},
["Sacrificing Sevis Brightflame"] = {
196731,
},
["Sevis Sacrifice Me"] = {
196735,
},
["Blackout Combo"] = {
196736,
228563,
},
["High Tolerance"] = {
196737,
},
["Hit Combo"] = {
196740,
196741,
},
["Chi Orbit"] = {
196743,
196744,
196745,
196746,
196747,
196748,
},
["Angry Imp"] = {
196753,
},
["Summon the Bradley"] = {
196754,
},
["Craft Skyhorn Kite"] = {
196757,
},
["Derelict Skyhorn Kite"] = {
196759,
},
["Imp Portal"] = {
196760,
},
["Kill Credit: Level Up Apprentice"] = {
196761,
},
["Inner Focus"] = {
196762,
196773,
390693,
},
["Imp Generator Portal Aura"] = {
196763,
},
["Angry Imps"] = {
196765,
},
["Summon: Brandolf"] = {
196766,
},
["Maintain Summon: Brandolf"] = {
196767,
},
["Rocfeather Skyhorn Kite"] = {
196768,
},
["Crystal Growth"] = {
196776,
196783,
201165,
309442,
309456,
},
["Imp Generator"] = {
196777,
},
["Sculpted Eaglebone Ring"] = {
196784,
},
["Lightning Hands"] = {
196786,
220062,
},
["Nether Link"] = {
196789,
196804,
196805,
196806,
196824,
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
["Stoneshift"] = {
196791,
246935,
},
["Place Carp"] = {
196792,
},
["Fel Gaze"] = {
196796,
196797,
200594,
213198,
},
["Carry Drogbar Barricade"] = {
196803,
},
["Arcane Desolation"] = {
196807,
217986,
217995,
218000,
},
["Mo'arg Smash"] = {
196808,
},
["Light Eruption"] = {
196812,
220285,
235510,
235511,
235512,
235518,
235520,
464047,
1243852,
1282416,
},
["Blessed Light"] = {
196813,
},
["Death Breath"] = {
196814,
331098,
346244,
346247,
},
["Deploy Drogbar Barricade"] = {
196815,
},
["Tranquil Light"] = {
196816,
},
["Carp Toy Water Validate"] = {
196820,
},
["Open Prisons"] = {
196821,
196992,
196993,
197009,
197010,
},
["A Hunter at Heart: Conceal Trap"] = {
196823,
},
["Unstable Barrel"] = {
196827,
},
["Swirling Glaive"] = {
196829,
196830,
},
["Sled Vehicle Visual"] = {
196831,
},
["Barrel Vehicle Visual"] = {
196832,
},
["Soul Chamber"] = {
196833,
},
["Carp Toy Timeout Despawn"] = {
196837,
},
["Throw Soul Chamber"] = {
196841,
},
["Throw Drogbar Barricade"] = {
196842,
196843,
},
["Shattered Soul"] = {
196844,
196845,
218886,
321127,
1226493,
1296107,
},
["Majesty of the Elderhorn"] = {
196847,
},
["Floating Barrel"] = {
196848,
},
["Impaled Withered"] = {
196849,
},
["Play Summon Ysera Scene"] = {
196850,
},
["Iron Wire"] = {
196861,
256148,
},
["Battle Bonds - Kill Credit"] = {
196863,
},
["Master Poisoner"] = {
196864,
378436,
},
["Ping Oakin Ironbull"] = {
196865,
},
["Pilfered Provisions Start Credit"] = {
196872,
},
["Cosmetic - Druid Morph Impact (5x)"] = {
196873,
},
["Holy Concentration"] = {
196874,
221660,
221661,
},
["Conversation: Torok Stonedark Crystal Taunt"] = {
196878,
},
["Solemn Prayers"] = {
196879,
},
["Summon Scrapper"] = {
196880,
},
["Feral Lunge"] = {
196881,
196884,
202498,
202505,
215802,
1262328,
1263592,
1263594,
},
["Spirit Blast"] = {
196883,
274817,
},
["Give No Quarter"] = {
196885,
198324,
198330,
228631,
228632,
228633,
},
["Haze of the Dreadlord"] = {
196890,
196891,
196934,
},
["Restless Sea"] = {
196900,
},
["Demonstone Aura"] = {
196904,
},
["Shark Detection Radius"] = {
196906,
},
["Summon Snowfeather"] = {
196908,
219906,
224263,
},
["Hunter Artifacts - Dalaran Aura"] = {
196909,
},
["Raise Skulker"] = {
196910,
198832,
198837,
248312,
},
["Shadow Techniques"] = {
196911,
196912,
426595,
},
["Madness or Brilliance"] = {
196920,
},
["Hit and Run"] = {
196922,
462784,
462797,
1213890,
1219716,
},
["Fervent Martyr"] = {
196923,
223316,
225833,
},
["Crusader's Might"] = {
196926,
},
["Boarding Party"] = {
196927,
209752,
209754,
},
["Soulgorge"] = {
196930,
212746,
213003,
},
["Or By Crook"] = {
196931,
},
["Voodoo Totem"] = {
196932,
196935,
268984,
268990,
269050,
297423,
},
["High Explosives"] = {
196933,
246111,
},
["Quick Draw"] = {
196938,
459794,
1279347,
},
["Grim Fate"] = {
196943,
327393,
327396,
327397,
367932,
},
["Shadowlord"] = {
196945,
},
["Shadowflight"] = {
196948,
196949,
},
["Khadgar's Wand"] = {
196952,
197024,
},
["Burning Barrage"] = {
196956,
196967,
},
["Frost DK - Entrance"] = {
196966,
},
["[DNT] Feeding Time"] = {
196968,
},
["Suramar Intro - Preload Personal Phase"] = {
196972,
},
["Critter Shot"] = {
196974,
},
["Conversation - Disgraced Runecarver"] = {
196975,
},
["Master of Shadows"] = {
196976,
196980,
252091,
},
["Call of the Legion"] = {
196977,
1237707,
1237710,
1242433,
1249771,
},
["Arcane Cast Directed"] = {
196978,
},
["Shadow Imp Spawn"] = {
196981,
},
["Violent Fel Energy"] = {
196987,
196988,
196989,
197184,
204762,
204763,
},
["Living Water"] = {
196994,
},
["Frost DK - Throne 1"] = {
196999,
},
["Maneuverability"] = {
197000,
197003,
201188,
433871,
442254,
442255,
},
["Frost DK - Complete 1"] = {
197001,
197079,
},
["Green Shadowy Aura"] = {
197005,
},
["Enter Sashj'tar Ballista"] = {
197006,
},
["Intent to Kill"] = {
197007,
381630,
},
["Fire the Lasers!"] = {
197008,
197043,
},
["Living Water Aura Visual and Area Trigger"] = {
197011,
},
["Leeching Bite"] = {
197013,
256475,
262589,
265725,
265735,
314451,
361313,
},
["Shark Summon Aura"] = {
197015,
},
["Jeremy's Roots"] = {
197018,
},
["Lil' Stinker"] = {
197019,
197028,
},
["Mechanostride"] = {
197021,
},
["Cutting to the Chase"] = {
197023,
},
["Faint Arcane Echo"] = {
197027,
},
["Echo Ping"] = {
197029,
197094,
197095,
},
["Blood Tendril"] = {
197035,
},
["Activate Prison Objects"] = {
197037,
},
["Wilderness Expert"] = {
197038,
},
["Bathe in Blood"] = {
197039,
474001,
},
["Fire the Lasers"] = {
197041,
},
["Charge Gate"] = {
197048,
},
["Hide Tyrosus"] = {
197057,
197058,
},
["Stonebark"] = {
197061,
},
["Frost DK - Complete 2"] = {
197063,
},
["Frost DK - Complete 3"] = {
197065,
},
["Warbrave Charge"] = {
197066,
197508,
},
["Collecting Spirits Credit"] = {
197068,
},
["Destroy Incubator"] = {
197069,
},
["Boulder Barrage"] = {
197070,
197074,
197077,
},
["Decrypting Echo"] = {
197071,
},
["Blood Tendril Periodic"] = {
197072,
},
["Start Split Conversation"] = {
197075,
},
["Stone Breach"] = {
197081,
197082,
},
["Feast of the Soul"] = {
197083,
205310,
205311,
},
["Stahp"] = {
197087,
},
["Blinking Arcane Echo"] = {
197089,
},
["Pulsing Arcane Echo"] = {
197090,
},
["Neurotoxin"] = {
197091,
206328,
273563,
280032,
},
["Blade Credit"] = {
197092,
},
["Restless Sea Victory Reward (Shrine 01)"] = {
197093,
},
["Whisper of the Dead"] = {
197096,
197097,
228417,
228570,
228587,
228589,
228591,
},
["Cosmetic - Magic Channel Omni (State)"] = {
197100,
},
["Polymorph: Fish"] = {
197105,
197106,
197109,
197110,
197113,
254177,
},
["Battle Damage"] = {
197108,
286932,
},
["Piercing Tentacle"] = {
197112,
197117,
197186,
197596,
197597,
},
["Creep"] = {
197114,
214825,
214827,
217349,
354600,
1260358,
},
["Tormented Earth Visual"] = {
197116,
},
["Launch Mardum Scenario"] = {
197118,
},
["General Trigger 10 to Hunter NPCs"] = {
197122,
},
["Lingering Mischief"] = {
197126,
},
["Holy"] = {
197128,
199701,
222872,
223840,
226350,
226633,
},
["Knife Throw"] = {
197131,
440105,
440107,
448030,
},
["Knife Throwing - Points +1"] = {
197132,
},
["Knife Throwing - Points +5"] = {
197133,
},
["Shelter"] = {
197134,
310841,
},
["Send Rune Game Event and Destroy"] = {
197136,
},
["Natural Reflexes"] = {
197138,
},
["Focus of the Titans"] = {
197139,
},
["Spitting Cobras"] = {
197140,
},
["Tectonic Smash"] = {
197145,
275905,
275907,
1307110,
},
["Summon Tormentor 01 (Minion)"] = {
197146,
},
["Main Hand Strike"] = {
197148,
315414,
},
["General Trigger 20 to Hunter NPCs"] = {
197149,
},
["Mirror Spawn"] = {
197151,
225816,
},
["Summon Tormentor 02 (Minion)"] = {
197158,
},
["Summon Tormentor 03 (Boss)"] = {
197159,
},
["Mimiron's Shell"] = {
197160,
197161,
},
["Jaws of Thunder"] = {
197162,
197163,
},
["Heaving Sands"] = {
197164,
197165,
},
["Subdue Earth"] = {
197169,
197223,
},
["Send Disgraved Runecarver Event"] = {
197170,
},
["Reveal Tormentors"] = {
197176,
},
["Kill Credit: \"A Way Back In\" Astoril Quest Gossip"] = {
197177,
},
["Hunter's Advantage"] = {
197178,
211138,
},
["Ghost Vision"] = {
197182,
197183,
},
["Fel Drill"] = {
197185,
199105,
224081,
},
["Worm Feast"] = {
197196,
197212,
},
["Dakaar Shadow Visual"] = {
197200,
},
["Frostmourne Aura 2"] = {
197202,
},
["Fury of Air"] = {
197211,
400972,
},
["Sundering"] = {
197214,
197619,
216170,
417447,
451385,
451386,
457531,
467283,
},
["Ysera Portal"] = {
197216,
},
["Help I'm Falling"] = {
197225,
},
["Play Scene: Monk - Order Pronouncement Speech"] = {
197229,
},
["Monk - Order Formation"] = {
197230,
},
["The Quiet Knife"] = {
197231,
},
["Choking Stream"] = {
197232,
},
["Demon's Kiss"] = {
197233,
},
["Gutripper"] = {
197234,
222491,
257790,
266937,
269031,
270668,
},
["Precision Strike"] = {
197235,
},
["Energetic Stabbing"] = {
197237,
197239,
},
["Gaseous Breath"] = {
197240,
197247,
197360,
219254,
219255,
},
["Catlike Reflexes"] = {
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
1258404,
},
["Gaseous Cloud"] = {
197243,
197245,
219257,
220044,
},
["Ghost Armor"] = {
197244,
},
["Spawn Imps"] = {
197246,
219258,
},
["Master of Beasts"] = {
197248,
},
["Hati HP Tracker"] = {
197249,
},
["Hooked Tongue"] = {
197252,
197253,
},
["The Frozen Flame - Abandon"] = {
197254,
197255,
},
["Flickering Shadows"] = {
197256,
220136,
},
["Crowbar"] = {
197257,
},
["Fel Glaive"] = {
197258,
197263,
197327,
197328,
197333,
197334,
},
["Ray of Hope"] = {
197268,
197336,
197341,
232707,
232708,
},
["Malfurion Beam"] = {
197269,
},
["Faster Than Light Trigger"] = {
197270,
},
["Spirit Leeching Mists"] = {
197273,
},
["Stormshot"] = {
197278,
197370,
197371,
},
["Test - Tic Tac Toe interact"] = {
197280,
},
["CSA Test Spell"] = {
197320,
},
["Lightning Arena"] = {
197325,
},
["Cancel Client-Side Scene: Pre-Huln Flashback"] = {
197331,
},
["Wandering Keg"] = {
197332,
197362,
212045,
212046,
212083,
},
["Eche'ro's Blessing"] = {
197342,
},
["Pathfinder"] = {
197343,
228350,
},
["Hati's Bond"] = {
197344,
197401,
282143,
},
["Scaling By Item Level"] = {
197345,
197352,
197378,
202569,
202571,
202592,
},
["Chen Holding Keg and Staff"] = {
197347,
},
["Cruel Trap"] = {
197348,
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
395836,
395837,
},
["Pincer"] = {
197350,
},
["Summon Cloud Serpent"] = {
197353,
211870,
},
["Surge of the Stormgod"] = {
197354,
197465,
197466,
},
["Cat Boss Reveal Scene"] = {
197355,
},
["Cancel/Complete Scene - Hunter Boss"] = {
197356,
},
["AoE Dummy"] = {
197357,
212111,
},
["Bind to Stormwind"] = {
197364,
},
["Crushing Depths"] = {
197365,
292227,
303825,
303828,
428542,
1280155,
1280858,
1280860,
1280861,
1280863,
},
["Bind to Orgrimmar"] = {
197366,
},
["Fury Power Override"] = {
197367,
},
["Fortune's Bite"] = {
197369,
},
["Thunder Special"] = {
197373,
},
["Bug Sprayer Cosmetic"] = {
197377,
},
["Honed Weaponry"] = {
197382,
},
["Nightmare Scream"] = {
197384,
},
["Pouch Details"] = {
197387,
},
["Stormbound"] = {
197388,
211145,
211146,
211147,
211148,
215771,
255028,
255127,
258300,
},
["Finality: Eviscerate"] = {
197393,
197496,
340600,
385949,
},
["Gaining Energy"] = {
197394,
},
["Finality: Nightblade"] = {
197395,
197498,
},
["Shadow Bond"] = {
197396,
197400,
},
["Mana Bolt"] = {
197397,
211169,
389583,
},
["Healing Brew"] = {
197403,
198339,
202519,
204341,
305959,
},
["Finality"] = {
197406,
340089,
382525,
395717,
395718,
395721,
395722,
},
["Shadow Cosmetic"] = {
197407,
},
["Funeral Cinematic"] = {
197410,
},
["Scalar Sight"] = {
197412,
},
["Ley Siphon"] = {
197413,
197417,
1285923,
1285925,
},
["Riverbend Phase Nixxer"] = {
197416,
},
["Vengeful Shear"] = {
197418,
197429,
},
["Stormy Weather"] = {
197420,
200699,
398498,
398512,
398515,
398520,
398521,
398522,
398589,
398590,
404503,
404506,
404566,
404568,
404570,
404572,
404581,
404582,
},
["Riverbend Approach - Clean-Up"] = {
197424,
},
["Killing Pounce"] = {
197425,
197426,
},
["Fel Slash"] = {
197427,
203637,
203641,
205046,
217939,
219047,
226730,
240202,
241212,
248509,
1293415,
1293418,
1294763,
},
["Mesa Approach - Clean-Up"] = {
197435,
},
["Avatar of Vengeance"] = {
197438,
197796,
197802,
204984,
},
["Emergency Activation"] = {
197440,
197441,
},
["Weightlessness"] = {
197443,
},
["Koda Beam"] = {
197445,
},
["Beacon of the Lightbringer"] = {
197446,
},
["Demonic Cleave"] = {
197450,
},
["Elothir Beam"] = {
197452,
},
["Blinding Wind"] = {
197455,
},
["Guardian Shielding"] = {
197456,
},
["To the Front"] = {
197457,
},
["Kill Credit: Understone Breacher"] = {
197458,
},
["Flight to Sylvan Falls"] = {
197460,
},
["Mesa Approach - Teleport 05"] = {
197461,
},
["Underground River"] = {
197462,
},
["Bottomless Depths"] = {
197467,
},
["Renewed Hope"] = {
197469,
},
["Strength of Soul"] = {
197470,
197535,
197548,
309525,
},
["Ael'yith - Intro"] = {
197472,
197522,
},
["Summon Mist Phantasm"] = {
197473,
},
["Ael'yith - Tyndrissen"] = {
197474,
},
["Ael'yith - Ishkaneth"] = {
197475,
},
["Ael'yith - Getting Madder"] = {
197476,
},
["Ael'yith - Siphon Destroyed"] = {
197477,
},
["Dark Rush"] = {
197478,
197484,
1227558,
1238708,
1238709,
1255625,
1255626,
},
["Object Placement Visual"] = {
197485,
},
["Queen's Bite"] = {
197486,
197493,
},
["Kill Credit/Teleport - Summon Ysera Scene"] = {
197487,
},
["Balance Affinity"] = {
197488,
197632,
},
["Planting Trap"] = {
197489,
},
["Feral Affinity"] = {
197490,
202155,
202157,
},
["Guardian Affinity"] = {
197491,
217615,
},
["Restoration Affinity"] = {
197492,
},
["Raging Blood"] = {
197500,
1331260,
},
["Ashran - Active Enable Flying Mounts"] = {
197510,
},
["Detonating Moonglaive"] = {
197513,
},
["Credit - Revil Convinced"] = {
197516,
},
["Astral Influence"] = {
197524,
},
["Withering Bite"] = {
197525,
197534,
},
["General Trigger 40 to Hunter NPCs"] = {
197533,
},
["General Trigger 30 to Hunter NPCs"] = {
197536,
},
["Siphon Destroyed"] = {
197544,
},
["Brutal Glaive"] = {
197546,
},
["General Trigger 45 to Hunter NPCs"] = {
197553,
},
["General Trigger 99 to Hunter NPCs"] = {
197555,
},
["Demon Slaying 500"] = {
197557,
},
["Oro's Overlook: Event Start"] = {
197559,
},
["Avenger's Valor"] = {
197561,
290495,
},
["Dark Torrent"] = {
197562,
197564,
197565,
250318,
250319,
250324,
254046,
254047,
254049,
260216,
1289595,
1289597,
1289598,
1289600,
},
["Teleport to Hunting Grounds"] = {
197575,
},
["Teleport to Mead Hall"] = {
197577,
},
["Fel Eruption"] = {
197579,
211881,
218621,
223800,
223801,
225084,
225238,
225256,
225258,
225266,
225267,
228896,
228903,
228904,
228905,
230120,
230123,
234346,
238492,
240361,
240494,
241555,
250903,
250906,
251748,
251749,
251750,
1218093,
1294766,
},
["Bile Shot"] = {
197582,
197594,
},
["Hess 3 Tribes Complete"] = {
197585,
197588,
},
["Worm Marked"] = {
197591,
},
["Malgalor Arrives"] = {
197593,
197685,
},
["Kill Credit: \"Quality of Life\" Iadreth Found"] = {
197600,
},
["Embrace of Darkness"] = {
197603,
197604,
},
["Crowd"] = {
197607,
225288,
},
["Demon's Blood"] = {
197608,
197609,
},
["Second Shuriken"] = {
197610,
197611,
},
["General Trigger 50 to Hunter NPCs"] = {
197612,
},
["Cat Boss Runs To Cave Scene"] = {
197615,
},
["Cancel/Complete Scene - Boss To Cave"] = {
197616,
},
["Brood Swarm"] = {
197627,
},
["Teach Flight Points"] = {
197631,
197633,
197634,
244467,
244468,
244469,
244470,
},
["Corrupted Wounds - AI Cast"] = {
197635,
},
["The Dawning Light - Abandon"] = {
197636,
},
["Ray of Preservation"] = {
197642,
},
["Army of One"] = {
197643,
333672,
},
["Explosive Shadows"] = {
197645,
201025,
201028,
229160,
229161,
},
["Taking the Spear"] = {
197649,
197650,
197651,
},
["Amateur Hunter Conversation"] = {
197652,
},
["Val'sharah Playtest"] = {
197654,
},
["Conversation: Amateur Hunters"] = {
197655,
},
["Force Reaction 1 = Enemy"] = {
197656,
},
["Ebonhorn Air Event"] = {
197657,
},
["Koda Green Shout FX"] = {
197665,
},
["Koda Portal Impact"] = {
197667,
},
["Portal Precast Visual"] = {
197669,
},
["Doom Blade"] = {
197670,
},
["Elothir Nature Hands"] = {
197671,
},
["I will"] = {
197672,
},
["Eye Beams"] = {
197674,
197687,
197696,
197703,
},
["Force Jewelcrafting"] = {
197676,
},
["Genn Greymane Follow-Up Conversation"] = {
197678,
},
["Remove Corrupted Wounds"] = {
197679,
},
["Play Summon Ysera Scene REVISED"] = {
197680,
},
["Unyielding Terror"] = {
197681,
},
["Scenario - Advance Step Dummy Spell"] = {
197682,
},
["Phase"] = {
197683,
277711,
279699,
279700,
280644,
285821,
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
["Reactivate Ward Credit"] = {
197684,
},
["Summon Darkshard Crystal"] = {
197686,
},
["Feral Overrides Passive"] = {
197692,
},
["Conversation: Kindle Spawns"] = {
197693,
},
["Candle of Command: Complete"] = {
197698,
},
["Fel-poisoned"] = {
197702,
},
["Jared Test"] = {
197705,
},
["Vestments of Discipline"] = {
197711,
216135,
},
["Pain is in Your Mind"] = {
197713,
},
["Elder Charge"] = {
197714,
197718,
197719,
197720,
},
["The Edge of Dark and Light"] = {
197715,
},
["Generic - Small Camera Shake on Impact (Players only - 150 yard radius)"] = {
197722,
},
["Prevention Aura"] = {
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
["Force EyeBeam"] = {
197726,
197732,
},
["Doomsayer"] = {
197727,
205755,
1247499,
1253676,
1264087,
1265768,
},
["Anduin Intro Conversation"] = {
197728,
197865,
},
["Shield of Faith"] = {
197729,
368424,
368861,
},
["Ping Anduin for Reaction on Enter"] = {
197730,
},
["Brutal Uppercut"] = {
197733,
},
["Predator's Gaze"] = {
197736,
197737,
197738,
289418,
298073,
298075,
},
["Dissolve Crystal"] = {
197741,
},
["Fel Burning"] = {
197747,
216829,
},
["Fel Patch"] = {
197748,
},
["Turbulent Waters"] = {
197752,
197753,
197858,
358298,
394493,
394495,
394497,
394507,
},
["Summon Taxi to Val'sharah"] = {
197754,
},
["Conversation - Player Intro"] = {
197755,
},
["Kill Credit: Portal to Val'sharah"] = {
197756,
},
["Fire - Boss Talk"] = {
197760,
},
["Template Spell"] = {
197761,
237625,
},
["Borrowed Time"] = {
197762,
197763,
221723,
390691,
390692,
392663,
},
["Speed of the Pious"] = {
197766,
197767,
},
["Crystal Trap"] = {
197769,
197771,
197773,
},
["Chosen by the Light"] = {
197772,
197775,
},
["Test Client Scene"] = {
197777,
},
["Tentacle"] = {
197778,
201178,
201300,
269430,
277141,
285205,
306259,
},
["Taming the Shadows"] = {
197779,
},
["Share in the Light"] = {
197781,
210027,
},
["Nightskin"] = {
197782,
},
["Save Yourself: Teleport In, Intermediate Loc"] = {
197790,
},
["Save Yourself: Summon Farondis Vehicle, Intermediate Loc"] = {
197791,
},
["Leaders Conversation + Kill Credit"] = {
197794,
},
["Annihilating Blow"] = {
197807,
197829,
},
["Malfurion Precast Nature Hands"] = {
197808,
},
["Malfurion Nature Hands"] = {
197809,
},
["Wicked Slam"] = {
197810,
},
["Barrier for the Devoted"] = {
197815,
},
["Extinguish Flame"] = {
197819,
},
["Enveloping Darkness: Periodic Aura"] = {
197820,
},
["Felblazed Ground"] = {
197821,
},
["Enveloping Darkness: Periodic Trigger"] = {
197822,
},
["Give Varian's Letter to Player"] = {
197826,
},
["Sigurd Kill Credit"] = {
197830,
},
["Twisted Faith"] = {
197831,
197832,
},
["The Fel Hammer Beam Event: Fel Beam from Top to Bottom Bunny"] = {
197833,
},
["Shuriken Storm"] = {
197835,
203869,
212743,
224990,
235847,
1269340,
1269678,
1279401,
},
["The Fel Hammer Beam Event: Bottom Bunny Fel Orb & Grow Aura"] = {
197836,
},
["Rage of the Winds"] = {
197839,
198213,
},
["The Fel Hammer Beam Event: Shrink Aura"] = {
197843,
},
["The Fel Hammer Beam Event: Top Bunny Grow Aura"] = {
197844,
},
["The Fel Hammer Beam Event: Top Bunny Orb Aura"] = {
197845,
},
["Brightest Lights, Darkest Shadows"] = {
197846,
},
["The Fel Hammer Beam Event: Lady-in-Waiting Beam"] = {
197847,
},
["Empowered Drowning Smash"] = {
197854,
},
["Helthrash"] = {
197856,
197857,
},
["Travel to Pandaria"] = {
197869,
201202,
206575,
220623,
220907,
},
["Pustulating Ooze"] = {
197870,
200422,
},
["Genn Outdoor Approach Conversation"] = {
197872,
197876,
},
["Rune-Etched Axe"] = {
197880,
197882,
},
["7.0 Artifacts - All Weapons - General Weapon Equipped Passive (CSA)"] = {
197886,
},
["Slimeweed Explosion"] = {
197887,
},
["Send General Trigger 89"] = {
197888,
197893,
},
["Focused Thunder"] = {
197895,
},
["Set Self to Clawdayshus Phase"] = {
197898,
},
["Silhouette"] = {
197899,
},
["Mist Wrap"] = {
197900,
},
["Warrior Order Formation - Dalaran Aura"] = {
197902,
},
["Peace of Mind"] = {
197903,
},
["Dusty Boot"] = {
197906,
},
["Kobold Quests: Leave Throne"] = {
197907,
},
["Astral Power"] = {
197911,
},
["Focused Counterspell"] = {
197913,
},
["Darkest Shadows"] = {
197914,
197917,
216212,
},
["Lifecycles"] = {
197915,
197916,
197919,
},
["Brightest Lights"] = {
197918,
},
["Meet with Saurfang Credit"] = {
197921,
},
["Cursed Skull"] = {
197926,
201841,
201861,
1299730,
1299732,
1299733,
1299736,
1303876,
1303886,
1305344,
1305352,
1305353,
},
["\"Meet with Vol'jin\" Credit"] = {
197927,
},
["Rage of the Storm"] = {
197929,
197930,
},
["Design: Versatile Skystone"] = {
197931,
},
["Buffeting Winds"] = {
197932,
197933,
251884,
251889,
},
["Cosmetic - Healing Wave"] = {
197935,
},
["Challenge Vrykul Kings"] = {
197940,
},
["Conversation - Horde Leaders"] = {
197944,
},
["Drain Will"] = {
197950,
},
["Compassion"] = {
197951,
336674,
},
["Interact: Fjolrik Firm"] = {
197955,
},
["Cautious"] = {
197957,
},
["Interact: Fjolrik Poke"] = {
197958,
},
["Nightmare Image"] = {
197960,
204969,
204971,
207637,
209647,
},
["Runic Brand"] = {
197961,
197963,
197964,
197965,
197966,
197967,
197968,
197971,
197972,
197975,
197977,
198381,
198391,
227483,
227484,
227485,
227487,
227488,
227602,
227610,
229197,
229198,
229199,
229200,
229201,
229601,
229602,
229603,
229604,
229605,
229612,
229613,
229614,
229615,
229616,
231297,
231311,
231342,
231344,
231345,
231346,
231384,
},
["Roaring Cacophony"] = {
197969,
197982,
197984,
197986,
197988,
197989,
208642,
},
["Block Scene"] = {
197970,
},
["Rosalyn Speaks: Bridge"] = {
197973,
},
["Bonecrushing Strike"] = {
197974,
},
["Start Escort"] = {
197978,
205692,
235171,
285370,
},
["Summon Revil"] = {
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
["Nightmarish Cacophony"] = {
197980,
},
["Out of Range"] = {
197983,
205697,
212822,
235173,
243749,
1290061,
},
["Command Tornado"] = {
197987,
},
["Range Check Trigger"] = {
197990,
205693,
235175,
},
["Puncturing Jab"] = {
197991,
},
["Jackie Hat"] = {
197993,
},
["Accept Saurfang's Offer Credit"] = {
197994,
},
["Wellspring"] = {
197995,
197997,
198117,
},
["Summon Titan Keeper"] = {
197998,
},
["Resume Escort"] = {
198001,
205700,
235176,
292203,
},
["Barreling Momentum"] = {
198002,
198003,
198004,
198007,
198009,
198093,
198102,
204881,
},
["Friends For Life (Okay, Neutrals)"] = {
198005,
},
["Arms"] = {
198008,
223045,
223048,
223049,
226692,
226693,
},
["Resume Escort Low"] = {
198012,
205699,
235172,
},
["Turn the Tables"] = {
198020,
198023,
198027,
},
["Teleport out"] = {
198022,
},
["Crystalline Ground"] = {
198024,
198028,
215898,
216470,
216488,
470381,
},
["Divine Hammer"] = {
198034,
198137,
432929,
1236942,
1249047,
},
["Templar's Strike"] = {
198036,
},
["Stage 1 RP"] = {
198043,
},
["Stage 2 RP"] = {
198044,
},
["Stage 3 RP"] = {
198045,
},
["Stage 4 RP"] = {
198046,
},
["Stage 5 RP"] = {
198047,
},
["Stage 6 RP"] = {
198048,
},
["Aura of Haste <NYI>"] = {
198055,
},
["Aura of Mastery <NYI>"] = {
198056,
},
["Aura of Vengeance <NYI>"] = {
198057,
},
["Cue Mylra Spawn Actions"] = {
198061,
},
["Netherwind Armor"] = {
198062,
},
["Burning Determination"] = {
198063,
221404,
233973,
},
["Prismatic Cloak"] = {
198064,
198065,
},
["Aura - Mylra has Fallen"] = {
198066,
},
["Power of the Dark Side"] = {
198068,
198069,
225795,
277905,
},
["Sins of the Many"] = {
198074,
198076,
280391,
280398,
},
["Shatter Spears"] = {
198077,
231013,
231019,
},
["Glowing Fragment"] = {
198078,
198088,
205807,
227781,
227782,
315671,
315674,
315685,
315690,
315691,
315848,
315894,
},
["Hateful Gaze"] = {
198079,
331209,
339057,
},
["Hateful Charge"] = {
198080,
198250,
224188,
},
["7.0 Jewelcrafting - Startquest Choice 1"] = {
198082,
198218,
199429,
},
["7.0 Jewelcrafting - Startquest Choice 2"] = {
198083,
198219,
199430,
},
["7.0 Jewelcrafting - Startquest Choice 3"] = {
198084,
198220,
199431,
},
["Design: Deadly Deep Amber"] = {
198085,
},
["1st Ambush Ping"] = {
198087,
},
["Summon Dark Rider"] = {
198089,
198090,
198091,
198191,
198192,
198193,
198195,
198205,
198206,
198210,
},
["Creeping Venom"] = {
198092,
198097,
354895,
354896,
},
["Dense Ice"] = {
198096,
},
["Un-Station Follower"] = {
198098,
},
["Looting Warglaive"] = {
198101,
},
["Barreling Impact"] = {
198109,
},
["Temporal Shield"] = {
198111,
401280,
1244673,
},
["Leyfall: Seen Scene - Dragon Lifts Big Crystal"] = {
198113,
},
["Temporal Ripples"] = {
198116,
},
["Rokmora Ability Callout 01"] = {
198122,
},
["Deep Shatter"] = {
198123,
198124,
1247025,
},
["Rokmora Ability Callout 02"] = {
198125,
},
["Flying Daggers"] = {
198128,
381631,
},
["Design: Quick Azsunite"] = {
198129,
},
["Design: Masterful Queen's Opal"] = {
198130,
},
["Raging Winds"] = {
198133,
384637,
386849,
401178,
401217,
401227,
},
["Rokmora Callout 01"] = {
198135,
},
["Rokmora Callout 02"] = {
198136,
},
["Ice Form"] = {
198144,
},
["Crushing Jets"] = {
198146,
},
["PvP Stats - Set Stats - Script Effect"] = {
198147,
},
["Concentrated Coolness"] = {
198148,
},
["Torment the Weak"] = {
198151,
252906,
252907,
},
["Concentrated Power"] = {
198155,
228790,
414379,
1261448,
},
["Mass Invisibility"] = {
198158,
327659,
327872,
327876,
328503,
333103,
414664,
},
["Return to the Black Temple: Keystone Activated Beam"] = {
198159,
},
["Flight Path: Thunder Totem"] = {
198160,
},
["Summon Leeching Spiders"] = {
198164,
},
["Close Tile"] = {
198165,
},
["Open Tile"] = {
198167,
},
["The Veteran"] = {
198173,
},
["Teleport to Grommash Hold"] = {
198174,
198175,
},
["Windwalker Teleport"] = {
198176,
},
["Delay Escort"] = {
198181,
205701,
235170,
},
["Follower: Eitrigg"] = {
198182,
},
["Fly to Skywall"] = {
198183,
199305,
199309,
199310,
199506,
},
["2nd Ambush Trigger"] = {
198184,
},
["Awaken Lightning"] = {
198186,
},
["Honor Bound"] = {
198187,
198188,
468809,
},
["Unworthy"] = {
198189,
198190,
231755,
334016,
355951,
414022,
1312424,
},
["2nd Ambush Ping"] = {
198196,
},
["Genn Greymane Main Conversation"] = {
198197,
},
["Restore Worthiness"] = {
198198,
},
["Ping Outdoor Genn and Retinue for Departure"] = {
198199,
},
["Escort Flavor Trigger"] = {
198200,
},
["3rd Ambush Trigger"] = {
198203,
},
["Leeching Spider"] = {
198204,
},
["Conversation - Alfhild Saves Player"] = {
198208,
},
["Mount Gilnean Gryphon"] = {
198209,
},
["Area Trigger 3"] = {
198212,
},
["Unummon Revil"] = {
198215,
198268,
199627,
},
["Spar"] = {
198217,
266116,
},
["Has Recently Talked"] = {
198223,
366817,
},
["Begin Team Fight"] = {
198224,
},
["Recently Fainted"] = {
198225,
},
["Intro Conversation"] = {
198226,
198227,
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
212344,
212345,
212346,
212347,
212417,
212446,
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
216102,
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
239866,
239868,
239869,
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
245641,
245896,
247657,
247658,
247659,
247662,
247664,
247665,
248569,
251424,
251426,
251428,
251430,
251432,
251434,
251436,
251438,
251440,
253017,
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
263804,
263879,
263888,
264043,
264182,
264842,
266302,
267130,
267284,
267392,
267438,
267505,
268289,
269190,
269209,
269211,
270245,
270253,
270255,
270937,
270940,
270943,
270944,
270947,
270948,
271060,
271065,
271067,
271118,
271119,
271122,
271123,
271124,
271125,
271126,
271127,
271128,
271129,
271130,
271131,
271150,
271151,
271153,
271155,
271159,
271161,
272158,
272159,
272160,
272963,
272964,
272965,
272966,
272967,
273158,
273163,
273187,
273205,
273207,
273210,
273212,
273399,
273407,
273425,
273575,
273579,
273638,
273789,
273801,
273877,
273883,
273965,
274028,
274035,
274422,
274950,
274966,
275048,
275114,
275285,
275289,
275501,
275503,
275505,
275519,
275520,
275521,
275533,
275534,
275536,
275626,
275643,
276043,
276044,
276052,
276062,
276063,
276064,
276073,
276075,
276077,
276269,
276271,
276284,
276288,
276843,
276875,
276877,
277368,
277370,
277640,
281337,
281339,
281856,
281857,
305610,
305614,
306966,
306993,
306997,
318284,
324674,
324675,
324711,
324799,
326850,
327537,
327969,
327971,
328810,
329055,
329179,
329356,
329897,
330949,
331358,
331373,
331466,
331625,
332138,
332219,
332348,
332587,
333324,
333822,
335666,
336018,
},
["Hammer of Storms"] = {
198228,
},
["See Treasure"] = {
198230,
},
["Egg Wrap"] = {
198231,
},
["Summon Demon Trapper"] = {
198232,
},
["Spider Eggs"] = {
198235,
198237,
214799,
},
["Forged in Lava"] = {
198236,
},
["Spirit of the Maelstrom"] = {
198238,
198240,
204880,
},
["Hatching"] = {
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
1298585,
1298586,
},
["Brutal Haymaker"] = {
198245,
214168,
214169,
228780,
228784,
},
["Windwalker - Intro"] = {
198246,
},
["Wind Surge"] = {
198247,
},
["Elemental Healing"] = {
198248,
198249,
},
["Essence Devour"] = {
198251,
},
["Radiant Tempest"] = {
198263,
201006,
201008,
},
["Take Your Cut"] = {
198265,
198368,
},
["Pirate Charge"] = {
198270,
198272,
198336,
228638,
},
["Follow Messenger Grozrug Credit"] = {
198274,
},
["Design: Skystone Loop"] = {
198280,
},
["Design: Deep Amber Loop"] = {
198281,
},
["Design: Azsunite Loop"] = {
198282,
},
["Credit - Camp Investigated"] = {
198287,
},
["Li Li's Jeweled Scarab"] = {
198291,
},
["Wind Strikes"] = {
198292,
198293,
262112,
262114,
},
["Kill Credit: \"Mglrgrs Of Our Grmlgrlr\""] = {
198295,
208920,
215134,
},
["Spiritual Healing"] = {
198296,
},
["Converging Storms"] = {
198300,
384363,
420305,
},
["Building Throndyr's Pyre"] = {
198301,
},
["Cordana Intro"] = {
198309,
198312,
},
["Razor's Edge"] = {
198313,
},
["See Treasure: Tracking Quest"] = {
198316,
198319,
198344,
},
["Jace's Escort Conversation"] = {
198325,
},
["Cue Li Li to do Blinding Wind"] = {
198326,
},
["Attune the Compass"] = {
198333,
198335,
198424,
198425,
198444,
198445,
},
["Flamescale Spawn"] = {
198338,
},
["Brandolf's Vigor"] = {
198346,
},
["Gathering of the Maelstrom"] = {
198349,
},
["[UNUSED]Equip Fel-Infused Warglaives"] = {
198352,
},
["Spiritual Pull"] = {
198354,
},
["Conversation: Immolanth Accept"] = {
198359,
},
["Primal Rampage"] = {
198360,
198376,
198379,
198386,
198387,
},
["Summon Quest Flavor NPC"] = {
198362,
},
["Stormflurry"] = {
198367,
344357,
429038,
},
["Fair Winds"] = {
198369,
198370,
},
["Ride Vorgos"] = {
198373,
},
["Stonedark Brulfist"] = {
198380,
},
["Throw Stonedark Crystal"] = {
198382,
198383,
213924,
},
["Echoing Dischord"] = {
198392,
},
["Placeholder Completion Button"] = {
198403,
},
["Bone Chilling Scream"] = {
198405,
228609,
},
["Necrotic Bolt"] = {
198407,
259602,
259771,
288210,
304244,
304258,
312674,
318243,
318822,
320170,
320171,
320462,
323724,
325386,
327188,
327532,
329041,
330784,
332650,
333544,
337647,
340365,
348017,
433053,
1216475,
1216476,
1217138,
1250666,
1250668,
1250672,
1250676,
1260738,
1261326,
1297055,
1297086,
},
["Necrotic Infusion"] = {
198410,
},
["Necrotic Barrage"] = {
198414,
328445,
328446,
339129,
350583,
350588,
361571,
361613,
},
["TBD <NYI>"] = {
198423,
},
["Soul Death"] = {
198426,
},
["Feast on the Living"] = {
198427,
},
["Strike of the Mountain"] = {
198428,
198475,
216290,
216292,
},
["Beast Mastery"] = {
198433,
226324,
},
["Alpha Wolf"] = {
198434,
198453,
198455,
198486,
234994,
},
["Survival"] = {
198435,
208031,
223729,
226331,
},
["Marksman"] = {
198436,
},
["Castaway"] = {
198437,
198438,
198926,
},
["PvP Stats - Spec Stat Template - All Specs"] = {
198439,
},
["Wail"] = {
198442,
239668,
338468,
344438,
},
["Point Trigger"] = {
198447,
},
["Point Area Trigger"] = {
198450,
},
["Rune Axe"] = {
198451,
212342,
212368,
},
["Legion Gateway - Teleporter On"] = {
198452,
},
["Holy Weapon Equipped Passive"] = {
198456,
},
["Fel Weapon Equipped Passive"] = {
198457,
},
["Shadow Weapon Equipped Passive"] = {
198458,
},
["Blood Weapon Equipped Passive"] = {
198459,
},
["Fire Weapon Equipped Passive"] = {
198460,
},
["Soul Weapon Equipped Passive"] = {
198461,
},
["Lightning Weapon Equipped Passive"] = {
198463,
},
["Water Weapon Equipped Passive"] = {
198465,
},
["Wind Weapon Equipped Passive"] = {
198466,
},
["Arcane Weapon Equipped Passive"] = {
198467,
},
["Ice Weapon Equipped Passive"] = {
198468,
},
["Brew Weapon Equipped Passive"] = {
198469,
},
["Mist Weapon Equipped Passive"] = {
198471,
},
["Nature Weapon Equipped Passive"] = {
198472,
},
["Infernal Power"] = {
198479,
198488,
228792,
228793,
},
["Thunder Bite"] = {
198485,
},
["Drink Up Me Hearties"] = {
198489,
198491,
212210,
354425,
},
["Death Row"] = {
198490,
217959,
},
["Blood Hunt"] = {
198492,
198498,
198708,
},
["Fel Vomitus"] = {
198501,
},
["Dead Man's Reach"] = {
198504,
},
["Doom Wolves"] = {
198505,
226015,
},
["Stance of the Mountain"] = {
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
214423,
216249,
216250,
225928,
},
["Bonecrushing Stomp"] = {
198511,
},
["Brutal Impact"] = {
198512,
199553,
221144,
},
["Lighting Bonfire"] = {
198513,
},
["Fel Bat Signal"] = {
198515,
},
["AOE Credit"] = {
198516,
198531,
},
["Dead Men Tell No Tales"] = {
198517,
},
["Trigger Val'kyr"] = {
198522,
198523,
198536,
198539,
198540,
198542,
},
["Plunder Armor"] = {
198529,
208535,
},
["Conversation - Necromancer Mystics"] = {
198532,
},
["Accept Quest (Ping Questgiver)"] = {
198534,
},
["Mark of the Valkyra"] = {
198535,
},
["Conversation - Helarjar Sentry"] = {
198537,
},
["Conversation - Helarjar Commander"] = {
198538,
},
["Ritual of Ascension"] = {
198546,
},
["Severing Hew"] = {
198553,
},
["Revil Talk Trigger"] = {
198554,
},
["Spineshatter"] = {
198559,
198563,
},
["Conversation - Boss Spawn"] = {
198562,
},
["Attack Ping"] = {
198566,
234050,
},
["Phantasm Area Trigger"] = {
198567,
},
["Phantasm Teleport"] = {
198570,
},
["Tenderizer"] = {
198571,
198572,
},
["Equip Sword"] = {
198573,
},
["Ysera To Nightmare - Talking Head"] = {
198574,
},
["Conversation - Helya and the Blades"] = {
198575,
},
["Concussive Blow"] = {
198576,
},
["Wild Punch"] = {
198577,
214575,
468750,
},
["Ysera Circling Nightmare - Talking Head 01"] = {
198578,
},
["Ysera Circling Nightmare - Talking Head 02"] = {
198581,
},
["Ysera Circling Nightmare - Talking Head 03"] = {
198582,
},
["Flight Conversation 2"] = {
198585,
},
["Flight Conversation 1"] = {
198586,
},
["Flight Conversation 3"] = {
198587,
},
["Flight Conversation 4"] = {
198588,
},
["Catacombs Spirit Visual"] = {
198591,
198721,
},
["Spirit Trap Base"] = {
198592,
},
["Ysera At Cave - Talking Head"] = {
198593,
},
["Thunderous Bolt"] = {
198595,
},
["Kill Vorgos"] = {
198596,
},
["Thunderstrike"] = {
198599,
198605,
215429,
215430,
215553,
387125,
397740,
399507,
399605,
430013,
430038,
437717,
437719,
437730,
437743,
455094,
462763,
},
["Spirit Trap Channel"] = {
198601,
},
["Despawn Azoran"] = {
198602,
},
["Examining High Elf Corpse"] = {
198606,
},
["Strafe Run Timer"] = {
198609,
},
["Conversation - Helya Post Fight 1"] = {
198611,
198612,
},
["Rage Machine"] = {
198613,
198614,
},
["Thunder Burst"] = {
198618,
198625,
198626,
198627,
198629,
198632,
198633,
198634,
198636,
198637,
198655,
198656,
198657,
198659,
198660,
198662,
198663,
198667,
198668,
198669,
198672,
198673,
198676,
198677,
198678,
198679,
198680,
198681,
198682,
198683,
198684,
198685,
198686,
198687,
198689,
198690,
198691,
198693,
198694,
198695,
198696,
198697,
198698,
198699,
198700,
393206,
},
["Bruls Before Jewels - Kill Credit"] = {
198620,
},
["Ready for Battle"] = {
198621,
253900,
},
["Valhallas - To Hunting Ground"] = {
198624,
},
["Unerring Shear"] = {
198635,
},
["Victory Line Conversation 1"] = {
198639,
},
["Victory Line Conversation 2"] = {
198640,
},
["Grand Feast of Valhallas"] = {
198643,
},
["Victory Line Conversation 3"] = {
198644,
},
["Summon Guardian - Jabrul"] = {
198645,
},
["Maintained Summon Guardian - Jabrul"] = {
198646,
},
["Aggro Line Conversation 1"] = {
198648,
},
["Aggro Line Conversation 2"] = {
198649,
},
["Aggro Line Conversation 3"] = {
198650,
},
["Filthy Tricks"] = {
198652,
198653,
},
["Grasping Spirits"] = {
198654,
199568,
199576,
224680,
224733,
},
["Bone Spirits"] = {
198661,
},
["Shadow's Caress"] = {
198665,
209427,
209708,
},
["Dagger in the Dark"] = {
198675,
198688,
337149,
},
["Summon Harpies"] = {
198692,
},
["Tortured Spirit"] = {
198702,
267226,
267227,
},
["Spectral Empowerment"] = {
198704,
},
["Summon Harpies 02"] = {
198706,
},
["Val'kyr Strike"] = {
198715,
},
["Prancing Escape"] = {
198722,
198792,
278079,
},
["Unbridled Wrath"] = {
198731,
198732,
262226,
262227,
},
["Imbue the Elements"] = {
198735,
},
["Unleash Doom"] = {
198736,
199055,
},
["Orb of Storms Destroyed"] = {
198742,
},
["Light of the Valorous"] = {
198743,
},
["Ping Vorgos For Liftoff"] = {
198746,
},
["Odyn's Blessing"] = {
198747,
202160,
231410,
},
["Zaurac"] = {
198749,
198840,
},
["Spirits"] = {
198753,
263222,
},
["Prancing Escape Target"] = {
198759,
},
["Prancing Escape Validation Aura"] = {
198763,
},
["Design: Versatile Maelstrom Sapphire"] = {
198797,
},
["Vile Mushroom"] = {
198799,
198910,
198915,
198937,
198953,
220369,
},
["Wrecking Crew"] = {
198802,
212991,
},
["Brutal Charge Cancel Aura"] = {
198805,
221142,
},
["Shadow of the Colossus"] = {
198807,
429635,
},
["Catacombs Skull Visual"] = {
198809,
},
["Ularogg Ability Callout 03"] = {
198815,
},
["Rune Ward Channel"] = {
198816,
},
["Echo Slam"] = {
198821,
198827,
},
["Ularogg Callout 01"] = {
198822,
},
["Ularogg Callout 03"] = {
198823,
},
["Ularogg Ability Callout 02"] = {
198824,
},
["Ularogg Ability Callout 01"] = {
198825,
},
["Ularogg Ability Callout 04"] = {
198826,
},
["Place Appearance"] = {
198829,
199694,
},
["Earthen Wall Totem"] = {
198838,
},
["Earthen Wall"] = {
198839,
201633,
201657,
},
["Summon Vereesa, trigger next spell"] = {
198848,
},
["Enduring Rage"] = {
198877,
411764,
412591,
412595,
412598,
},
["Remove Passive Health Regen (50%)"] = {
198879,
},
["Heavily Corrupted Wounds"] = {
198880,
},
["Heavily Corrupted Wounds - AI Cast"] = {
198881,
},
["Remove Heavily Corrupted Wounds"] = {
198882,
},
["Dangerous Mists"] = {
198883,
},
["Super Swipe"] = {
198884,
},
["Zaurac Dismount"] = {
198887,
},
["Interact: Stokalfr Quest Accept"] = {
198890,
},
["Crackling Storm"] = {
198892,
198895,
198899,
198900,
198901,
198903,
},
["Learn of the Fate of the Horde Credit"] = {
198893,
},
["Teleport to Durotar Funeral"] = {
198896,
198897,
200282,
},
["Song of Chi-Ji"] = {
198898,
198909,
},
["Poison Spear"] = {
198904,
205736,
273671,
},
["Windwalker"] = {
198905,
223242,
226728,
},
["Vile Mushroom Trigger"] = {
198907,
},
["Stop the Bombardment: Knockback from Devastator"] = {
198908,
},
["Vile Burst"] = {
198916,
},
["Brewmaster"] = {
198921,
223240,
226726,
},
["Cinderstorm"] = {
198928,
198929,
1254024,
1254054,
1254865,
},
["Off To Adventure!"] = {
198932,
},
["Neutral with Jandvik"] = {
198938,
},
["Blink-Trigger Headgun"] = {
198939,
198991,
199005,
},
["Grab Shinfel"] = {
198940,
198942,
198949,
198951,
199175,
},
["Fly to Spiritwatch"] = {
198941,
218564,
},
["Dark Infusion"] = {
198943,
265397,
265401,
269006,
269007,
271059,
274456,
274908,
276167,
277074,
277135,
278312,
280596,
1229523,
1229524,
1229526,
},
["Teleport Hunter to Scenario"] = {
198946,
},
["Carrion Storm"] = {
198947,
199032,
199035,
213890,
213902,
213903,
213904,
},
["Fly to Stormheim"] = {
198950,
199020,
207807,
209884,
209907,
209908,
210411,
210433,
210450,
224107,
},
["Veil of Midnight"] = {
198952,
199027,
},
["Carrion Storm Visual"] = {
198957,
213891,
213893,
213894,
},
["Etch"] = {
198959,
263943,
},
["Sap Soul"] = {
198961,
200905,
206303,
312582,
},
["Putrid Skies"] = {
198963,
},
["Crane"] = {
198964,
},
["Tactical Headgun"] = {
198965,
198992,
199006,
},
["Bolt-Action Headgun"] = {
198966,
198993,
199007,
},
["Reinforced Headgun"] = {
198967,
198994,
199008,
},
["Semi-Automagic Cranial Cannon"] = {
198968,
198995,
199009,
},
["Sawed-Off Cranial Cannon"] = {
198969,
198996,
199010,
},
["Double-Barreled Cranial Cannon"] = {
198970,
198997,
199011,
},
["Ironsight Cranial Cannon"] = {
198971,
198998,
199012,
},
["Deployable Bullet Dispenser"] = {
198972,
198999,
199013,
200271,
200297,
200341,
},
["Gunpowder Charge"] = {
198973,
199000,
199014,
200285,
200299,
202039,
},
["Pump-Action Bandage Gun"] = {
198974,
199001,
199015,
200287,
200300,
},
["Gunpack"] = {
198975,
199002,
199016,
199056,
199059,
199084,
200301,
},
["Auto-Hammer"] = {
198976,
199003,
199017,
199109,
},
["Failure Detection Pylon"] = {
198977,
199004,
199018,
199115,
199117,
199923,
},
["Gunshoes"] = {
198978,
202844,
},
["Intra-Dalaran Wormhole Generator"] = {
198979,
},
["Blingtron's Circuit Design Tutorial"] = {
198980,
200015,
},
["Reaves Battery"] = {
198982,
},
["Reaves Module: Wormhole Generator Mode"] = {
198983,
200149,
200161,
},
["Reaves Module: Repair Mode"] = {
198984,
200087,
200158,
},
["Reaves Module: Failure Detection Mode"] = {
198985,
200106,
200159,
},
["Reaves Module: Fireworks Display Mode"] = {
198987,
200144,
200160,
},
["Reaves Module: Snack Distribution Mode"] = {
198988,
200145,
200157,
},
["Reaves Module: Bling Mode"] = {
198989,
200146,
200155,
},
["Reaves Module: Piloted Combat Mode"] = {
198990,
200148,
200162,
},
["Earthen Might"] = {
199019,
199022,
409689,
452472,
},
["Morale Killer"] = {
199023,
},
["7.0 Artifacts - Dalaran Aura"] = {
199028,
},
["Valkyra's Advance"] = {
199033,
199034,
241840,
358411,
358412,
358423,
358574,
358575,
364967,
},
["Speak to the Warchief Credit"] = {
199039,
},
["Speak with Jace Credit"] = {
199046,
},
["Conversation - Funeral"] = {
199047,
},
["Feign Death Ping"] = {
199048,
},
["Mortal Hew"] = {
199050,
},
["General Trigger 99 (Override Points) (AE)"] = {
199052,
},
["Unleash Lava"] = {
199053,
},
["Unleash Lightning"] = {
199054,
267205,
},
["Attend the Ceremony Credit"] = {
199057,
},
["Hew Soul"] = {
199061,
228363,
},
["Summon Flying Apata"] = {
199065,
},
["Fel Visage"] = {
199075,
199081,
199082,
224079,
224080,
},
["Hidden Intentions - Kill Credit"] = {
199083,
},
["Warpath"] = {
199085,
199086,
199088,
},
["Rumbling Stomp"] = {
199090,
260275,
289511,
289515,
289519,
358475,
358477,
},
["Cloud of Hypnosis"] = {
199092,
199097,
199101,
199141,
199143,
204954,
},
["Harvesting Crystals"] = {
199098,
},
["Fel Bolt"] = {
199100,
217439,
224082,
229912,
235191,
235906,
237578,
239022,
240921,
423587,
},
["Shattering Axe"] = {
199102,
199169,
},
["Doom Vortex"] = {
199107,
199116,
199121,
},
["Frantic Gore"] = {
199108,
},
["Inimitable Agony"] = {
199111,
},
["Hideous Corruption"] = {
199112,
},
["Failure Detection Aura"] = {
199118,
199119,
},
["Drained to a Husk"] = {
199120,
},
["Sword and Board"] = {
199127,
273444,
273445,
392533,
397843,
397844,
},
["Sentinel"] = {
199130,
206817,
236348,
284720,
284721,
284727,
284728,
285846,
385438,
389539,
393504,
393505,
393506,
450369,
450387,
1253599,
1277684,
},
["Pure Shadow"] = {
199131,
},
["Creeping Doom / Pinning Spears Conversation 1"] = {
199133,
},
["Creeping Doom / Pinning Spears Conversation 2"] = {
199134,
},
["Creeping Doom / Pinning Spears Conversation 3"] = {
199135,
},
["Creeping Doom / Pinning Spears Conversation 4"] = {
199136,
},
["Petrifying Curse / Penetrating Spears Conversation 1"] = {
199137,
},
["Petrifying Curse / Penetrating Spears Conversation 2"] = {
199138,
},
["Petrifying Curse / Penetrating Spears Conversation 3"] = {
199139,
},
["Petrifying Curse / Penetrating Spears Conversation 4"] = {
199140,
},
["Bucking Charge"] = {
199146,
},
["Barbarian"] = {
199148,
280745,
280746,
},
["Adam's Hunter's Mark Invisible Camera"] = {
199149,
},
["Jagganoth Smash"] = {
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
["Piercing Horns"] = {
199151,
},
["Inherently Unstable"] = {
199152,
},
["Seeds of Doom"] = {
199153,
},
["Stinging Swarm"] = {
199155,
199157,
201733,
291421,
313988,
313989,
438677,
438687,
438708,
441641,
448663,
448672,
448673,
450728,
452230,
452231,
452233,
456252,
460041,
},
["Acidic Spear"] = {
199159,
199161,
199164,
},
["Stinging Swarm Visual"] = {
199160,
},
["Shadowy Incantations"] = {
199163,
},
["Itchy!"] = {
199168,
},
["Spiked Tongue"] = {
199176,
199178,
199187,
199335,
205417,
205418,
216910,
276314,
},
["Leap for the Throat"] = {
199179,
199182,
},
["Elerion Intro Conversation"] = {
199181,
},
["Soul Link Energize"] = {
199183,
},
["Dreadlord's Guile"] = {
199193,
},
["Shattered"] = {
199194,
282010,
339480,
344874,
},
["Summon Council/Calydus"] = {
199196,
},
["Flame-Touched"] = {
199197,
},
["Toryl's Scepter"] = {
199200,
},
["Temper Control"] = {
199201,
},
["Thirst for Battle"] = {
199202,
199203,
200847,
410311,
419602,
419603,
419604,
},
["Slaughterhouse"] = {
199204,
280747,
352998,
354788,
},
["Shadows of the Flesh"] = {
199212,
},
["Long Dark Night of the Soul"] = {
199214,
},
["Infernal Summon"] = {
199215,
199216,
234206,
234210,
235029,
},
["Drowned Vrykul"] = {
199217,
},
["Sweet Souls"] = {
199220,
199221,
386620,
386621,
},
["Unsummon Zinnin"] = {
199223,
},
["Unsummon Jubeka"] = {
199224,
},
["Heart of Stone"] = {
199227,
199230,
199233,
},
["General Trigger 10 (Target Self and Summons)"] = {
199228,
},
["Fel Fire Wall"] = {
199229,
199231,
199234,
},
["Teleport: Hub 1"] = {
199236,
},
["Trampling Slam"] = {
199237,
},
["Dreadlord Conversation"] = {
199239,
},
["Ravencrest Ghost Visual"] = {
199243,
},
["Hurling Rocks"] = {
199245,
217010,
217011,
},
["Ravenous"] = {
199246,
276000,
290705,
294187,
428750,
428751,
447412,
1306308,
},
["Leap to Safety"] = {
199247,
199248,
},
["Fatal Echoes"] = {
199257,
1260229,
},
["Driven to Madness"] = {
199259,
199260,
},
["Death Wish"] = {
199261,
331510,
},
["Tracking Quest - Stage 1 Demon Attack Complete"] = {
199262,
},
["Summon Prophet Velen"] = {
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
["Attune: 1-1a to 1-1b"] = {
199271,
},
["Attune: 1-1b to Hub 1"] = {
199272,
},
["Attune: 1-2 to Start"] = {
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
["Summon Arch Druid Hamuul Runetotem"] = {
199277,
224335,
},
["Teleport: 1-1a"] = {
199278,
},
["Renewing Brew"] = {
199279,
},
["Fel Spew"] = {
199280,
},
["Compounding Horror"] = {
199281,
199282,
231489,
},
["Teleport: 1-1b"] = {
199283,
},
["Teleport: 1-2"] = {
199285,
},
["Teleport: Hub 2"] = {
199286,
},
["Teleport: 2-1"] = {
199288,
},
["Attune Beam: Yellow"] = {
199291,
},
["Attune Beam: Green"] = {
199293,
},
["Attune Beam: Purple"] = {
199294,
},
["Teleport: Start"] = {
199295,
},
["Greater Moonstone"] = {
199296,
},
["Ysera Portal State"] = {
199299,
},
["Create Greater Legion Portal Stone"] = {
199300,
},
["Activate Greater Portal"] = {
199301,
222032,
},
["Demon Hunter Glide State"] = {
199303,
},
["Birth Whelpling"] = {
199304,
},
["Shark!"] = {
199306,
199308,
199314,
199315,
262541,
262542,
262543,
262544,
},
["Summon Whirlwind"] = {
199307,
211461,
},
["Command: Attack!"] = {
199311,
},
["Hatch Whelpling"] = {
199313,
},
["Archive Boss Death"] = {
199317,
},
["Unsummon Council"] = {
199319,
},
["Divine Vision"] = {
199324,
},
["Unbound Freedom"] = {
199325,
305394,
},
["Very Sinister Strike"] = {
199327,
},
["Cleanse the Weak"] = {
199330,
199360,
199427,
228473,
236184,
},
["Enslave Beshtal"] = {
199336,
},
["Intro Conversation 2"] = {
199353,
225432,
},
["Intro Conversation 3"] = {
199354,
225433,
},
["Stage 1 Port"] = {
199358,
225152,
},
["Quick Chop"] = {
199361,
},
["Grabbing Rabbit"] = {
199363,
},
["Coalescing Mists"] = {
199364,
},
["Shroud of Mist"] = {
199365,
214478,
},
["Way of the Mistweaver"] = {
199366,
},
["Protection of Shaohao"] = {
199367,
},
["Legacy of the Ravencrest"] = {
199368,
},
["Souls of the Damned"] = {
199369,
216463,
216721,
216722,
216724,
244840,
},
["Extended Healing"] = {
199372,
},
["Soothing Remedies"] = {
199377,
},
["Souls of the Damned Driver"] = {
199378,
231100,
},
["Infusion of Life"] = {
199380,
},
["Summon Ranger Orestes Guardian"] = {
199381,
},
["Enraging Roar"] = {
199382,
},
["Spirit Tether"] = {
199384,
199387,
199391,
},
["Earthshaking Roar"] = {
199385,
199389,
218587,
},
["Mourner Transform"] = {
199386,
},
["Fleeting Embrace"] = {
199388,
},
["Snow Trail"] = {
199390,
},
["Barrel Callout Convo"] = {
199392,
},
["Crush Smash"] = {
199394,
199410,
199414,
199462,
199467,
199504,
199505,
},
["Mylra"] = {
199395,
},
["March of Progress"] = {
199398,
},
["Portal Arrive Conversation"] = {
199399,
224948,
},
["Leaders Funeral Intro Mourning Conversation"] = {
199400,
},
["Fel Furnace"] = {
199402,
254402,
},
["Spiked Tongue Check Auras"] = {
199403,
},
["Absorb Charge"] = {
199404,
},
["Affliction"] = {
199405,
223296,
226494,
278860,
},
["Demonology"] = {
199406,
223301,
226497,
},
["Treasures of Suramar"] = {
199416,
},
["Design: Deadly Eye of Prophecy"] = {
199417,
},
["Design: Quick Dawnlight"] = {
199418,
},
["Design: Masterful Shadowruby"] = {
199419,
},
["Holy Ritual"] = {
199422,
199423,
},
["Pure of Heart"] = {
199424,
210540,
},
["Fel Ritual"] = {
199426,
199438,
252496,
},
["Luminescence"] = {
199428,
199435,
355575,
556606,
},
["High Elf Corpse RP Finished"] = {
199434,
},
["Teleport: 2-2"] = {
199436,
},
["Teleport: 2-3"] = {
199437,
},
["Conversation: Arrival at Moonglade"] = {
199439,
},
["Deadwind Harvester"] = {
199440,
216708,
},
["Avenging Light"] = {
199441,
199443,
},
["Temporal Dissonance"] = {
199442,
},
["Jace Exit Conversation"] = {
199444,
},
["Mind Trauma"] = {
199445,
247776,
247777,
},
["Ultimate Sacrifice"] = {
199450,
199452,
},
["Driftwalk"] = {
199451,
},
["Drift Leap"] = {
199453,
},
["Blessed Hands"] = {
199454,
},
["Blessing of Glory"] = {
199455,
},
["Spreading the Word"] = {
199456,
},
["Throndyr's Bonfire Helper"] = {
199459,
},
["Li Li's Kite"] = {
199463,
199464,
202474,
202475,
311877,
},
["Windwalker Fly Home"] = {
199468,
},
["Leaping Retreat"] = {
199470,
199474,
199551,
373946,
},
["Wrath of Consumption"] = {
199472,
199646,
337128,
337130,
387065,
387066,
},
["Throndyr's Pyre Flame"] = {
199473,
},
["Shoulderl Charge Cancel Aura"] = {
199478,
},
["Psychic Link"] = {
199484,
199486,
},
["Essence of the Mists"] = {
199485,
},
["Dreamweave"] = {
199488,
},
["Jace Intro Conversation"] = {
199489,
},
["Launch The Demons Among Us"] = {
199491,
},
["Ping Jaina for Exit"] = {
199496,
200110,
},
["Take the Fists of the Heavens"] = {
199499,
199500,
199501,
200107,
},
["Al'burq"] = {
199502,
224657,
},
["Drift Charge"] = {
199503,
},
["Spreading The Word: Protection"] = {
199507,
},
["Spreading The Word: Freedom"] = {
199508,
},
["Improved Traps"] = {
199518,
343247,
},
["Knight's Wrath"] = {
199521,
},
["Farstrider"] = {
199523,
199564,
},
["Knight's Valor"] = {
199524,
213613,
},
["Design: Chatterstone"] = {
199526,
},
["True Aim"] = {
199527,
199803,
338652,
},
["One with the Pack"] = {
199528,
},
["Killer Cobra"] = {
199532,
201422,
},
["Aspect of the Beast - NYI"] = {
199533,
},
["Begin Examining High Elf Corpse, Send Event and Fire Spell"] = {
199534,
},
["Misha, Charge! - NYI"] = {
199535,
},
["Bird of Prey - NYI"] = {
199538,
},
["Charge of the Crusader"] = {
199540,
},
["Steed of Glory"] = {
199542,
199544,
199545,
},
["Teleport: The Dreamgrove"] = {
199549,
204983,
},
["Can See Outdoor Genn"] = {
199550,
},
["Charged Nova"] = {
199554,
},
["Demon Attack Client Scene"] = {
199555,
225500,
225644,
226700,
226847,
},
["Brutal Attacks"] = {
199556,
199557,
},
["Disengage End"] = {
199558,
},
["Summon Kite"] = {
199559,
266200,
267038,
},
["Sense of Injustice"] = {
199561,
199566,
},
["Start Karazhan Scenario"] = {
199562,
},
["Mists of Life"] = {
199563,
199565,
388548,
},
["Dark Obliteration"] = {
199567,
241672,
},
["Devastate Protocol"] = {
199571,
199580,
},
["Dancing Mists"] = {
199573,
388701,
},
["Hallucinations"] = {
199579,
203152,
203382,
203515,
203516,
280752,
},
["Demon Hunting"] = {
199585,
},
["Whirlpool of Souls"] = {
199589,
199594,
199595,
199596,
},
["Might of the Brutal Siege"] = {
199590,
},
["Might of the Rocky Cliffs"] = {
199591,
},
["Might of the Black Storm"] = {
199592,
},
["Might of the Screaming Abyss"] = {
199593,
},
["Design: Saber's Eye"] = {
199597,
},
["Conversation: Meet Arch Druid"] = {
199599,
},
["Buried Treasure"] = {
199600,
},
["Skull and Crossbones"] = {
199603,
},
["The Invasion Begins: Silent Assist - 02 Ping"] = {
199610,
},
["Ghostly Visions"] = {
199612,
199616,
200885,
},
["Fade In"] = {
199613,
241195,
453970,
},
["Bond of Kings"] = {
199614,
199620,
199621,
199622,
},
["Assault on Mardum: Fel Spreader Fel Explosion"] = {
199617,
},
["Guard Demon Transform"] = {
199623,
199635,
199637,
199639,
222311,
},
["Mod Scale 15%"] = {
199624,
},
["Devouring"] = {
199629,
199705,
330854,
},
["Damage Self 10%"] = {
199630,
},
["Ping Revil"] = {
199631,
199734,
},
["Feral"] = {
199649,
201403,
223258,
226747,
226774,
287224,
347840,
},
["Weapons of Legend: Player Choice"] = {
199653,
},
["Dummy AOE Rat Alert"] = {
199655,
},
["Create Greater Stone Fragments"] = {
199659,
},
["Kill Credit: \"One Small step for Magic\" Ritual Complete"] = {
199660,
},
["Forge FX"] = {
199664,
},
["Blessings of Yu'lon"] = {
199665,
199668,
199671,
210110,
},
["Light Em Up"] = {
199666,
},
["Wicked Dagger"] = {
199674,
},
["Tower Destroyed 2"] = {
199675,
218619,
224903,
224904,
},
["Tower Destroyed 3"] = {
199676,
224905,
},
["Arganoth Lands Conversation"] = {
199677,
},
["Thunder's Fury"] = {
199681,
},
["Shattered Ashbringer"] = {
199684,
},
["Force Add Advert"] = {
199688,
199692,
199716,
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
["The Adventure Continues - Quest Complete"] = {
199696,
},
["Follower: Li Li Stormstout"] = {
199697,
},
["Trapper Stuns Player"] = {
199698,
},
["Trapper Triggers Stun"] = {
199702,
},
["Their Numbers Are Legion: Fel Beam"] = {
199707,
},
["Their Numbers Are Legion: Fel Beam 001"] = {
199708,
},
["Teleport: Wyrmrest Temple"] = {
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
["Lava Weapon Equipped Passive"] = {
199715,
},
["Force Add Brain"] = {
199717,
224949,
250785,
},
["Move to Varian Conversation"] = {
199718,
},
["Shroud of Winter"] = {
199719,
214975,
228579,
359011,
372114,
372115,
},
["Decomposing Aura"] = {
199720,
199721,
228581,
232352,
},
["Crypt Fever"] = {
199722,
},
["Life and Death"] = {
199723,
288855,
},
["Pandemic"] = {
199724,
199799,
},
["Unruly Yell"] = {
199726,
},
["Taking..."] = {
199728,
203480,
213015,
},
["Choke Revil"] = {
199735,
},
["Runic Wardstone"] = {
199739,
199769,
},
["Call Ancestor"] = {
199741,
200969,
},
["Parley"] = {
199743,
471798,
473459,
},
["Ancestor's Might"] = {
199747,
},
["Nightmare Bindings"] = {
199752,
222687,
},
["Ulthalesh Dropped"] = {
199756,
199771,
},
["Burning Fel"] = {
199758,
199760,
199761,
199773,
222902,
1297667,
},
["Examining Tome"] = {
199759,
},
["[DNT] Literally Jurassic Ping"] = {
199763,
},
["Trap Soul"] = {
199764,
199766,
},
["Power Attack"] = {
199772,
},
["Drain Soul Base"] = {
199781,
},
["Fly to Tirisfal Glades"] = {
199782,
199793,
199794,
},
["Design: Dawnlight Band"] = {
199783,
},
["Design: Prophetic Band"] = {
199784,
},
["Design: Maelstrom Band"] = {
199785,
},
["Conduit"] = {
199787,
272450,
272451,
1214153,
1214154,
1214219,
1253625,
1253637,
1253654,
1253656,
1266599,
1270600,
1292463,
1302550,
},
["Fade to Emerald Dream"] = {
199790,
199791,
200640,
206552,
206553,
},
["Arcane Rune"] = {
199792,
200480,
200483,
200629,
221769,
228518,
254082,
386493,
},
["I am the Weapons of Storm"] = {
199795,
},
["Ursoc's Lair: Spawn Scenario"] = {
199796,
},
["Protective Orb"] = {
199797,
},
["Energy Bar"] = {
199800,
338726,
429974,
442274,
470364,
1310147,
},
["Shaohao's Mists of Wisdom"] = {
199806,
199875,
199877,
199878,
199879,
199880,
199881,
199882,
},
["Blink Strikes"] = {
199809,
199810,
199811,
199812,
199864,
},
["Ursoc's Lair: Stage 1 Conversation"] = {
199821,
},
["Psyfiend"] = {
199824,
211522,
},
["Fel Spirit"] = {
199829,
199831,
199836,
},
["Ursoc's Lair: Scenario Credit"] = {
199830,
},
["Always Unsheathed"] = {
199832,
},
["Activation Rune"] = {
199840,
},
["Dummy Interact"] = {
199841,
275333,
},
["Reverse Cast"] = {
199843,
200467,
391336,
412385,
},
["Glacial Spike!"] = {
199844,
1222865,
},
["Psyflay"] = {
199845,
400572,
},
["Cancel Da-Nel"] = {
199846,
},
["Massive Whomp"] = {
199848,
},
["Lingering Insanity"] = {
199849,
},
["Reaper of Souls"] = {
199853,
288307,
440002,
469172,
},
["San'layn"] = {
199855,
},
["Phase Change Conversation 1"] = {
199857,
},
["Phase Change Conversation 2"] = {
199858,
},
["Retrieving the Weapons of Storm"] = {
199859,
199860,
199862,
199863,
},
["Arcane Fortification"] = {
199861,
199865,
},
["Helmet"] = {
199867,
246839,
266932,
},
["Credit - Scenario Complete"] = {
199868,
200229,
},
["Runic Absorption"] = {
199871,
},
["Warm Up For Shadow Priest Acquisition Scenario"] = {
199874,
},
["Lightning Unbound"] = {
199884,
199886,
},
["The Mists of Sheilun"] = {
199887,
199888,
199894,
},
["Meet with Khadgar Credit"] = {
199889,
},
["Boost 2.0 - UI Call - Unhighlight Spells"] = {
199891,
},
["Ursoc's Lair: Wave 1 Conversation"] = {
199897,
},
["Ursoc's Lair: Wave 2 Conversation"] = {
199898,
},
["Ursoc's Lair: Wave 3 Conversation"] = {
199899,
},
["Ursoc's Lair: Wave 4 Conversation"] = {
199900,
},
["Ursoc's Lair: Wave 5 Conversation"] = {
199901,
},
["Ursoc's Lair: Wave 6 Conversation"] = {
199902,
},
["Ursoc's Lair: Wave 7 Conversation"] = {
199903,
},
["Ursoc's Lair: Stage 4.1 Conversation"] = {
199904,
},
["Ursoc's Lair: Stage 4.3 Conversation"] = {
199906,
},
["Ursoc's Lair: Stage 4.5 Conversation"] = {
199909,
},
["Malfurion Escapes Conversation 1"] = {
199912,
},
["Generic Camera Scene With Text"] = {
199913,
397379,
463887,
},
["Nature's Dominance"] = {
199922,
},
["Holy FX"] = {
199932,
},
["7.0 Zone Intro - Highmountain"] = {
199942,
},
["Eye of Azshara"] = {
199944,
},
["Shadow Empowered"] = {
199951,
},
["Retrieving the Claws of Ursoc"] = {
199953,
199963,
},
["Bane of Fragility"] = {
199954,
},
["Conversation - Khadgar Walks Up Stairs"] = {
199955,
},
["Nether Venom"] = {
199956,
200024,
200036,
200040,
},
["Billboard"] = {
199958,
199959,
},
["Retrieving The Claws of Ursoc"] = {
199960,
},
["Conversation - Summoned Khadgar Part 2 - Alliance"] = {
199961,
},
["Conversation - Summoned Khadgar Part 2 - Horde"] = {
199962,
},
["Grant Design: Sorcerous Shadowruby Pendant"] = {
199968,
},
["Grant Design: Blessed Dawnlight Medallion"] = {
199970,
},
["Improved Health Funnel"] = {
199973,
199998,
},
["Grant Design: Twisted Pandemonite Choker"] = {
199974,
},
["Grant Design: Subtle Shadowruby Pendant"] = {
199975,
},
["Grant Design: Tranquil Necklace of Prophecy"] = {
199976,
},
["Grant Design: Vindictive Pandemonite Choker"] = {
199977,
},
["Intra-Dalaran Wormhole"] = {
199978,
199981,
209230,
},
["Grant Design: Sylvan Maelstrom Amulet"] = {
199979,
},
["Pilot Cannon"] = {
199980,
},
["Grant Design: Intrepid Necklace of Prophecy"] = {
199982,
},
["Grant Design: Ancient Maelstrom Amulet"] = {
199983,
},
["Grant Design: Righteous Dawnlight Medallion"] = {
199984,
},
["Grant Design: Bloodthirsty Furystone Gorget"] = {
199987,
},
["Grant Design: Grim Furystone Gorget"] = {
199988,
},
["Stop Channeling"] = {
199989,
199990,
},
["Design: Class Necklace"] = {
199991,
},
["Fel Cannonball"] = {
199993,
200009,
203701,
203702,
234463,
234523,
234527,
234546,
234549,
241320,
241325,
242051,
},
["Portal Malfunction"] = {
199994,
234815,
},
["Larry Temp"] = {
199995,
},
["Walk with Khadgar Credit"] = {
199996,
},
["Ticks Cosmetic"] = {
199997,
199999,
200000,
},
["Blur of Shadows"] = {
200002,
200003,
},
["Portal Surge"] = {
200005,
200104,
200353,
},
["Fel Annihilation"] = {
200006,
200007,
200008,
},
["Summoned Khadgar Part 2 Conversation Selector"] = {
200013,
},
["Grab Zelifrax"] = {
200016,
200017,
200018,
},
["Conversation - Violet Citadel Leaders"] = {
200019,
},
["Spoils Visuals"] = {
200020,
},
["Camera Shake - Very Large"] = {
200021,
208454,
234539,
},
["Summon Wormgut"] = {
200022,
},
["Beacon of Virtue"] = {
200025,
},
["Corrosive Trail"] = {
200031,
200034,
200037,
200042,
200043,
},
["Summon Jailer"] = {
200032,
200038,
200039,
202115,
209260,
},
["Imprisoned"] = {
200033,
353446,
361880,
1224572,
1237836,
1237838,
1237843,
},
["Holy Dampening Field"] = {
200035,
},
["Cancel Wormgut"] = {
200044,
},
["Mobilizing for War- Abandon"] = {
200045,
},
["Wardstone Activation"] = {
200047,
},
["Apocalyptic Nightmare"] = {
200050,
200067,
204502,
221062,
221063,
221068,
221267,
221268,
431587,
431588,
},
["Eye of Azzorok"] = {
200060,
},
["Summon Reaves"] = {
200061,
200246,
},
["Arcane FX"] = {
200065,
},
["Blood"] = {
200079,
223175,
226514,
412067,
412073,
1245001,
1245012,
1245053,
1245965,
1245969,
1245971,
1253221,
},
["Unholy"] = {
200080,
223193,
226516,
},
["Teleport: The Dreamway"] = {
200083,
200085,
204960,
205045,
206989,
433913,
},
["Conversation - Ritual Announce"] = {
200089,
},
["The Dead And The Damned"] = {
200094,
},
["Extracting Heart"] = {
200095,
},
["Listen to the Council of Six Credit"] = {
200097,
},
["Sacrifice Soul"] = {
200099,
200105,
},
["Massive Bite"] = {
200100,
},
["Borrowed Souls"] = {
200101,
},
["Player Listening to Leaders"] = {
200102,
202552,
228893,
},
["Bloody Wound"] = {
200103,
231999,
},
["Ranger's Net"] = {
200108,
206755,
},
["Mysterious Book"] = {
200109,
231937,
},
["Apocalyptic Fire"] = {
200111,
},
["Teleport To Shore"] = {
200112,
234325,
234328,
},
["Take Maw of the Damned"] = {
200114,
200134,
200136,
200143,
201206,
},
["Teleport: Ursoc's Den"] = {
200117,
},
["Cosmetic - Dalaran Portal"] = {
200127,
},
["Trail of Light"] = {
200128,
234946,
},
["Summon Infernal Protector"] = {
200129,
},
["Sound Test Object Spell"] = {
200137,
},
["Meet the Envoy Credit"] = {
200138,
},
["Conversation - Kirin Tor Envoy"] = {
200141,
},
["Grizzly Hills: Lea Arrival Conversation"] = {
200147,
},
["Design: Jeweled Lockpick"] = {
200151,
},
["Maw of the Damned"] = {
200152,
205138,
},
["Teleport: Shrine of Ursoc"] = {
200164,
},
["Conversation - Player Enters First Area"] = {
200165,
},
["Kill Credit: Relic of Ursoc"] = {
200168,
},
["Debris Falls 01"] = {
200169,
203006,
},
["First Arcanist's Token"] = {
200170,
},
["Debris Falls 02"] = {
200173,
},
["Felsaber"] = {
200175,
200176,
},
["Shadow Wall"] = {
200181,
241598,
241937,
},
["Festering Rip"] = {
200182,
440084,
},
["Apotheosis"] = {
200183,
},
["Assign Credit, Despawn Target"] = {
200184,
},
["Durotar Zone Aura"] = {
200187,
},
["Nightmare Ichor"] = {
200188,
200190,
200191,
212854,
},
["Recycle"] = {
200193,
200355,
205775,
209157,
},
["Bane Nova"] = {
200194,
},
["Summon Messenger"] = {
200197,
},
["Censure"] = {
200199,
},
["Auto-Hammer Mode"] = {
200204,
200205,
},
["[DNT] Pearl Throw"] = {
200207,
},
["Brackwater Blast"] = {
200208,
201397,
},
["Guardian Angel"] = {
200209,
345108,
345201,
440151,
},
["Failure Detection Mode"] = {
200210,
200211,
414476,
},
["Fireworks Display Mode"] = {
200212,
200214,
367411,
},
["Snack Distribution Mode"] = {
200215,
200216,
367415,
},
["Bling Mode"] = {
200217,
200218,
367412,
},
["Piloted Combat Mode"] = {
200219,
200220,
203465,
203466,
},
["Wormhole Generation Mode"] = {
200221,
200222,
},
["Thermal Anvil Mode"] = {
200223,
200225,
},
["The Call To War"] = {
200226,
},
["Tangled Web"] = {
200227,
200230,
200237,
200251,
200284,
200288,
248588,
248590,
248591,
248592,
},
["Summon Occulus"] = {
200228,
},
["Monkey Test Visual - Primal Rage"] = {
200236,
},
["Feed on the Weak"] = {
200238,
214224,
214229,
},
["Monkey Test Visual - Bubble Shield"] = {
200240,
},
["Monkey Test Visual - Electrocute"] = {
200241,
},
["Greater Stealth"] = {
200244,
200544,
217930,
},
["Baron Silver Summon Felguard"] = {
200245,
},
["Uncontrolled Fire"] = {
200249,
200250,
},
["\"Learn the Fate of the Horde\" Credit"] = {
200252,
200253,
},
["Accepting Felsaber Gift"] = {
200255,
},
["Phased Explosion"] = {
200256,
219534,
235836,
},
["Coming Soon"] = {
200259,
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
["Summon Arcane Minion"] = {
200260,
230931,
231261,
235834,
},
["Bonebreaking Strike"] = {
200261,
},
["Take Thas'dorah"] = {
200262,
200264,
200267,
200269,
},
["Turret Channel Aura"] = {
200266,
203193,
},
["Turret Shot"] = {
200268,
203192,
},
["Crate Up Jabrul"] = {
200270,
},
["Disentanglement"] = {
200272,
233673,
253505,
},
["Accept Hitting the Books Quest Credit"] = {
200275,
},
["Conversation - Citadel Khadgar"] = {
200276,
},
["Disentanglement Effect"] = {
200277,
233674,
},
["Ping Khadgar for Exit"] = {
200278,
},
["Thas'dorah"] = {
200279,
},
["Mail Jabrul"] = {
200280,
},
["Attune: Start to Finale"] = {
200281,
},
["Teleport: Start to Finale"] = {
200283,
},
["Open Up Crate"] = {
200286,
},
["Growing Paranoia"] = {
200289,
},
["Amplify Afflictions"] = {
200290,
},
["Knife Dance"] = {
200291,
200325,
235823,
235824,
241064,
241065,
},
["Deft Touch"] = {
200293,
},
["Lasting Affliction"] = {
200295,
},
["Expel the Darkness"] = {
200296,
},
["Blessings of the Silver Hand"] = {
200298,
},
["Knight of the Silver Hand"] = {
200302,
211422,
},
["Shapemender"] = {
200308,
236245,
236248,
236303,
236310,
236311,
236312,
},
["Shapemender Effect"] = {
200310,
},
["Templar of the Light"] = {
200311,
},
["Portal-Spawned Demon Visual"] = {
200312,
},
["Shock Treatment"] = {
200315,
},
["Justice through Sacrifice"] = {
200316,
},
["Molten Charskin"] = {
200318,
},
["Focused Healing"] = {
200326,
},
["Overwhelming Terror"] = {
200329,
241021,
241030,
},
["Telemancer's Trap"] = {
200330,
296202,
296204,
301204,
301209,
},
["Cat Vanish"] = {
200334,
},
["Always Unsheathed, Just Right Hand"] = {
200336,
},
["_Boost 2.0 - Despawn All"] = {
200337,
},
["Improved Demonic Empowerment"] = {
200339,
},
["Demonic Resilience"] = {
200340,
389590,
1266307,
},
["Die Over 10 Seconds"] = {
200342,
},
["Jabrul in Shop"] = {
200346,
},
["Bellowing Flame"] = {
200350,
},
["Demonic Charge"] = {
200352,
253036,
253037,
253040,
},
["Induced Paranoia"] = {
200359,
},
["Rotate Up"] = {
200360,
},
["Rotate Down"] = {
200361,
},
["Rotate Left"] = {
200362,
},
["Rotate Right"] = {
200363,
},
["Exit Jewelcutting Device"] = {
200365,
},
["Crystal Blocker"] = {
200367,
},
["Earthquake Camera Shake 10s"] = {
200368,
208447,
227997,
242604,
},
["Hell Lash"] = {
200371,
},
["Hellish"] = {
200372,
},
["Vindicator"] = {
200373,
200376,
},
["Fight Banter Conversation 01"] = {
200375,
},
["Tracking Quest - W1 - Intro to Illidari Complete"] = {
200377,
228347,
},
["Fight Banter Conversation 02"] = {
200380,
},
["Prosperity"] = {
200383,
},
["Rain of Imps"] = {
200393,
200394,
200398,
},
["Reinforced Fur"] = {
200395,
393618,
},
["Ursoc's Endurance"] = {
200399,
280013,
280161,
280165,
393611,
},
["Wildflesh"] = {
200400,
},
["Bull-headed"] = {
200401,
},
["Perpetual Spring"] = {
200402,
},
["Clear Vendor Record"] = {
200403,
},
["Protection of the Light"] = {
200407,
220073,
220103,
220108,
},
["Design: JewelCraft"] = {
200410,
},
["Bestial Fortitude"] = {
200414,
},
["Sharpened Instincts"] = {
200415,
},
["Totem Surge"] = {
200416,
},
["Foul Fel"] = {
200417,
200420,
250302,
250303,
},
["The Light Saves"] = {
200421,
200423,
211426,
},
["Summon Wisp Vehicle"] = {
200427,
},
["Protection of Tyr"] = {
200430,
211210,
},
["Oculeth Talking Head 01"] = {
200432,
},
["Moonkin's Gift"] = {
200433,
},
["Savage Stomp"] = {
200436,
200437,
203916,
203917,
204562,
204563,
220959,
220961,
247106,
1258288,
},
["Vicious Bites"] = {
200440,
},
["Electrofied"] = {
200445,
},
["Corrupting Torment"] = {
200448,
},
["Right to Bear Arms"] = {
200450,
},
["Spellstone"] = {
200451,
212225,
},
["Legion Healthstone"] = {
200452,
},
["Gut Hare"] = {
200454,
},
["Valendrel Quest Credit"] = {
200456,
},
["Capture Hare"] = {
200457,
},
["Test Force Cast (JAK)"] = {
200458,
},
["Hellfire Cannons Periodic 2"] = {
200462,
224958,
},
["Hellfire Cannons Periodic 3"] = {
200464,
224960,
},
["Fel Crack"] = {
200465,
224907,
},
["Sonic Environment Enhancer"] = {
200466,
210413,
210437,
210563,
210624,
225005,
225006,
},
["Recalibrating"] = {
200468,
200469,
299065,
300759,
303521,
},
["Activating Rune"] = {
200471,
259788,
259800,
259801,
259802,
},
["Shadow Wing"] = {
200472,
218451,
},
["Power of the Silver Hand"] = {
200474,
200656,
200657,
},
["Mod Scale 25%"] = {
200477,
220520,
},
["Mod Scale 50%"] = {
200478,
247070,
},
["Second Sunrise"] = {
200482,
278074,
431474,
456766,
},
["Wait Here"] = {
200484,
200593,
},
["Create Imitation Deadly Deep Amber"] = {
200485,
},
["Create Imitation Quick Azsunite"] = {
200486,
},
["Create Imitation Masterful Queen's Opal"] = {
200487,
},
["Dreadstalker Frenzy"] = {
200489,
},
["Abyss Howl"] = {
200498,
},
["Improved Chaos Bolt"] = {
200501,
456951,
},
["Anguished Soul"] = {
200502,
200510,
204455,
204456,
208102,
253628,
},
["Oculeth Talking Head 02"] = {
200505,
},
["Swamp Breath"] = {
200507,
},
["Conversation: Kipp's Story"] = {
200508,
},
["Anguished Souls"] = {
200511,
202606,
202607,
202608,
202609,
203697,
203698,
203699,
203700,
203789,
203792,
203918,
204457,
242034,
242035,
242036,
253627,
253629,
1259235,
},
["Bloody Paws"] = {
200515,
214995,
},
["Ion Cannon"] = {
200520,
},
["Inferno Axe"] = {
200525,
},
["Conversation: Kobold Guards"] = {
200534,
},
["Offer Scythe"] = {
200537,
},
["Blood Splat"] = {
200539,
200553,
267231,
317935,
},
["Stab Valorn"] = {
200543,
},
["Bane of Havoc"] = {
200546,
200548,
461917,
},
["Activate Beacon"] = {
200547,
200556,
229400,
307953,
},
["Valorn Death"] = {
200558,
},
["Licking Wounds"] = {
200561,
},
["Collect Credit: Animal Bits"] = {
200563,
},
["Awake"] = {
200566,
235595,
},
["Crescent Burn"] = {
200567,
},
["Summon Fly-In Creatures"] = {
200569,
},
["Blazing Blade"] = {
200570,
200573,
403594,
},
["Weapon Trail Test"] = {
200577,
},
["Kill Credit: Mom'zula"] = {
200578,
},
["Maddening Roar"] = {
200580,
304101,
357503,
},
["Speak with Ardonu"] = {
200581,
},
["Oculeth Talking Head 03"] = {
200583,
},
["Teleport: Start (From Drift)"] = {
200584,
},
["Boost 2.0 [Mage] - Reduce Cooldowns - Blink, Frost Nova"] = {
200585,
},
["Festering Swipe"] = {
200589,
357505,
},
["Title Intro: Ursoc's Lair"] = {
200590,
},
["Open Fel Portal"] = {
200597,
},
["Oculeth Talking Head 04"] = {
200601,
},
["Oculeth Talking Head 05"] = {
200602,
},
["Oculeth Talking Head 06"] = {
200606,
},
["Oculeth Talking Head 07"] = {
200607,
},
["Cloud Cosmetics"] = {
200610,
},
["Portal Cosmetics"] = {
200611,
},
["Camera Cosmetics"] = {
200613,
215855,
},
["Fel Resonance"] = {
200615,
},
["Frantic Rip"] = {
200620,
357827,
},
["Start Credit: Relief for Parim"] = {
200622,
},
["Zone Fly In - Master"] = {
200624,
},
["Enormous Bite"] = {
200626,
},
["Empowering Fel"] = {
200627,
200634,
},
["Attract Fireflies"] = {
200628,
},
["Unnerving Screech"] = {
200630,
200631,
},
["Dark Rage"] = {
200632,
},
["Valhallas - From Hunting Ground"] = {
200633,
},
["Magma Sculptor"] = {
200637,
200641,
},
["Poppy Aroma"] = {
200645,
},
["Unholy Mutation"] = {
200646,
201934,
222372,
222393,
},
["Assault on Mardum: Destroying Fel Spreader 02"] = {
200649,
},
["Adam's Hunter's Mark Aura Random"] = {
200650,
},
["Tyr's Deliverance"] = {
200652,
200653,
200654,
214855,
1241275,
},
["Star Shower"] = {
200658,
204383,
204402,
204407,
213629,
213631,
213632,
213635,
278117,
278118,
278120,
278121,
327374,
417790,
417793,
417795,
424617,
424679,
424680,
440440,
440445,
1299372,
1299375,
1299376,
},
["Slimy Spit"] = {
200661,
},
["Spider Form"] = {
200666,
},
["Crystal Cracked"] = {
200672,
227168,
},
["Turn Cancels Bug"] = {
200676,
},
["Cosmetic - Random 7XP Fel Ground Crack A01 or A02 [scale x0.50]"] = {
200681,
},
["Nightmare Toxin"] = {
200684,
},
["Shattered Visage"] = {
200689,
200691,
200692,
200696,
200701,
200702,
},
["Commendation of the Avengers of Hyjal"] = {
200706,
},
["Commendation of Baradin's Wardens"] = {
200707,
},
["Commendation of the Dragonmaw Clan"] = {
200708,
},
["Commendation of the Guardians of Hyjal"] = {
200709,
},
["Commendation of Hellscream's Reach"] = {
200710,
},
["Commendation of the Ramkahen"] = {
200711,
},
["Commendation of The Earthen Ring"] = {
200712,
},
["Commendation of Therazane"] = {
200713,
},
["Commendation of the Wildhammer Clan"] = {
200714,
},
["Voidstep"] = {
200718,
200719,
236993,
236994,
287275,
473215,
473293,
473294,
473295,
1223157,
1227299,
1227355,
1227359,
1227361,
1237205,
1239520,
1239526,
},
["Molten Crash"] = {
200723,
200732,
217353,
217357,
241900,
241903,
241904,
247673,
247674,
337552,
},
["Celestial Downpour"] = {
200726,
},
["Boost 2.0 [Mage|Frost] - Advanced Combat A - Watcher"] = {
200727,
},
["Mark of Mom'zula"] = {
200730,
},
["Summon Mom'zula's Hunter"] = {
200731,
},
["Airborne Irritant"] = {
200733,
},
["Glide (TEST)"] = {
200734,
},
["Spider Scene"] = {
200735,
},
["Choose Special"] = {
200736,
},
["Glide (TEST, FOTF)"] = {
200737,
},
["Fel Weaving"] = {
200748,
200750,
},
["Activating Specialization"] = {
200749,
218386,
300166,
},
["Lob Poison"] = {
200751,
224453,
},
["Hidden No More: Eye Beam 01 [Female]"] = {
200754,
},
["Volatile Minion"] = {
200756,
},
["Explosive Minion"] = {
200757,
},
["Gloomblade"] = {
200758,
246332,
1269214,
1269669,
},
["Soothing Darkness"] = {
200759,
393970,
393971,
},
["Ground Roots"] = {
200760,
},
["Deactivation"] = {
200763,
200774,
},
["Vile Pollination"] = {
200764,
200766,
},
["Challenge Odyn"] = {
200765,
227299,
},
["Propelling Charge"] = {
200768,
200769,
200770,
200771,
},
["Stolen Mana Shield"] = {
200773,
},
["Nightborne Spellblade"] = {
200777,
200779,
},
["Tangled Shadow"] = {
200778,
},
["Expanded Technique"] = {
200780,
},
["Demon Spit"] = {
200782,
200783,
},
["\"Drink\" Ancient Potion"] = {
200784,
},
["Zombify"] = {
200787,
202888,
210128,
},
["Arcane Activation"] = {
200790,
},
["Mount Gilnean Gryphon (Tess)"] = {
200791,
},
["Nightborne Staff"] = {
200794,
200795,
},
["Nightborne Shield"] = {
200796,
200797,
200823,
},
["Doug Test - Eye Beam"] = {
200798,
},
["Fly to the Wandering Isle"] = {
200799,
217818,
},
["Wooden"] = {
200807,
},
["Cata Timewalking Marker"] = {
200811,
200812,
1214533,
},
["Blood Claws"] = {
200814,
200815,
},
["Rotting Earth"] = {
200817,
200822,
},
["Twin Moonfire"] = {
200818,
372567,
},
["Viny Grasp"] = {
200826,
},
["Tortured Souls"] = {
200827,
200828,
200830,
},
["Plea"] = {
200829,
},
["Convo - Marksman - Orestes Dies"] = {
200832,
},
["Nightmare Images"] = {
200833,
200834,
},
["Weeping Angel Area Trigger"] = {
200835,
254191,
},
["Weeping Angel Effect"] = {
200837,
},
["Feed Basilisk"] = {
200842,
},
["Boost 2.0 [Mage|Fire] - Advanced Combat B - Use Hot Streak Timer"] = {
200843,
},
["Boost 2.0 [Mage|Frost] - Advanced Combat B - Watcher"] = {
200844,
},
["Rage of the Valarjar"] = {
200845,
},
["Orestes Torvis"] = {
200848,
},
["Wrath and Fury"] = {
200849,
386045,
392936,
392937,
},
["Adaptive Fur"] = {
200850,
200940,
200941,
200942,
200943,
200944,
200945,
},
["Rage of the Sleeper"] = {
200851,
214844,
219432,
},
["Gory Fur"] = {
200854,
201671,
1307881,
},
["Embrace of the Nightmare"] = {
200855,
},
["Uncontrolled Rage"] = {
200856,
},
["Battle Scars"] = {
200857,
200954,
},
["Overcharge Shield"] = {
200858,
},
["Bloodcraze"] = {
200859,
273420,
273423,
273428,
393950,
393951,
},
["Unrivaled Strength"] = {
200860,
200977,
},
["Raging Berserker"] = {
200861,
},
["Console Overcharged"] = {
200862,
},
["Sense Death"] = {
200863,
200979,
},
["Summon Oculeth Guardian"] = {
200864,
},
["Maintain Summon: Oculeth Guardian"] = {
200865,
},
["Deathstone Visual"] = {
200867,
},
["Master Of The Triad"] = {
200868,
},
["Helya's Wrath"] = {
200870,
200980,
},
["Focus In Chaos"] = {
200871,
},
["Odyn's Champion"] = {
200872,
200986,
},
["Fires of Odyn"] = {
200874,
200996,
},
["Juggernaut"] = {
200875,
201009,
280731,
383290,
383292,
393967,
393968,
},
["Focus in Chaos"] = {
200876,
383485,
383486,
},
["Image Bond"] = {
200887,
},
["Demon Hunter Wings"] = {
200888,
},
["Dummy Interact Initiate- Nightfallen Valendrel"] = {
200890,
},
["Summon Jace Darkweaver"] = {
200891,
},
["Telemancer's Trap Cosmetic"] = {
200903,
},
["Sapped Soul"] = {
200904,
},
["Night Elf Statue Area Trigger"] = {
200915,
},
["Night Elf Statue Effect"] = {
200917,
},
["Fel Shield Blast"] = {
200918,
200919,
205080,
205081,
},
["The Dawning Light"] = {
200920,
},
["Dampen the Light"] = {
200923,
},
["Valendrel Quest Credit 3"] = {
200925,
},
["Send Event - Orestes Begin Death RP"] = {
200927,
},
["Summer Solstice"] = {
200928,
},
["Chaos Slash"] = {
200930,
222623,
},
["Deathstone"] = {
200932,
200957,
201248,
324346,
324365,
},
["Create Gem"] = {
200934,
212125,
212134,
212137,
398430,
},
["Spiked Bulwark"] = {
200936,
200938,
200939,
200950,
},
["Deathstone Targeting"] = {
200952,
201036,
},
["Station Follower: Li Li"] = {
200955,
},
["Stormborn"] = {
200960,
200961,
200966,
212020,
212021,
212024,
212025,
},
["Idol of Mending"] = {
200962,
200964,
200965,
},
["Kill Credit: Speak to Dorion"] = {
200967,
},
["Summon: Dorion"] = {
200973,
},
["Heat Up"] = {
200981,
308487,
},
["Valendrel death touch trigger"] = {
200982,
},
["Oculeth Fight Thwen"] = {
200983,
},
["Shadow Defense Field"] = {
200984,
},
["Explosive Eyes of Kethrazor"] = {
200987,
200998,
200999,
},
["Treasure Goblin Visual"] = {
200989,
},
["Periodic Empowerment"] = {
200991,
},
["Savage Assault"] = {
200992,
200994,
444687,
444694,
444696,
},
["Green Eyes"] = {
200995,
},
["Touch the Stars"] = {
200997,
201000,
},
["Cataclysm Timewalking Marker"] = {
201001,
},
["Slaghammer's With Ye!"] = {
201002,
201004,
201005,
},
["Warp Armor"] = {
201011,
},
["Cancel Aura: Oculeth Maintain Summon"] = {
201017,
},
["Arcane Zap"] = {
201021,
420138,
1215977,
1236263,
1249818,
1250550,
1250553,
1250555,
1277451,
1278882,
},
["Dread Blade"] = {
201026,
233403,
},
["Seeping Eyes of Kethrazor"] = {
201033,
},
["Seeping Eye of Kethrazor"] = {
201035,
},
["Well of Madness"] = {
201040,
},
["Extracting Samples"] = {
201044,
},
["Arcano-Infusion"] = {
201053,
201059,
},
["Thwen Fight Oculeth"] = {
201054,
},
["Oculeth's Bolt (Dest)"] = {
201056,
},
["Thwen Encounter Transition"] = {
201058,
},
["Frenzy Potion"] = {
201061,
},
["Bowled Over!"] = {
201062,
},
["Hyperactive"] = {
201063,
201064,
},
["Desecrating Stomp"] = {
201065,
},
["Flag Tracking Quest: Dorion Fed"] = {
201068,
},
["Lightforged Battery Cleanup"] = {
201069,
},
["Gurboggle's Gleaming Bauble"] = {
201072,
201323,
},
["Grasping Roots [NYI]"] = {
201073,
},
["Boost 2.0 [Mage] - Area Trigger - Short Cooldowns"] = {
201074,
230771,
},
["Snake Hunter (Replace)"] = {
201078,
},
["Mok'Nathal Tactics"] = {
201081,
},
["Way of the Mok'Nathal"] = {
201082,
},
["Boost 2.0 - SendEvent - Enable Area trigger"] = {
201083,
},
["Join the Party"] = {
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
["Dragonstomp"] = {
201088,
},
["Enslaved"] = {
201089,
204831,
211680,
222424,
268192,
299156,
303622,
323961,
},
["Infinite Timereaver"] = {
201098,
},
["Reignite the Wards: Demon Hunter Ward Missile"] = {
201109,
},
["Their Numbers Are Legion: Destroying Stabilizer 02 - Dummy"] = {
201111,
},
["Destroying Stabilizer"] = {
201112,
},
["Meeting With the Queen: Quest Accept"] = {
201114,
},
["Orders For Your Captains: Quest Accept"] = {
201115,
},
["Ping Lili"] = {
201116,
},
["Raging Tempest"] = {
201119,
224865,
224866,
224867,
224868,
227804,
227811,
228674,
367797,
367798,
367801,
375066,
375082,
375424,
376637,
},
["Root Burst"] = {
201123,
201129,
201145,
},
["Explosion Ping 02"] = {
201130,
},
["Thwen Death"] = {
201131,
},
["Thwen Kill Credit"] = {
201132,
},
["Ping Legion Portal"] = {
201137,
201144,
206348,
206349,
},
["Kill Credit: FTW-001 located"] = {
201154,
},
["Thwen Encounter Teleport Out"] = {
201156,
},
["Super Sticky Tar"] = {
201158,
236699,
},
["Delta Finger Laser X-treme"] = {
201159,
},
["Trigger at Health 11"] = {
201160,
},
["React - Health Over 11"] = {
201161,
},
["Trigger at Health 99"] = {
201162,
},
["Follower: Ritssyn Flamescowl"] = {
201163,
},
["React - Health Over 99"] = {
201164,
},
["Follower: Lulubelle Fizzlebang"] = {
201166,
207253,
},
["A Master Summoner"] = {
201169,
204551,
},
["Deathwing Simulator"] = {
201179,
201184,
},
["Rampant Life"] = {
201180,
201181,
201182,
201183,
},
["Fester Bloom"] = {
201185,
201186,
},
["Summon Snapper"] = {
201187,
},
["Twin Spirits"] = {
201190,
},
["Dreadburst"] = {
201191,
},
["Carrying Oculeth"] = {
201194,
225473,
},
["Carry Oculeth"] = {
201195,
},
["Shadowbind"] = {
201196,
252875,
252879,
270954,
1264041,
1264185,
1264186,
1264991,
},
["Dalaran Teleport"] = {
201197,
},
["Fast Feet"] = {
201198,
201201,
388809,
1261543,
},
["Steel Trap Expert"] = {
201199,
},
["Pick Up Oculeth"] = {
201200,
},
["Double Swing"] = {
201203,
201225,
},
["Kill Credit: \"A Desperate Journey\" Wave 1"] = {
201204,
},
["Order Hall Transition"] = {
201205,
205574,
},
["Ravenholdt Courier"] = {
201208,
},
["Summon Stormforged"] = {
201209,
201221,
},
["Don't Kill the Messenger"] = {
201212,
},
["Summon Stormforged Obliterator"] = {
201215,
},
["Hibernating Growth"] = {
201216,
},
["Kill Credit: \"A Desperate Journey\" Wave 2"] = {
201218,
},
["Crushing Claw"] = {
201219,
427670,
472544,
},
["Blood Assault"] = {
201226,
201227,
201229,
201231,
436209,
},
["Open..."] = {
201228,
210480,
},
["Hibernating Growth Timer"] = {
201230,
},
["Whirling Kicks"] = {
201233,
},
["Deliver Message"] = {
201234,
323382,
},
["Nature's Gift"] = {
201236,
424997,
425397,
426983,
426984,
426985,
},
["Elementium Squirrel Bomb"] = {
201240,
201241,
201243,
},
["Ancient Night Elf Helm"] = {
201244,
},
["Fetid Waterbolt"] = {
201245,
},
["Foul Spout"] = {
201246,
201247,
},
["Brulbash"] = {
201249,
201873,
},
["Cage Explosion"] = {
201252,
210482,
},
["Sealed Letter"] = {
201253,
201264,
214082,
},
["Collapsing Shadows"] = {
201255,
201256,
201287,
303517,
303519,
},
["Chained Wrathguard"] = {
201258,
},
["Chained Felguard"] = {
201260,
},
["7.0 Artifacts - Death Knight"] = {
201261,
223398,
226528,
},
["Chained Fel Lord"] = {
201262,
},
["Disarming..."] = {
201265,
320140,
1257119,
1264640,
1264642,
},
["Aqueous Shield"] = {
201268,
298826,
},
["Fel Spit"] = {
201269,
201299,
211310,
211311,
213594,
213595,
213596,
213597,
213598,
213599,
230063,
230065,
250776,
250777,
253387,
1214545,
},
["Blood Bomb"] = {
201272,
201273,
254153,
254154,
1275964,
1302085,
1308982,
},
["Letter Destroyed"] = {
201275,
201292,
},
["Never Leave a Knight Behind"] = {
201277,
},
["Kill Credit: \"A Desperate Journey\" Wave 3"] = {
201280,
},
["Rockhorn Stag"] = {
201284,
},
["Cavernous Roar"] = {
201289,
},
["Explosion!"] = {
201291,
423629,
462877,
464682,
},
["Watery Detonation"] = {
201293,
},
["Mistbreaker Missile"] = {
201294,
},
["Summon Screeching Fel Bat"] = {
201296,
},
["Bomb Squirrel Bomb"] = {
201302,
201303,
201305,
201311,
201313,
201443,
},
["Summon Rogg Shard"] = {
201307,
},
["Howl of the Deep"] = {
201309,
},
["Dignified"] = {
201314,
},
["Transform: Mountain Prowler"] = {
201316,
},
["Boss Reveal Scene: Shadow Priest"] = {
201321,
},
["Cancel/Complete Scene - Shadow Priest Boss Reveal"] = {
201322,
},
["Activate Secret Door"] = {
201324,
209893,
},
["Permanent Feign Death (Spawn, Untrackable, No Stun)"] = {
201326,
},
["Torment Bonus Buff"] = {
201327,
},
["Pledge of Blood"] = {
201340,
201342,
201374,
202351,
202352,
},
["Combat"] = {
201346,
212700,
212702,
223586,
226393,
227005,
227006,
319729,
},
["Brutarg's Sword Tip"] = {
201348,
},
["Hearty Feast"] = {
201351,
201515,
201542,
201562,
462857,
1232247,
},
["Lavish Suramar Feast"] = {
201352,
201516,
201543,
201563,
},
["Planting Seed"] = {
201353,
205446,
205447,
206787,
208537,
},
["Chicken Swarm Rockets"] = {
201356,
201384,
201385,
201386,
201387,
},
["Double Dragon"] = {
201357,
},
["Nightborne Portal"] = {
201358,
210559,
},
["Darksoul Bite"] = {
201361,
},
["Darksoul Drain"] = {
201365,
},
["Transform: Rockhorn Stag"] = {
201366,
},
["Transform: Bristlefur Bear"] = {
201367,
},
["Rocket Chicken Rocket"] = {
201369,
201377,
},
["Divine Judgment"] = {
201371,
201378,
271581,
448515,
},
["Summoning Portal - Magus Solgaze"] = {
201373,
},
["Feeding Basilisks"] = {
201383,
},
["Thorium Rocket Chicken"] = {
201392,
201393,
},
["Summon Niskara Portal Visual"] = {
201398,
},
["Dread Inferno"] = {
201399,
201400,
315252,
315258,
316913,
},
["Demonbane"] = {
201404,
201405,
201407,
226842,
255653,
473355,
},
["Voidsight"] = {
201409,
201410,
},
["Put Down Oculeth"] = {
201412,
},
["Salt and Pepper Shank"] = {
201413,
201524,
201544,
},
["Bulwark of Purity"] = {
201414,
202052,
},
["Prototype X"] = {
201415,
},
["Excessive Energy"] = {
201416,
1254596,
},
["Weeping Angel Give Up"] = {
201417,
},
["Fel Hand Cosmetic With Sound"] = {
201418,
},
["Weeping Gale"] = {
201419,
},
["Harvester of Souls"] = {
201424,
218615,
},
["Demon Rend"] = {
201429,
},
["Overloaded Elementium Squirrel Bomb"] = {
201432,
201433,
},
["Overloaded!"] = {
201434,
201436,
210538,
213896,
215428,
387977,
},
["Sunder Pen"] = {
201437,
},
["Reinforced Thorium Rocket Chicken"] = {
201438,
201439,
},
["Null Toxin"] = {
201440,
201445,
1227799,
1227800,
},
["Thorium Plating"] = {
201441,
},
["Oculeth Hunger State"] = {
201446,
},
["Feed Oculeth"] = {
201448,
201449,
1270658,
},
["Empower Oculeth"] = {
201450,
201451,
},
["Contained Fury"] = {
201454,
},
["Critical Chaos"] = {
201455,
320413,
},
["Chaos Vision"] = {
201456,
},
["Sharpened Glaives"] = {
201457,
},
["Demon Rage"] = {
201458,
},
["Illidari Knowledge"] = {
201459,
389696,
},
["Unleashed Demons"] = {
201460,
},
["Pirate Cheers"] = {
201461,
201462,
},
["Deceiver's Fury"] = {
201463,
202120,
},
["Fury of the Illidari"] = {
201467,
201627,
201628,
201789,
202796,
202799,
202809,
},
["Feast on the Souls"] = {
201468,
},
["Demon Speed"] = {
201469,
},
["Inner Demons"] = {
201471,
202387,
202388,
267216,
279917,
337548,
337549,
337550,
},
["Rage of the Illidari"] = {
201472,
217060,
217070,
226948,
},
["Anguish of the Deceiver"] = {
201473,
},
["Set Sail"] = {
201474,
201475,
202180,
206911,
206917,
},
["Fetid Stench"] = {
201476,
201477,
},
["Parasitic Toxin"] = {
201485,
201487,
},
["Parasitic Takeover"] = {
201486,
},
["Weeping Cleave"] = {
201490,
316621,
},
["Millificent's Ire"] = {
201491,
208114,
},
["Recongealing"] = {
201495,
202265,
},
["Deep-Fried Mossgill"] = {
201496,
201525,
201545,
},
["Pickled Stormray"] = {
201497,
201526,
201546,
},
["Faronaar Fizz"] = {
201498,
201527,
201547,
},
["Spiced Rib Roast"] = {
201499,
201528,
201548,
},
["Leybeque Ribs"] = {
201500,
201529,
201549,
},
["Suramar Surf and Turf"] = {
201501,
201530,
201550,
},
["Barracuda Mrglgagh"] = {
201502,
201531,
201551,
},
["Koi-Scented Stormray"] = {
201503,
201532,
201552,
},
["Drogbar-Style Salmon"] = {
201504,
201533,
201553,
},
["The Hungry Magister"] = {
201505,
201534,
201554,
},
["Azshari Salad"] = {
201506,
201535,
201555,
},
["Nightborne Delicacy Platter"] = {
201507,
201536,
201556,
},
["Seed-Battered Fish Plate"] = {
201508,
201537,
201557,
},
["Wisp Area Trigger"] = {
201509,
},
["Wisp Effect"] = {
201510,
},
["Fishbrul Special"] = {
201511,
201538,
201558,
},
["Dried Mackerel Strips"] = {
201512,
201539,
201559,
},
["Bear Tartare"] = {
201513,
201540,
201560,
},
["Expand"] = {
201518,
},
["Obliterating Assault"] = {
201519,
},
["Den Mother"] = {
201522,
236180,
236181,
},
["Swirling Muck"] = {
201566,
201567,
},
["Congealing Vomit"] = {
201569,
201571,
201592,
201598,
201624,
},
["Set Health 25% with Death Anim (Spawn)"] = {
201570,
},
["Millificent's Rage"] = {
201572,
},
["Pepper Breath"] = {
201573,
201580,
225621,
225622,
225623,
225624,
},
["Caustic Slice"] = {
201574,
},
["Conversation - Revil Escort"] = {
201575,
201576,
201577,
202016,
},
["Cosmetic Aura - Warglaive Visual"] = {
201578,
},
["Arcane Corruption"] = {
201579,
},
["Mega Miniaturization Turbo-Beam"] = {
201581,
},
["Applying Leafwind's Salve"] = {
201583,
},
["Schematic: Auto-Hammer"] = {
201584,
},
["Schematics: Headguns"] = {
201585,
},
["Schematic: Deployable Bullet Dispenser"] = {
201587,
},
["Schematic: Gunpowder Charge"] = {
201588,
},
["Schematic: Reaves Battery"] = {
201590,
},
["Schematics: Reaves Module: Repair Mode"] = {
201593,
},
["Schematic: Sonic Environment Enhancer"] = {
201596,
},
["Kill Credit: Pathfinder Linny"] = {
201601,
},
["Schematic: Intra-Dalaran Wormhole Generator"] = {
201602,
},
["Schematic: Pump-Action Bandage Gun"] = {
201603,
},
["Den Mother Targeting Effect"] = {
201604,
},
["Schematic: Reaves Module: Fireworks Display Mode"] = {
201605,
},
["Schematic: Gunshoes"] = {
201606,
},
["Schematic: Gunpack"] = {
201607,
},
["Schematic: Failure Detection Pylon"] = {
201608,
},
["Phantasmal Breath"] = {
201609,
201620,
204825,
},
["Schematics: Better Headguns"] = {
201611,
},
["Schematic: Trigger"] = {
201612,
},
["Schematic: Reaves Module: Failure Detection Mode"] = {
201613,
},
["Schematic: Reaves Module: Piloted Combat Mode"] = {
201614,
},
["Schematic: Blingtron's Circuit Design Tutorial"] = {
201615,
},
["Schematic: Reaves Module: Bling Mode"] = {
201616,
},
["Searching Corpse"] = {
201621,
},
["Frost Slam"] = {
201625,
1249695,
},
["Destroy Moon Guard Sigils"] = {
201630,
},
["Cudgel of Light"] = {
201645,
},
["Polluted Outburst"] = {
201646,
201654,
201655,
201656,
201662,
},
["Snow"] = {
201649,
1259783,
},
["Cursed Strike"] = {
201651,
293458,
},
["Dargrul Ability Callout 01"] = {
201659,
},
["Dargrul Ability Callout 02"] = {
201661,
},
["Dargrul Ability Callout 03"] = {
201663,
},
["Dargrul Ability Callout 04"] = {
201665,
},
["Dargrul Ability Callout 05"] = {
201666,
},
["Manafiend Periodic Trigger"] = {
201667,
},
["Teleport to Niskara"] = {
201674,
201678,
210180,
},
["Ysera To Nightmare - Talking Head Periodic Trigger"] = {
201675,
},
["Bacon"] = {
201676,
},
["Snails for Sale"] = {
201682,
},
["Crispy Bacon"] = {
201683,
201684,
201685,
},
["Flesh Eating Snails"] = {
201687,
201688,
201689,
},
["Throw Snail Shell"] = {
201691,
},
["Relearn Mining Quests"] = {
201696,
280519,
},
["Legion Alchemist"] = {
201697,
},
["Legion Enchanter"] = {
201698,
},
["Legion Blacksmith"] = {
201699,
},
["Legion Engineer"] = {
201700,
},
["Legion First Aid"] = {
201701,
},
["Legion Herbalist"] = {
201702,
},
["Legion Scribe"] = {
201703,
},
["Legion Jewelcrafter"] = {
201704,
},
["Legion Leatherworker"] = {
201705,
},
["Legion Miner"] = {
201706,
},
["Legion Skinner"] = {
201707,
},
["Legion Tailor"] = {
201708,
},
["Legion Archaeology"] = {
201709,
},
["Legion Cook"] = {
201710,
},
["Keys to the Academy"] = {
201711,
201712,
},
["Mushrooms for Sale"] = {
201713,
},
["Yum!"] = {
201715,
},
["Bursting Ooze"] = {
201716,
201949,
201950,
320113,
320115,
334579,
341593,
341595,
343999,
344000,
},
["Summon Moonfall Manafiend"] = {
201717,
227375,
},
["Healing Verdant Watcher"] = {
201718,
},
["Summon Cursed Pile"] = {
201719,
},
["Undersea Explorer Gear"] = {
201720,
201721,
},
["Poison Immunity"] = {
201723,
},
["Raid Healing"] = {
201725,
},
["Virid Relief"] = {
201726,
},
["Hammer of Khaz'goroth Activated"] = {
201727,
},
["Tears of Elune Activated"] = {
201728,
},
["Uh Oh..."] = {
201729,
201751,
},
["Aegis of Aggramar Activated"] = {
201730,
},
["Tidestone of Golganneth Activated"] = {
201731,
},
["Hurricane Shout"] = {
201736,
201954,
},
["Soul Trap"] = {
201737,
201739,
1293100,
},
["Tugboat Bobber"] = {
201741,
231338,
},
["Bonespew Ritual"] = {
201743,
201744,
},
["Weapon Scope"] = {
201746,
},
["Blind Fear"] = {
201747,
},
["Ritual Skull"] = {
201748,
},
["Channeling with Blade"] = {
201750,
},
["Hypnoshroom"] = {
201755,
},
["Wormstalk"] = {
201757,
},
["Mark of the Dark Riders"] = {
201763,
},
["Mindshroom"] = {
201766,
},
["Greencap"] = {
201767,
},
["Bone Collector"] = {
201768,
458572,
},
["Disabling Reach"] = {
201769,
},
["Take the Blade"] = {
201775,
201776,
201777,
201778,
},
["Blade of the Black Empire"] = {
201780,
205774,
285297,
291288,
},
["Mushroom!"] = {
201781,
201782,
},
["Intruder Alert!"] = {
201785,
201786,
282974,
},
["Heavy-Handed Strikes"] = {
201787,
205003,
232054,
},
["Conversation - Death of the Deacon"] = {
201791,
},
["Dread Admiral Eliza Reveal"] = {
201794,
},
["Shortstalk Mushroom"] = {
201798,
},
["Giantcap Mushroom"] = {
201799,
},
["Stoneshroom"] = {
201800,
},
["Wormstalk Mushroom"] = {
201801,
201802,
},
["Floaty Fungus"] = {
201803,
},
["Skrog Toenail"] = {
201804,
202047,
},
["Aromatic Murloc Slime"] = {
201805,
},
["Pearlescent Conch"] = {
201806,
},
["Rusty Queenfish Brooch"] = {
201807,
},
["Rotten Fishbone"] = {
201808,
202082,
},
["The Cat's Meow"] = {
201809,
},
["Nightmare Nightcrawler"] = {
201810,
},
["Drowned Thistleleaf"] = {
201811,
},
["Funky Sea Snail"] = {
201812,
202078,
},
["Salmon Lure"] = {
201813,
},
["Swollen Murloc Egg"] = {
201814,
},
["Frost Worm"] = {
201815,
},
["Moosehorn Hook"] = {
201816,
},
["Silverscale Minnow"] = {
201817,
},
["Ancient Vrykul Ring"] = {
201818,
},
["Soggy Drakescale"] = {
201819,
},
["Enchanted Lure"] = {
201820,
},
["Slap Sleeping Murloc"] = {
201821,
},
["Demonic Detritus"] = {
201822,
},
["Axefish Lure"] = {
201823,
},
["Stunned, Angry Shark"] = {
201824,
},
["Decayed Whale Blubber"] = {
201825,
},
["Throw Back"] = {
201826,
221474,
228539,
240138,
241501,
241504,
241515,
241516,
241517,
},
["Enchanted Axe"] = {
201827,
},
["Cursed Darkblade"] = {
201830,
},
["Phantom Scythe"] = {
201831,
201833,
201947,
201984,
224724,
},
["Dark Wrath"] = {
201834,
202074,
},
["Curse of Isolation"] = {
201839,
201842,
225568,
},
["Skeleton-in-a-Bag"] = {
201840,
201843,
},
["Rapid Brood Gestation"] = {
201844,
},
["Stormsurge"] = {
201845,
201846,
276726,
386694,
387261,
387269,
387333,
388691,
388762,
396158,
399054,
466486,
},
["Spawn Fake Artifact"] = {
201849,
},
["Bug Spray"] = {
201854,
201857,
204482,
},
["Demon Lord Despawn"] = {
201855,
},
["Bloodsail Bombardment"] = {
201856,
201860,
201871,
201906,
201907,
201908,
},
["Darkened Soul"] = {
201862,
},
["Call of the Swarm"] = {
201863,
201866,
201868,
438249,
438801,
},
["Cursed Mind"] = {
201870,
215840,
},
["Tidal Momentum"] = {
201874,
201876,
},
["Cursed Queenfish Angling"] = {
201880,
201921,
201927,
},
["Mossgill Perch Angling"] = {
201881,
201922,
201928,
},
["Highmountain Salmon Angling"] = {
201882,
201923,
201929,
},
["Stormray Angling"] = {
201883,
201924,
201930,
},
["Runescale Koi Angling"] = {
201884,
201925,
201931,
},
["Black Barracuda Angling"] = {
201887,
201926,
201932,
},
["Shadow Decoy State"] = {
201888,
},
["Algae Spores"] = {
201890,
},
["Undercurrent"] = {
201891,
216426,
216438,
382194,
383235,
},
["Brackish Channel"] = {
201893,
},
["Feral Kin - NYI"] = {
201894,
},
["Algal Spores"] = {
201895,
},
["Call of the Deep"] = {
201896,
266494,
270183,
270184,
270185,
270186,
270187,
270483,
270484,
271028,
278313,
290183,
369605,
},
["Cosmetic - Artifact Soul Attack"] = {
201899,
},
["Hot Hand"] = {
201900,
215785,
},
["Scorching Shot"] = {
201902,
203948,
220080,
220086,
220088,
383670,
383671,
393974,
},
["Squash!"] = {
201903,
},
["Dark Drain"] = {
201904,
202747,
245442,
},
["Dark Drain 2"] = {
201905,
},
["Totemic Warrior - NYI"] = {
201911,
},
["Conversation - Death to Zakajz"] = {
201917,
},
["Basilisk Curer"] = {
201936,
},
["Basilisk Meat"] = {
201937,
},
["Roar of the Protector"] = {
201939,
201940,
},
["Spawn Saboteur Visual"] = {
201942,
},
["Better Luck Next Time"] = {
201943,
},
["Surface Tension"] = {
201944,
216441,
1303626,
},
["Bloodfishing"] = {
201945,
},
["Luremaster"] = {
201946,
},
["Way of the Flounder"] = {
201952,
216425,
},
["Fresh Mound of Flesh"] = {
201958,
},
["Flintlocke's Headgun Prototype"] = {
201963,
},
["Reactivation"] = {
201976,
397702,
},
["Headgun Goggles"] = {
201979,
},
["Ooze-filled Jar"] = {
201980,
201999,
},
["Cancel Aura - Headgun Goggles"] = {
201982,
},
["Cadaverous Pallor"] = {
201995,
213726,
},
["Call Observer"] = {
201996,
},
["Gift of the Accursed"] = {
201997,
201998,
},
["Festerface Aggro VO"] = {
202000,
},
["Tainted Hands"] = {
202001,
},
["Spider Kit"] = {
202008,
202009,
202010,
},
["Cosmetic - Holy Wards"] = {
202014,
202015,
},
["Predator"] = {
202021,
260257,
421693,
422137,
430664,
449864,
},
["Large Jar of Spiders"] = {
202027,
},
["Send Event & Cancel Aura"] = {
202029,
},
["Fishing Skill"] = {
202030,
456078,
1258847,
1258989,
1269417,
1290196,
},
["Sabertooth"] = {
202031,
391722,
},
["Jagged Wounds"] = {
202032,
1265044,
},
["Set Health 10%"] = {
202035,
1224715,
},
["Halls of Valor Scenario Start Conversation"] = {
202036,
},
["Destroying Tome"] = {
202038,
},
["The Dreadblades"] = {
202040,
202049,
202182,
202183,
224571,
224582,
232684,
},
["Protector of the Pack"] = {
202043,
378986,
378987,
395336,
400202,
400204,
},
["Summon Priest Messenger"] = {
202051,
226409,
226412,
},
["Cosmetic - Holy Precast and Holy Flash Cast"] = {
202053,
},
["Blessing of the Murlocs"] = {
202056,
},
["Elune's Guidance"] = {
202060,
273609,
393991,
},
["Bone Weapon"] = {
202061,
255265,
},
["Frigid Winds"] = {
202062,
235224,
},
["Destroying Legion Portal"] = {
202064,
221472,
224094,
224095,
224096,
233170,
},
["Blessing of the Thistleleaf"] = {
202067,
},
["Gestate Eggs"] = {
202069,
},
["Deep Lacerations"] = {
202070,
},
["Bony Strike"] = {
202071,
208139,
},
["Shinbone"] = {
202072,
208140,
},
["Enraged Mangle"] = {
202076,
202085,
},
["Brackwater Barrage"] = {
202088,
202098,
},
["Lorlathil Druid"] = {
202091,
},
["Disguise02"] = {
202096,
},
["Dropping Fish"] = {
202099,
},
["Throw Bone"] = {
202104,
260136,
370598,
1229728,
1229729,
},
["Microbrew"] = {
202107,
},
["Summon Faol in Tirisfal"] = {
202109,
202112,
},
["Fel Rip"] = {
202111,
202114,
202610,
216950,
},
["Mephistos 1"] = {
202116,
},
["Mephistos 2"] = {
202117,
},
["Mephistos 3"] = {
202118,
},
["Bastillax 4"] = {
202119,
},
["Cloud of Hypnosis Charge"] = {
202121,
},
["Hot Trub"] = {
202126,
202127,
202274,
410346,
410364,
},
["Sever the Soul"] = {
202128,
202177,
232706,
},
["Disguise Drog"] = {
202129,
},
["Ravenous Fly"] = {
202130,
202132,
},
["Ravenous Flyfishing"] = {
202131,
},
["Fearsome Metamorphosis"] = {
202135,
220841,
},
["Sigil of Silence"] = {
202137,
204490,
207682,
208709,
320417,
389809,
},
["Sigil of Chains"] = {
202138,
204834,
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
["Sigil of Misery"] = {
202140,
207684,
207685,
208714,
389813,
1223443,
1223451,
1223452,
1225303,
},
["Melt Icicles"] = {
202141,
},
["Trigger: Mal'kess Killed"] = {
202144,
},
["Empty Energy [DNT]"] = {
202146,
205270,
205283,
247142,
347774,
},
["Grace of the Nightborne"] = {
202148,
},
["Doug Test - Frontal Cone AOE Blizzard"] = {
202150,
},
["Summon: Brandolf to Jarl"] = {
202151,
},
["Hymdall Defeated Conversation"] = {
202152,
},
["Odyn VO - Hunting Ground Intro"] = {
202153,
},
["Fill Fel"] = {
202154,
},
["Corrosive"] = {
202158,
1289611,
},
["Odyn VO - Fenryr & Hymdall Defeated"] = {
202159,
},
["Avert Harm"] = {
202162,
},
["Bounding Stride"] = {
202163,
202164,
},
["Impending Victory"] = {
202166,
202168,
283429,
296920,
458055,
1217880,
1235382,
},
["Fired Up"] = {
202169,
215478,
371875,
372450,
411754,
1257343,
1257348,
1257349,
1257350,
1271320,
},
["Legion Invasion (Small) Criteria Spell"] = {
202170,
},
["Cancel Legion Invasion (Small) Criteria Spell"] = {
202172,
},
["Goliath's Bane"] = {
202173,
202323,
},
["Reset Invasion Quests (Small)"] = {
202176,
},
["Apocalypse Cleave"] = {
202179,
},
["Kill Credit: Toryl Found"] = {
202186,
},
["Giantbreaker Spear"] = {
202187,
202189,
202190,
202191,
202194,
202201,
202259,
203117,
},
["Resonance Totem"] = {
202188,
202192,
262417,
262419,
},
["Guided Meditation"] = {
202200,
202248,
},
["Hunter Summon Basilisk"] = {
202203,
},
["Dread Bombardment"] = {
202210,
202211,
202215,
},
["Cosmetic - Purple Cat Mark State (5.00)"] = {
202212,
},
["Players Cast VO Spell"] = {
202213,
},
["Sky"] = {
202216,
207069,
280528,
281433,
},
["Mandible Strike"] = {
202217,
221380,
258222,
450718,
},
["Kill Credit: Toryl Found (Threat List)"] = {
202219,
},
["Toryl Transform"] = {
202221,
202865,
},
["Entangling Claws"] = {
202226,
},
["Kill Credit: Toryl Found (Aura Threat List)"] = {
202234,
},
["Prized Racing Snail"] = {
202241,
},
["The Dead and the Damned"] = {
202243,
},
["Poison Bite"] = {
202245,
},
["Conversation - Returned With Artifact"] = {
202250,
},
["Vivified"] = {
202251,
},
["Wrath of the Giantslayer"] = {
202258,
},
["Warp Dagger"] = {
202260,
},
["Stardust Trail"] = {
202263,
},
["Icky Goo"] = {
202266,
},
["Incendiary Breath"] = {
202272,
},
["Holy Wrath <NYI>"] = {
202275,
},
["Remove Calder's Aura"] = {
202276,
},
["Wisp Trail"] = {
202279,
},
["Summon Eynar"] = {
202281,
202549,
},
["Remove Eynar's Aura"] = {
202282,
},
["Conversation - Revil Intro"] = {
202283,
},
["Mug of Mead"] = {
202284,
202285,
202287,
202298,
},
["Brewmaster Staff Sheathing Passive"] = {
202286,
},
["Renewed Fury"] = {
202288,
202289,
},
["Dauntless"] = {
202297,
},
["Bladed Feathers"] = {
202302,
},
["Creeping Slaughter"] = {
202306,
202309,
227585,
},
["Legion Prisoner"] = {
202308,
},
["Hyper Zap-o-matic Ultimate Mark III"] = {
202310,
},
["Shield Destruction"] = {
202312,
},
["Frozen Plume"] = {
202313,
},
["Fervor of Battle"] = {
202316,
316045,
},
["Hexhaustion"] = {
202318,
},
["Raising Dead"] = {
202319,
202326,
202330,
202333,
202413,
227659,
228620,
},
["Teleport: Priest Order Hall"] = {
202324,
},
["Millhouse's Amusement"] = {
202329,
},
["Larry Test"] = {
202334,
202336,
235545,
},
["Double Barrel"] = {
202335,
202346,
},
["Burrowed Spines"] = {
202337,
},
["Shooting Stars"] = {
202342,
202497,
1272339,
1282909,
1283436,
},
["Starlord"] = {
202345,
279709,
},
["Stellar Flare"] = {
202347,
212463,
366653,
1223418,
1223420,
},
["Cooking Research - Lean Shank"] = {
202349,
},
["Natures Balance - NYI"] = {
202356,
},
["Crystalline Torment"] = {
202358,
},
["Astral Communion"] = {
202359,
400636,
450598,
450599,
},
["Blessing of the Ancients"] = {
202360,
206492,
206498,
352105,
352106,
352107,
},
["Shallow Grave"] = {
202363,
},
["Cancel Odyn's Blessing"] = {
202366,
225585,
},
["Mighty Ox Kick"] = {
202370,
202372,
227996,
361618,
397248,
397249,
397250,
},
["Summon Rogues"] = {
202373,
202374,
202375,
202376,
202377,
202378,
202379,
202380,
},
["Summon Mages"] = {
202381,
202382,
202383,
},
["Dark Side of the Moon"] = {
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
["I am Sheilun Staff of the Mists"] = {
202385,
},
["Twilight Glow"] = {
202386,
310741,
},
["Crusader's Fire"] = {
202390,
},
["Destroy Shackles"] = {
202391,
},
["Boost 2.0 - Teleport Into Dungeon"] = {
202392,
},
["Brandolf's Inspiration"] = {
202393,
},
["Cooking Research - Wildfowl Egg"] = {
202395,
},
["Cooking Research - Big Gamy Ribs"] = {
202396,
},
["Cooking Research - Fatty Bearsteak"] = {
202397,
},
["Cooking Research - Leyblood"] = {
202398,
},
["Cooking Research - Cursed Queenfish"] = {
202399,
},
["Cooking Research - Mossgill Perch"] = {
202400,
},
["Cooking Research - Highmountain Salmon"] = {
202401,
},
["Cooking Research - Stormray"] = {
202402,
},
["Cooking Research - Runescale Koi"] = {
202403,
},
["Cooking Research - Black Barracuda"] = {
202404,
},
["Cooking Research - Slab of Bacon"] = {
202405,
},
["Travel to Gloaming Reef"] = {
202407,
},
["Remedy Tea"] = {
202415,
},
["Form Order"] = {
202418,
},
["Warrior of Elune"] = {
202425,
},
["Solar Stabbing"] = {
202426,
},
["Mod Scale 150%"] = {
202427,
},
["Counteract Magic"] = {
202428,
353502,
353503,
},
["Katarine to Brandolf"] = {
202429,
},
["Nature's Balance"] = {
202430,
279649,
279652,
},
["Eat Popcorn"] = {
202432,
},
["Scythe of the Stars"] = {
202433,
},
["Retrieving Sheilun, Staff of the Mists"] = {
202435,
202436,
202437,
202438,
},
["Sashj'tar Binding"] = {
202450,
},
["Sashj'tar Binding Destroyed"] = {
202452,
},
["Splash FX"] = {
202456,
},
["Priest Order Formation"] = {
202457,
},
["Fjolrik to Brandolf"] = {
202459,
},
["Fortune Turned"] = {
202460,
202468,
216913,
216915,
},
["Cursed Edges"] = {
202463,
},
["Sunfire Burns"] = {
202466,
},
["Laith Spawn Effect"] = {
202467,
},
["Criteria - Complete Criteria Dummy"] = {
202469,
},
["Tainted Essence"] = {
202470,
202472,
228051,
228052,
232679,
232681,
240728,
242081,
},
["Solsten Teleport"] = {
202471,
202479,
},
["Masquerade"] = {
202477,
211086,
211135,
213213,
230370,
232767,
232951,
232967,
232968,
},
["Fly to Uldum"] = {
202478,
},
["Fly to the desert"] = {
202481,
},
["Blistering Ooze"] = {
202483,
202485,
202487,
},
["Telemancy Beacon"] = {
202488,
202489,
202581,
222981,
223069,
223077,
230914,
230915,
230916,
298713,
},
["Eat Corpse"] = {
202490,
265474,
},
["Teleport: Post Order Formation"] = {
202491,
},
["Ancestral Healing"] = {
202495,
},
["Revil Convinced"] = {
202502,
204809,
},
["Revil Defeated"] = {
202503,
202504,
204810,
204811,
},
["Blade Dancer"] = {
202507,
},
["The Reaping"] = {
202509,
202511,
391760,
},
["Summon Nomi"] = {
202510,
},
["Summon Oozing Beetle"] = {
202513,
202526,
},
["Fate's Thirst"] = {
202514,
},
["Sending Away"] = {
202515,
},
["Fortune's Strike"] = {
202521,
},
["Gunslinger"] = {
202522,
},
["Refreshing Breeze"] = {
202523,
353508,
353509,
353557,
},
["Fatebringer"] = {
202524,
},
["Fortune Strikes"] = {
202530,
},
["Ghostly Shell"] = {
202533,
202534,
202536,
},
["Order Formed"] = {
202537,
},
["Champion: Vanessa VanCleef"] = {
202538,
},
["Toryl Random Lines Trigger"] = {
202546,
},
["Toryl Random Lines Event"] = {
202547,
},
["Applying Bandage"] = {
202550,
261622,
},
["Sashj'tar Drain"] = {
202551,
},
["Treasure Map"] = {
202554,
277457,
277460,
277506,
277513,
286788,
286792,
286793,
286794,
286795,
286796,
286797,
286798,
286830,
291150,
},
["Commune With Nature"] = {
202556,
},
["Dark Waters Credit"] = {
202558,
},
["Best Served Cold"] = {
202560,
1234772,
},
["Never Surrender"] = {
202561,
279996,
},
["Spawn Corpse"] = {
202564,
202565,
},
["Piercing Vision"] = {
202568,
},
["Vengeance: Revenge"] = {
202573,
},
["Vengeance: Ignore Pain"] = {
202574,
},
["Dome of Mist"] = {
202577,
205655,
},
["Drinking Draught of Seawalking"] = {
202578,
},
["Cooking Research - Dried Mackerel Strips"] = {
202580,
},
["Dragging Forgalash's Prow"] = {
202582,
},
["Felstomp"] = {
202583,
},
["Summon: Forgalash's Prow"] = {
202584,
},
["Dragonscale Armor"] = {
202589,
},
["Mortal Combo"] = {
202593,
262029,
262144,
339386,
401308,
401309,
},
["Charge Crystal"] = {
202594,
},
["Breath of Felflame"] = {
202598,
},
["Teleport: Hub"] = {
202605,
224236,
232241,
263029,
},
["Forceful Aether"] = {
202611,
},
["Titanic Might"] = {
202612,
},
["Schematics: Reaves Module"] = {
202616,
},
["[DND]Boost 2.0 - Target Dummy NPC Pointer"] = {
202617,
},
["Second Sight: Conversation"] = {
202620,
},
["Jailer's Cage"] = {
202621,
357358,
357363,
},
["Imprisonment"] = {
202622,
202625,
363886,
},
["Into The Heavens - Abandon"] = {
202629,
202632,
},
["Into the Heavens  - Abandon"] = {
202630,
},
["Spooked!"] = {
202637,
},
["Summon Ohn'ahra"] = {
202640,
},
["Credit - Karazhan Portal"] = {
202641,
},
["Oculeth Talking Head 08"] = {
202643,
},
["Teleport to the Frozen Throne"] = {
202645,
205923,
},
["Prototype Pump-Action Bandage Gun - Heal Effect"] = {
202647,
},
["Prototype Pump-Action Bandage Gun - Version 1"] = {
202649,
},
["Shadow Sweep"] = {
202650,
202677,
202682,
202694,
234440,
234441,
234920,
234922,
238315,
257317,
443837,
},
["Prototype Pump-Action Bandage Gun - Version 2"] = {
202651,
},
["Vampyr's Kiss"] = {
202652,
202676,
202766,
215206,
},
["Calibrating Gun"] = {
202653,
202655,
},
["Prototype Pump-Action Bandage Gun - Version 3"] = {
202657,
},
["Blood Swarm"] = {
202659,
202785,
202944,
202947,
203364,
},
["Teleport: Ruins of Elune'eth"] = {
202664,
},
["Curse of the Dreadblades"] = {
202665,
202668,
202669,
208245,
214862,
},
["Void God Conversion"] = {
202678,
},
["Hydra Head"] = {
202680,
202681,
},
["Hero's Resolve"] = {
202685,
419265,
},
["Prototype Pump-Action Bandage Gun - Cover"] = {
202686,
},
["Dark Rejuvenation"] = {
202691,
},
["Bandage Gun Aura"] = {
202692,
},
["Summon Tak-Tak's Kite (TO Scenario)"] = {
202693,
},
["Summon Spell Seeker"] = {
202696,
},
["Spell Seeker Dummy Aura"] = {
202699,
},
["Defiled Consecration"] = {
202703,
202704,
239008,
239010,
},
["Dreadblade's Fate"] = {
202710,
202732,
},
["Dreadblade's Fortune"] = {
202712,
202730,
},
["Kill Credit: \"A Desperate Journey\" Final Escort"] = {
202720,
},
["Glowing State"] = {
202722,
204258,
},
["Katarine's Trigger"] = {
202723,
},
["Fjolrik's Trigger"] = {
202724,
},
["Stokalfr's Trigger"] = {
202725,
},
["Rot and Wither"] = {
202727,
343713,
},
["Walking Dead"] = {
202731,
212610,
},
["An Offer They Can't Refuse"] = {
202734,
202735,
},
["Slimebound Air Pocket"] = {
202736,
},
["Blessing of An'she"] = {
202739,
445200,
445206,
},
["Spell Seeker Dummy Aura 2"] = {
202741,
},
["Travel to Pandaria on Kite"] = {
202742,
224985,
},
["Cursed Fortitude"] = {
202744,
202745,
},
["Survival Tactics"] = {
202746,
202748,
},
["Dark Drain Void God Spell Bar"] = {
202749,
204919,
},
["Featherstone"] = {
202750,
},
["Teach Taxi Path to Hunter Lodge"] = {
202752,
},
["Hidden Blade"] = {
202753,
202754,
},
["Deception"] = {
202755,
202757,
},
["Assign Priest Spell Bar"] = {
202756,
},
["Spell Seeker Dummy Aura 3"] = {
202759,
},
["Spell Seeker Dummy Aura 4"] = {
202760,
},
["Banshee's Blight"] = {
202761,
202762,
357595,
358090,
358126,
358135,
359180,
},
["Stokalfr's Yell"] = {
202764,
},
["Half Moon"] = {
202768,
274282,
373255,
},
["Blurred Time"] = {
202769,
202776,
},
["Fury of Elune"] = {
202770,
211545,
211547,
281871,
365640,
373269,
394111,
},
["Full Moon"] = {
202771,
274283,
373258,
1283447,
1283448,
1327569,
},
["Stone Toss"] = {
202772,
202773,
},
["Shadowstrikes"] = {
202778,
202784,
202801,
228186,
228188,
228189,
},
["Essence of the Blood Princess"] = {
202779,
202781,
202810,
232617,
},
["Summon Laser Beam Target"] = {
202780,
},
["Basilisk Harness"] = {
202786,
},
["New Moon Override"] = {
202787,
274295,
373256,
},
["Half Moon Override"] = {
202788,
274297,
373259,
},
["Full Moon Override"] = {
202789,
},
["Pouncing Strikes"] = {
202790,
390772,
},
["Pouncing Strikes Charge Effect"] = {
202794,
},
["Blood Princess - Mind Control Me"] = {
202798,
},
["Brulzerking"] = {
202806,
},
["Gorelix Speaks"] = {
202807,
202884,
203301,
203302,
},
["Primal Vitality"] = {
202808,
202812,
},
["Ooker Dooker"] = {
202811,
202813,
},
["Deep Rejuvenation"] = {
202814,
},
["Agent: Lilian Voss"] = {
202815,
},
["Free Tadpoles"] = {
202816,
},
["Greed"] = {
202820,
202822,
202823,
202824,
206356,
220050,
284940,
284943,
},
["Portal Periodic Elite"] = {
202827,
},
["Summon Tak-Tak's Kite (FROM Scenario)"] = {
202828,
},
["Warm Up Apocalypse Scenario"] = {
202830,
},
["Travel to Turtle on Kite"] = {
202831,
},
["Deep Shadows"] = {
202832,
228668,
},
["Can Cast Ritual Spell"] = {
202835,
204544,
},
["Velvety Cadavernet"] = {
202836,
202838,
},
["Stellagosa's Breath"] = {
202840,
202841,
202845,
},
["Rapid Innervation"] = {
202842,
202890,
},
["Blood for Blood"] = {
202846,
233411,
356450,
356456,
},
["Nether Drake Impulse"] = {
202847,
},
["Blunderbuss"] = {
202848,
202895,
202897,
},
["Prototype Gunshoes"] = {
202851,
},
["Silkweave Bandage"] = {
202853,
202855,
202857,
},
["Silkweave Splint"] = {
202854,
202856,
202858,
},
["Summon Lesser Demon"] = {
202860,
224475,
233304,
},
["Felscorch"] = {
202861,
},
["Desperation"] = {
202863,
202866,
},
["Sudden Winter"] = {
202864,
},
["Xavius Intro Conversation"] = {
202867,
},
["Summon Rageshard"] = {
202868,
204769,
},
["Ley Surge"] = {
202874,
202879,
},
["Priest Ritual Event"] = {
202881,
},
["Boss 1 Death Conversation"] = {
202882,
},
["Boss 2 Death Conversation"] = {
202883,
},
["Speak Demonic"] = {
202885,
},
["Stormbreaker's Bulwark"] = {
202889,
202891,
},
["Yang's Test Spell 01"] = {
202892,
},
["Uriah's Blessing"] = {
202898,
202899,
},
["Navarrogg's Guidance"] = {
202904,
202905,
},
["Fortune's Boon"] = {
202907,
},
["Rivermane Purification"] = {
202908,
202909,
},
["Fel Mortar"] = {
202913,
202920,
229595,
229597,
254400,
},
["Spider Sting"] = {
202914,
202933,
233022,
},
["Light of the Sun"] = {
202918,
},
["Shaving Lowping"] = {
202921,
},
["Conversation Starter"] = {
202923,
202938,
374298,
374415,
1265905,
},
["Xavius Precast"] = {
202924,
},
["Dampened"] = {
202925,
202981,
},
["AI Cast - Player Cast - Shaving Lowping"] = {
202926,
},
["Random Fel Blast"] = {
202927,
},
["Copying Schematic"] = {
202929,
},
["AI Cast - Player Cast - Copy Head"] = {
202930,
},
["Conversation: Poachers 01"] = {
202931,
},
["Carrying Sashj'tar Harpoon"] = {
202932,
},
["World Generic NPC Area Trigger - Player-Triggered - General Trigger 1 to Self - 120s Personal C/D"] = {
202935,
},
["Summon Lesser Demons"] = {
202936,
224480,
233305,
},
["Mooncraze"] = {
202937,
},
["Conversation: Poachers 02"] = {
202939,
},
["Moon and Stars"] = {
202940,
202941,
233750,
233756,
234084,
},
["Give a Rageshard"] = {
202943,
},
["Kill Credit: Priest Promoted"] = {
202945,
},
["Their Numbers Are Legion: Stabilizer Fel Explosion"] = {
202948,
},
["Their Numbers Are Legion: Soul Harvester Fel Explosion"] = {
202951,
},
["Fell Emerge FX"] = {
202952,
},
["Summon Murloc Slave"] = {
202954,
219344,
221398,
},
["Infested Breath"] = {
202968,
202977,
202978,
204163,
},
["Force Bomb"] = {
202974,
202975,
},
["Summon Wyrmtongue"] = {
202979,
202983,
202984,
205772,
205819,
205823,
205824,
205825,
},
["Unrefined Gem"] = {
202980,
203005,
242152,
},
["Faol's Life Grip"] = {
202982,
},
["Conversation: Poachers 03"] = {
202985,
},
["Conversation: Poachers 04"] = {
202986,
},
["Conversation: Poachers 05"] = {
202987,
},
["Conversation: Poachers 06"] = {
202988,
},
["Summon Mo'arg"] = {
202989,
202994,
},
["Conversation: Poachers 07"] = {
202990,
},
["Conversation: Poachers 08"] = {
202991,
},
["Hippogryph Drop Dummy"] = {
202992,
},
["Cosmetic - Chains v2 (Left Hand --> Right Foot)"] = {
202993,
},
["Power of Goldrinn"] = {
202996,
394046,
},
["Arcane Eradication"] = {
202998,
210025,
},
["BlizzCon 15: Eye Beam for Gary"] = {
202999,
},
["Goldrinn's Fang"] = {
203001,
394047,
},
["Spirit of Goldrinn"] = {
203002,
204628,
},
["Hippogryph Summon"] = {
203004,
},
["World of Darkness"] = {
203007,
},
["Tadpole Rescue"] = {
203008,
203009,
},
["Boost 2.0 - SendEvent - Spawn Wave 2"] = {
203010,
},
["Arcane Disseverment"] = {
203011,
210026,
},
["Boost 2.0 - SendEvent - Spawn Wave 3"] = {
203012,
},
["Boost 2.0 - SendEvent - Spawn Wave 4"] = {
203013,
},
["Boost 2.0 [Mage] - Final Challenge - Wave 2 - Start Conversation"] = {
203015,
},
["Boost 2.0 [Mage] - Final Challenge - Wave 3 - Start Conversation"] = {
203016,
},
["Boost 2.0 [Mage] - Final Challenge - Wave 4 - Start Conversation"] = {
203017,
},
["Touch of the Moon"] = {
203018,
213672,
},
["Scion of the Night Sky"] = {
203019,
},
["Create Imps"] = {
203020,
},
["Shoot Sashj'tar Ballista"] = {
203021,
},
["Blade Dancer Spawn (B)"] = {
203022,
},
["Unrefined Gems"] = {
203023,
},
["Corrupted Breath"] = {
203028,
204767,
228564,
228565,
228566,
232418,
},
["Margrave's Release"] = {
203030,
},
["Reverse Cast Ride Seat 1 Custom"] = {
203031,
},
["Ride Vehicle Custom"] = {
203032,
},
["Summon Riding Hippogryph"] = {
203034,
219844,
222257,
222258,
222259,
222260,
},
["Earth Teleport"] = {
203039,
},
["Chuck Crystal"] = {
203041,
},
["Boost 2.0 - Imp Spawn Point Effect"] = {
203042,
},
["Stokalfr to Brandolf"] = {
203043,
},
["Infested Ground"] = {
203044,
203045,
203078,
203537,
204377,
204476,
221803,
221804,
},
["Place Turret"] = {
203046,
203183,
203184,
203185,
203187,
203188,
},
["Ping Slaves for Escape"] = {
203047,
},
["Shadow Bolts"] = {
203049,
},
["Destroy Fragments"] = {
203051,
},
["Junk"] = {
203053,
1223513,
},
["Archaeology Trap - Highmountain Tauren"] = {
203082,
238528,
},
["Mark of Ysondre"] = {
203083,
203102,
},
["Mark of Emeriss"] = {
203084,
203125,
224625,
},
["Mark of Taerar"] = {
203085,
203121,
224627,
},
["Mark of Lethon"] = {
203086,
203124,
224626,
},
["Force Detonation"] = {
203087,
},
["Boost 2.0 - General Aura"] = {
203089,
},
["Expanding Shot"] = {
203092,
},
["Despawn Personal Turrets"] = {
203093,
},
["Summon Angry Tauren Spirit"] = {
203094,
238299,
},
["Archaeology Trap - Highborne"] = {
203098,
238530,
},
["Summon Angry Highborne Spirit"] = {
203099,
},
["Archaeology Trap - Demonic"] = {
203100,
238531,
},
["Summon Wyrmtongue Collector"] = {
203101,
},
["Beam to Summoning Stone"] = {
203103,
},
["Throw Vial"] = {
203104,
211994,
306959,
},
["Ley Station Beam Low"] = {
203106,
},
["Crystalline Cleave"] = {
203107,
},
["Shadow Rend"] = {
203108,
203109,
228252,
430177,
},
["Slumbering Nightmare"] = {
203110,
210034,
},
["Chieftain Spawn"] = {
203111,
},
["Larry Test Polymorph Morag Brute"] = {
203113,
281383,
},
["Twilight Whirl"] = {
203114,
203115,
},
["Blood Trauma"] = {
203116,
},
["Edge of Twilight"] = {
203118,
203119,
},
["High Value Target"] = {
203120,
260912,
},
["Chieftain Despawn"] = {
203122,
},
["Convo Aggro Line"] = {
203127,
},
["Trueshot Mastery"] = {
203129,
203132,
},
["Spray and Pray"] = {
203133,
203135,
466544,
466545,
466546,
469369,
1221299,
1225930,
},
["Convo Ability Callout 01"] = {
203134,
},
["Convo MC 01"] = {
203136,
},
["Convo MC 02"] = {
203137,
},
["Convo Death"] = {
203138,
},
["Siphoning Rift"] = {
203146,
},
["Unstable Mana"] = {
203148,
203439,
220871,
220872,
220875,
227502,
},
["Animal Instincts"] = {
203149,
204315,
232646,
},
["Take Oath of Service"] = {
203156,
203240,
},
["Crystal Beam"] = {
203158,
},
["Smash Conduit"] = {
203159,
},
["Crystal Conduit"] = {
203162,
},
["Sic Bats!"] = {
203163,
},
["Fixated!"] = {
203164,
445215,
},
["Summon Demon Hunters"] = {
203165,
203167,
203169,
203170,
},
["Death Chain"] = {
203173,
203174,
203203,
},
["Succumb"] = {
203175,
396071,
},
["Accelerating Blast"] = {
203176,
},
["Heavy Repercussions"] = {
203177,
},
["Cancel/Complete Scene - Margrave's Release"] = {
203181,
},
["Fel Tear"] = {
203186,
203189,
203202,
203217,
203661,
205131,
219061,
219269,
251203,
},
["Tri-Cleave"] = {
203195,
},
["Fury Swipes"] = {
203197,
203199,
},
["Coldwater Bolt"] = {
203200,
},
["Bleed"] = {
203204,
},
["Master of the Wilds"] = {
203205,
},
["Gateway Vision"] = {
203211,
203220,
203221,
203222,
203223,
},
["Bait and Switch"] = {
203213,
203214,
457034,
},
["Void Siphon"] = {
203215,
203246,
206815,
215322,
1227310,
1261763,
},
["Cosmetic - Earth Channel (ReadyUnarmed w/World effects)"] = {
203216,
},
["Encased in Ice"] = {
203218,
},
["Break Out"] = {
203219,
},
["Fresh Wound"] = {
203224,
},
["Dragon Skin"] = {
203225,
},
["Intolerance"] = {
203227,
},
["Lookout's Light"] = {
203229,
},
["Leaping Giants"] = {
203230,
},
["Reflect Generates Rage Proc Trigger"] = {
203231,
},
["Hunting Pack"] = {
203235,
},
["Harvesting Meat"] = {
203236,
},
["Enraged Darkshard Spawn Visual"] = {
203237,
},
["Wicked Claws"] = {
203242,
},
["Bubbled to the Brink"] = {
203251,
},
["Chrono Shards"] = {
203254,
},
["Holding Egg"] = {
203255,
},
["Giant Shield"] = {
203257,
},
["Conversation - Dreadlord Fight"] = {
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
["Flame Accelerant"] = {
203275,
203277,
203278,
453282,
453283,
},
["World in Flames"] = {
203280,
457441,
457586,
464411,
464412,
464413,
464414,
467394,
},
["Pyrokinesis"] = {
203283,
},
["Flamecannon"] = {
203284,
203285,
246976,
},
["On Accept: Testing the Waters"] = {
203287,
},
["Release the Babylisks"] = {
203293,
},
["Broad Slash"] = {
203294,
204052,
263583,
},
["Shoot Harpoon"] = {
203298,
},
["Shoot Harpoon Impact"] = {
203299,
},
["Razor Claws"] = {
203303,
203304,
222790,
},
["Summon Jandvik Longboat"] = {
203305,
},
["Infested Breath - Grid Test Trigger"] = {
203307,
},
["Murky Gets a Fish"] = {
203308,
203309,
},
["Summon Voracious Virmen"] = {
203310,
},
["Moonfall Guardian"] = {
203314,
},
["Fires of Justice"] = {
203316,
209785,
},
["Crop Appears Poof"] = {
203322,
},
["Club Smash"] = {
203323,
275882,
},
["Jumping"] = {
203332,
229445,
260415,
281076,
},
["Unleashing"] = {
203333,
1225692,
},
["Grow And Taunt 1"] = {
203334,
},
["Diamond Ice"] = {
203340,
},
["Grab Jumping Crop"] = {
203344,
},
["Jandvik Boat: End of Enter Spline"] = {
203345,
},
["Dummy Manafiend Interact"] = {
203347,
},
["Aggravating Roar"] = {
203348,
},
["Attack and Assail Combat Aura"] = {
203349,
},
["Remove Aura: Attack and Assail"] = {
203350,
},
["Control Panel FX"] = {
203351,
},
["Call Shadowflames"] = {
203352,
203353,
},
["Disrupting Portal"] = {
203358,
},
["Mark of the Guardian"] = {
203363,
203390,
},
["Infectious Muck"] = {
203366,
},
["Summon Matron Mother Malevolence"] = {
203369,
},
["Aura Detection"] = {
203370,
},
["Grab Tree"] = {
203371,
1321858,
1321859,
1321925,
},
["Expulse Shadows"] = {
203373,
205412,
223641,
223643,
243618,
317359,
},
["Follower: Emmarel Shadewarden"] = {
203376,
},
["Well of Souls FX"] = {
203380,
},
["Chen Holding Keg"] = {
203383,
},
["Shadow Image"] = {
203384,
203385,
203514,
217208,
217209,
217468,
226085,
226089,
310662,
310762,
},
["Chen Holding a Staff"] = {
203386,
},
["Summon Helper"] = {
203387,
203391,
203426,
203431,
203432,
203434,
203435,
},
["Engage Seal"] = {
203389,
},
["Reactive Resin"] = {
203399,
203406,
203407,
409785,
410063,
410065,
468146,
468152,
},
["Throw Tree"] = {
203400,
1276505,
},
["Double Tap"] = {
203412,
203414,
203486,
260402,
473370,
},
["Fury of the Eagle"] = {
203413,
203415,
214848,
},
["Cosmetic - Fel Meteor (KMS)"] = {
203425,
},
["Mama Stormstout"] = {
203427,
},
["Alechemist Jung"] = {
203428,
},
["Ponshu"] = {
203430,
},
["Mazes"] = {
203433,
203599,
},
["Jump To Center"] = {
203437,
252559,
264710,
},
["Choke Meryl"] = {
203440,
},
["Heavy Drog"] = {
203441,
203575,
},
["Mammoth Milk"] = {
203443,
},
["Portal Maintenance"] = {
203448,
},
["Create Disguise"] = {
203449,
},
["Energized Jolt"] = {
203450,
},
["Blue Drog"] = {
203451,
},
["Fortified Bark"] = {
203453,
203454,
},
["Congealed Blood Trigger"] = {
203456,
},
["Mark Dispel"] = {
203458,
203461,
471499,
},
["Infernal Will"] = {
203463,
},
["Spell Seeker Portal Area Trigger Summon"] = {
203464,
},
["Endless Pursuit"] = {
203467,
},
["Glimpse"] = {
203468,
354489,
354610,
},
["Congealed Blood Destruct Trigger"] = {
203469,
},
["Congealed Blood Destruct Effect"] = {
203471,
},
["Summon Drinking Buddy"] = {
203472,
},
["Summon Portal Bunny"] = {
203473,
},
["Meldir"] = {
203474,
},
["Key Collected"] = {
203475,
},
["Ash'alah Kill Credit"] = {
203476,
},
["Summon Tyrande"] = {
203477,
},
["Summon Keystone"] = {
203481,
},
["Mission Control FX"] = {
203483,
},
["DrogLite"] = {
203491,
},
["Empower Sea Giant"] = {
203492,
},
["Kill Credit: Primal Payback"] = {
203496,
},
["Jug of Drog"] = {
203501,
},
["Ping Communication Orb"] = {
203502,
203503,
},
["Summon Aegira"] = {
203504,
},
["Switch Impact"] = {
203506,
},
["Sour Storm Brew"] = {
203507,
},
["Weak Storm Brew"] = {
203508,
},
["Blazing Storm Brew"] = {
203510,
},
["Drive-by Fruiting"] = {
203511,
},
["Demonic Wards"] = {
203513,
278386,
320381,
320382,
1227146,
1227161,
1277736,
},
["Taste Blazing Storm Brew"] = {
203517,
},
["Taste Weak Storm Brew"] = {
203521,
},
["Taste Sour Storm Brew"] = {
203522,
},
["Neltharion's Fury"] = {
203524,
203526,
214872,
1223268,
1223269,
},
["Re-use Toy Conversion"] = {
203531,
203532,
},
["Black Icey Bling"] = {
203533,
},
["Nightmare Sphere"] = {
203540,
},
["Furious Arcane Explosion"] = {
203542,
},
["Champions: Summon Vehicle (Survival Hunter)"] = {
203544,
},
["Champions: Summon Vehicle (Shaman)"] = {
203547,
},
["River Crash"] = {
203548,
203549,
},
["Blind Fury"] = {
203550,
},
["Prepared"] = {
203551,
203650,
},
["Heart of the Swarm"] = {
203552,
203561,
203635,
203636,
203647,
204545,
364152,
364155,
},
["Focused Growth"] = {
203553,
203554,
347621,
351236,
},
["Demon Blades"] = {
203555,
203796,
290272,
},
["Master of the Glaive"] = {
203556,
213405,
389763,
},
["Sharpened Fang"] = {
203566,
},
["Scales of the Earth Warder"] = {
203567,
203568,
},
["Cosmetic - Frosty Circle (Small)"] = {
203570,
},
["Despawn Mana Focuser"] = {
203572,
},
["Poisoned Apples"] = {
203573,
},
["Dragon Scales"] = {
203576,
203581,
},
["My Beloved Monster"] = {
203577,
},
["Champions: Summon Vehicle (Skyhorn Air)"] = {
203598,
},
["Grievious Leap"] = {
203600,
},
["Immolating Blast"] = {
203603,
203609,
},
["Credit - Speak to Meryl"] = {
203604,
},
["Fencing"] = {
203605,
},
["Conversation - Formation Intro"] = {
203606,
204503,
},
["Slagblast"] = {
203607,
203608,
},
["Cosmetic - Fel Explosion"] = {
203612,
240894,
},
["Reaves Bubbles"] = {
203614,
},
["Searing Shadowflame"] = {
203615,
},
["Summon Lady S'theno"] = {
203616,
},
["Shadowflame Immolation"] = {
203617,
},
["Chaotic Energy"] = {
203618,
203619,
214829,
214831,
234107,
236482,
236551,
239339,
239340,
324989,
324990,
324991,
324998,
},
["Skilled Cleave"] = {
203621,
},
["Chaotic Engery"] = {
203622,
205048,
205049,
205050,
},
["Early Spring"] = {
203624,
428937,
},
["Shadow Slagblast"] = {
203625,
203626,
},
["Shaman Puzzle Level 01 Complete"] = {
203627,
},
["Shaman Puzzle Level 02 Complete"] = {
203628,
},
["Shaman Puzzle Level 03 Complete"] = {
203629,
},
["Shaman Puzzle Level 04 Complete"] = {
203630,
},
["Shaman Puzzle Level 05 Complete"] = {
203631,
},
["Servant: Lady S'theno"] = {
203633,
203663,
},
["Raptor's Cry"] = {
203638,
203640,
},
["Arcane"] = {
203642,
219834,
226028,
226029,
226030,
1239154,
},
["Noble's Elementium Signet Bling"] = {
203657,
},
["Champions: Summon Vehicle (Warrior)"] = {
203658,
},
["Start Interrogation Scene"] = {
203660,
},
["Lure Nightborne"] = {
203662,
},
["Rip To Shreds"] = {
203666,
215920,
},
["Nightmare Bloom"] = {
203667,
203672,
203686,
203687,
203690,
205278,
205945,
207681,
211497,
220938,
225699,
},
["Fluffy, Go"] = {
203669,
218955,
},
["Explosive Force"] = {
203670,
},
["Club Slam"] = {
203671,
},
["Hellcarver"] = {
203673,
},
["Senegos Scene"] = {
203674,
214276,
},
["Transporting"] = {
203675,
241271,
245565,
245573,
},
["Summon Battlelord Gaardoun"] = {
203676,
203721,
},
["Felfire Empowerment"] = {
203682,
},
["Touched by Felfire"] = {
203683,
},
["Cosmetic - Shine Bright"] = {
203692,
},
["Slab Lob"] = {
203694,
203695,
},
["Bear Paws State"] = {
203696,
},
["Making Friends"] = {
203703,
203705,
336657,
},
["Horn State"] = {
203708,
},
["Gift of the Wild"] = {
203709,
1262034,
},
["Rocket Man"] = {
203711,
},
["Level 01 Victory"] = {
203714,
310213,
},
["Level 02 Victory"] = {
203715,
310214,
},
["Level 03 Victory"] = {
203716,
310215,
},
["Level 04 Victory"] = {
203717,
310216,
},
["Level 05 Victory"] = {
203718,
310217,
},
["Demon Spikes"] = {
203720,
203819,
321028,
391159,
},
["Hunter Order Hall"] = {
203722,
},
["Summon Ashtongue Warrior"] = {
203725,
203726,
},
["Summon Monkey King"] = {
203730,
217304,
},
["Master's Descent"] = {
203732,
203734,
},
["Master's Ascent"] = {
203733,
203735,
},
["Spit in Drink"] = {
203739,
},
["Aviana's Blessing"] = {
203740,
203741,
},
["Emerald Ring"] = {
203743,
203744,
},
["Gentle Push"] = {
203745,
},
["Mastery: Fel Blood"] = {
203747,
321299,
},
["Clipped Wings"] = {
203748,
215094,
350748,
},
["Hunter's Bounty"] = {
203749,
},
["Dispel Illusions"] = {
203750,
203887,
217756,
230392,
},
["Superior Trapper"] = {
203751,
},
["Hunter's Guile"] = {
203752,
},
["Terms of Engagement"] = {
203754,
265895,
265896,
265898,
},
["Aspect of the Skylord"] = {
203755,
203927,
},
["From Behind"] = {
203756,
},
["Eagle's Bite"] = {
203757,
},
["Sniff Out"] = {
203759,
391521,
391565,
},
["Detector"] = {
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
["Reverse Cast Ride Jandvik Boat"] = {
203763,
},
["Ride Jandvik Boat"] = {
203764,
},
["Call Defiled Spirit"] = {
203766,
207573,
},
["Defiled Spirit"] = {
203768,
203772,
},
["Defiled Vines"] = {
203770,
},
["Defiled Eruption"] = {
203771,
},
["Kill Credit: Attack and Assail"] = {
203773,
},
["First Avenger"] = {
203776,
327225,
},
["Eject Jandvik Cannon Passenger"] = {
203781,
},
["Gazing"] = {
203790,
203802,
203803,
203804,
205274,
220442,
255985,
255986,
312493,
359624,
},
["Last Defender"] = {
203791,
},
["In the Arena"] = {
203793,
},
["Talonclaw Marker"] = {
203807,
},
["Honorable Pennant"] = {
203808,
203812,
203814,
},
["Corruption of the Dream"] = {
203809,
204008,
204009,
204010,
204245,
205528,
},
["Drowsy"] = {
203810,
388053,
460879,
460881,
},
["Rabbit out of a Hat"] = {
203811,
203818,
239529,
239540,
239560,
239561,
},
["Corrupted Burst"] = {
203817,
203827,
203828,
},
["Eternal Black Diamond Ring"] = {
203820,
},
["Yalia Arrives"] = {
203821,
},
["Grove Expulsion"] = {
203822,
},
["Chrono Shard Spawn Visual"] = {
203823,
},
["Waking Up"] = {
203824,
226072,
},
["Akazamzarak's Hat"] = {
203826,
239526,
},
["Nothing Up My Sleeve"] = {
203830,
},
["Time Split"] = {
203833,
},
["Chrono Shard Pulse Visual"] = {
203835,
203878,
},
["Siphon Spirit"] = {
203837,
203839,
203840,
203888,
205474,
224438,
319560,
319562,
319563,
319940,
},
["Despawn Dummy"] = {
203841,
},
["Prestigious Pennant"] = {
203843,
203846,
203849,
},
["Elite Pennant"] = {
203844,
203847,
203850,
},
["Esteemed Pennant"] = {
203845,
203848,
203852,
},
["Adventurer's Darter"] = {
203853,
},
["Never Trust a Mage"] = {
203857,
203863,
},
["Combined Effort"] = {
203860,
},
["Statuification"] = {
203862,
},
["Pandaren Balloon"] = {
203866,
},
["Blessing of Shaohao"] = {
203870,
},
["Valtrois Talking Head 01"] = {
203873,
},
["Servant: Kayn Sunfury"] = {
203874,
},
["Servant: Altruis the Sufferer"] = {
203875,
},
["Teleport: Monk Order Hall"] = {
203876,
},
["Summon Balloon"] = {
203877,
},
["Spark Discharge"] = {
203879,
203880,
},
["Summon Chrono Shard"] = {
203881,
},
["Banish In Time"] = {
203882,
203883,
203922,
203941,
215627,
},
["Cancel Cat Form"] = {
203885,
},
["Arcane Senses"] = {
203886,
},
["Summon Jandvik Citizen 01"] = {
203889,
},
["Summon Underbelly Guard"] = {
203892,
},
["Flanking Shred"] = {
203898,
294335,
},
["Summon Jandvik Citizen 02"] = {
203899,
},
["Summon Jandvik Citizen 03"] = {
203900,
},
["Summon Jandvik Citizen 04"] = {
203901,
},
["Summon Jandvik Citizen 05"] = {
203902,
},
["Summon Jandvik Citizen 06"] = {
203903,
},
["Summon Jandvik Citizen 07"] = {
203904,
},
["Summon Jandvik Citizen 08"] = {
203905,
},
["Summon Jandvik Citizen 09"] = {
203906,
},
["Summon Jandvik Citizen 10"] = {
203907,
},
["Summon Jandvik Citizen Master"] = {
203908,
},
["Shield & Helm"] = {
203910,
},
["Arena Teleport"] = {
203911,
},
["Prototype F"] = {
203912,
383668,
},
["Prototype D"] = {
203913,
},
["Banished In Time"] = {
203914,
},
["Thar She Blows Marker"] = {
203915,
},
["Talonclaw Debuff Driver"] = {
203919,
},
["Jump to Arms Scenario"] = {
203920,
203921,
},
["Taking Power"] = {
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
["Lens Spawn Spell"] = {
203926,
},
["Turn"] = {
203928,
},
["Summon Jandvik Warrior 01"] = {
203929,
},
["Summon Jandvik Warrior 02"] = {
203930,
},
["Summon Jandvik Warrior 03"] = {
203931,
},
["Summon Jandvik Warrior 04"] = {
203932,
},
["Summon Jandvik Warrior 05"] = {
203933,
},
["Summon Jandvik Warrior Master"] = {
203934,
},
["Lost In Time"] = {
203935,
},
["Summon Jandvik Warrior 06"] = {
203936,
},
["Summon Jandvik Warrior 07"] = {
203937,
},
["Summon Jandvik Warrior 08"] = {
203938,
},
["Summon Jandvik Warrior 09"] = {
203939,
},
["Summon Jandvik Warrior 10"] = {
203940,
},
["Fully Healed"] = {
203942,
203943,
},
["Clear Disguise"] = {
203944,
},
["Brambles"] = {
203953,
203958,
213709,
1258177,
1258178,
1258179,
1258180,
1285733,
1322044,
1322045,
1322046,
1322047,
1330193,
},
["Earthshattering Slash"] = {
203956,
278720,
},
["Hiding in Plain Sight"] = {
203959,
},
["Valtrois Talking Head 02"] = {
203960,
},
["Galactic Guardian"] = {
203964,
213708,
},
["Nightmare Bond"] = {
203966,
203969,
},
["Ignite Throndyr' Pyre"] = {
203967,
},
["Savage Stomping"] = {
203968,
203971,
},
["Custom AI"] = {
203970,
208726,
208740,
211407,
211492,
},
["Valtrois Talking Head 03"] = {
203973,
},
["Earthwarden"] = {
203974,
203975,
},
["Revert Travel Form"] = {
203979,
255543,
287120,
},
["Soul Fragments"] = {
203981,
210788,
1245577,
1245584,
},
["See Thisalee"] = {
203984,
},
["Teleport From Legion Ship"] = {
203985,
},
["Teleport To Legion Ship"] = {
203986,
},
["Abandon Call of the Wilds"] = {
203987,
},
["Magic Dust"] = {
203988,
},
["Despawn Library Portal"] = {
203990,
},
["Cosmetic Phase Aura"] = {
203991,
204519,
204535,
},
["Toss Darkshard Crystals"] = {
203993,
},
["Toss Hops"] = {
203994,
204392,
},
["Toss Blackwort"] = {
203995,
},
["Perfect Storm Brew"] = {
203997,
},
["Follower: Chen Stormstout"] = {
203998,
},
["Toss Sack"] = {
203999,
},
["HMC TEST - KURT"] = {
204000,
},
["Outro Conversation"] = {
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
212419,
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
216104,
216147,
216742,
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
239845,
239849,
239851,
239854,
239858,
239862,
239865,
239867,
239870,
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
245643,
245897,
249021,
251017,
251425,
251427,
251429,
251431,
251433,
251435,
251437,
251439,
251441,
253016,
257081,
258895,
258937,
259119,
263493,
263531,
263805,
263880,
263890,
264044,
264183,
264843,
267131,
267285,
267393,
267439,
267506,
269189,
269210,
269212,
270247,
270254,
270256,
270941,
270942,
270945,
270946,
270950,
270951,
271061,
271064,
271066,
271152,
271154,
271156,
271158,
271160,
271162,
272161,
272162,
272163,
273160,
273165,
273188,
273206,
273208,
273211,
273213,
273400,
273410,
273426,
273576,
273580,
273639,
273793,
273802,
273966,
274029,
274037,
274423,
274953,
274967,
275088,
275115,
275286,
275290,
275627,
275645,
276270,
276273,
276285,
276287,
277369,
277371,
277642,
281347,
306967,
306994,
306999,
324712,
326852,
326861,
327538,
327970,
327972,
328811,
329057,
329180,
329357,
329899,
330950,
331361,
331374,
331467,
331626,
332139,
332220,
332349,
332589,
333823,
334426,
335667,
336019,
},
["Guttural Roars"] = {
204012,
},
["Blessing of Salvation"] = {
204013,
204015,
},
["King Mrgl Mrgl Intro Convo"] = {
204014,
204671,
},
["See Fish"] = {
204016,
},
["King Mrgl Mrgl Outro Convo"] = {
204017,
204678,
},
["Blessing of Spellwarding"] = {
204018,
},
["Blessed Hammer"] = {
204019,
204301,
229976,
250711,
250712,
250713,
250714,
264086,
264089,
290490,
332894,
332895,
343031,
343032,
343035,
343036,
343039,
343044,
362914,
362915,
397660,
397661,
397662,
397663,
397664,
397665,
420091,
420092,
},
["Fiery Brand"] = {
204021,
204022,
207744,
207771,
209245,
209247,
320962,
343010,
},
["Crusader's Judgment"] = {
204023,
},
["Summon Test Vehicle"] = {
204026,
},
["Summon Moose"] = {
204027,
},
["Starving"] = {
204029,
252322,
313662,
338351,
},
["Eyebomb"] = {
204032,
204039,
204118,
204121,
204123,
},
["Farmer Vehicle: Maintain"] = {
204033,
204047,
204049,
},
["Farmer Vehicle: Summon"] = {
204034,
204037,
},
["_JKL - push action set to player"] = {
204038,
},
["Lingering Flame"] = {
204050,
},
["Consecrated Ground"] = {
204054,
268918,
268923,
343095,
343096,
343097,
400643,
402254,
403724,
414554,
414555,
419277,
419280,
419281,
436980,
},
["Trigger Brandolf Comment"] = {
204055,
},
["Ghosty Flicker"] = {
204063,
204064,
1270630,
},
["Lunar Beam"] = {
204066,
204069,
414613,
1270292,
},
["Soulspike Empowerment"] = {
204072,
},
["Righteous Protector"] = {
204074,
},
["Reward Chest FX"] = {
204076,
},
["Final Stand"] = {
204077,
204079,
271411,
278804,
326329,
406984,
},
["Deathchill"] = {
204080,
204085,
233395,
},
["On the Trail"] = {
204081,
},
["Bullseye"] = {
204089,
204090,
},
["Soulstone Empowerment"] = {
204091,
},
["Bound in Shadow"] = {
204093,
},
["Shades of Taerar"] = {
204100,
204109,
204110,
},
["Galarthus and NB Ping"] = {
204102,
},
["Emblazoned Swipe"] = {
204114,
},
["Attached Explosives"] = {
204120,
},
["Shadow Torture"] = {
204125,
},
["Summon Decoy"] = {
204126,
},
["Dungeon Tank Healing"] = {
204127,
},
["aedm2"] = {
204128,
},
["Tundra Stalker"] = {
204132,
279941,
279942,
},
["Conversation - Thoradin Torture"] = {
204134,
},
["Frozen Center"] = {
204135,
232520,
},
["Grub Spawn"] = {
204137,
},
["Empowered Mana Shield"] = {
204138,
},
["Knight Templar"] = {
204139,
},
["Shield of Eyes"] = {
204140,
},
["Bounding Flames"] = {
204142,
204144,
},
["Murder Machine"] = {
204143,
},
["Custom AI Disable"] = {
204145,
},
["Summon Reward Chest FX"] = {
204146,
},
["Baby Winston"] = {
204148,
},
["Quick Step"] = {
204149,
},
["Aegis of Light"] = {
204150,
204335,
215995,
216109,
227558,
237379,
237384,
241186,
243393,
243598,
244085,
248691,
248850,
353367,
358934,
},
["Summon Slifna"] = {
204152,
},
["Spotlight (Blue - World)"] = {
204158,
},
["Resonating Strike"] = {
204159,
204170,
},
["Chill Streak"] = {
204160,
204165,
204167,
204199,
305392,
426666,
427272,
},
["Deploy Decoy"] = {
204162,
},
["Prestigious War Wolf"] = {
204166,
},
["Taken"] = {
204171,
},
["Empower Valtrois"] = {
204176,
204178,
},
["Feed Valtrois"] = {
204182,
204184,
},
["Valtrois Hunger State"] = {
204185,
},
["Decoy Taunt"] = {
204186,
},
["Wild Protector"] = {
204190,
204205,
204358,
},
["Summon Trap Rune"] = {
204192,
227722,
229048,
},
["Purge the Wicked"] = {
204197,
204213,
451738,
451740,
1250218,
1307439,
1307452,
1307453,
1307454,
1320475,
},
["Shield Explosion"] = {
204208,
},
["Ballista Dismantle"] = {
204214,
},
["Encroaching Shadows"] = {
204215,
251031,
307312,
307314,
307316,
307317,
307318,
307319,
391235,
449332,
449335,
449685,
453869,
453870,
472568,
},
["From Behind!"] = {
204216,
},
["Mark of the Windrunner"] = {
204219,
},
["Rabid Frenzy"] = {
204222,
204223,
322930,
322931,
323640,
323641,
},
["Rage of Sargeras"] = {
204225,
207417,
},
["Bloodied Blade"] = {
204227,
241093,
260401,
458753,
460499,
460500,
},
["Naralax's Scent"] = {
204228,
},
["Activate Door"] = {
204229,
},
["Naralex's Camp"] = {
204230,
},
["Following The Scent"] = {
204231,
},
["Summon Rok'nash Eel"] = {
204232,
},
["Following the Scent"] = {
204233,
204234,
},
["Tormenting Eye"] = {
204243,
234428,
240548,
},
["Summon Rok'nash Eel (Instant)"] = {
204244,
},
["Tormenting Fear"] = {
204246,
},
["Purifying Waters"] = {
204247,
204248,
333188,
},
["Event - Spawn Portals"] = {
204249,
},
["Cancel Following the Scent"] = {
204250,
},
["Flotsam Sleep"] = {
204253,
},
["Clear Clones"] = {
204259,
345758,
},
["Shining Force"] = {
204263,
},
["Eye On the Prize: Taking Power 02"] = {
204265,
},
["Voodoo Mastery"] = {
204268,
},
["Rippling Waters"] = {
204269,
204281,
},
["World - Send General Trigger 1 To Self - 120s - 50% fail - Spawn"] = {
204272,
233476,
233477,
233478,
233479,
},
["Clones Cheer"] = {
204274,
},
["Arcanoslash"] = {
204275,
205200,
},
["Shield Projector"] = {
204278,
},
["Summon Portals"] = {
204279,
},
["Tesla Cannon"] = {
204280,
230372,
},
["Dark Trap"] = {
204282,
},
["Broken Shard"] = {
204284,
},
["LOS Blocker"] = {
204289,
204291,
209972,
209974,
},
["Crystalline Fragments"] = {
204292,
204306,
204509,
209696,
209958,
},
["Serpent Queen Spawn Conversation"] = {
204299,
},
["Conversation - Tomb Intro"] = {
204318,
},
["Counterstrike Totem"] = {
204331,
208990,
208997,
},
["Purse Pummel"] = {
204334,
},
["Raging Bite"] = {
204339,
},
["Har'kess Snack"] = {
204340,
},
["Frostbolt (Sarah test missile)"] = {
204342,
},
["Shadow Pool"] = {
204345,
355137,
},
["Conversation: Valtrois and Leylines (\"Feeding Shal'Aran\")"] = {
204346,
},
["Conversation: Quest Accept (\"Feeding Shal'Aran\")"] = {
204347,
},
["Rune Blast"] = {
204351,
469131,
},
["Thunderwolf"] = {
204352,
204354,
},
["Cancel Auras"] = {
204353,
292342,
292470,
298313,
298315,
300352,
305604,
330759,
347989,
387891,
430210,
},
["Objective Complete"] = {
204355,
350493,
},
["Cosmetic - Big Shadow Explosion"] = {
204356,
},
["Cosmetic - Soulgorged"] = {
204360,
},
["Conversation - Tomb Corruption"] = {
204363,
},
["Conversation - Miniboss Emerges"] = {
204364,
},
["Leader of the Clan"] = {
204365,
},
["Prisoners of Greystone"] = {
204367,
204368,
207243,
207245,
},
["Bitestone Burglary"] = {
204369,
204370,
},
["Call of the Scorpid"] = {
204371,
204372,
210080,
210172,
},
["Arcane Tether"] = {
204373,
204378,
204529,
204531,
211659,
214966,
214977,
470216,
},
["Stonebinder Bounty"] = {
204374,
204375,
},
["Scorpid Tail"] = {
204376,
209787,
209791,
441604,
441607,
},
["Acidic Fragments"] = {
204381,
214651,
214652,
214654,
214657,
214718,
},
["Elemental Attunement"] = {
204385,
1263288,
},
["Aquatic Affinity"] = {
204388,
},
["Fire and Ice"] = {
204389,
204391,
247526,
382886,
},
["Cosmetic - Miniboss Reveal"] = {
204394,
},
["Control of Lava"] = {
204395,
236746,
},
["Summon Chen's Boat"] = {
204396,
},
["Earthfury"] = {
204398,
204399,
429051,
429052,
429054,
429057,
},
["Teleport: Aegira's Meadery"] = {
204401,
},
["Traveling Storms"] = {
204403,
},
["Chen Holding Sack"] = {
204404,
},
["Fel Machinations: Soul Vortex"] = {
204405,
227056,
},
["Lightning Lasso"] = {
204437,
305483,
305484,
305485,
371792,
},
["Aegira Talking Head 1"] = {
204438,
},
["Chen Talking Head 2"] = {
204439,
},
["Phased Movement"] = {
204441,
204442,
},
["Lightning Slash"] = {
204443,
204444,
},
["Holy Pool"] = {
204445,
},
["Chitinous Exoskeleton"] = {
204448,
204975,
206947,
},
["Akazamzarak's Portal"] = {
204454,
},
["Launch Champion's Return"] = {
204458,
},
["Exoskeletal Vulnerability"] = {
204459,
},
["Volatile Rot"] = {
204463,
204470,
204777,
},
["Shoot Plague Gel"] = {
204464,
},
["Safari Hat Test"] = {
204467,
},
["Spray Plague"] = {
204469,
204478,
},
["Chilling Darkness"] = {
204472,
204479,
},
["Disrupt Summoner"] = {
204474,
},
["Drain Orb"] = {
204487,
},
["Mistladen Windfury"] = {
204495,
204496,
204505,
},
["Nightmare Shield"] = {
204511,
},
["Will of Azshara"] = {
204515,
},
["Soul Exhaustion"] = {
204517,
242037,
348434,
348978,
348983,
355376,
358164,
1300235,
1300516,
},
["Druid Order Formation"] = {
204538,
},
["Purging Gaze"] = {
204539,
220640,
},
["Nature's Confluence 2"] = {
204541,
},
["Nature's Confluence"] = {
204542,
},
["Assign Druid Spell Bar"] = {
204543,
},
["Follower: Mog'dorg the Wizened"] = {
204547,
},
["Follower: The Great Akazamzarak"] = {
204570,
},
["Create Trap Rune"] = {
204575,
},
["Naga Harpoon"] = {
204579,
204580,
204586,
204587,
},
["Activate Countermeasure"] = {
204588,
},
["Impaled Naga Trident"] = {
204589,
},
["Crackling Shards"] = {
204592,
204602,
204603,
204609,
204692,
217611,
},
["Impaled Vrykul Axe"] = {
204594,
},
["Conversation - Madness Conversation"] = {
204595,
},
["Ping Apothecary Curseheart"] = {
204600,
},
["Khadgar's Shield"] = {
204601,
},
["Fel Prison Summon Trigger"] = {
204606,
},
["Death Grip Source"] = {
204610,
},
["Fake Shadow Death Grip"] = {
204612,
204615,
204620,
},
["Fel Prison Instakill"] = {
204618,
},
["Aerialist"] = {
204624,
204626,
221171,
},
["Ping Captured Vrykul Aura"] = {
204634,
},
["Ping Captured Vrykul"] = {
204639,
},
["Greater Bulwark"] = {
204640,
},
["Embedded Artifact Visual on Corpse"] = {
204641,
},
["Shocking Earth"] = {
204647,
},
["Lesser Bulwark"] = {
204648,
375995,
375996,
1239002,
},
["Reckless"] = {
204653,
458580,
458592,
},
["Balanced"] = {
204654,
},
["Bloodreap"] = {
204659,
204660,
},
["Goodbye Runetotem"] = {
204662,
},
["Runetotem Flight"] = {
204663,
},
["Runetotem Flight Remove"] = {
204664,
},
["Naga Intro Convo"] = {
204679,
},
["Nature's Recovery"] = {
204680,
267277,
},
["Naga Outro Convo"] = {
204681,
},
["Dark Whisper"] = {
204683,
},
["Launch Mission Complete"] = {
204687,
204826,
},
["Fire Infused"] = {
204690,
409175,
409185,
410671,
},
["Calling the Stone"] = {
204693,
},
["Scorpid Swarm"] = {
204697,
204698,
},
["Summon Galarthus for Micro"] = {
204699,
},
["Summon NPC"] = {
204701,
209283,
210441,
210620,
212664,
217285,
291279,
294053,
299503,
299897,
300115,
316409,
334461,
339110,
340044,
},
["Rusty Hook"] = {
204702,
},
["Iceblock 1.5"] = {
204704,
},
["Warrior Vehicle: Maintain"] = {
204705,
},
["Champion Vehicle: Teleport"] = {
204706,
211273,
},
["Cyclonic Vortex"] = {
204713,
204851,
204854,
247049,
247051,
},
["Dwarf Female Carrying Sack"] = {
204716,
},
["Aerial"] = {
204720,
},
["Dummy Ping"] = {
204721,
258849,
263451,
},
["Volatile Chitin"] = {
204733,
210165,
},
["Arrow of the Phoenix"] = {
204734,
204850,
247048,
},
["Rain of Felfire"] = {
204736,
241985,
242026,
338409,
338410,
344546,
1215200,
1215201,
1216555,
1287454,
1294882,
1294884,
1294894,
1294895,
1294896,
},
["Toxic Chitin"] = {
204742,
204744,
204748,
204751,
},
["Boss Reveal Scene: Arms Warrior"] = {
204743,
},
["Cancel/Complete Scene - Arms Warrior Boss Reveal"] = {
204746,
},
["Ride Vehicle (Cancel Shapeshift)"] = {
204749,
},
["Placing Jandvik Banner"] = {
204753,
204803,
204804,
204805,
204806,
204807,
205732,
},
["Allow Rot Cast"] = {
204755,
},
["Burning Explosion"] = {
204757,
288221,
288393,
289469,
},
["Permanent Feign Death (NO Stun, Untrackable, Immune) var2"] = {
204758,
},
["Cursed of Elune"] = {
204764,
},
["Taking the Blade"] = {
204771,
206357,
206360,
},
["Maelstrom Fly In Intro Scene"] = {
204772,
},
["Drown"] = {
204773,
204774,
303200,
1295664,
1295665,
1295666,
1295667,
1295668,
},
["Remove Self"] = {
204776,
},
["Drifting Away"] = {
204779,
},
["Travel to the Maelstrom with Mylra"] = {
204780,
210079,
},
["Abandon Quest - Warrior Order Formation"] = {
204781,
205548,
},
["Abandon Quest - Prot Warrior"] = {
204782,
204783,
},
["Abandon Quest - Fury Warrior"] = {
204784,
204785,
},
["Abandon Quest - Shadow Priest"] = {
204786,
204787,
},
["Abandon Quest - Survival Hunter"] = {
204788,
204789,
},
["Curse of the Mists"] = {
204795,
204802,
},
["Summon Test Burd DNT"] = {
204812,
},
["Warm Up Ulthalesh Scenario"] = {
204816,
},
["Cancel Fade to Black"] = {
204818,
},
["Ulthalesh"] = {
204819,
},
["Ride Sea Giant Vehicle"] = {
204821,
},
["Reverse Cast Ride Sea Giant Vehicle"] = {
204823,
},
["Summon Sea Giant Vehicle"] = {
204824,
},
["Fel Slime"] = {
204828,
204829,
204840,
209020,
209021,
209139,
236359,
},
["Summon Remulos"] = {
204836,
205654,
205709,
},
["AI Cast"] = {
204838,
216206,
216219,
216222,
216405,
221256,
223321,
223450,
224157,
224358,
234122,
236735,
236736,
236738,
245758,
245892,
248161,
249811,
251360,
259573,
277683,
281464,
286075,
291551,
292582,
292957,
298071,
310053,
311257,
311258,
311259,
315621,
315632,
317527,
319372,
329358,
334306,
339418,
341334,
342225,
342343,
342567,
343959,
344099,
344628,
},
["Whirling Maelstrom"] = {
204839,
205318,
},
["Fel Coalesce"] = {
204845,
204846,
204847,
228665,
228666,
228667,
},
["Awakening Roots"] = {
204852,
},
["Teleport to Riverbend"] = {
204855,
},
["Empowered Slime"] = {
204856,
},
["Risstyn's Portal"] = {
204857,
231030,
},
["Summon Risstyn's Portal"] = {
204858,
},
["Summon Risstyn"] = {
204860,
},
["Ping Risstyn - Exit Portal"] = {
204861,
},
["Mother's Roar"] = {
204866,
204869,
204907,
204908,
},
["Activate Arcane Ward"] = {
204867,
},
["Arcane Ward"] = {
204868,
204870,
204887,
216836,
240706,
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
1296546,
1296948,
},
["Owlkitten Perimeter"] = {
204871,
211795,
},
["Owlkitten Fear"] = {
204872,
},
["Frozen Skin"] = {
204875,
},
["Summon Bileflinger"] = {
204882,
},
["Combine Pages"] = {
204888,
},
["Arcane Ward Visual"] = {
204889,
},
["Combine Chapters"] = {
204890,
},
["Cosmetic - Shadow Wall Flame"] = {
204891,
},
["Mother Lode"] = {
204893,
204924,
204931,
},
["Transform Bugs"] = {
204894,
220976,
},
["Soul Slash"] = {
204895,
},
["Apocalyptic Deathblade"] = {
204897,
},
["Champions: Summon Vehicle (Miner)"] = {
204900,
227017,
},
["Soul Rending"] = {
204909,
217996,
},
["Fling Bile"] = {
204913,
},
["Divine Punisher"] = {
204914,
216762,
},
["Summon Fetid Deathstalker"] = {
204915,
},
["Sashj'tar Brainsucker Ping"] = {
204916,
},
["Mining Trap - Enormous Leystone Seam"] = {
204918,
},
["Avengers Reach"] = {
204920,
},
["Seraphim's Blessing"] = {
204927,
205069,
210532,
213646,
225057,
225120,
248878,
290788,
290789,
},
["Cobra Venom"] = {
204928,
204937,
},
["Law and Order"] = {
204934,
},
["Arcane Fury"] = {
204935,
212004,
304180,
389686,
},
["The Dread Mark"] = {
204936,
},
["Summon Naralex"] = {
204938,
205869,
219470,
},
["Mark of the Accursed"] = {
204943,
204944,
},
["Doom Winds"] = {
204945,
214284,
335902,
335903,
335904,
384352,
466772,
469270,
},
["Dreamgrove Aura"] = {
204949,
},
["Sleeping Dust"] = {
204952,
204953,
204955,
204958,
},
["Summon Shadow Beasts"] = {
204965,
204966,
},
["Barbed Bite"] = {
204967,
},
["Hemoraging Barbs"] = {
204968,
},
["Sea Giant Cannon Shot"] = {
204977,
},
["Sea Giant Cannon Shot Impact"] = {
204978,
},
["Jurisdiction"] = {
204979,
204980,
402971,
},
["Mining Trap - Massive Leystone Deposit"] = {
204981,
},
["Cosmetic - Oozeling"] = {
204985,
},
["Ice Smash"] = {
204989,
},
["Unlocking Sashj'tar Cache"] = {
204992,
},
["Bonanza"] = {
204993,
204994,
},
["Thunder Storm"] = {
205002,
266009,
266012,
266019,
266021,
266053,
266054,
266055,
},
["Worldbreaking Stomp"] = {
205006,
205303,
},
["Mining Trap - Leystone Outcropping"] = {
205009,
},
["Die Over 3 Seconds"] = {
205012,
},
["Teleport: Duskwood"] = {
205013,
},
["Wall Punch"] = {
205017,
},
["Infested Corruptor Visuals"] = {
205018,
},
["_JKL - Multiple Resource Type"] = {
205019,
},
["Arcane Familiar"] = {
205022,
210126,
},
["Lonely Winter"] = {
205024,
},
["Bone Chilling"] = {
205027,
205766,
1308659,
},
["Frozen Touch"] = {
205030,
},
["Charged Up"] = {
205032,
216933,
},
["Ice Ward"] = {
205036,
},
["Arctic Gale"] = {
205038,
},
["Erosion"] = {
205039,
210134,
210154,
215702,
},
["Dalaran Portal Stone"] = {
205040,
},
["Infested Mind"] = {
205043,
225943,
},
["Cosmetic Empowering Aura"] = {
205052,
},
["Brimstone Destroyer Core"] = {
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
["Light State"] = {
205056,
},
["Hidden Power"] = {
205057,
216864,
},
["Mining Trap - Brimstone Destroyer Core"] = {
205060,
},
["Collar of Domination"] = {
205061,
},
["Alliance Faction Swap"] = {
205062,
},
["Horde Faction Swap"] = {
205063,
},
["Void Torrent"] = {
205065,
214860,
263165,
289577,
304969,
305036,
307863,
307866,
317581,
317582,
317583,
1214665,
1214714,
1215010,
1215786,
1270344,
},
["Spread Infestation"] = {
205070,
},
["Discovering"] = {
205071,
205079,
205083,
205085,
205086,
205087,
205176,
205253,
205257,
205457,
216767,
},
["Remove Control"] = {
205072,
},
["Summon Storm"] = {
205074,
394936,
394937,
},
["DW Weapon Equipped Passive"] = {
205075,
},
["2H Weapon Equipped Passive"] = {
205076,
},
["1H Weapon Equipped Passive"] = {
205077,
},
["Wrath's Shield"] = {
205082,
},
["Void Terror"] = {
205084,
},
["Blazing Hellfire"] = {
205088,
205089,
205258,
205259,
206881,
206882,
218624,
218625,
233160,
233161,
1246804,
1246805,
1297071,
1297074,
},
["Fel Blind"] = {
205097,
},
["Down to Azsuna: Unlearned Taxi Dalaran --> Azsuna - Alliance"] = {
205098,
},
["Down to Azsuna: Zone Title Client-Side Scene"] = {
205104,
},
["Bladeweaving"] = {
205106,
},
["Ravenous Assault"] = {
205107,
205108,
},
["Drained Essence"] = {
205110,
1228086,
},
["Destructive Whirlwind"] = {
205115,
205116,
226386,
226389,
232208,
232211,
},
["Summon Hunter Guide"] = {
205137,
},
["Herbalism Trap - Flourishing Foxflower"] = {
205139,
},
["Archavon's Heavy Hand"] = {
205144,
},
["Demonic Calling"] = {
205145,
205146,
1276947,
},
["Eerie Fermentation"] = {
205147,
243943,
},
["Reverse Entropy"] = {
205148,
266030,
},
["Force Equip"] = {
205152,
208779,
211764,
214715,
447467,
1246071,
},
["Elfbane Attack Building"] = {
205153,
},
["Mecha-Bond Imprint Matrix"] = {
205154,
209646,
},
["Green Slime Cosmetics"] = {
205156,
},
["Watcher"] = {
205158,
205162,
382416,
},
["Inspiring Shout"] = {
205163,
},
["Felwort Beam"] = {
205166,
},
["TEST Sea Giant Cannon Scatter Shot"] = {
205167,
},
["TEST Sea Giant Cannon Scatter Shot Controller"] = {
205168,
},
["Ettin Custom Walk"] = {
205174,
},
["Foxflower Cluster"] = {
205177,
},
["Soul Effigy"] = {
205178,
205247,
205260,
205277,
},
["Phantom Singularity"] = {
205179,
205246,
205276,
},
["Summon Darkglare"] = {
205180,
334183,
387278,
},
["Down to Azsuna: Teleport at End of Client-Side Scene"] = {
205182,
},
["Roaring Blaze"] = {
205184,
372476,
372487,
372490,
429360,
1244310,
},
["Revolt"] = {
205186,
205197,
},
["Dreadbite"] = {
205196,
271971,
1213251,
1213884,
},
["Death Penalty"] = {
205201,
348619,
403607,
403608,
},
["Down to Azsuna: Unlearned Taxi Dalaran --> Azsuna - Horde"] = {
205203,
},
["Down to Azsuna: Summon Khadgar in Raven Form"] = {
205204,
},
["Down to Azsuna: Naga Invasion Client-Side Scene"] = {
205206,
},
["Chill of the Grave"] = {
205209,
},
["Secret Door Channel - Staellis Left"] = {
205210,
},
["Secret Door Channel - Lady V Mid"] = {
205211,
},
["Secret Door Channel - Lord E Right"] = {
205212,
},
["Empowered Globule"] = {
205213,
},
["Empowered Globule Missile"] = {
205214,
},
["Empowered Globule Missile 02"] = {
205215,
},
["Empowered Globule Summon"] = {
205216,
},
["Stasis Crystal"] = {
205225,
205226,
205230,
205346,
},
["Break Crystal"] = {
205227,
},
["Water Spout Spawn Aura"] = {
205229,
},
["Felhide Gargantuan Death"] = {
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
["Seaforium Depth Charge"] = {
205244,
},
["TEST Sea Giant Charge"] = {
205249,
205262,
},
["Cancel Ritual Spell Bar"] = {
205263,
},
["Reverse Cast: Powder Keg"] = {
205269,
},
["Boss 3 Defeated Convo"] = {
205271,
},
["Wake of Ashes"] = {
205273,
205290,
209122,
214083,
218001,
255937,
255941,
316993,
322723,
357856,
405345,
405350,
430476,
453868,
},
["Boss 4 Intro Convo"] = {
205275,
},
["Energize (Long, DNT)"] = {
205281,
},
["Energize (Short, DNT)"] = {
205282,
},
["Energize (+Energy, DNT)"] = {
205284,
},
["Skinning Trap - Felhide Gargantuan"] = {
205285,
},
["Powder Keg Detonate"] = {
205286,
},
["Worm Safe Fall"] = {
205288,
},
["Boon of the Scorpid"] = {
205289,
},
["Haardgrim"] = {
205295,
},
["Alrik"] = {
205296,
},
["Flames of Azzinoth"] = {
205312,
},
["Fel Lance"] = {
205313,
205315,
206966,
233810,
233821,
},
["Black Rook Hold Sun Test"] = {
205314,
},
["Strike of the Windlord"] = {
205320,
205414,
214854,
222029,
392983,
395519,
395521,
},
["Set Health (Random 15%-55%)"] = {
205322,
244971,
},
["Failed Spell"] = {
205323,
},
["7.0 Artifacts - Druid"] = {
205324,
223830,
226769,
226780,
},
["Sylvanas Guardian Aura"] = {
205325,
},
["Invigorating Shout"] = {
205326,
205327,
},
["Gloom"] = {
205329,
205866,
205868,
205870,
206758,
222873,
222876,
223197,
223200,
223201,
223205,
364031,
443399,
443403,
443724,
444523,
448078,
449374,
449795,
1245391,
1245417,
1245500,
1265877,
},
["Ping Jale"] = {
205333,
},
["Flight to Shipwreck Cove"] = {
205336,
},
["Resinous Slime"] = {
205338,
},
["Hellsquid Sting"] = {
205339,
},
["Scale of the Earthwarden"] = {
205340,
208562,
208571,
},
["Conflagration Flare Up"] = {
205345,
},
["Phase Nixxer Tracking Flag"] = {
205349,
},
["Demon Hunter"] = {
205356,
212611,
217311,
462065,
},
["Bola Shot"] = {
205365,
},
["Soar to Trueshot Lodge"] = {
205366,
},
["Teleport: Black Rook Hold"] = {
205373,
426400,
},
["Teleport: Darkheart Thicket"] = {
205374,
},
["Piloting"] = {
205375,
288065,
385340,
},
["Teleport: Eye of Azshara"] = {
205376,
},
["Teleport: Halls of Valor"] = {
205377,
213529,
228931,
232624,
},
["Teleport: Neltharion's Lair"] = {
205379,
},
["Summon Guardian - Luron"] = {
205381,
},
["Despawn Luron"] = {
205382,
},
["Scythe of Elune"] = {
205387,
},
["Floating Sashj'tar Jar"] = {
205388,
},
["Luron - Assign Kill Credit"] = {
205389,
},
["Teleport: Suramar Catacombs"] = {
205390,
},
["Teleport: Maw of Souls"] = {
205392,
},
["Teleport: Violet Hold"] = {
205394,
},
["Teleport: Vault of the Wardens"] = {
205395,
},
["Clone Kitten"] = {
205396,
},
["Teleport: Suramar Palace"] = {
205397,
},
["Teleport: Emerald Nightmare"] = {
205399,
},
["Spearfishing Credit"] = {
205401,
},
["Luron - Summoned Aura"] = {
205402,
},
["Spearfishing"] = {
205405,
},
["Sheilun's Gift"] = {
205406,
214483,
214501,
214502,
399491,
399494,
399496,
399497,
399510,
},
["Grand Conjunction"] = {
205408,
},
["Desperate Instincts"] = {
205411,
205478,
358528,
},
["Hunter Melee"] = {
205413,
},
["Smash Aura"] = {
205416,
},
["Under Construction"] = {
205419,
315336,
},
["Wailing Arrow"] = {
205421,
205425,
278019,
347609,
348055,
348056,
348064,
354831,
355589,
355596,
355839,
357616,
357617,
357618,
392058,
392060,
392061,
398388,
459805,
459806,
459808,
},
["Globe of Azeroth Visual"] = {
205422,
},
["Communing with Helya"] = {
205424,
209587,
},
["Warm Up Scythe Scenario"] = {
205426,
},
["Flag Treasure Quests"] = {
205427,
},
["Bitestone Enclave Crystal - Assign Kill Credit"] = {
205428,
},
["Star Sign: Crab"] = {
205429,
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
["Marked Shot"] = {
205441,
250121,
250133,
},
["Hunter Ranged"] = {
205442,
},
["Warswords of Valor"] = {
205443,
208578,
},
["Demonic Armor"] = {
205444,
},
["Star Sign: Wolf"] = {
205445,
},
["Conversation - Kathra Fight"] = {
205450,
205451,
205452,
205453,
205454,
205455,
205456,
},
["Despawn Kitten Ping"] = {
205463,
},
["Rocket Skate Fishing"] = {
205466,
222262,
},
["Icicles"] = {
205473,
1246832,
},
["Id"] = {
205477,
205535,
},
["Nathanos Talking Head: Step 2"] = {
205479,
},
["Nathanos Talking Head: Step 3"] = {
205480,
},
["Nathanos Talking Head: Step 4 Part 1"] = {
205481,
},
["Nathanos Talking Head: Step 5 Part 1"] = {
205482,
},
["Nathanos Talking Head: Step 5 Part 2"] = {
205483,
},
["Starburst"] = {
205486,
},
["See Wrath of Dargrul Corpse"] = {
205489,
},
["Play Hub Intro Finale Scene"] = {
205490,
},
["Owlcat King Escort Dummy 1"] = {
205494,
},
["Owlcat King Escort Dummy 2"] = {
205496,
},
["Owlcat King Escort Dummy 3"] = {
205498,
},
["Relearn Skinning Quests"] = {
205500,
280520,
},
["Relearn Herbalism Quests"] = {
205501,
280517,
},
["Relearn Alchemy Quests"] = {
205502,
},
["Relearn Blacksmithing Quests"] = {
205503,
},
["Relearn Enchanting Quests"] = {
205504,
},
["Relearn Engineering Quests"] = {
205505,
},
["Owlcat King Escort Dummy 4"] = {
205506,
},
["Relearn Inscription Quests"] = {
205507,
},
["Relearn Jewelcrafting Quests"] = {
205508,
},
["Relearn Leatherworking Quests"] = {
205509,
},
["Relearn Tailoring Quests"] = {
205510,
},
["Owlcat King Escort Dummy 5"] = {
205511,
},
["Cauterizing Concoction"] = {
205516,
},
["Nathanos Talking Head: Step 4 Part 2"] = {
205519,
},
["Field Dressing"] = {
205522,
236262,
1271926,
},
["1H Weapon Equipped Passive - Dagger"] = {
205524,
},
["Mark for Death"] = {
205531,
205616,
205619,
1293340,
},
["Fog Lightning"] = {
205534,
},
["Maelstrom Pillar Empowerment"] = {
205538,
},
["Abandon Quest - Marks"] = {
205540,
},
["High Chieftains - Clean Up"] = {
205542,
},
["Ghost Aura"] = {
205543,
205544,
329441,
},
["Odyn's Fury"] = {
205545,
205546,
205547,
214871,
227625,
228902,
385059,
385060,
385062,
1223155,
1223156,
},
["Summon Wyrmy Tunkins"] = {
205550,
},
["Coronal Ejection"] = {
205554,
205556,
206464,
208276,
1237287,
1237345,
1237352,
1238176,
},
["Lorna Talking Head 01"] = {
205555,
},
["Lorna Talking Head 02"] = {
205557,
},
["Lorna Talking Head 03"] = {
205558,
},
["Lorna Talking Head 04"] = {
205559,
},
["Lorna Talking Head 05"] = {
205560,
},
["Lorna Talking Head 07"] = {
205561,
},
["Coronal Ejection Visual"] = {
205563,
},
["Lorna Talking Head 06"] = {
205564,
},
["Rogers Talking Head 01"] = {
205565,
},
["Rogers Talking Head 02"] = {
205566,
},
["Rogers Talking Head 03"] = {
205568,
},
["Rogers Talking Head 04"] = {
205569,
},
["Lorna Talking Head 08"] = {
205570,
},
["Lorna Talking Head 09"] = {
205571,
},
["Kill Credit: Return to Dalaran"] = {
205575,
},
["The Dead and the Damned - Abandon"] = {
205576,
205577,
},
["Look at me"] = {
205578,
},
["Show Off"] = {
205579,
426479,
449231,
},
["Stop looking at me"] = {
205583,
},
["Remove Aspirant Buffs"] = {
205586,
},
["Call of Nightmares"] = {
205588,
223117,
223120,
},
["Talonclaw"] = {
205589,
208601,
208602,
},
["Caster Revamp - Precast Animation Test - Shaman"] = {
205590,
},
["Maelstrom Pillar Empowerment FX"] = {
205591,
},
["Echo of the Valkyra"] = {
205592,
205593,
},
["PH - No Charge CD During Battle Cry/Berserker Rage"] = {
205597,
205620,
},
["Awaken the Demon Within"] = {
205598,
207128,
},
["Throw Depth Charge"] = {
205600,
},
["Rushing Vault"] = {
205601,
},
["Rushing Chaos"] = {
205602,
207532,
211495,
},
["Reverse Magic"] = {
205604,
},
["Boosted"] = {
205607,
},
["Spawn Aura - Wyrmy Tunkins"] = {
205608,
},
["Miasma"] = {
205611,
212238,
272540,
341357,
341457,
358624,
358633,
358634,
377582,
1276325,
1276326,
1276327,
1276329,
1276330,
1276676,
1290231,
1290232,
},
["Blackened"] = {
205612,
},
["Summon Sea Turtle Vehicle"] = {
205615,
},
["Ride Sea Turtle Vehicle"] = {
205617,
},
["Reverse Cast Ride Sea Turtle Vehicle"] = {
205618,
},
["TEST Throw Depth Charge"] = {
205622,
},
["Cleansed by Flame"] = {
205625,
208770,
},
["Everlasting Hunt"] = {
205626,
208769,
},
["Jagged Spikes"] = {
205627,
208790,
208796,
212881,
},
["Demonic Trample"] = {
205629,
208645,
213491,
280744,
},
["Illidan's Grasp"] = {
205630,
208175,
208618,
208813,
1233409,
1233417,
1233418,
1233579,
1233589,
},
["TEST Impact Depth Charge"] = {
205634,
},
["Assassin Flare Gun"] = {
205635,
},
["Felsoul Cleave"] = {
205646,
205811,
236543,
239352,
},
["Fel Ejection"] = {
205649,
},
["Passage of Time"] = {
205653,
206819,
206828,
208640,
},
["Toravon's Whiteout Bindings"] = {
205658,
205659,
},
["Shadowfrost Shard"] = {
205660,
208414,
341852,
},
["Savage Momentum"] = {
205673,
},
["Chronomatic Anomaly"] = {
205674,
},
["Alythess's Pyrogenics"] = {
205675,
205678,
},
["Aethril Cluster"] = {
205685,
},
["Dreamleaf Cluster"] = {
205686,
},
["Fjarnskaggl Cluster"] = {
205687,
},
["Starlight Rose Cluster"] = {
205688,
},
["Dire Beast: Basilisk"] = {
205691,
209967,
1218223,
},
["Dire Beast: Gorilla"] = {
205694,
208548,
},
["Herbalism Trap - Flourishing Aethril"] = {
205695,
},
["Cue Pillar Charge Up and Path of Destruction"] = {
205696,
},
["Feretory of Souls"] = {
205702,
},
["Place Glowlamp"] = {
205703,
},
["Fiery Soul"] = {
205704,
337547,
391144,
},
["Haunted Shadows"] = {
205706,
},
["Temporal Orb"] = {
205707,
212874,
213000,
213001,
216030,
216032,
216033,
227217,
376329,
},
["Herbalism Trap - Flourishing Dreamleaf"] = {
205712,
},
["Herbalism Trap - Flourishing Fjarnskaggl"] = {
205713,
},
["Herbalism Trap - Flourishing Starlight Rose"] = {
205714,
},
["Abandon: To The Dreamgrove"] = {
205717,
205722,
},
["Angus Stormbrew"] = {
205719,
},
["Recurrent Ritual"] = {
205721,
214811,
},
["Red Thirst"] = {
205723,
},
["Summon Fake Artifact"] = {
205724,
},
["PH - Can Attack During Aspect of the Turtle"] = {
205730,
},
["Spawn Inconceivable"] = {
205739,
},
["Lurking Eruption"] = {
205741,
208237,
208322,
341544,
341547,
341548,
342497,
342498,
342499,
},
["Morgalash's Aegis"] = {
205742,
205776,
},
["Warrior Skyjump - Finish Jump"] = {
205744,
},
["\"Sir Pugsington\""] = {
205751,
},
["Power Cord of Lethtendris"] = {
205753,
205756,
},
["Arcane Barrier Post Visual"] = {
205764,
},
["Aspect of the Turtle - Pacify Aura"] = {
205769,
},
["Tormenting Fixation"] = {
205770,
205771,
},
["Cool Mold"] = {
205778,
},
["Melt Metal Bar"] = {
205779,
},
["Tormenting Detonation"] = {
205780,
205782,
205794,
},
["Create Metal Bar"] = {
205781,
},
["Enhancement"] = {
205786,
223052,
},
["Elemental"] = {
205787,
223054,
},
["Kel'danath Note 09-10"] = {
205789,
},
["Player Choice - Clear"] = {
205793,
227834,
},
["Hood of Eternal Disdain"] = {
205797,
},
["Ultra-Dense Energy Bar"] = {
205798,
},
["Oppressor"] = {
205800,
},
["Mining Trap - Felslate Outcropping"] = {
205802,
},
["Mining Trap - Enormous Felslate Seam"] = {
205804,
},
["Mining Trap - Massive Felslate Deposit"] = {
205805,
},
["Larry Test Polymorph Keeper"] = {
205808,
},
["Carrying Elementium Shipment"] = {
205810,
},
["Skyjump to Highmountain"] = {
205813,
205814,
},
["Tracking Quest - Highmountain Teleport"] = {
205815,
},
["Rattlegore Bone Legplates"] = {
205816,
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
["Tame Beast (Mechanical) Visual"] = {
205835,
},
["Repair Ballista"] = {
205836,
},
["Ballista Repaired"] = {
205837,
},
["Ballista Damaged"] = {
205839,
},
["High Five Hunchback"] = {
205840,
},
["Ballista Spawn Effect"] = {
205841,
205845,
},
["The Dreaming"] = {
205843,
206000,
206001,
206243,
},
["Cast - Plant Explosives"] = {
205846,
},
["Launch Battleship"] = {
205847,
205966,
},
["Alliance Battleship"] = {
205860,
},
["TEST Ride Ballista"] = {
205864,
},
["TEST Ballista Vehicle Missile"] = {
205867,
},
["Summon Black Rook Hold Keys"] = {
205873,
},
["Slam - Right Hand Aura"] = {
205879,
},
["Slam - Left Hand Aura"] = {
205882,
},
["TEST Flight Aura"] = {
205883,
},
["Discharged"] = {
205886,
},
["TEST Missile"] = {
205887,
},
["TEST Missile IMPACT"] = {
205889,
},
["Shrouded"] = {
205900,
209714,
212229,
212230,
305628,
309353,
312017,
356352,
},
["Pestilent Growth"] = {
205902,
205903,
205931,
},
["Full Sail"] = {
205909,
},
["Clomp Low"] = {
205911,
},
["Clomp Medium"] = {
205914,
},
["Clomp High"] = {
205915,
},
["Cast Artifact Summons"] = {
205920,
},
["Starboard Cannons"] = {
205921,
},
["Hardrogg's Getup"] = {
205925,
},
["Well Buffed"] = {
205929,
},
["Legion Immunity"] = {
205940,
},
["Mark of the Arch Druid"] = {
205944,
},
["Infused Exoskeleton"] = {
205947,
},
["Bop High"] = {
205949,
},
["Bop Medium"] = {
205950,
},
["Bop Low"] = {
205951,
},
["Zippy Cannon"] = {
205959,
206163,
},
["Hot Air"] = {
205960,
},
["Port Cannons"] = {
205961,
},
["Release Gas"] = {
205962,
},
["Tink Low"] = {
205973,
},
["Tink Medium"] = {
205974,
},
["Tink High"] = {
205975,
},
["Horde Battleship"] = {
205977,
},
["Sell"] = {
205997,
},
["The Dreaming Player Appearance"] = {
206002,
},
["Dream Simulacrum"] = {
206005,
1241669,
1242507,
},
["Drowsey"] = {
206006,
427044,
},
["Clomprul's Getup"] = {
206007,
},
["Unwaking"] = {
206008,
},
["Boprul's Getup"] = {
206009,
},
["Tinktul's Getup"] = {
206010,
},
["Cancel/Complete Scene - Druid Cheers"] = {
206018,
},
["In Ship"] = {
206024,
},
["Hackathon Racing Prototype (Sarah)"] = {
206025,
},
["Summon Tinkerbell"] = {
206026,
},
["Honor Twinkles' Memory"] = {
206028,
},
["Fist Bump"] = {
206029,
},
["Ship Destroyed"] = {
206048,
209429,
},
["Bow Thrust"] = {
206051,
},
["Arrow Pierce"] = {
206061,
},
["Nightmare Set"] = {
206068,
},
["Sail"] = {
206077,
206084,
},
["Larry Test Polymorph Nymph"] = {
206098,
},
["Awakening to the Nightmare"] = {
206101,
206103,
206109,
},
["Jeremy's Possess"] = {
206124,
},
["Challenger's Might"] = {
206150,
},
["Challenger's Burden"] = {
206151,
},
["Drum Mid"] = {
206156,
},
["Deliver Solid Stone"] = {
206157,
206158,
},
["Mark of Betrayal"] = {
206181,
206188,
206191,
206196,
206270,
},
["Heft"] = {
206182,
},
["Hefting"] = {
206183,
258992,
},
["Teleport to The Postmaster's Office"] = {
206185,
260816,
260819,
},
["Disarming"] = {
206190,
253607,
271434,
272937,
278927,
285763,
374590,
1248851,
1255147,
},
["TURTLE 02 Bomb Create Bomb Creature"] = {
206199,
},
["Detonate Powder Keg"] = {
206202,
},
["TURTLE 06 Bomb Time Cast at Bunny"] = {
206203,
},
["Liquid Hellfire"] = {
206204,
206219,
206554,
206555,
206561,
206611,
206616,
206621,
206622,
206624,
},
["Powder Keg Self Explode"] = {
206205,
},
["Powder Keg Visual Aura"] = {
206208,
},
["Remove Powder Keg Aura"] = {
206217,
},
["Empowered Liquid Hellfire"] = {
206220,
206581,
206586,
209191,
},
["Empowered Bonds of Fel"] = {
206221,
206366,
206367,
206370,
206384,
209029,
209086,
},
["Bonds of Fel"] = {
206222,
206223,
206330,
206339,
206340,
206354,
206373,
206383,
206392,
206401,
206850,
209011,
211961,
211962,
353753,
353788,
353807,
353813,
354088,
},
["Nightwell Entity"] = {
206225,
206255,
},
["Eye of Gul'dan"] = {
206226,
207718,
209270,
209277,
209324,
209454,
209463,
209518,
211133,
272131,
272142,
340761,
340762,
340764,
342535,
342536,
342537,
1250197,
1250208,
1250265,
1276700,
},
["Time Stop Field"] = {
206228,
208917,
211832,
},
["Return to Sea Turtle"] = {
206240,
},
["Hypnophobia"] = {
206242,
},
["Cast Chest Summons"] = {
206244,
},
["Plague Skybox"] = {
206253,
},
["Encounter Bounds Aura (Intact Room)"] = {
206261,
},
["Arch Druid"] = {
206300,
},
["Toogus Spawn Aura"] = {
206301,
},
["Toogus Vehicle Spawn Aura"] = {
206302,
},
["Manifest Azzinoth"] = {
206305,
221148,
221149,
221151,
226932,
227264,
227277,
227281,
},
["Summon Bound Elemental"] = {
206306,
},
["Corruption Meteor"] = {
206308,
206341,
206369,
207849,
224508,
},
["Illusionary Night"] = {
206311,
206365,
206385,
206391,
465212,
466073,
467378,
},
["Summon Creep"] = {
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
["Unfair Advantage"] = {
206317,
209417,
},
["Corrupting Desolation"] = {
206323,
206362,
207834,
207983,
207984,
},
["Call of the Wild"] = {
206332,
336742,
359844,
361582,
361641,
361709,
361712,
362753,
362754,
},
["Chain of Thrayn"] = {
206338,
281573,
},
["Felburst"] = {
206351,
206352,
206388,
206620,
206627,
},
["Mark of Malfurion"] = {
206353,
},
["Energy Nova"] = {
206358,
},
["Summon Artifact Fragments"] = {
206359,
},
["Portal Spawn"] = {
206368,
234803,
},
["Draught of Effervescent Plague"] = {
206372,
},
["Cosmetic - Spawn Legion Structure"] = {
206375,
},
["Artifact Fragment Missile"] = {
206379,
},
["Tyr's Hand of Faith"] = {
206380,
},
["Trigger Artifact Explosion"] = {
206381,
},
["Steal Light"] = {
206387,
216944,
},
["PH - Healing Touch/Regrowth Reduce Swiftmend CD"] = {
206389,
},
["Zakajz Rebirth State"] = {
206390,
},
["Conversation - Boss Fight Start Conversation"] = {
206394,
},
["Create Globe"] = {
206395,
},
["Boom Bait"] = {
206396,
226650,
},
["Zann'esu Journey"] = {
206397,
226852,
},
["Felflame"] = {
206398,
206399,
208384,
208893,
208904,
233003,
241994,
242013,
252014,
253612,
},
["Summon Guardian - Brann Bronzebeard"] = {
206404,
},
["Maintained Summon Guardian - Brann Bronzebeard"] = {
206405,
},
["Kill Credit: The Skyhorn"] = {
206410,
},
["Marksman - Orestes Captured"] = {
206411,
},
["Shriek of the Tidemistress"] = {
206413,
},
["Location Kill Criteria"] = {
206414,
},
["Death Aura: Test Location"] = {
206415,
},
["First Blood"] = {
206416,
462151,
},
["Fish Bomb"] = {
206417,
206419,
206421,
206422,
206423,
206425,
242043,
242046,
242048,
242052,
242054,
},
["Cancel Criteria Spell"] = {
206418,
},
["Conversation - Boss Fight Final Phase Conversation"] = {
206426,
},
["Jandvik's Last Hope Update Aura"] = {
206428,
},
["The Warbreaker"] = {
206429,
206436,
206439,
},
["Burst of Cold"] = {
206431,
206432,
228365,
228366,
},
["Shadowy Ghost Cosmetic Spawn Spell Green"] = {
206435,
},
["Abandon Quest - Arms Warrior"] = {
206441,
206445,
},
["Greetings Aura"] = {
206443,
206449,
206450,
},
["Tears"] = {
206447,
},
["Execute Old God Spell Bar"] = {
206448,
},
["Dark Secrets - Brann Instruction 01"] = {
206451,
},
["Dark Secrets - Brann Instruction 02"] = {
206452,
},
["Dark Secrets - Brann Instruction 03"] = {
206453,
},
["Boost 2.0 - Wait For Player - Cover"] = {
206454,
},
["Execute!"] = {
206455,
206456,
},
["Boost 2.0 - Wait For Player"] = {
206457,
},
["Sheared Soul"] = {
206458,
206822,
227042,
},
["Summon Hess Highmountain"] = {
206461,
},
["Essence of Night"] = {
206462,
206466,
465251,
465278,
},
["Earthen Strikes"] = {
206463,
207727,
},
["Dark Secrets - Kill Credit A"] = {
206465,
},
["Drained Zakajz"] = {
206467,
},
["Kill Credit: Test Location"] = {
206468,
},
["Remove Writhing Willbreaker"] = {
206469,
},
["TalentName"] = {
206471,
},
["Bloodlet"] = {
206473,
207690,
},
["Seeker Swarm"] = {
206474,
213238,
465204,
465205,
466147,
},
["Chaos Cleave"] = {
206475,
236237,
},
["Exergy"] = {
206476,
208628,
},
["Demonic Appetite"] = {
206478,
210041,
},
["Carrion Plague"] = {
206480,
212997,
223021,
465201,
465202,
},
["Arcane Seepage"] = {
206482,
206484,
206487,
206488,
208875,
214182,
},
["Despawn Legion Objects"] = {
206493,
206619,
},
["Phial of Anaesthetic Gas"] = {
206494,
},
["Death Aura: Crossroads Portal #1"] = {
206495,
},
["Kill Credit: Crossroads Portal #1"] = {
206496,
},
["Resonant Barrier"] = {
206497,
210296,
210336,
},
["Flames of Sargeras"] = {
206499,
206503,
212686,
221603,
221605,
221606,
221783,
221784,
221785,
228190,
238074,
},
["Fel Efflux"] = {
206513,
206514,
206515,
206525,
216952,
216953,
243505,
243506,
280248,
418122,
},
["The Eye of Aman'Thul"] = {
206516,
227427,
},
["Despawn Creep"] = {
206542,
212833,
},
["The Emerald Dream"] = {
206556,
206812,
},
["The Maniac"] = {
206557,
},
["The Caretaker"] = {
206559,
208095,
208098,
},
["The Cleaner"] = {
206560,
},
["Icy Gaze"] = {
206565,
206569,
223411,
},
["Stolen Light"] = {
206567,
},
["Quest Credit: Derelict Powder Keg"] = {
206568,
},
["Cleaner"] = {
206570,
1218466,
},
["Dragon Charge"] = {
206572,
206579,
1217487,
},
["Resonant Slash"] = {
206574,
206580,
207261,
219617,
257703,
},
["Comet Impact"] = {
206577,
206628,
},
["Speed up Passage of Time"] = {
206578,
},
["Slow Down Passage of Time"] = {
206587,
},
["Righting Wagon..."] = {
206605,
209013,
},
["Clear Tracking Quest: Where's Our Wine?"] = {
206606,
},
["Chronometric Particles"] = {
206607,
},
["Time Release"] = {
206608,
206609,
206610,
219964,
219965,
219966,
},
["Burst of Time"] = {
206612,
206613,
206614,
214049,
214050,
219982,
219984,
},
["Nightmare Roots"] = {
206625,
218397,
},
["Kill Credit- Wagon Bunny"] = {
206626,
},
["Kill Credit- Barrel Bunny"] = {
206630,
},
["Collecting Grain..."] = {
206631,
209039,
},
["Tidying Crate..."] = {
206632,
209040,
},
["Kill Credit- Crate Bunny"] = {
206633,
},
["Correcting Bench..."] = {
206634,
209038,
},
["Kill Credit- Bench Bunny"] = {
206635,
},
["Mana Rupture"] = {
206645,
206711,
206748,
206749,
},
["Eye of Leotheras"] = {
206649,
206650,
},
["Darkening Soul"] = {
206651,
222207,
222209,
222222,
440042,
441572,
},
["Darkened Tainting"] = {
206652,
442498,
},
["Nightmare Blades"] = {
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
["Bitestone Bazaar"] = {
206659,
206660,
},
["Experience Eliminated"] = {
206662,
306600,
306715,
348443,
},
["Border Reinforcements"] = {
206666,
206667,
},
["Despawn Kitten Ping 2"] = {
206669,
},
["Flag Tracking Quest: Where's Our Wine?"] = {
206670,
},
["Eating Rocks"] = {
206671,
},
["Shatter Essence"] = {
206675,
212519,
332239,
332250,
332255,
445466,
1235731,
},
["Searing Brand"] = {
206677,
206678,
206679,
211633,
213145,
213148,
213152,
213157,
213166,
213179,
213181,
213182,
213227,
213566,
214341,
1235582,
},
["Nature's Cleansing"] = {
206681,
},
["Nightwell Resonance"] = {
206682,
211452,
},
["Temporal Increase"] = {
206683,
},
["Temporal Decrease"] = {
206684,
},
["Cobra Spit"] = {
206685,
264059,
},
["Boost 2.0 [Rogue|Sub] - Event - On Eviscerate With 5 Combo Points"] = {
206686,
},
["Summon Haste Add"] = {
206697,
206699,
},
["Summon Slow Add"] = {
206698,
206700,
},
["Choking Fog"] = {
206702,
272004,
272005,
272006,
412331,
},
["Boss Flames"] = {
206705,
},
["Flame Beams"] = {
206710,
},
["Skyhorn Vehicle: Maintain"] = {
206714,
},
["Survival Hunter Vehicle: Maintain"] = {
206715,
},
["Shaman Vehicle: Maintain"] = {
206716,
},
["Summon Random Vehicle"] = {
206718,
211271,
},
["Teleport from War of the Ancients (Highmountain)"] = {
206720,
234251,
234252,
234253,
},
["Miner Vehicle: Maintain"] = {
206721,
},
["Siege of Crawliac"] = {
206724,
206726,
},
["Player Cast Scene Summon"] = {
206734,
208443,
},
["Holy Flames"] = {
206735,
207036,
406545,
},
["Fel Obelisk"] = {
206737,
206841,
206875,
210273,
229945,
229946,
229947,
229948,
229951,
229952,
229953,
229990,
353601,
353602,
353646,
},
["Black Harvest"] = {
206744,
208806,
221807,
227757,
},
["Breaching Flames"] = {
206750,
206753,
224249,
},
["Zap2"] = {
206754,
},
["Random Vehicle Pre (Zone Aura)"] = {
206759,
211272,
},
["Shadow's Grasp"] = {
206760,
263656,
263658,
306965,
},
["Cleansing Renewal"] = {
206761,
},
["Fearsome Shriek"] = {
206762,
332165,
},
["Destroying Fetish"] = {
206766,
},
["Congealed Nightmare"] = {
206767,
},
["Oozing Corruption"] = {
206774,
206846,
},
["Essence Sever"] = {
206775,
278501,
279449,
279450,
},
["Nightmare Void"] = {
206776,
206777,
206778,
},
["Shadow Shroud"] = {
206779,
208880,
426736,
1233735,
},
["Cancel Ride Azuregale Paddlefoot"] = {
206781,
},
["Corrupting Presence"] = {
206782,
207581,
207607,
267508,
271198,
273295,
},
["Toxic Slice"] = {
206788,
206789,
206792,
206796,
206798,
215062,
},
["Brytag Quests Complete"] = {
206790,
},
["Arena Bounds"] = {
206797,
},
["Brytag Release"] = {
206800,
},
["Rain from Above"] = {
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
["Enter The Dream"] = {
206813,
},
["Ethereal Lightning"] = {
206814,
},
["Cleansing Rage"] = {
206820,
206821,
206824,
206834,
215072,
},
["Alchemical Bomb"] = {
206831,
206832,
206833,
},
["Succulent Feast"] = {
206835,
206838,
207502,
207503,
207505,
},
["Gaze of Vethriz"] = {
206840,
207627,
208533,
213910,
217770,
217771,
228286,
},
["Send Event - Orestes Death RP"] = {
206842,
},
["Void-Tainted Blade"] = {
206845,
},
["Parasitic Wound"] = {
206847,
212294,
227035,
227036,
227037,
},
["Touch of the Nightmare"] = {
206855,
},
["Loot Corrupted G'Hanir"] = {
206858,
206859,
},
["Ursol appears"] = {
206862,
},
["Guardian's Awakening"] = {
206863,
},
["Mind Toxin"] = {
206869,
206870,
206871,
},
["Fade to Reality"] = {
206872,
},
["Corruption: Unfathomable Reality"] = {
206876,
206878,
206879,
207160,
225900,
},
["Ullr's Featherweight Snowshoes"] = {
206889,
},
["Defiled Water"] = {
206890,
},
["Ephemeral"] = {
206895,
326823,
},
["Torn Soul"] = {
206896,
319416,
351281,
},
["Entropic Regeneration"] = {
206899,
},
["Petrichor Lagniappe"] = {
206902,
},
["Unleash the Beast"] = {
206910,
},
["Capricious Barrage"] = {
206912,
208839,
209279,
},
["Summon Image of Kalec"] = {
206916,
},
["Iceburst"] = {
206921,
},
["PH - Serendipity Has Chance To Fully Reset CD"] = {
206924,
},
["TEST - Color Grading Aura"] = {
206926,
},
["Blooddrinker"] = {
206931,
291338,
314980,
458687,
},
["Arcane Armor"] = {
206932,
206952,
221510,
},
["Bloody Reprisal"] = {
206935,
},
["Icy Ejection"] = {
206936,
},
["Void Fissures"] = {
206941,
206944,
206946,
206948,
},
["Frigid Nova"] = {
206949,
206953,
206954,
231205,
},
["PH Holy Words Trigger Serendipity On Other Holy Words"] = {
206950,
},
["Tufferfish"] = {
206955,
206956,
},
["Greater Slime"] = {
206957,
},
["Tremble Before Me"] = {
206961,
206962,
212390,
},
["Will of the Necropolis"] = {
206967,
},
["Hull Breach"] = {
206972,
},
["Foul Bulwark"] = {
206974,
},
["Summon Guardian of G'Hanir"] = {
206979,
206981,
206982,
},
["Shadowy Gaze"] = {
206983,
},
["Unruly Felspawn"] = {
206984,
208869,
208882,
},
["Scattering Field"] = {
206985,
210332,
217830,
},
["Teleport: Mount Hyjal"] = {
206987,
206988,
228274,
},
["Assault on Thunder Totem"] = {
206992,
206993,
224824,
224827,
},
["Tidal Eruption"] = {
206995,
206996,
206997,
206998,
206999,
207000,
208986,
208987,
208988,
208989,
208991,
208992,
208993,
208994,
},
["Blitz Lightning"] = {
207001,
},
["Ursul"] = {
207007,
},
["Speed: Slow"] = {
207011,
},
["Speed: Normal"] = {
207012,
},
["Speed: Fast"] = {
207013,
},
["Alpha Challenge"] = {
207017,
},
["Murderous Intent"] = {
207018,
252191,
252202,
},
["Admonishment"] = {
207025,
},
["Tormentor"] = {
207029,
240798,
},
["Tendril Lash"] = {
207041,
},
["Sashj'tar Cannon Aura"] = {
207050,
},
["Sashj'tar Cannon Aura Dead"] = {
207054,
},
["Whistling Winds"] = {
207055,
207056,
},
["Sashj'tar Harpoon"] = {
207059,
},
["Freezing Fog"] = {
207060,
239891,
},
["Murderous Efficiency"] = {
207061,
207062,
},
["Tachyon Burst"] = {
207063,
},
["Sashj'tar Blast"] = {
207064,
},
["Unstable Holy Energy"] = {
207066,
},
["Titan's Thunder"] = {
207068,
207081,
207094,
207097,
218635,
218638,
},
["Holy Wrath Small Fill"] = {
207070,
223673,
223675,
},
["Trigger at Health 34%"] = {
207075,
},
["Trigger at Health 99%"] = {
207077,
207107,
207534,
209379,
209380,
},
["Health At 99%"] = {
207078,
207109,
207535,
},
["Health At 34%"] = {
207080,
},
["Summon: Theryn Guardian"] = {
207082,
},
["Maintain Summon: Theryn"] = {
207083,
},
["Holy Wrath Burn"] = {
207086,
},
["Tidal Chains"] = {
207088,
},
["_JKL - No Agro"] = {
207089,
},
["Buffeting Waves"] = {
207092,
},
["Hand of Felflame"] = {
207098,
},
["Channel Holy Wrath"] = {
207099,
},
["Short Life"] = {
207100,
},
["Fel Hands"] = {
207101,
218209,
},
["Reverse Ride Reaves"] = {
207102,
224977,
},
["Ride Reaves"] = {
207103,
},
["Runic Attenuation"] = {
207104,
221322,
},
["Health At 16%"] = {
207105,
},
["Trigger at Health 16%"] = {
207106,
},
["Wane"] = {
207108,
323438,
323488,
},
["Tripleweave Bandages"] = {
207112,
},
["Stack of Bandages"] = {
207115,
},
["Despair of the Pit"] = {
207117,
208483,
},
["Pull of the Sea"] = {
207118,
210029,
210030,
210031,
210032,
210033,
},
["Summon Flesh Spawn"] = {
207121,
},
["Summon Mylra in Dalaran"] = {
207124,
},
["Summon Stormbeak in Dalaran"] = {
207125,
},
["Icecap"] = {
207126,
},
["Hungering Rune Weapon"] = {
207127,
},
["Random Power Boost Variant"] = {
207138,
},
["Cleansing Destruction"] = {
207141,
207327,
207328,
},
["Void Ejection"] = {
207143,
1231477,
1231482,
1231483,
},
["Pinned Prey"] = {
207144,
207149,
},
["Void Eruption"] = {
207145,
207148,
207381,
228360,
228361,
284506,
284511,
284512,
285431,
296492,
303870,
304709,
309819,
310003,
310004,
310005,
310011,
310012,
310015,
426315,
458153,
458158,
458160,
467998,
468008,
1228248,
1228250,
1228263,
1243854,
1250212,
1250214,
1250215,
1250427,
1252102,
1252104,
1252105,
1252107,
1264806,
1264931,
1264941,
1264943,
1264951,
1281524,
1282415,
1290937,
1310208,
1310209,
},
["Conversation: Valtrois Arrival"] = {
207152,
},
["Mists Take You"] = {
207154,
207155,
},
["Gunksnout Infestation"] = {
207156,
207157,
},
["Giving"] = {
207158,
227027,
227029,
},
["Kobold Sneak Attack"] = {
207159,
},
["Abomination's Might"] = {
207161,
207165,
211831,
},
["Blinding Sleet"] = {
207167,
317898,
},
["Winter is Coming"] = {
207170,
207171,
211794,
391805,
},
["Destroy Artifact: Outlaw Rogue"] = {
207176,
},
["Destroy Artifact: Ret Paladin"] = {
207177,
},
["Destroy Artifact: Resto Druid"] = {
207178,
},
["Destroy Artifact: Vengeance Demon Hunter"] = {
207179,
},
["Mirror Image Spawn Cosmetic"] = {
207180,
},
["Destroy Artifact: Havoc Demon Hunter"] = {
207181,
},
["Mirror Image Death Cosmetic"] = {
207182,
},
["Retake the Skyhorn"] = {
207183,
207184,
},
["Volatile Shielding"] = {
207188,
},
["Ping Tyrande 1"] = {
207189,
},
["Follower: Taran Zhu"] = {
207190,
207217,
},
["Ping Tyrande 2"] = {
207191,
},
["Ping Tyrande 3"] = {
207192,
},
["Ping Tyrande 4"] = {
207193,
},
["Kell Quests Accepted"] = {
207198,
},
["Weapons of Deathwing"] = {
207201,
207202,
207204,
207205,
},
["Frost Shield"] = {
207203,
},
["Wavecrash"] = {
207206,
},
["Ping Tyrande 0"] = {
207208,
225112,
},
["Ritual of Cleansing"] = {
207215,
},
["Destroy Artifact: Thas'dorah"] = {
207216,
},
["Destroy Artifact: Titanstrike"] = {
207218,
},
["Follower: The Monkey King"] = {
207219,
},
["Follower: Angus Ironfist"] = {
207220,
},
["Follower: Hiro"] = {
207222,
},
["Follower: Sylara Steelsong"] = {
207223,
},
["Follower: Aegira"] = {
207225,
},
["Gasp of Unmaking"] = {
207226,
207229,
215705,
},
["Building Ballista"] = {
207227,
},
["Warp Nightwell"] = {
207228,
207234,
220925,
228335,
},
["Makeshift Harpoon"] = {
207231,
},
["Follower: Stormcaller Mylra"] = {
207232,
211710,
},
["Follower: Lord Hydraxis"] = {
207233,
},
["Follower: Celestos"] = {
207235,
},
["Follower: Nobundo"] = {
207236,
},
["Follower: Rehgar Earthfury"] = {
207237,
},
["Follower: Scaldius"] = {
207238,
},
["Follower: Avalanchion"] = {
207239,
},
["Follower: Muln Earthfury"] = {
207240,
},
["Shadowy Split"] = {
207244,
207249,
207297,
207299,
},
["Follower: Calydus"] = {
207247,
},
["Follower: Jubeka Shadowbreaker"] = {
207248,
},
["Follower: Kira Iresoul"] = {
207250,
},
["Follower: Shinfel Blightsworn"] = {
207251,
},
["Follower: Zinnin Smythe"] = {
207252,
},
["Follower: Eredar Twins"] = {
207254,
},
["Empowered Droplets"] = {
207255,
},
["Bat Spawner"] = {
207257,
},
["Looming Decay"] = {
207258,
207274,
207275,
},
["Player Summons Vanessa"] = {
207259,
207270,
},
["Trigger at Health 5%"] = {
207262,
},
["Health At 5%"] = {
207263,
},
["Bursting Sores"] = {
207264,
207267,
295878,
},
["Emerald Spirit"] = {
207266,
},
["Ebon Fever"] = {
207269,
},
["The Dark Titan's Advice"] = {
207271,
},
["Deathward"] = {
207273,
},
["Destromath Reveal"] = {
207276,
},
["Belo'vir's Final Stand"] = {
207277,
207283,
},
["Arcane Lockdown"] = {
207278,
},
["Boost 2.0 - Drop Combat"] = {
207279,
},
["Roar of the Seven Lions"] = {
207280,
207318,
},
["Queen Ascendant"] = {
207285,
207288,
},
["Suramar"] = {
207286,
455253,
},
["Set Self to Deathwarder Phase"] = {
207287,
},
["Unholy Assault"] = {
207289,
},
["Pinning Glare"] = {
207293,
207488,
},
["Temporal Shift"] = {
207300,
225138,
225766,
225767,
225768,
225769,
225770,
225771,
225772,
419596,
},
["Destroy Artifact: Blood Death Knight"] = {
207303,
},
["Castigator"] = {
207305,
},
["Destroy Artifact: Frost Death Knight"] = {
207306,
},
["Destroy Artifact: Unholy Death Knight"] = {
207307,
},
["Destroy Artifact: Balance Druid"] = {
207308,
},
["Destroy Artifact: Feral Druid"] = {
207309,
},
["Destroy Artifact: Guardian Druid"] = {
207310,
},
["Clawing Shadows"] = {
207311,
1241567,
1241569,
},
["Conversation: Saurfang"] = {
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
["Sludge Belcher"] = {
207313,
212027,
},
["Destroy Artifact: Talonclaw"] = {
207314,
231089,
},
["Corpse Shield"] = {
207319,
212753,
},
["Torment of a Thousand Souls"] = {
207320,
207324,
207325,
},
["Spell Eater"] = {
207321,
},
["Tyrande and Elothir 1"] = {
207322,
},
["Destroy Artifact: Arcane Mage"] = {
207329,
},
["Destroy Artifact: Fire Mage"] = {
207330,
},
["Destroy Artifact: Frost Mage"] = {
207331,
},
["Destroy Artifact: Brewmaster Monk"] = {
207332,
},
["Destroy Artifact: Mistweaver Monk"] = {
207334,
},
["Destroy Artifact: Windwalker Monk"] = {
207335,
},
["Destroy Artifact: Holy Paladin"] = {
207336,
},
["Destroy Artifact: Protection Paladin"] = {
207337,
},
["Destroy Artifact: Discipline Priest"] = {
207338,
},
["Destroy Artifact: Holy Priest"] = {
207339,
210423,
},
["Destroy Artifact: Shadow Priest"] = {
207340,
},
["Spirit of Zephyrus"] = {
207341,
},
["Aldrachi Design"] = {
207343,
391409,
},
["Essence Theft"] = {
207344,
},
["Stolen Essence"] = {
207345,
347046,
1244626,
1248061,
},
["Aura of Pain"] = {
207347,
1227151,
1227154,
},
["Floodwaters"] = {
207348,
},
["Dark Arbiter"] = {
207349,
212412,
},
["Ghost in the Mist"] = {
207351,
207524,
207527,
},
["Honed Warblades"] = {
207352,
},
["Caress of the Tidemother"] = {
207354,
209950,
},
["Sense of Urgency"] = {
207355,
208416,
},
["Refreshing Currents"] = {
207356,
},
["Tidal Pools"] = {
207358,
},
["PH - Denounce Increases Damage"] = {
207359,
207367,
},
["Queen's Decree"] = {
207360,
208899,
299250,
302161,
302266,
302267,
},
["Destroy Artifact: Blades of the Fallen Prince"] = {
207361,
},
["Cumulative Upkeep"] = {
207362,
208205,
228948,
},
["Destroy Artifact: Maw of the Damned"] = {
207363,
},
["Power of the Waves"] = {
207364,
209842,
209843,
},
["Destroy Artifact: Felo'melorn"] = {
207365,
},
["Teleport Violet Citadel Spire Up - Broken Isles"] = {
207368,
},
["Destroy Artifact: Fists of the Heavens"] = {
207369,
},
["Teleport Violet Citadel Spire Down - Broken Isles"] = {
207370,
},
["Teleport Violet Citadel Spire Down - Deadwind"] = {
207371,
},
["Boost 2.0 [Rogue|Assn] - Advanced Combat A - Watcher"] = {
207372,
},
["Fel Sky"] = {
207373,
225515,
},
["Teleport Violet Citadel Spire Up - Deadwind"] = {
207374,
},
["Infernal Force"] = {
207375,
},
["Destroy Artifact: Apocalypse"] = {
207377,
},
["Destroy Artifact: Deadwind Harvester"] = {
207378,
},
["Destroy Artifact: Scythe of Elune"] = {
207379,
},
["Abundance"] = {
207383,
207640,
396720,
396721,
1220518,
1248190,
1251294,
},
["Spring Blossoms"] = {
207385,
207386,
},
["Painbringer"] = {
207387,
212988,
225413,
},
["Destroy Artifact: Assassination Rogue"] = {
207388,
},
["Destroy Artifact: Subtlety Rogue"] = {
207389,
},
["Destroy Artifact: Elemental Shaman"] = {
207390,
},
["Destroy Artifact: Enhancement Shaman"] = {
207391,
},
["Destroy Artifact: Restoration Shaman"] = {
207392,
},
["Destroy Artifact: Affliction Warlock"] = {
207393,
},
["Destroy Artifact: Demonology Warlock"] = {
207394,
},
["Destroy Artifact: Destruction Warlock"] = {
207395,
},
["Destroy Artifact: Arms Warrior"] = {
207396,
},
["Destroy Artifact: Fury Warrior"] = {
207397,
},
["Destroy Artifact: Protection Warrior"] = {
207398,
},
["Ancestral Protection Totem"] = {
207399,
},
["Ancestral Vigor"] = {
207400,
207401,
},
["Spellstone of Kel'danath"] = {
207402,
207404,
207862,
223622,
223768,
224552,
224553,
},
["Withered Guardian Aura Timer"] = {
207403,
},
["Destroy All Artifacts"] = {
207405,
},
["Soul Carver"] = {
207407,
214740,
214743,
216188,
216192,
216196,
216218,
},
["Corruption: Madness"] = {
207409,
},
["Void Nova"] = {
207410,
207439,
224055,
271724,
274842,
302319,
329740,
446858,
446859,
1233962,
1234195,
},
["Zakajz Phase 2 Handler"] = {
207414,
},
["Area Trigger Cylinder Increment Scale Test"] = {
207415,
},
["Mark of the Nightmare"] = {
207419,
},
["Ping Tyrande 5"] = {
207425,
},
["Ping Tyrande 6"] = {
207426,
},
["Tyrande Ride AshAlah"] = {
207427,
},
["Xavaric's Magnum Opus"] = {
207428,
207472,
},
["Charmed Withered"] = {
207429,
},
["Energy 100%"] = {
207430,
285891,
},
["Equip Corrupted G'Hanir"] = {
207431,
},
["Create Corrupted G'Hanir Backup"] = {
207432,
208482,
},
["Energy 50%"] = {
207434,
},
["Temp Cleansing Orb Visual"] = {
207435,
},
["Charm Removed Stun"] = {
207436,
},
["Energy 75%"] = {
207437,
},
["Aggramar's Stride"] = {
207438,
226974,
1221407,
1221408,
},
["Absorbing Energy"] = {
207448,
207459,
211692,
},
["Credit - Breach Absorbed"] = {
207449,
211693,
},
["Holy Rift"] = {
207452,
},
["Cosmetic Dissolve"] = {
207454,
},
["Nightmare Seed Spawn"] = {
207455,
},
["Riverbend Spirit Journey"] = {
207457,
},
["Nightmare Spores"] = {
207458,
223423,
223427,
228509,
},
["Sow Nightmare Seeds"] = {
207460,
207471,
},
["Hunting Wager"] = {
207461,
207473,
},
["Holy Wrath Big Fill"] = {
207477,
},
["Health At 35%"] = {
207479,
},
["Trigger at Health 35%"] = {
207480,
},
["Teleport from Spirit Journey"] = {
207483,
},
["Cancel Bear Form"] = {
207484,
},
["Abandon Aura Cancels"] = {
207485,
225350,
},
["Hunting Challenge Complete"] = {
207489,
},
["Chronometric Overload"] = {
207491,
},
["Focused Void"] = {
207492,
244817,
244823,
244828,
244832,
244859,
244861,
244862,
},
["Expelling Energy"] = {
207493,
},
["Credit - Energy Expelled"] = {
207494,
},
["Ancestral Protection"] = {
207495,
207498,
465022,
465023,
465024,
},
["Overload Focused Void"] = {
207496,
},
["Enter Cannon"] = {
207497,
},
["Harpoon Blast"] = {
207499,
207500,
207504,
},
["Fel Spreader Explosion"] = {
207508,
},
["Tidy Up"] = {
207513,
207531,
},
["Trigger at Health 65%"] = {
207515,
},
["Health At 65%"] = {
207517,
},
["Trigger at Health 90%"] = {
207518,
},
["Health At 90%"] = {
207519,
},
["Chatoyant Signet"] = {
207523,
},
["Unending Hatred"] = {
207528,
213479,
213480,
},
["Credit - Any Needle Destroyed"] = {
207529,
},
["PH - Penance Mana Cost Reduction"] = {
207538,
},
["Beams"] = {
207544,
337710,
},
["Darckli's Dragonfire Diadem"] = {
207547,
},
["Pain Tolerance"] = {
207549,
},
["Teleport - Nexus Vault"] = {
207551,
207901,
208013,
211719,
},
["Totemic Revival"] = {
207553,
255234,
},
["An'juna's Trance"] = {
207555,
},
["Uther's Guard"] = {
207558,
207559,
},
["G'Hanir, the Mother Tree"] = {
207560,
},
["G'Hanir"] = {
207561,
207562,
207563,
},
["Screeching Crag"] = {
207571,
207572,
},
["Looting the Body"] = {
207577,
207590,
},
["Call of the Mother Tree"] = {
207582,
207583,
},
["Increase Artifact Knowledge"] = {
207586,
219978,
227852,
236302,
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
["Ilterendi, Crown Jewel of Silvermoon"] = {
207587,
207589,
},
["Craft Hexxing Fetish"] = {
207596,
},
["Update Player Zone Auras"] = {
207597,
},
["Heathcliff's Immortality"] = {
207599,
},
["Festering Slash"] = {
207601,
},
["Immortal Object"] = {
207603,
},
["Ashbringer's Light"] = {
207604,
},
["Kill Credit: \"Apex Predator\""] = {
207605,
},
["Ferren Marcus's Strength"] = {
207614,
},
["Gift of the Golden Val'kyr"] = {
207628,
378279,
393879,
},
["Trickstep"] = {
207629,
207706,
},
["Todd Borden Tribute - Spell Visual"] = {
207632,
},
["Whisper of the Nathrezim"] = {
207633,
207635,
},
["Awakening from the Dream"] = {
207634,
},
["Awakening from the Dreaming"] = {
207636,
207814,
},
["Summon Fierce Hatchling"] = {
207638,
},
["Summon Tak-Tak's Kite (TO Jade Forest 1)"] = {
207641,
},
["Summon Tak-Tak's Kite (TO Jade Forest 2)"] = {
207651,
},
["Summon Courier after Scenario"] = {
207653,
},
["Nightmare Wounds"] = {
207662,
},
["Nightmare Glare"] = {
207663,
},
["PH - Mind Blast Refreshes Shadow Word: Pain"] = {
207664,
},
["Concentrated Sigils"] = {
207666,
},
["Drakestalker"] = {
207670,
207671,
},
["Guardian's Presence"] = {
207672,
},
["Energy Tracker"] = {
207677,
229929,
234632,
236630,
236633,
236634,
239338,
268745,
270561,
282737,
282745,
282747,
282749,
282752,
286645,
287213,
287243,
296465,
348739,
},
["Dissolve"] = {
207679,
209267,
218089,
228572,
233280,
233680,
237075,
253647,
274467,
307472,
307478,
368161,
373572,
373574,
373575,
373576,
373577,
373621,
1230573,
1231037,
1233506,
1233690,
1246992,
1266417,
1292629,
},
["Descend to the Throne of Tides"] = {
207683,
},
["Trapvine"] = {
207686,
},
["Summon Trapvine Totem"] = {
207687,
},
["Barracks"] = {
207688,
218416,
227295,
282317,
285158,
},
["Waste Away"] = {
207689,
254360,
254361,
1269304,
},
["Summon Ursol"] = {
207691,
},
["Cinidaria, the Symbiote"] = {
207692,
},
["Symbiote Strike"] = {
207694,
},
["Can of Worms Bobber"] = {
207695,
231291,
},
["Toy Cat Head Bobber"] = {
207696,
231319,
},
["Duck Bobber"] = {
207698,
231341,
},
["Murloc Bobber"] = {
207699,
231349,
},
["Oversized Bobber"] = {
207700,
},
["Mangaza's Madness"] = {
207701,
},
["Obscure"] = {
207702,
},
["Unobscure"] = {
207703,
},
["Speed Demon"] = {
207704,
},
["Spawn Wolves"] = {
207708,
},
["ChannelCastDirected"] = {
207710,
},
["Bloodstone"] = {
207711,
207757,
209984,
211664,
211682,
1218128,
1224133,
},
["Increase Item Level"] = {
207713,
208142,
211996,
211997,
240855,
240857,
240858,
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
["Witness the Void"] = {
207720,
},
["The Twins' Painful Touch"] = {
207721,
207724,
237373,
},
["Unsummon"] = {
207723,
},
["Traveler's Backpack"] = {
207725,
},
["Kill Credit: Kira Iresoul"] = {
207726,
209987,
},
["Sickening Bolt"] = {
207729,
},
["I Got What You Mead!"] = {
207733,
},
["Muck Infusion"] = {
207734,
},
["Cosmetic - Combat Attack 2HL - With Impact"] = {
207735,
},
["Shadowy Duel"] = {
207736,
207756,
210558,
},
["Doom and Gloom"] = {
207737,
},
["Burning Alive"] = {
207739,
207760,
},
["Key of Kalyndras"] = {
207745,
},
["Event - Azuregos Freed"] = {
207746,
},
["Ping Storm Drake"] = {
207749,
207751,
},
["Event - Azuregos Healed"] = {
207750,
},
["Azuregos Transform"] = {
207752,
207763,
207897,
},
["Summon Azuregos"] = {
207754,
207755,
207838,
211724,
211725,
},
["Conversation - Azuregos Greeting"] = {
207758,
},
["Dark"] = {
207759,
278372,
},
["Bloodstone Control"] = {
207761,
209985,
},
["Nightmare Serum"] = {
207764,
},
["Ayala's Stone Heart"] = {
207767,
},
["Void Impact"] = {
207768,
207813,
448065,
448066,
448071,
1220608,
1220611,
1220614,
1223166,
1223167,
1233881,
1233882,
1233903,
1233905,
1233943,
1234077,
1234078,
1234090,
1247615,
1247616,
1248084,
1262086,
1262087,
1277775,
1279518,
1279805,
1288181,
},
["Release of the Grey One"] = {
207774,
207828,
},
["Fujieda's Fury"] = {
207775,
207776,
},
["Downpour"] = {
207778,
252159,
363895,
363897,
462486,
462488,
462603,
1252978,
},
["Ceann-Ar Rage"] = {
207779,
207780,
},
["Ritual of Winds"] = {
207781,
},
["Conversation - Azuregos Trapped"] = {
207782,
207783,
207784,
207785,
207786,
},
["Conversation - Azuregos Freed"] = {
207787,
207788,
207789,
207790,
211721,
211726,
},
["Ping Azuregos - Run to Librarium"] = {
207793,
208029,
},
["Summon Allari the Souleater"] = {
207795,
},
["Summon Opponent"] = {
207796,
207823,
207829,
253669,
255336,
262608,
},
["Event - Energy Boss Pre-Spawn"] = {
207797,
},
["Event - Energy Boss Spawn"] = {
207798,
},
["Divine JudgmentSpawn"] = {
207799,
},
["Taken by the Darkness"] = {
207801,
},
["Signal Beacon"] = {
207806,
},
["Trigger at Health 40"] = {
207808,
},
["React - Health Over 40"] = {
207809,
},
["Nether Bond"] = {
207810,
207811,
207812,
},
["Flask of the Solemn Night"] = {
207815,
208182,
210385,
215224,
},
["Pistol Aura"] = {
207817,
},
["Bond of Strength"] = {
207819,
207850,
},
["Initialize - Normal"] = {
207821,
},
["Boost 2.0 - Temp - Damage Compensation"] = {
207822,
},
["Corrupting Nova"] = {
207830,
225896,
},
["Grand Trine"] = {
207831,
},
["Conjunction"] = {
207832,
},
["Ping Azuregos - Run to Rift"] = {
207836,
},
["Conversation - Rift"] = {
207837,
211763,
},
["Event - Rift Reached"] = {
207839,
},
["Ping Azuregos - Post-Librarium RP"] = {
207840,
},
["Kakushan's Stormscale Gauntlets"] = {
207841,
207844,
},
["Kargath's Sacrificed Hands"] = {
207845,
207846,
},
["Fel Swoop"] = {
207847,
},
["Inner Beast"] = {
207852,
207854,
207855,
},
["Blackened Tainting"] = {
207853,
},
["The Second Trial"] = {
207858,
},
["Darkened Discharge"] = {
207859,
},
["Abandonment"] = {
207860,
208172,
210060,
},
["Quaking"] = {
207863,
369611,
1250766,
1250767,
1250959,
},
["Storm Aura"] = {
207864,
207869,
207875,
},
["Bone-rattling Howl"] = {
207865,
},
["Blustering"] = {
207867,
},
["Adam's Hunter's Mark Aura Player Name"] = {
207874,
},
["PH - Blocks Generate Rage"] = {
207877,
},
["PH - Blocks Generate Rage - Energize"] = {
207878,
},
["Claim Vessel"] = {
207882,
208364,
},
["Revenant Transform"] = {
207884,
},
["Crystalline"] = {
207885,
309463,
},
["Erunak and Murky Meet"] = {
207894,
},
["Ping Azuregos - Nexus Portal RP"] = {
207896,
},
["PH - Radiance Heals More and Applies Full Duration Atonement"] = {
207898,
},
["Create Shipment - Troop - Monk - Niuzao - Ox Initiate"] = {
207899,
},
["Build Troop - Student of Niuzao - Ox Initiate"] = {
207900,
},
["Summon Defense Target"] = {
207902,
},
["Icebreaking Lava Burst"] = {
207904,
},
["Lea Party Member"] = {
207905,
208528,
},
["Burning Intensity"] = {
207906,
207907,
215813,
215815,
215816,
},
["Aft Rope Beam Beam"] = {
207910,
},
["Cloudfall Speech"] = {
207911,
},
["Bilaal Spawn"] = {
207916,
},
["Plagued Broadside"] = {
207920,
207978,
},
["Ping Tyrande 7"] = {
207921,
},
["Fore Rope Beam Beam"] = {
207922,
},
["Summon Tak-Tak's Kite (TO Wandering Isle 1)"] = {
207924,
},
["Summon Tak-Tak's Kite (TO Wandering Isle 2)"] = {
207928,
},
["Imp Hands State"] = {
207929,
},
["Spellbar Aura: Metal Bar"] = {
207931,
},
["Tearstone of Elune"] = {
207932,
},
["Boost 2.0 [Rogue|Assn] - Advanced Combat B - Watcher"] = {
207933,
},
["Pour Slag"] = {
207934,
},
["Spellbar Aura: Molten Slag"] = {
207935,
},
["Spellbar Aura: Mold"] = {
207936,
},
["Ursol"] = {
207937,
},
["Edraith, Bonds of Aglaya"] = {
207943,
},
["Light's Wrath Default"] = {
207945,
},
["Controlling"] = {
207949,
211759,
251385,
251387,
251566,
255574,
263791,
272689,
321675,
442390,
},
["Sacrolash's Dark Strike"] = {
207952,
207953,
337111,
386986,
},
["Rebuking Flames"] = {
207960,
},
["Kill Credit: The Grey One"] = {
207962,
},
["Spark of Wrath"] = {
207966,
},
["Shard of the Exodar"] = {
207970,
},
["Focused Rage"] = {
207982,
},
["Shadow Cloud"] = {
207986,
207987,
},
["Criteria: Barracks #1"] = {
207989,
},
["Cancel Aura: Barracks #1"] = {
207990,
},
["Mayla Highmountain is Near"] = {
207992,
},
["Light's Wrath Controlled"] = {
207993,
207996,
},
["Eye of the Twisting Nether"] = {
207994,
},
["Fire of the Twisting Nether"] = {
207995,
},
["Icy Chains"] = {
207997,
208003,
232730,
414191,
414192,
},
["Chill of the Twisting Nether"] = {
207998,
},
["Shock of the Twisting Nether"] = {
207999,
},
["Begin the Trial"] = {
208000,
228814,
},
["Power in a Vessel"] = {
208002,
246978,
},
["Create Shipment - Troop - Monk - Xuen - Tiger Initiate"] = {
208016,
},
["Build Troop - Student of Xuen - Tiger Initiate"] = {
208017,
},
["Create Shipment - Troop - Monk - Chi-Ji - Crane Initiate"] = {
208018,
},
["Build Troop - Student of Chi-Ji - Crane Initiate"] = {
208019,
},
["Ping Tyrande 6.5"] = {
208020,
},
["Kill Credit: Ritssyn Flamescowl"] = {
208021,
211645,
},
["Summon Mayla"] = {
208022,
208023,
},
["Summon Graysky"] = {
208024,
208025,
},
["Void Binding"] = {
208026,
1243863,
1243881,
},
["Katsuo's Eclipse"] = {
208045,
},
["Fel Bile"] = {
208049,
251018,
},
["Sephuz's Secret"] = {
208051,
208052,
226262,
228005,
234867,
236763,
},
["Summon Kal"] = {
208053,
},
["Chronometric Release"] = {
208061,
},
["Summon Animals"] = {
208062,
},
["Summon Angus Ironfist"] = {
208063,
208417,
},
["Light of T'uure"] = {
208065,
},
["Summon Bear"] = {
208066,
210585,
423783,
},
["Destroy Artifact: Light's Wrath"] = {
208067,
},
["Cancel Summon Bear"] = {
208070,
208074,
208077,
},
["Summon Roc"] = {
208073,
},
["Summon Cat"] = {
208076,
329850,
329851,
329885,
329888,
423802,
},
["Parasitic Shadow Demon"] = {
208079,
208641,
210425,
221087,
221089,
},
["Rhonin's Assaulting Armwraps"] = {
208080,
208081,
},
["Summon Sylara Shadowheart"] = {
208084,
},
["Credit - Portal Taken"] = {
208087,
},
["Shadowfrost Cleave"] = {
208088,
},
["Timeless Strategem"] = {
208091,
},
["Kill Credit: Shinfel Blightsworn"] = {
208092,
},
["Adelee Speaks with Erunak"] = {
208096,
},
["Image of Kalec"] = {
208097,
},
["Koralon's Burning Touch"] = {
208099,
},
["Enter Combat Conversation"] = {
208104,
243034,
},
["Near Start Conversation"] = {
208105,
},
["Middle Conversation"] = {
208106,
},
["Near End Conversation"] = {
208107,
},
["Ysera Death Conversation"] = {
208108,
},
["Conversation - Nexus-Prince"] = {
208110,
208111,
208112,
208113,
},
["Cross"] = {
208115,
},
["Very Cross"] = {
208117,
},
["You're Just Making It WORSE!"] = {
208122,
},
["Cancel Tracking Aura"] = {
208124,
228351,
232891,
241335,
},
["Shared Legion Invasion Complete/Abandon Spell"] = {
208129,
},
["Summon Attenuating Crystal"] = {
208132,
208136,
},
["Shared Legion Invasion Complete/Abandon Spell 2"] = {
208138,
},
["Light Fire"] = {
208143,
1275548,
},
["Begin"] = {
208144,
342976,
472364,
1215063,
1215064,
},
["Send Start"] = {
208145,
228476,
},
["Lady Vashj's Grasp"] = {
208146,
208147,
},
["Spirit Journey Fade In"] = {
208150,
},
["Cancel T1 Tracking Aura"] = {
208152,
},
["Kill Credit: Ernest Carlisle"] = {
208153,
},
["Warpaint"] = {
208154,
},
["Cancel Summon Attenuating Crystal"] = {
208155,
},
["Teleport to Mesa"] = {
208156,
},
["Spirit Journey Fog"] = {
208160,
},
["Draugr, Girdle of the Everlasting King"] = {
208161,
224166,
},
["Teleport to Sepulcher"] = {
208162,
},
["Storm Brew"] = {
208163,
208169,
208187,
218569,
218574,
233192,
},
["Release Vessel"] = {
208164,
},
["Withering Soul"] = {
208165,
1253842,
1253844,
1293781,
},
["Breaking Bonds"] = {
208171,
},
["Illidan's Grasp: Throw"] = {
208173,
},
["Weight of the Earth"] = {
208177,
},
["Barrens - Rescue Site #1"] = {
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
["Greyhorn Goat"] = {
208185,
},
["Dark Presence"] = {
208186,
208196,
216264,
216265,
368986,
1227624,
},
["TEMPLATE - Hearth Return Tech"] = {
208188,
},
["The Emerald Dreamcatcher"] = {
208190,
224706,
},
["Essence of Infusion"] = {
208191,
},
["Scrap Musket"] = {
208193,
},
["Isolated Rage"] = {
208194,
208201,
208203,
208211,
},
["Roped Goat"] = {
208198,
},
["Manipulated Fel Energy"] = {
208199,
},
["Remove Rope"] = {
208204,
},
["Intact Nazjatar Molting"] = {
208207,
},
["Ailuro Pouncers"] = {
208209,
226014,
},
["Save Hiro Event"] = {
208212,
208233,
208234,
208235,
208236,
},
["Norgannon's Foresight"] = {
208213,
208215,
234797,
236373,
236374,
236375,
236380,
236430,
236431,
1221409,
1221410,
1221413,
1221414,
1221415,
},
["Skysec's Hold"] = {
208218,
208219,
},
["Aman'Thul's Wisdom"] = {
208220,
208221,
214062,
},
["Saber Slash"] = {
208222,
208223,
224807,
257616,
294741,
1233918,
},
["Musket Barrage"] = {
208226,
208227,
},
["Dual Determination"] = {
208228,
},
["Conversation: Give Elixir"] = {
208231,
},
["Summon Hiro: Summon"] = {
208238,
},
["Summon Hiro"] = {
208239,
208421,
},
["Kanthor Talking Head"] = {
208249,
},
["Essence of G'Hanir"] = {
208253,
214845,
218889,
},
["Arcane Power Conduit"] = {
208274,
210466,
},
["Debilitating Infestation"] = {
208278,
},
["Promise of Elune, the Moon Goddess"] = {
208283,
},
["Power of Elune, the Moon Goddess"] = {
208284,
},
["Nightmare Form"] = {
208288,
208289,
},
["Nightmare Dust"] = {
208290,
},
["Mirror Negative Clone"] = {
208293,
},
["Mirror Negative Clone Ride"] = {
208296,
208297,
},
["Death Aura: Rescue Site #1"] = {
208298,
},
["The Aldrachi Warblades"] = {
208299,
208300,
208301,
208302,
208325,
225107,
},
["Possessed Murloc Conversation"] = {
208309,
},
["Barrens - Portal #1"] = {
208313,
208314,
},
["The Wildshaper's Clutch"] = {
208319,
},
["Toranaar's Defiance"] = {
208323,
},
["Retrieve Ring"] = {
208327,
},
["Combat Logger"] = {
208328,
},
["Mind-Controlled"] = {
208330,
},
["Adding Poison"] = {
208331,
208333,
},
["Draining..."] = {
208334,
208335,
234072,
234073,
},
["Elize's Everlasting Encasement"] = {
208342,
},
["Void Rupture"] = {
208345,
301395,
1249708,
1252156,
1261246,
1261249,
1262036,
1263730,
1263964,
1263965,
1270184,
1279889,
1279890,
1279931,
1283465,
},
["Tainted Discharge"] = {
208355,
208362,
208363,
208385,
208386,
208387,
212124,
},
["Call Skeletal Eagle"] = {
208357,
},
["Alliance Hero"] = {
208359,
},
["Setting Explosives"] = {
208365,
208366,
1264533,
1264627,
},
["Overloading"] = {
208367,
208368,
283390,
412253,
1242835,
1270573,
1281883,
1293942,
1298106,
},
["Echoes of the Void"] = {
208369,
208413,
213531,
213534,
213650,
215668,
215669,
215875,
215879,
215906,
215918,
216295,
317092,
},
["Stage 3 Intro Conversation"] = {
208377,
224967,
},
["Scrap"] = {
208378,
211151,
211154,
269855,
269856,
},
["End of Stage Conversation"] = {
208379,
224951,
},
["Indomitable Will"] = {
208380,
323775,
324650,
324928,
},
["Trigger at Health 49%"] = {
208381,
},
["Necrodark Darkness"] = {
208392,
250243,
},
["Summon Li Li Stormstout"] = {
208397,
},
["Will of Valeera"] = {
208402,
208403,
},
["Volatile Shadowice"] = {
208405,
208406,
208409,
},
["Arrow"] = {
208407,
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
373119,
},
["Liadrin's Fury Unleashed"] = {
208408,
208410,
},
["Summon Sylara"] = {
208419,
},
["Disc Mount Effect"] = {
208423,
},
["Nightmare Shroud"] = {
208424,
209951,
209957,
},
["Stage 3 Outro Conversation"] = {
208425,
},
["Siphoning Magic"] = {
208427,
210241,
436106,
459462,
1257936,
},
["Conversation: Mayla & Ulan 01"] = {
208429,
},
["Conversation: Mayla & Ulan 02"] = {
208430,
},
["Corruption: Descent into Madness"] = {
208431,
},
["Shadow Satyr's Walk"] = {
208436,
208440,
224914,
},
["Val'sharah - Tyrande's Choice Scene - JSB"] = {
208444,
},
["Malfurion Kill Credit"] = {
208446,
},
["Bloodclaw"] = {
208451,
208465,
},
["Idol of Shadows"] = {
208462,
208463,
},
["Necrotic Thrash"] = {
208470,
},
["Arouse Suspicion"] = {
208478,
248709,
254335,
276677,
307006,
333669,
351415,
442045,
},
["Summon Council"] = {
208479,
},
["Felflame Bug Test"] = {
208481,
},
["The Necrodark - Wrap Up"] = {
208487,
},
["Horde Hero"] = {
208489,
},
["Stage 4 Intro Conversation"] = {
208490,
},
["Power in a Vessel 01"] = {
208492,
},
["Power in a Vessel 02"] = {
208493,
},
["Power in a Vessel 03"] = {
208494,
},
["Krosus Emerge"] = {
208495,
},
["Power in a Vessel - Convesration Trigger"] = {
208497,
},
["Earthquake Camera Shake 3s"] = {
208509,
223751,
},
["Crystallized Soul"] = {
208510,
},
["Legion Bye"] = {
208511,
},
["Stage 4 Krosus Conversation"] = {
208512,
},
["Broken Shore Complete"] = {
208513,
208516,
},
["Generic - Register with Target as Health Listener"] = {
208518,
},
["Generic - Unregister with Target as Health Listener"] = {
208519,
},
["Summon Lea"] = {
208521,
},
["Cancel Lea Aura"] = {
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
["Surge Protector"] = {
208534,
},
["Emerald Walk"] = {
208538,
},
["Runic Bulwark"] = {
208542,
208544,
208547,
209177,
209307,
},
["Hemet Nesingwary - No Pants"] = {
208543,
},
["Anguished Spirits"] = {
208545,
208546,
213897,
213898,
216961,
},
["Bubble FX"] = {
208553,
},
["Ping Tyrande 1 (Horde)"] = {
208555,
},
["Ping Tyrande 2 (Horde)"] = {
208556,
},
["Ping Tyrande 3 (Horde)"] = {
208557,
},
["Ping Tyrande 4 (Horde)"] = {
208558,
},
["Summon Elevator Vehicle"] = {
208560,
},
["Ping Tyrande 5 (horde)"] = {
208563,
},
["Ping Tyrande 6.5 (Horde)"] = {
208564,
},
["Exit Elevator"] = {
208565,
},
["Corrupting Essence"] = {
208568,
208569,
317358,
1233526,
1241520,
1242262,
1242264,
1261531,
},
["Nightmare Gate"] = {
208573,
208725,
},
["Kanthor Talking Head 1"] = {
208575,
},
["Kanthor Talking Head 2"] = {
208576,
},
["Kanthor Talking Head 3"] = {
208577,
},
["Nemesis"] = {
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
["Elevator Camera"] = {
208580,
},
["Eating..."] = {
208584,
208585,
},
["Nightmare Step"] = {
208586,
208688,
},
["Teleport: Shapeshifter Boss"] = {
208587,
},
["Teleport: Evil Tree Boss"] = {
208588,
},
["Teleport: Pestilence Dragon Boss"] = {
208591,
},
["Teleport: Dragons of Nightmare Boss"] = {
208592,
},
["Teleport: Xavius Boss"] = {
208593,
},
["Teleport: Cenarius Boss"] = {
208594,
},
["Teleport: Ursoc Boss"] = {
208595,
},
["Tanned Stonehide Pelt"] = {
208596,
},
["Hazed Vision"] = {
208597,
},
["Corrupting Blast"] = {
208599,
},
["Nightmare Gasp"] = {
208620,
},
["Twisted Strength"] = {
208622,
352047,
352049,
363241,
},
["Ursoc's Lair: Reached Ursoc Conversation"] = {
208623,
},
["Sleeping breath"] = {
208627,
},
["Sleeping Smoke"] = {
208629,
},
["Summon Boat"] = {
208631,
258829,
262443,
270682,
271790,
287708,
},
["Rare Spawn Affix Selector"] = {
208636,
},
["Replacement Kalec's Crystal"] = {
208638,
},
["Echo"] = {
208639,
211022,
213445,
219173,
219175,
219177,
219179,
235694,
364343,
364446,
384092,
},
["Eagle Sentinel"] = {
208643,
},
["_JKL - Absorb Proc Test"] = {
208644,
},
["Eagle Banishment"] = {
208649,
},
["Woozy from Flight"] = {
208651,
},
["Dire Beast: Hawk"] = {
208652,
208679,
208684,
208819,
240698,
},
["Carrion Wave"] = {
208658,
208671,
208672,
},
["Arcanetic Ring"] = {
208659,
208666,
208675,
208807,
208808,
208809,
209330,
225650,
228877,
228881,
229107,
229109,
232881,
232882,
},
["Teleport: Crystal Scorpion"] = {
208660,
},
["Teleport: Chronomatic Anomaly"] = {
208661,
},
["Teleport: Arcane Sentry"] = {
208662,
},
["Teleport: Spellblade"] = {
208663,
},
["Teleport: Dreadlord"] = {
208664,
},
["Teleport: Astromancer"] = {
208665,
},
["Teleport: Botanist"] = {
208667,
},
["Teleport: Doomlord"] = {
208668,
},
["Teleport: Magistrix"] = {
208669,
},
["Teleport: Gul'dan"] = {
208670,
},
["Summon Narrator"] = {
208676,
215170,
},
["Push Item - Hide of Dresaron"] = {
208677,
},
["Test Grip"] = {
208680,
},
["Luffa Wrappings"] = {
208681,
},
["Learn Gladiator's Medallion"] = {
208682,
},
["Gladiator's Medallion"] = {
208683,
277179,
336126,
},
["Rupturing Roar"] = {
208685,
},
["Formula List: Cloak Enchantments"] = {
208686,
},
["Dungeon Intro Convo"] = {
208687,
240707,
},
["Boss 03 Defeated Convo"] = {
208691,
},
["The Dreadlord's Deceit"] = {
208692,
208693,
228224,
},
["Nightmare Spawn Cosmetics"] = {
208694,
},
["Formula: Ley Shocker"] = {
208698,
},
["Al'Akir's Acrimony"] = {
208699,
},
["Summon Dryad and Treant"] = {
208700,
},
["Exit Boat"] = {
208702,
208703,
258828,
259019,
},
["Moonbeam State World (3x)"] = {
208704,
},
["Service of Gorefiend"] = {
208706,
},
["Nature's Will"] = {
208707,
},
["Mylune Party Member"] = {
208708,
},
["Lesson of Razuvious"] = {
208713,
},
["Doomhammer Off-hand Appearance Aura"] = {
208715,
},
["Warder Party Member"] = {
208716,
},
["Doomhammer Off-hand Active"] = {
208717,
},
["Formula List: Ring Enchantments"] = {
208718,
},
["Echoes of the Great Sundering"] = {
208722,
208723,
},
["Crushing Thrash"] = {
208724,
},
["Tendrils of Agony"] = {
208727,
},
["Doomhammer Off-hand Dissolving"] = {
208729,
},
["Felstalkers"] = {
208736,
},
["Into Darkness"] = {
208737,
},
["Emalon 's Charged Core"] = {
208741,
208742,
},
["Corruption: Crushing Shadows"] = {
208748,
208860,
},
["Ping Player Health"] = {
208752,
208753,
},
["Summon Fel Stalkers"] = {
208757,
208758,
208759,
208761,
},
["Mauler"] = {
208762,
},
["Nobundo's Redemption"] = {
208763,
208764,
},
["Update Phase Shift and Despawn Summons (Demon Creator)"] = {
208768,
},
["Flower"] = {
208773,
211112,
226738,
226744,
226751,
226753,
228292,
},
["Elemental Rebalancers"] = {
208776,
208777,
},
["Moose Guardian Aura"] = {
208781,
},
["Koltira's Newfound Will"] = {
208782,
208783,
},
["PH - Essence Font Channeled While Moving"] = {
208785,
},
["Uvanimor, the Unbeautiful"] = {
208786,
208800,
},
["Enchanted Party Mask"] = {
208791,
208824,
1219468,
},
["Destroy Artifact: Claws of Ursoc"] = {
208792,
},
["When Dreams Become Nightmares - Abandon"] = {
208797,
208798,
208799,
},
["Distortion Aura"] = {
208801,
208835,
},
["Soul Corrosion"] = {
208802,
212140,
228265,
470218,
},
["PH - Soothing Mist Channeling Causes Instant Cast Enveloping Mist"] = {
208804,
208805,
},
["Runestone"] = {
208811,
268500,
277867,
},
["Activate Runestone"] = {
208815,
208816,
216204,
},
["Makeshift Harness"] = {
208817,
208820,
},
["Quest Credit for Speaking to Tyrande at Shala'nir"] = {
208818,
},
["Streten's Insanity"] = {
208821,
208822,
},
["Mo'arg Bionic Stabilizers"] = {
208826,
},
["Anger of the Half-Giants"] = {
208827,
},
["Gigantic Anger"] = {
208828,
},
["Jailer"] = {
208831,
209593,
212275,
},
["Kill Credit: Crossroads Portal #2"] = {
208832,
},
["Find the Book Credit"] = {
208833,
},
["Speak to Khadgar Credit"] = {
208834,
},
["Formula: Legion Skinning"] = {
208836,
},
["Gai Plin's Imperial Brew"] = {
208837,
208840,
383700,
383701,
},
["Cascading Slam"] = {
208838,
219026,
219027,
219028,
219046,
333939,
},
["Read"] = {
208841,
240226,
278436,
464912,
},
["Cenedril, Reflector of Hatred"] = {
208842,
},
["Etched in Time"] = {
208861,
210745,
},
["Nightorb"] = {
208862,
},
["Leave the Nightwell"] = {
208863,
208865,
208866,
208867,
225485,
},
["Apply Phase"] = {
208864,
283273,
283533,
284299,
284461,
290887,
293978,
293979,
293981,
336454,
342365,
356700,
},
["Sin'dorei Spite"] = {
208868,
208871,
242690,
},
["Ritual of Flame"] = {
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
["Enchanted Senses"] = {
208874,
},
["Runic Binding"] = {
208876,
},
["Fundamental Observation"] = {
208878,
387035,
},
["Gift of Veri'thas"] = {
208881,
},
["Cleanse Petrification"] = {
208883,
},
["The Shadow Hunter's Voodoo Mask"] = {
208884,
},
["Summon Time Elemental - Slow"] = {
208885,
209005,
211614,
},
["Summon Time Elemental - Fast"] = {
208886,
209007,
211616,
},
["Summon Time Elementals"] = {
208887,
},
["The Shadow Hunter's Regeneration"] = {
208888,
},
["Create Dust of Betrayal"] = {
208889,
},
["Denial of the Half-Giants"] = {
208892,
},
["Kill Credit: Crossroads Portal #3"] = {
208894,
},
["Duskwalker Footpads"] = {
208895,
},
["Dawnwind's Enchantments"] = {
208896,
},
["Alynblaze's Enchantments"] = {
208897,
},
["Driana's Enchantments"] = {
208898,
},
["Harp"] = {
208900,
},
["Time Elemental Dies - Slow"] = {
208906,
209881,
},
["Mannoroth's Bloodletting Manacles"] = {
208908,
},
["Revitalizing Rage"] = {
208909,
},
["Arcing Bonds"] = {
208910,
208915,
208918,
208924,
208930,
209023,
},
["Time Elemental Dies - Fast"] = {
208911,
209882,
},
["Sentinel's Sight"] = {
208912,
208913,
},
["Change Mode - Time Elemental - Slow"] = {
208914,
},
["Change Mode - Time Elemental - Fast"] = {
208916,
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
["Certain Doom"] = {
208927,
213394,
},
["Tidal Totem"] = {
208932,
209069,
233487,
},
["Rites of the Challenger"] = {
208934,
},
["Searing Wounds"] = {
208935,
222079,
372860,
},
["Nightwell"] = {
208936,
},
["Flame Birth"] = {
208938,
},
["Astromancer Skybox 1"] = {
208952,
},
["Astromancer Skybox 2"] = {
208955,
},
["Boost 2.0 [All] - Begin Scenario"] = {
208956,
},
["Astromancer Skybox 3"] = {
208957,
},
["Revealing Flames"] = {
208958,
208959,
208960,
208961,
208962,
},
["Revealing Blizzard"] = {
208965,
208966,
208967,
208968,
208969,
},
["Handing Over"] = {
208973,
208974,
227067,
},
["Empower Ember"] = {
208978,
208979,
211111,
},
["Roots of Shaladrassil"] = {
208980,
233665,
},
["Shaladrassil's Nourishment"] = {
208981,
},
["Loramus Thalipedes' Sacrifice"] = {
209002,
},
["Summon Valeera"] = {
209003,
},
["Conversation 1: Mayruna"] = {
209004,
},
["Formula List: Advanced Cloak Enchantments"] = {
209009,
},
["Kill Credit: Crossroads Portal #4"] = {
209010,
},
["Formula List: Enchanted Companions"] = {
209012,
},
["Formula List: Advanced Ring Enchantments"] = {
209015,
},
["Volatile Felburst"] = {
209019,
209024,
},
["Quelling Strike"] = {
209027,
355637,
355638,
},
["Time Layer Change"] = {
209030,
},
["Bonds of Terror"] = {
209032,
209034,
210449,
210451,
},
["Fortification"] = {
209033,
213340,
213341,
307231,
},
["Bloody Frenzy"] = {
209037,
378739,
407412,
1265063,
},
["Insignia of Ravenholdt"] = {
209041,
209043,
},
["Conversation 4: Solendra"] = {
209042,
},
["Conversation 3: Mythandros"] = {
209044,
},
["Conversation 2: Mardranel"] = {
209045,
},
["Thal'kiel's Consumption"] = {
209046,
211714,
211715,
211717,
},
["Owlkitten Perimeter (Spawn)"] = {
209048,
},
["Kill Credit: Crossroads Portal #5"] = {
209049,
},
["[DND] Start"] = {
209050,
},
["Twisted Gateway"] = {
209056,
209065,
},
["Aviana's Aria"] = {
209057,
},
["Foreboding Presence"] = {
209058,
281718,
},
["Rude Awakening"] = {
209059,
281719,
},
["Summon Val'zuun"] = {
209060,
209830,
},
["PH - Marked Shot Always Hits Current Target"] = {
209061,
},
["Winds of Hyjal"] = {
209062,
209430,
},
["Aviana Banter"] = {
209064,
227139,
},
["Portal to Shadowgore Citadel"] = {
209066,
},
["Nightmare Shroud Allow Interupt"] = {
209079,
},
["Kill Credit: Crossroads Portal #6"] = {
209081,
},
["Violating Strike"] = {
209082,
},
["Quixotic Detonation"] = {
209083,
209084,
209120,
},
["Arcane Disturbance"] = {
209085,
},
["Ping Echeyakee"] = {
209096,
},
["Kill Credit: Rescue Echeyakee"] = {
209100,
},
["Flameshield"] = {
209109,
209592,
},
["Nightmare Shards"] = {
209115,
},
["Kill Credit: Rescue Regthar Deathgate"] = {
209119,
},
["Go Up a Time Layer"] = {
209123,
},
["Dreadlord"] = {
209127,
209142,
209148,
},
["Unnerved"] = {
209128,
456865,
457018,
},
["Hellgate"] = {
209129,
211325,
211326,
},
["Comet Test"] = {
209131,
},
["Wave FX"] = {
209132,
},
["Summon Wave (Center)"] = {
209133,
},
["Cosmetic - Layline A"] = {
209137,
},
["Comets"] = {
209141,
},
["Blackout Strike"] = {
209149,
},
["Illidari Stand: Jace Beam to Demon Ward"] = {
209151,
},
["Summon Wave (Left)"] = {
209155,
},
["Summon Wave (Right)"] = {
209156,
},
["Blackening Soul"] = {
209158,
},
["Scene: Enter Smolderon Throne"] = {
209159,
},
["Serpent's Breath"] = {
209162,
272868,
272869,
285176,
285178,
},
["Slow Time"] = {
209165,
240479,
306431,
361426,
361427,
},
["Fast Time"] = {
209166,
306427,
361428,
361429,
},
["Caught by Wave"] = {
209167,
},
["Spanning Singularity"] = {
209168,
209169,
209170,
209171,
209172,
209174,
209186,
209187,
209433,
209500,
227794,
232974,
233009,
233010,
233011,
233012,
233013,
233064,
233065,
233066,
233067,
233068,
},
["Watcher's Retaliation"] = {
209173,
211984,
},
["Party Costume Vertex"] = {
209175,
},
["Kill Credit: Crossroads Portal #7"] = {
209176,
},
["Forbidden Rune"] = {
209182,
209183,
209189,
},
["Pillar Splash"] = {
209184,
},
["Kill Credit: Rescue Tinkerer Sniggles"] = {
209185,
},
["Felcursed Wounds"] = {
209190,
},
["Flag Daily Cooldown Tracking Quest"] = {
209197,
},
["Eye of Tyr"] = {
209202,
214856,
387174,
},
["Party Costume Moth"] = {
209213,
},
["Party Costume Zhevra"] = {
209214,
},
["Treat Fever"] = {
209215,
211353,
221988,
},
["Bastion of Truth"] = {
209216,
},
["Stern Judgment"] = {
209217,
},
["Consecration in Flame"] = {
209218,
379022,
},
["Fel Vortex"] = {
209219,
},
["Unflinching Defense"] = {
209220,
270531,
270532,
},
["PH Dodging An Attack Generates Energy"] = {
209221,
209222,
},
["Scatter the Shadows"] = {
209223,
},
["Resolve of Truth"] = {
209224,
278076,
},
["Faith's Armor"] = {
209225,
211903,
211905,
211912,
211913,
211914,
211915,
211916,
239295,
239296,
379017,
406101,
},
["Righteous Crusader"] = {
209226,
213570,
213571,
213572,
213573,
213574,
239293,
239294,
},
["End Cosmetic Combat Trigger"] = {
209227,
},
["Shackles of Bryndaor"] = {
209228,
209232,
},
["Out of the Shadows"] = {
209240,
},
["Banish to Helheim"] = {
209241,
},
["Delphuric Beam"] = {
209242,
209244,
209246,
209248,
213716,
214278,
214295,
225654,
423628,
423634,
423635,
423636,
423746,
423771,
},
["Kill Credit: Defend Gold Road Tower"] = {
209243,
},
["Bathe In Flame"] = {
209250,
},
["Kill Credit: Rescue Erk"] = {
209253,
},
["Drinking Horn Cover"] = {
209256,
391370,
},
["Uncontained Fel"] = {
209261,
},
["Caster Revamp - Precast Animation Test - Mage"] = {
209272,
},
["Caster Revamp - Precast Animation Test - Druid"] = {
209273,
},
["Caster Revamp - Precast Animation Test - Priest"] = {
209274,
},
["Caster Revamp - Precast Animation Test - Warlock"] = {
209275,
},
["Mystic Kilt of the Rune Master"] = {
209280,
209302,
},
["Quickened Sigils"] = {
209281,
},
["Sacrifice of the Just"] = {
209285,
384820,
},
["Dungeon Workers Intro Rope"] = {
209286,
},
["Dark Ruination"] = {
209288,
209294,
225898,
},
["Farseer Nobundo"] = {
209289,
},
["Duplicate"] = {
209291,
209296,
209297,
1259171,
1259173,
1259174,
1259175,
},
["Time Echo"] = {
209292,
281328,
},
["Dispersion of Light"] = {
209293,
},
["Party Costume Phoenix"] = {
209303,
},
["Sheet of Ice"] = {
209304,
},
["Netherblade"] = {
209308,
},
["End Conversation"] = {
209310,
279115,
279117,
},
["Cord of Infinity"] = {
209311,
209316,
281263,
},
["Wave Event Intro Conversation"] = {
209312,
},
["Dungeon Workers Break Rope"] = {
209313,
209314,
},
["Void Consumption"] = {
209315,
209874,
243212,
250790,
1227351,
1255168,
},
["Fel Cinders"] = {
209317,
209318,
226495,
226506,
226683,
449756,
},
["Purchase the Book Credit"] = {
209321,
},
["Carrion Beam"] = {
209325,
209326,
},
["Painful Truths"] = {
209331,
209332,
209341,
},
["Cursed Mist"] = {
209333,
209339,
},
["Boost 2.0 [Paladin|Ret] - Advanced Combat B - Watcher"] = {
209335,
},
["Boost 2.0 [Paladin|Ret] - Advanced Combat A - Watcher"] = {
209337,
},
["Soul Absorb"] = {
209342,
209343,
255517,
},
["Fel Orb Cosmetic"] = {
209344,
},
["Fel Orb Channel"] = {
209346,
},
["Worker Intro Convo"] = {
209347,
},
["Kill Credit: Defend Ratchet"] = {
209348,
},
["Boost 2.0 [Paladin+Priest] - Watch for Shield"] = {
209352,
},
["Boost 2.0 [Paladin+Priest] - On Shield"] = {
209353,
},
["Delusions of Grandeur"] = {
209354,
},
["Large Blue Aura with Windfury Base"] = {
209355,
226903,
},
["Pure Magic"] = {
209359,
},
["Intro Sequence Trigger"] = {
209363,
},
["Call the Val'kyr"] = {
209364,
209375,
},
["Spawn Cosmetics"] = {
209367,
214746,
217166,
217191,
217250,
240130,
241351,
241353,
245088,
249105,
263443,
295107,
297562,
301016,
302083,
345265,
346697,
346791,
},
["Shambling Strike"] = {
209370,
356234,
},
["Kill Credit: Rescue Wenikee Boltbucket"] = {
209373,
},
["Boss 01 Intro Convo"] = {
209374,
},
["Forbearant Faithful"] = {
209376,
},
["Windfury Totem Passive"] = {
209386,
},
["Seeping Corruption"] = {
209387,
212855,
226471,
430179,
430183,
430186,
433067,
458017,
},
["Bulwark of Order"] = {
209388,
209389,
387740,
453043,
},
["Boss 01 Intro Ularogg Cast"] = {
209390,
},
["Kill Credit: Crossroads Portal #8"] = {
209391,
},
["Sigil of Binding"] = {
209393,
319743,
},
["Boss 01 Intro Emerge"] = {
209394,
},
["Soul"] = {
209399,
283999,
291794,
323674,
413043,
},
["Ping Yowlon - Pushing the Boundaries"] = {
209401,
},
["Kill Credit: Defend Oil Rig"] = {
209403,
},
["Seal Magic"] = {
209404,
},
["Oneth's Intuition"] = {
209405,
209406,
},
["Oneth's Overconfidence"] = {
209407,
},
["Event Trigger w/Validator"] = {
209408,
},
["Nightfall Orb"] = {
209410,
},
["Kill Credit - Arch-Desecrator Malithar"] = {
209411,
},
["Suppress"] = {
209413,
257403,
334542,
334544,
334554,
334556,
334562,
338406,
},
["PH - Ferocious Bite Refreshes Rake/Thrash Duration Below 25%"] = {
209414,
},
["Startalon Summon w/Validator"] = {
209415,
},
["Mayruna Ping w/Validator"] = {
209416,
},
["Rivermane Remedy"] = {
209418,
},
["Shivan Channel"] = {
209419,
},
["Greenskin's Waterlogged Wristcuffs"] = {
209420,
209423,
},
["Shivan Channel Missile"] = {
209421,
},
["Summon Silverfang"] = {
209422,
},
["Dummy Ping Solendra and Mythandros"] = {
209424,
},
["Create Mortar and Pestle"] = {
209425,
},
["Launch Ghostship"] = {
209428,
},
["Caster Revamp - Precast Animation Test - Right"] = {
209431,
},
["Caster Revamp - Precast Animation Test - Left"] = {
209432,
},
["Flame Hands"] = {
209435,
},
["Cyclone of Gore"] = {
209436,
},
["Firework Launcher Anim Switcher"] = {
209437,
},
["Arcane Hands"] = {
209438,
},
["Gore Droplet"] = {
209439,
209440,
209446,
},
["Text Cooldown"] = {
209442,
},
["Nightmare Infusion"] = {
209443,
209444,
},
["Fel Fire Channel"] = {
209448,
},
["Head Taker"] = {
209449,
260065,
},
["Marquee Bindings of the Sun King"] = {
209450,
},
["Kael'thas's Ultimate Ability"] = {
209455,
},
["Globe Heal"] = {
209456,
},
["Get Picked Up by Grash"] = {
209457,
},
["dummy string ID"] = {
209458,
},
["Unending Rage"] = {
209459,
},
["Worker Regrets Dropping Rope"] = {
209461,
},
["One Against Many"] = {
209462,
429637,
},
["Spawn Tentacles"] = {
209464,
},
["Unsettled Blood"] = {
209466,
209467,
},
["Touch of Corruption"] = {
209469,
},
["Unstable Oculus"] = {
209470,
209475,
209486,
209491,
209503,
209505,
209506,
},
["Crushing Blows"] = {
209472,
},
["Tyr's Enforcer"] = {
209474,
209478,
378285,
378286,
420426,
},
["Wild Detonation"] = {
209477,
},
["Aquatic Lounge"] = {
209479,
},
["Thoradin's Might"] = {
209480,
},
["Valarjar Harpoon"] = {
209482,
209488,
},
["Tactical Advance"] = {
209483,
209484,
327832,
328334,
330961,
346528,
},
["Drain Magic"] = {
209485,
209490,
},
["Get Stepped On"] = {
209487,
},
["Empowered Eye of Gul'dan"] = {
209489,
211107,
211132,
211152,
221728,
221731,
},
["Exploit the Weakness"] = {
209494,
383162,
},
["Terrorspike"] = {
209496,
},
["Gleaming Iron Spike"] = {
209497,
},
["Consecrated Spike"] = {
209498,
},
["Flamespike"] = {
209499,
},
["\"The Felic\""] = {
209501,
},
["Shockinator"] = {
209502,
},
["Immolation Cosmetic"] = {
209504,
},
["Soul Fibril"] = {
209507,
},
["Immaculate Fibril"] = {
209509,
},
["Aqual Mark"] = {
209510,
},
["Straszan Mark"] = {
209511,
},
["Disrupting Energy"] = {
209512,
224572,
},
["Worm Eating Corpse"] = {
209513,
},
["Navarogg Blocks Passage"] = {
209517,
},
["Lantern"] = {
209519,
322726,
},
["Ancient Mistweaver Arts"] = {
209520,
233502,
},
["[DNT] Cup Throw Missile"] = {
209521,
},
["[DNT] Cup Throw Summon"] = {
209522,
},
["Signalling..."] = {
209523,
209524,
258830,
258831,
},
["Life Sentence"] = {
209526,
209530,
209547,
},
["Anarchy"] = {
209527,
},
["Light of the Titans"] = {
209528,
209539,
209540,
378405,
378412,
},
["Summon Fel Tainted Blood"] = {
209529,
},
["Lookout Callout Convo"] = {
209531,
},
["Market Intro Convo"] = {
209536,
},
["Signal Boat"] = {
209537,
},
["Patience"] = {
209538,
},
["Touch of Zakajz"] = {
209541,
209933,
},
["Boost 2.0 [Hunter|Beast] - Advanced Combat A - Watcher"] = {
209542,
},
["Boost 2.0 [Hunter|Beast] - Advanced Combat B - Watcher"] = {
209543,
},
["Empowered Immolation"] = {
209546,
},
["Will of the First King"] = {
209548,
209553,
},
["Lingering Burn"] = {
209549,
425574,
425575,
},
["Boss Death Conversation"] = {
209552,
},
["Focus in Battle"] = {
209554,
},
["Trigger Boros"] = {
209555,
},
["Periodic Skeleton Summon 1"] = {
209556,
},
["Periodic Skeleton Summon 2"] = {
209557,
},
["Conversation: Gryan Stoutmantle"] = {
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
["Defensive Measures"] = {
209559,
},
["Imbue Blessings"] = {
209562,
209883,
},
["Demonsteel Stirrups"] = {
209563,
209564,
233043,
},
["Corrupted Blood of Zakajz"] = {
209566,
209567,
209569,
},
["Exothermic Release"] = {
209568,
209571,
},
["Create Tahu Stone"] = {
209570,
},
["Void Cleave"] = {
209573,
209700,
1262335,
1280928,
},
["Emote To Player Failure"] = {
209575,
227053,
},
["Use - Correct Grave"] = {
209576,
},
["Warbreaker"] = {
209577,
214870,
262161,
404529,
405698,
1223103,
1223108,
1223110,
},
["Strom'kar's Reach"] = {
209579,
209732,
209733,
},
["Debug Speed Boost"] = {
209581,
},
["Worm Approach Convo"] = {
209582,
},
["Zen Focus Tea"] = {
209584,
468430,
},
["Kill Credit: \"Estate Jewelry: Fascinating Fascinators\""] = {
209585,
},
["Summon Helhound"] = {
209586,
},
["Compressed Time"] = {
209590,
209591,
209594,
},
["Temporalisis"] = {
209595,
209596,
209623,
},
["Conflexive Burst"] = {
209597,
209598,
209599,
},
["Fel Lord"] = {
209600,
209601,
212292,
},
["Blade Surge"] = {
209602,
209613,
209667,
211335,
211337,
},
["Queen's Opal Loop"] = {
209603,
209606,
209609,
},
["Queen's Opal Pendant"] = {
209604,
209607,
209610,
},
["Shadowruby Band"] = {
209605,
209608,
209611,
},
["Wind Image"] = {
209614,
},
["Ablation"] = {
209615,
},
["Expedite"] = {
209617,
209618,
226067,
},
["Smashed Armor"] = {
209619,
},
["Recursion"] = {
209620,
209621,
},
["Nightmare Psychosis"] = {
209622,
},
["Boss 03 Intro Mystic Cast"] = {
209625,
},
["Akaari Reveal"] = {
209626,
},
["Summon Creep Area Trigger"] = {
209627,
209631,
209734,
209735,
209880,
209889,
209916,
209917,
210178,
210179,
210404,
210405,
211806,
216126,
216127,
219165,
232868,
234690,
234691,
250816,
255603,
255604,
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
["Piercing Gale"] = {
209628,
209630,
209671,
209675,
210534,
},
["Boss 03 Intro Convo"] = {
209629,
},
["Travel to Dalaran"] = {
209633,
209634,
},
["Inquisitor"] = {
209637,
212293,
},
["Conversation - Tomb Corruption - Precast"] = {
209638,
},
["Conversation - Pummeling Tendrils"] = {
209639,
},
["Conversation - Pummeling Tendrils - Precast"] = {
209640,
},
["Boss 03 Intro Emerge"] = {
209641,
},
["Boss 03 Intro Eats Mystic"] = {
209642,
},
["Leystone Buoy"] = {
209645,
},
["Summon Orik 1"] = {
209652,
},
["Summon Orik 2"] = {
209653,
},
["Summon Orik 3"] = {
209654,
},
["Summon Tahu 1"] = {
209655,
},
["Summon Tahu 2"] = {
209656,
},
["Summon Tahu 3"] = {
209657,
},
["Mass Mill Aethril"] = {
209658,
},
["Mass Mill Dreamleaf"] = {
209659,
},
["Mass Mill Foxflower"] = {
209660,
},
["Mass Mill Fjarnskaggl"] = {
209661,
},
["Mass Mill Starlight Rose"] = {
209662,
},
["Summon Gorvold 1"] = {
209663,
},
["Mass Mill Felwort"] = {
209664,
},
["Summon Gorvold 2"] = {
209665,
},
["Summon Gorvold 3"] = {
209666,
},
["I am Sharas'dal, Scepter of the Tides"] = {
209668,
},
["Mending the Filter - Take Draughts and Cloth"] = {
209669,
},
["Kill Credit: \"Estate Jewelery: A Braggart's Brooch\""] = {
209673,
},
["Slicing Maelstrom"] = {
209676,
209678,
209741,
209742,
214980,
214985,
},
["Conversation - Ghost Vrykul Ritual"] = {
209680,
},
["Navarogg Jumps Down Hole"] = {
209682,
},
["Sharas'dal, Scepter of the Tides"] = {
209684,
209685,
},
["Kill Credit: Galius Miremoore"] = {
209686,
},
["DH_Template_Basic"] = {
209688,
},
["Druid of the Claw"] = {
209690,
215200,
215202,
215203,
439460,
},
["Chromatic Exoskeleton"] = {
209691,
},
["Rampage!"] = {
209694,
209697,
210972,
263571,
1251429,
},
["Coerced Confession"] = {
209695,
},
["Boss 04 Intro Convo"] = {
209698,
},
["Boss 04 Defeated Convo"] = {
209702,
},
["Vrykul Ghost Scene"] = {
209705,
},
["Heart of Frost"] = {
209707,
209721,
287460,
287461,
289220,
289221,
},
["Bond of Cunning"] = {
209712,
209713,
},
["Bond of Cruelty"] = {
209717,
209719,
},
["Bond of Flame"] = {
209722,
209723,
},
["Summon Nightmare Squirrel"] = {
209724,
},
["Complete Scene - Vrykul Ghost Scene"] = {
209726,
},
["Protector of the Grove"] = {
209730,
209731,
},
["Summon Boros"] = {
209737,
209845,
217789,
},
["Akaari Empowerment FX"] = {
209739,
},
["Moonkin Aura"] = {
209740,
209746,
},
["Portal Home Conversation"] = {
209743,
},
["Replenishing Flames"] = {
209744,
209745,
},
["Wreck"] = {
209755,
209757,
209764,
209768,
295445,
302279,
},
["Fel Tome"] = {
209756,
211082,
},
["Purifying..."] = {
209765,
209767,
234079,
234080,
},
["Goremaw's Bite"] = {
209782,
209783,
209784,
209786,
220901,
426591,
426592,
426593,
1269217,
1269674,
1309274,
1309309,
},
["Freezing Arrow"] = {
209789,
209790,
},
["T.N.T."] = {
209793,
},
["Ping NPCs for Defeat"] = {
209796,
},
["Fangs of the Devourer"] = {
209809,
209810,
209816,
209817,
209818,
209819,
},
["Arcane Shield State (Pink)"] = {
209811,
},
["Ping Azuregos"] = {
209821,
},
["Spiderling Squish"] = {
209828,
},
["Stomp Spiderling"] = {
209829,
246449,
311575,
},
["Arcane Web Beam (Boss)"] = {
209833,
},
["Arcane Web Beam (Trash)"] = {
209834,
},
["Akaari's Soul"] = {
209835,
209836,
209837,
212204,
},
["Burning Diffusion"] = {
209839,
},
["Boros Arrives"] = {
209844,
},
["Icicle Barrage"] = {
209846,
209847,
209848,
210996,
211001,
211003,
},
["Cancel Boros"] = {
209850,
},
["Necrotic Wound"] = {
209858,
223929,
233409,
356528,
357610,
458212,
},
["Bolster"] = {
209859,
280001,
1310319,
},
["Volcanic Plume"] = {
209860,
209861,
209862,
357707,
357708,
371789,
},
["Force of Gravity"] = {
209863,
209864,
209865,
209866,
},
["Crosswind"] = {
209867,
209868,
216748,
216749,
},
["Mine Cart Crystals"] = {
209876,
},
["Doug Test - Teleport"] = {
209877,
},
["Custom AI - Player Aura"] = {
209878,
},
["Create Khadgar Hair"] = {
209886,
},
["Serving Platter Male"] = {
209887,
216452,
},
["Entrance Run"] = {
209888,
},
["Abandon Quest - Prot Paladin"] = {
209890,
209891,
},
["Summon Active Vessel"] = {
209894,
},
["Force Cast Summon Vessel"] = {
209896,
},
["Servant Mask"] = {
209898,
},
["Serving Platter Female"] = {
209901,
216450,
},
["Fanatic's Sacrifice"] = {
209902,
209906,
},
["Fixate Grash"] = {
209903,
},
["Thud"] = {
209904,
224666,
},
["Despawn Nightmares"] = {
209909,
},
["Stuff of Nightmares"] = {
209915,
},
["Magma Breaker"] = {
209920,
209921,
209926,
209930,
216368,
},
["Nightmare Channelling"] = {
209925,
225565,
},
["Creeping Nightmare"] = {
209928,
},
["Watery Globules"] = {
209929,
209931,
209935,
209937,
209938,
209939,
209998,
},
["Conjure Watery Globules"] = {
209934,
},
["Grip of Nightmare"] = {
209941,
212240,
},
["Move Allies out of Watery Globules"] = {
209942,
},
["Scenario - Summon Orik 1"] = {
209943,
},
["Summon Lespin"] = {
209944,
},
["Scenario - Summon Orik 2"] = {
209945,
},
["Scenario - Summon Orik 3"] = {
209946,
},
["Rana's Defiance"] = {
209949,
},
["Scenario - Summon Cato 1"] = {
209952,
},
["Scenario - Summon Cato 2"] = {
209953,
},
["Scenario - Summon Cato 3"] = {
209954,
},
["Summon Lespin Flunky 1"] = {
209955,
},
["Summon Lespin Flunky 2"] = {
209956,
},
["Travel Form: Stag"] = {
209959,
},
["Freeing Sylendra"] = {
209962,
},
["Crystal Wall Collision"] = {
209963,
209964,
},
["Spawn Blood"] = {
209965,
209966,
},
["Ablative Pulse"] = {
209971,
},
["Ablating Explosion"] = {
209973,
211799,
},
["Holding Wine Glass"] = {
209976,
},
["Examine Altar of Malorne"] = {
209977,
},
["Summon Broll Bearmantle"] = {
209978,
210183,
212687,
},
["Control Thoughts"] = {
209983,
},
["Prepared Mana Dust"] = {
209988,
},
["Power Word: Atonement"] = {
209990,
},
["Exit Elevator (Cancel Scene)"] = {
209992,
},
["Cancel Execute Bar"] = {
209996,
},
["Sit in Chair"] = {
210001,
210518,
271243,
279054,
},
["Razor Spikes"] = {
210003,
},
["General Trigger 46 to Hunter NPCs"] = {
210006,
},
["Fortified Ley Elixir"] = {
210007,
},
["General Trigger 98 to Boss"] = {
210009,
},
["Maintain Boros"] = {
210010,
},
["Enable Boros"] = {
210011,
},
["Salvation From On High"] = {
210016,
},
["Epocheric Orb"] = {
210022,
210023,
210024,
210275,
210577,
210578,
210581,
210582,
210588,
210589,
210591,
210592,
211618,
213739,
213955,
213956,
225655,
228944,
228949,
1261444,
},
["Scenario - Summon Orik 1a"] = {
210036,
},
["Scenario - Summon Cato 1a"] = {
210043,
},
["Azshara's Power - Abandon Teleport"] = {
210044,
},
["Azshara's Power - Abandon"] = {
210045,
},
["Boost 2.0 [Warlock|Aff] - Advanced Combat A - Watcher"] = {
210051,
},
["Boost 2.0 [Warlock|Aff] - Advanced Combat B - Watcher"] = {
210052,
},
["Greater Blessing of Protection"] = {
210054,
210059,
},
["Set Self to Slumbering Nightmare Phase"] = {
210058,
},
["NPCs Jumps Down Hole of Dungeon Intro"] = {
210061,
},
["Replace Insignia"] = {
210062,
},
["Player Cleared"] = {
210063,
212420,
},
["Enter the Hall of Shadows"] = {
210064,
212422,
},
["Teleport: Hinterlands"] = {
210066,
},
["Manawraith Cosmetic Channel"] = {
210069,
},
["Boost 2.0 [Warlock] - Pause Regen & Burn Mana"] = {
210070,
},
["_JKL - Live update crash test"] = {
210071,
},
["_JKL - live update crash test 2"] = {
210072,
},
["Teleport: Feralas"] = {
210073,
},
["Ancient Energy"] = {
210075,
},
["Skip Fly-In Teleport"] = {
210076,
},
["Remove Ysondre's Seal"] = {
210078,
},
["Jorach Summoned"] = {
210082,
},
["Granny's Flare"] = {
210084,
},
["Before We're Overrun: Doom Commander Beliash Dies 01"] = {
210087,
},
["Before We're Overrun: Taking Power 02"] = {
210091,
},
["Ping Illidari"] = {
210096,
},
["Cell Door Key"] = {
210097,
},
["Jace Darkwaver Credit"] = {
210098,
},
["General Trigger 10 to Allies"] = {
210100,
},
["Hidden No More: Fel Lord Caza Dies 01"] = {
210101,
},
["Goods"] = {
210106,
211129,
},
["Hidden No More: Taking Power 02"] = {
210107,
},
["General Trigger 16 to Allies"] = {
210111,
},
["Rounding Up"] = {
210113,
},
["Emperor's Gift - Abandon"] = {
210114,
},
["Emperor's Gift - Abandon Teleport"] = {
210115,
},
["Mass Mill Yseralline Seeds"] = {
210116,
},
["Shadowy Ghost Visual V2"] = {
210118,
},
["Dummy Cone of Cold"] = {
210120,
},
["Examine Clue 2"] = {
210123,
},
["Dummy Frostbolt"] = {
210127,
},
["Glowing Lantern"] = {
210129,
211095,
},
["Reanimation"] = {
210130,
210141,
210158,
228104,
234199,
323753,
323892,
328977,
346631,
410266,
1257716,
1257728,
1257729,
},
["Trampling Charge"] = {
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
["Truthguard"] = {
210132,
210133,
399295,
406385,
406395,
1268904,
},
["Wind Hands"] = {
210140,
},
["Xavius Holding Tears"] = {
210142,
},
["Footprints: Invisible"] = {
210149,
},
["Toxic Retch"] = {
210150,
210159,
210164,
210166,
217828,
217851,
224719,
},
["Death Sweep"] = {
210152,
210153,
210155,
334107,
393054,
393055,
},
["Footprints: See Aura"] = {
210163,
},
["Create Lunastre Drink"] = {
210169,
},
["Kill Credit: Choose a Sixth"] = {
210174,
210175,
},
["Exit the Hall of Shadows"] = {
210176,
212425,
},
["Spiked Shield"] = {
210177,
213512,
277505,
},
["Reforming the Council"] = {
210181,
},
["Blue Flame Special"] = {
210182,
},
["Summon Rana Greathoof"] = {
210185,
210186,
},
["Abandon Choice"] = {
210188,
},
["Legion Wings"] = {
210189,
},
["Voidform 4"] = {
210196,
},
["Voidform 3"] = {
210197,
},
["Voidform 2"] = {
210198,
},
["Voidform 1"] = {
210199,
},
["Foul Stench"] = {
210202,
},
["Insanity Level 1"] = {
210203,
},
["Insanity Level 2"] = {
210204,
},
["Infested Mind - Immunity Aura"] = {
210207,
},
["Summon Nightwatcher"] = {
210208,
210209,
210210,
210211,
},
["Vanish Glyph"] = {
210212,
},
["Smashing"] = {
210213,
210214,
262367,
289302,
289316,
},
["Cosmetic - Tahu Spirit Channeling"] = {
210218,
},
["Conversation: Ritssyn's Speech"] = {
210221,
},
["Cheer"] = {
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
["General Trigger 15 to Allies"] = {
210225,
},
["Nightmare Discharge"] = {
210227,
210234,
210236,
},
["Dripping Fangs"] = {
210228,
210229,
269788,
1280934,
1280935,
},
["Lingering"] = {
210238,
},
["Teleport to Ulduar"] = {
210240,
292589,
},
["Web of Pain"] = {
210242,
210245,
210254,
215288,
215300,
215303,
215307,
218656,
233485,
},
["Conversation: Golarb's Speech"] = {
210244,
},
["Holding Kaya"] = {
210246,
},
["Despawn All Followers"] = {
210247,
},
["Disable Beacon"] = {
210253,
},
["Blessing of Sanctuary"] = {
210256,
},
["Void Paralysis"] = {
210258,
},
["General Trigger 20 to Allies"] = {
210259,
},
["Arcane Growth"] = {
210260,
},
["Sound Alarm"] = {
210261,
441287,
441288,
444298,
},
["Nightmare Death"] = {
210262,
},
["Manifest Corruption"] = {
210264,
},
["Mixing Pigment"] = {
210267,
},
["Boss Reveal Scene: Prot Paladin"] = {
210269,
},
["Waterlogged Scroll"] = {
210270,
211087,
},
["Cancel/Complete Scene - Prot Paladin Boss Reveal"] = {
210271,
},
["Ancient Safeguards"] = {
210272,
226021,
227115,
227116,
302664,
},
["Locklimb Powder"] = {
210274,
210276,
210381,
},
["Nightmare Sky"] = {
210278,
},
["Creeping Nightmares"] = {
210279,
210280,
},
["Spider Start"] = {
210284,
},
["Summon Nightmare Horror"] = {
210289,
},
["Nightmare Brambles"] = {
210290,
210311,
210312,
210315,
210316,
210331,
210337,
214308,
225808,
},
["Spider Transform"] = {
210292,
226055,
228523,
},
["Bird Transform"] = {
210293,
226039,
228513,
},
["Divine Favor"] = {
210294,
210303,
460422,
1270916,
},
["Interact"] = {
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
347634,
349843,
363428,
363433,
363435,
363438,
363439,
369455,
382790,
415507,
427128,
472730,
1237846,
1266542,
1283769,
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
["Cycle Insanity"] = {
210297,
},
["Boost 2.0 [Hunter|Beast] - Set CD for BW for practice"] = {
210298,
},
["Voidform Base"] = {
210299,
},
["A Ring Unbroken - Abandon Teleport"] = {
210300,
},
["A Ring Unbroken - Abandon"] = {
210301,
},
["Bramble Swarm"] = {
210302,
},
["Carrying the Wounded"] = {
210304,
},
["Mega Frost Channeling"] = {
210306,
},
["Darkwing Form"] = {
210308,
},
["Transform Dissolve"] = {
210309,
},
["Golden Ghost Visual V2"] = {
210310,
},
["Twilight Trance"] = {
210313,
},
["Prime Vengeance"] = {
210318,
},
["Vengeance Aura"] = {
210323,
210324,
288624,
288638,
},
["Tide Behemoth Killed"] = {
210325,
},
["Arachnid Form"] = {
210326,
226020,
},
["Web Crawlers"] = {
210327,
210644,
224833,
},
["Defacing"] = {
210329,
210330,
},
["Glyph of the Feral Chameleon"] = {
210333,
225532,
},
["The Feral Chameleon"] = {
210334,
},
["Dread Thorns"] = {
210340,
210342,
210601,
},
["Warrior of Light"] = {
210341,
1273089,
},
["Autumnal Bloom"] = {
210343,
},
["Recipe: Glyph of Crackling Flames"] = {
210344,
},
["Aura of Dread Thorns"] = {
210346,
},
["Summon Mana Kitten"] = {
210348,
},
["Follower: Zen'tabra"] = {
210349,
},
["Follower: Naralex"] = {
210350,
},
["Follower: Broll Bearmantle"] = {
210351,
},
["Follower: Sylendra Gladesong"] = {
210352,
},
["Join the Party - Jace"] = {
210353,
212211,
},
["Follower: Brightwing"] = {
210354,
},
["Follower: Mylune"] = {
210355,
},
["Follower: Hamuul Runetotem"] = {
210356,
},
["Follower: Remulos"] = {
210357,
},
["Return to Dalaran"] = {
210358,
210359,
210360,
211980,
213022,
},
["General Trigger 99 to Allies"] = {
210364,
211697,
},
["Invisibility?"] = {
210365,
},
["Bird Transform Cast Initial"] = {
210366,
},
["Grab Spiderling"] = {
210367,
},
["Darkest before the Dawn"] = {
210378,
210391,
},
["Light's Onslaught"] = {
210379,
212629,
},
["Permeliative Torment"] = {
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
211260,
211261,
225653,
},
["Follow Me, Sweet Wee Creature"] = {
210389,
210390,
},
["Summon Withered Captive"] = {
210392,
},
["Summon Faerie Dragon"] = {
210393,
},
["Poisoned Flask"] = {
210397,
},
["Removing Arrow..."] = {
210402,
},
["Transform Zeryxia"] = {
210403,
},
["Return of the Light - Abandon Teleport"] = {
210419,
},
["Summon Anarys Actor Female"] = {
210420,
},
["Ill-Prepared"] = {
210421,
},
["Return of the Light - Abandon"] = {
210424,
},
["Ysera's Dream Draught"] = {
210427,
},
["Teleport: The Twilight Throne"] = {
210431,
},
["Summon Anarys Actor Male"] = {
210432,
},
["Teleport: Twilight Depths"] = {
210434,
},
["Call Vigilant Nightwatch"] = {
210435,
},
["Call Flat-Footed Nightwatch"] = {
210436,
},
["Stop Gul'dan!: Crusher Dies 01"] = {
210439,
},
["Muln Earthfury"] = {
210443,
},
["End of Phase 2"] = {
210457,
},
["Stop Gul'dan!: Taking Power 02"] = {
210461,
},
["Assist Jace"] = {
210468,
},
["Enable Crystal"] = {
210469,
},
["heal10"] = {
210470,
},
["Objective 2 Complete"] = {
210474,
},
["Start Phase 3"] = {
210475,
},
["Master of Escape"] = {
210476,
},
["Join the Party - Boja"] = {
210481,
212214,
},
["Forged in Fire: Immolanth Dies 01"] = {
210483,
},
["Forged in Fire: Taking Power 02"] = {
210486,
},
["Between Us and Freedom: Bastillax Dies 01"] = {
210493,
},
["Between Us and Freedom: Bastillax Dies 02"] = {
210496,
},
["Between Us and Freedom: Taking Power 02"] = {
210500,
},
["Demonic Power"] = {
210508,
265273,
281870,
1276788,
},
["Marksman Temp Quiver Passive"] = {
210509,
},
["Holy Paladin Temp Libram Passive"] = {
210510,
},
["Objective 3 Boss Slain Convo"] = {
210511,
},
["Phase 3 - Boss Defeated"] = {
210512,
},
["Summon Moon Guard Captive"] = {
210513,
},
["Activate Fel Object"] = {
210514,
},
["Mana Capture"] = {
210516,
},
["Summon Anarys Quest Boss Male"] = {
210521,
},
["Summon Anarys Quest Boss Female"] = {
210522,
},
["Energize Guardian"] = {
210523,
},
["Poisoned!"] = {
210524,
},
["Able to Raise Glass"] = {
210531,
},
["Rally the Nightwatchers"] = {
210543,
210554,
},
["Ping for Anarys Male"] = {
210545,
},
["Epocheric Orb Falloff"] = {
210546,
},
["Razor Wing"] = {
210547,
210553,
212842,
212853,
222140,
222142,
222143,
228743,
232747,
317908,
319275,
},
["Condition Aura"] = {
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
328044,
329045,
333934,
338281,
341899,
342029,
342030,
},
["Ritual of the Wilds"] = {
210552,
},
["Honed Instincts"] = {
210557,
},
["Create Shipment - Troop - Warlock - Acolyte - Black Harvest Initiate"] = {
210560,
},
["Build Troop - Warlock A - Black Harvest Acolytes"] = {
210562,
},
["Create Shipment - Troop - Warlock - Imp - Imp"] = {
210565,
},
["Build Troop - Imp - Imp"] = {
210566,
},
["Build Troop - Felguard Demons"] = {
210567,
},
["Create Shipment - Troop - Warlock - Felguard Demons"] = {
210568,
239376,
},
["Razor Fangs"] = {
210570,
},
["Feral Power"] = {
210571,
},
["Ashamane's Energy"] = {
210579,
210583,
},
["Ping for Anarys Female"] = {
210587,
},
["Tear the Flesh"] = {
210593,
},
["Anarys Guardian Aura"] = {
210596,
},
["Spring Cleaning"] = {
210598,
},
["Click Me Cosmetic"] = {
210599,
},
["Secured"] = {
210600,
},
["Praetorian's Tidecallers"] = {
210604,
},
["Sweep Courtyard"] = {
210605,
},
["Focuser of Jonat, the Elder"] = {
210606,
},
["Jonat's Focus"] = {
210607,
},
["Songs of Battle"] = {
210608,
210653,
},
["Mana-Starved"] = {
210615,
},
["Destructive Nightmares"] = {
210617,
210619,
216757,
},
["Emerald Gateway"] = {
210625,
},
["Songs of Peace"] = {
210626,
210654,
},
["Songs of the Legion"] = {
210628,
210656,
},
["Muze's Unwavering Will"] = {
210632,
},
["Aessina's Blessing"] = {
210633,
},
["Peining Blow"] = {
210635,
},
["Hardened Roots"] = {
210638,
},
["Hunter's Call"] = {
210642,
},
["Totem Mastery"] = {
210643,
226772,
262395,
333925,
},
["Arcanic Bane"] = {
210645,
},
["Malorne's Speech"] = {
210647,
},
["Stormweave"] = {
210648,
},
["Protection of Ashamane"] = {
210650,
210655,
213557,
214274,
},
["Ember Totem"] = {
210657,
210658,
262398,
262399,
},
["Tailwind Totem"] = {
210659,
210660,
262400,
262401,
},
["Unstable Flux"] = {
210662,
232072,
},
["Northern Hawk Owl"] = {
210665,
},
["Ekowraith, Creator of Worlds"] = {
210667,
},
["Fledgling Warden Owl"] = {
210669,
},
["Extinguished Eye"] = {
210671,
},
["Hateful Eye"] = {
210672,
},
["Eye of Inquisition"] = {
210673,
},
["Dream Whelpling"] = {
210674,
},
["Nightmare Whelpling"] = {
210675,
},
["Shadow Thrash"] = {
210676,
210686,
210687,
1264485,
},
["Sewer-Pipe Jelly"] = {
210677,
},
["Ridgeback Piglet"] = {
210678,
},
["Brown Piglet"] = {
210679,
},
["Black Piglet"] = {
210680,
},
["Thaumaturgical Piglet"] = {
210681,
},
["Alarm-o-Bot"] = {
210682,
},
["Knockoff Blingtron"] = {
210683,
},
["Fixate Random Target"] = {
210685,
210744,
210746,
},
["Red Broodling"] = {
210690,
},
["Leyline Broodling"] = {
210691,
},
["Purple Broodling"] = {
210692,
},
["Yellow Broodling"] = {
210693,
},
["Baby Elderhorn"] = {
210694,
},
["Sunborne Val'kyr"] = {
210695,
},
["Wyrmy Tunkins"] = {
210697,
},
["Celestial Calf"] = {
210698,
},
["Felbat Pup"] = {
210699,
},
["Corgi Pup"] = {
210701,
},
["Ashamane's Bite"] = {
210702,
},
["Shadow Strangle"] = {
210703,
},
["Ashamane's Rip"] = {
210705,
224435,
},
["Ping Shae"] = {
210708,
},
["Icefury"] = {
210714,
462816,
462818,
},
["Holy Judgment"] = {
210715,
210718,
},
["Ashamane's Frenzy"] = {
210722,
210723,
214843,
217363,
217364,
},
["Ritual of Unbinding"] = {
210724,
210763,
210768,
},
["Touch of the Magi"] = {
210725,
210824,
210833,
321507,
343215,
},
["Mark of Aluneth"] = {
210726,
211056,
211076,
211088,
214849,
224968,
},
["Sloooow Down"] = {
210730,
210732,
},
["T'uure"] = {
210733,
210734,
},
["Phase 2 - Crystal Destroyed"] = {
210735,
},
["Boost 2.0 [Shaman|Ele] - Advanced Combat A - Watcher"] = {
210736,
},
["Boost 2.0 [Shaman|Ele] - Advanced Combat B - Watcher"] = {
210737,
},
["Introduction"] = {
210739,
},
["Static Storm"] = {
210747,
210748,
210749,
},
["Aspect of the Fox"] = {
210751,
1219162,
1223907,
},
["Aspect of the Dragonhawk"] = {
210752,
},
["Aspect of the Monkey"] = {
210753,
435533,
},
["Aspect of the Viper"] = {
210754,
},
["Aspect of the Iron Hawk"] = {
210759,
},
["Rune Strike"] = {
210764,
274773,
316239,
},
["Nightmare Pod"] = {
210766,
},
["Warm Up For Holy Paladin Acquisition Scenario"] = {
210769,
},
["Ritual of Tides"] = {
210773,
210876,
},
["Abandon Quest - Holy Paladin"] = {
210779,
210784,
},
["Darkest Nightmare"] = {
210780,
210786,
},
["Dark Reconstitution"] = {
210781,
249113,
265089,
307569,
},
["Twisting Shadows"] = {
210792,
210850,
210863,
210864,
210877,
214434,
221869,
316632,
316642,
316644,
316645,
316647,
316648,
316652,
341629,
342015,
},
["Rising Thunder"] = {
210804,
},
["T'uure's Light"] = {
210807,
},
["Time Anomaly!"] = {
210808,
371736,
},
["Water Aura"] = {
210809,
},
["Recipe: Mass Mill Yseralline Seeds"] = {
210810,
},
["Recipe: Mass Mill Aethril"] = {
210811,
},
["Recipe: Mass Mill Dreamleaf"] = {
210812,
},
["Recipe: Mass Mill Foxflower"] = {
210813,
},
["Recipe: Mass Mill Fjarnskaggl"] = {
210814,
},
["Recipe: Mass Mill Starlight Rose"] = {
210815,
},
["Recipe: Mass Mill Felwort"] = {
210816,
},
["Summon Ladder"] = {
210821,
},
["Ritual of Tides Earthquake"] = {
210823,
},
["Final Boss Defeated Convo"] = {
210828,
},
["Legion Fishing"] = {
210829,
271672,
271673,
},
["Final Boss Convo Complete"] = {
210834,
214499,
},
["Reactivating"] = {
210836,
210841,
237220,
241313,
311031,
311032,
384045,
1235818,
1240165,
},
["Standing On It"] = {
210837,
},
["Generic Solo Experience Confirmation Dialogue"] = {
210839,
},
["Razelikh's Defilement"] = {
210840,
337544,
},
["Ping Ly'leth 03"] = {
210843,
},
["Set Bone"] = {
210849,
211926,
221991,
},
["Create Shipment - Troop - Mage - Apprentice"] = {
210851,
},
["Acherus Drapes"] = {
210852,
210862,
},
["Elemental Assault"] = {
210853,
},
["Serpent Ward Focus"] = {
210855,
247571,
},
["Vol'jin's Serpent Ward"] = {
210858,
},
["Fel Wound"] = {
210860,
},
["Germinating"] = {
210861,
},
["Runemaster's Pauldrons"] = {
210867,
},
["Invoking Text"] = {
210871,
210872,
},
["Charged Pulse"] = {
210875,
355584,
},
["Build Troop - Mage Water Elementals"] = {
210878,
},
["Build Troop - Mage Apprentice"] = {
210881,
},
["Build Troop - Mage C"] = {
210882,
},
["Build Troop - Death Knight - Ghouls"] = {
210883,
},
["Build Troop - Death Knight - Ebon Knights"] = {
210884,
},
["Build Troop - Death Knight C"] = {
210885,
},
["Black Rook Rumble"] = {
211128,
211197,
211570,
220098,
},
["Build Troop - Demon Hunter - Ashtongue Warriors"] = {
210886,
},
["Build Troop - Demon Hunter Illidari Adept"] = {
210887,
},
["Build Troop - Demon Hunter C"] = {
210888,
},
["Build Troop - Druid Dryads"] = {
210889,
},
["Build Troop - Druid of the Claw"] = {
210890,
},
["Horn of Jale"] = {
210891,
210983,
},
["Build Troop - Druid Keepers of the Grove"] = {
210892,
},
["Build Troop - Hunter Archers"] = {
210893,
},
["Build Troop - Hunter Trackers"] = {
210894,
},
["Build Troop - Hunter C"] = {
210895,
},
["Build Troop - Paladin Silver Hand Squires"] = {
210898,
},
["Build Troop - Paladin - Silver Hand Knights"] = {
210899,
},
["Build Troop - Paladin C"] = {
210900,
},
["Build Troop - Priest - Acolytes"] = {
210901,
},
["Build Troop - Priest - Zealots"] = {
210902,
},
["Build Troop - Priest C"] = {
210903,
},
["Build Troop - Rogue - Bandits"] = {
210904,
},
["Build Troop - Rogue - Pirates"] = {
210905,
},
["Build Troop - Rogue C"] = {
210906,
},
["Build Troop - Shaman A - Earthcallers"] = {
210907,
},
["Create Garrison and Confirm Solo Experience Package"] = {
210908,
},
["Build Troop - Shaman - Lesser Elementals"] = {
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
["Build Troop - Warrior C"] = {
210914,
},
["Create Shipment - Troop - Mage - Water Elementals"] = {
210915,
},
["Linked Roots"] = {
210921,
210946,
},
["Way of the Shado-Pan"] = {
210924,
},
["Treating"] = {
210925,
210926,
381536,
},
["Stealth Attack"] = {
210929,
212428,
},
["Brewers Luck"] = {
210930,
},
["Nightmare Gaze"] = {
210931,
219030,
219031,
},
["Heart of Shadow"] = {
210932,
212352,
212458,
},
["Odyns Wrath"] = {
210935,
210937,
211316,
211393,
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
["Create Shipment - Troop - Druid - Dryads"] = {
210945,
},
["Sapling Visual"] = {
210947,
},
["Dark Storm"] = {
210948,
211033,
211038,
211049,
211122,
211124,
213936,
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
["Kirel Narak"] = {
210970,
},
["Dark Whispers - Abandon - Teleport"] = {
210981,
},
["Dark Whispers - Abandon"] = {
210982,
},
["Eye of Fate"] = {
210984,
},
["Dissolve Cleansed In"] = {
210988,
},
["Fury of the Maw"] = {
210990,
228027,
228032,
228055,
228291,
228300,
228313,
230356,
},
["Knock Off"] = {
210991,
234105,
},
["Obsidian Stone Spaulders"] = {
210992,
210999,
},
["Thunderspark Barrier"] = {
210993,
},
["Ping Elder 2"] = {
210997,
},
["Ping Elder 3"] = {
210998,
},
["Nether Wound"] = {
211000,
},
["Potentiation"] = {
211005,
},
["Mask of Mirror Image"] = {
211006,
},
["Eye of the Vortex"] = {
211007,
},
["Update Interactions on Heartbeat"] = {
211024,
},
["Shadow Soul"] = {
211026,
},
["Ping Elder Reverse Cast 2"] = {
211030,
},
["Ping Elder Reverse Cast 3"] = {
211031,
},
["Ping Dreadlord"] = {
211035,
232762,
},
["Celerity Zone"] = {
211037,
211064,
215131,
215132,
},
["Item - Death Knight T19 Blood 2P Bonus"] = {
211039,
},
["Death Rune"] = {
211040,
},
["Item - Death Knight T19 Blood 4P Bonus"] = {
211041,
},
["Item - Death Knight T19 Frost 2P Bonus"] = {
211042,
},
["Cancel Ride Vehicle"] = {
211044,
211072,
234101,
},
["Item - Death Knight T19 Frost 4P Bonus"] = {
211045,
},
["Item - Death Knight T19 Unholy 2P Bonus"] = {
211047,
},
["Item - Death Knight T19 Unholy 4P Bonus"] = {
211050,
},
["Item - Demon Hunter T19 Havoc 2P Bonus"] = {
211054,
},
["State Visual Bug"] = {
211055,
},
["Adam's Hunter's Mark Everything"] = {
211059,
},
["Start"] = {
211066,
271648,
271941,
272068,
292066,
368837,
368839,
410534,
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
1230122,
1246458,
1248314,
1248315,
1248316,
1279986,
1317905,
1327605,
1327635,
1327636,
1327637,
},
["Malorne Arrives"] = {
211069,
},
["Start Channel"] = {
211070,
},
["Starlight Rose Brew"] = {
211071,
},
["Desiccating Stomp"] = {
211073,
226816,
226821,
},
["Item - Demon Hunter T19 Havoc 4P Bonus"] = {
211074,
},
["Item - Demon Hunter T19 Vengeance 2P Bonus"] = {
211075,
},
["Item - Demon Hunter T19 Vengeance 4P Bonus"] = {
211077,
},
["Comforting Light"] = {
211080,
},
["Flowing Waters"] = {
211084,
},
["Lunar Empowerment"] = {
211091,
292664,
},
["Item - Druid T19 Balance 2P Bonus"] = {
211092,
},
["Dark Shielding"] = {
211096,
},
["Maw of Shadows"] = {
211099,
},
["Succulent Cuisine"] = {
211102,
},
["Item - Druid T19 Balance 4P Bonus"] = {
211104,
},
["Dirty Hands"] = {
211105,
},
["The Doom of Azeroth"] = {
211106,
},
["Summoner's Prowess"] = {
211108,
},
["Umbral Spores"] = {
211110,
},
["Create Shipment - Troop - Monk - Celestials"] = {
211114,
},
["Phase Breach"] = {
211115,
},
["Build Troop - Celesital"] = {
211116,
},
["Broken Bond"] = {
211117,
294366,
294369,
294373,
345902,
1219550,
1219551,
1219554,
},
["Infernal Furnace"] = {
211119,
},
["Sharpened Dreadfangs"] = {
211123,
215111,
},
["Parallel Dimension"] = {
211125,
},
["Legionwrath"] = {
211126,
},
["Firm Resolve"] = {
211131,
},
["Faerie Dust"] = {
211134,
211364,
284260,
319214,
319970,
320067,
323695,
332913,
},
["Foul Winds"] = {
211137,
240229,
240238,
264572,
264576,
264604,
355127,
355128,
},
["Item - Druid T19 Feral 2P Bonus"] = {
211140,
},
["Item - Druid T19 Feral 4P Bonus"] = {
211142,
},
["Summon Drunken Mage"] = {
211143,
},
["Open Link"] = {
211144,
},
["Item - Druid T19 Guardian 2P Bonus"] = {
211149,
},
["Item - Druid T19 Guardian 4P Bonus"] = {
211150,
},
["Impaled!"] = {
211153,
},
["Stabilize"] = {
211155,
211696,
221990,
408960,
1234024,
1264339,
1264425,
1264462,
1264463,
1264464,
},
["Call Scalewarden"] = {
211157,
211159,
211163,
211164,
211166,
211167,
211175,
211281,
},
["Imp-erator"] = {
211158,
416230,
},
["Natural Defenses"] = {
211160,
1233585,
},
["50 Ancient Mana"] = {
211161,
222929,
},
["Item - Druid T19 Restoration 2P Bonus"] = {
211165,
},
["Create Half-Full Bottle of Arcwine"] = {
211168,
},
["Item - Druid T19 Restoration 4P Bonus"] = {
211170,
232469,
},
["Glass of Arcwine"] = {
211171,
},
["Item - Hunter T19 Beast Mastery 2P Bonus"] = {
211172,
},
["Nightmare Buffet"] = {
211178,
211180,
211182,
},
["Item - Hunter T19 Beast Mastery 4P Bonus"] = {
211181,
},
["Demon Finder"] = {
211184,
},
["Frozen In Time"] = {
211187,
417587,
},
["Rotten Breath"] = {
211188,
211189,
211192,
211196,
241879,
241881,
273475,
273599,
},
["Destructive Wake"] = {
211191,
211198,
1277955,
1277956,
},
["Arcane Rift"] = {
211200,
388901,
388902,
1279418,
},
["Arcane Energy Big Fill"] = {
211201,
},
["Summon Astral Spark"] = {
211202,
},
["Arcane Slicer"] = {
211204,
211205,
211209,
211217,
211221,
211424,
1277975,
1277978,
1277979,
1277980,
1277981,
1277982,
},
["Arcane Energy Small Fill"] = {
211206,
},
["5P-2x3D Engaged"] = {
211207,
},
["Fel Flame"] = {
211208,
211480,
216719,
236517,
403273,
},
["Force Specialization"] = {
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
["King Stormheim"] = {
211212,
211213,
},
["The Expendables"] = {
211218,
211219,
228906,
387600,
387601,
},
["Downloading"] = {
211257,
},
["Furbolg Vehicle: Maintain"] = {
211270,
},
["Champions: Summon Vehicle (Furbolg)"] = {
211276,
},
["Boost 2.0 [Warrior|Arms] - Advanced Combat A - Watcher"] = {
211277,
},
["Teleport from War of the Ancients (Val'sharah)"] = {
211278,
234248,
234249,
234250,
},
["Boost 2.0 [Warrior|Arms] - Advanced Combat B - Watcher"] = {
211279,
},
["Obtain Blood Sample"] = {
211284,
211467,
},
["Kill Credit: Speak to Empyrean Society"] = {
211287,
},
["Nalthanis - Cosmetic Enchanting"] = {
211288,
},
["Bear Claw"] = {
211290,
211292,
},
["Drained Blood"] = {
211291,
},
["Searing Glare"] = {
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
},
["Arkethrax Pose"] = {
211294,
},
["Night Elf Vehicle: Maintain"] = {
211301,
},
["Champions: Summon Vehicle (Night Elf)"] = {
211302,
},
["Force Beam"] = {
211307,
},
["Artificial Stamina"] = {
211309,
},
["Q:42128 Abandon"] = {
211312,
},
["Archbishop Benedictus' Restitution"] = {
211317,
211336,
},
["Sarah Test"] = {
211318,
237549,
},
["Restitution"] = {
211319,
391124,
},
["Debug - Clear Hati Debuff"] = {
211320,
},
["Item - Hunter T19 Marksmanship 4P Bonus"] = {
211322,
},
["Item - Hunter T19 Marksmanship 2P Bonus"] = {
211331,
},
["Sarah Test 2"] = {
211334,
},
["Crazed Assault"] = {
211338,
211339,
},
["Item - Hunter T19 Survival 2P Bonus"] = {
211340,
},
["Troubled Air Visual"] = {
211341,
},
["Fusion Press"] = {
211342,
211343,
211901,
212203,
},
["Empyrean Arcane Beam (Cosmetic)"] = {
211350,
},
["Read Self"] = {
211366,
},
["Hammer Ghostly Visual"] = {
211367,
},
["Twisted Touch of Life"] = {
211368,
211462,
},
["Evil Butler Ability Callout 01"] = {
211371,
},
["Evil Butler Ability Callout 02"] = {
211372,
},
["Good Butler Ability Callout 01"] = {
211376,
},
["Whirlwind Area Trigger Aura"] = {
211377,
},
["Good Butler Ability Callout 05"] = {
211378,
},
["Item - Mage T19 Arcane 2P Bonus"] = {
211379,
},
["Image of Calindris"] = {
211380,
},
["Maniac Ability Callout 01"] = {
211381,
},
["Felblaze Leap"] = {
211384,
},
["Item - Mage T19 Arcane 4P Bonus"] = {
211386,
},
["Felblaze Puddle"] = {
211387,
211391,
},
["Troubled Wind"] = {
211388,
},
["Combat Ally"] = {
211390,
},
["Heavy Stone"] = {
211392,
211413,
211465,
},
["Item - Mage T19 Fire 2P Bonus"] = {
211394,
},
["Item - Mage T19 Fire 4P Bonus"] = {
211395,
},
["Summon Suramar Exile"] = {
211396,
},
["Champions: Summon Vehicle (Dryad)"] = {
211397,
},
["Dryad Vehicle: Maintain"] = {
211398,
},
["Streaking"] = {
211399,
},
["Drifting Embers"] = {
211401,
211408,
211412,
224375,
224376,
224377,
402736,
402738,
402742,
402745,
402746,
},
["Item - Mage T19 Frost 4P Bonus"] = {
211404,
},
["Poisonous Song"] = {
211405,
},
["Item - Mage T19 Frost 2P Bonus"] = {
211411,
},
["Deceptive Retreat"] = {
211414,
211416,
},
["Item - Monk T19 Brewmaster 2P Bonus"] = {
211415,
},
["Item - Monk T19 Brewmaster 4P Bonus"] = {
211417,
},
["Item - Monk T19 Mistweaver 2P Bonus"] = {
211418,
},
["Unfurl Winds"] = {
211419,
},
["Lifting"] = {
211421,
280646,
287718,
386543,
409298,
419911,
424527,
445460,
1225014,
1233793,
1311785,
},
["Item - Monk T19 Mistweaver 4P Bonus"] = {
211423,
},
["Item - Monk T19 Windwalker 2P Bonus"] = {
211427,
},
["Item - Monk T19 Windwalker 4P Bonus"] = {
211430,
},
["Call Snowfeather"] = {
211431,
},
["Combo Master"] = {
211432,
401299,
401301,
},
["Arcane Barrage (cosmetic)"] = {
211434,
},
["Al'maiesh, the Cord of Hope"] = {
211435,
211440,
211442,
211443,
},
["Item - Paladin T19 Holy 2P Bonus"] = {
211436,
},
["Item - Paladin T19 Holy 4P Bonus"] = {
211438,
},
["Will of the Demon Within"] = {
211439,
227069,
228240,
},
["Drop Stone"] = {
211441,
},
["Item - Paladin T19 Retribution 2P Bonus"] = {
211444,
},
["Summon Malorne"] = {
211445,
},
["One with the Glade"] = {
211446,
211447,
211580,
},
["Item - Paladin T19 Retribution 4P Bonus"] = {
211448,
},
["Rock Dropped"] = {
211458,
211460,
},
["Creature Eating"] = {
211459,
},
["Ping Whirlwind to Move"] = {
211468,
},
["Drop Here"] = {
211469,
1276274,
},
["Scorned Touch"] = {
211471,
211472,
211487,
},
["Val'sharah War of the Ancients Aura"] = {
211474,
},
["Summon Whelp"] = {
211475,
},
["Tree Vehicle: Maintain"] = {
211479,
},
["Highmountain War of the Ancients Aura"] = {
211481,
},
["Thwen Encounter Transition Self"] = {
211482,
},
["Champions: Summon Vehicle (Tree)"] = {
211483,
},
["Thundershot"] = {
211484,
211486,
211488,
},
["Critical Malfunction"] = {
211485,
},
["Sigil Mastery"] = {
211489,
},
["Victory Condition Area Aura"] = {
211490,
},
["Thorny Entanglement"] = {
211493,
241750,
},
["Rushing Shear"] = {
211494,
},
["Nightmare Javelin"] = {
211498,
211507,
},
["White Fluffy Cloud Transform"] = {
211500,
},
["Holy Orb Glow"] = {
211502,
},
["Dorothee"] = {
211506,
},
["Solitude"] = {
211508,
211509,
211510,
221837,
},
["Black Rook Rumble - Teleport"] = {
211514,
211576,
218880,
},
["Electrosnack"] = {
211515,
211516,
},
["Troubled Air Victory Reward (Shrine 01)"] = {
211517,
},
["Tinhead"] = {
211519,
},
["Test Mastery"] = {
211521,
},
["The Crone"] = {
211523,
},
["Romulo"] = {
211524,
},
["Julianne"] = {
211525,
},
["Opera House Costume"] = {
211527,
},
["Formula: Word of Versatility"] = {
211528,
},
["Elune's Daydream"] = {
211531,
},
["Arcanist Regalia"] = {
211534,
},
["Felheart Raiment"] = {
211536,
},
["Giantstalker Armor"] = {
211537,
},
["Lawbringer Armor"] = {
211538,
},
["Cenarion Raiment"] = {
211539,
},
["Nightslayer Armor"] = {
211540,
},
["The Earthfury"] = {
211541,
},
["Vestments of Prophecy"] = {
211542,
},
["Tier 1 Costume"] = {
211544,
},
["Dalaran Citizen"] = {
211548,
},
["Reclaiming Morheim"] = {
211549,
211550,
},
["Shock Absorber"] = {
211551,
211552,
},
["Item - Paladin T19 Protection 2P Bonus"] = {
211553,
},
["Item - Paladin T19 Protection 4P Bonus"] = {
211554,
},
["Stabilization Beam"] = {
211555,
292595,
452989,
},
["Item - Priest T19 Discipline 2P Bonus"] = {
211556,
},
["Justice Gaze"] = {
211557,
243573,
},
["Fel Frozen (cosmetic)"] = {
211559,
},
["Item - Priest T19 Discipline 4P Bonus"] = {
211563,
},
["Pump it Up Again"] = {
211568,
211569,
},
["Summon Esara Verrix"] = {
211572,
},
["Esara Verrinde is near"] = {
211573,
},
["Crystal Munch"] = {
211574,
},
["Empower Weapon Visual"] = {
211577,
},
["To Battle!"] = {
211585,
211586,
298583,
1233817,
},
["Borrow Artifact"] = {
211587,
},
["Tomb of Ice"] = {
211589,
},
["Generic - Criteria - Complete"] = {
211590,
},
["Borrow Artifact Effect"] = {
211594,
},
["Borrow Artifact Cancel"] = {
211600,
},
["Completion: Survey Says..."] = {
211602,
},
["Objective Complete: Survey Says..."] = {
211603,
},
["Consumed Holy Glow"] = {
211605,
},
["Boarding"] = {
211607,
250455,
250458,
399780,
1263246,
},
["Leyworm Tunnel"] = {
211611,
},
["Replenishing Roots"] = {
211612,
211619,
},
["Enchanted Firecrackers"] = {
211613,
211814,
211817,
},
["Sequence Conversation"] = {
211621,
},
["Fly to Temple of Storms"] = {
211623,
211624,
211653,
211655,
},
["Summon Warp Rift"] = {
211626,
},
["Nightmare Ignore Movement Force"] = {
211627,
},
["Conversation Force Cast"] = {
211630,
},
["Chaotic Ablution"] = {
211631,
},
["Brand of the Legion"] = {
211632,
250551,
},
["The Infinite Dark"] = {
211634,
},
["Item - Priest T19 Holy 2P Bonus"] = {
211638,
},
["Cast Helpful Spell"] = {
211639,
},
["Item - Priest T19 Holy 4P Bonus"] = {
211640,
},
["Summon Time-Scarred Fiend"] = {
211641,
},
["Summon Quantum Devourer"] = {
211642,
},
["Complete Event"] = {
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
["Item - Priest T19 Shadow 2P Bonus"] = {
211646,
},
["Owlkitten Perimeter (Spawn) Tutorial"] = {
211648,
},
["Purifier's Touch"] = {
211649,
},
["Launch Order Hall Tech Tree"] = {
211650,
},
["Item - Priest T19 Shadow 4P Bonus"] = {
211654,
},
["Carrion Burst"] = {
211656,
242470,
242480,
242489,
242540,
1307700,
},
["Void"] = {
211657,
244624,
286449,
286451,
450007,
453620,
1223198,
1232175,
1241892,
1244253,
1244254,
1244291,
1244296,
1244319,
1245052,
1253220,
},
["Conversation: Eredar Twins"] = {
211660,
},
["Item - Rogue T19 Subtlety 2P Bonus"] = {
211661,
},
["Etched in Blood"] = {
211662,
},
["Item - Rogue T19 Subtlety 4P Bonus"] = {
211663,
},
["Item - Rogue T19 Outlaw 2P Bonus"] = {
211667,
},
["Item - Rogue T19 Outlaw 4P Bonus"] = {
211668,
},
["Swordplay"] = {
211669,
},
["Wyrd Binding"] = {
211670,
211683,
},
["Item - Rogue T19 Assassination 2P Bonus"] = {
211671,
},
["Mutilated Flesh"] = {
211672,
340431,
381672,
394021,
},
["Item - Rogue T19 Assassination 4P Bonus"] = {
211673,
},
["Void Spikes From the Deep"] = {
211674,
211675,
211676,
211677,
},
["Tear in Reality"] = {
211678,
},
["Chains of the Legion"] = {
211684,
211686,
211689,
},
["Focused Trance"] = {
211685,
},
["Reclaiming Weapons..."] = {
211687,
},
["Unstable Arcane Energy"] = {
211691,
211748,
211755,
},
["Bound in Void"] = {
211698,
},
["Boss 1 Trigger"] = {
211700,
},
["Summon Overfiend"] = {
211701,
434587,
457578,
},
["Follower: Duke Hydraxis"] = {
211707,
},
["Follower: Duke Hydraxis - Added"] = {
211708,
},
["Loving Pounce"] = {
211709,
},
["Follower: Stormcaller Mylra - Added"] = {
211711,
},
["Feflame Breath"] = {
211713,
},
["Assign Warlock Spell Bar"] = {
211718,
},
["Thal'kiel's Discord"] = {
211720,
211727,
211729,
},
["Arcane Spark"] = {
211737,
304808,
304809,
304810,
304811,
1270170,
},
["Titanic Ascension"] = {
211739,
},
["Large Camera Shake"] = {
211741,
},
["Skull of the Eredar - Summon"] = {
211743,
},
["Cosmetic Arcane Energy 1"] = {
211746,
236252,
},
["Cosmetic Arcane Energy 2"] = {
211747,
},
["Looking Into the Darkness"] = {
211749,
},
["Felstep"] = {
211752,
211754,
},
["Portal: Argus"] = {
211757,
211758,
},
["Aluneth Default"] = {
211760,
},
["Fel Dissolve In"] = {
211762,
232302,
235664,
237765,
246187,
256583,
1242137,
1245632,
},
["Retrieving the Skull of the Man'ari"] = {
211766,
},
["Echo of Aluneth Spawn"] = {
211768,
},
["Aluneth Controlled"] = {
211770,
211772,
},
["Prophecies of Doom"] = {
211771,
},
["Eye of the Beast"] = {
211774,
211775,
},
["Water Ritual"] = {
211779,
274341,
274343,
287795,
287813,
430686,
},
["Exotic Tome"] = {
211791,
},
["Chaos Blades"] = {
211796,
211797,
214796,
247938,
},
["Miraculous Growth"] = {
211798,
},
["Volatile Fragments"] = {
211801,
214660,
214661,
214662,
214663,
226279,
},
["Naga Chest"] = {
211803,
},
["Eruption and Manifest"] = {
211804,
},
["Summon Creep Area Trigger Periodic, Spawn"] = {
211807,
},
["Mixing Ink"] = {
211808,
},
["Throw Naga Chest"] = {
211809,
},
["Burned to a Crisp"] = {
211812,
227108,
},
["Conversation: Sisters Controlled"] = {
211815,
},
["Launch Tutorial Breadcrumb"] = {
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
["Examining Exotic Book"] = {
211822,
},
["General Trigger 10 to Target"] = {
211825,
},
["Glyph of the Blazing Savior"] = {
211829,
225560,
},
["Blazing Savior"] = {
211830,
},
["Silver Hand"] = {
211838,
211842,
},
["Hellfire Bomb"] = {
211840,
211841,
211843,
211844,
211847,
211849,
211891,
211894,
211895,
211896,
},
["Bloodletting Lunge"] = {
211845,
211846,
},
["The Wrath of Azshara: Tidestone of Golganneth Scale & State Visual"] = {
211850,
},
["Grim Guard"] = {
211861,
211864,
},
["Tomb of Tyr Destroyed"] = {
211862,
211867,
},
["Cosmetic - Falling Rocks"] = {
211871,
},
["Cleansing Detonate"] = {
211878,
213403,
},
["Serpent Breath"] = {
211879,
211886,
},
["Warp Rift Visual"] = {
211880,
},
["Close Warp Rift"] = {
211883,
},
["The Big Hook"] = {
211885,
},
["Ablated"] = {
211887,
},
["Demonology Skull Visual"] = {
211888,
},
["Scrubbing"] = {
211897,
211907,
211948,
271691,
272097,
288850,
},
["Glyph of the Inquisitor's Eye"] = {
211899,
225554,
},
["Inquisitor's Eye"] = {
211900,
},
["Conversation: Use the Bloodstone"] = {
211902,
},
["Summon Thurox"] = {
211908,
},
["Glyph of the Demon Eye"] = {
211910,
},
["Demon Eye"] = {
211911,
},
["Summon Spellrune Trap"] = {
211922,
263087,
},
["Summon Warp Spark"] = {
211923,
},
["Reverse Cast Summon Warp Spark"] = {
211924,
},
["Bonus Kill Credit Credit: Survey Says..."] = {
211925,
},
["Spellrune Trap"] = {
211928,
263089,
},
["Quantum Devourer Visual"] = {
211929,
},
["Quantum Devourer"] = {
211930,
},
["Big Boot"] = {
211931,
},
["Ancient Dream"] = {
211935,
211939,
216512,
216516,
},
["Throw Stuff Primer"] = {
211950,
},
["Item - Shaman T19 Elemental 2P Bonus"] = {
211951,
},
["Aluneth"] = {
211954,
},
["Interrogate"] = {
211955,
217807,
220447,
440301,
1216647,
1216737,
},
["Throw Book"] = {
211958,
233489,
316716,
473512,
},
["Item - Shaman T19 Elemental 4P Bonus"] = {
211963,
},
["Conversation - Sisters"] = {
211966,
},
["Carry Loot"] = {
211968,
},
["PH - Rampage Fury Generation On Hit"] = {
211969,
211971,
},
["Brewers Kit"] = {
211972,
211973,
},
["Unbound Touch"] = {
211976,
211989,
},
["Give Seeds"] = {
211977,
},
["Azuregos Elf Form Prevention Aura"] = {
211978,
},
["Cancel Azuregos Elf Form Prevention Aura"] = {
211979,
},
["Bond"] = {
211982,
211983,
},
["Thundering Bond"] = {
211985,
},
["Item - Shaman T19 Enhancement 2P Bonus"] = {
211987,
},
["Item - Shaman T19 Enhancement 4P Bonus"] = {
211988,
},
["Unbound Essence"] = {
211990,
},
["Item - Shaman T19 Restoration 2P Bonus"] = {
211992,
},
["Item - Shaman T19 Restoration 4P Bonus"] = {
211993,
},
["Throw Blanket"] = {
211995,
},
["Conversation - TH - Stage 4"] = {
211998,
},
["Throw Cake"] = {
211999,
},
["Throw Thunderfury, Blessed Blade of the Windseeker"] = {
212001,
},
["Item - Warlock T19 Affliction 2P Bonus"] = {
212002,
},
["Item - Warlock T19 Affliction 4P Bonus"] = {
212003,
},
["Item - Warlock T19 Demonology 2P Bonus"] = {
212005,
},
["Throw Warglaive of Azzinoth"] = {
212006,
},
["Item - Warlock T19 Demonology 4P Bonus"] = {
212007,
},
["Throw Boot"] = {
212008,
261017,
},
["Titanstrike"] = {
212009,
212010,
212011,
212012,
212013,
},
["Item - Warlock T19 Destruction 4P Bonus"] = {
212017,
},
["Item - Warlock T19 Destruction 2P Bonus"] = {
212018,
},
["Embrace Chaos"] = {
212019,
},
["Charged Blast"] = {
212031,
342204,
370454,
370455,
},
["Daring Strike"] = {
212033,
},
["Cheap Tricks"] = {
212035,
212150,
213995,
},
["Decal Test"] = {
212038,
247241,
247244,
},
["Heal Alliance Teammate"] = {
212041,
},
["Barrel Transform"] = {
212042,
218902,
},
["Heal Horde Teammate"] = {
212043,
},
["Aluneth Drinks"] = {
212044,
212220,
228421,
},
["Healing Vapors"] = {
212047,
212049,
212053,
},
["Ancestral Vision"] = {
212048,
1309117,
},
["Empyrean Door Conversation"] = {
212052,
},
["Fel Bindings"] = {
212054,
214410,
214414,
226459,
236724,
},
["Empyrean Rotunda Conversation"] = {
212055,
},
["Poisoned Blades"] = {
212061,
212064,
389243,
},
["The New Blood - Abandon"] = {
212062,
},
["Ritual Effect"] = {
212066,
},
["Treat Burns"] = {
212067,
212068,
221989,
},
["Temporal Empowerment"] = {
212074,
392659,
},
["Boomer Bomb"] = {
212075,
212122,
},
["Abducted Spirit"] = {
212078,
212120,
},
["Storm Channel w/ Lightning - Cosmetic"] = {
212079,
},
["Enter Building Conversation"] = {
212080,
},
["Thief's Bargain"] = {
212081,
213985,
354825,
354827,
},
["Fel Devastation"] = {
212084,
212105,
212106,
320639,
333105,
333110,
333120,
346502,
346503,
393831,
393834,
1227117,
1227119,
},
["Inspiring Cry"] = {
212089,
},
["Captive Tides"] = {
212091,
212095,
212096,
212097,
212098,
212101,
212201,
},
["Farondis Credit"] = {
212092,
},
["Irisse Credit"] = {
212093,
},
["Garuhod Credit"] = {
212094,
},
["Temporal Charge"] = {
212099,
226845,
},
["Arcane Font Area Aura"] = {
212102,
212221,
212248,
228419,
},
["Temporal Smash"] = {
212109,
212115,
222283,
},
["Formula: Boon of the Scavenger"] = {
212114,
},
["Despawn Out of Combat"] = {
212121,
},
["Unison"] = {
212123,
213804,
213872,
213884,
388477,
388478,
388479,
388480,
},
["World Quest - Achievement Cast"] = {
212128,
},
["March of the Legion"] = {
212132,
228445,
228446,
},
["Formula: Boon of the Favored"] = {
212139,
},
["Item - Warrior T19 Arms 2P Bonus"] = {
212149,
},
["Item - Warrior T19 Arms 4P Bonus"] = {
212156,
},
["Item - Warrior T19 Fury 2P Bonus"] = {
212157,
},
["Item - Warrior T19 Fury 4P Bonus"] = {
212158,
},
["Sarah's Test Ashbringer Impact"] = {
212164,
},
["Tidal Fury"] = {
212165,
212177,
212184,
212185,
212186,
260599,
260691,
265235,
272960,
388532,
},
["Cleansed Ground"] = {
212170,
212639,
212681,
},
["Odr, Shawl of the Ymirjar"] = {
212172,
212173,
337163,
337164,
},
["Update Interactions, Phase Shift, and Zone Auras"] = {
212176,
},
["Neuxs Vault Final Completion"] = {
212180,
},
["Mage Order Return Launch"] = {
212181,
},
["Summon Wisps"] = {
212187,
212188,
212191,
212192,
212194,
},
["Nighteyes Credit Trigger"] = {
212189,
},
["Egyl Spear"] = {
212196,
212969,
},
["Empyrean Door Conversation - Guard"] = {
212202,
},
["Create: Crimson Vial"] = {
212205,
},
["Cosmetic - Greater Holy Channeling"] = {
212206,
},
["Thrashing Claw"] = {
212207,
256619,
256620,
270120,
275085,
288517,
},
["Holy Orb Activation"] = {
212208,
},
["Arcane Font FX - Small"] = {
212209,
},
["Join the Party - Boros"] = {
212212,
},
["Cosmetic - Big Holy Explosion"] = {
212213,
258781,
},
["Seal of Necrofantasia"] = {
212216,
},
["Control is King"] = {
212217,
354406,
354420,
},
["Arcane Font FX - Large"] = {
212222,
},
["Formula: Boon of the Gatherer"] = {
212226,
},
["Felfire Beam"] = {
212228,
},
["Incubating"] = {
212231,
318542,
323618,
},
["Item - Warrior T19 Protection 2P Bonus"] = {
212237,
},
["Summon Dryad"] = {
212242,
212243,
},
["Item - Warrior T19 Protection 4P Bonus"] = {
212244,
},
["Critical Block"] = {
212245,
},
["Brittle Statue"] = {
212246,
},
["The Golden Gaze"] = {
212247,
},
["Evil Butler Transform Callout 03"] = {
212259,
},
["Evil Butler Transform Callout 04"] = {
212260,
},
["Evil Butler Transform Callout 05"] = {
212261,
},
["Maniac Transform Callout 02"] = {
212263,
},
["Maniac Transform Callout 03"] = {
212264,
},
["Maniac Transform Callout 04"] = {
212265,
},
["Maniac Transform Callout 05"] = {
212266,
},
["Rumbler's Momentum"] = {
212270,
},
["Mordoth Void Form"] = {
212271,
},
["Gleaming Weaponry"] = {
212272,
},
["Enduring Watch"] = {
212273,
},
["Qa'pla, Eredun War Order"] = {
212278,
336830,
},
["Create Shipment - Troop - Monk - Niuzao - Ox Adept"] = {
212279,
},
["Cosmetic - Void Lightning 2"] = {
212280,
},
["Build Troop - Student of Niuzao - Ox Adept"] = {
212281,
},
["Cremation"] = {
212282,
212327,
470363,
1289875,
1295269,
1303163,
1306664,
},
["Symbols of Death"] = {
212283,
227151,
247895,
319063,
328077,
},
["Firestone"] = {
212284,
},
["Force Therazane Reaction"] = {
212285,
262703,
},
["Selfish"] = {
212287,
},
["Burning Legion"] = {
212291,
},
["Nether Ward"] = {
212295,
},
["Temporal Volatility"] = {
212297,
212302,
212320,
},
["Flesh Golem"] = {
212298,
},
["Cosmetic - Void Lightning 1"] = {
212300,
},
["POI Intro Conversation"] = {
212301,
},
["Good Butler Transform Callout 02"] = {
212308,
},
["Good Butler Transform Callout 03"] = {
212309,
},
["Good Butler Transform Callout 04"] = {
212310,
},
["Enchanting Dormant Book"] = {
212315,
212360,
},
["Nukitsuke"] = {
212326,
},
["Arcane Gate"] = {
212328,
},
["The Apex Predator's Claw"] = {
212329,
},
["Rotunda Mini Boss Completion Phase"] = {
212330,
},
["Cleaver"] = {
212333,
212335,
},
["Glyph of the Trident"] = {
212339,
225543,
},
["Enchanted Object Aura"] = {
212340,
},
["Trident"] = {
212343,
},
["Glyph of the Hook"] = {
212354,
225541,
},
["Glyph of the Headhunter"] = {
212358,
},
["Headhunter"] = {
212359,
411929,
411930,
},
["Fel Fire Channeling"] = {
212361,
},
["Check for Creep"] = {
212362,
},
["Enchanting Dormant Crate"] = {
212363,
212372,
212374,
},
["Cancel Creep Stack"] = {
212369,
},
["Interrogated"] = {
212370,
},
["Rot and Decay"] = {
212371,
},
["Artifact Respec Visual Effect"] = {
212377,
},
["Let it Go"] = {
212378,
212416,
},
["Protective Bile"] = {
212384,
212385,
},
["Siphon of the Man'ari"] = {
212391,
},
["Enchanting Dormant Pen"] = {
212392,
},
["Create Shipment - Troop - Monk - Xuen - Tiger Adept"] = {
212394,
},
["Build Troop - Student of Xuen - Tiger Adept"] = {
212395,
},
["Formula: Enchanted Pen"] = {
212398,
},
["Hiro the Healer"] = {
212399,
213473,
},
["Hiro Brew"] = {
212400,
212401,
},
["Summon Dryad Visual Missile"] = {
212402,
212409,
212432,
212433,
213025,
},
["Transform Infernal"] = {
212405,
},
["Glyph of Arachnophobia"] = {
212407,
225535,
},
["Arachnophobia"] = {
212408,
1301593,
1301594,
},
["Glyph of Nesingwary's Nemeses"] = {
212410,
225536,
},
["Nesingwary's Nemeses"] = {
212411,
},
["Adam's Clearall Everything"] = {
212413,
},
["Champion of the Runeaxe"] = {
212415,
},
["Nether Rift <NYI>"] = {
212418,
},
["Storm's Reach Cliffwalker Mount"] = {
212421,
},
["Skulker Shot"] = {
212423,
248856,
},
["Rune Axes"] = {
212427,
},
["Shado Strike"] = {
212435,
},
["Butchery"] = {
212436,
1252539,
},
["Summon Monster Elementals"] = {
212450,
},
["Glyph of the Goblin Anti-Grav Flare"] = {
212451,
225539,
},
["Goblin Anti-Grav Flare"] = {
212452,
},
["Call Fel Lord"] = {
212459,
212460,
1217445,
},
["Nightmare Dissolve In"] = {
212461,
},
["Summon Wisps Visual"] = {
212466,
212467,
},
["Flesh Hook"] = {
212470,
212528,
212540,
},
["Call Blood Maggots"] = {
212473,
212475,
212476,
},
["Projected Image"] = {
212474,
1293950,
},
["Watchpost Vicinity"] = {
212479,
212480,
},
["Ravandwyr - Esara - Intro Conversation"] = {
212484,
},
["Formula: Legion Herbalism"] = {
212485,
},
["PH Barrier Applies Atonement"] = {
212486,
},
["Formula: Legion Surveying"] = {
212487,
},
["Formula: Legion Mining"] = {
212488,
},
["Mounted Casting"] = {
212493,
},
["Annihilated"] = {
212494,
215458,
},
["Create Empyrean Fel Rune"] = {
212510,
},
["Shipwrecked Sailors: Launch Alliance Version of Quest"] = {
212516,
},
["Shipwrecked Sailors: Launch Horde Version of Quest"] = {
212517,
},
["Glyph of Cracked Ice"] = {
212524,
225522,
},
["Cracked Ice"] = {
212525,
},
["Glyph of Dry Ice"] = {
212526,
},
["Dry Ice"] = {
212527,
},
["Laserbeam"] = {
212529,
},
["Replicate: Mark of Frost"] = {
212530,
},
["Astoril's Teleporter"] = {
212534,
},
["Wraithtalon's Corruption"] = {
212536,
},
["Create Smuggler Area Trigger"] = {
212538,
},
["Thraxi's Tricksy Treads"] = {
212539,
},
["Sphere of Obliteration"] = {
212542,
},
["Boost 2.0 - Unkillable Target Dummy"] = {
212543,
},
["Ritual of the Berserker"] = {
212544,
277480,
},
["BUG - Hide Damage Absorb UI"] = {
212545,
},
["Wake Up Call"] = {
212546,
213689,
233141,
},
["Fel Emission"] = {
212547,
251972,
},
["Holy Missile"] = {
212548,
},
["Conversation - TH - Stage 5"] = {
212550,
},
["Wraith Walk"] = {
212552,
212654,
218999,
219006,
219014,
223804,
},
["Mark of the Berserker"] = {
212553,
277499,
},
["Ramming Charge"] = {
212554,
212555,
212556,
212557,
},
["Summon Fel Fury"] = {
212558,
},
["Boost 2.0 - Unkillable Target Dummy - Death Effect"] = {
212560,
},
["Cleansed Dissolve Out"] = {
212562,
},
["Nightmare Dissolve Out"] = {
212563,
},
["Inquisitive Stare"] = {
212564,
212565,
214957,
234425,
234426,
234427,
},
["Summon Tormenting Orb"] = {
212567,
212569,
214970,
216934,
216935,
216936,
},
["Stoneblood Embrace"] = {
212572,
},
["Nesingwary's Trapping Treads"] = {
212574,
212575,
},
["Heavy Cask"] = {
212578,
},
["Eye of the Observer"] = {
212580,
},
["Teleport: Malorne's Nightmare"] = {
212581,
},
["Drop Barrel"] = {
212582,
289034,
},
["Ritual Incision"] = {
212583,
},
["Esara Summon Conversation"] = {
212584,
},
["Arena Bounds Level A"] = {
212585,
},
["Stormwing Strike"] = {
212586,
212906,
},
["Arena Bounds Level B"] = {
212588,
},
["Arena Bounds Level C"] = {
212589,
},
["Arena Bounds Level D"] = {
212590,
},
["Arena Bounds Level E"] = {
212591,
},
["Mythic Insanity Level A"] = {
212592,
},
["Mythic Insanity Level B"] = {
212593,
},
["Mythic Insanity Level C"] = {
212594,
},
["Mythic Insanity Level D"] = {
212595,
},
["Drop Barrel (Vintner)"] = {
212596,
},
["Mythic Insanity Level E"] = {
212597,
},
["Carrying Mana Wine"] = {
212598,
},
["Flashwyrm Scene"] = {
212602,
},
["Summon Drakes"] = {
212603,
212604,
},
["Havoc Demon Hunter"] = {
212612,
462066,
1256955,
},
["Vengeance Demon Hunter"] = {
212613,
462067,
1256959,
},
["Enable Wind Skybox"] = {
212614,
},
["Enable Hurricane Skybox"] = {
212615,
},
["Empyrean Fel Frost Beam (Cosmetic)"] = {
212616,
},
["Heave Ho"] = {
212617,
257000,
257001,
257002,
257003,
257039,
257041,
257087,
257089,
257098,
},
["Pleasure through Pain"] = {
212618,
},
["Call Felhunter"] = {
212619,
},
["Dude Tracker"] = {
212622,
212624,
226953,
226954,
},
["Master Summoner"] = {
212628,
1240189,
},
["Cleansing Ground"] = {
212630,
214249,
},
["Spectral Raptor"] = {
212633,
},
["Pebbles"] = {
212634,
228353,
},
["Glyph of Pebbles"] = {
212635,
225552,
},
["Glyph of Flickering"] = {
212636,
225551,
},
["Flickering"] = {
212637,
228355,
237183,
},
["Tracker's Net"] = {
212638,
361127,
},
["Mending Bandage"] = {
212640,
},
["Queen"] = {
212643,
},
["Frostbitten"] = {
212647,
},
["Mark of Frost Explosion"] = {
212648,
},
["Snail Race Participant Achievement Credit"] = {
212657,
},
["Hunting Party"] = {
212658,
},
["Cosmetic - Wyrmtongue Carrying Whelps"] = {
212659,
},
["Dalaran Brilliance"] = {
212660,
292848,
292849,
},
["Bold Strike"] = {
212661,
212671,
212672,
},
["Empyrean Fel Aura (Cosmetic)"] = {
212662,
},
["Baron Scaldius"] = {
212665,
},
["Aura: Guardian Removal"] = {
212666,
213965,
234658,
236227,
},
["Go for the Throat"] = {
212670,
459550,
},
["Feed Theryn"] = {
212674,
},
["Summon Inactive Vessel"] = {
212675,
},
["Zoom!"] = {
212677,
334251,
334253,
},
["Explosive Shot: Detonate!"] = {
212679,
},
["Cosmetic - SitChairMed and Read Scroll Breakable"] = {
212682,
},
["Ancient Allies: Abandon"] = {
212684,
},
["Cinderweb Thread"] = {
212685,
},
["Summon Sylendra Gladesong"] = {
212689,
},
["Summon Mylune"] = {
212693,
219164,
},
["Boombrul's Getup"] = {
212695,
},
["Create Arcwine"] = {
212703,
},
["Create Cask Arcwine"] = {
212705,
},
["Remove Cask"] = {
212706,
},
["Gathering Clouds"] = {
212707,
212708,
212709,
212710,
212711,
212712,
215294,
436201,
},
["Yvelyn's Wrath"] = {
212713,
212714,
215416,
215418,
215419,
215420,
},
["Banner of Power"] = {
212719,
},
["Cleanse Ground"] = {
212724,
295959,
},
["Soulfire Missiles"] = {
212725,
},
["Forces of Nightmare"] = {
212726,
212976,
212978,
},
["Detonate: Mark of Frost"] = {
212734,
212735,
},
["Pool of Frost"] = {
212736,
222138,
},
["Inferno Hawk"] = {
212737,
},
["Dark Charge"] = {
212740,
212741,
212742,
},
["Vault Door Knockback W"] = {
212745,
},
["Free Whelps"] = {
212748,
},
["Zoom"] = {
212749,
320543,
},
["Slay Courier"] = {
212750,
},
["Mending Swell"] = {
212751,
277036,
},
["Ignoble Sacrifice"] = {
212756,
},
["World Quest - Achievement Cast - Force Cast Wrapper"] = {
212759,
212761,
},
["Conversation: Torok Taunt"] = {
212760,
212762,
},
["White Walker"] = {
212764,
212765,
},
["Book Death"] = {
212766,
},
["Storm Drake Eating"] = {
212768,
},
["Teleport to Command Tower"] = {
212769,
},
["Subdue"] = {
212773,
262976,
262977,
341867,
418711,
1250040,
1270556,
},
["Demon Channeling"] = {
212774,
236660,
249060,
},
["Jarl's Command"] = {
212775,
},
["Fill Arcwine Skin"] = {
212779,
},
["Offer Wine"] = {
212781,
},
["Wand Practice"] = {
212782,
},
["Create Full Arcwine Skin"] = {
212783,
},
["Eye Storm"] = {
212784,
212790,
212791,
},
["Uproot"] = {
212786,
212788,
264038,
275720,
276028,
278849,
418030,
1244277,
1244278,
1244316,
1244318,
1244325,
1255205,
1287091,
},
["Boost 2.0 [Warrior|Arms] - Set CD for CS for practice"] = {
212789,
},
["Brand of Argus"] = {
212794,
212795,
213740,
215413,
220109,
},
["Hatespawn Detonation"] = {
212797,
},
["Sea Snare"] = {
212798,
212844,
212851,
},
["Displacement Beacon"] = {
212799,
},
["Between the Pages"] = {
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
["Launch Tutorial Breadcrumb Master"] = {
212807,
},
["PINCHED!"] = {
212808,
},
["Driftwood Kill Credit"] = {
212809,
},
["Pearl Reward"] = {
212810,
},
["Seaweed Funk"] = {
212811,
},
["???"] = {
212812,
459549,
},
["Frost Nova State"] = {
212815,
},
["Embrace the Pain"] = {
212816,
},
["Fiery Demise"] = {
212817,
212818,
389220,
414585,
465094,
465095,
465096,
465268,
465276,
471541,
1307369,
1307371,
1307372,
},
["Will of the Illidari"] = {
212819,
389695,
},
["Devour Souls"] = {
212821,
253504,
},
["Back in Range"] = {
212823,
1290064,
},
["Range Checker - Far"] = {
212824,
228414,
},
["Too Close"] = {
212825,
},
["On Alert"] = {
212826,
},
["Shatter the Souls"] = {
212827,
},
["Valtrois Transition Guardian Aura"] = {
212828,
},
["Defensive Spikes"] = {
212829,
212871,
},
["Tachyon Pulse"] = {
212831,
},
["Crackling Jolt"] = {
212837,
212838,
212841,
},
["Sabotage Portal"] = {
212839,
},
["Decrease Detected Range"] = {
212843,
},
["The Council's Wisdom"] = {
212846,
},
["Casting Ice Magic"] = {
212848,
},
["Clone Grenade"] = {
212849,
},
["Immaculate Critter Battle-Stone"] = {
212856,
},
["Immaculate Elemental Battle-Stone"] = {
212857,
},
["Immaculate Magic Battle-Stone"] = {
212858,
},
["Immaculate Dragonkin Battle-Stone"] = {
212859,
},
["Immaculate Flying Battle-Stone"] = {
212860,
},
["Immaculate Mechanical Battle-Stone"] = {
212861,
},
["Immaculate Beast Battle-Stone"] = {
212862,
},
["Immaculate Aquatic Battle-Stone"] = {
212863,
},
["Immaculate Undead Battle-Stone"] = {
212864,
},
["Felblaze Portal Phase"] = {
212865,
},
["Immaculate Humanoid Battle-Stone"] = {
212866,
},
["Blasting Trumpet"] = {
212868,
},
["Imparting Wisdom"] = {
212869,
212923,
},
["Fiery Red Maimers"] = {
212875,
236757,
},
["7.0 Pet Battles - Pet Supplies"] = {
212883,
},
["Mystic Conversation"] = {
212890,
212891,
212892,
},
["Sight of Zoth"] = {
212893,
},
["Demonic Flames"] = {
212894,
},
["Shimmerfield Effect"] = {
212896,
},
["Helya Conversation"] = {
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
["Felblast Detonation"] = {
212901,
},
["Shimmerfield"] = {
212908,
},
["Book Credit 01"] = {
212912,
},
["Book Credit 02"] = {
212913,
},
["Book Credit 03"] = {
212914,
},
["Static Orb Spawn Cosmetics"] = {
212915,
},
["Odious Outpouring"] = {
212920,
212928,
212930,
212933,
},
["Shimmerfield Stealth"] = {
212922,
},
["Sigil of Anguish"] = {
212926,
212927,
212931,
212932,
212934,
212937,
},
["Gift of Protection"] = {
212929,
},
["Sal'salabim's Strength"] = {
212935,
383697,
},
["Banner of Protection"] = {
212936,
},
["Summon Lorin"] = {
212938,
},
["Summon Sylessa"] = {
212939,
},
["Summon Cyrille"] = {
212941,
},
["Reabsorption"] = {
212942,
382820,
382998,
},
["Brazier of Aquatic Harmony"] = {
212945,
212946,
},
["Beam - Test - Crash"] = {
212947,
},
["Mark for Assassination"] = {
212952,
},
["Gift of Rejuvenation"] = {
212953,
212954,
},
["Summon Assassin Trio"] = {
212955,
},
["Interact Delay"] = {
212958,
},
["Summon Healer Trio"] = {
212959,
},
["Summon Damage Trio"] = {
212960,
},
["Meryl Very Sick Conversation"] = {
212961,
},
["Aquatic Corruption"] = {
212963,
},
["Banner of Rejuvenation"] = {
212964,
},
["Mount up"] = {
212966,
325294,
325861,
},
["Vile Putrescence"] = {
212967,
212973,
456057,
},
["Slaver's Net"] = {
212968,
},
["Decoy Trap"] = {
212970,
213002,
213004,
},
["Lanathel's Lament"] = {
212974,
212975,
},
["Ram Root"] = {
212977,
},
["Blinks Blinks"] = {
212979,
212982,
212983,
},
["Ram Knockback"] = {
212980,
327099,
},
["Hiding in Basket"] = {
212984,
213204,
},
["End Invisibility"] = {
212985,
213206,
},
["Shimmering Feather"] = {
212986,
212992,
212993,
213064,
221913,
221993,
221994,
222004,
},
["Summon Basket"] = {
212990,
},
["Retrieving the Fangs of Ashamane"] = {
212994,
214714,
},
["Ping Basket"] = {
212995,
},
["Conversation - Lanigosa Arrives at Chasm"] = {
212996,
},
["Trap Detonation"] = {
213005,
},
["Eject All Passengers and Despawn"] = {
213007,
},
["Eldragosa's Reluctant Wisdom"] = {
213008,
},
["Conversation - Jotun Defeated"] = {
213009,
},
["Charred Warblades"] = {
213010,
213011,
},
["Dark Calling"] = {
213012,
},
["Varo'then's Restraint"] = {
213014,
213019,
},
["Seed Shield Visual"] = {
213016,
},
["Fueled by Pain"] = {
213017,
},
["Conversation - Lanigosa Begins Fight"] = {
213018,
},
["Kill Credit: Jotun Defeated"] = {
213020,
},
["Conversation - Lanigosa After Fight"] = {
213021,
},
["Web Visual"] = {
213023,
},
["Stop the Bombardment: Demon Ward Defense Missile 02"] = {
213024,
},
["Spider Anim Replacement"] = {
213027,
},
["Secret Passive"] = {
213028,
},
["Secret"] = {
213030,
},
["Clothes Chest: Dalaran Citizens"] = {
213031,
213035,
},
["Clothes Chest: Molten Core"] = {
213032,
213037,
},
["Clothes Chest: Karazhan Opera House"] = {
213033,
213036,
},
["Big Bad Wolf"] = {
213034,
},
["Rappel"] = {
213041,
233523,
},
["Knockback / Knock Up"] = {
213042,
},
["Power Thrusters"] = {
213043,
},
["Steam Clean"] = {
213045,
248782,
},
["Steam Burst"] = {
213046,
248781,
442487,
442488,
},
["Potent Kick"] = {
213047,
},
["Bungee Cord"] = {
213048,
},
["Obsidian Fists"] = {
213051,
},
["Looming Shadows"] = {
213052,
213056,
246940,
246941,
248523,
},
["Fiora's Runic Charge"] = {
213053,
},
["Decoy Trap Detonation"] = {
213054,
},
["Staggering Around"] = {
213055,
},
["Trap Backfire"] = {
213060,
},
["Bungee Cord Cancel"] = {
213065,
},
["Portal: Archmage Vargoth's Retreat"] = {
213075,
},
["Portal: Archmage Vargoth's Retreat (Teleport)"] = {
213076,
},
["Portal Effect: Archmage Vargoth's Retreat"] = {
213077,
},
["Throw Rock Vehicle"] = {
213078,
252129,
372063,
387305,
387736,
440398,
1237850,
},
["Costume 01"] = {
213080,
},
["Costume Assigner"] = {
213081,
213091,
225472,
},
["Test Flamestrike (Sarah)"] = {
213084,
},
["Costume 09"] = {
213089,
},
["Meat!"] = {
213090,
},
["Resurrection Override"] = {
213094,
317433,
},
["Costume 02"] = {
213095,
},
["Costume 03"] = {
213096,
},
["Costume 04"] = {
213097,
},
["Costume 05"] = {
213098,
},
["Costume 06"] = {
213099,
},
["Costume 07"] = {
213100,
},
["Costume 08"] = {
213101,
},
["Costume 10"] = {
213102,
},
["Costume 11"] = {
213103,
},
["Costume 12"] = {
213104,
},
["Costume 13"] = {
213105,
},
["Costume 14"] = {
213106,
},
["Costume 15"] = {
213107,
},
["Costume 16"] = {
213108,
},
["Rock Impact"] = {
213110,
252131,
372067,
387312,
387739,
440400,
},
["Hidden Master's Forbidden Touch"] = {
213112,
213114,
},
["Bloodfang Widow"] = {
213115,
},
["Face Palm"] = {
213116,
227679,
337569,
360726,
389942,
389943,
},
["Hatecoil Cannon Aura"] = {
213117,
},
["Fire Harpoon"] = {
213118,
282887,
1253023,
1256708,
},
["Teleport Into Archmage Vargoth's Retreat"] = {
213119,
},
["Teleport Out of Archmage Vargoth's Retreat"] = {
213120,
},
["Summon Eye"] = {
213122,
},
["Venomous Pool"] = {
213123,
213124,
213781,
213789,
213790,
215489,
215492,
222925,
223065,
224860,
225046,
225519,
},
["Frosty Gaze"] = {
213126,
},
["Black Bullets"] = {
213127,
419843,
419845,
},
["Fillmaff's Staff"] = {
213128,
},
["Bungee Conversation"] = {
213129,
},
["Healthy Appetite"] = {
213133,
},
["Felblaze Infernal"] = {
213134,
},
["Hunk of Foul Smelling Meat"] = {
213135,
},
["Gifted Student"] = {
213136,
227678,
},
["Covered in Meat"] = {
213138,
},
["Taming Dummy Aura 1"] = {
213139,
},
["Taming Dummy Aura 2"] = {
213140,
},
["Taming Dummy Aura 3"] = {
213141,
},
["Taming Dummy Aura 4"] = {
213142,
},
["Squish 'Em"] = {
213144,
},
["Dark Gaze"] = {
213146,
308669,
308670,
308673,
},
["Storm's Reach Worg Mount"] = {
213147,
},
["Pounce Attack"] = {
213151,
},
["Helbrine, Rope of the Mist Marauder"] = {
213154,
},
["Mark of Helbrine"] = {
213156,
},
["Predatory Bloodgazer"] = {
213158,
},
["Even Handed"] = {
213160,
},
["Swift as a Coursing River"] = {
213161,
213177,
1263345,
1263346,
},
["Snowfeather Hunter"] = {
213163,
},
["Brilliant Direbeak"] = {
213164,
},
["Viridian Sharptalon"] = {
213165,
},
["Release Cora"] = {
213169,
},
["Command Bar"] = {
213170,
260534,
344857,
},
["Conversation: Arcane Communion Quest Accept"] = {
213171,
},
["Empathic Link"] = {
213172,
},
["Teleport: Malorne's Shrine"] = {
213176,
},
["Blessing of Malorne"] = {
213178,
},
["Dragonfire Brew"] = {
213183,
227681,
383994,
387621,
},
["Nightmare Sap"] = {
213187,
},
["Curse of the Haunted"] = {
213188,
},
["Taming Dummy Aura 5"] = {
213199,
},
["Freedom of the Herd"] = {
213200,
},
["Spit Lightning"] = {
213201,
213202,
},
["Summon Personal Spy Basket"] = {
213203,
},
["Nightmare Swipe"] = {
213207,
},
["Bash n Smash"] = {
213208,
},
["Steelbound Devourer"] = {
213209,
},
["Summon Nuts"] = {
213211,
},
["Summon Iadreth"] = {
213215,
},
["Gaze of Judgment"] = {
213221,
213222,
213223,
314647,
314650,
314656,
317595,
},
["Nightmare Nova"] = {
213224,
},
["Mark of the Dusk Lilly"] = {
213225,
},
["Empyrean Society Recruit"] = {
213226,
},
["Nightborne Disguise"] = {
213228,
},
["Summon Horux"] = {
213230,
},
["Summon Zorux"] = {
213231,
},
["Rotten Eggs"] = {
213232,
},
["Uninvited Guest"] = {
213233,
213235,
},
["Relic Shield"] = {
213234,
},
["Zone of Truth"] = {
213236,
213237,
},
["See the Relic"] = {
213246,
},
["Ishpip with Master Conversation"] = {
213247,
},
["Transmute: Ore to Cloth"] = {
213248,
213259,
251310,
},
["Transmute: Cloth to Skins"] = {
213249,
213260,
251314,
},
["Transmute: Skins to Ore"] = {
213250,
213261,
},
["Transmute: Ore to Herbs"] = {
213251,
213262,
251309,
},
["Transmute: Cloth to Herbs"] = {
213252,
213263,
},
["Transmute: Skins to Herbs"] = {
213253,
213264,
},
["Transmute: Fish to Gems"] = {
213254,
213266,
251822,
},
["Transmute: Meat to Pants"] = {
213255,
213267,
},
["Transmute: Meat to Pet"] = {
213256,
213268,
251808,
},
["Transmute: Blood of Sargeras"] = {
213257,
213271,
},
["Unstable Riftstone"] = {
213258,
},
["Iadreth Ping - Intro"] = {
213265,
},
["Iadreth Ping - Wave 1 Complete"] = {
213269,
},
["Iadreth Ping - Wave 2 Complete"] = {
213270,
},
["Iadreth Ping - Banter Self"] = {
213272,
},
["Blood Rights"] = {
213273,
},
["Detonate: Searing Brand"] = {
213275,
213276,
},
["Clue Assigner"] = {
213280,
213285,
225474,
},
["Radiating Fel"] = {
213282,
213284,
213287,
213292,
},
["Fighting for Glory!"] = {
213289,
},
["Create Spark"] = {
213293,
219297,
},
["Commander Area Trigger"] = {
213295,
},
["Cancel Commander Ping Aura"] = {
213296,
},
["Cook Meat"] = {
213297,
262246,
},
["Bristling Hackles"] = {
213299,
},
["Chopping"] = {
213301,
219181,
252705,
258657,
289597,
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
["Teleport: Dreamway"] = {
213309,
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
213328,
213390,
},
["Fly to Dreamgrove"] = {
213335,
213336,
},
["Pet Bed"] = {
213337,
299578,
},
["Great Northern Elderhorn"] = {
213339,
},
["Lockdown"] = {
213343,
259711,
296019,
296023,
302004,
355153,
356942,
356943,
},
["Corruption Horror Birth"] = {
213345,
},
["Suramar Demon Reaction Ping - Citizen"] = {
213348,
},
["Flarecore Infernal"] = {
213349,
},
["Frostshard Infernal"] = {
213350,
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
["Akainu's Absolute Justice"] = {
213359,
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
["Vivifying Brew"] = {
213376,
},
["Thundering Shot"] = {
213379,
},
["Fail Ritual"] = {
213383,
},
["Conjure Murky Brew"] = {
213387,
213388,
},
["Scatter Traps"] = {
213396,
213401,
213402,
213406,
213412,
404533,
},
["Soulburn"] = {
213398,
253599,
253600,
253601,
254959,
385899,
387626,
},
["Wandering Soul"] = {
213404,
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
["Poor Unfortunate Soul"] = {
213413,
},
["Food Poisoning"] = {
213416,
217846,
},
["Naralex's Results"] = {
213419,
},
["Tentacle Bash"] = {
213420,
},
["Soul Essence"] = {
213422,
},
["Nesingwary Camp Reaction"] = {
213425,
},
["Sweeping Blast"] = {
213426,
360076,
360161,
360165,
360172,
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
["Wanderer's Special"] = {
213435,
213436,
213437,
213438,
},
["Battle Worm 1 (Rivermane)"] = {
213439,
},
["Battle Worm 3 (Stonedark)"] = {
213440,
},
["Damned Soul"] = {
213441,
},
["Rivermane Totem"] = {
213442,
213444,
},
["Zotstik Jump Down"] = {
213446,
},
["Imp Despawn Timer"] = {
213452,
},
["Felforge Enhancement"] = {
213453,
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
213462,
226740,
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
["Throw Web Gland"] = {
213481,
},
["Create Diamond"] = {
213482,
},
["Web Patch"] = {
213483,
213484,
},
["Create Lockpicks"] = {
213485,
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
["Hastily-Rigged Bomb"] = {
213500,
},
["Arcane Fog"] = {
213504,
},
["Ride Boat"] = {
213507,
258957,
262440,
287703,
287749,
287750,
},
["Defiled Font"] = {
213515,
},
["Resurgence (debug)"] = {
213517,
},
["Lava Nova"] = {
213518,
},
["Immaculate Battle-Stone"] = {
213521,
},
["Cursed Crew"] = {
213522,
213523,
213530,
249930,
249931,
249951,
},
["Warbrave Healed"] = {
213524,
},
["Shatter Crewmen"] = {
213532,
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
213559,
1316351,
1316352,
1316353,
1316354,
1316811,
1318637,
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
["Animate: Arcane Orb"] = {
213564,
},
["Animate: Searing Brand"] = {
213567,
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
336584,
},
["Corruption Barrage"] = {
213585,
213586,
213587,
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
["Holy Ward"] = {
213610,
233473,
234682,
240521,
},
["Convocation of Shadow"] = {
213612,
213637,
213639,
213641,
213643,
213647,
213649,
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
213619,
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
["Entombed in Ice"] = {
213621,
213622,
},
["Twilight Fury"] = {
213627,
301973,
301977,
302006,
302009,
1270250,
},
["Purify Disease"] = {
213634,
440006,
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
["Cleanse Toxins"] = {
213644,
426184,
440013,
},
["Blade of Flames"] = {
213653,
},
["Spiritual Cleansing"] = {
213654,
},
["Arcane Energy Barrier"] = {
213655,
},
["Eye of Dread"] = {
213656,
220242,
446261,
},
["Roar of Terror"] = {
213657,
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
213663,
373027,
373048,
373085,
395306,
},
["Nimble Brew"] = {
213664,
224551,
354540,
},
["Marauding Mists"] = {
213665,
},
["Reveal Self"] = {
213668,
213683,
214677,
},
["Web Ball"] = {
213669,
227228,
},
["Teleport: Alodi's Vault"] = {
213681,
},
["Sunblind"] = {
213682,
},
["Beckoning Brood"] = {
213687,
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
["Careful Swing"] = {
213712,
},
["Lifegiving Waters"] = {
213713,
213714,
213722,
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
["Consume Souls"] = {
213723,
213732,
},
["Song of the Deep"] = {
213728,
264241,
},
["Loose Slag"] = {
213730,
213731,
213733,
213734,
},
["Spiderling Venom"] = {
213741,
213758,
},
["Iron Scale"] = {
213742,
},
["Quaking Sands"] = {
213743,
213748,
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
213763,
213765,
213768,
450142,
450145,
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
["Burning Crash"] = {
213780,
},
["Conjur Elemental"] = {
213783,
},
["Hearty Meal"] = {
213787,
273803,
},
["Create Blue Juggernaut"] = {
213792,
},
["Bubbling Water"] = {
213794,
240480,
},
["Burst of Ice"] = {
213796,
213807,
},
["Kalecgos Frost Burst"] = {
213798,
},
["Create Teal Juggernaut"] = {
213799,
},
["Create Green Juggernaut"] = {
213800,
},
["Create Grey Juggernaut"] = {
213802,
},
["Unstable Elements"] = {
213806,
},
["Burst of Magic"] = {
213808,
213809,
},
["Summon Blue Juggernaut"] = {
213810,
},
["Summon Green Juggernaut"] = {
213812,
},
["Summon Teal Juggernaut"] = {
213813,
},
["Summon Grey Juggernaut"] = {
213814,
},
["Kalecgos Frost Burst Periodic"] = {
213817,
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
["Conjure Flame Sprites"] = {
213825,
213832,
213841,
},
["Splashing Water"] = {
213828,
},
["Carry Bag"] = {
213834,
239803,
},
["Curse of Silk"] = {
213836,
},
["Faint Ritual Circle"] = {
213837,
237784,
},
["Wisp's Grace"] = {
213838,
226314,
},
["Radiant Flames"] = {
213839,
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
["Replicate: Arcane Orb"] = {
213852,
},
["Animate: Mark of Frost"] = {
213853,
},
["Blast of Energy"] = {
213855,
213863,
},
["Icy Enchantment"] = {
213864,
216389,
},
["Fel Lava"] = {
213865,
235263,
243091,
251701,
251702,
},
["Fiery Enchantment"] = {
213867,
},
["Crystal Volley"] = {
213868,
},
["Magic Enchantment"] = {
213869,
},
["Fel Enchantment"] = {
213870,
},
["Kill Credit: Focus Taken"] = {
213880,
},
["Kyrtos Finale Cosmetic Phase"] = {
213881,
},
["Summon Arcane Abomination"] = {
213885,
},
["Increase Output"] = {
213889,
},
["Test Fireball"] = {
213892,
},
["Crystalline Bolt"] = {
213895,
},
["Power Expulsion"] = {
213900,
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
["Essence of the Fallen"] = {
213911,
},
["Summon Wraith/Banshee"] = {
213912,
},
["Rebound"] = {
213915,
},
["Fel Core Hound Harness"] = {
213916,
},
["Memories Apply Interact Shader"] = {
213917,
},
["Blood Offering"] = {
213918,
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
["Flame Web"] = {
213946,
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
["Withering Blight"] = {
213963,
341949,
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
["Gift of the Martyr"] = {
213969,
},
["Beguiling Burst"] = {
213975,
},
["Phantom Assassin"] = {
213986,
216883,
},
["Infuse Essence"] = {
213987,
213991,
213992,
213993,
213994,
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
214007,
},
["Portal Unlock"] = {
214008,
214009,
214010,
214011,
214012,
214013,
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
214034,
214035,
1270169,
},
["Demonic Command"] = {
214038,
},
["Volatile Mana"] = {
214039,
214040,
214041,
214042,
214044,
474512,
1215904,
1223001,
1223002,
},
["Crackling Nether"] = {
214058,
214061,
214072,
214173,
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
["Pest-Be-Gone Bomb"] = {
214066,
214067,
214073,
214078,
},
["Conjure Spellsword"] = {
214068,
214069,
214070,
214071,
214087,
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
["Coded Message"] = {
214079,
218892,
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
["Rect Blizzard Fill"] = {
214088,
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
["Mark of the Nightwell"] = {
214104,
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
["Grog Blaze"] = {
214116,
},
["Throw Grog"] = {
214117,
294902,
294903,
},
["Soaked in Grog"] = {
214118,
},
["Summon Young Drake"] = {
214119,
},
["Translocate Field"] = {
214122,
214123,
},
["The Deceiver's Blood Pact"] = {
214131,
214134,
},
["Millhouse Artifact Vault Conversation 2"] = {
214132,
},
["Carriyng Keg"] = {
214133,
},
["PH - Beacons Get Full Mastery Lightbringer Benefit"] = {
214135,
},
["Nether Anti-Toxin"] = {
214140,
214142,
},
["Vortex Bomb"] = {
214145,
214178,
224158,
224161,
224162,
},
["Pack Musken"] = {
214146,
},
["Spiritual Journey"] = {
214147,
214170,
378106,
378107,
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
["Demonic Strikes"] = {
214177,
214179,
214180,
},
["Slop Burst"] = {
214181,
223865,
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
214197,
214199,
214201,
314536,
314569,
314579,
456295,
456297,
456309,
},
["Rule of Law"] = {
214202,
1249271,
1327766,
1327776,
1327779,
},
["Volatile Corruption"] = {
214204,
214216,
214220,
214227,
214230,
214231,
312595,
},
["Trinity"] = {
214205,
290793,
},
["Ethel Waterwise Idle Loop"] = {
214207,
},
["Initialize - Mythic"] = {
214209,
},
["Initialize - LFR"] = {
214210,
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
["Kazaak's Final Curse"] = {
214225,
214292,
387483,
},
["Arc Blade"] = {
214226,
224511,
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
["Cosmetic Holy Cast"] = {
214252,
},
["Alha'ara Triggers Spirits"] = {
214258,
},
["Call Demon"] = {
214259,
214267,
242645,
242646,
},
["Storm Tempests"] = {
214260,
214265,
214273,
214452,
},
["Expend Soul"] = {
214261,
},
["Storm Jolt"] = {
214262,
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
["Nether Suppression"] = {
214286,
218287,
225243,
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
["Demonic Bindings"] = {
214298,
},
["Crackling Slice"] = {
214301,
224510,
},
["Erupting Shadow"] = {
214302,
214312,
214313,
214315,
214477,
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
["Riding Moose"] = {
214322,
},
["Slip Through Time"] = {
214324,
},
["Exploding Keg"] = {
214326,
325153,
388867,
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
["Wilfred's Sigil of Superior Summoning"] = {
214345,
337020,
},
["Nightmare Essence"] = {
214349,
214350,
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
214473,
214542,
214544,
220419,
220420,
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
["Crystalline Body"] = {
214366,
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
214392,
214401,
},
["Valewalker Guardian Aura"] = {
214393,
},
["Mana Discharge"] = {
214394,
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
214403,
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
["Choking Flames"] = {
214449,
214459,
},
["Entangling Nightmares"] = {
214454,
214460,
214462,
214463,
214505,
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
214479,
220467,
220468,
},
["Radiant Ley Crystal"] = {
214482,
},
["Cord of Maiev, Priestess of the Moon"] = {
214484,
},
["Energize (Longer, DNT)"] = {
214487,
},
["Devour Nightmare"] = {
214488,
214490,
},
["Hindering Anomaly"] = {
214489,
214491,
},
["Nightmare Souls"] = {
214497,
},
["Conversation - Boss Defeated"] = {
214498,
},
["Hellfire and Brimstone"] = {
214500,
214503,
214539,
},
["Kill Credit: Unseen Protection"] = {
214504,
},
["Echoing Stars"] = {
214508,
214519,
226104,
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
214515,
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
["Collapsing Nightmare"] = {
214540,
214543,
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
["Mod Scale 90-110%"] = {
214567,
},
["Despawn Corine"] = {
214568,
},
["Zodyck Family Training Shackles"] = {
214569,
},
["Skjoldr, Sanctuary of Ivagont"] = {
214576,
},
["Sidewinders"] = {
214579,
214581,
214641,
240711,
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
["Dream Essence: Ashenvale"] = {
214587,
214588,
},
["Frigid Armor"] = {
214589,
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
["Dream Essence: Duskwood"] = {
214599,
214601,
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
["Dream Essence: Feralas"] = {
214604,
214605,
},
["Void Empowerment"] = {
214606,
251328,
383900,
403284,
403287,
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
410631,
410654,
411718,
450138,
450150,
1237083,
1238919,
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
["Dream Essence: The Hinterlands"] = {
214610,
214612,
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
423997,
424000,
424258,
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
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
