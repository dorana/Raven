local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "frFR" then return end

local spells = {
["Grove Hippogryph Takes Off"] = {
65385,
},
["Honorer les morts"] = {
65386,
65495,
},
["Bronze Dragonsrhine Credit"] = {
65391,
},
["Bronze Dragonshrine Credit"] = {
65392,
},
["Fleurs des morts"] = {
65393,
},
["Ping Passenger One"] = {
65394,
187543,
},
["Ombre de Shadumbra"] = {
65396,
},
["Eye of the Vortex - Detect Quest Invisibility 1"] = {
65397,
},
["Eye of the Vortex - Detect Quest Invisibility 2"] = {
65398,
},
["Eye of the Vortex - Detect Quest Invisibility 3"] = {
65399,
},
["Coma digestif"] = {
65400,
},
["Force Player to Summon Mount"] = {
65401,
},
["Retour à la retraite de Raynebois !"] = {
65404,
},
["Defend the Tree!: Shade of Shadumbra's Involuntary Exit Teleport"] = {
65405,
},
["Faveur de la déesse"] = {
65408,
},
["Dans le Cauchemar"] = {
65409,
},
["Defend the Tree!: Shade of Shadumbra's Low Health Boss Emote"] = {
65413,
},
["Warsong Demolisher Explodes"] = {
65417,
},
["Force Cast Ride Thessera (Cave)"] = {
65424,
},
["Eye of the Vortex - Detect Quest Invisibility 4"] = {
65425,
},
["En maraude"] = {
65426,
},
["Invocation du haut-oracle Soo-Thann"] = {
65428,
},
["Explosion d'artéfact"] = {
65429,
},
["Invocation de l'Ancien Kekek"] = {
65430,
},
["Dan's Change Vehicle"] = {
65431,
},
["Tendril from Below: Base Effect"] = {
65432,
},
["Lancer l'explosif de Gluon"] = {
65433,
65550,
},
["Submerge & Despawn"] = {
65434,
},
["Reconstruction de l'artéfact"] = {
65435,
},
["Elekk rose au format pinte"] = {
65436,
65437,
},
["Explosion de wagon cassé"] = {
65438,
},
["Wyrm de givre du gladiateur furieux"] = {
65439,
},
["Explode Wagon:Beam"] = {
65440,
},
["Remove See Invis"] = {
65445,
99671,
},
["Tendril from Below: Constrict Cover"] = {
65447,
},
["Tendril from Below: Constrict Ride Vehicle"] = {
65448,
},
["Master's Glaive Intelligence Credit"] = {
65449,
65463,
},
["Constriction"] = {
65450,
71816,
75867,
78340,
139642,
139643,
139886,
151800,
1292452,
1306132,
1306134,
},
["Utilisation de la commande de minizep"] = {
65451,
},
["Étreinte du vent"] = {
65453,
1231318,
1231319,
},
["Pain des morts"] = {
65454,
},
["Explode Demon Trigger"] = {
65456,
},
["Explode Demon Shrink"] = {
65457,
},
["Defend the Tree!: Shade of Shadumbra's Boss Emote Controller"] = {
65458,
},
["Bougie spirituelle"] = {
65459,
65460,
},
["Blastranaar Ride"] = {
65461,
},
["Explode Demon Shrink Countdown"] = {
65462,
},
["Defend the Tree!: Shade of Shadumbra's Involuntary Exit Teleport Controller"] = {
65464,
},
["Defend the Tree!: Quest Completion - Exit Shade of Shadumbra"] = {
65465,
},
["Chevaucher un kodo de la caravane"] = {
65466,
},
["Explode Demon Trigger Countdown"] = {
65467,
},
["Chevaucher un coursier du vent"] = {
65469,
},
["Force Master Ride Wind Rider"] = {
65470,
},
["Invocation d'un coursier du vent"] = {
65478,
},
["Retour à la base !"] = {
65481,
167193,
169295,
},
["Drop From Phase"] = {
65484,
},
["Mount Caravan Kodo Cue (Part 01)"] = {
65485,
},
["Summon Kodo Part 1"] = {
65486,
},
["En selle"] = {
65487,
65671,
66777,
66786,
69330,
73896,
74166,
78633,
96561,
116548,
116669,
118666,
161197,
164013,
212966,
291979,
291980,
291984,
291990,
297193,
316321,
325294,
325861,
340018,
356307,
429598,
443898,
443899,
},
["Lancement d'explosif"] = {
65489,
117631,
},
["Armé et dangereux"] = {
65491,
},
["Hue"] = {
65493,
96609,
96745,
},
["Appel d'un kodo de bât"] = {
65494,
},
["Summon Angry Razormane Raider"] = {
65496,
},
["Quest Invisibility Detection 3"] = {
65497,
},
["See Invis Quest Aura"] = {
65498,
},
["Quest Invisibility 3"] = {
65499,
},
["Invocation d'un camarde de jeu aileron-d'hiver"] = {
65500,
},
["Invocation d'un camarade de jeu à Tombeneige"] = {
65501,
},
["Playmates Credit"] = {
65502,
65503,
},
["Constellation Phase Trigger"] = {
65508,
},
["Constellation Phase Effect"] = {
65509,
},
["Gossip NPC Appearance - Brewfest"] = {
65511,
},
["Ping Oracle Orphan"] = {
65512,
},
["Ping Wolvar Orphan"] = {
65513,
},
["Purifier la Larme d'Elune"] = {
65514,
},
["Krolg's Hut: Area Applied Force Reaction"] = {
65515,
},
["Invocation d'une chasseresse sentinelle"] = {
65517,
},
["Cosmetic - Moonfire Visual (Impact Only - Large)"] = {
65518,
},
["A Trip to the Moonwell: Cleanse Elune's Tear 02"] = {
65519,
},
["Gossip NPC Appearance - Winter Veil"] = {
65522,
},
["Gossip NPC Appearance - Default"] = {
65523,
},
["Gossip NPC Appearance - Lunar Festival"] = {
65524,
},
["Gossip NPC Appearance - Hallow's End"] = {
65525,
},
["Gossip NPC Appearance - Midsummer"] = {
65526,
},
["Gossip NPC Appearance - Spirit of Competition"] = {
65527,
},
["Gossip NPC Appearance - Pirates' Day"] = {
65528,
},
["Gossip NPC Appearance - Day of the Dead (DotD)"] = {
65529,
},
["Sentinel Kill Credit"] = {
65530,
},
["Alexstrasza Credit"] = {
65531,
65532,
},
["Simulacre de mort"] = {
65535,
},
["Thrower Kill Credit"] = {
65537,
},
["Invocation d'un lanceur"] = {
65538,
},
["Ping Thrower"] = {
65539,
},
["Ban'ethil Barrow Den: See Quest Invis 1"] = {
65548,
},
["Ban'ethil Barrow Den: See Quest Invis 2"] = {
65549,
},
["Blastranaar Impact"] = {
65551,
},
["CSA Dummy Effect Self 2"] = {
65552,
},
["CSA Dummy Effect Self 3"] = {
65553,
},
["CSA Dummy Effect Self 4"] = {
65554,
},
["CSA Dummy Effect Self 5"] = {
65555,
},
["Dismount Caravan Kodo Cue (Part 01)"] = {
65557,
},
["Guiding Mist Visual"] = {
65558,
},
["Summon Guiding Mist"] = {
65560,
},
["AICast Summon Guiding Mist"] = {
65562,
},
["CSA Dummy Effect Self 6"] = {
65563,
},
["Great One Credit"] = {
65564,
},
["Hemet Credit"] = {
65565,
},
["Summon Blastraaar Bunny"] = {
65568,
},
["Tendril from Below: Constrict Cover vs. NPC"] = {
65569,
},
["Offrande de cristaux"] = {
65571,
},
["Gossip NPC - Sanctuary Check"] = {
65572,
},
["Surpris"] = {
65575,
336649,
},
["Plombé !"] = {
65576,
67531,
},
["Pan dans l'œil !"] = {
65578,
},
["Faire atterrir Thessera"] = {
65579,
},
["Filet de Grol'dom"] = {
65580,
},
["Pris au piège dans le filet"] = {
65581,
},
["Carabine à air comprimé en main"] = {
65582,
},
["Remove Phase"] = {
65583,
},
["Croissance de la Nature"] = {
65584,
},
["[DND] Pellet Point Visual"] = {
65592,
},
["[DND] Pellet Points Visual Max"] = {
65593,
},
["Annulation de la Poigne de pierre"] = {
65594,
},
["Invocation d'un tranchecrin ligoté"] = {
65595,
},
["Corde de tranchecrin ligoté"] = {
65596,
},
["Bombe de lumière"] = {
65598,
},
["Obtenir un Tranchecrin ligoté"] = {
65599,
},
["Frappe-moi"] = {
65600,
100446,
},
["Traîner un Tranchecrin"] = {
65601,
},
["Vengeance d'Elune"] = {
65602,
241238,
},
["Livrer le Tranchecrin ligoté"] = {
65603,
},
["Invocation d'un allié de la Nature"] = {
65604,
},
["Graine explosive"] = {
65605,
65624,
396362,
},
["Soins de lumière lunaire"] = {
65606,
},
["Lunettes Synthébière"] = {
65607,
},
["Razormane Dragging Aura"] = {
65608,
},
["w"] = {
65609,
},
["Razormane Dragging Trigger"] = {
65610,
},
["Lancer la poupée de chiffon"] = {
65611,
65613,
65614,
},
["Cœur corrompu"] = {
65615,
300435,
425461,
},
["Tenir la poupée de chiffon"] = {
65616,
},
["Tenir la poupée de chiffon - Etat"] = {
65617,
},
["Interrogez-moi"] = {
65618,
},
["Donne-moi un coup de pied"] = {
65619,
},
["Donne-moi un coup de poing"] = {
65620,
},
["Chatouille-moi"] = {
65621,
},
["Bâtonnet de Dartol"] = {
65622,
65752,
},
["Inclinez-vous devant moi"] = {
65623,
},
["Gentil"] = {
65628,
},
["Méchant"] = {
65629,
131899,
},
["Visuel d'état de Météores"] = {
65630,
},
["Temps ensoleillé"] = {
65631,
},
["Eclipse Visual"] = {
65632,
},
["Arcane Cast Visual"] = {
65633,
},
["Charm Break Hardcoded"] = {
65634,
},
["Grand elekk rouge"] = {
65637,
},
["Sabre-de-lune rapide"] = {
65638,
},
["Faucon-pérégrin rouge rapide"] = {
65639,
},
["Palefroi gris rapide"] = {
65640,
},
["Grand kodo doré"] = {
65641,
},
["Turbotrotteur"] = {
65642,
},
["Bélier pourpre rapide"] = {
65643,
},
["Raptor violet rapide"] = {
65644,
},
["Cheval de guerre squelette blanc"] = {
65645,
},
["Loup bordeaux rapide"] = {
65646,
},
["Boule puante du blagueur"] = {
65649,
},
["Tir d'arc de Sentinelle d'Astranaar"] = {
65650,
},
["Stink Bomb Trigger"] = {
65652,
},
["Stink Bomb Missile"] = {
65653,
},
["Summon Doomchucker"] = {
65655,
},
["Invocation de l'ombre des Kaldorei"] = {
65656,
65668,
65672,
65674,
65676,
},
["Forcecast Summon Shade of the Kaldorei"] = {
65657,
65678,
65679,
65680,
65681,
},
["Pas de pennon"] = {
65659,
},
["Summon Kodo Part 2"] = {
65662,
},
["Call a Pack Kodo 2"] = {
65663,
},
["Raptor peau-de-venin 1,25"] = {
65664,
},
["Raptor peau-de-venin 1,5"] = {
65665,
},
["Raptor peau-de-venin 1,75"] = {
65666,
},
["Mount Caravan Kodo Cue (Part 02)"] = {
65669,
},
["Carburant de combat bleu"] = {
65673,
},
["Ravitaillé"] = {
65675,
65677,
},
["Robo-baston"] = {
65682,
},
["Carburant de combat rouge"] = {
65683,
},
["Essence sombre"] = {
65684,
272277,
},
["[DND] Warbot Lightning"] = {
65685,
65718,
},
["Essence lumineuse"] = {
65686,
},
["[DND] Warbot - Periodic Aura -  Lightning - Red"] = {
65687,
},
["Flooz Interrupt"] = {
65688,
},
["[DND] Warbot - Periodic Aura - Lightning Blue"] = {
65689,
},
["Master Dummy Healed"] = {
65899,
},
["[DND] Warbot - Periodic Trigger - Blue"] = {
65690,
},
["[DND] Warbot - Periodic Aura - Blue"] = {
65691,
},
["Invocation de la Lame-Ardente"] = {
65692,
96513,
96786,
},
["[DND] Warbot - Trigger - Move To Battle-Bot"] = {
65693,
},
["[DND] Warbot Melee"] = {
65694,
},
["Dismount Caravan Kodo Cue (Part 02)"] = {
65695,
},
["Summon Chase Target"] = {
65696,
65701,
96783,
96784,
96938,
96939,
},
["The Skunkworks/Silverwind Refuge: See Invisibility - Alliance"] = {
65697,
},
["[DND] Warbot - Periodic Aura - Red"] = {
65698,
},
["[DND] Warbot - Periodic Trigger - Red"] = {
65699,
},
["Flooz Test"] = {
65700,
},
["Summon Chase Targets Cue"] = {
65702,
96782,
},
["[DND] Warbot Suicide"] = {
65703,
},
["Coup au visage"] = {
65704,
96792,
131090,
},
["Flooz Impact"] = {
65706,
},
["[DND] Warbot Damage Self"] = {
65707,
},
["Attack Cue"] = {
65708,
70865,
96785,
115559,
},
["Bolyun's Camp: Invisibility 01"] = {
65709,
},
["Bolyun's Camp: Invisibility 02"] = {
65710,
},
["Aura d'essence lumineuse"] = {
65712,
},
["Hit Raider in the Face"] = {
65713,
96806,
},
["Bolyun's Camp: See Invisibility 01"] = {
65714,
},
["Bolyun's Camp: See Invisibility 02"] = {
65715,
},
["In a Bind: See Invisibility Switch 1"] = {
65716,
},
["In a Bind: See Invisibility Switch 2"] = {
65717,
},
["Ténèbres surpuissantes"] = {
65724,
},
["[DND] Explosion"] = {
65725,
},
["Ashenvale Assassin Invis"] = {
65726,
},
["The Shrine of Aessina: Quest Phase Shift I"] = {
65727,
},
["Effet de portail : Péninsule des Flammes infernales, Alliance"] = {
65728,
},
["Effet de portail : Péninsule des Flammes infernales, Horde"] = {
65729,
},
["The Last Stand: Quest Complete"] = {
65731,
},
["The Shrine of Aessina: See Invisibility 01"] = {
65732,
},
["The Last Stand: Invisibility 01"] = {
65733,
},
["Cosmetic - Blacksmith Smoke (Chest)"] = {
65734,
},
["Furtivité de l'assassin"] = {
65736,
},
["Jinx's Goggles Dummy Aura"] = {
65738,
},
["Rayon de détection des Elfes de Laguigne"] = {
65739,
},
["Placer la bannière dent-rouge"] = {
65740,
},
["Wellspring Hovel: See Quest Invis 1"] = {
65742,
},
["Upper Deck - Poulet de monte"] = {
65744,
},
["Sentier de Cénarius"] = {
65745,
174063,
211370,
},
["Lumière surpuissante"] = {
65748,
},
["Invocation du guide de Tonga"] = {
65751,
},
["Yeux de Tonga"] = {
65753,
},
["[DND] Warbot Attack Aura"] = {
65755,
},
["True Power of the Rod: See Invisibility 3 - Alliance"] = {
65756,
},
["True Power of the Rod: Character Force Cast From Gossip"] = {
65757,
},
["True Power of the Rod: Quest Invisibility 3"] = {
65758,
},
["Begin You're the Bomb!"] = {
65759,
},
["Invocation d'un déchiqueteur reconverti"] = {
65760,
},
["Griffes extra acérées"] = {
65762,
},
["Invocation de l'esprit de Tonga"] = {
65763,
},
["Force Master Ride Shredder"] = {
65764,
},
["Vague de Lumière"] = {
65766,
109186,
114255,
128654,
176640,
176666,
1247200,
},
["Vague lumineuse"] = {
65767,
1251616,
1251621,
},
["Vague ténébreuse"] = {
65769,
254194,
254200,
254202,
254204,
270340,
270341,
361633,
1295603,
1295606,
},
["Summon Ashenvale Guardian 00"] = {
65770,
},
["Thunderhead Summit Quest Start"] = {
65771,
},
["Thunderhead Summit Quest Credit"] = {
65773,
},
["Scarabée d'essaim"] = {
65774,
},
["Mandibules trempées d'acide"] = {
65775,
},
["Chewing-gum rose"] = {
65780,
},
["Effet du chewing-gum rose"] = {
65781,
},
["Création de chewing-gum rose"] = {
65782,
},
["Piñata ogre"] = {
65783,
},
["On Route"] = {
65784,
},
["Generic Eject All Passengers"] = {
65785,
},
["Paquet de bonbons"] = {
65788,
},
["Boule de lumière (passif)"] = {
65794,
},
["Lumière libérée"] = {
65795,
68997,
68999,
177264,
264652,
264654,
334447,
},
["Boule sombre (passif)"] = {
65796,
},
["Etourdir de déchiqueteru"] = {
65803,
},
["Planter la bannière de la Horde"] = {
65804,
248105,
},
["Summon Ashenvale Archers 00"] = {
65805,
},
["Tir d'arc d'archer d'Orneval"] = {
65806,
},
["Ténèbre libérée"] = {
65808,
},
["Effet de l'essence lumineuse 2"] = {
65811,
},
["Starfall Effect"] = {
65822,
},
["Summon Ashenvale Archers 01"] = {
65823,
},
["Summon Ashenvale Archers 02"] = {
65824,
},
["Clic neutre bannière de l'aéroport"] = {
65825,
},
["Clic neutre Bannière des quais"] = {
65826,
},
["Effet essence sombre 2"] = {
65827,
},
["Montée de vitesse"] = {
65828,
},
["Summon Ashenvale Guardian 01"] = {
65829,
},
["Summon Ashenvale Archers 03"] = {
65830,
},
["Etat de la bombe : excellent"] = {
65831,
65898,
},
["Etat de la bombe : 80%"] = {
65832,
},
["Etat de la bombe : 60%"] = {
65833,
},
["Etat de la bombe : 40%"] = {
65834,
},
["Etat de la bombe : critique"] = {
65835,
},
["Repurposed Shredder Exit Spell"] = {
65836,
},
["Fouet de la vigne"] = {
65837,
231454,
362934,
},
["Master Dummy 80%"] = {
65838,
},
["Master Dummy 60%"] = {
65839,
},
["Master Dummy 40%"] = {
65840,
},
["Master Dummy 20%"] = {
65841,
},
["Spores dégoûtantes"] = {
65842,
},
["Summon Ashenvale Archers 04"] = {
65844,
},
["Summon Ashenvale Archers 05"] = {
65845,
},
["Summon Ashenvale Guardian 02"] = {
65846,
},
["Summon Ashenvale Guardian 03"] = {
65847,
},
["Summon Ashenvale Guardian 04"] = {
65848,
},
["Planter la culture fongique"] = {
65849,
},
["Summon Ashenvale Archers 06"] = {
65850,
},
["Summon Ashenvale Archers 07"] = {
65851,
},
["Summon Ashenvale Guardian 05"] = {
65852,
},
["Summon Ashenvale Guardian 06"] = {
65853,
},
["Essaim d'insectes"] = {
65855,
83017,
114506,
114515,
118073,
125010,
},
["Bouclier des lumières"] = {
65858,
},
["Gel prolongé"] = {
65872,
65882,
66185,
66193,
68786,
70326,
86081,
86082,
207200,
341932,
341933,
372736,
372739,
461089,
},
["Knockback Self"] = {
65873,
105528,
117525,
},
["Bouclier des ténèbres"] = {
65874,
117697,
219646,
1302825,
},
["Pacte de la jumelle"] = {
65875,
65876,
},
["Puissance des jumelles"] = {
65879,
65916,
},
["Piège de givre"] = {
65880,
72215,
72216,
80018,
128951,
165769,
245459,
},
["Soigner la bombe"] = {
65886,
69361,
69554,
88394,
88395,
},
["Réparation de la bombe"] = {
65887,
},
["Summon Ashenvale Archers 08"] = {
65888,
},
["Summon Ashenvale Archers 09"] = {
65889,
},
["Summon Ashenvale Archers 10"] = {
65890,
},
["Summon Ashenvale Archers 11"] = {
65891,
},
["Summon Ashenvale Archers 12"] = {
65892,
},
["Summon Ashenvale Archers 13"] = {
65893,
},
["Summon Ashenvale Guardian 07"] = {
65894,
},
["Summon Ashenvale Guardian 08"] = {
65895,
},
["Summon Ashenvale Guardian 09"] = {
65896,
},
["Summon Ashenvale Guardian 10"] = {
65897,
},
["Summon Ashenvale Guardian 11"] = {
65900,
},
["Summon Ashenvale Guardian 12"] = {
65901,
},
["Summon Ashenvale Guardian 13"] = {
65902,
},
["Summon Ashenvale Guardian 14"] = {
65903,
},
["Summon Ashenvale Archers 14"] = {
65904,
},
["Summon Ashenvale Archers 15"] = {
65905,
},
["Summon Ashenvale Archers 16"] = {
65906,
},
["Summon Ashenvale Guardian 15"] = {
65907,
},
["Summon Ashenvale Guardian 16"] = {
65908,
},
["Summon Ashenvale Guardian 17"] = {
65909,
},
["Summon Ashenvale Guardian 18"] = {
65910,
},
["Activer les techniques du véhicule"] = {
65911,
},
["Lumière lunaire"] = {
65912,
66164,
102479,
260478,
299283,
343028,
},
["Désactiver le déchiqueteur"] = {
65914,
281974,
},
["Remove Player Aura"] = {
65915,
},
["Poulet magique"] = {
65917,
66122,
66123,
66124,
},
["Pointes pourchassantes"] = {
65920,
65921,
65922,
65923,
66169,
66170,
66181,
67470,
},
["Assaut continuel"] = {
65925,
278662,
278670,
},
["Charge étourdissante"] = {
65929,
96273,
},
["Face Nearest Player 2"] = {
65933,
},
["Creature - Emote - Belch"] = {
65937,
},
["Zoom 15"] = {
65942,
},
["Trait d’ombre"] = {
65943,
125212,
133655,
150243,
151389,
368823,
368824,
468597,
470213,
472722,
1270464,
1277182,
},
["Zoom 30"] = {
65944,
},
["Zoom 5"] = {
65945,
},
["Rapidité val'kyr"] = {
65949,
},
["Toucher de lumière"] = {
65950,
385349,
385352,
385354,
},
["Summon Gilnean Bloodhound"] = {
65953,
},
["Expérience"] = {
65964,
180419,
215093,
225517,
255249,
347495,
347496,
347497,
347498,
347499,
357445,
357447,
357448,
362986,
372463,
372464,
372466,
372924,
373417,
373418,
373419,
373420,
386816,
1270182,
},
["Dérobade + Peur"] = {
65965,
},
["Bamm Megabomb: Shooting - Cosmetic"] = {
65977,
},
["Arme Langue de feu"] = {
65979,
78150,
78273,
160098,
160099,
420257,
420281,
1265363,
},
["Submerger d'Anub'arak"] = {
65981,
},
["Attraction des marées"] = {
65984,
82703,
286991,
},
["Permanent Feign Death (Root Silence Pacify)"] = {
65985,
},
["Arme du Maelström"] = {
65986,
65988,
78152,
78153,
159513,
187880,
187881,
187890,
295547,
295548,
344179,
412692,
420263,
420266,
467442,
1219440,
},
["Destruction du samophlange"] = {
65996,
},
["VOLUNTARY Exit Spell"] = {
65999,
},
["People-Ported"] = {
66002,
},
["Jugement d’autorité"] = {
66005,
71551,
},
["Main de protection"] = {
66009,
87772,
150630,
151703,
},
["Entaille givrante"] = {
66012,
},
["Froid pénétrant"] = {
66013,
278541,
295348,
295415,
372452,
372648,
373930,
},
["Absorption de la corruption"] = {
66015,
},
["Explode Shredder Mine"] = {
66016,
},
["Mort explosive"] = {
66022,
150218,
},
["Déchiqueteur de filet"] = {
66024,
},
["Exploding Death Aura"] = {
66025,
},
["Brûler le filet"] = {
66026,
},
["Forcecast Vengeance of Elune"] = {
66027,
},
["Grognie"] = {
66030,
67370,
},
["Knockback Self 5"] = {
66033,
},
["Déverrouillage de la porte du refuge des saisons de Ban'ethil"] = {
66039,
},
["Forcecast Summon Gilnean Bloodhound"] = {
66040,
},
["Vortex lumineux"] = {
66046,
66048,
},
["Cosmetic - Fire Breath"] = {
66049,
},
["Houblon nain frais"] = {
66050,
},
["Houblon gobelin frais"] = {
66051,
},
["Houblon frais de la fête des Brasseurs"] = {
66052,
},
["Vortex sombre"] = {
66058,
66059,
341363,
341461,
341523,
341524,
},
["Creature Special 2 Dummy Cooldown"] = {
66061,
},
["Pointe jumelle"] = {
66069,
66075,
},
["Emprise de la nature"] = {
66071,
170856,
247563,
},
["Val'kyr Twins Hittin' Ya"] = {
66072,
66073,
},
["Portal Effect: Hellfire Peninsula - Fail - Too Low Level"] = {
66074,
},
["Bullet Summon Trigger"] = {
66077,
},
["Light Bullet Summon Effect"] = {
66078,
},
["Huntress Guardian Aura"] = {
66080,
},
["Huntress Guardian Effect"] = {
66082,
},
["Flèches de foudre"] = {
66083,
66084,
66085,
66095,
},
["Hippogriffe du Concordat argenté"] = {
66087,
},
["Faucon-dragon saccage-soleil"] = {
66088,
},
["Palefroi quel'dorei"] = {
66090,
},
["Faucon-pérégrin saccage-soleil"] = {
66091,
},
["Wyrmelin chatoyant"] = {
66096,
66101,
66102,
},
["Rocket Scouting: Summon Short Range Goblin Probe"] = {
66106,
},
["Dark Bullet Summon Effect"] = {
66107,
},
["Riding Short Range Goblin Probe"] = {
66108,
},
["Rocket Scouting: Rocket Blast"] = {
66110,
},
["Cosmetic - Sleep Zzz"] = {
66111,
84186,
110165,
145953,
171172,
172852,
178450,
246849,
246865,
257448,
266099,
302892,
308936,
323771,
327881,
330271,
425026,
425028,
425359,
},
["Main de liberté"] = {
66115,
},
["Tenir la clé"] = {
66119,
},
["Create Warsong Mark of Honor (Tie)"] = {
66126,
},
["Up, Up & Away!: Kill Credit + Explosion"] = {
66127,
},
["Frénésie de l'araignée"] = {
66128,
66129,
},
["Forcecast Summon Sentinel Huntress"] = {
66130,
},
["Empathie des jumelles"] = {
66132,
66133,
},
["Goblin Escape Pods: Summons Controller"] = {
66136,
},
["Goblin Escape Pods: Summon Live Goblin Survivor"] = {
66137,
},
["Goblin Escape Pods: Summon Dead Goblin Survivor"] = {
66138,
},
["Creature - Ogre - Wear Pirate Hat (DGK)"] = {
66139,
},
["Light Bullet Summon Trigger"] = {
66140,
},
["Dark Bullet Summon Trigger"] = {
66141,
},
["Bomb-Throwing Monkey: Cosmetic Throw Bomb"] = {
66142,
},
["Do it Yourself: Cat's Mark - Sudsy"] = {
66146,
},
["Bullet Controller Periodic"] = {
66149,
},
["Bullet Controller Summon Periodicc Effect Light"] = {
66150,
},
["Bullet Controller Summon Effect Dark"] = {
66151,
},
["Bullet Controller Summon Periodic Trigger Light"] = {
66152,
},
["Bullet Controller Summon Periodic Trigger Dark"] = {
66153,
},
["Create Ship Schematics"] = {
66155,
},
["Honorable défenseur"] = {
66157,
68652,
},
["Vengeance of Elune Water Visual"] = {
66163,
},
["Poser une mine-ventouse"] = {
66165,
},
["Cancel Vengeance of Elune"] = {
66166,
},
["Marionnette macabre"] = {
66175,
},
["Briser les menottes"] = {
66176,
},
["Rune constante"] = {
66187,
},
["Frappe de mort (main gauche)"] = {
66188,
283547,
},
["Pre Strike"] = {
66189,
},
["Activation Trigger"] = {
66194,
},
["Frappe de givre (main gauche)"] = {
66196,
283530,
},
["Flamme de la Légion"] = {
66197,
66199,
66200,
66201,
66877,
184289,
184290,
457430,
457431,
},
["Anéantissement (main gauche)"] = {
66198,
283522,
1264083,
},
["Souffler dans le Cor de signal pirate"] = {
66204,
},
["Immunity Trigger"] = {
66205,
},
["Niveau"] = {
66208,
},
["Toucher de Jaraxxus"] = {
66209,
},
["Malédiction du Néant"] = {
66210,
66211,
},
["Insigne loup-de-givre"] = {
66213,
66214,
},
["Summon Tree Fire"] = {
66219,
66225,
},
["Jinx Timer"] = {
66220,
},
["Réinitialisation de Porte-malheur"] = {
66221,
},
["Mutinerie achevée"] = {
66226,
},
["See Fire Pillar Portal"] = {
66234,
},
["Incinérer la chair"] = {
66237,
66243,
},
["Téléportation : tournoi d'Argent"] = {
66238,
},
["Bannière de croisé d'argent"] = {
66241,
},
["Inferno brûlant"] = {
66242,
},
["Fragments de rocher"] = {
66247,
},
["Coup de rocher"] = {
66249,
145519,
},
["Passer la dinde"] = {
66250,
},
["Éruption infernale"] = {
66252,
66253,
66255,
66258,
100749,
207881,
207883,
207887,
211457,
248253,
410020,
411647,
},
["Invocation d'un cyclone de feu"] = {
66254,
},
["Canalisation de l'Œil"] = {
66256,
},
["Tir d'arc"] = {
66257,
},
["Passer la farce"] = {
66259,
},
["Passer la tarte"] = {
66260,
},
["Passer les canneberges"] = {
66261,
},
["Passer les patates douces"] = {
66262,
},
["Portail de Néant"] = {
66263,
66264,
66269,
104625,
104648,
150795,
150796,
150797,
155062,
186951,
224363,
233246,
233247,
267217,
267218,
303980,
303981,
303982,
303986,
303987,
418544,
1245168,
1251809,
1251814,
1256205,
},
["Bombes d'hydroglycérine"] = {
66265,
},
["Gain de vitesse automatique"] = {
66267,
},
["Placer la bombe d'hydroglycérine"] = {
66268,
},
["Tunnel Bore Passive"] = {
66276,
83726,
},
["Plafer le piève à raptor"] = {
66280,
},
["Pic de douleur tournoyant"] = {
66281,
66283,
66285,
66316,
68727,
},
["Grinfement du piève à raptor"] = {
66282,
},
["Wemplir le piège à waptor"] = {
66286,
},
["Mistress of Pain Ride Vehicle"] = {
66287,
},
["Gavé de patates douces"] = {
66292,
},
["Gavé de farce"] = {
66293,
},
["Gavé de tarte"] = {
66294,
},
["Gavé de canneberges"] = {
66295,
},
["Voile d'ombre"] = {
66296,
66305,
},
["Coup de klaxon"] = {
66298,
},
["Radio"] = {
66299,
},
["Rolling with my Homies: Hot Rod - Knockback"] = {
66301,
},
["Costume de pèlerin"] = {
66303,
},
["Chapeau de pèlerin"] = {
66304,
},
["Frappeur de la gadgetoceinture gobeline"] = {
66306,
},
["Réveillé récemment"] = {
66311,
},
["Light Ball Passive"] = {
66312,
},
["Dark Ball Passive"] = {
66314,
},
["[DND] Spawn Grow"] = {
66321,
102754,
},
["Fourth and Goal: Summon Deathwing"] = {
66322,
},
["Terrier nérubien"] = {
66324,
},
["Lord Jaraxxus Hittin' Ya Effect"] = {
66326,
},
["Lord Jaraxxus Hittin' Ya"] = {
66327,
},
["Send Local Event 21959 to Stonetalon Spider"] = {
66329,
},
["Piétinement ahurissant"] = {
66330,
},
["Fouisseur nérubien"] = {
66332,
66333,
},
["Baiser de la Maîtresse"] = {
66334,
66335,
66336,
66359,
66425,
},
["Œil de Zul régalien"] = {
66338,
},
["Invocation d'un scarabée"] = {
66339,
66340,
},
["Saut vers la main"] = {
66342,
},
["Spectator - Force Chant"] = {
66345,
66348,
66349,
66350,
66352,
66353,
66354,
66355,
66356,
66357,
},
["Pennon de Lune-d’Argent"] = {
66360,
},
["Pennon de la Croisade d'argent"] = {
66361,
},
["Pennon de l'Exodar"] = {
66362,
},
["Pennon de Forgefer"] = {
66363,
},
["Pennon de la Lame d'ébène"] = {
66364,
},
["Pennon de Fossoyeuse"] = {
66365,
},
["Pennon de Gnomeregan"] = {
66366,
},
["Pennon de Hurlevent"] = {
66367,
},
["Pennon de Darnassus"] = {
66368,
},
["Pennon d'Orgrimmar"] = {
66369,
},
["Pennon des Pitons-du-Tonnerre"] = {
66370,
},
["Pennon de Sen'jin"] = {
66371,
},
["[DND] Pass The Cranberries Achievement"] = {
66372,
},
["[DND] Pass The Turkey Achievement"] = {
66373,
},
["[DND] Pass The Pie Achievement"] = {
66374,
},
["[DND] Pass The Stuffing Achievement"] = {
66375,
},
["[DND] Pass The Sweet Potatoes Achievement"] = {
66376,
},
["Entaille shivane"] = {
66378,
},
["[DND] Argent Raid - Spectator - Force Response - Salute"] = {
66382,
66383,
},
["[DND] Argent Raid - Spectator - Force Response - Cheer"] = {
66384,
66385,
},
["[DND] Argent Raid - Spectator - Force Response - Rude"] = {
66386,
66387,
},
["Lire les derniers sacrements"] = {
66390,
},
["Spectator - FX - Trigger - Fireworks - Orc"] = {
66391,
},
["Voiture de sport"] = {
66392,
},
["Rolling with my Homies: Summon Hot Rod"] = {
66393,
},
["Argent Raid - Fireworks - Red"] = {
66400,
},
["Spectator - FX - Trigger - Fireworks - Human"] = {
66401,
},
["Argent Raid - Fireworks - Blue"] = {
66402,
},
["Rolling with my Homies: Invisibility 01 - \"Ace\""] = {
66403,
},
["Rolling with my Homies: Invisibility 02 - \"Gobber\""] = {
66404,
},
["Rolling with my Homies: Invisibility 03 - \"Izzy\""] = {
66405,
},
["Frigboldé !"] = {
66406,
},
["Raclée"] = {
66408,
},
["Argent Raid - Spectator - Master - FX - Fireworks"] = {
66409,
},
["Argent Raid - Spectator - Master - FX - Cheer"] = {
66410,
},
["Summon Tualiq Proxy"] = {
66411,
},
["Invocation d'un esprit tualiq"] = {
66412,
},
["Invocation d'un griffon du tournoi d'Argent"] = {
66413,
},
["Attack Me Periodic Aura"] = {
66416,
96781,
115599,
154970,
156403,
},
["Argent Raid - Spectator - Master - FX - Salute"] = {
66417,
},
["Argent Raid - Spectator - Master - FX - Rude"] = {
66420,
},
["Attack Me Cue"] = {
66421,
96780,
115598,
154969,
156402,
},
["Argent Raid - Spectator - Master - FX - Chant"] = {
66423,
66457,
66677,
},
["Just Got Mounted"] = {
66424,
96809,
115633,
},
["L'agresseur vient de partir"] = {
66426,
96779,
115634,
},
["Œil de Zul stable"] = {
66428,
},
["Œil de Zul leste"] = {
66429,
},
["Œil de Zul dentelé"] = {
66431,
},
["Pierre d'effroi intemporelle"] = {
66432,
},
["Œil de Zul énergique"] = {
66434,
},
["Œil de Zul brumeux"] = {
66435,
},
["Œil de Zul foudroyant"] = {
66439,
},
["Œil de Zul radieux"] = {
66441,
},
["Œil de Zul énergisé"] = {
66442,
},
["Œil de Zul brisé"] = {
66443,
},
["Œil de Zul trouble"] = {
66445,
},
["Rubis cardinal brillant"] = {
66446,
},
["Rubis cardinal soutenu"] = {
66447,
},
["Rubis cardinal délicat"] = {
66448,
},
["Rubis cardinal précis"] = {
66450,
},
["Ambre du roi subtil"] = {
66452,
},
["Rubis cardinal miroitant"] = {
66453,
},
["Argent Raid - Spectator - Master - FX - Confetti"] = {
66460,
},
["Argent Raid - Spectator - Master - FX - Random All"] = {
66461,
},
["Player On Tournament Flying Mount"] = {
66475,
},
["Festin des Bienfaits"] = {
66476,
66486,
},
["Invocation d'un maraudeur forge-foudre"] = {
66491,
},
["Taupe mécanique forge-foudre"] = {
66492,
},
["Séquence gangrenée"] = {
66493,
66494,
66519,
84390,
84391,
84392,
181188,
181190,
181193,
186554,
190086,
},
["Inferno gangrené"] = {
66495,
66496,
},
["Zircon majestueux solide"] = {
66497,
},
["Zircon majestueux étincelant"] = {
66498,
},
["Zircon majestueux orageux"] = {
66499,
},
["Zircon majestueux rigide"] = {
66501,
},
["Ambre du roi lisse"] = {
66502,
},
["Ambre du roi mystique"] = {
66505,
},
["Ambre du roi rapide"] = {
66506,
},
["Kraken Spawn Count"] = {
66507,
},
["Reset Cleanup"] = {
66508,
},
["Invocation d'un jormungar des profondeurs"] = {
66510,
},
["Battre le tambour"] = {
66512,
290123,
},
["Fel Inferno Trigger"] = {
66517,
},
["Canon de véhicule aérien"] = {
66518,
66529,
66655,
},
["Tigre de jade"] = {
66520,
},
["Voir monticules de neige de l'Alliance"] = {
66522,
},
["Voir monticules de neige de la Horde"] = {
66523,
},
["Ouvrir la Cage noire"] = {
66531,
},
["Horion gangrené"] = {
66533,
187459,
220187,
222265,
238645,
242730,
},
["Roquette incendiaire"] = {
66541,
66542,
246445,
246446,
273727,
273728,
},
["Invocation d'un souvenir"] = {
66543,
66545,
66691,
66692,
66694,
66695,
66696,
66697,
66698,
66699,
66700,
66701,
66702,
66703,
66704,
66705,
66706,
66707,
66708,
66709,
66710,
66711,
66712,
66713,
66714,
66715,
},
["Yellow Aura"] = {
66544,
},
["Confession"] = {
66547,
66680,
126123,
197708,
233652,
233679,
234364,
},
["Cauchemar éveillé"] = {
66552,
96757,
183404,
200243,
210068,
221057,
313274,
1253461,
1253462,
1253488,
1253491,
1254168,
},
["Pierre d'effroi souveraine"] = {
66554,
},
["Pierre d'effroi purifiée"] = {
66556,
},
["Pierre d'effroi changeante"] = {
66557,
},
["Pierre d'effroi de défenseur"] = {
66560,
},
["Pierre d'effroi de gardien"] = {
66561,
},
["Pierre d'effroi mystérieuse"] = {
66562,
},
["Amétrine intaillée"] = {
66567,
},
["Amétrine mortelle"] = {
66568,
},
["Amétrine toute-puissante"] = {
66569,
},
["Pierre d'effroi voilée"] = {
66570,
},
["Amétrine obstinée"] = {
66571,
},
["Pierre d'effroi gravée"] = {
66572,
},
["Pierre d'effroi luisante"] = {
66573,
},
["Amétrine téméraire"] = {
66574,
},
["Pierre d'effroi fiable"] = {
66576,
},
["Amétrine de champion"] = {
66579,
},
["Amétrine infrangible"] = {
66581,
},
["Amétrine resplendissante"] = {
66582,
},
["Amétrine féroce"] = {
66583,
},
["Amétrine adroite"] = {
66584,
},
["Amétrine transparente"] = {
66585,
},
["Amétrine résolue"] = {
66586,
},
["Lance enflammée"] = {
66588,
75314,
99695,
116942,
225912,
277939,
},
["Create Item - Synthebrew Goggles"] = {
66592,
},
["Rolling with my Homies: Summon Ace"] = {
66597,
},
["Kraken Death Tooth Explosion"] = {
66598,
},
["Rolling with my Homies: Summon Gobber"] = {
66599,
},
["Rolling with my Homies: Summon Izzy"] = {
66600,
},
["Blue Aura"] = {
66601,
103053,
},
["Red Aura"] = {
66602,
},
["Gossip NPC Appearance - All, Argent Raid Spectator, Crusader"] = {
66603,
},
["Boucanier de Baille-Fonds"] = {
66606,
70016,
70065,
},
["Argent Raid - Spectator - NPC Pennant"] = {
66608,
},
["Rolling with my Homies: Hot Rod - Exit Spell"] = {
66611,
},
["Ombres du passé"] = {
66619,
},
["Vieilles blessures"] = {
66620,
},
["Invocation du mandebrume"] = {
66621,
},
["Aura de nuage"] = {
66625,
},
["Alliance Gunship Portal Click"] = {
66629,
},
["Portail de la canonnière de l'Alliance"] = {
66630,
66634,
},
["Colère croissante"] = {
66636,
136323,
136324,
},
["Portail de la canonnière de la Horde"] = {
66637,
66640,
},
["Horde Gunship Portal Click"] = {
66638,
},
["Frapper à la porte"] = {
66639,
109559,
},
["Cor de guerre kvaldir"] = {
66642,
},
["Rolling with my Homies: Resummon Ace"] = {
66644,
},
["Rolling with my Homies: Resummon Gobber"] = {
66645,
},
["Rolling with my Homies: Resummon Izzy"] = {
66646,
},
["Argent Dungeon - Summon Champion - 01"] = {
66654,
},
["Transmutation : amétrine"] = {
66658,
66891,
},
["Transmutation : rubis cardinal"] = {
66659,
66887,
},
["Transmutation : ambre du roi"] = {
66660,
66892,
},
["Montrer la bannière capturée"] = {
66661,
},
["Transmutation : pierre d'effroi"] = {
66662,
66890,
},
["Transmutation : zircon majestueux"] = {
66663,
66888,
},
["Transmutation : Œil de Zul"] = {
66664,
66784,
},
["Souffle brûlant"] = {
66665,
66670,
166040,
166041,
233163,
294914,
294915,
316781,
382566,
392091,
392390,
},
["Enorme bombe d'hydroglycérine"] = {
66669,
},
["Argent Dungeon - Summon Champion - 02"] = {
66671,
},
["Enorme explosion d'hydroglycérine"] = {
66672,
},
["Argent Dungeon - Summon Champion - 03"] = {
66673,
},
["Placer une énorme bombe d'hydroglycérine"] = {
66674,
},
["Memory Spawn Effect"] = {
66675,
},
["Braise enflammée"] = {
66681,
66682,
66684,
66690,
},
["Impact massif"] = {
66683,
88253,
88287,
182359,
235581,
271832,
435328,
435341,
435342,
437824,
437841,
445123,
445290,
445291,
445292,
},
["Quarry Banner Neutral Click"] = {
66686,
},
["Oil Rig Banner Neutral Click"] = {
66687,
},
["Souffle arctique"] = {
66688,
66689,
72847,
72848,
},
["Argent Raid - HERALD - Announce Player"] = {
66716,
},
["Kraken Spear Quest Credit"] = {
66717,
},
["Argent Raid - HERALD - Pulse"] = {
66718,
},
["Bénédiction de paix"] = {
66719,
},
["Fureur ardente"] = {
66721,
66895,
147703,
195813,
390404,
417561,
417633,
455111,
455116,
455119,
455121,
455124,
},
["Trading Up: Summon Spiny Raptor Egg - Master"] = {
66723,
},
["Chipie au volant"] = {
66724,
},
["Poings météoriques"] = {
66725,
66765,
66808,
66809,
},
["Trading Up: Summon Spiny Raptor Egg"] = {
66726,
},
["Cluster Cluck: Wild Clucker Loot FX"] = {
66727,
},
["Circle the Wagons, Er... Boats: Fire Cannon - Effect"] = {
66728,
},
["Brûlure du givre"] = {
66731,
431103,
},
["Saut en arrière"] = {
66733,
},
["Invocation d'un kvaldir en colère"] = {
66737,
},
["Invocation d'un requin mako de la mer Boréale"] = {
66738,
},
["Invocation d'un requin renard de la mer Boréale"] = {
66739,
},
["Invocation d'un requin bleu de la mer Boréale"] = {
66740,
},
["Mettre l'appât dans l'eau"] = {
66741,
},
["Prendre l'appât"] = {
66742,
},
["Explosion de givre"] = {
66743,
69168,
69169,
161816,
224692,
381588,
1313450,
},
["Forcer PJ à détruire les totems"] = {
66744,
},
["Summon Frost Burst Bunny"] = {
66746,
},
["Totem du Cercle terrestre"] = {
66747,
},
["Frostburn Aura"] = {
66748,
},
["Sol glacé"] = {
66757,
349050,
349053,
349139,
349150,
1236214,
},
["Chancellement hébété"] = {
66758,
},
["Rage écumeuse"] = {
66759,
86872,
182666,
228174,
278143,
},
["Bouclier du Chevalier noir"] = {
66763,
},
["Eye of Frost Beam Dummy 01"] = {
66764,
},
["Magie déchaînée"] = {
66769,
93556,
204204,
},
["Coup de tête féroce"] = {
66770,
},
["Caméra secouée par séisme"] = {
66772,
73238,
248719,
},
["Make Player Summon Shredder"] = {
66775,
},
["Reprogrammation"] = {
66778,
},
["The New You: Create Macaroons"] = {
66779,
},
["The New You: Create Shiny Bling"] = {
66780,
},
["The New You: Create Hip New Outfit"] = {
66781,
},
["The New You: Create Cool Shades"] = {
66782,
},
["Black Knight's Grave Credit"] = {
66785,
},
["Piloter un déchiqueteur"] = {
66787,
1214854,
},
["Crachat de feu"] = {
66796,
70356,
90076,
90077,
155319,
155322,
413692,
413693,
1216848,
1249236,
1249237,
1249238,
1256811,
1264136,
1266739,
1266745,
1294633,
},
["Poussée de la mort"] = {
66797,
},
["Sursis de la mort"] = {
66798,
67731,
67745,
},
["[DND] Argent Dungeon - Attack Herald - 03 - Feign Death"] = {
66804,
},
["Argent Raid - Spectator - Master - FX - Bunny - Random Target, Spell"] = {
66810,
},
["Scie circulaire"] = {
66811,
83825,
130778,
282898,
282945,
284158,
291263,
320144,
320145,
330434,
450580,
452715,
452716,
1214653,
},
["Argent Raid - Spectator - Master - FX - Bunny Aura - Random Target, Spell"] = {
66812,
},
["Crachement acide"] = {
66818,
66819,
166381,
166382,
},
["Vomissement de lave"] = {
66820,
66821,
98032,
98043,
387960,
},
["Invocation de sniper"] = {
66822,
},
["Toxine paralysante"] = {
66823,
305974,
},
["Morsure paralysante"] = {
66824,
162986,
},
["Portail des Arcanes"] = {
66827,
215317,
215654,
215684,
215696,
215700,
215888,
215889,
215890,
215893,
215895,
305030,
387427,
387452,
387463,
387465,
387487,
387501,
400934,
},
["Uber Spell Controller"] = {
66829,
},
["Invocation d'un worgen vorace"] = {
66836,
},
["Appel des éléments"] = {
66842,
89631,
147815,
168070,
172830,
267060,
383011,
},
["Appel des ancêtres"] = {
66843,
443450,
445624,
447206,
447244,
449468,
450511,
451031,
451137,
467646,
1238269,
},
["Cheval de guerre squelette ocre"] = {
66846,
},
["Sabre-de-l'aube rayé"] = {
66847,
},
["Summon Ravenous Worgen (Alternate Side)"] = {
66849,
},
["Enable Blades Cue"] = {
66852,
},
["Gilneas Prison - Periodic Dummy"] = {
66853,
},
["Close Escort: Summon Stone Trogg Rockmagus"] = {
66854,
},
["See Alliance Snow Mounds 2"] = {
66855,
},
["Canalisation de l'invocation du kraken"] = {
66857,
},
["Fourth and Goal: Deathwing's Attack"] = {
66858,
},
["Quest Start Cue"] = {
66859,
66898,
66939,
},
["Saut d'énergie"] = {
66860,
},
["Forcecast Energy Jump"] = {
66861,
},
["Radiance"] = {
66862,
66935,
126640,
129981,
129982,
443534,
454785,
455393,
1282458,
1296323,
1296324,
1296325,
1296326,
1296327,
1296328,
1296331,
1296332,
1296333,
1296334,
1296361,
1296362,
1296363,
1296398,
1333182,
},
["Jet de lames"] = {
66868,
},
["Bile brûlante"] = {
66869,
66870,
1294163,
1294177,
1294178,
1294182,
1294185,
1294187,
1294191,
1294192,
1295950,
},
["Morsure brûlante"] = {
66879,
239523,
270280,
289484,
329424,
1290218,
},
["Flaque de bave"] = {
66881,
66882,
66883,
124952,
124953,
138171,
138173,
223571,
223574,
223601,
226205,
404837,
404838,
404839,
406561,
406657,
406670,
406685,
406692,
406723,
411457,
413660,
},
["Quest Phase - Defend the Gates"] = {
66886,
},
["Lanceur de grenades"] = {
66893,
280359,
280361,
280362,
},
["Gilneas Prison Periodic"] = {
66894,
},
["Dégâts de grenade"] = {
66896,
},
["Enable Grenades Cue"] = {
66897,
},
["Gunship Portal Click"] = {
66899,
131469,
131603,
},
["Jet paralysant"] = {
66901,
},
["Projection brûlante"] = {
66902,
377140,
},
["Destrier d'Argent"] = {
66906,
},
["Cheval de guerre d'Argent"] = {
66907,
67466,
},
["Tenue de fête sensationnelle"] = {
66908,
},
["Boisson pétillante"] = {
66909,
75042,
168831,
301975,
415131,
424674,
},
["Seau"] = {
66910,
75044,
93236,
},
["Danse"] = {
66911,
75046,
102295,
146573,
147696,
195831,
241843,
243089,
305757,
307537,
357452,
433086,
454570,
1266758,
},
["Feux d'artifice"] = {
66912,
75048,
100817,
124556,
},
["Petits fours"] = {
66913,
75050,
},
["Gilneas - Quest - Gilneas Prison Periodic Forcecast"] = {
66914,
},
["Skin of His Teeth Complete"] = {
66915,
},
["Bambocheur heureux"] = {
66916,
},
["Life Of The Party: Fireworks - Blue"] = {
66917,
},
["Life of the Party: Fireworks - Green"] = {
66918,
},
["Life of the Party: Fireworks - Red"] = {
66919,
},
["Venomhide Hatchling On Spawn"] = {
66924,
},
["Summon Ravenous Worgen (Alternate Side 2)"] = {
66925,
},
["Venomhide Raptor Spawn Check"] = {
66926,
},
["Life Of The Party: Outfit - Female"] = {
66927,
},
["Life of the Party: Outfit - Male"] = {
66928,
},
["Life of the Party: Paparazzi"] = {
66929,
},
["Life of the Party: Summon Disco Ball"] = {
66930,
},
["Life of the Party: Summon Bucket"] = {
66931,
},
["Remove Aura"] = {
66932,
151821,
154357,
156202,
},
["Enable Heal Cue"] = {
66938,
},
["Check Questgiver State"] = {
66942,
96109,
},
["Check Questgiver Periodic"] = {
66943,
96021,
},
["Frappe acide"] = {
66954,
},
["Alliance Keep Banner Neutral Click"] = {
66955,
},
["Horde Keep Banner Neutral Click"] = {
66957,
},
["Churning Ground Visual"] = {
66969,
68302,
},
["Life of the Party: Outfit - Secondary"] = {
66985,
},
["Argent Dungeon - Get Player Count"] = {
66986,
},
["Casque de pygmée"] = {
66987,
},
["Quest Phase - Victory Aura"] = {
66993,
},
["Kraken Death Tooth Explosion - Create Tooth"] = {
66994,
},
["Waltz Right In: Beam to Right Hand"] = {
66999,
},
["Invocation du cheval de Crowley"] = {
67001,
82992,
},
["Crowley Summon Initialize"] = {
67002,
},
["Summon Crowley (Mounted)"] = {
67003,
},
["Crowley Force Summon"] = {
67004,
},
["Invocation d'une ombre"] = {
67005,
},
["Bug de vol de sort"] = {
67007,
},
["Flacon du Grand Nord"] = {
67019,
105618,
},
["Lancer le cocktail super-explosif"] = {
67020,
},
["Pétrifié"] = {
67021,
67023,
67024,
77502,
93560,
118562,
155506,
164955,
170141,
170164,
176475,
177061,
177481,
181106,
182832,
186616,
192322,
195597,
203774,
204738,
204844,
204848,
204849,
210338,
216101,
220234,
223996,
224028,
245139,
247699,
247819,
257627,
258452,
304886,
309709,
325032,
334616,
},
["Transport de gobelin"] = {
67032,
69619,
91695,
},
["Complete Isle of Conquest Daily quest"] = {
67033,
},
["Trigger 1"] = {
67036,
},
["Argent Squire/Gruntling - Mounting Check - Aura"] = {
67039,
},
["Canalisation du ritualiste sombre"] = {
67040,
},
["Robbing Hoods: Create Stolen Loot"] = {
67041,
},
["Ramasser ou jeter"] = {
67053,
},
["Ride Furien's Mount Aura"] = {
67054,
},
["Invocation de la monture de Furien"] = {
67055,
},
["Appliquer poney d'Argent"] = {
67056,
},
["Force Master Ride Furien's Mount"] = {
67058,
},
["Chevaucher la monture de Furien"] = {
67062,
},
["Robe royale en voile lunaire"] = {
67064,
67144,
},
["Brassards royaux en voile lunaire"] = {
67065,
67147,
},
["Robe de Merlin"] = {
67066,
67146,
},
["Brassards de sorcier enchâssés"] = {
67079,
67145,
},
["Cuirasse nérubienne ensorcelée"] = {
67080,
67136,
},
["Brassards en chitine noire"] = {
67081,
67137,
},
["Cuirasse de croisé en écailles de dragon"] = {
67082,
67138,
},
["Brassards de croisé en écailles de dragon"] = {
67083,
67143,
},
["Robe de l'éclipse lunaire"] = {
67084,
67140,
},
["Garde-bras de Lunombre"] = {
67085,
67141,
},
["Carapace plaie-des-chevaliers"] = {
67086,
67142,
},
["Brassards de la mort expéditive"] = {
67087,
67139,
},
["Cuirasse du chevalier blanc"] = {
67091,
67130,
},
["Brise-épée en saronite"] = {
67092,
67131,
},
["Harnois-rasoir en titane"] = {
67093,
67132,
},
["Garde-bras à pointes en titane"] = {
67094,
67133,
},
["Cuirasse de forge-soleil"] = {
67095,
67134,
},
["Brassards de forge-soleil"] = {
67096,
67135,
},
["Cosmetic - Immolation (Area)"] = {
67112,
},
["Item - Death Knight T9 Melee 2P Bonus"] = {
67115,
},
["Pouvoir impie"] = {
67117,
91107,
316977,
316978,
},
["Item - Death Knight T9 Melee 4P Bonus"] = {
67118,
},
["Item - Death Knight T9 Tank 2P Bonus"] = {
67119,
},
["Item - Death Knight T9 Tank 4P Bonus"] = {
67120,
},
["Item - Druid T9 Feral 2P Bonus"] = {
67121,
},
["Firework Effect 1"] = {
67122,
},
["Item - Druid T9 Feral 4P Bonus"] = {
67123,
},
["Explosives Firework 2"] = {
67124,
},
["Item - Druid T9 Balance 2P Bonus (Moonfire)"] = {
67125,
},
["Item - Druid T9 Balance 4P Bonus (Starfire)"] = {
67126,
},
["Item - Druid T9 Restoration 2P Bonus (Healing Touch)"] = {
67127,
},
["Item - Druid T9 Restoration 4P Bonus (Rejuvenation)"] = {
67128,
},
["Quest Complete"] = {
67149,
67597,
96795,
96846,
164260,
197896,
204099,
204101,
206864,
255197,
},
["Item - Hunter T9 2P Bonus"] = {
67150,
},
["Item - Hunter T9 4P Bonus (Steady Shot)"] = {
67151,
},
["Item - Mage T9 2P Bonus"] = {
67164,
},
["Item - Mage T9 4P Bonus (Fireball, Frostbolt, Frostfire Bolt, and Arcane Blast)"] = {
67185,
},
["Item - Paladin T9 Tank 2P Bonus"] = {
67186,
},
["Item - Paladin T9 Tank 4P Bonus"] = {
67187,
},
["Item - Paladin T9 Retribution 2P Bonus (Righteous Vengeance)"] = {
67188,
},
["Item - Paladin T9 Retribution 4P Bonus (Judgment)"] = {
67189,
},
["Item - Paladin T9 Holy 2P Bonus (Avenging Wrath)"] = {
67190,
},
["Item - Paladin T9 Holy 4P Bonus (Flash of Light)"] = {
67191,
},
["Item - Priest T9 Shadow 2P Bonus (Vampiric Touch)"] = {
67193,
},
["Fontaine de Lumière"] = {
67194,
71864,
71866,
102405,
},
["Salve de lames"] = {
67195,
67199,
67200,
77744,
77745,
77751,
148962,
148963,
214164,
214165,
214166,
325056,
325057,
325058,
325074,
325082,
329103,
},
["Pluie de Lumière"] = {
67196,
67197,
102406,
102407,
125604,
},
["Item - Priest T9 Shadow 4P Bonus (Mind Flay)"] = {
67198,
},
["Item - Priest T9 Healing 2P Bonus (Prayer of Mending)"] = {
67201,
},
["Item - Priest T9 Healing 4P Bonus (Divine Aegis and Empowered Renew)"] = {
67202,
},
["Item - Rogue T9 2P Bonus (Rupture)"] = {
67209,
},
["Item - Rogue T9 4P Bonus (Hemorrhage, Sinister Strike, Backstab, and Mutilate)"] = {
67211,
},
["Coup explosif"] = {
67219,
},
["Item - Shaman T9 Enhancement 2P Bonus (Stormstrike)"] = {
67220,
},
["Item - Shaman T9 Enhancment 4P Bonus (Stormstrike)"] = {
67221,
},
["Item - Shaman T9 Restoration 2P Bonus (Riptide)"] = {
67225,
},
["Item - Shaman T9 Restoration 4P Bonus (Chain Heal)"] = {
67226,
},
["Item - Shaman T9 Elemental 2P Bonus (Flame Shock)"] = {
67227,
},
["Item - Shaman T9 Elemental 4P Bonus (Lava Burst)"] = {
67228,
},
["Item - Warlock T9 2P Bonus"] = {
67230,
},
["Item - Warlock T9 4P Bonus (Immolate, Corruption, and Unstable Affliction)"] = {
67231,
},
["En train de jouer"] = {
67232,
342222,
342568,
419974,
423134,
465639,
},
["Déluge de coups"] = {
67233,
76729,
76730,
450615,
450617,
450620,
451250,
470670,
1309590,
1309591,
1309605,
1309621,
1309625,
},
["Item - Warrior T9 Melee 2P Bonus (Berserker Stance and Battle Stance)"] = {
67234,
},
["Lumière flamboyante"] = {
67247,
67254,
413403,
},
["Annuler enracinement"] = {
67252,
},
["Création de la clé du fort Pourpre"] = {
67253,
},
["Méditation finale"] = {
67255,
},
["Item - Warrior T9 Melee 4P Bonus (Bonus Crit)"] = {
67268,
},
["Item - Warrior T9 Tank 2P Bonus (Taunt)"] = {
67269,
},
["Item - Warrior T9 Tank 4P Bonus (Shield Block)"] = {
67273,
},
["Invocation de la monture de Furien II"] = {
67277,
},
["Rebel Cannon Effect"] = {
67278,
},
["Canon rebelle"] = {
67279,
},
["Sort leurre suicide"] = {
67285,
},
["A l'intérieur de la mine à ciel ouvert"] = {
67286,
},
["Notify Explosives"] = {
67287,
},
["Summon Dragonhawk II Aura"] = {
67293,
},
["Shoot Me Cue"] = {
67294,
},
["Argent Dungeon - Summon Champion Retainer Wave"] = {
67295,
},
["Feu de bateau"] = {
67302,
},
["Force Master Ride Furien's Mount II"] = {
67321,
},
["Rayon-soudeur gobelin"] = {
67324,
67325,
67326,
},
["Téléportation chute de la canonnière"] = {
67335,
},
["Wyrm de givre du gladiateur implacable"] = {
67336,
},
["Pistage des nuages de gaz"] = {
67338,
},
["Elune Cathedral Kill Credit"] = {
67342,
},
["Elune Temple Kill Credit"] = {
67343,
},
["Elune Sanctuary Kill Credit"] = {
67344,
},
["Argent Dungeon - Champion - NPC Pennant Selector"] = {
67347,
},
["Repos"] = {
67348,
94019,
103959,
126364,
129985,
368841,
427525,
427560,
430202,
},
["Blessé par balle"] = {
67349,
},
["Summon Josiah"] = {
67350,
},
["Focused Eyebeam Dummy Buff"] = {
67351,
},
["Force Cast Summon Josiah"] = {
67352,
},
["Pull-to"] = {
67357,
99020,
},
["Feu de porte"] = {
67359,
},
["Reviandication"] = {
67362,
},
["Fusil Gauss C-14"] = {
67366,
},
["Reviandifié"] = {
67367,
},
["Course à la banque"] = {
67368,
68849,
},
["Focalisation de Grognie"] = {
67369,
},
["Saisir la pyrite"] = {
67372,
},
["Etable de l'écuyer"] = {
67374,
},
["Ecuyer postier"] = {
67376,
},
["Magasin de l'écuyer"] = {
67377,
},
["Ejection du passager"] = {
67393,
78643,
},
["Argent Dungeon - Summon Boss 4"] = {
67396,
},
["Ruée du zergling"] = {
67397,
},
["Zergling (périodique)"] = {
67398,
1224658,
1224660,
1224664,
},
["Zergling (passif)"] = {
67399,
1224659,
1224661,
1224663,
},
["Attaque du zergling"] = {
67400,
1224656,
1224665,
},
["Presser les melons"] = {
67402,
},
["Reflets d'Elune"] = {
67404,
68708,
},
["Elune Palace Kill Credit"] = {
67405,
},
["Disciple of Elune Invisibility Q1"] = {
67406,
},
["Bloodfang Lurker - Jump"] = {
67408,
},
["Léger vortex"] = {
67409,
},
["Invocation d'un léger vortex"] = {
67410,
},
["Siphon d'esprit"] = {
67411,
},
["Vortex venteux"] = {
67412,
463170,
},
["Jeune raptor véloce"] = {
67413,
},
["Jeune raptor déviant"] = {
67414,
},
["Jeune raptor de Gundrak"] = {
67415,
},
["Jeune raptor sauteur"] = {
67416,
},
["Jeune raptor d'obsidienne"] = {
67417,
},
["Jeune ravasaure"] = {
67418,
},
["Jeune raptor tranchegueule"] = {
67419,
},
["Jeune raptor razzashi"] = {
67420,
},
["Vortex orageux"] = {
67421,
},
["Vortex rageur"] = {
67422,
},
["Vortex déferlant"] = {
67423,
},
["Vortex bouillonnant"] = {
67425,
},
["Leaping Hatchling Jump"] = {
67427,
},
["Leaping Hatchling Periodic"] = {
67428,
},
["Leaping Hatchling Wander"] = {
67429,
},
["Leaping Hatchling Jump to Master"] = {
67430,
},
["Quest Kill Credit"] = {
67431,
},
["Création de gemme du vortex"] = {
67432,
},
["Goblin Escape Pods: Trade Prince Controller Aura"] = {
67433,
},
["Laisse"] = {
67434,
75237,
234094,
240111,
},
["Casquette ingénieuse de simulacre de malabar de Hobart"] = {
67435,
},
["Sabotage aux explosifs"] = {
67438,
},
["Iron Ingot Cleanup"] = {
67464,
},
["Iron Ingot Cleanup Master"] = {
67465,
},
["Force Player to Get Rid of Ingots"] = {
67467,
},
["Vomi éthylique"] = {
67468,
},
["Invis. du Chevalier noir"] = {
67469,
},
["See Black Knight Invis"] = {
67471,
},
["Kit de casse de chambre forte"] = {
67476,
},
["[DND] Herald Face Black Knight"] = {
67482,
},
["The Great Bank Heist: Summon Bunny Vehicle"] = {
67488,
},
["Coffre ouvert !"] = {
67492,
},
["The Great Bank Heist: Power Correct"] = {
67493,
},
["The Great Bank Heist: Power Incorrect"] = {
67494,
},
["The Great Bank Heist: Bunny - Drill Aura"] = {
67495,
},
["The Great Bank Heist: Bunny - Explosives Aura"] = {
67496,
},
["The Great Bank Heist: Bunny - Listen Aura"] = {
67497,
},
["The Great Bank Heist: Bunny - Lockpick Aura"] = {
67498,
},
["The Great Bank Heist: Bunny - G-Ray Aura"] = {
67499,
},
["Création de gemme du vortex déchaîné"] = {
67500,
},
["Invocation d'un vortex déchaîné"] = {
67501,
},
["Chronomètre"] = {
67502,
104949,
104981,
105130,
105279,
105596,
114428,
116423,
125753,
128422,
128423,
141557,
141577,
141578,
141579,
141580,
141581,
141582,
141583,
141584,
141585,
141586,
141588,
141589,
141590,
142039,
142087,
142088,
154131,
167159,
224614,
317440,
319124,
319862,
332919,
333212,
355879,
356896,
356900,
358558,
373661,
373670,
373671,
373672,
373845,
376975,
376981,
412302,
412303,
412304,
412305,
412306,
412307,
412308,
412309,
412412,
412673,
1250658,
},
["Vaillance des rebelles"] = {
67503,
},
["Summon Raging Vortex Vehicle"] = {
67504,
},
["Vortex déchaîné"] = {
67505,
},
["Temps écoulé !"] = {
67506,
},
["Crèvecoffre"] = {
67508,
},
["Force Master Ride Raging Vortex"] = {
67509,
},
["Ride Raging Vortex"] = {
67510,
},
["Foreuse de kaja'mite"] = {
67522,
},
["Flamméclair"] = {
67523,
101476,
101477,
392451,
392452,
392457,
},
["Oreille-o-scope"] = {
67524,
},
["Rossignol Infiniforme"] = {
67525,
},
["Fabuleux Rayon M"] = {
67526,
},
["Panthère en onyx"] = {
67527,
},
["Maléfice de guérison"] = {
67534,
67535,
},
["Trouver l'anneau de Kalytha"] = {
67536,
},
["Recharge de munitions"] = {
67538,
133496,
},
["Sphère de givre"] = {
67539,
},
["Projection rotatoire"] = {
67546,
67550,
67560,
67730,
67821,
},
["Effacer essence val'kyr"] = {
67547,
},
["Etat trou noir (tombe du Chevalier noir)"] = {
67549,
},
["Argent Raid - Spectator - Master - FX - Salute (Random Player)"] = {
67551,
},
["Cascade de pétales"] = {
67554,
},
["The Great Bank Heist: Vault Interact"] = {
67555,
},
["Toque de chef"] = {
67556,
91154,
266304,
266454,
275060,
321173,
344100,
409057,
},
["Téléportation Argent désactivée"] = {
67565,
67566,
},
["Invocation d'une géomètre gobeline"] = {
67569,
},
["Escorte d'une géomètre"] = {
67570,
},
["Survey the Land Quest Start"] = {
67571,
},
["Vortex End"] = {
67572,
},
["Poursuivi par Anub'arak"] = {
67574,
},
["Drain d'esprit"] = {
67576,
},
["Grenade incapacitante"] = {
67578,
},
["The Great Bank Heist: Vehicle Exit Spell"] = {
67579,
},
["Summon Shade of Hate"] = {
67581,
},
["Levé septentrional"] = {
67582,
},
["Levé occidental"] = {
67583,
},
["Levé oriental"] = {
67584,
},
["Levé septentrional terminé"] = {
67585,
},
["Levé occidental terminé"] = {
67586,
},
["Levé oriental terminé"] = {
67587,
},
["Mesure du levé"] = {
67588,
},
["Survey Pulse"] = {
67589,
},
["Acquisition de puissance"] = {
67590,
152188,
152189,
152191,
152192,
152194,
152198,
152200,
152201,
152202,
152203,
395625,
},
["Bénédiction des Courcinglants"] = {
67591,
},
["Knockback Periodic"] = {
67601,
99908,
},
["Raging Vortex Knockback"] = {
67605,
},
["Coliseum 5 Tank Trinket"] = {
67653,
},
["Mana mana"] = {
67666,
},
["Coliseum 5 Healer Trinket"] = {
67667,
},
["Puissance insaisissable"] = {
67669,
71579,
},
["Coliseum 5 CasterTrinket"] = {
67670,
},
["Coliseum 5 Melee Trinket"] = {
67672,
},
["Gate Phase"] = {
67673,
},
["Bombes krak'boum"] = {
67682,
},
["Vélocité"] = {
67683,
91173,
115173,
166354,
174440,
186138,
209534,
340087,
383032,
1256859,
1269651,
},
["Hospitalité"] = {
67684,
311316,
317040,
},
["Problèmes mécaniques"] = {
67685,
},
["He slimed me"] = {
67687,
},
["Tripatouillage"] = {
67688,
208428,
210922,
},
["Retour de flammes fantomatique"] = {
67689,
},
["Smoke (scale x2.00)"] = {
67690,
},
["Apaiser la tempête"] = {
67692,
},
["Black Knight Res"] = {
67693,
},
["Tactique défensive"] = {
67694,
},
["Replace Phase Mod"] = {
67697,
},
["Item - Coliseum 25 Normal Healer Trinket"] = {
67698,
},
["Item - Coliseum 25 Normal Melee Trinket"] = {
67702,
},
["Parangon"] = {
67703,
67708,
67772,
67773,
219882,
219883,
219884,
},
["Souvenirs des morts"] = {
67704,
},
["Réanimation morbide Arelas Brillétoile"] = {
67705,
},
["Regenerate Vortex"] = {
67707,
},
["Item - Coliseum 25 Normal Caster Trinket"] = {
67712,
},
["Granule de flamme"] = {
67713,
343230,
},
["Pilier de flammes"] = {
67714,
67760,
77970,
77971,
77973,
77995,
77998,
78006,
78010,
78017,
171110,
171111,
},
["Réanimation morbide Jaeren Ligesol"] = {
67715,
},
["En harmonie avec Kalytha"] = {
67717,
},
["Intensification"] = {
67723,
67739,
123470,
123471,
132254,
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
["Puissance croissante"] = {
67726,
67740,
},
["Armure durcissante"] = {
67728,
67742,
},
["Détruire tous les emplacements givrés"] = {
67732,
},
["Offrir un sacrifice"] = {
67733,
},
["Cosmetic - Blue Beam Channel"] = {
67734,
},
["Volatilité"] = {
67735,
67743,
325959,
325961,
369089,
369090,
369091,
},
["Puissance volatile"] = {
67736,
67744,
1270343,
},
["Fureur accrue"] = {
67737,
67746,
1271799,
},
["Fureur croissante"] = {
67738,
67747,
167148,
195944,
195945,
1271687,
1271783,
1271788,
1271796,
},
["Détruire les véhicules"] = {
67748,
},
["Item - Coliseum 25 Heroic Healer Trinket"] = {
67752,
},
["Item - Coliseum 25 Heroic Caster Trinket"] = {
67758,
},
["Éclat de flamme"] = {
67759,
430346,
},
["Force Cast - Summon Crowley's Horse"] = {
67766,
},
["Don divin"] = {
67768,
},
["Fumée de brasero d'Elune"] = {
67770,
},
["Item - Coliseum 25 Heroic Melee Trinket"] = {
67771,
},
["Repli dimensionnel : K3"] = {
67775,
67790,
},
["Crowley's Detect Invisibility"] = {
67784,
},
["Rituels de guerre d'Elune"] = {
67785,
},
["Sabre de Satyre en offrande"] = {
67786,
},
["Trait d'Elune"] = {
67787,
},
["Elune's Missile Impact"] = {
67788,
},
["Phase - Quest Zone-Specific 04"] = {
67789,
},
["Métamorphose en insecte"] = {
67794,
},
["Ceinture à gravité"] = {
67795,
},
["Piétinement d’insecte"] = {
67800,
},
["Bras de profanation"] = {
67802,
67803,
196179,
},
["Attaquer le rôdeur"] = {
67805,
},
["Combat mental"] = {
67806,
},
["Invocation d'un mastiff gilnéen"] = {
67807,
},
["Morsure de la mort"] = {
67808,
67820,
},
["Demeuré"] = {
67809,
},
["Bataille mentale"] = {
67810,
79674,
79675,
},
["Dino Meat Credit"] = {
67817,
},
["Silithid Meat Credit"] = {
67818,
},
["Silithid Egg Credit"] = {
67819,
},
["Invocation d'un cafard"] = {
67822,
},
["Désigné pour mourir"] = {
67823,
137619,
140149,
143218,
156096,
168261,
168275,
168347,
173099,
188876,
190529,
190533,
},
["Coiffe de réflexion gnome"] = {
67824,
},
["Jeeves"] = {
67826,
68067,
},
["Dummy Riding Aura"] = {
67828,
},
["Crâne blanchi (projectile)"] = {
67831,
},
["Summon Swoop Nest"] = {
67832,
},
["Toundra Boréenne"] = {
67834,
258517,
258585,
},
["Bassin de Sholazar"] = {
67835,
258522,
258590,
},
["Couronne de glace"] = {
67836,
385135,
455239,
},
["Pics Foudroyés"] = {
67837,
455241,
},
["Fjord Hurlant"] = {
67838,
258518,
258586,
},
["Heaume de contrôle mental"] = {
67840,
},
["Spirit Beam"] = {
67841,
},
["Summon Personal Arcane Assistant"] = {
67842,
},
["Forcecast Summon Personal Arcane Assistant"] = {
67843,
},
["Goblin Escape Pods: Summon Trade Prince Gallywix"] = {
67845,
},
["[DND] Salute Trag"] = {
67846,
},
["Quest Phase 01"] = {
67851,
},
["Quest Phase 02"] = {
67852,
},
["Quest Phase 03"] = {
67853,
},
["Quest Phase 04"] = {
67854,
},
["Piétiné"] = {
67867,
67868,
123847,
173349,
289212,
},
["Toquer"] = {
67869,
430982,
431653,
431656,
431658,
},
["Ire vivante"] = {
67887,
},
["Placer un œuf de rapace"] = {
67893,
},
["Invocation d'œuf de rapace"] = {
67894,
},
["Despawn Early Adoption Bunny"] = {
67895,
},
["Despawn Player KC Bunny"] = {
67897,
},
["Invocation de rapace"] = {
67904,
},
["Complete Early Adoption"] = {
67911,
},
["Early Adoption Kill Credit"] = {
67912,
},
["Invocation de basilic gueule d'acier"] = {
67913,
},
["Summon Mortar bunny"] = {
67914,
},
["Missile de mortier"] = {
67916,
},
["Bananes au nitro-potassium"] = {
67917,
},
["[DND] NPC - Check Target Aura"] = {
67918,
},
["Bananes explosives"] = {
67919,
},
["Générateur de tunnel spatiotemporel : Norfendre"] = {
67920,
},
["Invocation d'une charge arcanique"] = {
67922,
},
["Target Mortar Barrage"] = {
67923,
},
["Cosmetic - Enslave Chains Self New (Lord Jaraxxus)"] = {
67924,
},
["Arcane Detection Pulse"] = {
67926,
},
["Pierre fumante"] = {
67927,
},
["Dégâts du mortier"] = {
67928,
},
["Summon Animate Besalt Chunk"] = {
67950,
},
["Summon Besalt Bunny"] = {
67960,
67961,
67962,
},
["Vitesse désespérée"] = {
67963,
87780,
},
["Besalt Bunny Spell Spawner"] = {
67964,
},
["Parachutage d'un prêtre"] = {
68007,
},
["Invocation d'une tache lumineuse"] = {
68041,
},
["Begin Korrah's Tour"] = {
68045,
},
["Invocation de l'hippogriffe de Korrah"] = {
68046,
},
["Evol Fingers: Shadow Bolt - Cosmetic"] = {
68047,
},
["Persistent Dirt"] = {
68048,
},
["Force Master Ride Korrah's Mount"] = {
68049,
},
["Ride Korrah's Mount"] = {
68050,
},
["Au revoir Jeeves"] = {
68052,
},
["Fizz Lighter: Fireball - Cosmetic"] = {
68053,
},
["Engagement pressant"] = {
68054,
},
["Loup rapide de la Horde"] = {
68056,
},
["Palefroi rapide de l'Alliance"] = {
68057,
},
["Invocation d'une pattes-d'os affamée"] = {
68058,
},
["Miner Troubles: Summon Frightened Miner"] = {
68059,
},
["Miner Troubles: Despawn Frightened Miner"] = {
68060,
},
["Miner Troubles: Quest Accept"] = {
68061,
},
["Miner Troubles: Frightened Miner Controller Aura"] = {
68062,
},
["Miner Troubles: Quest Complete"] = {
68063,
},
["Miner Troubles: Summon Ore Cart"] = {
68064,
},
["Miner Troubles: Ore Cart Transform"] = {
68065,
},
["Miner Troubles: New Miner from Gossip"] = {
68069,
},
["Summon Citizen and Worgen"] = {
68070,
80281,
},
["Miner Troubles: Whisper to Controller on Combat Return"] = {
68071,
},
["Miner Troubles: Summon Chunk of Kaja'mite"] = {
68072,
},
["Miner Troubles: Chunk of Kaja'mite Ride Ore Cart on Spawn"] = {
68074,
},
["Réparer le canon"] = {
68077,
68078,
124801,
124810,
},
["Création d'un costume naga"] = {
68079,
},
["Anomalie"] = {
68080,
378966,
1263441,
},
["Souterrain"] = {
68081,
},
["Tir de mortier !"] = {
68083,
},
["Clear Val'kyr Touch of Light/Dark"] = {
68084,
},
["Déguisement de Naga"] = {
68086,
68165,
68167,
},
["Simple citoyen"] = {
68087,
},
["Souffle de Naga"] = {
68121,
},
["Miner Troubles: Ore Cart Chain"] = {
68122,
},
["Invocation de naufrageur"] = {
68129,
},
["Frappe de la foudre"] = {
68163,
374185,
374214,
374215,
374216,
374217,
374218,
374219,
374220,
374761,
374767,
374772,
376668,
376669,
376829,
377078,
377080,
},
["Glyphe de frappe de la foudre"] = {
68164,
68166,
115942,
},
["Slitherblade Trident Aura"] = {
68171,
},
["Lancer de trident"] = {
68173,
179335,
202206,
210248,
267800,
270972,
284702,
297951,
299791,
302912,
398784,
399979,
455021,
},
["Bénédiction de Neptulon"] = {
68174,
},
["Servant Kill Credit"] = {
68175,
},
["Servant Kill Credit - Female"] = {
68176,
},
["Toucher des Nagas"] = {
68177,
},
["Class Training Credit Effect"] = {
68179,
},
["Class Training Credit Periodic"] = {
68180,
},
["Slitherblade Staff Aura"] = {
68181,
},
["Destruction des décombres"] = {
68182,
},
["Garde-tempête"] = {
68185,
},
["Haut fait scarabée Anub'arak 10"] = {
68186,
},
["Cheval de guerre blanc de croisé"] = {
68187,
},
["Cheval de guerre noir de croisé"] = {
68188,
},
["Essence de glace"] = {
68189,
},
["Explosion de gravats"] = {
68191,
},
["Rubble Frag 00"] = {
68192,
},
["Détruire le plancher"] = {
68193,
},
["Haut fait d'Eadric"] = {
68197,
},
["Rubble Frag 01"] = {
68199,
},
["Rubble Frag 02"] = {
68200,
},
["Création de la tablette de Neptulon"] = {
68201,
},
["Summon Tablet Fragment 01"] = {
68202,
},
["Summon Tablet Fragment 02"] = {
68203,
},
["Summon Tablet Fragment 03"] = {
68204,
},
["Summon Tablet Fragment 04"] = {
68205,
},
["Haut fait du confesseur"] = {
68206,
},
["Enlever le déguisement de Naga"] = {
68210,
68619,
},
["Massacr'herbes"] = {
68211,
68212,
68213,
68824,
},
["Weed Whacker: Channel Beam"] = {
68214,
},
["Weed Whacker: Despawn Weed Whacker Channel Bunny"] = {
68215,
},
["Weed Whacker: Summon Weed Whacker Channel Bunny"] = {
68216,
},
["Weed Whacker: Weed Whacker Channel Bunny Ride Character on Spawn"] = {
68217,
},
["Pas passé loin"] = {
68218,
},
["Sauver Krennan"] = {
68219,
68228,
},
["Mount Hydronis"] = {
68220,
},
["Invocation du cheval de Grisetête"] = {
68221,
},
["Summon Hydronis"] = {
68222,
},
["Vehicle Enter Dummy - LAB"] = {
68223,
},
["Force Master Ride Lord Hydronis"] = {
68224,
},
["Ride Lord Hydronis"] = {
68225,
},
["Weed Whacker: Plant Burst"] = {
68226,
},
["Weed Whacker: Plant Burst Controller"] = {
68227,
},
["Quest Invisibility Detection 1"] = {
68229,
89366,
},
["Capturing The Unknown: Bunny 1 Invis & State Visual"] = {
68231,
},
["Forcecast Summon Greymane's Horse"] = {
68232,
},
["Invocation d'une âme éplorée"] = {
68233,
},
["Forcecast Mastiff"] = {
68234,
},
["Commandeered Cannon Effect"] = {
68236,
},
["Cosmetic - Caster Dummy Attack 1H"] = {
68241,
},
["Phase - Quest Zone-Specific 1"] = {
68243,
70889,
},
["Idle .5 sec"] = {
68245,
},
["De-leet Naga"] = {
68247,
},
["Projectile aquatique"] = {
68250,
396783,
},
["+10 à toutes les caractéristiques"] = {
68251,
},
["Larme de cauchemar"] = {
68253,
},
["Goblin Escape Pods: Thermohydratic Flippers Visual"] = {
68256,
},
["Don't Go Into The Light!: Dummy back to the Doc"] = {
68257,
},
["Palmes thermohydratiques"] = {
68258,
},
["Attack 1H plus Aggro"] = {
68259,
68262,
},
["Script Invis Detect"] = {
68261,
},
["Strangle Vine: Strangle Cover"] = {
68264,
},
["Etrangler"] = {
68265,
91791,
155614,
155615,
155618,
187749,
},
["Strangle Vine: Strangle Ride Vehicle"] = {
68267,
},
["Cosmetic - Arcane Force Shield (Green)"] = {
68268,
},
["Incendie"] = {
68277,
},
["Fire Bad"] = {
68278,
},
["Capturing The Unknown: AICast to Player"] = {
68279,
},
["Clic-clac-flash de la SCK"] = {
68280,
68281,
},
["Weed Whacker: Summon Orc Hunter 01"] = {
68286,
},
["Weed Whacker: Summon Orc Hunter 02"] = {
68287,
},
["Weed Whacker: Quest Complete"] = {
68289,
},
["Infestation de sangsues"] = {
68290,
},
["Création d'une sangsue gorgée de sang"] = {
68291,
},
["Invocation d'une sangsue gorgée de sang"] = {
68292,
},
["Bloody Leech Cover"] = {
68293,
},
["Strangle Vine: Entangling Roots Visual"] = {
68295,
},
["Capturing The Unknown: KTC Snapflash Effect"] = {
68296,
},
["Invocation d'une décoction de kodo"] = {
68304,
},
["Infrared = Infradead: SI:7 Assassin Aura"] = {
68322,
},
["Attirer un kodo enragé"] = {
68324,
},
["Transform Recovering Kodo"] = {
68325,
},
["Infrared = Infradead: Heat Signature Aura - Humanoid (80%)"] = {
68327,
},
["Portail vers Dalaran"] = {
68328,
71512,
181008,
200186,
209812,
215151,
230156,
396418,
},
["DanTeleport"] = {
68329,
},
["Oublier l'ingénierie gnome"] = {
68333,
},
["Oublier l'ingénierie gobeline"] = {
68334,
},
["Infrared = Infradead: Summon Orc Scout"] = {
68336,
},
["Infrared = Infradead: Despawn Orc Scout"] = {
68337,
},
["Éclaireur orc"] = {
68338,
},
["Infrared = Infradead: Quest Accept"] = {
68344,
},
["Infrared = Infradead: Quest Complete"] = {
68345,
},
["Infrared = Infradead: New Orc Scout from Gossip"] = {
68346,
},
["Summon Automated Lab Transport"] = {
68348,
},
["Capturing The Unknown: Remove See Invis 1"] = {
68349,
},
["Cast Venomhide Counter"] = {
68350,
},
["Serpent crépusculaire profond"] = {
68351,
},
["Invocation d'un monticule fertile"] = {
68353,
},
["Summon Fertile Mound Focus"] = {
68354,
},
["Core Flush"] = {
68356,
},
["Destroyed Vehicle Achievement"] = {
68357,
},
["Feed Meat Visual"] = {
68358,
95967,
},
["Feed Silithid Egg Visual"] = {
68359,
},
["Feed Silithid Meat Visual"] = {
68360,
},
["Driving Credit"] = {
68362,
68363,
68364,
68365,
},
["Bomb Credit"] = {
68366,
68367,
},
["Turn On Lights"] = {
68368,
},
["Invocation d'un noyau d'azsharite"] = {
68370,
},
["Infrared = Infradead: Orc Scout on Despawn or Death"] = {
68371,
},
["Summon Hobgoblin Pusher"] = {
68374,
},
["Push Me"] = {
68375,
},
["Jumelles à infrarouges"] = {
68376,
69303,
77396,
77397,
78049,
78050,
396079,
},
["Porte d'énormes charges d'hydroglycérine"] = {
68377,
},
["Core Delivery Quest Credit"] = {
68379,
},
["En surchauffe"] = {
68380,
466753,
},
["Summon Kolkar Centaur Mount"] = {
68381,
},
["Invocation d'un centaure kolkar"] = {
68382,
},
["Force Master Ride Kolkar Centaur"] = {
68383,
},
["Ride Kolkar Centaur"] = {
68384,
},
["Placer la lance"] = {
68385,
386825,
},
["Precious Cargo: Quest Accept"] = {
68386,
},
["Gyrocoptère !"] = {
68387,
},
["Lanceur d'Astranaar"] = {
68388,
},
["Periodic Overheat"] = {
68389,
},
["I sploded"] = {
68393,
},
["Submerger du fouisseur"] = {
68394,
},
["Instakill Dark Val'kyr"] = {
68400,
},
["Instakill Light Val'kyr"] = {
68401,
},
["Aura State Vulnerable"] = {
68402,
},
["Aura State Raid Encounter"] = {
68403,
},
["Meet Me Up Top: Quest Accept"] = {
68407,
},
["Warchief's Revenge: Quest Accept"] = {
68408,
},
["Warchief's Revenge: To the Wild Overlook Aura"] = {
68409,
},
["Absorption de l'élémentaire d'eau"] = {
68411,
},
["Absorb Water Elemental Credit"] = {
68412,
},
["Spongieux !"] = {
68413,
},
["Spear Kill Credit"] = {
68414,
},
["Rage corrompue"] = {
68415,
1309670,
},
["Wrapping Paper - Dummy Spell"] = {
68417,
},
["Empty Wrapper - Dummy Spell"] = {
68418,
},
["Absorb Water Elemental Channel"] = {
68419,
},
["Force Reaction Magram"] = {
68420,
},
["Meet Me Up Top: Quest Phase Controller Aura"] = {
68421,
},
["Invocation d'un seigneur de l'eau brûlante"] = {
68422,
},
["Portail de Wilfred"] = {
68424,
},
["Meet Me Up Top: Quest Complete"] = {
68425,
},
["Cyclone des éléments"] = {
68436,
},
["Warchief's Revenge: On Quest Abandon"] = {
68438,
},
["Warchief's Revenge: On NPC Goal Complete"] = {
68439,
},
["S'agenouiller"] = {
68442,
101394,
114045,
115368,
120415,
125920,
142479,
185585,
234219,
234220,
234221,
},
["Esquive éthylique"] = {
68443,
101293,
127967,
},
["Esprit de la tempête"] = {
68451,
},
["Esprit de la mer"] = {
68452,
},
["Tremblement de terre du cataclysme"] = {
68454,
},
["Force Reaction Gelkis"] = {
68455,
},
["Canon du donjon"] = {
68458,
},
["Lurking Spider Forcecast"] = {
68468,
},
["Invocation d'une araignée en maraude"] = {
68469,
},
["[ph] Looking for Love"] = {
68470,
68471,
},
["[ph] Perfume In Love"] = {
68472,
},
["Enlever la lance"] = {
68474,
},
["Force Reaction Gelkis 4"] = {
68475,
},
["Maraudon Quest Invisibility Detection 1"] = {
68477,
},
["Perfume Periodic Aura"] = {
68478,
},
["Cologne Periodic Aura"] = {
68479,
},
["Phase - Quest Zone-Specific 05"] = {
68480,
},
["Phase - Quest Zone-Specific 06"] = {
68481,
},
["Phase - Quest Zone-Specific 07"] = {
68482,
},
["Phase - Quest Zone-Specific 08"] = {
68483,
},
["Warchief's Revenge: Rope Ladder A"] = {
68488,
},
["Warchief's Revenge: Rope Ladder B"] = {
68489,
},
["Détruire les reliques profanées"] = {
68490,
},
["Invocation d'un assassin réprouvé"] = {
68491,
},
["Forcecast Summon Forsaken Assassin"] = {
68492,
},
["[ph] Exotic Perfume"] = {
68494,
},
["Bullet Aggro"] = {
68497,
},
["OOX Lift Off"] = {
68499,
},
["Back Door Job"] = {
68502,
},
["[ph] Exotic Cologne"] = {
68513,
},
["Anub'arak Scarab Achievement 25"] = {
68515,
},
["[DND] Summon Bunny"] = {
68516,
},
["Dominer le démon"] = {
68524,
},
["Charmer le seigneur Azrethoc"] = {
68525,
},
["Insensible au parfum"] = {
68529,
},
["Insensible à l'eau de Cologne"] = {
68530,
},
["Chapeau de sorcier miteux"] = {
68531,
},
["Dressed to Impress Credit Force Cast"] = {
68536,
},
["Dressed to Impress Credit"] = {
68537,
},
["Dressed to Impress Force Cast Aura"] = {
68543,
},
["Rugissement du seigneur Azrethoc"] = {
68545,
},
["Torche d'ombre"] = {
68548,
232504,
},
["Shadow Torch Effect"] = {
68549,
},
["Effacer véhicule de Dan"] = {
68550,
},
["Bouclier du vengeur de Dan"] = {
68551,
},
["Ride Karnum's Mount Aura"] = {
68553,
},
["Summon Karnum's Mount"] = {
68554,
},
["Tonneau placé"] = {
68555,
},
["Force Master Ride Karnum's Mount"] = {
68556,
},
["Ride Karnum's Mount"] = {
68557,
},
["Gilneas - Quest - Abomination Kill Me"] = {
68558,
},
["Gilneas - Horrid Abomination Explosion"] = {
68560,
},
["Generic Dummy  - (Infinite) - LAB"] = {
68561,
},
["Lancer la décoction"] = {
68564,
338147,
338148,
},
["Concoction Impact"] = {
68568,
},
["Siren Kill Credit"] = {
68570,
},
["Cosmetic - Green Radiation (Whole Body)"] = {
68571,
},
["Retour chez soi"] = {
68577,
199465,
199466,
},
["Force du seigle"] = {
68578,
},
["Karnum's Mount Bombing Aura"] = {
68579,
},
["Energy Jump 2"] = {
68583,
},
["Forcecast Energy Jump 2"] = {
68584,
},
["Explosion de géants des mers"] = {
68585,
},
["Parfum séducteur"] = {
68589,
68641,
},
["Égide de champion"] = {
68595,
386328,
},
["Gilneas - Quest - Save James"] = {
68596,
},
["Gilneas - Quest - Save Cynthia"] = {
68597,
},
["Gilneas - Quest - Save Ashley"] = {
68598,
},
["Vehicle Exit Dummy (Seat 2) - LAB"] = {
68599,
},
["Mettre K.-O. le machiniste"] = {
68600,
},
["Summon Arcane Detonation"] = {
68601,
},
["Arcane Detonation Aura"] = {
68603,
},
["Arcane Detonation Trigger"] = {
68606,
},
["Vaporisation de parfum séducteur"] = {
68607,
},
["[DND] Summon Love is in the Air Add"] = {
68610,
},
["Arcane Detonation Targetting"] = {
68612,
},
["Giclée d'eau de Cologne irrésistible concentrée"] = {
68614,
68934,
},
["Argent Raid - Spectator - Alliance Cheer"] = {
68616,
},
["Argent Raid - Spectator - Horde Cheer"] = {
68617,
},
["Malédiction des worgens"] = {
68630,
68631,
69123,
69587,
},
["Summon Personal Godfrey"] = {
68632,
},
["Summon Personal Krennan"] = {
68633,
},
["Summon Personal Greymane"] = {
68634,
},
["Forcecast Summon Personal Godfrey"] = {
68635,
},
["Forcecast Summon Personal Greymane"] = {
68636,
},
["Forcecast Summon Personal Krennan"] = {
68637,
},
["Worgen Intro Completion"] = {
68638,
68643,
},
["Forcecast Worgen Intro Completion"] = {
68639,
},
["Immune Shackle/Stun"] = {
68642,
},
["[DND] Love is in the Air Boss Validate Area"] = {
68644,
},
["Fusées d’appoint"] = {
68645,
69193,
159147,
165445,
269585,
287989,
1213208,
},
["Fire Puzzle Credit"] = {
68648,
},
["Frost Puzzle Credit"] = {
68649,
},
["Arcane Puzzle Credit"] = {
68650,
},
["Shadow Puzzle Credit"] = {
68651,
},
["See Quest Invis 1"] = {
68653,
69723,
69949,
73147,
75577,
77639,
77650,
77667,
78038,
78526,
78944,
78946,
79771,
80438,
80759,
80831,
80915,
81802,
82210,
82225,
83303,
83723,
83850,
84021,
84347,
84435,
84595,
84637,
84892,
84893,
85001,
85002,
85087,
86637,
88176,
88507,
88583,
89974,
92359,
92430,
92896,
97741,
98536,
98605,
98675,
99150,
100709,
102868,
102869,
103398,
103974,
104018,
104334,
105001,
105025,
105525,
106035,
106101,
107496,
109268,
113193,
119404,
},
["Montagne de viande mangée"] = {
68654,
},
["Force Player to Get Rid of Meat"] = {
68655,
},
["Secret of Azsharite Kill Credit"] = {
68656,
},
["Tir de lance-filet"] = {
68658,
},
["Zap Me"] = {
68661,
},
["Pistolet zappeur"] = {
68664,
},
["Déstabilisation"] = {
68665,
369631,
369632,
394644,
394648,
1219731,
1245292,
1264427,
1264431,
1265412,
1287717,
1292702,
},
["Forcecast Energized"] = {
68666,
},
["Décharge d'adrénaline"] = {
68667,
},
["Appel de renforts"] = {
68668,
111755,
111756,
154049,
156791,
158701,
167979,
167980,
192072,
192073,
196563,
239954,
242717,
287133,
332076,
1259635,
},
["Invocation d'un marteleur"] = {
68673,
68674,
68679,
},
["Invocation d'un chasse-vent"] = {
68675,
},
["Ordre de repli"] = {
68676,
},
["Invocation d'un commandant centaure"] = {
68677,
},
["Demander des soins"] = {
68680,
},
["Arcane Puzzle Credit Forcecast"] = {
68681,
},
["Appel des mastiffs d'attaque"] = {
68682,
},
["Frost Stone Aura"] = {
68688,
},
["Ride Jankie's Mount Aura"] = {
68689,
},
["Fire Stone Aura"] = {
68690,
},
["Shadow Stone Aura"] = {
68691,
},
["Invocation de la monture de Jankie"] = {
68693,
},
["Voir le portail de l’ombre"] = {
68694,
},
["Voir le portail de feu"] = {
68695,
},
["Voir le portail de givre"] = {
68696,
},
["Portail de givre"] = {
68697,
},
["Portail de feu"] = {
68698,
1301470,
},
["Force Master Ride Jankie's Mount"] = {
68700,
},
["Ride Jankie's Mount"] = {
68701,
},
["Vapeurs rémanentes"] = {
68704,
},
["Azsharite Experiment 01 Kill Credit"] = {
68705,
},
["Melkins' Dummy"] = {
68706,
},
["Forcecast Cataclysm I"] = {
68709,
69027,
},
["Minaturicifié"] = {
68710,
},
["Force Reaction Magram 4"] = {
68713,
},
["Force Reaction Magram Zone"] = {
68714,
},
["Force Reaction Magram 4 Zone"] = {
68715,
},
["Raffinerie"] = {
68719,
68722,
},
["Carrière"] = {
68720,
68723,
},
["Force Reaction Gelkis Zone"] = {
68724,
},
["Force Reaction Gelkis 4 Zone"] = {
68725,
},
["Chevaucher un rat"] = {
68726,
},
["Détaler"] = {
68728,
},
["Summon Centaur Aura"] = {
68729,
},
["Noyade"] = {
68730,
89662,
204773,
204774,
235866,
241362,
264427,
303200,
428171,
1295664,
1295665,
1295666,
1295667,
1295668,
},
["Rescue Drowning Victim Dummy"] = {
68731,
},
["Agogridon Kill Credit"] = {
68734,
},
["Sauver un veilleur qui se noie"] = {
68735,
},
["Sauver un milicien qui se noie"] = {
68736,
},
["Save Drowning Militia Effect"] = {
68737,
68738,
},
["Drowning Militia Dummy"] = {
68739,
},
["Drowning Vehicle Exit Dummy"] = {
68740,
68741,
},
["Interact Dummy"] = {
68742,
68743,
142439,
443158,
1259454,
},
["Fall to Death Portal"] = {
68744,
},
["De-Shrunk"] = {
68745,
},
["Piétinement de géant"] = {
68746,
144596,
388844,
388857,
469303,
1214690,
},
["Giant Forcecast"] = {
68747,
},
["Forcecast Unleashed Magic"] = {
68748,
},
["Quest Phase 05"] = {
68750,
},
["[PH] Love is in the Air Boss Perfume Periodic"] = {
68751,
},
["Sonnette"] = {
68752,
},
["Buzzer Forcecast"] = {
68765,
},
["Cerf-volant rohart"] = {
68767,
},
["Petit étalon blanc"] = {
68768,
},
["Petit raptor ivoire"] = {
68769,
},
["Death to Agogridon Complete"] = {
68770,
},
["Forger une lame gelée"] = {
68774,
},
["Vague glaciale"] = {
68778,
405412,
405415,
405416,
},
["Raptor Vocalization Helmet"] = {
68779,
},
["Visage gelé"] = {
68780,
68781,
},
["Forger une masse givre-née"] = {
68785,
},
["Invocation d'un Frappe-tonnerre recouvré"] = {
68787,
},
["Lancer de saronite"] = {
68788,
68789,
1261281,
1261282,
1261286,
1261292,
1261294,
1261295,
1261299,
1261335,
1262049,
1272183,
1272761,
1272776,
1278303,
},
["Roche en saronite"] = {
68792,
68794,
68795,
},
["Plaie de la magie"] = {
68793,
},
["Player Opens Raptor Cage"] = {
68796,
},
["Canalisation du garde-âme"] = {
68797,
},
["Giclée de parfum séducteur concentré"] = {
68798,
68927,
},
["Lancer du parfum"] = {
68799,
},
["Décompte du souffle profond"] = {
68800,
},
["Raptor Cage: Cue from Player"] = {
68801,
},
["Up, Up & Away!: Summon Sling Rocket - Character"] = {
68804,
},
["Fusée fronde"] = {
68805,
},
["Up, Up & Away!: Force Cast from Rocket Sling"] = {
68806,
},
["Bébé tigre spectral"] = {
68810,
132759,
},
["Up, Up & Away!: Force Cast from Sling Rocket"] = {
68813,
},
["Up, Up & Away!: Quest Accept"] = {
68815,
},
["Periodically Spew Blood from Mouth"] = {
68816,
},
["Up, Up & Away!: Summon Sling Rocket - Trade Prince Gallywix"] = {
68817,
},
["Up, Up & Away!: Force Cast from Trade Prince Gallywix"] = {
68819,
},
["Réaction en chaîne"] = {
68821,
195418,
195419,
278309,
278310,
},
["Cue from Rocket to Player"] = {
68822,
},
["Cue from Player to Raptors"] = {
68823,
},
["Orc Scout: Threat"] = {
68830,
},
["Soulguard Channel Beam02"] = {
68834,
},
["Totem incendiaire instable"] = {
68835,
},
["Cancel Player Vehicle Aura"] = {
68836,
},
["Impact de canalisation d'âme"] = {
68837,
},
["Warchief's Revenge: Rope Ladder A - Cover"] = {
68838,
},
["Corrompre l'âme"] = {
68839,
},
["Warchief's Revenge: Rope Ladder B - Cover"] = {
68840,
},
["Lancer de l'eau de Cologne"] = {
68841,
},
["Élémentaire instable libéré !"] = {
68842,
68880,
68901,
68919,
},
["Vindicte de feu instable"] = {
68843,
},
["Periodically Play Attack Anim"] = {
68845,
},
["Attirer l'âme corrompue"] = {
68846,
},
["Nova de feu instable"] = {
68847,
},
["Renversement étourdissant"] = {
68848,
318834,
412571,
412572,
412573,
456598,
459258,
464209,
464765,
1213820,
1226807,
1264166,
1276838,
1277454,
},
["Gruntinet postier"] = {
68850,
},
["Magasin du gruntinet"] = {
68851,
},
["Well of Souls Soul Visual"] = {
68855,
126262,
200521,
},
["Summon Mini Elemental - Fire"] = {
68856,
},
["Well of Souls Periodic Visual Effect"] = {
68857,
68859,
68860,
200522,
200523,
200524,
},
["Purple Banish Visual"] = {
68862,
},
["Recoudre"] = {
68864,
239197,
},
["Allumez cette bougie"] = {
68865,
},
["Tempête d'âme"] = {
68870,
68872,
68886,
68896,
68897,
68898,
68904,
68905,
68906,
68907,
68921,
68925,
69008,
},
["Ames gémissantes"] = {
68871,
68873,
68875,
68876,
68899,
68912,
236072,
236075,
242609,
},
["Totem guérisseur instable"] = {
68874,
},
["Summon Mini Elemental - Air"] = {
68877,
},
["Summon Mini Elemental - Water"] = {
68878,
},
["Vindicte d'eau instable"] = {
68879,
},
["Nova d'eau instable"] = {
68881,
},
["Réduire l'imbécile au silence"] = {
68884,
},
["Plaindre cet imbécile"] = {
68885,
},
["Invocation d'un Elfe de la nuit punk"] = {
68887,
},
["Totem de peau de pierre instable"] = {
68891,
},
["Punk maximum"] = {
68892,
},
["Summon Mini Elemental - Earth"] = {
68894,
},
["Vindicte de terre instable"] = {
68900,
},
["Nova de terre instable"] = {
68902,
},
["Faire suivre le cheval"] = {
68903,
},
["Rope in Horse"] = {
68908,
},
["Totem de courroux de l'air instable"] = {
68910,
},
["Summon Gurgll"] = {
68911,
},
["Vindicte d'air instable"] = {
68915,
},
["Mountain Horse Dummy"] = {
68916,
},
["Mountain Horse Credit"] = {
68917,
},
["Forcecast Player to Taunt Bulldozer"] = {
68918,
},
["Capturing The Unknown: See Invis Area Master"] = {
68920,
},
["Nova d'air instable"] = {
68922,
},
["Provoquer le Buldo"] = {
68923,
},
["Métamorphose du druide"] = {
68929,
},
["Progéniture d'Onyxia"] = {
68930,
},
["Druid Morph Periodic Trigger"] = {
68931,
68977,
},
["Totem de courroux de l'air"] = {
68933,
},
["It's A Town-In-A-Box: Town-In-A-Box Plunger - Effect 1"] = {
68935,
},
["Capturing The Unknown: Remove See Invis 2"] = {
68936,
},
["Capturing The Unknown: Remove See Invis 4"] = {
68937,
},
["It's A Town-In-A-Box: Town-In-A-Box Plunger - Cover"] = {
68938,
},
["Ames déchaînées"] = {
68939,
68967,
68979,
},
["Rope Channel"] = {
68940,
108102,
},
["Capturing The Unknown: Remove See Invis 3"] = {
68943,
},
["Bulldozer Exorcism Kill Credit"] = {
68944,
},
["Retour au camp"] = {
68945,
312372,
},
["Eau de Cologne irrésistible"] = {
68946,
68947,
},
["Vaporisation d’eau de Cologne irrésistible"] = {
68948,
},
["Cataclysm Forcecast"] = {
68954,
},
["Réaction instable"] = {
68957,
461763,
461766,
},
["Enflammer l'arme"] = {
68959,
68960,
124086,
124090,
},
["[DND] Lingering Fumes Targetting (starter)"] = {
68965,
},
["[DND] Love is in the Air Boss Trigger Vial Bunny"] = {
68966,
},
["Invocation d'un garde du repaire"] = {
68968,
},
["Argent Tournament Alliance Event Counter"] = {
68971,
},
["To The Cliffs: Quest Accept"] = {
68973,
},
["Chevaucher Bastia"] = {
68974,
73531,
},
["Acharnement"] = {
68975,
444767,
},
["Aberration"] = {
68976,
},
["Ecorcheur"] = {
68978,
},
["Hiver impitoyable"] = {
68981,
68983,
69780,
69781,
72259,
163326,
163327,
184637,
184639,
196770,
196771,
211793,
283559,
283560,
283561,
284349,
284352,
316794,
362542,
362543,
362545,
391934,
391946,
417338,
417350,
417411,
417416,
417419,
459189,
459190,
459191,
1233152,
1240264,
1240265,
1240266,
1243159,
},
["Déflagration fantôme"] = {
68982,
},
["Invocation d'un assemblage arcanique"] = {
68990,
109367,
},
["Sombre course"] = {
68992,
279042,
},
["Puits de lumière instable"] = {
68993,
},
["Ecorché vif"] = {
68995,
84560,
},
["Deux formes"] = {
68996,
},
["Chaos arcanique"] = {
68998,
371688,
384249,
398939,
398940,
398977,
406854,
406858,
406859,
406860,
406862,
406864,
406865,
},
["Argent Tournament Horde Event Counter"] = {
69000,
},
["Jeune dragonnet onyxien"] = {
69002,
69004,
69005,
69006,
},
["[DND] Argent Tournament - Event Controller - Alliance"] = {
69003,
},
["[DND] Argent Tournament - Event Controller - Horde"] = {
69007,
},
["Barrage explosif"] = {
69009,
69011,
69012,
69015,
69019,
69263,
79567,
79655,
432332,
432333,
432334,
432419,
433361,
1252410,
},
["Proche de la mort !"] = {
69010,
},
["Don't Go Into The Light!: Quest Complete"] = {
69013,
},
["Téléportation du cadavre"] = {
69016,
147534,
147536,
340847,
345378,
},
["Orbe explosif"] = {
69017,
219462,
219464,
240445,
249439,
},
["Don't Go Into The Light!: Summon Doc Zapnozzle"] = {
69018,
},
["Auto Grow + Speed Boost"] = {
69020,
},
["Coup de pied puissant"] = {
69021,
},
["Défibrillateur"] = {
69022,
},
["Ame réfléchie"] = {
69023,
69034,
69048,
69051,
},
["Déchets toxiques"] = {
69024,
70274,
83019,
315900,
315904,
316247,
316249,
316252,
316253,
},
["Eye of Frost Beam Dummy 02"] = {
69025,
},
["Eye of Frost Beam Dummy 03"] = {
69026,
},
["Confusion de la poursuite"] = {
69029,
},
["Recherche cible val'kyr"] = {
69030,
},
["Eye of Frost Beam Aura 01"] = {
69032,
},
["Eye of Frost Beam Aura 02"] = {
69033,
},
["Eye of Frost Beam Aura 03"] = {
69036,
},
["Invocation d'une val'kyr"] = {
69037,
71843,
71844,
84162,
},
["[DND] Love is in the Air Boss Trigger Vial Bunny B"] = {
69038,
},
["[DND] Holiday - Love is in the Air Boss - Bunny Lockdown"] = {
69039,
},
["Don't Go Into The Light!: Initial Placement Teleport"] = {
69040,
},
["Barrage de fusées"] = {
69041,
84763,
87226,
153251,
153253,
176624,
223431,
223432,
271731,
271732,
271734,
271737,
271763,
280154,
294103,
294111,
294112,
294128,
301517,
301526,
301532,
301549,
301550,
466421,
466434,
466437,
466438,
470977,
470978,
472867,
473277,
473279,
473550,
473553,
473556,
473557,
473558,
474052,
474064,
1216113,
1216416,
1216417,
1216455,
1216460,
1216525,
1216526,
1216531,
1216661,
1220490,
1286917,
},
["Le temps, c’est de l’argent"] = {
69042,
1225537,
1225540,
1225542,
},
["Don't Go Into The Light!: Despawn Doc Zapnozzle"] = {
69043,
},
["Dur en affaires"] = {
69044,
},
["La chimie pour une vie meilleure"] = {
69045,
},
["Hobgobelin de bât"] = {
69046,
77534,
},
["Déguisement d'ambassadrice"] = {
69054,
},
["Tranche-os"] = {
69055,
85736,
341127,
1301413,
1301416,
1301507,
1301508,
1301509,
},
["Voile de runes"] = {
69056,
},
["Cimetière de pointes d'os"] = {
69057,
73142,
},
["Éclair de givre-ombre"] = {
69058,
1294811,
1294815,
},
["Ami des Noiregueules"] = {
69059,
},
["Cancel Friend Aura"] = {
69064,
},
["Empalé"] = {
69065,
156743,
166765,
175020,
247394,
262285,
282772,
283073,
294571,
350940,
384260,
},
["Bouclier en os"] = {
69069,
69642,
91629,
91631,
140524,
140525,
},
["Tempête d'os"] = {
69075,
69076,
170775,
},
["Phase - Quest Zone-Specific 09"] = {
69077,
},
["Phase - Quest Zone-Specific 10"] = {
69078,
},
["Meet Me Up Top: Summon The Warchief"] = {
69079,
},
["Volée d'os"] = {
69080,
96871,
96874,
96875,
},
["Precious Cargo: Force Cast from Gyrochoppa"] = {
69081,
},
["Essence of Ice Removal"] = {
69084,
},
["Don't Go Into The Light!: Force Cast from Doc to Character"] = {
69085,
},
["Don't Go Into The Light!: Dummy from Character to Geargrinder Fajardo"] = {
69086,
},
["Sphère de glace"] = {
69090,
},
["Impulsion de glace"] = {
69091,
69092,
69099,
},
["Lancer le tonneau"] = {
69094,
76505,
121966,
121967,
122541,
130269,
329083,
434376,
448442,
1235366,
1235367,
1240344,
1240351,
},
["[DND] Argent Tournament - Event Controller Tirion - Alliance"] = {
69095,
},
["[DND] Argent Tournament - Event Controller Tirion - Horde"] = {
69096,
},
["[DND] Love is in the Air Boss Register Aggro"] = {
69097,
},
["[DND] Love is in the Air Boss Remove Aggro"] = {
69098,
},
["[DND] Love is in the Air Boss Trigger Add Spawn"] = {
69101,
},
["Invocation d'une sphère de glace"] = {
69103,
69104,
},
["Soul Horror Visual"] = {
69105,
69663,
},
["Killing Spree Aura"] = {
69106,
77546,
},
["Killing Spree Invis Aura"] = {
69107,
},
["Explosion de glace"] = {
69108,
},
["Ice Burst Target Search"] = {
69109,
69110,
},
["Greymane's Rescued Watchman Drown"] = {
69112,
},
["Flame Burst Trigger"] = {
69114,
},
["Idle .25 sec - Explode"] = {
69118,
},
["Idle .75 sec - Explode"] = {
69119,
69302,
},
["Idle 1 sec - Explode"] = {
69120,
71428,
},
["Idle .5 sec - Explode"] = {
69122,
69301,
},
["Ténèbres prenantes"] = {
69124,
},
["Chancre gazeux"] = {
69125,
69126,
69152,
69154,
69157,
69159,
69161,
69162,
69163,
69164,
},
["Froid du trône"] = {
69127,
},
["Soufflé"] = {
69129,
173032,
193219,
},
["Maladie de l'âme"] = {
69131,
},
["Atonie"] = {
69133,
81075,
138949,
181494,
181495,
243398,
248320,
265427,
287825,
326868,
},
["Barrière du Crépuscule"] = {
69135,
1237105,
1252788,
1266578,
1287957,
},
["Spiteful Apparition Visual"] = {
69136,
69658,
},
["See Quest Invis 2"] = {
69141,
69948,
73148,
75344,
77640,
77652,
77668,
78039,
79772,
81803,
82272,
83306,
83823,
83882,
84909,
85015,
87403,
88474,
88585,
89011,
92431,
92897,
94554,
97742,
98537,
98728,
99151,
100710,
102870,
103796,
103980,
104028,
104564,
105026,
106109,
106114,
106244,
106394,
106858,
107497,
108822,
108931,
110026,
113392,
127447,
165879,
196902,
},
["Invocation de Malicion"] = {
69143,
},
["Canalisation de la foudre"] = {
69149,
71043,
74742,
82872,
220594,
237593,
},
["Frost Breath Aura"] = {
69150,
},
["Choc énergique"] = {
69155,
},
["Achever la quête journalière de l'Œil du cyclone"] = {
69156,
},
["Achever la quête journalière de la vallée d'Alterac"] = {
69160,
69501,
},
["Inhalation de chancre"] = {
69165,
},
["Chancre inhalé"] = {
69166,
},
["Puissance impie"] = {
69167,
93686,
93730,
1250742,
},
["Frost Burst Aura"] = {
69170,
},
["Low Plague Blight Visual Cancel"] = {
69171,
},
["Marque du suzerain"] = {
69172,
69189,
69190,
},
["Reflection Window Beam Visual"] = {
69174,
},
["Tighten Cord 01"] = {
69177,
},
["Invocation de Kalecgos"] = {
69178,
98069,
98435,
98573,
99884,
},
["Pointes de glace"] = {
69184,
76876,
132980,
141416,
},
["Grappling Gun"] = {
69185,
},
["Curling Black Cord"] = {
69186,
},
["Armure à pointes de givre"] = {
69187,
},
["I am a Spear"] = {
69191,
},
["Explosion de fusée"] = {
69192,
},
["Force Player to Tighten Grapple Cable"] = {
69194,
},
["Chancre âcre"] = {
69195,
},
["In Stocks"] = {
69196,
143975,
163149,
},
["Raging Spirit Visual"] = {
69197,
69198,
},
["Ice Spikes Trigger"] = {
69199,
},
["Esprit déchaîné"] = {
69200,
69201,
},
["Lentille de congélation du Cryomatic 16"] = {
69202,
69230,
},
["Familier assoupi"] = {
69204,
69205,
79328,
184620,
},
["Rappel Up Building"] = {
69213,
69214,
69215,
},
["[DND] Holdiay - Love is in the Air - Boss - Table Appear"] = {
69216,
},
["Déverrouillage d'une cage du Crépuscule"] = {
69217,
},
["[DND] Holiday - Love is in the Air - Summon Table"] = {
69218,
},
["Twilight Prisoner: Dummy from Player"] = {
69219,
},
["Twilight Prisoner: Force Cast from Cage"] = {
69220,
},
["Invocation de reflets"] = {
69223,
},
["Force Player to Tower 01"] = {
69224,
},
["Force Player to Tower 02"] = {
69225,
},
["Force Player to Tower 03"] = {
69226,
},
["Déflagration glaciale"] = {
69232,
69233,
69238,
71376,
71377,
71380,
160085,
160089,
160090,
1271074,
},
["Camera Shake - Tremor"] = {
69235,
155371,
},
["Thrall Vision Aura 00"] = {
69236,
},
["Gaz abominable"] = {
69240,
69244,
69248,
71307,
72270,
72272,
72274,
72276,
212338,
282161,
318913,
318919,
323750,
},
["Hurlement de l'âme"] = {
69242,
},
["Création d'une grenade punk"] = {
69243,
},
["Gelée blanche"] = {
69245,
69246,
312839,
},
["Thrall Vision Teleport"] = {
69247,
},
["Tighten Cord 02"] = {
69249,
},
["Force Player to Launch Grapple Sequence"] = {
69250,
},
["Curse of the Worgen Master"] = {
69251,
},
["Explosion du givre"] = {
69252,
153618,
},
["Summon Sparkles"] = {
69253,
},
["Trajet en diligence"] = {
69254,
317513,
},
["Invocation d'un cheval des montagnes rapide"] = {
69255,
},
["Forcecast Summon Swift Mountain Horse"] = {
69256,
},
["Gilneas Test Telescope"] = {
69257,
},
["Forcecast Gilneas Telescope"] = {
69258,
},
["Thrall Vision Aura 02"] = {
69259,
},
["Thrall Vision Aura 01"] = {
69260,
},
["Forceitem Military Supplies"] = {
69261,
},
["Military Supplies Cover"] = {
69262,
},
["Armer les explosifs"] = {
69265,
},
["Summon Vision Vehicle"] = {
69266,
77379,
},
["Force Master Ride Bunny"] = {
69267,
77418,
},
["Strip Vision Auras"] = {
69268,
77405,
},
["Langue (gobelin)"] = {
69269,
},
["Langue (gilnéen)"] = {
69270,
},
["Thrall Vision Teleport Return"] = {
69271,
},
["Ready Parachute"] = {
69272,
},
["Marque de Frigecroc"] = {
69275,
},
["Spore gazeuse"] = {
69278,
69279,
},
["Cartouche de mortier"] = {
69280,
},
["Impact du mortier"] = {
69281,
},
["Banzaï !"] = {
69282,
},
["Don't Go Into The Light!: Master"] = {
69283,
},
["Rayon invisible"] = {
69289,
86341,
86424,
86822,
},
["Spores chancreuses"] = {
69290,
},
["Inoculé"] = {
69291,
81227,
},
["Player AI Cast Beam"] = {
69292,
},
["Sauter de la tour"] = {
69295,
},
["Caméra de l'invasion"] = {
69296,
69297,
},
["Annulation de la résistance au chancre"] = {
69298,
},
["Frozen Prison Shatter"] = {
69299,
},
["Rendre Lucius vulnérable"] = {
69300,
},
["Master Send Event 01"] = {
69306,
},
["Send Event 01"] = {
69307,
},
["Summon Grit"] = {
69309,
69598,
88384,
},
["Fusée de la Brigade gob"] = {
69310,
},
["Summon Patch"] = {
69311,
69596,
88382,
},
["Invocation de Triture"] = {
69312,
69597,
88383,
156846,
245677,
},
["Invocation de Volt"] = {
69313,
69595,
88380,
},
["Summon Ticker"] = {
69314,
69594,
88381,
},
["Mort dans un incendie"] = {
69315,
},
["Grit: Rifle Ready"] = {
69317,
88397,
},
["Grit: Rifle Unready"] = {
69318,
88396,
},
["Points de vie réduits de moitié"] = {
69319,
},
["Patch: Rifle Ready"] = {
69320,
88390,
},
["Patch: Rifle Unready"] = {
69321,
88389,
},
["Gob Squad: Rifle Hold"] = {
69322,
88403,
},
["Gob Squad: Rifle Unready"] = {
69323,
88402,
},
["Forme d'esprit"] = {
69324,
96568,
96642,
},
["Ravager"] = {
69325,
69326,
371034,
},
["Mounting"] = {
69328,
75935,
75943,
},
["Vole sur un coursier du vent"] = {
69329,
},
["Master Send Event 02"] = {
69331,
},
["Send Event 02"] = {
69332,
},
["Send Event 03"] = {
69333,
},
["Send Event 04"] = {
69334,
},
["Send Event 05"] = {
69335,
},
["Gob Squad Spell Override"] = {
69336,
},
["Master Send Event 03"] = {
69337,
},
["Master Send Event 04"] = {
69338,
},
["Master Send Event 05"] = {
69339,
},
["Invocation de l'esprit de l'aigle"] = {
69340,
},
["Canot de l’amour"] = {
69341,
227150,
227155,
394194,
},
["Send Event 06"] = {
69343,
},
["Master Send Event 06"] = {
69344,
},
["Thrall Channel"] = {
69345,
},
["Random Idle Trigger"] = {
69346,
88387,
},
["Puissance nécromantique"] = {
69347,
69753,
},
["\"Go For Cover\" Trigger"] = {
69348,
88400,
},
["\"Fall In\" Trigger"] = {
69349,
88404,
},
["Romantique"] = {
69352,
},
["À couvert !"] = {
69353,
88379,
1270561,
},
["Focalisation du feu !"] = {
69354,
88843,
},
["Tient une bombe"] = {
69356,
},
["Largage de bombe"] = {
69367,
69435,
180034,
180035,
180037,
180094,
184542,
184745,
184746,
194441,
271439,
274201,
282730,
282731,
286616,
286617,
},
["Grenade d'azsharite"] = {
69368,
88408,
},
["Canot de l’amour (invocation)"] = {
69371,
70846,
70863,
},
["Choix du trajet"] = {
69372,
},
["Tir de feu"] = {
69375,
88392,
},
["Bille de fumée"] = {
69376,
88385,
},
["Bénédiction des rois oubliés"] = {
69378,
72586,
},
["Random Agro Trigger"] = {
69379,
88388,
},
["Ticker Bomb Event Trigger"] = {
69380,
},
["Faveur de la Lumière"] = {
69382,
166781,
},
["Sombre faim"] = {
69383,
69384,
217138,
},
["Parchemin runique de robustesse"] = {
69385,
},
["Tambours des rois oubliés"] = {
69386,
},
["Tambours des fauves"] = {
69388,
78164,
},
["Invocation d'un esprit du loup"] = {
69390,
},
["Sombre bénédiction"] = {
69391,
76061,
150244,
150265,
},
["Tentacle vs. Grembul"] = {
69394,
},
["Drake onyxien"] = {
69395,
},
["Ride Tentacle A"] = {
69396,
},
["Déflagration incinératrice"] = {
69401,
69402,
70174,
70175,
202290,
233220,
254256,
270370,
423467,
},
["Ride Tentacle B"] = {
69407,
},
["Tentacle vs. Belindah"] = {
69408,
},
["Faucheur d'âme"] = {
69409,
69410,
},
["Attaquant naga"] = {
69411,
},
["Éclatement abyssal"] = {
69412,
1246803,
},
["Etrangleur"] = {
69413,
70569,
238066,
},
["Poussée de tentacule"] = {
69414,
84566,
},
["Tentacle Slam"] = {
69415,
},
["Pierre runique explosive"] = {
69417,
392393,
},
["Runestone Remains Aura"] = {
69418,
},
["Invocation d'un Frappe-tonnerre renforcé"] = {
69419,
},
["Spitelash Runestone Credit"] = {
69432,
},
["Ride Forsaekn Catapult"] = {
69434,
},
["Cœur d'Arkkoroc"] = {
69437,
},
["Échantillon de Satisfaction"] = {
69438,
},
["Carry Heart of Arkkoroc Cancel"] = {
69440,
},
["Vaporisation de parfum"] = {
69445,
},
["Chiot du magma"] = {
69452,
},
["Apaiser un esprit de la Terre"] = {
69453,
},
["Subjugation"] = {
69456,
77653,
248040,
254731,
310586,
311775,
311848,
330931,
330938,
330948,
1239762,
1255671,
1255672,
},
["Player Cast Tentacle Summon"] = {
69457,
},
["Invocation d'un tentacule"] = {
69459,
104972,
},
["Player Ride Tentacle"] = {
69460,
},
["Création d'une épine de perforation"] = {
69465,
105151,
},
["Drain de chaleur"] = {
69470,
69471,
},
["Impact d'épine de perforation"] = {
69481,
},
["Sombre rétribution"] = {
69482,
69483,
},
["Phase - Quest Zone-Specific 11"] = {
69484,
},
["Phase - Quest Zone-Specific 12"] = {
69485,
},
["Phase - Quest Zone-Specific 13"] = {
69486,
},
["Surchauffe"] = {
69487,
69488,
86633,
89502,
154950,
156103,
156106,
156859,
156888,
218228,
218229,
224586,
224588,
410683,
412636,
421455,
421515,
425372,
425382,
429280,
430677,
},
["Échantillon de chocolat"] = {
69489,
},
["Aura des ténèbres"] = {
69490,
69491,
71110,
93717,
93718,
93719,
},
["Cosmetic - Billowing Smoke Cloud"] = {
69494,
},
["Collecteur de breloques"] = {
69510,
},
["Breloque porte-bonheur"] = {
69511,
},
["Loaned Flying Mound Linked Aura (DND)"] = {
69512,
},
["Final Confrontation: Out of Bounds Exit Controller"] = {
69513,
},
["Invocation d'un mort-vivant"] = {
69516,
},
["Tentacle Entry Spell"] = {
69518,
},
["Saronite"] = {
69521,
},
["Summon Submerge Bunny"] = {
69522,
},
["Ride Submerge Bunny"] = {
69523,
},
["Submerge Bunny Phase - Alliance"] = {
69524,
},
["Trait de l'ombre surpuissant"] = {
69528,
},
["Offrande de Grom (Elfes de sang)"] = {
69530,
},
["Création d'un bracelet à breloques ravissantes"] = {
69531,
},
["Offrande d'Uther (draeneï)"] = {
69533,
},
["Invocation d'une monture"] = {
69534,
},
["Bébé griffon"] = {
69535,
},
["Bébé coursier du vent"] = {
69536,
},
["Combinaison de petit limon"] = {
69537,
69538,
},
["Tigre zipao"] = {
69539,
},
["Invocation d'un gros limon"] = {
69540,
},
["Moine pandaren"] = {
69541,
69800,
},
["Trigger Throw Pants"] = {
69542,
},
["Trigger Throw Shirt"] = {
69543,
},
["Trigger Throw Unmentionables"] = {
69544,
},
["Man Down Trigger"] = {
69546,
},
["Trigger Throw Water"] = {
69548,
},
["Teleport to Master"] = {
69550,
88378,
},
["Teleport to Master (Min Range)"] = {
69551,
},
["Combinaison de grand limon"] = {
69552,
69553,
},
["Gob Squad Master Heartbeat"] = {
69555,
88401,
},
["Despawn Trigger"] = {
69556,
88406,
128058,
},
["Despawn Trigger from Master"] = {
69557,
88405,
},
["Limon instable"] = {
69558,
},
["Vaporisation d'eau de Cologne"] = {
69563,
},
["Coup de pelle !"] = {
69572,
},
["Arc de cercle tranchant"] = {
69579,
},
["Chair pustuleuse"] = {
69581,
198547,
},
["Téléportation vers Valormok"] = {
69588,
},
["Invocation de l'image d'Andorel"] = {
69589,
},
["Force Player to Summon Andorel"] = {
69590,
},
["Jeter la lance"] = {
69592,
71466,
99978,
100002,
100031,
116685,
215194,
215195,
255309,
255310,
255311,
320143,
447266,
447270,
447272,
},
["Lancement de chemise"] = {
69593,
},
["Increase Spell Dam 222"] = {
69599,
},
["Lancement de pantalon"] = {
69600,
},
["Lancement de sous-vêtements"] = {
69601,
},
["Chancre"] = {
69603,
69604,
99982,
131650,
183569,
203172,
268446,
1311859,
1314352,
},
["Position gelée"] = {
69609,
},
["Large Ooze Buff Combine"] = {
69610,
69611,
69617,
},
["Surface to Surface Detonation"] = {
69612,
},
["Lancement d'eau"] = {
69614,
},
["Explosion du bombardement"] = {
69618,
196034,
},
["Fracas de rocher"] = {
69620,
},
["Goblin Shatter Cue"] = {
69621,
},
["Player Voluntarily Ejects From Craft"] = {
69623,
},
["Invocation d'un prêtre volant"] = {
69624,
},
["Goût du sang"] = {
69634,
73858,
124318,
124326,
159714,
206333,
213738,
340682,
372011,
372012,
384665,
1285598,
},
["Fire Extinguisher Aura"] = {
69635,
},
["Raging Ghoul Spawn"] = {
69636,
},
["Risen Witch Doctor Spawn"] = {
69639,
},
["Gryphon/Wyvern Pet - Mounting Check Aura"] = {
69641,
1310138,
1310261,
1310294,
},
["Unstable Ooze Trigger"] = {
69644,
},
["Résolution désespérée"] = {
69647,
},
["Revendiquer la propriété du bien immobilier de la Plage"] = {
69648,
},
["Water Splash (Self)"] = {
69657,
188229,
},
["Evocation (Visual Only)"] = {
69659,
377714,
},
["Poix ardente"] = {
69660,
70374,
70383,
70397,
70403,
71030,
71335,
71339,
122259,
148181,
148184,
148208,
155426,
191678,
191684,
191687,
205420,
206280,
206281,
206307,
206350,
206376,
215944,
215985,
266279,
266280,
266281,
377824,
377825,
1259257,
},
["Force Player to Summon Labgoblin"] = {
69661,
},
["Linge d'Aquanos"] = {
69664,
},
["Déguisement de Saccage-Soleil"] = {
69672,
70973,
70974,
},
["Déguisement du Concordat argenté"] = {
69673,
70971,
70972,
},
["Infection mutée"] = {
69674,
69706,
70003,
70004,
70005,
70006,
70090,
},
["Cosmetic - Alpha State 50%"] = {
69676,
},
["Mini K.T."] = {
69677,
},
["Artillerie à roquettes"] = {
69678,
69679,
70609,
71371,
},
["Mini trait de givre"] = {
69681,
},
["Lil' K.T. Focus"] = {
69682,
},
["Lil' K.T. Passive"] = {
69683,
},
["Phase Shift 1: Forlorn Ridge"] = {
69684,
},
["Forcecast Phase Shift 1: Forlorn Ridge"] = {
69685,
},
["Rope"] = {
69701,
69702,
},
["Babysitting de raptors"] = {
69704,
},
["En dessous de zéro"] = {
69705,
},
["Unleash the Raptor"] = {
69707,
},
["Increase Spell Dam 250"] = {
69709,
},
["Mulgore Quilboar Cage Invisibility Cancel"] = {
69721,
},
["Create Ancient Dragonforged Blades"] = {
69722,
},
["Lich Pet Aura OnKill"] = {
69731,
},
["Lich Pet Aura"] = {
69732,
},
["Soins cautérisants"] = {
69733,
69734,
284973,
285026,
},
["Lich Pet OnSummon"] = {
69735,
},
["Lich Pet Aura Remove"] = {
69736,
},
["Shiny Shard of the Scale - Equip Effect"] = {
69739,
},
["GSB"] = {
69743,
},
["Générateur de champ de camouflage"] = {
69744,
135158,
},
["General Trigger 2 to Vehicle"] = {
69745,
},
["General Trigger 1 From Passenger 2"] = {
69748,
},
["Shiny Shard of the Scale Heal Targeter"] = {
69749,
},
["Limon rayonnant faible"] = {
69750,
69751,
},
["See Quest Invis 3"] = {
69752,
69915,
73205,
75334,
77669,
77698,
77933,
78040,
82335,
83906,
85077,
88514,
88653,
88703,
90907,
92479,
92901,
97743,
100467,
100711,
102871,
103797,
104161,
104565,
105095,
105110,
106110,
106278,
106622,
107833,
108823,
110052,
113700,
127450,
173258,
},
["Purified Shard of the Scale Heal Targeter"] = {
69754,
},
["Purified Shard of the Scale - Equip Effect"] = {
69755,
},
["War Harness"] = {
69756,
146989,
},
["Ecusson de mérite des Fils de Hodir"] = {
69757,
},
["Limon rayonnant"] = {
69760,
69761,
},
["Magie débridée"] = {
69762,
},
["Etourdissement rompu"] = {
69763,
69764,
69765,
70200,
},
["Invocation d’un mur de glace"] = {
69767,
69768,
},
["Création d'un feu d'artifice violet perpétuel"] = {
69773,
},
["Création d'une idole d'ogre sculptée"] = {
69777,
},
["Flots de limon"] = {
69782,
69783,
69785,
69788,
69789,
69796,
69797,
69798,
69799,
69801,
69802,
},
["Détruire le mur"] = {
69784,
70224,
70225,
137517,
},
["Southern Rocketway Exchange to Goblin City Taxi Spell"] = {
69791,
},
["Force Player Ride Submerge Bunny"] = {
69792,
},
["Force Cast Ride Gyrocopter"] = {
69793,
},
["Summon Gyrocopter"] = {
69794,
92676,
93054,
},
["Déclencheur de Flots de limon"] = {
69795,
},
["Twilight Dragon Trigger"] = {
69803,
},
["Forcecast Twilight Dragon Trigger"] = {
69804,
},
["Etendard de bataille du Brise-ciel"] = {
69808,
},
["Etendard de bataille kor'kron"] = {
69809,
141394,
},
["Invocation de l'étendard de bataille du Brise-ciel"] = {
69810,
},
["Invocation de l'étendard de bataille kor'kron"] = {
69811,
},
["Mort ?"] = {
69812,
},
["Gas Fighter: Gas Stream"] = {
69813,
},
["Forcecast Fall to Death Port"] = {
69814,
},
["Invocation d'une goule effrénée"] = {
69817,
69818,
},
["Invocation : kodo marche-soleil"] = {
69820,
},
["Gas Fighter: Gas Hose"] = {
69821,
},
["Annuler Feindre la mort"] = {
69825,
312781,
},
["Invocation : grand kodo marche-soleil"] = {
69826,
},
["Embuscade du Totem-Sinistre !"] = {
69827,
69834,
},
["Clone (salles des Reflets)"] = {
69828,
69837,
},
["Explosion de limon instable"] = {
69832,
69833,
69839,
},
["Invocation d'une abomination chancelante"] = {
69835,
},
["Invocation d'un féticheur ressuscité"] = {
69836,
},
["Reforger Quel'Delar"] = {
69838,
},
["Invocation d'une explosion de limon instable"] = {
69840,
},
["Souffle de givrefeu"] = {
69841,
150101,
150102,
284911,
},
["Halls of Reflection Targeting"] = {
69843,
},
["Vertex Color Bright Red"] = {
69844,
},
["Kalecgos to Kalec Transform"] = {
69852,
234026,
},
["Malicion Kill Credit"] = {
69853,
},
["Invocation d'un crocilisque des marais"] = {
69854,
},
["Soigner le montagnard blessé"] = {
69855,
},
["Provoquer Arthas"] = {
69857,
},
["Koroth's Banner Swiped"] = {
69858,
},
["Crucible of Souls Visual"] = {
69859,
},
["Halls of Reflection Ghost Visual"] = {
69861,
},
["Appât à ombres"] = {
69862,
},
["Sous les ombres menaçantes"] = {
69863,
},
["Floraison des Tarides"] = {
69867,
},
["Ride Vehicle [TEST]"] = {
69870,
},
["Flot de peste"] = {
69871,
},
["Forcecast Shadow Summoning"] = {
69872,
},
["Cosmetic - Combat Attack 1H (Impact)"] = {
69873,
},
["Reclaimed"] = {
69874,
},
["Warbringer NPC Appearance - Orgrimmar"] = {
69875,
},
["Greater Invis"] = {
69876,
69918,
},
["Alliance Brigadier General Transform (Stormwind)"] = {
69877,
},
["Summon Vine"] = {
69878,
},
["Summon Weeping Soul Missile"] = {
69881,
},
["Consommer l'Ombre"] = {
69883,
},
["Consume Shadow Aura"] = {
69884,
},
["Amolli"] = {
69885,
1221402,
},
["Saut vers l'unité"] = {
69886,
82435,
},
["Cancel Frost Credit Application"] = {
69888,
},
["Copy Weapon (No Threat)"] = {
69891,
69893,
153698,
},
["Copy Off-hand Weapon (No Threat)"] = {
69892,
},
["Copy Offhand Weapon (No Threat)"] = {
69896,
},
["Lancer d'artéfact inestimable"] = {
69897,
104959,
},
["Reflet de sort"] = {
69901,
},
["Canalisation de chaîne des Arcanes"] = {
69907,
},
["Suicide (No Log) - Halls of Reflection"] = {
69908,
},
["Trempe de Quel'Delar"] = {
69922,
},
["Nonsense Trigger"] = {
69928,
88391,
},
["Courant spirituel"] = {
69929,
},
["Frappe maléfique"] = {
69933,
},
["Forcecast Nonsense Trigger"] = {
69935,
},
["Visuel d'image miroir"] = {
69940,
},
["Phase Normal + Dungeon Encounter 1"] = {
69942,
108333,
},
["Forcecast Summon Gurgll"] = {
69943,
},
["Create Gob Squad Flare"] = {
69944,
},
["Forcecast Gob Squad Flare"] = {
69945,
},
["Invocation d'un gyrocoptère militaire"] = {
69946,
},
["Invocation d'un rochelin de basalte"] = {
69947,
},
["Forcecast Ruins of Nordressa Invs Update"] = {
69950,
},
["Battement de cœur d'assistant arcanique"] = {
69951,
},
["Voir le portail de la tour"] = {
69952,
93380,
},
["Portail de la tour"] = {
69953,
},
["Ouverture d'un portail de mage"] = {
69954,
},
["Despawn Weeking Souls"] = {
69955,
},
["Rapporter Quel'Delar trempée"] = {
69956,
},
["Glyphe de frappe du Fléau"] = {
69961,
},
["Invocation de Quel'Dalar maléfique"] = {
69966,
},
["Necessary Roughness: Summon Steamwheedle Shark 000"] = {
69971,
},
["Necessary Roughness: Summon Steamwheedle Shark 001"] = {
69976,
},
["Necessary Roughness: Summon Steamwheedle Shark 002"] = {
69977,
},
["Necessary Roughness: Summon Steamwheedle Shark 003"] = {
69978,
},
["Necessary Roughness: Summon Steamwheedle Shark 004"] = {
69979,
},
["Necessary Roughness: Summon Steamwheedle Shark 005"] = {
69980,
},
["Necessary Roughness: Summon Steamwheedle Shark 006"] = {
69981,
},
["Necessary Roughness: Summon Steamwheedle Shark 007"] = {
69982,
},
["Necessary Roughness: Despawn Summoned Steamwheedle Sharks"] = {
69987,
},
["Fourth and Goal: Deathwing Sound 4"] = {
69988,
},
["Necessary Roughness: On Quest Aura"] = {
69990,
},
["Trolling for Information: Troll Trigger Aura"] = {
69991,
},
["Lancer la bomballe"] = {
69992,
69993,
},
["Illuminés"] = {
69994,
},
["Trolling for Information: Frostmane Soothsayer Speech Trigger"] = {
69995,
},
["Parchemin runique d'illumination"] = {
69996,
},
["Green Abomination Hittin' Ya Proc"] = {
70001,
},
["Green Abomination Hittin' Ya Effect"] = {
70002,
},
["Soothsayer Kill Credit SE"] = {
70007,
},
["Soothsayer Kill Credit SW"] = {
70008,
},
["Soothsayer Kill Credit W"] = {
70009,
},
["Give Confiscated Arms"] = {
70011,
},
["Racheté"] = {
70012,
290792,
},
["Ordres de Quel'Delar"] = {
70013,
},
["Necessary Roughness: Summon Bilgewater Buccaneer"] = {
70015,
},
["Tir de la canonnière"] = {
70017,
70021,
70246,
110254,
110255,
},
["Scale the Hill"] = {
70018,
70019,
70020,
70024,
70025,
70026,
},
["Frost Bomb Targeting Visual"] = {
70022,
},
["Lame requin"] = {
70027,
},
["Pack Your Bags - Quest Complete"] = {
70032,
},
["Pack Your Bags: Summon Milo's Gyrocopter"] = {
70035,
},
["À bord du gyrocoptère de Milo"] = {
70036,
},
["Grand War Harness"] = {
70038,
},
["See Coldridge Tunnel Rocks - See Quest Invis 1"] = {
70042,
},
["See Milo Geartwinge - See Quest Invis 2"] = {
70044,
},
["Milo Geartwinge Invisibility - Quest Invis 2"] = {
70045,
},
["A Trip to Ironforge - Quest Complete"] = {
70046,
},
["Follow That Gyro-Copter - Quest Start"] = {
70047,
},
["[DND] Lich Pet"] = {
70049,
70050,
},
["Taper dans la bomballe"] = {
70051,
70052,
},
["Ressusciter un champion"] = {
70053,
},
["Faction ID: Horde"] = {
70056,
70059,
70060,
},
["Faction ID: Alliance"] = {
70057,
70058,
70061,
},
["Fourth And Goal: Signal Back to Shredder"] = {
70062,
},
["Fureur de Deuillegivre"] = {
70063,
72350,
72351,
},
["Bramble Kill"] = {
70064,
},
["Bramblescar Growth Summon"] = {
70066,
},
["Ooze Flood Periodic Trigger"] = {
70069,
},
["Trolling for Information: Quest Complete"] = {
70071,
},
["Trolling for Information: Quest Start"] = {
70072,
},
["Vaporisation chimique"] = {
70074,
227376,
},
["Fourth and Goal: Summon Bilgewater Buccaneer"] = {
70075,
},
["Caresse de mort"] = {
70078,
285213,
288415,
},
["Ooze Flood Periodic Trigger Cancel"] = {
70079,
},
["Cyclone de feu"] = {
70085,
87508,
237591,
428986,
},
["Fourth and Goal: Cat's Mark Aura & Invis"] = {
70086,
},
["SetHealth (100%)"] = {
70088,
},
["Non-mort"] = {
70089,
444633,
444634,
},
["Fire Cyclone Effect"] = {
70091,
},
["Slave Trigger"] = {
70098,
},
["Slave Trigger Aura"] = {
70099,
},
["Slave Formation Trigger"] = {
70100,
},
["Fire Cyclone Summon"] = {
70101,
},
["Fire Cyclone Fear"] = {
70102,
},
["Téléportation vers le vaisseau ennemi"] = {
70104,
},
["Phase - Quest Zone-Specific 05 - BS"] = {
70105,
},
["Transi jusqu'aux os"] = {
70106,
137085,
144216,
},
["Froid envahissant"] = {
70107,
70109,
370898,
381773,
431145,
1258437,
1283767,
},
["Acid Ground Cloud Visual (Purple)"] = {
70108,
},
["Baiser de la Maîtresse Effet de script"] = {
70110,
},
["Dusty Aura"] = {
70111,
},
["Permanent Feign Death (On Fire)"] = {
70112,
},
["Sprint - No Visual"] = {
70113,
314103,
},
["Threat (5k) - player only"] = {
70114,
79246,
},
["1% Threat Aura"] = {
70115,
74500,
79233,
},
["Poigne glaciale"] = {
70117,
70122,
160332,
},
["Vérification ABS"] = {
70119,
},
["Sur le pont du Brise-ciel"] = {
70120,
},
["Sur le pont du Marteau d'Orgrim"] = {
70121,
},
["Froid cinglant"] = {
70123,
343101,
},
["Chasse à la girafe"] = {
70124,
},
["Guide de givre"] = {
70126,
92307,
},
["Rafale mystique"] = {
70127,
70128,
},
["Chasser la proie"] = {
70129,
334610,
383693,
},
["Blizzard surpuissant"] = {
70130,
70131,
70132,
},
["Lame empoisonnée"] = {
70133,
164460,
412235,
412236,
412240,
412245,
451758,
1239775,
},
["Vehicle Test"] = {
70143,
},
["Class Credit Effect"] = {
70146,
},
["Dun Morogh - Coldridge Valley - Class Credit Periodic"] = {
70147,
},
["Dun Morogh - Coldridge Valley - Class Credit Forcecast"] = {
70148,
},
["Player Opens Bristleback Cage"] = {
70149,
},
["Throw Torch (Attack 1H)"] = {
70152,
124200,
},
["Sanglier de guerre de monte"] = {
70154,
},
["Souffler dans le cor du défi"] = {
70155,
},
["Summon Bristleback Arsonist"] = {
70156,
},
["Bouteille verte"] = {
70158,
71630,
71702,
71826,
},
["Bouteille orange"] = {
70160,
71627,
71703,
71827,
},
["Jeter la hache"] = {
70161,
159318,
237870,
237879,
237880,
237881,
237882,
237886,
244206,
252324,
262152,
262153,
},
["DÉFENSE MINEURE"] = {
70163,
},
["Invocation d'un sanglier d'assaut dos-hirsute"] = {
70165,
},
["Mur protecteur impénétrable"] = {
70166,
},
["Force Player to Summon Boar"] = {
70167,
},
["Projection de vomi"] = {
70169,
70176,
},
["[DND] Dustfall"] = {
70179,
},
["Friendly NPC Defensive Spell"] = {
70187,
},
["Analyse d'air parfumé"] = {
70192,
},
["Changement de phase de Quel'Delar"] = {
70193,
},
["Lien des ténèbres"] = {
70194,
139358,
183194,
},
["[PH] Portable Hole"] = {
70195,
},
["Lance de perforation"] = {
70196,
71443,
122220,
122224,
126415,
},
["447: Force Cast Overloaded Generator Master"] = {
70197,
},
["447: Summon Overloaded Generator"] = {
70198,
},
["Retraite aveuglante"] = {
70199,
},
["Est une val'kyr"] = {
70203,
},
["Tame Boar"] = {
70214,
},
["Ballonnement gazeux"] = {
70215,
70672,
},
["Tame Boar Trigger"] = {
70216,
},
["Tame Boar Stun"] = {
70217,
},
["Filet à sanglier"] = {
70218,
},
["Ciblage en mêlée"] = {
70219,
70222,
70294,
70295,
},
["447: Despawn Overloaded Generator"] = {
70220,
},
["Invocation d'un sanglier Tranchecrin"] = {
70221,
},
["447: Overloaded Generator Master"] = {
70223,
},
["447: Overloaded Generator Visual"] = {
70226,
},
["Sang surpuissant"] = {
70227,
70232,
70304,
70320,
70711,
141484,
141504,
148938,
148940,
},
["Parfum « VICTOIRE »"] = {
70233,
},
["Parfum « Enchanteresse »"] = {
70234,
},
["Parfum « Eternel »"] = {
70235,
},
["447: Stove Leak Visual"] = {
70236,
},
["447: Force Cast Stove Leak Master"] = {
70238,
},
["447: Stove Leak Master"] = {
70239,
},
["447: Despawn Stove Leak"] = {
70240,
},
["447: Summon Stove Leak"] = {
70241,
},
["Eau de Cologne « Bravade »"] = {
70242,
},
["Eau de Cologne « VIGUEUR »"] = {
70243,
},
["Eau de Cologne « Sorcellerie »"] = {
70244,
},
["447: Force Cast Smoldering Precast Bed Master"] = {
70245,
},
["447: Smoldering Bed Master"] = {
70247,
},
["447: Despawn Smoldering Bed"] = {
70248,
},
["447: Summon Smoldering Bed"] = {
70249,
},
["447: Smoldering Bed Visual"] = {
70250,
},
["447: Smoldering Bed Precast Master"] = {
70251,
},
["447: Summon Gasbot"] = {
70252,
},
["447: AICast Gasbot Master"] = {
70253,
},
["447: Gasbot Master"] = {
70254,
},
["447: Despawn Gasbot"] = {
70255,
},
["447: Gasbot Gas Stream"] = {
70256,
},
["447: Gasbot Explosion"] = {
70259,
},
["447: Gasbot Scriptcast to Character"] = {
70260,
},
["Validation"] = {
70261,
70364,
70505,
73301,
73328,
73329,
},
["447: Explosion + Fire"] = {
70262,
},
["Capture du drapeau"] = {
70263,
70365,
70506,
401576,
},
["Thalorien Dawnseeker Credit"] = {
70265,
},
["Provocation des goules envahisseuses"] = {
70266,
},
["Provoquer les écumeurs de cryptes"] = {
70267,
},
["447: Claims Adjuster Quest Invis 1"] = {
70268,
},
["Occultation de Tordboulon"] = {
70287,
},
["Level Up Effect - Red"] = {
70288,
},
["Crown Thug Repel Trap"] = {
70289,
},
["Crown Thug Repel Call"] = {
70290,
},
["Givrelame"] = {
70291,
70305,
70306,
71323,
71325,
},
["Frappe glaciaire"] = {
70292,
71316,
},
["Orb Controller - Activate"] = {
70293,
},
["Repéré !"] = {
70296,
70344,
70355,
138857,
138954,
139809,
168455,
201935,
213044,
225488,
241829,
264786,
264798,
271247,
273372,
335900,
335970,
352160,
353109,
353229,
353480,
370823,
424061,
441129,
},
["Défense du point"] = {
70297,
73321,
350088,
},
["Whirlwind Visual (Quel'Delar)"] = {
70300,
},
["Invocation d'un membre de l'Alliance"] = {
70301,
},
["Poussière aveuglante"] = {
70302,
127952,
353202,
},
["Attaquez-moi"] = {
70303,
73317,
136040,
146539,
150425,
183507,
211013,
234280,
240004,
247133,
319546,
404519,
447441,
},
["Summon 4 Alliance"] = {
70307,
},
["Transformation de la créature mutée"] = {
70308,
70311,
70402,
70405,
71503,
},
["Lancer tranchant"] = {
70309,
174500,
204201,
204207,
204209,
214433,
},
["Horde Defense Credit"] = {
70310,
},
["Recapturing"] = {
70312,
70315,
},
["Cage cérébrale"] = {
70313,
},
["S'en aller"] = {
70314,
73316,
},
["Life Savings: Hand Over the Keys"] = {
70318,
},
["Life Savings: Force Cast Summon the Hot Rod"] = {
70319,
},
["Life Savings: Summon the Hot Rod"] = {
70321,
},
["Life Savings: Hot Rod Skid"] = {
70325,
},
["Life Savings: Hot Rod - Knockback Trigger"] = {
70329,
},
["Life Savings: Hot Rod - Knockback"] = {
70330,
},
["Peste nécrotique"] = {
70337,
70338,
},
["Friendly Boss Damage Mod"] = {
70339,
},
["Fureur du lion"] = {
70340,
},
["Flaque de gelée"] = {
70341,
70342,
70343,
70346,
160343,
160348,
221115,
221116,
221119,
221121,
331083,
},
["Cumuleur de croissance"] = {
70345,
91861,
94639,
117550,
117554,
119937,
143463,
},
["Fusées d'appoint utilisables"] = {
70348,
},
["Invocation d'un tonneau"] = {
70349,
122167,
},
["Transport de tonneau"] = {
70350,
109137,
329088,
1235262,
1241997,
},
["Expérience instable"] = {
70351,
},
["Variable limoneuse"] = {
70352,
},
["Variable gazeuse"] = {
70353,
},
["Rescue Enslaved Villager"] = {
70354,
},
["Fire Spit Effect"] = {
70357,
},
["Invocation de goules besogneuses"] = {
70358,
},
["Summon Drudge Ghouls Effect"] = {
70359,
},
["Mangez le limon"] = {
70360,
},
["Forge de Mograine"] = {
70366,
},
["Flamme de forge bleue"] = {
70367,
},
["Underwater Walking Effect"] = {
70368,
},
["Invocation d'une horreur titubante"] = {
70372,
},
["Abomination Vehicle Power Drain"] = {
70385,
},
["Life Savings: Rope Ladder - Cover"] = {
70389,
},
["Life Savings: Rope Ladder"] = {
70390,
},
["Flétrissure noire"] = {
70392,
},
["Entaille de la goule"] = {
70396,
},
["Corruption de l'implorateur de l'enfer"] = {
70401,
70424,
},
["Ruban de Bijou"] = {
70404,
72968,
},
["Gates of Mulgore Kill Credit"] = {
70406,
},
["Métamorphose : araignée"] = {
70410,
72106,
},
["Vue d'aigle"] = {
70411,
},
["Fusée céleste"] = {
70413,
},
["Transform Invisible"] = {
70414,
},
["Cosmetic - Flame Patch 0.5 (WhileDead)"] = {
70415,
},
["The New You: Create Shiny Bling Cover"] = {
70417,
},
["Ciblage à distance"] = {
70418,
70419,
},
["Création de l'esprit du Tauren"] = {
70420,
},
["Malédiction vampirique"] = {
70423,
},
["Rampant cauchemardesque"] = {
70427,
},
["Masse de sang"] = {
70432,
},
["Frappe impie"] = {
70437,
},
["Mutated Transformation Raid Whisper"] = {
70438,
},
["Adder Subtraction: Create Enervated Adder Cover"] = {
70441,
},
["Création d'un aspic affaibli"] = {
70442,
},
["Teleport Players on Reset"] = {
70446,
71284,
},
["Adhésif de limon volatil"] = {
70447,
},
["Ruée du vampire"] = {
70449,
},
["Lancer de givre"] = {
70452,
},
["Ooze Eruption Linked Aura"] = {
70453,
},
["The New You: Create Cool Shades Cover"] = {
70454,
},
["The New You: Create Hip New Outfit Cover"] = {
70455,
},
["Ooze Eruption Search Periodic"] = {
70457,
},
["Graines apaisantes"] = {
70458,
},
["Ooze Eruption Search Effect"] = {
70459,
},
["Flots de flammes froides"] = {
70460,
99286,
},
["Coldflame Trap"] = {
70461,
},
["Cosmetic - Owlkin Frenzy"] = {
70462,
},
["Salve de javelots de glace"] = {
70464,
},
["Rayon de lumière du Puits de soleil"] = {
70466,
},
["Mograine Forge Beam"] = {
70471,
},
["A Bazillion Macaroons?!: Fiery Boulder"] = {
70472,
},
["A Bazillion Macaroons?!: Summon Fiery Boulder Caster"] = {
70473,
},
["Sunwell Light Ray Aura"] = {
70474,
},
["Essaim d'insectes géants"] = {
70475,
},
["Rites funéraires"] = {
70476,
},
["Purification de Quel'Delar"] = {
70477,
70548,
},
["Kaja’Cola"] = {
70478,
70483,
165312,
165334,
201134,
462426,
466393,
466394,
466396,
},
["Libération de l'esprit"] = {
70479,
70480,
70481,
70482,
},
["Invocation d'insectes pestiférés"] = {
70484,
},
["Bondir vers un emplacement aléatoire"] = {
70485,
},
["Kaja'Cola: Toss Empty"] = {
70486,
},
["Sacred Shield Visual"] = {
70491,
},
["Éruption de limon"] = {
70492,
},
["Courroux de Quel'Delar"] = {
70493,
},
["Cosmetic - Explosion, Shadow"] = {
70494,
74348,
},
["Summon Vile Spirits Effect"] = {
70497,
70499,
},
["Esprits vils"] = {
70498,
},
["Summon Vile Spirits Visual Periodic"] = {
70500,
},
["Vile Spirit Move Target Search"] = {
70501,
},
["Vile Spirit Damage Target Search"] = {
70502,
70534,
},
["Aura du Tranchant de l'ombre"] = {
70504,
},
["Summon Shadow's Edge Bunny"] = {
70508,
},
["Explosion bleue"] = {
70509,
296209,
},
["Conséquences gelées"] = {
70518,
},
["Frozen Aftermath 2"] = {
70520,
},
["Vertige de Sombrelune"] = {
70523,
},
["Appel de Jaina"] = {
70525,
70527,
70623,
},
["Summon Axe Bunny"] = {
70526,
},
["Maîtrise de l'invocation de la hache"] = {
70528,
},
["Invocation de la hache Tranchant de l'ombre"] = {
70529,
},
["Volatile Ooze Beam Protection"] = {
70530,
},
["Summon Bloodhilt's Mount"] = {
70531,
},
["Summon Bloodhilt's Vanguard (Front)"] = {
70532,
},
["Summon Bloodhilt's Vanguard (Rear)"] = {
70533,
},
["Alerte des esprits"] = {
70536,
70545,
70546,
70547,
},
["Evitement de Récupération"] = {
70538,
},
["Limon régurgité"] = {
70539,
},
["Prison glaciale"] = {
70540,
383075,
383149,
},
["Infester"] = {
70541,
170139,
170155,
170156,
170193,
170194,
170195,
191639,
},
["Entaille mutée"] = {
70542,
},
["Empreintes fleuries"] = {
70544,
},
["Jambières de la mort tissée"] = {
70550,
},
["Bottes du givre mortel"] = {
70551,
},
["Jambières en tisse-lumière"] = {
70552,
},
["Sandales de consécration"] = {
70553,
},
["Jambards de la nature déchaînée"] = {
70554,
},
["Bottes cénariennes bénies"] = {
70555,
},
["Jambières lame-nées"] = {
70556,
},
["Souliers de la mort imminente"] = {
70557,
},
["Jambières infusées d'éclairs"] = {
70558,
},
["Bottes d'âmeterre"] = {
70559,
},
["Garde-jambes brise-os draconiques"] = {
70560,
},
["Bottines solides comme le roc"] = {
70561,
},
["Cuissards en acier pur"] = {
70562,
},
["Protecteurs de vie"] = {
70563,
},
["Cuissards de la mort douloureuse"] = {
70565,
},
["Broyeurs d'os gelés en enfer"] = {
70566,
},
["Piliers de puissance"] = {
70567,
},
["Bottes du soulèvement majestueux"] = {
70568,
},
["Force Player to Summon Wolf"] = {
70570,
},
["Holy Zone Visual"] = {
70571,
},
["Poigne d'agonie"] = {
70572,
},
["Cœur en sucre"] = {
70574,
70575,
70576,
70577,
70578,
70579,
70580,
70581,
},
["Etourdissement du roi-liche"] = {
70583,
},
["Throw Event"] = {
70585,
70587,
},
["Lancer Quel'Delar"] = {
70586,
70700,
},
["Lich King Repel Hammer"] = {
70590,
},
["Balafre du Cauchemar"] = {
70593,
},
["Éclair de froid de la mort"] = {
70594,
70599,
},
["Lancer de Vengeance de la Lumière"] = {
70595,
},
["Échec de boule de feu"] = {
70597,
},
["Fureur de Sindragosa"] = {
70598,
70608,
171686,
190778,
224399,
},
["Invocation de la Vengeance de la Lumière"] = {
70603,
},
["Vengeance de la Lumière"] = {
70606,
251079,
251080,
288631,
1251666,
1251667,
1251669,
1251670,
1251671,
1253867,
1253868,
1253869,
1253870,
1253871,
},
["Échec de la téléportation"] = {
70607,
},
["Periodic Event Fail Check"] = {
70610,
},
["Vérification d'échec de l'évènement"] = {
70611,
},
["Groopy"] = {
70613,
},
["AoD Special"] = {
70614,
},
["Failed Invis"] = {
70621,
},
["Gar'dul is in Command"] = {
70622,
},
["Garde-Sanglante au commandement"] = {
70624,
},
["Frozen Aftermath - Feign Death"] = {
70630,
},
["Brandir la torche"] = {
70631,
424546,
},
["Projection de tripes"] = {
70633,
},
["Appel de Sylvanas"] = {
70636,
70638,
70639,
70642,
},
["Make Uninteractible"] = {
70637,
},
["Capturing The Unknown: Player's Bind Sight"] = {
70641,
},
["Zap Vegard Bunny"] = {
70643,
},
["Invocation de Vegard"] = {
70644,
},
["Chaînes de l'ombre"] = {
70645,
118783,
},
["Love - Create Snivel's Ledger"] = {
70646,
},
["Création d'une trousse de collectionneur de breloques ravissantes"] = {
70648,
},
["Capturing The Unknown: Player's Screen Effect"] = {
70649,
},
["Item - Death Knight T10 Tank 2P Bonus"] = {
70650,
},
["Rayon du portail de feu"] = {
70651,
},
["Item - Death Knight T10 Tank 4P Bonus"] = {
70652,
},
["Lich King Zap Player"] = {
70653,
},
["Item - Death Knight T10 Melee 2P Bonus"] = {
70655,
},
["Item - Death Knight T10 Melee 4P Bonus"] = {
70656,
},
["Avantage"] = {
70657,
353566,
385380,
385382,
386611,
},
["Item - Druid T10 Restoration 2P Bonus"] = {
70658,
},
["Machine à Plaisir Gnome"] = {
70660,
},
["Capturing The Unknown: See Invis Target Bunny 1"] = {
70661,
},
["Cosmetic - Portal, Shadow"] = {
70662,
},
["Item - Druid T10 Restoration 4P Bonus (Rejuvenation)"] = {
70664,
},
["Soul Spawn"] = {
70665,
},
["Ame emprisonnée"] = {
70666,
72611,
},
["Frostmourne Spawn Sound"] = {
70667,
},
["Rot Worm Spawn"] = {
70668,
},
["Pourriture sangsue"] = {
70671,
70710,
},
["Lich King Despawn"] = {
70673,
},
["Puissance vampirique"] = {
70674,
70677,
},
["Rot Worm Spawner"] = {
70675,
70676,
},
["Capturing The Unknown: See Invis Target Bunny 2"] = {
70678,
},
["Soul Despawn"] = {
70679,
},
["Capturing The Unknown: See Invis Target Bunny 3"] = {
70680,
},
["Capturing The Unknown: See Invis Target Bunny 4"] = {
70681,
},
["Projectile de Creuset des âmes"] = {
70682,
},
["Rayon du portail de Givre"] = {
70684,
},
["Shadow Portal Beam"] = {
70685,
},
["Capturing The Unknown: Bunny 2 Invis & State Visual"] = {
70686,
},
["Capturing The Unknown: Bunny 3 Invis & State Visual"] = {
70687,
},
["Capturing The Unknown: Bunny 4 Invis & State Visual"] = {
70688,
},
["Soul Despawn Aura"] = {
70689,
},
["Bouclier du roi-liche"] = {
70692,
},
["Uther Despawn"] = {
70693,
},
["Domination de la Balafre"] = {
70694,
70697,
},
["Phase - Quest Zone-Specific 14"] = {
70695,
},
["Phase - Quest Zone-Specific 15"] = {
70696,
},
["Volonté de Quel'Delar"] = {
70698,
},
["Cosmetic Drowned State (Drowned Anim)"] = {
70699,
},
["Gaz expulsé"] = {
70701,
},
["Colonne de givre"] = {
70702,
70704,
70715,
},
["Set Quel'Delar World State"] = {
70703,
},
["Bannière de la Lame-Ardente"] = {
70705,
162270,
295037,
},
["Level Up Effect - Red - Giant"] = {
70706,
},
["Windfury Visual"] = {
70707,
},
["Level Up Effect - Blue - Giant"] = {
70708,
},
["Enlever fusées d'appoint"] = {
70713,
},
["Armure glaciale"] = {
70714,
},
["Rocher enflammé"] = {
70717,
},
["Item - Druid T10 Balance 2P Bonus"] = {
70718,
},
["Essence des captifs"] = {
70719,
70720,
73035,
73036,
},
["Augure funeste"] = {
70721,
},
["Item - Druid T10 Balance 4P Bonus"] = {
70723,
},
["Item - Druid T10 Feral 2P Bonus"] = {
70724,
},
["Item - Druid T10 Feral 4P Bonus"] = {
70726,
},
["Item - Hunter T10 2P Bonus"] = {
70727,
},
["Item - Hunter T10 4P Bonus"] = {
70730,
},
["Bouclier de Vegard 2"] = {
70731,
},
["Barrage de glaives"] = {
70732,
},
["Invocation de goules par Vegard"] = {
70737,
},
["Alarme de geist"] = {
70739,
70740,
},
["AoD Special - Vegard"] = {
70743,
},
["Explosion acide"] = {
70744,
158807,
158834,
160255,
160256,
},
["Ping Ghoul Summoner"] = {
70745,
},
["Téléportation vers le Puits de soleil"] = {
70746,
},
["Quadruple cœur"] = {
70747,
},
["Item - Mage T10 4P Bonus"] = {
70748,
},
["Item - Mage T10 2P Bonus"] = {
70752,
},
["Item - Paladin T10 Holy 2P Bonus"] = {
70755,
},
["Item - Paladin T10 Holy 4P Bonus"] = {
70756,
},
["Sainteté"] = {
70757,
},
["Item - Paladin T10 Protection 2P Bonus"] = {
70758,
},
["Délivrance"] = {
70760,
196633,
276760,
399291,
441163,
441164,
441165,
441166,
},
["Item - Paladin T10 Protection 4P Bonus"] = {
70761,
},
["Item - Paladin T10 Retribution 4P Bonus"] = {
70762,
},
["Dream Portal Visual"] = {
70763,
71304,
},
["Costume de citoyen"] = {
70764,
71084,
71315,
71368,
73104,
73809,
73810,
73811,
73812,
73813,
73814,
73815,
73922,
73924,
73927,
73929,
73931,
73933,
73935,
73937,
73939,
73941,
},
["Item - Paladin T10 Retribution 2P Bonus"] = {
70765,
},
["Etat de rêve"] = {
70766,
},
["Voile de l'occulte"] = {
70768,
},
["Tempête divine !"] = {
70769,
},
["Item - Priest T10 Healer 2P Bonus"] = {
70770,
},
["Carte ravissante"] = {
70771,
70774,
70777,
70779,
},
["Soins bénis"] = {
70772,
},
["Téléportation vers le Marteau de Lumière"] = {
70781,
},
["Toucher de la goule"] = {
70782,
},
["Ping Light's Vengeance"] = {
70784,
},
["Holy Bomb Visual"] = {
70785,
},
["Explosion de bombe sacrée"] = {
70786,
},
["Aura sacrée"] = {
70788,
},
["Zap Ghouls Aura"] = {
70789,
},
["Zapper les goules"] = {
70790,
},
["Holy Aura Timer"] = {
70791,
},
["Tuer Vegard"] = {
70792,
},
["Force Reaction 0 to Friendly, Force Reaction"] = {
70793,
},
["Effet de Piège givrant"] = {
70794,
},
["Invocation d'un éclaireur noir"] = {
70795,
},
["Talisman de Belysra"] = {
70797,
},
["Item - Priest T10 Healer 4P Bonus"] = {
70798,
},
["Item - Priest T10 Shadow 2P Bonus"] = {
70800,
},
["Item - Priest T10 Shadow 4P Bonus"] = {
70801,
},
["Désordre"] = {
70802,
308618,
350960,
387506,
394087,
},
["Item - Rogue T10 4P Bonus"] = {
70803,
},
["Item - Rogue T10 2P Bonus"] = {
70805,
},
["Courants rapides"] = {
70806,
298311,
298341,
304910,
},
["Item - Shaman T10 Restoration 2P Bonus"] = {
70807,
},
["Item - Shaman T10 Restoration 4P Bonus"] = {
70808,
},
["Guérison enchaînée"] = {
70809,
},
["Item - Shaman T10 Elemental 2P Bonus"] = {
70811,
},
["Protection contre Ballonnement gazeux"] = {
70812,
},
["Démembrement"] = {
70813,
308661,
1271540,
},
["Item - Shaman T10 Elemental 4P Bonus"] = {
70817,
},
["Mort de Vegard"] = {
70822,
},
["Invocation de restes"] = {
70828,
307761,
},
["Rage élémentaire"] = {
70829,
400120,
400473,
},
["Item - Shaman T10 Enhancement 2P Bonus"] = {
70830,
},
["Puissance du Maelström"] = {
70831,
221664,
221665,
},
["Item - Shaman T10 Enhancement 4P Bonus"] = {
70832,
},
["Dark Scout Safeguard"] = {
70833,
},
["Item - Warlock T10 2P Bonus"] = {
70839,
},
["Esprits retors"] = {
70840,
},
["Item - Warlock T10 4P Bonus"] = {
70841,
},
["Barrière de mana"] = {
70842,
87299,
104221,
190472,
},
["Item - Warrior T10 Protection 2P Bonus"] = {
70843,
},
["Item - Warrior T10 Protection 4P Bonus"] = {
70844,
},
["Item - Warrior T10 Melee 4P Bonus"] = {
70847,
},
["Projectile de Quel'Delar"] = {
70848,
},
["Charge supplémentaire !"] = {
70849,
},
["Gelée malléable"] = {
70852,
70853,
72295,
72296,
72297,
341879,
341880,
341881,
},
["Item - Warrior T10 Melee 2P Bonus"] = {
70854,
},
["Buveur de sang"] = {
70855,
206931,
214976,
291338,
314980,
458687,
},
["Téléportation vers l'oratoire des Damnés"] = {
70856,
},
["Téléportation vers le rempart des Crânes"] = {
70857,
},
["Téléportation vers la cime du porte-mort"] = {
70858,
},
["Téléportation vers la Flèche supérieure"] = {
70859,
},
["Téléportation vers le Trône de glace"] = {
70860,
},
["Téléportation vers le repaire de Sindragosa"] = {
70861,
},
["Invocation du squelette de Vegard"] = {
70862,
},
["Vengeance de Vegard"] = {
70864,
},
["Essence de la reine de sang"] = {
70867,
70871,
70872,
70879,
70949,
70950,
433925,
},
["Lancer le marteau"] = {
70870,
189076,
189917,
},
["Vigueur d'émeraude"] = {
70873,
},
["Sifflet griffesang"] = {
70874,
},
["Bloodtalon Hatchling Aura"] = {
70875,
},
["Nuage onirique"] = {
70876,
},
["Soif de sang frénétique"] = {
70877,
72151,
72649,
202792,
205175,
434075,
},
["Face Ooze Spray Stalker"] = {
70881,
},
["Slime Spray Summon Trigger"] = {
70882,
},
["Slime Spray Summon"] = {
70883,
},
["Ecole des familiers"] = {
70884,
},
["Tir crochet"] = {
70885,
87937,
195155,
256597,
},
["Soif de Vegard"] = {
70886,
},
["Force Player to Cast Chain"] = {
70887,
},
["Chaînes à tir crochet"] = {
70888,
},
["Summon Troll Companion"] = {
70892,
},
["Invocation de la Vengeance de la Lumière II"] = {
70894,
},
["Sombre renforcement"] = {
70896,
70901,
93747,
185448,
209323,
209329,
211947,
227731,
251321,
252596,
272279,
427151,
427152,
},
["Sombre martyre"] = {
70897,
70903,
71236,
},
["Summon Named Raptor"] = {
70898,
},
["Named Raptor Guardian Aura"] = {
70899,
},
["Summon Named Raptor Aura"] = {
70902,
},
["Déflagration de froid de la mort"] = {
70905,
70906,
357652,
357653,
},
["Atterrissage brutal"] = {
70910,
122457,
156537,
198150,
199242,
231977,
250519,
250520,
275777,
371315,
},
["Peste déliée"] = {
70911,
},
["Summon Timer: Suppresser"] = {
70912,
},
["Summon Timer: Blazing Skeleton"] = {
70913,
},
["Summon Timer: Blistering Zombie"] = {
70914,
},
["Summon Timer: Gluttonous Abomination"] = {
70915,
},
["Summon Timer: Risen Archmage"] = {
70916,
},
["Unbound Plague Search Periodic"] = {
70917,
},
["Lancer la corde à raptor"] = {
70918,
},
["Serrer la corde à raptor"] = {
70919,
},
["Unbound Plague Search Effect"] = {
70920,
},
["Invocation d'une abomination gloutonne"] = {
70921,
70922,
},
["Frénésie incontrôlable"] = {
70923,
70924,
202804,
},
["Ride Named Raptor"] = {
70925,
},
["Forcecast Ride Named Raptor"] = {
70926,
},
["Corde à raptor"] = {
70927,
},
["Blood Queen Lana'thel - Mind Control Me"] = {
70931,
},
["Invocation d'un squelette flamboyant"] = {
70932,
70933,
},
["Invocation de sang"] = {
70934,
70952,
70981,
70982,
70983,
71582,
71596,
102213,
102214,
102215,
102217,
455576,
},
["Invocation d'un suppresseur"] = {
70935,
70936,
},
["Clear All Status Ailments"] = {
70939,
88067,
92594,
105560,
118444,
130421,
132215,
132245,
},
["Raptor Turn-in Credit"] = {
70941,
},
["Explosion de lave (homme)"] = {
70942,
},
["Raptor Lasso Credit"] = {
70943,
},
["Forcecast Raptor Summon Aura"] = {
70944,
},
["Morsure vampirique"] = {
70946,
71726,
71837,
202805,
258825,
367375,
474237,
},
["Cosmetic - Flies (Chest)"] = {
70951,
},
["Maladie pesteuse"] = {
70953,
},
["Cosmetic - Flies (Head)"] = {
70954,
},
["Protection contre le rebond de Peste déliée"] = {
70955,
},
["Cosmetic - Flies (Chest & Head)"] = {
70956,
},
["Mahka"] = {
70957,
},
["Invocation d'un fanatique réanimé"] = {
70958,
},
["Chewing Blood Splatters"] = {
70959,
},
["Rafale d'os"] = {
70960,
91419,
91420,
},
["Os fracassés"] = {
70961,
70963,
},
["Invocation d'un adhérent réanimé"] = {
70962,
},
["Knockback 50 No Log"] = {
70966,
},
["Invocation de la Vengeance de la Lumière III"] = {
70967,
},
["Love Scene Trigger 01"] = {
70968,
},
["Bouclier marteau"] = {
70970,
},
["Force Player to Summon Mahka"] = {
70976,
},
["Invocation de Mankrik"] = {
70977,
96590,
262622,
},
["Force Player to Summon Mankrik"] = {
70978,
},
["Voile de chagrin"] = {
70985,
70986,
203033,
203035,
203057,
1256683,
},
["Transformation de Kalecgos"] = {
70993,
382168,
382169,
382172,
382175,
1238361,
},
["Présence des Ténébrants"] = {
70994,
70995,
71952,
},
["Sample Quest Credit"] = {
71002,
},
["Toucher de Vegard"] = {
71003,
71040,
},
["Création d'un vaporisateur de parfum"] = {
71004,
},
["Création d'un vaporisateur d'eau de Cologne"] = {
71005,
},
["Création d'un échantillon de chocolat"] = {
71006,
},
["Aiguillonneur"] = {
71007,
313608,
},
["Invocation d'un pisteur de Tal'doren"] = {
71008,
},
["Forcecast Summon Tal'doren Tracker"] = {
71011,
},
["Love Scene Start Trigger"] = {
71016,
},
["Force Player to Start Love Scene"] = {
71017,
},
["Retreat Trackers"] = {
71018,
},
["Dépérir"] = {
71023,
142989,
143919,
259921,
259928,
},
["Talent Tree Rank 1"] = {
71026,
},
["Talent Tree Rank 2"] = {
71027,
},
["Talent Tree Rank 3"] = {
71028,
},
["Déflagration glaciaire"] = {
71029,
368640,
369017,
369018,
394977,
424120,
},
["Invocation d'un zombie purulent"] = {
71031,
71032,
},
["Calme du novice"] = {
71033,
},
["Troll Introduction Tracking Quest"] = {
71035,
},
["Summon Tobias"] = {
71036,
72470,
},
["Zuni Lvl 1 Trigger"] = {
71037,
},
["Tank Marker"] = {
71038,
71039,
},
["Déserteur de donjon"] = {
71041,
144075,
},
["Forcecast Summon Tobias"] = {
71042,
72471,
},
["Invocation de grouillant silithide"] = {
71059,
},
["Invocation de larve silithide"] = {
71060,
},
["Cor de Tal'doren"] = {
71061,
},
["Force Player to Summon Silithid Swarmer"] = {
71062,
},
["Force Player to Summon Silithid Grub"] = {
71063,
},
["Tiki Target Visual 1"] = {
71064,
},
["Tiki Target Visual 2"] = {
71065,
},
["Tiki Target Visual 3"] = {
71066,
},
["Saronite reforgée"] = {
71067,
},
["Execute GCD Reduced"] = {
71069,
},
["Invocation of Blood (V) Missile"] = {
71070,
},
["Slam GCD Reduced"] = {
71072,
},
["Invocation of Blood (V) Move"] = {
71075,
},
["Invocation d'un archimage ressuscité"] = {
71076,
71078,
},
["Violent coup de queue"] = {
71077,
},
["Invocation of Blood (K) Move"] = {
71079,
},
["Invocation of Blood (K) Missile"] = {
71080,
},
["Invocation of Blood (T) Missile"] = {
71081,
},
["Invocation of Blood (T) Move"] = {
71082,
},
["Vide de mana"] = {
71085,
71086,
71179,
105034,
105505,
105530,
105534,
105536,
108222,
108223,
108224,
388863,
388866,
388868,
},
["Rose ravissante"] = {
71087,
275539,
},
["Pus bouillonnant"] = {
71089,
},
["It's A Town-In-A-Box: Town-In-A-Box Plunger - Effect 2"] = {
71091,
},
["Bière à peine plus grande d’Ezra Grimm"] = {
71092,
},
["It's A Town-In-A-Box: Summon Smoke Bunny 01"] = {
71093,
},
["It's A Town-In-A-Box: Dalaran ForgeArms SmokeFX"] = {
71094,
},
["It's A Town-In-A-Box: Summon Smoke Bunny 02"] = {
71095,
},
["It's A Town-In-A-Box: Summon Smoke Bunny 03"] = {
71096,
},
["It's A Town-In-A-Box: Summon Smoke Bunny 04"] = {
71097,
},
["Projection du combobulateur"] = {
71103,
},
["Réveiller les zombies pestiférés"] = {
71159,
},
["Puanteur de la peste"] = {
71160,
71805,
},
["Illumination divine"] = {
71166,
269243,
},
["Besoin inassouvi"] = {
71168,
},
["Destin de l'ombre"] = {
71169,
},
["Feu d'artifice télécommandé"] = {
71170,
},
["Modèle du Puits de soleil"] = {
71171,
},
["Make me a Tankard"] = {
71185,
},
["Expérimenté"] = {
71188,
163079,
},
["Rage de Marcherêve"] = {
71189,
},
["Vétéran"] = {
71193,
84655,
163080,
},
["Elite"] = {
71195,
},
["Passeport pour le rêve"] = {
71196,
},
["Puits de Tal'doren"] = {
71200,
},
["Toucher d'insignifiance"] = {
71204,
},
["Spawn Chest"] = {
71207,
},
["Sabotage"] = {
71225,
107093,
107094,
107119,
107268,
107291,
110097,
113645,
142565,
152744,
153064,
158148,
184565,
194808,
194809,
211643,
246520,
252164,
281102,
282358,
283320,
283376,
284061,
286402,
288860,
288864,
431845,
439981,
440060,
440061,
440062,
440064,
440066,
440067,
440068,
442595,
459007,
459008,
459010,
459011,
1263624,
},
["Chapeau fromage"] = {
71230,
},
["Mograine Forge Gossip"] = {
71231,
},
["Bond féroce"] = {
71232,
330619,
330621,
339959,
347841,
347842,
350019,
350020,
369422,
369423,
369424,
373636,
374029,
374484,
377557,
377579,
393105,
393107,
393116,
393248,
393470,
393471,
393519,
423468,
423470,
1216996,
1217004,
1217010,
1217014,
1217021,
1253775,
},
["Détermination de l'adhérent"] = {
71234,
},
["Détermination du fanatique"] = {
71235,
},
["Malédiction de torpeur"] = {
71237,
},
["Chevaucher le lanceur de glaives"] = {
71238,
},
["Souvenirs ancestraux"] = {
71239,
},
["Tiki Target Death"] = {
71240,
},
["Summon Zuni (Lvl 1)"] = {
71241,
91404,
},
["Présence du seigneur de guerre"] = {
71244,
},
["Supprimer les chuchotements"] = {
71248,
},
["Bombe de gaz asphyxiant"] = {
71255,
},
["Frappe barbare"] = {
71257,
},
["Choking Gas Bomb Periodic Trigger"] = {
71259,
},
["Ombres grouillantes"] = {
71264,
71265,
71266,
71267,
71268,
71277,
71861,
72985,
182801,
238501,
},
["Froid arctique"] = {
71270,
71271,
},
["Choking Gas Bomb Summon (Dest)"] = {
71273,
},
["Orbe gelé"] = {
71274,
71285,
71286,
72067,
72068,
72081,
72082,
72091,
72092,
72093,
72094,
82736,
84714,
84721,
92267,
92269,
92270,
92302,
92303,
95883,
99250,
136564,
165443,
165501,
195643,
198149,
289308,
327137,
361372,
362625,
397645,
397646,
397709,
397710,
397711,
397712,
1322163,
1322164,
},
["Choking Gas Bomb Summon (East)"] = {
71275,
},
["Choking Gas Bomb Summon (West)"] = {
71276,
},
["Gaz asphyxiant"] = {
71278,
139469,
139470,
139477,
279195,
279196,
279197,
302139,
325526,
368858,
368859,
369762,
369763,
},
["Explosion de gaz asphyxiant"] = {
71279,
},
["Choking Gas Bomb Periodic Explosion Trigger"] = {
71280,
},
["Slave Trigger Closest"] = {
71281,
},
["Forcecaster Slave Trigger"] = {
71291,
},
["Invocation d'un portail onirique"] = {
71301,
71305,
72220,
72223,
72224,
72225,
},
["Réveiller un mort ymirjar"] = {
71302,
},
["Invocation d'ymirjars"] = {
71303,
},
["Vents distordus"] = {
71306,
},
["Krick Kill Credit"] = {
71308,
},
["Tirer le Tranchant de l'ombre"] = {
71310,
},
["Caladis Brightspear Invisibility"] = {
71311,
},
["Myralion Sunblaze Invisibility"] = {
71312,
},
["See Caladis Brightspear Invis"] = {
71313,
},
["See Myralion Sunblaze Invis"] = {
71314,
},
["Temps de recharge des donjons"] = {
71328,
},
["Cosmetic - Blacksmith Smoke (World)"] = {
71333,
},
["Spawn Lasher Seed"] = {
71334,
},
["Pacte des Ténébrants"] = {
71336,
71340,
71341,
71390,
},
["Horion commotionnant"] = {
71337,
1243018,
1243063,
},
["Brise-cœur X-45"] = {
71342,
},
["Attrape une graine de flagellant"] = {
71349,
},
["Start Halls of Reflection Quest"] = {
71351,
71542,
},
["Escaping Arthas Kill Credit"] = {
71352,
},
["Capture Lasher Seed Effect"] = {
71353,
},
["Bonus à l'expérience Héritage +5%"] = {
71354,
},
["Trading Up: Wild Clucker Egg Visual"] = {
71355,
},
["Intimer un dragonnet"] = {
71357,
},
["Invocation de jeunes Pétale-de-sang"] = {
71358,
},
["Invisible Channel Beam"] = {
71359,
74345,
76883,
156095,
269162,
},
["Un'Goro Lasher Death Effect"] = {
71360,
},
["Lasher Pack Death Effect"] = {
71364,
},
["Geler les gardes"] = {
71365,
},
["Nage dans le goudron"] = {
71366,
},
["Lakkari Tar Pit Slow Swim Trigger Aura"] = {
71374,
},
["Gaseous Blight Spigot Visual"] = {
71379,
},
["Mograine Axe Timer Aura"] = {
71385,
},
["Rapière des patriotes gilnéens"] = {
71388,
},
["Désarmer Mograine"] = {
71389,
},
["Lich King Whisper Event"] = {
71391,
},
["LK Whisper Suppression Aura"] = {
71392,
},
["Rage du déchu"] = {
71396,
216272,
},
["Item - Icecrown 25 Emblem Melee Trinket"] = {
71397,
},
["Escortee Speed 6->10"] = {
71398,
},
["Escortee Speed 6->13"] = {
71399,
},
["Rage glaciale"] = {
71401,
71541,
424165,
},
["Item - Icecrown 10 Normal Melee Trinket"] = {
71402,
},
["Défauts fatals"] = {
71403,
},
["Item - Icecrown Dungeon Melee Trinket"] = {
71404,
},
["Lance d'ombre"] = {
71405,
},
["Condensateur de colère"] = {
71406,
71545,
348249,
},
["A-Me Select and Run To Nearest Gorilla"] = {
71407,
},
["Cosmetic - Conjure Item Visual State"] = {
71408,
},
["Cosmetic - Deterrence Visual State"] = {
71409,
},
["Cosmetic - Steam Tank Idle Sound"] = {
71411,
},
["Invocation de limon vert"] = {
71412,
71413,
},
["Invocation de limon orange"] = {
71414,
71415,
},
["The Biggest Egg Ever: Mechachicken's Rocket Barrage Aura Trigger"] = {
71416,
},
["The Biggest Egg Ever: Mechachicken's Rocket Barrage Aura Effect"] = {
71417,
},
["Escortee Speed 6->6"] = {
71418,
},
["Cosmetic - Fel Reaver Idle Sound"] = {
71419,
},
["Ouvrir la noix de coco"] = {
71421,
},
["The Biggest Egg Ever: Summon The Biggest Egg Ever Visual Bunny"] = {
71422,
},
["The Biggest Egg Ever: Mechachicken Overload"] = {
71423,
},
["Slime Puddle Trigger"] = {
71424,
},
["Slime Puddle Summon Trigger 1"] = {
71425,
},
["Rayon énergisé"] = {
71431,
},
["Granule de colère"] = {
71432,
348251,
},
["Colère manifeste"] = {
71433,
71434,
331129,
331130,
331131,
348252,
},
["+10 à la compétence de pêche"] = {
71435,
95243,
128586,
174472,
},
["Téléportation : Baie-du-Butin"] = {
71436,
},
["Level Up Effect - Red - Big"] = {
71437,
},
["Unstable Ooze Explosion Suicide Trigger"] = {
71441,
},
["Invocation de Cui-cui"] = {
71442,
},
["Éclair de sang du Crépuscule"] = {
71445,
71446,
71471,
71818,
341878,
},
["Éclaboussure d'Éclair de sang"] = {
71447,
},
["Force Player to Summon Druid Trainer"] = {
71448,
},
["Invocation d'un maître des druides"] = {
71449,
},
["Uniforme de service de livraison de la Compagnie Royale"] = {
71450,
},
["Damsel Finder Pulse Spell"] = {
71452,
},
["Saving Damsels: Quest Accept"] = {
71453,
},
["Forcecast Class Credit Aura"] = {
71454,
79137,
},
["Sauve qui peut !"] = {
71455,
321371,
323420,
332128,
336171,
350180,
},
["Damsel Vision - See Invis 1"] = {
71456,
},
["Damsel Invisibility - Quest Invis 1"] = {
71457,
},
["Summon Maximillian 1"] = {
71458,
},
["Contrebande de la Cie de Chimie La Royale"] = {
71459,
},
["Killing Dragons: Quest Accept"] = {
71460,
},
["Praying to the Spirits: Quest Accept"] = {
71461,
},
["Retirer la lance"] = {
71462,
117924,
330307,
401004,
401006,
401007,
401012,
401034,
406814,
},
["Bouclier de l'éther"] = {
71463,
},
["Vague divine"] = {
71464,
71465,
},
["Explosion de l'éther"] = {
71468,
},
["Damsel Finder Aura"] = {
71470,
},
["Summon View Vehicle"] = {
71472,
},
["Force des Taunkas"] = {
71484,
71561,
},
["Agilité des Vrykuls"] = {
71485,
71556,
},
["Puissance des taunkas"] = {
71486,
71558,
},
["Visée des nains de fer"] = {
71491,
71559,
},
["Vitesse des Vrykuls"] = {
71492,
71560,
449278,
},
["Invocation de Tara et Doreen"] = {
71493,
},
["Explosion vengeresse"] = {
71494,
71544,
131034,
258441,
258442,
},
["Force Player to Summon Explosion View"] = {
71496,
},
["Teleport and Remove Aura"] = {
71497,
},
["See Maximillian - See Quest Invis 2"] = {
71498,
},
["Maximillian Invisiblity - Quest Invis 2"] = {
71499,
},
["Un'Goro Maximillian Guardian Aura"] = {
71502,
},
["Mirror Image Aura"] = {
71505,
76757,
79483,
84259,
84286,
85912,
86270,
86784,
87671,
88630,
90746,
91428,
91712,
93996,
97283,
97579,
97651,
98067,
98581,
100856,
111232,
147365,
179401,
179402,
179403,
207669,
287843,
},
["Invocation d'un sosie"] = {
71506,
},
["Lourdement parfumé"] = {
71507,
},
["Analysé récemment"] = {
71508,
},
["Soldat de la bataille de Gilnéas"] = {
71511,
72069,
309714,
},
["Force Player to Cast Mirror Image"] = {
71513,
74317,
88631,
100857,
},
["Unholy Infusion Credit"] = {
71518,
},
["Item - Icecrown 25 Normal Melee Trinket"] = {
71519,
},
["Pulsation Lourdement parfumé"] = {
71520,
},
["Fournitures de la Cie de Chimie La Royale"] = {
71522,
71539,
},
["Lancer de tonneau de peste"] = {
71526,
71804,
71867,
219983,
220849,
340441,
340453,
},
["Finding Sylvanas Credit"] = {
71536,
},
["Finding Jaina Credit"] = {
71538,
},
["Item - Icecrown 10 Heroic Melee Trinket"] = {
71540,
},
["Gifler Ringo"] = {
71543,
},
["Item - Icecrown 25 Heroic Melee Trinket"] = {
71562,
},
["Précision mortelle"] = {
71563,
71564,
381542,
},
["Requinqué"] = {
71566,
},
["Item - Icecrown Dungeon Healer Trinket"] = {
71567,
},
["Urgence"] = {
71568,
431045,
},
["Robustesse augmentée"] = {
71569,
},
["Pouvoir cultivé"] = {
71570,
71572,
},
["Item - Icecrown 10 Normal Caster Trinket"] = {
71571,
},
["Item - Icecrown 10 Heroic Caster Trinket"] = {
71573,
},
["Item - Icecrown 10 Normal Tank Trinket"] = {
71576,
},
["Item - Icecrown 10 Heroic Tank Trinket"] = {
71578,
},
["Icecrown - Reputation Ring - Caster Path"] = {
71581,
},
["Icecrown - Reputation Ring - Caster Path - Clear Others"] = {
71583,
},
["Revitalisé"] = {
71584,
},
["Item - Icecrown 25 Emblem Healer Trinket"] = {
71585,
},
["Sac à dos lance-peste"] = {
71589,
71856,
71869,
89285,
89286,
250088,
},
["Cosmetic - Explosion (Chemical Wagon)"] = {
71599,
},
["Pouvoir déferlant"] = {
71600,
71643,
250245,
353234,
353237,
353279,
353280,
356972,
},
["Item - Icecrown 25 Normal Caster Trinket 1 Base"] = {
71602,
},
["Force mutée"] = {
71603,
71604,
},
["Item - Icecrown 25 Normal Caster Trinket 2"] = {
71606,
},
["Libération de la Lumière"] = {
71607,
71646,
220881,
},
["The Biggest Egg Ever: Egg Fountain"] = {
71608,
},
["Échos de la Lumière"] = {
71610,
71641,
},
["Item - Icecrown 25 Normal Healer Trinket 2"] = {
71611,
},
["Invocation de la Vision de Charlga"] = {
71612,
},
["Gaz lacrymogène"] = {
71615,
71617,
71618,
257363,
257371,
257398,
268022,
271269,
271270,
463554,
463939,
472041,
1213476,
1217282,
1217283,
},
["Nightmare Scar Criteria Done"] = {
71619,
},
["Tear Gas Cancel"] = {
71620,
},
["Création d'une décoction"] = {
71621,
71704,
},
["Entaille délirante"] = {
71623,
72261,
72264,
},
["Damsel by the Shore Kill Credit"] = {
71629,
},
["Détruire les affaires d'elfe de sang"] = {
71632,
},
["Item - Icecrown 25 Normal Tank Trinket 1"] = {
71634,
},
["Égide de Dalaran"] = {
71635,
71638,
},
["Item - Icecrown 25 Heroic Caster Trinket 2"] = {
71637,
},
["Item - Icecrown 25 Heroic Tank Trinket 1"] = {
71640,
},
["Item - Icecrown 25 Heroic Healer Trinket 2"] = {
71642,
},
["Item - Icecrown 25 Heroic Caster Trinket 1 Base"] = {
71645,
},
["Mécarequin-vapeur"] = {
71648,
71661,
},
["Damsel in the Cliffs Kill Credit"] = {
71649,
},
["Icecrown - Reputation Ring - Melee Path"] = {
71650,
},
["Icecrown - Reputation Ring - Melee Path - Clear Others"] = {
71651,
},
["Icecrown - Reputation Ring - Tank Path - Clear Others"] = {
71652,
},
["Icecrown - Reputation Ring - Tank Path"] = {
71653,
},
["Icecrown - Reputation Ring - Healer Path - Clear Others"] = {
71654,
},
["Icecrown - Reputation Ring - Healer Path"] = {
71655,
},
["A parlé à Mankrik"] = {
71656,
},
["Barrage d'œufs mortel"] = {
71657,
},
["Barrage explosœuf"] = {
71658,
},
["Rayon laser de-la-mort-qui-tue-grave"] = {
71659,
},
["A Goblin In Shark's Clothing: Mechashark X-Steam Controller"] = {
71662,
},
["A Goblin In Shark's Clothing: Mechashark X-Steam's Visual Aura"] = {
71663,
},
["A Goblin In Shark's Clothing: Mechashark X-Steam's Above Water Controller"] = {
71664,
},
["Asphyxie"] = {
71665,
312267,
},
["Tuer Cui-cui"] = {
71682,
},
["Damsel of the North Kill Credit"] = {
71683,
},
["Détec-fossiles 3000"] = {
71684,
},
["A Goblin In Shark's Clothing: Involuntary Exit - Effect"] = {
71685,
},
["Generic Quest Invisibility 1 Cancel (SELF)"] = {
71689,
},
["A Goblin In Shark's Clothing: Involuntary Exit - Master"] = {
71690,
},
["Pêcheur"] = {
71692,
},
["Purification de la mutation"] = {
71693,
},
["Cleanse Mutation Raid Whisper"] = {
71694,
},
["Nightmare Mass Kill Tracker"] = {
71695,
},
["Nightmare Mass Killed Aura"] = {
71696,
},
["Déterrer un énorme os de dinosaure"] = {
71697,
},
["Nightmare Mass Aura Cancel"] = {
71701,
},
["Invocation d'un faucon de guerre"] = {
71705,
},
["Ball of Flames Visual"] = {
71706,
},
["Embrasement surpuissant"] = {
71708,
245364,
245392,
245415,
245416,
245417,
246037,
246051,
246052,
246053,
246054,
246055,
246056,
},
["Ball of Flames Periodic"] = {
71709,
},
["Summon Maximillian 2"] = {
71710,
},
["Invocation de l'abomination de Gray"] = {
71711,
},
["Invocation de Chignard"] = {
71712,
71744,
71751,
71762,
71763,
71765,
},
["Fouille de la banque"] = {
71713,
71759,
},
["Boule de flammes"] = {
71714,
},
["Fusée de Chignard"] = {
71715,
},
["Steam Fury Finder Pulse Spell"] = {
71716,
},
["Steam Fury Finder Aura"] = {
71717,
},
["Ball of Flames Summon"] = {
71719,
72041,
},
["Steam Fury Prayer Kill Credit"] = {
71720,
},
["Maîtrise de l'enracinement"] = {
71722,
},
["Tauren Prisoner Trigger"] = {
71724,
},
["Nuée de peste des Réprouvés"] = {
71732,
},
["Banque fouillée"] = {
71734,
},
["A Goblin In Shark's Clothing: Don't Jump"] = {
71735,
},
["Hôtel des ventes fouillé"] = {
71739,
},
["Salon de coiffure fouillé"] = {
71742,
},
["Fouille de l'hôtel des ventes"] = {
71745,
71760,
},
["A Goblin In Shark's Clothing: Leaving Dire Strait Warning"] = {
71749,
},
["Aveugle !"] = {
71750,
},
["Fouille du salon de coiffure"] = {
71752,
71758,
},
["Volonté brisée"] = {
71753,
71754,
150813,
225003,
357160,
},
["Bombe intelligente"] = {
71755,
},
["Ball of Flames Proc"] = {
71756,
},
["Malade"] = {
71764,
83885,
89491,
101864,
215406,
255503,
287027,
386720,
},
["Phase Shift 1: Echo Isles"] = {
71768,
},
["Ooze Spell Tank Protection"] = {
71770,
},
["Un'Goro Pit Bunny - Instakill Dinosaur"] = {
71771,
},
["Éclair de sang tourbillonnant"] = {
71772,
71899,
},
["Bénédiction par la Lumière"] = {
71773,
71797,
182235,
182236,
241712,
286551,
334943,
1263768,
1278136,
1303796,
},
["Lancer de la viande"] = {
71775,
143825,
145860,
213137,
245489,
},
["Snivel Rustrocket Invisibility"] = {
71776,
},
["See Snivel Rustrocket Invis"] = {
71777,
},
["Marteau de trahison"] = {
71784,
},
["Téléportation de petit colosse"] = {
71790,
},
["Explosion de poison"] = {
71791,
97516,
166066,
},
["Gorishi Fledgling Colossus Transform"] = {
71794,
},
["Gorishi Fledgling Colossus Kill Credit"] = {
71795,
},
["Maximillian's Dragon Search"] = {
71798,
},
["Charge de Maximillian"] = {
71799,
},
["Maximillian's Dragon Finder Aura"] = {
71800,
},
["Vashj'elan Siren: Water Cosmetic"] = {
71802,
},
["Etincelles lumineuses"] = {
71806,
71807,
},
["Robinet de bave"] = {
71808,
},
["Wyrm de givre du gladiateur courroucé"] = {
71810,
},
["Strange Tentacle: Constrict Ride Vehicle"] = {
71813,
},
["Strange Tentacle: Constrict Cover"] = {
71814,
},
["Lance d'ombre surpuissante"] = {
71815,
},
["Phase Transition Cosmetic Beam Orange"] = {
71823,
},
["Phase Transition Cosmetic Beam Green"] = {
71825,
},
["Plague Barrel Transform"] = {
71830,
},
["Image of Nozdormu Transform (DO NOT TRANSLATE)"] = {
71832,
},
["Illusory Diemetradon Aura 2"] = {
71833,
},
["Item - Icecrown 25 Normal Ranged Weapon Proc"] = {
71835,
},
["Item - Icecrown 25 Heroic Ranged Weapon Proc"] = {
71836,
},
["Gaspi toxique"] = {
71840,
},
["Item - Icecrown 25 Normal Caster Weapon Proc"] = {
71845,
},
["Item - Icecrown 25 Heroic Caster Weapon Proc"] = {
71846,
},
["Attaque de désinsectiseur"] = {
71847,
},
["Désinsectiseur"] = {
71849,
},
["Puissance d’attaque : 50"] = {
71850,
},
["Augmente la puissance des sorts"] = {
71851,
71852,
71853,
71860,
},
["Toxic Wasteling Grow"] = {
71854,
},
["Bilgewater Cartel Represent: Force Cast"] = {
71855,
},
["Bannière du cartel Baille-Fonds"] = {
71857,
1218159,
},
["Puissance d’attaque : 150"] = {
71858,
},
["Téléportation vers la Couronne de glace désactivée"] = {
71862,
71863,
},
["Item - Icecrown 25 Normal Healer Weapon Proc"] = {
71865,
},
["Item - Icecrown 25 Heroic Healer Weapon Proc"] = {
71868,
},
["Item - Icecrown 25 Normal Tank Weapon Proc"] = {
71871,
},
["Item - Icecrown 25 Heroic Tank Weapon Proc"] = {
71873,
},
["Toxic Wasteling Devour"] = {
71874,
},
["Toucher nécrotique"] = {
71875,
71877,
71879,
309566,
309567,
315088,
322879,
360261,
},
["Item - Icecrown 25 Normal Slow Melee Weapon Proc"] = {
71876,
},
["Item - Icecrown 25 Heroic Slow Melee Weapon Proc"] = {
71878,
},
["Item - Icecrown 25 Normal Dagger Proc"] = {
71880,
},
["Item - Icecrown 25 Heroic Dagger Proc"] = {
71892,
},
["Boire les potions"] = {
71893,
},
["Plague Barrel Transform Visual"] = {
71895,
},
["Offrande funéraire"] = {
71898,
},
["Item - Shadowmourne Legendary"] = {
71903,
},
["Plaie du chaos"] = {
71904,
73422,
355829,
356043,
356046,
357349,
359396,
359435,
359436,
359437,
},
["Fragment d’âme"] = {
71905,
82224,
96962,
97131,
137641,
137643,
137645,
137670,
184178,
190257,
203795,
204062,
204255,
204256,
216195,
219712,
219724,
219739,
219741,
264944,
265024,
296967,
296981,
297017,
328957,
345802,
345803,
356042,
421879,
421977,
422427,
1222385,
1223412,
1225208,
1231086,
1286765,
1286772,
1286774,
1286839,
1297886,
1309400,
},
["Strange Tentacle: Base Effect"] = {
71910,
},
["Poney gonflable irrésistible"] = {
71914,
},
["Invocation d'un bûcheron du Séjour de l'honneur"] = {
71915,
},
["Irresistible Pool Pony: Naga Hatchling Proximity Control - Master"] = {
71917,
},
["Irresistible Pool Pony: Summon Naga Hatchling 02"] = {
71918,
},
["Irresistible Pool Pony: Summon Naga Hatchling 01"] = {
71919,
},
["Saut farouche"] = {
71921,
82828,
100872,
236448,
},
["Talked to Mankrik Cancel"] = {
71922,
},
["Nuage cauchemardesque"] = {
71939,
71970,
373370,
373371,
373380,
373388,
},
["Cauchemars tordus"] = {
71940,
71941,
},
["Vortex de choc"] = {
71944,
71945,
72037,
72633,
},
["Cauchemars"] = {
71946,
122770,
122775,
122777,
191641,
191642,
193069,
200177,
205661,
205662,
209709,
209905,
214712,
221791,
224502,
311124,
311772,
331902,
331903,
},
["Gas Mask Visual (Purple)"] = {
71947,
},
["Copie des dégâts"] = {
71948,
125458,
130211,
179505,
180331,
180563,
},
["Frenzied Bloodthirst Visual"] = {
71949,
},
["Aura de radiance"] = {
71953,
},
["Champion sacré"] = {
71954,
},
["Attaques focalisées"] = {
71955,
},
["Pluie revigorante"] = {
71956,
},
["Racler le goudron poisseux"] = {
71969,
71978,
},
["Hittin' Ya Proc"] = {
71971,
},
["Hittin' Ya Effect"] = {
71972,
},
["Crachat de serpent"] = {
71973,
142772,
},
["Gardien serpent"] = {
71974,
142770,
210856,
247568,
247570,
258215,
344727,
344729,
1292499,
1297029,
1297030,
1317601,
},
["Invocation d'un portail cauchemardesque"] = {
71977,
71987,
72480,
72481,
72482,
72483,
},
["Nightmare Portal Visual (Pre-effect)"] = {
71986,
},
["Vapeurs abominables"] = {
71988,
},
["Un'Goro Pit Bunny Aura"] = {
71989,
},
["Affinité ténébreuse"] = {
71990,
},
["Un'Goro Pit Bunny - Quest Credit"] = {
71991,
},
["Force Player to Summon Lumberjack"] = {
71992,
},
["Massette gelée"] = {
71993,
72122,
},
["Nightmare Portal Visual"] = {
71994,
76714,
},
["Summon Manifestation"] = {
71996,
},
["Force Player Add Summons"] = {
71997,
},
["Ruins of Vashj'elan: See Ace Quest Invis 1"] = {
71999,
},
["Player Fortress"] = {
72000,
},
["Surrender Or Else!: Quest Accept"] = {
72001,
},
["Emberstone Cannon Effect"] = {
72009,
},
["Canon pierrebraise"] = {
72013,
},
["Blanc aveuglant"] = {
72034,
},
["Surrender Or Else!: Kill Credit"] = {
72035,
},
["Whiteout Visual"] = {
72036,
},
["Vortex de choc surpuissant"] = {
72038,
72039,
},
["Invocation de flammes surpuissantes"] = {
72040,
},
["Invocation d'un monticule de terre suspect"] = {
72042,
},
["Déluge d'ombre"] = {
72044,
},
["Torrent gelé"] = {
72045,
},
["Summon Channel Bunny"] = {
72046,
},
["Bombe cinétique"] = {
72052,
72053,
72080,
},
["Kinetic Bomb Visual"] = {
72054,
},
["Bouclier d'absorption"] = {
72055,
},
["Summon Manifestation AICast"] = {
72056,
},
["Surrender Or Else!: Summon Ace"] = {
72058,
},
["Instable"] = {
72059,
130977,
133096,
145951,
171937,
172383,
236496,
244638,
264869,
288014,
375509,
378125,
474006,
1256785,
1256786,
1290225,
},
["Voile de protection"] = {
72065,
},
["Voile de protection contre les sorts"] = {
72066,
},
["Placer un fétiche territorial"] = {
72070,
},
["Fétiche territorial"] = {
72072,
},
["Surrender Or Else!: Summon Naga Hatchlings"] = {
72073,
},
["Surrender Or Else!: Faceless of the Deep - Beam Effect"] = {
72076,
},
["Surrender Or Else!: Goblin Banner Aura"] = {
72077,
},
["BFGC Cleanup"] = {
72078,
},
["Frozen Orb Health Periodic"] = {
72079,
},
["Aggro aléatoire"] = {
72084,
},
["Surrender Or Else!: Despawn Summons"] = {
72085,
},
["Surrender Or Else!: Summons Master"] = {
72086,
},
["Kinetic Bomb Knockback"] = {
72087,
},
["Sol givrant"] = {
72090,
335960,
336389,
345631,
},
["Blood Orb Cast Visual"] = {
72099,
},
["Blood Orb State Visual"] = {
72100,
},
["Genn contre Sylvanas"] = {
72107,
},
["Bouclier de la banshee"] = {
72112,
},
["Complainte de la reine banshee"] = {
72113,
},
["Liam Sylvanas Dummy"] = {
72115,
},
["Shoot Liam"] = {
72116,
},
["Un'Goro Pylon Beam Effect - West"] = {
72117,
},
["Surrender Or Else!: Faceless of the Deep - Freeze Anim"] = {
72126,
},
["Un'Goro: Titan Vision (See Invis 03)"] = {
72127,
},
["Un'Goro: Titan Vision (See Invis 03) (5 sec duration)"] = {
72128,
},
["Un'Goro: Titan Invisibility (Invis 03)"] = {
72129,
},
["Spirit Activate Visual"] = {
72130,
},
["Annuler Présence de sang"] = {
72131,
},
["Douleur et souffrance"] = {
72133,
74115,
74116,
74117,
93581,
93605,
93608,
93609,
390689,
1215094,
},
["Gorerot Threat"] = {
72135,
},
["Gorerot Periodic"] = {
72136,
},
["Un'Goro Pylon Cosmetic - West"] = {
72138,
},
["Un'Goro Pylon Cosmetic - North"] = {
72139,
},
["Un'Goro Pylon Beam Effect - North"] = {
72140,
},
["Un'Goro Pylon Beam Effect - East"] = {
72141,
},
["Un'Goro Pylon Cosmetic - East"] = {
72142,
},
["Résidu de chancre orange"] = {
72144,
},
["Résidu de chancre vert"] = {
72145,
},
["Quest - J.D. Collie - Any Pylon Quest Completed"] = {
72150,
},
["Quest - J.D. Collie - Any Pylon Quest Completed Forcecast"] = {
72152,
},
["Soif étanchée"] = {
72154,
183848,
},
["Ramasser le spécimen chancreux"] = {
72155,
},
["Pétale-de-sang illusoire"] = {
72156,
},
["Quest Phase 06"] = {
72157,
},
["The Shaper's Terrace - Portal to Terrace Effect"] = {
72158,
},
["The Shaper's Terrace - Portal to Terrace"] = {
72159,
},
["The Shaper's Terrace - Portal to Marshal's Stand Effect"] = {
72160,
},
["The Shaper's Terrace - Portal to Marshal's Stand"] = {
72161,
},
["Retour auprès de Nablya"] = {
72165,
},
["Ever Watching From Above - Bloodpetal Aura"] = {
72168,
},
["Appel de bêtes de sang"] = {
72172,
72173,
72356,
72357,
72358,
},
["Pterreurdactyle illusoire"] = {
72174,
},
["Ever Watching From Above - Pterrordax Teleport Effect"] = {
72175,
},
["Lien de sang"] = {
72176,
72178,
72195,
72202,
161029,
161030,
276091,
355761,
355767,
355768,
355769,
355804,
357347,
359395,
359420,
359421,
359422,
465190,
},
["Célérité du pterreurdactyle"] = {
72177,
},
["Ever Watching From Above - Pterrordax Aura"] = {
72179,
},
["Aggro Nearest Slave"] = {
72180,
},
["Gorille illusoire"] = {
72181,
},
["Ever Watching From Above - Gorilla Teleport Effect"] = {
72182,
},
["Connaissances du gorille"] = {
72183,
},
["Connaissances de l’écrabouilleur"] = {
72184,
},
["Connaissances du foudroyeur"] = {
72185,
},
["Ever Watching From Above - Gorilla Kill Credit"] = {
72186,
},
["Ever Watching From Above - Gorilla Aura"] = {
72187,
},
["Dimeurtrodon illusoire"] = {
72189,
},
["Morsures sur des humanoïdes"] = {
72190,
},
["Body And Soul: Blue Flame"] = {
72614,
},
["Ever Watching From Above - Diemetradon Teleport Effect"] = {
72191,
},
["Ever Watching From Above - Diemetradon Kill Credit"] = {
72192,
},
["Ever Watching From Above - Pterrordax Kill Credit"] = {
72193,
},
["Ever Watching From Above - Diemetradon Aura"] = {
72197,
},
["Rage torturée"] = {
72203,
},
["Jump Charge Unit"] = {
72204,
82101,
86212,
124388,
124497,
},
["Mograine Forge Beam II"] = {
72209,
},
["Armure osseuse"] = {
72210,
},
["Summon Shadowmourne Bunny"] = {
72212,
},
["Invocation de la hache Deuillelombre"] = {
72213,
},
["Ballonnement gastrique"] = {
72214,
72219,
72231,
212383,
},
["Aura Piège de givre"] = {
72217,
80019,
},
["Chance au tirage"] = {
72221,
},
["Flèche maudite"] = {
72222,
},
["Explosion gastrique"] = {
72227,
},
["Esprit affaibli"] = {
72232,
191995,
},
["Invocation du général Vociguerre"] = {
72236,
},
["Ever Watching From Above - Bloodpetal Objective Complete Effect"] = {
72237,
},
["Invocation de Sylvanas"] = {
72238,
85150,
186524,
186551,
186563,
366540,
},
["Invocation du maître"] = {
72239,
167419,
},
["G.C. Eliminator"] = {
72240,
},
["Ever Watching From Above - Bloodpetal Teleport Effect"] = {
72241,
},
["Énergie à zéro + régénération à zéro"] = {
72242,
},
["Free The Captives: Summon Oomlot Shaman"] = {
72243,
},
["Tornade d'Ithis"] = {
72244,
},
["Summon Crenshaw"] = {
72245,
},
["Bombe en fer"] = {
72246,
72247,
},
["Discarded Supplies Call For Help Forcecast"] = {
72248,
},
["Feu des mers"] = {
72250,
},
["Marque du champion déchu"] = {
72254,
72255,
72256,
72260,
72293,
},
["Enlever Marques du champion déchu"] = {
72257,
},
["Tir de glace"] = {
72268,
},
["Vile Gas Trigger"] = {
72285,
},
["Invincible"] = {
72286,
},
["Vile Gas Trigger Summon"] = {
72287,
},
["Frost Infusion Quest Credit"] = {
72289,
},
["Lame imprégnée de givre"] = {
72290,
},
["Infusion de givre"] = {
72292,
},
["Réfugiés en train de manger"] = {
72294,
},
["Malleable Goo Summon"] = {
72298,
},
["Malleable Goo Summon Trigger"] = {
72299,
},
["Blood Beam Visual RLeg"] = {
72301,
},
["Blood Beam Visual LLeg"] = {
72302,
},
["Blood Beam Visual LHand"] = {
72303,
},
["Blood Beam Visual RHand"] = {
72304,
},
["Barrage de l'âme"] = {
72305,
},
["Twilight Bloodbolt Visual"] = {
72313,
},
["Cercle de destruction"] = {
72320,
},
["BFGC - Attempt to Start"] = {
72328,
},
["Jet de dague envenimée"] = {
72333,
},
["Rocket Delivery Impact"] = {
72337,
},
["Lancer une fusée de sauvetage"] = {
72339,
},
["Teleport Players on Victory"] = {
72340,
},
["Créature hallucinatoire"] = {
72341,
},
["Hallucination"] = {
72342,
72343,
72344,
150693,
150694,
150695,
150696,
154137,
154219,
154260,
154280,
188821,
188828,
188879,
188880,
188882,
201765,
203140,
220140,
400160,
},
["Lock Players and Tap Chest"] = {
72346,
72347,
},
["Invocation d'un bateau de sauvetage de la fusée"] = {
72348,
},
["BFGC Complete"] = {
72349,
},
["Liam Slain Dummy"] = {
72361,
},
["Puits de la corruption"] = {
72362,
},
["Chair corrompue"] = {
72363,
},
["Rocket Rescue Pack Blastoff"] = {
72364,
75710,
},
["Puissance de sang"] = {
72370,
72371,
},
["Terenas Menethil"] = {
72372,
},
["Fusées d'appoint allumées"] = {
72374,
},
["Call Out Target"] = {
72375,
},
["Nova de sang"] = {
72378,
72379,
72380,
257252,
323544,
332335,
454008,
1277694,
},
["Puissance de la tortue"] = {
72381,
125343,
125349,
},
["Turtle Power Channel"] = {
72382,
},
["Toucher corrompu"] = {
72383,
149207,
149209,
185494,
206019,
206020,
318785,
318788,
318875,
318880,
1240373,
},
["Despawn Forsaken"] = {
72384,
},
["Banshee Threat"] = {
72386,
},
["Banshee Periodic"] = {
72387,
},
["On Viewing Platform"] = {
72388,
},
["Désespoir"] = {
72390,
72391,
72393,
72395,
72396,
72397,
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
237725,
237728,
270830,
291910,
297548,
297555,
297556,
297574,
297582,
297593,
297598,
304634,
307359,
307375,
357144,
365220,
390147,
390157,
442300,
1249034,
1249035,
1265323,
1271469,
1297986,
1297992,
1307009,
1307032,
},
["Reverse Cast Turtle Ride"] = {
72394,
},
["Deuillegivre brisée"] = {
72398,
72399,
72405,
},
["Mutated Transformation Mirror Name"] = {
72401,
72402,
},
["Invocation de Deuillegivre brisée"] = {
72406,
72407,
73017,
73021,
74081,
},
["Rune sanglante"] = {
72408,
72409,
72410,
},
["Shadowmourne Quest Accept"] = {
72411,
},
["Champion forgé dans le givre"] = {
72412,
},
["Item - Icecrown Reputation Ring Melee"] = {
72413,
},
["Défenseur forgé dans le givre"] = {
72414,
},
["Item - Icecrown Reputation Ring Tank Trigger"] = {
72415,
},
["Sage forgé dans le givre"] = {
72416,
},
["Item - Icecrown Reputation Ring Caster Trigger"] = {
72417,
},
["Connaissance glaciale"] = {
72418,
},
["Item - Icecrown Reputation Ring Healer Trigger"] = {
72419,
},
["Invocation de Terenas"] = {
72420,
},
["Frappe tremblante"] = {
72422,
},
["Résurrection de masse"] = {
72423,
72429,
113134,
151170,
212036,
360447,
398418,
398427,
461532,
1215250,
},
["Infusion de vie"] = {
72424,
72465,
199380,
315603,
315668,
326683,
356188,
385940,
},
["Désespoir imminent"] = {
72426,
119583,
},
["Accablé par le désespoir"] = {
72428,
119584,
},
["Horreur de la souillure"] = {
72435,
341945,
},
["Gaseous Bloat Dummy Targeted"] = {
72437,
},
["Peste mutée"] = {
72451,
72454,
72745,
},
["Préservation de l'âme"] = {
72466,
},
["Invocation d'Alexandros"] = {
72468,
},
["Alexandros Spawn"] = {
72469,
},
["Chauve-souris de monte capturée"] = {
72472,
},
["Vol de retour"] = {
72473,
72849,
},
["HFS General Dummy"] = {
72474,
},
["HFS General Dummy Forcecast"] = {
72475,
},
["AI Cast HFS Master"] = {
72476,
},
["Invocation d'esprits"] = {
72478,
115148,
},
["Summon A-Me 01 Slow"] = {
72514,
},
["A-Me 01 Escort Quest Credit"] = {
72515,
},
["Summon A-Me 01 Med"] = {
72516,
},
["Summon A-Me 01 Fast"] = {
72517,
},
["Fournitures abandonnées, appel à l'aide"] = {
72519,
},
["Lancer le rhum ardent"] = {
72520,
},
["Shadowmourne Visual Low"] = {
72521,
},
["Shadowmourne Visual High"] = {
72523,
},
["Summon Pimento Vehicle"] = {
72524,
},
["Glace meurtrière"] = {
72531,
},
["Drapeaux de l'officier du sémaphore"] = {
72534,
},
["Appeler Megs"] = {
72547,
},
["Terenas Loses Inside"] = {
72572,
},
["Free The Captives: Dummy to Goblin On Death"] = {
72580,
},
["Barrage de roquettes"] = {
72587,
81529,
121961,
188719,
197016,
197017,
212772,
},
["Body And Soul: Summon Yngwie's Corpse"] = {
72592,
},
["Restauration de l'âme"] = {
72595,
73650,
},
["Invocation d'un griffon de Guet-du-Nord"] = {
72596,
72609,
},
["Tirer le corps d'Yngwie"] = {
72599,
},
["Force Cast Summon Gryphon"] = {
72600,
72610,
},
["Invocation de reine diablosaure"] = {
72601,
},
["Rocket Barrage Periodic Trigger"] = {
72602,
},
["Body And Soul: Send Spawn Event"] = {
72604,
},
["Body And Soul: AICast Throw Yngwie's Body"] = {
72605,
},
["Donner armure"] = {
72612,
},
["Naxxramas Teleport - Sapphiron Exit"] = {
72613,
},
["Lancer l'Armure de Maximillian"] = {
72616,
},
["Naxxramas Teleport - Sapphiron Entry"] = {
72617,
},
["Mutated Plague Clear"] = {
72618,
},
["Update Pimento's Spells"] = {
72626,
},
["Anti-Magic Zone (Small)"] = {
72628,
},
["Well of Souls (Small)"] = {
72630,
},
["Body And Soul: Yngwie's Body Dragging Aura"] = {
72631,
},
["Body And Soul: Yngwie's Body Dragging Trigger"] = {
72632,
},
["Body And Soul: Yngwie's Body Dragging Aura Offtime"] = {
72634,
},
["Body And Soul: Throw Yngwie's Body"] = {
72642,
},
["Body And Soul: AICast Send Spawn Event"] = {
72643,
},
["Body And Soul: Yngwie's Body Transform"] = {
72646,
},
["Body And Soul: Yngwie's Body - Master"] = {
72652,
},
["Saw Barrage Periodic Trigger"] = {
72653,
},
["Saw Barrage"] = {
72654,
},
["Body And Soul: Despawn Summons"] = {
72655,
},
["Body And Soul: Character Force Cast From Gossip"] = {
72656,
},
["Body And Soul: Create Yngwie's Body"] = {
72658,
},
["Lancer un morceau de hyène"] = {
72659,
},
["Pirates en feu"] = {
72660,
},
["Silithid Bait Spawns"] = {
72661,
},
["Quest Phase 07"] = {
72676,
},
["Invocation d'un silithide maté"] = {
72677,
},
["Force Player to Summon Captured Silithid"] = {
72678,
},
["Ame moissonnée"] = {
72679,
73028,
209087,
},
["Attraper un silithide"] = {
72681,
},
["Update Cathedral Auras"] = {
72683,
},
["Cannon Fodder Kill"] = {
72685,
},
["Rope Ladder - Port Side - Forcecast"] = {
72686,
80692,
},
["Rope Ladder - Port Side"] = {
72689,
80693,
},
["Rope Ladder - Starboard Side - Forcecast"] = {
72690,
},
["Rope Ladder - Starboard Side"] = {
72691,
},
["I Am a Rowboat (Breath)"] = {
72692,
},
["Town-In-A-Box: Under Attack: Fire Cannon - NPC"] = {
72695,
},
["I Am a Rowboat (Head)"] = {
72697,
},
["Charge Target Dest (No Log)"] = {
72700,
107981,
183537,
},
["Invocation d'un brise-marées"] = {
72707,
},
["Charge du brise-marée"] = {
72709,
},
["La chaloupe coule"] = {
72710,
},
["Invocation d'âmes"] = {
72711,
},
["Falric/Marwyn Spawn Aura"] = {
72712,
},
["Peau résistante"] = {
72723,
},
["Immunités de Valithria"] = {
72724,
},
["Frostmourne Despawn"] = {
72726,
},
["Cosmetic - Plague Strike State - Green"] = {
72727,
},
["Deuillegivre équipée"] = {
72729,
},
["Contrôler un Grouillant"] = {
72736,
},
["Faire tirer la batterie"] = {
72741,
},
["Will of the Forsaken Cooldown Trigger"] = {
72752,
},
["Northwatch Battery Impact"] = {
72755,
},
["PvP - Racial + PvP Trinket Shared Trigger (DPS + Tanks)"] = {
72757,
},
["Force Player to Ride Rocket Rescue Vehicle"] = {
72759,
},
["General Trigger 1 (Target Summoner)"] = {
72760,
},
["Gilneas - Carriage Ride"] = {
72761,
},
["Rocket Rescue Boat Entry Trigger"] = {
72765,
},
["Piste de phéromones"] = {
72766,
123106,
123120,
},
["Summon Carriage"] = {
72767,
},
["Odeur du sang"] = {
72769,
72771,
81690,
123857,
124389,
124390,
124434,
125478,
126063,
158712,
158713,
169752,
188504,
193532,
196801,
196828,
196838,
198800,
210663,
210664,
213887,
213888,
270588,
277679,
277731,
285564,
285646,
322871,
342794,
374030,
381799,
394080,
1265355,
1265399,
1310378,
1310428,
1310433,
1310434,
},
["Abracadavra !"] = {
72770,
},
["Invocation d'un cheval des montagnes robuste"] = {
72772,
},
["Forcecast Summon Stout Mountain Horse"] = {
72773,
},
["Gilneas - Tal'doren - Summon Lorna"] = {
72774,
},
["Gilneas - Tal'doren - Summon Godfrey"] = {
72775,
},
["Gilneas - Tal'doren - Summon Greymane"] = {
72776,
},
["Maître de Tal'doren"] = {
72777,
},
["Cosmetic - Plague Strike State - Red"] = {
72778,
},
["Last Stand Complete"] = {
72788,
72799,
},
["Learn Worgen Racials 1"] = {
72792,
},
["En cours de transformation"] = {
72794,
350175,
418584,
},
["Vainqueur couvegivre lié aux glaces"] = {
72807,
},
["Vainqueur couvegivre baigné de sang"] = {
72808,
},
["Tal'doren Event Cleanup"] = {
72818,
},
["Lorna Pings Crowley"] = {
72819,
},
["Forcecast Lorna Pings Crowley"] = {
72820,
},
["Godfrey Pings Crowley"] = {
72821,
},
["Forcecast Godfrey Pings Crowley"] = {
72822,
},
["Greymane Pings Crowley"] = {
72823,
},
["Forcecast Greymane Pings Crowley"] = {
72824,
},
["Forcecast Tal'doren Cleanup"] = {
72825,
},
["Forcecast Tal'doren Master"] = {
72829,
},
["Expérience volatile"] = {
72840,
},
["B.C. Eliminator: Fire Cannon - Cover"] = {
72844,
},
["Evitement de la peste"] = {
72846,
},
["Placer les Offrandes bénies"] = {
72853,
},
["Learn Two Forms"] = {
72857,
},
["Cosmetic - Stun (no Head Swirl)"] = {
72866,
388097,
},
["Morsure de worgen"] = {
72870,
},
["Drapeaux"] = {
72880,
},
["Infecté récemment"] = {
72884,
},
["Zombies vs. Super Booster Rocket Boots: Damage - Trigger"] = {
72885,
},
["Zombies vs. Super Booster Rocket Boots: Damage - Effect"] = {
72886,
},
["Super-bottes à fusée d'appoint"] = {
72887,
72891,
},
["Zombies vs. Super Booster Rocket Boots: Summon Spell"] = {
72889,
},
["Canon de Paxton"] = {
72894,
},
["Tir du canon de campagne"] = {
72896,
},
["Zombies vs. Super Booster Rocket Boots: AICast on Enter Seat"] = {
72897,
},
["Start Halls of Reflection Quest AE"] = {
72900,
},
["Forcecast Fire Cannon"] = {
72909,
},
["Cérémonie de téléporteur d'Arthas"] = {
72915,
},
["Lancer de bouclier de Maximillian"] = {
72916,
},
["Maximillian's Healing Aura"] = {
72917,
},
["Haut fait"] = {
72928,
72959,
186489,
186493,
216968,
229676,
253750,
254759,
298316,
328808,
392838,
},
["Transformation en zombie"] = {
72935,
},
["Three Little Pygmies: Summon Goblin Zombie - Oystein Nord"] = {
72936,
},
["Three Little Pygmies: Summon Goblin Zombie - Oystein Sor"] = {
72937,
},
["Three Little Pygmies: Summon Goblin Zombie - Oystein Ost"] = {
72938,
},
["Three Little Pygmies: Turtle Power"] = {
72939,
},
["Three Little Pygmies: Soul Missile"] = {
72941,
},
["Cosmetic - Explode, then Burn"] = {
72942,
317961,
},
["Zombies vs. Super Booster Rocket Boots: New Boots from Gossip"] = {
72948,
},
["Invocation d'un Orc en feu"] = {
72950,
},
["Force Player to Summon Rocket Rescue Boat"] = {
72956,
},
["Appel du brochepelle"] = {
72957,
},
["Ver pourri"] = {
72962,
},
["Morsure de mangeur de chair"] = {
72967,
},
["Rocket Boot Boost: Destroy Quest Accept"] = {
72970,
},
["Bottes-fusées imprégnées de poudre Kislapet'"] = {
72971,
74028,
},
["Grouillant contrôlé mentalement"] = {
72976,
},
["Force Player to Summon Mind-Controlled Swarmer"] = {
72977,
},
["Unleash Rageroar"] = {
72978,
},
["Force Player to Cast Event"] = {
72979,
},
["Tenue d'ogre rénovée"] = {
72984,
},
["Generic Gossip Trigger"] = {
72990,
},
["Volcanoth!: Earthquake"] = {
72993,
},
["Tranchant de l'ombre"] = {
72995,
},
["Force Player to cast Generic Gossip Trigger"] = {
72997,
},
["Volcanoth!: Bootzooka - Extra FX"] = {
73000,
},
["BFGC - Teleport Location 1"] = {
73002,
},
["BFGC - Teleport Location 2"] = {
73006,
},
["BFGC - Teleport Location 3"] = {
73007,
},
["BFGC - Teleport Location 4"] = {
73008,
},
["BFGC - Teleport Location 5"] = {
73009,
},
["BFGC - Teleport Location 6"] = {
73010,
},
["BFGC - Teleport Location 7"] = {
73011,
},
["Teleport to Action"] = {
73012,
},
["Éruption de l'ombre"] = {
73013,
},
["Éruption de givre"] = {
73014,
377608,
},
["Volcanoth!: Cosmetic Flame Breath"] = {
73016,
},
["Rogue Class Crit/Dodge Debuff"] = {
73059,
},
["Volcanoth!: Kill Credit"] = {
73060,
},
["Quest Phase 08"] = {
73065,
},
["Bottzooka"] = {
73066,
},
["Lancer une bouchée"] = {
73068,
},
["Provoquer la terreur"] = {
73070,
434151,
458478,
},
["Provocation de Morbidus"] = {
73075,
},
["Frostmourne Room Teleport Visual"] = {
73078,
},
["Volcanoth!: Fire Jet"] = {
73080,
},
["Déployer le Radiageigatron"] = {
73082,
},
["Invocation de Lilian Voss"] = {
73084,
91874,
202758,
202837,
},
["Summon Deathknell Scourge"] = {
73085,
},
["Invocation d'un mort-vivant aléatoire"] = {
73086,
},
["Mort imminente !"] = {
73090,
},
["Souffle volcanique"] = {
73097,
},
["Scarlet Cannibalize Tracking Aura"] = {
73099,
},
["Scarlet Cannibalize Spacer Aura"] = {
73101,
},
["Old Friends: Summon Flying Bomber"] = {
73105,
},
["Deathknell - Class Credit Periodic"] = {
73106,
},
["Deathknell - Class Credit Forcecast"] = {
73107,
},
["Laisse de Murloc"] = {
73108,
95847,
},
["Invocation de bondisseur Aileron noir capturé"] = {
73109,
},
["Summon Puddlejumper: Force Cast"] = {
73110,
},
["Old Friends: Giant Fireball Bunny State - Trigger"] = {
73111,
},
["Old Friends: Sassy Yell 02"] = {
73112,
},
["Volcanoth!: Flying Bomber's Rope Ladder"] = {
73116,
},
["Récolte"] = {
73123,
160333,
182302,
205190,
205192,
205676,
205677,
205679,
205680,
205681,
205682,
205683,
205684,
213393,
246731,
252179,
252180,
261857,
272615,
298985,
334828,
334855,
334857,
375491,
1241888,
1241889,
1242586,
1242671,
1242673,
1242679,
1242680,
1299380,
1308936,
},
["Volcanoth!: Imminent Death Area Controller"] = {
73125,
},
["Old Friends: Summon Giant Fireball Bunny"] = {
73127,
},
["Summon Zuni (Lvl 4) Aura"] = {
73130,
},
["Summon Zuni (Lvl 4)"] = {
73131,
},
["Aura de gardien de Zuni"] = {
73132,
},
["Têtard effrayé"] = {
73133,
},
["Tadpole Frightening Aura"] = {
73134,
},
["Old Friends: Quest Accept & Bind"] = {
73135,
},
["Summon Vine with Ground Burst"] = {
73136,
},
["Machine volante de Chipie"] = {
73137,
},
["Bâton de ronce"] = {
73141,
},
["Old Friends: Flying Bomber's Rope Ladder"] = {
73149,
},
["Invocation d'un infiltrateur worgen"] = {
73150,
},
["Runes vertes"] = {
73151,
},
["Old Friends: Despawn Summons"] = {
73153,
},
["Volcanoth!: Dummy to Sassy Hardwrench"] = {
73156,
},
["Fumée de vision de Vol’jin"] = {
73158,
},
["Jouer le film"] = {
73159,
93477,
107000,
110112,
226860,
226866,
226867,
228642,
228643,
228644,
278255,
279138,
279140,
280063,
285576,
285578,
292716,
298912,
298913,
298914,
298917,
298918,
298919,
298920,
298924,
325721,
328580,
340763,
350393,
359204,
364196,
},
["Vigilance"] = {
73162,
114030,
122710,
454679,
454680,
},
["Cosmetic - Corpse Explosion"] = {
73163,
251295,
},
["Ponction de Valanar"] = {
73164,
73165,
},
["Worgen Infiltrator - Summon Stealth Trail"] = {
73167,
},
["Rites de vision"] = {
73169,
},
["Tear Gas Periodic Trigger"] = {
73170,
},
["Old Friends: Area Trigger 1 Bunny to Character"] = {
73171,
},
["Old Friends: Giant Fireball Bunny Fiery End"] = {
73172,
},
["Call of the Shoveltusk <DND>"] = {
73175,
73176,
},
["Summon Worgen Dust Bunny"] = {
73179,
},
["Invocation de l'ombre d'Agamand"] = {
73180,
},
["Old Friends: Giant Fireball Bunny State - Visual 01"] = {
73181,
},
["Old Friends: Giant Fireball Bunny State - Visual 02"] = {
73182,
},
["Summon Shadow of Agamand - Force Cast"] = {
73183,
},
["Summon Shadow of Agamand (NPC Version)"] = {
73184,
},
["Old Friends: Sassy Yell 03"] = {
73185,
},
["Old Friends: Area Trigger 2 Bunny to Character"] = {
73186,
},
["Old Friends: Area Trigger 3 Bunny to Character"] = {
73187,
},
["Old Friends: Sassy Yell 04"] = {
73188,
},
["Old Friends: Flying Bomber's On Fire"] = {
73191,
},
["Old Friends: Flying Bomber's Smoking"] = {
73192,
},
["Volcanoth!: Volcanoth Dead Explosion"] = {
73193,
},
["Volcanoth!: Summon Volcanoth Dead Explosion Bunny"] = {
73194,
},
["Old Friends: Area Trigger 4 Bunny to Character"] = {
73195,
},
["Old Friends: Sassy Yell 05"] = {
73196,
},
["Old Friends: Area Trigger 5 Bunny to Character"] = {
73197,
},
["Old Friends: Sassy Yell 06"] = {
73198,
},
["Toys - Silithid Explosives"] = {
73199,
},
["Old Friends: Sassy Yell 07"] = {
73200,
},
["Old Friends: Area Trigger 6 Bunny to Character"] = {
73201,
},
["Old Friends: Bomber Speed Up"] = {
73203,
},
["Force Reaction Silithid"] = {
73204,
},
["See Quest Invis 4"] = {
73206,
82336,
84190,
85311,
88516,
88654,
92549,
97744,
102194,
102872,
104566,
104618,
105096,
105397,
106111,
108835,
110053,
113702,
127456,
},
["Détection des phéromones"] = {
73207,
},
["Summon Possessed Bloodtalon Thrasher"] = {
73208,
},
["Forcecast Summon Bloodtalon Thrasher"] = {
73209,
},
["Afficher miroir"] = {
73210,
},
["Faire exploser un silithide"] = {
73211,
},
["Emote - Shout (No Sheath)"] = {
73213,
},
["Téléprotation vers Narain Divinambolesque"] = {
73214,
},
["Hazzali Hive Credit Spell"] = {
73215,
},
["Old Friends: Area Trigger 7 Bunny to Character"] = {
73216,
},
["Old Friends: Sassy Yell 08"] = {
73217,
},
["Emote - Sit (No Sheath)"] = {
73220,
},
["Cornaline soutenue"] = {
73222,
},
["Cornaline délicate"] = {
73223,
},
["Cornaline miroitante"] = {
73224,
},
["Cornaline brillante"] = {
73225,
},
["Cornaline précise"] = {
73226,
},
["Zéphyrite solide"] = {
73227,
},
["Zéphyrite étincelante"] = {
73228,
},
["Zéphyrite orageuse"] = {
73229,
},
["Zéphyrite rigide"] = {
73230,
},
["Alicite subtile"] = {
73231,
},
["Alicite lisse"] = {
73232,
},
["Alicite mystique"] = {
73233,
},
["Alicite rapide"] = {
73234,
},
["Earthquake Trigger"] = {
73235,
},
["Alicite cassée"] = {
73239,
},
["Pierre de nuit souveraine"] = {
73240,
},
["Pierre de nuit changeante"] = {
73241,
},
["Pierre de nuit de défenseur"] = {
73242,
},
["Pierre de nuit intemporelle"] = {
73243,
},
["Pierre de nuit de gardien"] = {
73244,
},
["Pierre de nuit purifiée"] = {
73245,
},
["Pierre de nuit gravée"] = {
73246,
},
["Pierre de nuit luisante"] = {
73247,
},
["Pierre de nuit de représailles"] = {
73248,
},
["Pierre de nuit voilée"] = {
73249,
},
["Pierre de nuit fiable"] = {
73250,
},
["Pirate-Destroying Bomb Impact"] = {
73256,
},
["Bombe anti-pirates"] = {
73257,
75561,
},
["Hessonite polie"] = {
73258,
},
["Hessonite résolue"] = {
73259,
},
["Hessonite intaillée"] = {
73260,
},
["Hessonite mortelle"] = {
73262,
},
["Hessonite toute-puissante"] = {
73263,
},
["Hessonite féroce"] = {
73264,
},
["Hessonite adroite"] = {
73265,
},
["Hessonite téméraire"] = {
73266,
},
["Hessonite habile"] = {
73267,
},
["Hessonite adepte"] = {
73268,
},
["Hessonite raffinée"] = {
73269,
},
["Hessonite artistique"] = {
73270,
},
["Hessonite effilée"] = {
73271,
},
["Jaspe régalien"] = {
73272,
},
["Jaspe leste"] = {
73273,
},
["Jaspe dentelé"] = {
73274,
},
["Jaspe perforant"] = {
73275,
},
["Jaspe stable"] = {
73276,
},
["Jaspe énergique"] = {
73277,
},
["Jaspe foudroyant"] = {
73278,
},
["Jaspe surpuissant"] = {
73279,
},
["Jaspe zen"] = {
73280,
},
["Jaspe de sensei"] = {
73281,
},
["Rifle Stand"] = {
73282,
},
["Creature Sparkle Vision Aura"] = {
73283,
},
["Creature Sparkles"] = {
73284,
},
["Rifle Shouldered"] = {
73285,
},
["Fusil prêt"] = {
73286,
73911,
279953,
},
["Placer la bougie de signal"] = {
73287,
},
["Idle .1 sec"] = {
73289,
},
["Réparer la figurine de panthère démoniaque"] = {
73290,
},
["Stormsnout Burger Blast"] = {
73293,
},
["Fire of the Seas Energy Beam"] = {
73294,
},
["Summon Manifestation Aura"] = {
73295,
},
["Stamp Out Fire of the Seas"] = {
73296,
},
["Explosion givrante"] = {
73297,
321893,
},
["Régénération du mana démente"] = {
73299,
},
["Summon Zuni (Lvl 2)"] = {
73302,
},
["Summon Zuni (Lvl 2) Forcecast"] = {
73303,
},
["Aura ténébreuse"] = {
73304,
247836,
},
["Shadowy Aura - Uber"] = {
73305,
},
["Summon Lilian Voss (Guardian)"] = {
73306,
},
["Lilian's Brain Burst"] = {
73307,
},
["Lilian's Shadow Hop"] = {
73308,
},
["Lilian's Death Grip"] = {
73309,
},
["Alliance Defense Credit"] = {
73310,
},
["Summon Horde"] = {
73311,
},
["Summon 4 Horde"] = {
73312,
},
["Destrier de la mort cramoisi"] = {
73313,
},
["Invocation d'un bateau de sauvetage de la fusée de l'Alliance"] = {
73314,
},
["Force Player to Summon Rocket Rescue Boat A"] = {
73315,
},
["Illustre grand maître joaillier"] = {
73319,
},
["Illusion givre-née"] = {
73320,
},
["Level Up Effect - Blue"] = {
73322,
},
["Portail : Dalaran"] = {
73324,
135253,
},
["Saut de foi"] = {
73325,
92832,
92833,
95751,
97640,
97817,
173133,
335355,
335373,
335389,
336471,
346428,
346429,
384975,
440206,
441464,
441467,
441471,
441472,
},
["Tabard du porteur de Lumière"] = {
73326,
},
["Repel The Paratroopers: Summon Alliance Paratrooper"] = {
73327,
},
["Emote - Question (No Sheath)"] = {
73330,
},
["Complainte des Bien-nés"] = {
73331,
73332,
73333,
},
["Rappel de Vanira"] = {
73334,
},
["Rubis du feu d'enfer soutenu"] = {
73335,
},
["Rubis du feu d'enfer délicat"] = {
73336,
},
["Rubis du feu d'enfer miroitant"] = {
73337,
},
["Rubis du feu d'enfer brillant"] = {
73338,
},
["Rubis du feu d'enfer précis"] = {
73339,
},
["Saphir océan solide"] = {
73340,
},
["Saphir océan étincelant"] = {
73341,
},
["Saphir océan orageux"] = {
73343,
},
["Saphir océan rigide"] = {
73344,
},
["Ambréine subtile"] = {
73345,
},
["Ambréine lisse"] = {
73346,
},
["Ambréine mystique"] = {
73347,
},
["Ambréine rapide"] = {
73348,
},
["Ambréine cassée"] = {
73349,
},
["Œil de démon souverain"] = {
73350,
},
["Œil de démon changeant"] = {
73351,
},
["Œil de démon de défenseur"] = {
73352,
},
["Œil de démon intemporel"] = {
73353,
},
["Œil de démon de gardien"] = {
73354,
},
["Œil de démon purifié"] = {
73355,
},
["Œil de démon gravé"] = {
73356,
},
["Œil de démon luisant"] = {
73357,
},
["Œil de démon de représailles"] = {
73358,
},
["Œil de démon voilé"] = {
73359,
},
["Œil de démon fiable"] = {
73360,
},
["Topaze de braise polie"] = {
73361,
},
["Topaze de braise résolue"] = {
73362,
},
["Cosmetic - Parachute (Visual Only - Underwater Cancel)"] = {
73363,
},
["Topaze de braise intaillée"] = {
73364,
},
["Topaze de braise mortelle"] = {
73365,
},
["Topaze de braise toute-puissante"] = {
73366,
},
["Topaze de braise féroce"] = {
73367,
},
["Topaze de braise adroite"] = {
73368,
},
["Topaze de braise téméraire"] = {
73369,
},
["Topaze de braise habile"] = {
73370,
},
["Topaze de braise adepte"] = {
73371,
},
["Topaze de braise raffinée"] = {
73372,
},
["Topaze de braise artistique"] = {
73373,
},
["Topaze de braise effilée"] = {
73374,
},
["Emeraude de rêve régalienne"] = {
73375,
},
["Emeraude de rêve leste"] = {
73376,
},
["Emeraude de rêve dentelée"] = {
73377,
},
["Emeraude de rêve perforante"] = {
73378,
},
["Emeraude de rêve stable"] = {
73379,
},
["Emeraude de rêve énergique"] = {
73380,
},
["Emeraude de rêve foudroyante"] = {
73381,
},
["Emeraude de rêve surpuissante"] = {
73382,
},
["Emeraude de rêve zen"] = {
73383,
},
["Emeraude de rêve de sensei"] = {
73384,
},
["La loi, c'est moi"] = {
73385,
},
["Freak Out"] = {
73386,
},
["Jetez-les aux fers"] = {
73387,
},
["Repel The Paratroopers: Shoot - Cover"] = {
73388,
},
["Repel The Paratroopers: Counter"] = {
73390,
},
["Cosmetic - Alpha State 100%"] = {
73391,
},
["Totem de flot de mana"] = {
73393,
},
["Flot de mana"] = {
73394,
},
["Œil de chimère soutenu"] = {
73396,
},
["Œil de chimère délicat"] = {
73397,
},
["Œil de chimère miroitant"] = {
73398,
},
["Œil de chimère brillant"] = {
73399,
},
["Œil de chimère précis"] = {
73400,
},
["Œil de chimère solide"] = {
73401,
},
["Œil de chimère étincelant"] = {
73402,
},
["Œil de chimère orageux"] = {
73403,
},
["Œil de chimère rigide"] = {
73404,
},
["Œil de chimère subtil"] = {
73405,
},
["Œil de chimère lisse"] = {
73406,
},
["Œil de chimère mystique"] = {
73407,
},
["Œil de chimère rapide"] = {
73408,
},
["Œil de chimère cassé"] = {
73409,
},
["Don't Miss!"] = {
73411,
},
["Mine Disposal, The Goblin Way: See Invisibility 01"] = {
73415,
},
["Sacoche de grenades"] = {
73417,
},
["L'ambassadeur Gaines est pris en otage"] = {
73418,
},
["L'ambassadeur Gaines est libéré"] = {
73419,
},
["Mine Disposal, The Goblin Way: Satchel of Grenades - Effect"] = {
73425,
},
["See Invis 1"] = {
73426,
},
["Fierté de Kezan"] = {
73427,
},
["The Pride Of Kezan: Leaving Area Warning"] = {
73428,
},
["The Pride Of Kezan: Summon the Pride of Kezan"] = {
73430,
},
["The Pride Of Kezan: Force Cast Summon Bomber From Gossip"] = {
73431,
},
["Balafre de l'âme"] = {
73432,
},
["Invocation d'oracle mineur aileron noir capturé"] = {
73433,
},
["Summon Minor Oracle: Force Cast"] = {
73434,
},
["See Quest Invis 01 (Speckle)"] = {
73437,
},
["See Quest Invis 02 (Sparky)"] = {
73438,
},
["Speckle Invisibility"] = {
73439,
},
["Sparky Invisibility"] = {
73440,
},
["Invocation d'un chasseur d'insectes capturé"] = {
73441,
},
["Bulwark to Brill"] = {
73442,
},
["Sanders Hanging"] = {
73443,
},
["Sanders Foot Noose"] = {
73444,
},
["The Pride Of Kezan: Flight Speed Aura"] = {
73446,
},
["Chaînes d'asservissement"] = {
73447,
73448,
73449,
},
["Repose"] = {
73450,
},
["Lilian's Shadow Hop - Event"] = {
73453,
},
["The Pride Of Kezan: Parachute - Master"] = {
73455,
},
["Apprivoise une chauve-souris de la pénombre vampirique"] = {
73458,
},
["Tame Plagued Bruin"] = {
73459,
73462,
},
["Apprivoise une tisse-nuit vicieuse"] = {
73460,
},
["Apprivoiser une chauve-souris de la pénombre vampirique"] = {
73461,
},
["Apprivoiser une tisse-nuit vicieuse"] = {
73463,
},
["Diamant ombresprit véloce"] = {
73464,
},
["Diamant ombresprit chaotique"] = {
73465,
},
["Diamant ombresprit tonifiant"] = {
73466,
},
["Diamant ombresprit éternel"] = {
73467,
},
["Diamant ombresprit austère"] = {
73468,
},
["Diamant ombresprit nitescent"] = {
73469,
},
["Diamant ombresprit brasillé"] = {
73470,
},
["Diamant ombresprit revitalisant"] = {
73471,
},
["Diamant ombresprit de destruction"] = {
73472,
},
["Diamant ombresprit de puissance"] = {
73473,
},
["Diamant ombresprit énigmatique"] = {
73474,
},
["Diamant ombresprit impassible"] = {
73475,
},
["Diamant ombresprit lugubre"] = {
73476,
},
["Roquettes de la belette furieuse"] = {
73477,
},
["Prisme de feu"] = {
73478,
},
["Etranglement de Lilian"] = {
73479,
},
["The Pride Of Kezan: Gnomeregan Stealth Fighter On Fire"] = {
73481,
},
["Tonneau de camouflage"] = {
73482,
},
["Siphonner la vie"] = {
73488,
73489,
287372,
444476,
449017,
1224301,
1224303,
},
["The Pride Of Kezan: Pride of Kezan - Smoking"] = {
73490,
},
["Flot de flamme"] = {
73491,
87238,
159202,
159311,
175942,
175946,
261708,
},
["The Pride Of Kezan: Pride of Kezan - On Fire"] = {
73493,
},
["Anneau de jaspe"] = {
73494,
},
["Bague d'hessonite"] = {
73495,
},
["Pendentif d'alicite"] = {
73496,
},
["Sautoir en pierre de nuit"] = {
73497,
},
["Bague des lames"] = {
73498,
},
["Palourde abyssale"] = {
73500,
},
["Transformation de val'kyr"] = {
73501,
},
["Anneau des éléments guerroyants"] = {
73502,
},
["Bague de Moebius en élémentium"] = {
73503,
},
["Sautoir tressé en élémentium"] = {
73504,
},
["Œil des nombreuses morts"] = {
73505,
},
["Gardien en élémentium"] = {
73506,
},
["Rayon de pierre de nuit"] = {
73507,
},
["Explosombre"] = {
73510,
1231479,
},
["Echappement de la vapeur"] = {
73511,
},
["Char à vapeur lupin"] = {
73512,
},
["Cône de foudre"] = {
73515,
74088,
76518,
76519,
76635,
77614,
},
["Siege Tank Scraping Effect"] = {
73516,
},
["Téléportation vers Brouillecaboche"] = {
73517,
},
["Hyjal Intro Flight"] = {
73518,
},
["Hyjal Intro Port"] = {
73519,
},
["Anneau de destructeur en élémentium"] = {
73520,
},
["Médaillon effronté en élémentium"] = {
73521,
},
["Roi des sangliers"] = {
73522,
},
["Rigor mortis"] = {
73523,
357165,
1258619,
1258638,
1258640,
1315562,
},
["Val'kyr Resurrection"] = {
73524,
},
["Piège d'ombre"] = {
73525,
73529,
73530,
74282,
},
["Hawthorne Has Been Killed"] = {
73526,
},
["Nova de choc"] = {
73527,
},
["Hawthorne is Alive"] = {
73528,
},
["Let's Ride: Quest Accept"] = {
73532,
},
["Sea Witch Kill Credit"] = {
73534,
},
["Invocation d'un piège d'ombre"] = {
73539,
73540,
},
["Panthère démoniaque"] = {
73549,
},
["Gardien terrestre"] = {
73550,
},
["Serpent orné de joyaux"] = {
73551,
},
["Hibou onirique"] = {
73552,
},
["Lost Isles Mail Bird: Mail Bag - Throw"] = {
73554,
},
["Mailbox Bunny: Find Lost Isles Mail Bird"] = {
73557,
},
["Lost Isles Mail Bird: Mail Bag - Hold"] = {
73558,
},
["Décharge d'électricité"] = {
73560,
79879,
81055,
},
["Lost Isles Mail Bird: Aura Timer"] = {
73561,
},
["Malédiction de chair"] = {
73562,
},
["Entoilage d'avion"] = {
73563,
},
["Cosmetic - Stun (Permanent - Head Swirl Only)"] = {
73566,
},
["Kaja'Cola Gives You IDEAS! (TM): See Quest Dungeon Set 2.0 Invisibility"] = {
73568,
},
["Gallywix Labor Mine: Earthquake Trigger"] = {
73569,
},
["Gallywix Labor Mine: Earthquake Camera Shake"] = {
73570,
},
["Summon Zuni (Lvl 4) Forcecast"] = {
73571,
},
["Bombe spirituelle"] = {
73572,
134592,
134600,
134609,
134610,
191332,
218677,
218678,
218685,
226376,
226377,
226379,
226380,
247454,
247455,
1222459,
1222499,
1222507,
1242259,
},
["Ride Twinbraid's Flying Machine"] = {
73573,
},
["Force Player to Mount Flying Machine"] = {
73575,
},
["Invocation de la machine volante de Doublenattes"] = {
73577,
},
["Force Player to Summon Twinbraid's Flying Machine"] = {
73578,
},
["Invocation d'une bombe spirituelle"] = {
73579,
73581,
74299,
74300,
74302,
},
["Accrochez-vous !"] = {
73580,
74739,
86332,
1238034,
},
["Trigger Vile Spirit (Inside, Heroic)"] = {
73582,
},
["Kaja’Cola Zéro-Un"] = {
73583,
73599,
73605,
171388,
},
["Fjorn's Anvil - See Quest Invisibility 3 (On Summoner)"] = {
73586,
},
["Explosion de l'aile gauche"] = {
73587,
},
["Explosion de l'aile droite"] = {
73588,
},
["Vol'jin Speak Credit"] = {
73589,
},
["Annuler aura vol"] = {
73590,
},
["Flying Mission Kill Credit"] = {
73591,
},
["Quest Phase - Bael'dun is Burning"] = {
73592,
},
["Free Their Minds: See Quest Invisibility 01 - Ace"] = {
73593,
},
["Free Their Minds: See Quest Invisibility 02 - Izzy"] = {
73595,
},
["Free Their Minds: See Quest Invisibility 03 - Gobber"] = {
73597,
},
["Victime d'accident de machine volante"] = {
73600,
},
["Free Their Minds: Summon Ace"] = {
73601,
},
["Free Their Minds: Ace Freed"] = {
73602,
},
["Kaja'Cola Gives You IDEAS! (TM): Summon Assistant Greely"] = {
73603,
},
["Kaja'Cola Gives You IDEAS! (TM): Quest Complete"] = {
73604,
},
["Gallywix Labor Mine: See Invis & Summon Controller"] = {
73606,
},
["Kaja'Cola Gives You IDEAS! (TM): On First Summons Of Assistant Greely"] = {
73607,
},
["Free Their Minds: Resummon Ace"] = {
73608,
},
["Free Their Minds: Summon Izzy"] = {
73609,
},
["Free Their Minds: Resummon Izzy"] = {
73610,
},
["Free Their Minds: Summon Gobber"] = {
73611,
},
["Free Their Minds: Resummon Gobber"] = {
73612,
},
["Free Their Minds: Izzy Freed"] = {
73613,
},
["Free Their Minds: Gobber Freed"] = {
73614,
},
["Kaja'Cola Gives You IDEAS! (TM): Despawn Assistant Greely"] = {
73615,
},
["Kaja'Cola Gives You IDEAS! (TM): Summon Assistant Greely Controller"] = {
73616,
},
["Intimidé"] = {
73617,
164504,
262341,
328434,
},
["Poussière d’étoile"] = {
73619,
73622,
102173,
229110,
},
["Pointes en cornaline"] = {
73620,
},
["Le Perforateur"] = {
73621,
},
["Lunettes de soleil en strass"] = {
73623,
},
["Monocle de joaillier en saphir"] = {
73624,
73626,
},
["Monocle de joaillier en rubis"] = {
73625,
},
["Monocle de joaillier en ambre"] = {
73627,
},
["Cosmetic - Billowing Smoke Cloud (Large)"] = {
73628,
},
["Invocation : elekk d'exarque"] = {
73629,
120123,
},
["Invocation : elekk de grand exarque"] = {
73630,
},
["Kaja'Cola Gives You IDEAS! (TM): Dummy To Assistant Greely"] = {
73631,
},
["Gallywix Labor Mine: Despawn Summoned Friends"] = {
73632,
},
["Free Their Minds: Summon Ace Controller"] = {
73633,
},
["Free Their Minds: Despawn Ace"] = {
73634,
},
["Free Their Minds: Summon Izzy Controller"] = {
73635,
},
["Free Their Minds: Despawn Izzy"] = {
73636,
},
["Free Their Minds: Summon Gobber Controller"] = {
73637,
},
["Free Their Minds: Despawn Gobber"] = {
73638,
},
["Figurine du roi des sangliers"] = {
73639,
},
["Figurine de panthère démoniaque"] = {
73640,
},
["Figurine de gardien terrestre"] = {
73641,
},
["Figurine de serpent ornée de joyaux"] = {
73642,
},
["Figurine de hibou onirique"] = {
73643,
},
["Kaja'Cola Gives You IDEAS! (TM): Resummon Assistant Greely"] = {
73648,
},
["Moisson d'âmes"] = {
73654,
73823,
},
["Orbe du soleil"] = {
73658,
},
["Valley of Trials - Class Credit Periodic"] = {
73661,
},
["Valley of Trials - Class Credit Forcecast"] = {
73662,
},
["Emergency Fire Cue"] = {
73664,
},
["Poussière d'étoile N° 2"] = {
73667,
},
["Gardien de feu d'urgence"] = {
73668,
},
["Cosmetic - Eat Meat (no sparkles)"] = {
73669,
},
["Bael'dun Inferno"] = {
73670,
},
["Burnination"] = {
73671,
134907,
},
["Totem d'extraction de poison"] = {
73673,
73674,
},
["Burning Debris Aura"] = {
73677,
},
["Summon Durotar Riding Wolf"] = {
73678,
},
["Creuser dans les débris"] = {
73679,
},
["Déchaînement de la vie"] = {
73685,
},
["From Passenger - Eject All Passengers"] = {
73690,
},
["Summon Northwatch Caravan A"] = {
73691,
},
["Poings de la fournaise"] = {
73692,
101865,
101866,
101867,
126908,
126909,
126910,
224521,
224522,
},
["Entaille tranchante"] = {
73693,
99931,
270205,
280570,
388911,
388912,
},
["Rune de soins"] = {
73695,
89548,
198934,
198936,
372591,
},
["Faille du Vide"] = {
73698,
73699,
185043,
241675,
241677,
242833,
242960,
243062,
253035,
305244,
305339,
427315,
},
["Infusion de Vide"] = {
73700,
77461,
77470,
161578,
207048,
207058,
242848,
243416,
244300,
244303,
251623,
251692,
254580,
288525,
307334,
307377,
417327,
448157,
450088,
450089,
450090,
450093,
450612,
472531,
472533,
1214612,
1223874,
1232782,
1245960,
1248229,
1252641,
1252642,
1262508,
1264223,
1264229,
1266838,
1271081,
1287333,
1287336,
1287358,
},
["Pied marin"] = {
73701,
74516,
75966,
76377,
86672,
99828,
194615,
},
["Pierre d'âme de Splozombre"] = {
73702,
},
["Throw It On The Ground!: Summon Blastshadow's Soulstone Chest"] = {
73703,
},
["Cosmetic - Soulstone Resurrection"] = {
73704,
},
["Injured Razor Hill Grunt - Cancel Feign Death"] = {
73705,
},
["Throw It On The Ground!: Dummy To Assistant Greely"] = {
73711,
},
["Arthas Court of Bones Exit Dummy"] = {
73712,
},
["Refresh Zone Auras Court of Bones"] = {
73714,
},
["Leave Submerge Bunny"] = {
73716,
},
["Conductivité"] = {
73718,
139508,
298591,
298592,
298593,
1270723,
},
["See Frazzlecraz Cave-In"] = {
73720,
},
["Tempête grandissante"] = {
73721,
73722,
77518,
77544,
77545,
77557,
194912,
198299,
211805,
218552,
218553,
218557,
218563,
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
1242203,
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
1268684,
},
["Throw It On The Ground!: Blastshadow On Death"] = {
73723,
},
["[DND] Test Cheer"] = {
73725,
},
["Teleport Alliance Player"] = {
73727,
},
["Teleport Horde Player"] = {
73728,
},
["Drowned Screen Effect"] = {
73734,
78846,
79042,
},
["Strip Intro Invis"] = {
73735,
},
["Summon Northwatch Caravan B"] = {
73736,
},
["Summon Northwatch Caravan C"] = {
73737,
},
["Ping Questgiver"] = {
73738,
272675,
},
["Force Player Into Phase"] = {
73739,
},
["Summon Telescope 01 (Raggaran)"] = {
73741,
},
["Invocation de l'embarcation d'étude"] = {
73742,
},
["Wild Mine Cart Ride: Get Into The Mine Cart Trigger"] = {
73744,
},
["Wild Mine Cart Ride: Get Into The Mine Cart Effect"] = {
73745,
},
["Wild Mine Cart Ride: Summon Mine Cart"] = {
73746,
},
["Trajet en chariot de mine"] = {
73747,
86626,
},
["Force Cast Summon Survey Craft"] = {
73748,
},
["Send Naga Spawn Event"] = {
73749,
},
["Wild Mine Cart Ride: Exit - Master"] = {
73755,
},
["Quest Phase 09"] = {
73756,
},
["Marche sur l'eau"] = {
73757,
88256,
},
["Water Walk Splash Visual"] = {
73758,
},
["Wild Mine Cart Ride: Quest Accept"] = {
73759,
},
["Frappe de Naga"] = {
73760,
},
["Icecrown Player Power Increase Primer"] = {
73761,
},
["Summon Telescope 02 (Tekla)"] = {
73763,
},
["Summon Telescope 03 (Misha)"] = {
73764,
},
["Summon Telescope 04 (Zen'Taji)"] = {
73765,
},
["Wild Mine Cart Ride: Abandon Quest Check"] = {
73766,
},
["Wild Mine Cart Ride: Mine Cart Sound 01"] = {
73767,
},
["Wild Mine Cart Ride: Mine Cart Sound 02"] = {
73768,
},
["[DND] Salute Quest Valid"] = {
73770,
},
["[DND] Salute Quest Credit"] = {
73771,
},
["Longue-vue de Thonk"] = {
73817,
},
["[DND] Dance Quest Valid"] = {
73829,
},
["[DND] Dance Quest Credit"] = {
73830,
},
["[DND] Roar Quest Valid"] = {
73831,
},
["[DND] Roar Quest Credit"] = {
73832,
},
["[DND] Cheer Quest Credit"] = {
73833,
},
["[DND] Cheer Quest Valid"] = {
73834,
},
["[DND] Test Salute"] = {
73835,
},
["[DND] Test Roar"] = {
73836,
},
["[DND] Test Dance"] = {
73837,
},
["Release The Valves: Dummy to Bunny"] = {
73838,
},
["Cosmetic - Water Steam Impact (Forward Pitch 90 degrees)"] = {
73839,
},
["Invocation du loup"] = {
73840,
},
["Chasse"] = {
73841,
115959,
159148,
470468,
1245050,
1245054,
1252457,
1253219,
},
["Gain de réputation - boss tué"] = {
73843,
},
["Invocation d'une fée Solegrâce"] = {
73847,
},
["Invocation d'une petite fée Solegrâce"] = {
73848,
},
["Shredder Shutdown: Steamwheedle Shark On Death"] = {
73852,
},
["Flame Ring Visual 2"] = {
73853,
},
["Invocation des chiens de guerre"] = {
73854,
},
["Pile-crâne"] = {
73855,
},
["Maladie corruptrice"] = {
73865,
},
["The Kodo - Stun Wolf"] = {
73866,
},
["Sabots grondants"] = {
73868,
},
["KTC Oil Bot: Cutting Laser Cosmetic Periodic"] = {
73871,
},
["Coup de soleil"] = {
73872,
73874,
309295,
},
["Enveloppé de flammes"] = {
73876,
},
["Boss tape"] = {
73878,
73879,
91333,
91334,
183870,
},
["[DND] Test Stop Dance"] = {
73886,
},
["Good-bye, Sweet Oil: Summon Explosion Controller Bunny"] = {
73888,
},
["Bénédiction de l’esprit de l’air"] = {
73889,
},
["Good-bye, Sweet Oil: Explosions 02"] = {
73890,
},
["Good-bye, Sweet Oil: Explosions 03"] = {
73891,
},
["Gros bouton rouge"] = {
73892,
275549,
283388,
283392,
283393,
283890,
287792,
},
["Good-bye, Sweet Oil: See Quest Invisibility"] = {
73893,
},
["Good-bye, Sweet Oil: See Invis Controller"] = {
73894,
},
["Poil de Lo'shall"] = {
73897,
},
["Durotar Gothic - Lok'lub"] = {
73898,
},
["Frappe primordiale"] = {
73899,
79926,
},
["Good-bye, Sweet Oil: Explosion Check"] = {
73900,
},
["Durotar Gothic - Krella"] = {
73901,
},
["Good-bye, Sweet Oil: Explosions 01"] = {
73904,
},
["Good-bye, Sweet Oil: Character Camera Shake"] = {
73905,
},
["Coquille d'escargot"] = {
73907,
},
["Gail's Flirt Effect"] = {
73908,
},
["Gail's Flirt Aura"] = {
73909,
},
["Gear Scaling Trigger"] = {
73917,
},
["Fardeau du Crépuscule"] = {
73918,
},
["Durotar Quest Invis 1 - Wolf and Kodos"] = {
73919,
},
["Pluie guérisseuse"] = {
73920,
73921,
83504,
83505,
132763,
142923,
142924,
166387,
166388,
215729,
215730,
456366,
456770,
1297697,
1298679,
1307888,
},
["Costume de citoyenne"] = {
73923,
73925,
73928,
73930,
73932,
73934,
73936,
73938,
73940,
73942,
},
["Escape Velocity: Cage"] = {
73926,
},
["Motiver"] = {
73943,
73952,
73953,
74035,
74046,
74062,
74071,
74080,
75078,
75086,
75088,
81754,
90095,
91036,
},
["Teleport to West Colossal"] = {
73944,
},
["Attacher une longe"] = {
73945,
},
["Les esclaves sont libérés"] = {
73946,
},
["Escape Velocity: On Interact"] = {
73947,
},
["Escape Velocity: Rockets"] = {
73948,
},
["Téléportation de retour au camp"] = {
73949,
},
["Lift Drowned Thunder Lizard - Target"] = {
73950,
},
["Lift Drowned Thunder Lizard - Effect"] = {
73951,
},
["[DND] Persuaded"] = {
73954,
73955,
73960,
75075,
75106,
75107,
},
["Award Ysondre Kill Credit"] = {
73956,
},
["Invocation de fournitures du Crépuscule"] = {
73959,
},
["Icecrown - Reputation Ring - Strength Path"] = {
73961,
},
["Toxine aveuglante"] = {
73963,
},
["Escape Velocity: Create Single-Stage Booster Rockets"] = {
73966,
},
["Escape Velocity: Character Force Cast From Gossip"] = {
73967,
},
["Summon Hookshot Vehicle (Ground)"] = {
73969,
},
["Monter dans le véhicule harponné"] = {
73970,
},
["Invocation d'un provéditeur du Crépuscule"] = {
73971,
},
["Check for a Proveditor"] = {
73972,
},
["Poster Location Marker"] = {
73973,
74144,
},
["Vierge combattante naz'jar"] = {
73974,
77565,
78264,
},
["Souffle maléfique"] = {
73976,
93589,
},
["Bénédiction de Dadanga"] = {
73978,
},
["Recherche d'artéfacts"] = {
73979,
74642,
74643,
74644,
74645,
74646,
74647,
},
["[DND] Random Talk"] = {
73980,
73985,
},
["Oui"] = {
73982,
283978,
283985,
283996,
284008,
284043,
284045,
422093,
464027,
464028,
464029,
},
["Non"] = {
73983,
283980,
283986,
283997,
284009,
284044,
284046,
422095,
464035,
464037,
464038,
},
["Entraînement mental"] = {
73984,
73996,
},
["Choc profond"] = {
73987,
},
["Invocation d'une lame kor'kronne"] = {
73988,
},
["La tenue de footbombe ultime"] = {
73989,
},
["Balayage kor'kron"] = {
73990,
},
["Final Confrontation: On Interact - Summon"] = {
73991,
},
["Teleport to Road 01"] = {
73992,
},
["The Slave Pits: See Quest Invisibility 01"] = {
73993,
},
["Transformation de l'essai"] = {
73994,
},
["Réponse évasive"] = {
73995,
},
["Attaque éclair"] = {
73997,
74670,
74675,
155866,
179886,
179889,
179897,
185240,
185242,
190627,
190628,
236839,
238330,
238331,
238332,
238333,
},
["Contact irrégulier"] = {
73998,
},
["Actifs toxiques"] = {
73999,
},
["Se débarrasser des actifs toxiques"] = {
74000,
},
["Promptitude au combat"] = {
74001,
},
["Dégraissage"] = {
74003,
},
["Grillé auprès du boss"] = {
74004,
},
["Source de revenus"] = {
74005,
},
["Final Confrontation: Trade Prince Gallywix - Revenue Stream - Visual"] = {
74006,
},
["Avertissement : hors de la zone !"] = {
74007,
1242508,
},
["Répondez à la question !"] = {
74008,
74009,
},
["Réponse oui correcte"] = {
74010,
},
["Réponse oui incorrecte"] = {
74011,
},
["Réponse non correcte"] = {
74012,
},
["Réponse non incorrecte"] = {
74013,
},
["Final Confrontation: Ultimate Footbomb Uniform - Voluntary Exit - Effect"] = {
74014,
},
["Final Confrontation: Ultimate Footbomb Uniform - Voluntary Exit - Master"] = {
74015,
},
["Final Confrontation: Ultimate Footbomb Uniform - Involuntary Exit - Master"] = {
74016,
},
["Final Confrontation: Ultimate Footbomb Uniform - Involuntary Exit - Effect"] = {
74017,
},
["Annuler la main de Féplouf"] = {
74024,
},
["Quest Phase 10"] = {
74025,
},
["Warchief's Emissary: Teleport & Bind to Orgrimmar"] = {
74029,
},
["Raptor"] = {
74030,
},
["Un message pour Saurcroc : invocation de raptor"] = {
74031,
},
["Un message pour Saurcroc : acceptation de quête"] = {
74032,
},
["Mettre une affiche"] = {
74033,
74098,
},
["Motivé"] = {
74034,
197495,
257956,
334470,
},
["Invocation d'un flux d'énergie"] = {
74042,
82385,
90739,
},
["Energy Flux Visual"] = {
74043,
},
["Energy Flux Periodic"] = {
74044,
},
["Energy Flux Spawn Trigger"] = {
74047,
82377,
90741,
},
["Water Window Jump Through Visual"] = {
74048,
},
["Warchief's Emissary: Quest Accept"] = {
74049,
},
["Warchief's Emissary: Summon Captured Goblin 000"] = {
74050,
},
["Warchief's Emissary: Summon Captured Goblin 001"] = {
74051,
},
["Warchief's Emissary: Summon Captured Goblin 002"] = {
74052,
},
["Warchief's Emissary: Summon Captured Goblin 003"] = {
74053,
},
["Warchief's Emissary: Summon Captured Goblin 004"] = {
74054,
},
["Warchief's Emissary: Summon Captured Goblin 005"] = {
74055,
},
["Warchief's Emissary: Summon Captured Goblin 006"] = {
74056,
},
["Warchief's Emissary: Summon Captured Goblin 007"] = {
74057,
},
["Warchief's Emissary: Summon Captured Goblin 008"] = {
74058,
},
["Warchief's Emissary: Summon Captured Goblin 009"] = {
74059,
},
["Les Yeux de Lycanthoth"] = {
74060,
},
["Miasme de terreur"] = {
74061,
},
["Warchief's Emissary: Abandon Quest Check"] = {
74064,
},
["Warchief's Emissary: Despawn Captured Goblins"] = {
74065,
},
["Gelé !"] = {
74066,
},
["Tentacle vs Samir"] = {
74067,
},
["Ride Tentacle D"] = {
74068,
},
["Spawn Invisibility Aura"] = {
74069,
},
["Volcano: Fiery Boulder - South"] = {
74070,
},
["Volcano: Fiery Boulder - West"] = {
74072,
},
["Œil attentif du recruteur"] = {
74073,
},
["Siphon de peste"] = {
74074,
},
["Encens ardent"] = {
74075,
},
["Volcano: Fiery Boulder - North"] = {
74076,
},
["Invocation de l'esprit de Lo'gosh"] = {
74077,
},
["Invocation de l'esprit de Goldrinn"] = {
74078,
74474,
},
["Bénédiction élémentaire"] = {
74079,
75341,
},
["Wolf God Validation"] = {
74083,
},
["Force Player to Summon Wolf God"] = {
74084,
},
["Volcano: Fiery Boulder - East"] = {
74085,
},
["Détruire l'âme"] = {
74086,
},
["Assommer une recrue"] = {
74087,
},
["Appel d'une recrue"] = {
74089,
},
["Tuer tous les personnages-joueurs"] = {
74090,
},
["Goldrinn Shrine is Overrun"] = {
74091,
},
["EI Phase"] = {
74092,
},
["Phase - Quest Zone-Specific 16"] = {
74093,
},
["Phase - Quest Zone-Specific 17"] = {
74094,
},
["Phase - Quest Zone-Specific 18"] = {
74095,
},
["Phase - Quest Zone-Specific 19"] = {
74096,
},
["Phase - Quest Zone-Specific 20"] = {
74097,
},
["Invocation d'un citoyen d'Orgrimmar"] = {
74099,
},
["Life Savings: Teleport & Bind to the Lost Isles"] = {
74100,
},
["Volcanoth!: Quest Complete"] = {
74103,
},
["Vents solaires"] = {
74104,
74105,
74106,
74107,
74108,
74109,
309705,
309706,
425548,
425564,
425568,
},
["[DND] Create Motivateatron"] = {
74111,
},
["Volcanoth!: Quest Abandoned Bind"] = {
74113,
},
["En train de suivre"] = {
74114,
160757,
160760,
293039,
299719,
},
["Summon Poster Visual"] = {
74120,
74819,
},
["Venin débilitant"] = {
74121,
358447,
424614,
1295123,
1318893,
},
["Projection corrosive"] = {
74122,
81635,
81636,
87393,
219349,
},
["Creator Spell Test - Trigger 1"] = {
74124,
},
["Cosmetic - Purple Portal Glow"] = {
74127,
185040,
},
["Ride Tentacle E"] = {
74130,
},
["Tentacle vs Adarra"] = {
74131,
},
["Maîtrise"] = {
74132,
74226,
74238,
104338,
114585,
165485,
165535,
165824,
},
["Voile du ciel"] = {
74133,
74372,
74373,
79370,
},
["Pluie astrale"] = {
74134,
74135,
74365,
74366,
74370,
74371,
},
["Supernova"] = {
74136,
74137,
76670,
99112,
146815,
154135,
157980,
226739,
244598,
244601,
372373,
395196,
395199,
395201,
424139,
424140,
424146,
424180,
424376,
424377,
426015,
426016,
429162,
429164,
429169,
429170,
429171,
432957,
1232948,
1232973,
1232978,
1232986,
1253066,
1253069,
1253071,
},
["Invocation du rejeton de Braseros"] = {
74138,
},
["Ride Tentacle F"] = {
74139,
},
["Tentacle vs Mack"] = {
74140,
},
["Quest Invisibility Detection 123 KELP FOREST"] = {
74141,
},
["Feed Spawn of Smolderos"] = {
74142,
},
["Petit souffle de grandes flammes"] = {
74143,
76665,
},
["Kelp Forest Quest Invisibility Detection 1"] = {
74145,
},
["Kelp Forest Quest Invisibility Detection 2"] = {
74146,
},
["Kelp Forest Quest Invisibility Detection 3"] = {
74147,
},
["Prononcer un discours"] = {
74148,
74219,
74222,
},
["Starry Sky Visual"] = {
74149,
},
["Souffler une bulle"] = {
74151,
75746,
77825,
},
["Discours prononcé"] = {
74154,
74155,
74156,
},
["Jambe gauche"] = {
74157,
},
["Dead Gorloc"] = {
74158,
},
["Jambe droite"] = {
74159,
},
["Spawn of Smold Fed"] = {
74161,
},
["Boucherie du robot-boucher"] = {
74168,
},
["Cluster Cluck: Create Remote Control Fireworks"] = {
74171,
},
["Cluster Cluck: Character Force Cast From Gossip"] = {
74172,
},
["Déploiement du robot-boucher"] = {
74175,
},
["Invocation d'un robot-boucher vers le cadavre"] = {
74176,
},
["Cluster Cluck: Remote Control Fireworks Visual"] = {
74177,
},
["Twilight Firelance Equipped"] = {
74180,
},
["Battre des ailes"] = {
74183,
221186,
221188,
256469,
},
["Shoot Credit"] = {
74184,
},
["Réaction au tir"] = {
74185,
},
["Essence céleste supérieure"] = {
74186,
},
["Essence céleste inférieure"] = {
74187,
},
["Création d'un éclat des cieux"] = {
74188,
},
["Vitalité terrestre"] = {
74189,
},
["+7 à toutes les caractéristiques"] = {
74190,
},
["Caractéristiques renforcées"] = {
74191,
},
["Puissance inférieure"] = {
74192,
},
["Invocation de char"] = {
74203,
74204,
74205,
},
["[DND] Create Teleporter"] = {
74206,
},
["Perturbation élémentaire"] = {
74208,
},
["Lecture du discours"] = {
74209,
},
["Force exceptionnelle"] = {
74212,
104390,
},
["Armure puissante"] = {
74214,
},
["Hâte supérieure"] = {
74220,
74239,
104407,
104416,
},
["Chant du cœur"] = {
74224,
74225,
},
["Create Butcherbot Item"] = {
74227,
},
["Force Player to Create Butcherbot"] = {
74228,
},
["Ceveau embrumé"] = {
74233,
},
["Torrent de puissance"] = {
74241,
74242,
},
["Marche-vent"] = {
74243,
74244,
76534,
76557,
157411,
166646,
166812,
166841,
166842,
175362,
175367,
175368,
183480,
198905,
223242,
226728,
364944,
365080,
377860,
460478,
},
["Coup critique supérieur"] = {
74247,
74248,
},
["+8 à toutes les caractéristiques"] = {
74249,
},
["Caractéristiques sans pareilles"] = {
74250,
},
["Pas de l’assassin"] = {
74252,
},
["Marche-lave"] = {
74253,
},
["Maîtrise supérieure"] = {
74255,
},
["Retrouver l'artéfact"] = {
74257,
},
["Illustre grand maître enchanteur"] = {
74259,
},
["Servitor Freed"] = {
74260,
},
["Image miroir O"] = {
74261,
},
["Image miroir E"] = {
74262,
},
["Image miroir N"] = {
74263,
},
["Starfall State Visual"] = {
74265,
},
["Mana Shield State Visual"] = {
74266,
},
["Déguisement du Culte"] = {
74267,
92240,
},
["Pistage de coffres archéologiques"] = {
74268,
},
["Creuset du feu"] = {
74269,
},
["Dans la salle de Deuillegivre"] = {
74276,
},
["Ground Rockets Aura"] = {
74283,
},
["Apply Ground Rockets Aura"] = {
74285,
74286,
},
["Aura de feu"] = {
74287,
233958,
298616,
},
["Aura de terre"] = {
74288,
},
["Adds State Visual"] = {
74289,
},
["Aura d'air"] = {
74290,
},
["Invocation d'un bombardier (GT)"] = {
74291,
},
["Renforcement du Crépuscule"] = {
74292,
76685,
76692,
76693,
86724,
373179,
},
["Fire Validation"] = {
74293,
},
["Spiralung Shell"] = {
74298,
},
["Explosion de l'image"] = {
74301,
},
["Reset all Elemental Auras"] = {
74303,
},
["Earth Validation"] = {
74304,
},
["Air Validation"] = {
74305,
},
["Exploseur de char"] = {
74307,
74749,
},
["Water Validation"] = {
74308,
},
["Torche de Shandris"] = {
74309,
},
["GT Phase"] = {
74310,
},
["Tir de roquette"] = {
74311,
74430,
135536,
135537,
},
["Transfert astral"] = {
74312,
108271,
263786,
292158,
},
["Impact de roquette terrestre"] = {
74313,
},
["Summon Eye of Twilight Illusion"] = {
74315,
},
["Astral Shift Explosion Visual"] = {
74331,
74333,
90443,
},
["Force Player to Summon Eye of Twilight"] = {
74334,
},
["I am a Hook"] = {
74344,
182727,
},
["Filé par Kristoff"] = {
74351,
},
["Ailes des damnés"] = {
74352,
},
["Astral Familiar NE"] = {
74353,
},
["Astral Familiar NW"] = {
74354,
},
["Appel céleste"] = {
74355,
74362,
74364,
115948,
116094,
},
["Adds State Visual (orb)"] = {
74356,
},
["Détection de marqueur d'emplacement d'affiche"] = {
74357,
74358,
},
["Kristoff is Hanging from Chain"] = {
74360,
},
["Invocation Val'Kyr périodique"] = {
74361,
},
["Astral Familiar N"] = {
74363,
},
["Force Player to Summon Kristoff"] = {
74368,
},
["Rayon de flamme"] = {
74369,
},
["Rayon d'eau"] = {
74375,
},
["Trigger Spell: Kristoff Escapes"] = {
74376,
},
["Force Player to Trigger Kristoff Escape"] = {
74377,
},
["Cancel Kristoff Aura"] = {
74378,
94522,
},
["Lightning Beam"] = {
74380,
80409,
145743,
145971,
},
["Astral Rain Controller Spell"] = {
74381,
},
["Mana Shield Controller Spell"] = {
74382,
},
["Astral Familiar Controller Spell"] = {
74383,
},
["Vision de l'esprit"] = {
74385,
74391,
},
["Recueillement spirituel"] = {
74386,
},
["Trigger Spell: Attacked by Ogre"] = {
74387,
},
["Trigger Spell: Discover Apocrypha"] = {
74388,
},
["Force Player to Trigger Ogre Comment"] = {
74389,
},
["Force Player to Trigger Apocrypha Comment"] = {
74390,
},
["Goutte de lave"] = {
74394,
82641,
179192,
179193,
179197,
372209,
372210,
372211,
394966,
394967,
394968,
},
["Invocation d'un implorateur des flammes"] = {
74398,
},
["Cosmetic - Balance of Nature Impact"] = {
74408,
},
["Sceller le portail onirique"] = {
74409,
},
["Arena - Periodic Aura"] = {
74410,
},
["Champ de bataille - Atténuation"] = {
74411,
},
["Rappel d'urgence"] = {
74412,
75510,
75553,
},
["Capturer une âme de gordok"] = {
74415,
},
["Bubble Self"] = {
74416,
},
["Invocation d'un élémentaire de feu déchaîné"] = {
74418,
},
["Cosmetic - Storm Cloud Base"] = {
74419,
},
["Tir de projectile"] = {
74420,
74421,
74422,
107828,
148939,
381789,
},
["Invocation d'un élémentaire de tempête déchaîné"] = {
74423,
74773,
},
["Force Cast Summon Raging Fire Elemental"] = {
74424,
},
["Cosmetic - Lightning Strike"] = {
74425,
221102,
},
["Hover - Force Animation"] = {
74426,
},
["Post-Sea Monster Phase Binding"] = {
74427,
},
["Cosmetic - Ready Spell Directed State (Nature)"] = {
74428,
},
["Mack Bubble"] = {
74432,
},
["Transformation en vélin d'enchantement"] = {
74433,
},
["Summon Bubble Mack"] = {
74435,
},
["Ragnaros"] = {
74436,
},
["Forcecast Summon Ragnaros"] = {
74437,
},
["Samir Bubble"] = {
74442,
},
["Invocation de Samir"] = {
74443,
},
["Cancel Empowered Aura"] = {
74444,
},
["Val'kyr Carry"] = {
74445,
},
["Ysondre Invisibility Detection 1"] = {
74447,
},
["Bulle d'Adarrah"] = {
74448,
},
["Invocation d'Adarrah"] = {
74449,
86751,
},
["Invocation d'une robe de recrue"] = {
74451,
88001,
},
["Guide de flamme"] = {
74453,
},
["Bouclier de puissance XL-1"] = {
74458,
},
["Briny Ripper Quest Invisibility Detection 4567"] = {
74459,
},
["Aura sans interactions"] = {
74460,
},
["[DND] Boom"] = {
74461,
74463,
},
["Invis Soldiers"] = {
74462,
},
["Tremblement de la caméra"] = {
74464,
101106,
244340,
244341,
253224,
254270,
254272,
254952,
268949,
1277928,
1295013,
},
["Invocation d'un éboulement"] = {
74465,
74545,
},
["Invisibilité de l'élémentaire de feu déchaîné"] = {
74466,
},
["Détection de l'invisibilité de l'élémentaire de feu déchaîné"] = {
74467,
},
["Lightning Rod Aura 01"] = {
74468,
},
["Lightning Rod Aura 02"] = {
74469,
},
["Sac parachute"] = {
74471,
91835,
94210,
130888,
},
["Peur (garde)"] = {
74472,
},
["Parler"] = {
74473,
74548,
74549,
74913,
75234,
85192,
86781,
149738,
205580,
205581,
205582,
205584,
205585,
274798,
286065,
286140,
286247,
286249,
286250,
308215,
325998,
461362,
1216447,
1216448,
},
["Invocation de l'esprit de Lo'Gosh"] = {
74475,
},
["Invis Adarrah"] = {
74476,
},
["Invis Samir"] = {
74477,
},
["Invis Mack"] = {
74478,
},
["Quest Invisibility Detection 4567"] = {
74480,
},
["See Adarrah"] = {
74481,
},
["See Mack"] = {
74482,
},
["See Samir CAVE"] = {
74483,
},
["See Soldiers"] = {
74484,
},
["Transformation de cristal"] = {
74485,
},
["Diffuser le message de cristal"] = {
74486,
},
["Force Coilshell Sifter"] = {
74489,
},
["Messager de l'apocalypse"] = {
74491,
86619,
},
["Green Braid Channel"] = {
74492,
},
["Cuir sauvage"] = {
74493,
84950,
},
["Transe"] = {
74494,
1240179,
1332072,
1332073,
},
["MultiAttack Test"] = {
74499,
},
["Tactiques brillantes"] = {
74501,
74719,
},
["Marque d'affaiblissement"] = {
74502,
74505,
},
["Protection du médecin-général"] = {
74503,
},
["Val'kyr Carry (CAN CAST CHECK)"] = {
74506,
},
["Puissance siphonnée"] = {
74507,
},
["Facing Channel"] = {
74508,
116351,
275736,
},
["Vague repoussante"] = {
74509,
},
["Invocation d'un clone"] = {
74511,
91538,
93976,
98068,
98572,
99810,
99872,
102494,
105973,
146727,
171732,
},
["Donner des baies à manger"] = {
74513,
},
["Spot Infiltrator"] = {
74514,
},
["Forcecast Spot Infiltrator"] = {
74515,
},
["Illustre grand maître mineur"] = {
74518,
},
["Illustre grand maître herboriste"] = {
74520,
},
["Illustre grand maître dépeceur"] = {
74523,
},
["Fonte de la pyrite"] = {
74529,
},
["Fonte de l'élémentium"] = {
74530,
},
["Déflagration du Crépuscule"] = {
74533,
76194,
78121,
82723,
86369,
86371,
87947,
89280,
99148,
99393,
104504,
107583,
294707,
295667,
295738,
295895,
295896,
300657,
300681,
302386,
},
["Invocation d'un appât abyssal"] = {
74534,
},
["Hyjal en flammes"] = {
74535,
},
["Corde de l'appât abyssal"] = {
74536,
},
["Crochets empoisonnés"] = {
74538,
126634,
126636,
129462,
276216,
276217,
},
["Abyssal Ray Trigger"] = {
74539,
},
["Abyssal Ray Trigger Aura"] = {
74540,
},
["Attaque à la lame dentelée"] = {
74542,
87395,
128051,
131203,
143327,
143328,
145370,
145381,
155701,
277517,
277518,
1258207,
},
["Flamestrike Ground Aura"] = {
74543,
},
["Poison caustique"] = {
74544,
74547,
},
["Palmes hydrodynamiques"] = {
74546,
},
["Enorme explosion"] = {
74550,
},
["Invocation de braise ardente"] = {
74551,
},
["Invocation d'un élémentaire de roche"] = {
74552,
},
["Bandage en braise-soie"] = {
74556,
},
["Bandage épais en braise-soie"] = {
74557,
},
["Bandage de terrain : braise-soie dense"] = {
74558,
},
["Illustre grand maître secouriste"] = {
74560,
},
["Invocation d'un esprit de l'eau"] = {
74561,
},
["Combustion ardente"] = {
74562,
74607,
74610,
},
["Murloc Leash Visual"] = {
74563,
74568,
},
["'Summon' Tree"] = {
74565,
},
["Marque de combustion"] = {
74567,
},
["Abyssal Ride Rope, Hanging Behind"] = {
74570,
},
["Bénédiction d'Ysondre"] = {
74572,
},
["Ride Seat, Behind Starting"] = {
74573,
},
["Forcecast Abyssal Ride"] = {
74574,
},
["Éclair de cauchemar"] = {
74578,
189984,
200185,
204808,
206920,
212834,
222110,
225899,
247009,
425873,
},
["Forcecast Ride Rope"] = {
74580,
},
["Crise d'identité"] = {
74589,
},
["Explosion, Nature (3.0)"] = {
74605,
},
["Invocation d’un hippocampe abyssal"] = {
74609,
},
["Twilight Sermon Horde Start Event"] = {
74611,
},
["Twilight Sermon Alliance Start Event"] = {
74614,
},
["Flammes du Crépuscule"] = {
74616,
75931,
75932,
75938,
75939,
86199,
86228,
95822,
105572,
105579,
105580,
105605,
105607,
105610,
105611,
105612,
105613,
105614,
105615,
105652,
105653,
105654,
105655,
105656,
105657,
105659,
105661,
105662,
105663,
105700,
105703,
105705,
105817,
108049,
108050,
108051,
108053,
108076,
109681,
109682,
109703,
109704,
302387,
302388,
302390,
},
["Flamme bleue"] = {
74617,
190596,
267209,
},
["Sauvetage"] = {
74618,
74654,
75140,
155123,
186268,
189686,
193939,
194116,
208125,
208126,
210119,
210328,
220835,
220844,
220845,
230375,
230475,
233663,
235185,
239487,
242632,
243720,
244682,
245423,
245673,
252077,
254276,
255799,
258695,
259492,
263220,
264816,
265300,
265906,
266943,
267051,
270377,
272373,
272734,
273129,
273138,
273619,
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
283839,
283939,
284021,
284672,
286382,
288657,
297706,
310141,
310591,
311331,
327057,
330987,
334646,
337763,
350281,
354450,
354852,
355997,
358089,
358094,
359909,
363254,
367877,
370237,
371595,
374756,
374777,
383502,
386239,
387512,
389563,
400634,
415156,
415161,
418157,
421148,
429234,
431277,
431281,
431282,
431538,
435208,
439831,
443523,
448793,
452189,
459352,
464657,
468627,
471537,
473584,
474449,
1214622,
1216691,
1226248,
1227849,
1257535,
1257944,
1285812,
1286608,
1288510,
1288924,
1291579,
1309764,
},
["Summon Abyssal Everything"] = {
74619,
},
["Durak's Shield Visual"] = {
74621,
},
["Forcecast Abyssal Ride Rope"] = {
74628,
},
["Combustion périodique"] = {
74629,
},
["Flame Ring Visual"] = {
74632,
},
["Siège terrestre"] = {
74634,
74636,
},
["Frappe météore"] = {
74637,
74641,
74648,
74712,
74713,
74717,
74718,
98500,
98517,
171017,
171018,
171152,
171154,
171156,
396406,
396439,
396455,
396463,
396552,
396891,
},
["Ground Siege Summon"] = {
74639,
},
["Ground Siege Summon Trigger"] = {
74640,
},
["Bondir en avant"] = {
74652,
},
["Teleport to East Colossal"] = {
74655,
},
["Teleport Back To Dreamer's Rest"] = {
74656,
},
["Canalisation du bouclier de Durak"] = {
74662,
},
["Conduit un faon"] = {
74663,
},
["Faon blessé sauvé ou tué"] = {
74664,
},
["Abyssal Ride Rope, Hanging Close"] = {
74665,
},
["Abyssal Ride Rope, Hanging On Top"] = {
74666,
},
["Durak's Shield Transform Stage2"] = {
74667,
},
["Blitz Summon Trigger"] = {
74668,
},
["Invocation d'attaque éclair"] = {
74669,
},
["Vérification de la vitesse"] = {
74671,
},
["Event Success"] = {
74672,
},
["Event Fail"] = {
74673,
},
["Rallier un hippogriffe sauvage"] = {
74674,
},
["I am a Lantern"] = {
74676,
},
["Tyrus's Bindings"] = {
74677,
74678,
},
["Hold Tight Warning (Speed)"] = {
74679,
},
["Flux de canalisation"] = {
74697,
},
["Malveillance de Modgud"] = {
74699,
90170,
},
["Port Back to Abyssal Ledge"] = {
74700,
},
["Summon Erunak Rescue"] = {
74701,
},
["Forcecast Erunak Rescue"] = {
74702,
},
["Forcecast Abyssal Lure"] = {
74704,
},
["Invis Special Soldier"] = {
74705,
},
["See Special Soldier"] = {
74706,
},
["Quest Invisibility Detection 45678"] = {
74708,
},
["Force Cast Huge Explosion"] = {
74710,
},
["Abyssal Ride Rope, Connecting Hands"] = {
74711,
},
["Corne-Noire convaincu"] = {
74722,
},
["Summon Unbound Flamesparks"] = {
74723,
},
["Invocation de braconnier de la Horde"] = {
74727,
},
["Force Player to Summon Horde Poacher"] = {
74728,
},
["Leafy Wail"] = {
74729,
74737,
},
["Invocation d'un drake émeraude"] = {
74730,
75638,
},
["Ride Seat, Behind Holding"] = {
74731,
},
["Forcecast - Summon Unbound Flamesparks"] = {
74732,
},
["Ride Seat, Left Swimming"] = {
74733,
},
["Ride Seat, Right Swimming"] = {
74734,
},
["Gnomerconfidanse"] = {
74735,
},
["Souffle de drake né du vent"] = {
74736,
},
["Rallier un feu follet sauvage"] = {
74738,
},
["Virer à gauche"] = {
74740,
},
["Virer à droite"] = {
74741,
},
["Ride Seat, Behind Swimming"] = {
74743,
},
["Forcecast Ride Seat, Behind Swimming"] = {
74748,
},
["Rallier un tréant sauvage"] = {
74756,
},
["Pollard AOE Kill Credit"] = {
74757,
},
["Rotation du pistage"] = {
74758,
138525,
},
["Bouteille de grog"] = {
74759,
75541,
75542,
},
["Invocation d'un seigneur infernal dominé"] = {
74760,
},
["Cancel Pollard See Invis"] = {
74761,
},
["Subjuguer"] = {
74763,
116838,
126261,
151697,
250592,
258854,
263344,
263362,
275300,
308179,
315257,
423256,
434722,
434723,
},
["Bombe à radiations"] = {
74764,
},
["Speed Event"] = {
74765,
},
["Grande flèche bleue"] = {
74767,
80185,
87864,
},
["Tranchant crépusculaire"] = {
74768,
74769,
},
["Left Check"] = {
74770,
},
["Right Check"] = {
74771,
},
["Souffle de la tempête"] = {
74772,
85979,
85980,
220378,
220379,
220384,
278080,
375459,
388433,
392381,
394802,
395531,
395831,
400382,
436249,
436251,
436252,
},
["Force Cast Summon Raging Storm Elemental"] = {
74774,
},
["Star Shard State"] = {
74780,
},
["Cri engourdissant"] = {
74781,
},
["Shallow's End Invisibility Detection 1"] = {
74783,
},
["Lancer de clé"] = {
74785,
315101,
},
["Fissure et lave"] = {
74787,
},
["Anneau de feu"] = {
74788,
74825,
119541,
119544,
119549,
119567,
119573,
119590,
353082,
353084,
353102,
353103,
},
["GT Over Phase"] = {
74789,
},
["Horion stellaire"] = {
74791,
},
["Grip Loss"] = {
74794,
},
["Marque de consomption"] = {
74795,
},
["Cercle de flamme"] = {
74796,
},
["Bombe de peinture"] = {
74797,
},
["[DND] Quest Credit"] = {
74801,
75389,
96830,
96944,
97371,
97507,
97508,
97738,
97813,
120324,
120875,
412719,
},
["Consumption Periodic"] = {
74803,
},
["Invocation de Verinias"] = {
74804,
},
["Verinias Visual Transform"] = {
74805,
},
["Sombre souffle"] = {
74806,
248301,
248302,
252769,
252770,
254074,
254075,
1294280,
},
["Royaume crépusculaire"] = {
74807,
},
["Eclipse crépusculaire"] = {
74808,
},
["Invocation d'un portail du Crépuscule"] = {
74809,
86287,
86288,
86289,
},
["Quitter le royaume du Crépuscule"] = {
74812,
},
["Invocation d'un citoyen de Hurlevent"] = {
74820,
},
["Corporéité"] = {
74826,
74827,
74828,
74829,
74830,
74831,
74832,
74833,
74834,
74835,
74836,
},
["Mal de Modgud"] = {
74837,
},
["Bring on the Hate"] = {
74840,
},
["Forcecast Hate"] = {
74841,
},
["Surcape de Gnomeregan"] = {
74842,
},
["Summon Vashj'ir Fathom-Stalker"] = {
74843,
},
["Summon Naga AICast"] = {
74844,
},
["Summon Naga Aura"] = {
74845,
74995,
},
["Plaie hémorragique"] = {
74846,
113855,
135528,
296777,
326298,
},
["Surcape d'Orgrimmar"] = {
74847,
},
["Phase Shift 2: Intro Cave"] = {
74848,
},
["Phase Shift 3: Intro Cave"] = {
74849,
},
["Phase Shift 1: Intro Cave"] = {
74850,
},
["Aura de Cyclone de feu"] = {
74851,
},
["Hippogriffe flamboyant"] = {
74854,
74855,
74856,
},
["Forcecast Phase Shift 3: Intro Cave"] = {
74857,
},
["Forcecast Phase Shift 2: Intro Cave"] = {
74858,
},
["Summon Skardyn"] = {
74859,
},
["Summon Vashj'ir Fathom-Stalker (for NPC)"] = {
74861,
},
["Tyrus Blackhorn is Captive"] = {
74862,
},
["Faveur du Loa"] = {
74865,
75169,
},
["Chaînes de Fandral"] = {
74866,
76236,
},
["Enslave Gronn Cosmetic"] = {
74867,
74884,
456859,
},
["Summon Pollard"] = {
74874,
},
["Bubble Pollard"] = {
74877,
},
["Pollard Bind Sight Aura"] = {
74879,
},
["Free Tyrus Blackhorn From Bonds"] = {
74882,
},
["Corne-Noire est libéré"] = {
74883,
},
["Lier la vue à Pollard"] = {
74886,
},
["Trigger Murloc"] = {
74889,
76890,
},
["Statue instantanée"] = {
74890,
75055,
75058,
75731,
},
["Player Summon Pollard Aura"] = {
74891,
},
["Forcecast Summon Blackhorn"] = {
74892,
},
["Summon Pollard Naga"] = {
74893,
},
["Invocation de Fandral"] = {
74894,
},
["Forcecast Summon Fandral"] = {
74895,
},
["Chevaucher un Naga"] = {
74896,
75035,
},
["Cancel Zone Aura"] = {
74897,
},
["A Goblin In Shark's Clothing: On 50 Pct Health Boss Emote to Controller"] = {
74899,
},
["Emote - Attack Unarmed"] = {
74900,
100853,
},
["Tire un Naga mort"] = {
74901,
},
["Punting Season: Elemental Knockback"] = {
74902,
},
["Ramasser une grenouille de Sen'jin"] = {
74904,
74905,
},
["Phalange individuelle"] = {
74908,
223584,
},
["Coups déviés"] = {
74909,
},
["Personal Phalanx"] = {
74914,
},
["I am a Ladder"] = {
74915,
},
["Final Confrontation: Quest Complete"] = {
74916,
},
["Spy Frog State"] = {
74917,
},
["Rhinocéros laineux blanc"] = {
74918,
},
["Montée sur l'arbre"] = {
74920,
97363,
97427,
},
["Montée"] = {
74922,
93483,
240575,
259945,
263717,
},
["Warchief's Emissary: Character Force Cast From Gossip"] = {
74924,
},
["[DND] Bat Transform"] = {
74929,
},
["Bouclier de lumière"] = {
74930,
74938,
76573,
80747,
83697,
83698,
150762,
192018,
192022,
192035,
228162,
228270,
228272,
249711,
441127,
441132,
},
["[DND] Tiger Transform"] = {
74931,
},
["Givrelin algide"] = {
74932,
},
["Inspirez-les !"] = {
74934,
},
["Provoquez-les !"] = {
74935,
},
["Flattez-les !"] = {
74937,
},
["Aura algide de givrelin algide"] = {
74939,
},
["Climb Tree Seat 01"] = {
74940,
},
["Barrage de flèches enflammées"] = {
74945,
},
["Flame Arrow Barrage Periodic Trigger"] = {
74946,
},
["Fin du discours"] = {
74947,
},
["Discours du Crépuscule"] = {
74948,
},
["Remove Climbing Tree Aura"] = {
74949,
97364,
},
["Aura de Réfrigérer de givrelin algide"] = {
74957,
},
["Réfrigérer"] = {
74960,
},
["Inspiration"] = {
74961,
122852,
150697,
178690,
178694,
190495,
215962,
227098,
227099,
313388,
320105,
343591,
358837,
361950,
390676,
390677,
1217480,
1264102,
},
["Dément"] = {
74962,
173434,
173435,
220974,
220975,
},
["Dissensions"] = {
74963,
},
["Rouleau d'étoffe de braise-soie"] = {
74964,
},
["[DND] Summon Crab"] = {
74965,
},
["Ping"] = {
74966,
98073,
110166,
114391,
120510,
120602,
120603,
133482,
144353,
155683,
159713,
166339,
171579,
187018,
190305,
190320,
191491,
191922,
192080,
192137,
193182,
193438,
194156,
194254,
194276,
194309,
194460,
194502,
194893,
194928,
195438,
195554,
195790,
195840,
197004,
197085,
197086,
197236,
197351,
197768,
198264,
198302,
198328,
198366,
198556,
198561,
198568,
198579,
198584,
199029,
199106,
199487,
199893,
199908,
199964,
200231,
201306,
201388,
203290,
206791,
209369,
210090,
210190,
210740,
210741,
212607,
212715,
214043,
214823,
218222,
218248,
218528,
218586,
219105,
219431,
220545,
220853,
221271,
225647,
225672,
233800,
234087,
237745,
239506,
239509,
239510,
239983,
240182,
241448,
241685,
241686,
242744,
243927,
243938,
244008,
244110,
244344,
244744,
244870,
244905,
245511,
245901,
246572,
246732,
246847,
247449,
248027,
250045,
250046,
250935,
250936,
251209,
251268,
251489,
251507,
252292,
253958,
254056,
254057,
254085,
254141,
254368,
254553,
254555,
254698,
255699,
256029,
256045,
256131,
256463,
256648,
257064,
257203,
258005,
258164,
258716,
258991,
259030,
259062,
259063,
259166,
259262,
259460,
259465,
259657,
259775,
260453,
261532,
261980,
262186,
262345,
263091,
263195,
263283,
263565,
263580,
263965,
263966,
264413,
265260,
265617,
265620,
265622,
265718,
266917,
267826,
268228,
268238,
268354,
268386,
268560,
268785,
268786,
268787,
269852,
272607,
272608,
275238,
275307,
275308,
276668,
278166,
278228,
279528,
281968,
281969,
281970,
281971,
282148,
283212,
283286,
283287,
283293,
283294,
283300,
283301,
283302,
283303,
283304,
283305,
283712,
283713,
283714,
283715,
283716,
283717,
283721,
283723,
283724,
283726,
283727,
283728,
283729,
283730,
283731,
283732,
283733,
283734,
283735,
283737,
283738,
283739,
283742,
283743,
283746,
283747,
283748,
283749,
283750,
283751,
283753,
283754,
283755,
284096,
284166,
285963,
286528,
287205,
287625,
290077,
290078,
290079,
290080,
291321,
291785,
292193,
292647,
292960,
294207,
294447,
294531,
295994,
296109,
298003,
299097,
299270,
299786,
299787,
300520,
300521,
300837,
300930,
305354,
305355,
305511,
305520,
306491,
306496,
306497,
306522,
306570,
306612,
307900,
308563,
308918,
309691,
310009,
310342,
311602,
311645,
311652,
311656,
311661,
311664,
311666,
311667,
311668,
311954,
315064,
318411,
318412,
318414,
318415,
318416,
318417,
318422,
319604,
319677,
320745,
321971,
329718,
331684,
331740,
332622,
332623,
332624,
332625,
333013,
333036,
334088,
335281,
335380,
335385,
335386,
336466,
343586,
343587,
343639,
360234,
360238,
364508,
364559,
364712,
364877,
365447,
385338,
388543,
392267,
398924,
405913,
430917,
430940,
432261,
433512,
445793,
449914,
463116,
463117,
463118,
463119,
463120,
463121,
463122,
463123,
463124,
463126,
463127,
463128,
466589,
470688,
1225396,
1225439,
1230307,
1233774,
1238784,
1246133,
1256927,
1321643,
},
["Generic Mod Aura Vision - Quest Zone-Specific 01"] = {
74967,
},
["Generic Mod Aura Vision - Quest Zone-Specific 02"] = {
74968,
},
["Invocation d'une grenouille en phase"] = {
74970,
},
["Etat de la fusée éclairante rouge"] = {
74971,
},
["Brume grise"] = {
74972,
},
["Descente"] = {
74974,
75070,
75443,
98851,
99097,
99442,
169272,
169275,
169278,
169322,
172643,
218107,
240576,
342919,
342921,
342923,
445591,
},
["Vol de bourse"] = {
74975,
},
["Rugissement désorientant"] = {
74976,
377707,
},
["À vos grenouilles !"] = {
74977,
},
["Echo Isles: Unlearned Spy Frog Taxi"] = {
74978,
},
["Spy Frog Invisibility"] = {
74980,
},
["Double-lames"] = {
74981,
},
["See Spy Frog Invisibility"] = {
74982,
},
["Regard pétrifiant"] = {
74983,
86581,
86676,
133769,
133770,
133772,
140248,
200429,
200431,
257626,
257628,
258390,
263841,
270410,
373521,
374719,
392425,
392432,
461886,
461891,
},
["Piétinement puissant"] = {
74984,
136855,
147638,
147641,
176683,
206355,
216000,
227363,
227586,
228669,
228670,
322740,
382832,
434761,
449922,
454523,
1236559,
1236560,
1242270,
},
["Subdue Naga - TRIGGERED"] = {
74988,
},
["Summon Feathermoon Ancient"] = {
74989,
},
["Force Player to Summon Ancient"] = {
74991,
},
["Invocation d'un Troll redoutable"] = {
74992,
},
["Placer le totem de lien terrestre modifié"] = {
74994,
},
["Summon White Sand Crab"] = {
74997,
},
["Choix d'une arme"] = {
75000,
},
["Ruée bondissante"] = {
75002,
80585,
121190,
131942,
160072,
200396,
237564,
244991,
},
["Summon Spiketooth Eel"] = {
75003,
},
["Pincer"] = {
75004,
120468,
214053,
217394,
222180,
243563,
256065,
259462,
},
["Soumettre un Naga"] = {
75005,
},
["Invocation d'un Troll redoutable 2"] = {
75006,
},
["Encombré"] = {
75007,
75198,
79482,
130636,
206057,
},
["Summon Boss Sand Crab"] = {
75009,
},
["Saminbo's Totem Kill Credit"] = {
75010,
},
["Sambino's Totem Burrow"] = {
75013,
},
["Hurlement fou"] = {
75014,
},
["Malédiction des ombres"] = {
75015,
284256,
},
["Sol profané"] = {
75016,
117986,
117988,
117989,
118091,
143959,
143960,
143961,
144357,
237710,
237715,
306726,
306750,
306752,
306828,
314565,
1298457,
1298460,
1298462,
1298466,
1298591,
1298684,
1307210,
1307211,
1307212,
1307213,
1314196,
},
["Le fou de Zalazane"] = {
75018,
75496,
},
["Courroux du Crépuscule"] = {
75019,
75020,
},
["Regard prismatique"] = {
75021,
},
["I am a Trampoline"] = {
75022,
},
["Ruée de flamme"] = {
75024,
75025,
248368,
248369,
},
["Bwonsamdi's Entrance Effect"] = {
75028,
},
["Force Player Ride Naga"] = {
75030,
},
["Totem modifié à proximité"] = {
75036,
},
["Forceitem Random Earth Totem"] = {
75037,
},
["Tiki Warrior Glow Visual"] = {
75041,
},
["Tiki Warrior Activate Effect"] = {
75053,
},
["Corruption ténébreuse"] = {
75054,
},
["Heurt d'empalement"] = {
75056,
75057,
},
["Focalisation critique"] = {
75060,
191328,
215107,
372013,
},
["Goût de la corruption"] = {
75061,
},
["Division crépusculaire"] = {
75063,
},
["Coup sec sur le rênes"] = {
75067,
},
["Fixate Effect"] = {
75071,
},
["Inferno Ping"] = {
75072,
},
["Volontaire"] = {
75076,
},
["Chaleur brûlante"] = {
75077,
75083,
77768,
82301,
92934,
157973,
308094,
326332,
369006,
421639,
451898,
},
["Faveur de Bwonsamdi"] = {
75080,
272122,
277237,
278296,
284446,
284568,
285981,
288189,
289169,
290373,
},
["Tambours de guerre de Vol’jin"] = {
75082,
75102,
},
["Boon of Bwonsamdi - Force Cast"] = {
75085,
},
["Forceitem Sambino's Earthbind Totem"] = {
75087,
},
["Placer le totem de griffes de pierre modifié"] = {
75089,
},
["Placer le totem de force de la Terre modifié"] = {
75090,
},
["Placer le totem de peau de pierre modifié"] = {
75091,
},
["Climbing Tree Effects"] = {
75092,
},
["Forceitem Sambino's Stoneclaw Totem"] = {
75093,
},
["Forceitem Sambino's Stoneskin Totem"] = {
75094,
},
["Forceitem Sambino's Strength of Earth Totem"] = {
75095,
},
["Invocation d'un esprit du tonnerre"] = {
75096,
},
["Waltz Right In: Mook Disguise"] = {
75098,
},
["Bouclier de Zalazane"] = {
75099,
75223,
75497,
},
["Toshe's Vortex"] = {
75104,
},
["Restes de Zalazane"] = {
75105,
},
["Invocation de Bwonsamdi"] = {
75108,
244684,
254160,
254165,
272644,
},
["Toshe's Vortex Trigger"] = {
75109,
},
["RC Car (Blue) Look and Pacify"] = {
75110,
},
["Commande du Cogn’Baff de course bleu"] = {
75111,
},
["Invocation du vortex de Toshe"] = {
75112,
},
["Bond de l'ours"] = {
75119,
},
["Life of the Party: PC - Bubbly"] = {
75122,
},
["Life of the Party: PC - Dance"] = {
75123,
},
["Life of the Party: PC - Hors D'Oeuvres"] = {
75124,
},
["Déchaînement de lames"] = {
75125,
75126,
93372,
93373,
125301,
125310,
125312,
125325,
125327,
166748,
166849,
358496,
358501,
},
["Kill Frostmourne Players"] = {
75127,
},
["Kezan Citizen on Bleachers: Throw Kaja'Cola Can"] = {
75133,
},
["Rob-fusée mécanique bleu"] = {
75134,
},
["Petite poupée de chiffon bleue"] = {
75135,
},
["Portail éthérien"] = {
75136,
},
["Lancer d'ours"] = {
75139,
97395,
},
["Rêve de Mur-Céleste"] = {
75141,
},
["Rêve du Tréfonds"] = {
75142,
},
["Rêve d'Hyjal"] = {
75144,
},
["Rêve de Ragnaros"] = {
75145,
},
["Rêve d'Azshara"] = {
75146,
},
["Esprit du tigre"] = {
75147,
},
["Filet en braise-soie"] = {
75148,
75247,
},
["Fil ensorcelé fantomatique"] = {
75149,
75255,
},
["Fil ensorcelé fantomatique puissant"] = {
75150,
75310,
},
["Fil ensorcelé enchanté"] = {
75151,
75250,
},
["Fil ensorcelé enchanté puissant"] = {
75152,
75309,
},
["Souffle de spores"] = {
75153,
170411,
172728,
},
["Illustre grand maître tailleur"] = {
75157,
},
["Déchirure sanglante"] = {
75160,
},
["Griffure tournoyante"] = {
75161,
},
["Aura de l'esprit du tigre"] = {
75165,
},
["Aura de l'esprit du tigre (cavalier)"] = {
75166,
},
["Annulation de l'esprit du tigre"] = {
75167,
},
["Voile de la matriarche"] = {
75179,
},
["Detect QZS 3"] = {
75180,
},
["Invocation de Zen'tabra"] = {
75181,
142430,
},
["Force Cast Summon Zen'tabra"] = {
75182,
},
["Défaire de l'étoffe de braise-soie"] = {
75183,
},
["Zen'tabra Cue"] = {
75185,
},
["Force Cast Spirit of the Tiger"] = {
75186,
},
["Invocation de la matriarche des tigres"] = {
75187,
},
["Force Cast Summon Tiger Matriarch"] = {
75188,
},
["Monter sur une tortue de mer"] = {
75189,
},
["Ping Zen'tabra"] = {
75195,
},
["Force Cast Ping Zen'tabra"] = {
75196,
},
["Zen'tabra Credit"] = {
75197,
},
["Despawn Turtle"] = {
75200,
},
["Brise-flammes"] = {
75206,
},
["Hippocampe de Vashj’ir"] = {
75207,
},
["Création de la boîte à tabards"] = {
75209,
},
["Erunak's Meatstick Visual"] = {
75210,
},
["Nettoyage à la flamme"] = {
75211,
87373,
},
["Controller Summon Zen'tabra Trigger"] = {
75212,
},
["Boss Emote & No Summon Aura"] = {
75213,
},
["Tiki Mask Visual 01"] = {
75214,
75228,
},
["[DND] Travel Transform"] = {
75216,
},
["Erunak's Meatstick Ping"] = {
75217,
},
["Invocation de flamme"] = {
75218,
75222,
75232,
75233,
93777,
93778,
93779,
404723,
},
["Tiki Mask Visual 02"] = {
75219,
75229,
},
["Tiki Mask Visual 03"] = {
75220,
75230,
},
["Increased Mod Detected Range"] = {
75224,
76651,
},
["Invocation d’ombreflamme"] = {
75225,
448013,
448028,
},
["Love Heart - Generic"] = {
75226,
176795,
281108,
},
["Invocation d'un sanglier de feu"] = {
75227,
},
["Ombreflamme invoquée"] = {
75235,
},
["Meatstick Transform"] = {
75236,
},
["Nova d’ombreflamme"] = {
75238,
169035,
169036,
203346,
222575,
222576,
410139,
},
["Snuffle Cue"] = {
75239,
},
["Piétinement réverbérant"] = {
75241,
360213,
},
["Coup de poing de roche"] = {
75242,
263622,
},
["Phase - Quest Zone-Specific 9 - Emerald Dream"] = {
75243,
},
["Entaille"] = {
75244,
130524,
132966,
158083,
168383,
168598,
170371,
185497,
189067,
203782,
203783,
223473,
260058,
261044,
263333,
290434,
290755,
294183,
298580,
341889,
341931,
357082,
387238,
392465,
395028,
406765,
428679,
431147,
455148,
1215092,
1217079,
1223617,
1236626,
1253926,
1253941,
1253959,
1253964,
1254039,
1254380,
1323252,
1328940,
1332548,
},
["Trait de l'ombre ardent"] = {
75245,
75246,
},
["Ceinture en morte-soie"] = {
75248,
},
["Brassards en morte-soie"] = {
75249,
},
["Epaulières en morte-soie"] = {
75251,
},
["Bottes en morte-soie"] = {
75252,
},
["Gants en morte-soie"] = {
75253,
},
["Jambières en morte-soie"] = {
75254,
},
["Capuche en morte-soie"] = {
75256,
},
["Robe en morte-soie"] = {
75257,
},
["Ceinture soignesprit"] = {
75258,
},
["Brassards soignesprit"] = {
75259,
},
["Epaulières soignesprit"] = {
75260,
},
["Bottes soignesprit"] = {
75261,
},
["Gants soignesprit"] = {
75262,
},
["Jambières soignesprit"] = {
75263,
},
["Sac en braise-soie"] = {
75264,
},
["Sac surnaturel"] = {
75265,
},
["Capuche soignesprit"] = {
75266,
},
["Robe soignesprit"] = {
75267,
},
["Sac d'expédition d'Hyjal"] = {
75268,
},
["Ceinture vicieuse en tisse-feu"] = {
75269,
},
["Brassards vicieux en braise-soie"] = {
75270,
},
["Balayage lacérant"] = {
75271,
181346,
288516,
308938,
311748,
1312026,
},
["Crépuscule filtrant"] = {
75274,
75317,
75318,
104534,
104537,
},
["Turtle Timer Aura"] = {
75276,
},
["Turtle Timer Expired"] = {
75277,
},
["Invocation d'un requin"] = {
75278,
},
["Attaquer la tortue"] = {
75279,
},
["Red Radiation Large"] = {
75280,
},
["Summon Turtle Death Bunny"] = {
75281,
},
["Ride Shark"] = {
75282,
},
["Sang de tortue"] = {
75283,
},
["Summon Vashj'ir Fathom-Stalker (for QGs)"] = {
75284,
},
["Area Remove Phase 3 and Invis 3"] = {
75286,
},
["Robe noire en braise-soie"] = {
75288,
},
["Haut-de-forme de la bonne société"] = {
75289,
},
["Brassards vicieux en tisse-feu"] = {
75290,
},
["Epaulières vicieuses en braise-soie"] = {
75291,
},
["Epaulières vicieuses en tisse-feu"] = {
75292,
},
["Ceinture vicieuse en braise-soie"] = {
75293,
},
["Bottes vicieuses en tisse-feu"] = {
75294,
},
["Gants vicieux en braise-soie"] = {
75295,
},
["Gants vicieux en tisse-feu"] = {
75296,
},
["Bottes vicieuses en braise-soie"] = {
75297,
},
["Ceinture des profondeurs"] = {
75298,
},
["Ceinture sans rêve"] = {
75299,
},
["Braies des cauchemars guéris"] = {
75300,
},
["Culotte léchée par les flammes"] = {
75301,
},
["Pantalon vicieux en tisse-feu"] = {
75302,
},
["Robe vicieuse en tisse-feu"] = {
75303,
},
["Capuche vicieuse en tisse-feu"] = {
75304,
},
["Robe vicieuse en braise-soie"] = {
75305,
},
["Capuche vicieuse en braise-soie"] = {
75306,
},
["Pantalon vicieux en braise-soie"] = {
75307,
},
["Sac illusoire"] = {
75308,
},
["Tsunami"] = {
75311,
76045,
76560,
76567,
89183,
},
["Tsunami Knockback"] = {
75312,
},
["Faire résonner le gong rituel"] = {
75313,
},
["Omen Event Credit"] = {
75319,
},
["Flamme de Valiona"] = {
75321,
},
["Hymne réverbérant"] = {
75322,
75323,
},
["Targeted Remove from Phase 3"] = {
75324,
},
["Two If By Boat: Force Cast from Gossip - Horde"] = {
75325,
},
["Two If By Boat: Force Cast from Gossip - Alliance"] = {
75326,
},
["Transfert du Crépuscule"] = {
75328,
85556,
86202,
86293,
86360,
88436,
89684,
92850,
93051,
93053,
93064,
106368,
106369,
},
["Lévitation de la voix des esprits"] = {
75333,
},
["Two If By Boat: Summon Water Explorer"] = {
75335,
},
["Explorateur de l'eau"] = {
75337,
},
["Pointe de terre"] = {
75339,
76603,
77975,
80117,
89398,
90302,
90625,
94974,
95729,
160165,
160166,
167055,
167056,
169317,
248360,
248361,
270431,
275184,
275188,
275194,
275242,
364023,
375411,
381358,
381360,
381361,
381362,
393458,
394978,
394980,
394981,
394986,
457336,
1261264,
1284020,
},
["Zone cauchemardesque"] = {
75340,
},
["Epieux de chasse de Toshe"] = {
75342,
},
["Invocation du ballon d’air de Sambino"] = {
75345,
},
["Gonfler d'air le ballon"] = {
75346,
},
["Ombres torpides"] = {
75348,
75350,
75351,
},
["Gnaws Tooth"] = {
75352,
},
["Turtle Frag"] = {
75353,
},
["Hurlement horrible"] = {
75355,
84813,
452440,
452441,
452442,
467639,
},
["Coups de poing"] = {
75356,
394019,
},
["Two If By Boat: Summon Water Traveler"] = {
75357,
},
["Voyageur de l'eau"] = {
75358,
},
["Brandy vieilli"] = {
75359,
},
["Frappe d'abordage"] = {
75361,
},
["Rapière rouillée"] = {
75363,
82595,
},
["Gros badaboum"] = {
75364,
270935,
},
["Bwonsamdi Bones Dot"] = {
75373,
},
["Bwonsamdi Bones Periodic Fear"] = {
75374,
},
["Turtle Parts 01"] = {
75375,
},
["Turtle Parts 02"] = {
75376,
},
["Charge de Bwonsamdi"] = {
75377,
},
["Burrow Visual"] = {
75379,
95319,
202496,
},
["Pourparrrlers !"] = {
75380,
},
["Saminbo's Air Balloon Kill Credit"] = {
75386,
},
["Petit tapis en étoffe lunaire"] = {
75387,
},
["Rouille coupante"] = {
75388,
},
["Création d'un appât à requin"] = {
75390,
},
["Invocation d'appât à requin"] = {
75393,
},
["Appât de Ronge-la-mort"] = {
75394,
},
["Coup de planche"] = {
75395,
82599,
},
["Effacer les affaiblissements"] = {
75396,
131998,
},
["Entraînement à l'agilité"] = {
75397,
},
["Blazing Trainer Credit"] = {
75398,
},
["Summon Bloodthirsty Shark"] = {
75399,
},
["Appât à requin"] = {
75400,
},
["Force Creator Ping Bunny"] = {
75401,
},
["Master Ping Sack"] = {
75402,
},
["Sack Ping Shark"] = {
75403,
},
["Fall to Death Aura"] = {
75404,
},
["Shark to Sack Aura"] = {
75405,
},
["Sack Ride Shark"] = {
75406,
},
["Shark to Creator Aura"] = {
75407,
},
["Creator Ride Shark"] = {
75408,
},
["Virage à gauche"] = {
75409,
},
["Monter"] = {
75410,
166712,
218204,
321218,
321262,
1289903,
1289904,
1289939,
1289940,
1289947,
1289948,
1309739,
},
["Virage à droite"] = {
75411,
},
["Appel de ralliement"] = {
75414,
75415,
407124,
1216948,
1217093,
},
["Ralliement"] = {
75416,
87761,
93954,
192262,
229270,
233844,
238576,
240005,
243486,
251542,
324812,
336166,
350831,
352145,
353215,
353260,
433115,
463931,
467003,
1217475,
1224481,
1225919,
1238101,
1263289,
},
["Vérification monture"] = {
75420,
},
["Echo Isles: Unlearned Troll Recruit Taxi"] = {
75421,
},
["Echo Isles: Unlearned Troll Battle Taxi"] = {
75422,
},
["Os de Bwonsamdi"] = {
75425,
},
["Aura des os de Bwonsamdi"] = {
75426,
},
["Le fêle-crâne"] = {
75428,
75543,
95324,
95326,
},
["Spawn Invisibility Aura (QZS 2)"] = {
75433,
},
["See Sen'jin Frog Invis"] = {
75434,
},
["Coup de massue"] = {
75436,
},
["Chaînes de malheur"] = {
75437,
75441,
75464,
75539,
82189,
82192,
82196,
95301,
95302,
95311,
95313,
95314,
95315,
},
["Tir noir"] = {
75439,
140339,
192398,
1213305,
1213313,
},
["Botte de Bwonsamdi"] = {
75448,
},
["Kersplash"] = {
75449,
},
["Points d'honneur +16"] = {
75450,
},
["Force Rope Beam"] = {
75451,
},
["Rope Beam 2"] = {
75452,
},
["Cosmetic - Arcane Force Shield (Blue - large)"] = {
75454,
},
["Item - Chamber of Aspects 25 Melee Trinket"] = {
75455,
},
["Crépuscule perforant"] = {
75456,
75458,
},
["Item - Chamber of Aspects 25 Heroic Melee Trinket"] = {
75457,
},
["Eject Visual Only!"] = {
75459,
},
["Summon Jeweled Scarab"] = {
75462,
},
["Fouissement de scarabée"] = {
75463,
},
["Item - Chamber of Aspects 25 Nuker Trinket"] = {
75465,
},
["Flammes crépusculaires"] = {
75466,
75473,
86585,
},
["Shark Timer Aura"] = {
75467,
},
["Corrompu"] = {
75468,
77468,
79773,
79774,
199198,
201988,
232350,
232357,
232358,
232364,
274148,
287042,
291579,
296544,
307274,
307283,
309624,
311260,
312497,
312499,
312500,
312640,
315681,
315897,
318555,
427764,
463598,
472941,
473313,
},
["Barrière anti-incendie activée"] = {
75470,
},
["Barrière anti-incendie défendue"] = {
75471,
},
["Reverse Cast Creator Ride Shark"] = {
75472,
},
["Item - Chamber of Aspects 25 Heroic Nuker Trinket"] = {
75474,
},
["Item - Chamber of Aspects 25 Tank Trinket"] = {
75475,
},
["Voile de pénombre"] = {
75476,
75483,
251334,
},
["Agilité écailleuse"] = {
75477,
75480,
},
["Invocation de Charbonnier"] = {
75478,
},
["Spirit Vision Kill Credit"] = {
75479,
},
["Item - Chamber of Aspects 25 Heroic Tank Trinket"] = {
75481,
},
["Summon Spirit of Farseer Gadra"] = {
75482,
},
["Pur génie"] = {
75487,
},
["Rage d'ogre"] = {
75488,
},
["Cobra"] = {
75489,
},
["Yeux du Crépuscule"] = {
75490,
75495,
},
["Spirit Vision 2"] = {
75492,
},
["Renouveau crépusculaire"] = {
75493,
75494,
},
["Ice Spear Visual"] = {
75498,
},
["Shark Bait Timer"] = {
75499,
},
["Shark Timer Expired"] = {
75500,
},
["Invocation d'appât à requin (tortue)"] = {
75501,
},
["Shark Bait Master Notice"] = {
75502,
},
["Wounded Turtle Ping"] = {
75503,
},
["Force Cast Ride Shark"] = {
75504,
},
["Cancel Screen Effect"] = {
75505,
},
["Camera Bind Sight"] = {
75508,
75512,
},
["Guérison crépusculaire"] = {
75509,
},
["Permanent Feign Death (Drowned State)"] = {
75511,
},
["Spawn Invisibility Aura (QZM)"] = {
75513,
},
["See Celebration Invisibility"] = {
75514,
},
["Invocation de caméra"] = {
75516,
},
["Explosion de Ptah"] = {
75519,
},
["Corruption du Crépuscule"] = {
75520,
75566,
75569,
76188,
107852,
107864,
373065,
},
["Summon Dustbone Horror"] = {
75521,
},
["Dead Naga Kill Credit"] = {
75522,
},
["Destination du Naga mort atteinte"] = {
75523,
},
["Boss Emote"] = {
75524,
82943,
82947,
121254,
122133,
122182,
209873,
216346,
228996,
},
["Create Greyscale Hatchling Cover"] = {
75525,
},
["Create Greyscale Hatchling"] = {
75526,
},
["Toucher hanté"] = {
75527,
},
["Ame torturée"] = {
75528,
200831,
},
["Focalisation agile"] = {
75529,
},
["Entoilage collant"] = {
75530,
99219,
99223,
99230,
99231,
224457,
341750,
372030,
372160,
372680,
378232,
397123,
456212,
456213,
},
["Fierté de Gnomeregan"] = {
75531,
},
["Fierté des Sombrelances"] = {
75532,
},
["Intelligence rusée"] = {
75533,
},
["Larguer l'appât"] = {
75535,
},
["I am a Heap of Meat"] = {
75537,
},
["Abyssal Ride Kill Credit"] = {
75538,
},
["Trait de flamme"] = {
75540,
77370,
144568,
144570,
162351,
162369,
219202,
246923,
262166,
289357,
376063,
377447,
383224,
383225,
428563,
456772,
},
["Sables mouvants"] = {
75546,
75547,
75548,
89396,
89648,
136521,
136851,
136860,
136861,
137572,
137698,
137699,
137700,
137756,
137757,
137759,
137760,
137761,
137762,
137763,
137764,
137765,
137800,
137801,
137802,
137803,
137804,
137805,
137806,
192040,
192041,
192042,
192043,
192046,
192047,
192053,
261906,
261909,
261914,
261915,
},
["Bar Fight!: Throw Bottle of Grog - Alliance"] = {
75551,
},
["Bar Fight!: Throw Bottle of Grog - Horde"] = {
75552,
},
["Ascendant des flammes"] = {
75554,
75567,
},
["Déflagration de lave"] = {
75556,
173514,
173516,
173517,
173518,
173529,
173530,
176332,
176333,
176334,
176335,
176336,
176338,
176345,
176767,
176768,
178176,
178177,
178179,
178180,
280041,
394344,
394346,
394361,
445781,
452252,
454767,
454807,
454808,
454809,
},
["Frappe ascendante"] = {
75557,
335197,
335215,
335261,
335267,
342957,
},
["Bar Fight!: Throw Turkey Leg - Alliance"] = {
75558,
},
["Bar Fight!: Throw Turkey Leg - Horde"] = {
75559,
},
["Livrer une fusée de sauvetage"] = {
75560,
75635,
},
["Lancer d'orbe aqueux"] = {
75564,
},
["Récupération de la carapace"] = {
75570,
},
["Swarming Serpent Trap Credit"] = {
75574,
},
["Swarming Serpent Trap Credit (Final)"] = {
75575,
},
["Force Player to Take Shell Fragment"] = {
75576,
},
["Targeted Remove See Invis 1"] = {
75578,
},
["River Boat: Leaving Area Warning"] = {
75579,
},
["Taunt Visual"] = {
75580,
356328,
},
["Despawn Air Balloon"] = {
75581,
},
["Faire souffrir"] = {
75590,
76497,
},
["Rétribution divine"] = {
75591,
75592,
},
["Briser la magnétite"] = {
75594,
},
["Wrangling a Silithid Turn-In"] = {
75595,
},
["Tapis volant givré"] = {
75596,
75597,
},
["Cannons: Water Cannonball"] = {
75598,
},
["Mur cramoisi"] = {
75599,
},
["Rocket Rescue Faction Check"] = {
75600,
},
["Barrage du Crépuscule"] = {
75601,
107286,
107287,
107439,
107501,
302299,
302300,
302301,
302303,
302305,
343147,
343152,
343153,
1281579,
},
["I am a Big Giant Chain"] = {
75602,
},
["Frappe de Némésis"] = {
75603,
75604,
},
["See Tortolla Chain 01"] = {
75605,
},
["See Tortolla Chain 02"] = {
75606,
},
["Forcecast Grip Loss"] = {
75607,
},
["Supplie à genoux"] = {
75608,
},
["Ruine délabrée"] = {
75609,
},
["Evolution"] = {
75610,
75697,
136209,
139144,
174069,
174454,
174455,
174456,
174457,
},
["Explosion du Crépuscule"] = {
75611,
77623,
77624,
78950,
84207,
},
["Dragon céleste"] = {
75613,
},
["Palefroi céleste"] = {
75614,
},
["Cancel Chain 01 Invisibility"] = {
75615,
},
["Cancel Chain 02 Invisibility"] = {
75616,
},
["Posture oméga"] = {
75622,
75623,
77106,
},
["Croissance énergisante"] = {
75624,
89124,
},
["Summon a Twilight Dominator"] = {
75625,
},
["Force Player to Summon Dominator"] = {
75626,
},
["Casque de plongée de la péniche de course"] = {
75627,
75651,
},
["Summon a Wee Turtle"] = {
75630,
},
["Bar Fight!: Throw Bottle of Grog - Rizzle Brassbolts & Zamek"] = {
75631,
},
["Big Water Bubbles Aura"] = {
75632,
144352,
245506,
},
["Phase 1 Intro Aura"] = {
75633,
},
["Periodic Trigger Phase Aura"] = {
75634,
},
["Vol de drakes émeraude"] = {
75639,
},
["Invocation d'un corrupteur"] = {
75640,
},
["Extreme Cooking"] = {
75643,
},
["Drain d'essence"] = {
75645,
184672,
240314,
255289,
},
["Ride Submerge Bunny Seat 2"] = {
75647,
},
["Chevaucher le tigre de bac à sable"] = {
75648,
},
["Essence de draconien du Néant"] = {
75649,
75650,
75653,
75654,
},
["In The Outhouse: Summon Drag Master Miglen - Alliance"] = {
75652,
},
["Summon Shadow Gale Stalker"] = {
75655,
},
["Shadow Gale Trigger"] = {
75656,
},
["Trombe d'ombre"] = {
75664,
75692,
75694,
},
["Consommer l'énergie vitale"] = {
75665,
75718,
75725,
75818,
79766,
79767,
79768,
80968,
},
["Second Flamegate Entry"] = {
75667,
},
["Balayage aérien"] = {
75668,
},
["Aerial Swipe (effect)"] = {
75669,
},
["Find My Tentacle"] = {
75670,
},
["Reverse Cast Creator Ride Tentacle"] = {
75671,
},
["Find My Submerge Bunny"] = {
75672,
},
["Find My Submerge Bunny 2"] = {
75673,
},
["Force Player Ride Submerge Bunny 2"] = {
75674,
},
["Shadow Gale Trigger Run Speed Trigger"] = {
75675,
},
["Wave 0: Intro"] = {
75679,
},
["Summon Naga Assailant"] = {
75680,
},
["Ping Guard"] = {
75682,
216784,
370202,
370210,
370214,
},
["Marée haute"] = {
75683,
157154,
193497,
201977,
201981,
264820,
264825,
268690,
268691,
270892,
287519,
288675,
371425,
409259,
428155,
},
["Empaler et tirer"] = {
75684,
75685,
75686,
79583,
82742,
82745,
92072,
121747,
121754,
},
["Seedling Pod Visual"] = {
75687,
},
["Pied-de-biche de pirate"] = {
75689,
},
["Geysérit"] = {
75690,
90440,
90444,
90461,
90471,
90479,
90484,
90489,
90495,
90497,
120519,
120520,
120521,
120556,
123121,
123249,
124648,
124650,
124651,
124652,
127896,
139149,
139158,
139159,
139165,
140809,
160932,
},
["Création d'une lance de feu"] = {
75691,
},
["Surcape sombrelance"] = {
75693,
},
["Trident tournoyant"] = {
75698,
76619,
},
["Vague 1"] = {
75703,
401014,
},
["Summon Faceless Corruptor"] = {
75704,
},
["Naga Punch"] = {
75705,
75891,
},
["Nether Beam Periodic"] = {
75706,
},
["In The Outhouse: Summon Rugfizzle - Horde"] = {
75707,
},
["Ride Submerge Bunny Seat 3"] = {
75711,
},
["Invocation d'un œuf crépusculaire"] = {
75723,
},
["Le germe de la discorde"] = {
75724,
},
["Invocation d'Erunak"] = {
75726,
77963,
},
["Timer - 005.0 Seconds"] = {
75727,
},
["Jousting Forward Attack"] = {
75728,
},
["Flying a Guardian"] = {
75729,
88612,
},
["Propulseur d'urgence"] = {
75730,
75991,
},
["Evolution du Crépuscule"] = {
75732,
},
["Trait de lave"] = {
75733,
76110,
76128,
76171,
81531,
81561,
87710,
98981,
99579,
147060,
188618,
206427,
371618,
383231,
388177,
396925,
397386,
406566,
419388,
422037,
426834,
427037,
427059,
458688,
1228176,
1255883,
1289194,
},
["Trouver le Naga"] = {
75734,
},
["Reverse Cast Lava Burst"] = {
75735,
},
["Emergency Bailout"] = {
75736,
},
["Invocation d'un dirigeable de sauvetage de la fusée"] = {
75737,
76107,
},
["Force Player to Summon Rocket Rescue Balloon"] = {
75738,
},
["Megs or Kelsey Bailout"] = {
75742,
},
["Summon Naga Death Bunny"] = {
75743,
},
["Explosion de Naga"] = {
75744,
},
["Underwater Explosion Visual"] = {
75745,
},
["Parachute (réparé)"] = {
75747,
},
["Force Player Bubble Vehicle"] = {
75750,
},
["Bubble Self - Intro"] = {
75751,
},
["Cancel Rocket Pack Aura"] = {
75752,
},
["Propulseur X-trême d'urgence"] = {
75753,
},
["Emergency Bailout Xtreme"] = {
75754,
},
["Blackout Timer"] = {
75757,
},
["Réveil d'entre les morts"] = {
75759,
84356,
98387,
102931,
105280,
122344,
},
["[DND] Music"] = {
75760,
75765,
75767,
75782,
1328409,
1328410,
1328415,
1328416,
1328425,
},
["Tir de bulles"] = {
75761,
79765,
114965,
114966,
126923,
220422,
256458,
267793,
267806,
304907,
304908,
389257,
389279,
},
["Guérison ombreuse"] = {
75763,
79467,
},
["Fleur de pétale-de-sang"] = {
75768,
},
["Bloodpetal Bloom State"] = {
75770,
},
["Arme ardente"] = {
75772,
75773,
},
["Invocation d'une fleur de pétale-de-sang"] = {
75774,
},
["Lancer d'engrenages"] = {
75775,
},
["Dummy Spell for Targeting"] = {
75776,
75794,
},
["Intro Invis"] = {
75777,
},
["[DND] Marker"] = {
75779,
},
["[DND] See Quest Invisibility 1"] = {
75780,
},
["Remove Mount Aura"] = {
75781,
},
["Coup affaiblissant"] = {
75789,
149174,
226679,
311019,
387186,
},
["Croissance rampante"] = {
75790,
173116,
173132,
182762,
182763,
182764,
210827,
210835,
219248,
266103,
266105,
278515,
338434,
338455,
344783,
390127,
394032,
394033,
404521,
441483,
441487,
},
["Corps affaibli"] = {
75792,
},
["Invocation d'une pousse de pétale-de-sang"] = {
75795,
},
["Flying a Guardian [Combat]"] = {
75803,
},
["Jousting Forward Attack [Combat]"] = {
75804,
},
["Résoudre le combat"] = {
75805,
},
["Water Window Break Visual"] = {
75808,
},
["Bouclier des cauchemars"] = {
75809,
},
["Brian's 4.0 Taxi Start Spell"] = {
75812,
},
["Aura d'accélération"] = {
75817,
},
["Cannons: Speedbarge Cannonball"] = {
75819,
},
["Manifested Nightmares"] = {
75820,
},
["Manifestation de cauchemar"] = {
75821,
},
["Manifested Nightmare Visual"] = {
75822,
},
["Enforcers Ready"] = {
75824,
},
["Create Naga Scales Cover"] = {
75828,
},
["Create Pristine Naga Scale"] = {
75832,
},
["Canon de givre"] = {
75833,
},
["Initiates Ready"] = {
75834,
},
["Vague 2"] = {
75836,
401015,
},
["Armure en vif-argent"] = {
75842,
75854,
},
["Visuel de Gelée malléable"] = {
75845,
},
["Armure en vif-argent surchauffée"] = {
75846,
76015,
},
["Nuage de parfum d'anémone"] = {
75850,
},
["Pirate Ambush Master"] = {
75856,
},
["Alliance Pay It Forward See Inv"] = {
75857,
},
["Embuscade de pirates"] = {
75858,
},
["Pirate Accuracy Increasing: Summon River Boat"] = {
75859,
},
["Bateau fluvial"] = {
75860,
75912,
76003,
76025,
76203,
76204,
},
["Ombres de lien"] = {
75861,
79466,
},
["Effacer rêves/cauchemars"] = {
75863,
},
["Vine Nature Zone"] = {
75864,
},
["Fireball Trigger"] = {
75865,
},
["Extraction"] = {
75868,
149194,
186693,
186694,
239181,
239183,
239195,
251866,
263632,
267499,
267500,
291447,
301058,
311512,
311513,
315350,
316066,
318222,
358165,
363865,
368994,
372793,
373497,
385032,
400315,
400841,
403456,
407051,
407054,
408911,
411817,
412603,
412604,
413411,
413542,
421122,
421310,
432613,
432620,
435110,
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
461278,
462130,
464613,
464631,
467704,
1219044,
1219046,
1286789,
},
["Vashj'ir Intro Dazed"] = {
75869,
},
["Kelp Forest Invis Swap 2-3"] = {
75870,
},
["Aura flamboyante"] = {
75885,
75886,
},
["Éveil des flammes"] = {
75888,
375428,
375429,
376922,
384118,
},
["Summon Zin'jatari Scout"] = {
75890,
},
["Summon Taylor [P-5]"] = {
75892,
},
["Summon Erunak [P-5]"] = {
75893,
},
["Summon Soldier 1 [P-5]"] = {
75894,
},
["Summon Soldier 2 [P-5]"] = {
75895,
},
["Summon Soldier 3 [P-5]"] = {
75896,
},
["Summon Soldier 4 [P-5]"] = {
75897,
},
["Summon Soldier 5 [P-5]"] = {
75898,
},
["Summon Soldier 6 [P-5]"] = {
75899,
},
["Enter Fight Phase Aura"] = {
75900,
},
["Phase 5 Aura - Briny Cutter and Honor's Tomb"] = {
75901,
},
["Summon Naga 00"] = {
75904,
},
["Force Creator Summon Naga"] = {
75905,
77878,
},
["Mini XT"] = {
75906,
},
["Entaille serpentine"] = {
75907,
233018,
235916,
},
["Circle the Wagons, Er... Boats: I Am a Rowboat (Head)"] = {
75908,
},
["Circle the Wagons, Er... Boats: I Am a Rowboat (Breath)"] = {
75909,
},
["Circle the Wagons, Er... Boats: Rowboat Sinks"] = {
75910,
},
["Effacement"] = {
75911,
297983,
471157,
},
["I am a Flaming Boulder"] = {
75916,
},
["Taylor Tag Naga"] = {
75917,
},
["Invocation de poisson gardien d'anémone"] = {
75918,
},
["Poisson gardien d'anémone"] = {
75919,
105305,
105329,
},
["Annuler Intervention divine"] = {
75920,
},
["Taylor Ping Companions"] = {
75921,
},
["Pierre incendiaire"] = {
75922,
},
["Bourreau des cœurs"] = {
75924,
210738,
221536,
228528,
290537,
290555,
449447,
},
["Facing Saver"] = {
75925,
},
["Taylor Ping Companions 01"] = {
75927,
},
["Twilight Flames Trigger"] = {
75928,
86194,
},
["Ruée sous-marine"] = {
75929,
},
["Twilight Flames Primer"] = {
75933,
},
["Boire le sang"] = {
75941,
},
["Illusion vaudou"] = {
75942,
},
["Feu et flammes"] = {
75946,
194678,
194680,
196222,
},
["Fusée de tourisme X-53"] = {
75953,
75973,
},
["Tir enchevêtrant"] = {
75961,
},
["Briny Cutter Invis Self"] = {
75963,
},
["La totale"] = {
75968,
75969,
},
["Kelp Forest Quest Invisibility Detection Erunak"] = {
75974,
},
["Invis Erunak"] = {
75975,
},
["Circle the Wagons, Er... Boats: Summon River Boat"] = {
75976,
},
["Sauvetage aérien"] = {
75978,
},
["En attente de secours"] = {
75981,
},
["Remove Mount Aura with Rescue"] = {
75982,
},
["Croissance d’éden"] = {
75988,
98142,
},
["Bubbled"] = {
75989,
133658,
},
["Rocket Rescue Balloon Armed!"] = {
75990,
},
["Grand geste"] = {
75994,
184879,
185019,
},
["[DND]Talk"] = {
75996,
},
["Spores fongiques"] = {
76001,
80564,
140620,
140621,
173137,
173139,
174704,
174706,
277536,
277547,
443808,
1271141,
1271145,
1271146,
1271147,
1271149,
},
["Métal brûlant"] = {
76002,
},
["Absorption de la terre"] = {
76004,
76005,
},
["Cosmetic - Fire Pillar"] = {
76006,
},
["Jet de lave"] = {
76007,
88536,
93692,
94343,
99552,
379404,
379406,
379408,
379410,
381329,
387950,
394969,
394970,
394971,
394972,
394973,
},
["Explosion flamboyante"] = {
76010,
87822,
99977,
102562,
110261,
110263,
},
["Voie aérienne"] = {
76011,
},
["Egg Wave"] = {
76012,
},
["Bouclier rocheux dentelé"] = {
76014,
},
["Foudre d'Erunak"] = {
76016,
},
["Ulthok Intro Visual State"] = {
76017,
},
["Ulthok Intro Visual Impact"] = {
76018,
},
["Bulles du réservoir d'air"] = {
76020,
},
["Ulthok Intro Visual Ceiling Impact"] = {
76021,
},
["Pierres dentelées"] = {
76022,
},
["Transfer Phase 5-6"] = {
76024,
},
["Absorption d'eau"] = {
76029,
},
["Appliquer les substances chimiques d'anémone"] = {
76033,
},
["Lames imprégnées d'eau"] = {
76036,
},
["Phase 6 Aura - Briny Cutter and Honor's Tomb"] = {
76039,
},
["Re-Breather"] = {
76040,
},
["Summon Oceanic Broadhead"] = {
76042,
},
["Entaille d'épine"] = {
76044,
},
["Fissure sombre"] = {
76047,
76066,
76085,
91371,
91375,
243999,
244003,
244005,
},
["[DND] Lil' XT"] = {
76069,
76071,
76079,
76092,
76096,
76098,
76099,
76114,
76116,
},
["Cyclone délié"] = {
76080,
76081,
},
["Thunderdrome Event Fail"] = {
76082,
},
["Arrête de me toucher"] = {
76091,
},
["Blessure brûlante"] = {
76093,
99399,
99401,
201080,
224602,
346278,
346279,
391189,
391191,
394904,
394906,
397113,
1222970,
},
["Absorption du tonnerre"] = {
76095,
},
["Forcecast Shark Summon"] = {
76106,
},
["Pirate Ambush Force Cast"] = {
76115,
},
["Cosmetic - Ice Deep Freeze (visual + root and freeze animation)"] = {
76117,
},
["Ruée vorace"] = {
76118,
},
["Porte un ours"] = {
76119,
},
["Se débarrasser de l'ours"] = {
76120,
},
["Summon Abductor Aura"] = {
76121,
77902,
},
["Summon Abductor"] = {
76122,
77990,
81526,
},
["Force Creator Ride Abductor"] = {
76123,
},
["Find Abductor"] = {
76124,
},
["Reverse Cast Ride"] = {
76125,
79269,
84682,
90326,
90428,
91550,
93647,
232720,
},
["Creator Summon Erunak Rescue 02"] = {
76126,
},
["Summon Erunak Rescue 02"] = {
76127,
},
["Quest Invisibility Detection 1 - Shallow's End"] = {
76129,
},
["See Invis Prevention"] = {
76130,
},
["Treetop Spell Bar Update"] = {
76132,
97400,
},
["Sueur acide"] = {
76136,
76137,
},
["Gronn Knockback Cosmetic"] = {
76138,
},
["Englouti"] = {
76140,
84599,
},
["Retour de l'ours"] = {
76141,
},
["Puissance de la terre"] = {
76142,
},
["Points de vie faibles"] = {
76143,
89084,
},
["Restauration terrestre"] = {
76144,
},
["Puissance du vent"] = {
76145,
},
["Puissance de l'eau"] = {
76148,
},
["Éclaboussure élémentaire"] = {
76149,
},
["Duperie"] = {
76151,
168948,
242651,
242653,
},
["Transform Taylor"] = {
76152,
},
["Dispersion des flammes"] = {
76160,
},
["Pirate Accuracy Increasing: Eject - Jump Charge Dest"] = {
76161,
},
["First Flamegate Entry"] = {
76162,
},
["Ombre d'Obsidius"] = {
76164,
},
["Frappe de braise"] = {
76165,
76166,
420306,
},
["Fébrile"] = {
76167,
372849,
469903,
1235802,
},
["Boucle de ceinture d’acier ébène"] = {
76168,
},
["Ouvrir une cage de la Horde"] = {
76172,
},
["Obsidium plié"] = {
76178,
},
["Brassards en obsidium trempé"] = {
76179,
},
["Gantelets en obsidium trempé"] = {
76180,
},
["Ceinture en obsidium trempé"] = {
76181,
},
["Bottes en obsidium trempé"] = {
76182,
},
["Totems de Vol’jin"] = {
76183,
},
["Rayons alpha"] = {
76184,
76904,
76907,
76912,
76956,
91205,
},
["Coup de pierre"] = {
76185,
82841,
},
["99% de réduction des dégâts"] = {
76187,
101386,
},
["Voile crépusculaire"] = {
76189,
76190,
},
["Twilight Blast Periodic Trigger"] = {
76192,
},
["Summon Personal Dead Naga"] = {
76193,
},
["Inferno flamboyant"] = {
76195,
76217,
92153,
92154,
357179,
357181,
357182,
357183,
},
["Taxi - Vashj'ir - Deepmist -> Silver Tide"] = {
76197,
},
["Taxi - Vashj'ir - Silver Tide -> Smuggler's Hole"] = {
76198,
},
["Fureur du loup"] = {
76201,
97498,
97605,
},
["Fracas sismique"] = {
76202,
82264,
424888,
},
["Souffle de drake tisseur de flammes émeraude"] = {
76205,
},
["Aura de véhicule de joueur de Torve-esprit"] = {
76206,
},
["Summon Ancient Vengeance Right"] = {
76208,
},
["Summon Ancient Vengeance left"] = {
76209,
},
["Invocation d'un tisseur de flammes émeraude"] = {
76212,
},
["Self Stun - 6 seconds"] = {
76216,
},
["Griffe fantomatique"] = {
76218,
},
["Short Invis Detection 1"] = {
76219,
},
["Canalisation de barrière"] = {
76221,
},
["Mind Control Visual"] = {
76222,
},
["Mur de flammes"] = {
76223,
99243,
123965,
123966,
374927,
391614,
404083,
421944,
},
["See Invis (Normal)"] = {
76226,
},
["Invis (Normal)"] = {
76227,
},
["Invis (Special)"] = {
76228,
},
["See Invis (Special)"] = {
76229,
},
["Brouillard de l'esprit"] = {
76230,
76231,
76234,
181396,
181397,
245094,
245099,
246318,
},
["Rage de la terre"] = {
76233,
95724,
204398,
204399,
429051,
429052,
429054,
429057,
455564,
},
["Fandral Creator Aura"] = {
76237,
},
["Ping Ysera 1"] = {
76238,
},
["Ping Ysera 2"] = {
76239,
},
["Ping Ysera 0"] = {
76240,
},
["Destruction du noyau"] = {
76241,
},
["Script d'abomination réanimée"] = {
76244,
},
["Abomination restreinte à une zone"] = {
76245,
},
["Blamplosion"] = {
76248,
},
["Compétences d'armes"] = {
76249,
76290,
76292,
76294,
76296,
76297,
76298,
76299,
76300,
76301,
106902,
},
["Compétences d'armure"] = {
76250,
76268,
76271,
76272,
76273,
76275,
76276,
76277,
76279,
76282,
106904,
},
["Froid de la Couronne de glace"] = {
76251,
76253,
76395,
77812,
77813,
194206,
},
["Langues"] = {
76252,
79738,
79739,
79740,
79741,
79742,
79743,
79744,
79746,
79747,
79748,
79749,
131701,
143368,
143369,
262438,
262486,
273105,
274743,
292489,
292495,
312766,
312769,
362633,
362634,
443602,
443603,
1238201,
1238202,
},
["Naga Perimeter Alarm Visual (Floor)"] = {
76256,
},
["Epaulières en obsidium trempé"] = {
76258,
},
["Garde-jambes en obsidium trempé"] = {
76259,
},
["Heaume en obsidium trempé"] = {
76260,
},
["Cuirasse en obsidium trempé"] = {
76261,
},
["Brassards en acier rouge"] = {
76262,
},
["Gantelets en acier rouge"] = {
76263,
},
["Ceinture en acier rouge"] = {
76264,
},
["Bottes en acier rouge"] = {
76265,
},
["Epaulières en acier rouge"] = {
76266,
},
["Garde-jambes en acier rouge"] = {
76267,
},
["Heaume en acier rouge"] = {
76269,
},
["Cuirasse en acier rouge"] = {
76270,
},
["Supply Crate Threat"] = {
76278,
},
["Brassards de Forge-foudre"] = {
76280,
},
["Gantelets de Forge-foudre"] = {
76281,
},
["Ceinture de Forge-foudre"] = {
76283,
},
["Dummy Channel"] = {
76284,
145757,
},
["Bottes de Forge-foudre"] = {
76285,
},
["Epaulières de Forge-foudre"] = {
76286,
},
["Garde-jambes de Forge-foudre"] = {
76287,
},
["Heaume de Forge-foudre"] = {
76288,
},
["Cuirasse de Forge-foudre"] = {
76289,
},
["Bouclier en obsidium trempé"] = {
76291,
},
["Bouclier de Forge-foudre"] = {
76293,
},
["Mur de pierre"] = {
76295,
},
["Summon Azsh'ir Sentry"] = {
76302,
},
["Protection du Crépuscule"] = {
76303,
},
["Forcecast Naga Sentry Summon"] = {
76304,
},
["Souffle d'Adarrah"] = {
76305,
76306,
},
["Absorption de magie"] = {
76307,
76308,
},
["Totally Generic Dummy"] = {
76309,
},
["Player See Adarrah"] = {
76310,
},
["Invocation d'un occupant des terres de Feu"] = {
76311,
},
["Martèle-sol"] = {
76312,
},
["Player Summon Adarrah"] = {
76313,
},
["Bouclier du Crépuscule flamboyant"] = {
76314,
},
["Invocation d'un occupant de Mur-Céleste"] = {
76315,
},
["Invocation d'un occupant du Tréfonds"] = {
76316,
},
["Player See Adarrah CAVE"] = {
76317,
},
["See Adarrah CAVE"] = {
76318,
},
["Special Helmet"] = {
76321,
94186,
},
["Summon Cindermaul's Chest"] = {
76322,
},
["See Samir"] = {
76326,
},
["Flamme corrompue"] = {
76332,
422420,
},
["Samir Saved"] = {
76333,
},
["Cooking - Cosmetic"] = {
76334,
},
["Corruption ardente"] = {
76335,
},
["Force Spiralung"] = {
76337,
},
["Invocation d'un orbe du soleil"] = {
76338,
80352,
},
["Agonie implacable"] = {
76339,
76341,
},
["Arcanes distordues"] = {
76340,
79446,
},
["Invocation de Mack"] = {
76342,
},
["Samir Ping Mack"] = {
76343,
},
["Fuite d'eau"] = {
76345,
76347,
},
["Mack Ride Samir"] = {
76346,
},
["Samir Drag Mack Rope"] = {
76348,
},
["I am a White Portal"] = {
76349,
},
["Respirale"] = {
76350,
},
["Bénédiction du soleil"] = {
76352,
76355,
272785,
},
["Portail vers la Gueule des abysses"] = {
76353,
},
["Infrared = Infradead: Heat Signature Aura - Beast"] = {
76354,
},
["Infrared = Infradead: Heat Signature Aura - Humanoid (120%)"] = {
76356,
},
["Ram Horn Skull Visual"] = {
76357,
},
["Brûlure d'Hélios"] = {
76359,
},
["Unstable Corruption Growth"] = {
76362,
},
["Vague de corruption"] = {
76363,
270373,
270385,
270386,
270428,
273477,
273480,
275703,
395843,
395846,
395848,
395849,
},
["Invocation du bélier de Crin-de-sang"] = {
76364,
},
["QID 13913 Complete"] = {
76365,
},
["Infrared = Infradead: Heat Signature Aura - Beast (50%)"] = {
76367,
},
["High Overseer Bloodmane's Stranglehold"] = {
76368,
},
["Trait d’ombreflamme"] = {
76369,
182172,
311622,
420575,
447966,
},
["Crépuscule déformé"] = {
76370,
76373,
},
["Infrared = Infradead: Heat Signature Aura - Humanoid (175%)"] = {
76371,
},
["Invocation d'un météore"] = {
76375,
87694,
87698,
87709,
87807,
},
["Assister le champion"] = {
76376,
},
["Entrails Transform"] = {
76381,
},
["Appâter l'épaulard"] = {
76382,
},
["Aura de lave brûlante"] = {
76386,
},
["Quiet the Cannons: Holdfast Cannon Cosmetic Fire"] = {
76387,
},
["Invocation d'un épaulard"] = {
76390,
},
["Entaille arcanique"] = {
76392,
206641,
211428,
1231222,
1231224,
1235368,
1235408,
},
["Embourbé"] = {
76393,
},
["Malédiction de la nuée azur"] = {
76394,
},
["Orca Ping Bait"] = {
76396,
},
["Player See UNLIT Bonfire"] = {
76398,
},
["Charge cramoisie"] = {
76404,
},
["First Flamegate Exit"] = {
76405,
},
["Jaillissement d'eau"] = {
76406,
76410,
110061,
187154,
},
["Onde de choc cramoisie"] = {
76409,
},
["Broyeur à viande"] = {
76411,
76413,
175665,
175666,
176157,
176158,
198518,
198519,
220966,
220967,
269846,
269848,
453740,
453746,
},
["Meat Grinder Dizzy Trigger"] = {
76414,
},
["Cor de Cénarius"] = {
76421,
},
["Generic Threat"] = {
76422,
},
["Rage de taunka"] = {
76423,
},
["Jaillissement statique"] = {
76429,
137162,
172672,
241216,
241229,
},
["Rasoir de décapiteur"] = {
76433,
},
["Surin forgé à froid"] = {
76434,
},
["Dague gravée par le feu"] = {
76435,
},
["Marteau de force vitale"] = {
76436,
},
["Exécuteur d'obsidium"] = {
76437,
},
["Passe-partout en obsidium"] = {
76438,
94574,
},
["Boucle de ceinture d'acier ébène"] = {
76439,
},
["Pointe de bouclier en pyrium"] = {
76440,
92436,
92437,
},
["Pointe de bouclier en élémentium"] = {
76441,
92432,
92433,
},
["Dragonne en pyrium"] = {
76442,
93448,
},
["Haubert en élémentium trempé"] = {
76443,
},
["Ceinturon en élémentium trempé"] = {
76444,
},
["Armure de plates mortelles en élémentium"] = {
76445,
},
["Ceinturon de souffrance en élémentium"] = {
76446,
},
["Corselet léger en élémentium"] = {
76447,
},
["Ceinture légère en élémentium"] = {
76448,
},
["Sorcelame en élémentium"] = {
76449,
},
["Marteau en élémentium"] = {
76450,
},
["Hache d'hast en élémentium"] = {
76451,
},
["Craquossement en élémentium"] = {
76452,
},
["Surin en élémentium"] = {
76453,
},
["Garde-terre en élémentium"] = {
76454,
},
["Pare-tempête en élémentium"] = {
76455,
},
["Brassards vicieux en pyrium"] = {
76456,
},
["Gantelets vicieux en pyrium"] = {
76457,
},
["Ceinture vicieuse en pyrium"] = {
76458,
},
["Bottes vicieuses en pyrium"] = {
76459,
},
["Epaulières vicieuses en pyrium"] = {
76461,
},
["Garde-jambes vicieux en pyrium"] = {
76462,
},
["Heaume vicieux en pyrium"] = {
76463,
},
["Cuirasse vicieuse en pyrium"] = {
76464,
},
["Brassards vicieux ornés en pyrium"] = {
76465,
},
["Gantelets vicieux ornés en pyrium"] = {
76466,
},
["Ceinture vicieuse ornée en pyrium"] = {
76467,
},
["Bottes vicieuses ornées en pyrium"] = {
76468,
},
["Epaulières vicieuses ornées en pyrium"] = {
76469,
},
["Garde-jambes vicieux ornés en pyrium"] = {
76470,
},
["Heaume vicieux orné en pyrium"] = {
76471,
},
["Cuirasse vicieuse ornée en pyrium"] = {
76472,
},
["Lancelame d'obsidium"] = {
76474,
},
["Création de croc"] = {
76477,
76482,
},
["Tisonnier rougi"] = {
76478,
},
["Gnomotophone"] = {
76479,
80689,
},
["Player See Adarrah's Chest"] = {
76483,
},
["Entraves"] = {
76484,
191057,
229157,
230347,
264049,
291602,
291855,
292910,
294160,
308228,
308229,
316081,
318024,
318192,
319753,
327674,
330877,
335612,
335633,
338097,
344207,
430643,
1226840,
},
["Rossée sauvage"] = {
76487,
173374,
173375,
173376,
238250,
409128,
1264355,
1264359,
},
["Faux trésor"] = {
76488,
},
["Incinerator Ambush"] = {
76493,
},
["Invocation du chevaucheur Kerr"] = {
76496,
},
["Kill Master"] = {
76498,
76499,
},
["See Harrison"] = {
76501,
},
["Lame cherche-cœur"] = {
76502,
},
["Player See Lit Bonfire"] = {
76503,
},
["Griffes transperçantes"] = {
76507,
},
["Quest Complete Aura"] = {
76513,
},
["Flammes déconcertantes"] = {
76514,
},
["Ping Samir"] = {
76515,
},
["Feu éruptif"] = {
76517,
},
["Cône de la foudre"] = {
76521,
},
["Frappe alpha"] = {
76523,
81212,
148910,
},
["Tourbillonnement effroyable"] = {
76524,
126907,
126912,
},
["Pointe de Gahz'rilla"] = {
76525,
},
["Summon Gahz'rilla Spike Bunny"] = {
76527,
},
["Gahz'rilla Spike Knockback"] = {
76528,
},
["Summon Gahz'rilla Spike Knockback Delayer"] = {
76529,
},
["Gahz'rilla Spike Target Picker"] = {
76530,
},
["Vents d'Aviana"] = {
76531,
},
["Souffle glaçon"] = {
76533,
},
["Création d'un en-cas marin enchanté"] = {
76536,
},
["Player See Mack"] = {
76538,
},
["Chaînes de bombes"] = {
76541,
76542,
76543,
76544,
76545,
},
["Invis Conscious Mack"] = {
76548,
},
["Lancer un en-cas marin"] = {
76550,
},
["Summon Gahz'rilla Spike Bunny Trigger"] = {
76553,
},
["Poser le crâne de drake"] = {
76559,
},
["Frappe de gravité"] = {
76561,
},
["Windwalk Stalker Transform"] = {
76562,
},
["Summon Azsh'ir Raider"] = {
76563,
},
["Lancer de minerai de fer"] = {
76565,
76566,
96420,
},
["Glacier de Gahz’rilla"] = {
76568,
},
["Summon Naga Reinforcement Ping"] = {
76569,
},
["Summon Naga Reinforcement Aura"] = {
76570,
},
["Lancer court"] = {
76572,
},
["Sang de l'évolué"] = {
76574,
76575,
},
["Clear Summoned Ore"] = {
76576,
},
["Bénédiction d'Azshara"] = {
76580,
},
["Entrailles de crabe"] = {
76581,
},
["Dans les mines"] = {
76585,
76586,
},
["Summon Ravenous Thresher"] = {
76587,
},
["Frappe des ombres"] = {
76590,
140437,
140438,
158694,
196958,
222775,
248139,
288694,
295214,
295215,
296142,
296155,
310780,
422414,
432675,
432743,
474511,
},
["Sol martelé"] = {
76593,
93767,
93768,
106807,
106808,
140245,
142640,
144776,
166977,
170905,
176615,
177605,
178623,
180461,
180464,
220395,
220396,
244986,
244987,
265966,
270527,
298531,
298534,
314326,
320028,
320408,
320409,
320530,
320531,
320544,
373637,
377583,
377584,
377586,
394777,
425974,
1215102,
1215103,
1234586,
},
["Portail : Hyjal"] = {
76597,
},
["Portal Effect: Hyjal"] = {
76598,
},
["Activer les balises"] = {
76599,
},
["Désactiver les balises"] = {
76600,
246886,
},
["Summon Spinning Trident Bunny"] = {
76602,
},
["Déchirure du Vide"] = {
76604,
76609,
151004,
151005,
151013,
199598,
244621,
244667,
245086,
245592,
251478,
254620,
305142,
310832,
317588,
426913,
430696,
430828,
450594,
451407,
472696,
472726,
472759,
472852,
472856,
472859,
472861,
472863,
472866,
1244621,
1245638,
1245646,
1248133,
1248171,
1248424,
1248430,
1265823,
1270906,
},
["Bunny Ride Vehicle"] = {
76605,
},
["Disable Beacon Beams L"] = {
76606,
},
["Tambours du dieu tortue"] = {
76607,
},
["Disable Beacon Beams R"] = {
76608,
},
["Maîtrise : Glaçons"] = {
76613,
321684,
},
["Chaleur épuisante"] = {
76617,
},
["Déflagration azur"] = {
76620,
403601,
403602,
},
["Summon Unstable Corruption"] = {
76623,
},
["Meatstick Rope Beam"] = {
76624,
},
["Summon Unstable Corruptions"] = {
76625,
},
["Invocation d'un visage tordu"] = {
76626,
76673,
},
["Conjure Twisted Visage Trigger Missile"] = {
76627,
},
["Bave de lave"] = {
76628,
},
["Detect: Quest Invis Default"] = {
76629,
},
["Detect: Quest Invis Zone 1"] = {
76630,
80695,
81299,
83232,
89275,
91067,
92285,
},
["Apply Quest Invis Default"] = {
76631,
78285,
},
["Freeze Solid Missile Visual"] = {
76632,
},
["Apply Quest Invis Zone 1"] = {
76633,
78284,
80694,
80698,
83231,
89274,
90826,
92284,
},
["Houle"] = {
76634,
76636,
},
["[PH] Teleport: Hyjal"] = {
76637,
},
["[PH] Teleport: Vashj'ir - Alliance"] = {
76638,
},
["[PH] Teleport: Vashj'ir - Horde"] = {
76639,
},
["[PH] Teleport: Vashj'ir - Alliance Port"] = {
76640,
},
["Player See Facedown Mack"] = {
76641,
},
["Horrible marque de morsure"] = {
76642,
},
["Renvoyer l’orbe d’ascension"] = {
76643,
},
["Assemblage du médaillon"] = {
76644,
},
["Invocation d'une montgolfière personnelle"] = {
76645,
78347,
78352,
},
["Ride Hot Air Balloon"] = {
76646,
95187,
95247,
},
["Goblin Balloon Ride"] = {
76647,
},
["Balloon Kill Credit"] = {
76648,
},
["Aronus Custom Ride"] = {
76649,
},
["Doom's Vigil - Update Zone Auras"] = {
76652,
},
["Ping Jarod"] = {
76653,
},
["Invocation de Jarod Chantelombre"] = {
76654,
},
["Invocation de l'élémentaliste Ortell"] = {
76655,
},
["Maîtrise : Maître des bêtes"] = {
76657,
},
["Charge vicieuse"] = {
76664,
154531,
154532,
154575,
454728,
454730,
454737,
},
["Illustre grand maître forgeron"] = {
76667,
},
["Maîtrise : Rempart divin"] = {
76671,
317907,
},
["Tobias Jump"] = {
76678,
},
["Brasier désarmant"] = {
76679,
},
["Chaleur flamboyante"] = {
76683,
78136,
99125,
99126,
99128,
99129,
99144,
99145,
100459,
100460,
},
["Brûlure du chaos"] = {
76684,
77128,
214907,
},
["Ping Mountain Horses"] = {
76689,
},
["Forcecast Ping Mountain Horses"] = {
76690,
},
["Lâcher l'appât"] = {
76694,
},
["Reverse Cast Ride Bait"] = {
76695,
76744,
},
["Bind Sight Bait"] = {
76696,
},
["Gnaws Summon Timer"] = {
76697,
},
["Sitting"] = {
76701,
80612,
89279,
},
["Invocation de Ronge-la-mort"] = {
76707,
},
["Haunted: Summon Spirit of Tony Two-Tusk"] = {
76708,
},
["Ping Gnaws' Bait"] = {
76709,
},
["Esprit enchaîné"] = {
76711,
451761,
},
["Ping Gnaws"] = {
76712,
},
["Ping Gnaws' Bait 01"] = {
76713,
},
["Explosion trompeuse"] = {
76715,
},
["Salve finale"] = {
76718,
},
["Trempé"] = {
76721,
82762,
107801,
142326,
171061,
215887,
228013,
228209,
231770,
240455,
241511,
241573,
241574,
257607,
257854,
283779,
296693,
298107,
299152,
1282404,
1307352,
},
["Offrande"] = {
76724,
259140,
259141,
389152,
394242,
1241512,
1241828,
1241829,
},
["Bait Bunny Explosion"] = {
76731,
},
["Etincelles enchaînées"] = {
76732,
},
["Ouverture d'une cage de la Horde"] = {
76734,
},
["Gnaws' Tooth 00"] = {
76736,
},
["Gnaws' Tooth 01"] = {
76738,
},
["Gnaws' Tooth 02"] = {
76739,
},
["Combat Wound Critical"] = {
76740,
},
["Invocation d'une chasseresse capturée"] = {
76742,
},
["Lumière d'Aviana"] = {
76743,
},
["Observe Gnaws"] = {
76745,
},
["Invocation du Déchiqueffroi"] = {
76746,
},
["Gnaws Kill Credit Teleport See Invis"] = {
76747,
},
["Pieds ailés"] = {
76748,
},
["Invocation de l'étinçacier"] = {
76749,
},
["Gnaws' Bloody Mouth"] = {
76750,
},
["With a Little Help...: Rope Ladder A - Cover"] = {
76751,
},
["With a Little Help...: Rope Ladder A"] = {
76752,
},
["Clone Self Aura"] = {
76753,
},
["Script Effect Player Cast Mirror Image"] = {
76754,
79484,
84261,
},
["With a Little Help...: Rope Ladder B - Cover"] = {
76755,
},
["With a Little Help...: Rope Ladder B"] = {
76756,
},
["Haunted: Ribbon of Souls"] = {
76758,
},
["Appel de Blaithe"] = {
76759,
},
["See Gnaws' Teeth"] = {
76761,
},
["Ouverture de la cage de la chasseresse Illiona"] = {
76762,
},
["Conduit de flammes"] = {
76766,
76768,
},
["Scie-d'effroi"] = {
76771,
76772,
},
["Azjentus Ping 000"] = {
76773,
},
["Azjentus BM Say 000"] = {
76774,
},
["Azjentus Ping 000 (Master)"] = {
76775,
},
["Bourbier nauséabond"] = {
76776,
77217,
77218,
},
["Azjentus Ping 001"] = {
76777,
},
["Azjentus Ping 001 (Master)"] = {
76778,
},
["Choc de pierre"] = {
76779,
76782,
},
["Canaliser un Portail du chaos"] = {
76784,
},
["Compelling Vision"] = {
76787,
},
["Intensité de la Vierge combattante"] = {
76788,
},
["Battlemaiden's Intensity Cover"] = {
76789,
},
["Bouclier de bulles"] = {
76790,
76793,
84507,
106563,
106720,
128708,
147333,
147340,
147450,
181372,
196031,
200884,
224717,
242533,
275865,
304217,
382125,
456721,
},
["Light of Aviana's Egg"] = {
76791,
},
["Peau pétrifiée"] = {
76792,
},
["Chaîne d'attache"] = {
76795,
},
["Compelling Vision Part 02"] = {
76796,
},
["Geyser focalisé"] = {
76797,
76798,
},
["Force Player Ride Player-Bait"] = {
76799,
},
["Ride Player-Bait"] = {
76800,
},
["Appel du drake du Crépuscule"] = {
76802,
},
["Maîtrise : Assassin puissant"] = {
76803,
319473,
},
["Maîtrise : Main gauche"] = {
76806,
},
["Maîtrise : Bourreau"] = {
76808,
},
["Tripes de larve"] = {
76814,
},
["Souffle du Crépuscule"] = {
76817,
78143,
82876,
86819,
90083,
92627,
93544,
104230,
104373,
104374,
104375,
104376,
105858,
110212,
275995,
295681,
296480,
296481,
302363,
307020,
307297,
316588,
1237905,
},
["Force Player Summon Gnaws II"] = {
76818,
},
["Invocation de Ronge-la-mort II"] = {
76819,
},
["Carcass Collection: Wildlife Loot Sparkles"] = {
76821,
},
["Enchantement de feu"] = {
76822,
},
["Enchantement de glace"] = {
76823,
},
["Pris en embuscade par Thisalee"] = {
76835,
},
["Ping Player-Bait"] = {
76839,
},
["Ping Gnaws II"] = {
76840,
},
["Gnaws Chomp Periodic"] = {
76842,
},
["Gnaws Chomp"] = {
76844,
},
["Etourdissement de l'attraction magnétique"] = {
76848,
},
["Spark Effect"] = {
76850,
},
["Etinçacier"] = {
76851,
76852,
},
["Ride Bait Bunny"] = {
76853,
},
["Force Player Ride Gnaws II"] = {
76854,
},
["Maîtrise : Fureur déchaînée"] = {
76856,
},
["Maîtrise : Blocage critique"] = {
76857,
},
["Tir de fusil-harpon"] = {
76859,
},
["Ejection magnétique"] = {
76860,
76872,
78181,
156464,
156465,
156466,
},
["Affaiblir la chair"] = {
76861,
},
["Thisalee Transform Aura"] = {
76863,
},
["Summon Harpoon Aura Bunny"] = {
76864,
},
["Graine du chaos"] = {
76865,
76870,
76874,
76888,
221317,
221326,
221336,
221337,
221382,
},
["Harpoon Aura Bunny Periodic"] = {
76866,
},
["Harpoon Aura"] = {
76867,
},
["Holding Hostage"] = {
76868,
},
["Bâton d'âme"] = {
76873,
},
["Shadow Dancing Channel"] = {
76877,
},
["Gnaws Chomp Warmup Timer"] = {
76878,
},
["Harpoon to Gnaws"] = {
76882,
},
["Invis Passenger"] = {
76884,
},
["The Mad Magus: Fireball - Cosmetic"] = {
76885,
},
["The Mad Magus: Frostbolt - Cosmetic"] = {
76886,
},
["Rayon givrant"] = {
76889,
77055,
78178,
78179,
},
["Fente serpentine"] = {
76892,
},
["Fracas colossal"] = {
76895,
167110,
167111,
465833,
465837,
465863,
465872,
465873,
468234,
469580,
469778,
469781,
469784,
469847,
470032,
470034,
470044,
473201,
473202,
1218441,
1219076,
1220626,
1220627,
1222074,
1222076,
},
["Téléportation de la pierre de sang"] = {
76896,
76897,
78923,
78924,
95274,
},
["Force Backhand"] = {
76898,
},
["Frappe menaçante"] = {
76901,
144527,
},
["Prison anti-magie"] = {
76903,
},
["Gnaws II Eject - Clear Auras"] = {
76911,
},
["Summon Mr. P"] = {
76919,
},
["Invocation d'Alice"] = {
76920,
},
["Dissoudre du minerai"] = {
76958,
},
["Tornade sauvage"] = {
76963,
76992,
76993,
},
["Appel de Papa Baston"] = {
76966,
},
["Contrôle de Papa Baston"] = {
76967,
},
["Scavenger Gears"] = {
76973,
},
["Cosmetic - Water Steam Impact"] = {
76974,
},
["The Mad Magus: \"Plucky\" Johnson's Transform"] = {
76988,
},
["Bloody Explosion (HUGE)"] = {
76989,
},
["The Mad Magus: On Soul Stick"] = {
76990,
},
["Spear Bunny Transform"] = {
76991,
},
["Death Cue"] = {
76994,
},
["Sonic Tear Periodic"] = {
76995,
},
["Gnaws Cancel Periodic"] = {
76996,
},
["Despawn Alice"] = {
76997,
},
["Force Death Cue"] = {
76998,
},
["Déchirure sonique"] = {
76999,
77850,
},
["Gnaws Wrap-Up Aura"] = {
77000,
},
["Ame dévorée"] = {
77001,
78312,
},
["Release Cue"] = {
77002,
},
["Force Release Cue"] = {
77003,
},
["Gnaws II Kill Credit"] = {
77004,
},
["Gnaws Corpse See Invis"] = {
77005,
},
["Whisper to Big Papa"] = {
77006,
77008,
},
["Elven Device Activation Ping"] = {
77007,
},
["Battlemaiden Controller Bunny Ping"] = {
77009,
},
["Visions de la vierge combattante naz'jar"] = {
77010,
},
["The Mad Magus: Resurrection"] = {
77011,
},
["Elemental Sprite Aura, Fire"] = {
77012,
},
["See Quest Invis 6, Magic"] = {
77013,
},
["Ame du magus fou Tirth"] = {
77014,
96000,
},
["Racloir à incendicite"] = {
77020,
},
["Règne du chaos"] = {
77023,
77024,
77026,
77030,
77053,
77059,
77060,
77061,
77213,
1237721,
1240126,
},
["Battlemaiden Ability Set 1"] = {
77035,
},
["Battlemaiden Ability Set 2"] = {
77036,
},
["Battlemaiden Ability Set 3"] = {
77037,
},
["Battlemaiden Ability Set 1.5"] = {
77038,
78099,
},
["Battlemaiden Ability Set Master"] = {
77039,
},
["See Harrison Skeleton"] = {
77040,
},
["Invocation de Marion Aile-de-ver"] = {
77041,
},
["Forme de corbeau des tempêtes"] = {
77042,
},
["Force Summon Marion"] = {
77043,
},
["Box Vehicle Trigger Aura"] = {
77044,
},
["Box Vehicle Trigger Spell"] = {
77049,
},
["Despawn Passengers"] = {
77050,
143553,
},
["Invocation d'une boîte"] = {
77052,
},
["See Thisalee in Shrine"] = {
77063,
},
["Tower Beam"] = {
77064,
},
["Porte aquatique"] = {
77070,
},
["Thal'darah Grove Phase Shift"] = {
77078,
},
["Call Blue Steel"] = {
77079,
77301,
},
["Crack the Whip!"] = {
77080,
},
["Underwater Doorway (Small)"] = {
77081,
},
["Stase douloureuse"] = {
77085,
},
["Mortar Fire"] = {
77091,
},
["Summon Shadowsworn Obstructor N"] = {
77092,
},
["Mortar Fire 2"] = {
77101,
},
["Summon Shadowsworn Obstructor NW"] = {
77115,
},
["Summon Shadowsworn Obstructor SW"] = {
77116,
},
["Omega Stance Grow Stacker"] = {
77117,
},
["Summon Shadowsworn Obstructor SE"] = {
77118,
},
["Omega Stance Grow Effect"] = {
77119,
},
["Summon Shadowsworn Obstructor NE"] = {
77120,
},
["Omega Stance Spider Trigger"] = {
77121,
},
["Omega Stance Spider Area Visual"] = {
77126,
},
["Omega Stance Spider Effect"] = {
77127,
},
["Perturber le rituel"] = {
77129,
87026,
87142,
181690,
},
["Purification spirituelle"] = {
77130,
213654,
},
["See Porcelain Prophet"] = {
77132,
},
["Omega Stance Stalker Visual"] = {
77137,
},
["Invocation du corps de Loramus"] = {
77159,
},
["Éclair de nimbus"] = {
77160,
292643,
295811,
},
["Undying Pirate Transform Aura"] = {
77192,
},
["Undead Officer Transform Aura"] = {
77193,
},
["Harrison Transform Aura"] = {
77195,
},
["See Pewter Prophet"] = {
77207,
},
["Loramus Ritual Aura"] = {
77211,
},
["Loramus Ritual Eye Beam"] = {
77214,
},
["Maîtrise : Afflictions puissantes"] = {
77215,
},
["Maîtrise : Maître démonologue"] = {
77219,
},
["Maîtrise : Énergies chaotiques"] = {
77220,
},
["Maîtrise : Eléments amplifiés"] = {
77223,
},
["Plaque d'armure"] = {
77224,
},
["Maîtrise : Soins profonds"] = {
77226,
},
["Cosmetic - Lightning Storm Cloud 2"] = {
77227,
},
["Camera"] = {
77229,
},
["Forcer l'armure"] = {
77231,
},
["Vague de roche"] = {
77234,
167054,
},
["Galak Stormer: Lightning Channeling & Lightning Storm Cloud 2"] = {
77236,
},
["Armure volante"] = {
77237,
},
["Poings chargés"] = {
77238,
156759,
156764,
326562,
338638,
338966,
454191,
},
["Inferno déchaîné"] = {
77241,
77262,
416506,
},
["Quest Complete - The Altar of Storms"] = {
77250,
},
["Éruption de lave"] = {
77273,
97317,
396178,
396179,
396180,
406581,
},
["Marteau d'étain"] = {
77275,
},
["Pieds brûlants"] = {
77276,
77277,
393004,
},
["Point chaud"] = {
77278,
77279,
77280,
},
["Pewter Pounder Quest Completion"] = {
77281,
},
["See Harrison Final"] = {
77282,
},
["Battlemaiden Vision 1 Kill Credit"] = {
77283,
},
["Battlemaiden Vision 2 Kill Credit"] = {
77284,
},
["Battlemaiden Vision 3 Kill Credit"] = {
77285,
},
["Shadow Cloak Field Aura"] = {
77286,
},
["Return Player to First Vision Point"] = {
77287,
},
["Shadow Cloak Deactivated"] = {
77288,
},
["Transform Bunny Ping - On First Vision"] = {
77289,
},
["Transform Bunny Ping - On Second Vision"] = {
77290,
},
["Transform Bunny Ping - On Third Vision"] = {
77291,
},
["Lame de la vierge combattante naz'jar"] = {
77292,
},
["Forcecast Summon Battlemaiden, Vision 1"] = {
77293,
},
["Invocation d'un rejeton de Sethria"] = {
77294,
},
["Trousse de reproduction grossière"] = {
77295,
},
["Création d'une reproduction bâclée"] = {
77296,
},
["Création d'une reproduction déchirée"] = {
77297,
},
["Création d'une reproduction tachée"] = {
77298,
},
["Création d'une reproduction maculée"] = {
77299,
},
["Rifleman Shoot Me"] = {
77300,
},
["Prison de Bien-né"] = {
77303,
77304,
77305,
77306,
77307,
},
["Invocation d'un œuf d'Aviana"] = {
77308,
},
["Summon Thisalee to Egg"] = {
77309,
},
["Turtle Parts 00"] = {
77310,
},
["Constriction Totem Aura"] = {
77311,
},
["Summon Dragonkin"] = {
77312,
},
["Réapprovisionnement en munitions"] = {
77313,
},
["Brûler le totem constricteur"] = {
77314,
},
["Summon Druids to Rescue Egg"] = {
77319,
},
["Summon Tamed Bombing Ray Alliance"] = {
77322,
},
["Summon Thunk Rescue"] = {
77324,
},
["Forcecast Ruins Assault Alliance"] = {
77325,
},
["Summon Rendel Rescue"] = {
77326,
},
["Marque de Sabot-Fendu"] = {
77327,
},
["Abandonner la boîte"] = {
77329,
},
["Explosifs improvisés"] = {
77330,
},
["Choc-o-matic d'Hexabrosse"] = {
77332,
},
["Prisonnier de la bulle"] = {
77335,
77336,
77339,
},
["Bubble Bound Summon Effect"] = {
77337,
},
["Bubble Bound Summon Trigger"] = {
77338,
},
["Bombing Run Finished, Near Side"] = {
77340,
},
["Bubble Bound Instakill"] = {
77341,
},
["Bombing Run Finished, Far Side"] = {
77342,
},
["Forcecast Bombing Run Complete, Near Side"] = {
77343,
},
["Forcecast Bombing Run Complete, Far Side"] = {
77344,
},
["Appel de l'orage"] = {
77345,
},
["Fusée de signal"] = {
77346,
},
["Bombe d'eau"] = {
77347,
77349,
77350,
77351,
82699,
82700,
},
["Etat de ténèbres"] = {
77348,
77458,
},
["Invocation de Bavette"] = {
77352,
},
["Dragon Transformation"] = {
77355,
77358,
109232,
},
["Malédiction d'épuisement"] = {
77357,
},
["Phase Shift 4: Ruins of Vashj'ir"] = {
77359,
},
["Pris sur le fait !"] = {
77360,
},
["Portal-Sentry Trigger Aura"] = {
77361,
},
["Apport d’air"] = {
77362,
},
["Portal-Sentry Validation Aura"] = {
77363,
},
["Examen"] = {
77364,
187307,
188183,
203396,
210122,
211629,
214263,
215521,
215523,
215525,
215527,
215528,
220937,
228020,
228933,
228936,
243657,
244078,
250855,
250856,
250857,
253366,
256564,
283285,
286512,
293042,
293057,
301196,
310825,
314470,
314471,
314472,
315056,
315062,
315063,
315877,
318049,
326164,
331103,
350708,
350710,
350711,
357027,
359092,
359453,
359463,
359623,
360397,
360398,
360399,
360400,
362434,
363545,
366136,
368022,
372812,
381332,
386796,
408850,
432246,
433617,
451809,
456209,
459727,
473022,
473269,
1224502,
1226973,
1231283,
1231285,
1231286,
1233145,
1233358,
1233359,
1233486,
1233864,
1241194,
1241196,
1241199,
1241200,
1241813,
1244868,
1271450,
1276908,
1276931,
1285657,
1286973,
1287656,
1287765,
1287863,
1288527,
1289381,
1291907,
1297364,
1309816,
1309849,
},
["Gimme Shelter! Kill Credit"] = {
77365,
},
["Bénédiction du parle-vague"] = {
77367,
77368,
381946,
},
["Battok Transform"] = {
77369,
},
["Résolution du chasseur de démons"] = {
77371,
},
["Poigne de démon de Loramus"] = {
77372,
},
["De plein fouet"] = {
77373,
181394,
185409,
270022,
271371,
271484,
275366,
275654,
276164,
347210,
392698,
445706,
445741,
455022,
471760,
1321348,
1321350,
},
["Vision"] = {
77375,
162680,
187396,
229485,
229594,
229609,
},
["Erunak Vision Teleport"] = {
77376,
},
["Erunak Vision Teleport Return"] = {
77377,
},
["Erunak Vision Aura 01"] = {
77378,
},
["Couteau de pierre"] = {
77380,
},
["Transférer l'âme"] = {
77382,
},
["Defend the Drill: Oil Drilling Rig Visual/Sound Aura Master"] = {
77383,
},
["Derrick à proximité"] = {
77384,
},
["Defend the Drill: Summon Galak Mauler"] = {
77385,
},
["Defend the Drill: Summon Galak Stormer"] = {
77386,
},
["Defend the Drill: Summon Galak Wrangler"] = {
77387,
},
["Demon Loramus Stun"] = {
77388,
},
["Jet de pierre"] = {
77389,
127457,
130775,
130777,
143853,
163085,
185980,
408888,
409706,
409846,
424328,
465337,
465338,
},
["Préparer un derrick"] = {
77390,
},
["Time Left to Pump"] = {
77391,
},
["Œuf luminescent"] = {
77392,
},
["Vecteur d'agents ultra-sécurisé"] = {
77393,
},
["Une prière pour Aviana"] = {
77394,
},
["Signature thermique"] = {
77395,
},
["Rescue Injured Soldier Credit"] = {
77398,
},
["Defend the Drill: Big Gusher"] = {
77401,
},
["See Aviana's Egg in Shrine"] = {
77402,
},
["See Aviana In Shrine"] = {
77403,
},
["Parachute gnome VeAU"] = {
77404,
77436,
},
["Mort de Loramus"] = {
77406,
},
["Quest Credit: Leave No Man Behind"] = {
77408,
},
["On ne laisse personne derrière"] = {
77412,
199037,
199038,
},
["Scoop Sand"] = {
77414,
},
["Lancer de poussière"] = {
77415,
261193,
275377,
},
["Poser le paquet de dynamite"] = {
77416,
},
["Collecte de granite carbonisé"] = {
77420,
},
["See Pollard P2"] = {
77421,
},
["See Pollard Q2"] = {
77423,
},
["Préparez-vous au lancement !"] = {
77424,
},
["Invocation de serviteur ardent"] = {
77426,
},
["Hellfire Effect"] = {
77427,
},
["Summon Erunak at Deepmist"] = {
77429,
},
["Summon Moanah at Deepmist"] = {
77430,
},
["Force Cast Deploy-a-tron"] = {
77431,
},
["Summon Rendel at Deepmist"] = {
77432,
},
["Spelunking Completion"] = {
77433,
},
["Go Blow that Horn: Whrrrl's Lightning"] = {
77435,
},
["Protocole de destruction"] = {
77437,
},
["Rendel Force Player Summon Totem"] = {
77439,
},
["Invocation d'un totem"] = {
77440,
118293,
118294,
118295,
118296,
},
["Strip See Invis"] = {
77444,
103108,
129615,
147215,
},
["See Deepmist Grotto Q3"] = {
77445,
},
["Player Cast See Invis Q3 - ALLIANCE"] = {
77446,
},
["Summon Pollard at Deepmist"] = {
77447,
},
["Player Cast Pollard Summon"] = {
77448,
},
["Surcharge d’Explosion de lave"] = {
77451,
285466,
290424,
290427,
},
["Corruption de Sargeras"] = {
77452,
77469,
},
["Invocation d'un entourloupeur illusoire"] = {
77453,
},
["Rockpool Rope Beam Tigger"] = {
77454,
},
["Rockpool Rope Beam R"] = {
77455,
},
["Cordes Rochecave"] = {
77456,
},
["Lumières éblouissantes"] = {
77457,
196810,
},
["Missile State"] = {
77463,
},
["Explosion de vide"] = {
77475,
153320,
170111,
186128,
186129,
186130,
280056,
294638,
294639,
294640,
},
["Invocation d'une caisse du Reflux sanglant"] = {
77476,
},
["Invocation d'un têtard rochecave"] = {
77480,
},
["Invocation d'un Murloc rochecave"] = {
77481,
},
["Maîtrise : Écho de la Lumière"] = {
77485,
},
["Maîtrise : Folie"] = {
77486,
},
["Écho de la Lumière"] = {
77489,
1242991,
1243021,
1243022,
1245974,
1252844,
1252850,
1252851,
1252854,
1252855,
1252899,
1252907,
1256319,
1256320,
},
["Nordu Burning Aura"] = {
77490,
},
["Maîtrise : Griffes rasoir"] = {
77493,
},
["Maîtrise : Harmonie"] = {
77495,
},
["Souffle d'Al'Akir"] = {
77496,
77497,
77498,
},
["Gnaws Death Anim Aura"] = {
77499,
},
["Regard fixe pétrifiant"] = {
77503,
},
["Grundig Threat Aura"] = {
77506,
77507,
},
["Ajouter des œufs"] = {
77509,
},
["Ajouter un cuissot de bélier"] = {
77510,
},
["Ajouter du fromage"] = {
77511,
},
["Ça GRÉSILLE"] = {
77512,
},
["Maîtrise : Bouclier de sang"] = {
77513,
},
["Maîtrise : Cœur gelé"] = {
77514,
},
["Maîtrise : Lame d'effroi"] = {
77515,
},
["Toxine de témérité"] = {
77517,
},
["See Hamuul at Shrine of Malorne"] = {
77519,
},
["See Hamuul at Grove of Aessina"] = {
77520,
},
["Force Reaction: Grimtotem Friendly"] = {
77521,
},
["Bloodwash Crate Visual"] = {
77523,
},
["Transform: Lion (Warrior)"] = {
77524,
},
["Transform: Master"] = {
77525,
},
["Lancer une caisse d'armes de l'Alliance"] = {
77526,
},
["Regain de ferveur !"] = {
77527,
77528,
},
["Burning Grimtotem"] = {
77529,
},
["Drop Horde General's Chest"] = {
77530,
},
["Camp Aparaje Skybox"] = {
77532,
},
["Bouclier de sang"] = {
77535,
179364,
259620,
262190,
262211,
263217,
265139,
266230,
276540,
277999,
292345,
},
["False Idols: Idol to Bunny"] = {
77542,
},
["The Future of the Rockpool: Quest Launch"] = {
77549,
},
["Forbidding Sea Aura"] = {
77551,
},
["Invocation de tonnerre enchaîné"] = {
77553,
},
["Nespirah Channel Beam"] = {
77554,
},
["Frappe sanglante"] = {
77558,
87359,
186729,
262750,
},
["Flaming"] = {
77559,
},
["Abandoned Bloodwash Crate Kill Credit"] = {
77563,
},
["Forcecast Summon Battlemaiden, Vision 2"] = {
77566,
},
["Marque des Magram"] = {
77567,
},
["Libération des aberrations"] = {
77569,
92703,
92704,
},
["Rituel de sang"] = {
77573,
80761,
136374,
136376,
158078,
158079,
159722,
159724,
164870,
165663,
180486,
187299,
187395,
187410,
202013,
215070,
215073,
215075,
215079,
215083,
215119,
248300,
253221,
254014,
254956,
261922,
265031,
268264,
268265,
274466,
277813,
277814,
279011,
279012,
279886,
},
["Summon Float Vehicle"] = {
77574,
},
["Souffle de pierre"] = {
77576,
93559,
96127,
96134,
156844,
156845,
156852,
163816,
173180,
173181,
174615,
174617,
254843,
270408,
330453,
346866,
374192,
393266,
408622,
413993,
413996,
414001,
414007,
414009,
},
["Invocation d'Aessina"] = {
77577,
},
["Save the Sentinel: Captured Feralas Sentinel's Anim & Invis"] = {
77578,
},
["The Brave and the Bold: Captured Freewind Brave's Anim & Invis"] = {
77579,
},
["Rituel de l'amulette"] = {
77581,
},
["Save the Sentinel: Captured Feralas Sentinel On Interact"] = {
77583,
},
["The Brave and the Bold: Captured Freewind Brave On Interact"] = {
77584,
},
["Surcharge de la pompe"] = {
77585,
},
["Explosion de naphte"] = {
77586,
77587,
77588,
},
["Return Player to Second Vision Point"] = {
77590,
},
["Void Infusion Visual"] = {
77591,
77592,
},
["Revitalisé !"] = {
77593,
},
["Force Player to Summon Aessina"] = {
77594,
},
["Force Player to Summon Float Bunny"] = {
77595,
},
["Larmes de Cénarius"] = {
77597,
},
["Remove Hyjal Burning Phase"] = {
77598,
},
["Taxi to Thal'darah Overlook Validate"] = {
77599,
},
["Taxi to Thal'darah Overlook"] = {
77600,
},
["Gelée débilitante"] = {
77602,
77615,
77948,
92910,
},
["Flagellins déracinés"] = {
77603,
77604,
},
["Sombre simulacre"] = {
77606,
77608,
77616,
94984,
},
["Portail du chaos"] = {
77607,
},
["Fracas résonnant"] = {
77611,
78168,
},
["Modulation"] = {
77612,
},
["Désir brûlant"] = {
77617,
77625,
},
["Summon Deepseeker Crab"] = {
77621,
},
["Éclair de suppression"] = {
77626,
},
["Invocation d'un serviteur embrasé"] = {
77627,
},
["Sauver un jeune druide"] = {
77628,
},
["Déposer un jeune druide"] = {
77629,
},
["Commande l'hippogriffe de Thal'darah"] = {
77630,
},
["Sifflet à hippogriffe de Thal'darah"] = {
77631,
},
["Invocation de Duarn"] = {
77632,
},
["Fathom-Lord Zin'jatar Credit"] = {
77633,
},
["Overseer Idra'kess Credit"] = {
77634,
},
["Lady Sira'kess Credit"] = {
77635,
},
["Nuke"] = {
77636,
78187,
84321,
103119,
133259,
},
["Nuclear Smoke"] = {
77637,
},
["Invocation de l'hippogriffe de Thal'darah"] = {
77638,
},
["Kvaldir Exectuion Ping"] = {
77641,
},
["Twilight's Hammer Banner"] = {
77642,
},
["Feu du Crépuscule"] = {
77643,
},
["Ping Bunny"] = {
77644,
122816,
407668,
429526,
},
["Gangresang"] = {
77645,
80174,
180248,
215284,
431146,
},
["Gangrimprégné"] = {
77647,
84325,
168772,
186204,
190145,
206980,
217905,
217908,
217912,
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
},
["Chevaucher l'hippogriffe de Thal'darah"] = {
77648,
},
["Green Braid Channel (Duarn)"] = {
77651,
},
["Ejection de la bombe"] = {
77660,
},
["Third Flamegate Entry"] = {
77662,
},
["Lancer une corde"] = {
77664,
398591,
},
["Phase Shift 5: Ruins of Vashj'ir"] = {
77665,
},
["Tourbillon de feu"] = {
77666,
77670,
361451,
362178,
397207,
397208,
397714,
397715,
397716,
397717,
421469,
421470,
427343,
427344,
427348,
428999,
431777,
432746,
432748,
432750,
443931,
443935,
443936,
443937,
},
["Pierre de souffle"] = {
77671,
},
["Pulsation de sonar"] = {
77672,
77675,
92526,
92530,
147976,
147979,
},
["Invocation de pulsation de sonar"] = {
77673,
},
["Sonar Pulse Periodic Trigger"] = {
77674,
},
["Ready Thrown w/ Javelin"] = {
77677,
},
["Imprison Self"] = {
77678,
},
["Déflagration brûlante"] = {
77679,
294292,
294548,
294550,
355736,
355737,
355738,
371786,
381292,
383347,
388371,
412560,
419248,
},
["Summon Imprisoned Soldier 000"] = {
77680,
},
["Force Player Summon Imprisoned Soldier 000"] = {
77681,
},
["Prendre le butin sur un crabe cherchefonds"] = {
77684,
},
["Force Player Summon Imprisoned Soldier 001"] = {
77685,
},
["Summon Imprisoned Soldier 001"] = {
77686,
},
["Force Player Summon Imprisoned Soldier 002"] = {
77687,
},
["Summon Imprisoned Soldier 002"] = {
77688,
},
["Crachement de magma"] = {
77689,
77690,
77839,
99335,
99336,
99868,
153494,
153498,
153513,
175259,
213778,
386991,
392283,
},
["Dummy Spacer Aura - 0.5 Second"] = {
77691,
},
["Force Player Summon Imprisoned Soldier 003"] = {
77696,
},
["Summon Imprisoned Soldier 003"] = {
77697,
},
["Explosion de magma"] = {
77703,
152598,
382563,
382564,
390974,
392125,
392126,
403578,
403579,
403583,
407359,
407369,
407372,
1228152,
1254719,
},
["Summon Imprisoned Soldier 004"] = {
77704,
},
["Force Player Summon Imprisoned Soldier 004"] = {
77705,
},
["Rescue Balloon Aura"] = {
77706,
},
["Red Bloody Aura"] = {
77707,
},
["Force Player Summon Imprisoned Soldier 005"] = {
77708,
},
["Resonating Clash"] = {
77709,
},
["Summon Imprisoned Soldier 005"] = {
77710,
},
["Summon Imprisoned Soldier 006"] = {
77713,
},
["Force Player Summon Imprisoned Soldier 006"] = {
77714,
},
["Vertige"] = {
77717,
173586,
},
["Summon Idra'kess Ambusher"] = {
77719,
},
["Tisse ombre"] = {
77721,
90673,
90674,
90678,
186686,
},
["Fouet de Vide"] = {
77722,
},
["Summon Imprisoned Soldier 007"] = {
77723,
},
["Force Player Summon Imprisoned Soldier 007"] = {
77724,
},
["Invocation d'un enfant de Tortolla"] = {
77725,
},
["Summon Imprisoned Soldier 008"] = {
77726,
},
["Force Player Summon Imprisoned Soldier 008"] = {
77727,
},
["Summon Imprisoned Soldier 009"] = {
77728,
},
["Force Player to Summon Child of Tortolla"] = {
77729,
},
["Force Player Summon Imprisoned Soldier 009"] = {
77730,
},
["Goutte aqueuse"] = {
77731,
},
["Summon Imprisoned Soldier 010"] = {
77732,
},
["Force Player Summon Imprisoned Soldier 010"] = {
77733,
},
["Summon Imprisoned Soldier 011"] = {
77734,
},
["Force Player Summon Imprisoned Soldier 011"] = {
77735,
},
["La puissance des tortues !"] = {
77736,
},
["Summon Imprisoned Soldier 012"] = {
77737,
},
["Force Player Summon Imprisoned Soldier 012"] = {
77738,
},
["Summon Imprisoned Soldier 013"] = {
77739,
},
["Force Player Summon Imprisoned Soldier 013"] = {
77740,
},
["Fumigène de sauvetage"] = {
77741,
},
["Nemesis Crystal Red Glow Effect"] = {
77742,
},
["Summon Idra'kess Ambusher - 50% Hit"] = {
77750,
},
["Nemesis Crystal Examination"] = {
77753,
},
["Force Player to Examine Nemesis Crystal"] = {
77754,
},
["Vague de lave"] = {
77756,
77762,
98873,
98928,
100549,
148204,
174928,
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
449556,
},
["Silversand Burrow"] = {
77759,
},
["Frisson mordant"] = {
77760,
77763,
207072,
373678,
373679,
373681,
},
["Ruée rugissante"] = {
77761,
77764,
106898,
259168,
441493,
441497,
441498,
},
["Carapace de Tortolla"] = {
77770,
77775,
},
["Invocation d'un lanceur de glaive darnassien"] = {
77771,
77772,
},
["Camouflage d'écumeur crins-de-givre"] = {
77780,
},
["Flammes soniques"] = {
77782,
78864,
78945,
},
["Presque féroce"] = {
77783,
},
["Immortal Coil Quest Invisibility Detection 1"] = {
77784,
},
["Remove Turtle Aura"] = {
77785,
},
["Flammes consumantes"] = {
77786,
100505,
100506,
126033,
134394,
134395,
134396,
134981,
134982,
358013,
358017,
358018,
358042,
358070,
},
["Souffle décapant"] = {
77788,
77791,
346612,
},
["Feu de marais"] = {
77789,
},
["Immmortal Coil See Invisibility Erunak"] = {
77790,
},
["Amberstill Defense Credit"] = {
77792,
},
["Third Flamegate Exit"] = {
77802,
},
["Forcecast: Summon Deepseeker Crab"] = {
77804,
},
["Collier de mastiff"] = {
77807,
},
["Mastiff Chains"] = {
77809,
},
["Egg Kersplat"] = {
77810,
},
["Second Flamegate Exit"] = {
77815,
},
["Donner une Rune de retour"] = {
77819,
},
["Rune de retour"] = {
77820,
},
["Creuser à la recherche d'artéfacts"] = {
77821,
},
["See Drowning Warriors"] = {
77822,
},
["See Drowning Soldiers"] = {
77823,
},
["Generic Quest Invisibility D 2.0"] = {
77824,
},
["Souffle d'ombreflamme"] = {
77826,
},
["Cue Fandral to Despawn"] = {
77828,
},
["Sommeil de trogg"] = {
77831,
},
["Forcecast Summon Idra'kess Ambusher - Master"] = {
77834,
},
["Horde Pay It Forward See Inv"] = {
77835,
},
["Horde Quest Invisibility Detection 2"] = {
77837,
},
["Sphère impénétrable"] = {
77841,
},
["Broken Resolve"] = {
77843,
},
["Invocation d'un chariot de Krom'gar"] = {
77847,
},
["À bord du chariot de Krom'gar"] = {
77848,
},
["General Trigger 1 to Vehicle"] = {
77849,
128871,
},
["Grunt de Krom'gar"] = {
77851,
},
["See Quest Invis 4, Quest"] = {
77852,
77860,
},
["Quest Complete: 25945"] = {
77853,
},
["Cosmetic - Dark Channeling (State Effect, Non-Channeled)"] = {
77854,
},
["Cosmetic - Arcane Channeling (State Effect, Non-Channeled)"] = {
77855,
},
["Those Aren't Masks: Create Merciless Head"] = {
77856,
},
["Nazgrim Transform"] = {
77857,
},
["Immortal Coil Invis Swap 2-3"] = {
77858,
},
["Immortal Coil Quest Invisibility Detection 3"] = {
77859,
},
["See Quest Invis 5"] = {
77861,
85339,
88234,
90342,
90528,
90747,
91952,
92358,
92550,
94445,
95477,
97745,
98540,
102393,
102873,
104083,
104567,
106196,
108914,
109303,
110477,
114897,
127435,
},
["Cancel See Invis Jorlan"] = {
77862,
},
["Generic Quest Invisibility \"5,\" Dungeon Set 2.0"] = {
77863,
},
["Enter Fight Phase Aura HORDE"] = {
77864,
},
["Summon Nazgrim [P-7]"] = {
77865,
},
["Summon Erunak [P-7]"] = {
77866,
},
["Summon Warrior1 [P-7]"] = {
77867,
},
["Summon Warrior 2 [P-7]"] = {
77868,
},
["Summon Warrior 3 [P-7]"] = {
77869,
},
["Summon Warrior 4 [P-7]"] = {
77870,
},
["Summon Warrior 5 [P-7]"] = {
77871,
},
["Phase 8 Aura - Immortal Coil and Legion's Fate"] = {
77872,
},
["Phase 7 Aura - Immortal Coil and Legion's Fate"] = {
77873,
},
["Immortal Coil Invis Self"] = {
77874,
},
["Nazgrim Ping Companions"] = {
77875,
},
["Nazgrim Tag Naga"] = {
77877,
},
["Summon Naga 01"] = {
77879,
},
["Summon Nespirah Abscess (East)"] = {
77880,
},
["Summon Azsh'ir Scout"] = {
77882,
},
["Nazgrim Ping Companions 01"] = {
77883,
},
["Coulée d'eau"] = {
77885,
131948,
131950,
},
["Summon Nespirah Abscess (North)"] = {
77886,
},
["Summon Nespirah Abscess (Northeast)"] = {
77887,
},
["Summon Nespirah Abscess (Northwest)"] = {
77888,
},
["Summon Nespirah Abscess (South)"] = {
77890,
},
["Summon Nespirah Abscess (Southeast)"] = {
77891,
},
["Summon Nespirah Abscess (Southwest)"] = {
77892,
},
["Summon Nespirah Abscess (West)"] = {
77893,
},
["Souffle d'Azshara"] = {
77894,
},
["Bubble and Abscess Summon - Master"] = {
77895,
},
["Remove Impenetrable Sphere Stack"] = {
77897,
},
["Remove Impenetrable Sphere Stack - Forcecast"] = {
77899,
},
["Transfer Phase 7-8"] = {
77903,
},
["Spike Visual"] = {
77904,
83480,
},
["Summon Frozen Tomb"] = {
77906,
},
["S'empaler soi-même"] = {
77907,
},
["Freeze Anim (Ready 1H)"] = {
77910,
},
["Red Radiation (Small)"] = {
77911,
},
["Remède"] = {
77912,
242870,
},
["Tournoiement du crochet"] = {
77913,
},
["See Quest Invis 6"] = {
77914,
85817,
90436,
90726,
92275,
94703,
97746,
98541,
102395,
102874,
104134,
105005,
114455,
127436,
132667,
},
["Summon Escape Seahorse (Horde)"] = {
77915,
},
["Sélectionneur de chaudron"] = {
77916,
},
["Lancer le crochet"] = {
77917,
77941,
},
["Tempête de foudre"] = {
77918,
79047,
81562,
105465,
105467,
118003,
118004,
118005,
118007,
118008,
118040,
118053,
118054,
118055,
118064,
118077,
120562,
136192,
137260,
137261,
137283,
137313,
137966,
138187,
138234,
138299,
139982,
140549,
140551,
140553,
140554,
140555,
140560,
140774,
140775,
140808,
140811,
140819,
163724,
205002,
205467,
205475,
205476,
205520,
213079,
213087,
213088,
213093,
238620,
240171,
240173,
240176,
245137,
266009,
266012,
266019,
266021,
266053,
266054,
266055,
276258,
276260,
276262,
302722,
302733,
302734,
302736,
307308,
307311,
308176,
372136,
372138,
372144,
376182,
377760,
377762,
382173,
382174,
392486,
392488,
392572,
396986,
404707,
404708,
404709,
404710,
404712,
404715,
447926,
447927,
447929,
447930,
1296942,
},
["Summon Escape Seahorse (Alliance)"] = {
77920,
},
["Frappe glissante"] = {
77921,
},
["See Quest Invis 5, D Set 2.0"] = {
77923,
78042,
},
["Lancer une bouteille rouge"] = {
77925,
77928,
},
["Summon Escape Seahorse (Master)"] = {
77927,
},
["Chain Visual"] = {
77929,
77940,
79025,
79026,
79573,
85851,
178080,
},
["Phase Shift 6: Ruins of Vashj'ir"] = {
77930,
},
["Phase Shift 7: Ruins of Vashj'ir"] = {
77931,
},
["Lancer une bouteille bleue"] = {
77932,
77934,
},
["Étendard de l'Alliance"] = {
77935,
},
["Summon Erunak (Nespirah)"] = {
77936,
},
["Lancer la bouteille verte"] = {
77937,
77938,
},
["Forcecast Summon Erunak (Nespirah)"] = {
77945,
},
["Generic Quest Invisibility \"6,\" Shaman Spirit"] = {
77947,
},
["Étendard de la Horde"] = {
77951,
},
["Forcecast Summon Duarn/Erunak"] = {
77958,
},
["Summon Deepseeker Crab II"] = {
77959,
},
["Morsure de Boule-de-gras"] = {
77962,
},
["Searing Flame Missile Effect"] = {
77967,
},
["Parasite de lave"] = {
77969,
78019,
78020,
78936,
},
["Armement de la mine"] = {
77976,
},
["« Tueur d'elfe »"] = {
77979,
},
["Temporary Player Invisibility"] = {
77980,
},
["Cancel Temp Invis"] = {
77981,
},
["[DND]Play"] = {
77984,
},
["Put It On: Teleport - Alliance"] = {
77986,
},
["Catalyseur de croissance"] = {
77987,
},
["Put It On: Summon Merciless One in Control of You"] = {
77988,
},
["Aura de l'artéfact"] = {
77989,
},
["Libération de tous les serviteurs"] = {
77991,
},
["Frappe commotionnante"] = {
77993,
},
["Put It On: Merciless One Controlled You's Mirror Image Aura"] = {
77996,
},
["Creator Summon Erunak Rescue P8"] = {
77997,
},
["[DND] Play"] = {
77999,
78000,
78001,
78002,
78003,
},
["Sans-pitié"] = {
78004,
265006,
},
["Summon Erunak Rescue P8"] = {
78005,
},
["Summon Thunk Rescue P8"] = {
78007,
},
["Put It On: Summon Merciless One Controlled You"] = {
78008,
},
["Summon Rendel Rescue P8"] = {
78009,
},
["Fiasco's Pack"] = {
78012,
},
["Flamme ronflante"] = {
78018,
78023,
78272,
78540,
78545,
78554,
78555,
78970,
78971,
78995,
78998,
294865,
294867,
294869,
},
["Put It On: Summon Engineer Hexascrub"] = {
78021,
},
["Put It On: Summon Fiasco Sizzlegrin"] = {
78022,
},
["Roaring Flame Visual"] = {
78024,
},
["Dun Morogh - Unlearned Flight to Ironforge Airfield"] = {
78025,
},
["Sonic Fireball Trigger"] = {
78030,
},
["Force Cast Begin Flight to Airfield"] = {
78035,
},
["See Gurrok P1"] = {
78036,
},
["Cosmetic - Strangulate State"] = {
78037,
},
["See Quest Invis 4 (Quest)"] = {
78041,
},
["See Quest Invis 6, Shaman Spirit"] = {
78044,
},
["See Gurrok Q1"] = {
78045,
},
["Appât"] = {
78047,
81945,
294389,
294393,
295794,
309001,
321826,
389153,
394239,
1249626,
1280043,
1281413,
1283696,
},
["Summon Tamed Bombing Ray Horde"] = {
78051,
},
["Clear Infrared Heat Focals"] = {
78052,
},
["Forcecast Ruins Assault Horde"] = {
78053,
},
["Sergent de Krom'gar"] = {
78054,
},
["See Quest Invis 7, Brew of the Month"] = {
78055,
},
["Generic Quest Invisibility \"7,\"  Brew of the Month"] = {
78056,
},
["Spelunking Completion - HORDE"] = {
78063,
},
["Summon Moanah at Deepmist - HORDE"] = {
78065,
},
["Player Cast Gurrok Summon"] = {
78067,
},
["Summon Gurrok at Deepmist"] = {
78070,
},
["Souffle sonique"] = {
78075,
78098,
78100,
},
["Strip See Invis Gurrok"] = {
78076,
},
["Summon Rendel at Deepmist HORDE"] = {
78077,
},
["See Pollard Q4"] = {
78078,
},
["See Gurrok D2"] = {
78079,
},
["Player Cast See Invis Q3 - HORDE"] = {
78080,
},
["Complete Battle for Gilneas Daily quest"] = {
78081,
78082,
},
["Put It On: Summon Jorlan Trueblade"] = {
78083,
},
["Put It On: Summon Bloodguard Toldrek"] = {
78084,
},
["Put It On: Summon Lieutenant \"Foxy\" Topper"] = {
78085,
},
["Put It On: Summon Sergeant Gertrude"] = {
78086,
},
["Cosmetic - Cower (Upper Body) Anim Kit"] = {
78087,
160138,
217783,
},
["Sonic Breath Summon"] = {
78091,
},
["Pistage"] = {
78092,
99826,
178842,
251599,
324610,
375338,
397741,
404923,
406605,
423477,
467431,
474095,
},
["Jets de magma"] = {
78094,
78095,
78124,
78194,
93018,
93022,
125394,
133608,
},
["Infection parasitique"] = {
78097,
78941,
},
["Red Streaks Firework (Do Not Log)"] = {
78102,
},
["Yellow Rose Firework (Do Not Log)"] = {
78103,
},
["Blue Firework (Do Not Log)"] = {
78104,
},
["Green Firework (Do Not Log)"] = {
78105,
},
["Purple Firework (Do Not Log)"] = {
78106,
},
["Teleport to Rut'theran"] = {
78107,
},
["Summon Dark Iron Invader"] = {
78109,
},
["Impossible à cibler"] = {
78111,
},
["Put It On: Teleport - Horde"] = {
78112,
},
["Onde de choc du Crépuscule"] = {
78113,
79565,
100016,
},
["Charge du Crépuscule"] = {
78114,
86584,
},
["Boule de feu sonique"] = {
78115,
},
["See Imprisoned Soldiers"] = {
78118,
},
["See Imprisoned Warriors"] = {
78119,
},
["Pleine puissance, pas de régénération"] = {
78120,
},
["Bouclier flamboyant"] = {
78125,
101484,
},
["Renforcement du brasier"] = {
78133,
78134,
78135,
},
["Armure flamboyante"] = {
78137,
247083,
},
["Fissure du Crépuscule"] = {
78160,
93546,
},
["Renfort d'armure sauvage lourd"] = {
78166,
78437,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 00"] = {
78167,
},
["Armure de jambe brûlée"] = {
78169,
78419,
},
["Armure de jambe crépusculaire"] = {
78170,
78420,
},
["Armure de jambe en écailles de dragon"] = {
78171,
78477,
},
["Armure de jambe calcinécaille"] = {
78172,
78478,
},
["Emote State Hold Rifle"] = {
78174,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 02"] = {
78182,
},
["Cautérisation de la plaie"] = {
78183,
166661,
1290199,
},
["Découper la chair"] = {
78184,
268214,
303162,
},
["Force Player Summon Imprisoned Warrior 000"] = {
78185,
},
["Lure Nibbler"] = {
78186,
},
["Summon Imprisoned Warrior 000"] = {
78188,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 04"] = {
78190,
},
["Grignoteur capturé"] = {
78191,
},
["Cosmetic - Deepholm Rock"] = {
78193,
},
["Appeler un météore"] = {
78196,
288920,
288921,
288922,
288925,
},
["Canalisation du Crépuscule"] = {
78198,
88113,
293044,
},
["Armure étouffante"] = {
78199,
},
["Zéro absolu"] = {
78201,
78206,
78208,
78223,
206585,
258660,
334692,
334693,
372456,
372458,
372990,
373004,
375450,
377047,
377048,
377233,
377237,
387838,
387880,
387928,
388008,
396722,
},
["Intro 1 Transform Visual"] = {
78205,
},
["Souffle de flamme ronflante"] = {
78207,
78221,
78353,
78354,
78503,
},
["Impact de météore"] = {
78209,
87701,
99287,
212380,
},
["Force Player Summon Imprisoned Warrior 001"] = {
78210,
},
["Canalisation de fusion de l'armure"] = {
78211,
79536,
},
["Summon Imprisoned Warrior 001"] = {
78212,
},
["Roaring Flame Breath Summon"] = {
78213,
},
["Force Player Summon Imprisoned Warrior 002"] = {
78214,
},
["Summon Imprisoned Warrior 002"] = {
78215,
},
["Bubble Effect"] = {
78216,
278614,
},
["Building Speed Trigger"] = {
78217,
},
["Building Speed Effect"] = {
78218,
},
["Lueur du crabe"] = {
78224,
},
["Nova d'acide"] = {
78225,
},
["Canalisation de la naissance de flamme du Crépuscule"] = {
78226,
},
["Roaring Flame Breath Reverse Cast"] = {
78230,
},
["Force Player Summon Imprisoned Warrior 003"] = {
78231,
},
["Summon Imprisoned Warrior 003"] = {
78232,
},
["Summon Imprisoned Warrior 004"] = {
78233,
},
["Summon Imprisoned Warrior 005"] = {
78234,
},
["Summon Imprisoned Warrior 006"] = {
78235,
},
["Summon Imprisoned Warrior 007"] = {
78236,
},
["Summon Imprisoned Warrior 008"] = {
78237,
},
["Summon Imprisoned Warrior 009"] = {
78238,
},
["Summon Imprisoned Warrior 010"] = {
78239,
},
["Summon Imprisoned Warrior 011"] = {
78240,
},
["Summon Imprisoned Warrior 012"] = {
78241,
},
["Summon Imprisoned Warrior 013"] = {
78242,
},
["Précision crépusculaire"] = {
78243,
},
["Force Player Summon Imprisoned Warrior 004"] = {
78246,
},
["Force Player Summon Imprisoned Warrior 005"] = {
78247,
},
["Force Player Summon Imprisoned Warrior 006"] = {
78248,
},
["Force Player Summon Imprisoned Warrior 007"] = {
78249,
},
["Force Player Summon Imprisoned Warrior 008"] = {
78250,
},
["Force Player Summon Imprisoned Warrior 009"] = {
78251,
},
["Force Player Summon Imprisoned Warrior 010"] = {
78252,
},
["Force Player Summon Imprisoned Warrior 011"] = {
78253,
},
["Force Player Summon Imprisoned Warrior 012"] = {
78254,
},
["Force Player Summon Imprisoned Warrior 013"] = {
78255,
},
["Appel de Papa Castagne"] = {
78256,
},
["Contrôle de Papa Castagne"] = {
78257,
},
["Whisper to Large Daddy"] = {
78258,
78259,
},
["Summon Mr. D"] = {
78260,
},
["Return Player to Final Vision Point"] = {
78262,
},
["Phase Shift 3: Que'Dormir Terrace"] = {
78263,
},
["Forcecast Summon Battlemaiden, Vision 3"] = {
78265,
},
["Sira'kess Tide Priestess Orders Credit"] = {
78266,
},
["Fathom-Caller Azrajar Orders Credit"] = {
78267,
},
["Naz'jar Honor Guard Orders Credit"] = {
78268,
},
["Quest Credit: That's Why They Call Them Peons"] = {
78269,
},
["Summon Kvaldir Reckoner"] = {
78270,
},
["Phase Shift 1 Kelp Forest and Holding Pens"] = {
78271,
},
["Creature - Flametongue Weapon Proc"] = {
78275,
},
["Casque de plongée de chien"] = {
78276,
},
["Invocation d’un œuf d’anguille explosif"] = {
78277,
78514,
},
["Attirer l'anguille"] = {
78278,
78511,
},
["Détonanguille"] = {
78279,
78516,
},
["Summon Oskar Digsong"] = {
78283,
},
["Contrôle d'un canon lourd gobelin"] = {
78286,
},
["Dominer la créature"] = {
78287,
294156,
},
["Dominate Great Shark - TRIGGERED"] = {
78288,
},
["Force Player Ride Shark"] = {
78289,
},
["Ride Famished Shark"] = {
78290,
},
["Ironforge Bomber Aura"] = {
78291,
},
["Bombes !"] = {
78292,
102209,
102210,
102211,
122160,
122207,
124439,
132935,
132938,
132939,
132940,
141440,
141441,
153802,
153805,
155913,
155917,
176297,
271438,
275545,
275546,
277459,
277462,
287277,
287281,
472627,
472628,
472629,
1231792,
1262561,
},
["Manger le Naga"] = {
78296,
},
["Retour en lieu sûr"] = {
78297,
},
["Shark Bait Aura"] = {
78300,
},
["Shark Attack Enabler"] = {
78301,
},
["Mangez-moi !"] = {
78302,
267926,
267929,
435132,
435134,
1282210,
},
["Eat Naga Spell"] = {
78303,
},
["Kill Credit to Target's Master"] = {
78305,
},
["Légionnaire de Krom'gar"] = {
78306,
78310,
},
["Quest Check Aura"] = {
78307,
},
["Enable Return Aura"] = {
78308,
},
["Contrôle des grades de Krom'gar"] = {
78309,
},
["Effacer les auras"] = {
78311,
105288,
114267,
},
["More Blood for the Depths: Wavespeaker Valoren's Shark Pushback"] = {
78313,
},
["Rider Cheer"] = {
78314,
},
["Fouettez-les !"] = {
78315,
},
["Fouetté !"] = {
78317,
},
["Transfer Phase 2-1"] = {
78319,
},
["Phase Shift 8: Quel'Dormir Terrace"] = {
78322,
},
["Phase Shift 9: Quel'Dormir Terrace"] = {
78323,
},
["Phase Shift 10: Quel'Dormir Terrace"] = {
78324,
},
["Free Wil'hai: Wil'hai Break Free Check"] = {
78326,
},
["Whipped!"] = {
78327,
},
["Forcecast Phase Shift 9: Quel'Dormir Terrace"] = {
78329,
},
["Forcecast Phase Shift 10: Quel'Dormir Terrace"] = {
78330,
},
["Battlemaiden Final Phase Master"] = {
78332,
},
["Free Wil'hai: Tentacle Horror - Constrict Cover"] = {
78333,
},
["Subdued Kobold Debuff"] = {
78334,
},
["Dispel Subdued Kobold Counter"] = {
78335,
},
["Puissance du vaudou"] = {
78336,
78337,
78338,
258950,
},
["Tentacle Horror: Constrict Ride Vehicle"] = {
78339,
},
["Souffler dans le cor de guerre kobold"] = {
78341,
},
["Clearing the Defiled: Defile Me Aura"] = {
78342,
},
["Clearing the Defiled: Corruption from Below Beam"] = {
78343,
},
["Clearing the Defiled: Defiled Visual"] = {
78344,
},
["Champion de Krom'gar"] = {
78345,
78346,
},
["Bombe de gaz naturel"] = {
78348,
78349,
},
["See Alliance Spies"] = {
78350,
},
["Alliance Spy Visual"] = {
78351,
},
["Burning Bomber State"] = {
78357,
},
["Clearing the Defiled: Corruption from Below Bolt Visual"] = {
78361,
},
["Mutilé à mort"] = {
78362,
},
["Lance d'incendie"] = {
78363,
},
["Totem de détention d'Erunak"] = {
78365,
},
["Into the Totem: Dummy to Totem on Death"] = {
78366,
},
["Into the Totem: Erunak's Confinement Totem Area Aura - Trigger"] = {
78368,
},
["Invocation d'un démolisseur de Krom'gar"] = {
78374,
},
["Renfort d'armure sauvage"] = {
78379,
},
["Cape sauvage"] = {
78380,
},
["Mini Thor"] = {
78381,
},
["Cosmetic - Searing Flame"] = {
78382,
},
["Cosmetic - Searing Flame Missile Effect"] = {
78383,
},
["Searing Flame Visual"] = {
78387,
},
["Brassards du tsunami"] = {
78388,
},
["Rallier les défenseurs de l'aérodrom"] = {
78389,
},
["Grignoteur caché"] = {
78392,
},
["Planter la bannière de Forgefer"] = {
78395,
},
["Ceinture du tsunami"] = {
78396,
},
["Filet ignifugé"] = {
78397,
},
["Brassards de la marque sombre"] = {
78398,
},
["Gants de la marque sombre"] = {
78399,
},
["Brassards liés au vent"] = {
78400,
},
["Gants liés au vent"] = {
78401,
},
["Brassards coque-rasoir"] = {
78402,
},
["Colère de la fournaise"] = {
78403,
},
["Epaulières coque-rasoir"] = {
78404,
},
["Cape en écailles durcies"] = {
78405,
},
["Gants du tsunami"] = {
78406,
},
["Bottes de la marque sombre"] = {
78407,
},
["Bottes liées au vent"] = {
78408,
},
["Bottes coque-rasoir"] = {
78409,
},
["Bottes du tsunami"] = {
78410,
},
["Epaulières de la marque sombre"] = {
78411,
},
["Ceinture liée au vent"] = {
78413,
},
["Gants coque-rasoir"] = {
78414,
},
["Epaulières du tsunami"] = {
78415,
},
["Ceinture de la marque sombre"] = {
78416,
},
["Epaulières liées au vent"] = {
78417,
},
["Ceinture coque-rasoir"] = {
78418,
},
["Corselet du tsunami"] = {
78423,
},
["Heaume de la marque sombre"] = {
78424,
},
["Jambières liées au vent"] = {
78425,
},
["Heaume coque-rasoir"] = {
78426,
},
["Jambières du tsunami"] = {
78427,
},
["Corselet de la marque sombre"] = {
78428,
},
["Pansière liée au vent"] = {
78429,
},
["Jambières coque-rasoir"] = {
78430,
},
["Roaring Flame Breath Fire Periodic"] = {
78431,
},
["Heaume du tsunami"] = {
78432,
},
["Jambières de la marque sombre"] = {
78433,
},
["Heaume lié au vent"] = {
78434,
},
["Pansière coque-rasoir"] = {
78435,
},
["Cuir sauvage lourd"] = {
78436,
},
["Cape des bêtes"] = {
78438,
},
["Cape de guerre"] = {
78439,
},
["Brassards vicieux en peau de wyrm"] = {
78444,
},
["Ceinture vicieuse en peau de wyrm"] = {
78445,
},
["Brassards vicieux en cuir"] = {
78446,
},
["Gants vicieux en cuir"] = {
78447,
},
["Brassards vicieux en calcinécailles"] = {
78448,
},
["Gants vicieux en calcinécailles"] = {
78449,
},
["Brassards vicieux en écailles de dragon"] = {
78450,
},
["Epaulières vicieuses en écailles de dragon"] = {
78451,
},
["Gants vicieux en peau de wyrm"] = {
78452,
},
["Bottes vicieuses en peau de wyrm"] = {
78453,
},
["Bottes vicieuses en cuir"] = {
78454,
},
["Epaulières vicieuses en cuir"] = {
78455,
},
["Bottes vicieuses en calcinécailles"] = {
78456,
},
["Ceinture vicieuse en calcinécailles"] = {
78457,
},
["Bottes vicieuses en écailles de dragon"] = {
78458,
},
["Gants vicieux en écailles de dragon"] = {
78459,
},
["Ceinture des murmures néfastes"] = {
78461,
},
["Écharpe foudrecuir"] = {
78462,
},
["Ceinture de vipère côtelée"] = {
78463,
},
["Epaulières vicieuses en peau de wyrm"] = {
78464,
},
["Lure Stalk Visual"] = {
78466,
},
["Plastron vicieux en peau de wyrm"] = {
78467,
},
["Ceinture vicieuse en cuir"] = {
78468,
},
["Heaume vicieux en cuir"] = {
78469,
},
["Epaulières vicieuses en calcinécailles"] = {
78470,
},
["Jambières vicieuses en calcinécailles"] = {
78471,
},
["Ceinture vicieuse en écailles de dragon"] = {
78473,
},
["Heaume vicieux en écailles de dragon"] = {
78474,
},
["Cape lame-de-rasoir"] = {
78475,
},
["Cape crépusculaire en écailles de dragon"] = {
78476,
},
["Jambières vicieuses en peau de wyrm"] = {
78479,
},
["Heaume vicieux en peau de wyrm"] = {
78480,
},
["Plastron vicieux en cuir"] = {
78481,
},
["Jambières vicieuses en cuir"] = {
78482,
},
["Plastron vicieux en calcinécailles"] = {
78483,
},
["Heaume vicieux en calcinécailles"] = {
78484,
},
["Jambières vicieuses en écailles de dragon"] = {
78485,
},
["Plastron vicieux en écailles de dragon"] = {
78486,
},
["Corselet de la fureur naturelle"] = {
78487,
},
["Pansière d'assassin"] = {
78488,
},
["Corselet crépusculaire en écailles"] = {
78489,
},
["Tunique tue-dragon"] = {
78490,
},
["Cri de dragonnet"] = {
78491,
},
["Bombe de Forgefer"] = {
78499,
},
["Dun Morogh: Unlearned Airfield Taxi"] = {
78510,
},
["Vortex de sable"] = {
78515,
79109,
79399,
79441,
79447,
83096,
83097,
93570,
173390,
306516,
306517,
},
["Cliffwalker Post Phase Quest 05"] = {
78517,
},
["Cliffwalker Post Phase Quest 06"] = {
78518,
},
["Invocation de loup"] = {
78519,
153723,
164384,
164398,
},
["Summon Kvaldir Bonesnapper"] = {
78520,
},
["Forcecast Summon Kvaldir Bonesnapper"] = {
78522,
},
["Into the Totem: Erunak's Confinement Totem Area Aura - Effect"] = {
78523,
},
["Transfer Phase 1-2"] = {
78525,
},
["Bataille de Gilnéas"] = {
78528,
},
["Général de Krom'gar"] = {
78529,
},
["Teleport to Sand Vortex"] = {
78531,
},
["... It Will Come: Energy Fountain Visual"] = {
78532,
},
["... It Will Come: Ground Rumble Visual"] = {
78541,
},
["Extraction de l'huile"] = {
78547,
},
["... It Will Come: Ground Rift"] = {
78552,
},
["Projectiles sombres"] = {
78556,
},
["Fourrager"] = {
78557,
78558,
129508,
},
["Extract Oil Effect"] = {
78559,
},
["... It Will Come: Quest Accept Visual"] = {
78571,
},
["Make Transparent"] = {
78572,
93403,
},
["Cliffwalker Fire"] = {
78573,
},
["Jeter une torche"] = {
78574,
79778,
83860,
85600,
294481,
},
["Flèche crache-feu"] = {
78587,
},
["The Perfect Fuel: Mix Logic"] = {
78598,
},
["Modulation Blind Flame Trigger"] = {
78603,
},
["... It Will Come: Ick'thys Beam Controller"] = {
78604,
},
["... It Will Come: Ick'thys Beam Visual"] = {
78605,
},
["... It Will Come: Ground Rumble Earthquake"] = {
78607,
},
["Cosmetic - Billowing Smoke Cloud (5 sec)"] = {
78608,
},
["Cosmetic - Billowing Smoke Cloud (1 sec)"] = {
78609,
},
["Cosmetic - Burn (1 sec)"] = {
78610,
},
["Lasso à hippocampe"] = {
78612,
},
["Our Aquatic Neigh-bors: Seahorse Transform"] = {
78615,
},
["Our Aquatic Neigh-bors: Thresher Transform"] = {
78616,
},
["Enfants d'Aile de mort"] = {
78619,
78620,
80785,
80787,
},
["Barrage d'Ombreflamme"] = {
78621,
},
["Temporary Aura Phase Quest 01"] = {
78626,
},
["Huile de pierre-profonde"] = {
78627,
78639,
78640,
80486,
},
["Arrestation"] = {
78628,
},
["Furie des tempêtes"] = {
78630,
267003,
},
["Voie rapide"] = {
78631,
78632,
},
["M. Popularité"] = {
78634,
78635,
},
["Perp Walk Pulse"] = {
78641,
},
["Credit for Arresting Slaghammer"] = {
78642,
},
["Totem sinistre"] = {
78648,
},
["Garrosh étouffe"] = {
78666,
84749,
},
["Trajet Garrosh"] = {
78668,
},
["Archéologie"] = {
78670,
88961,
89718,
89719,
89720,
89721,
89722,
110393,
158762,
195127,
278910,
},
["Quest Complete Cliffwalker Finale"] = {
78671,
},
["Ironforge: Unlearned Loch Modan Taxi"] = {
78672,
},
["Hook Snap"] = {
78673,
},
["Éruption stellaire"] = {
78674,
98994,
98995,
99118,
123330,
162627,
164087,
197626,
213797,
292659,
1236640,
1236917,
1264677,
1271222,
},
["Rayon solaire"] = {
78675,
81261,
97547,
129888,
129889,
129891,
165282,
165283,
165286,
177454,
295521,
295532,
295533,
300660,
300678,
300682,
311930,
313030,
420231,
420235,
421399,
421934,
421935,
421936,
422955,
422957,
1244290,
1264225,
1264226,
1264227,
},
["Cliffwalker Post Phase Quest 07"] = {
78676,
},
["Grêle d'os"] = {
78679,
78682,
78684,
},
["Dun Morogh - Unlearned Flight to Gol'Bolar Quarry"] = {
78680,
},
["Blue Mini Jouster Effects"] = {
78681,
},
["Mini jouteur bleu"] = {
78683,
},
["Mini jouteur doré"] = {
78685,
},
["Gold Mini Jouster Effects"] = {
78686,
},
["Unplug L'ghorek: Water Beam to Ogres"] = {
78688,
},
["Unplug L'ghorek: Water Beam to Tentacle"] = {
78689,
},
["Update Cathedral Auras and Sanctuary"] = {
78690,
},
["Toxic Sludge Visual 1"] = {
78691,
},
["Intro 4 Lift Off Anim Kit"] = {
78692,
},
["The Undershell: Earthquake"] = {
78694,
},
["Rigor Mortis Flag"] = {
78695,
},
["Controller Recharge"] = {
78696,
},
["Rechargement"] = {
78697,
78698,
78699,
78700,
107280,
108039,
141391,
149313,
306474,
461796,
},
["Goblin Zeppelin Engines"] = {
78701,
},
["Forme de fantôme"] = {
78703,
78837,
},
["Cri menaçant"] = {
78710,
81753,
91034,
},
["L'ghorek: Ascendant Light Beam"] = {
78715,
},
["Communing with the Ancient: L'ghorek's Brain Activity"] = {
78716,
},
["See Quest Invis 8"] = {
78717,
83069,
83071,
85315,
97748,
98989,
102397,
105308,
108701,
108834,
114441,
},
["Generic Quest Invisibility 8"] = {
78718,
},
["Forcecast Spirit Trance"] = {
78720,
},
["Budd Knockback"] = {
78721,
},
["Drain d'énergie du conseil"] = {
78725,
},
["Déguisement du Sans-pitié"] = {
78729,
},
["Intro 5A Start Fight Proc"] = {
78730,
},
["Spawn Picker"] = {
78731,
},
["Activé"] = {
78740,
78741,
165430,
216047,
266232,
266233,
266234,
266235,
1294732,
},
["Faisceau de bulles"] = {
78742,
78743,
78744,
93500,
93501,
96996,
96997,
101683,
101684,
106717,
106718,
446222,
1261775,
},
["Controller Recharge Periodic Trigger"] = {
78745,
},
["Baisse de régime"] = {
78746,
},
["Main d'Azshara"] = {
78747,
78748,
},
["Intro 2 Stalker Transform"] = {
78750,
},
["Intro 3 Shrink Aura"] = {
78753,
},
["Tentacle Slam 01"] = {
78758,
},
["Runestones of Binding: Candidate Beam"] = {
78766,
},
["Runestones of Binding: Compelled Elemental Beam"] = {
78767,
},
["Runestones of Binding: Elemental Summoning In"] = {
78768,
},
["Ascend No More!: Ancient Conduit Bunny Explosion"] = {
78771,
},
["Runestones of Binding: Compelled Elemental Transform 1"] = {
78774,
},
["Cosmetic - Fire Force Shield (Blue)"] = {
78775,
},
["Potion mystérieuse"] = {
78778,
80487,
},
["Toxic Sludge Visual 2"] = {
78779,
},
["Ping Soldiers (Jump Off Ship)"] = {
78782,
},
["Toxic Sludge Visual 3"] = {
78783,
},
["Invocation du roi Varian Wrynn"] = {
78786,
78794,
},
["Summon Zep 1"] = {
78787,
},
["King Wrynn Response Trigger"] = {
78803,
78804,
78805,
},
["Zeppelin Formation Seat 7"] = {
78806,
},
["Fumant"] = {
78810,
101089,
101092,
101093,
148430,
148468,
186505,
186510,
251445,
254384,
},
["Grenade de Bois-bouton"] = {
78811,
79059,
},
["Summon Zep 2"] = {
78818,
},
["Summon Zep 3"] = {
78819,
},
["Summon Zep 4"] = {
78820,
},
["Torpille"] = {
78824,
78825,
94827,
95659,
287202,
},
["Invocation de Naga"] = {
78829,
},
["Vomi projeté"] = {
78830,
},
["Annulation de l'aura de Wrynn"] = {
78833,
},
["Flèche enflammée (tir réussi)"] = {
78834,
},
["Bouclier de pointes d'élémentium"] = {
78835,
78859,
94660,
},
["Flèche enflammée (tir manqué)"] = {
78836,
},
["Flèche explosive d'Enohar"] = {
78838,
},
["Sombre massacre"] = {
78839,
1245032,
1245033,
1245034,
1245035,
1245036,
1245037,
1245038,
1245039,
1245171,
1245203,
1246204,
1290002,
},
["Dark Slaughter Timer"] = {
78840,
},
["Large Air Fleet FX"] = {
78843,
},
["Small Air Fleet FX - Left"] = {
78844,
},
["Summon Drowned Gilnean Spirit (Male)"] = {
78847,
},
["Summon Drowned Gilnean Spirit (Female)"] = {
78848,
},
["Summon Drowned Gilnean Spirit (Master)"] = {
78849,
},
["Ascend No More!: Channel to Twilight Candidate Flavor"] = {
78850,
},
["Sable asphyxiant"] = {
78851,
},
["Appel d'un destrier de Hurlevent"] = {
78852,
},
["Drowned Gilnean Spirit Flight"] = {
78853,
},
["Force Stormwind Charger"] = {
78854,
},
["Porteur de drapeau de Hurlevent"] = {
78855,
240406,
},
["Échelle de corde"] = {
78856,
137626,
150850,
182883,
182889,
182890,
182891,
182892,
183711,
265903,
269225,
273849,
277196,
278048,
281151,
284680,
286327,
287427,
288444,
289784,
317555,
},
["Rope Ladder Forcecast"] = {
78857,
137627,
},
["Irradiated Technician State"] = {
78858,
},
["Small Air Fleet FX - Right"] = {
78860,
},
["Twilight Pulse Periodic"] = {
78861,
92957,
},
["Impulsion crépusculaire"] = {
78862,
92958,
},
["Abyssal Breach Event Phase 10 - Alliance"] = {
78863,
},
["Garrosh Airship FX"] = {
78865,
},
["Transmutation : éléments vivants"] = {
78866,
},
["Dévastation"] = {
78868,
78875,
78891,
126631,
170964,
194831,
194835,
201093,
226414,
249425,
249429,
249430,
249453,
249455,
356926,
356927,
357941,
357949,
357952,
365740,
367960,
405850,
406357,
424345,
424347,
428522,
433885,
434635,
434636,
454735,
1226304,
1242195,
1242196,
1242198,
1242199,
1242206,
1242236,
1256004,
1259064,
1304948,
},
["Goggles on Forehead State"] = {
78874,
},
["Enchaînement bondissant"] = {
78894,
83622,
90905,
96437,
132247,
156160,
156171,
156197,
156257,
208192,
},
["Imprégné de givre"] = {
78895,
82666,
},
["Imprégné de feu"] = {
78896,
},
["Trop de bruit !"] = {
78897,
},
["Devastation Trigger"] = {
78898,
},
["Trousse de premiers soins de Gus"] = {
78899,
},
["Cosmetic - Worshipping Anim Kit"] = {
78900,
},
["Soins du garçon de salle gobelin"] = {
78901,
},
["Scorched Earth Effect"] = {
78902,
},
["Spinning Out of Control State"] = {
78905,
},
["Garçon de salle gobelin"] = {
78906,
},
["Break Spell Focus"] = {
78909,
},
["Air Fleet Veers Off"] = {
78911,
},
["Toucher délicat de l'infirmier gobelin"] = {
78920,
},
["Invocation d'un infirmier gobelin"] = {
78922,
},
["Suckerpunch"] = {
78925,
},
["Soins de l'infirmier gobelin"] = {
78929,
},
["Horatio's Sunglasses"] = {
78935,
},
["Vomi infectieux"] = {
78937,
},
["Rempart d'élémentium"] = {
78939,
},
["Ascend No More!: Twilight Candidate Transform into Ascendant"] = {
78942,
},
["Teleport (Alliance Sub)"] = {
78947,
},
["Teleport (Horde Sub)"] = {
78948,
},
["Twilight Extermination: Attuned Runestone of Binding - Summon Possessed Torrent"] = {
78952,
},
["Cosmetic - Twilight Breath"] = {
78954,
},
["Torrent"] = {
78955,
124935,
195525,
197805,
198495,
200072,
201991,
201992,
220390,
220391,
220394,
228514,
267096,
267101,
267105,
267110,
267111,
267112,
275848,
275849,
275970,
275976,
275978,
368452,
368453,
375249,
458290,
458292,
1264307,
},
["Retournez dans L'ghorek !"] = {
78956,
},
["Resonating Clash Air Clear"] = {
78958,
},
["Cosmetic - Combat Attack 1H (Thrust)"] = {
78959,
},
["Wound Impact"] = {
78960,
},
["Wound Impact Critical"] = {
78961,
},
["Goblin Nurse Healing Spell"] = {
78962,
},
["Goblin Nurse Healing Aura"] = {
78963,
},
["Toucher délicat"] = {
78965,
},
["Roaring Flame Reverse Cast"] = {
78967,
},
["Eaux funestes"] = {
78968,
79019,
1241853,
},
["Feeling Crabby?: Create Canal Crab Cover"] = {
78974,
},
["Feeling Crabby?: Create Canal Crab"] = {
78975,
},
["Twilight Extermination: Twilight Devotee to Ascendant Missile"] = {
78977,
},
["Bourse en peau contaminée"] = {
78978,
},
["Jambe de traquenuit écrasée"] = {
78979,
},
["Pâte de cerveau de hurleur"] = {
78980,
},
["Mixture démoniaque"] = {
78981,
78983,
},
["Réceptacle démoniaque"] = {
78982,
78984,
},
["Interrompre la transe de Marl"] = {
78985,
},
["Bouclier de Marl"] = {
78986,
},
["Concentration"] = {
78993,
98229,
98256,
106641,
106642,
106643,
106644,
110071,
110072,
110076,
110077,
384374,
384379,
1249563,
1259485,
1259486,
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
["Cosmetic - Neptulon Summon"] = {
78997,
},
["Éclat sismique"] = {
79002,
79009,
79015,
79021,
86856,
86858,
86860,
86862,
86863,
},
["Abyssal Breach Event Phase 20 - Alliance"] = {
79003,
},
["Point vulnérable"] = {
79010,
79011,
},
["Rétablissement accéléré"] = {
79012,
},
["Seismic Shard Targeting"] = {
79013,
80511,
},
["Seismic Shard Charge"] = {
79014,
},
["Dessécher"] = {
79020,
},
["Mesure de sécurité pour l'incinération"] = {
79023,
79035,
},
["Rebond sur trampoline"] = {
79024,
79040,
79043,
79044,
79046,
},
["Phase - Quest Zone-Specific 21"] = {
79041,
},
["Pierre runique de lien en phase"] = {
79045,
},
["Wavespeaker Post Vision 1 Trigger"] = {
79048,
},
["The Amulet of Grol: Summon Grol"] = {
79049,
},
["Bouclier d'énergie"] = {
79050,
82858,
},
["Player Summon Naga Aura"] = {
79051,
81375,
},
["Player Summon Naga"] = {
79053,
},
["Sense Demons Visual"] = {
79083,
},
["Énergie déliée"] = {
79084,
285420,
},
["Éclats de terre"] = {
79088,
81563,
84931,
84934,
84935,
84945,
159079,
159080,
},
["Courroux de Neptulon"] = {
79091,
},
["Lames sans repos"] = {
79096,
},
["Eaux mouvementées"] = {
79111,
},
["Ténèbres ancestrales"] = {
79113,
79115,
},
["Badine de vagabond"] = {
79116,
145536,
},
["Totem de miniaturisation de Valoren"] = {
79127,
},
["Miniaturisation"] = {
79129,
},
["Blessures venimeuses"] = {
79134,
},
["Free Wil'hai: Shrinkage Beam"] = {
79139,
},
["Vendetta"] = {
79140,
256495,
},
["Cosmetic - Abyssal Summoning (Caster)"] = {
79142,
},
["Chariot de vagabond"] = {
79143,
},
["Cosmetic - Abyssal Summoning (Target)"] = {
79144,
},
["Cosmetic - Abyssal Summoning (Summon)"] = {
79145,
},
["Abysse éternelle"] = {
79149,
},
["Corps corrompu"] = {
79155,
},
["Royal Guard - Attention Stance"] = {
79157,
},
["Cosmetic - Carry Rifle at attention"] = {
79158,
},
["Remove Frost Nova"] = {
79159,
},
["Bottes boum"] = {
79160,
79161,
79162,
79167,
},
["Boom Boots Bunny Aura"] = {
79163,
},
["Ping Taylor"] = {
79164,
},
["Boom Boots Bunny Scale"] = {
79166,
},
["Aggro Hobo"] = {
79168,
},
["Summon Ragamuffin Looter"] = {
79169,
79170,
79171,
79172,
79173,
},
["Projection de sable"] = {
79174,
152258,
196127,
196129,
386993,
392285,
395174,
},
["Coupe et hache"] = {
79175,
79176,
133056,
133057,
},
["Hobo Information"] = {
79177,
79178,
79179,
79181,
79182,
79183,
79184,
},
["Death Cue Start"] = {
79180,
},
["Cue Thisalee String ID Change"] = {
79185,
},
["Release Cue Start"] = {
79186,
},
["Tirs d'ombre multiples"] = {
79187,
},
["Quest Complete: The Spirits of Golakka Hot Springs"] = {
79188,
},
["Shroud of Shadows"] = {
79192,
},
["Invocation d'un suivant"] = {
79193,
79196,
79199,
79200,
79201,
},
["Appel de la Confrérie"] = {
79202,
},
["Enfumé"] = {
79203,
},
["Sauter sur la plateforme"] = {
79205,
431952,
454402,
},
["Grâce du marcheur des esprits"] = {
79206,
412180,
441615,
441617,
441619,
441620,
},
["Radiation Bomb State"] = {
79212,
},
["Consommer l’essence"] = {
79213,
79224,
160711,
196877,
196882,
267459,
267809,
283516,
284889,
284891,
285427,
294665,
308409,
308418,
308428,
472761,
472762,
472763,
474557,
1280317,
1280318,
1280319,
},
["Explosion aquatique"] = {
79222,
},
["Éclaboussure commotionnante"] = {
79223,
},
["Bénédiction de Sira'kess"] = {
79226,
},
["Op: Gnomeregan Recap Credit"] = {
79227,
},
["Neptulon's Roar"] = {
79228,
},
["Detect Quest Invis 1"] = {
79229,
},
["Submarine Ship Phase Group"] = {
79230,
},
["Phase Shift 16: The Verne"] = {
79231,
},
["Hymne de Sira'kess"] = {
79232,
},
["Large Flame"] = {
79235,
},
["Petite flamme"] = {
79236,
},
["Boarding Sub Kill Credit"] = {
79237,
83107,
},
["Sub Cavern Kill Credit"] = {
79238,
83106,
},
["Move Alliance Occupants to Land"] = {
79239,
},
["Forcecast Move Alliance Occupants to Land"] = {
79240,
},
["Move Horde Occupants to Land"] = {
79241,
},
["Forcecast Move Horde Occupants to Land"] = {
79242,
},
["Barrage antiaérien"] = {
79247,
87985,
94069,
195744,
},
["Player Search"] = {
79248,
},
["Sandbag Visual [DND]"] = {
79252,
},
["Stolen Explosives State"] = {
79253,
},
["Invocation de la maison de Lou"] = {
79262,
},
["Invocation de Glubtok"] = {
79263,
79762,
},
["Invocation d'une silhouette ténébreuse"] = {
79265,
79551,
79552,
},
["Flak Barrage Impact"] = {
79266,
},
["Summon Frozen Naga Vehicle"] = {
79267,
},
["Ping Naga"] = {
79271,
},
["Naga Ice Shatter"] = {
79272,
81037,
},
["Despawn Jangolode Actors"] = {
79273,
},
["Force Despawn Jangolode Actors"] = {
79274,
},
["Quest Credit: Jangolode Event"] = {
79275,
},
["Crawfish Creole: Create Muddy Crawfish Cover"] = {
79276,
},
["Crawfish Creole: Create Muddy Crawfish"] = {
79277,
},
["General Trigger 1: Figure"] = {
79278,
79279,
},
["General Trigger 2: Figure"] = {
79281,
79283,
},
["General Trigger 3: Figure"] = {
79284,
79285,
},
["General Trigger 4: Figure"] = {
79287,
79288,
},
["General Trigger 1: Glubtok"] = {
79290,
79291,
},
["General Trigger 2: Glubtok"] = {
79292,
79293,
},
["General Trigger 3: Glubtok"] = {
79294,
79295,
},
["General Trigger 4: Glubtok"] = {
79297,
79298,
},
["General Trigger 5: Glubtok"] = {
79299,
79300,
},
["Assujettissement"] = {
79318,
94211,
95900,
},
["Dragonslap"] = {
79320,
79321,
},
["Libérez votre esprit"] = {
79323,
98932,
145111,
145112,
},
["Piqué !"] = {
79324,
},
["Naga Freeze Visual"] = {
79325,
},
["Coups surpuissants"] = {
79329,
},
["Zeppelin de Garrosh en feu"] = {
79331,
},
["Lancer de conque"] = {
79337,
},
["Braises explosives"] = {
79339,
79347,
},
["Invocation d'un puits de gravité"] = {
79340,
},
["Detect Quest Invis 2"] = {
79341,
},
["Apply Quest Invis Zone 2"] = {
79343,
80671,
80697,
80699,
83738,
89276,
90827,
92286,
},
["Cosmetic - Mage Shattershield"] = {
79344,
},
["Strip See Quest Invis 01/Apply Quest Invis 02"] = {
79346,
},
["Naga Freeze Visual 01"] = {
79348,
},
["Naga Freeze Visual 02"] = {
79349,
},
["Naga Freeze Visual 03"] = {
79350,
},
["Poigne de force"] = {
79351,
79354,
79357,
79358,
79359,
180727,
180729,
},
["Ombre de lâcheté"] = {
79353,
79355,
80963,
},
["Gelée glissante"] = {
79356,
169595,
169597,
450130,
},
["Summon Camera Bunny"] = {
79360,
82257,
83027,
84294,
84672,
85330,
86268,
86792,
87684,
91539,
93464,
93941,
93982,
94052,
94134,
94189,
94238,
94270,
94536,
94572,
97261,
},
["Phénix du Crépuscule"] = {
79361,
},
["Gelée glissesquame"] = {
79362,
},
["AOE Summon Player Camera"] = {
79363,
},
["Reverse Cast Ride Camera Bunny"] = {
79364,
},
["Ride Camera"] = {
79365,
},
["Water Portal State"] = {
79366,
},
["Porte un boulet de canon"] = {
79367,
134062,
},
["Vashj'ir Event Teleport"] = {
79369,
},
["Flat Spin State"] = {
79371,
},
["Shoe Head"] = {
79372,
},
["Goblin Zeppelin Engines - Flatspin Enabled"] = {
79373,
},
["Net Summon Effect"] = {
79375,
},
["Net Instakill"] = {
79378,
},
["Coup de boulet de canon"] = {
79379,
},
["Rockpool Rope Beam L"] = {
79380,
},
["Rethiel's Bloom"] = {
79382,
},
["Téléportation vers la cible"] = {
79383,
102818,
222356,
222956,
226068,
231020,
233097,
256734,
},
["Heurt marin"] = {
79384,
},
["Éruption toxique"] = {
79391,
175719,
175720,
175722,
175731,
175742,
395987,
395988,
1224114,
1296567,
},
["Brushfire Flashpoint Control"] = {
79392,
},
["Croissance de feu de broussailles"] = {
79393,
},
["Morsure de mérou"] = {
79395,
},
["Brushfire Burn Aura"] = {
79396,
},
["Nuage de vase"] = {
79398,
},
["Venin d'écaille-de-mer"] = {
79400,
},
["Brushfire Check Valid Location"] = {
79401,
},
["Tambours Vengebroches"] = {
79402,
},
["Invocation de feu de broussailles"] = {
79405,
},
["Prison de perle"] = {
79409,
},
["Prisonnier de la perle"] = {
79410,
},
["Eaux nauséabondes"] = {
79411,
},
["Summon Multi-bot"] = {
79412,
},
["Qui-brille secret"] = {
79413,
},
["Toucher fragile"] = {
79414,
},
["Multi-bot Aura"] = {
79415,
},
["Multi-bot Aura Periodic"] = {
79416,
},
["Morsure toxique"] = {
79417,
172377,
172378,
260307,
1216320,
},
["Parachute Fling"] = {
79418,
94154,
},
["Force Cast Summon Multi-Bot"] = {
79419,
},
["Despawn Toxic Pool"] = {
79421,
},
["Toxic Pool Credit to Master"] = {
79422,
},
["Moisson de coups"] = {
79423,
79425,
},
["Nettoyer bassin toxique"] = {
79424,
},
["Ruée frénétique"] = {
79426,
388698,
388708,
388714,
},
["Du fond des abysses"] = {
79427,
230227,
},
["Parachute Holder"] = {
79428,
},
["Totem de résistance élémentaire"] = {
79429,
},
["Totem Langue de feu"] = {
79431,
},
["Lancement de la fusée"] = {
79434,
},
["Despawn GS-9x Multibot"] = {
79435,
},
["Réveiller le golem des moissons"] = {
79436,
},
["Gueule d'acier"] = {
79442,
87471,
124835,
},
["Pas du sable"] = {
79443,
1243007,
},
["Plaquage"] = {
79448,
79449,
80180,
80184,
97198,
97199,
97252,
118650,
118651,
127342,
140199,
140202,
153395,
153686,
154175,
154785,
155747,
155962,
155984,
156892,
159646,
176738,
303687,
303689,
},
["Offrir du ragoût de la marche de l'Ouest"] = {
79450,
},
["Ventre plein"] = {
79451,
215365,
377087,
437114,
},
["Shadow Channeling w/Bubble"] = {
79452,
},
["Hanap nain"] = {
79453,
},
["Emote - Magmaw Lava Splash"] = {
79461,
},
["Élixir fantôme"] = {
79468,
80477,
},
["Flacon de peau-d’acier"] = {
79469,
92729,
},
["Flacon de l’esprit draconique"] = {
79470,
92730,
},
["Flacon des vents"] = {
79471,
80721,
92725,
},
["Flacon de force titanesque"] = {
79472,
80723,
92731,
},
["Explosive Bonding Compound: Rock Flayer Visual"] = {
79473,
},
["Élixir du Naga"] = {
79474,
80480,
},
["Armure terrestre"] = {
79475,
358231,
},
["Puissance volcanique"] = {
79476,
},
["Élixir du cobra"] = {
79477,
80484,
},
["Forceitem Blade of the Naz'jar Battlemaiden"] = {
79478,
},
["Frappe du découpeur"] = {
79479,
},
["Élixir de la terre profonde"] = {
79480,
80488,
},
["Précision impossible"] = {
79481,
},
["Camera Vehicle Ping Clone"] = {
79485,
},
["Ailes d'Akil'darah"] = {
79486,
79496,
83482,
},
["Bouclier frisbee"] = {
79487,
},
["Apply Quest Invis Zone 0"] = {
79488,
},
["Detect Quest Invis 0"] = {
79489,
},
["Morsure pathogène"] = {
79490,
369818,
440996,
1270791,
},
["Clone Bunny Transform"] = {
79491,
},
["Brushfire Summon Flashpoint"] = {
79492,
},
["Teleport to Clone Bunny"] = {
79493,
},
["Force Rescue Flare"] = {
79494,
},
["Reverse Cast Teleport to Bunny"] = {
79495,
},
["Apply Quest Invis Zone 3"] = {
79497,
80815,
83988,
89956,
90828,
92288,
},
["Detect Quest Invis 3"] = {
79498,
},
["Acquisition d'une cible"] = {
79499,
79501,
88492,
229241,
},
["Contrôle d'Akil'darah"] = {
79500,
},
["Summon Clone Bunny"] = {
79502,
},
["Emote Parler"] = {
79506,
375002,
},
["Puissance des kvaldirs"] = {
79507,
},
["Neptulon Beam 00"] = {
79511,
},
["Gong résonnant"] = {
79512,
},
["Torche à tiki"] = {
79513,
96810,
96822,
},
["Phase Shift 19: Abyssal Breach"] = {
79514,
},
["Patte cassée"] = {
79517,
122786,
123500,
163685,
},
["Effroi accablant"] = {
79518,
83229,
308100,
308101,
308192,
},
["Naz'jar's Beam 00"] = {
79519,
},
["Kearnen Scope"] = {
79520,
},
["Shadow Crash Neptulon Attack"] = {
79521,
},
["Sniper Fire Proc"] = {
79522,
},
["Fusillade de sniper"] = {
79523,
},
["Corrupted Body (Self)"] = {
79527,
79898,
},
["Potion de dissimulation"] = {
79528,
},
["Apply Quest Invis Zone Magic"] = {
79531,
},
["Dispersion Visual"] = {
79532,
},
["Dispersion Bomb Visual"] = {
79533,
},
["Quest Credit: 26290"] = {
79534,
},
["Neptulon v Naz'jar Spell Effect"] = {
79535,
},
["Corde étrangleuse"] = {
79537,
},
["Reverse Cast Ride Naga"] = {
79538,
},
["Surcharge psionique"] = {
79544,
},
["Inspection"] = {
79545,
154390,
220521,
243391,
248712,
254961,
254964,
254965,
254969,
261760,
272150,
305145,
324122,
324123,
324515,
324604,
324762,
326915,
326923,
330057,
330059,
330099,
330472,
330774,
331913,
333717,
339962,
339985,
342106,
342107,
342113,
342116,
344039,
344050,
350689,
352672,
356277,
357689,
358563,
358599,
360275,
364503,
364546,
367384,
370560,
371888,
372291,
372319,
372637,
373505,
373506,
373507,
373508,
374011,
374894,
382035,
383989,
384743,
384798,
389418,
403462,
403469,
406433,
407514,
410145,
410344,
411050,
412937,
414269,
414276,
425209,
434291,
435847,
443244,
456829,
456848,
456852,
465561,
469021,
471327,
472790,
1213851,
1226498,
1226691,
1229291,
1229748,
1235090,
1235093,
1235095,
1240410,
1245378,
1245439,
1245467,
1246358,
1264570,
1264617,
1271526,
1271808,
1280536,
1286593,
1286594,
1286595,
1286597,
1286598,
1286600,
1286960,
1288807,
1293906,
1294529,
1303236,
},
["Attaque à l'ancre !"] = {
79546,
},
["Corde de l'ancre"] = {
79547,
},
["Invocation d'ancre"] = {
79548,
},
["Apply Quest Invis Dungeon Set 2.0"] = {
79549,
},
["Detect Quest Invis Dungeon Set 2.0"] = {
79550,
},
["Bannière de la Confrérie"] = {
79553,
},
["Coup de poisson"] = {
79554,
115040,
131702,
},
["Shadowy Figure Despawn"] = {
79555,
},
["Lancer de poisson"] = {
79556,
216486,
225322,
368413,
},
["Cancel Shadow Figure Summon Aura"] = {
79557,
},
["Bioluminescence"] = {
79558,
128094,
276896,
276913,
277449,
292133,
292200,
292426,
295260,
301968,
},
["Lumière de luxécaille"] = {
79559,
},
["Morsure broyeuse"] = {
79560,
80362,
80604,
123918,
131226,
147430,
153697,
206795,
343722,
393411,
},
["Folie sanguinaire"] = {
79561,
378063,
1247193,
},
["Boule de feu du Crépuscule"] = {
79564,
100015,
105555,
105556,
294222,
},
["Discipline"] = {
79568,
148462,
199704,
222874,
226635,
419835,
419839,
419852,
420561,
},
["Demolisher Found Lacking"] = {
79569,
},
["Signal to Captured Demolitionist"] = {
79570,
},
["Lance"] = {
79572,
191903,
192021,
271882,
359233,
359257,
361324,
365281,
368951,
369351,
374859,
398860,
398887,
},
["Grognement furieux"] = {
79581,
},
["Barrière"] = {
79582,
170146,
170150,
170663,
170665,
231705,
254866,
257318,
286103,
286104,
286163,
300531,
300532,
313319,
372821,
373018,
376458,
417319,
424108,
1226439,
1229008,
1229016,
1249573,
1319315,
1319322,
},
["Appel du serpent"] = {
79585,
110688,
1300746,
1300747,
1300748,
1300749,
1300751,
1304012,
1304269,
1304270,
1304271,
1308371,
1308465,
1308466,
1311056,
1315270,
1315353,
1315541,
1315805,
},
["Vision du passé"] = {
79586,
79620,
268209,
268369,
268370,
268371,
},
["Vision of the Past (Ride Aura)"] = {
79587,
},
["Create Skittering Spiderling Cover"] = {
79588,
},
["Teleport to Deadmines Entrance"] = {
79590,
},
["Create Skittering Spiderling"] = {
79591,
},
["Invocation du familier"] = {
79593,
79594,
79595,
79596,
79597,
79598,
79599,
79600,
79601,
79602,
79603,
107924,
117782,
126578,
143601,
153724,
156647,
159584,
178622,
189444,
196616,
216120,
259084,
259085,
259086,
259087,
272652,
274905,
274907,
275255,
294659,
294662,
298535,
298536,
312338,
312339,
314013,
339559,
450464,
464086,
1227416,
1230110,
},
["Submarine Summon - Alliance"] = {
79605,
},
["Éclaboussure de venin"] = {
79607,
126227,
1289620,
1289622,
1289623,
1300576,
1303316,
1303318,
1303319,
},
["Submarine Intro"] = {
79612,
},
["Explosion de fumées"] = {
79617,
98839,
98972,
151501,
152208,
169129,
169131,
169132,
},
["Générateur de puissance"] = {
79624,
79626,
79628,
79629,
233855,
470071,
470072,
470073,
470074,
470075,
},
["Venin sang-la-mort"] = {
79625,
80479,
},
["Ruée du drakônide"] = {
79630,
},
["Vitesse puissante"] = {
79632,
},
["Agilité des Tol'vir"] = {
79633,
},
["Force du golem"] = {
79634,
},
["Élixir du maître"] = {
79635,
80497,
},
["Pas de chute de plumes"] = {
79636,
},
["Force amplifiée"] = {
79638,
},
["Agilité amplifiée"] = {
79639,
},
["Intelligence amplifiée"] = {
79640,
},
["Submarine Summon - Horde"] = {
79641,
},
["Teleport Alliance Camera Vehicle"] = {
79642,
82258,
},
["Mount Camera Bunny"] = {
79644,
},
["Summon Submarine Camera Bunny"] = {
79647,
},
["A Lashtail Hatchling: Summon Questgiver Hatchling"] = {
79648,
},
["Teleport to Sub"] = {
79649,
},
["A Lashtail Hatchling: Hatchling Guardian Aura"] = {
79651,
},
["Force Player Summon Camera"] = {
79652,
},
["Création de la carte"] = {
79653,
},
["A Lashtail Hatchling: Periodic Aura"] = {
79656,
},
["Speak to Fallen Spirit"] = {
79657,
79658,
79699,
79700,
},
["A Lashtail Hatchling: Approach Murloc Meat"] = {
79659,
},
["A Lashtail Hatchling: Charge Murloc"] = {
79660,
},
["A Lashtail Hatchling: Eat Murloc Kill Credit"] = {
79661,
},
["A Lashtail Hatchling: Eat Murloc Visual Aura"] = {
79662,
},
["Invocation de Gryan Roidemantel"] = {
79663,
},
["Summon Horatio Laine"] = {
79664,
},
["Invocation d'Espérance Saldean"] = {
79665,
},
["Summon Stormwind Investigator 01"] = {
79666,
},
["Summon Stormwind Investigator 02"] = {
79667,
},
["Invocation du capitaine Danuvin"] = {
79668,
},
["Invocation de l'Éclaireur Galiaan"] = {
79669,
},
["Invocation de Grondéventre"] = {
79670,
},
["Despawn ROB Actors"] = {
79672,
},
["Submarine Bubbles"] = {
79676,
},
["Update Phase Shift (Player)"] = {
79677,
255157,
},
["A Lashtail Hatchling: Troll Skull in Mouth Visual"] = {
79678,
},
["Summon All Actors"] = {
79679,
},
["Run Action Set"] = {
79680,
},
["A Lashtail Hatchling: Skull Bunny Calls Players"] = {
79681,
},
["Contrôle du familier"] = {
79682,
93321,
93322,
},
["A Lashtail Hatchling: Approach Skull Pile"] = {
79685,
},
["A Lashtail Hatchling: Troll Skull in Mouth Visual (Spawn)"] = {
79686,
},
["Grappin en élémentium"] = {
79688,
},
["Tunnel Passive"] = {
79690,
82786,
84862,
},
["Trigger Powder Keg Explosions"] = {
79695,
},
["A Lashtail Hatchling: Approach Buried Fetish (H)"] = {
79696,
},
["See Frostmane Hold Invis"] = {
79701,
},
["A Lashtail Hatchling: Fetish in Mouth Visual (H)"] = {
79702,
},
["Spawn Smoke (Defias Blackguard)"] = {
79705,
},
["A Lashtail Hatchling: Dig Visual"] = {
79706,
},
["Invocation d'une canaille défias"] = {
79708,
79712,
},
["Vanessa Transform"] = {
79709,
},
["Annihilateur arcanique"] = {
79710,
},
["Pre-Submarine Intro"] = {
79713,
},
["A Lashtail Hatchling: Create Fetish (H)"] = {
79714,
},
["Proclamation du Cercle terrestre"] = {
79715,
},
["Signalement de la position"] = {
79719,
208197,
},
["Bond depuis la cage"] = {
79720,
},
["Tie Up Good Guys"] = {
79723,
79795,
},
["Tied Up"] = {
79724,
},
["Prison de l'ombre de haute sécurité"] = {
79725,
},
["A Lashtail Hatchling: Approach Gan'zulah's Face"] = {
79734,
},
["Puissance convertie"] = {
79735,
},
["Earthguard Relieved Credit"] = {
79736,
},
["Generic Eject All Passengers - Always Allow"] = {
79737,
},
["Ripsnarl Transform Human"] = {
79745,
},
["Détruire un mécano-tank"] = {
79751,
},
["Goblin Hanging From Something"] = {
79752,
},
["Vanessa VanCleef TriggerSelf"] = {
79755,
},
["Gobelin portant une caisse en métal"] = {
79756,
},
["Giant Tripped Trigger"] = {
79757,
},
["Quest Credit: Defias Finale Event"] = {
79758,
},
["Summon Helix"] = {
79763,
},
["Tripped Giant"] = {
79764,
},
["Bloodlord Mandokir: Mandokir's Pose"] = {
79769,
},
["Bloodlord Mandokir: Nimboya's Pose"] = {
79770,
},
["Summon Earthguard Sentinel"] = {
79775,
},
["Canon lourd"] = {
79776,
79777,
458048,
458050,
458854,
},
["Torch Toss Trigger"] = {
79779,
},
["Cosmetic - Cauldron Explosion"] = {
79780,
},
["Factionnaire aveugle"] = {
79781,
},
["Orbe de corruption"] = {
79782,
227903,
227906,
227920,
227921,
227926,
227930,
227938,
227939,
228382,
228592,
228593,
229119,
231180,
232497,
234637,
265677,
265783,
267234,
267239,
267334,
},
["Bloodlord Mandokir: Summon Mandokir Running (H)"] = {
79783,
},
["A Lashtail Hatchling: Summon Hatchling (Mandokir)"] = {
79784,
},
["General Trigger: 1 Gryan"] = {
79785,
},
["General Trigger: 1 Hope"] = {
79786,
},
["General Trigger: 1 Ripsnarl"] = {
79787,
},
["General Trigger: 1 Horatio"] = {
79788,
},
["General Trigger: 10 Blackguards"] = {
79789,
},
["General Trigger: 2 Gryan"] = {
79790,
},
["General Trigger: 10 Helix"] = {
79791,
},
["General Trigger: 10 Ripsnarl"] = {
79792,
},
["General Trigger: 10 Glubtok"] = {
79793,
},
["General Trigger: 10 Hope"] = {
79794,
},
["Mor'norokk étouffe"] = {
79796,
},
["Elementium Grapple Line Beam"] = {
79798,
},
["Monorokk's Leap"] = {
79799,
},
["Tripped Giant Stun Swirl"] = {
79800,
},
["Ongolongo - Chain Visual"] = {
79806,
79807,
},
["Départ de feu de broussailles"] = {
79813,
},
["Vision télépathique de Zul'Gurub"] = {
79821,
},
["Invocation d'un champignon instable"] = {
79825,
},
["[DND] War Harness Visual 03"] = {
79827,
},
["Charge farouche (félin)"] = {
79830,
},
["[DND] War Harness Visual 02"] = {
79832,
},
["See Raptor: Summon Raptor"] = {
79834,
},
["Carapace trempée de poison"] = {
79835,
},
["Chaînes de bâtard"] = {
79836,
85866,
},
["Brillant à chaussures"] = {
79837,
192930,
},
["See Raptor: Summon Mandokir"] = {
79838,
},
["See Raptor: Forcecast Summon Mandokir"] = {
79839,
},
["Durcissement"] = {
79840,
270444,
378420,
381721,
1218053,
1227478,
1248317,
1270890,
1299650,
},
["Goblin Holding a Rivet Gun"] = {
79841,
},
["Imposing Confrontation Credit"] = {
79843,
},
["Goblin Using a Rivet Gun"] = {
79844,
},
["See Raptor: Teleport In"] = {
79845,
},
["See Raptor: Forcecast Teleport Out"] = {
79861,
},
["Phase 20 to Normal"] = {
79867,
},
["Jaillissement arcanique"] = {
79868,
371670,
371671,
384269,
384271,
384272,
401092,
412488,
1249138,
},
["Ongo’longo tape !"] = {
79875,
},
["Conducteur de foudre"] = {
79888,
79889,
},
["Cor de l'hiver"] = {
79891,
},
["Bouclier instable"] = {
79900,
79910,
},
["Horion statique"] = {
79908,
79911,
79912,
84546,
84547,
84553,
84554,
84555,
84556,
87873,
93267,
107099,
135680,
135695,
135703,
136813,
151681,
151683,
151684,
161204,
161205,
204655,
204656,
204657,
255830,
255831,
263257,
284118,
300492,
366538,
},
["Porte un samophlange"] = {
79919,
},
["Shared Health"] = {
79920,
114711,
115667,
115729,
117189,
117190,
144224,
144225,
161041,
161042,
},
["Fouiller un Vilebranche"] = {
79929,
},
["Defeat Crushcog Credit"] = {
79931,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 06"] = {
79935,
},
["Slam Smoot"] = {
79936,
},
["Invocation du samophlange"] = {
79948,
},
["Be Raptor: Summon Raptor 1"] = {
79952,
},
["Be Raptor: Forcecast Teleport In (Master)"] = {
79953,
},
["Lien spirituel"] = {
79957,
108415,
108446,
108447,
150297,
154793,
154809,
186144,
190614,
203409,
203436,
244051,
249929,
281541,
281542,
307786,
},
["Sceau de piété"] = {
79962,
81454,
130433,
130434,
283682,
343110,
343111,
},
["Aura de concentration"] = {
79963,
81455,
317920,
344220,
},
["Sceau de vérité"] = {
79972,
165745,
},
["Contrôle mental de Zul'Gurub"] = {
79975,
},
["Summon Earthguard Elemental"] = {
79983,
},
["Sentinel Hill Skybox"] = {
80005,
},
["Summon Earthguard Elementalist (Reporting)"] = {
80008,
},
["Trempé de poison"] = {
80011,
},
["Tir de la chimère - Serpent"] = {
80013,
},
["Eliminer le poison"] = {
80014,
},
["Engueulade"] = {
80017,
},
["Ronger le filet"] = {
80022,
},
["Tranchant hémorragique"] = {
80028,
1229338,
},
["Entaille incendiaire"] = {
80031,
},
["Rage de la vengeance"] = {
80035,
327155,
},
["Éruption de magma"] = {
80038,
80039,
80052,
99572,
99573,
99580,
99581,
99582,
148139,
148147,
150764,
150776,
150777,
150783,
150784,
162296,
162297,
162340,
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
375890,
378141,
378828,
383061,
389357,
389366,
389368,
389390,
389725,
392019,
395349,
403101,
403110,
403112,
406593,
406594,
426778,
426782,
428971,
428988,
428991,
432277,
445048,
1258475,
},
["Terre bouillonnante"] = {
80040,
192297,
264867,
276684,
318836,
322788,
1220973,
1221160,
1247035,
},
["Mettre le feu à un Tiki"] = {
80046,
},
["Déposer un crâne"] = {
80049,
},
["Protocole de poison"] = {
80053,
80085,
},
["Jaillissement du Crépuscule"] = {
80058,
106415,
},
["Deepholm - Mornorokk Event - Chain"] = {
80069,
},
["Red Streaks Firework (No Cast)"] = {
80072,
},
["Bone Cyclone Impact"] = {
80073,
},
["Filet Tisse-fer"] = {
80074,
},
["Vol de nourriture pour raptor"] = {
80080,
},
["Be Raptor: Create Burning Twig"] = {
80083,
},
["Bombe de poison"] = {
80086,
80089,
80092,
124777,
124778,
124787,
192660,
255544,
255545,
255546,
266129,
266142,
266144,
340564,
340565,
340566,
419666,
1257178,
1257271,
1257272,
1257273,
},
["Throw Dice 01"] = {
80087,
},
["Téléportation vers les cavernes de Rochenoire"] = {
80088,
80090,
},
["Throw Dice 02"] = {
80091,
},
["Flaque de poison"] = {
80095,
80097,
96796,
107114,
295360,
1222484,
},
["Canon-Mekkanivelle"] = {
80098,
},
["[DND] Yell"] = {
80099,
80100,
80104,
80105,
80106,
},
["Cible"] = {
80101,
80147,
80197,
285800,
285801,
286098,
286099,
1292917,
1292918,
},
["[DND] Ping Mekkatorque"] = {
80107,
},
["Brindille ardente"] = {
80108,
},
["Excès"] = {
80109,
91951,
},
["Projectiles-Mekkanivelle"] = {
80110,
},
["Be Raptor: Create Gurubashi Skull"] = {
80111,
},
["Rockling Chain, Left Hand"] = {
80112,
},
["Rockling Chain, Right Hand"] = {
80113,
},
["Crâne gurubashi"] = {
80114,
},
["Mekkatorque-Beam"] = {
80115,
80165,
80172,
},
["Rockling Chain, Main"] = {
80116,
},
["Be Raptor: Teleport In 1"] = {
80119,
},
["Be Raptor: Teleport In 2"] = {
80120,
},
["Be Raptor: Teleport In 3"] = {
80121,
},
["Be Raptor: Teleport In 4"] = {
80122,
},
["Be Raptor: Summon Raptor 2"] = {
80123,
},
["Be Raptor: Summon Raptor 3"] = {
80124,
},
["Be Raptor: Summon Raptor 4"] = {
80125,
},
["Gobelin portant une caisse de la Horde"] = {
80126,
},
["Be Raptor: Teleport In (Master)"] = {
80131,
},
["Ténèbres déliées"] = {
80132,
},
["Étreinte perçante"] = {
80145,
80155,
},
["Rayon-Mekkanivelle"] = {
80148,
},
["Bombe chimique"] = {
80157,
80159,
463829,
463830,
},
["Losing Balance"] = {
80160,
},
["Nuage chimique"] = {
80161,
80162,
80163,
80164,
},
["Cosmetic - Zap!"] = {
80170,
},
["Cosmetic - Zap! Right Hand"] = {
80171,
},
["Feu de vignes"] = {
80175,
80187,
},
["Emote State Stun (half speed)"] = {
80181,
},
["Aggro Nearby Targets"] = {
80189,
80196,
82390,
82391,
},
["Be Raptor: Jindo Blast 2"] = {
80191,
},
["Be Raptor: Jindo Blast 3"] = {
80192,
},
["Be Raptor: Ride Vehicle Seat 2"] = {
80193,
},
["Be Raptor: Ride Vehicle Seat 3"] = {
80194,
},
["Lance d'eau"] = {
80198,
},
["Asperger d'eau"] = {
80199,
80208,
96028,
96029,
140814,
},
["Targetting Beam"] = {
80201,
},
["Balayage furieux"] = {
80206,
80340,
100875,
122735,
164634,
},
["Bourse de nourriture à raptor"] = {
80210,
},
["Placeholder's Teleport"] = {
80211,
128798,
301012,
301063,
},
["Vent de poussière"] = {
80215,
},
["Silence Self"] = {
80217,
},
["Dégâts-Mekkanivelle !"] = {
80220,
},
["Passage à tabac"] = {
80221,
80222,
138413,
138414,
220986,
220987,
469692,
},
["Vapeur"] = {
80223,
172087,
290554,
391237,
391238,
406124,
},
["Phase 2 Intro Aura"] = {
80224,
411082,
},
["Periodic Trigger Phase Aura (2)"] = {
80225,
},
["Sambino's Air Balloon Guardian Aura"] = {
80226,
},
["Corde pour tirer un Naga mort"] = {
80227,
},
["Rapidité démoniaque"] = {
80228,
80229,
},
["Cor des Anciens"] = {
80230,
},
["Taxi - Thunder Bluff to Orgrimmar"] = {
80231,
},
["Transmutation : diamant ombresprit"] = {
80237,
},
["Tumulte"] = {
80240,
294497,
294498,
335174,
391572,
},
["Tentacle Knockback (H)"] = {
80241,
},
["Invocation d'un hippogriffe de Pennelune"] = {
80242,
},
["Transmutation : vrai-or"] = {
80243,
},
["Transmutation : barre de pyrium"] = {
80244,
},
["Transmutation : rubis du feu d'enfer"] = {
80245,
},
["Transmutation : saphir océan"] = {
80246,
},
["Transmutation : ambréine"] = {
80247,
},
["Transmutation : œil de démon"] = {
80248,
},
["Player Cast Tentacle Summon HORDE"] = {
80249,
},
["Transmutation : topaze de braise"] = {
80250,
},
["Transmutation : émeraude de rêve"] = {
80251,
},
["Summon Tentacle HORDE"] = {
80253,
},
["Find My Tentacle HORDE"] = {
80254,
},
["Téléportation : Tréfonds"] = {
80256,
80262,
},
["Tentacle vs. Turgore"] = {
80257,
},
["Ride Tentacle A HORDE"] = {
80258,
},
["Tentacle vs. Kurzel"] = {
80259,
},
["Ride Tentacle B HORDE"] = {
80260,
},
["Tentacle Slam HORDE"] = {
80261,
},
["Potion de découverte des trésors"] = {
80263,
80726,
},
["Potion d'illusion"] = {
80265,
80269,
},
["Dissimulation de Talrendis"] = {
80266,
},
["Tentacle Knockback HORDE"] = {
80267,
},
["Bond depuis le pont"] = {
80273,
},
["Cosmetic - Troll Talking"] = {
80274,
},
["The Universal Key: Create Opened Mosh'Ogg Bounty"] = {
80277,
},
["Bond depuis l'escarpement"] = {
80300,
},
["Sauter au-dessus de Karsh"] = {
80303,
},
["Sauter au-dessus d'un troupeau de fouisseurs"] = {
80305,
},
["Bond sur Obsidius"] = {
80320,
},
["Ride Drake Vehicle"] = {
80343,
103989,
},
["Éclair de feu gangrené"] = {
80344,
104318,
138747,
150688,
191434,
247423,
334591,
464893,
1296875,
},
["Briser la chaîne"] = {
80351,
147145,
},
["Déplacement temporel"] = {
80354,
99952,
99959,
167541,
167582,
178802,
178803,
220070,
220071,
288293,
296644,
299137,
299138,
299139,
299894,
382879,
383031,
411023,
418085,
418086,
418091,
435472,
435476,
},
["Bombing Run Protection Trigger"] = {
80364,
},
["Bombing Run Protection Effect"] = {
80366,
},
["Clear Brood Power"] = {
80373,
},
["Ultrasafe Personnel Launcher State"] = {
80381,
},
["Jet de saleté"] = {
80382,
},
["Ragoût de vagabond"] = {
80384,
},
["Briser l'amas de cristaux de jade"] = {
80389,
},
["Inspect Slain Cannoneer"] = {
80393,
},
["Illusion"] = {
80396,
94632,
131784,
133119,
150036,
150054,
150077,
},
["Summoned Tunneler Transform"] = {
80407,
},
["Création d'un pansement explosif"] = {
80410,
},
["Summon Twilight Duskwarden"] = {
80412,
},
["Pansement explosif"] = {
80413,
},
["Tock Sprysprocket Goggle Transform"] = {
80414,
},
["Apply and Flash Dry: Explosive Bonding Compound Visual"] = {
80417,
},
["Immunité"] = {
80418,
255716,
330780,
1224583,
1311574,
1311637,
},
["Force Cast Ghoul Threat"] = {
80434,
},
["Inspect Fragmented Shell"] = {
80436,
},
["Take Him to the Earthcaller: Quest Accept"] = {
80439,
},
["Take Him to the Earthcaller: Resummon Flint Oremantle"] = {
80441,
},
["Silex Mantemine"] = {
80442,
},
["Inspect Captain Skullshatter"] = {
80446,
},
["Levé"] = {
80451,
261856,
},
["Explosion de gravier"] = {
80453,
},
["Composite en cristal de jade"] = {
80462,
},
["On /Wave Emote to Stolen Ram"] = {
80464,
},
["Mort instantanée"] = {
80468,
99316,
101333,
102133,
118443,
190345,
195625,
213303,
233218,
419503,
420645,
456976,
474307,
1228328,
1290726,
},
["Rituel de Shadra"] = {
80469,
},
["White Braid Channel"] = {
80470,
83481,
},
["Potion de force"] = {
80471,
},
["Tonique de santé"] = {
80473,
},
["Shadra Chopped - Goo Visual Green"] = {
80474,
},
["Marque de Rivepatte"] = {
80475,
},
["Explosion (temps d'incantation)"] = {
80476,
},
["Potion terrestre"] = {
80478,
},
["Potion volcanique"] = {
80481,
},
["Potion de concentration"] = {
80482,
1246673,
1246702,
1293868,
},
["White Mist Retrieve Channel"] = {
80485,
},
["White Mist Expel Channel"] = {
80489,
},
["Élixir de précision impossible"] = {
80491,
},
["Élixir prismatique"] = {
80492,
134873,
},
["Élixir de vitesse puissante"] = {
80493,
},
["Potion de mana mythique"] = {
80494,
},
["Potion des Tol'vir"] = {
80495,
},
["Potion de sang de golem"] = {
80496,
},
["Potion de soins mythique"] = {
80498,
},
["Amphibien en folie !"] = {
80499,
},
["Pierre d'alchimiste liée par la vie"] = {
80508,
},
["Jet d'ordure"] = {
80512,
83012,
104717,
},
["Pilonnage"] = {
80513,
457506,
},
["Frénésie immortelle"] = {
80514,
80515,
88616,
},
["Tentacle vs Samir (H)"] = {
80516,
},
["Tentacle vs Adarra (H)"] = {
80517,
},
["Tentacle vs Mack (H)"] = {
80518,
},
["Ride Tentacle D (H)"] = {
80519,
},
["Ride Tentacle E (H)"] = {
80520,
},
["Ride Tentacle F (H)"] = {
80521,
},
["Conduite en état d'ébriété"] = {
80523,
},
["Invocation de composite en cristal de jade"] = {
80524,
},
["Oceanic Broadhead Exlusion Aura"] = {
80526,
},
["Be Raptor: Alert Troll"] = {
80528,
},
["Be Raptor: Aggro Troll"] = {
80529,
},
["Be Raptor: Threat Aura"] = {
80530,
},
["Gnome Explosion Countdown"] = {
80531,
},
["Crève-armure"] = {
80532,
},
["Be Raptor: Player Invisibility"] = {
80533,
},
["Appât ver"] = {
80534,
1250067,
1250232,
},
["Cosmetic - FlyWalkbackwards"] = {
80545,
},
["Explosion de bile"] = {
80546,
163996,
163998,
163999,
164000,
},
["Designer Notes"] = {
80554,
80556,
80558,
},
["Tranchant de flamme"] = {
80561,
},
["Summon Living Contamination"] = {
80562,
},
["Rupture de la terre"] = {
80563,
},
["Taxi - Hammerfall to Revantusk"] = {
80568,
},
["Imitation"] = {
80569,
80570,
420814,
446885,
},
["Mind Fog Mirror Visual"] = {
80581,
80582,
80583,
},
["Kor's Base Dust"] = {
80584,
},
["Rafale de pierrelames"] = {
80586,
80590,
},
["Lanceur de flammes"] = {
80594,
115505,
165422,
170478,
176060,
219595,
219596,
219597,
313365,
313562,
316331,
1234755,
1234756,
},
["Baffes et bâche"] = {
80597,
},
["Invocation d'un adversaire gurubashi"] = {
80598,
82594,
},
["Rollin' And Trollin' - Oh I'm A Barrel"] = {
80599,
},
["Piétinement de flammes"] = {
80600,
81064,
99530,
404203,
404208,
404223,
425045,
},
["Gurubashi Challenge: Set Spell Template"] = {
80603,
},
["Enchaînement maléfique"] = {
80606,
},
["Pas des flammes"] = {
80607,
},
["Invocation de Gravillon"] = {
80608,
80665,
92939,
},
["Hydrodynamisme"] = {
80610,
},
["Blue Ghost Visual"] = {
80611,
},
["Piétinement écrasant"] = {
80613,
126232,
131046,
139378,
166032,
182866,
182868,
218305,
224440,
224513,
228388,
232202,
232203,
254877,
329909,
343072,
372701,
393876,
395402,
395404,
395407,
417945,
1230619,
1230621,
1230634,
1231887,
1231890,
1231893,
},
["Drapeau de défi gurubashi"] = {
80614,
},
["Découper la lotte royale"] = {
80615,
},
["Acide muriatique"] = {
80616,
},
["Balayage colossal"] = {
80618,
236387,
},
["White Mist Expel"] = {
80619,
},
["White Mist Retrieve"] = {
80620,
},
["Puissance dérobée"] = {
80627,
211529,
211530,
211583,
211592,
214936,
241010,
273680,
363609,
363611,
387602,
387603,
387604,
387605,
448305,
},
["Griffon accélérant de Brazie"] = {
80628,
},
["Accélération de la monture volante"] = {
80629,
},
["Tentacle Slam 01 HORDE"] = {
80630,
},
["Cœur froid"] = {
80631,
81430,
248397,
248406,
281208,
281209,
281210,
288424,
288425,
288426,
358109,
},
["Vanguard Ride Vehicle"] = {
80632,
},
["Mor'norokk Credit"] = {
80633,
},
["Feint"] = {
80636,
},
["Toucher incendiaire"] = {
80638,
259829,
269644,
304820,
402824,
404694,
404703,
},
["Inside Forgeworks"] = {
80640,
},
["Keeshan's Quiver"] = {
80642,
},
["Stalactite"] = {
80643,
80647,
80650,
80654,
80656,
81027,
81028,
81035,
133360,
133385,
133387,
133388,
133572,
133638,
238027,
238302,
451892,
1233017,
1233018,
1233019,
1233020,
1233021,
1233022,
},
["Sang de pierre"] = {
80655,
280475,
1240171,
1240227,
1332071,
},
["Sharpbeak Taxi - Camp to Jintha'Alor"] = {
80657,
},
["Bannière du Père-Roc"] = {
80658,
},
["Acide pointe-de-jaspe"] = {
80659,
80660,
},
["Stonefather's Boon: Stonefather's Banner Visual"] = {
80664,
},
["Pebble Guardian Aura"] = {
80666,
92613,
},
["Pebble Summon Aura"] = {
80667,
},
["Bénédiction du Père-Roc"] = {
80668,
},
["Stonefather's Boon: Banner Hits Ground"] = {
80669,
},
["Stonefather's Boon: Stonefather's Banner - Cover"] = {
80670,
},
["Detect: Quest Invis Zone 2"] = {
80672,
80696,
83739,
89277,
91068,
92287,
},
["Battlemaiden Backup Quest Credit"] = {
80674,
},
["Composants pour éboulement"] = {
80675,
},
["Submerge Bunny Phase - Horde"] = {
80677,
},
["Summon Jaspertip Crystal-gorger"] = {
80678,
},
["Submerge Bunny Entrance - Master"] = {
80679,
},
["Pebble Crystal Event Credit"] = {
80680,
},
["Forcecast Summon Jaspertip Crystal-gorger"] = {
80686,
},
["Send Naga Spawn Event HORDE"] = {
80687,
},
["Naga Event Script"] = {
80688,
},
["Foudrebec"] = {
80690,
84071,
218230,
},
["Ping Passengers"] = {
80691,
},
["Summon Shore Transport"] = {
80700,
},
["Du sang partout"] = {
80701,
},
["Contrôle d'un Ettin"] = {
80702,
80704,
},
["Deepholm - Interrogation Event - Chain"] = {
80706,
},
["Despawn Ettin"] = {
80707,
},
["Invocation de serviteurs des vents"] = {
80708,
80709,
80710,
80711,
80712,
},
["Forcecast Wind Servants"] = {
80713,
80714,
},
["Shore Transport - Forcecast"] = {
80717,
},
["Fardeau de la couronne"] = {
80718,
80722,
},
["Flacon de peau-d'acier"] = {
80719,
},
["Flacon de l'esprit draconique"] = {
80720,
},
["Potion du Tréfonds"] = {
80725,
},
["Condamnation à mort"] = {
80727,
80728,
80729,
80736,
80738,
85176,
127324,
163250,
280483,
280484,
280486,
280492,
343527,
356759,
356766,
386579,
386581,
386593,
386594,
386595,
386596,
386597,
386598,
387113,
387200,
387212,
404745,
406919,
1234189,
1248983,
1248985,
1248994,
1249008,
1249024,
1249066,
1249067,
1249122,
1249123,
1249127,
1250839,
1260251,
1276368,
1276386,
1280159,
1283763,
},
["Illustre grand maître alchimiste"] = {
80732,
},
["Holding an Oar"] = {
80733,
81534,
},
["Summon Ship Transport"] = {
80737,
},
["Soulever un énorme rocher"] = {
80739,
},
["Ship Transport - Forcecast"] = {
80742,
},
["Orgus' Belly Bomb"] = {
80746,
},
["Décollage du fusorail"] = {
80749,
97256,
},
["Summon Rocketway Transport"] = {
80751,
80793,
80822,
80840,
80865,
80866,
80867,
80896,
80897,
80898,
80899,
80900,
80901,
80902,
80903,
80904,
80905,
80906,
80907,
80908,
},
["Departure Aura, Org Exchange"] = {
80752,
},
["Burn Shadra"] = {
80753,
},
["Bartholomew's Demise"] = {
80754,
},
["Chop Shadra"] = {
80755,
},
["Hardwrench Instakill Shot"] = {
80756,
},
["Descente de monture de la cible"] = {
80757,
85894,
},
["Tarte à la boue de la marche de l'Ouest"] = {
80760,
},
["Esprit de Forgehargne"] = {
80762,
},
["Esprit de Martel-Cœur"] = {
80763,
},
["Esprit de Fontepoing"] = {
80764,
},
["Esprit de Thaurissan"] = {
80766,
},
["Esprit d'Etoile-de-Fer"] = {
80767,
},
["Esprit de Ragenclume"] = {
80768,
},
["Esprit d'Ombreforge"] = {
80769,
},
["Esprit d'Œil-Brûlant"] = {
80770,
},
["Departure Aura, South End"] = {
80774,
},
["Departure Aura, Gallywix Exchange"] = {
80775,
},
["Departure Aura, North Exchange"] = {
80777,
},
["Departure Aura, North End"] = {
80779,
},
["Nourrir un bec-rasoir apprivoisé"] = {
80782,
},
["[DND] Summon Technician"] = {
80783,
80823,
},
["Shatter Them!: Summon Deadly Crystalgazer"] = {
80784,
},
["Summon the Negotiator"] = {
80786,
},
["Escorte du négociateur"] = {
80788,
},
["Ailes d’Hir’eek"] = {
80789,
},
["Force Player to Summon Negotiator"] = {
80790,
},
["Backdoor Dealings: Ride Bat"] = {
80791,
},
["Backdoor Dealings: Reverse Cast Ride Bat"] = {
80792,
},
["Slow Speed"] = {
80795,
},
["Forcecast Speed Boost"] = {
80796,
},
["Generic Quest Invisibility 5"] = {
80797,
},
["Fissure de lave"] = {
80798,
80803,
},
["Forcecast Slow Speed"] = {
80799,
},
["Flaque de lave"] = {
80801,
90391,
90406,
93519,
93547,
93682,
93721,
94340,
98378,
98712,
123967,
145621,
145622,
153523,
370034,
370036,
370042,
370049,
372212,
372213,
393562,
393563,
394964,
394965,
396748,
401368,
401374,
404848,
412199,
449337,
454810,
464198,
},
["Backdoor Dealings: Wings of Hir'eek Cosmetic 1"] = {
80802,
},
["Ride Vehicle Rocketway"] = {
80804,
},
["Backdoor Dealings: Wings of Hir'eek Cosmetic 2"] = {
80805,
},
["Cosmetic - Alpha State 0%"] = {
80808,
168396,
228258,
272648,
305449,
},
["Force Cue: Medicine Man"] = {
80809,
},
["Cue Comment: Medicine Man"] = {
80810,
},
["Backdoor Dealings: Summon Zanzil"] = {
80811,
},
["Backdoor Dealings: Summon Jin'do"] = {
80812,
},
["Backdoor Dealings: Forcecast Summon Trolls"] = {
80813,
},
["Backdoor Dealings: Force Summon Wings of Hir'eek and Credit"] = {
80814,
},
["Apply Quest Invis Zone 4"] = {
80816,
84183,
90117,
90829,
92290,
},
["Detect: Quest Invis Zone 3"] = {
80817,
83989,
89957,
91069,
92289,
},
["Detect: Quest Invis Zone 4"] = {
80818,
84184,
90115,
91070,
92291,
},
["Pas de la forêt"] = {
80820,
},
["Rondin de la forêt"] = {
80821,
},
["Cue Comment: Long Life"] = {
80825,
},
["Cue Comment: Warchief"] = {
80826,
},
["Force Cue: Long Life"] = {
80827,
},
["Force Cue: Warchief"] = {
80828,
},
["[DND] Summon"] = {
80829,
213432,
},
["Through the Troll Hole: Portal to ZG"] = {
80830,
},
["Cue: Spawn Warchief"] = {
80832,
},
["Force Cue: Spawn Warchief"] = {
80833,
},
["Apprenti archéologue"] = {
80836,
},
["High Priestess Jeklik: Jeklik Dead Visual"] = {
80837,
},
["High Priestess Jeklik: Jeklik Healing Visual"] = {
80838,
},
["Zanzil's Secret Aura"] = {
80839,
},
["High Priestess Jeklik: AOE Credit"] = {
80841,
},
["Summon Mor'ghor"] = {
80842,
},
["Rayon lunaire"] = {
80843,
82109,
145312,
204066,
204069,
414613,
1270292,
},
["High Priestess Jeklik: Troll Explosion"] = {
80844,
},
["High Priestess Jeklik: Bone"] = {
80845,
},
["High Priestess Jeklik: Meat"] = {
80846,
},
["High Priestess Jeklik: Bloody Meat"] = {
80847,
},
["Suspension hyper-accélérée"] = {
80848,
},
["Rocket Explode Aura"] = {
80851,
},
["Generic Quest Invisibility 10"] = {
80852,
},
["High Priestess Jeklik: Zanzil Teleport 05"] = {
80853,
},
["High Priestess Jeklik: Teleport Jeklik"] = {
80854,
},
["Ammo Cart Rockets"] = {
80855,
},
["Élixir de Zanzil"] = {
80856,
80924,
81073,
83864,
83867,
},
["Cosmetic Orange Glow"] = {
80857,
},
["Summon Mor'ghor Goon 1"] = {
80858,
},
["Summon Mor'ghor Goon 2"] = {
80859,
},
["Force Player to Summon Warchief"] = {
80862,
},
["Cooldown: Creature Special 2 (25s)"] = {
80864,
136938,
},
["Appât œil de cerf"] = {
80868,
},
["Rayon de Suspension hyper-accélérée"] = {
80869,
},
["Délégation de Thaurissan"] = {
80871,
},
["Délégation de Œil-Brûlant"] = {
80872,
},
["Délégation d'Ombreforge"] = {
80873,
},
["Délégation de Ragenclume"] = {
80874,
},
["Délégation d'Etoile-de-Fer"] = {
80875,
},
["Délégation de Fontepoing"] = {
80876,
},
["Délégation de Martel-Cœur"] = {
80877,
},
["Délégation de Forgehargne"] = {
80878,
},
["High Priestess Jeklik: Zanzil Threat"] = {
80880,
},
["Pistolet à rayon zappeur"] = {
80881,
},
["High Priestess Jeklik: Zanzil Teleport 04"] = {
80882,
},
["High Priestess Jeklik: Zanzil Teleport 03"] = {
80883,
},
["High Priestess Jeklik: Zanzil Teleport 02"] = {
80884,
},
["High Priestess Jeklik: Zanzil Teleport 01"] = {
80885,
},
["Libération de Danforth"] = {
80887,
},
["High Priestess Jeklik: Force Face Jeklik"] = {
80888,
},
["Invocation de Messner"] = {
80893,
},
["Éclats de cristal"] = {
80895,
80912,
80913,
92116,
92117,
92122,
159030,
159031,
160284,
160285,
178515,
178516,
194209,
216981,
216987,
216990,
220603,
220604,
220605,
220607,
220609,
220611,
357657,
422250,
422272,
422273,
422294,
},
["Cue Mor'Ghor Negotiations"] = {
80909,
},
["Force Cue: Mor'ghor Start"] = {
80910,
},
["Plunging Into Zul'Gurub: Portal to Venoxis"] = {
80914,
},
["Bave d'escargot"] = {
80917,
},
["Éclat de cristal"] = {
80919,
81015,
92150,
92165,
92176,
203191,
203212,
422261,
460974,
},
["High Priest Venoxis: Force Face Venoxis"] = {
80923,
},
["Redridge Team Aura"] = {
80925,
},
["Trogg Shield State"] = {
80928,
},
["Mark Master as Desummoned"] = {
80929,
},
["High Priest Venoxis: Venoxis Dead Visual"] = {
80931,
},
["High Priest Venoxis: Venoxis Healing Visual"] = {
80932,
},
["High Priest Venoxis: Zanzil Teleport 01"] = {
80934,
},
["High Priest Venoxis: Zanzil Teleport 02"] = {
80935,
},
["High Priest Venoxis: Zanzil Teleport 03"] = {
80936,
},
["High Priest Venoxis: Zanzil Teleport 04"] = {
80937,
},
["Le temps du marteau"] = {
81295,
81296,
123974,
},
["High Priest Venoxis: Zanzil Teleport 05"] = {
80938,
},
["High Priest Venoxis: Teleport Venoxis"] = {
80939,
},
["Invocation de Jorgensen"] = {
80940,
81447,
81552,
},
["Invocation de Krakauer"] = {
80941,
},
["Invocation de Danforth"] = {
80943,
},
["Jet de champignon"] = {
80944,
},
["Chauve-souris pétrifiée"] = {
80945,
},
["Invocation d'un hippogriffe de Pennelune - retour"] = {
80946,
},
["Couteau à découper de Razgar"] = {
80948,
},
["Montgolfière d'excursion de Serrelavis"] = {
80949,
},
["Remove Negotiator Aura"] = {
80950,
},
["Force Petrified Bat"] = {
80952,
},
["Ruée foudroyante"] = {
80953,
80954,
80957,
419870,
419871,
461590,
},
["High Priest Venoxis: Teleport Out H"] = {
80955,
},
["High Priest Venoxis: Summon Rescue Vehicle"] = {
80956,
},
["Géant pétrifié"] = {
80958,
},
["Assomé"] = {
80959,
},
["High Priest Venoxis: Forcecast Summon Rescue Vehicle"] = {
80960,
},
["High Priest Venoxis: Summon Hexxer"] = {
80961,
},
["Tuer les poissons-pierre dorés"] = {
80962,
},
["Malédiction des Legashi"] = {
80966,
},
["Fétiche de Chabal"] = {
80985,
},
["Barrage de flamme"] = {
80986,
80993,
80996,
137704,
137705,
455933,
455935,
455936,
},
["Trousse de soins de Veine-profonde"] = {
80987,
},
["Rallier une fée fléchetteuse"] = {
80989,
},
["Summon Saboteur"] = {
80994,
},
["Rallier un géant des montagnes sauvage"] = {
80995,
},
["Demander une réunion"] = {
81000,
},
["Rage de Jin'do"] = {
81002,
},
["Apply Quest Invis Zone 5"] = {
81003,
84240,
90119,
92292,
},
["Detect: Quest Invis Zone 5"] = {
81004,
84241,
86749,
90116,
92293,
},
["Hadouken"] = {
81005,
},
["Ombrase"] = {
81007,
},
["Apply Quest Invis Zone 6"] = {
81009,
84449,
},
["Detect: Quest Invis Zone 6"] = {
81010,
84450,
},
["Poigne de Jin'do"] = {
81011,
},
["High Priest Venoxis: Jin'do's Teleport"] = {
81012,
},
["Coup enflammé du dragon"] = {
81014,
},
["Apply Quest Invis Zone 7"] = {
81018,
84684,
},
["Detect: Quest Invis Zone 7"] = {
81019,
84685,
},
["Petrified Giant 2"] = {
81025,
},
["Éclaboussure marine"] = {
81026,
},
["Etincelle d'Ombrase"] = {
81031,
},
["See Quest Invis 10"] = {
81032,
83936,
84891,
85088,
85355,
85484,
85805,
85808,
86835,
87006,
87176,
87424,
87468,
87690,
87820,
88144,
88475,
88582,
89536,
89699,
90836,
96876,
98538,
102399,
106471,
108844,
114735,
124237,
129212,
131436,
149130,
151349,
},
["Nova toxique"] = {
81039,
},
["Sack Carry State"] = {
81041,
},
["Entaille rasoir"] = {
81043,
135892,
},
["Morsure éclair"] = {
81045,
81046,
},
["Brûlure bouillante"] = {
81049,
},
["Frappe incendiaire"] = {
81050,
164364,
470635,
},
["Frappe laser"] = {
81063,
81065,
81066,
81067,
144456,
},
["Rituel de Tarak"] = {
81071,
},
["Déflagration de l’écho"] = {
81072,
},
["Déposer un élixir de Zanzil"] = {
81078,
},
["Apply Quest Invis Zone 8"] = {
81079,
84705,
},
["Detect: Quest Invis Zone 8"] = {
81080,
84706,
},
["Chaînes de cruauté"] = {
81081,
81085,
},
["Trogg Mushroom Shield, Red (Arm)"] = {
81083,
},
["Trogg Mushroom Shield, White (Arm)"] = {
81084,
},
["Trogg Mushroom Shield, White (Back)"] = {
81086,
},
["Brume rouge"] = {
81095,
81096,
84510,
302455,
1265789,
},
["Poigne du titan : Fureur obsessionnelle"] = {
81099,
},
["Ferpoil"] = {
81122,
192081,
201629,
231070,
292601,
389157,
426512,
},
["Camera Transform - Vashj'ir Submarine"] = {
81124,
},
["Teleport Camera Vehicle"] = {
81129,
},
["Déchire-terre"] = {
81133,
},
["Fléau cramoisi"] = {
81136,
81141,
},
["Groggy"] = {
81153,
},
["Battlefront Triage: Loot FX"] = {
81154,
},
["Baker Team Broadcast"] = {
81155,
},
["Chains A Lightning"] = {
81158,
},
["Chains A Steel"] = {
81159,
},
["Summon HORDE Submarine Camera Bunny"] = {
81160,
},
["Baker Team Broadcast Master"] = {
81161,
},
["Ordres de la flamme"] = {
81171,
81186,
81188,
87578,
87579,
87582,
176753,
},
["Flame's Orders Stalker Visual"] = {
81172,
},
["Chains B Steel"] = {
81174,
},
["Chains B Lightning"] = {
81175,
},
["Chains C Steel"] = {
81176,
},
["Chains C Lightning"] = {
81177,
},
["Brouillard du souvenir"] = {
81178,
},
["Summon Zaela"] = {
81180,
},
["Jet d'air"] = {
81181,
83492,
},
["Invocation de Gorthul"] = {
81182,
},
["Trône de Nefarius"] = {
81183,
},
["Brasero nain"] = {
81184,
},
["Téléportation vers le Trône des marées"] = {
81185,
81187,
},
["Cue Zaela to Approach"] = {
81189,
},
["Force Cue: Zaela Approach"] = {
81190,
},
["Angoisse implacable"] = {
81193,
122832,
},
["Destruction enflammée"] = {
81194,
81527,
81528,
82131,
82132,
82133,
82722,
218642,
218650,
218654,
248763,
248765,
248766,
},
["Cue Zaela Quest Completion Comment"] = {
81197,
},
["Electrocuter"] = {
81198,
81272,
88427,
126350,
189509,
206642,
206647,
267013,
267278,
267521,
267526,
},
["Illustre grand maître travailleur du cuir"] = {
81200,
},
["Apply Quest Invis Zone 9"] = {
81201,
84710,
},
["Detect: Quest Invis Zone 9"] = {
81202,
84711,
},
["I am a Fake Flight Master"] = {
81204,
},
["Marque des Griffebois"] = {
81211,
},
["Millhouse Safe Check"] = {
81213,
},
["Dragonnet aveugle"] = {
81214,
},
["Croissance élémentaire"] = {
81215,
},
["Flou"] = {
81216,
177566,
},
["Potion Hand"] = {
81217,
},
["Mélange spécial d’Aguilor"] = {
81220,
},
["Appliquer la mixture"] = {
81221,
},
["Lorvarius' Whirly-wind, Clean"] = {
81222,
},
["Lorvarius' Whirly-wind, Red"] = {
81223,
},
["Toxine de silithide"] = {
81224,
},
["Lorvarius' Whirly-wind, Summoned Clean"] = {
81225,
},
["Whirly-wind Guardian Aura"] = {
81226,
},
["Renforcement runique"] = {
81229,
193486,
197892,
},
["Bris de porte"] = {
81232,
},
["Absorb Fire Reverse Cast"] = {
81233,
},
["Bandeau de Keeshan"] = {
81234,
},
["Ring Wyrm Knockback"] = {
81235,
},
["Ring Wyrm Charge"] = {
81237,
},
["Cosmetic - State Dead"] = {
81238,
},
["Apply Quest Invis Zone 10"] = {
81240,
81242,
84938,
96314,
},
["Detect: Quest Invis Zone 10"] = {
81241,
81255,
84937,
},
["Invocation du bateau fluvial de Keeshan"] = {
81243,
},
["Orc Carrying Logs"] = {
81245,
},
["Cosmetic - Desecration"] = {
81247,
},
["Cosmetic - Desecration (scale x0.5)"] = {
81250,
},
["Gros plein de viande"] = {
81252,
},
["Riverboat Trigger 01"] = {
81257,
},
["Riverboat Trigger 02"] = {
81258,
},
["Messner Boat Engine"] = {
81260,
},
["Efflorescence"] = {
81262,
81269,
145205,
220184,
228952,
429570,
429573,
429575,
1232285,
},
["Riverboat Trigger 03"] = {
81263,
},
["Riverboat Trigger 04"] = {
81264,
},
["Riverboat Quest Credit"] = {
81265,
},
["Apply Quest Invis Zone 11"] = {
81266,
85038,
},
["Detect: Quest Invis Zone 11"] = {
81267,
85039,
},
["Update Player Aura"] = {
81270,
},
["Potion on Hip"] = {
81271,
},
["Tourbillon de poussière"] = {
81276,
},
["Venaison"] = {
81284,
},
["Appelle de Lunombre"] = {
81293,
},
["Couvée d'araignées"] = {
81302,
},
["Evolution fongique"] = {
81304,
159666,
159692,
159702,
159715,
},
["Barrage de rochers"] = {
81305,
81306,
},
["Summon Fungal Horror"] = {
81307,
},
["Forcecast Summon Fungal Horror"] = {
81308,
},
["Getting In With the Bloodsail: Set Bloodsail Faction Friendly"] = {
81310,
},
["Looks Like a Tauren Pirate to Me: Bossy's Sacrifice"] = {
81311,
},
["Looks Like a Tauren Pirate to Me: Bossy Death"] = {
81313,
},
["Looks Like a Tauren Pirate to Me: Create Hat"] = {
81315,
},
["Explosion de champitombeau"] = {
81318,
},
["Explosion de champiboum"] = {
81319,
},
["Lancer un champiboum"] = {
81320,
},
["Looks Like a Tauren Pirate to Me: Ride Vehicle Seat 1"] = {
81321,
},
["Looks Like a Tauren Pirate to Me: Ride Vehicle Seat 2"] = {
81322,
},
["Looks Like a Tauren Pirate to Me: Force Switch To 1"] = {
81323,
},
["Looks Like a Tauren Pirate to Me: Force Switch To 2"] = {
81324,
},
["Quest - Kick Seahorn's Head"] = {
81329,
},
["Puissance des terres gelées"] = {
81333,
343252,
},
["CustomSpell03"] = {
81341,
212632,
},
["Poser l’hydroglycérine"] = {
81342,
81365,
82585,
},
["Close Escort: Earthen Catapult - FX Master"] = {
81344,
},
["Paquetage de la compagnie Bravo"] = {
81345,
81373,
81462,
82580,
82587,
},
["Swabbing Duty: Summon Stain"] = {
81346,
},
["Swabbing Duty: Summon Controller"] = {
81347,
},
["Récurage du pont"] = {
81349,
},
["Pillar Shake"] = {
81350,
},
["Trogg tombé"] = {
81352,
},
["Swabbing Duty: Mop Stain"] = {
81353,
},
["Hunter's Mark Aura"] = {
81355,
},
["Swabbing Duty: Credit"] = {
81357,
},
["Lovarius Return Ping"] = {
81359,
},
["Rockcandy Escort Credit"] = {
81360,
},
["Submarine Explosion 00"] = {
81364,
},
["Diversion"] = {
81366,
81369,
82578,
194424,
227513,
255526,
},
["Création d’une diversion"] = {
81367,
211036,
},
["Ping Carriage"] = {
81368,
},
["Distraction Visual"] = {
81370,
},
["Chloroforme"] = {
81371,
81372,
82579,
1262834,
1262835,
1262838,
},
["Poison d’aile-fière"] = {
81376,
},
["Phase 21 - HORDE Neptulon Event"] = {
81377,
},
["Frappe bondissante"] = {
81378,
},
["Le marteau de la douleur"] = {
81419,
},
["Saut 1"] = {
81421,
},
["Saut 2"] = {
81422,
},
["Saut 3"] = {
81423,
},
["Forcecast Gunship Jump 01"] = {
81424,
},
["Forcecast Gunship Jump 02"] = {
81425,
},
["Détecter le camouflage"] = {
81426,
},
["Rhétorique"] = {
81427,
},
["Chant de persuasion"] = {
81428,
},
["Invocation de transport de surface à autre surface"] = {
81432,
},
["The Bane of Many a Pirate: Summon Lime Thief"] = {
81443,
},
["Ping Mountaineer"] = {
81446,
},
["Despawn Jorgensen"] = {
81458,
},
["Force de la terre"] = {
81459,
},
["Coup féroce"] = {
81460,
},
["Tempête de poussière"] = {
81463,
81508,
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
["Generic Quest Invisibility 1 (Break on Combat)"] = {
81464,
},
["Téléportation de ninja"] = {
81465,
},
["Ninja Teleport Effect"] = {
81466,
},
["Intuition d'Œil-mort"] = {
81471,
},
["Our Mortal Enemies: Summon Dead-Eye"] = {
81490,
},
["Gain de vitesse, amélioré"] = {
81492,
},
["Vitesse lente, améliorée"] = {
81494,
},
["Apply Quest Invis Zone 12"] = {
81496,
85089,
},
["Detect: Quest Invis Zone 12"] = {
81497,
85090,
95468,
},
["Our Mortal Enemies: Dead-Eye Area Aura"] = {
81498,
},
["Our Mortal Enemies: Cancel Dead-Eye Area Aura"] = {
81501,
},
["Appareil à transfert de vase"] = {
81503,
},
["Projection de vase"] = {
81504,
298904,
301760,
},
["Déchiqueteur de soutien à fusées"] = {
81505,
},
["Feu !"] = {
81506,
81541,
125611,
132971,
133364,
141844,
141845,
141846,
143219,
143220,
143222,
277963,
279654,
313286,
401286,
401378,
411227,
434051,
434114,
442363,
442364,
443908,
443909,
1214601,
1216521,
},
["Fire! Effect"] = {
81507,
81540,
},
["Cosmetic - Loot Sparkles (Mod Aura Vision 2)"] = {
81509,
},
["Chargez…"] = {
81513,
},
["Pointez..."] = {
81514,
},
["Ouverture de l’enclos de Rochenoire"] = {
81515,
},
["Onyxia Start Fight 1 Periodic"] = {
81516,
},
["Onyxia Start Fight 2 Effect"] = {
81517,
},
["Nazgrim Ice Shatter"] = {
81520,
},
["Ice Shard Shatter 00"] = {
81522,
},
["Ice Shard Shatter 01"] = {
81523,
},
["Ol' Blasty: Credit"] = {
81524,
},
["Erunak's Naga Retrival"] = {
81525,
},
["Horion terrestre"] = {
81530,
},
["Periodically Refresh Naga Aura"] = {
81533,
},
["Invocation d'un sac de bonbons cailloux"] = {
81535,
},
["Blaze Periodic Trigger"] = {
81536,
82136,
82182,
},
["Bateau d'attaque de la Voile sanglante"] = {
81537,
},
["Rockcandy Guardian Aura"] = {
81539,
},
["Chloroforme utilisé"] = {
81544,
},
["Used Distraction"] = {
81545,
},
["Rockcandy Completion Ping"] = {
81546,
},
["Camouflage utilisé"] = {
81547,
},
["Mod Aura Vision, Quest Zone-Specific 01"] = {
81548,
91870,
92551,
94623,
},
["Respect for the Fallen: Loot FX - Feero Ironhand"] = {
81550,
},
["Cancel Camouflage"] = {
81554,
},
["Cosmetic - Tree Fire 2 (With Sound)"] = {
81555,
},
["Ordres de l'ombre"] = {
81556,
81557,
81558,
87574,
87575,
87583,
},
["Shadow's Orders Stalker Visual"] = {
81559,
},
["Phase 21 to Normal"] = {
81564,
},
["Absorb Shadow Reverse Cast"] = {
81565,
},
["Absorption d'ombre"] = {
81566,
},
["Retour sur la rive"] = {
81570,
274196,
274494,
},
["Ombres surpuissantes"] = {
81572,
145180,
407039,
407088,
},
["Souffle ronflant"] = {
81573,
},
["Apply Quest Invis Zone 13"] = {
81580,
85319,
},
["Detect: Quest Invis Zone 13"] = {
81581,
85320,
},
["Nefarian Phase 2 Health Aura"] = {
81582,
},
["Apply Quest Invis Zone 14"] = {
81583,
85368,
},
["Detect: Quest Invis Zone 14"] = {
81584,
85369,
},
["Jeter un os"] = {
81586,
},
["Render's Valley Camera"] = {
81607,
},
["Filet de trogg de pierre"] = {
81608,
},
["Naz'jar Camera Bunny Beam"] = {
81610,
},
["Invocation d'un corrupteur adhérent"] = {
81611,
81618,
82712,
82713,
},
["Invocation d'un guerrier gueule-de-dragon"] = {
81612,
81647,
},
["Reverse Cast Ride Camera Bunny (Seat 2)"] = {
81616,
84311,
},
["Ride Camera - Seat 2"] = {
81617,
84687,
98709,
},
["Render's Valley Camera (Ride Aura)"] = {
81619,
},
["Detonation Quest Credit"] = {
81620,
},
["Teleport to Shalewind Canyon"] = {
81621,
},
["Close Escort: Summon Earthen Catapult"] = {
81622,
},
["Making Mutiny: Trigger 1"] = {
81623,
},
["Guerrier gueule-de-dragon"] = {
81624,
},
["Invocation d'adhérents corrupteurs"] = {
81628,
},
["Poison visqueux"] = {
81630,
},
["Render's Valley Explosion (BIG)"] = {
81631,
},
["Barrage de cristal"] = {
81634,
81637,
81638,
86881,
92012,
216300,
216306,
216308,
1298266,
1298267,
1298268,
},
["Render's Valley Explosion (NUKE)"] = {
81639,
},
["Making Mutiny: Trigger 2"] = {
81640,
},
["Neptulon Beam 01"] = {
81641,
},
["Fléau de poussière"] = {
81642,
81643,
81644,
81646,
81652,
81673,
83856,
83857,
134556,
359829,
},
["Chaman gueule-de-dragon"] = {
81645,
},
["Force Cue: Summon Warrior Male"] = {
81649,
},
["Dos-hirsute"] = {
81653,
},
["Tir maladroit"] = {
81654,
},
["Smokey Skybox"] = {
81663,
},
["Dominion Determine Farthest Portal Stalker"] = {
81664,
},
["Summon Dominion Stalker (North)"] = {
81665,
},
["Force Cue: Summon Warrior Female"] = {
81676,
},
["Invocation d'un chaman gueule-de-dragon"] = {
81684,
81686,
},
["Déferlante corruptrice"] = {
81685,
81689,
},
["Force Cue: Summon Shaman Male"] = {
81687,
},
["Force Cue: Summon Shaman Female"] = {
81688,
},
["Cornépine"] = {
81691,
},
["Guerrier gueule-de-dragon libéré ou tué"] = {
81692,
},
["Chaman gueule-de-dragon libéré ou tué"] = {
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
["Archange"] = {
81700,
84594,
197862,
},
["Solution de tannage"] = {
81702,
81704,
},
["Tanning Solution Periodic Trigger"] = {
81703,
},
["Entaille au cuir chevelu"] = {
81705,
},
["Rage venimeuse"] = {
81706,
},
["Dominion Portal Beam"] = {
81709,
},
["Fracture"] = {
81710,
81711,
146744,
146899,
146901,
146906,
147200,
147201,
147202,
147203,
148513,
148514,
163208,
163209,
163214,
170892,
170893,
170894,
191435,
193505,
197214,
197619,
198752,
198891,
216170,
225919,
225921,
227202,
263642,
370763,
385331,
398447,
398448,
398449,
398450,
398451,
400381,
417447,
427361,
451385,
451386,
457531,
467283,
469965,
469966,
469967,
1222337,
1222365,
1241833,
1241837,
1241856,
1241908,
1241940,
1241999,
1242224,
1242257,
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
["Dépravation"] = {
81713,
},
["Lunettes de soleil tueuses bio-optiques renforcées"] = {
81714,
},
["Lunettes de soleil tueuses bio-optiques spécialisées"] = {
81715,
},
["Lunettes de soleil tueuses bio-optiques mortelles"] = {
81716,
},
["Generic Quest Invisibility 14"] = {
81717,
86877,
},
["Lunettes de soleil tueuses bio-optiques énergisées"] = {
81720,
},
["Lunettes de soleil tueuses bio-optiques agiles"] = {
81722,
},
["Lunettes de soleil tueuses bio-optiques de camouflage"] = {
81724,
},
["Lunettes de soleil tueuses bio-optiques légères"] = {
81725,
},
["Generic Quest Invisibility Detection 14"] = {
81742,
},
["Doublerum: Apply Phase Aura with Boom"] = {
81743,
},
["Horde"] = {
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
["Alliance"] = {
81748,
193863,
195843,
227577,
244529,
273398,
285860,
},
["Expiation"] = {
81749,
81751,
94472,
194384,
195178,
292010,
292011,
331836,
346703,
451513,
451577,
451769,
},
["Dominion Portal Trigger"] = {
81752,
},
["Sang versé du Dieu très ancien"] = {
81757,
81761,
81771,
},
["Corde cosmétique"] = {
81759,
},
["Flamboiement de la lanterne"] = {
81767,
},
["Worgen Combat Transform FX"] = {
81768,
108142,
},
["Bruit blanc"] = {
81769,
},
["Pierre de tonnerre"] = {
81770,
},
["Heures supplémentaires"] = {
81772,
},
["Finale Explosion"] = {
81774,
},
["Morsure corrompue"] = {
81775,
81777,
102224,
102226,
260147,
},
["Déverrouillage du Garde d'Ilgalar"] = {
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
["Pour Gilnéas !"] = {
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
["Charge fracassante"] = {
81801,
81816,
81828,
265566,
368032,
368034,
368048,
368060,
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
["Invocation d'un char de siège de la compagnie Bravo"] = {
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
["Corruption : Maladie"] = {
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
["Faire face à une direction aléatoire"] = {
81834,
1261762,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 10"] = {
81835,
},
["Corruption : accélérée"] = {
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
["Enchaînement de Corne-de-Mer"] = {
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
},
["The Final Voyage of the Brashtide: Summon Wind Rider"] = {
81883,
},
["Final Voyage of the Brashtide: Explosives Impact"] = {
81885,
},
["Lancer de grenades à main"] = {
81886,
},
["Retour à Baie-du-Butin"] = {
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
["Seat 2"] = {
81927,
236859,
},
["Force Cast Seat 2"] = {
81928,
},
["Lunette gnome à rayons-X"] = {
81932,
84428,
},
["Détecteur de menace R19"] = {
81933,
84408,
},
["Kit de suppression de cran de sécurité"] = {
81934,
84410,
},
["Destructeur de monde personnel"] = {
81937,
84412,
},
["Fureur des cieux"] = {
81939,
81940,
81941,
81942,
},
["Déplacement vaudou"] = {
81944,
},
["Traquenard étourdissant"] = {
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
["Invocation de Sombrembrase"] = {
81953,
82097,
},
["Bouclier de terre corrompu"] = {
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
["Corde 1"] = {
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
["Corde 2"] = {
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
["Confrontation"] = {
82010,
82086,
},
["Haute classe"] = {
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
["Juju vaudou"] = {
82028,
},
["Appel de Stalvan"] = {
82029,
},
["Gangreragamanie"] = {
82033,
},
["Éclate-échine"] = {
82036,
82040,
},
["Something that Burns: Summon Magmatooth"] = {
82043,
},
["Totem de feu de Minelor"] = {
82044,
},
["Catapulte terrestre"] = {
82046,
82261,
},
["Vertex Color Black (100%)"] = {
82047,
},
["Heurtoir de Mor'ghor"] = {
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
["Invocation de La Tremblotte"] = {
82056,
},
["Summon Guillotine"] = {
82057,
},
["Ampoule de Harris"] = {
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
["Appel de Sombrembrase"] = {
82066,
},
["Darkblaze Transform"] = {
82067,
},
["Sombrembrase"] = {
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
["Pilier enflammé de la mort"] = {
82119,
},
["Shadra Taunt Aura"] = {
82121,
},
["Taunt Pulse"] = {
82122,
},
["Corruption : Malformation"] = {
82125,
82167,
},
["Appel à l'aide"] = {
82137,
158590,
173233,
235310,
249306,
},
["Invocation de l'implorateur de la terre Torunscar"] = {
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
["Ancré"] = {
82166,
262924,
262925,
262930,
269509,
269649,
274885,
336153,
336154,
},
["Prière de la déesse de la lune"] = {
82169,
88813,
1270773,
},
["Corruption : absolue"] = {
82170,
82193,
},
["Réponse d'Elune"] = {
82171,
},
["Elune's Response Effect"] = {
82172,
},
["Compagnon mécanique démilitarisé"] = {
82173,
84413,
},
["Flaming Flask"] = {
82178,
},
["Injecteur de soins rachidien"] = {
82184,
82200,
},
["Siffle-mana Z50"] = {
82186,
},
["Invocation d'un hanneton"] = {
82188,
82190,
},
["Nuage d'encens apaisant"] = {
82194,
},
["Hurlement des ténèbres"] = {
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
["Piqué tranchant"] = {
82202,
391308,
},
["Ingénieur subalterne"] = {
82204,
},
["Boulons explosifs"] = {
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
["Téléportation au camp rebelle"] = {
82223,
},
["Frappe d'Ogrelame"] = {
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
["Update Phase Shift"] = {
82238,
134715,
384178,
1216840,
},
["Chapter III Phase Shift Aura"] = {
82239,
},
["Camera Transform - Vashj'ir - Naz'jar vs Submarine"] = {
82251,
},
["Frapper le cristal de résonance"] = {
82260,
},
["Asphyxier la Tremblote"] = {
82262,
},
["Ames mêlées"] = {
82263,
},
["Duskwood - Choked By Sven"] = {
82266,
},
["Invocation d'Emerine"] = {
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
["Stase élémentaire"] = {
82285,
},
["Cry For The Moon - Regain Quest Invis Detection"] = {
82286,
},
["Refroidi"] = {
82287,
141371,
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
["Tir à la catapulte"] = {
82294,
124017,
243874,
},
["Flying Drake Death"] = {
82295,
},
["Force Garrosh Cue 02"] = {
82296,
},
["Pierre de tonnerre explosive"] = {
82297,
},
["Keep Them off the Front: Fire Catapult - NPC A"] = {
82298,
},
["Suppuration du sang"] = {
82299,
82337,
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
["Sang purulent"] = {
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
["Fusion des points de vie"] = {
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
["Satisfaction"] = {
82357,
230102,
230103,
230104,
230105,
1276012,
},
["Generic Quest Invisibility 6"] = {
82358,
},
["Deactivated"] = {
82360,
},
["Choc de givre"] = {
82376,
222282,
},
["Fangeux"] = {
82383,
1287579,
},
["Arrêt cardiaque"] = {
82393,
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
["Aimanté !"] = {
82403,
},
["See Raptor: Teleport Out Master"] = {
82404,
},
["Cosmetic - Chain Lightning (single)(long pre-cast)"] = {
82405,
},
["Bouclier inversé"] = {
82406,
},
["Choc douloureux"] = {
82407,
},
["Rayon débilitant"] = {
82411,
324744,
346257,
},
["Créations assombries"] = {
82414,
82433,
},
["Onde atténuante"] = {
82415,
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
["Site de fouilles de la Ligue des explorateurs : vol en taxi"] = {
82504,
},
["Cinquante coups de fouet"] = {
82506,
},
["Explosion de Cho"] = {
82518,
86028,
},
["Cinq coups de fouet"] = {
82522,
},
["Déflagration de Gall"] = {
82523,
86029,
},
["Fureur de Cho'gall"] = {
82524,
86027,
},
["Cosmetic - Earth Channel (Omni w/World effects)"] = {
82526,
},
["Submarine Bubbles Sideways"] = {
82527,
},
["Explosion pétrifiante"] = {
82528,
82534,
},
["Rayon oculaire"] = {
82529,
},
["Affronter un personnage-joueur aléatoire"] = {
82530,
82532,
136393,
140764,
140772,
141064,
},
["Linceul de ténèbres"] = {
82531,
92754,
92787,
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
["Gardien de guerre"] = {
82537,
},
["OLD_Kill Command"] = {
82538,
},
["Fétiche de Maywiki"] = {
82540,
},
["Impunité du Crépuscule"] = {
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
["Ralentir"] = {
82562,
126159,
333108,
333109,
},
["Découper la viande"] = {
82563,
167133,
442615,
1226037,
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
["Invocation d'un véhicule drake de pierre"] = {
82586,
90287,
},
["Bombes fumigènes asphyxiantes"] = {
82589,
},
["Forcecast Summon Drakes"] = {
82590,
},
["Cancel Bravo Company Field Kit"] = {
82591,
82592,
},
["Mauvaises manières"] = {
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
["Biplan de la Ligue des explorateurs"] = {
82609,
},
["Ruée du huran"] = {
82610,
},
["Frappe vengeresse"] = {
82611,
1307281,
},
["Orc Carrying Hay Bail"] = {
82612,
},
["Bailing Hay"] = {
82614,
},
["Frappe focalisée"] = {
82615,
245331,
265371,
472047,
},
["Frappes focalisées"] = {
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
["Peste des âges"] = {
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
["Bouclier plasma de masse"] = {
82626,
84427,
},
["Forcecast Despawn Trigger"] = {
82628,
},
["Bonus d'attaque de tour"] = {
82629,
},
["Consommer le sang du Dieu très ancien"] = {
82630,
82634,
82659,
},
["Égide de flamme"] = {
82631,
},
["Bond incendiaire"] = {
82635,
},
["Levée de flammes"] = {
82636,
82639,
82643,
163284,
282037,
},
["Sauranok is Visible"] = {
82638,
},
["Limon enflammé"] = {
82644,
94730,
},
["Petit dragon en élémentium"] = {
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
["Sang ardent"] = {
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
["Imprégné de flamme"] = {
82663,
413977,
},
["Cœur de glace"] = {
82665,
82667,
299818,
356364,
1247799,
},
["Pointe de bouclier à lames"] = {
82671,
},
["Téléportation avec erreur"] = {
82674,
1220498,
},
["Teleport (DND)"] = {
82677,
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
["Saisie et projection"] = {
82704,
},
["Mixture de Pépin"] = {
82705,
91106,
},
["Profondément endormi"] = {
82706,
169668,
},
["Placeholder's Teleport Start"] = {
82709,
128799,
301011,
301062,
},
["Calot de limon"] = {
82710,
},
["Fuir dans les ombres"] = {
82715,
},
["Apparition d'aqualins"] = {
82718,
},
["Spawn Waterling"] = {
82719,
},
["Reverse Cast Ride Vehicle (HC) on Demon Creator"] = {
82721,
203470,
},
["Œil du cyclone"] = {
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
211127,
224019,
295919,
296393,
300498,
300499,
376129,
381708,
394938,
420610,
1323050,
},
["Mitraille du Crépuscule"] = {
82725,
82743,
},
["Twilight Strafe Master"] = {
82727,
},
["Souffle de flamme du Crépuscule"] = {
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
["Langue brûlée"] = {
82744,
},
["Glaciation"] = {
82746,
92548,
388316,
388379,
388381,
388459,
391804,
1247798,
},
["La hache de la fracture terrestre"] = {
82747,
},
["Sérum de tourment"] = {
82750,
93585,
277111,
},
["Hydrolance"] = {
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
["Rituel de carnage"] = {
82753,
93587,
},
["Sangsues vicieuses"] = {
82754,
},
["Invocation de sangsues vicieuses"] = {
82757,
},
["Twilight Flame Breath Timer, Short"] = {
82758,
},
["Mixture de la rage contenue"] = {
82759,
},
["Saut de Léviathan"] = {
82761,
},
["Peste infectieuse"] = {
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
["Gelé"] = {
82772,
125234,
129091,
129092,
129148,
149939,
150464,
150465,
150466,
151107,
154817,
165266,
174050,
174955,
184641,
184799,
187776,
196314,
200354,
202037,
219812,
222538,
236666,
245530,
251709,
283375,
295807,
298018,
305781,
335952,
353116,
374005,
374118,
374886,
374986,
},
["Flight Start Yell Trigger"] = {
82773,
},
["Illustre grand maître ingénieur"] = {
82775,
},
["Sautez sur les drakes !"] = {
82776,
82779,
93807,
93808,
},
["Torrent de flamme"] = {
82777,
88558,
100794,
100795,
},
["Reverse Cast Ride Vehicle, Seat 2"] = {
82778,
106617,
319954,
},
["Recover the Fallen: Loot FX"] = {
82781,
},
["Drôle de sensation"] = {
82783,
},
["Buveur accompli"] = {
82784,
},
["Caoutchouteux"] = {
82785,
},
["Naz'jar's Beam 01"] = {
82787,
},
["Déguisement de plante astucieux"] = {
82788,
},
["Mouth Tunnel"] = {
82790,
},
["Appel de crocilisque"] = {
82791,
},
["Fourche de feu"] = {
82794,
277113,
},
["Grièvement brûlé"] = {
82795,
},
["Griffe-faux"] = {
82796,
},
["Morsure bondissante"] = {
82797,
98701,
248471,
},
["Coup d'œil"] = {
82798,
},
["Phéromones de Murloc puissantes"] = {
82799,
},
["Pioche de contremaître"] = {
82801,
},
["Rafale flagellante"] = {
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
["Escorte du prince"] = {
82806,
},
["Splendeur"] = {
82807,
82808,
},
["Anduin dans la salle du trône"] = {
82809,
},
["Spore sauvage"] = {
82810,
},
["Rêves corrompus"] = {
82811,
},
["Dépit ardent"] = {
82813,
},
["Wind-devil Escort Credit"] = {
82814,
},
["Représailles glaciales"] = {
82817,
},
["Face Away From Current Target"] = {
82818,
},
["Face Away From Me"] = {
82819,
},
["Champ d'invisibilité"] = {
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
["Poussière asphyxiante"] = {
82829,
192799,
192800,
},
["Coup défonçant"] = {
82830,
},
["Dust Explosion State"] = {
82831,
},
["Toxicologie"] = {
82832,
82833,
},
["Sand Vortex (Double w/ Offset)"] = {
82835,
},
["Vulnérable"] = {
82840,
118676,
124802,
179512,
229495,
238247,
286004,
286186,
307197,
373702,
373705,
1253045,
1289510,
1292190,
},
["Ride Rocket Rescue Balloon"] = {
82842,
},
["Uldum Lightning Storm Cloud (Large)"] = {
82843,
},
["Tir toxique"] = {
82844,
},
["The Axe of Earthly Sundering: Axe Return"] = {
82845,
},
["Visions d'Agamaggon"] = {
82846,
},
["Cosmetic - Target Impact Emote - Point (Animation Only)"] = {
82849,
},
["Concentration enflammée"] = {
82850,
401381,
410789,
410791,
},
["One With the Ground: Summon Ground Vehicle"] = {
82852,
},
["Le lien terrestre"] = {
82853,
},
["Interruption du champ"] = {
82854,
},
["Éblouissant"] = {
82855,
},
["Bond du feu d'enfer"] = {
82856,
82857,
87645,
87647,
87650,
87653,
},
["Ruée du feu d'enfer"] = {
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
["Transformation d’élémentaire d’air"] = {
82865,
},
["Naissance de revenant"] = {
82866,
85981,
},
["Piège du Crépuscule"] = {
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
["Barrage de la faille"] = {
82878,
},
["Attaques de mêlée de Chimaeron"] = {
82879,
},
["Shadowflame State"] = {
82880,
},
["Brèche"] = {
82881,
203952,
203954,
274570,
274571,
319818,
390362,
},
["Godfrey's Glasses"] = {
82888,
},
["Mortalité"] = {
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
["Téléportation sous le tourbillonnement"] = {
82903,
},
["Techniques de Chimaeron"] = {
82904,
},
["Summon Vashj'ir Whirlpool Vehicle Trigger"] = {
82905,
},
["Caustic Slime Missile"] = {
82913,
},
["Sang suppurant"] = {
82914,
},
["Téléportation 2"] = {
82916,
},
["Respect for the Fallen: Loot FX - Delgren the Purifier"] = {
82917,
},
["Corruption vaporisée"] = {
82919,
},
["Bombardement"] = {
82921,
106729,
106866,
106885,
116633,
119512,
119798,
120199,
120200,
120202,
120559,
126824,
126826,
126827,
126828,
126829,
126830,
126831,
126837,
129244,
129612,
133556,
133557,
147088,
147122,
147131,
147132,
147133,
147135,
147138,
147139,
147140,
148301,
148302,
148310,
148311,
156640,
156641,
156657,
156659,
156660,
156821,
165855,
165857,
165858,
171876,
171879,
178103,
180282,
180285,
180358,
180359,
184281,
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
251624,
254996,
262521,
262548,
265918,
265919,
265921,
265922,
265925,
265926,
265930,
267271,
267447,
269144,
275471,
275588,
275591,
275592,
275656,
275657,
275658,
275663,
275664,
275668,
275669,
279616,
279617,
280631,
284724,
284726,
285826,
285827,
285828,
286279,
286281,
286292,
286299,
286300,
286329,
286360,
286362,
286383,
286384,
286385,
289779,
290030,
290233,
290236,
290237,
290239,
327757,
327760,
327763,
327764,
327789,
355167,
355173,
356200,
378880,
386875,
404443,
405804,
412156,
412165,
412169,
412178,
412181,
412182,
412251,
430222,
430228,
468131,
468135,
468136,
473714,
1288342,
1288347,
1288348,
1296949,
1296951,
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
["Gelée caustique"] = {
82935,
244838,
244849,
301352,
301393,
301406,
301869,
},
["A Little Oomph: Cauldron Projectile"] = {
82936,
},
["Piraterie"] = {
82942,
},
["Cosmetic Ice Block"] = {
82950,
},
["AoBB: Drunken Singing Worgen Pirate"] = {
82951,
},
["Ressorts"] = {
82952,
},
["Encre d'Ozumat"] = {
82953,
},
["Summon Visual"] = {
82954,
93318,
341718,
341729,
},
["Invocation du traqueur des fonds Azjentus"] = {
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
["Déflagration électrique"] = {
82973,
289153,
460847,
460863,
460873,
},
["La fenêtre se brise"] = {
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
["Arme pathogène"] = {
83011,
},
["Attente de la bataille"] = {
83020,
83022,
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
["Explosion du nuage"] = {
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
["Disperser"] = {
83078,
83087,
88097,
88098,
88100,
88101,
123610,
129042,
129043,
233261,
237127,
237129,
237131,
270322,
326890,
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
["Peau visqueuse"] = {
83088,
},
["Moonfire Spam"] = {
83091,
},
["Earth Burrow"] = {
83095,
118646,
},
["Bâtonnet d'éclair"] = {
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
},
["Cancel Mod Aura Vision"] = {
83102,
85559,
131366,
},
["Latent Disease: Summon Plague Tangle"] = {
83105,
},
["Grenade"] = {
83108,
135592,
273918,
273919,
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
["Mauvaises intentions"] = {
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
["Lancer de mines"] = {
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
["Enchaînement de tranchegorge"] = {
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
["Absorption des orages"] = {
83151,
},
["Forsaken Trooper (Female, Human 01)"] = {
83152,
},
["Vitesse de nage 65"] = {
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
["Violence de la tempête"] = {
83170,
83406,
83414,
83446,
84512,
84616,
188212,
},
["Piège mystique"] = {
83171,
83644,
},
["Trouver un renard blanche-queue"] = {
83172,
},
["Réanimation de Réprouvés"] = {
83173,
83993,
84143,
84197,
85197,
85411,
85950,
274625,
},
["Find Whitetail Fox Aura"] = {
83174,
},
["Dérobade"] = {
83175,
177586,
177958,
248724,
250247,
260619,
262090,
265543,
292042,
310175,
330722,
365210,
423472,
431003,
460523,
1223432,
1303864,
},
["Placer le baril de Dithers"] = {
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
["Charge vers la fenêtre"] = {
83240,
83653,
},
["Saut vers le sol"] = {
83241,
83652,
162742,
},
["Appel du familier 2"] = {
83242,
},
["Appel du familier 3"] = {
83243,
},
["Appel du familier 4"] = {
83244,
},
["Appel du familier 5"] = {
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
["Rude impact"] = {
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
["Totem de feu"] = {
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
["Hurlement de dimeurtrodon"] = {
83367,
224933,
},
["Throw Visual"] = {
83371,
},
["Totem de terre"] = {
83373,
120218,
},
["Totem d'eau"] = {
83374,
97499,
120214,
},
["Totem d'air"] = {
83375,
120219,
},
["Seat 3"] = {
83376,
236860,
},
["Force Cast Seat 3"] = {
83377,
},
["Seat 4"] = {
83379,
236861,
},
["Force Cast Seat 4"] = {
83380,
},
["Event à vapeur"] = {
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
["Lier la volonté"] = {
83432,
84246,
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
["Libérer un dragon"] = {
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
["Escorte de Zen'Kiki"] = {
83456,
83819,
},
["Pas de coût en mana, régénération de mana"] = {
83458,
},
["Étreinte enchevêtrée"] = {
83463,
159068,
169632,
169635,
},
["Chaînes magiques"] = {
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
["Maître des projectiles des Arcanes"] = {
83470,
},
["Vents flagellants"] = {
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
["Chaîne"] = {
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
337588,
347160,
347637,
1311852,
1311853,
1311854,
},
["Extermination"] = {
83489,
83490,
229886,
229887,
229889,
306740,
403535,
403810,
1284932,
1284934,
1286276,
},
["Appel des vents"] = {
83491,
},
["Bénédiction d’Al'Akir"] = {
83493,
},
["Taxi: Aerie Peak to Stormfeather Outpost"] = {
83496,
},
["Peau de verre"] = {
83497,
},
["Vents tournoyants"] = {
83500,
160948,
167203,
296389,
328576,
359592,
383756,
},
["Flamme éternelle"] = {
83503,
156322,
187053,
187054,
351371,
351381,
461432,
},
["Chancre d'Ozumat"] = {
83506,
83518,
83525,
83561,
83585,
83607,
83608,
83672,
},
["Puissance contre nature"] = {
83507,
299150,
299151,
},
["Pas de coût en mana"] = {
83511,
},
["Soignez-moi !"] = {
83514,
83517,
84281,
129534,
},
["Freeing Slave"] = {
83522,
},
["Brume de sinistrine"] = {
83523,
},
["Invocation de chancre d'Ozumat"] = {
83524,
83606,
},
["Sables étincelants"] = {
83567,
},
["[DND] Falling"] = {
83569,
},
["Décoction chancreuse"] = {
83573,
83575,
},
["Adhésif acide"] = {
83574,
},
["Cuisiner"] = {
83577,
146571,
146576,
},
["Liaison à la masse"] = {
83581,
116610,
139252,
194899,
204719,
},
["Summon Forsaken Bat"] = {
83584,
},
["Divagations insensées"] = {
83586,
},
["Interroger l'esclave"] = {
83588,
},
["Ascension terrestre"] = {
83593,
},
["Marche de l’ombre"] = {
83599,
},
["Forsaken Bat Aura"] = {
83600,
},
["Dilatation du temps"] = {
83601,
210339,
210345,
233296,
233297,
233298,
},
["Throw Land Mines Summon"] = {
83602,
},
["Toucher de pierre"] = {
83603,
},
["Summon Hearthglen Mustang"] = {
83604,
},
["Hennissement"] = {
83605,
},
["Poison atrophiant"] = {
83609,
381637,
392388,
},
["Human Carrying a Barrel"] = {
83610,
},
["Cécité du Néant"] = {
83611,
},
["Vents du cyclone"] = {
83612,
84092,
},
["Human Carrying a Plank"] = {
83615,
},
["Spider Slay"] = {
83621,
},
["Electro-frappe"] = {
83624,
83625,
},
["Bain de sang"] = {
83639,
83640,
90394,
90395,
90923,
90925,
113344,
186727,
186728,
197039,
335096,
461288,
473995,
474335,
1213797,
1213832,
1241226,
},
["Spider Slay Kill Credit"] = {
83642,
},
["Mousse glissante"] = {
83643,
83645,
274507,
274516,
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
["Choc enragé"] = {
83650,
},
["Kite Add Spawn Speed"] = {
83651,
},
["Poing marteau"] = {
83654,
83655,
117219,
141104,
},
["Invocation d'esprits ardents"] = {
83656,
},
["Mirenfer"] = {
83657,
},
["Summon Temple Finale Camera"] = {
83659,
},
["Evocation draconique"] = {
83660,
},
["Test Missile"] = {
83663,
},
["Souffle de Koristrasza"] = {
83664,
},
["Kte Add Visual"] = {
83665,
},
["Vérification du Porte-Froid"] = {
83674,
},
["Cue Anduin Interrogation"] = {
83679,
},
["Set Health (Random 75-100%)"] = {
83680,
},
["Fouet de flamme"] = {
83690,
170080,
171084,
470207,
},
["Assaut frénétique"] = {
83693,
107120,
107121,
125900,
125902,
134983,
146527,
146531,
146535,
146536,
236720,
236725,
279051,
279052,
279056,
279061,
340056,
391140,
},
["Prélude à Fouet de flamme"] = {
83694,
},
["Temple Finale Camera Timer"] = {
83696,
},
["Caisse trogg"] = {
83699,
},
["Phase Shift: Temple Completion"] = {
83700,
},
["Invocation de berserkers"] = {
83701,
},
["Cosmetic - Uldum Statue Anim Kit"] = {
83702,
87617,
87640,
},
["Au-dessus de l'eau"] = {
83704,
},
["Souffle de brûlure"] = {
83707,
83855,
143767,
294480,
294482,
372201,
372202,
372203,
395184,
405708,
},
["Interrogation d'Anduin"] = {
83708,
},
["Lézarde"] = {
83714,
83736,
84175,
153600,
153632,
153636,
153637,
},
["Bombe de peste"] = {
83716,
266459,
266926,
266948,
266953,
267648,
277542,
277553,
328489,
328498,
328501,
332310,
332330,
341408,
357608,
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
["Gardien d'eau"] = {
83745,
},
["Protection d'air"] = {
83746,
},
["Champitisseur"] = {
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
["Mustang d'Âtreval"] = {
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
["Fléchette de sarbacane toxique"] = {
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
289028,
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
["Trait d'air"] = {
83791,
83822,
},
["Remplir un sac de croissance-miracle verlok"] = {
83792,
},
["Armoire Invis"] = {
83793,
},
["Folie fongique"] = {
83796,
1226546,
1226571,
},
["Kirtonos Spit"] = {
83797,
},
["Éclair de terre"] = {
83799,
301888,
392530,
},
["Gargoyle Spit Aura"] = {
83800,
},
["Commugnon"] = {
83803,
},
["Bolet-collet"] = {
83804,
},
["Truffe-traînante"] = {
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
["Terre broyeuse"] = {
83824,
165314,
165346,
240634,
240636,
240653,
240688,
374238,
409258,
},
["Skitterweb Web"] = {
83826,
83827,
},
["Cow Innards Visible"] = {
83828,
},
["Loup de mer ivre"] = {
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
["Ramasser une caisse orque"] = {
83837,
83838,
},
["Louveteau de mer orc"] = {
83839,
},
["Kill Credit Sea Dog Crate"] = {
83843,
},
["End Ambush"] = {
83846,
},
["Placer la viande de basilisque"] = {
83851,
},
["North Tide's Fire"] = {
83859,
},
["Pointe de pierre"] = {
83861,
170925,
170926,
170927,
170928,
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
["Arrêter un portail"] = {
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
["Coup de tonneau"] = {
83901,
},
["Release Diseased Mutant Bush Chicken"] = {
83902,
},
["Explosion de poulet des fourrés !"] = {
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
["Pointe au cerveau"] = {
83915,
},
["Eavesdropping Credit"] = {
83916,
},
["Lancer de shuriken"] = {
83918,
114014,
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
["Lancer des bananes"] = {
83920,
},
["Lame trempêe de grog"] = {
83930,
},
["Invocation de Cui-cui junior"] = {
83932,
},
["Placer la bannière du Cercle terrestre"] = {
83934,
},
["Retour rapide"] = {
83944,
},
["Mort et vif"] = {
83950,
84559,
},
["Courrier de guilde"] = {
83951,
},
["Nimbé d’ombre"] = {
83952,
},
["Pour la justice"] = {
83953,
118483,
},
["Souffle surchauffé"] = {
83956,
},
["Flammes dansantes"] = {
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
["Banque mobile"] = {
83958,
},
["Mention honorable"] = {
83959,
83960,
},
["Agatha Broadcast"] = {
83978,
},
["Lien des Val'kyr"] = {
83979,
84204,
},
["Invocation de Trotte-ciel"] = {
83980,
},
["Summon Agatha"] = {
83982,
85152,
85870,
91768,
},
["Jus de citron vert"] = {
83983,
},
["Skystrider Exhaust Flames"] = {
83984,
},
["Projection chancreuse"] = {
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
},
["Clear Spirit Power"] = {
83987,
},
["Prévenir Agatha"] = {
83990,
},
["Glissade en diagonale"] = {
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
["Hurleruine"] = {
84012,
84992,
},
["Ténèbres impies"] = {
84013,
},
["Châtiment impie"] = {
84014,
},
["Summon Enthralled Val'kyr"] = {
84016,
84149,
84198,
},
["Vol des Val'kyrs"] = {
84017,
84691,
84692,
84693,
84695,
85073,
85074,
},
["Bouclier d'air"] = {
84018,
},
["Generic Quest Invisibility 13"] = {
84020,
},
["Levez-vous !"] = {
84022,
113143,
113144,
136602,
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
["Perce-échine"] = {
84031,
96099,
},
["Samuelson Unmasked"] = {
84033,
},
["Update Zone Auras and Phase Shift (Demon Creator)"] = {
84034,
},
["Fonte de l'obsidium"] = {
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
["Bouclier du Crépuscule"] = {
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
["Explosion de pointes de pierre"] = {
84064,
},
["Summon Fenris Camera"] = {
84068,
},
["Invocation de Therazane"] = {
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
["Lancer un couteau"] = {
84088,
},
["Seat 02"] = {
84090,
84091,
90791,
90792,
91658,
91659,
},
["Forcecast Teleport"] = {
84093,
},
["Sang des worgens"] = {
84094,
84095,
84096,
84097,
84098,
84099,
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
["Venin paralysant"] = {
84125,
88876,
243568,
401338,
447456,
447532,
447533,
447539,
449942,
},
["Appel d'un scorpide"] = {
84126,
89424,
},
["Invocation des acteurs de Lordaeron"] = {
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
["Marchandises projetées"] = {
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
["Fil du rasoir"] = {
84146,
198313,
1253053,
},
["Fusil irradié"] = {
84148,
},
["Résidu toxique"] = {
84150,
305245,
305720,
371002,
},
["Gémissement de la sirène"] = {
84152,
},
["Petrified Delicacies Complete Trigger"] = {
84153,
},
["Appel aux armes"] = {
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
["Drake tombé"] = {
84160,
},
["Capture d'énergie"] = {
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
},
["Invocation de totem déchargé"] = {
84169,
},
["Depleted Totem Credit"] = {
84170,
},
["Troupier réprouvé"] = {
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
["Tuez-moi"] = {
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
["Suite de Marchands"] = {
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
["Glyphe de déviation"] = {
84210,
84212,
},
["The Reckoning: Summon Camera"] = {
84211,
},
["Ingéniosité gnome"] = {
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
["Lien d'esprit farouche"] = {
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
["Brise-tête"] = {
84256,
277112,
407284,
407285,
},
["The Reckoning: Cancel Phase and Teleport"] = {
84257,
},
["The Reckoning: Summon Your Doppelganger"] = {
84258,
},
["Griffe rampante"] = {
84263,
92137,
},
["Baril de poudre"] = {
84265,
196318,
196321,
196322,
205236,
205237,
205238,
205239,
205291,
388319,
1298916,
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
["Entaille du Fléau"] = {
84282,
418225,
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
["Invocation d'un pygmée"] = {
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
["Auto-hébétement"] = {
84296,
87691,
},
["Mèche allumée"] = {
84299,
137481,
450716,
453207,
465559,
1218010,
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
["Trempé comme une soupe"] = {
84305,
},
["Mouillé"] = {
84306,
},
["Sombre résurrection"] = {
84307,
332697,
332830,
333031,
1252852,
},
["The Good People of Hearthglen: Vant Credit"] = {
84312,
},
["Harrison Throw Staff"] = {
84602,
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
["Sacrifice ardent"] = {
84327,
147422,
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
["Forme gangrenée"] = {
84331,
},
["Metamorphosis Visual"] = {
84332,
},
["Invocation du Cognepeur"] = {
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
["Paquet explosif d'hydroglycérine volatile"] = {
84340,
84409,
},
["Eject Self"] = {
84341,
},
["Plumerang"] = {
84342,
84421,
140736,
225762,
},
["Rayon à Relations"] = {
84343,
},
["Projecteur holographique"] = {
84349,
253416,
253435,
},
["Bourdonnement agaçant"] = {
84350,
},
["Barbecue gobelin"] = {
84351,
84352,
84429,
},
["Très satisfait"] = {
84354,
},
["Stone Visual"] = {
84355,
},
["Create Portal (Blue Portal)"] = {
84358,
},
["Portail bleu"] = {
84359,
},
["Chevaucher Foudrebec"] = {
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
["Téléportation - bastion de Baradin"] = {
84367,
},
["Entraves arcaniques"] = {
84368,
210603,
399025,
452448,
452451,
},
["Invocation d’une pile d’or"] = {
84369,
},
["Zeppy Cosmetic"] = {
84371,
},
["Flammes crépitantes"] = {
84372,
128880,
219832,
},
["Invocation d’un baril et de flammes"] = {
84373,
},
["Summon Water Elementals"] = {
84374,
},
["Encensoir sacré"] = {
84375,
},
["Water Explosion"] = {
84376,
},
["Uther's Blessing: Area Aura"] = {
84377,
},
["Bénédiction d'Uther"] = {
84378,
85752,
},
["Collect Forsaken Insignia"] = {
84379,
},
["Téléportation - Forgeresse"] = {
84380,
},
["Téléportation - Veille des Gardiens"] = {
84381,
},
["Téléportation - Garnison du Cuirassé"] = {
84382,
},
["Téléportation - Flèche Est"] = {
84383,
},
["Téléportation - Flèche Sud"] = {
84384,
},
["Téléportation - Flèche Ouest"] = {
84385,
},
["Halo d'Ophelia"] = {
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
["Poignée de boulons en obsidium"] = {
84403,
},
["Lunettes authentiques d'ingénieur subalterne"] = {
84406,
},
["Fusil à culasse surpuissant"] = {
84411,
},
["Boîte d'appâts du maître des leurres"] = {
84415,
},
["Boîte à outils en élémentium"] = {
84416,
},
["Badine de foudre volatile"] = {
84417,
},
["Pique-gorge finement réglé"] = {
84420,
},
["Assassin en carton"] = {
84425,
94548,
},
["Gangresouffle"] = {
84426,
84466,
},
["Appât rotatif chauffé"] = {
84430,
95244,
},
["Découpe-poulet surpuissant"] = {
84431,
},
["Décompresseur 5000"] = {
84432,
},
["Launch Quest"] = {
84437,
85968,
86592,
87965,
93079,
93217,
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
279850,
279851,
285147,
285251,
285782,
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
["Barrière cristalline"] = {
84445,
},
["Création de la hampe des étoiles"] = {
84446,
},
["Lash to the Mash"] = {
84447,
},
["Souffle incendiaire"] = {
84448,
99384,
196621,
305978,
313973,
316704,
316875,
369799,
371017,
402048,
402049,
402050,
402051,
407393,
412556,
417312,
418680,
},
["Summon Provincial Minuteman 1 (Pet)"] = {
84452,
},
["General Trigger 1 on Rocks"] = {
84453,
},
["Reflux sanglant"] = {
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
["Entraînement au combat"] = {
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
["Portail vers le Maelström"] = {
84463,
84464,
},
["Jeter la bombe"] = {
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
["Milice de fermiers"] = {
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
["Gravillon"] = {
84492,
},
["Vague cristalline"] = {
84493,
},
["General Trigger 4 to Current Target"] = {
84494,
},
["Souillure gangrenée"] = {
84497,
84498,
180893,
},
["The Depravity of the Forsaken: Summon Val'kyr 2"] = {
84503,
},
["Forcecast Trapcap"] = {
84508,
},
["Mortellement blessé"] = {
84511,
93469,
130855,
183989,
247540,
},
["Teleport to Deepholm"] = {
84513,
84515,
},
["Tonneau de bière explosive"] = {
84514,
84516,
84517,
},
["Fracas de foudre"] = {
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
["Instabilité électrique"] = {
84526,
84527,
84529,
},
["Frénésie de bière"] = {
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
["Fanatisme"] = {
84535,
269262,
269267,
270596,
278615,
278982,
278989,
284459,
1237886,
},
["Adhérence statique"] = {
84545,
87618,
87619,
171094,
171098,
210927,
211062,
211400,
351960,
390286,
390335,
390338,
390437,
390438,
390450,
394391,
394406,
396004,
412610,
412611,
412612,
415214,
},
["Ride Orc Demolisher"] = {
84549,
84569,
},
["Déplétion"] = {
84550,
146360,
},
["Lying Wounded 1"] = {
84557,
},
["Lying Wounded 2"] = {
84558,
},
["Du sang dans l'eau"] = {
84563,
128014,
142212,
},
["Barrière de lames"] = {
84567,
103419,
149661,
149664,
149696,
},
["Phase-Twist"] = {
84568,
},
["Abandonner le démolisseur"] = {
84573,
},
["Courant-jet"] = {
84576,
84577,
84578,
84610,
89771,
90675,
90676,
390949,
390956,
390995,
391000,
391001,
405103,
405113,
405125,
462817,
462820,
465947,
465948,
465949,
},
["Vents de déviation"] = {
84589,
},
["[DND] Branching Death"] = {
84592,
},
["Éruption de tempête"] = {
84596,
84603,
88055,
88056,
136498,
201845,
201846,
275336,
276726,
386694,
387261,
387269,
387333,
388691,
388762,
396158,
399054,
404238,
427518,
447996,
456045,
456046,
456047,
456048,
456049,
466486,
},
["Secoué"] = {
84597,
91222,
128055,
141200,
141201,
397705,
},
["Summon Harrison 01"] = {
84600,
},
["Defender Control Bonus"] = {
84606,
},
["Bastion de défense"] = {
84608,
199128,
},
["Salve d'éclairs d'eau"] = {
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
["Tempête de grésil"] = {
84644,
86367,
1286760,
1286762,
1286763,
1286769,
1286788,
1286949,
1287414,
},
["Frisson du vent"] = {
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
["Sentinelle de Féralas"] = {
84657,
},
["Brave de Librevent"] = {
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
["Impact de la foudre"] = {
84701,
111544,
},
["Blue Glow"] = {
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
["Présence de Cénarius"] = {
84708,
86464,
},
["Potion toxique"] = {
84713,
114873,
},
["Contrôle de la tête de pont"] = {
84719,
84720,
},
["Distorsion de phase"] = {
84737,
84838,
},
["Blue Glow Base"] = {
84744,
},
["Staff to Watcher Beam Backup"] = {
84750,
},
["Raptor fossilisé"] = {
84751,
90619,
},
["Jeune raptor fossilisé"] = {
84752,
89693,
},
["Quest Invisibility 10"] = {
84753,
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
["Appareil de communication réprouvé"] = {
84793,
},
["Hanap nain 2"] = {
84796,
},
["Fléchette de sarbacane paralysante"] = {
84799,
},
["Augh"] = {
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
["Maîtrise du bouclier"] = {
84827,
169688,
184927,
},
["Démantèlement"] = {
84832,
194349,
207777,
237243,
248566,
248593,
248594,
248595,
251834,
359282,
386488,
386490,
390515,
1245653,
},
["Frappe de lames"] = {
84834,
},
["Incoming Artillery"] = {
84841,
},
["Lame de l'âme"] = {
84849,
84850,
},
["Sombre bassin"] = {
84853,
},
["Ombres affamées"] = {
84856,
84859,
103021,
103023,
},
["Brise-pierre"] = {
84857,
405075,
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
["Barrage d'artillerie"] = {
84858,
84864,
},
["Tentacle Ground Burst Effects"] = {
84860,
},
["Tentacle of Isorath Transform"] = {
84861,
},
["Trait doré"] = {
84869,
},
["Start Quest: Master Sergeant Zaren"] = {
84870,
},
["Vautré"] = {
84873,
},
["Generic Quest Invisibility 1 (Vehicle)"] = {
84877,
},
["Proto-rayon"] = {
84878,
},
["Perd la boule"] = {
84881,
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
["Sombre mutilation"] = {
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
["Putréfier"] = {
84900,
390220,
1244030,
1247378,
1255821,
1270443,
1270475,
1277016,
},
["Compagnons de voyage"] = {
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
["Lame de chasse de Joseph"] = {
84910,
},
["Lava Seed"] = {
84911,
},
["Plume de lave"] = {
84912,
166516,
166518,
166519,
},
["Graine de lave"] = {
84913,
},
["Glace liquide"] = {
84914,
84915,
84917,
},
["Aura cryogénique"] = {
84918,
},
["Seat 03"] = {
84920,
84921,
90794,
90795,
91660,
91661,
},
["Artéfacts shu'halo"] = {
84925,
},
["Seat 01"] = {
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
["Broiement gravitationnel"] = {
84948,
84952,
314054,
315576,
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
["Appel du ciel"] = {
84956,
90750,
90755,
},
["Generic Quest Invisibility 19"] = {
84957,
},
["Apaisé"] = {
84958,
340488,
},
["Amidst Death, Life: Flower Aura"] = {
84961,
},
["Inquisition"] = {
84963,
111341,
200439,
202527,
204239,
207028,
219697,
},
["Graine de Rayne"] = {
84964,
},
["Sillage"] = {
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
236457,
255809,
298705,
301180,
301190,
301428,
302036,
305085,
309840,
309841,
309842,
315626,
315637,
322893,
388569,
415041,
441257,
1254359,
1285641,
1285646,
1285779,
},
["Appel de la victoire"] = {
84966,
92224,
99713,
99740,
102434,
105133,
126679,
},
["Appel de la domination"] = {
84968,
92225,
99712,
99741,
102437,
105134,
126683,
339536,
364359,
364731,
365592,
},
["Appel de la conquête"] = {
84969,
92226,
99711,
99739,
102441,
105132,
126690,
},
["Overcharge Effect"] = {
84972,
},
["Déployer le mode de siège"] = {
84974,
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
["Tempêtes conjuguées"] = {
84982,
84983,
84986,
84987,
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
["Transformation de Rayne"] = {
84995,
},
["Marqueur de raid 1"] = {
84996,
},
["Marqueur de raid 2"] = {
84997,
},
["Marqueur de raid 3"] = {
84998,
},
["Marqueur de raid 4"] = {
84999,
},
["Marqueur de raid 5"] = {
85000,
},
["Huile d'aconit"] = {
85003,
},
["Vague de conquête"] = {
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
["Vague de domination"] = {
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
["Vague de victoire"] = {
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
["Téléportation vers Vashj'ir"] = {
85040,
},
["Grand croisé"] = {
85043,
85416,
},
["Harrison's Rope Beam"] = {
85051,
},
["Thunderbrew's Hard Ale Grow"] = {
85070,
},
["Ombres tissées"] = {
85072,
},
["Generic Quest Invisibility 3 (Vehicle)"] = {
85076,
},
["Quitter le mode siège"] = {
85078,
},
["General Trigger 02"] = {
85081,
},
["Trombe hurlante"] = {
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
["Canon de siège"] = {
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
},
["Déguisement de sectateur de la mort"] = {
85141,
},
["Summon Watcher Mount Bunny MAIN"] = {
85142,
},
["Recueillir un échantillon liquide"] = {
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
["Défense de choc"] = {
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
["Etincelles de la forge"] = {
85185,
},
["Ping Ramkahen Infantry"] = {
85187,
},
["Mouvement de l'infanterie de Ramkahen"] = {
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
["Transformation d'Ashbury"] = {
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
["Lumière de l’aube"] = {
85222,
185984,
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
["Mouvement des archers de Ramkahen"] = {
85226,
},
["Radiance du soleil"] = {
85227,
90113,
92728,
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
["Haleine fétide"] = {
85234,
183051,
397401,
},
["Pourriture du cadavre"] = {
85236,
331651,
},
["Impact de transfert"] = {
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
["Invocation d'un essaim cliqueteur"] = {
85243,
},
["Corruption worgen"] = {
85244,
98531,
98532,
},
["Pygmée"] = {
85246,
},
["Magic Burst Impact"] = {
85249,
134651,
},
["Enterrer la lame"] = {
85252,
},
["Puanteur de pourri"] = {
85253,
85254,
},
["Verdict du templier"] = {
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
["Dévoré"] = {
85261,
134415,
150983,
180018,
236014,
236066,
245024,
250464,
},
["Enchantement de Lucan"] = {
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
["Chute de la prise"] = {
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
["Invocation de Lirastrasza"] = {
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
["Venin de Shadra"] = {
85278,
},
["Cogne-crâne à deux poings"] = {
85279,
85280,
},
["Lurk Resurrect"] = {
85281,
},
["Ride Watcher - Foot Seat"] = {
85286,
},
["Transport Phase Aura"] = {
85287,
},
["Coup déchaîné"] = {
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
["Lurk Search"] = {
85291,
85294,
86456,
86493,
413555,
413557,
413565,
},
["Vermillion Sentinel Grab State"] = {
85292,
},
["Drake Swoop"] = {
85293,
},
["Invocation d'une sentinelle de Vermillon"] = {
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
["Epreuves de la crypte"] = {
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
["Portail vers le cratère de Dalaran"] = {
85317,
},
["Portail vers le Sépulcre"] = {
85318,
},
["Summon Jump Seat"] = {
85321,
},
["Invocation de portail"] = {
85322,
111633,
114567,
162408,
189995,
199495,
199952,
203523,
217643,
258614,
298360,
318091,
323840,
323857,
389588,
400905,
421526,
421579,
1287924,
},
["Harrison's Rope Beam 02"] = {
85323,
94021,
},
["Forcecast Summon Lirastrasza"] = {
85324,
},
["Surprise de la boîte-cadeau de Landro"] = {
85325,
},
["Ping Watcher Mount"] = {
85326,
},
["Destroy Thresh'jin's Body"] = {
85327,
},
["Impact incapacitant"] = {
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
["Gravement blessé"] = {
85352,
130852,
148491,
204237,
208093,
210985,
211699,
268618,
},
["Vermillion Mender Credit"] = {
85353,
},
["Souffle de poisson-globe"] = {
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
["Transfert transdimensionnel"] = {
85361,
},
["Fureur d'Al'akir"] = {
85365,
85367,
},
["Blowdart Anim Replacement"] = {
85370,
},
["Sauver un survivant"] = {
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
["Planter la graine de rubis"] = {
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
["Flamme consumante"] = {
85401,
221093,
221269,
221270,
286541,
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
["Sang en flaque"] = {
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
["Transformation de sang en flaque"] = {
85430,
},
["Fusée de Crépuscaile"] = {
85431,
},
["Duskwing's Flare Visual"] = {
85432,
},
["Malédiction du gardien du tombeau"] = {
85434,
},
["Boîte à butin de Landro"] = {
85435,
},
["Lame pernicieuse"] = {
85436,
115024,
333376,
333387,
344230,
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
["Enchantement de Narianna"] = {
85447,
},
["Detonation Master"] = {
85450,
},
["Marche de la mort"] = {
85451,
235556,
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
["Maraude"] = {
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
["Sang figé"] = {
85477,
258525,
311145,
},
["Fusée d'artillerie"] = {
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
["Vitesse de la Lumière"] = {
85499,
252088,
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
["Mitraille de Vermillon"] = {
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
["Égide vile"] = {
85521,
},
["Land Mine Periodic"] = {
85523,
},
["Puissance des Réprouvés"] = {
85524,
280844,
416272,
},
["Appel de Lordaeron"] = {
85525,
},
["Former un portail"] = {
85528,
85529,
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
["Coup vicieux"] = {
85534,
186692,
248353,
},
["Smothering Overgrowth"] = {
85535,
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
["Portail de Hauterive à Hurlevent"] = {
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
["Invocation de Luxuriance étouffante"] = {
85551,
},
["SI:7 Drop: Summon Wildhammer Gryphon"] = {
85552,
},
["Le canon du Baron - Parachute périodique"] = {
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
["Réalité changée"] = {
85564,
291411,
},
["Summon Baron's Cannon Bunny"] = {
85565,
},
["Vents assourdissants"] = {
85573,
89136,
93166,
},
["Guérison d'ombre"] = {
85575,
85577,
176516,
},
["Vents d'affliction"] = {
85576,
89137,
93168,
},
["Vents glaçants"] = {
85578,
89135,
93163,
198348,
198484,
326787,
326788,
326795,
},
["Quest Credit: Of No Consequence"] = {
85580,
},
["Of No Consequence Dummy"] = {
85581,
},
["Explo-parachute de Gentepression"] = {
85582,
},
["Invocation d'un puits de lumière d'Argent"] = {
85590,
},
["Lueur du puits de lumière"] = {
85591,
},
["Barrage de lumière"] = {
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
["Pierre de foyer de Gidwin"] = {
85609,
},
["Corde de Fiona en main gauche"] = {
85610,
},
["Corde de Fiona en main droite"] = {
85611,
},
["Charme de chance de Fiona"] = {
85612,
},
["Huile d'arme de Gidwin"] = {
85613,
},
["Talisman de Tarenar"] = {
85614,
},
["Poupée de Pamela"] = {
85615,
},
["Bracières de Vex'tul"] = {
85616,
},
["Journal d'Argus"] = {
85617,
},
["Pierre de Rimblat"] = {
85618,
},
["Rouage de Beezil"] = {
85619,
},
["Tarot d'alchimiste"] = {
85621,
85857,
85858,
85859,
85860,
},
["Steak haché spécial de Yance"] = {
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
["Jet de lumière"] = {
85634,
},
["Force de Vex'tul"] = {
85635,
},
["Repos de l'esprit de la terre"] = {
85636,
},
["Companion Periodic Heal"] = {
85642,
},
["Lance ombreuse"] = {
85644,
85645,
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
["Flammes ombreuses"] = {
85664,
85679,
},
["Move the Mountain: Hidden Explosives Detonated"] = {
85665,
},
["Guardian Taunt"] = {
85667,
},
["Coup de pied circulaire"] = {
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
["Mot de gloire"] = {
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
["Lancer de botte"] = {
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
["Ruse du renard"] = {
85690,
},
["Communion avec les esprits"] = {
85695,
85707,
85708,
85781,
85782,
85783,
140251,
},
["Vue saphir"] = {
85697,
},
["Move the Mountain: Summon Skullcrusher the Mountain"] = {
85698,
},
["Frappe gueule-de-dragon"] = {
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
["Choking Sands Visual"] = {
85704,
},
["Puissance sacrée !"] = {
85705,
},
["Béni par le feu"] = {
85709,
},
["Béni par l'air"] = {
85711,
},
["Béni par la terre"] = {
85712,
},
["Chute céleste"] = {
85719,
87850,
124084,
},
["Signal d'attaque"] = {
85720,
},
["Popcorn"] = {
85723,
85724,
85729,
243617,
},
["Frappe à mains nues"] = {
85732,
},
["Jus nauséabond"] = {
85733,
},
["Coup de citrouille"] = {
85735,
},
["Pourri jusqu'au cœur"] = {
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
["Brume de bombe de peste"] = {
85764,
85765,
},
["TAD Tractor Beam"] = {
85771,
},
["Ride TAD"] = {
85772,
},
["Barrage gobelin"] = {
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
["Hurlement d'agonie"] = {
85780,
},
["Invocation de Heth'Jatar"] = {
85784,
},
["Parchemin runique de robustesse II"] = {
85785,
},
["Corrupteur d'âme"] = {
85788,
},
["Ame corrompue"] = {
85790,
155229,
184700,
},
["Rage de Noir-Nuage"] = {
85791,
},
["Create Scout's Journal"] = {
85796,
},
["Create Broken Spectacles"] = {
85798,
},
["Brûlure phasée"] = {
85799,
},
["DPS Caster Crit Damage Bonus"] = {
85801,
},
["Soigneur altruiste"] = {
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
["Appel du chef"] = {
85812,
85814,
85815,
},
["Generic Quest Invisibility 20"] = {
85813,
},
["GFR: Summon Beezil Linkspanner"] = {
85833,
},
["Robustesse ancestrale"] = {
85838,
85856,
},
["Companion Chat Spell"] = {
85848,
},
["Pamela's Doll - Summon"] = {
85849,
},
["Ame du Vide"] = {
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
["Choc de troglodyte"] = {
85867,
},
["Silverpine Finale Master Summon Script"] = {
85872,
85955,
},
["Flot de gratitude"] = {
85873,
},
["Sparking Console With Smoke"] = {
85875,
},
["Invocation de Verroctone"] = {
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
["Fusée d'argent"] = {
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
["Invocation d'un expert en récupération"] = {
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
["Réparations"] = {
85910,
333690,
},
["Summon Deathblade Shredder"] = {
85914,
},
["Barrage de roquettes lame-de-mort"] = {
85915,
},
["Up to the Citadel: Summon Kor'kron Squad Commander"] = {
85916,
},
["Up to the Citadel: Summon Kor'kron Assassin"] = {
85917,
},
["Défense d'un déchiqueteur"] = {
85921,
},
["Pre-Tipping Aura"] = {
85923,
},
["Silverpine Finale Master Summon Script (Godfrey+)"] = {
85924,
},
["Invocation d'Ashbury"] = {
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
["Bouclier des Val'kyr"] = {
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
["Frappe purulente"] = {
85948,
295871,
295893,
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
["Absorption fétide"] = {
86002,
},
["Inerte"] = {
86003,
86022,
276725,
314838,
319522,
392094,
392199,
392201,
392202,
392204,
398267,
401329,
404657,
},
["Encre aigue-sombre"] = {
86004,
},
["Encre du feu d'enfer"] = {
86005,
},
["Illustre grand maître scribe"] = {
86009,
},
["Météorite du Crépuscule"] = {
86013,
86014,
88518,
},
["Up to the Citadel: Cho'gall's Backhand"] = {
86032,
},
["Main de Gul’dan"] = {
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
["Déchaînement de la terre"] = {
86042,
99708,
},
["Suite de Volcans"] = {
86043,
},
["Souffle profond"] = {
86059,
125030,
353759,
357210,
362010,
362019,
367980,
386509,
405814,
406098,
406227,
406229,
406233,
406247,
408570,
408576,
409026,
409675,
413074,
433874,
449647,
459478,
459479,
1236943,
1247728,
},
["Cancel See Invis 11"] = {
86060,
},
["Up to the Citadel: Summon Cho'gall - Horde"] = {
86062,
},
["Ombres galopantes"] = {
86064,
86065,
},
["Sac à dos pour lance-flammes"] = {
86066,
158495,
},
["Decontaminate Stage 1"] = {
86075,
},
["Entaille vorace"] = {
86076,
},
["Generic Bravo Company Tech"] = {
86078,
},
["Déchirure terrestre"] = {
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
["Tir surpuissant"] = {
86090,
},
["Néantomancie"] = {
86091,
},
["Spécialisation Cuir"] = {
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
["Spécialisation Mailles"] = {
86099,
86100,
86108,
86538,
366524,
},
["Spécialisation Plaques"] = {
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
["Décontamination"] = {
86106,
},
["Plaque de glace"] = {
86107,
86111,
86122,
1259488,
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
["Ouvert"] = {
86131,
86306,
151824,
306420,
},
["Animus de peste"] = {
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
["Trombe tranchante"] = {
86182,
239432,
},
["Tornades"] = {
86189,
},
["Invocation de tornades"] = {
86192,
},
["A Fiery Reunion: Initiate Goldmine Channel at Magmatooth"] = {
86201,
},
["Brise apaisante"] = {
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
["Zone du Crépuscule"] = {
86210,
86214,
93553,
},
["Suite d'Ouragans"] = {
86217,
},
["Extinction du Crépuscule"] = {
86226,
86227,
87945,
},
["Suite de Séisme"] = {
86229,
},
["Traque"] = {
86237,
206676,
285632,
417023,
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
1293477,
1305858,
1305863,
1306257,
1306258,
1306274,
1306275,
},
["Suite de Tsunamis"] = {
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
["Orbes des Étoiles"] = {
86263,
},
["Activation de la balise de téléportation"] = {
86264,
},
["Maximus Shoot"] = {
86265,
87021,
},
["Bouclier cyclone"] = {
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
["Orée de la tempête"] = {
86284,
86295,
86299,
86309,
86310,
86311,
86329,
413156,
},
["Liam Camera Channel"] = {
86285,
},
["Casser la caisser"] = {
86286,
},
["Effondrement du Portail du Crépuscule"] = {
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
["Crépuscule instable"] = {
86301,
86302,
86305,
103766,
},
["Rassembler ses forces"] = {
86307,
245754,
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
["Invocation d'Inferno"] = {
86334,
},
["Unbinding: Enslaved Tempest On Death"] = {
86335,
},
["Bénédiction de la Tourmente"] = {
86336,
},
["Unbinding: Enslaved Waterspout On Death"] = {
86337,
},
["Faveur de Geysérit"] = {
86338,
},
["Invocation de tempête"] = {
86340,
205074,
241329,
377414,
377426,
394936,
394937,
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
["Bannière des Gueules-de-dragon"] = {
86366,
86409,
},
["Warden's Game: Teleport Effect"] = {
86368,
},
["Parure de coquillages"] = {
86370,
},
["Erunak Success Ping"] = {
86372,
},
["Ult Checker"] = {
86373,
},
["Tourbillon circulaire"] = {
86374,
},
["Calligraphie vif-acier"] = {
86375,
},
["Bannière des Marteaux-hardis"] = {
86376,
86393,
},
["Destruction éblouissante"] = {
86379,
86380,
86386,
86406,
86408,
93063,
},
["Divination"] = {
86382,
292082,
300172,
300335,
1223482,
1248122,
},
["Dazzling Destruction Stalker Visual"] = {
86383,
},
["Distract Them for Me: Alys Finnsson's Worgen Transform"] = {
86384,
},
["Invocation de Destruction éblouissante"] = {
86385,
},
["Présence d'Hakkar"] = {
86387,
86390,
},
["Main gauche"] = {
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
["Calligraphie de la crinière de lion"] = {
86401,
},
["Calligraphie du prince de la terre"] = {
86402,
},
["Calligraphie de gangrefeu"] = {
86403,
},
["Prison opalescente"] = {
86407,
},
["Explosion de bulles"] = {
86411,
86412,
86413,
400864,
400878,
400887,
400889,
},
["Leper Gnome Zombie Anim"] = {
86414,
},
["Twilight Protection Buff"] = {
86415,
},
["Démontage"] = {
86416,
},
["Cayden Ambush Quest Credit"] = {
86417,
},
["Summon Fusion Core"] = {
86418,
},
["Fusion du noyau"] = {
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
["Dégommage de bouc"] = {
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
["Bloody Explosion LARGE"] = {
86438,
105920,
},
["Vent de tempête"] = {
86453,
86454,
86455,
136577,
403706,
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
["La hache en élémentium"] = {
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
["Flammes fabuleuses"] = {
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
["Eau de vie"] = {
86499,
284243,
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
["Ride Gnaws II"] = {
86521,
},
["Gnaws Death Sentence"] = {
86523,
},
["Loot Coilshell Sifter Ping"] = {
86527,
},
["Ballon gonflé d'air"] = {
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
["Poing de Theldurin"] = {
86561,
},
["TDDC 1: Knockback Elemental"] = {
86563,
},
["TDDC 1: Destroy Rock Heap"] = {
86564,
},
["Téléportation vers Reflet-de-Lune"] = {
86565,
86587,
224881,
},
["Élémentaire de terre modifié"] = {
86566,
},
["Cancel Spirit Vision"] = {
86567,
},
["Background Aura"] = {
86568,
86576,
},
["Toutes petites dents !"] = {
86569,
86593,
},
["Rafale de schiste"] = {
86570,
86571,
},
["Regard furieux cramoisi"] = {
86572,
},
["Se débarrasser des crocos"] = {
86573,
},
["Piétinement de champignon"] = {
86574,
},
["Fungal Strike"] = {
86575,
},
["Ride Aura"] = {
86577,
},
["Panier de crocilisque"] = {
86578,
},
["Radeau en bois"] = {
86579,
},
["Armure phasée"] = {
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
["Caimas Activate Egg"] = {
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
["Brûler le corps de gueule-de-dragon"] = {
86601,
},
["Hachoir vicieux"] = {
86604,
87337,
1223111,
},
["Ruée grondante"] = {
86606,
},
["Engulfing Magic"] = {
86607,
},
["Carte de bonne aventure mystérieuse"] = {
86609,
},
["Coup de pied cristallin"] = {
86610,
},
["TDDC 1: Skybox Effect"] = {
86612,
},
["Carte de Sombrelune de destruction"] = {
86615,
},
["Livre de sang"] = {
86616,
},
["Pluie d'émeraude"] = {
86617,
86639,
86651,
},
["Cri exaspérant"] = {
86620,
1223112,
},
["TDDC 1: Theldurin Transform"] = {
86621,
},
["Magie enveloppante"] = {
86622,
86631,
389510,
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
["Livre de feux follets pressés du seigneur Putridton"] = {
86640,
},
["Guide de donjonage"] = {
86641,
},
["Compagnon divin"] = {
86642,
},
["Tome de bataille"] = {
86643,
},
["Limon en origami"] = {
86644,
89211,
},
["Rocher en origami"] = {
86645,
89201,
},
["Scarabée en origami"] = {
86646,
89187,
89188,
},
["Clé des plans"] = {
86648,
},
["Bâton runique"] = {
86649,
},
["Bâton d’épine de rose"] = {
86652,
},
["Bâton damasquiné en argent"] = {
86653,
},
["Documents falsifiés"] = {
86654,
89244,
},
["Ancien gardien"] = {
86657,
97978,
97980,
},
["SOTS Summon"] = {
86658,
},
["Gardien des anciens rois"] = {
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
["Lumière des anciens rois"] = {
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
["Le canon du Baron - Parachute périodique (sud vers Baba)"] = {
86686,
},
["The Baron's Cannon - Force Cast Fall Aura (South To Baba's)"] = {
86687,
},
["Ancien croisé"] = {
86701,
86703,
},
["Fureur des anciens"] = {
86704,
405316,
406172,
},
["Balayage puissant"] = {
86709,
140390,
172602,
172615,
392338,
392341,
},
["Frappe du Crépsucule"] = {
86713,
},
["TDDC 2: Channel to Deathwing"] = {
86714,
},
["Suprématie de l'orage"] = {
86715,
86930,
87328,
87518,
87521,
87553,
},
["Plaie des drakes"] = {
86717,
},
["TDDC 2: Weather"] = {
86723,
},
["Terre bouleversée"] = {
86725,
},
["Coups de couteau frénétiques"] = {
86726,
86727,
},
["Déchirure d'âme"] = {
86728,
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
["Rafale de l'écorcheur"] = {
86733,
86734,
},
["Initié Minelor"] = {
86735,
},
["Contusion profonde"] = {
86738,
},
["Mr. Goldmine's Wild Ride: Resummon Initiate Goldmine QG"] = {
86739,
},
["Coup tordu"] = {
86740,
108216,
},
["Mr. Goldmine's Wild Ride: Mine Cart Sound 02"] = {
86742,
},
["Crochet à chaîne"] = {
86744,
302173,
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
["Inspection d'un citoyen"] = {
86762,
87143,
},
["Invocation de garde de Hurlevent"] = {
86764,
},
["Absorption mercurienne"] = {
86766,
},
["Lire la proclamation du roi"] = {
86767,
},
["Show Me Your Papers Completion Inquiry"] = {
86775,
87190,
},
["Fiery Alesplosion"] = {
86776,
},
["Créer la note suspecte"] = {
86779,
},
["Vif-argent suintant"] = {
86785,
},
["Corruption du vif-argent"] = {
86790,
},
["Cosmetic - Nature Beam State Base"] = {
86794,
},
["Projectiles cristallins"] = {
86798,
86799,
},
["Énergie sauvage"] = {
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
["Magnétisme"] = {
86804,
},
["Champ de répulsion"] = {
86806,
166892,
},
["Ride Horde Hauler"] = {
86807,
},
["Epanchement bouillant"] = {
86808,
},
["Incendier"] = {
86809,
230966,
401533,
},
["Pluie de mercure"] = {
86810,
86811,
},
["Player Transform"] = {
86813,
},
["Coup sur le crâne"] = {
86814,
215535,
},
["Ping Camera 00"] = {
86815,
},
["Plaie des géants"] = {
86816,
},
["Gardien des sorts"] = {
86817,
},
["Course effrénée"] = {
86820,
161088,
161089,
161090,
161102,
162160,
169225,
175726,
1285571,
},
["Talk (With UseStanding impact)"] = {
86823,
},
["[DND] Cloned Cultist - 01 - Summon"] = {
86828,
},
["Sobre"] = {
86829,
},
["Malédiction imminente !"] = {
86830,
86838,
86851,
},
["[DND] Cloned Cultist - 02 - Visual Appearance"] = {
86831,
},
["Flammes dévorantes"] = {
86832,
86833,
86840,
86844,
90944,
90945,
90949,
90950,
396107,
},
["Arrestation d'un sectateur"] = {
86839,
87355,
},
["Fouissement expérimental"] = {
86842,
},
["Ping All Actors 00"] = {
86843,
},
["Éruption ombreuse"] = {
86845,
86846,
86849,
170181,
179155,
307943,
307944,
307945,
308157,
317782,
317783,
373513,
413012,
413059,
446404,
457446,
457448,
1215842,
1226917,
1226918,
1226919,
1244599,
1244600,
1269668,
1269677,
1269679,
1272130,
1315574,
1315575,
1315576,
},
["Calligraphie du quartz incassable"] = {
86847,
},
["Master Ping All Actors"] = {
86848,
},
["Cosmetic Green Cloud"] = {
86853,
},
["Calligraphie supérieure du quartz incassable"] = {
86854,
},
["Collecte"] = {
86855,
143394,
149927,
170102,
170122,
170161,
173973,
173984,
173987,
173991,
174001,
180123,
188951,
197697,
200098,
214766,
218934,
220364,
221238,
221250,
233060,
233885,
238572,
238573,
238575,
243708,
243709,
243710,
250662,
252532,
252557,
252665,
254800,
256161,
258249,
258250,
258252,
258288,
258290,
260488,
262151,
262752,
263030,
263032,
265253,
267985,
268054,
269490,
269638,
270057,
272498,
272616,
279588,
279674,
279680,
280378,
280859,
282183,
282616,
284400,
290581,
291920,
292180,
295877,
296433,
298960,
301108,
301161,
301658,
310335,
311162,
311583,
311674,
312942,
314724,
315433,
315455,
315457,
315458,
320827,
320847,
320848,
321890,
324033,
328639,
333938,
333989,
335400,
335479,
335502,
335530,
335784,
335798,
335837,
336188,
336199,
336203,
336271,
336272,
336273,
339961,
339965,
340591,
340822,
342275,
342293,
346449,
353079,
355140,
355152,
355178,
355182,
355193,
355213,
355227,
355242,
355443,
357299,
357301,
357307,
357319,
358928,
361757,
362113,
362297,
365763,
366819,
368483,
368486,
368487,
371684,
374373,
374608,
375858,
387540,
388727,
389120,
389150,
389899,
391134,
394442,
396468,
399000,
399001,
400125,
411785,
419824,
421886,
422475,
424381,
428336,
431489,
433042,
433978,
434065,
434534,
434643,
434644,
448404,
449771,
451190,
452228,
452312,
452315,
452698,
453234,
453260,
454453,
456758,
456927,
457319,
458911,
458983,
458989,
459247,
461493,
462691,
464304,
464709,
465893,
470131,
474250,
474270,
474508,
474518,
474558,
1213605,
1213606,
1216847,
1216849,
1216850,
1217112,
1217781,
1219563,
1221103,
1226259,
1231508,
1231621,
1233199,
1241211,
1242423,
1243468,
1245140,
1246454,
1246641,
1246710,
1246719,
1246789,
1250180,
1256061,
1258229,
1258359,
1258366,
1265473,
1265477,
1265506,
1265508,
1270167,
1270168,
1275597,
1275599,
1275624,
1275627,
1275661,
1276333,
1277248,
1277858,
1279395,
1282377,
1283568,
1283683,
1283698,
1286607,
1286668,
1286671,
1289501,
1290282,
1294043,
1294625,
1294640,
1299132,
1299548,
1300039,
1303020,
1306080,
1306085,
1306088,
1306089,
1306374,
1306701,
1307416,
1307770,
1308133,
1310407,
1310788,
1310823,
1311631,
1312747,
1313453,
1314198,
1315312,
1315317,
1315318,
1315319,
1317829,
1318729,
},
["Hanap en étain"] = {
86857,
},
["Urne funéraire en céramique"] = {
86864,
},
["Couteau de chasse usé"] = {
86865,
},
["Dé de jeu en os"] = {
86866,
},
["Tourment de la terre brisée"] = {
86867,
},
["Summon Beak"] = {
86868,
},
["Beak Guardian Aura"] = {
86869,
},
["Commande du portail de feu"] = {
86873,
},
["Hork"] = {
86878,
},
["Calligraphier un dessin de joaillerie"] = {
86887,
},
["Calligraphier un patron de travail du cuir"] = {
86889,
},
["Calligraphier un motif d'enchantement"] = {
86891,
},
["[DND] Arrested Cultist Credit"] = {
86897,
},
["Calligraphie de la magnétite chargée"] = {
86898,
},
["Calligraphie supérieure de la magnétite chargée"] = {
86899,
},
["Calligraphie de la pierre dentelée"] = {
86900,
},
["Calligraphie supérieure de la pierre dentelée"] = {
86901,
},
["Calligraphie du cristal fracassé"] = {
86906,
86909,
},
["Calligraphie supérieure du cristal fracassé"] = {
86907,
},
["[DND] Arrest Cultist Credit Aura"] = {
86910,
},
["Champ d'immobilisation instable"] = {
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
["Arcanum du Cercle terrestre"] = {
86931,
},
["Arcanum d'Hyjal"] = {
86932,
},
["Arcanum des hautes-terres"] = {
86933,
},
["Arcanum de Ramkahen"] = {
86934,
},
["En état d'arrestation"] = {
86938,
87177,
99365,
},
["Lire le journal"] = {
86939,
},
["Poser une bougie de sectateur"] = {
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
["Apprentissage par l'exemple"] = {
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
["Expert du terrain"] = {
86972,
},
["Espace aérien autorisé"] = {
86973,
},
["Plaie des dragons"] = {
86975,
},
["Feu et eau"] = {
86976,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
