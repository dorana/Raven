local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "frFR" then return end

local spells = {
["Energy Cascade Targeting"] = {
116674,
},
["Shark Ride Periodic Energize Trigger"] = {
116679,
},
["Thé de concentration foudroyante"] = {
116680,
231876,
},
["Shark Grip Periodic Controller Aura"] = {
116682,
},
["En terre"] = {
116683,
},
["Push Daisy Aura"] = {
116684,
},
["Keg Bob-Omb!: Treelauncher Spear Cosmetic"] = {
116687,
},
["Water Spout Warning"] = {
116695,
118029,
},
["Water Spout Burst"] = {
116696,
118030,
},
["Trigger Random Water Spout"] = {
116697,
},
["Présence de Chi JI"] = {
116701,
},
["Presence of Chi-Ji Aura"] = {
116702,
},
["Cosmetic - Loot Sparkles LARGE (Mod Aura Vision 2)"] = {
116703,
},
["Don de la grue céruléen"] = {
116704,
},
["Pique de main"] = {
116705,
131772,
173320,
209150,
282315,
283774,
},
["Don de la grue bronze"] = {
116707,
},
["Don de la grue cramoisi"] = {
116708,
},
["Puiser dans les flammes"] = {
116711,
246903,
},
["Trinket Buff 2"] = {
116718,
},
["Trinket Buff 3"] = {
116719,
},
["Médaillon du charognard"] = {
116720,
116763,
},
["Emblème du charognard"] = {
116721,
116764,
},
["Médaille du charognard"] = {
116722,
116765,
},
["Insigne du charognard"] = {
116723,
116766,
},
["Ecusson du charognard"] = {
116724,
116767,
},
["Déferlante de foudre"] = {
116725,
123795,
123798,
127252,
127467,
127552,
138271,
138272,
138273,
229471,
229479,
242284,
274085,
330757,
397358,
400635,
},
["Fureur des Casse-dent"] = {
116738,
},
["Sacrifice de grumelot"] = {
116758,
},
["Frappe du voile noir !"] = {
116768,
},
["Défense focalisée"] = {
116778,
},
["Gaz des titans"] = {
116779,
116782,
116803,
118320,
118327,
},
["USEME"] = {
116780,
},
["Regaining Honor: Zhen's Banner - Player"] = {
116785,
},
["Archimonde Fire"] = {
116787,
},
["Regaining Honor: Summon Zhen's Banner"] = {
116788,
},
["Embuscade de singes"] = {
116792,
},
["Flambée"] = {
116793,
151506,
171026,
171027,
171031,
240431,
253562,
288755,
288795,
288800,
288803,
339644,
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
391178,
398872,
412875,
412876,
412879,
414678,
414679,
414686,
414693,
414695,
422376,
423896,
432443,
432444,
432445,
432495,
433356,
1254828,
1264205,
},
["Monkey Ambush Summon"] = {
116794,
116795,
116796,
},
["Monture zandalarienne"] = {
116797,
116806,
116807,
116884,
},
["Chevaucher Kher Shan"] = {
116798,
},
["Marque de livraison de Kafa'goot"] = {
116799,
},
["Regaining Honor: Carrying Zhen's Banner"] = {
116800,
},
["AICast: Get Kafa'goot Beans"] = {
116801,
},
["Avatar de jade"] = {
116802,
},
["Attaque opportuniste"] = {
116808,
116809,
274254,
316322,
1217999,
},
["Invocation d’un jet d’eau"] = {
116810,
},
["Armure magnétique"] = {
116815,
117193,
},
["Infusion de flambée"] = {
116816,
116817,
116821,
116927,
116929,
116940,
271014,
271020,
271615,
460198,
},
["Aimanté"] = {
116818,
117195,
},
["Ambushed State"] = {
116820,
},
["Passage vers le monde des esprits"] = {
116827,
122180,
122181,
},
["Regaining Honor: Zhen's Banner - Humongous"] = {
116828,
},
["Énergie focalisée"] = {
116829,
295246,
295248,
295251,
295252,
299335,
299337,
},
["Groukeur"] = {
116830,
116831,
116832,
},
["Canalisation"] = {
116833,
171199,
171201,
244818,
248445,
250853,
250897,
254735,
269022,
272181,
274382,
274385,
274390,
274632,
287846,
290825,
303076,
324469,
325631,
326013,
326080,
326639,
327172,
327173,
327524,
328526,
328702,
328717,
333966,
336283,
336309,
336312,
337380,
337382,
337386,
337394,
337451,
338617,
339283,
339313,
339464,
339492,
340069,
341389,
344146,
344637,
350817,
359491,
374474,
384952,
443309,
463255,
1250718,
1285407,
1289512,
1298321,
1298404,
1314419,
},
["Arc dévastateur"] = {
116835,
117003,
117005,
117006,
124946,
126032,
},
["Soif du tigre"] = {
116841,
124009,
},
["Anneau de paix"] = {
116844,
142895,
237371,
},
["Bananerang"] = {
116845,
125311,
125317,
125321,
},
["Rolling Downhill: Quest Accept"] = {
116846,
},
["Vent de jade fulgurant"] = {
116847,
148187,
163316,
163317,
237618,
261715,
281955,
443626,
451505,
},
["Livraison de tonneau-bombe"] = {
116848,
},
["Cocon de vie"] = {
116849,
165128,
209194,
343744,
},
["Negative Shark Grip Boss Emote"] = {
116861,
},
["Coup de fouet du kafa"] = {
116863,
116958,
117164,
1254941,
1277385,
1277388,
},
["Fracas de kafa"] = {
116864,
116952,
},
["Kafa-Crazy Effect"] = {
116865,
},
["Kafa-tout-fou"] = {
116866,
116953,
},
["Teach Visual (DNT)"] = {
116882,
},
["Voile de purgatoire"] = {
116888,
},
["Change Seat - 1"] = {
116891,
},
["Change Seat - 2"] = {
116894,
},
["Change Seat - 3"] = {
116895,
},
["Change Seat - 4"] = {
116896,
},
["Change Seat - 5"] = {
116897,
},
["Change Seat - 6"] = {
116898,
},
["Change Seat - 7"] = {
116899,
},
["Change Seat - 8"] = {
116900,
},
["Quest - Kun-Lai Summit - Summon Keg Bomb"] = {
116913,
},
["Tonneau-bombe"] = {
116914,
121010,
121011,
122425,
125279,
},
["Rolling Downhill: Keg Bomb Run -> Walk"] = {
116919,
},
["Inversion d’Etincelle braisière"] = {
116922,
118307,
},
["Tigre-bombe"] = {
116923,
117037,
117060,
},
["Wildfire Spark"] = {
116925,
},
["Keg Bob-Omb!: Keg Bomb Exit Spell"] = {
116928,
},
["Keg Bob-Omb!: Keg Bomb Exit Master"] = {
116930,
},
["Keg Bob-Omb!: Proximity Master"] = {
116933,
},
["Keg Bob-Omb!: Proximity Master Effect"] = {
116934,
},
["Compagnon mécanique totalement militarisé"] = {
116935,
},
["Inversion d’épicentre"] = {
116936,
118300,
},
["Inversion de Vélocité des Arcanes"] = {
116938,
118305,
},
["Invocation de Grue rouge"] = {
116941,
142716,
},
["Tiger Master Weapon Aura (Left)"] = {
116944,
},
["Tiger Master Weapon Aura (Right)"] = {
116945,
},
["Keg Bob-Omb!: Shoot Me Master"] = {
116950,
},
["Keg Bob-Omb!: Shoot Me Master Effect"] = {
116951,
},
["Energy Pulse (Positive)"] = {
116954,
},
["Energy Pulse (Negative)"] = {
116955,
},
["Téléportation des Pandarens (Alliance)"] = {
116957,
},
["Keg Bob-Omb!: Cosmetic Shoot - Always Miss"] = {
116959,
},
["Tiger Wind Slash"] = {
116960,
116961,
},
["Téléportation des Pandarens (Horde)"] = {
116962,
346952,
},
["Grand troll zandalarien"] = {
116966,
},
["Ailes de sûreté"] = {
116967,
},
["Arc droit"] = {
116968,
},
["Morsure fracassante"] = {
116970,
161973,
161975,
270424,
270425,
270427,
309801,
396613,
},
["Arc gauche"] = {
116971,
},
["Arc centre"] = {
116972,
},
["Cascade d’énergie"] = {
116973,
116975,
116976,
116978,
116991,
117318,
119722,
122198,
122199,
},
["Griffes acérées"] = {
116974,
309760,
441315,
},
["Pierre fracassante"] = {
116977,
309802,
334932,
},
["Gate of Winter's Blossom: Area Trigger Wu Kao Blake Talk Controller Aura"] = {
116979,
},
["Aura de fortification de pierre"] = {
116980,
},
["Tiger Bomb Return"] = {
116981,
},
["Frénésie protectrice"] = {
116982,
145365,
161182,
175586,
},
["Gate of Winter's Blossom: Area Trigger Tiger Adept Leesa Li Talk Controller Aura"] = {
116983,
},
["Cradle of Chi-Ji: Summon Thelonius"] = {
116984,
},
["Cradle of Chi-Ji: Summon Kuo-Na"] = {
116986,
},
["Cradle of Chi-Ji: Summon Yan"] = {
116987,
},
["Gate of Winter's Blossom: Area Trigger Wu Kao Maikee Talk Controller Aura"] = {
116988,
},
["Trigger Ji Guardian Exit"] = {
116992,
},
["Flammes onyx"] = {
116996,
},
["Mutation ombre"] = {
116999,
},
["Become Boss Shadow"] = {
117001,
},
["Puiser dans le monde des esprits"] = {
117002,
},
["Avatar du désespoir"] = {
117007,
},
["Stand Anim Replacement"] = {
117008,
1217447,
},
["Elémentaliste primordial"] = {
117013,
},
["Gro Long Gro"] = {
117015,
},
["Summon Aysa, Cave of Scrolls Intro COVER"] = {
117016,
},
["Challenge Accepted: See Invis 16 Aura"] = {
117017,
},
["Easterly Rest: Area Trigger Rivett Clutchpop Talk Controller Aura"] = {
117029,
},
["Trigger Jump to Front Right"] = {
117033,
},
["Trigger Jump to Front Left"] = {
117034,
},
["Trigger Jump to Back Right"] = {
117035,
},
["Trigger Jump to Back Left"] = {
117036,
},
["Trigger Continuous Water Spouts"] = {
117038,
},
["Easterly Rest: Area Trigger General Nazgrim Talk Controller Aura"] = {
117049,
},
["Casque de scaphandrier amélioré"] = {
117053,
},
["Water Spout Quest Credit"] = {
117054,
},
["Water Spout Geyser Aura"] = {
117057,
118031,
},
["Jet d’eau"] = {
117063,
118032,
118081,
131801,
154890,
167190,
181361,
195528,
195539,
195541,
205232,
215666,
224556,
271287,
277604,
297890,
297891,
304849,
396615,
432090,
456723,
},
["Cradle of Chi-Ji: Friendly Aura"] = {
117074,
},
["Vent du tigre"] = {
117078,
117079,
117089,
},
["Westerly Rest: Area Trigger Sully Talk Controller Aura"] = {
117082,
},
["Vilain rêve de l’encens de berluette"] = {
117100,
},
["Westerly Rest: Area Trigger Mishka Talk Controller Aura"] = {
117107,
},
["Westerly Rest: Area Trigger Admiral Taylor Talk Controller Aura"] = {
117117,
},
["Bouclier siphon"] = {
117203,
117209,
117240,
117716,
117717,
117736,
117740,
117744,
117754,
117763,
118071,
118384,
118523,
121296,
},
["Droite croisée"] = {
117215,
},
["Masse critique"] = {
117216,
201668,
231630,
242251,
276900,
278407,
304841,
},
["Coup circulaire"] = {
117222,
},
["Réflexes du Vide"] = {
117225,
},
["Fureur mesurée"] = {
117275,
},
["Tigre-bombe : EXPLOSION !"] = {
117279,
},
["Frappe des profondeurs"] = {
117287,
},
["Tiger Wind Return"] = {
117298,
},
["Phase Transition (Shield)"] = {
117303,
},
["Roulade offensive"] = {
117312,
117314,
117326,
},
["Soins de Sanguinaire"] = {
117313,
1283442,
},
["Energy Cascade Summon"] = {
117338,
117339,
122200,
},
["Corruption insupportable"] = {
117351,
117353,
291233,
},
["Griffe-étau"] = {
117372,
129438,
},
["Affairement"] = {
117380,
},
["Se complaire au désespoir"] = {
117385,
},
["Tiger Wind Target Picker"] = {
117391,
},
["Energy Matrix (Negative)"] = {
117393,
},
["Energy Matrix (Positive)"] = {
117394,
},
["A Fair Trade: Summon Kota Kon"] = {
117397,
},
["Summon Deep Sea Aggressor"] = {
117400,
},
["Forcecast Summon Deep Sea Aggressor"] = {
117403,
},
["A Fair Trade: Summon Burrberry"] = {
117404,
},
["Bond agressif"] = {
117407,
},
["A Fair Trade: Pick up Burrberry"] = {
117410,
},
["Droguer la marmite"] = {
117426,
},
["Torche tournoyante"] = {
117428,
},
["Bulles vertes"] = {
117429,
},
["See Broken Torch"] = {
117432,
},
["Dojani Eel Zap"] = {
117434,
},
["Desecration Sputter"] = {
117440,
},
["Rupture du fond marin"] = {
117456,
117467,
},
["Invocation d'un rôdeur des brumes du marais des Joncs"] = {
117458,
},
["Invocation d’une torche"] = {
117461,
174517,
174518,
},
["Ramasser la torche"] = {
117469,
},
["Breuvage de soins pandaren"] = {
117472,
},
["Elle vient droit sur nous !"] = {
117474,
117475,
},
["Rage liquide"] = {
117476,
456933,
1304364,
},
["Torch Trigger"] = {
117477,
},
["Coup incapacitant"] = {
117485,
},
["Saisie de l'arme"] = {
117489,
},
["Jette-lance"] = {
117490,
},
["Deep Sea Nightmare Completion, See Invis 10"] = {
117491,
},
["See Invis: Deep Sea Nightmare Completion"] = {
117492,
},
["Aysa Crashed Ship Guardian Aura"] = {
117496,
},
["A Fair Trade: Completion Event"] = {
117498,
},
["Forcecast Summon Aysa, Cinematic Intro"] = {
117499,
},
["Mistlurker Spawn"] = {
117502,
},
["Ombres éternelles"] = {
117504,
117506,
117514,
117529,
250502,
250503,
},
["Xiao Li Healing Tracker Proc"] = {
117505,
},
["Xiao Heal Tracker Dummy"] = {
117508,
},
["Toucher sha"] = {
117510,
117519,
},
["Phase Shift: Destroyed Fishing Village Intro State"] = {
117527,
},
["Quest - Kun-Lai Summit - Emergency Care:Award Heal Credit"] = {
117534,
},
["Ancient Evil Quest Abandon"] = {
117535,
},
["Ombres coalescentes"] = {
117539,
117558,
117590,
391242,
391243,
391244,
},
["Xiao Follower Summon"] = {
117542,
},
["Innervation spirituelle"] = {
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
},
["Deep Sea Boss Death Invis/Phase"] = {
117555,
},
["Ride Me"] = {
117559,
117560,
117893,
117894,
369313,
369314,
},
["Doute grandissant"] = {
117570,
117571,
325790,
},
["Ping Beast"] = {
117578,
134928,
},
["Matraquer"] = {
117586,
259872,
288819,
},
["Golgoss Summon FX"] = {
117593,
},
["Ji Crashed Ship Guardian Aura"] = {
117598,
},
["Forcecast Summon Ji, Cinematic Intro"] = {
117600,
},
["Rage des sha"] = {
117609,
},
["Forcecast Cinematic Blackout"] = {
117610,
},
["Binding Shot Visual"] = {
117614,
118306,
},
["Cinematic End Credit/Teleport"] = {
117615,
},
["The Burlap Grind: Begin Ride"] = {
117621,
},
["Bond commotionnant"] = {
117623,
117632,
},
["Suicide, No Blood, No Logging"] = {
117624,
290671,
},
["Quest - Kun-Lai Summit - Emergency Care:Escort Despawn Force"] = {
117641,
},
["Idole de Patte Verte"] = {
117649,
117659,
},
["Quest - Kun-Lai Summit - Emergency Care: Despawn Summons"] = {
117662,
},
["Invocation de boutures"] = {
117664,
119093,
131110,
},
["Aux frontières du réel"] = {
117665,
131498,
},
["Summon Shado-Pan 1"] = {
117670,
},
["En-cas hozen"] = {
117671,
117673,
},
["Hozen Snack - Stun and Trigger"] = {
117672,
},
["Ride Vehicle Seat 2 (Death Cancels)"] = {
117674,
},
["Main lourde"] = {
117675,
117676,
156135,
156138,
179003,
179004,
201787,
205003,
232054,
287712,
295992,
361399,
368662,
386532,
416192,
418566,
1235088,
1313630,
},
["Poison Visual Effect"] = {
117678,
},
["Venin de bourbécaille"] = {
117681,
},
["Sueurs de la bourbe"] = {
117682,
},
["Ombres chargées"] = {
117684,
117685,
},
["Trigger Ambush Event"] = {
117686,
},
["Invocation de guerrier mogu"] = {
117689,
117742,
},
["Sha Mask - Anger"] = {
117691,
},
["Bannière"] = {
117692,
255296,
378085,
394130,
394132,
394133,
394290,
394812,
394813,
394815,
421899,
422539,
422540,
422543,
},
["Fragment de cristal de jade"] = {
117702,
},
["Invocation de Sho Lien"] = {
117703,
},
["Bombe fumigène !"] = {
117704,
},
["Manger"] = {
117705,
134321,
192410,
192418,
192419,
213306,
213392,
236747,
248211,
250264,
257823,
258168,
258270,
267631,
270392,
276030,
280927,
283383,
360693,
392481,
407750,
413736,
1216742,
1217108,
1232891,
},
["Drain d'énergie"] = {
117707,
},
["Hurlement exaspérant"] = {
117708,
},
["Crush Trigger"] = {
117709,
},
["Vortex d’énergie"] = {
117713,
129472,
129473,
132233,
},
["Maillet de désespoir"] = {
117715,
},
["Ame frêle"] = {
117723,
},
["Chargement du vortex"] = {
117727,
118965,
118983,
},
["Aller simple"] = {
117730,
},
["Chef de la meute"] = {
117738,
117760,
136671,
202626,
202636,
289241,
317110,
345115,
},
["Alliance Hub Swap Scene"] = {
117745,
},
["Invocation d’étincelles de titan"] = {
117746,
},
["Nazgrim Chat Timer Aura"] = {
117764,
},
["Taxi Spline - Neverrest Peak -> Valley of Emperors"] = {
117768,
},
["Light Wall Ready"] = {
117770,
117775,
},
["Main lourde (passif)"] = {
117771,
},
["Sortir un bouclier"] = {
117776,
},
["Un bon coup de cornes !"] = {
117779,
},
["Hurlement sauvage"] = {
117780,
238657,
241758,
},
["Siphoning Shield"] = {
117781,
},
["La guérison de Shen Zin Su"] = {
117783,
},
["En train de soigner la blessure de Shen Zin Su"] = {
117784,
117932,
},
["Taylor Chat Timer Aura"] = {
117785,
},
["Boucherie"] = {
117787,
212436,
262093,
262095,
1252539,
},
["Poser une bannière"] = {
117788,
165613,
},
["Énergie stable"] = {
117789,
},
["Start Turtle Healed Scene"] = {
117790,
},
["Throw Torches A"] = {
117792,
},
["Throw Torches B"] = {
117794,
},
["Throw Torches C"] = {
117796,
},
["Throw Torches D"] = {
117798,
},
["Throw Torches E"] = {
117800,
},
["Throw Torches F"] = {
117802,
},
["Jet de torches"] = {
117805,
},
["Porter des torches"] = {
117806,
},
["Bastion de puissance"] = {
117809,
144569,
287377,
287378,
287379,
},
["Super-violation"] = {
117811,
},
["Poussée de Jahesh"] = {
117813,
},
["Will of the Mistlurkers Effect"] = {
117815,
},
["Volonté des rôdeurs des brumes"] = {
117817,
},
["Bouclier-rayon de Jahesh"] = {
117820,
},
["Brûler de l'encens de la Toile de jute"] = {
117821,
},
["Cosmetic - Fireball to Random Loc"] = {
117822,
},
["Retour de flamme"] = {
117828,
137188,
196406,
295419,
322908,
377014,
465910,
467249,
},
["Lancer une bière"] = {
117830,
276213,
1238359,
},
["Lubie"] = {
117833,
},
["Griffe du tigre"] = {
117840,
},
["Renforcé"] = {
117843,
126736,
291293,
303952,
354757,
},
["Morsure de sauvagerie"] = {
117844,
126062,
168902,
168923,
},
["Remove Wreckage Ping"] = {
117848,
},
["Coup de pied de l'ombre"] = {
117851,
117852,
},
["Je suis touché !"] = {
117853,
},
["Opportunité croissante"] = {
117854,
132422,
},
["Débris éparpillés"] = {
117855,
},
["Summon Possessed Loose Wreckage"] = {
117857,
},
["Ox Target Summon"] = {
117859,
},
["Ox Target Summon Trigger"] = {
117860,
},
["Mur lumineux"] = {
117865,
},
["Champion de la lumière"] = {
117866,
120268,
},
["Attaque de scintilléchine"] = {
117867,
117872,
},
["Ruée du buffle"] = {
117868,
117869,
},
["Toucher des titans"] = {
117870,
117874,
117875,
117876,
130287,
},
["Unbalanced Strike Periodic Check Forcecast"] = {
117871,
},
["Débris volants"] = {
117873,
},
["Lance d’Orbiss"] = {
117879,
},
["Exventrement"] = {
117880,
117881,
},
["Summon Shadow Kick"] = {
117883,
117884,
},
["Brew Bubble Visual"] = {
117890,
},
["Nourriture pour poissons"] = {
117897,
117898,
222682,
},
["Lâcher la pression"] = {
117900,
270400,
},
["Collecte de vapeur"] = {
117901,
},
["Gather Steam Aura"] = {
117902,
},
["Ghostly Visual"] = {
117904,
},
["Essence corrompue supérieure"] = {
117905,
118190,
},
["Maîtrise : Combattant insaisissable"] = {
117906,
},
["Maîtrise : Bourrasque de brume"] = {
117907,
},
["Ordre de flanquer"] = {
117910,
},
["Flux stabilisant"] = {
117911,
117912,
},
["Annihilation totale"] = {
117914,
129711,
132232,
},
["Frappe en cuillère"] = {
117917,
117918,
342570,
357932,
},
["Énergie disruptive"] = {
117919,
117944,
117945,
258220,
258226,
1221483,
1221484,
},
["Attaques brutales"] = {
117920,
175745,
199556,
199557,
},
["Attaque brutale"] = {
117921,
175756,
},
["Jolie fille"] = {
117922,
},
["Invocation de Taran"] = {
117927,
},
["Invocation de Taoshi"] = {
117929,
119745,
121549,
121675,
121773,
122467,
124158,
125248,
129220,
129221,
138405,
138944,
302853,
},
["Souffle de boue"] = {
117931,
},
["Mists' Opportunity: Summon Orbiss"] = {
117937,
},
["Mists' Opportunity: Summon Golgoss"] = {
117938,
},
["Mists' Opportunity: Summon Arconiss"] = {
117939,
},
["Cosmetic - Caster Death"] = {
117940,
},
["Mists' Opportunity: Complete"] = {
117941,
},
["Jet de corruption"] = {
117943,
117955,
144480,
144547,
145134,
370023,
370024,
370025,
},
["Cosmetic - Grummlecrate"] = {
117947,
},
["Circuit fermé"] = {
117949,
117951,
},
["Fighting Healer Rescued Aura"] = {
117950,
},
["Éclair de jade crépitant"] = {
117952,
117953,
117959,
123333,
131576,
172724,
209181,
390255,
},
["Matérialisation d’un protecteur"] = {
117954,
117958,
},
["Désarmement de piège"] = {
117956,
},
["Souffle céleste"] = {
117960,
124947,
199640,
199641,
199656,
214411,
325210,
325212,
325213,
},
["Bouclier impénétrable"] = {
117961,
},
["Horion de jade crépitant"] = {
117962,
449891,
},
["Quest - Start Funeral Event"] = {
117963,
},
["Mur de lumière"] = {
117964,
117999,
},
["Quest - Kun-Lai Summit - Spawn Gravestone 2"] = {
117965,
},
["Quest - Kun-Lai Summit - Spawn Gravestone 3"] = {
117966,
},
["Quest - Kun-Lai Summit - Spawn Incense"] = {
117968,
},
["Shen-zin Su Pain Shake"] = {
117969,
},
["Quest - Kun-Lai Summit - Spawn Li Po"] = {
117970,
},
["Invocation de Suna"] = {
117974,
},
["Extraction de la corruption"] = {
117975,
144479,
144548,
145064,
258165,
258177,
258190,
258194,
},
["Quest - Kun-Lai Summit - Funeral:Escort Despawn Force"] = {
117978,
},
["Quest - Kun-Lai Summit - Funeral: Despawn Summons"] = {
117981,
},
["Aller comme le vent"] = {
117983,
},
["Troll Door Smasher Recoil"] = {
117985,
},
["Cancel Injured Sailor Rescue Aura"] = {
117987,
},
["Rugissement de dragon"] = {
118000,
163011,
167242,
177477,
189302,
290764,
},
["Control Visual (Neutral)"] = {
118001,
185401,
430178,
},
["Assaut facial"] = {
118002,
},
["Lancer de peau de banane"] = {
118006,
127412,
127413,
130803,
},
["Invocation de noyaux"] = {
118010,
118011,
118012,
118013,
118014,
118015,
118016,
},
["Abandon Jung Duk"] = {
118017,
},
["Spectre Kill Credit"] = {
118020,
},
["Décharger"] = {
118023,
118299,
136692,
136935,
137166,
137172,
138820,
139398,
139399,
161629,
223579,
},
["Core Checker"] = {
118024,
},
["SpecialUnarmed w/ Gong Song"] = {
118026,
},
["Éclaboussure d’eau de Shu"] = {
118027,
},
["Water Spout Laugh Trigger"] = {
118033,
128576,
},
["Éclaboussure d’eau"] = {
118034,
169858,
},
["Water Spirit Laugh"] = {
118035,
},
["Despawn Water and Earth"] = {
118037,
},
["Par le fil de l’épée"] = {
118038,
315948,
},
["Terracotta Stone Cosmetic"] = {
118039,
138401,
},
["Terracotta Spawn Visual Spawned"] = {
118042,
},
["Morsure pyrétique"] = {
118043,
},
["Pillé"] = {
118048,
118050,
118856,
},
["Core Controller"] = {
118052,
},
["Chomp Chomp Credit - Event"] = {
118056,
},
["Dégâts du vaudou"] = {
118058,
118059,
},
["Terracotta Spawn Visual Skybeam Medium"] = {
118060,
},
["Jette des peaux de bananes"] = {
118061,
},
["Permanent Feign Death (Sit High Anim Kit + Stun)"] = {
118062,
},
["Terracotta Spawn Visual Skybeam Small"] = {
118063,
},
["Terracotta Spawn Visual Skybeam Large"] = {
118065,
},
["Singe en colère !"] = {
118072,
},
["Le docteur est là"] = {
118076,
},
["Modified Gear Level (5.0 Testing Only)"] = {
118078,
},
["Shadowy Minion Cosmetic Spell"] = {
118086,
138719,
},
["Summon Shadowy Minion Orb"] = {
118087,
},
["Trotteur aquatique azur"] = {
118089,
},
["Poussière dans les yeux"] = {
118090,
},
["Poursuivre le conseil le plus bas"] = {
118095,
},
["Bourrehaha"] = {
118099,
},
["Mettre le feu"] = {
118103,
},
["Force Reaction Sparring Trainees BACKUP"] = {
118107,
},
["Force Reaction Jaomin Ro BACKUP"] = {
118108,
},
["Force Reaction Tushui Monks BACKUP"] = {
118109,
},
["Minion of Fear Controller"] = {
118110,
},
["Invocation de Xiao Tu"] = {
118115,
118119,
},
["Énergie élevée"] = {
118118,
},
["Core Charge"] = {
118120,
},
["Pluie de flèches"] = {
118121,
118122,
118138,
118151,
119525,
174632,
174633,
174635,
174637,
219287,
219288,
219289,
219291,
261572,
269324,
269325,
269334,
269338,
274937,
274939,
306774,
306777,
306779,
330102,
330103,
330111,
330112,
384476,
384477,
384479,
384866,
432239,
432353,
438965,
439559,
440021,
440032,
453258,
453261,
453264,
472537,
472546,
472548,
472556,
472567,
472570,
472632,
472634,
472668,
474668,
474669,
474671,
474686,
1216449,
1216450,
1216451,
1216454,
1261577,
1261590,
1261643,
1279950,
1279967,
1280012,
1297810,
1297811,
1297812,
},
["Core Tracking"] = {
118124,
118129,
},
["Encens de lys des neiges"] = {
118131,
127768,
127772,
},
["Vapeurs du lys de neige"] = {
118132,
},
["Incense: Snow Lily"] = {
118133,
},
["Minion of Fear Summon"] = {
118134,
},
["Coincé"] = {
118135,
118136,
118145,
154960,
},
["Rain of Arrows Instakill"] = {
118137,
},
["Mère enragée"] = {
118139,
229904,
},
["La pince !"] = {
118140,
},
["Flèche épingleuse"] = {
118141,
},
["Coquille épaisse"] = {
118142,
142667,
245638,
265133,
},
["Invocation d'esprit de la vallée"] = {
118143,
},
["Invocation d'esprit reconnaissant"] = {
118148,
},
["Invocation d'esprit instable"] = {
118149,
},
["Tomb Spirit Summon"] = {
118150,
},
["La main leste"] = {
118162,
145211,
295108,
},
["Dépouillé"] = {
118163,
},
["Creuser"] = {
118164,
130732,
150861,
150864,
167553,
171372,
171373,
215331,
246726,
246857,
259523,
259724,
266072,
274327,
274523,
296434,
363325,
369997,
369998,
370349,
370383,
370385,
370386,
370387,
400143,
415469,
441635,
465469,
471001,
},
["Terracotta Spawn Visual Spawn-In"] = {
118165,
},
["Transform: Invisible Stalker"] = {
118169,
271570,
},
["Cosmetic - Combat Attack Unarmed"] = {
118179,
153797,
},
["Cosmetic - Combat Attack Unarmed Special"] = {
118180,
},
["Cosmetic - Combat Attack Monk Off. Unarmed"] = {
118182,
},
["Kill Credit - Kang Bramblestaff"] = {
118520,
},
["Cosmetic - Combat Attack Monk Off. Unarmed Off"] = {
118183,
},
["Cosmetic - Combat Attack Monk Off. Unarmed Special"] = {
118184,
},
["Training Target Impact"] = {
118185,
},
["Essence supérieure de peur"] = {
118186,
},
["Cosmetic - Combat Special Attack 2H"] = {
118187,
},
["Trigger Phase A1"] = {
118188,
},
["Trigger Phase A"] = {
118189,
},
["Essence corrompue"] = {
118191,
202470,
202472,
228051,
228052,
232679,
232681,
240728,
242081,
1227102,
1255438,
},
["Cosmetic - Combat Attack 2HL"] = {
118192,
},
["Inversion de Résonance des Arcanes"] = {
118194,
118304,
},
["Inversion de Lance enflammée"] = {
118197,
118308,
},
["Essence de peur"] = {
118198,
151137,
},
["Find Mei Kill Credit"] = {
118199,
},
["Find Wu Peng Kill Credit"] = {
118200,
},
["Cosmetic - Combat Attack Offhand (Thrust)"] = {
118201,
},
["Turtle Healed Cinematic Timer Aura"] = {
118202,
},
["Pipe Burst Visual"] = {
118203,
},
["Inactive Visual"] = {
118205,
118861,
118862,
119310,
},
["Activation"] = {
118212,
147814,
158367,
163966,
170517,
170734,
179491,
179537,
192644,
203356,
207281,
207791,
207792,
220037,
229027,
229032,
229813,
234165,
234869,
235221,
236325,
240423,
243531,
243533,
243534,
245358,
245757,
246792,
246843,
250718,
251359,
253052,
256667,
260036,
263971,
266245,
266252,
266253,
266256,
266257,
271301,
276857,
277995,
291222,
291368,
292385,
292581,
292633,
292636,
292958,
296627,
296687,
301073,
302513,
302624,
306020,
308315,
308707,
308964,
309460,
312743,
313352,
313387,
313389,
315131,
315622,
315633,
321865,
324649,
325341,
327895,
327912,
334267,
335664,
337259,
337529,
339419,
341317,
341330,
341392,
343768,
344627,
344632,
346385,
346386,
346395,
349172,
349180,
349190,
349332,
351059,
351391,
351760,
353449,
355419,
355676,
359228,
359244,
359930,
360910,
361212,
361753,
362219,
362525,
368633,
368777,
370576,
374417,
374591,
374913,
376735,
383510,
383526,
383893,
383894,
384448,
386198,
389353,
390961,
392577,
398709,
400982,
401363,
401475,
411397,
414310,
414311,
429955,
430331,
432034,
432094,
434044,
434222,
441376,
443459,
446145,
456426,
461425,
464046,
466709,
466718,
466726,
467383,
467385,
470918,
472247,
1219620,
1221144,
1223730,
1224803,
1224806,
1224807,
1227524,
1229425,
1230146,
1230147,
1230150,
1230154,
1232433,
1233198,
1239563,
1239586,
1239588,
1239591,
1239592,
1239625,
1239626,
1239627,
1239628,
1239633,
1240587,
1240588,
1240767,
1240768,
1241431,
1247306,
1247307,
1247318,
1247319,
1247320,
1247321,
1247655,
1249106,
1250409,
1250416,
1250843,
1251282,
1253199,
1254531,
1254532,
1254537,
1254538,
1254540,
1254541,
1261673,
1261674,
1263098,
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
1276940,
1277566,
1277567,
1281880,
1281881,
1281882,
1286596,
1288478,
1288951,
1289427,
1297586,
1299606,
1310572,
},
["Annuler l’activation"] = {
118219,
},
["Masque de sha"] = {
118221,
},
["Lancer de perle"] = {
118222,
},
["Brume dévorante"] = {
118223,
},
["Bassin d'harmonie"] = {
118224,
118321,
118369,
},
["Lancer d'arme"] = {
118225,
176805,
},
["Lumière harmonieuse"] = {
118226,
405799,
},
["Start Turtle Healed Stun/Phase Update"] = {
118232,
},
["Turtle Healed Phase Timer Aura"] = {
118233,
},
["Diffusion mystérieuse"] = {
118237,
},
["Bris éthérien"] = {
118238,
},
["Bris de sha"] = {
118239,
},
["Quest - Kiun-Lai Summit - Give Explosives"] = {
118245,
},
["Invocation de Yalia"] = {
118246,
},
["Troll Scene - Reclaiming Thunder God"] = {
118249,
},
["La cuisson vapeur"] = {
118251,
125899,
},
["The Mantidote: Mask Visual"] = {
118252,
},
["See Totems"] = {
118254,
},
["Spawn Milkpool"] = {
118255,
},
["Présence des sha"] = {
118258,
},
["Haine aveugle"] = {
118259,
145226,
145227,
145571,
145573,
145613,
},
["Flaque fumante"] = {
118260,
},
["Bitter Brew Aura"] = {
118262,
},
["Cosmetic - Red Ghost Aura"] = {
118265,
},
["Abandon"] = {
118266,
119069,
121971,
207860,
208172,
210060,
229898,
229921,
247473,
256159,
261941,
263068,
339678,
394408,
471000,
1241919,
1260278,
1281871,
1293954,
1295829,
},
["Perte de concentration"] = {
118269,
},
["Poudre d’espresso"] = {
118270,
},
["L'odeur de l'espresso"] = {
118272,
118278,
},
["Attention Span Lost"] = {
118274,
},
["Grandy"] = {
118276,
},
["Seeker's Folly Weather - Heavy Snow"] = {
118277,
},
["Bataille d’eau"] = {
118279,
},
["Élémentaire de feu primordial"] = {
118291,
383421,
},
["Summon Battle Pet"] = {
118301,
},
["Énergies rayonnantes"] = {
118310,
118313,
118992,
122741,
},
["Bouclier mogu"] = {
118314,
121242,
},
["Quest - North Fissure Kill Credit"] = {
118315,
},
["Quest - East Fissure Kill Credit"] = {
118317,
},
["Quest - South Fissure Kill Credit"] = {
118318,
},
["Inactive Visual Freeze"] = {
118319,
},
["Élémentaire de terre primordial"] = {
118323,
},
["Harmonie"] = {
118329,
118332,
128182,
},
["Poser un totem d'harmonie"] = {
118330,
118527,
},
["Vents favorables"] = {
118331,
389495,
393550,
393551,
},
["Dancing Steel (DND)"] = {
118333,
},
["Murmure au vent"] = {
118336,
},
["Rocher de neige"] = {
118338,
},
["Fouettement de vent"] = {
118339,
},
["Quest - The Fall of Shai Xu - Summon Lawspeaker"] = {
118341,
},
["Quest - Kun-Lai Summit - The Fall of Shai Xu: Despawn Summons"] = {
118344,
},
["La voie du Vent"] = {
118346,
},
["Brewmaster Back Keg"] = {
118348,
},
["Éclat de haine"] = {
118349,
124257,
171751,
171762,
171763,
},
["Infusion harmonieuse"] = {
118351,
},
["Snow Boulder to Bounce"] = {
118352,
},
["Embuscade rapide"] = {
118353,
118355,
},
["Whisperwind Periodic"] = {
118354,
},
["Snow Boulder Generator Visual"] = {
118356,
},
["Quest - Unsettled Spirit - Kill Credit"] = {
118362,
},
["Snow Boulder to End"] = {
118363,
},
["Quest - Father and Son Reunion - Summon Wu-Peng"] = {
118364,
},
["Energize 1/s"] = {
118365,
},
["Quest - Fall of Shai Hu - Unit Frame"] = {
118366,
},
["Frappe des cent pattes"] = {
118367,
118368,
},
["Trancher la gorge"] = {
118370,
},
["Marque odorisante"] = {
118383,
},
["Frappe rapide"] = {
118385,
128238,
141190,
141199,
246121,
246180,
257462,
316995,
333841,
429373,
429374,
436463,
469928,
469929,
},
["Inversion de Bouclier siphon"] = {
118386,
118389,
118471,
},
["Trippes de fer"] = {
118387,
},
["Blocage du bidou"] = {
118388,
},
["Summon Sha Precast"] = {
118392,
118508,
118971,
119005,
},
["Invocation d’un sha"] = {
118393,
118422,
118970,
134439,
398296,
398298,
},
["Invocation d’un agneau rétif"] = {
118394,
},
["Hors limites -> forêt de Jade (Alliance)"] = {
118396,
},
["Hors limites -> forêt de Jade (Horde)"] = {
118398,
},
["Échapper aux serres"] = {
118400,
},
["Boum du boogaloo"] = {
118401,
140890,
},
["Jet de boum-boum"] = {
118402,
140891,
},
["Le Boogaloo du boum-boum"] = {
118403,
140894,
},
["Consumé par la haine"] = {
118406,
127470,
128813,
},
["Jeune castor"] = {
118413,
},
["Porc-épique"] = {
118414,
},
["Bébé raton laveur"] = {
118417,
},
["Minuscule trotteur aquatique"] = {
118418,
},
["Bébé loutre"] = {
118419,
},
["Recherche de tanks"] = {
118423,
},
["Core Beam"] = {
118430,
},
["Puissance de l'enragé"] = {
118431,
},
["Sac à dos d'espingole hozen"] = {
118432,
140895,
},
["Frappe initiale"] = {
118434,
325069,
325381,
330681,
330783,
},
["La Boîte à boum"] = {
118436,
},
["Cosmetic - Shadow Nova"] = {
118437,
159167,
186854,
},
["Vents givrants"] = {
118438,
118441,
136260,
192033,
192037,
192038,
192052,
327364,
327478,
375654,
382103,
382106,
1216953,
1247554,
},
["Aura de gardien de Haine bouillonnante"] = {
118439,
},
["Boum en boîte"] = {
118440,
},
["Urn Breaking Dust Cloud"] = {
118445,
},
["Invocation de Lha Po"] = {
118447,
},
["Quest - Kun-Lai Summit - Shai Hu Kill Credit"] = {
118453,
},
["Bénédiction de la Grande mère"] = {
118454,
},
["Inversion de bouclier siphon"] = {
118464,
118465,
},
["Destination finale"] = {
118469,
},
["Redémarrer le moteur"] = {
118476,
},
["Bâtonnet d’énergie"] = {
118484,
118487,
118492,
118684,
118761,
118904,
},
["Phase Transition (Spear)"] = {
118485,
},
["Phase Transition (Staff)"] = {
118486,
},
["Bâtonnet d’activation"] = {
118488,
},
["A fait un vœu"] = {
118496,
},
["Lancer une pièce"] = {
118497,
138170,
173930,
177475,
238566,
},
["Scintillement de pièce"] = {
118498,
},
["Tourbillon de Bâton de Roncier"] = {
118502,
},
["La mort venue d’en haut"] = {
118505,
126743,
126744,
142232,
142263,
142264,
142265,
144126,
144208,
144210,
147010,
152150,
156327,
156527,
160156,
160157,
163786,
164061,
173021,
173022,
175245,
175246,
175247,
178070,
178153,
178236,
215212,
269512,
269513,
283019,
311767,
311774,
1216709,
1216734,
1216735,
1216743,
1216747,
1244098,
},
["Inspiration sha"] = {
118507,
},
["Mauvais œil"] = {
118509,
118510,
161940,
1264005,
1276730,
},
["Cannoneer Spawn"] = {
118511,
},
["Heurt de bâton"] = {
118512,
},
["Frappe pétrifiante"] = {
118514,
},
["Mogu Ghost Cosmetic"] = {
118516,
134090,
},
["Crachat de soie"] = {
118518,
129916,
},
["Entoilage de soie"] = {
118519,
439208,
},
["Possédé par la rage"] = {
118521,
118775,
118987,
121154,
131901,
},
["Explosion élémentaire : coup critique"] = {
118522,
},
["Fracas de rage"] = {
118525,
},
["Bloc de pierre"] = {
118529,
177626,
196161,
204899,
204905,
313762,
313763,
313765,
},
["Éclair spirituel"] = {
118530,
121224,
151253,
154450,
294453,
322767,
323057,
326319,
341084,
348020,
417310,
1216135,
1270408,
1299464,
1299465,
},
["Entaille infectée"] = {
118532,
},
["Celestial Boss Status Checker"] = {
118534,
118536,
},
["Éruption sha"] = {
118535,
118537,
118626,
118629,
130061,
130062,
130063,
130065,
130066,
130069,
133558,
133559,
133566,
133567,
133570,
135300,
395869,
397503,
},
["Choc et effroi"] = {
118538,
118539,
129434,
},
["Invocation de sha de la haine"] = {
118543,
},
["Frappe paniquée"] = {
118544,
},
["Blessing of the Inkgill Cosmetic"] = {
118545,
},
["Déchaînement"] = {
118546,
118547,
193090,
193109,
307345,
333431,
335282,
386628,
1238623,
1250178,
1259830,
},
["Serpent Wave Summon (N)"] = {
118549,
},
["Battle Keg"] = {
118550,
131732,
},
["Serpent Wave Summon"] = {
118551,
},
["Statufication"] = {
118552,
127249,
129782,
203685,
203862,
250499,
300722,
309055,
314587,
314589,
314591,
319602,
319603,
327411,
328206,
},
["Fouet caudal"] = {
118555,
130781,
196287,
232297,
275341,
383722,
1299461,
},
["Jeté de filet"] = {
118558,
122254,
127667,
127668,
204790,
},
["Paix"] = {
118559,
},
["Lancer de carotte"] = {
118560,
460618,
},
["Le Double tir"] = {
118561,
},
["Courant de vie"] = {
118564,
118566,
},
["General Trigger to Shen-zin Su + Talk Anim 1"] = {
118571,
},
["General Trigger to Shen-zin Su + Turn Head"] = {
118572,
},
["Kigrince"] = {
118573,
118576,
266288,
},
["Bond sautillant"] = {
118578,
118579,
},
["Libérer l’esprit"] = {
118580,
191316,
192615,
221859,
221860,
1292788,
},
["Portail spirituel"] = {
118581,
118661,
},
["Regard impérieux"] = {
118582,
118583,
352535,
},
["Kill Credit - Brewmaster Chani"] = {
118588,
},
["Quest - The Fall of Shai Xu - Summon Shai Hu"] = {
118589,
},
["Water Cosmetic"] = {
118595,
},
["Protection de Zian"] = {
118596,
},
["Pouet !"] = {
118597,
},
["Lancer de la récolte"] = {
118602,
},
["Kill Credit - The Streetfighter"] = {
118603,
},
["Médaillon d’incarnation de la brume"] = {
118606,
118616,
},
["Médaillon pointe-bleue"] = {
118607,
118617,
},
["Médaillon de blaireau"] = {
118608,
118618,
},
["Médaillon de marteleur"] = {
118609,
118619,
},
["Médaillon de chanteuse de la clairière"] = {
118610,
118620,
},
["Gravure de rejeton de soie"] = {
118611,
118621,
},
["Emblème d’archiviste"] = {
118612,
118622,
},
["Plume de chasseur de carpes"] = {
118613,
118623,
},
["Plume de pinceur de la clairière"] = {
118614,
118624,
},
["Idole de chasseresse de la jungle"] = {
118615,
118625,
},
["Réanimer garde impérial"] = {
118628,
},
["Huile de Soigniss"] = {
118630,
118631,
},
["Baigné de rage"] = {
118633,
},
["Remède tropical"] = {
118634,
},
["Bouclier de courroux"] = {
118638,
},
["Sphère de soins d’Ashyo l’Ingénieux"] = {
118639,
118640,
},
["Kill Credit - Ken-Ken"] = {
118641,
},
["Ruthers Aura"] = {
118642,
},
["Saccage de Ken-Ken"] = {
118644,
118645,
},
["Prendre adversaire au grappin"] = {
118647,
},
["Au coin !"] = {
118648,
},
["Pris au grappin !"] = {
118649,
},
["Giant Growth - 500%"] = {
118652,
141920,
},
["Forcecast Body Slam"] = {
118653,
},
["Des cendres aux cendres"] = {
118654,
},
["Explosion de lancer de perle"] = {
118659,
},
["Tortillard"] = {
118663,
},
["Tournoiement caudal"] = {
118665,
},
["Lancer de navet"] = {
118667,
},
["Réinitialisation des piliers"] = {
118668,
},
["Balancez le pactole"] = {
118671,
118673,
},
["Phase 1"] = {
118677,
268250,
},
["Damage Disciple of Tian"] = {
118678,
},
["Honorer le sanctuaire"] = {
118680,
},
["Foreign Object!"] = {
118681,
},
["Taper du pied"] = {
118682,
},
["Saut caudal"] = {
118686,
},
["Le seau rafraîchissant"] = {
118687,
},
["Griffure !"] = {
118693,
},
["Eau purifiée"] = {
118714,
},
["Barrage de berserker"] = {
118715,
118736,
212166,
212179,
394604,
394606,
395612,
},
["Phase 3"] = {
118716,
269803,
},
["Cerf-volant pandaren"] = {
118737,
130985,
247124,
283673,
},
["Sautillement frénétique"] = {
118748,
118749,
},
["Médaillon de la forêt flétrie"] = {
118750,
118762,
},
["Emblème de la forêt flétrie"] = {
118751,
118763,
},
["Médaille de la forêt flétrie"] = {
118752,
118764,
},
["Insigne de la forêt flétrie"] = {
118753,
118765,
},
["Ecusson de la forêt flétrie"] = {
118754,
118766,
},
["Caravane en selle"] = {
118767,
268492,
},
["Lancer de poêlon"] = {
118781,
},
["Troll Scene - Resurrecting Thunder God"] = {
118786,
},
["Explosion de résine"] = {
118787,
},
["Eject Passengers 1-4"] = {
118792,
},
["Bâtonnet d’activation à retardement"] = {
118794,
119497,
},
["Résidu de résine"] = {
118795,
},
["Achievement Complete"] = {
118797,
},
["Objets invoqués"] = {
118812,
},
["Bouffée de pollen"] = {
118819,
},
["Tournoiement de Zin"] = {
118823,
118851,
},
["Activate Focus Cosmetic"] = {
118853,
118896,
118898,
},
["Patte de queubriole porte-bonheur"] = {
118866,
118876,
},
["Feuille de maïs"] = {
118867,
118877,
},
["Queue de renard de l’ombre"] = {
118868,
118878,
},
["Corne de mushan"] = {
118869,
118879,
},
["Dent de long-croc"] = {
118870,
118880,
},
["Aile de rejeton de soie"] = {
118871,
118881,
},
["Plume de faucon des plaines"] = {
118872,
118882,
},
["Patte de « lapin » porte-bonheur"] = {
118873,
118883,
},
["Carapace de pincétau"] = {
118874,
118884,
},
["Ramure de robe-fauve"] = {
118875,
118885,
},
["Caravan Visual"] = {
118891,
},
["Vol d'essence"] = {
118894,
137799,
167844,
167845,
},
["Aura de gardien de la caravane"] = {
118900,
},
["Invocation de mushan"] = {
118901,
},
["Corde de gauche"] = {
118902,
},
["Maléfice de léthargie"] = {
118903,
284470,
},
["Totem condensateur"] = {
118905,
125720,
135622,
192058,
292164,
362919,
397230,
397231,
397232,
},
["Récupérer sa force"] = {
118906,
118907,
129046,
},
["Summon Caravan 2"] = {
118908,
},
["Delay Timer"] = {
118909,
},
["Summon Mushan 2"] = {
118910,
},
["Kill Credit - Clever Ashyo"] = {
118911,
},
["Kill Credit - Master Boom Boom"] = {
118913,
},
["Lancer un shuriken"] = {
118914,
121300,
},
["Immolate (Blue) (Only visible to Caster)"] = {
118915,
},
["Chapeau hozen"] = {
118916,
},
["Sombre trait"] = {
118917,
125238,
242471,
252438,
253932,
274102,
277189,
317956,
324141,
326712,
328411,
337616,
339904,
341131,
342159,
343287,
345552,
346843,
473715,
},
["Respect"] = {
118918,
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
["En changement de phase"] = {
118921,
},
["Smoke From Fire Slow, Small"] = {
118923,
},
["Spiritisme"] = {
118927,
},
["Kill Credit - The Wrestler"] = {
118928,
},
["Aveuglé par la rage"] = {
118937,
},
["Piège de rage aveuglante"] = {
118938,
},
["Passive Scaling"] = {
118939,
},
["Loremaster Happy Cloud"] = {
118943,
},
["Tablet Kill Credit"] = {
118949,
},
["Mort effrayé"] = {
118950,
118951,
},
["Apporter la paix"] = {
118952,
121297,
},
["The Tongue of Ba-Shon: Summon Lorewalker Cho"] = {
118953,
},
["The Tongue of Ba-Shon: Objective Complete"] = {
118957,
},
["Protecteur de fer"] = {
118958,
},
["Défense de fer"] = {
118960,
},
["Couteau de fortune"] = {
118963,
133831,
134769,
244845,
258134,
261866,
277296,
277901,
370559,
},
["Glintrok Anim Replacement Set"] = {
118967,
},
["Scalper"] = {
118972,
},
["Kill Credit - Master Windfur"] = {
118978,
},
["Puissance des commandants"] = {
118982,
},
["Vol du masque"] = {
118984,
},
["Add Steal Mask Spell"] = {
118985,
},
["La raison du plus puissant"] = {
118986,
},
["Inspiration téméraire"] = {
118988,
129262,
},
["Coup de mâchoire"] = {
118990,
135251,
147568,
147569,
147589,
202293,
250208,
389562,
392733,
},
["Quest - Kun-Lai Summit - Malevolent Fury Killed"] = {
118991,
},
["Quest - Kun-Lai Summit - Malevolent Fury Leash"] = {
118993,
},
["Saurok Achievement Aura"] = {
118994,
},
["ClearAllStringIDs"] = {
118995,
},
["The Tongue of Ba-Shon: Begin"] = {
118996,
},
["Portal Effect: Hellscream's Hope"] = {
118998,
},
["The Tongue of Ba-Shon: Cho's Meditation"] = {
118999,
},
["Portal Effect: Wayward Landing"] = {
119000,
},
["Activation Sorcier"] = {
119003,
},
["Violent coup direct"] = {
119004,
},
["Violent coup de pied"] = {
119006,
},
["ALCHEMY TEMPLATE"] = {
119009,
},
["Coup de pied vicieux"] = {
119010,
},
["Lei Shen's Tomb - Remains Intact"] = {
119011,
},
["Super potion"] = {
119013,
},
["Seeker's Point: See Quest Invis 5"] = {
119016,
},
["The Tongue of Ba-Shon: Cancel See Cho Aura"] = {
119017,
},
["Trigger Phase B1"] = {
119020,
},
["Fût de poudre à canon"] = {
119033,
119034,
},
["Cosmetic - Gunpowder Cask Smoke"] = {
119035,
},
["Explosion des armes"] = {
119037,
},
["Arme de mantide volante"] = {
119038,
119039,
},
["Explosion des œufs"] = {
119043,
},
["Copy Threat List To Target"] = {
119044,
},
["Flag on Corpse"] = {
119045,
},
["Œufs de mantides volants"] = {
119046,
},
["Fake Stealth Despawn"] = {
119047,
},
["Transcendence Clone Target"] = {
119051,
},
["Transcendence Clone Target Trigger"] = {
119052,
},
["Transcendence Clone Visual"] = {
119053,
},
["Recevoir la langue de Ba-shon"] = {
119056,
},
["Gro Long Naze"] = {
119057,
},
["Gauntlet Setup"] = {
119058,
},
["Taxi Spline - Valley -> Whispercloud Rise"] = {
119059,
},
["Invocation de Tai Ho"] = {
119061,
122092,
},
["Taxi Spline - Whispercloud Rise to Zouchin Village"] = {
119066,
},
["Provocation du sha"] = {
119067,
},
["Brune d'Orage"] = {
119070,
},
["Permanent Feign Death (Stun, Untrackable)"] = {
119073,
133407,
154633,
},
["Gifle des cent mains"] = {
119074,
119075,
},
["Glintrok Scout Warning Visual"] = {
119076,
},
["Fluide comme l’eau"] = {
119077,
},
["Se méfier de l'eau qui dort"] = {
119078,
132225,
},
["Rempart des ténèbres"] = {
119083,
149601,
248804,
},
["Éclair pénétrant"] = {
119086,
129075,
129077,
},
["Bière explosive de Pierre-Verte"] = {
119090,
119091,
},
["Conjurer les Rejetons de terreur"] = {
119108,
119312,
119317,
119370,
119371,
119372,
},
["Standard Protocol Explosion Aura"] = {
119295,
},
["Pandaren Mug"] = {
119296,
},
["Charge infernale"] = {
119299,
119405,
},
["Eléments distordus"] = {
119300,
142296,
},
["Coup circulaire téméraire"] = {
119301,
},
["Météore gangrené"] = {
119302,
169276,
169277,
169300,
178624,
178669,
186471,
186472,
187121,
199031,
199036,
199044,
199049,
212379,
214048,
214052,
214054,
214057,
214060,
218962,
218966,
218969,
222325,
1322286,
1322288,
1322290,
},
["Torche de compétiteur"] = {
119303,
},
["Annuler Torche de compétiteur"] = {
119304,
},
["Torrent de lames"] = {
119311,
119314,
119315,
119337,
119338,
123126,
123127,
123128,
124320,
124321,
169000,
169001,
169002,
169004,
169007,
},
["Giant Cave Bat Cosmetic"] = {
119319,
},
["Glintrok Treasure - Goblet"] = {
119341,
},
["Glintrok Treasure - Chest"] = {
119343,
},
["Shado-Pan Spike Trap Open"] = {
119344,
},
["Assiéger"] = {
119345,
119346,
119347,
1227330,
1227331,
1227384,
1227470,
1227472,
1237120,
1247194,
},
["Shado-Pan Spike Trap Armed"] = {
119348,
},
["Armer un piège à pointes pandashan"] = {
119349,
},
["Glintrok Treasure - Sack"] = {
119350,
},
["Frappe sik’thik"] = {
119354,
},
["Concentration de puissance"] = {
119358,
304951,
},
["Statue de jade"] = {
119364,
},
["Activation seigneur de guerre"] = {
119375,
},
["Explosif de siège"] = {
119376,
119377,
119380,
119386,
119388,
119393,
},
["Activation bandit"] = {
119378,
},
["Activation dément"] = {
119379,
},
["Balayement de jambe"] = {
119381,
128787,
164392,
174417,
285270,
292306,
458605,
},
["Traquenard de jade"] = {
119382,
131209,
},
["Slaver Slap"] = {
119389,
},
["Shado-Pan Spike Trap"] = {
119391,
},
["Vague du buffle chargeur"] = {
119392,
121948,
123687,
125084,
},
["Éclats de terreur"] = {
119394,
119401,
119402,
},
["Souffle de peur"] = {
119414,
125786,
129098,
},
["Zero Energy + Custom Regen"] = {
119417,
120284,
133958,
},
["Shado-Pan Spike Trap Explosion Forcecast"] = {
119421,
},
["Shado-Pan Spike Trap Object Summon"] = {
119422,
},
["Stealth Mantid Transform"] = {
119423,
},
["Shado-Pan Spike Trap Summon Forcecast"] = {
119429,
},
["Fusée pandashan"] = {
119431,
119432,
123193,
},
["Chaîne d’esclave mogu"] = {
119435,
},
["Raise Lava (Splash)"] = {
119436,
},
["Bandeau de Zin'Jun"] = {
119437,
119617,
},
["Kill Credit - Hackiss"] = {
119439,
},
["Kill Credit - Tankiss"] = {
119440,
},
["Zin'Jun's Blindfold APPLY"] = {
119441,
},
["Kill Credit - Healiss"] = {
119442,
},
["Rage infinie"] = {
119446,
119586,
119587,
119592,
202296,
280283,
347416,
347417,
347519,
456105,
456106,
456107,
456108,
},
["Talon"] = {
119452,
119453,
},
["Mise à jour de la scène"] = {
119461,
},
["Entraînement de mascotte de combat"] = {
119467,
125610,
},
["Activer un chef de clan"] = {
119475,
},
["Barricade"] = {
119476,
160523,
160533,
204652,
265010,
265013,
270839,
279410,
373905,
373914,
381649,
395093,
1243715,
1301577,
1301578,
1301579,
1301580,
1301582,
1301583,
1301584,
1301585,
},
["Invocation de Grayson"] = {
119484,
},
["Courroux déchaîné"] = {
119488,
119489,
334938,
456281,
456283,
},
["Energize -1/s"] = {
119490,
},
["Crâne sinistre"] = {
119495,
119519,
119534,
},
["Pain de patte"] = {
119496,
},
["Initialize Clan Leaders Encounter"] = {
119501,
},
["Donner un coup de poing"] = {
119504,
},
["Coup de pied contre vous"] = {
119506,
},
["Jade Serpent Wave"] = {
119508,
},
["Rouer de coups"] = {
119510,
119511,
},
["Attaques broyeuses"] = {
119513,
119514,
},
["Roulade de combat"] = {
119517,
119520,
119540,
},
["Poings roulants"] = {
119526,
},
["CPR: Breathe"] = {
119527,
},
["Attaquer le clan rival"] = {
119533,
},
["Coup de pied d'éruption solaire"] = {
119535,
119536,
},
["Semer le chaos"] = {
119537,
119679,
},
["Frappe soleil"] = {
119538,
153828,
},
["Quest - Kun-Lai Summit - Sha Pool Effect"] = {
119542,
},
["Energize 2/s"] = {
119545,
472515,
},
["Energize -4/s"] = {
119546,
},
["Wounded Crewman Healing Tracker Proc"] = {
119550,
},
["Wounded Crewman Heal Tracker Dummy"] = {
119551,
},
["Tristesse accablante"] = {
119556,
},
["Ping Zin'Jun's Left Hand"] = {
119562,
},
["Quest - Kun-Lai Summit - Loremaster Staff Bunny Visual"] = {
119563,
},
["Super Bandage"] = {
119564,
},
["Frappes sauvages"] = {
119569,
180163,
180170,
190683,
190684,
276036,
283900,
283901,
395841,
395842,
1315567,
1315568,
},
["Despawn Persistent/Area Triggers"] = {
119581,
},
["Infusion purificatrice"] = {
119582,
},
["Quest - Kun-Lai Summit - Summon Staff Pers. Invis"] = {
119585,
},
["Quest - Kun-Lai Summit - Gorai Event Force Player Summon Staff"] = {
119588,
},
["Quest - Kun-Lai Summit - Jinyu Mere Staff Event Dummy"] = {
119591,
},
["Ricanement menaçant"] = {
119593,
119692,
119693,
129147,
129234,
129235,
129236,
},
["Amères pensées"] = {
119601,
119610,
456639,
},
["Shadow on Ground Visual"] = {
119606,
122106,
},
["Quest - Kun-Lai Summit - Gorai Event Summon Sha"] = {
119614,
},
["Quest - Kun-Lai Summit - Gorai Event Force Player Summon Sha"] = {
119615,
},
["Invocation de l'éclaireur Wei Chin"] = {
119616,
},
["Quest - Kun-Lai Summit - Start Gorai Event"] = {
119621,
},
["Colère grandissante"] = {
119622,
119637,
456112,
456113,
},
["Invocation de l'éclaireur Jai Gan"] = {
119623,
},
["Invocation de l'éclaireur Ying"] = {
119624,
},
["Invocation de l'éclaireur Long"] = {
119625,
},
["Comportement agressif"] = {
119626,
456291,
},
["Runes au sol"] = {
119627,
},
["Boucliers réflecteurs"] = {
119630,
119632,
},
["Quest - Kun-Lai Summit - Cancel Mei Stun"] = {
119631,
},
["It Takes A Village Quest Credit"] = {
119636,
},
["Helping Shu Quest Credit"] = {
119644,
},
["Helping Doshu Quest Credit"] = {
119646,
},
["Invocation de Shomi"] = {
119648,
129570,
},
["Consommation d’énergie"] = {
119650,
1253893,
},
["Utilisation de mana"] = {
119651,
},
["Bouclier protecteur"] = {
119661,
221070,
422943,
},
["Boom Fuse"] = {
119663,
},
["S'emparer du trésor !"] = {
119664,
},
["Cosmetic - Rope (Base -> Base)"] = {
119666,
},
["Piège de feu"] = {
119667,
120309,
155623,
},
["Lancer de trésor"] = {
119668,
},
["Boom Defuse"] = {
119672,
},
["Boom Defuse Area"] = {
119680,
},
["Ouké dans le doukacque"] = {
119681,
},
["Oukez le village !"] = {
119683,
},
["Forcecast Boom Defuse"] = {
119687,
},
["Pointe sonique"] = {
119688,
119694,
},
["Flèche puissante"] = {
119695,
},
["Transporte des explosifs"] = {
119698,
121986,
},
["Flèches puissantes"] = {
119699,
},
["Bénédiction des Branchies-d’encre"] = {
119701,
},
["Bombe armée"] = {
119702,
},
["Invocation de soldat mantide"] = {
119706,
119781,
},
["Quest - Kun-Lai Summit - Cleansing the Mere: Trigger Waterspeaker"] = {
119718,
},
["Niuzao's Knockback Aura"] = {
119726,
},
["Poussée de Niuzao"] = {
119727,
},
["Lancer du jade sur le sol"] = {
119728,
},
["Quest - Kun-Lai Summit - Gorai Staff Quest Dummy"] = {
119729,
},
["Abandon \"Make A Fighter Out of Me\" Clean Up"] = {
119730,
},
["Cancel Make Vehicle"] = {
119735,
},
["Cancel Fight For Your Life"] = {
119736,
},
["Quest - Kun-Lai Summit - Cleansing Wounds Summon Sha"] = {
119737,
},
["Quest - Kun-Lai Summit - Cleansing Wounds Force Player Summon Sha"] = {
119738,
},
["Quest - Kun-Lai Summit - Gorai Staff Quest Kill Pool"] = {
119739,
},
["Pot de feu"] = {
119743,
},
["Taoshi Guardian Aura"] = {
119744,
129110,
},
["Soulever brique abandonnée"] = {
119746,
},
["Piège de foudre"] = {
119747,
119748,
120354,
266483,
},
["Quest - Kun-Lai Summit - Accept Waterspeaker's Staff"] = {
119753,
},
["Attaque longue-portée"] = {
119775,
144774,
290437,
},
["Quest - Kun-Lai Summit - Rescue Dissenter"] = {
119777,
},
["AICast Summon Taoshi"] = {
119779,
},
["Invocation de sphère de soins"] = {
119796,
},
["Wounded NPC Healing Tracker Proc"] = {
119800,
},
["Wounded NPC Heal Tracker Dummy Aura"] = {
119802,
},
["Lame dentelée"] = {
119840,
120166,
365877,
},
["CSA Area Trigger Dummy Timer Aura D"] = {
119844,
127976,
138066,
},
["CSA Area Trigger Dummy Timer Aura E"] = {
119846,
127977,
},
["Lâcher l'arme"] = {
119847,
119848,
},
["Anim Replacement - Walk to Sprint"] = {
119851,
},
["Tower Interact"] = {
119854,
},
["Slow Bomb Visual"] = {
119863,
},
["Roulage"] = {
119865,
136823,
},
["Trigger Taoshi Final Exit"] = {
119868,
},
["Sha of Anger Clear-Out Spell Effect"] = {
119870,
},
["Sha of Anger Clear-Out Spell Main"] = {
119871,
},
["Trapped: Dusty SleepUp"] = {
119876,
},
["Quest - Kun-Lai Summit - Finish Gorai Event"] = {
119877,
},
["Quest - Kun-Lai Summit - Summon Mei for Event"] = {
119878,
},
["Balise de lumière sha"] = {
119879,
},
["Clé en ectofer"] = {
119880,
},
["Quest - Kun-Lai Summit - Clean Up Ritual Event"] = {
119882,
},
["Trigger Mantid Bombs"] = {
119883,
},
["Invocation finale de Xuen"] = {
119889,
},
["Quest - The Fall of Shai Xu - Summon Lawspeaker (Area Version)"] = {
119891,
},
["Lait de yack"] = {
119892,
},
["Raise Lava (No Splash)"] = {
119896,
},
["Trogg en feu"] = {
119897,
},
["Commandement démoniaque"] = {
119898,
214038,
},
["Cautérisation du maître"] = {
119899,
137179,
159017,
},
["Invocation d’un poisson de compagnie"] = {
119900,
119926,
},
["Explosion de lave corrompue"] = {
119903,
},
["Supplanter Commandement démoniaque"] = {
119904,
},
["Forcer le camouflage de Taoshi"] = {
119908,
},
["Caresser doucement"] = {
119912,
},
["Offrir de la nourriture"] = {
119916,
256177,
},
["Petite poussée"] = {
119917,
203745,
},
["Approche prudente"] = {
119918,
},
["Interaction avec Ruthers"] = {
119919,
},
["Bassin de vie"] = {
119920,
119921,
127957,
128011,
128016,
},
["Mann's Man: Summon Hao Rubble"] = {
119923,
},
["Bubble"] = {
119924,
},
["Oter le doute"] = {
119934,
},
["Quest - Kun-Lai Summit - Shai-Hu Death Ping"] = {
119935,
},
["Pêche des jinyu"] = {
119936,
},
["Flaque de sève"] = {
119939,
120591,
120593,
123112,
},
["Résidu de sève"] = {
119941,
120070,
},
["Momo Appears Cloud"] = {
119947,
},
["Poussée de Ruthers"] = {
119950,
},
["Morsure de Ruthers"] = {
119951,
},
["Arc de cercle lumineux"] = {
119952,
158409,
158410,
},
["Invocation de Ruthers"] = {
119953,
120108,
},
["Invocation de Selle-Bleue"] = {
119954,
},
["Invocation de Sac-de-Pierres"] = {
119955,
},
["Gerbe d’effroi"] = {
119956,
119958,
119983,
119985,
120047,
},
["Quilen Pounce Targeting"] = {
119957,
},
["Bénédiction des nageperles"] = {
119966,
},
["Jade Mines Cave-In"] = {
119967,
},
["Summon Experienced Guide (Gossip)"] = {
119968,
},
["Quest - Father and Son Reunion - Wu-Peng Rescued"] = {
119969,
},
["Quilen Pounce Recovery"] = {
119970,
},
["Jade Mines Cave-In Dustfall"] = {
119972,
},
["Quest - Father and Son Reunion - Award Kill Credit"] = {
119977,
},
["Fire Lotus Incense (Visual)"] = {
119978,
},
["Derviche tourneur"] = {
119981,
119982,
119994,
120063,
121251,
121252,
135696,
261506,
261508,
261510,
261511,
},
["Radeau jinyu"] = {
119987,
},
["Canne à pêche"] = {
119989,
150189,
225317,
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
1214875,
1237759,
},
["Invocation d’arbrisseau"] = {
119990,
119991,
120071,
165219,
},
["Transcendance : Transfert"] = {
119996,
434766,
},
["Summon Mogu Fleshrender Event"] = {
120012,
},
["Calme avant la tempête"] = {
120014,
},
["Suicide sanglant"] = {
120022,
},
["Heurt sismique"] = {
120024,
142849,
142851,
143586,
162228,
175289,
262054,
263692,
272433,
272434,
274018,
297746,
297747,
308454,
308455,
308463,
374073,
374075,
407502,
407503,
408543,
408544,
409397,
409438,
409601,
450183,
1276317,
1276320,
1276323,
1276863,
},
["Prison brisée"] = {
120025,
},
["Quest - Father and Son Reunion - Summon Completion Wu-Peng"] = {
120028,
},
["Jade Spirit (Passive)"] = {
120033,
},
["Quest - Kun-Lai Summit - Gorai to Staff Beam Dummy"] = {
120039,
},
["Panthère d'onyx ornée de joyaux"] = {
120043,
120045,
},
["Fresco Scene"] = {
120049,
120134,
132208,
},
["Charge chancelante"] = {
120051,
120052,
134526,
134527,
136335,
142587,
142588,
145077,
145079,
145081,
183802,
183805,
274951,
274952,
274954,
274955,
1232597,
1232600,
1232601,
1232603,
},
["Quest - Kun-Lai Summit - The Ritual - Cleansing Corpse Kill Credit + Phase"] = {
120058,
},
["Manger Trog"] = {
120064,
},
["Nuage de musc"] = {
120066,
120067,
120068,
},
["Attraper un chaton céleste"] = {
120072,
},
["Quest - Kun-Lai Summit - Corpse Cleansing Dummy"] = {
120073,
},
["Lacération vicieuse"] = {
120076,
},
["Coup du yack"] = {
120077,
},
["Boss Emote - Emperor 5"] = {
120078,
},
["Lasso à yack"] = {
120084,
},
["Quest - Kun-Lai Summit - Cleansing the Mere: Despawn Summons"] = {
120085,
},
["Inciter la frénésie"] = {
120093,
206725,
},
["Invocation de lames"] = {
120094,
},
["Frappe corrompue"] = {
120096,
206727,
},
["Exécution mantide"] = {
120104,
},
["Quest - Kun-Lai Summit - Player Summon Quest Staff"] = {
120105,
},
["Adjules Chow Time"] = {
120113,
},
["Horde Intro Scene"] = {
120114,
},
["Quest - Kun-Lai Summit - Force Player Cleanup Sha"] = {
120116,
},
["Quest - Kun-Lai Summit - Cleanup Sha Pools"] = {
120121,
},
["Râtelier d’armes"] = {
120122,
201315,
},
["Potions de soins instable"] = {
120126,
},
["Potion de force irrésistible"] = {
120127,
},
["What's Mined Is Yours: Completion"] = {
120128,
},
["Mantid Marker Blue"] = {
120130,
},
["Mantid Marker Red"] = {
120133,
},
["Mantid Marker Green"] = {
120135,
},
["Arbalète"] = {
120137,
191757,
334920,
},
["Quest - Kun-Lai Summit - Cleanup Sha Pool Visual"] = {
120138,
},
["Invocation d’arbalètes"] = {
120139,
},
["Effet portail : Dalaran (ancien)"] = {
120144,
228507,
},
["Ancienne téléportation : Dalaran"] = {
120145,
},
["Ancien portail : Dalaran"] = {
120146,
121848,
221237,
228508,
},
["Wounded Defender Despawn Aura"] = {
120150,
},
["What's Mined Is Yours: Ping Foreman"] = {
120153,
},
["Invocation de Ku Mo"] = {
120154,
122096,
127968,
},
["Wounded Defender Heal Tracker Dummy Aura"] = {
120156,
},
["What's Mined Is Yours: Mann Love"] = {
120158,
},
["Changé en pierre"] = {
120162,
319611,
},
["Fée éjectée"] = {
120164,
},
["Pièce de bénédiction"] = {
120171,
120181,
},
["Pièce de heureux hasard"] = {
120172,
120182,
},
["Pièce de chance"] = {
120173,
120183,
},
["Pièce de bonne fortune"] = {
120174,
120184,
},
["Pièce grigri"] = {
120175,
120185,
},
["Marque de chroniqueur"] = {
120176,
120186,
},
["Emblème de chroniqueur"] = {
120177,
120187,
},
["Cachet de chroniqueur"] = {
120178,
120188,
},
["Médaillon de chroniqueur"] = {
120179,
120189,
},
["Insigne de chroniqueur"] = {
120180,
120190,
},
["Canon-dragon"] = {
120205,
120232,
120706,
120707,
125644,
125646,
},
["Force de mort"] = {
120215,
120783,
},
["Pure Light Visual"] = {
120216,
},
["Souffle de haine"] = {
120222,
120223,
120929,
127706,
},
["Track Switch Visual (Opened)"] = {
120228,
},
["Track Switch Visual (Closed)"] = {
120229,
},
["Spawn Fodder 01"] = {
120230,
120231,
},
["Spawn Fodder 02"] = {
120233,
120234,
},
["Spawn Fodder 03"] = {
120239,
120240,
},
["Spawn Fodder 04"] = {
120241,
120242,
},
["General Trigger - 30 - Self"] = {
120253,
},
["Marque d’ascensionniste"] = {
120254,
120259,
},
["Médaille d’ascensionniste"] = {
120255,
120260,
},
["Emblème d’ascensionniste"] = {
120256,
120261,
},
["Insigne d’ascensionniste"] = {
120257,
120262,
},
["Ecusson d’ascensionniste"] = {
120258,
120263,
},
["Flammes de conquérant"] = {
120266,
},
["Goudron caustique"] = {
120269,
120778,
128359,
},
["Ralenti"] = {
120270,
128358,
206826,
212600,
239448,
255304,
288560,
293721,
406513,
},
["Dragon Cannon AICast"] = {
120276,
},
["Jeweled Macaw Aura"] = {
120279,
},
["Jeweled Macaw Aggro"] = {
120280,
},
["Ping Jeweled Macaw"] = {
120281,
},
["Summon Sik'thik Limb"] = {
120282,
},
["Infesté"] = {
120283,
170423,
174761,
204504,
204506,
260477,
269781,
310620,
328418,
},
["Transfert de la lumière"] = {
120285,
},
["Cosmetic Fighting"] = {
120286,
120287,
},
["Etendues Effroyables"] = {
120289,
},
["Nagepearl terminé"] = {
120290,
},
["Flag Fireworks"] = {
120291,
120294,
120295,
},
["Envoi de vague"] = {
120293,
},
["Explosion poussiéreuse"] = {
120296,
165427,
283759,
298776,
327169,
393856,
440704,
},
["Spawn Fodder Master"] = {
120297,
120307,
},
["Spawn of Hatred"] = {
120298,
},
["Voodoo Dolls in 5"] = {
120299,
},
["Lier l'esprit"] = {
120300,
122024,
122025,
124822,
228394,
228395,
228470,
},
["Cri épouvantable"] = {
120304,
120310,
},
["Quest - Kun-Lai Summit - Defense of Shado-Pan Completion Ping (NLC)"] = {
120311,
},
["Test Amber State"] = {
120313,
},
["Voodoo Dolls Recast"] = {
120323,
},
["Marque de l'Empereur"] = {
120325,
120329,
120330,
120331,
},
["Quest - Arrow Visual"] = {
120326,
},
["Save Cliffhanger 1"] = {
120327,
},
["Save Cliffhanger 2"] = {
120328,
},
["Stormwind Pandaren Intro: Despawn Summons/Refresh Phase"] = {
120346,
},
["Trigger Fire Trap"] = {
120349,
},
["Invocation de Varian"] = {
120352,
135297,
},
["Alliance Ship Periodic"] = {
120356,
},
["Voodoo Doll Manager"] = {
120357,
},
["Barrage"] = {
120360,
120361,
150881,
150884,
173273,
173300,
185281,
185282,
185284,
186274,
188822,
216149,
216150,
216151,
218947,
218959,
264953,
264984,
285053,
285054,
312467,
312468,
312473,
350108,
358306,
358308,
358312,
358317,
358318,
363350,
363351,
459796,
1258489,
1258495,
1258499,
1290573,
1299830,
},
["Quest - Kun-Lai Summit - Light Incense Kill Credit"] = {
120362,
},
["Lumière pure"] = {
120363,
120366,
442960,
442961,
454653,
},
["Piège repoussant"] = {
120365,
137744,
149489,
},
["Ça c'est pour moi !"] = {
120368,
},
["Trigger Zuni Whisper"] = {
120370,
},
["Balayage du pilier"] = {
120372,
},
["Magies sauvages"] = {
120373,
},
["Échelle : 105-110%"] = {
120374,
123169,
},
["Échelle : 115-120%"] = {
120375,
123168,
},
["Trigger Guards to Jump"] = {
120376,
},
["Assaut des esprits"] = {
120377,
129095,
246884,
246889,
},
["Échelle : 95-100%"] = {
120379,
123167,
},
["Challenge Mode Start - Send Event"] = {
120382,
},
["Frappe du pilier"] = {
120383,
},
["Crassegueule submergé"] = {
120384,
},
["Set Spawn Location"] = {
120385,
},
["Reverse General Trigger 1"] = {
120386,
253614,
258014,
},
["Trigger Guards to Jump 1"] = {
120387,
},
["Cherche-lumière"] = {
120388,
120392,
120441,
129122,
},
["Trigger Guard 3"] = {
120393,
},
["Ténèbres éternelles"] = {
120394,
120406,
201153,
201172,
227179,
307048,
307533,
307540,
307547,
307808,
307809,
428266,
428267,
428276,
428283,
},
["Tortue-dragon verte"] = {
120395,
},
["Trigger Guard 4"] = {
120396,
},
["Dread Spawn Visual"] = {
120397,
},
["Possession sha"] = {
120398,
},
["Porteur de tonneau"] = {
120399,
},
["Sprite Holding Volatile Orb, Both Hands Holding"] = {
120401,
},
["Transporteur de goudron caustique"] = {
120402,
123032,
},
["Barrel Ride Vehicle, Ready"] = {
120403,
},
["Empoigner le tonneau"] = {
120405,
},
["Pleine énergie"] = {
120409,
},
["Sprite Holding Volatile Orb"] = {
120412,
},
["Apprêter le tonneau"] = {
120413,
},
["Lancer l'orbe volatil"] = {
120416,
120429,
120430,
120495,
128184,
128219,
},
["Reverse General Trigger 3"] = {
120417,
},
["Varian's Phase/Invis Aura"] = {
120418,
},
["Interact Transition"] = {
120419,
},
["Lancer l'épée pandashan"] = {
120431,
120432,
},
["Fouet d'ombre"] = {
120435,
},
["Échine de sha"] = {
120438,
},
["Effacer le ravage"] = {
120439,
},
["Saut mogu"] = {
120443,
120444,
},
["Vider le tonneau"] = {
120447,
120448,
120462,
120474,
},
["A sec"] = {
120450,
},
["Looney Toons Smoke Combat"] = {
120452,
},
["Invocation d’un rejeton de l’effroi"] = {
120453,
132018,
},
["Challenge Mode Start - Channel"] = {
120454,
},
["Énergie à zéro"] = {
120470,
},
["Drain Barrel (Base)"] = {
120473,
},
["Shado-Pan Sword Flavor Aura"] = {
120486,
},
["Tourbillon d'épées"] = {
120487,
120489,
},
["Coup de pied colérique"] = {
120488,
},
["Sword Whirl Allowed Aura"] = {
120490,
},
["Taxi: Serpent's Spine to East Temple"] = {
120491,
},
["Donner les derniers sacrements"] = {
120492,
1225869,
},
["Quest - Kun-Lai Summit - Shado-Pan Spirit Visuals"] = {
120493,
},
["Quest - Kun-Lai Summit - Shado-Pan Spirit Visuals pt. 2"] = {
120494,
},
["Quest - Kun-Lai Summit - Liu of the Thousand Blows Kill Credit"] = {
120496,
},
["Quest - Kun-Lai Summit - Summon Liu Spirit"] = {
120497,
},
["Quest - Kun-Lai Summit - Force Player to Summon Liu Spirit"] = {
120498,
},
["Choisir cible d’onde de choc"] = {
120499,
},
["Invocation de mushan d'écumeur"] = {
120500,
},
["Lâcher l'épée pandashan"] = {
120503,
120504,
},
["Dégager le tonneau"] = {
120505,
},
["Quest - Kun-Lai Summit - To The Wall! Flight Path"] = {
120506,
},
["Jeune tigre de saphir"] = {
120507,
131898,
},
["Forcecast Drain Barrel"] = {
120511,
120513,
},
["Large Blue Aura"] = {
120518,
},
["Quest - Kun-Lai Summit - Shado-Master Zhiyao Kill Credit"] = {
120535,
},
["Quest - Kun-Lai Summit - Summon Zhiyao Spirit"] = {
120536,
},
["Quest - Kun-Lai Summit - Force Player to Summon Zhiyao Spirit"] = {
120537,
},
["Bouton de bombe"] = {
120538,
},
["On les balance du mur !"] = {
120546,
},
["Défenseur de la porte"] = {
120547,
},
["Valley of Power Scenario: Skybox Effect"] = {
120549,
},
["Rising Serpent Fist Effect"] = {
120550,
},
["L’humble grumelot"] = {
120557,
},
["Protection de bombardement"] = {
120561,
},
["Transform to Grummle Effect"] = {
120565,
},
["Transformation en grumelot"] = {
120566,
},
["Varian Gets Punched Scene"] = {
120568,
},
["Bandage infusé de citron"] = {
120573,
},
["Lorewalker Story Actor"] = {
120576,
},
["Storytime: The Humble Grummle"] = {
120580,
},
["Glyphe des cieux"] = {
120581,
124433,
124466,
},
["Forcecast The Humble Grummle"] = {
120582,
},
["Sap Spray"] = {
120586,
},
["Explosion élémentaire surchargée"] = {
120588,
429697,
},
["Une histoire"] = {
120589,
1298009,
1301003,
},
["Resin Weave Cosmetic"] = {
120596,
},
["Pose"] = {
120613,
120650,
120651,
1214626,
1289473,
},
["Quest - Kun-Lai Summit - Shiya Boldblade Kill Credit"] = {
120622,
},
["Quest - Kun-Lai Summit - Summon Shiya Spirit"] = {
120623,
},
["Quest - Kun-Lai Summit - Force Player to Summon Shiya Spirit"] = {
120625,
},
["Invocation de rampante de mur tisseffroi"] = {
120627,
},
["Recroquevillement de terreur"] = {
120629,
132608,
},
["Waterspout and Huddle Timing"] = {
120638,
},
["Bronze"] = {
120661,
415564,
443452,
443453,
443520,
1229352,
1229353,
1229354,
1254431,
},
["Nu et effrayé"] = {
120669,
131852,
131853,
},
["Frappe imparable"] = {
120672,
},
["Horde Intro Cannonfire"] = {
120673,
},
["Summon Soul Severer Orb"] = {
120674,
},
["Soul Severer Cosmetic Spell"] = {
120677,
131692,
},
["Bête féroce"] = {
120679,
120694,
121118,
122802,
122804,
122806,
122807,
122809,
122811,
126213,
126214,
126215,
126216,
132764,
138574,
138580,
139226,
139227,
149365,
170357,
170358,
170359,
170360,
170361,
170362,
170363,
170364,
191184,
204397,
204409,
204410,
204411,
204412,
204413,
204415,
204416,
204417,
204418,
204419,
204420,
204422,
204423,
204424,
204425,
204426,
204427,
204428,
204429,
204430,
204431,
204432,
204433,
204434,
204480,
204494,
204507,
204512,
204514,
204516,
204518,
204520,
204521,
204522,
204523,
204524,
204525,
204526,
204527,
204528,
204530,
204532,
204533,
204534,
204546,
204548,
204550,
204552,
204554,
204555,
204556,
204557,
204558,
204560,
204561,
204565,
204568,
204569,
204571,
204572,
204583,
204584,
204585,
204614,
204619,
204621,
204622,
204623,
204627,
204629,
204630,
204632,
204633,
204636,
212381,
212382,
212386,
212388,
212389,
212396,
212397,
215778,
219199,
224573,
224574,
224575,
224576,
224577,
224578,
255283,
281036,
290138,
290139,
290140,
290141,
290142,
290143,
290144,
290145,
290146,
290148,
304051,
306229,
306230,
347914,
347915,
347916,
347917,
347918,
347919,
347920,
347921,
459556,
459562,
459566,
459569,
459884,
1283814,
1283816,
1283817,
1283818,
1306960,
1308188,
},
["Ghost Essence"] = {
120681,
120764,
120805,
120808,
120943,
121109,
121131,
121132,
},
["Horde Intro Cannonfire HITS"] = {
120682,
},
["Sommeil de crocilisque"] = {
120683,
},
["Shoot Me Aura"] = {
120685,
},
["Shadow Explosion, Cosmetic"] = {
120686,
},
["Lancer de mélange explosif"] = {
120688,
},
["Shadow Explosion, Cosmetic (CREATURE)"] = {
120689,
},
["Zouchin Village - Zandalari Attack"] = {
120690,
},
["Feux de colère"] = {
120698,
},
["Knockback, Area 150"] = {
120702,
},
["Transformation Smoke Visual"] = {
120704,
},
["Horde Intro Alliance Cannonfire"] = {
120705,
},
["Retour de l’âme"] = {
120715,
364263,
1226478,
1235769,
1243479,
1245957,
},
["Esprit revitalisé"] = {
120717,
},
["Reverse Cast Ride (Allow Aura While Dead)"] = {
120718,
},
["Cosmetic - Eat Raw Meat"] = {
120719,
129363,
},
["Lorewalker Stage Effect - Light Beam: Feralas Blue"] = {
120720,
},
["Dreadspinner Ping"] = {
120737,
},
["Summon Yak - Neverrest Cart - 1"] = {
120739,
},
["Summon Yak - Neverrest Cart - 2"] = {
120740,
},
["Summon Ji-Lu's Cart -> Vehicle"] = {
120741,
},
["Nuage de colère"] = {
120743,
120824,
142432,
},
["Hate Periodic (DNT)"] = {
120744,
},
["Mantid Army"] = {
120745,
123463,
},
["Orgrimmar Pandaren Intro: Despawn Summons/Refresh Phase"] = {
120750,
},
["Fusil-dragon pandashan"] = {
120751,
120754,
120876,
120964,
129115,
129116,
},
["Lancer de glaives"] = {
120755,
120756,
120761,
121414,
135559,
135582,
136062,
213831,
273608,
273771,
275316,
275317,
},
["Guerrier frénétique"] = {
120757,
},
["Vitesse croissante"] = {
120758,
},
["Quest - Kun-Lai Summit - Taxi Path Off Wall"] = {
120762,
},
["Quest - Kun-Lai Summit - Summon Lao-Chen for Transition off Wall"] = {
120763,
},
["Amplification"] = {
120765,
120803,
120804,
120806,
146051,
179934,
236628,
469272,
469274,
},
["Incantation d'ambre"] = {
120766,
120814,
},
["Aiguilles"] = {
120769,
120770,
244829,
244830,
340666,
340668,
},
["Launch Quest - The Lorewalkers"] = {
120771,
},
["Caustic Tar Clear Boss Buff"] = {
120772,
},
["Frappe de lance"] = {
120775,
269096,
},
["Petit filou"] = {
120776,
120777,
},
["Canalisation de flamme"] = {
120784,
138432,
151131,
1293448,
1296446,
},
["Cascade"] = {
120786,
120840,
121135,
121146,
121148,
127628,
127630,
127631,
127632,
260883,
260884,
260885,
260886,
277190,
277191,
277192,
277197,
},
["Nope: Dragon Gun Area Flames"] = {
120796,
},
["Infliger le tourment"] = {
120810,
},
["Quest - Kun-Lai Summit - Keg Bomb Movement Tracker"] = {
120812,
},
["Implacable"] = {
120817,
196029,
240956,
316877,
326597,
336128,
391755,
393895,
1265385,
1265386,
1265387,
1298870,
},
["Grande tortue-dragon rouge"] = {
120822,
},
["Insensibilité à la fixation"] = {
120832,
318060,
},
["Invocation de Verni Corde Bleue"] = {
120833,
},
["Complètement tonnelé"] = {
120841,
},
["Enflammer le tonneau"] = {
120842,
},
["Détonation de tonneau"] = {
120843,
},
["Incantation d'absinthe"] = {
120848,
120849,
},
["Incantation de son"] = {
120850,
120851,
120883,
120884,
},
["Incantation de vent"] = {
120852,
120853,
},
["Pandaren Arrows 01 Stack"] = {
120856,
},
["Quest - Kun-Lai - Move Player Back to Start Point"] = {
120857,
},
["Renversement de Gèle-Tripes"] = {
120859,
},
["Frozengore's Knockback Aura"] = {
120860,
},
["Replace Stand with Dance"] = {
120861,
},
["Replace Stand with Cheer"] = {
120862,
},
["Replace Stand with Rude"] = {
120863,
},
["Replace Stand with Shout"] = {
120864,
},
["Replace Stand with Laugh"] = {
120866,
},
["Replace Stand with Applaud"] = {
120867,
},
["Nope: Pop Sound"] = {
120874,
},
["Nope: Dragon Gun Area Flames Hatchling"] = {
120889,
},
["Ping Aura"] = {
120915,
121256,
133481,
144354,
},
["Spawn Invisibility, 5 sec"] = {
120918,
},
["Spawn Invisibility, 8 sec"] = {
120919,
},
["Spawn Invisibility, 10 sec"] = {
120920,
},
["Spawn Invisibility, 2 sec"] = {
120921,
},
["Quest - Kun-Lai Summit - To the Last Man Summons - Lao-Chen (Start)"] = {
120922,
},
["Quest - Kun-Lai Summit - To the Last Man Summons - Ban"] = {
120923,
},
["Quest - Kun-Lai Summit - To the Last Man Summons - Suna"] = {
120924,
},
["Quest - Kun-Lai Summit - To the Last Man Summons - Lin"] = {
120925,
},
["Saurok MountSelf Anim"] = {
120927,
},
["Je te découpe !"] = {
120928,
},
["Quest - Generic Quest Ping"] = {
120931,
},
["Explosion de haine"] = {
120932,
},
["Quest - Kun-Lai Summit - Summon Barrel Bunny"] = {
120933,
},
["Quest - Kun-Lai Summit - Force Creator to Summon Barrel Bunny"] = {
120934,
},
["Rage croissante"] = {
120935,
421994,
},
["Aveuglement !"] = {
120936,
},
["Quest - Kun-Lai Summit - Launch Yaungol Oil Barrel"] = {
120937,
},
["Frappe brûlante"] = {
120939,
381438,
402793,
402795,
414489,
},
["Residue Aura"] = {
120940,
},
["Dalle"] = {
120941,
},
["Sha"] = {
120944,
148071,
},
["Jus de Meuh"] = {
120945,
},
["Carapace en résine"] = {
120946,
120955,
121095,
},
["Cho Cho Bingo !"] = {
120947,
},
["Piège glissant"] = {
120950,
},
["Piège d'arrêt"] = {
120951,
},
["Quest - Generic Quest Ping 2"] = {
120952,
},
["Falling Down: Lann's Web"] = {
120953,
},
["Quest - Kun-Lai Summit - To the Last Man Event Cleanup"] = {
120956,
},
["Quest - Kun-Lai Summit - Force Demon Creator Cleanup"] = {
120957,
},
["Makeshift Pandaren Grenade"] = {
120963,
},
["Bombe fumigène du temple de l’Est"] = {
120967,
},
["Quest - Kun-Lai Summit - To the Last Man Event Cleanup 2"] = {
120973,
},
["Detect Player"] = {
120979,
},
["Quest - Kun-Lai Summit - To the Last Man Summons - Camera"] = {
120988,
},
["Quest - Kun-Lai Summit - Board Camera"] = {
120991,
},
["Quest - Kun-Lai Summit - Force Demon Creator Board Camera Vehicle"] = {
120992,
},
["Quest - Kun-Lai Summit - Camera Channel Beam"] = {
120999,
},
["Remove 85% Flag on Mantid"] = {
121001,
},
["Periodic Aura, Remove 85% Flag on Mantid"] = {
121002,
},
["Invocation de yéti déchaîné"] = {
121003,
},
["Trigger Rampaging Yeti"] = {
121005,
},
["Coup de pied dans tonneau-bombe"] = {
121009,
},
["Conduite d'air"] = {
121029,
},
["Harmonisation du mana"] = {
121039,
},
["Fureur accablante"] = {
121073,
},
["Clear Ghost Essence"] = {
121088,
},
["Dissiper"] = {
121094,
195993,
195997,
209360,
214369,
227379,
232896,
233167,
},
["Quest - Generic Quest Ping 3"] = {
121096,
},
["Balayage décapitant"] = {
121100,
},
["Quest - Kun-Lai Summit - Launch Finish This!"] = {
121108,
},
["Challenge Mode - 3 Second Warning"] = {
121110,
},
["Tissage de résine"] = {
121114,
},
["Figé dans la résine"] = {
121116,
121448,
},
["Hellscream's Gift: Teleport Out Blackout"] = {
121123,
},
["Notification de Toucher mortel"] = {
121125,
1221044,
},
["Pilote de notification de Toucher mortel"] = {
121128,
},
["Set Focus"] = {
121136,
},
["Shoot Focus"] = {
121137,
},
["Force Summon Garrosh"] = {
121139,
},
["Quest - Kun-Lai Summit - Summon Suna for Transition"] = {
121140,
},
["Quest - Kun-Lai Summit - Summon Ban for Ride"] = {
121142,
},
["Quest - Kun-Lai Summit - Board Balloon"] = {
121143,
},
["Quest - Kun-Lai Summit - Force Demon Creator Board Baloon"] = {
121144,
},
["Quest - Kun-Lai Summit - Summon Baloon for Ride"] = {
121145,
},
["Quest - Kun-Lai Summit - Board Balloon Seat 3"] = {
121149,
},
["Quest - Kun-Lai Summit - Force Demon Creator Board Baloon Seat 3"] = {
121150,
},
["Quest - Kun-Lai Summit - End Baloon Ride"] = {
121151,
},
["Challenge Mode - 2 Second Warning"] = {
121155,
},
["Challenge Mode - 1 Second Warning"] = {
121156,
},
["Challenge Mode - 0 Second GO"] = {
121157,
},
["Challenge Mode - Completed Emote"] = {
121158,
},
["Challenge Mode - Difficulty Aura"] = {
121159,
},
["Projection de bouclier"] = {
121173,
},
["Éruption de flammes"] = {
121174,
218325,
231431,
231441,
231446,
257236,
257239,
257485,
381476,
},
["Invocation de Gu'gueule"] = {
121178,
121179,
},
["Contemplation"] = {
121183,
342175,
},
["Quest - Kun-Lai Summit - Summon Ban Guardian"] = {
121187,
},
["Invocation de rejeton de Gu'gueule"] = {
121191,
},
["Calligraphie supérieure de croc de tigre"] = {
121192,
126997,
},
["Calligraphie supérieure de griffe de tigre"] = {
121193,
126996,
},
["Calligraphie supérieure de corne de buffle"] = {
121194,
126994,
},
["Calligraphie supérieure d’aile de grue"] = {
121195,
126995,
},
["Paragon 5"] = {
121198,
},
["Quest - Kun-Lai Summit - Ban Summons Cleanup"] = {
121199,
},
["Porte une meule de foin"] = {
121202,
121204,
121206,
121207,
121208,
121209,
},
["Gor'jaw Arrival"] = {
121203,
},
["Quest - Kun-Lai Summit - Summon Ban for Monastery"] = {
121205,
},
["Porte un panier à pique-nique"] = {
121210,
121211,
121212,
121213,
121214,
121215,
121216,
121218,
121222,
121225,
121226,
121227,
},
["Yellow Ball Aura"] = {
121217,
},
["Purple Ball Aura"] = {
121219,
},
["Green Ball Aura"] = {
121220,
},
["Orange Ball Aura"] = {
121221,
},
["Éclair spirituel inférieur"] = {
121229,
},
["Hawkmaster with Hawk Aura"] = {
121240,
},
["Into the Mists Scene"] = {
121243,
},
["Esprit de la fureur"] = {
121244,
},
["Rage grandissante"] = {
121246,
333069,
342728,
},
["Into the Mists MASTER"] = {
121248,
},
["Pic-pic !"] = {
121249,
},
["Fracasse-tonneau"] = {
121253,
121255,
123063,
128847,
165148,
172780,
202482,
202484,
209152,
242686,
317495,
330911,
432228,
432229,
},
["Quest - Kun-Lai Summit - Yaungol Oil Effect"] = {
121258,
},
["Lancer de meule de foin"] = {
121264,
},
["Lancer de panier à pique-nique"] = {
121266,
},
["Lancer de panier de grains"] = {
121269,
},
["Invocation d'homme de main de Niuzao"] = {
121270,
},
["Spawn Mantid Fliers Aura"] = {
121276,
},
["Quest - Kun-Lai Summit - Ban Quest Ping"] = {
121277,
},
["Frappes puissantes"] = {
121283,
420792,
420793,
},
["Grummle Floot"] = {
121294,
},
["Tir de canon de Nurong"] = {
121298,
121299,
},
["Mogu Spectre Visual"] = {
121303,
},
["Summon Personal Nurong's Gun Vehicle"] = {
121307,
},
["Nurong's Gun Vehicle Visual Aura"] = {
121321,
},
["Zouchin Village (Cloudy/Light Rain)"] = {
121323,
},
["Résine malléable"] = {
121421,
121422,
},
["Poix caustique"] = {
121440,
121441,
121442,
121443,
126336,
},
["Coup furieux"] = {
121445,
},
["Résine à prise rapide"] = {
121447,
122063,
},
["Lames de l’ombre"] = {
121471,
257702,
273547,
279043,
},
["Lame de l’ombre"] = {
121473,
200647,
200662,
274061,
277524,
},
["Lame de l’ombre en main gauche"] = {
121474,
},
["Bénédiction de l’eauracle"] = {
121483,
216528,
},
["Oukez-les !"] = {
121484,
},
["Diapason klaxxi"] = {
121490,
121527,
122779,
122796,
126372,
126377,
},
["Impulsion de résonance"] = {
121491,
121492,
121503,
121515,
121516,
121530,
121531,
121539,
121540,
128460,
128461,
},
["Resonating Pulse Despawn"] = {
121493,
},
["ScaryCam"] = {
121529,
},
["Peur des ténèbres"] = {
121532,
296800,
1226941,
1315479,
1315587,
},
["Vomi d’ambre"] = {
121533,
123472,
},
["Ping Random Unburrow Bunny"] = {
121534,
},
["Carabine de précision en sombrefer"] = {
121535,
},
["Plume angélique"] = {
121536,
121557,
158624,
},
["See Quest Invis 05 (Paragon 1)"] = {
121537,
},
["Self Submerge Trigger"] = {
121538,
},
["Summon Fei Li"] = {
121542,
},
["Into the Mists TELEPORT TIMER"] = {
121543,
},
["Into the Mists MASTER 02"] = {
121544,
},
["Into the Mists Scene - JF"] = {
121545,
},
["Jade Forest - Unlearned Flight to Cliffside 01"] = {
121553,
},
["Jade Forest - Unlearned Flight to Cliffside 02"] = {
121554,
},
["Jade Forest - Unlearned Flight to Cliffside 03"] = {
121555,
},
["Jade Forest - Unlearned Flight to Cliffside 04"] = {
121556,
},
["Replace Stand with No"] = {
121568,
},
["Replace Stand with Cry"] = {
121569,
},
["Replace Stand with Ready 1H"] = {
121571,
},
["Portal Effect: Wreck of the Sky Shark"] = {
121574,
121606,
},
["Barrage au canon"] = {
121577,
121600,
121605,
121607,
121608,
121609,
121610,
121611,
121613,
127529,
127530,
127531,
142058,
148159,
156128,
156129,
168129,
168148,
168384,
168385,
168390,
168511,
168514,
168515,
168537,
168539,
168540,
168541,
168552,
168820,
168822,
168927,
168929,
169079,
172593,
172594,
172596,
172597,
173470,
173477,
173479,
175118,
175119,
175144,
175145,
176126,
176127,
176128,
176129,
176131,
256369,
256371,
256372,
257304,
257305,
257309,
257310,
257453,
257540,
257583,
257585,
257753,
257962,
257963,
257964,
257965,
258850,
259301,
260283,
260341,
260343,
260956,
274421,
274488,
274490,
275883,
280673,
280674,
280676,
280677,
280678,
280679,
281591,
281926,
282363,
282377,
282378,
284820,
286290,
347370,
433047,
1312590,
1312593,
1312594,
},
["Trait de rage"] = {
121596,
357135,
},
["Piqûre de mouche de sève"] = {
121602,
},
["Créer une cible de tir à l’arc"] = {
121618,
},
["Galleon Anim Replacement Set"] = {
121619,
},
["Dur comme un saurok"] = {
121626,
},
["Forcecast Between a Saurok and a Hard Place"] = {
121627,
},
["Mise au rebut de bouclier d’émeute"] = {
121628,
121629,
},
["Puiser dans l’essence"] = {
121631,
121644,
121880,
152325,
152328,
},
["The Klaxxi Council: Begin Taxi"] = {
121637,
},
["Storytime: Between a Saurok and a Hard Place"] = {
121643,
124938,
},
["Forcecast Riot Shield Throw Away"] = {
121649,
},
["Déposer toutes les cibles de tir à l’arc restantes"] = {
121654,
},
["Grunt Aura - Melee"] = {
121658,
},
["Grunt Reaction - Melee"] = {
121660,
},
["Grunt Reaction - Ranged"] = {
121661,
121724,
},
["Grunt Aura - Ranged"] = {
121662,
},
["Invocation de Taran Zhu"] = {
121676,
122468,
125252,
129611,
130890,
130891,
130963,
131735,
131758,
141571,
208411,
},
["Cosmetic - Small Dust (Thunder King Tablet)"] = {
121684,
},
["Chaussette"] = {
121717,
},
["Mount/Morph World Impact Only"] = {
121720,
},
["Grunt Aura - Periodically Check for Players"] = {
121746,
},
["Grunt Aura - Periodic Check for Players"] = {
121748,
},
["Grunt Aura - Player Jump Charge"] = {
121752,
},
["Projection de briques"] = {
121762,
},
["To Bridge Earth and Sky: Cancel Aura"] = {
121766,
},
["Destin des kor’thik"] = {
121774,
121782,
121784,
},
["Ring Worm Intro Teleport"] = {
121776,
},
["Start Ring Worm Intro Camera"] = {
121780,
},
["Ring Worm Intro Camrea Teleport Timer"] = {
121781,
},
["Ring Worm Intro Guardian Ping and Phase Update"] = {
121785,
},
["Ring Worm Quest Start Guardian Ping"] = {
121786,
},
["Corde pandashan"] = {
121798,
130559,
},
["Destin des Sra’thik"] = {
121802,
121803,
121804,
},
["Monture III parrainage"] = {
121805,
},
["Destin des Zar’thik"] = {
121807,
121809,
121812,
},
["Sagesse du combat"] = {
121817,
129914,
453327,
453328,
453334,
},
["Aile-de-nuit obsidienne"] = {
121820,
},
["Shado-Pan Rope Aura"] = {
121831,
},
["Placer le cristal de résonance klaxxi"] = {
121833,
},
["Panthère de saphir"] = {
121836,
121842,
},
["Panthère de jade"] = {
121837,
121844,
},
["Panthère de rubis"] = {
121838,
121841,
},
["Panthère en héliolithe"] = {
121839,
121843,
},
["Ramasser un tonneau"] = {
121863,
},
["Ramasser une chope"] = {
121864,
},
["Ça va ouker !"] = {
121865,
127657,
127659,
},
["Invocation de tonneau de poudre"] = {
121868,
},
["Spawn Unga Totem Corpse"] = {
121869,
},
["Lancer de tonneau de poudre"] = {
121870,
},
["Jet de fendoir"] = {
121871,
121872,
121888,
},
["Powder Keg Target State"] = {
121873,
},
["Prison d’ambre"] = {
121874,
121876,
121881,
121885,
127266,
129078,
417736,
417759,
417778,
417786,
},
["Ça ouke dur !"] = {
121875,
},
["Hook Landing Effect"] = {
121877,
},
["Bière de la jungle d’Unga collectée"] = {
121878,
130268,
},
["Ba-BAM !"] = {
121879,
121918,
},
["Complètement éclaté"] = {
121883,
},
["Cœur de chaos"] = {
121884,
},
["Lancer la Brassejungle d'Unga dans le chaudron"] = {
121886,
},
["Eye Trigger Ping"] = {
121887,
},
["Powder Keg Targeting"] = {
121889,
},
["Les yeux vous voient"] = {
121890,
},
["Jet de bouteille cassée"] = {
121891,
},
["Attraper le scorbut !"] = {
121893,
},
["Invocation de Lori"] = {
121894,
},
["Invocation d'orange anti-scorbut"] = {
121895,
},
["Invocation d'oiseaux"] = {
121899,
},
["Summon Scurvy Orange (Player)"] = {
121901,
},
["Lancer l’orange"] = {
121903,
},
["Cancel Throw Cleaver"] = {
121904,
},
["Saisie d'orange"] = {
121905,
},
["Chope collectée"] = {
121906,
},
["Collecte de tonneau"] = {
121907,
131760,
305542,
},
["Manger une orange"] = {
121909,
},
["Scorbut"] = {
121910,
121914,
141962,
},
["Appeler les oiseaux"] = {
121911,
},
["Vitamine C"] = {
121913,
141517,
142132,
},
["Coup au crâne"] = {
121915,
137707,
},
["Transformation en geist"] = {
121916,
127534,
},
["Unga Jungle Brew Keg Scaling Aura"] = {
121917,
},
["Summon Zipline"] = {
121919,
121944,
121952,
121956,
},
["Glyphe de cor de l'hiver"] = {
121920,
},
["Manger une banane"] = {
121921,
121925,
393938,
1216998,
1217000,
},
["Break Amber: Initiate"] = {
121922,
132572,
},
["Respond to Orange Throw"] = {
121923,
},
["Respond to Orange Pickup"] = {
121924,
},
["Unga Brew Keg Scaling Aura Cover"] = {
121926,
},
["Force Player to Ping Throw"] = {
121927,
},
["Force Player to Ping Pickup"] = {
121928,
},
["Étourdir le capitaine Ouk"] = {
121929,
},
["Fixation sur le porteur de l'orange"] = {
121930,
},
["Cannon State"] = {
121932,
},
["Babam Keg Aura"] = {
121933,
},
["Brassejungle d’Unga"] = {
121934,
},
["Totem de l’île aux singes"] = {
121936,
},
["Regard du singe en colère"] = {
121937,
},
["Lâcher de bière"] = {
121938,
122131,
123538,
130262,
217067,
},
["Invocation de bière"] = {
121939,
130263,
},
["Vol d'orange"] = {
121940,
},
["Rafraîchissement de Bo"] = {
121941,
},
["Boss Keg Collected"] = {
121942,
},
["Unga Brew Progress Bar"] = {
121943,
},
["Send Event Cauldron Event Completion"] = {
121945,
},
["Babam Powder Kegs Aura"] = {
121946,
},
["Cinq fruits et légumes par jour…"] = {
121947,
},
["Croissance de parasite"] = {
121949,
122359,
123227,
123265,
123278,
123279,
123280,
123409,
123410,
123411,
123412,
123413,
123414,
123415,
124366,
124367,
124374,
124376,
168885,
},
["Frustration"] = {
121950,
1280821,
},
["Brewmaster Bo's Healing"] = {
121953,
},
["Roquette de Ba-Bam Rocket"] = {
121954,
121958,
},
["Brewmaster Bo's Healing Aura"] = {
121955,
122549,
},
["Chihozen Binono - Costume"] = {
121959,
},
["Enchaînement de poings"] = {
121960,
},
["Tourbillon de barrage de roquettes"] = {
121962,
},
["Lancer la bière d'Unga renversée dans le chaudron"] = {
121963,
},
["Spawn Pool of Bad Brew"] = {
121964,
},
["Bombardier de la jungle"] = {
121965,
},
["Summon Spilled Brew"] = {
121969,
123204,
},
["Throw Keg Explosion"] = {
121972,
},
["Guérir le scorbut"] = {
121973,
},
["Éclaboussure de bière"] = {
121974,
131309,
},
["Chihozen Binono Keg Aura"] = {
121976,
},
["Despawn Orange"] = {
121977,
},
["Crise de scorbut !"] = {
121978,
},
["Tornade tropicale"] = {
121979,
121983,
121985,
},
["Remove Grab Aura"] = {
121980,
},
["Déflagration instable"] = {
121981,
121982,
121984,
128303,
128322,
128324,
128325,
128326,
329521,
329836,
329858,
424077,
424195,
1240199,
1263816,
},
["Enchantement d'arme (Arme magique)"] = {
121988,
},
["Magic Weapon (DND)"] = {
121992,
},
["Scalpel d’ambre"] = {
121994,
121995,
},
["Ambre en fusion"] = {
122004,
122005,
},
["Enchantment Passive Test"] = {
122008,
},
["Lancer de chope enflammée"] = {
122010,
122022,
},
["Mantid Wave Controller"] = {
122019,
},
["The Klaxxi Council: Taxi Broadcasts"] = {
122020,
},
["Pistage des mascottes"] = {
122026,
1244920,
1244922,
},
["Set Alternate Power to 0"] = {
122040,
},
["Hozen Pirate Ship Sail"] = {
122060,
},
["Résine corrosive"] = {
122064,
122123,
128425,
128427,
128428,
129005,
},
["Rapatriement de partenaire"] = {
122068,
},
["Fermentation"] = {
122069,
126681,
154331,
208439,
},
["The Klaxxi Council: Kill Credit"] = {
122070,
},
["Copie des points de vie"] = {
122074,
},
["Proc on Any Harmful Hit"] = {
122077,
},
["Peur de la mort"] = {
122078,
296810,
415036,
415038,
},
["Colporte-bombe"] = {
122079,
},
["Bombe de plage"] = {
122080,
},
["The Klaxxi Council: Trigger Set 01"] = {
122084,
},
["The Klaxxi Council: Trigger Kil'ruk 01"] = {
122085,
},
["Boum la bombe de plage"] = {
122087,
},
["Escorte en cours"] = {
122088,
122089,
},
["Fiery Aura LARGE"] = {
122091,
},
["Coup du bambou"] = {
122099,
},
["Fusée de canon"] = {
122101,
},
["Cannon Impact"] = {
122103,
125456,
},
["Invocation de Batu"] = {
122104,
},
["Appelé d’Élune"] = {
122114,
},
["Peur de l'abandon"] = {
122119,
},
["Peur du vide"] = {
122120,
1301304,
1301323,
1301325,
1301327,
1301329,
1302835,
1313538,
1321888,
1329772,
},
["Étoile divine"] = {
122121,
383356,
390845,
390981,
},
["Vilain yack"] = {
122124,
},
["Bassin de résine corrosive"] = {
122125,
},
["Throw Keg Visual"] = {
122129,
},
["Libération de serpent"] = {
122132,
},
["Écorceur"] = {
122134,
},
["Summon Ghosts from Urns - Summons"] = {
122137,
},
["Invocation d'embusqué d'Unga"] = {
122148,
},
["Vivacité"] = {
122149,
198923,
198924,
215996,
216715,
216831,
216908,
221296,
227380,
231421,
296086,
350855,
426702,
454857,
454859,
455391,
463611,
},
["Renforts de Rikkitun"] = {
122153,
},
["Détournement de Kil'ruk"] = {
122156,
},
["Pince d’acier"] = {
122157,
},
["Ange de la mort"] = {
122158,
123075,
131767,
141859,
148652,
},
["Fourre-bière pandaren"] = {
122159,
},
["Déprédation"] = {
122161,
142228,
142269,
142270,
142272,
148676,
148677,
148681,
157742,
157744,
157756,
449248,
449276,
449277,
449279,
1222466,
1222468,
},
["Motherseed Visual Aura"] = {
122162,
},
["Chevaucheur de tonneau"] = {
122163,
122169,
},
["Lévitation de Graine-mère"] = {
122165,
},
["Reverse Cast Reave"] = {
122166,
},
["Cosmetic - Loot Sparkles - GREEN"] = {
122170,
},
["Chant rikkitun"] = {
122171,
122957,
128415,
},
["Invocation d’une ancienne hantise"] = {
122172,
},
["Forcecast Summon Ancient Haunt"] = {
122173,
},
["Récupérer les restes"] = {
122177,
122187,
122188,
},
["Invocation de gros oiseau"] = {
122178,
},
["Orbe des ombres"] = {
122183,
},
["Summon Barrel Stalker"] = {
122184,
125918,
},
["Health Stalker"] = {
122185,
},
["Portal Effect: Unga Ingoo"] = {
122186,
},
["Remède hozen ancestral"] = {
122190,
},
["Brume restauratrice de Bo"] = {
122192,
122194,
123898,
123908,
126667,
},
["Kill Credit WEST"] = {
122195,
},
["Kill Credit SOUTHEAST"] = {
122196,
},
["Kill Credit NORTHEAST"] = {
122197,
},
["Cible sonique"] = {
122201,
},
["Quest - Townlong Steppes - Destroy Yak"] = {
122202,
},
["Barrel Targeting"] = {
122205,
122537,
},
["Spiritueux de Panse de Fer"] = {
122206,
},
["Brasier de jade"] = {
122208,
122210,
},
["Appel du Saccageur des vents"] = {
122209,
},
["Brûlure de jade"] = {
122211,
},
["Jade Blaze Periodic (DNT)"] = {
122212,
},
["Hui géant"] = {
122213,
},
["Set Anchor Point"] = {
122219,
},
["Reverse Cast Ride S3 (Seat 1 target)"] = {
122227,
},
["Reverse Cast Ride S4 (Seat 2 Target)"] = {
122228,
},
["Poix cristallisée"] = {
122246,
},
["Recherche de canonniers"] = {
122247,
},
["Light's Hammer Cosmetic"] = {
122257,
122258,
158407,
158408,
338929,
},
["Bière maudite"] = {
122260,
},
["PRK Test II"] = {
122261,
},
["Horde Intro Alliance Cannonfire Trails"] = {
122262,
},
["Complete \"Make A Fighter Out of Me\" Clean Up"] = {
122264,
},
["Cancel Aura: Angel of Death Preview"] = {
122265,
},
["Relique du désert"] = {
122266,
122273,
},
["Cachet du désert"] = {
122267,
122274,
},
["Emblème du désert"] = {
122268,
122275,
},
["Insigne du désert"] = {
122269,
122276,
},
["Ecusson du désert"] = {
122270,
122277,
},
["Shomi Kill Credit"] = {
122271,
124304,
124306,
},
["Shomi Quest Giver Record On"] = {
122272,
},
["Atténuation du mal"] = {
122278,
123715,
175395,
},
["Élixir de soins"] = {
122280,
122281,
427296,
428439,
467281,
},
["Tenir le baril"] = {
122297,
155438,
},
["Aura de gardien de Fei Li"] = {
122298,
},
["Annuler Lance de perforation"] = {
122299,
},
["Psyfiend Visual"] = {
122300,
},
["Quest - Townlong Steppes - Summon Hopping Ghosts"] = {
122308,
},
["Marque des catacombes"] = {
122309,
122319,
},
["Cachet des catacombes"] = {
122310,
122320,
},
["Emblème des catacombes"] = {
122311,
122321,
},
["Médaillon des catacombes"] = {
122312,
122322,
},
["Symbole des catacombes"] = {
122313,
122323,
},
["Cachet de compassion"] = {
122314,
122324,
},
["Cachet de fidélité"] = {
122315,
122325,
},
["Cachet de grâce"] = {
122316,
122326,
},
["Cachet de patience"] = {
122317,
122327,
},
["Cachet de dévotion"] = {
122318,
122328,
},
["Quest - Townlong Steppes - Summon Hopping Ghosts 4"] = {
122330,
},
["Quest - Townlong Steppes - Summon Hopping Ghosts 3"] = {
122331,
},
["Quest - Townlong Steppes - Summon Hopping Ghosts 2"] = {
122332,
},
["Sonic Ring Visual [DNT]"] = {
122334,
},
["Cosmetic - Soul Trap"] = {
122335,
},
["Anneau sonique"] = {
122336,
},
["Mille poings"] = {
122337,
126366,
126367,
},
["Choisir Fei Li"] = {
122338,
},
["Choisir Fleur des Neiges"] = {
122339,
},
["Choisir Yalia Sage Murmure"] = {
122340,
},
["Scene Timer 01"] = {
122341,
},
["Locate Paragon 4 Quest Credit"] = {
122342,
},
["Cut to Black"] = {
122343,
},
["A un tonneau"] = {
122345,
156267,
156271,
156272,
156273,
156275,
156276,
},
["Assignation de tonneau"] = {
122346,
122347,
130294,
},
["Aura corrosive"] = {
122348,
122349,
},
["Barrels"] = {
122353,
},
["Invocation de Fleur des Neiges"] = {
122356,
},
["Invocation de Yalia Sage Murmure"] = {
122357,
},
["Hozen Pirate Ship Sail Back"] = {
122361,
},
["Summon Sonic Rings - Tri Shot"] = {
122362,
},
["Clear Barrel Delivery"] = {
122363,
},
["Plan de la mort"] = {
122364,
140833,
140834,
140835,
140836,
140837,
140838,
157359,
415821,
},
["Summon Sonic Rings - 4 Diagonals"] = {
122365,
122366,
122367,
122368,
},
["Refaçonner la vie"] = {
122370,
122784,
124136,
},
["Fléau des hozen"] = {
122373,
},
["Forcecast Hozenbane"] = {
122374,
},
["Summon Sonic Rings - Sprial Clockwise"] = {
122375,
},
["Lâcher de tonneau"] = {
122376,
},
["Summon Sonic Rings - Ripple"] = {
122377,
},
["Zhu's Despair: Quintessence Repo Yi-Mo"] = {
122384,
},
["Forcecast Barrel Drop"] = {
122385,
},
["Armure de jambe écaille-de-fer"] = {
122386,
124128,
},
["Armure de jambe en ombrecuir"] = {
122387,
124129,
},
["Armure de jambe couvrehargne"] = {
122388,
124127,
},
["Frappe d’ambre"] = {
122389,
},
["Shoot Crossbow"] = {
122391,
},
["Fil ensorcelé céruléen supérieur"] = {
122392,
125555,
},
["Fil ensorcelé perlescent supérieur"] = {
122393,
125554,
},
["Combat pour le contrôle"] = {
122395,
},
["Tir de défenseur"] = {
122397,
},
["Explosion d’ambre"] = {
122398,
122402,
133603,
143967,
312246,
312261,
},
["Pleutres !"] = {
122399,
},
["Frénésie de poisson"] = {
122404,
},
["Pluie de lames"] = {
122406,
122407,
239081,
239082,
239083,
393270,
393278,
393282,
393289,
},
["Frappe kor’thik"] = {
122409,
123962,
123963,
},
["Lancer main droite"] = {
122410,
},
["Rik Rik est furieux"] = {
122411,
},
["Jeté"] = {
122413,
122418,
122420,
185902,
185903,
185966,
185979,
359951,
},
["Crachat de bière"] = {
122414,
},
["Spewing Brew (Catch)"] = {
122417,
},
["Coup de pied dans le tonneau"] = {
122419,
},
["Flèche trempée dans la poix"] = {
122423,
126328,
129119,
},
["Allumer feu de bière"] = {
122424,
},
["Summon Sonic Rings - Zig Zag - Leg B"] = {
122426,
},
["Summon Sonic Rings - Zag Zig - Leg B"] = {
122427,
},
["Summon Sonic Rings - Zig Zag - Leg C"] = {
122428,
},
["Summon Sonic Rings - Zag Zig - Leg C"] = {
122429,
},
["Summon Sonic Rings - Zig Zag - Leg D"] = {
122430,
},
["Summon Sonic Rings - Zag Zig - Leg D"] = {
122431,
},
["Summon Sonic Rings - 72 Left"] = {
122432,
},
["Summon Sonic Rings - 72 Right"] = {
122433,
},
["Summon Sonic Rings - 90 Left"] = {
122434,
},
["Summon Sonic Rings - 90 Right"] = {
122435,
},
["Bouchon débouchonné"] = {
122436,
},
["Summon Sonic Rings - Quad Shot"] = {
122437,
},
["Sha Active"] = {
122438,
},
["Quest - Townlong Steppes - Summon Protector Yi"] = {
122441,
},
["Invocation de Lao Chin"] = {
122442,
122459,
122463,
125250,
},
["Energy Drain & 50% HP"] = {
122452,
},
["Gold Active"] = {
122453,
124176,
},
["Piétinement de tortue"] = {
122462,
122466,
122469,
},
["Toucher du karma"] = {
122470,
124280,
125174,
},
["Ping - Player is <= 50% Health"] = {
122471,
},
["Ping - Player is <= 25% Health"] = {
122472,
},
["Generic - Register with Demon Creator as Health Listener"] = {
122476,
},
["Ookie's Keg Aura"] = {
122478,
},
["Snatch Master's Flame Backup Aura Timer"] = {
122483,
},
["Forced Open Edict of Temperance"] = {
122484,
},
["Manger un poisson"] = {
122485,
122493,
164468,
168473,
182518,
182520,
210187,
214223,
1307051,
},
["Forced Open Edict of Temperance Aura"] = {
122486,
},
["Aspect du faucon"] = {
122487,
204593,
204597,
},
["Aspect du guépard"] = {
122489,
186257,
186258,
186283,
203233,
263829,
343241,
356781,
391082,
391337,
},
["Aspect de la meute"] = {
122490,
},
["Summon Sonic Rings - Five Spokes"] = {
122491,
},
["Summon Sonic Rings - 144 Left"] = {
122494,
},
["Summon Sonic Rings - 144 Right"] = {
122495,
},
["Cosmetic Shadow Channel"] = {
122499,
177757,
184330,
184801,
},
["Grossir"] = {
122500,
},
["Pouvoir des carottes"] = {
122501,
},
["Riz fusée"] = {
122502,
},
["Ambre ardent"] = {
122503,
122504,
123020,
},
["Generic - Unregister with Demon Creator as Health Listener"] = {
122505,
},
["Trigger Lao-Chin Holdout Finished Line"] = {
122508,
},
["Summon Sonic Rings - Backwards"] = {
122511,
},
["Summon Sonic Rings - Forward and Back"] = {
122512,
},
["Consommer l’ambre"] = {
122516,
123156,
},
["Clear Has Barrel"] = {
122518,
},
["Trigger Lao-Chin Holdout Turn-in Despawn"] = {
122521,
},
["Drain Barrel (Top)"] = {
122522,
},
["Brûler un cadavre de mantide"] = {
122523,
},
["Summon Mantid Shooting Gallery Boss Aura"] = {
122525,
},
["Summon Mantid Shooting Gallery Boss"] = {
122526,
},
["Esprit fée"] = {
122529,
122564,
122567,
123309,
123311,
},
["Rude Wakening: Boss Whisper 1"] = {
122530,
},
["Flying Boss Kill Credit"] = {
122533,
},
["Rude Wakening: Sonic Pulse"] = {
122536,
},
["Carapace d’ambre"] = {
122540,
},
["Rude Wakening: Malik Rises"] = {
122544,
},
["See Quest Invis 06 (Paragon 2)"] = {
122545,
},
["Quest - Brew Explosion Visual"] = {
122546,
},
["Boss Proximity Aura"] = {
122548,
},
["Rude Wakening: Trigger Malik 01"] = {
122550,
},
["Nettoyer la Saillie"] = {
122553,
},
["The Challenger's Ring: Summon Snow Blossom Actor"] = {
122554,
},
["Mutation concentrée"] = {
122556,
},
["The Challenger's Ring: Summon Snow Blossom Fighter"] = {
122557,
},
["Generic - Timer Aura"] = {
122558,
},
["See Corpse Aura"] = {
122559,
},
["Invisible Corpse Aura"] = {
122560,
},
["Force Nearby Players to Phase Update"] = {
122561,
},
["Invocation de Nurong"] = {
122563,
124159,
125249,
129162,
},
["Entraînement de Shomi"] = {
122565,
},
["Start Spyglass Camera"] = {
122566,
},
["Heaume de garde-esprit"] = {
122568,
},
["Epaulières de garde-esprit"] = {
122569,
},
["Cuirasse de garde-esprit"] = {
122570,
},
["Gantelets de garde-esprit"] = {
122571,
},
["Cuissards de garde-esprit"] = {
122572,
},
["Brassards de garde-esprit"] = {
122573,
},
["Bottes de garde-esprit"] = {
122574,
},
["Ceinture de garde-esprit"] = {
122575,
},
["Heaume forgé par les fantômes"] = {
122576,
},
["Epaulières forgées par les fantômes"] = {
122577,
},
["Cuirasse forgée par les fantômes"] = {
122578,
},
["Gantelets forgés par les fantômes"] = {
122579,
},
["Cuissards forgés par les fantômes"] = {
122580,
},
["Brassards forgés par les fantômes"] = {
122581,
},
["Bottes forgées par les fantômes"] = {
122582,
},
["Ceinture forgée par les fantômes"] = {
122583,
},
["Heaume en sanctacier"] = {
122584,
},
["Epaulières en sanctacier"] = {
122585,
},
["Cuirasse en sanctacier"] = {
122586,
},
["Gantelets en sanctacier"] = {
122587,
},
["Cuissards en sanctacier"] = {
122588,
},
["Brassards en sanctacier"] = {
122589,
},
["Bottes en sanctacier"] = {
122590,
},
["Ceinture en sanctacier"] = {
122591,
},
["Heaume de garde-esprit ouvragé"] = {
122592,
},
["Epaulières de garde-esprit ouvragées"] = {
122593,
},
["Cuirasse de garde-esprit ouvragée"] = {
122594,
},
["Gantelets de garde-esprit ouvragés"] = {
122595,
},
["Cuissards de garde-esprit ouvragés"] = {
122596,
},
["Brassards de garde-esprit ouvragés"] = {
122597,
},
["Bottes de garde-esprit ouvragées"] = {
122598,
},
["Ceinture de garde-esprit ouvragée"] = {
122599,
},
["Heaume ouvragé en sanctacier"] = {
122608,
},
["Epaulières ouvragées en sanctacier"] = {
122609,
},
["Cuirasse ouvragée en sanctacier"] = {
122610,
},
["Gantelets ouvragés en sanctacier"] = {
122611,
},
["Cuissards ouvragés en sanctacier"] = {
122612,
},
["Brassards ouvragés en sanctacier"] = {
122613,
},
["Bottes ouvragées en sanctacier"] = {
122614,
},
["Ceinture ouvragée en sanctacier"] = {
122615,
},
["Heaume de revenant de belligérant"] = {
122616,
},
["Epaulières de revenant de belligérant"] = {
122617,
},
["Cuirasse de revenant de belligérant"] = {
122618,
},
["Gantelets de revenant de belligérant"] = {
122619,
},
["Cuissards de revenant de belligérant"] = {
122620,
},
["Brassards de revenant de belligérant"] = {
122621,
},
["Bottes de revenant de belligérant"] = {
122622,
},
["Ceinture de revenant de belligérant"] = {
122623,
},
["Heaume spirituel de belligérant"] = {
122624,
},
["Epaulières spirituelles de belligérant"] = {
122625,
},
["Cuirasse spirituelle de belligérant"] = {
122626,
},
["Gantelets spirituels de belligérant"] = {
122627,
},
["Cuissards spirituels de belligérant"] = {
122628,
},
["Brassards spirituels de belligérant"] = {
122629,
},
["Bottes spirituelles de belligérant"] = {
122630,
},
["Ceinture spirituelle de belligérant"] = {
122631,
},
["Boucle de ceinture en acier vivant"] = {
122632,
131467,
},
["Passe-partout fantomatique"] = {
122633,
130100,
},
["Bouclier en sanctacier"] = {
122635,
},
["Bouclier de garde-esprit"] = {
122636,
},
["Hache en fil de forge"] = {
122637,
},
["Lame forgée par les fantômes"] = {
122638,
},
["Marteau fantasmatique"] = {
122639,
},
["Décimateur lamesprit"] = {
122640,
},
["Éclat fantôme"] = {
122641,
},
["Bouclier ouvragé en sanctacier"] = {
122642,
},
["Bouclier de garde-esprit ouvragé"] = {
122643,
},
["Hache en fil de forge ouvragée"] = {
122644,
},
["Lame ouvragée forgée par les fantômes"] = {
122645,
},
["Marteau fantasmatique ouvragé"] = {
122646,
},
["Décimateur lamesprit ouvragé"] = {
122647,
},
["Éclat fantôme ouvragé"] = {
122648,
},
["Cuirasse de saccageur fantôme"] = {
122649,
},
["Gantelets de saccageur fantôme"] = {
122650,
},
["Cuirasse en acier vivant"] = {
122651,
},
["Gantelets en acier vivant"] = {
122652,
},
["Cuirasse d’acier antique"] = {
122653,
},
["Gantelets d’acier antique"] = {
122654,
},
["Villagers Greet You"] = {
122657,
122658,
},
["Cosmetic - Drink In Chair"] = {
122659,
},
["JEWELCRAFTING TEMPLATE"] = {
122660,
},
["Bague ornée"] = {
122661,
},
["Collier d’ombrefeu"] = {
122662,
},
["Pierre sournoise d’observation"] = {
122663,
},
["Cœur de la terre"] = {
122664,
},
["Bague d’ombre en pierre sournoise"] = {
122665,
},
["Chevalière de seigneur"] = {
122666,
},
["Anneau de chute du lion"] = {
122667,
},
["Bague du sang"] = {
122668,
},
["Reflet de la mer"] = {
122669,
},
["Amulette brise-golem"] = {
122670,
},
["Chaîne de veuve"] = {
122671,
},
["Cercle de mageciel"] = {
122672,
},
["Pendentif en opale du tigre"] = {
122673,
},
["Œil de serpent délicat"] = {
122674,
},
["Œil de serpent soutenu"] = {
122675,
},
["Œil de serpent brillant"] = {
122676,
},
["Œil de serpent étincelant"] = {
122677,
},
["Œil de serpent solide"] = {
122678,
},
["Œil de serpent subtil"] = {
122679,
},
["Œil de serpent lisse"] = {
122680,
},
["Œil de serpent rigide"] = {
122681,
},
["Œil de serpent rapide"] = {
122682,
},
["Œil de serpent précis"] = {
122683,
},
["Œil de serpent cassé"] = {
122684,
},
["Œil de serpent miroitant"] = {
122685,
},
["Relique de ver-de-peur"] = {
122686,
122696,
},
["Charme des Dix mélodies"] = {
122687,
122697,
},
["Tresse des Dix mélodies"] = {
122688,
122698,
},
["Nœud des Dix mélodies"] = {
122689,
122699,
},
["Ecusson de ver-de-peur"] = {
122690,
122700,
},
["Relique de Kypari Zar"] = {
122691,
122701,
},
["Cachet de Kypari Zar"] = {
122692,
122702,
},
["Emblème de Kypari Zar"] = {
122693,
122703,
},
["Insigne de Kypari Zar"] = {
122694,
122704,
},
["Ecusson de Kypari Zar"] = {
122695,
122705,
},
["Annulation du bruit"] = {
122706,
122707,
},
["Yack de la grande expédition"] = {
122708,
122729,
},
["Force et brio"] = {
122713,
122718,
314333,
314385,
314431,
314432,
},
["Vélocité des eauracles"] = {
122714,
},
["Portal Effect: Shado-Pan Garrison"] = {
122716,
138816,
138819,
},
["Portail : Garnison des Pandashan"] = {
122717,
138818,
},
["Collecte d’ombre"] = {
122720,
122721,
122722,
122723,
122724,
},
["Émissin d'ombre"] = {
122725,
},
["Portail : Dao Shan’ze"] = {
122726,
},
["Portal Effect: Shan'ze Dao"] = {
122727,
},
["A Cry in the Dark: Trigger Set 01"] = {
122728,
},
["Trajet à dos de yack"] = {
122730,
},
["Create Noise Cancelling Area Trigger"] = {
122731,
},
["Jade Raccoon Despawn Aura - HW"] = {
122732,
},
["Jade Raccoon Despawn"] = {
122733,
},
["Cônes cassés"] = {
122737,
},
["Convertir"] = {
122740,
123119,
308380,
},
["The Challenger's Ring: Despawn Summons"] = {
122742,
},
["The Challenger's Ring: Summon Yalia Sagewhisper Fighter"] = {
122746,
},
["Appel des esprits funèbres"] = {
122747,
},
["Demander au mystique Chapoiseau de partir"] = {
122750,
},
["Demander au cousin Mains Lentes de partir"] = {
122751,
},
["Points faibles"] = {
122757,
123235,
123423,
123424,
123425,
123426,
123427,
123428,
},
["Expiration"] = {
122760,
122761,
418269,
418308,
},
["Abandon Challenger's Ring"] = {
122762,
},
["Snow Blossom Guardian Aura"] = {
122765,
},
["Yalia Guardian Aura"] = {
122766,
},
["Ombres de l’effroi"] = {
122767,
122768,
125843,
},
["Forcecast Ping Fighter"] = {
122772,
},
["Ping Fighter"] = {
122776,
},
["Diffusion de la magie"] = {
122783,
1243287,
},
["Rayon d'ambre"] = {
122785,
},
["The Challenger's Ring: Summon Yalia Actor"] = {
122787,
},
["Update Phases and Summon Rocks"] = {
122788,
},
["Ambre bouillonnant"] = {
122790,
122977,
125719,
128912,
},
["Aura de gardien de Yi"] = {
122793,
},
["Poussée d'ambre"] = {
122798,
},
["Bound With Wood: Create Wood"] = {
122817,
},
["Poussière de papillonneur"] = {
122823,
122825,
122826,
122833,
},
["Test Vehicle"] = {
122824,
147984,
},
["Bandage pandashan"] = {
122829,
},
["Aura de gardien de Chao"] = {
122830,
},
["Taper un papillonneur"] = {
122834,
},
["Blasterboot Jump 02"] = {
122836,
},
["Summon Kaz'tik Visual"] = {
122837,
},
["Entaille tempétueuse"] = {
122838,
122839,
122842,
122850,
122853,
122854,
125689,
125690,
125692,
472662,
},
["Sha Active Sky"] = {
122841,
},
["Blasterboot Jump 01"] = {
122846,
},
["Blasterboot Visual"] = {
122848,
},
["Grognement de chien"] = {
122849,
},
["Raid Warning: I'm Standing In Cleansing Waters"] = {
122851,
},
["Souffle solaire"] = {
122855,
123105,
167679,
167687,
1242138,
},
["Dogs Hate Me"] = {
122856,
},
["Cancel Fixate Aura on Players"] = {
122859,
},
["Bannière du Lotus doré"] = {
122863,
},
["QA Test Stun"] = {
122865,
},
["QA Test Root"] = {
122866,
},
["QA Test Proc Root"] = {
122867,
},
["QA Test Proc Stun"] = {
122868,
},
["QA Test Fear"] = {
122869,
},
["QA Test Horror"] = {
122870,
},
["Provocation de chien"] = {
122875,
},
["QA Test Disarm"] = {
122876,
},
["QA Test Cyclone"] = {
122878,
},
["QA Test Incapacitate (Mez DR)"] = {
122879,
122880,
},
["Éclair instable"] = {
122881,
122907,
122938,
},
["QA Test Silence"] = {
122882,
},
["QA Test Charm"] = {
122883,
},
["QA Test 50% snare"] = {
122885,
},
["QA Test 70% Snare"] = {
122886,
},
["QA Test Interrupt"] = {
122887,
},
["QA Test 25% Heal Reduction"] = {
122889,
},
["QA Test Sprint"] = {
122891,
},
["QA Test Damage Absorb"] = {
122892,
},
["QA Test Heal Absorb"] = {
122893,
},
["Relique du Grouillement"] = {
122896,
122901,
},
["Cachet du Grouillement"] = {
122897,
122902,
},
["Emblème du Grouillement"] = {
122898,
122903,
},
["Insigne du Grouillement"] = {
122899,
122904,
},
["Ecusson du Grouillement"] = {
122900,
122905,
},
["QA Test -100% Energy Regen"] = {
122906,
},
["QA Test Cast 50% Speed Reduction"] = {
122909,
},
["QA Test Cast 100% Speed Reduction"] = {
122910,
},
["Pâtée pour chien du maître-chien"] = {
122911,
},
["Shinyseed Visual Aura"] = {
122915,
},
["Maître-chien Braun dévoré"] = {
122916,
},
["Relique du rêve doré"] = {
122917,
122922,
},
["Cachet du rêve doré"] = {
122918,
122923,
},
["Emblème du rêve doré"] = {
122919,
122924,
},
["Insigne du rêve doré"] = {
122920,
122925,
},
["Ecusson du rêve doré"] = {
122921,
122926,
},
["Dog Leap Boss"] = {
122927,
122929,
122932,
},
["Éclaircissement de voix"] = {
122933,
},
["Cueillir une fleur"] = {
122934,
},
["Keg Delivery Credit"] = {
122935,
},
["Rescue Captive Spirit Ping"] = {
122937,
},
["Lévitation de pierres"] = {
122940,
},
["Summon Kaz'tik Precast"] = {
122943,
},
["Iyyokuk's Amber State"] = {
122945,
},
["Invocation d’un sha instable"] = {
122946,
122952,
122953,
122954,
},
["Statue Freeze Standing Anim Kit"] = {
122947,
},
["Frappe invisible"] = {
122949,
122982,
122994,
123017,
125242,
},
["Mama Stormstout's Amber State"] = {
122951,
},
["Rugissement attisant"] = {
122959,
309675,
},
["Elder Shu Bandage Visual"] = {
122961,
},
["Atténuer"] = {
122970,
},
["Quest - Townlong Steppes - Summon Chao the Voice"] = {
122971,
},
["Protéger"] = {
122972,
122973,
223657,
223658,
259121,
273310,
335196,
335198,
},
["Tempête céleste"] = {
122976,
123013,
138634,
138637,
198053,
1234752,
},
["Invocation d’une Terreur incarnée"] = {
122995,
122996,
},
["Corruption céleste"] = {
122997,
},
["Linguiste arcanique"] = {
122998,
122999,
210086,
1235476,
1257704,
1302361,
},
["Terroriser"] = {
123011,
123012,
123018,
434779,
434808,
},
["Ambre volatil"] = {
123014,
123198,
},
["Han's Amber State"] = {
123015,
},
["Focalisation céleste"] = {
123016,
},
["Piqué sonore"] = {
123021,
123029,
123057,
123065,
128112,
},
["Invocation d’une Terreur minuscule"] = {
123026,
123027,
123038,
123508,
},
["Rage shan'ze"] = {
123031,
},
["Sphère sombre"] = {
123034,
123364,
123366,
},
["Mantid Barrel Interact"] = {
123035,
},
["Player Throw Barrel"] = {
123039,
},
["Torve-esprit"] = {
123040,
132604,
200174,
284485,
292573,
382109,
1230339,
1280137,
},
["Create Stunned White Petal Carp Item"] = {
123041,
},
["Check Combat"] = {
123042,
123650,
},
["Quest - Townlong Steppes - Summon Lao-Chin"] = {
123046,
},
["Lao-Chin Guardian Aura"] = {
123047,
},
["Invocation de Han Brune d’Orage"] = {
123048,
},
["Sangsue de puissance"] = {
123050,
200010,
262484,
262485,
284621,
284622,
343727,
},
["Kaz'tik Emerges Ground Effect"] = {
123053,
},
["Invocation de carpe de Blanc-Pétale étourdie"] = {
123056,
},
["Déstabiliser"] = {
123059,
157657,
163466,
263902,
334688,
334695,
351091,
351092,
352886,
359688,
372632,
408805,
413070,
},
["Extirpation"] = {
123060,
146708,
286778,
447411,
447440,
450191,
450199,
450343,
450345,
450357,
452096,
452100,
456519,
456521,
461820,
},
["La pêche de Ren"] = {
123061,
},
["Réveil de Pierre-Verte"] = {
123064,
},
["Pluie céleste"] = {
123067,
125075,
},
["Eat Gazelle: Meat"] = {
123068,
},
["Eat Gazelle: Bone"] = {
123069,
},
["Manger une gazelle"] = {
123070,
},
["Item - Death Knight T14 DPS 2P Bonus"] = {
123077,
},
["Item - Death Knight T14 DPS 4P Bonus"] = {
123078,
},
["Item - Death Knight T14 Blood 2P Bonus"] = {
123079,
},
["Item - Death Knight T14 Blood 4P Bonus"] = {
123080,
},
["Âcreté"] = {
123081,
},
["Item - Druid T14 Balance 2P Bonus"] = {
123082,
},
["Item - Druid T14 Balance 4P Bonus"] = {
123083,
},
["Item - Druid T14 Feral 2P Bonus"] = {
123084,
},
["Item - Druid T14 Feral 4P Bonus"] = {
123085,
},
["Item - Druid T14 Guardian 2P Bonus"] = {
123086,
},
["Item - Druid T14 Guardian 4P Bonus"] = {
123087,
},
["Item - Druid T14 Restoration 2P Bonus"] = {
123088,
},
["Item - Druid T14 Restoration 4P Bonus"] = {
123089,
},
["Item - Hunter T14 2P Bonus"] = {
123090,
},
["Item - Hunter T14 4P Bonus"] = {
123091,
},
["Sonic Divebomb Visual"] = {
123094,
},
["Taran Zhu Kill - Achievement"] = {
123095,
},
["Master Snowdrift Kill - Achievement"] = {
123096,
},
["Item - Mage T14 2P Bonus"] = {
123097,
},
["Item - Mage T14 4P Bonus"] = {
123101,
},
["Item - Paladin T14 Holy 2P Bonus"] = {
123102,
},
["Item - Paladin T14 Holy 4P Bonus"] = {
123103,
},
["Item - Paladin T14 Protection 2P Bonus"] = {
123104,
},
["Item - Paladin T14 Protection 4P Bonus"] = {
123107,
},
["Item - Paladin T14 Retribution 2P Bonus"] = {
123108,
},
["Item - Paladin T14 Retribution 4P Bonus"] = {
123110,
},
["Item - Priest T14 Healer 2P Bonus"] = {
123111,
},
["Item - Priest T14 Healer 4P Bonus"] = {
123113,
},
["Item - Priest T14 Shadow 2P Bonus"] = {
123114,
},
["Item - Priest T14 Shadow 4P Bonus"] = {
123115,
},
["Item - Rogue T14 2P Bonus"] = {
123116,
},
["Sha Corruption Cosmetic"] = {
123117,
},
["Item - Rogue T14 4P Bonus"] = {
123122,
},
["Item - Shaman T14 Elemental 2P Bonus"] = {
123123,
},
["Item - Shaman T14 Elemental 4P Bonus"] = {
123124,
},
["Cosmetic Sha Corruption"] = {
123125,
},
["CK TEST STATE FX"] = {
123131,
},
["Item - Shaman T14 Enhancement 2P Bonus"] = {
123132,
},
["Item - Shaman T14 Enhancement 4P Bonus"] = {
123133,
},
["Item - Shaman T14 Restoration 2P Bonus"] = {
123134,
},
["Item - Shaman T14 Restoration 4P Bonus"] = {
123135,
},
["Item - Warlock T14 2P Bonus"] = {
123136,
},
["Vol de bière"] = {
123137,
},
["Item - Warlock T14 4P Bonus"] = {
123141,
},
["Item - Warrior T14 DPS 2P Bonus"] = {
123142,
},
["Invocation de tonneau volé"] = {
123143,
},
["Item - Warrior T14 DPS 4P Bonus"] = {
123144,
},
["Brasseffroi"] = {
123145,
},
["Item - Warrior T14 Protection 2P Bonus"] = {
123146,
},
["Item - Warrior T14 Protection 4P Bonus"] = {
123147,
},
["Création de Brasseffroi"] = {
123148,
},
["Item - Monk T14 Windwalker 2P Bonus"] = {
123149,
},
["Item - Monk T14 Windwalker 4P Bonus"] = {
123150,
},
["Verser de la Brasseffroi"] = {
123151,
},
["Item - Monk T14 Mistweaver 2P Bonus"] = {
123152,
},
["Item - Monk T14 Mistweaver 4P Bonus"] = {
123153,
},
["Fists of Fury Visual Target"] = {
123154,
},
["Antidouleur"] = {
123155,
123211,
123688,
127703,
127704,
128202,
1250763,
1250823,
},
["Item - Monk T14 Brewmaster 2P Bonus"] = {
123157,
},
["Item - Monk T14 Brewmaster 4P Bonus"] = {
123159,
},
["Grue de monte cramoisie"] = {
123160,
},
["Cosmetic - Sit Chair Med (Lower/Upper Body - High/Low Priority) (Anim Kit)"] = {
123161,
},
["Kill Credit - Widow Greenpaw"] = {
123163,
},
["Semer la poudre spirituelle"] = {
123164,
},
["Invocation de Lya"] = {
123172,
123186,
},
["Pas de vent"] = {
123173,
123175,
123180,
123459,
123460,
123462,
},
["Kill Credit - Pandriarch Windfur"] = {
123174,
},
["Kill Credit - Pandriarch Bramblestaff"] = {
123176,
},
["Kill Credit - Pandriarch Goldendraft"] = {
123178,
},
["Yack de Kafa"] = {
123182,
},
["Protection de Frappe audacieuse"] = {
123183,
},
["Champ de dissonance"] = {
123184,
123255,
123596,
123627,
124856,
124945,
128353,
},
["Sun Breath Trigger"] = {
123185,
},
["Invocation d'Olon"] = {
123187,
},
["Invocation de Vu"] = {
123188,
},
["Kill Credit 01"] = {
123190,
},
["Kill Credit 02"] = {
123191,
},
["Brewmaster 03 Stage 1 Complete"] = {
123195,
},
["Brewmaster Bo Escorted"] = {
123196,
123201,
},
["Lancer de baril explosif"] = {
123199,
},
["Preserved in Amber: Summon Bunny"] = {
123200,
},
["Transform: Kil'ruk the Wind-Reaver"] = {
123202,
},
["Invocation de saurok dominé"] = {
123203,
},
["Domination shao-tien"] = {
123205,
125156,
},
["Mogu'shan Palace - Loot Jade Quilen"] = {
123206,
},
["Mogu'shan Palace - Achievement - Jade Quilen Looted"] = {
123207,
},
["Mogu'shan Palace - Achievement - Jade Quilen Summon"] = {
123208,
},
["Aura d’arbitre"] = {
123209,
},
["Worldstate Update"] = {
123210,
},
["Clampant du rivage"] = {
123212,
},
["Corbeau gilnéen"] = {
123214,
},
["Mantid Barrel Active"] = {
123215,
},
["Hymne de combat"] = {
123216,
123219,
123223,
298717,
},
["Mantid Barrel Inactive"] = {
123218,
},
["Iyyokuk's Mind Control Beam"] = {
123220,
},
["Invocation d’un quilen de jade pour butin"] = {
123224,
},
["Fourche de ruine"] = {
123226,
},
["Mantid Stasis Beam"] = {
123228,
},
["Sha Can Awe: Anduin Guardian Controller"] = {
123230,
},
["Grummle Booth A"] = {
123236,
},
["Grummle Booth B"] = {
123240,
},
["Cho's Teapot MASTER"] = {
123246,
},
["Summon Dominated Saurok Boss"] = {
123247,
},
["Proie"] = {
123251,
123253,
1235030,
1235035,
1237918,
1256727,
1293476,
1296161,
},
["Dread Shadows Cancel"] = {
123252,
},
["Invocation de papa rikkitun"] = {
123256,
},
["Forked Blade Visual"] = {
123261,
},
["Invocation de lame fourchue"] = {
123264,
},
["Snow Mound State Visual"] = {
123269,
},
["Incantation des Rikkitun"] = {
123270,
},
["Rayon de rituel mogu"] = {
123271,
},
["Golden Mogu Statue Opened Aura"] = {
123276,
},
["Détruire une statue dorée"] = {
123277,
123283,
123284,
123285,
},
["Golden Mogu Statue Closed Aura"] = {
123281,
},
["Summon Chao for Ring Transition"] = {
123282,
},
["Summon Chao for Fight"] = {
123286,
},
["Golden Mogu Statue Destroyed Aura"] = {
123291,
},
["Cancel Chao Fight Aura"] = {
123294,
},
["Summon Saurok Attacker"] = {
123295,
},
["Summon Mogu Caster Attacker"] = {
123296,
},
["Summon Mogu Melee Attacker"] = {
123297,
},
["Forcecast Summon Saurok Attacker"] = {
123298,
},
["Forcecast Summon Mogu Melee Attacker"] = {
123299,
},
["Forcecast Summon Mogu Caster Attacker"] = {
123300,
},
["Brûler une bannière shao-tien"] = {
123301,
},
["Sortir la mascotte de sa cage"] = {
123302,
},
["Tailler un arbre"] = {
123303,
123304,
},
["Arbre taillé"] = {
123305,
},
["Invocation d'un véhicule"] = {
123306,
},
["Arbre terminé"] = {
123307,
},
["See Shapeless Tree"] = {
123308,
},
["See Shaped Tree"] = {
123310,
},
["Stay A While Scene"] = {
123312,
},
["Player Farm - Criteria Debug - All Parched Green Cabbage"] = {
123313,
},
["Force Player to Summon Scene"] = {
123314,
},
["Invocation de chasseresse"] = {
123315,
},
["Player Farm Quest Invisibility 27"] = {
123316,
},
["Ciel nocturne"] = {
123318,
},
["Ping Cho: Start"] = {
123319,
},
["Ping Cho: Tree Start"] = {
123320,
},
["Ping Cho: Tree Finish"] = {
123321,
},
["Ping Cho: Paint Start"] = {
123322,
},
["Ping Cho: Paint Finish Anduin"] = {
123323,
},
["Ping Cho: Paint Finish Sexy"] = {
123324,
},
["Ping Cho: Paint Finish Abstract"] = {
123325,
},
["Ping Cho: Paint Finish Heroic"] = {
123326,
},
["Ping Cho: Bird Start"] = {
123327,
},
["Ping Cho: Bird Finish"] = {
123328,
},
["Ping Cho: UNUSED"] = {
123329,
},
["Summon Personal Cho"] = {
123331,
132354,
},
["Player Farm - Summon Parched Juicycrunch Carrot"] = {
123335,
},
["Player Farm - Summon Infested Juicycrunch Carrot"] = {
123336,
},
["Ambush Quest Credit"] = {
123337,
},
["Player Farm - Summon Wiggling Juicycrunch Carrot"] = {
123338,
},
["Player Farm - Summon Alluring Juicycrunch Carrot"] = {
123339,
},
["Player Farm - Summon Smothered Juicycrunch Carrot"] = {
123340,
},
["Player Farm - Summon Wild Juicycrunch Carrot"] = {
123341,
},
["Summon Lao-Chin for Ring Transition"] = {
123342,
},
["Peinture"] = {
123343,
123346,
123925,
123926,
123927,
431586,
431616,
444022,
445631,
445779,
1231753,
1239195,
1257125,
1272819,
},
["Runty Visual: Carrot"] = {
123345,
},
["Player Farm - Summon Runty Juicycrunch Carrot"] = {
123347,
},
["Picture Being Painted 01"] = {
123348,
},
["Player Farm - Summon Tangled Juicycrunch Carrot"] = {
123349,
},
["Player Farm - Summon Growing Juicycrunch Carrot"] = {
123350,
},
["Summon Lao-Chin for Fight"] = {
123351,
},
["Picture Being Painted 02"] = {
123352,
},
["Récolte d’une carotte croquejuteuse"] = {
123353,
},
["Player Farm - Summon Ripe Juicycrunch Carrot"] = {
123354,
},
["Récolte d’un chou vert charnu"] = {
123355,
},
["Récolte d’une carotte croquejuteuse charnue"] = {
123356,
},
["Player Farm - Summon Plump Juicycrunch Carrot"] = {
123357,
},
["Player Farm - Summon Bursting Green Cabbage"] = {
123358,
},
["Cancel Aura"] = {
123359,
150192,
150205,
155019,
155020,
155945,
156696,
156872,
156898,
157407,
157434,
157531,
161264,
161286,
161717,
161747,
161757,
166004,
166252,
166390,
180742,
181034,
181108,
184081,
188015,
198610,
200453,
200785,
201235,
201987,
202002,
203992,
205705,
208208,
210806,
213384,
215022,
229444,
250971,
255520,
255964,
265627,
266503,
269923,
272579,
272922,
273311,
275474,
280397,
280399,
280558,
280603,
281453,
285941,
293061,
296353,
298547,
299798,
300040,
307942,
309487,
309489,
314097,
318283,
319907,
320043,
327680,
329901,
330337,
330993,
332844,
334055,
337950,
338188,
340487,
344212,
344364,
344365,
344515,
344623,
345051,
345587,
345746,
348942,
352333,
352910,
353042,
354110,
355163,
355800,
373841,
373844,
382300,
},
["Player Farm - Summon Bursting Juicycrunch Carrot"] = {
123360,
},
["Planter des carottes croquejuteuses"] = {
123361,
},
["Semer des graines de carotte croquejuteuse"] = {
123362,
},
["Activate General Lien Aura"] = {
123363,
},
["Remove General's Aura"] = {
123365,
},
["Runty Visual: Scallions"] = {
123370,
},
["Peinture terminée"] = {
123371,
123922,
123923,
123924,
},
["Player Farm - Summon Alluring Scallions"] = {
123372,
},
["See Painting - Anduin"] = {
123373,
},
["See Cho's Art"] = {
123374,
},
["Récolte d’échalotes"] = {
123375,
},
["Player Farm - Summon Bursting Scallions"] = {
123376,
},
["Player Farm - Summon Growing Scallions"] = {
123377,
},
["Player Farm - Summon Infested Scallions"] = {
123378,
},
["Player Farm - Summon Parched Scallions"] = {
123379,
},
["Récolte d’échalotes charnues"] = {
123380,
},
["Player Farm - Summon Plump Scallions"] = {
123381,
},
["Player Farm - Summon Ripe Scallions"] = {
123382,
},
["Player Farm - Summon Runty Scallions"] = {
123383,
},
["Player Farm - Summon Smothered Scallions"] = {
123384,
},
["Player Farm - Summon Tangled Scallions"] = {
123385,
},
["Player Farm - Summon Wiggling Scallions"] = {
123386,
},
["Player Farm - Summon Wild Scallions"] = {
123387,
},
["Planter des échalotes"] = {
123388,
},
["Semer des graines d'échalote"] = {
123389,
},
["Quest - Townlong Steppes - Bravo Summon Lao-Chin"] = {
123396,
},
["Quest - Townlong Steppes - Bravo Summon Chao the Voice"] = {
123397,
},
["Quest - Townlong Steppes - Bravo Summon Protector Yi"] = {
123398,
},
["Floraison de feu tournoyante"] = {
123407,
202077,
},
["Armure démantelée"] = {
123417,
},
["Launch Capper Quest"] = {
123418,
128958,
},
["Démanteler armure"] = {
123419,
},
["Frappes vitales"] = {
123421,
},
["Hémorragie artérielle"] = {
123422,
},
["Ride Vehicle (Front Right Leg)"] = {
123430,
},
["Ride Vehicle (Front Left Leg)"] = {
123431,
},
["Ride Vehicle (Back Left Leg)"] = {
123432,
},
["Ride Vehicle (Back Right Leg)"] = {
123433,
},
["Coupe-gorge"] = {
123434,
345321,
},
["Vilaine entaille"] = {
123437,
},
["Fuyez !"] = {
123441,
123461,
123467,
161714,
169789,
301902,
},
["Runty Visual: Mogu Pumpkin"] = {
123442,
},
["Re-Animate Visual"] = {
123443,
},
["Player Farm - Summon Alluring Mogu Pumpkin"] = {
123444,
},
["Récolte d’une citrouille mogu"] = {
123445,
},
["Player Farm - Summon Bursting Mogu Pumpkin"] = {
123446,
},
["Re-Animate Channel Visual 1"] = {
123447,
},
["Player Farm - Summon Growing Mogu Pumpkin"] = {
123448,
},
["Player Farm - Summon Infested Mogu Pumpkin"] = {
123449,
},
["Player Farm - Summon Parched Mogu Pumpkin"] = {
123450,
},
["Récolte d’une citrouille mogu charnue"] = {
123451,
},
["Player Farm - Summon Plump Mogu Pumpkin"] = {
123452,
},
["Player Farm - Summon Ripe Mogu Pumpkin"] = {
123453,
},
["Player Farm - Summon Runty Mogu Pumpkin"] = {
123454,
},
["Player Farm - Summon Smothered Mogu Pumpkin"] = {
123455,
},
["Test"] = {
123456,
134816,
142210,
149025,
155568,
161360,
163570,
182000,
185404,
186282,
186284,
187976,
194066,
199479,
199480,
199482,
200030,
202362,
210215,
220836,
222594,
226756,
227504,
235657,
235830,
236758,
241920,
243439,
249913,
250927,
255919,
258652,
263427,
264927,
269299,
275510,
276648,
277254,
288816,
293513,
295015,
295219,
297248,
297250,
297251,
300587,
303089,
303094,
303927,
306308,
307209,
307415,
308568,
309861,
311287,
316514,
321184,
324310,
344828,
361906,
361907,
361908,
388389,
388914,
395073,
395384,
400000,
404579,
413223,
416075,
416106,
425698,
427286,
427825,
429238,
430146,
434267,
436653,
436685,
437545,
438951,
452025,
453352,
453789,
453795,
453805,
453806,
456678,
462293,
469729,
1213284,
1225971,
1226643,
1232551,
1233431,
1241798,
1256372,
1260213,
1272354,
1274960,
1290539,
1305954,
},
["Player Farm - Summon Wiggling Mogu Pumpkin"] = {
123457,
},
["Player Farm - Summon Wild Mogu Pumpkin"] = {
123458,
},
["Invocation de Cho"] = {
123464,
123630,
123932,
460936,
465799,
466137,
469064,
473781,
474134,
1215620,
},
["Briser l’ambre"] = {
123469,
},
["Assaut accablant"] = {
123474,
252331,
},
["Player Farm - Summon Tangled Mogu Pumpkin"] = {
123478,
},
["Invocation de Korven le Premier"] = {
123479,
123677,
},
["Récolte d'esprits"] = {
123480,
123559,
},
["Invocation de lames mantides"] = {
123482,
},
["Mantid Blades Visual"] = {
123484,
},
["Planter des citrouilles mogu"] = {
123485,
},
["Semer des graines de citrouille mogu"] = {
123486,
},
["Bâtonnet d’éclair"] = {
123489,
156498,
156501,
156505,
156507,
156509,
156733,
168391,
168466,
},
["Choc maxillaire"] = {
123490,
},
["Armure cyclonique"] = {
123491,
},
["Soins à la patte"] = {
123495,
123796,
},
["Protégé par Bouclier de foudre"] = {
123496,
},
["Vents violents"] = {
123497,
141225,
191792,
191794,
191797,
191798,
191805,
192649,
200931,
200947,
217947,
218124,
218141,
218144,
218145,
218537,
218539,
225149,
367243,
368463,
389600,
389617,
389633,
389962,
389967,
390176,
390182,
390187,
390202,
394066,
395187,
451380,
451381,
451382,
451383,
451384,
455631,
471545,
473837,
473922,
473934,
473935,
1217180,
1306116,
},
["Ambre vivant"] = {
123498,
123501,
291556,
},
["Bourrasque de vent"] = {
123499,
153719,
204147,
204475,
204477,
214812,
223114,
226872,
374378,
385098,
385106,
},
["Dévotion éternelle"] = {
123502,
1291727,
},
["Résidu d’ambre"] = {
123503,
123674,
},
["Décharge sonique"] = {
123504,
123506,
123591,
123592,
123593,
123594,
},
["Gu Cloudstrike Teleport Cosmetic"] = {
123507,
},
["Invocation de Pandaren dominé"] = {
123511,
125149,
},
["Runty Visual: Red Blossom Leek"] = {
123512,
},
["Player Farm - Summon Alluring Red Blossom Leek"] = {
123513,
},
["Trigger Controlled Pandaren Freedom"] = {
123515,
},
["Récolte d’un arbre à floraison hivernale"] = {
123516,
},
["Player Farm - Summon Bursting Red Blossom Leek"] = {
123517,
},
["Player Farm - Summon Growing Red Blossom Leek"] = {
123518,
},
["Controlled Pandaren Freedom Credit"] = {
123519,
},
["Player Farm - Summon Infested Red Blossom Leek"] = {
123520,
},
["Player Farm - Summon Parched Red Blossom Leek"] = {
123521,
},
["Récolte d’un poireau à fleur rouge charnu"] = {
123522,
},
["Player Farm - Summon Plump Red Blossom Leek"] = {
123523,
},
["Récolte d’un poireau à fleur rouge"] = {
123524,
},
["Player Farm - Summon Ripe Red Blossom Leek"] = {
123525,
},
["Player Farm - Summon Runty Red Blossom Leek"] = {
123526,
},
["Player Farm - Summon Smothered Red Blossom Leek"] = {
123527,
},
["Player Farm - Summon Tangled Red Blossom Leek"] = {
123528,
},
["Player Farm - Summon Wiggling Red Blossom Leek"] = {
123529,
},
["Harmonisation avec Kypari Vor"] = {
123531,
},
["Player Farm - Summon Wild Red Blossom Leek"] = {
123532,
},
["Planter des poireaux à fleurs rouges"] = {
123535,
},
["Semer des graines de poireau à fleur rouge"] = {
123537,
},
["Nourrir la bête"] = {
123539,
128185,
338565,
338568,
338647,
338669,
342218,
342233,
342234,
342235,
342238,
342274,
},
["Runty Visual: Pink Turnip"] = {
123541,
},
["QA Test -100% Focus Regen"] = {
123543,
},
["Monolith 02 Master"] = {
123544,
},
["Monolith 02 Kill Credit"] = {
123546,
},
["Spirit Spiral Visual"] = {
123547,
},
["Récolte d’un navet rose"] = {
123548,
},
["Récolte d’un navet rose charnu"] = {
123549,
},
["Player Farm - Summon Alluring Pink Turnip"] = {
123550,
},
["Player Farm - Summon Bursting Pink Turnip"] = {
123551,
},
["Player Farm - Summon Growing Pink Turnip"] = {
123552,
},
["Player Farm - Summon Infested Pink Turnip"] = {
123553,
},
["Player Farm - Summon Parched Pink Turnip"] = {
123554,
},
["Player Farm - Summon Plump Pink Turnip"] = {
123555,
},
["Player Farm - Summon Ripe Pink Turnip"] = {
123556,
},
["Player Farm - Summon Runty Pink Turnip"] = {
123557,
},
["Player Farm - Summon Smothered Pink Turnip"] = {
123558,
},
["Player Farm - Summon Tangled Pink Turnip"] = {
123560,
},
["Player Farm - Summon Wiggling Pink Turnip"] = {
123561,
},
["Player Farm - Summon Wild Pink Turnip"] = {
123562,
},
["Floating Vortex Effect"] = {
123563,
},
["Mutation d’ambre"] = {
123564,
128035,
128043,
},
["Planter des navets roses"] = {
123565,
},
["Semer des graines de navet rose"] = {
123566,
},
["Semer des graines de navet blanc"] = {
123567,
},
["Planter des navets blancs"] = {
123568,
},
["Runty Visual: White Turnip"] = {
123569,
},
["Récolte d’un navet blanc"] = {
123570,
},
["Récolte d’un navet blanc charnu"] = {
123571,
},
["Player Farm - Summon Alluring White Turnip"] = {
123572,
},
["Player Farm - Summon Bursting White Turnip"] = {
123573,
},
["Player Farm - Summon Growing White Turnip"] = {
123574,
},
["Player Farm - Summon Infested White Turnip"] = {
123575,
},
["Player Farm - Summon Parched White Turnip"] = {
123576,
},
["Player Farm - Summon Plump White Turnip"] = {
123577,
},
["Player Farm - Summon Ripe White Turnip"] = {
123578,
},
["Player Farm - Summon Runty White Turnip"] = {
123579,
},
["Player Farm - Summon Smothered White Turnip"] = {
123580,
},
["Player Farm - Summon Tangled White Turnip"] = {
123581,
},
["Player Farm - Summon Wiggling White Turnip"] = {
123582,
},
["Player Farm - Summon Wild White Turnip"] = {
123583,
},
["Summon Blue Puzzle Rune"] = {
123587,
},
["Monolith 01 Master"] = {
123589,
},
["Monolith 03 Master"] = {
123590,
},
["Summon Red Puzzle Rune"] = {
123595,
},
["Tempête déchaînée"] = {
123597,
123598,
123599,
123600,
123616,
123639,
123640,
123643,
123644,
123645,
123805,
123814,
123815,
123820,
124023,
124024,
124025,
124033,
124305,
124324,
124783,
124785,
130908,
190782,
190783,
201119,
215293,
215296,
215314,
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
385490,
386916,
405290,
471382,
471394,
1218088,
1252373,
1252413,
1262713,
1262761,
1262830,
},
["Summon Fung's Kite (Red)"] = {
123601,
},
["Saut de saurok"] = {
123603,
},
["Monolith 02 Stun"] = {
123606,
},
["Retour à Micolline"] = {
123608,
147511,
},
["Reconstitution"] = {
123609,
172116,
172126,
221230,
260384,
1260918,
1260919,
},
["Summon Fung's Kite (Blue)"] = {
123611,
},
["Cancel Blue Rune Stack"] = {
123612,
},
["Verrou runique"] = {
123613,
349813,
435211,
435255,
},
["Summon Fung's Kite (Yellow)"] = {
123614,
},
["Cosmetic - Earth Channel Unburrying (Omni w/World effects)"] = {
123615,
287100,
},
["Summon Fung's Kite (Green)"] = {
123617,
},
["Résonance"] = {
123618,
125059,
175845,
175850,
182840,
185330,
205028,
223614,
223615,
223616,
223652,
223653,
237144,
237145,
237146,
237147,
237148,
237149,
270685,
275417,
312727,
332851,
332852,
333335,
333336,
342506,
342511,
342514,
343574,
343575,
344407,
351340,
368027,
395510,
395512,
466128,
1217275,
1217460,
1218238,
1249582,
},
["Derniers instants"] = {
123619,
368410,
},
["Reflet nébuleux"] = {
123620,
},
["Ruée zélée"] = {
123622,
123626,
123638,
},
["Ping Cho - Monolith 02"] = {
123623,
},
["Impact nébuleux"] = {
123625,
},
["Purifying Brew Cosmetic"] = {
123631,
},
["Super Purifying Brew Cosmetic"] = {
123634,
},
["Super frappe du voile noir"] = {
123635,
},
["Shuffle Cosmetic"] = {
123636,
},
["Super Guard Cosmetic"] = {
123637,
},
["Despawn Korven"] = {
123641,
},
["Elusive Brew Cosmetic"] = {
123642,
},
["Dampen Harm Cosmetic"] = {
123653,
},
["Coup traumatique"] = {
123655,
},
["Dizzying Haze Cosmetic"] = {
123656,
},
["Breath of Fire Cosmetic"] = {
123657,
},
["Ox Statue Shield Cosmetic"] = {
123658,
},
["Keg Smash Cosmetic"] = {
123662,
},
["Summon Thunder Cleft Conversation Bunny 1"] = {
123666,
},
["Summon Thunder Cleft Conversation Bunny 2"] = {
123672,
},
["Invisibility Detection 11"] = {
123675,
},
["Invisibility Detection 29"] = {
123678,
},
["Create Ancient Mogu Artifact Item"] = {
123681,
},
["Open Anim, Freeze on Final Frame"] = {
123683,
},
["Demon Creator Update Auras and Phases"] = {
123684,
},
["Bâton de la famille"] = {
123691,
},
["Parasite de peste"] = {
123693,
123694,
},
["Lancer de chariot de guerre"] = {
123700,
},
["Nettoyage de goudron caustique"] = {
123701,
},
["Impulsion sonique"] = {
123703,
123704,
124673,
143226,
143227,
143228,
143229,
143230,
143231,
143232,
143233,
143234,
143236,
143237,
143238,
143240,
220150,
220152,
220154,
220155,
220157,
293986,
300628,
},
["Brouillard effrayant"] = {
123705,
123712,
123797,
},
["Yeux de l’impératrice"] = {
123707,
},
["Désaturer"] = {
123708,
124663,
125650,
129290,
129291,
129292,
164429,
326120,
},
["Souffle de Mazu"] = {
123709,
123710,
},
["Serviteur de l’impératrice"] = {
123713,
123723,
},
["Lumière du jour"] = {
123716,
123717,
123816,
131988,
137401,
137403,
137432,
137493,
137494,
138801,
138803,
138804,
138822,
138823,
},
["Summon Sonic Rings - Three Spokes"] = {
123719,
},
["Invocation de Daggle Marchebombe"] = {
123724,
},
["Allumer"] = {
123729,
243470,
255343,
1218313,
1226758,
1226761,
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
},
["Script Cast Family Tree Spell"] = {
123732,
},
["Summon Whispercloud's Balloon -> Vehicle"] = {
123734,
},
["Hurlement d’effroi"] = {
123735,
466063,
},
["Vagues de hurlements d’effroi"] = {
123743,
},
["Frapper le gong du temple du Tigre"] = {
123744,
},
["See Orcs"] = {
123749,
},
["See Undead"] = {
123751,
},
["See Tauren"] = {
123752,
},
["See Troll"] = {
123753,
},
["See Blood Elf"] = {
123754,
},
["See Goblin"] = {
123755,
},
["See Pandaren"] = {
123756,
},
["Summon Whispercloud's Balloon -> Vehicle (Short Ride Down)"] = {
123758,
},
["Script See Invis - Race Specific"] = {
123759,
},
["+1 charge de Thé de mana"] = {
123760,
},
["Summon Whispercloud's Balloon -> Vehicle (Short Ride Up)"] = {
123769,
},
["Planter une graine dorée"] = {
123771,
},
["Planter une graine de l'harmonie"] = {
123772,
},
["Planter une graine de serpencine"] = {
123773,
},
["Planter une graine énigmatique"] = {
123774,
},
["Planter une graine de bulbemage"] = {
123775,
},
["Planter une graine de soja"] = {
123776,
},
["Planter une graine inquiétante"] = {
123777,
},
["Navet navrant"] = {
123778,
},
["Glyphe de traînée ardente"] = {
123779,
123781,
},
["Traînée ardente"] = {
123780,
197521,
231911,
231912,
376754,
376756,
388728,
388759,
},
["Planter un arbre à floraison automnale"] = {
123782,
},
["Tonneaux sur un bateau"] = {
123783,
},
["Criquet rouge"] = {
123784,
},
["Break Amber: Summon Amber"] = {
123785,
124105,
},
["Briser l'ambre"] = {
123786,
124106,
},
["Cri de terreur"] = {
123788,
123792,
},
["Entrer dans l'arène"] = {
123789,
165271,
},
["Chant de l’impératrice"] = {
123790,
123791,
123793,
127551,
130133,
132236,
218263,
314304,
314305,
314306,
},
["Trigger Lightning Trap"] = {
123800,
},
["Le dériveur des sources"] = {
123806,
125019,
},
["Phéromones de zèle"] = {
123811,
123812,
123833,
124018,
},
["Énergie du sha"] = {
123819,
125296,
125464,
145809,
145810,
437544,
},
["Statue Frozen Kneel"] = {
123821,
},
["Statue Frozen Ready2H"] = {
123822,
},
["Statue Frozen Ready2HL"] = {
123823,
},
["Statue Frozen ReadyBow"] = {
123824,
},
["Statue Frozen Sheath"] = {
123825,
},
["Statue Frozen Special 2H, Ver 1"] = {
123826,
},
["Statue Frozen Special 2H, Ver 2"] = {
123827,
},
["FX Test - Missile - Target"] = {
123828,
},
["Damaged Threat Copy"] = {
123834,
123835,
},
["Vizier Death Line State"] = {
123837,
},
["Infusion du petit"] = {
123838,
},
["Cœur de la peur"] = {
123840,
123845,
123846,
125638,
125639,
130680,
},
["Vizier Death Line 1"] = {
123841,
},
["Distorsion du petit"] = {
123842,
},
["Vizier Death Line 2"] = {
123843,
},
["Vizier Death Line 3"] = {
123844,
},
["Charge éventreuse"] = {
123849,
123985,
123988,
344922,
344950,
344951,
446533,
446535,
446537,
1302645,
1302649,
1302658,
},
["Invocation de dévoreur Selécaille"] = {
123850,
},
["Charge écrasante"] = {
123851,
158997,
158998,
159015,
159025,
159027,
160244,
160245,
160246,
163236,
167510,
175920,
175924,
262493,
262500,
262506,
299212,
302221,
302223,
302232,
302236,
436271,
447128,
447130,
447148,
447172,
447177,
465006,
465011,
},
["Éventré"] = {
123852,
124015,
136445,
136761,
},
["Immolate Visual Silent"] = {
123853,
},
["Cosmetic - On Fire - Silent"] = {
123855,
},
["Cosmetic - Flame Patch - Small"] = {
123859,
},
["Smoke From Fire Fast - Small"] = {
123860,
},
["Recherche de palourde"] = {
123864,
},
["Saut de petit"] = {
123872,
},
["Brûler les cocons de cendrétoiles"] = {
123873,
123878,
123879,
123881,
},
["Farm Magic Dust Poof"] = {
123880,
},
["Scorpion d’ambre"] = {
123886,
},
["Goat Twitch Trigger"] = {
123887,
},
["Vérification d’aura de Brume restauratrice de Bo"] = {
123888,
},
["Épingle de vérification d’aura de Brume restauratrice de Bo"] = {
123889,
},
["Planter un arbre à floraison printanière"] = {
123890,
},
["Planter un arbre à floraison hivernale"] = {
123891,
},
["Planter un arbrisseau à floraison automnale"] = {
123892,
},
["Planter une graine à floraison printanière"] = {
123893,
},
["Planter un arbrisseau à floraison printanière"] = {
123894,
130170,
},
["Planter une graine de manticite"] = {
123895,
},
["Summon Shomi (Balloon Ride)"] = {
123896,
},
["Summon Shomi (Force Cast)"] = {
123897,
},
["Trigger Shomi Ruins Response"] = {
123899,
},
["Invocation de Xuen, le Tigre blanc"] = {
123904,
331643,
358518,
},
["Sprite Sit"] = {
123906,
},
["Statue Frozen SitGround"] = {
123907,
},
["Face Snake"] = {
123909,
},
["Mise à jour de haut fait"] = {
123910,
123912,
},
["Serpent piégé mange-gueule"] = {
123913,
},
["Rage de tréant"] = {
123914,
},
["On se détend"] = {
123915,
},
["Graine du doute"] = {
123916,
123944,
126149,
322892,
324001,
335907,
},
["Piège à émanations paresseuses"] = {
123917,
},
["See Painting - Sexy"] = {
123919,
},
["See Painting - Abstract"] = {
123920,
},
["See Painting - Hero"] = {
123921,
},
["Tournoiement de pierre"] = {
123928,
123929,
},
["Sale caractère"] = {
123933,
},
["Barrel Explosion Periodic Trigger"] = {
123935,
},
["Retour de banane"] = {
123942,
},
["Blasting Barrel (Kick Me Visual)"] = {
123943,
},
["Nourrir les oiseaux"] = {
123945,
229353,
},
["Birds Finished"] = {
123946,
},
["Desaturate 100%"] = {
123948,
},
["Distribution de graines"] = {
123949,
},
["Réduire le globe d'eau"] = {
123950,
},
["Spawn Water Globe"] = {
123953,
},
["Auto-peur pour toujours"] = {
123954,
},
["Ligne de flammes"] = {
123959,
123960,
288288,
288291,
},
["Cosmetic - Kneel and Use"] = {
123964,
230497,
281448,
},
["Piste embrasée"] = {
123968,
123969,
123970,
123971,
123972,
123973,
123975,
123976,
123977,
},
["Échelle : 95-120%"] = {
123978,
127595,
127596,
},
["Perdition"] = {
123981,
199158,
1248726,
1328164,
1328184,
1328197,
1328199,
1328202,
1328204,
1328250,
},
["Choix de faction hozen"] = {
123984,
124141,
},
["AI Cast Hozen Faction"] = {
123989,
},
["Garalon Cosmetic Intro"] = {
123991,
},
["Serpent-nuage azur"] = {
123992,
},
["Serpent-nuage doré"] = {
123993,
},
["Éclair du Tigre crépitant"] = {
123996,
125930,
125932,
},
["Tranchant sauvage"] = {
123997,
123998,
369563,
395753,
},
["Crackling Tiger Lightning Driver"] = {
123999,
},
["Minuscule poisson rouge"] = {
124000,
},
["Tueur de hozen"] = {
124001,
124013,
},
["Affolement"] = {
124004,
1243765,
1243948,
1287366,
},
["Pied assuré"] = {
124005,
},
["Test - Holy Avenger Cosmetic"] = {
124006,
},
["Bond du tigre"] = {
124007,
163162,
},
["Ping Mogu Statue Mount Bunny"] = {
124008,
},
["Mogu Statue Falling Dust Explosion"] = {
124016,
136700,
},
["Rage de sang"] = {
124019,
134959,
134963,
134974,
135548,
142879,
142890,
151548,
172623,
175743,
182860,
253254,
257797,
259275,
259284,
329038,
371727,
465211,
},
["Mogu Statue Falling Start"] = {
124020,
136699,
},
["Mogu Statue Dummy Ping"] = {
124021,
},
["Storm Unleashed Ride Me"] = {
124026,
124027,
124258,
},
["Trait enflammé"] = {
124028,
124030,
124139,
124140,
124793,
150997,
150999,
151000,
},
["Soupe de pincétau"] = {
124029,
},
["Beignets de Krasarang"] = {
124032,
},
["+8 à la compétence de pêche"] = {
124034,
},
["Rafting Visual, Fishing Barrel"] = {
124035,
},
["Radeau de pêche des Hameçonneurs"] = {
124036,
},
["Quest - Kun-Lai - Move Player Back to Start Point (halfway)"] = {
124037,
},
["Agiter l’eau du bassin"] = {
124039,
},
["Create Fire Trap Area Trigger"] = {
124042,
},
["Create Lightning Trap Area Trigger"] = {
124043,
},
["Create Cloud Trap Area Trigger"] = {
124045,
},
["Create Arrow Trap Area Trigger"] = {
124046,
},
["Thé au ginseng"] = {
124052,
},
["Mixture de la sorcière de jade"] = {
124053,
},
["Déjeuner du brasseur fou"] = {
124054,
},
["Pheromone Cant Be Hit Aura"] = {
124056,
},
["Quest - Start Post-Barrel Yaungol Boss Scene"] = {
124057,
},
["Quest - Start Scene Event on Objective Completion"] = {
124059,
},
["Quest - End Post-Barrel Boss Cutscene"] = {
124063,
},
["Cosmetic - Reading Pandaren Book"] = {
124064,
},
["Catapult Channel"] = {
124067,
},
["Fidèle défenseur"] = {
124071,
395182,
},
["Tourbillon de vent"] = {
124072,
171180,
171183,
259343,
259344,
263775,
269901,
271147,
272456,
278667,
278668,
377383,
},
["Update Zone Auras and Phase Shift on Tap List"] = {
124074,
},
["DEBUG - Evaluate Condition"] = {
124076,
125338,
},
["Cosmetic - Camera State Visual"] = {
124078,
},
["Dawn's Blossom Conversation Starter 1"] = {
124079,
},
["Impulsion zen"] = {
124081,
198487,
388609,
388668,
405426,
405430,
405441,
446326,
446334,
},
["Dawn's Blossom Conversation Starter 2"] = {
124082,
},
["Catapult Precast"] = {
124083,
},
["Invocation de Zéphyr"] = {
124085,
},
["Summon Curious Cub 1"] = {
124088,
},
["Renfort d'armure sha"] = {
124091,
124628,
},
["Résine collante"] = {
124092,
124095,
124097,
124310,
124695,
124706,
124748,
127875,
129150,
130136,
},
["Cosmetic - Pandaren Drink PA Gourd"] = {
124093,
},
["Petits intéressés"] = {
124094,
},
["Quest - Summon Ban's Balloon"] = {
124096,
},
["Test Project"] = {
124102,
},
["Zandalari Behemoth Kill Credit"] = {
124103,
},
["Ping Nazgrim"] = {
124109,
131591,
132358,
132405,
132619,
},
["Ping Nazgrim 02"] = {
124110,
},
["Quest - Kun-Lai Summit - Cancel Baloon Ride"] = {
124111,
},
["See Quest Invisibility 16"] = {
124113,
},
["Lorewalker Cho Tracking Quest Flagged"] = {
124114,
},
["Armure de jambe raffermie"] = {
124116,
124125,
},
["Sha Can Awe: Despawn Anduin Guardian"] = {
124117,
},
["Armure de jambe touchée par les sha"] = {
124118,
124124,
},
["Armure de jambe de brutalité"] = {
124119,
124126,
},
["Montrer l'arme du forgeron"] = {
124120,
},
["Epuisement de l'orbe"] = {
124121,
},
["Quest - Kun-Lai Summit - Despawn Balloon"] = {
124122,
},
["Quest - Teleport Player to Vehicle Dest"] = {
124123,
},
["Summon Curious Cub 2"] = {
124130,
},
["Summon Curious Cub 3"] = {
124131,
},
["Summon Curious Cub 4"] = {
124132,
},
["Summon Curious Cub 5"] = {
124133,
},
["Backpack State"] = {
124143,
},
["Test Summon Current Area"] = {
124144,
},
["Emote Shout (No Sheathe)"] = {
124145,
},
["Cosmetic - Snowshoe on Foot"] = {
124148,
},
["Recette de cuisine"] = {
124149,
},
["Virmelin farouche"] = {
124152,
130800,
},
["Heurt du visage"] = {
124156,
},
["Invocation de Tenwu"] = {
124157,
},
["Voile de voleur"] = {
124165,
},
["Voile d'assassin"] = {
124166,
},
["Camouflage des Wu Kao"] = {
124167,
},
["Exhausted Villagers Action Trigger"] = {
124168,
},
["Choisir Tenwu"] = {
124169,
},
["Choisir Taoshi"] = {
124170,
},
["Choisir Nurong"] = {
124171,
},
["Volonté de l’impératrice"] = {
124172,
124173,
},
["Brûler une tente shao-tien"] = {
124174,
},
["Spearthrower Cosmetic"] = {
124177,
},
["Déverrouillage de la cage shao-tien"] = {
124178,
},
["Trigger Shomi Ruins Response 01"] = {
124179,
},
["+4 en dépeçage"] = {
124181,
},
["Rafale déchaînée"] = {
124182,
124183,
124186,
124187,
124192,
368406,
368408,
},
["Summon Golden Lotus Captive, 2HL"] = {
124189,
},
["Invocation de marchandises"] = {
124191,
279143,
},
["Summon Golden Lotus Captive, Sword/Shield"] = {
124193,
},
["Summon Golden Lotus Captive, Healer"] = {
124194,
},
["Summon Golden Lotus Captive, Archer"] = {
124195,
},
["Bombe de venin"] = {
124201,
124205,
303382,
303384,
},
["Despawn Spawned Captive"] = {
124203,
},
["Chapeau de moine-singe"] = {
124204,
},
["Retour à Klaxxi'vess"] = {
124206,
128697,
128698,
},
["Cosmetic - Rope (Base -> LeftHand, Demon Creator)"] = {
124209,
},
["Gâteau de riz pétri"] = {
124223,
},
["Fromage de yack en grains"] = {
124224,
},
["Poisson séché grillé"] = {
124225,
},
["Pêches séchées"] = {
124226,
},
["Aiguilles d’or séchées"] = {
124227,
},
["Pupe de ver à soie bouillie"] = {
124228,
},
["Pain de haricot rouge"] = {
124229,
},
["Yaourt acidulé"] = {
124230,
},
["Poisson au curry vert"] = {
124231,
},
["Tarte aux pêches"] = {
124232,
},
["Aiguilles d’or blanchies"] = {
124233,
},
["Brochettes de poulet aux cacahuètes"] = {
124234,
},
["Arrachement"] = {
124236,
},
["Sauveur de Kun-Lai"] = {
124251,
},
["Invocation de Xaril l’Esprit empoisonné"] = {
124256,
},
["Invoquer les flammes"] = {
124260,
124270,
124284,
124286,
},
["Fumée de Sra'vess"] = {
124272,
},
["Report majeur"] = {
124273,
},
["Report modéré"] = {
124274,
},
["Report mineur"] = {
124275,
},
["Invocation de Toya"] = {
124276,
},
["Petite fumée de Sra'vess"] = {
124279,
},
["Garder la transformation en mémoire"] = {
124281,
},
["Boire la fiole"] = {
124282,
124298,
124299,
315780,
315782,
315783,
315784,
315785,
},
["Attaques vicieuses"] = {
124292,
124296,
},
["Rugissement de rage"] = {
124297,
128106,
},
["Poser la bombe de gaz"] = {
124301,
},
["Poing de Hui"] = {
124303,
},
["Piège de poison de He"] = {
124308,
},
["Hurlement berserk"] = {
124309,
},
["Chef de clan kargesh"] = {
124311,
},
["Sort d’apparition d’arbitre"] = {
124313,
},
["He's Poison Trap Credit"] = {
124314,
},
["Fumée de bombe de gaz"] = {
124316,
},
["Saut bondissant"] = {
124319,
124322,
124666,
384529,
384531,
384558,
454527,
},
["Collecte d’œil"] = {
124323,
},
["Téléportation vers le palais Mogu’shan"] = {
124325,
124328,
},
["Création d’un œil de rôde-marais"] = {
124329,
},
["Pandaren Fish Trap"] = {
124332,
},
["Poser les explosifs pandashan"] = {
124340,
124369,
124370,
124371,
124391,
124392,
124393,
124394,
},
["Explode Statue A"] = {
124343,
},
["Invocation d’un pot d’ambre"] = {
124344,
124364,
},
["Bout de pierre volant"] = {
124345,
124346,
124358,
124361,
},
["Flammes de fusil-dragon"] = {
124347,
},
["Flot d’ambre"] = {
124348,
},
["+4 à la compétence en minage"] = {
124349,
},
["+3 aux compétences en minage, dépeçage et herboristerie"] = {
124351,
},
["Mogu'shan Palace - Achievement - Jade Quilen - Success"] = {
124352,
},
["+4 Herboristerie"] = {
124353,
},
["Sap Extractor"] = {
124354,
},
["Minage à distance"] = {
124357,
124360,
},
["Morceau d'ambre volant"] = {
124362,
},
["Sale"] = {
124368,
385511,
386116,
464536,
},
["Explode Statue B"] = {
124372,
},
["Explode Statue C"] = {
124373,
},
["Explode Statue D"] = {
124375,
},
["Vrillevolte"] = {
124378,
124380,
},
["Invocation de l'ancien Hou"] = {
124383,
},
["Invocation de l'ancien Chi"] = {
124384,
},
["Anglers Wharf - Saurok Camp - Panda Help AOE"] = {
124385,
},
["Hozen Tiger Summon"] = {
124386,
},
["Beigne"] = {
124387,
316218,
319843,
338005,
345627,
363377,
409281,
415753,
},
["Explode Tank A"] = {
124395,
},
["Explode Tank B"] = {
124396,
},
["Explode Tank C"] = {
124397,
},
["Explode Tank D"] = {
124398,
},
["Avant de char volant"] = {
124399,
124404,
},
["Milieu de char volant"] = {
124400,
124405,
},
["Arrière de char volant"] = {
124401,
124406,
},
["Roue de char volant"] = {
124402,
124407,
},
["Serpent-nuage de jade fulminant"] = {
124408,
},
["Enemies At Our Door - Abandon Clean Up"] = {
124410,
},
["Fusée de signalisation bleue"] = {
124411,
},
["Enemies At Our Door - Abandon Clean Up (Summon)"] = {
124413,
},
["Ignore Combat Until Hit by Player or Pet"] = {
124418,
},
["Trigger Shom Whisper"] = {
124419,
},
["Combat Attack Unarmed"] = {
124421,
},
["Quest - Kun-Lai Summit - Summon Farhmands pt. 1"] = {
124422,
},
["Quest - Kun-Lai Summit - Summon Farhmands pt. 2"] = {
124423,
},
["Quest - Kun-Lai Summit - Summon Farhmands pt. 3"] = {
124424,
},
["Quest - Kun-Lai Summit - Summon Farhmands pt. 4"] = {
124426,
},
["Poussière de champibon"] = {
124427,
},
["Invocation de Xaril l'Esprit empoisonné"] = {
124435,
},
["Periodic Grookin Ping"] = {
124437,
},
["Ping Grookin"] = {
124438,
},
["Incinération gangrenée"] = {
124472,
128658,
179096,
},
["Focalisation zen"] = {
124487,
124488,
209583,
},
["Poursuite sans repos"] = {
124489,
125127,
},
["Piétiner l'œil de l'impératrice"] = {
124493,
},
["Eye of Empress Stealth"] = {
124496,
},
["Ping Target"] = {
124498,
193866,
241831,
327211,
330955,
333014,
344492,
},
["Eye of Empress Pheromone Trail"] = {
124499,
},
["Ping Paratrooper"] = {
124500,
},
["Don du buffle"] = {
124502,
124503,
124506,
124507,
178173,
213458,
213460,
213464,
213816,
214416,
214417,
214418,
214420,
219556,
},
["Hawk SitGround"] = {
124504,
},
["Apply Periodic"] = {
124509,
},
["Feu de brasero"] = {
124510,
124512,
124513,
},
["Étouffer un feu de brasero"] = {
124511,
},
["Torche !"] = {
124514,
},
["Barrage de coups de bec"] = {
124515,
},
["Raclée de bec"] = {
124516,
},
["Torpille-épine"] = {
124517,
124522,
},
["Summon Brazier Fire"] = {
124518,
},
["Pistage de phéromones"] = {
124519,
124688,
},
["Pheromone Tracking Proc Aura"] = {
124520,
},
["Tonneau !"] = {
124523,
},
["Gemme luminescente"] = {
124524,
},
["Invocation de tonneau de Tombe-Brume volé"] = {
124525,
},
["Mécanisme de défense secret"] = {
124527,
},
["Eteindre le feu de brasero"] = {
124528,
124907,
},
["Mantide de fer"] = {
124529,
},
["Captain Jack Summon Hozen"] = {
124530,
},
["Désactivation des lames"] = {
124531,
124534,
124540,
},
["Déviation des lames"] = {
124532,
127716,
},
["Destruction de hozen"] = {
124533,
},
["Red Bang: Captain Jack"] = {
124535,
},
["Generic Mod Aura Vision Detection - Quest Zone-Specific 01"] = {
124536,
},
["Activation du mécanisme"] = {
124537,
},
["Trigger Shield Throw Away"] = {
124545,
},
["Drake du Crépuscule du gladiateur cataclysmique"] = {
124550,
},
["Marque de Skeer"] = {
124555,
},
["Sommeil aviné"] = {
124557,
},
["Renforts de jambe primordiaux"] = {
124559,
124564,
124567,
},
["Renforts de jambe draconiques"] = {
124561,
124566,
124569,
},
["Renforts de jambe lourds"] = {
124563,
124565,
124568,
},
["Installation de la défense"] = {
124570,
},
["Heaume en peau brumeuse"] = {
124571,
},
["Epaulières en peau brumeuse"] = {
124572,
},
["Corselet en peau brumeuse"] = {
124573,
},
["Gants en peau brumeuse"] = {
124574,
},
["Jambières en peau brumeuse"] = {
124575,
},
["Brassards en peau brumeuse"] = {
124576,
},
["Bottes en peau brumeuse"] = {
124577,
},
["Ceinture en peau brumeuse"] = {
124578,
},
["Heaume tempécaille"] = {
124579,
},
["Epaulières tempécaille"] = {
124580,
},
["Corselet tempécaille"] = {
124581,
},
["Gants tempécaille"] = {
124582,
},
["Jambières tempécaille"] = {
124583,
},
["Brassards tempécaille"] = {
124584,
},
["Bottes tempécaille"] = {
124585,
},
["Ceinture tempécaille"] = {
124586,
},
["Heaume de belligérant en peau de wyrm"] = {
124587,
},
["Epaulières de belligérant en peau de wyrm"] = {
124588,
},
["Corselet de belligérant en peau de wyrm"] = {
124589,
},
["Gants de belligérant en peau de wyrm"] = {
124590,
},
["Jambières de belligérant en peau de wyrm"] = {
124591,
},
["Brassards de belligérant en peau de wyrm"] = {
124592,
},
["Bottes de belligérant en peau de wyrm"] = {
124593,
},
["Ceinture de belligérant en peau de wyrm"] = {
124594,
},
["Heaume de belligérant en écailles"] = {
124595,
},
["Epaulières de belligérant en écailles"] = {
124596,
},
["Corselet de belligérant en écailles"] = {
124597,
},
["Gants de belligérant en écailles"] = {
124598,
},
["Jambières de belligérant en écailles"] = {
124599,
},
["Brassards de belligérant en écailles"] = {
124600,
},
["Bottes de belligérant en écailles"] = {
124601,
},
["Ceinture de belligérant en écailles"] = {
124602,
},
["Heaume de belligérant en cuir"] = {
124603,
},
["Epaulières de belligérant en cuir"] = {
124604,
},
["Corselet de belligérant en cuir"] = {
124605,
},
["Gants de belligérant en cuir"] = {
124606,
},
["Jambières de belligérant en cuir"] = {
124607,
},
["Brassards de belligérant en cuir"] = {
124608,
},
["Bottes de belligérant en cuir"] = {
124609,
},
["Ceinture de belligérant en cuir"] = {
124610,
},
["Heaume de belligérant en écailles de dragon"] = {
124611,
},
["Epaulières de belligérant en écailles de dragon"] = {
124612,
},
["Corselet de belligérant en écailles de dragon"] = {
124613,
},
["Gants de belligérant en écailles de dragon"] = {
124614,
},
["Jambières de belligérant en écailles de dragon"] = {
124615,
},
["Brassards de belligérant en écailles de dragon"] = {
124616,
},
["Bottes de belligérant en écailles de dragon"] = {
124617,
},
["Ceinture de belligérant en écailles de dragon"] = {
124618,
},
["Corselet de l’ombre grise"] = {
124619,
},
["Gants de l’ombre grise"] = {
124620,
},
["Gilet sang-sauvage"] = {
124621,
},
["Gants sang-sauvage"] = {
124622,
},
["Robe du gardien de la vie"] = {
124623,
},
["Gants du gardien de la vie"] = {
124624,
},
["Corselet d’harmonie terrestre"] = {
124625,
},
["Gants d’harmonie terrestre"] = {
124626,
},
["Cape en peau brumeuse"] = {
124635,
},
["Drapé tempécaille"] = {
124636,
},
["Cape de frappe rapide"] = {
124637,
},
["Corselet de Némésis"] = {
124638,
},
["Gants de meurtrier"] = {
124639,
},
["Robe flambenuit"] = {
124640,
},
["Gants en cuir gravés de runes de vie"] = {
124641,
},
["Corselet de Brise-tempête"] = {
124642,
},
["Poings de foudre"] = {
124643,
},
["Grande tenue de sang et d’os"] = {
124644,
},
["Gants du seigneur corbeau"] = {
124645,
},
["Quest - General Trigger 1 to Farmhand QG"] = {
124646,
},
["Great Wall Corner B Destroyed"] = {
124656,
},
["Potion de souffle de Mazu"] = {
124657,
},
["Quilen impérial"] = {
124659,
},
["Bébé quilen porte-bonheur"] = {
124660,
},
["Rune d'emprisonnement mogu"] = {
124665,
129579,
},
["Sonic Pulse Visual"] = {
124668,
},
["Summon Sonic Pulse"] = {
124669,
},
["Fin malveillante"] = {
124674,
131409,
},
["Rope Beam State"] = {
124676,
},
["Great Wall Bonfire Dummy Flame"] = {
124677,
},
["Entaille trancheuse"] = {
124678,
276887,
},
["Extrait d’ambre"] = {
124679,
},
["Brume enveloppante"] = {
124682,
209193,
212414,
227345,
231605,
274062,
317602,
344008,
344240,
},
["Haine dévorante"] = {
124683,
124685,
},
["Infecté"] = {
124689,
124696,
182098,
202167,
266008,
267944,
},
["Haine pure"] = {
124690,
},
["Voie du grill"] = {
124693,
124694,
145279,
},
["Installer la bière sauvage de Krasarang"] = {
124697,
124703,
},
["Invocation de ver d'ambre"] = {
124699,
},
["Saut de larve d'ambre"] = {
124705,
},
["Arc-en-ciel de Nyan-Ti"] = {
124709,
},
["Lames handicapantes"] = {
124710,
},
["Cancel Pheromone Tracking"] = {
124712,
},
["Poison handicapant"] = {
124715,
},
["Activation de la balise"] = {
124718,
326598,
326600,
326612,
413901,
},
["Nyan-Ti's State"] = {
124719,
},
["Quest - Krasarang Wilds - Anglers Fishing - Summon Shark"] = {
124720,
},
["Émission sonore"] = {
124729,
},
["Vol de miel !"] = {
124735,
},
["Quest - Kun-Lai Summit - Round 'em Up Dummy Aura"] = {
124740,
},
["Burrow Cosmetic"] = {
124752,
},
["Mine mantide"] = {
124774,
124776,
124780,
124781,
124788,
126739,
},
["Bière sauvage de Krasarang"] = {
124782,
124791,
124792,
124853,
},
["Double Phase Update! What does it mean?!"] = {
124784,
},
["Détonation d’ombre"] = {
124797,
124956,
124975,
},
["Pincer un membre"] = {
124800,
},
["Spasmes frénétiques"] = {
124809,
},
["Renvoi de sort de masse"] = {
124817,
172497,
},
["Résine régénérante"] = {
124820,
},
["Armure de poison"] = {
124821,
},
["Détruire la volonté"] = {
124824,
},
["Frappe de bière"] = {
124825,
124828,
124830,
124831,
124834,
124848,
125263,
},
["Kaz'tik Force Cast on Player"] = {
124826,
},
["Vapeurs empoisonnées"] = {
124827,
},
["Frappe ahurissante"] = {
124829,
},
["Morsure du mollet"] = {
124832,
130306,
1217344,
1235245,
},
["Imprégné de poison"] = {
124833,
},
["Attaque griffue"] = {
124839,
},
["Enrager le jeune morsubise"] = {
124840,
},
["Ténèbres grandissantes"] = {
124842,
124843,
124844,
181504,
181509,
227635,
231817,
247915,
357419,
},
["Invocation de jeunes morsubises"] = {
124846,
},
["Terreur dévorante"] = {
124847,
124849,
125459,
},
["By The Sea Abandon Clean Up Master"] = {
124852,
},
["Tonneau de feux d’artifice"] = {
124858,
124901,
125035,
443461,
443465,
443475,
443478,
447369,
},
["Dard corrosif"] = {
124859,
384474,
},
["Danse de la pluie"] = {
124860,
124864,
124866,
124867,
290250,
1264306,
1264316,
1264317,
1264318,
},
["Visions de trépas"] = {
124862,
124863,
124868,
140115,
140385,
154635,
154636,
},
["Installer le baril de feux d'artifice"] = {
124870,
124871,
124900,
},
["NEW The Mission: Summon Stealth Bomber 1"] = {
124898,
},
["Explosion de feux d'artifice"] = {
124904,
},
["Sha de la peur"] = {
124905,
},
["Torche shao-tien"] = {
124906,
},
["Toit en feu"] = {
124908,
126857,
},
["Scintillement vert"] = {
124909,
125143,
148188,
},
["Super explosion de chi"] = {
124910,
124911,
124914,
124970,
125267,
125337,
},
["Cosmetic - Drink On Ground"] = {
124918,
},
["Lorewalker Stage Effect - Gold Light"] = {
124919,
},
["Invocation de jeune morsubise"] = {
124920,
124921,
124922,
124923,
124924,
},
["Mortar Team Active Visual"] = {
124925,
},
["Fabriquer de la bière"] = {
124926,
},
["Sword Mount Special"] = {
124928,
},
["Grain Added Visual"] = {
124936,
},
["Water Added Visual"] = {
124937,
},
["Snot Added Visual"] = {
124941,
},
["Mortar Team Asleep Visual"] = {
124942,
},
["Unité de mortiers"] = {
124943,
125280,
},
["Bière pandarène"] = {
124950,
131798,
149021,
},
["Bave abominable"] = {
124951,
},
["Fire Mortar Periodic Trigger"] = {
124957,
},
["Tirer au mortier"] = {
124958,
124961,
},
["Crab Trap Visual"] = {
124959,
},
["Bouée de sauvetage du Fend-la-Brume"] = {
124960,
},
["Invocation de flaque de bave"] = {
124962,
},
["Déflagration de mortier"] = {
124963,
144315,
144316,
144556,
145407,
146027,
148869,
148870,
148871,
148872,
156531,
159112,
159307,
160191,
},
["Donner l’ancienne canne à pêche pandarène"] = {
124964,
124973,
},
["Quest - Shadow Detonation Targetting"] = {
124965,
},
["Veille de la nature"] = {
124974,
124988,
124991,
199297,
},
["Steam Visual"] = {
124978,
145209,
},
["Invocation d’un quilen"] = {
124980,
},
["Jade Forest Skybox"] = {
124985,
},
["Placer l'émetteur de pulsation ondulatoire"] = {
124992,
125025,
125026,
},
["Great Wall Corner A Destroyed"] = {
124995,
},
["Rescue Cornerered Villager Ping"] = {
124996,
},
["Great Wall Corner C Destroyed"] = {
124999,
},
["Invocation de moissonneurs asservis"] = {
125002,
},
["Invocation de moissonneur asservi"] = {
125003,
125006,
125007,
125008,
125009,
},
["Décharge de force"] = {
125011,
211012,
233696,
},
["En-cas de claque-pinces"] = {
125016,
},
["Don d'ambre"] = {
125021,
},
["Dog Food: Kill Credit"] = {
125022,
},
["Fatigue"] = {
125024,
224033,
1312505,
},
["Émetteur de pulsation ondulatoire"] = {
125027,
125029,
125284,
},
["Quest - Deep Breath Targetting"] = {
125031,
},
["Pulsation ondulatoire"] = {
125032,
125034,
},
["Porteur de bouclier"] = {
125037,
125285,
157945,
},
["Deep Breath Effect"] = {
125040,
},
["Placement de la défense"] = {
125041,
},
["Va chercher"] = {
125048,
125050,
125056,
159192,
159193,
159194,
342955,
},
["Arracher des dents de batteur"] = {
125055,
},
["Test - Exorcism Cosmetic"] = {
125057,
},
["Into the Mists CANCEL"] = {
125060,
},
["Balayage de serpent"] = {
125063,
125990,
},
["Invocation de Kaz'tik le Manipulateur"] = {
125064,
},
["Reunited Quest Abandon Clean-Up"] = {
125065,
},
["Réveiller Kovok"] = {
125066,
125636,
},
["Nouilles instantanées cuites à la perfection"] = {
125067,
},
["Vomissement d’ambre"] = {
125069,
125072,
},
["Café d’orge"] = {
125078,
},
["Thé lacté aux perles"] = {
125080,
},
["Lance-filet"] = {
125082,
125086,
172775,
},
["Net Launcher Periodic"] = {
125083,
},
["Invasion de l'esprit"] = {
125088,
},
["Projection d’ambre"] = {
125093,
131655,
313751,
},
["Retraite"] = {
125098,
125100,
125119,
191441,
226361,
413366,
},
["Cancel Celestial Rain"] = {
125101,
},
["Taxi: East Temple to Grookin' Hill"] = {
125111,
},
["Mistweaver Event"] = {
125112,
},
["Pêches en tranches"] = {
125117,
},
["Tissage de brume"] = {
125118,
125125,
125128,
125272,
167732,
214921,
},
["Saumon épicé"] = {
125120,
},
["Soupe de sauvagine au ginseng"] = {
125121,
},
["Riz au lait"] = {
125122,
},
["Chips de légumes épicés"] = {
125123,
},
["Rafale de quilen"] = {
125124,
},
["Quest - Shado-Pan Finale - Award Join Battle Credit"] = {
125131,
132765,
},
["Taxi: East Temple to Glassfin Village"] = {
125132,
},
["Donner un ancien ciseau à bois pandaren"] = {
125134,
125135,
},
["Invocation de chasseur fangécaille"] = {
125136,
},
["Set Power to 100%"] = {
125137,
},
["Invocation d'éventreur fangécaille"] = {
125138,
},
["Invocation de fangécaille"] = {
125139,
},
["Invocation de pourfendeur fangécaille"] = {
125140,
},
["Banquet de grillades"] = {
125141,
126492,
126532,
},
["Grand banquet de grillades"] = {
125142,
126494,
},
["Stone Guard Bonus"] = {
125144,
},
["Stone Guard Loot"] = {
125145,
},
["Résolution de Tenwu"] = {
125146,
125295,
},
["Coup de pied du tigre bondissant"] = {
125152,
},
["Minage de gemmes pandarènes"] = {
125153,
},
["Carrying Grouper"] = {
125157,
},
["Quest - Shado-Pan Finale - Update Zone Auras and Phase Shift to Tap List"] = {
125158,
},
["Dominated Pandaren Freedom Credit"] = {
125159,
},
["Quest - Shado-Pan Finale - Summon Induction Scene Bunny"] = {
125162,
},
["Ancien appât de pêche pandaren"] = {
125164,
},
["Carquois d'archer de Zouchin"] = {
125165,
},
["Ancien charme de pêche pandaren"] = {
125167,
},
["Paragon Amber State"] = {
125175,
},
["Bénédiction du serpent"] = {
125178,
125261,
137290,
},
["Force vitale"] = {
125179,
125180,
250030,
250043,
250048,
250467,
254269,
274149,
278891,
},
["Summon Villager 1"] = {
125181,
},
["Tranchant puissant"] = {
125182,
146605,
},
["Invocation de tombelette"] = {
125183,
},
["Summon Villager 2"] = {
125184,
},
["Écrit de venin"] = {
125185,
},
["Bonus Roll Test"] = {
125186,
},
["Invocation d'une mégabrute sombrenée"] = {
125187,
},
["Forcecast Summon Megabrute"] = {
125190,
},
["Play Jade Forest Battle Movie"] = {
125191,
},
["Hyperbière"] = {
125194,
125287,
},
["Brewmaster Bo Escort Started"] = {
125205,
},
["Zouchin Village Intro Tracking Quest Flagged"] = {
125208,
},
["Shomi Ruins Tracking"] = {
125210,
},
["Je suis un point faible"] = {
125211,
},
["Trigger Shomi Beach Response 01"] = {
125213,
},
["Shomi Beach Tracking"] = {
125214,
},
["Trigger Shomi Strand Response 01"] = {
125216,
},
["Shomi Strand Tracking"] = {
125217,
},
["Intérieur caverne"] = {
125235,
},
["Piqûre d'esprit"] = {
125236,
},
["Grumelot terrifié"] = {
125239,
},
["Tear through reality"] = {
125240,
},
["Nuage de vide"] = {
125241,
},
["Canon-harpon"] = {
125243,
474540,
474544,
474548,
474550,
474634,
1213161,
1213286,
1213287,
1213311,
1213348,
},
["Leviathan Weak Point Hit Confirm Face"] = {
125246,
},
["Parchemin de porte-parchemin"] = {
125247,
},
["Invocation de Ban Cœur d'Ours"] = {
125251,
},
["Rons's Test Misc"] = {
125255,
},
["Donner une kafatière"] = {
125264,
125266,
},
["Prenez le butin et courez !"] = {
125265,
125772,
139812,
},
["Écrit de dissipation"] = {
125274,
},
["Blâme d'agonie"] = {
125278,
},
["Lancer de filets"] = {
125281,
},
["Accélération de kafa"] = {
125282,
450669,
1289374,
},
["Fente à deux lames"] = {
125286,
125288,
},
["Doigts sangsues"] = {
125290,
},
["Carapace de flamme"] = {
125292,
},
["Sha Bombing Run Initialize"] = {
125294,
},
["Précipitation"] = {
125297,
125298,
419748,
},
["Avance"] = {
125304,
125306,
125307,
237849,
238432,
},
["Leviathan Weak Point Hit Confirm Left"] = {
125308,
},
["Leviathan Weak Point Hit Confirm Right"] = {
125309,
},
["Mogu'shan Palace - Spotlight"] = {
125313,
},
["The Mariner's Revenge: Summon Mist-Hopper Jr."] = {
125319,
},
["Instakill Defense"] = {
125320,
},
["Embuscade de flottaile"] = {
125323,
125326,
276903,
276904,
},
["Leviathan Weak Point Hit Confirm Rear"] = {
125328,
},
["Choc du yéti"] = {
125330,
125331,
},
["Quilen Reaction - Melee"] = {
125332,
},
["Quilen Aura - Melee"] = {
125333,
},
["Quilen Aura - Periodic Check for Players"] = {
125334,
},
["Quilen Aura - Periodically Check for Players"] = {
125335,
},
["Posture de camouflage mantide"] = {
125336,
},
["Test - Crusader Strike Cosmetic"] = {
125339,
},
["Tonneau explosif d'urgence"] = {
125341,
125342,
},
["Tout le monde descend !"] = {
125348,
},
["Morsure infecte"] = {
125353,
},
["Apprenti en cuisine pandarène"] = {
125354,
},
["Student of Pandaren Cooking 2"] = {
125356,
},
["Salive collante"] = {
125357,
125375,
},
["Glaviot"] = {
125358,
},
["Affaiblissement mental"] = {
125360,
},
["La voie du yaungol"] = {
125364,
125366,
},
["Lancer de saleté"] = {
125365,
},
["Récupérer"] = {
125367,
125368,
163947,
168178,
168179,
168180,
174798,
176598,
220971,
220972,
220973,
271237,
1224360,
1224362,
1239068,
1259065,
1259092,
},
["Ravigote de Kun-Lai"] = {
125369,
},
["Coups de pied de Kun-Lai"] = {
125371,
},
["Invocation de Mishi"] = {
125374,
125747,
125796,
125812,
125821,
125944,
125952,
125966,
129254,
129260,
130259,
130549,
},
["Mishi Voluntary Exit - Blackout"] = {
125378,
},
["Fly and Invis"] = {
125380,
},
["Mishi Voluntary Exit - Master"] = {
125381,
},
["Raggis Ride Vehicle"] = {
125386,
},
["Hache de Qobi"] = {
125395,
125401,
125412,
125414,
125416,
},
["QUAD Wield Fishing"] = {
125396,
},
["Sha Effects"] = {
125397,
},
["Burrow Charge - Pick a Target"] = {
125400,
},
["Lignes de feu"] = {
125404,
125405,
133610,
133611,
133614,
},
["Sha Portal Effects"] = {
125406,
},
["Charge enfouie"] = {
125408,
433677,
433683,
433688,
433689,
433731,
434284,
435095,
439506,
441790,
442084,
448537,
451328,
1237195,
1237199,
},
["Summon Personal Crane 1"] = {
125411,
},
["Cordon de vaillance"] = {
125417,
125419,
125422,
125892,
128973,
},
["Nappe de naphte"] = {
125418,
125421,
196749,
196750,
196751,
266975,
266976,
266979,
266985,
278087,
278089,
278100,
293723,
338873,
413853,
459679,
459683,
459685,
467844,
468129,
1215673,
1215674,
1216332,
1216333,
1216441,
1218516,
},
["Summon Personal Crane 2"] = {
125420,
},
["Can Trim Tree"] = {
125423,
},
["Donner une lame infusée de jade"] = {
125424,
125425,
},
["Émanation d’ambre"] = {
125426,
125429,
},
["Découpe d'os"] = {
125431,
125436,
},
["Infusion d’ambre"] = {
125432,
},
["Can Paint Picture"] = {
125434,
},
["Can Feed Birds"] = {
125435,
},
["Canon à main de Cho"] = {
125437,
},
["Ranimer les mascottes"] = {
125439,
133994,
},
["Trigger Elder Chi"] = {
125442,
},
["Trigger Elder Hou"] = {
125443,
},
["Trigger Prisoner"] = {
125445,
},
["Interrogation Tracking"] = {
125447,
},
["Lancer d'explosif mantide"] = {
125448,
},
["Scission d'esprit"] = {
125450,
125615,
125616,
125617,
125618,
},
["Corruption ultime"] = {
125451,
},
["Tir au canon"] = {
125452,
},
["Catapulter un explosif"] = {
125453,
},
["Fragment d'esprit"] = {
125454,
},
["Reeltime Strategy: Summon Jiao Spawn"] = {
125455,
},
["Reverse Cast Copy Damage with Summons"] = {
125457,
},
["Tirer sur la ligne"] = {
125460,
131712,
131715,
131718,
},
["Reeltime Strategy: AICast Tug Line 1"] = {
125461,
},
["Portail détruit"] = {
125463,
},
["Reeltime Strategy: General Trigger to Ju Lien"] = {
125465,
},
["Reeltime Strategy"] = {
125466,
},
["Root Self (Permanent)"] = {
125467,
},
["Reeltime Strategy: Objective Complete"] = {
125468,
},
["Lorewalker Cho Aura"] = {
125469,
},
["Eject Teleport  Boss Emote"] = {
125472,
},
["Delay Aura"] = {
125473,
},
["Seau de naphte inflammable"] = {
125475,
},
["Torche pandashan"] = {
125476,
128944,
128996,
},
["Naphte inflammable"] = {
125477,
},
["Ramasser un lys des marais"] = {
125479,
},
["Entaille brûlante"] = {
125480,
246444,
422649,
},
["Tisse-lumière"] = {
125487,
},
["Sombrelueur"] = {
125488,
},
["Piqûre ardente"] = {
125490,
},
["Frappe de poêle à frire"] = {
125494,
},
["Globule d’ambre"] = {
125498,
125501,
142189,
142190,
},
["Balise d’ambre"] = {
125502,
},
["Tournoiement des étoiles"] = {
125504,
},
["Ambregeddon"] = {
125508,
},
["Vitesse de jinja"] = {
125509,
125510,
},
["Clear Riot Shield"] = {
125514,
},
["Summon Personal Gong"] = {
125515,
},
["Force Player to Summon Gong"] = {
125516,
},
["TAILORING TEMPLATE"] = {
125519,
},
["Chaperon en éolaine"] = {
125523,
},
["Epaulières en éolaine"] = {
125524,
},
["Tunique en éolaine"] = {
125525,
},
["Gants en éolaine"] = {
125526,
},
["Pantalon en éolaine"] = {
125527,
},
["Brassards en éolaine"] = {
125528,
},
["Bottes en éolaine"] = {
125529,
},
["Ceinture en éolaine"] = {
125530,
},
["Capuche de belligérant en soie"] = {
125531,
},
["Amict de belligérant en soie"] = {
125532,
},
["Grande tenue de belligérant en soie"] = {
125533,
},
["Protège-mains de belligérant en soie"] = {
125534,
},
["Pantalon de belligérant en soie"] = {
125535,
},
["Crispins de belligérant en soie"] = {
125536,
},
["Bottillons de belligérant en soie"] = {
125537,
},
["Ceinture de belligérant en soie"] = {
125538,
},
["Capuche de belligérant en satin"] = {
125539,
},
["Amict de belligérant en satin"] = {
125540,
},
["Grande tenue de belligérant en satin"] = {
125541,
},
["Protège-mains de belligérant en satin"] = {
125542,
},
["Pantalon de belligérant en satin"] = {
125543,
},
["Crispins de belligérant en satin"] = {
125544,
},
["Bottillons de belligérant en satin"] = {
125545,
},
["Ceinture de belligérant en satin"] = {
125546,
},
["Grande robe de dérègle-sort"] = {
125547,
},
["Gants de dérègle-sort"] = {
125548,
},
["Robe de création"] = {
125549,
},
["Gants de création"] = {
125550,
},
["Rouleau d’étoffe d’éolaine"] = {
125551,
},
["Fil ensorcelé perlescent"] = {
125552,
131863,
},
["Fil ensorcelé céruléen"] = {
125553,
131862,
},
["Sacoche royale"] = {
125556,
},
["Soie impériale"] = {
125557,
},
["Robe du règne éternel"] = {
125558,
},
["Gants en soie impériale"] = {
125559,
},
["Héritage de l’empereur"] = {
125560,
},
["Toucher de la Lumière"] = {
125561,
},
["Chute d'eau de saurok"] = {
125563,
},
["Cosmetic - Sleep Zzz - Small Zs"] = {
125567,
189742,
},
["Entaille fracassante"] = {
125568,
},
["Collecte d'ambre"] = {
125569,
125573,
},
["Fixation sauvage"] = {
125570,
},
["Clear Riot Shield Anims"] = {
125577,
},
["Coup de pied cyclone"] = {
125579,
125580,
},
["Nimbus"] = {
125581,
131685,
},
["Invocation de frappe d'éclair de jade"] = {
125582,
},
["Cercle"] = {
125583,
1286217,
1287263,
1288208,
},
["Voie du wok"] = {
125584,
125585,
145283,
},
["Voie de la marmite"] = {
125586,
125590,
145281,
},
["Voie du cuit-vapeur"] = {
125587,
125591,
145282,
},
["Voie du four"] = {
125588,
125592,
145280,
},
["Voie du brassage"] = {
125589,
125593,
145278,
},
["Banquet de spécialités au wok"] = {
125594,
126495,
126541,
},
["Grand banquet de spécialités au wok"] = {
125595,
126496,
},
["Banquet de plats mijotés"] = {
125596,
126497,
126542,
},
["Grand banquet de plats mijotés"] = {
125597,
126498,
},
["Banquet d’assortiments vapeur"] = {
125598,
126499,
126543,
},
["Grand banquet d’assortiments vapeur"] = {
125599,
126500,
},
["Banquet de plats au four"] = {
125600,
126501,
126544,
},
["Grand banquet de plats au four"] = {
125601,
126502,
},
["Banquet du brasseur"] = {
125602,
126503,
126545,
},
["Grand banquet du brasseur"] = {
125603,
126504,
},
["Grosse pluie"] = {
125605,
246795,
},
["Visez !"] = {
125609,
},
["Roquette de Ruk-Ruk"] = {
125612,
125613,
},
["Kill Credit - Heal Battle Pets Quest"] = {
125614,
},
["Cart Control Capture Point Unit East"] = {
125620,
},
["Frappe de foudre de jade"] = {
125626,
},
["Cosmetic Jade Lightning"] = {
125628,
},
["Fontaine de corruption sha"] = {
125630,
125631,
125651,
125666,
},
["Lame fumée"] = {
125633,
125657,
},
["Appeler Nomi"] = {
125634,
},
["Barrel of Fish on Back"] = {
125635,
},
["Waking Kovok Trigger"] = {
125637,
},
["Invocation de Kovok"] = {
125641,
125922,
125989,
},
["Kovok Force Cast Summon"] = {
125642,
},
["Déconstruction arcanique"] = {
125645,
},
["Étreinte parasitaire"] = {
125652,
},
["The Mariner's Revenge: Phase Aura"] = {
125653,
},
["Brume entourante"] = {
125668,
125693,
},
["Emissive Bug Test"] = {
125682,
},
["Fend-la-Brume II"] = {
125685,
},
["Rhum infusé à la banane"] = {
125686,
126655,
},
["Cart Control Capture Point Unit North"] = {
125695,
},
["Cart Control Capture Point Unit South"] = {
125696,
},
["Player Vehicle Aura"] = {
125697,
},
["Ouksplosions"] = {
125699,
125885,
125887,
},
["Feux d’artifice de Cho"] = {
125700,
125923,
},
["Combinaison de petite résine"] = {
125701,
125703,
},
["Combinaison grande résine"] = {
125704,
125705,
},
["Canalisation de la corruption"] = {
125706,
125713,
130022,
130023,
279189,
},
["The Mariner's Revenge: Summon Soggy"] = {
125709,
},
["Resin Trap Trigger"] = {
125711,
},
["Invocation d'une grande résine"] = {
125712,
},
["Entaille de vent"] = {
125714,
125716,
126419,
126421,
126426,
131594,
131595,
131596,
276901,
304167,
385315,
385711,
385716,
385719,
},
["Ping Victim"] = {
125715,
125925,
},
["Force de corruption"] = {
125718,
},
["Hot Oil Cauldron Torch (and Stun)"] = {
125721,
},
["Dards venimeux"] = {
125722,
},
["Nuage de dards venimeux"] = {
125723,
},
["Assaut décevant"] = {
125728,
},
["Delay Update"] = {
125729,
},
["Cancel Amber"] = {
125730,
},
["Fait le mort"] = {
125733,
279843,
443622,
1222737,
},
["Pas rapide"] = {
125734,
125741,
125742,
401013,
419959,
420084,
420086,
420100,
420113,
},
["Honorable salut"] = {
125735,
},
["Terreurs nocturnes"] = {
125736,
125745,
277953,
1301313,
},
["Nazgrim Kill Credit Strip See Invis"] = {
125737,
},
["Surprise du rongeur des marais"] = {
125738,
125749,
},
["Honneur"] = {
125739,
},
["Kovok Tracking"] = {
125743,
},
["The Mariner's Revenge: Boat Exit Spell"] = {
125744,
},
["Force Cast Summon (Vehicle Seat)"] = {
125746,
},
["Déguisement de mouton"] = {
125748,
},
["La Vengeance du marinier"] = {
125750,
},
["The Mariner's Revenge: Reverse Cast Ride and Controller Aura"] = {
125751,
},
["Invocation de Krungko"] = {
125752,
},
["Player Summon Nazgrim and Mishi"] = {
125757,
},
["Peur accablante"] = {
125758,
1304046,
1304047,
1308669,
},
["test"] = {
125761,
127469,
162941,
163001,
244059,
456471,
1257743,
},
["The Mariner's Revenge: Bow Destroyed"] = {
125776,
},
["The Mariner's Revenge: Port Side Destroyed"] = {
125777,
},
["The Mariner's Revenge: Starboard Side Destroyed"] = {
125778,
},
["The Mariner's Revenge: Stern Destroyed"] = {
125779,
},
["The Mariner's Revenge: Objectives Complete"] = {
125780,
},
["Heart of Fear - Zor'lok - Achievement - Loot Bug"] = {
125784,
},
["Parasite zélé"] = {
125785,
},
["Test - Highlighting Test - Highlighting On"] = {
125788,
},
["Test - Highlighting Test - Highlighting Off"] = {
125789,
},
["Player Summon Kiryn and Mishi"] = {
125793,
},
["Test World FX Aura"] = {
125795,
},
["Soigner les mascottes de combat"] = {
125801,
},
["Brumes de soin"] = {
125802,
130770,
148728,
239765,
263496,
},
["Piège d’ambre"] = {
125803,
125826,
127880,
129161,
129191,
},
["Kyrin Kill Credit Strip See Invis"] = {
125804,
},
["Bruit ahurissant"] = {
125805,
276882,
},
["Player Summon Shokia and Mishi"] = {
125807,
},
["Frappe presque invisible"] = {
125809,
125810,
125811,
},
["Shokia Kill Credit Strip See Invis"] = {
125814,
},
["Player Summon Rivett and Mishi"] = {
125815,
},
["Rivett Kill Credit Strip See Invis"] = {
125818,
},
["Experienced Guide Despawn Aura"] = {
125819,
},
["Invocation d’un piège d’ambre"] = {
125823,
},
["Projection caustique"] = {
125825,
125845,
276890,
276898,
},
["Torse de Mazu"] = {
125828,
},
["Résidu caustique"] = {
125830,
1296602,
1296667,
1306721,
},
["À ta santé"] = {
125836,
},
["La torche humaine"] = {
125844,
125852,
125861,
},
["Bosseur"] = {
125864,
},
["Bombe d’essaim toxique"] = {
125865,
125866,
125875,
125876,
125908,
},
["Cerf-volant vole"] = {
125868,
},
["Pose de combat"] = {
125874,
},
["Pain frais"] = {
125879,
},
["Chaleur et volupté"] = {
125880,
},
["Envol zen"] = {
125883,
195197,
223445,
},
["Summon Nurong for Ring Transition"] = {
125884,
},
["Lame sonique"] = {
125886,
125888,
},
["Livre de cuisine d’apprenti"] = {
125889,
125890,
},
["Libérer le sha de la haine"] = {
125891,
},
["Summon Nurong for Fight"] = {
125897,
},
["Livre de cuisine de compagnon"] = {
125898,
},
["Sha Cosmetic Smoke"] = {
125904,
},
["Cri d’alarme"] = {
125907,
},
["Invocation d'un tonneau de bière amère"] = {
125911,
},
["Chevaucheur de tonneau de bière amère"] = {
125912,
125913,
},
["Tir démolisseur"] = {
125914,
125915,
133432,
165980,
},
["Explosion de bière amère"] = {
125916,
},
["Ka Pao Gong"] = {
125917,
},
["Bitter Brew Barrel Targeting"] = {
125919,
},
["Singe au visage !"] = {
125921,
125926,
125929,
},
["Invocation de Kaz'tik"] = {
125924,
},
["Player Summon Taylor and Mishi"] = {
125928,
},
["Œil attentif"] = {
125933,
125935,
125936,
225346,
225347,
225348,
225349,
308658,
308660,
1226600,
1256692,
1256705,
1256779,
1257092,
1257356,
1259636,
1271580,
1271608,
1271609,
1271611,
1271612,
1282243,
1286027,
},
["Summon Transition Cho"] = {
125934,
},
["Summon Tenwu for Ring Transition"] = {
125938,
},
["Summon Tenwu for Fight"] = {
125939,
},
["Abandon \"Kovok Training\" Clean Up"] = {
125940,
},
["Jet de sueur"] = {
125943,
},
["Invocation de flaque de sueur"] = {
125945,
},
["Pieds visqueux"] = {
125946,
},
["Taylor Kill Credit Strip See Invis"] = {
125947,
},
["Player Summon Mishka and Mishi"] = {
125948,
},
["Intervention de plein-contact"] = {
125951,
125954,
},
["Mishka Kill Credit Strip See Invis"] = {
125956,
},
["Vigilance de Tankiss"] = {
125957,
},
["Poing de chi"] = {
125959,
},
["Overpacked Firework Launcher Ping"] = {
125961,
},
["Player Summon Sully and Mishi"] = {
125963,
},
["Firework Launcher Inactive"] = {
125964,
},
["Sully Kill Credit Strip See Invis"] = {
125968,
},
["Overpacked Firework Launcher Successful Ping"] = {
125969,
},
["AICast Overpacked Firework"] = {
125970,
},
["Volée au sol"] = {
125971,
},
["Floot Toot"] = {
125975,
125976,
125977,
141559,
141563,
141564,
141565,
},
["Kovok Cœur brisé"] = {
125979,
},
["Fleur d'eau"] = {
125980,
125981,
125982,
125984,
147439,
147440,
147441,
147442,
},
["Flamme tourbillonnante"] = {
125985,
125999,
126004,
404896,
404897,
404910,
1279180,
1279181,
},
["Lame de braise"] = {
125987,
},
["Étourdi par les feux d'artifice"] = {
125992,
},
["Somewhere Inside: Interaction Spell"] = {
125993,
},
["Feeding Kovok Credit"] = {
125994,
},
["Détrempé"] = {
126002,
},
["Bassin de foudre"] = {
126006,
128141,
128142,
129655,
129657,
129695,
132020,
309667,
309668,
309669,
348606,
348608,
},
["Tonneau éventré"] = {
126010,
126521,
130834,
},
["Raid aérien"] = {
126011,
126013,
126017,
},
["Activation de l’artéfact"] = {
126022,
},
["Aspergé"] = {
126025,
},
["Bave collante"] = {
126026,
265569,
265574,
},
["Gorejowl Sword Cosmetic"] = {
126028,
},
["Achievement Verification Aura"] = {
126029,
},
["Carapace protectrice"] = {
126030,
130728,
133615,
219060,
472707,
472708,
472710,
1267218,
},
["Flammes d’immolation"] = {
126031,
},
["Carapace brisée"] = {
126035,
},
["Baston"] = {
126037,
383725,
383867,
1217794,
1217801,
},
["Mogu Runes (Horizontal)"] = {
126038,
},
["Surin rouillé"] = {
126042,
127513,
147645,
147694,
},
["Invocation de Dafeng"] = {
126043,
},
["Effet sonore : forme de voyage"] = {
126044,
},
["Saut de Mâchetripe"] = {
126047,
},
["Courroux du manipulateur"] = {
126049,
128853,
128854,
},
["Effet sonore : forme de cerf"] = {
126056,
},
["Pheromone Trail Test"] = {
126057,
},
["Filet délicieux"] = {
126058,
},
["Rugissement brumeux"] = {
126061,
},
["Soleil brûlant"] = {
126064,
},
["Rune dévorante"] = {
126065,
},
["Vitesse de glisseur"] = {
126066,
},
["Test - Scale Stack Removal"] = {
126067,
},
["Gardien runique mogu"] = {
126068,
},
["Dispel Magic Test"] = {
126070,
},
["AICast: Socket Klaxxi Resonating Crystal"] = {
126071,
},
["Mutilation vicieuse"] = {
126072,
260067,
260266,
267108,
267637,
272237,
458096,
1281543,
},
["Enable Stalker Search"] = {
126073,
},
["Brume de fer"] = {
126076,
126078,
},
["Tête dure"] = {
126077,
},
["Summon Chat Bunny"] = {
126081,
146345,
146719,
147627,
197566,
},
["Rune de pouvoir mogu"] = {
126082,
},
["Rune de soin"] = {
126085,
},
["Mogu Blue Rune"] = {
126092,
},
["Mogu Red Rune"] = {
126093,
},
["Glyphe des val’kyrs"] = {
126094,
126696,
},
["Chomp Checker"] = {
126100,
126101,
},
["Animation de quilen"] = {
126102,
},
["Griffe sauvage"] = {
126105,
126106,
},
["Traquenard écrasant"] = {
126107,
126108,
},
["Pièce de diversion"] = {
126109,
},
["Drapeau pour perforeuse mantide de Wodin"] = {
126110,
},
["Glowing Amber Effect"] = {
126116,
},
["Œuf pourri"] = {
126117,
286675,
},
["Fléchette de léthargie"] = {
126118,
},
["Champ de dissonance corrompu"] = {
126121,
126122,
},
["A manger"] = {
126124,
},
["Corruption du champ de dissonance"] = {
126125,
130715,
},
["Dégobiller"] = {
126126,
},
["Flammes du doute"] = {
126128,
126130,
398300,
398301,
},
["Bird Perch"] = {
126129,
},
["Puits de lumière"] = {
126135,
126141,
372835,
372838,
439820,
440616,
},
["Lier la foudre"] = {
126136,
},
["Lightspring Trigger"] = {
126137,
},
["Lightspring Driver"] = {
126138,
},
["Trait de sha"] = {
126139,
128872,
131376,
134826,
143290,
143293,
143295,
},
["Doute croissant"] = {
126143,
126147,
},
["Bière des quatre sens"] = {
126144,
126654,
},
["Bird Eating"] = {
126146,
},
["En-cas de croco"] = {
126148,
126157,
126158,
126178,
},
["Doute insurmontable"] = {
126151,
},
["Talking Skull: Skull State Visual"] = {
126155,
},
["Lames infaillibles"] = {
126156,
},
["Summon Faction Choice Lead-in Controller"] = {
126162,
},
["Firework Cosmetic 1"] = {
126169,
267315,
},
["Keg Aura"] = {
126176,
},
["Frappe dominante"] = {
126177,
126189,
126194,
169117,
169119,
},
["Fusion d’éclat céleste"] = {
126180,
},
["Force surpassante"] = {
126181,
},
["Annuler les protections"] = {
126182,
},
["Mogu Runes (Vertical)"] = {
126183,
},
["Estafilade"] = {
126184,
126815,
},
["Appel d'une âme asservie"] = {
126185,
},
["Bird Scratching"] = {
126186,
},
["Mâchoires de vice"] = {
126187,
127620,
},
["Voile de nimbus"] = {
126188,
},
["Appel d'âmes asservies"] = {
126190,
126192,
},
["Gueule fétide"] = {
126195,
130311,
1265813,
1307124,
},
["Unseen Force"] = {
126196,
},
["Skill Step Minimum"] = {
126197,
},
["Skill Step"] = {
126198,
},
["Déchiqueter l’âme"] = {
126199,
126231,
249921,
249923,
249924,
259145,
259182,
259186,
259187,
259190,
259191,
346330,
},
["Ame disjointe"] = {
126200,
126228,
206506,
229524,
229534,
230951,
230981,
},
["Déchirer l'âme"] = {
126202,
126203,
126206,
126390,
238144,
242834,
},
["Horion des Cent tonnerres"] = {
126205,
},
["Marteau des Cent tonnerres"] = {
126207,
},
["Lame infusée de jade"] = {
126208,
},
["Feu yaungol"] = {
126211,
126212,
},
["Tenir Petite souris"] = {
126217,
},
["Invocation de Petite souris"] = {
126219,
},
["Lancer Petite souris"] = {
126221,
},
["Croassement strident"] = {
126223,
287174,
},
["Déchiqueter l'âme"] = {
126224,
126230,
},
["Cooking Cheat"] = {
126225,
},
["Poids de la pierre"] = {
126226,
},
["Emote - Attack Unarmed State"] = {
126234,
},
["Heurt écrasant"] = {
126235,
127480,
131377,
152689,
152697,
152698,
152700,
152701,
152702,
152703,
152708,
163182,
178493,
199237,
217325,
224512,
260177,
262004,
272710,
272711,
272712,
272713,
278222,
286763,
288421,
288496,
310614,
317231,
329908,
355950,
1312084,
},
["Celestial Experience MASTER"] = {
126238,
},
["Domination shao-tien supérieure"] = {
126245,
},
["Sautillon"] = {
126247,
},
["Clear Tracking Quests - A Celestial Experience ABANDON"] = {
126248,
},
["Trotteur d’eau"] = {
126249,
},
["Histoire terminée"] = {
126250,
},
["Broyeur"] = {
126251,
},
["Combat Sound Loop"] = {
126252,
},
["Déchirer la chair"] = {
126253,
131108,
223967,
299923,
314531,
386640,
},
["Quest - Townlong Steppes - Give Stealth Daily Items"] = {
126258,
},
["Libérer des âmes"] = {
126263,
126264,
126265,
126299,
},
["Empaler la chair"] = {
126269,
},
["Fiole de sang ichoreux"] = {
126270,
},
["Summon Event Bunny 00"] = {
126273,
},
["Ombres crépitantes"] = {
126274,
},
["Piqûre du Saccage-corps"] = {
126275,
126563,
},
["Coup de pied énergique"] = {
126277,
},
["Summon Freezing Water Area Trigger"] = {
126280,
},
["Destruction élémentaire"] = {
126281,
126282,
126284,
168038,
},
["Eau gelée"] = {
126285,
},
["Quest - Townlong Steppes - Flag Wu Kao Loot Tracking Quest"] = {
126286,
},
["Ruine fumante"] = {
126287,
126289,
126296,
},
["Fusil-dragon gobelin, mod. II"] = {
126293,
126294,
127128,
},
["Fend-crâne"] = {
126295,
},
["Test - Townlong Steppes - Give Stealth Daily Items"] = {
126302,
},
["Ailes de mantides"] = {
126303,
126315,
126320,
127498,
129605,
132272,
132273,
132274,
132441,
142480,
279559,
279630,
279633,
279967,
281330,
},
["Flagquest Xuen Chat"] = {
126306,
},
["Le poing de fer"] = {
126307,
},
["Sérum paralysant"] = {
126308,
126310,
},
["Trot à la surface"] = {
126311,
},
["Injection corrosive"] = {
126312,
},
["Nuage corrosif"] = {
126313,
},
["Quest - Townlong Steppes - Shado-Pan Stealth Daily Started"] = {
126314,
},
["Ailes de mantides vertes"] = {
126316,
},
["Coup de cor"] = {
126318,
197828,
240288,
316344,
},
["Flèche gelée"] = {
126321,
},
["Lancer dévastateur"] = {
126322,
126876,
},
["Bond fracassant"] = {
126323,
126329,
126334,
444688,
444692,
444701,
},
["Décoction mystérieusement délicieuse"] = {
126324,
},
["Sha Fight 01 MASTER"] = {
126327,
},
["Bière vaudou"] = {
126331,
127638,
127639,
},
["Teleport to Combat Spot"] = {
126333,
},
["Sha Birth 01"] = {
126335,
},
["Frappe du lotus"] = {
126338,
},
["Perce-vulnérabilité"] = {
126340,
},
["Maître fourrageur"] = {
126342,
},
["Talking Skull: Gandling Dead"] = {
126343,
},
["La touche du maléficieur"] = {
126344,
},
["Invocation de l'esprit de la violence"] = {
126349,
},
["Brandit une épée"] = {
126351,
164911,
164912,
},
["Lancer d'épée"] = {
126352,
},
["Cri de guerre d'Impérion"] = {
126353,
},
["Coup écrasant"] = {
126356,
127492,
158301,
176727,
176728,
186974,
217238,
232209,
232210,
251096,
277273,
306377,
335097,
335098,
335100,
342395,
347221,
396752,
423431,
423432,
430113,
1215563,
1270646,
1299117,
1299144,
},
["Bouillie d'asticots"] = {
126357,
126361,
126363,
},
["Manacles"] = {
126359,
},
["Flagquest Violence Kill"] = {
126368,
},
["Naphte combustible"] = {
126369,
},
["Frappe cachée"] = {
126374,
126376,
},
["Nuée de corbeaux"] = {
126379,
126394,
126399,
126424,
1276366,
1276367,
1276370,
1276371,
1276374,
1276375,
1276376,
1276915,
},
["Cristallisation fractionnée"] = {
126380,
},
["Bénédiction de Shek'zeer"] = {
126381,
},
["Hozen dans la brume"] = {
126382,
},
["Histoires d’eau"] = {
126383,
},
["Granit rouge"] = {
126384,
},
["Le sombre cœur des mogu"] = {
126385,
},
["Combattre pour ce qui en vaut la peine"] = {
126386,
},
["La chanson des yaungols"] = {
126387,
},
["Le cœur de l’essaim mantide"] = {
126388,
},
["Planeur gobelin"] = {
126389,
126392,
292427,
391616,
1217107,
1217113,
1217114,
1218606,
},
["TAR Pedestal - Trainer, Monk"] = {
126391,
},
["Les sept fardeaux de Shaohao"] = {
126395,
},
["La ballade de Liu Lang"] = {
126396,
},
["Attaque en fente"] = {
126397,
424423,
424425,
424426,
},
["Granit vert"] = {
126401,
},
["Granit bleu"] = {
126405,
},
["Hesik Emerges Ground Effect"] = {
126407,
},
["Poussée avant"] = {
126408,
144391,
168361,
185732,
222859,
226873,
256529,
274115,
299114,
334751,
336241,
351134,
352154,
352165,
352170,
352176,
352356,
352477,
352478,
352697,
354235,
354321,
393801,
456844,
469825,
473844,
1264272,
},
["Sha Fight 02 MASTER"] = {
126409,
},
["Zèle téméraire"] = {
126410,
},
["Sha Birth 02"] = {
126411,
},
["Ne tombe pas"] = {
126412,
278975,
},
["Invocation d’un esprit de colère"] = {
126413,
},
["Pattes de feu"] = {
126414,
},
["Patte de feu"] = {
126416,
},
["Fragmentation"] = {
126417,
126418,
126422,
194325,
194327,
194344,
194345,
194375,
194381,
194847,
198551,
225482,
312808,
312809,
312818,
336398,
377628,
377634,
401152,
},
["Flagquest Anger Kill"] = {
126425,
},
["Theramore Fire Bunny Visual A"] = {
126427,
},
["Flag Tracking for Hisek"] = {
126428,
},
["Theramore Fire Bunny Visual B"] = {
126431,
},
["Theramore Fire Bunny Visual C"] = {
126432,
},
["Champion des Tushui"] = {
126434,
},
["Champion des Huojin"] = {
126436,
},
["Gaz corrosif"] = {
126437,
126441,
126442,
},
["Flag Tracking for Zarik"] = {
126438,
},
["Invocation de Kor'ik"] = {
126439,
},
["Dread Wastes - Despawn All Summons & Update Auras"] = {
126446,
},
["Hesik Tracking Cleared"] = {
126447,
},
["Souffle du prince noir"] = {
126448,
126716,
131808,
131809,
136204,
136205,
136206,
},
["Écraser les rebelles"] = {
126455,
},
["Perce-brume"] = {
126457,
},
["Bling-o-tron 4000"] = {
126459,
127129,
},
["Rébellion pandaren"] = {
126460,
},
["Enclume thermique"] = {
126462,
127131,
},
["Summon Hisek (Version 2)"] = {
126464,
},
["Cage d'esprit"] = {
126466,
126485,
126486,
126510,
},
["Apport en mana"] = {
126467,
},
["Price of Progress - Item - Proc Mana Energize"] = {
126468,
},
["Oppression des faibles"] = {
126471,
126479,
},
["Prédation"] = {
126473,
126476,
389808,
447061,
447066,
447068,
447076,
447085,
447091,
447111,
447140,
447207,
447208,
447231,
455191,
459932,
459936,
465050,
},
["Gel éclair"] = {
126478,
245518,
},
["Voir la vérité"] = {
126481,
},
["Item - Attacks Proc Haste"] = {
126482,
165821,
},
["Pages emportées par le vent"] = {
126483,
},
["Éclat d’acier"] = {
126484,
1276630,
},
["Theramore Embers Bunny Visual"] = {
126488,
},
["Item - Attack Crits Proc Agi"] = {
126490,
250075,
},
["Rope Visual"] = {
126493,
169304,
191279,
191283,
},
["Curruption of War Clean-up"] = {
126505,
},
["Corruption Within Clean Up (Despawn Zarik)"] = {
126506,
},
["Fusée au kyparium appauvri"] = {
126507,
127138,
},
["File-monde géosynchrone"] = {
126508,
127139,
},
["Charge de kunchong"] = {
126512,
126515,
126517,
126518,
126560,
},
["Prêt à frapper"] = {
126513,
},
["Item - Attacks Proc Crit"] = {
126516,
},
["Leçons du Sombre Maître"] = {
126519,
250047,
},
["Goutte de poison"] = {
126523,
126527,
126529,
126574,
259146,
},
["Sha Fight 03 MASTER"] = {
126530,
},
["Restes perpétuels"] = {
126546,
126547,
},
["Sha Birth 03"] = {
126548,
},
["Invocation d'esprit de la haine"] = {
126549,
126550,
},
["Chevaucher la corde"] = {
126553,
},
["Carillon à vent yaungol"] = {
126555,
},
["Double tir"] = {
126556,
126568,
126572,
133084,
325232,
336963,
},
["Charge de yaungol"] = {
126558,
},
["Saccage de griffes"] = {
126561,
127601,
},
["Garrosh Transform"] = {
126562,
},
["Varian Transform"] = {
126564,
},
["Yaungol Wind Chime Cancel"] = {
126565,
},
["Invocation d’un familier arcanique"] = {
126566,
126589,
161986,
296255,
},
["Invocation d’un familier embrasé"] = {
126569,
126587,
},
["Invocation d’un familier glacé"] = {
126570,
126586,
},
["Ca brûle !"] = {
126573,
},
["Invocation d’une flaque de feu"] = {
126575,
},
["Pot, au feu !"] = {
126576,
},
["Illumination intérieure"] = {
126577,
},
["Item - Periodics Proc Int"] = {
126579,
},
["Frappe affaiblissante"] = {
126580,
166766,
338637,
338973,
395449,
395458,
395460,
},
["Flèche des flammes infernales"] = {
126581,
},
["Puissance inébranlable"] = {
126582,
},
["Secrets arcaniques"] = {
126588,
},
["Item - Heals Proc Int"] = {
126590,
146315,
146321,
148912,
},
["Flagquest Hatred Kill"] = {
126592,
},
["Enchaînement précis"] = {
126596,
},
["Figurine de seigneur de guerre en jade"] = {
126597,
},
["Marque du traître"] = {
126598,
},
["Charge à l'épée"] = {
126601,
},
["Parchemin d’ancêtres révérés"] = {
126606,
},
["Quest - Townlong Steppes - Summon N Shado-Pan Trainee"] = {
126607,
},
["Quest - Townlong Steppes - Summon C Shado-Pan Trainee"] = {
126609,
},
["Pique-peau"] = {
126615,
},
["Saute"] = {
126617,
},
["Tournoiement de grifforage"] = {
126619,
126620,
},
["Quest - Townlong Steppes - Summon S Shado-Pan Trainee"] = {
126624,
},
["Explosion haïe"] = {
126628,
},
["Tourbillon de colère"] = {
126632,
126633,
},
["Summon Event Bunny 01"] = {
126635,
},
["Summon Event Bunny 02"] = {
126637,
},
["Summon Event Bunny 03"] = {
126638,
},
["Item - Heals Proc Versatility"] = {
126641,
},
["Cosmetic Flame"] = {
126642,
126645,
},
["Rafale du chariot de guerre"] = {
126643,
},
["Intouchable"] = {
126646,
295277,
295278,
},
["Item - Hits Proc Dodge"] = {
126647,
},
["Attaques implacables"] = {
126649,
},
["Item - Hits Proc Critical Strike"] = {
126650,
},
["Trigger Hisek Farewell"] = {
126651,
},
["Appel des grouillants"] = {
126652,
},
["Cosmetic Visual"] = {
126653,
138274,
138275,
154273,
266070,
311345,
435564,
435572,
435583,
},
["La Torche de la force"] = {
126656,
},
["Empressement"] = {
126657,
193538,
193539,
318892,
339992,
374267,
1231608,
},
["Item - Hits Proc Haste"] = {
126658,
146295,
},
["Langues accélérées"] = {
126659,
},
["Item - Spell Hits Proc Haste"] = {
126660,
138704,
},
["Warrior Charge Drop Fire Periodic"] = {
126661,
},
["Création de cristal de résonance"] = {
126662,
},
["Crachat de venin"] = {
126669,
258945,
270479,
272699,
277201,
377335,
438618,
1249712,
1250640,
1268707,
1268804,
1300393,
1303375,
1303376,
},
["Summon Wrathion - A"] = {
126670,
135794,
135805,
},
["Summon Wrathion - H"] = {
126671,
135795,
135806,
},
["Summon Correct Scene"] = {
126672,
173154,
},
["Invocation de Tong"] = {
126673,
135793,
135803,
147322,
},
["Summon Main FX Bunny"] = {
126674,
126715,
},
["Peau d’épines"] = {
126675,
},
["Summon Rock FX Bunny"] = {
126676,
},
["Summon Flag - A"] = {
126677,
},
["Summon Flag - H"] = {
126678,
},
["Tong portant un plateau"] = {
126680,
},
["Tong portant la coupe d’Irion"] = {
126682,
},
["Irion tient une boisson"] = {
126685,
},
["Globe FX Pre-Explosion"] = {
126686,
},
["Globe FX Spell 02"] = {
126688,
},
["Globe FX Spell Explosion"] = {
126689,
},
["Globe FX Rock Spell 01"] = {
126691,
},
["Globe FX Rock Spell 02"] = {
126692,
},
["Misc Event Spell 01"] = {
126693,
126711,
},
["Teeny Tiny Fel Meteors Visual"] = {
126694,
},
["Les Val’kyrs"] = {
126695,
},
["Kill Credit and Cleanup"] = {
126698,
135792,
135802,
167842,
169319,
169472,
169746,
170199,
170590,
170610,
180336,
186593,
186787,
},
["Enchantement de serpent"] = {
126709,
},
["Kill Chat Bunny"] = {
126710,
},
["Quest Complete Trigger"] = {
126712,
135808,
},
["Finale Spell Effects Scene"] = {
126713,
},
["Rayon d’Irion"] = {
126717,
},
["Power Spell FX"] = {
126718,
186630,
},
["Wisdom Spell FX"] = {
126719,
},
["Éclair de peur"] = {
126720,
},
["Spell FX State 01"] = {
126721,
},
["Spell FX State 02"] = {
126722,
},
["Wrathion's Spellcast"] = {
126723,
},
["Parler avec Irion"] = {
126724,
},
["Souffle de feu d’Irion"] = {
126725,
},
["Cleanup and Kill Credit"] = {
126726,
},
["Transformation d’Irion"] = {
126729,
190882,
372334,
373043,
373342,
373397,
373399,
373400,
},
["Rapidité de la clairière"] = {
126730,
},
["Bannière saurok"] = {
126732,
},
["Forme du Vide"] = {
126733,
126738,
156955,
163715,
185916,
194249,
218413,
227386,
228260,
228264,
250844,
253253,
259404,
266301,
268305,
275135,
277605,
284508,
296549,
318538,
427168,
435080,
1223398,
1228072,
1235796,
1241877,
1244537,
},
["Ressorts synaptiques"] = {
126734,
},
["Présence galvanisante"] = {
126735,
},
["Détonation générale"] = {
126737,
},
["Présence de gardien"] = {
126740,
},
["Gardé"] = {
126741,
},
["Décharge de poison"] = {
126742,
131979,
146606,
216510,
224459,
396475,
},
["Glyphe d’amis de l’ombre"] = {
126745,
126800,
},
["Taillade"] = {
126747,
131978,
186474,
189263,
277575,
317890,
319686,
337625,
352676,
355558,
357217,
365707,
1239450,
1255461,
1260819,
1279104,
},
["Marque des Klaxxi"] = {
126749,
},
["Essaim de lucioles"] = {
126753,
209749,
},
["Pool of Flame"] = {
126754,
},
["Tunnel spatiotemporel : Pandarie"] = {
126755,
},
["Teleport (DNT)"] = {
126756,
126757,
126758,
126759,
126760,
126761,
126762,
126763,
126764,
126765,
126766,
126767,
126768,
126769,
126770,
126771,
126772,
126773,
126774,
126775,
126776,
126777,
126778,
126779,
126780,
126781,
126782,
126783,
126784,
126785,
169523,
169524,
169525,
169526,
169527,
169528,
169529,
169530,
169531,
169532,
169533,
169534,
169535,
169536,
169537,
169538,
169539,
169540,
169541,
169542,
169543,
169544,
169545,
169546,
169547,
169548,
169549,
169550,
169551,
169552,
169553,
169554,
169555,
169556,
169557,
169558,
169559,
169560,
169561,
169562,
284418,
288148,
288167,
289663,
289673,
289675,
301138,
305891,
312548,
319030,
322082,
342656,
346954,
346956,
351058,
351409,
352737,
354526,
357227,
359330,
359956,
363274,
371236,
371237,
372178,
373674,
404214,
404265,
405938,
411438,
418635,
438699,
467714,
467715,
467721,
467723,
467725,
467731,
468499,
468862,
468928,
472421,
474359,
474484,
474524,
474525,
474633,
474729,
1213243,
1213244,
1213340,
1213341,
1213653,
1213655,
1213789,
1213945,
1213948,
1213987,
1215651,
1215652,
1215654,
1215655,
1215657,
1215658,
1215661,
1215663,
1215664,
1215666,
1215667,
1215669,
1215670,
1215671,
1219303,
1240328,
1240583,
1240899,
1247771,
1255969,
1259832,
1259834,
1260875,
1261031,
1261651,
1261809,
1261810,
1285465,
1285984,
1286164,
1286189,
1286192,
1288209,
},
["Enchaînement du lotus"] = {
126786,
},
["Lames de l'oint"] = {
126787,
126843,
},
["Unto Dust Thou Shalt Return: Summon High Inquisitor Whitemane's Corpse Spell Focus"] = {
126789,
},
["Crachat de sha"] = {
126790,
126792,
130914,
},
["Ouverture du Sac de gouramis tigres"] = {
127098,
},
["Unto Dust Thou Shalt Return: Summon High Inquisitor Whitemane's Soul Target"] = {
126791,
},
["Griffe de pierre"] = {
126793,
},
["Déviation sra’thik"] = {
126794,
},
["Unto Dust Thou Shalt Return: Soul Missile"] = {
126795,
},
["Luminescence"] = {
126796,
158192,
199428,
199435,
244539,
244540,
268398,
283307,
355575,
556606,
},
["Amis de l’ombre"] = {
126797,
},
["Frappe tranchante"] = {
126799,
339368,
456265,
},
["Unto Dust Thou Shalt Return: Summon Unquenchable"] = {
126802,
},
["Ouvrir une cage kunchong"] = {
126803,
},
["Chant"] = {
126804,
245524,
246586,
257795,
282952,
332343,
358428,
358429,
1246327,
1266760,
},
["Cosmetic - Arcane Blast (No Log - Impact Only)"] = {
126807,
},
["Démolir la volonté"] = {
126808,
181697,
224507,
},
["Volonté faiblissante"] = {
126809,
},
["Gate Scene"] = {
126811,
},
["Speed Limit Minimum 75%"] = {
126812,
},
["Volonté démolie"] = {
126813,
181702,
211020,
235891,
235946,
},
["Champ d’atténuation"] = {
126816,
407428,
},
["Statue Frozen Slam Prep"] = {
126817,
139778,
288983,
},
["Hurlement tonitruant"] = {
126818,
214431,
296523,
318995,
},
["Choc de jade"] = {
126822,
},
["Demande de soutien aérien"] = {
126823,
},
["Perturbation sonore"] = {
126825,
},
["Unto Dust Thou Shalt Return: Summon Hand of Providence"] = {
126832,
},
["Create Statue Smash Area Trigger"] = {
126836,
140171,
},
["Envoyez tout !"] = {
126838,
},
["Résonance des Klaxxi"] = {
126841,
},
["Ambralgique"] = {
126842,
276888,
},
["Danse du lotus"] = {
126844,
126847,
},
["Collecte de sève de Shek'zeer"] = {
126845,
},
["Rituel de purification"] = {
126848,
207215,
407402,
408146,
408171,
410895,
},
["Plaques de sang inflexibles"] = {
126850,
},
["Gantelets d’ordre de combat"] = {
126851,
},
["Harnois de bataille du maître ornée"] = {
126852,
},
["Poings de guerre de forge-sang"] = {
126853,
},
["Pansière de foi sans limite"] = {
126854,
},
["Gantelets de dévotion déliée"] = {
126855,
},
["Torche bataari"] = {
126860,
126897,
126898,
126899,
},
["Invocation de Ren Langue-de-feu"] = {
126861,
},
["Orange Achievement"] = {
126863,
},
["Arrêter la terre brûlée"] = {
126868,
},
["Ectofer plié"] = {
126869,
},
["Gain de vitesse !"] = {
126870,
},
["Create Speed Boost Area Trigger"] = {
126871,
},
["Suffoquer"] = {
126872,
147853,
222183,
},
["Mine de phéromones"] = {
126873,
126875,
},
["Désarmorçage hardi"] = {
126874,
126878,
},
["Etincelles, etc."] = {
126879,
130213,
},
["Force du granit"] = {
126880,
},
["La puissance du roi-tonnerre"] = {
126881,
126883,
},
["Provocation de drone"] = {
126882,
},
["Nettoyage de drone"] = {
126884,
},
["Petit dragon mécanique pandaren"] = {
126885,
127135,
},
["Entaille latérale"] = {
126887,
},
["Brise-aile"] = {
126889,
226794,
226796,
233229,
},
["Enseignements ancestraux du monastère"] = {
126890,
337172,
347553,
347572,
},
["Pèlerinage zen"] = {
126892,
194004,
194011,
200617,
239211,
293866,
},
["Zen Pilgrimage/Death Gate/Moonglade Storage Aura I"] = {
126893,
},
["Pèlerinage zen : Retour"] = {
126895,
126896,
},
["Je peux avoir une icône"] = {
126900,
},
["Tranchoir mortel"] = {
126901,
},
["Charge destructrice"] = {
126905,
126906,
},
["Fureur de l'ombre"] = {
126911,
126914,
126916,
},
["L'appel du Tonnerre"] = {
126913,
126915,
126917,
},
["Pointe mentale"] = {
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
},
["Bouclier d'âmes"] = {
126920,
},
["Égide du garde-essaim"] = {
126926,
},
["Grâce de l'oiseau chanteur"] = {
126927,
},
["Carapace"] = {
126928,
141303,
271173,
271338,
271340,
271341,
271342,
271343,
271344,
271345,
271346,
271347,
271348,
271349,
271350,
271351,
271352,
271353,
271354,
271355,
271356,
271357,
271358,
271359,
271360,
271361,
271362,
271363,
271939,
},
["Chant de la grue"] = {
126929,
126931,
},
["Mettre dans une caisse l’artéfact restauré"] = {
126935,
196451,
196452,
},
["Magie recouvrée"] = {
126936,
126940,
},
["Volée d’ambre"] = {
126937,
126938,
126939,
126941,
},
["Taran Zhu Challenge Mode Credit"] = {
126942,
},
["Strife+Peril Challenge Mode Credit"] = {
126948,
},
["Trial of the King Challenge Mode Credit"] = {
126952,
},
["Crochet appuyé"] = {
126955,
},
["Magnétite de chroniqueur"] = {
126956,
126993,
},
["Carte de chroniqueur"] = {
126957,
126992,
},
["Toucher de Nalak’sha"] = {
126958,
},
["Cordes de filet"] = {
126964,
},
["Toucher de Nalak'sha"] = {
126966,
},
["Don de puissance"] = {
126967,
126972,
126974,
212718,
1290972,
1290973,
},
["Lamplighter Aura"] = {
126968,
126986,
},
["Fureur du gardien"] = {
126970,
},
["Jade liquide"] = {
126975,
126976,
},
["Reconstruction améliorée"] = {
126978,
126980,
},
["Reconstruction incomplète"] = {
126979,
},
["Reconstruire"] = {
126985,
},
["Bière d'Ella"] = {
126987,
127141,
},
["Grue en origami"] = {
126988,
126990,
130918,
},
["Grenouille en origami"] = {
126989,
126991,
130957,
},
["Porte une lanterne du festival"] = {
126998,
126999,
131104,
},
["Lancer de lanterne du festival"] = {
127000,
},
["Visibilité du vortex"] = {
127005,
},
["Cerf-volant Yu’lon"] = {
127006,
127007,
},
["Cerf-volant Chi Ji"] = {
127008,
127009,
},
["Calligraphie de corne de buffle"] = {
127012,
127019,
},
["Calligraphie d’aile de grue"] = {
127013,
127018,
},
["Calligraphie de griffe de tigre"] = {
127014,
127017,
},
["Calligraphie de croc de tigre"] = {
127015,
127016,
},
["Empaqueter les vivres"] = {
127025,
127026,
127027,
127028,
127029,
127030,
127031,
127032,
127033,
127034,
127035,
127036,
127037,
127038,
127039,
127040,
127041,
127042,
127043,
127044,
127045,
127046,
127047,
127049,
127050,
127051,
127052,
127053,
127054,
127055,
127056,
127057,
127058,
127059,
127060,
127061,
127062,
127063,
127064,
127065,
127066,
127067,
140087,
},
["Sac d’ingrédients"] = {
127068,
},
["Ouverture du Sac de pêches pandarènes"] = {
127070,
},
["Ouverture du Sac de poivre noir"] = {
127071,
},
["Ouverture du Sac de farine de riz"] = {
127072,
},
["Ouverture du Sac de viande hachée"] = {
127073,
},
["Ouverture du Sac de steaks de tigre crus"] = {
127074,
},
["Ouverture du Sac de steaks de mushan"] = {
127075,
},
["Ouverture du Sac de viande de tortue crue"] = {
127076,
},
["Ouverture du Sac de viande de crabe crue"] = {
127077,
},
["Ouverture du Sac de blancs de sauvagine"] = {
127078,
},
["Ouverture du Sac de choux verts"] = {
127079,
},
["Ouverture du Sac de carottes croquejuteuses"] = {
127080,
},
["Ouverture du Sac de citrouilles mogu"] = {
127081,
},
["Ouverture du Sac d’échalotes"] = {
127082,
},
["Ouverture du Sac de poireaux à fleur rouge"] = {
127083,
},
["Ouverture du Sac de ginseng"] = {
127084,
},
["Ouverture du Sac de sorcielles"] = {
127085,
},
["Ouverture du Sac de courges de jade"] = {
127086,
},
["Ouverture du Sac de melons à rayures"] = {
127087,
},
["Ouverture du Sac de navets roses"] = {
127088,
},
["Ouverture du Sac de navets blancs"] = {
127089,
},
["Ouverture du Sac de riz"] = {
127090,
},
["Ouverture de l’Outre de lait de yack"] = {
127091,
},
["Ouverture de l’Outre de sauce soja de cent ans d’âge"] = {
127092,
},
["Ouverture du Sac de nouilles instantanées"] = {
127093,
},
["Ouverture du Sac de dipneustes de jade"] = {
127094,
},
["Ouverture du Sac de crevettes-mantes géantes"] = {
127095,
},
["Ouverture du Sac de saumons empereurs"] = {
127096,
},
["Ouverture du Sac de mandarins ventre-rouge"] = {
127097,
},
["Ouverture du Sac de danios joyaux"] = {
127099,
},
["Ouverture du Sac de poulpes des récifs"] = {
127100,
},
["Ouverture du Sac de poissons-spatules de Krasarang"] = {
127101,
},
["Ouverture du Sac de carpes dorées"] = {
127102,
},
["Ouverture du Sac de bavettes tendres"] = {
127103,
},
["Ouverture du Sac de steaks d’aloyau"] = {
127104,
},
["Ouverture du Sac de poissons-hérissons"] = {
127105,
},
["Ouverture du Sac de viande de pincétau"] = {
127106,
},
["Ouverture du Sac d’aiguilles d’or"] = {
127107,
},
["Ouverture du Sac de pupes de ver à soie"] = {
127108,
},
["Ouverture du Sac de haricots rouges"] = {
127109,
},
["Ouverture du Sac d’œufs fermiers"] = {
127110,
},
["Boulons en ectofer"] = {
127113,
},
["Poudre à canon hautement explosive"] = {
127114,
},
["Armure rétinienne de légèreté"] = {
127117,
},
["Armure rétinienne agile"] = {
127118,
},
["Armure rétinienne de dissimulation"] = {
127119,
},
["Armure rétinienne mortelle"] = {
127120,
},
["Armure rétinienne énergisée"] = {
127121,
},
["Armure rétinienne spécialisée"] = {
127122,
},
["Armure rétinienne renforcée"] = {
127123,
},
["Lunettes perce-brume"] = {
127130,
},
["Générateur de tunnel spatiotemporel : Pandarie"] = {
127132,
},
["Petit dragon en ectofer"] = {
127134,
},
["Chasseur de gros gibiers"] = {
127136,
},
["Carabine de précision en trillium"] = {
127137,
},
["Tonneau de maître brasseur honoraire"] = {
127145,
305690,
},
["Entraînement du jeu de balle"] = {
127152,
},
["Serpent-nuage onyx"] = {
127154,
},
["Serpent-nuage cramoisi"] = {
127156,
},
["Serpent-nuage céleste onyx"] = {
127158,
},
["Désorienter"] = {
127159,
156266,
},
["Téléportation hors du bassin"] = {
127160,
},
["Serpent-nuage céleste cramoisi"] = {
127161,
},
["Serpent-nuage céleste doré"] = {
127164,
},
["Yu'lei, fille du jade"] = {
127165,
},
["Serpent-nuage céleste azur"] = {
127169,
},
["Serpent-nuage astral"] = {
127170,
},
["Réputation de cache antique de Guo-Lai"] = {
127172,
},
["Déverrouillage de cache antique de Guo-Lai"] = {
127173,
},
["Grue de monte azur"] = {
127174,
},
["J’ai une bombe !"] = {
127175,
127226,
127231,
127232,
127235,
127242,
},
["Grue de monte dorée"] = {
127176,
},
["Grue de monte régalienne"] = {
127177,
},
["Grue de monte de la jungle"] = {
127178,
},
["Grue de monte albinos"] = {
127180,
},
["Attaque écrasante"] = {
127189,
158664,
319380,
335308,
355063,
},
["Souvenir de M. Châtiment"] = {
127196,
127205,
127206,
127207,
129571,
},
["Yack de monte noir"] = {
127209,
},
["Yack de l’expédition intermédiaire"] = {
127213,
},
["Yack de monte gris"] = {
127216,
},
["Yack de monte blond"] = {
127220,
},
["Visions d'insanité"] = {
127230,
},
["Relâcher les chiots"] = {
127233,
234639,
},
["Fatal Blow Trigger"] = {
127234,
},
["[PH] Mogu Pain Barrier"] = {
127237,
},
["Kidnapped Puppy Cosmetic"] = {
127238,
127239,
127240,
127241,
},
["Coup fatal"] = {
127243,
127245,
127246,
177698,
185838,
189301,
194142,
207753,
285193,
332630,
1233013,
1252994,
},
["Invocation d’un guerrier en terre cuite"] = {
127247,
},
["Savoir antique"] = {
127250,
221646,
221648,
},
["Vortex de foudre"] = {
127251,
189063,
},
["Balayage de foudre"] = {
127253,
},
["Rugissement vibrant"] = {
127254,
384318,
397364,
},
["Fracas de jade"] = {
127258,
},
["Piétinement de jade"] = {
127259,
},
["Hors tension"] = {
127260,
127321,
311403,
1217629,
1288117,
},
["Lié à la pierre"] = {
127261,
129755,
236514,
},
["Bâtonnets de douleur"] = {
127262,
},
["Rituel antique"] = {
127263,
129861,
334280,
341387,
},
["Douleur"] = {
127264,
},
["Invocation d’un tourbillon de lames"] = {
127265,
},
["Frénésie éternelle"] = {
127269,
},
["Thérapie de choc"] = {
127270,
},
["Trotteur aquatique cramoisi"] = {
127271,
},
["Trotteur aquatique orange"] = {
127272,
},
["Trotteur aquatique de jade"] = {
127274,
},
["Désigné pour l'exécution"] = {
127275,
},
["[PH] Mogu Pain Barrier Periodic"] = {
127277,
},
["Trotteur aquatique doré"] = {
127278,
},
["Pick Shock Therapy Target"] = {
127279,
},
["Morsure vile-langue"] = {
127280,
},
["Magie chapardée"] = {
127281,
},
["Tornade déchaînée"] = {
127282,
375730,
375752,
375770,
376176,
},
["Frénésie de la tempête"] = {
127283,
399052,
399053,
462695,
},
["Croissance symbiotique"] = {
127284,
129712,
129713,
129714,
129715,
129716,
129717,
129718,
129719,
129720,
129721,
},
["Eau chatoyante"] = {
127285,
},
["Tortue-dragon noire"] = {
127286,
},
["Tortue-dragon bleue"] = {
127287,
},
["Tortue-dragon brune"] = {
127288,
},
["Tortue-dragon violette"] = {
127289,
},
["Tortue-dragon rouge"] = {
127290,
},
["Gouttelette"] = {
127291,
},
["Vision de l'eau"] = {
127292,
},
["Grande tortue-dragon verte"] = {
127293,
},
["Zapper le chroniqueur"] = {
127294,
},
["Grande tortue-dragon noire"] = {
127295,
},
["Spawn Flash 1"] = {
127296,
},
["Spawn Flash 2"] = {
127297,
},
["Spawn Flash 3"] = {
127298,
},
["Puissance irrésistible"] = {
127299,
},
["RP Event Spell 04"] = {
127300,
},
["RP Event Spell 05"] = {
127301,
},
["Grande tortue-dragon bleue"] = {
127302,
},
["Focus State Cosmetic - Initial Inactive State"] = {
127303,
},
["Focus State Cosmetic - Damaged State"] = {
127304,
},
["Focus State Cosmetic - Activate State"] = {
127305,
},
["Focus State Cosmetic"] = {
127306,
127307,
},
["Grande tortue-dragon brune"] = {
127308,
},
["Bijou chapardé"] = {
127309,
127312,
127317,
},
["Grande tortue-dragon violette"] = {
127310,
},
["Invocation d'éclaireur de guerre salyin"] = {
127311,
},
["Cri de guerre salyin"] = {
127313,
129867,
129868,
},
["Execution Sentence"] = {
127314,
},
["Image de Moire ciel"] = {
127315,
129803,
},
["Rapidité de la nature"] = {
127316,
132158,
378081,
448898,
},
["Petite brise"] = {
127318,
129659,
185224,
185227,
},
["Esprit du val"] = {
127319,
},
["Banane magique"] = {
127320,
129618,
129620,
},
["Offrande de paix"] = {
127322,
},
["Ballon de plage"] = {
127323,
130157,
130158,
308082,
308102,
},
["Invocation de Wikky le Serviable"] = {
127325,
130195,
},
["Invocation de jeunes mandibrûles"] = {
127326,
},
["Trigger Scenario Achievement 01"] = {
127327,
},
["Voile de Wu Kao"] = {
127330,
},
["Vague de douleur"] = {
127332,
363539,
1248191,
},
["Décharge douloureuse"] = {
127333,
},
["Invocation de la vague de douleur"] = {
127334,
},
["Jaillissement sha"] = {
127335,
127707,
128017,
128200,
131532,
131580,
131584,
},
["Vortex sha"] = {
127336,
146024,
146029,
146034,
146037,
149142,
149220,
149221,
},
["Fracas sha"] = {
127337,
134829,
134831,
},
["Éveiller les vestiges de haine"] = {
127338,
},
["Sha de lance"] = {
127339,
},
["Fixation enragée"] = {
127340,
},
["Anomalie catastrophique"] = {
127341,
132256,
},
["Flaque de bile"] = {
127343,
156351,
156352,
156355,
156356,
157537,
472776,
472777,
1277043,
1277045,
1277049,
},
["Filet de sécurité"] = {
127345,
127346,
127347,
127348,
174945,
203801,
203805,
203806,
246002,
246003,
246004,
246321,
255772,
256532,
320568,
321206,
329584,
334613,
343472,
},
["Brumes empoisonnées"] = {
127349,
127350,
146996,
},
["Marionnettiste"] = {
127351,
127355,
127811,
127822,
142701,
377387,
},
["Défense de phalange"] = {
127352,
274834,
},
["Parchemin explosif"] = {
127353,
127371,
127381,
},
["Pierre du trotteur aquatique"] = {
127354,
},
["Frappe ciblée"] = {
127356,
127357,
127358,
127359,
127859,
127860,
127861,
262377,
262391,
279825,
311530,
311531,
311533,
311534,
311535,
311570,
463733,
463734,
463738,
471434,
471437,
1215356,
1215357,
1217689,
1219526,
1219528,
1219538,
},
["Puissance de l'angoisse"] = {
127360,
},
["Tentacules énergétiques préhensiles"] = {
127362,
127364,
127366,
127367,
127369,
129724,
},
["Douche apaisante"] = {
127363,
},
["Sagesse de l'angoisse"] = {
127365,
},
["Rapidité de l'angoisse"] = {
127368,
},
["Pluie de sang"] = {
127370,
},
["Sérum instable"] = {
127372,
127373,
127767,
170308,
170320,
170336,
446342,
452816,
},
["Saut de tremplin"] = {
127374,
},
["Roi de la vitesse"] = {
127375,
127376,
},
["Peinture commandée"] = {
127378,
128924,
},
["Enfants de la tombe"] = {
127379,
127794,
127795,
131324,
},
["Lucidité silencieuse"] = {
127382,
},
["Choix de la personne à soigner"] = {
127383,
},
["Parchemin surpuissant"] = {
127384,
127392,
},
["Survival Ring Blades Area"] = {
127385,
},
["Survival Ring Blades Power Bar"] = {
127386,
},
["Survival Ring Blades Success Credit"] = {
127387,
},
["Survival Ring Thunder Area"] = {
127388,
},
["Survival Ring Thunder Power Bar"] = {
127389,
},
["Survival Ring Thunder Success Credit"] = {
127390,
},
["Disque de jade ciselé"] = {
127391,
128925,
},
["Balle rebondissante"] = {
127394,
127696,
},
["Explosif pandashan"] = {
127396,
},
["Chapelet de bombes à retardement"] = {
127397,
127851,
},
["Briser la cage mantide"] = {
127400,
},
["Cage mantide brisée"] = {
127402,
},
["Lance dorée"] = {
127404,
},
["Keg Runner Achievement"] = {
127406,
},
["Spill No Evil Achievement"] = {
127407,
},
["Explosifs artisanaux"] = {
127408,
264955,
264970,
468988,
},
["Lancer du feu"] = {
127409,
141403,
141405,
},
["Don't Shake the Keg Achievement"] = {
127410,
},
["Haut fait Les six compagnons"] = {
127411,
},
["Cri primitif"] = {
127414,
},
["Défonçage de porte"] = {
127417,
},
["Défoncer la porte"] = {
127418,
127419,
127420,
127421,
213997,
},
["Aura d’assaut frénétique"] = {
127423,
},
["Coup énergique"] = {
127425,
},
["Piège de flèches"] = {
127426,
127473,
127478,
220147,
298295,
298297,
},
["Coup dans le tibia"] = {
127434,
332394,
},
["Furtif"] = {
127438,
128434,
288022,
1238098,
},
["Empreintes de basilic"] = {
127439,
127440,
},
["Empreintes de trotteur des eaux"] = {
127441,
127442,
},
["Empreintes de trotteur des tourbières"] = {
127443,
127444,
},
["Empreintes de grue"] = {
127445,
127446,
},
["Empreintes de porc-épic"] = {
127448,
127449,
},
["Empreintes de quilen"] = {
127451,
127452,
},
["Empreintes de chèvre"] = {
127454,
127455,
},
["Empreintes de tortue-dragon"] = {
127458,
127459,
},
["Empreintes de tigre des neiges"] = {
127460,
127461,
},
["Force de jade"] = {
127462,
},
["Destruction glaciale"] = {
127463,
396370,
399653,
},
["Invocation de Martar"] = {
127464,
},
["Magie ancienne"] = {
127466,
},
["Déchaînement de haine"] = {
127474,
},
["Encre incarnadine"] = {
127475,
128926,
},
["Lames tourbillonnantes du chef"] = {
127476,
127477,
},
["Face cuirassée"] = {
127479,
131421,
},
["Monument gravé"] = {
127481,
128928,
},
["Torture de l'esprit"] = {
127483,
},
["Succomber aux ombres"] = {
127484,
},
["Renforcement d'ombre"] = {
127485,
127486,
170579,
},
["Pluie des ombres"] = {
127487,
127488,
},
["Présence de commandement"] = {
127489,
127490,
127491,
},
["Écho de Zor'lok"] = {
127496,
127541,
127542,
127543,
127544,
130297,
130298,
},
["Plaques de kyparite"] = {
127500,
},
["Quest - Kun-Lai Summit - Despawn Farmhands"] = {
127501,
132964,
},
["Transformation du totem d'air"] = {
127503,
},
["Grenade expérimentale de Korven"] = {
127506,
},
["Combat au couteau à la hozen"] = {
127509,
127510,
},
["Transformation en armée"] = {
127517,
},
["Banane tractée"] = {
127520,
127523,
},
["Transform"] = {
127524,
127535,
},
["Transformation en goule à pointes"] = {
127525,
},
["Transformation en super zombie"] = {
127526,
},
["Transformation en squelette"] = {
127527,
147157,
},
["Transformation en squelette du Norfendre"] = {
127528,
},
["Yak Passenger Seat B"] = {
127532,
},
["Transformation en bête de chair"] = {
127533,
},
["Lightning Trap Barker (TEST)"] = {
127537,
},
["Yak Passenger Seat A"] = {
127539,
},
["Génération d’écho"] = {
127545,
},
["Munificence"] = {
127549,
},
["Destin partagé"] = {
127557,
179907,
179908,
179909,
179910,
179914,
179924,
181085,
185053,
187859,
387467,
387471,
387477,
449704,
450591,
450593,
450630,
1226830,
1226842,
},
["Glissé !"] = {
127558,
},
["Bananimité"] = {
127559,
},
["Frappes frénétiques"] = {
127560,
127561,
140148,
150380,
150382,
173897,
258398,
1222827,
1222828,
1311850,
},
["Mogu Runes (Pitch Forward 120) DNT"] = {
127566,
},
["Mogu Runes (Pitch Forward 180) DNT"] = {
127567,
},
["Murmure des esprits"] = {
127570,
177592,
},
["Karma"] = {
127572,
},
["Item - Healing Proc Spellpower"] = {
127573,
},
["Perfection"] = {
127575,
},
["Dissipation de la fumée"] = {
127576,
},
["Dernier mot"] = {
127577,
144370,
199683,
199816,
215776,
263716,
},
["Familier grue"] = {
127579,
},
["Familier porc-épic"] = {
127580,
},
["Familier trotteur des eaux"] = {
127581,
},
["Familier quilen"] = {
127582,
},
["Familier chèvre"] = {
127583,
},
["Familier basilic"] = {
127584,
},
["Sha Suicide"] = {
127585,
},
["Tenir le front"] = {
127586,
127587,
325070,
325374,
325601,
325612,
325613,
1240533,
},
["Déranger un bulbe sporeffroi"] = {
127588,
},
["Sha of Anger Skybox"] = {
127589,
127592,
},
["Dreadspore Bulb Open"] = {
127593,
},
["Rope Right"] = {
127594,
},
["Ancestral Brewmaster Cosmetic (Male Pandaren)"] = {
127600,
},
["Freeze Battle Helm"] = {
127602,
},
["Only Hover Idle [DNT]"] = {
127603,
},
["Activate Mogu Runes [DNT]"] = {
127605,
},
["Bulbe sporeffroi"] = {
127606,
},
["Protection shao-tien"] = {
127607,
},
["Gear Icon"] = {
127610,
},
["Horde Hub Swap Cancel"] = {
127613,
},
["Horde Hub Swap Complete"] = {
127614,
},
["Alive Aura - Refresh (DNT)"] = {
127615,
},
["Dead Aura - Refresh (DNT)"] = {
127616,
},
["Dreadspore Bulb: Summon Sha"] = {
127617,
},
["Ecroulement"] = {
127619,
},
["Red Mogu Rune Statue Activation Marker"] = {
127624,
},
["Forcecast See Totems"] = {
127633,
},
["Esclavage de l'âme"] = {
127640,
},
["Shattered Amber Base"] = {
127641,
128831,
},
["Soul Fuse Missile"] = {
127642,
},
["Reversecast Soul Fuse Missile"] = {
127644,
},
["Maladie de l'ambre"] = {
127646,
},
["Timer Delay"] = {
127651,
127656,
},
["Émergence de sha"] = {
127653,
},
["Hatred Delay"] = {
127660,
127661,
},
["Regard d'assassin"] = {
127662,
},
["Fumée rouge des Wu Kao"] = {
127664,
},
["Fumée dissimulatrice des Wu Kao"] = {
127669,
},
["Forcecast Timer Delay"] = {
127670,
127671,
},
["Cage Capture Blackout Aura"] = {
127675,
128310,
},
["Forcecast Blackout"] = {
127677,
},
["Create Statue Aggro Area Trigger"] = {
127686,
},
["Summon Sha Precast Camera Shake"] = {
127689,
},
["Create Twirling Blade Area Trigger"] = {
127695,
},
["Tanking Proc Trinket"] = {
127697,
},
["Hatred Delayed"] = {
127698,
},
["Frost Visual"] = {
127700,
},
["Terracotta Army Force Into Arena Spell"] = {
127708,
127712,
},
["Éclaboussure de poison"] = {
127714,
178123,
178125,
1225921,
1225955,
1226031,
1226120,
1226139,
1247395,
1247396,
1271339,
1288115,
1300351,
},
["Bombe pastèque"] = {
127721,
128519,
128520,
},
["Couvert de pastèque"] = {
127723,
},
["Sort de foudre cosmétique"] = {
127732,
},
["Generic - 3 Sec. Dummy Aura (Self)"] = {
127736,
},
["Sphère de maléfice"] = {
127737,
127741,
},
["Injection de la matriarche"] = {
127742,
},
["Cosmetic Breakdown Spell"] = {
127743,
},
["Invocation de scorpide"] = {
127745,
127747,
127748,
127749,
127750,
127751,
127752,
127753,
},
["Invocation de matriarches scorpides"] = {
127746,
},
["Charmer une créature des forêts"] = {
127757,
},
["Console cassée"] = {
127760,
},
["Jump to Boss Fight Position [DNT]"] = {
127761,
},
["Achievement Spell"] = {
127762,
},
["Entoilé"] = {
127763,
139496,
191989,
200738,
262122,
297857,
303603,
319262,
328314,
},
["Infinite Energy Spawn"] = {
127764,
},
["Infinite Energy Summon"] = {
127765,
},
["Accélération du kafa de Fada"] = {
127770,
},
["Acclimatation"] = {
127773,
373926,
},
["Mist Visual"] = {
127774,
},
["Character Procedural Effect Bug"] = {
127775,
},
["Force Cast Target to General Trigger on Summoned Wu-Peng"] = {
127779,
},
["Spawn Flash 3 Periodic"] = {
127781,
},
["Soin du festival de Brasse-Lune"] = {
127782,
},
["Spawn Flash 2 Periodic"] = {
127783,
},
["Gâteau grumelot"] = {
127784,
127843,
},
["Spawn Flash 1 Periodic"] = {
127785,
},
["Boisson d’été de Blonde de Feu"] = {
127787,
127788,
127791,
127844,
128444,
},
["Fût d’été de Blonde de Feu"] = {
127789,
},
["Infinite Energy Transform"] = {
127790,
},
["Navet peint en orange"] = {
127792,
127821,
},
["Fût spécial de Courroux de Bière"] = {
127793,
},
["Saut de fer"] = {
127798,
},
["Jeremy's Animkit Bug"] = {
127799,
},
["Sac de frappe de navets"] = {
127800,
},
["Compostage"] = {
127801,
273450,
},
["Fusil à peinture pour navets"] = {
127803,
},
["Jadeform"] = {
127804,
},
["Elegon Spawn Cosmetic"] = {
127808,
},
["Jeune serpent fulminant"] = {
127813,
},
["Criquet chantant"] = {
127815,
},
["Gruon de jade"] = {
127816,
},
["Summon Roll Club Vehicle, Great Wall"] = {
127817,
},
["Navet peint"] = {
127819,
127820,
128521,
128522,
},
["Résolution du porteur"] = {
127825,
},
["S’équiper de la marmotte dégageable"] = {
127826,
},
["Marmotte dégageable"] = {
127829,
},
["Pousser la marmotte"] = {
127831,
127832,
127849,
131259,
133300,
},
["Taxidermie"] = {
127833,
},
["Crochet sonique"] = {
127840,
127867,
127869,
},
["Revive Pets - Pet Heal Visual"] = {
127841,
},
["Psycho Mantid: Summon Lann"] = {
127845,
},
["Dread Buff"] = {
127846,
},
["Blonde de Feu légère"] = {
127848,
},
["Aura de thaumaturge"] = {
127850,
},
["Hozu Party Hat 2"] = {
127852,
},
["Hozu Party Hat 3"] = {
127853,
},
["Hozu Party Hat 4"] = {
127854,
},
["Baril explosif"] = {
127858,
142262,
146981,
149330,
149338,
156283,
246893,
1232846,
},
["Tonneau tirable"] = {
127863,
127864,
},
["Flying Kick Dummy"] = {
127866,
},
["Baril instable"] = {
127868,
288240,
463218,
463220,
463223,
},
["Crachoir de Chouchen"] = {
127871,
127874,
},
["Borrowed Time (DND)"] = {
127873,
},
["Invocation d’images"] = {
127876,
135191,
389844,
389848,
420099,
420101,
420103,
},
["Trémoussement"] = {
127881,
},
["Délicieuse tortillarde"] = {
127882,
},
["Marmotte élégante"] = {
127888,
},
["1001 aiguilles"] = {
127889,
},
["Preserved in Amber: Tik Dies"] = {
127892,
},
["Preserved in Amber: Phase Transition"] = {
127893,
},
["Aura sonique"] = {
127898,
},
["Preserved in Amber: Kil'ruk Waken 01"] = {
127899,
},
["Break Amber"] = {
127900,
},
["Regard brûlant du grand Douk"] = {
127902,
127978,
127979,
127980,
127981,
127982,
127983,
127984,
127985,
127986,
127988,
127989,
127990,
127991,
127993,
128018,
128024,
128054,
},
["Regard focalisé"] = {
127903,
127912,
127916,
127921,
127994,
127995,
127996,
127997,
127998,
127999,
128000,
128001,
128002,
128004,
128005,
128007,
128008,
128009,
139340,
139344,
139345,
139347,
139532,
198006,
204996,
321384,
336068,
},
["Shattered Amber State"] = {
127904,
},
["Monstrueuse morsure"] = {
127905,
},
["Preserved in Amber: Objective Effect"] = {
127906,
},
["Phosphorescence"] = {
127907,
127913,
},
["Voix de l'impératrice"] = {
127908,
},
["Lame écrasante"] = {
127909,
},
["Kil'ruk Visual State"] = {
127911,
},
["Critter Explosion: Bone"] = {
127917,
},
["Seeking Father: Summon Ku-Yao"] = {
127918,
},
["Critter Explosion: Meat"] = {
127919,
},
["Critter Explision: Bloody Meat"] = {
127920,
},
["Vague de choc"] = {
127922,
},
["Feux d’artifice"] = {
127933,
146574,
146577,
146578,
249874,
268127,
347905,
347906,
347907,
347908,
347909,
469313,
470907,
1252111,
1279934,
1284966,
1305730,
},
["Ecorchement"] = {
127934,
},
["Frappe-queue"] = {
127935,
405971,
},
["Hunter Fireworks Red Streak (DND)"] = {
127936,
},
["Hunter Fireworks Roman Candle (DND)"] = {
127937,
},
["Torrent de grand vent"] = {
127948,
127950,
},
["Hunter Fireworks Yellow Rose (DND)"] = {
127951,
},
["Corruption de Jiao"] = {
127954,
},
["Gekkan Challenge Mode Credit"] = {
127958,
},
["Retour à la garnison du Soleil couchant"] = {
127960,
},
["Hunter Fireworks Blue Dots (DND)"] = {
127961,
},
["Summon Guide Cast"] = {
127964,
},
["Summon Guide Force Cast"] = {
127965,
},
["Apprendre les ficelles"] = {
127966,
},
["Invocation de Ku Yao"] = {
127969,
},
["Mantid Cryochamber State"] = {
127970,
},
["Roll Course Start Blackout Aura"] = {
127971,
},
["Morsure hémorragique"] = {
127987,
128013,
},
["Frénésie de sang"] = {
127992,
128006,
},
["Teleport to Questgiver"] = {
128003,
},
["J’en ai un !"] = {
128010,
},
["Gap Jump"] = {
128019,
},
["Roll Course End Blackout Aura"] = {
128020,
},
["Entaille de l’angoisse"] = {
128022,
276876,
1257920,
},
["Subsistance symbiotique"] = {
128023,
},
["Griffe de l’angoisse"] = {
128026,
},
["Eaux souillées"] = {
128027,
128028,
},
["Summon Dream Brew Bunny"] = {
128029,
},
["Frappe impériale"] = {
128031,
},
["Crachat résineux"] = {
128032,
},
["Renommer le diablotin gangrené"] = {
128036,
},
["Alliance Hub Swap Cancel"] = {
128037,
},
["Renommer le seigneur du Vide"] = {
128038,
},
["Renommer la shivarra"] = {
128039,
},
["Alliance Hub Swap Complete"] = {
128040,
},
["Renommer l’observateur"] = {
128041,
},
["Renommer le garde-courroux"] = {
128042,
},
["Frappes rapides"] = {
128046,
128047,
333839,
383459,
424161,
},
["Create Gap Jump Area Trigger"] = {
128048,
},
["Brouillard noir"] = {
128049,
},
["Regard perçant"] = {
128056,
183135,
297003,
297053,
297057,
300768,
300784,
300785,
336497,
353321,
353322,
353323,
353376,
353377,
353399,
353482,
353483,
353484,
353485,
353486,
353488,
353497,
353522,
353524,
353533,
353537,
353538,
355075,
355078,
355083,
355084,
355086,
355088,
355091,
355092,
355093,
},
["Forcecast Mouthwatering Brew"] = {
128060,
},
["Fange et bourbe"] = {
128061,
128063,
},
["Create Tar Pool Area Trigger"] = {
128062,
},
["Venin cuisant"] = {
128064,
257892,
257893,
275836,
},
["Flaque de goudron !"] = {
128065,
},
["Puant"] = {
128066,
128083,
331462,
},
["Casse-terre"] = {
128067,
389113,
389117,
389133,
1239768,
},
["Preserved in Amber: Kil'ruk Waken 02"] = {
128068,
},
["The Klaxxi Council: Kil'ruk Taxi Ride Aura"] = {
128069,
},
["Bile de l'angoisse"] = {
128075,
128076,
},
["Toile de l'angoisse"] = {
128079,
},
["Toile de l'araignée"] = {
128082,
128084,
},
["Bombe alchimique de proximité"] = {
128086,
},
["Mordillement sauvage"] = {
128087,
},
["Immune AoE"] = {
128095,
},
["Gaz de la tourbière"] = {
128101,
128102,
154612,
154613,
154615,
},
["Toxine venimeuse"] = {
128103,
},
["Cri du ciel"] = {
128105,
},
["Soulever la terre"] = {
128107,
128116,
128117,
128121,
128125,
},
["Tourbe-fouet"] = {
128108,
},
["Rayon d’ambre"] = {
128110,
},
["Balayage de tête"] = {
128114,
},
["Charge de mushan"] = {
128118,
128119,
},
["Accordage sonique"] = {
128120,
},
["Modifications chirurgicales"] = {
128122,
129023,
129027,
},
["Bourbe"] = {
128124,
179021,
312630,
312657,
312660,
1222245,
},
["Raise Earth Targeting"] = {
128126,
128127,
},
["Marais"] = {
128128,
128129,
},
["Mumures soniques"] = {
128133,
},
["Bouffée d’air"] = {
128134,
153517,
153518,
158459,
215297,
256066,
},
["Kaz'tik Exit Trigger"] = {
128138,
},
["Kaz'tik Exit Force Cast"] = {
128139,
},
["Clear Gate Tracking Quest"] = {
128140,
},
["Lightning Pool Primer Aura"] = {
128147,
},
["Champ d’ombre"] = {
128148,
},
["Champ d'ombre"] = {
128149,
128154,
},
["Carapace de Gokk'lok"] = {
128150,
128151,
128152,
},
["Klaxxi Councilor State"] = {
128155,
},
["Klaxxi Mind Vision"] = {
128160,
},
["Trigger Shou Gossip"] = {
128161,
},
["Activation du cristal de résonance zan'thik"] = {
128162,
},
["Porte un seau"] = {
128164,
165253,
239387,
239397,
272333,
1239523,
},
["Arbre du souvenir"] = {
128165,
},
["Graine de désespoir"] = {
128166,
},
["Piège kunchong"] = {
128167,
128172,
},
["Vide du désespoir"] = {
128170,
},
["Jet de boule de neige"] = {
128173,
175261,
175262,
385143,
},
["Hatred Sha Aura"] = {
128175,
},
["Seau de pâtée pour chien riche en viande"] = {
128176,
128179,
},
["Gemme d’esprit shan'ze"] = {
128178,
},
["Totem d'harmonie"] = {
128180,
},
["Quest - Knockdown"] = {
128183,
},
["Promises of Gold: Launch"] = {
128186,
},
["Circle Target"] = {
128187,
},
["Nibbler Cosmetic"] = {
128188,
},
["Invocation de dard"] = {
128189,
},
["Nurong's Gun Player Visual Aura"] = {
128190,
},
["Décharge du fusil de Nurong"] = {
128191,
},
["Comment ai-je atterri ici ?"] = {
128197,
},
["Brewery Re-Entry Jumpcharge"] = {
128198,
},
["Invocation d’un petit sha"] = {
128204,
134679,
},
["Nephew Bentnail Dialog 1"] = {
128208,
},
["Force Cast 1"] = {
128209,
},
["Ruée triomphante"] = {
128211,
139803,
},
["Shassé"] = {
128212,
},
["Trigger Instruction"] = {
128214,
},
["Dodge Test"] = {
128215,
},
["See Invis: Sha of Hatred Completion"] = {
128221,
},
["Sha of Hatred Invis/Phase"] = {
128223,
},
["Lancer l’orbe volatil"] = {
128225,
},
["Staying Connected Clean-Up"] = {
128226,
},
["Feu d'artifice du Cœur du serpent"] = {
128227,
128262,
146641,
},
["Feu d’artifice de la grande célébration"] = {
128228,
},
["Feu d’artifice céleste"] = {
128229,
146640,
1246888,
},
["Quest - Dread Wastes - Dreadspore Bulb Script Effect"] = {
128230,
},
["Unstable Energy Idle Cosmetic"] = {
128234,
128235,
},
["[DNT] Periodically Drop Bombs"] = {
128241,
},
["Cosmetic Wheat Brew Spawn"] = {
128242,
},
["Cosmetic Medium Brew Spawn"] = {
128243,
},
["Cosmetic Dark Brew Spawn"] = {
128244,
},
["Brew Finale Wheat Main"] = {
128253,
},
["Brew Finale Wheat Effect"] = {
128254,
},
["Brew Finale Medium Main"] = {
128255,
},
["Brew Finale Medium Effect"] = {
128256,
},
["Brew Finale Dark Main"] = {
128257,
},
["Brew Finale Dark Effect"] = {
128258,
},
["Feu d'artifice céleste"] = {
128260,
},
["Feu d'artifice de la grande célébration"] = {
128261,
146642,
},
["Cosmetic - Channel Omni, Orange"] = {
128263,
},
["Cosmetic - Channel Omni, Blue"] = {
128264,
},
["Cosmetic - Channel Omni, Red"] = {
128265,
},
["Sik'vess Door Opening Aura"] = {
128266,
},
["Terreur"] = {
128268,
182806,
242391,
},
["Dance Party Animkit"] = {
128271,
},
["Saut de tigre"] = {
128272,
128273,
},
["Tonneau d'explosifs"] = {
128274,
},
["Incinération du corps"] = {
128275,
},
["Mutation"] = {
128276,
128284,
136178,
143336,
143337,
184894,
187153,
310092,
310118,
310119,
310120,
},
["Saut de bébé tigre"] = {
128277,
},
["[DNT] Explosion"] = {
128280,
411297,
413199,
413439,
414291,
428774,
439521,
},
["Vivacité de l’angoisse"] = {
128282,
128803,
},
["Manger un lutin"] = {
128283,
},
["Ice Skating Effect"] = {
128285,
128976,
},
["Dragonne en acier vivant"] = {
128286,
131929,
},
["Angoisse terrassante"] = {
128287,
204729,
204731,
},
["Achievement Stone Guard Kill"] = {
128288,
},
["Pique-nique pandaren"] = {
128289,
128321,
},
["Méchant lokdu"] = {
128290,
},
["Ruée anxieuse"] = {
128291,
},
["Eaux de la vie"] = {
128292,
},
["Mantide renforcé par les sha"] = {
128293,
},
["Bière à triple distillation"] = {
128295,
},
["Couvée d'œufs"] = {
128296,
},
["Terreur affaiblissante"] = {
128297,
},
["Bière de Jin Chaud Tonneau"] = {
128298,
128301,
128320,
},
["Puissance de l’effroi"] = {
128299,
},
["Frappes épouvantables"] = {
128300,
},
["Complexe de taille"] = {
128302,
},
["[DNT] Roundhouse Picker"] = {
128306,
},
["Breuvage bouillonnant"] = {
128307,
1328985,
1332154,
1332166,
1332167,
},
["Eau pétillante"] = {
128308,
128312,
381381,
},
["Firework Cosmetic 2"] = {
128313,
267318,
},
["Firework Cosmetic 3"] = {
128314,
267322,
},
["Firework Cosmetic 4"] = {
128315,
},
["Firework Cosmetic 5"] = {
128316,
},
["Firework Cosmetic 6"] = {
128317,
},
["Firework Cosmetic 7"] = {
128318,
},
["Firework Cosmetic 8"] = {
128319,
},
["Feeder 0 Gathered Aura"] = {
128323,
},
["Lancer des spiritueux de Panse de Fer"] = {
128327,
},
["Masque de Ken-Ken"] = {
128328,
},
["Invocation de lance de pêche rohart"] = {
128329,
},
["R. P. Walker Interact Credit"] = {
128330,
},
["Feeder 1 Gathered Aura"] = {
128331,
},
["Feeder 2 Gathered Aura"] = {
128332,
},
["Feeder 3 Gathered Aura"] = {
128333,
},
["Feeder 4 Gathered Aura"] = {
128334,
},
["Feeder 5 Gathered Aura"] = {
128335,
},
["Tasse de kafa"] = {
128337,
},
["Puiser dans le Vide"] = {
128339,
128340,
},
["Mod Scale 95-120% + Sha Birth"] = {
128342,
},
["Énergie du Vide"] = {
128343,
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
1225836,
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
1247040,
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
["Explosion alchimique de Yuan"] = {
128345,
},
["Lance rohart aiguisée"] = {
128357,
},
["[DNT] Summon Mini Storm"] = {
128362,
},
["Loup empaillé"] = {
128363,
},
["Renard empaillé"] = {
128364,
},
["Bombe de Ban"] = {
128365,
},
["Journal de pêche de Nat"] = {
128366,
},
["Gâteaux de Chao"] = {
128367,
},
["Kor'thik Havoc Anims"] = {
128369,
},
["In Her Clutch: Trigger Vor 01"] = {
128370,
},
["In Her Clutch: Trigger Vor 02"] = {
128372,
},
["In Her Clutch: Trigger Vor 03"] = {
128373,
},
["Pagoda Blackout Aura"] = {
128374,
},
["In Her Clutch: Completion Event"] = {
128375,
},
["Champ sonique"] = {
128381,
128384,
128385,
129097,
151431,
151432,
151465,
152748,
},
["Cosmetic - Shadow Summon"] = {
128382,
},
["Poison mantide"] = {
128386,
128387,
},
["Légumotron 4000"] = {
128389,
128390,
128507,
},
["Jour ensoleillé"] = {
128393,
128394,
128396,
},
["Courroux de l'impératrice"] = {
128395,
},
["Theramore Scene Complete"] = {
128397,
},
["Gardien d'ambre"] = {
128398,
},
["Barbelés empoisonnés"] = {
128407,
277248,
},
["Défense du belligérant"] = {
128410,
128411,
},
["Trash Advance"] = {
128412,
},
["Choc hozen"] = {
128413,
},
["Démonstration de fureur"] = {
128414,
128416,
},
["Geyser d'ombre"] = {
128417,
128421,
},
["Shadow Geyser [DNT]"] = {
128420,
},
["Balayages du revers"] = {
128424,
},
["Corne"] = {
128429,
},
["In Tents Channeling: Jilvici Fire Channel"] = {
128430,
},
["Coup de pied tournant"] = {
128436,
},
["Sec"] = {
128437,
},
["Quest - Hammer in Hand - Cosmetic"] = {
128439,
},
["Frappes transperçantes"] = {
128440,
},
["Mousson miniature"] = {
128441,
},
["Crache-feu"] = {
128443,
242580,
242581,
373272,
375698,
397625,
397626,
397627,
397628,
397629,
397630,
410843,
410865,
410867,
410869,
},
["Relique de Xuen"] = {
128445,
128989,
},
["Theramore Explosion Scene"] = {
128446,
},
["Deathknell - Monk Intro Trigger"] = {
128447,
},
["Phlogiston"] = {
128448,
},
["Chien de garde de Gurthan"] = {
128449,
},
["Gurthan's Watch Ping"] = {
128452,
},
["Gifle du castor"] = {
128459,
},
["Afflux de sucre"] = {
128465,
234243,
306449,
306453,
306795,
306797,
},
["Cracher des graines"] = {
128466,
128484,
},
["Cracher une graine"] = {
128467,
},
["Frappe double"] = {
128510,
},
["Os pointu"] = {
128511,
329365,
},
["Filière de Mothallus"] = {
128524,
128525,
},
["Vents du nord"] = {
128527,
128528,
128532,
131742,
1230284,
},
["Flamelager Kegwell Despawn Aura"] = {
128529,
},
["Flamelager Keg Despawn"] = {
128530,
},
["Absorption de Chaussette"] = {
128534,
},
["Charge bondissante de Chaussette"] = {
128535,
128536,
},
["Cosmetic - Drink Undead Plague Brew"] = {
128537,
},
["Jade Raccoon Despawn Self"] = {
128539,
},
["Achievement Credit"] = {
128545,
163440,
171631,
173444,
173445,
173446,
173447,
173451,
176251,
176331,
186386,
208120,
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
["Summon Kor'ik and Players"] = {
128546,
},
["Garalon Cosmetic Intro Done"] = {
128547,
},
["Instakill Panda Defender 1"] = {
128548,
},
["Garalon Cosmetic Intro Done 2"] = {
128549,
},
["Lancer énergique"] = {
128550,
},
["Invocation d'un subalterne"] = {
128552,
},
["Ambush Event Trigger"] = {
128553,
},
["Manipulation mantide"] = {
128554,
},
["Écrasement massif"] = {
128555,
183001,
346813,
472896,
1258808,
1258809,
},
["Extending Our Coverage - Abandon"] = {
128556,
},
["Summon Wingblade 1"] = {
128557,
},
["Summon Wingblade 2"] = {
128558,
},
["Trigger Shek'zeer Wingblades"] = {
128559,
},
["Ambush Clean-Up Despawn"] = {
128561,
},
["Cosmetic - Loot Sparkles (5.00)"] = {
128571,
},
["Gurthan's Watch Aggro"] = {
128572,
},
["Perche de trois mètres"] = {
128575,
},
["Aura de combat"] = {
128577,
306787,
306839,
},
["Remove Fight Aura Stack"] = {
128578,
},
["Graine de peur"] = {
128579,
},
["Trique du tigre"] = {
128580,
},
["Trigger Kor'ik Despawn"] = {
128581,
},
["Invocation d’un moine du temple du Tigre"] = {
128585,
},
["Aysa Congrats Trigger Aura"] = {
128588,
},
["Aysa Congrats Timer"] = {
128589,
},
["Equiper la perche de trois mètres"] = {
128590,
},
["Appel d'un prétendant"] = {
128592,
},
["Gurthan's Watch Emote"] = {
128593,
},
["Conditionnement au combat"] = {
128595,
},
["Weak Points Cosmetic"] = {
128596,
128599,
128600,
128601,
},
["Aysa Cave of Scrolls Comp Timer Aura"] = {
128598,
},
["Saut de virmen"] = {
128602,
128604,
128605,
},
["Quest - Kun-Lai Summit - The Fall of Shai Xu: Cancel Unit Frame"] = {
128618,
},
["The Savior of Stoneplow: Head Break"] = {
128619,
},
["Violente réaction"] = {
128620,
246724,
260231,
},
["Rugissement de virmen"] = {
128621,
},
["Récolte d'ambre"] = {
128623,
},
["Rune du soleil"] = {
128624,
},
["Rune de la terre"] = {
128625,
},
["The Savior of Stoneplow: Eat Player"] = {
128626,
},
["The Savior of Stoneplow: Eye Injury State"] = {
128627,
},
["The Savior of Stoneplow: Head Break State"] = {
128628,
},
["Fuite enfouie"] = {
128629,
128633,
},
["Invocation de couvelin"] = {
128636,
128637,
},
["Sealed Plate Transform"] = {
128638,
},
["A un navet"] = {
128639,
},
["Tribut du soleil"] = {
128642,
},
["Tribut de la terre"] = {
128645,
},
["Defending Cart Aura"] = {
128646,
},
["Corruption d'un petit"] = {
128647,
},
["Summon Mantid Swarm: Linear"] = {
128649,
},
["Three for Three Complete"] = {
128650,
},
["Taxi pour la Bourbe saumâtre"] = {
128655,
},
["Spider's Web[DNT]"] = {
128659,
},
["Cosmetic - Green Ghost Aura"] = {
128665,
},
["Self On Fire"] = {
128667,
},
["Taxi vers le lac aux Étoiles"] = {
128671,
},
["Rayon de sha"] = {
128676,
},
["[DNT] Mantid Spear"] = {
128677,
},
["Weapon Equip Timed Instruction Aura"] = {
128680,
},
["Fournitures pillées"] = {
128699,
438517,
},
["Summon Mantid Swarm: Small"] = {
128707,
},
["Abandonner L’esprit empoisonné"] = {
128710,
},
["Abandonner Un ciel ténébreux"] = {
128711,
},
["Amber Despawn"] = {
128713,
},
["Vortex violent"] = {
128716,
128717,
393809,
393812,
393819,
393823,
},
["[DNT]Change Seat - 3"] = {
128723,
},
["Captor Nuke"] = {
128724,
},
["Marmotte solitaire"] = {
128725,
128727,
},
["Lancer le panda depuis la tour"] = {
128726,
128728,
},
["Quest - Kun-Lai Summit - Summon Doshu"] = {
128729,
},
["Quest - Kun-Lai Summit - Summon Li Hai"] = {
128730,
},
["Quest - Kun-Lai Summit - Summon Elder Chi"] = {
128731,
},
["Quest - Kun-Lai Summit - Summon Shu"] = {
128732,
},
["Quest - Kun-Lai Summit - Summon Elder Hou"] = {
128733,
},
["Quest - Kun-Lai Summit - Summon Koa"] = {
128734,
},
["Quest - Kun-Lai Summit - Summon Liu Ze"] = {
128735,
},
["Quest - Kun-Lai Summit - Summon Lorewalker Cho"] = {
128736,
},
["Hisek Quest Giver Record - ON"] = {
128737,
},
["Balance Pole Landing Impact"] = {
128738,
},
["Tenez-vous prêt"] = {
128741,
267930,
},
["Remplacer l'encens de lotus incandescent"] = {
128743,
},
["Commandant tenez-vous prêt"] = {
128744,
},
["Wrath of the Empress Periodic Impact"] = {
128745,
},
["Sha of Doubt Scene"] = {
128746,
},
["Peinture !"] = {
128751,
128753,
},
["The Klaxxi Council: Completion Event"] = {
128752,
},
["The Klaxxi Council: Trigger Set 02"] = {
128754,
},
["The Klaxxi Council: Trigger Set 03"] = {
128755,
},
["The Klaxxi Council: Trigger Kil'ruk 02"] = {
128756,
},
["The Klaxxi Council: Trigger Kil'ruk 03"] = {
128757,
},
["The Klaxxi Council: Trigger Vor 01"] = {
128758,
},
["The Klaxxi Council: Trigger Vor 02"] = {
128759,
},
["The Klaxxi Council: Trigger Vor 03"] = {
128760,
},
["Generic Ping"] = {
128761,
209849,
},
["Stoneplow Finale Scene"] = {
128763,
},
["Stoneplow Finale Scene: Leave Cinematic"] = {
128764,
},
["In Her Clutch: Malik Visual State"] = {
128765,
},
["In Her Clutch: Summon Malik"] = {
128767,
},
["Donner un talisman du manipulateur"] = {
128769,
128770,
},
["In Her Clutch: Despawn Malik"] = {
128771,
},
["In Her Clutch: Abandon Cleanup"] = {
128772,
},
["Foule du temple du Tigre"] = {
128773,
},
["Status Checker"] = {
128775,
128776,
},
["Spawn Generator A (1)"] = {
128777,
},
["Rejeton de colère"] = {
128778,
},
["Canalisation de sha"] = {
128779,
},
["Téléportation au feu de joie"] = {
128780,
},
["Spawn Generator A (0)"] = {
128781,
},
["Sha Imapct  State"] = {
128782,
},
["Renversez-la"] = {
128783,
128855,
128857,
128876,
128877,
128878,
128879,
129338,
129339,
},
["In Her Clutch: AICast Waken Malik"] = {
128786,
},
["Intro Visual"] = {
128788,
},
["Mogu Caster Thrown Anim Replacement Set"] = {
128789,
},
["Invocation d’Hélichat"] = {
128791,
},
["Hors limites -> callée des Quatre vents (Horde)"] = {
128792,
},
["Héligoupil"] = {
128793,
},
["Hors limites -> callée des Quatre vents (Alliance)"] = {
128794,
},
["Invocation d’un héligoupil"] = {
128797,
},
["Trigger Aysa Wind Chamber Rear, Summon"] = {
128801,
},
["Level to 86"] = {
128802,
},
["In Her Clutch: Dread Quickening Visual"] = {
128804,
},
["Rat Selection Aura"] = {
128805,
},
["Mogu Patrol Cosmetic"] = {
128807,
},
["Forcecast Summon Master Shang Xi, Dragon Fight Completion"] = {
128808,
},
["Orgueil blessé"] = {
128809,
144358,
},
["Charge de berserker"] = {
128810,
232173,
},
["The Most Interesting Questgiver In The World"] = {
128811,
},
["Sha Rift Beam"] = {
128812,
},
["AICast Summon Hot Air Balloon"] = {
128815,
},
["Carrying Dread Amber"] = {
128817,
},
["Sphères de soins"] = {
128822,
128825,
128826,
128828,
1243418,
},
["Téléportation vers le temple du Serpent de jade"] = {
128832,
128833,
304304,
},
["Strafing Run Visual 2"] = {
128840,
},
["Strafing Run Visual Periodic 1"] = {
128841,
},
["Fracas"] = {
128843,
128844,
128845,
128846,
143027,
143028,
143030,
206938,
324312,
324382,
324383,
324384,
324385,
328975,
330909,
355919,
361143,
401817,
401825,
407329,
411430,
1292625,
1302057,
1313456,
},
["Forcecast Summon Walking Stick, Blossoming"] = {
128850,
},
["Master Shang Spirit Transform"] = {
128851,
},
["Invocation d’un ornement de table"] = {
128856,
},
["Gelée malsaine de Qi’tar"] = {
128858,
},
["Pool of Life Progress Bar"] = {
128864,
},
["Appel de la mort"] = {
128865,
128869,
188375,
188398,
1291998,
1292001,
1292006,
},
["Corruption sha de Qi’tar"] = {
128866,
},
["Enflammez le baril"] = {
128873,
},
["A Cry From Darkness: Trigger Qi'tar"] = {
128875,
},
["Vitesse du gardien de l’essaim"] = {
128882,
128887,
},
["Éveil des anciens"] = {
128884,
128891,
128900,
128901,
211943,
315195,
315202,
},
["Quilen Freeze Sit Anim Kit"] = {
128886,
136704,
},
["Trigger Kovok Summon Visual"] = {
128892,
},
["Hébéter"] = {
128893,
},
["Sha vaincu"] = {
128894,
},
["Kovok Summon Visual - Force Cast"] = {
128895,
},
["Fureur du Sanguinaire"] = {
128896,
128897,
},
["Aura Multi-Canceller"] = {
128898,
},
["Rôti de mouton"] = {
128899,
},
["Compteur de mouton"] = {
128902,
},
["Ouverture d’un caveau ancien"] = {
128908,
},
["Sha Hands Cosmetic"] = {
128909,
},
["Néssaim mantide renforcé par les sha"] = {
128915,
},
["Summon Restless Leng"] = {
128920,
},
["Pool of Life Credit"] = {
128921,
},
["Portrait de madame Goya"] = {
128922,
128927,
},
["Activation des gardiens des urnes quilen"] = {
128923,
},
["Lightning Trap (Create Area Trigger)"] = {
128929,
},
["Charge d’Infusion peau-de-fer"] = {
128939,
},
["Teinture de sang de tigre"] = {
128940,
},
["Maître brasseur Bo hébété"] = {
128941,
},
["Inspiration cyclonique"] = {
128943,
131526,
},
["Test Area Fill Spell (For Terrie)"] = {
128945,
},
["Invocation d’Egbert"] = {
128946,
},
["Lumières célestes"] = {
128948,
165320,
},
["Porteur de flamme"] = {
128949,
419127,
},
["East Temple Arrival Scene"] = {
128950,
},
["Entaille du tourmenteur"] = {
128954,
},
["Bloody Explosion Base"] = {
128956,
},
["In a Trail of Smoke"] = {
128959,
},
["Rune de souffrance"] = {
128962,
128964,
},
["Martelage"] = {
128963,
128965,
128966,
136901,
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
["Brasero allumé"] = {
128968,
},
["Tigre pandashan"] = {
128971,
},
["[DNT] Green Mist"] = {
128974,
},
["Boss Whisper to Tap List"] = {
128975,
},
["East Temple Arrival: Teleport Delay"] = {
128977,
},
["Esprit sha"] = {
128980,
},
["[DNT] Fireflies"] = {
128981,
},
["Essaim de Klaxxi’vess"] = {
128983,
},
["Bénédiction des Astres"] = {
128984,
128985,
128986,
128987,
},
["Protection des Astres"] = {
128988,
},
["Relique de Yu’lon"] = {
128990,
},
["Relique de Chi Ji"] = {
128991,
},
["Explosion de mantide : tête"] = {
128992,
},
["Explosion de mantide : patte"] = {
128993,
},
["Explosion de mantide : pince"] = {
128994,
},
["Explosion de mantide"] = {
128995,
},
["Reave: Cosmetic Attacks"] = {
129004,
},
["Angel of Death: Heartbeat Ping"] = {
129006,
},
["Dard zijin"] = {
129007,
},
["Sonic Tower Fire"] = {
129008,
},
["Fantôme sautillant"] = {
129010,
},
["[DNT]Paoquin Hollow - Zijin Hollowfly spawn spell"] = {
129011,
},
["Virmen Hat"] = {
129015,
},
["Bond de la victoire"] = {
129017,
},
["Jade Serpent Scene"] = {
129021,
},
["Ancienne rune de frappe"] = {
129024,
129031,
129942,
},
["Colère incontrôlée"] = {
129025,
},
["A une pastèque"] = {
129026,
},
["Griffure bandée"] = {
129030,
167062,
},
["Secousse trémousse"] = {
129034,
129036,
},
["Mogu Rune Prison"] = {
129039,
},
["Summon Tasty Keg"] = {
129047,
},
["Bière délicieuse"] = {
129048,
167982,
},
["Sauver le serpent"] = {
129049,
},
["Free Webbed Creature ON QUEST"] = {
129063,
},
["Free Webbed Creature NOT ON QUEST"] = {
129065,
},
["Cosmetic Sha Bolt"] = {
129067,
},
["Sha Cosmetic Casting"] = {
129072,
},
["Mort de shuriken"] = {
129074,
},
["Perforation des Arcanes"] = {
129079,
},
["Bec-poignard"] = {
129081,
129083,
},
["Bouclier de l'empereur"] = {
129085,
},
["Amber Channel"] = {
129086,
},
["Choisir un compagnon pandashan"] = {
129087,
},
["Mesure de niveau de sha"] = {
129089,
},
["Taoshi Boss Summon Backup"] = {
129093,
},
["Pattes de sauterelles"] = {
129099,
},
["Missile de cristal de sha"] = {
129102,
},
["Bond de sauterelle"] = {
129107,
129108,
},
["Écrase-crâne"] = {
129111,
},
["[DNT] Blackout Kick Selector"] = {
129114,
},
["Manger un mouton"] = {
129117,
},
["Chute de mouton"] = {
129118,
129123,
},
["Vertex Color Dark Red"] = {
129128,
},
["Atterrissage de mouton"] = {
129129,
},
["Drink Health Potion"] = {
129130,
},
["Trigger Lao-Chin Holdout Starting Line"] = {
129133,
},
["Éventail de plumes"] = {
129135,
129137,
},
["Trigger Lao-Chin Holdout Finished Line Timer"] = {
129136,
},
["Sha Visual"] = {
129142,
},
["Crôa !"] = {
129145,
129146,
},
["Collateral Damage Aura"] = {
129151,
},
["Collateral Damage Credit"] = {
129152,
},
["Flying Boss Health Check"] = {
129158,
},
["Protection de la garde noire"] = {
129159,
},
["Bénédiction de Blancheplume"] = {
129163,
},
["Bassin de pénombre"] = {
129165,
129167,
},
["Globe sha"] = {
129178,
129183,
129187,
129189,
129190,
132214,
132220,
},
["Sha Energy Low Visual PH"] = {
129185,
},
["Jonction d'esprit klaxxi"] = {
129204,
129226,
129231,
130281,
},
["Sombre archange"] = {
129208,
197871,
197874,
1218211,
},
["Klaxxi Mind Meld Sonic Missile"] = {
129217,
},
["Klaxxi Mind Meld Sonic Missile 02"] = {
129228,
},
["Klaxxi Mind Meld Sonic Missile 03"] = {
129230,
},
["Klaxxi Mind Meld Periodic 03"] = {
129233,
},
["Sweet as Honey: Force Reaction"] = {
129237,
},
["Klaxxi Mind Meld Periodic"] = {
129238,
},
["Klaxxi Mind Meld Preiodic"] = {
129239,
},
["Scorched Earth Random Forcecast"] = {
129245,
},
["Scorched Earth Periodic Aura"] = {
129246,
129248,
},
["Scorched Earth Exclusion Aura"] = {
129247,
},
["Tonneau de bière volatile"] = {
129255,
129256,
},
["Lames trempées de poison"] = {
129258,
},
["Cosmetic - Amber Bug Zap"] = {
129263,
130192,
},
["State Visual: Mogu Statue 01 Broken Base"] = {
129271,
},
["Jojo Headbash, Reeds Cast"] = {
129272,
},
["Mogu Statue Break: Head Missile"] = {
129273,
},
["Dest Dust Explosion"] = {
129274,
},
["Mogu Statue Break: Shoulder Missile"] = {
129275,
},
["Mogu Statue Break: Arm Missile"] = {
129276,
},
["AICast: Kick Vacant Destroyer"] = {
129278,
},
["Pet Jump Charge"] = {
129279,
},
["Saut dans le cerceau"] = {
129280,
129312,
129313,
},
["Pet Charge"] = {
129281,
},
["Bourlinguer avec les Pandashan"] = {
129288,
},
["Voir Irion dans la taverne"] = {
129289,
},
["Jojo Headbash, Planks Cast"] = {
129293,
},
["Jojo Headbash, Blocks Cast"] = {
129294,
},
["Mogu Statue Break: Weapon Missile"] = {
129295,
},
["Jojo Headbash, Pillar Cast"] = {
129297,
},
["Kill Credit: Blackguard Stalwart"] = {
129299,
},
["Kill Credit: Omnia Mage"] = {
129300,
},
["Kill Credit: Omnia Mage (frost)"] = {
129301,
},
["Kill Credit: Wu Kao Hawkmaster"] = {
129302,
},
["Kill Credit: Blackguard Battlemaster"] = {
129303,
},
["Jojo Knocked Out State"] = {
129304,
},
["Kill Credit: Omnia Priest"] = {
129305,
},
["Kill Credit: Wu Kao Rogue"] = {
129306,
},
["Mordillage intensif"] = {
129307,
},
["Kill Credit: Blackguard Brewmaster"] = {
129308,
},
["Kill Credit: Wu Kao Assassin"] = {
129309,
},
["Invocation d’un anneau nuageux"] = {
129314,
},
["Orc qui porte un bambou"] = {
129315,
},
["Cœur d’or"] = {
129324,
},
["Lightning Storm Visual 1"] = {
129326,
},
["Invocation de jarre d'âme"] = {
129327,
},
["Missile de lien d'esprit"] = {
129328,
},
["Lightning Visual"] = {
129329,
152476,
},
["Résonance des kypari"] = {
129331,
},
["Delora Yell Exclusion 1"] = {
129332,
},
["Delora Yell Exclusion 2"] = {
129333,
},
["Delora Yell Exclusion 3"] = {
129334,
},
["Delora Yell Exclusion 4"] = {
129335,
},
["Summon Race Flag"] = {
129336,
129435,
},
["Summon Race Finish Line"] = {
129337,
129436,
},
["AICast Rescue Injured Sailor Based on Gender"] = {
129341,
},
["Sur un nuage"] = {
129342,
129600,
},
["Yak Attack Credit"] = {
129344,
},
["Miel"] = {
129349,
},
["Placer le miel"] = {
129350,
},
["Création d’un esprit d’harmonie"] = {
129352,
},
["[DNT] Kick Players into Play"] = {
129353,
129354,
},
["[DNT] Jump into Play"] = {
129355,
},
["Submergé par la peur"] = {
129356,
},
["Fire in the Yaung-Hole!"] = {
129358,
},
["Fire in the Yaung-Hole! Aura"] = {
129360,
},
["Yaungol Boss Scene"] = {
129361,
},
["Placer un explosif wu kao"] = {
129362,
},
["Summon Seething Sha Trigger"] = {
129364,
},
["Invocation de sha vengeur"] = {
129365,
129366,
},
["Explosion d'une bombe de Wu Kao"] = {
129367,
},
["Espoir de Lei"] = {
129368,
},
["Bénédiction du Buffle noir"] = {
129369,
},
["Fuse Sound"] = {
129370,
},
["Bénédiction du Serpent de jade"] = {
129371,
1238901,
},
["Bénédiction du Tigre blanc"] = {
129372,
},
["Bénédiction de la Grue rouge"] = {
129374,
},
["Canon brûlant"] = {
129380,
},
["Kite Creature"] = {
129387,
},
["Klaxxi Head Explode Event"] = {
129388,
},
["Lancer de saurok"] = {
129389,
},
["An Urgent Plea: Pick Up Staff"] = {
129390,
},
["Vortex Cleanup"] = {
129391,
},
["Surging Light Visual"] = {
129392,
},
["Stormcaller Channel"] = {
129393,
},
["Kai Conversation"] = {
129395,
},
["Stormcaller Skybox"] = {
129397,
},
["Klaxxi Head Explode Event Setup"] = {
129398,
},
["Forcecast Klaxxi'va Ik Head Explode"] = {
129400,
},
["Stormcaller Small Lightning Effect"] = {
129401,
},
["Stormcaller Destroyed Aura"] = {
129402,
},
["Stormcaller 1 Credit"] = {
129403,
},
["Stormcaller 2 Credit"] = {
129404,
},
["Stormcaller 3 Credit"] = {
129405,
},
["Stormcaller 4 Credit"] = {
129406,
},
["Stormcaller Destroyed Burst Visual"] = {
129407,
},
["Celestalon"] = {
129408,
148625,
},
["[DNT] Mantid Jump Into Fly"] = {
129414,
},
["To Bridge Earth and Sky: Abandon Cleanup"] = {
129416,
},
["Laisse en chaîne pour mascotte"] = {
129417,
},
["Résonance d'angoisse"] = {
129419,
},
["Rayon mentale de l’angoisse"] = {
129420,
},
["Communication de l’angoisse"] = {
129421,
},
["Dread Mind Meld Sonic Missile"] = {
129422,
},
["Mine de cobalt"] = {
129424,
129425,
129426,
129428,
129455,
129460,
},
["Siffler et cracher"] = {
129437,
},
["Seeker's Body Shrine Trigger"] = {
129446,
},
["Pei-Back: Trigger PZ Warn"] = {
129447,
},
["Seeker's Breath Shrine Trigger"] = {
129448,
},
["Torture de foudre"] = {
129450,
129451,
280601,
},
["Seeker's Heart Shrine Trigger"] = {
129452,
},
["Reset Faction Change"] = {
129454,
130099,
},
["Choc massif"] = {
129457,
267412,
355806,
1230087,
1230089,
1230091,
1230144,
1231195,
1242095,
1242096,
1242097,
1242822,
1249206,
},
["Mogu Jump Cloud"] = {
129458,
},
["Filet saurok"] = {
129459,
},
["Attraper un crabe"] = {
129461,
},
["Coup de la Grue"] = {
129463,
},
["Chant des forêts"] = {
129464,
},
["Celestial Gate Scene"] = {
129465,
},
["Pagayer"] = {
129466,
},
["Écrasement de Kunchong"] = {
129477,
129478,
},
["Rafting Wake (Small)"] = {
129479,
},
["See Tong in Tavern"] = {
129483,
},
["Trigger Cho Instructions"] = {
129484,
},
["Odeur caustique"] = {
129488,
},
["Trigger Cho Instructions/Phase Update"] = {
129489,
},
["Tomb of Conquerors - Discovery Credit"] = {
129490,
},
["Cosmetic - Drink Pandaren Mug"] = {
129491,
},
["Bond sur la proie"] = {
129496,
},
["Bondi"] = {
129497,
354349,
},
["Ambre revitalisant"] = {
129498,
},
["Peur lointaine"] = {
129499,
},
["Hurlement effroyable"] = {
129502,
144564,
176603,
183303,
184076,
217462,
297018,
298844,
320600,
330438,
355212,
455013,
1251172,
1258624,
1270857,
},
["Ce qui rôde en bas"] = {
129504,
129510,
},
["Invasion de Zouchin"] = {
129506,
},
["Zouchin Invasion Clean-UP"] = {
129509,
},
["Trigger Cho Despawn"] = {
129511,
},
["Player Farm - Plot 8 Guardian Aura"] = {
129514,
},
["Player Farm - Plot 9 Guardian Aura"] = {
129516,
},
["Player Farm - Plot 10 Guardian Aura"] = {
129517,
},
["Player Farm - Plot 11 Guardian Aura"] = {
129518,
},
["Player Farm - Plot 12 Guardian Aura"] = {
129519,
},
["Player Farm - Plot 13 Guardian Aura"] = {
129520,
},
["Player Farm - Plot 14 Guardian Aura"] = {
129521,
},
["Player Farm - Plot 15 Guardian Aura"] = {
129522,
},
["Player Farm - Plot 16 Guardian Aura"] = {
129523,
},
["Player Farm - Plot 8 Harvest Cooldown"] = {
129524,
},
["Player Farm - Plot 9 Harvest Cooldown"] = {
129525,
},
["Player Farm - Plot 10 Harvest Cooldown"] = {
129526,
},
["Player Farm - Plot 11 Harvest Cooldown"] = {
129527,
},
["Player Farm - Plot 12 Harvest Cooldown"] = {
129528,
},
["Player Farm - Plot 13 Harvest Cooldown"] = {
129529,
},
["Player Farm - Plot 14 Harvest Cooldown"] = {
129530,
},
["T'as mal !"] = {
129531,
},
["Player Farm - Plot 15 Harvest Cooldown"] = {
129532,
},
["Player Farm - Plot 16 Harvest Cooldown"] = {
129533,
},
["VO Idle"] = {
129535,
},
["Gnap !"] = {
129537,
},
["Gyrocopter Landing FX"] = {
129538,
},
["VO Idle ALLIANCE"] = {
129540,
},
["Player Farm - Summon Plot 8"] = {
129543,
},
["Player Farm - Summon Plot 9"] = {
129544,
},
["Player Farm - Summon Plot 10"] = {
129545,
},
["Player Farm - Summon Plot 11"] = {
129546,
},
["Player Farm - Summon Plot 12"] = {
129547,
},
["Player Farm - Summon Plot 13"] = {
129548,
},
["Player Farm - Summon Plot 14"] = {
129549,
},
["Player Farm - Summon Plot 15"] = {
129550,
},
["Player Farm - Summon Plot 16"] = {
129551,
},
["Phénix pandaren cramoisi"] = {
129552,
},
["Rune mogu de paralysie"] = {
129554,
},
["Pied brûlant !"] = {
129555,
129556,
},
["Portail vers Kun-Lai"] = {
129557,
},
["Mains de sha"] = {
129558,
},
["Player Farm - Plots 13-16"] = {
129559,
},
["Taxi Spline - Zouchin -> Isle of Reckoning"] = {
129561,
},
["Cosmetic - Earth Channel (World Effect Only)"] = {
129563,
},
["Frappe flamboyante"] = {
129564,
244899,
326455,
},
["Taxi Spline - Isle of Reckoning -> Zouchin"] = {
129565,
},
["Montée de flammes"] = {
129567,
213760,
213761,
},
["A une tête"] = {
129573,
},
["Summon Golden Lotus Defender"] = {
129574,
139730,
},
["Chaînes de torture"] = {
129575,
129577,
},
["Invocation de Lao Pas de Loup"] = {
129576,
},
["Canalisation sha"] = {
129580,
129581,
134841,
},
["Ox Cart Cargo 1"] = {
129582,
},
["Ox Cart Lotuses 2"] = {
129583,
},
["Nouveau niveau !"] = {
129584,
},
["Cart Cargo Vehicle Record"] = {
129585,
},
["[DNT] Jump to Center"] = {
129588,
},
["Force Target to Summon Taran Zhu"] = {
129599,
},
["Bound with Wood: Withered Husk Interaction Spell"] = {
129604,
},
["Coup terrifiant"] = {
129606,
},
["Dreadspore Bulb Trigger Effect"] = {
129607,
},
["Zasha's Stew - Calm"] = {
129610,
},
["Bombardement de Shao-TIen"] = {
129613,
},
["En-cas de poisson"] = {
129617,
},
["Planter une graine de cactus des Cisailles"] = {
129623,
},
["Bannière de Theramore"] = {
129624,
},
["Zasha's Stew - Splash"] = {
129625,
},
["Drapeau de course 1"] = {
129627,
},
["Planter une graine de feuillociraptor"] = {
129628,
},
["A des seaux d’eau"] = {
129629,
130837,
136008,
},
["Mini bombe de mana"] = {
129635,
129739,
},
["Puissant coup du tranchant de la main"] = {
129636,
129859,
},
["Frappe des cieux"] = {
129638,
129639,
129869,
},
["Drapeau de course 2"] = {
129640,
},
["Drapeau de course 3"] = {
129641,
},
["Drapeau de course 4"] = {
129642,
},
["Drapeau de course 5"] = {
129644,
},
["Drapeau de course 6"] = {
129645,
},
["Drapeau de course 7"] = {
129646,
},
["Drapeau de course 8"] = {
129647,
},
["Drapeau de course 9"] = {
129648,
},
["Drapeau de course 10"] = {
129649,
},
["Chanson apaisante"] = {
129656,
133073,
},
["Player Farm - Summon Alluring Enigma Seed"] = {
129660,
},
["Porte du poisson"] = {
129661,
204006,
274513,
385849,
438942,
},
["Player Farm - Summon Growing Enigma Seed"] = {
129662,
},
["Player Farm - Summon Infested Enigma Seed"] = {
129663,
},
["Player Farm - Summon Parched Enigma Seed"] = {
129664,
},
["Player Farm - Summon Runty Enigma Seed"] = {
129665,
},
["Player Farm - Summon Smothered Enigma Seed"] = {
129666,
},
["Player Farm - Summon Tangled Enigma Seed"] = {
129667,
},
["Player Farm - Summon Wiggling Enigma Seed"] = {
129668,
},
["Jet de plumes"] = {
129669,
},
["Player Farm - Summon Wild Enigma Seed"] = {
129670,
},
["Lorewalker Achievement Reward"] = {
129671,
},
["Récolte d’un lotus doré"] = {
129673,
},
["Récolte de berluette"] = {
129674,
},
["Récolte de lys des neiges"] = {
129675,
},
["Récolte d’herbe à soie"] = {
129676,
},
["Pandaren Firework Cosmetic 1 Main"] = {
129677,
},
["Essence enchantée"] = {
129678,
129688,
},
["Pandaren Firework Cosmetic 1"] = {
129679,
},
["Pandaren Firework Cosmetic 2"] = {
129680,
},
["Pandaren Firework Cosmetic 3"] = {
129681,
},
["Pandaren Firework Cosmetic 4"] = {
129682,
},
["Pandaren Firework Cosmetic 5"] = {
129683,
},
["Pandaren Firework Cosmetic 6"] = {
129684,
},
["Pandaren Firework Cosmetic 7"] = {
129685,
},
["Pandaren Firework Cosmetic 8"] = {
129686,
},
["Récolte d’une feuille de thé vert"] = {
129687,
},
["Player Farm - Summon Golden Lotus"] = {
129689,
},
["Player Farm - Summon Fool's Cap"] = {
129690,
},
["Player Farm - Summon Green Tea Leaf"] = {
129691,
},
["Player Farm - Summon Silkweed"] = {
129692,
},
["Player Farm - Summon Snow Lily"] = {
129693,
},
["Lanceur de feux d’artifice"] = {
129694,
131984,
},
["Soins zen"] = {
129700,
},
["Brouillard rampant"] = {
129701,
129729,
},
["Pandaren Firework Cosmetic 2 Main"] = {
129702,
},
["Pandaren Firework Cosmetic 3 Main"] = {
129703,
},
["Pandaren Firework Cosmetic Main"] = {
129704,
131982,
},
["Récolte de pavot de pluie"] = {
129705,
},
["Player Farm - Summon Rain Poppy"] = {
129706,
},
["Pandaren Firework Cosmetic 4 Main"] = {
129707,
},
["Pandaren Firework Cosmetic 5 Main"] = {
129708,
},
["Pandaren Firework Cosmetic 6 Main"] = {
129709,
},
["Pandaren Firework Cosmetic 7 Main"] = {
129710,
},
["Kite Beam"] = {
129725,
194685,
194803,
},
["Flammes rémanentes"] = {
129727,
129730,
244476,
244477,
244497,
244504,
244505,
244517,
244518,
245184,
356472,
356845,
356846,
359514,
409320,
422604,
},
["Corrupted Tower Visual"] = {
129728,
},
["Effet de Toison dorée"] = {
129737,
},
["Golden Fleece Effect"] = {
129743,
},
["Golden Fleece Effect 2"] = {
129750,
},
["Golden Fleece Effect 3"] = {
129751,
},
["Golden Fleece Effect 4"] = {
129752,
},
["Transform: Male Strongarm Private"] = {
129753,
},
["Garde de lames"] = {
129754,
},
["Ryan's Test Spell"] = {
129756,
217827,
},
["Récolte de serpencine"] = {
129757,
},
["Ryan's Test Spell 2"] = {
129759,
232394,
},
["Player Farm - Summon Alluring Snakeroot"] = {
129760,
},
["Player Farm - Summon Growing Snakeroot"] = {
129761,
},
["Player Farm - Summon Infested Snakeroot"] = {
129762,
},
["Player Farm - Summon Parched Snakeroot"] = {
129763,
},
["Player Farm - Summon Snakeroot"] = {
129764,
},
["Player Farm - Summon Runty Snakeroot"] = {
129765,
},
["Player Farm - Summon Smothered Snakeroot"] = {
129766,
},
["Player Farm - Summon Tangled Snakeroot"] = {
129767,
},
["Player Farm - Summon Wiggling Snakeroot"] = {
129768,
},
["Player Farm - Summon Wild Snakeroot"] = {
129769,
},
["enfant pandaren portant un sac"] = {
129770,
},
["Troll Scene - Resurrecting Thunder God - Clean-up"] = {
129774,
},
["Flaque de miel"] = {
129775,
129776,
130134,
130135,
453098,
453101,
},
["Yaungol Boss Scene Cleanup"] = {
129778,
},
["Yaungol Boss Scene Fade Back"] = {
129779,
},
["Inspiration de défenseur du temple de la Grue"] = {
129783,
129786,
129791,
},
["Statue Ritual Channel, Front Right"] = {
129784,
},
["Statue Ritual Channel, Back Right"] = {
129788,
},
["Statue Ritual Channel, Back Left"] = {
129789,
},
["Statue Ritual Channel, Front Left"] = {
129790,
},
["Statue Ritual Charging Aura"] = {
129792,
},
["Langueur"] = {
129793,
},
["Vigueur de l’espérance"] = {
129794,
},
["Récolte de bulbemage"] = {
129796,
},
["Player Farm - Summon Alluring Magebulb"] = {
129797,
},
["Player Farm - Summon Growing Magebulb"] = {
129798,
},
["Player Farm - Summon Infested Magebulb"] = {
129799,
},
["Player Farm - Summon Parched Magebulb"] = {
129800,
},
["Player Farm - Summon Runty Magebulb"] = {
129801,
},
["Player Farm - Summon Smothered Magebulb"] = {
129802,
},
["Player Farm - Summon Magebulb"] = {
129804,
},
["Player Farm - Summon Tangled Magebulb"] = {
129805,
},
["Player Farm - Summon Wiggling Magebulb"] = {
129806,
},
["Player Farm - Summon Wild Magebulb"] = {
129807,
},
["Suicide de statue géante"] = {
129808,
},
["Alpha Visual for Players in Spirit Realm"] = {
129810,
},
["Vide spirituel"] = {
129811,
},
["Faim"] = {
129812,
143358,
213320,
302302,
332787,
427602,
438490,
439069,
439070,
439333,
439599,
1301385,
1301386,
1301387,
1301388,
1330111,
},
["Captive Pandaren Spirit Visual State"] = {
129813,
},
["Récolte de cactus des Cisailles"] = {
129814,
},
["Player Farm - Summon Alluring Windshear Cactus"] = {
129818,
},
["Player Farm - Summon Growing Windshear Cactus"] = {
129819,
},
["Player Farm - Summon Infested Windshear Cactus"] = {
129820,
},
["Player Farm - Summon Parched Windshear Cactus"] = {
129821,
},
["Player Farm - Summon Runty Windshear Cactus"] = {
129822,
},
["Player Farm - Summon Smothered Windshear Cactus"] = {
129823,
},
["Player Farm - Summon Windshear Cactus"] = {
129824,
},
["Player Farm - Summon Tangled Windshear Cactus"] = {
129825,
},
["Player Farm - Summon Wiggling Windshear Cactus"] = {
129826,
},
["Player Farm - Summon Wild Windshear Cactus"] = {
129827,
},
["Stun and Invis Player"] = {
129829,
},
["Mélodie à la flûte de Pan"] = {
129836,
},
["Scene Complete"] = {
129838,
154695,
},
["Tirer à soi"] = {
129839,
129840,
129841,
},
["Récolte d’un feuillociraptor"] = {
129843,
},
["Player Farm - Summon Alluring Raptorleaf"] = {
129845,
},
["Player Farm - Summon Growing Raptorleaf"] = {
129846,
},
["Player Farm - Summon Infested Raptorleaf"] = {
129848,
},
["Player Farm - Summon Parched Raptorleaf"] = {
129849,
},
["Player Farm - Summon Runty Raptorleaf"] = {
129850,
},
["Player Farm - Summon Smothered Raptorleaf"] = {
129852,
},
["Player Farm - Summon Raptorleaf"] = {
129853,
},
["Player Farm - Summon Tangled Raptorleaf"] = {
129854,
},
["Player Farm - Summon Wiggling Raptorleaf"] = {
129855,
},
["Player Farm - Summon Wild Raptorleaf"] = {
129856,
},
["Déchaînement de force"] = {
129858,
},
["Planter une graine de carillonnette"] = {
129863,
},
["Distraction salyin"] = {
129864,
},
["Casser la planche"] = {
129865,
129871,
},
["Cassées"] = {
129866,
129913,
},
["Test Beam"] = {
129870,
134893,
},
["Break Board: Wood"] = {
129872,
},
["Bièrominable"] = {
129874,
},
["Invocation de Gros Bao"] = {
129875,
},
["Invocation de Ningna"] = {
129876,
},
["Invocation de Qua-Ro"] = {
129878,
},
["Invocation de Suchi"] = {
129879,
},
["Invocation de Crack"] = {
129880,
},
["Summon Kovok -> Vehicle"] = {
129882,
},
["Aubaine d’Ouna"] = {
129884,
},
["Récolte d’une carillonnette"] = {
129887,
},
["Captive Spirit Rescued Light Beam (CSA)"] = {
129890,
},
["Planches de bois cassables"] = {
129892,
},
["Planches en bambou cassables"] = {
129893,
},
["Pile de blocs de pierre pouvant être cassés"] = {
129894,
},
["Puissance (JcJ) 300"] = {
129895,
},
["Résilience 600"] = {
129896,
},
["Puissance (JcJ) 400"] = {
129897,
},
["Puissance (JcJ) : 1000"] = {
129898,
},
["Player Farm - Summon Alluring Songbell"] = {
129900,
},
["Player Farm - Summon Growing Songbell"] = {
129902,
},
["Player Farm - Summon Infested Songbell"] = {
129903,
},
["Player Farm - Summon Songbell"] = {
129904,
},
["Player Farm - Summon Parched Songbell"] = {
129905,
},
["Player Farm - Summon Runty Songbell"] = {
129906,
},
["Player Farm - Summon Smothered Songbell"] = {
129907,
},
["Player Farm - Summon Tangled Songbell"] = {
129908,
},
["Player Farm - Summon Wiggling Songbell"] = {
129910,
},
["Player Farm - Summon Wild Songbell"] = {
129911,
},
["Break Board: Stone"] = {
129912,
},
["Courroux de Chi Ji"] = {
129917,
},
["Serpent-nuage vénérable fulminant"] = {
129918,
},
["Bénédiction de Chi Ji"] = {
129919,
},
["Create Mogu Rune Red Area Trigger"] = {
129920,
},
["Torrent de désespoir"] = {
129921,
129930,
},
["Piqûre empoisonnée"] = {
129922,
293054,
298528,
313105,
313616,
313622,
1296003,
},
["Sha Transform FX Base"] = {
129925,
130458,
133945,
135634,
},
["Don de Chi Ji"] = {
129926,
129929,
159931,
},
["Starting Camera"] = {
129931,
},
["Tigre de monte pandashan vert"] = {
129932,
},
["Sha Transform FX Right Arm"] = {
129933,
130459,
135490,
},
["Tigre de monte pandashan bleu"] = {
129934,
},
["Tigre de monte pandashan rouge"] = {
129935,
},
["Sha Transform FX Left Arm"] = {
129941,
130460,
},
["Transformation sha"] = {
129943,
130461,
135633,
135635,
135636,
135637,
135639,
},
["Piège à runes"] = {
129945,
139798,
287412,
},
["Quid Kill Credit"] = {
129949,
},
["Aetha Kill Credit"] = {
129950,
},
["Complétude"] = {
129953,
141156,
},
["Explosion de déni"] = {
129957,
129965,
},
["Flux"] = {
129960,
},
["Invocation d’un rat"] = {
129961,
270146,
412374,
412375,
412376,
},
["Sha Transform FX Bubbles"] = {
129967,
130462,
133977,
},
["Emote - '3'"] = {
129968,
},
["Emote - '2'"] = {
129969,
},
["Emote - '1'"] = {
129970,
},
["Thunder King Resurrection 2"] = {
129971,
},
["Téléportation vers l’océan"] = {
129972,
130005,
130006,
130007,
130009,
},
["Planter des sorcielles"] = {
129974,
},
["Dernier sanglot"] = {
129975,
356241,
},
["Planter une courge de jade"] = {
129976,
},
["Planter un melon à rayures"] = {
129978,
},
["Dynastie d’acier"] = {
129980,
},
["Récolte de sorcielles"] = {
129983,
},
["Récolte de sorcielles charnues"] = {
129984,
},
["Ocean Blackout Aura"] = {
129986,
},
["Vent de lames"] = {
129987,
139125,
139136,
},
["Threat of Thassarian Cooldown"] = {
129989,
132709,
},
["Might of the Frozen Wastes Cooldown"] = {
129990,
},
["Player Farm - Summon Wild Witchberries"] = {
129991,
},
["Player Farm - Summon Wiggling Witchberries"] = {
129992,
},
["Player Farm - Summon Alluring Witchberries"] = {
129993,
},
["Player Farm - Summon Bursting Witchberries"] = {
129994,
},
["Player Farm - Summon Growing Witchberries"] = {
129995,
},
["Player Farm - Summon Infested Witchberries"] = {
129996,
},
["Player Farm - Summon Parched Witchberries"] = {
129997,
},
["Ocean Teleport NPC Phase"] = {
129998,
},
["Player Farm - Summon Plump Witchberries"] = {
129999,
},
["Player Farm - Summon Ripe Witchberries"] = {
130000,
},
["Player Farm - Summon Runty Witchberries"] = {
130001,
},
["Ocean Teleport NPC Ping"] = {
130002,
},
["Player Farm - Summon Smothered Witchberries"] = {
130003,
},
["Player Farm - Summon Tangled Witchberries"] = {
130004,
},
["Explosion de sha déchaînée"] = {
130008,
},
["Every Day I'm Pand-A-Ren Tracking Aura"] = {
130010,
},
["Sphères nocives"] = {
130014,
130015,
130016,
130017,
130018,
130019,
130020,
},
["Sphère nocive"] = {
130021,
},
["Projection de force"] = {
130024,
140347,
},
["Récolte d’une courge de jade"] = {
130025,
},
["Récolte de courge de jade charnue"] = {
130026,
},
["Coup de poing combo"] = {
130027,
},
["Player Farm - Summon Alluring Jade Squash"] = {
130028,
},
["Player Farm - Summon Bursting Jade Squash"] = {
130029,
},
["Player Farm - Summon Growing Jade Squash"] = {
130030,
},
["Player Farm - Summon Infested Jade Squash"] = {
130031,
},
["Player Farm - Summon Parched Jade Squash"] = {
130032,
},
["Player Farm - Summon Plump Jade Squash"] = {
130033,
},
["Player Farm - Summon Ripe Jade Squash"] = {
130034,
},
["Player Farm - Summon Runty Jade Squash"] = {
130035,
},
["Player Farm - Summon Smothered Jade Squash"] = {
130036,
},
["Player Farm - Summon Tangled Jade Squash"] = {
130037,
},
["Player Farm - Summon Wiggling Jade Squash"] = {
130038,
},
["Player Farm - Summon Wild Jade Squash"] = {
130039,
},
["Coup de pied combo"] = {
130040,
},
["Lavage de yacks"] = {
130041,
},
["Récolte de melon à rayures"] = {
130042,
},
["Récolte de melon à rayures charnu"] = {
130043,
},
["Player Farm - Summon Alluring Striped Melon"] = {
130045,
},
["Player Farm - Summon Bursting Striped Melon"] = {
130046,
},
["Player Farm - Summon Growing Striped Melon"] = {
130047,
},
["Player Farm - Summon Infested Striped Melon"] = {
130048,
},
["Player Farm - Summon Parched Striped Melon"] = {
130049,
},
["Player Farm - Summon Plump Striped Melon"] = {
130050,
},
["Player Farm - Summon Ripe Striped Melon"] = {
130051,
},
["Player Farm - Summon Runty Striped Melon"] = {
130052,
},
["Player Farm - Summon Smothered Striped Melon"] = {
130053,
},
["Player Farm - Summon Tangled Striped Melon"] = {
130054,
},
["Player Farm - Summon Wiggling Striped Melon"] = {
130055,
},
["Player Farm - Summon Wild Striped Melon"] = {
130056,
},
["Terracotta Warrior Despawn Aura"] = {
130067,
},
["Terracotta Warrior Despawn"] = {
130068,
},
["Whirlwind of Blades Despawn Aura"] = {
130070,
},
["Whirlwind of Blades Despawn"] = {
130071,
},
["Fracasse-tonneau ardent"] = {
130073,
131120,
131453,
131664,
131831,
131832,
131833,
},
["Sur le mât d’équilibre"] = {
130074,
130076,
131163,
},
["Thunder King Resurrection 1"] = {
130075,
},
["Carbonisation explosive"] = {
130080,
},
["Casque de plongée d’urgence volé"] = {
130082,
},
["Destruction embrasée"] = {
130083,
418217,
},
["Invocation d’une image"] = {
130085,
135179,
135180,
135181,
135182,
135183,
135184,
135185,
135186,
135187,
135188,
135189,
135190,
},
["Chèvre de monte brune"] = {
130086,
},
["Add Counter"] = {
130090,
},
["Nuage volant rouge"] = {
130092,
},
["Ominous Seedling State"] = {
130093,
},
["Remove Add Counter"] = {
130094,
},
["Player Farm - Summon Ominous Seedling"] = {
130095,
},
["Monk Jab Override Glyph Clearing"] = {
130097,
},
["Image of Visual State"] = {
130101,
},
["Invocation de Anji Clair d’Automne"] = {
130102,
131176,
},
["Flag Quest to See Doors"] = {
130103,
},
["Invocation de Kun Clair d’Automne"] = {
130104,
131175,
},
["Invocation de Sun Cœur de Douceur"] = {
130105,
},
["Tracking Quest Timer Aura"] = {
130106,
},
["Martar Despawn"] = {
130107,
},
["Martar Despawn Aura"] = {
130108,
},
["Récolte d’un navet navrant"] = {
130109,
},
["Player Farm - Summon Terrible Turnip"] = {
130110,
},
["Feverbite Despawn Aura"] = {
130112,
},
["Feverbite Despawn"] = {
130113,
},
["Poigne de la peur"] = {
130115,
},
["Coup de pelle"] = {
130116,
271442,
273604,
},
["Kidnapped Puppies Despawn"] = {
130118,
},
["Kidnapped Puppies Despawn Aura"] = {
130119,
},
["Terreur débridée"] = {
130120,
},
["Pièce porte-bonheur de Scotty"] = {
130121,
},
["Chèvre de monte blanche"] = {
130137,
},
["Chèvre de monte noire"] = {
130138,
},
["Launch Wasps"] = {
130139,
130161,
},
["Récolte d’un arbre à floraison automnale"] = {
130140,
},
["Souffle des sha"] = {
130142,
131027,
131627,
131631,
},
["Player Farm - Summon Autumn Blossom Tree"] = {
130143,
},
["Infester les araignées"] = {
130144,
},
["+10 en cuisine de Pandarie"] = {
130145,
130147,
130704,
},
["Invocation d’une pousse paisible"] = {
130146,
},
["Player Farm - Summon Autumn Blossom Sapling"] = {
130148,
},
["Invocation de maître Désarme"] = {
130152,
},
["Vague de désespoir"] = {
130153,
130292,
130293,
},
["Tranquil Sprout Despawn"] = {
130155,
},
["Tranquil Sprout Despawn Aura"] = {
130156,
},
["Toucher des lucioles"] = {
130159,
},
["Grigri"] = {
130160,
130165,
130166,
130169,
130180,
130182,
140971,
},
["Tir automatique complet"] = {
130163,
130630,
133705,
},
["Autumn Blossom Sapling Visual"] = {
130164,
},
["Spring Blossom Sapling Visual"] = {
130167,
},
["Récolte d’un arbre à floraison printanière"] = {
130168,
},
["Player Farm - Summon Spring Blossom Sapling"] = {
130171,
},
["Player Farm - Summon Spring Blossom Tree"] = {
130172,
},
["Poupée grigri"] = {
130173,
},
["Winter Blossom Sapling Visual"] = {
130174,
},
["Player Farm - Summon Winter Blossom Sapling"] = {
130175,
},
["Player Farm - Summon Winter Blossom Tree"] = {
130176,
},
["Astrochirurgie"] = {
130177,
},
["Toc-Toc ! Qui est là ?"] = {
130178,
},
["Launch Wasp Martyrs"] = {
130179,
},
["Féerique"] = {
130181,
130184,
},
["Rupture de sucre"] = {
130183,
},
["Bistouri"] = {
130185,
},
["Wikky le Serviable"] = {
130186,
130194,
},
["Entaille de lame de scie"] = {
130187,
},
["The Final Power: Area Trigger Jaluu Warning Controller Aura"] = {
130190,
},
["The Final Power: Area Trigger Jaluu Has Wings Talk Controller Aura"] = {
130193,
},
["Helpful Wikky Kill Counter"] = {
130200,
},
["Player Farm - Tool - Cast Sprinkler 1"] = {
130204,
},
["Player Farm - Tool - Cast Sprinkler 2"] = {
130206,
},
["Lancer de grain"] = {
130207,
130208,
130209,
130212,
},
["Hurlement à la mort"] = {
130214,
},
["Quest Invis Detection"] = {
130215,
},
["Player Farm - Summon Tools"] = {
130217,
},
["Charabia incompréhensible"] = {
130218,
},
["Fracasse-genou"] = {
130219,
130220,
},
["Aspect de la bête"] = {
130221,
191384,
},
["Player Farm - Tool - Summon Sprinkler 1"] = {
130222,
},
["Player Farm - Tool - Despawn Sprinkler 1"] = {
130223,
},
["Force Summon Master Disarm"] = {
130224,
},
["Player Farm - Tool - Summon Sprinkler 2"] = {
130225,
},
["Player Farm - Tool - Despawn Sprinkler 2"] = {
130226,
},
["Invoquer Teng Foudre Malt"] = {
130229,
},
["Teng Thundermalt Guardian Aura"] = {
130230,
},
["Test - Summon Goober Personal Vis"] = {
130232,
},
["Cannon Explosion Reversecast"] = {
130233,
},
["Cannon Explosion Trigger"] = {
130234,
},
["Pulse Wave Emitter 1"] = {
130235,
},
["Snow Pile Aggro Trigger"] = {
130236,
},
["Explosion de canon"] = {
130237,
132807,
274338,
276291,
286505,
},
["Pulse Wave Emitter 2"] = {
130240,
},
["Destroy + Destroyed Loop"] = {
130242,
},
["Parade de Rikkitun"] = {
130243,
},
["Player Farm - Criteria Debug - 02 All Infested"] = {
130244,
},
["Player Farm - Criteria Debug - 01 All Parched"] = {
130245,
},
["Barrel Explosion Reversecast"] = {
130246,
},
["Barrel Explosion Trigger"] = {
130247,
},
["Transfert de l’ombre"] = {
130249,
130260,
449021,
472071,
},
["Fuite de bière"] = {
130251,
130255,
},
["Player Farm - Tool - Despawn Pulse Wave Emitter 1"] = {
130252,
},
["Player Farm - Tool - Summon Pulse Wave Emitter 1"] = {
130253,
},
["Player Farm - Tool - Summon Pulse Wave Emitter 2"] = {
130254,
},
["Player Farm - Tool - Despawn Pulse Wave Emitter 2"] = {
130256,
},
["Reverse Cast Ride Vehicle (Seat 2 Alliance, Seat 3 Horde)"] = {
130258,
},
["Doute"] = {
130267,
313189,
329438,
401492,
443438,
448562,
1278214,
},
["Invocation de maître Lescampette"] = {
130270,
},
["Monk Quest Invis"] = {
130271,
},
["Invocation de maître Téhème"] = {
130272,
},
["Invocation de maître Contresort"] = {
130273,
},
["Invocation de maître Etourdissement"] = {
130274,
},
["Invocation de maître Pullem"] = {
130275,
},
["Invocation de maître Roulade"] = {
130276,
},
["Invocation du mât d’équilibre"] = {
130278,
},
["Invocation du mât d’équilibre (ajout)"] = {
130279,
131471,
},
["Elegon Achievement Pulse"] = {
130284,
},
["Purge All Debuffs"] = {
130286,
},
["Tourbillon mélancolique"] = {
130288,
130289,
},
["[DNT] Create Noise Cancelling Zone on Zor'lok"] = {
130296,
},
["Badaboum"] = {
130299,
469824,
},
["Create Bonus Noise Cancelling Area Trigger [DNT]"] = {
130303,
},
["Despawn All Summons (anglers shark quest)"] = {
130304,
},
["MoP: Horde Intro Movie Start Aura"] = {
130305,
},
["Despawn Taylor & Lusshan"] = {
130307,
},
["Sales pattes"] = {
130308,
130313,
},
["Boule de roche"] = {
130310,
},
["Renforcement des flammes"] = {
130317,
130388,
},
["The Mission: Teleport Player"] = {
130321,
},
["Crane Keg"] = {
130322,
},
["Summon Skyfire Gyrocopter"] = {
130323,
},
["Chant d’harmonie"] = {
130325,
},
["Enigme de l’acier"] = {
130326,
},
["Peindre la cible"] = {
130374,
130375,
130376,
130377,
170526,
466882,
},
["Crachat de feu brûlant"] = {
130389,
},
["Chaînes de jaspe"] = {
130395,
130403,
130404,
},
["Fusée torpille"] = {
130396,
130721,
131284,
131458,
133728,
133730,
133941,
157601,
157603,
},
["Aura du Vide"] = {
130397,
163535,
174857,
427555,
451695,
463270,
},
["Spring Bounce"] = {
130398,
},
["Pioche"] = {
130406,
268499,
277865,
370545,
},
["Mystère des brumes"] = {
130407,
},
["MoP: Horde Intro Movie PLAY"] = {
130409,
},
["Invocation de Xhu'daggab"] = {
130410,
131868,
},
["Art of War Movie Aura"] = {
130412,
},
["Lance-fusée de Nazgrim"] = {
130415,
130871,
},
["Cosmetic - HoldRifle and Kneel"] = {
130416,
},
["Entaille et embroche"] = {
130417,
},
["Estoc héroïque"] = {
130418,
135818,
273767,
},
["Grand coup de bouclier"] = {
130419,
},
["Pandaren Balloon Exit Movie"] = {
130420,
132212,
},
["Pandaren Balloon Exit Movie Timer Aura"] = {
130422,
132211,
},
["Push Peak of Serenity Quest"] = {
130425,
130426,
130427,
130428,
130429,
130430,
130431,
131473,
},
["Préparation de potions"] = {
130435,
},
["Réflexion sereine"] = {
130436,
},
["Self-Immolate"] = {
130443,
},
["Sully's Flaregun Effect"] = {
130444,
130545,
},
["War Wagon Explode"] = {
130445,
},
["Summon Gyrocopter Turret"] = {
130446,
},
["Gyrocopter Anti-Bob Aura"] = {
130455,
},
["Runes de Xhu’daggab"] = {
130456,
},
["Runes de diablotin sauvage"] = {
130457,
},
["Explosion de rage"] = {
130464,
130465,
},
["Tournoiement puissant"] = {
130466,
140313,
140314,
229608,
251897,
330417,
346346,
},
["Ivory Starling Cosmetic"] = {
130467,
},
["Lance-fusées de Sully"] = {
130469,
130546,
},
["Morsure incontrôlée"] = {
130478,
},
["Heurt propagé"] = {
130479,
},
["Trigger Explosions Dummy"] = {
130482,
},
["Quilen Statuette Despawn Aura"] = {
130484,
},
["Quilen Statuette Despawn"] = {
130485,
},
["Frappe du bouclier"] = {
130488,
},
["Regard de Ga’trul"] = {
130489,
},
["Cosmetic - Combat Attack Unarmed Variant"] = {
130490,
},
["Cosmetic - Kneel (Force Tier)"] = {
130491,
},
["Tir d’artillerie"] = {
130495,
130496,
130497,
135616,
159135,
168338,
178665,
178666,
180080,
180082,
185649,
185658,
188886,
188896,
188898,
285669,
285670,
285928,
442710,
},
["Invocation du gyrocoptère de Rogers"] = {
130499,
},
["Achievement Passive [DNT]"] = {
130501,
},
["Ship Explosion 1"] = {
130502,
},
["War Wagon Cargo"] = {
130504,
},
["Root with Tinted Freeze"] = {
130508,
},
["Don't Cast On Me"] = {
130509,
},
["War Wagon Barrel Missile"] = {
130511,
},
["War Wagon Drunken Rockets"] = {
130512,
},
["Explosion du bateau"] = {
130513,
139560,
205995,
},
["Explosives Firework 3"] = {
130520,
},
["Coups de hache"] = {
130521,
},
["Supplies Explode Effect"] = {
130523,
},
["Random Player Target"] = {
130526,
},
["Bond dans la mêlée"] = {
130528,
130530,
},
["Mettre le feu à des trucs"] = {
130529,
135453,
},
["Sha Pillar Channel"] = {
130531,
},
["Ship Explosion 2"] = {
130532,
},
["Ship Explosion 3"] = {
130533,
},
["Rapidité d’esprit"] = {
130534,
139794,
193877,
195305,
213540,
213546,
213549,
213552,
213555,
276266,
},
["Create Mogu Rune Green Area Trigger"] = {
130535,
},
["Ship Explosion - Ship 10"] = {
130536,
},
["Ship Explosion - Final"] = {
130537,
},
["Facing Channel Beam"] = {
130538,
},
["Ship Explosion - Ship 11"] = {
130540,
},
["Ship Explosion - Ship 8"] = {
130541,
},
["Ship Explosion - Ship 9"] = {
130542,
},
["Barricade détruite"] = {
130547,
130867,
255598,
315432,
},
["Explosion de bois"] = {
130548,
130556,
137662,
144381,
144382,
238464,
284489,
},
["Summon Barricade Missile Bunny 1"] = {
130553,
130862,
141299,
},
["Summon Barricade Missile Bunny 2"] = {
130554,
130876,
141300,
},
["Tentes en feu"] = {
130555,
},
["Kypari Pillars Channel"] = {
130557,
},
["Summon Barricade Explode Bunny 1"] = {
130558,
130864,
141302,
},
["Explosion de la barricade"] = {
130561,
},
["Explosions rapides de la barricade"] = {
130562,
},
["Porte des munitions"] = {
130563,
172396,
172469,
172581,
},
["Vomi de requin"] = {
130564,
},
["Summoner Distance Despawn"] = {
130569,
},
["Summon Slimy Fish-Getter"] = {
130571,
},
["General Trigger 10 to Spies Leave Actors"] = {
130573,
},
["Force General Trigger 10 to Spies Leave Actors"] = {
130574,
},
["Mantid Summon Visual"] = {
130575,
},
["Mantid Scent Visual"] = {
130576,
},
["Puanteur insupportable"] = {
130577,
407189,
407351,
407426,
407437,
411940,
411947,
411950,
411964,
411965,
411966,
412049,
},
["Summon Barricade Missile Bunny 3"] = {
130579,
130879,
141304,
},
["Summon Barricade Missile Bunny 4"] = {
130580,
130880,
141305,
},
["Summon Barricade Explode Bunny 2"] = {
130581,
130882,
141307,
},
["Immolate - Self"] = {
130585,
},
["Summon Slimy Brewstealer"] = {
130591,
},
["Trigger Barricade Missile Bunnies 1-2"] = {
130605,
130863,
141301,
},
["Trigger Barricade Missile Bunnies 3-4"] = {
130606,
130881,
141306,
},
["[DNT] Injured"] = {
130607,
},
["Valeur des anciens"] = {
130609,
},
["Moine"] = {
130610,
137022,
},
["[DNT] Dummy Heal"] = {
130612,
},
["Brewmaster Vendor Visual Aura"] = {
130619,
},
["Meat Explosion"] = {
130620,
130622,
151953,
151957,
},
["Ga’trul affronté"] = {
130623,
},
["Cercle démoniaque supérieur : téléportation"] = {
130624,
},
["Téléportation de Ga’trul"] = {
130625,
},
["The Right Tool For The Job: Summon Ga'trul"] = {
130626,
},
["The Right Tool For The Job: Summon Rell"] = {
130627,
},
["Assaut du point Garrosh’ar"] = {
130628,
130729,
130797,
},
["Couteau de voile"] = {
130632,
},
["Zipline Leaves"] = {
130633,
},
["Threaten Brewmaster Bo"] = {
130635,
},
["Encumbered Warning"] = {
130638,
},
["J’en ai un gros"] = {
130639,
130640,
},
["Horde Intro Alliance Cannonfire HITS"] = {
130641,
},
["Horde Intro Alliance Cannonfire HITS (VISUAL)"] = {
130642,
},
["The Ook Hook"] = {
130643,
131083,
},
["Dread Spray Marker (Cheng Kang)"] = {
130644,
},
["Dread Spray Marker (Yang Guoshi)"] = {
130645,
},
["Dread Spray Marker (Jinlun Kun)"] = {
130646,
},
["Esprit de vie"] = {
130649,
},
["Esprit de l’eau"] = {
130650,
224204,
},
["Veine du lotus"] = {
130653,
},
["Pierre sournoise contractée"] = {
130655,
},
["Pierre sournoise d’assassin"] = {
130656,
},
["Améthyste impériale d’assassin"] = {
130657,
},
["Améthyste impériale contractée"] = {
130658,
},
["Jinyu: Holding 3 Barrels"] = {
130659,
},
["Jinyu: Holding 2 Barrels"] = {
130660,
},
["Jinyu: Holding 1 Barrel"] = {
130661,
},
["Shredder Anti-Air Fire"] = {
130663,
},
["Filage de soie"] = {
130665,
},
["Béhémoth indiscipliné"] = {
130678,
},
["Cleaning House: Jooga Barrel Aura Anim Kit"] = {
130681,
},
["Epave de gyrocoptère"] = {
130682,
130894,
},
["Wrecked Gyrocopter 2"] = {
130683,
},
["General Trigger 7 to Hisek"] = {
130684,
},
["General Trigger 29 to Hisek"] = {
130685,
},
["Force General Trigger 7 to Kor'ik"] = {
130689,
},
["Force General Trigger 29 to Kor'ik"] = {
130694,
},
["Portail : Rosée-de-Miel"] = {
130696,
},
["General Trigger 11 to Hisek"] = {
130697,
},
["Effet portail : Rosée-de-Miel"] = {
130698,
},
["Force General Trigger 11 to Hisek"] = {
130699,
},
["Aura de violence"] = {
130700,
355841,
355849,
355855,
},
["Influence délétère"] = {
130701,
145075,
},
["Portail : Pao’don"] = {
130702,
},
["Effet portail : Pao’don"] = {
130703,
},
["Voilé"] = {
130706,
205900,
209714,
212229,
212230,
305628,
309353,
312017,
356352,
367512,
367572,
371446,
},
["[DND] Tentacle Pet Movement"] = {
130707,
130708,
130709,
},
["Grillin'"] = {
130713,
},
["Horde Intro Alliance Cannonfire Trails SPECIAL"] = {
130717,
},
["Summon Skyfire Gyrocopter Master, Town South"] = {
130720,
},
["Cadavre de mushan ensanglanté"] = {
130722,
},
["Into the Mists Scene End"] = {
130723,
},
["Saurok Poacher Chop"] = {
130724,
},
["Summon Skyfire Gyrocopter Master, Shredder 1"] = {
130725,
},
["Tentacule de jade"] = {
130726,
},
["Chèvre excitée par le kafa"] = {
130730,
},
["Spyro-Rockets"] = {
130731,
},
["Corrupt Swarmborn"] = {
130744,
},
["Tentative de s’équiper du sac"] = {
130747,
},
["Force exceptionnelle (proportionnel)"] = {
130749,
},
["Pedestal of Hope: Chi-Ji's Teleport for Ghosts"] = {
130751,
},
["Dome Balrissa: Chi-Ji's Teleport for Ghosts"] = {
130752,
},
["Angkhal Pavilion: Chi-Ji's Teleport for Ghosts"] = {
130753,
},
["Cosmetic Gunship Fires"] = {
130755,
},
["Parade supérieure"] = {
130758,
},
["Vénus"] = {
130759,
},
["Kunzen Ritual Cosmetic"] = {
130765,
},
["Brebis bélier"] = {
130769,
371244,
},
["The Mariner's Revenge: Jiao Wounded All"] = {
130771,
},
["Mother Moth Visual"] = {
130776,
},
["Mon œil !"] = {
130785,
},
["Par ici le pantalon !"] = {
130788,
},
["Ping Sully"] = {
130789,
},
["HMC Dummy Effect Periodic Aura A"] = {
130792,
199826,
},
["Summon Skyfire Gyrocopter Master, Town Global"] = {
130794,
},
["Summon Banana Trap"] = {
130802,
},
["The King's Command Movie Aura"] = {
130804,
},
["MoP: Alliance Intro Movie PLAY"] = {
130805,
},
["Summon Ghosts from Urns - Master"] = {
130806,
},
["Cosmetic - HoldRifle and Kneel and Shoot"] = {
130808,
130809,
168048,
},
["Teleport Prep"] = {
130810,
130832,
},
["Cancel Blackout"] = {
130812,
},
["Exploding Barrels - Flying"] = {
130813,
},
["Envoy of the Alliance: Summon Mishka"] = {
130814,
},
["The Cost of War: Summon Rell"] = {
130815,
},
["Exploding Boxes - Flying"] = {
130816,
},
["Exploding Bags - Flying"] = {
130817,
},
["Vous pas prendre !"] = {
130818,
},
["Chapeau stylé"] = {
130819,
130820,
130822,
381716,
381719,
},
["Pourri"] = {
130825,
},
["Explosive Flaregun Effect"] = {
130826,
130873,
},
["Summon Skyfire Gyrocopter Master, Ship 1"] = {
130829,
},
["C’est dégoûtant !"] = {
130830,
},
["Rotten Turnip Explode"] = {
130831,
},
["Téléportation démoniaque"] = {
130833,
130842,
211705,
211706,
221758,
},
["Lancer un seau d'eau - péons"] = {
130835,
},
["Débraillé"] = {
130836,
},
["Soûl"] = {
130838,
},
["Quest - Shado-Pan Finale - Ping - Player is <= 25% Health"] = {
130839,
},
["Quest - Shado-Pan Finale - Ping - Player is <= 50% Health"] = {
130841,
},
["Mascotte à tentacule"] = {
130843,
},
["Summon Skyfire Gyrocopter Master, Ship 2"] = {
130847,
},
["Pluie météorique"] = {
130848,
130849,
130850,
},
["Cosmetic - Warm Hands"] = {
130853,
369922,
},
["Grièvement blessé"] = {
130854,
307887,
},
["Explosives Marker"] = {
130856,
},
["Envoy of the Alliance: Ping Teng 01"] = {
130858,
},
["Envoy of the Alliance: Ping Sunke Khang"] = {
130859,
},
["Skyfire Defense Patrols"] = {
130860,
},
["Permanent Feign Death (Stun, Anim Only)"] = {
130865,
316839,
},
["Envoy of the Alliance: Completion Event"] = {
130866,
},
["Envoy of the Alliance: Summon Daniel"] = {
130868,
},
["Envoy of the Alliance: Summon Stanton"] = {
130869,
},
["Envoy of the Alliance: Carrying Marine 01"] = {
130870,
},
["Envoy of the Alliance: Carrying Marine 02"] = {
130872,
},
["Envoy of the Alliance: Carrying Marine 03"] = {
130874,
},
["Set Rogue Rep"] = {
130877,
},
["Chute de navet"] = {
130878,
},
["Invocation d’un parachute du Brûleciel"] = {
130883,
},
["Summon Barricade Missile Bunny 5"] = {
130884,
},
["Summon Barricade Missile Bunny 6"] = {
130885,
},
["Trigger Barricade Missile Bunnies 5-6"] = {
130886,
},
["Summon Barricade Explode Bunny 3"] = {
130887,
},
["Yack déchaîné"] = {
130895,
},
["Déflagration gangrenée"] = {
130900,
154221,
167092,
174422,
174729,
178837,
181131,
181132,
181134,
181871,
183868,
186820,
193545,
195884,
200582,
209017,
215848,
215849,
217522,
217523,
217524,
217525,
217802,
222156,
229056,
230484,
230487,
236566,
238489,
238490,
239635,
239636,
240381,
241688,
241689,
241690,
241691,
248624,
248626,
249887,
254147,
389277,
},
["Envoy of the Alliance: Ping Stanton"] = {
130901,
},
["Glace apaisante"] = {
130902,
130968,
},
["Envoy of the Alliance: Ping Daniel"] = {
130903,
},
["Envoy of the Alliance: Ping Mishka 01"] = {
130904,
},
["Envoy of the Alliance: Ping Mishka 02"] = {
130905,
},
["Ronger par le doute"] = {
130906,
130910,
130911,
130912,
},
["Envoy of the Alliance: Ping Teng 02"] = {
130907,
},
["Envoy of the Alliance: Ping Sunke Khang 02"] = {
130909,
},
["forcecast"] = {
130921,
},
["make the crane do something"] = {
130922,
},
["Immobilisation"] = {
130924,
130964,
265689,
265690,
265691,
275802,
350569,
350665,
362352,
366704,
394498,
428829,
428854,
428860,
430160,
431769,
437961,
443957,
445628,
472005,
1213157,
1226623,
1241153,
1250253,
1261914,
1263474,
1264171,
1286028,
},
["Rejet"] = {
130925,
1255775,
1255776,
1270528,
1270529,
},
["Envoy of the Alliance: Clean Up"] = {
130927,
},
["Papillonnement"] = {
130928,
130930,
130931,
130934,
},
["Pumpkin Submerge"] = {
130929,
130932,
},
["Démolition des démolisseurs"] = {
130933,
133089,
},
["Porte des démons (téléportation)"] = {
130936,
130943,
130944,
130945,
130946,
130947,
},
["Gunship Crash Movie"] = {
130937,
},
["Griffes de ronce"] = {
130939,
},
["flight"] = {
130941,
},
["Wrathion's Spellcast 02"] = {
130942,
},
["Deselect Self"] = {
130949,
},
["Wrathion's Spellcast 03"] = {
130950,
},
["Summon Alliance Gunship"] = {
130951,
},
["Parachute du Brûleciel"] = {
130952,
185004,
186356,
},
["Ga'trul Phase Shift"] = {
130954,
},
["General Nazgrim Trigger 1"] = {
130959,
},
["Rappelling Rope"] = {
130960,
},
["Summon Alliance Gunship - Exit"] = {
130961,
},
["Invocation de Nazgrim"] = {
130962,
221766,
444252,
454392,
},
["Fils de Galion"] = {
130965,
},
["Dissipation 2"] = {
130967,
},
["Rappelling Rope Aura"] = {
130970,
131992,
},
["Cartouche de poudre"] = {
130973,
130994,
},
["Sha Ground Effect 1"] = {
130974,
},
["Virmen endormi"] = {
130979,
130983,
},
["Cochon heureux"] = {
130984,
},
["Piggy Eat"] = {
130986,
},
["Cochon assoupi"] = {
130990,
},
["Doren Kill Credit"] = {
130992,
},
["Ping Doren"] = {
130993,
},
["Summon Gunship Turret, Left"] = {
130996,
},
["Summon Gunship Turret, Middle"] = {
130997,
},
["Summon Gunship Turret, Right"] = {
130998,
},
["Summon Nazgrim (MASTER)"] = {
131001,
},
["Invocation de Zin"] = {
131006,
},
["Konk Phase Shift"] = {
131008,
},
["Spider Egg Cosmetic"] = {
131009,
},
["Vrilles sha"] = {
131011,
131012,
},
["Éclatement du cocon"] = {
131013,
},
["Cut Scene - Naval Finale"] = {
131014,
},
["Gyrocopter Anim Set, MountFlightRun"] = {
131017,
},
["Gyrocopter Anim Set, MountFlightBackwards"] = {
131018,
},
["Gyrocopter Anim Set, CustomSpell01"] = {
131019,
},
["Gyrocopter Anim Set, Takeoff + MountFlightRun"] = {
131020,
},
["Mort prématurée"] = {
131021,
},
["Invocation d’une jeune tisseuse tisse-écho"] = {
131023,
},
["Gyrocopter Anim Set, Ground"] = {
131025,
},
["Piquants sha"] = {
131031,
131032,
},
["Toxine tisse-écho"] = {
131033,
},
["[DNT] Make Player Vehicle"] = {
131035,
},
["Crocs de braise"] = {
131036,
},
["Vrilles du Vide"] = {
131037,
131038,
131039,
189421,
},
["Permanent Feign Death (Blood Pool and Flies)"] = {
131041,
},
["Challenge Gong"] = {
131042,
},
["Heurt tonitruant"] = {
131043,
139379,
289937,
369703,
},
["Charge sha"] = {
131044,
},
["Player Farm - Harvest Rep"] = {
131047,
},
["Monk Ring"] = {
131048,
},
["Gong utilisable"] = {
131049,
131050,
},
["Allumez le brasero ardent"] = {
131051,
},
["Marque de Korven"] = {
131052,
},
["The Mission Scene - JF"] = {
131057,
},
["The Mission Scene End"] = {
131059,
},
["Création d’une charrue de maître"] = {
131060,
},
["Carry Pandaren Cannon State"] = {
131062,
},
["Tient un vaporisateur à insectes de collection"] = {
131063,
},
["Tient un arrosoir"] = {
131064,
163424,
},
["Tient une charrue"] = {
131065,
},
["Coup de poing de Gros-Bras"] = {
131066,
313795,
339926,
352322,
},
["Injection de toxine"] = {
131067,
131068,
},
["Ruée de bouclier"] = {
131070,
135519,
135521,
204133,
204141,
},
["Réclamer une frappe aérienne"] = {
131071,
131072,
448017,
},
["Feral Spirit Mastery Effect"] = {
131073,
},
["Attaque du gyrocoptère"] = {
131074,
131075,
},
["Tient un parapluie"] = {
131076,
},
["Spirit Detection"] = {
131082,
},
["Souffle glacé"] = {
131084,
386992,
392281,
393327,
},
["Corrosion d’ambre"] = {
131085,
},
["Semer des graines de sorcielle"] = {
131093,
},
["Semer des graines de courge de jade"] = {
131094,
},
["Semer des graines de melon à rayures"] = {
131095,
},
["Doute écrasant"] = {
131097,
131098,
282432,
282437,
287762,
322262,
327474,
336581,
1271463,
},
["Invocation du grand buffle"] = {
131102,
},
["Doute insidieux"] = {
131105,
131106,
131107,
},
["Morsure de requin"] = {
131109,
142293,
223968,
302880,
},
["[DNT] Shark Attack"] = {
131111,
},
["Heurt de tonneau"] = {
131124,
},
["Mousse de bière"] = {
131127,
131143,
131157,
},
["Cosmetic - Parachute Back-Pack"] = {
131129,
},
["Déchirure de griffes"] = {
131130,
400050,
},
["Rétablissement du familier"] = {
131132,
},
["Chen porte un tonneau"] = {
131144,
},
["Proie sanglante"] = {
131145,
},
["Assoiffé de sang"] = {
131147,
135544,
141851,
148655,
173414,
256313,
256315,
311343,
445406,
445407,
445419,
445452,
445909,
445916,
471186,
},
["Brew Bubble Summon Trigger"] = {
131148,
},
["Brew Bubble Summon Effect"] = {
131149,
},
["Ivre de sang"] = {
131150,
193001,
214458,
},
["Marque du guépard"] = {
131151,
},
["Glyphe du guépard"] = {
131152,
},
["Badine"] = {
131154,
265699,
},
["Mount Pole Dummy"] = {
131158,
},
["Brew Bubble Instakill"] = {
131161,
},
["Appel de l’angoisse"] = {
131164,
131167,
387391,
387392,
387393,
},
["Knock on Wood: Force Reaction"] = {
131165,
},
["Epouvantail pandaren"] = {
131171,
},
["Venin horrécaille"] = {
131173,
},
["Force de l’angoisse"] = {
131174,
},
["Section"] = {
131177,
199652,
235964,
247687,
356923,
432585,
1299680,
1299682,
1299684,
1299703,
1301681,
1301690,
1312811,
1312812,
1312815,
},
["Pandaren Scarecrow - Crow"] = {
131178,
},
["Announce Akkokoz Spawn"] = {
131179,
},
["Announce Shoxtik Spawn"] = {
131180,
},
["Announce Terror Spawn"] = {
131181,
},
["Éclats d’ambre"] = {
131182,
131183,
131184,
131185,
131186,
},
["Retirer la culture"] = {
131187,
},
["Tient une pelle"] = {
131188,
},
["Ship Explosion 4"] = {
131189,
},
["Airship Crash 1"] = {
131192,
},
["Summon Doren's Gyrocopter"] = {
131194,
},
["Création d’une pelle abîmée"] = {
131195,
},
["Invocation de Malik"] = {
131196,
131427,
},
["Invocation de Zor’lok"] = {
131197,
},
["Cri de bataille"] = {
131198,
369788,
392334,
405668,
418062,
424419,
426035,
448384,
448399,
1241562,
1275878,
1295161,
},
["Hurlement de la mère de la tanière"] = {
131199,
},
["Feu d'artifice de fleurs de jade"] = {
131200,
131258,
146649,
},
["Cri de Zor’lok"] = {
131201,
},
["Voie du Serpent de jade"] = {
131204,
},
["Voie de la Brune d’Orage"] = {
131205,
},
["Voie des Pandashan"] = {
131206,
210924,
},
["Cosmetic Fire"] = {
131207,
},
["Mélancolique"] = {
131208,
},
["Feu d'artifice de fleurs d’automne"] = {
131210,
131256,
146651,
},
["Engrenage de bricoleur clignotant"] = {
131211,
},
["Engrenage de bricoleur cassé"] = {
131212,
},
["Engrenage de bricoleur précis"] = {
131213,
},
["Engrenage de bricoleur rapide"] = {
131214,
},
["Engrenage de bricoleur rigide"] = {
131215,
},
["Engrenage de bricoleur lisse"] = {
131216,
},
["Engrenage de bricoleur étincelant"] = {
131217,
},
["Engrenage de bricoleur subtil"] = {
131218,
},
["Téléportation zen"] = {
131220,
},
["Voie du roi mogu"] = {
131222,
},
["Runty Visual: Witchberries"] = {
131224,
},
["Voie du Soleil couchant"] = {
131225,
},
["Runty Visual: Striped Melon"] = {
131227,
},
["Voie du Buffle noir"] = {
131228,
},
["Voie de la mitre écarlate"] = {
131229,
},
["Collecter l’eau millénaire"] = {
131230,
},
["Voie de la lame écarlate"] = {
131231,
},
["Voie du nécromancien"] = {
131232,
},
["Dissimulé"] = {
131233,
},
["Dans les ombres"] = {
131235,
176519,
176521,
176522,
176523,
176524,
183666,
183789,
184918,
192428,
192431,
192432,
192434,
192439,
193642,
197414,
245856,
245864,
245871,
320003,
330495,
422965,
},
["Invocation de Kil’ruk"] = {
131236,
},
["Runty Visual: Jade Squash"] = {
131237,
},
["Runty Visual: Enigma Seed"] = {
131238,
},
["Runty Visual: Magebulb"] = {
131239,
},
["Runty Visual: Raptorleaf"] = {
131240,
},
["Runty Visual: Snakeroot"] = {
131242,
},
["Runty Visual: Songbell"] = {
131243,
},
["Runty Visual: Windshear Cactus"] = {
131244,
},
["Voie du compétiteur"] = {
131245,
131246,
131247,
131248,
131249,
131250,
131251,
131252,
131253,
},
["Jade Blossom Channel"] = {
131254,
},
["Appel d’ouvrières"] = {
131257,
368528,
368763,
},
["Téléporté"] = {
131263,
131265,
131277,
},
["Manifestation des ombres"] = {
131266,
131271,
131276,
},
["Essaim d’insectes"] = {
131272,
131273,
131274,
131275,
165154,
182907,
199155,
199157,
201733,
210507,
215169,
247076,
291421,
313988,
313989,
353652,
415462,
},
["Invocation de Gina Griffe de Tourbe"] = {
131280,
},
["Vote 1 Complete"] = {
131281,
},
["Maître des traqueurs"] = {
131283,
},
["Éruption sonore"] = {
131287,
131290,
131292,
},
["Protection contre la mort"] = {
131288,
},
["Gyrocopter Bombing Run Doppleganger"] = {
131291,
},
["Player Farm - Criteria Debug - 03 All Wiggling"] = {
131293,
},
["Player Farm - Criteria Debug - 04 All Alluring"] = {
131294,
},
["Player Farm - Criteria Debug - 05 All Smothered"] = {
131295,
},
["Player Farm - Criteria Debug - 06 All Wild"] = {
131296,
},
["Player Farm - Criteria Debug - 07 All Runty"] = {
131297,
},
["Player Farm - Criteria Debug - 08 All Tangled"] = {
131298,
},
["Player Farm - Criteria Debug - 09 All Bursting"] = {
131299,
},
["Player Farm - Criteria Debug - 10 All Growing"] = {
131300,
},
["Player Farm - Criteria Debug - 11 All Ripe"] = {
131301,
},
["Player Farm - Criteria Debug - 12 All Plump"] = {
131302,
},
["Monk Quest Invis (TEST)"] = {
131304,
},
["Player Farm - Criteria Debug - 00 All Tilled Soil"] = {
131305,
},
["Summon Debug Mob"] = {
131306,
},
["Mini-friandise magique"] = {
131307,
},
["Assailli par le doute"] = {
131308,
131812,
},
["Crachat d’eau"] = {
131315,
},
["Bière renversée"] = {
131316,
},
["Feu d’artifice de l’Alliance"] = {
131317,
171072,
},
["Feu d’artifice de la Horde"] = {
131318,
171073,
},
["Renforcement des lames"] = {
131320,
},
["Vote 3 Complete"] = {
131323,
},
["Déterrer un cadavre"] = {
131325,
},
["Virmen attrapé"] = {
131327,
},
["Faucon des plaines attrapé"] = {
131328,
},
["Cornalaine attrapé"] = {
131330,
},
["Summon Nana Mudclaw"] = {
131332,
},
["Vote 4 Complete"] = {
131334,
},
["Potion de feu de Xaril"] = {
131337,
131340,
},
["Brawl Sound - Alliance, Fight (DNT)"] = {
131338,
},
["Bouts de tissu"] = {
131339,
},
["Priorities - Update Phases/Flag Tracking"] = {
131341,
},
["Priorities - Update Phases/Un-Flag Tracking"] = {
131342,
},
["Potion de soin de Xaril"] = {
131343,
131344,
},
["Meet the Mayor Credit"] = {
131345,
},
["Main du manipulateur"] = {
131346,
},
["Congealed Terror Visual"] = {
131348,
},
["Vote 5 Complete"] = {
131349,
},
["Vote 6 Complete"] = {
131351,
},
["Feux d'artifice de Pandarie"] = {
131353,
},
["Airship Crash 2"] = {
131354,
},
["Poussière de mauvaise herbe enchevêtrée"] = {
131355,
203319,
},
["Terreur figée"] = {
131356,
},
["Invocation de Kai Lin"] = {
131357,
},
["Airship Crash 3"] = {
131358,
},
["General Trigger 7 to Gi-Oh"] = {
131362,
},
["Force General Trigger 7 to Gi-Oh"] = {
131363,
},
["Invocation d’un guide touristique"] = {
131365,
},
["Visite guidée d’initié"] = {
131367,
},
["Invocation de Gina"] = {
131373,
},
["Invocation de Nana"] = {
131374,
},
["Déchaînement de peur"] = {
131375,
},
["Moment de l’histoire"] = {
131378,
433172,
441492,
441793,
451240,
},
["Malédiction de Ga'trul"] = {
131379,
},
["Malédiction de Ga’trul"] = {
131380,
},
["Nazgrim Sha Effects"] = {
131382,
},
["Flaque de phéromones"] = {
131383,
131384,
},
["Pluie de phéromones"] = {
131386,
},
["Répliques"] = {
131388,
131389,
131393,
143712,
157853,
164933,
176237,
176240,
178441,
193167,
193171,
194431,
194432,
210712,
273221,
362025,
369650,
369651,
373500,
375494,
386398,
386400,
395667,
395668,
395669,
1260188,
1260190,
1273067,
1273077,
1273107,
1273108,
1273110,
1275549,
1275550,
1275551,
1276581,
1276583,
1276584,
1276588,
1276811,
1276812,
1276813,
1276817,
1276824,
1276828,
1276829,
1276830,
1276832,
1276833,
1276834,
1276835,
1283255,
1283920,
1299210,
1310500,
1310501,
1313690,
},
["Destin de Ga’trul"] = {
131391,
131392,
},
["Insectes grouillants"] = {
131394,
251730,
251735,
},
["Invocation de Gi Oh"] = {
131396,
131426,
},
["Invocation de Gi Oh près d’Ellie"] = {
131397,
},
["Pose défensive"] = {
131399,
},
["World Generic Dismount/Cancel Shapeshift (Self)"] = {
131403,
},
["Poussière d’herbe tenace"] = {
131405,
},
["Lancer le baril"] = {
131406,
131851,
203574,
1237849,
},
["Pointe d’ambre"] = {
131407,
131408,
},
["Force Cast - Toss Barrel"] = {
131413,
},
["Encroaching Weed Buddy Aura"] = {
131416,
},
["Priorities - Gi-Oh Holding 1 Keg"] = {
131417,
},
["Priorities - Gi-Oh Holding 3 Kegs"] = {
131418,
},
["Priorities - Gi-Oh Holding 5 Kegs"] = {
131419,
},
["Priorities - Quest Credit"] = {
131423,
},
["Coup de haut en bas"] = {
131424,
},
["CKS Area Trigger Dummy Timer Aura, Self"] = {
131425,
131778,
},
["Haine de Voress'thalik"] = {
131428,
},
["Tempête des lames"] = {
131429,
131444,
},
["Priorities - Gi-Oh Holding 2 Kegs"] = {
131433,
},
["Priorities - Gi-Oh Holding 4 Kegs"] = {
131434,
},
["Priorities - Gi-Oh Holding 6 Kegs"] = {
131435,
},
["Ship 1 Explosive Check Stacker"] = {
131439,
},
["Ship 2 Explosive Check Stacker"] = {
131443,
},
["Énergies gangrenées"] = {
131446,
},
["Tempête gangrenée"] = {
131447,
181862,
181863,
187086,
206363,
206558,
206564,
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
242985,
442949,
},
["Abandon \"Priorities\" Clean Up"] = {
131449,
},
["Goûter le nectar"] = {
131450,
},
["The Final Blow: General Trigger to Actors"] = {
131454,
},
["The Final Blow: General Trigger Convo Bunny"] = {
131456,
},
["Priorities - Gi-Oh - Idle Chatter"] = {
131457,
},
["Invocation d’un lys des marais"] = {
131461,
},
["Holding Archery Target"] = {
131462,
},
["Priorities - Completion Trigger"] = {
131463,
},
["Pointe de bouclier en ectofer"] = {
131464,
131465,
131928,
},
["Ping Honeydew Village Actors"] = {
131466,
},
["Ping Taran Zhu Completion Event"] = {
131470,
},
["Capper Boss Jump"] = {
131472,
},
["Claquement de fouet"] = {
131485,
183751,
},
["Attirance"] = {
131486,
187725,
},
["M.A.P.V."] = {
131493,
},
["Player Farm - Initial Critiera Setup"] = {
131494,
},
["Pink Bow Cosmetic"] = {
131495,
},
["Saut sur le mur"] = {
131496,
131497,
},
["Delora Lionheart Healing Phase Ping Area Trigger"] = {
131501,
},
["Korga Strongmane Healing Phase Ping Area Trigger"] = {
131502,
},
["Eauracle"] = {
131503,
143860,
},
["Activateur intrépide"] = {
131504,
},
["Turtle Rumble"] = {
131505,
},
["Shavaxplosion"] = {
131506,
},
["Try To Ride Vehicle"] = {
131507,
},
["Bannissement incontrôlé"] = {
131510,
},
["Piquez comme l’abeille !"] = {
131511,
},
["Debug Mine Cart Speed"] = {
131518,
},
["Etat du rêve doré"] = {
131519,
},
["Potion de folle vitesse"] = {
131520,
},
["Ashyo's Vision: Summon Golden Dream Visual Bunny"] = {
131525,
},
["Alliance Insignia Visual"] = {
131527,
},
["Horde Insignia Visual"] = {
131528,
},
["Sha Shooter Spawn [DNT]"] = {
131531,
},
["Bris de fenêtre"] = {
131533,
},
["Airship Crash 1b"] = {
131535,
},
["Item - Druid PvP Set Balance 4P Bonus"] = {
131536,
},
["Item - Druid PvP Set Feral 4P Bonus"] = {
131537,
},
["The Golden Dream: Ping Yan 01"] = {
131539,
},
["The Golden Dream: Ping Yan 02"] = {
131540,
},
["The Golden Dream: Ping Yan 03"] = {
131541,
},
["Étreinte implacable"] = {
131542,
131547,
136410,
},
["Orbe glacial"] = {
131543,
},
["Éclats glacials"] = {
131545,
131546,
375876,
375877,
375878,
380179,
},
["Orage amélioré"] = {
131549,
},
["Invocation d'orbes glacials"] = {
131550,
},
["Invocation d’un orbe glacial"] = {
131551,
131552,
},
["Éclair de chaleur"] = {
131553,
},
["Arme flamme-givre"] = {
131554,
},
["Égide de marcheur des esprits"] = {
131557,
131558,
378077,
378078,
},
["Colonne de glace"] = {
131559,
},
["Tape et coupe"] = {
131560,
131568,
131569,
131571,
131585,
},
["Dissipation du thé de mana"] = {
131561,
},
["Bonus à la portée de Poings de fureur"] = {
131562,
},
["Kit de bricoleur"] = {
131563,
},
["Intensité des arcanes"] = {
131564,
142978,
375618,
},
["Lancer un couteau empoisonné"] = {
131565,
},
["Item - Priest PvP Set Discipline/Holy 4P Bonus"] = {
131566,
},
["Invocation d’un pilleur de ferme kunzen"] = {
131573,
},
["Hache de Nazgrim"] = {
131579,
},
["Bague de coquillage"] = {
131582,
},
["Invocation du seigneur des pinces"] = {
131583,
},
["Become Tapped by Target (1 dmg) - Current Target"] = {
131586,
},
["Don des profondeurs"] = {
131587,
},
["Sha Twist[DNT]"] = {
131588,
},
["Piqûre"] = {
131589,
143376,
143377,
144276,
144277,
167119,
259408,
260635,
261886,
267545,
270828,
275080,
275171,
316360,
},
["Esprit de l’eau pandaren"] = {
131590,
},
["Cœur du fleuve"] = {
131593,
},
["[DNT] Sha Transform FX Both Weapons (Until Cancelled)"] = {
131598,
},
["Frénésie provoquée par les sha"] = {
131601,
131602,
},
["Éruption d’ambre"] = {
131614,
131620,
131622,
276871,
276930,
276931,
},
["Item - Mage PvP Set 2P Bonus"] = {
131618,
},
["Item - Mage PvP Set 4P Bonus"] = {
131619,
},
["Generic Dummy Aura 2"] = {
131621,
134577,
143823,
},
["Summon Doren"] = {
131625,
},
["Cosmetic Shield"] = {
131628,
131629,
},
["Tempête sonique"] = {
131630,
},
["Item - Warlock PvP Set 2P Bonus"] = {
131632,
},
["Item - Paladin PvP Set Retribution 2P Bonus"] = {
131633,
},
["Croisade"] = {
131634,
384392,
1253598,
},
["Theramore Scene Prevention Aura"] = {
131636,
},
["Corbeaux hargneux"] = {
131637,
131894,
131900,
131951,
131952,
213835,
289738,
289739,
289741,
459759,
459760,
1232993,
},
["Pluie des sha"] = {
131640,
131641,
},
["Force General Trigger to Paratroopers"] = {
131645,
},
["Summon Rogers for Rally Speech"] = {
131647,
},
["Changement de phase de Doren"] = {
131648,
},
["Nazgrim's Axe - Sheathed"] = {
131651,
},
["Violent coup de poing"] = {
131652,
136146,
136147,
},
["Corruption focalisée"] = {
131653,
},
["Joueur"] = {
131658,
},
["Coups de couteau vicieux"] = {
131661,
131662,
},
["Changement de drapeaux"] = {
131663,
},
["Item - Paladin PvP Set Holy 4P Bonus"] = {
131665,
},
["Item - Warrior PvP Set 4P Bonus"] = {
131668,
133277,
},
["Libérer les chiens"] = {
131681,
},
["Rubis primordial"] = {
131686,
},
["Rouge"] = {
131687,
243755,
261129,
309971,
466243,
},
["Jade sauvage"] = {
131688,
},
["Griffe spectrale"] = {
131689,
},
["Onyx vermillon"] = {
131690,
},
["Améthyste impériale"] = {
131691,
},
["Rune des ombres"] = {
131696,
163143,
453744,
},
["Invocation d’un filou lancier avalé"] = {
131709,
},
["Reeltime Strategy: AICast Tug Line 2"] = {
131713,
},
["Reeltime Strategy: AICast Tug Line 3"] = {
131716,
},
["Reeltime Strategy: AICast Tug Line 4"] = {
131719,
},
["Nova de poussière"] = {
131721,
},
["Reeltime Strategy: Summon Jiao Tentacle"] = {
131722,
},
["Reeltime Strategy: Summon Master Angler Ju Lien"] = {
131723,
},
["Justice pour les grenouilles"] = {
131725,
},
["Entaille corrompue"] = {
131726,
135728,
135807,
},
["Reeltime Strategy: Ju Lien's Catch"] = {
131728,
},
["Haine consumante"] = {
131729,
135776,
},
["Reeltime Strategy: Serpent Rod Missile"] = {
131730,
},
["À l’aveuglette"] = {
131733,
131734,
},
["Temps de recharge d’Ecorcefer réduit"] = {
131739,
},
["Reeltime Strategy: Ride Jiao Tentacle"] = {
131741,
},
["Frappe empoisonnée"] = {
131743,
},
["Reeltime Strategy: Summon Jiao Spawn 02"] = {
131746,
},
["Reeltime Strategy: Summon Jiao Spawn 03"] = {
131747,
},
["Reeltime Strategy: Summon Jiao Spawn 04"] = {
131748,
},
["Ten Foot Pole Vehicle Visual"] = {
131750,
},
["Psycho Mantid: Summon Tik vs Kree'zot Bunny"] = {
131751,
},
["Psycho Mantid: Ping Kree'zot 01"] = {
131752,
},
["Psycho Mantid: Ping Kree'zot 02"] = {
131753,
},
["Psycho Mantid: Ping Tik 01"] = {
131754,
},
["The Right Tool for the Right Job: General Trigger to Actors"] = {
131756,
},
["Secrets de la pierre"] = {
131759,
},
["Arc de cercle"] = {
131761,
255288,
1238360,
},
["Frappe à deux mains"] = {
131762,
140112,
},
["Frappe à une main"] = {
131763,
},
["Rapidité féline"] = {
131768,
},
["Bloody Water Cosmetic"] = {
131770,
},
["Divine Hymn"] = {
131773,
},
["Juste un bananier…"] = {
131775,
},
["Œil de serpent"] = {
131776,
},
["Saurok surdimensionné"] = {
131777,
},
["Téléportation du personnage-joueur à Klaxxi'vess"] = {
131779,
},
["Invocation de Kovok le Destructeur"] = {
131780,
},
["Abandon Test Drive"] = {
131782,
},
["Bière-heaume"] = {
131785,
278290,
},
["The Mariner's Revenge: Ping Soggy 01"] = {
131789,
},
["Brûlure de l'ombre"] = {
131792,
},
["The Mariner's Revenge: Ping Soggy 02"] = {
131793,
},
["The Mariner's Revenge: Ping Soggy 03"] = {
131794,
},
["The Mariner's Revenge: Ping Soggy 04"] = {
131795,
},
["The Mariner's Revenge: Ping Soggy 05"] = {
131796,
},
["Water Spout Targeting"] = {
131799,
131802,
},
["The Mariner's Revenge: Summon Jiao Actor"] = {
131805,
},
["Lancer de bière pandarène"] = {
131806,
},
["Despawn Kovok"] = {
131807,
},
["Le harpon qui démange"] = {
131810,
},
["The Mariner's Revenge: Ping Soggy 06 (Completion)"] = {
131811,
},
["Bombe de vent"] = {
131813,
131814,
131830,
131835,
131836,
131842,
},
["The Mariner's Revenge: Jiao Lightning"] = {
131815,
},
["The Mariner's Revenge: Summon Lightning Bunny"] = {
131816,
},
["The Mariner's Revenge: Summon Lightning Bunny 2"] = {
131817,
},
["The Mariner's Revenge: Abandon Boat"] = {
131818,
},
["La bière du singe espiègle"] = {
131819,
},
["Carry Keg"] = {
131820,
},
["Tonneau de bière du singe espiègle"] = {
131821,
},
["Mazu's Bounty: Summon Ju Lien"] = {
131822,
},
["Mazu's Bounty: Summon Ka'roz"] = {
131823,
},
["Mazu's Bounty: Completion"] = {
131824,
},
["Mazu's Bounty: Summon Ka'roz Amber"] = {
131825,
},
["Ka'roz Visual State"] = {
131826,
},
["Mazu's Bounty: Get off me, insolent crabs!"] = {
131827,
},
["Explosion de dynamite"] = {
131838,
133215,
133986,
257863,
279186,
311818,
},
["Paragon Chat Reverse Cast"] = {
131839,
},
["Paragon Chat Ping - Kil'ruk and Ka'roz"] = {
131840,
},
["Paragon Chat - Kil'ruk and Ka'roz"] = {
131841,
},
["Empalé par une lance"] = {
131843,
},
["Empalé par une épée"] = {
131846,
301093,
},
["Engin de guerre"] = {
131847,
},
["Sillage de chaloupe"] = {
131850,
},
["Teng Holding 1 Keg"] = {
131855,
},
["Teng Holding 2 Keg"] = {
131856,
},
["Teng Holding 3 Keg"] = {
131857,
},
["Teng Holding 4 Keg"] = {
131858,
},
["Teng Holding 5 Keg"] = {
131859,
},
["Teng Holding 6 Keg"] = {
131860,
},
["Bombe défensive"] = {
131864,
},
["Peau magnifique"] = {
131865,
},
["Invocation du gyrocoptère de Rell"] = {
131866,
},
["Orc portant un boulet de canon"] = {
131870,
},
["Paragon Chat: Kil'ruk 01"] = {
131872,
},
["Paragon Chat: Kil'ruk 02"] = {
131873,
},
["Paragon Chat: Ka'roz 01"] = {
131874,
},
["Paragon Chat: GT to Kaz'tik"] = {
131875,
},
["Paragon Chat: GT to Rik'kal"] = {
131876,
},
["Paragon Chat: GT to Skeer"] = {
131877,
},
["Paragon Chat: GT to Xaril"] = {
131878,
},
["Paragon Chat: GT to Hisek"] = {
131879,
},
["Paragon Chat: GT to Korven"] = {
131880,
},
["Paragon Chat: GT to Iyyokuk"] = {
131881,
},
["Boit la tasse"] = {
131882,
},
["Paragon Chat Ping - Rik'kal and Skeer"] = {
131884,
},
["Paragon Chat - Rik'kal and Skeer"] = {
131885,
},
["Paragon Chat Ping - Xaril and Hisek"] = {
131886,
},
["Paragon Chat Ping - Kaz'tik and Korven"] = {
131887,
},
["Paragon Chat Ping - Rik'kal and Kaz'tik"] = {
131888,
},
["Paragon Chat Ping - Skeer and Iyyokuk"] = {
131889,
},
["Ping Saurok"] = {
131892,
},
["Paragon Chat - Xaril and Hisek"] = {
131893,
},
["Frappe éventreuse"] = {
131895,
},
["Frappes éventreuses"] = {
131896,
},
["Paragon Chat - Kaz'tik and Korven"] = {
131902,
},
["Kearnen's Sniper Rifle"] = {
131904,
},
["Paragon Chat - Rik'kal and Kaz'tik"] = {
131906,
},
["Fétide"] = {
131909,
328053,
340640,
340645,
340654,
470373,
470376,
1218064,
},
["Courroucé"] = {
131911,
},
["Méchant et en colère"] = {
131913,
},
["Courroucé et puant"] = {
131914,
},
["En colère et courroucé"] = {
131917,
},
["Méchant et puant"] = {
131918,
},
["Méchant, puant, en colère et courroucé"] = {
131920,
},
["Paragon Chat - Skeer and Iyyokuk"] = {
131921,
},
["Châtié"] = {
131924,
},
["[DNT] Shado-pan Jump"] = {
131927,
131937,
131938,
131939,
},
["Points de vaillance +20"] = {
131933,
},
["Points de vaillance +10"] = {
131935,
},
["Points de vaillance +5"] = {
131936,
},
["Jet de bave gluante"] = {
131940,
131941,
},
["Waterspeaker Staff Visual"] = {
131943,
},
["Alliance Intro Cannonfire"] = {
131945,
},
["Force Cast - Dummy to Rocks"] = {
131953,
},
["The Dissector Wakens: Summon Rik'kal"] = {
131958,
},
["The Dissector Wakens: Boss Whisper 1"] = {
131959,
},
["Trigger Force Cast - Summon Kaz'tik"] = {
131964,
},
["Force Cast - Summon Kaz'tik"] = {
131965,
},
["Kaz'tik Summon Kovok Trigger"] = {
131967,
},
["Force Cast - Summon Kovok - Feed or Be Eaten"] = {
131969,
},
["Grâce du vent"] = {
131970,
131971,
131972,
382516,
414607,
414609,
414610,
414614,
414615,
414619,
414627,
},
["Teleport Player to Ji"] = {
131974,
},
["Déclencheur téléportation"] = {
131975,
},
["Ally/Horde Argument Trigger Aura"] = {
131983,
},
["Crachement de toile"] = {
131986,
},
["Summon Feast Visual"] = {
131989,
},
["Mélodie guérisseuse du chanteur"] = {
131990,
},
["Annuler les améliorations"] = {
131997,
338327,
},
["Rossée de l’effroi"] = {
132000,
132007,
},
["Generic Area Trigger Aura"] = {
132001,
},
["Fiery Explosion w/ Projectile"] = {
132002,
133844,
},
["Poussé par le vent"] = {
132019,
235019,
235021,
288329,
288391,
390421,
},
["Become Tapped by Target's Passed GUID (1 dmg) - Current Target"] = {
132033,
},
["Serpent-nuage de rubis fulminant"] = {
132036,
},
["General Trigger 3 to Raccoon"] = {
132038,
},
["Force General Trigger 3 to Raccoon"] = {
132039,
},
["Cancel Lordaeron Cutscene"] = {
132043,
},
["Croissance de Kovok - 5%"] = {
132049,
},
["Croissance de Kovok - 10%"] = {
132050,
},
["Croissance de Kovok - 15%"] = {
132051,
},
["Croissance de Kovok - 20%"] = {
132052,
},
["Croissance de Kovok - 25%"] = {
132053,
},
["Croissance de Kovok - 30%"] = {
132054,
},
["Jump to Combat Spot 02"] = {
132055,
},
["Player Farm - Horde Phase Cast"] = {
132056,
},
["Qobi's Axe Aura DNT"] = {
132057,
},
["Player Farm - Horde Phase 0"] = {
132058,
},
["Player Farm - Horde Phase 1"] = {
132059,
},
["Player Farm - Horde Phase 2"] = {
132060,
},
["Kovok Jump Charge"] = {
132062,
},
["Player Farm - Horde Phase 3"] = {
132063,
},
["Player Farm - Horde Phase 4"] = {
132064,
},
["Player Farm - Horde Phase 5"] = {
132065,
},
["Player Farm - Horde Phase 6"] = {
132066,
},
["Player Farm - Horde Phase 7"] = {
132067,
},
["Player Farm - Horde Phase 8"] = {
132068,
},
["Player Farm - Horde Phase 9"] = {
132069,
},
["Player Farm - Horde Phase 10"] = {
132070,
},
["Player Farm - Horde Phase 11"] = {
132071,
},
["Player Farm - Horde Phase 12"] = {
132072,
},
["Player Farm - Horde Phase 13"] = {
132073,
},
["Player Farm - Horde Phase 14"] = {
132074,
},
["Player Farm - Horde Phase 15"] = {
132075,
},
["Player Farm - Alliance Phase 0"] = {
132076,
},
["Player Farm - Alliance Phase 1"] = {
132077,
},
["Player Farm - Alliance Phase 2"] = {
132078,
},
["Player Farm - Alliance Phase 3"] = {
132079,
},
["Player Farm - Alliance Phase 4"] = {
132080,
},
["Player Farm - Alliance Phase 5"] = {
132081,
},
["Player Farm - Alliance Phase 6"] = {
132082,
},
["Player Farm - Alliance Phase 7"] = {
132083,
},
["Player Farm - Alliance Phase 8"] = {
132084,
},
["Player Farm - Alliance Phase 9"] = {
132085,
},
["Player Farm - Alliance Phase 10"] = {
132086,
},
["Player Farm - Alliance Phase 11"] = {
132087,
},
["Player Farm - Alliance Phase 12"] = {
132088,
},
["Player Farm - Alliance Phase 13"] = {
132089,
},
["Player Farm - Alliance Phase 14"] = {
132090,
},
["Player Farm - Alliance Phase 15"] = {
132091,
},
["Player Farm - Alliance Phase Cast"] = {
132092,
},
["Désespoir figé"] = {
132093,
},
["Congealed Despair Visual"] = {
132094,
},
["Cri de désespoir"] = {
132095,
},
["Silent Assassin - Tracking Aura"] = {
132097,
},
["Recours du lâche"] = {
132098,
},
["Silent Assassin - Forcecast Tracking Aura"] = {
132100,
},
["Silent Assassin Credit"] = {
132101,
},
["Zone Restriction - Redridge"] = {
132108,
},
["Silent Assassin - Tracking Aura - Credit Ready"] = {
132110,
},
["Récupérer le livre"] = {
132111,
},
["[DNT] Clear .EchoLocation on my creator"] = {
132112,
},
["Adjunct Sha Spawn Visual"] = {
132114,
},
["Silent Assassin"] = {
132115,
},
["Phénix pandaren cendré"] = {
132117,
},
["Phénix pandaren émeraude"] = {
132118,
},
["Phénix pandaren pourpre"] = {
132119,
},
["Jump to Combat Spot 01"] = {
132121,
},
["Jump to Combat Spot 03"] = {
132122,
},
["The Rumpus: Count Combatants"] = {
132126,
},
["The Debriefing 01: Credit"] = {
132159,
},
["Generic - Despawn Guardian when Aura Removed from Demon Creator"] = {
132160,
},
["Summon Zin'Jun - Area Aura"] = {
132161,
},
["Abandon - Clean Up All Spawns"] = {
132166,
},
["Airship Crash 1c"] = {
132170,
},
["Feng the Accursed Loot"] = {
132171,
},
["Gara'jal the Spiritbinder Loot"] = {
132172,
},
["Spirit Kings Loot"] = {
132173,
},
["Elegon Loot"] = {
132174,
},
["Will of the Emperor Loot"] = {
132175,
},
["Imperial Vizier Zor'lok Loot"] = {
132176,
},
["Blade Lord Tayak Loot"] = {
132177,
},
["Garalon Loot"] = {
132178,
},
["Wind Lord Mel'jarak Loot"] = {
132179,
},
["Amber-Shaper Un'sok Loot"] = {
132180,
},
["Grand Empress Shek'zeer Loot"] = {
132181,
},
["Protectors of the Endless Loot"] = {
132182,
},
["Tsulong Loot"] = {
132183,
},
["Lei Shi Loot"] = {
132184,
},
["Sha of Fear Loot"] = {
132185,
},
["Protectors of the Endless (Elite) Loot"] = {
132186,
},
["Sha of Anger Loot"] = {
132187,
132336,
},
["Galleon Loot"] = {
132188,
132335,
},
["Feng the Accursed Bonus"] = {
132189,
},
["Gara'jal the Spiritbinder Bonus"] = {
132190,
},
["Spirit Kings Bonus"] = {
132191,
},
["Elegon Bonus"] = {
132192,
},
["Will of the Emperor Bonus"] = {
132193,
},
["Imperial Vizier Zor'lok Bonus"] = {
132194,
},
["Blade Lord Tay'ak Bonus"] = {
132195,
},
["Garalon Bonus"] = {
132196,
},
["Wind Lord Mel'jarak Bonus"] = {
132197,
},
["Amber-Shaper Un'sok Bonus"] = {
132198,
},
["Grand Empress Shek'zeer Bonus"] = {
132199,
},
["Protectors of the Endless Bonus"] = {
132200,
},
["Tsulong Bonus"] = {
132201,
},
["Lei Shi Bonus"] = {
132202,
},
["Sha of Fear Bonus"] = {
132203,
},
["Protectors of the Endless (Elite) Bonus"] = {
132204,
},
["Sha of Anger Bonus"] = {
132205,
},
["Galleon Bonus"] = {
132206,
},
["Airship Crash 1e (aura)"] = {
132207,
},
["Visual Effect: Tree of Life"] = {
132213,
},
["Lorewalker Cho riding Cloud Despawn Ping"] = {
132216,
},
["Ping Zouchin Village Actors"] = {
132217,
},
["A Hit!"] = {
132219,
},
["FX_Uni_Zeppelin_Propeller_Blades_Loop"] = {
132221,
},
["Énergies déstabilisantes"] = {
132222,
},
["FX_AllianceGunship_Idle_Main_Loop"] = {
132223,
},
["FX_Hordegunship_Idle_Loop"] = {
132224,
},
["Déstabilisé"] = {
132226,
},
["Etouffé"] = {
132230,
},
["Kypari Zar Sonar Tower"] = {
132231,
},
["Rayon de focalisation empyrée"] = {
132234,
},
["[DNT] Summon Sonic Rings - 45 Left"] = {
132238,
},
["[DNT] Summon Sonic Rings - 45 Right"] = {
132239,
},
["[DNT] Summon Sonic Rings - 30 Left"] = {
132241,
},
["[DNT] Summon Sonic Rings - 30 Right"] = {
132242,
},
["[DNT] Summon Sonic Rings - 23 Right"] = {
132248,
},
["[DNT] Summon Sonic Rings - 23 Left"] = {
132249,
},
["Création de chlorophylle visqueuse"] = {
132251,
},
["Focalisation liée"] = {
132257,
132258,
},
["Cancel Scene"] = {
132261,
191991,
200644,
},
["Paragon 09-  Force Cast Summon"] = {
132262,
},
["Oblitération"] = {
132275,
187893,
207256,
212497,
227965,
231255,
231257,
254353,
281238,
281327,
350733,
355352,
355357,
356292,
358619,
358622,
358640,
358965,
358966,
358982,
},
["Relique de Guo-Lai"] = {
132278,
},
["Relique du roi-tonnerre"] = {
132279,
},
["Teleport Alliance"] = {
132290,
},
["Inversion de Brûlure de l’ombre"] = {
132292,
132296,
},
["Inversion de Fouet foudroyant"] = {
132293,
132297,
},
["Inversion de Horion des Arcanes"] = {
132294,
132298,
},
["Dummy Nothing"] = {
132304,
132394,
132395,
132396,
132397,
132398,
},
["Old Age and Treachery: Ping Soggy 01"] = {
132309,
},
["Old Age and Treachery: Ping Soggy 02"] = {
132310,
},
["Old Age and Treachery: Ping Soggy 03"] = {
132311,
},
["Old Age and Treachery: Ping Soggy 04"] = {
132312,
},
["Old Age and Treachery: Ping Soggy 05"] = {
132313,
},
["Old Age and Treachery: Ping Soggy 06"] = {
132314,
},
["Old Age and Treachery: Ping Soggy 07"] = {
132315,
},
["Old Age and Treachery: Ping Soggy 08"] = {
132316,
},
["Old Age And Treachery: Completion Event"] = {
132317,
},
["Old Age and Treachery: Ping Soggy 09"] = {
132318,
},
["Old Age and Treachery: Ping Soggy 10"] = {
132320,
},
["Old Age and Treachery: Soggy Reading"] = {
132325,
},
["Cheer Up Yi-Mo Abandon"] = {
132326,
},
["Cancel Ashyo Invis Aura + Trigger Summon"] = {
132330,
},
["Shadow Hopper"] = {
132332,
},
["Cancel Ashyo Invis Aura + Trigger Summon (Vision)"] = {
132333,
},
["Sha Can Awe - Abandon Clean Up"] = {
132337,
},
["Player Farm - Alluring Crop Reset"] = {
132340,
},
["Player Farm - Alluring Crop Reset Script Cast"] = {
132341,
},
["Player Farm - Wiggling Crop Reset"] = {
132343,
},
["Player Farm - Wiggling Crop Reset Script Cast"] = {
132344,
},
["Intelligence augmentée de 500"] = {
132346,
},
["Force augmentée de 500"] = {
132348,
},
["Agilité augmentée de 500"] = {
132349,
},
["FX_JF_SquadronBunny_Flavor"] = {
132350,
},
["Create Scrutiny Replacement"] = {
132351,
},
["Player Farm - Occupied Soil Reset"] = {
132352,
},
["Player Farm - Occupied Soil Reset Script Cast"] = {
132353,
},
["GO_TU_River_Blood_Loop"] = {
132373,
},
["GO_PA_TurtleShrine_01_Spell2_FireLoop"] = {
132376,
},
["GO_PA_TurtleShrine_01_Spell6_EarthLoop"] = {
132377,
},
["GO_PA_TurtleShrine_01_Spell8_AirLoop"] = {
132378,
},
["Cosmetic - Emote Death (Only Seen By Target)"] = {
132381,
},
["Gates of Grim Batol Quest Flagging, Alliance"] = {
132385,
},
["Clear Visit with Lorewalker Cho Quest [INTERNAL ONLY]"] = {
132386,
},
["Cleansing Breath [Do Not Translate]"] = {
132387,
},
["Scène de la bière onirique"] = {
132401,
},
["Force Player to Enter Dream Cutscene [INTERNAL ONLY]"] = {
132426,
},
["What's Mined Is Yours: Summon Foreman Mann Actor"] = {
132427,
},
["Kill Credit to Demon Creator"] = {
132447,
132448,
132449,
132450,
155480,
},
["Chanson du luth solaire"] = {
132452,
},
["Reverse Cast Ride Seat 3 (DEMON CREATOR)[INTERNAL ONLY]"] = {
132470,
},
["Lancer le ballon ovale"] = {
132480,
},
["Renvoi du ballon ovale"] = {
132483,
},
["Summon Transition Cho - Clean Up"] = {
132562,
},
["Coup de pied à la balle"] = {
132563,
1221338,
},
["Renvoi du ballon rond"] = {
132564,
},
["Souffler dans le sifflet de Sombrelune"] = {
132568,
},
["Phalène impérial"] = {
132574,
},
["Invocation de Niuzao, le Buffle noir"] = {
132578,
196729,
331642,
358520,
395267,
},
["Cocon de ver à soie"] = {
132579,
},
["Ver à soie impérial"] = {
132580,
},
["Increased PVP Power (2H PVP Weapon Budget)"] = {
132586,
},
["Summon Rainbow Target"] = {
132601,
},
["Ombrefiel sha"] = {
132602,
},
["Invocation d’arc-en-ciel"] = {
132610,
132615,
258635,
},
["The Dissector Wakens: Rik'kal Guardian Aura"] = {
132611,
},
["Paragon 04 -  Force Cast Summon"] = {
132617,
},
["Portail : Val de l’Éternel printemps"] = {
132620,
132622,
132624,
132626,
},
["Téléportation : val de l’Éternel printemps"] = {
132621,
132627,
},
["Effet portail : Val de l’Éternel printemps"] = {
132623,
132625,
},
["Téléportation dedans"] = {
132629,
193869,
300738,
1230316,
},
["Swarmling Anim Override"] = {
132631,
},
["Téléportation à la sortie"] = {
132632,
142193,
245039,
247349,
248640,
257338,
300621,
389272,
},
["In the Arena (Fight)"] = {
132633,
},
["En file d’attente pour une baston"] = {
132639,
},
["Announcer Control Aura"] = {
132640,
134727,
},
["Reset Forest Hozen to Hated"] = {
132645,
},
["Player Farm - 3am Update"] = {
132654,
},
["Rafale d’éclairs"] = {
132673,
},
["Bouclier d’île"] = {
132675,
},
["Gyrocoptère en train de s’écraser"] = {
132678,
},
["Rayon bouclier"] = {
132685,
132692,
151699,
241023,
265153,
},
["Fail Achievement"] = {
132688,
},
["Fruit pourri"] = {
132689,
132690,
},
["Porte une caisse"] = {
132693,
145619,
162706,
163078,
163941,
163958,
169187,
171187,
171198,
171205,
172990,
173166,
178039,
178182,
184665,
185340,
188220,
189451,
193394,
229996,
237691,
244105,
249661,
261745,
261780,
262247,
262249,
263903,
263908,
264938,
268463,
268843,
268850,
268945,
279671,
280147,
287319,
299076,
313797,
453999,
457128,
457394,
472744,
},
["9e anniversaire de WoW"] = {
132700,
},
["Flaque d’huile"] = {
132701,
},
["Naphte glissant"] = {
132702,
},
["Invocation de brumes figées"] = {
132703,
},
["Horreur rampante"] = {
132704,
},
["Courroux d’Ogudei"] = {
132710,
},
["HaT Bot Combo Point Generator"] = {
132713,
},
["HaT Bot Trigger Buff Spell"] = {
132716,
},
["Champ d’éclairs"] = {
132724,
132731,
136717,
136718,
137376,
137990,
138003,
309747,
378459,
378460,
},
["Reverse Cast Growing Aura"] = {
132727,
},
["Invocation d’huile"] = {
132733,
},
["Orbe de soins"] = {
132742,
132744,
139249,
274151,
354341,
354343,
354344,
354347,
354348,
1241959,
1241961,
1241964,
1241969,
},
["Rituel ancien"] = {
132753,
},
["Trottineur de Sombrelune"] = {
132762,
132783,
132784,
},
["Enclume de forgeron"] = {
132772,
132774,
},
["Lames affûtées"] = {
132775,
272911,
272913,
272916,
383341,
},
["Invocation de balancement de corde"] = {
132776,
132822,
132823,
132949,
132968,
132969,
141133,
142852,
142853,
142854,
142886,
142887,
142888,
},
["Luisant de Sombrelune"] = {
132785,
},
["Sauter à bord"] = {
132786,
},
["Invocation d’un grimpeur à filet"] = {
132787,
},
["Mélange spécial"] = {
132790,
},
["Chasseur de trésors"] = {
132791,
},
["Canon !"] = {
132808,
},
["Orbe d’énergie"] = {
132809,
474308,
474396,
1244531,
},
["Homme-obus"] = {
132811,
132814,
141812,
142450,
142451,
142452,
142464,
},
["Invocation d’un loup rapide"] = {
132813,
},
["Porter des fournitures"] = {
132816,
387871,
},
["Interrupt Passenger 1"] = {
132819,
},
["Coup de balancement de corde"] = {
132824,
},
["Saut de balancement de corde"] = {
132825,
},
["Invocation d’Ogudei"] = {
132826,
},
["Invocation de chaloupe"] = {
132828,
217902,
284776,
},
["Torche de canonnier"] = {
132830,
132831,
},
["Nacelle gobeline"] = {
132933,
},
["Nacelle gobeline accostée"] = {
132934,
},
["Three Quarter Circle Area Trigger"] = {
132937,
},
["Abordage"] = {
132941,
132942,
141438,
211607,
283196,
286328,
289785,
},
["Invocation d’un perroquet"] = {
132944,
},
["Goblin Drill Boss Aura"] = {
132945,
},
["Epée dans une bouche"] = {
132948,
},
["Réinitialisation des temps de recharge"] = {
132953,
134001,
138997,
138998,
},
["Carquois de pioches"] = {
132954,
},
["Puits anti-gravité"] = {
132970,
},
["Voile en feu"] = {
132973,
},
["Amorçage"] = {
132977,
},
["Accuracy Falloff"] = {
132978,
132979,
},
["Bombe !"] = {
132991,
132993,
133923,
133925,
208004,
208006,
412273,
412274,
},
["Invocation d’une bombe de gaz"] = {
132992,
},
["Canons de la halte de la Domination"] = {
132994,
},
["Déploiement de troupe"] = {
132997,
},
["Bombe collante"] = {
132998,
132999,
141674,
153833,
153886,
153889,
153891,
168655,
168659,
168804,
191241,
191244,
220931,
220932,
275704,
275705,
275707,
275727,
391671,
391673,
1214715,
1214716,
1214718,
1214724,
1262390,
1262391,
},
["Largage de gobelin"] = {
133000,
},
["Invocation d’un gardien guérisseur"] = {
133006,
133007,
134595,
134662,
},
["Sac de bombes"] = {
133013,
},
["Invocation de mines instables"] = {
133015,
},
["Mine instable"] = {
133016,
133019,
},
["Protégé par des mines instables"] = {
133018,
},
["Low Hurdle"] = {
133020,
},
["Cerf-volant pandaren de jade"] = {
133023,
},
["Tubercule de célératte"] = {
133024,
},
["Launch Quest: Ancient's Fall (H)"] = {
133025,
},
["Launch Quest: End of an Elder (H)"] = {
133026,
},
["Launch Quest: Colossal Victory (H)"] = {
133027,
},
["Launch Quest: Ancient's Fall (A)"] = {
133028,
},
["Launch Quest: End of an Elder (A)"] = {
133029,
},
["Launch Quest: Colossal Victory (A)"] = {
133030,
},
["Planter un éclat de portail instable"] = {
133036,
},
["Zot !"] = {
133038,
160184,
},
["Player Farm - Summon Unstable Portal Shard"] = {
133039,
},
["Portal Shard Visual"] = {
133041,
},
["Stabiliser l’éclat de portail"] = {
133043,
},
["Player Farm - Unstable Portal Shard Reset"] = {
133044,
},
["Essaim saurok"] = {
133046,
133394,
},
["Invocation d’un piège de stase"] = {
133047,
},
["Piège de stase"] = {
133049,
133051,
133054,
133055,
247637,
247641,
248224,
326271,
326272,
326274,
326275,
326302,
326303,
342920,
362857,
362882,
362883,
362884,
362885,
362892,
362894,
362895,
363687,
364993,
365006,
365014,
403570,
1294835,
1294839,
},
["Carapace colossale"] = {
133058,
133060,
},
["Dégâts explosifs"] = {
133059,
1268661,
},
["Sauver les fournitures de la Horde"] = {
133061,
},
["Briser la carapace"] = {
133064,
1318607,
1318613,
1318618,
},
["Champ de choc"] = {
133065,
133150,
133156,
133159,
160197,
},
["Kit d’ingénieur/sapeur"] = {
133067,
},
["Mélodie assourdissante du chanteur"] = {
133068,
},
["Triple tir"] = {
133083,
},
["Peindre les démolisseurs"] = {
133086,
},
["Démolisseur de la tête de pont « testé »"] = {
133090,
},
["Summon Adds Dummy"] = {
133091,
},
["Send Trigger to Vol'jin"] = {
133092,
},
["Player Farm - Summon Portal Shard"] = {
133094,
},
["Quintuple tir"] = {
133095,
},
["Force Vol'jin Reactions"] = {
133102,
},
["Récolte d’un éclat de portail"] = {
133106,
},
["Création d’un rocher"] = {
133107,
},
["Projectile rocheux pour l’explosion"] = {
133108,
},
["Canon automatique"] = {
133111,
133113,
133114,
133116,
133117,
133148,
133149,
133153,
},
["Jaillissements d’eau"] = {
133121,
221706,
},
["Special Ability Dummy"] = {
133126,
},
["Send Explosion Trigger to Nearby Rocks"] = {
133127,
133894,
},
["Distract-o-matic 9000 - Bone Visual"] = {
133128,
},
["Illusioniste"] = {
133129,
},
["Pris au piège"] = {
133130,
133151,
181701,
225373,
251722,
253564,
272894,
285602,
287203,
287216,
287518,
289182,
305926,
307822,
329173,
330635,
332278,
334589,
346027,
360444,
365193,
},
["Invocation d’un Ancien krasari"] = {
133132,
},
["Player Farm - Summon Stable Portal Shard"] = {
133134,
},
["Pluie de bombes"] = {
133135,
435465,
435468,
435469,
435557,
},
["Mode veille"] = {
133136,
},
["Actif"] = {
133137,
334099,
},
["Player Farm - Reverse Cast Summon Rift Stalker"] = {
133138,
},
["Player Farm - Summon Rift Stalker"] = {
133140,
},
["Healing Device Self Destruct"] = {
133141,
},
["Prise au piège"] = {
133142,
},
["Invocation d’une ancienne grue couronne de sang"] = {
133143,
},
["Distracto-matic 9000"] = {
133144,
},
["Distract-O-Matic 9000 Clean Up"] = {
133145,
},
["Maximum de mana"] = {
133146,
},
["Champ régénérateur"] = {
133147,
},
["Invocation de Pincétau colossal"] = {
133152,
},
["Sauvegarde d’énergie"] = {
133154,
},
["Gnome tué"] = {
133155,
},
["Crachat lépreux"] = {
133157,
},
["Téléportation d’urgence"] = {
133161,
133162,
133264,
304941,
},
["Infiltrer la halte de la Domination"] = {
133163,
},
["Enfouissement vers halte de la Domination"] = {
133164,
},
["Activer l’appareil"] = {
133166,
391240,
},
["Enfouissement"] = {
133168,
133356,
232238,
246863,
248962,
275166,
307349,
386480,
386483,
450155,
463196,
464851,
1213885,
1277032,
1277034,
1285935,
1286033,
1296226,
1306828,
},
["Ultra-tunnelier Mod. V"] = {
133170,
},
["Déplacement résolu"] = {
133171,
},
["Trap Crane Event (H)"] = {
133173,
},
["Trap Tiger Event (H)"] = {
133174,
},
["Wounded Alliance Healing Tracker Proc"] = {
133175,
},
["Trap Crab Event (H)"] = {
133177,
},
["Trap Crane Event (A)"] = {
133178,
},
["Trap Tiger Event (A)"] = {
133179,
},
["Trap Crab Event (A)"] = {
133180,
},
["Invocation du Mécano-siège 4000"] = {
133185,
},
["Mécano-siège 4000"] = {
133186,
},
["Voile de regards"] = {
133192,
},
["Transformation d’œil de sauvegarde"] = {
133193,
},
["Invocation d’Epicus Maximus"] = {
133200,
},
["Cancel Shroud of Eyes Visual"] = {
133201,
},
["Rock à l’état brut"] = {
133202,
133203,
133204,
133205,
},
["Regard maléfique"] = {
133206,
133207,
133208,
133210,
133211,
},
["Barrage de fusées gobelines"] = {
133212,
133223,
133225,
133226,
133228,
133229,
133234,
},
["Rayon d’énergie"] = {
133214,
1216342,
1300375,
},
["Spawn Boss Emote"] = {
133217,
},
["Shroud Down Boss Emote"] = {
133218,
},
["Mines gobelines"] = {
133219,
133220,
133221,
133235,
},
["Destructolaser"] = {
133222,
133232,
133233,
133250,
234780,
1259725,
1259736,
1259780,
},
["Dispositif gobelin"] = {
133227,
},
["Coup terrestre"] = {
133238,
},
["Player Farm - Unstable Portal Shard Complete"] = {
133239,
},
["Player Farm - Unstable Portal Shard Complete Script Cast"] = {
133241,
},
["Player Farm - Unstable Portal Shard Reset Script Cast"] = {
133242,
},
["Player Farm - Unstable Demon Ping"] = {
133243,
},
["Chargement des données du siège"] = {
133244,
},
["Configuration du siège"] = {
133245,
133257,
133301,
133337,
},
["Appeler"] = {
133246,
133258,
238012,
238422,
238526,
448010,
},
["Éclat de portail pour Orgrimmar"] = {
133247,
136259,
},
["Stand Variation 1 Loop"] = {
133252,
},
["Collision"] = {
133254,
133255,
234501,
293544,
293545,
293720,
391353,
431283,
1228292,
1247198,
},
["Remonter"] = {
133256,
253249,
253270,
287293,
290338,
454445,
465120,
465127,
465128,
466715,
469675,
1216089,
},
["Déferlante bleue"] = {
133262,
133263,
1279412,
},
["Éclat de portail pour Hurlevent"] = {
133266,
136258,
},
["Feu des mortiers"] = {
133267,
133358,
133857,
},
["Invocation d'Epicus (hologramme)"] = {
133269,
},
["Summon Charge Target"] = {
133270,
},
["Éclat de portail pour les Pitons-du-Tonnerre"] = {
133271,
136257,
},
["Éclat de portail pour Fossoyeuse"] = {
133272,
136256,
},
["Éclat de portail pour Lune-d’Argent"] = {
133273,
136253,
},
["Éclat de portail pour Forgefer"] = {
133274,
136255,
},
["Éclat de portail pour Darnassus"] = {
133275,
136254,
},
["Éclat de portail pour l’Exodar"] = {
133276,
136252,
},
["Configure Siege - Clean Up"] = {
133280,
},
["Préparation à l’enfouissement"] = {
133281,
},
["Communications de Mekkanivelle"] = {
133283,
},
["Enfouissement terminé"] = {
133284,
},
["Ping Jinyu"] = {
133285,
},
["Tisonniers chauffés"] = {
133286,
133287,
},
["Vilains secrets"] = {
133288,
},
["Flammes de la gloire déchue"] = {
133289,
133292,
},
["Souffle de gloire déchue"] = {
133290,
133310,
133334,
},
["Flammes volatiles"] = {
133294,
133299,
133303,
133430,
133531,
134740,
134744,
},
["Clear Smoke From Queue"] = {
133295,
},
["Frénésie de Riddoh"] = {
133296,
},
["Phylactère"] = {
133297,
140584,
140722,
140812,
206770,
211565,
348787,
348790,
352199,
383101,
384528,
394090,
394125,
394142,
},
["Conséquences du rayon réducteur"] = {
133306,
},
["Harnais de soldat"] = {
133307,
},
["Jinyu Construction Progress"] = {
133311,
},
["Rayon cible"] = {
133316,
},
["Periodic Construction Check"] = {
133317,
133850,
134087,
134568,
135262,
},
["Construction Bar Movement"] = {
133318,
133852,
134088,
134569,
135270,
},
["Poigne d’agonie"] = {
133325,
191030,
1228030,
1228031,
},
["Larguez les bombes"] = {
133329,
},
["Effet de Repousser"] = {
133331,
},
["Explosion ténébreuse"] = {
133332,
443584,
},
["Invocation de Ba-boum"] = {
133340,
133367,
},
["Destin ténébreux"] = {
133341,
},
["Mégasplosion imminente"] = {
133342,
},
["Choc abominable"] = {
133345,
},
["Zone d’ombre"] = {
133346,
133349,
},
["Mort de gardien en terre cuite"] = {
133353,
},
["Rayon désintégrateur photoplasmique"] = {
133357,
133361,
},
["Flammes enragées"] = {
133359,
134543,
134545,
134717,
134718,
},
["Discombobumorphanateur mégafantastique"] = {
133362,
},
["Dynamite électrique"] = {
133363,
133576,
1264968,
},
["Cerf empilable"] = {
133370,
136136,
},
["Invocation d’un cerf empilable"] = {
133371,
},
["Cancel Tenwu Fight Aura"] = {
133374,
},
["Cancel Nurong Fight Aura"] = {
133375,
},
["Cancel Lao-Chin Fight Aura"] = {
133376,
},
["Training Bell Pole Exit Exclusion Aura"] = {
133381,
},
["Bien approvisionné"] = {
133383,
134104,
134474,
134802,
134888,
},
["Insuffler de la puissance"] = {
133384,
},
["Peasant w/ Wood Flee"] = {
133389,
},
["Fleeing Peasant Wood Summon"] = {
133390,
},
["Transformation de tas de bois"] = {
133391,
},
["Well Supplied Bunny Report"] = {
133392,
134108,
134625,
},
["Barils de poudre"] = {
133393,
},
["Explosion de poudre à canon"] = {
133395,
},
["Invocation de cristaux de puissance"] = {
133398,
133399,
133639,
133648,
},
["Souffle de puissance"] = {
133400,
},
["Clear Player Auras"] = {
133401,
},
["Détruire les fournitures de la Horde"] = {
133402,
},
["Fournitures en feu"] = {
133403,
150426,
171861,
},
["Fournitures de la Horde"] = {
133404,
},
["Etincelle mécanique"] = {
133405,
},
["Brûler les fournitures"] = {
133406,
254450,
263846,
},
["Invocation de la Présence de la Grue"] = {
133409,
},
["Présence de la grue"] = {
133410,
},
["Invocation de la Présence du Crabe"] = {
133411,
},
["Présence du crabe"] = {
133412,
},
["Invocation de la Présence du Tigre"] = {
133413,
},
["Présence du tigre"] = {
133414,
},
["Portail instable"] = {
133415,
133417,
133514,
133515,
133516,
133517,
207139,
226797,
255802,
255804,
255805,
464998,
464999,
1272599,
1272601,
1272602,
1272611,
},
["Refresh Purchasable Bonus"] = {
133416,
},
["La fuite du grunt Korkog"] = {
133419,
},
["Téléportation au territoire du Lion"] = {
133420,
},
["Téléportation au camp gobelin"] = {
133421,
},
["Téléportation au Brûleciel"] = {
133422,
},
["Téléportation à la halte de la Domination"] = {
133423,
},
["Projection de goudron"] = {
133424,
},
["Lumière du Gardien"] = {
133426,
},
["Enchant Test Finding Instant Procs"] = {
133429,
},
["Well Fed Bunny Report - JINYU"] = {
133431,
},
["Backpack Visual"] = {
133445,
141258,
189107,
219748,
344606,
},
["Cave Discovery Trigger"] = {
133453,
},
["Water Walking Area Trigger"] = {
133454,
},
["Suprématie de la Horde"] = {
133455,
134956,
},
["Suprématie de l’Alliance"] = {
133456,
134946,
},
["Héros d’Azeroth"] = {
133460,
},
["Destruction de caisse"] = {
133462,
170058,
},
["Fusée explosive"] = {
133463,
},
["Invocation d’un fantôme"] = {
133465,
177813,
229050,
},
["Négation d’aura"] = {
133466,
},
["Vengeance des disparus"] = {
133467,
},
["Puissance des mogu"] = {
133468,
133475,
133869,
138013,
138017,
},
["Holoprojecteur du prince marchand"] = {
133469,
},
["Bonus de rune mogu"] = {
133471,
},
["Puissance des mogu corrompue"] = {
133472,
133477,
134037,
134038,
136265,
},
["Lance-épieu enflammé"] = {
133473,
},
["Impact de lance de flammes"] = {
133474,
},
["Excavatron piraté"] = {
133476,
134130,
},
["Apparition de couvelins corrompus"] = {
133478,
133490,
},
["Le schlingueur d’espion"] = {
133479,
},
["Transform Paratrooper Boss"] = {
133487,
},
["Banquet"] = {
133493,
},
["Jinyu Trap Attack - Boss Emote"] = {
133497,
},
["Sombre protection"] = {
133499,
133500,
263654,
270421,
},
["Wyverne explosive"] = {
133502,
},
["Transformation du parachutiste"] = {
133503,
},
["Peluche wyverne explosive"] = {
133504,
},
["Cocktail molotov de Baille-Fonds"] = {
133505,
},
["Molotov !"] = {
133507,
},
["Barre d’énergie gangrenée"] = {
133509,
},
["Annuler la barre d’énergie gangrenée"] = {
133510,
},
["Fel Infusion: Kill Credit"] = {
133511,
},
["Docks Sentry Point Tracker Aura"] = {
133512,
},
["Test Area Trigger"] = {
133518,
},
["Mercenaire recruté"] = {
133519,
133520,
133521,
133522,
133523,
133524,
133525,
133718,
133719,
133720,
133721,
133722,
133723,
133724,
},
["Inspired Bunny Report"] = {
133526,
133930,
134117,
135420,
},
["Armure volatile"] = {
133527,
133532,
},
["Barracks Floor 2 Sentry Point Tracker Aura"] = {
133528,
},
["Precious Resource: Oil Leak"] = {
133529,
},
["Precious Resource Trigger"] = {
133534,
},
["Placer un factionnaire"] = {
133536,
133543,
133544,
344266,
464277,
},
["Force Cast Attacker Summon"] = {
133537,
},
["Écho de cri de guerre"] = {
133540,
},
["Ruse de vivelame"] = {
133541,
},
["Serment élémentaire de lien"] = {
133545,
},
["Eperon des Vaillants - En flammes"] = {
133546,
},
["L’Insurgé - en feu"] = {
133547,
},
["Remove Mod Aura Vision"] = {
133549,
135487,
136974,
},
["Radius Marker"] = {
133550,
},
["Sabotage de la réserve de poudre"] = {
133552,
},
["Boat Targeting Dummy"] = {
133553,
},
["Periodic Boat Targetting Dummy Trigger"] = {
133554,
},
["Détonation du navire"] = {
133555,
},
["Téléportation au sanctuaire des Deux-Lunes"] = {
133560,
},
["Sha Eruption Targeting"] = {
133561,
133562,
},
["Téléportation au sanctuaire des Sept-Étoiles"] = {
133563,
},
["Téléportation vers Orgrimmar"] = {
133565,
135383,
148032,
148034,
192758,
208517,
473998,
},
["Torch Visual"] = {
133569,
},
["Explosion de plage"] = {
133571,
},
["Recruter un mage"] = {
133574,
133781,
},
["Recruter un paladin"] = {
133575,
133782,
},
["Recruter un prêtre"] = {
133577,
133783,
},
["Incantation forcée de remplir de gangrène"] = {
133578,
},
["Recruter un druide"] = {
133579,
133784,
},
["Recruter un guerrier"] = {
133580,
133785,
},
["Recruter un voleur"] = {
133581,
133786,
},
["Recruter un chaman"] = {
133582,
133787,
},
["Sillage de bateau de guerre"] = {
133583,
},
["Alimentation du portail : Avant-poste de Grilletorpille"] = {
133584,
},
["Alimentation du portail : Orgrimmar"] = {
133585,
},
["Alimentation du portail : Sanctuaire des Deux-Lunes"] = {
133586,
},
["Cast Water Walking on Self"] = {
133589,
},
["Banquet de la halte de la Domination"] = {
133590,
133591,
},
["Sombre parasite"] = {
133597,
},
["Collecte de fer"] = {
133599,
},
["Poignardé"] = {
133600,
252321,
252323,
258898,
258900,
258912,
},
["Durumu Debuff 2A"] = {
133601,
},
["Durumu Debuff 2B"] = {
133602,
},
["Barillet à six coups"] = {
133604,
},
["Gathering Iron - Force Cast"] = {
133605,
},
["Bombe hautement explosive"] = {
133612,
156408,
156409,
198720,
274042,
283870,
283871,
283876,
283899,
},
["Cosmetic - Large Puff Of Smoke"] = {
133616,
},
["Egg Hatch Trigger"] = {
133620,
},
["Apparition d’un couvelin corrompu"] = {
133621,
},
["Trigger Nearby Eggs"] = {
133622,
},
["Tir de précision antiaérien"] = {
133623,
},
["Sniper en alerte"] = {
133624,
},
["Si ça vole, alertez les snipers"] = {
133625,
},
["Runnin' On Empty Trigger Gossip"] = {
133626,
},
["Aura de domination"] = {
133629,
174126,
174128,
},
["Expertise exquise"] = {
133630,
},
["Item - Attacks Proc Mastery"] = {
133631,
146313,
165825,
},
["Travail manuel"] = {
133632,
},
["Trigger JINYU Trap: Master"] = {
133637,
},
["Piège jinyu"] = {
133640,
133641,
133642,
133643,
133644,
133645,
},
["Missile Tracker"] = {
133646,
},
["Reduce Vol'jin Threat"] = {
133647,
},
["Retiens la nuit !"] = {
133649,
133650,
133651,
},
["Crate Visual"] = {
133652,
},
["Trigger Driver to Throw Bomb"] = {
133657,
},
["Invocation d’un véhicule piège-à-bulles"] = {
133659,
},
["Transformation de mare de sang"] = {
133660,
},
["Placeholder Spell"] = {
133665,
133666,
133667,
133668,
133669,
},
["Rais bleus"] = {
133672,
133675,
133677,
133678,
134122,
136119,
139126,
},
["Empreintes de ver à soie"] = {
133673,
133674,
},
["Auto-destruction !"] = {
133679,
},
["Trap Prevention Aura"] = {
133680,
},
["Garde recruté"] = {
133690,
133691,
133692,
133693,
133745,
133746,
133747,
133748,
134400,
134401,
134402,
134403,
203894,
},
["Recruter des gardes"] = {
133695,
133696,
133697,
133698,
134404,
134405,
},
["Summon Ambusher - Precious Resource"] = {
133699,
},
["Summon Ambusher - Runnin' On Empty"] = {
133701,
},
["Invocation de rune mogu"] = {
133706,
},
["Vol'jin Boat Trigger"] = {
133709,
133761,
},
["Impact de feu antiaérien"] = {
133710,
},
["Feu antiaérien"] = {
133711,
},
["Allumer le feu de signal"] = {
133712,
},
["Tuer l’embusqué"] = {
133715,
},
["Banquet du territoire du Lion"] = {
133727,
133791,
},
["Lumière infrarouge"] = {
133731,
133732,
133733,
133734,
134123,
136120,
139128,
},
["Vive lumière"] = {
133737,
133738,
133739,
133740,
134124,
136121,
139129,
260475,
},
["Investigation"] = {
133749,
133750,
272251,
272253,
272254,
},
["Regard dur"] = {
133765,
},
["Entaille artérielle"] = {
133768,
},
["Marker Dummy Aura"] = {
133773,
},
["Rayon de désintégration"] = {
133775,
133776,
133778,
136316,
136317,
136318,
175275,
183653,
183656,
207980,
207981,
310341,
310347,
1215197,
1215226,
1215228,
1215481,
1215488,
1215517,
1215830,
1236979,
},
["Invocation de portail : Brûleciel"] = {
133788,
},
["Invocation de portail : Sanctuaire des Sept-Étoiles"] = {
133789,
},
["Invocation de portail : Hurlevent"] = {
133790,
},
["Regard persistant"] = {
133792,
133793,
134040,
134626,
138467,
140495,
194942,
194945,
194946,
196460,
196502,
196503,
196504,
201395,
201396,
392193,
1215490,
1215494,
1215585,
1296964,
1296965,
},
["Invocation de visages"] = {
133797,
},
["Ping Gnomes"] = {
133799,
},
["Métal lourd"] = {
133800,
134955,
135078,
152517,
152519,
152770,
152772,
189266,
189267,
448416,
},
["Nova de mort"] = {
133804,
318900,
344875,
456346,
1215096,
},
["Brûler une bannière"] = {
133805,
255736,
},
["Déverrouiller le tome"] = {
133806,
},
["Projection de mercure"] = {
133809,
133810,
},
["Explosion de proximité"] = {
133811,
},
["Invocation d’un parachutiste"] = {
133812,
136188,
},
["Invocation de piège à serpent"] = {
133814,
},
["Invocation d’un assistant de Nigaud"] = {
133815,
133862,
},
["Vif-argent"] = {
133816,
197479,
197481,
},
["Coup dévastateur"] = {
133817,
133819,
133820,
356306,
},
["Lancer le bois"] = {
133818,
},
["Stack 'Em High! - Quest Credit"] = {
133821,
},
["Stack 'Em High - Goob Carrying Lumber - 1"] = {
133824,
},
["Cône"] = {
133827,
133828,
133829,
1213927,
},
["Visage Tracker"] = {
133835,
},
["[DND] Wolf Elite Visual"] = {
133836,
},
["Mépris de Hekima"] = {
133837,
142623,
434884,
},
["Stack 'Em High - Goob Carrying Lumber - 2"] = {
133842,
},
["Stack 'Em High - Goob Carrying Lumber - 3"] = {
133846,
},
["Stack 'Em High - Goob Carrying Lumber - 4"] = {
133848,
},
["GNOME Construction Progress"] = {
133849,
},
["Stack 'Em High - Goob Carrying Lumber - 5"] = {
133851,
},
["Stack 'Em High - Goob Carrying Lumber - 6"] = {
133853,
},
["Stack 'Em High - Goob Carrying Lumber - 7"] = {
133854,
},
["Stack 'Em High - Goob Carrying Lumber - 8"] = {
133855,
},
["Stack 'Em High - Goob Carrying Lumber - 9"] = {
133856,
},
["Harden Skin Check"] = {
133861,
},
["Abandon \"Stack 'Em High\" Clean Up"] = {
133863,
},
["\"Stack 'Em High\" - Completion Trigger"] = {
133864,
},
["Harden Skin Cancel"] = {
133865,
},
["Well Fed Bunny Report - GNOME"] = {
133866,
},
["Stack 'Em High - Completion Trigger"] = {
133867,
},
["Force Cast - Stack 'Em High - Completion Trigger"] = {
133868,
},
["Stack 'Em High - Completion Trigger to Trixel"] = {
133871,
},
["Force Cast - Stack 'Em High - Completion Trigger to Quickchop"] = {
133872,
},
["Lumber Collection Tracking Complete"] = {
133873,
},
["Bien huilé"] = {
133876,
135075,
},
["Well Lubricated Bunny Report"] = {
133877,
},
["Collecte d’huile de serpent"] = {
133878,
},
["Rat infect élégant"] = {
133881,
},
["Mécanoblaster gnome"] = {
133882,
133885,
133886,
133934,
133935,
},
["Navire en flammes"] = {
133884,
222247,
},
["Champ protecteur"] = {
133890,
285339,
303048,
331315,
331322,
331344,
},
["Feux de la fureur"] = {
133893,
},
["Poussière d’ouvrage"] = {
133906,
},
["Transformation du gadget"] = {
133907,
},
["Activateur de bombe de gaz"] = {
133914,
},
["Invocation de point d’approvisionnement de l’Alliance"] = {
133921,
},
["Des bombes !"] = {
133922,
},
["Gnome Trap Attack - Boss Emote"] = {
133924,
},
["Gobelin portant du bois"] = {
133927,
},
["Déploiement du robot-bombe"] = {
133932,
},
["Si sournois"] = {
133936,
},
["« Nouvelles » jumelles à infrarouges « améliorées »"] = {
133937,
133938,
},
["Souffle de pierre furieux"] = {
133939,
133946,
},
["Remove Goggles Aura"] = {
133940,
},
["Trigger GNOME Trap: Master"] = {
133947,
},
["Piège GNOME"] = {
133948,
133949,
133950,
133951,
133952,
133953,
},
["Télécommande universelle détonante"] = {
133955,
},
["Jacassé"] = {
133956,
},
["Explosion d’orc"] = {
133959,
},
["Court-circuit !"] = {
133961,
},
["Force Cast - Explode the Machine"] = {
133962,
},
["Changement d’arme"] = {
133966,
},
["Hériter de la liste de menace du véhicule"] = {
133967,
},
["Bombardier"] = {
133968,
277255,
389880,
459859,
1311963,
},
["Blocage de carapace"] = {
133971,
140054,
},
["Goremaw Spawned - Boss Emote"] = {
133972,
},
["Morian Spawned - Boss Emote"] = {
133973,
},
["Carapace tournoyante"] = {
133974,
134011,
140443,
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
["Enchaînement de jade"] = {
133976,
},
["Soldier Area Trigger"] = {
133978,
},
["Amorce explosive"] = {
133979,
},
["Explosion d’amorce"] = {
133980,
},
["Toucher purificateur"] = {
133985,
},
["Undo Sha Transform FX Right Arm"] = {
133987,
},
["Menace envers tous les personnages-joueurs"] = {
133988,
391639,
},
["Undo Sha Transform FX Left Arm"] = {
133995,
},
["Vous n’avez pas l’air trop bien…"] = {
133996,
},
["Incendier le chariot"] = {
133999,
},
["Varian Interact Spell"] = {
134009,
},
["Souvenir d’Ombrelune"] = {
134013,
140217,
},
["Summon Dark Spawn"] = {
134014,
},
["Jinyu Trap COMPLETION SPELL"] = {
134015,
},
["Gnome Trap COMPLETION SPELL"] = {
134016,
},
["Pandaren Trap COMPLETION SPELL"] = {
134017,
},
["Night Elf Trap COMPLETION SPELL"] = {
134018,
},
["Dwarf Trap COMPLETION SPELL"] = {
134019,
},
["Human Trap COMPLETION SPELL"] = {
134020,
},
["Bombardement aérien"] = {
134021,
338695,
338696,
338697,
440263,
440283,
},
["Mortar Controller Aura"] = {
134022,
},
["Souvenir des Tranchantes"] = {
134023,
140216,
},
["Pierre de foyer de Vol’jin"] = {
134026,
},
["Invocation de chauve-souris"] = {
134027,
252163,
},
["Regard"] = {
134029,
195503,
1288302,
1288304,
1288305,
1288306,
1288325,
1291023,
1291024,
1293294,
1293312,
},
["Frapper la carapace"] = {
134030,
134031,
134073,
},
["Robustesse liquide"] = {
134033,
},
["Souvenir de Raz-de-Néant"] = {
134039,
140215,
},
["The Might of the Warchief: Gro'tash Kill Credit"] = {
134041,
},
["The Might of the Warchief: Trigger Garrosh - Gro'tash Found"] = {
134042,
},
["The Might of the Warchief: Trigger Garrosh - Grizzle Found"] = {
134043,
},
["Rage du breuvage"] = {
134045,
},
["Invocation d’une protection de la Tempête"] = {
134047,
},
["Conduire la tempête"] = {
134048,
},
["The Might of the Warchief: Grizzle Kill Credit"] = {
134049,
},
["Vitesse du breuvage"] = {
134050,
},
["Forcecast Ride the Tempest"] = {
134051,
},
["Défense du breuvage"] = {
134052,
},
["Envahisseur de Darnassus"] = {
134053,
},
["The Horde is Family - Abandon"] = {
134054,
134669,
},
["Charme-portail des Saccage-Soleil"] = {
134055,
},
["Ping Dwarves"] = {
134063,
},
["The Might of the Warchief: Summon Garrosh Guardian"] = {
134064,
},
["Hydra Boss Status Checker"] = {
134065,
},
["The Might of the Warchief: Trigger Gro'tash Salute"] = {
134067,
},
["The Might of the Warchief: Trigger Grizzle 01"] = {
134068,
},
["The Might of the Warchief: Trigger Grizzle 02"] = {
134069,
},
["Tête morte"] = {
134072,
134095,
},
["Phase de vol des cloches"] = {
134074,
},
["Téléportation rapide"] = {
134075,
},
["Darnassus Invasion: Credit"] = {
134076,
},
["Acupuncture"] = {
134077,
},
["The Might of the Warchief: Summon Garrosh Guardian Nearby"] = {
134078,
},
["Horde Safety Bubble Phase"] = {
134079,
},
["Voir acupuncture"] = {
134081,
},
["Domination Point: Horde Landing Cinematic [UNUSED]"] = {
134082,
},
["Domination Point: Teleport and Phase Update"] = {
134083,
},
["Liaison spirituelle"] = {
134084,
263141,
},
["Cosmetic - Crystalsong Sparkles (1.25)"] = {
134085,
},
["Dwarf Construction Progress"] = {
134086,
},
["Meet the Scout: Garrosh Lands"] = {
134089,
136170,
},
["Heurt de carapace"] = {
134091,
134092,
136431,
},
["Réserve de nourriture"] = {
134093,
},
["La résolution du problème"] = {
134096,
},
["Well Fed Bunny Report - DWARF"] = {
134097,
},
["Détruire le cuissot charnu"] = {
134098,
},
["Détruire les rations de combat"] = {
134100,
},
["Réserve de bois"] = {
134103,
},
["Détruire les racines friables"] = {
134105,
},
["Pulsation détectée"] = {
134109,
},
["Recherche d’intrus"] = {
134110,
},
["Aura de mort de piège à bulles"] = {
134114,
},
["Dwarf Trap Attack - Boss Emote"] = {
134115,
},
["Shield Channel Point State"] = {
134121,
},
["Commission du territoire du Lion"] = {
134125,
},
["Commission de la halte de la Domination"] = {
134126,
},
["Combattant de la Horde"] = {
134127,
},
["Combattant de l’Alliance"] = {
134128,
},
["Bannières de la Horde"] = {
134131,
134141,
},
["Caisse de rongeurs"] = {
134132,
134137,
134142,
134148,
},
["Obélisque de tromperie"] = {
134133,
134138,
134143,
134149,
},
["Autel de vision télépathique"] = {
134134,
134139,
134144,
134150,
},
["Excavatrons piratés"] = {
134135,
134140,
134146,
134151,
},
["Bannières de l’Alliance"] = {
134136,
134147,
},
["Téléportation de véhicule aérien"] = {
134152,
},
["Réserve de munitions"] = {
134153,
267561,
},
["Chargé pour résister"] = {
134155,
134160,
134479,
},
["Détruire le boulet de canon intact"] = {
134161,
},
["Loaded for Bear Bunny Report"] = {
134162,
},
["Téléportation de bateau"] = {
134163,
361030,
387780,
},
["Tir de chapelet"] = {
134164,
},
["Sauvage"] = {
134165,
134166,
134167,
134168,
134184,
134185,
134213,
134215,
137750,
137751,
137752,
137753,
166917,
166918,
207872,
},
["Désintégration"] = {
134169,
146406,
166002,
229151,
229153,
229933,
250443,
285060,
347308,
350408,
352833,
356995,
362056,
362355,
362357,
364978,
364979,
366738,
366739,
369093,
369503,
369694,
369787,
369802,
369819,
369841,
369842,
376852,
377214,
387189,
401718,
401801,
405391,
405392,
405413,
405423,
405457,
424128,
430825,
1236949,
1239288,
1251649,
1264151,
1264159,
1264196,
},
["Volley Effect"] = {
134170,
},
["Invocation de la tête de feu principale"] = {
134176,
},
["Invocation de la tête de givre principale"] = {
134177,
},
["Invocation de la tête empoisonnée principale"] = {
134178,
},
["Invocation de la tête arcanique principale"] = {
134179,
},
["Admirez le breuvage métallique !"] = {
134180,
},
["Mine de mana saccage-soleil"] = {
134181,
},
["Create Sunreaver Mana Mine Area Trigger"] = {
134182,
},
["Sunreaver Mana Mine Poke Trigger"] = {
134183,
},
["Coup de pied du singe volant"] = {
134187,
},
["Emplacement de tête réservé"] = {
134189,
},
["Trigger DWARF Trap: Master"] = {
134190,
},
["Piège NAIN"] = {
134191,
134192,
134193,
134194,
134195,
134196,
},
["Déplacement de tête"] = {
134197,
},
["Ping Cannon 01"] = {
134198,
},
["Ping Cannon 02"] = {
134199,
},
["Ping Cannon 03"] = {
134200,
},
["Ping Cannon 00"] = {
134201,
},
["Confiance des Cendrelangues"] = {
134206,
},
["Invocation d’un fragment d’âme affamée"] = {
134207,
},
["Faille de l’âme"] = {
134208,
},
["Souvenir du reliquaire"] = {
134210,
},
["Spawn the Reliquary"] = {
134211,
},
["Flux de mana"] = {
134212,
},
["Deaggro > 60yds"] = {
134218,
153565,
},
["Avant de la tête"] = {
134221,
},
["Hopping Gost Summon Visuals"] = {
134226,
},
["Invocation d’un fantôme sautillant"] = {
134227,
},
["Kill Credit: Anduin Escort"] = {
134228,
},
["Libération de l’esprit"] = {
134229,
257922,
257923,
257924,
262189,
},
["Despawn Spirit Summon Bunnies"] = {
134231,
},
["Pré-lancement de rayon bleu"] = {
134236,
},
["Death Beam Visual"] = {
134238,
136217,
},
["Fureur de Meng Do"] = {
134240,
},
["Clairvoyance de Gen Li"] = {
134241,
},
["Jalousie du champion"] = {
134242,
},
["Téléportation sauvage"] = {
134243,
},
["Set Health Relative to Master"] = {
134246,
},
["Balayage tonitruant"] = {
134249,
},
["Collision insensée"] = {
134250,
134478,
},
["Déferlante d’ombre"] = {
134251,
134260,
158819,
158821,
179524,
179525,
179527,
183164,
183165,
185046,
185047,
185048,
185059,
190817,
190819,
197783,
199915,
199916,
199917,
199918,
201120,
201121,
201920,
224177,
227383,
227384,
260306,
260308,
260310,
260311,
260313,
262903,
262904,
263108,
263109,
263110,
275410,
277233,
277235,
277540,
277545,
277584,
277585,
277586,
284411,
284412,
288894,
288896,
288897,
288898,
293776,
293777,
294220,
294221,
294224,
296972,
296974,
296975,
308466,
308467,
310124,
312682,
312683,
312684,
312687,
312688,
314754,
314755,
314759,
329606,
361441,
361987,
425364,
1240715,
1240716,
1240719,
1240728,
1240729,
1240731,
1256530,
1256533,
1259126,
},
["Saut vers la cible"] = {
134253,
140361,
140575,
},
["Invocation du maître brasseur métallique"] = {
134254,
},
["Poisseux"] = {
134255,
134256,
138309,
153413,
228650,
325994,
326437,
445811,
},
["Invocation d’un bassin d’alimentation"] = {
134259,
139020,
139285,
139286,
140578,
},
["Sentir la saveur"] = {
134261,
134262,
},
["Tonneau de Fraternité"] = {
134263,
},
["Test Current Location"] = {
134264,
},
["Coup de poing de monture hozen"] = {
134275,
},
["Kill Credit: The Monkey King"] = {
134276,
},
["Détruire tout le butin pillé"] = {
134278,
},
["Évaluation"] = {
134280,
418456,
},
["Parfum odorant"] = {
134281,
},
["Piètre eau de Cologne"] = {
134282,
},
["Rubis coûteux"] = {
134283,
},
["Saphir étincelant"] = {
134284,
},
["Chaton en jade"] = {
134285,
},
["Collier de rubis"] = {
134286,
},
["Collier en pierre de sort"] = {
134287,
},
["Anneau à diamants"] = {
134288,
137372,
},
["Anneau de rubis"] = {
134289,
},
["Anneau d’or"] = {
134290,
},
["Petit tas de pièces d’or"] = {
134291,
},
["Grand tas de pièces d’or"] = {
134292,
},
["Coupe dorée"] = {
134293,
},
["Statue haut-elfe"] = {
134294,
},
["Potion dorée"] = {
134295,
},
["Assiette en or"] = {
134296,
},
["Fil"] = {
134297,
443011,
},
["Bijoux de famille"] = {
134298,
},
["Portrait ornementé"] = {
134300,
},
["Liens de corde"] = {
134301,
172125,
},
["Bouclier orc ancien"] = {
134302,
},
["Lame runique"] = {
134303,
256921,
256922,
337680,
338469,
},
["Ping My Summoner"] = {
134317,
},
["Pillage !"] = {
134323,
},
["Incubé"] = {
134335,
134347,
},
["Faire tomber les plumes"] = {
134338,
140016,
},
["Ailes dédaléennes"] = {
134339,
140014,
},
["Interrompu"] = {
134340,
},
["Sol glacial"] = {
134341,
134694,
139875,
139877,
139909,
139922,
216310,
372053,
372055,
372545,
374466,
385169,
388175,
394783,
395317,
},
["Confiance d’Akama"] = {
134342,
},
["Globule d'acide"] = {
134343,
134344,
252498,
},
["Spawn - Ride Demon Creator Vehicle"] = {
134348,
},
["Bombe du Néant"] = {
134349,
134350,
134351,
134373,
},
["Golem céleste"] = {
134359,
139192,
},
["Chute de pierres"] = {
134364,
134365,
134475,
134476,
134539,
134849,
134915,
140431,
141461,
141463,
163897,
163900,
199458,
199460,
208294,
208295,
295465,
295469,
295534,
302971,
441798,
441799,
442092,
442102,
442103,
442116,
442166,
462947,
462948,
462949,
463890,
463892,
463893,
463896,
1219236,
1279809,
},
["Griffure de serres"] = {
134366,
163716,
203800,
251176,
259374,
264681,
270331,
271145,
311109,
317077,
330815,
331045,
331072,
340016,
384366,
1232354,
1264398,
},
["Ponte d’un œuf"] = {
134367,
255505,
340188,
},
["Courant descendant"] = {
134370,
199345,
199348,
199351,
214340,
214342,
215024,
220855,
396012,
396014,
396015,
},
["Dwarf Trap Complete - Boss Emote"] = {
134371,
},
["Amorce"] = {
134374,
},
["Croassement"] = {
134375,
138923,
138926,
152360,
311130,
311131,
311132,
},
["Plumes"] = {
134380,
134381,
138052,
138620,
138638,
138639,
138650,
140801,
140934,
158540,
158542,
158564,
158567,
286474,
302954,
311110,
311112,
311117,
330699,
330702,
},
["Magnat du pétrole"] = {
134382,
},
["Ordre du mogu"] = {
134383,
134934,
},
["Soufflante de Galapiat"] = {
134384,
},
["Soufflante de Galapiat - Invocation"] = {
134386,
},
["Soufflante"] = {
134387,
},
["Horde Exit Plane Teleport"] = {
134388,
},
["Braise"] = {
134389,
134390,
134391,
},
["Traînée de gelée"] = {
134397,
134398,
142466,
196237,
196238,
320305,
344001,
363080,
363084,
363194,
364004,
399692,
441855,
441856,
446252,
446253,
474153,
474154,
474155,
1217746,
1246981,
},
["Cinder Trigger"] = {
134406,
134629,
},
["Ray of Frost Trigger"] = {
134407,
134630,
},
["Acid Rain Trigger"] = {
134408,
134631,
},
["Nether Bomb Trigger"] = {
134409,
134632,
},
["Permanent Feign Death (Death Var 1 Anim Kit + Stun)"] = {
134413,
},
["Radula abrasive"] = {
134414,
},
["Jade fracassé"] = {
134416,
},
["Libérer le roi-singe"] = {
134417,
134418,
},
["Marque du chasseur verte"] = {
134419,
},
["Combattre le seigneur de guerre de jade"] = {
134420,
},
["Coquille d’escargot"] = {
134434,
},
["Invocation de Genn Grisetête"] = {
134435,
197648,
},
["Invocation du long-voyant Nobundo"] = {
134436,
217895,
},
["Invocation de Tyrande Murmevent"] = {
134437,
},
["Invocation de Jaina Portvaillant"] = {
134438,
},
["Force Cast Summon Farseer Nobundo"] = {
134441,
},
["Force Cast Summon Genn Greymane"] = {
134442,
},
["Force Cast Summon Jaina Proudmoore"] = {
134443,
},
["Force Cast Summon Tyrande Whisperwind"] = {
134444,
},
["Force Cast Summon Sha"] = {
134445,
},
["Rejeton de lave"] = {
134446,
},
["Pierre de combat élémentaire sans défaut"] = {
134448,
},
["Destin changeant"] = {
134452,
},
["Invocation du roi Varian"] = {
134468,
},
["Force Cast Summon King Varian"] = {
134469,
},
["Luciféroce"] = {
134470,
134472,
139536,
},
["Ping Pandaren"] = {
134471,
},
["Abandon Heart Of The Alliance"] = {
134480,
},
["Corpse Spider Spawn"] = {
134481,
},
["Pierre de combat bestiale sans défaut"] = {
134482,
},
["Corpse Spider Web Spawn"] = {
134483,
},
["Pierre de combat de bestiole sans défaut"] = {
134484,
},
["Pierre de combat aérienne sans défaut"] = {
134486,
},
["Pierre de combat magique sans défaut"] = {
134487,
},
["Pierre de combat aquatique sans défaut"] = {
134488,
},
["Pierre de combat mécanique sans défaut"] = {
134489,
},
["Pierre de combat morte-vivante sans défaut"] = {
134490,
},
["Pierre de combat humanoïde sans défaut"] = {
134491,
},
["Pierre de combat draconique sans défaut"] = {
134492,
},
["Complete Heart Of The Alliance"] = {
134493,
},
["Pierre de combat élémentaire polie"] = {
134494,
},
["Pierre de combat bestiale polie"] = {
134495,
},
["Pierre de combat polie"] = {
134496,
},
["Pierre de combat aérienne polie"] = {
134497,
},
["Pierre de combat magique polie"] = {
134498,
},
["Pierre de combat aquatique polie"] = {
134499,
},
["Tête récemment lancée"] = {
134500,
},
["Pierre de combat mécanique polie"] = {
134501,
},
["Pierre de combat morte-vivante polie"] = {
134502,
},
["Pierre de combat humanoïde polie"] = {
134503,
},
["Pierre de combat draconique polie"] = {
134504,
},
["Head Trigger Cast"] = {
134507,
},
["Pierre de combat aquatique parfaite"] = {
134508,
},
["Stase sha"] = {
134511,
},
["Pierre de combat bestiale parfaite"] = {
134512,
},
["Générateur de sha"] = {
134513,
},
["Pierre de combat de bestiole parfaite"] = {
134514,
},
["Pierre de combat draconique parfaite"] = {
134515,
},
["Pierre de combat élémentaire parfaite"] = {
134516,
},
["Pierre de combat aérienne parfaite"] = {
134517,
},
["Pierre de combat humanoïde parfaite"] = {
134518,
},
["Pierre de combat magique parfaite"] = {
134519,
},
["Pierre de combat mécanique parfaite"] = {
134520,
},
["Pierre de combat morte-vivante parfaite"] = {
134521,
},
["Look qui tue"] = {
134522,
222256,
394011,
},
["Ambient Corpse Spider Spawn"] = {
134523,
},
["Ambient Corpse Anchor Spawn"] = {
134529,
218079,
},
["Emotions pures"] = {
134533,
},
["Esprit enragé"] = {
134534,
},
["Swish"] = {
134536,
142753,
229141,
},
["Chaton de braise"] = {
134538,
},
["Mucus acide"] = {
134540,
},
["Marqueur de bombe"] = {
134541,
},
["Cri de guerre de Hurlenfer"] = {
134542,
},
["Ruins Portal Click"] = {
134550,
},
["Spawn Conversation Stalker"] = {
134553,
134575,
135777,
},
["Party Trigger"] = {
134557,
},
["Musique du Bling-o-tron"] = {
134558,
134559,
},
["Summon Lor'themar Speech"] = {
134560,
},
["Cancel Lor'themar Speech"] = {
134561,
},
["Sparkrocket Portal Click"] = {
134562,
},
["Bourse de bastonneur"] = {
134565,
},
["Bourse de bastonneur rebondie"] = {
134566,
},
["Pandaren Construction Progress"] = {
134567,
},
["Palefroi des vents"] = {
134573,
},
["Souvenir du sommet"] = {
134574,
},
["Icewall Spawn Spell"] = {
134576,
137361,
},
["Lion's Landing Defense Skybox"] = {
134578,
},
["Traqueur de distance"] = {
134579,
},
["5.1 Intro Quest - Horde"] = {
134582,
},
["5.1 Intro Quest - Alliance"] = {
134583,
},
["Barrière émotionnelle"] = {
134584,
},
["Gants de Bipsi"] = {
134585,
},
["Fin du mur de glace"] = {
134586,
},
["Kit du S.Q.U.A.L.E."] = {
134590,
},
["Summon Conversation Stalker"] = {
134606,
135907,
146318,
147225,
148024,
149898,
151368,
151960,
151961,
154880,
155765,
163818,
165054,
165063,
169046,
},
["Abandon \"The Path Less Traveled\" Clean Up"] = {
134607,
},
["Entrer dans le Temple noir"] = {
134608,
},
["Fran/Riddoh tué"] = {
134612,
},
["C’est froid"] = {
134614,
},
["C’est chaud"] = {
134615,
},
["Ça brûle"] = {
134616,
400746,
},
["Le destin de Dalaran"] = {
134617,
},
["The Fate of Dalaran - Credit"] = {
134618,
},
["Vehicle Setup"] = {
134620,
},
["Well Fed Bunny Report - PANDAREN"] = {
134622,
},
["Pas de bol"] = {
134624,
},
["Portal Effect: Lion's Landing"] = {
134627,
},
["+10% d’expérience pour la mascotte de combat"] = {
134635,
},
["Invocation d’une anomalie arcanique"] = {
134638,
1230132,
},
["Remplissage de tonneau"] = {
134641,
},
["Comme une barrique"] = {
134642,
134701,
},
["Détruire le fût égaré"] = {
134643,
},
["Pierre de combat sans défaut"] = {
134644,
},
["Pierre de combat parfaite"] = {
134645,
},
["Cendres ardentes"] = {
134648,
134756,
134758,
135052,
136330,
137668,
162476,
162477,
162478,
162498,
162558,
},
["Anomaly Visual"] = {
134649,
},
["Mur bouclier"] = {
134650,
},
["Lion's Landing: Teleport and Phase Update"] = {
134652,
},
["Lion's Landing: Cinematic Aura"] = {
134653,
},
["Detected (Sound)"] = {
134654,
},
["Détruire le fer krasari"] = {
134655,
},
["Hair of the Dog Bunny Report"] = {
134657,
},
["Ennemi détecté"] = {
134659,
},
["Déposer du feu liquide"] = {
134661,
},
["Collecte de feu liquide"] = {
134663,
},
["Mâchouillé"] = {
134668,
},
["Vérification du dépôt du chaudron"] = {
134670,
134922,
},
["Création d’un factionnaire"] = {
134671,
},
["Summon Sha - Random - Master"] = {
134672,
},
["Chaudron de ravitaillement"] = {
134673,
134684,
134923,
},
["Invocation d’un grand sha"] = {
134675,
},
["Détruire le feu liquide"] = {
134676,
},
["Invocation de sentinelle"] = {
134677,
},
["Réserve de métal"] = {
134680,
},
["Déposer du houblon de la jungle"] = {
134681,
},
["Détruire le houblon de la jungle"] = {
134682,
},
["Invocation d’un briseur d’âme"] = {
134683,
},
["Forcecast Summon Soulbreaker"] = {
134685,
},
["Déposer de l’eau touchée par les esprits"] = {
134686,
},
["Détruire l’eau touchée par les esprits"] = {
134687,
},
["Choc dévastateur"] = {
134688,
185509,
204235,
421865,
421867,
},
["Lucide"] = {
134689,
134700,
134746,
},
["Ensommeillé"] = {
134690,
134702,
134747,
},
["Ray of Frost Area Trigger"] = {
134692,
},
["Réveiller le pandaren"] = {
134695,
},
["Wake Pandaren Effect"] = {
134696,
134855,
},
["Traite"] = {
134697,
268830,
276716,
},
["Création de lait de yack frais"] = {
134698,
},
["Brewing Visual"] = {
134703,
},
["Pandaren Trap ASLEEP - Boss Emote"] = {
134704,
},
["Soutien financier : héros"] = {
134719,
},
["Soutien financier : monstre"] = {
134720,
},
["Intérêt personnel"] = {
134723,
},
["Récompense du financier"] = {
134724,
134725,
},
["Enchaîné"] = {
134728,
138549,
145572,
149249,
149250,
166822,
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
265458,
267943,
270388,
271027,
285764,
288063,
288064,
296631,
296633,
296947,
299155,
299328,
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
343528,
343546,
343654,
344210,
344216,
344945,
346165,
349956,
350701,
351319,
351954,
352180,
354005,
354008,
354009,
354010,
354012,
357940,
359100,
359894,
432223,
432231,
432232,
470152,
470153,
},
["Création de déguisement de Kor’kron"] = {
134731,
},
["Traumatophobie"] = {
134732,
206868,
207650,
},
["Déguisement de Kor’kron"] = {
134733,
134734,
134736,
141886,
141892,
141893,
},
["PvP Rules Enabled (HARDCODED)"] = {
134735,
},
["Pick Charge Target Summon Dest"] = {
134737,
},
["Graine de viveterre"] = {
134743,
134745,
},
["Grandiloquence de Viveterre"] = {
134748,
},
["Zandalari Spell Focus Cosmetic"] = {
134749,
},
["Near Cone Slice"] = {
134751,
196308,
},
["Near Mid Cone Slice"] = {
134752,
196309,
},
["Mid Cone Slice"] = {
134753,
},
["Far Mid Cone Slice"] = {
134754,
},
["Douleur oculaire"] = {
134755,
140502,
196306,
203064,
203065,
203066,
203067,
203068,
203069,
203070,
203071,
203072,
203073,
203074,
203075,
203076,
203077,
203079,
229954,
229967,
229968,
247330,
247332,
247358,
247360,
253703,
1249587,
},
["Motif d’œil factionnaire"] = {
134757,
196303,
},
["Test de déclenchement"] = {
134760,
},
["Pierre de combat de bestiole polie"] = {
134761,
},
["Begin Day E Questing"] = {
134764,
},
["Soulbreaker Clean-Up"] = {
134765,
},
["Armes disponibles"] = {
134766,
},
["Chaînes de la foi"] = {
134767,
},
["Courroux de la lumière"] = {
134768,
},
["Transfert d’ombre"] = {
134770,
207938,
207939,
339123,
},
["Lancer meurtrier"] = {
134771,
},
["Casse-toi !"] = {
134772,
},
["Begin Day E Questing pt. 2"] = {
134773,
},
["Drain"] = {
134776,
180424,
180425,
180445,
180446,
187340,
202658,
202706,
202707,
202716,
202717,
212568,
214427,
215482,
216433,
216435,
222487,
222488,
247739,
247742,
266173,
267237,
308055,
314021,
318242,
322065,
325737,
326077,
326079,
326971,
326975,
329085,
330746,
332253,
333584,
334732,
336180,
336181,
336192,
336193,
337276,
337371,
339460,
339472,
352909,
360930,
365614,
429843,
469376,
1237046,
1238013,
1268827,
},
["Poussée dévastatrice"] = {
134777,
},
["Begin Day E Questing pt. 3"] = {
134783,
},
["Corbeaux d’Izu"] = {
134784,
134785,
},
["Coup fendoir"] = {
134788,
147674,
244882,
254317,
},
["Proche tombé au combat"] = {
134789,
},
["Fureur de plumes"] = {
134790,
138759,
},
["Orestes Guardian Aura"] = {
134792,
},
["Aenea Guardian Aura"] = {
134793,
},
["Cri désorientant"] = {
134795,
},
["Cri de ralliement du roi Varian Wrynn"] = {
134796,
},
["Bannière du roi Varian Wrynn"] = {
134797,
},
["A King Among Men: Summon Varian Guardian"] = {
134798,
},
["A King Among Men: Summon Varian Guardian Nearby"] = {
134799,
},
["Conduit électrique"] = {
134800,
134803,
134808,
},
["Begin Day E Questing pt. 4"] = {
134801,
},
["Mentalité de la couvée"] = {
134805,
},
["Clear Death Beam Visual"] = {
134806,
},
["Tower Test"] = {
134807,
},
["Radius Marker (and Bomb)"] = {
134809,
},
["Far Cone Slice"] = {
134814,
},
["A King Among Men: Trigger Varian - Troteman Found"] = {
134817,
136025,
},
["A King Among Men: Trigger Varian - Hilda Found"] = {
134818,
},
["Énergie déchargée"] = {
134820,
134821,
137446,
},
["Coup renversant"] = {
134823,
189467,
197251,
214989,
},
["Discharge Visual"] = {
134824,
134825,
134827,
},
["AK Test"] = {
134830,
},
["Poignée de fer"] = {
134832,
134833,
134859,
},
["Iron Fisted Bunny Report"] = {
134834,
},
["Swarm Mentality Hidden Periodic Trigger Buff"] = {
134835,
},
["Swarm Mentality Creature Counter Hidden Spell"] = {
134836,
},
["A King Among Men: Troteman Kill Credit"] = {
134837,
},
["A King Among Men: Trigger Troteman 01"] = {
134838,
},
["A King Among Men: Trigger Troteman 02"] = {
134839,
},
["A King Among Men: Hilda Kill Credit"] = {
134840,
},
["A King Among Men: Trigger Hilda 01"] = {
134842,
},
["Energy Drain + Meter Visual"] = {
134843,
},
["A King Among Men: Trigger Hilda 02"] = {
134844,
},
["A King Among Men: Trigger Hilda 03"] = {
134845,
},
["A King Among Men: Trigger Hilda 04"] = {
134846,
},
["Mécanimal festif"] = {
134847,
},
["Énergie étrange"] = {
134850,
146427,
165313,
},
["Monture nuage"] = {
134854,
},
["Cri de guerre zandalari"] = {
134856,
},
["Trait d’eau"] = {
134857,
155585,
168092,
168286,
173165,
195232,
215870,
218239,
222692,
225514,
228488,
244844,
262958,
270603,
272581,
274731,
275574,
275847,
277822,
278219,
281420,
284288,
289647,
299746,
303299,
317249,
342765,
371584,
373483,
377338,
387556,
390988,
394959,
426731,
428263,
458278,
461884,
471867,
1250127,
1250128,
1259148,
1295638,
},
["Champ temporel : Lenteur"] = {
134858,
},
["Kill Credit: Rommath"] = {
134861,
},
["Kill Credit: Aethas"] = {
134862,
},
["Vent violent"] = {
134864,
134872,
1300099,
},
["Memory Wine Scene"] = {
134866,
},
["Emotivité"] = {
134867,
},
["Memory Wine Scene: Init"] = {
134868,
},
["Memory Wine Scene: Dummy Aura"] = {
134869,
},
["Passivité"] = {
134875,
},
["Commencer la surveillance"] = {
134877,
},
["Traits de sha"] = {
134878,
},
["Inverser la canalisation sha"] = {
134880,
135844,
},
["Boss Emote - Use Disguise"] = {
134881,
},
["Couvert d’explobière"] = {
134884,
},
["Déguisement de grumelot"] = {
134886,
},
["Tir du canon-dragon"] = {
134890,
},
["Esprit du feu pandaren"] = {
134892,
},
["Esprit de l’air pandaren"] = {
134894,
},
["Esprit de la terre pandaren"] = {
134895,
},
["Trigger PANDAREN Trap: Master"] = {
134899,
},
["Piège PANDAREN"] = {
134901,
134902,
134903,
134904,
134905,
134906,
},
["Quitter la foire !"] = {
134908,
},
["Guard Area Trigger"] = {
134909,
},
["BOULETTE FÂCHÉ !"] = {
134911,
},
["Invocation du mage Panse"] = {
134914,
},
["Téléportation auprès de Bort"] = {
134917,
},
["Flaque de breuvage"] = {
134918,
},
["Piétinement sismique"] = {
134920,
277599,
277734,
295741,
295742,
365961,
391790,
391794,
391795,
391801,
391820,
391826,
391827,
391829,
391830,
393340,
},
["Détruire l’huile de serpent"] = {
134924,
},
["Lance de Qwon de fer"] = {
134927,
},
["Trotteur de Sombrelune"] = {
134931,
},
["Don't Trigger Again"] = {
134939,
},
["Aura de givre de M. Bigglesworth"] = {
134940,
},
["Ping Garrosh"] = {
134942,
168783,
},
["Résolution du fantassin"] = {
134944,
},
["Formation du SI:7"] = {
134945,
},
["Vents hurlants"] = {
134947,
136569,
143929,
143937,
288099,
288169,
288199,
289861,
289866,
290053,
290284,
290535,
341355,
341459,
341509,
341510,
},
["Étreinte sha"] = {
134948,
},
["Shan Kien vs. Player Reverse Sha Channeling"] = {
134949,
},
["Invocation de Garrosh Hurlenfer"] = {
134951,
},
["Réserve de métal lourd"] = {
134952,
},
["Ténacité du grunt"] = {
134953,
},
["Elite kor’kron"] = {
134954,
},
["Heavy Metal Bunny Report"] = {
134957,
},
["Ping Garrosh - Reaction"] = {
134960,
},
["Garrosh Smells You Area Trigger"] = {
134961,
},
["Bond de Garrosh"] = {
134968,
},
["Assistance arcanique"] = {
134969,
},
["Mouchard savamment déguisé"] = {
134970,
},
["Cosmetic - Heroic Leap Effect"] = {
134971,
},
["Certitude absolue"] = {
134976,
135080,
},
["Voice of the Gods Scene: Init"] = {
134978,
},
["Voice of the Gods Scene: Dummy Aura"] = {
134979,
},
["Voice of the Gods Scene"] = {
134980,
},
["Meet the Scout: Varian Lands"] = {
134985,
},
["Potion de puissance de bastonneur"] = {
134986,
},
["Potion de ruse de bastonneur"] = {
134987,
},
["A King Among Men: Trigger Lynna Salute"] = {
134988,
},
["Potion d’adresse de bastonneur"] = {
134989,
},
["Décodage"] = {
134993,
167981,
303556,
},
["Meet the Scout: Summon Hilda Actor"] = {
134996,
},
["Nez creux"] = {
134997,
},
["Potion de soins de bastonneur"] = {
134998,
},
["Three-Quarters Pie"] = {
134999,
},
["Initiateur d’incomplétude corporelle"] = {
135002,
},
["Ray of Frost Cleanup"] = {
135010,
},
["Soluté de kafa chimique accélérateur d’Hélix"] = {
135011,
},
["Ping Nero"] = {
135012,
},
["Seigneur de guerre en jade vaincu"] = {
135013,
},
["Lancer de fruits pourris"] = {
135014,
},
["Coup de pied de Garrosh"] = {
135020,
},
["Agent Townsley Credit"] = {
135021,
},
["Dragon du manège"] = {
135022,
},
["Griffon du manège"] = {
135023,
},
["Invocation de Lor’themar"] = {
135024,
135204,
282535,
282536,
298486,
301779,
301780,
},
["Murloc du manège"] = {
135025,
},
["Fusée du manège"] = {
135026,
},
["Wyverne du manège"] = {
135027,
},
["Clear Shan Kien Aura"] = {
135028,
},
["Jaillissement d’eau"] = {
135029,
150504,
176028,
181270,
213385,
215692,
219371,
226838,
231598,
258744,
264392,
411393,
1258901,
1260637,
1268562,
1271458,
1272287,
1281951,
},
["Arcane Cast Visual - Instant"] = {
135030,
},
["Invocation d’un chien"] = {
135037,
314487,
314496,
},
["Porte une rose"] = {
135038,
},
["Jolie fleur"] = {
135040,
},
["Porte des lunettes"] = {
135041,
},
["Porte un chapeau rigolo"] = {
135042,
},
["Invocation de boule disco"] = {
135043,
},
["Ping \"To Catch A Spy\" Actors - 1"] = {
135044,
},
["Ping \"To Catch A Spy\" Actors - 2"] = {
135045,
},
["Ping \"To Catch A Spy\" Actors - 3"] = {
135046,
},
["Ping \"To Catch A Spy\" Actors - 4"] = {
135047,
},
["Ping \"To Catch A Spy\" Actors - 5"] = {
135048,
},
["Ping \"To Catch A Spy\" Actors - 6"] = {
135049,
},
["See the Monkey King"] = {
135050,
},
["Chaînes de prisonnier"] = {
135051,
},
["Le fauteuil du roi"] = {
135054,
},
["La poignée"] = {
135055,
},
["Bond interdimensionnel"] = {
135056,
},
["Assemblage du maillet"] = {
135057,
},
["Coup de pied !"] = {
135062,
},
["Take Drink - Mogu Melon twist"] = {
135063,
},
["Take Drink - Rusty Dagger"] = {
135064,
},
["Take Drink - Pink Marmot"] = {
135065,
},
["Create Drink - Pink Marmot"] = {
135066,
},
["Create Drink - Rusty Dagger"] = {
135067,
},
["Create Drink - Mogu Melon Twist"] = {
135068,
},
["Find Connelly - Kill Credit"] = {
135069,
},
["Invocation de Connelly"] = {
135070,
},
["Alliance Exit Plane Teleport"] = {
135071,
},
["Invitation au salon VIP"] = {
135072,
},
["Potion de soins archi-puissante de bastonneur"] = {
135081,
},
["Faveur d’encouragement"] = {
135082,
},
["The Harmonic Mallet"] = {
135087,
},
["Générateur algorithmique de prédiction d’attaque"] = {
135088,
},
["The Harmonic Mallet - Clean-up"] = {
135089,
},
["Foudroyé"] = {
135091,
135095,
135096,
135098,
199042,
199045,
213913,
217383,
217384,
255817,
257516,
284149,
1235657,
},
["Ancienne bénédiction pandarène"] = {
135094,
},
["Darnassus Dome Edge FX"] = {
135099,
},
["Epuiser les faibles"] = {
135101,
135102,
135103,
},
["Auto-désarmement"] = {
135104,
140569,
189017,
197795,
334662,
},
["Bombe enflammée"] = {
135110,
217111,
217112,
217113,
217136,
},
["Sortir une lance"] = {
135111,
},
["Prolongation de flammes"] = {
135112,
136309,
},
["Summon Sha from Energized Iron pt. 1"] = {
135113,
},
["Summon Sha from Rock pt. 2"] = {
135117,
},
["Invocation de Sarannha"] = {
135119,
135126,
135198,
135208,
},
["Summon Ore from Energized Iron pt. 3"] = {
135122,
},
["Summon Ore from Energized Iron pt. 2"] = {
135123,
},
["Ruby Shards Visual"] = {
135125,
},
["Invocation de Rommath"] = {
135127,
135128,
135130,
135131,
135192,
135195,
135202,
},
["Main de mage"] = {
135129,
135173,
135174,
135177,
},
["Invocation d’Avartu"] = {
135135,
},
["Ego boosté"] = {
135137,
},
["Instance Portal Dummy"] = {
135139,
135209,
},
["Résilience gelée"] = {
135142,
135144,
},
["Tonnerre fracassant"] = {
135143,
135150,
135151,
135153,
396423,
397110,
436707,
1214324,
1214325,
1214326,
},
["Moteur thermique externe"] = {
135148,
135149,
},
["Pas réglo"] = {
135152,
},
["Boulet de canon tournoyant"] = {
135154,
135160,
},
["Ride Segacedi"] = {
135155,
},
["Mécagnon"] = {
135156,
},
["Champ de camouflage"] = {
135157,
156136,
164675,
},
["Anim Replacement - Swim to Fall"] = {
135159,
},
["Divine Bell Completion Phase"] = {
135165,
135167,
135231,
135232,
},
["Sonner l’alarme"] = {
135166,
179822,
195349,
210261,
262483,
441287,
441288,
444298,
},
["Invocation d’un mage de Darnassus"] = {
135168,
},
["The Divine Bell - Alliance Scene"] = {
135169,
},
["Téléportation de Jaina"] = {
135170,
334184,
343882,
344947,
},
["Projection de livres"] = {
135171,
},
["Jaina's Teleport Aura"] = {
135172,
},
["Projection de potions"] = {
135175,
},
["Projection d’épées"] = {
135178,
},
["Foudre argentée"] = {
135193,
},
["Téléportation aux égouts"] = {
135194,
},
["Invocation d’Aethas"] = {
135196,
135203,
135278,
138102,
139723,
195454,
},
["Faucon-dragon"] = {
135197,
1266372,
},
["Zone morte : gauche"] = {
135199,
},
["Invocation de Halduron"] = {
135205,
136045,
},
["Ping Night Elves"] = {
135210,
},
["Aryna Teleport"] = {
135211,
135221,
},
["Invocation d’Ishi"] = {
135212,
135214,
},
["Summon Orestes Area Aura"] = {
135215,
},
["Summon Aenea Area Aura"] = {
135216,
},
["Bombes de saccageur"] = {
135219,
135222,
},
["Tir enchanté"] = {
135220,
138781,
},
["Zone morte : droite"] = {
135223,
},
["Désinsecteur à prise en main intuitive"] = {
135224,
},
["Zone morte : arrière"] = {
135225,
159723,
},
["Invocation d’éclats de schiste"] = {
135226,
},
["Réaction hostile"] = {
135227,
1286134,
},
["Nuage d’orage"] = {
135234,
135235,
213239,
213240,
414538,
414541,
414542,
414548,
1241131,
1241132,
1241133,
1241134,
1296168,
1296169,
},
["Summon Controller Delay"] = {
135247,
},
["Chef Ingou Ingou"] = {
135248,
},
["Énergies coalescentes"] = {
135250,
},
["Araignée des ossements géante"] = {
135254,
},
["Abomination fongique"] = {
135255,
},
["M. Bigglesworth"] = {
135256,
},
["Chiot raccommodé"] = {
135257,
},
["Messager de la Flamme"] = {
135258,
},
["Diablotin du magma"] = {
135259,
},
["Night Elf Construction Progress"] = {
135260,
},
["Noyau de cinérite"] = {
135261,
},
["Jeune dragon sauvage"] = {
135263,
},
["Chrominius"] = {
135264,
},
["Garde dragonnet Griffemort"] = {
135265,
},
["Globule de Viscidus"] = {
135266,
},
["Idole d’Anubisath"] = {
135267,
},
["Mini tueur d’esprit"] = {
135268,
},
["Tirer une vollée"] = {
135269,
161447,
},
["Bâtonnet à bélier"] = {
135271,
},
["Invocation de Jaina"] = {
135277,
135295,
135893,
139026,
139027,
139720,
298088,
302560,
302561,
302909,
302911,
356714,
},
["Summon Sunreaver A"] = {
135280,
},
["Summon Sunreaver B"] = {
135281,
},
["Summon Sunreaver C"] = {
135282,
},
["Summon Sunreaver D"] = {
135283,
},
["Summon Sunreaver E"] = {
135284,
},
["Griffes et crocs"] = {
135286,
135288,
135601,
162245,
162246,
391602,
},
["Prison de givre"] = {
135289,
178077,
179056,
197644,
},
["Dynamite Visual"] = {
135290,
},
["Well Fed Bunny Report - NIGHT ELF"] = {
135291,
},
["Détonateur d’explosifs"] = {
135292,
},
["Piège de goudron"] = {
135299,
187698,
187699,
187700,
256678,
256679,
256682,
256688,
454591,
454592,
454593,
},
["Citoyen saccage-soleil évacué"] = {
135301,
},
["Intimider un citoyen saccage-soleil"] = {
135303,
},
["Harceler un citoyen saccage-soleil"] = {
135304,
},
["Fouiller un soldat défunt"] = {
135305,
},
["Greffe"] = {
135306,
1300547,
1300555,
1300558,
1300574,
1300577,
1300651,
},
["Greffé"] = {
135307,
135441,
},
["Grafted In Bunny Report"] = {
135308,
},
["Traqueur en flammes"] = {
135311,
},
["Feu de poudre"] = {
135314,
},
["Wyverne de monte"] = {
135316,
274103,
},
["Remplir le saut"] = {
135317,
},
["Brûlure de poudre"] = {
135318,
},
["Effet de Remplir le saut"] = {
135319,
},
["Hydraté"] = {
135320,
135437,
},
["Water Bucket Bunny Report"] = {
135321,
},
["Vérification du dépôt du monticule de terre"] = {
135322,
},
["Fertilisation de la terre"] = {
135323,
},
["Gifler un citoyen saccage-soleil"] = {
135324,
},
["Terrain fertile"] = {
135325,
135439,
},
["Fertile Ground Bunny Report - NIGHT ELF"] = {
135326,
},
["Larme des Sin’dorei"] = {
135330,
},
["HMC Dummy Effect Current Target 5"] = {
135332,
},
["HMC Dummy Effect Current Target 6"] = {
135333,
},
["HMC Dummy Effect Current Target 7"] = {
135334,
},
["HMC Dummy Effect Current Target 8"] = {
135335,
},
["Summon Tak-Tak's Kite B"] = {
135336,
},
["Scronch scronch scronch"] = {
135342,
204726,
},
["Couteaux sanglants"] = {
135343,
},
["Arrache ça !"] = {
135344,
},
["Hémorragie interne"] = {
135345,
270343,
381627,
381628,
459444,
},
["Secours d’un allié"] = {
135351,
},
["Formation en phalange"] = {
135356,
},
["Défense impénétrable"] = {
135360,
},
["Zone morte : avant"] = {
135361,
},
["Phalanx Formation - Phalanx Wall Area Trigger"] = {
135363,
},
["Summon Tak-Tak's Kite C"] = {
135364,
},
["Summon Tak-Tak's Kite D"] = {
135365,
},
["Summon Tak-Tak's Kite E"] = {
135366,
},
["Summon Tak-Tak's Kite F"] = {
135367,
},
["Summon Tak-Tak's Kite H"] = {
135368,
},
["Summon Tak-Tak's Kite I"] = {
135369,
},
["Summon Tak-Tak's Kite L"] = {
135370,
},
["Perdant en colère"] = {
135372,
135379,
},
["Pioche virevoltante"] = {
135374,
},
["Pioche tournoyante"] = {
135375,
135402,
},
["Mis en bouteille"] = {
135376,
},
["Summon Fennie's Kite C"] = {
135380,
},
["Agiter"] = {
135387,
184793,
184807,
184808,
184811,
184814,
184815,
184816,
255615,
294312,
299067,
299107,
},
["Poussière de sommeil enchantée"] = {
135388,
},
["Summon Fennie's Kite E"] = {
135390,
},
["Summon Fennie's Kite F"] = {
135391,
},
["Summon Fennie's Kite G"] = {
135392,
},
["Summon Fennie's Kite H"] = {
135393,
},
["Summon Fennie's Kite J"] = {
135394,
},
["Summon Fennie's Kite L"] = {
135395,
},
["Frappe assoiffée de sang"] = {
135396,
},
["Hozen Brawler Ping"] = {
135398,
},
["Bagarreur hozen - en combat"] = {
135399,
},
["Impact de boulet de canon"] = {
135400,
},
["Super-marmotte"] = {
135401,
},
["Agitation"] = {
135408,
231823,
281735,
281736,
281738,
281739,
281744,
300109,
300110,
314878,
390938,
},
["Ping Loose Soil"] = {
135409,
},
["Invocation de liane sauvage"] = {
135410,
},
["Night Elf Trap Attack - Boss Emote"] = {
135411,
},
["Arcane Submission Bunny State"] = {
135412,
},
["Soumission des Arcanes"] = {
135413,
135482,
135485,
},
["Grand griffon cuirassé"] = {
135416,
},
["Grande wyverne cuirassée"] = {
135418,
},
["Lorewalker Stage Effect - Light Beam: Feralas Green"] = {
135419,
},
["Charge brutale"] = {
135421,
135427,
135429,
198493,
198497,
198803,
221140,
221141,
221143,
247183,
247186,
273429,
273431,
453950,
453951,
453954,
453955,
453958,
1214751,
1214752,
},
["Décharge de la télécommande reprogrammée"] = {
135422,
},
["Ping the Jade Warlord"] = {
135423,
},
["Sauvetage de faucon-dragon"] = {
135424,
},
["Tirer pour blesser"] = {
135426,
},
["Effet hozen-fu"] = {
135430,
},
["Hozen-fu"] = {
135432,
},
["Garde d’honneur"] = {
135433,
},
["Coup de pied à la tête"] = {
135434,
135865,
},
["Etranglez-les !"] = {
135443,
},
["Etranglez-les"] = {
135444,
},
["Lancer une pomme pourrie"] = {
135445,
454496,
454709,
454710,
},
["Lancer une pastèque pourrie"] = {
135446,
},
["Lancer une banane pourrie"] = {
135447,
},
["Vous schlinguez !"] = {
135451,
},
["Abandon du roi-singe"] = {
135452,
},
["Charger sur le tank principal"] = {
135454,
},
["Sonnerie"] = {
135456,
135822,
307434,
308244,
316947,
317238,
327357,
327358,
327361,
345528,
351673,
351724,
351726,
351727,
351729,
351730,
351731,
351732,
353440,
1266314,
},
["Lancer des explosifs instables"] = {
135458,
},
["Mise à jour des phases"] = {
135460,
143944,
190978,
291217,
301081,
305888,
305889,
306183,
308363,
314835,
314836,
320693,
339484,
},
["Radius Marker (with arrow)"] = {
135464,
135913,
},
["Trigger NIGHT ELF Trap: Master"] = {
135471,
},
["Piège elfe de la nuit"] = {
135474,
135475,
135476,
135477,
135478,
135479,
},
["Necessary Breaks Trigger"] = {
135480,
},
["Rupture nécessaire : fuite de pétrole"] = {
135483,
},
["Tuez-moi hallucinant"] = {
135488,
},
["Entangliing Root Visual"] = {
135489,
},
["Impact de glaive"] = {
135492,
},
["Twinbraid Kill Credit"] = {
135493,
},
["Mauvaise haleine"] = {
135499,
135500,
142994,
184464,
188476,
200781,
200786,
200789,
208504,
208505,
219583,
219598,
221303,
221304,
253679,
},
["Periodic Abort Trigger"] = {
135501,
136793,
180212,
},
["Trigger Connelly Farewell"] = {
135505,
},
["Trigger Connelly Greeting"] = {
135506,
},
["Bras-de-fer mental"] = {
135507,
},
["Racines d’ancien"] = {
135508,
},
["Pensées tourmentées"] = {
135510,
},
["Invocation d’un ombrefiel"] = {
135511,
},
["Exploding Crates - Flying"] = {
135512,
},
["Geyser de pétrole"] = {
135514,
},
["Intensifier l’attaque !"] = {
135522,
},
["Elan du combat"] = {
135524,
},
["Corps reforgé"] = {
135529,
},
["Quarrypounder Ejector Seat Landing"] = {
135530,
},
["Ame reforgée"] = {
135531,
},
["Esprit reforgé"] = {
135532,
},
["Hot Oil Cauldron Ride Vehicle Aura"] = {
135539,
},
["Transformation d’Ishi"] = {
135541,
135543,
},
["Bouclier brisé"] = {
135542,
300626,
1294563,
},
["Barrière de force"] = {
135545,
210716,
227173,
1213815,
},
["Missile guidé"] = {
135546,
135547,
},
["Coup de glaive"] = {
135552,
135554,
135555,
135577,
135578,
135579,
181358,
183377,
279788,
},
["Fire Hose"] = {
135553,
},
["Reforged Marker"] = {
135556,
},
["Glaive-Céleste"] = {
135563,
135564,
135580,
135581,
},
["Chasseur gracieux"] = {
135568,
},
["Main leste"] = {
135569,
},
["Vents impétueux"] = {
135570,
135583,
136161,
136574,
136590,
136591,
136592,
136596,
137654,
137656,
137710,
137711,
376346,
382118,
383871,
384910,
384935,
384940,
384946,
385154,
467341,
1254670,
},
["Invocation de tréants sauvages"] = {
135571,
},
["Tunnel spatiotemporel portable"] = {
135572,
},
["Attraction de la cible dans un tunnel"] = {
135573,
136095,
136096,
136097,
136308,
},
["Chapelet de fusées"] = {
135574,
136109,
136110,
136284,
136297,
},
["War Boat Cosmetics"] = {
135575,
},
["Extra Action Button Cover Spell"] = {
135576,
},
["Transform - Cosmetic Visual"] = {
135586,
},
["Bombe de foudre"] = {
135594,
136023,
136307,
257531,
257663,
257664,
257665,
257666,
257667,
265488,
265489,
265490,
272301,
273978,
},
["Rivière de souffrance"] = {
135595,
},
["Stage 2 - Boss Emote"] = {
135598,
},
["Mine portable"] = {
135599,
136106,
136107,
},
["Déploiement de mouton détonant"] = {
135604,
},
["Explosion de moutons"] = {
135605,
},
["Ombres de l’âme"] = {
135606,
197386,
},
["Secrets immortels"] = {
135607,
},
["Souffle enflammé"] = {
135612,
135613,
375319,
398944,
399044,
399045,
406110,
406705,
406784,
411732,
411733,
419181,
419182,
423574,
423575,
423669,
423738,
423739,
423741,
424095,
424124,
},
["Flammes attisées"] = {
135614,
151451,
151452,
151455,
151457,
444318,
},
["Marmiton"] = {
135615,
138824,
139196,
},
["Inertie de la charge"] = {
135617,
},
["Frappe gagnante"] = {
135619,
},
["Grand maléfice"] = {
135625,
135626,
},
["Cri périodique de Garrosh"] = {
135627,
},
["Onde sha"] = {
135628,
135629,
135630,
136112,
136114,
136115,
},
["Espingole d’actionnage de levier"] = {
135631,
135632,
},
["Ishi se transforme"] = {
135638,
},
["Charmer Amber"] = {
135641,
},
["Charmer Mishka"] = {
135642,
},
["Vengeance infinie"] = {
135643,
},
["5.1 Finale Scene - Horde"] = {
135648,
},
["Piège d’immolation"] = {
135649,
162752,
162753,
165758,
451120,
451121,
451213,
470790,
470791,
},
["Balle sniper"] = {
135651,
},
["Viseur de snipeur"] = {
135652,
},
["Charmer Sully"] = {
135653,
},
["Placer des roquettes"] = {
135654,
},
["Placer des bombes"] = {
135655,
},
["Placer des espingoles"] = {
135656,
},
["Invocation de bombes de saccageur"] = {
135657,
},
["Invocation d’espingoles"] = {
135658,
},
["Invocation de roquettes"] = {
135659,
},
["Time Expired Keep Working - Boss Emote"] = {
135660,
},
["Manual Labor Boss Emote"] = {
135661,
},
["Progress Rate Boss Emote"] = {
135662,
},
["A King Among Men: Varian Guardian Controller"] = {
135668,
},
["Aura de gardien de Thrall"] = {
135669,
},
["Coup de yack"] = {
135675,
},
["Lancer l’arme"] = {
135676,
135691,
135878,
138775,
138785,
138793,
138993,
138996,
138999,
139000,
166081,
},
["Quest - Generic Quest Ping Self"] = {
135677,
},
["Yack démolisseur"] = {
135679,
135686,
},
["Diffusion en chaîne"] = {
135681,
135990,
135991,
135992,
135993,
135994,
},
["Éclair bondissant"] = {
135683,
136361,
136366,
136372,
136391,
136395,
138706,
389675,
389678,
},
["Invocation de Jouette"] = {
135687,
},
["Bâton à lancer du lieutenant Jacobson"] = {
135688,
},
["Bâton à lancer"] = {
135690,
},
["Plus Five Boss Emote"] = {
135697,
},
["Colère libérée"] = {
135698,
145212,
145214,
145216,
},
["Portal Effect: Domination Point"] = {
135702,
},
["Grande recommandation des Hameçonneurs"] = {
135704,
},
["Prevention Aura - Laborer's Tool"] = {
135706,
},
["Laborer's Tool Boss Emote"] = {
135708,
},
["Invocation d’un bâton ravissant"] = {
135709,
},
["Grande recommandation de l’opération Bouclier"] = {
135710,
},
["Grande recommandation de l’offensive Domination"] = {
135711,
},
["Grande recommandation des Chroniqueurs"] = {
135712,
},
["Grande recommandation de l’ordre du Serpent-nuage"] = {
135713,
},
["Grande recommandation des Laboureurs"] = {
135714,
},
["Grande recommandation des Pandashan"] = {
135715,
},
["Grande recommandation des Astres vénérables"] = {
135716,
},
["Grande recommandation du Lotus doré"] = {
135717,
},
["Ride Vehicle - Lt Ethan Jacobson"] = {
135718,
},
["Grande recommandation des Klaxxi"] = {
135719,
},
["Ride Vehicle - Sunny"] = {
135720,
},
["Battle Rations Boss Emote"] = {
135721,
},
["Prevention Aura - Battle Rations"] = {
135722,
},
["A King Among Men: Complete"] = {
135723,
},
["Brittle Roots Boss Emote"] = {
135724,
},
["Prevention Aura - Brittle Roots"] = {
135725,
},
["Cosmetic - Lightning State"] = {
135727,
},
["Jungle Hops Boss Emote"] = {
135729,
},
["Prevention Aura - Jungle Hops"] = {
135730,
},
["Forcecast Summon Conversation Stalker"] = {
135735,
},
["Krasari Iron Boss Emote"] = {
135736,
},
["Prevention Aura - Krasari Iron"] = {
135737,
},
["Brasier sha"] = {
135738,
135750,
135753,
135754,
135766,
135767,
},
["Charge du maître-lame"] = {
135739,
135749,
},
["Liquid Fire Boss Emote"] = {
135740,
},
["Prevention Aura - Liquid Fire"] = {
135741,
},
["Vrille déchiqueteuse"] = {
135742,
135743,
},
["Meaty Haunch Boss Emote"] = {
135744,
},
["Prevention Aura - Meaty Haunch"] = {
135745,
},
["Misplaced Keg Boss Emote"] = {
135747,
},
["Prevention Aura - Misplaced Keg"] = {
135748,
},
["Snake Oil Boss Emote"] = {
135751,
},
["Prevention Aura - Snake Oil"] = {
135752,
},
["Salut du protecteur"] = {
135755,
135759,
135760,
135763,
},
["Emote de boss d’eau touché par les esprits"] = {
135756,
},
["Prevention Aura - Spirit-Kissed Water"] = {
135757,
},
["Summon Conversation Stalker 2"] = {
135758,
},
["Unexploded Cannonball Boss Emote"] = {
135761,
},
["Prevention Aura - Unexploded Cannonball"] = {
135762,
},
["Adorned Sceptre Boss Emote"] = {
135765,
},
["Soggy Journal Boss Emote"] = {
135768,
},
["Dévastation des sha"] = {
135769,
},
["Aura Tall - Yellow [BASE]"] = {
135770,
},
["Zone sha"] = {
135771,
},
["Voir Thrall"] = {
135772,
},
["Doute dévorant"] = {
135773,
},
["Marque d’Oreste"] = {
135774,
},
["Désespoir dévorant"] = {
135775,
},
["Peur dévorante"] = {
135778,
},
["Tristesse infinie"] = {
135779,
135784,
135811,
},
["Cauchemars infinis"] = {
135780,
135809,
},
["Bloodhilt Kill Credit"] = {
135785,
},
["Vaincre le maître brasseur métallique"] = {
135786,
},
["Battleground Kill Credit - Mine"] = {
135787,
},
["Battleground Kill Credit - Kotmogu"] = {
135788,
},
["Anduin - Guardian Aura"] = {
135789,
},
["Generic Effects Spell 01"] = {
135790,
135800,
},
["Generic Effects Spell 02"] = {
135791,
135801,
},
["See Tong's Food in Tavern"] = {
135796,
},
["Tong portant de la nourriture"] = {
135797,
},
["Monkey King Statue Spell"] = {
135798,
},
["Alliance Epilogue Scene"] = {
135799,
},
["Voir le coffre à bijoux dans la taverne"] = {
135804,
136145,
},
["Quest Completion Check"] = {
135812,
136398,
142214,
},
["Lion's Landing: Varian Scene - Summon Varian"] = {
135814,
},
["Launch Quest: The Sacred Mallet (tracking)"] = {
135819,
},
["Kill Credit: The Harmonic Ointment"] = {
135823,
},
["Défenses construites"] = {
135824,
},
["Kill Credit: The Head"] = {
135825,
},
["Kill Credit: The Handle"] = {
135826,
},
["Reconstruction du maillet - Nettoyage"] = {
135827,
},
["Reconstruction du maillet"] = {
135828,
},
["Lion's Landing: Varian Scene - Summon Anduin"] = {
135829,
},
["Lion's Landing: Varian Scene - Summon Hilda"] = {
135830,
},
["Barrage de mortier de Bertha"] = {
135832,
135833,
135834,
135835,
135836,
135837,
135838,
},
["Désespoir complet"] = {
135839,
135841,
135842,
136067,
},
["Quest - VoEB 5.1 - Sha Pool Effect"] = {
135840,
},
["Allumer B.E.R.T.H.A."] = {
135845,
},
["Advice Prevention Aura"] = {
135846,
},
["Ondes infinies"] = {
135847,
135848,
},
["Journée"] = {
135850,
},
["Pressentiment"] = {
135852,
135853,
},
["Pub Discovery Credit"] = {
135854,
},
["5.1 Finale Scene - Alliance"] = {
135858,
},
["Effet de Lames frénétiques"] = {
135863,
},
["Lames frénétiques"] = {
135864,
},
["Balayage de lames"] = {
135867,
248606,
},
["Mauvaise mine"] = {
135873,
135875,
135876,
},
["Arôme de vents apaisants"] = {
135874,
},
["Encens des vents apaisants"] = {
135877,
},
["Arôme de la tempête hurlante"] = {
135879,
},
["Encens de la tempête hurlante"] = {
135880,
},
["Encens des vents apaisants allumé"] = {
135881,
},
["Encens de la tempête hurlante allumé"] = {
135882,
},
["Remarque condescendante"] = {
135883,
},
["Bizmo's Boom Room Teleport Trap Call"] = {
135884,
},
["Invocation d’un portail pour Darnassus"] = {
135888,
},
["Pas sur la liste !"] = {
135891,
},
["Ce qui devait être fait"] = {
135894,
},
["What Had To Be Done - Scene, Clean-up"] = {
135895,
},
["Abandonner la Cloche divine"] = {
135896,
},
["Bizmo's Boom Room Teleport Trap"] = {
135898,
},
["Sparkly"] = {
135903,
},
["Invocation de Fennie"] = {
135912,
},
["Domination Point: Garrosh Scene - Summon Garrosh"] = {
135915,
},
["Domination Point: Garrosh Scene - Summon Rak'gor"] = {
135916,
},
["Domination Point: Garrosh Scene - Summon Vol'jin"] = {
135917,
},
["Domination Point: Garrosh Scene - Summon Kor'kron Bodyguard"] = {
135919,
},
["One Last Grasp - Scene"] = {
135923,
},
["One Last Grasp - Scene Clean Up"] = {
135924,
},
["Mot sacré : Châtiment"] = {
135925,
},
["Scenario Breadcrumb - Horde"] = {
135926,
},
["Scenario Breadcrumb - Alliance"] = {
135927,
},
["Mortification"] = {
135928,
135929,
},
["Puissance déchaînée"] = {
135931,
136038,
206477,
229511,
232697,
277340,
386735,
1226834,
1259196,
},
["Emportement"] = {
135932,
311537,
364006,
386486,
1242502,
1266492,
1315375,
},
["A King Among Men: Summon Alliance Flag"] = {
135933,
},
["The Might of the Warchief: Summon Horde Flag"] = {
135934,
},
["Friandises pour bestioles d’Ella"] = {
135935,
},
["Alliance Fire Warning Area Trigger"] = {
135942,
},
["Horde Fire Warning Area Trigger"] = {
135943,
},
["Haters Gonna Hate Trigger"] = {
135947,
},
["DLA Hotfix 000"] = {
135948,
},
["DLA Hotfix 001"] = {
135949,
},
["DLA Hotfix 002"] = {
135950,
},
["DLA Hotfix 003"] = {
135951,
},
["DLA Hotfix 004"] = {
135952,
},
["Lion's Landing: Cinematic"] = {
135953,
},
["Domination Point: Horde Landing Cinematic"] = {
135954,
135955,
},
["JLR Hotfix 000"] = {
135956,
},
["JLR Hotfix 001"] = {
135957,
},
["JLR Hotfix 002"] = {
135958,
},
["JLR Hotfix 003"] = {
135959,
},
["JLR Hotfix 004"] = {
135960,
},
["JLR Hotfix 005"] = {
135961,
},
["JLR Hotfix 006"] = {
135962,
},
["Ping Bouncers Reject"] = {
135963,
},
["Ping Bouncers Admission"] = {
135964,
},
["[DND] A.C.E. Kit"] = {
135965,
},
["[DND] A.C.E. Jets"] = {
135966,
},
["Fusil à particules"] = {
135967,
},
["Charmer Kromthar"] = {
135968,
},
["Charmer Nazgrim"] = {
135969,
},
["General Trigger 11 to Valve Bunny"] = {
135988,
},
["General Trigger 12 to Valve Bunny"] = {
135989,
},
["Intelligence augmentée de 550"] = {
136002,
},
["Agilité augmentée de 550"] = {
136003,
},
["Force augmentée de 550"] = {
136004,
},
["Trap Randomizer"] = {
136005,
},
["Cosmetic - Putting Out Fires"] = {
136006,
},
["Cosmetic - Putting Out Fires Backpack"] = {
136007,
},
["Fureur grandissante"] = {
136010,
137502,
},
["Intro Scene"] = {
136027,
137570,
199357,
236522,
238486,
240155,
},
["Meter Visual Level 2"] = {
136034,
},
["Meter Visual Level 3"] = {
136035,
},
["Attaque primordiale"] = {
136037,
},
["Cancel Intro Scene"] = {
136039,
},
["Annulation du déguisement sargereï"] = {
136041,
},
["Play Scene: Arcane Trail Path"] = {
136043,
},
["Bassin mutagène"] = {
136049,
},
["Sang malformé"] = {
136050,
},
["Figer le sang"] = {
136051,
273451,
278548,
278550,
278553,
278557,
},
["The Might of the Warchief: Garrosh Guardian Controller"] = {
136065,
},
["The Might of the Warchief: Complete"] = {
136066,
},
["Hit By Missile"] = {
136076,
},
["Tag Bell Credit"] = {
136077,
},
["Charmer Rivett"] = {
136078,
},
["Charmer Kiryn"] = {
136079,
},
["Charmer Shokia"] = {
136080,
},
["Déchire-plaies"] = {
136081,
},
["Aiguille et fil"] = {
136083,
},
["Détection des faiblesses"] = {
136084,
183052,
},
["Etau de brume"] = {
136085,
},
["Grâce de l’archer"] = {
136086,
},
["Consolateur"] = {
136087,
},
["Fin tireur"] = {
136088,
174410,
175633,
256037,
256038,
256039,
256044,
321460,
},
["Vision arcanique"] = {
136089,
180443,
227080,
305022,
},
["Charme de soigneur"] = {
136090,
},
["Vaillance chevaleresque"] = {
136091,
},
["Durabilité excellente"] = {
136092,
},
["Vide d’ombre"] = {
136094,
},
["Analyse"] = {
136102,
136105,
224743,
261376,
261377,
273257,
329904,
350238,
350271,
350523,
370874,
398015,
438513,
438802,
1243306,
1288474,
},
["Red Fog Beast Invisibility"] = {
136116,
},
["Yellow Fog Beast Invisibility"] = {
136117,
},
["Blue Fog Beast Invisibility"] = {
136118,
},
["Fleur écarlate"] = {
136122,
},
["Jaillissement d’ambre"] = {
136123,
},
["Alliance Banner Visual"] = {
136126,
},
["Horde Banner Visual"] = {
136127,
},
["Summon Fog Beast - Red"] = {
136128,
},
["Summon Fog Beast - Yellow"] = {
136129,
},
["Summon Fog Beast - Blue"] = {
136130,
},
["Parachute Backpack"] = {
136133,
},
["Tir auto"] = {
136139,
136140,
},
["Meet the Scout: Varian Exit Spell"] = {
136142,
},
["Invite to Brawl'gar Arena [DNT]"] = {
136143,
236113,
},
["Invite to Bizmo's Brawlpub [DNT]"] = {
136144,
236112,
},
["Invitation maculée de sang"] = {
136149,
},
["Gel de cyclone"] = {
136153,
},
["Pointe caustique"] = {
136154,
},
["Embrasement de cyclone"] = {
136159,
},
["Grand griffon"] = {
136163,
},
["Grande wyverne"] = {
136164,
},
["Happiness Cosmetic"] = {
136169,
},
["Armure d’ambre"] = {
136174,
},
["Représailles d’ambre"] = {
136175,
},
["Vue aiguisée"] = {
136180,
378004,
},
["Vue détériorée"] = {
136181,
},
["Synapses améliorées"] = {
136182,
},
["Synapses engourdies"] = {
136183,
},
["Os épais"] = {
136184,
},
["Esprit clair"] = {
136186,
307873,
319507,
337707,
373445,
},
["Esprit obscurci"] = {
136187,
307784,
},
["Trait de sable"] = {
136189,
136190,
138739,
138740,
141264,
258139,
261920,
418605,
418607,
},
["Trigger Creature Despawn Actions [NO NOT LOCALIZE]"] = {
136191,
},
["Foudre en arc"] = {
136193,
136198,
136199,
136224,
136226,
138434,
138435,
138473,
139106,
303127,
},
["Cancel Aura - Memory of Shadowmoon"] = {
136200,
},
["Cancel Aura - Memory of Blade's Edge"] = {
136201,
},
["Cancel Aura - Memory of Netherstorm"] = {
136202,
},
["Mutation de Primordius"] = {
136203,
137060,
},
["Écho de Zor’lok"] = {
136208,
},
["Sacs ventraux"] = {
136210,
136211,
},
["Wrathion - OCL - Add Prismatic Socket Dummy"] = {
136212,
},
["Wrathion - OCL - Add Prismatic Socket Effect"] = {
136213,
},
["Landing"] = {
136214,
},
["Vessie à gaz"] = {
136215,
},
["Gaz caustique"] = {
136216,
},
["Pointes acides"] = {
136218,
},
["Explosion corrosive"] = {
136219,
136220,
136856,
},
["Jade Guardian Reset Check"] = {
136223,
},
["Glandes pathogènes"] = {
136225,
},
["Agent pathogène volatil"] = {
136228,
136231,
},
["Whole Room Slice 1"] = {
136232,
},
["Whole Room Slice 2"] = {
136233,
},
["Whole Room Slice 3"] = {
136234,
},
["Whole Room Slice 4"] = {
136235,
},
["Whole Room Slice 5"] = {
136236,
},
["Whole Room Slice 6"] = {
136237,
},
["Whole Room Slice 7"] = {
136238,
},
["Whole Room Slice 8"] = {
136239,
},
["Whole Room Slice 9"] = {
136240,
},
["Whole Room Slice 10"] = {
136241,
},
["Whole Room Slice 11"] = {
136242,
138534,
},
["Whole Room Slice 12"] = {
136243,
138535,
},
["Whole Room Slice 13"] = {
136244,
138536,
},
["Gain métabolique"] = {
136245,
458915,
},
["Pustules en éruption"] = {
136246,
},
["Éruption de pustules"] = {
136247,
136248,
136249,
140499,
351094,
352095,
},
["Labyrinthe de la plate-forme de Durumu"] = {
136251,
136315,
},
["Legendary Events Cleanup Spell [INTERNAL ONLY]"] = {
136262,
},
["Points d'honneur +250"] = {
136267,
},
["Œil de serpent resplendissant"] = {
136269,
},
["Œil de serpent transparent"] = {
136270,
},
["Œil de serpent obstiné"] = {
136272,
},
["Œil de serpent contracté"] = {
136273,
},
["Œil de serpent d’assassin"] = {
136274,
},
["Œil de serpent mystérieux"] = {
136275,
},
["Honorary Brewmaster Keg"] = {
136280,
136281,
136285,
136288,
136290,
136291,
},
["Appel de Tortos"] = {
136294,
},
["Jaina Guardian Aura"] = {
136299,
},
["Jinyu Trap Kill Credit for Achievement"] = {
136300,
},
["Dwarf Trap Kill Credit for Achievement"] = {
136301,
},
["Pandaren Trap Kill Credit for Achievement"] = {
136302,
},
["Gnome Trap Kill Credit for Achievement"] = {
136303,
},
["Night Elf Trap Kill Credit for Achievement"] = {
136304,
},
["Torche de la force éteinte"] = {
136312,
},
["Rallumer la Torche de la force"] = {
136313,
},
["Siphon d'ombre"] = {
136319,
136987,
138312,
138313,
},
["Brawl Sound - Alliance, Pre-Fight (DNT)"] = {
136328,
},
["Brawl Sound - Horde, Fight (DNT)"] = {
136329,
},
["Nova en arc"] = {
136338,
149180,
},
["Nuage orageux"] = {
136340,
136345,
139900,
139901,
},
["Bouclier statique"] = {
136341,
136342,
136343,
},
["Déverrouiller la porte"] = {
136344,
},
["Guided Missile"] = {
136348,
136352,
},
["Flaming Head Visuals"] = {
136354,
},
["Flaming Head Explode"] = {
136356,
136365,
},
["Flaming Head Periodic"] = {
136369,
},
["Scared Pterodactyl Aura"] = {
136371,
},
["Rebond d’éclair bondissant"] = {
136373,
},
["Réputation envers les hozen des forêts"] = {
136375,
},
["Toucher de la lame rituelle"] = {
136377,
},
["Nalak Bonus"] = {
136381,
},
["Nalak Loot"] = {
136382,
139693,
},
["Invocation de têtes enflammées"] = {
136387,
},
["Bouncing Bolt Trigger"] = {
136397,
},
["Seconde chance de Taradormi"] = {
136399,
},
["Hurleciel cuirassé"] = {
136400,
},
["Manipulation mogu"] = {
136401,
},
["Summon Flaming Heads SetFacing"] = {
136402,
},
["Taradormi - Go Back in Time Flag"] = {
136404,
},
["Taradormi - Back to the Future Flag"] = {
136406,
},
["Taradormi - Go Back in Time Teleport"] = {
136407,
},
["Taradormi - Back to the Future Teleport"] = {
136408,
},
["Reverse Cast Attack Me"] = {
136412,
},
["Ame de Gara’jal"] = {
136423,
},
["Métamorphose : chèvre"] = {
136426,
136794,
},
["Kirin Tor Perimeter Ward Area Trigger Aura"] = {
136427,
},
["Kirin Tor Perimeter Ward Player Ping"] = {
136430,
},
["Yeux du Kirin Tor"] = {
136432,
},
["Charge du garde-périmètre du Kirin Tor"] = {
136436,
},
["Horion investi"] = {
136438,
136607,
},
["Kirin Tor Perimeter Ward Despawn Ping"] = {
136440,
},
["Invocation de navrecorne"] = {
136443,
296977,
300562,
},
["Charge de navrecorne"] = {
136444,
136649,
295093,
295094,
},
["Bond de saurok"] = {
136448,
136453,
136454,
136455,
136456,
136457,
136458,
136459,
136460,
},
["Sang congelé"] = {
136449,
136450,
136451,
136452,
136520,
137664,
},
["La peau des sauroks"] = {
136461,
138496,
},
["Rejeton d’Horridon"] = {
136471,
},
["Tir de riposte"] = {
136473,
142699,
147362,
173892,
426240,
},
["Enchaînement ardent"] = {
136475,
447395,
},
["Entaille de fusion"] = {
136478,
},
["Invocation d’esprit tordu"] = {
136481,
},
["Appeler la bête"] = {
136483,
136776,
137428,
},
["Grimoire venteux"] = {
136484,
},
["Twisted Spirit Charge at Summoner"] = {
136485,
},
["Détonation d’esprit"] = {
136486,
},
["Totem de nova de foudre"] = {
136487,
160854,
160864,
},
["Reverse Cast Twisted Spirit Summon"] = {
136488,
},
["Atteler un diablosaure"] = {
136496,
136497,
136499,
136529,
260709,
290895,
},
["Harnais pour diablosaure"] = {
136503,
},
["Destrier ignoble"] = {
136505,
},
["Distorsion d’esprit"] = {
136506,
140433,
},
["Porte des ténèbres"] = {
136508,
1266028,
},
["Trait d’esprit"] = {
136509,
},
["Liberté !"] = {
136510,
170624,
264137,
},
["Maléfice de confusion"] = {
136512,
136513,
},
["Saut vers le bord du nid"] = {
136518,
},
["Force Demon Creator to Ride Me"] = {
136522,
149079,
152139,
154279,
155737,
164022,
164023,
167605,
167606,
230341,
248281,
265716,
287276,
},
["Safety Net Trigger"] = {
136524,
},
["Invocation d’un esclave saurok"] = {
136527,
},
["Arme déflagrée"] = {
136528,
136538,
},
["Potion"] = {
136533,
396981,
},
["Piétiner un cafard d’Ihgaluk"] = {
136535,
},
["Ihgaluk Roach Aura"] = {
136536,
},
["Attack Dummy!"] = {
136537,
},
["Porte un œuf"] = {
136540,
158066,
298895,
},
["Inspiré par le lieutenant"] = {
136542,
},
["Invocation de foudre en boule"] = {
136543,
},
["Altar Destroyed Burst Visual"] = {
136545,
},
["Fetid Meat Pile Visual"] = {
136547,
},
["Lien au fétiche"] = {
136549,
},
["Zandalari Altar Destruction Effect"] = {
136550,
},
["Lier au fétiche"] = {
136551,
},
["Invocation de vers de sang"] = {
136552,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 1x"] = {
136553,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 2x"] = {
136554,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 3x"] = {
136555,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 4x"] = {
136556,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 5x"] = {
136557,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 6x"] = {
136558,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 7x"] = {
136559,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 8x"] = {
136560,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 9x"] = {
136561,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 10x"] = {
136562,
},
["Crasseux"] = {
136563,
136565,
136571,
142661,
324190,
428403,
428531,
},
["Zandalari Altar 3 Credit"] = {
136567,
},
["Emission de crasse"] = {
136568,
136595,
},
["Éclair gelé"] = {
136572,
136573,
},
["Flèche d’esprit"] = {
136578,
},
["Voile de l'âme"] = {
136579,
},
["Rayon d’âme"] = {
136580,
136924,
192474,
245286,
250751,
},
["Choc de l'âme"] = {
136581,
},
["Haut-de-forme de Sombrelune"] = {
136583,
},
["Sans peur"] = {
136584,
},
["Kill Credit: Direhorn vs Devilsaur"] = {
136588,
},
["Appeler Charpie"] = {
136597,
},
["Crasse tremblante d’élite"] = {
136598,
},
["Coiffe de pêche de Sombrelune"] = {
136600,
},
["Lâcher le drapeau"] = {
136601,
},
["Regard sévère"] = {
136603,
136616,
136618,
136619,
},
["Soumettre le ptérodactyle"] = {
136605,
136631,
},
["Protecteur saccage-soleil"] = {
136608,
},
["Sunreaver Perimeter Ward Player Ping"] = {
136609,
},
["Sunreaver Perimeter Ward Despawn Ping"] = {
136610,
},
["Charge du garde-périmètre saccage-soleil"] = {
136611,
},
["Sunreaver Perimeter Ward Area Trigger Aura"] = {
136612,
},
["Attraper un saurok"] = {
136613,
},
["Despawn Corpses"] = {
136624,
},
["Rage tourmentée"] = {
136625,
183418,
1300590,
},
["Occultation des Saccage-Soleil"] = {
136626,
136627,
136628,
136629,
136635,
137123,
},
["Assombrissement"] = {
136630,
1300246,
},
["Give Pterodactyl Participant Quest Credit"] = {
136633,
},
["Loa de férocité"] = {
136638,
},
["Loa de constitution"] = {
136642,
},
["Ihgaluk alpha"] = {
136643,
},
["Poison vivant"] = {
136645,
136646,
},
["Venomous Effusion Cosmetic Aura"] = {
136647,
},
["Libération de Loa"] = {
136648,
},
["Canalisation vers le prisonnier"] = {
136650,
},
["QA Test - Push Loot - Force Mailer"] = {
136651,
},
["Condensateur en charge"] = {
136652,
},
["Charge tranchante"] = {
136653,
136654,
149561,
164641,
164643,
168186,
168187,
406315,
406317,
406318,
406358,
406362,
406365,
406370,
406372,
406373,
406999,
413076,
},
["Appréhension de l’œil factionnaire"] = {
136655,
},
["Appréhendé"] = {
136657,
},
["Soul Rides Vehicle"] = {
136660,
},
["Choc de l'âme : inverser"] = {
136661,
},
["Zone d’effet de Griffe de l’esprit"] = {
136672,
},
["Condensateur épuisé"] = {
136674,
},
["Griffes de l’esprit"] = {
136676,
},
["Estourbir"] = {
136679,
},
["Frappe lacérante"] = {
136680,
152724,
268007,
303501,
351178,
351179,
351181,
375937,
442442,
1288485,
1288486,
},
["Cramponné au mur"] = {
136684,
},
["Invocation de chauves-souris"] = {
136685,
136686,
},
["Lotus de lune"] = {
136690,
136714,
136721,
137191,
137192,
452921,
},
["Chaînes électrifiées"] = {
136695,
},
["Cancel Mogu Manipulation on Death"] = {
136703,
},
["Invocation de débris de tombe"] = {
136705,
},
["Abomination incontrôlée"] = {
136709,
},
["Peste meurtrière"] = {
136710,
},
["Invocation d’ancêtres ressuscités"] = {
136715,
},
["Rugissement ignoble"] = {
136716,
},
["Soleil flamboyant"] = {
136719,
},
["Spores de sommeil"] = {
136722,
1292223,
},
["Effrayer les hurleciel"] = {
136726,
},
["Ruée fantôme"] = {
136727,
136736,
},
["Lightning Elemental Cosmetic"] = {
136731,
140753,
},
["Cosmetic - Freeze Legs (no anim)"] = {
136732,
140658,
},
["Ruée de dinosaure fantôme"] = {
136733,
136734,
136745,
},
["Détruire des offrandes zandalari"] = {
136735,
},
["Rune de la tempête"] = {
136737,
},
["Double balayage"] = {
136739,
136740,
136741,
136770,
138772,
138773,
138774,
143940,
162138,
162139,
162140,
251022,
251023,
260604,
260605,
260606,
307289,
307291,
307292,
},
["Entraves de foudre - bras gauche"] = {
136746,
},
["Saurok hache-viande"] = {
136747,
138398,
},
["Loa puissant"] = {
136749,
136931,
},
["Entraves - bras droit"] = {
136750,
},
["Barrage cosmique"] = {
136752,
136768,
137164,
137749,
1260286,
1260290,
1260301,
1260306,
1260741,
1263393,
1263614,
1263632,
},
["Serres lacérantes"] = {
136753,
215582,
222037,
222996,
222997,
259597,
265529,
269256,
278397,
465829,
1257780,
1257781,
1257782,
1265819,
1270822,
},
["Vol de l’âme"] = {
136754,
136756,
136757,
136758,
160590,
257226,
1297627,
1297628,
1297629,
},
["Mort du dieu-mastodonte"] = {
136755,
},
["Impact de charge de navrecorne"] = {
136759,
},
["Citoyen et guerrier"] = {
136760,
},
["Navrecorne irrésistible"] = {
136762,
},
["Idole de lien d'esprit"] = {
136764,
},
["Triple perforation"] = {
136767,
138768,
260610,
},
["Potion zandalari"] = {
136772,
},
["Férocité du jaguar"] = {
136775,
},
["Vitesse du jaguar"] = {
136777,
},
["Traqueur jaguar"] = {
136778,
},
["Point faible"] = {
136780,
136781,
238068,
},
["Etoile"] = {
136783,
},
["JZ TEST - Path Area Trigger"] = {
136785,
},
["Appel du tonnerre"] = {
136789,
191493,
260897,
334564,
334566,
334568,
378241,
421740,
},
["Elargissement arcanique"] = {
136792,
136798,
136804,
},
["Dino-soins"] = {
136797,
138770,
259417,
},
["Sewer Shark Spawn Spell"] = {
136802,
},
["Alerter la bête de combat"] = {
136803,
136805,
},
["Charge de bête de combat"] = {
136809,
},
["Charmer un hurleciel"] = {
136810,
},
["Invocation d’un basilic"] = {
136811,
217612,
361074,
},
["Fumet de viande"] = {
136816,
136818,
},
["Cri bestial"] = {
136817,
},
["Colonie de saurides !"] = {
136820,
},
["Volonté atrophiée"] = {
136822,
},
["Javelot de foudre"] = {
136828,
},
["PLOUF !"] = {
136831,
},
["Venin de sauride"] = {
136832,
271876,
},
["Spear Mouth Visual"] = {
136834,
},
["Jump to Gronn Jump Point"] = {
136835,
},
["Malveillant"] = {
136840,
338510,
},
["Explosion de limon"] = {
136841,
193938,
},
["Choc puissant"] = {
136844,
296691,
466835,
466836,
466837,
472215,
},
["Fouet de foudre"] = {
136845,
136846,
136850,
137499,
201097,
201099,
201100,
201101,
201308,
212014,
212015,
},
["Quicksilver Area Trigger"] = {
136849,
},
["Regard fixe de la mort"] = {
136854,
},
["Piégé"] = {
136857,
204195,
346191,
364683,
},
["Invocation d’un renfort saurok"] = {
136858,
},
["Fortifié"] = {
136864,
157252,
293709,
},
["Plaque d’armure réfléchissante"] = {
136865,
},
["Double rossée"] = {
136866,
137328,
137330,
139973,
139976,
},
["Vents mugissants"] = {
136867,
136869,
136876,
136877,
136879,
136889,
},
["Bouclier puissant"] = {
136868,
},
["Heurt de queue"] = {
136870,
1283467,
},
["Lightning Rod Summon Cosmetic"] = {
136873,
},
["Transformation du bâton de foudre"] = {
136874,
},
["Invocation d’un bâton de foudre"] = {
136875,
},
["Butin de Pandarie"] = {
136882,
142482,
142560,
142941,
142943,
144838,
145121,
145125,
145997,
146584,
148761,
149038,
149039,
149040,
149041,
149044,
149045,
149050,
149051,
},
["Damage Self 50%"] = {
136890,
},
["Call Lightning (Cosmetic, 4.0 scale)"] = {
136891,
},
["Invocation d'un tombeau de glace"] = {
136893,
136929,
},
["Lames couvertes de vif-argent"] = {
136897,
},
["Create Shockwave - Center"] = {
136900,
},
["Assaut algide"] = {
136903,
136904,
136910,
136911,
},
["Attaque tourbillonnante"] = {
136905,
136906,
},
["Create Shockwave - Left"] = {
136907,
},
["Create Shockwave - Right"] = {
136908,
},
["Incantation de Gura"] = {
136909,
},
["Rejeton de vif-argent"] = {
136912,
},
["Cueillette d’une rampante venimeuse"] = {
136915,
},
["Pick Target For Ground and Pound"] = {
136916,
},
["Create Shockwave - Leftmost"] = {
136920,
},
["Create Shockwave - Rightmost"] = {
136921,
},
["Effet d’écran de Morsure de givre"] = {
136926,
},
["Effacer les tombes"] = {
136927,
},
["Changement d’âme"] = {
136930,
136947,
},
["Personnages-joueurs proches"] = {
136936,
},
["Capture d’âme"] = {
136945,
290207,
290208,
290214,
290219,
},
["En train d’être mangé"] = {
136946,
},
["Déplacer"] = {
136948,
139110,
139214,
140583,
263992,
263997,
264298,
264300,
1266107,
},
["HMC Dummy Effect Demon Creator 2"] = {
136949,
},
["Jeter la rampante"] = {
136950,
},
["Anneau d’anima"] = {
136954,
136955,
136956,
136957,
136958,
136959,
136960,
136962,
138671,
138672,
138673,
138674,
138675,
138676,
138978,
},
["Lancer du mande-bête"] = {
136963,
},
["Hache lancée"] = {
136964,
},
["Explosion de chaudron débordant"] = {
136965,
},
["Bol de chaudron explosif"] = {
136966,
},
["Loot Pterodactyl Hatchling Ping"] = {
136968,
},
["Siphon de résonance"] = {
136970,
},
["Créature d’esprit"] = {
136972,
},
["See Spirits Within (Mod Aura Vision 1)"] = {
136973,
},
["Disparition du soleil"] = {
136975,
},
["Rugissement de liberté"] = {
136976,
},
["Exsanguination"] = {
136978,
136979,
136981,
137689,
137690,
137691,
137692,
137696,
1300794,
1300797,
},
["Lune"] = {
136982,
},
["Trait de sang"] = {
136985,
165122,
174574,
256099,
260879,
263502,
264737,
264741,
265084,
274017,
274284,
274992,
274993,
276435,
276436,
277643,
278963,
288962,
308355,
453874,
455588,
1214362,
1301762,
1301764,
},
["Imprégnation loa"] = {
136988,
},
["Soins de l'ombre"] = {
136993,
},
["Invocation d’un assemblage désactivé"] = {
136994,
137688,
},
["Mutagène mortel"] = {
136995,
},
["Invocation d'un assemblage enterré"] = {
136996,
137672,
},
["Invocation d'un assemblage défectueux"] = {
136997,
137701,
},
["Invocation d’un assemblage décati"] = {
136998,
137695,
},
["Œil brûlant trouvé"] = {
137002,
},
["Disparition de la lune"] = {
137003,
},
["Chevalier de la mort"] = {
137005,
205352,
},
["Chevalier de la mort Givre"] = {
137006,
},
["Chevalier de la mort Impie"] = {
137007,
},
["Chevalier de la mort Sang"] = {
137008,
},
["Druide"] = {
137009,
226997,
302329,
},
["Druide Gardien"] = {
137010,
},
["Druide Farouche"] = {
137011,
},
["Druide Restauration"] = {
137012,
},
["Druide Equilibre"] = {
137013,
},
["Chasseur"] = {
137014,
226996,
295682,
},
["Chasseur Maîtrise des bêtes"] = {
137015,
},
["Chasseur Précision"] = {
137016,
},
["Chasseur Survie"] = {
137017,
},
["Mage"] = {
137018,
226995,
462084,
},
["Mage Feu"] = {
137019,
462085,
1256911,
},
["Mage Givre"] = {
137020,
462086,
1256913,
1285457,
},
["Mage Arcanes"] = {
137021,
462083,
1256909,
},
["Moine Maître brasseur"] = {
137023,
},
["Moine Tisse-brume"] = {
137024,
428200,
},
["Moine Marche-vent"] = {
137025,
},
["Paladin"] = {
137026,
205358,
226994,
},
["Paladin Vindicte"] = {
137027,
412314,
},
["Paladin Protection"] = {
137028,
},
["Paladin Sacré"] = {
137029,
428076,
},
["Prêtre"] = {
137030,
226993,
},
["Prêtre Sacré"] = {
137031,
},
["Prêtre Discipline"] = {
137032,
},
["Prêtre Ombre"] = {
137033,
},
["Voleur"] = {
137034,
226989,
},
["Voleur Finesse"] = {
137035,
316590,
},
["Voleur Hors-la-loi"] = {
137036,
},
["Voleur Assassinat"] = {
137037,
},
["Chaman"] = {
137038,
226987,
},
["Chaman Restauration"] = {
137039,
},
["Chaman Élémentaire"] = {
137040,
},
["Chaman Amélioration"] = {
137041,
},
["Démoniste"] = {
137042,
157902,
157903,
226977,
462112,
462481,
},
["Démoniste Affliction"] = {
137043,
462111,
1256906,
},
["Démoniste Démonologie"] = {
137044,
462113,
1256907,
},
["Supercharge des conduits"] = {
137045,
137073,
137146,
137150,
138032,
139872,
},
["Démoniste Destruction"] = {
137046,
462114,
1256908,
},
["Guerrier"] = {
137047,
205410,
226978,
299981,
458015,
458018,
},
["Guerrier Protection"] = {
137048,
},
["Guerrier Armes"] = {
137049,
299985,
},
["Guerrier Fureur"] = {
137050,
},
["Vérification de proximité de Primordius"] = {
137051,
137052,
},
["Œil aveugle trouvé"] = {
137053,
},
["Œil froid trouvé"] = {
137054,
},
["Destruction de jarres d’âmes"] = {
137063,
},
["Primordius Intro Cosmetic"] = {
137064,
},
["Jarre d’âme"] = {
137065,
},
["Imprégnation de vie"] = {
137068,
397354,
},
["Lance de récupération"] = {
137070,
137072,
},
["Moulinets de lance"] = {
137077,
137079,
},
["Arcane Orb - Visual"] = {
137078,
},
["Test Spell 2"] = {
137080,
193646,
256466,
},
["Chaleur corporelle"] = {
137084,
},
["Brumes"] = {
137086,
},
["Œil pâle trouvé"] = {
137089,
},
["Summon Fog Beast - White [DNT]"] = {
137090,
},
["White Fog Beast Invisibility"] = {
137092,
},
["Esprit sans repos"] = {
137093,
137094,
146317,
},
["Percer le voile"] = {
137095,
341274,
341275,
1245483,
},
["Échelle : 10%"] = {
137098,
295563,
},
["Lien de l’eau"] = {
137099,
137100,
},
["Shipyard Progression Scenario - Night Skybox"] = {
137101,
},
["Lumière crue"] = {
137103,
137104,
137152,
},
["IoTK - Mines/Forge - Itoka Encounter - Ball Lightning - Create Area Trigger (NLC)"] = {
137109,
},
["Poigne du tombeau"] = {
137110,
137111,
137112,
},
["Explosion de foudre (périodique)"] = {
137113,
},
["Attracteur de foudre"] = {
137114,
},
["Invocation d’esprit sans repos"] = {
137116,
},
["Floraison de lotus de lune"] = {
137118,
},
["Entrer dans un sarcophage proche"] = {
137119,
},
["Projection d’étoile"] = {
137120,
137139,
},
["Drain d’esprit"] = {
137125,
137128,
138872,
265511,
310163,
319310,
337705,
337709,
1294760,
},
["Cosmetic Black Cloud"] = {
137126,
},
["Invocation d'un esprit drainant"] = {
137127,
},
["Etoile déferlante"] = {
137129,
137130,
139561,
139565,
},
["Colonne de tonnerre"] = {
137132,
},
["Cosmetic - Ghost Aura"] = {
137135,
137321,
137549,
137649,
151033,
},
["Invocation d'Aile-Tonnerre"] = {
137136,
140559,
},
["Etat de l’étoile"] = {
137138,
138039,
138140,
},
["Entaille d’esprit"] = {
137140,
137560,
},
["Ciel étoilé"] = {
137141,
137193,
},
["Anneau de tonnerre"] = {
137142,
224862,
},
["Eau conductrice"] = {
137145,
137168,
137276,
137277,
137340,
137676,
137694,
137978,
138470,
138568,
138647,
},
["Circuits surchargés"] = {
137153,
137169,
137170,
137171,
137176,
140210,
},
["Phase 1 - Rendezvous"] = {
137156,
},
["Phase 2 Credit"] = {
137157,
},
["Phase 3 Credit"] = {
137158,
},
["Scenario Completion Credit"] = {
137159,
139547,
140173,
},
["Lancer foudroyant"] = {
137161,
137167,
137173,
137175,
137180,
137370,
137371,
140567,
140580,
140594,
140595,
140597,
140605,
140606,
140612,
},
["Rafale lumineuse"] = {
137165,
194445,
197716,
251580,
427601,
427603,
1227876,
},
["Transformation bénie"] = {
137181,
137198,
137199,
},
["Innervation tonnante"] = {
137476,
137477,
},
["Generic - Despawn Persistent Area Auras (100 yards)"] = {
137182,
},
["Ciel ensoleillé"] = {
137183,
},
["Invocation d’un œil sévère"] = {
137185,
},
["Éclair focalisé"] = {
137194,
137389,
137399,
137422,
137423,
137425,
137429,
137437,
139203,
139206,
139209,
139210,
139233,
193611,
193617,
201297,
201301,
215630,
215631,
215632,
338322,
},
["Cacher le lotus de lune"] = {
137195,
},
["Réapparition d’un lotus de lune"] = {
137196,
},
["Invocation d’un faucon-de-sang saccage-soleil"] = {
137197,
},
["Esprit loa béni"] = {
137200,
137201,
137202,
137203,
137287,
},
["Blessed Time Out Visual"] = {
137204,
},
["Feu et soufre"] = {
137209,
196408,
348519,
348528,
348532,
348539,
351808,
351810,
351811,
351824,
351833,
},
["Assemblage de la statue"] = {
137217,
},
["Chevaucher un ptérodactyle volant"] = {
137218,
},
["Surcharge de magma"] = {
137221,
},
["Floor Teleport Dummy"] = {
137222,
137234,
},
["Invocation d’un orbe de téléportation couplé"] = {
137223,
},
["Transformation de la boule de foudre"] = {
137224,
},
["Porte la tête"] = {
137225,
},
["Summon Downward Transport Stalker"] = {
137235,
},
["Forme de dino"] = {
137237,
138771,
},
["Fléchette somnifère"] = {
137238,
},
["Summon Upward Transport Stalker"] = {
137239,
},
["Carapace fendue"] = {
137240,
},
["Charger le mur"] = {
137241,
137242,
137243,
137244,
},
["Create Zandalari Pursuer"] = {
137245,
},
["Clearcasting Trigger"] = {
137248,
},
["Spirit Mask"] = {
137251,
138860,
},
["Sentinelle"] = {
137254,
139808,
157609,
199130,
206817,
232176,
232185,
232398,
236348,
284720,
284721,
284727,
284728,
285846,
301410,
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
["Moganite chargée"] = {
137257,
},
["Force Passengers Back to Thunderwing"] = {
137258,
},
["Larguer la moganite chargée"] = {
137259,
},
["Essence de moganite"] = {
137262,
},
["Hop !"] = {
137263,
365365,
365367,
365375,
},
["Give Player Jump on Me Button"] = {
137264,
},
["Periodic Button Tech Applicator"] = {
137265,
},
["Saut vers le navire"] = {
137266,
},
["Voix du roi-tonnerre"] = {
137270,
},
["Transformation ombreuse"] = {
137271,
137284,
},
["Create Zandalari Pursuers Wave 2"] = {
137272,
},
["Create Zandalari Pursuers Wave 3"] = {
137273,
},
["Le fabuleux trésor du roi-tonnerre"] = {
137275,
},
["Sarcophagus Effect Dummy"] = {
137278,
},
["General Trigger 5 to Current Target"] = {
137279,
},
["Enterré vivant !"] = {
137280,
},
["Sélectionneur de sort"] = {
137281,
231045,
274318,
},
["Marque de Taoshi"] = {
137282,
},
["Bénédiction du navrecorne"] = {
137291,
},
["Bénédiction de l’hydre"] = {
137292,
},
["Bénédiction du faucon"] = {
137293,
},
["Mal de tête"] = {
137294,
1251620,
1251622,
1251623,
},
["Trigger Guardian Tak'u Event"] = {
137295,
},
["Amélioration magistrale"] = {
137296,
},
["Déploiement de la bombe de mana tactique"] = {
137297,
137487,
137489,
},
["See Tactical Mana Bomb Placement - Boat Locations"] = {
137298,
137515,
},
["Sacrifice final"] = {
137299,
137345,
299890,
304729,
306800,
318234,
322352,
},
["Don béni"] = {
137303,
},
["Golem Event - Fire Beam"] = {
137304,
},
["Golem Event - Earth Beam"] = {
137305,
},
["Golem Event - Water Beam"] = {
137306,
},
["Golem Event - Wind Beam"] = {
137307,
},
["Annuler Journée"] = {
137308,
},
["Infiltration du débarcadère de la mer des Tempêtes"] = {
137309,
140639,
140683,
},
["Create Zandalari Pursuer Boss"] = {
137310,
},
["Mettre K.-O."] = {
137311,
139335,
211139,
},
["Ambush Override Aura"] = {
137312,
},
["Tir de désarçonnement"] = {
137314,
137342,
137354,
},
["Ping Boss For Dismount"] = {
137316,
},
["Arcane Force Shield Yellow"] = {
137317,
},
["Tisse-brume"] = {
137319,
198920,
223241,
226727,
},
["Cosmetic - Buried Aura"] = {
137322,
},
["Échelle des passagers"] = {
137324,
137325,
},
["Saurok Despawn Trigger"] = {
137327,
},
["Barrière d’esprit"] = {
137329,
273040,
},
["Bête des cauchemars"] = {
137332,
137341,
137375,
},
["Invocation d’un esprit guerrier mogu"] = {
137333,
},
["Rage de Kros"] = {
137334,
},
["Saurok Death Trigger"] = {
137335,
},
["Explosion de la bombe de mana tactique"] = {
137337,
137486,
137488,
},
["Thunderstorm - Test"] = {
137343,
},
["Courroux des Loas"] = {
137344,
137347,
282736,
},
["Brûler les navires de l’Alliance"] = {
137346,
},
["Remove Tak'u's Aura"] = {
137348,
},
["Remove Tak'u's Wind Buff"] = {
137349,
},
["Esprit loa ombreux"] = {
137350,
137351,
137352,
137353,
137395,
137520,
},
["Remove Tak'u's Fire Buff"] = {
137355,
},
["Remove Tak'u's Earth Buff"] = {
137356,
},
["Remove Tak'u's Water Buff"] = {
137357,
},
["Cosmetic - Turn Invisible"] = {
137358,
},
["Ame marquée"] = {
137359,
},
["Pickup Items"] = {
137373,
},
["Détonation de l’éclair focalisé"] = {
137374,
139211,
},
["Lightning Field Trigger"] = {
137377,
},
["Face Breath Point"] = {
137379,
},
["Lurker State"] = {
137380,
},
["Cosmetic - Soul Harvest"] = {
137383,
},
["Briseur de combo"] = {
137384,
262107,
},
["Summon Mogu Warrior Spirit (Beam)"] = {
137386,
},
["Apparition de rôdeur"] = {
137387,
},
["Don ombreux"] = {
137390,
137407,
},
["Éveil des rôdeurs"] = {
137394,
},
["Assombrissement des rôdeurs"] = {
137396,
},
["Courroux de l’esprit"] = {
137397,
137400,
137402,
1308093,
1308125,
1308437,
1308479,
1308639,
},
["Shadowed Time Out Visual"] = {
137398,
},
["Larmes du soleil"] = {
137404,
137405,
138744,
138745,
138746,
},
["Dénonciation des rôdeurs"] = {
137406,
140128,
},
["Éventail de flammes"] = {
137408,
137409,
},
["Radiance incandescente"] = {
137410,
137411,
137474,
137475,
139412,
155277,
155382,
155484,
},
["Flammes de la passion"] = {
137412,
137414,
137415,
137416,
137417,
},
["Comète de glace"] = {
137418,
137419,
137420,
137495,
137722,
137723,
137739,
138795,
138797,
138798,
138799,
140855,
170032,
231413,
231414,
231419,
},
["Glace fondue"] = {
137421,
},
["Grêle de flèches"] = {
137424,
137509,
},
["Shadowy Suicide - Visual Only"] = {
137426,
},
["Guardian Tak'u 0% Energy"] = {
137430,
},
["Guardian Tak'u - Regen Energy"] = {
137431,
},
["Contrôle d’Horridon"] = {
137433,
137442,
137443,
137444,
},
["Face Suen"] = {
137436,
137724,
},
["Ombres glaciales"] = {
137439,
137440,
137725,
},
["Explosifs livrés"] = {
137441,
},
["Invocation d’un orbe de contrôle"] = {
137445,
137447,
137448,
137449,
},
["Follow Slowing Aura"] = {
137450,
},
["Reverse Cast Follow Slowing Aura"] = {
137451,
},
["Golem Re-Animate Dust Explosion"] = {
137453,
},
["Advance to Step 3"] = {
137454,
},
["Rugissement perçant"] = {
137457,
138766,
260344,
393832,
458092,
1281531,
},
["Appel redoutable"] = {
137458,
},
["Feu du Serpent"] = {
137463,
137578,
},
["Courroux du navrecorne"] = {
137464,
137518,
},
["Ondes de l’hydre"] = {
137465,
},
["Bourrasques du faucon"] = {
137466,
137537,
137539,
},
["See Tactical Mana Bomb Placement - Crate Locations"] = {
137467,
137513,
},
["See Tactical Mana Bomb Placement - Construct Locations"] = {
137468,
137514,
},
["Wall Explosion Scene Phase"] = {
137469,
},
["Event Dummy Controller"] = {
137470,
},
["Acclamations pour le manège"] = {
137471,
},
["Allumage de mèche"] = {
137472,
228816,
228822,
228823,
456523,
1264333,
1264334,
},
["Faire exploser la bombe"] = {
137473,
},
["Stand Variation 0 Loop"] = {
137478,
},
["Fissure de foudre"] = {
137479,
137480,
137484,
137485,
139464,
139467,
139468,
140031,
},
["Wall Explosion Scene"] = {
137490,
},
["Inferno nucléaire"] = {
137491,
137492,
137524,
},
["Hail of Arrows Targetting"] = {
137496,
},
["Quémander de la nourriture"] = {
137500,
},
["Construction d’un assemblage"] = {
137503,
},
["Armure explosive"] = {
137505,
254970,
},
["Rayon de feu spirituel"] = {
137508,
137511,
139895,
254971,
254979,
255007,
255008,
265455,
265456,
267305,
},
["Chaîne brisée"] = {
137522,
},
["Brûler les navires de la Horde"] = {
137523,
},
["Explosion du mur"] = {
137525,
},
["Incuber"] = {
137526,
1292904,
},
["Nourrir les petits"] = {
137528,
159186,
},
["Conduction de l’éclair focalisé"] = {
137530,
},
["Force des flots"] = {
137531,
137715,
137716,
137717,
137718,
138688,
138689,
140863,
220628,
220636,
220638,
246729,
277044,
277045,
},
["Invocation d’une étincelle d’énergie"] = {
137538,
},
["Départ de tornade"] = {
137540,
},
["Éclair chargé"] = {
137542,
162257,
162261,
162263,
220569,
220581,
220597,
259744,
266056,
288128,
288129,
303607,
368294,
1219712,
1237033,
},
["Éclair chargé (périodique)"] = {
137543,
},
["Invocation de métal énergisé"] = {
137544,
},
["Lancer de métal énergisé"] = {
137545,
},
["Toss Energized Metal Targetting"] = {
137547,
},
["Wall Exploded: Scenario Credit"] = {
137548,
},
["Désir de vivre"] = {
137551,
},
["Carapace de cristal"] = {
137552,
137633,
137648,
398391,
},
["Oondasta Bonus"] = {
137554,
},
["Overwhelming Power Visual Effect"] = {
137557,
},
["Charge des cristaux de divination"] = {
137564,
231646,
},
["Panda roux"] = {
137568,
},
["Intro Scene Completion"] = {
137571,
},
["Ébranlement"] = {
137574,
183752,
183781,
195439,
218903,
1305390,
1305393,
1313472,
},
["Niveau du conduit"] = {
137581,
137606,
137607,
137611,
139271,
139272,
139273,
},
["DEBUG - Evaluate Modifier Tree"] = {
137583,
},
["Haleur de cargaisons"] = {
137589,
},
["Tempus repit"] = {
137590,
},
["Haste Trigger"] = {
137592,
},
["Fortitude Trigger"] = {
137594,
},
["Lightning Strike Charges Trigger"] = {
137595,
},
["Capacitance"] = {
137596,
266511,
306873,
1270724,
},
["Protection du roi-tonnerre"] = {
137598,
},
["Thunder Forge Channel"] = {
137599,
},
["Combat Dummy Count Down"] = {
137600,
},
["Controller Aura"] = {
137601,
},
["Electrocution"] = {
137604,
155201,
156473,
156474,
161769,
},
["Eau électrifiée"] = {
137605,
137608,
137609,
137610,
141086,
141087,
141088,
141089,
141090,
141091,
141092,
141093,
292964,
303471,
362970,
398760,
468661,
468723,
468741,
1215071,
1215089,
1215124,
1215137,
},
["Sol traître"] = {
137614,
137629,
},
["Invasion de la Légion - POI 1"] = {
137615,
208133,
},
["Transformation du ritualiste"] = {
137618,
137898,
137899,
137900,
137902,
137903,
137904,
137906,
137944,
137945,
137946,
137947,
137948,
137949,
137951,
137952,
137953,
137954,
137955,
137956,
137957,
137958,
137959,
137960,
},
["Trigger Guardian Tak'u Event - Instruction"] = {
137624,
},
["Lightning Empowerment Cast"] = {
137625,
},
["Trigger Guardian Tak'u Event - Instruction - Stop"] = {
137628,
},
["Trigger Guardian Tak'u Event - Reset Scout"] = {
137630,
},
["Lightning Empowerment Impact"] = {
137631,
},
["Surcharge !"] = {
137632,
140973,
140974,
210538,
213896,
215428,
277473,
277474,
387977,
460582,
474419,
474430,
474432,
1300222,
},
["Sewer Entrance/Exit Visual"] = {
137634,
},
["Travel to TK Citadel"] = {
137635,
},
["Se rendre à l’entrée des égouts"] = {
137636,
},
["Tempête, Terre et Feu"] = {
137639,
138080,
138081,
138083,
138104,
138121,
138123,
138130,
178452,
178453,
196860,
229852,
229853,
229855,
229856,
229860,
229861,
229862,
231627,
236177,
236178,
236179,
411102,
},
["Ame obscurcie"] = {
137650,
},
["Retour de lance"] = {
137651,
137712,
137713,
137714,
},
["Rage du combat"] = {
137653,
186480,
251350,
261175,
277038,
357870,
455869,
456513,
1234585,
1264036,
},
["Lance enchâssée"] = {
137658,
},
["Échardes"] = {
137665,
137667,
},
["Apparition d’œil de Durumu"] = {
137674,
139077,
},
["[TEST] Burst of Speed"] = {
137681,
137682,
},
["Défense affaiblie"] = {
137683,
},
["Launch Spear Targeting"] = {
137684,
},
["Contrôleur de technique"] = {
137719,
},
["Trigger Lu'lin"] = {
137720,
},
["Trigger Suen"] = {
137721,
},
["Cancel Submerge"] = {
137726,
},
["Kill Credit: Scout Captain Elsia"] = {
137728,
},
["Coup de hache"] = {
137732,
461882,
},
["Crachement de givre"] = {
137733,
137734,
},
["Light of Day Controller"] = {
137738,
},
["Kill Credit: Scout Captain Daelin"] = {
137741,
},
["Crachement arcanique"] = {
137742,
137743,
},
["Magie dévorante"] = {
137746,
},
["Élixir de la lune de jade"] = {
137755,
},
["Grèves en acier hanté"] = {
137766,
},
["Bassinet en acier hanté"] = {
137767,
},
["Bottines en acier hanté"] = {
137768,
},
["Grand heaume en acier hanté"] = {
137769,
},
["Bottes de guerre en acier hanté"] = {
137770,
},
["Protège-front en acier hanté"] = {
137771,
},
["Gantelets artisanaux du gladiateur effroyable en écailles"] = {
137772,
},
["Heaume artisanal du gladiateur effroyable en écailles"] = {
137773,
},
["Garde-jambes artisanaux du gladiateur effroyable en écailles"] = {
137774,
},
["Epaulières artisanales du gladiateur effroyable en écailles"] = {
137775,
},
["Fermoir de cruauté artisanal du gladiateur effroyable"] = {
137776,
},
["Fermoir de méditation artisanal du gladiateur effroyable"] = {
137777,
},
["Grèves d’empressement artisanales du gladiateur effroyable"] = {
137778,
},
["Grèves de méditation artisanales du gladiateur effroyable"] = {
137779,
},
["Brassards de prouesse artisanaux du gladiateur effroyable"] = {
137780,
},
["Brassards de méditation artisanaux du gladiateur effroyable"] = {
137781,
},
["Corselet ornementé artisanal du gladiateur effroyable"] = {
137782,
},
["Gants ornementés artisanaux du gladiateur effroyable"] = {
137783,
},
["Bassinet ornementé artisanal du gladiateur effroyable"] = {
137784,
},
["Cuissards ornementés artisanaux du gladiateur effroyable"] = {
137785,
},
["Spallières ornementées artisanales du gladiateur effroyable"] = {
137786,
},
["Ceinturon de précision artisanal du gladiateur effroyable"] = {
137787,
},
["Ceinturon de prouesse artisanal du gladiateur effroyable"] = {
137788,
},
["Bottes de guerre de cruauté artisanales du gladiateur effroyable"] = {
137789,
},
["Bottes de guerre d’empressement artisanales du gladiateur effroyable"] = {
137790,
},
["Plaques de bras d’expertise artisanales du gladiateur effroyable"] = {
137791,
},
["Plaques de bras d’empressement artisanales du gladiateur effroyable"] = {
137792,
},
["Plastron artisanal du gladiateur effroyable en plaques"] = {
137793,
},
["Gantelets artisanaux du gladiateur effroyable en plaques"] = {
137794,
},
["Heaume artisanal du gladiateur effroyable en plaques"] = {
137795,
},
["Garde-jambes artisanaux du gladiateur effroyable en plaques"] = {
137796,
},
["Epaulières artisanales du gladiateur effroyable en plaques"] = {
137797,
},
["Gants artisanaux du gladiateur effroyable en peau de dragon"] = {
137809,
},
["Heaume artisanal du gladiateur effroyable en peau de dragon"] = {
137810,
},
["Garde-jambes artisanaux du gladiateur effroyable en peau de dragon"] = {
137811,
},
["Robe artisanale du gladiateur effroyable en peau de dragon"] = {
137812,
},
["Spallières artisanales du gladiateur effroyable en peau de dragon"] = {
137813,
},
["Ceinture de méditation artisanale du gladiateur effroyable"] = {
137814,
},
["Protège-tibias de méditation artisanaux du gladiateur effroyable en cuir"] = {
137815,
},
["Manchettes de méditation artisanales du gladiateur effroyable"] = {
137816,
},
["Gants artisanaux du gladiateur effroyable en cuir de kodo"] = {
137817,
},
["Heaume artisanal du gladiateur effroyable en cuir de kodo"] = {
137818,
},
["Garde-jambes artisanaux du gladiateur effroyable en cuir de kodo"] = {
137819,
},
["Robe artisanale du gladiateur effroyable en cuir de kodo"] = {
137820,
},
["Spallières artisanales du gladiateur effroyable en cuir de kodo"] = {
137821,
},
["Ceinture de cruauté artisanale du gladiateur effroyable"] = {
137822,
},
["Protège-tibias d’empressement artisanaux du gladiateur effroyable en cuir"] = {
137823,
},
["Manchettes de prouesse artisanales du gladiateur effroyable"] = {
137824,
},
["Gants artisanaux du gladiateur effroyable en peau de wyrm"] = {
137825,
},
["Heaume artisanal du gladiateur effroyable en peau de wyrm"] = {
137826,
},
["Garde-jambes artisanaux du gladiateur effroyable en peau de wyrm"] = {
137827,
},
["Robe artisanale du gladiateur effroyable en peau de wyrm"] = {
137828,
},
["Spallières artisanales du gladiateur effroyable en peau de wyrm"] = {
137829,
},
["Baudrier de cruauté artisanal du gladiateur effroyable"] = {
137830,
},
["Bottes d’empressement artisanales du gladiateur effroyable"] = {
137831,
},
["Couvre-bras de précision artisanaux du gladiateur effroyable"] = {
137832,
},
["Gants artisanaux du gladiateur effroyable en peau-de-fer"] = {
137833,
},
["Heaume artisanal du gladiateur effroyable en peau-de-fer"] = {
137834,
},
["Garde-jambes artisanaux du gladiateur effroyable en peau-de-fer"] = {
137835,
},
["Spallières artisanales du gladiateur effroyable en peau-de-fer"] = {
137836,
},
["Tunique artisanale du gladiateur effroyable en peau-de-fer"] = {
137837,
},
["Gants artisanaux du gladiateur effroyable en cuivrepeau"] = {
137838,
},
["Heaume artisanal du gladiateur effroyable en cuivrepeau"] = {
137839,
},
["Garde-jambes artisanaux du gladiateur effroyable en cuivrepeau"] = {
137840,
},
["Spallières artisanales du gladiateur effroyable en cuivrepeau"] = {
137841,
},
["Tunique artisanale du gladiateur effroyable en cuivrepeau"] = {
137842,
},
["Baudrier de précision artisanal du gladiateur effroyable"] = {
137843,
},
["Bottes de cruauté artisanales du gladiateur effroyable"] = {
137844,
},
["Couvre-bras d’empressement artisanaux du gladiateur effroyable"] = {
137845,
},
["Tunique en cuir artisanale du gladiateur effroyable"] = {
137846,
},
["Gants en cuir artisanaux du gladiateur effroyable"] = {
137847,
},
["Heaume en cuir artisanal du gladiateur effroyable"] = {
137848,
},
["Garde-jambes en cuir artisanaux du gladiateur effroyable"] = {
137849,
},
["Spallières en cuir artisanales du gladiateur effroyable"] = {
137850,
},
["Liens de cruauté artisanaux du gladiateur effroyable"] = {
137851,
},
["Liens de précision artisanaux du gladiateur effroyable"] = {
137852,
},
["Solerets de cruauté artisanaux du gladiateur effroyable"] = {
137853,
},
["Solerets d’empressement artisanaux du gladiateur effroyable"] = {
137854,
},
["Garde-poignets d’empressement artisanaux du gladiateur effroyable"] = {
137855,
},
["Garde-poignets de précision artisanaux du gladiateur effroyable"] = {
137856,
},
["Cotte d’anneaux artisanale du gladiateur effroyable"] = {
137857,
},
["Gantelets en anneaux artisanaux du gladiateur effroyable"] = {
137858,
},
["Heaume en anneaux artisanal du gladiateur effroyable"] = {
137859,
},
["Jambières en anneaux artisanales du gladiateur effroyable"] = {
137860,
},
["Spallières en anneaux artisanales du gladiateur effroyable"] = {
137861,
},
["Sangle de méditation artisanale du gladiateur effroyable"] = {
137862,
},
["Protège-tibias d’empressement artisanaux du gladiateur effroyable en mailles"] = {
137863,
},
["Protège-tibias de méditation artisanaux du gladiateur effroyable en mailles"] = {
137864,
},
["Bracières de prouesse artisanales du gladiateur effroyable"] = {
137865,
},
["Bracières de méditation artisanales du gladiateur effroyable"] = {
137866,
},
["Armure artisanale du gladiateur effroyable en mailles annelées"] = {
137867,
},
["Gantelets artisanaux du gladiateur effroyable en mailles annelées"] = {
137868,
},
["Heaume artisanal du gladiateur effroyable en mailles annelées"] = {
137869,
},
["Jambières artisanales du gladiateur effroyable en mailles annelées"] = {
137870,
},
["Spallières artisanales du gladiateur effroyable en mailles annelées"] = {
137871,
},
["Armure rivetée artisanale du gladiateur effroyable"] = {
137872,
},
["Gantelets rivetés artisanaux du gladiateur effroyable"] = {
137873,
},
["Heaume riveté artisanal du gladiateur effroyable"] = {
137874,
},
["Jambières rivetées artisanales du gladiateur effroyable"] = {
137875,
},
["Spallières rivetées artisanales du gladiateur effroyable"] = {
137876,
},
["Sangle de cruauté artisanale du gladiateur effroyable"] = {
137877,
},
["Cotte de mailles artisanale du gladiateur effroyable"] = {
137878,
},
["Gantelets artisanaux du gladiateur effroyable en mailles"] = {
137879,
},
["Heaume artisanal du gladiateur effroyable en mailles"] = {
137880,
},
["Jambières artisanales du gladiateur effroyable en mailles"] = {
137881,
},
["Spallières en mailles artisanales du gladiateur effroyable"] = {
137882,
},
["Invocation d’une essence des tempêtes"] = {
137883,
},
["Invocation d’un élémentaire de foudre"] = {
137885,
145000,
191716,
391410,
},
["Blood Beam Cosmetic"] = {
137886,
},
["Complete Quest"] = {
137887,
161822,
161870,
162463,
165885,
165887,
165888,
167134,
},
["Jeremy's Test Missile"] = {
137888,
},
["Force Cast Threat"] = {
137890,
},
["Destin contre nature"] = {
137891,
137893,
137943,
137950,
137962,
137963,
137964,
137965,
137967,
137972,
137975,
137986,
},
["Diffusion de la foudre"] = {
137905,
},
["Cape de cruauté artisanale du gladiateur effroyable"] = {
137907,
},
["Pèlerine de prouesse artisanale du gladiateur effroyable"] = {
137908,
},
["Corde de cruauté artisanale du gladiateur effroyable"] = {
137909,
},
["Corde de précision artisanale du gladiateur effroyable"] = {
137910,
},
["Corde de méditation artisanale du gladiateur effroyable"] = {
137911,
},
["Bottines de cruauté artisanales du gladiateur effroyable"] = {
137912,
},
["Bottines d’empressement artisanales du gladiateur effroyable"] = {
137913,
},
["Bottines de méditation artisanales du gladiateur effroyable"] = {
137914,
},
["Crispins de précision artisanaux du gladiateur effroyable"] = {
137915,
},
["Crispins de prouesse artisanaux du gladiateur effroyable"] = {
137916,
},
["Crispins de méditation artisanaux du gladiateur effroyable"] = {
137917,
},
["Drapé de cruauté artisanal du gladiateur effroyable"] = {
137918,
},
["Invoquer l’esprit de la Grue"] = {
138186,
138189,
138207,
},
["Drapé de prouesse artisanal du gladiateur effroyable"] = {
137919,
},
["Drapé de méditation artisanal du gladiateur effroyable"] = {
137920,
},
["Garde-mains artisanaux du gladiateur effroyable en soie"] = {
137921,
},
["Capuche artisanale du gladiateur effroyable en soie"] = {
137922,
},
["Chausses artisanales du gladiateur effroyable en soie"] = {
137923,
},
["Robe artisanale du gladiateur effroyable en soie"] = {
137924,
},
["Amict artisanal du gladiateur effroyable en soie"] = {
137925,
},
["Gants artisanaux du gladiateur effroyable en étoffe lunaire"] = {
137926,
},
["Heaume artisanal du gladiateur effroyable en étoffe lunaire"] = {
137927,
},
["Jambières artisanales du gladiateur effroyable en étoffe lunaire"] = {
137928,
},
["Robe artisanale du gladiateur effroyable en étoffe lunaire"] = {
137929,
},
["Mantelet artisanal du gladiateur effroyable en étoffe lunaire"] = {
137930,
},
["Gants artisanaux du gladiateur effroyable en satin"] = {
137931,
},
["Chaperon artisanal du gladiateur effroyable en satin"] = {
137932,
},
["Jambières artisanales du gladiateur effroyable en satin"] = {
137933,
},
["Robe artisanale du gladiateur effroyable en satin"] = {
137934,
},
["Mantelet artisanal du gladiateur effroyable en satin"] = {
137935,
},
["Cape d’empressement artisanale du gladiateur effroyable"] = {
137936,
},
["Cape de prouesse artisanale du gladiateur effroyable"] = {
137937,
},
["Garde-mains artisanaux du gladiateur effroyable en tisse-gangrène"] = {
137938,
},
["Capuche artisanale du gladiateur effroyable en tisse-gangrène"] = {
137939,
},
["Chausses artisanales du gladiateur effroyable en tisse-gangrène"] = {
137940,
},
["Grande tenue artisanale du gladiateur effroyable en tisse-gangrène"] = {
137941,
},
["Amict artisanal du gladiateur effroyable en tisse-gangrène"] = {
137942,
},
["Bloody Explosion (REALLY HUGE)"] = {
137968,
},
["Cosmetic - Health Equalize"] = {
137970,
},
["Brume de dissimulation"] = {
137973,
288812,
336556,
},
["Sablon vivant"] = {
137977,
},
["Sang toxique"] = {
137980,
169218,
169267,
170759,
210504,
210505,
395997,
},
["Sang du Néant"] = {
137981,
},
["Electrically Charged Creature Counter Hidden Spell"] = {
137982,
},
["Electrically Charged Hidden Periodic Trigger Buff"] = {
137983,
},
["Appel de foudre"] = {
137984,
137997,
260068,
263540,
263544,
263563,
263600,
263603,
},
["Electricité statique"] = {
137985,
212190,
258886,
258888,
},
["Trigger Ritual Lightning"] = {
137992,
137993,
},
["Éclair rituel à longue portée"] = {
137994,
},
["Éclair rituel à courte portée"] = {
137995,
},
["Déflagration focalisée"] = {
137996,
138000,
181912,
181913,
181927,
188043,
204468,
204471,
204483,
209932,
237353,
330755,
},
["Piège de boules de feu"] = {
138001,
},
["Fluidité"] = {
138002,
},
["Annulation de la magie"] = {
138004,
176476,
454842,
1256009,
1256026,
1269637,
1277795,
1277796,
1294516,
1294519,
1294630,
1294631,
},
["Piège de dissipation"] = {
138005,
},
["Eaux électrifiées"] = {
138006,
},
["Lightning Empowerment"] = {
138016,
},
["Réinitialisation du golem"] = {
138020,
},
["Téléportation : île du Roi-tonnerre"] = {
138021,
138023,
},
["Effet portail : Île du Roi-tonnerre"] = {
138022,
138024,
},
["Démarrer le combat de boss"] = {
138031,
},
["Grille de défense de cristal"] = {
138034,
},
["Essaim de scarabées"] = {
138036,
138061,
313746,
366302,
366303,
},
["Visage terrifiant"] = {
138040,
140480,
216881,
216882,
216884,
228555,
255371,
264407,
282521,
408817,
410294,
},
["Déluge de météores"] = {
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
["Esprit vengeur"] = {
138043,
139003,
245383,
250501,
255482,
},
["Broyage de tonnerre"] = {
138044,
},
["Broche scarabée"] = {
138046,
},
["Masque tribal"] = {
138047,
},
["Carte du ciel"] = {
138048,
169468,
177938,
220936,
},
["Charme de l'esprit"] = {
138049,
},
["Cachet foudroyant"] = {
138050,
},
["Zandalari Rare Aura Multicaster"] = {
138051,
},
["Exécuter le rituel"] = {
138054,
423935,
423936,
423937,
1289911,
1289912,
},
["Enquêter"] = {
138055,
138074,
181532,
},
["Ténébreux bleu"] = {
138059,
},
["Ténébreux rouge"] = {
138065,
},
["Quête de scénario : L’assaut de Zeb’tula"] = {
138068,
},
["Ténébreux jaune"] = {
138069,
},
["Amplificateur"] = {
138070,
},
["Ténébreux vert"] = {
138071,
},
["Siphon de cristal"] = {
138072,
},
["Mantelet du roi-tonnerre"] = {
138073,
138079,
},
["Crystal Siphon - Award Item"] = {
138075,
},
["Case active"] = {
138076,
},
["Micro-factionnaire saccage-soleil"] = {
138082,
},
["Mordilleur zandalari"] = {
138087,
},
["Invocation de Lor'Themar"] = {
138088,
138097,
139721,
},
["Cosmetic - Lightning Pillar Beam"] = {
138090,
},
["Cosmetic - Lightning Pillar Spark"] = {
138091,
138152,
138153,
},
["Compteur de runes"] = {
138093,
},
["Diminution de compteur de runes"] = {
138094,
},
["Barrage de lances"] = {
138095,
138096,
138098,
154567,
154584,
154648,
},
["Baliste de siège"] = {
138100,
321564,
321565,
325477,
325529,
325558,
325574,
326190,
326224,
326230,
327790,
345237,
345238,
345239,
345242,
345243,
345244,
},
["Invocation de saurok"] = {
138101,
138115,
},
["Invocation de golem"] = {
138103,
288175,
},
["Ballista Fire - Scene"] = {
138105,
139305,
139393,
139394,
},
["Cent lances"] = {
138108,
},
["Incantation de Haqin"] = {
138110,
},
["Invoquer la statue"] = {
138112,
139039,
},
["Moonbeam State World"] = {
138114,
},
["Blood Orb Visual"] = {
138116,
},
["Barrière de siège"] = {
138117,
},
["Transfusion"] = {
138118,
138378,
138399,
138908,
138909,
255575,
255577,
255835,
255836,
256958,
260665,
260666,
260667,
260668,
274795,
274797,
274806,
288977,
1265574,
1265577,
1280386,
},
["Cosmetic - Blood Beam"] = {
138119,
},
["General Trigger 7 to Aethas"] = {
138124,
},
["Force General Trigger 7 to Aethas"] = {
138125,
},
["Item - Warrior T15 DPS 4P Bonus"] = {
138126,
},
["Abandon \"Life Blood\" Clean-Up"] = {
138128,
},
["Item - Warlock T15 DPS 2P Bonus"] = {
138129,
},
["Conduction de la fissure de foudre"] = {
138133,
},
["Item - Warlock T15 DPS 4P Bonus"] = {
138134,
},
["Item - Shaman T15 Enhancement 2P Bonus"] = {
138136,
},
["Ciel sombre"] = {
138137,
},
["Coup brutal"] = {
138138,
158193,
174478,
176947,
176968,
176989,
176995,
177033,
198245,
200424,
200425,
214168,
214169,
228780,
228784,
258135,
258172,
275358,
309882,
315932,
369811,
424621,
},
["Item - Shaman T15 Enhancement 4P Bonus"] = {
138141,
},
["Bénédiction de l’animus"] = {
138143,
138147,
},
["Item - Shaman T15 Elemental 4P Bonus"] = {
138144,
},
["Item - Shaman T15 Elemental 2P Bonus"] = {
138145,
},
["Item - Rogue T15 2P Bonus"] = {
138148,
},
["Invocation de fantôme mogu"] = {
138149,
},
["Item - Rogue T15 4P Bonus"] = {
138150,
},
["Frénésie électrique"] = {
138154,
},
["Item - Priest T15 Shadow 2P Bonus"] = {
138156,
},
["Item - Priest T15 Shadow 4P Bonus"] = {
138158,
},
["Item - Paladin T15 Retribution 2P Bonus"] = {
138159,
},
["Décorations de bateau zandalari"] = {
138160,
},
["Fils d’Animus"] = {
138161,
},
["Item - Paladin T15 Retribution 4P Bonus"] = {
138164,
},
["Piège de tonnerre"] = {
138172,
138178,
138179,
},
["Item - Monk T15 Windwalker 2P Bonus"] = {
138177,
},
["Constellation de la Grue"] = {
138180,
},
["Choisir un dieu animal"] = {
138182,
},
["Spirit Channeling Cosmetic"] = {
138183,
},
["Interaction impossible"] = {
138185,
138942,
140561,
181033,
249823,
253280,
253281,
336705,
},
["Sauter en haut pour atteindre le nid"] = {
138188,
},
["Tourbillon de foudre"] = {
138190,
138191,
138198,
},
["Lightning Storm Visual"] = {
138192,
138193,
138194,
},
["Item - Death Knight T15 Blood 2P Bonus"] = {
138195,
},
["Item - Death Knight T15 Blood 4P Bonus"] = {
138197,
},
["Star 1"] = {
138199,
138200,
},
["Don de Lei Shen"] = {
138201,
},
["Star 2"] = {
138202,
138203,
},
["Star 7"] = {
138204,
138205,
},
["Rayon de poussière d’étoile"] = {
138206,
},
["Sac de survivant"] = {
138208,
138213,
138215,
138243,
},
["Faire tomber un bassin d’alimentation"] = {
138209,
},
["Puissance runique"] = {
138214,
189096,
195191,
},
["Item - Druid T15 Guardian 2P Bonus"] = {
138216,
},
["Régénération améliorée"] = {
138217,
},
["Star 3"] = {
138218,
138219,
},
["Star 4"] = {
138220,
138221,
},
["Item - Druid T15 Guardian 4P Bonus"] = {
138222,
},
["Star 5"] = {
138223,
138224,
},
["Rage profonde"] = {
138225,
},
["Star 6"] = {
138226,
138227,
},
["Entaille cosmique"] = {
138229,
138232,
},
["Cancel Phase"] = {
138230,
254354,
},
["Item - Monk T15 Brewmaster 2P Bonus"] = {
138231,
},
["Report en cours"] = {
138233,
},
["Pulsation électrique"] = {
138235,
138239,
146759,
154335,
154345,
},
["Item - Monk T15 Brewmaster 4P Bonus"] = {
138236,
},
["Purificateur"] = {
138237,
246745,
300963,
300990,
303838,
},
["Item - Paladin T15 Protection 2P Bonus"] = {
138238,
},
["Bouclier de gloire"] = {
138242,
},
["Item - Paladin T15 Protection 4P Bonus"] = {
138244,
},
["Disparition de Chi Ji"] = {
138245,
},
["Lightning Charge - Award Item"] = {
138247,
},
["Despawn Niuzao"] = {
138251,
},
["Despawn Xuen"] = {
138252,
},
["Despawn Yu'lon"] = {
138253,
},
["Invoquer l’esprit du Buffle"] = {
138254,
138256,
138259,
},
["Dummy Aura - Restrict Event"] = {
138255,
},
["Trigger Thunder King Dias"] = {
138258,
},
["Constellation du Buffle"] = {
138260,
},
["Constellation du Tigre"] = {
138261,
},
["Constellation du Serpent"] = {
138262,
},
["Invoquer l’esprit du Tigre"] = {
138263,
138264,
138265,
138656,
138657,
},
["Invoquer l’esprit du Serpent"] = {
138266,
138267,
},
["Invoquer le Serpent"] = {
138268,
},
["Onde électrique"] = {
138270,
},
["Caisse d’assemblage saccage-soleil"] = {
138278,
},
["Item - Warrior T15 Protection 2P Bonus"] = {
138280,
},
["Item - Warrior T15 Protection 4P Bonus"] = {
138281,
},
["Cancel Beams"] = {
138283,
},
["Item - Druid T15 Restoration 2P Bonus"] = {
138284,
},
["Porc-épique spectral"] = {
138285,
},
["Item - Druid T15 Restoration 4P Bonus"] = {
138286,
},
["Navrecorne chétif"] = {
138287,
},
["Anima instable"] = {
138288,
138294,
138295,
338730,
338739,
338783,
349989,
1236512,
1236513,
1236514,
1236515,
},
["Item - Monk T15 Mistweaver 4P Bonus"] = {
138289,
},
["Item - Monk T15 Mistweaver 2P Bonus"] = {
138290,
},
["Item - Paladin T15 Holy 2P Bonus"] = {
138291,
},
["Item - Paladin T15 Holy 4P Bonus"] = {
138292,
},
["Item - Priest T15 Healer 2P Bonus"] = {
138293,
},
["Explosion d’anima"] = {
138296,
140998,
319457,
337210,
339450,
346377,
},
["Vita instable"] = {
138297,
138308,
138370,
138371,
306202,
306211,
306257,
306273,
306798,
316003,
316005,
},
["Robustesse du Buffle"] = {
138298,
138300,
},
["Item - Priest T15 Healer 4P Bonus"] = {
138301,
},
["Apparition dorée"] = {
138302,
},
["Item - Shaman T15 Restoration 2P Bonus"] = {
138303,
},
["Item - Shaman T15 Restoration 4P Bonus"] = {
138305,
},
["Vitalité du Serpent"] = {
138306,
},
["Sphère d’énergie"] = {
138310,
138311,
140674,
327565,
},
["Ruée de la Grue"] = {
138314,
138318,
144470,
144495,
436852,
436855,
436865,
},
["Item - Monk T15 Windwalker 4P Bonus"] = {
138315,
},
["Item - Mage T15 2P Bonus"] = {
138316,
},
["Bassin d’alimentation"] = {
138319,
},
["Matière de la création"] = {
138321,
},
["Visuel d’Anima"] = {
138322,
},
["Invocation d’essence d’anima"] = {
138323,
},
["Invocation d’essence de vita"] = {
138324,
},
["Absorption d’anima"] = {
138325,
328766,
328793,
339276,
341147,
},
["Absorber la Vita"] = {
138326,
},
["Attirer l’anima"] = {
138327,
},
["Attirer le vita"] = {
138328,
306090,
},
["Anima déchaînée"] = {
138329,
},
["Vita déchaîné"] = {
138330,
306115,
},
["Imprégné d’Anima"] = {
138331,
},
["Imprégné de Vita"] = {
138332,
},
["Frappe meurtrière"] = {
138333,
},
["Anima bouillonnant"] = {
138335,
138336,
},
["Embrasement de cautérisation"] = {
138337,
306877,
},
["Invocation d’une horreur sanguine"] = {
138338,
},
["Invocation d’un traqueur crépitant"] = {
138339,
},
["Crépitement"] = {
138340,
192637,
199805,
199807,
199808,
199818,
319125,
319717,
352780,
355577,
355579,
355581,
390302,
411568,
411569,
428609,
428610,
428611,
428612,
1235052,
1235058,
},
["Salve sanguine"] = {
138341,
},
["Zandalari ressuscité"] = {
138342,
},
["Item - Death Knight T15 DPS 2P Bonus"] = {
138343,
},
["La prophétie zandalari"] = {
138344,
},
["Le roulement du tonnerre"] = {
138345,
},
["Des dieux et des monstres"] = {
138346,
},
["Item - Death Knight T15 DPS 4P Bonus"] = {
138347,
},
["Item - Druid T15 Balance 2P Bonus"] = {
138348,
},
["Blessure statique"] = {
138349,
138389,
},
["Item - Druid T15 Balance 4P Bonus"] = {
138350,
},
["Grâce de la nature"] = {
138351,
344352,
393958,
393959,
450347,
},
["Item - Druid T15 Feral 2P Bonus"] = {
138352,
},
["Saurok Dead Aura"] = {
138353,
},
["No Skipping"] = {
138356,
},
["Item - Druid T15 Feral 4P Bonus"] = {
138357,
},
["Jump to Boss Platform"] = {
138359,
},
["Jump to Boss Platform Area Trigger"] = {
138360,
},
["Invocation d’un faucon-tonnerre"] = {
138363,
},
["Saurok Dead Aura Effect (2)"] = {
138364,
},
["Item - Hunter T15 2P Bonus"] = {
138365,
},
["Flèche de foudre"] = {
138366,
265977,
265979,
265986,
265988,
265990,
274006,
1290367,
1290370,
1290378,
1290405,
1290442,
1291597,
1291598,
1291618,
1309413,
1309426,
1309488,
1309491,
},
["Item - Hunter T15 4P Bonus"] = {
138367,
},
["Planter une arme mogu"] = {
138368,
},
["Alter Item Test"] = {
138369,
},
["Sensibilité au Vita"] = {
138372,
},
["Item - Mage T15 4P Bonus"] = {
138376,
},
["Attaquer sans arme"] = {
138377,
},
["Panda crin-de-soleil"] = {
138380,
},
["Panda neigeux"] = {
138381,
},
["Panda des montagnes"] = {
138382,
},
["Saurok Dead Aura Mark"] = {
138383,
},
["Capacité en anima : 4"] = {
138384,
},
["Capacité en anima : 8"] = {
138385,
},
["Capacité en anima : 36"] = {
138386,
},
["Capacité en anima : 100"] = {
138387,
},
["Cristal de défense"] = {
138388,
170920,
170922,
170923,
170924,
181073,
245842,
245844,
},
["Tank Threat Multiplier"] = {
138390,
},
["Mâle alpha"] = {
138391,
},
["Ailes de mantides rouges"] = {
138392,
},
["Ailes de mantides bleues"] = {
138393,
},
["Vertex Color Gray (100%)"] = {
138394,
},
["Semblance ancestrale"] = {
138395,
},
["Gravement endommagé"] = {
138400,
138409,
},
["Durumu Platform Maze -aktest"] = {
138402,
},
["Échec : Sang gelé"] = {
139055,
},
["Whole Room Slice Whole Slice -aktest"] = {
138403,
},
["Force Player to Jump to Boss Platform"] = {
138406,
},
["Summon Taoshi Aura"] = {
138407,
},
["Stealth Spawn Spell"] = {
138416,
},
["Insigne des Pandashan volé"] = {
138417,
},
["Insigne des Klaxxi volé"] = {
138418,
},
["Insigne des Astres vénérables volé"] = {
138419,
},
["Insigne du Lotus doré volé"] = {
138420,
},
["Confiance de Kros"] = {
138422,
},
["Navrecorne primordial cobalt"] = {
138423,
},
["Navrecorne primordial d’ambre"] = {
138424,
},
["Navrecorne primordial ardoise"] = {
138425,
},
["Navrecorne primordial jade"] = {
138426,
},
["Frénésie de berserker"] = {
138427,
138540,
},
["Whole Room Slice Whole Slice -aktest B"] = {
138428,
},
["Whole Room Slice Whole Slice -aktest C"] = {
138429,
},
["Savoir zandalari ancien"] = {
138430,
},
["Alliance Exalted Event - Lightning Beam"] = {
138431,
},
["Heurtoir de brute"] = {
138433,
},
["Port de carquois"] = {
138441,
},
["Hotfix 138442"] = {
138442,
},
["Souffle de fleuraison"] = {
138443,
146446,
},
["Barrage de coups"] = {
138444,
138445,
},
["Boguelin portant de la viande"] = {
138446,
},
["Énergies rémanentes"] = {
138450,
309755,
},
["Lien d’accélération"] = {
138451,
138452,
138453,
},
["Répulsif"] = {
138454,
138471,
},
["Tapecul"] = {
138455,
139997,
142096,
144323,
144390,
144399,
},
["Forge Fire Summon Controller"] = {
138456,
},
["Forge Fire Wave Summon"] = {
138457,
},
["Forge Fire Wave Summon (N)"] = {
138458,
},
["Forge Fire Wave Summon (E)"] = {
138459,
},
["Forge Fire Wave Summon (S)"] = {
138460,
},
["Forge Fire Wave Summon (W)"] = {
138461,
},
["Forge Fire Wave Visual"] = {
138462,
},
["Forge Fire Wave Periodic"] = {
138463,
},
["Onde de feu de forge"] = {
138465,
},
["Forge Fire Wave Stalker Periodic"] = {
138466,
},
["Feu de forge"] = {
138468,
138469,
210347,
325694,
325702,
325719,
},
["Volonté"] = {
138472,
365177,
365217,
365228,
366848,
},
["Periodic Stealth Trigger"] = {
138474,
},
["Piquant barbelé"] = {
138478,
},
["Déluge de dents"] = {
138479,
138481,
},
["Sillage écarlate"] = {
138480,
138485,
138541,
},
["Crimson Wake (Slow)"] = {
138482,
},
["Ame sombre"] = {
138483,
206227,
},
["Crimson Wake (Medium)"] = {
138484,
},
["Incantation de Deng"] = {
138487,
},
["Canalisation de sable"] = {
138488,
},
["Peste dévorante"] = {
138490,
369128,
},
["Explo-saure"] = {
138492,
},
["Mot de pouvoir : Dinosaure"] = {
138493,
165169,
},
["Terrain sablonneux"] = {
138495,
},
["Fissure de Volt"] = {
138507,
138508,
138512,
},
["Internal Maze Test Slice 11 [DNT]"] = {
138520,
},
["Souffle de tempête"] = {
138539,
138573,
138583,
139605,
139613,
376609,
392757,
395421,
395423,
398945,
1293154,
1293155,
1293167,
1293175,
1293176,
1293178,
},
["Rare Chest Tracking Quest"] = {
138542,
},
["Rare Boss Tracking Quest"] = {
138543,
},
["Crimson Wake (Fast)"] = {
138544,
},
["Rare Drop Tracking Quest"] = {
138545,
},
["Détection de saut"] = {
138546,
138552,
138567,
},
["Start P3"] = {
138547,
177489,
},
["Ball and Chain Visual"] = {
138551,
},
["Métamorphose\013\010"] = {
138555,
321067,
321068,
},
["Éclats d’âme"] = {
138556,
246985,
295443,
310681,
},
["Braises ardentes"] = {
138557,
142298,
142692,
250128,
250691,
387028,
387036,
397376,
1243630,
1243631,
1243632,
1243633,
1243634,
},
["Malédiction funeste ultime"] = {
138558,
},
["Agonie insoutenable"] = {
138560,
340588,
340589,
},
["Aura d’omnipotence"] = {
138563,
},
["Heurt explosif"] = {
138569,
},
["Summon Ball and Chain"] = {
138570,
},
["Splash Aura High"] = {
138581,
},
["Splash Aura Low"] = {
138582,
},
["Graine de destruction terrible"] = {
138587,
138588,
},
["Bottes en peau de quilen"] = {
138589,
},
["Casque en peau de quilen"] = {
138590,
},
["Solerets de marcheffroi"] = {
138591,
},
["Casque de marcheffroi"] = {
138592,
},
["Protège-tibias de gardesprit"] = {
138593,
},
["Casque de gardesprit"] = {
138594,
},
["Solerets de serpent-nuage"] = {
138595,
},
["Casque de serpent-nuage"] = {
138596,
},
["Bottines des fleurs fanées"] = {
138597,
},
["Capuche des fleurs fanées"] = {
138598,
},
["Sandales des fleurs fanées"] = {
138599,
},
["Chaperon des fleurs fanées"] = {
138600,
},
["Sagesse des Saccage-Soleil"] = {
138606,
},
["Échange de matière"] = {
138609,
138613,
138615,
138618,
},
["Noyau de feu"] = {
138610,
},
["Diablotin agaçant"] = {
138621,
},
["Téléportation vers le Gibeciel"] = {
138623,
237605,
},
["Rugissement céleste"] = {
138624,
},
["Téléportation vers l’arène de Castagn’ar"] = {
138625,
},
["Rare Boss War Effort Progress"] = {
138626,
138635,
},
["Irritation"] = {
138629,
240584,
},
["Défense astrale"] = {
138630,
},
["Champion des Saccage-Soleil"] = {
138631,
},
["Coup de pied mortel"] = {
138632,
},
["Rare Boss War Effort Forcecast"] = {
138633,
},
["Raptor primordial ivoirin"] = {
138640,
},
["Raptor primordial rouge"] = {
138641,
},
["Raptor primordial noir"] = {
138642,
},
["Raptor primordial vert"] = {
138643,
},
["Siphon d’anima"] = {
138644,
315393,
315394,
316787,
317926,
317944,
319620,
319625,
320419,
321114,
321116,
327617,
328195,
328684,
329391,
334256,
334848,
334870,
334924,
334925,
334930,
339325,
348285,
348290,
350074,
351938,
352908,
354279,
355554,
},
["Empressement béni de Xuen"] = {
138645,
138855,
},
["Lingot de foudracier"] = {
138646,
},
["Ressusciter Nalak"] = {
138648,
},
["Launch Riding Quest"] = {
138654,
},
["Toucher de l’animus"] = {
138659,
},
["Impact de la charge"] = {
138661,
138847,
},
["Saut de Taoshi vers le navire"] = {
138663,
},
["Rare Boss Kill Tracker Aura"] = {
138665,
},
["Rare Chest Opened Tracker Aura"] = {
138666,
},
["Cercle divin de renouveau"] = {
138667,
},
["Rempart de givre"] = {
138668,
},
["Renouveau divin"] = {
138669,
},
["Rare Ritual Stone Flagquest, OnLoot"] = {
138670,
},
["Sombre fracture"] = {
138677,
},
["Gel glacial"] = {
138678,
138687,
142321,
142322,
},
["Despawn Ice Comet"] = {
138679,
},
["Placer le noyau d’âme investi"] = {
138680,
},
["Invocation : diablotins sauvages"] = {
138685,
138748,
},
["Déguisement de navrecorne"] = {
138686,
},
["Totem de gel glacial"] = {
138690,
142320,
},
["Source d’anima"] = {
138691,
138694,
138697,
138707,
339331,
339332,
339333,
339334,
343394,
343395,
343396,
344414,
},
["Fixer du petit sha"] = {
138692,
},
["Déflagration de terre"] = {
138696,
148105,
177158,
270459,
},
["Supraluminique"] = {
138699,
},
["Accélérateur"] = {
138703,
143411,
214120,
214128,
},
["Apparition de Gara’jal"] = {
138705,
},
["Channelcast"] = {
138709,
},
["Coup de poing tourbillonnant"] = {
138717,
},
["Poursuite de foudre"] = {
138721,
},
["Summon Sentry Laser Bunny"] = {
138722,
139807,
157611,
232175,
298202,
},
["Invocation de constellation"] = {
138723,
},
["Sang-de-vie"] = {
138724,
274418,
274419,
274420,
295078,
295117,
295132,
295137,
295165,
295166,
298627,
299333,
305694,
386646,
386647,
1264296,
1264304,
},
["Point of Light Visual"] = {
138725,
},
["Shadowy Minion Controller Spawn"] = {
138726,
},
["Changement de tactique"] = {
138728,
},
["PLEINE PUISSANCE"] = {
138729,
138734,
138738,
138749,
339315,
339317,
339318,
339319,
},
["Invocation de serviteurs ténébreux"] = {
138730,
},
["Ionisation"] = {
138732,
138733,
1219039,
},
["Lames"] = {
138737,
},
["Sable suffocant"] = {
138742,
},
["Conduction de l’ionisation"] = {
138743,
},
["Invocation : chasseurs corrompus"] = {
138751,
138752,
237855,
},
["Invocation : seigneur funeste"] = {
138754,
138755,
181281,
},
["Lames de Renataki"] = {
138756,
},
["Puissant"] = {
138760,
},
["Décharge d’interruption"] = {
138763,
139867,
139869,
339311,
},
["Custom - Permanent Feign Death"] = {
138767,
192921,
},
["Charge de tricorne"] = {
138769,
138777,
255002,
255005,
260611,
260612,
},
["Renforcement de golem"] = {
138780,
},
["Foudre de Wushoolay"] = {
138786,
},
["Invocation : seigneur des abîmes"] = {
138787,
138789,
434400,
},
["Item - Proc Stacking Intellect"] = {
138790,
},
["Hache du maître-forge"] = {
138791,
},
["Generic Test Spell (DLA)"] = {
138800,
},
["Point de lumière"] = {
138802,
},
["Anvil Click Dummy"] = {
138805,
},
["Visuel de Lumière éclatante"] = {
138807,
},
["Invocation : ange vengeur"] = {
138808,
138810,
},
["Despawn Sentry Laser Bunny"] = {
138809,
139811,
157612,
298244,
},
["Sentry Beam"] = {
138812,
139810,
157549,
157618,
232160,
232180,
232415,
232421,
},
["Souffle de gangreflamme"] = {
138813,
138814,
186884,
202598,
211713,
1216512,
1216514,
},
["Téléportation : garnison des Pandashan"] = {
138815,
},
["Appel des cieux"] = {
138817,
},
["Navrecorne pygmée"] = {
138825,
},
["Déflagration céleste"] = {
138828,
237352,
},
["Siphon démoniaque"] = {
138829,
},
["Garde-ciel du Kirin Tor"] = {
138830,
237350,
},
["Choc de foudre"] = {
138831,
138832,
204991,
381816,
381817,
},
["Brume tenace"] = {
138833,
},
["Éruption de foudre"] = {
138834,
},
["Item - Proc Mana Per Time"] = {
138849,
},
["Feed Pool Spawn Spell"] = {
138854,
139284,
},
["Tuer Dohaman"] = {
138859,
},
["Sang de puissance"] = {
138864,
},
["Item - Proc Mastery On Dodge"] = {
138865,
},
["Élixir du sang de démon"] = {
138866,
},
["Strike Anvil Cosmetic"] = {
138875,
},
["Réédition du Tranchant planaire"] = {
138876,
},
["Réédition du Croissant lunaire"] = {
138877,
},
["Réédition du Tranchant planaire noir"] = {
138878,
},
["Réédition de Tranchelune"] = {
138879,
},
["Réédition du Tranchant cruel des plans"] = {
138880,
},
["Réédition de Lune sanguine"] = {
138881,
},
["Réédition du Marteau poing-de-drake"] = {
138882,
},
["Réédition de Tonnerre"] = {
138883,
},
["Réédition de Tonnerre-profond"] = {
138884,
},
["Réédition de Gueule de dragon"] = {
138885,
},
["Réédition de Frappe du dragon"] = {
138886,
},
["Réédition du Héraut de la tempête"] = {
138887,
},
["Réédition de la Garde du feu"] = {
138888,
},
["Réédition de la Lame Cœur-de-lion"] = {
138889,
},
["Réédition de Brasegarde"] = {
138890,
},
["Réédition de Championne Cœur-de-lion"] = {
138891,
},
["Réédition de Brasefurie"] = {
138892,
},
["Réédition de l’Exécutrice Cœur-de-lion"] = {
138893,
},
["Item - Proc Haste"] = {
138894,
177090,
177104,
},
["Souffle de nombreux esprits"] = {
138898,
},
["Sagesse du Concordat argenté"] = {
138899,
},
["Rempart divin"] = {
138901,
138902,
160638,
160644,
394101,
},
["Feed Jumps Down to Hatchling"] = {
138904,
},
["Jump to Target Above Hatchling, Drop"] = {
138907,
},
["Rejeton de G’nathus"] = {
138913,
},
["Beam to Jump Target (Non-Hatchling)"] = {
138914,
},
["Beam to Jump Target (Hatchling)"] = {
138915,
},
["Pas feutré"] = {
138916,
},
["Thunder Pterodactyl State"] = {
138917,
},
["Feed Appearance Spell (Alternate Color)"] = {
138918,
},
["Item - Proc Absorb"] = {
138924,
},
["Sauvegarde zandalari"] = {
138925,
},
["Essence ardente"] = {
138927,
160211,
},
["Spec Test"] = {
138928,
},
["Réussite !"] = {
138930,
287004,
},
["Échec !"] = {
138933,
287005,
},
["Heurt d’étoile"] = {
138935,
372283,
},
["Invocation du bâton d’Antonidas"] = {
138936,
},
["Folie de Juju"] = {
138938,
},
["Item - Attacks Proc Agility and Voodoo Gnomes"] = {
138939,
},
["Invocation de constellations"] = {
138940,
},
["Alliance Exalted Event - Lightning Beam - 02"] = {
138943,
},
["Summon Taoshi Maintain Aura"] = {
138945,
},
["Summon Taoshi Area Trigger Aura"] = {
138946,
},
["Absorption du mal"] = {
138950,
},
["Joueur attaqué"] = {
138952,
},
["Ciblage de Provocation"] = {
138953,
},
["AI Reaction Aura"] = {
138955,
},
["Sombre morsure"] = {
138956,
331412,
357124,
388743,
394463,
440266,
},
["Item - Proc Charges For Strength Transform"] = {
138957,
},
["Etincelle de Zandalar"] = {
138958,
},
["Guerrier zandalari"] = {
138960,
},
["Create Wild Thunder Pterrorwing Hatchling Item"] = {
138961,
},
["Visée parfaite"] = {
138963,
},
["Item - Spell Damage Proc 100% Critical Strike"] = {
138964,
},
["Bénédiction de Zuldazar"] = {
138967,
},
["Item - Proc Charges For Use Absorb"] = {
138968,
},
["Item - Proc Heal Below 35%"] = {
138972,
},
["Le vent levé"] = {
138973,
},
["Meter Visual Level 2 (45s)"] = {
138974,
},
["Meter Visual Level 3 (45s)"] = {
138975,
},
["Bourrasque imminente"] = {
138976,
},
["Barrière d’âme"] = {
138979,
187603,
263648,
333856,
333857,
333878,
333879,
336350,
1265924,
},
["Quête de scénario : La chute de Shan Bu"] = {
138980,
139371,
},
["Lightning Charged - State"] = {
138981,
},
["Marteau du maître-forge"] = {
138982,
},
["Bâton du maître-forge"] = {
138983,
},
["Securing A Future - Abandon - Clean-Up"] = {
138984,
},
["Cyclone tourbillonnant"] = {
138985,
138986,
198371,
198409,
},
["Crane Rush Temp"] = {
138987,
},
["Lightning - State"] = {
138988,
},
["Détonation violente d’éclair focalisé"] = {
138990,
},
["Forgé par le tonnerre"] = {
138991,
138992,
},
["Copier le rayon"] = {
139001,
},
["Dans le quadrant nord"] = {
139006,
},
["Dans le quadrant est"] = {
139007,
},
["Dans le quadrant sud"] = {
139008,
},
["Dans le quadrant ouest"] = {
139009,
},
["Au cœur des ténèbres"] = {
139010,
245386,
},
["Accroupi"] = {
139014,
},
["Bénédiction de tonnerre"] = {
139015,
},
["Bâton de tempête d’Antonidas"] = {
139030,
},
["Violettes et myrtilles"] = {
139031,
139033,
},
["Appel de l’essence"] = {
139040,
},
["Plan astral"] = {
139041,
139050,
},
["Invocation de plan astral"] = {
139043,
},
["Facing"] = {
139044,
},
["PvE Choice Tracking Quest"] = {
139045,
139047,
},
["PvP Choice Tracking Quest"] = {
139046,
139048,
},
["Launch PvE/PvP Choice"] = {
139049,
139861,
140461,
140462,
140463,
140464,
140465,
140466,
},
["Échec du haut fait"] = {
139052,
278726,
1306394,
},
["Face Player"] = {
139053,
139359,
},
["Échec : Cendres ardentes"] = {
139054,
},
["Échec : Nuage d’orage"] = {
139056,
},
["Échec : Congelé"] = {
139057,
},
["Échec : Vents impétueux"] = {
139058,
},
["Dévorer l’asservissement"] = {
139060,
},
["Check: Storm Cloud"] = {
139061,
},
["Check: Frozen Solid!"] = {
139062,
},
["Check: Rushing Winds"] = {
139063,
},
["Check: Frozen Blood"] = {
139064,
},
["Check: Burning Cinders"] = {
139065,
},
["Effacer les échecs"] = {
139066,
},
["Anima corrompu"] = {
139071,
},
["Vita corrompu"] = {
139072,
},
["Ruine"] = {
139073,
139074,
142401,
142403,
142447,
142448,
211383,
279947,
279948,
309852,
309854,
350447,
351228,
355540,
355545,
355546,
355587,
355588,
387103,
},
["Anima distordu"] = {
139075,
},
["Vita distordu"] = {
139078,
},
["Durumu Has Eye Passenger 1"] = {
139079,
},
["Durumu Has Eye Passenger 2"] = {
139080,
},
["Durumu Has Eye Passenger 3"] = {
139081,
},
["Durumu Has Eye Passenger 4"] = {
139082,
},
["Durumu Has Eye Passenger 5"] = {
139083,
},
["Durumu Has Eye Passenger 6"] = {
139084,
},
["Durumu Has Eye Passenger 7"] = {
139085,
},
["Durumu Has Eye Passenger 8"] = {
139086,
},
["Trait de ruine"] = {
139087,
179101,
336630,
360525,
360589,
426541,
},
["Cosmetic - Red Pool"] = {
139088,
180573,
},
["Durumu Spawn Spell"] = {
139089,
},
["Invocation d’un gardien de nid"] = {
139090,
},
["Sauvegarde des identifiants"] = {
139101,
},
["Cosmetic Teleport (E)"] = {
139102,
},
["Cosmetic Teleport (N)"] = {
139103,
},
["Cosmetic Teleport (W)"] = {
139104,
},
["Cosmetic Teleport (S)"] = {
139105,
},
["Dagues de l’esprit"] = {
139107,
139108,
},
["Mâchouillage sanglant"] = {
139113,
},
["Item - Attacks Proc Highest Rating"] = {
139116,
},
["Redistribution"] = {
139117,
139120,
139121,
},
["Faveur du tonnerre"] = {
139118,
139119,
},
["Lacération bondissante"] = {
139122,
139135,
},
["Invocation d'un pterreurdaile"] = {
139123,
},
["Endurance astrale"] = {
139127,
},
["Loot Room Key Tracking Quest"] = {
139131,
},
["Wall Scene Completion"] = {
139132,
},
["Génie"] = {
139133,
391151,
},
["Item - Crits Proc Intellect"] = {
139134,
},
["Electrical Storm Pre-Target"] = {
139137,
},
["Annihilation des démons"] = {
139141,
},
["Emprise démoniaque"] = {
139142,
183872,
},
["Orange Fog Beast Invisibility"] = {
139143,
},
["Thunderwing Captured Tracking Quest"] = {
139145,
},
["Déchaînement de sang"] = {
139146,
},
["Éclatement mutagène"] = {
139147,
139169,
},
["Oisillon de Ji Kun"] = {
139148,
},
["Purple Fog Beast Invisibility"] = {
139150,
},
["Green Fog Beast Invisibility"] = {
139151,
},
["Trouvé"] = {
139152,
},
["Navrecorne frêle"] = {
139153,
},
["Invocation d’une bête de brume orange"] = {
139154,
},
["Invocation d'une bête de brume violette"] = {
139155,
},
["Invocation d’une bête de brume verte"] = {
139156,
},
["Garde-à-vous"] = {
139164,
241457,
474053,
},
["Doux, mais ferme"] = {
139168,
289547,
},
["Œil de brutalité"] = {
139170,
},
["Item - Crits Proc Stacking Crit"] = {
139171,
},
["Pique de givre"] = {
139174,
139177,
139180,
139181,
283889,
283891,
283892,
372314,
372315,
},
["Jambe cassée d’Anduin"] = {
139175,
},
["Source d’énergie personnelle de Jard"] = {
139176,
143743,
},
["Secousse de la cloche"] = {
139179,
},
["Passer"] = {
139183,
281052,
281550,
281553,
},
["Bouclier cristallin"] = {
139184,
300620,
},
["Puits de foudre"] = {
139185,
139187,
},
["Bannissement éternel"] = {
139186,
139388,
215976,
215977,
215987,
216007,
228196,
},
["La puissance de l’orage"] = {
139188,
},
["Item - Proc Charges For Smart Heal"] = {
139190,
},
["Saut aérien"] = {
139191,
139194,
},
["Réception"] = {
139193,
289549,
},
["Restauration de l’infini"] = {
139195,
},
["Unité réfrigérante améliorée"] = {
139197,
},
["Accès à la salle au trésor 5.2"] = {
139199,
},
["Drain d’énergie gangrenée"] = {
139200,
},
["Pistage du rai bleu"] = {
139202,
},
["Pistage infrarouge"] = {
139204,
},
["Visions de grandeur"] = {
139205,
},
["Sceau des Loas"] = {
139212,
295973,
},
["Marque des Loas"] = {
139213,
},
["Arme de la tempête"] = {
139218,
139220,
139319,
139320,
},
["Bassin de sang"] = {
139219,
146012,
151080,
153018,
291535,
398919,
},
["Goutte de sang"] = {
139221,
139222,
146011,
151039,
151040,
195601,
277982,
278059,
},
["Jugement des Loas"] = {
139223,
271689,
287882,
},
["Lâché"] = {
139224,
149860,
205515,
208774,
210728,
210729,
289548,
},
["Clear Quest (Dominance Offensive I)"] = {
139225,
},
["Lumière des Loas"] = {
139228,
271668,
271670,
286235,
},
["Illusion trolle"] = {
139229,
},
["Bouclier infranchissable"] = {
139230,
},
["Zandalari Eyeball Cosmetic"] = {
139232,
},
["Voir Irion en haut"] = {
139244,
},
["Periodic Taunt Targetting"] = {
139245,
},
["Voir les gardes en haut"] = {
139246,
},
["Présage"] = {
139250,
362611,
363693,
368178,
},
["Clear Quest (Operation Shieldwall I)"] = {
139253,
},
["Saut d’œuf"] = {
139254,
},
["Egg Jump B"] = {
139255,
},
["Clear Quest (Golden Lotus I)"] = {
139256,
},
["Clear Quest (Shado-Pan I)"] = {
139257,
},
["Clear Quest (August Celestials I)"] = {
139258,
},
["Clear Quest (The Klaxxi I)"] = {
139259,
},
["Briser l’échine"] = {
139260,
},
["Ritualist Death VO"] = {
139263,
},
["Prevent Fall Damage"] = {
139265,
},
["Pioche du Reliquaire"] = {
139267,
},
["Prevent Fall Damage Area Trigger"] = {
139268,
},
["Marteaux forge-ciel"] = {
139269,
139270,
},
["Orbe du gardien de la porte"] = {
139274,
140690,
},
["Kneeling Cosmetic"] = {
139276,
},
["Champ de force"] = {
139277,
360403,
360404,
367354,
367356,
},
["Rejoindre le groupe de joueurs"] = {
139282,
144416,
413568,
430678,
},
["Trigger Sunreaver Captive"] = {
139287,
},
["Emprisonnement du Kirin Tor"] = {
139288,
},
["Emprisonnement de Saccage-Soleil"] = {
139289,
},
["Trigger Kirin Tor Captive"] = {
139290,
},
["Summon Fishing Target Bunny"] = {
139291,
},
["Poussière de lune"] = {
139292,
429538,
},
["Summon Ice Wall Collision"] = {
139293,
},
["Effet dynamisant du Casse du siècle"] = {
139294,
},
["Piaulement"] = {
139296,
139298,
140129,
140227,
140570,
},
["Mange de la crasse"] = {
139297,
},
["Set Horde/Alliance Flag"] = {
139299,
},
["Summon Wrathion Whelp"] = {
139300,
},
["Ciblage des météores"] = {
139301,
},
["Ciblage de Foudre"] = {
139302,
},
["Tenwu Exit Triggered Credit"] = {
139303,
},
["Invocation d’un hippogriffe du Concordat d’Argent"] = {
139308,
},
["Crachat boueux"] = {
139309,
},
["Venin immonde"] = {
139310,
1262707,
},
["Consommation effrénée"] = {
139311,
139313,
},
["Ripou"] = {
139315,
},
["Putrifier"] = {
139316,
139317,
},
["Sensibilité à l’anima"] = {
139318,
},
["Énergie de la tempête"] = {
139321,
139322,
139559,
395549,
395550,
},
["Détraqué"] = {
139324,
139325,
246185,
246897,
246965,
254391,
331927,
331933,
},
["Strabisme"] = {
139327,
},
["Vase zandalari inestimable"] = {
139329,
},
["Marqueur de Taoshi"] = {
139338,
},
["Training Dummy Cosmetic Mask"] = {
139339,
},
["Falling Vase Explosion"] = {
139346,
},
["Rayon d’extermination"] = {
139355,
139356,
},
["Thunder Smash Dummy"] = {
139357,
},
["Shadow Crash Targeting"] = {
139360,
},
["Minuscule carpe rouge"] = {
139361,
},
["Minuscule carpe bleue"] = {
139362,
},
["Minuscule carpe verte"] = {
139363,
},
["Lanterne des esprits"] = {
139364,
},
["Minuscule carpe blanche"] = {
139365,
},
["Purge de Xerrath"] = {
139366,
},
["Essence siphonnée de Yu’lon"] = {
139369,
},
["Essence siphonnée de Xuen"] = {
139372,
},
["Essence siphonnée de Niuzao"] = {
139373,
},
["Essence siphonnée de Chi Ji"] = {
139374,
},
["Summon Wrathion Intro"] = {
139384,
},
["Rugissement bestial"] = {
139385,
225393,
225395,
396991,
},
["Event Cleanup"] = {
139386,
140001,
140098,
140132,
140266,
142542,
146711,
},
["Apparition de dipneustes de jade luminescents"] = {
139387,
},
["Player Kill Handler"] = {
139389,
},
["Player Kill Credit"] = {
139390,
283324,
283326,
316669,
},
["Radeau de pêche"] = {
139391,
},
["Dynamite de pêche"] = {
139392,
},
["Amélioration de la forge du Tonnerre"] = {
139401,
139431,
},
["Ondes de fureur"] = {
139402,
139404,
139424,
139425,
139427,
139456,
},
["Serpent-nuage du gladiateur malveillant"] = {
139407,
},
["Thunder Forge Buff Periodic"] = {
139422,
},
["Wild Fire Omni Channel"] = {
139426,
},
["Effet portail : Cime Pourpre"] = {
139428,
},
["Portail : Cime Pourpre"] = {
139429,
},
["Téléportation : arène de Castagn’ar"] = {
139432,
},
["Boules de feu sauvage"] = {
139433,
},
["Portail : Promontoire de Cherchelaube"] = {
139434,
},
["Wild Fire Balls Impact"] = {
139435,
},
["Effet portail : Promontoire de Cherchelaube"] = {
139436,
},
["Téléportation : Bar-Tabasse de Bizmo"] = {
139437,
},
["Sombres représailles"] = {
139438,
},
["Wild Frost Omni Channel"] = {
139439,
},
["Boules de givre sauvage"] = {
139440,
},
["Wild Frost Balls Impact"] = {
139441,
},
["Serpent-nuage de cobalt fulminant"] = {
139442,
},
["Tempête de météores"] = {
139443,
139445,
139447,
139602,
139658,
179215,
179217,
215534,
215555,
238537,
238538,
248333,
248334,
248335,
248336,
255965,
255969,
255973,
284912,
432402,
432424,
432425,
432426,
433358,
447491,
1240262,
},
["Sha Boss Cosmetic Spawn"] = {
139444,
},
["Invocation d’un embusqué wu kao"] = {
139446,
},
["Couvée de Ji Kun"] = {
139448,
},
["GT to Taran Zhu"] = {
139449,
},
["GT to Taoshi"] = {
139450,
},
["GT to Lor'themar"] = {
139451,
},
["Wild Poison Omni Channel"] = {
139452,
},
["Wild Arcane Omni Channel"] = {
139453,
},
["Wild Fire Directed Channel"] = {
139454,
},
["Wild Fire Ready Directed Channel"] = {
139455,
},
["Horde Shipyard Scenario Breadcrumb"] = {
139457,
},
["Propulseur arcanique"] = {
139459,
},
["Chevaucher un dinosaure"] = {
139460,
},
["Lumière d’esprit"] = {
139461,
140444,
},
["Etincelle d’âme"] = {
139462,
},
["Lance d’ombre"] = {
139465,
341890,
1279666,
1279667,
},
["Launch Alliance Panda Riding Quest"] = {
139471,
},
["Launch Blood Elf Riding Quest"] = {
139472,
},
["Launch Draenei Riding Quest"] = {
139473,
139486,
},
["Launch Dwarf Riding Quest"] = {
139474,
},
["Launch Gnome Riding Quest"] = {
139475,
},
["Launch Goblin Riding Quest"] = {
139476,
},
["Launch Horde Pandaren Riding Quest"] = {
139478,
},
["Launch Human Riding Quest"] = {
139479,
},
["Launch Night Elf Riding Quest"] = {
139480,
},
["Launch Orc Riding Quest"] = {
139481,
},
["Launch Tauren Riding Quest"] = {
139482,
},
["Launch Troll Riding Quest"] = {
139483,
},
["Launch Undead Riding Quest"] = {
139484,
},
["Sombres vents"] = {
139485,
139499,
139535,
140781,
167884,
167885,
176238,
176250,
177131,
177494,
254249,
254251,
254252,
254253,
},
["Arme bénie par le tonnerre"] = {
139487,
},
["Poussière soporifique"] = {
139488,
173590,
173591,
312637,
},
["Déverrouillage de la porte ancienne"] = {
139489,
},
["Piège de rune de givre"] = {
139490,
},
["Potion de pieds lestes"] = {
139492,
},
["Un banal caillou"] = {
139495,
},
["Wild Frost Directed Channel"] = {
139500,
},
["Wild Frost Ready Directed Channel"] = {
139501,
},
["Interruption du bouclier"] = {
139503,
140021,
},
["Balles de poison déchaînées"] = {
139504,
},
["Pêche à la lance crasselame"] = {
139505,
},
["Dans un cocon"] = {
139506,
260791,
287444,
287446,
287455,
287457,
452075,
453474,
453475,
455508,
455509,
455518,
455519,
1304384,
},
["Wild Poison Balls Impact"] = {
139507,
},
["Wild Poison Directed Channel"] = {
139509,
},
["Wild Poison Ready Directed Channel"] = {
139510,
},
["Tempête de sang"] = {
139512,
139514,
270288,
270290,
274802,
274804,
304584,
1330867,
1331075,
},
["Boules arcaniques sauvages"] = {
139513,
},
["Wild Arcane Balls Impact"] = {
139515,
},
["Wild Arcane Directed Channel"] = {
139517,
},
["Wild Arcane Ready Directed Channel"] = {
139518,
},
["Lancer de dés"] = {
139519,
1216191,
1216196,
1216197,
1216198,
1216199,
1216200,
},
["Radeau volé"] = {
139520,
},
["Flavor Event Tracking Aura"] = {
139521,
},
["Play Event if Eligible"] = {
139523,
},
["Play Event after turning in Reputation Quest"] = {
139524,
},
["Gurrggggle"] = {
139525,
139526,
},
["Bruissement"] = {
139527,
139528,
252092,
},
["Shpshhh"] = {
139529,
},
["Marque des Wu Kao"] = {
139533,
},
["Spellblade Area Trigger"] = {
139534,
},
["Séquence d’activation"] = {
139537,
},
["Hu’seng le gardien de la porte endormi"] = {
139538,
},
["Launch Horde Flying Quest"] = {
139539,
},
["Launch Alliance Flying Quest"] = {
139540,
},
["Launch Flying Quest"] = {
139541,
},
["Ninja Rope Channel"] = {
139542,
},
["Wu Kao en descente"] = {
139543,
},
["Téléportation vers Za’Tual"] = {
139553,
139984,
},
["Téléportation vers l’Ouragan des mers"] = {
139554,
},
["Marque de Hekima"] = {
139555,
},
["Téléportation vers la cour des Ossements"] = {
139556,
139987,
},
["Téléportation vers la Gouverne cramoisie"] = {
139557,
},
["Boule de foudre d’Al’chukla"] = {
139562,
},
["Face Vehicle"] = {
139563,
},
["Fail Trigger Aura"] = {
139564,
},
["Alliance Shipyard Scenario Breadcrumb"] = {
139566,
},
["GT to Jaina"] = {
139567,
},
["Point de combo retardé"] = {
139569,
},
["Shipyard Scenario Credit"] = {
139572,
},
["To the Skies Credit"] = {
139573,
},
["Warlord Teng Credit"] = {
139575,
},
["Electromancer Ju'le Credit"] = {
139576,
},
["Incomplete Drakkari Colossus Credit"] = {
139577,
},
["Quête de scénario : L’assaut de Shaol’mara"] = {
139581,
},
["Sang élémentaire de Megaera"] = {
139586,
139587,
139588,
139589,
},
["Ping Al'Chukla"] = {
139591,
},
["Fureur de l’assaut des Saccage-Soleil"] = {
139592,
},
["Courroux de l’offensive du Kirin Tor"] = {
139593,
},
["Aile-de-sang cuirassée"] = {
139595,
},
["Master Plow Effect - Occupied Soil"] = {
139892,
},
["Détruire le collecteur de mana des Saccage-Soleil"] = {
139603,
},
["Meteor Storm Player Targeting"] = {
139606,
},
["Set Health to Demon Creator Health"] = {
139615,
},
["Balayage des chaînes"] = {
139629,
139630,
139632,
139634,
},
["Enchantement d’arme (Tyrannie glorieuse)"] = {
139631,
},
["Chaîne de traction"] = {
139635,
139636,
139637,
154186,
158414,
163007,
167241,
167283,
174034,
175022,
177379,
182119,
182122,
190344,
252070,
},
["5.2 Intro Quest - Horde"] = {
139638,
},
["5.2 Intro Quest - Alliance"] = {
139640,
},
["Main de foudre d’Al’chukla"] = {
139644,
},
["Effondrement thermique"] = {
139645,
139911,
139970,
},
["Incantation de Vu"] = {
139657,
},
["Horridon Loot"] = {
139659,
},
["Zandalari Troll Council Loot"] = {
139661,
},
["Tortos Loot"] = {
139662,
},
["Magaera Loot"] = {
139663,
},
["Ji'kun, the Ancient Mother Loot"] = {
139664,
},
["Durumu the Forgotten Loot"] = {
139665,
},
["Primordious Loot"] = {
139666,
},
["Dark Animus Loot"] = {
139667,
},
["Ra-den Loot"] = {
139668,
},
["Iron Qon Loot"] = {
139669,
},
["The Empyreal Queens Loot"] = {
139670,
},
["Lei Shen, The Thunder King Loot"] = {
139671,
},
["Jin'rokh the Breaker Loot"] = {
139673,
},
["Jin'rokh the Breaker Bonus"] = {
139674,
},
["Horridon Bonus"] = {
139677,
},
["Zandalari Troll Council Bonus"] = {
139679,
},
["Tortos Bonus"] = {
139680,
},
["Magaera Bonus"] = {
139682,
},
["Attraction de la tempête"] = {
139683,
139923,
139925,
},
["Ji'kun, the Ancient Mother  Bonus"] = {
139684,
},
["Arrivée ancestrale"] = {
139685,
},
["Durumu the Forgotten Bonus"] = {
139686,
},
["Primordious Bonus"] = {
139687,
},
["Dark Animus Bonus"] = {
139688,
},
["Iron Qon Bonus"] = {
139689,
},
["The Empyreal Queens Bonus"] = {
139690,
},
["Lei Shen, The Thunder King Bonus"] = {
139691,
},
["Ra-den Bonus"] = {
139692,
},
["Oondasta Loot"] = {
139694,
140807,
},
["Arcane Missile Primer"] = {
139695,
},
["Lancer un javelot"] = {
139696,
139697,
139698,
},
["Jin'rokh the Breaker - LFR Rep Gain"] = {
139699,
},
["Horridon - LFR Rep Gain"] = {
139700,
},
["Zandalari Troll Council - LFR Rep Gain"] = {
139701,
},
["Tortos - LFR Rep Gain"] = {
139702,
},
["Magaera - LFR Rep Gain"] = {
139703,
},
["Ji'kun, the Ancient Mother - LFR Rep Gain"] = {
139704,
},
["Durumu the Forgotten - LFR Rep Gain"] = {
139705,
},
["Primordious - LFR Rep Gain"] = {
139706,
},
["Dark Animus - LFR Rep Gain"] = {
139708,
},
["Iron Qon - LFR Rep Gain"] = {
139709,
},
["The Empyreal Queens - LFR Rep Gain"] = {
139710,
},
["Lei Shen, The Thunder King - LFR Rep Gain"] = {
139711,
},
["Stand Variant"] = {
139716,
139717,
139719,
},
["Bouclier à projectiles"] = {
139718,
},
["Invocation de Vereesa"] = {
139722,
139725,
},
["Heurt arcanique"] = {
139724,
139862,
139863,
139864,
139887,
139898,
167279,
},
["Invocation d’Elsia"] = {
139726,
139727,
},
["Invocation de grunt orc"] = {
139728,
},
["Invocation d’un paysan humain"] = {
139729,
},
["Invocation d’un étudiant de Chi Ji"] = {
139731,
},
["Tenter de se dégager"] = {
139732,
},
["Invocation de Pandashan"] = {
139733,
},
["Invocation de klaxxi"] = {
139734,
},
["Invocation d’une caisse remplie"] = {
139735,
},
["Détruire le focalisateur de mana du Kirin Tor"] = {
139736,
},
["Porte une boîte"] = {
139737,
139738,
139739,
139740,
139741,
144392,
144394,
153899,
168204,
227358,
290580,
427283,
},
["Quête de scénario : En route vers les cieux !"] = {
139742,
139743,
},
["Ouvrage : Epingles en ectofer"] = {
139745,
},
["Ouvrage : Vaisselle simple"] = {
139746,
},
["Ouvrage : Wok en ectofer"] = {
139747,
},
["Ouvrage : Louche en ectofer"] = {
139748,
},
["Ouvrage : Tisonnier en ectofer"] = {
139749,
},
["Ouvrage : Crochet en ectofer"] = {
139750,
},
["Ouvrage : Spatules en ectofer"] = {
139751,
},
["Ouvrage : Cuillères décoratives"] = {
139753,
},
["Ouvrage : Bêche en ectofer"] = {
139754,
},
["Ouvrage : Aiguilles en ectofer"] = {
139755,
},
["Ouvrage : Tonneau en ectofer"] = {
139756,
},
["Ouvrage : Scie en ectofer"] = {
139757,
},
["Rage de Megaera"] = {
139758,
139765,
139816,
139817,
139818,
139819,
139820,
139821,
},
["Ouvrage : Fil d’ectofer"] = {
139759,
},
["Ouvrage : Marmite en ectofer"] = {
139760,
},
["Ouvrage : Tasses en ectofer"] = {
139761,
},
["Ouvrage : Bols en ectofer"] = {
139762,
},
["Ouvrage : Cloches en ectofer"] = {
139763,
},
["Ouvrage : Caisse en ectofer"] = {
139764,
},
["Énergie latente"] = {
139766,
182008,
188908,
1239675,
},
["Jeter une potion poissonneuse"] = {
139768,
},
["Ouverture d’un coffre orageux"] = {
139770,
},
["Frappe cosmique"] = {
139772,
139774,
139788,
139789,
139790,
139791,
364902,
},
["Bannière de l’empire mantide"] = {
139773,
139775,
139776,
},
["Choc minéral"] = {
139777,
213577,
213578,
216124,
216189,
289004,
},
["Antique nourrisseur de sève"] = {
139779,
},
["La mantide religieuse"] = {
139780,
},
["Balise sonore inerte"] = {
139781,
},
["Restes de parangon"] = {
139782,
},
["Lampe mantide"] = {
139783,
},
["Récolteur à pollen"] = {
139784,
},
["Récipient de sève kypari"] = {
139785,
},
["Saccage-ciel mantide"] = {
139786,
},
["Générateur d’impulsions soniques"] = {
139787,
},
["Du butin !"] = {
139792,
303778,
},
["Invocation du buste de la statue"] = {
139793,
},
["Choc sauvage"] = {
139795,
139796,
139797,
},
["Dalle à flammes"] = {
139799,
250450,
250452,
298301,
},
["Dalle à nuage"] = {
139800,
250459,
250460,
330751,
464063,
},
["Carreau de foudre"] = {
139801,
},
["Dalle à flèches"] = {
139802,
298296,
},
["Invocation de trésor saurok"] = {
139813,
},
["Sit"] = {
139814,
149278,
149279,
},
["Rugissement triomphant"] = {
139815,
140920,
140921,
203712,
354405,
},
["Braises"] = {
139822,
139834,
139835,
139836,
169012,
222572,
264364,
407314,
407315,
456311,
1278780,
1291113,
},
["Quelque chose d’horrible dans l’air"] = {
139825,
},
["Agonie et anima"] = {
139826,
},
["Zao’cho le Malfaisant"] = {
139827,
},
["Des pierres tombent, des gens meurent"] = {
139828,
},
["Yeux du roi-tonnerre"] = {
139829,
},
["La tempête apprivoisée"] = {
139830,
},
["Requiem pour une reine"] = {
139831,
},
["Substance visqueuse"] = {
139833,
141036,
1304935,
},
["Poing gelé"] = {
139837,
},
["Gel arctique"] = {
139841,
139842,
139843,
139844,
},
["Jeter une pièce de monnaie"] = {
139849,
},
["Teleport All to Depths"] = {
139852,
},
["Torrent de glace"] = {
139857,
139866,
139870,
139889,
139890,
140213,
},
["Porteur de tempête"] = {
139871,
139874,
},
["Player Farm - Summon Squatting Virmen (Stunned)"] = {
139879,
},
["Mod Scale -10% [DNT]"] = {
139880,
},
["Aïe !"] = {
139882,
},
["Reduce Critical Strike Damage"] = {
139883,
},
["Venin ancien"] = {
139888,
140441,
},
["Increased PVP Power (2H PVP Weapon Budget) Tyrannical Elite"] = {
139891,
},
["Player Farm - Criteria Debug - 00 All Occupied Soil"] = {
139893,
},
["Frappe thermique"] = {
139894,
},
["Player Farm - Reverse Cast Summon Squatting Virmen (Stunned)"] = {
139896,
},
["Virmen Dust Puff"] = {
139897,
},
["Player Farm - Summoned Demon Aura Removed"] = {
139905,
},
["Player Farm - Occupied Soil Ping (Stunned)"] = {
139906,
},
["Sha Boss Cosmetic Missile"] = {
139907,
},
["Sha Boss Stalker Cosmetic"] = {
139908,
},
["Weekly 5-Man Boss Tracking Quest"] = {
139912,
},
["Thermodynamique"] = {
139913,
},
["[DND] Pierre"] = {
139915,
},
["Invocation du fermier Yoon"] = {
139916,
},
["Expansion thermique"] = {
139917,
139921,
139971,
},
["[DND] Pierre 1"] = {
139918,
},
["Ciblé : Échange de matière"] = {
139919,
},
["[DND] Pierre 2"] = {
139920,
},
["[DND] Summon Basic Campfire - Pierre"] = {
139929,
},
["[DND] Despawn Basic Campfire - Pierre"] = {
139930,
},
["Mordille-chevilles zandalari"] = {
139932,
},
["Écrase-pieds zandalari"] = {
139933,
},
["Ronge-orteils zandalari"] = {
139934,
},
["Intro Scene Prevention Aura"] = {
139935,
},
["Frénésie de l’hydre"] = {
139942,
},
["Summon Stern Eye Wrapper [DNT]"] = {
139946,
},
["Anim Replacement: Swim/Fly -> Walk"] = {
139950,
},
["Repoussement à gauche"] = {
139953,
},
["Timed Run Started Spell"] = {
139955,
},
["Thunder Forged Spear Cosmetic Sparkles"] = {
139956,
},
["Renforcement du javelot de foudre"] = {
139959,
},
["Hozen Faction Set, Hated"] = {
139962,
},
["Ténèbres insoutenables"] = {
139964,
181614,
181615,
181616,
252909,
353040,
353491,
359932,
1286258,
1286263,
1286264,
},
["Semer des graines de carillonnette"] = {
139975,
},
["Semer des graines de serpencine"] = {
139977,
},
["Semer des graines énigmatiques"] = {
139978,
},
["Semer des graines de bulbemage"] = {
139981,
},
["Semer des graines de cactus des Cisailles"] = {
139983,
},
["Dest Facing Targeting Primer"] = {
139985,
},
["Semer des graines de feuillociraptor"] = {
139986,
},
["See Anduin's Cane in Mason's Folly"] = {
139988,
},
["See Anduin at Mason's Folly"] = {
139989,
},
["Invocation d’un sha sangsue"] = {
139990,
},
["Diffusion"] = {
139991,
139992,
139993,
139994,
209725,
209831,
209832,
209838,
209841,
},
["Mason's Folly Finale Event"] = {
139999,
},
["Temps limité"] = {
140000,
},
["Porte le javelot de foudre"] = {
140004,
},
["Scenario Completion Blackout Aura"] = {
140005,
},
["Invocation d’un trésor saurok"] = {
140008,
},
["Et soudain, un saurok au trésor !"] = {
140009,
},
["Sommeil éternel"] = {
140011,
339372,
},
["Frappe de javelot de foudre"] = {
140012,
},
["Al'chukla Credit"] = {
140015,
},
["Javelot de foudre en fourreau"] = {
140017,
},
["Rayon chargé"] = {
140018,
},
["Charged Beam (Right Hand)"] = {
140020,
},
["Activer toutes les enclumes"] = {
140027,
},
["Arcane Amplifier Visual"] = {
140028,
},
["Échelle de l’hydre"] = {
140029,
},
["Lourdes chaînes"] = {
140030,
140032,
299059,
340100,
},
["Pet Saver Aura"] = {
140033,
145318,
},
["Ji-Kun Pet Saver Area Triggers [DNT]"] = {
140035,
140037,
},
["Clear Phase"] = {
140038,
},
["Malfunctioning Arcane Amplifier Visual"] = {
140039,
},
["Splendeur du cuir"] = {
140040,
},
["Splendeur des écailles"] = {
140041,
},
["Amplificateur arcanique défectueux"] = {
140042,
140045,
},
["Lightning Tree Strike"] = {
140043,
},
["Cœur du serpent"] = {
140050,
},
["Cinders Backup"] = {
140053,
},
["Summon Player Mount"] = {
140056,
140093,
140119,
140126,
},
["Téléportation à l’île du Tonnerre"] = {
140059,
140125,
},
["Diamant primordial"] = {
140060,
},
["Electric Discharge Visual"] = {
140061,
},
["Restauration céleste"] = {
140065,
},
["Main enflammée"] = {
140066,
},
["Chef spirituel"] = {
140070,
197080,
},
["Création de couronne des cieux"] = {
140073,
},
["Abandon de la zone de mission"] = {
140078,
},
["Ruée de berserker"] = {
140079,
158986,
159001,
159002,
159004,
159028,
159029,
159055,
160460,
163180,
163823,
170208,
170211,
},
["Projectiles enflammés"] = {
140083,
},
["Repoussement loin à gauche"] = {
140085,
},
["Repoussement loin à droite"] = {
140086,
},
["Mission Bounds Protection"] = {
140089,
140792,
},
["Summon Boardgame Event Bunny"] = {
140091,
},
["Serres infectées"] = {
140092,
140094,
158498,
167571,
},
["Stairway Action Trigger Delay"] = {
140096,
},
["Summon Intro Scene"] = {
140097,
140130,
142541,
146710,
},
["Téléportation vers la morne Lande"] = {
140099,
140756,
},
["Thunder Forged Spear Cosmetic (Lightning Strikes)"] = {
140100,
},
["Lightning Strike (Cosmetic)"] = {
140101,
140507,
140527,
140540,
140678,
140681,
140857,
},
["Voir Anduin en haut"] = {
140104,
},
["Rage des Zandalari"] = {
140108,
141315,
},
["Activer une enclume aléatoire"] = {
140111,
},
["Énergie gangrenée"] = {
140116,
140135,
140136,
140137,
140141,
140159,
140160,
140161,
140163,
140164,
215378,
224219,
233111,
239496,
240121,
},
["Posture protectrice"] = {
140117,
},
["Defender Self Stun DND"] = {
140120,
},
["Se dénoncer"] = {
140131,
140133,
},
["Anvil Active Cosmetic DND"] = {
140134,
},
["Find Anvil Stalker Dest Dummy"] = {
140140,
},
["Etincelle de vie de Zanza"] = {
140142,
},
["Insigne de l’assaut des Saccage-Soleil"] = {
140143,
},
["Insigne supérieur de l’offensive des Saccage-Soleil"] = {
140144,
},
["Insigne de l’offensive du Kirin Tor"] = {
140145,
},
["Insigne supérieur de l’offensive du Kirin Tor"] = {
140147,
},
["Rejeton de wyrm du Néant"] = {
140151,
},
["Insigne de l’assaut des Pandashan"] = {
140152,
},
["Summon Zandalari Rider"] = {
140153,
},
["Poison désespétale"] = {
140154,
},
["Force Cast - Summon Zandalari Rider"] = {
140155,
},
["Déverrouillage du trésor funéraire de Lei Shen"] = {
140156,
},
["Shoot - Zandalari Mount"] = {
140157,
},
["Shoot - Zandalari Troll"] = {
140158,
},
["Ouvrage : Pioches en ectofer"] = {
140165,
},
["Ouvrage : Cadres en ectofer"] = {
140166,
},
["Ouvrage : Poêles en ectofer"] = {
140167,
},
["Ouvrage : Statue en ectofer"] = {
140168,
},
["Create Tile Trap Area Trigger"] = {
140170,
140786,
298298,
},
["Loot Room Completion Area"] = {
140172,
},
["Bonus Burial Trove Key"] = {
140174,
},
["Create Shan'ze Ritual Stones"] = {
140175,
},
["Create Shan'ze Ritual Stones Timer"] = {
140176,
},
["Pointe du Néant"] = {
140178,
203593,
211476,
211478,
246090,
246091,
246092,
},
["Tempête palpitante"] = {
140180,
},
["Sac en peau magnifique"] = {
140185,
},
["Bridge Event"] = {
140186,
},
["Summon Image of Wrathion"] = {
140195,
},
["Wrathion's Wings"] = {
140197,
140520,
},
["Malédiction de pierre"] = {
140207,
182131,
224563,
259817,
369365,
},
["Brûlure du vent"] = {
140208,
218519,
1246227,
},
["Wrathion Comment"] = {
140214,
},
["Coup réverbérant"] = {
140220,
140221,
140224,
140225,
},
["Grande recommandation de l’offensive du Kirin Tor"] = {
140226,
},
["Grande recommandation de l’assaut des Saccage-Soleil"] = {
140228,
},
["Grande recommandation de l’assaut des Pandashan"] = {
140235,
},
["Craquement de foudre"] = {
140236,
140239,
140240,
140241,
140244,
140261,
},
["Zul'chaka Cosmetic"] = {
140237,
},
["Ra-den - LFR Rep Gain"] = {
140242,
},
["Esprit éternel"] = {
140247,
},
["Navrecorne primordial doré"] = {
140249,
},
["Navrecorne primordial cramoisi"] = {
140250,
},
["Onde de puissance"] = {
140254,
140256,
140257,
140259,
},
["Purple Fire Cosmetic"] = {
140255,
},
["Vol des ordres de réparation"] = {
140260,
},
["AICast Stealing Workshop Orders"] = {
140262,
},
["Force Cast - Summon Elemental"] = {
140264,
},
["Summon Thunder King Finale"] = {
140265,
},
["Tir précis"] = {
140267,
1214464,
1214468,
},
["Straight Shot Precast"] = {
140273,
},
["Extraction de sang"] = {
140278,
},
["Diffusion de sang"] = {
140279,
},
["Player Targeted Fire Balls"] = {
140280,
},
["Pluie de crânes"] = {
140281,
140282,
140283,
140284,
},
["Player Targeted Frost Balls"] = {
140285,
},
["Player Targeted Poison Balls"] = {
140286,
},
["Player Targeted Arcane Balls"] = {
140287,
},
["Guérison des os"] = {
140290,
},
["Renforcer les os"] = {
140291,
},
["Balise du Kirin Tor"] = {
140292,
140294,
140295,
},
["Jet d’osselets"] = {
140293,
193316,
208244,
285171,
315508,
473248,
1214909,
},
["Bouclier conducteur"] = {
140296,
},
["Balise des Saccage-Soleil"] = {
140297,
140298,
140300,
},
["Électrisé"] = {
140301,
372980,
},
["Add to Participating Percentage"] = {
140302,
140303,
},
["Quest Turn-In Check"] = {
140304,
140305,
},
["Entaille solaire"] = {
140311,
},
["Retraite tactique"] = {
140312,
156220,
156883,
339651,
339654,
366866,
366869,
389688,
389890,
},
["Hymne de silence"] = {
140315,
},
["Heurt électrique"] = {
140316,
},
["Regard d'esprit"] = {
140322,
140669,
140675,
},
["Etincelle de rituarcaniste"] = {
140324,
},
["Explosion gazeuse"] = {
140325,
140326,
140336,
193047,
214972,
},
["Ondes de lumière"] = {
140327,
140330,
},
["Ailes de vengeance"] = {
140331,
},
["Water Splash (Self) - Aura"] = {
140332,
},
["Charge de la forge du Tonnerre en cours"] = {
140334,
140487,
},
["Tonneau de bière"] = {
140335,
422465,
},
["Defender High HP Cosmetic (DND)"] = {
140337,
},
["Holding the Heart"] = {
140338,
},
["Poigne de l’effroi"] = {
140340,
140341,
140342,
140344,
},
["Activer l’enclume la plus proche"] = {
140343,
},
["Summon Taoshi's Bomb"] = {
140345,
},
["Entaille de la lune"] = {
140346,
},
["Tournoiement valeureux"] = {
140349,
},
["Désactiver toutes les enclumes"] = {
140350,
140545,
},
["Quitter le mode berserker"] = {
140352,
},
["Jets de feu"] = {
140354,
140357,
140358,
140373,
},
["Vent de carapace"] = {
140356,
140372,
},
["Dead Leviathan Cosmetic"] = {
140359,
},
["Attraction des Arcanes"] = {
140360,
},
["Bannière de l’offensive du Kirin Tor"] = {
140365,
},
["Bannière de l’assaut des Saccage-Soleil"] = {
140370,
},
["Pointe glaciaire"] = {
140377,
199509,
199786,
214325,
228600,
284840,
284844,
338488,
338493,
338560,
338561,
338622,
346529,
346531,
346534,
346544,
346578,
388033,
1236209,
1236211,
1262860,
1262862,
1292270,
1294151,
1294152,
1294155,
1294156,
},
["Poussée flamboyante"] = {
140378,
372087,
372088,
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
["Quest Bang for PvE vs. PvP Choice"] = {
140379,
},
["Bouclier de glaire d’hydre"] = {
140380,
},
["Charge de la forge du Tonnerre"] = {
140382,
140489,
},
["Destroy Staff of Antonidas"] = {
140386,
},
["Trigger Iris Cinematic"] = {
140388,
},
["Appel du pterreurdaile"] = {
140389,
},
["Lancer de fût"] = {
140391,
140392,
146213,
146214,
146217,
},
["Téléportation vers la fosse de création des Sauroks"] = {
140395,
},
["Secousse fétide"] = {
140397,
140405,
140406,
140407,
},
["Torgnole"] = {
140398,
161397,
162306,
174087,
174464,
257817,
257818,
260214,
363388,
432068,
456246,
458228,
458685,
459799,
1216186,
1252738,
1252741,
},
["Straight Shot Missile"] = {
140399,
},
["Marque du prophète"] = {
140400,
},
["Piétinement de diablosaure"] = {
140409,
224059,
224060,
224061,
},
["Rugissement de diablosaure"] = {
140411,
},
["Choc gravitationnel"] = {
140412,
140413,
140420,
},
["Force des Loas"] = {
140415,
140422,
},
["Loa du ravasaure"] = {
140417,
},
["Régurgitation acide"] = {
140424,
140427,
},
["Réveiller le poivrot"] = {
140426,
},
["Inconscient"] = {
140430,
141985,
174794,
197827,
217749,
217750,
218231,
218298,
234263,
244177,
244180,
244195,
259263,
261652,
268615,
281146,
292268,
322694,
},
["Gueule de bois"] = {
140432,
220404,
},
["Migraine"] = {
140434,
},
["Wipe Threat on Non Tanks"] = {
140440,
},
["Pris en embuscade"] = {
140447,
},
["Se débarrasser en se secouant"] = {
140448,
219109,
219111,
},
["Vil crachat"] = {
140454,
140456,
140460,
140476,
178495,
178496,
242669,
242674,
250947,
260143,
319898,
328534,
328537,
423471,
1302936,
},
["Bombes fumigènes"] = {
140467,
140625,
},
["Summon Channel Target"] = {
140473,
},
["Target Channel Target"] = {
140477,
},
["Attirer les cibles proches"] = {
140479,
},
["Cosmetic - Submerge Emerge"] = {
140483,
179813,
281455,
390806,
},
["Create Frozen Rune Trap Area Trigger"] = {
140484,
},
["Piège à runes gelé"] = {
140485,
},
["Plaie de la pierre"] = {
140486,
},
["Invocation d’un portail pour l’île du Tonnerre"] = {
140491,
140492,
},
["Malédiction des langues bredouillantes"] = {
140496,
},
["Héritage du sang"] = {
140497,
140498,
},
["Désactiver le champ de force"] = {
140500,
},
["Malaise"] = {
140501,
140503,
},
["Bassin volatil"] = {
140506,
},
["Mutation volatile"] = {
140508,
141094,
},
["Mutation volatile de Primordius"] = {
140509,
},
["Cessation"] = {
140511,
140513,
140514,
140515,
140517,
140519,
},
["Cessation téléportation"] = {
140512,
},
["Mort du masque d’esprit"] = {
140518,
},
["Rivières de sang"] = {
140526,
140550,
140556,
},
["Cesser"] = {
140531,
},
["Robuste"] = {
140532,
253785,
341114,
341115,
},
["Venin enchanté"] = {
140541,
223101,
1316541,
},
["Renforcement de hache"] = {
140543,
},
["Abomination mutée"] = {
140544,
},
["Totalement muté"] = {
140546,
140706,
},
["Sauvegarder/Renvoyer la mascotte"] = {
140557,
290841,
},
["Restauration de mascotte"] = {
140558,
161132,
},
["Rompre le ciblage du joueur"] = {
140562,
},
["Toucher de Ksu’la"] = {
140568,
},
["Leçon d’Icare"] = {
140571,
},
["Apparition de gardien éternel"] = {
140577,
},
["Canalisation de la cloche"] = {
140579,
},
["Sound Effect Aura 1"] = {
140585,
},
["Sound Effect Aura 2"] = {
140587,
},
["Sound Effect Aura 3"] = {
140588,
},
["Sound Effect Aura 4"] = {
140589,
},
["Sound Effect Aura 5"] = {
140590,
},
["Sound Effect Aura 6"] = {
140591,
},
["Dropped [DNT]"] = {
140593,
},
["Explosion fongique"] = {
140596,
140598,
415345,
415356,
},
["Appel sonique"] = {
140600,
},
["Majesté de Moira"] = {
140602,
435177,
},
["Internal Maze Test CCW [DNT]"] = {
140603,
},
["Internal Maze Test CW [DNT]"] = {
140604,
},
["Reliquary Pick (Creature Visual)"] = {
140607,
},
["Generic Area Trigger (On Interact)"] = {
140610,
},
["Reliquary Pick (Create Area Trigger)"] = {
140611,
},
["Soins de Moira"] = {
140614,
448092,
448093,
448531,
},
["Éclats de schiste"] = {
140616,
},
["Volatilisé"] = {
140617,
141024,
149501,
149502,
209026,
308624,
},
["Piquants de cristal"] = {
140619,
},
["Activate Bell"] = {
140627,
},
["Prison éternelle"] = {
140629,
},
["Ailes de mantides brunes"] = {
140633,
},
["Invocation d’élémentaires"] = {
140634,
140635,
140636,
},
["Barrière de rituarcaniste"] = {
140661,
140662,
},
["Zero Critical Strike Chance"] = {
140664,
},
["Cancel Scene Aura"] = {
140670,
},
["Rugissement horrible"] = {
140673,
232331,
425035,
},
["Piétinement trépidant"] = {
140676,
},
["Lancer de stalactite"] = {
140677,
},
["Brumes asphyxiantes"] = {
140682,
186338,
186339,
186347,
241182,
241183,
241184,
},
["Souffle corrosif"] = {
140684,
140685,
140686,
162236,
162238,
174453,
283578,
283621,
283623,
385172,
413483,
1296957,
1301491,
1301493,
1303103,
},
["Flagquest The Mission"] = {
140698,
},
["Carapace de cristal : maximum !"] = {
140701,
},
["Defending the Rift Kill Credit - backup"] = {
140705,
},
["Channeling Storms"] = {
140708,
},
["Recrue de la Brigade gob"] = {
140713,
140714,
142021,
142022,
142783,
142784,
},
["See Chat Bubble on Toya"] = {
140723,
},
["[DNT] Tell Feather to Loop Hold"] = {
140732,
},
["Boisson correcte"] = {
140738,
},
["Boisson incorrecte"] = {
140739,
},
["Mingus Actor Slain"] = {
140745,
},
["Feu du titan"] = {
140746,
140747,
},
["Regard furieux du titan"] = {
140748,
140750,
},
["Faire face au joueur"] = {
140749,
279804,
},
["Courroux du titan"] = {
140751,
140752,
},
["Regard du titan"] = {
140754,
140755,
},
["Invocation d'abyssal"] = {
140762,
157904,
},
["Ball Target"] = {
140770,
140771,
},
["Ping Quilen Statue Mount Bunny"] = {
140773,
},
["Protection du heaume de commandement"] = {
140782,
},
["Détruire le sceptre"] = {
140783,
},
["Cancel Taoshi Aura on Demon Creator"] = {
140785,
},
["Feed Appearance Spell (Alternate Color) [DNT]"] = {
140788,
},
["Cancel Thunderous Innervation on Players"] = {
140791,
},
["Start Seek the Singal"] = {
140793,
},
["Dippy/Doopy Actor Slain"] = {
140796,
},
["Blessed Transformation Light"] = {
140799,
},
["Start Infiltrate the Temple"] = {
140802,
},
["Hexagon Area 01"] = {
140822,
},
["Hexagon Area 02"] = {
140823,
},
["Hexagon Area 03"] = {
140824,
},
["Hexagon Area 04"] = {
140825,
},
["Hexagon Area 05"] = {
140826,
},
["Hexagon Area 06"] = {
140827,
},
["Maître de l’hexagone"] = {
140828,
},
["Poison automatique"] = {
140829,
},
["Invocation de poison"] = {
140830,
},
["Poison effroyable"] = {
140831,
140999,
141000,
141001,
141002,
141007,
141012,
},
["Explosion de poison effroyable"] = {
140832,
},
["Internal Brawl Test"] = {
140840,
},
["Plastron artisanal du gladiateur effroyable en écailles"] = {
140841,
},
["Epaulières artisanales du gladiateur effroyable en plaques d’effroi"] = {
140842,
},
["Garde-jambes artisanaux du gladiateur effroyable en plaques d’effroi"] = {
140843,
},
["Heaume artisanal du gladiateur effroyable en plaques d’effroi"] = {
140844,
},
["Gantelets artisanaux du gladiateur effroyable en plaques d’effroi"] = {
140845,
},
["Plastron artisanal du gladiateur effroyable en plaques d’effroi"] = {
140846,
},
["Stase oculaire"] = {
140849,
143006,
},
["Monture d’Hexos"] = {
140850,
},
["[DNT] Durumu Entrance Stalker"] = {
140853,
},
["Teleport to Durumu [DNT]"] = {
140854,
},
["Combat à mains nues"] = {
140858,
},
["Esquive gauche"] = {
140859,
},
["Esquive droite"] = {
140860,
},
["Esquive arrière"] = {
140861,
},
["Crochet du droit"] = {
140862,
141100,
330264,
},
["Je suis Crochet"] = {
140864,
},
["Amélioration de Crochet"] = {
140865,
},
["Life Drain Warning[DNT]"] = {
140866,
},
["Extreme Hozen-Fu Effect"] = {
140872,
},
["Esquive retour"] = {
140873,
},
["Invocation de véhicule de Ty’thar"] = {
140875,
},
["Chariot de mine de l’Alliance"] = {
140876,
},
["Admiral Rogers Script Effect"] = {
140885,
},
["Ty'thar Death Prevention Aura"] = {
140887,
},
["Paf !"] = {
140889,
193697,
448341,
453588,
453591,
473149,
473209,
1217638,
},
["MAZE STARTS HERE  - 1 [DNT]"] = {
140898,
},
["MAZE STARTS HERE  - 2 [DNT]"] = {
140899,
},
["MAZE STARTS HERE  - 3 [DNT]"] = {
140900,
},
["MAZE STARTS HERE  - 4 [DNT]"] = {
140901,
},
["MAZE STARTS HERE  - 5 [DNT]"] = {
140902,
},
["MAZE STARTS HERE  - 6 [DNT]"] = {
140903,
},
["MAZE STARTS HERE  - 7 [DNT]"] = {
140904,
},
["MAZE STARTS HERE  - 8 [DNT]"] = {
140905,
},
["MAZE STARTS HERE  - 9 [DNT]"] = {
140906,
},
["MAZE STARTS HERE  - 10 [DNT]"] = {
140907,
},
["MAZE STARTS HERE  - 11 [DNT]"] = {
140908,
},
["MAZE STARTS HERE  - 12 [DNT]"] = {
140909,
},
["MAZE STARTS HERE  - 13 [DNT]"] = {
140910,
},
["MAZE STARTS HERE  - Collected [DNT]"] = {
140911,
},
["Déploiement de la boîte à boum"] = {
140912,
},
["Renversé !"] = {
140913,
},
["Se relever"] = {
140915,
},
["Mèches allégées"] = {
140918,
},
["Porte scellée"] = {
140923,
},
["Boum en boîte amélioré"] = {
140924,
},
["Relog Catcher"] = {
140925,
},
["Test Cone Spell"] = {
140927,
},
["Sceller le canal de la porte"] = {
140929,
},
["Boîte à boum"] = {
140930,
},
["Invocation d’un esprit de navrecorne"] = {
140945,
140947,
},
["Fixation redoutable"] = {
140946,
},
["Lien faible"] = {
140948,
140949,
},
["Explosion de paquetage grumelot"] = {
140950,
298063,
},
["Destin chanceux"] = {
140954,
},
["Bon grigri"] = {
140955,
},
["Remonte ses gants"] = {
140957,
},
["Flatulence de grumelot"] = {
140960,
},
["Lancer le grigri"] = {
140962,
},
["Invocation de grigri"] = {
140964,
},
["Lancer le porte-poisse"] = {
140967,
140969,
},
["Invocation de Porte-poisse"] = {
140968,
},
["Porte-poisse"] = {
140975,
},
["Corrupt Goblin"] = {
140980,
143386,
},
["Hymne de pet"] = {
140982,
},
["Cantate de flatulences"] = {
140983,
},
["Aria de mauvais grigris"] = {
140986,
},
["Lancer le grigri flatulent"] = {
140988,
},
["Npc Join Player Party Test Spell (Internal Only)"] = {
140989,
},
["Plus petite bombe tuée"] = {
140992,
},
["Durumu Eye Trail - Orange [DNT]"] = {
141006,
},
["Durumu Eye Trail - Red [DNT]"] = {
141008,
},
["Durumu Eye Trail - Blue [DNT]"] = {
141009,
},
["Durumu Eye Trail - Yellow [DNT]"] = {
141010,
},
["Flaque de crachat"] = {
141013,
},
["Exit Chamber [DNT]"] = {
141014,
},
["Cosmetic - Parachute (Chest)"] = {
141016,
},
["Sing"] = {
141017,
141018,
},
["Invocation de mauvais grigri"] = {
141019,
},
["Appel de mauvais grigri"] = {
141020,
},
["Mauvais grigri"] = {
141027,
},
["J’ai mon paquetage grumelot"] = {
141029,
},
["Détonation de plumes"] = {
141038,
141039,
},
["Bondit tout près à l’apparition"] = {
141040,
},
["Rafale de poings"] = {
141046,
},
["Gnomish Tesla Coil Visual"] = {
141047,
},
["Stealth and Invisibility Detection [DNT]"] = {
141048,
141753,
141956,
413451,
},
["Effects Test"] = {
141049,
},
["Effects Test - Clean-Up"] = {
141050,
},
["Sautillement flippant"] = {
141053,
},
["Leave Player Party"] = {
141057,
144417,
},
["Surchargé !"] = {
141059,
293935,
},
["Pierre, papier, ciseaux !"] = {
141060,
141206,
},
["Cast Filter[DNT]"] = {
141062,
289554,
},
["Chapeau de dame"] = {
141063,
},
["Bobine de Tesla en surcharge"] = {
141065,
},
["Virevolte"] = {
141066,
215479,
322120,
423064,
1259692,
},
["Fuse Visual"] = {
141068,
141075,
},
["Papier"] = {
141071,
141072,
},
["Ciseaux"] = {
141073,
141074,
},
["Souffle froid"] = {
141076,
141078,
348271,
},
["Activate After Fight Feathers[DNT]"] = {
141079,
},
["Expérimental : Yeux luisants de loup"] = {
141080,
},
["Cuirassé"] = {
141084,
262150,
315961,
315962,
},
["Activate Random Barrel"] = {
141099,
141847,
},
["Invocation de Mèche"] = {
141101,
},
["Coup au corps"] = {
141102,
},
["Sort de temps de Jeremy"] = {
141118,
},
["Picoti-picota électrique"] = {
141129,
},
["Totem de double vue"] = {
141130,
155101,
},
["Rebond critique !"] = {
141142,
},
["Parade de rapière"] = {
141152,
},
["Expérience ratée"] = {
141155,
},
["Vase Artifact (Creature Visual)"] = {
141160,
},
["Vase Artifact (Create Area Trigger)"] = {
141161,
},
["Vase Artifact"] = {
141163,
},
["Book Artifact (Creature Visual)"] = {
141164,
},
["Book Artifact (Create Area Trigger)"] = {
141165,
},
["Artéfact de livre"] = {
141166,
},
["Artéfact de parchemin"] = {
141169,
},
["Scroll Artifact (Create Area Trigger)"] = {
141171,
},
["Scroll Artifact (Creature Visual)"] = {
141172,
},
["Canal expérimental"] = {
141185,
},
["Noyau de braise"] = {
141186,
},
["Entaille verticale"] = {
141187,
142894,
},
["Coup aveugle"] = {
141189,
141290,
246120,
246377,
442913,
},
["Vagabonder"] = {
141191,
141292,
246122,
412464,
433030,
442915,
1315471,
},
["Enchaînement aveugle"] = {
141192,
442919,
},
["Caisse d’artéfacts"] = {
141194,
},
["Crate of Artifacts (Create Area Trigger)"] = {
141195,
},
["Crate of Artifacts (Creature Visual)"] = {
141196,
},
["Cleave Trigger"] = {
141197,
442916,
},
["Bouclier d’Urtharges"] = {
141203,
141387,
},
["Horde Flag Carrier Faction Reaction"] = {
141204,
},
["Alliance Flag Carrier Faction Reaction"] = {
141205,
},
["Shoot! Reverse Cast"] = {
141207,
},
["RPS Winner Check"] = {
141209,
},
["Chariot de mine de la Horde"] = {
141210,
},
["Décision importante"] = {
141222,
141223,
},
["Choisir Pierre"] = {
141224,
141226,
},
["Artifact Pickup - Normal (Visual Only)"] = {
141227,
},
["Invocation de P’tit Bling"] = {
141228,
},
["Défaillance"] = {
141229,
268734,
268735,
268736,
273078,
277206,
277215,
302480,
311050,
311247,
375048,
443900,
455177,
455182,
466863,
467343,
471259,
474059,
1214694,
},
["Préparation de la décharge…"] = {
141230,
},
["Projection vers le haut"] = {
141235,
315597,
},
["Invocation de Vents violents"] = {
141236,
},
["Lancer du papier"] = {
141237,
321095,
},
["Gifle qui rend cool"] = {
141238,
},
["Invocation de pierres légères"] = {
141239,
141240,
},
["Collection d’artéfacts"] = {
141241,
},
["Pierres légères"] = {
141242,
141247,
},
["Spellcast Omni Freeze"] = {
141245,
},
["Invocation de pierres"] = {
141246,
141248,
},
["Recouvert de papier"] = {
141249,
},
["Egalité (Pierre)"] = {
141250,
},
["Entraînement d’endurance"] = {
141252,
264662,
382940,
},
["Base de la dionée attrape-mouche"] = {
141253,
},
["Goren Visual"] = {
141254,
154451,
},
["Invocation d’un serviteur de sable"] = {
141257,
},
["Téléportation de Thatt"] = {
141260,
},
["Invocation de dionée attrape-mouche"] = {
141261,
},
["Bombs Away Targetting"] = {
141263,
141443,
142859,
},
["Dionée attrape-mouche"] = {
141265,
},
["Choisir Papier"] = {
141267,
141338,
},
["Lancer des ciseaux"] = {
141268,
},
["Invocation de ciseaux cassés"] = {
141269,
141270,
},
["Reverse Cast Give Credit 1"] = {
141272,
},
["Chapeau de princesse"] = {
141273,
},
["Reverse Cast Give Credit 2"] = {
141275,
},
["Invocation de Ga’nar"] = {
141279,
143664,
149567,
149760,
149774,
150151,
151700,
},
["Explosives Stash Cosmetic"] = {
141280,
143418,
},
["Run To Cache Dummy"] = {
141281,
},
["Dropping Gunpowder Cosmetic"] = {
141282,
},
["Lame-Visage"] = {
141283,
},
["Gunpowder Drop Channel Cosmetic"] = {
141284,
},
["Gunpowder Trail Channel Cosmetic"] = {
141285,
},
["Invocation d’un véhicule vers les Exilés"] = {
141287,
},
["Artifact Pickup - Combo Bonus (Visual Only)"] = {
141289,
},
["Summon Vehicle to Ride to Canyon"] = {
141291,
},
["Fracas sauvage"] = {
141293,
155290,
238246,
},
["KneelLoop Anim Kit Flavor"] = {
141296,
},
["Reverse Cast Give Credit 3"] = {
141297,
},
["Give Wolf Credit 3 + Apply Aura"] = {
141298,
},
["Kill Credit: Frostwolf Exile"] = {
141312,
},
["Jouer la scène"] = {
141313,
1308558,
151119,
165258,
176779,
216309,
226372,
279645,
291067,
291237,
308543,
311007,
316684,
318810,
325363,
326252,
328645,
330502,
333035,
333196,
333309,
334087,
334571,
343493,
347672,
353709,
358532,
362977,
366397,
366414,
421099,
421138,
422707,
422708,
422709,
422710,
422711,
422715,
422718,
422719,
428527,
428528,
441666,
447386,
450046,
454467,
455916,
455918,
455920,
455921,
455922,
464916,
467652,
467654,
467659,
467661,
467702,
467703,
467706,
467711,
467712,
467713,
469988,
473018,
1242762,
1250547,
1282849,
1282851,
1287311,
1287338,
},
["Canon laser"] = {
141314,
},
["Libérer l’éclaireur Barbe-de-Pierre"] = {
141316,
},
["Suivre la traînée de sang"] = {
141320,
141322,
143307,
},
["Tracking a Blood Trail - Clean Up"] = {
141321,
},
["Vampirique"] = {
141324,
142151,
},
["Explosion volatile"] = {
141326,
195712,
234707,
300095,
1215156,
1215193,
},
["Décoction volatile"] = {
141327,
208007,
441362,
441368,
441375,
441379,
443003,
},
["Elemental Death (General Trigger 1 on Boss)"] = {
141328,
},
["Bannière de rage des Zandalari"] = {
141329,
},
["Chain Lightning Visual"] = {
141335,
415274,
},
["Hose Cosmetic Spell"] = {
141336,
},
["Le roi et le conseil"] = {
141337,
},
["Le chef de guerre et les ténèbres"] = {
141339,
},
["Invocation de livres déchirés"] = {
141343,
141344,
},
["The Warchief and the Darkness - Complete"] = {
141347,
},
["Choisir Ciseaux"] = {
141348,
141349,
},
["Egalité (Papier)"] = {
141350,
},
["Egalité (Ciseaux)"] = {
141351,
},
["Invocation de ciseaux"] = {
141352,
141353,
},
["Scissors Visual"] = {
141358,
},
["Fusée presque précise"] = {
141359,
141361,
},
["Création de minerai d’ectofer"] = {
141363,
},
["Scénario : Une dague dans la nuit"] = {
141364,
},
["Scénario : Un peu de patience"] = {
141366,
},
["Scénario : Bataille en haute mer"] = {
141367,
},
["Scénario : Du sang dans la neige"] = {
141368,
},
["Scénario : Les secrets de Ragefeu"] = {
141372,
},
["Scénario : Le sombre cœur de la Pandarie"] = {
141375,
},
["Rapporter les fournitures"] = {
141378,
387875,
},
["Fusil"] = {
141381,
149308,
149309,
149317,
370291,
370292,
371950,
},
["Path of the Last Emperor: Summon Seer Hao Pham Roo"] = {
141384,
},
["Totem de givre"] = {
141386,
},
["Munitions pour fusil"] = {
141389,
149310,
},
["Plus de munitions"] = {
141390,
149311,
158340,
},
["Tirer sur les loyaux"] = {
141392,
},
["Mode assaut"] = {
141395,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
