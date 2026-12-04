local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Netted"] = {
87097,
134111,
278820,
294329,
296135,
397022,
},
["Might of Lordaeron"] = {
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
165407,
167161,
171505,
177484,
200621,
204817,
234405,
240188,
260099,
267543,
267544,
268065,
283894,
283895,
287160,
287221,
287934,
288141,
296001,
310198,
313007,
347845,
382682,
392153,
396550,
407836,
418973,
460120,
1227390,
1239421,
1241663,
1242630,
1256099,
1285146,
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
["Read Warchief's Proclamation"] = {
87140,
},
["Disrupt Ritual: The Drag"] = {
87144,
},
["Disrupt Ritual: Valley of Honor"] = {
87145,
},
["Disrupt Ritual: West Gate"] = {
87146,
},
["Ancient Protectors: Awaken"] = {
87147,
},
["Summon Orgrimmar Grunt"] = {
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
["Long Arm of the Law"] = {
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
["Sin and Punishment"] = {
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
["Alliance Banner"] = {
87214,
133808,
134107,
178686,
178691,
178692,
178693,
1246074,
},
["Lean Left!"] = {
87217,
},
["Return to Blam: Summon Viable Egg"] = {
87218,
},
["Lean Right!"] = {
87219,
},
["Twilight Power"] = {
87220,
},
["Fiery Resolve"] = {
87221,
425653,
},
["Throw Witchalok Blade"] = {
87222,
},
["Summon Wolfoids"] = {
87223,
87224,
},
["Summon Doomskull"] = {
87225,
},
["Overseer Idra'kess: Nespirah Abscess"] = {
87227,
},
["Fiery Barrier"] = {
87229,
87231,
95791,
},
["Beam Clash"] = {
87234,
},
["Generic Quest Invisibility 18"] = {
87237,
},
["Zero Power"] = {
87239,
123476,
},
["Arcane Expulsion"] = {
87249,
385958,
1214081,
1223859,
1227631,
1242071,
1242088,
1249133,
1283395,
},
["Douse Fire"] = {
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
256136,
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
["Olaf's Mighty Shout"] = {
87274,
87283,
},
["Olaf's Shield Wall"] = {
87275,
87282,
},
["Baelog's Valhalla Shot"] = {
87276,
87281,
},
["Baelog's Warcry"] = {
87277,
87280,
87285,
},
["Eric's Charge"] = {
87278,
},
["Eric's Pocket Potion"] = {
87279,
87284,
},
["Stonard Attack - Skybox"] = {
87292,
},
["Marked for Retrieval"] = {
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
["Horn of Ramkahen"] = {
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
["Veil of Shimmering Sand"] = {
87322,
},
["Pyrrhic Focus"] = {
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
["Blow Dart"] = {
87341,
193258,
243575,
248988,
270302,
270510,
272693,
272704,
277409,
1253745,
1262025,
1262367,
},
["Harrison Cast Sound Calf Seat EXIT 02"] = {
87343,
},
["Lil' Deathwing"] = {
87344,
},
["Harrison Calf Seat ROPE Sound"] = {
87345,
},
["Poisonous Mushroom"] = {
87347,
426670,
426683,
426686,
426687,
426690,
426691,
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
["Ethereal Form"] = {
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
["Tomb-Stalker's Strike"] = {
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
["Mech Control Scrambler"] = {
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
["Curse of the Tombs"] = {
87382,
},
["Viking Helmet"] = {
87391,
},
["Sapphire Gaze"] = {
87396,
},
["Star Power"] = {
87397,
202942,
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
["Adventurer's Rush"] = {
87402,
},
["Collapsing Star"] = {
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
1221150,
1221162,
1221167,
1221171,
1223174,
1223183,
1223186,
1223194,
1224785,
1226096,
1226098,
1227308,
1227349,
1227352,
1227429,
1227431,
1227432,
1227434,
1227460,
1227476,
1227702,
1233093,
1233098,
1233103,
1233104,
1233165,
1233175,
1244886,
1271343,
1319061,
1319066,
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
["Shadowflame Blast"] = {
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
["Lumber"] = {
87443,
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
["Grounding Field"] = {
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
["Princess' Ribbon"] = {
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
["A Chill Runs Up Your Spine"] = {
87569,
294293,
},
["Shadow's Orders Periodic Trigger"] = {
87576,
},
["Flame's Orders Periodic Trigger"] = {
87581,
},
["Create Titan Activation Device"] = {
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
["Jurrix's Fiery Blast"] = {
87593,
87612,
},
["Jurrix's Time Warp"] = {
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
["Gargal's Mighty Shout"] = {
87606,
87614,
},
["Gargal's Shield Wall"] = {
87607,
87613,
},
["Amakkar's Kidney Shot"] = {
87608,
},
["Amakkar's Pocket Potion"] = {
87609,
87610,
},
["Titanic Guardian Fireball"] = {
87620,
},
["Squall Line"] = {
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
},
["Activate Guardian"] = {
87623,
},
["Gripping Shadows"] = {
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
["Fortune Cookie"] = {
87628,
88019,
},
["Bloodlust State"] = {
87631,
},
["Concussive Blast"] = {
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
["Broiled Dragon Feast"] = {
87643,
87763,
88011,
},
["Seafood Magnifique Feast"] = {
87644,
87806,
88036,
},
["Feathered Lure"] = {
87646,
88017,
},
["Starfire Espresso"] = {
87648,
88045,
},
["Satisfied"] = {
87649,
1276012,
},
["Ex-KEF: Guardian Aura - Horde"] = {
87651,
},
["Twilight Carapace"] = {
87654,
},
["Twilight Infusion"] = {
87655,
95564,
},
["Decrepit Ruin"] = {
87656,
},
["Burning Adrenaline Rush"] = {
87657,
},
["Near-Fatal Fall"] = {
87658,
},
["Burning Gaze"] = {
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
["Sweeping Attack"] = {
87680,
88102,
88105,
},
["Summon Unconscious Trooper"] = {
87681,
},
["Summon Bomber"] = {
87682,
185760,
186131,
186139,
311398,
319344,
},
["Dragon's Vengeance"] = {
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
["Teleport to Itharius"] = {
87712,
},
["[DND] Summon Mossflayer Abducter"] = {
87714,
87715,
95995,
},
["Storm Totem"] = {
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
1292909,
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
["Shrink the World"] = {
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
["Blazing Eruption"] = {
87753,
87754,
87755,
89547,
244912,
375059,
375061,
},
["Throne of the Tides Discovery"] = {
87758,
},
["Put It On: Summon Darkbreak Guard"] = {
87760,
},
["Cloud Visual"] = {
87769,
},
["Wind Burst"] = {
87770,
88858,
89638,
157352,
171189,
189766,
269914,
270155,
275877,
370138,
371812,
384761,
385170,
392424,
427045,
1243102,
1296700,
},
["Sure Strike"] = {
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
["Search Cloud"] = {
87777,
},
["Desperate Speed"] = {
87780,
},
["Summon Turret"] = {
87781,
351290,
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
["Invisibility Speed"] = {
87833,
},
["Running Wild"] = {
87840,
94098,
223350,
262421,
},
["Wild Leap"] = {
87844,
87846,
140080,
140081,
140082,
278976,
278988,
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
["Fists of Flame"] = {
87859,
87874,
87896,
87897,
},
["Fists of Frost"] = {
87861,
87899,
87900,
87901,
},
["Death State Visual"] = {
87862,
},
["Eat the Egg"] = {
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
["Gale Wind"] = {
87870,
422997,
422998,
422999,
423001,
1291181,
1292812,
1292813,
1292814,
},
["Generic Quest Invisibility 21"] = {
87871,
},
["Generic Quest Invisibility 22"] = {
87872,
},
["Violent Gale Storm"] = {
87875,
87880,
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
["Molten Burst"] = {
87898,
382565,
390908,
408478,
408483,
},
["Volcanic Wrath"] = {
87903,
87910,
},
["Stormling"] = {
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
["Goblin Barbecue Feast"] = {
87915,
87916,
},
["Petrify Skin"] = {
87917,
},
["Tremors"] = {
87920,
87931,
87932,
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
["Air Nova"] = {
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
["Rocket Ride to Badlands"] = {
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
["Feeding the Brood"] = {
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
["Creeper Egg"] = {
87978,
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
["Fire LPAC"] = {
87996,
},
["Baked Rockfish"] = {
88003,
},
["Basilisk Liverdog"] = {
88004,
},
["Beer-Basted Crocolisk"] = {
88005,
},
["Blackened Surprise"] = {
88006,
},
["Arcane Fire"] = {
88007,
},
["Silversnap Swim Tonic"] = {
88008,
88026,
88416,
},
["Broiled Mountain Trout"] = {
88012,
},
["Chocolate Cookie"] = {
88013,
},
["Crocolisk Au Gratin"] = {
88014,
},
["Darkbrew Lager"] = {
88015,
},
["Delicious Sagefish Tail"] = {
88016,
},
["Fish Fry"] = {
88018,
},
["Grilled Dragon"] = {
88020,
},
["Hearty Seafood Soup"] = {
88021,
},
["Highland Spirits"] = {
88022,
},
["Shroud of Gold"] = {
88023,
},
["Lavascale Fillet"] = {
88024,
},
["Lavascale Minestrone"] = {
88025,
},
["Storm Shield"] = {
88027,
93059,
93060,
136748,
166335,
166336,
372491,
372494,
411742,
411743,
411744,
438597,
438598,
1280292,
1280293,
},
["Lightly Fried Lurker"] = {
88028,
},
["Lurker Lunch"] = {
88030,
},
["Mushroom Sauce Mudfish"] = {
88031,
},
["Pickled Guppy"] = {
88033,
},
["Blackbelly Sushi"] = {
88034,
},
["Salted Eye"] = {
88035,
},
["Seasoned Crab"] = {
88037,
},
["Stolen Silversnap Ice"] = {
88038,
},
["Severed Sagefish Head"] = {
88039,
},
["Amethyst Residue"] = {
88041,
88049,
},
["Skewered Eel"] = {
88042,
},
["South Island Iced Tea"] = {
88044,
},
["Tender Baked Turtle"] = {
88046,
},
["Whitecrest Gumbo"] = {
88047,
},
["Static Detonation"] = {
88048,
},
["Static Absorption"] = {
88050,
},
["Attack Me Ping"] = {
88051,
},
["Attack Me Aura"] = {
88052,
116459,
},
["Illustrious Grand Master Cook"] = {
88054,
},
["Rising Winds"] = {
88057,
88058,
195263,
},
["Mantaur"] = {
88059,
88062,
88069,
88070,
},
["Gale Strike"] = {
88060,
88061,
444957,
},
["Empower Elemental"] = {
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
["Whipping Winds"] = {
88081,
},
["Summon Possessed Mullan Gryphon"] = {
88083,
},
["Arcane Frost Beam"] = {
88093,
},
["Bombs Away"] = {
88094,
102209,
102210,
102211,
153802,
153805,
155913,
155917,
287277,
287281,
472627,
472628,
472629,
1231792,
},
["Carrying Timbermaw Cub"] = {
88095,
},
["Miss Me Aura"] = {
88103,
},
["Miss Me Ping"] = {
88104,
},
["Twilight Lightning Bolt"] = {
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
["Whirling Blades"] = {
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
["Twilight Essence"] = {
88146,
89284,
89288,
},
["Forgotten Hills Summons"] = {
88149,
},
["Spider Bite"] = {
88151,
97370,
154447,
},
["Summon Lunk"] = {
88152,
88166,
88212,
88291,
88292,
88450,
96601,
},
["Tummy Venom"] = {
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
["Frost Blossom"] = {
88169,
88177,
},
["Cloudburst"] = {
88170,
100714,
100751,
100756,
100758,
100759,
138856,
385558,
},
["Faction Override -> Horde"] = {
88172,
},
["Faction Override -> Alliance"] = {
88174,
},
["Asphyxiate"] = {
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
["Stasis Strike"] = {
88178,
},
["Teleport from Cutscene"] = {
88179,
89484,
93065,
},
["Stone Gryphon"] = {
88180,
},
["Silver Neck Torc"] = {
88181,
},
["Lethargic Poison"] = {
88182,
88184,
273124,
440162,
},
["Vapor Form"] = {
88186,
},
["Static Flux"] = {
88189,
88207,
88211,
},
["Static Flux Detonation"] = {
88190,
88208,
},
["Brutal Strikes"] = {
88192,
276710,
302209,
302211,
453788,
453790,
453792,
},
["Icy Buffet"] = {
88194,
},
["Captured"] = {
88200,
239823,
269824,
273341,
283602,
299731,
300960,
316734,
340104,
356130,
387561,
398902,
405602,
445773,
473831,
1260230,
1260243,
},
["Healing Well"] = {
88201,
411910,
411911,
},
["Arcane Infused Fists"] = {
88204,
},
["Plant Cover"] = {
88205,
},
["Plant Cover Periodic"] = {
88206,
},
["Uniform"] = {
88210,
},
["Static Flux Reversecast"] = {
88216,
},
["Burning Twilight"] = {
88218,
88219,
},
["Summon Image of Archduke Calcinder"] = {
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
["Crimson Flames"] = {
88226,
88231,
88232,
88233,
},
["Refurbished Trooper Uniform"] = {
88236,
},
["Carrying the Eye of Twilight"] = {
88237,
},
["Ping Slacker"] = {
88240,
},
["Call the Wind"] = {
88244,
88276,
88772,
},
["Boss Landing Ping"] = {
88245,
},
["Boss Landing Rider Ping"] = {
88246,
},
["Coming of the Windterror"] = {
88247,
},
["Windterror"] = {
88248,
},
["Force Cast Ping Slacker"] = {
88249,
},
["Chest Bomb"] = {
88250,
88352,
},
["Cho'gall Glares"] = {
88252,
},
["Swipe Honey"] = {
88254,
},
["Night Dragon Deftness"] = {
88257,
},
["Summon Possessed Firebeard Gryphon"] = {
88258,
},
["Create Twilight Tripetricine"] = {
88259,
},
["Zandalari Voodoo Doll"] = {
88262,
},
["Summon Bomb"] = {
88265,
302488,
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
["Upwind of Altairus"] = {
88282,
},
["Cosmetic - Chains (Base -> Right Hand, Thinner)"] = {
88283,
},
["Cosmetic - Chains (Base -> Left Hand, Thinner)"] = {
88284,
},
["Downwind of Altairus"] = {
88286,
413319,
},
["Oaf Grab Targetting"] = {
88289,
},
["Acid Rain"] = {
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
["Oaf Smash"] = {
88300,
},
["Gauntlent Started Event 02"] = {
88302,
},
["Summon Warlock Guide"] = {
88303,
},
["Guild Chest"] = {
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
["Twisting Winds"] = {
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
["Holding Loot"] = {
88320,
117990,
},
["Back In The Game"] = {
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
["Enchanted Imp Sack"] = {
88330,
88354,
},
["Volcanic Stone Drake"] = {
88331,
},
["Make Gar'gol Ogres Friendly"] = {
88334,
},
["Drake of the East Wind"] = {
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
["Teleport: Tol Barad"] = {
88342,
88344,
89597,
89598,
218595,
},
["Loot"] = {
88343,
151222,
173847,
178479,
190347,
205910,
213302,
255610,
256162,
256164,
316606,
316611,
344794,
362269,
362657,
363759,
366755,
366775,
390903,
390905,
390906,
390991,
425085,
443866,
459628,
467471,
467472,
467473,
467474,
467475,
467476,
467477,
467478,
467479,
1261772,
},
["Portal: Tol Barad"] = {
88345,
88346,
121860,
121861,
333312,
},
["Summon Priest Guide"] = {
88347,
},
["Off-line"] = {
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
["Hauling Timber"] = {
88361,
},
["Master Ping Ve'vah 02"] = {
88364,
},
["Ping Ve'vah 02"] = {
88365,
},
["Fel Barrier"] = {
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
["Demonic Repulsion"] = {
88367,
},
["Duel Aura Check"] = {
88368,
192124,
},
["Hold Thrown"] = {
88373,
236750,
},
["Attack Thrown"] = {
88374,
448514,
},
["Lethality Analyzer"] = {
88375,
},
["Gob Squad Master Summon"] = {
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
["Fill Furnace Flask"] = {
88418,
},
["Log Smash"] = {
88421,
220955,
},
["Nature's Cure"] = {
88423,
173406,
311698,
426186,
},
["Bees! BEES!"] = {
88425,
},
["Splash Bees"] = {
88426,
},
["Summon Nespirah Fluid"] = {
88429,
},
["Immune Response"] = {
88431,
},
["Magnetized Scrap Collector"] = {
88434,
},
["Shifted"] = {
88438,
},
["Summon Bound Groundshaker"] = {
88439,
},
["Scraps"] = {
88440,
88441,
88442,
240064,
},
["Scrap Master Summon"] = {
88443,
},
["Demonic Rebirth"] = {
88448,
88461,
},
["Baiting"] = {
88449,
123799,
355131,
355181,
},
["Lunk's Infectious Dance"] = {
88451,
88586,
},
["I-Scream Cryocannon"] = {
88452,
},
["Freezing the Pipes: I-Scream Cryocannon Backpack"] = {
88454,
},
["Location Marker (Green)"] = {
88455,
95474,
},
["Summon Guild Cauldron - Horde"] = {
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
["Phase Leash"] = {
88465,
},
["Imp Explosion"] = {
88468,
},
["Summon Phaseleashed Imp"] = {
88471,
},
["Quest Giver"] = {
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
["Reaper Strike"] = {
88490,
91723,
},
["Dragonmaw Straggler Attack Ping"] = {
88494,
},
["Harvest"] = {
88495,
88497,
88501,
275196,
275197,
278063,
328994,
332866,
364319,
426537,
474631,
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
["Ready to Harvest"] = {
88508,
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
["Harvest Sweep"] = {
88521,
},
["Safety Restrictions Off-line"] = {
88522,
},
["Summon Ramkahen Traitor 03"] = {
88523,
},
["Liquid Flame"] = {
88524,
},
["Forcecast Summon Lost City Intro Betrayal Camera"] = {
88525,
},
["Free the Prideling"] = {
88527,
},
["Twilight Sermon Screen Effect"] = {
88528,
},
["Free the Pridelings: Summon Highperch Prideling"] = {
88532,
},
["Yetimus Jump"] = {
88533,
},
["Yetimus Smash"] = {
88535,
},
["Heavy Hands"] = {
88537,
352766,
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
["Consecrated Tripetricine"] = {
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
["Unlocking Twilight Caravan Chest"] = {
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
358793,
358795,
},
["Lost City - Transform Channel"] = {
88561,
},
["Summon Johnny Awesome"] = {
88562,
96611,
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
["Repulsive Kick"] = {
88605,
},
["Mounting a Guardian"] = {
88606,
},
["Belch"] = {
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
},
["Floating Death"] = {
88613,
},
["Plague Explosion"] = {
88614,
287732,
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
["Holy Word: Chastise"] = {
88625,
200196,
200200,
247587,
290110,
},
["Baron's Cannon - Safe Fall"] = {
88632,
},
["Summon Baron's Cannon Bunny (Ship to Shore)"] = {
88633,
},
["Statue"] = {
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
["Burn Hay"] = {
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
["Anti-Air Homing Missile"] = {
88650,
},
["Dragonmaw Gate Invis Switch/Credit"] = {
88652,
},
["Summon Turret SCRIPT"] = {
88659,
88892,
},
["Zamael's Prayer"] = {
88663,
},
["Ruumbo's Silly Dance"] = {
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
["Slash of Tichondrius"] = {
88697,
},
["Machine Gun Impact"] = {
88698,
93479,
},
["Drink Red Bottle"] = {
88699,
},
["Drink Blue Bottle"] = {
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
["Herbouflage"] = {
88715,
88728,
},
["Herbalism Transform Extra Effect"] = {
88717,
},
["Phosphorescent Stone Drake"] = {
88718,
},
["Slime State"] = {
88729,
},
["Patch Action Record Switch"] = {
88730,
},
["Thirst for Blood"] = {
88736,
88737,
104753,
104754,
220533,
1295741,
1295743,
},
["Break Them Out: Summon Twilight Jailer"] = {
88738,
},
["Drake of the West Wind"] = {
88741,
},
["Drake of the North Wind"] = {
88742,
},
["Drake of the South Wind"] = {
88744,
},
["Vitreous Stone Drake"] = {
88746,
},
["Wild Mushroom"] = {
88747,
88751,
324846,
361724,
392996,
},
["Brown Riding Camel"] = {
88748,
},
["Tan Riding Camel"] = {
88749,
},
["Grey Riding Camel"] = {
88750,
},
["Fog"] = {
88755,
88768,
88783,
165644,
179354,
180699,
261776,
284088,
316246,
336237,
1230358,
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
["I Shot Web"] = {
88760,
},
["Torth's Flame Breath"] = {
88761,
},
["Hungry Mine Creeper"] = {
88762,
},
["Specimen Collected"] = {
88769,
},
["Winna Slime Room State"] = {
88770,
},
["Twilight Immolate"] = {
88771,
95390,
},
["Winna's Slime Drips"] = {
88774,
},
["Teleport to The Vortex Pinnacle"] = {
88775,
88776,
},
["Lieutenant: Rifle Ready"] = {
88777,
},
["Lieutenant: Rifle Unready"] = {
88778,
},
["Demon Chain"] = {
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
["Swift Treatment"] = {
88788,
88789,
},
["In Chains"] = {
88791,
88795,
94956,
265458,
285764,
},
["Captured Hillsbrad Human"] = {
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
["Bulwark Disguise"] = {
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
["Assassination"] = {
88812,
201345,
223582,
226392,
436867,
436870,
436923,
436934,
436963,
436971,
440650,
442573,
},
["Hallowed Ground"] = {
88814,
152951,
154171,
154526,
155646,
171496,
174184,
174212,
178266,
196429,
216861,
216868,
236198,
},
["Trigger Action"] = {
88815,
88816,
},
["Sound Bar"] = {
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
["Go For the Throat"] = {
88836,
104750,
},
["The Elder Crone: Invisibility & Anim Kit"] = {
88837,
},
["Go For the Throat Targeting"] = {
88838,
104751,
},
["Cauterizing Strike"] = {
88844,
},
["Storm Charge"] = {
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
["Systems Failure"] = {
88853,
},
["Lightning Slurp"] = {
88856,
},
["The Elder Crone: Controller Disabled"] = {
88857,
},
["Pincer Pierce"] = {
88859,
336315,
},
["Reroute Power"] = {
88861,
},
["Viper's Call"] = {
88862,
88864,
},
["Relentless Storm"] = {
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
["Anesthetics"] = {
88867,
},
["Illustrious Grand Master Fishing"] = {
88869,
},
["Summon Siege Tank"] = {
88870,
},
["Summon Siege Tank Turret"] = {
88871,
},
["Feud"] = {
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
["Call Scorpion"] = {
88879,
},
["The Elder Crone: Chain - Left"] = {
88880,
},
["The Elder Crone: Chain - Right"] = {
88881,
},
["Draining Venom"] = {
88882,
},
["Pact of Darkness"] = {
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
["Dense Embersilk Bandage"] = {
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
["Fetish of Hir'eek"] = {
88907,
},
["Lizard Foot Charm"] = {
88908,
},
["Wooden Whistle"] = {
88909,
},
["Belt Buckle with Anvilmar Crest"] = {
88910,
},
["Crude Twilight Disguise"] = {
88911,
},
["Portal to Wildheart Point"] = {
88912,
},
["Summon Portal to Wildheart Point"] = {
88913,
},
["Wyrmhunter Hooks"] = {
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
["Elemental Nullifier"] = {
88928,
},
["Black Trilobite"] = {
88929,
},
["Beautiful Preserved Fern"] = {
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
["Consuming Darkness"] = {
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
["Fel Firestorm"] = {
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
["Spirit Realm"] = {
88981,
188023,
235621,
239003,
1266238,
},
["Light of Souls Target Spell"] = {
88982,
},
["Purifying Light"] = {
88983,
103565,
103578,
183962,
},
["Summon Buunu"] = {
88984,
},
["Summon Loading Room Guide"] = {
88988,
},
["Set Quest Invis 11"] = {
88989,
},
["Dark Phoenix"] = {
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
["Mother's Flame"] = {
89008,
},
["Highborne Pyxis"] = {
89009,
},
["Inlaid Ivory Comb"] = {
89012,
},
["Scandalous Silk Nightgown"] = {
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
["Dark Phoenix Hatchling"] = {
89039,
},
["Alexstrasza's Tear"] = {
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
["Blessing of the Burning Wild"] = {
89049,
89050,
},
["Summon Guild Cauldron - Alliance"] = {
89051,
},
["Tol Barad Searchlight"] = {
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
["Baradin Healing Potion"] = {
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
["Baradin Mana Potion"] = {
89083,
},
["Volcano"] = {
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
["Shovel"] = {
89089,
244389,
266066,
277868,
316688,
316712,
},
["Volcanic Destruction"] = {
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
["Assassination Explosion"] = {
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
["Back to Base"] = {
89128,
288238,
},
["Journeyman Archaeology"] = {
89129,
},
["Solar Fire"] = {
89131,
89133,
90919,
1258217,
1258218,
1258219,
1258220,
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
["Demonic Rebirth: Cooldown"] = {
89140,
},
["Player Eject Self"] = {
89141,
},
["Head Asplode"] = {
89142,
},
["Generic Camera Channel"] = {
89143,
},
["Summon Sludge Fields Camera"] = {
89144,
},
["Guild Bank 7th Slot"] = {
89145,
},
["Guild Bank 8th Slot"] = {
89146,
},
["Teleport to Sludge Fields Lab"] = {
89148,
},
["Sludge Field Camera"] = {
89149,
},
["Sindweller Blindfold"] = {
89151,
89152,
},
["No One Here Gets Out Alive Credit"] = {
89154,
},
["Aegis of Energy"] = {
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
["Footbomb Uniform"] = {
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
["Mighty Earthquake"] = {
89181,
},
["Giant Wave"] = {
89182,
},
["Stealing"] = {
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
276683,
436179,
},
["Electric Charge"] = {
89202,
288511,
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
["Rallying Winds"] = {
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
["Bodily Purge"] = {
89226,
},
["All that Rises: Hallazeal's Anim Kit"] = {
89227,
},
["Blood of Iso'rath"] = {
89228,
},
["Summon Fireborn Destroyer"] = {
89242,
89245,
},
["Ripsnarl's Fog Aura"] = {
89247,
},
["Iso'rath Acid"] = {
89248,
},
["Cookie's Cauldron"] = {
89250,
},
["Cookie's Cauldron Spawn Visual"] = {
89251,
},
["Cauldron Fire"] = {
89252,
89262,
},
["Blackrock Orc Disguise"] = {
89253,
89254,
},
["Firegut Ogre Disguise"] = {
89255,
89256,
},
["Goblin Mercenary Disguise"] = {
89257,
89258,
},
["Smolderthorn Troll Disguise"] = {
89259,
89260,
},
["Blackrock Disguise"] = {
89261,
},
["Throw Food"] = {
89263,
89264,
89266,
89269,
89736,
89737,
89738,
89739,
90555,
90556,
90557,
90559,
90560,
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
90602,
90603,
90604,
90605,
90606,
90680,
90682,
90683,
90684,
121725,
121726,
121727,
121728,
121729,
263595,
330968,
348575,
386061,
420253,
420274,
},
["Satiated"] = {
89267,
99359,
176850,
263537,
263556,
326809,
390872,
427010,
427437,
1235079,
1239149,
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
["Recruit Laborer"] = {
89278,
},
["Stalk Prey"] = {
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
["Show Eartag"] = {
89297,
},
["Salhet"] = {
89298,
},
["Twilight Spit"] = {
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
["Orb of the Stars"] = {
89314,
},
["Camera to Beam Beam"] = {
89316,
},
["Uldum - Siphon Stars"] = {
89317,
},
["Imprisoned!"] = {
89318,
404192,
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
["Vine Grip"] = {
89332,
89333,
89334,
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
["Who's that?"] = {
89339,
},
["Demon Repellent Ray"] = {
89348,
},
["Well-Honed"] = {
89352,
},
["Battle-Ready"] = {
89353,
210418,
},
["Arcane Amplifier"] = {
89354,
140024,
140034,
140036,
140055,
140057,
140058,
},
["Perfectly Tuned"] = {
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
["Training"] = {
89361,
136941,
140667,
140700,
140702,
258859,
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
["Scroll of Intellect IX"] = {
89368,
},
["Scroll of Strength IX"] = {
89369,
},
["Scroll of Agility IX"] = {
89370,
},
["Scroll of Versatility IX"] = {
89371,
},
["Scroll of Stamina IX"] = {
89372,
},
["Scroll of Protection IX"] = {
89373,
},
["Restore Vellum"] = {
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
280297,
},
["Lost City Intro Betrayal"] = {
89400,
},
["Fill Vial"] = {
89402,
401102,
401110,
401242,
401243,
401313,
401314,
401440,
401441,
427351,
427628,
427630,
427631,
427632,
427633,
},
["Pour Moonwell Water"] = {
89406,
},
["Teleport to Twilight Highlands"] = {
89412,
294068,
300131,
302182,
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
["Wrack"] = {
89421,
89435,
249126,
249128,
292880,
358497,
358504,
1283029,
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
["Mallet!"] = {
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
["Razor-Sharp Scorpid Barb"] = {
89447,
},
["SMASH!"] = {
89450,
175011,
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
["Rustberg Seagull"] = {
89472,
},
["Thrall Post Death Ping"] = {
89473,
},
["Cosmetic - Freeze at Stand 0.0 sec Anim Kit"] = {
89476,
1284961,
},
["Horn of the Callers"] = {
89477,
},
["Guild Battle Standard"] = {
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
["Devastating Earthblow"] = {
89497,
},
["Overheated"] = {
89502,
154950,
156103,
156106,
156859,
156888,
410683,
421455,
421515,
425372,
425382,
429280,
430677,
},
["Devastating Lightning Strike"] = {
89507,
},
["Xaravan's Transformation"] = {
89515,
},
["Salhet's Charge"] = {
89516,
},
["Devoured By Flame"] = {
89519,
},
["Goblin Mini Hotrod"] = {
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
["Sea Cyclone"] = {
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
["Summon Bahrum Flavor"] = {
89537,
},
["Ella Ping 000, Master"] = {
89540,
},
["Ella Ping 000"] = {
89541,
},
["Molten Barrier"] = {
89542,
372074,
382791,
382795,
383660,
397383,
409242,
409243,
},
["Rich Soil"] = {
89545,
},
["Vine Drink"] = {
89546,
},
["Curse of the Runecaster"] = {
89551,
},
["Seedling Grows to Sapling"] = {
89552,
},
["Runic Cleave"] = {
89554,
},
["Shadowlance"] = {
89555,
89556,
},
["Shoulder-Mounted Drake-Dropper"] = {
89557,
},
["Blackrock Cudgel of Discipline"] = {
89562,
},
["Lightning Clouds"] = {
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
["Leaping Face Rip"] = {
89566,
},
["Disciplined"] = {
89568,
},
["Charged Shot"] = {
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
["Fireburst"] = {
89580,
368983,
422960,
424615,
},
["Summon Salhet's Lion Controller"] = {
89585,
},
["Bathed in Light"] = {
89590,
122858,
},
["Unmask Effect"] = {
89594,
},
["Tol Barad Bandage"] = {
89595,
},
["Unmask"] = {
89596,
},
["Fierce Roar"] = {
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
149464,
154565,
154566,
154646,
154647,
154655,
154656,
154667,
154668,
154674,
161664,
168774,
338587,
338588,
350610,
356862,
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
172647,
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
["Summon Rainbow"] = {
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
["Call of Water"] = {
89629,
},
["Big Daddy"] = {
89637,
95707,
},
["Periodic Flame Aura"] = {
89643,
},
["Flame Strafe"] = {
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
["Ogrish Motivation"] = {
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
["Candle Blast"] = {
89663,
},
["Fel Portal"] = {
89664,
200599,
},
["Forcecast Summon Salhet Lion Camera"] = {
89665,
},
["Armadillo Pup"] = {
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
["Cloak Clasp with Antlers"] = {
89696,
},
["Wind Tunnel"] = {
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
["Jade Asp with Ruby Eyes"] = {
89701,
},
["Anti-Magic Zone (Cosmetic, Green, Giant)"] = {
89703,
},
["Lit Candle"] = {
89706,
363426,
1280853,
1281709,
},
["Worgen Ambush"] = {
89707,
89708,
201478,
201479,
201480,
201481,
201482,
201483,
201484,
},
["Salhet's Miss Aura"] = {
89709,
},
["Feathered Gold Earring"] = {
89711,
},
["Leaping Rake"] = {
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
["Moltenfist's Jeweled Goblet"] = {
89717,
},
["Expert Archaeology"] = {
89723,
},
["Artisan Archaeology"] = {
89724,
},
["Master Archaeology"] = {
89725,
},
["Grand Master Archaeology"] = {
89726,
},
["Illustrious Grand Master Archaeology"] = {
89727,
},
["Delicious Aura"] = {
89730,
},
["Nauseated"] = {
89732,
},
["Rotten Aura"] = {
89734,
89735,
},
["Throw Food Targeting - Rotten Corn"] = {
89740,
},
["Wizardry"] = {
89744,
},
["Mysticism"] = {
89745,
},
["Felstorm"] = {
89751,
89753,
183701,
183703,
183704,
183879,
184006,
184279,
184280,
200949,
211917,
211919,
211921,
211933,
385111,
1262250,
1262252,
1264106,
1264110,
},
["Collect Specimen"] = {
89752,
},
["Iso'roth Maw Credit"] = {
89754,
},
["Teleport to Ruins of Constellas"] = {
89755,
},
["Depleted"] = {
89756,
233626,
287863,
289019,
324378,
324448,
325953,
353259,
366855,
366856,
408324,
1288858,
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
["Worgsaw"] = {
89776,
},
["Burn Twilight Book"] = {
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
["Tol Barad Victory"] = {
89789,
89791,
94665,
94763,
99337,
99338,
},
["I'm an Oil Balloon"] = {
89790,
},
["Tol Barad Defeat"] = {
89793,
},
["Tol Barad Tower Defended"] = {
89794,
},
["Tol Barad Tower Damaged"] = {
89795,
},
["Tol Barad Tower Destroyed"] = {
89796,
},
["Master Adventurer Award"] = {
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
["Flame Arrows"] = {
89803,
92715,
92721,
146763,
146764,
146765,
147438,
147552,
},
["Meteor Shard"] = {
89804,
245729,
265353,
},
["Explosive Arrows"] = {
89805,
89816,
},
["Ping Ramkahen Archers - Shoot"] = {
89806,
},
["I'm an Oil Gusher!"] = {
89807,
},
["Singe Magic"] = {
89808,
119905,
132411,
137178,
212620,
212623,
1276623,
},
["Megaflare"] = {
89809,
},
["Cancel Thrall Quest Ready Aura"] = {
89810,
},
["Extreme Prowling"] = {
89812,
},
["Romo's Death Grip Effect"] = {
89819,
},
["Romo's Death Grip Jump Charge"] = {
89820,
},
["Helcular's Rod"] = {
89821,
},
["Grab Oil Balloon"] = {
89822,
},
["Summon Earthen Ring Gryphon Exit"] = {
89823,
},
["Helcular's Ire"] = {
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
["Oil Shredder"] = {
89828,
},
["Oiled Up"] = {
89829,
},
["Slap Panicking Worker"] = {
89830,
},
["Flame Geyser"] = {
89833,
177320,
},
["Cosmetic - Flame Patch 1.0 (WhileDead)"] = {
89834,
},
["Baradin's Wardens Commendation"] = {
89835,
},
["Hellscream's Reach Commendation"] = {
89836,
},
["Power Drain"] = {
89840,
241009,
309607,
317740,
362205,
1214022,
1215376,
1215382,
1215541,
},
["Power Gain"] = {
89841,
89898,
297121,
298031,
305475,
309606,
310179,
319016,
319311,
353701,
386219,
},
["Drink Tray"] = {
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
["Eerie Smolderthorn Idol"] = {
89890,
},
["Cinnabar Bijou"] = {
89891,
},
["Coin from Eldre'Thalas"] = {
89893,
},
["Shattered Glaive"] = {
89894,
},
["Twisted Ammonite Shell"] = {
89895,
},
["Green Dragon Ring"] = {
89896,
},
["Power Gain Periodic"] = {
89897,
},
["Judgments of the Just"] = {
89899,
},
["Grolvitar Hides"] = {
89903,
},
["Viper Strike"] = {
89904,
},
["Judgments of the Bold"] = {
89906,
198798,
},
["Elemental Gate State"] = {
89907,
},
["Goblin Cocktail"] = {
89908,
},
["Item - Priest T11 Healer 2P Bonus"] = {
89910,
},
["Item - Priest T11 Healer 4P Bonus"] = {
89911,
},
["Chakra Flow"] = {
89912,
},
["Indulgence of the Penitent"] = {
89913,
},
["Breath of Cenarius"] = {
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
["Thwomp"] = {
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
["Munch"] = {
89924,
142445,
142446,
372502,
392007,
1270771,
},
["Item - Hunter T11 4P Bonus"] = {
89925,
96411,
},
["Rumbling Rockling"] = {
89929,
},
["Swirling Stormling"] = {
89930,
},
["Whirling Waveling"] = {
89931,
},
["Rupture Line"] = {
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
["Ward of the Worldbreaker"] = {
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
["Clear Glyph"] = {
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
["Summon Baleflame"] = {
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
["Unleash Essence"] = {
90028,
},
["Ogre - Owie Tummy Cosmetic"] = {
90043,
},
["Indomitable"] = {
90044,
90045,
108007,
108008,
109785,
109786,
126533,
202095,
316643,
431863,
},
["Storm Vortex"] = {
90046,
371423,
371459,
},
["Renegade Strength"] = {
90047,
91009,
},
["Torpedo Barrage"] = {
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
["Call of the Red Dragonflight"] = {
90079,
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
["Summon Soul Engine"] = {
90086,
},
["Soul Engine"] = {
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
["Axe to the Head"] = {
90098,
},
["Watch"] = {
90099,
322716,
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
["Absorb Essence"] = {
90107,
1240637,
1241238,
1262529,
1262530,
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
["Capture Wisp"] = {
90112,
90114,
90156,
240125,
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
["Shroud of the Makers"] = {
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
127457,
143853,
409706,
409846,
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
["Bloom"] = {
90159,
176160,
236129,
236133,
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
["Strength of the Panther"] = {
90166,
},
["Mauler Mash"] = {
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
["Master Riding"] = {
90265,
90266,
},
["Flight Master's License"] = {
90267,
90269,
},
["Rustberg Gull"] = {
90268,
90270,
},
["Send General Trigger 3"] = {
90276,
90277,
150191,
},
["Blessing of Fire"] = {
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
["Free Fireguard"] = {
90292,
},
["Item - Warrior T11 DPS 2P Bonus"] = {
90293,
},
["Rage of the Ages"] = {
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
["Radiant"] = {
90311,
414307,
414308,
414309,
1226805,
1226806,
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
["Destroy Weapon"] = {
90332,
},
["Magmatic Fault"] = {
90333,
90334,
90335,
},
["Grinch Sled"] = {
90336,
},
["Harden Carapace"] = {
90339,
438706,
},
["Put Them to Rest - Completion Event"] = {
90340,
},
["Delete Plans"] = {
90343,
},
["Lunar Crystal"] = {
90344,
},
["Share Health"] = {
90345,
90346,
94676,
101502,
101503,
103057,
103058,
104821,
109547,
109548,
193241,
193242,
216895,
216896,
216897,
216898,
244098,
244103,
244711,
257743,
},
["Play"] = {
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
275785,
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
["Lava River"] = {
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
["Falling Rock"] = {
90378,
415963,
},
["Quest Complete 28400"] = {
90379,
},
["Falling Dust B"] = {
90380,
},
["Scouring Blast"] = {
90381,
},
["Bad Datas Initialize"] = {
90383,
},
["Ragezone"] = {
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
243129,
255549,
256524,
259353,
274496,
430554,
},
["Lunar Heart"] = {
90393,
},
["Seaswell"] = {
90398,
101687,
},
["Master Summon Tho'kesh"] = {
90400,
},
["Summon Tho'kesh"] = {
90402,
},
["Shut Down"] = {
90405,
291076,
330428,
330429,
330433,
},
["Activate Pools"] = {
90409,
},
["Notched Sword of Tunadil the Redeemer"] = {
90410,
},
["Bodacious Door Knocker"] = {
90411,
},
["Boot Heel with Scrollwork"] = {
90412,
},
["Golden Chamber Pot"] = {
90413,
},
["Winged Helm of Corehammer"] = {
90415,
},
["Eject Passenger All"] = {
90416,
},
["Poison Grain Supplies"] = {
90417,
},
["Volcanic Skybox"] = {
90418,
},
["Ironstar's Petrified Shield"] = {
90419,
},
["Skull-Shaped Planter"] = {
90420,
},
["Bracelet of Jade and Coins"] = {
90421,
},
["Colossal Cleave"] = {
90422,
},
["Gahz'rilla Figurine"] = {
90423,
},
["Glubtok Transition Invisibility"] = {
90424,
},
["Carried by Cromush"] = {
90427,
},
["Atal'ai Scepter"] = {
90429,
},
["Devilsaur Tooth"] = {
90432,
},
["Insect in Amber"] = {
90433,
},
["Lunar Strike"] = {
90434,
90435,
90437,
90439,
237632,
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
262337,
356686,
387535,
},
["Kaldorei Amphora"] = {
90451,
},
["Ancient Shark Jaws"] = {
90452,
},
["Hairpin of Silver and Malachite"] = {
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
["Delicate Music Box"] = {
90458,
},
["Item - Death Knight T11 DPS 4P Bonus"] = {
90459,
},
["Item - Rogue T11 2P Bonus"] = {
90460,
},
["Highborne Soul Mirror"] = {
90464,
},
["Deadly Scheme"] = {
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
["Druid and Priest Statue Set"] = {
90493,
},
["Item - Shaman T11 Restoration 2P Bonus"] = {
90494,
},
["Surging Tides"] = {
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
["Dented Shield of Horuz Killcrow"] = {
90504,
},
["Item - Shaman T11 Elemental 4P Bonus"] = {
90505,
},
["Scorched Staff of Shadow Priest Anund"] = {
90506,
},
["Death Eater"] = {
90507,
},
["Burning Steppes Guardian Aura (H)"] = {
90508,
},
["Scepter of Charlga Razorflank"] = {
90509,
},
["Mithril Chain of Angerforge"] = {
90518,
},
["Skull Staff of Shadowforge"] = {
90519,
},
["Clockwork Gnome"] = {
90521,
90523,
},
["Water Shell"] = {
90522,
103686,
103688,
103744,
124428,
124653,
},
["Oafguard"] = {
90546,
},
["Chalice of the Mountain Kings"] = {
90553,
},
["Tooth with Gold Filling"] = {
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
["Drakkari Sacrificial Knife"] = {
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
["Zin'rokh, Destroyer of Worlds"] = {
90608,
},
["String of Small Pink Pearls"] = {
90609,
},
["Chest of Tiny Glass Animals"] = {
90610,
},
["Cracked Crystal Vial"] = {
90611,
},
["Scepter of Xavius"] = {
90612,
},
["Kaldorei Wind Chimes"] = {
90614,
},
["Fourth and Goal: Character Earthquake"] = {
90615,
},
["Queen Azshara's Dressing Gown"] = {
90616,
},
["Feathered Raptor Arm"] = {
90617,
},
["Vicious Ancient Fish"] = {
90618,
},
["Enormous Gyreworm State"] = {
90620,
},
["Golden King"] = {
90621,
},
["Tiny Bronze Scorpion"] = {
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
["Fox Kit"] = {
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
["Too Close Knockback"] = {
90658,
},
["Heavy Blow"] = {
90662,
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
["Aquatic Shield"] = {
90677,
},
["Duskingdawn's Blessing"] = {
90679,
90685,
},
["Throw Food Targeting - Murloc"] = {
90681,
},
["Fawnplode"] = {
90686,
},
["Baradin's Wardens Battle Standard"] = {
90687,
90718,
},
["Hellscream's Reach Battle Standard"] = {
90688,
90725,
},
["Janet's Heal"] = {
90694,
},
["Janet's Renew"] = {
90696,
},
["Launch Arcane Sphere"] = {
90701,
},
["Janet's Smite"] = {
90702,
},
["Arcane Repulsion"] = {
90709,
392075,
},
["Summon Tarren Mill Camera"] = {
90713,
},
["Tarren Mill Camera"] = {
90714,
},
["Maul of Stone Guard Mur'og"] = {
90720,
},
["Gray Candle Stub"] = {
90728,
},
["Rusted Steak Knife"] = {
90730,
},
["Scepter of Nekros Skullcrusher"] = {
90732,
},
["Vortex Blackout"] = {
90733,
},
["Fierce Wolf Figurine"] = {
90734,
},
["Field of Restoration"] = {
90736,
},
["Vortex Teleport"] = {
90740,
},
["Fire Patch"] = {
90743,
90751,
90752,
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
["Cancel Vortex Water Splash"] = {
90748,
},
["Lava Patch"] = {
90754,
447917,
},
["Cleanse Corruption"] = {
90757,
267768,
1295157,
},
["Burning Blades"] = {
90759,
185839,
185840,
185841,
201077,
224603,
240280,
241970,
241972,
406163,
452408,
453177,
1245654,
},
["Ride Confiscated Artillery"] = {
90763,
},
["Digestive Juice"] = {
90765,
},
["Hovering Anim State"] = {
90766,
},
["Digestive Corrosion"] = {
90782,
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
["Flaming Shield"] = {
90819,
90830,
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
["Fiendish Whip"] = {
90831,
},
["Tile of Glazed Clay"] = {
90832,
},
["Skull Drinking Cup"] = {
90833,
},
["Mindfletcher"] = {
90842,
},
["Headdress of the First Shaman"] = {
90843,
172459,
},
["Prismatic"] = {
90847,
243775,
252905,
},
["Item - Proc Spell Power"] = {
90848,
90897,
90990,
90993,
91048,
},
["Anklet with Golden Bells"] = {
90853,
},
["Visionary"] = {
90854,
},
["Item - Stacking Spell Power"] = {
90855,
},
["Carved Harp of Exotic Wood"] = {
90860,
},
["Strange Silver Paperweight"] = {
90861,
},
["Scepter of the Nathrezim"] = {
90864,
},
["Call of the Banshee"] = {
90871,
90976,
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
["Witching Hour"] = {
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
["Witching Hourglass"] = {
90888,
},
["Fury of the Earthen"] = {
90889,
},
["Item - Proc Crit Rating"] = {
90892,
92054,
92127,
92353,
144202,
},
["Kiss of Death"] = {
90895,
105582,
151384,
241798,
336133,
345267,
1303585,
},
["Tendrils of Darkness"] = {
90896,
90898,
90899,
},
["Gaze of the Banshee"] = {
90903,
},
["Steaming"] = {
90911,
406124,
},
["Quest Credit: Hargoth"] = {
90922,
},
["Quest Credit: Jalara"] = {
90926,
},
["World-Queller"] = {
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
["Dead Winds"] = {
90953,
90985,
90986,
},
["Baroque Sword Scabbard"] = {
90968,
},
["Cancel Invisibility Detection"] = {
90969,
},
["Spirit Absorb"] = {
90971,
},
["Fine Crystal Candelabra"] = {
90974,
},
["Dignified Portrait"] = {
90975,
},
["Summon Spiritspeaker"] = {
90977,
},
["Arrival of the Naaru"] = {
90983,
91752,
},
["The Last Relic of Argus"] = {
90984,
},
["Plated Elekk Goad"] = {
90987,
},
["Intricate Treasure Chest Key"] = {
90988,
},
["Hymn of Power"] = {
90989,
90992,
},
["Crescendo of Suffering"] = {
90996,
91002,
91003,
},
["Nifflevar Bearded Axe"] = {
90997,
},
["Song of Sorrow"] = {
90998,
},
["Dire Magic"] = {
91007,
92318,
},
["Scramseax"] = {
91008,
},
["Item - Proc Spell Power On Dmg"] = {
91011,
92319,
},
["Flint Striker"] = {
91012,
},
["Timeroot"] = {
91013,
},
["Fanged Cloak Pin"] = {
91014,
},
["Soul Power"] = {
91019,
195147,
1315556,
},
["Find Weakness"] = {
91021,
91023,
107988,
109742,
109744,
165515,
316219,
316220,
1264521,
},
["Combat Check Aura"] = {
91022,
},
["Revelation"] = {
91024,
92320,
},
["Item - Proc Mastery"] = {
91025,
92322,
177085,
177098,
},
["Heart's Revelation"] = {
91027,
92325,
},
["Heart's Judgment"] = {
91041,
92328,
},
["Battle Magic"] = {
91047,
},
["Designate Target"] = {
91055,
166573,
166947,
},
["Summon Twilight Hatchling"] = {
91058,
},
["Bloody Explosion - Hands"] = {
91061,
},
["Slashing Claws"] = {
91064,
454922,
},
["Summon Mau'ari"] = {
91073,
},
["Vengeful Wisp"] = {
91075,
91076,
},
["Frantic Leap"] = {
91077,
200618,
263142,
263143,
357828,
},
["Stomach Acid"] = {
91078,
213242,
},
["Item - Proc Wandering DoT"] = {
91080,
},
["Juju Frenzy"] = {
91082,
},
["Thorned Necklace"] = {
91084,
},
["Place Goblin Pocket-Nuke"] = {
91085,
},
["Proto-Drake Skeleton"] = {
91089,
},
["Update Phase Shift (Current Target)"] = {
91098,
},
["Rotting Bile"] = {
91099,
167533,
167534,
167535,
},
["Churning Stomach Acid"] = {
91100,
},
["Flamethrower Stream"] = {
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
["Tektonic Boom"] = {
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
["Imprint of a Kraken Tentacle"] = {
91132,
},
["Spidery Sundial"] = {
91133,
},
["Leviathan"] = {
91135,
179830,
},
["Leviathan's Wisdom"] = {
91136,
429221,
},
["Item - Proc Versatility On Crit"] = {
91137,
},
["Cleansing Tears"] = {
91138,
91139,
91140,
},
["Anthem"] = {
91141,
},
["Flowing Anthem"] = {
91143,
},
["Rainsong"] = {
91144,
},
["Infantryman Suicide"] = {
91146,
},
["Blessing of Isiset"] = {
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
["Expansive Soul"] = {
91155,
},
["Self Stun Forever - Cower Emote"] = {
91166,
},
["Scepter of Nezar'Azret"] = {
91170,
},
["Teleport to Yeti Cave"] = {
91178,
},
["Blaze of the Heavens"] = {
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
["Grounded Soul"] = {
91184,
92332,
},
["Infested Ruby Ring"] = {
91188,
},
["Yeti Knockdown"] = {
91190,
},
["Gruesome Heart Box"] = {
91191,
},
["Pattern of Light"] = {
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
["Six-Clawed Cornice"] = {
91197,
},
["Veteran's Wisdom"] = {
91198,
},
["Yeti Cave - Teleport Timer Aura"] = {
91204,
},
["Ewer of Jormungar Blood"] = {
91209,
},
["Vizier's Scrawled Streamer"] = {
91211,
},
["Blessing of the Old God"] = {
91214,
},
["Puzzle Box of Yogg-Saron"] = {
91215,
},
["Silver Kris of Korl"] = {
91219,
},
["Warmaul of Burningeye"] = {
91221,
},
["Shaken"] = {
91222,
128055,
},
["Spiked Gauntlets of Anvilrage"] = {
91223,
},
["Word of Empress Zoe"] = {
91224,
},
["Scepter of Bronzebeard"] = {
91225,
},
["The Innkeeper's Daughter"] = {
91226,
94719,
94727,
255210,
},
["Staff of Sorcerer-Thane Thaurissan"] = {
91227,
},
["Nasty Kickback"] = {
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
["Detonate Traps"] = {
91263,
},
["Summon Earthen Ring Gryphon"] = {
91271,
},
["Transition Restricted Enable Flying Mounts"] = {
91276,
},
["Burning Soul"] = {
91277,
144689,
144690,
204754,
216040,
216041,
274289,
280012,
352325,
352572,
},
["Firegut Chili"] = {
91278,
91279,
},
["Escorting a Wildhammer Courier"] = {
91281,
91282,
},
["Wintergrasp - Active Enable Flying Mounts"] = {
91285,
},
["Ramkahen Badge of Valor"] = {
91290,
},
["Egg Shell"] = {
91296,
91308,
},
["Summon Whelps"] = {
91297,
93679,
296120,
},
["Cosmetic - Sit (Lower/Upper Body - High/Low Priority) (Anim Kit)"] = {
91298,
},
["Summon Fire Blossom"] = {
91301,
},
["Summon Frost Blossom"] = {
91302,
},
["Conversion"] = {
91303,
119975,
119980,
294956,
295029,
},
["Mystic Egg"] = {
91305,
91306,
91310,
91311,
},
["Mocking Shadows"] = {
91307,
},
["Uneasy Feeling"] = {
91315,
},
["Worshipping"] = {
91317,
},
["Entering Battleground"] = {
91318,
309649,
},
["Inner Eye"] = {
91320,
92329,
},
["Item - Proc Stacking Versatility"] = {
91321,
92330,
},
["Blind Spot"] = {
91322,
92331,
},
["Shadowy Touch"] = {
91324,
},
["Shadow Vortex"] = {
91325,
119927,
119928,
150146,
218419,
218426,
},
["Twisted Devotion"] = {
91331,
},
["Summon Drek'thar/Crew"] = {
91332,
},
["Heavy Lifting"] = {
91336,
410257,
},
["Dietary Enhancement"] = {
91338,
},
["Item - Proc Stacking Strength"] = {
91339,
91811,
138758,
},
["Tidehunter's Blessing"] = {
91340,
},
["Tiny Shale Spider"] = {
91343,
},
["Battle!"] = {
91344,
},
["Favored"] = {
91345,
},
["Polarization"] = {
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
["Fatality"] = {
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
["Stop"] = {
91362,
248417,
248457,
322712,
404746,
459315,
1233982,
},
["Heartened"] = {
91363,
91364,
91365,
},
["Item - Proc Strength On Crit"] = {
91366,
91369,
},
["Summon Phaoris"] = {
91367,
91630,
},
["Eye of Doom"] = {
91368,
91370,
},
["Summon Nadun"] = {
91372,
},
["Wheel"] = {
91373,
},
["Battle Prowess"] = {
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
["SI:7 Operative Transform"] = {
91395,
91396,
},
["Water!"] = {
91399,
442366,
},
["Offer Water"] = {
91400,
256172,
},
["Cloak"] = {
91410,
165848,
165849,
246748,
246753,
},
["Decapitation"] = {
91414,
},
["Ping Vehicle"] = {
91417,
104508,
105131,
115050,
183118,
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
["Dark Touch"] = {
91522,
},
["Teleport Harrison"] = {
91534,
91570,
},
["Fire From the Sky Initialize"] = {
91549,
},
["Keys to the Hot Rod"] = {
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
["Fetid Cloud"] = {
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
["Shredder Round"] = {
91571,
130162,
130629,
133704,
282537,
282538,
1253131,
1253132,
},
["Helix Chest Bomb Emote"] = {
91572,
},
["Destroyer Round"] = {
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
["Refuel"] = {
91595,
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
["Course Map"] = {
91605,
},
["Summon Stormpike Apocalypse"] = {
91608,
},
["Stormpike Apocalypse Camera"] = {
91609,
},
["Zakahn's Serpents"] = {
91614,
},
["Altered Beast"] = {
91615,
},
["Global Thermonuclear War"] = {
91617,
},
["Arcane Barrage (Impact)"] = {
91618,
1265053,
},
["The Lightning and the Thunder"] = {
91619,
},
["Force Cast Fail Quest"] = {
91621,
},
["Enhance Magic"] = {
91624,
},
["Fade to Black - DGK"] = {
91627,
101901,
},
["Summon High Council Event Camera"] = {
91628,
},
["Stormpike Apocalypse"] = {
91632,
91648,
},
["Earthsurge"] = {
91633,
409456,
409584,
410712,
410715,
410719,
414452,
455590,
457566,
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
["Plant Sunflower"] = {
91646,
},
["Totem Overcharge"] = {
91647,
},
["Plant Spitter"] = {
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
152433,
180725,
185663,
188629,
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
["Ride Skyshredder Landing Bunny"] = {
91666,
},
["Lilith's Demonstration"] = {
91667,
},
["Unstable Strength"] = {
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
["Pustulant Spit"] = {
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
["Create Botanist's Vehicle"] = {
91683,
},
["Trapped Upside Down"] = {
91684,
},
["Flintlocke Cannon Flying Effect"] = {
91685,
},
["Gain Solar Power"] = {
91687,
94068,
},
["Create Sun Power"] = {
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
["Guide Freezing Goblin"] = {
91698,
},
["Plant Rocknut"] = {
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
["Plant Strangler Vine"] = {
91710,
},
["Flintlocke Cannon Trigger 2"] = {
91725,
},
["Reaper Charge"] = {
91726,
},
["Pressurized Strike"] = {
91727,
},
["Forcecast Cannon Prep"] = {
91729,
},
["Obsidian Alloy"] = {
91731,
},
["On Fire!"] = {
91737,
124521,
171065,
405677,
1295869,
1323054,
},
["Explosive Suicide"] = {
91738,
234741,
243257,
258148,
1217195,
},
["Create Zombie"] = {
91739,
},
["Create Goal Stalker"] = {
91740,
},
["Fountain of Knowledge"] = {
91743,
},
["Soul Shadow"] = {
91744,
},
["Coffer of Promise Completion Event"] = {
91746,
91882,
},
["Wind Chime"] = {
91749,
},
["Sun Juice Cheat"] = {
91750,
},
["Sight of the First Shaman"] = {
91751,
},
["Last Relic"] = {
91753,
},
["Receive the Blessing of the Old God"] = {
91754,
},
["Whisper"] = {
91756,
170992,
170993,
180980,
180981,
216716,
216717,
426970,
426971,
},
["Tyrande's Favorite Doll"] = {
91757,
},
["Signal Flare Camo"] = {
91758,
105945,
},
["Skyshredder Explosion"] = {
91759,
},
["Endure the Transformation"] = {
91760,
},
["Bones of Transformation"] = {
91761,
},
["Carcanet of the Hundred Magi"] = {
91762,
},
["Accept Spells"] = {
91763,
313494,
},
["See Invis 11"] = {
91764,
},
["See Invis 12"] = {
91765,
},
["Silver Scroll Case"] = {
91766,
},
["See Invis 13"] = {
91767,
},
["Umbra Crescent"] = {
91769,
},
["Signal Flare 01"] = {
91770,
},
["Wisp Form"] = {
91771,
144297,
241849,
241980,
242111,
242112,
267275,
267448,
},
["Wisp Amulet"] = {
91773,
},
["Signal Flare 01 Kill Credit"] = {
91774,
},
["Castle of Sand"] = {
91775,
},
["Tirisfal Guardian Aura"] = {
91777,
},
["Sweeping Claws"] = {
91778,
1278150,
},
["Cat Statue with Emerald Eyes"] = {
91779,
},
["Soapstone Scarab Necklace"] = {
91780,
},
["Signal Flare 02"] = {
91781,
},
["Tiny Oasis Mosaic"] = {
91782,
},
["Signal Flare 03"] = {
91783,
},
["Signal Flare 02 Kill Credit"] = {
91784,
},
["Engraved Scimitar Hilt"] = {
91785,
},
["Strangle Target"] = {
91786,
},
["Place Flintlocke's Explosives"] = {
91787,
},
["Canopic Jar"] = {
91790,
},
["Sketch of a Desert Palace"] = {
91792,
},
["Pipe of Franclorn Forgewright"] = {
91793,
},
["Signal Flare 03 Kill Credit"] = {
91794,
},
["Skyshredder Cosmetic Explosion"] = {
91795,
},
["Monstrous Blow"] = {
91797,
},
["Shambling Rush"] = {
91802,
91807,
264951,
264952,
264956,
319266,
},
["Abandon Spell"] = {
91808,
254127,
262803,
279105,
},
["Slayer"] = {
91810,
},
["Impetuous"] = {
91813,
100803,
},
["Molten Shield"] = {
91815,
91819,
1217811,
1217813,
},
["Rageheart"] = {
91816,
92345,
},
["Three if by Air Completion Event"] = {
91818,
},
["Race Against Death"] = {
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
["Thrill of Victory"] = {
91828,
296757,
1240173,
},
["Fixate Targeting"] = {
91831,
97487,
165008,
},
["Raw Fury"] = {
91832,
},
["Item - Proc Stacking Activator (5)"] = {
91833,
},
["Create Ghoul"] = {
91834,
},
["Forged Fury"] = {
91836,
},
["Putrid Bulwark"] = {
91837,
},
["Summon Molten Slag"] = {
91839,
91841,
91842,
91843,
1217804,
1217805,
1217806,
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
["Grip of Death"] = {
91849,
155100,
158732,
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
["Scythe of Disruption"] = {
91856,
},
["Overcharged Power Generator"] = {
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
["Arcane Blowback"] = {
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
["Death Do Us Part"] = {
91969,
},
["Summon Ramkahen Legionnaires"] = {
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
["Place Ticker's Explosives"] = {
91976,
},
["Wedding Crash"] = {
91977,
},
["Wedding Jitters"] = {
91979,
},
["Ticker Explosion"] = {
91980,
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
["Juju Instinct"] = {
91991,
},
["Juju Mending"] = {
91992,
},
["Envoker's Shield"] = {
92001,
},
["Flaky"] = {
92002,
},
["Swirling Vapor"] = {
92007,
},
["Condensing Vapor"] = {
92008,
},
["Freezing Vapor"] = {
92011,
},
["Condensation"] = {
92013,
92017,
92021,
171060,
1300642,
},
["Condense"] = {
92014,
92016,
92018,
92020,
92029,
92031,
},
["Remove Condense Aura"] = {
92015,
92019,
92030,
},
["Encasing Shadows"] = {
92023,
},
["Vanishing Powder"] = {
92026,
},
["Cancel Trap Aura"] = {
92028,
},
["Instakill Other"] = {
92032,
126810,
147153,
223636,
1287274,
},
["Generic Quest Invisibility 7 (Vehicle)"] = {
92034,
},
["Vapor Animus"] = {
92038,
},
["Fixate OnHit Passive"] = {
92039,
92040,
92041,
},
["Power of Focus"] = {
92045,
},
["Quest Invisibility Detection 11"] = {
92046,
102613,
105098,
105674,
},
["Shadow Conductor"] = {
92051,
92053,
},
["Herald of Doom"] = {
92052,
92087,
144201,
},
["Gear Detected!"] = {
92055,
},
["Summon Cenarius Event Camera"] = {
92064,
},
["Final Key"] = {
92069,
92091,
92093,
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
226990,
},
["Nimble"] = {
92071,
116710,
},
["Gravity Core"] = {
92075,
92076,
},
["Firing Squad Completion Event"] = {
92082,
},
["Plague Gas"] = {
92084,
262252,
279769,
279776,
},
["Grace"] = {
92085,
92089,
92090,
},
["Item - Proc Stacking Agility"] = {
92086,
92105,
138757,
},
["Grace of the Herald"] = {
92088,
},
["Lifebinder Foci - Off"] = {
92092,
},
["Eye of Vengeance"] = {
92094,
92096,
},
["Item - Proc Agility On Crit"] = {
92095,
92097,
},
["Speed of Thought"] = {
92098,
92099,
},
["Noxious Concoction"] = {
92100,
},
["River of Death"] = {
92104,
},
["Heedless Carnage"] = {
92108,
},
["Lifebinder Foci - Red"] = {
92109,
},
["Nefarious Conductor Linked"] = {
92110,
},
["Nightmare Elixir"] = {
92113,
},
["Item - Proc Increased Attack Power"] = {
92114,
},
["Lifebinder Foci - Twilight"] = {
92115,
},
["Ignition"] = {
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
256927,
256931,
256932,
256963,
256970,
256973,
256976,
256978,
257013,
257076,
428598,
428600,
428601,
1254336,
1254338,
1254756,
1270918,
},
["Vanessa's Blackout Aura"] = {
92120,
},
["Enigma"] = {
92123,
219247,
219335,
1224854,
},
["Nefarious Plot"] = {
92124,
92349,
},
["Twisted"] = {
92126,
92351,
300310,
},
["Summon Ysera"] = {
92130,
99881,
189243,
189792,
189795,
189994,
},
["Circle of Life Preparation"] = {
92132,
},
["Summon Jarod"] = {
92133,
184520,
187210,
},
["Summon Presence of Cenarius"] = {
92136,
},
["Summon Goldrinn"] = {
92138,
},
["Staff of Ammunae"] = {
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
["Fiery Slash"] = {
92144,
183268,
1249338,
},
["Pendant of the Scarab Storm"] = {
92145,
},
["Scarab Storm"] = {
92146,
94037,
94038,
},
["Alexstrasza Humanoid Transform"] = {
92147,
},
["Scepter of Azj'Aqir"] = {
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
["Ultramarine Qiraji Battle Tank"] = {
92155,
},
["Cancel Phase - Zone-Specific 02"] = {
92156,
},
["Plant Pumpkin Bomb"] = {
92157,
},
["Restore All Mana"] = {
92158,
},
["Pumpkin Explosion"] = {
92159,
},
["Pip's Mole Machine Ride"] = {
92160,
92161,
92247,
},
["Mentally Prepared"] = {
92162,
},
["Scimitar of the Sirocco"] = {
92163,
},
["Item - Proc Mastery Rating"] = {
92164,
95878,
144204,
},
["Hardened Shell"] = {
92166,
128406,
129787,
144203,
210282,
240315,
256069,
265169,
330500,
366202,
389258,
389271,
423323,
1232738,
},
["Save Current HP"] = {
92167,
},
["Ring of the Boy Emperor"] = {
92168,
},
["Nightmare Flames"] = {
92169,
92171,
},
["Set Saved HP"] = {
92170,
},
["Great Fortitude"] = {
92172,
},
["Carcinized Adaptation"] = {
92174,
92175,
},
["Calen Humanoid Transform"] = {
92178,
},
["Lead Plating"] = {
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
["Amazing Fortitude"] = {
92186,
92187,
1256126,
},
["Blademaster"] = {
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
["Duelist"] = {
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
["Memory of Invincibility"] = {
92213,
92357,
},
["Image of Immortality"] = {
92222,
},
["Create Aberration"] = {
92228,
},
["Cosmetic - Yellow Arrow (Mod Aura Vision 1)"] = {
92230,
},
["Spectral Steed"] = {
92231,
},
["Tectonic Shift"] = {
92233,
},
["Item - Proc Dodge Below 35%"] = {
92234,
},
["Turn of the Worm"] = {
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
["Blast Tape"] = {
92245,
},
["Life's Call"] = {
92249,
},
["Crystal Storm"] = {
92251,
92265,
92300,
92301,
92305,
92306,
197798,
},
["Strength 90"] = {
92252,
},
["Strength 70"] = {
92253,
},
["Increased Resilience 400"] = {
92254,
},
["Intellect 90"] = {
92255,
92260,
},
["Intellect 70"] = {
92256,
92261,
},
["Agility 90"] = {
92257,
},
["Agiilty 70"] = {
92258,
},
["Pip's All-Purpose Diving Helm"] = {
92263,
},
["Item - Collecting Mana"] = {
92272,
},
["Spitter Highlight"] = {
92276,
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
356469,
},
["Deathwing Appears"] = {
92313,
},
["Worshipping Linked"] = {
92314,
},
["Emergency Pool Pony"] = {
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
["Summon Fallen Footman"] = {
92336,
},
["Summon Fallen Grunt"] = {
92337,
},
["Summon the Captain"] = {
92338,
},
["Get Strangler Seeds"] = {
92339,
},
["Create Random Strangler Vine"] = {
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
["Protecting Alexstrasza"] = {
92367,
},
["Summon Brann"] = {
92368,
268376,
268377,
285073,
},
["The Heart of the Matter Accept"] = {
92369,
},
["Orc Carrying Horde Crate"] = {
92372,
},
["Life Beam"] = {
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
["Guild Page"] = {
92395,
92396,
},
["Guild Herald"] = {
92397,
92398,
},
["Life Blast"] = {
92402,
394139,
394144,
},
["Cosmetic - Loot Sparkles (3.00)"] = {
92406,
},
["Tarindrella's Nature Teleport"] = {
92420,
},
["Molten Magma"] = {
92424,
92425,
},
["Get Freezya Seeds"] = {
92434,
},
["Create Random Freezya Sack"] = {
92435,
},
["Magma Trap Throw To Location"] = {
92438,
},
["Plant Freezya"] = {
92440,
},
["Freezya Blast"] = {
92441,
},
["Cenarius Entrance Dummy"] = {
92444,
},
["Forcecast Magma Trap Throw"] = {
92489,
},
["Death Beam"] = {
92515,
134223,
134233,
136172,
136173,
282702,
},
["Sonar Pulse Trigger"] = {
92519,
},
["Ysera Transform"] = {
92540,
374106,
374110,
374113,
374114,
},
["Sonar Bomb"] = {
92553,
92557,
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
208474,
212515,
212521,
},
["Poisoned"] = {
92564,
167407,
195479,
200752,
244526,
246086,
252936,
254137,
255317,
264783,
336564,
403252,
408072,
410714,
439903,
440299,
440327,
440330,
446849,
446852,
455209,
465605,
1218002,
1266711,
},
["Cancel Iverron Mod Aura Vision"] = {
92570,
},
["Summon Nature's Bite"] = {
92573,
},
["Cannon Dead Fire State"] = {
92574,
},
["Quest - Break Icicle"] = {
92577,
},
["Portal to Andorhal"] = {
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
["Recaptured Mana"] = {
92596,
},
["Sonar Aggro"] = {
92599,
},
["Nightmare's End"] = {
92603,
},
["Adrenaline"] = {
92604,
93822,
97238,
185997,
235667,
262200,
},
["Create Abomination"] = {
92606,
},
["Destroy Shield"] = {
92607,
138903,
},
["Choking"] = {
92608,
135442,
297806,
298037,
370021,
370610,
400226,
410814,
1294487,
1302703,
1307465,
},
["Cancel Nightmare Elixir"] = {
92609,
},
["Cauldron of Battle"] = {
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
["Backslash"] = {
92619,
159796,
206867,
},
["Backslash Targeting"] = {
92620,
},
["Twilight Firebolt"] = {
92621,
},
["Deadly Blades"] = {
92622,
},
["Life Savings: Last Chance Yacht Boarding Mortar - Cover"] = {
92629,
},
["Last Chance Yacht Boarding Mortar"] = {
92633,
},
["Big Cauldron of Battle"] = {
92652,
92654,
92688,
92712,
},
["Player Summon Gyrocopter Aura"] = {
92675,
93052,
},
["Obnoxious"] = {
92677,
},
["Flask of Battle"] = {
92679,
},
["Explorer"] = {
92682,
},
["Pestered!"] = {
92685,
},
["Full Ride Credit"] = {
92686,
},
["Angry Outburst"] = {
92700,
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
["Dispersion Sprint"] = {
92711,
},
["Shadow Imbued"] = {
92716,
92749,
},
["Tentacle One"] = {
92718,
},
["Tentacle Two"] = {
92719,
},
["Vile Swill"] = {
92720,
92724,
92732,
92737,
92741,
},
["Fire Stuff"] = {
92733,
92742,
92743,
92744,
92745,
},
["Exploding Stuff"] = {
92734,
},
["Engulfing Darkness"] = {
92754,
92787,
},
["Create Warden Stillwater"] = {
92767,
},
["Place Ricket's Ticker"] = {
92786,
},
["Crystal Formation Explosion"] = {
92789,
},
["Summon Alabster Crystal"] = {
92791,
},
["Shadow Fog"] = {
92792,
102054,
126433,
126443,
},
["Krazz Cannon"] = {
92793,
},
["Soul Swap"] = {
92795,
312084,
312087,
312088,
347655,
386951,
399680,
},
["Claw Flurry"] = {
92796,
97776,
97777,
147557,
147558,
147559,
147560,
219858,
219859,
317846,
317847,
454367,
454370,
1320835,
1320837,
},
["Survey Mastery"] = {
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
["Jolt Bolt"] = {
92814,
},
["Create Battery"] = {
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
["Drink Black Bottle"] = {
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
["Twilight Slicer"] = {
92851,
92852,
},
["Spying"] = {
92857,
1262722,
},
["Place Obelisk"] = {
92862,
93023,
93024,
93030,
},
["Obelisk"] = {
92871,
1252098,
1252633,
},
["Briny Romance"] = {
92895,
},
["Crazy Goggles"] = {
92906,
},
["Ping Brann"] = {
92911,
},
["Lifebinder's Boon"] = {
92916,
},
["Slime Imbued"] = {
92917,
},
["Finishing Strike"] = {
92918,
409931,
},
["Summon Vermillion Vanguard"] = {
92932,
},
["Vicious Slash"] = {
92933,
152043,
169783,
306694,
306695,
306697,
1232216,
},
["Fierce Punch"] = {
92935,
},
["Pebble Escort Credit"] = {
92936,
},
["Callousness"] = {
92937,
},
["Rapier Pierce"] = {
92945,
},
["Mutagen"] = {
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
["Twilight Rift"] = {
93010,
93017,
1251033,
1251034,
1251082,
1253649,
1253652,
1253726,
1254427,
1254428,
1272387,
1272395,
1272406,
1272413,
1272421,
1272424,
},
["Rift Blast"] = {
93019,
329256,
329458,
329459,
335013,
355306,
355307,
355308,
362841,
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
187031,
239316,
239317,
248859,
248860,
286090,
286114,
297567,
306216,
306219,
320320,
320321,
},
["Summon Twilight Sentry"] = {
93029,
93034,
93035,
},
["Twilight Sunderbolt"] = {
93044,
},
["Miasma of Despair"] = {
93045,
},
["Plague Breath"] = {
93050,
287537,
288482,
315077,
315081,
},
["Shifting Reality"] = {
93055,
},
["Turn into Invisible Camera"] = {
93066,
},
["Get Our Boys Back Dummy"] = {
93072,
},
["Waters of Elune"] = {
93073,
},
["Might of the Earthen"] = {
93074,
},
["Whisper of the Djinn"] = {
93075,
},
["Tol'vir Secrets"] = {
93076,
},
["Map of the Architects"] = {
93077,
},
["Vengeance of the Wildhammer"] = {
93078,
},
["Dark Iron Contingency Plan"] = {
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
398575,
},
["Nerfbat"] = {
93082,
},
["Burgy Blackheart's Pirate Hat"] = {
93083,
},
["Tunnel to Shadowforge City"] = {
93084,
93087,
},
["Tunnel to The Domicile"] = {
93085,
93088,
},
["Tunnel to Entrance"] = {
93086,
93089,
},
["Tied to a Chair"] = {
93090,
},
["Burgy Blackheart's Handsome Hat"] = {
93095,
},
["Renewed Life"] = {
93097,
345497,
},
["Gain Fertilizer"] = {
93100,
},
["Fertilizer"] = {
93101,
328965,
434586,
},
["Create Fertilizer"] = {
93102,
},
["Juju Brawn"] = {
93150,
},
["Juju Fury"] = {
93157,
},
["Juju Freeze"] = {
93164,
},
["Twilight Documents"] = {
93167,
},
["Cosmetic - Stun Permanent (Freeze Anim - other)"] = {
93199,
110550,
},
["Light's Embrace"] = {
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
["Tilt at Windmills"] = {
93224,
93225,
},
["Dying Breath"] = {
93229,
270723,
277944,
322967,
322968,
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
["Horn of the Traitor"] = {
93248,
},
["Camel Smash"] = {
93249,
93252,
},
["Create Obelisk"] = {
93253,
},
["Completion Event - Alliance"] = {
93268,
},
["Dormus' Rage"] = {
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
["Fire Shell"] = {
93276,
},
["Rending Gale"] = {
93277,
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
130962,
131468,
131592,
221766,
444252,
454392,
},
["Completion Event - Horde"] = {
93302,
},
["Vaporize"] = {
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
["Sandstone Drake"] = {
93326,
},
["Entomb"] = {
93327,
218142,
267702,
267707,
271555,
271556,
271569,
},
["Vial of the Sands"] = {
93328,
},
["Bear Roar"] = {
93330,
},
["Frost Whirl"] = {
93331,
93340,
},
["Eclipse"] = {
93333,
289862,
289865,
289868,
289871,
434645,
442395,
442495,
463606,
463607,
464258,
1237690,
1237691,
1239669,
1244606,
1244607,
1244861,
1245079,
1251008,
1251013,
1251015,
},
["Icy Shroud"] = {
93335,
388716,
388717,
388858,
},
["Ward of Combustion"] = {
93336,
},
["Champion of Ramkahen"] = {
93337,
},
["Swagger Walk"] = {
93338,
},
["Champion of the Earthen Ring"] = {
93339,
},
["Champion of the Guardians of Hyjal"] = {
93341,
},
["Zuni Lvl 1 Trigger Aura"] = {
93342,
},
["After-Market Burners"] = {
93346,
},
["Champion of Therazane"] = {
93347,
},
["Burning Reprisal"] = {
93352,
},
["Open Tesseract Effect"] = {
93361,
},
["Champion of the Wildhammer Clan"] = {
93368,
},
["Tesseract Arc"] = {
93369,
},
["Blackout Timing Aura"] = {
93374,
},
["Control Demon"] = {
93375,
93376,
},
["Twilight Rupture"] = {
93377,
93378,
93379,
},
["Cold-Touched"] = {
93381,
},
["Teleport to New Twilight Highlands Start"] = {
93390,
},
["Close Tesseract"] = {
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
1222981,
1222983,
},
["Paragon of Virtue"] = {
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
407339,
},
["Umbranse Arc"] = {
93427,
},
["Umbranse State"] = {
93429,
},
["Eclipse Visual (Solar)"] = {
93430,
},
["Eclipse Visual (Lunar)"] = {
93431,
},
["Burrow Attack"] = {
93433,
95711,
95714,
361873,
},
["Dwarven Baby Socks"] = {
93440,
},
["Necklace with Elune Pendant"] = {
93441,
},
["Shard of Petrified Wood"] = {
93442,
},
["Strange Velvet Worm"] = {
93443,
},
["Fine Bloodscalp Dinnerware"] = {
93444,
},
["Haleh Back"] = {
93445,
},
["Raise Undead"] = {
93446,
1311857,
1311860,
1314348,
1314357,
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
["Landro's Lil' XT"] = {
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
["Stay of Execution"] = {
93468,
93706,
96988,
97145,
254222,
},
["Cosmetic - Shoot"] = {
93474,
168050,
},
["Anti-Personnel Cannon"] = {
93478,
},
["Poison Vial"] = {
93486,
93487,
169174,
169175,
177932,
177935,
404903,
444307,
},
["Swallow"] = {
93489,
},
["Algae"] = {
93490,
93491,
},
["Wake"] = {
93494,
93495,
301152,
},
["Cosmetic - Throw Axe"] = {
93496,
},
["Bubble Charge"] = {
93497,
93498,
},
["Bound Flames"] = {
93499,
93539,
},
["Seascape"] = {
93502,
93504,
},
["Eoin's Keg"] = {
93503,
},
["Conjure Frost Mixture"] = {
93505,
},
["Pistol Barrage"] = {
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
["Crimson Crusher"] = {
93524,
},
["Crystal Toss"] = {
93525,
93526,
193128,
219162,
408541,
408542,
408550,
},
["Crimson Quake"] = {
93528,
93529,
},
["Ruby Charge"] = {
93531,
},
["Shale Cutter"] = {
93540,
},
["Shale Shield"] = {
93541,
},
["Ice Rupture"] = {
93548,
93549,
93552,
},
["Twilight Buffet"] = {
93551,
95362,
456751,
},
["Fury of the Twilight Flight"] = {
93554,
},
["Forcecast Cannon Camera"] = {
93555,
},
["Stone Mantle"] = {
93561,
94965,
},
["Conjure Mystery Toxin"] = {
93562,
93563,
93695,
},
["Mechanism Explosion"] = {
93569,
},
["Toxic Coagulant"] = {
93572,
93599,
93617,
},
["Toxic Catalyst"] = {
93573,
93594,
93607,
93689,
},
["Fury of the Sands"] = {
93574,
93575,
93576,
94941,
94946,
},
["Summon Frost Instruction Bunny"] = {
93577,
},
["Sands of Time"] = {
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
413566,
414914,
414915,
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
["Dillogeddon"] = {
93592,
93595,
93596,
},
["Drop Turtle"] = {
93593,
},
["Pistols Visual Passive"] = {
93597,
},
["Spiked Charge"] = {
93598,
},
["Rollup"] = {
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
["Punt Turtle"] = {
93604,
},
["Massive Shockwave"] = {
93610,
93760,
148810,
148815,
314191,
314193,
340134,
},
["Black Breath"] = {
93611,
93612,
94633,
94635,
},
["Mesmerizing Gaze"] = {
93620,
94662,
94663,
94664,
94682,
96137,
},
["Mottled Drake"] = {
93623,
},
["Cursed Bullets"] = {
93629,
},
["Grim Campfire"] = {
93636,
},
["Kor'kron Annihilator"] = {
93644,
},
["Ride Sullah's Caravan"] = {
93649,
},
["Wedding Hymn"] = {
93653,
93715,
},
["Mend Rotten Flesh"] = {
93654,
},
["Fully Coagulated!"] = {
93660,
},
["Two Tents Completion Event"] = {
93684,
},
["Malefic Strike"] = {
93685,
},
["Shield of the Perfidious"] = {
93693,
93722,
196186,
196187,
},
["Generic Quest Invisibility 29 (Vehicle)"] = {
93696,
},
["Conjure Poisonous Mixture"] = {
93697,
},
["Summon Bloodthirsty Ghouls"] = {
93707,
93709,
93714,
93727,
},
["Wracking Pain"] = {
93720,
100865,
101221,
101257,
101258,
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
["Heaving Stomp"] = {
93738,
},
["Mr. Grubbs"] = {
93739,
93748,
},
["Venison Jerky"] = {
93741,
},
["Runescroll of Might"] = {
93743,
},
["Mr. Grubbs' Jump"] = {
93746,
},
["Lunk's Kudos"] = {
93749,
},
["Explosive Sheep State"] = {
93751,
},
["Boulder Smash"] = {
93752,
93754,
96834,
107596,
107597,
107629,
148780,
149411,
149420,
176228,
357697,
},
["Sullah's Pygmy Pen"] = {
93753,
},
["Skyclaw"] = {
93756,
},
["Dark Archangel Form"] = {
93757,
93766,
},
["Harness Camel"] = {
93759,
},
["Fist of Cho'Gall"] = {
93764,
},
["Hyena Bait"] = {
93770,
},
["Equalize Viewpoint"] = {
93773,
},
["Invocation of Frost"] = {
93780,
93781,
93782,
},
["Conjure Imbued Mug"] = {
93785,
},
["Invocation of Air"] = {
93786,
93787,
93788,
},
["Invocation of Earth"] = {
93789,
93790,
93792,
},
["Pilla"] = {
93791,
},
["Imbued Mug"] = {
93793,
},
["Blessed Mead"] = {
93794,
},
["Stormwind Champion"] = {
93795,
},
["Invocation of Shadow"] = {
93796,
93797,
93798,
},
["Play Dragonmaw Drums"] = {
93800,
},
["Blow Wildhammer Horn"] = {
93801,
},
["Dismounting Swoop"] = {
93802,
},
["Stone Dragon Dismount Me Ping"] = {
93803,
},
["Stone Drake Dismount Me Ping Aura"] = {
93804,
},
["Ironforge Champion"] = {
93805,
},
["Darnassus Champion"] = {
93806,
},
["Rainbow Generator"] = {
93809,
95224,
203534,
219585,
1280276,
},
["Calamity"] = {
93810,
93812,
124845,
143491,
143493,
143544,
241611,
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
412822,
412823,
412824,
412825,
412826,
412827,
},
["Exodar Champion"] = {
93811,
},
["Tiny Flamefly"] = {
93813,
},
["Bubbles"] = {
93815,
168922,
411145,
411168,
411169,
421484,
437600,
439954,
452485,
463209,
463233,
},
["Gilneas Champion"] = {
93816,
},
["Scooter the Snail"] = {
93817,
},
["Lizzy"] = {
93818,
},
["Gnomeregan Champion"] = {
93821,
},
["Singing Sunflower"] = {
93823,
},
["Orgrimmar Champion"] = {
93825,
},
["Darkspear Champion"] = {
93827,
},
["Silvermoon Champion"] = {
93828,
},
["Bilgewater Champion"] = {
93830,
},
["Blessing of Cho'gall"] = {
93835,
},
["Enchanted Lantern"] = {
93836,
93841,
},
["Magic Lamp"] = {
93837,
93843,
},
["Elementium Geode"] = {
93838,
},
["Squash Mushrooms"] = {
93839,
},
["Stomp Mushrooms"] = {
93840,
},
["Laugh at Mushrooms"] = {
93842,
},
["Unholy Empowerment"] = {
93844,
},
["Mock Mushrooms"] = {
93845,
},
["Cry at Mushrooms"] = {
93846,
},
["Flee Mushrooms"] = {
93847,
},
["Attack Mushrooms"] = {
93848,
},
["Jump on Mushrooms"] = {
93849,
},
["Explode Mushrooms"] = {
93850,
},
["Mash Mushrooms"] = {
93851,
},
["Word of Shame"] = {
93852,
},
["Cosmetic - Multicolor Ghost Aura"] = {
93853,
},
["Summon Worgen Spirit"] = {
93857,
1217421,
},
["Summon Spirit of Odo the Blindwatcher"] = {
93858,
93859,
93860,
93864,
1217423,
1217426,
1217442,
1217444,
},
["Update Zone Auras and Phase Shift"] = {
93862,
105318,
108387,
120004,
129394,
193815,
225956,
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
187686,
277226,
294870,
},
["Spectral Rush"] = {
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
1217422,
1217425,
1217440,
1217443,
},
["Spectral Ravaging"] = {
93928,
93930,
},
["Draught of War"] = {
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
["Blinding Shadows"] = {
93952,
},
["Cursed Veil"] = {
93956,
},
["Root Self"] = {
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
314828,
337501,
342974,
355868,
364535,
383027,
414666,
433955,
447431,
468674,
1222990,
1291369,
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
["Sunlight"] = {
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
["Skull Bash"] = {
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
307024,
405237,
},
["Dragon Transform Aura"] = {
94008,
94094,
},
["Rest"] = {
94019,
103959,
126364,
129985,
427525,
427560,
430202,
},
["Summon Harrison Swing Vehicle"] = {
94023,
},
["Reverse Cast Ride Seat 1 (CURRENT TARGET)"] = {
94024,
212965,
325860,
},
["Highlight (DND)"] = {
94025,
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
["Throw Schnottz's Gun"] = {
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
189909,
426710,
428753,
441135,
441137,
441185,
442054,
1255243,
},
["Reverse Cast Ride S4 (DEMON CREATOR)"] = {
94065,
98816,
},
["Deathy"] = {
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
["Champion of the Dragonmaw Clan"] = {
94158,
},
["Flask of Flowing Water"] = {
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
["Summon Explosion Bunny 11"] = {
94182,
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
["Summon Lupine Spirit"] = {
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
["Cancel Wedding Auras"] = {
94216,
},
["Twilight Skies: Main Squadron Loop Sound"] = {
94217,
},
["Grit's Flamethrower Backpack"] = {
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
108992,
109917,
110989,
111188,
111257,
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
["Protector of the Innocent"] = {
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
["Altered Form"] = {
94293,
97709,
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
["Summon Draenei"] = {
94400,
},
["<INTERNAL>Skullcrusher the Mountain: Reverse Cast Ride"] = {
94422,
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
["Shackle Camel"] = {
94428,
},
["Wild Camel Master Script"] = {
94429,
},
["Captured Wild Camel"] = {
94431,
94432,
94435,
94436,
94437,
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
["Gunship Portal"] = {
94442,
},
["Arrival of the Naaru - summon naaru"] = {
94443,
},
["Arrival of the Naaru - summon visual"] = {
94444,
},
["Summon Warlord Krogg"] = {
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
["Summon Mathias Shaw"] = {
94461,
},
["Undercity Champion"] = {
94462,
},
["Thunder Bluff Champion"] = {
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
["Fire Bolt"] = {
94473,
118936,
175634,
189723,
203368,
235254,
247905,
267791,
430005,
430009,
431706,
1226133,
1226134,
1226135,
1290419,
},
["Dead Tentacle"] = {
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
["Blessing of Cho\"Gall"] = {
94491,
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
["Drink Mana Potion"] = {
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
97405,
97661,
97928,
98154,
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
["Plasma Misfire!"] = {
94549,
},
["Holy Light Targeting"] = {
94556,
},
["CLICK ME"] = {
94557,
94558,
95514,
95527,
98702,
110468,
110469,
127931,
144833,
147479,
147481,
147483,
},
["Electrostatic Condenser"] = {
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
156603,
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
1294691,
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
258753,
331507,
331508,
1224866,
1231907,
},
["Summon Young Stone Drake"] = {
94614,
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
["Pillartumbler Knockback"] = {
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
["Summon Fire"] = {
94655,
154731,
451245,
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
["Despawn Expedition Event [INTERNAL]"] = {
94684,
},
["Camel Tow Completion"] = {
94685,
},
["Waters of Farseeing"] = {
94687,
},
["Sword Dance"] = {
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
["Elementium Gutslicer"] = {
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
["Forged Elementium Mindcrusher"] = {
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
["Dream of Destruction"] = {
94743,
},
["Spiritmend"] = {
94744,
317796,
327571,
346172,
},
["Deathsilk"] = {
94745,
},
["Power Torrent (DND)"] = {
94746,
},
["Hurricane (DND)"] = {
94747,
},
["Electrified Ether"] = {
94748,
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
["Rocket Fuel Leak"] = {
94794,
},
["Transform: Camel Dust Pile"] = {
94799,
},
["Dusty Suicide"] = {
94824,
114827,
},
["Firelord's Draught"] = {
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
["Teleport to Baradin Hold"] = {
94963,
},
["Baradin Hold Closure Warning"] = {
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
211625,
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
["Egg Disguise"] = {
95035,
},
["Summon Hive'Ashi Tender"] = {
95036,
},
["Romo's Generic Summon Trigger (Radius 0050)"] = {
95037,
},
["Sight Beyond Sight"] = {
95061,
110896,
110897,
201626,
238468,
311928,
319629,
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
["Rhea's Child"] = {
95185,
},
["Disabled Throne of the Four Winds Teleport"] = {
95200,
},
["Disabled Bastion of Twilight Teleport"] = {
95201,
},
["Disabled Blackwing Descent Teleport"] = {
95202,
},
["Irradiated (NPC)"] = {
95205,
},
["Tosselwrench's Shrinker"] = {
95227,
},
["Egg Breaks"] = {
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
["Cooldown: Creature Special 1 (5s)"] = {
95323,
143813,
290733,
},
["Head Explodes"] = {
95328,
},
["Thick Layer of Rust"] = {
95330,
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
["Arcane Purgation"] = {
95393,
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
["Periscope"] = {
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
["+3 Mining"] = {
95521,
},
["Gunshot"] = {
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
["Vengeance of VanCleef"] = {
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
["Column of Light"] = {
95660,
},
["Drink All Bottles"] = {
95662,
},
["Unstable Mix"] = {
95663,
130154,
},
["Mount Speed Mod: Advanced Swimming Mount"] = {
95664,
},
["Clear Invis Detection"] = {
95670,
},
["The Dark Brand"] = {
95671,
},
["The Big Wave"] = {
95672,
},
["Blackwater Boon"] = {
95675,
},
["See Invis"] = {
95676,
},
["Increased Fear Break Threshold"] = {
95677,
},
["The Deepest Night"] = {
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
["Gnomish Gravity Well"] = {
95705,
},
["Coffer of Promise Initialize - from gossip"] = {
95708,
},
["Mending (DND)"] = {
95709,
},
["X-Ray Targeting"] = {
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
["Re-Engage"] = {
95732,
},
["Bladestorm Off-Hand"] = {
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
["Eclipse Energy"] = {
95746,
},
["Player Summon Camera"] = {
95747,
},
["Battlecamera Threat [INTERNAL]"] = {
95748,
},
["Soulstone Resurrection"] = {
95750,
152364,
},
["Despawn All Summons LAB [INTERNAL]"] = {
95752,
},
["Forcecast Despawn All Summons LAB [INTERNAL]"] = {
95753,
},
["Willful Ember Topaz"] = {
95754,
},
["Lucent Ember Topaz"] = {
95755,
},
["Resplendent Ember Topaz"] = {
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
["Agony and Torment"] = {
95762,
},
["Teleport to Mast Room"] = {
95770,
},
["Teleport to Foundry"] = {
95771,
},
["Teleport to Ship"] = {
95772,
234580,
251381,
},
["Artillery Setup Aura"] = {
95785,
},
["Moonkin Hatchling"] = {
95786,
95909,
243333,
243348,
244869,
247428,
247429,
},
["Lil' Ragnaros"] = {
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
["Corrupted Cho'gall"] = {
95821,
},
["Flames (DND)"] = {
95823,
},
["Lava Visual (DND)"] = {
95824,
},
["Reverse Cast Ride Seat 1 (DEMON CREATOR) - WITH WATER BREATHING"] = {
95829,
},
["Ride Vehicle WITH WATER BREATHING"] = {
95830,
},
["Cancel Water Breathing"] = {
95831,
95835,
},
["Vashj'ir Vehicle Water Breathing Aura"] = {
95833,
},
["Worgen Enabler Cheat [INTERNAl]"] = {
95834,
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
["Candy Cleanser"] = {
95853,
},
["Teleport Player HORDE"] = {
95857,
},
["Update Auras"] = {
95863,
140428,
},
["Opening Sunken Horde Chest"] = {
95864,
},
["Cadaver Collage Hover"] = {
95868,
},
["Lightning in a Bottle"] = {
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
["Meteor Magnet"] = {
95871,
},
["Undying Flames"] = {
95872,
},
["Item - Proc Crit Rating - hw"] = {
95873,
},
["Searing Words"] = {
95874,
223956,
235007,
235008,
},
["Heartsparked"] = {
95875,
},
["La-La's Song"] = {
95877,
},
["Devourer's Stomach"] = {
95879,
},
["Emissary's Watch"] = {
95880,
},
["Omarion's Gift"] = {
95881,
},
["Underlord's Mandible"] = {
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
["Create Bluescale Sigil"] = {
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
["Claw Strike"] = {
95948,
},
["Wintersaber Cub 1.25"] = {
95951,
},
["Wintersaber Cub 1.50"] = {
95952,
},
["Wintersaber Cub 1.75"] = {
95953,
},
["Pickup Wintersaber Cub"] = {
95954,
97178,
},
["Pickup Winterspring Cub"] = {
95955,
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
["Dousing Agent"] = {
95964,
96022,
},
["Cancel Flight Aura with Parachute"] = {
95965,
},
["Recently Enraged"] = {
95966,
},
["Feed Wintersaber Cub"] = {
95968,
95994,
},
["Summon Winterspring Cub"] = {
95971,
},
["Unburdened"] = {
95987,
},
["Reverence for the Flame"] = {
95988,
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
["Prepare for Launch"] = {
96003,
},
["Teleport to Undercity"] = {
96005,
100027,
},
["Teleport to Stormwind"] = {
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
["Clean Up Burrow"] = {
96013,
},
["Despawn Burrow"] = {
96015,
},
["Return Home"] = {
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
},
["Apply Burrow Aura to Cub"] = {
96018,
},
["Cancel Burrow Aura on Cub"] = {
96019,
},
["Hallow's End Summon"] = {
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
["Washing"] = {
96040,
1247051,
1284084,
},
["Stink Bombed"] = {
96041,
},
["+12 Fishing"] = {
96043,
},
["Fiery Rebirth"] = {
96047,
101363,
101378,
},
["Assemble Wintersaber Toy"] = {
96048,
},
["Throw Wintersaber Toy"] = {
96059,
},
["Wintersaber Toy - Signal to Cub"] = {
96060,
},
["Dismount Taxi Poof (Cosmetic)"] = {
96086,
},
["Fed"] = {
96087,
123803,
382496,
},
["Dreadmage Pyroblast"] = {
96088,
},
["Incinerate Wickerman"] = {
96090,
},
["Decree of the Dark Lady"] = {
96092,
96165,
},
["Wintersaber Toy State"] = {
96093,
},
["Look for Children - Make them Run"] = {
96094,
},
["Look for Children"] = {
96095,
},
["Carrying Wintersaber Toy"] = {
96096,
},
["Siphon Oil"] = {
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
["Cackle"] = {
96116,
},
["[DND] Toss Stink Bomb Credit"] = {
96117,
},
["Gather Coconuts"] = {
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
["Deploy Lifesaving Device"] = {
96125,
96132,
},
["Samuelson Killed"] = {
96126,
},
["Scalding Murglesnout"] = {
96133,
},
["Wrynn and Tonic"] = {
96145,
},
["Garrosh Ice"] = {
96146,
},
["Undercover Waiter"] = {
96147,
},
["Roots Range Increase"] = {
96148,
},
["Wyrmrest Guardian: Instant Kill Flame Breath"] = {
96150,
},
["Twilight Spy Information"] = {
96151,
},
["Accuse Guest"] = {
96153,
},
["Angry Stun"] = {
96154,
},
["Pet Saver"] = {
96159,
},
["Greymane's Resolve"] = {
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
["Corrupted Egg Shell"] = {
96173,
},
["Imprisoned Trigger [INTERNAL]"] = {
96180,
},
["Faerie Circle Base"] = {
96181,
},
["Gift of the Heart"] = {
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
["Deadwind Web"] = {
96198,
96199,
},
["Whisper to my Controller"] = {
96200,
},
["Swabbing Duty: Credit (Cheating)"] = {
96202,
},
["Garrosh's Autograph"] = {
96205,
},
["Emote State - ReclinedMount"] = {
96214,
},
["Diamond Soul"] = {
96219,
},
["Summon Flamekin Firestarter"] = {
96221,
},
["Firestarter Trail"] = {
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
["Vivid Dream Emerald"] = {
96226,
},
["Start Quest: Good News... Bad News"] = {
96232,
},
["Pet Beetle"] = {
96233,
},
["Pet Dog"] = {
96234,
},
["Pet Fox"] = {
96235,
},
["Pet Monkey"] = {
96236,
},
["Pet Shale Spider"] = {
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
["Arcanum of Vicious Intellect"] = {
96245,
},
["Arcanum of Vicious Agility"] = {
96246,
},
["Arcanum of Vicious Strength"] = {
96247,
},
["Twilight Totem Despawn"] = {
96248,
},
["Greater Inscription of Vicious Intellect"] = {
96249,
},
["Greater Inscription of Vicious Strength"] = {
96250,
},
["Greater Inscription of Vicious Agility"] = {
96251,
},
["Volatile Alchemist Stone"] = {
96252,
},
["Quicksilver Alchemist Stone"] = {
96253,
},
["Vibrant Alchemist Stone"] = {
96254,
},
["Agile Shadowspirit Diamond"] = {
96255,
},
["Reverberating Shadowspirit Diamond"] = {
96256,
},
["Burning Shadowspirit Diamond"] = {
96257,
},
["Summon Skyfall Nova"] = {
96260,
},
["Charge Root"] = {
96273,
},
["Earthquake Camera Shake - Only Seen By Caster"] = {
96274,
96275,
},
["Time Out - Rope Effect"] = {
96276,
},
["Time Out - Run Away"] = {
96277,
},
["Seedling Pod"] = {
96278,
},
["Vanessa Cosmetic Bomb State"] = {
96280,
},
["Powder Explosion"] = {
96283,
},
["+1 Fishing"] = {
96285,
},
["Reinforced Fishing Line"] = {
96286,
},
["Zero Mana Regen"] = {
96301,
},
["See Buzzer Sparkles"] = {
96302,
},
["Child of Tortolla"] = {
96303,
97984,
},
["Kalytha's Haunted Locket"] = {
96312,
},
["Summon Lucky Bucket Boat"] = {
96315,
},
["Zanzil's Resurrection Elixir"] = {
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
["Frostburn Formula"] = {
96325,
96331,
96449,
96844,
},
["Lucky Bucket Trigger 01"] = {
96327,
},
["Toxic Torment"] = {
96328,
},
["Hero's Hearthstone"] = {
96333,
},
["Veteran's Hearthstone"] = {
96334,
},
["Zanzil's Graveyard Gas"] = {
96335,
96338,
96339,
},
["Voodoo Bolt"] = {
96346,
},
["Terrible Tonic"] = {
96348,
},
["Summon Firebeak Enabler"] = {
96352,
},
["Hyjal Portal Aura"] = {
96353,
},
["Fireproof Reins"] = {
96354,
},
["[DND] Quest Credit - Wickerman"] = {
96355,
},
["War Games"] = {
96357,
},
["Create Egg of Hakkar"] = {
96358,
},
["Create Scroll of Hakkar"] = {
96359,
},
["Summon Firebeak Vehicle"] = {
96360,
},
["Archaeology Crate"] = {
96362,
},
["Steamy"] = {
96372,
},
["Flame Blossom"] = {
96375,
96376,
167351,
167353,
},
["Portal Effect: Gnomeregan"] = {
96380,
},
["Tears of Blood"] = {
96422,
96435,
96438,
96439,
96440,
},
["Lash of Anguish"] = {
96423,
},
["Brain of Iso'rath Kill Credit"] = {
96428,
},
["Fiery Barrier (DND)"] = {
96431,
},
["Broken Tooth"] = {
96432,
},
["Thermal Jump"] = {
96441,
96443,
98132,
98506,
98574,
98832,
101848,
101852,
},
["Dark Slumber"] = {
96446,
},
["Toxic Tonic"] = {
96454,
},
["Toxic Cauldron"] = {
96456,
},
["Wave of Agony"] = {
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
["Thermal Pocket"] = {
96463,
},
["Whispers of Hethiss"] = {
96466,
96469,
},
["Summon Sludge Beast"] = {
96474,
},
["Toxic Link"] = {
96475,
96476,
96477,
96478,
},
["Muddy Tracks Identified"] = {
96479,
},
["Bloodlord's Aura"] = {
96480,
},
["Drain Red Cauldron"] = {
96486,
},
["Drain Green Cauldron"] = {
96487,
},
["Drain Blue Cauldron"] = {
96488,
},
["Toxic Explosion"] = {
96489,
126330,
},
["Armored Razzashi Raptor"] = {
96491,
},
["Spirit's Vengeance"] = {
96493,
96494,
115549,
},
["Fire Portal Visual"] = {
96495,
},
["Presence of Malorne"] = {
96498,
101376,
},
["Swift Zulian Panther"] = {
96499,
},
["Amani Dragonhawk"] = {
96503,
},
["Punting Season: Child of Tortolla On Interact"] = {
96504,
},
["Ride Rental Chopper"] = {
96505,
},
["Winds Pre-effect Warning"] = {
96508,
},
["Breath of Hethiss"] = {
96509,
96744,
96752,
96753,
},
["Supply Bag"] = {
96510,
447392,
},
["Blessing of the Snake God"] = {
96512,
97019,
},
["Angry Little Acorn"] = {
96514,
},
["Pool of Acrid Tears"] = {
96515,
96520,
96521,
96754,
96755,
96756,
},
["Nozzlepot's Teleport"] = {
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
["Summon Silver Bullet X-831"] = {
96526,
},
["Cosmetic - Entangling Roots Visual (Large, Instant)"] = {
96527,
},
["Shrine of Bethekk"] = {
96528,
},
["Thermal Pocket Visual State"] = {
96529,
},
["Primal Awakening"] = {
96530,
96892,
1250701,
},
["Rage of the Ancients"] = {
96531,
96896,
},
["Snake Eyes"] = {
96533,
141967,
275846,
275858,
275863,
},
["Venom Totem"] = {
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
["Call a Pack Kodo 3"] = {
96548,
},
["Word of Hethiss"] = {
96560,
},
["Summon Kodo Part 3"] = {
96566,
},
["Gaping Wound"] = {
96569,
96570,
97355,
97357,
},
["Panther Cub"] = {
96571,
},
["Serpent's Poison"] = {
96572,
},
["Pet Sit or Sleep"] = {
96573,
},
["Sleepy Pet (No Zs)"] = {
96577,
429519,
},
["Summon Fleet Master Seahorn"] = {
96584,
},
["Summon Maximillian of Northshire"] = {
96585,
},
["Summon Linken"] = {
96586,
},
["Summon Tony Two-Tusk"] = {
96587,
},
["Summon High Warlord Cromush"] = {
96588,
},
["Summon Deathguard Darnell"] = {
96589,
},
["4.1 - ZG Event Phase - Bwemba"] = {
96591,
},
["Vengeful Smash"] = {
96593,
},
["Summon Zen'Kiki"] = {
96595,
},
["Summon Paletress"] = {
96596,
},
["Summon Norsala"] = {
96597,
},
["Summon Mrgl-Mrgl"] = {
96598,
},
["Summon Mog'dorg"] = {
96599,
},
["Summon Nat Pagle"] = {
96600,
202775,
},
["Remove Dodge/Parry"] = {
96602,
},
["Summon Vanira"] = {
96603,
},
["Summon Tarenar"] = {
96604,
},
["Summon The Leaper"] = {
96606,
},
["Summon Theldurin"] = {
96607,
},
["Summon Goldmine"] = {
96608,
},
["Summon Gurgthock"] = {
96610,
},
["Summon Slinky"] = {
96612,
},
["Bwemba's Aid"] = {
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
["Summon Choluna"] = {
96622,
157942,
170413,
},
["Summon Hemet"] = {
96623,
},
["Summon Xylem"] = {
96624,
},
["Summon Vargoth"] = {
96625,
},
["Summon Lan'dalock"] = {
96626,
},
["Summon Chromie"] = {
96627,
},
["Summon Calder"] = {
96628,
202264,
202548,
},
["Summon Hobart"] = {
96629,
},
["[ph] Bwemba Cleanse Serpent Poison 2"] = {
96630,
},
["Venoxis Ult Cosmetic Missile"] = {
96634,
},
["Bloodvenom"] = {
96637,
96638,
96842,
97099,
97110,
},
["Seek"] = {
96643,
472833,
},
["Venom Withdrawal"] = {
96653,
1302018,
1302078,
},
["Burning Blade Ambush"] = {
96655,
96656,
96692,
},
["Awaken Nightmares"] = {
96658,
},
["Force Cast Summon Burning Blade"] = {
96659,
},
["Burning Blade Net"] = {
96661,
},
["Summon and Mount Whirlwind"] = {
96663,
},
["Steal Mor'shan Caravan Cart"] = {
96664,
},
["Sand Vortex w/Whirlwind Anim"] = {
96665,
},
["Kidnap Balgor Whipshank"] = {
96677,
96701,
},
["Venomous Effusion"] = {
96678,
96680,
96681,
96685,
136644,
},
["Spirit World"] = {
96689,
98861,
144145,
155161,
},
["4.1 - ZG Event - FL/Bam - Summon Venoxis"] = {
96695,
},
["Lightning Rush"] = {
96697,
418592,
447982,
},
["Summoned Entrance Effect"] = {
96705,
},
["Slime Attack!"] = {
96706,
},
["Air to Ground Lightning Visual"] = {
96708,
96709,
},
["Reflective Shield 2"] = {
96715,
245170,
},
["Summon Ohgan"] = {
96717,
},
["Undo Burning Blade Net"] = {
96719,
},
["Slime Attack State"] = {
96720,
},
["Ohgan's Orders"] = {
96721,
96722,
},
["Reanimate Ohgan"] = {
96724,
},
["End Slime Attack"] = {
96726,
},
["Ohgan Heart Visual"] = {
96727,
},
["Wildfire"] = {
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
["Permanent Feign Death (Stun)"] = {
96733,
108806,
135781,
},
["Stop Guardians from Attacking"] = {
96734,
},
["Generic Quest Invisibility Detection 11"] = {
96737,
105362,
},
["Devastating Slam"] = {
96739,
96740,
96742,
96743,
96760,
96761,
97385,
156018,
156046,
156088,
156089,
224664,
279848,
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
["Call a Pack Kodo 4"] = {
96750,
},
["4.1 - ZG Event Phase - Cat Hunter"] = {
96751,
},
["Guise of the Venom Priestess"] = {
96759,
},
["Signal to Honor Guard"] = {
96763,
},
["Place Flowers"] = {
96765,
},
["Shadowed Shot"] = {
96767,
},
["Furnace Fire Visual"] = {
96769,
97407,
97408,
99667,
99669,
},
["Signal Advisor Belgrum"] = {
96770,
},
["4.1 - ZG Event - Nessingwary - Big Cat Knockdown"] = {
96773,
},
["4.1 - ZG Event - Nessingwary - Big Cat Root"] = {
96775,
},
["Bloodletting"] = {
96776,
96777,
96778,
119561,
124341,
138693,
143280,
143282,
143283,
143284,
143287,
143288,
143289,
143318,
143319,
143320,
143321,
163586,
165699,
255299,
274977,
292348,
323020,
323043,
341440,
344941,
344944,
372474,
383154,
1301217,
1301224,
1301230,
1301231,
1301232,
1301662,
1301663,
1307526,
1307529,
1307530,
1307531,
1307532,
},
["Signal to Malfurion Stormrage"] = {
96787,
},
["Mor'shan Delivery Credit"] = {
96788,
},
["Beseech Blessing"] = {
96790,
97559,
126297,
},
["Throw Poison"] = {
96797,
107113,
196039,
423819,
423826,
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
["Xylem's Fire Rune"] = {
96801,
96808,
},
["Bethekk's Blessing"] = {
96802,
},
["Bubbling Mixture"] = {
96804,
},
["Signal to Malfurion Stormrage 2"] = {
96805,
},
["Malfurion Gives You Wings!"] = {
96807,
},
["Tiki Torch Visual"] = {
96811,
96994,
97377,
},
["Xylem's Frost Rune"] = {
96813,
96814,
},
["Xylem's Shadow Rune"] = {
96815,
96816,
},
["Landro's Lichling"] = {
96817,
},
["Nightsaber Cub"] = {
96819,
},
["Spirit's Vengeance Cancel"] = {
96821,
},
["Generic Quest Invisibility Detection 12"] = {
96823,
},
["Furnace Fire"] = {
96824,
97375,
100613,
100614,
283529,
},
["Mysterious Growth"] = {
96825,
1296484,
},
["Rolling Boulders"] = {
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
["Exploding Boulder"] = {
96836,
},
["Rolling Boulders Search Effect"] = {
96839,
},
["Rocket Trail"] = {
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
["Toy Cart Contents"] = {
96850,
},
["4.1 - ZG Event - Nessingwary - Summon Big Cat Vehicle - Force"] = {
96852,
},
["Tiki Burn"] = {
96859,
96861,
},
["[DND] Launch Quest"] = {
96862,
},
["Summon Dragon Kite"] = {
96863,
96866,
},
["Use Dragon Kite 2-pack"] = {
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
["Focused Fire"] = {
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
278531,
279636,
279637,
},
["Reflective Shield 3"] = {
96877,
},
["Remove See Quest Invis 10"] = {
96878,
149131,
},
["Weight of a Feather"] = {
96879,
96881,
97117,
},
["Tipping of the Scales"] = {
96880,
},
["Tiki Eyes"] = {
96885,
},
["Variable Pulse Lightning Capacitor"] = {
96887,
97119,
},
["Squad Heal"] = {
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
["Delicious Fish"] = {
96894,
96895,
},
["Delicious Meat"] = {
96897,
},
["4.1 - ZG Event - Nessingwary - Summon Dirt Mound"] = {
96906,
},
["Wail of Sorrow"] = {
96909,
},
["Hungerer"] = {
96910,
97126,
},
["Venomtip"] = {
96912,
},
["Searing Shadows"] = {
96913,
150615,
150616,
},
["Zanzili Fire"] = {
96914,
96916,
},
["4.1 - ZG Event - Nessingwary - Create Direhammer's Boots"] = {
96915,
},
["Tooga's Shell"] = {
96919,
},
["Eyes of Occu'thar"] = {
96920,
96931,
96932,
97004,
97005,
},
["Wrath of Nemesis"] = {
96922,
},
["Titanic Power"] = {
96923,
211740,
214938,
},
["Apparatus of Khaz'goroth"] = {
96924,
},
["Summon Burning Blade Flyer"] = {
96925,
},
["4.1 - ZG Event - Nessingwary - Summon Kilnara (Gossip)"] = {
96926,
},
["Blessing of the Shaper"] = {
96927,
96928,
96929,
},
["4.1 - ZG Event - Nessingwary - Summon Kilnara"] = {
96933,
},
["Blessing of Khaz'goroth"] = {
96934,
97127,
},
["Gaze of Occu'thar"] = {
96942,
96946,
97028,
97029,
},
["Loom of Fate"] = {
96945,
96947,
97129,
97130,
},
["Sunder Rift"] = {
96959,
96964,
96970,
96971,
97320,
},
["Antlers of Malorne"] = {
96960,
},
["Spiral Barrage"] = {
96961,
},
["Necromantic Focus"] = {
96963,
97132,
},
["The Power of Malorne: Summon Stag"] = {
96965,
},
["Blaze of Life"] = {
96966,
97136,
},
["Eye of Blazing Power"] = {
96967,
97137,
},
["Occu'thar's Destruction"] = {
96968,
},
["The Power of Malorne: Stag Light Visual"] = {
96969,
},
["Broken Ground Animkit"] = {
96974,
},
["Matrix Restabilizer"] = {
96976,
97138,
},
["Matrix Restabilized"] = {
96977,
96978,
96979,
97139,
97140,
97141,
116591,
},
["Vessel of Acceleration"] = {
96981,
97143,
},
["Muddy Tracks Sparkle"] = {
96982,
},
["4.1 - ZG Event - RC/GG - Summon Bloodlord Mandokir"] = {
96983,
98003,
98477,
98478,
},
["Mesmerized"] = {
96985,
},
["Curtain of Frost State"] = {
96986,
},
["Sludge Beast Explosion"] = {
96989,
},
["The Power of Malorne: Guardian's Staff Lightning"] = {
96990,
},
["The Power of Malorne: Guardian's Staff Launch"] = {
96991,
},
["Stay Withdrawn"] = {
96993,
},
["Eye of Occu'thar Visual"] = {
96995,
},
["Rebel Camp Defender"] = {
96998,
96999,
97011,
97828,
97904,
97917,
98023,
98466,
},
["Yoga Flame"] = {
97000,
97001,
},
["Beckon of Anachronos"] = {
97006,
},
["Mark of the Firelord"] = {
97007,
97146,
450325,
},
["Fiery Quintessence"] = {
97008,
97176,
},
["Ancient Petrified Seed"] = {
97009,
97177,
},
["Essence of the Eternal Flame"] = {
97010,
97179,
},
["Guardian's Staff"] = {
97012,
},
["Shadowy Suicide"] = {
97013,
243260,
346847,
},
["Gub Fishing"] = {
97014,
},
["Cosmetic - Rope (Base -> Right Hand)"] = {
97015,
},
["Big Bad Voodoo"] = {
97016,
133892,
133896,
133898,
255775,
258233,
},
["Eat Cone of Cold"] = {
97020,
97602,
},
["Valid Host"] = {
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
101513,
},
["Hakkar's Chains"] = {
97022,
97091,
},
["Blood Elf Female Mask"] = {
97026,
},
["Blood Elf Male Mask"] = {
97030,
},
["Sunder Rift Visual"] = {
97031,
},
["Draenei Female Mask"] = {
97033,
},
["Draenei Male Mask"] = {
97034,
},
["Dwarf Female Mask"] = {
97035,
},
["Sunder Rift Periodic Visual Effect"] = {
97036,
},
["Cursed Artifact"] = {
97040,
97060,
},
["Dwarf Male Mask"] = {
97054,
},
["Gnome Female Mask"] = {
97055,
},
["Gnome Male Mask"] = {
97056,
228689,
},
["Goblin Female Mask"] = {
97057,
},
["Goblin Male Mask"] = {
97058,
},
["Human Female Mask"] = {
97059,
},
["Human Male Mask"] = {
97061,
},
["Night Elf Female Mask"] = {
97062,
},
["Night Elf Male Mask"] = {
97063,
},
["Temperament"] = {
97064,
98958,
},
["Shatter Artifact"] = {
97065,
},
["Seeping Venom"] = {
97079,
99130,
},
["Cursed Portal"] = {
97081,
},
["Anachronos Vision Initialize"] = {
97090,
},
["Scary Tiki Mask"] = {
97095,
100315,
},
["Orc Female Mask"] = {
97096,
},
["Orc Male Mask"] = {
97097,
228687,
},
["Venom Totem Beam Center"] = {
97098,
},
["Ruby Rides Vehicle"] = {
97101,
},
["Ruby's Treat"] = {
97102,
},
["Tauren Female Mask"] = {
97107,
},
["Tauren Male Mask"] = {
97108,
},
["Troll Female Mask"] = {
97109,
},
["Troll Male Mask"] = {
97111,
},
["Undead Female Mask"] = {
97112,
},
["Undead Male Mask"] = {
97113,
},
["Worgen Female Mask"] = {
97115,
470377,
},
["Worgen Male Mask"] = {
97116,
},
["Egg Satchel"] = {
97118,
98924,
98955,
99264,
},
["Venom Shield"] = {
97122,
},
["Fire Attacker Portal"] = {
97124,
},
["Molten Feather"] = {
97128,
98734,
98761,
},
["Big Scary Pumpkin Mask"] = {
97133,
},
["Scary Witch Hat"] = {
97134,
},
["Children's Costume Aura"] = {
97135,
},
["Scary Pumpkin Mask"] = {
97144,
},
["Murloc Female Mask"] = {
97150,
},
["Call Spirit"] = {
97152,
},
["Clean Up Stink Bomb Quest Credit"] = {
97157,
},
["Murloc Male Mask"] = {
97159,
},
["Naga Female Mask"] = {
97162,
},
["Naga Male Mask"] = {
97163,
},
["Ogre Female Mask"] = {
97165,
},
["Ogre Male Mask"] = {
97166,
},
["Vrykul Female Mask"] = {
97167,
},
["Fire Revenant Spawn"] = {
97168,
},
["Vrykul Male Mask"] = {
97169,
},
["Deadzone"] = {
97170,
97171,
97600,
101360,
},
["Shadows of Hakkar"] = {
97172,
97173,
},
["Powder Keg TEST"] = {
97175,
},
["Green Gas"] = {
97180,
},
["Spiderweb Filament"] = {
97182,
97196,
98148,
98149,
98153,
98623,
100535,
},
["Cub's Cravings Completion"] = {
97188,
},
["hotfixmejjs5"] = {
97200,
},
["Fiery Web Spin"] = {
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
["Impact Explosion"] = {
97206,
},
["Hovering Animation"] = {
97207,
},
["Hakkar Breaks Free"] = {
97209,
},
["Grimfeather Kill Credit"] = {
97214,
},
["Magma Flow"] = {
97225,
97230,
97234,
374485,
374492,
374500,
374505,
392438,
394337,
394338,
394339,
394343,
394349,
394359,
409270,
409271,
409273,
409275,
},
["Ride Rocketway"] = {
97227,
},
["Call the Flock"] = {
97240,
100841,
100846,
100847,
100848,
135585,
135587,
135588,
135589,
135590,
135591,
},
["Quill of the Bird-Queen"] = {
97241,
97324,
100893,
},
["Call the Flock: Summon Goldwing Hawk"] = {
97242,
},
["Molten Stomp"] = {
97243,
337556,
338367,
},
["Call the Flock: Fly"] = {
97249,
},
["Soul Shield"] = {
97250,
157017,
231388,
232761,
352994,
},
["Summon Anachronos"] = {
97251,
},
["Summon Time Watcher"] = {
97257,
},
["New Class Passive Resource Transform"] = {
97263,
},
["Centered"] = {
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
["Concussive Stomp"] = {
97282,
102306,
223206,
},
["Shade Visual"] = {
97285,
},
["Otherworldly Presence"] = {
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
["Summon Twisted Spirit"] = {
97297,
97302,
},
["Lava Spit"] = {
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
["Summon Amani Kidnapper"] = {
97316,
},
["Plucked"] = {
97318,
177132,
},
["Drain Spirit Essence"] = {
97321,
},
["[DND] Ring"] = {
97322,
98383,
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
["Unstable Flame Shield"] = {
97329,
97333,
},
["Unstable Flame Shield Visual"] = {
97331,
},
["Lesser Priest Mask"] = {
97332,
},
["Cauldron Neutralizer"] = {
97337,
},
["Guild Champion"] = {
97340,
97341,
},
["HMC - Test Spell"] = {
97343,
},
["Intense Winds"] = {
97344,
},
["Treants Aflame"] = {
97345,
},
["Consuming Winds"] = {
97346,
},
["Orcish Orphan in Control"] = {
97353,
},
["Flameward Hippogryph"] = {
97359,
},
["4.1 - ZG Event - FL/Bam - Summon Venoxis - Force Cast"] = {
97365,
},
["Summon Consuming Winds"] = {
97366,
},
["4.1 - ZG Event - FL/Bam - Summon Venoxis - Gossip Trigger"] = {
97367,
},
["Spider Attack"] = {
97369,
},
["Rocketway Quest Credit"] = {
97376,
},
["Signal to Lady Sylvanas"] = {
97381,
},
["Signal to Lady Sylvanas 2"] = {
97382,
},
["Signal to Ambassador Sunsorrow"] = {
97384,
},
["Crush Herbs"] = {
97386,
97603,
},
["Hitch Horse"] = {
97390,
},
["War Party Hitching Post"] = {
97394,
},
["Use Hitching Post"] = {
97401,
},
["Hitching Post Horse"] = {
97402,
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
["Brittle Barrier"] = {
97417,
},
["Ride Greedy Kobold"] = {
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
["Summon Greedy Kobold"] = {
97423,
},
["Kilnara Hover"] = {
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
["Pureblood Fire Hawk"] = {
97493,
},
["Felfire Hawk"] = {
97501,
},
["Refreshing Stream"] = {
97502,
97505,
},
["Cinderweb Cocoon"] = {
97503,
97535,
97539,
},
["Super Short Ejection Delay"] = {
97504,
},
["[DND] 4.1 - ZG Event - Flight"] = {
97506,
98026,
},
["Boiling Poison Bolt"] = {
97515,
},
["Blessing of Aessina"] = {
97517,
},
["Summon Captured Hyjal Druid"] = {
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
["Nalorakk Abilities"] = {
97531,
},
["Cinderweb Cocoon Damage"] = {
97532,
},
["Boss Emote Anachronos 07"] = {
97533,
},
["Ping Azeroth"] = {
97534,
},
["Lava Shower"] = {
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
["Azeroth Burning"] = {
97546,
},
["Summon Azeroth Burning"] = {
97548,
},
["Talk/Say"] = {
97553,
},
["Use Fool's Gold"] = {
97554,
},
["Fool's Gold"] = {
97555,
473841,
473857,
473883,
473885,
},
["Corrupted Fire Hawk"] = {
97560,
},
["Summon Shadow Warden"] = {
97561,
100541,
100542,
100543,
100544,
},
["Boss Emote Anachronos 08"] = {
97563,
},
["Warden Chain Trap"] = {
97564,
},
["Chain Trap"] = {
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
["Kobold Candle Flame"] = {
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
["Handle State"] = {
97577,
},
["Reverse Cast Mirror Image II"] = {
97578,
},
["Ping Camera Target"] = {
97580,
},
["Savage Raptor"] = {
97581,
},
["4.1 - ZG Event - Bravo Company Tech"] = {
97582,
},
["Bwemba Broadcast"] = {
97585,
},
["Warden's Chains"] = {
97586,
97607,
97991,
97994,
97996,
},
["Holding Nozdormu's Staff"] = {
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
["Spirit Warrior's Gaze"] = {
97597,
},
["Halo"] = {
97598,
120517,
120644,
120692,
120696,
157762,
157795,
161172,
390964,
390971,
449840,
453094,
},
["Alpha Self"] = {
97606,
},
["[DND] 4.1 - ZG Event - FL/Bam - Sick Dwarf"] = {
97608,
},
["Signal to Despawn Orphan"] = {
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
["Summon Pyrachnis"] = {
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
["Blood Worms"] = {
97627,
97628,
97630,
},
["[DND] 4.1 - ZG Evet - Cat Hunter Spawn Check"] = {
97632,
},
["Summon Tarecgosa"] = {
97633,
98201,
99808,
99871,
100013,
},
["Winterspring Cub"] = {
97638,
},
["Ride Vehicle - Seat 2"] = {
97641,
},
["Sweeping Winds"] = {
97647,
97648,
97824,
97826,
172343,
309418,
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
["Burned"] = {
97664,
156404,
},
["Completion Aura"] = {
97669,
},
["Enchanted Salve"] = {
97670,
},
["Conclusion Timer Aura"] = {
97677,
},
["Flame Cat Form"] = {
97678,
},
["Flame Scorpion Form"] = {
97679,
},
["Force Cast Summon Orphan (A)"] = {
97680,
},
["Force Cast Summon Orphan (H)"] = {
97683,
},
["Force of Flame"] = {
97684,
},
["Summon Amani Lynx"] = {
97686,
},
["Flash Freeze Targeting"] = {
97693,
},
["Periodic Ping Aura"] = {
97695,
},
["Ring Out Achievement"] = {
97696,
97697,
},
["Volcano Smoke"] = {
97699,
},
["Rage of Ragnaros"] = {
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
["Timeless Eye"] = {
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
190186,
},
["Flashback Screen Effect"] = {
97715,
},
["Summon Arygos"] = {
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
["Flame Protection Rune"] = {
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
["Summon Unbound Flamerager"] = {
97733,
},
["Summon Unbound Flamerager Aura"] = {
97734,
},
["Unstable Core"] = {
97735,
360334,
360452,
360453,
360458,
362214,
362216,
369404,
1230601,
1231244,
1231250,
1231251,
1231252,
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
["Spiritual Guidance"] = {
97749,
1250818,
1293772,
1293784,
},
["Solar Empowerment"] = {
97752,
211089,
292663,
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
["Molten Splash"] = {
97774,
97775,
},
["Lashtail Hatchling"] = {
97779,
},
["Flare Gun"] = {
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
["Solar Core Explosion"] = {
97820,
},
["Void-Touched"] = {
97821,
177303,
277754,
281184,
299171,
313198,
313228,
426298,
1264426,
1312027,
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
["Fiery Claws"] = {
97884,
99002,
},
["Central Flame Protection Shield"] = {
97885,
},
["Protecting Elderlimb"] = {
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
["Summon Fireborn Destruction"] = {
97935,
},
["[DND] Bwemba Root"] = {
97936,
},
["Deathwing Transform"] = {
97939,
401539,
},
["Arygos Transform"] = {
97940,
},
["Tower Fire"] = {
97943,
97944,
},
["4.1 - ZG Event - Bwemba Says - Location [DND]"] = {
97946,
},
["4.1 - ZG Event - Bwemba Says - Location (Bunny)[DND]"] = {
97947,
},
["Return Flag"] = {
97952,
},
["Entangling Net"] = {
97955,
97959,
97961,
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
["Thermal Vent Pulse"] = {
97963,
97966,
97968,
98579,
98586,
98835,
101851,
},
["Thermal Vent"] = {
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
101849,
101850,
462679,
},
["Glory of the Zandalari"] = {
97969,
97970,
97971,
97972,
},
["Sanctify"] = {
97973,
97974,
192158,
192163,
192206,
192307,
215457,
382536,
382538,
},
["The Sanctuary Must Not Fall: Summon Malorne"] = {
97976,
},
["Blessing of Zandalar"] = {
97977,
},
["Enable Tower Assault Unit Frame"] = {
97982,
},
["Tectonic Plating"] = {
97987,
},
["Minor Quake"] = {
97988,
},
["Suicide (No Log, Very Bloody, No Red State)"] = {
97997,
},
["Periodic Bloody Explosion Self Fear Suicide"] = {
97998,
},
["Wicked Web Sparkle"] = {
97999,
},
["Ancestral Call"] = {
98000,
274738,
302904,
303075,
},
["Flame Spout"] = {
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
330753,
},
["Grom'gol Defender"] = {
98004,
98005,
98009,
98011,
98012,
98013,
98022,
98470,
},
["Sigil of Flame"] = {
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
["Spirit Link Totem"] = {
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
["Volcanic Birth"] = {
98010,
99570,
},
["Sigil of Frost"] = {
98015,
},
["Spirit Link"] = {
98017,
98020,
98021,
110548,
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
398337,
},
["Sigil of Death"] = {
98018,
},
["Sigil Shatter"] = {
98024,
98028,
98037,
98039,
},
["See Kalecgos"] = {
98029,
},
["Drink Magma"] = {
98034,
},
["Shower of Flame"] = {
98036,
248358,
},
["Forlorn Spire Assault Credit"] = {
98041,
},
["Flame of Life"] = {
98045,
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
["Flame Injection"] = {
98054,
98059,
},
["Emergency Extraction Initialize"] = {
98061,
},
["Smoldering Roots"] = {
98064,
98078,
100643,
100658,
},
["Ping 01"] = {
98074,
},
["Legs"] = {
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
["Planty Destruction"] = {
98103,
},
["Summon Portal 00 (MAIN)"] = {
98105,
},
["Lylagar's Breath"] = {
98106,
98107,
98110,
98111,
},
["Summon Portal 01"] = {
98113,
},
["Summon Acorn"] = {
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
["Summon Fragment of Rhyolith"] = {
98135,
98136,
},
["Javelin Breach"] = {
98137,
98139,
99077,
99078,
99101,
99198,
},
["Twilight Beam"] = {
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
["Supplicant Channel"] = {
98141,
},
["Summon Fire Lasher"] = {
98144,
98212,
98220,
98298,
},
["[DND] 4.1 - ZG Event - Bwemba Float Aura"] = {
98145,
},
["Summon Rock Elementals"] = {
98146,
},
["Summon Wisp"] = {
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
["Magma Trap"] = {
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
["Magma Trap Eruption"] = {
98175,
},
["Create Rat Cover"] = {
98177,
},
["Create Rat"] = {
98178,
},
["Throw Rat"] = {
98181,
128806,
148092,
411630,
411814,
},
["Summon Lava Burster"] = {
98182,
},
["Summon Firekin"] = {
98183,
},
["Summon Firekin Aura"] = {
98184,
},
["Flamewave"] = {
98185,
98205,
98206,
98210,
100992,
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
["Magmolia Pollen"] = {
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
["Amani Battle Bear"] = {
98204,
},
["Has Rat"] = {
98208,
},
["Summon Bomb Bunny"] = {
98209,
},
["Purple Siphon"] = {
98213,
},
["Purple Lightning Periodic"] = {
98215,
},
["Rat Lands"] = {
98216,
},
["Summon Smothervine"] = {
98217,
},
["Summon Bomb LIGHTNING Bunny"] = {
98225,
},
["Balance Bar"] = {
98226,
},
["Toss Offhand Weapon Aside"] = {
98227,
},
["Bomb Pulse Visual"] = {
98230,
},
["Bomb Pulse"] = {
98231,
},
["Head Explode"] = {
98233,
98235,
},
["Taunt Nearest Attacker"] = {
98234,
},
["Rat Lure"] = {
98238,
},
["Blood Frenzy"] = {
98239,
143440,
143442,
144067,
156093,
156094,
156100,
160227,
198388,
203961,
203962,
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
269093,
277592,
278901,
317672,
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
1270875,
1295071,
1331311,
1331312,
},
["Shadow Explosion"] = {
98240,
118756,
156280,
184234,
204961,
208257,
273086,
442465,
},
["Pounce Rat"] = {
98241,
},
["Rat Munch"] = {
98242,
},
["Smothering Grasp: Ride Vehicle"] = {
98243,
},
["Smothering Grasp"] = {
98244,
98246,
},
["Legendary Concentration"] = {
98245,
},
["Smothering Submerge"] = {
98248,
},
["Volcano Base"] = {
98250,
},
["Ride Vehicle (Bypass Immunities)"] = {
98251,
},
["Epic Concentration"] = {
98252,
},
["Rare Concentration"] = {
98253,
},
["Uncommon Concentration"] = {
98254,
},
["Boss Emote Kalecgos 03"] = {
98257,
98692,
},
["The Bitter Pill"] = {
98261,
},
["Lava Tube"] = {
98265,
},
["Summon Tarecgosa Deathbed"] = {
98267,
},
["Burning Hunger"] = {
98268,
98283,
98284,
99200,
196432,
364454,
},
["Tarecgosa Immolation"] = {
98271,
98425,
},
["Tarecgosa's Attack"] = {
98273,
},
["Force Worgen Altered Form"] = {
98274,
},
["Bomb Explosion Pulse"] = {
98278,
},
["Amani Power"] = {
98279,
98308,
},
["Call o' da Raptor"] = {
98280,
98281,
},
["Tiny Rend"] = {
98282,
},
["Tiny Dash"] = {
98292,
},
["Summon Subterranean Magma Worm"] = {
98294,
},
["Bubbling"] = {
98296,
300407,
420507,
},
["Summon Avrilla"] = {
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
["Line of Fire"] = {
98315,
98316,
},
["Head Explode: Bloody Meat"] = {
98328,
},
["Molten Seed"] = {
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
["See Cub Sparkles"] = {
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
["Wild Barrage"] = {
98369,
98370,
98371,
100995,
100996,
},
["Summon Revived Tree"] = {
98372,
},
["Summon Bunny Force Cast"] = {
98373,
},
["Scorpion Form"] = {
98379,
},
["Orphan's Ice Cream"] = {
98381,
},
["Wrapped!"] = {
98384,
},
["Form Controller"] = {
98386,
},
["At One Phase Aura"] = {
98389,
},
["Clump Check"] = {
98399,
143430,
147126,
147130,
},
["Volcano Eruption"] = {
98400,
98402,
},
["Summon Charhound"] = {
98401,
455476,
},
["Acorn Growth"] = {
98403,
},
["Elemental Ice Cream 1"] = {
98404,
},
["Severed Azurefin Head"] = {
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
["Dragon Essence"] = {
98437,
},
["Essence of Tarecgosa"] = {
98439,
100169,
},
["[DND] Generate Threat"] = {
98442,
},
["Fiery Cyclone"] = {
98443,
},
["Vrykul Drinking Horn"] = {
98444,
},
["Trapped in Amber"] = {
98445,
},
["Haunted War Drum"] = {
98447,
98556,
},
["Searing Seeds"] = {
98450,
},
["Burning Orbs"] = {
98451,
98565,
},
["Volcanic Fire"] = {
98462,
98463,
},
["Burning Acid"] = {
98471,
99647,
99934,
99974,
165669,
260021,
},
["Burning Speed"] = {
98473,
99414,
},
["Flame Scythe"] = {
98474,
},
["Leaping Flames"] = {
98476,
98535,
101165,
101222,
369939,
370901,
370917,
394917,
403834,
403853,
404308,
404363,
404367,
404368,
404383,
},
["Leashed"] = {
98479,
103169,
111353,
111354,
261806,
},
["Summon Effect Vehicle"] = {
98480,
},
["Shield: Arcane Blue"] = {
98481,
},
["Initial Banish"] = {
98482,
},
["Qualifying Aura"] = {
98486,
},
["Tarecgosa intro Triggered Script"] = {
98487,
},
["Heated Volcano"] = {
98493,
},
["Meteor Explosion"] = {
98508,
98529,
98817,
},
["Tholo's Thermometer"] = {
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
["Molten Inferno"] = {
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
["Collapsing Rock"] = {
98524,
127256,
},
["Meteor Warning"] = {
98525,
},
["Capture Point Flag Visual - Horde Controlled"] = {
98527,
},
["Extinct Turtle Shell"] = {
98533,
},
["Meteor Burn"] = {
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
["Use Haunted War Drum"] = {
98547,
},
["Summon Spark of Rhyolith"] = {
98552,
98553,
},
["Capture Point Flag Visual - Neutral"] = {
98554,
},
["Capture Point Flag - Neutral State"] = {
98555,
},
["Summon Armor Fragment"] = {
98557,
98558,
},
["Ancient Amber"] = {
98560,
},
["Alignment Initialize"] = {
98563,
},
["Generic Quest Invisibility Detection 18"] = {
98564,
},
["Vrykyl Drinking Horn"] = {
98569,
},
["Pterrordax Hatchling"] = {
98571,
98576,
98577,
98582,
262800,
262819,
265945,
},
["Burning Orb"] = {
98583,
98584,
},
["Voodoo Figurine"] = {
98587,
98588,
},
["Summon Anren"] = {
98590,
},
["Elemental Backwards Death"] = {
98591,
},
["Gather Netherwing Essence"] = {
98592,
},
["Infernal Rage"] = {
98596,
1231256,
},
["Alignment Skybox Effect"] = {
98599,
},
["Kalecgos Casting"] = {
98603,
},
["Clone Transform Prep"] = {
98604,
},
["Protecting Thisalee"] = {
98613,
},
["Protecting Tholo and Anren"] = {
98614,
},
["Mark Location"] = {
98616,
},
["Web Fling"] = {
98618,
},
["Wings of Flame"] = {
98619,
98624,
98630,
170819,
170820,
221844,
},
["Searing Seed"] = {
98620,
},
["Burd Sticker"] = {
98628,
},
["Feather Explosion"] = {
98629,
},
["Burd Sticker Impact"] = {
98633,
},
["Summon Tarecgosa Disc"] = {
98634,
},
["Carry Fire Hawk Egg Cancel"] = {
98637,
},
["Fire Hawk Egg"] = {
98638,
},
["Ember Pool"] = {
98639,
98658,
98659,
98714,
},
["Periodic Grow"] = {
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
["Patch Up Druid"] = {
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
["Hooves of Malorne"] = {
98673,
98674,
},
["The Sanctuary Must Not Fall: Summon Camera"] = {
98677,
},
["Fire Hawk Egg Retrieved"] = {
98680,
},
["Chirping Box"] = {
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
["Sulfuras Smash"] = {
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
["Subdued Seahorse"] = {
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
["Winged Guardian"] = {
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
["Guardian Cub"] = {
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
["Summon Trained Fire Hawk"] = {
98757,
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
["Mauled to Death"] = {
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
["Summon Flamewaker Assassin"] = {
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
["Kalecgos Aspect"] = {
98814,
},
["Boss Emote Arygos 13"] = {
98815,
},
["Marksman's Aim"] = {
98818,
},
["Alignment Completion"] = {
98820,
},
["Locket C: Fandral Transform"] = {
98821,
},
["Deadly Bow"] = {
98822,
},
["Furnace Phase Update"] = {
98825,
},
["Furnace Assault Credit"] = {
98826,
},
["Fire Crow Form"] = {
98827,
},
["Druid of the Flame Form"] = {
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
["Burning Feet"] = {
98837,
},
["Bind Fire Elemental"] = {
98838,
98999,
99044,
269918,
},
["[DND] Scared"] = {
98841,
},
["Immune CC+Stun+Move"] = {
98844,
},
["Drone Hover"] = {
98845,
},
["Web Sling"] = {
98847,
448362,
},
["Glass Fishing Bobber"] = {
98849,
},
["Summon Descend Locale"] = {
98850,
99095,
99437,
},
["Doppelganger"] = {
98852,
98854,
98865,
98866,
},
["Hate Master's Threat List"] = {
98855,
},
["Creeper"] = {
98858,
},
["Base Visual"] = {
98860,
106814,
},
["Rebel Camp Defender - Failed"] = {
98862,
},
["Brushfire"] = {
98868,
98879,
98884,
98885,
428746,
},
["Scorched Ground"] = {
98870,
98871,
131096,
212899,
371504,
371514,
},
["Summon Spinner"] = {
98872,
},
["Lava Wave"] = {
98873,
98928,
229313,
229327,
229328,
229396,
375492,
375501,
375535,
402822,
403543,
403556,
407961,
410821,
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
["Summon Lieutenant"] = {
98878,
},
["Foothold Credit, See Invis, and Phase Switch"] = {
98890,
},
["Magnetic Rod"] = {
98891,
},
["Training Dummy Marker"] = {
98892,
},
["Meteor Rain"] = {
98897,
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
["Fah Jarakk Smoke"] = {
98910,
},
["Daughter of Flame"] = {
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
["Magnetic Charge"] = {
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
["Punisher's Band"] = {
98921,
},
["Flag Druid Tree, Stage 2 Tracking Quest"] = {
98922,
100553,
},
["Pick Up Valstann"] = {
98923,
},
["Switch Hands"] = {
98925,
},
["Kill Valstann"] = {
98926,
},
["Invis"] = {
98929,
137106,
137189,
152540,
186932,
248603,
328120,
1236599,
},
["Ember Flare"] = {
98934,
99859,
},
["Summon Malfurion Stormrage"] = {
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
["Summon General Taldris Moonfall"] = {
98941,
},
["Cosmetic - Polymorph Impact (visual only - very large)"] = {
98942,
},
["Summon Dragon Disc"] = {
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
["Obsidian Spike Eruption"] = {
98947,
98974,
98984,
98986,
},
["Halegosa Transform"] = {
98948,
},
["Splitting Blow"] = {
98951,
98952,
98953,
99012,
},
["Blue Siphon"] = {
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
["Smoldering Rune"] = {
98971,
99055,
},
["Obsidian Devastation"] = {
98973,
98979,
},
["Platform"] = {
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
["Staff Empowerment Beam"] = {
98985,
},
["Summon Obsidian Monstrosity"] = {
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
["Flaming Torment"] = {
99000,
},
["Item - Druid T12 Feral 2P Bonus"] = {
99001,
},
["Tarecgosa Embodiment Beam 00"] = {
99003,
},
["Wings"] = {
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
["Heartfire"] = {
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
["Smokescreen"] = {
99011,
311743,
312715,
411614,
411623,
441640,
445872,
},
["Item - Druid T12 Restoration 2P Bonus"] = {
99013,
},
["Invoke Sons"] = {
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
["Summon Gwen"] = {
99022,
},
["Summon Broll"] = {
99023,
},
["Summon Thassarian"] = {
99024,
192281,
192282,
192283,
222219,
},
["Tarecgosa's Pulse"] = {
99025,
},
["Fireseed"] = {
99026,
},
["Summon Keeshan"] = {
99027,
274917,
},
["Summon Cogspin"] = {
99028,
},
["Summon Fargo"] = {
99030,
},
["Start Foothold Completion Event"] = {
99031,
},
["Summon Brower"] = {
99032,
},
["Tarecgosa's Pulse Aura 00"] = {
99033,
},
["Tarecgosa's Pulse Aura 01"] = {
99034,
},
["Burning Treant"] = {
99035,
},
["Tarecgosa's Pulse 01"] = {
99036,
},
["Magnetic Rod Sparkle"] = {
99037,
},
["Flame"] = {
99039,
99042,
99043,
281978,
430939,
431041,
431089,
431091,
431093,
431100,
431101,
431102,
431109,
431220,
431222,
431224,
431226,
431228,
431230,
431232,
431320,
431340,
431341,
431441,
431477,
432779,
472824,
},
["Animate Magma"] = {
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
["Smoldering Devastation"] = {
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
["Fires of Heaven"] = {
99069,
},
["Item - Paladin T12 Holy 4P Bonus"] = {
99070,
},
["Item - Paladin T12 Protection 2P Bonus"] = {
99074,
},
["Righteous Flames"] = {
99075,
258917,
273140,
},
["Crackling Flame"] = {
99088,
99089,
},
["Flaming Aegis"] = {
99090,
},
["Item - Paladin T12 Protection 4P Bonus"] = {
99091,
},
["Flames of the Faithful"] = {
99092,
},
["Item - Paladin T12 Retribution 2P Bonus"] = {
99093,
},
["Splitting Blow Disarm"] = {
99102,
},
["Summon Green Balloon"] = {
99104,
},
["Cosmetic Javelin"] = {
99106,
},
["Dark Song"] = {
99107,
},
["Chilling Song"] = {
99108,
},
["Peaceful Song"] = {
99109,
},
["Orphan's Green Balloon"] = {
99110,
},
["Item - Paladin T12 Retribution 4P Bonus"] = {
99116,
},
["Green Balloon Signal to Orphan"] = {
99120,
},
["[DND] 4.1 - ZG Evet - Cat Hunter - Abandon Quest"] = {
99121,
},
["Smoldering Strafe"] = {
99122,
99124,
99141,
},
["Burning Ambush"] = {
99127,
},
["Divine Fire"] = {
99131,
99132,
},
["Item - Priest T12 Healer 2P Bonus"] = {
99134,
},
["Item - Priest T12 Healer 4P Bonus"] = {
99135,
},
["Cauterizing Flame"] = {
99136,
99152,
99153,
102129,
166727,
374251,
405068,
405098,
414575,
414576,
414577,
},
["Strafe Bunny"] = {
99140,
},
["Twisting Twilight"] = {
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
["Dark Flames"] = {
99158,
},
["Summon Yellow Balloon"] = {
99159,
},
["Orphan's Yellow Balloon"] = {
99160,
},
["Yellow Balloon Signal to Orphan"] = {
99161,
},
["Summon Horde Balloon"] = {
99162,
},
["Orphan's Horde Balloon"] = {
99163,
},
["Horde Balloon Signal to Orphan"] = {
99164,
},
["Summon Alliance Balloon"] = {
99165,
},
["Orphan's Alliance Balloon"] = {
99166,
},
["Alliance Balloon Signal to Orphan"] = {
99167,
},
["Burning Wounds"] = {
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
["Convalescence of Winds"] = {
99176,
99177,
99178,
99179,
101854,
},
["Summon Convalescence of Winds"] = {
99183,
99184,
},
["Burnt Tree Visual"] = {
99185,
},
["Future on Fire"] = {
99186,
},
["Fiery Devastation"] = {
99187,
},
["Master of Flames"] = {
99188,
},
["Flametide"] = {
99189,
},
["Item - Shaman T12 Restoration 2P Bonus"] = {
99190,
},
["Item - Shaman T12 Restoration 4P Bonus"] = {
99195,
},
["Presence of Tarecgosa"] = {
99197,
},
["Ritual of the Flame"] = {
99199,
99208,
},
["Summon Enabler"] = {
99201,
},
["Taming the Flames"] = {
99202,
},
["100% Threat Reduction"] = {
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
["Stormfire"] = {
99212,
},
["Item - Shaman T12 Enhancement 4P Bonus"] = {
99213,
},
["Molten Meteor"] = {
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
["Fiery Imp"] = {
99221,
},
["Summon Burnt Tree Controller"] = {
99227,
},
["Item - Warlock T12 4P Bonus"] = {
99229,
},
["Item - Warrior T12 DPS 2P Bonus"] = {
99234,
},
["Fiery Attack"] = {
99237,
},
["Item - Warrior T12 DPS 4P Bonus"] = {
99238,
},
["Item - Warrior T12 Protection 2P Bonus"] = {
99239,
},
["Combust"] = {
99240,
},
["Item - Warrior T12 Protection 4P Bonus"] = {
99242,
},
["Druid of the Flames"] = {
99244,
99245,
99246,
},
["Stealing Credit"] = {
99249,
},
["Blaze of Glory"] = {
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
459453,
459469,
459472,
459475,
459586,
460633,
466040,
466042,
467230,
472030,
474193,
1219245,
1248723,
1253416,
1269224,
1269225,
1271943,
1283787,
1316486,
1316487,
1327684,
1327689,
1327693,
1327702,
1327742,
1327748,
1327749,
},
["Tormented"] = {
99257,
99489,
130131,
212178,
246115,
312502,
339901,
350123,
350649,
353429,
356598,
},
["Shards of Torment"] = {
99259,
99260,
},
["Wave of Torment"] = {
99261,
1271743,
},
["Vital Spark"] = {
99262,
},
["Vital Flame"] = {
99263,
1262659,
1263408,
},
["Molten Boulder"] = {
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
["Meteor Crack"] = {
99266,
},
["Living Meteor"] = {
99267,
99268,
99269,
99279,
99317,
100277,
100278,
100911,
},
["Volatile Poison"] = {
99276,
99278,
99280,
412333,
},
["Despawn Shark"] = {
99285,
},
["Offer Blessed Rice Cakes"] = {
99290,
},
["Ragefire"] = {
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
["Feed Silkworm"] = {
99294,
},
["Arcane Binding"] = {
99295,
},
["Combustible"] = {
99296,
},
["Alliance Sub Door Teleport"] = {
99299,
},
["Horde Sub Door Teleport"] = {
99300,
},
["Living Meteor Transform"] = {
99301,
},
["Shatter Door"] = {
99302,
},
["Offer Ribs"] = {
99307,
},
["Cook Ribs"] = {
99309,
},
["Pound Rice"] = {
99314,
},
["Corpse Worm Bait"] = {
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
["Cauterizing Flame Charges"] = {
99326,
},
["Fire Worm Cosmetic"] = {
99327,
},
["Time for Slime: Create Slime Mold"] = {
99328,
},
["Venom Rain"] = {
99333,
},
["Fillet Giant Catfish"] = {
99334,
},
["Pickup Baby Octopus"] = {
99339,
99340,
},
["Cancel Kessel's Elekk"] = {
99341,
},
["Blades of Baloroc"] = {
99342,
},
["Elemental Bonds (Uldum): Summon Controller"] = {
99345,
},
["Inferno Blade"] = {
99350,
},
["Inferno Strike"] = {
99351,
143962,
162322,
174509,
174510,
174511,
269072,
},
["Decimation Blade"] = {
99352,
},
["Decimating Strike"] = {
99353,
309858,
},
["Escargot A Go-Go: Create Snail Cover"] = {
99356,
},
["Escargot A Go-Go: Create Snail"] = {
99357,
},
["Elemental Bonds (Uldum): Power Bar"] = {
99358,
},
["Elemental Bonds (Uldum): Event Trigger Script/Skybox"] = {
99360,
},
["Hungry"] = {
99361,
134667,
142630,
144747,
146498,
152647,
181878,
280037,
280754,
280824,
310204,
312327,
312328,
332787,
333726,
359958,
360408,
427602,
439599,
1287956,
1307054,
},
["Tantrum"] = {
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
260333,
260334,
281936,
281940,
328910,
328929,
355432,
1214254,
1225227,
1259020,
1276165,
},
["Summon Rise Locale 2"] = {
99366,
},
["Lava Worm Trigger Spell"] = {
99367,
},
["Incendiary Soul"] = {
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
["Imprinted"] = {
99389,
99390,
100359,
100360,
},
["Essence of the Blue"] = {
99391,
214653,
},
["Twilight Restoration"] = {
99392,
329414,
339545,
339546,
339547,
1266580,
},
["Burning Blast"] = {
99400,
136925,
221308,
229083,
258714,
465028,
467571,
467572,
472178,
1309651,
},
["Erupting Ice"] = {
99407,
99408,
},
["Leech Venom"] = {
99411,
},
["Elemental Bonds (Uldum): Summon Thrall"] = {
99415,
},
["Grom'gol Defender - Failed"] = {
99420,
},
["Crayfish Catch"] = {
99424,
},
["Crayfish Ride Aura"] = {
99425,
},
["Incendiary Cloud"] = {
99426,
99427,
},
["Display Young Ironjaw"] = {
99429,
},
["Feed Squirky"] = {
99431,
},
["Burnout"] = {
99432,
100399,
100412,
214141,
220280,
282041,
298571,
299085,
303899,
373087,
373614,
375801,
375802,
426897,
1271177,
1271335,
},
["Essence of the Green"] = {
99433,
},
["Fisherman's Hat State"] = {
99434,
},
["Grimnur's Bait"] = {
99435,
},
["Cancel Grimnur's Bait"] = {
99436,
},
["Fillet Blind Cavefish"] = {
99438,
},
["Eternal Elementium Handguards"] = {
99440,
},
["Holy Flame Gauntlets"] = {
99441,
},
["Dragonfire Gloves"] = {
99443,
},
["Gloves of Unforgiving Flame"] = {
99445,
},
["Clutches of Evil"] = {
99446,
},
["Heavenly Gloves of the Moon"] = {
99447,
},
["Grips of Altered Reality"] = {
99448,
},
["Don Tayo's Inferno Mittens"] = {
99449,
},
["Cancel Crayfish Catch"] = {
99451,
99466,
},
["Warboots of Mighty Lords"] = {
99452,
},
["Mirrored Boots"] = {
99453,
},
["Emberforged Elementium Boots"] = {
99454,
},
["Earthen Scale Sabatons"] = {
99455,
},
["Footwraps of Quenched Fire"] = {
99456,
},
["Treads of the Craft"] = {
99457,
},
["Ethereal Footfalls"] = {
99458,
},
["Endless Dream Walkers"] = {
99459,
},
["Boots of the Black Flame"] = {
99460,
},
["Blazing Power"] = {
99461,
99462,
100532,
100636,
},
["Boiling Spatter"] = {
99463,
},
["Molting"] = {
99464,
99465,
99504,
100836,
100839,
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
["Create Gnomish Bait-o-Matic"] = {
99474,
},
["4.1 - ZG Event - Abandon Quest 01 [DND]"] = {
99475,
},
["The Widow's Kiss"] = {
99476,
99506,
},
["Offer Rations"] = {
99479,
},
["Sleep (Ultra-High Priority)"] = {
99480,
},
["Return Portal"] = {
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
["Pickup Chicken"] = {
99486,
99487,
},
["Nexus Phase Shift"] = {
99488,
},
["Frost Beam"] = {
99490,
170520,
191555,
232279,
},
["Beer Delivery"] = {
99491,
},
["Cancel Beer Delivery"] = {
99492,
},
["Cancel Beer Delivery (targeted)"] = {
99493,
},
["Shadow Beam"] = {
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
["Sparkle"] = {
99495,
274744,
296259,
354839,
},
["Summon Beam Stalker"] = {
99499,
99501,
220654,
},
["Open Mulgore Pine Cone"] = {
99500,
},
["Raise Lava"] = {
99503,
},
["Molten Feather Cosmetic"] = {
99507,
},
["Throw Frog"] = {
99508,
332533,
332537,
346389,
},
["Simulate Alliance Presence"] = {
99511,
},
["Bake Mulgore Spice Bread"] = {
99512,
},
["[DND] Throw Frog - Credit"] = {
99513,
},
["Grind Corn"] = {
99514,
},
["Countdown"] = {
99515,
99516,
99517,
99518,
99519,
133933,
322436,
338309,
342689,
342891,
344162,
344163,
344164,
363644,
382003,
394884,
417579,
439894,
468946,
468947,
468948,
468951,
468953,
},
["Pick Perfect Potatoes"] = {
99520,
},
["Select Savory Spices"] = {
99521,
},
["Find Fresh Fish"] = {
99522,
},
["Find Fresh Fowl"] = {
99523,
},
["[DND] Give Frog"] = {
99524,
},
["[DND] Give Decoy Kit"] = {
99525,
},
["Blazing Power Summon"] = {
99528,
},
["Incindiary Cloud Summon"] = {
99529,
},
["Vicious Hide Cloak"] = {
99535,
},
["Vicious Fur Cloak"] = {
99536,
},
["Vicious Embersilk Cape"] = {
99537,
},
["Summon Lava Jet"] = {
99538,
},
["Vicious Sapphire Ring"] = {
99539,
},
["Vicious Amberjewel Band"] = {
99540,
},
["Vicious Ruby Signet"] = {
99541,
},
["Vicious Sapphire Necklace"] = {
99542,
},
["Vicious Amberjewel Pendant"] = {
99543,
},
["Vicious Ruby Choker"] = {
99544,
},
["Blazing Talon Initiate Transform"] = {
99550,
100350,
},
["Lava Jet"] = {
99552,
},
["Summon Lava Jets"] = {
99555,
},
["Druids' Portal"] = {
99556,
99664,
},
["Teleport into Firelands"] = {
99557,
100056,
},
["Meteoric Impact"] = {
99558,
},
["Twilight Prison"] = {
99561,
},
["Cosmetic Fire Portal"] = {
99564,
},
["Blazing Power Prevention Aura"] = {
99565,
},
["Molten Eruption"] = {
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
306788,
306789,
306794,
306820,
306898,
306899,
306900,
307205,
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
},
["Timeless Orb Creation Effect"] = {
99577,
},
["Cenarion Hatchling"] = {
99578,
},
["Molten Bolt"] = {
99579,
},
["Spewed Molten"] = {
99583,
99584,
},
["Flame Seed"] = {
99587,
99588,
99589,
424504,
424505,
424507,
},
["Permission"] = {
99594,
306614,
306671,
306674,
},
["Alysrazor Anim Replacement Set"] = {
99595,
},
["Burning Attraction"] = {
99598,
99599,
99614,
},
["Summon Fire Elementals"] = {
99600,
99601,
225168,
225170,
225176,
225177,
},
["Alysrazor Run Loop"] = {
99604,
},
["Molten Volley"] = {
99611,
},
["Reflection of the Moon"] = {
99619,
},
["Phoenix Down"] = {
99620,
99738,
},
["Flintlocke's Woodchucker"] = {
99621,
99623,
100587,
},
["Flintlocke's Woodchucker (DND)"] = {
99622,
},
["Squirrel Sights"] = {
99624,
},
["Timeless Orb Beam"] = {
99627,
101026,
},
["Thrall's Water Aura"] = {
99628,
},
["Reckless Leap"] = {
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
1283244,
1283247,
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
["Reactive Flames"] = {
99649,
99650,
},
["Brainsplinter"] = {
99652,
},
["Masterwork Elementium Spellblade"] = {
99653,
},
["Lightforged Elementium Hammer"] = {
99654,
},
["Elementium-Edged Scalper"] = {
99655,
},
["Pyrium Spellward"] = {
99656,
},
["Unbreakable Guardian"] = {
99657,
},
["Masterwork Elementium Deathblade"] = {
99658,
},
["Mushroom Chair"] = {
99659,
},
["Witch-Hunter's Harvester"] = {
99660,
},
["Elemental Bonds (Vashj'ir): Summon Thrall (Event A)"] = {
99661,
},
["Teleport to Regrowth from Firelands"] = {
99662,
},
["Hyjal Bear Cub"] = {
99663,
101673,
},
["Elemental Bonds (Vashj'ir): Summon Varian (Event A)"] = {
99665,
},
["Elemental Bonds (Vashj'ir): Generic Swim Anim Overrides"] = {
99666,
},
["Crimson Lasher"] = {
99668,
},
["Tarecgosa Teleport"] = {
99670,
},
["Fire Hawk Exit Blackout"] = {
99672,
},
["Return Teleport to The Furnace"] = {
99673,
},
["Return to the Furnace"] = {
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
["Doomhammer"] = {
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
["Roiling Tides"] = {
99688,
286680,
},
["Rescue Aggra"] = {
99689,
},
["Dinner Time"] = {
99693,
99694,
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
["Kneel to the Flame!"] = {
99705,
},
["Loose Magic"] = {
99709,
99941,
},
["Portal to Coldarra"] = {
99710,
},
["Sessile"] = {
99716,
237939,
},
["Summon Voracious Hatchling"] = {
99723,
100363,
},
["Jump-to"] = {
99724,
99726,
},
["Flame Seeds"] = {
99727,
99728,
99729,
},
["Mylune's Call"] = {
99732,
100155,
},
["Blazing Broodmother Cosmetic"] = {
99734,
},
["Firelands Object Channel"] = {
99750,
},
["Ritual of Flames"] = {
99751,
99759,
316087,
316090,
316092,
},
["Flames of the Firehawk"] = {
99752,
99762,
99802,
99804,
},
["Blazing Buffet"] = {
99756,
99757,
},
["Little Wickerman"] = {
99767,
},
["Boss Emote Tarecgosa 04"] = {
99774,
},
["Imminent Death"] = {
99781,
},
["Fiery Vortex"] = {
99793,
99794,
},
["Fandral's Flame"] = {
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
["Spellflame"] = {
99807,
99809,
134234,
134235,
},
["Flame Pincers"] = {
99811,
99812,
100768,
100769,
},
["Destroy Clones"] = {
99815,
99873,
},
["Fiery Tornado"] = {
99816,
99817,
},
["Rain of Flame"] = {
99818,
100154,
},
["Magic Reflux"] = {
99819,
},
["Mylune's Call - Summon Creature"] = {
99820,
},
["Too Hot To Handle"] = {
99821,
},
["Limb Rip"] = {
99832,
},
["Throw Crystal Prison Trap"] = {
99836,
},
["Crystal Prison Trap Effect"] = {
99837,
},
["Throw Immolation Trap"] = {
99839,
},
["Magma Rupture"] = {
99840,
99841,
99842,
100003,
},
["Blazing Claw"] = {
99843,
99844,
},
["Cosmetic - Chains (Felbeast)"] = {
99858,
},
["From the Murky Depths"] = {
99866,
},
["Lava Fire Ring"] = {
99870,
},
["Fuse"] = {
99875,
140896,
228795,
228820,
228821,
389878,
1264332,
1264335,
},
["Cinderweb Filament"] = {
99879,
},
["Summon Alexstrasza"] = {
99880,
399759,
},
["Summon Nozdormu"] = {
99883,
},
["Distant Flame"] = {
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
["Get It Off!"] = {
99906,
99909,
},
["Crimson Kiss"] = {
99910,
99911,
},
["Unbreakable Shell"] = {
99913,
},
["Caber Toss"] = {
99915,
193346,
203689,
400788,
400796,
},
["Ignite Elemental"] = {
99916,
},
["Blazing Flame"] = {
99917,
99918,
},
["Alysrazor Energy Full"] = {
99920,
},
["Ignited"] = {
99922,
1214181,
},
["Blazing Talon Clawshaper Transform"] = {
99923,
},
["Blazing Talon Transform Removal"] = {
99924,
},
["Full Power"] = {
99925,
207972,
207973,
207974,
207975,
207976,
207977,
},
["Bobbing for Apples"] = {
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
["Jagged Tear"] = {
99936,
99937,
280569,
},
["Caber Impact"] = {
99938,
193347,
203688,
},
["Overburn"] = {
99939,
99940,
99942,
},
["Ground Break"] = {
99944,
},
["Face Rage"] = {
99945,
99947,
99948,
100129,
},
["Shadow Gate"] = {
99946,
99953,
},
["Summon Shadow Gate"] = {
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
["Cinderweb Egg Hatch"] = {
99967,
},
["Squashling Costume"] = {
99976,
},
["Baneling"] = {
99982,
131650,
},
["Elemental Bonds (Deepholm): Summon Thrall (Event D)"] = {
99983,
},
["Slightly Warm Pincers"] = {
99984,
99987,
},
["Trampoline"] = {
99985,
},
["Spear Target"] = {
99988,
},
["Volatile Burst"] = {
99990,
287564,
290043,
334161,
341198,
345680,
1215156,
1215193,
},
["Writhing Injection"] = {
99991,
},
["Cinder Web"] = {
99992,
99994,
100017,
},
["Fiery Blood"] = {
99993,
137976,
},
["Cinder Web Prevention"] = {
99995,
},
["Smoldering Aura"] = {
99997,
464532,
},
["Groundfire"] = {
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
["Summon Cinderweb Spiderlings"] = {
100009,
},
["Adopt A Puppy"] = {
100018,
},
["Adopt 10 Puppies"] = {
100019,
},
["Perky Bite"] = {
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
["Alysra's Razor"] = {
100029,
100038,
},
["Test Spell"] = {
100037,
162734,
164003,
182100,
198406,
199342,
242495,
263441,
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
["Fiery Web Silk"] = {
100048,
},
["Summon Baneling"] = {
100053,
100054,
},
["Web Door"] = {
100062,
},
["Frenzied Devotion"] = {
100064,
},
["Hyjal Bear Cub Bounce Effect"] = {
100067,
},
["Molten Barrage"] = {
100069,
100070,
100071,
100072,
100073,
100074,
100075,
121181,
121182,
138651,
150474,
150475,
150682,
166817,
166818,
166820,
166821,
167053,
457503,
457525,
457526,
457562,
},
["Left-Side Smack"] = {
100076,
100090,
},
["Right-Side Smack"] = {
100078,
100091,
},
["Head Bonk"] = {
100080,
100089,
},
["Tickle"] = {
100082,
100092,
},
["Knockback Right"] = {
100084,
},
["Knockback Left"] = {
100085,
},
["Knockback Forward"] = {
100086,
281171,
},
["Knockback Back"] = {
100087,
462804,
},
["Generic Dummy Cast"] = {
100088,
},
["Fire It Up!"] = {
100093,
},
["Fieroblast"] = {
100094,
101223,
},
["Fieroclast Barrage"] = {
100095,
},
["Summon Smouldering Hatchling"] = {
100096,
},
["Molten Egg Trash Call"] = {
100097,
100098,
},
["Alysrazor Cosmetic Egg Xplosion"] = {
100099,
},
["Ricket's Magnetic Fireball"] = {
100100,
},
["Tormented by Flame"] = {
100102,
100247,
},
["Furious Slash"] = {
100130,
187342,
202539,
221170,
231824,
},
["Fiery Torment"] = {
100136,
100797,
100799,
100802,
},
["Aggro Demon Creator"] = {
100142,
135995,
},
["Intense Flame"] = {
100144,
100150,
},
["Smouldering Roots"] = {
100146,
100555,
100556,
100559,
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
["Blessing of the Stonemother"] = {
100152,
},
["Blazing Stomp"] = {
100156,
205828,
205829,
},
["Molten Power"] = {
100157,
100158,
},
["Tarecgosa Whisper 00"] = {
100159,
},
["Burning Torment"] = {
100165,
100166,
136071,
136072,
136073,
136074,
326792,
326796,
},
["Wary"] = {
100167,
172662,
172705,
193448,
354061,
},
["Elemental Bonds (Deepholm): Summon Therazane Controller"] = {
100168,
},
["World In Flames"] = {
100171,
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
},
["Flamewake"] = {
100191,
},
["Tauren Form"] = {
100200,
},
["Summon Creeping Inferno"] = {
100220,
},
["Creeping Inferno"] = {
100221,
100222,
100223,
100237,
},
["Creeping Inferno Master Aura"] = {
100224,
},
["Path of Earth"] = {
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
["Cancel Form"] = {
100236,
},
["Magma Trap Vulnerability"] = {
100238,
},
["Stand Anim w/ No Variants - low priority"] = {
100241,
},
["Shapeshift"] = {
100242,
100937,
182519,
},
["Teleport Player to NEXUS LEGENDARY"] = {
100244,
},
["Branch of Nordrassil Boss Cosmetic"] = {
100255,
},
["Fire Torrent"] = {
100262,
100264,
100267,
1265992,
},
["Shell Spin"] = {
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
["Melt"] = {
100265,
155223,
155224,
155225,
372538,
1235402,
1269376,
},
["Legendary Dummy Cast"] = {
100266,
},
["Teleport to Abyssal Breach"] = {
100268,
},
["Blessed Defender of Nordrassil"] = {
100274,
100275,
100276,
100298,
100325,
},
["Pumped Up Aura"] = {
100309,
},
["Transform (Malfurion)"] = {
100310,
},
["Transform (Hamuul)"] = {
100311,
},
["Legs Submerge"] = {
100312,
},
["Elemental Bonds (Vashj'ir): Summon Hydrius (Opening)"] = {
100313,
},
["Elemental Bonds (Vashj'ir): Summon Hydrius Controller"] = {
100314,
},
["Magical Mage Hat"] = {
100320,
},
["Fancy Top Hat"] = {
100321,
},
["Pumped Up"] = {
100322,
155665,
},
["Molten Fixation"] = {
100324,
},
["Branch of Nordrassil Win Cosmetic"] = {
100326,
},
["Create Caster Legendary Phase 1"] = {
100327,
},
["Feline Familiar"] = {
100330,
},
["Sparkle Hands"] = {
100331,
145496,
},
["Vicious War Steed"] = {
100332,
},
["Vicious War Wolf"] = {
100333,
},
["Igneous Depths Area Credit"] = {
100334,
},
["Interact With Rune 7"] = {
100338,
},
["Interact With Rune 8"] = {
100339,
},
["Activate Spawner"] = {
100341,
},
["Draw Out Firelord"] = {
100342,
100344,
100345,
},
["Festive Song"] = {
100343,
100348,
},
["Legs Heal"] = {
100346,
},
["Blessed Defender of Nordrassil Cancel"] = {
100347,
},
["Suppress Immediate Regen"] = {
100364,
},
["Bountiful Food"] = {
100365,
100374,
100376,
100379,
},
["Elemental Bonds (Deepholm): Thrall Stone Explosion A"] = {
100366,
},
["Bountiful Drink"] = {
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
["Summon Moonwell"] = {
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
["Blessing of the Moonwell"] = {
100403,
},
["[DND] Fireball"] = {
100404,
100405,
},
["Stabilized"] = {
100410,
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
["Burning Motivation"] = {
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
["Flaming Cleave"] = {
100431,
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
["Superheated"] = {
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
["Sulfuras"] = {
100455,
100456,
},
["Disciplinary Action"] = {
100457,
1256562,
1256631,
},
["Aggro Closest"] = {
100462,
},
["Dull Pyreshell Focus"] = {
100463,
},
["Dull Rhyolite Focus"] = {
100464,
},
["Dull Chitinous Focus"] = {
100465,
},
["Dull Emberstone Focus"] = {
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
["Place Dull Rhyolite Focus"] = {
100475,
},
["Breadth of Frost Summon"] = {
100476,
},
["Transform: Charged Rhyolite Focus"] = {
100477,
},
["Breadth of Frost"] = {
100478,
100479,
100503,
100567,
},
["Thrall's Fire Aura"] = {
100480,
},
["Charged Rhyolite Focus"] = {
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
["Place Dull Emberstone Focus"] = {
100488,
},
["Place Dull Chitinous Focus"] = {
100489,
},
["Malfurion's Seed"] = {
100490,
},
["Place Dull Pyreshell Focus"] = {
100491,
},
["Elemental Bonds (Firelands): Summon Thrall (Flesh)"] = {
100492,
},
["Nature's Splendor"] = {
100494,
320668,
392288,
},
["Magma Flare"] = {
100495,
},
["Transform: Charged Emberstone Focus"] = {
100496,
},
["Transform: Charged Pyreshell Focus"] = {
100497,
},
["Transform: Charged Chitinous Focus"] = {
100498,
},
["Charged Emberstone Focus"] = {
100499,
},
["Charged Pyreshell Focus"] = {
100500,
},
["Charged Chitinous Focus"] = {
100501,
},
["Summon Eerie Spider"] = {
100504,
100624,
100760,
100788,
},
["Malfurion's Gift"] = {
100507,
},
["Teleport to Firelands"] = {
100508,
},
["Teleport to Uldum"] = {
100509,
},
["Summon Seed of the Sentinel Tree"] = {
100510,
},
["Spider Invisibility 1"] = {
100512,
},
["Pyroclasm"] = {
100515,
156937,
256109,
257234,
269650,
269651,
1231014,
},
["Create Emberstone Fragment"] = {
100518,
},
["Create Pyreshell Fragment"] = {
100519,
},
["Create Chitinous Fragment"] = {
100520,
},
["Teleport to Hyjal"] = {
100523,
243908,
},
["Searing Strikes"] = {
100525,
},
["Blistering Wound"] = {
100526,
},
["Furious"] = {
100527,
103846,
288015,
358265,
1266326,
},
["Open Fire Portal"] = {
100528,
101067,
101068,
101069,
},
["Fencing the Goods Credit"] = {
100529,
},
["Summon Druid of the Talon"] = {
100530,
},
["Summon Skylord Omnuron"] = {
100533,
},
["Summon Thisalee Crow"] = {
100534,
158095,
158098,
158218,
},
["Elemental Bonds (Uldum): Summon Aggra's Whirling Vortex"] = {
100539,
},
["Summon Saynna Stormrunner"] = {
100540,
},
["Summon Wardens"] = {
100545,
},
["Forcecast Summon Wardens"] = {
100547,
},
["Sacrifice to the Flame"] = {
100557,
100558,
},
["Elemental Bonds (Firelands): Summon Aggra"] = {
100560,
},
["Remove Smouldering Roots"] = {
100561,
},
["Cosmetic NPC Death Effect"] = {
100564,
},
["Fandral Transform"] = {
100565,
},
["Feline Familar's Broom"] = {
100568,
368797,
},
["Bilious Brew Breath"] = {
100569,
193581,
},
["Alysrazor Start Spell"] = {
100570,
},
["Summon Elderlimb"] = {
100571,
},
["Summon Ancient Hyjal Protector"] = {
100572,
100573,
100574,
},
["Forlorn Spire Camera Blackout"] = {
100575,
},
["Lil' Tarecgosa"] = {
100576,
},
["Shop Around Credit"] = {
100578,
},
["Cosmetic Earthquake"] = {
100582,
},
["Royal Scribe's Satchel"] = {
100583,
},
["Elemental Bonds (Firelands): Thrall Fire Explosion"] = {
100584,
},
["Luxurious Silk Gem Bag"] = {
100585,
},
["Triple-Reinforced Mining Bag"] = {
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
["Drink Protection Potion"] = {
100597,
},
["Cripple State"] = {
100600,
},
["Summon Ricket"] = {
100601,
297553,
},
["Summon Ricket's Rocket"] = {
100602,
},
["Planting the Sentinel Seed"] = {
100603,
},
["Empower Sulfuras"] = {
100604,
100605,
},
["Empower Sulfuras Visual Missile"] = {
100606,
},
["Ricket's Rocket"] = {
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
["Summon Balloon Child"] = {
100625,
100670,
},
["Empowered Sulfuras"] = {
100628,
},
["Summon Tenaron Stormgrip"] = {
100629,
},
["Flames of Sulfuras"] = {
100630,
},
["Spider Trail State"] = {
100632,
},
["Summon Moonwells"] = {
100637,
100639,
},
["Crushing Flame"] = {
100641,
100659,
},
["Entrapping Roots Summon"] = {
100644,
},
["Enrapping Roots"] = {
100645,
},
["Entrapping Roots"] = {
100646,
100647,
100653,
},
["Lava Line"] = {
100650,
},
["Feeding Frenzy"] = {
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
278529,
279607,
297896,
297897,
298424,
298428,
305915,
384724,
384725,
384764,
388473,
388474,
388954,
455281,
458920,
467137,
1307765,
1307768,
},
["Seed Burst"] = {
100660,
1263876,
},
["Phase Shift: Leyara Confrontation Completion"] = {
100661,
},
["Leyara Confrontation Completion See Invis 28"] = {
100662,
},
["Call Spear"] = {
100663,
},
["Call the Flock: Call Visual"] = {
100665,
},
["Summon Unleashed Void"] = {
100668,
100789,
101379,
},
["Void Explosion"] = {
100669,
100790,
101380,
268686,
276301,
312617,
411352,
442605,
443143,
457031,
1236697,
1236869,
1239776,
1245588,
1245935,
1247164,
1252375,
1258979,
1261223,
1280886,
1281340,
1306968,
},
["Anson's Ritual"] = {
100671,
},
["Dreadflame"] = {
100673,
100675,
100679,
100691,
100692,
100876,
100941,
1254643,
},
["Haunted Box Turnin"] = {
100674,
},
["See QZS 8"] = {
100676,
},
["Gargoyle Form"] = {
100677,
},
["Creepy Crate"] = {
100684,
},
["Calling of the Highborne"] = {
100686,
100862,
100867,
102581,
},
["Extreme-Impact Hole Puncher"] = {
100687,
},
["Whelpling Form"] = {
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
["Parasitic Injection"] = {
100700,
166891,
},
["Summon Cinderweb Broodlings"] = {
100701,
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
["Deluge"] = {
100713,
100757,
126371,
136881,
137087,
137088,
200075,
200076,
378411,
378413,
456262,
},
["Magma Conduit"] = {
100728,
100732,
},
["Defensive Casting"] = {
100742,
},
["Aura of Indomitability"] = {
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
["Blighted Arrows"] = {
100763,
101401,
101547,
101549,
101552,
101567,
101581,
103171,
},
["Gilneas Commendation Writ"] = {
100764,
},
["Bilgewater Commendation Writ"] = {
100765,
},
["Deluge Aura Cancel"] = {
100771,
},
["Trophy Collector"] = {
100775,
},
["Grizzly Trophy"] = {
100776,
},
["Magma Geyser"] = {
100777,
100820,
100858,
100861,
},
["Release The Hounds!"] = {
100778,
},
["Tiger Palm"] = {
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
["Blackout Kick"] = {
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
["Edgar's Ritual"] = {
100792,
},
["Elemental Bonds (Vow): Summon Controller"] = {
100807,
},
["Cleansing Wind"] = {
100816,
100818,
100819,
},
["Impetuous Strike"] = {
100821,
},
["The Vow"] = {
100825,
},
["Endure"] = {
100843,
},
["Stoic"] = {
100844,
},
["Opportune Strike"] = {
100849,
},
["Summon Stunt Double"] = {
100859,
},
["Elemental Bonds (Firelands): Summon Totem Effect"] = {
100860,
},
["Kalecgos Roar"] = {
100863,
},
["Binding Strike"] = {
100864,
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
["Summon Ghoul N"] = {
100894,
},
["Living Meteor Damage Reduction"] = {
100904,
},
["Triggered Living Meteor"] = {
100910,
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
["Sanath's Lightning"] = {
100922,
},
["Summon Ghoul SE"] = {
100923,
},
["Summon Ghoul SW"] = {
100924,
},
["Unleashed Fury"] = {
100931,
190642,
},
["Zul'Aman 4.x Bear Mount Achievement"] = {
100938,
},
["Summon Malfurion (Crow Form)"] = {
100939,
},
["Creepy Crate Attack"] = {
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
["Crate Grip"] = {
100949,
100950,
},
["WoW's 8th Anniversary"] = {
100951,
},
["Malfurion Transform Aura"] = {
100953,
},
["Malfurion Transform Cosmetic"] = {
100954,
},
["Improved Lightning Shield"] = {
100956,
},
["Crate Grip (Signal to Target)"] = {
100958,
},
["Keg Pony"] = {
100959,
100960,
},
["[DND] Landing Result! - Kill Credit"] = {
100962,
},
["Creature Chomp"] = {
100963,
},
["Acorn"] = {
100964,
388485,
},
["Nuts"] = {
100970,
},
["Nut-Crack"] = {
100972,
},
["Nut-Crack Aura"] = {
100973,
},
["Unleashed Flame"] = {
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
["Waves of Longing"] = {
100980,
},
["Summon Fountain"] = {
100988,
},
["Heart Ache"] = {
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
["Quick Shot Bonus!"] = {
101012,
},
["Curling Smoke"] = {
101013,
116362,
},
["Fiery Transformation"] = {
101014,
101064,
101065,
},
["Summon Vortex"] = {
101020,
208554,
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
["Orb Staff Fusion"] = {
101053,
},
["Interacting"] = {
101054,
180999,
189245,
293048,
385007,
403481,
1286677,
},
["See Staff"] = {
101055,
},
["Wrath of Tarecgosa"] = {
101056,
101085,
},
["Generic Quest Invisibility 27 (Vehicle)"] = {
101058,
},
["Seated Reading"] = {
101059,
},
["Throw Staff"] = {
101060,
101061,
},
["Flamefury"] = {
101070,
163273,
},
["Meteoric Flames"] = {
101071,
101072,
},
["Summon Mysterious Stranger"] = {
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
["Warning Flames"] = {
101078,
},
["Summon All the Bad Guys"] = {
101079,
},
["Meteor Smash Birth - Lackey"] = {
101080,
},
["Summon Leyara"] = {
101081,
},
["Meteor Smash Birth - Leyara"] = {
101084,
101481,
},
["Force Player to Summon All the Bad Guys"] = {
101086,
},
["Immobilizing Shadows"] = {
101087,
101116,
},
["Lavalogged"] = {
101088,
},
["Emote State - Dance"] = {
101090,
1224581,
1224641,
1224662,
1224668,
1224670,
1224671,
1224881,
1224915,
1231908,
1233023,
1233951,
},
["Disabled Firelands Teleport"] = {
101094,
},
["Tarecgosa Legendary Aura"] = {
101105,
},
["Dogged Determination"] = {
101111,
},
["Cinderslither Aura"] = {
101112,
},
["Jittery"] = {
101114,
},
["Ashtongue Belch"] = {
101117,
},
["Ragnaros KC"] = {
101118,
},
["Flash of Doubt"] = {
101119,
},
["Magmaspray Belch"] = {
101121,
},
["Fire Druid: Abandon"] = {
101122,
},
["Heart of Ragnaros"] = {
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
["Disarm Player"] = {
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
["Seeds of Doubt"] = {
101152,
},
["Flame Druid Teleport Away"] = {
101153,
},
["Whisper Timer Aura FINAL"] = {
101154,
},
["Veil of Splashing Waters"] = {
101156,
},
["Cosmetic - Closed State"] = {
101160,
},
["Flaming Rune Weapon"] = {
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
["Fiery Shield"] = {
101183,
},
["Leyara's Locket"] = {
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
["Summon Seether"] = {
101194,
},
["Seething Rage"] = {
101195,
297126,
307128,
320702,
320703,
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
391004,
444706,
},
["Reset Portal"] = {
101211,
},
["Stun + Hate"] = {
101224,
},
["Deth Strike"] = {
101226,
},
["Deth Metal"] = {
101227,
101261,
},
["Force Player to Drop Phase"] = {
101232,
108995,
},
["Molten Will"] = {
101255,
},
["Force Player to Start Cutscene"] = {
101256,
108996,
},
["Dwindle"] = {
101259,
},
["To the Staging Area!"] = {
101260,
103582,
},
["Welcome to the Faire!"] = {
101263,
},
["The Sanctuary Must Not Fall: Fail Quest"] = {
101264,
},
["Vicious Gladiator's Twilight Drake"] = {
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
["Magmatoxin"] = {
101302,
},
["See Alysra - Before She's Killed"] = {
101311,
},
["Dual Wield (Active)"] = {
101315,
},
["Bouncing Charge"] = {
101319,
},
["Living Firebolt"] = {
101325,
},
["Chaotic Growth"] = {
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
["Sulphur Cloud"] = {
101331,
101575,
},
["Frost Blades"] = {
101337,
101338,
101339,
},
["Suffocating Prey"] = {
101340,
},
["Spirit's Vengeance Pet Saver"] = {
101349,
},
["Cooling Down"] = {
101357,
101512,
219090,
374399,
398845,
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
268254,
273167,
275710,
305258,
431124,
431126,
431127,
431130,
1248019,
},
["Battle Pet Control Frames"] = {
101373,
},
["Strangled"] = {
101385,
},
["Pyroclastic Charge"] = {
101395,
},
["Replenishing Smoke"] = {
101399,
},
["Signal to Despawn Balloon"] = {
101402,
},
["Burning Frenzy"] = {
101405,
422779,
},
["Saurfang's Revenge"] = {
101406,
101407,
},
["Molten Feather Bar"] = {
101410,
},
["Unholy Shot"] = {
101411,
},
["Searing Webs"] = {
101413,
},
["[dnd] Toss Stink Bomb"] = {
101418,
},
["Detect Quest Invis 4"] = {
101419,
},
["Tahet Imprisoned"] = {
101422,
},
["Brilliant Kaliri"] = {
101424,
},
["[DND] Voodoo Zombie - XX - Death Proc"] = {
101428,
101429,
},
["Drop Target"] = {
101438,
427732,
},
["Meteor Smash Birth - Druid of the Flame"] = {
101480,
},
["Flames of Ascendency"] = {
101482,
},
["Fiery State"] = {
101486,
},
["Web Master"] = {
101489,
},
["Battle Pet Unlock Engine"] = {
101490,
},
["Toxic Presence"] = {
101491,
},
["Summon Splashing Waters"] = {
101492,
},
["Purple Puffer"] = {
101493,
},
["Summon Alysrazor"] = {
101494,
},
["Summon Splashing Waters Visual"] = {
101495,
},
["Aura of Deth'spair"] = {
101497,
},
["Throwing Starfish"] = {
101498,
},
["Cosmetic - Splashing Waters"] = {
101499,
},
["Create Throwing Starfish"] = {
101500,
},
["[DND] Apple Bob - Create Apples"] = {
101507,
},
["The Codex of Xerrath"] = {
101508,
},
["Charged Blows"] = {
101515,
},
["Magnetic Fireball"] = {
101518,
},
["Closing the Portal"] = {
101526,
374408,
419128,
},
["Wisp Shield"] = {
101529,
},
["Disable Stalker Search"] = {
101540,
},
["Flametalon of Alysrazor"] = {
101542,
},
["Flying Serpent Kick"] = {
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
["Spinning Crane Kick"] = {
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
["Dark Succor"] = {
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
["Bounce"] = {
101571,
141140,
141141,
230672,
255463,
271614,
271629,
275458,
308118,
367666,
368648,
432581,
432582,
432600,
1218610,
1257924,
1258409,
1269907,
1269913,
1269947,
1297849,
1299854,
1299855,
},
["Swift Shorestrider"] = {
101573,
},
["Enjoying A Cold One"] = {
101582,
392894,
},
["Prophet of the Flame Transform 01"] = {
101583,
},
["Baleroc Transform"] = {
101584,
},
["Trampoline MII"] = {
101586,
},
["Flarecore"] = {
101588,
101616,
101628,
101927,
101944,
},
["Flare Up"] = {
101589,
203282,
},
["Rewind Time"] = {
101590,
101591,
213220,
244632,
404070,
415562,
},
["Temporal Snapshot"] = {
101592,
101593,
},
["Baine's Totem"] = {
101594,
},
["Drakehide Leg Armor"] = {
101598,
101599,
},
["Throw Totem"] = {
101601,
101602,
101603,
101613,
101614,
101615,
107837,
160853,
},
["Whack!"] = {
101604,
102022,
},
["Prophet of the Flame Transform 02"] = {
101605,
},
["Murkablo"] = {
101606,
},
["Magmaw Invis"] = {
101608,
},
["Whack-a-Gnoll!"] = {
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
["Metal Cleaver"] = {
101630,
},
["Spirit Claw"] = {
101631,
136675,
},
["Harsh Moonlight"] = {
101632,
},
["Explode Small"] = {
101640,
},
["Tarecgosa's Visage"] = {
101641,
407555,
},
["Transcendence"] = {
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
["Explode Big"] = {
101655,
},
["Arcane Vault Sphere"] = {
101667,
},
["Calling the Caravan"] = {
101668,
132286,
},
["Worry"] = {
101678,
},
["Wrong Whack"] = {
101679,
},
["Uncertain Strike"] = {
101680,
122009,
},
["Summon Twister"] = {
101681,
128464,
132670,
},
["Casting Doubt"] = {
101682,
},
["Figments of Longing"] = {
101686,
},
["Throw Huge Rock"] = {
101688,
},
["Throw Enormous Rock"] = {
101689,
},
["Losing Patience"] = {
101691,
},
["Fog of Time"] = {
101694,
},
["Ring Toss"] = {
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
102058,
102431,
109765,
181457,
181458,
181467,
200866,
200889,
200892,
226340,
},
["Darkmoon Monkey"] = {
101733,
},
["Rigid Deepholm Iolite"] = {
101735,
},
["Stormy Deepholm Iolite"] = {
101740,
},
["Sparkling Deepholm Iolite"] = {
101741,
},
["Solid Deepholm Iolite"] = {
101742,
},
["Misty Elven Peridot"] = {
101743,
},
["Piercing Elven Peridot"] = {
101744,
},
["Lightning Elven Peridot"] = {
101745,
},
["Sensei's Elven Peridot"] = {
101746,
},
["Infused Elven Peridot"] = {
101747,
},
["Zen Elven Peridot"] = {
101748,
},
["Balanced Elven Peridot"] = {
101749,
},
["Vivid Elven Peridot"] = {
101750,
},
["Turbid Elven Peridot"] = {
101751,
},
["Radiant Elven Peridot"] = {
101752,
},
["Shattered Elven Peridot"] = {
101753,
},
["Energized Elven Peridot"] = {
101754,
},
["Jagged Elven Peridot"] = {
101755,
},
["Regal Elven Peridot"] = {
101756,
},
["Forceful Elven Peridot"] = {
101757,
},
["Nimble Elven Peridot"] = {
101758,
},
["Puissant Elven Peridot"] = {
101759,
},
["Steady Elven Peridot"] = {
101760,
},
["Deadly Lava Coral"] = {
101761,
},
["Crafty Lava Coral"] = {
101762,
},
["Potent Lava Coral"] = {
101763,
},
["Inscribed Lava Coral"] = {
101764,
},
["Polished Lava Coral"] = {
101765,
},
["Resolute Lava Coral"] = {
101766,
},
["Stalwart Lava Coral"] = {
101767,
},
["Champion's Lava Coral"] = {
101768,
},
["Deft Lava Coral"] = {
101769,
},
["Wicked Lava Coral"] = {
101770,
},
["Reckless Lava Coral"] = {
101771,
},
["Fierce Lava Coral"] = {
101772,
},
["Adept Lava Coral"] = {
101773,
},
["Keen Lava Coral"] = {
101774,
},
["Artful Lava Coral"] = {
101775,
},
["Fine Lava Coral"] = {
101776,
},
["Skillful Lava Coral"] = {
101777,
},
["Lucent Lava Coral"] = {
101778,
},
["Tenuous Lava Coral"] = {
101779,
},
["Willful Lava Coral"] = {
101780,
},
["Splendid Lava Coral"] = {
101781,
},
["Resplendent Lava Coral"] = {
101782,
},
["Glinting Shadow Spinel"] = {
101783,
},
["Accurate Shadow Spinel"] = {
101784,
},
["Veiled Shadow Spinel"] = {
101785,
},
["Retaliating Shadow Spinel"] = {
101786,
},
["Etched Shadow Spinel"] = {
101787,
},
["Mysterious Shadow Spinel"] = {
101788,
},
["Purified Shadow Spinel"] = {
101789,
},
["Shifting Shadow Spinel"] = {
101790,
},
["Guardian's Shadow Spinel"] = {
101791,
},
["Timeless Shadow Spinel"] = {
101792,
},
["Defender's Shadow Spinel"] = {
101793,
},
["Sovereign Shadow Spinel"] = {
101794,
},
["Delicate Queen's Garnet"] = {
101795,
},
["Precise Queen's Garnet"] = {
101796,
},
["Brilliant Queen's Garnet"] = {
101797,
},
["Flashing Queen's Garnet"] = {
101798,
},
["Bold Queen's Garnet"] = {
101799,
},
["Smooth Lightstone"] = {
101800,
},
["Subtle Lightstone"] = {
101801,
},
["Quick Lightstone"] = {
101802,
},
["Fractured Lightstone"] = {
101803,
},
["Mystic Lightstone"] = {
101804,
},
["Tome of Discovery"] = {
101805,
},
["Ground Slam Cosmetic"] = {
101806,
},
["Ring Toss Gossip"] = {
101808,
},
["Spend Token"] = {
101814,
},
["LAVA!"] = {
101818,
},
["Ruthless Gladiator's Twilight Drake"] = {
101821,
},
["Debuff All Resist"] = {
101822,
},
["Whack! Root"] = {
101829,
},
["Aspect Phase Spell"] = {
101830,
},
["Pickup Plump Frog"] = {
101832,
101833,
},
["Molten Axe"] = {
101834,
101836,
},
["[DND] Whack-a-Gnoll Kill Credit"] = {
101835,
},
["Dragon Breath"] = {
101837,
190752,
191773,
},
["Repair Damaged Tonk"] = {
101838,
},
["In Shadow"] = {
101841,
},
["Moonlit"] = {
101842,
101946,
},
["Create Horseshoe"] = {
101845,
},
["Shoe Baby"] = {
101847,
},
["Portal Kill"] = {
101856,
},
["Portal Kill Effect"] = {
101857,
},
["Remove Baby's Old Shoes"] = {
101858,
},
["Shrink Heart"] = {
101860,
101873,
426643,
},
["Mill Exotic Herbs"] = {
101863,
},
["Inscribe Sayge's Fortune"] = {
101868,
},
["Crack Shot!"] = {
101871,
254048,
267022,
},
["Craft Darkmoon Prize"] = {
101874,
},
["Leyara's Final Song"] = {
101875,
101876,
},
["Shoot Miss"] = {
101877,
},
["Heal Injured Carnie"] = {
101883,
},
["Anachronos Vision Music"] = {
101884,
},
["Abominable Crush"] = {
101885,
101886,
},
["Tarecgosa Intro Music"] = {
101887,
},
["Face Kick"] = {
101888,
158665,
199645,
},
["Fire Hawk Bombing Run Song"] = {
101890,
},
["Wail of the Dead"] = {
101891,
192651,
200663,
201686,
224171,
},
["EoE Scene Music"] = {
101892,
},
["Clear Dreadful Aura"] = {
101895,
},
["Foothold Assault Song"] = {
101896,
101897,
},
["Snow Crash"] = {
101907,
219493,
219497,
219520,
387683,
},
["Geist Explosion"] = {
101908,
},
["Summon Strange Snowman"] = {
101909,
},
["Throw Strange Snowman"] = {
101910,
},
["Summon Winter Veil Tree"] = {
101911,
},
["Throw Winter Veil Tree Targeting"] = {
101912,
},
["Glowing Eyes Stalker Visual"] = {
101913,
},
["Emergency Extraction Music"] = {
101914,
},
["Throw Strange Snowman Targeting"] = {
101915,
},
["Alignment Music 01"] = {
101917,
},
["Geist Toss"] = {
101919,
},
["World Mender's Pants"] = {
101920,
},
["Lavaquake Legwraps"] = {
101921,
},
["Dreamwraps of the Light"] = {
101922,
},
["Bracers of Unconquered Power"] = {
101923,
},
["Pyrium Legplates of Purified Evil"] = {
101924,
},
["Unstoppable Destroyer's Legplates"] = {
101925,
},
["Foundations of Courage"] = {
101928,
},
["Soul Redeemer Bracers"] = {
101929,
},
["Music 02 Aura"] = {
101930,
},
["Bracers of Destructive Strength"] = {
101931,
},
["Titanguard Wristplates"] = {
101932,
},
["Leggings of Nature's Champion"] = {
101933,
},
["Deathscale Leggings"] = {
101934,
},
["Bladeshadow Leggings"] = {
101935,
},
["Rended Earth Leggings"] = {
101936,
},
["Bracers of Flowing Serenity"] = {
101937,
},
["Throw Winter Veil Tree"] = {
101938,
},
["Thundering Deathscale Wristguards"] = {
101939,
},
["Bladeshadow Wristguards"] = {
101940,
},
["Bracers of the Hunter-Killer"] = {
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
["Unstable Flare"] = {
101980,
},
["Distortion Bomb"] = {
101983,
101984,
102516,
102652,
},
["Alliance Balloon"] = {
101986,
},
["Mix Moonberry Fizz"] = {
101988,
},
["Horde Balloon"] = {
101989,
260462,
},
["Gossip Create Rifle"] = {
101990,
101991,
},
["Put up Darkmoon Banner"] = {
101992,
},
["Craft Darkmoon Banner"] = {
101993,
},
["Whack! Summon Aura"] = {
101994,
},
["Whack! Summon Gnoll Holder"] = {
101995,
},
["Gnoll Aura - Okay to Hit"] = {
101996,
},
["Summon Darkmoon Banner"] = {
102006,
},
["Molten Barrage Targeting 1"] = {
102023,
},
["Molten Barrage Targeting 2"] = {
102024,
},
["Whack! Summon"] = {
102036,
102043,
102044,
},
["Scorched"] = {
102045,
102056,
102057,
134647,
269943,
318090,
323044,
417518,
1262026,
1262045,
1291384,
1301410,
},
["Bread Frogs"] = {
102050,
},
["Dummy 5.0 Talent"] = {
102052,
},
["Cook Crunchy Frog"] = {
102053,
},
["Frozen Servitor Spawn Missle"] = {
102059,
},
["Putrid Spit"] = {
102063,
},
["Ground Slam Primer"] = {
102117,
},
["Cancel Magic Wings"] = {
102120,
},
["Icy Tomb"] = {
102122,
103248,
103251,
103252,
241276,
},
["Rupture Ground"] = {
102124,
102127,
},
["Teleport to Blue Dragonshrine"] = {
102126,
},
["Ruptured Ground"] = {
102128,
102130,
1270862,
1306124,
1306125,
},
["Erupting Lava"] = {
102131,
394607,
394614,
394616,
394623,
468574,
468615,
},
["Break Armor"] = {
102132,
},
["Whack-a-Gnoll - Gnoll Spawn"] = {
102136,
},
["Whack-a-Gnoll - Player - action bar removed"] = {
102137,
},
["Moonlance"] = {
102149,
102150,
102151,
102152,
},
["Sear Flesh"] = {
102158,
126298,
126301,
},
["Smelt Ghost Iron"] = {
102165,
},
["Smelt Trillium"] = {
102167,
},
["Zen Master Miner"] = {
102168,
},
["Tonk!"] = {
102178,
},
["Rain of Hearts"] = {
102179,
},
["Eyes of the Goddess"] = {
102181,
102248,
102605,
102606,
102608,
},
["Piercing Gaze of Elune"] = {
102182,
102183,
},
["Frozen Servitor Spawn Aura"] = {
102185,
},
["Summon Frozen Servitor"] = {
102187,
},
["Mallet Gossip"] = {
102188,
102189,
},
["Summon Darkmoon Tonk"] = {
102190,
},
["Gossip for Tonk Controller"] = {
102191,
102192,
},
["Moonbolt"] = {
102193,
},
["Phase Shift: Training Master Completion"] = {
102195,
},
["Icy Boulder"] = {
102198,
102199,
102480,
105432,
105433,
107848,
391203,
},
["Arcane Circle"] = {
102206,
},
["Summon Living Air"] = {
102207,
106299,
},
["Choking Perfume"] = {
102208,
102233,
},
["Summon Blood"] = {
102213,
102214,
102215,
102217,
},
["Zen Master Skinner"] = {
102220,
},
["Craft Sparkling 'Gemstone'"] = {
102221,
},
["Searching"] = {
102222,
102223,
102225,
179341,
179343,
179787,
208755,
208765,
215011,
259487,
263249,
265602,
265608,
265609,
265611,
265612,
285910,
289700,
301946,
309513,
312265,
324243,
326881,
327700,
343348,
349924,
383419,
398208,
442126,
1213822,
1225738,
1226635,
1242632,
1268691,
1290260,
1290360,
},
["Death Stun"] = {
102229,
},
["Aggro"] = {
102230,
141183,
240786,
310471,
333432,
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
["Piercing Thorns"] = {
102238,
102239,
415063,
},
["Sweet Lullaby"] = {
102240,
102245,
102247,
},
["Tears of Elune"] = {
102241,
102242,
102243,
102244,
102249,
},
["Grow Visual"] = {
102253,
102255,
},
["Shimmering Strike"] = {
102257,
248494,
},
["Sheen of Elune"] = {
102258,
102259,
},
["Queen's Blade"] = {
102260,
248496,
},
["CPR: Power Bar"] = {
102261,
},
["Compress"] = {
102268,
},
["[DND] Player exits Tonk"] = {
102270,
},
["Electric Shock"] = {
102274,
128100,
131642,
136712,
136713,
136743,
136744,
141404,
240169,
244554,
273296,
275528,
368434,
414010,
414041,
425512,
430234,
430445,
440406,
450902,
450973,
460608,
460609,
1246206,
},
["Tentacle Visual"] = {
102279,
},
["Displacer Beast"] = {
102280,
137452,
},
["Enchanted Reflection"] = {
102284,
102288,
102291,
102293,
102294,
},
["Dark Haze"] = {
102286,
102287,
362399,
362400,
},
["HMC Dummy Effect Vehicle 1"] = {
102290,
},
["Dancing"] = {
102295,
147696,
243089,
305757,
307537,
357452,
454570,
},
["Spawn Throwing Tentacle"] = {
102296,
},
["Dummy Facing Spell"] = {
102298,
},
["Growing"] = {
102299,
128174,
132726,
153937,
295437,
295645,
307265,
341755,
352546,
},
["Frozen Servitor Spawn Disable Aura"] = {
102300,
},
["Tentacle Script"] = {
102302,
},
["CPR: Choking Trigger"] = {
102303,
},
["CPR: Choking Effect"] = {
102304,
},
["Puppet Cross"] = {
102310,
},
["Puppet String"] = {
102312,
102315,
102318,
102319,
102333,
102345,
},
["Air"] = {
102313,
102314,
},
["Gregarious Grell"] = {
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
["Servant of the Queen"] = {
102334,
207357,
207654,
223039,
},
["Earthen Ring Exit"] = {
102336,
},
["Marked!"] = {
102341,
264919,
267359,
275295,
303404,
360365,
385190,
},
["Ironbark"] = {
102342,
},
["Swift Forest Strider"] = {
102346,
},
["Swift Springstrider"] = {
102349,
},
["Swift Lovebird"] = {
102350,
},
["Cenarion Ward"] = {
102351,
102352,
},
["Sand Scarab"] = {
102353,
},
["Mass Entanglement"] = {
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
["Red Ogre Mage Costume"] = {
102362,
},
["Create Crunchy Frog"] = {
102363,
},
["Blessing of the Bronze Dragonflight"] = {
102364,
247100,
412830,
},
["Spurious Sarcophagus"] = {
102365,
},
["Mist-Touched Leather"] = {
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
["Orchard Fire"] = {
102372,
},
["Spit Cider"] = {
102375,
},
["Temporal Blast"] = {
102381,
177092,
257645,
393031,
395023,
418202,
436345,
436696,
},
["Fruit Bowl"] = {
102386,
102426,
134299,
},
["Darkmoon Quest Abandon"] = {
102391,
},
["Mulgore Quest Abandon"] = {
102392,
},
["Carry Keg (TEMP)"] = {
102402,
},
["Force Reaction Sparring Trainees"] = {
102403,
},
["Place Keg"] = {
102404,
},
["Perfume Bottle"] = {
102408,
},
["Dark Moonlight"] = {
102414,
474658,
},
["Gold Bowl"] = {
102415,
},
["Read Scroll of the Summer Flame"] = {
102419,
},
["Read Scroll of the Autumn Breeze"] = {
102423,
},
["Read Scroll of the Spring Shower"] = {
102424,
},
["Read Scroll of the Silver Mist"] = {
102425,
},
["Force Reaction Jaomin Po"] = {
102429,
},
["Frozen Servitor Spawn Disable Effect"] = {
102443,
},
["Summon Master Li Fei"] = {
102445,
},
["Forcecast Summon Master Li Fei"] = {
102446,
},
["Cave of Scrolls Credit"] = {
102447,
},
["Save Nectarbreeze Farmer"] = {
102451,
},
["Hammer of Reckoning"] = {
102453,
102454,
204939,
204940,
},
["Portal Status: Active"] = {
102456,
},
["Portal Status: Shutting Down"] = {
102457,
},
["Summon Hozu Chief"] = {
102459,
},
["Summon Hozu Chief Assistant 1"] = {
102461,
},
["Summon Hozu Chief Assistant 2"] = {
102462,
},
["Blades of Ice"] = {
102467,
102468,
102476,
178420,
178421,
178423,
178424,
},
["Fire Cave Fire Visual"] = {
102471,
},
["Lunar Guidance"] = {
102472,
},
["The Art of War Initialize"] = {
102477,
},
["Ice Fling"] = {
102478,
},
["Orchard Survivor Guardian"] = {
102481,
},
["Summon Hozu Chief: Controller"] = {
102487,
},
["White Riding Camel"] = {
102488,
},
["Tyrande Achievement Tracker"] = {
102491,
},
["Orchard Survivor Turn-in"] = {
102492,
},
["Summon Spenny"] = {
102496,
},
["Summon Garrosh"] = {
102497,
120753,
135783,
135857,
173940,
306773,
},
["Fire Crash"] = {
102499,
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
["Blessing of the Red Flame"] = {
102508,
},
["Blessing of the Blue Flame"] = {
102509,
},
["Blessing of the Purple Flame"] = {
102510,
},
["Create Tabard of Conquest"] = {
102512,
102513,
},
["Corrupted Hippogryph"] = {
102514,
},
["Fire Crash Phase Shift"] = {
102515,
},
["Summon Mishka"] = {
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
["Hourglass Suppression"] = {
102534,
},
["HMC Dummy Effect Vehicle 2"] = {
102536,
},
["CPR: Kill Credit"] = {
102537,
},
["Tyrande Achievement Fail"] = {
102539,
},
["Demon: Enemy Spotted"] = {
102540,
},
["Track Master Helpful Auras"] = {
102541,
},
["Tyrande Achievement Spell"] = {
102542,
},
["Incarnation: Avatar of Ashamane"] = {
102543,
252071,
},
["CPR Target: Choking Aura"] = {
102549,
},
["Root Thrall"] = {
102550,
},
["Grab Orange"] = {
102553,
},
["Holding Orange"] = {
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
["Incarnation: Guardian of Ursoc"] = {
102558,
394786,
},
["Incarnation: Chosen of Elune"] = {
102560,
184747,
390414,
394013,
},
["Demon Grip"] = {
102561,
105720,
},
["Teleport to Entrance"] = {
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
["One-Inch Punch"] = {
102568,
113833,
},
["Infinite Breath"] = {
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
["Clone Master Health"] = {
102571,
},
["Nazgrim Shake Camera"] = {
102575,
},
["Nazgrim Remove See Invis 10"] = {
102577,
},
["Teleport to Ruby Dragonshrine"] = {
102579,
247886,
},
["Chains of Frost"] = {
102582,
},
["Fiery Explosion Periodic Aura"] = {
102584,
},
["Ban Taunts A Mogu"] = {
102587,
},
["Hand of Frost"] = {
102593,
288412,
288414,
288416,
288419,
288434,
288569,
288676,
1262769,
1262935,
1262981,
1263249,
1263263,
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
["Scroll of the Summer Flame Text"] = {
102617,
},
["Scroll of the Autumn Breeze Text"] = {
102618,
},
["Scroll of the Spring Shower Text"] = {
102619,
},
["Scroll of the Silver Mist Text"] = {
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
["Holy Wall"] = {
102629,
},
["Blessing of Huo"] = {
102630,
},
["Summon Undead Ship 01"] = {
102631,
},
["Summon Spirit of Fire"] = {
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
["Mod Aura Vision, Holiday 1"] = {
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
["Summon Fizztrap"] = {
102656,
},
["Arrow of Time"] = {
102658,
102659,
},
["Rosary of Light"] = {
102660,
102661,
110008,
203691,
},
["Foul Gift"] = {
102662,
102663,
109908,
},
["Varo'then's Brooch"] = {
102664,
102665,
},
["Veil of Lies"] = {
102666,
102667,
},
["Sands of the Hourglass"] = {
102668,
386475,
},
["Stop Training"] = {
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
["Grove Guardians"] = {
102693,
1226140,
},
["Windwool Bandage"] = {
102697,
},
["Heavy Windwool Bandage"] = {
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
["Icy Tomb Removed"] = {
102722,
},
["Bound!"] = {
102723,
1288065,
},
["Unbind"] = {
102724,
},
["Mark of Silence"] = {
102726,
},
["Summon Ship Vehicle"] = {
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
["Curse of the Coy"] = {
102737,
},
["Despawn Zeppelins"] = {
102739,
},
["Strength of Courage"] = {
102740,
102775,
},
["Avoidance of the Snake"] = {
102741,
102778,
},
["Mastery of Nimbleness"] = {
102742,
102776,
},
["Agility of the Tiger"] = {
102743,
102747,
},
["Haste of the Mongoose"] = {
102744,
102745,
102777,
},
["Spirit of Wisdom"] = {
102746,
102780,
},
["Intellect of the Sage"] = {
102748,
102779,
},
["Boss Emote - Garrosh 06"] = {
102753,
},
["Rescue Metzen Credit"] = {
102760,
},
["Boss Emote - Garrosh 07"] = {
102763,
},
["Boss Emote - Fizztrap 08"] = {
102764,
},
["Taunted"] = {
102768,
282477,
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
["Recover Stolen Treats"] = {
102781,
},
["Crack Shot! - State Visual"] = {
102789,
},
["Ursol's Vortex"] = {
102793,
102794,
118283,
127797,
},
["Deathwing's Corruption"] = {
102797,
},
["Over the Deep Blue Initialize"] = {
102798,
},
["Summon Zeppelin"] = {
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
["Summon Zeppelin Jade Forest"] = {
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
["Tentacle Smash"] = {
102848,
},
["Summon Alliance Ship"] = {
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
["Squeeze Lifeless"] = {
102860,
102861,
},
["Update Zone Auras + Boss Whisper"] = {
102863,
},
["To the Faire!"] = {
102864,
},
["Throw Orange"] = {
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
["Summon Boiling Cauldron"] = {
102879,
},
["Boiling Cauldron Threat"] = {
102880,
},
["Cauldron Rope"] = {
102881,
},
["Carefully Collecting"] = {
102883,
},
["Boss Emote - Officer 01"] = {
102884,
},
["Collect Blushleaf Extract"] = {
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
["Fire Breathing"] = {
102910,
102911,
},
["Shroud of Luminosity"] = {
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
["Portal to the Twisting Nether"] = {
102920,
225335,
228648,
},
["Fel Speed"] = {
102922,
},
["Heavy Junkbox"] = {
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
["Demon Grip Root"] = {
102937,
},
["Curse of the Frog"] = {
102938,
109314,
},
["Curse of the Skunk"] = {
102939,
},
["Curse of the Turtle"] = {
102940,
},
["Curse of the Crane"] = {
102941,
},
["Curse of the Crocodile"] = {
102942,
},
["Elder Interaction"] = {
102944,
},
["Shadowcloak Stalker Cosmetic"] = {
102951,
},
["The Rumpus: Summon Combatant"] = {
102952,
},
["In the Rumpus"] = {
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
["Cancel Transforms"] = {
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
["Summon Kiryn"] = {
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
["Seeking Shadows"] = {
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
["Summon Rivett"] = {
102988,
105978,
106232,
113016,
125820,
131002,
},
["Rivett's Jump"] = {
102991,
},
["The Rumpus: Summon Brute"] = {
102993,
},
["Shadow Walk"] = {
102994,
103020,
158783,
158785,
158786,
193595,
355675,
1237880,
},
["Shadow Bore"] = {
102995,
102996,
102997,
},
["Throw Rice"] = {
102998,
},
["Clear Rivett Tracking Quest"] = {
102999,
},
["Staggering Blow"] = {
103000,
166779,
396019,
1259631,
},
["Shadowcloak"] = {
103004,
105915,
110231,
},
["Gorrok Rescue Script"] = {
103007,
},
["Siphoning Shadows"] = {
103013,
103016,
},
["Flag Gorrok Tracking Quest"] = {
103014,
},
["Summon Gorrok"] = {
103015,
105980,
131003,
},
["Shadow Ambusher"] = {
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
["Summon Shokia"] = {
103028,
105981,
125808,
131005,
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
["Darkmoon Turtle"] = {
103074,
},
["Darkmoon Balloon"] = {
103076,
140218,
},
["Rock Jump C"] = {
103077,
},
["Forcecast Rock Jump C"] = {
103078,
},
["Absorb"] = {
103079,
137174,
140564,
180086,
180088,
180089,
211453,
300683,
444458,
458173,
},
["Left Bag Aura"] = {
103080,
},
["Darkmoon Dancing Bear"] = {
103081,
},
["Right Bag Aura"] = {
103082,
},
["Electricity Aura"] = {
103105,
},
["Boss Emote - Unstable Solinoid"] = {
103106,
},
["Summon Solinoid Cluster"] = {
103107,
},
["Cosmetic Rope Beam"] = {
103109,
119901,
119959,
},
["Free the Jinyu"] = {
103115,
},
["Coax the Water Spirit"] = {
103116,
},
["The Great Banquet: Summon Wu's Mug"] = {
103120,
},
["The Great Banquet: Despawn Wu's Mug"] = {
103121,
},
["Catch the Water Spirit"] = {
103124,
},
["Lumpy"] = {
103125,
},
["Filling Barrel"] = {
103126,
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
["Righteous Shear"] = {
103149,
103151,
103161,
},
["Teleport to Playful Spirit Location 1"] = {
103152,
},
["Blushleaf Residue"] = {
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
["Summon Spirit of Water"] = {
103163,
103538,
104017,
105891,
108983,
},
["Tipsy"] = {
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
["Helper's Reindeer"] = {
103170,
},
["Earth's Vengeance"] = {
103173,
103174,
103176,
103177,
103178,
},
["Seeping Shadows"] = {
103175,
103182,
201037,
205014,
205015,
},
["Black Blood of the Earth"] = {
103180,
103785,
103851,
},
["Save Cub"] = {
103181,
},
["Mountain Horse"] = {
103195,
},
["Swift Mountain Horse"] = {
103196,
},
["Summon Makeshift Dynamite"] = {
103205,
},
["An Windfur Companion (Summon)"] = {
103206,
},
["Proximity Risk"] = {
103220,
},
["De-Jadefication"] = {
103224,
},
["Catapult Activation"] = {
103231,
122204,
},
["Summon Fallen Soldier"] = {
103233,
},
["Striking Stare"] = {
103236,
},
["The Debriefing 02: Summon Sully Vehicle"] = {
103237,
},
["The Debriefing 02: Teleport In"] = {
103239,
},
["Alliance Ship"] = {
103240,
},
["Total Obedience"] = {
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
["Icy Tomb Summon Effect"] = {
103249,
},
["Icy Tomb Summon Trigger"] = {
103250,
},
["Assemble Raccoon Cage"] = {
103253,
},
["Thundering Jade"] = {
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
["Sully's Report"] = {
103274,
},
["The Debriefing 02: Assemble Raccoon Cage Effect"] = {
103290,
},
["Shadowcloak Threat Clear"] = {
103319,
},
["Balloon Cart Contents"] = {
103320,
},
["Thundering Jade (effect)"] = {
103323,
},
["Hour of Twilight"] = {
103327,
106174,
106370,
106371,
106389,
},
["Generic Quest Invisibility Detection 20"] = {
103339,
},
["Twilight Shear"] = {
103362,
103363,
103526,
},
["Activate Drone Dispenser"] = {
103366,
},
["Bungie Jump 01"] = {
103367,
},
["Summon Bungie Bunny 01"] = {
103368,
},
["Bungie Beam"] = {
103397,
},
["Center AOI"] = {
103399,
},
["Reverse Cast Bungie Beam"] = {
103401,
},
["Replace Darkmoon Adventurer's Guide"] = {
103413,
},
["Shadow Ambusher Stealth Buff"] = {
103420,
},
["Heroic Defender"] = {
103421,
},
["Rell's Report"] = {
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
["Disrupting Shadows"] = {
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
["Summon Intact Supply Crate"] = {
103446,
},
["Player Summon Supply Crate"] = {
103447,
},
["Generic Quest Invisibility Detection 21"] = {
103458,
},
["Jadefication"] = {
103475,
104147,
104563,
134216,
},
["Examine Jade Statue"] = {
103487,
},
["Resonating Crystal"] = {
103494,
103545,
103640,
},
["Void of the Unmaking"] = {
103521,
103571,
103627,
103946,
104002,
105336,
109187,
110780,
},
["Void Diffusion"] = {
103527,
104031,
106836,
245584,
245585,
249078,
249079,
254615,
254616,
},
["Target Selection"] = {
103528,
},
["Shadowcloak Aggro Check, Stealth"] = {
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
["Danger"] = {
103534,
250391,
257332,
262032,
280756,
305439,
359761,
},
["Trigger Water Spirit Completion"] = {
103535,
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
["Safe"] = {
103541,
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
["Darkmoon Tonk"] = {
103544,
},
["Darkmoon Zeppelin"] = {
103549,
},
["Cleanse Spirit Trigger"] = {
103551,
},
["Summon Admiral Taylor"] = {
103552,
},
["Cleanse Spirit Target"] = {
103553,
},
["Jade Bolt"] = {
103554,
},
["Jade Flay"] = {
103555,
},
["Choking Smoke Bomb"] = {
103558,
103790,
1266593,
1266595,
},
["Interrupt Jade Flay"] = {
103560,
},
["Lesser Blade Barrier"] = {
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
["Yu's Report"] = {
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
["Sea Pony"] = {
103588,
},
["Frozen Servitor Spawn Missle 2"] = {
103589,
},
["Frozen Servitor Spawn Missle 3"] = {
103590,
},
["Summon Bold Karasshi"] = {
103592,
105882,
105899,
113087,
},
["Shoulder Kill Credit"] = {
103593,
},
["Frozen Servitor Spawn Visual"] = {
103595,
},
["Head Kill Credit"] = {
103596,
},
["Purifying Light Targeting"] = {
103600,
},
["Closed!"] = {
103602,
},
["Charm Taylor"] = {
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
["Amber's Report"] = {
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
["Deep Corruption"] = {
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
["Summon Trained Riding Rhino"] = {
103633,
},
["Fusing Vapors"] = {
103635,
103968,
108233,
108235,
},
["Summon Resonating Crystal"] = {
103639,
},
["Goo Splash"] = {
103644,
151052,
151079,
152423,
152693,
152694,
250684,
},
["Purifying Blast"] = {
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
1247922,
},
["Dream Smoke"] = {
103652,
},
["Purified"] = {
103653,
103654,
117235,
122840,
142654,
143523,
144452,
146022,
229279,
310362,
412101,
},
["Summon Lotus Completion Controller"] = {
103659,
},
["Magistrike"] = {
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
["Wave of Virtue"] = {
103676,
103677,
103678,
103680,
103681,
103684,
},
["Wave of Virtue Grow"] = {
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
["Masterful Strike"] = {
103695,
},
["Twin Strike"] = {
103696,
271455,
},
["Jade Witch Summon"] = {
103701,
},
["The Debriefing 01: Summon Leader"] = {
103702,
},
["The Debriefing 01: Force Summon Leader"] = {
103703,
},
["Blood of Go'rath"] = {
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
["Asira Dismount"] = {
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
["Darkmoon Firework"] = {
103740,
},
["Kick Vacant Destroyer"] = {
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
["Twilight Epiphany"] = {
103754,
103755,
},
["Engulfing Twilight"] = {
103762,
},
["Displacement Removal"] = {
103764,
},
["Corrupting Twilight"] = {
103767,
103769,
},
["Corrupting Twilight Targeting"] = {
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
["Corrupting Twilight Grow"] = {
103773,
},
["Twilight"] = {
103774,
103775,
243499,
},
["Wave of Twilight"] = {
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
["Shadowcloak Aggro Check, Base"] = {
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
["Rising Fire"] = {
103813,
103817,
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
["Rising Fire Totem"] = {
103819,
108374,
},
["The Debriefing 04: Force Switch to Seat 1"] = {
103820,
},
["Earthen Vortex"] = {
103821,
104512,
109615,
},
["The Debriefing 04: Force Switch to Seat 2"] = {
103825,
},
["Double Time"] = {
103827,
350517,
358974,
1240213,
1240214,
},
["Warbringer"] = {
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
["Shooting Sully"] = {
103841,
},
["The Debriefing 04: Sully's Unit Frame"] = {
103843,
},
["The Jade Witch update"] = {
103845,
},
["Greater Mysterious Essence"] = {
103847,
},
["Lesser Mysterious Essence"] = {
103848,
},
["The Debriefing 04: Summon 30 Second Timer"] = {
103849,
},
["Create Ethereal Shard"] = {
103850,
},
["The Debriefing 04: Force Hozen Guard Check"] = {
103852,
},
["The Debriefing 04: Summon Hozen Guard, Wander"] = {
103854,
},
["Jade Toss"] = {
103855,
},
["The Debriefing 04: Summon Hozen Guard, Patrol"] = {
103856,
},
["The Debriefing 04: Hozen Guard Check Backup"] = {
103858,
},
["Nova of Jade"] = {
103859,
},
["The Debriefing 04: Spacer Aura 06"] = {
103865,
},
["The Debriefing 04: Summon Barrel"] = {
103867,
},
["Teleport to Black Dragonshrine"] = {
103868,
},
["The Debriefing 04: Summon 35 Second Timer"] = {
103871,
},
["Summon Zin'Jun"] = {
103883,
},
["Empower Staff of Pei-Zhi"] = {
103884,
},
["Staff of Pei-Zhi"] = {
103885,
},
["Rest in Peace"] = {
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
["Torrent of Frost"] = {
103904,
103962,
104050,
104055,
104058,
},
["The Debriefing 04: Summon Hellscream's Vanguard"] = {
103906,
},
["The Debriefing 04: Summon Hozen Guard, Charge Stage 6"] = {
103907,
},
["Summon Jade Witch Cat"] = {
103910,
},
["Ping Zin'Jun 05"] = {
103912,
},
["Strike Fear"] = {
103913,
245231,
},
["Fight Me!"] = {
103920,
400385,
426561,
},
["Kill Icy Tomb"] = {
103921,
},
["Fight Duration"] = {
103925,
},
["Celebration Duration"] = {
103929,
},
["Celebration Drinking!"] = {
103930,
},
["Celebrate!"] = {
103931,
444674,
444676,
},
["Waters of Eternity"] = {
103952,
103954,
},
["Healing Waters"] = {
103956,
164887,
178661,
260874,
303437,
389312,
},
["Felblade"] = {
103966,
203557,
204497,
213241,
213243,
232893,
233710,
236167,
290286,
290287,
290288,
472802,
1225127,
1225130,
},
["Bestow Blood"] = {
103969,
},
["Felburn"] = {
103972,
241262,
},
["Interrupt Ritual Completion"] = {
103975,
},
["Cranial Cooktop"] = {
103977,
103997,
},
["[DND] Spirit Catcher Visual"] = {
103979,
},
["Stance of the Fierce Tiger"] = {
103985,
},
["Ox Cart Guardian Aura"] = {
103986,
},
["Abyssal Flames"] = {
103992,
245208,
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
["Light Scope"] = {
104005,
},
["Push"] = {
104008,
359132,
362166,
1309457,
},
["Break Gong Credit"] = {
104012,
},
["Emote Stun"] = {
104015,
},
["Valid Target"] = {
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
["Lunar Lantern"] = {
104047,
},
["Festival Lantern"] = {
104049,
},
["Target Picker"] = {
104052,
},
["The Debriefing 02: Summon Ambushing Hozen"] = {
104053,
},
["The Debriefing 02: Force Summon Hozen"] = {
104054,
},
["Generic Dummy"] = {
104080,
},
["See Quest Invis 6 (Targeted)"] = {
104087,
},
["Unleashed Staff of Pei-Zhi"] = {
104105,
},
["The Debriefing 03: Summon Socks"] = {
104114,
},
["Release Fire Spirit"] = {
104115,
},
["Forcecast - Unleashed Staff of Pei-Zhi"] = {
104116,
},
["The Debriefing 03: Summon Widow"] = {
104119,
},
["Monkey Wisdom Text"] = {
104126,
},
["Monkey Wisdom"] = {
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
["Inebriating Bite"] = {
104195,
},
["REMOVE Quest Invis 3 (Targeted)"] = {
104196,
},
["Demon Rush"] = {
104205,
188857,
},
["Unit Frame Test"] = {
104212,
},
["Lunar Shot"] = {
104214,
104313,
104688,
423924,
},
["Providing a Toxin Sample"] = {
104215,
},
["Kiryn's Hozu Poison"] = {
104236,
},
["Golden Carp Consomme"] = {
104237,
},
["Throw Kiryn's Poison"] = {
104238,
},
["[DND] Shan Escape"] = {
104241,
},
["Sobering Herb Effect"] = {
104244,
},
["Fish Cake"] = {
104297,
},
["Charbroiled Tiger Steak"] = {
104298,
},
["Eternal Blossom Fish"] = {
104299,
},
["Black Pepper Ribs and Shrimp"] = {
104300,
},
["Sauteed Carrots"] = {
104301,
},
["Valley Stir Fry"] = {
104302,
},
["Sea Mist Rice Noodles"] = {
104303,
},
["Swirling Mist Soup"] = {
104304,
},
["Braised Turtle"] = {
104305,
},
["Mogu Fish Stew"] = {
104306,
},
["Shrimp Dumplings"] = {
104307,
},
["Fire Spirit Salmon"] = {
104308,
},
["Steamed Crab Surprise"] = {
104309,
},
["Wildfowl Roast"] = {
104310,
},
["Twin Fish Platter"] = {
104311,
},
["Chun Tian Spring Rolls"] = {
104312,
},
["Call Dreadstalkers"] = {
104316,
193331,
193332,
196273,
196274,
196281,
334727,
364750,
364751,
464874,
464880,
464881,
474397,
474398,
474399,
},
["Wild Imp"] = {
104317,
215817,
215818,
215819,
279910,
296553,
464894,
1250204,
},
["Eject All Your Passengers"] = {
104321,
104325,
104327,
104328,
104329,
104331,
},
["Psychic Drain"] = {
104322,
104323,
207175,
207412,
},
["Frightened Winds"] = {
104332,
},
["Frightened Winds Aura"] = {
104333,
},
["+9 All Stats"] = {
104335,
},
["Riko's Report"] = {
104342,
104344,
},
["Kiryn's Report"] = {
104343,
},
["Shokia's Report"] = {
104345,
104474,
104475,
},
["Shadow Gaze"] = {
104347,
109391,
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
["Summon Vehicle"] = {
104364,
154609,
207456,
207506,
207574,
207575,
209635,
267258,
267453,
283563,
332712,
339160,
345064,
1250260,
1250261,
1253883,
1286171,
1286186,
1286421,
1286426,
1290930,
1290932,
},
["Scouting Report 02: Summon Kiryn Vehicle"] = {
104365,
},
["Summon Chalky"] = {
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
["Black Blood of Go'rath"] = {
104377,
104378,
},
["Aura of Immolation"] = {
104379,
104387,
357289,
357290,
357291,
},
["Zen Master Cook"] = {
104382,
125322,
},
["Major Dodge"] = {
104385,
},
["Super Intellect"] = {
104389,
},
["Super Armor"] = {
104392,
},
["Darklance"] = {
104394,
},
["Glorious Stats"] = {
104395,
},
["Uplifting Draft"] = {
104396,
109064,
},
["Scouting Report 03: Summon Riko Vehicle"] = {
104399,
},
["Wall of Shadow"] = {
104400,
},
["Greater Protection"] = {
104401,
},
["Superior Critical Strike"] = {
104404,
},
["Greater Precision"] = {
104408,
},
["Blurred Speed"] = {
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
["Pandaren's Step"] = {
104414,
},
["Scouting Report 03: Summon Master"] = {
104415,
},
["Superior Haste"] = {
104417,
},
["Scouting Report 03: Despawn Summons"] = {
104418,
},
["Super Strength"] = {
104419,
},
["Superior Mastery"] = {
104420,
},
["Sobering Splash"] = {
104422,
},
["Windsong"] = {
104423,
104425,
104509,
104510,
125373,
126014,
},
["Jade Spirit"] = {
104427,
104993,
},
["Elemental Force (DND)"] = {
104428,
},
["Elemental Force"] = {
104430,
116616,
154457,
154458,
},
["Acid Rain INVOLUNTARY Ejection Spell"] = {
104431,
},
["Dancing Steel"] = {
104434,
118334,
118335,
120032,
272026,
408975,
408976,
},
["Colossus"] = {
104440,
116631,
},
["Flowing Water (DND)"] = {
104441,
},
["River's Song"] = {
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
["Summon Ji Firepaw"] = {
104450,
105306,
117973,
},
["Scouting Report 04: Summon Shokia Vehicle"] = {
104462,
},
["Throw Star"] = {
104463,
},
["Throwing Star Impact"] = {
104464,
},
["Fel Entrance"] = {
104468,
},
["Scouting Report 04: Despawn Summons"] = {
104469,
},
["Exploded Fish"] = {
104470,
},
["Scouting Report 04: Sniper Rifle Teleport"] = {
104471,
},
["Scouting Report 04: Summon Kiryn"] = {
104472,
},
["Stop Story"] = {
104473,
},
["Scouting Report 04: Force Switch to Seat 1"] = {
104476,
},
["Scouting Report 04: Force Switch to Seat 2"] = {
104477,
},
["Charge Decoder Ring"] = {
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
["Alcoholic Waters"] = {
104495,
},
["Scouting Report 04: Summon Riko"] = {
104505,
},
["Refreshing Water"] = {
104513,
367177,
},
["Darkmoon Pony"] = {
104515,
},
["Seeping Light"] = {
104516,
104528,
},
["Khaz Modan Ram"] = {
104517,
},
["Reverse Cast Rope Beam"] = {
104526,
},
["Poison Blossom"] = {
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
["Death Blossom 09"] = {
104539,
},
["Lava Barrage"] = {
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
["Deliver Drunk Stag"] = {
104542,
},
["Initialize"] = {
104555,
143694,
196755,
217137,
218127,
},
["Ping Bird"] = {
104560,
},
["Windsong (DND)"] = {
104561,
104562,
},
["Give Player Singed Cipher"] = {
104569,
},
["Cosmetic - Skipping Aura"] = {
104570,
},
["Summon Aysa"] = {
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
["Decrypting"] = {
104581,
123542,
123545,
123602,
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
["Call of the Spiritsage"] = {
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
["Happy Critter"] = {
104619,
354102,
},
["Roll Control"] = {
104621,
105036,
105740,
105773,
105777,
},
["Create Merchant's Petition"] = {
104629,
},
["Collect Merchant's Petition"] = {
104644,
},
["Widow Greenpaw Death Sequence"] = {
104656,
},
["[DND] Absorb Wayward Ancestor Trigger"] = {
104659,
},
["Summon Nightwind"] = {
104670,
},
["Dreadlord Debilitator Cosmetic"] = {
104672,
},
["Scouting Report 02: Summon Harmless Raccoon"] = {
104676,
},
["Debilitating Flay"] = {
104678,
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
["Another Round"] = {
104685,
},
["[DND] Wayward Ancestor Transform/Visual"] = {
104689,
},
["Scouting Report 03: Kiryn Transform"] = {
104696,
},
["Maelstrom Shatter"] = {
104698,
},
["Shin Kill Credit"] = {
104701,
},
["[DND] Back to Nature"] = {
104702,
},
["Jinyu Net"] = {
104716,
107355,
},
["Scouting Report 03: Summon Soldier"] = {
104719,
},
["Soldier's Helmet"] = {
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
["Assassin's Gear"] = {
104726,
106283,
136033,
},
["Scouting Report 04: Summon Barrel"] = {
104728,
},
["Summon Peaceful Spirit Beast"] = {
104732,
},
["Aysa Wind Chamber Guardian Aura"] = {
104734,
},
["Herbal Infusion"] = {
104735,
},
["Summon Raging Beast Spirit"] = {
104736,
},
["Throw Spirit Bottle"] = {
104737,
},
["Shooting"] = {
104739,
259174,
386192,
414549,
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
["Demonic Sight"] = {
104746,
186631,
},
["Submerge Mole Machine"] = {
104747,
},
["Forcecast to Master for Aysa See Invis"] = {
104748,
},
["Captain Rufus Hardwick Credit"] = {
104755,
},
["Soul Shard"] = {
104756,
104759,
123171,
224369,
224370,
224372,
247054,
281592,
357275,
},
["Teleport to Emerald Dragonshrine"] = {
104761,
247889,
},
["Phase Shift: Dragon Fight + Normal"] = {
104762,
},
["Teleport to Bronze Dragonshrine"] = {
104764,
},
["The Debriefing 04: Arrow"] = {
104766,
},
["Arcurion Spawn Visual"] = {
104767,
},
["Scouting Report 04: Knock Out Soldier"] = {
104769,
},
["Summon Jian Companion"] = {
104770,
},
["Collar State"] = {
104771,
},
["Unending Resolve"] = {
104773,
173189,
},
["Self Invis Creature"] = {
104775,
},
["Summon Shadow Bunny"] = {
104782,
104866,
104867,
},
["Varo'then's Magical Blade"] = {
104815,
104816,
104817,
104818,
104819,
},
["Embedded Blade"] = {
104820,
104823,
109542,
},
["Magistrike Arc"] = {
104822,
105523,
105524,
},
["Sobering Fire"] = {
104838,
},
["Overpacked Firework"] = {
104855,
},
["Launch Fireworks"] = {
104856,
469308,
},
["[DND] Polymorph Impact Only Visual"] = {
104857,
},
["Wracking Pain Area Effect"] = {
104876,
},
["Boss Emote - Alison Devay 01"] = {
104881,
},
["Shango's Fury"] = {
104888,
},
["Black Blood of Shu'ma"] = {
104894,
110746,
},
["Vile Brew"] = {
104895,
},
["Shadowed Blood of Shu'ma"] = {
104896,
110748,
},
["Crimson Blood of Shu'ma"] = {
104897,
110750,
},
["Acidic Blood of Shu'ma"] = {
104898,
110743,
},
["Captain Ardan Blastbarrel Credit"] = {
104899,
},
["Cobalt Blood of Shu'ma"] = {
104900,
105027,
110747,
},
["Glowing Blood of Shu'ma"] = {
104901,
108221,
110753,
},
["Explosive Lager"] = {
104909,
},
["Blastbarrel Crew Primer"] = {
104910,
},
["Angry Hobgoblin"] = {
104917,
104918,
},
["Pandaren Banquet"] = {
104924,
104958,
105190,
},
["Corrupting Touch"] = {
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
["Meditate"] = {
104946,
104973,
107200,
118697,
119098,
121801,
124416,
125163,
130088,
141923,
260165,
290724,
378446,
},
["Meditate - Stun and Invis"] = {
104947,
104974,
114269,
},
["Sleep Zzz"] = {
104951,
104984,
},
["Dragon Soul Paratrooper Kit"] = {
104953,
105008,
},
["Summon Stealth Bomber 1"] = {
104960,
},
["Fel Drain"] = {
104961,
},
["Red Panda Lasso"] = {
104962,
},
["Summon Stealth Bomber 2"] = {
104966,
},
["Summon Stealth Bomber 3"] = {
104969,
},
["Summon Stealth Bomber 4"] = {
104970,
},
["Red Panda Lassoed"] = {
104971,
},
["Use Standing"] = {
104975,
114246,
123475,
},
["Drunk Red Panda Credit"] = {
104976,
},
["Kneeling"] = {
104978,
105591,
114247,
197227,
259299,
316094,
},
["Summon Candle"] = {
104979,
114248,
291342,
},
["Sit"] = {
104980,
139814,
149278,
149279,
1282505,
},
["Summon Ka Pao"] = {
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
["Water in the Face"] = {
104988,
105142,
105604,
105719,
},
["Wake up"] = {
104992,
105608,
},
["Gift of Sargeras"] = {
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
["Summon Slime"] = {
104999,
105537,
313024,
336359,
373063,
383069,
384834,
437994,
438000,
},
["Summon Elemental"] = {
105000,
135279,
158365,
222149,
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
455814,
},
["Summon Hot Air Balloon"] = {
105002,
},
["Spawning Controller"] = {
105003,
},
["Shatter Fel Crystal"] = {
105004,
},
["Blazing Comet"] = {
105007,
},
["Speak to Shen-zin Su Credit"] = {
105010,
},
["[DND] Cancel Shapeshift and Mounts"] = {
105011,
},
["50% Increased Scale"] = {
105014,
},
["To Bridge Earth and Sky"] = {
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
["Searing Blood"] = {
105033,
108218,
},
["[ph] Undead"] = {
105037,
},
["Nether Tear"] = {
105041,
140138,
140258,
186953,
189891,
},
["Summon Stealth Seat"] = {
105042,
},
["Fel Crystal Switch Glow"] = {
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
["Summon Felhound"] = {
105053,
105054,
148736,
148855,
168023,
170129,
180150,
180213,
224503,
224504,
360610,
},
["Fel Crystal Arc Periodic"] = {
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
["Seething Hate"] = {
105065,
105067,
105069,
444409,
444410,
444466,
},
["Arcane Missile Barrage"] = {
105066,
105068,
},
["Tan-Chao State"] = {
105071,
},
["Hand of Elune"] = {
105072,
109546,
},
["Fel Crystal Arc Meltdown"] = {
105074,
},
["See Quest Invis 7 (Targeted)"] = {
105076,
},
["Fel Crystal Stalker Destruction"] = {
105079,
},
["Generic Ride Aura Seat 1"] = {
105080,
368971,
},
["Lickity Lich"] = {
105086,
},
["Wisdom of the Ages Event Script"] = {
105087,
105660,
},
["Shadow Sampler"] = {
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
["Fire Ale"] = {
105091,
},
["Summon Personal Tan-Chao Bunny"] = {
105092,
},
["Fel Fire Nova"] = {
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
["Meditation Script SEAT 02"] = {
105111,
105271,
114264,
},
["Meditation Mist"] = {
105112,
105272,
105716,
114266,
},
["Meditation: Power Bar"] = {
105113,
105274,
},
["Relax"] = {
105114,
},
["Overseer Moxx Credit"] = {
105116,
},
["Opening the Tan-Chao"] = {
105117,
},
["Fel Crystal Stalker Destroyed"] = {
105119,
},
["Tan-Chao Energize"] = {
105120,
},
["Darkmoon Cub"] = {
105122,
},
["Step Through Time"] = {
105123,
105124,
105425,
105426,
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
["Inferno!"] = {
105141,
335528,
335532,
335538,
335544,
},
["Mirror of Truesight"] = {
105147,
},
["Emerald Mists"] = {
105148,
209251,
},
["Light Challenger's Torch"] = {
105151,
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
["Great Pandaren Banquet"] = {
105193,
105194,
},
["Connector Dead"] = {
105201,
},
["[DND] Spooky Ghost Aura"] = {
105202,
},
["Summon Butterfly 04"] = {
105203,
},
["Drip"] = {
105204,
},
["Zen Master Alchemist"] = {
105208,
},
["Ultraxion Cosmetic"] = {
105211,
109414,
},
["Time Slow"] = {
105214,
},
["Arcane Sphere Passive Periodic"] = {
105217,
},
["Abyssal Flamethrower"] = {
105218,
},
["Summon Night Elf Spy"] = {
105220,
},
["Imbibe"] = {
105222,
341866,
1283164,
1284663,
1284669,
1284670,
1284671,
1292137,
1292138,
1292143,
1292197,
1292201,
1292208,
1293172,
1308956,
},
["Residue"] = {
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
["Green Balloon"] = {
105228,
},
["Yellow Balloon"] = {
105229,
},
["Pounding Headache"] = {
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
["Undying Flame"] = {
105238,
},
["Demon Portal Implosion"] = {
105239,
},
["Absorb Blood"] = {
105241,
105244,
279036,
},
["One Hand Clapping Initialize"] = {
105242,
},
["Summon Fire Wall"] = {
105243,
},
["Totem of Seafaring Primer"] = {
105245,
},
["Pickup Totem of Seafaring"] = {
105246,
},
["Summon Fel Firewall Cosmetic PH"] = {
105247,
},
["Absorbed Blood"] = {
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
["Frozen Tempest"] = {
105256,
213083,
213085,
213130,
213131,
214191,
230330,
278487,
1235656,
1235658,
1235684,
1297738,
1297739,
1297740,
1297749,
1312759,
1312760,
},
["Watery Entrenchment"] = {
105259,
110317,
113836,
},
["Shadow Hunter Urko'jin Credit"] = {
105264,
},
["Ice Wave"] = {
105265,
105314,
111854,
120036,
120037,
},
["[DND] Shan Jitong Transform"] = {
105283,
},
["Shattered Ice"] = {
105289,
396667,
408763,
},
["Summon Hozu Chieftain"] = {
105290,
},
["Cheiftain Strike"] = {
105291,
},
["Captain Cartheron Credit"] = {
105292,
},
["Launch Turnip"] = {
105296,
105511,
105513,
},
["Launch Watermelon"] = {
105301,
105519,
},
["Ji Yuan Guardian Aura"] = {
105305,
},
["Hozu Explosion"] = {
105310,
},
["Crystalline Tether"] = {
105311,
105482,
},
["Crystalline Overload"] = {
105312,
},
["The Mission: Summon Crash Seat"] = {
105319,
},
["Dream Wrath"] = {
105325,
},
["[DND] Cancel Action Bars on Quest Complete"] = {
105326,
},
["Master Shang Xi Guardian Aura"] = {
105329,
},
["Summon Questgiver Bunny"] = {
105330,
},
["Unearth"] = {
105332,
176047,
432262,
},
["Summon Master Shang Xi"] = {
105333,
106623,
126040,
},
["Portal Pull"] = {
105334,
105335,
105339,
105386,
105438,
105531,
},
["Shadows"] = {
105340,
151151,
151152,
173497,
305026,
},
["Hunting Channel"] = {
105353,
},
["Rancher's Lariat"] = {
105355,
105402,
},
["Stag Count"] = {
105356,
},
["Emote State Stun (VH Priority, Force Ground Tier)"] = {
105358,
},
["Breach Armor"] = {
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
["Plate Fly Off Left"] = {
105366,
},
["Lightning Conduit"] = {
105367,
105369,
105371,
105377,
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
["Orchid Barrage"] = {
105368,
},
["Orchid Punch"] = {
105370,
},
["Eject Bomber 1 Passengers"] = {
105372,
},
["Loop"] = {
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
["Collect Trout"] = {
105382,
},
["Orchid Cleansing"] = {
105383,
},
["Plate Fly Off Right"] = {
105384,
},
["Dragon Cleave"] = {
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
["Dragon Pounce"] = {
105398,
},
["Hunting Lock on Fixate"] = {
105399,
},
["Dragon Devour"] = {
105400,
},
["Electrified Oil"] = {
105406,
},
["Recently Shocked (DND)"] = {
105412,
},
["Crocolisk Puke"] = {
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
["Color Combination"] = {
105420,
105435,
105436,
105437,
105439,
105440,
105441,
},
["Mannoroth Finale Animkit"] = {
105422,
},
["Judgments of the Wise"] = {
105424,
105427,
},
["Strip Aura: Staff of Pei-Zhi (Target)"] = {
105428,
},
["Dragon Rake"] = {
105429,
},
["Demon Stun"] = {
105430,
},
["Hatchlings!"] = {
105434,
},
["Enfeebled"] = {
105442,
},
["Blistering Heat"] = {
105444,
105445,
417039,
420950,
420968,
427895,
428358,
428359,
452008,
},
["Place Trap"] = {
105447,
189038,
302587,
319980,
},
["Filling Marmot Hole"] = {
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
["Kick Marmot"] = {
105456,
},
["Anger Marmot"] = {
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
["Fel Fireball Aggro"] = {
105469,
105491,
},
["Launch Extra-Spicy Tofu"] = {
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
["Searing Plasma"] = {
105479,
109379,
},
["Fiery Grip"] = {
105490,
},
["Cancel Fel Fireball Aggro"] = {
105492,
},
["Easy Prey"] = {
105493,
},
["Tracked Lock on Player"] = {
105496,
},
["Windfur Punch"] = {
105497,
},
["Summon Windfur Cyclone"] = {
105498,
},
["Sobering Hearth"] = {
105499,
},
["Zen State"] = {
105501,
1241136,
},
["Summon Miss Fanny"] = {
105508,
115583,
},
["Attack Me Peroth'arn"] = {
105509,
},
["Grasping Tendrils"] = {
105510,
105563,
161559,
161560,
315175,
315176,
330897,
337097,
1282887,
1282889,
},
["Lassoed Red Panda"] = {
105512,
},
["Open Box"] = {
105518,
},
["Rescue Injured Sailor"] = {
105520,
129340,
},
["Endless Frenzy"] = {
105521,
},
["Launch New Friend"] = {
105522,
},
["Fel Quickening"] = {
105526,
},
["Blue Coloring"] = {
105527,
108268,
},
["Cosmetic - Polution Aura 2"] = {
105529,
},
["Cosmetic Roar"] = {
105533,
},
["Fel Fireball Explode"] = {
105538,
},
["Mana Diffusion"] = {
105539,
108228,
110742,
},
["Camouflage End"] = {
105541,
},
["Absorb Fel Energy"] = {
105543,
},
["Fel Decay"] = {
105544,
},
["Fel Addled"] = {
105545,
},
["End Exhausted"] = {
105548,
},
["Spawn Blistering Tentacle"] = {
105549,
},
["Blistering Tentacle Ride Vehicle"] = {
105550,
},
["Spawn Blistering Tentacles"] = {
105551,
},
["Item - Death Knight T13 Blood 2P Bonus"] = {
105552,
},
["Deliver Lotus Seeds"] = {
105553,
},
["Heroic Will"] = {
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
["Zen Alchemist Stone"] = {
105574,
136197,
},
["Mannoroth Achievement Spell"] = {
105576,
},
["Mouthwatering Brew"] = {
105583,
127894,
},
["Summon Inconspicuous Mist"] = {
105584,
},
["Item - Death Knight T13 Blood 4P Bonus"] = {
105587,
},
["Vampiric Brood"] = {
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
["Drunk"] = {
105594,
128800,
174714,
251260,
251712,
252300,
258256,
258871,
262613,
275612,
409892,
1216714,
1216719,
1216720,
1259494,
},
["Begin Dream Sequence"] = {
105597,
},
["Summon Lorewalker Cho"] = {
105598,
120476,
124222,
124377,
},
["Elementium Meteor"] = {
105599,
106242,
},
["Spawning Pool"] = {
105600,
105601,
105603,
424522,
424523,
1258343,
1258384,
1258393,
1258396,
},
["Item - Death Knight T13 DPS 2P Bonus"] = {
105609,
},
["Holy Dissolve Out"] = {
105616,
241547,
245626,
1244042,
1252820,
1283589,
},
["Alchemist's Flask"] = {
105617,
114786,
},
["Fetish Shaman"] = {
105633,
105665,
105666,
},
["Reverse Death (Black Vertex)"] = {
105634,
},
["Return to the Shadows"] = {
105635,
1244601,
1250857,
},
["Corrupted Minions"] = {
105636,
105637,
},
["Item - Death Knight T13 DPS 4P Bonus"] = {
105646,
},
["Runic Mastery"] = {
105647,
229684,
},
["Elementium Bolt"] = {
105651,
},
["Elementium Meteor Summon"] = {
105658,
},
["Psychic Slice"] = {
105671,
108922,
},
["Frightened Winds Offtime Aura"] = {
105678,
},
["Mantid Elixir"] = {
105681,
114755,
},
["Mad Hozen Elixir"] = {
105682,
114754,
},
["Elixir of Weaponry"] = {
105683,
114756,
},
["Elixir of the Rapids"] = {
105684,
114759,
},
["Elixir of Peace"] = {
105685,
114764,
},
["Elixir of Perfection"] = {
105686,
114762,
},
["Elixir of Mirrors"] = {
105687,
114763,
},
["Monk's Elixir"] = {
105688,
114758,
},
["Flask of Spring Blossoms"] = {
105689,
114769,
116539,
},
["Standard of Theramore"] = {
105690,
},
["Flask of the Warm Sun"] = {
105691,
114771,
},
["Flask of Falling Leaves"] = {
105693,
114772,
},
["Flask of the Earth"] = {
105694,
114770,
},
["Flask of Winter's Bite"] = {
105696,
114773,
},
["Virmen's Bite"] = {
105697,
114765,
},
["Potion of the Mountains"] = {
105698,
114753,
},
["Greater Potion of Luck"] = {
105699,
},
["Potion of Focus"] = {
105701,
114782,
},
["Potion of the Jade Serpent"] = {
105702,
114757,
},
["Alchemist's Rejuvenation"] = {
105704,
114751,
},
["Potion of Mogu Power"] = {
105706,
114760,
},
["Darkwater Potion"] = {
105707,
114774,
},
["Inspired"] = {
105710,
133461,
133928,
134116,
134454,
134885,
135077,
135414,
135435,
192943,
224693,
235727,
256539,
301972,
343503,
},
["Presto Warrior"] = {
105711,
},
["Presto Healer"] = {
105712,
},
["Item - Druid T13 Restoration 2P Bonus (Healing Touch and Rejuv)"] = {
105715,
},
["Item - Druid T13 Balance 4P Bonus (Starsurge)"] = {
105717,
},
["Marching Demon React"] = {
105721,
},
["Item - Druid T13 Balance 2P Bonus (Insect Swarm)"] = {
105722,
},
["Elementium Blast"] = {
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
["Item - Hunter T13 2P Bonus (Steady Shot and Cobra Shot)"] = {
105732,
},
["Item - Druid T13 Feral 4P Bonus (Might of Ursoc and Stampede)"] = {
105735,
},
["Might of Ursoc"] = {
105737,
},
["Mass Regeneration"] = {
105739,
},
["Saint's Vigor"] = {
105742,
},
["Item - Paladin T13 Holy 2P Bonus (Avenging Wrath)"] = {
105743,
},
["Item - Paladin T13 Protection 4P Bonus (Divine Guardian)"] = {
105744,
},
["The Onyx Serpent's Shadow"] = {
105745,
},
["Call Drake"] = {
105748,
105749,
105750,
105916,
},
["Shear Wings"] = {
105759,
},
["Easy Prey Cosmetic"] = {
105760,
},
["Easy Prey Summon"] = {
105761,
},
["Sling Derk"] = {
105762,
114249,
},
["Spiritual Stimulus"] = {
105763,
},
["Item - Shaman T13 Restoration 2P Bonus (Mana Tide)"] = {
105764,
},
["Item - Paladin T13 Retribution 2P Bonus (Judgment)"] = {
105765,
},
["Calling of the Highborne Visual"] = {
105766,
},
["Virtuous Empowerment"] = {
105767,
},
["Item - Druid T13 Restoration 4P Bonus (Rejuvenation)"] = {
105770,
},
["Summon Enthralled Forest Prowler"] = {
105772,
107012,
},
["Timeslip"] = {
105776,
105840,
109236,
},
["Despawn Wracking Pain Area"] = {
105778,
},
["Fury of the Ancestors"] = {
105779,
},
["Item - Shaman T13 Elemental 2P Bonus (Elemental Mastery)"] = {
105780,
},
["Gathering Mist"] = {
105781,
105782,
105783,
106234,
},
["Stolen Time"] = {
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
["Summon Mist Horror"] = {
105789,
},
["Item - Mage T13 4P Bonus (Arcane Power, Combustion, and Icy Veins)"] = {
105790,
},
["Time Zone"] = {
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
["Throw Scroll"] = {
105794,
},
["Ultraxion Gauntlet Initialize"] = {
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
["Delayed Judgment"] = {
105801,
},
["Grab Sheep"] = {
105804,
},
["Holy Avenger"] = {
105809,
},
["Summon Shang 01"] = {
105810,
},
["Summon Shang 02"] = {
105811,
},
["Mist Heart"] = {
105815,
},
["Item - Shaman T13 Elemental 4P Bonus (Elemental Overload)"] = {
105816,
},
["Item - Paladin T13 Retribution 4P Bonus (Zealotry)"] = {
105820,
},
["Time Rupture"] = {
105821,
},
["See Quest Invisibility 10"] = {
105822,
},
["Nozdormu's Presence"] = {
105823,
106027,
411076,
411079,
},
["Alexstrasza's Presence"] = {
105825,
106028,
411069,
411071,
412351,
420291,
},
["Temporal Boon"] = {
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
["Superheated Nucleus"] = {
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
["Degenerative Bite"] = {
105841,
105842,
},
["Item - Priest T13 Shadow 2P Bonus (Shadow Word: Death)"] = {
105843,
},
["Item - Priest T13 Shadow 4P Bonus (Shadow Word: Pain)"] = {
105844,
},
["Nuclear Blast"] = {
105845,
105846,
},
["Seal Armor Breach"] = {
105847,
105848,
},
["Item - Rogue T13 2P Bonus (Tricks of the Trade)"] = {
105849,
},
["Purple Coloring"] = {
105850,
},
["Summon Dream Brew"] = {
105852,
},
["Whirl of Blades"] = {
105855,
105856,
105857,
168981,
168982,
168983,
168984,
461817,
461819,
1275176,
},
["Tricks of Time"] = {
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
["Throw Jade"] = {
105868,
115363,
},
["Temporal Maelstrom"] = {
105869,
},
["Holding Jade"] = {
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
["Timewalker"] = {
105877,
},
["Trigger Spirit of Water at Farm"] = {
105881,
},
["Summon Little Lu"] = {
105883,
},
["Summon Sully"] = {
105884,
106179,
107543,
113094,
125965,
},
["Summon Rell"] = {
105885,
119485,
130889,
},
["Despawn All Summons & Update Auras"] = {
105886,
120115,
246352,
},
["Item - Warlock T13 2P Bonus (Haste)"] = {
105888,
},
["Earth Spirit Guardian Aura"] = {
105889,
},
["Summon Spirit of Earth"] = {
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
["Essence of Dreams"] = {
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
["Summon Ki Ki"] = {
105902,
},
["Source of Magic"] = {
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
["Completely Fused"] = {
105904,
},
["Jinyu Prisoner Rope"] = {
105906,
},
["Item - Warrior T13 Arms and Fury 4P Bonus (Colossus Smash)"] = {
105907,
},
["Item - Warrior T13 Protection 2P Bonus (Revenge)"] = {
105908,
},
["Shield of Fury"] = {
105909,
},
["Item - Warrior T13 Protection 4P Bonus (Shield Wall)"] = {
105911,
},
["Drop Jade"] = {
105912,
},
["Shield Fortress"] = {
105914,
},
["Summon Jade Chunk"] = {
105917,
},
["Drop Jade Cover Cast"] = {
105918,
},
["Chronohunter"] = {
105919,
108687,
},
["Item - Hunter T13 4P Bonus (Arcane Shot)"] = {
105921,
},
["Forcecast Shadowcloak Stalker Cosmetic"] = {
105922,
},
["Shadowcloak Illidan Helper"] = {
105923,
},
["Shadowcloak Illidan Stalker Cosmetic"] = {
105924,
},
["Fading Light"] = {
105925,
105926,
109075,
109200,
129378,
405768,
405790,
},
["Faded Into Twilight"] = {
105927,
},
["Ultraxion Normal Realm Cosmetic Cancel"] = {
105928,
},
["Ultraxion Normal Realm Cosmetic"] = {
105929,
},
["Regenerative Blood"] = {
105932,
105934,
105937,
105969,
263933,
277247,
277564,
},
["Summon Elder Lusshan-Om"] = {
105938,
},
["Summon Jinyu Warrior"] = {
105940,
},
["Perch"] = {
105944,
190279,
279916,
},
["Shado-pan Jump"] = {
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
["Waterspeaker's Staff"] = {
105961,
105970,
},
["Initial Timer"] = {
105964,
},
["See Mostrasz in Ravenholdt Cave"] = {
105968,
},
["Summon Staff"] = {
105975,
105976,
120109,
339772,
},
["Summon Flare"] = {
105982,
},
["Fling Staff"] = {
105983,
},
["Timeloop"] = {
105984,
105992,
},
["Speak to the Water"] = {
105991,
106001,
},
["Watery Rift"] = {
105994,
105997,
106000,
},
["See Hozu"] = {
105998,
},
["Throw Goblin Fisher"] = {
105999,
},
["Cosmetic - Splash"] = {
106003,
107021,
},
["Degradation"] = {
106005,
},
["Forcecast Player to Summon Self"] = {
106006,
},
["Summon Flag"] = {
106007,
},
["Mostrasz's Vision"] = {
106015,
},
["Mann's Man: Rescue Hao"] = {
106017,
},
["Throw Scroll Impact"] = {
106018,
},
["Create Jadecrest Basilisk Meat"] = {
106020,
},
["Kalecgos' Presence"] = {
106026,
106029,
},
["Blackout into Ship Cinematic"] = {
106037,
},
["Spellweaver"] = {
106039,
},
["Spellweaving"] = {
106040,
},
["Shado-pan Bow"] = {
106045,
106046,
106171,
106211,
106274,
119054,
119060,
119320,
},
["Teleport All - To Gunship"] = {
106051,
},
["Dynamite Aura"] = {
106052,
},
["Teleport Single - To Deathwing's Back"] = {
106054,
},
["Corrupting Waters"] = {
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
["Summon Fish"] = {
106057,
125640,
130498,
},
["Teleport All - To Maelstrom"] = {
106058,
110758,
},
["Ping Splash"] = {
106059,
},
["Player Summon Fish"] = {
106060,
},
["Infiltrating Ravenholdt"] = {
106067,
136227,
},
["Summon Anduin"] = {
106077,
106176,
113714,
113825,
133981,
133992,
135298,
238700,
242028,
242160,
431921,
439072,
},
["Last Defender of Azeroth"] = {
106080,
106182,
106218,
106224,
106226,
106227,
110327,
129873,
},
["Soothe Spirit"] = {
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
["Summon Ancestor"] = {
106088,
292404,
},
["Play Movie - Deathwing 4"] = {
106090,
},
["Teleport All - To Wyrmrest Base"] = {
106092,
},
["Teleport All - To Wrymrest Summit"] = {
106093,
},
["Teleport Single - To Eye of Eternity"] = {
106094,
},
["Rescue Miner"] = {
106095,
155270,
},
["Hydrolance"] = {
106097,
106098,
106241,
106250,
396904,
396906,
397801,
397888,
},
["Despawn Fish"] = {
106099,
},
["Mist"] = {
106100,
126429,
126430,
126435,
},
["Purify Ling"] = {
106102,
},
["Corrupting Water Burst"] = {
106104,
},
["Corrupted Water Burst"] = {
106105,
},
["Summon Ling"] = {
106107,
},
["Release Doubt"] = {
106112,
},
["Touch of Nothingness"] = {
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
["Summon Ren Whitepaw"] = {
106177,
},
["Summon Lina Whitepaw"] = {
106178,
},
["Summon Amber"] = {
106180,
452843,
452844,
},
["Nazgrim is near"] = {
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
["High Alert"] = {
106198,
182672,
201875,
213980,
216786,
246233,
254769,
386603,
},
["Blood Corruption: Death"] = {
106199,
},
["Blood Corruption: Earth"] = {
106200,
},
["Blood of Deathwing"] = {
106201,
},
["Nazgrim's Axe Swing"] = {
106203,
},
["Kah Kah Kill Credit"] = {
106204,
},
["Summon Cart Driver"] = {
106205,
},
["Forcecast Summon Cart Driver"] = {
106206,
},
["Nazgrim's Axe Chop"] = {
106209,
},
["Cancel Cart Driver See Invis"] = {
106210,
},
["A Close Call"] = {
106212,
109168,
109380,
},
["Blood of Neltharion"] = {
106213,
},
["Shado-pan Gauntlet Cleanup"] = {
106214,
},
["Hydrolance Splash"] = {
106216,
},
["Create Amberfly Wing"] = {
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
["Abandon Nazgrim"] = {
106223,
},
["Nothingness"] = {
106228,
151181,
},
["Spawn Ambusher"] = {
106229,
},
["Spawn Ambusher Aura"] = {
106230,
},
["Summon Corrupt Droplet"] = {
106233,
106762,
121517,
123983,
},
["Eroding Rain"] = {
106236,
106544,
},
["Summon Ravenholdt Stalker"] = {
106237,
},
["Summon Tail"] = {
106239,
106240,
},
["Nazgrim's Grog"] = {
106243,
},
["Alliance Camp Burning Credit"] = {
106245,
},
["Cosmetic - Burning Tent"] = {
106246,
},
["Give Nazgrim's Grog"] = {
106256,
},
["Jade Cart Visual"] = {
106257,
},
["Throw Orange-Painted Turnip"] = {
106263,
106266,
},
["Hydrolance Pulse"] = {
106267,
106319,
},
["Event Initialize"] = {
106268,
},
["Turnip Transform"] = {
106271,
},
["Max Far Clip Plane"] = {
106272,
},
["Claw Mark"] = {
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
["Gathering Muddy Water"] = {
106284,
106318,
},
["Summon Outhouse Hozu"] = {
106285,
},
["RC Ride Outhouse 01"] = {
106288,
},
["Ping Hozu 01"] = {
106289,
},
["Draw Doubt"] = {
106290,
},
["Ping Hozu 02"] = {
106291,
},
["Spill Muddy Water"] = {
106292,
},
["Gather Muddy Water"] = {
106294,
106309,
},
["Ping Hozu 03"] = {
106295,
},
["Ping Hozu 04"] = {
106296,
},
["Tried to Fly"] = {
106297,
109169,
109381,
},
["Teleport Back Timing Aura - Fly"] = {
106298,
109171,
109384,
},
["Deathwing Talk"] = {
106300,
},
["Cosmetic - Applaud"] = {
106301,
},
["Deathwing Roar"] = {
106302,
},
["Ping Hozu KILL"] = {
106303,
},
["Ping Hozu 05"] = {
106305,
},
["Thow Poop"] = {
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
["Throw Methane Bomb"] = {
106323,
},
["Great Minds Drink Alike: Summon Chen"] = {
106324,
},
["Great Minds Drink Alike: Summon Li Li"] = {
106325,
},
["Wash Away"] = {
106329,
106331,
106334,
115575,
220437,
220440,
227783,
227790,
227799,
267973,
289550,
289551,
289553,
289690,
397783,
397785,
},
["Tornado Slam"] = {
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
["Chufa's Battle Armor"] = {
106356,
},
["Unstable Monstrosity"] = {
106372,
106376,
106377,
106378,
106379,
106380,
106381,
106390,
},
["Growing Instability"] = {
106373,
},
["Twilight Instability"] = {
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
["Twilight Eruption"] = {
106388,
},
["Summon Hozu with Fish (forcecast)"] = {
106392,
},
["Maximum Instability"] = {
106395,
},
["Twilight Onslaught"] = {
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
["Ball of Fire"] = {
106413,
106470,
106532,
106533,
106534,
106535,
106721,
113760,
115324,
115325,
164764,
164766,
164767,
164768,
164769,
251742,
376862,
376863,
},
["Fire Flower"] = {
106414,
106547,
106551,
},
["Methane Bomb Triggered Effect"] = {
106416,
},
["Spiritbound"] = {
106418,
214914,
},
["Palm Strike"] = {
106421,
128435,
},
["Quivering Palm"] = {
106422,
},
["Unleash Vibrations"] = {
106423,
},
["Ready Methane Bomb 03"] = {
106424,
},
["Ready Methane Bomb 01"] = {
106426,
},
["Hundred Hand Strike"] = {
106427,
106428,
},
["Tornado Kick"] = {
106433,
106434,
182675,
182677,
196085,
196086,
196087,
},
["Flying Kick"] = {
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
},
["Presto Caster"] = {
106442,
},
["Presto Rogue"] = {
106443,
},
["Ready Methane Bomb 02"] = {
106445,
},
["Parry Stance"] = {
106447,
106454,
106844,
},
["Parry Effect"] = {
106455,
},
["Ysera's Presence"] = {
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
["Call Water"] = {
106462,
106526,
},
["The Dreamer"] = {
106463,
},
["Enter the Dream"] = {
106464,
},
["Trigger Cental Statue Fire Change"] = {
106465,
},
["Dream"] = {
106466,
221635,
},
["An Windfur Cat prompt"] = {
106468,
},
["Chase Down"] = {
106476,
106865,
118961,
},
["Summon Jinyu Tactician"] = {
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
["Skat Shot"] = {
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
["Grappling Maneuver"] = {
106488,
106499,
106500,
123439,
123440,
},
["Grappling Manuever"] = {
106489,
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
["Looming Darkness"] = {
106498,
109231,
262630,
262634,
262637,
277578,
277580,
277581,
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
["Face Left"] = {
106509,
},
["Face Mid-Left"] = {
106510,
},
["Face Mid-Right"] = {
106511,
},
["Face Right"] = {
106512,
},
["Face Trigger"] = {
106513,
},
["Spirit Grasp"] = {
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
["Corrupted Fountain"] = {
106518,
},
["Corrupt Fountain"] = {
106519,
},
["Summon Shokia EVENT"] = {
106520,
},
["Counter Attack"] = {
106522,
401296,
},
["Player Summon Jinyu - SHOKIA TARGET"] = {
106528,
},
["Reclaim Body"] = {
106530,
},
["Ping Current Target"] = {
106531,
209670,
221755,
243891,
},
["Ping Shokia"] = {
106536,
},
["Shokia Initial Targets"] = {
106540,
},
["Bloat"] = {
106546,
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
["Chen's Story"] = {
106555,
},
["Shan Jitong Kill Credit"] = {
106557,
},
["Failure Timer Aura"] = {
106558,
},
["Gushing Brew"] = {
106560,
114379,
114380,
114381,
},
["Grapple"] = {
106561,
145329,
148031,
148033,
148038,
148090,
149262,
159188,
171062,
249274,
249721,
249812,
249813,
251627,
253677,
253678,
253686,
253687,
255323,
255324,
255325,
255326,
278401,
321037,
},
["Bigger Fish to Fry: Guardian Aura"] = {
106565,
},
["Summon Grapple Cord"] = {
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
["Prey Time"] = {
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
["Bubble Burst"] = {
106612,
411643,
},
["Brew Barrel Ride"] = {
106614,
},
["Tempered Spirit"] = {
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
["Jade Staff Protection"] = {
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
["Spirit Crush"] = {
106633,
191709,
191710,
},
["Free Spirits"] = {
106637,
},
["Water Forging"] = {
106640,
},
["Whirling Steel"] = {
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
["Brew Explosion"] = {
106648,
106784,
107351,
233413,
233415,
233416,
239177,
239930,
},
["Hozu Sparkler"] = {
106650,
},
["Going Bananas"] = {
106651,
115978,
125361,
125362,
125363,
},
["Sha Residue"] = {
106653,
143459,
395828,
395829,
395838,
},
["Hozu Party Hat 1"] = {
106655,
},
["Carrying Winds"] = {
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
["Release Staff"] = {
106680,
},
["Call Staff"] = {
106681,
},
["Staff Return"] = {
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
["Way of the Unyielding Fists"] = {
106695,
},
["Unyielding Fist"] = {
106696,
},
["Strike Effect"] = {
106697,
106983,
},
["Swallowed"] = {
106698,
106793,
},
["Slump"] = {
106708,
110062,
},
["Evasive"] = {
106709,
140759,
272471,
},
["Bubble Beam"] = {
106717,
106718,
446222,
1261775,
},
["Barrrage of Fire"] = {
106723,
},
["Unknown"] = {
106727,
},
["Wither Will"] = {
106736,
400511,
},
["Shado-pan Teleport"] = {
106738,
106743,
106749,
106750,
},
["Wave Bash"] = {
106739,
},
["Shado-pan Mirror Image"] = {
106742,
106747,
106748,
},
["Summon Keg of Angry Spirits"] = {
106751,
},
["Summon Angry Spirit"] = {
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
["Throw Bramblestaff"] = {
106763,
},
["Lotus Basket"] = {
106764,
130956,
},
["Summon Elementium Terror"] = {
106765,
},
["Elementium Terror"] = {
106766,
},
["Brew Barrel Periodic Trigger"] = {
106768,
115868,
115907,
233418,
},
["Barrel Explosion"] = {
106769,
107016,
114952,
114953,
115875,
122191,
123937,
130248,
141465,
207536,
233414,
233417,
342979,
},
["Released from Sha"] = {
106770,
},
["Cleansing Waters"] = {
106771,
117250,
117268,
117283,
117309,
},
["Brew Barrel Cosmetic"] = {
106772,
},
["Honorable Combat"] = {
106773,
106774,
},
["Summon Impaling Tentacle"] = {
106775,
},
["Impaling Tentacle"] = {
106776,
106777,
},
["Corrupted Waters NOT READY"] = {
106778,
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
["Fair Far Clip"] = {
106786,
},
["Habanero-Infused"] = {
106787,
},
["Glinting Treasure"] = {
106788,
},
["Shrapnel"] = {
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
["Jade Essence"] = {
106797,
},
["Quest Invis 2"] = {
106809,
},
["Apprentice Yufi"] = {
106810,
},
["[DND] Dragonfly Visual"] = {
106813,
},
["Gauntlet Spell Left"] = {
106815,
},
["Syra Alerage"] = {
106816,
},
["Inkmaster Wei"] = {
106817,
},
["Bubble Shield Aura Canceller"] = {
106819,
128709,
},
["Dispersing"] = {
106824,
106837,
106838,
247073,
312799,
440874,
445951,
},
["Hurl Chi"] = {
106825,
},
["Smoke Blades"] = {
106826,
106827,
},
["Jade Serpent Strike"] = {
106841,
398282,
},
["Activate Ward"] = {
106842,
106849,
106850,
},
["Corrupted Blood Stacker"] = {
106843,
},
["Bottle Toad"] = {
106845,
},
["AICast: Bottle Toad"] = {
106846,
},
["Blackout Brew"] = {
106851,
114930,
},
["Fists of Fury Strike"] = {
106854,
},
["Serpent Kick"] = {
106856,
},
["Blackout Drunk"] = {
106857,
173039,
},
["Ferment"] = {
106859,
114451,
},
["Jade Serpent Kick"] = {
106864,
},
["Sha Spike"] = {
106871,
106877,
117010,
117011,
},
["Disorienting Smash"] = {
106872,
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
["Gather Tern Egg"] = {
106890,
},
["Gather Crane Egg"] = {
106892,
},
["Sense Enemies"] = {
106894,
},
["Summon Jade Serpent"] = {
106895,
108107,
115974,
142685,
},
["Jade Soul"] = {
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
["Noxious Venom"] = {
106918,
126475,
223057,
223062,
267410,
1298887,
},
["Regenerate"] = {
106920,
114419,
143356,
339029,
339049,
361672,
365110,
365227,
},
["Jade Serpent Health"] = {
106924,
},
["Consuming Bite"] = {
106925,
183232,
260373,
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
["Figment of Doubt"] = {
106935,
106936,
106937,
117731,
},
["Serpent Wave"] = {
106938,
},
["Serpent Wave Visual"] = {
106939,
},
["Trigger Concentration"] = {
106940,
},
["Shadows of Destruction"] = {
106942,
106944,
},
["Trigger Aspect Buffs"] = {
106943,
},
["Rigid River's Heart"] = {
106947,
},
["Stormy River's Heart"] = {
106948,
},
["Sparkling River's Heart"] = {
106949,
},
["Solid River's Heart"] = {
106950,
},
["Misty Wild Jade"] = {
106953,
},
["Piercing Wild Jade"] = {
106954,
},
["Lightning Wild Jade"] = {
106955,
},
["Sensei's Wild Jade"] = {
106956,
},
["Effulgent Wild Jade"] = {
106957,
},
["Zen Wild Jade"] = {
106958,
},
["Serpent Wave Periodic"] = {
106959,
},
["Balanced Wild Jade"] = {
106960,
},
["Vivid Wild Jade"] = {
106961,
},
["Turbid Wild Jade"] = {
106962,
},
["Update Phase, Only in Central Chamber"] = {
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
["Fire Arrow"] = {
106972,
106973,
106979,
106992,
131241,
},
["Static Charge Power Bar"] = {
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
["Invoke Lightning"] = {
106984,
107202,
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
["Elementium Meteor Transform"] = {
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
["Assault Aspects"] = {
107018,
},
["Doorguard"] = {
107019,
114809,
114810,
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
["Impale Aspect"] = {
107026,
107029,
},
["Ashyo's Vision: Summon Ashyo Actor (Escort)"] = {
107031,
},
["Sha Corruption"] = {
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
["Jade Blast"] = {
107035,
107048,
},
["Combat Critical"] = {
107043,
},
["Aquatic Illusion"] = {
107044,
},
["Jade Fire"] = {
107045,
107110,
127422,
127424,
},
["Water Strike"] = {
107046,
},
["Impaling Strike"] = {
107047,
121479,
},
["Jade Serpent Wave"] = {
107053,
118540,
119508,
},
["Jade Serpent Wave Periodic"] = {
107054,
},
["Teach Summon Lashtail Hatchling"] = {
107066,
},
["Scale Wall"] = {
107068,
107069,
107070,
109910,
},
["Blazing Spark"] = {
107071,
107135,
},
["Epicurean"] = {
107072,
444970,
},
["Gourmand"] = {
107073,
},
["Inner Peace"] = {
107074,
118526,
128814,
195243,
197073,
338577,
338579,
397768,
},
["Bouncy"] = {
107076,
},
["Viscous Fluid"] = {
107077,
107078,
107088,
107091,
107092,
107122,
},
["Quaking Palm"] = {
107079,
},
["Embrace of the Destroyer"] = {
107082,
},
["Hatred"] = {
107084,
107085,
118328,
118524,
190830,
190833,
190836,
202862,
382419,
},
["Teach Summon Panther Cub"] = {
107086,
},
["Haze of Hate"] = {
107087,
107217,
},
["Teach Summon Balloon - ALLIANCE"] = {
107089,
},
["Teach Summon Balloon - HORDE"] = {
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
["Flowers"] = {
107117,
160083,
},
["Impervious Carapace"] = {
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
211021,
223228,
337140,
387019,
},
["Sha Amalgamation First Transformation"] = {
107134,
},
["Magnetic Shroud"] = {
107140,
},
["Light Wall Active"] = {
107141,
107145,
},
["Send Event to Lorna"] = {
107142,
},
["Lorna Ping for Players"] = {
107143,
},
["Mantid Explosives"] = {
107144,
},
["Broken Carapace"] = {
107146,
111742,
442992,
},
["Lorna Assassin"] = {
107147,
},
["Mantid Munition Explosion"] = {
107153,
107197,
107215,
113654,
113655,
120552,
},
["Magnetic Shroud Overload"] = {
107174,
},
["Fiery Illusion"] = {
107175,
},
["Sha Fountain Visual"] = {
107184,
},
["Plant Explosives"] = {
107187,
205799,
},
["Mantid Munitions"] = {
107188,
},
["Invisible Stacking Move Speed Increase"] = {
107199,
},
["Move Speed Increase"] = {
107201,
},
["Tyrael's Charger"] = {
107203,
},
["Spicy Explosion"] = {
107205,
},
["Sha Fountain Shrink Cloud"] = {
107206,
},
["Mantid Munitions Blast"] = {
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
["Sunfire Rays"] = {
107223,
},
["Summon Spitfire Mantid"] = {
107266,
107267,
},
["Sha Fountain Summon Add Missile"] = {
107269,
},
["Sha Fountain Cleansed"] = {
107271,
},
["Engulfing Winds"] = {
107272,
107273,
107274,
107275,
107279,
},
["Engulfing Winds Periodic Trigger"] = {
107278,
},
["Siphon Energy"] = {
107283,
111004,
111005,
111006,
155873,
155881,
228342,
228362,
274095,
406981,
1303594,
1303596,
},
["Strafing Run"] = {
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
238127,
260287,
360391,
375613,
1266151,
1266165,
},
["Clear Static Charge"] = {
107292,
},
["Banana Bar"] = {
107297,
},
["Hive Mind"] = {
107314,
107324,
},
["Jadefied"] = {
107339,
125410,
},
["Summon Hive Protectorate"] = {
107345,
107346,
},
["Banana Bar Remove"] = {
107347,
},
["Sun"] = {
107349,
137075,
},
["Floor Scroll"] = {
107350,
},
["Sha Fountain Summon Add"] = {
107353,
},
["Screeching Swarm"] = {
107354,
111600,
111611,
111643,
111644,
},
["Rising Hate"] = {
107356,
107357,
127471,
},
["Jinyu Bomb Practice"] = {
107358,
},
["Jade Energy"] = {
107384,
111452,
},
["Shoe on Head"] = {
107393,
},
["Hozu Parachute"] = {
107394,
},
["Roll"] = {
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
427026,
436457,
439082,
458584,
458585,
},
["Rising Sun Kick"] = {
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
["Earth-Warder"] = {
107455,
},
["Sha Amalgamation Second Transformation"] = {
107485,
},
["Sha Amalgamation Third Transformation"] = {
107486,
},
["Time Teleport"] = {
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
["Losing Speed"] = {
107513,
},
["Gaining Speed"] = {
107514,
},
["Evacuation Orders: Summon Wei Blacksoil"] = {
107515,
},
["Spectral Gryphon"] = {
107516,
},
["Spectral Wind Rider"] = {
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
["Punishing Flames"] = {
107532,
107536,
},
["Morchok Siege Missile"] = {
107541,
110307,
},
["Summon Nodd"] = {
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
["Fading"] = {
107550,
279609,
1251061,
1265530,
1286858,
},
["Defend Wyrmrest"] = {
107576,
110763,
},
["Attack Wyrmrest"] = {
107577,
110768,
},
["Blade Rush"] = {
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
256644,
256645,
271877,
271878,
271881,
271896,
377013,
418793,
418794,
418796,
1254460,
1254475,
1254477,
1254478,
1254479,
1254497,
1254498,
},
["Balanced Alexandrite"] = {
107598,
},
["Effulgent Alexandrite"] = {
107599,
},
["Energized Alexandrite"] = {
107600,
},
["Forceful Alexandrite"] = {
107601,
},
["Jagged Alexandrite"] = {
107602,
},
["Lightning Alexandrite"] = {
107604,
},
["Misty Alexandrite"] = {
107605,
},
["Nimble Alexandrite"] = {
107606,
},
["Piercing Alexandrite"] = {
107607,
},
["Puissant Alexandrite"] = {
107608,
},
["Radiant Alexandrite"] = {
107609,
},
["Regal Alexandrite"] = {
107610,
},
["Sensei's Alexandrite"] = {
107611,
},
["Shattered Alexandrite"] = {
107612,
},
["Steady Alexandrite"] = {
107613,
},
["Turbid Alexandrite"] = {
107614,
},
["Vivid Alexandrite"] = {
107615,
},
["Zen Alexandrite"] = {
107616,
},
["Rigid Lapis Lazuli"] = {
107617,
},
["Alex Good Dragon Soul Beam"] = {
107618,
},
["Solid Lapis Lazuli"] = {
107619,
},
["Sparkling Lapis Lazuli"] = {
107620,
},
["Stormy Lapis Lazuli"] = {
107621,
},
["Bold Pandarian Garnet"] = {
107622,
},
["Brilliant Pandarian Garnet"] = {
107623,
},
["Delicate Pandarian Garnet"] = {
107624,
},
["Flashing Pandarian Garnet"] = {
107625,
},
["Precise Pandarian Garnet"] = {
107626,
},
["Accurate Roguestone"] = {
107627,
},
["Defender's Roguestone"] = {
107628,
},
["Etched Roguestone"] = {
107630,
},
["Glinting Roguestone"] = {
107631,
},
["Guardian's Roguestone"] = {
107632,
},
["Mysterious Roguestone"] = {
107633,
},
["Purified Roguestone"] = {
107634,
},
["Retaliating Roguestone"] = {
107635,
},
["Shifting Roguestone"] = {
107636,
},
["Sovereign Roguestone"] = {
107637,
},
["Timeless Roguestone"] = {
107638,
},
["Veiled Roguestone"] = {
107639,
},
["Fractured Sunstone"] = {
107640,
},
["Mystic Sunstone"] = {
107641,
},
["Quick Sunstone"] = {
107642,
},
["Smooth Sunstone"] = {
107643,
},
["Subtle Sunstone"] = {
107644,
},
["Adept Tiger Opal"] = {
107645,
},
["Artful Tiger Opal"] = {
107646,
},
["Champion's Tiger Opal"] = {
107647,
},
["Crafty Tiger Opal"] = {
107648,
},
["Deadly Tiger Opal"] = {
107649,
},
["Deft Tiger Opal"] = {
107650,
},
["Fierce Tiger Opal"] = {
107651,
},
["Fine Tiger Opal"] = {
107652,
},
["Inscribed Tiger Opal"] = {
107653,
},
["Keen Tiger Opal"] = {
107654,
},
["Lucent Tiger Opal"] = {
107655,
},
["Polished Tiger Opal"] = {
107656,
},
["Potent Tiger Opal"] = {
107657,
},
["Reckless Tiger Opal"] = {
107658,
},
["Resolute Tiger Opal"] = {
107659,
},
["Resplendent Tiger Opal"] = {
107660,
},
["Skillful Tiger Opal"] = {
107661,
},
["Splendid Tiger Opal"] = {
107662,
},
["Stalwart Tiger Opal"] = {
107663,
},
["Hozu Hanging Bunny: Ride Vehicle"] = {
107664,
},
["Tenuous Tiger Opal"] = {
107665,
},
["Wicked Tiger Opal"] = {
107666,
},
["Willful Tiger Opal"] = {
107667,
},
["Evil Dragon Soul Beam"] = {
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
["Evil Dragon Soul Beam Explosion"] = {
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
["Accurate Imperial Amethyst"] = {
107693,
},
["Defender's Imperial Amethyst"] = {
107694,
},
["Etched Imperial Amethyst"] = {
107695,
},
["Glinting Imperial Amethyst"] = {
107696,
},
["Guardian's Imperial Amethyst"] = {
107697,
},
["Mysterious Imperial Amethyst"] = {
107698,
},
["Purified Imperial Amethyst"] = {
107699,
},
["Retaliating Imperial Amethyst"] = {
107700,
},
["Shifting Imperial Amethyst"] = {
107701,
},
["Sovereign Imperial Amethyst"] = {
107702,
},
["Timeless Imperial Amethyst"] = {
107703,
},
["Veiled Imperial Amethyst"] = {
107704,
},
["Bold Primordial Ruby"] = {
107705,
},
["Brilliant Primordial Ruby"] = {
107706,
},
["Delicate Primordial Ruby"] = {
107707,
},
["Flashing Primordial Ruby"] = {
107708,
},
["Precise Primordial Ruby"] = {
107709,
},
["Fractured Sun's Radiance"] = {
107710,
},
["Mystic Sun's Radiance"] = {
107711,
},
["Quick Sun's Radiance"] = {
107712,
},
["Smooth Sun's Radiance"] = {
107713,
},
["Subtle Sun's Radiance"] = {
107714,
},
["Adept Vermilion Onyx"] = {
107715,
},
["Artful Vermilion Onyx"] = {
107716,
},
["Champion's Vermilion Onyx"] = {
107717,
},
["Crafty Vermilion Onyx"] = {
107718,
},
["Deadly Vermilion Onyx"] = {
107719,
},
["Deft Vermilion Onyx"] = {
107720,
},
["Fierce Vermilion Onyx"] = {
107721,
},
["Fine Vermilion Onyx"] = {
107722,
},
["Inscribed Vermilion Onyx"] = {
107723,
},
["Keen Vermilion Onyx"] = {
107724,
},
["Lucent Vermilion Onyx"] = {
107725,
},
["Polished Vermilion Onyx"] = {
107726,
},
["Potent Vermilion Onyx"] = {
107727,
},
["Reckless Vermilion Onyx"] = {
107728,
},
["Resolute Vermilion Onyx"] = {
107729,
},
["Resplendent Vermilion Onyx"] = {
107730,
},
["Skillful Vermilion Onyx"] = {
107731,
},
["Splendid Vermilion Onyx"] = {
107732,
},
["Stalwart Vermilion Onyx"] = {
107733,
},
["Tenuous Vermilion Onyx"] = {
107734,
},
["Wicked Vermilion Onyx"] = {
107735,
},
["Willful Vermilion Onyx"] = {
107736,
},
["Energized Wild Jade"] = {
107737,
},
["Forceful Wild Jade"] = {
107738,
},
["Jagged Wild Jade"] = {
107739,
},
["Nimble Wild Jade"] = {
107740,
},
["Puissant Wild Jade"] = {
107742,
},
["Radiant Wild Jade"] = {
107743,
},
["Regal Wild Jade"] = {
107744,
},
["Shattered Wild Jade"] = {
107745,
},
["Steady Wild Jade"] = {
107746,
},
["Stolen Brew"] = {
107747,
},
["Agile Primal Diamond"] = {
107753,
},
["Austere Primal Diamond"] = {
107754,
},
["Burning Primal Diamond"] = {
107756,
},
["Destructive Primal Diamond"] = {
107757,
},
["Effulgent Primal Diamond"] = {
107758,
},
["Ember Primal Diamond"] = {
107759,
},
["Enigmatic Primal Diamond"] = {
107760,
},
["Evade"] = {
107761,
260135,
402620,
1217201,
1217204,
1217205,
1284461,
1324278,
},
["Eternal Primal Diamond"] = {
107762,
},
["Fleet Primal Diamond"] = {
107763,
},
["Forlorn Primal Diamond"] = {
107764,
},
["Impassive Primal Diamond"] = {
107765,
},
["Powerful Primal Diamond"] = {
107766,
},
["Reverberating Primal Diamond"] = {
107767,
},
["Revitalizing Primal Diamond"] = {
107768,
},
["Ashyo's Vision: Summon Ashyo Actor (Vision)"] = {
107771,
},
["Earthen Ring Instakill"] = {
107772,
107773,
},
["Launch Firework"] = {
107781,
107782,
107790,
111312,
130734,
336211,
},
["Summon Ox, Cursed Pools -> Farmlands"] = {
107783,
111798,
},
["Summon Ox Cart, Cursed Pools -> Farmlands"] = {
107784,
},
["Flameblast"] = {
107785,
109871,
109872,
},
["Item - Dragon Soul - Proc - Agi Melee 1H Axe"] = {
107786,
},
["Shadowblast"] = {
107787,
109867,
109868,
427011,
427014,
427015,
427017,
447949,
447950,
461476,
},
["Flood"] = {
107791,
107792,
107796,
107797,
393115,
407925,
1293792,
1294778,
1294880,
1294921,
},
["Engine Fire"] = {
107799,
1312420,
},
["Slowing the Sands"] = {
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
["Summon Playful Azure Serpent"] = {
107811,
},
["Summon Tentacle of the Old Ones"] = {
107818,
109838,
109840,
},
["Speaking of Rage"] = {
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
["None Shall Pass!"] = {
107825,
},
["Ashyo's Vision: Force Cast - Summon Yue Actor"] = {
107826,
},
["Blast of Corruption"] = {
107831,
109851,
109854,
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
["Ashyo Kneeling"] = {
107838,
},
["See Ashyo Sitting"] = {
107839,
},
["Blazing Drake"] = {
107842,
},
["Chat Emote Aura"] = {
107843,
},
["Twilight Harbinger"] = {
107844,
},
["Life-Binder's Handmaiden"] = {
107845,
},
["Earthen Soldier Energy Drain"] = {
107849,
},
["Curmudgeon"] = {
107863,
},
["Arcane Annihilation"] = {
107865,
107867,
234728,
242386,
242394,
245263,
245265,
272927,
272929,
272930,
272931,
},
["Twilight Rage"] = {
107872,
},
["Disciplined Caster"] = {
107877,
},
["Infinite Mana"] = {
107880,
245264,
},
["Light Headed"] = {
107881,
108159,
},
["Refreshed"] = {
107882,
176097,
335693,
358430,
},
["Zippy"] = {
107883,
},
["Item - Dragon Soul - Proc - Str Tank Sword"] = {
107895,
},
["Face Highest Threat Target"] = {
107897,
},
["Demonic Warding"] = {
107900,
245268,
},
["Shadow"] = {
107905,
162670,
199703,
220066,
222875,
226634,
246105,
431476,
432609,
452976,
466807,
},
["Glyph of Shadow"] = {
107906,
107907,
},
["Summon Bookworms"] = {
107909,
},
["Squash"] = {
107913,
165964,
165965,
166172,
313132,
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
["Pan's Miracle Gro"] = {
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
["Grain Toss"] = {
107931,
107933,
},
["Teleport Players - Courtyard Entrance"] = {
107934,
},
["Back Kick"] = {
107936,
331747,
331748,
331749,
},
["Back Kick Knockback"] = {
107937,
},
["Tail Thrash"] = {
107938,
265908,
265909,
265910,
415062,
415066,
469090,
469093,
469167,
469168,
469173,
469174,
},
["Carrot Breath"] = {
107943,
107944,
112944,
112945,
},
["Agile"] = {
107947,
109714,
109715,
126554,
},
["Ultimate Power"] = {
107948,
109791,
109792,
113309,
},
["Titanic Strength"] = {
107949,
107966,
109746,
109747,
109748,
109750,
124976,
},
["Li Li Conversation"] = {
107950,
},
["Elusive"] = {
107951,
109778,
109779,
115997,
183748,
373810,
373814,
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
["Summon Siege Breaker"] = {
107959,
},
["Combat Trance"] = {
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
["Preternatural Evasion"] = {
107968,
109780,
109782,
},
["Item - Dragon Soul Stacking Dodge Trinket"] = {
107969,
109781,
109783,
},
["Combat Mind"] = {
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
["Dragon Soul Explosion"] = {
107973,
},
["Deep Gloom"] = {
107974,
},
["Teleport Players - Azshara's Overlook"] = {
107979,
},
["Velocity"] = {
107982,
109709,
109711,
109787,
109789,
109802,
109804,
126599,
},
["Malted Cave Barley"] = {
107990,
130787,
},
["Limb Emerge Visual"] = {
107991,
},
["Summon Siege Breaker Visual"] = {
107996,
},
["Whirling Maw"] = {
107997,
107998,
109752,
109753,
109754,
109755,
},
["Nick of Time"] = {
108000,
108002,
109822,
109823,
109825,
109826,
},
["Shadowbolt Volley"] = {
108005,
108006,
109798,
109799,
109800,
109801,
175679,
175681,
207406,
236814,
236815,
239632,
240006,
244346,
353769,
404409,
412914,
419223,
453176,
455899,
464331,
1273031,
1277559,
1299938,
},
["Summon Siege Breaker Periodic"] = {
108009,
},
["Heavy Slug"] = {
108010,
},
["Fury of the Beast"] = {
108011,
109861,
109864,
},
["Summon Cosmetic Siege Breaker Periodic"] = {
108012,
110160,
},
["Summon Cosmetic Siege Breaker"] = {
108013,
110161,
},
["Beast Fury"] = {
108016,
109860,
109863,
},
["East Temple Arrival: Teleport Player"] = {
108018,
},
["Cosmetic Detonate"] = {
108024,
108054,
108062,
},
["Dragons' Bulwark"] = {
108035,
},
["Harpoon"] = {
108038,
125245,
147613,
147625,
186260,
190925,
190927,
209035,
212331,
212353,
232977,
232978,
232979,
235913,
271282,
271625,
288386,
288387,
324485,
324488,
324493,
348486,
361142,
374876,
377081,
386460,
468630,
468631,
468632,
468635,
1243587,
1243599,
1243603,
1243638,
1243644,
1243646,
1243711,
1263682,
1266476,
1266483,
1271760,
1271765,
1271775,
},
["Reloading"] = {
108039,
141391,
149313,
158343,
160680,
185039,
259604,
387420,
397419,
},
["Disrupting Roar"] = {
108044,
160838,
160845,
160847,
160848,
160850,
},
["Slow Fall B"] = {
108052,
},
["Remove Weapon"] = {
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
["Transform Into Fei"] = {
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
["Twilight Portal Beam"] = {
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
["Water Bright Green Spinach"] = {
108106,
},
["Water Giant Carrots"] = {
108108,
},
["Water Cabbages"] = {
108109,
},
["Water Sugar Beets"] = {
108110,
},
["Water Huge Melons"] = {
108111,
},
["Water Elephant Garlic"] = {
108112,
},
["Water Red-Leaf Lettuce"] = {
108114,
},
["Enchant Weapon - Ninja (TEST VERSION)"] = {
108115,
},
["Watering Can"] = {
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
["Fel Decay Heal Aura"] = {
108124,
},
["Colossus Smash"] = {
108126,
164491,
167105,
169587,
191100,
208086,
240184,
316411,
331288,
},
["Language Pandaren Neutral"] = {
108127,
},
["Fel Surge"] = {
108128,
184740,
184835,
186407,
211081,
241339,
242496,
},
["Water Plants"] = {
108129,
},
["Language Pandaren Alliance"] = {
108130,
},
["Language Pandaren Horde"] = {
108131,
},
["Massive Explosion"] = {
108132,
142438,
163008,
265920,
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
["Nasty Slap"] = {
108156,
},
["Pick Weed"] = {
108157,
},
["Weed War: Summon Nasty Weed 1"] = {
108158,
},
["Ward of Time"] = {
108160,
},
["Ward of Earth"] = {
108161,
},
["Ward of Magic"] = {
108162,
},
["Ward of Life"] = {
108163,
},
["Ward of Dreams"] = {
108164,
},
["Spirit Healing"] = {
108171,
},
["Twilight Volley"] = {
108172,
236442,
236516,
},
["Nature's Mending"] = {
108174,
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
["Twilight Submission"] = {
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
["Death Siphon"] = {
108196,
116783,
},
["Step on Weed"] = {
108197,
},
["Gorefiend's Grasp"] = {
108199,
114869,
146599,
374050,
397268,
397269,
397270,
},
["Desecrated Ground"] = {
108201,
115018,
118009,
201066,
201076,
223122,
345009,
365909,
},
["Teleport Single - To Wyrmrest Base"] = {
108202,
},
["Teleport Visual - Active"] = {
108203,
},
["Tongue Grip"] = {
108206,
},
["Anim Replacement - Walk to Whirlwind"] = {
108207,
},
["Subterfuge"] = {
108208,
115192,
309003,
},
["Shadow Focus"] = {
108209,
112942,
187665,
1252226,
},
["Nerve Strike"] = {
108210,
112947,
},
["Dirty Tricks"] = {
108216,
},
["Weed War"] = {
108219,
114494,
},
["Teleport Visual - Disabled"] = {
108227,
},
["Weed-B-Gone Gas Bomb"] = {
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
["Talk to Sad Panda"] = {
108234,
},
["Ride Demon Creator - Seat 2"] = {
108236,
},
["Charge Dragon Soul"] = {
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
["Spinning Kick"] = {
108262,
},
["Teleport Single - To Gunship"] = {
108263,
},
["Data Miner's Delight"] = {
108267,
},
["Stone Bulwark Totem"] = {
108270,
},
["Windwalk Totem"] = {
108273,
114896,
},
["Summon Sha Haunt"] = {
108277,
},
["Healing Tide Totem"] = {
108280,
127945,
143474,
145558,
146722,
146753,
254413,
270497,
343205,
},
["Ancestral Guidance"] = {
108281,
114911,
},
["Echo of the Elements"] = {
108283,
333919,
},
["Totemic Persistence"] = {
108284,
},
["Totemic Recall"] = {
108285,
383256,
},
["Totemic Projection"] = {
108287,
},
["Heart of the Wild"] = {
108291,
108292,
108293,
108294,
1261867,
1261868,
1261870,
1261872,
},
["Killer Instinct"] = {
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
["Dark Regeneration"] = {
108359,
},
["Soul Leech"] = {
108366,
108370,
150679,
150709,
150710,
152331,
228254,
228255,
228974,
405908,
1311653,
},
["Mina Mudclaw Guardian Aura"] = {
108399,
},
["Seeing Orange: Summon Mina"] = {
108404,
},
["Dark Pact"] = {
108416,
151327,
200816,
441741,
441744,
441745,
1297684,
1297686,
},
["Lavaburst"] = {
108436,
108442,
172575,
175621,
},
["Lavaburst Trigger"] = {
108437,
},
["Ice Arrow"] = {
108443,
110695,
126111,
126113,
126114,
126115,
},
["Throw Carrot"] = {
108444,
409408,
429970,
},
["Raw Silk"] = {
108448,
},
["Teleport Single - To Maelstrom"] = {
108449,
110658,
},
["Despair"] = {
108450,
114739,
128168,
128169,
132229,
132367,
144728,
145725,
200642,
216020,
223100,
270830,
291910,
297548,
297555,
297556,
304634,
307359,
307375,
357144,
365220,
390147,
390157,
1249034,
1249035,
1265323,
1271469,
1297986,
1297992,
1307009,
1307032,
},
["Throw Carrot Hard"] = {
108458,
},
["Crushing Leap Visual"] = {
108481,
},
["Wyrmrest Aggro"] = {
108488,
},
["Charging Up"] = {
108490,
108491,
108492,
108493,
108494,
114578,
114579,
114589,
161673,
161674,
183365,
183367,
232309,
232866,
361570,
1215100,
},
["Bronze Yell 1"] = {
108496,
},
["Teleport to PTR Encounter"] = {
108498,
108500,
},
["Grimoire of Service"] = {
108501,
216187,
},
["Grimoire of Sacrifice"] = {
108503,
159024,
196099,
196100,
},
["Silky Belch"] = {
108504,
},
["Bronze Yell 2"] = {
108513,
},
["Bronze Yell 3"] = {
108514,
},
["Bronze Yell 4"] = {
108515,
},
["Jump to Dest"] = {
108516,
},
["Jump to Dest Forcecast"] = {
108517,
},
["Charged Dragon Soul"] = {
108530,
108531,
},
["Wyrmrest Defense Nuke"] = {
108536,
},
["Feed Silkworm Larva"] = {
108554,
},
["Mudmug Head"] = {
108564,
},
["Stolen Firework Cannon"] = {
108565,
127932,
},
["Sad Panda Town Weather - Light"] = {
108577,
},
["Ride Drake"] = {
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
1226787,
},
["Summon Drake"] = {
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
},
["Cross Rocks to Pool of Reflection Credit"] = {
108590,
},
["Corrupting Parasite"] = {
108597,
108601,
108649,
},
["Cosmetic - Fly"] = {
108599,
114243,
},
["Sad Panda Roll Effect"] = {
108607,
},
["Cosmetic - Shadowstep Visual"] = {
108611,
108614,
197976,
},
["Ysera Good Dragon Soul Beam"] = {
108615,
},
["Sori Good Dragon Soul Beam"] = {
108616,
},
["Ox Cart Rope Left"] = {
108627,
108877,
111809,
115269,
120795,
},
["Vehicle Shrink"] = {
108628,
108641,
},
["Cosmetic - Purple Moonbeam"] = {
108642,
},
["Pull the Ripcord"] = {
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
["Create Shimmering Lotus"] = {
108700,
},
["Evil Dragon Soul Beam (Deathwing)"] = {
108759,
},
["Halo Jump"] = {
108764,
108774,
},
["Time-Twisted Cosmetic Effect"] = {
108780,
},
["Time-Twisted"] = {
108781,
},
["Summon Stack of Reeds"] = {
108786,
},
["Parasitic Backlash"] = {
108787,
},
["Chuck Barrel"] = {
108793,
108810,
109567,
},
["Black Blood Eruption"] = {
108794,
108799,
},
["Jojo Headbash, Stack of Reeds Impact"] = {
108798,
},
["Break Barrel"] = {
108800,
108803,
108816,
284268,
},
["Silkshield"] = {
108801,
},
["Dummy Nuke Unit String ID"] = {
108802,
},
["Summon Jojo Ironbrow"] = {
108808,
108830,
108845,
108857,
},
["Evil Dragon Soul Beam (Old God)"] = {
108809,
},
["Free Mothfighter"] = {
108811,
},
["Unstable Corruption"] = {
108813,
147183,
147198,
147389,
147391,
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
["Summon Vile Silkspawn"] = {
108815,
},
["Breaking Barrel"] = {
108817,
},
["Tears of Pandaria"] = {
108818,
},
["Barreled"] = {
108825,
},
["Evil Dragon Soul Beam Explosion (Old God)"] = {
108826,
},
["Summon Stack of Planks"] = {
108827,
},
["Jojo Headbash, Stack of Planks Impact"] = {
108831,
},
["Ice Floes"] = {
108839,
1246982,
1246984,
},
["Tyrygosa Image Effect"] = {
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
["Deathwing Buffet"] = {
108850,
},
["Summon Tiger Stand"] = {
108858,
},
["Throw Mantra"] = {
108863,
},
["Summon Mantra"] = {
108865,
},
["Thunder Kick"] = {
108866,
387748,
},
["Tyrygosa Intro"] = {
108867,
},
["Transcendance"] = {
108868,
},
["Frog Pool"] = {
108870,
},
["Summon Chen Stormstout"] = {
108871,
109483,
109507,
122969,
122974,
123010,
123066,
203737,
},
["Summon Li Li"] = {
108872,
109484,
109508,
110414,
198322,
211890,
1257557,
1259854,
1285458,
1285943,
1286038,
},
["Summon Mudmug"] = {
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
["Summon Clever Ashyo"] = {
108889,
},
["Summon Kang Bramblestaff"] = {
108890,
110110,
110111,
111678,
111681,
},
["Summon Ken-Ken"] = {
108891,
},
["Summon Lin Tenderpaw"] = {
108892,
},
["Pandaren Faction Choice"] = {
108897,
},
["Heal Shen-zin Su Credit"] = {
108898,
},
["Master Shang Xi's Staff"] = {
108900,
126160,
126161,
},
["Final Toll"] = {
108905,
108913,
},
["Generic Guardian Aura"] = {
108907,
132021,
},
["Enter Deathmatch"] = {
108919,
113212,
113213,
113216,
113219,
113224,
113227,
113228,
},
["Exit Deathmatch"] = {
108923,
113246,
213414,
},
["Summon Image of Tyrygosa"] = {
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
["Teleport Arcurion Dead"] = {
108928,
},
["Teleport Asira Dead"] = {
108929,
},
["Teleport Benedictus"] = {
108930,
},
["Summon Ox, Skyfire Crash > Temple"] = {
108932,
},
["Summon Ox Cart, Skyfire Crash > Temple"] = {
108933,
},
["Hawk Diving to Earth"] = {
108935,
108955,
108971,
},
["Flying Shadow Kick"] = {
108936,
108943,
108944,
},
["Baby Elephant Takes a Bath"] = {
108937,
108938,
},
["Darkmoon Deathmatch"] = {
108941,
},
["Phantasm"] = {
108942,
114239,
158823,
158824,
163677,
247369,
247370,
247371,
247372,
247393,
261140,
261204,
329465,
335984,
335986,
},
["Angelic Bulwark"] = {
108945,
114214,
114216,
},
["Feet of Fury"] = {
108957,
108958,
},
["Breaking and Entering"] = {
108969,
},
["Summon Cosmetic Tentacle"] = {
108970,
},
["Modified Gear Level (PTR Only)"] = {
108972,
},
["Alter Time"] = {
108978,
110909,
127140,
342245,
342246,
342247,
347402,
348245,
348432,
348490,
361147,
371159,
397315,
397316,
397317,
397318,
397319,
397320,
397321,
397322,
397323,
1219545,
1231066,
},
["Summon Spirit of Air"] = {
108985,
},
["Summon Fahrad"] = {
108987,
109913,
},
["Summon Mostrasz"] = {
108988,
},
["Summon Controller Bunny"] = {
108989,
208954,
261576,
},
["Summon Wrathion"] = {
108990,
109914,
126714,
140019,
141646,
141745,
141809,
141860,
142122,
142276,
142288,
142652,
147214,
307524,
376347,
376351,
},
["Summon Cutscene Vehicle"] = {
108991,
109916,
110990,
},
["Summon Player Stunt Double"] = {
108993,
109915,
110988,
},
["See Fahrad on Balcony"] = {
109004,
},
["Faceless Reset"] = {
109016,
},
["Summon Kohcrom"] = {
109017,
},
["See Fahrad in Map Room"] = {
109018,
},
["Silk Barrage"] = {
109019,
},
["See Wrathion in Map Room"] = {
109020,
},
["Destroy All Life"] = {
109048,
},
["Mulberry Shower"] = {
109058,
},
["Pandaren \"I am a girl\" Bow"] = {
109060,
},
["Temporarily Hide Wrathion"] = {
109065,
},
["Pandaren Dragonling"] = {
109078,
131411,
},
["Take this!"] = {
109081,
},
["Congealing Blood"] = {
109082,
109087,
109089,
109091,
109102,
},
["Drunken Boxing"] = {
109084,
},
["Lord Blastington's Scope of Doom"] = {
109085,
109086,
127115,
},
["Razor Beak"] = {
109088,
117457,
464817,
},
["Fan the Flames: Throw Wood"] = {
109090,
},
["Mirror Scope"] = {
109092,
109093,
127116,
},
["Locksmith's Powderkeg"] = {
109094,
127124,
},
["Fan the Flames: Blow Air"] = {
109095,
},
["Guardian Killed - Phase Shift/Aura Update/Master Ping"] = {
109096,
},
["Set Ablaze"] = {
109098,
186655,
},
["Watergliding Jets"] = {
109099,
131459,
},
["Shoot ALL the fireworks!"] = {
109103,
109104,
},
["Fan the Flames: Blow Air Big"] = {
109105,
},
["Fan the Flames: Credit"] = {
109107,
},
["Fan the Flames: Blow Air Bigger"] = {
109109,
},
["Zero Mana + Zero Regen + 90 Max"] = {
109121,
},
["Mirror Images"] = {
109126,
118220,
183731,
183734,
183740,
183780,
183885,
184268,
187043,
187044,
282046,
282047,
282049,
424198,
424208,
1264095,
},
["Time-Twisted Huntress Anim Replacement Set"] = {
109127,
},
["G91 Landshark"] = {
109130,
124199,
127127,
},
["Monkey on your back!"] = {
109134,
109136,
},
["Keg Carry"] = {
109137,
},
["Drunk Keg Carry"] = {
109138,
109139,
},
["Huo Anim Replacement"] = {
109140,
},
["Twist of Fate"] = {
109142,
123254,
265258,
265259,
390972,
390978,
},
["Trigger Master Shang Xi Final Escort Say"] = {
109143,
},
["Force Trigger Master Shang Xi Final Escort Say"] = {
109144,
},
["Eye of Zazzo"] = {
109156,
109374,
},
["Infiltrating Gilneas City"] = {
109157,
136229,
},
["See Zazzo in Gilneas"] = {
109158,
},
["Shadow Drain"] = {
109177,
458853,
1264328,
},
["Despawn Fire Spirit"] = {
109178,
},
["Summon Blackhowl Stalker"] = {
109179,
},
["The Bell of a Thousand Whispers"] = {
109181,
},
["Ultraxion Achievement Aura"] = {
109188,
},
["Cancel Zazzo's Auras"] = {
109189,
109386,
},
["Eye of Go'rath"] = {
109190,
},
["Claw of Go'rath"] = {
109191,
},
["Ultraxion HP Nerf"] = {
109192,
},
["Flail of Go'rath"] = {
109193,
},
["Ultraxion Achievement Failed"] = {
109194,
},
["Clear Blood"] = {
109195,
},
["Tentacle Toss"] = {
109197,
109214,
109233,
109237,
109238,
109240,
109241,
109243,
109258,
},
["Wild Flail"] = {
109199,
162133,
221298,
226935,
271401,
271492,
317499,
},
["Posthaste"] = {
109215,
118922,
441301,
},
["Teleport Back Timing Aura - Victory"] = {
109235,
109385,
},
["Off Hand Weapon Equipped Credit"] = {
109239,
},
["Back to the Cannon!"] = {
109244,
},
["Ship Fire"] = {
109245,
},
["Presence of the Dragon Soul"] = {
109247,
},
["Binding Shot"] = {
109248,
117405,
117526,
117553,
285290,
292451,
},
["Power of the Aspects"] = {
109251,
109252,
109253,
109254,
109255,
109256,
109257,
},
["Iron Hawk"] = {
109260,
},
["Archival"] = {
109265,
109266,
109270,
109271,
109273,
109274,
109277,
109278,
109279,
109283,
109284,
109285,
109287,
109288,
109289,
109291,
109292,
109293,
},
["Cheer Up, Yi-Mo: Summon Yi-Mo Vehicle"] = {
109267,
},
["Summon Completion Event Bunny"] = {
109275,
109309,
109658,
109676,
},
["Cheer Up, Yi-Mo: Guardian Aura"] = {
109280,
},
["Ultraxion Aura Canceller"] = {
109281,
},
["Frozen Grasp"] = {
109295,
109296,
109305,
109307,
109317,
109318,
336445,
336469,
},
["Transform: Alurmi"] = {
109297,
},
["Narrow Escape"] = {
109298,
115928,
128405,
136634,
190062,
190067,
190073,
205551,
205552,
205553,
228722,
229076,
298922,
},
["Sad Panda Roll Impact"] = {
109300,
},
["Exhilaration"] = {
109304,
128594,
282225,
282227,
284341,
284342,
},
["See Zazzo in Karazhan"] = {
109320,
},
["Water Cannon"] = {
109322,
467568,
467570,
1217725,
1217727,
},
["Hour of Twilight: Launch"] = {
109323,
},
["Despawn Earth and Water"] = {
109324,
},
["Frostflake"] = {
109325,
},
["Achievement Tracker"] = {
109326,
219163,
261954,
261955,
261956,
},
["Sha Fire"] = {
109328,
130773,
},
["Absorb Blood Bar"] = {
109329,
},
["Cheer Up, Yi-Mo: Completion Ping"] = {
109330,
},
["Cheer Up, Yi-Mo: Completion Effect"] = {
109332,
},
["Frost Corruption"] = {
109333,
},
["Summon Walking Stick"] = {
109335,
},
["Trigger Walking Stick Blossom"] = {
109336,
},
["Frostflake Snare"] = {
109337,
110316,
},
["Cheer Up, Yi-Mo: Completion Aura"] = {
109338,
},
["Eye of the Arcane"] = {
109366,
},
["Summon Mage Backup"] = {
109370,
},
["Cheer Up, Yi-Mo: Intro Transition"] = {
109375,
},
["Infiltrating the Ruins of Karazhan"] = {
109376,
136230,
},
["Dragon Soul Removal"] = {
109377,
},
["Random Item Equip"] = {
109388,
},
["Ultraxion Intro Cosmetic"] = {
109395,
},
["Ooze Spit"] = {
109396,
},
["Ultraxion Intro Cosmetic Lightning"] = {
109397,
109399,
109402,
109403,
109404,
109407,
109408,
109412,
},
["Portals"] = {
109400,
109401,
},
["Shackles of Ice"] = {
109423,
},
["Out of Bounds!"] = {
109433,
225001,
378838,
378839,
406849,
},
["Events Unfold"] = {
109438,
109439,
109451,
109452,
109453,
109498,
109499,
109500,
109501,
109502,
109503,
109660,
109661,
109662,
109663,
110946,
110952,
},
["Deck Fire"] = {
109445,
110095,
},
["Summon War Serpent"] = {
109469,
127885,
},
["Deck Fire Spawn"] = {
109470,
},
["Hagara Facing"] = {
109474,
},
["Dragon Soul"] = {
109475,
109707,
109726,
467861,
},
["Calm Maelstrom Skybox"] = {
109480,
},
["Full Beer Cart"] = {
109481,
109493,
109494,
},
["Summon Beer Cart"] = {
109486,
109510,
},
["Chuck Keg"] = {
109488,
109489,
109490,
118273,
},
["Ride Beer Cart"] = {
109495,
},
["Thundering Palm"] = {
109497,
},
["Rift of Doubt"] = {
109504,
},
["Summon Controller"] = {
109506,
111185,
111254,
122988,
123272,
135246,
154454,
162109,
163925,
164040,
},
["Summon Ook-Ook"] = {
109511,
},
["Knocking B: Phase Aura"] = {
109514,
},
["Dialogue"] = {
109518,
109519,
109520,
109521,
109522,
109523,
109524,
109644,
109645,
109646,
109647,
109648,
109652,
109653,
109675,
110440,
},
["Open Eye of Eternity Portal"] = {
109527,
},
["Blessing of Windfur"] = {
109536,
},
["Blessing of Goldendraft"] = {
109537,
},
["Blessing of Bramblestaff"] = {
109538,
},
["Storm Pillar"] = {
109541,
109563,
},
["Despawn Mammoth Orphan"] = {
109555,
},
["Storm Pillars"] = {
109557,
},
["Knocking on the Door"] = {
109559,
},
["Jade Fury"] = {
109643,
},
["Jadefication - ReadyBow"] = {
109651,
},
["Engine Sound"] = {
109654,
},
["Lifebinder Res"] = {
109655,
},
["Despawn Master Shang Xi and Update Auras"] = {
109656,
},
["Blackhowl's Will"] = {
109664,
},
["Return to the Temple[PH ICON]"] = {
109668,
},
["Hagara Lightning Axes"] = {
109670,
},
["Hagara Frost Axes"] = {
109671,
},
["Spider Lunge"] = {
109677,
},
["Twilight Spawn"] = {
109684,
109906,
},
["Mask of Doubt"] = {
109705,
148365,
},
["Blackhowl's Rage"] = {
109706,
},
["Trigger Aspect Yell"] = {
109708,
109727,
},
["Lifebinding"] = {
109756,
},
["Cleaning House: Defeated Mudmug, Blackout"] = {
109757,
},
["Cleaning House: Defeated Li Li, Blackout"] = {
109758,
},
["Cleaning House: Defeated Chen, Blackout"] = {
109759,
},
["Cleaning House: Enter Dungeon, Blackout"] = {
109760,
},
["Cheer Up, Yi-Mo: Summon Attacker"] = {
109768,
},
["Portal Corruption"] = {
109809,
},
["Item - Dragon Soul - Proc - Str Tank Sword LFR"] = {
109829,
},
["Item - Dragon Soul - Proc - Str Tank Sword Heroic"] = {
109832,
},
["Teleport Single - To Wyrmrest Summit"] = {
109835,
},
["Item - Dragon Soul - Proc - Str Melee 2H Sword LFR"] = {
109839,
},
["Item - Dragon Soul - Proc - Str Melee 2H Sword Heroic"] = {
109841,
},
["Item - Dragon Soul - Proc - Int Versatile Staff LFR"] = {
109843,
},
["Trigger Bronze Taxi Event"] = {
109845,
},
["Item - Dragon Soul - Proc - Int Versatile Staff Heroic"] = {
109846,
},
["Item - Dragon Soul - Proc - Int Spirit Mace 1H LFR"] = {
109848,
},
["Item - Dragon Soul - Proc - Int Spirit Mace 1H Heroic"] = {
109850,
},
["Item - Dragon Soul - Proc - Int Hit Dagger LFR"] = {
109853,
},
["Item - Dragon Soul - Proc - Int Hit Dagger Heroic"] = {
109855,
},
["Item - Dragon Soul - Proc - Agi Ranged Gun LFR"] = {
109857,
},
["Item - Dragon Soul - Proc - Agi Ranged Gun Heroic"] = {
109859,
},
["Item - Dragon Soul - Proc - Agi Melee Polearm LFR"] = {
109862,
},
["Item - Dragon Soul - Proc - Agi Melee Polearm Heroic"] = {
109865,
},
["Item - Dragon Soul - Proc - Agi Melee 1H Axe LFR"] = {
109866,
},
["Item - Dragon Soul - Proc - Agi Melee 1H Axe Heroic"] = {
109873,
},
["Zon'ozz Whisper: Aggro"] = {
109874,
},
["Zon'ozz Whisper: Intro"] = {
109875,
},
["Zon'ozz Whisper: Death"] = {
109876,
},
["Zon'ozz Whisper: Slay"] = {
109877,
},
["Zon'ozz Whisper: Phase"] = {
109878,
},
["Zon'ozz Whisper: Shadows"] = {
109879,
},
["Zon'ozz Whisper: Void"] = {
109880,
},
["Improved Dismantle"] = {
109882,
109883,
},
["Arcane Infused Weapon"] = {
109886,
109887,
},
["Arcane Infused Armor"] = {
109892,
109893,
},
["Yor'sahj Whisper: Intro"] = {
109894,
},
["Yor'sahj Whisper: Aggro"] = {
109895,
},
["Yor'sahj Whisper: Death"] = {
109896,
},
["Yor'sahj Whisper: Slay"] = {
109897,
},
["Yor'sahj Whisper: Minions"] = {
109898,
},
["Yor'sahj Whisper: Corruption"] = {
109899,
},
["Mostrasz Speaks While Flying"] = {
109902,
},
["Twilight Escape"] = {
109904,
},
["Reduced Threat Generation"] = {
109905,
},
["Wrathion's Fury"] = {
109920,
},
["Legendary Wings"] = {
109921,
},
["Fahrad's True Form"] = {
109922,
},
["Fahrad's Death"] = {
109923,
},
["Wrathion's True Form"] = {
109924,
},
["Clean up Cutscene and Drop Phase"] = {
109925,
},
["Force Player to Clean Up Cutscene"] = {
109926,
},
["Shadowstep Killer"] = {
109932,
109938,
},
["Darkmoon Firewater"] = {
109933,
185562,
},
["Assassin's Sight"] = {
109934,
109935,
},
["Assassin's Sight Cosmetic"] = {
109936,
109937,
},
["Item - Dragon Soul Legendary Daggers"] = {
109939,
109956,
109960,
},
["Destroy Pillar"] = {
109940,
},
["Shadows of the Destroyer"] = {
109941,
},
["Immune NPC"] = {
109942,
},
["Taste of Flesh"] = {
109943,
},
["Crystalline Geode"] = {
109946,
151112,
},
["Elementium-Coated Geode"] = {
109947,
},
["Perfect Geode"] = {
109948,
},
["Fury of the Destroyer"] = {
109949,
109950,
},
["Cadaver Toss"] = {
109952,
},
["Reveal the Shadows"] = {
109954,
},
["Spirit Shell"] = {
109964,
114908,
},
["Blazing Shadows"] = {
109968,
109969,
109970,
109980,
109981,
109988,
},
["Fire Dragon Soul"] = {
109971,
110065,
},
["Stay Out!"] = {
109972,
109976,
109977,
110966,
134810,
},
["Winter's Little Helper Unsummon"] = {
109978,
},
["Father Winter's Helper Unsummon"] = {
109979,
},
["Anti-Exploit LOS Check"] = {
109983,
109984,
},
["Volatile Munitions"] = {
109985,
109986,
},
["Stable Munitions"] = {
109987,
},
["Asleep on the Job"] = {
109989,
},
["Launch Quest - The Calculator"] = {
109991,
},
["Veil"] = {
109992,
110002,
130705,
178888,
178892,
},
["Master Pit Fighter"] = {
109993,
109996,
120411,
},
["Pit Fighter"] = {
109994,
109995,
173455,
},
["Placeholder"] = {
109997,
109998,
453350,
461147,
461148,
},
["Rosary"] = {
109999,
110000,
},
["I am an Arcane Storage Unit"] = {
110005,
},
["Halthar's Defense"] = {
110006,
},
["High Shaman's Feint"] = {
110007,
},
["Flame of Zhu's Watch"] = {
110027,
},
["Soul of the Aspects"] = {
110029,
},
["Experiment 12-B"] = {
110039,
},
["Corrupted Night Elf Eyes"] = {
110048,
},
["Heart of the Aspects"] = {
110051,
},
["Gilneas Fail Teleport Cover"] = {
110059,
},
["Fire Dragon Soul Aspects"] = {
110067,
},
["Distract Demons Stationary"] = {
110082,
},
["Teleport Players - Courtyard Portal 1 Fixed"] = {
110083,
},
["Teleport Players - Courtyard Portal 2 Fixed"] = {
110084,
},
["Teleport Players - Courtyard Portal 3 Fixed"] = {
110085,
},
["Teleport Players - Courtyard Boss Fixed"] = {
110086,
},
["Teleport Players - Azshara's Palace Fixed"] = {
110087,
},
["Teleport Players - Well of Eternity Fixed"] = {
110088,
},
["Teleport Players - Courtyard Entrance Fixed"] = {
110089,
},
["Teleport Players - Azshara's Overlook Fixed"] = {
110090,
},
["Deck Fire Damage Periodic"] = {
110092,
},
["Memorial Flame"] = {
110093,
},
["Sabotaging"] = {
110097,
152744,
153064,
165603,
211643,
246520,
252164,
281102,
442595,
},
["Shadow Claw"] = {
110098,
110549,
116128,
128059,
273653,
459210,
1271693,
},
["Shadows of Doubt"] = {
110099,
443436,
443437,
448560,
448561,
},
["Distract Demons 2"] = {
110100,
},
["Sludge Spew"] = {
110102,
110297,
215667,
},
["Trigger Out of Bounds!"] = {
110104,
},
["Rope Grip"] = {
110108,
},
["Spawn Sha Manifestation"] = {
110109,
},
["Presence of Bramblestaff"] = {
110113,
},
["Mirror Image Aura (With Weapons)"] = {
110115,
},
["Dismiss Kang Bramblestaff"] = {
110116,
},
["Sha Blast"] = {
110117,
114999,
117009,
122034,
138681,
},
["Sha Flay"] = {
110119,
},
["Sha Nova"] = {
110120,
129886,
145989,
},
["Distract Demon Missile"] = {
110121,
},
["Falling"] = {
110122,
140936,
150875,
307313,
324199,
350544,
351341,
351345,
357080,
358299,
1284473,
},
["Mostrasz Falls Down Stairs"] = {
110124,
},
["Shattered Resolve"] = {
110125,
307371,
397927,
397928,
},
["Water of Youth"] = {
110126,
},
["See Wrathion in Combat Ring"] = {
110128,
},
["Time Travel"] = {
110134,
110135,
110136,
},
["A Life For A Life"] = {
110145,
110148,
},
["Broadside"] = {
110153,
110157,
193356,
219015,
268246,
268260,
278439,
278441,
278443,
279577,
279585,
286409,
286437,
287937,
288067,
288070,
288077,
288078,
288209,
288211,
288212,
288214,
288218,
288220,
288223,
290242,
290881,
1239445,
1239486,
1239488,
},
["Jump Charge Dest"] = {
110159,
194000,
268593,
281430,
281431,
285890,
351891,
355946,
355952,
1245709,
},
["(DND) Tonk Target Tracker (ENEMY VEHICLE)"] = {
110162,
},
["Possessed by Sha"] = {
110164,
},
["Apply Mask"] = {
110169,
110697,
115092,
},
["Silken Rope"] = {
110171,
},
["Summon Red Hatchling"] = {
110172,
110573,
},
["Summon Green Hatchling"] = {
110174,
110354,
110459,
110572,
127148,
},
["Summon Blue Hatchling"] = {
110175,
110353,
110458,
110571,
127149,
},
["Slippery"] = {
110182,
126236,
169593,
169598,
239420,
253709,
253710,
253713,
257833,
257949,
318684,
318689,
338760,
404573,
424269,
},
["Got A Barrel On The Head"] = {
110183,
},
["Barrel Off"] = {
110184,
},
["Pop Tiny Bubble"] = {
110186,
},
["Tiny Bubble"] = {
110187,
},
["Tiny Bubbles"] = {
110188,
401322,
},
["Watery Shield"] = {
110189,
110190,
110198,
},
["Pop Eddy's Bubble"] = {
110199,
},
["Summon Possessing Sha"] = {
110203,
},
["Lesser Sha Spawn Visual"] = {
110204,
},
["Orphan Demon Cleanup"] = {
110205,
},
["Weighted Blades"] = {
110211,
},
["Consuming Shroud"] = {
110214,
110215,
},
["Throw Banana"] = {
110216,
110217,
110220,
110221,
263700,
271645,
370998,
370999,
371043,
374095,
393945,
},
["See Monument in Combat Ring"] = {
110224,
},
["Legendary Replay Phase Aura"] = {
110225,
},
["Ping Roanlark"] = {
110229,
},
["Replace Red Serpent Egg"] = {
110237,
},
["Replace Green Serpent Egg"] = {
110238,
},
["Replace Blue Serpent Egg"] = {
110239,
},
["Banana Barrage"] = {
110240,
114143,
114144,
114145,
427661,
427662,
427663,
427664,
427665,
},
["Replace Serpent Egg"] = {
110242,
},
["Demon Marching Sound, Loop"] = {
110249,
},
["Sha Corrupted"] = {
110253,
},
["Corrupt Mind"] = {
110259,
114799,
},
["Attack Me [Do Not Translate]"] = {
110289,
},
["Word of Sha: Pain"] = {
110290,
},
["Word of Sha: Corruption"] = {
110291,
},
["Word of Sha: Doubt"] = {
110294,
},
["Burp"] = {
110296,
1266509,
},
["Noggenfogger Elixir [PH]"] = {
110298,
},
["Dampening"] = {
110310,
397766,
},
["Siphon Vitality"] = {
110312,
350339,
1256883,
1256887,
},
["Siphon Vitality (DND)"] = {
110315,
},
["Cheer Up, Yi-Mo: Outro Transition Trigger"] = {
110318,
},
["Word of Sha: Suffering"] = {
110323,
},
["Shado-pan Vanish"] = {
110324,
110443,
110451,
110454,
115410,
},
["Word of Sha: Agony"] = {
110326,
},
["Shado-pan Smoke Bombs"] = {
110331,
110347,
110348,
},
["Cheer Up, Yi-Mo: Outro Transition Effect"] = {
110333,
},
["Summon Instructor Skythorn"] = {
110338,
111047,
},
["Grow Herb"] = {
110349,
},
["Summon Blue Egg"] = {
110350,
},
["Summon Green Egg"] = {
110351,
},
["Summon Yellow Egg"] = {
110352,
},
["Summon Yellow Hatchling"] = {
110355,
110460,
127147,
},
["Chuck Meat"] = {
110356,
},
["Mysterious Seed (DND)"] = {
110366,
110369,
110370,
110371,
110372,
110373,
},
["Create Green Tea Leaf (DND)"] = {
110374,
},
["Create Rain Poppy (DND)"] = {
110375,
110376,
},
["Explode Ball"] = {
110377,
},
["Zen Master Archaeology"] = {
110394,
},
["Summon Manifestation of Despair"] = {
110397,
},
["Zen Master Blacksmith"] = {
110398,
},
["Zen Master Enchanter"] = {
110401,
},
["Zen Master Engineer"] = {
110404,
},
["Zen Master First Aid"] = {
110408,
},
["Zen Master Fishing"] = {
110412,
},
["Zen Master Herbalist"] = {
110415,
},
["Zen Master Scribe"] = {
110418,
},
["Zen Master Jewelcrafter"] = {
110421,
},
["Zen Master Leatherworker"] = {
110424,
},
["Zen Master Tailor"] = {
110427,
},
["Barreling Along: Holding 3 Barrels"] = {
110429,
},
["Pass My GUID as Dot Variable"] = {
110432,
},
["Create Osprey Brush"] = {
110434,
},
["Apply Directly to the Forehead: Mask Kill Credit"] = {
110437,
},
["Apply Directly to the Forehead: Citizen Cured Script Cast"] = {
110438,
},
["Sha Corruption Shrink Cloud"] = {
110441,
},
["Shado-pan Smoke Bomb"] = {
110444,
},
["Cosmetic - Loot Sparkles Med-Large (Mod Aura Vision 1)"] = {
110448,
},
["Bassgut Breathing"] = {
110449,
110450,
},
["General Trigger (Override Points) Demon Creator"] = {
110452,
},
["Apply Directly to the Forehead: Sha Repossess Citizen"] = {
110453,
},
["Feed Hatchling"] = {
110455,
},
["Create Saltback Meat"] = {
110456,
},
["Summon Hatchling"] = {
110457,
110569,
127146,
283159,
},
["Apply Directly to the Forehead: Mask Visual"] = {
110461,
},
["Nalice Transform [INTERNAL ONLY]"] = {
110464,
},
["Summon Chufa Cannon Target"] = {
110465,
},
["Chufa's Armor Cannon"] = {
110466,
110471,
110475,
},
["Chufa's Armor Barrage"] = {
110467,
},
["Reduce Parry and Block Chance 100%"] = {
110470,
},
["Zhu's Despair: Summon Epitome of Despair"] = {
110472,
},
["Zhu's Despair: Outro Transition 1"] = {
110473,
},
["Zhu's Despair: Outro Transition 2"] = {
110476,
},
["Summon Bees"] = {
110480,
278895,
},
["Roof Jump"] = {
110487,
},
["Dragon Soul Cosmetic (Charged)"] = {
110489,
},
["Fire Channelling"] = {
110494,
412655,
},
["Arcane Channelling"] = {
110495,
},
["Summon Hatchling Vehicle"] = {
110511,
},
["Snap"] = {
110514,
142996,
194469,
201152,
271295,
345669,
},
["Dust Visual"] = {
110518,
},
["Corporeal Return"] = {
110536,
110537,
110544,
},
["Zhu's Despair: Summon Ken-Ken"] = {
110552,
},
["Summon Groundbreaker Brojai"] = {
110553,
},
["[DNT] Force Cast Tried to Fly"] = {
110556,
},
["Ball Toss Shadow"] = {
110560,
465281,
},
["Summon Survive Krasarang Ambush"] = {
110561,
},
["Juggler"] = {
110562,
114718,
114743,
114744,
114745,
465264,
},
["Materia Medica Outro"] = {
110563,
},
["Why So Serious?: Outro"] = {
110564,
},
["Summon Target"] = {
110568,
175957,
465286,
},
["Missed the Ball!"] = {
110584,
465302,
},
["Shadow Area"] = {
110603,
110622,
},
["Summon Null Target"] = {
110605,
465307,
},
["Summon Manifestation of Despair Actor (Why So Serious?)"] = {
110606,
},
["Sad Rain Cloud"] = {
110613,
381714,
},
["Why So Serious?: Ken's Freakout"] = {
110616,
},
["Why So Serious?: See Ken's Cower"] = {
110620,
},
["Sentinel Vision"] = {
110623,
},
["Emote"] = {
110644,
131797,
154756,
227374,
465298,
},
["Whimsical Skull Mask"] = {
110648,
},
["Deathwing Buffeted Animkit"] = {
110649,
},
["Stormstout Fu"] = {
110653,
},
["Zhu's Despair: Summon Yi-Mo"] = {
110654,
},
["Unknown Evil Cosmetic Test"] = {
110656,
},
["Zhu's Despair: Intro Transition"] = {
110657,
},
["Sad Panda Town Weather - Medium"] = {
110666,
},
["Sad Panda Town Weather - Heavy"] = {
110667,
},
["Fleet Winds"] = {
110668,
},
["Cloud Ring"] = {
110669,
110678,
110679,
},
["Zhu's Despair: GT to Ken"] = {
110670,
},
["Cloud Ring Visual"] = {
110671,
110672,
110673,
129282,
},
["Cosmetic - Freeze Anim"] = {
110674,
},
["Zhu's Despair: Abandon Cleanup"] = {
110676,
},
["Ping Cloud"] = {
110677,
},
["Summon Serpent Vehicle"] = {
110680,
110732,
110847,
110856,
},
["Summon Green Serpent"] = {
110682,
110734,
110858,
110949,
110978,
111045,
},
["Riding Serpent"] = {
110699,
},
["Zhu's Despair: GT to Yi-Mo"] = {
110703,
},
["Kites"] = {
110723,
},
["Zhu's Despair: Yi-Mo Cured Credit"] = {
110729,
},
["Summon Blue Serpent"] = {
110733,
110857,
110948,
110977,
111044,
},
["Summon Red Serpent"] = {
110735,
110979,
111043,
},
["Summon Instructor Windblade"] = {
110736,
110875,
110976,
111042,
},
["Summon Rel'ara"] = {
110737,
},
["Ominous Presence"] = {
110740,
},
["Divine Star"] = {
110744,
110745,
122121,
122128,
383356,
390845,
390981,
},
["Guide Rope"] = {
110749,
110757,
110759,
},
["Summon Hemet Nesingwary Jr."] = {
110751,
},
["Summon Hemet Nesingwary"] = {
110752,
},
["Forcecast Summon Hemet"] = {
110754,
},
["Reset Parental Mastery"] = {
110756,
},
["Enchant Weapon - Pandamonium (DNT)"] = {
110764,
},
["Throw Watermelon"] = {
110769,
110973,
},
["Watermelon in the Face!"] = {
110770,
},
["Squash in the Face!"] = {
110771,
},
["Throw Squash"] = {
110772,
},
["Pumpkin in the Face!"] = {
110773,
},
["Throw Pumpkin"] = {
110774,
},
["Deadly Veggies"] = {
110775,
111268,
},
["Zhu's Despair: Force Cast Summon Epitome of Despair"] = {
110776,
},
["Zhu's Despair: Force Cast GT to Yi-Mo"] = {
110777,
},
["Failed"] = {
110779,
219296,
251312,
261380,
417173,
},
["Shot in the Dark"] = {
110781,
257505,
257506,
},
["Nozdormu Teleport Spell 1"] = {
110793,
},
["Nozdormu Teleport Spell 2"] = {
110794,
},
["Nozdormu Teleport Spell 3"] = {
110795,
},
["See Quest Invis 8 (Ken-Ken)"] = {
110796,
},
["Zhu's Despair: Force Cast See Ken-Ken Questgiver"] = {
110800,
},
["Got Flag 1"] = {
110815,
},
["Got Flag 2"] = {
110816,
},
["Got Flag 3"] = {
110817,
},
["Got Flag 4"] = {
110818,
},
["Got Flag 5"] = {
110819,
},
["Got Flag 6"] = {
110820,
},
["Got Flag 7"] = {
110821,
},
["Got Flag 8"] = {
110822,
},
["Got Flag 9"] = {
110823,
},
["Got Flag 10"] = {
110824,
},
["Floating Combat Text Bug"] = {
110834,
},
["The Beast is Near"] = {
110845,
},
["Looping Sit Anim Kit (Special, Non-Meditating)"] = {
110846,
},
["Overcharged Soul"] = {
110852,
111129,
},
["Summon Yellow Serpent"] = {
110859,
110950,
},
["Summon Rider 1"] = {
110860,
},
["Summon Rider 1 Mount"] = {
110861,
},
["Summon Rider 2 Mount"] = {
110862,
},
["Summon Rider 3 Mount"] = {
110863,
},
["Summon Rider 4 Mount"] = {
110864,
},
["Summon Rider 5 Mount"] = {
110865,
},
["Summon Rider 5"] = {
110866,
},
["Summon Rider 4"] = {
110867,
},
["Summon Rider 3"] = {
110868,
},
["Summon Rider 2"] = {
110869,
},
["Placement"] = {
110876,
},
["Emote - 'GO'"] = {
110879,
},
["1st Place"] = {
110880,
},
["2nd Place"] = {
110881,
},
["3rd Place"] = {
110882,
},
["4th Place"] = {
110883,
},
["5th Place"] = {
110884,
},
["6th Place"] = {
110885,
},
["Exit Vehicle"] = {
110911,
301149,
325934,
332640,
338564,
344248,
},
["Eastern Fire Aura"] = {
110939,
},
["Summon Eastern Fire Bunny"] = {
110940,
},
["Fiery Aura Small"] = {
110941,
},
["Charging Soul"] = {
110945,
},
["Cavernous Bellow"] = {
110947,
},
["Track Master Auras"] = {
110951,
},
["Hands of Purity"] = {
110953,
110954,
},
["Fanatical Strike"] = {
110956,
},
["Summon Northern Fire Bunny"] = {
110957,
},
["Northern Fire Aura"] = {
110958,
},
["Player Farm - Plots 1-4"] = {
110961,
},
["Player Farm - Summon Tilled Soil"] = {
110962,
},
["Player Farm - Summon Untilled Soil"] = {
110964,
},
["Player Farm - Summon Parched Green Cabbage"] = {
110965,
},
["Player Farm - Summon Growing Green Cabbage"] = {
110967,
},
["Purifying Flames"] = {
110968,
116016,
},
["Player Farm - Summon Ripe Green Cabbage"] = {
110970,
},
["Southern Fire Aura"] = {
110971,
},
["Summon Southern Fire Bunny"] = {
110972,
},
["Summon Doza"] = {
110974,
},
["Summon Dezco"] = {
110984,
},
["Summon Nala"] = {
110985,
},
["Summon Leza"] = {
110986,
},
["Summon Kang"] = {
110987,
},
["Summon Warpath"] = {
110999,
},
["Forcecast Summon Warpath"] = {
111000,
111001,
},
["Till Soil"] = {
111003,
115344,
},
["Ashweb Web"] = {
111009,
},
["Player Farm - Crop Where Am I?"] = {
111011,
},
["Player Farm - Plot You Are Here"] = {
111016,
},
["Arc Lightning Prevention"] = {
111018,
},
["Player Farm - Summon Plot 1"] = {
111019,
},
["Summon Leza's Voice"] = {
111020,
},
["Player Farm - Summon Plot 2"] = {
111021,
},
["Player Farm - Plot 1 Bit A Flag"] = {
111022,
},
["Player Farm - Plot 1 Bit B Flag"] = {
111023,
},
["Player Farm - Plot 1 Mod Bit A Flag"] = {
111025,
},
["Player Farm - Plot 1 Mod Bit B Flag"] = {
111026,
},
["Player Farm - Plot 1 Bit A Clear"] = {
111027,
},
["Player Farm - Plot 1 Bit B Clear"] = {
111028,
},
["Player Farm - Plot 1 Mod Bit A Clear"] = {
111029,
},
["Player Farm - Plot 1 Mod Bit B Clear"] = {
111030,
},
["Player Farm - Tilled"] = {
111034,
},
["Player Farm - Creator Check Heartbeat"] = {
111035,
},
["Summon Elder Anli"] = {
111048,
},
["Summon Jenova"] = {
111049,
},
["Cherry Blossom Shower"] = {
111083,
},
["Player Farm - Plot 2 Bit A Flag"] = {
111084,
},
["Player Farm - Plot 2 Bit A Clear"] = {
111085,
},
["Player Farm - Plot 2 Bit B Clear"] = {
111086,
},
["Player Farm - Plot 2 Bit B Flag"] = {
111087,
},
["Player Farm - Plot 2 Mod Bit A Flag"] = {
111088,
},
["Player Farm - Plot 2 Mod Bit A Clear"] = {
111089,
},
["Player Farm - Plot 2 Mod Bit B Clear"] = {
111090,
},
["Player Farm - Plot 2 Mod Bit B Flag"] = {
111091,
},
["Summon Flowers"] = {
111092,
},
["Plant Green Cabbage"] = {
111102,
},
["Player Farm - Green Cabbage Planted"] = {
111105,
},
["Summon Ashweb Hatchlings"] = {
111106,
},
["Pass Judgment"] = {
111107,
},
["Rusty Watering Can"] = {
111108,
251780,
274501,
},
["Tended"] = {
111109,
},
["Player Farm - Plot 1 Daily Bit Flag"] = {
111114,
},
["Player Farm - Plot 1 Daily Bit Clear"] = {
111115,
},
["Player Farm - Plot 2 Daily Bit Flag"] = {
111116,
},
["Player Farm - Plot 2 Daily Bit Clear"] = {
111117,
},
["Harvest Green Cabbage"] = {
111123,
},
["Player Farm - Harvested"] = {
111126,
},
["Baby Front"] = {
111135,
},
["Muffin Cosmetic"] = {
111148,
},
["Summon Player 1"] = {
111175,
111244,
},
["Summon Player 2"] = {
111176,
111245,
},
["Summon Player 3"] = {
111177,
111246,
},
["Summon Player 4"] = {
111178,
111247,
},
["Summon Player 5"] = {
111179,
111248,
},
["Summon Master 1"] = {
111180,
111249,
},
["Summon Master 2"] = {
111181,
111250,
},
["Summon Master 3"] = {
111182,
111251,
},
["Summon Master 4"] = {
111183,
111252,
},
["Summon Master 5"] = {
111184,
111253,
},
["Summon Camera Vehicle"] = {
111186,
111255,
},
["Portal to Kun-Lai Summit"] = {
111194,
},
["Free Captive"] = {
111206,
170007,
170019,
170021,
170022,
170023,
172710,
172711,
172712,
172713,
312101,
},
["Frigid Grasp"] = {
111209,
111239,
111856,
114886,
278542,
279684,
279685,
},
["Anduin Skin Sea Snake"] = {
111214,
},
["Blades of Light"] = {
111215,
111216,
111394,
112955,
193108,
403664,
},
["Dragon's Reach"] = {
111217,
},
["Summon Watermelon 1"] = {
111225,
},
["Summon Watermelon 2"] = {
111226,
},
["Summon Watermelon 3"] = {
111227,
},
["Ice Wall"] = {
111231,
122443,
122449,
122450,
122451,
122482,
134587,
205161,
250732,
265041,
302457,
352278,
353703,
354036,
355623,
397239,
397240,
397241,
},
["Sprite Shrine"] = {
111235,
},
["Blindside"] = {
111240,
121153,
141556,
141623,
328085,
},
["Foo Dog State"] = {
111241,
},
["Revive Guardian"] = {
111242,
},
["Phylactery Filled"] = {
111256,
},
["Rig to Explode"] = {
111260,
},
["Summon Explosives"] = {
111261,
},
["Throw Egg"] = {
111262,
111273,
141952,
1266874,
},
["Eat Small Egg"] = {
111265,
},
["Eat Medium Egg"] = {
111267,
},
["Punch Large Egg"] = {
111269,
},
["Deadly Squash"] = {
111270,
},
["Deadly Pumpkin"] = {
111272,
},
["Punch Trigger"] = {
111274,
},
["Blindfold"] = {
111276,
142221,
204813,
},
["Deadly Watermelon"] = {
111278,
},
["Summon Egg"] = {
111279,
161003,
242378,
242384,
},
["Summon Bird"] = {
111280,
},
["Attack Master"] = {
111302,
},
["Hold Small Egg"] = {
111313,
},
["Memorial Flame Impact"] = {
111314,
},
["Hold Medium Egg"] = {
111317,
},
["Heavy Armor"] = {
111323,
113959,
235614,
},
["Shield Barrier"] = {
111324,
},
["Dog Charge PH"] = {
111335,
},
["Fanaticism"] = {
111376,
314179,
},
["Draw Sha"] = {
111393,
111395,
111431,
},
["Roll Race Buff"] = {
111396,
},
["Surrender Health"] = {
111398,
},
["Burning Rush"] = {
111400,
137205,
175370,
176092,
176106,
176115,
176117,
178204,
201270,
201276,
201286,
202541,
202542,
202543,
202544,
202545,
456728,
456729,
456730,
},
["Calming Down"] = {
111406,
},
["Unflinching Resolve"] = {
111418,
},
["Fill Phylactery"] = {
111441,
},
["Speed Buff"] = {
111445,
277757,
},
["Revive Stoneplow Envoy"] = {
111446,
},
["Summon Yoon"] = {
111466,
111536,
114602,
},
["Ice Steps"] = {
111524,
},
["Summon Western Fire Bunny"] = {
111525,
},
["Western Fire Aura"] = {
111526,
},
["Smoke From Fire Wide"] = {
111534,
},
["Summon Mung-Mung"] = {
111537,
114605,
131310,
},
["Summon Fung"] = {
111538,
114604,
131321,
},
["Summon Mudclaw"] = {
111539,
114603,
},
["Harvest Glade Glimmer"] = {
111543,
},
["Cancel Intro Aura"] = {
111545,
},
["Death's Grasp"] = {
111570,
111573,
1263756,
1263763,
1263764,
1263766,
},
["Fire Tome"] = {
111574,
},
["Hungry Dog"] = {
111578,
111581,
111582,
111589,
111598,
},
["Sha Explosion"] = {
111579,
111812,
114340,
129696,
135902,
},
["Fiery Purge"] = {
111580,
},
["Dark Blaze"] = {
111585,
111587,
111609,
111628,
},
["Sha Burning"] = {
111588,
},
["Shatter Soul"] = {
111594,
111596,
115438,
209980,
209981,
210038,
219811,
219814,
219818,
219819,
219820,
219821,
222797,
222798,
222799,
222802,
321126,
328955,
395035,
395037,
395043,
},
["Shatter Oubliette"] = {
111595,
},
["Cauterize the Wound"] = {
111601,
111632,
},
["Ice Wrath"] = {
111610,
111616,
},
["Loot Pomfruit Ping"] = {
111625,
},
["Force Pomfruit"] = {
111626,
},
["Ink"] = {
111627,
185163,
195107,
314789,
314790,
},
["Wrack Soul"] = {
111631,
111637,
114658,
321038,
},
["Conjure Portal"] = {
111633,
114567,
400905,
},
["Bad Dog"] = {
111638,
},
["Chained"] = {
111641,
134728,
138549,
145572,
149249,
149250,
151543,
192195,
192196,
192198,
192200,
192214,
192485,
192486,
201792,
201793,
207879,
207892,
226146,
226172,
226182,
226197,
226199,
229367,
235205,
235207,
235208,
235210,
247913,
253251,
270388,
271027,
299155,
300162,
300163,
300165,
301788,
321309,
324708,
324709,
329895,
333788,
333904,
335360,
336590,
340337,
343528,
343546,
343654,
344216,
344945,
346165,
349956,
350701,
351319,
351954,
352180,
357940,
359100,
359894,
432223,
432231,
432232,
1224585,
},
["Blazing Soul"] = {
111642,
235365,
389176,
411008,
422067,
423530,
426898,
},
["Ink of Dreams"] = {
111645,
},
["Starlight Ink"] = {
111646,
},
["Angry Dog 1"] = {
111647,
},
["Angry Dog 2"] = {
111648,
},
["Unleashed Anguish"] = {
111649,
352013,
},
["Angry Dog 3"] = {
111650,
},
["Swirling Pool Aura"] = {
111651,
},
["The Great Water Hunt: Credit"] = {
111654,
},
["Mudmug Gathering Aura"] = {
111655,
},
["Summon Sabotaged Tank"] = {
111657,
},
["Dog Fixate, Apply"] = {
111658,
},
["Dog Fixate, Clear Last"] = {
111659,
},
["Dog Fixate, Clear All"] = {
111660,
},
["Smash!"] = {
111662,
111666,
313972,
333679,
333682,
333687,
433708,
},
["Tank Pulse"] = {
111663,
111664,
},
["Dog Fixate, Clear End"] = {
111665,
},
["Battering Headbutt"] = {
111668,
111671,
118685,
121468,
130772,
},
["Summon Books"] = {
111669,
141345,
141346,
205136,
},
["Resurrect Requirement"] = {
111672,
},
["Control Undead"] = {
111673,
},
["Reset Dog"] = {
111674,
},
["Summon Toothrow Skulker"] = {
111675,
},
["The Great Water Hunt: Attack Player"] = {
111676,
},
["Siphoning Water Globule"] = {
111677,
},
["Summon Waterbite Creeper"] = {
111679,
},
["Summon Glade Pincher"] = {
111680,
},
["Vulnerability Visual"] = {
111682,
},
["Swirling Sunfire"] = {
111683,
111720,
},
["Lilian Recombine Cosmetic"] = {
111687,
},
["Water Globule Explosion"] = {
111689,
},
["Purification Ritual"] = {
111690,
},
["The Great Water Hunt: Holding 2 Barrels"] = {
111692,
},
["The Great Water Hunt: Holding 3 Barrels"] = {
111693,
},
["The Great Water Hunt: Holding 1 Barrel"] = {
111694,
},
["Bowmen Dummy"] = {
111697,
111699,
},
["Apparitions"] = {
111698,
112060,
},
["Summon Swarm Bringer"] = {
111702,
},
["Stake Checker"] = {
111703,
111704,
},
["Shadowy"] = {
111705,
120767,
131234,
244816,
278370,
314787,
316646,
464040,
1215813,
1253899,
1268703,
},
["Spirit-Touched Water Effect"] = {
111709,
},
["Summon Adds"] = {
111714,
111740,
131260,
131261,
144489,
154467,
156694,
160959,
181156,
181301,
182262,
230262,
287161,
287440,
1249706,
},
["Bound Servant"] = {
111715,
231394,
231398,
},
["Bowmen Engulfing Mantid"] = {
111716,
111718,
},
["Dark Power"] = {
111719,
136507,
180054,
180238,
185105,
185106,
187484,
},
["Necrotic Pact"] = {
111722,
},
["Sunfire Explosion"] = {
111737,
},
["Ping Haohan"] = {
111741,
},
["Shadow Incineration"] = {
111752,
},
["Call Reinforcements"] = {
111755,
167979,
167980,
192072,
192073,
196563,
239954,
242717,
},
["Call Reinforcments"] = {
111756,
},
["Songweaver's Charm"] = {
111760,
},
["Bowmen Engage"] = {
111763,
111767,
},
["Extract Sha"] = {
111764,
111768,
111806,
111807,
},
["Launch Quest - The Arcanic Oubliette"] = {
111765,
},
["Periodic Trigger P2"] = {
111769,
},
["Cosmetic - Trapped Portal to Darnassus"] = {
111770,
},
["Demonic Gateway"] = {
111771,
113886,
113890,
113895,
113896,
113899,
113900,
113902,
113904,
113942,
120729,
130935,
138649,
143251,
154934,
159326,
159720,
160035,
160036,
168039,
176726,
176729,
207940,
207944,
210230,
211596,
211751,
233153,
233154,
233249,
233299,
233301,
234298,
236671,
236762,
311699,
361652,
362227,
1214675,
1214730,
1214740,
1216137,
1216138,
1218104,
1218334,
1219353,
1264230,
1264231,
1264264,
1264266,
},
["Unbound"] = {
111772,
443938,
},
["Shadow Shiv"] = {
111773,
111775,
276729,
},
["Spirit Barrage"] = {
111774,
125621,
125622,
134674,
168621,
168622,
168624,
256869,
256873,
256875,
256879,
329754,
},
["Shadow Shiv Vehicle Aura"] = {
111776,
},
["Meat Explosion"] = {
111778,
111779,
111780,
130618,
130620,
130621,
130622,
144378,
151953,
151954,
151957,
},
["Gift Turn-In"] = {
111784,
},
["Summon Ox Cart, Two Statues -> Village, Uneventful"] = {
111788,
},
["Give Favorite Gift"] = {
111791,
},
["Give Food"] = {
111795,
111799,
111815,
111817,
111819,
111821,
111823,
111825,
111904,
111906,
},
["Give Gift"] = {
111797,
111802,
111816,
111818,
111822,
111824,
111903,
111905,
1249821,
},
["Unholy Blade"] = {
111801,
},
["Free Ride"] = {
111803,
},
["Summon Ash"] = {
111808,
},
["Forcecast Summon Ash"] = {
111811,
},
["Summon Lyalia"] = {
111814,
111833,
},
["Exalted"] = {
111820,
},
["Ancient Poison"] = {
111826,
},
["Delivery Cart Start Trigger"] = {
111827,
},
["Spirit-Touched Water Effect Trial  01"] = {
111829,
},
["Darkmoon Card of Mists"] = {
111830,
},
["Summon Incursion Sentinel"] = {
111831,
111832,
},
["Forcecast Summon Incursion Sentinel"] = {
111834,
111835,
},
["Pack Instincts"] = {
111837,
111839,
},
["Pack Member"] = {
111838,
},
["Healthy"] = {
111840,
1240647,
},
["Refreshing Drink"] = {
111841,
1265140,
1265145,
},
["Refreshing Food"] = {
111842,
},
["Summon Vaeldrin"] = {
111843,
112872,
},
["Vaeldrin's Mind Vision"] = {
111844,
},
["Impale Disarm Self"] = {
111846,
},
["Retrieve Sword"] = {
111847,
},
["Cancel Impale"] = {
111848,
386952,
},
["Transfer Life"] = {
111849,
112853,
},
["Lightning Prison"] = {
111850,
117398,
117436,
122874,
244044,
},
["Loot Sparkles (Mod Aura Vision 2)"] = {
111851,
},
["Sunfire Blast"] = {
111853,
},
["Rusted Blade"] = {
111855,
222471,
},
["Darkmoon Card Creation"] = {
111857,
},
["Dead Sleep (Mushan)"] = {
111858,
},
["Grimoire: Imp"] = {
111859,
},
["Tiger Deck"] = {
111860,
},
["Ox Deck"] = {
111868,
},
["Crane Deck"] = {
111876,
},
["Serpent Deck"] = {
111884,
},
["Pandaren Spirit Kill Credit"] = {
111893,
},
["Dog Food"] = {
111894,
113098,
113099,
},
["Grimoire: Voidwalker"] = {
111895,
},
["Grimoire: Succubus"] = {
111896,
},
["Grimoire: Felhunter"] = {
111897,
},
["Grimoire: Felguard"] = {
111898,
},
["Tasty"] = {
111900,
122913,
},
["Tasty Taunt"] = {
111901,
},
["Inscribed Fan"] = {
111908,
},
["Inscribed Jade Fan"] = {
111909,
},
["Inscribed Red Fan"] = {
111910,
},
["Alynna's Report"] = {
111914,
},
["Pomharvest Firework"] = {
111915,
},
["Stuffed"] = {
111916,
139037,
214573,
214574,
424057,
428642,
1297945,
},
["Rain Poppy Staff"] = {
111917,
},
["Inscribed Crane Staff"] = {
111918,
},
["Inscribed Serpent Staff"] = {
111919,
},
["Ghost Iron Staff"] = {
111920,
},
["Inscribed Tiger Staff"] = {
111921,
},
["Extinguishing"] = {
111961,
280301,
282068,
282188,
313149,
1234587,
},
["Blanche's Boomer Brew Power Bar"] = {
112038,
},
["Shadowpan Firework"] = {
112039,
112875,
},
["Brew"] = {
112040,
474005,
1235477,
1236299,
1240540,
1240542,
},
["Shado-Pan Firework Explosion"] = {
112041,
},
["Threatening Presence"] = {
112042,
134477,
},
["Runescroll of Fortitude III"] = {
112045,
},
["Summon Mogu Reaver"] = {
112050,
},
["Forcecast Summon Mogu Reaver"] = {
112051,
},
["Small Aura"] = {
112052,
},
["Medium Aura"] = {
112053,
},
["Large Aura"] = {
112054,
},
["Orb of Power"] = {
112055,
121164,
121175,
121176,
121177,
125344,
125345,
125346,
125347,
127959,
141681,
383686,
399311,
},
["Arcanic Oubliette Victim"] = {
112056,
},
["Cosmetic Soul Rip (Lilian Voss)"] = {
112057,
112058,
},
["Enchant Chest - Mighty Resilience - Test Only"] = {
112059,
},
["Shadowpan Scout Found Credit"] = {
112061,
},
["Camo-vertex (pink-purple)"] = {
112062,
},
["Summon Lilian Voss' Spirit"] = {
112063,
},
["Small Zone Rectangle"] = {
112072,
},
["Medium Zone Rectangle"] = {
112073,
},
["Large Zone Rectangle"] = {
112074,
},
["Very Hungry Dog"] = {
112075,
112076,
112077,
112090,
112093,
},
["Cosmetic Soul Rip Beam (Spirit)"] = {
112081,
},
["Shadowpan Scout Speak Ping"] = {
112083,
},
["Shoot Sun"] = {
112085,
},
["Unsafe Passage: Kill Credit"] = {
112094,
},
["Small Zone Sphere"] = {
112097,
},
["Medium Zone Sphere"] = {
112098,
},
["Large Zone Sphere"] = {
112099,
},
["Glyph Ability"] = {
112104,
},
["Set Glyph"] = {
112105,
124403,
},
["Glyph of Hawk Feast"] = {
112429,
115943,
},
["Glyph of Burning Anger"] = {
112430,
115946,
},
["Glyph of Crackling Tiger Lightning"] = {
112462,
125931,
},
["Glyph of Honor"] = {
112464,
125732,
},
["Glyph of Rising Tiger Kick"] = {
112466,
125151,
},
["Glyph of Fighting Pose"] = {
112469,
125872,
},
["Heavens"] = {
112660,
},
["Hawk Feast"] = {
112792,
115944,
},
["Burning Anger"] = {
112793,
115993,
},
["Spectral Guise"] = {
112833,
119012,
119030,
119032,
},
["Survival Ring Flame Area"] = {
112834,
},
["Survival Ring Flame Power Bar"] = {
112836,
},
["Sprite Throw Star"] = {
112837,
},
["Summon Valley of Power Orb"] = {
112839,
},
["Cocoon"] = {
112844,
},
["Summon Cocoon Collision"] = {
112845,
},
["Summon Cocoon"] = {
112846,
},
["Clear Cocoon"] = {
112851,
},
["Vaeldrin's Infusion"] = {
112852,
},
["Sha-Struck"] = {
112855,
129572,
},
["Poisoned Throwing Star"] = {
112856,
},
["Aggressive Poison"] = {
112865,
},
["Summon Voidlord"] = {
112867,
},
["Summon Shivarra"] = {
112868,
267994,
},
["Summon Observer"] = {
112869,
168138,
},
["Summon Wrathguard"] = {
112870,
159005,
184351,
202967,
267995,
360609,
},
["Shadowpan Firework Player Trigger"] = {
112876,
},
["Survival Ring Flame Success Credit"] = {
112877,
},
["Primal Nutriment"] = {
112879,
140741,
},
["Unsafe Passage: Begin"] = {
112881,
},
["Unsafe Passage: Ambush 1"] = {
112886,
},
["Hozu Trap Smoke Cloud"] = {
112895,
},
["Drain Blood"] = {
112896,
274787,
292349,
},
["Battle Ring"] = {
112897,
292248,
292293,
297014,
442633,
1227534,
1227590,
},
["Battle Ring Attacker Ping"] = {
112898,
292301,
297015,
312205,
420519,
442634,
467623,
1227591,
},
["Battle Ring Area"] = {
112899,
},
["Unsafe Passage: Summon Ambusher A"] = {
112900,
},
["Unsafe Passage: Summon Ambusher B"] = {
112901,
},
["Unsafe Passage: Riverblade Volley"] = {
112903,
},
["Defeated Knockback"] = {
112905,
292499,
292506,
},
["Forcecast Defeated Knockback"] = {
112906,
292370,
292498,
292505,
},
["On Kill Proc"] = {
112907,
},
["Battle Ring Sanctuary"] = {
112909,
292465,
420518,
},
["+10 Victory Points!"] = {
112910,
},
["Volley of Hatred"] = {
112911,
},
["+3 Victory Points!"] = {
112912,
},
["+4 Victory Points!"] = {
112913,
},
["+5 Victory Points!"] = {
112914,
},
["Cancel Battle Ring"] = {
112915,
},
["Unsafe Passage: Arrow Visual"] = {
112916,
},
["Pool of Shadows"] = {
112918,
112929,
221212,
221213,
249469,
},
["Unarmored"] = {
112920,
113969,
113970,
116535,
153464,
},
["Summon Abyssal"] = {
112921,
112922,
140762,
140763,
157214,
157216,
157899,
157904,
159562,
159569,
159603,
159610,
159613,
159617,
159655,
159656,
159657,
159658,
159659,
159660,
159681,
164508,
170046,
},
["Unsafe Passage: Summon Ambusher C"] = {
112923,
},
["Unsafe Passage: Summon Ambusher D"] = {
112924,
},
["Summon Terrorguard"] = {
112926,
112927,
157897,
},
["Decapitating Strike"] = {
112930,
},
["Ring of Malice"] = {
112932,
112933,
112969,
131521,
131522,
},
["Leave Vehicle"] = {
112953,
213544,
219926,
219951,
219952,
252132,
394722,
1283279,
1304679,
},
["Brew Spew"] = {
112954,
},
["Carrot Breath Summon"] = {
112956,
},
["Unsafe Passage: Summon Refugees"] = {
112959,
},
["Open Keg Cosmetic"] = {
112960,
},
["Furlwind"] = {
112992,
112993,
},
["Eye of the Legion"] = {
112994,
172119,
172120,
172133,
},
["Scroll of Wisdom"] = {
112996,
},
["Unsafe Passage: Arrow Visual Until Canceled"] = {
113008,
},
["Nala's Report"] = {
113010,
},
["Hellfire Arrows"] = {
113017,
},
["Give Dog Food Bucket"] = {
113019,
},
["Touch of Weakness"] = {
113022,
},
["Unsafe Passage: Summon Refugee A"] = {
113026,
},
["Binan Village Intro Event: Summon Kun-Lai Refugee 000"] = {
113027,
},
["Throw Bucket of Meaty Dog Food"] = {
113029,
},
["Trigger Nearby Pandaren Spirit"] = {
113031,
},
["Unsafe Passage: Summon Refugee B"] = {
113032,
},
["Unsafe Passage: Summon Refugee C"] = {
113033,
},
["Unsafe Passage: Summon Refugee D"] = {
113034,
},
["Binan Village Intro Event: Summon Yaungol Invader 000"] = {
113035,
},
["Binan Village Intro Event: Kill Refugee 000"] = {
113036,
},
["Binan Village Intro Event: Kill Yaungol Invader 000"] = {
113038,
},
["Binan Village Intro Event: Summon Binan Warrior 000"] = {
113040,
},
["Unsafe Passage: Force Cast Ambush 1"] = {
113042,
},
["Secret Serpent Pearl Inscription"] = {
113044,
127022,
},
["Secret Crane Wing Inscription"] = {
113045,
127023,
},
["Secret Tiger Claw Inscription"] = {
113046,
127021,
},
["Secret Tiger Fang Inscription"] = {
113047,
127020,
},
["Secret Ox Horn Inscription"] = {
113048,
127024,
},
["Unsafe Passage: Koro's Roll"] = {
113053,
},
["Mistwalking"] = {
113066,
},
["Binan Village Intro Event: Summon Kun-Lai Refugee 001"] = {
113070,
},
["Binan Village Intro Event: Summon Yaungol Invader 001"] = {
113071,
},
["Binan Village Intro Event: Summon Binan Warrior 001"] = {
113077,
},
["Binan Village Intro Event: Kill Refugee 001"] = {
113079,
},
["Binan Village Intro Event: Kill Yaungol Invader 001"] = {
113080,
},
["Summon Rell Nightwind"] = {
113088,
},
["Force Demon Creator to Script Cast Points 0"] = {
113093,
},
["Demon Hunter's Aspect"] = {
113095,
},
["Unsafe Passage: Cancel Ambusher A Aura"] = {
113096,
},
["Unsafe Passage: Cancel Ambusher B Aura"] = {
113097,
},
["Dogs to Location"] = {
113106,
},
["Sleeping Dog"] = {
113114,
},
["D'uuurps Cosmetic"] = {
113118,
},
["Arcanic Oubliette"] = {
113119,
},
["Feldrake"] = {
113120,
},
["Ancestral Brewmaster Cosmetic"] = {
113124,
114955,
},
["Create Brew"] = {
113126,
},
["Unsafe Passage: Help Koro Up"] = {
113142,
},
["Generic Red Cat's Mark"] = {
113145,
},
["Unsafe Passage: GT to Koro"] = {
113146,
},
["Diminutive Cocoon"] = {
113149,
113151,
113152,
113823,
113824,
},
["Unsafe Passage: Ambush 2"] = {
113153,
},
["Unsafe Passage: Force Cast Ambush 2"] = {
113154,
},
["Unsafe Passage: Summon Ambusher E"] = {
113155,
},
["Unsafe Passage: Summon Ambusher F"] = {
113156,
},
["Unsafe Passage: Waylayer Slide Effect"] = {
113157,
},
["Unsafe Passage: Waylayer Slide Trigger"] = {
113158,
},
["Yaungol Slain"] = {
113161,
},
["Call Out Their Leader: Summon Yaungol War Leader"] = {
113165,
},
["Cancel Generic Quest Invisibility Detection 2"] = {
113166,
},
["Unsafe Passage: Cancel Ambusher E Aura"] = {
113172,
},
["Unsafe Passage: Cancel Ambusher F Aura"] = {
113173,
},
["Walking Target"] = {
113174,
},
["Diving Helmet"] = {
113175,
119689,
203260,
264846,
1213473,
},
["Unsafe Passage: Koro's Beatdown"] = {
113189,
},
["Unsafe Passage: Summon Scout Actor"] = {
113191,
},
["Cosmetic - Bloodlust (State Only)"] = {
113192,
},
["Jade Cloud Serpent"] = {
113199,
},
["Call Out Their Leader: Area Aura"] = {
113243,
},
["Faction Choice Trigger Spell: Alliance"] = {
113244,
},
["Faction Choice Trigger Spell: Horde"] = {
113245,
},
["Cosmetic - Fire"] = {
113258,
130483,
130492,
150436,
},
["Cosmetic - Smoke"] = {
113259,
185867,
329330,
},
["Generic Dummy Aura"] = {
113262,
114350,
119895,
130282,
131054,
135782,
136526,
143824,
288171,
},
["NPC Indicator"] = {
113270,
},
["Explosive Pain"] = {
113280,
113312,
114882,
},
["Combining Scraps"] = {
113282,
},
["Dit Da Jow"] = {
113285,
},
["Hit Medicine: Injured Binan Warrior Healing Tracker"] = {
113311,
},
["Intensity"] = {
113315,
113316,
113394,
246163,
246164,
434254,
1264649,
},
["Search Glassfin Villager"] = {
113343,
},
["Passed Out Drunk"] = {
113351,
},
["Into the Wilds: Credit and Item"] = {
113352,
},
["Restoring Shard"] = {
113354,
},
["Pesky Pod"] = {
113355,
},
["Launch Quest - Regroup"] = {
113358,
},
["Book Burner"] = {
113364,
113366,
},
["Yak Statuette Cosmetic"] = {
113365,
},
["Permanent Feign Death (Stun) (No Visual)"] = {
113368,
},
["Into the Wilds: I'm A Spear"] = {
113371,
},
["Dissipation"] = {
113379,
121094,
195993,
195997,
209360,
214369,
227379,
232896,
233167,
},
["Scan for Enemies"] = {
113384,
},
["Portal Effect: Dawnblossom"] = {
113391,
},
["Harsh Lesson"] = {
113395,
113420,
113473,
124003,
315254,
},
["Archery Target Dummy Vehicle Record"] = {
113399,
114877,
},
["Kill Credit - Peiji Alerage"] = {
113431,
},
["Kill Credit - Toya Flamelager"] = {
113432,
},
["Copy Name"] = {
113435,
},
["Heroic Defense"] = {
113436,
125574,
125575,
125576,
},
["Cosmetic - Monk Blackout Kick (State Only)"] = {
113443,
},
["Tainted by Anger"] = {
113468,
},
["Mushroom Grow"] = {
113499,
},
["Jolting Pain"] = {
113501,
454192,
454193,
},
["Summon Hozu Warrior"] = {
113502,
},
["Jade Strike"] = {
113503,
126949,
},
["Wind Sword"] = {
113504,
},
["Boss Emote - Emperor 1"] = {
113527,
},
["Boss Emote - Emperor 2"] = {
113528,
},
["Boss Emote - Emperor 3"] = {
113529,
},
["Boss Emote - Emperor 4"] = {
113530,
},
["Keg on Back"] = {
113532,
},
["Forcecast Player to Summon Flag"] = {
113538,
},
["Golden Lotus Banner, On The Ground"] = {
113540,
},
["Summon Lo Flamelager"] = {
113541,
113834,
},
["Golden Lotus Banner, Erect"] = {
113543,
},
["Golden Lotus Banner Interact Ping"] = {
113556,
},
["Refugee Camp Act II: Begin"] = {
113615,
},
["Burning Books"] = {
113616,
113620,
373919,
390521,
},
["Force Cast - Refugee Camp Act II: Begin"] = {
113617,
},
["Refugee Camp Act II: Ping to Begin"] = {
113619,
},
["Malyrian Infection"] = {
113624,
},
["Cosmetic - Loot Sparkles (2.00)"] = {
113628,
113994,
115909,
450113,
1304234,
},
["Pickup Dust"] = {
113635,
113640,
},
["Greater Dragon's Breath"] = {
113641,
113653,
113657,
114795,
},
["Staggering Shot"] = {
113642,
},
["Boneweaving"] = {
113647,
},
["Canopy Skitterer"] = {
113649,
},
["Hunter Commander Controller"] = {
113670,
113688,
},
["Grain Sack"] = {
113671,
130197,
},
["Drop Grain Sack"] = {
113681,
},
["Quickened Mind"] = {
113682,
},
["Cindergut Burn"] = {
113684,
113698,
},
["Phylactery Destroyed"] = {
113685,
},
["Summon Woven Boneguard"] = {
113686,
113803,
113820,
113821,
},
["Force Cast Free Mothfighter"] = {
113692,
},
["Boss Emote - Meditation Instruction"] = {
113693,
},
["Fixated Leap"] = {
113708,
124112,
},
["Trapped in Silk"] = {
113715,
},
["Summon Hozu"] = {
113716,
113717,
113718,
},
["Helpful Faeries"] = {
113720,
114887,
},
["Staggering Shot Dummy"] = {
113725,
},
["Whirl of Illusion"] = {
113730,
113737,
113774,
113775,
113808,
114048,
115130,
231622,
},
["The Murksweats"] = {
113732,
},
["Spirit Shift"] = {
113735,
184293,
184553,
},
["Whitepaw Fist"] = {
113736,
},
["Whitepaw Stun"] = {
113738,
},
["Force Cast Summon"] = {
113743,
},
["Summon Ren"] = {
113744,
},
["Force Cast Summon Ren"] = {
113745,
},
["Abandon Aura"] = {
113748,
},
["Wood Sprite Channel"] = {
113749,
},
["Water Vortex"] = {
113762,
123807,
},
["Rusting"] = {
113763,
113765,
296077,
395755,
432098,
},
["Firestorm Kick"] = {
113764,
113766,
},
["Burn the Rope"] = {
113771,
},
["Puff of Smoke"] = {
113777,
234620,
},
["Empowered Summoning"] = {
113782,
303679,
},
["Riot Shield Throw"] = {
113783,
},
["Crocolisk Frag"] = {
113790,
},
["Throw Archery Target"] = {
113791,
},
["Crocolisk Transform"] = {
113793,
},
["Blessing of Water"] = {
113797,
},
["Water Sprite Channel"] = {
113798,
124134,
},
["Revitalize Nature"] = {
113804,
113805,
123836,
},
["Wrath Storm"] = {
113806,
122302,
123862,
123863,
},
["Anti-Exploit Teleport"] = {
113817,
},
["Dissipate"] = {
113819,
137105,
137187,
142522,
143592,
248602,
251806,
255602,
256068,
258626,
261191,
280002,
280292,
1279148,
1286963,
},
["Falcon Punch"] = {
113826,
401292,
401293,
},
["Summon Syra Alerage"] = {
113835,
},
["Summon Actors"] = {
113837,
},
["Force Cast Summon Actors"] = {
113839,
},
["Force Cast Summon Syra Alerage"] = {
113840,
},
["Cosmetic - Ready Thrown (Upper Body) Anim Kit"] = {
113841,
},
["Taint of Anger"] = {
113843,
},
["Perfect Shot"] = {
113845,
},
["Last Resort"] = {
113846,
209258,
},
["Slaughter the Weak"] = {
113847,
},
["Dark Soul: Instability"] = {
113858,
},
["Dark Soul: Misery"] = {
113860,
},
["Carrying Treasure"] = {
113863,
113874,
113875,
113876,
363697,
387070,
387082,
},
["Kunzen Ritual Ember"] = {
113864,
},
["Improved Bone Shield"] = {
113865,
374715,
},
["Flash Bang"] = {
113866,
160066,
195636,
219679,
255645,
271741,
},
["Kunzen Ritual Beam"] = {
113870,
},
["Rotating Spirits"] = {
113871,
113872,
},
["Remove Talent"] = {
113873,
127649,
127650,
},
["Kunzen Ritual Area"] = {
113877,
},
["Kunzen Ritual Damage"] = {
113879,
},
["Sha Wall Crawler Despawn Aura"] = {
113887,
},
["Unsafe Passage: Arrow Visual Until Canceled (NE)"] = {
113888,
},
["Unsafe Passage: Arrow Visual Until Canceled (TA)"] = {
113889,
},
["Kick Ember"] = {
113891,
},
["Taxi: Glassfin Village to Dawnblossom"] = {
113893,
},
["Place Fireworks"] = {
113897,
},
["0 Green Charge"] = {
113930,
},
["0 Purple Charge"] = {
113931,
},
["Ready Cannon"] = {
113933,
},
["Carrying Treasure Cancel"] = {
113940,
},
["Create Stew"] = {
113950,
},
["Drop Gold"] = {
113951,
113954,
113956,
},
["Taking a Nap"] = {
113955,
},
["Inspire Crane Wing Defender"] = {
113958,
},
["Crane Temple - Transform to Haunt of Despair"] = {
113960,
},
["Wail of Despair Effect"] = {
113961,
},
["Quill Barb"] = {
113967,
},
["Pandaren Tea Set"] = {
113968,
},
["Pandaren Game Board"] = {
113971,
},
["Twin Stein Set of Brewfather Quan Tou Kuo"] = {
113972,
},
["Walking Cane of Brewfather Ren Yun"] = {
113973,
},
["Empty Keg of Brewfather Xin Wo Yin"] = {
113974,
},
["Carved Bronze Mirror"] = {
113975,
},
["Gold-Inlaid Porcelain Funerary Figurine"] = {
113976,
},
["Apothecary Tins"] = {
113977,
},
["Pearl of Yu'lon"] = {
113978,
},
["Standard of Niuzao"] = {
113979,
},
["Umbrella of Chi-Ji"] = {
113980,
},
["Spear of Xuen"] = {
113981,
},
["Manacles of Rebellion"] = {
113982,
},
["Cracked Mogu Runestone"] = {
113983,
},
["Terracotta Arm"] = {
113984,
},
["Petrified Bone Whip"] = {
113985,
},
["Thunder King Insignia"] = {
113986,
},
["Edicts of the Thunder King"] = {
113987,
},
["Iron Amulet"] = {
113988,
},
["Warlord's Branding Iron"] = {
113989,
},
["Mogu Coin"] = {
113990,
},
["Worn Monument Ledger"] = {
113991,
},
["Quilen Statuette"] = {
113992,
130486,
},
["Anatomical Dummy"] = {
113993,
130505,
},
["CLICK ME!"] = {
113995,
},
["Wail of Despair"] = {
113998,
},
["Bone Spike"] = {
113999,
321654,
321662,
321756,
339642,
339647,
339650,
339652,
1292613,
1292615,
1292616,
1292617,
1305703,
1305704,
1305705,
1305767,
1305768,
1305771,
1311772,
},
["Jolt"] = {
114000,
167594,
183369,
214485,
216755,
263318,
269616,
269672,
271149,
277164,
279000,
285311,
288000,
448684,
},
["Piercing Throw"] = {
114004,
114017,
114020,
114021,
114086,
114087,
},
["Deep Bellow"] = {
114006,
218117,
},
["Soulflame"] = {
114007,
114009,
202420,
242602,
},
["Slash Armor"] = {
114011,
},
["Anticipation"] = {
114015,
344994,
},
["Bull Rush"] = {
114016,
114019,
114031,
174460,
178948,
187406,
255654,
255723,
306398,
309655,
309659,
314371,
356457,
356458,
},
["Shroud of Concealment"] = {
114018,
115834,
115851,
115855,
262176,
264521,
264599,
264888,
275302,
297000,
297001,
297095,
360316,
471143,
},
["Toss Statue"] = {
114022,
},
["Vicious Wound"] = {
114026,
115774,
140274,
334960,
368651,
},
["Houndmaster Controller Aura"] = {
114027,
},
["Qu Mo Mask"] = {
114033,
},
["Oubliette Fatigue"] = {
114034,
},
["Houndmaster Controller, Dog Pause"] = {
114036,
},
["Wearing Qu Mo Mask"] = {
114037,
},
["Exorcising Manifestation of Anger"] = {
114040,
},
["Houndmaster Controller, Transition Pause"] = {
114041,
},
["Houndmaster Controller, Death Pause"] = {
114042,
},
["Gumweed"] = {
114054,
114058,
114060,
120013,
},
["Clear Voids"] = {
114055,
},
["Bloody Mess"] = {
114056,
114084,
160247,
272554,
315261,
381626,
},
["Soulflame Visual"] = {
114057,
},
["Wondrous Rapidity"] = {
114061,
114062,
},
["Flag Tracking Quest"] = {
114063,
118463,
234985,
267190,
278028,
286719,
298959,
299135,
300760,
302637,
302967,
302968,
302969,
302970,
346867,
371096,
423387,
423883,
425628,
425629,
425630,
425631,
428497,
428498,
428499,
428501,
428502,
428503,
428504,
428505,
428506,
428507,
431951,
432951,
447279,
1215022,
1246760,
1292545,
1294673,
1298241,
1298242,
},
["Clear Tracking Quest"] = {
114064,
129834,
},
["Ride Yak"] = {
114065,
114793,
305782,
},
["Wash Yak"] = {
114067,
},
["Force Cast Wash Yak"] = {
114068,
},
["Post Haste"] = {
114071,
1285160,
},
["Fresh Pine Scent"] = {
114072,
},
["Bone Cosmetic"] = {
114076,
114077,
},
["HUGE, SHARP TEETH!"] = {
114078,
114080,
114109,
},
["Bone Whirlwind"] = {
114079,
},
["Restorative Mists"] = {
114083,
294020,
},
["Vicious Streak"] = {
114085,
},
["Windlash"] = {
114089,
},
["Darkmoon Rabbit"] = {
114090,
},
["Windlash Off-Hand"] = {
114093,
},
["Summon Yak"] = {
114096,
306530,
306559,
},
["Soul of the Forest"] = {
114107,
114108,
114113,
158476,
158477,
158478,
168250,
168255,
},
["Summon Hijacked Yak"] = {
114115,
},
["Cosmetic - Rope (Breath -> LeftHand, Demon Creator)"] = {
114116,
},
["Monkey Tantrum"] = {
114117,
114140,
},
["Quest - Jade Forest (Gauging Our Progress: Shokia Credit)"] = {
114127,
},
["Quest - Jade Forest (Gauging Our Progress: Kiryn Credit)"] = {
114136,
},
["Yak Attack"] = {
114137,
},
["Quest - Jade Forest (Gauging Our Progress: Rivett Credit)"] = {
114138,
},
["Boiling Bloodthirst"] = {
114141,
114148,
114155,
},
["Erupting Pool of Anger"] = {
114146,
},
["Power Charge"] = {
114147,
225101,
},
["Slap Slap"] = {
114149,
},
["Abandon Quest Spell"] = {
114151,
},
["Unbreakable Spirit"] = {
114154,
1256763,
1256765,
},
["Summon Jombo Exposition"] = {
114156,
},
["Light's Hammer"] = {
114158,
114918,
114919,
122773,
135517,
158402,
158411,
158412,
215382,
215383,
414966,
},
["Studying"] = {
114159,
353692,
371146,
375086,
375750,
375805,
375806,
375813,
375819,
375827,
375835,
376061,
376067,
376068,
377674,
377675,
377677,
377678,
377682,
377683,
377684,
377685,
377686,
377688,
384364,
384369,
384370,
384371,
384372,
384373,
384375,
384418,
384421,
384422,
384423,
384424,
384426,
384427,
384428,
384891,
385483,
386533,
386534,
386535,
391591,
392063,
392118,
392779,
392780,
392781,
392782,
392783,
392784,
392785,
392786,
392787,
392788,
392789,
392923,
393123,
393124,
393125,
393126,
393127,
393128,
393129,
393130,
393131,
393132,
393133,
393134,
393135,
393136,
393137,
393138,
393139,
393140,
393141,
393142,
393144,
393145,
393153,
393154,
393155,
393156,
393157,
393158,
393159,
393160,
393161,
393162,
393163,
393224,
393225,
393226,
393227,
393228,
393229,
393230,
393231,
393232,
393233,
393234,
393235,
393236,
393237,
393238,
393239,
393240,
393241,
393242,
393243,
393244,
393245,
393328,
394217,
394221,
394222,
394223,
394224,
394225,
394226,
394227,
394228,
394229,
394230,
394232,
394233,
394234,
409538,
409540,
409544,
409545,
409547,
409549,
409550,
409551,
409559,
409561,
409562,
409563,
409566,
409567,
409568,
409570,
409571,
409573,
409575,
410035,
410036,
410037,
410038,
410039,
410040,
410041,
410042,
410043,
410044,
410045,
410046,
410047,
410048,
410049,
410050,
410051,
410052,
410053,
410054,
410055,
410056,
450698,
450793,
450818,
450819,
450821,
450824,
450827,
450828,
450835,
450836,
450840,
452259,
452260,
453371,
453372,
453440,
453443,
453444,
453447,
453448,
453450,
453452,
453453,
453454,
453455,
453456,
453880,
453883,
454023,
454355,
454358,
454451,
457715,
457717,
457718,
457719,
457720,
457721,
457722,
457723,
457724,
457725,
457726,
458432,
458477,
458681,
458690,
458719,
458722,
458726,
458728,
458729,
458731,
458733,
458734,
458738,
459885,
459886,
459887,
459888,
459889,
459890,
459891,
459892,
459893,
459894,
459895,
459896,
459897,
459898,
459899,
459900,
459901,
459902,
459903,
459904,
459905,
459906,
459907,
459908,
459909,
459910,
459911,
459912,
459913,
459914,
459915,
459916,
459917,
460234,
460240,
460258,
462138,
462141,
462142,
462143,
462144,
462146,
462902,
462903,
462904,
462905,
462906,
462907,
462908,
462909,
462910,
462911,
462912,
462913,
462914,
462915,
462916,
462917,
463199,
463200,
463201,
463202,
463203,
463204,
463205,
470728,
470729,
470730,
470731,
470732,
470733,
470735,
470736,
470737,
470738,
470739,
1215496,
1218643,
1218644,
1218645,
1218646,
1218647,
1218648,
1218649,
1218650,
1218651,
1218652,
1218653,
1223243,
1223324,
1225342,
1225344,
1225358,
1225644,
1225646,
1225652,
1225655,
1225656,
1225658,
1225660,
1225662,
1225666,
1225667,
1225668,
1225669,
1241733,
1241734,
1241735,
1241736,
1241737,
1241738,
1241739,
1241740,
1241741,
1241742,
1241743,
1241745,
1241747,
1241748,
1241749,
1241751,
1243844,
1250888,
1251165,
1251166,
1251168,
1251672,
1251673,
1251674,
1251675,
1258394,
1261784,
1261829,
1263262,
1263265,
1264572,
1264601,
1264602,
1264604,
1264607,
1264608,
1264609,
1264610,
1269210,
1269211,
1269212,
1270530,
1270531,
1270532,
1270533,
1270534,
1270535,
1270536,
1270537,
1270538,
1270539,
1270540,
1280988,
1280992,
1282284,
1282300,
1282301,
1282302,
1282303,
1282304,
1282305,
1282306,
1282307,
1282308,
1282309,
1294335,
1294802,
1294806,
1294808,
1294809,
1294810,
1294812,
1294813,
1294816,
1294818,
1294819,
1309200,
1309202,
},
["Quest - Jade Forest (Gauging Our Progress: Riko Credit)"] = {
114161,
},
["Holy Prism"] = {
114165,
114852,
114862,
114870,
114871,
121551,
121552,
},
["So Much Fury: Pool of Fury 01"] = {
114167,
},
["Summon Anointed Yak Herd"] = {
114169,
114501,
},
["Yak Herder"] = {
114171,
114534,
},
["Pool of Anger"] = {
114172,
},
["Despawn Anointed Yak Herd"] = {
114173,
},
["Clotting"] = {
114176,
},
["Meat Graft Death"] = {
114177,
},
["Meat Graft"] = {
114178,
},
["Flesh Horror Suicide"] = {
114179,
},
["So Much Fury: Pool of Anger 04"] = {
114180,
},
["Scarlet Protection"] = {
114185,
114219,
},
["Ride Vehicle Seat 1"] = {
114186,
},
["Seat 2 Despawn"] = {
114188,
},
["Lilian Voss Intro Beam Left"] = {
114194,
},
["So Much Fury: Cosmetic Beam to Jinyu Consumables"] = {
114195,
},
["Carry Jade"] = {
114196,
},
["Lilian Voss Intro Beam Right"] = {
114199,
},
["Lilian Voss Intro Beam Center"] = {
114200,
},
["Intro Gandling Channel"] = {
114201,
},
["So Much Fury: Cosmetic Shadowbolt to Fury Leviathan"] = {
114204,
},
["Skull Banner"] = {
114206,
385348,
385377,
},
["Taxi: Serpent's Spine to Statue Top"] = {
114210,
},
["Taxi: Statue Top to Serpent's Spine"] = {
114211,
},
["Bucking"] = {
114215,
},
["Binan Village: Area Trigger A Talk Controller Aura"] = {
114217,
},
["Taxi Spline - Fort Grookin to Ka Pao Rise"] = {
114218,
},
["Binan Village: Area Trigger E Talk Controller Aura"] = {
114220,
},
["Dummy Summon"] = {
114221,
},
["Binan Village: Area Trigger Mayor Talk Controller Aura"] = {
114224,
},
["Intro Ending"] = {
114225,
},
["Lilian Cosmetic"] = {
114231,
},
["Jade Delivery"] = {
114233,
},
["Binan Village: Area Trigger G Talk Controller Aura"] = {
114240,
},
["Death Blossom"] = {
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
337651,
337653,
337655,
341693,
},
["Binan Village: Area Trigger Apothecary Talk Controller Aura"] = {
114244,
},
["Placing Heirloom"] = {
114245,
},
["Cosmetic Channel"] = {
114252,
145431,
145479,
147392,
147449,
151839,
164714,
225782,
231433,
287547,
337217,
1225822,
1252439,
1252446,
1255201,
1267034,
1271695,
1271696,
1271697,
},
["Pre-Battle Meditation Initialize"] = {
114253,
},
["Class Dismissed"] = {
114254,
},
["Kun-Lai Pass: Area Trigger Commander Talk Controller Aura"] = {
114256,
},
["Call Dog"] = {
114259,
114260,
114390,
124927,
},
["Jinyu Mere: Area Trigger Questgivers Talk Controller Aura"] = {
114261,
},
["Reanimate Corpse"] = {
114262,
323838,
324000,
324009,
324016,
324023,
324025,
324066,
325009,
328974,
},
["Boss Hungry Dog"] = {
114265,
},
["Overwhelming Guilt"] = {
114272,
362481,
},
["Summon Essence of Sha"] = {
114273,
},
["Essence of Sha Spawn Effect"] = {
114275,
},
["Essence of Sha Transform"] = {
114276,
},
["So Much Fury: Fury Leviathan Dies"] = {
114277,
},
["Treant Form"] = {
114282,
176295,
201171,
},
["Ringing Ears"] = {
114283,
},
["Hopper Anim Replacement Set"] = {
114284,
},
["Vile Obscenity"] = {
114285,
},
["Blinking Explosion Cosmetic"] = {
114287,
114289,
},
["Plant Munitions"] = {
114288,
},
["Blinking Explosion Fuse"] = {
114290,
},
["Explosive Brew"] = {
114291,
116027,
441518,
453810,
},
["Summon Battle Goat"] = {
114292,
114294,
},
["Gravity Well Pet Trigger"] = {
114293,
},
["Pure Energy"] = {
114297,
},
["Tesla Arcs"] = {
114298,
114303,
114304,
},
["Astral Form"] = {
114302,
},
["Cosmetic - Stunned Sleep (Sleep Anim with Stun Head)"] = {
114305,
},
["Sha Haunt Missile Impact"] = {
114306,
},
["Sha Missile"] = {
114307,
128790,
},
["Player Summon Paos"] = {
114315,
},
["Cosmetic - Heal (Kneeling)"] = {
114325,
},
["Spirit Camo"] = {
114326,
},
["Grasp of the Jade"] = {
114331,
},
["Oracle Board"] = {
114332,
114348,
},
["Emperor's Omen: Reveal Panel 1"] = {
114334,
},
["Emperor's Omen: Reveal Panel 2"] = {
114335,
},
["Detect Quest Invis 5"] = {
114336,
},
["Detect Quest Invis 6"] = {
114337,
},
["Wipeout!"] = {
114342,
114345,
},
["Jade Mines Arrival Event: Dust Explosion Effect"] = {
114343,
},
["Jade Mines Arrival Event: Dust Explosion Trigger"] = {
114344,
},
["Monkey Idol: Explode Idol 001"] = {
114346,
},
["Dont Shrink Me Again"] = {
114347,
},
["Hopling Summoner 1"] = {
114351,
114352,
},
["Hopling Summoner 2"] = {
114353,
114354,
},
["Hopling Summoner 3"] = {
114356,
114357,
},
["Hopling Summoner 4"] = {
114358,
114359,
},
["Hopling Summoner 5"] = {
114360,
114361,
},
["So Much Fury: Pool of Anger 05"] = {
114362,
},
["Hopper Summoner (Explosive)"] = {
114363,
114364,
},
["Hoptallus Keg Scene"] = {
114366,
},
["Hoptallus Screech Sound"] = {
114367,
},
["Wasted"] = {
114370,
},
["Summon Pao 01"] = {
114375,
},
["Pa Pao Transform 01"] = {
114383,
},
["Flameborn"] = {
114384,
114447,
},
["Carbonation"] = {
114386,
115003,
116162,
116164,
116168,
116170,
},
["Summon Pao 02"] = {
114387,
},
["Summon Pao 03"] = {
114388,
},
["Sha Ping Paos"] = {
114389,
},
["Pao Kills Sha"] = {
114392,
},
["Scouting Report 02: Anduin Credit"] = {
114396,
},
["Fiery Candlestick"] = {
114399,
},
["Black Candle"] = {
114400,
114411,
114412,
114473,
},
["Binan Village: Area Trigger Admiral Taylor Talk Controller Aura"] = {
114402,
},
["Void Tendrils"] = {
114404,
131037,
131038,
131039,
189421,
245049,
277595,
369063,
1250691,
},
["Binan Village: Area Trigger General Nazgrim Talk Controller Aura"] = {
114405,
},
["Rising Flame"] = {
114410,
114435,
},
["Spider Mites"] = {
114418,
},
["Meditation Beam"] = {
114420,
},
["Pei-Back: GT to Huanying"] = {
114421,
},
["Weedkiller"] = {
114427,
},
["Weedwhacker"] = {
114429,
},
["Plant Spores"] = {
114430,
},
["Growing the Farm"] = {
114431,
114483,
114624,
},
["Pei-Back: Cancel Spiritbound"] = {
114433,
},
["Clear Auras (Subset)"] = {
114436,
},
["Killl Credit"] = {
114437,
},
["Boss Emote - Cinematic"] = {
114438,
},
["Throw Candle"] = {
114439,
211956,
},
["Pei-Back: GT to Pei-Zhi"] = {
114440,
},
["Hurled Dynamite"] = {
114443,
},
["Cosmetic - Smoking Corpse (Chest)"] = {
114444,
},
["Rising Flame Visual 2"] = {
114445,
114446,
},
["Tummy Trouble"] = {
114448,
},
["Dancing Blades"] = {
114449,
391683,
391688,
458120,
458125,
},
["Cure Tummy Trouble"] = {
114450,
},
["Cosmetic - On Fire"] = {
114452,
},
["Summon Ox Cart, Farmlands -> Temple"] = {
114453,
},
["Summon Ox, Farmlands -> Temple"] = {
114454,
},
["Blade Barrage"] = {
114456,
217221,
217222,
217226,
221866,
221867,
221876,
222543,
222596,
222600,
222604,
222605,
222615,
222670,
222686,
222688,
222690,
257870,
257871,
280293,
280295,
},
["Suspicious Footprints Identified"] = {
114457,
},
["Fizzy Bubbles"] = {
114458,
114459,
},
["Summon Storm Totem"] = {
114462,
127011,
},
["Wall of Suds"] = {
114466,
114467,
},
["Sudsy"] = {
114468,
114470,
},
["Crabs"] = {
114471,
},
["Bladed Bastion"] = {
114472,
114476,
},
["Flickering Flame"] = {
114474,
203949,
393308,
},
["Skin Like Wax"] = {
114479,
},
["Dashing Smile"] = {
114480,
},
["Idle Anim Dummy"] = {
114485,
},
["Working"] = {
114486,
186310,
189193,
255134,
263194,
446029,
453055,
1227346,
1278125,
1297042,
},
["Flying Kick Targeting"] = {
114495,
},
["Grab Carriage"] = {
114496,
},
["Glassfin Village War Prep"] = {
114497,
},
["Tiger Bomb: REFLECT!"] = {
114498,
},
["Tiger Bomb Interact Summon"] = {
114499,
},
["Weed War II: Training Complete"] = {
114503,
},
["Jump On Marmot"] = {
114505,
},
["Pest Problems: Summon Marmot N"] = {
114507,
},
["Pest Problems: Summon Marmot S"] = {
114508,
},
["Pest Problems: Summon Insects N"] = {
114509,
},
["Pest Problems: Summon Insects S"] = {
114510,
},
["Pest Problems: Get Sprayed"] = {
114511,
},
["Insect Swarmed"] = {
114512,
},
["[DNT] Quest Complete: A Fizzy Fusion TRACKER"] = {
114513,
},
["Summon Lost Dog"] = {
114514,
},
["The Burlap Blessing"] = {
114516,
128081,
},
["Pest Problems"] = {
114517,
114573,
},
["Pest Problems: Summon Marmot Close"] = {
114523,
},
["Pest Problems: Get Sprayed Visual"] = {
114525,
},
["Hammer Cosmetic"] = {
114530,
114531,
114532,
114533,
},
["Travel Incense"] = {
114535,
},
["Essence of Grummle"] = {
114536,
},
["[DNT] Quest Complete: Fun for the Little Ones TRACKER"] = {
114539,
},
["Burlap Trail Ambush pull"] = {
114544,
},
["Brew Bolt"] = {
114548,
115650,
115651,
115652,
116155,
118104,
147345,
},
["Hopper Summoner (Hammer)"] = {
114553,
114554,
},
["Summon Guard Dog"] = {
114555,
},
["Purgatory"] = {
114556,
123982,
235308,
},
["Totemic Storm"] = {
114562,
},
["Tank Target Summon Trigger"] = {
114563,
},
["Tank Target Summon"] = {
114564,
},
["Big Bessa's Cannon"] = {
114565,
114568,
},
["War Engine's Sights"] = {
114570,
},
["Pest Problems: Training Complete"] = {
114575,
},
["Throw Melon"] = {
114576,
114593,
294510,
},
["Summon Melon"] = {
114577,
},
["Burning Scroll"] = {
114580,
127401,
127403,
},
["Teleport to Scenario Start"] = {
114583,
319055,
},
["Dusty Spot"] = {
114584,
},
["Yoon's Poison"] = {
114586,
},
["Fung's Kite"] = {
114587,
},
["Lightning Channel [BACKUP]"] = {
114588,
},
["Use Melon"] = {
114590,
},
["Gauntlet Spell"] = {
114595,
},
["Clear Gauntlet Spell"] = {
114596,
},
["Sha Screech"] = {
114599,
122527,
},
["Master Shang Xi's Offering"] = {
114600,
},
["Final Event Aura"] = {
114606,
},
["Cancel Final Event Aura"] = {
114607,
},
["Move to First Cairn"] = {
114609,
},
["The Master's Flame"] = {
114610,
},
["Create The Master's Flame"] = {
114611,
},
["Jasmine Incense"] = {
114612,
},
["The Master's Flame, Cosmetic"] = {
114613,
},
["Silversage Incense"] = {
114618,
114619,
127769,
127771,
},
["Glassfin Village Training Ping"] = {
114622,
},
["Create Spicemaster Jin Jao's Payment"] = {
114623,
},
["Create Trader Jambeezi's Payment"] = {
114625,
},
["Create Innkeeper Lei Lan's Payment"] = {
114627,
},
["Create Lolo Lio's Payment"] = {
114628,
},
["Money Matters: Threatening Stance"] = {
114630,
},
["Farmhand Freedom: Summon Yaungol Overseer"] = {
114631,
},
["Healing Incense"] = {
114632,
167281,
167282,
410250,
},
["Enraging Incense"] = {
114633,
},
["Sha Can Awe: Summon Anduin Guardian"] = {
114640,
132342,
},
["Aura of Hope"] = {
114644,
1289629,
},
["Haunting Gaze"] = {
114646,
114650,
},
["Forest Remedy"] = {
114648,
},
["Receive Forest Remedy"] = {
114649,
},
["Burst of Hope"] = {
114651,
},
["Lost Hen"] = {
114652,
},
["Round 'Em Up: Interaction Spell"] = {
114653,
},
["Watery Illusion Removed"] = {
114655,
},
["Fiery Illusion Removed"] = {
114656,
},
["Captured Yak"] = {
114661,
},
["Blanche's Elixir of Replenishment"] = {
114663,
121951,
122076,
},
["Round 'Em Up: Area Trigger Dummy"] = {
114665,
},
["Deliver Lost Hen"] = {
114667,
},
["Pick Up Chicken"] = {
114668,
},
["Dunk Amorous Rooster"] = {
114669,
},
["Amorous Rooster"] = {
114670,
},
["Kick Wild Chicken"] = {
114671,
},
["Wild Prairie Chicken"] = {
114672,
},
["Chicken Jump"] = {
114673,
},
["Storm Totem Passive"] = {
114674,
},
["Expose Disguised Marmot"] = {
114676,
},
["Disguised Marmot"] = {
114677,
},
["Chicken Chasing: Create Chicken"] = {
114678,
},
["Taxi Spline - Glassfin Village to Ka Pao Rise"] = {
114679,
},
["Flame Spout Shadow"] = {
114688,
},
["Acid Bomb"] = {
114697,
115110,
115455,
115457,
115458,
330496,
448675,
448678,
448679,
448722,
449839,
449848,
451994,
452027,
454000,
},
["Summon Amberleaf Troublemaker"] = {
114698,
},
["New Holy Hand Grenade of the Resistance"] = {
114706,
},
["Cosmetic - Chef's Hat visual for Yaungol"] = {
114707,
},
["Percent Stat Buff"] = {
114708,
},
["Forcecast Summon Amberleaf Troublemaker"] = {
114710,
},
["Stamina Buff"] = {
114713,
},
["Grilled Plainshawk Leg"] = {
114714,
},
["Apple-Berry Hooch"] = {
114715,
},
["Attack Power Buff"] = {
114716,
},
["Spell Power Buff"] = {
114717,
},
["Haste Buff"] = {
114719,
},
["Melee and Ranged Haste Percent"] = {
114720,
},
["Crit Buff"] = {
114721,
160292,
},
["Mastery Buff"] = {
114722,
1245513,
},
["Vehicle: Hide Self and Passengers (Invis 1)(Broke)"] = {
114723,
},
["Spell Damage % Taken Debuff"] = {
114724,
},
["Reduce Armor 12 % Debuff"] = {
114727,
},
["Damage Taken % Debuff"] = {
114729,
},
["Reduce Damage Dealt Percent Debuff"] = {
114730,
},
["Reduce Cast Speed Percent Debuff"] = {
114732,
},
["Exploding Oil Barrel"] = {
114737,
114890,
123767,
},
["Disable Gift Dailies"] = {
114741,
},
["Brewback"] = {
114742,
},
["Snatch Master's Flame"] = {
114746,
},
["Wascally Werming: Grab Root Vegetable"] = {
114747,
},
["Chi-Ji Despair Beam Effect"] = {
114748,
},
["Wascally Werming: Eat Root Vegetable"] = {
114749,
},
["Chi-Ji Despair Beams Trigger"] = {
114750,
},
["Master Healing Potion"] = {
114752,
},
["Desecrated Oil"] = {
114761,
127562,
127563,
},
["Transmute: River's Heart"] = {
114766,
},
["Transmute: Wild Jade"] = {
114767,
},
["Master Mana Potion"] = {
114775,
},
["Transmute: Vermilion Onyx"] = {
114776,
},
["Transmute: Imperial Amethyst"] = {
114777,
},
["Transmute: Sun's Radiance"] = {
114778,
},
["Potion of Luck"] = {
114779,
135855,
},
["Transmute: Living Steel"] = {
114780,
},
["Transmute: Primal Diamond"] = {
114781,
},
["Transmute: Trillium Bar"] = {
114783,
},
["Transmute: Primordial Ruby"] = {
114784,
},
["Summon Tuffi"] = {
114788,
},
["Singing Songbird"] = {
114789,
},
["Crybaby Tears"] = {
114791,
},
["Crybaby Hozu"] = {
114792,
},
["Pandaren Rake"] = {
114796,
},
["Polyformic Acid Potion"] = {
114800,
124293,
124294,
124295,
124934,
},
["Aerialist's Kick"] = {
114805,
},
["Blazing Fists"] = {
114807,
114808,
452134,
452136,
},
["Bubble Spray"] = {
114811,
},
["Polyformic Acid Blast"] = {
114821,
},
["Shen-zin Su's Turtle Head Emerged"] = {
114825,
},
["Songbird Serenade"] = {
114826,
},
["Cancel Uniform"] = {
114839,
},
["Round 'Em Up: Flavor Yak Rope Channel"] = {
114840,
255536,
},
["Call of Despair"] = {
114849,
},
["Call of Despair Effect"] = {
114850,
},
["Exploding Shot Ground Impact"] = {
114853,
},
["Call of Despair Target Picker [DNT]"] = {
114856,
},
["Exploding Shot Ground"] = {
114861,
},
["Potion of Brutish Force"] = {
114874,
},
["Fuel Barrel"] = {
114875,
},
["Archery Target Dummy Ride Vehicle"] = {
114878,
},
["Hawk Rend"] = {
114881,
},
["Quest Turn-In"] = {
114883,
},
["See Shen-zin Su's Turtle Head Emerged"] = {
114885,
},
["See Shen-zin Su's Turtle Head Emerge"] = {
114888,
},
["Stone Bulwark Totem Passive"] = {
114889,
},
["See Shen-zin Su's Turtle Head Look Left"] = {
114892,
},
["Stone Bulwark"] = {
114893,
164597,
166584,
169732,
395871,
462844,
},
["Charm Daggin"] = {
114894,
},
["Launch Quest - Yakity Yak"] = {
114895,
117769,
},
["General Trigger to Shen-zin Su + Talk Anim 0"] = {
114898,
},
["End Honorable Combat"] = {
114901,
},
["Flame Thrower Cosmetic"] = {
114902,
},
["Cosmetic Flames"] = {
114904,
114905,
114910,
160132,
},
["Running"] = {
114907,
},
["Speed of the Tiger"] = {
114909,
},
["Chow Farmstead: Area Trigger Farmer Chow Talk Controller Aura"] = {
114912,
},
["Breakin' Stuff"] = {
114914,
},
["Nether Tempest"] = {
114923,
114954,
114956,
},
["Serpent's Spine Post Apacolypse"] = {
114926,
},
["Lightning Purge"] = {
114927,
},
["Cosmetic Earthquake (10s)"] = {
114928,
},
["Bloating Brew"] = {
114929,
},
["Bubbling Brew"] = {
114931,
140393,
},
["Yeasty Brew"] = {
114932,
},
["Sudsy Brew"] = {
114933,
119418,
},
["Fizzy Brew"] = {
114934,
},
["The Burlap Resolve"] = {
114935,
},
["Heroic Transition"] = {
114936,
120193,
},
["Player Farm - Plot 1 Guardian Aura"] = {
114937,
},
["Player Farm - Plot 2 Guardian Aura"] = {
114938,
},
["Healing Tide"] = {
114941,
114942,
127942,
127944,
143477,
143478,
145556,
145557,
146725,
146726,
146754,
146755,
255021,
270495,
270496,
},
["Freeze Anim (Ready 2H)"] = {
114946,
},
["Freeze Anim (Ready 2HL)"] = {
114947,
},
["Pile of Corpses"] = {
114951,
},
["Light Incense"] = {
114957,
1270474,
},
["Freeze Anim (Combat Wound)"] = {
114958,
},
["Freeze Anim (Stun)"] = {
114959,
},
["Incense: Burning Burlap"] = {
114960,
114961,
},
["Player Farm - Tutorial Quest - Getting the Seeds"] = {
114968,
},
["Animated"] = {
114969,
124338,
205650,
208870,
},
["A Zandalari Troll?: Soulraiser's Channel"] = {
114970,
},
["Tiger Bomb Target Picker"] = {
114981,
},
["Gale Winds"] = {
114994,
123633,
124069,
171471,
171475,
171476,
200908,
266015,
268187,
268188,
400142,
417368,
},
["Nature's Wrath"] = {
114997,
168040,
169574,
169575,
176264,
207674,
372381,
420334,
423862,
423863,
470478,
474150,
1258976,
},
["Torch Lighting"] = {
114998,
},
["Summon Gripping Hatred"] = {
115002,
},
["Debuff Spam Test"] = {
115005,
},
["Hozen Rage"] = {
115006,
},
["Chi Torpedo"] = {
115008,
118600,
118601,
119085,
119539,
},
["Focus Energy"] = {
115009,
115433,
},
["Grip of Hate"] = {
115010,
},
["Picking Up Packer Pack"] = {
115011,
},
["Packer Interact"] = {
115012,
},
["Swamp Smash"] = {
115013,
},
["Deadly Spores"] = {
115016,
116612,
},
["Swamp Gas"] = {
115017,
116560,
135494,
135495,
135496,
},
["Charged Touch"] = {
115020,
115021,
1236132,
1236161,
1236277,
1241242,
},
["Ride Raigonn"] = {
115022,
115023,
115085,
},
["Pristine Crane Egg"] = {
115027,
},
["Tap Oil"] = {
115029,
117812,
117814,
},
["Fling Mud"] = {
115030,
},
["Mount Form"] = {
115034,
210053,
},
["Ling-Ting's Herbal Journey"] = {
115037,
},
["Golden Verming Caught"] = {
115038,
},
["Earth Shattering"] = {
115039,
122142,
122143,
122144,
122145,
122146,
268078,
268079,
268216,
268218,
268219,
272758,
272759,
},
["Hozen Strike"] = {
115041,
},
["Mogujia: Area Trigger Bao Jian Talk Controller Aura"] = {
115042,
},
["Kill Credit - Pristine Crane Egg"] = {
115044,
},
["Player Farm - Tutorial Quest - Harvest"] = {
115047,
},
["Player Farm - Tutorial Quest - General Trigger to Yoon"] = {
115049,
},
["Great Wall Boss 3 Add Spawn Periodic Effect"] = {
115051,
},
["Great Wall Boss 3 Add Spawn Periodic Trigger"] = {
115052,
},
["Player Farm - Tutorial Despawn Growing Cabbages"] = {
115053,
},
["Gorge"] = {
115054,
115056,
126924,
126925,
134554,
134555,
314488,
443336,
443342,
443361,
443364,
443511,
450042,
450532,
1229474,
1262579,
1262581,
1262594,
1262595,
1262637,
1307098,
1307144,
},
["Explosive"] = {
115055,
155612,
158371,
170518,
412651,
412652,
412653,
412662,
469987,
1239166,
1241182,
},
["Boomer Brew Strike"] = {
115058,
115075,
},
["Player Farm - Tutorial Summon Ripe Cabbage"] = {
115061,
},
["Harvest EZ-Gro Green Cabbage"] = {
115063,
},
["Mudseer's Chant"] = {
115065,
},
["Player Farm - Tutorial Crop Loot - Tutorial Cabbage"] = {
115067,
},
["Insta-Gib"] = {
115068,
},
["Stagger"] = {
115069,
124255,
322522,
324393,
},
["A Zandalari Troll?: Ribbon of Souls Fountain"] = {
115071,
},
["Expel Harm"] = {
115072,
115129,
122400,
122405,
123367,
322101,
322102,
322104,
344939,
451968,
},
["Burning Courage"] = {
115079,
},
["Ferocious Claw"] = {
115083,
},
["Mount Speed Mod: 40% Ground Speed"] = {
115084,
},
["Furious Poison"] = {
115087,
},
["Sparkles Visual"] = {
115088,
},
["Player Farm - Criteria Debug - 00 All Untilled Soil"] = {
115089,
},
["Lashing Out in Fear"] = {
115093,
},
["Summon Manifestation of Fear"] = {
115094,
},
["Siphon Water"] = {
115097,
124667,
},
["Chi Wave"] = {
115098,
132463,
132464,
132466,
132467,
173527,
173545,
282354,
282370,
282371,
282372,
282373,
283776,
283958,
283959,
283962,
283965,
450380,
450391,
},
["Blanche's Boomer Brew Power Button"] = {
115101,
},
["Summon Shazboodle Exposition 001"] = {
115102,
},
["Summon Experienced Guide"] = {
115115,
},
["Raise Fallen Crusader"] = {
115139,
115140,
},
["Creature Spawner - Flying Mantids"] = {
115141,
115142,
},
["Panda Archer Instakill Flying Mantid"] = {
115146,
128514,
},
["Summon Empowering Spirits"] = {
115147,
},
["Summon Spirits Visual Periodic"] = {
115149,
},
["Summon Spirits Effect"] = {
115150,
154272,
},
["Renewing Mist"] = {
115151,
119607,
119611,
126608,
127735,
144080,
347561,
387999,
448430,
1238851,
1242480,
},
["Water Dance"] = {
115152,
115153,
},
["Pause Harm"] = {
115155,
},
["Empowering Spirit"] = {
115157,
},
["Spinning Slice"] = {
115160,
115161,
},
["Permanent Feign Death (Drowned Anim Kit + Stun)"] = {
115162,
},
["Corrupted Waters"] = {
115165,
115167,
117217,
117227,
239503,
},
["See Momo at Serpent's Spine"] = {
115171,
},
["Soothing Mist"] = {
115175,
117899,
125759,
129952,
131121,
131572,
132218,
165129,
165510,
172826,
193778,
198533,
209195,
209525,
248887,
260170,
328283,
344239,
1260617,
1268958,
},
["Zen Meditation"] = {
115176,
209153,
328682,
},
["Taxi Spline - Serpent's Spine to VotFW"] = {
115177,
},
["Momo Appears"] = {
115179,
},
["Dizzying Haze"] = {
115180,
116330,
118022,
},
["Claw Barrage"] = {
115183,
},
["Fear Sphere Passive"] = {
115187,
},
["Fear Sphere"] = {
115188,
},
["Toxic Shock"] = {
115195,
},
["Force Cast See Momo"] = {
115200,
},
["Monkey Idol Ritual Beam"] = {
115201,
115572,
115699,
},
["Fortifying Brew"] = {
115203,
120954,
122498,
201318,
243435,
292300,
325208,
388917,
458604,
},
["Sacrifice Hozen Shaman"] = {
115206,
115256,
115257,
},
["Force Cast See Jade Serpent Ride"] = {
115207,
},
["Monkey Idol: Summon Hozen 001"] = {
115208,
},
["Fear Spheres"] = {
115211,
},
["Tendon Slice"] = {
115217,
},
["Hydrolance Precast"] = {
115220,
},
["Summon Refugee"] = {
115221,
115223,
115230,
115267,
115285,
},
["Disoriented"] = {
115226,
167831,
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
["Hydrolance Precast Top"] = {
115227,
},
["Sha Trash Visual"] = {
115228,
},
["Hydrolance Precast Bottom"] = {
115229,
},
["Monkey Idol Impact"] = {
115235,
},
["Empower Zombie"] = {
115239,
115249,
115250,
},
["Void Shield Charge 1"] = {
115241,
},
["Void Shield Charge 2"] = {
115242,
},
["Void Shield Charge 3"] = {
115243,
},
["Player Farm - Despawn Crop"] = {
115244,
},
["Shadow Shield Charge 1"] = {
115245,
},
["Shadow Shield Charge 2"] = {
115246,
},
["Shadow Shield Charge 3"] = {
115247,
},
["Corrupt Kunchon"] = {
115248,
},
["Monkey Idol: Explode Idol 002"] = {
115251,
},
["Monkey Idol: Explode Idol 003"] = {
115252,
},
["Spawn Visual"] = {
115253,
180976,
202679,
254267,
254273,
349138,
388314,
},
["Lay Egg"] = {
115254,
134367,
255505,
340188,
},
["Empower Zombie Transform"] = {
115258,
},
["Lay Eggs"] = {
115259,
255516,
367469,
367473,
368265,
1276388,
1276389,
1276390,
1313541,
1313542,
},
["Monkey Idol: Summon Hozen 002"] = {
115260,
},
["Monkey Idol: Summon Hozen 003"] = {
115261,
},
["Consume Young"] = {
115263,
115280,
},
["Spear Fish - Miss"] = {
115264,
},
["Caravan Cart Start Trigger"] = {
115265,
},
["Coffer of Forgotten Souls"] = {
115272,
},
["Sear Magic"] = {
115276,
173512,
},
["Ox Cart Barrels"] = {
115283,
},
["Energizing Elixir"] = {
115288,
},
["Spirit Gale"] = {
115289,
115290,
115291,
},
["Swirlies"] = {
115292,
},
["Emerge From Snow - Kun Lai"] = {
115293,
},
["Mana Tea"] = {
115294,
115867,
115869,
173330,
197908,
459636,
},
["Guard"] = {
115295,
128849,
171452,
173343,
263060,
263063,
272880,
385212,
1249564,
1253255,
1298064,
1304368,
1313549,
1319915,
1319916,
1324281,
1328705,
},
["Evict Soul"] = {
115297,
115299,
115304,
115305,
115548,
},
["Creature - Fire Lotus Incense"] = {
115300,
},
["The Show Must Go On!: Surge Visual"] = {
115301,
},
["Quilen Freeze Standing Anim Kit"] = {
115302,
116412,
118468,
},
["Challenge Accepted: See Invis 15 Aura"] = {
115303,
},
["Ironskin Brew"] = {
115308,
322119,
},
["Evicted Soul"] = {
115309,
},
["Revival"] = {
115310,
297850,
356722,
466806,
},
["Summon Jade Serpent Statue"] = {
115313,
395487,
},
["Summon Black Ox Statue"] = {
115315,
163178,
},
["Despawn All Passengers"] = {
115318,
},
["Throwing Star"] = {
115319,
},
["Throwing Stars"] = {
115320,
125512,
},
["Player Farm - Tutorial Area Aura"] = {
115322,
},
["Tail Slap"] = {
115326,
131626,
},
["Player Farm - Tutorial Summon Untilled Soil"] = {
115327,
},
["Player Farm - Tutorial Summon Parched Cabbage"] = {
115329,
},
["Player Farm - Tutorial Summon Tilled Soil"] = {
115331,
},
["Player Farm - Tutorial Summon Growing Cabbage"] = {
115333,
},
["Summon Ji"] = {
115335,
115336,
115494,
117597,
118500,
120749,
},
["Summon Jojo"] = {
115337,
115338,
115495,
120345,
},
["Ping Jaluu"] = {
115342,
},
["Summon Mandori Gate NPCs"] = {
115343,
},
["Trigger Mandori Gate NPCs"] = {
115345,
},
["Trigger Pei-Wu Gate NPCs"] = {
115346,
},
["Plant EZ-Gro Green Cabbage"] = {
115347,
},
["Move Speed Decrease"] = {
115348,
115349,
},
["Fixate Anger"] = {
115350,
},
["Summon Pei-Wu Gate NPCs"] = {
115351,
},
["Aysa Guardian Aura"] = {
115352,
},
["Ji Guardian Aura"] = {
115353,
},
["Jojo Guardian Aura"] = {
115354,
},
["Feral Claw"] = {
115355,
385824,
},
["Windstrike"] = {
115356,
115357,
1223950,
},
["Mischief"] = {
115358,
225761,
1304551,
1304552,
1304553,
1304554,
1304830,
},
["Summon Mogu Assassin"] = {
115359,
115384,
},
["Windstrike Off-Hand"] = {
115360,
},
["In Tents Channeling: Shield Generator"] = {
115367,
},
["Spear Fish"] = {
115369,
},
["Quiet Suicide"] = {
115372,
149421,
163832,
167319,
173279,
177623,
186875,
204576,
241441,
241442,
245885,
257510,
257511,
257520,
257521,
257523,
257524,
258045,
258046,
265245,
265246,
283087,
283089,
290407,
291103,
291104,
291259,
291260,
298149,
325159,
328036,
328041,
331371,
339099,
344817,
346363,
349877,
349878,
349897,
352307,
352313,
352314,
361529,
361530,
361637,
362335,
362340,
362923,
363745,
363747,
366579,
373122,
373125,
456524,
1245160,
1245162,
1249819,
1250955,
1256755,
1256758,
1289091,
},
["Player Farm - Criteria Debug - All Tutorial Untilled"] = {
115383,
},
["Tutorial Tended"] = {
115387,
},
["Peck"] = {
115388,
119594,
121908,
134537,
162921,
171186,
222179,
229126,
255975,
256498,
258823,
265347,
316974,
331044,
331046,
340798,
355664,
377344,
392322,
394628,
429803,
1243939,
1244958,
1250996,
1264402,
},
["Darting Carp Death"] = {
115389,
},
["Player Farm - Criteria Debug - All Tutorial Parched"] = {
115390,
},
["Player Farm - Criteria Debug - All Tutorial Growing"] = {
115391,
},
["Mana Flare"] = {
115394,
218449,
},
["Summon Mogu Marauder"] = {
115395,
},
["Black Ox Brew"] = {
115399,
},
["Summon Mogu Deathcaller"] = {
115400,
},
["Ji-Lu's Cart Supplies"] = {
115402,
},
["Jade Spirit Strike"] = {
115405,
},
["Cancel Necrotic Pact"] = {
115406,
},
["Shadow Curtain"] = {
115407,
},
["Shadow Curtain Stalker Cosmetic"] = {
115409,
},
["Shan'ze Curse"] = {
115417,
},
["Gale Force"] = {
115419,
115421,
128137,
261825,
263776,
263777,
263778,
263779,
274822,
274829,
376467,
376475,
376755,
376760,
376767,
404461,
404465,
451580,
451582,
451585,
1251369,
1276798,
1289059,
1289062,
1289065,
1289086,
1289090,
1292460,
1310712,
1310713,
1310714,
1310715,
1310716,
1310717,
1311803,
1315239,
1327777,
},
["Trigger Hermit Hut NPCs"] = {
115420,
},
["Shan'ze Spirit Apparition"] = {
115423,
115432,
115434,
115439,
},
["Summon He Softfoot"] = {
115424,
126846,
127673,
},
["Summon Mandori Door"] = {
115426,
},
["Krastinovian Achievement Spell"] = {
115427,
},
["Focus Energy Aura Canceller"] = {
115429,
},
["Cosmetic - Red Arrow"] = {
115431,
},
["Summon Pei-Wu Door"] = {
115435,
},
["Savage Cleave"] = {
115436,
265019,
},
["Place Explosives"] = {
115437,
},
["Mandori Gate Entrance Credit"] = {
115442,
},
["Pei-Wu Gate Entrance Credit"] = {
115443,
},
["Lilian Voss Achievement Spell"] = {
115444,
},
["Ji-Lu's Cart"] = {
115445,
},
["Detox"] = {
115450,
173335,
209192,
218164,
},
["Release Old Poot Poot"] = {
115452,
116424,
},
["It Does You No Good In The Keg: Holding 8 Kegs"] = {
115454,
},
["It Does You No Good In The Keg: Holding 6 Kegs"] = {
115461,
},
["It Does You No Good In The Keg: Holding 4 Kegs"] = {
115462,
},
["It Does You No Good In The Keg: Holding 2 Kegs"] = {
115463,
},
["Healing Sphere"] = {
115464,
123033,
123055,
125355,
128641,
128643,
128824,
163212,
202531,
205234,
224863,
386049,
386057,
},
["Summon Ji-Lu's Cart"] = {
115468,
},
["Mount Neverrest Cart Caravan"] = {
115475,
},
["Get Moving"] = {
115479,
123733,
154955,
},
["Vintage Bug Sprayer"] = {
115481,
},
["Malice"] = {
115482,
147209,
147229,
1290779,
1290991,
1309774,
},
["Infested!"] = {
115483,
},
["Player Farm - Summon Infested Green Cabbage"] = {
115484,
},
["Wiggling"] = {
115489,
203324,
203325,
},
["Player Farm - Summon Wiggling Green Cabbage"] = {
115490,
},
["Summon Hermit Hut NPCs"] = {
115491,
},
["In Tents Channeling: Jilvici Fire Beam"] = {
115499,
},
["Grab Wiggling Crop"] = {
115503,
203311,
},
["Start Quest"] = {
115508,
234651,
336364,
345901,
},
["Thundering Fist"] = {
115509,
455250,
},
["Shan'ze Spirit Trap"] = {
115510,
117741,
117743,
},
["Release Sherpen"] = {
115512,
},
["Player Farm - Wiggling Demon Ping"] = {
115513,
},
["Summon Ji-Lu's Yaks"] = {
115514,
},
["Prickly Puffer Death"] = {
115516,
},
["Incapacitating Leap"] = {
115517,
115521,
},
["Player Farm - Summon Voracious Virmen"] = {
115518,
},
["Wiggling Effect"] = {
115520,
},
["Frenzied Spirit"] = {
115523,
115524,
115542,
115570,
},
["Wiggling Trigger Aura"] = {
115525,
},
["Summon Ji-Lu's Yak 2"] = {
115526,
},
["Prickly Puffer Flee"] = {
115527,
},
["Spirit Cleave"] = {
115530,
},
["Spike Chain"] = {
115531,
115534,
138142,
},
["Cosmetic - Ball & Chain"] = {
115533,
},
["Summon Mogu Ambusher"] = {
115538,
},
["Pandaren Prisoners: Interaction Spell"] = {
115540,
},
["Yaks Get Moving"] = {
115541,
},
["Unbalancing Strikes"] = {
115545,
},
["Provoke"] = {
115546,
116189,
118635,
173338,
196727,
202517,
204181,
209892,
},
["Explosives Barrel"] = {
115550,
},
["Barrels of Fun: Wear Barrel Visual"] = {
115553,
},
["Quilen Rage"] = {
115561,
},
["Kick the Monkey"] = {
115562,
},
["Player Farm - Wiggling Crop Complete Script Cast"] = {
115563,
},
["Despawn Visual"] = {
115564,
187968,
201956,
},
["Player Farm - Wiggling Crop Complete"] = {
115566,
},
["Monkey Idol: Explode Idol 004"] = {
115567,
},
["Explode Statue Demon Creator Forcecast"] = {
115568,
},
["Player Farm - Crop Appears Poof"] = {
115571,
},
["Summon Shado-Pan Scout"] = {
115577,
},
["Flash of Steel"] = {
115579,
115581,
115582,
115614,
115615,
115616,
115617,
115627,
115629,
268352,
268355,
268356,
268357,
268359,
268373,
268408,
},
["Creature - Snow Visual on Cart"] = {
115584,
},
["Trigger Snow Visual"] = {
115585,
},
["Launch Friend"] = {
115587,
},
["Alluring"] = {
115588,
260160,
},
["Player Farm - Summon Alluring Cabbage"] = {
115589,
},
["Summon Mantid Colossus"] = {
115590,
},
["Guard Alluring Crop"] = {
115591,
},
["Inside the Bug"] = {
115592,
},
["Player Farm - Summon Swooping Plainshawk"] = {
115594,
},
["Player Farm - Alluring Demon Ping"] = {
115595,
},
["Player Farm - Alluring Crop Complete Script Cast"] = {
115596,
},
["Player Farm - Alluring Crop Complete"] = {
115597,
},
["Hit Mogu in the Face"] = {
115600,
},
["Summon Hozen Fighter"] = {
115601,
},
["The Savior of Stoneplow: Bug Death"] = {
115603,
},
["Miss Fanny"] = {
115605,
},
["The Savior of Stoneplow: Eye Injury"] = {
115608,
},
["Summon the Other Shazboodle"] = {
115609,
},
["Auntie Stormstout Cosmetic"] = {
115618,
},
["Tidemist Pounce"] = {
115619,
115620,
},
["Claiming Waters"] = {
115622,
},
["Sprain"] = {
115623,
},
["Jin'yu Corpse Cosmetic"] = {
115624,
},
["Weakened Defenses"] = {
115630,
159709,
167179,
418755,
},
["Mastery: Combo Strikes"] = {
115636,
},
["Unstable Energy Cosmetic"] = {
115637,
},
["Salivate"] = {
115639,
441517,
441519,
441529,
},
["Player Farm - Plot 1 Harvest Cooldown"] = {
115641,
},
["CSA Area Trigger Dummy Timer Aura, Self"] = {
115644,
118501,
},
["Player Farm - Plot 2 Harvest Cooldown"] = {
115645,
},
["Launch Quest - Silverback Payback"] = {
115653,
},
["Razor Teeth"] = {
115656,
115657,
126922,
170373,
},
["Waving"] = {
115658,
213360,
},
["Barrels of Fun: Explosion Check"] = {
115659,
},
["Spiced Punch"] = {
115660,
},
["Greenstone Shards"] = {
115661,
115662,
115663,
117761,
117762,
},
["Barrels of Fun: Eastern Oil Rig Kill Credit"] = {
115669,
},
["Monkey Idol: Abandon"] = {
115671,
},
["Animal Pillar Weapon"] = {
115672,
},
["Mosh Pit"] = {
115674,
},
["Boundless Conviction"] = {
115675,
},
["Dashing Strike"] = {
115676,
115704,
115735,
115736,
115739,
115769,
120789,
120794,
120800,
120807,
120813,
122329,
122519,
122520,
220470,
220471,
261528,
261529,
351567,
433821,
},
["Dragon Punch"] = {
115680,
},
["Barrels of Fun: Oil Gusher"] = {
115683,
},
["Barrels of Fun: Eastern Oil Rig Cosmetic Aura"] = {
115684,
},
["Barrels of Fun: Cosmetic Phasing Area Check"] = {
115685,
},
["Monkey Idol: Abandon 2"] = {
115686,
},
["Barrels of Fun: Southern Oil Rig Cosmetic Aura"] = {
115688,
},
["Barrels of Fun: Western Oil Rig Cosmetic Aura"] = {
115690,
},
["Packing a Packer Pack"] = {
115711,
},
["Rafting"] = {
115716,
115841,
116032,
},
["Rafting Visual, Basic"] = {
115720,
},
["Mogu Tears"] = {
115724,
},
["Player Farm - Summon Plump Green Cabbage"] = {
115726,
},
["Reversal: Lightning Fists"] = {
115730,
118302,
},
["Unlock Brew Tap"] = {
115732,
},
["Stunning Fist"] = {
115734,
},
["Summon Packless Packer"] = {
115737,
},
["Spirit of the Spear"] = {
115740,
},
["Spirit of the Shield"] = {
115741,
},
["Spirit of the Staff"] = {
115742,
},
["Spirit of the Fist"] = {
115743,
},
["Drunken Brawl"] = {
115744,
},
["Solid Stone"] = {
115745,
416233,
},
["Felbolt"] = {
115746,
131390,
173506,
211769,
235950,
1242355,
},
["Stumble"] = {
115747,
215655,
},
["Bladedance"] = {
115748,
},
["Packless Packer Check"] = {
115749,
},
["Hurricane Kick"] = {
115753,
115754,
},
["Supply Barrage"] = {
115759,
115805,
115806,
116066,
},
["Chi Blast"] = {
115761,
126644,
},
["Hozen Pirate Hat"] = {
115762,
},
["Shadow Ambush"] = {
115763,
115765,
325245,
331818,
333353,
333442,
333443,
333444,
1272283,
},
["Fellash"] = {
115770,
119913,
},
["True Form"] = {
115771,
115791,
115792,
115827,
115828,
115829,
151334,
419661,
},
["Jagged Blades"] = {
115773,
},
["Packless Grummle"] = {
115777,
},
["Rafting Visual, Raccoon"] = {
115779,
},
["Optical Blast"] = {
115781,
119911,
173947,
173949,
173954,
174492,
174493,
174494,
174496,
174497,
174498,
},
["Packless Packer pack ping"] = {
115783,
},
["Packless Packer pack ping aura"] = {
115784,
},
["Create Rusty Watering Can"] = {
115785,
},
["Barrels of Fun: Lit Fuse"] = {
115786,
},
["Sherp it Up Credit"] = {
115787,
},
["Trickery"] = {
115788,
115809,
115812,
115813,
115814,
115816,
115825,
115826,
126750,
126751,
126752,
},
["Ordo's Impervious Shield"] = {
115789,
},
["Create Vintage Bug Sprayer"] = {
115794,
},
["Barrels of Fun: Southern Oil Rig Kill Credit"] = {
115795,
},
["Barrels of Fun: Western Oil Rig Kill Credit"] = {
115796,
},
["Mortal Wounds"] = {
115804,
201075,
201091,
213667,
246249,
378782,
410497,
1261062,
},
["Supply Barrage Impact"] = {
115807,
115880,
115883,
},
["Sherpen Packages Ping"] = {
115810,
},
["Nullification Barrier"] = {
115811,
115817,
115856,
120472,
156803,
163134,
163612,
183126,
183131,
264422,
462846,
462847,
462856,
},
["Cart Control"] = {
115815,
115900,
},
["Summon Mogu Executioner"] = {
115818,
115819,
115820,
115822,
},
["Parched"] = {
115824,
251787,
338137,
},
["Wrathstorm"] = {
115831,
115832,
119915,
159033,
159034,
},
["Rescuing Yombo"] = {
115835,
},
["Matriarch's Prowess"] = {
115838,
},
["Summon Yombo Companion"] = {
115839,
},
["Cobalt Overload"] = {
115840,
},
["Jade Overload"] = {
115842,
},
["Jasper Overload"] = {
115843,
},
["Amethyst Overload"] = {
115844,
},
["Yombo Rescue Credit"] = {
115845,
},
["Easterly Rest: Area Trigger Shademaster Kiryn Talk Controller Aura"] = {
115847,
},
["Forcecast Yombo Rescue Credit"] = {
115849,
},
["Silverhorn Swiftness"] = {
115850,
},
["Cobalt Petrification"] = {
115852,
115861,
115864,
131268,
},
["Starling's Wrath"] = {
115853,
},
["Yombo Yak: General Trigger to Yombo 01"] = {
115854,
},
["Pull!"] = {
115857,
389067,
},
["Player Farm - Summon Stubborn Weed"] = {
115858,
},
["Stubborn Periodic Trigger"] = {
115863,
},
["Cosmetic - Sit Chair High (Lower/Upper Body - High/Low Priority) (Anim Kit)"] = {
115865,
},
["Reanimate"] = {
115870,
155213,
259531,
319149,
},
["Summon Kamu"] = {
115872,
},
["Furious Resolve"] = {
115876,
},
["Fully Petrified"] = {
115877,
125091,
210138,
},
["Ravenous Spiderlings"] = {
115878,
115881,
115884,
},
["Stubborn"] = {
115894,
282831,
},
["Killed It With Fire"] = {
115895,
},
["Kill It With Fire"] = {
115896,
},
["Yak Herd Quest Credit"] = {
115897,
},
["Forcecast Yak Herder Credit"] = {
115898,
},
["Summon White Tiger"] = {
115901,
},
["Fury of the White Tiger"] = {
115903,
115960,
},
["Cart Cap"] = {
115904,
116488,
116490,
116491,
116492,
430207,
},
["Despawn Area Triggers"] = {
115905,
124044,
138175,
144200,
165609,
170844,
171034,
172595,
276861,
},
["Soil Cleared"] = {
115906,
},
["Shrine Protection"] = {
115908,
117750,
117751,
},
["Shroud of Reversal"] = {
115911,
115958,
115972,
},
["Wisdom of the Four Winds"] = {
115913,
115916,
},
["Travel Incense: Summon Incense"] = {
115919,
},
["Sha-Infested Yaungol: Sha-Infested"] = {
115920,
},
["Snatch Master's Flame Say Trigger"] = {
115930,
},
["Chomp Chomp Chain"] = {
115938,
},
["Beast Cleave"] = {
115939,
118455,
118459,
268877,
433984,
433998,
},
["Vicious Snarl"] = {
115949,
},
["Prey"] = {
115957,
144285,
144286,
178503,
1225022,
1225026,
1225030,
1225157,
1225160,
1225173,
1225701,
1227885,
1228279,
1228302,
1228315,
1228337,
1228340,
1230918,
1230922,
1231131,
1231134,
1256727,
},
["Stomp Occupied Soil"] = {
115961,
},
["Player Farm - Summon Squatting Virmen"] = {
115963,
},
["Mighty Mojo"] = {
115964,
},
["Protect Young"] = {
115965,
115968,
},
["Player Farm - Occupied Demon Ping"] = {
115966,
},
["Player Farm - Occupied Soil Complete Script Cast"] = {
115967,
},
["Player Farm - Summon Occupied Soil"] = {
115969,
},
["Player Farm - Occupied Soil Complete"] = {
115970,
},
["Protected"] = {
115971,
221484,
229584,
262305,
280072,
363582,
462132,
1250023,
},
["Kitten Claws"] = {
115973,
},
["Player Farm - Summon Smothered Cabbage"] = {
115975,
},
["Wrath of the Jade Serpent"] = {
115976,
115988,
},
["Overgrown"] = {
115977,
429009,
},
["Spiritual Grasp"] = {
115982,
116158,
118421,
},
["Player Farm - Summon Encroaching Weed"] = {
115985,
},
["Jade Lightning"] = {
115986,
116017,
117406,
120869,
126612,
},
["Player Farm - Reverse Cast Summon Encroaching Weed"] = {
115987,
},
["Shattering Roar"] = {
115990,
146897,
147204,
155529,
158866,
175209,
176604,
211786,
211787,
211788,
211792,
},
["Player Farm - Smothered Crop Complete"] = {
115991,
},
["Encroaching Weed Pulled"] = {
115992,
},
["Voodoo Dolls"] = {
115999,
116000,
},
["Carrot Door"] = {
116005,
},
["Jade Petrification"] = {
116006,
116008,
116009,
131269,
},
["Thunderfist"] = {
116007,
238131,
242387,
242390,
392985,
393565,
393566,
},
["Jadeglow Poison"] = {
116010,
},
["Thunderfist Rage"] = {
116013,
},
["Epicenter"] = {
116018,
116040,
116937,
142551,
142552,
159043,
159044,
159045,
162277,
374819,
},
["Damage Self 30k"] = {
116020,
},
["Damage Self 100k"] = {
116021,
},
["Damage Self 10k"] = {
116022,
},
["Experienced Guide Despawn Trigger"] = {
116024,
},
["Despawn Experiended Guide"] = {
116025,
},
["Swamp Fever"] = {
116026,
183695,
256034,
},
["Grummle Threat Nuke"] = {
116028,
},
["Grummle Threat Nuke Aura"] = {
116029,
},
["Grummle Ambusher Threat Nuke"] = {
116030,
},
["Grummle Ambusher Threat Nuke Aura"] = {
116031,
},
["Lullaby"] = {
116034,
},
["Rafting Visual, Bombs & Fishing Barrel"] = {
116035,
},
["Jasper Petrification"] = {
116036,
116038,
116044,
131270,
},
["Player Farm - Summon Wild Green Cabbage"] = {
116037,
},
["Amethyst Petrification"] = {
116057,
116060,
116063,
131255,
},
["Gormali Flames"] = {
116070,
116071,
},
["Big Monkey Idol Impact"] = {
116072,
},
["Flex"] = {
116073,
306638,
306668,
466525,
},
["Shout"] = {
116075,
148978,
264034,
264035,
388633,
388997,
454697,
454698,
454701,
},
["Burning Stare of the Angry Monkey!"] = {
116076,
},
["Summon Rokko"] = {
116083,
},
["Vine Slam"] = {
116084,
},
["Control Visual (Horde)"] = {
116085,
430220,
},
["Control Visual (Alliance)"] = {
116086,
430221,
},
["Yak Incense"] = {
116088,
},
["Summon Black Ox"] = {
116090,
142712,
},
["Strength of the Black Ox"] = {
116091,
116096,
443110,
443112,
443113,
443127,
},
["Afterlife"] = {
116092,
117032,
196707,
322719,
},
["Yak Incense (lit)"] = {
116093,
},
["Disable"] = {
116095,
116706,
203543,
292785,
311672,
332145,
343731,
345358,
345360,
345362,
447203,
},
["Ox Charge"] = {
116098,
116099,
147385,
147386,
196728,
},
["Dominance"] = {
116100,
145620,
145632,
328865,
386831,
},
["The Hozen King: Summon Tassle"] = {
116101,
},
["The Hozen King: Summon Yakshoe 02"] = {
116102,
},
["The Hozen King: Summon Rabbitsfoot 01"] = {
116103,
},
["The Hozen King: Summon Exposition Controller"] = {
116104,
},
["The Hozen King: Summon Actors"] = {
116106,
},
["Player Farm - Wild Crop Dominated"] = {
116109,
},
["Player Farm - Wild Crop Complete"] = {
116110,
},
["Goblin Fishing Bomb"] = {
116111,
},
["The Hozen King: Summon Chomp Chomp"] = {
116112,
},
["Goblin Fishing Bomb Impact"] = {
116113,
},
["Occupied"] = {
116114,
276034,
309515,
1282608,
},
["The Hozen King: Chomp Chomp Credit"] = {
116115,
},
["Player Farm - Summon Runty Green Cabbage"] = {
116116,
},
["Runty"] = {
116117,
},
["Runty Crop Jump Proc Trigger"] = {
116118,
},
["Grab Runty Crop"] = {
116119,
},
["Runty Crop Complete"] = {
116120,
},
["Runty Crop Cleanup Aura"] = {
116137,
},
["Holed Up: Cosmetic Phasing Area Check"] = {
116138,
},
["Bloody Rage"] = {
116140,
127953,
127955,
127956,
148295,
242952,
242953,
251937,
263187,
385827,
},
["Runty Crop Complete Script Cast"] = {
116141,
},
["Holed Up: Summon Jin Warmkeg"] = {
116145,
},
["Holed Up: Jin Warmkeg Aura"] = {
116146,
},
["Holed Up: Summon Mayor Firebough"] = {
116147,
},
["Holed Up: Summon Old Lady Fung"] = {
116149,
},
["Holed Up: Summon Sya Zhong"] = {
116151,
},
["Houndmaster Base Vehicle Record"] = {
116152,
},
["Celestial Power"] = {
116153,
},
["Lightning Fists"] = {
116157,
116200,
116225,
116282,
116283,
116291,
116292,
116295,
118533,
118570,
},
["Runty Crop Boss Whisper"] = {
116159,
},
["Glittering Poison"] = {
116160,
},
["Crossed Over"] = {
116161,
116260,
},
["Runty Visual: Cabbage"] = {
116165,
},
["Cross Over"] = {
116166,
116195,
216094,
216108,
242866,
245249,
253032,
255441,
255442,
373025,
373026,
373033,
413771,
413772,
},
["Small Dust Puff"] = {
116169,
},
["Dog Reposition 1"] = {
116171,
},
["Summon Spirit Totem"] = {
116173,
116174,
116964,
},
["Suds"] = {
116178,
116179,
116182,
},
["Summon Child 1"] = {
116190,
116196,
163602,
},
["Summon Child 2"] = {
116191,
116197,
163603,
},
["Toxic Mist"] = {
116192,
116193,
116194,
117777,
117778,
144089,
},
["Living Cobalt"] = {
116199,
},
["Summon Child 3"] = {
116201,
163604,
},
["Player Farm - Summon Tangled Green Cabbage"] = {
116215,
},
["Choking Mist"] = {
116217,
278823,
},
["CSA Area Trigger Dummy Timer Aura A"] = {
116219,
127973,
131599,
131654,
137519,
194571,
},
["CSA Area Trigger Dummy Timer Aura B"] = {
116220,
127974,
131600,
138041,
},
["CSA Area Trigger Dummy Timer Aura C"] = {
116221,
127975,
138053,
},
["Dog Cleave"] = {
116222,
},
["Jade Shards"] = {
116223,
},
["Gnashing Teeth"] = {
116224,
357938,
},
["Loot Toss"] = {
116226,
},
["Life's Fragile Thread"] = {
116227,
121475,
},
["Dog Reposition 2"] = {
116229,
},
["Tangled"] = {
116233,
203321,
},
["Amethyst Pool"] = {
116235,
130774,
132301,
},
["Tanglevine Beam"] = {
116236,
203320,
},
["Despawn Summons"] = {
116237,
118263,
207301,
208217,
230899,
230978,
239634,
256020,
259334,
267582,
304458,
305417,
321961,
328555,
358286,
1282646,
1288456,
},
["Pulling Tanglevines"] = {
116242,
203318,
},
["Reverse Cast Tanglevine Beam"] = {
116243,
},
["Tangled Crop Complete"] = {
116248,
},
["Wings of Hope"] = {
116252,
116253,
116254,
},
["Hate Spike"] = {
116255,
116256,
},
["Emerald Poison"] = {
116258,
},
["Yeast Spawn Cosmetic"] = {
116259,
},
["BLACKSMITHING TEMPLATE"] = {
116266,
},
["Golden Verming Achievement Spell"] = {
116270,
},
["Clinger Achievement Spell"] = {
116271,
},
["Sever Soul"] = {
116274,
116275,
116276,
131673,
131675,
131677,
189533,
239810,
337667,
337668,
337670,
337671,
337672,
337673,
337674,
337675,
337676,
},
["Cobalt Mine Blast"] = {
116281,
},
["Smash! Achievement Spell"] = {
116286,
},
["Finale Completion Phase"] = {
116289,
116290,
135646,
135820,
},
["Anguish"] = {
116293,
170176,
202443,
202446,
239741,
239745,
239750,
305792,
305794,
306455,
309991,
317331,
326891,
356382,
356383,
357230,
357231,
1265650,
},
["Flag Control Visual"] = {
116296,
},
["Hopling Despawner"] = {
116299,
},
["Living Jade"] = {
116301,
},
["Living Jasper"] = {
116304,
},
["Summon Leven Dawnblade"] = {
116306,
},
["Player Farm - Plots 5-8"] = {
116309,
},
["Player Farm - Summon Plot 3"] = {
116310,
},
["Player Farm - Summon Plot 4"] = {
116311,
},
["Player Farm - Summon Plot 5"] = {
116314,
},
["Player Farm - Summon Plot 6"] = {
116315,
},
["Player Farm - Summon Plot 7"] = {
116316,
},
["Horde Hub Swap Scene"] = {
116317,
},
["Sha's Corruption"] = {
116318,
128240,
},
["Golden Verming Cosmetic"] = {
116320,
},
["Living Amethyst"] = {
116322,
},
["Monkey Idol: Statue 1 Destroyed"] = {
116326,
},
["Monkey Idol: Idol Status Check"] = {
116327,
},
["Player Farm - Plot 3 Guardian Aura"] = {
116331,
},
["Player Farm - Plot 4 Guardian Aura"] = {
116332,
},
["Player Farm - Plot 5 Guardian Aura"] = {
116333,
},
["Player Farm - Plot 6 Guardian Aura"] = {
116334,
},
["Player Farm - Plot 7 Guardian Aura"] = {
116336,
},
["Player Farm - Plot 3 Harvest Cooldown"] = {
116337,
},
["Player Farm - Plot 4 Harvest Cooldown"] = {
116338,
},
["Player Farm - Plot 5 Harvest Cooldown"] = {
116339,
},
["Player Farm - Plot 6 Harvest Cooldown"] = {
116340,
},
["Player Farm - Plot 7 Harvest Cooldown"] = {
116341,
},
["Nahassa Injured Anim"] = {
116342,
},
["Feverish Deathbite"] = {
116343,
},
["Player Farm - Plots 9-12"] = {
116347,
},
["Dying"] = {
116348,
208394,
208396,
384640,
436197,
436198,
},
["Collect Spear"] = {
116350,
116353,
},
["Throw Green Cabbage Seeds"] = {
116356,
},
["Master Plow"] = {
116357,
},
["Master Plow Effect - Untilled Soil"] = {
116358,
},
["Plow Charge Trigger"] = {
116359,
},
["Monkey Idol: Statue 2 Destroyed"] = {
116360,
},
["Monkey Idol: Statue 3 Destroyed"] = {
116361,
},
["Strength of Spirit"] = {
116363,
274762,
274771,
274774,
387276,
},
["Arcane Velocity"] = {
116364,
116365,
116939,
},
["Boss Emote - PH"] = {
116368,
},
["Summon Scrawny Carp"] = {
116369,
},
["Monkey Idol: Statue 5 Destroyed"] = {
116370,
},
["Hozen Fishing"] = {
116371,
119734,
},
["Carrying a Fish"] = {
116375,
129722,
184091,
},
["USE ME"] = {
116391,
116395,
},
["Packless Packer Cleanup"] = {
116400,
},
["Trigger Snow Visual (Off)"] = {
116402,
},
["The Show Must Go On!: Fire Rockets"] = {
116407,
},
["Huck Fish"] = {
116408,
},
["Firing"] = {
116413,
189100,
263397,
263701,
279640,
290203,
452681,
452689,
452694,
},
["Forcecast Attack Me"] = {
116419,
},
["Physical Proc Trinket"] = {
116420,
},
["Meditation Timer Bar"] = {
116421,
},
["Trinket Buff 1"] = {
116422,
},
["Hozen Scavenging Idle"] = {
116425,
},
["All Caster Proc Trinket"] = {
116426,
},
["Healer Proc Trinket"] = {
116427,
},
["Spell DPS Proc Trinket"] = {
116428,
},
["Singing Cricket Medallion"] = {
116431,
116432,
117642,
117652,
},
["Grove Viper Medallion"] = {
116435,
116436,
117643,
117653,
},
["Coral Adder Medallion"] = {
116437,
116438,
117644,
117654,
},
["The Show Must Go On!: Cannon A Aura"] = {
116440,
},
["The Show Must Go On!: Cannon A Kill Credit"] = {
116442,
},
["The Show Must Go On!: Reset Cannon Animation"] = {
116443,
},
["The Show Must Go On!: Cannon B Aura"] = {
116444,
},
["The Show Must Go On!: Cannon B Kill Credit"] = {
116445,
},
["The Show Must Go On!: Cannon C Aura"] = {
116446,
},
["The Show Must Go On!: Cannon C Kill Credit"] = {
116447,
},
["Flamelager Medallion"] = {
116448,
116449,
117645,
117655,
},
["Amberfly Idol"] = {
116450,
116451,
117646,
117656,
},
["Silkbead Emblem"] = {
116452,
116453,
117647,
117657,
},
["Mirror Strider Emblem"] = {
116454,
116455,
117648,
117658,
},
["Greenpaw Emblem"] = {
116456,
116457,
},
["Shoots of Life"] = {
116460,
116461,
117650,
117660,
},
["Misty Jade Idol"] = {
116462,
116463,
117651,
117661,
},
["Huck Fish Visual"] = {
116465,
129726,
},
["Holed Up: Goo Flow State Wheat Beer"] = {
116466,
},
["Shado-Pan Retreat: Area Trigger Master Chong Talk Controller Aura"] = {
116469,
},
["Angry Monkey Totem"] = {
116470,
},
["Eyes of the Idol"] = {
116472,
121892,
122390,
},
["Summon Grummle Yak Herd"] = {
116473,
},
["Riverblade Spike Trap"] = {
116474,
},
["Completed Trial"] = {
116477,
},
["Summon Carts"] = {
116478,
116479,
},
["Make Vehicle"] = {
116480,
160363,
},
["Basket Explosion"] = {
116482,
},
["Golden Banana FX"] = {
116483,
},
["The Golden Banana"] = {
116484,
116485,
},
["Ride Player"] = {
116489,
},
["Mysterious Essence"] = {
116497,
},
["Ethereal Shard"] = {
116498,
},
["Sha Crystal"] = {
116499,
},
["Poke Riverblade Trap"] = {
116500,
},
["Abandon Trial"] = {
116502,
},
["Droppin Bombs"] = {
116503,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
