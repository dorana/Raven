local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "frFR" then return end

local spells = {
["Apparition de la taupe mécanique"] = {
43563,
267935,
},
["Captive Stone Giant Kill Credit"] = {
43564,
},
["Rune de commandement"] = {
43565,
49859,
},
["Invocation d'un géant ensorcelé"] = {
43566,
},
["Trigger Giant Summon"] = {
43567,
},
["Frappe de givre"] = {
43568,
49143,
60951,
66047,
79895,
172742,
213793,
222026,
261211,
283527,
283528,
284226,
303409,
321633,
325464,
330736,
400515,
1305700,
1305762,
},
["Frost State"] = {
43570,
},
["Send Them Packing: On /Raise Emote Dummy to Player"] = {
43572,
},
["Vide"] = {
43589,
132976,
211657,
244624,
286449,
286451,
294152,
325967,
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
["Complainte psychique"] = {
43590,
420027,
420030,
},
["Siphon d'âme"] = {
43591,
243029,
},
["Regard froid"] = {
43593,
43594,
43613,
},
["Coup de vent"] = {
43620,
77500,
85480,
85483,
86193,
87923,
89972,
93106,
115418,
124966,
124981,
127947,
131534,
138698,
164888,
173906,
251333,
251335,
268177,
370141,
370144,
371565,
392318,
393804,
396802,
397329,
436180,
443345,
471594,
1255922,
1255923,
1255925,
1255926,
},
["Perturbation statique"] = {
43622,
44008,
61911,
61912,
63494,
63495,
64641,
1275864,
},
["Gossip NPC Appearance - Draenei Female, Hallow's End"] = {
43623,
},
["Gossip NPC Appearance - Draenei Male, Hallow's End"] = {
43625,
},
["Gossip NPC Appearance - Dwarf Female, Hallow's End"] = {
43626,
},
["Gossip NPC Appearance - Dwarf Male, Hallow's End"] = {
43627,
},
["Gossip NPC Appearance - Gnome Female, Hallow's End"] = {
43628,
},
["Gossip NPC Appearance - Gnome Male, Hallow's End"] = {
43629,
},
["Gossip NPC Appearance - Goblin Female, Hallow's End"] = {
43630,
},
["Gossip NPC Appearance - Goblin Male, Hallow's End"] = {
43631,
},
["Gossip NPC Appearance - Human Female, Hallow's End"] = {
43632,
},
["Gossip NPC Appearance - Human Male, Hallow's End"] = {
43633,
},
["Gossip NPC Appearance - Night Elf Female, Hallow's End"] = {
43634,
},
["Gossip NPC Appearance - Night Elf Male, Hallow's End"] = {
43635,
},
["Gossip NPC Appearance - Orc Female, Hallow's End"] = {
43636,
},
["Gossip NPC Appearance - Orc Male, Hallow's End"] = {
43637,
},
["Gossip NPC Appearance - Tauren Female, Hallow's End"] = {
43638,
},
["Gossip NPC Appearance - Tauren Male, Hallow's End"] = {
43639,
},
["Gossip NPC Appearance - Troll Female, Hallow's End"] = {
43640,
},
["Gossip NPC Appearance - Troll Male, Hallow's End"] = {
43641,
},
["Gossip NPC Appearance - Undead Female, Hallow's End"] = {
43642,
},
["Gossip NPC Appearance - Undead Male, Hallow's End"] = {
43643,
},
["Seau d'eau"] = {
43646,
114591,
114594,
},
["Cosmetic - Spear Throw"] = {
43647,
},
["Orage électrique"] = {
43648,
43657,
44007,
137300,
137301,
162653,
162657,
162663,
212867,
212872,
212877,
212884,
212885,
384620,
384628,
384644,
394974,
1216443,
1216446,
1225207,
1262566,
1275868,
1286001,
},
["Âme affaiblie"] = {
43650,
304511,
315659,
315660,
315667,
327930,
1218614,
},
["Arc de surcharge électrique"] = {
43652,
},
["Arc électrique"] = {
43653,
43654,
43655,
43656,
43659,
294195,
1229510,
},
["Pulsation graphique de surcharge électrique"] = {
43658,
},
["Brewfest - Throw Keg - DND"] = {
43660,
},
["Brewfest - Throw Keg - Player - DND"] = {
43662,
},
["Brewfest - Daily - Relay Race - Player - Turn In - DND"] = {
43663,
},
["Marque impie"] = {
43664,
},
["Désactivation des runes"] = {
43666,
235052,
278035,
402881,
},
["Holiday - Brewfest - Dark Iron - Get Region - Spawn"] = {
43668,
},
["Holiday - Brewfest - Dark Iron - Get Region - Is ORG"] = {
43669,
},
["Holiday - Brewfest - Dark Iron - Get Region - Is IF"] = {
43670,
},
["Conduire véhicule"] = {
43671,
43695,
47020,
47084,
47761,
48754,
49242,
52391,
56687,
57053,
57346,
59119,
60682,
60683,
61421,
61791,
63112,
63151,
63221,
63313,
63314,
63315,
63316,
63344,
63345,
63827,
64138,
64387,
64388,
65403,
65928,
66245,
67373,
67390,
67830,
68372,
68503,
69063,
69284,
69342,
69692,
69747,
70429,
70510,
70640,
72764,
76546,
77419,
77901,
78360,
78667,
78739,
78749,
78752,
78759,
78760,
78762,
78764,
83910,
84361,
84436,
84495,
84499,
84896,
85380,
86826,
87088,
87171,
87338,
87716,
87749,
88066,
88360,
89397,
89731,
89743,
93970,
94654,
94996,
95727,
95733,
96160,
96209,
98297,
98360,
98509,
98691,
98750,
98843,
98853,
99099,
99372,
99421,
99444,
101905,
101906,
102717,
103030,
106287,
107049,
107123,
108699,
110257,
113336,
114046,
115019,
119940,
121302,
130210,
132618,
134145,
137253,
144706,
144707,
144781,
148764,
149494,
153154,
153749,
154608,
155700,
160488,
161567,
161571,
164848,
173372,
178671,
178677,
178807,
183363,
190262,
205064,
207433,
211025,
211702,
213173,
215636,
215637,
218009,
218573,
224773,
224979,
225192,
225451,
226759,
227140,
227274,
229435,
232721,
234082,
240676,
243683,
245830,
248547,
250616,
250637,
250673,
251347,
252149,
253291,
253301,
253312,
253313,
253314,
254301,
254304,
254333,
254334,
254379,
254381,
256857,
256881,
256929,
257799,
257816,
260342,
261371,
261381,
263610,
263670,
263671,
264320,
264321,
264323,
266183,
266204,
268394,
268757,
270231,
270272,
270273,
272858,
272962,
275076,
279440,
279949,
280294,
280945,
280946,
280947,
280948,
280949,
280950,
280951,
280952,
280953,
280954,
280955,
280956,
280957,
280958,
280959,
280961,
280962,
281058,
281059,
281314,
281587,
281691,
281700,
288633,
291544,
292243,
294743,
295571,
296747,
297724,
300024,
300820,
304227,
305367,
305386,
305389,
307416,
308606,
308607,
308608,
317119,
317591,
319571,
320832,
328161,
330654,
330992,
332636,
332758,
333644,
333706,
333968,
334764,
335272,
335880,
338482,
340663,
355869,
371056,
415472,
415801,
},
["Tailleur de flèches en adamantite"] = {
43676,
},
["Oisif"] = {
43680,
95784,
106187,
186596,
187959,
219003,
249642,
264052,
264304,
269088,
269457,
283153,
},
["Inactif"] = {
43681,
78726,
94028,
138089,
139352,
139752,
139767,
139769,
219004,
267775,
291256,
295540,
295557,
295558,
295559,
295560,
295561,
296741,
296742,
296743,
},
["Alpha Worg: On Quest Accept Force Cast"] = {
43682,
},
["Canalisation d'image non-héroïque"] = {
43685,
},
["Quest - Dismiss Plaguehound"] = {
43687,
},
["Ours de guerre amani"] = {
43688,
55293,
},
["+20% aux chances de toucher"] = {
43689,
},
["Canalisation d'image héroïque"] = {
43691,
49515,
49517,
49519,
49524,
49525,
},
["Comparaison des runes"] = {
43692,
},
["Image of Megalith Kill Credit"] = {
43693,
},
["Chicot"] = {
43697,
142995,
},
["Bourbe-Haleine"] = {
43698,
142993,
},
["Appât du chapeau de pêche"] = {
43699,
128587,
},
["Blood Elf Boat"] = {
43700,
},
["Commande de brise-glace"] = {
43701,
},
["Naviguer bateau rapide"] = {
43702,
},
["Gauche"] = {
43703,
334305,
334372,
1240838,
},
["Centre"] = {
43704,
},
["Droite"] = {
43705,
334367,
334373,
1240839,
},
["Soupe de poisson-crâne"] = {
43707,
},
["General Trigger 1"] = {
43709,
136195,
136683,
141482,
144752,
145317,
147025,
151307,
167447,
199762,
210121,
251024,
258187,
258227,
258269,
259212,
262782,
267341,
270162,
271545,
271974,
275436,
275804,
278868,
281179,
281180,
283306,
284657,
295143,
316761,
334264,
},
["Remède diabolique"] = {
43710,
},
["Headless Horseman - Start Fire Target Test (Guard)"] = {
43711,
},
["Folie mojo"] = {
43712,
},
["Peau durcie"] = {
43713,
71586,
388825,
465534,
1216757,
},
["Brewfest - Relay Race - Intro - Force - Player to throw- DND"] = {
43714,
},
["Headless Horseman - Start Fire (Guard)"] = {
43715,
},
["Appel du berserker"] = {
43716,
},
["Détermination brute"] = {
43717,
},
["Ragoût de kaliri"] = {
43718,
},
["Apprenti livreur"] = {
43719,
},
["Trigger Brewfest Racing Ram - Relay Race - Intro"] = {
43720,
},
["Illuminé"] = {
43722,
287307,
321387,
321388,
321390,
358441,
1217242,
},
["Surprise grillée sur démon"] = {
43723,
43753,
},
["Soupe spirituelle"] = {
43724,
},
["Electrifié"] = {
43730,
64930,
136615,
136691,
136693,
137892,
137895,
137896,
137897,
137901,
138788,
138821,
140139,
200445,
},
["Coup de foudre"] = {
43731,
43733,
134958,
365417,
373487,
373494,
373535,
373555,
373557,
373565,
375451,
386031,
390361,
427514,
427515,
427516,
427517,
},
["Délivrance de la malédiction amani"] = {
43732,
},
["Grâce lunaire"] = {
43740,
},
["Force Cast Quest - Super Hot Stew"] = {
43746,
},
["Brewfest - Daily - Relay Race - Player - Increase Mount Duration - DND"] = {
43755,
},
["Invocation d'un coffre à charmes amani"] = {
43756,
43824,
43825,
43826,
43835,
},
["Côtelettes foudroyantes"] = {
43758,
},
["Aileron-de-sang grillé"] = {
43761,
},
["Talbuk extra piquant"] = {
43765,
},
["Commande de machine volante"] = {
43767,
},
["Commandes de machine volante"] = {
43768,
},
["Roquettes"] = {
43769,
49688,
},
["Grappin"] = {
43770,
106561,
125623,
145027,
145329,
148031,
148033,
148038,
148090,
149262,
158666,
159188,
164957,
167769,
171062,
172908,
173953,
176010,
176011,
182468,
183304,
183327,
195457,
201669,
218234,
218235,
218236,
218240,
218241,
219378,
219379,
219381,
219383,
219384,
219385,
219386,
219387,
219389,
219390,
227180,
230148,
230149,
233759,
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
268431,
278401,
286595,
286596,
286605,
286613,
286615,
286621,
286622,
286623,
286624,
286625,
291506,
292714,
292717,
292718,
292720,
292721,
292722,
295024,
308846,
308847,
308848,
308849,
311764,
311765,
313061,
313062,
313063,
319600,
319672,
321037,
324239,
324240,
324247,
324295,
324301,
324314,
324315,
324335,
324351,
333850,
335208,
335210,
347315,
347316,
347317,
347318,
347320,
347323,
347324,
347325,
347326,
347333,
347341,
352421,
352423,
352424,
404206,
404213,
404217,
404241,
406258,
406840,
406863,
407116,
408009,
408744,
412025,
413679,
413684,
413688,
413689,
413944,
414430,
414431,
414449,
431348,
439630,
441186,
441189,
441191,
441192,
441748,
458196,
458201,
458246,
459343,
464410,
470109,
474539,
1227011,
1241672,
1247581,
1259932,
},
["Friandise pour familier"] = {
43771,
142205,
},
["Croquettes de Kibler"] = {
43772,
},
["Invocation d'un sac de pognon"] = {
43774,
},
["Très heureux"] = {
43776,
},
["Canaliser lancement dirigé (pas d'effet)"] = {
43778,
45220,
},
["Gâteau au chocolat délicieux"] = {
43779,
},
["Teleport to Master's Transport"] = {
43781,
},
["Pénétration des sorts augmentée de 14"] = {
43782,
},
["Apparition de garde"] = {
43783,
},
["Teleport to Master as Transport"] = {
43784,
},
["Teleport to Caster's Transport"] = {
43786,
},
["Grappin (manqué)"] = {
43787,
43788,
},
["Rayon du grappin"] = {
43789,
364950,
364951,
364953,
364954,
},
["Sack Visual"] = {
43790,
92373,
},
["Grappin (réussi)"] = {
43791,
},
["Grappin (réussi) - Amorce"] = {
43792,
},
["Teleport to Target's Transport"] = {
43794,
43795,
},
["Kill Credit: Deliver Sack"] = {
43796,
43806,
},
["Teleport to Target"] = {
43797,
43798,
},
["Headless Horseman Climax - Body Leaves Combat"] = {
43805,
},
["Tonnelet de la fête des Brasseurs"] = {
43808,
},
["Création de bière de la fête des Brasseurs"] = {
43809,
100967,
},
["Wyrm de givre"] = {
43810,
},
["Transformation RL"] = {
43811,
},
["Avertissement"] = {
43812,
48206,
48366,
48694,
49086,
50065,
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
["Purge des commandes du véhicule"] = {
43813,
48205,
48367,
48706,
49087,
50068,
},
["Summon Target 1"] = {
43814,
},
["Summon Target 2"] = {
43815,
},
["Charme du saigneur"] = {
43816,
},
["Assaut focalisé"] = {
43817,
46392,
107850,
107851,
116525,
116990,
206891,
212625,
},
["Charme de mojo puissant"] = {
43818,
},
["Lucidité"] = {
43819,
127380,
129041,
129044,
129045,
129050,
129051,
129052,
129053,
129054,
129069,
129070,
137247,
137288,
137323,
137326,
137331,
},
["Charme du féticheur"] = {
43820,
},
["Sang du Troll"] = {
43821,
},
["Charme du défenseur déchaîné"] = {
43822,
},
["Peau dure"] = {
43823,
71633,
71639,
142107,
282605,
320380,
},
["Deuillegivre"] = {
43827,
189001,
376213,
470122,
},
["Dynamite Bundle Visual"] = {
43828,
},
["Emote State Work (Sheathed)"] = {
43831,
},
["Skorn: Skorn Guardian Aura"] = {
43832,
},
["Points de vie augmentés"] = {
43833,
180960,
218194,
223762,
},
["Marteau de la puissance pieuse"] = {
43846,
},
["Cosmetic - Snow Mist Pulse Channel"] = {
43863,
},
["Blue Floating Rune Bunny: Snow Mist Pulse"] = {
43865,
},
["Blue Floating Rune Bunny: Rune Aura"] = {
43866,
},
["Blue Floating Rune Bunny: Channel"] = {
43867,
},
["Blue Floating Rune Bunny: Summon Bunny 02"] = {
43868,
},
["Vous êtes un zombie !"] = {
43869,
322502,
},
["Scourge Mur'gul Camp: Purple Fire Force Shield"] = {
43870,
},
["Rayon flaellant"] = {
43872,
},
["Rire du cavalier sans tête"] = {
43873,
},
["Scourge Mur'gul Camp: Force Shield Arcane Purple x3"] = {
43874,
},
["Descente de bélier"] = {
43876,
},
["Headless Horseman Climax - OnKill Proc"] = {
43877,
},
["Commande du cristal flaellant"] = {
43878,
50133,
},
["Bélier rapide de travail de Ramstein"] = {
43880,
},
["Headless Horseman - Horseman Laugh"] = {
43881,
},
["Scourging Crystal Controller Dummy"] = {
43882,
},
["Bélier de course de louage"] = {
43883,
},
["Headless Horseman - Maniacal Laugh, Maniacal, Delayed 17"] = {
43884,
},
["Headless Horseman - Horseman Laugh, Maniacal"] = {
43885,
},
["Headless Horseman - Maniacal Laugh, Maniacal, Delayed 9"] = {
43886,
},
["Steel Gate Relic Drop-Off Zone Buff"] = {
43889,
},
["Flying Machine Invisibility"] = {
43890,
},
["Drop-Off Periodic"] = {
43891,
},
["Steel Gate Drop Off Check"] = {
43892,
},
["Headless Horseman - Maniacal Laugh, Maniacal, Delayed 8"] = {
43893,
},
["Headless Horseman - Horseman Laugh, Low Key"] = {
43894,
},
["Poison de Lydell"] = {
43895,
},
["Bélier de la fête des Brasseurs"] = {
43899,
50870,
},
["Bélier rapide de la fête des Brasseurs"] = {
43900,
},
["Visuel d'Ombre du cavalier sans tête"] = {
43904,
},
["Complètement décalqué"] = {
43905,
},
["Envie de grenouiller"] = {
43906,
331533,
445769,
},
["Fêtard de la fête des Brasseurs - Elfe de sang"] = {
43907,
},
["Fêtard de la fête des Brasseurs - Draeneï"] = {
43908,
},
["Fêtard de la fête des Brasseurs - Nain"] = {
43909,
44337,
},
["Fêtard de la fête des Brasseurs - Gnome"] = {
43910,
},
["Fêtard de la fête des Brasseurs - Gobelin"] = {
43911,
},
["Fêtard de la fête des Brasseurs - Humain"] = {
43912,
},
["Fêtard de la fête des Brasseurs - Elfe de la nuit"] = {
43913,
},
["Fêtard de la fête des Brasseurs - Orc"] = {
43914,
},
["Fêtard de la fête des Brasseurs - Tauren"] = {
43915,
},
["Fêtard de la fête des Brasseurs - Troll"] = {
43916,
},
["Fêtard de la fête des Brasseurs - Mort-vivant"] = {
43917,
},
["Cosmétique - Zul'Aman - Visuel de séduction"] = {
43919,
},
["Pousse Mojo"] = {
43923,
},
["Hippogriffe de guerre cénarien"] = {
43927,
},
["Cautérisation"] = {
43930,
60211,
86949,
87023,
99618,
105565,
105569,
106860,
106886,
106888,
106889,
108840,
109045,
147997,
160097,
174104,
175557,
175558,
175620,
175906,
179735,
284481,
374699,
389487,
423131,
1286444,
},
["Renversement tourbillonnant"] = {
43935,
43936,
},
["Prière de robustesse"] = {
43939,
},
["Vallée d'Alterac - capture de mine"] = {
43941,
},
["Fête des Brasseurs - Piège aboyeur D"] = {
43942,
},
["Fête des Brasseurs - Piège aboyeur E"] = {
43943,
},
["You're a ...! (Effects1)"] = {
43945,
},
["Morsure !"] = {
43948,
322503,
333412,
},
["Embardée"] = {
43949,
55743,
322779,
},
["Vomissure !"] = {
43950,
43953,
43954,
48318,
51230,
323158,
323160,
},
["Broyeur d'os"] = {
43951,
43952,
},
["Appât frais de rascasse"] = {
43955,
},
["Aura d'enracinement"] = {
43956,
},
["Vous êtes infecté !"] = {
43958,
},
["Invocation d'un perce-coque amani'shi"] = {
43962,
45340,
},
["Vomi !"] = {
43963,
},
["Vous êtes un… !"] = {
43964,
43966,
43967,
43968,
},
["Charme orné de plumes"] = {
43969,
},
["Infecter !"] = {
43974,
48953,
322500,
333394,
},
["Changer de vue"] = {
43975,
43980,
},
["Lance-harpon vrykul"] = {
43976,
43977,
44216,
44217,
},
["Steelfeather Quest Credit"] = {
43984,
},
["Harpon enflammé"] = {
43986,
43990,
44213,
44214,
49727,
49728,
49756,
55812,
},
["Invocation d'une table de rafraîchissements"] = {
43987,
120053,
120054,
120055,
120056,
167145,
309495,
309497,
309499,
309500,
309501,
},
["Équipe de montage de la fête des Brasseurs - Gobelin"] = {
43992,
},
["La mort par les Gnomes vaudou"] = {
43995,
98275,
138941,
},
["Javelot enflammé"] = {
43997,
43998,
44282,
44283,
},
["Headless Horseman - Maniacal Laugh, Maniacal, other, Delayed 17"] = {
44000,
},
["Pénétration des sorts augmentée de 35"] = {
44001,
},
["Utilisation de lance-harpon vrykul"] = {
44002,
},
["Fêtard de la fête des Brasseurs - Gobelin - Masculin"] = {
44003,
},
["Fêtard de la fête des Brasseurs - Gobelin - Féminin"] = {
44004,
},
["Réacteurs d'appoint"] = {
44009,
49700,
},
["Traque-étoiles"] = {
44010,
},
["Atterrissage de la balle"] = {
44013,
},
["Rebond de la balle"] = {
44014,
},
["Attraper la balle"] = {
44015,
},
["A une tête de citrouille"] = {
44016,
},
["Northsea Force Reaction"] = {
44017,
},
["Déguisement de pirate"] = {
44018,
},
["Tient la balle"] = {
44021,
},
["Lancer, suivi"] = {
44022,
},
["Lancer, passe courte"] = {
44023,
},
["Passe longue"] = {
44024,
},
["Lancer, ciblage (visuel)"] = {
44025,
},
["Retirer le ciblage du monstre"] = {
44026,
},
["Lancer, passe longue"] = {
44027,
},
["Lancer, ciblage"] = {
44028,
},
["Retourner dans le monde des esprits"] = {
44035,
},
["Robustesse époustouflante"] = {
44055,
55915,
55917,
67596,
84960,
92223,
99714,
99737,
102438,
105144,
126697,
137211,
144129,
},
["Hotfix Me 010"] = {
44056,
},
["Hotfix Me 001"] = {
44057,
},
["Hotfix Me 002"] = {
44058,
},
["Hotfix Me 003"] = {
44059,
},
["Player Farm - Tutorial Complete Criteria Fix"] = {
44060,
},
["Hotfix Me 005"] = {
44061,
},
["Hotfix Me 006"] = {
44062,
},
["Hotfix Me 007"] = {
44063,
},
["Hotfix Me 008"] = {
44064,
},
["Hotfix Me 009"] = {
44065,
},
["Course de relais - avec tonneau portable"] = {
44066,
},
["Marque de fournisseur"] = {
44067,
},
["Marque du camp de base"] = {
44068,
},
["Voir la marque de fournisseur"] = {
44069,
},
["Voir la marque du camp de base"] = {
44070,
},
["Téléportation : entrée de Zul'Aman"] = {
44080,
},
["Faille de retour"] = {
44082,
},
["X"] = {
44084,
},
["Y"] = {
44085,
},
["Z"] = {
44086,
},
["CarteID"] = {
44087,
},
["Téléportation : fixer la faille de retour"] = {
44088,
},
["Effet portail : Forgefer"] = {
44089,
},
["Vrykul Harpoon QC"] = {
44091,
44092,
44093,
44095,
44126,
44127,
44128,
44129,
},
["Fêtard de la fête des Brasseurs - Nain ivre"] = {
44094,
},
["Fêtard de la fête des Brasseurs - Gobelin ivre"] = {
44096,
},
["Boisson de la fête des Brasseurs"] = {
44107,
44109,
44110,
44111,
44112,
44113,
44114,
44115,
44116,
65363,
69560,
69561,
419309,
},
["Invocation de destination de sœur"] = {
44108,
},
["Placer la bannière de l'Alliance"] = {
44117,
},
["Enchantement de brassards - Modèle"] = {
44119,
},
["Poings de furie arcanique"] = {
44120,
},
["Drain des chakras"] = {
44121,
},
["Essence cosmique inférieure"] = {
44122,
},
["Essence cosmique supérieure"] = {
44123,
},
["Domination de l'Alliance"] = {
44124,
},
["Arche"] = {
44125,
},
["Totem d'élémentaire de terre"] = {
44130,
73903,
},
["Drain de puissance"] = {
44131,
44132,
52884,
54314,
54315,
59354,
59355,
241009,
272149,
272186,
272312,
272445,
309607,
317740,
362205,
1214022,
1215376,
1215382,
1215541,
1241720,
1270267,
},
["Lancement de roquette"] = {
44137,
44138,
46187,
46188,
46567,
53305,
53306,
71590,
71591,
71786,
135240,
},
["Surf sur harpon"] = {
44140,
},
["Flaming State"] = {
44143,
},
["Chevaucher harpon"] = {
44145,
44149,
44162,
44165,
44215,
44247,
},
["Feu"] = {
44146,
103795,
142950,
151467,
155860,
169011,
177849,
181568,
181569,
186242,
198744,
203648,
219835,
227600,
247451,
255781,
255782,
261845,
262993,
268332,
269441,
271926,
274548,
287493,
297914,
304483,
305353,
319497,
324283,
350641,
394527,
394531,
394532,
424439,
424440,
428597,
440928,
441018,
454734,
463244,
1216265,
1226014,
1226017,
1239503,
1247683,
1256136,
1306242,
},
["Renvoi incendiaire"] = {
44147,
44148,
},
["Machine volante à turbo-injection"] = {
44151,
44157,
},
["Charmer un géant de pierre"] = {
44152,
},
["Machine volante"] = {
44153,
44155,
401638,
415693,
415766,
},
["Pring Master"] = {
44156,
},
["Set Reflection ID"] = {
44160,
},
["Invocation d'un miroir réfléchissant"] = {
44161,
},
["Rafraîchissement"] = {
44166,
57070,
57085,
57096,
57098,
57101,
57106,
57110,
57138,
57285,
57287,
57289,
57292,
57324,
57326,
57328,
57331,
57333,
57335,
57338,
57341,
57343,
57344,
57354,
57355,
57357,
57359,
57362,
57364,
57366,
57370,
57372,
57398,
58067,
58467,
58477,
58503,
58648,
59227,
61828,
62351,
64354,
66622,
84353,
92726,
92738,
92798,
92801,
92804,
95197,
104261,
104263,
104266,
104284,
104285,
104286,
104287,
104288,
104289,
104290,
104291,
104292,
104293,
104294,
104295,
104296,
124238,
124239,
124240,
124241,
124242,
124243,
124244,
124245,
124246,
124247,
124248,
124249,
124250,
125073,
125074,
125103,
125105,
125107,
125109,
125114,
125116,
128701,
130359,
130360,
130361,
130362,
130363,
130364,
130365,
130366,
130367,
130368,
130369,
130370,
130371,
130372,
131829,
142273,
142281,
142287,
145266,
145267,
145300,
145301,
145302,
145303,
148720,
148727,
148744,
148745,
148747,
148749,
160506,
160723,
160725,
160727,
160777,
160794,
160828,
160830,
160840,
160846,
160865,
160867,
160869,
160872,
160877,
160879,
160880,
160881,
160884,
160887,
160890,
160894,
160896,
160898,
160901,
160903,
167152,
174061,
174072,
174073,
174074,
174075,
174303,
174304,
174305,
174306,
174307,
174665,
177934,
180751,
180752,
180753,
180754,
180755,
180756,
188536,
188841,
192006,
193397,
201213,
201329,
201331,
201333,
201335,
201349,
225607,
225608,
225609,
225610,
225611,
225613,
225614,
225615,
225616,
225617,
225619,
230058,
232419,
232493,
232494,
257409,
257411,
257414,
257417,
257419,
257421,
257423,
257425,
272818,
286124,
288073,
288076,
294361,
296197,
296200,
296201,
296453,
297042,
297043,
297044,
297045,
297050,
299529,
299932,
299933,
302119,
308431,
308435,
308475,
308489,
308505,
308507,
308510,
308515,
308521,
308526,
382218,
382221,
382222,
382223,
382224,
382225,
382226,
382227,
382228,
382229,
382237,
382239,
382240,
382241,
382242,
382243,
382250,
382252,
382312,
382421,
382422,
383202,
392894,
398453,
403012,
426000,
427522,
428639,
428654,
428657,
454087,
454093,
454095,
454149,
454495,
455318,
455368,
456405,
456409,
456968,
457136,
457282,
457286,
457287,
457288,
457289,
457290,
457291,
457292,
457293,
457294,
457295,
457296,
457297,
457298,
457299,
457300,
457303,
461815,
467270,
473166,
1217216,
1219187,
1227060,
1232068,
1232070,
1232246,
1232249,
1232250,
1232251,
1232252,
1232253,
1232256,
1232257,
1232481,
1232483,
1232484,
1232485,
1232486,
1232487,
1232488,
1232489,
1232901,
1232902,
1232903,
1232905,
1232906,
1232907,
1232908,
1232909,
1232910,
1232913,
1232914,
1232915,
1232916,
1232917,
1232919,
1232920,
1232921,
1232925,
1232926,
1232927,
1232928,
1259662,
1269305,
1280485,
1283374,
1305158,
},
["Ride Harpoon Visual"] = {
44167,
},
["Marque de harpon"] = {
44179,
},
["Citrouillé !"] = {
44185,
44212,
},
["Gossip NPC Appearance - All, Brewfest"] = {
44186,
},
["Volée de harpons"] = {
44187,
},
["Lancer de harpon"] = {
44188,
48283,
59633,
76881,
99861,
195475,
197751,
209476,
294434,
296770,
343058,
354032,
354039,
},
["Holiday Buff Template"] = {
44193,
},
["Retraite de la taupe mécanique"] = {
44204,
},
["Effet de retraite de la taupe mécanique"] = {
44210,
},
["Rupture de gravité - Téléportation centre"] = {
44218,
},
["Relais d'âme de prisonnier de Gjalerbron"] = {
44229,
},
["Invocation d'une grosse citrouille de la Sanssaint"] = {
44231,
},
["Annuler le vol"] = {
44232,
315408,
315409,
},
["Réaction de la puissance"] = {
44233,
47109,
},
["Headless Horseman Climax - Head Visual (other)"] = {
44241,
},
["Lâcher une grosse citrouille de la Sanssaint"] = {
44242,
},
["A comme butin une grosse citrouille de la Sanssaint"] = {
44245,
},
["A pris comme butin une grosse citrouille de la Sanssaint"] = {
44246,
},
["Amorce de balancement de corde"] = {
44248,
},
["Balancement de corde"] = {
44249,
169310,
},
["Tube à air"] = {
44250,
44258,
44270,
50002,
50003,
},
["Rupture de gravité - Visuel rayon périodique"] = {
44251,
},
["Flotteur"] = {
44253,
208890,
307078,
},
["Headless Horseman - Summon Large Jack-o'-Lantern, Missile"] = {
44255,
},
["Ping de casque de plongée"] = {
44259,
44260,
},
["Sleeping Giants: Awakening Rod Effect"] = {
44261,
},
["Fête des Brasseurs - Créer une cravache à bélier de course"] = {
44262,
},
["Sphère arcanique (passif)"] = {
44263,
105216,
},
["Sphère arcanique"] = {
44264,
90698,
170352,
170354,
170355,
},
["Invocation d'une sphère arcanique"] = {
44265,
90700,
},
["Mouton hautement explosif"] = {
44276,
44279,
},
["Taxi pour la Ligue des explorateurs"] = {
44280,
},
["Corde"] = {
44284,
72687,
167927,
167928,
171135,
171935,
208176,
247028,
248882,
250704,
252051,
255794,
259499,
272766,
278172,
285021,
285029,
285031,
301627,
301633,
421490,
421492,
464516,
1233231,
1256548,
1256572,
},
["Sarments améliorés"] = {
44293,
},
["Horions améliorés"] = {
44295,
},
["Cri psychique amélioré"] = {
44297,
196699,
},
["Mot de l'ombre : Mort amélioré"] = {
44298,
},
["Totem de glèbe amélioré"] = {
44299,
},
["Reduced Blink GCD"] = {
44301,
},
["Reduced Spam Nuke Cast Time"] = {
44302,
},
["Traîneau à chiens"] = {
44303,
},
["Amorce de corde de traîneau à chiens"] = {
44304,
},
["Vous êtes un… ! (effets2)"] = {
44305,
},
["Invocation du traîneau à chiens worg"] = {
44306,
},
["Mush !"] = {
44307,
},
["Corde de traîneau à chiens"] = {
44308,
},
["Contrôle du traîneau"] = {
44309,
},
["Quest - LAB - Generic Short Range Flavor Ping"] = {
44310,
},
["Tête du cavalier invisible"] = {
44312,
},
["Morsure ravageuse"] = {
44313,
},
["Explosion gangrenée"] = {
44314,
158260,
179623,
179662,
180432,
182290,
189075,
191101,
192342,
197222,
200600,
226018,
226491,
229330,
233542,
237742,
239580,
240120,
241295,
250268,
250899,
386609,
1216572,
1289665,
},
["Ne tient pas l'alcool"] = {
44315,
},
["Drake du Néant impitoyable"] = {
44317,
44744,
},
["Rage de mana"] = {
44320,
44321,
204337,
},
["Invocation d'énergie pure"] = {
44322,
46154,
46159,
},
["Chasse à l'épervier"] = {
44323,
44325,
44327,
44407,
44408,
44412,
44419,
44420,
50019,
},
["Saut"] = {
44324,
47018,
71809,
71811,
72431,
81973,
81976,
81982,
82929,
86215,
86859,
101083,
101517,
101527,
101528,
102337,
107214,
109070,
116572,
143448,
143942,
143950,
143952,
148845,
148878,
148879,
148880,
148882,
148887,
149418,
149419,
154052,
164103,
168479,
178262,
198211,
203329,
203332,
213699,
213701,
218584,
220985,
229445,
238661,
238662,
246042,
248225,
260415,
267058,
267059,
267380,
268761,
268767,
268775,
268777,
281076,
285736,
296887,
296888,
297198,
297199,
297200,
297210,
300476,
300486,
305089,
320664,
320958,
326590,
338712,
347550,
348277,
348517,
348530,
367214,
367215,
370165,
370333,
372020,
386569,
392299,
392300,
397493,
397500,
399748,
405378,
405474,
425692,
427316,
427933,
427934,
427945,
427963,
427975,
427976,
429198,
429281,
429282,
430573,
431613,
431862,
433234,
441302,
443079,
449881,
457187,
1238166,
1238859,
1241151,
1243092,
1282099,
1290318,
1290320,
1310154,
1311657,
},
["Énergie pure (passif)"] = {
44326,
},
["Réaction énergétique"] = {
44328,
44335,
44339,
},
["Gangrecristal leurre"] = {
44329,
},
["Excelsior assis"] = {
44330,
},
["Rochers mobiles"] = {
44331,
},
["Fêtard de la fête des Brasseurs - Naine"] = {
44338,
},
["Éclair d'énergie"] = {
44342,
},
["Arcane State"] = {
44347,
},
["Random Rush Periodic"] = {
44350,
},
["Taxi Kyle Radue"] = {
44351,
},
["Visuel de Gangrecristal"] = {
44355,
},
["Descente de bélier - Quête"] = {
44358,
},
["Carquois des mille plumes"] = {
44359,
},
["Aura de la cravache de course"] = {
44360,
},
["Affrontez-moi !"] = {
44361,
103920,
400385,
426561,
},
["Face StringID - Facing Bunny"] = {
44362,
225923,
},
["Nourrir l'épervier des rochers"] = {
44363,
},
["Amorce de l'épervier des rochers"] = {
44364,
},
["Howling Fjord - Quest - Predator Dummy - LAB"] = {
44365,
},
["Howling Fjord - Quest - Predator Dummy Periodic"] = {
44366,
},
["Predator Pursuit Dummy"] = {
44367,
},
["Brewfest - Daily - Relay Race Accept - QUEST - DND"] = {
44368,
},
["Pachyderme rose au format pinte"] = {
44369,
},
["Appel d'un elekk rose"] = {
44370,
},
["Fête des Brasseurs - Créer une cravache à bélier de course (self)"] = {
44371,
},
["Équipe de montage de la fête des Brasseurs - Nain"] = {
44372,
},
["Gangrecristal cosmétique"] = {
44374,
},
["Influence du jeune dragonnet"] = {
44375,
},
["Larguer le fumigène"] = {
44381,
},
["Explosion du tir du canon"] = {
44382,
},
["Aura d'avertissement de géant des tempêtes"] = {
44385,
},
["Son d'avertissement de géant des tempêtes"] = {
44386,
},
["Embuscade d'écorche-dragon"] = {
44387,
},
["Robot réparateur 110G"] = {
44389,
44391,
},
["Explosion de flèche de feu"] = {
44392,
},
["Infusion d'énergie"] = {
44406,
},
["Headless Horseman - Just Looted Water Barrel"] = {
44410,
},
["Rayon du cube"] = {
44411,
},
["Aveuglement"] = {
44415,
46025,
86673,
86788,
86825,
91202,
109672,
118261,
134112,
213535,
219694,
286481,
287706,
319678,
319679,
401905,
403202,
442172,
442173,
},
["Pillage"] = {
44422,
118045,
118047,
118049,
131190,
151797,
155380,
166787,
254389,
295637,
325798,
362928,
427300,
431680,
432526,
432527,
432528,
434747,
437470,
437639,
437682,
437683,
440549,
449066,
1239352,
1239394,
1261772,
},
["Barrage des Arcanes"] = {
44425,
50273,
50804,
56397,
58456,
59248,
59381,
63934,
64599,
64607,
65799,
74374,
76589,
81013,
87845,
90550,
91622,
93661,
105328,
133123,
140539,
145437,
146761,
159338,
159339,
163151,
166604,
166617,
170365,
178023,
178024,
178025,
178026,
180739,
183108,
189358,
194548,
199751,
203767,
209106,
210478,
215999,
216901,
216903,
216904,
216906,
224564,
226731,
227662,
228700,
232673,
241128,
241241,
263163,
263578,
270542,
272449,
279546,
289984,
289985,
289986,
289987,
289998,
290000,
290001,
290007,
291318,
295676,
304049,
321529,
337437,
},
["Explosion de zombie !"] = {
44426,
56528,
322781,
},
["Lunar Festival Cluster Credit Marker"] = {
44429,
},
["Lunar Festival Rocket Credit Marker"] = {
44430,
},
["Etat au sol du cube"] = {
44432,
},
["Invocation de seaux et de fauberts"] = {
44433,
},
["Explosion du cube"] = {
44434,
},
["Swabbin' Soap: Drunken Northsea Pirate Throws Bottle"] = {
44435,
},
["Œuf ramassé"] = {
44437,
},
["Soupe de brochepelle"] = {
44438,
},
["Pilote de suppression d’explosion pyrotechnique"] = {
44448,
},
["Etat de bannissement violet"] = {
44451,
45325,
59055,
61014,
98224,
},
["Délicieux poisson des récifs"] = {
44454,
},
["The Way to His Heart...: Character Script Effect Reverse Cast"] = {
44455,
},
["The Way to His Heart…: Summon Attracted Reef Bull"] = {
44456,
},
["Hozzer Feeds"] = {
44458,
},
["Amour véritable"] = {
44460,
228233,
},
["The Way to His Heart...: Cast Quest Complete on Master"] = {
44462,
},
["The Way to His Heart...: Quest Complete"] = {
44463,
},
["Assemblage Rune-de-fer"] = {
44464,
44465,
44553,
44554,
44564,
44565,
44602,
44603,
44685,
49984,
49985,
49986,
49988,
49989,
49990,
49991,
49992,
},
["Invocation d'un cube d'énergie du Néant (sol)"] = {
44466,
},
["Potion de récupération de plongeur"] = {
44467,
},
["Impact au sol avec nuage de poussière"] = {
44468,
283149,
427193,
},
["Queen Angerboda: Soul Beam"] = {
44473,
},
["Champ d'atténuation de la magie"] = {
44475,
},
["Sceau de courroux"] = {
44480,
44481,
45095,
45096,
46030,
46031,
386901,
386905,
386911,
},
["Jugement de courroux"] = {
44482,
45337,
46033,
},
["Santé puissante"] = {
44492,
},
["Fusées de saut"] = {
44498,
44608,
44626,
44687,
48030,
69070,
142512,
143312,
177632,
177633,
185366,
257764,
326799,
326804,
408034,
465996,
1216202,
1221050,
},
["Iron Rune Construct Credit 01"] = {
44499,
},
["Holiday - Brewfest - Daily - Relay Race - Create Tickets - DND"] = {
44501,
},
["Assemblage Rune-de-fer Visuel de vol"] = {
44502,
},
["Boule de feu des Déshérités"] = {
44503,
},
["Éclair de givre des Déshérités"] = {
44504,
},
["Boire infusion gangrenée"] = {
44505,
},
["Récolteur"] = {
44506,
44507,
},
["Polyvalence exceptionnelle"] = {
44510,
74231,
74237,
},
["Ecole de sorts"] = {
44511,
},
["Création de lingots de sombrefer"] = {
44512,
},
["Assaut supérieur"] = {
44513,
44575,
60763,
},
["Invocation d'un diablotin Lamesoleil"] = {
44517,
48320,
},
["Gangrarmure"] = {
44520,
44977,
79954,
104938,
165735,
386124,
387846,
387847,
418611,
1257302,
},
["Préparation"] = {
44521,
152271,
361332,
361996,
384419,
384438,
384457,
399076,
405326,
439170,
1227656,
1246767,
1249576,
1277933,
1287236,
},
["Brise-glace"] = {
44524,
44525,
188258,
392950,
1285778,
},
["Hate Monster (Spar) (30 sec)"] = {
44526,
},
["Hate Monster (Spar Buddy) (30 sec)"] = {
44527,
},
["Robustesse supérieure"] = {
44528,
},
["Poignarder des Déshérités"] = {
44533,
},
["Frappe des déshérités"] = {
44534,
},
["Gangrefoudre"] = {
44536,
44537,
46048,
46049,
46478,
46479,
46480,
66528,
67888,
102361,
180262,
181266,
183271,
183272,
183273,
184436,
184439,
185127,
193738,
193739,
193740,
218338,
218940,
229121,
229122,
229359,
229360,
231526,
239953,
243233,
247439,
247442,
248700,
248769,
1214650,
},
["Alcool sombrefer"] = {
44540,
},
["Poché"] = {
44541,
},
["Piqué de l'aigle"] = {
44542,
44732,
97315,
},
["Doigts de givre"] = {
44544,
112965,
126084,
},
["Étreinte mortelle"] = {
44547,
},
["Recueil de données"] = {
44550,
44610,
},
["Crédit de recueil de données"] = {
44551,
44611,
},
["Intel. exceptionnelle"] = {
44555,
},
["Entourlouper"] = {
44562,
44609,
},
["Bluff Quest Credit"] = {
44563,
44569,
},
["Énergie gangrenée (cosmétique)"] = {
44574,
},
["Gardevie"] = {
44576,
44578,
},
["Puissance mineure"] = {
44582,
},
["Vitalité supérieure"] = {
44584,
},
["Armure exceptionnelle"] = {
44588,
},
["Esquive excellente"] = {
44591,
74229,
},
["Puiss. des sorts exceptionnelle"] = {
44592,
44629,
},
["Plaie-du-Fléau"] = {
44595,
1226491,
1239184,
1239197,
1239201,
1239205,
1259089,
},
["Injection de poison"] = {
44599,
46046,
237254,
378014,
393949,
},
["Poison injecté"] = {
44600,
46047,
},
["Brewfest - Relay Race - Intro - Assign Kill Credit"] = {
44601,
},
["Enchantement de hâte des sorts"] = {
44604,
},
["Hâte des sorts"] = {
44605,
},
["Explosion supérieure"] = {
44612,
},
["Marcheglace"] = {
44615,
60623,
},
["Commande du vol"] = {
44617,
44618,
44619,
44620,
44641,
44642,
},
["Tueur de géant"] = {
44621,
},
["Super caractéristiques"] = {
44623,
44624,
114524,
},
["Homme d’armes"] = {
44625,
},
["+4 à toutes les caractéristiques"] = {
44627,
},
["Sauvagerie supérieure"] = {
44630,
},
["Armure de l’ombre"] = {
44631,
},
["Agilité exceptionnelle"] = {
44633,
},
["Puissance des sorts sup."] = {
44635,
62948,
},
["Réputation et langue"] = {
44643,
},
["Aura Rune-de-fer"] = {
44652,
44653,
},
["Elekk Dispersion Ray - Kill Credit"] = {
44654,
},
["Renne volant"] = {
44655,
44824,
44825,
44827,
},
["Enquête sur le Nain de fer"] = {
44656,
},
["Destruction de tous les esprits"] = {
44659,
},
["Transformation de Kalecgos en Kalec"] = {
44670,
},
["Camera Shake (No Sound)"] = {
44681,
136286,
136289,
},
["Delicate Sound of Thunder Credit"] = {
44682,
},
["Décollage"] = {
44686,
61516,
98737,
125572,
139021,
139022,
169803,
231930,
282205,
287441,
301177,
374763,
383363,
384752,
404191,
466827,
469194,
1217544,
1227919,
1232705,
1243349,
},
["Panne système"] = {
44688,
44741,
},
["Relay Race Accept Hidden Debuff - DND"] = {
44689,
},
["Amorce de surcharge électrique"] = {
44735,
},
["Effet des fusées de saut"] = {
44737,
},
["Headless Horseman Shade Duration (DND)"] = {
44738,
},
["Placer l'étendard de Kael"] = {
44740,
},
["Hallow's End Candy, Female (DND)"] = {
44742,
},
["Hallow's End Candy, Male (DND)"] = {
44743,
},
["Cristal tracteur"] = {
44749,
},
["Visuel de transformation (grand)"] = {
44750,
},
["Test Crâne de dragon"] = {
44754,
},
["Flocons de neige"] = {
44755,
},
["Tremblement de la caméra - Med"] = {
44762,
},
["Renforts de gants"] = {
44769,
44770,
},
["Vertex Color Yellow"] = {
44772,
284282,
},
["Vertex Dark Red"] = {
44773,
},
["Vertex Color Brown"] = {
44774,
},
["Invocation d'un super proto-drake"] = {
44775,
},
["Foudre mortelle"] = {
44776,
},
["Silencieux mais mortel"] = {
44777,
},
["Prison d'Isuldof"] = {
44778,
},
["Aura de Korf"] = {
44784,
},
["Aura de Fengir"] = {
44785,
},
["Aura de Rodin"] = {
44786,
},
["Rodin's Lightning Bolt (Head)"] = {
44787,
},
["Rodin's Lightning Bolt (Chest)"] = {
44788,
},
["Rodin's Lightning Bolt (L. Hand)"] = {
44789,
},
["Rodin's Lightning Bolt (Base)"] = {
44790,
},
["Rodin's Lightning Bolt (R. Hand)"] = {
44791,
},
["Appel des kvaldirs"] = {
44792,
},
["Diamant brûleciel chaotique"] = {
44794,
},
["Effet critique augmenté de 3%"] = {
44797,
},
["Lancer la balle"] = {
44798,
110557,
110558,
110559,
110576,
110577,
110579,
253418,
266135,
279690,
279691,
279693,
366940,
366950,
366951,
366953,
376310,
388323,
396322,
408121,
465265,
465274,
465277,
465301,
465306,
465308,
473390,
1276702,
1277120,
1277128,
},
["Visuel démoniaque"] = {
44800,
},
["Invisibilité spectrale"] = {
44801,
},
["General Trigger 7 Cone"] = {
44804,
},
["Rage affolée"] = {
44806,
44807,
},
["Rayon de cristal vert"] = {
44808,
},
["Royaume spectral"] = {
44811,
44845,
44852,
46021,
},
["Consommer un bélier"] = {
44812,
},
["En train de manger"] = {
44813,
87351,
161715,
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
455289,
1309724,
},
["Cœur gelé d'Isuldof"] = {
44814,
},
["Lancer balle"] = {
44817,
},
["Interception de balle"] = {
44818,
},
["Hate Monster (Spar Buddy) (>30% Health)"] = {
44819,
},
["Hate Monster (Spar) (<30%)"] = {
44820,
},
["Rebond de la balle sur un joueur"] = {
44821,
},
["Fureur de l'orage"] = {
44826,
55461,
55462,
56277,
62702,
75945,
76232,
88132,
95723,
},
["Croissance automatique"] = {
44834,
62559,
77354,
139217,
179049,
},
["Interruption d'Estropier"] = {
44835,
},
["Culbute"] = {
44848,
170942,
170947,
},
["Snowball Snag"] = {
44849,
},
["Croissance automatique + accélération"] = {
44850,
},
["Croissance précipitée"] = {
44851,
},
["Déphasé"] = {
44855,
},
["Machine éclipsante de Bash'ir"] = {
44856,
},
["Snowball Spray"] = {
44857,
},
["Canalisation de gangresang"] = {
44864,
46319,
65427,
},
["Déflagration spectrale"] = {
44866,
44869,
46648,
85536,
246442,
},
["Epuisement spectral"] = {
44867,
},
["Scryer Portal Master Beam"] = {
44868,
},
["Effet portail : Île du Puits de soleil"] = {
44870,
},
["Sunwell Isle Mana Cell to Portal Beam"] = {
44871,
},
["Anneau de flammes"] = {
44873,
44874,
46842,
},
["Achèvement de la capture du raptor"] = {
44875,
},
["Force Cast - Portal Effect: Sunwell Isle"] = {
44876,
},
["Fusée vivante (maître)"] = {
44877,
},
["Fusée vivante"] = {
44879,
},
["Fusée vivante (cosmétique)"] = {
44880,
},
["Charmer un ravageur"] = {
44881,
},
["Etat charmé du ravageur tranchépine"] = {
44882,
},
["Enfermer"] = {
44883,
45063,
45661,
45662,
45665,
267702,
267707,
271555,
271556,
271569,
},
["Invocation de Gangrebrasier (pré-visuel)"] = {
44885,
46350,
},
["Bâton de la fureur de l'orage"] = {
44886,
},
["Pluie"] = {
44933,
381489,
},
["Sunwell Portal Quests Flag"] = {
44934,
},
["Déterrer une racine de tranchépine"] = {
44935,
},
["Quest - Fel Siphon Dummy"] = {
44936,
},
["Gangresiphon"] = {
44937,
133588,
212673,
217104,
220144,
240952,
1289901,
},
["Attaque de rochers"] = {
44938,
44946,
44965,
44966,
58858,
},
["Attaque au canon"] = {
44939,
45008,
52541,
},
["[DNT] Lovely Fireworks"] = {
44940,
},
["Invocation de racine de tranchépine"] = {
44941,
},
["Placer le drapeau pirate"] = {
44942,
},
["Quest - Living Flare - Unstable"] = {
44943,
},
["Embrasement gangrené"] = {
44944,
},
["Silhouette évanescente"] = {
44945,
},
["Quest - Living Flare - Credit"] = {
44947,
},
["Quest - Living Flare Detonator"] = {
44948,
},
["Tourbillon (main gauche)"] = {
44949,
199851,
347362,
385234,
},
["Vêtements d'hiver verts"] = {
44950,
},
["Bottes d'hiver"] = {
44953,
},
["Vêtements d'hiver rouges"] = {
44958,
},
["Rayon de lieur d'âme"] = {
44963,
},
["Attaque de rochers en feu"] = {
44967,
},
["Quest - Sunwell Daily - Crystal Ward Credit"] = {
44969,
},
["Renfort d'armure en cuir granuleux lourd"] = {
44970,
},
["Hâte d'arc légendaire"] = {
44972,
},
["Activation du cristal de protection"] = {
44981,
},
["Condensateur brisé"] = {
44986,
},
["Décharge du condensateur"] = {
44993,
52494,
136668,
295168,
295169,
295170,
295182,
295183,
295225,
295226,
295228,
295229,
295396,
295397,
295398,
295399,
299102,
300606,
314684,
1215417,
},
["Auto-réparation"] = {
44994,
64383,
},
["Conversion de factionnaire"] = {
44997,
},
["Auto-dégâts"] = {
44998,
},
["Invocation d'un factionnaire converti"] = {
44999,
},
["Effet de réparation"] = {
45000,
},
["Ping Converted Sentry"] = {
45005,
},
["Crédit de factionnaire converti"] = {
45009,
},
["Déflagration des protections"] = {
45012,
45076,
},
["Attaque du gros canon"] = {
45013,
},
["Surcharge du condensateur"] = {
45014,
},
["Boisson de fête"] = {
45019,
45020,
},
["Cidre chaud"] = {
45022,
},
["Consomption gangrenée"] = {
45023,
222958,
223056,
223064,
},
["Frappe corruptrice"] = {
45029,
},
["Empaler l'Émissaire"] = {
45030,
},
["Malédiction d'agonie infinie"] = {
45032,
45034,
45050,
45083,
45084,
45085,
},
["Transformation abyssale"] = {
45033,
},
["Création de flocons de neige"] = {
45036,
},
["Téléporteur de la Légion"] = {
45038,
418557,
},
["Transe de bataille"] = {
45040,
148561,
213857,
213858,
280748,
342139,
1262232,
1262233,
1279777,
},
["Perspicacité au combat"] = {
45041,
74002,
},
["Cercle de puissance"] = {
45042,
45043,
161333,
161547,
},
["Puissance sans limites"] = {
45044,
},
["Amorce d'attaque du gros canon"] = {
45045,
},
["Flammes du destin"] = {
45046,
357343,
357350,
357351,
357352,
357353,
},
["Potion de l'alchimiste fou"] = {
45051,
45061,
},
["Dédain"] = {
45053,
45354,
332585,
355236,
355238,
355240,
1232507,
},
["Augmentation de la douleur"] = {
45054,
},
["Passer outre la faction RobotFête"] = {
45056,
},
["Manœuvres d'évasion"] = {
45057,
45058,
50240,
74160,
},
["Calice des Naaru"] = {
45059,
45064,
},
["Visuel de gangrebrasier"] = {
45068,
},
["Invocation de gangrebrasier"] = {
45069,
},
["Butin de Sorlof"] = {
45070,
},
["Quest - Sunwell Daily - Dead Scar Bombing Run"] = {
45071,
},
["Charges arcaniques"] = {
45072,
},
["Minuscule sporoptère"] = {
45082,
},
["Exalted Shattered Sun Offensive Aura Effect"] = {
45086,
},
["Exalted Shattered Sun Offensive Aura"] = {
45087,
},
["Emissary of Hate Credit"] = {
45088,
},
["Emissary of Despair Credit"] = {
45089,
},
["Emissary of Dread Credit"] = {
45090,
},
["Faction, Entraînement"] = {
45091,
},
["Parasol romantique"] = {
45093,
},
["Pique-nique romantique"] = {
45094,
45102,
45123,
},
["Sacoche de travailleur du cuir"] = {
45100,
},
["Flèche enflammée"] = {
45101,
54381,
54897,
55417,
64439,
74944,
82708,
99058,
106972,
106973,
106979,
106992,
111700,
111717,
111761,
120512,
120524,
126304,
128913,
131241,
135650,
167230,
167699,
224682,
224683,
224684,
254374,
254734,
1225864,
1225865,
1226280,
1226281,
1226621,
},
["Évènement saisonnier – De l’amour dans l’air – Pique-nique romantique périodique"] = {
45103,
},
["Joute"] = {
45105,
},
["Showdown: Goc Kill Credit"] = {
45106,
},
["Orbe de contrôle des Murlocs"] = {
45109,
},
["Esclave verte-branchie libéré"] = {
45110,
},
["Quest - Sunwell Daily - Ship Bombing Run"] = {
45113,
},
["Évènement saisonnier – De l’amour dans l’air – Particule de pique-nique romantique"] = {
45114,
},
["Quest - Sunwell Daily - Ship Bombing Run Bomb"] = {
45115,
},
["Sac des nombreuses peaux"] = {
45117,
},
["Évènement saisonnier – De l’amour dans l’air – Vérification de pique-nique romantique près du panier"] = {
45119,
},
["Holiday - Love is in the Air - Romantic Picnic Meal Eat Visual"] = {
45120,
},
["Holiday - Love is in the Air - Romantic Picnic Drink Visual"] = {
45121,
},
["A la recherche de l'amour"] = {
45124,
61738,
},
["Poulet-fusée"] = {
45125,
45202,
45252,
45255,
},
["Cerf-volant dragon"] = {
45127,
266210,
},
["Lancer un zeppelin en papier"] = {
45129,
65349,
65351,
65357,
},
["Lancer impact d'avion en papier, zeppelin"] = {
45130,
65350,
},
["Création d'un avion en papier, zeppelin"] = {
45131,
},
["Lancer une machine volante en papier"] = {
45133,
},
["Lancer impact d'avion en papier, machine volante"] = {
45134,
},
["Création d'un avion en papier, machine volante"] = {
45135,
},
["Création d'un avion en papier"] = {
45136,
},
["Purification des armes d'Ata'mal"] = {
45149,
},
["Attaque météorique"] = {
45150,
88942,
217949,
233484,
},
["[DNT] Firework"] = {
45152,
},
["Lancer de feu d’artifice"] = {
45153,
},
["Quest - Lose All Hit"] = {
45173,
},
["Cochon doré"] = {
45174,
},
["Cochon argenté"] = {
45175,
},
["Mort trompée"] = {
45181,
},
["Attaque de la Lame de l'aube"] = {
45187,
45188,
45189,
},
["Sonder le champ de lignes telluriques"] = {
45191,
},
["Ficelle du cerf-volant"] = {
45192,
149049,
},
["Invocation d'un faucon-dragon"] = {
45193,
},
["Cerf-volant - La foudre frappe l'aura du cerf-volant"] = {
45197,
},
["Clonez-moi !"] = {
45204,
126240,
188600,
282453,
321748,
434650,
1223732,
},
["Copier arme main gauche"] = {
45205,
},
["Copier arme de main gauche"] = {
45206,
149319,
216225,
},
["Upper Deck - Cerf-volant - Aura d'éclair périodique"] = {
45207,
},
["Summon Lightning Bunny"] = {
45208,
},
[".Cerf-volant - La foudre frappe le joueur"] = {
45209,
},
["Trigger 000 (If Summoned Only)"] = {
45211,
},
["Nuage mortel de Brutallus"] = {
45212,
},
["Visuel du nuage d'éclairs"] = {
45213,
},
["Brise-soleil"] = {
45215,
1253510,
},
["Rituel de puissance"] = {
45217,
45218,
1287153,
},
["Poutre de la porte"] = {
45221,
},
["Visuel d'objet de Zul'Aman"] = {
45222,
},
["Faire résonner le gong"] = {
45225,
45226,
},
["Chute de météore abyssal"] = {
45227,
},
["Pyrogénie"] = {
45230,
76158,
76159,
216259,
218637,
248757,
387095,
387096,
},
["Explosion de feu"] = {
45232,
60871,
92915,
93047,
193337,
194675,
318135,
},
["Volonté focalisée"] = {
45242,
45243,
426401,
},
["Lames de l'ombre"] = {
45248,
245281,
245290,
246329,
246374,
253263,
253264,
253265,
255819,
255846,
255847,
255856,
255857,
255870,
255880,
255881,
255882,
255883,
255884,
255903,
255904,
255905,
255906,
255907,
258932,
},
["Cerf-volant - Ciel - Aura - La foudre frappe le cerf-volant"] = {
45251,
},
["Summon Sky Lightning Bunny"] = {
45253,
},
["Coup déconcertant"] = {
45256,
216246,
216247,
216270,
218262,
},
["Karazhan - Chess - Kill Chest Bunny"] = {
45259,
},
["Karazhan - Chess - Force Player to Kill Bunny"] = {
45260,
},
["Visuel d'Image d'ombre"] = {
45263,
},
["Dissection de baleine du fendeur Bmrglbrm"] = {
45264,
},
["Static Disruption Visual"] = {
45265,
61914,
},
["Rob-fusée"] = {
45266,
407464,
},
["Focalisation de Rob-fusée"] = {
45267,
407465,
},
["La conque vide du roi"] = {
45274,
},
["A une torche enflammée"] = {
45275,
},
["Torche atterrit"] = {
45277,
},
["Costume de rechange du roi Mrgl-Mrgl"] = {
45278,
},
["Winterfin Tadpole Cage Opened - Player Cast"] = {
45279,
},
["Donner torche (sans projectile)"] = {
45280,
},
["Surcharge d’Éclair"] = {
45284,
214816,
290405,
290406,
429711,
},
["Surcharge de Chaîne d’éclairs"] = {
45297,
218558,
290415,
290417,
429654,
},
["Borean Tundra - Valiance Keep Flavor - Queue Global Ping"] = {
45307,
},
["Ancrage ici"] = {
45313,
178822,
1217871,
},
["Torche - Création de torche"] = {
45314,
},
["Surrender... Not!: Cancel Disguise Aura"] = {
45316,
},
["Perte de 10% de la durabilité"] = {
45317,
},
["Brume des Kualdir"] = {
45319,
},
["Vous êtes à nouveau infecté !"] = {
45320,
},
["Rapporter l'artéfact vrykul"] = {
45323,
},
["Don de la compréhension"] = {
45324,
},
["Immobilisé"] = {
45334,
135484,
203239,
213150,
293892,
},
["Blindage lourd de chariotte"] = {
45335,
},
["Surcharge électrique"] = {
45336,
52341,
52492,
59038,
78999,
391967,
394890,
395273,
395278,
},
["Inciter Trigger Threat Trigger"] = {
45339,
},
["Aura de Sombre flamme"] = {
45343,
47300,
},
["Winterfin Tadpole Cage Opened - Cage Cast"] = {
45344,
},
["Sombre flamme"] = {
45345,
},
["Touché par les ténèbres"] = {
45347,
},
["Touché par les flammes"] = {
45348,
46080,
199197,
},
["Quest - Sunwell Daily - Ship Bombing Run Return"] = {
45353,
},
["Item - T7 Melee Trinket Base"] = {
45355,
},
["Calligraphie"] = {
45357,
45358,
45359,
45360,
45361,
45363,
86008,
90441,
110417,
113011,
158748,
195115,
264494,
264495,
},
["Renforcer"] = {
45366,
47257,
79330,
83942,
83943,
152917,
153990,
158638,
159290,
168280,
234794,
234931,
247918,
},
["Cracher du feu"] = {
45369,
376399,
390984,
392279,
},
["Transformation de dame Liadrin"] = {
45372,
},
["Sangrelle"] = {
45373,
45374,
},
["Apprenti scribe"] = {
45375,
},
["Compagnon scribe"] = {
45376,
},
["Expert scribe"] = {
45377,
},
["Artisan scribe"] = {
45378,
},
["Maître scribe"] = {
45379,
},
["Grand maître scribe"] = {
45380,
},
["Plume en argent"] = {
45381,
},
["Parchemin d'Endurance"] = {
45382,
},
["Crachat de feu de la fête"] = {
45385,
},
["Demonic Vapor Spawn Trigger"] = {
45388,
},
["Demonic Vapor Beam Visual"] = {
45389,
},
["Aura de test danseur mât enrubanné"] = {
45390,
},
["Invocation de vapeur démoniaque"] = {
45391,
45392,
},
["Enduit d'arme béni"] = {
45395,
},
["Enduit d'arme vertueux"] = {
45397,
},
["Demonic Vapor Trail Periodic"] = {
45399,
},
["Invocation d'un mort flamboyant"] = {
45400,
},
["Piété"] = {
45401,
326658,
443126,
1246802,
},
["Vapeur démoniaque"] = {
45402,
46931,
},
["Béatitude"] = {
45403,
},
["Fouler aux pieds"] = {
45404,
},
["Test danseur mât enrubanné"] = {
45405,
},
["Holiday - Midsummer, Ribbon Pole Periodic Visual"] = {
45406,
},
["Reveler - Applause/Cheer"] = {
45407,
},
["Reveler Response - Applause/Cheer"] = {
45409,
},
["Invocation de vapeur démoniaque (traces)"] = {
45410,
},
["Vapeur démoniaque (périodique)"] = {
45411,
},
["Calcul des relevés sismiques"] = {
45414,
},
["Mort flamboyant (passif)"] = {
45415,
},
["Pieds de feu"] = {
45416,
},
["Pluie de fleurs d'été"] = {
45417,
},
["Danse de feu"] = {
45418,
66212,
},
["Entoilage nérub'ar"] = {
45419,
},
["Visuel spirale de feu mât enrubanné"] = {
45421,
},
["Invocation de visuel de spirale de feu de mât enrubanné"] = {
45422,
},
["Invocation de Brasero des flammes dansantes"] = {
45423,
},
["Brasero des flammes dansantes"] = {
45426,
},
["Danse du brasero"] = {
45427,
408393,
},
["Clairvoyance des Arcanes"] = {
45431,
293705,
},
["Gardien de la Lumière"] = {
45432,
},
["Etouffer le feu de joie"] = {
45437,
},
["Ouverture d'une prison arcanique"] = {
45441,
},
["Fouet des âmes"] = {
45442,
47106,
50319,
230367,
306225,
306228,
306311,
306315,
306319,
328414,
358079,
},
["Etouffer feu de joie, évènement"] = {
45443,
},
["Bénédiction du feu de joie"] = {
45444,
46366,
},
["Invocation d'un prisonnier des arcanes"] = {
45446,
45448,
},
["Player Force-Cast Summon Arcane Prisoner"] = {
45447,
},
["Sauvetage d'un prisonnier des arcanes"] = {
45449,
},
["Drapeau Chanteguerre"] = {
45450,
168531,
},
["Pierre de foyer cosmétique"] = {
45451,
75128,
83889,
101188,
181040,
1220723,
},
["Arcane Prisoner Kill Credit"] = {
45456,
},
["Holiday - Midsummer, Stamp Out Bonfire, Quest Complete"] = {
45458,
},
["Visuel de canalisation de Feu"] = {
45461,
},
["Mage Hunter Channel"] = {
45465,
},
["Frappe de mort"] = {
45470,
49998,
53639,
71489,
196752,
278223,
282160,
282751,
283525,
283526,
290550,
295906,
},
["[PH] Holiday - Midsummer - Spike - Shake"] = {
45473,
},
["Torche de Ragepoing"] = {
45474,
},
["[PH] Holiday - Midsummer - Spike - Summon"] = {
45475,
},
["[PH] Holiday - Midsummer - Defense"] = {
45476,
},
["Salut de la Lumière"] = {
45478,
},
["Courroux de la Lumière"] = {
45479,
207946,
207947,
207948,
208011,
208039,
219016,
219017,
219070,
219088,
373178,
},
["Force de la Lumière"] = {
45480,
},
["Sunwell Exalted Caster Neck"] = {
45481,
46569,
},
["Sunwell Exalted Melee Neck"] = {
45482,
},
["Sunwell Exalted Tank Neck"] = {
45483,
},
["Sunwell Exalted Healer Neck"] = {
45484,
},
["Saisir un passager"] = {
45485,
61178,
98869,
139012,
139715,
177133,
178405,
193710,
},
["Éclatement de l'œuf"] = {
45490,
},
["Rayon violet nécrotique"] = {
45491,
47848,
145872,
},
["Rayon de toile"] = {
45497,
66325,
69887,
69986,
210550,
441891,
451034,
453981,
457711,
464226,
},
["Explosion de la charge de profondeur à l'hydroglycérine"] = {
45502,
},
["Pose de la charge de profondeur à l'hydroglycérine"] = {
45503,
},
["Libérer un esprit de Kaskala"] = {
45504,
},
["Nerub'ar Sinkhole Credit (SW)"] = {
45505,
45506,
},
["Nerub'ar Sinkhole Credit (SE)"] = {
45507,
45508,
},
["Nerub'ar Sinkhole Credit (NW)"] = {
45509,
45510,
},
["Nerub'ar Sinkhole Credit (NE)"] = {
45511,
45512,
},
["Guerrier Chanteguerre libéré"] = {
45514,
},
["Nerub'ar Web Random Unit"] = {
45515,
45516,
45534,
45535,
},
["Cri de commandement"] = {
45517,
78823,
79733,
80983,
82061,
165750,
225998,
277466,
1295671,
},
["Dispel Freed Soldier Debuff"] = {
45522,
},
["Freed Soldier Debuff"] = {
45523,
},
["Freed Warsong Mage"] = {
45526,
},
["Chaman Chanteguerre libéré"] = {
45527,
},
["Infection nérub'ar"] = {
45530,
},
["Lenteur dévorante"] = {
45531,
},
["Péon Chanteguerre libéré"] = {
45532,
},
["Accomplir le rituel ancestral"] = {
45536,
},
["Cosmetic - Lightning Beam Channel"] = {
45537,
234430,
240106,
},
["Bandage en tisse-givre"] = {
45545,
},
["Bandage épais en tisse-givre"] = {
45546,
},
["Ragoût d'épaulard succulent"] = {
45547,
},
["Menu de mammouth"] = {
45549,
},
["Steak de brochepelle"] = {
45550,
},
["Délice de ver"] = {
45551,
},
["Worg rôti"] = {
45552,
},
["Saucisses de rhinocéros"] = {
45553,
},
["Grand festin"] = {
45554,
57301,
57337,
},
["Méga-menu de mammouth"] = {
45555,
},
["Steak de brochepelle tendre"] = {
45556,
},
["Steak de ver épicé"] = {
45557,
},
["Worg cuit"] = {
45558,
},
["Saucisses de rhinocéros puissant"] = {
45559,
},
["Nagepierre fumé"] = {
45560,
},
["Ossécailles grillé"] = {
45561,
},
["Gobie sauté"] = {
45562,
},
["Rascasse grillée"] = {
45563,
},
["Saumon fumé"] = {
45564,
},
["Méduse pochée"] = {
45565,
},
["Crocs-pointus mariné"] = {
45566,
},
["Rascasse nordique pochée"] = {
45567,
},
["Saumon brûle-langue"] = {
45568,
},
["Pain de raie manta"] = {
45569,
},
["Steak de raie manta impériale"] = {
45570,
},
["Méduse bleue piquante"] = {
45571,
},
["Totem de feu de Magmoth"] = {
45575,
},
["Cosmetic - New Fire Beam Channel (Mouth)"] = {
45576,
},
["Entraves de l'esprit"] = {
45581,
105302,
105304,
},
["Brume de corruption"] = {
45582,
45714,
45717,
45726,
45782,
46411,
},
["Lancer de grenade gnome"] = {
45583,
},
["Mitrailler"] = {
45585,
45633,
45635,
86140,
86143,
86144,
149871,
149964,
149965,
195462,
195465,
195467,
195486,
195491,
195495,
331387,
331388,
366223,
366224,
366279,
},
["Trigger Top Strafe"] = {
45586,
86139,
92751,
},
["Trait de toile"] = {
45587,
45588,
431459,
431552,
431645,
434786,
443427,
449251,
449568,
451113,
457183,
457447,
458226,
},
["Carapace d'Ith'rix"] = {
45593,
},
["Prime-essence d'Impéréen"] = {
45594,
},
["Boiling Point: Churn On Health Range"] = {
45596,
},
["Boiling Point: Simmer On Health Range"] = {
45597,
},
["Boiling Point: Churn Kill Credit"] = {
45598,
},
["Boiling Point: Simmer Kill Credit"] = {
45599,
},
["Appel du tapis"] = {
45600,
45601,
},
["Piloter tapis"] = {
45602,
45603,
},
["Annuler Appel du tapis"] = {
45604,
},
["Vision of Air: Kill Credit"] = {
45605,
},
["Fétiche de Kaganishu"] = {
45606,
},
["Déclencheur du fétiche de Kaganishu"] = {
45607,
},
["Rayon de la nécropole"] = {
45609,
45612,
45613,
45615,
},
["Pollen"] = {
45610,
},
["Chaînes arcaniques"] = {
45611,
},
["Voile du Fléau"] = {
45614,
},
["Détection d'un joueur voilé"] = {
45617,
},
["Trigger Middle Strafe"] = {
45622,
86138,
},
["Trigger Bottom Strafe"] = {
45623,
86136,
92750,
},
["Chaînes arcaniques : forcer l'incantation"] = {
45625,
},
["Chaînes arcaniques : invocation d'un chasseur de mages enchaîné"] = {
45626,
},
["Temple A Credit"] = {
45627,
},
["Temple B Credit"] = {
45628,
},
["Temple C Credit"] = {
45629,
},
["Chaînes arcaniques : canalisation de chaîne"] = {
45630,
},
["Cosmetic - Enslave Chains Self"] = {
45631,
},
["Enslaved Arcane Chains: Character Force Cast"] = {
45632,
},
["Aiguille neurale"] = {
45634,
},
["Brume des kvaldirs"] = {
45636,
50203,
54119,
68085,
228967,
231190,
233887,
240172,
},
["Brume de mer"] = {
45637,
49907,
},
["Jonglage de torche"] = {
45638,
},
["Visions de l'ombre"] = {
45640,
},
["Fleur du feu"] = {
45641,
45642,
},
["Cosmetic - Create Engineering Item"] = {
45643,
},
["Juggle Torch (Catch)"] = {
45644,
},
["Abduction: Quest Completion"] = {
45651,
},
["Placer le totem de la sage Aeire"] = {
45653,
},
["Purification du chaudron"] = {
45655,
},
["Cauldron Purification (Periodic)"] = {
45656,
},
["Ténèbres des mille âmes"] = {
45657,
46605,
238999,
239112,
239129,
239216,
243949,
},
["Appel de la brume"] = {
45658,
66308,
209154,
},
["Lancer une torche PÉRIMÉ"] = {
45660,
},
["Geyser de peste"] = {
45663,
},
["Foudre de la Légion"] = {
45664,
191472,
},
["Mettre feu au cadavre"] = {
45667,
},
["Pétoire Raccourcissante Proto-Typique Ultra-Avancée de Fufute"] = {
45668,
51912,
},
["Juggle Torch (Catch, Quest)"] = {
45671,
},
["Réduit"] = {
45672,
45675,
},
["Plus grand !"] = {
45673,
45674,
1289455,
},
["Juggle Torch (Quest, Missed)"] = {
45676,
},
["Jaune"] = {
45677,
45678,
243762,
261137,
},
["Métamorphose : Fufute Tremblerouage"] = {
45683,
45684,
},
["Hah... : Magnataur On Death 2"] = {
45685,
},
["Hah... : Magnataur Kill Credit"] = {
45686,
},
["Juggle Torch (Quest, Missed, Explosion Visual)"] = {
45690,
},
["Hah... : Magnataur On Death 1"] = {
45691,
},
["Utiliser la torche rohart"] = {
45692,
},
["Torches attrapées"] = {
45693,
},
["Brune du capitaine Rumsey"] = {
45694,
45695,
},
["Donner torche (sans projectile, quête)"] = {
45696,
},
["Ligne de pêche en vrai-argent"] = {
45697,
},
["Flammes de l'échec"] = {
45699,
},
["Ascension du vieux marinier"] = {
45700,
},
["Impact d'aiguille neurale"] = {
45702,
},
["Appel du vieux marinier"] = {
45703,
},
["Naked Caravan Guard - Master Transform"] = {
45713,
},
["Entraînement au lancer de torches"] = {
45716,
46630,
},
["Entraînement au lancer de torches (succès)"] = {
45719,
46651,
},
["A une torche d'entraînement"] = {
45722,
},
["Braseros touchés"] = {
45724,
},
["Display Blood Globe"] = {
45727,
},
["Invocation d'un marron de terre"] = {
45728,
},
["Lancer le marron de terre"] = {
45729,
},
["Hameçon aiguisé"] = {
45731,
},
["Chaînes arcaniques : canalisation de chaîne II"] = {
45735,
},
["Meuhtou voit"] = {
45736,
},
["Fléchette des flammes"] = {
45737,
45740,
45741,
},
["Abduction: Quest Complete (Force Cast)"] = {
45739,
},
["Planter la bannière chanteguerre"] = {
45742,
},
["Suprématie martiale"] = {
45743,
},
["It Was The Orcs, Honest!: Plant Banner Kill Credit"] = {
45744,
},
["Mini-canon chanteguerre"] = {
45745,
45747,
},
["Explosion de fléchette des flammes"] = {
45746,
},
["Larguer une mine chanteguerre"] = {
45749,
45751,
45752,
45753,
45754,
45755,
45756,
45757,
},
["Barrière de mines"] = {
45750,
},
["Déguisement d'orc chanteguerre"] = {
45759,
45760,
45762,
},
["Bris de vide"] = {
45765,
},
["Détonation de mine"] = {
45768,
82702,
440519,
},
["Radiance du puits de soleil"] = {
45769,
},
["Infection du Fléau"] = {
45771,
46708,
},
["Infusion d'ombre"] = {
45772,
71516,
92048,
92050,
170180,
184237,
},
["Cosmetic - Divine Shield Blue"] = {
45775,
},
["Rayon de Salrand"] = {
45777,
},
["Fission de gangrefeu"] = {
45779,
},
["Lancer le détonateur contre le bouclier de Béryl"] = {
45780,
},
["Invocation d'un fiel de gangrefeu"] = {
45781,
46464,
174750,
},
["Clone du reflet sinistre"] = {
45785,
},
["Chaînes d'angoisse"] = {
45788,
},
["Summoning Test Spell"] = {
45789,
},
["Invocation d'un détonateur de béryl"] = {
45791,
},
["Juggle Torch (Other, Slow)"] = {
45792,
},
["Ramer"] = {
45795,
},
["Explosion du bouclier de Béryl"] = {
45796,
},
["Rayonnement orange"] = {
45797,
45857,
},
["Custom 04 State"] = {
45798,
},
["Custom 05 State"] = {
45799,
},
["Custom 08 State"] = {
45800,
},
["Soldat mort"] = {
45801,
},
["Aberration invoquée"] = {
45802,
},
["Custom Impact 06"] = {
45803,
},
["Custom Impact 07"] = {
45804,
},
["Libération de l'aberration"] = {
45805,
45949,
},
["Juggle Torch (Other, Medium)"] = {
45806,
},
["Déverrouillage de la cage du Fléau"] = {
45807,
},
["Chaînes de Har'koa"] = {
45808,
51577,
51579,
},
["Invocation du coffret de Salrand"] = {
45809,
},
["Cosmetic - Egg State"] = {
45814,
},
["Juggle Torch (Other, Fast)"] = {
45816,
},
["Rayon de chaudron de peste"] = {
45820,
},
["Maître de guerre de Glace-sang"] = {
45822,
},
["Maître de guerre de la Tour de la halte"] = {
45823,
},
["Maître de guerre Loup-de-givre ouest"] = {
45824,
},
["Anneau de flamme bleue"] = {
45825,
},
["Maître de guerre Loup-de-givre est"] = {
45826,
},
["Maréchal de Dun Baldar nord"] = {
45828,
},
["Maréchal de Dun Baldar sud"] = {
45829,
},
["Maréchal de Gîtepierre"] = {
45830,
},
["Maréchal de l'Aile de glace"] = {
45831,
},
["Puissance du Vol bleu"] = {
45833,
224119,
},
["Graines purificatrices de Haute-mesa"] = {
45834,
},
["Poudre inhibitrice de Bixie"] = {
45835,
},
["Invocation d'un drake bleu"] = {
45836,
},
["Stop the Plague/There's Something...: Kill Credit"] = {
45837,
},
["Immunité à la Possession du drake"] = {
45838,
},
["La vengeance du vol bleu"] = {
45839,
},
["Voyager sur le navire du Timonier (capitaine)"] = {
45841,
},
["Imprisoned Sorcerer (Quest Invis)"] = {
45842,
},
["Imprisoned Sorcerer (Detect Quest Invis)"] = {
45844,
},
["Frost Channelling"] = {
45846,
75427,
110492,
117435,
176071,
},
["Bouclier du Vol bleu"] = {
45848,
47314,
},
["Tremblement de la caméra - Séisme"] = {
45849,
},
["Ghoul Summons"] = {
45850,
45861,
},
["Cosmetic - Dragon's Breath"] = {
45852,
389126,
},
["Observer les puisards"] = {
45853,
},
["Prisonnier remorqué"] = {
45854,
},
["Nova de gaz"] = {
45855,
},
["Souffle : Hâte"] = {
45856,
49725,
},
["Souffle : Revitaliser"] = {
45860,
},
["Cosmetic - Incinerate to Random Target"] = {
45863,
},
["Projectile d'âme"] = {
45864,
72585,
},
["Corrosion"] = {
45866,
70749,
70751,
202156,
313461,
406891,
406895,
406902,
406946,
407406,
407413,
407433,
407697,
407714,
407806,
419315,
419358,
434579,
439785,
1289611,
},
["Talramas Soul Relay"] = {
45867,
},
["Periodic Random Lightning (20 yd, 1 sec)"] = {
45869,
386106,
},
["Arcane / Lightning Charge Power State"] = {
45870,
},
["Arcane / Lightning Charge Power State (0.1 scale)"] = {
45871,
},
["Etat principal de monte"] = {
45873,
},
["Descente de la monture"] = {
45874,
49249,
162175,
162570,
164493,
165505,
175755,
215641,
226801,
316404,
},
["Chevaucher le kodo"] = {
45875,
},
["Livrer le kodo"] = {
45877,
},
["Jumeau vraiment maléfique"] = {
45878,
},
["Escarpement d'Ambre à Halte de Béryl"] = {
45883,
},
["Invocation du Nuage mortel de Brutallus"] = {
45884,
},
["Brûletin"] = {
45887,
236884,
},
["Focalisation du Brûletin"] = {
45888,
},
["Déflagration du Brûletin"] = {
45889,
},
["Brûletin incendiaire"] = {
45890,
},
["Invocation du reflet sinistre"] = {
45891,
},
["Reflet sinistre"] = {
45892,
330939,
332909,
333979,
339178,
366166,
},
["Classe du reflet sinistre"] = {
45893,
},
["Extra Damage Debuff"] = {
45899,
},
["Frappe de sang"] = {
45902,
52374,
52377,
59130,
60945,
61696,
220890,
240936,
240937,
240939,
},
["Sélectionneur de cible de torche"] = {
45907,
},
["Bouclier de la souffrance"] = {
45908,
50329,
},
["Boule de feu drake mage de guerre"] = {
45913,
},
["Sectionner l'âme"] = {
45917,
45918,
82215,
82219,
82220,
82255,
116278,
117337,
},
["Enlever les drapeaux portés"] = {
45919,
},
["On Getry's Quest"] = {
45924,
},
["Ahune - Summoning Rhyme Aura"] = {
45926,
},
["Invocation d'un ami"] = {
45927,
},
["Ahune - Summoning Rhyme Spell 1"] = {
45928,
},
["Ahune - Summoning Rhyme Spell 3"] = {
45929,
},
["Ahune - Summoning Rhyme Spell, make bonfire"] = {
45930,
},
["Ouverture de la babiole de Grouillebarbouille"] = {
45932,
},
["Ouverture de la babiole de Brouillegargouille"] = {
45933,
},
["Sombre fiel"] = {
45934,
45936,
45943,
45944,
},
["Cosmetic - Chain Lightning (Impact - Self only)"] = {
45935,
},
["Ahune - Summoning Visual 1"] = {
45937,
},
["Ahune - Summoning Visual 1.5"] = {
45938,
},
["Invocation du butin d'Ahune"] = {
45939,
},
["Chaînes de la prison d'Evanor"] = {
45940,
},
["Summon Ahune's Loot Missile"] = {
45941,
},
["Invocation d'Alluvius"] = {
45942,
},
["Ahune - Sol glissant"] = {
45945,
},
["Vous avez glissé !"] = {
45946,
},
["Glisser"] = {
45947,
110207,
134535,
142752,
185642,
185651,
301217,
301227,
301611,
301612,
},
["Couvert de naphte"] = {
45948,
52561,
467848,
},
["Invocation du serviteur 1"] = {
45951,
},
["Invocation du serviteur 2"] = {
45952,
},
["Invocation du serviteur 3"] = {
45953,
},
["Bouclier d'Ahune"] = {
45954,
},
["Minion Despawn Control Aura"] = {
45955,
},
["Signal de l'Alliance"] = {
45956,
45958,
},
["Escorte du déserteur de l'Alliance"] = {
45957,
45961,
45981,
},
["Tempête astrale"] = {
45959,
},
["Éclair de vapeur du Néant"] = {
45960,
},
["Aura de spore-sang"] = {
45962,
},
["Appeler le déserteur de l'Alliance"] = {
45963,
45975,
},
["Find Opening Visual"] = {
45964,
},
["Rayon de chasseurs de fantômes"] = {
45967,
},
["Plane Spot Taken -> Potential Advance Message"] = {
45968,
},
["Plane Spot Available -> Potential Message"] = {
45969,
},
["Plane Check for Available"] = {
45970,
},
["Roquettes terrestres"] = {
45971,
74284,
131000,
},
["Explosion de la bombe"] = {
45972,
65779,
69370,
166680,
273209,
275558,
},
["Invocation d'une machine volante de la Porte d'acier"] = {
45973,
},
["Ouvrir un portail"] = {
45976,
45977,
67864,
200596,
327154,
327625,
327626,
327627,
327628,
327629,
327630,
327631,
352404,
413969,
440131,
},
["Invocation d'une sentinelle du Vide (invocateur)"] = {
45978,
},
["Rayon élémentaire"] = {
45979,
},
["Injecteur transmatière re-maudisseur"] = {
45980,
},
["Summon Refugee Father"] = {
45982,
},
["Player Force Cast"] = {
45983,
46486,
},
["Mains chaudes"] = {
45984,
},
["Toucher enflammé"] = {
45985,
},
["Rôti de spores"] = {
45986,
},
["Malaise de spore-sang"] = {
45987,
},
["Invocation d'une sentinelle du Vide"] = {
45988,
},
["Summon Void Sentinel Summoner Visual"] = {
45989,
},
["Collecte de naphte"] = {
45990,
},
["Invocation d'un collecteur de naphte"] = {
45991,
},
["Taxi - Amber Ledge to Beryl Point Platform"] = {
45992,
},
["Defendo Shot Beam"] = {
45993,
},
["Ouvrir un portail (périodique)"] = {
45994,
},
["Saccage de spore-sang"] = {
45995,
45997,
46010,
},
["Ténèbres"] = {
45996,
46268,
46269,
109413,
116575,
117701,
137382,
137393,
138682,
138683,
138684,
184674,
184682,
196718,
203130,
203131,
209426,
228383,
232006,
232007,
288557,
307807,
309906,
311657,
312160,
320420,
336254,
339511,
340334,
347403,
348426,
360163,
360167,
361628,
397309,
397310,
397311,
398130,
398131,
398132,
444413,
457443,
457504,
462021,
1215813,
1253899,
1268703,
1271537,
1271605,
1271606,
1271649,
1271809,
1276793,
1277239,
1279379,
1279380,
},
["Ténèbres (périodique)"] = {
45998,
},
["Ténèbres (pré-effet)"] = {
45999,
},
["Invocation d'un sombre fiel"] = {
46000,
46001,
46002,
46003,
46004,
46005,
46006,
46007,
46263,
},
["Énergie négative"] = {
46008,
46285,
46289,
230329,
},
["Énergie négative (périodique)"] = {
46009,
46284,
},
["Oil Coat (small)"] = {
46011,
},
["Poison de spore-sang"] = {
46012,
},
["Invocation de dame Evanor"] = {
46013,
},
["Dans les airs"] = {
46014,
412473,
430865,
},
["Rayon noir"] = {
46015,
46016,
72735,
},
["Invocation du Sismo-trembleur"] = {
46017,
},
["Téléportation : Royaume spectral"] = {
46019,
},
["Téléportation : Royaume normal"] = {
46020,
},
["Invocation d'un rescapé de Spumelevier"] = {
46022,
},
["Le Tournevis ultrasonique"] = {
46023,
},
["Robot Reprogrammed Kill Credit"] = {
46027,
},
["Player Force Cast - 55-D Collect-a-tron"] = {
46032,
},
["Invocation du Collect-o-tron 55-D reprogrammé"] = {
46034,
},
["Invocation d'un berserker"] = {
46037,
46040,
},
["Invocation d'un mage de fureur"] = {
46038,
46039,
},
["Invocation d'Elfes de sang (périodique)"] = {
46041,
},
["Invocation d'Elfes de sang (script)"] = {
46050,
},
["Lancer de torche (atterrit)"] = {
46054,
},
["Pénétration des sorts augmentée de 43"] = {
46055,
},
["Player Force Cast - Defendo-tank 66D"] = {
46057,
},
["Invocation du Defendo-tank 66D reprogrammé"] = {
46058,
},
["Pénétration des sorts augmentée de 40"] = {
46060,
},
["Player Force Cast - Scavenge-bot 004-A8"] = {
46062,
},
["Invocation du Robot charognard 004-A8 reprogrammé"] = {
46063,
},
["Escarpement d'Ambre à Frimarra"] = {
46064,
},
["Player Force Cast - Scavenge-bot 005-B6"] = {
46065,
},
["Invocation du Robot charognard 005-B6 reprogrammé"] = {
46066,
},
["Player Force Cast - Sentry Bot 57-K"] = {
46067,
},
["Invocation du Robot-factionnaire 57-K reprogrammé"] = {
46068,
},
["Entraînement au lancer de torches (échec)"] = {
46070,
},
["Invocation d'un rejeton du Vide"] = {
46071,
},
["Pacer l'appât à loup"] = {
46072,
},
["Enlever les torches"] = {
46074,
46084,
},
["Invocation de crottes de loup"] = {
46075,
},
["Archmage Evanor (Quest Invis)"] = {
46076,
},
["Voile du sectateur de la mort"] = {
46077,
},
["Vision vertueuse"] = {
46078,
},
["Detect Archmage Evanor (Detect Quest Invis)"] = {
46079,
},
["Entraînement attraper les torches succès"] = {
46081,
46654,
},
["Juggle Torch (Catch, Quest Accepted)"] = {
46083,
},
["Placer la fausse fourrure"] = {
46085,
},
["Impulsion d'ombre (périodique)"] = {
46086,
},
["Impulsion d'ombre"] = {
46087,
78649,
78650,
},
["Invocation du réfugié solitaire"] = {
46094,
},
["Fureur des sorts"] = {
46102,
},
["Midsummer - Ahune - Summon Minion, Lower"] = {
46103,
},
["Pris au piège !"] = {
46104,
121970,
125822,
125824,
218191,
276755,
356336,
356340,
1246783,
1246979,
},
["Torch Toss (Shadow)"] = {
46105,
},
["Lunettes de soleil fabulosoin XT68"] = {
46106,
},
["Bésicles Porte-justice 3000"] = {
46107,
},
["Lentille fulgurosoin 9000"] = {
46108,
},
["Bésicles lunaires hyper-amplifiées"] = {
46109,
},
["Lunettes d'harmonisation primordiale"] = {
46110,
},
["Holo-binocles d'annihilateur"] = {
46111,
},
["Bésicles gravées aux éclairs"] = {
46112,
},
["Lunettes vise-juste v3.0"] = {
46113,
},
["Lunettes de projection de désordre"] = {
46114,
},
["Lunettes en khorium durci"] = {
46115,
},
["Quadrilunettes coup-de-grâce X44"] = {
46116,
},
["Torch Toss (Shadow), Fast"] = {
46117,
},
["Torch Toss (Shadow), Medium"] = {
46118,
},
["Bénédiction de la SdPA"] = {
46119,
},
["Torch Toss (Shadow), Slow"] = {
46120,
},
["Torch Toss (Shadow), Self"] = {
46121,
},
["Jonc de la puissance forgée"] = {
46122,
},
["Anneau de la vie fluide"] = {
46123,
},
["Bague en khorium durci"] = {
46124,
},
["Pendentif du feu solaire"] = {
46125,
},
["Amulette de la vie fluide"] = {
46126,
},
["Sautoir en khorium durci"] = {
46127,
},
["Protège-mains du feu solaire"] = {
46128,
},
["Mains de la lumière éternelle"] = {
46129,
},
["Robe du feu solaire"] = {
46130,
},
["Robe de la lumière éternelle"] = {
46131,
},
["Gantelets du soleil en cuir"] = {
46132,
},
["Gants de fléchier du phénix"] = {
46133,
},
["Gants de la pénombre immortelle"] = {
46134,
},
["Gantelets d'écailles inondés de soleil"] = {
46135,
},
["Corselet du soleil en cuir"] = {
46136,
},
["Étreinte du phénix"] = {
46137,
},
["Carapace du soleil et de l'ombre"] = {
46138,
},
["Corselet d'écailles inondé de soleil"] = {
46139,
},
["Gantelets bénis par le soleil"] = {
46140,
},
["Poings armés en khorium durci"] = {
46141,
},
["Cuirasse bénie par le soleil"] = {
46142,
},
["Summon Minion Missile, Minion 2"] = {
46143,
},
["Harnois de bataille en khorium durci"] = {
46144,
},
["Gifle du froid"] = {
46145,
46198,
},
["[PH] Ahune  Spanky Hands"] = {
46146,
},
["Karen mange"] = {
46147,
},
["Éclair d'énergie (périodique)"] = {
46156,
},
["Boute-feu de la SdPA"] = {
46157,
46158,
},
["Invocation d’un insigne de pilote"] = {
46166,
},
["Planning for the Future: Create Snowfall Glade Pup Cover"] = {
46167,
},
["Biscuit pour mascotte"] = {
46168,
},
["Détruire une épave de machine volante"] = {
46171,
},
["Summon Minion Missile, Higher"] = {
46176,
},
["Ouverture de tous les portails"] = {
46177,
},
["Visuel transformation projectile"] = {
46178,
46208,
},
["Fusée vivante instable (cosmétique)"] = {
46196,
},
["Fusée-de-néant X-51"] = {
46197,
},
["Fusée-de-néant X-51 X-TREME"] = {
46199,
},
["Mammoth Calf Credit"] = {
46200,
},
["Destruction du piège à mammouth"] = {
46201,
},
["Machine météorologique gobeline"] = {
46203,
},
["Visuel transformation projectile périodique"] = {
46205,
},
["Upper Deck - Monture fusée"] = {
46206,
},
["Invocation d'Entropius"] = {
46217,
},
["Destruction ardente"] = {
46218,
47287,
},
["Sang d'animal"] = {
46221,
46222,
},
["Entropius Cosmetic Spawn"] = {
46223,
},
["ChâtimentTemp"] = {
46224,
},
["Cosmetic - Huge Explosion - Test"] = {
46225,
},
["Médaillon d'immunité"] = {
46227,
},
["Trou noir (passif)"] = {
46228,
},
["Invocation d'un infernal flamboyant"] = {
46229,
},
["Effet Trou noir"] = {
46230,
},
["Mammoth Calf Escort Credit"] = {
46231,
},
["Appel du mammouth orphelin"] = {
46232,
46233,
},
["Empathie envers les bêtes"] = {
46234,
},
["Visuel trou noir 2"] = {
46235,
},
["Visuel fermer ouverture"] = {
46236,
},
["Renvoyer le mammouth orphelin"] = {
46237,
},
["Singularité"] = {
46238,
171346,
171350,
171355,
186549,
362207,
362213,
363634,
363773,
365667,
1217454,
1217457,
},
["Foncer"] = {
46239,
66300,
218890,
},
["Invocation de gangregarde pourfendeur"] = {
46241,
},
["Visuel invocation trou noir"] = {
46242,
},
["Invocation d'un porte-mort ombrépée"] = {
46245,
46246,
},
["Visuel invocation trou noir 2"] = {
46247,
},
["Mammouth laineux mâle"] = {
46260,
},
["Zone de Vide (périodique)"] = {
46262,
},
["Effet de Zone de Vide"] = {
46264,
},
["Visuel pré-effet Zone de Vide"] = {
46265,
},
["Brûler le mana"] = {
46266,
46267,
},
["Invisibilité du nuage d'Oshu'gun"] = {
46272,
},
["Lunettes multiphases"] = {
46273,
46808,
},
["Provocation du ravageur"] = {
46276,
},
["Apporter la douleur"] = {
46277,
46278,
},
["Prendre relevé multiphase"] = {
46281,
},
["Trou noir"] = {
46282,
62168,
62169,
138601,
138605,
169851,
172610,
183790,
186546,
186547,
229042,
229044,
371919,
371920,
371921,
419754,
419761,
419970,
419989,
420104,
420107,
420184,
1214719,
1222199,
1222274,
1222305,
1224400,
1230169,
1232987,
1233399,
1241228,
1246786,
1247807,
1262283,
1290082,
1296955,
1298741,
},
["Razorthorn Pet Dismiss Heartbeat"] = {
46286,
},
["Défense infernale"] = {
46287,
},
["Coup de tentacule"] = {
46290,
93708,
228728,
228730,
228767,
1262008,
},
["Souffle du cataclysme"] = {
46292,
},
["Chant de victoire de K'iru"] = {
46302,
},
["Rage vengeresse"] = {
46305,
},
["Création d'un éclat du feu funeste"] = {
46306,
},
["Scrying Orb Kill Credit"] = {
46307,
},
["Find Opening Impact Visual"] = {
46309,
},
["Lâcher la hallebarde de guerre"] = {
46310,
},
["NPC Juggle Torch (Catch)"] = {
46313,
},
["Ahune - Sol glissant ambiant"] = {
46314,
1249156,
},
["Charge du mammouth"] = {
46315,
55982,
390778,
390780,
391735,
392589,
394014,
},
["Rugissement foudroyant"] = {
46316,
254872,
322093,
},
["Piétinement du mammouth"] = {
46317,
55980,
457660,
},
["Totem capturé crédit maître"] = {
46318,
},
["Slippery Floor Ambient Periodic"] = {
46320,
},
["NPC Juggle Torch"] = {
46321,
102882,
102888,
},
["NPC Juggle Torch (Juggling)"] = {
46322,
},
["Totem capturé (Aux)"] = {
46323,
},
["NPC Juggle Torch (No Catch)"] = {
46325,
},
["NPC Juggle Torch II"] = {
46326,
},
["Totem capturé (Aux2)"] = {
46328,
},
["Sunwell Camera Bind Sight"] = {
46330,
},
["Maître : Oublier les talents"] = {
46331,
},
["Souffle de flammes du solstice d'été"] = {
46332,
},
["Find Opening Beam End"] = {
46333,
},
["Invocation de Nedar"] = {
46335,
},
["Attaque de rayon contre Ahune"] = {
46336,
},
["Déguisement de crabe"] = {
46337,
},
["Invocation de Jenny"] = {
46338,
},
["Déguisement du feu de joie"] = {
46339,
},
["Caisses portées"] = {
46340,
},
["Find Opening Visual Trigger"] = {
46341,
},
["Poser la caisse"] = {
46342,
},
["Téléportation aux Grottes du temps"] = {
46343,
},
["Find Opening Visual Trigger (Channel)"] = {
46345,
},
["Appât irrésistible"] = {
46346,
48580,
},
["Ralentir la créature"] = {
46348,
},
["Fonte du khorium trempé"] = {
46353,
},
["Trigger Jenny Credit"] = {
46357,
},
["Give Jenny Credit"] = {
46358,
},
["Summon Ice Spear Bunny"] = {
46359,
},
["Repousser (Lance de glace)"] = {
46360,
},
["Filet renforcé"] = {
46361,
439412,
455831,
},
["Give Emergency Kit"] = {
46362,
},
["Attaque de rayon contre Ahune 2"] = {
46363,
},
["Prison d'Anveena"] = {
46367,
},
["Souffler dans le cor cénarien"] = {
46368,
},
["Invocation de l'objet lance de glace"] = {
46369,
},
["Aura de contrôle de lance de glace"] = {
46371,
},
["Sélectionneur de cible de lance de glace"] = {
46372,
},
["Windsoul Totem Periodic"] = {
46373,
},
["Aura du totem âmevent"] = {
46374,
},
["An Innocent Disguise: Quest Complete"] = {
46375,
},
["Âme aérienne"] = {
46376,
},
["Totem Kill Credit"] = {
46377,
},
["Windsoul Credt"] = {
46378,
},
["Planter le Totem âmevent"] = {
46379,
},
["Summon Minion Missile, Minion 3"] = {
46382,
},
["Etourdissement cénarien"] = {
46383,
},
["Traiter la peau de caribou"] = {
46387,
},
["Puissance de la tour Loup-de-givre orientale"] = {
46388,
},
["Puissance des Loups-de-givre"] = {
46389,
},
["Honneur des Foudrepiques"] = {
46390,
46391,
},
["Assaut brutal"] = {
46393,
98507,
201139,
201141,
},
["Bombardement de glace"] = {
46396,
},
["Bombarder de glace"] = {
46397,
},
["Ice Bombardment Dest Picker"] = {
46398,
},
["Transfert d'énergie"] = {
46399,
},
["Steam Weapon"] = {
46400,
},
["Cosmetic - Cannon Impact"] = {
46401,
78227,
},
["Ahune resurgit"] = {
46402,
},
["Pierre d'aube rapide"] = {
46403,
},
["Talasite énergique"] = {
46405,
},
["Explosion cinglante"] = {
46406,
46887,
60542,
},
["Minion 2 Beam, Self Root"] = {
46408,
},
["Drain d'énergie d'Anveena"] = {
46410,
},
["Auto-étourdissement d'Ahune"] = {
46416,
},
["Master the Storm: Storm Tempest On Health Range"] = {
46417,
},
["Master the Storm: Storm Tempest Kill Credit"] = {
46418,
},
["Cosmetic - Explosion"] = {
46419,
60081,
64079,
76841,
290828,
290829,
294893,
},
["Event - END"] = {
46420,
},
["Event - Shamans find opening"] = {
46421,
},
["Event - Shamans look for opening"] = {
46422,
},
["Neigeux"] = {
46423,
},
["Puissance de l'orage"] = {
46424,
46432,
},
["Patibulle"] = {
46425,
},
["Chuck"] = {
46426,
},
["Weakness to Lightning: Quest Accept Force Cast"] = {
46429,
},
["Synchroniser les points de vie"] = {
46430,
59413,
},
["Repousser de la claque d'Ahune et neige"] = {
46433,
},
["Display Transport Globe"] = {
46439,
},
["Éclair ténébreux"] = {
46442,
49668,
59004,
170784,
},
["Weakness to Lightning: Kill Credit Direct to Player"] = {
46443,
},
["Weakness to Lightning: Cast on Master Script Effect"] = {
46444,
},
["Weakness to Lightning: Kill Credit from Pet"] = {
46445,
},
["Weakness to Lightning: Cancel Power of the Storm Aura"] = {
46446,
},
["Effet portail : Naxxanar inférieure"] = {
46447,
},
["Portal Effect: Upper Naxxanar"] = {
46448,
47277,
},
["Portal Effect: Temple City"] = {
46449,
},
["Portail : Naxxanar inférieure"] = {
46450,
},
["Portail : Naxxanar supérieure (Horde)"] = {
46451,
},
["Portail : Ville-temple d'En'kilah"] = {
46452,
},
["Froid du grêlon"] = {
46458,
46576,
},
["Marque de l'assassin"] = {
46459,
143480,
145561,
},
["Froid du grêlon, interne"] = {
46465,
},
["Téléportation et transformation"] = {
46473,
},
["Sacrifice d'Anveena"] = {
46474,
},
["Activation du protecteur lamesoleil"] = {
46475,
},
["Protecteur lamesoleil activé"] = {
46476,
},
["Naxxanar Beam 1"] = {
46477,
},
["Bouffée de maladie"] = {
46481,
},
["Naxxanar Beam 2"] = {
46482,
},
["Maladie volatile"] = {
46483,
46484,
},
["Le capturâme de la grande-mère"] = {
46485,
},
["Invocation d'une âme de Gnome"] = {
46488,
},
["Naxxanar Beam 3"] = {
46521,
},
["Explosion glaciale"] = {
46541,
159322,
337049,
337053,
371976,
},
["Aura glaciale"] = {
46542,
46885,
236589,
236590,
373817,
395953,
},
["Invocation d'un chariot"] = {
46545,
},
["Activation du refabricateur interdimensionnel"] = {
46547,
},
["Tape"] = {
46548,
46566,
181305,
185780,
187165,
187167,
236367,
236368,
},
["Transir, modificateur interne"] = {
46549,
},
["Weakness to Lightning: On Quest Complete"] = {
46550,
},
["Tir de tueur"] = {
46557,
},
["Forme du Sacré"] = {
46565,
},
["Rafale de vent"] = {
46568,
138764,
157331,
217185,
226180,
263806,
286540,
314120,
314123,
330389,
385036,
470182,
},
["[DND] Ribbon Pole Dancer XP"] = {
46570,
},
["Brûler les céréales"] = {
46574,
},
["Invocation de céréales de Comté-Lointaine"] = {
46575,
},
["Blessé"] = {
46577,
77619,
96691,
97424,
119812,
120151,
130763,
130851,
138919,
138920,
145350,
146635,
148128,
155569,
163790,
168215,
170027,
182726,
186049,
189201,
190251,
191344,
191483,
197704,
198115,
200536,
208619,
209720,
214528,
218268,
219413,
224111,
224547,
227009,
229079,
233061,
233537,
233839,
235560,
245970,
246309,
250085,
253801,
255521,
255800,
258141,
261835,
267154,
273873,
279598,
282382,
284887,
284888,
297249,
297945,
298676,
298686,
298687,
300342,
303714,
309890,
310672,
316842,
336702,
342271,
350661,
352852,
352980,
354060,
355453,
365354,
370226,
426863,
},
["Givre mortel"] = {
46578,
46579,
46629,
46662,
},
["Cosmetic - Eat"] = {
46581,
394615,
},
["Cosmetic - Drink"] = {
46583,
70620,
},
["Presque mort"] = {
46586,
},
["Lance de glace"] = {
46588,
},
["Ninja Grenade [PH]"] = {
46590,
},
["Contenance héroïque"] = {
46591,
},
["Invocation du lieutenant d'Ahune"] = {
46592,
},
["Wisp Flight Missile and Beam"] = {
46593,
},
["Summon Ice Stone Lieutenant, Trigger"] = {
46595,
},
["Bouclier éternel"] = {
46596,
},
["Diamant tonneterre éternel"] = {
46597,
},
["Ride Vehicle Hardcoded"] = {
46598,
86319,
125095,
125684,
471444,
},
["Jeune phénix"] = {
46599,
179160,
},
["Mana de brûleciel brasillé"] = {
46600,
},
["Diamant brûleciel brasillé"] = {
46601,
},
["Force Wisp Flight Missile"] = {
46603,
},
["Peste en boîte de Tillinghast (leurre)"] = {
46606,
},
["Harponner le drake"] = {
46607,
156973,
},
["Sang de dragon rouge"] = {
46620,
},
["Worg Taxi"] = {
46621,
},
["Summon Ahune's Loot, Heroic"] = {
46622,
},
["Summon Ahune's Loot Missile, Heroic"] = {
46623,
},
["Green Tendril Beam"] = {
46624,
},
["Balayage des ailes"] = {
46625,
46626,
46627,
373725,
373734,
373737,
},
["Faucon-pérégrin blanc rapide"] = {
46628,
},
["Chevaucher le worg"] = {
46631,
},
["Briser la glace"] = {
46637,
46638,
47030,
204710,
388948,
389317,
389319,
389323,
},
["Player Dummy to Blue Drake"] = {
46641,
},
["5000 pièces d'or"] = {
46642,
},
["Faux de givre"] = {
46643,
207230,
283556,
372331,
1230930,
1230933,
1237388,
1237652,
},
["Mettre au maximum la loyauté et la satisfaction du familier"] = {
46649,
},
["Ouvrir la porte arrière de Brutallus"] = {
46650,
46652,
},
["Champion de Hurlenfer"] = {
46655,
46656,
},
["Evacué de Taunka'le"] = {
46657,
46658,
},
["Appel de l'évacué"] = {
46659,
46667,
},
["Brûletin éteint"] = {
46660,
},
["Enorme boule de neige"] = {
46661,
},
["Action aléatoire de l'évacué"] = {
46663,
46669,
},
["Cosmetic - Portal Beam"] = {
46664,
},
["Nexus Portal Beam"] = {
46665,
},
["WOUHOU !"] = {
46668,
98842,
134815,
290058,
290167,
423942,
},
["Monstre de Transborée"] = {
46670,
},
["Déclencheur de capture"] = {
46673,
},
["Soumis"] = {
46675,
75039,
254703,
291289,
339408,
339843,
},
["Traversée de Transborée terminée"] = {
46676,
},
["L'évacué atteint la désoaltion des dragons"] = {
46677,
},
["Vomissement périodique de drake"] = {
46678,
},
["Cosmetic - Low Poly Blue Fire"] = {
46679,
},
["Kébab d'ours grillé"] = {
46684,
},
["Borean Tundra - Quest - Thassarian Flay"] = {
46685,
},
["Création d'un traqueur dimensionnel apprivoisé"] = {
46686,
},
["Steak d'ours juteux"] = {
46688,
},
["Création de la Flamme de Lune-d’Argent"] = {
46689,
},
["Création de la Flamme de l'Exodar"] = {
46690,
},
["Jeune drake soumis"] = {
46691,
},
["Disparition de l'évacué"] = {
46692,
},
["Strip Auras"] = {
46693,
84680,
143049,
},
["Séparation de l'âme"] = {
46695,
232706,
239810,
},
["Remise du drake"] = {
46696,
},
["Bottes-fusées extrêmes légères"] = {
46697,
},
["Ne nécessite pas de munitions"] = {
46699,
},
["Briser"] = {
46700,
187068,
210989,
217073,
234177,
434651,
1262624,
},
["Drake Completion Ping"] = {
46702,
},
["Immolation complète"] = {
46703,
},
["Boule de feu de Raelorasz"] = {
46704,
},
["Destruction de tous les drakes"] = {
46707,
},
["A terminé toutes les quêtes de torches"] = {
46709,
},
["Set Flag: all torch returning quests are complete"] = {
46711,
},
["Transmutation des métaux"] = {
46713,
},
["Transmutation des éléments"] = {
46714,
},
["Transmutation des gemmes"] = {
46715,
},
["Familier traqueur dimensionnel"] = {
46716,
},
["Familier chauve-souris"] = {
46717,
},
["Familier sanglier"] = {
46718,
46758,
},
["Familier charognard"] = {
46719,
},
["Familier félin"] = {
46720,
100330,
},
["Familier faucon-dragon"] = {
46721,
},
["Familier raie du Néant"] = {
46722,
},
["Familier oiseau de proie"] = {
46723,
},
["Familier raptor"] = {
46724,
67424,
67426,
},
["Familier ravageur"] = {
46725,
},
["Familier scorpide"] = {
46726,
},
["Familier serpent"] = {
46727,
},
["Familier araignée"] = {
46728,
},
["Familier serpent des vents"] = {
46729,
},
["Familier loup"] = {
46730,
325767,
},
["Cosmetic - Punch"] = {
46731,
},
["Contrôle de la ponction"] = {
46732,
46733,
},
["Spank - Knock To"] = {
46734,
},
["Spank - Force Bunny To Knock You To"] = {
46735,
},
["Météo personnalisée"] = {
46736,
46737,
46738,
46739,
46740,
},
["Aura de téléportation"] = {
46750,
231399,
231402,
},
["Borean Tundra - Quest - Transform to Valanar"] = {
46753,
},
["Ouverture de la prison arcanique"] = {
46760,
},
["Faction - Hates Self (10 s)"] = {
46761,
},
["Push Arcane Prison"] = {
46764,
},
["Cosmetic - Underwater Blood"] = {
46767,
},
["Soldat endormi"] = {
46769,
},
["Feu liquide d'Elune"] = {
46770,
},
["Incandescence des flammes"] = {
46771,
},
["Planning for the Future: Create Snowfall Glade Pup"] = {
46773,
},
["Figurine de tortue empyréenne"] = {
46775,
},
["Figurine de sanglier en khorium"] = {
46776,
},
["Figurine de cobra cramoisi"] = {
46777,
},
["Figurine de panthère de chantelombre"] = {
46778,
},
["Figurine d'albatros en écume"] = {
46779,
},
["Tortue empyréenne"] = {
46780,
},
["Sanglier en khorium"] = {
46782,
},
["Cobra cramoisi"] = {
46783,
},
["Panthère chantelombre"] = {
46784,
},
["Albatros en écume"] = {
46785,
48983,
},
["Déguisement de fantôme d'Ahune"] = {
46786,
},
["Focalisateur de puissance bleu"] = {
46789,
},
["Slay Loguhn: Quest Complete"] = {
46791,
},
["Slay Loguhn: Quest Completion Script"] = {
46792,
},
["Activation du focalisateur de puissance"] = {
46793,
},
["NPC Appearance - Earthen Ring Alliance"] = {
46794,
},
["NPC Appearance - Earthen Ring Horde"] = {
46795,
},
["Bouclier de flammes bleues"] = {
46796,
},
["Quest - Borean Tundra - Set Explosives Cart"] = {
46797,
},
["Quest - Borean Tundra - Summon Explosives Cart"] = {
46798,
},
["Quest - Borean Tundra - Summon Explosives Cart - Fire"] = {
46799,
},
["Quest - Borean Tundra - Summon Scourge Burrower"] = {
46800,
},
["Ouvrir un portail depuis Shattrath"] = {
46801,
},
["Talasite régalienne"] = {
46803,
},
["Etat bouclier feu sombre"] = {
46804,
},
["Faiblesse de Madregos"] = {
46805,
},
["Transformation de Madregos"] = {
46806,
},
["Faire exploser le fantôme d'Ahune"] = {
46809,
},
["Cœur de gel touché"] = {
46810,
},
["Ouverture du portail"] = {
46811,
318897,
},
["Taxi - de l'ecarpement de Frimarra au bouclier Transitus"] = {
46813,
},
["Frimarra à Transitus"] = {
46814,
},
["Création du totem d'Issliruk"] = {
46816,
},
["Appel d'Entropius"] = {
46818,
},
["Corps d'Entropius"] = {
46819,
},
["Lancer d'arbre"] = {
46820,
},
["Brasier à allumer"] = {
46821,
},
["Embrasement du puits de soleil !"] = {
46822,
71183,
},
["Aura de fin de Madregos"] = {
46823,
},
["Miette du gardien des flammes"] = {
46825,
46826,
},
["Grand danseur du feu"] = {
46827,
},
["Danse du brasero, grand"] = {
46828,
},
["Feu d'artifice et gerbe de flammes du mât enrubanné"] = {
46829,
},
["Aura du lanceur de feux d'artifice du mât enrubanné, long"] = {
46830,
},
["Mana venimeux"] = {
46831,
},
["Eclipse soudaine"] = {
46832,
},
["Colère d'Elune"] = {
46833,
64823,
241243,
},
["Bonus à Rétablissement (Restauration)"] = {
46834,
},
["Aura du lanceur de feux d'artifice du mât enrubanné"] = {
46835,
},
["Pure mort de Shattrath"] = {
46837,
46838,
},
["Lumière aveuglante de Shattrath"] = {
46839,
46840,
},
["La fuite vers l'Île de Quel'Danas"] = {
46841,
},
["Minion Despawner"] = {
46843,
},
["Feu d'artifice du mât enrubanné"] = {
46847,
},
["Fusée de Raelorasz"] = {
46849,
},
["Bonus de Horion sacré"] = {
46851,
58000,
},
["Musique du mât enrubanné"] = {
46852,
46896,
},
["Malygos à Frimarra"] = {
46853,
},
["Portail de gangrefeu"] = {
46875,
},
["Téléportation vers la Halte de l'apogée"] = {
46877,
46881,
},
["Invocation de Repousser de lance de glace"] = {
46878,
},
["Téléportation vers le sanctum de la Sorcière"] = {
46879,
46883,
},
["Téléportation sur le Plateau du Puits de soleil"] = {
46880,
46884,
},
["Invocation de la bouteille d'Ahune"] = {
46888,
},
["Invocation du groupe de 6 d'Ahune"] = {
46889,
},
["Error - Not While Mounted"] = {
46890,
},
["Summon Ahune's Loot, Bottles"] = {
46891,
},
["Summon Ahune's Loot, Heroic, Bottles"] = {
46892,
},
["Impact de rocher"] = {
46895,
47007,
80054,
139281,
},
["Boule de feu de dragon"] = {
46900,
},
["Indicateur de cible (cosmétique)"] = {
46901,
},
["Téléprotation de Malygos"] = {
46902,
},
["Etouffer le feu de joie (Art Kit)"] = {
46903,
},
["Allumer Feu de joie (Art Kit)"] = {
46904,
},
["Invocation d'un objet de collision"] = {
46905,
132606,
196986,
},
["Rayon du capteur tellurique"] = {
46906,
},
["Etat gangreportail boss"] = {
46907,
},
["Poigne du titan"] = {
46917,
49152,
},
["Souffle gelé"] = {
46925,
49888,
},
["Gel du souffle !"] = {
46926,
49886,
},
["Cosmetic - Tranquility"] = {
46928,
234571,
},
["Appel du Flaskataure"] = {
46929,
},
["Cosmetic - Arcane Force Shield (Blue)"] = {
46933,
},
["Cosmetic - Arcane Force Shield (Blue x2)"] = {
46934,
},
["Pêche sur glace"] = {
46935,
377895,
},
["Contrôle capture drapeau"] = {
46936,
46937,
},
["Bave sanglante"] = {
46940,
},
["OCW Silvermoon L70ETC Quest Complete NEW"] = {
46956,
},
["Cosmetic - Stun (Permanent)"] = {
46957,
54852,
68352,
68369,
1234700,
},
["Rayon de ver des Arcanes"] = {
46960,
},
["Summon Ice Chest Bunny"] = {
46961,
},
["OCW Silvermoon L70ETC Dummy NEW"] = {
46962,
},
["Lancer de chemise"] = {
46963,
},
["Kill Ice Chest Bunny"] = {
46964,
},
["Force Players to Kill Ice Chest Bunny"] = {
46965,
},
["Purple Banish State - Breath"] = {
46967,
},
["Ribbon Pole Ground Flower"] = {
46969,
},
["OCW Silvermoon L70ETC On Quest Check"] = {
46970,
},
["Ribbon Pole Ground Flower (Ring)"] = {
46971,
},
["Invocation d'un brûletin d'été"] = {
46972,
},
["OCW Silvermoon L70ETC Cheer"] = {
46974,
},
["Creuser dans la neige"] = {
46976,
46977,
},
["Quest - Borean Tundra - Dusk Taxi"] = {
46978,
},
["Reste submergé"] = {
46981,
},
["Tir de mitrailleur d'éclair"] = {
46982,
},
["Cosmetic - Talk - Test"] = {
46990,
},
["Random Circumference Point Tree Trunk"] = {
46992,
},
["Random Circumference Point Tree Leaf"] = {
46993,
},
["Random Circumference Point Small Tree"] = {
46994,
},
["Quest - Tree Explosion FX Master"] = {
46995,
},
["Taunka - Invisibilité"] = {
46996,
},
["Voir invisibilité taunka"] = {
46997,
},
["Maître de l'Invisibilité de la Désolation des dragons"] = {
46998,
},
["Dragonblight Invisibility Detect"] = {
46999,
},
["Vapeurs nauséabondes"] = {
47002,
110292,
110295,
162501,
162903,
176371,
176373,
176374,
270030,
},
["Création de rocher"] = {
47003,
},
["Fusée de feu d'artifice rouge"] = {
47004,
},
["Lancer un rocher"] = {
47005,
48431,
52272,
52338,
55811,
55818,
57618,
59464,
59733,
62245,
62306,
63484,
65966,
67440,
72768,
78371,
79671,
81632,
82394,
82546,
82547,
83946,
83947,
83948,
84562,
84662,
84769,
85589,
93763,
114906,
124993,
125000,
133008,
139279,
139280,
145569,
148717,
148751,
148752,
148753,
148767,
149042,
149043,
149451,
149831,
150883,
150887,
150894,
150899,
160142,
167680,
167683,
167719,
167723,
168270,
168279,
176225,
177290,
213803,
218588,
220160,
220524,
226228,
232232,
232233,
240018,
244890,
244893,
244988,
244989,
258180,
258181,
258182,
264252,
264259,
269793,
269794,
270663,
270825,
271009,
271915,
274521,
275313,
275314,
276061,
276116,
279436,
279437,
279824,
279992,
280111,
280478,
280481,
280482,
355464,
355465,
},
["Boulder Toss Credit"] = {
47009,
},
["Serment de sang de la Horde"] = {
47010,
},
["Force Cast Budd Summon"] = {
47011,
},
["Don des géants"] = {
47012,
},
["Invocation de Budd"] = {
47013,
96605,
},
["Capacité de concentration de Budd"] = {
47014,
},
["Bélier de la Désolation des dragons"] = {
47015,
47016,
},
["Taunka - Transformation"] = {
47022,
47023,
47024,
},
["Capacité de concentration"] = {
47025,
},
["Budd Dummy 01"] = {
47027,
},
["Taunka - Affrontez-moi"] = {
47028,
},
["Taunka - Prestation de serment"] = {
47029,
},
["Marquer un Troll"] = {
47031,
},
["Furtivité de Budd"] = {
47032,
},
["Allié des Rougecrocs"] = {
47033,
},
["Allié des Givrepattes"] = {
47034,
},
["K.-O."] = {
47035,
471653,
},
["Elekk de guerre rapide"] = {
47037,
},
["Réassemblage du journal"] = {
47039,
},
["Assembler la cage"] = {
47042,
},
["Flûte des anciens"] = {
47043,
},
["Cosmetic - Confused State Visual (Big)"] = {
47044,
},
["Invocation de la cage du chasseur de primes"] = {
47045,
},
["Pierre d'alchimiste de gardien"] = {
47046,
},
["Pierre d'alchimiste d'ensorceleur"] = {
47048,
},
["Pierre d'alchimiste de rédempteur"] = {
47049,
},
["Pierre d'alchimiste d'assassin"] = {
47050,
},
["Emeraude d'écume énergique"] = {
47053,
},
["Emeraude d'écume stable"] = {
47054,
},
["Pyrolithe téméraire"] = {
47055,
},
["Œil de lion rapide"] = {
47056,
},
["Séduction flamboyante"] = {
47057,
},
["Pierre-clé runique"] = {
47058,
},
["Moonrest Highborne: Aggro Archer"] = {
47060,
},
["Prophétie de la plaque runique"] = {
47062,
47063,
47064,
},
["Annulation de Séduction flamboyante"] = {
47065,
},
["Who Are They: Shadowy Initiate Kill Credit"] = {
47068,
},
["Who Are They: Shadowy Laborer Kill Credit"] = {
47069,
},
["Who Are They: Shadowy Advisor Kill Credit"] = {
47070,
},
["Remplacer le Serment de sang"] = {
47093,
},
["Rifle the Bodies: Create Mage Hunter Personal Effects"] = {
47096,
},
["Téléporteur du capteur tellurique"] = {
47097,
47324,
47325,
},
["Ordre d'Oacha'noa"] = {
47098,
},
["Morsure de jormungar"] = {
47099,
56103,
},
["Le brûletin d'été reçoit de l'encens"] = {
47104,
},
["Donner de l'encens au brûletin d'été"] = {
47107,
},
["Annuler Réaction énergétique"] = {
47108,
},
["Invocation de l'image de Drakuru"] = {
47110,
},
["Croissance du Brûletin"] = {
47114,
},
["Script Cast Summon Image of Drakuru"] = {
47117,
},
["Imaginer Drakuru"] = {
47118,
47150,
47317,
47406,
50440,
},
["Drakuru (Quest Invis)"] = {
47119,
},
["Invocation d'un feu follet de Ragnaros"] = {
47120,
},
["Strip Detect Drakuru"] = {
47122,
},
["Invocation d'un brûletin de la fête"] = {
47123,
},
["Emote Etat nage courir"] = {
47127,
},
["Noyau de wyrmebraise"] = {
47128,
},
["Balise totémique"] = {
47129,
47131,
},
["Déployer le sismographe"] = {
47130,
},
["Quête terminée"] = {
47134,
65561,
65670,
115952,
221245,
221253,
221255,
221262,
221265,
232623,
247289,
261514,
295484,
302646,
320815,
321033,
342884,
344543,
344972,
345266,
347486,
347487,
348033,
348034,
348035,
348036,
348037,
348038,
},
["Rayon de Bien-né de Repos-de-lune à Arcanimus"] = {
47137,
},
["Handle: Not on Quest but has Torch Tossing Aura"] = {
47143,
},
["[PH] Teleport: Valgarde -> Menethil"] = {
47144,
},
["[PH] Teleport to Theramore Dock"] = {
47145,
},
["[PH] Teleport: Stormwind -> Valiance Keep"] = {
47146,
},
["[PH] Teleport: Menethil -> Valgarde"] = {
47148,
},
["Script Cast Summon Image of Drakuru 02"] = {
47149,
},
["[PH] Teleport: Valiance Keep -> Stormwind"] = {
47151,
},
["[PH] Teleport: Valiance Keep -> Westguard"] = {
47152,
},
["[PH] Teleport: Westguard -> Valiance Keep"] = {
47153,
},
["Ecrasé !"] = {
47154,
167348,
167357,
167847,
167862,
172129,
172130,
172131,
254876,
},
["[PH] Teleport: Durotar -> Warsong Hold"] = {
47155,
},
["[PH] Teleport: Warsong Hold -> Durotar"] = {
47156,
},
["[PH] Teleport: Vengeance Landing -> Warsong Hold"] = {
47157,
},
["[PH] Teleport: Warsong Hold -> Vengeance Landing"] = {
47158,
},
["Appât à Tu'u'gwar"] = {
47159,
},
["[PH] Teleport: Tirisfal -> Vengeance Landing"] = {
47160,
},
["[PH] Teleport: Vengeance Landing -> Tirisfal"] = {
47161,
},
["[PH] Teleport: Unu'pe -> Moa'ki"] = {
47162,
},
["[PH] Teleport: Moa'ki -> Unu'pe"] = {
47163,
},
["[PH] Teleport: Moa'ki -> Kamagua"] = {
47164,
},
["[PH] Teleport: Kamagua -> Moa'ki"] = {
47165,
},
["Conversion de collecteur des moissons"] = {
47166,
},
["Invocation d'un collecteur converti"] = {
47167,
},
["Force Prison (Blue)"] = {
47169,
},
["Empaler Leviroth"] = {
47170,
},
["Brewfest - Dark Iron Attack - Assign Kill Credit"] = {
47171,
},
["Cosmetic - Underwater Blood (no sound)"] = {
47172,
},
["Brewfest - Dark Iron Attack - Intro -  Assign Kill Credit"] = {
47173,
},
["Infecter le Troll des glaces"] = {
47176,
},
["Plague Effect Self"] = {
47178,
},
["Monsieur Toumou devient le déjeuner"] = {
47184,
},
["Clairvoyance spirituelle"] = {
47189,
},
["Encens spirituel de Toalu'u"] = {
47190,
},
["Brûlotin"] = {
47207,
},
["Burninate Kill Credit"] = {
47208,
},
["Creuse pour trouver de la nourriture"] = {
47209,
47210,
47211,
},
["Invocation d'un ourson"] = {
47212,
},
["Invocation d'un lièvre patte-blanche"] = {
47213,
},
["Effet de Brûlotin"] = {
47214,
},
["Infusion runique"] = {
47215,
48846,
},
["Crocs transperçants"] = {
47216,
330391,
392053,
392054,
461850,
},
["Rage écumante"] = {
47217,
111405,
},
["Téléportation autorisée"] = {
47219,
},
["Ribbon Pole Channel Trigger ERROR msg"] = {
47227,
},
["Parachute d'entraînement de Spumelevier"] = {
47228,
},
["Création du grog noir de Mack"] = {
47244,
},
["Crotte"] = {
47254,
47255,
},
["Brûler la lettre"] = {
47256,
},
["Prison anub'ar"] = {
47272,
},
["Prison de Brume-Glace"] = {
47273,
},
["Invocation de Lourid"] = {
47276,
},
["Portail : Naxxanar supérieure (Alliance)"] = {
47278,
},
["Borean Tundra - Quest - Last Rites Credit"] = {
47279,
},
["Verre brillant"] = {
47280,
},
["Tsunami d'Oacha'noa"] = {
47281,
},
["Couver"] = {
47285,
},
["Engloutir la bière"] = {
47290,
},
["Collecte de sang noir de Yogg-Saron"] = {
47291,
},
["Création de l'Œil des prophètes"] = {
47293,
},
["Invocation d'araignées draknides"] = {
47302,
},
["Invocation d'un envahisseur anub'ar"] = {
47303,
},
["Etendard de bataille chanteguerre"] = {
47304,
},
["Charge explosive toute-puissante"] = {
47305,
47306,
},
["Strip Detect Drakuru 02"] = {
47308,
},
["Quest - Jormungar Explosion Summon Object"] = {
47309,
47924,
47925,
},
["Désarmement de Navrebière"] = {
47310,
},
["Quest - Jormungar Explosion Spell Spawner"] = {
47311,
},
["Invocation de viande de jormungar"] = {
47315,
},
["Script Cast Summon Image of Drakuru 03"] = {
47316,
},
["Invocation d'un mammouth blessé"] = {
47318,
},
["Toss Boulder 2"] = {
47320,
},
["Dragonblight Test Spell 01"] = {
47321,
},
["Generic Dummy  - (10y) - LAB"] = {
47323,
},
["Création d'objet - Parachute d'entraînement de Spumelevier"] = {
47326,
},
["TAR Pedestal - Armor, Cloth & Leather"] = {
47327,
},
["Dans le mille !"] = {
47328,
62173,
65591,
},
["Contrainte runique"] = {
47329,
},
["Giant Aura (Visual)"] = {
47330,
},
["A la sombrebière de la vierge"] = {
47331,
},
["Toss Boulder 3"] = {
47332,
},
["Envoyer première chope"] = {
47333,
176346,
},
["Ley Line Beam (no cast kit)"] = {
47334,
},
["Cyclone Impact Visual (Blue)"] = {
47335,
},
["Mort d'un éleveur de cristal"] = {
47336,
55801,
55803,
55805,
},
["Invocation de l'escorte de bombardier de Spumelevier"] = {
47337,
},
["Téléporter cible Parachute de Spumelevier"] = {
47338,
},
["Envoyer deuxième chope"] = {
47339,
},
["Etourdir de la vierge bierrière"] = {
47340,
},
["Demander deuxième chope"] = {
47344,
},
["Création de la sombrebière de la vierge"] = {
47345,
},
["Champ arcanique"] = {
47346,
},
["TAR Pedestal - Accessories"] = {
47347,
},
["TAR Pedestal - Enchantments"] = {
47348,
},
["TAR Pedestal - Gems"] = {
47349,
},
["TAR Pedestal - General Goods"] = {
47350,
},
["TAR Pedestal - Armor, Mail & Plate"] = {
47351,
},
["TAR Pedestal - Glyph, Cloth & Leather"] = {
47352,
},
["TAR Pedestal - Glyph, Mail & Plate"] = {
47353,
},
["TAR Pedestal - Weapons"] = {
47354,
},
["TAR Pedestal - Arena Organizer"] = {
47355,
},
["TAR Pedestal - Beastmaster"] = {
47356,
},
["TAR Pedestal - Paymaster"] = {
47357,
},
["TAR Pedestal - Teleporter"] = {
47358,
},
["TAR Pedestal - Trainer, Druid"] = {
47359,
},
["TAR Pedestal - Trainer, Hunter"] = {
47360,
},
["TAR Pedestal - Trainer, Mage"] = {
47361,
},
["TAR Pedestal - Trainer, Paladin"] = {
47362,
},
["TAR Pedestal - Trainer, Priest"] = {
47363,
},
["TAR Pedestal - Trainer, Rogue"] = {
47364,
},
["TAR Pedestal - Trainer, Shaman"] = {
47365,
},
["TAR Pedestal - Trainer, Warlock"] = {
47366,
},
["TAR Pedestal - Trainer, Warrior"] = {
47367,
},
["TAR Pedestal - Fight Promoter"] = {
47368,
},
["Send Mug Control Aura"] = {
47369,
},
["Send Mug Target Picker"] = {
47370,
176341,
},
["Sombrebière de la vierge"] = {
47371,
47376,
},
["Send Mug Foam DISABLED"] = {
47372,
},
["Dusk Shaman Ritual State"] = {
47373,
},
["Anneau de contrôle des lignes telluriques"] = {
47374,
},
["Invocation d'un sbire navrebière"] = {
47375,
},
["Etourdir de la vierge bierrière (consommer bière)"] = {
47377,
},
["Gloire des ancêtres"] = {
47378,
},
["Bénédiction de Brume-Glace"] = {
47379,
},
["Bond de Brume-Glace"] = {
47380,
},
["Reagent Check (Frozen Mojo)"] = {
47381,
},
["Invocation de taupes machines de Thor Modan"] = {
47384,
47385,
},
["Reagent Check (Zim'Bo's Mojo)"] = {
47386,
},
["Reagent Check (Desperate Mojo)"] = {
47389,
},
["The Focus on the Beach: Ley Line Focus Bunny Beam"] = {
47390,
},
["Informations des lignes telluriques"] = {
47391,
47473,
47636,
},
["The Focus on the Beach: Quest Complete"] = {
47392,
},
["The Focus on the Beach: Quest Completion Script"] = {
47393,
},
["Bénédiction de Kurun"] = {
47394,
},
["Invisibilité de Brume-Glace"] = {
47395,
},
["Voir invisibilité de Brume-Glace"] = {
47396,
},
["Invocation de la Bogue"] = {
47400,
},
["Ouverture de la prison de Brume-Glace"] = {
47402,
},
["Strip Detect Drakuru 03"] = {
47403,
},
["Thor Modan Mole Machine (Alt)"] = {
47404,
},
["Script Cast Summon Image of Drakuru 04"] = {
47405,
},
["Direbrew's Disarm (precast)"] = {
47407,
},
["Reagent Check (Sacred Mojo)"] = {
47408,
},
["Direbrew's Disarm (grow)"] = {
47409,
},
["Trigger Thor Modan Mole"] = {
47410,
},
["Direbrew's Disarm (spin)"] = {
47411,
},
["Déverrouillage de la prison anub'ar"] = {
47412,
},
["Summon Fizzcrank Bomber Flyby 01"] = {
47413,
},
["Summon Fizzcrank Bomber Flyby 02"] = {
47414,
},
["Souffle givrant"] = {
47415,
57477,
64640,
64649,
143773,
154524,
166636,
223084,
374112,
374166,
374169,
374170,
397048,
415054,
415055,
466560,
},
["Agmar Invisibility"] = {
47417,
},
["Invisibilité d'Agmar"] = {
47418,
},
["Souffle du wyrm de givre"] = {
47420,
47421,
174092,
},
["Appel d'un Chevaucheur de guerre kor'kron"] = {
47423,
},
["Chef d'escadrille kor'kron"] = {
47424,
},
["Frost Wyrm Hunter Visual"] = {
47428,
},
["Indigeste"] = {
47430,
},
["Capturer un rejeton jormungar"] = {
47431,
},
["Vengeance du mineur"] = {
47432,
},
["Grande bleue"] = {
47434,
47438,
},
["Racler le crachat corrosif"] = {
47435,
},
["Plaie de la Bête-chancreuse"] = {
47441,
63507,
},
["Entonnelé !"] = {
47442,
51413,
},
["Hurlement chancreux"] = {
47443,
47444,
},
["Détonnelé"] = {
47445,
},
["Crachat corrosif"] = {
47447,
47611,
238666,
322980,
362480,
445830,
1217633,
1228198,
1291405,
1291478,
1293292,
1293295,
1293979,
1294089,
1295193,
},
["Apparition de goule ressuscitée"] = {
47448,
},
["Force Captured Jormungar Spawn"] = {
47451,
},
["Canalisation du rituel du chaman du Crépuscule"] = {
47452,
},
["Invocation d'un combattant de Spumelevier"] = {
47453,
},
["Trousse médicale de terrain"] = {
47454,
},
["Invocation d'un membre d'une tribu rohart"] = {
47455,
},
["Worgen Transform Spell"] = {
47456,
},
["Worgen Transform - Male"] = {
47457,
},
["Worgen Transform - Female"] = {
47458,
},
["Blue Force Shield State"] = {
47459,
},
["Fizzcrank Pilot - Gett Off Plane"] = {
47460,
},
["Rune-Weaver Channel"] = {
47463,
},
["Auto-étourdissement de goule ressuscitée"] = {
47466,
},
["Amulette de contrôle des lignes telluriques"] = {
47469,
},
["Atop the Woodlands: Ley Line Focus Bunny Beam"] = {
47472,
},
["Strangulation"] = {
47476,
51131,
55314,
55334,
66018,
265639,
320601,
1306144,
},
["Ronger"] = {
47481,
91800,
116069,
260563,
263856,
295953,
},
["Recroquevillement"] = {
47484,
83010,
91838,
},
["Mole Machine Port Schedule"] = {
47489,
},
["Siphon Life Visual"] = {
47503,
},
["Summon Mole Machine PoV Bunny"] = {
47512,
},
["Invocation de la taupe mécanique"] = {
47514,
62899,
62919,
265404,
267936,
},
["Égide divine"] = {
47515,
47753,
},
["Mole Machine Player Hide and Root"] = {
47521,
},
["Mole Machine Port to Grim Guzzler"] = {
47523,
},
["Gel de l'esprit"] = {
47528,
53550,
},
["Ecorce des marcheurs"] = {
47530,
},
["Tremblement de la caméra - Petit"] = {
47533,
105196,
143583,
210428,
},
["Se recroqueville de peur"] = {
47534,
54196,
72321,
342900,
386785,
},
["Extase"] = {
47536,
},
["Pénitence"] = {
47540,
47666,
47750,
47757,
47758,
54518,
54520,
66097,
66098,
69905,
69906,
71139,
163290,
163291,
165721,
171130,
171131,
172098,
172099,
175944,
176067,
176472,
176474,
186499,
186720,
186723,
186724,
196997,
196998,
197419,
198070,
222410,
222411,
222416,
234607,
234611,
241463,
241466,
262878,
262879,
270501,
279093,
279094,
279095,
279096,
279097,
279098,
281469,
284578,
284588,
284593,
284594,
284595,
284596,
286440,
286441,
286461,
315418,
315419,
332737,
1232567,
1232571,
},
["Extraire la puissance"] = {
47542,
48508,
48627,
118018,
119355,
119360,
119387,
122547,
122551,
124014,
124967,
180185,
196090,
216976,
216977,
216978,
216983,
227503,
227961,
227963,
227973,
227974,
227975,
227976,
229576,
229577,
231522,
231541,
231610,
242734,
269116,
332372,
332373,
332376,
332387,
332388,
332403,
332432,
332433,
},
["Prison gelée"] = {
47543,
47854,
287496,
},
["Utgarde Pinnacle Gauntlet Periodic"] = {
47546,
},
["Utgarde Pinnacle Gauntlet Effect"] = {
47547,
},
["Création de l'écorce des marcheurs"] = {
47550,
},
["Nuage givrant"] = {
47563,
47574,
47579,
47593,
47594,
60020,
},
["Renforcer l'arme runique"] = {
47568,
89831,
},
["Strengthen the Ancients: On Interact Dummy to Woodlands Walker"] = {
47575,
},
["Dispersion"] = {
47585,
65544,
79811,
120044,
156868,
164444,
165766,
173206,
201250,
201251,
201257,
286894,
289170,
321233,
373016,
397275,
397276,
397278,
},
["Congelé"] = {
47589,
47591,
76894,
78177,
79335,
127416,
134334,
136892,
143775,
143776,
143777,
159257,
159283,
159350,
185114,
185115,
185116,
206603,
207074,
276748,
285704,
285708,
287159,
287490,
288004,
289963,
289964,
290089,
290090,
314884,
},
["Freezing Cloud Periodic (Left)"] = {
47590,
},
["Freezing Cloud Periodic (Right)"] = {
47592,
},
["Cosmetic - Tecahuna Spirit Beam"] = {
47601,
},
["Invocation de l'ancien roi drakkari"] = {
47602,
},
["Briserune de Gavrock"] = {
47604,
},
["Atop the Woodlands: Quest Complete"] = {
47614,
},
["Atop the Woodlands: Quest Completion Script"] = {
47615,
},
["Inoculation des animaux sauvages"] = {
47627,
47628,
},
["Crachat de venin de Tecahuna"] = {
47629,
},
["Talisman de contrôle des lignes telluriques"] = {
47634,
},
["The End of the Line: Ley Line Focus Bunny Beam"] = {
47635,
},
["The End of the Line: Quest Complete"] = {
47637,
},
["The End of the Line: Quest Completion Script"] = {
47638,
},
["Particules spirituelles (violettes), super grosses"] = {
47651,
},
["Snowfall Elk Credit"] = {
47664,
},
["Arctic Grizzly Credit"] = {
47665,
},
["Réveiller sous-boss"] = {
47669,
},
["Réveiller Gortok"] = {
47670,
},
["Endurance renforcée"] = {
47672,
},
["Déplacer vue liée"] = {
47673,
},
["Accéder à la console de contrôle"] = {
47674,
},
["Inoculé récemment"] = {
47675,
},
["Mole Machine Player Land"] = {
47676,
},
["Tunnel de jormungar (passif)"] = {
47677,
},
["Forage dans la glace (passif)"] = {
47678,
},
["Aggro ancien drakkari"] = {
47681,
},
["Rune Credit 1"] = {
47682,
},
["Rune Credit 2"] = {
47683,
},
["Rune Credit 3"] = {
47684,
},
["Rune Credit 4"] = {
47685,
},
["Chaotic Rift Visual"] = {
47686,
},
["Aura de faille chaotique"] = {
47687,
47733,
},
["Vague d'énergie chaotique"] = {
47688,
},
["Summon Mole Machine Minion Summoner"] = {
47690,
},
["Summon Mole Machine Target Picker"] = {
47691,
},
["Invocation d'une âme en peine arcanique"] = {
47692,
},
["Spawn - Blue Lightning"] = {
47693,
},
["Chaînes de cristal"] = {
47698,
50997,
57050,
},
["Ecorce de cristal"] = {
47699,
},
["Gel de cristal"] = {
47700,
},
["Frapper le gong"] = {
47701,
153376,
},
["Union impie"] = {
47702,
47703,
50254,
},
["Grand Magus Telestra (Arcane) Visual"] = {
47704,
},
["Grand Magus Telestra (Fire) Visual"] = {
47705,
},
["Grand Magus Telestra (Frost) Visual"] = {
47706,
},
["Summon Telestra Clone (Fire)"] = {
47707,
},
["Summon Telestra Clone (Arcane)"] = {
47708,
},
["Summon Telestra Clone (Frost)"] = {
47709,
},
["Invocation de clones de Telestra"] = {
47710,
},
["Telestra Clone Dies (Fire)"] = {
47711,
},
["Telestra Clone Dies (Frost)"] = {
47712,
},
["Telestra Clone Dies (Arcane)"] = {
47713,
},
["Telestra Spawns Back In"] = {
47714,
},
["Modèle d'enchantement"] = {
47715,
},
["Charge de Navrebière"] = {
47718,
},
["Prise de givre"] = {
47722,
47724,
50239,
},
["Barbelés de glace"] = {
47729,
56937,
441380,
441382,
441383,
441385,
},
["Effet du gong"] = {
47730,
},
["Aura d'invocation de faille chaotique"] = {
47732,
47742,
},
["Vague d'énergie chaotique chargée"] = {
47737,
},
["Danse du chevalier de la mort"] = {
47739,
},
["Monde des ombres"] = {
47740,
},
["Créature de l'ombre"] = {
47741,
47749,
},
["Rage de Jin'arrak"] = {
47744,
},
["Fermer les failles"] = {
47745,
},
["Malédiction de Jin'arrak"] = {
47746,
},
["Charger les failles"] = {
47747,
},
["Bouclier des failles"] = {
47748,
},
["Assembler les morceaux des plans"] = {
47752,
},
["Discipline du bouclier"] = {
47755,
197045,
},
["Puits de gravité"] = {
47756,
47765,
79244,
79245,
79249,
79251,
79332,
79333,
83572,
83578,
89496,
92475,
95760,
132965,
175931,
175932,
186085,
225927,
225929,
225938,
246333,
246334,
246335,
246336,
246338,
246339,
249468,
395771,
396051,
396052,
396460,
396477,
396478,
1232394,
1255851,
1255854,
1255855,
1285488,
1285591,
1285594,
1285595,
1285630,
1285936,
1285937,
1285938,
},
["Aura lumineuse de Sombrefer, bleue"] = {
47759,
},
["Aura lumineuse de Sombrefer, rouge"] = {
47760,
},
["Effet de Puits de gravité"] = {
47764,
},
["Cosmetic - Gan'Jo Spirit Beam"] = {
47767,
},
["Headless Horseman Matron Quest Accepted"] = {
47768,
},
["Lancer les dés"] = {
47770,
1259750,
1304225,
},
["Evènement de la matrone"] = {
47771,
},
["Headless Horseman - Quest Credit, 2"] = {
47775,
},
["Un coup de dés"] = {
47776,
95214,
},
["Souffler de la neige"] = {
47778,
},
["Warsong Hold Teleport - Up To Top"] = {
47783,
},
["Warsong Hold Teleport - Down to Ground Level"] = {
47785,
},
["Distinction du seigneur"] = {
47786,
47787,
},
["Esprit gardien"] = {
47788,
48153,
97983,
122845,
289623,
289626,
1247928,
},
["Piège arcanique"] = {
47789,
47790,
199765,
207137,
223784,
223785,
223787,
232986,
232987,
232988,
235914,
235917,
235922,
287411,
1238301,
},
["Lancer de passager"] = {
47792,
62324,
195628,
},
["Invocation d'un golem de guerre"] = {
47794,
},
["Purification par le froid"] = {
47795,
},
["War Golem Charge Credit"] = {
47797,
},
["Invocation des restes de momie"] = {
47798,
},
["Charge War Golem"] = {
47799,
},
["Passenger Proxy Test"] = {
47803,
},
["Rage monumentale"] = {
47806,
},
["Focalisation des soins"] = {
47807,
1247166,
},
["Mine chanteguerre"] = {
47839,
},
["Cosmetic - Purple Ghost Aura"] = {
47840,
},
["Scie à viande"] = {
47849,
47909,
52054,
52055,
},
["Rayon du Fléau"] = {
47850,
},
["Trajet aérien - Bouclier Transitus à l'escarpement d'Ambre"] = {
47851,
},
["Flight Path - Transitus Shield to Warsong Hold"] = {
47852,
},
["Trajet aérien - Bouclier Transitus au donjon de la Bravoure"] = {
47853,
},
["Vitesse supérieure"] = {
47898,
74256,
165491,
177292,
280115,
},
["Super santé"] = {
47900,
},
["Vitalité rohart"] = {
47901,
},
["Sang et tonnerre"] = {
47902,
128206,
128207,
128210,
384277,
},
["Huile de mana exceptionnelle"] = {
47904,
},
["Invocation d'un golem de guerre chargé"] = {
47910,
},
["P.E.M."] = {
47911,
},
["You're a ...! (Parent)"] = {
47912,
},
["You're a...! (NPC)"] = {
47913,
55720,
55721,
55722,
55723,
55724,
55725,
55726,
55727,
},
["Chevaucher le zombie"] = {
47914,
},
["Faire un zombie pestiféré"] = {
47915,
},
["Carburant"] = {
47916,
},
["Contrôles du char de siège"] = {
47917,
47963,
},
["Appeler le déchiqueteur de Xink"] = {
47919,
},
["Déchiqueteur de Xink"] = {
47920,
},
["Lancement de lames de scie"] = {
47921,
},
["Immunité de Marteau-de-fureur"] = {
47922,
},
["Etourdi"] = {
47923,
65918,
78320,
154403,
164106,
167327,
178556,
},
["Vous n'êtes PAS un… ! (joueur)"] = {
47926,
},
["[DND] Force Response - Salute (2. Emote)"] = {
47928,
},
["[DND] Force Response - Salute (1. Target)"] = {
47933,
},
["[DND] Force Response - Salute (0. Aura)"] = {
47934,
},
["Détruire la batterie"] = {
47935,
},
["Pointe de cristal"] = {
47936,
47941,
47942,
47943,
47944,
47947,
57067,
57616,
195320,
201953,
201959,
221312,
394037,
},
["Lame distordue"] = {
47938,
416996,
416998,
417003,
429398,
1240684,
1240709,
},
["Ramasser du bois"] = {
47939,
66795,
160906,
161011,
275164,
},
["Cosmetic - Acid Burn"] = {
47946,
241314,
},
["Invocation d'une pointe de cristal"] = {
47954,
47955,
47956,
47957,
57077,
57078,
57080,
57081,
},
["Pointes de cristal"] = {
47958,
57082,
57083,
200338,
200551,
200571,
224900,
},
["Sauver un soldat blessé"] = {
47962,
},
["Trousse de réparation d'urgence"] = {
47966,
},
["Soldat secouru"] = {
47967,
47968,
},
["Violons accordés !"] = {
47969,
},
["Sang de Loguhn"] = {
47970,
},
["The Liquid Fire of Elune: Blue Fire"] = {
47972,
},
["Rempart du seigneur de guerre"] = {
47975,
},
["Rayon de conversion du Fléau"] = {
47976,
},
["Balai magique"] = {
47977,
},
["Ouvrir la cage de Dun Argol"] = {
47978,
},
["Rappel des passagers"] = {
47980,
},
["Hippogriffe taxi pour Garde-Hiver"] = {
48013,
},
["Cercle démoniaque"] = {
48018,
60854,
62037,
104163,
149989,
227724,
227725,
227726,
227732,
237249,
268358,
1213640,
},
["Cercle démoniaque - Téléportation"] = {
48020,
},
["Cristal d'harmonisation aux lignes telluriques"] = {
48021,
},
["Libérer l'âme"] = {
48022,
},
["Monture du Cavalier sans tête"] = {
48025,
},
["Elekk de guerre noir"] = {
48027,
},
["Reclusive Runemaster Quest Complete"] = {
48028,
},
["Tache de lumière de la vierge bierrière"] = {
48032,
},
["Tache lumineuse de la vierge bierrière noire"] = {
48033,
},
["Détruire un bâtiment de Joug-d'hiver"] = {
48034,
48035,
},
["Invocation de la vierge bierrière"] = {
48041,
68270,
101286,
178422,
286577,
},
["Invocation de la vierge bierrière noire"] = {
48042,
68271,
101285,
286542,
286555,
},
["Orb Visual"] = {
48044,
},
["Utiliser l'appareil photographique"] = {
48046,
},
["Iron Dwarf Snapshot Credit"] = {
48047,
},
["Canalisation de l'orbe"] = {
48048,
},
["You're a ...! (Effects3)"] = {
48050,
},
["Imprégner l'offrande"] = {
48052,
},
["Enraciner"] = {
48053,
99800,
},
["Commencer l'évènement de Gortok"] = {
48055,
},
["Esprit de Compétition : participant (effet)"] = {
48056,
},
["Esprit de Compétition : vainqueur (effet)"] = {
48057,
},
["Fleur de cristal"] = {
48058,
},
["Placer l'offrande"] = {
48059,
50564,
121172,
},
["Jin'arrak Feeds"] = {
48060,
},
["Summon Offering Bunny"] = {
48061,
},
["Déguisement de surveillant Rune-de-fer"] = {
48064,
},
["Cosse"] = {
48082,
},
["Raven Priest Visual"] = {
48083,
},
["Froid intense"] = {
48094,
48095,
},
["Souffle de cristal-de-feu"] = {
48096,
57091,
},
["Réchauffement"] = {
48107,
195989,
201157,
},
["Bonne série !"] = {
48108,
},
["Réduction du temps de recharge de Rapidité de la nature (chaman)"] = {
48109,
},
["Parchemin d'Intelligence"] = {
48114,
},
["Parchemin de Polyvalence"] = {
48116,
},
["Parchemin de rappel"] = {
48129,
48248,
60320,
60321,
60322,
60323,
60324,
60325,
60326,
60327,
60328,
60329,
60330,
60331,
60332,
60333,
60334,
60335,
},
["Haleine empoisonnée"] = {
48133,
59271,
63226,
63551,
144892,
454831,
454832,
470826,
470827,
1307204,
},
["Éclaboussure d’acide"] = {
48136,
59272,
183401,
183407,
183417,
202447,
202448,
},
["Cannibalize Meat Visual"] = {
48141,
},
["Aura oubliée"] = {
48143,
},
["Players Won - A - Summon Dark Iron Dwarf Plans"] = {
48145,
},
["Horseman's Conflagration Sound Throttle"] = {
48148,
},
["Horseman's Conflagration Sound"] = {
48149,
},
["Bunny Immolation"] = {
48150,
},
["Garde corbeau"] = {
48154,
220982,
},
["Esprit de Compétition : participant"] = {
48163,
},
["Esprit de Compétition : vainqueur"] = {
48164,
},
["Feu intérieur"] = {
48168,
165720,
375577,
387017,
423539,
423543,
423547,
427346,
427347,
428916,
428932,
429091,
429103,
429158,
429159,
430189,
444608,
1240031,
},
["Hanter"] = {
48181,
171788,
183357,
1238499,
1238607,
1238767,
1238768,
1238918,
1239196,
},
["Bénédiction de la Lumière"] = {
48183,
54323,
220058,
},
["Canalisation d'Arugal"] = {
48185,
},
["Aura de contrôle de disparition de la vierge bierrière"] = {
48186,
},
["You're a...! (Player Test #2)"] = {
48187,
},
["Flacon de flétrissure"] = {
48188,
},
["You're a ...! (Player Test #2 possess me)"] = {
48192,
},
["Jin'arrak Kill Credit"] = {
48194,
},
["Flagellant émeraude émerge"] = {
48195,
},
["Chancreux"] = {
48196,
178175,
268452,
268459,
323292,
1271199,
},
["Feu vertueux"] = {
48198,
334936,
335481,
338556,
1227162,
1248715,
1307443,
1307446,
1307447,
1307449,
1316402,
1316403,
1316404,
1316405,
1320624,
1320642,
},
["Trouver zombie"] = {
48199,
},
["Aura de soigneur"] = {
48200,
},
["Lancer de chancre"] = {
48201,
287540,
287541,
287542,
},
["Arugal Hulk Out Channel"] = {
48202,
},
["Kodo livré"] = {
48203,
48204,
},
["Bière amère"] = {
48208,
68272,
110168,
118256,
},
["Bombe chancreuse"] = {
48211,
48212,
69582,
71088,
83021,
289897,
289898,
},
["Dragonflayer Crone Fire"] = {
48213,
},
["Mesure de l'énergie"] = {
48218,
},
["Suite de Voleurs"] = {
48221,
48234,
48235,
48236,
48238,
92241,
},
["Écraser"] = {
48222,
48223,
48224,
49639,
50234,
59330,
64146,
64147,
65038,
65201,
73166,
106382,
106384,
106385,
107913,
122082,
122774,
123848,
124068,
137504,
138765,
150660,
151446,
151447,
151963,
152417,
152486,
152489,
152985,
165783,
165956,
165957,
165964,
165965,
166172,
166839,
175012,
180183,
180184,
187819,
188081,
188887,
192373,
195350,
216348,
220626,
226287,
229024,
235935,
250685,
250686,
251450,
257254,
270818,
272348,
272746,
273664,
278193,
303165,
303820,
307471,
307476,
313132,
317027,
326399,
334961,
356888,
358784,
358968,
358969,
372056,
401361,
435794,
445879,
446131,
446136,
450100,
450101,
450102,
450103,
450104,
455975,
456649,
},
["Exécution du prisonnier réprouvé"] = {
48227,
},
["Saisir un squelette"] = {
48232,
48285,
},
["Suite d'Epées"] = {
48239,
48240,
48242,
48244,
92242,
},
["Entaille à la tête"] = {
48245,
},
["Boule de flamme"] = {
48246,
},
["Carte de tarot mystérieuse"] = {
48247,
},
["Lancer de bière de la fête des Brasseurs"] = {
48249,
},
["Feinte risquée"] = {
48250,
},
["Prototype d'aiguille neurale"] = {
48252,
},
["Impact de prototype d'aiguille neurale"] = {
48254,
},
["Rugissement d'affliction"] = {
48256,
59267,
183270,
241962,
253433,
253787,
},
["Appel des flammes"] = {
48258,
76325,
95855,
102153,
102156,
129566,
138607,
180779,
180793,
180794,
180799,
221493,
251411,
251412,
251413,
338303,
1259712,
},
["Rune d'Asvior"] = {
48262,
},
["Vétéran de la troisième guerre"] = {
48263,
316714,
},
["Rune d'Ubbi"] = {
48264,
},
["Avancée de la mort"] = {
48265,
124285,
245256,
311984,
343257,
441749,
441751,
441752,
},
["Préparation du rituel"] = {
48267,
459296,
},
["Caisse de rats"] = {
48268,
},
["Invocation de canaliste rituel 1"] = {
48271,
},
["Let Them Not Rise!: Summon Rat"] = {
48272,
},
["Invocation de canaliste rituel 2"] = {
48274,
},
["Invocation de canaliste rituel 3"] = {
48275,
},
["Rituel de l'Epée"] = {
48276,
54148,
54159,
},
["Frappe rituelle"] = {
48277,
48331,
59930,
},
["Vitesse tourbillonnante"] = {
48279,
},
["Lancer de squelette"] = {
48284,
},
["Entaille grave"] = {
48286,
224701,
},
["Morsure puissante"] = {
48287,
59840,
135340,
210575,
270595,
},
["Coup de masse"] = {
48288,
50731,
123649,
},
["Cravache de l'Assaut"] = {
48290,
},
["Pourriture fétide"] = {
48291,
59300,
193367,
204910,
204911,
228397,
228838,
232408,
},
["Sombre entaille"] = {
48292,
169621,
193211,
247157,
},
["Chaîne de Porte-flamme"] = {
48293,
},
["Plaie"] = {
48294,
48295,
59301,
59302,
193460,
193463,
193465,
193513,
},
["Contrôler l'épandeur de chancre"] = {
48296,
},
["Passer les rênes"] = {
48297,
49285,
},
["Fresh Remounts: Plague Spigot"] = {
48298,
},
["Fresh Remounts: Skeletal Warhorse Transform"] = {
48304,
},
["Gossip NPC Appearance - All, Spirit of Competition"] = {
48305,
},
["Choix d'esprit"] = {
48306,
},
["Canaliser Ymiron -> l'esprit"] = {
48307,
},
["King Spirit 01 Visual"] = {
48308,
},
["Guérison de l'infection"] = {
48309,
},
["Transitus Shield Beam"] = {
48310,
},
["King Spirit 02 Visual"] = {
48311,
},
["King Spirit 03 Visual"] = {
48312,
},
["King Spirit 04 Visual"] = {
48313,
},
["Hyena Stalking Search Periodic"] = {
48314,
},
["Hyena Stalking Search Effect"] = {
48315,
},
["Canaliser l'esprit -> Ymiron"] = {
48316,
},
["Cauchemar"] = {
48319,
96670,
109955,
151174,
162802,
200180,
209769,
209911,
210314,
233168,
373391,
373394,
386648,
},
["Toilettes"] = {
48321,
48339,
},
["Indisposé"] = {
48323,
},
["Indisposé II"] = {
48324,
},
["Invocation de Grom'thar le Portefoudre"] = {
48328,
},
["Création d'ambregraines"] = {
48330,
},
["Singeries !"] = {
48332,
},
["Singeries"] = {
48333,
120210,
120213,
121513,
289050,
},
["Chaînes de Tur"] = {
48334,
48398,
48399,
},
["Toilettes II"] = {
48340,
},
["Indisposé III"] = {
48341,
},
["Auto-immobilisation"] = {
48342,
50839,
58606,
85379,
85751,
88040,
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
287385,
314828,
337501,
342974,
355868,
364535,
383027,
409291,
414666,
433955,
447431,
468674,
1222990,
1291369,
},
["Gémissement"] = {
48343,
393301,
},
["Transitus Shield Beam Branch (L to R)"] = {
48344,
},
["Bombes de poliorcète"] = {
48345,
},
["A Means to an End: Summon Levine Family Termite"] = {
48346,
},
["Bombard the Ballistae: FX Master"] = {
48347,
},
["Emote Parler Exclamation"] = {
48348,
},
["Emote Montrer"] = {
48349,
},
["Bombard the Ballistae: Ballista Bow"] = {
48351,
},
["Bombard the Ballistae: Ballista Frame"] = {
48352,
},
["Bombard the Ballistae: Ballista Missile"] = {
48353,
},
["Bombard the Ballistae: Ballista Wheel"] = {
48354,
},
["Invisibilité de type A de Garde-Hiver"] = {
48355,
},
["Voir Invisibilité de type A de Garde-Hiver"] = {
48356,
},
["Invisibilité de type B de Garde-Hiver"] = {
48357,
},
["Voir Invisibilité de type B de Garde-Hiver"] = {
48358,
},
["Vessie respiratoire de Tua'kea"] = {
48359,
},
["Dégâts"] = {
48360,
106550,
250589,
326667,
332133,
},
["Helpless Wintergarde Villager Aggro Aura"] = {
48361,
48362,
},
["Sauver un villageois"] = {
48363,
},
["Commandant des griffons de Garde-Hiver"] = {
48365,
48404,
},
["Arbre de vie"] = {
48371,
53691,
180987,
193180,
282298,
282976,
},
["Blessure transperçante"] = {
48374,
70278,
81087,
175987,
184252,
191231,
222786,
},
["Transitus Shield Beam Branch (R to L)"] = {
48375,
},
["Coup de marteau"] = {
48376,
52773,
},
["Nightmare Effect"] = {
48379,
},
["Fontaine des esprits"] = {
48380,
48381,
59320,
59321,
},
["Grognements des toilettes"] = {
48382,
},
["Create Spirit Fount Beam"] = {
48385,
},
["Invocation d'une fontaine des esprits"] = {
48386,
},
["Transitus Shield Beam Impact Center"] = {
48387,
},
["Appel d'un griffon de Garde-Hiver"] = {
48388,
},
["Déposer un villageois"] = {
48397,
},
["Carotte et bâton"] = {
48401,
48534,
48556,
},
["Vitesse du corbeau"] = {
48403,
},
["Esprit de Compétition"] = {
48406,
},
["Essence de compétition"] = {
48408,
},
["Détonation runique"] = {
48416,
48419,
55030,
55031,
62526,
62527,
},
["Strip Detect Drakuru 04"] = {
48417,
},
["Termites de la famille Levine"] = {
48427,
},
["Lancer un rocher d'os"] = {
48430,
},
["Eau brûlante de l'apothicaire"] = {
48455,
},
["Fumée du déchiqueteur"] = {
48456,
},
["Etincelles du déchiqueteur"] = {
48457,
},
["Etincelles périodiques du déchiqueteur"] = {
48458,
},
["Aura du déchiqueteur"] = {
48471,
},
["Transform - Stabled Pet Appearance"] = {
48478,
},
["Torche verdoyante"] = {
48481,
},
["Blessures infectées"] = {
48484,
58180,
172733,
177144,
177335,
177336,
202214,
345208,
345209,
354571,
1259113,
},
["Onslaught Deckhand: Water Bucket"] = {
48490,
},
["Tirer une flèche magique"] = {
48497,
48530,
},
["Transform - Valiance Keep Footman Spectator"] = {
48498,
},
["Éclipse (solaire)"] = {
48517,
},
["Éclipse (lunaire)"] = {
48518,
},
["Sinner's Folly Fire Bunny: Periodic Fire Aura"] = {
48522,
},
["Conduire le déchiqueteur"] = {
48533,
60944,
65765,
272851,
283035,
288616,
},
["Court-circuit"] = {
48548,
51832,
52177,
61513,
65865,
257879,
266031,
266032,
266034,
267068,
267069,
277318,
277334,
277338,
291169,
294185,
297127,
297128,
299822,
300879,
301155,
301158,
361544,
397918,
430120,
474487,
474490,
474492,
1299991,
},
["Cendres de Vordrassil"] = {
48549,
},
["Invocation de l'esprit d'Ursoc"] = {
48550,
},
["Marteau-tempête vengeur"] = {
48551,
48552,
48553,
},
["Fouet de brise-ciel"] = {
48555,
},
["Visuel de Furie de l'ombre"] = {
48582,
},
["Frappe de pierre"] = {
48583,
126218,
317877,
419846,
},
["Invocation d'un invocateur d'esprit revanchard"] = {
48586,
48587,
48588,
48589,
},
["Esprits vengeurs"] = {
48590,
},
["Periodic Heal Full Health Self"] = {
48591,
468568,
},
["Invocation d'un esprit revanchard"] = {
48592,
48593,
},
["Invocation de Porte-flamme"] = {
48595,
},
["Esprit meurt"] = {
48596,
},
["Ride Flamebringer Cue"] = {
48598,
},
["Rune de lien"] = {
48599,
48601,
},
["Ride Flamebringer"] = {
48600,
},
["Fer à marquer du grand exécuteur"] = {
48603,
},
["Suralimenter"] = {
48604,
293930,
293938,
299588,
367561,
434415,
446764,
450453,
453617,
468246,
472457,
1260647,
},
["Flamebringer Summon Cue"] = {
48606,
},
["Livraison du déchiqueteur"] = {
48610,
},
["Invocation du fantôme de Dalronn"] = {
48612,
},
["Invocation du fantôme de Skarvald"] = {
48613,
},
["Torture the Torturer: High Executor's Branding Iron Impact"] = {
48614,
},
["Essence d'obsidienne"] = {
48616,
},
["Disparition du déchiqueteur"] = {
48617,
},
["Log Ride Alliance 01"] = {
48621,
},
["Alliance Log Ride 01 Begin"] = {
48622,
},
["Birth Dead Visual"] = {
48624,
},
["Collecte de minerai étrange"] = {
48625,
},
["Invocation de monstres du défi périodique"] = {
48630,
59275,
},
["Summon Ymirjar Warrior - W"] = {
48631,
48632,
},
["Invocation d'un harponneur ymirjar - O"] = {
48633,
},
["Invocation d'un harponneur ymirjar - E"] = {
48634,
},
["Invocation d'un féticheur ymirjar - E"] = {
48635,
},
["Invocation d'un féticheur ymirjar - O"] = {
48636,
},
["Launch Harpoon Trigger"] = {
48641,
},
["Lancer du harpon"] = {
48642,
51368,
292968,
298490,
298493,
},
["Pet Toy - Fetch Ball - Change Action Trigger"] = {
48646,
},
["Miroir magique de la banshee"] = {
48648,
48679,
},
["Pet Toy - Fetch Ball - Come Here"] = {
48649,
},
["Pet Toy - Fetch Ball - Throw Ball"] = {
48650,
173368,
173388,
173409,
},
["Invocation du cheval de Ducal"] = {
48651,
},
["Ducal's Horse Trigger"] = {
48652,
},
["Horse Trigger - NPC"] = {
48653,
},
["The Perfect Dissemblance: Summon Priest's Footman"] = {
48654,
},
["The Perfect Dissemblance: Summon Player's Footman & Credit Credit"] = {
48655,
},
["Huile enflammée"] = {
48677,
48764,
125427,
125428,
126528,
132737,
262612,
278119,
295347,
417499,
417500,
464973,
},
["Monter le cheval de Ducal"] = {
48678,
},
["Invocation d'un worgen de Ruissargent"] = {
48681,
},
["Escape from Silverbrook - Periodic Dummy"] = {
48682,
},
["Escape from Silverbrook Periodic"] = {
48683,
},
["Imprégnation de puissance"] = {
48685,
300968,
},
["Souffle d'Explosion sanglante"] = {
48686,
56840,
},
["The Perfect Dissemblance: Quest Completion Script"] = {
48692,
},
["The Perfect Dissemblance: Quest Completion"] = {
48693,
},
["Etat du bouclier Imprégnation de puissance"] = {
48695,
},
["Invocation d'un esprit de Compétition"] = {
48704,
},
["Pet Toy - Fetch Ball - Has Ball"] = {
48708,
},
["Aura de contrôle Disparition d'esprit de compétition"] = {
48709,
},
["Invocation d'un éclaireur de l'Alliance libéré"] = {
48710,
},
["Garde de destruction"] = {
48711,
},
["Bâtonnet de contrainte"] = {
48712,
},
["Contraint"] = {
48714,
},
["Invocation d'un squelette fumant"] = {
48715,
},
["Invocation d'un assemblage fumant"] = {
48718,
},
["Laisse en corde pour mascotte"] = {
48722,
},
["The Denouncement: Commander Jordan Kill Credit"] = {
48723,
},
["The Denouncement: Commander Jordan On Death"] = {
48724,
},
["The Denouncement: Lead Cannoneer Zierhut Kill Credit"] = {
48725,
},
["The Denouncement: Lead Cannoneer Zierhut On Death"] = {
48726,
},
["The Denouncement: Blacksmith Goodman Kill Credit"] = {
48727,
},
["The Denouncement: Blacksmith Goodman On Death"] = {
48728,
},
["The Denouncement: Stable Master Mercer Kill Credit"] = {
48729,
},
["The Denouncement: Stable Master Mercer On Death"] = {
48730,
},
["Robot-chercheur de Quatreflash"] = {
48731,
},
["Explosion de la mine"] = {
48732,
},
["Pulsation destructrice"] = {
48733,
},
["Barrage de destruction"] = {
48734,
},
["Chauffe de garde de destruction"] = {
48735,
},
["Robot de remplacement"] = {
48737,
},
["Frapper une rune nécromantique"] = {
48738,
},
["Sauveteur aileron-d'hiver"] = {
48739,
},
["Placer la dynamite"] = {
48740,
},
["Bombe de la mine de Garde-Hiver"] = {
48741,
},
["Explosion de la mine de Garde-Hiver"] = {
48742,
},
["Upper Wintergarde Mine Credit"] = {
48744,
},
["Lower Wintergarde Mine Credit"] = {
48745,
},
["Exploiter mine supérieure"] = {
48746,
},
["Exploiter mine inférieure"] = {
48747,
},
["Absorption de l'image"] = {
48748,
},
["Départ de la course de rondin Alliance"] = {
48749,
},
["Image de nécrolyte des profondeurs ardentes"] = {
48750,
},
["Course de rondin Alliance 00"] = {
48751,
},
["Ours pêcheur"] = {
48752,
224216,
245603,
},
["A Fall from Grace: Bell Rung Dummy Aura"] = {
48753,
},
["Teleport to Nexus Rings DND"] = {
48755,
},
["A Fall from Grace: Ring Kissed Dummy Aura"] = {
48756,
},
["A Fall from Grace: Summon High Abbot Landgren"] = {
48757,
},
["Invocation d'une cible de pêche"] = {
48758,
},
["A Fall from Grace: Bunny Force Cast"] = {
48759,
},
["Téléportation à Frimarra DND"] = {
48760,
},
["Image du prêtre du corbeau écarlate"] = {
48761,
48763,
},
["A Fall from Grace: Scarlet Raven Priest Image - Master"] = {
48762,
},
["A Fall from Grace: Quest Completion"] = {
48765,
},
["A Fall from Grace: Quest Completion Script"] = {
48769,
},
["Vision de Serinar"] = {
48770,
},
["A Fall from Grace: Kill Credit"] = {
48771,
},
["Remove Serinar's Disguise and Sight"] = {
48772,
},
["A Fall from Grace: High Abbot Ride Vehicle"] = {
48773,
},
["A Fall from Grace: Quest Accept"] = {
48774,
},
["Rayon de soins"] = {
48775,
98319,
98320,
98321,
98325,
98326,
98327,
133889,
261540,
262631,
},
["Destrier de la mort d'Achérus"] = {
48778,
},
["Démarrer le déchiqueteur"] = {
48779,
},
["Petit feu"] = {
48780,
151561,
174148,
},
["Neltharion's Flame Fire Bunny: Periodic Fire Aura"] = {
48786,
},
["Flamme de Neltharion"] = {
48790,
},
["Fern Feeder Missile"] = {
48791,
},
["Robustesse glaciale"] = {
48792,
58130,
58837,
66023,
292152,
},
["Fern Feeder Missile Effect"] = {
48793,
},
["Lancer le filet"] = {
48794,
54997,
66474,
77682,
133308,
138436,
213977,
274502,
1258139,
},
["Fern Feeder Visual"] = {
48795,
},
["Invisibilité de type C de Garde-Hiver"] = {
48796,
},
["Voir Invisibilité de type C de Garde-Hiver"] = {
48797,
},
["Invisible Stalker Fern Feeder Missile"] = {
48798,
},
["Invisible Stalker Fern Feeder Missile Effect"] = {
48799,
},
["Injecteur de soins runique"] = {
48807,
67489,
},
["Liant-de-mort"] = {
48808,
},
["Liant-de-vie"] = {
48809,
},
["Disparition de l'âme oubliée"] = {
48811,
},
["Rénovation du tirailleur"] = {
48812,
},
["Crédit de mort"] = {
48813,
51111,
70010,
70582,
70584,
70615,
71012,
71451,
75081,
75385,
75515,
76131,
77572,
77683,
78014,
78108,
78282,
78304,
78513,
90430,
91122,
118567,
142678,
180316,
241279,
241336,
249975,
256147,
258667,
318447,
319926,
321172,
347866,
347867,
348067,
348440,
360749,
368717,
368727,
368730,
368833,
368836,
368877,
370395,
371819,
372678,
},
["Voir la Porte de la mort"] = {
48814,
},
["Création d'un élixir de tourbeline"] = {
48828,
},
["Forgotten Peasant Credit"] = {
48829,
},
["Forgotten Rifleman Credit"] = {
48830,
},
["Forgotten Knight Credit"] = {
48831,
},
["Forgotten Captain Credit"] = {
48832,
},
["Rénovation de l'infanterie"] = {
48845,
},
["Fureur farouche"] = {
48848,
144865,
324835,
324836,
327144,
327146,
},
["Rugissement effroyable"] = {
48849,
59422,
143426,
257275,
325549,
380730,
1245765,
1305775,
},
["Morsure vengeresse"] = {
48850,
},
["Frappe du tombeau"] = {
48851,
48852,
59079,
59080,
},
["Pureté guérisseuse"] = {
48855,
},
["Taillades multiples"] = {
48856,
},
["High Commander Halford Wyrmbane: Westguard Keep to Wintergarde Keep Taxi"] = {
48862,
},
["Splendeur guérisseuse"] = {
48863,
},
["Aura des oubliés"] = {
48864,
},
["Grâce parfumée"] = {
48865,
},
["Chanson d'Orik"] = {
48866,
},
["Agitation affolée"] = {
48867,
},
["Rapidité du mande-ciel"] = {
48868,
48874,
},
["Vengeance de Bambina"] = {
48869,
},
["Déclencheur de l'invocation d'araignées draknides"] = {
48870,
},
["Entaille mutilante"] = {
48873,
},
["Marque de la bête"] = {
48876,
48877,
59233,
59237,
},
["Entaille transperçante"] = {
48878,
},
["Clé du déchiqueteur remis à neuf"] = {
48881,
},
["Rédemption des esprits"] = {
48882,
},
["Bonbon à la cannelle pyrotechnique"] = {
48889,
},
["B.I.G.B.A.N.G."] = {
48890,
},
["Bonbon à la menthe verte apaisant"] = {
48891,
},
["Gangrecaramel mou"] = {
48892,
},
["Fumée bleue"] = {
48901,
},
["Runed Giant Run Pulse"] = {
48903,
},
["Runed Giant Run Pulse Effect"] = {
48904,
},
["Who Are They: Lancé par le donneur de quête"] = {
48917,
},
["Geist - Debout sur le mur"] = {
48918,
},
["Geist - Saute du mur"] = {
48919,
},
["Grave morsure"] = {
48920,
279362,
1214068,
},
["Geist - Marche sur le mur"] = {
48930,
},
["Zhévra rapide"] = {
48954,
49322,
},
["Effet d'invocation Parrainez un ami"] = {
48955,
},
["Horde Log Ride 01 Begin"] = {
48960,
},
["Course de rondin Horde 00"] = {
48961,
},
["Éclair de braise périodique"] = {
48964,
},
["Appel du Portebrune"] = {
48966,
48967,
48968,
48969,
48970,
48971,
48973,
140453,
},
["Brûler le cadavre"] = {
48974,
58515,
85555,
136711,
155377,
155379,
155731,
170933,
180071,
252452,
443881,
},
["Lancer une lame de scie"] = {
48984,
65786,
67212,
},
["Sourire étincelant"] = {
49007,
},
["Anéantissement"] = {
49020,
56061,
67725,
72360,
137747,
148785,
149312,
159335,
171715,
171716,
185173,
196316,
204042,
222024,
276113,
283520,
283521,
325461,
445507,
1215568,
1264082,
1264084,
1293553,
1293554,
1293555,
1293556,
1293557,
1293558,
},
["Gueule enragée"] = {
49021,
},
["trapdooropen"] = {
49022,
},
["Arme runique dansante"] = {
49028,
81256,
192566,
377671,
1237032,
1237128,
1264353,
},
["trapdoorclose"] = {
49030,
1318374,
},
["Effet d'autodestruction"] = {
49033,
},
["Changeliche"] = {
49039,
50397,
287081,
},
["Ejection du maître"] = {
49057,
},
["Attaque de Rob-fusée"] = {
49058,
},
["Horde, Hate Monster (Spar Buddy) (>30% Health)"] = {
49059,
},
["Sermon de Hallard"] = {
49061,
49062,
},
["Enflammer le carburant"] = {
49063,
135862,
135868,
135872,
},
["Invocation d'une goule algide"] = {
49068,
},
["Contrôles du char à vapeur"] = {
49078,
},
["Invocation d'un nuage de fumée"] = {
49079,
},
["Inferno rubis"] = {
49080,
49426,
},
["Déposer un soldat"] = {
49081,
},
["Ruby Inferno Strafe Spawn"] = {
49082,
},
["Ruby Inferno Strafe Effect"] = {
49083,
},
["Venture Straggler Credit"] = {
49093,
},
["Expérience hors du corps"] = {
49097,
},
["Grizzly Hills - Quest - Arugal Teleport Back"] = {
49098,
},
["Invocation d'un cadavre de Troll fétide"] = {
49103,
},
["Invocation d'un cadaveur massif"] = {
49104,
},
["Invocation d'un exhalombre ressuscité"] = {
49105,
},
["Véhicule : fusible de l'ogive"] = {
49107,
},
["Déposer un Gnome"] = {
49109,
},
["Placer le discombobulateur du Fléau"] = {
49114,
},
["Surcharge gnomique"] = {
49117,
},
["Explosion gnomique"] = {
49118,
},
["Rayon de feu"] = {
49119,
170509,
184699,
246536,
419300,
420234,
421398,
423258,
423649,
423653,
423656,
428886,
1291473,
},
["Plague Wagon Credit"] = {
49122,
},
["Plague Wagon Kill Credit"] = {
49123,
},
["Test Quest Credit - Exit Vehicle Spell"] = {
49124,
},
["Infecter le Troll"] = {
49125,
},
["Réanimation d'une goule"] = {
49126,
},
["Canalisation de l'évènement d'Arugal"] = {
49128,
},
["Canalisation de la rotation d'Arugal"] = {
49129,
},
["Arugal Event Invisibility"] = {
49130,
},
["Out of Body Experience Quest Credit"] = {
49131,
},
["Ember Flame (Burning Corpse)"] = {
49132,
},
["Disparition des passagers 2, 3, 4"] = {
49133,
},
["Fléchette tranquillisante"] = {
49134,
286378,
465183,
468009,
474272,
1217095,
1267019,
1292893,
1293370,
1293459,
1293461,
},
["Tatjana Ping"] = {
49135,
},
["Monter le cheval de Tatjana"] = {
49138,
},
["Tatjana's Horse Exit Spell"] = {
49159,
},
["Invocation de Tatjana"] = {
49162,
},
["Instabilité perpétuelle"] = {
49163,
459376,
459461,
},
["Lycanthropie"] = {
49170,
},
["Instabilité violente"] = {
49171,
},
["Esprit du loup"] = {
49172,
49173,
49180,
260878,
260881,
260882,
},
["Chevaucher l'ogive à turbopropulsion"] = {
49177,
},
["Invocation d’un éleveur de cristal"] = {
49179,
},
["Fusible de l'ogive"] = {
49181,
},
["Rafale hurlante"] = {
49184,
53536,
61061,
61066,
79896,
107116,
165740,
172750,
237680,
283498,
283501,
310386,
314864,
315937,
316800,
},
["Mitrailleuse de la 7e Légion"] = {
49190,
49191,
},
["Drake du Néant vengeur"] = {
49193,
},
["Flèche de rubis"] = {
49197,
},
["Flèche de rubis (périodique)"] = {
49199,
},
["Invocation d'une gargouille"] = {
49206,
52602,
61777,
},
["Defending Wyrmrest Temple: Summon Wyrmrest Defender"] = {
49207,
},
["Ember Flame Strafe Spawn"] = {
49209,
},
["Ember Flame Strafe Effect"] = {
49210,
},
["Flamme de braise"] = {
49211,
},
["Defending Wyrmrest Temple: Character Script Cast From Gossip"] = {
49213,
},
["Auto-destruction"] = {
49215,
49216,
64610,
64611,
64612,
64613,
},
["Début de la séquence d'auto-destruction"] = {
49218,
},
["Création d'air éternel"] = {
49234,
},
["Déflagration de rubis"] = {
49241,
},
["Création de feu éternel"] = {
49244,
},
["Création d'eau éternelle"] = {
49245,
},
["Création d'ombre éternelle"] = {
49246,
},
["Création de vie éternelle"] = {
49247,
},
["Création de terre éternelle"] = {
49248,
},
["Ejection de l'ogive"] = {
49251,
},
["Fonte du cobalt"] = {
49252,
},
["Monture de défenseur du Repos du ver"] = {
49256,
},
["Bateau de l'Alliance à torpille"] = {
49257,
},
["Fonte de la saronite"] = {
49258,
},
["Disparition du pilote"] = {
49259,
},
["Descente du passager"] = {
49261,
50077,
50078,
50079,
50080,
50081,
},
["Warhead Eject Kill Credit"] = {
49262,
},
["Vitesse flamboyante"] = {
49264,
57092,
66179,
101483,
108843,
116592,
126305,
255718,
307055,
389178,
},
["Suspendre la carotte sauvage"] = {
49266,
},
["Mount Mustang Cue"] = {
49267,
},
["Chevaucher un mustang des hautes-terres"] = {
49282,
},
["Passager d'un griffon de Garde-Hiver"] = {
49288,
},
["Invocation d'un Cogn’Baff de course"] = {
49289,
},
["Explosion torpille"] = {
49290,
},
["Corruption de rubis"] = {
49292,
101732,
},
["Heurt de bolide"] = {
49293,
},
["Slam to ME"] = {
49294,
49298,
},
["Heurt réussi"] = {
49296,
},
["Collision du Cogn’Baff"] = {
49297,
},
["Racer Slam, find Target"] = {
49299,
},
["Racer Slam Hit Destination"] = {
49302,
},
["Vol + Vitesse"] = {
49303,
},
["Invocation d'un nécromancien algide"] = {
49304,
},
["Teleport to Boss 1 DND"] = {
49305,
},
["Régénération de mana complète"] = {
49307,
},
["Utgarde Pinnacle Guantlet Reset Check"] = {
49308,
},
["Proximity Mine Visual"] = {
49310,
},
["Proximity Mine Pulse Visual"] = {
49311,
},
["Apprivoise un brochepelle"] = {
49312,
},
["Proximity Mine Area Aura"] = {
49313,
},
["Défenseur du Repos du ver appelé"] = {
49314,
},
["Canon de glace"] = {
49315,
49316,
},
["Players Won - H - Summon Dark Iron Dwarf Plans"] = {
49318,
},
["Effrayer un mustang des hautes-terres"] = {
49319,
},
["Remove Proximity Visual Aura"] = {
49320,
},
["Proximity Mine Explosion"] = {
49321,
},
["Highland Mustang Spooking Credit"] = {
49323,
},
["Racer Slam Hit (Timing Missile)"] = {
49324,
},
["Racer Slam, resolve"] = {
49325,
},
["Racer Slam, death scene: Driver"] = {
49326,
},
["Racer Slam, death scene: debris"] = {
49327,
},
["Racer Slam, death scene, Driver Over"] = {
49328,
},
["Invocation d'une goule algide attaquante"] = {
49329,
},
["Détonation de la mine"] = {
49330,
},
["Warhead Seeking Mine"] = {
49332,
},
["Prison de glace"] = {
49333,
69708,
69769,
250898,
454786,
454787,
},
["Cannibalize Visual"] = {
49334,
},
["Wyrmrest Defender version 2: Transform into Dragon form"] = {
49335,
},
["Racer Slam, death scene: car flip"] = {
49336,
},
["Racer Slam, death scene: car flip Parent"] = {
49337,
},
["Racer Slam, death scene: car flip fire"] = {
49338,
},
["Horde Kill Credit Torpedo"] = {
49340,
},
["Esquive de Souffle de givre"] = {
49343,
99745,
},
["Appel d'un drake émeraude"] = {
49345,
},
["Selle de drake émeraude"] = {
49346,
},
["Planter le gland de rubis"] = {
49349,
},
["Commande du Cogn’Baff de course"] = {
49352,
},
["Racer Slam, death scene: car flip Get Dest"] = {
49353,
},
["Déclenchement de Instabilité perpétuelle"] = {
49355,
},
["Décomposition de la chair"] = {
49356,
320390,
327548,
327549,
327550,
327551,
},
["Transformation de monture de la fête des Brasseurs"] = {
49357,
},
["Téléportation : Pierrêche"] = {
49358,
},
["Téléportation : Theramore"] = {
49359,
292018,
},
["Portail : Theramore"] = {
49360,
121858,
},
["Portail : Pierrêche"] = {
49361,
121856,
},
["Effet portail : Theramore"] = {
49362,
},
["Effet portail : Pierrêche"] = {
49363,
},
["Retour à la terre"] = {
49364,
85390,
85454,
85456,
157554,
157555,
},
["Déstabilisation du sanctuaire draconique Azur"] = {
49367,
},
["Racer Slam, death scene, Summon Driver and Flames"] = {
49368,
},
["Wyrmrest Defender: Destabilize Azure Dragonshrine Effect"] = {
49370,
},
["Horde Boat to Torpedo"] = {
49372,
},
["Kodo de monte de la fête des Brasseurs"] = {
49378,
},
["Grand kodo de la fête des Brasseurs"] = {
49379,
},
["RC Car (Red) Look and Pacify"] = {
49384,
},
["Échange de ticket pour la fête des Brasseurs"] = {
49387,
},
["Ogive gobeline"] = {
49389,
},
["Invisibilité de squelette"] = {
49399,
},
["Invocation du squelette d'un personnage"] = {
49400,
},
["Lancer de boule de neige"] = {
49404,
56753,
145361,
191476,
275631,
383353,
383354,
1235404,
},
["Invader Taunt Trigger"] = {
49405,
},
["Invader Taunt Effect"] = {
49406,
},
["Etat de pouvoir des Arcanes"] = {
49411,
},
["Generic Quest Invisibility 1"] = {
49414,
163465,
382756,
},
["Generic Quest Invisibility 2"] = {
49415,
},
["Generic Quest Invisibility Detection 1"] = {
49416,
},
["Generic Quest Invisibility Detection 2"] = {
49417,
},
["Ride Emerald Drake Que"] = {
49427,
},
["Contrôle du chien"] = {
49428,
},
["Force Cast Control Dog"] = {
49429,
},
["Skeleton Summon Cue"] = {
49430,
},
["Ride Skeleton Cue"] = {
49433,
},
["Chevaucher le squelette"] = {
49434,
},
["Racer Slam, death: root and pacify"] = {
49439,
},
["Racer Slam, Slamming"] = {
49440,
},
["Compteur du Cogn’Baff"] = {
49444,
49446,
},
["Filet varleu"] = {
49453,
},
["Invocation de l'envahisseur A"] = {
49456,
},
["Invocation de l'envahisseur B"] = {
49457,
},
["Invocation de l'envahisseur C"] = {
49458,
},
["Ride Amber Drake Que"] = {
49459,
},
["Selle de drake ambre"] = {
49460,
},
["Appel d'un drake ambre"] = {
49461,
},
["Appel d'un drake rubis"] = {
49462,
},
["Ride Ruby Drake Que"] = {
49463,
},
["Selle de drake rubis"] = {
49464,
},
["Mole Machine Portal Schedule"] = {
49466,
},
["Utiliser la télécommande de Navrebière"] = {
49468,
},
["Summon Mole Machine Hearth PoV Bunny"] = {
49469,
},
["Boire du café"] = {
49472,
1224602,
1224604,
},
["Mole Machine Hearth Aura Already Porting"] = {
49476,
},
["Mole Machine Port to Hearth"] = {
49493,
},
["Dégrisement"] = {
49494,
177784,
217236,
},
["Alliance Kill Credit Torpedo"] = {
49510,
},
["Gryphon Taxi to Stars' Rest"] = {
49511,
},
["RC Car (Any) Look, Vibration"] = {
49516,
},
["Malédiction de vie"] = {
49527,
59972,
83562,
},
["Salve d’Ombre"] = {
49528,
59973,
85482,
102992,
148515,
148516,
165418,
222939,
},
["Malédiction soudaine"] = {
49530,
81340,
461135,
},
["Yeux d'aigle"] = {
49546,
},
["Armer le mini-canon de Garde-Hiver"] = {
49547,
},
["Rayon de glace"] = {
49549,
59211,
299748,
299801,
398874,
1250168,
1250170,
1250382,
},
["Appeler soldat blessé"] = {
49550,
},
["Mindless Ghoul Aggro"] = {
49552,
49553,
},
["Invocation d'un soldat blessé"] = {
49554,
},
["Cadavre explose"] = {
49555,
49618,
59807,
59809,
},
["Ramasser un soldat blessé"] = {
49556,
},
["Ping Rifleman"] = {
49557,
},
["Élixir de sang de worg"] = {
49559,
},
["Transformation en worgen"] = {
49561,
81908,
84798,
189626,
199240,
199241,
199256,
204638,
249098,
304954,
},
["Mues de serre-du-ciel"] = {
49566,
},
["Poigne de la mort"] = {
49575,
49576,
51399,
53276,
55719,
57602,
57603,
57604,
61094,
64429,
64430,
64431,
66017,
70564,
75814,
79894,
99123,
101397,
101987,
105438,
113021,
117757,
117758,
136934,
143403,
143404,
143405,
168562,
168563,
191650,
214455,
228348,
243487,
243912,
246250,
247679,
278284,
282126,
284345,
284346,
311977,
313629,
313636,
313641,
313642,
359098,
361126,
397224,
397225,
397226,
404852,
404854,
1233502,
1265009,
1265014,
1265314,
},
["Circle of Life: Summon Reincarnated Skytalon"] = {
49581,
},
["Commandant de la mitrailleuse"] = {
49584,
},
["Graines de courroux naturel"] = {
49587,
},
["Toucher de vie"] = {
49617,
},
["That Which Creates Can Also Destroy: Target Banish"] = {
49620,
},
["Effervescence"] = {
49623,
333322,
391195,
},
["Fumigène du brave"] = {
49625,
},
["Fumigène du sergent"] = {
49634,
},
["Forcer à réagir trappeur"] = {
49640,
},
["Griffon de l'Assaut"] = {
49641,
},
["Rênes de griffon de l'Assaut"] = {
49642,
},
["Rune gardienne"] = {
49643,
},
["Frappe du gardien"] = {
49644,
119843,
218109,
254325,
},
["Présence de Yogg-Saron"] = {
49646,
},
["Invocation d'une fissure"] = {
49648,
},
["Effet d'invocation d'une fissure"] = {
49649,
},
["Fissure"] = {
49656,
76785,
76786,
161596,
161597,
161598,
161600,
161605,
162404,
162406,
192522,
193238,
193355,
213214,
213217,
213219,
248583,
273439,
364380,
381405,
381440,
381446,
381454,
381597,
381679,
406484,
1235784,
1261412,
1261413,
1261416,
},
["Shadow Portal Visual"] = {
49666,
433713,
},
["Explosion de la faille"] = {
49667,
83992,
},
["Invocation d'un ombrefiel"] = {
49671,
},
["BOTM - Vendor - Transform -  Alliance"] = {
49672,
},
["BOTM - Vendor - Transform -  Horde"] = {
49673,
},
["Phylactère de Thel'zan"] = {
49674,
},
["Martèlement de pierre"] = {
49675,
306203,
338863,
},
["Chaussures habillées"] = {
49677,
},
["Chaîne de harpon"] = {
49679,
49682,
49683,
49684,
},
["Wintergrasp Fighter Vehicle"] = {
49680,
},
["Wintergrasp Vehicle 2"] = {
49681,
},
["Mystery of the Infinite: Script Effect Player Cast Mirror Image"] = {
49686,
},
["Chapelet de roquettes"] = {
49687,
},
["Canon avant"] = {
49691,
49692,
49693,
},
["Invocation du phylactère de Thel'zan"] = {
49695,
},
["Infected (Visual Only) (Through Death)"] = {
49702,
},
["Cosmetic: Arcane Barrage"] = {
49705,
},
["Cosmetic: Arcane Barrage Impact"] = {
49706,
224254,
},
["Poison instable"] = {
49709,
},
["Déclenchement d'arme ténébreuse"] = {
49713,
},
["Napalm"] = {
49714,
49716,
53420,
66186,
66195,
147136,
159100,
159315,
164788,
164789,
164790,
164879,
164882,
168126,
280140,
280142,
},
["Arme sombre"] = {
49715,
},
["Poing runique"] = {
49717,
},
["Wintergrasp Vehicle (Bomber)"] = {
49719,
},
["Toucher de glace"] = {
49723,
50349,
52372,
52378,
53549,
55313,
55331,
59011,
59131,
60952,
66021,
67718,
69916,
70589,
70591,
79897,
},
["Porte de Thel'zan"] = {
49726,
},
["Coup de poing runique"] = {
49729,
52702,
53068,
59151,
64874,
64967,
},
["Ortie blanche"] = {
49730,
},
["Projections and Plans: Kill Credit"] = {
49731,
},
["Mort du cafard"] = {
49732,
},
["Infected (Visual Only) (Small) (Through Death)"] = {
49733,
},
["Rayons d'intro de Thel'zan"] = {
49734,
},
["Contenance terrifiante"] = {
49735,
},
["Mixture expérimentale"] = {
49736,
327740,
327741,
},
["BOTM - Fire Brew - Belch Fire Visual"] = {
49737,
},
["Combustion interne"] = {
49738,
266134,
266136,
457787,
457788,
457792,
},
["Appel du rocher"] = {
49742,
},
["Invocation de fleurs de rubis"] = {
49743,
49744,
49745,
57584,
},
["Invocation de déclencheur de fleur de rubis"] = {
49746,
},
["Création d'une mixture expérimentale"] = {
49747,
},
["Coup perforant"] = {
49749,
277116,
},
["Touché par le miel"] = {
49750,
},
["Marteau de piété"] = {
49751,
},
["Rune de destruction"] = {
49753,
49755,
52715,
56036,
56037,
126943,
126944,
126945,
172910,
172912,
175636,
175642,
204379,
204386,
360312,
360459,
360482,
362504,
},
["Observé"] = {
49754,
304795,
335401,
},
["BOTM - Woodland Brew - Squirrel Love Aura"] = {
49757,
},
["Grenade autopropulsée gobeline"] = {
49760,
49761,
49769,
311205,
},
["Instabilité de la mixture expérimentale"] = {
49763,
},
["BOTM - Woodland Brew - Squirrel Hate"] = {
49764,
},
["Résolution de Fordragon"] = {
49765,
},
["Caméra longue distance"] = {
49770,
},
["Commandes des canons antiaériens"] = {
49771,
49797,
},
["Cower + Fear Visual"] = {
49774,
49775,
},
["Force Master to Autorun"] = {
49776,
},
["BOTM - Flowery Brew - Summon Flowers"] = {
49798,
},
["BOTM - Flowery Brew - Grow"] = {
49801,
},
["Serviteurs de Thel'zan"] = {
49808,
49809,
},
["Mine"] = {
49811,
49815,
258210,
305083,
},
["Mine aérienne"] = {
49814,
},
["Brume de strangulation"] = {
49816,
67022,
},
["Vision de Zelig"] = {
49817,
},
["Enfant fleur"] = {
49818,
},
["Deuillegivre scellée"] = {
49820,
},
["Ballonné"] = {
49822,
106549,
},
["BOTM - Bubble Brew - Summon Bubble"] = {
49823,
},
["Arthas appelle les esprits"] = {
49824,
49825,
},
["BOTM - Bubble Brew - Bubble Pulse"] = {
49826,
},
["BOTM - Bubble Brew - Bubble Self Aura"] = {
49827,
},
["Croissance de la bulle"] = {
49828,
},
["Frostmourne Cavern Quest Credit"] = {
49829,
},
["BOTM - Bubble Brew - Pop"] = {
49830,
},
["Charge de choc"] = {
49836,
62493,
},
["BOTM - Bubble Brew - Pop Visual"] = {
49837,
},
["Mines de proximité"] = {
49839,
63016,
63027,
65347,
},
["Javelot de choc"] = {
49840,
219551,
247367,
251032,
},
["Coup perturbant"] = {
49841,
},
["Esprit perturbé"] = {
49842,
},
["Sang vexé des Ancêtres"] = {
49843,
},
["Utilisation de la télécommande de Navrebière"] = {
49844,
},
["Appel d'un griffon de Valgarde"] = {
49845,
49848,
},
["Mole Machine Port to Grim Guzzler (Portal)"] = {
49846,
},
["Fusées d'appoint"] = {
49847,
68721,
69188,
72359,
73077,
77814,
77816,
79430,
110054,
142005,
142015,
142016,
142018,
},
["Test de vitesse"] = {
49851,
},
["Suractivité"] = {
49857,
},
["Make Bunny Summon Mole Machine"] = {
49858,
},
["BOTM - Belch Brew - Belch Visual"] = {
49860,
},
["Forte puanteur"] = {
49862,
},
["Des gaz"] = {
49864,
158357,
158358,
1230575,
},
["BOTM - Vomit Brew - Vomit Visual"] = {
49867,
},
["Tout poisseux !"] = {
49870,
194440,
257707,
},
["Rune de vindicte"] = {
49871,
52628,
},
["Leviroth Self-Impale"] = {
49882,
},
["Mystery of the Infinite: Future You's Mirror Image Aura"] = {
49889,
},
["Sablier de l'éternité"] = {
49890,
60808,
},
["Acquisition de la cible"] = {
49897,
},
["Activation des bras robotisés"] = {
49899,
},
["Invocation d'un assaillant infini"] = {
49900,
},
["Invocation d'un destructeur infini"] = {
49901,
},
["Invocation d'un chrono-mage infini"] = {
49902,
},
["Invocation d'un déchiquetemps infini"] = {
49905,
60887,
},
["Elekk rose"] = {
49908,
},
["Vague percutante"] = {
49922,
78799,
79831,
234654,
257598,
257600,
381521,
},
["Mystery of the Infinite: Future You's Mirror Class Aura"] = {
49925,
},
["Mystery of the Infinite: Summon Future You"] = {
49931,
},
["Maléfice du Murloc"] = {
49935,
},
["Mystery of the Infinite: Force Cast to Player of Summon Future You"] = {
49942,
},
["Strip Master's Aura"] = {
49944,
},
["Découpe au laser"] = {
49945,
49947,
49957,
73867,
73873,
146001,
167118,
167216,
},
["Paille"] = {
49946,
},
["BOTM - Jungle Brew - Jungle Madness Summon Aura"] = {
49949,
},
["BOTM - Jungle Brew - Jungle Madness Summon"] = {
49950,
},
["Invocation de Kurzel"] = {
49952,
},
["BOTM - Jungle Brew - Jungle Madness Summon More"] = {
49954,
},
["Plaie brûlante"] = {
49956,
211756,
},
["Invocation d'un chaman drakkari"] = {
49958,
},
["Invocation d'un gardien drakkari"] = {
49959,
},
["Invocation d'un drakkari aléatoire"] = {
49960,
},
["Frappe de transfert"] = {
49961,
130393,
218326,
218333,
220930,
221128,
1284775,
},
["La jungle en folie !"] = {
49962,
},
["BOTM - Jungle Brew - Jungle Madness Music"] = {
49963,
},
["Marchand-d'âme éthérien"] = {
49964,
},
["BOTM - Jungle Brew - Jungle Madness Scared"] = {
49965,
},
["Coup de patte"] = {
49966,
277794,
},
["Taxi Assemblage Rune-de-fer"] = {
49975,
49976,
},
["Kyle's Test Spell (Internal Only)"] = {
49977,
},
["Agent pathogène vorace"] = {
49980,
49983,
},
["Effet portail : Valgarde"] = {
49993,
},
["Effet portail : Donjon de la Bravoure"] = {
49994,
},
["Effet portail : Naxxanar supérieure"] = {
49995,
},
["Portal Effect: Warsong Hold"] = {
49996,
},
["Effet portail : retour à Shattrath"] = {
49997,
},
["Serment de sang"] = {
50001,
50141,
201340,
201342,
201374,
202351,
202352,
},
["Canoë de Lou"] = {
50004,
50005,
},
["Trajet sur un harpon écorche-dragon"] = {
50006,
50007,
},
["BOTM - Jungle Brew - Jungle Invisibility Aura"] = {
50008,
},
["Lunettes de soleil fantaisie"] = {
50009,
},
["BOTM - Jungle Brew - Jungle Madness Vision Effect"] = {
50010,
},
["Sons du harpon écorche-dragon"] = {
50011,
},
["Voir invisibilité Nozdormu"] = {
50012,
},
["Invisibilité de Nozdormu"] = {
50013,
},
["Mystery of the Infinite: Future You's Whisper to Controller - Nozdormu"] = {
50014,
},
["You're a ...! (NPC) Death Scene"] = {
50015,
},
["Handshake Kill Credit"] = {
50016,
},
["Mystery of the Infinite: Hourglass cast See Invis on Master"] = {
50020,
},
["Remplacer l'élixir de Drakuru"] = {
50021,
},
["Mystery of the Infinite: Future You's Despawn Timer"] = {
50022,
},
["Mystery of the Infinite: Future You's Whisper to Controller - Farewell"] = {
50023,
},
["Tonneau de peste"] = {
50025,
57606,
59761,
84804,
85147,
85846,
89463,
91689,
188508,
247425,
247426,
251816,
255844,
262206,
282902,
282903,
283636,
283638,
284897,
284898,
286726,
286732,
286733,
286736,
286741,
287558,
287720,
287721,
287724,
287733,
288521,
288523,
301557,
301562,
315070,
315072,
315073,
315074,
327178,
327179,
329142,
340439,
340675,
341564,
},
["Gelée de la peste"] = {
50026,
57607,
61858,
84802,
84803,
85145,
85146,
85844,
85845,
89461,
89462,
282904,
},
["Tirer sur l'âme"] = {
50027,
},
["Griffon taxi pour le donjon de la Garde de l'ouest"] = {
50028,
},
["Lâcher la momie"] = {
50032,
},
["Scourged Troll Mummy Kill Credit"] = {
50035,
},
["Nexus Energy Cosmetic"] = {
50036,
51518,
},
["Mystery of the Infinite: Future You's Whisper to Controller - Random"] = {
50037,
},
["Bac de Harry"] = {
50038,
50039,
},
["Renforcement des coups"] = {
50044,
50045,
59213,
59214,
},
["Ronger un os"] = {
50046,
},
["Os brisé"] = {
50047,
},
["BOTM - Jungle Brew - Jungle Gnome Vanish Aura"] = {
50048,
},
["Ethereal Pet Aura OnKill"] = {
50050,
},
["Ethereal Pet Aura"] = {
50051,
},
["Ethereal Pet onSummon"] = {
50052,
},
["Bouclier centrifuge"] = {
50053,
},
["Pieds vifs"] = {
50054,
450503,
},
["Ethereal Pet Aura Remove"] = {
50055,
},
["Des tripes solides"] = {
50056,
},
["Mystery of the Infinite: Hourglass of Eternity Visual/Sound Aura"] = {
50057,
},
["Pet OnKill Steal Essence - Get Target"] = {
50059,
},
["Soldat de citrouille"] = {
50062,
177946,
},
["Ethereal Pet OnKill Give Token (Missile)"] = {
50063,
},
["Conduire le véhicule d'Orf"] = {
50064,
},
["Explosion de citrouille"] = {
50066,
92159,
},
["Ethereal Pet OnKill Give Token"] = {
50067,
},
["Wyrmrest Defender: Flight Aura"] = {
50069,
},
["Invocation de soldats de citrouille"] = {
50070,
177944,
},
["Invocation d'un missile de soldat de citrouille"] = {
50071,
177945,
},
["BOTM - Bubble Brew - Trigger Missile"] = {
50072,
},
["Wyrmrest Defender: Force Player to Ride Wyrmrest Defender"] = {
50073,
},
["Chair mutilée"] = {
50075,
},
["Uppercut massif"] = {
50084,
},
["Lien d'énergie"] = {
50087,
50088,
},
["Courroux de misère"] = {
50089,
59856,
},
["Toucher de misère"] = {
50090,
},
["Pointe de glace"] = {
50094,
54532,
57454,
69134,
141413,
},
["[DND] BOTM - Honey Brew - Rooted"] = {
50095,
},
["Ice Spike Trigger"] = {
50097,
},
["Lâchez la bête !"] = {
50099,
},
["Ethereal Pet OnKill Steal Essence"] = {
50101,
},
["Ulfang: Force Cast Player Eyes of the Eagle"] = {
50102,
},
["Alpha Worg: Quest Completion Script"] = {
50103,
},
["Alpha Worg: Quest Complete"] = {
50104,
},
["Violent ouragan"] = {
50105,
},
["Extraire la magie"] = {
50131,
50132,
58185,
100394,
100395,
},
["Téléportation - Frimarra, bouclier Transitus à l'escarpement d'Ambre"] = {
50135,
},
["Emerge Visual"] = {
50142,
274948,
},
["Purge purificatrice"] = {
50146,
},
["Souvenirs obsédants"] = {
50153,
},
["Sphère de protection"] = {
50161,
},
["Fuel Tank Aggro"] = {
50162,
},
["Bâtonnet d'éveil"] = {
50165,
},
["Sang de worg"] = {
50166,
},
["The Cleansing: Summon Your Inner Turmoil"] = {
50167,
},
["Grand coup de nageoire"] = {
50169,
227185,
},
["Invocation du gardien de l'Elekk rose"] = {
50180,
},
["Aura de Hâte arcanique"] = {
50182,
56827,
76591,
},
["Aura vitale de l'Elekk rose de parade"] = {
50186,
},
["Agitation frénétique"] = {
50188,
50189,
},
["Sac de botanique de Mycah"] = {
50194,
},
["Toucher de putréfaction"] = {
50196,
50197,
194982,
},
["Brûlure magique"] = {
50198,
56860,
},
["Cosmetic - Right Hand Sparkle"] = {
50200,
},
["Spotlight (Small)"] = {
50201,
},
["Mâchoire d'acier"] = {
50204,
},
["Sang bouillant"] = {
50205,
},
["Vapeur brûlante"] = {
50206,
396877,
},
["Zéphyr"] = {
50215,
50216,
84638,
84651,
85734,
85740,
89813,
124087,
124089,
142521,
142525,
142844,
142850,
166778,
166795,
176257,
176263,
177135,
177137,
198369,
198370,
240954,
374227,
},
["The Cleansing: Script Effect Player Cast Mirror Image"] = {
50217,
},
["The Cleansing: Your Inner Turmoil's Mirror Image Aura"] = {
50218,
},
["The Cleansing: Your Inner Turmoil's Whisper to Controller - Spawn 01"] = {
50219,
},
["The Cleansing: Your Inner Turmoil's Whisper to Controller - Spawn 02"] = {
50221,
},
["The Cleansing: Your Inner Turmoil's Whisper to Controller - On Health 50%"] = {
50222,
},
["The Cleansing: Your Inner Turmoil's Whisper to Controller - On Death"] = {
50223,
},
["Zombie-Vision !"] = {
50224,
},
["Invisibilité de la Désolation des dragons"] = {
50225,
50226,
},
["Random Aggro (Taunt)"] = {
50230,
50231,
92111,
92112,
},
["Colère incendiaire"] = {
50232,
209287,
219548,
254026,
254027,
254028,
254029,
421987,
421992,
422000,
423301,
},
["Spotlight (Scaled to Creature)"] = {
50236,
},
["The Cleansing: Your Inner Turmoil's On Death Cast on Master"] = {
50238,
},
["Charges d'évasion"] = {
50241,
},
["1000001"] = {
50242,
},
["Apprendre le langage"] = {
50243,
},
["Clouer sur place"] = {
50245,
},
["1001000"] = {
50246,
},
["Voie d'Illidan"] = {
50247,
89733,
},
["Aura d'évasion"] = {
50248,
},
["Flammes de la voie d'Illidan"] = {
50249,
},
["Prise de sang"] = {
50250,
50251,
50252,
374598,
374606,
374609,
454871,
},
["Martyr"] = {
50253,
357824,
},
["Lance empoisonnée"] = {
50255,
50258,
55521,
58967,
59331,
59334,
60988,
76516,
81249,
197959,
278178,
374221,
390245,
427376,
458425,
},
["Aspersion brûlante"] = {
50257,
},
["Hébété"] = {
50259,
135866,
320480,
409599,
410699,
},
["Doigts agiles"] = {
50261,
92680,
341311,
378427,
},
["Assaut précipité"] = {
50262,
},
["Rapidité du marin"] = {
50263,
},
["Mmmrrrggglll démoralisant"] = {
50267,
80522,
},
["Verser l'huile"] = {
50269,
},
["Magie stabilisée"] = {
50275,
},
["La chope de Chuck"] = {
50276,
},
["Barreled Control Aura"] = {
50278,
},
["Copie du bouclier élémentaire"] = {
50279,
},
["Enveloppe huileuse"] = {
50280,
},
["Traqueur dimensionnel noir"] = {
50281,
},
["Lancer la relique"] = {
50282,
},
["Essaim aveuglant"] = {
50283,
50284,
},
["Azure Dragon: On Death Force Cast Wyrmrest Defender to Whisper to Controller - Random"] = {
50287,
},
["Argent Crusade, We Are Leaving!: Argent Soldier Quest Credit"] = {
50289,
},
["Fire Upon the Waters: Sail Burning Kill Credit"] = {
50290,
},
["Imperial Eagle Flight Target"] = {
50292,
},
["Rets gluants"] = {
50295,
126584,
246855,
434096,
436072,
436073,
436075,
439780,
446344,
446349,
446365,
},
["Rocher (manqué)"] = {
50298,
},
["Grand maître secouriste"] = {
50299,
},
["Grand maître herboriste"] = {
50301,
},
["Projection d'éclats"] = {
50302,
57051,
},
["Grippe porcine"] = {
50303,
},
["Poussée de fièvre"] = {
50304,
77575,
196780,
196782,
},
["Rossée"] = {
50306,
50311,
},
["Grand maître dépeceur"] = {
50307,
},
["Grand maître mineur"] = {
50309,
},
["Mole Machine Emerge"] = {
50313,
},
["Boule disco"] = {
50314,
50315,
124526,
473080,
},
["Invocation de la boule disco"] = {
50317,
},
["Flying Disc Demo"] = {
50320,
},
["Instincts de survie"] = {
50322,
61336,
236156,
236157,
462449,
462472,
462647,
462655,
},
["Os aiguisé"] = {
50323,
},
["Poison sangsue"] = {
50328,
108211,
174130,
219549,
280716,
283647,
},
["Contrôle de harpon vrykul"] = {
50331,
},
["Écrase-patate"] = {
50332,
},
["Crochet du Fléau"] = {
50335,
71140,
326480,
},
["Harpon écorche-dragon"] = {
50337,
50338,
50339,
},
["Toucher le cauchemar"] = {
50341,
},
["Assembler les schémas du golem"] = {
50342,
},
["Commandant du Repos du ver"] = {
50343,
},
["Captation de rêve"] = {
50344,
},
["Fureur des flammes"] = {
50348,
50350,
50351,
50353,
50354,
50355,
50357,
196438,
},
["Injection de peste"] = {
50356,
},
["Piège de la fosse"] = {
50360,
},
["Putréfier l'armure"] = {
50361,
137737,
139838,
139839,
139840,
},
["Bouclier rocheux"] = {
50363,
50364,
175058,
257567,
},
["Mutation de la liqueur éthérienne"] = {
50368,
},
["Liqueur éthérienne"] = {
50369,
},
["Explosion de vapeur"] = {
50375,
52531,
59141,
66203,
93655,
128408,
147863,
157971,
157974,
157975,
160431,
173169,
173172,
216194,
288277,
336394,
336395,
395122,
395123,
395159,
396302,
419771,
419823,
},
["Brume de spore-sang"] = {
50380,
},
["Cosmetic - Stun (no anim)"] = {
50381,
},
["Réveiller les Anciens"] = {
50382,
50383,
},
["Assemblage de chair test"] = {
50389,
50390,
},
["Psychose"] = {
50396,
63795,
65301,
},
["Riding Trainer Advertisement"] = {
50398,
},
["Riding Trainer Advertisement Effect"] = {
50399,
67109,
67110,
67111,
},
["Trancheglace"] = {
50401,
51714,
281425,
},
["Lancer d'os"] = {
50403,
82625,
115082,
},
["Tonnerre forgée"] = {
50405,
},
["Linceul de flamme"] = {
50407,
50408,
412872,
},
["Coup de défense"] = {
50410,
},
["Charge de Magnataure"] = {
50413,
52088,
52167,
52169,
},
["Sort mortel"] = {
50415,
331676,
331677,
},
["Arme Morsure de givre"] = {
50416,
50484,
61165,
61166,
},
["Essence de l'Ethereum diluée"] = {
50425,
},
["Appel d'un vainqueur du Repos du ver"] = {
50426,
},
["Lien d'élémentaire d'eau"] = {
50427,
},
["Vainqueur du Repos du ver (leurre)"] = {
50428,
50429,
},
["Dévorer la goule"] = {
50430,
50431,
50432,
50437,
},
["Entorse de cheville"] = {
50433,
},
["Script Cast Summon Image of Drakuru 05"] = {
50439,
},
["Reagent Check (Survival Mojo)"] = {
50441,
},
["Crystal Spike Pre-visual"] = {
50442,
},
["Alimentation"] = {
50443,
88753,
88754,
190746,
443823,
456429,
456430,
1234105,
1234106,
1234110,
1234114,
1234120,
1234121,
1234210,
1245552,
},
["Invocation de Drakuru"] = {
50446,
},
["Éclair de tempête de Thiassi"] = {
50456,
},
["Zone anti-magie"] = {
50461,
50462,
51052,
52893,
52894,
53636,
53637,
79907,
135233,
145629,
162624,
162625,
164065,
164225,
165775,
222791,
332829,
332831,
357030,
361629,
396883,
397303,
397304,
397305,
397306,
397307,
397308,
401390,
401391,
401392,
401393,
},
["Nourrir"] = {
50464,
52554,
57765,
59991,
63242,
63556,
66066,
93332,
202715,
204449,
207715,
207722,
213958,
213959,
216889,
255363,
279777,
280093,
285307,
289022,
298707,
302648,
305332,
311190,
312451,
312461,
316844,
317008,
322299,
322350,
359936,
361184,
367764,
377990,
382067,
382069,
382072,
382073,
383139,
388568,
398499,
398842,
398862,
398965,
398989,
398990,
420040,
422090,
423612,
423618,
428004,
438308,
438324,
438340,
468237,
1251083,
1262701,
1266501,
1271289,
1276291,
1281689,
1300509,
1300510,
1300717,
1300720,
1300721,
},
["Maître JcJ de la rivière Noire"] = {
50467,
},
["Blackriver Kill Credit"] = {
50468,
},
["Rythme des tombés"] = {
50470,
52579,
52621,
},
["Escape from Silverbrook Credit Master"] = {
50471,
},
["Lâcher la faux d'Antiok"] = {
50472,
},
["Escape from Silverbrook Credit"] = {
50473,
},
["Invocation de la ménagerie"] = {
50476,
50495,
50496,
},
["Sphère d'essence éthérienne"] = {
50477,
},
["Impact de la sphère d'essence éthérienne"] = {
50478,
},
["Titan's Grip for Shield"] = {
50483,
},
["Create Disco Ball Visual Object"] = {
50487,
},
["Descente des passagers 1 & 2"] = {
50491,
},
["Listening to Music CHECK"] = {
50492,
279071,
},
["Ecouter de la musique"] = {
50493,
},
["Voile de foudre"] = {
50494,
},
["Cri du chaos"] = {
50497,
50513,
243011,
387522,
387547,
},
["Listening to Music (Parent)"] = {
50499,
},
["Charge de rhinocéros"] = {
50500,
55193,
},
["Moisson de chair"] = {
50501,
},
["Etat de l'oracle parlepluie"] = {
50503,
},
["Convulsion des Arcanes"] = {
50504,
226332,
226339,
304475,
},
["Renvoi de la gargouille"] = {
50515,
},
["Corsaire de l’effroi"] = {
50517,
215841,
304062,
},
["Sillon profond"] = {
50520,
},
["Piétinement de gorloc"] = {
50522,
},
["Gelée paralysante"] = {
50523,
51137,
277106,
277107,
},
["Barrage de feux d’artifice"] = {
50530,
},
["Gossip NPC Appearance - All, Pirate Day"] = {
50531,
},
["Questgiver Loves Direbrew's Brew"] = {
50532,
},
["Chiquenaude"] = {
50533,
183136,
183137,
},
["Saper la puissance"] = {
50534,
50535,
50537,
50572,
182567,
314115,
425325,
},
["Déflagration du rot"] = {
50538,
},
["Cosmetic - Parachute Stuck"] = {
50544,
},
["The Focus on the Beach: Ley Line Focus Control Ring Effect"] = {
50546,
},
["Atop the Woodlands: Ley Line Focus Control Amulet Effect"] = {
50547,
},
["The End of the Line: Ley Line Focus Control Talisman Effect"] = {
50548,
},
["Carving Stone Visual"] = {
50549,
},
["Horde Questgiver Takes a drink"] = {
50551,
},
["Horde Questgiver Tries Dire Brew"] = {
50552,
},
["Sculpter la pierre"] = {
50554,
50562,
50563,
50568,
50569,
},
["Questgiver Finishes Drinking"] = {
50555,
},
["Chevaucher Wilhelm"] = {
50556,
},
["Griffon pour le Gîte Ambrepin"] = {
50557,
50559,
50629,
},
["Invocation d'un chevaucheur de guerre de la Conquête"] = {
50560,
},
["Enchaînement des Arcanes"] = {
50573,
252276,
372218,
372222,
},
["Éclat de glace"] = {
50578,
55046,
61269,
166869,
169384,
258076,
285253,
290621,
298021,
298246,
348953,
375950,
376885,
389794,
389823,
389831,
390171,
398721,
398722,
398734,
398735,
398736,
398737,
398738,
398739,
433364,
433365,
433373,
433374,
433375,
433376,
433377,
433378,
1234314,
1235841,
1266178,
1266193,
},
["Sphère glacée"] = {
50579,
50580,
},
["Invocation de sphères gelées"] = {
50583,
50584,
50586,
},
["Rocher de glace"] = {
50588,
52613,
54673,
386222,
386264,
389683,
389900,
406432,
406434,
},
["Invocation de Serfex le Saccageur"] = {
50595,
},
["Particules spirituelles (violettes) + mort"] = {
50596,
},
["Stalagmite de glace"] = {
50597,
},
["Parchemin d'Intelligence II"] = {
50598,
},
["Parchemin d'Intelligence III"] = {
50599,
},
["Parchemin d'Intelligence IV"] = {
50600,
},
["Parchemin d'Intelligence V"] = {
50601,
},
["Parchemin d'Intelligence VI"] = {
50602,
},
["Parchemin d'Intelligence VII"] = {
50603,
},
["Parchemin d'Intelligence VIII"] = {
50604,
},
["Parchemin de Polyvalence II"] = {
50605,
},
["Parchemin de Polyvalence III"] = {
50606,
},
["Parchemin de Polyvalence IV"] = {
50607,
},
["Parchemin de Polyvalence V"] = {
50608,
},
["Parchemin de Polyvalence VI"] = {
50609,
},
["Parchemin de Polyvalence VII"] = {
50610,
},
["Parchemin de Polyvalence VIII"] = {
50611,
},
["Parchemin d'Endurance II"] = {
50612,
},
["Parchemin d'Endurance III"] = {
50614,
},
["Parchemin d'Endurance IV"] = {
50616,
},
["Parchemin d'Endurance V"] = {
50617,
},
["Parchemin d'Endurance VI"] = {
50618,
},
["Parchemin d'Endurance VII"] = {
50619,
},
["Parchemin d'Endurance VIII"] = {
50620,
},
["Canalisation de foudre"] = {
50626,
50639,
50640,
64768,
99410,
111828,
134995,
138911,
138912,
140573,
140839,
185633,
199682,
254369,
258205,
262995,
265515,
265673,
269382,
270890,
272175,
314987,
390777,
},
["Chevaucher le rhinocéros"] = {
50628,
},
["Ejection de tous les passagers"] = {
50630,
63109,
68576,
99792,
133664,
140641,
158747,
},
["Brasseur sombrefer boit"] = {
50631,
},
["Amarre vers le plan de l'Eau"] = {
50632,
},
["Crusade Recruit Kill Credit"] = {
50633,
},
["Captain Rupert Kill Credit"] = {
50634,
},
["Rugissement tourmenté"] = {
50636,
},
["Bris de mana"] = {
50637,
50638,
},
["Veste d'Haliscan"] = {
50644,
},
["Culotte d'Haliscan"] = {
50647,
},
["Brasseur sombrefer dort"] = {
50650,
},
["Brasseur sombrefer plastronne"] = {
50651,
},
["Coupure de givre"] = {
50654,
50655,
},
["Cosmetic - Shadow Fissure"] = {
50657,
155854,
},
["Rayon de focalisation"] = {
50658,
360155,
360323,
360873,
362870,
},
["Rayon de conversion"] = {
50659,
54491,
69578,
69856,
},
["Résolution affaiblie"] = {
50661,
147207,
310562,
331440,
},
["Ranimer"] = {
50662,
93799,
115178,
124546,
157202,
217702,
217703,
256158,
458698,
461537,
},
["Force Summon Crusader Jonathan"] = {
50663,
},
["Invocation du croisé Jonathan"] = {
50664,
},
["Jonathan mourant"] = {
50666,
},
["Le Croisé expire"] = {
50667,
},
["Crédit de quête"] = {
50669,
72934,
73906,
232612,
},
["Aura périodique"] = {
50670,
187687,
240788,
},
["Kill Credit Jonathan 01"] = {
50671,
},
["Le démoralisateur"] = {
50672,
50674,
},
["Force Summon Crusader Lamoof"] = {
50673,
},
["Hache-viande"] = {
50676,
50677,
},
["Invocation du croisé Lamoof"] = {
50678,
},
["Lamoof mourant"] = {
50679,
},
["Jonathan Kill Credit"] = {
50680,
},
["Rauque"] = {
50682,
},
["Kill Credit Lamoof 01"] = {
50683,
},
["Lamoof Kill Credit"] = {
50684,
},
["Frappe de peste"] = {
50688,
52373,
52379,
53694,
54469,
55255,
55321,
56361,
57599,
58839,
58843,
59133,
59985,
60186,
61109,
61600,
67724,
69912,
71924,
79902,
164063,
178277,
222465,
271139,
},
["Présence de sang"] = {
50689,
54476,
55212,
},
["Champ immobilisant"] = {
50690,
},
["Force Summon Crusader Josephine"] = {
50691,
},
["Invocation de la croisée Joséphine"] = {
50692,
},
["Joséphine mourante"] = {
50693,
},
["Le brasseur lance la chope"] = {
50696,
},
["Kill Credit Jospehine 01"] = {
50698,
},
["Josephine Kill Credit"] = {
50699,
},
["Mortier projeté"] = {
50701,
},
["Charge de foudre"] = {
50703,
62279,
62466,
91871,
91872,
93959,
116374,
121689,
123940,
123941,
136495,
138249,
356746,
434432,
434439,
434466,
457347,
457352,
1287980,
},
["Mojo modifié"] = {
50706,
},
["Renvoyer l'arme runique"] = {
50707,
},
["Strip Aura Jonathan 01"] = {
50709,
},
["Strip Aura Jonanthan"] = {
50710,
},
["Strip Aura Josephine 01"] = {
50711,
},
["Strip Aura Josephine"] = {
50712,
},
["Assaut incessant"] = {
50713,
50714,
444780,
},
["Peau chargée"] = {
50717,
50718,
59276,
59277,
},
["Invocation d'un flocon de neige"] = {
50719,
},
["Strip Aura Lamoof"] = {
50722,
},
["Strip Aura Lamoof 01"] = {
50723,
},
["Aura de l'oracle touchétincelle"] = {
50726,
},
["Etat de l'oracle de Murmebrume"] = {
50727,
},
["Poulet Frénécœur : Invisibilité"] = {
50734,
},
["Poulet Frénécœur : Voir invisibilité"] = {
50735,
},
["Invocation de Guerrero"] = {
50736,
},
["Création d'un médaillon drakkari"] = {
50737,
},
["Transformation don Carlos sans chapeau"] = {
50738,
},
["Vol de corbeaux"] = {
50740,
223952,
232321,
232322,
},
["Combinaison du limon"] = {
50741,
50742,
},
["Invocation d'un vase de fer"] = {
50747,
},
["Écraser la pomme"] = {
50749,
},
["Soins du corbeau"] = {
50750,
223953,
},
["Chevaucher jusqu'au poste 01"] = {
50751,
},
["Tempête de peine"] = {
50752,
59772,
},
["Tranquility Visual"] = {
50753,
},
["Unstable Sphere Passive"] = {
50756,
},
["Unstable Sphere Pulse"] = {
50757,
},
["Unstable Sphere Timer"] = {
50758,
},
["Détonation de la sphère"] = {
50759,
},
["Horion de chagrin"] = {
50760,
59726,
},
["Pilier de malheur"] = {
50761,
59727,
},
["Traction magique"] = {
50770,
51336,
},
["Etat de l'arc de foudre"] = {
50771,
},
["Summon Unholy Mount Visual"] = {
50772,
},
["Piétinement tonitruant"] = {
50774,
59370,
60925,
68771,
80835,
86089,
121238,
121239,
172454,
173135,
195129,
222016,
240126,
271582,
276754,
286321,
287973,
303135,
336418,
396344,
396346,
396347,
},
["[ph] exploding barrel trigger"] = {
50775,
},
["Iron Sludge Spawn Visual"] = {
50777,
},
["Void Zone Visual"] = {
50778,
64469,
69422,
82397,
178673,
},
["Rune-destin d'énergie primale"] = {
50781,
},
["Alimentation des noyaux"] = {
50785,
54069,
56251,
59372,
61407,
62136,
},
["Invocation d'un Nain de fer"] = {
50789,
50790,
50791,
50794,
56243,
59860,
},
["Invocation d'un trogg de fer"] = {
50792,
50793,
59859,
},
["Porte de Zul'Drak"] = {
50795,
},
["Noyau centrifuge (passif)"] = {
50798,
},
["Invocation d'un limon déformé"] = {
50801,
50802,
50803,
59858,
},
["Centrifuge Core Visual"] = {
50805,
},
["Huile de foie de Murloc"] = {
50809,
},
["Guérison des unités proches"] = {
50817,
},
["Serinar Whisper Cave Removal"] = {
50818,
},
["Serinar Whisper Rune Removal"] = {
50820,
},
["Serinar Whisper Chamber Removal"] = {
50821,
},
["Invocation d'un Nain terrestre"] = {
50824,
50825,
50826,
},
["Invocation d'un cheval de guerre"] = {
50829,
},
["Poigne pétrifiante"] = {
50836,
},
["Anneau de foudre"] = {
50840,
50841,
51849,
59848,
59849,
59861,
},
["Furoncle sanglant"] = {
50842,
55974,
65658,
92025,
172676,
229102,
282152,
290538,
316634,
331962,
},
["Miroir de sang"] = {
50844,
50845,
70445,
70450,
70451,
70821,
70837,
70838,
71510,
206977,
221847,
264603,
264609,
264704,
272385,
},
["Dégâts de Miroir de sang"] = {
50846,
},
["Traverser"] = {
50853,
105859,
},
["Coup de pied latéral"] = {
50854,
81001,
},
["Blue Sky PvP Master"] = {
50855,
},
["Blue Sky Kill Credit"] = {
50856,
},
["Venture Bay PvP Master"] = {
50857,
},
["Venture Bay Kill Credit"] = {
50858,
},
["Vol vers Sholazar"] = {
50859,
50860,
50861,
},
["Flight to Sholazar (Taxi)"] = {
50863,
},
["Sablier de l'éternité proche"] = {
50867,
},
["Kodo de la fête des Brasseurs"] = {
50869,
},
["Pourfendeur sauvage"] = {
50871,
126668,
263854,
},
["Charge montée"] = {
50876,
},
["Roquette (manque toujours)"] = {
50878,
},
["Blood Mirror (Target Picker)"] = {
50883,
},
["Roquette (touche cible)"] = {
50892,
},
["Fluides élémentaires précieux : invocation de la faille d'eau"] = {
50893,
},
["Rat de Zul'Drak"] = {
50894,
},
["Horion de foudre"] = {
50900,
59852,
62017,
93278,
171727,
},
["Armure de jambe du jormungar"] = {
50901,
50964,
},
["Armure de jambe nérubienne"] = {
50902,
50966,
},
["Jugement de l'Assaut"] = {
50905,
},
["Sceau de l'Assaut"] = {
50907,
50908,
},
["Blood Mirror (Transition Visual)"] = {
50910,
},
["Armure de jambe en écailles de wyrm"] = {
50913,
},
["Taxi to Wintergarde Validate"] = {
50914,
},
["Consécration violente"] = {
50915,
},
["Gluttonous Lurkers: Create Basilisk Crystals Cover"] = {
50918,
},
["Création de cristaux de basilic"] = {
50919,
},
["Assaut téméraire"] = {
50920,
50921,
360947,
360948,
},
["Plongeon sanglant"] = {
50922,
},
["Dash Gash PreSpell"] = {
50923,
},
["Dash Gash ReturnToTank"] = {
50924,
},
["Gluttonous Lurkers: Create Zul'Drak Rat Cover"] = {
50926,
},
["Création d'un rat de Zul'Drak"] = {
50927,
},
["Gluttonous Lurkers: Summon Gorged Lurking Basilisk"] = {
50928,
},
["Protection bestiale"] = {
50929,
},
["L70ETC Earthquake SMALLER"] = {
50934,
},
["Cuir boréen lourd"] = {
50936,
},
["Corselet cryostène"] = {
50938,
},
["Jambières cryostènes"] = {
50939,
},
["Protège-épaules cryostènes"] = {
50940,
},
["Gants cryostènes"] = {
50941,
},
["Bottes cryostènes"] = {
50942,
},
["Ceinture cryostène"] = {
50943,
},
["Plastron arctique"] = {
50944,
},
["Jambières arctiques"] = {
50945,
},
["Protège-épaules arctiques"] = {
50946,
},
["Gants arctiques"] = {
50947,
},
["Bottes arctiques"] = {
50948,
},
["Ceinture arctique"] = {
50949,
},
["Corselet en écailles de givre"] = {
50950,
},
["Jambières en écailles de givre"] = {
50951,
},
["Epaulières en écailles de givre"] = {
50952,
},
["Gants en écailles de givre"] = {
50953,
},
["Bottes en écailles de givre"] = {
50954,
},
["Ceinture en écailles de givre"] = {
50955,
},
["Corselet nérubien"] = {
50956,
},
["Garde-jambes nérubiens"] = {
50957,
},
["Epaulières nérubiennes"] = {
50958,
},
["Gants nérubiens"] = {
50959,
},
["Bottes nérubiennes"] = {
50960,
},
["Ceinture nérubienne"] = {
50961,
},
["Renfort d'armure boréen"] = {
50962,
},
["Renfort d'armure boréen lourd"] = {
50963,
},
["Armure de jambe givrepeau"] = {
50965,
60581,
},
["Armure de jambe en écailles de glace"] = {
50967,
60582,
},
["Sac de voyage de trappeur"] = {
50970,
},
["Sac de mineur colossal"] = {
50971,
},
["Chapeau grisonnant"] = {
50972,
55248,
},
["Coiffe du Nord"] = {
50973,
55247,
},
["Chapeau confortable en raton-laveur"] = {
50974,
55246,
},
["Le Tireur d'élite robuste"] = {
50975,
55245,
},
["Aura de Gorge en feu"] = {
50976,
},
["Frappe colossale"] = {
50978,
151854,
220145,
},
["Poing-doux apeuré"] = {
50979,
},
["Cataclysme"] = {
50980,
68707,
68953,
80133,
80134,
100761,
102111,
106523,
106527,
106538,
138564,
138565,
152108,
157745,
195815,
237883,
237889,
237933,
237935,
237936,
242943,
},
["Conversion de puissance"] = {
50982,
79729,
},
["Afflux titanesque"] = {
50983,
},
["Déterrer"] = {
50984,
105332,
176047,
285655,
286242,
286244,
286245,
332986,
432262,
441933,
},
["Casse-pattes de Sulfuron"] = {
50986,
},
["Téléportation à Sholazar"] = {
50987,
},
["Regard noir du tribunal"] = {
50988,
59870,
},
["Déflagration d’âme"] = {
50992,
199663,
200720,
260162,
260572,
264158,
335720,
356622,
363306,
365824,
365841,
},
["Aura d'esprit sanguin"] = {
50993,
},
["Présence de sang surpuissante"] = {
50995,
},
["Invocation d'un esprit sanguin"] = {
50998,
51204,
},
["Matière noire"] = {
51000,
51001,
51012,
59868,
65025,
248227,
254612,
255514,
255515,
318971,
318972,
318973,
318974,
319259,
1230978,
1230979,
1230988,
1230989,
1230999,
1231003,
1253616,
1256307,
1256308,
1269587,
1269588,
1269589,
},
["Appel d'un capitaine de l'anneau azur"] = {
51002,
51006,
51007,
51008,
},
["Invocation d'une cible matière noire"] = {
51003,
51004,
},
["Mouture"] = {
51005,
169106,
210219,
295356,
301999,
302001,
302697,
302698,
302700,
302701,
302703,
302704,
},
["Déviation de l'âme"] = {
51009,
51011,
},
["Navre-bière"] = {
51010,
},
["Vider de son sang"] = {
51013,
},
["Invocation d'un rayon des Arcanes"] = {
51014,
51017,
},
["Aura d'Ingrédient aléatoire (facile)"] = {
51015,
},
["Éclair vampirique"] = {
51016,
},
["Récupérer un Topinambour"] = {
51018,
},
["Rayon des Arcanes (périodique)"] = {
51019,
},
["Arcane Beam Spawn Trigger"] = {
51022,
},
["Finkle script"] = {
51023,
},
["Arcane Beam Visual"] = {
51024,
},
["Lancer un ingrédient"] = {
51025,
407047,
1276072,
},
["Create Drakkari Medallion Cover"] = {
51026,
},
["Invocation d'une patrouille aérienne de la KapitalRisk"] = {
51036,
},
["Capturer un poulet évadé"] = {
51037,
},
["Vol vers Sholazar (périodique)"] = {
51038,
},
["Thassarian Fail Dummy"] = {
51039,
},
["Venture Co. Air Patrol Periodic (Kill Shot)"] = {
51043,
},
["Roquettes de la patrouille aérienne de la KapitalRisk"] = {
51044,
},
["Vérification du chaudron"] = {
51046,
},
["Possession du topinambour"] = {
51047,
},
["Ingrédient suivant"] = {
51049,
},
["Invocation d'un exhalombre sombre-rune"] = {
51050,
},
["Invocation d'un protecteur golem de fer"] = {
51051,
},
["Amplification de la magie"] = {
51054,
59371,
70408,
120828,
120845,
120846,
120847,
},
["Récupérer un Œuf d'aigle mariné"] = {
51055,
},
["Possession de l'œuf d'aigle mariné"] = {
51056,
},
["Récupérer du Guano moucheté"] = {
51057,
},
["Possession du guano moucheté"] = {
51058,
},
["Récupérer une Aile de chauve-souris desséchée"] = {
51059,
},
["Possession de l'aile de chauve-souris desséchée"] = {
51060,
},
["Armée squelette"] = {
51061,
},
["Récupérer du Cidre cathartique ravigoté"] = {
51062,
},
["Possession de cidre cathartique ravigoté"] = {
51063,
},
["Récupérer une Dent de gargouille pilée"] = {
51064,
},
["Possession de dent de gargouille pilée"] = {
51065,
},
["Ninjapprentissage"] = {
51066,
},
["Récupérer un Asticot fangeux"] = {
51067,
},
["Possession de l'asticot fangeux"] = {
51068,
},
["Récupérer un Œuf d'araignée épineuse"] = {
51069,
},
["Possession de l'œuf d'araignée épineuse"] = {
51070,
},
["Flight to Sholazar (Missile Warning)"] = {
51071,
},
["Récupérer une Tête de hareng chevelu"] = {
51072,
},
["Barrage d’ombre"] = {
51074,
196659,
231443,
231444,
231445,
231447,
232675,
232739,
232740,
232741,
232742,
234452,
254261,
254262,
269056,
272388,
273359,
281190,
281191,
394237,
395758,
395761,
397672,
397673,
397674,
397675,
397676,
397677,
429631,
429651,
440202,
1213791,
1213792,
1213795,
1213804,
1316577,
1316578,
1316702,
1316703,
},
["Possession de la tête de hareng chevelu"] = {
51075,
},
["Flight to Sholazar (Trigger Warning)"] = {
51076,
},
["Récupérer de la Sueur putride de pirate"] = {
51077,
},
["Possession de sueur putride de pirate"] = {
51078,
},
["Récupérer de l'Eau en bouteille de la Couronne de glace"] = {
51079,
},
["Possession d'eau en bouteille de la Couronne de glace"] = {
51080,
},
["Récupérer des Ailes de guêpe"] = {
51081,
},
["Possession des ailes de guêpe"] = {
51082,
},
["Récupérer un Mojo prismatique"] = {
51083,
},
["Possession du mojo prismatique"] = {
51084,
},
["Récupérer une Griffe de raptor"] = {
51085,
},
["Possession de la griffe de raptor"] = {
51086,
},
["Récupérer une Ambregraine"] = {
51087,
},
["Possession de l'ambregraine"] = {
51088,
},
["Récupérer de la Glace ardente"] = {
51089,
},
["Possession de la glace ardente"] = {
51090,
},
["Récupérer une Griffe de dragon réduite"] = {
51091,
},
["Possession de la griffe de dragon réduite"] = {
51092,
},
["Récupérer du Mucus de serpent glacé"] = {
51093,
},
["Possession du mucus de serpent glacé"] = {
51094,
},
["Récupérer de la Morve de cochon cristallisée"] = {
51095,
},
["Possession de la morve de cochon cristallisée"] = {
51096,
},
["Récupérer des Cristaux de basilic écrasés"] = {
51097,
},
["Possession des cristaux de basilic écrasés"] = {
51098,
},
["Récupérer un Trollemort"] = {
51100,
},
["Possession de Trollemort"] = {
51101,
},
["Récupérer de l'Ichor givré d'araignée"] = {
51102,
},
["Bombe givrée"] = {
51103,
76682,
},
["Possession de l'ichor givré d'araignée"] = {
51104,
},
["Ingrédient aléatoire (moyen)"] = {
51105,
},
["Ingrédient aléatoire (difficile)"] = {
51107,
},
["Explosion des Arcanes surpuissante"] = {
51110,
59377,
},
["Monte Muzzleshot's Invisibility (Mangal)"] = {
51113,
},
["Monte Muzzleshot's Invisibility (Camp)"] = {
51114,
},
["Detect Monte's Invis (Mangal)"] = {
51115,
},
["Detect Monte's Invis (Camp)"] = {
51116,
},
["Acouphène"] = {
51120,
464518,
},
["Bombe à retardement"] = {
51121,
59376,
65130,
176362,
176363,
176364,
176365,
176366,
176367,
177618,
206615,
206617,
206618,
212845,
294508,
1240097,
1240099,
},
["Fierce Lightning Stike"] = {
51122,
},
["Machine à tuer"] = {
51124,
51128,
438833,
1250715,
},
["Regard incendiaire"] = {
51125,
51136,
59866,
59867,
188513,
214415,
214419,
214421,
214422,
242711,
247320,
259133,
259136,
308945,
308962,
},
["Nouvelle forme d'Ombre"] = {
51126,
55086,
},
["Détonation de la bombe à retardement"] = {
51132,
},
["Ingrédient aléatoire (facile)"] = {
51134,
},
["Réanimation flaellante"] = {
51139,
},
["Invocation de la cible de regard incendiaire"] = {
51146,
51147,
},
["Defeated Argent Footman: Summon Scourged Argent Footman"] = {
51148,
},
["Invocation de l'esprit coyote"] = {
51149,
},
["Visuel de Cristal fracassé"] = {
51150,
},
["Placer les cristaux des Confins-du-Ciel"] = {
51151,
},
["Aura d'Ingrédient aléatoire (moyen)"] = {
51154,
},
["Coup de cristal"] = {
51156,
},
["Aura d'Ingrédient aléatoire (difficile)"] = {
51157,
},
["Transfert planaire"] = {
51162,
153623,
},
["Lance-écheveau enchevêtré"] = {
51165,
},
["Fierce Lightning Spawner"] = {
51169,
},
["Assaut enragé"] = {
51170,
},
["Disparition de l'esprit coyote"] = {
51171,
52173,
},
["Éclair à nuage"] = {
51172,
},
["A Tangled Skein: Encasing Webs - Effect"] = {
51173,
},
["Invocation d'un dragonnet tellurique"] = {
51175,
},
["Aura de disparition de l'esprit coyote"] = {
51176,
},
["Invocation de Goregek le chasseur de pins-hirsutes"] = {
51186,
},
["Forcecast Summon Goregek"] = {
51187,
},
["Invocation de Dajik le Chasse-guêpe"] = {
51188,
},
["Invocation de Zepik le chasseur de gorloc"] = {
51189,
},
["Invocation de Lafoo"] = {
51190,
},
["Invocation de Jaloot"] = {
51191,
},
["Invocation de Moudel"] = {
51192,
},
["Cosmetic - Fire Force Shield (Red)"] = {
51193,
},
["Cosmetic - Low Poly Fire"] = {
51195,
56274,
57931,
},
["Forcecast Summon Dajik"] = {
51196,
},
["Forcecast Summon Zepik"] = {
51197,
},
["Forcecast Summon Lafoo"] = {
51198,
},
["Forcecast Summon Jaloot"] = {
51199,
},
["Forcecast Summon Moodle"] = {
51200,
},
["Cosmetic - Smoking Corpse"] = {
51201,
250883,
},
["Détruire la goule"] = {
51202,
},
["Esprit rongé"] = {
51203,
},
["Summon Sanguine Spirit onKill"] = {
51205,
},
["Summon Sanguine Spirit (Missile Burst)"] = {
51208,
},
["Utiliser l'encens de Soo-fiett"] = {
51210,
},
["Despawn Sanguine Spirits"] = {
51212,
},
["Weather Shrine Active Aura"] = {
51213,
},
["Despawn Sanguine Spirit (visual)"] = {
51214,
},
["Disparition des prisonniers de Valgarde"] = {
51215,
},
["Alchemist's Apprentice Invisbuff"] = {
51216,
},
["Esclave de Goregek"] = {
51217,
51624,
},
["Kyle's Test Spell 2(Internal Only)"] = {
51220,
},
["Taxi pour l'Avant-poste de la Ligue des explorateurs"] = {
51221,
},
["Taxi Path Flavor"] = {
51222,
80010,
},
["Invocation d'un raptor"] = {
51224,
},
["Increased Attack Power 30"] = {
51225,
},
["Withered Batwing Kill Credit"] = {
51226,
},
["Muddy Mire Maggot Kill Credit"] = {
51227,
},
["Amberseed Kill Credit"] = {
51228,
},
["Chilled Serpent Mucus Kill Credit"] = {
51229,
},
["Alchemist Finklestein Kill Credit"] = {
51232,
},
["Captain Grondel Kill Credit"] = {
51233,
},
["Aura de la colline de Frénécœur"] = {
51234,
},
["Dan's Passenger 1 - Abandon"] = {
51238,
},
["Aura du refuge de Murmebrume"] = {
51239,
},
["ZP - Retch! (Bunny Aura)"] = {
51241,
},
["ZP - Retch! (Bunny)"] = {
51242,
},
["Placer la bannière"] = {
51247,
70511,
156222,
323154,
},
["Invocation de la bannière de la Croisade d'argent"] = {
51249,
},
["Dan's Eject All Passengers"] = {
51254,
},
["Flammes ardentes, geist"] = {
51255,
},
["Chaînes de crocilisque captif"] = {
51256,
},
["Invocation d'un crocilisque possédé"] = {
51257,
},
["Forcecast Summon Crocolisk"] = {
51258,
},
["Avertissement : limite"] = {
51259,
51272,
56966,
},
["Endurance augmentée : 25"] = {
51263,
},
["Bénédiction de Zim'Abwa"] = {
51265,
},
["Pilier de givre"] = {
51271,
167171,
281214,
316849,
},
["Increased Crit 15"] = {
51273,
},
["Agilité augmentée de 15"] = {
51274,
},
["Incinérer le cadavre"] = {
51276,
},
["Defeated Argent Footman KC"] = {
51279,
},
["Summon Sanguine Spirit (Short Missile Burst)"] = {
51280,
},
["Sanguine Spirit Pre-Aura"] = {
51282,
},
["Sanguine Spirit Pre-Aura2"] = {
51283,
},
["Feed Pet - Visual"] = {
51284,
},
["Frappe sanguine"] = {
51285,
262683,
445791,
},
["Invocation du serviteur de Freya"] = {
51286,
},
["Trait du chaos"] = {
51287,
69576,
77069,
79939,
116858,
135664,
138559,
156975,
161142,
163308,
164846,
170435,
170442,
170446,
178076,
183227,
183346,
185812,
186523,
186947,
189992,
192956,
193022,
196670,
205121,
211571,
213229,
215279,
215409,
216095,
230852,
235951,
243300,
295420,
394244,
394246,
418558,
434589,
474375,
1217169,
1240170,
1257298,
1275781,
},
["Tuer un ajout du tribunal"] = {
51288,
51289,
},
["Soif de l'âme"] = {
51290,
51291,
51292,
179870,
},
["Grand maître pêcheur"] = {
51293,
64484,
},
["Grand maître cuisinier"] = {
51295,
},
["Grand maître forgeron"] = {
51298,
},
["Grand maître travailleur du cuir"] = {
51301,
},
["Grand maître alchimiste"] = {
51303,
},
["Grand maître ingénieur"] = {
51305,
},
["Volonté inébranlable"] = {
51307,
373456,
},
["Grand maître tailleur"] = {
51308,
},
["Grand maître joaillier"] = {
51310,
},
["Grand maître enchanteur"] = {
51312,
},
["A Tangled Skein: Summon Broken Plague Sprayer"] = {
51314,
},
["Toucher lépreux"] = {
51315,
},
["Lobotomie"] = {
51316,
163615,
},
["Invocation d'un énorme crocilisque"] = {
51317,
},
["Freya Dummy"] = {
51318,
},
["Déguisement en fougères des sables"] = {
51319,
},
["Invocation du chaman Vekjik"] = {
51321,
},
["Injured Rainspeaker Quest Countdown"] = {
51323,
},
["Tir à la carabine RJR"] = {
51330,
},
["Toucher la pomme"] = {
51331,
},
["Manquer la pomme"] = {
51332,
},
["Creuser à la recherche de trésors"] = {
51333,
51405,
290857,
290892,
},
["Freya Trigger Dummy"] = {
51335,
},
["Injured Oracle Escort Start"] = {
51341,
},
["Invocation d'une bestiole test"] = {
51342,
},
["Effet de la Peur de Tranchepin"] = {
51343,
},
["Aura de la Peur de Tranchepin"] = {
51344,
},
["Invocation du coffre drakkari ancien"] = {
51345,
},
["Massue de la KapitalRisk !"] = {
51346,
51348,
51351,
51352,
51353,
},
["Massue de la KapitalRisk"] = {
51349,
51359,
51360,
},
["Bassin de Sholazar - Lianes de Freya"] = {
51354,
},
["Lanceur de harpon"] = {
51355,
},
["Vomi abominable"] = {
51356,
54340,
},
["Invocation d'une araignée"] = {
51357,
183394,
},
["Luge"] = {
51358,
},
["Holy Channeling"] = {
51361,
118247,
148466,
},
["Vague de la Nature"] = {
51365,
},
["Manquer la pomme, toucher l'oiseau"] = {
51366,
},
["Pure Evil: Entangling Roots Visual"] = {
51367,
},
["Signal de chute de pique-bœuf"] = {
51369,
},
["Invocation d'un spectre drakkari"] = {
51370,
},
["La pomme tombe par terre"] = {
51371,
},
["Lightning & Ice Channeling"] = {
51380,
},
["Lancer de grenade"] = {
51381,
1307121,
1307126,
1307128,
1307137,
1309741,
},
["Forcecast Summon Huge Crocolisk"] = {
51382,
},
["Arme runique gelée 2"] = {
51385,
},
["Arme runique gelée 3"] = {
51386,
},
["Arme runique gelée 4"] = {
51387,
},
["Arme runique gelée 5"] = {
51388,
},
["Pure Evil: Saronite Knockback"] = {
51393,
},
["Decimate State"] = {
51394,
},
["Force de vie"] = {
51395,
75026,
},
["Pure Evil: Korfax's Cleave"] = {
51396,
},
["Déterrer un cristal rayonnant"] = {
51397,
},
["Déterrer une armure luisante"] = {
51398,
},
["Déterrer une gemme rougeoyante"] = {
51400,
},
["Déterrer un plat poli"] = {
51401,
},
["Déterrer un trésor étincelant"] = {
51402,
},
["Despawn Crystal Handlers"] = {
51403,
},
["Clé rituelle en cristal"] = {
51404,
},
["Digging for Treasure Aura"] = {
51407,
},
["Grand ours de bataille"] = {
51412,
},
["Aura de Souffle venimeux"] = {
51414,
},
["Souffle venimeux"] = {
51415,
1290171,
1290174,
1293336,
1293337,
1299064,
1299065,
},
["Digging for Treasure Ping"] = {
51420,
},
["Frappe destructrice"] = {
51430,
},
["Libération de la puissance"] = {
51431,
},
["Invocation d'un serviteur décérébré"] = {
51433,
51436,
},
["Invocation d'un frôleur"] = {
51435,
},
["Os fumants"] = {
51437,
51438,
246917,
246918,
289352,
289353,
},
["Déterrer un lièvre étincelant"] = {
51441,
},
["Bénédiction du Lièvre étincelant"] = {
51442,
},
["Déterrer une blatte luisante"] = {
51443,
},
["Scintillement d'insecte luisant"] = {
51444,
},
["Check in With Bixie: Fizzcrank Airstrip to Dens of Dying Taxi"] = {
51446,
},
["Forcecast Set Oracle Friendly"] = {
51447,
},
["Oracle Intro Quest Complete"] = {
51448,
},
["Corruption runique"] = {
51460,
51462,
},
["Visage glacial"] = {
51461,
53274,
53275,
},
["Fureur de Frénécœur"] = {
51469,
},
["Puissance de fer"] = {
51484,
},
["Peau de terre"] = {
51489,
},
["Orage"] = {
51490,
52717,
53071,
55825,
57784,
59154,
60010,
71935,
77556,
79797,
80068,
204406,
204408,
221092,
222883,
227509,
228947,
238515,
252571,
252589,
252590,
252591,
270760,
281377,
371773,
372532,
385141,
385168,
385311,
397265,
397266,
397267,
1246513,
},
["Frappe continuelle"] = {
51491,
59039,
},
["Poing de fer"] = {
51494,
},
["Upper Deck - Bear Mount"] = {
51495,
},
["Rayon ciselant"] = {
51496,
59034,
75184,
},
["Brasier brûlant"] = {
51500,
58579,
86087,
122012,
131781,
206224,
228193,
228197,
228200,
247912,
288494,
427247,
},
["Clear Patrol Quests"] = {
51506,
},
["Invocation d'un éclaté"] = {
51507,
},
["E.N.G.I.N. festif"] = {
51508,
51510,
},
["Clear Patrol Quests II"] = {
51509,
},
["Jet de rocher de glace"] = {
51511,
51590,
},
["Aegis de Neltharion"] = {
51512,
},
["Clear Troll Patrol Quests"] = {
51515,
},
["Death Knight Initiate Visual"] = {
51519,
},
["Death Knight Initiate (Male, Human)"] = {
51520,
},
["Death Knight Initiate (Female, Human)"] = {
51534,
},
["Death Knight Initiate (Male, Night Elf)"] = {
51535,
},
["Death Knight Initiate (Female, Night Elf)"] = {
51536,
},
["Death Knight Initiate (Female, Dwarf)"] = {
51537,
},
["Death Knight Initiate (Male, Dwarf)"] = {
51538,
},
["Death Knight Initiate (Male, Gnome)"] = {
51539,
},
["Death Knight Initiate (Female, Gnome)"] = {
51540,
},
["Death Knight Initiate (Male, Draenei)"] = {
51541,
},
["Death Knight Initiate (Female, Draenei)"] = {
51542,
},
["Death Knight Initiate (Male, Orc)"] = {
51543,
},
["Death Knight Initiate (Female, Orc)"] = {
51544,
},
["Death Knight Initiate (Female, Troll)"] = {
51545,
},
["Death Knight Initiate (Male, Troll)"] = {
51546,
},
["Death Knight Initiate (Male, Tauren)"] = {
51547,
},
["Death Knight Initiate (Female, Tauren)"] = {
51548,
},
["Death Knight Initiate (Male, Forsaken)"] = {
51549,
},
["Death Knight Initiate (Female, Forsaken)"] = {
51550,
},
["Death Knight Initiate (Male, Blood Elf)"] = {
51551,
},
["Death Knight Initiate (Female, Blood Elf)"] = {
51552,
},
["Prendre de la viande dans les serres"] = {
51553,
},
["Bottes noires à garde en chitine"] = {
51568,
},
["Jambières arctiques sombres"] = {
51569,
},
["Plastron arctique sombre"] = {
51570,
},
["Garde-poignets arctiques"] = {
51571,
},
["Heaume arctique"] = {
51572,
},
["En patrouille"] = {
51573,
},
["Strip On Patrol Aura"] = {
51580,
},
["[DND] Creature Random Size (0 - 50)"] = {
51583,
},
["Torrent glacé"] = {
51584,
209692,
391019,
391020,
391021,
391022,
395873,
},
["Etat Mandebrume"] = {
51589,
},
["Ramasser un jeune drake primordial"] = {
51592,
51593,
},
["Invocation d'un jeune drake primordial"] = {
51595,
},
["Cocooned: Player Not On Quest"] = {
51596,
},
["Invocation d'un captif flaellé"] = {
51597,
},
["Cocooned: Player On Quest"] = {
51598,
},
["Invocation d'un fantassin captif"] = {
51599,
},
["Baffe"] = {
51601,
80146,
91050,
120738,
127433,
133160,
163126,
217490,
220956,
244888,
249864,
},
["Chaînes de Rhunok"] = {
51606,
51607,
},
["Arrêt statique"] = {
51612,
59033,
},
["Priest of Rhunok: Channel to Prophet"] = {
51616,
},
["Cosmetic - Arcane Force Shield (Yellow - Chest x1.25)"] = {
51619,
},
["Ombres déchaînées"] = {
51622,
57854,
81571,
325594,
},
["Pouls du gardien de Sholazar"] = {
51623,
},
["Breuvage mortel"] = {
51626,
197044,
},
["Énergie venimeuse"] = {
51637,
},
["Elemental Rift: Air Rift Visual"] = {
51638,
},
["Aura de la canopée Parlepluie"] = {
51639,
},
["Taunt Flag Targeting"] = {
51640,
},
["Aura du havre Touchétincelle"] = {
51641,
},
["Aura du campement Né-des-lances"] = {
51642,
},
["Aura du bastion de Kartak"] = {
51643,
},
["Aura du village Marchemousse"] = {
51644,
},
["Aura du pilier Confins-du-Ciel"] = {
51645,
},
["Invocation de terre gelée"] = {
51648,
},
["Aura du pilier Sang-de-vie"] = {
51649,
},
["Aura de la tanière des Pins-hirsutes"] = {
51650,
},
["Aura de la ruche de Saphir"] = {
51651,
},
["Aura du Cœur du fleuve"] = {
51652,
},
["Aura de gardien varleu"] = {
51653,
},
["Aura de gardien gorloc"] = {
51654,
},
["BOTM - Create Empty Brew Bottle"] = {
51655,
},
["Mount Mammoth Cue"] = {
51656,
},
["Drapeau de provocation"] = {
51657,
52605,
177735,
177736,
177740,
177741,
177760,
177761,
285956,
396061,
396063,
457161,
457165,
1272185,
1272188,
},
["Chevaucher un mammouth fracasse-défense"] = {
51658,
},
["Passer le harnais"] = {
51659,
},
["Livrer le mammouth"] = {
51660,
},
["Har'koa at the Altar of Har'koa: Invisibility"] = {
51666,
},
["Tailler dans le vif"] = {
51667,
197020,
},
["Bridle Channel"] = {
51670,
},
["Bélier"] = {
51678,
54107,
54109,
59730,
60206,
61757,
62308,
62345,
67441,
67796,
73740,
78372,
81888,
93492,
142665,
149417,
151686,
160147,
160193,
183922,
212981,
213805,
248780,
256228,
264254,
275568,
287099,
327098,
},
["Cabré"] = {
51681,
1231329,
},
["Série meurtrière"] = {
51690,
57840,
57841,
57842,
61851,
133009,
133010,
163287,
163288,
170687,
194364,
305356,
305359,
305360,
307207,
318541,
319107,
385813,
385814,
424556,
424562,
424564,
470786,
474478,
474483,
1230153,
1230916,
1235074,
1235097,
1235100,
1248011,
1248012,
1248032,
1248035,
1248065,
1248603,
1249937,
1259915,
1263280,
},
["BOTM - Empty Bottle Throw - Resolve"] = {
51694,
},
["BOTM - Empty Bottle Throw - Impact Creature"] = {
51695,
},
["BOTM - Empty Bottle Throw - Impact Ground"] = {
51697,
},
["Honneur des voleurs"] = {
51699,
198031,
198032,
},
["Portail de l'autel de Quetz'lun"] = {
51715,
},
["Frai du Néant"] = {
51716,
},
["Altar of Quetz'lun: Summon Material You"] = {
51717,
},
["Altar of Quetz'lun: Script Effect Player Cast Mirror Image"] = {
51718,
},
["Altar of Quetz'lun: Material You's Mirror Image Aura"] = {
51719,
},
["Dominer Achérus"] = {
51721,
54055,
},
["Éventail de couteaux"] = {
51723,
63753,
65955,
67706,
69921,
79584,
79851,
82789,
96098,
97667,
107105,
128044,
133085,
142163,
145422,
148140,
150981,
150982,
156676,
164463,
165755,
173104,
177105,
177119,
178053,
183936,
221515,
226063,
234278,
242485,
267354,
267357,
272380,
273606,
283676,
285005,
286361,
294868,
315951,
326459,
427000,
455907,
458582,
458639,
458654,
464353,
1216641,
1216642,
1247747,
1249931,
1260640,
1260641,
1297429,
1302106,
1302584,
},
["Complete Tenris Mirkblood Quest (TRAP)"] = {
51728,
},
["Bénédiction de Zim'Torga"] = {
51729,
51749,
},
["Shoot (Hemet Nesingwary)"] = {
51736,
},
["Orner la lame runique"] = {
51737,
51762,
51769,
51770,
51771,
},
["Rotation"] = {
51739,
51767,
191917,
328158,
328239,
330540,
},
["Effet de Piège d'immolation"] = {
51740,
},
["Suicide (No Log)"] = {
51744,
63417,
},
["Faire signe à Hemet d'attaquer"] = {
51748,
},
["Pas lourd de Lourdeau"] = {
51752,
},
["Element-Tamer Dagoda: Frost Channel"] = {
51754,
},
["Monter Lourdeau"] = {
51757,
},
["Renvoi du Feu"] = {
51758,
},
["Invoquer et monter Lourdeau"] = {
51759,
},
["Pluie de ténèbres"] = {
51761,
52149,
52152,
52171,
52180,
157772,
157773,
157780,
157785,
178517,
178518,
429046,
429047,
429049,
},
["Renvoi des Arcanes"] = {
51766,
},
["Scourge Invasion Blood Vat Bunny"] = {
51773,
},
["Brewfest - Relay Race - Intro - Fail Quest"] = {
51778,
},
["Éclair de givrefeu"] = {
51779,
69869,
69984,
70616,
88079,
146762,
164313,
167677,
199219,
431044,
468655,
1295919,
1295925,
},
["Invocation d'un protecteur sombre-rune"] = {
51780,
},
["Colère désordonnée"] = {
51781,
51782,
},
["Décharge statique"] = {
51783,
140472,
140474,
140475,
220227,
245745,
260527,
264012,
264013,
266778,
270610,
296518,
298675,
298682,
298683,
302384,
303366,
303367,
303370,
342243,
375653,
375715,
381614,
391717,
467297,
471089,
473983,
474174,
474179,
474189,
1218189,
1219504,
1251783,
1280960,
},
["Frappe spectrale"] = {
51786,
72198,
174540,
224175,
294514,
329466,
},
["Éclair mystique"] = {
51787,
337344,
},
["Ame égarée"] = {
51788,
184646,
195268,
213407,
333801,
},
["Créer Piège d'immolation"] = {
51790,
},
["Wolvar Location Ping"] = {
51791,
},
["Wolvar Location Periodic"] = {
51792,
},
["Gorloc Location Periodic"] = {
51793,
},
["Gorloc Location Ping"] = {
51794,
},
["Canalisation de l'ombre (10 s)"] = {
51795,
},
["Brewfest - Relay Race - Intro - Quest Complete"] = {
51798,
},
["Intelligence runique"] = {
51799,
},
["Puissance de Malygos"] = {
51800,
},
["Croissance cristalline"] = {
51805,
196776,
196783,
201165,
309442,
309456,
},
["Flux de puissance"] = {
51806,
1262719,
1262720,
},
["Portail d'Arthas"] = {
51807,
},
["Fureur des Bleus"] = {
51808,
},
["Brann Health Checker"] = {
51810,
},
["Complete Tenris Mirkblood Quest (ITEM)"] = {
51812,
},
["The Leaders at Jin'Alai: Summon the Treasure of Chulo the Mad"] = {
51813,
},
["The Leaders at Jin'Alai: Summon the Treasure of Gawanil"] = {
51814,
},
["The Leaders at Jin'Alai: Summon the Treasure of Kutube'sa"] = {
51815,
},
["Typhon"] = {
51817,
55087,
61391,
88074,
88075,
91341,
97636,
97637,
132469,
144205,
162631,
164337,
292155,
292156,
371793,
421636,
421647,
424373,
},
["Convulsion toute-puissante"] = {
51819,
61514,
},
["Remove Retainer Items"] = {
51822,
},
["Arthas Fléau Drakuru"] = {
51825,
},
["Drakuru Transform"] = {
51834,
},
["Cosmetic - Channel Omni"] = {
51835,
405243,
424449,
},
["Bananas Fall to Ground"] = {
51836,
},
["L'orange tombe à terre"] = {
51837,
},
["La papaye tombe à terre"] = {
51839,
},
["Despawn Fruit Tosser"] = {
51840,
},
["Portechancre"] = {
51841,
},
["Chicken Location Ping"] = {
51843,
},
["Force Cast Fruit Drop Trigger"] = {
51844,
},
["Gardien de Freya"] = {
51845,
62906,
62907,
62947,
},
["Poulet apeuré"] = {
51846,
},
["Bénédiction de la vierge bierrière"] = {
51847,
68269,
110167,
286589,
},
["Chaudron perturbé"] = {
51848,
},
["Chauve-souricette vampirique"] = {
51851,
},
["L'Œil d'Achérus"] = {
51852,
},
["Hache de tueur de monstre"] = {
51853,
},
["Trait de mort"] = {
51854,
51855,
220101,
264106,
289429,
324589,
330926,
340678,
340773,
340783,
341105,
344938,
361215,
387613,
430168,
440195,
453179,
1278893,
1278894,
},
["Châtiment au centuple"] = {
51856,
},
["Enchaînement de givre"] = {
51857,
79093,
79810,
152432,
155289,
159240,
},
["Siphon d'Achérus"] = {
51858,
51859,
},
["Breaking Through Jin'Alai: Summon Akil'zon"] = {
51861,
},
["Breaking Through Jin'Alai: Summon Zul'Aman Gods Master"] = {
51862,
},
["Breaking Through Jin'Alai: Quest Complete Force Cast"] = {
51863,
},
["Le joueur invoque Nass"] = {
51864,
},
["Invocation de Nass"] = {
51865,
},
["Donner un coup de pied à Nass"] = {
51866,
},
["Nass Say"] = {
51867,
},
["Nass Periodic Say"] = {
51868,
},
["Summon Nass Target Bunny"] = {
51869,
},
["Invocation : destrier de la mort"] = {
52382,
},
["Collecter un échantillon de cheveux"] = {
51870,
},
["Nass Kill Credit"] = {
51871,
},
["Échantillon de cheveux collecté"] = {
51872,
},
["Ver de sang"] = {
51873,
79893,
165763,
196361,
197509,
282186,
},
["Souffle de vent-froid"] = {
51877,
191038,
},
["Entaille glacée"] = {
51878,
},
["Ronger la chair"] = {
51879,
55856,
57076,
72728,
347000,
},
["Purifier l'esprit"] = {
51886,
66056,
82341,
103550,
173153,
234893,
},
["Rappeler l'Œil d'Achérus"] = {
51887,
52694,
},
["Invocation de l'Œil d'Achérus"] = {
51888,
416753,
},
["Quest Accept Summon Nass"] = {
51889,
},
["Vol de l'Œil d'Achérus"] = {
51890,
},
["But First My Offspring: Summon Released Offspring of Har'koa"] = {
51891,
},
["Eye of Acherus Visual"] = {
51892,
},
["Moustache de Har'koa"] = {
51895,
},
["Cri de la banshee"] = {
51897,
75438,
353951,
353952,
353955,
353956,
353957,
353958,
357720,
},
["Appel des morts"] = {
51900,
195585,
195587,
195588,
195589,
202441,
202442,
267958,
267959,
346084,
357205,
},
["Fouet de rêve"] = {
51901,
78921,
249237,
},
["Chaos"] = {
51902,
51903,
},
["Invocation de goules sur la Croisade écarlate"] = {
51904,
54522,
},
["Death Knight Rune Weapon Scaling"] = {
51906,
},
["Tir tranchepin"] = {
51907,
},
["Cosmetic - Shadowstep"] = {
51908,
127511,
137091,
1242215,
},
["Kickin' Nass and Takin' Manes: Quest Complete (Force Cast)"] = {
51909,
},
["Kickin' Nass: Quest Completion"] = {
51910,
},
["Résolution immortelle"] = {
51915,
180718,
185561,
191239,
1257914,
},
["Undying Resolve (MAKE VISIBLE TO SUMMONER ONLY)"] = {
51916,
},
["Cosmetic Steam Blast"] = {
51920,
},
["Rêve oppressant"] = {
51922,
51928,
},
["Eye of Acherus Flight (Boost)"] = {
51923,
},
["Costume de corsaire"] = {
51926,
403606,
},
["Death_Decay Visual"] = {
51927,
},
["Bloody Explosion (Green)"] = {
51929,
},
["Scourge Troll Transform"] = {
51930,
},
["Lancer l'orange"] = {
51931,
},
["Lancer la banane"] = {
51932,
},
["Lancer la papaye"] = {
51933,
},
["Trigger Throw Orange"] = {
51934,
},
["Trigger Throw Bananas"] = {
51935,
},
["Trigger Throw Papaya"] = {
51936,
},
["Visual Flash"] = {
51939,
},
["Etapes de la distillation terminées"] = {
51941,
},
["Distillation terminée"] = {
51943,
},
["Manœuvre d'évasion"] = {
51946,
173302,
},
["Margarita Kill Credit"] = {
51949,
},
["Chance sombrefer"] = {
51952,
},
["Pipe à herbe sombrefer"] = {
51953,
},
["Houblonné"] = {
51954,
},
["Poivrot redoutable"] = {
51955,
},
["Appel de la Gardienne de vie"] = {
51957,
},
["Téléportation : Zul'Farrak"] = {
51958,
},
["Filet à poulet"] = {
51959,
},
["Wyrm de givre de monte"] = {
51960,
},
["Captured Chicken Cover"] = {
51961,
},
["Proposer du punch de la jungle"] = {
51962,
},
["Encens du tourmenteur"] = {
51964,
},
["Déguisement du Fléau"] = {
51966,
52191,
52192,
52842,
},
["Mojo du dieu ours arctique"] = {
51967,
},
["An End to the Suffering: Quest Accept/Gossip Option"] = {
51968,
},
["Instabilité du déguisement du Fléau"] = {
51971,
},
["Forge Credit"] = {
51973,
51974,
},
["Town Hall Credit"] = {
51976,
51977,
},
["Gelée de jormungar"] = {
51978,
},
["Fort écarlate"] = {
51979,
},
["Scarlet Hold Credit"] = {
51980,
},
["Chapel Credit"] = {
51981,
51982,
},
["Yeux long-voyants"] = {
51985,
},
["Sur un cheval pâle"] = {
51986,
391817,
392096,
},
["Tonnerre et éclairs"] = {
51995,
140177,
1288049,
1288074,
1288087,
1288092,
1288235,
1292518,
1314051,
},
["Voile"] = {
52006,
109992,
110002,
130705,
178888,
178892,
195517,
195519,
},
["Mutagène éthérien"] = {
52009,
},
["Expiration du déguisement du Fléau"] = {
52010,
},
["Rayon de rénovation"] = {
52011,
},
["Montrer les dents"] = {
52021,
},
["Forme de fer"] = {
52022,
},
["Invocation du bol"] = {
52023,
},
["Kill Credit"] = {
52030,
52039,
52220,
52224,
52228,
52253,
52346,
52590,
52675,
52680,
53101,
55960,
59591,
59876,
60040,
60042,
63566,
64096,
64506,
65184,
66028,
66788,
67776,
68331,
68663,
73118,
74898,
77422,
77550,
83996,
84187,
84196,
84203,
84345,
84565,
85362,
85363,
85364,
85366,
85595,
85946,
88127,
88241,
88266,
88270,
88617,
88618,
88817,
88818,
89096,
89179,
89193,
89324,
89407,
89563,
89576,
89694,
91883,
92273,
92274,
92312,
92327,
92344,
92439,
92611,
93062,
93107,
93694,
94439,
94534,
94671,
97409,
97663,
97929,
97938,
98157,
98436,
98548,
98824,
99065,
102384,
102469,
102725,
102732,
102772,
102786,
102932,
103449,
103746,
103810,
104326,
104902,
104983,
105189,
105675,
106032,
106033,
106482,
106703,
125462,
149127,
151734,
151840,
151843,
153416,
153806,
153983,
153984,
153988,
153989,
154332,
154371,
155384,
155820,
156146,
156223,
156285,
156517,
156534,
156544,
156630,
156672,
156684,
156701,
156702,
156762,
156836,
156851,
156903,
157468,
157469,
157470,
157471,
157934,
158610,
159732,
160075,
161430,
161431,
162528,
162885,
162886,
162990,
165211,
165238,
167803,
169852,
170979,
176096,
177209,
177210,
177274,
177717,
177718,
181016,
181256,
181385,
183970,
185154,
185427,
185711,
186259,
186261,
186485,
188445,
188662,
188731,
189528,
189529,
189530,
191680,
197329,
197423,
198244,
198514,
198548,
199643,
199679,
202320,
202322,
202412,
202525,
202529,
202684,
203758,
204252,
204327,
205512,
206723,
207800,
207893,
209825,
209918,
210017,
210019,
210020,
210520,
211567,
211635,
212771,
213381,
216244,
216406,
216535,
220483,
224658,
227454,
227853,
227855,
228175,
228357,
228873,
228885,
228897,
229085,
229113,
229484,
229551,
229648,
229825,
229972,
229973,
230365,
230380,
230675,
230863,
230864,
230865,
230972,
231247,
231373,
231800,
231906,
232615,
232779,
232888,
233082,
233083,
233084,
233085,
233086,
233088,
233121,
233123,
233156,
233330,
233456,
233483,
234088,
234198,
234215,
234218,
234306,
234520,
234614,
239394,
239488,
240221,
240233,
240240,
240601,
241218,
241230,
242120,
242158,
242986,
243063,
243334,
243344,
243370,
243371,
243381,
243636,
243684,
244023,
244077,
244175,
244178,
244179,
244308,
244391,
244500,
244516,
244999,
245007,
245431,
245720,
245823,
245838,
245945,
245989,
245999,
246000,
246113,
246221,
247001,
247276,
247516,
248137,
248153,
248159,
248620,
248629,
248644,
248954,
249809,
249914,
250748,
250749,
250750,
250835,
250836,
251072,
251138,
251157,
251158,
251198,
251277,
251299,
251442,
251443,
252371,
252579,
252593,
252931,
252933,
253043,
253075,
253195,
253311,
253641,
253758,
253848,
253957,
254005,
254006,
254007,
254102,
254546,
254547,
254548,
254549,
254550,
254836,
254982,
254983,
256110,
256114,
256115,
256117,
256118,
256307,
256559,
256603,
258664,
258809,
261205,
261822,
261979,
262597,
262680,
262871,
262881,
263145,
265185,
265186,
265715,
265959,
266028,
266076,
267079,
267370,
267371,
267372,
267839,
268676,
268677,
268678,
268679,
268680,
268681,
268682,
268683,
268684,
268890,
268891,
268892,
269122,
269647,
269952,
271252,
272132,
272170,
272628,
273314,
273572,
273791,
274617,
275608,
276937,
277202,
277380,
278651,
278790,
278835,
278836,
279299,
280088,
280089,
280533,
280534,
280777,
280794,
280808,
280960,
281134,
281341,
281873,
282666,
282780,
282923,
283515,
283817,
283913,
283948,
283950,
283951,
283969,
284153,
284154,
284191,
284220,
284843,
285741,
285770,
285844,
286189,
287040,
287041,
287454,
287781,
288352,
288358,
288811,
289476,
290189,
290684,
290773,
290831,
290847,
291319,
291493,
291567,
292584,
292816,
293971,
294041,
296371,
296622,
296664,
297246,
298059,
298706,
298994,
299236,
299282,
299444,
299620,
299695,
299701,
299930,
299931,
300097,
300099,
300114,
300202,
300622,
301194,
301195,
301936,
302374,
302446,
303869,
303889,
304684,
304864,
304903,
304973,
305021,
305686,
305706,
305744,
305762,
305765,
305823,
305855,
305856,
305890,
306298,
306400,
306935,
306976,
307203,
307304,
309037,
309557,
309782,
310114,
311039,
311970,
311973,
312015,
314808,
315046,
315211,
315853,
315854,
315868,
315903,
315969,
316015,
316017,
316699,
316962,
316963,
316965,
316966,
316967,
317148,
317193,
317194,
317584,
317585,
317586,
317682,
317835,
317836,
317942,
317981,
319099,
319185,
319194,
319599,
320023,
320157,
322060,
323046,
325459,
325634,
325636,
326277,
326279,
326280,
326560,
326582,
326665,
326666,
326742,
326743,
327151,
327695,
327841,
329735,
330088,
330090,
330091,
330851,
331593,
331595,
331596,
331597,
331797,
331853,
331854,
331855,
331856,
333017,
335490,
335678,
336520,
336596,
336597,
338445,
339823,
340009,
340065,
340066,
342089,
342090,
342091,
342092,
342095,
342096,
342097,
342098,
342115,
342164,
342295,
343767,
343930,
343951,
343989,
343990,
344040,
344054,
344056,
344082,
344083,
344084,
344086,
344102,
344103,
344104,
344106,
344152,
344173,
344175,
344176,
344184,
344185,
344186,
344188,
344189,
344190,
344191,
344192,
344193,
344194,
344195,
344196,
344197,
344198,
344199,
344200,
344534,
344539,
344540,
344541,
344542,
344547,
344554,
344573,
344891,
345205,
345206,
345216,
345435,
345437,
345584,
345585,
345586,
345588,
345590,
345591,
345592,
345593,
345677,
345679,
345712,
345728,
345738,
345761,
345868,
345878,
345879,
345880,
345881,
345882,
345884,
345900,
345973,
346124,
346362,
346372,
346373,
347365,
347558,
347567,
347568,
347570,
347571,
347584,
347627,
348280,
348491,
350545,
351984,
352189,
352738,
353542,
354415,
355177,
355188,
355803,
355808,
355817,
357679,
358737,
359007,
359440,
360564,
360773,
360974,
361507,
361534,
361537,
361578,
361617,
361619,
363005,
364457,
364597,
364598,
364600,
364601,
365906,
365917,
369381,
369383,
369825,
369867,
370334,
370809,
372346,
372507,
372673,
372709,
372732,
372744,
372804,
373653,
373654,
376307,
376309,
377134,
377769,
377975,
384166,
387271,
387345,
387351,
387353,
392816,
395611,
396618,
396725,
397369,
397533,
398262,
398920,
398921,
404143,
405456,
407093,
414290,
414294,
420802,
421525,
426338,
428380,
431604,
433217,
438574,
438575,
447067,
447081,
447110,
456372,
456373,
456374,
456375,
456376,
456377,
456378,
456380,
456381,
456383,
456384,
456385,
456386,
456387,
456388,
1214460,
1214462,
1214925,
1219013,
1219360,
1224907,
1225345,
1225767,
1227170,
1227609,
1228054,
1232985,
1233378,
1237706,
1240873,
1240880,
1241265,
1245684,
1245686,
1245703,
1249396,
1249485,
1249617,
1250310,
1259238,
1260043,
1267119,
1270270,
1280063,
1280922,
1285209,
1285212,
1287692,
1293378,
1295153,
},
["Attirer la goule"] = {
52037,
},
["Kill Credit Script Effect"] = {
52038,
68330,
78281,
78512,
},
["Freya Conversation Credit"] = {
52045,
},
["Bénédiction de Zim'Rhuk"] = {
52051,
},
["Projectile guidé"] = {
52053,
67192,
260811,
260813,
260815,
260829,
260835,
260836,
260837,
260838,
287575,
287576,
312108,
312109,
312126,
1227441,
1227442,
1228335,
},
["Téléportation de Sholazar à Un'goro"] = {
52056,
},
["Téléportation d'Un'Goro à Sholazar"] = {
52057,
},
["Peur de l'éclair"] = {
52061,
},
["Projeter dans les airs"] = {
52063,
171664,
1243610,
},
["Throw Bomb Periodic Aura"] = {
52065,
},
["L'appel de l'Etymidian"] = {
52066,
52081,
52082,
},
["Aura de régénération"] = {
52067,
57056,
},
["Blightguard Trigger Remove Disguise"] = {
52068,
},
["Blightguard Remove Disguise"] = {
52069,
},
["Invocation d'un Nain aventureux"] = {
52070,
},
["Rage meurtrière"] = {
52071,
},
["Nain donne une orange"] = {
52073,
},
["Nain donne des bananes"] = {
52074,
},
["Immunité du chevaucheur Etymidian"] = {
52075,
},
["Nain donne une papaye"] = {
52076,
},
["Flammes ardentes persistentes"] = {
52077,
},
["Trigger Spawn Dwarf"] = {
52078,
},
["Impact d'éclair ardent"] = {
52079,
},
["Craquement d'os"] = {
52080,
},
["Couteau d'Ahunae"] = {
52083,
52090,
},
["Drakuramas Teleport Script 01"] = {
52089,
},
["Drakuramas Teleport 01"] = {
52091,
},
["Charge électrique temporaire"] = {
52092,
52097,
},
["Cosmetic Teleport Effect"] = {
52096,
199497,
},
["Charger"] = {
52098,
56458,
118025,
165873,
270103,
286612,
296266,
1214013,
1214027,
},
["Invocation d'un pisteur frénécœur"] = {
52100,
},
["Poings ardents"] = {
52101,
76086,
175593,
272668,
272669,
},
["Sommeil de gorloc"] = {
52102,
},
["Animation de la marche furtive"] = {
52103,
},
["Coup ardent"] = {
52105,
},
["Faisceau de canalisation"] = {
52106,
},
["Maîtres de Joug-d'hiver"] = {
52108,
},
["Déposer les rondins"] = {
52115,
},
["Éclats vibrants"] = {
52117,
52118,
},
["Intensité de Jaloot"] = {
52119,
},
["Asticot de sang"] = {
52121,
249251,
},
["Rayon de machine à sang"] = {
52122,
},
["Attaque d'assombrisseur des cieux"] = {
52124,
52125,
52147,
},
["Provoquer les asticots"] = {
52126,
249249,
},
["Bouclier d’eau"] = {
52127,
52128,
173164,
271486,
276163,
276774,
277827,
277976,
289211,
399942,
412685,
412686,
412687,
},
["Coup gigantesque"] = {
52139,
},
["Chaînes marchemousses"] = {
52140,
},
["Œil de Sombrelune"] = {
52141,
132789,
},
["Invocation d'une victime marchemousse"] = {
52142,
},
["Invocation d'une rune explosive"] = {
52144,
249268,
},
["Cosmetic - Love"] = {
52148,
62011,
111786,
129486,
372036,
},
["Filet à chauve-souris"] = {
52151,
},
["Canon automatique sur monture"] = {
52153,
},
["Invocation de babioles brillantes"] = {
52156,
},
["Mosswalker Quest Credit"] = {
52157,
},
["Mosswalker Self Ping"] = {
52159,
},
["Correct Tracks"] = {
52160,
},
["Gekgek's Say Trigger"] = {
52161,
},
["Gekgek's Say Periodic"] = {
52162,
},
["Traces incorrectes"] = {
52163,
},
["Scourge Invasion Blood Machine Beam, Vat"] = {
52164,
},
["Cosmetic - Stun Permanent (no anim)"] = {
52165,
},
["Blood Machine Bunny Dest Machine OnSpawn"] = {
52168,
},
["Ravage de la victime marchemousse"] = {
52170,
},
["Célèbre chapeau de don Carlos"] = {
52172,
},
["Déchiffrage"] = {
52175,
364892,
366214,
366215,
373854,
380552,
380553,
380554,
380555,
380556,
380558,
380559,
380560,
380561,
380562,
380563,
380564,
380565,
380566,
380567,
380568,
380569,
380570,
380571,
380572,
380573,
380574,
380575,
380576,
380577,
380578,
380579,
380580,
380581,
380582,
380583,
380584,
380585,
380586,
380587,
380588,
380589,
380590,
380591,
380592,
380593,
380594,
380595,
380596,
380597,
380598,
380599,
380600,
380601,
380602,
380603,
380604,
380605,
380606,
380607,
380608,
380609,
380610,
380611,
380612,
380613,
380614,
380615,
380683,
380684,
380686,
380687,
380688,
380689,
380690,
380691,
380692,
380693,
380694,
380695,
380696,
380697,
380698,
380699,
380700,
380701,
380702,
380703,
380704,
380705,
380706,
380707,
380708,
380709,
380710,
380711,
380712,
380713,
380714,
380715,
380716,
380718,
380719,
380720,
380721,
380722,
380723,
380724,
380725,
380726,
380727,
380728,
380729,
380731,
380732,
380733,
380734,
380735,
380736,
380737,
380738,
380739,
380740,
380741,
380742,
380743,
380744,
380745,
380746,
380747,
380748,
380749,
380750,
380752,
380943,
380944,
380945,
380946,
380947,
380948,
380949,
380950,
380951,
380952,
380953,
380954,
380955,
380956,
380957,
380958,
380959,
380960,
380961,
380962,
380963,
380964,
380965,
380966,
380967,
380968,
380969,
380970,
380971,
380972,
380973,
380974,
380975,
380976,
380977,
380978,
380979,
380980,
380981,
380982,
380983,
380984,
380985,
380986,
380987,
380988,
380989,
380990,
380991,
380992,
380993,
380994,
380995,
380996,
380997,
380998,
380999,
381000,
381001,
381002,
381003,
381004,
381005,
381176,
381177,
381178,
381179,
381180,
381181,
381182,
381183,
381184,
381185,
381186,
381187,
381188,
381189,
381190,
381191,
381192,
381193,
381194,
381195,
381196,
381197,
381198,
381199,
381200,
381201,
381202,
381203,
381204,
381205,
381206,
381207,
381208,
381209,
381210,
381211,
381212,
381213,
381214,
381215,
381216,
381217,
381218,
381219,
381220,
381221,
381222,
381223,
381224,
381225,
381226,
381227,
381228,
381229,
381233,
381234,
381235,
385631,
394780,
394789,
398365,
398368,
398369,
398371,
398372,
398374,
398375,
399865,
399866,
399867,
399868,
399869,
399870,
399871,
399872,
399873,
399874,
399875,
399876,
399877,
399878,
399879,
399880,
399881,
399882,
399883,
399884,
399885,
399886,
399887,
399888,
399889,
399890,
399891,
399892,
399893,
399894,
399895,
399896,
399897,
399898,
399899,
399900,
399901,
399902,
399903,
399904,
399905,
399906,
399907,
399908,
399909,
399910,
399911,
399912,
399913,
399914,
399915,
399916,
399917,
399918,
399919,
399920,
399921,
399922,
399924,
399925,
399926,
399927,
399928,
399929,
399930,
399931,
399932,
409482,
410722,
410775,
417096,
417097,
417098,
417099,
417100,
417101,
417102,
417103,
417104,
417105,
417106,
417107,
417108,
417110,
417111,
417112,
417113,
417114,
417115,
417116,
417117,
417118,
417119,
417461,
417877,
417879,
417880,
417882,
417883,
418518,
419941,
420460,
420708,
421623,
421628,
424532,
425647,
425815,
425817,
425835,
425844,
425845,
425862,
425863,
425865,
425866,
425868,
425869,
425870,
426085,
426087,
429005,
429027,
430348,
430506,
431005,
434849,
437075,
439420,
451741,
},
["Tombeau du Sans-cœur"] = {
52182,
},
["Liens de soumission"] = {
52185,
},
["I Sense a Disturbance: Summon Har'koa's Kitten"] = {
52186,
},
["I Sense a Disturbance: Character Force Cast From Gossip"] = {
52187,
},
["I Sense a Disturbance: Abandon Vehicle"] = {
52189,
},
["Invocation d'une gargouille (véhicule)"] = {
52190,
},
["Force Cast Scourge Disguise"] = {
52193,
},
["Force Cast Summon Gargoyle"] = {
52194,
},
["Vainqueur couvegivre"] = {
52196,
},
["Parchemin dans le coffre"] = {
52198,
},
["Vic's Plane Dummy"] = {
52199,
},
["Invocation d'une machine volante de Vic"] = {
52200,
},
["Tir de Gundam"] = {
52201,
52202,
},
["Gargoyle Flight: Abandon Vehicle"] = {
52203,
},
["Ejection du passager 3"] = {
52205,
64631,
},
["Attaque bondissante au visage"] = {
52206,
52631,
69504,
71164,
83008,
},
["Dévorer un humanoïde"] = {
52207,
52632,
53110,
53111,
69503,
71163,
83007,
},
["Rainspeaker Treasures: Invisibility"] = {
52213,
},
["Rainspeaker Treasures: See Invisibility"] = {
52214,
},
["Kartak and Sparktouched: Invisibility"] = {
52215,
},
["Kartak and Sparktouched: See Invisibility"] = {
52217,
},
["Machine volante de Vic"] = {
52218,
},
["Le souffle de Har'koa"] = {
52219,
},
["Zone vide de la fontaine d'âmes"] = {
52222,
},
["Ecrabouiller"] = {
52223,
152584,
153269,
208116,
208118,
208119,
208123,
},
["Cosmetic - Infected Wounds"] = {
52225,
},
["Poser la machine volante"] = {
52226,
56793,
},
["Diluer le chaudron de chancre"] = {
52227,
},
["Infecté par la peste"] = {
52230,
},
["Effet de chaudron dilué"] = {
52231,
},
["Invocation d'un chancregarde en alerte"] = {
52232,
},
["Teleport Visual (Evil)"] = {
52233,
52235,
},
["Summon Pumpkin Burst Delay"] = {
52236,
},
["Piétinement fracassant"] = {
52237,
59529,
142771,
157291,
157307,
157308,
157310,
157311,
211785,
269674,
275552,
319188,
322978,
445559,
1257502,
1264344,
},
["Hargne"] = {
52238,
52654,
52661,
308452,
},
["Drakuramas Teleport Script 02"] = {
52239,
},
["Drakuramas Teleport 02"] = {
52240,
},
["Dark Banish State"] = {
52241,
},
["Foundation for Revenge: Soul Font Void Channel"] = {
52242,
},
["Rayonnement orange, petit"] = {
52243,
},
["Charmer un geist"] = {
52244,
},
["Ramasser le cristal chancreux"] = {
52245,
},
["Dan's Passenger 2 - Abandon"] = {
52246,
},
["Cibler cristal"] = {
52247,
},
["Kill Credit - Blighted Geist"] = {
52248,
},
["Maléfice d'air de Quetz'lun"] = {
52249,
},
["Maléfice de Quetz'lun"] = {
52250,
},
["Badine maléficieuse de Quetz'lun"] = {
52251,
},
["Canalisation de charme"] = {
52252,
52389,
52487,
53102,
},
["Roquettes air-air"] = {
52254,
},
["Moteur en feu"] = {
52255,
},
["Vic's Flying Machine Validate"] = {
52256,
},
["Invocation d'un cristal chancreux récolté"] = {
52258,
},
["Vic's Flying Machine Aggro Dummy"] = {
52259,
},
["Vic's Flying Machine Aggro Periodic"] = {
52260,
},
["Piège de cristal chancreux collecté"] = {
52261,
},
["Acculé et enragé !"] = {
52262,
},
["Cheval volé"] = {
52263,
},
["Livraison du cheval volé"] = {
52264,
},
["Saisie"] = {
52265,
255608,
339745,
359585,
430209,
443468,
451402,
1249075,
},
["Appel du cavalier noir"] = {
52266,
},
["Despawn Horse"] = {
52267,
},
["Impact violent"] = {
52271,
168944,
168959,
168961,
279696,
279697,
},
["Consumer un gorloc"] = {
52274,
},
["Royaume des ombres"] = {
52275,
52357,
52359,
52693,
260542,
441868,
1266188,
},
["Invocation de Kartak"] = {
52276,
},
["Invocation du destrier de la mort"] = {
52277,
52291,
},
["Maléfice de feu de Quetz'lun"] = {
52278,
},
["Hell Hath a Fury: High Priestess Tua-Tua on Burn"] = {
52279,
},
["Destrier délié"] = {
52280,
},
["Flamme du Voyant"] = {
52281,
},
["Rugissement du seigneur de guerre"] = {
52283,
},
["Maléfice de givre de Quetz'lun"] = {
52287,
},
["Invocation d'un cavalier noir d'Achérus"] = {
52289,
},
["Eléments maîtrisés"] = {
52290,
},
["Despawn Dark Rider of Acherus"] = {
52294,
},
["DK 1"] = {
52298,
52299,
52300,
52301,
52312,
},
["Hell Hath a Fury: High Priest Hawinni on Frozen"] = {
52303,
},
["Charge furieuse"] = {
52305,
52311,
101025,
138062,
138063,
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
425029,
425031,
455846,
455848,
455851,
455853,
},
["Glaire collectée"] = {
52306,
},
["Glaire d'hydre"] = {
52307,
},
["Prendre un échantillon de glaire"] = {
52308,
},
["Volonté du guerrier"] = {
52309,
},
["Début de la course du destrier de la mort"] = {
52313,
52360,
},
["Placer les charges"] = {
52315,
},
["Heurtoir du bûcheron"] = {
52318,
},
["Requiem du cavalier"] = {
52319,
},
["Hell Hath a Fury: Random Circumference Point Ice Chunk"] = {
52320,
},
["Persévérance des dieux"] = {
52321,
52323,
},
["Détonation des charges"] = {
52322,
},
["Explosion de chariot du Fléau"] = {
52324,
},
["Explode Scourgewagon:Roller"] = {
52325,
},
["Traquenard des ombres"] = {
52327,
183742,
183758,
189187,
245738,
245741,
245742,
254143,
254144,
254151,
254585,
254586,
254587,
387673,
387680,
387693,
387698,
1234231,
1234232,
1234235,
},
["Limon malléable"] = {
52328,
},
["Explode Scourgewagon:Frame"] = {
52329,
},
["Explode Scourgewagon:Grill"] = {
52330,
},
["Explode Scourgewagon:Wheel"] = {
52332,
},
["Invocation de Soo-palonion"] = {
52333,
},
["Limon grossier"] = {
52334,
},
["Enlever le déguisement du Fléau"] = {
52335,
},
["DK 1 Trigger Missile"] = {
52336,
52337,
},
["Esprit de Har'koa"] = {
52340,
},
["Mal bouillonnant"] = {
52342,
},
["Krik'Thir Subboss Aggro Trigger"] = {
52343,
},
["Mal ancien"] = {
52345,
},
["Techniques du cavalier"] = {
52347,
},
["Début de la course"] = {
52348,
293258,
},
["Dépasser"] = {
52349,
52350,
},
["Protection de Quetz'lun"] = {
52351,
},
["Dévorer la chair"] = {
52352,
52467,
58758,
58762,
70393,
245101,
323696,
330586,
337943,
},
["Script Effect - Creature Capture GUID to Dot Variable"] = {
52353,
},
["Script Effect - Creature Attack GUID from Dot Variable"] = {
52354,
},
["Quest Complete Credit Credit"] = {
52355,
},
["Pattes rapides"] = {
52358,
},
["Course de la mort terminée"] = {
52361,
},
["Appel du cavalier"] = {
52362,
},
["Appel de Salanar"] = {
52363,
},
["Téléportation des défenseurs"] = {
52364,
},
["Split Teleport (Horde) (Boat 1)"] = {
52365,
},
["Rituel de Quetz'lun"] = {
52366,
},
["You Reap What You Sow: Quetz'lun's Ritual 02"] = {
52367,
},
["Détonation des explosifs"] = {
52369,
52371,
},
["Periodic Despawn Check"] = {
52370,
},
["Récupération du pouvoir"] = {
52381,
265578,
},
["Cosmetic - Periodic Cower Effect"] = {
52384,
},
["Cosmetic - Periodic Cower"] = {
52385,
},
["You Reap What You Sow: Ritual Bunny Channel"] = {
52388,
},
["Charmer un serviteur de Drakuru"] = {
52390,
},
["Terre brûlée"] = {
52392,
52393,
78904,
84324,
114460,
114461,
114463,
114464,
114465,
126856,
126858,
126859,
126862,
126865,
129243,
146221,
146223,
146225,
146228,
146402,
146404,
151766,
151767,
151775,
194324,
227481,
227482,
247135,
247136,
283833,
283834,
283836,
294563,
294709,
294904,
295664,
296375,
370468,
372820,
372825,
373139,
373152,
402401,
402431,
402437,
402444,
405887,
},
["Rage féroce"] = {
52400,
},
["Force étourdissante"] = {
52402,
},
["Invocation d'un golem en fusion"] = {
52405,
},
["WotLK Prologue Light Beam"] = {
52407,
},
["Explosion d'hydroglycérine"] = {
52408,
66676,
},
["Destructive Ward Kill Credit"] = {
52409,
},
["Placer la charge d'hydroglycérine"] = {
52410,
54026,
},
["Darmuk Kill Credit Pulse"] = {
52412,
},
["Darmuk Kill Credit to Master"] = {
52413,
},
["Tirer le chariot de mine"] = {
52414,
52465,
52595,
},
["Porte de l'hydroglycérine"] = {
52415,
52418,
66271,
},
["Invocation d'un chariot de mine"] = {
52416,
141550,
141554,
},
["Déposer une charge d'hydroglycérine"] = {
52417,
},
["Déviation"] = {
52419,
52420,
52879,
59181,
92614,
92615,
114274,
128346,
184778,
256711,
363567,
},
["Wyrmrest Defender: On Low Health Boss Emote to Controller - Random"] = {
52421,
},
["Zero Tolerance Heartbeat Script"] = {
52422,
},
["Traumatisme crânien"] = {
52425,
},
["Servant of Drakuru Heartbeat Periodic"] = {
52426,
},
["WotLK Prologue Light Beam, minor"] = {
52427,
},
["Force Unit to cast Light Beam, minor"] = {
52428,
},
["Esprit déformé"] = {
52430,
},
["Corps déformé"] = {
52431,
},
["Frappe d'immolation"] = {
52433,
59530,
},
["Canon écarlate"] = {
52435,
},
["Assaut du canon écarlate"] = {
52436,
},
["Invocation d'un nueux grouillant"] = {
52438,
52439,
},
["Essaim"] = {
52440,
56158,
56159,
56281,
157920,
157921,
157936,
214450,
214456,
225202,
310414,
446272,
1266549,
1266553,
},
["Refroidissement"] = {
52441,
52443,
101357,
101512,
141639,
141649,
219090,
246735,
374399,
375967,
375969,
375970,
398845,
},
["Maître du canon écarlate"] = {
52447,
},
["Summon Skittering Infector Periodic"] = {
52448,
},
["Invocation d'un contaminateur grouillant"] = {
52449,
52450,
},
["Invocation de goules"] = {
52451,
52478,
70612,
102603,
102604,
102607,
306097,
},
["Breaking Through Jin'alai: Summon Jan'Alai"] = {
52452,
},
["Breaking Through Jin'Alai: Summon Halazzi"] = {
52453,
},
["Breaking Through Jin'Alai: Summon Nalorakk"] = {
52454,
},
["Suppression de la régénération de points de vie de véhicule JcJ"] = {
52455,
},
["Soldats de Drak'aguul"] = {
52457,
},
["Ordres de Drak'aguul"] = {
52458,
},
["Fin du round"] = {
52459,
},
["Rage irrésistible"] = {
52461,
53172,
54356,
},
["Se cacher dans un chariot de mine"] = {
52462,
52463,
},
["Invocation d'un mineur écarlate"] = {
52464,
},
["Malédiction drakkari"] = {
52466,
},
["Don du moissonneur"] = {
52479,
52481,
52482,
},
["Explosion de goule"] = {
52480,
58825,
67751,
67754,
70787,
},
["Har'koa at Zim'Torga: Invisibility & Mod Scale"] = {
52483,
},
["Zim'Torga: See Har'koa at Zim'Torga Invisibility"] = {
52484,
},
["Altar of Har'koa: See Har'koa at the Altar of Har'koa Invisibility"] = {
52485,
},
["You Reap What You Sow: Quest Complete Force Cast"] = {
52486,
},
["Charmer une abomination boursouflée"] = {
52488,
},
["You Reap What You Sow: Respawn Chain Bunnies"] = {
52489,
},
["Scarlet Miner Ghoul Transform"] = {
52490,
},
["Illumination élémentaire"] = {
52495,
},
["Flatulence"] = {
52497,
59564,
},
["Compteur de goule écarlate"] = {
52500,
},
["Aura de sélénien surpuissante"] = {
52503,
},
["Scarlet Miner Ghost Transform"] = {
52505,
},
["Présence de Ragepatte"] = {
52507,
},
["Plein à craquer"] = {
52508,
52510,
52811,
59576,
59579,
59580,
467924,
467925,
},
["Don de Tharon'ja"] = {
52509,
},
["Oracle Faction Tracking Quest"] = {
52511,
},
["Entoilage - Rets meurtriers"] = {
52512,
},
["Gothik Ghoul Ping"] = {
52513,
52514,
},
["Wolvar Faction Tracking Quest"] = {
52515,
},
["Plein à craquer : Os"] = {
52516,
},
["Scarlet Ghoul Credit"] = {
52517,
},
["Summon Artruis Quest Complete"] = {
52518,
},
["Explogoule"] = {
52519,
52672,
53278,
53632,
58137,
},
["Explosion d'abomination : viande"] = {
52520,
},
["Zapgoule"] = {
52521,
},
["Hémotoxine"] = {
52522,
52871,
58781,
58782,
354124,
1291471,
},
["Explosion d'abomination : viande sanglante"] = {
52523,
},
["Rets aveuglants"] = {
52524,
59365,
85826,
},
["Bile émétique"] = {
52527,
58810,
245119,
},
["Split Teleport (Horde) (Boat 2)"] = {
52528,
},
["Invocation d'une anguille vasondule"] = {
52533,
},
["Fixate Trigger"] = {
52536,
74926,
1285906,
},
["Forceitem Goregek"] = {
52542,
},
["Forceitem Dajik"] = {
52544,
},
["Forceitem Zepik"] = {
52545,
},
["Initiate Kill Check"] = {
52546,
},
["Forceitem Lafoo"] = {
52547,
},
["Forceitem Jaloot"] = {
52548,
},
["Forceitem Moodle"] = {
52549,
},
["Sommeil de varleu"] = {
52550,
},
["Arbre de vie surpuissant"] = {
52553,
},
["Dispel Scarlet Ghoul Credit Counter"] = {
52555,
},
["Invocation de Drostan"] = {
52556,
},
["Force Master to Cast Summon"] = {
52559,
},
["Invocation du sang du Dieu très ancien"] = {
52560,
},
["Attrape-zombie d'Arthas"] = {
52562,
},
["Corruption du Dieu très ancien"] = {
52564,
82361,
82363,
},
["Explosion de Troll"] = {
52565,
105310,
252291,
},
["Cuissards en cobalt"] = {
52567,
},
["Ceinture en cobalt"] = {
52568,
},
["Bottes en cobalt"] = {
52569,
},
["Plastron en cobalt"] = {
52570,
},
["Heaume en cobalt"] = {
52571,
},
["Epaulières en cobalt"] = {
52572,
},
["Drostan On Spawn"] = {
52573,
},
["Du combustible pour le feu : Explosion de Troll"] = {
52575,
},
["Pulsation électromagnétique"] = {
52576,
54735,
54750,
467559,
1213380,
},
["Explode Troll:Meat"] = {
52578,
},
["Explode Troll:Bloody Meat"] = {
52580,
},
["Flesh Visual"] = {
52582,
},
["Influence du dieu ancien"] = {
52583,
},
["Influence du Dieu très ancien"] = {
52584,
},
["Cue Drostan Response Set 1"] = {
52585,
},
["Assign Kill Credit to Master"] = {
52587,
64095,
},
["Évasion sur un griffon squelette"] = {
52588,
52589,
},
["Forcecast See Chicken Invis"] = {
52591,
},
["Malédiction de fatigue"] = {
52592,
59368,
76094,
},
["Feindre la mort d'abomination boursouflée"] = {
52593,
},
["Forcecast See Treasure Invis"] = {
52594,
},
["Médaillon de Mam'toth"] = {
52596,
},
["Chapitre II"] = {
52597,
},
["Le fort d'Ébène : Chapitre II, Tribune"] = {
52598,
},
["Hors limites"] = {
52599,
94754,
109432,
118397,
118399,
128795,
128796,
142149,
152374,
152375,
156738,
156739,
166613,
166614,
218436,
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
276744,
281599,
281610,
287713,
287714,
287901,
296303,
297458,
327419,
327420,
330262,
332967,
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
1254406,
1254407,
1277739,
1278913,
},
["Mammouth enragé"] = {
52600,
},
["Enraged Mammoth: Trample Aura for On Death Kill Credit"] = {
52607,
},
["Lancer la lanterne"] = {
52608,
81764,
341689,
},
["Rugissement sauvage"] = {
52610,
62071,
},
["Enchanted Tiki Warrior: Enchanted Tiki Warrior Visual 01"] = {
52614,
},
["Frigy"] = {
52615,
170225,
170293,
},
["Invocation d'un chef drakkari"] = {
52616,
},
["Enchanted Tiki Warrior: Enchanted Tiki Warrior Visual 02"] = {
52617,
},
["Enchanted Tiki Warrior: Enchanted Tiki Warrior Visual 03"] = {
52618,
},
["Enchanted Tiki Warrior: Enchanted Tiki Warrior Glow Visual"] = {
52619,
},
["Drakkari Chieftain Kill Credit"] = {
52620,
},
["Rune moisie"] = {
52622,
},
["Puissance de la rune"] = {
52623,
},
["Postcombustion"] = {
52624,
59183,
148579,
279655,
},
["Epée dans Coffre"] = {
52625,
},
["Flèche au visage"] = {
52627,
},
["Runes de bataille"] = {
52630,
},
["Frappe du Vide"] = {
52633,
60590,
102598,
186292,
190224,
430157,
472271,
1226803,
1231882,
1235182,
1240853,
1240854,
1269926,
},
["Bouclier de vide"] = {
52634,
58813,
102599,
115236,
115240,
132711,
},
["Accélérer"] = {
52635,
58820,
209006,
220186,
332598,
},
["Changement temporel"] = {
52636,
61084,
102602,
294491,
},
["See Acherus Invisibility"] = {
52637,
},
["Cowardly Peasant Trigger"] = {
52638,
},
["Force de la forge"] = {
52640,
},
["Cape à ressort"] = {
52641,
},
["Emousser les armes"] = {
52642,
52643,
59143,
59144,
},
["Les caches ensorcelées : maître des maléfices"] = {
52644,
},
["Frigid Breach Area Aura"] = {
52646,
},
["Maléfice d'agonie"] = {
52647,
},
["Maléfice des langages"] = {
52652,
},
["Destructeur de maléfice tiki"] = {
52655,
},
["Cosmetic - Stun Permanent (Freeze Anim)"] = {
52656,
},
["Vortex temporel"] = {
52657,
58816,
102600,
245089,
374811,
374822,
374836,
374837,
424144,
},
["Surcharge statique"] = {
52658,
52659,
53337,
76650,
92067,
92068,
135596,
136036,
191602,
},
["Vague arcanique"] = {
52660,
58817,
102601,
245090,
1239716,
},
["Visuel de l'étincelle d'Ionar"] = {
52662,
},
["Random Lightning Visual"] = {
52663,
56327,
56914,
64785,
},
["Random Lightning Visual Effect"] = {
52664,
56328,
56915,
64784,
449847,
},
["Expulsion de la maladie"] = {
52666,
58824,
},
["Spark of Ionar Visual Trigger"] = {
52667,
59833,
},
["Epée de Yara"] = {
52668,
},
["Cérémonie du derviche tiki"] = {
52669,
},
["Enchanted Tiki Dervish: Enchanted Tiki Dervish Glow Visual"] = {
52670,
},
["Brûlure en arc de cercle"] = {
52671,
59834,
},
["Tiki de Drek'Maz"] = {
52673,
},
["Incantation magique de Tiri"] = {
52674,
},
["Drakuramas Teleport Script 03"] = {
52676,
},
["Drakuramas Teleport 03"] = {
52677,
},
["Aura de sceptre du téléporteur"] = {
52678,
},
["Radiation rouge"] = {
52679,
54189,
76013,
},
["Voltarus Blight Beam RH"] = {
52681,
},
["Honor Challenge: Summon Challenge Flag Object"] = {
52682,
},
["Goule écarlate"] = {
52683,
},
["Griffon du Fléau"] = {
52685,
},
["Voltarus Blight Beam LH"] = {
52686,
},
["Bombard the Ballistae: Knockback"] = {
52687,
},
["Voltarus Blight Beam 02"] = {
52688,
},
["Saut de goule"] = {
52689,
52690,
},
["Cavalier tué"] = {
52692,
},
["Poupée vaudou"] = {
52695,
122151,
285402,
289948,
},
["Chaînes étrangleuses"] = {
52696,
58823,
79589,
139647,
},
["Cuvée spéciale de Noth"] = {
52697,
},
["Rune de Tordon"] = {
52698,
},
["Fonte de la rune"] = {
52699,
},
["Chargé de foudre"] = {
52700,
52701,
52710,
64889,
64975,
140268,
198733,
198734,
202886,
202887,
},
["Totem sentinelle chargé"] = {
52703,
},
["Horion de la sentinelle"] = {
52705,
},
["Création d'un chaudron de peste"] = {
52706,
},
["See Noth Invisibility"] = {
52707,
},
["Vol de chair"] = {
52708,
52709,
52711,
52712,
},
["Tisse-rune"] = {
52713,
},
["Rune revitalisante"] = {
52714,
},
["Terrifié"] = {
52716,
133494,
134544,
134863,
135079,
187463,
240278,
274190,
290022,
},
["Cue Drostan Response Set 2"] = {
52725,
},
["Cue Drostan Response Set 3"] = {
52726,
},
["Cue Drostan Response Set 4"] = {
52727,
},
["Cue Drostan Response Set 5"] = {
52728,
},
["Cue Drostan Response Set 6"] = {
52729,
},
["Cue Drostan Response Set 7"] = {
52730,
},
["Cue Drostan Response Set 8"] = {
52731,
},
["Cowardly Citizen Trigger"] = {
52732,
},
["Brassards des âmes entravées"] = {
52733,
},
["Equilibre de Dajik"] = {
52734,
52735,
},
["Vélin d'enchantement"] = {
52739,
},
["Lancer une arme"] = {
52740,
59259,
158659,
158660,
158662,
},
["Teinture du sombre réparateur"] = {
52741,
},
["Coup sur la tête"] = {
52743,
},
["Invocation d'une étincelle"] = {
52746,
},
["Appétit vorace"] = {
52748,
52749,
326054,
},
["Balle percutante"] = {
52754,
59148,
},
["Flèches multiples percutantes"] = {
52755,
59147,
},
["Invocation du siège de pêche de Drostan"] = {
52757,
},
["Flèche dentelée"] = {
52758,
52764,
113479,
113559,
113564,
},
["Filet barbelé"] = {
52761,
146774,
259220,
294456,
303396,
414463,
414464,
414465,
415037,
1250189,
1250191,
},
["Soudure à l'arc"] = {
52762,
52763,
59085,
59086,
59097,
},
["Maire Quimby"] = {
52768,
},
["Se disperser"] = {
52770,
},
["Frappe de lésion"] = {
52771,
58830,
69651,
75571,
140049,
239811,
},
["Malédiction d'effort"] = {
52772,
},
["Rénovation de l'acier"] = {
52774,
59160,
},
["Invocation d'un escorteur"] = {
52775,
},
["Spark Despawn"] = {
52776,
},
["Coup persuasif"] = {
52781,
},
["Téléportation au fort d'Ebène"] = {
52782,
},
["Téléportation dans les Maleterres de l'Est"] = {
52784,
},
["Interrogation Quest Credit"] = {
52794,
},
["Invocation d'une cosse"] = {
52796,
},
["Interrogatoire"] = {
52805,
52806,
224026,
231637,
247396,
295773,
295775,
295776,
295816,
295826,
295827,
345598,
345989,
346028,
347949,
348350,
353414,
1244409,
1244418,
1282106,
},
["Fureur de lave"] = {
52812,
60430,
77777,
96917,
103905,
141532,
141534,
388721,
388724,
457803,
458910,
},
["Vents arctiques"] = {
52814,
162319,
162320,
},
["Clé du seigneur de guerre Zol'Maz"] = {
52815,
},
["Rampage: Akali Chain Anchor On Disturb"] = {
52816,
},
["Glyphe"] = {
52817,
},
["Nappe de chancre"] = {
52822,
},
["Croissance des fleurs de Dalaran"] = {
52828,
},
["Dalaran Flower Grow - Summon Flowers"] = {
52832,
},
["Rampage: Akali's Chains - Left Front Paw"] = {
52833,
},
["Rampage: Akali's Chains - Right Front Paw"] = {
52834,
},
["Rampage: Akali's Chains - Right Rear Paw"] = {
52837,
},
["Rampage: Akali's Chains - Left Rear Paw"] = {
52838,
},
["Aura de l'invocation d'un escorteur"] = {
52839,
},
["Rampage: Akali's Aura Counter"] = {
52841,
},
["Encre lueur-de-lune"] = {
52843,
},
["Rampage: Rear Paw Invisible Stun Channel"] = {
52844,
},
["Brewfest Mount Transformation (Faction Swap)"] = {
52845,
},
["Téléportation vers Coren"] = {
52850,
},
["Escort Dummy 00"] = {
52851,
},
["Victoire"] = {
52852,
96908,
97121,
106564,
109234,
109382,
144477,
148512,
170975,
178821,
216434,
246910,
247202,
298477,
298566,
298596,
298597,
298656,
298658,
298660,
298662,
298664,
298666,
300497,
300861,
300928,
302285,
304097,
311273,
333428,
333429,
333430,
333433,
350254,
404560,
406713,
419571,
419582,
419589,
420417,
420431,
420443,
420470,
420471,
420473,
422702,
422703,
422704,
423796,
429790,
429792,
429793,
429794,
429804,
429805,
429806,
429807,
429808,
429809,
429845,
429846,
429847,
429980,
430413,
430414,
431672,
431711,
1221275,
1238518,
1245928,
1266474,
1266475,
1283254,
},
["Fléchissement wolvar"] = {
52853,
52854,
},
["Cosmetic - Low Poly Fire (with Sound)"] = {
52855,
71597,
},
["Soumission"] = {
52859,
226450,
373493,
436142,
441439,
1289624,
},
["Rampage: Drain Power Effect"] = {
52860,
},
["Engloutir le vent"] = {
52862,
},
["Drakuru Betrayal Teleport"] = {
52863,
},
["Engloutir l'eau"] = {
52864,
},
["Pulsation de combat"] = {
52865,
},
["Cisailles"] = {
52870,
317258,
},
["Forceitem Xink's Shredder"] = {
52872,
},
["Plaie ouverte"] = {
52873,
1266488,
},
["Oracle Flip"] = {
52876,
52877,
},
["Contre-attaque"] = {
52881,
52883,
213386,
213389,
},
["Piège à clous"] = {
52886,
52887,
189222,
189223,
324305,
324343,
331321,
331341,
331349,
331353,
400340,
},
["Trait envenimé"] = {
52889,
},
["Coup pénétrant"] = {
52890,
91426,
},
["Chant du Vent et de l'Eau"] = {
52892,
},
["Amortissement des sorts"] = {
52896,
52898,
59176,
59177,
},
["Koltira Transform"] = {
52899,
},
["Trait de tonnerre"] = {
52905,
52906,
52907,
59167,
151153,
151154,
151160,
390449,
415901,
},
["Déterrer un insecte maussade"] = {
52917,
},
["Barrière anti-magie"] = {
52918,
205725,
205727,
},
["Nuage toxique"] = {
52919,
325811,
361343,
361368,
438825,
438826,
438827,
438832,
455885,
455891,
1295955,
1314563,
},
["Écraser les insectes venimeux"] = {
52920,
},
["Arc éclair"] = {
52921,
52924,
105404,
107220,
107222,
107264,
107265,
111205,
111259,
115025,
115026,
115032,
115033,
185973,
195109,
218532,
227269,
227270,
229430,
251524,
251525,
261792,
263607,
459358,
1297778,
1297790,
1305810,
},
["La pénitence de l'inquisiteur"] = {
52922,
52923,
},
["Châtiment de Valroth"] = {
52926,
},
["Dig Up Disgruntled Bug Cover"] = {
52928,
},
["Invocation des restes de Valroth"] = {
52929,
},
["Rampage: Quest Complete Force Cast"] = {
52932,
},
["Rampage: Summon Zul'Aman Gods Master"] = {
52933,
},
["Rampage: Summon Akil'zon"] = {
52934,
},
["Rampage: Summon Halazzi"] = {
52935,
},
["Rampage: Summon Jan'alai"] = {
52936,
},
["Rampage: Summon Nalorakk"] = {
52937,
},
["Gelée âcre"] = {
52938,
},
["Vomissement de gelée âcre"] = {
52939,
},
["L'heure de faire dodo !"] = {
52940,
},
["Chant de purification"] = {
52941,
},
["Onde de choc vibrante"] = {
52942,
52961,
59836,
59837,
},
["Éclair tourbillonnant"] = {
52943,
54429,
61915,
61916,
63482,
63483,
126522,
309666,
461081,
461085,
},
["See Chapel Invisibility"] = {
52950,
},
["Chapel Invisibility"] = {
52951,
},
["Cosmetic - Fire Force Shield Dark State"] = {
52952,
},
["Convocation du prophète d'Akali"] = {
52956,
},
["Nova de foudre"] = {
52960,
56495,
56502,
57322,
59835,
64216,
65279,
77601,
84544,
136489,
136490,
140574,
140628,
160860,
160863,
220106,
235766,
235874,
270957,
278458,
358131,
},
["Recueillir de l'eau de Solegrâce"] = {
52963,
},
["Frénésie d'étincelles"] = {
52964,
52965,
52966,
56322,
56323,
56324,
},
["Création du sang du cœur de Solegrâce"] = {
52967,
},
["Rage du sang du Cœur"] = {
52968,
},
["Dispersement"] = {
52972,
106824,
106837,
106838,
247073,
312799,
440874,
445951,
},
["Rugissement vicieux"] = {
52974,
259913,
},
["Absorption algide"] = {
52979,
52980,
},
["Tremper dans le sang l'épée de Rejek"] = {
52981,
52992,
},
["Immunité d'Akali"] = {
52982,
},
["Etourdir d'Akali"] = {
52989,
},
["Drapeau de duel"] = {
52991,
88371,
192125,
275889,
303758,
1269623,
1277757,
},
["Rituel d'annihilation d'Akali"] = {
52993,
},
["Victoire en duel"] = {
52994,
88372,
},
["Duel !"] = {
52996,
88369,
447171,
},
["Ordres de Har'koa"] = {
53004,
},
["Glyphe des épines"] = {
53008,
},
["Convocation at Zol'Heb: Removef Akali's Stun"] = {
53010,
},
["Glyphe d'endurance sauvage"] = {
53013,
},
["Invocation d'un champion anub'ar"] = {
53014,
53064,
53090,
53826,
},
["Invocation d'un nécromancien anub'ar"] = {
53015,
53066,
53092,
53827,
},
["Invocation d'un démon des cryptes anub'ar"] = {
53016,
53065,
53091,
53828,
},
["Indisposée"] = {
53017,
},
["Emprise de la terre"] = {
53019,
56425,
},
["Corne de fécondité"] = {
53020,
},
["Défi de Har'koa"] = {
53029,
},
["Parachute de croisé"] = {
53031,
},
["Déluge de griffes"] = {
53032,
53033,
76490,
76491,
80365,
80367,
},
["Set Health Random"] = {
53034,
147532,
},
["Summon Anub'ar Champion Periodic"] = {
53035,
},
["Summon Anub'ar Necromancer Periodic"] = {
53036,
},
["Summon Anub'ar Crypt Fiend Periodic"] = {
53037,
},
["Didjeridou de contemplation"] = {
53038,
},
["Déployer le parachute"] = {
53039,
75741,
},
["Mixologie"] = {
53042,
},
["Beuglement fulminant"] = {
53047,
},
["Déluge chargé"] = {
53049,
53051,
54025,
61581,
61583,
61584,
},
["Kungaloosh"] = {
53056,
53285,
},
["Essence cristalline"] = {
53058,
},
["Lance trempée de poison"] = {
53059,
54630,
59178,
413814,
1283001,
},
["Cachette"] = {
53061,
188058,
},
["Placer l'arbre"] = {
53063,
},
["Création du véritable pouvoir de la tempête"] = {
53067,
},
["Focalisation runique"] = {
53069,
59153,
61579,
61596,
139497,
},
["Ordres du worgen"] = {
53070,
},
["Sang de worgen"] = {
53073,
53087,
53088,
53089,
},
["Bombe à clous"] = {
53074,
53075,
132712,
132715,
285275,
285276,
285285,
},
["Piège volatil"] = {
53076,
53079,
334558,
334559,
334561,
334563,
},
["Piège d'enracinement"] = {
53077,
53078,
},
["Déguisement de la Croisade écarlate"] = {
53081,
53083,
},
["Mini Tyraël"] = {
53082,
},
["Repousser du Piège volatil"] = {
53084,
},
["Création de la garde de Tyraël"] = {
53085,
},
["Tir de vrai-argent"] = {
53093,
53193,
},
["Morsure de worgen infectée"] = {
53094,
53174,
},
["Appel du worgen"] = {
53095,
},
["Jugement de Quetz'lun"] = {
53096,
},
["Portal: Acherus"] = {
53097,
},
["Effet portail : Achérus"] = {
53098,
53099,
},
["Escort Dummy 01"] = {
53100,
},
["Charmer un Troll chancre-sang"] = {
53103,
},
["Tache lumineuse du Fléau"] = {
53104,
},
["Acherus Portal Dummy"] = {
53105,
},
["Champion Reaction Trigger"] = {
53106,
},
["Chapitre III"] = {
53107,
},
["Dusk Dummy"] = {
53108,
},
["Dusk Enter Dummy"] = {
53109,
},
["Vol de vainqueur couvegivre"] = {
53112,
},
["Trait de mort gelé"] = {
53114,
53115,
55414,
},
["Saisir au vol"] = {
53116,
},
["Baliste d'assaut"] = {
53117,
53118,
},
["Cosmetic Flame Dart"] = {
53119,
},
["Téléportation : Dalaran - Norfendre"] = {
53140,
},
["Portal Effect: Dalaran"] = {
53141,
},
["Portail : Dalaran - Norfendre"] = {
53142,
121847,
},
["Cosmetic - Arcane Force Shield Dark State (x2.00)"] = {
53143,
},
["Lancer les explosifs de la KapitalRisk"] = {
53145,
},
["Possession de la bave de goule"] = {
53146,
},
["Possession des tripes d'abomination"] = {
53147,
},
["Possession du cristal chancreux"] = {
53149,
},
["Récupérer des Tripes d'abomination"] = {
53150,
},
["Récupérer de la Bave de goule"] = {
53153,
},
["Récupérer un Cristal chancreux"] = {
53158,
},
["Dancing Rune Weapon Visual"] = {
53160,
},
["Invocation d'une tête de Guette-tempête"] = {
53162,
53171,
},
["Disparition de serviteur"] = {
53163,
},
["Casque de Guette-tempête"] = {
53166,
},
["Chevaucher Rejek"] = {
53170,
},
["Appel des Couvegivres"] = {
53173,
},
["Portes avant du filet"] = {
53177,
},
["Porte latérale du filet"] = {
53185,
},
["Aggro Sasha"] = {
53206,
},
["Tir de la chimère"] = {
53209,
53353,
80012,
171454,
171457,
204304,
342049,
344120,
344121,
},
["Apocalypse"] = {
53210,
53745,
99232,
183329,
183330,
202618,
202690,
214839,
220143,
256479,
275699,
316961,
343755,
343758,
374386,
374391,
374400,
375054,
1252004,
},
["Post-Apocalypse"] = {
53211,
53212,
},
["Vertex Color Pink"] = {
53213,
},
["Assassiner"] = {
53214,
60045,
60046,
60047,
64063,
179792,
179796,
325395,
333406,
341586,
341587,
341859,
341861,
411073,
411083,
415616,
415617,
415637,
1248339,
1249943,
},
["Poigne gelée"] = {
53218,
53219,
},
["Tempête violente"] = {
53229,
53250,
},
["Tirs perforants"] = {
53234,
},
["Énergie instable"] = {
53235,
62217,
62451,
62454,
62865,
62922,
116994,
116997,
227529,
227532,
242894,
247644,
247645,
247646,
295579,
295587,
295613,
350455,
365229,
365255,
420275,
423572,
435813,
438583,
438751,
464980,
1243905,
1262535,
1262536,
},
["Plague Sprayer: Huge Explosion"] = {
53236,
},
["Visée minutieuse"] = {
53238,
63468,
260228,
393952,
},
["Effacer Don de Tharon'ja"] = {
53242,
},
["Unstable Energy Spawner"] = {
53247,
},
["Revigoration"] = {
53253,
53397,
53398,
71881,
71882,
71883,
71884,
71885,
71886,
71887,
71888,
372945,
377163,
1249105,
1266740,
1266743,
1292191,
},
["Vérifier Réinitialisation"] = {
53255,
},
["Grenade en saronite"] = {
53261,
54466,
},
["Animaux exotiques"] = {
53270,
},
["Appel du maître"] = {
53271,
54216,
62305,
272682,
308060,
357148,
384633,
384638,
387788,
387802,
387803,
1224810,
1241871,
},
["Leurre explosif"] = {
53273,
54359,
56463,
},
["Cristal de la poigne gelée"] = {
53279,
},
["Déclencheur d'explosion volatile"] = {
53281,
},
["Cristal de la tempête violente"] = {
53286,
},
["Cristal de l'énergie instable"] = {
53287,
},
["Vol - Onequah à la Brèche de Lumière"] = {
53288,
53289,
},
["Piqûres nocives"] = {
53295,
53296,
},
["Vol - Marche de l'Ouest à la Brèche de Lumière"] = {
53310,
53311,
},
["Apparence de crâne de familier"] = {
53315,
},
["Crâne fantomatique"] = {
53316,
},
["Rets écrasants"] = {
53322,
59347,
},
["SelfSheep"] = {
53325,
},
["Lancer l'appât à loup"] = {
53326,
},
["Land Flying Machine Credit"] = {
53328,
56794,
},
["Châtier les morts-vivants"] = {
53329,
},
["Animer les os"] = {
53334,
53336,
78122,
78123,
90768,
90769,
466100,
},
["Stormwind Harbor Flight - Peaceful"] = {
53335,
},
["Amorce de tir"] = {
53340,
},
["Rune de Trancheglace"] = {
53343,
332944,
},
["Rune du Croisé déchu"] = {
53344,
},
["Flèche d'assaut"] = {
53345,
53348,
53349,
},
["Frenzyheart Kill Indicator"] = {
53346,
},
["Frenzyheart Kill Credit"] = {
53347,
},
["Brume extinctrice"] = {
53350,
},
["Tir mortel"] = {
53351,
79525,
79526,
173642,
317004,
319274,
320976,
348726,
435162,
435163,
1232550,
},
["Puissance des Frénécœurs"] = {
53355,
53357,
},
["Etymidian Exit Dummy"] = {
53364,
},
["Force impie"] = {
53365,
},
["Pouvoir des Tout-puissants"] = {
53371,
53372,
},
["Tonnebière raide"] = {
53373,
},
["Courroux sanctifié"] = {
53376,
171648,
317866,
326731,
},
["Tempête divine"] = {
53385,
58127,
66006,
79970,
107107,
111338,
135404,
150674,
162641,
163888,
165744,
167993,
173087,
174333,
183897,
184043,
184857,
186773,
186775,
210369,
213843,
221720,
224239,
228256,
242701,
267345,
283588,
315943,
357849,
423593,
444705,
1235205,
1246765,
1250819,
1270856,
1272310,
1272311,
1272317,
1272324,
1272332,
1272333,
1272334,
},
["GPS (Gestion de Position drako-Suivie)"] = {
53389,
},
["Préparation de la puissance secrète des Frénécœurs"] = {
53392,
},
["Forceitem Thunderbrew's Hard Ale"] = {
53396,
},
["Nuage d'acide"] = {
53400,
59419,
86071,
244742,
},
["Vol - Zim'Torga à la Brèche de Lumière"] = {
53402,
53404,
},
["Chapter IV (Epilogue)"] = {
53405,
},
["Saisie au filet"] = {
53406,
56640,
57731,
59106,
59420,
59421,
202462,
263996,
416746,
},
["Anchor Here New"] = {
53415,
},
["Energiser le cristal poli"] = {
53416,
},
["Téléportation aux salles de Pierre"] = {
53422,
53423,
288106,
},
["Lancer la peau d'ours"] = {
53425,
},
["Runeforge"] = {
53428,
53431,
53441,
},
["Piège à ours"] = {
53432,
61385,
191031,
191033,
199333,
199337,
199340,
199341,
199343,
203493,
203494,
216143,
220075,
282843,
282845,
},
["Téléportation aux GdT Stratholme Phase 4"] = {
53435,
53436,
},
["Brise-dos"] = {
53437,
199541,
},
["Provoquer l'horreur"] = {
53438,
},
["Eventreur en arcanite"] = {
53440,
57361,
},
["WotLK Prologue Frozen Shade Visual"] = {
53444,
},
["WotLK Prologue Frozen Shade, Summon"] = {
53447,
},
["WotLK Prologue Frozen Shade, Face Player"] = {
53449,
},
["WotLK Prologue Frozen Shade Summon Aura"] = {
53459,
},
["WotLK Prologue Frozen Shade Speech"] = {
53460,
},
["Encre de minuit"] = {
53462,
},
["Retour de la chair"] = {
53463,
},
["Split Teleport (Alliance) (Boat 1)"] = {
53464,
},
["Split Teleport (Alliance) (Boat 2)"] = {
53465,
},
["Touiller le chaudron"] = {
53466,
54510,
},
["Essaim sangsue"] = {
53467,
53468,
59430,
59431,
66118,
66125,
66240,
276669,
276671,
450632,
450634,
450636,
450637,
},
["Set Oracle Faction Friendly"] = {
53475,
},
["Rugissement de sacrifice"] = {
53480,
67481,
278454,
},
["Sang du rhinocéros"] = {
53482,
280069,
},
["Set Wolvar Faction Honored"] = {
53487,
},
["Tête de taureau"] = {
53490,
63896,
},
["Forcecast Set Wolvar Honored"] = {
53492,
},
["Jaillissement de flammes"] = {
53496,
},
["Acculé"] = {
53497,
161128,
},
["Emerger"] = {
53500,
54850,
56508,
65982,
66947,
66949,
75764,
76485,
81948,
82185,
93319,
120458,
120475,
134451,
157782,
157825,
157826,
158789,
183438,
196939,
197207,
214028,
227366,
249364,
253997,
255692,
255888,
257301,
264053,
265322,
},
["Flammes vacillantes"] = {
53504,
},
["Ashbringer VO"] = {
53510,
},
["Frozen Shade, Climax Spawn"] = {
53513,
},
["WotLK - Summon Frozen Shade, Climax"] = {
53518,
},
["Nécrophores"] = {
53520,
53521,
431734,
461134,
},
["Invocation d'ossements algides"] = {
53525,
},
["Ice Spike Spawn"] = {
53539,
},
["Guide de lumière"] = {
53563,
53652,
88852,
175509,
175511,
175516,
177168,
177174,
181197,
181198,
214926,
293726,
293727,
294216,
294219,
294371,
295724,
295725,
1248423,
1279302,
},
["Froid dévorant"] = {
53570,
61058,
79092,
},
["Imprégnation de lumière"] = {
53576,
54149,
242621,
250389,
253093,
253098,
253099,
356717,
458213,
},
["Marteau du vertueux"] = {
53595,
54423,
66867,
66903,
66904,
66905,
88263,
150627,
150628,
171922,
177896,
221647,
249690,
249691,
317854,
339091,
},
["Invocation d'un fléchetteur anub'ar"] = {
53599,
},
["Bouclier du vertueux"] = {
53600,
132403,
264112,
290491,
415091,
420094,
1230795,
1251859,
1270616,
1270617,
},
["Se précipiter"] = {
53602,
59349,
120142,
120143,
307335,
},
["Dégénérescence"] = {
53605,
107558,
364073,
364092,
369668,
},
["La Lumière de l'aube"] = {
53606,
53644,
53645,
53658,
},
["Invocation d'un assassin anub'ar"] = {
53609,
53610,
},
["Anub'ar Assasssin Visual Passive"] = {
53611,
},
["Summon Anub'ar Guardian Trigger"] = {
53613,
},
["Invocation d'un gardien anub'ar"] = {
53614,
},
["Invocation d'un venimancien anub'ar"] = {
53615,
},
["Scourge Aggro Aura"] = {
53623,
53624,
},
["Hero Aggro Aura"] = {
53627,
53628,
},
["Chancre impie"] = {
53640,
53641,
115989,
115994,
460448,
},
["La puissance de Mograine"] = {
53642,
58361,
},
["Graines de feu"] = {
53649,
99026,
357429,
357430,
357435,
},
["Guide de la lumière"] = {
53651,
177173,
465402,
},
["Alexandros Mograine Spawn"] = {
53667,
},
["Déclenchement de Crocs empoisonnés"] = {
53668,
53703,
},
["Crocs empoisonnés"] = {
53669,
53704,
275752,
275753,
},
["Festin d'âme"] = {
53677,
53685,
71203,
},
["Gardien de l'herboriste"] = {
53678,
},
["Charge de Mograine"] = {
53679,
53683,
},
["Réprimandes"] = {
53680,
96231,
134008,
173085,
250288,
277600,
283616,
420090,
451441,
},
["Bataille de Garok"] = {
53681,
},
["Ceinture de la toundra verdoyante"] = {
53686,
},
["Coiffe de la toundra verdoyante"] = {
53687,
},
["Bottes de la toundra verdoyante"] = {
53688,
},
["Brassards de la toundra verdoyante"] = {
53689,
},
["Protège-épaules de la toundra verdoyante"] = {
53690,
},
["Vic Dummy"] = {
53697,
},
["Vents féroces"] = {
53699,
53700,
210934,
210942,
210975,
210976,
210977,
210978,
251069,
268664,
},
["Renaissance de Porte-Cendres"] = {
53702,
},
["Charge de Tirion"] = {
53705,
53706,
},
["On Patrol Heartbeat Script"] = {
53707,
},
["Visuel d'invocation d'ombre"] = {
53708,
},
["Clear DAILY Patrol SUBQuests 00"] = {
53712,
},
["Clear DAILY Patrol SUBQuests 01"] = {
53713,
},
["Clear DAILY Patrol SUBQuests 02"] = {
53715,
},
["Clear DAILY Patrol SUBQuests 03"] = {
53716,
},
["Explosion morbide - repousser"] = {
53730,
},
["Élixir de courroux"] = {
53746,
53841,
},
["Élixir de polyvalence"] = {
53747,
},
["Force puissante"] = {
53748,
74254,
},
["Élixir de gourou"] = {
53749,
53848,
},
["Potion de l'alchimiste dément"] = {
53750,
53895,
},
["Élixir de robustesse puissante"] = {
53751,
53898,
},
["Flacon de résistance inférieur"] = {
53752,
53899,
},
["Léthargie cauchemardesque"] = {
53753,
},
["Flacon du wyrm de givre"] = {
53755,
53901,
},
["Immunité aux hébétements"] = {
53757,
},
["Flacon de sang de pierre"] = {
53758,
53902,
},
["Flacon de la rage infinie"] = {
53760,
53903,
},
["Indestructible"] = {
53762,
},
["Ouverture du portail de l'ombre"] = {
53765,
},
["Scourge Haunt Visual"] = {
53770,
},
["Transmutation éternelle : Vie en Ombre"] = {
53771,
},
["Scourge Haunt Visual, Face Player and give GUID"] = {
53772,
},
["Transmutation éternelle : Vie en Feu"] = {
53773,
},
["Transmutation éternelle : Feu en Eau"] = {
53774,
},
["Transmutation éternelle : Feu en Vie"] = {
53775,
},
["Transmutation éternelle : Air en Eau"] = {
53776,
},
["Transmutation éternelle : Air en Terre"] = {
53777,
},
["Transmutation éternelle : Ombre en Terre"] = {
53779,
},
["Transmutation éternelle : Ombre en Vie"] = {
53780,
},
["Transmutation éternelle : Terre en Air"] = {
53781,
},
["Transmutation éternelle : Terre en Ombre"] = {
53782,
},
["Transmutation éternelle : Eau en Air"] = {
53783,
},
["Transmutation éternelle : Eau en Feu"] = {
53784,
},
["Force player to Summon Scourge Haunt"] = {
53786,
},
["Mal des potions"] = {
53787,
96329,
},
["Drake Flag Visual"] = {
53797,
},
["Huile de pygmée"] = {
53805,
53806,
53808,
53812,
},
["Injured Oracle Quest Ready"] = {
53807,
},
["Push Ensorceled Choker"] = {
53810,
},
["Forcecast Summon Shaman"] = {
53815,
},
["Apprendre : Porte de la mort"] = {
53821,
58351,
317557,
},
["Passer à l'Espoir de Lumière"] = {
53823,
},
["Trigger Response"] = {
53829,
},
["Rubis écarlate soutenu"] = {
53830,
},
["Pierre de sang soutenue"] = {
53831,
},
["Pierre de sang délicate"] = {
53832,
},
["Potion de soins runique"] = {
53836,
},
["Potion de mana runique"] = {
53837,
},
["Potion de soins résurgente"] = {
53838,
},
["Potion de mana glaciale"] = {
53839,
},
["Élixir d'agilité puissante"] = {
53840,
},
["Cristal soleil subtil"] = {
53843,
},
["Pierre de sang miroitante"] = {
53844,
},
["Cristal soleil lisse"] = {
53845,
},
["Élixir de Polyvalence"] = {
53847,
},
["Pierre de sang brillante"] = {
53852,
},
["Calcédoine rigide"] = {
53854,
},
["Cristal soleil rapide"] = {
53856,
},
["Cristal soleil mystique"] = {
53857,
},
["Cristal ombreux souverain"] = {
53859,
},
["Cristal ombreux changeant"] = {
53860,
},
["Cristal ombreux luisant"] = {
53861,
},
["Cristal ombreux mystérieux"] = {
53865,
},
["Cristal ombreux du défenseur"] = {
53869,
},
["Jade sombre dentelé"] = {
53870,
},
["Cristal ombreux de gardien"] = {
53871,
},
["Enorme citrine intaillée"] = {
53872,
},
["Cristal ombreux gravé"] = {
53873,
},
["Enorme citrine de champion"] = {
53874,
},
["Enorme citrine resplendissante"] = {
53875,
},
["Enorme citrine féroce"] = {
53876,
},
["Enorme citrine mortelle"] = {
53877,
},
["Enorme citrine transparente"] = {
53879,
},
["Enorme citrine adroite"] = {
53880,
},
["Enorme citrine toute-puissante"] = {
53882,
},
["Cristal ombreux voilé"] = {
53883,
},
["Enorme citrine obstinée"] = {
53884,
},
["Enorme citrine téméraire"] = {
53885,
},
["Enorme citrine infrangible"] = {
53891,
},
["Cristal ombreux fiable"] = {
53892,
},
["Enorme citrine résolue"] = {
53893,
},
["Cristal ombreux intemporel"] = {
53894,
},
["Potion des cauchemars"] = {
53900,
},
["Potion de régénération puissante"] = {
53904,
80490,
},
["Potion indestructible"] = {
53905,
},
["Jade sombre leste"] = {
53917,
},
["Jade sombre régalien"] = {
53918,
},
["Jade sombre stable"] = {
53919,
},
["Jade sombre énergique"] = {
53920,
},
["Cristal ombreux purifié"] = {
53921,
},
["Jade sombre brumeux"] = {
53922,
},
["Jade sombre foudroyant"] = {
53923,
},
["Jade sombre trouble"] = {
53924,
},
["Jade sombre énergisé"] = {
53925,
},
["Jade sombre radieux"] = {
53932,
},
["Jade sombre brisé"] = {
53933,
},
["Calcédoine solide"] = {
53934,
},
["Potion de protection contre les Arcanes puissante"] = {
53936,
},
["Potion de protection contre le Givre puissante"] = {
53937,
},
["Potion de protection contre l'Ombre puissante"] = {
53938,
},
["Potion de protection contre le Feu puissante"] = {
53939,
},
["Calcédoine étincelante"] = {
53941,
},
["Potion de protection contre la Nature puissante"] = {
53942,
},
["Calcédoine orageuse"] = {
53943,
},
["Rubis écarlate délicat"] = {
53945,
},
["Rubis écarlate brillant"] = {
53946,
},
["Halo de l'automne subtil"] = {
53948,
},
["Rubis écarlate miroitant"] = {
53949,
},
["Rubis écarlate précis"] = {
53951,
},
["Saphir céleste solide"] = {
53952,
},
["Saphir céleste étincelant"] = {
53954,
},
["Saphir céleste orageux"] = {
53955,
},
["Halo de l'automne lisse"] = {
53957,
},
["Saphir céleste rigide"] = {
53958,
},
["Halo de l'automne mystique"] = {
53960,
},
["Halo de l'automne rapide"] = {
53961,
},
["Opale crépusculaire souveraine"] = {
53962,
},
["Opale crépusculaire changeante"] = {
53963,
},
["Opale crépusculaire intemporelle"] = {
53965,
},
["Opale crépusculaire purifiée"] = {
53966,
},
["Opale crépusculaire mystérieuse"] = {
53968,
},
["Opale crépusculaire de défenseur"] = {
53972,
},
["Opale crépusculaire de gardien"] = {
53974,
},
["Topaze monarchique intaillée"] = {
53975,
},
["Opale crépusculaire gravée"] = {
53976,
},
["Topaze monarchique de champion"] = {
53977,
},
["Topaze monarchique resplendissante"] = {
53978,
},
["Topaze monarchique mortelle"] = {
53979,
53988,
},
["Opale crépusculaire luisante"] = {
53980,
},
["Topaze monarchique transparente"] = {
53981,
},
["Topaze monarchique toute-puissante"] = {
53984,
},
["Opale crépusculaire voilée"] = {
53985,
},
["Topaze monarchique obstinée"] = {
53986,
},
["Topaze monarchique téméraire"] = {
53987,
},
["Topaze monarchique adroite"] = {
53991,
},
["Topaze monarchique infrangible"] = {
53993,
},
["Opale crépusculaire fiable"] = {
53994,
},
["Emeraude forestière dentelée"] = {
53996,
},
["Emeraude forestière leste"] = {
53997,
},
["Emeraude forestière régalienne"] = {
53998,
},
["Emeraude forestière stable"] = {
54000,
},
["Emeraude forestière énergique"] = {
54001,
},
["Emeraude forestière brumeuse"] = {
54003,
},
["Emeraude forestière trouble"] = {
54005,
},
["Emeraude forestière foudroyante"] = {
54009,
},
["Emeraude forestière énergisée"] = {
54011,
},
["Emeraude forestière radieuse"] = {
54012,
},
["Emeraude forestière brisée"] = {
54014,
},
["Set Oracle Faction Honored"] = {
54015,
},
["Forcecast Set Oracle Honored"] = {
54016,
},
["Pierre de sang précise"] = {
54017,
},
["Topaze monarchique féroce"] = {
54019,
},
["Transmutation éternelle : Pouvoir"] = {
54020,
},
["Topaze monarchique résolue"] = {
54023,
},
["Ebon Hold Spirit Healer Res"] = {
54027,
},
["Un intrus !"] = {
54028,
54029,
63986,
63987,
63990,
63991,
225512,
225574,
302835,
},
["Unsummon Scourge Haunt"] = {
54035,
},
["Lancer de souvenir hanté"] = {
54039,
},
["[PH] Dalaran Lamp Lighter"] = {
54040,
},
["Remove Haunted Memento"] = {
54041,
},
["Allumage des lampes"] = {
54047,
60535,
223388,
},
["Morsure de l'ombre"] = {
54049,
138750,
230237,
230238,
},
["Locate Mistwhisper Quest Complete"] = {
54056,
},
["Locate Mosswalker Quest Complete"] = {
54057,
},
["You're a ...! (Effects4)"] = {
54059,
},
["Test - Get Attack Power"] = {
54060,
},
["Symbole de tueur de monstre"] = {
54063,
},
["Forcecast Remove Retainer Items"] = {
54068,
},
["Retour du symbole de tueur de monstre"] = {
54070,
},
["Dague de tueur de monstre"] = {
54071,
},
["Repousser balle (passif)"] = {
54072,
54075,
54077,
54078,
54079,
54080,
},
["Taxi to Stars' Rest Validate"] = {
54076,
},
["Eau bénite de tueur de monstre"] = {
54086,
},
["Lancer de cristal chancreux"] = {
54087,
},
["Faire tomber le déguisement"] = {
54089,
},
["Trousse de tueur de monstre"] = {
54092,
},
["Devenir ami avec un dragonnet azur"] = {
54101,
},
["Invocation d'une sphère éthérée"] = {
54102,
54137,
54138,
61337,
61338,
61339,
},
["Brouillard chancreux"] = {
54104,
54105,
},
["Appel d'un jeune dragonnet azur"] = {
54106,
},
["Dalaran Alliance Guard Teleport Call"] = {
54108,
},
["Summon Target Visual"] = {
54111,
},
["Obtenir la clé : chaînes de Vaelen - Main gauche"] = {
54112,
},
["Cœur du phénix"] = {
54114,
55709,
},
["Explosion de cristal chancreux"] = {
54115,
},
["Mana faible"] = {
54116,
227089,
227091,
},
["Dalaran Alliance Guard Teleport Trap"] = {
54126,
},
["Dalaran Horde Guard Teleport Call"] = {
54128,
},
["Dalaran Horde Guard Teleport Trap"] = {
54129,
},
["Image of Arthas Visual Effect"] = {
54134,
},
["Frappe puissante"] = {
54135,
278213,
465555,
},
["Infusion de chancre-sang"] = {
54136,
},
["Power Ball Visual"] = {
54139,
54141,
},
["Svala Transforming"] = {
54140,
54205,
},
["Arthas Transforming Svala"] = {
54142,
},
["Westfall Brigade Scout Size"] = {
54144,
},
["You're a ...! (Effects5)"] = {
54145,
},
["You're a ...! (Effects6)"] = {
54147,
},
["Punch Guy"] = {
54156,
54157,
},
["You're a ...! (Effects7)"] = {
54162,
},
["Invocation de joueurs"] = {
54164,
},
["Sanctuaire du Faiseur"] = {
54166,
},
["Drag Mine Cart Check"] = {
54173,
},
["Emulation"] = {
54174,
54175,
186885,
250829,
},
["Ferveur de Zepik"] = {
54176,
54177,
},
["Endurance de Goregek"] = {
54178,
54179,
},
["An End to the Suffering: Quest Completion Script"] = {
54182,
},
["An End to the Suffering: Quest Complete"] = {
54183,
},
["Entaille de la griffe"] = {
54185,
131133,
431640,
},
["Rob-fusée mécanique"] = {
54187,
},
["Lifeblood Dummy"] = {
54190,
},
["Siphon à sang-de-vie"] = {
54191,
},
["Fureur de la terre"] = {
54193,
},
["Courroux de la terre"] = {
54195,
},
["Vol par temps froid"] = {
54197,
54198,
227026,
},
["Vulnérabilité cauchemardesque"] = {
54199,
},
["Volée de barrage des Arcanes"] = {
54202,
59483,
},
["Power Ball Damage Trigger"] = {
54207,
59476,
},
["Lancer cristal de la porte"] = {
54209,
},
["Flacon de pur mojo"] = {
54212,
54213,
},
["Face au roi-liche"] = {
54215,
},
["Élixir de force puissante"] = {
54218,
},
["Élixir de protection"] = {
54220,
},
["Potion de vitesse"] = {
54221,
},
["Potion de magie sauvage"] = {
54222,
},
["Découverte d'alchimie"] = {
54225,
},
["Rafale d'eau"] = {
54237,
59520,
77571,
148111,
172186,
241509,
},
["Duel Aura Check 01"] = {
54238,
},
["Pattes de glace"] = {
54240,
60915,
},
["Assez"] = {
54245,
},
["Mort de Drakuru"] = {
54248,
},
["Brûlure de lave"] = {
54249,
54251,
59470,
59594,
175294,
},
["Projectile du crâne de Drakuru"] = {
54250,
},
["Spawn Drakuru's Skull"] = {
54253,
},
["Globule d'eau"] = {
54258,
54260,
54264,
54265,
54266,
54267,
54268,
},
["Éclaboussement"] = {
54259,
297975,
297976,
297985,
297986,
298238,
298240,
298958,
335674,
},
["Argent Tome Book Spawn"] = {
54270,
},
["Réduction du temps de recharge de Poigne de la mort"] = {
54271,
},
["Increase Spell Dam Undead 100"] = {
54288,
},
["Undead Slayer 170"] = {
54289,
},
["Tir de rets"] = {
54290,
59362,
86834,
99847,
248552,
},
["WotLK Prologue Dual-plagued Brain Summon Aura"] = {
54295,
},
["Invocation d'un chevalier de l'aube d'argent (Alliance)"] = {
54296,
},
["WotLK Prologue Dual-plagued Brain, Summon"] = {
54298,
},
["WotLK Prologue Dual-plagued Brain Speech"] = {
54299,
},
["Invocation d'une matriarche ours de guerre"] = {
54301,
56345,
},
["Argent Knight Despawn Control Aura"] = {
54302,
},
["Force Player Stance"] = {
54304,
},
["Feuilles fumantes"] = {
54305,
},
["Bulle protectrice"] = {
54306,
},
["Invocation d'un chevalier de l'aube d'argent (Horde)"] = {
54307,
},
["Invocation d'un chevalier d'argent"] = {
54308,
},
["Marque des ténèbres"] = {
54309,
54310,
59352,
59353,
},
["Essaim de scarabées des cryptes"] = {
54313,
54317,
},
["Cosmetic Chains"] = {
54319,
54321,
54324,
54327,
54328,
54549,
65612,
68341,
71211,
73964,
75843,
75844,
76489,
77531,
88964,
103875,
103876,
103877,
111350,
141553,
141693,
141694,
141712,
147363,
214055,
214056,
230352,
303684,
372544,
372546,
},
["Unarmed Attack Visual"] = {
54325,
},
["Bannière de l'Aube d'argent"] = {
54329,
54471,
},
["Ride TEST Skater"] = {
54335,
},
["Zuramat Add"] = {
54341,
54351,
},
["Zuramat Add 2"] = {
54342,
54358,
59747,
},
["Passé dans le Vide"] = {
54343,
},
["Frappe d'affliction"] = {
54345,
},
["Cosmetic 1h Attack"] = {
54350,
},
["Espingole « série S »"] = {
54353,
},
["Détonateur à distance"] = {
54360,
157267,
1296191,
},
["Passage dans le Vide"] = {
54361,
59743,
108968,
118594,
134977,
155524,
157036,
157037,
201382,
207714,
207716,
208438,
278998,
302884,
309492,
309493,
316662,
},
["Invocation d'un factionnaire du Vide"] = {
54369,
},
["Sybil Force Reaction"] = {
54376,
},
["Grizzly Hills - Pit Fighting Spectator - Say"] = {
54377,
},
["Copie de Tir"] = {
54380,
},
["Projectile d'archer"] = {
54383,
},
["Tir moyen"] = {
54384,
},
["Vigilance de Darmuk"] = {
54386,
},
["Lien optique niveau 1"] = {
54393,
},
["Lien optique niveau 2"] = {
54394,
},
["Lien optique niveau 3"] = {
54395,
},
["Lien optique"] = {
54396,
84298,
},
["Danse de Tyraël"] = {
54398,
},
["Mur d'eau"] = {
54400,
},
["Renversement de la mine"] = {
54402,
69725,
},
["Pierre du Fléau"] = {
54403,
},
["Flèche d'entraînement"] = {
54405,
},
["Archery Dummy"] = {
54407,
},
["From Their Corpses, Rise!: Summon Corrupted Scarlet Onslaught"] = {
54415,
},
["Rayon de douleur"] = {
54416,
54438,
59523,
59525,
},
["Rayon de souffrance"] = {
54417,
54442,
59524,
},
["Argent Tome Bunny Spawn"] = {
54418,
},
["Sagesse d'argent"] = {
54419,
},
["Livrer le griffon"] = {
54420,
},
["Rayon de Forge-foudre"] = {
54430,
},
["Sparksocket AA: Aggro Check"] = {
54432,
},
["Espace aérien hostile"] = {
54433,
406608,
},
["Sparksocket AA: Periodic Aura"] = {
54434,
},
["Random Circumference Point Feather Brown"] = {
54455,
},
["Random Circumference Point Feather Red"] = {
54456,
},
["Random Circumference Point Feather Blue"] = {
54457,
},
["Déguisement de Brunnhildar"] = {
54461,
},
["Rayon d'artificier"] = {
54464,
},
["Frappe bondissante au visage"] = {
54468,
},
["Sang de Sseratus"] = {
54482,
},
["Vigueur de Sseratus"] = {
54483,
},
["Invocation d'un serpent drakkari"] = {
54484,
},
["Attaque bondissante"] = {
54487,
56113,
61227,
64953,
84815,
160334,
160335,
164889,
172603,
172604,
172616,
312407,
312410,
373638,
},
["Gloire d'argent"] = {
54492,
},
["Invocation d'un pestorisateur"] = {
54496,
},
["Armure inférieure"] = {
54497,
},
["Quest Invisibility 1"] = {
54500,
57744,
65050,
84346,
84762,
171514,
},
["See Quest Invisibility 1"] = {
54502,
57745,
65051,
},
["Quest Invisibility 2"] = {
54503,
65052,
},
["See Quest Invisibility 2"] = {
54504,
65053,
},
["Bouclier de peste"] = {
54512,
},
["Invocation d'une monture proto-drake"] = {
54513,
},
["Pointe de givre"] = {
54514,
54515,
},
["Loken s'assied"] = {
54519,
},
["Voile de ténèbres"] = {
54524,
54525,
59745,
59746,
220110,
220111,
220112,
220113,
275007,
330466,
330467,
339128,
},
["Tourment"] = {
54526,
99253,
99254,
99255,
99256,
99258,
136885,
139550,
142934,
142942,
142983,
169900,
183349,
185245,
186454,
187553,
189963,
196778,
202615,
202634,
202635,
206470,
206472,
206483,
206485,
208109,
213527,
213528,
226269,
233103,
233104,
234406,
235020,
236548,
241858,
249155,
249156,
263037,
267427,
267430,
272890,
280943,
297912,
305907,
305912,
305916,
306197,
306208,
311332,
311368,
311369,
311383,
314026,
314075,
321048,
324995,
324996,
324999,
325007,
325044,
325045,
325047,
325049,
325050,
325051,
325053,
325054,
325055,
325121,
325623,
325625,
344908,
344911,
349873,
349893,
349974,
349976,
349977,
350071,
350072,
350073,
350217,
351194,
351580,
351581,
351582,
351583,
352158,
352209,
352631,
352655,
353023,
353087,
353800,
354488,
355909,
356571,
356573,
356576,
356599,
356605,
356695,
362401,
362415,
363710,
363724,
365436,
370071,
450094,
1245521,
1245522,
1245570,
1245574,
1245576,
},
["Salive corrosive"] = {
54527,
84297,
174628,
1295097,
},
["Mine améliorée"] = {
54536,
},
["Avertissement de proximité d'une mine"] = {
54538,
},
["Lancer de rocher de glace"] = {
54539,
},
["Ouverture d'une malle de l'Assaut écarlate"] = {
54544,
},
["Invocation d'un pilleur forge-foudre"] = {
54547,
},
["Tir d'arc vrykul"] = {
54548,
},
["Bouclier triangulaire en cobalt"] = {
54550,
},
["Ceinture en saronite trempée"] = {
54551,
},
["Bottes en saronite trempée"] = {
54552,
},
["Cuirasse en saronite trempée"] = {
54553,
},
["Cuissards en saronite trempée"] = {
54554,
},
["Heaume en saronite trempée"] = {
54555,
},
["Epaulières en saronite trempée"] = {
54556,
},
["Défenseur en saronite"] = {
54557,
},
["Vrykul Bowshot Periodic Trigger"] = {
54558,
},
["Self-Immolation and Knockdown (Short)"] = {
54561,
},
["Mauvais sort"] = {
54565,
},
["Taxi pour Brèche-de-mort"] = {
54567,
54568,
},
["Vérification de la posture"] = {
54569,
54570,
54571,
},
["Apprendre Invocation de Pititaile"] = {
54573,
},
["Taxi pour le fort d'Ébène"] = {
54574,
54575,
},
["Forceitem U.D.E.D."] = {
54576,
},
["Lancer le T.E.M.O.R."] = {
54577,
},
["Death Coil Cosmetic"] = {
54578,
},
["Coaguler"] = {
54580,
},
["Mammoth Explosion Spell Spawner"] = {
54581,
},
["Plasma"] = {
54582,
54583,
},
["Explosifs instables"] = {
54584,
425997,
425998,
425999,
},
["Runeforging Credit"] = {
54586,
},
["Lurker Spawn Trigger"] = {
54587,
},
["Vents tourbillonnants"] = {
54589,
77316,
77321,
77333,
139166,
139167,
139172,
158087,
165513,
201117,
201118,
386319,
391380,
},
["Frappe de serpent"] = {
54593,
54594,
106823,
128409,
270872,
398253,
1306761,
1306763,
},
["Vérification de la forme"] = {
54595,
54596,
54597,
54598,
54599,
54600,
},
["Chained Peasant (LH)"] = {
54602,
},
["Agilité du serpent"] = {
54603,
},
["Éclair cérébral : téléportation à Gadgetzan"] = {
54605,
},
["Présence rémanente de Quetz'lun"] = {
54606,
},
["Chained Peasant (RH)"] = {
54610,
},
["Apprendre Invocation d'un jubelin"] = {
54611,
},
["Chained Peasant (Chest)"] = {
54612,
},
["Chained Peasant (Breath)"] = {
54613,
},
["Commissaire-priseur à vapeur"] = {
54614,
},
["WotLK - Pick up Victim"] = {
54618,
},
["Apprendre Invocation d'une fée fléchetteuse"] = {
54619,
},
["Teleport Crystal: Teleport to Dalaran AICast Script"] = {
54620,
},
["Siège éjectable"] = {
54621,
133037,
169031,
},
["WotLK - Get Picked Up"] = {
54622,
},
["Quest - Mammoth Explosion Summon Object"] = {
54623,
54627,
54628,
},
["WotLK - Pick Me Up!"] = {
54624,
},
["Invocation de viande de mammouth"] = {
54625,
},
["Apprendre Invocation d'un jeune worg"] = {
54631,
},
["Griffes de glace"] = {
54632,
198364,
198365,
390469,
390470,
394479,
},
["Apprendre Invocation d'une jeune couveuse"] = {
54634,
},
["Changement de phase 2 : assaut de Garm"] = {
54635,
},
["Vrykul Random Shot"] = {
54645,
},
["Brûlure de l'esprit"] = {
54647,
54651,
},
["WotLK - Frost Wyrm - Find Victim"] = {
54656,
},
["Incorporel"] = {
54657,
158943,
167012,
206566,
398205,
408801,
410500,
410501,
410503,
410705,
410708,
410709,
412127,
464370,
464749,
1219457,
1259073,
},
["WotLK - Frost Wyrm - Drop Victim"] = {
54660,
},
["Crushing Victim"] = {
54662,
},
["Vrykul Bowshot Missed"] = {
54664,
},
["Charge de sapeur"] = {
54666,
73457,
82867,
271437,
},
["Sapper... CHARGE"] = {
54667,
},
["Déverrouillage de la prison d'âme"] = {
54669,
},
["Transporter Spawn"] = {
54674,
},
["Apprendre Invocation d'un poulet des prairies"] = {
54677,
},
["Force de brute"] = {
54678,
1261046,
1261148,
},
["WotLK - Frost Wyrm - Get Dropped"] = {
54679,
},
["Morsure monstrueuse"] = {
54680,
125096,
269349,
},
["Embraser"] = {
54683,
188208,
},
["Impact de fusée"] = {
54685,
263519,
263520,
263521,
},
["WotLK - Frost Wyrm - Frost Blast"] = {
54686,
},
["Pieds froids"] = {
54687,
91978,
385701,
385706,
1268671,
1268673,
},
["Apprendre Invocation d'un Wolpertinger"] = {
54688,
},
["Souffle de tempête-de-givre"] = {
54689,
92380,
95725,
},
["Cosmetic - Immolation (Whole Body) 6 Sec"] = {
54690,
},
["WotLK - Frost Wyrm - Frost Blast Timer"] = {
54691,
},
["Vrykul Bowshot Missed Visual"] = {
54692,
},
["Garm Attacker Kill Credit"] = {
54693,
},
["Dummy Effect"] = {
54694,
139965,
},
["Item - Death Knight's Anguish Base"] = {
54695,
},
["Blessure suintante"] = {
54697,
388963,
},
["WotLK - Frost Wyrm - Shoot Wurm"] = {
54698,
},
["Téléportation au Cœur d'Achérus"] = {
54699,
54700,
54742,
54744,
},
["WotLK - Frost Wyrm - Shoot Wurm Timer"] = {
54702,
},
["Pistage des machines"] = {
54705,
229533,
},
["Vigilance sonore"] = {
54707,
},
["FAC-TEUR"] = {
54710,
56472,
},
["Robot-ferrailleur"] = {
54711,
},
["Bombe de cobalt"] = {
54712,
},
["WotLK - Frost Wyrm - Shoot Wurm, Find Loc"] = {
54713,
},
["Frappes mortelles"] = {
54715,
54716,
59454,
59455,
418058,
418059,
418060,
418061,
1265932,
},
["Snow Storm State"] = {
54717,
},
["WotLK - Frost Wyrm - Shoot Wurm Anim"] = {
54720,
},
["Téléportation vers la Salle de commande"] = {
54724,
54725,
54745,
54746,
},
["Palefroi ailé de la Lame d'ébène"] = {
54726,
54727,
54729,
},
["WotLK - Frost Wyrm - Shoot Wurm, find Shooters"] = {
54728,
},
["Générateur de P.E.M."] = {
54736,
},
["Trigger Dust Cloud Impact"] = {
54737,
},
["Etoile de lumière"] = {
54738,
54739,
},
["Dust Cloud Impact (Bigger)"] = {
54740,
},
["Glyphe de rétablissement"] = {
54743,
},
["Décharge électromagnétique"] = {
54751,
},
["WotLK - Frost Wyrm - Shoot Wurm, find Shooters Timer"] = {
54752,
},
["Ours polaire blanc"] = {
54753,
},
["Glyphe de colère"] = {
54756,
},
["Pyrofusée"] = {
54757,
},
["Invocation de Croc-de-Glace"] = {
54768,
150161,
},
["Scie d'os"] = {
54770,
54771,
},
["Electromagnetic Pulse (DND)"] = {
54773,
},
["Abandon du véhicule"] = {
54775,
92678,
169643,
218832,
250663,
252301,
253317,
254375,
264313,
266208,
267445,
270238,
270369,
305390,
319374,
1213659,
},
["Projection de peste"] = {
54780,
56538,
248956,
255226,
261748,
268652,
282163,
282167,
282781,
283878,
284989,
286400,
313176,
},
["Force Reaction Frost Vrykul"] = {
54784,
},
["Icefang Begin Pathing"] = {
54788,
},
["Ceinture à fragmentation"] = {
54793,
},
["Flammes vaudou"] = {
54795,
},
["FLAMING Arrow Triggered Effect"] = {
54798,
},
["Frost Giant Kill Credit (Thru Vehicle)"] = {
54799,
},
["Frostworg Kill Credit (Thru Vehicle)"] = {
54804,
},
["Arcane Power Trigger"] = {
54806,
},
["Bouclier sonore"] = {
54808,
55019,
125001,
},
["Glyphe de déchirure"] = {
54818,
},
["Bain de mojo"] = {
54819,
59461,
},
["Frost Giant Kill Credit 01"] = {
54822,
},
["Frostworg Kill Credit 01"] = {
54823,
},
["Glyphe d'éclat lunaire"] = {
54829,
},
["Shartuul Kill Credit"] = {
54837,
},
["Esprit purifié"] = {
54838,
54839,
450805,
450820,
450867,
},
["Condensateur de tonnerre"] = {
54841,
1262635,
},
["Charge de tonnerre"] = {
54842,
},
["Bésicles à rayons-X"] = {
54844,
},
["Glyphe de feu stellaire"] = {
54845,
},
["Salve de mojo"] = {
54847,
54849,
59452,
59453,
},
["Invocation émerger"] = {
54851,
},
["Nitro-survolteurs"] = {
54861,
55004,
55016,
133022,
142568,
},
["Invocation d'un assemblage pestiféré"] = {
54862,
},
["Marque de l’épaulard"] = {
54872,
},
["Création de la clé de la gorge des Vents brûlants"] = {
54880,
},
["Création de la clé de l'Arcatraz"] = {
54881,
},
["Création de la clé ombreforge"] = {
54882,
},
["Création de la clé squelette"] = {
54883,
},
["Création de la clé des Salles brisées"] = {
54884,
},
["Création de la clé du maître"] = {
54885,
},
["Création de la clé du Bond-o-tron 4000"] = {
54886,
},
["Création de l'Œil d'Hamarad"] = {
54887,
},
["Elemental Spawn Effect"] = {
54888,
},
["Détonation des explosifs instables"] = {
54892,
},
["Frost Giant Kill Credit (on Self)"] = {
54893,
},
["Emprisonnement glacial"] = {
54894,
55045,
},
["Frostworg Kill Credit (on Self)"] = {
54896,
},
["En vol"] = {
54898,
112884,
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
1257584,
},
["Repousser 15"] = {
54899,
91593,
},
["Missiles"] = {
54900,
54901,
183426,
324718,
328721,
328722,
328732,
328733,
},
["Combinaison mécanique ZX-5103"] = {
54903,
},
["Ejection de proto-drake"] = {
54906,
},
["Chevaucher Croc-de-Glace"] = {
54908,
150177,
},
["WotLK - Frost Wyrm - Slow following Wyrm"] = {
54914,
},
["WotLK - Frost Wyrm - Slow following Wyrm Timer"] = {
54915,
},
["Heaume à pointes en cobalt"] = {
54917,
},
["Bottes à pointes en cobalt"] = {
54918,
},
["Bond aérien"] = {
54932,
},
["Harpon hyldnir"] = {
54933,
},
["Epaulières à pointes en cobalt"] = {
54941,
},
["Cosmetic Orange Cloud"] = {
54942,
},
["Plastron à pointes en cobalt"] = {
54944,
},
["Gantelets à pointes en cobalt"] = {
54945,
},
["Ceinture à pointes en cobalt"] = {
54946,
},
["Cuissards à pointes en cobalt"] = {
54947,
},
["Brassards à pointes en cobalt"] = {
54948,
},
["Casque à cornes en cobalt"] = {
54949,
},
["Ailes rapides"] = {
54950,
296128,
},
["Embrocher"] = {
54951,
104936,
115330,
115376,
195512,
195513,
242092,
242093,
249919,
272420,
295766,
299889,
314130,
378757,
384473,
417751,
},
["Proto-drake initial"] = {
54952,
},
["Charge d'empalement"] = {
54956,
54958,
59827,
},
["Piétinement redoutable"] = {
54959,
},
["WotLK - Frost Wyrm - Drop Victim, Damage"] = {
54960,
},
["Roquette"] = {
54961,
166493,
171948,
286297,
},
["Bombe toquante"] = {
54962,
61393,
64068,
104781,
175631,
},
["Batterie de téléporteur"] = {
54963,
},
["Invoquer et chevaucher un molosse de givre"] = {
54964,
},
["Rune de flamme de Bolthorn"] = {
54965,
54966,
59617,
59618,
},
["WotLK City Attacks Ice Block"] = {
54967,
},
["Flamme divine"] = {
54968,
},
["Invocation d'un constricteur"] = {
54969,
},
["Éclair de venin"] = {
54970,
59839,
124955,
305236,
305238,
1315829,
},
["Création d'un tabard de bataille d'Arathor"] = {
54971,
},
["Création de tabard de bataille des Profanateurs"] = {
54973,
},
["Création d'un tabard de chevalier de sang"] = {
54974,
},
["Création du tabard de l'Aube d'argent"] = {
54975,
},
["Création du tabard de la Main"] = {
54976,
},
["Création de tabard trophée des Illidari vert"] = {
54977,
},
["Epaulières en cobalt renforcé"] = {
54978,
},
["Heaume en cobalt renforcé"] = {
54979,
},
["Cuissards en cobalt renforcé"] = {
54980,
},
["Plastron en cobalt renforcé"] = {
54981,
},
["Création du tabard trophée des Illidari violet"] = {
54982,
},
["Heart Beam Visual"] = {
54988,
},
["Chaînes du Fléau"] = {
54990,
55009,
},
["Affrontez-moi"] = {
54991,
350231,
350559,
350560,
458214,
},
["Shartuul Kill Credit Script Effect"] = {
54992,
},
["Frosthound Periodic"] = {
54993,
},
["Invocation d'un poursuivant forge-foudre"] = {
54994,
},
["Sanglier rôti délicieux"] = {
54995,
},
["Plaque de verglas"] = {
54996,
},
["Atours d'hiver"] = {
55000,
},
["Doublure en toile flexible"] = {
55002,
},
["Atours de la fête des Brasseurs"] = {
55005,
},
["Création du tabard des hauts faits"] = {
55006,
},
["Création du tabard du défenseur"] = {
55008,
},
["Marché de Lok'lira"] = {
55012,
72914,
},
["Protecteur en saronite"] = {
55013,
},
["Rempart en saronite"] = {
55014,
},
["Gantelets en saronite trempée"] = {
55015,
},
["Brassards en saronite trempée"] = {
55017,
},
["Conscience sonore"] = {
55018,
},
["Piss off Enemy"] = {
55025,
},
["Frosthound Boss Emote"] = {
55026,
},
["Piss off Enemy Timer"] = {
55027,
},
["Invocation d'un proto-drake libéré"] = {
55028,
},
["Chevaucher un proto-drake libéré"] = {
55029,
},
["Hyldsmeet Proto-Drake No Rider"] = {
55032,
},
["Despawn Hyldsmeet Proto-Drake"] = {
55033,
},
["Extincteur"] = {
55035,
55037,
80209,
471345,
},
["Frosthound Boss Emote 2"] = {
55036,
},
["Entrer en contact avec Brann"] = {
55038,
61122,
},
["Générateur d'éclairs gnome"] = {
55039,
55069,
56469,
},
["Despawn Hyldsmeet Proto-Drake Master"] = {
55042,
},
["Hyldsmeet Proto-Drake No Rider Master"] = {
55043,
},
["Cold Hearted: Ice Shard Impact"] = {
55047,
},
["Libérer le prisonnier de Brunnhildar"] = {
55048,
},
["Crush Victim, NPC (DND)"] = {
55051,
},
["Saut de Varian"] = {
55054,
55365,
55367,
},
["Cuissards brillants en saronite"] = {
55055,
},
["Gantelets brillants en saronite"] = {
55056,
},
["Bottes brillantes en saronite"] = {
55057,
},
["Cuirasse brillante en saronite"] = {
55058,
},
["Marche personnalisée"] = {
55059,
},
["Jugement du médiateur"] = {
55063,
},
["Revenge for the Vargul: Summon Thane Illskar the Damned"] = {
55064,
},
["Effondrement de la tour"] = {
55065,
},
["Pouvoir des fleurs"] = {
55067,
1258018,
},
["M. Glagla"] = {
55068,
},
["Shadow Cultist: Blue Smoke Beam"] = {
55070,
},
["Crachat enflammé"] = {
55071,
55072,
99996,
162904,
162905,
162911,
162912,
162925,
162939,
170452,
172574,
174791,
174792,
210859,
247573,
258216,
343002,
343003,
344726,
411157,
467519,
1250223,
1297026,
1305900,
1317598,
},
["Summon Liberated Brunnhildar"] = {
55073,
},
["Chevaucher un proto-drake"] = {
55074,
},
["Ping Proto-Drake"] = {
55075,
},
["Lunette solaire"] = {
55076,
56470,
},
["Peste de sang"] = {
55078,
55264,
55322,
55973,
57601,
58840,
58844,
59984,
60950,
61111,
61601,
67722,
69911,
71923,
79901,
164327,
222466,
271140,
282129,
290539,
1235372,
},
["Nova de poison"] = {
55081,
59842,
68989,
184380,
220267,
267273,
343038,
455892,
1254304,
1254305,
},
["Piqué de rapace"] = {
55082,
},
["Déverrouiller la chaîne"] = {
55083,
103878,
103879,
103880,
},
["Tonneau-surprise"] = {
55084,
55088,
},
["Déchaîné !"] = {
55085,
291584,
},
["Chevaucher la machine volante de Brann"] = {
55089,
56603,
290838,
},
["Poigne de Slad'ran"] = {
55093,
},
["Fièvre de givre"] = {
55095,
67719,
67767,
69917,
195617,
195621,
283499,
292493,
314859,
1235371,
},
["Frénésie mojo"] = {
55096,
55163,
},
["Invocation d'un fantôme"] = {
55097,
55205,
102200,
},
["Nœud de serpents"] = {
55099,
55126,
55128,
263958,
263964,
1290029,
1290030,
1290031,
},
["Rugissement paralysant"] = {
55100,
},
["Coup de corne résolu"] = {
55102,
59444,
},
["Coup de poignard résolu"] = {
55104,
},
["Cri paralysant"] = {
55106,
},
["Destrier lumineux"] = {
55115,
},
["Nœud de serpents - Tuer les serpents"] = {
55127,
},
["Flux de données"] = {
55134,
},
["Lunette crève-cœur"] = {
55135,
56478,
},
["Commencer approche A"] = {
55137,
},
["Frost Blast Find Loc (DND)"] = {
55138,
},
["Pré-éjection de Brunnhildar"] = {
55141,
},
["ProtoDrakeKill Credit"] = {
55143,
},
["Liberated Vrykul Kill Credit"] = {
55144,
},
["Liberated Kill Credit Script"] = {
55145,
},
["Dummy - LAB"] = {
55160,
55168,
},
["Récupération des données"] = {
55161,
},
["The Ocular: Transform"] = {
55162,
},
["Griffon spectral rapide"] = {
55164,
1289395,
},
["Combiner les fragments de disque"] = {
55165,
},
["Periodic Proto-Landing A"] = {
55167,
},
["Feu follet volant rapide"] = {
55173,
},
["Fendoir affûté en cobalt"] = {
55174,
},
["Tranchoir sauvage en cobalt"] = {
55177,
},
["Traquenarde en saronite"] = {
55179,
},
["Coutelas en saronite"] = {
55181,
},
["Mailloche furieuse en saronite"] = {
55182,
},
["Tranchante corrodée en saronite"] = {
55183,
},
["Porteplaie corrodée en saronite"] = {
55184,
},
["Écrase-cervelle en saronite"] = {
55185,
},
["Pansière de conquête"] = {
55186,
},
["Cuissards de conquête"] = {
55187,
},
["Disque chargé"] = {
55197,
},
["Cape des cieux tourmentés"] = {
55199,
},
["Prestelame solide en cobalt"] = {
55200,
},
["Attendrisseur en cobalt"] = {
55201,
},
["Claymore forgée en cobalt"] = {
55203,
},
["Hache de guerre ébréchée en cobalt"] = {
55204,
},
["Miséricorde mortelle en saronite"] = {
55206,
},
["Fonte de l'acier-titan"] = {
55208,
},
["Fonte du titane"] = {
55211,
},
["Hystérie"] = {
55213,
55975,
201146,
223894,
250505,
292971,
294670,
312677,
456707,
},
["Avalanche"] = {
55216,
69455,
74196,
74197,
164919,
164921,
164922,
164923,
165424,
183088,
183092,
183094,
183095,
183100,
207142,
207150,
219542,
219553,
219555,
219559,
219683,
219687,
219689,
219691,
237057,
237059,
237063,
237375,
237376,
257575,
257577,
257578,
258084,
258085,
258086,
258087,
285254,
287565,
287580,
287585,
288262,
288263,
288284,
288742,
375812,
375820,
375821,
386295,
419978,
419980,
419983,
419988,
420124,
},
["Présence impie"] = {
55222,
},
["Scanner de l'archiviste"] = {
55224,
},
["Sauver un prisonnier libéré"] = {
55227,
},
["Periodic Proto-Landing B"] = {
55228,
},
["Commencer approche B"] = {
55229,
},
["Periodic Proto-Landing C"] = {
55230,
},
["Commencer approche C"] = {
55231,
},
["Sang vampirique"] = {
55233,
},
["Transition de vol"] = {
55238,
},
["Chaînes monumentales"] = {
55240,
},
["Towering Chains ME"] = {
55241,
},
["Canalisation de chaîne de proto-drake"] = {
55244,
},
["Tourbillon tranchant"] = {
55249,
55250,
59824,
59825,
170196,
217235,
251936,
256476,
260025,
273622,
275011,
391043,
391044,
1223077,
},
["Towering Horror Knockback, Self Stun"] = {
55251,
},
["Kit de construction de robot-ferrailleur"] = {
55252,
55254,
},
["Force Cast Initial Proto-Drake"] = {
55253,
},
["Augmenter les effets des soins critiques de 3%"] = {
55256,
},
["Despawn Bunny"] = {
55257,
},
["Piqué de Harpie"] = {
55263,
},
["Regard de mort"] = {
55269,
},
["Obus du siège"] = {
55274,
59392,
171605,
171606,
171641,
246826,
246837,
},
["2% du maximum de mana"] = {
55275,
},
["Propulseurs"] = {
55279,
55286,
63307,
63341,
84880,
146572,
177614,
177615,
230373,
230374,
248194,
248995,
361245,
383331,
},
["Sous-régime"] = {
55280,
},
["Câble de l'avion jouet"] = {
55281,
},
["+1% à la valeur de blocage"] = {
55283,
},
["Bélier de siège"] = {
55284,
},
["Autokill Hawk"] = {
55287,
},
["It's All Fun and Games: The Ocular On Death"] = {
55288,
},
["It's All Fun and Games: The Ocular Kill Credit"] = {
55289,
},
["Lancer massue de glace"] = {
55290,
},
["Periodic Club Throw"] = {
55291,
},
["Descente du destrier de la mort"] = {
55294,
},
["Impact de massue"] = {
55295,
},
["Boire du vin"] = {
55296,
205641,
222930,
228114,
235276,
281705,
},
["Manchettes vengeresses"] = {
55298,
},
["Gantelets pieux"] = {
55300,
},
["Garde-mains d'intimidation"] = {
55301,
},
["Heaume de commandement"] = {
55302,
139002,
139011,
139937,
139939,
139940,
139941,
},
["Cuissards d'intimidation"] = {
55303,
},
["Grèves pieuses"] = {
55304,
},
["Brassards sauvages en saronite"] = {
55305,
},
["Espauliers sauvages en saronite"] = {
55306,
},
["Sangle sauvage en saronite"] = {
55307,
},
["Brodequins sauvages en saronite"] = {
55308,
},
["Gantelets sauvages en saronite"] = {
55309,
},
["Cuissards sauvages en saronite"] = {
55310,
},
["Haubert sauvage en saronite"] = {
55311,
},
["Bouclier-crâne sauvage en saronite"] = {
55312,
},
["Faim dévorante"] = {
55316,
230384,
230855,
230920,
234459,
234661,
338050,
338078,
342741,
343276,
361923,
361935,
361943,
361951,
437124,
437153,
467237,
467239,
},
["Balayage brutal"] = {
55319,
55324,
56586,
1275810,
},
["Descente du rhinocéros"] = {
55325,
},
["+2% de mana"] = {
55337,
},
["Régénération de vie du siègeterre vivifiant"] = {
55341,
},
["Valeur d’armure octroyée par les objets augmentée de 2%"] = {
55344,
},
["Réduction des dégâts des sorts subis de 2%"] = {
55345,
},
["Lentille de focalisation en jade sombre"] = {
55346,
56205,
},
["Absorption de la puissance"] = {
55349,
57863,
79319,
186244,
186245,
218910,
299104,
299115,
360928,
376706,
376716,
376727,
389056,
389092,
389486,
389490,
454606,
1236189,
1236193,
1236215,
},
["Puissance absorbée"] = {
55350,
57864,
71605,
71636,
218561,
218713,
218714,
218715,
368792,
368796,
1236951,
1249041,
1249044,
},
["Invocation de Lo'Gosh"] = {
55352,
},
["WotLK Prolgoue - Lo'Gosh Ghost Effect"] = {
55353,
},
["Réduction de la durée de la peur de 10%"] = {
55357,
},
["Stun Duration Reduced by 10%"] = {
55358,
},
["Création de bave de goule collante"] = {
55363,
},
["Création de bave de goule"] = {
55364,
},
["Réduction de la durée du silence de 10%"] = {
55366,
},
["Invocation de Stefan"] = {
55368,
},
["Destructeur en acier-titan"] = {
55369,
},
["Écraseur d'os en acier-titan"] = {
55370,
},
["Gardien en acier-titan"] = {
55371,
},
["Heaume à pointe en acier-titan"] = {
55372,
},
["Heaume en acier-titan trempé"] = {
55373,
},
["Heaume brillant en acier-titan"] = {
55374,
},
["Bottines à pointe en acier-titan"] = {
55375,
},
["Bottines en acier-titan trempé"] = {
55376,
},
["Bottines brillantes en acier-titan"] = {
55377,
},
["Réduit la durée des ralentissements/immobilisation de 10%"] = {
55378,
},
["Invocation d'un maître de hache givre-né"] = {
55383,
56116,
},
["Diamant flambeciel protégé"] = {
55384,
},
["Summon Persistence Waypoint 00"] = {
55385,
},
["Diamant flambeciel infatigable"] = {
55386,
},
["Diamant flambeciel lugubre"] = {
55387,
},
["Diamant flambeciel impassible"] = {
55388,
},
["Diamant flambeciel chaotique"] = {
55389,
},
["Diamant flambeciel de destruction"] = {
55390,
},
["Summon Persistence Waypoint 01"] = {
55391,
},
["Diamant flambeciel brasillé"] = {
55392,
},
["Diamant flambeciel énigmatique"] = {
55393,
},
["Diamant flambeciel de rapidité"] = {
55394,
},
["Diamant flambeciel foudroyant"] = {
55395,
},
["Diamant siègeterre de perspicacité"] = {
55396,
},
["Diamant siègeterre tonifiant"] = {
55397,
},
["Diamant siègeterre éternel"] = {
55398,
},
["Diamant siègeterre de puissance"] = {
55399,
},
["Diamant siègeterre implacable"] = {
55400,
},
["Diamant siègeterre austère"] = {
55401,
},
["Diamant siègeterre persistant"] = {
55402,
},
["Diamant siègeterre incisif"] = {
55403,
},
["Diamant siègeterre vivifiant"] = {
55404,
},
["Diamant siègeterre flambant"] = {
55405,
},
["Despawn Stefan"] = {
55406,
},
["Diamant flambeciel revitalisant"] = {
55407,
},
["Navarius CustomSpell01"] = {
55408,
},
["The Shadow Vault: Phase Shift II"] = {
55409,
},
["Clearquests"] = {
55410,
56518,
},
["Clearquest"] = {
55411,
55412,
55413,
107081,
},
["Sur Voltarus"] = {
55415,
},
["Léger comme une plume"] = {
55416,
81179,
217228,
240980,
241538,
},
["Kill Credit Aura"] = {
55418,
88271,
},
["Éclair de peste vargul"] = {
55419,
},
["Feu d'artifice de Dalaran"] = {
55420,
243501,
},
["Lancer de Gymer"] = {
55421,
},
["Murmure de Chromie"] = {
55423,
60499,
60507,
60508,
},
["Saisi"] = {
55424,
},
["Choc de Gymer"] = {
55426,
55427,
},
["Rugissement de Gymer"] = {
55429,
},
["Copain de Gymer"] = {
55430,
},
["Invocation de Gymer"] = {
55431,
},
["Tuer les fleurs"] = {
55432,
},
["Invocation d'une fleur"] = {
55433,
61818,
130647,
},
["Zul'Drak Invisibility Master (NPC)"] = {
55434,
},
["Zul'Drak Invisibility Master (PC)"] = {
55435,
},
["Ride Frostbite Primer"] = {
55457,
},
["Chevaucher Morsure-de-givre"] = {
55460,
},
["Dim Location Ping"] = {
55465,
},
["Dim Location Periodic"] = {
55466,
},
["Savage Hill Gnoll Ping"] = {
55468,
},
["Kill Credit Test"] = {
55469,
370263,
371939,
},
["Saut !"] = {
55473,
97442,
97456,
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
["Cosmétique - Sommeil Zzz"] = {
55474,
222124,
367386,
},
["Faire pousser une parcelle fleurie"] = {
55475,
130648,
},
["Frostbite Boss Emote"] = {
55476,
},
["Frostbite Boss Emote 2"] = {
55477,
},
["Increased Spell Penetration 9"] = {
55478,
},
["Contraindre à l'obéissance"] = {
55479,
},
["Effondrement de la caverne"] = {
55486,
},
["Crachat de givre"] = {
55510,
55511,
57833,
57834,
201493,
392482,
411159,
1262735,
1262739,
1277000,
},
["Appel de la terre"] = {
55512,
60207,
89513,
172911,
175827,
175834,
178202,
299393,
348092,
348093,
351840,
351841,
352842,
354575,
354576,
354577,
355064,
},
["Prise de Gymer"] = {
55516,
},
["Écraser la goule"] = {
55517,
55519,
},
["Chaînes d'obéissance"] = {
55520,
},
["Placer le paquet d'explosifs"] = {
55522,
},
["Hurl Ice Club2"] = {
55524,
},
["Faire sauter le verrou de Gymer"] = {
55525,
},
["Chevaucher un rhinocéros"] = {
55526,
},
["Effet de Chevaucher un rhinocéros"] = {
55527,
},
["Invocation d'un terrestre"] = {
55528,
},
["Gymer Lock Explosion"] = {
55529,
},
["Mécabécane"] = {
55531,
58961,
59100,
60866,
433865,
433875,
},
["Gemme parfaite"] = {
55534,
55790,
},
["Filet en tisse-givre"] = {
55536,
55898,
},
["Vents de soin"] = {
55549,
195380,
195381,
373660,
382214,
387966,
450559,
450560,
},
["Couteau dentelé"] = {
55550,
},
["Heurt sur le sol"] = {
55563,
},
["Augmente la polyvalence de 15"] = {
55564,
},
["Increase Spell Power 15"] = {
55565,
55595,
},
["Coup violent"] = {
55567,
58612,
},
["Summon Gymer (Force)"] = {
55568,
},
["Explosion vargul"] = {
55569,
55571,
},
["Brann Signal to Self"] = {
55578,
},
["Trigger Brann Signal"] = {
55579,
},
["Lien de mana"] = {
55580,
55581,
55582,
},
["WotLK - Frost Wyrm - Shoot Wurm, Rifle"] = {
55586,
},
["Tuskarr Turtle Rider CustomSpell01"] = {
55587,
},
["WotLK - Frost Wyrm - Shoot Wurm, Find Loc, Rifle"] = {
55588,
},
["Brann: Force player to speak 1"] = {
55589,
},
["Brann: Force player to speak 2"] = {
55590,
},
["Toilettage"] = {
55592,
},
["Aura nécrotique"] = {
55593,
199642,
201752,
201753,
214968,
228583,
305621,
},
["Increase Stamina 25"] = {
55596,
},
["Dispersion de la magie"] = {
55598,
},
["Attaque transperçante"] = {
55603,
55605,
59022,
59023,
172361,
242376,
},
["Peste mortelle"] = {
55604,
55645,
72864,
72865,
72867,
72879,
72929,
},
["Goblin Miner Escort Start"] = {
55611,
},
["Goblin Miner Quest Ready"] = {
55612,
},
["Goblin Miner Quest Complete"] = {
55616,
},
["Vague de mojo"] = {
55626,
58993,
},
["Flaque de mojo"] = {
55627,
58994,
59451,
459168,
},
["Lieutenant"] = {
55629,
},
["Fil ensorcelé rayonnant"] = {
55630,
56008,
},
["Fil ensorcelé brillant"] = {
55631,
56009,
},
["Fil ensorcelé azur"] = {
55632,
56010,
},
["Corps de pierre"] = {
55633,
},
["Fil ensorcelé saphir"] = {
55634,
56011,
},
["Gymer 50%"] = {
55639,
},
["Régurgitation"] = {
55643,
134385,
180411,
222389,
222390,
237600,
237601,
264177,
264184,
264185,
264188,
297982,
308927,
308928,
308931,
310969,
313093,
333895,
374765,
1296050,
1296058,
1296067,
1296069,
1304491,
},
["Ruée !"] = {
55644,
174785,
174786,
472741,
1258338,
},
["Gymer 15%"] = {
55649,
},
["Bond"] = {
55652,
197622,
275564,
278920,
286010,
286057,
286058,
287804,
294448,
319597,
319598,
320671,
321049,
321113,
323521,
327390,
327577,
327731,
327732,
330398,
337445,
338022,
339420,
339963,
346160,
355450,
399701,
399702,
406259,
415845,
415846,
417557,
419202,
421570,
423433,
426189,
426191,
426194,
437116,
438678,
438680,
468792,
472675,
472676,
472677,
472678,
1220716,
1227686,
1247082,
1247130,
1256899,
1256900,
1256901,
1256914,
1257818,
1257819,
1257820,
1257821,
1258158,
1258169,
1258170,
1258171,
1258172,
},
["Dust Cloud Impact (Bigger) Loop"] = {
55653,
},
["Boucle de ceinture éternelle"] = {
55655,
55656,
},
["Navarius Kill Credit"] = {
55660,
},
["Algar Kill Credit"] = {
55661,
},
["Thrym Kill Credit"] = {
55662,
},
["Cosmetic - Drunken Intoxication (Visual Only)"] = {
55664,
104186,
},
["Cri pétrifiant"] = {
55676,
},
["Remove Collapsing Cave Aura"] = {
55693,
},
["Téléporteur gobelin : vers le K3"] = {
55695,
},
["Cosmétique - Sommeil Zzz (peut être brisé)"] = {
55701,
78677,
106562,
},
["Frappe de cobra"] = {
55703,
59020,
61550,
},
["Extraire de la terre enchantée"] = {
55705,
},
["Bouclier sinistre"] = {
55706,
},
["Invocation de l'Avion télécommandé"] = {
55707,
},
["Storm Cloud Visual"] = {
55708,
},
["Cœur affaibli"] = {
55711,
},
["Summon Scripted Eagle"] = {
55712,
},
["Terre arrachée"] = {
55715,
55800,
61897,
},
["Victorious Challenger Dummy"] = {
55716,
},
["Étreinte de mort"] = {
55718,
},
["Pet Toy - Pet Grooming Kit - Sparkle Hand (L)"] = {
55731,
},
["Tir gelé"] = {
55735,
55736,
},
["Pet Toy - Pet Grooming Kit - Sparkle Hand (R)"] = {
55738,
},
["Pet Toy - Pet Grooming Kit - Sparkle Breath"] = {
55739,
},
["Accéléré"] = {
55742,
96980,
97142,
206825,
},
["Entrée de revenant du feu"] = {
55745,
},
["Fureur d'argent"] = {
55747,
55748,
},
["Frappe glaciale"] = {
55755,
55756,
88194,
378873,
},
["Earth Revenant Entrance"] = {
55759,
},
["Entrée du revenant d'eau"] = {
55760,
},
["Entrée du revenant de l'air"] = {
55761,
},
["Bond d'Orinoko"] = {
55762,
55930,
},
["Coup du rohart"] = {
55763,
},
["Cosmetic - Boulder State"] = {
55766,
},
["Earthen - Boulder Rush"] = {
55770,
},
["Earthen - Boulder Rush (Charge)"] = {
55771,
},
["Earthen - Boulder Rush (Knockback)"] = {
55772,
},
["Horde Control Phase Shift"] = {
55773,
60028,
},
["Alliance Control Phase Shift"] = {
55774,
60027,
},
["Clearquests Aura"] = {
55778,
55781,
56517,
},
["Clearquest Aura"] = {
55779,
55780,
},
["Changement de phase 1 : le Pied-mont"] = {
55782,
},
["Changement de phase 2 : le Pied-mont"] = {
55783,
},
["Vol de mammouth"] = {
55785,
395425,
405751,
405752,
405759,
},
["Apprendre"] = {
55787,
},
["Dragon qui tombe"] = {
55788,
},
["Falling Dragon Feign Death"] = {
55795,
},
["Obtenir la clé : chaînes de Vaelen - Main droite"] = {
55796,
},
["Cataplasme tellurique"] = {
55797,
},
["Soins terminés"] = {
55804,
},
["Aide des Terrestres"] = {
55808,
},
["Trigger Aid of the Earthen"] = {
55809,
},
["Boss Light Fire Portal State"] = {
55810,
},
["Morsure d'Eck"] = {
55813,
},
["Crachat d'Eck"] = {
55814,
},
["Saut d'Eck"] = {
55815,
55837,
},
["Berserk d'Eck"] = {
55816,
},
["Résidu d'Eck"] = {
55817,
},
["Summon Iron Golem (Phase 1)"] = {
55819,
},
["Se débarrasser du Gardien"] = {
55820,
},
["Piétinement violent"] = {
55821,
55826,
71114,
122408,
139262,
164587,
175301,
216480,
253731,
277446,
282676,
286397,
288339,
288344,
298399,
306629,
355050,
373920,
373928,
455877,
1218117,
1290578,
},
["Summon Stormforged Warrior (Phase 1)"] = {
55822,
},
["Force Cast Dispose of Guardian"] = {
55823,
},
["Red Wyrmrest Warden Beam"] = {
55824,
},
["Jump Land"] = {
55832,
},
["Earthen Spawn Effect"] = {
55833,
},
["Brassards en cobalt"] = {
55834,
},
["Gantelets en cobalt"] = {
55835,
},
["Dragonne en titane"] = {
55836,
55839,
},
["Green Wyrmrest Warden Beam"] = {
55838,
},
["Blue Wyrmrest Warden Beam"] = {
55840,
},
["Bronze Wyrmrest Warden Beam"] = {
55841,
},
["Mannequin d’entraînement"] = {
55842,
55843,
},
["End Fight, Garrosh"] = {
55844,
},
["Etincelle de puissance"] = {
55845,
55849,
55852,
56152,
},
["Vide d'ombre"] = {
55847,
59014,
80999,
},
["Vortex"] = {
55853,
55873,
55883,
56105,
56237,
56256,
56263,
56264,
56265,
56266,
59666,
59668,
61068,
61071,
61072,
61073,
61074,
61075,
68446,
73040,
78972,
128078,
147304,
147305,
147308,
147321,
147515,
161035,
161038,
162432,
162548,
207868,
207871,
208550,
208551,
214183,
214184,
214185,
214239,
261832,
261833,
355901,
363524,
363610,
398870,
1282863,
1282877,
1282879,
1282894,
1284997,
1285008,
},
["Changement de phase 1 : géants du givre"] = {
55857,
},
["Changement de phase 2 : géants du givre"] = {
55858,
},
["Jormungar Spawn"] = {
55859,
},
["Charge de brochepelle"] = {
55860,
},
["Rotate 360 (Fast)"] = {
55861,
},
["Lame de tonnerre"] = {
55864,
55866,
},
["Copie de Cataclysme"] = {
55865,
},
["Barbe puante"] = {
55867,
},
["WotLK - Frost Wyrm - Frost Blast Frost Ground"] = {
55868,
},
["Orbe de flamme"] = {
55872,
},
["Trigger Captive Mechagnome Signal"] = {
55874,
},
["Signal de mécagnome captif"] = {
55875,
},
["Contamination par la peste"] = {
55876,
},
["Vendor - Throw Sack (Open at Top)"] = {
55877,
},
["Vendor - Throw Sack (Closed)"] = {
55880,
},
["Orbe des tempêtes"] = {
55882,
},
["Orbe de foudre"] = {
55885,
},
["Orbe d'eau"] = {
55888,
228975,
228977,
},
["Orbe de givre"] = {
55889,
253649,
253650,
253690,
253697,
288617,
288618,
288619,
288629,
288647,
288651,
1313402,
1313448,
},
["Vendor - Throw - Request - Sack (Closed)"] = {
55890,
},
["Flame Sphere Spawn Effect"] = {
55891,
},
["Vendor - Throw - Request - Sack (Open at Top)"] = {
55894,
},
["Flame Sphere Summon"] = {
55895,
59511,
59512,
},
["Rouleau de tisse-givre"] = {
55899,
},
["Rouleau de tisse-givre imprégné"] = {
55900,
},
["Jambières en tisse-brune"] = {
55901,
},
["Epaulières tissées de givre"] = {
55902,
},
["Robe tissée de givre"] = {
55903,
},
["Gants tissés de givre"] = {
55904,
},
["Bottes tissées de givre"] = {
55906,
},
["Coiffe tissée de givre"] = {
55907,
},
["Ceinture tissée de givre"] = {
55908,
},
["Epaulières mystiques tissées de givre"] = {
55910,
},
["Robe mystique tissée de givre"] = {
55911,
},
["Souffle explosif"] = {
55912,
75079,
},
["Bandelettes mystiques tissées de givre"] = {
55913,
},
["Ceinture en tisse-brune"] = {
55914,
},
["Vague de magma"] = {
55916,
83018,
166988,
200404,
200418,
209947,
217090,
345454,
358747,
373742,
373756,
373762,
373767,
400950,
462987,
462988,
463057,
463145,
},
["Capuche en tisse-brune"] = {
55919,
},
["Bandelettes en tisse-brune"] = {
55920,
},
["Robe en tisse-brune"] = {
55921,
},
["Gants en tisse-brune"] = {
55922,
},
["Epaulières en tisse-brune"] = {
55923,
},
["Bottes en tisse-brune"] = {
55924,
},
["Jambières noires en tisse-brune"] = {
55925,
},
["Flame Sphere Periodic"] = {
55926,
59508,
},
["Rayon d'incandescence"] = {
55927,
57748,
58938,
59509,
},
["Flame Sphere Visual"] = {
55928,
},
["Invocation d'une sphère de flammes"] = {
55931,
},
["Vendor - Throw Sack - Received"] = {
55932,
},
["Dites votre texte !"] = {
55933,
},
["Feu de Valkyrion"] = {
55934,
},
["Criez votre texte !"] = {
55935,
},
["Piqué"] = {
55936,
132947,
150132,
152223,
152225,
152661,
152662,
158506,
160933,
165222,
191765,
191766,
191767,
191774,
193592,
193596,
199258,
237688,
248829,
248830,
256244,
264208,
264607,
275346,
276108,
277800,
277801,
300302,
317370,
317378,
322724,
322725,
324480,
324482,
327458,
328937,
361932,
},
["Odeur suspecte"] = {
55937,
},
["Pingouins affamés"] = {
55938,
},
["Clear your line!"] = {
55939,
},
["Robe noire en tisse-brune"] = {
55941,
},
["Invocation d'un aigle de bataille"] = {
55942,
},
["Bandelettes noires en tisse-brune"] = {
55943,
},
["Spectator - Cheer Aura"] = {
55944,
},
["Spectator - Cheer Trigger"] = {
55945,
},
["Invocation de Moustache"] = {
55946,
455029,
},
["Flame Sphere Death Effect"] = {
55947,
},
["Portal Visual (Closed)"] = {
55949,
},
["Crève-œil"] = {
55951,
55955,
82766,
83863,
86068,
90913,
115007,
116543,
117507,
120471,
183651,
183672,
185093,
258208,
},
["Phase Shift 3: Fjorn's Anvil"] = {
55952,
},
["Force Reaction Sons of Hodir"] = {
55953,
},
["Chevaucher Snorri"] = {
55957,
},
["Étreinte du vampire"] = {
55959,
59513,
},
["Guider Snorri"] = {
55962,
},
["Veranus Chain Channel"] = {
55963,
},
["Vol de l'aigle"] = {
55971,
},
["Déviation de sort"] = {
55976,
63077,
63089,
},
["Frappe au cœur"] = {
55978,
79885,
165760,
206930,
222418,
228645,
270133,
270151,
282134,
282611,
282613,
282618,
282625,
282629,
290534,
316575,
317090,
328287,
445504,
460501,
},
["Barrissement du mammouth"] = {
55981,
},
["Rendre les derniers honneurs"] = {
55983,
},
["Invocation de l'esprit d'un géant du givre"] = {
55986,
},
["Boule de feu enveloppante"] = {
55987,
55988,
},
["Spirit Particles (Corpse)"] = {
55989,
},
["Invocation de l'esprit d'un Nain de givre"] = {
55991,
},
["Summon Frost Dwarf Spirit 01"] = {
55992,
},
["Chemise de bûcheron rouge"] = {
55993,
},
["Chemise de bûcheron bleue"] = {
55994,
},
["Chemise de bûcheron jaune"] = {
55995,
},
["Chemise de bûcheron verte"] = {
55996,
},
["Chemise de travailleur rouge"] = {
55997,
},
["Chemise de travailleur bleue"] = {
55998,
},
["Chemise de travailleur rustique"] = {
55999,
},
["Chemise de travailleur verte"] = {
56000,
},
["Voile lunaire"] = {
56001,
},
["Tisse-ébène"] = {
56002,
},
["Tisse-sort"] = {
56003,
106039,
106040,
106043,
},
["Sac abyssal"] = {
56004,
},
["Sac glaciaire"] = {
56005,
},
["Sac mystérieux"] = {
56006,
},
["Sac en tisse-givre"] = {
56007,
},
["Cape de la lune"] = {
56014,
},
["Cape des esprits gelés"] = {
56015,
},
["Cape aérienne"] = {
56016,
59817,
},
["Cape de Froidemort"] = {
56017,
59841,
},
["Chapeau de catastrophe hivernale"] = {
56018,
},
["Bottes en glacéclat soyeux"] = {
56019,
},
["Corde gelée à cœur"] = {
56020,
},
["Pantalon Givrelune"] = {
56021,
},
["Mitaines bénies par la Lumière"] = {
56022,
},
["Mules de l'aurore"] = {
56023,
},
["Robe lunaire"] = {
56024,
},
["Gants lunaires"] = {
56025,
},
["Robe en tisse-ébène"] = {
56026,
},
["Gants en tisse-ébène"] = {
56027,
},
["Robe en tisse-sort"] = {
56028,
},
["Gants en tisse-sort"] = {
56029,
},
["Jambières tissées de givre"] = {
56030,
},
["Bandelettes tissées de givre"] = {
56031,
},
["Bâton de discipline"] = {
56033,
},
["Fil ensorcelé de maître"] = {
56034,
75154,
125496,
},
["Éclair de peste"] = {
56038,
1277184,
},
["Fil ensorcelé sanctifié"] = {
56039,
75155,
125497,
},
["Eau cristallisée"] = {
56040,
},
["Terre cristallisée"] = {
56041,
},
["Feu cristallisé"] = {
56042,
},
["Vie cristallisée"] = {
56043,
},
["Ombre cristallisée"] = {
56044,
},
["Air cristallisé"] = {
56045,
},
["Rayon du portail"] = {
56046,
160020,
192578,
194560,
},
["Random Portal"] = {
56047,
},
["Œil de dragon soutenu"] = {
56049,
},
["Summon Iron Warrior (Phase 1)"] = {
56050,
},
["Summon Iron Caster (Phase 1)"] = {
56051,
},
["Œil de dragon délicat"] = {
56052,
},
["Œil de dragon brillant"] = {
56053,
},
["Œil de dragon subtil"] = {
56055,
},
["Œil de dragon miroitant"] = {
56056,
},
["Savage Ledge: See Instructor Hroegar's Invisibility"] = {
56057,
},
["Get the Key: Instructor Hroegar's Invisibility"] = {
56058,
},
["Spectator - Request Food Trigger"] = {
56059,
},
["Spectator - Request Food Aura"] = {
56060,
},
["Piétinement vibrant"] = {
56062,
118973,
392406,
455028,
},
["Spectator - Force Say"] = {
56066,
63812,
63813,
},
["Invocation du Copain dragon rouge"] = {
56070,
58846,
},
["Ride Red Dragon Buddy"] = {
56071,
56072,
},
["Invocation d'une Ferraille fumante"] = {
56073,
},
["Sphere Visual"] = {
56075,
56102,
},
["Œil de dragon mystique"] = {
56079,
},
["Invocation de Nikita"] = {
56080,
},
["Œil de dragon précis"] = {
56081,
},
["Invocation de Billie"] = {
56082,
},
["Œil de dragon rapide"] = {
56083,
},
["Œil de dragon rigide"] = {
56084,
},
["Œil de dragon lisse"] = {
56085,
},
["Œil de dragon solide"] = {
56086,
},
["Œil de dragon étincelant"] = {
56087,
},
["Œil de dragon orageux"] = {
56088,
},
["Envelopper dans les flammes"] = {
56092,
61621,
},
["Cosmetic - Parachute"] = {
56093,
74401,
76403,
131372,
141430,
371726,
},
["Vendor - Bark Aura"] = {
56094,
},
["Vendor - Bark Trigger"] = {
56096,
},
["Tomber en planant"] = {
56100,
56157,
60425,
255001,
},
["Invocation d'un morceau de fer gelé"] = {
56101,
},
["Morsure de worg"] = {
56114,
},
["End Fight, Thrall is wounded"] = {
56115,
},
["End Fight, Thrall"] = {
56117,
},
["Smolder Smoke"] = {
56118,
},
["Invocation de grouillants"] = {
56119,
},
["Invocation d'un gardien de l'essaim"] = {
56120,
},
["Lièvre de rubis"] = {
56121,
},
["Vendor - Throw Sack To Player (Open at Top)"] = {
56122,
},
["Vendor - Throw Sack To Player - Create Popcorn"] = {
56123,
},
["Vendor - Throw Sack To Player - Create Peanuts"] = {
56125,
},
["Vendor - Throw Sack To Player (Closed)"] = {
56127,
},
["Ale - Drink Tracker"] = {
56128,
},
["Cut Off"] = {
56129,
},
["Peste d'espèce"] = {
56130,
59467,
},
["Warbear Force Reaction"] = {
56132,
56351,
},
["Sacrifice Visual"] = {
56133,
},
["Saut de l'œuf"] = {
56134,
},
["Effet de Nova de givre"] = {
56135,
79138,
},
["Cheville foulée"] = {
56138,
},
["Vendor - Throw Ale To Player - Create Ale"] = {
56139,
},
["Invocation d'étincelle de puissance"] = {
56140,
56142,
},
["Vendor - Throw Ale To Player - Throw"] = {
56141,
},
["Haut-le-cœur acide"] = {
56143,
275966,
291380,
},
["Vendor - Throw Ale To Player - Check"] = {
56144,
},
["Os douloureux"] = {
56147,
},
["Rayon de sacrifice"] = {
56150,
},
["Aura de gardien"] = {
56151,
56153,
66160,
},
["Begin Armor Test"] = {
56173,
},
["Serpent crépusculaire"] = {
56184,
},
["Force Cast Begin Armor Test"] = {
56185,
},
["Chouette de saphir"] = {
56186,
56187,
},
["Sanglier d'émeraude"] = {
56188,
},
["Faire sonner le cor de guerre"] = {
56189,
282610,
},
["Lentille de focalisation en cristal ombreux"] = {
56190,
56206,
},
["Lentille de focalisation en jade ombreuse"] = {
56191,
56208,
},
["Déverrouillage de la cage de Jotunheim"] = {
56192,
},
["Bague de pierre de sang"] = {
56193,
},
["Anneau roche-soleil"] = {
56194,
},
["Pendentif de la dague de jade"] = {
56195,
},
["Collier du soleil sanglant"] = {
56196,
},
["Chevalière du rêve"] = {
56197,
},
["Téléporteur de Gadgetzan"] = {
56198,
},
["Figurine de lièvre de rubis"] = {
56199,
},
["Taureau déchaîné"] = {
56200,
},
["Figurine de serpent crépusculaire"] = {
56201,
},
["Figurine de chouette de saphir"] = {
56202,
},
["Figurine de sanglier d'émeraude"] = {
56203,
},
["Ebon Blade Prisoners: Summon Ebon Blade Knight - Human)"] = {
56207,
},
["Ebon Blade Prisoners: Summon Ebon Blade Knight - Night Elf)"] = {
56209,
},
["Ebon Blade Prisoners: Summon Ebon Blade Knight - Orc)"] = {
56212,
},
["Ebon Blade Prisoners: Summon Ebon Blade Knight - Troll)"] = {
56214,
},
["Don du héraut"] = {
56219,
},
["Canalisation de Valduran"] = {
56220,
},
["Sombre ordre"] = {
56222,
75823,
172962,
222409,
327528,
355492,
},
["Corde du filet"] = {
56223,
372137,
},
["Summon Repel Point"] = {
56225,
},
["Récupération de cadavre"] = {
56227,
},
["Création d'yeux forge-feu"] = {
56230,
},
["Crochet en acier-titan"] = {
56234,
},
["Création d'une part de gâteau au chocolat"] = {
56236,
},
["Gâteau d'anniversaire au chocolat"] = {
56245,
},
["Glyphe de gangregarde"] = {
56246,
57263,
},
["Vehicle Exit Dummy - LAB"] = {
56252,
},
["End Fight, Thrall recovers"] = {
56253,
},
["Création d'un part de délicieux gâteau"] = {
56254,
},
["Délicieux gâteau"] = {
56255,
},
["Création de part de tarte aux baies"] = {
56260,
},
["Grande tarte aux baies"] = {
56261,
},
["AV Quest Invis Type A"] = {
56267,
56269,
},
["Tunnel spatiotemporel : Gadgetzan"] = {
56273,
},
["Bombe de Rochecombe"] = {
56275,
},
["Lire la déclaration"] = {
56278,
},
["Casse-tête de justice saronite"] = {
56280,
},
["Gangregarde"] = {
56285,
215822,
215824,
215826,
},
["Thrall's Big Hit, Lightning Bolt"] = {
56287,
},
["Thrall's Big Hit, Lightning Bolt, Summon"] = {
56300,
},
["Hodir's Helm Bunny: Invisibility"] = {
56304,
},
["See Quest Invisibility 1 (Ice Spike Bunny)"] = {
56305,
},
["Serment rompu"] = {
56310,
1272327,
1272338,
1272355,
1272365,
1272382,
1272430,
1272431,
1272434,
1272779,
1272789,
},
["Teach Gadgetzan Wormhole"] = {
56311,
},
["Beam Visual"] = {
56312,
60342,
306326,
306331,
306332,
306333,
310554,
356005,
},
["Invocation d'un worg éthérien"] = {
56313,
},
["Ames sœurs"] = {
56315,
88680,
},
["Sparksocket AA: Positive Response"] = {
56320,
},
["Invocation d'un infiltrateur"] = {
56325,
},
["Say your line! Post Attack"] = {
56329,
},
["Plaie du fer"] = {
56330,
},
["Egg Open Visual"] = {
56335,
},
["Bondir sur la plateforme"] = {
56346,
56347,
},
["Poignée de boulons en cobalt"] = {
56349,
},
["Bombe en saronite"] = {
56350,
61766,
},
["Coup de la tempête"] = {
56352,
},
["Pointe de bouclier en titane"] = {
56353,
56355,
56357,
},
["Manteau laine-de-fer"] = {
56356,
},
["Bris de glace"] = {
56377,
},
["Invocation d'un disque"] = {
56378,
},
["Spear Chain Beam"] = {
56379,
},
["Glyphe de métamorphose : Bestiole"] = {
56382,
56986,
},
["Elan arcanique"] = {
56384,
232062,
232063,
},
["Bombe des profondeurs oubliées"] = {
56385,
},
["WMO Rebuild Test"] = {
56389,
},
["Increased Spell Penetration 24"] = {
56390,
},
["Increased Spell Penetration 26"] = {
56391,
},
["Increased Spell Penetration 34"] = {
56392,
},
["Nourrir un aigle foudrecrête"] = {
56393,
},
["Increased Spell Penetration 36"] = {
56394,
},
["Increased Spell Penetration 48"] = {
56395,
},
["Increased Spell Penetration 53"] = {
56396,
},
["Increased Spell Penetration 61"] = {
56398,
},
["Increased Spell Penetration 68"] = {
56399,
},
["Grand pavois en acier-titan"] = {
56400,
},
["Empêcher la monte"] = {
56401,
},
["Heurt fracassant"] = {
56402,
1291468,
},
["Injecteur de mana runique"] = {
56403,
67490,
},
["Fusée d'alarme"] = {
56404,
},
["Mur de toiles nérubiennes"] = {
56406,
},
["Le serment des Terrestres"] = {
56409,
},
["Foi aveugle"] = {
56410,
307411,
307419,
314416,
314418,
314437,
355893,
355894,
356070,
364828,
},
["Forcecast Summon Scripted Eagle"] = {
56411,
},
["Emerger de la neige"] = {
56418,
},
["Submersion nérubienne"] = {
56422,
},
["Invocation d'un croisé entoilé"] = {
56423,
},
["Invocation d'une bombe des Arcanes"] = {
56429,
176471,
},
["Surcharge arcanique"] = {
56432,
56435,
56438,
88183,
88185,
90520,
110004,
138715,
138716,
388284,
388288,
388291,
404634,
404636,
404651,
404667,
404673,
409022,
1220497,
1220511,
1224432,
1238367,
1238369,
1238370,
1238446,
1238449,
1238450,
1238453,
1238454,
1238536,
1238537,
1238540,
1238541,
1238554,
1238555,
1241019,
1241022,
1241024,
1241030,
1241031,
1242237,
1242238,
1242241,
1242242,
},
["City Attacks Defender onSpawn"] = {
56433,
},
["Devenir défenseur du port de Hurlevent"] = {
56434,
},
["Invocation d'un défenseur du port de Hurlevent"] = {
56437,
},
["Harbor Defender onDismount"] = {
56440,
},
["Request Stormwind Harbor Defender"] = {
56442,
},
["Stormwind Harbor Defender, Shield Bash"] = {
56447,
},
["Marteau des tempêtes"] = {
56448,
60930,
87997,
87998,
89705,
90145,
185574,
185575,
185739,
190218,
198228,
224004,
},
["Résilience augmentée de 100"] = {
56449,
56450,
56509,
},
["Phase Me"] = {
56452,
},
["Éclair de siège gelé"] = {
56454,
57534,
57650,
57666,
57667,
},
["Pioche-marteau"] = {
56459,
},
["Bombe à fragmentation en cobalt"] = {
56460,
67769,
67890,
},
["Pioche à lame"] = {
56461,
},
["Couteau de l'armée gnome"] = {
56462,
},
["Condensateur surchargé"] = {
56464,
136667,
422368,
422380,
},
["Lunettes de glacier mécanisées"] = {
56465,
61481,
61482,
61483,
},
["Survolteur sonique"] = {
56466,
},
["Machine à bruit"] = {
56467,
},
["Boîte de bombes"] = {
56468,
},
["Tube en givracier"] = {
56471,
},
["Bésicles Gnomes à rayons-X"] = {
56473,
},
["Trousse d'injection de soins"] = {
56476,
},
["Trousse d'injection de mana"] = {
56477,
},
["Fusil de combat blindé"] = {
56479,
},
["Lunettes cuirassées en titane"] = {
56480,
},
["Spectraliseuses de faiblesse"] = {
56481,
},
["Bésicles chargées en titane"] = {
56483,
},
["Lunettes de liquéfaction de visage"] = {
56484,
},
["La Fureur de l'orage"] = {
56485,
},
["Binocles de vision verte"] = {
56486,
},
["Améliorateurs de vue à électroflux"] = {
56487,
},
["Charge thermique globale de sapeur"] = {
56488,
56514,
61765,
},
["Échauffement"] = {
56489,
158849,
173425,
369512,
},
["Chevaucher un jormungar apprivoisé"] = {
56493,
},
["Scintillement de heaume"] = {
56494,
},
["Bague d'impact en titane"] = {
56496,
},
["Anneau garde-terre en titane"] = {
56497,
},
["Anneau des horions en titane"] = {
56498,
},
["Sautoir d'impact en titane"] = {
56499,
},
["Collier garde-terre en titane"] = {
56500,
},
["Collier des horions en titane"] = {
56501,
},
["Engloutissement"] = {
56503,
56504,
154066,
166590,
166618,
167051,
179624,
349637,
},
["Helm Sparkle, Large"] = {
56507,
},
["Activation de la banque de données mobile"] = {
56510,
},
["Towers of Certain Doom: Tower Bunny Smoke Flare Effect"] = {
56511,
},
["Submerged State Aura"] = {
56512,
96725,
},
["Frappe de jormungar"] = {
56513,
},
["Invocation d'un Croisé libéré"] = {
56515,
56516,
},
["Élixir de magesang puissant"] = {
56519,
},
["Bénédiction de puissance"] = {
56520,
79977,
93744,
133535,
165747,
329096,
},
["Bénédiction de sagesse"] = {
56521,
175365,
266502,
},
["Balayage des données"] = {
56523,
},
["Bénédiction des rois"] = {
56525,
58054,
72043,
79968,
165713,
189928,
211283,
237400,
242740,
332083,
351292,
},
["Phase Shift (Iron Colossus Battle)"] = {
56526,
},
["Statistiques majeures"] = {
56529,
},
["Perle enchantée"] = {
56530,
},
["Larme enchantée"] = {
56531,
},
["Temple of Invention Kill Credit"] = {
56532,
},
["Temple of Winter Kill Credit"] = {
56533,
},
["Temple of Life Kill Credit"] = {
56534,
},
["Temple of Order Kill Credit"] = {
56535,
},
["Force Cast Mount Tamed Jormungar"] = {
56537,
},
["Invocation de Jokkum"] = {
56541,
},
["Wretched! IsIn Fog Checker"] = {
56543,
},
["Jokkum Kill Credit"] = {
56545,
},
["Brassards ornés en saronite"] = {
56549,
},
["Espauliers ornés en saronite"] = {
56550,
},
["Sangle ornée en saronite"] = {
56551,
},
["Brodequins ornés en saronite"] = {
56552,
},
["Gantelets ornés en saronite"] = {
56553,
},
["Cuissards ornés en saronite"] = {
56554,
},
["Haubert orné en saronite"] = {
56555,
},
["Bouclier-crâne orné en saronite"] = {
56556,
},
["Forcecast Phase Shift 2: Foote Steppes"] = {
56557,
},
["Invocation d'une machine volante"] = {
56558,
},
["Grognement de signal"] = {
56560,
322777,
},
["Découper un flanchet d'ours"] = {
56562,
},
["Depsawn Frostborn Axemaster"] = {
56563,
},
["Forcecast Summon Frostborn Axemaster"] = {
56564,
},
["Bear Flank Master"] = {
56565,
},
["Création de flanchet d'ours"] = {
56566,
},
["Souffle refroidissant"] = {
56567,
56568,
},
["Bear Flank Fail"] = {
56569,
},
["Harpon à tir rapide"] = {
56570,
56578,
},
["Aura noire"] = {
56572,
},
["Appâter Jorcuttar"] = {
56573,
},
["Orbières glacées de vérivision"] = {
56574,
},
["Construire un démolisseur"] = {
56575,
},
["Œufs de poule sauvage"] = {
56576,
},
["Invocation de flanchet"] = {
56577,
},
["Poison glutineux"] = {
56580,
59108,
},
["See Brann Bronzebeard"] = {
56582,
},
["Toxines combinées"] = {
56583,
56584,
},
["Réserve d'énergie"] = {
56585,
},
["Métamorphose : Bestiole"] = {
56599,
},
["Chevaucher Jokkum"] = {
56606,
},
["Flying Machine Dummy"] = {
56607,
},
["Appelé"] = {
56608,
335477,
},
["Player Cast Jokkum Summon"] = {
56609,
},
["Alliance Controls Factory Phase Shift"] = {
56617,
},
["Horde Controls Factory Phase Shift"] = {
56618,
},
["Flammes bouillonnantes"] = {
56620,
56647,
56657,
405355,
437721,
437733,
453909,
453989,
454318,
454319,
},
["Orbe de tonnerre"] = {
56621,
56622,
},
["Toiles enchevêtrées"] = {
56632,
217952,
217982,
217983,
},
["Tir assuré"] = {
56641,
65867,
77443,
80015,
128957,
131991,
132031,
153677,
177113,
190115,
294572,
295324,
295325,
414634,
},
["Triple entaille"] = {
56643,
56645,
279459,
},
["Puissance fongique"] = {
56648,
},
["Invocation de Veranas et Thorim"] = {
56649,
},
["Player Cast Veranus Summon"] = {
56650,
},
["Flying Machine Jump Trigger"] = {
56652,
},
["Flying Machine Jump Periodic"] = {
56655,
},
["Build Demolisher (Force)"] = {
56659,
},
["Reveal Krolmir"] = {
56660,
},
["Construire un engin de siège"] = {
56661,
61408,
},
["Build Siege Vehicle (Force)"] = {
56662,
61409,
},
["Construire une catapulte"] = {
56663,
},
["Build Catapult (Force)"] = {
56664,
},
["Construire un avion de chasse"] = {
56665,
},
["Build Fighter Jet (Force)"] = {
56666,
},
["Construire un bombardier"] = {
56667,
},
["Build Bomber (Force)"] = {
56668,
},
["Construire un déchiqueteur"] = {
56669,
},
["Build Shredder (Force)"] = {
56670,
},
["Lance de Hodir"] = {
56671,
},
["Player Mount Wyrm"] = {
56672,
},
["Combattre le wyrm"] = {
56673,
60863,
},
["Invocation de Brann Barbe-de-Bronze"] = {
56675,
191561,
226782,
},
["Invocation de Yorg Foudrecœur"] = {
56676,
},
["Repoussoir de Loken"] = {
56677,
},
["Commander un serre-du-ciel argent"] = {
56678,
},
["Appel de Serre-du-ciel argent"] = {
56679,
56922,
},
["Bronzebeard Reunion 1"] = {
56680,
},
["Champion d'argent"] = {
56681,
57819,
},
["Vol de serre-du-ciel argent"] = {
56682,
},
["Saisir un Croisé capturé"] = {
56683,
},
["Déposer le Croisé capturé"] = {
56684,
},
["CSA Dummy Effect 1"] = {
56685,
},
["Rupture temporelle"] = {
56686,
56691,
56693,
},
["Repousser de Thorim"] = {
56688,
},
["Agrippé"] = {
56689,
74633,
259038,
},
["Coup de lance"] = {
56690,
62544,
64588,
66479,
68505,
130515,
153737,
226761,
279461,
294326,
294327,
325240,
361246,
363135,
414943,
453142,
},
["Dents de la mort"] = {
56692,
60864,
},
["Marteau de Thorim"] = {
56695,
62911,
62912,
},
["Loken - Defeat Thorim"] = {
56696,
},
["Invocation de Magni Barbe-de-Bronze"] = {
56697,
199587,
},
["Contrôle de Nergeld"] = {
56699,
},
["Faucille de l'ombre"] = {
56701,
56702,
59103,
59104,
},
["Wyrm Kill Credit"] = {
56703,
},
["Esquiver les griffes"] = {
56704,
},
["Ouvrir les mâchoires de force"] = {
56706,
},
["Aura de l'espoir perdu"] = {
56709,
56710,
61459,
61460,
},
["Canalisation de l'image"] = {
56711,
56713,
},
["Pillage de points de vie"] = {
56715,
59114,
},
["Vents glacials"] = {
56716,
},
["Channel Visual"] = {
56717,
},
["CSA Dummy Effect 2"] = {
56718,
},
["CSA Dummy Effect 3"] = {
56719,
},
["CSA Dummy Effect 4"] = {
56720,
},
["CSA Dummy Effect 5"] = {
56721,
},
["Bronzebeard Reunion 2"] = {
56722,
},
["Bronzebeard Reunion 3"] = {
56723,
},
["Bronzebeard Reunion 4"] = {
56724,
},
["Bronzebeard Reunion 5"] = {
56725,
},
["Toiles nérubiennes"] = {
56726,
},
["Dent d'Arngrim"] = {
56727,
},
["Yeux dans l'obscurité"] = {
56728,
},
["Bond frénétique"] = {
56729,
305966,
},
["Contresort des ténèbres"] = {
56730,
59111,
},
["Disembodied Jormungar Kill Credit"] = {
56731,
},
["Invocation d'Arngrim"] = {
56732,
},
["Forcecast Bronzebeard Reunion"] = {
56734,
},
["Ping Jormungar"] = {
56738,
},
["Power Mushroom Visual"] = {
56740,
},
["Poisonous Mushroom Visual"] = {
56741,
61566,
},
["Bronzebeard Reunion Complete"] = {
56742,
},
["Boire de l'alcool"] = {
56745,
58952,
91292,
},
["Rugissement"] = {
56748,
66736,
140459,
172025,
188832,
226056,
286046,
286056,
286318,
288769,
338366,
374631,
1214669,
1231044,
1231939,
1231940,
1231941,
1231942,
1240905,
1242637,
1264632,
1266759,
1267112,
1311659,
},
["Appel du Fléau"] = {
56749,
},
["Ramasser de la neige"] = {
56750,
},
["Réveiller Snorri"] = {
56752,
},
["Kill Credit, Seething Revenant"] = {
56754,
},
["KC toTarget Master"] = {
56755,
},
["S'endormir debout"] = {
56756,
},
["Random Knut Sleep Spell"] = {
56757,
},
["Knut Sleep Periodic"] = {
56758,
},
["Mordre Knut"] = {
56759,
},
["Trigger Swiftspear Signal"] = {
56760,
},
["Signal Vivelance"] = {
56761,
},
["Chieftain's Totem State"] = {
56762,
},
["Fermeture de la faille"] = {
56763,
333605,
334380,
473028,
},
["Close Rift Periodic"] = {
56764,
},
["Planter le totem du chef"] = {
56765,
},
["Vents gémissants"] = {
56766,
56767,
83066,
83089,
83094,
83566,
329526,
},
["Quest Invis Tier 1"] = {
56768,
56779,
},
["Frénésie rouge"] = {
56769,
},
["Wailing Winds Beam"] = {
56770,
},
["See Invis Tier 1"] = {
56771,
56780,
},
["See Invis Tier 2"] = {
56772,
},
["See Invis Tier 3"] = {
56773,
},
["See Invis Tier 4"] = {
56774,
},
["Vomi, infection"] = {
56781,
},
["Dun Nifflelem Area Aura Master"] = {
56782,
},
["Quest Invis Tier 4"] = {
56783,
},
["Invocation d'un ancêtre perturbé"] = {
56784,
},
["ZP - You're a ...! (NPC) Death Scene, Spawn-in"] = {
56787,
},
["Poser les œufs volés"] = {
56788,
},
["Invocation d'un harpon"] = {
56789,
},
["Création de harpon"] = {
56790,
389030,
},
["Zak's Flying Machine Validate"] = {
56791,
},
["Machine volante de Zak"] = {
56792,
},
["Matriarche glacegueule harnachée"] = {
56795,
},
["Période correcte"] = {
56796,
},
["Incorrect Time Period"] = {
56797,
},
["To Icecrown Airship (A) - Summon Vehicle"] = {
56839,
},
["To Icecrown - Airship (A) - Aura - Approach"] = {
56852,
},
["Invocation d'un véhicule fusée"] = {
56859,
56899,
},
["Trombe"] = {
56861,
56907,
171398,
177460,
183274,
183277,
183290,
183292,
269926,
452221,
},
["Devenir Sabot-Tempête"] = {
56863,
},
["Emerge State"] = {
56864,
},
["To Icecrown - Airship (A) - Aura - Approach Trigger"] = {
56865,
},
["Pilier d'éclair"] = {
56868,
},
["Drop Horn of Elemental Fury"] = {
56890,
56892,
},
["Cor de fureur élémentaire"] = {
56893,
},
["Invocation de la diseuse de bonne aventure de la foire de Sombrelune"] = {
56894,
},
["Frappe de rhinocréos"] = {
56896,
},
["Appel de la tempête"] = {
56897,
134060,
183065,
191761,
262113,
262116,
262184,
289593,
289594,
289595,
371986,
376046,
376097,
376332,
377167,
377183,
381558,
381560,
382622,
382627,
},
["Puissance du marteau de la connaissance"] = {
56900,
},
["Victoire à Joug-d’Hiver"] = {
56902,
},
["To Icecrown - Player (A) - Aura - Dismount"] = {
56904,
},
["To Icecrown - Player - Aura (A) - Dismount Trigger"] = {
56905,
},
["Scion of Storm Beam"] = {
56906,
},
["CSA Dummy Effect Self"] = {
56913,
},
["Rafale pyrotechnique"] = {
56916,
57557,
58903,
58907,
},
["To Icecrown Airship - Teleport to Airship (A)"] = {
56917,
},
["To Icecrown - Aura - Approach Response"] = {
56918,
},
["To Icecrown - Aura - Dismount Response"] = {
56921,
},
["Cancel Command Argent Skytalon"] = {
56923,
},
["Vrilles de givre"] = {
56925,
},
["Thorim Story Kill Credit"] = {
56940,
},
["Témoigner de la rétribution"] = {
56941,
},
["Glyphe de l’épaulard"] = {
56948,
},
["Glyphe des astres"] = {
56965,
114301,
},
["Glyphe du destrier lumineux"] = {
57032,
89401,
126666,
},
["Despawn Signal to Hemet"] = {
57042,
},
["Hyldsmeet Force Reaction"] = {
57048,
},
["Forcecast Summon Battle Eagle"] = {
57049,
},
["Mini"] = {
57055,
},
["Dissuasion de Torvald"] = {
57057,
},
["Attraction arcanique"] = {
57063,
385351,
385353,
},
["Landmine Knockback Achievement"] = {
57064,
},
["Cosmetic - Fire Beam Mammoth"] = {
57068,
},
["Cosmetic - Fire Beam Snake"] = {
57071,
},
["Cosmetic - Fire Beam Elemental"] = {
57072,
},
["Salve d'éclairs de venin"] = {
57088,
136587,
147713,
},
["Toile pernicieuse"] = {
57089,
},
["Revivifier"] = {
57090,
228171,
},
["Landmine Knockback Achievement Aura"] = {
57099,
},
["Bouclier de flammes"] = {
57108,
75563,
75926,
99687,
99691,
100060,
131666,
209109,
209592,
395610,
397387,
470643,
},
["Spirale pernicieuse"] = {
57118,
},
["Explosion de vie"] = {
57143,
},
["Glyphe du geist"] = {
57209,
58640,
},
["Glyphe d’immonde ménagerie"] = {
57224,
58642,
},
["Remove Mushroom Power"] = {
57283,
},
["Yeux démolis"] = {
57290,
},
["Point"] = {
57305,
66735,
187469,
},
["Suite de Seigneurs"] = {
57310,
57311,
57312,
57313,
57314,
57315,
57316,
57317,
},
["Trigger Test"] = {
57323,
209108,
},
["Cor de l’hiver"] = {
57330,
165762,
224678,
362079,
1229709,
1230243,
},
["Carte de Sombrelune : Grandeur"] = {
57345,
},
["Porte un LG-AG"] = {
57348,
296054,
},
["Larguer le LG-AG"] = {
57349,
},
["Barrière illusoire"] = {
57350,
},
["Berserker !"] = {
57351,
60196,
},
["Carte de Sombrelune : Mort"] = {
57352,
60203,
},
["Bonus à l'expérience Héritage +10%"] = {
57353,
},
["Mines"] = {
57375,
},
["Condamnation"] = {
57377,
312122,
},
["Porte des mines gonflables"] = {
57378,
},
["Larguer les mines gonflables"] = {
57379,
},
["Douleur inflexible"] = {
57381,
},
["Canon d'Argent"] = {
57382,
57385,
},
["Attaque du canon d'Argent"] = {
57383,
57387,
57542,
},
["Bulle de 55 m"] = {
57384,
},
["Bouchée de bestiole"] = {
57388,
},
["Coup désespéré"] = {
57395,
},
["Festin de poisson"] = {
57397,
57423,
57426,
},
["Transparent"] = {
57400,
},
["Proto-drake njorndar"] = {
57401,
},
["Proto-drake de Jotunheim"] = {
57402,
},
["Hors de Jotunheim !"] = {
57404,
57611,
},
["Chasse d'eau"] = {
57405,
},
["Nuage d'orage"] = {
57408,
57411,
62797,
65123,
65133,
83003,
83004,
92310,
136419,
136420,
136421,
136425,
137657,
137669,
},
["Dernière ligne - échec"] = {
57409,
},
["Last Line Success"] = {
57410,
},
["Bombe de la rétribution"] = {
57412,
57414,
},
["Rêve agité"] = {
57413,
},
["La rétribution"] = {
57415,
},
["Insensible à l'hébétement"] = {
57416,
},
["To Icecrown Airship - Teleport to Airship (H)"] = {
57417,
},
["To Icecrown Airship (H) - Summon Vehicle"] = {
57418,
},
["To Icecrown - Player (H) - Aura - Dismount"] = {
57419,
},
["Icecrown - Player - Aura (H) - Dismount Trigger"] = {
57420,
},
["Ragoût nordique"] = {
57421,
57582,
},
["To Icecrown - Airship (H) - Aura - Approach Trigger"] = {
57422,
},
["To Icecrown - Airship (H) - Aura - Approach"] = {
57424,
},
["Transmutation : diamant flambeciel"] = {
57425,
},
["Transmutation : diamant siègeterre"] = {
57427,
},
["Invocation d'un champ statique"] = {
57431,
},
["Impulsion arcanique"] = {
57432,
260364,
260369,
277500,
423607,
1241462,
1243460,
1295977,
},
["Hareng frit piquant"] = {
57433,
},
["Steak de ver rhinolicieux"] = {
57434,
},
["Bouchées de bestiole"] = {
57435,
},
["Rhinocéros sain"] = {
57436,
},
["Lutjan extrême"] = {
57437,
},
["Steak de worg noirci"] = {
57438,
},
["Steak de seiche"] = {
57439,
},
["Friandises de mammouth épicées"] = {
57440,
},
["Aileron-de-dragon noirci"] = {
57441,
},
["Filet d'aileron-de-dragon"] = {
57442,
},
["En-cas du pisteur"] = {
57443,
},
["Summon Main Mammoth Meat"] = {
57444,
},
["Cosmetic - Spike State"] = {
57446,
},
["Morsure de givre"] = {
57455,
68246,
72004,
72120,
136922,
136937,
136990,
137575,
198120,
198121,
201957,
220107,
227592,
378756,
378760,
395797,
470208,
1248825,
1263716,
1265400,
1265402,
},
["Morsure-de-givre"] = {
57456,
61572,
},
["Orage arcanique"] = {
57459,
57473,
61693,
61694,
77896,
77908,
89160,
89161,
139594,
139596,
139607,
139609,
139620,
139624,
139625,
},
["To Icecrown Airship - Player - Aura - Teleport to Dalaran"] = {
57460,
},
["To Icecrown Airship - Player - Aura - Teleport to Dalaran Trigger"] = {
57461,
},
["Sapper Charge Periodic"] = {
57462,
},
["Chahuter"] = {
57468,
},
["Vile Like Fire!: Spread the Fire"] = {
57469,
},
["Sapper Charge Trigger"] = {
57471,
},
["To Icecrown - Frost Wyrm - Attack"] = {
57474,
},
["To Icecrown - Frost Wyrm - Summon"] = {
57476,
},
["To Icecrown - Frost Wyrm - Attack Aura"] = {
57478,
},
["To Icecrown - Frost Wyrm - Attack Aura Trigger"] = {
57479,
},
["Rayon cinétique"] = {
57480,
},
["Grain"] = {
57481,
57486,
57487,
57488,
181689,
182552,
182560,
217278,
382171,
383944,
383951,
},
["La bombe nue"] = {
57489,
},
["« Chut ! » du bibliothécaire"] = {
57490,
},
["Tsunami de flammes"] = {
57491,
60241,
76430,
},
["Aura de dégâts de Tsunami de flammes"] = {
57492,
76431,
},
["Visuel de Tsunami de flammes"] = {
57494,
},
["Insanité"] = {
57496,
57508,
57509,
57510,
57511,
57512,
82812,
95809,
139381,
139382,
188541,
190669,
194251,
312678,
397527,
466821,
472320,
472440,
472443,
472507,
472518,
472713,
472766,
},
["To Icecrown Airship - Frost Wyrm - Waiting to Summon - Aura"] = {
57498,
},
["Summon Twisted Visage (Phase 1)"] = {
57500,
},
["Summon Twisted Visage (Phase 2)"] = {
57501,
},
["Summon Twisted Visage (Phase 3)"] = {
57502,
},
["Summon Twisted Visage (Phase 4)"] = {
57503,
},
["Summon Twisted Visage (Phase 5)"] = {
57504,
},
["Summon Twisted Visage Spawn"] = {
57506,
59982,
},
["Summon Twisted Visage Spawn Effect"] = {
57507,
},
["Réveil d'un rêve agité"] = {
57515,
57517,
},
["Zombie décharné soigneur"] = {
57523,
},
["Metanoïa"] = {
57524,
},
["To Icecrown - Frost Wyrm - Retreat Aura"] = {
57525,
},
["Lurch! Immunity Effect"] = {
57526,
},
["To Icecrown - Frost Wyrm - Retreat Aura Trigger"] = {
57527,
},
["Nightmare Figment Mirror Image"] = {
57528,
},
["Nightmare Figment Mirror Image Forcecast"] = {
57530,
},
["Œil d'Achérus"] = {
57532,
},
["Éclair de siège"] = {
57533,
383745,
383956,
},
["Portail : Reflet-de-lune"] = {
57535,
},
["Forcecast Portal: Moonglade"] = {
57536,
},
["Essence disjointe"] = {
57537,
71906,
},
["Changer l'insanité"] = {
57538,
},
["Effet de Portail : Retour de Reflet-de-lune"] = {
57539,
},
["Portail : Retour de Reflet-de-lune"] = {
57541,
},
["Cosmetic - SpecialUnarmed"] = {
57543,
370716,
},
["Renvoi du mal supérieur"] = {
57546,
},
["Toucher des Val'kyr"] = {
57547,
57548,
67892,
},
["Tirion Aggro"] = {
57549,
57550,
},
["Twisted Visage Visual Passive"] = {
57551,
},
["Cosmetic - Channel Omni (Cast)"] = {
57552,
},
["Échapper à Voltarus"] = {
57553,
},
["To Icecrown Airship - Teleport to Airship (A) Force Player to Cast"] = {
57554,
},
["Twisted Visage Death Visual"] = {
57555,
},
["To Icecrown Airship - Teleport to Airship (H) Force Player to Cast"] = {
57556,
},
["Effacer toute insanité"] = {
57558,
},
["Aura de Cyclone"] = {
57560,
},
["Insanity Channel Visual"] = {
57561,
},
["Argent Vanguard Chapter II"] = {
57569,
},
["Souffle d'ombre"] = {
57570,
59126,
80213,
92173,
95536,
109667,
109669,
109673,
122752,
},
["Frappe de lave"] = {
57571,
57572,
57578,
57591,
57697,
74852,
74906,
76134,
76135,
76156,
76385,
80601,
81884,
82536,
98276,
98489,
98491,
126934,
155909,
155963,
},
["Mitrailleur du canon d'Argent"] = {
57573,
},
["Tour détruite"] = {
57575,
59136,
},
["Imprégnation de foudre"] = {
57580,
381935,
469956,
},
["Icecrown Airship - H - Attack - 03 Cannon Fire"] = {
57583,
},
["Réparation du bâtiment"] = {
57586,
57592,
},
["Vol d'arme à distance"] = {
57587,
57590,
},
["Aura de fleur de rubis"] = {
57588,
},
["Copy Ranged Weapon"] = {
57593,
57594,
},
["Mutilation !"] = {
57596,
322775,
357860,
},
["Invocation des larmes de Dahlia"] = {
57597,
},
["Cyclone Aura 2"] = {
57598,
58964,
},
["Alimenter le noyau"] = {
57608,
},
["Invocation d'une Terreur d'eau"] = {
57612,
},
["Icecrown Airship - N - Attack - Target Smoking Aura"] = {
57613,
},
["Possession d'une terreur d'eau"] = {
57615,
},
["Poison pointeglace"] = {
57617,
},
["Transfert crépusculaire"] = {
57620,
57874,
61187,
61190,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire"] = {
57625,
},
["Portal Visual"] = {
57630,
57872,
79754,
82847,
161007,
189637,
189668,
190813,
202178,
232277,
232744,
233165,
235390,
235448,
246447,
446146,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire - Evens"] = {
57632,
},
["Magma"] = {
57634,
81114,
81118,
97151,
98472,
99907,
101619,
101819,
108773,
152343,
1239177,
1241095,
1241096,
1241098,
1241099,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire - Odds"] = {
57637,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire - All"] = {
57638,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire - Random"] = {
57639,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire - Single (AoE)"] = {
57642,
},
["Création d'une pomme croquante de Dalaran"] = {
57651,
},
["Bol de pommes de Dalaran"] = {
57653,
},
["Effet de Portail : Reflet-de-lune"] = {
57654,
},
["Totem de courroux"] = {
57658,
63283,
204330,
208963,
208964,
460697,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire - Single Start A"] = {
57659,
},
["The Art of Being a Water Terror: Mod Health Regen %"] = {
57664,
},
["Requinquage"] = {
57669,
178654,
},
["Forcecast Portal: Return from Moonglade"] = {
57670,
},
["The Art of Being a Water Terror: Quest Complete Script Effect"] = {
57671,
},
["Rune-destin d'intention nocive"] = {
57672,
},
["Argent Vanguard Chapter I"] = {
57673,
},
["Argent Vanguard Chapter III"] = {
57674,
},
["Argent Vanguard Chapter IV"] = {
57675,
},
["Emerald Acorn Effect"] = {
57678,
},
["Breath of Alexstrasza Effect"] = {
57679,
},
["Forcecast Breath of Alexstrasza"] = {
57680,
},
["Breath of Alexstrasza Flowers"] = {
57681,
},
["Chapter III Periodic Trigger"] = {
57682,
},
["Pain de viande aux champignons infusés"] = {
57686,
},
["Teleportation Portal Visual"] = {
57687,
},
["Colère focalisée"] = {
57688,
57689,
104543,
},
["Encre du chasseur"] = {
57703,
},
["Encre du lion"] = {
57704,
},
["Encre aubétoile"] = {
57706,
},
["Encre jadefeu"] = {
57707,
},
["Encre royale"] = {
57708,
},
["Encre céleste"] = {
57709,
},
["Encre embrasée"] = {
57710,
},
["Encre chatoyante"] = {
57711,
},
["Encre du ciel"] = {
57712,
},
["Encre éthérée"] = {
57713,
},
["Encre flamme-noire"] = {
57714,
},
["Encre marine"] = {
57715,
},
["Encre tombeneige"] = {
57716,
},
["Harpoon Loot Sparkles"] = {
57718,
},
["Rassasié"] = {
57724,
109891,
192423,
299863,
336650,
375330,
},
["Icecrown Airship - A - Attack - Alert Aura"] = {
57726,
},
["Rune-destin du pied-léger"] = {
57727,
},
["Plateau de vin et de fromages"] = {
57729,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire"] = {
57730,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire - All"] = {
57732,
},
["Rage draconique"] = {
57733,
58942,
375087,
375088,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire - Random"] = {
57734,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire - Odds"] = {
57735,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire - Evens"] = {
57736,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire - Single (AoE)"] = {
57737,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire - Single Start A"] = {
57738,
},
["Icecrown Airship - H - Attack - Alert Aura"] = {
57739,
},
["Fureur vengeresse"] = {
57742,
1231506,
},
["Invocation d'A'dal"] = {
57746,
},
["Invocation de l'esprit de Bridenbrad"] = {
57747,
},
["Flame Orb Periodic"] = {
57750,
58937,
},
["Invocation d'un orbe enflammé périodique"] = {
57752,
},
["Invocation d'un orbe de flammes"] = {
57753,
},
["Lancer héroïque"] = {
57755,
134967,
174529,
187895,
191523,
267801,
311696,
457977,
1225018,
},
["Lâcher de marteau"] = {
57759,
232207,
},
["Panier de hot-dogs à la moutarde"] = {
57760,
},
["Hover (Anim Override)"] = {
57764,
},
["Ragoût de légumes"] = {
57768,
},
["Rayon de Lumière"] = {
57772,
114382,
286147,
334360,
},
["Invocation d'un lapin de lumière"] = {
57773,
},
["Invocation de M'ori"] = {
57782,
},
["Invocation de K'uri"] = {
57786,
},
["Forcecast Bridenbrad Ascension"] = {
57787,
},
["Canalisation crépusculaire"] = {
57797,
},
["Icecrown Airship - N - Attack - Target Knockback Pulse"] = {
57800,
},
["Commande de l'activation du cristal"] = {
57804,
},
["Asperger d'eau bénite"] = {
57806,
},
["Ame du Croisé libérée"] = {
57808,
},
["Vrykul Drakerider Death"] = {
57809,
},
["Icecrown Airship - N - Attack - Target Fire Aura"] = {
57816,
},
["A un tabard"] = {
57818,
},
["Champion d'ébène"] = {
57820,
},
["Champion du Kirin Tor"] = {
57821,
138636,
},
["Champion du Repos du ver"] = {
57822,
},
["Icecrown Airship - N - Attack - Cannoneer - Work on Cannon"] = {
57824,
},
["Icecrown Airship - H - Attack - Forward Cannon Fire"] = {
57828,
},
["Don du Crépuscule"] = {
57835,
58766,
},
["Summoning Channel"] = {
57836,
},
["Transformation de la succube"] = {
57837,
},
["Force Cast Summon Skeletal Constructor"] = {
57838,
},
["Invocation d'un constructeur squelette"] = {
57839,
},
["Gardien de feu alimenté par le mojo"] = {
57843,
},
["Palourde des eaux sombres"] = {
57844,
},
["Icecrown Airship - A - Attack - Cannon Ball Drop"] = {
57848,
},
["Détruire l'autel"] = {
57852,
},
["Bâton du maître invocateur"] = {
57853,
},
["Téléportation vers les salles de Foudre"] = {
57859,
57860,
},
["Rugissement de Rhunok"] = {
57861,
},
["Glyphe de stature réduite"] = {
57870,
58301,
},
["Icecrown Airship - H - Attack - 02 Cannon Fire at Shield"] = {
57871,
},
["Effet de Bondir"] = {
57883,
},
["Through the Eye: Kill Credit to Master"] = {
57884,
},
["Through the Eye: Summon Image of a Shadow Cultist"] = {
57885,
},
["Defense System Spawn Effect"] = {
57886,
},
["Defense System Visual"] = {
57887,
},
["Through the Eye: Eye of the Lich King Gossip Force Cast"] = {
57888,
},
["Utilisation de l'œil du roi-liche"] = {
57889,
},
["Through the Eye: Summon Image of Vardmadra"] = {
57891,
},
["Stature réduite"] = {
57894,
58188,
},
["Dummy Gate"] = {
57895,
},
["Portail : vallée des Échos"] = {
57896,
57897,
},
["Portail vers la vallée des Échos"] = {
57899,
},
["Gift of the Naaru Visual"] = {
57901,
163439,
},
["Cor de guerre d'Achérus"] = {
57906,
},
["Tacher l'étoffe"] = {
57908,
},
["Invocation d'une goule"] = {
57913,
70617,
101198,
101200,
245067,
245168,
},
["Create Cloth AICast"] = {
57914,
},
["Création d'étoffe"] = {
57915,
},
["Fusée guidée"] = {
57922,
93480,
93482,
},
["Harmoniser le marteau de la connaissance"] = {
57923,
57939,
},
["Ghost Visual"] = {
57932,
91218,
154755,
165094,
},
["Ficelles du métier"] = {
57934,
59628,
70804,
212059,
212155,
221630,
1224098,
},
["Tourment crépusculaire"] = {
57935,
57938,
57948,
57988,
58835,
58853,
},
["Essence de Joug-d'hiver"] = {
57940,
58045,
},
["Dégâts augmentés 1"] = {
57943,
},
["Dégâts augmentés 3"] = {
57944,
},
["Icecrown Airship - A - Attack - 03 Cannon Fire"] = {
57945,
},
["Frisson"] = {
57949,
57951,
57952,
59978,
59979,
},
["Icecrown Airship - N - Attack - 03b Cannon Explosion"] = {
57953,
},
["Glyphe de feu des cieux"] = {
57954,
58316,
},
["Placer l'orbe du regard de la mort"] = {
57957,
},
["Anomalies planaires"] = {
57959,
57963,
},
["Icecrown Airship - A - Attack - 01 Target Check"] = {
57962,
},
["Planar Anomaly Aggro"] = {
57971,
},
["Explosion planaire"] = {
57976,
},
["Glyphe de vengeance ailée"] = {
57979,
58312,
},
["Chaînes main gauche"] = {
57980,
329760,
},
["Chaînes main droite"] = {
57983,
329761,
},
["Glyphe d'entraves des morts-vivants"] = {
57986,
58320,
},
["Mort de l'ombrefiel"] = {
57989,
},
["Cisaille de vent"] = {
57994,
77334,
83005,
95038,
128136,
173090,
262074,
290439,
420320,
},
["Portal Periodic"] = {
58008,
201901,
},
["Canalisation de portail"] = {
58012,
187028,
187029,
202268,
299303,
1241576,
1268963,
},
["Planter la Bannière bénie"] = {
58013,
},
["Scourge Package Visual"] = {
58016,
58020,
58022,
58023,
69703,
443887,
},
["Icecrown Airship - A - Attack - 02 Cannon Shield Fire"] = {
58021,
},
["Icecrown Airship - A - Attack - 02b Cannon Explosion, Shield"] = {
58024,
},
["Bénédiction de la Croisade"] = {
58026,
60597,
},
["Invocation d'un dragonnet du Crépuscule"] = {
58035,
},
["Corde de vil geist"] = {
58036,
},
["Contrôle du traqueur agile"] = {
58037,
},
["Détruire le sceau de la porte"] = {
58040,
202708,
},
["Scintillement du trésor"] = {
58042,
},
["Dummy Nuke"] = {
58044,
61215,
87235,
96336,
137745,
166234,
167810,
172498,
172499,
173507,
174394,
179631,
179756,
184714,
187197,
226947,
242018,
243599,
251336,
},
["Summon Crew"] = {
58046,
},
["Invocation d'un maçon"] = {
58047,
58048,
58049,
58050,
},
["Invocation d'un paquet du Fléau"] = {
58051,
69690,
},
["Invocation d'un écuyer"] = {
58052,
},
["Forcecast Summon Rocket (Alliance)"] = {
58061,
},
["Forcecast Summon Rocket (Horde)"] = {
58062,
},
["Despawn Crew"] = {
58064,
},
["Soupe de palourdes de Dalaran"] = {
58065,
},
["Amulette en jade de sang"] = {
58069,
},
["Cercle d'invocation"] = {
58071,
58072,
},
["Figurine luminescente en ivoire"] = {
58073,
},
["Broche du soleil pernicieux"] = {
58074,
},
["Figurine complexe en os"] = {
58075,
},
["Relique de l'armure éclatante"] = {
58076,
},
["Bibelot du soleil changeant"] = {
58077,
},
["Ruse de Kilrogg"] = {
58081,
},
["Eye of Kilrogg (DND)"] = {
58083,
},
["Victoire de la Flèche des Croisés"] = {
58084,
},
["Fonte des éclats dentelés"] = {
58085,
},
["Glyphe de puits des âmes"] = {
58094,
58341,
},
["Glyphe de blessure hémorragique"] = {
58099,
58345,
},
["Chaîne de geist"] = {
58103,
},
["Glyphe de puissance de la victoire"] = {
58104,
58347,
},
["Puissance d'Obscuron"] = {
58105,
},
["Forcecast: Control Lithe Stalker"] = {
58106,
},
["Chaîne de Suture"] = {
58108,
},
["Crates Kill Credit"] = {
58109,
},
["Threat Pulse"] = {
58110,
58111,
58113,
58114,
},
["Icecrown Airship - H - Attack - 01 Target Check"] = {
58112,
},
["Superbe collier en calcédoine"] = {
58115,
},
["Force Reaction: Scourge"] = {
58117,
},
["Vengeance de Sutures"] = {
58118,
},
["Geist Control End"] = {
58119,
},
["Geist Control Start"] = {
58120,
},
["Invocation de l'image miroir du personnage"] = {
58122,
},
["Despawn Player Mirror"] = {
58123,
},
["Mal'Ganis Kill Credit"] = {
58124,
},
["Calligraphie de grande discipline"] = {
58126,
},
["Calligraphie de la givrelame"] = {
58128,
},
["Calligraphie des rois"] = {
58129,
},
["Glyphe du loup spectral"] = {
58135,
58332,
},
["Phase de la Charognerie"] = {
58139,
},
["Collier en citrine cristalline"] = {
58141,
},
["Amulette en calcédoine cristalline"] = {
58142,
},
["Anneau ombreterre"] = {
58143,
},
["Anneau de jade de tueur"] = {
58144,
},
["Bague du garde de pierre"] = {
58145,
},
["Anneau de pouvoir de l'ombre"] = {
58146,
},
["Anneau de puissance terrestre"] = {
58147,
},
["Anneau des ombres écarlates"] = {
58148,
},
["Bague brûlevent"] = {
58149,
},
["Anneau des larmes nordiques"] = {
58150,
},
["Traqueur agile soumis"] = {
58151,
},
["Lumière impie"] = {
58153,
},
["Marteau de l'injustice"] = {
58154,
},
["Grâce de Solarian"] = {
58157,
},
["Le caméléon d’Ursol"] = {
58158,
},
["Palourde jaggale"] = {
58160,
},
["Palourde à large bouche"] = {
58165,
},
["Wintergrasp PvP Drop - 5 Stack"] = {
58167,
},
["Palourde à coquille épaisse"] = {
58168,
},
["Wintergrasp PvP Drop - 6 Stack"] = {
58169,
},
["Petite palourde spiralée"] = {
58172,
},
["Wintergrasp PvP Drop - 7 Stack"] = {
58174,
},
["Wintergrasp PvP Drop - 8 Stack"] = {
58175,
},
["Wintergrasp PvP Drop - 9 Stack"] = {
58176,
},
["Wintergrasp PvP Drop - 10 Stack"] = {
58177,
},
["CSA Dummy Effect (25 yards)"] = {
58178,
},
["Frostworg Kill Credit 02"] = {
58183,
},
["Frost Giant Kill Credit 02"] = {
58184,
},
["Puissance redirigée"] = {
58187,
58270,
},
["Geist Return Kill Credit"] = {
58190,
},
["Création des couleurs de maître des traditions"] = {
58194,
},
["Malykriss Icy Lookout Pulse"] = {
58195,
},
["Malykriss Altar of Sacrifice Pulse"] = {
58196,
},
["Malykriss Runeworks Pulse"] = {
58197,
},
["Malykriss Blood Forge Pulse"] = {
58198,
},
["Chaîne de fer"] = {
58203,
},
["LK Intro VO"] = {
58204,
58205,
},
["Scourge Bomb Dragging Aura"] = {
58206,
},
["Lich King VO Blocker"] = {
58207,
},
["LichKingDK001"] = {
58208,
},
["LichKingDK002"] = {
58209,
},
["LichKingDK003"] = {
58210,
},
["LichKingDK004"] = {
58211,
},
["LichKingDK005"] = {
58212,
},
["LichKingDK006"] = {
58213,
},
["LichKingDK007"] = {
58214,
},
["LichKingDK008"] = {
58215,
},
["LichKingDK009"] = {
58216,
},
["LichKingDK010"] = {
58217,
},
["LichKingDK011"] = {
58218,
},
["LichKingDK012"] = {
58219,
},
["LichKingDK013"] = {
58220,
},
["LichKingDK014"] = {
58221,
},
["LichKingDK015"] = {
58222,
},
["LichKingDK016"] = {
58223,
},
["Créer le tabard de l'explorateur"] = {
58224,
},
["Scourge Bomb Trigger"] = {
58225,
},
["Scourge Bomb Aura"] = {
58226,
},
["Création du tabard de la force brute"] = {
58230,
},
["Abomination explosive"] = {
58231,
},
["Vengeance ailée"] = {
58244,
},
["Feu des cieux"] = {
58247,
115995,
},
["Loup spectral"] = {
58261,
92232,
160942,
173883,
173891,
174572,
},
["Magie absorbée"] = {
58268,
},
["Forme de pierre peau-de-glace"] = {
58269,
},
["Puits des âmes"] = {
58275,
68820,
68853,
68854,
68863,
158798,
182149,
195092,
206507,
206939,
208536,
208803,
227719,
296956,
296961,
1250543,
1250544,
1250545,
1250969,
1250980,
1251600,
},
["Puissance de la victoire"] = {
58281,
},
["Explosion de gargouille"] = {
58285,
186068,
},
["Glyphe du caméléon d'Ursol"] = {
58287,
},
["Perturbation du bouclier"] = {
58291,
},
["Icecrown Airship - H - Shield Caster Aura"] = {
58292,
},
["Flight - To Icecrown Airship (A) - Force Cast - Summon Vehicle"] = {
58349,
},
["To Icecrown Airship (N) - Force Response - Salute (1. Target)"] = {
58350,
},
["Flight - To Icecrown Airship (H) - Force Cast - Summon Vehicle"] = {
58352,
},
["Chapitre V"] = {
58354,
},
["Banshee's Revenge: Summon Lady Nightswood"] = {
58359,
},
["Tué récemment"] = {
58371,
},
["Pat's Glyph Eraser"] = {
58401,
},
["Patchwerk Credit"] = {
58416,
},
["Portail vers Orgrimmar"] = {
58418,
58419,
59064,
60900,
60901,
60904,
332477,
349553,
370494,
393379,
1279697,
1282338,
},
["Portail vers Hurlevent"] = {
58420,
58421,
59065,
60898,
332489,
370479,
393380,
412891,
433013,
467278,
467279,
},
["Frappes implacables"] = {
58423,
98440,
1265787,
1265794,
1265795,
},
["Outrance meurtrière"] = {
58426,
58427,
},
["Shandaral Visual State"] = {
58429,
},
["Brune tombeneige"] = {
58441,
},
["Bière ambrée légère"] = {
58442,
58443,
},
["Bière brune dent-de-worg"] = {
58444,
58445,
},
["Bière drakefeu pimentée"] = {
58446,
58447,
58454,
},
["Festin gigantesque"] = {
58465,
58466,
58527,
},
["Plus que bien nourri"] = {
58468,
},
["Renforcement arcanique"] = {
58469,
220094,
263941,
276741,
290532,
290579,
298375,
382554,
382558,
382591,
474407,
1254550,
1286727,
},
["Transfert tactique"] = {
58470,
69584,
},
["Parchemin d'Agilité"] = {
58472,
},
["Parchemin d'Agilité II"] = {
58473,
},
["Petit festin"] = {
58474,
58475,
58528,
},
["Parchemin d'Agilité III"] = {
58476,
},
["Parchemin d'Agilité IV"] = {
58478,
},
["Presque bien nourri"] = {
58479,
},
["Parchemin d'Agilité V"] = {
58480,
},
["Parchemin d'Agilité VI"] = {
58481,
},
["Parchemin d'Agilité VII"] = {
58482,
},
["Parchemin d'Agilité VIII"] = {
58483,
},
["Parchemin de Force"] = {
58484,
},
["Parchemin de Force II"] = {
58485,
},
["Parchemin de Force III"] = {
58486,
},
["Parchemin de Force IV"] = {
58487,
},
["Parchemin de Force V"] = {
58488,
},
["Parchemin de Force VI"] = {
58489,
},
["Parchemin de Force VII"] = {
58490,
},
["Parchemin de Force VIII"] = {
58491,
},
["Anneau sauvage en titane"] = {
58492,
},
["Punk !"] = {
58493,
69285,
},
["Wintergrasp Defeat"] = {
58494,
},
["Triste"] = {
58496,
125036,
125258,
226032,
},
["Battre le tambour de Heb'Jin"] = {
58498,
},
["Heureux"] = {
58499,
438543,
439953,
},
["En colère"] = {
58500,
118429,
118433,
123936,
131910,
156720,
160248,
241708,
1217803,
1235790,
},
["Flacon de botte en fer"] = {
58501,
},
["Apeuré"] = {
58502,
120065,
123181,
123263,
218958,
276948,
294931,
294933,
},
["Frappe agonisante"] = {
58504,
},
["Bague sauvage en titane"] = {
58507,
},
["Balayage latéral"] = {
58508,
271886,
},
["Rotten Apple Toss"] = {
58509,
},
["Impédance magique"] = {
58510,
},
["Odeur de pomme pourrie"] = {
58511,
},
["Délicieux petit four"] = {
58512,
},
["Rotten Banana Toss"] = {
58513,
},
["Odeur de banane pourrie"] = {
58514,
},
["Ahn'kahet Brazier Kill Credit"] = {
58518,
},
["Mammouth de la semaine dernière"] = {
58521,
},
["Ahn'kahet Brazier Effect"] = {
58522,
},
["Palourdes avariées"] = {
58523,
194983,
195040,
},
["Contrôle du gardien de l'Eidolon"] = {
58524,
},
["Hareng hanté"] = {
58525,
},
["Liens azur"] = {
58526,
},
["Retour à Hurlevent"] = {
58530,
58533,
},
["Congélation"] = {
58534,
60511,
61224,
70380,
70381,
73986,
79130,
79465,
81429,
82107,
82140,
88000,
162614,
176278,
247680,
247683,
247684,
247685,
336977,
341936,
341937,
354629,
354631,
354635,
354638,
354639,
361158,
372517,
373022,
373593,
373933,
374401,
389203,
389492,
389587,
389762,
390258,
390322,
391026,
391035,
391068,
391446,
397912,
458741,
1235682,
1255497,
1285475,
1285777,
1287413,
1303635,
},
["Cadavre de guetteur"] = {
58539,
},
["Prison de l'Eidolon"] = {
58540,
},
["Bond phasique"] = {
58541,
},
["Déphasage"] = {
58543,
},
["Marqueur de l'œuf"] = {
58547,
},
["Ethérien"] = {
58548,
163671,
265591,
284311,
},
["Retour à Orgrimmar"] = {
58551,
58552,
60699,
},
["Honorable"] = {
58553,
170493,
},
["Lok-Regar"] = {
58554,
},
["Grand honneur"] = {
58555,
},
["Plus grand honneur"] = {
58556,
},
["Le plus grand honneur"] = {
58557,
},
["Lok-Narash !"] = {
58558,
460558,
},
["Lok'tar"] = {
58559,
},
["Lok'tar ogar !"] = {
58560,
},
["Briser la fierté"] = {
58561,
},
["Nourrir un chien pestiféré affamé"] = {
58562,
},
["Assassiner un guetteur sans repos"] = {
58563,
},
["Feed Hungering Plaguehound Credit"] = {
58564,
},
["Tome mystique"] = {
58565,
},
["Force Cast Summon Burning Skeleton"] = {
58566,
},
["Squelette ardent"] = {
58569,
},
["Magie extraite"] = {
58592,
},
["Skeleton Check"] = {
58593,
},
["Skeleton Check Master"] = {
58594,
},
["Explosion d'abomination"] = {
58596,
},
["Abom Credit"] = {
58599,
},
["Espace aérien non autorisé"] = {
58600,
83100,
91604,
},
["Enlever les auras de vol"] = {
58601,
},
["Trigger Abom Credit to Master"] = {
58602,
},
["Drake du Néant brutal"] = {
58615,
},
["Glyphe de chaînes de glace"] = {
58621,
},
["Téléportation au lac Joug-d'hiver"] = {
58622,
58632,
58633,
58681,
59096,
},
["Régénération corrompue"] = {
58624,
},
["Torche d'Olakin"] = {
58641,
},
["Summon Void Sentry Ball"] = {
58650,
},
["Bannir un cristal du Fléau"] = {
58658,
},
["Banish Scourge Crystal Trigger"] = {
58662,
},
["Shade Control End"] = {
58664,
},
["Forcecast: Control Eidolon Watcher"] = {
58665,
},
["Malédiction tellurique"] = {
58667,
},
["Transformation de Cyanigosa"] = {
58668,
},
["Feed Hungering Plaguehound Credit Trigger"] = {
58674,
},
["Éclats de pierre"] = {
58678,
58689,
58692,
58695,
58696,
58941,
60883,
60884,
86771,
334893,
385657,
388817,
393306,
397217,
458672,
458673,
},
["Hatch Eggs Effect"] = {
58685,
59190,
},
["Énergie incontrôlable"] = {
58688,
59281,
229571,
232687,
382630,
383685,
383687,
},
["Griffon squelette de l'Assaut possédé"] = {
58698,
},
["Geist"] = {
58707,
219157,
219158,
219160,
},
["Shield Visual"] = {
58712,
94588,
198138,
},
["Immonde ménagerie"] = {
58723,
},
["Immunité spirituelle"] = {
58729,
95332,
},
["Permanent Feign Death (Freeze Jumpend)"] = {
58768,
},
["Vraiment génial"] = {
58783,
},
["Permanent Feign Death (Drowned Anim)"] = {
58806,
},
["Ghoul Aura"] = {
58812,
},
["Orphelin présent"] = {
58818,
},
["Invocation du dragonnet du Crépuscule de Sartharion"] = {
58826,
},
["Inherit Master's Threat List"] = {
58838,
},
["Destroy Platform Channel"] = {
58842,
},
["Malédiction de la chair distordue"] = {
58845,
},
["Green Cultist Beam"] = {
58847,
},
["Réanimer le croisé Olakin"] = {
58856,
},
["Icecrown Airship - A - Shield Caster Aura"] = {
58860,
},
["Phase Shift 2: Malykriss"] = {
58863,
},
["Phase Shift 1: Malykriss"] = {
58865,
},
["Phase Shift 2: Icecrown Citadel"] = {
58866,
},
["Bond spirituel"] = {
58867,
385412,
385434,
385825,
},
["Potion de mana infinie"] = {
58868,
},
["Phase Shift 1: Weeping Quarry"] = {
58869,
},
["Potion de soins infinie"] = {
58871,
},
["Marche de l'esprit"] = {
58875,
58876,
90328,
},
["Chasse des Esprits"] = {
58877,
58879,
},
["Piss off Enemy, Far"] = {
58895,
},
["Piss off Enemy Timer, Far"] = {
58897,
},
["Larmes d'angoisse"] = {
58901,
58904,
},
["Échos du passé"] = {
58902,
61623,
61624,
},
["Heurtoir de l'agresseur"] = {
58905,
},
["Creature - Yogg-Saron Whisper"] = {
58906,
58908,
58909,
58910,
},
["Le Meneur prodigue"] = {
58911,
},
["Tempête de mort"] = {
58912,
330597,
330605,
330606,
342939,
342941,
342949,
347858,
360707,
360708,
360709,
},
["Division de l'âme"] = {
58913,
179406,
247410,
},
["Don du roi-liche"] = {
58915,
58916,
},
["Consumer les serviteurs"] = {
58917,
58919,
},
["Post-Wrath Gate Invisibility Detect"] = {
58918,
},
["Horde Quest Aura"] = {
58922,
},
["Use Wrench"] = {
58925,
171989,
},
["Cosmetic - Custom 02 State (Self)"] = {
58930,
},
["Post-Wrath Gate Phase"] = {
58932,
},
["A un ensemble du Solstice d'été complet"] = {
58933,
},
["Despawn Dying NPC"] = {
58935,
},
["Invocation de Darion Mograine"] = {
58939,
221764,
325165,
325166,
},
["Le déhanché troll"] = {
58943,
},
["Hate Dummy"] = {
58945,
},
["Aura de haine"] = {
58946,
},
["Chevaucher Morbidus"] = {
58949,
},
["Anneau garde-givre en titane"] = {
58954,
},
["Alliance Quest Aura"] = {
58955,
},
["Présence du maître"] = {
58958,
},
["Despawn Dying Soldier"] = {
58959,
},
["Bond écrasant"] = {
58960,
58963,
58974,
60894,
60895,
68506,
68507,
68508,
108474,
108479,
135003,
135005,
135006,
150745,
150746,
150751,
150818,
151270,
152176,
164817,
164818,
164819,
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
340305,
340310,
340311,
378222,
378223,
389517,
389524,
389529,
397897,
397898,
397903,
448863,
448864,
448865,
458676,
458677,
458679,
1266181,
1266183,
1279156,
1279158,
1306166,
1306168,
1306177,
1315571,
1315572,
},
["Invocation d'un chevalier de la mort adepte"] = {
58962,
232724,
232725,
},
["Nuage asphyxiant"] = {
58965,
61672,
204707,
204708,
458678,
459545,
},
["Assaulter Slam, Throw Axe Disarm"] = {
58976,
},
["Grand ours du Blizzard"] = {
58983,
58997,
58999,
64992,
64993,
},
["Camouflage dans l'ombre"] = {
58984,
101675,
133929,
135201,
185087,
},
["Chromie Transform"] = {
58986,
},
["Skeletal Footsoldier Kill Credit"] = {
58987,
},
["Skeletal Footsoldier Kill Credit Base"] = {
58988,
},
["Prodigal Leader Force Cast"] = {
58989,
},
["Corps explosif"] = {
58995,
},
["Despawn Above Water (NYI)"] = {
58998,
},
["Egorger"] = {
59008,
},
["Invocation d'un leurre"] = {
59036,
},
["The Sum is Greater than the Parts: Nergeld's Freeze Anim"] = {
59037,
},
["Le champion choisi"] = {
59041,
},
["Élixir de courroux cassé"] = {
59042,
},
["Dans la nuit noire"] = {
59043,
},
["Cosmetic - Crystalsong Tree Beam"] = {
59044,
},
["Conduire le bombardier"] = {
59050,
312163,
},
["Bomber onSpawn"] = {
59051,
},
["Frimas"] = {
59052,
59057,
415645,
422856,
1262754,
},
["Larguer une bombe"] = {
59059,
},
["Support Seat"] = {
59060,
},
["Charger le bouclier"] = {
59061,
},
["WGH Phase"] = {
59062,
},
["Élixir de puissance des sorts cassé"] = {
59066,
},
["Post-Wrathgate Invisibility Detect"] = {
59068,
},
["Cosmetic - Azure Manashaper Channel"] = {
59069,
},
["Élixir Brouillecaboche cassé"] = {
59070,
},
["Phase - Quest Zone-Specific 01"] = {
59073,
78321,
},
["Phase - Quest Zone-Specific 02"] = {
59074,
78318,
78644,
},
["Scourge Bomb Dragging Trigger"] = {
59075,
},
["Scourge Bomb Dragging Aura Offtime"] = {
59076,
},
["Scourge Bomb Explosion"] = {
59078,
},
["Destroy Platform Boom Visual"] = {
59084,
},
["Phase - Quest Zone-Specific 03"] = {
59087,
},
["Ragoutoutou"] = {
59090,
},
["Chevaucher Aile-fantôme"] = {
59091,
},
["Scourge Bomb Kill Credit"] = {
59098,
},
["Destroy Platform Event"] = {
59099,
},
["Morsure de mana"] = {
59105,
},
["Patches Credit"] = {
59115,
},
["Scourge Fight Kill Credit"] = {
59120,
},
["Scourge Fight Kill Credit Dummy"] = {
59121,
},
["Fiole de chancre"] = {
59122,
286260,
286263,
286267,
},
["Cosmetic - Stun + Immune Permanent (Freeze Anim)"] = {
59123,
},
["Liens cristallins"] = {
59124,
},
["Chanceux"] = {
59125,
160454,
259792,
389402,
1216209,
},
["Scourge Fight Kill Credit For Real"] = {
59129,
},
["Gargoyle Kill Credit"] = {
59132,
},
["Tour endommagée"] = {
59135,
},
["Gargoyle Kill Credit For Real"] = {
59137,
},
["Lancer l'arme"] = {
59138,
},
["Shadow Vault Assaulter Knockback, Self Stun"] = {
59145,
},
["Assaulter Throws at ME"] = {
59150,
},
["Icecrown Bomber, Far Sight"] = {
59184,
},
["Icecrown Bomber,Request Bind Sight"] = {
59185,
},
["Échanger les sièges"] = {
59186,
229451,
229454,
229455,
229456,
287125,
},
["Forcecast: See Quest Invis 1"] = {
59187,
82271,
},
["+1000 à la compétence de pêche"] = {
59188,
170052,
},
["Majestueux"] = {
59191,
},
["Soute à bombe"] = {
59194,
},
["Tourelle antiaérienne"] = {
59196,
},
["Damaged Building Reward"] = {
59201,
},
["Rusé"] = {
59202,
},
["Bâtiment intact défendu"] = {
59203,
},
["Essence affamée du Dieu très ancien"] = {
59206,
},
["Enragé"] = {
59208,
114582,
142708,
155628,
155633,
161601,
165657,
169303,
173950,
208829,
225087,
241587,
247781,
247782,
266267,
294519,
296199,
310613,
312790,
321861,
324737,
342449,
},
["Cadavre ardent"] = {
59216,
151808,
},
["Puissance de la montagne"] = {
59224,
393041,
},
["Achevez-le"] = {
59226,
},
["Force Cast:Finish It"] = {
59235,
},
["Nuage chancreux"] = {
59236,
59238,
},
["Rat d'égout géant"] = {
59250,
},
["Tonneau chancreux"] = {
59284,
},
["Bouclier infravert"] = {
59288,
},
["Airship Shield Recently Hit"] = {
59290,
},
["Fake Soldier Freeze Anim"] = {
59292,
},
["Descente rapide"] = {
59293,
},
["Fast Drop Script"] = {
59294,
},
["Ejection !"] = {
59299,
74153,
75572,
102212,
102551,
},
["Invocation d'un wyrm de givre"] = {
59303,
},
["Téléportation haut de la flèche de la citadelle Pourpre - Norfendre"] = {
59314,
},
["Téléportation bas de la flèche de la citadelle Pourpre - Norfendre"] = {
59316,
},
["Saisir un faux soldat"] = {
59318,
},
["Chevaucher un wyrm de givre"] = {
59319,
},
["Sewer Teleport 01"] = {
59324,
},
["Forcecast Summon Assault Grypgon"] = {
59325,
},
["Fake Soldier Kill Credit"] = {
59329,
},
["Explosion de wyrm de givre"] = {
59335,
},
["Synch Ship with Seats"] = {
59341,
},
["Endommager le vaisseau"] = {
59342,
},
["Contrariété"] = {
59345,
},
["Shade Control End Script"] = {
59361,
},
["Geist Control End Script"] = {
59373,
},
["Destruction du mana"] = {
59374,
},
["Ping Explosion Bunny"] = {
59375,
},
["Fragmentation d'os"] = {
59378,
228833,
},
["Distorsion planaire"] = {
59379,
59380,
},
["Explosion de la caverne"] = {
59383,
77417,
},
["Acte de propriété"] = {
59385,
59387,
},
["Récupération de tissu"] = {
59390,
59423,
},
["Feu répressif"] = {
59391,
61103,
160681,
160683,
160684,
160685,
161220,
},
["Pouls du gardien givre-né"] = {
59393,
},
["Crochet d'abomination"] = {
59395,
},
["Icecrown - Pit Fall"] = {
59396,
},
["Pit Fall Force Cast"] = {
59398,
},
["Sewer Teleport 02"] = {
59399,
},
["Sewer Teleport 03"] = {
59400,
},
["Sewer Teleport 04"] = {
59401,
},
["Téléportation dans les égouts"] = {
59402,
},
["Passe-partout en titane"] = {
59403,
59406,
},
["Passe-partout en cobalt"] = {
59404,
59405,
},
["Ombres dans l'obscurité"] = {
59407,
59408,
},
["Contrôle des dégâts"] = {
59411,
205932,
},
["Brann Flight Phase Marker"] = {
59412,
},
["Aura d'Onde de choc vibrante"] = {
59414,
},
["Appel du raptor"] = {
59416,
},
["Pouvoir de Varimathras"] = {
59424,
},
["Ceinture brillante en saronite"] = {
59436,
},
["Brassards brillants en saronite"] = {
59438,
},
["Portail vers Fossoyeuse"] = {
59439,
59448,
60940,
60941,
},
["Espauliers brillants en saronite"] = {
59440,
},
["Heaume brillant en saronite"] = {
59441,
},
["Sorcelame en saronite"] = {
59442,
},
["Munitions de bombe"] = {
59443,
},
["Putress C_C_O"] = {
59447,
},
["Renforcement chancreux"] = {
59449,
},
["Putress Tesla Aura"] = {
59456,
59457,
},
["Munitions de la tourelle"] = {
59458,
},
["Lancer le tonneau chancreux"] = {
59460,
},
["Réveiller l'abomination"] = {
59462,
},
["Briser les liens"] = {
59463,
},
["Rage d'espèce"] = {
59465,
},
["Tome de l'Aube"] = {
59475,
},
["Livre de la survie"] = {
59478,
},
["Carte de tarot étrange"] = {
59480,
},
["Avertissement de l'aura nécrotique"] = {
59481,
},
["Tome des rois"] = {
59484,
},
["Guide royal des routes de fuite"] = {
59486,
},
["Carte de tarot arcanique"] = {
59487,
},
["Guide du cracheur de feu"] = {
59489,
},
["Livre des étoiles"] = {
59490,
},
["Carte de tarot ombreuse"] = {
59491,
},
["Tome à reliure orageuse"] = {
59493,
},
["Manuel des nuages"] = {
59494,
},
["Tome des flammes infernales"] = {
59495,
},
["Livre des entourloupes rusées"] = {
59496,
},
["Tome à reliure de fer"] = {
59497,
},
["Les visages du destin"] = {
59498,
},
["Carte de Sombrelune"] = {
59502,
},
["Carte de Sombrelune majeure"] = {
59503,
},
["Carte de Sombrelune du Grand Nord"] = {
59504,
},
["Avant-garde héroïque"] = {
59506,
60966,
},
["Hurlement des Bien-nés"] = {
59514,
70512,
101412,
},
["Éclaboussure"] = {
59516,
78542,
96124,
107030,
114066,
116004,
133825,
141357,
160802,
171394,
175310,
180070,
180136,
180137,
180138,
180215,
180216,
180217,
181091,
181092,
181093,
181202,
181203,
181204,
185692,
185693,
185694,
185695,
190021,
190022,
193851,
207667,
216118,
222475,
241393,
241394,
247834,
247838,
247839,
265326,
277407,
277448,
284215,
289540,
289541,
289543,
289544,
289545,
289546,
299792,
326672,
378979,
387806,
387809,
391230,
395878,
397886,
417843,
441256,
441259,
453100,
456912,
1220877,
1220881,
1258121,
1280427,
1282272,
},
["Ignore Shadow/Nature School Absorb"] = {
59531,
},
["Abandon Passengers on Poly"] = {
59532,
},
["Naz'anak Screen Filter"] = {
59533,
},
["Heroic Vanguard Effect"] = {
59534,
60967,
},
["Transport Ship UD FX"] = {
59546,
},
["Whirlwind Visual"] = {
59551,
},
["Invocation d'un vaisseau"] = {
59552,
59780,
},
["Demander un vaisseau"] = {
59554,
59781,
},
["Annuler l'immunité aux hébétements"] = {
59556,
},
["Telluric Poultice Periodic Heal"] = {
59557,
},
["Summon Airship, Cooldown"] = {
59558,
},
["Cosmetic - Breath Bubbles"] = {
59562,
},
["Attente du bombardier"] = {
59563,
59779,
},
["Invocation d'une abomination réanimée"] = {
59565,
},
["Drake azur"] = {
59567,
},
["Drake bleu"] = {
59568,
},
["Drake bronze"] = {
59569,
246836,
},
["Drake rouge"] = {
59570,
},
["Drake du Crépuscule"] = {
59571,
},
["Ours polaire noir"] = {
59572,
},
["Ours polaire brun"] = {
59573,
},
["Ceinture du givre sauvage"] = {
59582,
},
["Brassards du givre sauvage"] = {
59583,
},
["Epaulières du givre sauvage"] = {
59584,
},
["Bottes du givre sauvage"] = {
59585,
},
["Gants du givre sauvage"] = {
59586,
},
["Robe du givre sauvage"] = {
59587,
},
["Jambières du givre sauvage"] = {
59588,
},
["Capuche du givre sauvage"] = {
59589,
},
["Assign Ghoul Kill Credit to Master"] = {
59590,
},
["Entrer dans le sautomate d'Ecrouabouille"] = {
59592,
},
["Sautomate d'Ecrouabouille"] = {
59593,
},
["Icecrown Bomber - Bindsight, Opening"] = {
59595,
},
["Fusée antiaérienne"] = {
59622,
59624,
60287,
61496,
62359,
62363,
64979,
88669,
92443,
459838,
},
["AA Shot Trigger Missile"] = {
59623,
62362,
},
["Magie noire"] = {
59625,
59626,
59630,
334773,
},
["Fureur des marées"] = {
59629,
59631,
},
["Élixir des Entrailles"] = {
59640,
59645,
59831,
59843,
},
["King of the Mountain: Horde Battle Standard State"] = {
59642,
},
["Planter l'Etendard de bataille de la Horde"] = {
59643,
},
["Camouflage dans l’ombre"] = {
59646,
59721,
59722,
62196,
62199,
277806,
280643,
},
["Création de fluide spinal pustuleux"] = {
59648,
},
["Icecrown Bomber - Cloak Dome Bunny"] = {
59649,
},
["Drake noir"] = {
59650,
},
["Vision infravert"] = {
59651,
61352,
},
["A l'intérieur du dome protecteur"] = {
59652,
},
["Entrer dans le sautomate de Tonnebombe"] = {
59654,
},
["Neutraliser la peste"] = {
59655,
},
["Sautomate de Tonnebombe"] = {
59656,
},
["Vaillance d'argent"] = {
59657,
},
["Héroïsme d'argent"] = {
59658,
},
["Neutralizing Dose Applied"] = {
59659,
},
["Inside Cloak Dome, Individual"] = {
59660,
},
["Icecrown Purple Beam"] = {
59661,
},
["Renforcement de Froidemort"] = {
59663,
},
["Hors d'Ymirheim !"] = {
59664,
},
["Apparition de Vortex"] = {
59670,
},
["Résidu de nexus"] = {
59675,
},
["Résidu de ténèbres"] = {
59676,
},
["Alliance Ground Troop Kill Credit"] = {
59677,
},
["Bombe à retardement toquante"] = {
59686,
60227,
79726,
79727,
141600,
141601,
141602,
141604,
},
["Spawn See Inviso Bunny"] = {
59693,
},
["Rage impie"] = {
59694,
69053,
},
["Cloak Dome NPCs Become Visible"] = {
59704,
},
["Cloak Dome Inviso Bunny Logic"] = {
59714,
},
["Cloak Dome Enter Trap"] = {
59718,
},
["Chagrin de la séparation"] = {
59723,
},
["Démolisseur remis à neuf"] = {
59724,
},
["Retrieve Data Credit"] = {
59728,
},
["Corrompre l'œuf"] = {
59729,
},
["+13 à la compétence de pêche"] = {
59731,
},
["Vitesse doublée"] = {
59737,
154616,
},
["Cloak Dome NPCs Become Visible Effect"] = {
59749,
},
["Pointe terrestre"] = {
59750,
81361,
142481,
213509,
257192,
257193,
257195,
261673,
275822,
275823,
300975,
302277,
302278,
302281,
},
["Invocation d'un dragonnet du Fléau"] = {
59751,
},
["Volonté de survie"] = {
59752,
188683,
295164,
295309,
295339,
295343,
295349,
295353,
299989,
299991,
312920,
312922,
},
["Connexion runique"] = {
59754,
194679,
208339,
},
["Fureur frénécœur"] = {
59755,
59818,
59821,
},
["Chant de Sylvanas"] = {
59756,
85874,
},
["Figurine de crabe monarchique"] = {
59757,
59759,
},
["Téléportation : Cimetière de la forteresse."] = {
59760,
},
["Téléportation : arène Engloutie"] = {
59762,
},
["Téléportation : Temple Brisé"] = {
59763,
},
["Horde Ground Troop Kill Credit"] = {
59764,
},
["Téléportation : zone d'arrivée de la Horde"] = {
59765,
},
["Téléportation : Cimetière de l'usine de l'Ouestincelle"] = {
59766,
},
["Téléportation : Cimetière de l'usine de l'Estincelle"] = {
59767,
},
["Téléportation : zone d'arrivée de l'Alliance"] = {
59769,
},
["Calligraphie de triomphe"] = {
59771,
},
["Calligraphie de domination"] = {
59773,
},
["L'oracle roxx"] = {
59776,
},
["Arcanum de triomphe"] = {
59777,
},
["Arcanum de domination"] = {
59778,
59784,
},
["Effet de la pierre d'invocation"] = {
59782,
},
["Frappe-cœur"] = {
59783,
59790,
59792,
84182,
},
["Mammouth de guerre noir"] = {
59785,
59788,
},
["Ablutions de l'oracle"] = {
59787,
59789,
},
["Mammouth laineux"] = {
59791,
59793,
},
["Mammouth des glaces"] = {
59797,
59799,
},
["Grand mammouth des glaces"] = {
59802,
59804,
61469,
61470,
},
["Ablutions"] = {
59812,
59813,
96370,
},
["Ablution"] = {
59814,
59815,
},
["Frappe-cœur ôté"] = {
59816,
},
["Drainé"] = {
59820,
89350,
146639,
225247,
246046,
247785,
248941,
253552,
291530,
293028,
294980,
302333,
319735,
321107,
321355,
322695,
323878,
324004,
325448,
329307,
330290,
338215,
352911,
360931,
},
["Rossée du mâtin"] = {
59830,
182395,
},
["Pris au crochet"] = {
59832,
236145,
269032,
371314,
374184,
},
["Chute dans le cyclone"] = {
59838,
59892,
},
["Cloak Dome Bunny Visual"] = {
59862,
},
["Points d'honneur +25"] = {
59869,
},
["Summon PC Bunny"] = {
59871,
},
["Event Timer Buff"] = {
59872,
},
["Fluid Timer Buff"] = {
59873,
},
["Cauldron Event Failed"] = {
59874,
},
["Cauldron Event Complete"] = {
59875,
},
["Player Summon Bunny"] = {
59877,
},
["Charge de suppression"] = {
59880,
},
["Appel de l'air"] = {
59898,
89630,
},
["Effet portail : Grottes du temps"] = {
59901,
},
["Main de justice rapide"] = {
59906,
59913,
},
["Ebon Blade Marker Visual"] = {
59908,
},
["Invocation de serviteurs"] = {
59910,
87366,
87367,
165583,
165584,
165585,
165587,
165589,
165591,
1277644,
1277691,
1277692,
1277754,
1277756,
1277770,
},
["Œil de la Bête perspicace"] = {
59914,
59915,
},
["Invocation du transport de la Horde"] = {
59918,
},
["Ebon Blade Marker Periodic"] = {
59919,
},
["Summon Barricade A"] = {
59922,
},
["Summon Barricade B"] = {
59923,
},
["Summon Barricade C"] = {
59924,
},
["Construire une barricade"] = {
59925,
372742,
},
["Cuir boréen"] = {
59926,
64661,
},
["Calligraphie de l'orage"] = {
59927,
},
["Calligraphie de la roche"] = {
59928,
},
["Calligraphie de la hache"] = {
59929,
},
["Calligraphie du pinacle"] = {
59932,
},
["Calligraphie supérieure de la hache"] = {
59934,
},
["Invocation d'un Troll fétide"] = {
59935,
59938,
59939,
59940,
59943,
},
["Calligraphie supérieure de la roche"] = {
59936,
},
["Calligraphie supérieure de l'orage"] = {
59937,
},
["Calligraphie supérieure du pinacle"] = {
59941,
},
["Porte-bannière du Fléau"] = {
59942,
},
["Arcanum de l'âme givrée"] = {
59944,
},
["Arcanum de sauvegarde antidotique"] = {
59945,
},
["Arcanum de l'ombre fuyante"] = {
59946,
},
["Arcanum de l'éclipse de lune"] = {
59947,
},
["Arcanum de l'âme de flamme"] = {
59948,
},
["Vérifier la couleur des drakes"] = {
59949,
},
["Mind Trick: Chains - Left Hand"] = {
59951,
},
["Mind Trick: Chains - Right Hand"] = {
59952,
},
["Suite de Mages"] = {
59953,
59956,
59957,
59958,
59959,
92243,
},
["Arcanum de tourment"] = {
59954,
},
["Arcanum du fidèle protecteur"] = {
59955,
},
["Arcanum de guérison bienheureuse"] = {
59960,
},
["Proto-drake rouge"] = {
59961,
},
["Suite de Démons"] = {
59962,
59964,
59966,
59967,
59968,
92244,
},
["Arcanum des mystères ardents"] = {
59970,
},
["Proto-drake noir"] = {
59976,
},
["Horde Air Dropoff Kill Credit"] = {
59977,
},
["Les écoles de magie des Arcanes - Maîtrise"] = {
59983,
},
["Proto-drake bleu"] = {
59996,
},
["Proto-drake perdu dans le temps"] = {
60002,
},
["Proto-drake pestiféré"] = {
60021,
},
["Clear Puncture"] = {
60022,
},
["Aura de la bannière du Fléau"] = {
60023,
},
["Proto-drake pourpre"] = {
60024,
},
["Drake albinos"] = {
60025,
},
["Fumée"] = {
60034,
66222,
167729,
174149,
243049,
250356,
260159,
288373,
305788,
382436,
436634,
441247,
},
["Téléportation - Dalaran à Joug-d'hiver"] = {
60035,
},
["Rune de distorsion"] = {
60036,
},
["Assign Skeleton Kill Credit to Master"] = {
60039,
},
["Assign Geist Kill Credit to Master"] = {
60041,
},
["Cosmetic - Wintergrasp Victory Aura"] = {
60044,
},
["Médaille du courage de la Première guerre"] = {
60054,
194625,
},
["Invocation d'une goule inondée de peste"] = {
60055,
},
["Invocation d'une goule déchaînée"] = {
60056,
},
["Invocation de la peste vivante"] = {
60058,
},
["Enorme éclaboussure verte"] = {
60059,
},
["Tête dans les nuages"] = {
60060,
},
["Courant du temps"] = {
60061,
234786,
336636,
382268,
},
["L'heure est venue !"] = {
60063,
60064,
101291,
101292,
127923,
127924,
194626,
194627,
},
["Banner, Horde"] = {
60070,
},
["Choc temporel"] = {
60076,
377840,
},
["Vehicle-Turret Shared Health"] = {
60078,
},
["Tirer avec le MSG-3"] = {
60079,
},
["Cosmetic - Explosion (Target)"] = {
60080,
},
["Champ d'atténuation du Fléau"] = {
60082,
},
["Le voile des ombres"] = {
60084,
},
["Spear Trigger"] = {
60088,
},
["Explosion démoniaque"] = {
60094,
168986,
168987,
175891,
175892,
183199,
},
["Demonic Blast Trigger"] = {
60095,
},
["Invocation d'un griffon emprunté"] = {
60099,
},
["Tirer avec le fusil à fléchette"] = {
60100,
},
["Hall Blown Up"] = {
60101,
},
["Fouet de lave"] = {
60103,
65974,
78146,
105792,
146475,
147093,
209914,
218170,
295574,
404426,
407055,
420285,
1249149,
},
["Poigne des ténèbres"] = {
60104,
60105,
151313,
},
["Épices anciennes"] = {
60106,
},
["Griffon emprunté"] = {
60107,
64681,
64749,
},
["Kill Credit South"] = {
60111,
},
["Kill Credit Central"] = {
60112,
},
["Ours brun cuirassé"] = {
60114,
60116,
},
["Kill Credit North"] = {
60115,
},
["Kill Credit Northwest"] = {
60117,
},
["Ours de guerre noir"] = {
60118,
60119,
},
["Invocation d'un coursier du vent emprunté"] = {
60120,
},
["Malédiction ancestrale"] = {
60121,
314337,
314390,
315025,
315083,
316334,
316349,
316358,
316362,
},
["Épice de bébé"] = {
60122,
},
["Send Hate"] = {
60124,
},
["Send Hate Aura"] = {
60125,
},
["Création de rênes de griffon emprunté"] = {
60126,
},
["Loaned Gryphon Reins Force Cast"] = {
60127,
},
["Création de rênes de coursier du vent emprunté"] = {
60128,
},
["Loaned Wind Rider Reins Force Cast"] = {
60129,
},
["Increased Plague Strike Crit"] = {
60130,
},
["Oblit/Scourge Strike Runic Power Up"] = {
60132,
},
["Icebound Duration Increase"] = {
60133,
},
["Scourge/Oblit Crit Up"] = {
60134,
},
["Coût de Fleur de vie réduit"] = {
60135,
},
["Grand mammouth de caravane"] = {
60136,
60140,
},
["Augmentation des soins de Toucher guérisseur"] = {
60137,
},
["Insect Swarm Damage"] = {
60138,
},
["Wrath/Starfire Crit"] = {
60139,
},
["Rip Duration/Lacerate Damage"] = {
60141,
},
["Barkskin Duration Increase"] = {
60142,
},
["Item - Naxxramas T7 Hunter 2P Set Bonus"] = {
60143,
},
["Vitesse d'attaque de la vipère"] = {
60144,
},
["Bijou à gemme de mana"] = {
60145,
},
["Crit Strike Damage Percent"] = {
60146,
},
["Holy Shock Crit Chance"] = {
60147,
},
["Holy Light Cost Reduction"] = {
60148,
},
["Hammer of Righteousness Boost"] = {
60149,
},
["Divine Protection Duration"] = {
60150,
},
["Banner, Side, Horde"] = {
60151,
},
["Divine Storm Damage"] = {
60152,
},
["Judgment Cooldown Reduction"] = {
60153,
},
["Prayer of Mending Bounce"] = {
60154,
},
["Réduction du coût de soins"] = {
60155,
},
["Mind Blast Cost Reduction"] = {
60156,
},
["Shadow Word Death Crit"] = {
60157,
},
["Banner, Alliance"] = {
60161,
},
["Dégâts de Rupture augmentés"] = {
60162,
},
["Actions de combo moins coûteuses"] = {
60163,
},
["Lightning Bolt Crit Mana Back"] = {
60164,
},
["Lava Burst Bonus Crit Damage"] = {
60165,
},
["Water Shield Boost"] = {
60166,
},
["Spirit Link Chain Heal Boost"] = {
60167,
},
["Lightning Shield Boost"] = {
60168,
},
["Flurry Haste Speedup"] = {
60169,
},
["Corruption Triggers Crit"] = {
60170,
},
["Bonus à l'Esprit de Connexion"] = {
60172,
},
["Shield Slam Damage Up"] = {
60173,
},
["Augmentation des dégâts de Frappe mortelle et Sanguinaire"] = {
60174,
},
["Durée de Mur protecteur"] = {
60175,
},
["Réduction du coût et saignement"] = {
60176,
},
["Soif de sang"] = {
60177,
88736,
88737,
104753,
104754,
220533,
266107,
266108,
266109,
266124,
1285600,
1295741,
1295743,
1320602,
},
["Téléportation des attaquants"] = {
60178,
},
["Résolu"] = {
60180,
234793,
431868,
},
["Flot arcanique"] = {
60181,
60204,
},
["Fureur élémentaire"] = {
60188,
172869,
343190,
1249539,
},
["Banner, Side, Alliance"] = {
60189,
},
["Voir invisibilité"] = {
60194,
60197,
},
["Glyphe de non-mort runique"] = {
60201,
},
["Ally Air Dropoff Kill Credit"] = {
60208,
},
["Silence Duration Reduction"] = {
60209,
},
["Poigne du Fléau"] = {
60212,
60231,
},
["Summon Alliance Transport"] = {
60213,
},
["Sceau du panthéon"] = {
60214,
},
["Talisman de Lavanthor"] = {
60215,
},
["Essence de tulle"] = {
60218,
60221,
},
["Portal: <Any>"] = {
60223,
},
["Ouverture des portails de la Légion"] = {
60224,
60298,
},
["Toy - Race Car Speed Aura"] = {
60225,
60228,
60230,
60232,
60237,
60238,
},
["Grandeur"] = {
60235,
68130,
},
["Frappe de la gargouille embusquée"] = {
60239,
},
["Carte de Sombrelune : Illusion"] = {
60242,
},
["Blood Parrot Despawn"] = {
60243,
},
["Blood Parrot Despawn Aura"] = {
60244,
},
["Suite de Prismes"] = {
60245,
},
["Suite de Nobles"] = {
60255,
},
["Prélèvement d'un échantillon"] = {
60256,
},
["Rune de répulsion"] = {
60258,
},
["Suite du Chaos"] = {
60265,
},
["Suite de Non-mort"] = {
60276,
},
["Portail du monde de la Légion"] = {
60284,
},
["Effondrement du portail"] = {
60285,
195570,
195572,
1226741,
1226742,
1226744,
1226786,
1226838,
1226861,
1226863,
1226866,
1226870,
},
["Code du défenseur"] = {
60286,
},
["Tir de sniper"] = {
60288,
65951,
88570,
103621,
103866,
104024,
104384,
104682,
178634,
178640,
203155,
},
["Aura de Varimathras"] = {
60289,
},
["Volazj Whisper: Aggro"] = {
60291,
},
["Volazj Whisper: Insanity"] = {
60292,
},
["Volazj Whisper: Slay 01"] = {
60293,
},
["Volazj Whisper: Slay 02"] = {
60294,
},
["Volazj Whisper: Slay 03"] = {
60295,
},
["Volazj Whisper: Death 01"] = {
60296,
},
["Volazj Whisper: Death 02"] = {
60297,
},
["Fragment d'incisive"] = {
60299,
},
["Pierre à aiguiser météorique"] = {
60301,
60302,
},
["Copy of Green Channeling"] = {
60303,
},
["Combiner les essences"] = {
60304,
381273,
},
["Cœur d'un dragon"] = {
60305,
},
["Vestige d'Haldor"] = {
60306,
60307,
},
["Canaliser Ames"] = {
60309,
},
["Lancer une masse grouillante"] = {
60310,
},
["Sombre discernement"] = {
60311,
},
["Fureur des cinq vols"] = {
60313,
60314,
},
["Northrend Non-Heroic Image Channel"] = {
60315,
},
["Northrend Heroic Image Channel"] = {
60316,
},
["Chevalière d'Edward l'étrange"] = {
60317,
},
["Clairvoyance d'Edward"] = {
60318,
},
["Marque de Norgannon"] = {
60319,
256827,
},
["Parchemin de rappel II"] = {
60336,
},
["Parchemin de rappel III"] = {
60337,
},
["Bouclier de véhicule aérien récemment touché, petit"] = {
60339,
},
["Frappes létales"] = {
60341,
126946,
126947,
310712,
311166,
311167,
311177,
311192,
311197,
311198,
311201,
},
["Défense puissante"] = {
60343,
},
["Pensées puissantes"] = {
60347,
},
["Transmutation : titane"] = {
60350,
},
["Mirror Image Forcecast"] = {
60351,
},
["Actions du pilote"] = {
60353,
},
["Élixir de précision"] = {
60354,
},
["Élixir des frappes mortelles"] = {
60355,
},
["Élixir de défense puissante"] = {
60356,
},
["Élixir d’intelligence renforcée"] = {
60357,
},
["Élixir crève-armure"] = {
60365,
},
["Élixir de vitesse de l'éclair"] = {
60366,
},
["Élixir des pensées puissantes"] = {
60367,
},
["Pierre d'alchimiste mercurienne"] = {
60396,
},
["Pierre d'alchimiste indestructible"] = {
60403,
},
["Pierre d'alchimiste puissante"] = {
60405,
},
["Corruption du temps"] = {
60422,
60451,
},
["Bécane de mekgénieur"] = {
60424,
60867,
61666,
61667,
114330,
},
["Etat de fantôme"] = {
60426,
195299,
},
["Teleport Visual (Legion)"] = {
60427,
},
["Acide volatil"] = {
60428,
325413,
325415,
325418,
426688,
447471,
},
["Rituel des âmes"] = {
60429,
1292466,
1293196,
1293198,
},
["Le glas sinistre"] = {
60436,
60437,
},
["Gerbe de flammes bleues"] = {
60438,
},
["Ombre d'Horreb"] = {
60439,
},
["Insigne de bandit"] = {
60442,
60443,
},
["Perdu !"] = {
60444,
},
["Jeter une pièce"] = {
60450,
81273,
84309,
84766,
145552,
214726,
255523,
255639,
255640,
280148,
},
["Tiron fracasse le cœur"] = {
60456,
},
["Pile ou face !"] = {
60458,
60476,
},
["Ascension"] = {
60461,
115396,
161862,
205287,
205299,
205321,
232330,
295319,
334012,
341851,
361044,
361065,
372610,
376744,
385541,
385547,
386451,
389496,
390860,
468245,
468248,
1227916,
1239336,
},
["See Cloaked Alliance Peeps"] = {
60462,
},
["See Cloaked Horde Peeps"] = {
60463,
},
["Cloaked Alliance Peeps"] = {
60464,
},
["Cloaked Peeps Visual"] = {
60469,
},
["Tome du phénomène arcanique"] = {
60471,
},
["Braise de forge"] = {
60473,
60479,
},
["Portail de sortie"] = {
60474,
339945,
422532,
422533,
},
["Invocation de garde funeste"] = {
60478,
},
["Marque du prisonnier de guerre"] = {
60480,
},
["Cloaked Horde Peeps"] = {
60481,
},
["Pendule des courants telluriques"] = {
60482,
60483,
},
["Représentation de l’Âme des dragons"] = {
60485,
},
["Représentation de l'Âme des dragons"] = {
60486,
},
["Extrait de pouvoir nécromantique"] = {
60487,
60488,
},
["Horde Paint Job"] = {
60489,
},
["Étreinte de l'araignée"] = {
60490,
60492,
},
["Alliance Paint Job"] = {
60491,
},
["Malédiction du mourant"] = {
60493,
60494,
},
["Faire rouler la tête de Putrescin"] = {
60496,
61219,
},
["Tête tranchée de Putrescin"] = {
60497,
60498,
},
["Agonie du sectateur déchu"] = {
60504,
},
["Fureur du sectateur déchu"] = {
60505,
},
["Sang du sectateur déchu"] = {
60506,
},
["Force de Wrynn"] = {
60509,
60964,
73762,
73824,
73825,
73826,
73827,
73828,
},
["Protecteur d'âme"] = {
60510,
},
["Téléportation de masse supérieure"] = {
60516,
61225,
61239,
82104,
87999,
243495,
243496,
},
["Talisman de la divinité trolle"] = {
60517,
},
["Touché par un Troll"] = {
60518,
},
["Etincelle de vie"] = {
60519,
60520,
64210,
142676,
142694,
142695,
144876,
},
["Talisman ailé"] = {
60521,
},
["Alexstrasza - Whisper"] = {
60522,
},
["Déflagration de la bombe"] = {
60523,
},
["Figurine de dragon majestueux"] = {
60524,
60525,
},
["Cristaux de glace vivante"] = {
60526,
},
["Flot d'essence"] = {
60527,
},
["Bâtonnet de siphonnage"] = {
60528,
},
["Talisman de prévoyance"] = {
60529,
60530,
},
["Création de matière noire"] = {
60531,
},
["Heart Explosion Effects"] = {
60532,
},
["Continuer à tenir"] = {
60533,
},
["Fureur du roi-liche"] = {
60536,
},
["Âme des morts"] = {
60537,
60538,
},
["Sapphiron Achievement Check"] = {
60539,
},
["Prise enchaînée"] = {
60540,
},
["Mort instantanée du zélote élu"] = {
60541,
},
["Vengeance de Koltira"] = {
60545,
},
["Invocation du rayon de sombre messager"] = {
60561,
},
["Invocation d'un sombre messager"] = {
60563,
},
["Summoning Stone Force Cast"] = {
60578,
},
["Summon Bunny"] = {
60579,
153766,
158465,
159082,
247290,
295023,
344206,
},
["Enchanté"] = {
60580,
303631,
303632,
1292195,
},
["Portal Effect: Shadow Vault Escape"] = {
60585,
},
["Coup de lance vengeresse"] = {
60586,
},
["Frappe fatale"] = {
60587,
60881,
138334,
142990,
1259197,
1265090,
},
["Chancre corrupteur"] = {
60588,
},
["Recently Impaled Marker"] = {
60592,
},
["Recently Impaled Marker Clear"] = {
60594,
},
["Battle at Valhalas: Thane Banahogg's Leap Effect"] = {
60595,
},
["Low Health Trigger"] = {
60596,
},
["Brann Achivement FAIL!"] = {
60598,
},
["Brassards en écailles de givre"] = {
60599,
},
["Heaume en écailles de givre"] = {
60600,
},
["Jambières sombres en écailles de givre"] = {
60601,
},
["Arthas 1"] = {
60602,
},
["Ejection du passager 1"] = {
60603,
64629,
68183,
77946,
80743,
105372,
125681,
130861,
},
["Cuirasse sombre en écailles de givre"] = {
60604,
},
["Croquenots du dragon"] = {
60605,
},
["Garde-poignets cryostènes"] = {
60607,
},
["Heaume cryostène"] = {
60608,
},
["Jambières cryostènes sombres"] = {
60611,
},
["Dalaran - Sewer Arena - Team Green Death Aura"] = {
60612,
},
["Corselet cryostène sombre"] = {
60613,
},
["Dalaran - Sewer Arena - Team Gold Death Aura"] = {
60614,
},
["Écrase-bogues"] = {
60620,
},
["Toute-puissance supérieure"] = {
60621,
},
["Brassards nérubiens"] = {
60622,
},
["Heaume nérubien"] = {
60624,
},
["Dalaran - Sewer Arena - Death Auras Maxed Out"] = {
60625,
},
["Frappe nécrotique"] = {
60626,
70659,
71951,
73975,
115803,
223829,
233408,
246248,
352848,
},
["Jambières du sombre nérubien"] = {
60627,
},
["Plastron du sombre nérubien"] = {
60629,
},
["Marcheglace en écailles"] = {
60630,
},
["Cape des vents rudes"] = {
60631,
},
["Cape de frappe-glace"] = {
60637,
},
["Vengeance crépusculaire"] = {
60639,
},
["Cape durable en peau de nérubien"] = {
60640,
},
["Sac des poches infinies"] = {
60643,
},
["Frappe-de-Mort"] = {
60644,
},
["Cuirasse coup-de-rasoir"] = {
60649,
},
["Sceau de Dalaran en titane"] = {
60650,
},
["Spallières virulentes"] = {
60651,
},
["Brassards du fléau des aigles"] = {
60652,
},
["Cancel Ride Vehicle Aura"] = {
60654,
},
["Chaperon du choc nocturne"] = {
60655,
},
["Ceinturon du choc nocturne"] = {
60658,
},
["Jambières des frappes viscérales"] = {
60660,
},
["Gantelets hydroglycérinés"] = {
60665,
},
["Souliers en écailles de jorm"] = {
60666,
},
["Écraseur"] = {
60668,
445861,
},
["Cuirasse écaille-sauvage"] = {
60669,
},
["Spallières corne-pure"] = {
60671,
},
["Icecrown Bomber. Airship Shield, on self"] = {
60674,
},
["Morsure de peste"] = {
60678,
90789,
182888,
197358,
236810,
319370,
},
["Création de la thèse"] = {
60679,
60680,
60681,
},
["Explosion nauséabonde"] = {
60684,
},
["Massacre"] = {
60691,
82848,
206315,
253384,
281001,
320013,
320455,
320456,
323785,
330049,
330068,
330077,
330089,
330116,
330137,
330138,
330263,
333111,
336163,
336164,
339326,
1258602,
},
["Caractéristiques puissantes"] = {
60692,
60694,
},
["Masque d'éviscérateur"] = {
60697,
},
["Protège-épaules d'éviscérateur"] = {
60702,
},
["Corselet d'éviscérateur"] = {
60703,
},
["Manchettes d'éviscérateur"] = {
60704,
},
["Gantelets d'éviscérateur"] = {
60705,
},
["Sangle d'éviscérateur"] = {
60706,
},
["Toute-puissance excellente"] = {
60707,
},
["Affaiblissement de l'armure"] = {
60708,
},
["MOTI, Redux: Past You's Whisper to Controller - Random"] = {
60709,
},
["Garde-jambes d'éviscérateur"] = {
60711,
},
["Bottines d'éviscérateur"] = {
60712,
},
["Visual: Grab On"] = {
60713,
},
["Puissance des sorts renforcée"] = {
60714,
},
["Protège-front surjeté"] = {
60715,
},
["Spallières surjetées"] = {
60716,
},
["Corselet surjeté"] = {
60718,
},
["Brassards surjetés"] = {
60720,
},
["Protège-mains surjetés"] = {
60721,
},
["Ceinture surjetée"] = {
60723,
},
["Jambières surjetées"] = {
60725,
},
["Bottes surjetées"] = {
60727,
},
["Heaume viveflèche"] = {
60728,
},
["Garde-épaules viveflèche"] = {
60729,
},
["Haubert viveflèche"] = {
60730,
},
["Brassards viveflèche"] = {
60731,
},
["Gantelets viveflèche"] = {
60732,
},
["Ceinture viveflèche"] = {
60734,
},
["Jambières viveflèche"] = {
60735,
},
["Bottes viveflèche"] = {
60737,
},
["Couronne de l'orageux"] = {
60743,
},
["Epaulières de l'orageux"] = {
60746,
},
["Haubert de l'orageux"] = {
60747,
},
["Garde-poignets de l'orageux"] = {
60748,
},
["Poignes de l'orageux"] = {
60749,
},
["Ceinture de l'orageux"] = {
60750,
},
["Garde-jambes de l'orageux"] = {
60751,
},
["Croquenots de l'orageux"] = {
60752,
},
["Send hate to unit"] = {
60753,
},
["Garde-jambes mutilateurs de géants"] = {
60754,
},
["Brassards mutilateurs de géants"] = {
60755,
},
["Cuirasse du revenant"] = {
60756,
},
["Bottines du revenant"] = {
60757,
},
["Spallières en tisse-troll"] = {
60758,
},
["Ceinturon en tisse-troll"] = {
60759,
},
["Garde-jambes donneterre"] = {
60760,
},
["Bottes donneterre"] = {
60761,
},
["Puissance des sorts excellente"] = {
60767,
},
["Saut au sud"] = {
60783,
},
["Rescue Craft - Pick up Fallen Pilot"] = {
60784,
60817,
},
["Embarquer sur le navire de secours"] = {
60785,
},
["MOTI, Redux: Force Cast to Player of Summon Past You"] = {
60790,
},
["MOTI, Redux: Summon Past You"] = {
60791,
},
["Bond en arrière"] = {
60793,
},
["Cloaked Peeps Visual Aura"] = {
60796,
},
["Vitesse du singe"] = {
60798,
},
["Summon Rescue Craft, Alliance"] = {
60801,
},
["Broiement des mandibules"] = {
60802,
90908,
},
["Eject From Craft, Alliance"] = {
60805,
},
["MOTI, Redux: Past You's Whisper to Controller - Nozdormu"] = {
60807,
},
["Sur le navire de secours"] = {
60809,
},
["Visual: Thrust Spear"] = {
60810,
},
["MOTI, Redux: Past You's Whisper to Controller - Farewell"] = {
60811,
},
["MOTI, Redux: Past You's Despawn Timer"] = {
60812,
},
["WGA Phase"] = {
60815,
},
["Ejecter le passager de l'appareil"] = {
60816,
},
["Création des restes d'Alumeth"] = {
60820,
60822,
60823,
60824,
},
["Lié"] = {
60830,
77555,
151820,
162671,
193585,
256441,
262096,
274603,
285689,
288790,
312113,
317763,
327797,
469263,
},
["Restes d'Alumeth"] = {
60831,
},
["Gorille mécanobroyeur de poche"] = {
60832,
},
["Déferlante d'ombre"] = {
60833,
60835,
60848,
60849,
62659,
62660,
63277,
63721,
63722,
65269,
75902,
75903,
79056,
79117,
79118,
82755,
82756,
122744,
122753,
128203,
128205,
129132,
138862,
138863,
139312,
139351,
139353,
233217,
236445,
236790,
236792,
236806,
236807,
240015,
240017,
242633,
242635,
242636,
244974,
},
["Ping Alumeth Summon Bunny"] = {
60834,
},
["Reset Alumeth Bunny"] = {
60836,
},
["Bolide fiable en cuivre"] = {
60838,
},
["Mystery of the Infinite: Hourglass of Eternity Dies"] = {
60839,
},
["Mystery of the Infinite: Hourglass of Eternity Dies - Quest Fails"] = {
60840,
},
["Exposer l'armure"] = {
60842,
},
["Summon Rescue Craft, Horde"] = {
60843,
},
["Eject From Craft, Horde"] = {
60844,
},
["Fiole corrosive"] = {
60846,
313108,
},
["Séquence d'explosion de véhicule aérien"] = {
60852,
},
["Explosion de véhicule aérien"] = {
60853,
},
["Airship Explodes, BIG"] = {
60855,
},
["Tourelle à fusées TF-Xplosives"] = {
60856,
},
["Drain Soul Visual"] = {
60857,
},
["Lance-roquettes"] = {
60859,
135200,
135206,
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
["Airship Explodes, HUGE"] = {
60860,
},
["Airship Explodes with fireball"] = {
60861,
},
["Fly State Visual"] = {
60865,
},
["Écrasement puissant"] = {
60868,
212337,
},
["Frappe assommante"] = {
60870,
76716,
},
["Nesingwary 4000"] = {
60874,
},
["Pointe dentelée"] = {
60876,
},
["WGA Detect Invis"] = {
60877,
},
["WGA Invis"] = {
60878,
},
["Cosmetic Enchant Cast"] = {
60888,
},
["Tir de flammes"] = {
60890,
142449,
468128,
},
["Recherches en alchimie du Norfendre"] = {
60893,
},
["Écraser le bouclier"] = {
60897,
60899,
},
["Portal Effect: Naz'anak Exit"] = {
60905,
},
["[DND] Dalaran - Shop Keeper Greeting"] = {
60909,
60912,
60913,
60917,
61354,
},
["Sortie terminée"] = {
60918,
},
["Avalanche de pierres"] = {
60919,
60923,
82738,
},
["Player Finished Sortie (DND)"] = {
60920,
},
["Generic Quest Invisibility 3"] = {
60921,
},
["Generic Quest Invisibility Detection 3"] = {
60922,
},
["Necrotic Aura Pre Warning"] = {
60929,
},
["Smolder"] = {
60935,
},
["Smolder Banner"] = {
60938,
},
["Icecrown Airship - H - Attack - 02b Cannon Explosion, Shield"] = {
60942,
},
["WGA Invis Portal"] = {
60943,
},
["Sniper Shot Aura"] = {
60948,
},
["Cosmetic Fire Cast"] = {
60958,
},
["Extraction !"] = {
60959,
},
["Quest Credit - Bombardment Infantry"] = {
60961,
},
["Conduire une tour-canon"] = {
60962,
},
["See Quest Brann Bronzebeard (TOI)"] = {
60963,
},
["Quest Credit to Player - Bombardment Infantry"] = {
60965,
},
["Conduire un véhicule de Joug-d’Hiver"] = {
60968,
},
["Tapis volant"] = {
60969,
61451,
},
["Tapis volant magnifique"] = {
60971,
61309,
},
["Quest Credit - Bombardment Captain"] = {
60972,
},
["Quest Credit to Player - Bombardment Captain"] = {
60973,
},
["Nuage inquiétant"] = {
60977,
60978,
60984,
},
["Quest Credit - Bombardment Gargoyle"] = {
60979,
},
["Quest Credit - Bombardment Frost Wyrm"] = {
60980,
},
["Quest Credit to Player - Bombardment Gargoyle"] = {
60981,
},
["Quest Credit to Player - Bombardment Frost Wyrm"] = {
60982,
},
["Fusée brillante"] = {
60983,
},
["Sombre éclair"] = {
60985,
223939,
223944,
223946,
},
["Médaillon d'héroïsme"] = {
60986,
},
["Invocation d'un nuage inquiétant"] = {
60987,
},
["Baudrier glaciaire"] = {
60990,
},
["Robe glaciaire"] = {
60993,
},
["Mules glaciaires"] = {
60994,
},
["Gilet polaire"] = {
60996,
},
["Corde polaire"] = {
60997,
},
["Bottes polaires"] = {
60998,
},
["Corselet glacécaille"] = {
60999,
},
["Ceinture glacécaille"] = {
61000,
},
["Player Summon Bunny 01"] = {
61001,
},
["Bottes glacécaille"] = {
61002,
},
["Clé de l'iris de focalisation"] = {
61003,
},
["Clé héroïque de l'iris de focalisation"] = {
61004,
},
["Summon PC Bunny 01"] = {
61007,
},
["Corselet plaie-de-glace"] = {
61008,
},
["Ceinturon plaie-de-glace"] = {
61009,
},
["Bottines plaie-de-glace"] = {
61010,
},
["Aura d'illumination améliorée"] = {
61011,
},
["Iris ouvert"] = {
61012,
},
["Renforcer la lame runique"] = {
61015,
336894,
},
["Lame runique renforcée"] = {
61016,
},
["Player Summon Bunny 02"] = {
61018,
},
["Bolide véloce en cuivre"] = {
61021,
},
["Bolide lourd en cuivre"] = {
61022,
},
["Alexstrasza's Gift Visual"] = {
61023,
},
["Summon PC Bunny 02"] = {
61026,
},
["Icecrown Airship - H - Attack - Cannon Ball Drop"] = {
61027,
},
["Alexstrasza's Gift Beam"] = {
61028,
},
["Camera Shake - Tremor (Short)"] = {
61029,
},
["Train miniature"] = {
61031,
61551,
},
["Meule de vieux dalaran piquant"] = {
61033,
},
["Création de vieux dalaran piquant"] = {
61034,
},
["Meule d'emmental de Dalaran"] = {
61035,
},
["Création d'Emmental de Dalaran"] = {
61036,
},
["Pain frais de Dalaran"] = {
61038,
},
["Création d'une tranche de pain frais de Dalaran"] = {
61039,
},
["Doigts des damnés"] = {
61040,
},
["Poing brutal"] = {
61041,
},
["Fracas mortel"] = {
61042,
},
["Le retour de Sindragosa"] = {
61043,
},
["Bouteille de Dalaran rouge"] = {
61045,
},
["Création de Verre de Dalaran rouge"] = {
61046,
},
["Bouteille de Dalaran blanc"] = {
61047,
},
["Création de Verre de Dalaran blanc"] = {
61048,
},
["Bouteille de Dalaran rouge grand cru"] = {
61050,
},
["Création de Verre de Dalaran rouge grand cru"] = {
61051,
},
["Fût de Dalaran blanc"] = {
61052,
},
["Fût de Dalaran rouge"] = {
61053,
},
["Eye of Eternity Zone Aura"] = {
61054,
},
["Invocation d'araignées des ossements"] = {
61055,
61056,
},
["Fût de Dalaran rouge grand cru"] = {
61057,
},
["Bouteille de Dalaran rouge épanoui"] = {
61063,
},
["Création de Verre de Dalaran rouge épanoui"] = {
61064,
},
["Fût de Dalaran rouge épanoui"] = {
61067,
},
["Dégagement putride"] = {
61080,
},
["Esprits des damnés"] = {
61082,
126420,
},
["Arthas 1 Forcecast"] = {
61083,
},
["Invocation d'une lame runique dansante"] = {
61086,
},
["Horde de zombies"] = {
61088,
61089,
61098,
61099,
},
["Combattre le feu"] = {
61093,
},
["Déflagration de peste"] = {
61095,
73079,
78367,
194425,
},
["Incarnation"] = {
61097,
61108,
117679,
412761,
421830,
421831,
431905,
},
["Morts confirmées"] = {
61100,
},
["Cœur percé"] = {
61101,
},
["Méca-coup de pied"] = {
61110,
65071,
133169,
},
["Pierced Heart Dummy"] = {
61113,
},
["Disparition d'Arthas"] = {
61114,
},
["Chute sur le ventre"] = {
61115,
125384,
130677,
131089,
},
["Calligraphie de la hache du maître"] = {
61117,
},
["Calligraphie de la roche du maître"] = {
61118,
},
["Calligraphie du pinacle du maître"] = {
61119,
},
["Calligraphie de l'orage du maître"] = {
61120,
},
["Despawn Brann"] = {
61121,
},
["Ingérer"] = {
61123,
61124,
},
["Souffle chancreux"] = {
61125,
332646,
},
["Explosion de chancre"] = {
61126,
},
["Victoires signalées"] = {
61127,
},
["Flétrissure"] = {
61130,
},
["Capuche de sectateur"] = {
61131,
},
["Coup de volée"] = {
61133,
222476,
223396,
255996,
256624,
257056,
427667,
427669,
427671,
1224287,
1224289,
1294785,
1294795,
1294796,
1294878,
1302101,
1302102,
},
["Coup hystérique"] = {
61143,
},
["Avalanche de braises"] = {
61145,
61147,
61149,
61150,
61153,
},
["Summon Airship, Long"] = {
61151,
61152,
},
["Create Strand of the Ancients Mark of Honor (Loser)"] = {
61159,
},
["Create Strand of the Ancients Mark of Honor (WInner)"] = {
61160,
},
["Frappe enveloppante"] = {
61162,
},
["Icefang Prep Aura"] = {
61169,
},
["Eteindre le feu"] = {
61172,
78369,
87250,
87269,
115882,
119443,
161761,
},
["Eteindre le feu (tentative)"] = {
61173,
},
["Glissade"] = {
61174,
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
360868,
391295,
},
["Bombardier tué"] = {
61176,
},
["Periodic Proto-Landing Z"] = {
61179,
},
["Begin Approach Z"] = {
61180,
},
["Surcharge chancreuse"] = {
61181,
},
["Répulsion"] = {
61182,
206860,
214022,
216682,
217808,
439527,
468561,
1245888,
1250968,
1263528,
1269902,
1332069,
1332070,
},
["Pointe de vitesse permanente"] = {
61183,
},
["Morsure gelée"] = {
61185,
61186,
},
["Stun (Permanent)"] = {
61204,
74653,
157416,
},
["Cooldown: Creature Special 1 (7s)"] = {
61207,
},
["Fjorn's Anvil - Quest Invisibility 3"] = {
61208,
},
["Fjorn's Anvil - See Quest Invisibility 3"] = {
61209,
},
["Align Disk Aggro"] = {
61210,
},
["Hurlement de glace"] = {
61211,
61881,
},
["Complete Strand of the Ancients Daily Quest"] = {
61213,
},
["Snorri Casts - See Quest Invisibility 3"] = {
61218,
},
["Snorri See Invis Delay"] = {
61226,
},
["Griffon neigeux cuirassé"] = {
61229,
},
["Coursier du vent bleu cuirassé"] = {
61230,
},
["Portal Opened Visual"] = {
61236,
},
["Invocation d'un serre-du-ciel du Repos du ver"] = {
61240,
},
["Wyrmrest Skytalon Ride Periodic"] = {
61244,
},
["Wyrmrest Skytalon Ride"] = {
61245,
},
["Potion de soins en intraveineuse"] = {
61247,
61263,
},
["Puissance de Ténébron"] = {
61248,
},
["Réduction du temps de recharge de Strangulation"] = {
61250,
},
["Puissance de Vespéron"] = {
61251,
},
["Dégâts d’Estropier"] = {
61252,
},
["Dans un bombardier"] = {
61253,
},
["Volonté de Sartharion"] = {
61254,
},
["Réduction du temps de recharge des pièges"] = {
61255,
},
["Régénération de la focalisation augmentée"] = {
61256,
},
["Runic Power Back on Snare/Root"] = {
61257,
},
["Retour runique"] = {
61258,
},
["Quest Credit to Player - War Machine"] = {
61259,
},
["Régénération des points de vie en intraveineuse"] = {
61267,
},
["War Machine Explodes Sequence"] = {
61270,
},
["Arcanum du gladiateur sauvage"] = {
61271,
},
["Némésis du généralissime"] = {
61280,
},
["Ordres de vol"] = {
61281,
},
["Mission terminée"] = {
61282,
203855,
},
["World Generic Dismount/Cancel Shapeshift"] = {
61286,
105381,
},
["Scriptcast Drake-Summon"] = {
61287,
},
["Balai emprunté"] = {
61289,
},
["[DND] Has a Borrowed Broom"] = {
61292,
},
["Proto-drake vert"] = {
61294,
},
["[DND] Dalaran Intellect"] = {
61296,
},
["NPC Cloak"] = {
61297,
68604,
},
["Dévoiler"] = {
61298,
68608,
},
["Temps de recharge global"] = {
61304,
337502,
},
["Ecusson de mérite du Kirin Tor"] = {
61306,
},
["Ecusson de mérite du Repos du ver"] = {
61308,
},
["Ecusson de mérite de la Croisade d’argent"] = {
61311,
},
["Ecusson de mérite de la Lame d’ébène"] = {
61312,
},
["Chargeur de fusées d'urgence"] = {
61313,
},
["Quest Credit 8346"] = {
61314,
},
["Increased Lava Burst Strike"] = {
61318,
},
["Jokkum Scriptcast"] = {
61319,
},
["Generic Quest Invisibility Detection 1 ON TARGET"] = {
61320,
},
["Item - Holy Shock Increased Healing"] = {
61322,
},
["Shield of the Righteous Damage"] = {
61323,
},
["Increased Lava Burst"] = {
61325,
},
["Forcecast Brann Phase Removal"] = {
61327,
},
["Toute-puissance de combat"] = {
61329,
},
["Scintillement de heaume gigantesque"] = {
61333,
},
["Extra Large Helm Sparkle"] = {
61334,
},
["Disenchant Visual"] = {
61335,
88962,
},
["Bière frénécœur"] = {
61340,
},
["Inside Cloak Dome 2 (DND)"] = {
61342,
},
["Dominer"] = {
61343,
133774,
351758,
},
["Dominé"] = {
61344,
165225,
165230,
248597,
280840,
},
["Forcecast World Phase 2"] = {
61347,
},
["Oisillon pique-bœuf"] = {
61348,
},
["Oisillon pique-bœuf blanc"] = {
61349,
},
["Proto-drakonnet"] = {
61350,
},
["Jeune cobra"] = {
61351,
},
["Soigne parfois en cas de critique"] = {
61356,
},
["Pingoui"] = {
61357,
},
["Infra-green Vision, Visual Only (DND)"] = {
61358,
},
["Téléportation éclair"] = {
61361,
},
["Création d'un morceau de permagivre"] = {
61363,
},
["[DND] Smoke Trail"] = {
61364,
},
["Infra-green Turbine (DND)"] = {
61366,
},
["Waiting for Airship, Visual"] = {
61372,
},
["Bomber Granted (DND)"] = {
61373,
},
["Waiting for Airship, Horde, Self (DND)"] = {
61377,
},
["[DND] Dalaran - Book_Dwarf_01 Visual"] = {
61378,
},
["Violent coup chargé"] = {
61380,
209495,
224570,
297254,
297256,
297430,
400777,
405825,
408403,
},
["Ice Missile State"] = {
61392,
},
["See Hodir's Spear Primer"] = {
61395,
},
["[DND] Dalaran - Book Return"] = {
61397,
},
["Wear Winter Veil Hat, Green (DND)"] = {
61398,
},
["Wear Winter Veil Hat, Red (DND)"] = {
61399,
},
["Wear Winter Veil Hat, Red, Self (DND)"] = {
61400,
},
["Wear Winter Veil Hat, Green, Self (DND)"] = {
61401,
},
["[DND] Dalaran - Book_Human_01 Visual"] = {
61403,
},
["[DND] Dalaran - Book_Human_03 Visual"] = {
61404,
},
["[DND] Dalaran - Book_Human_04 Visual"] = {
61405,
},
["[DND] Dalaran - Book_Troll_02 Visual"] = {
61406,
},
["Apprendre la technique"] = {
61414,
},
["Cascade de pétales d'ébène"] = {
61415,
},
["Tuer les guetteurs"] = {
61416,
},
["Effet portail : le salon Violet"] = {
61419,
134619,
},
["Effet portail : la citadelle Pourpre"] = {
61420,
},
["Fonte"] = {
61422,
88424,
332413,
451095,
466695,
466703,
466710,
},
["Voyager à dos de mammouth"] = {
61423,
},
["Mammouth de voyage de la toundra"] = {
61424,
61425,
61447,
},
["Esprit infini"] = {
61426,
},
["Vitesse infinie"] = {
61427,
},
["Pouvoir infini"] = {
61428,
139189,
342370,
1232454,
1250552,
1250717,
1250750,
1250751,
1250753,
1250757,
1250760,
1252790,
1257586,
},
["[DND] Dalaran - Pet Despawn"] = {
61430,
},
["[DND] Dalaran - No Pets Aura"] = {
61431,
},
["[DND] Dalaran - Pet Despawn Delay Aura"] = {
61432,
},
["Pouls de Nass"] = {
61438,
},
["Demander à Hakmud de partir"] = {
61440,
},
["Demander à Gnimo de partir"] = {
61441,
},
["Demander à Drix de partir"] = {
61449,
},
["Demander à Mojodishu de partir"] = {
61450,
},
["Zombie meurt"] = {
61454,
},
["Evil Teleport Visual Only"] = {
61456,
100927,
},
["Familier du Kirin Tor"] = {
61457,
61472,
61478,
61479,
61486,
},
["Saurfang Slow Down (DND)"] = {
61458,
},
["Grand mammouth de guerre noir"] = {
61465,
61466,
61467,
},
["Lunette à réfracteur en diamant taillé"] = {
61468,
61471,
},
["ZP - Effects - Dispel Mechanics (DND)"] = {
61473,
},
["Résistance au Givre augmentée : 20"] = {
61477,
},
["Tatjana Dummy"] = {
61484,
},
["Tirion's Gambit Event Credit"] = {
61487,
},
["Copy of Access Control Console"] = {
61488,
},
["Drakuru Despawn Blightblood"] = {
61492,
},
["[DND] First Aid"] = {
61493,
94355,
},
["I'm a Turret (DND)"] = {
61497,
},
["I'm a Shield (DND)"] = {
61498,
},
["I'm a Launcher (DND)"] = {
61499,
},
["Turbo Vehicle (DND)"] = {
61511,
},
["Jettison Passenger (DND)"] = {
61523,
},
["Téléportation du traqueur"] = {
61524,
61537,
},
["Summon Budd PET"] = {
61544,
},
["Force Cast Budd PET Summon"] = {
61545,
},
["Coup de clé"] = {
61552,
},
["Frappe d'aile"] = {
61554,
},
["Noueur cristallin"] = {
61555,
},
["Enchevêtrer"] = {
61556,
},
["Invocation d'un noueur cristallin"] = {
61564,
},
["Esprits des égarés"] = {
61571,
},
["Bannière de l'Alliance"] = {
61573,
},
["Bannière de la Horde"] = {
61574,
70535,
79064,
81679,
82259,
86591,
87093,
133801,
134106,
135871,
178685,
178687,
178688,
178689,
193926,
270445,
1246072,
},
["Marteau-de-fureur"] = {
61575,
61576,
},
["Lightning Marker Visual"] = {
61585,
},
["Lightning Marker Visual Effect"] = {
61586,
},
["Peste vivante"] = {
61587,
},
["Harpon flamboyant"] = {
61588,
},
["Peste ignoble"] = {
61589,
},
["Ame démoniaque"] = {
61595,
163073,
208195,
},
["[DND] Throw Axe"] = {
61602,
},
["Bombardier de Harry"] = {
61604,
61605,
},
["Marque de sang"] = {
61606,
61607,
206940,
206945,
224044,
224057,
253553,
305822,
1284503,
1284505,
1284506,
},
["Clear Twilight Torment"] = {
61608,
},
["Vipère vicieuse"] = {
61609,
},
["De l'autre côté"] = {
61611,
},
["Invocation de votre cadavre"] = {
61612,
},
["Résurrection de Gan'jo"] = {
61613,
},
["Invocation de Tabitha"] = {
61615,
},
["Invocation de Clabaudeur"] = {
61616,
},
["Halo lumineux"] = {
61617,
},
["Tentacules"] = {
61618,
61619,
},
["Cœur qui saigne"] = {
61620,
},
["Arthas 2"] = {
61622,
},
["Arthas 3"] = {
61625,
},
["Arthas 2 Forcecast"] = {
61626,
},
["Arthas 3 Forcecast"] = {
61627,
},
["Synch Ship with Turret"] = {
61629,
},
["Increased Spell Power 26"] = {
61633,
},
["Teleport To Zone In"] = {
61637,
},
["Loaner Vehicle Speed"] = {
61646,
},
["[DND] Shoot Bow"] = {
61647,
},
["Aspect du caméléon"] = {
61648,
210757,
},
["[DND] Dalaran Well Teleport Aura"] = {
61652,
},
["Disparition de la faille"] = {
61665,
},
["Gloire de croisé"] = {
61671,
},
["Z Check"] = {
61678,
},
["Regard enrageant"] = {
61695,
},
["Vol d’œuf du Jardin des nobles"] = {
61699,
},
["Points d'honneur +150"] = {
61700,
},
["Marche furtive"] = {
61704,
},
["Summon Noblegarden Bunny Waypoint"] = {
61706,
},
["Pouls de Malmortis"] = {
61707,
},
["Summon Noblegarden Bunny"] = {
61708,
},
["Summon Noblegarden Bunny Aura"] = {
61709,
},
["Summon Noblegarden Bunny Visual"] = {
61710,
},
["Summon Noblegarden Bunny Controller"] = {
61712,
},
["Summon Noblegarden Bunny Shimmer"] = {
61713,
},
["Costume de lapin"] = {
61716,
},
["Branche en fleurs"] = {
61717,
},
["Pondre un œuf du Jardin des nobles"] = {
61718,
},
["Aura de ponte d’œuf du Jardin des nobles"] = {
61719,
},
["Méditation récente"] = {
61720,
},
["Nature Portal State"] = {
61722,
},
["Spring Rabbit Periodic"] = {
61723,
},
["Spring Rabbit Jump"] = {
61724,
},
["Lapin du printemps"] = {
61725,
},
["Spring Rabbit Wander"] = {
61726,
},
["Summon Baby Bunny"] = {
61727,
},
["Spring Rabbit In Love"] = {
61728,
},
["Threat Proc"] = {
61732,
61733,
94466,
94467,
},
["Lapin du Jardin des nobles"] = {
61734,
227113,
},
["Désillusionné"] = {
61735,
},
["Summon Baby Bunny Flowers"] = {
61736,
},
["Illidan Kill Credit"] = {
61748,
},
["Illidan Kill Credit Master"] = {
61752,
},
["Jump Get Master's Loc"] = {
61753,
},
["Création d'un éclat de rêve"] = {
61755,
},
["Faire signe à une dinde"] = {
61767,
},
["La dinde commence à brûler"] = {
61768,
},
["La dinde brûle"] = {
61769,
},
["Summon Plump Turkey Bunny"] = {
61771,
},
["Summon Plump Turkey Bunny Aura"] = {
61772,
},
["Dinde dodue"] = {
61773,
},
["Augmentation de la portée de Jugement"] = {
61776,
},
["Serres faucheuses"] = {
61778,
},
["Revenge for the Vargul: Challenge Issued Kill Credit"] = {
61779,
},
["Plumes de dinde"] = {
61781,
},
["Se régaler de dinde"] = {
61784,
},
["Se régaler de canneberges"] = {
61785,
},
["Se régaler de patates douces"] = {
61786,
},
["Se régaler de tarte"] = {
61787,
},
["Se régaler de farce"] = {
61788,
},
["Passer le plat"] = {
61789,
},
["Téléportation de Skadi"] = {
61790,
},
["Serveur de canneberges"] = {
61793,
},
["Serveur de tarte"] = {
61794,
},
["Serveur de farce"] = {
61795,
},
["Serveur de dinde"] = {
61796,
},
["Serveur de patates douces"] = {
61797,
},
["Can Eat - Cranberries"] = {
61798,
},
["Can Eat - Pie"] = {
61799,
},
["Can Eat - Stuffing"] = {
61800,
},
["Can Eat - Turkey"] = {
61801,
},
["Can Eat - Sweet Potatoes"] = {
61802,
},
["PBTable onSpawn"] = {
61803,
},
["Une part de canneberges"] = {
61804,
61833,
},
["Une part de tarte"] = {
61805,
61838,
},
["Une part de farce"] = {
61806,
61836,
},
["Une part de dinde"] = {
61807,
61835,
},
["Une part de patates douces"] = {
61808,
61837,
},
["Ruée sur les œufs !"] = {
61810,
},
["Dozing Aura Delay"] = {
61812,
},
["Gavé de dinde"] = {
61813,
66291,
},
["Somnolence"] = {
61814,
388053,
},
["Printanisation !"] = {
61815,
},
["Au temps pour moi"] = {
61817,
},
["Manafrappé !"] = {
61819,
61834,
},
["Œuf vivement coloré"] = {
61820,
1216789,
},
["On Plate - Cranberries, Throw Visual"] = {
61821,
},
["On Plate - Turkey, Throw Visual"] = {
61822,
},
["On Plate - Stuffing, Throw Visual"] = {
61823,
},
["On Plate - Sweet Potatoes, Throw Visual"] = {
61824,
},
["On Plate - Pie, Throw Visual"] = {
61825,
},
["On Plate - Eat Visual"] = {
61826,
},
["Rifle the Bodies: Create Magehunter Personal Effects Cover"] = {
61832,
},
["Portions de canneberges"] = {
61841,
},
["Portions de dinde"] = {
61842,
},
["Portions de farce"] = {
61843,
},
["Portions de patates douces"] = {
61844,
},
["Portions de tarte"] = {
61845,
},
["L'Esprit du partage"] = {
61849,
},
["Mascotte assise"] = {
61853,
61854,
},
["Ourson du Blizzard"] = {
61855,
},
["Laisse de familier en ruban rouge"] = {
61856,
},
["Laisse d'Apollon"] = {
61857,
},
["Arena 1 Resil"] = {
61860,
61861,
},
["Tir de carabine à air comprimé"] = {
61862,
61866,
61880,
65577,
67532,
67533,
},
["Vérification de haut fait"] = {
61863,
72706,
72830,
72888,
99763,
101091,
139051,
139264,
148305,
356231,
389036,
392312,
451880,
1233487,
1276226,
1280939,
},
["Boule enflammée"] = {
61864,
61865,
62697,
66878,
},
["[PH] Squirt Gun"] = {
61868,
},
["Arrosage"] = {
61870,
273700,
274500,
428316,
1223971,
1242776,
1253015,
},
["Defend the Tree!: Summon Shade of Shadumbra"] = {
61872,
},
["Amourette de printemps"] = {
61875,
},
["Vrilles d'éclair"] = {
61883,
61884,
61886,
61887,
63485,
63486,
76366,
76855,
},
["Résidu crépusculaire"] = {
61885,
},
["Puissance accablante"] = {
61888,
64637,
90551,
133379,
136913,
137553,
139368,
171480,
189540,
189541,
197432,
201464,
206623,
206657,
206658,
206664,
206665,
206668,
211836,
211848,
211851,
211856,
211857,
211858,
211859,
211860,
211865,
211866,
211868,
211869,
211927,
211934,
219823,
221655,
221656,
228770,
237139,
245404,
266180,
271705,
271711,
282914,
314826,
320780,
320782,
320785,
320786,
329605,
329607,
329831,
336225,
342359,
350146,
351064,
351086,
351108,
353242,
387279,
387283,
389011,
422594,
425017,
425018,
425022,
462813,
1225802,
1228502,
1228506,
1228510,
1270330,
},
["Fusion"] = {
61889,
68392,
98646,
98649,
99875,
136479,
140896,
277986,
352589,
363408,
363955,
364035,
364038,
365324,
365325,
366309,
366312,
389878,
419184,
419185,
419326,
423480,
423482,
451589,
451591,
462941,
1217954,
1217964,
},
["Haute tension"] = {
61890,
61892,
63498,
63525,
63526,
260890,
338131,
378257,
378258,
461248,
461524,
461525,
1220977,
1220979,
1220985,
},
["Spirit Particles (green - Base)"] = {
61894,
},
["Praire"] = {
61898,
},
["Force Reaction 1"] = {
61899,
88235,
229930,
},
["Coup de poing fusion"] = {
61903,
63493,
},
["Random Aggro Periodic (5 sec)"] = {
61906,
},
["Random Aggro Effect"] = {
61907,
},
["Random Aggro Periodic (10 sec)"] = {
61910,
},
["On Plate - Cranberries, Throw Visual, Bounce"] = {
61925,
},
["On Plate - Pie, Throw Visual, Bounce"] = {
61926,
},
["On Plate - Stuffing, Throw Visual, Bounce"] = {
61927,
},
["On Plate - Turkey, Throw Visual, Bounce"] = {
61928,
},
["On Plate - Sweet Potatoes, Throw Visual, Bounce"] = {
61929,
},
["Vision en mode dinde"] = {
61931,
},
["Lightning Channel Pre-fight Visual"] = {
61942,
},
["Invocation de gel instantané"] = {
61970,
61989,
},
["Permanent Feign Death (Drowned + Stunned)"] = {
61971,
},
["Utiliser la corne d'abondance"] = {
61972,
},
["Rune de puissance"] = {
61973,
61974,
61975,
63513,
64320,
116011,
116014,
162112,
162113,
163299,
163301,
178775,
178776,
183158,
230249,
342130,
342172,
},
["isDead Check"] = {
61976,
},
["Robe de soirée"] = {
61980,
403604,
},
["Astéroïde"] = {
61984,
61985,
},
["Petit faon"] = {
61991,
},
["Improved Corruption and Immolate (Updated)"] = {
61992,
},
["Transfert amélioré"] = {
61995,
1244340,
},
["Faucon-dragon bleu"] = {
61996,
},
["Faucon-dragon rouge"] = {
61997,
},
["Réanimation d'un allié"] = {
61999,
},
["Stinker Periodic"] = {
62000,
},
["Stinker Passive"] = {
62001,
},
["Schlingo amoureux"] = {
62002,
},
["Black Hole Spawn Visual"] = {
62003,
},
["Schlingo au cœur brisé"] = {
62004,
},
["Appeau à dinde"] = {
62012,
},
["Cosmetic - Heartbroken"] = {
62013,
},
["Compteur de dindes"] = {
62014,
},
["[PH] Kill Counter Visual"] = {
62015,
},
["Charger l'orbe"] = {
62016,
},
["Rune d'invocation"] = {
62019,
62020,
62273,
236460,
236461,
236468,
236469,
236705,
236773,
},
["[PH] Kill Counter Visual Max"] = {
62021,
},
["Respiration profonde"] = {
62022,
},
["Faire craquer ses articulations"] = {
62023,
},
["Etirement"] = {
62024,
},
["Test of Strength 4"] = {
62025,
},
["Test of Strength Building"] = {
62026,
},
["Test of Strength Channel"] = {
62027,
},
["Test of Strength End Prerequisite"] = {
62028,
},
["Poumons remplis !"] = {
62029,
},
["Souffle pétrifiant"] = {
62030,
63980,
80942,
164913,
164914,
164949,
164950,
173175,
173176,
176470,
176473,
192269,
192270,
216065,
325030,
325031,
452926,
},
["Articulations craquées !"] = {
62031,
},
["Etiré"] = {
62032,
},
["Froid mordant"] = {
62038,
62039,
62188,
136917,
136991,
136992,
137579,
137580,
166057,
212647,
334678,
356666,
356667,
356668,
377056,
413330,
413331,
464340,
464341,
466326,
},
["Petite poupée de chiffon verte"] = {
62040,
},
["Évènements saisonniers – Haut fait d’invocation d’œuf du Jardin des nobles"] = {
62041,
},
["Midsummer - Ahune - DIES, Achievement"] = {
62043,
},
["Tarte à la citrouille"] = {
62044,
66036,
},
["Dinde rôtie"] = {
62045,
66037,
},
["Création d'une dinde entière"] = {
62047,
},
["Faucon du destin illidari"] = {
62048,
},
["Sauce aux canneberges"] = {
62049,
66035,
},
["Farce au pain épicé"] = {
62050,
66038,
},
["Patate douce confite"] = {
62051,
66034,
},
["Lightning Elemental Passive"] = {
62052,
63492,
},
["Peau fragile"] = {
62055,
},
["Poigne de pierre"] = {
62056,
62166,
63981,
63985,
64290,
64292,
84593,
377320,
},
["Choc de runes"] = {
62057,
62058,
62465,
},
["Holiday Mount Aura"] = {
62059,
},
["Monture festive"] = {
62061,
},
["Monture fêtarde de la fête des Brasseurs"] = {
62062,
},
["Contrôle de la tour"] = {
62064,
},
["Invocation d'une mule loyale"] = {
62067,
},
["Scare the Guano Out of Them!: Cast Spell 1 On Target's Master"] = {
62068,
},
["Test of Strength Result Anim"] = {
62072,
},
["Test of Strength Firework, small"] = {
62074,
},
["Test of Strength Firework, medium"] = {
62075,
},
["Mule de bât"] = {
62076,
255379,
371978,
},
["Test of Strength Firework, large"] = {
62077,
},
["Brassards de cyclone frénétique"] = {
62081,
},
["Bunny Firework Aura, large"] = {
62082,
},
["Bunny Firework Aura, medium"] = {
62083,
},
["Bunny Firework Aura, small"] = {
62084,
},
["L'épreuve de la Force"] = {
62085,
},
["Test of Strength, Channel Firework, large"] = {
62086,
},
["Fourberie d'infiltrateur"] = {
62088,
},
["Chaussures brillantes"] = {
62089,
},
["Création d'un paquet d'herbes bénies"] = {
62090,
},
["Paquet d'herbes bénies"] = {
62092,
},
["Coaxing the Spirits: Thundris Windweaver's spirit 1"] = {
62094,
},
["Injection de l'oracle"] = {
62103,
},
["Sarbacane de To'kini"] = {
62105,
},
["Tails Up: Summon Female Frost Leopard"] = {
62108,
},
["Tails Up: Aura"] = {
62109,
},
["Tails Up: Gender Master"] = {
62110,
},
["Douce surprise"] = {
62112,
},
["Force Foul Bear Carcass Sample"] = {
62113,
},
["Flot de connaissances"] = {
62114,
},
["Force des titans"] = {
62115,
},
["Tails Up: Summon Female Icepaw Bear"] = {
62116,
},
["Tails Up: Force Leopard Summon"] = {
62117,
},
["Tails Up: Force Bear Summon"] = {
62118,
},
["Main de rétribution"] = {
62124,
210487,
221710,
247956,
420095,
},
["Souffler dans le cor de fureur élémentaire"] = {
62125,
},
["Force Cast Horn of Elemental Fury"] = {
62128,
},
["Astres"] = {
62134,
},
["Téléportation à l'intérieur du fort Pourpre"] = {
62138,
62139,
},
["Captive Animal: Force Cast from Cage"] = {
62141,
},
["Déverrouillage de la cage d’animaux"] = {
62143,
},
["Captive Animal: Dummy from Player"] = {
62144,
},
["Coaxing the Spirits: Thundris Windweaver's spirit 2"] = {
62145,
},
["Vaillance indéfectible"] = {
62146,
},
["Augmentation de la défense de Toucher de glace"] = {
62147,
},
["Coaxing the Spirits: Thundris Windweaver's spirit 3"] = {
62149,
},
["Coaxing the Spirits: Sentinel Elissa Starbreeze's spirit 1"] = {
62150,
},
["Coaxing the Spirits: Sentinel Elissa Starbreeze's spirit 2"] = {
62151,
},
["Coaxing the Spirits: Sentinel Elissa Starbreeze's spirit 3"] = {
62152,
},
["Coaxing the Spirits: Taldan's spirit 1"] = {
62153,
},
["Coaxing the Spirits: Taldan's spirit 2"] = {
62154,
},
["Coaxing the Spirits: Taldan's spirit 3"] = {
62155,
},
["Coaxing the Spirits: Caylais Moonfeather's spirit 1"] = {
62156,
},
["Gargouille peau de pierre"] = {
62157,
333118,
},
["Rune de la gargouille peau de pierre"] = {
62158,
},
["Coaxing the Spirits: Caylais Moonfeather's spirit 2"] = {
62159,
},
["Coaxing the Spirits: Caylais Moonfeather's spirit 3"] = {
62160,
},
["Three Hammers to Break: Villain Aura"] = {
62164,
},
["Taxi to Venomspite Validate"] = {
62167,
},
["Purple New Instance Portal State"] = {
62170,
},
["[DND] Darkmoon Cannon Target Area Aura A"] = {
62171,
},
["Vient de tirer au canon !"] = {
62172,
},
["[DND] Darkmoon Cannon Target Area Aura B"] = {
62174,
},
["Joli coup !"] = {
62175,
},
["Bottes de fend-le-vent"] = {
62176,
},
["Jambières de fend-le-vent"] = {
62177,
},
["Darkmoon Cannon Target Area Aura C"] = {
62178,
},
["Manqué !"] = {
62179,
},
["[DND] Landing Result!"] = {
62180,
},
["Smoking du printemps"] = {
62181,
},
["Activate Lightning Orb Periodic"] = {
62184,
},
["Black Hole Trigger"] = {
62185,
1290069,
},
["Orbe de foudre chargé"] = {
62186,
},
["Atterrissage !"] = {
62187,
},
["Invocation d'un trou noir"] = {
62189,
},
["Call Down the Thunder: Spirit Passenger Aura"] = {
62191,
},
["Cosmetic - Ribbon Trail State Visual"] = {
62192,
101511,
105561,
110643,
120522,
},
["Call Down the Thunder: Spirit Channel"] = {
62193,
},
["Call Down the Thunder: Spirit Explosion"] = {
62194,
},
["Call Down the Thunder: Vortex Bunny Whirlwind"] = {
62197,
},
["Plaque en titane"] = {
62201,
62202,
},
["Rayon de soleil instable"] = {
62207,
62211,
62216,
62221,
62243,
62449,
62450,
62866,
62868,
62921,
64088,
},
["Photosynthèse"] = {
62209,
274902,
278185,
278186,
278188,
},
["Reflet du nom"] = {
62214,
283706,
378145,
389246,
},
["Éruptions de mana"] = {
62215,
},
["Effacer arc éclair"] = {
62222,
},
["Bunny Firework Aura, controller"] = {
62223,
},
["Longe du Vortex"] = {
62232,
},
["Souffle foudroyant instable"] = {
62238,
},
["Flux de Brillefeuille"] = {
62239,
62251,
62252,
62262,
},
["Éruption solaire"] = {
62240,
62920,
64087,
165287,
165288,
1253367,
1254329,
1254330,
1254332,
1281876,
},
["Champ paralysant"] = {
62241,
63540,
},
["Prisme glacial"] = {
62242,
},
["Boulet de canon !"] = {
62244,
},
["Brightleaf Flux CD"] = {
62255,
},
["Garde de titan"] = {
62257,
},
["Cooldown: Creature Special 1 (2s)"] = {
62258,
},
["Brightleaf Flux CD 2"] = {
62260,
},
["[DND] Tonk Target Tracker"] = {
62264,
},
["Pisteur de cible de chariotte"] = {
62265,
},
["Trigger 3 Adds"] = {
62266,
},
["Rune de mort"] = {
62269,
63490,
},
["Amplificateurs de soins incassables"] = {
62271,
},
["Etincelle de Raelorasz"] = {
62272,
},
["Bouclier des runes"] = {
62274,
62277,
63489,
63967,
},
["Racines de fer"] = {
62275,
62282,
62283,
62284,
62438,
62439,
62861,
62862,
62929,
62930,
63598,
64229,
},
["Fourreau de foudre"] = {
62276,
},
["Chargeur d'orbe de foudre"] = {
62278,
},
["Tonk Target Participant"] = {
62280,
},
["Auto-destruction de la cible"] = {
62281,
},
["Essaim épineux"] = {
62285,
62931,
63239,
63552,
64060,
64071,
64072,
64073,
},
["Goudron"] = {
62286,
62287,
111731,
111732,
111733,
111734,
111735,
115613,
377695,
377703,
},
["Goudron (passif)"] = {
62288,
},
["Call Down the Thunder: Spirit Channel Effect"] = {
62291,
},
["Choc cosmique"] = {
62293,
62295,
62301,
62304,
62311,
64596,
64597,
64598,
252630,
252634,
366689,
},
["Spotlight (Red)"] = {
62296,
},
["Fureur de Hodir"] = {
62297,
62533,
},
["Dummy Attack"] = {
62298,
},
["Cosmic Smash Visual State"] = {
62300,
},
["Ride Vehicle (Scales w/ Gear)"] = {
62309,
62455,
65030,
65031,
},
["Call Down the Thunder: Vortex Beam"] = {
62313,
},
["Cosmetic - Abolish Magic (visual only)"] = {
62314,
},
["Tir acéré"] = {
62318,
217200,
246152,
284228,
284253,
284254,
284255,
284257,
284258,
325234,
420474,
1282660,
1302769,
},
["Aura de célérité"] = {
62320,
221741,
221744,
},
["Bouclier de runes"] = {
62321,
62529,
227594,
227595,
227596,
227597,
227598,
346057,
346097,
},
["Frappe de runes"] = {
62322,
},
["Harponnage"] = {
62323,
62794,
153701,
259821,
259823,
295171,
355179,
355282,
355283,
430036,
430037,
430039,
472490,
},
["Mauvais coup"] = {
62326,
},
["Éclair runique"] = {
62327,
62445,
199770,
199823,
},
["Guérison runique"] = {
62328,
62446,
},
["Frappe de bouclier"] = {
62332,
62420,
151010,
155575,
158658,
203360,
204041,
204311,
204312,
204313,
204319,
241774,
345109,
345188,
345189,
1217857,
},
["Hookshot Aura"] = {
62336,
},
["Ecorce pétrifiée"] = {
62337,
62379,
62933,
164713,
},
["Barrière runique"] = {
62338,
280010,
280132,
287976,
287978,
},
["Passager chargé"] = {
62340,
},
["Lance sonique"] = {
62342,
80555,
},
["Poings de pierre"] = {
62344,
162348,
162349,
456438,
},
["Bouffée de vapeur"] = {
62346,
62355,
64871,
64872,
67797,
67798,
160194,
160195,
183923,
213046,
248783,
},
["Black Hole Target Visual"] = {
62348,
},
["Tartare de worg"] = {
62350,
},
["Os brisés"] = {
62354,
62356,
149537,
157354,
},
["En fusion"] = {
62373,
62530,
62531,
},
["Poursuivi"] = {
62374,
},
["Bélier ravageur"] = {
62376,
156643,
156646,
394312,
394313,
},
["Puppet Strings 1"] = {
62377,
},
["Puppet Strings 2"] = {
62378,
},
["Fragile"] = {
62382,
119858,
119925,
187714,
187716,
187793,
192517,
201523,
214964,
236422,
270063,
374504,
374557,
386744,
386746,
386749,
386752,
396379,
396380,
436578,
436580,
436581,
436582,
462734,
1244248,
1249705,
},
["Calligraphie supérieure du gladiateur"] = {
62384,
},
["Essence de Brillefeuille"] = {
62385,
62968,
65585,
65761,
},
["Essence d'Ecorcepierre"] = {
62386,
65590,
},
["Essence de Branchefer"] = {
62387,
62713,
65586,
},
["Portée de téléportation"] = {
62388,
},
["Invocation d'un orbe de foudre"] = {
62391,
},
["Destruction de la foudre"] = {
62392,
62393,
},
["Décharges de flammes"] = {
62396,
63847,
144464,
148828,
148875,
167706,
173612,
173615,
177291,
179898,
191288,
280113,
},
["Aura of Celerity Visual"] = {
62398,
},
["Provoquer une surcharge du circuit"] = {
62399,
},
["Barrage de projectiles"] = {
62400,
62401,
77477,
224018,
276997,
276998,
276999,
277000,
284175,
303156,
1253007,
1253008,
1253009,
1253010,
},
["Flamme incendiaire"] = {
62402,
76246,
76247,
77840,
77966,
77974,
77982,
78384,
78385,
262405,
455875,
},
["Leurre explosif 2.0"] = {
62405,
},
["Huile éthérienne"] = {
62408,
62409,
},
["Élixir de marche sur l'eau"] = {
62410,
},
["Attiser les flammes"] = {
62412,
102522,
178456,
308026,
308030,
383845,
383846,
426950,
429617,
},
["Purger les bougies"] = {
62416,
},
["Changer de vitesse"] = {
62419,
},
["Purger les bougies !"] = {
62422,
},
["Attiser les flammes !"] = {
62423,
},
["Changer de vitesse !"] = {
62424,
},
["Trasférer la pression aux systèmes d'armement"] = {
62425,
},
["Transférer la pression aux roues"] = {
62426,
},
["Chargé dans la catapulte"] = {
62427,
},
["Charger la catapulte"] = {
62428,
64414,
},
["Absorption du feu"] = {
62430,
76068,
81196,
},
["Démarrer le moteur"] = {
62432,
62472,
},
["Guide technique du démolisseur"] = {
62433,
},
["Quitter le mode assistance"] = {
62434,
},
["Efficacité du moteur"] = {
62435,
},
["Racines de fer renforcées"] = {
62440,
63601,
},
["Armure de jambe terrestre"] = {
62447,
62448,
},
["Création du collier de Frigy"] = {
62456,
},
["Éclats de glace"] = {
62457,
65370,
69425,
92203,
93527,
93532,
93535,
93542,
93543,
198544,
336591,
336593,
336600,
336603,
336879,
336880,
336881,
},
["Bonus à la puissance runique"] = {
62458,
},
["Puissance runique de Chaînes de glace"] = {
62459,
},
["Congère"] = {
62463,
},
["Zone sûre"] = {
62464,
65705,
88350,
295569,
353117,
370481,
370482,
},
["Vidé de sa puissance"] = {
62467,
},
["Tonnerre assourdissant"] = {
62470,
},
["Vitesse augmentée"] = {
62471,
309528,
},
["Recharger les munitions"] = {
62473,
},
["Extinction des systèmes"] = {
62475,
},
["Coups gelés"] = {
62478,
62867,
63511,
63512,
64544,
64545,
},
["Saisir la caisse"] = {
62479,
62482,
67387,
183458,
},
["Grenades"] = {
62480,
62481,
},
["Canalisation de l'Essence d'Ecorcepierre"] = {
62483,
65589,
},
["Canalisation de l'Essence de Branchefer"] = {
62484,
65588,
},
["Canalisation de l'Essence de Brillefeuille"] = {
62485,
65587,
},
["Lancer une grenade"] = {
62486,
62487,
108298,
114152,
131414,
131415,
156294,
156655,
174530,
181987,
197699,
197706,
255011,
255248,
},
["Activer l'assemblage"] = {
62488,
63850,
},
["Pyrite bleue"] = {
62489,
68605,
},
["Catapulter un tonneau de pyrite"] = {
62490,
},
["Jeune pousse de Teldrassil"] = {
62491,
62498,
62499,
62504,
},
["Grenade commotionnante"] = {
62492,
62645,
244722,
244729,
244737,
},
["Pyrite liquide"] = {
62494,
62496,
},
["Saisissable"] = {
62495,
},
["Final Flame Quest Complete"] = {
62497,
},
["sdfds"] = {
62500,
},
["Fracasser le coffre"] = {
62501,
62502,
65272,
},
["Monter le harpon"] = {
62503,
},
["Tir au harpon"] = {
62505,
62509,
63524,
63657,
63658,
63659,
203298,
},
["Bouteille braisière"] = {
62506,
},
["Toucher d'assujettissement"] = {
62507,
62565,
},
["Ourson de Dun Morogh"] = {
62508,
},
["Chauve-souricette de Tirisfal"] = {
62510,
62545,
62547,
},
["Of Their Own Design: Bathran's Corpse Fire"] = {
62511,
},
["Force Moonstalker Hair"] = {
62512,
},
["Scorpion de Durotar"] = {
62513,
62679,
},
["Alarmobot à roulettes"] = {
62514,
},
["Force Moonstalker Hair Dummy"] = {
62515,
},
["Agneau d'Elwynn"] = {
62516,
62703,
62704,
},
["Présence d’Élune"] = {
62517,
},
["Elune's Presence Dummy"] = {
62518,
},
["En harmonie avec la Nature"] = {
62519,
210590,
},
["Attuned to Nature 25 Dose Reduction"] = {
62521,
},
["Attuned to Nature 2 Dose Reduction"] = {
62524,
},
["Attuned to Nature 10 Dose Reduction"] = {
62525,
},
["Toucher d'Eonar"] = {
62528,
62892,
},
["Poigne du conservateur"] = {
62532,
},
["Harpoon Shot Dummy"] = {
62534,
},
["Baiser de grenouille"] = {
62536,
},
["Grenouille amoureuse"] = {
62537,
},
["Healthy Spore Visual"] = {
62538,
},
["Ejection du passager 2"] = {
62539,
64630,
90124,
},
["Ride Vehicle (Rope)"] = {
62540,
},
["Phéromones puissantes"] = {
62541,
64321,
},
["Trottineur de Mulgore"] = {
62542,
62585,
62586,
},
["Maiden of Ashwood Lake Transform"] = {
62550,
},
["Invocation du brant en frêne"] = {
62554,
},
["Clampant des rivages"] = {
62561,
62587,
62588,
},
["Flagellin du val d'Ammen"] = {
62562,
},
["Balai enchanté"] = {
62564,
62570,
62571,
384789,
1215346,
1218618,
1230097,
},
["[DND] Scourge Minion Effect"] = {
62567,
},
["Invocation du don de la Lieuse-de-Vie"] = {
62568,
},
["Don de la Lieuse-de-Vie"] = {
62572,
64185,
256338,
256351,
257619,
261239,
467892,
},
["Lance bloquée"] = {
62573,
},
["Baume à lèvres anti-verrues"] = {
62574,
445525,
},
["Brise-bouclier"] = {
62575,
62626,
64342,
64590,
64595,
64686,
65147,
66480,
68504,
125492,
125493,
125506,
125507,
372375,
372377,
},
["Lifebinder's Gift Visual"] = {
62579,
},
["Verrues !"] = {
62581,
},
["Healthy Spore Summon - NW"] = {
62582,
},
["Soins de liaison de vie"] = {
62584,
},
["Fureur de la nature"] = {
62589,
62590,
63570,
63571,
65455,
154058,
179119,
179120,
215099,
219275,
248083,
248521,
248522,
354161,
354163,
364931,
370695,
370701,
370704,
381655,
423719,
1214234,
},
["Creature - Healthy Spore Summon (NE)"] = {
62591,
},
["Creature - Healthy Spore Summon (SE)"] = {
62592,
},
["Creature - Healthy Spore Summon (SW)"] = {
62593,
},
["Pennon de champion de Hurlevent"] = {
62594,
62727,
62728,
},
["Pennon d'aspirant de Hurlevent"] = {
62595,
},
["Pennon de vaillant de Hurlevent"] = {
62596,
},
["Lance de dryade"] = {
62599,
},
["Touché par la lance !"] = {
62607,
},
["Ecuyer d'Argent"] = {
62609,
},
["Piqûre de scorpion de Durotar"] = {
62610,
},
["Summon Scripted Hippogryph"] = {
62616,
},
["Forcecast Summon Scripted Hippogryph"] = {
62617,
},
["Mot de pouvoir : Barrière"] = {
62618,
81782,
115725,
146810,
204756,
204760,
},
["Phéromones"] = {
62619,
122835,
123092,
123100,
123109,
123118,
123808,
128573,
129815,
129817,
130662,
357145,
357149,
},
["TAR Pedestal - Trainer, Death Knight"] = {
62621,
},
["TAR Pedestal - Runeforge"] = {
62622,
},
["Rayon de soleil"] = {
62623,
62872,
64201,
78808,
122780,
122782,
122789,
131695,
396170,
1255931,
1255932,
1255933,
1255934,
},
["Brûler des fournitures briselances"] = {
62624,
},
["NPC Hit Buffs"] = {
62627,
},
["Présenter l'offrande"] = {
62629,
},
["NPC - Fight Timer Expire Trigger"] = {
62638,
},
["Storm Lasher Visual"] = {
62639,
},
["Storm Lasher Visual 2"] = {
62640,
},
["Random Lightning Visual Arc Up v2.0"] = {
62641,
},
["Random Lightning Visual Arc Up Effect"] = {
62642,
},
["Entrave"] = {
62646,
88797,
158208,
158210,
158212,
158213,
213343,
248627,
248690,
255898,
294354,
302004,
350491,
355138,
395466,
395482,
1250411,
},
["Keeper Active"] = {
62647,
},
["Fouet foudroyant"] = {
62648,
62939,
78460,
87762,
87765,
88963,
131788,
139771,
},
["Robustesse du Givre"] = {
62650,
},
["Esquiver la charge"] = {
62656,
},
["Tournament - Quest - Charge Dummy Hit"] = {
62658,
},
["Vague de ténèbres"] = {
62662,
65768,
175763,
184098,
334187,
334243,
},
["Ecorce durcie"] = {
62663,
62664,
64190,
64191,
},
["Vulnérable !"] = {
62665,
62891,
},
["Alliance: See Scout Thaelrid's Invisibility"] = {
62667,
},
["Scout Thaelrid: Invisibility Quest Zone-Specific 1"] = {
62668,
},
["Résilience de la Nature"] = {
62670,
},
["Vitesse de l'invention"] = {
62671,
},
["Tournament - Quest - Block Dummy Hit"] = {
62672,
},
["Tournament - Quest - Special Attack Dummy Hit"] = {
62673,
},
["Mécacuicui"] = {
62674,
62675,
62676,
},
["[DND] Scourge Lt. Aura"] = {
62677,
},
["Invocation d'alliés de la Nature"] = {
62678,
62873,
65626,
},
["Flots de flammes"] = {
62680,
62681,
63472,
175576,
175577,
175579,
177554,
278115,
308939,
},
["Détonation de grenade sous-marine"] = {
62682,
},
["Murloc Kill Credit"] = {
62683,
},
["Pulsation de compte à rebours de la grenade sous-marine"] = {
62684,
},
["Summon Wave - 1 Mob"] = {
62685,
},
["Summon Wave - 3 Mob"] = {
62686,
},
["Summon Wave Effect - 10 Mob"] = {
62687,
},
["Summon Wave - 10 Mob"] = {
62688,
},
["Murloc Aggro Pulse"] = {
62689,
},
["Tir d’arc d’un défenseur de Mors’han"] = {
62691,
},
["Aura de désespoir"] = {
62692,
64848,
365235,
365636,
},
["Forcecast Bind Sight"] = {
62694,
},
["Lier la vue à la grenade sous-marine"] = {
62695,
},
["Harpoon Fire State"] = {
62696,
},
["[DND] Mount force Master to End Duel"] = {
62698,
},
["Loup de la forêt d'Elwynn"] = {
62701,
},
["Réparation automatique"] = {
62705,
354668,
},
["Attraper"] = {
62707,
62708,
62711,
62712,
63535,
64552,
122415,
151098,
151100,
153731,
153733,
153736,
153739,
181356,
217970,
234703,
234704,
242675,
242676,
246598,
251346,
258124,
258125,
259055,
268781,
272612,
278103,
278104,
338755,
338757,
342440,
342441,
342442,
342443,
346808,
361898,
366681,
374588,
436968,
437491,
437581,
437653,
437732,
437810,
438131,
446073,
446075,
468963,
468964,
1270563,
1270824,
1281793,
1296150,
1302186,
},
["Contre-attaque !"] = {
62709,
},
["Strong Guy Sundering Thrust Aura"] = {
62710,
},
["Red Evocation Vidual"] = {
62715,
},
["Marmite de scories"] = {
62717,
63477,
65720,
65722,
65723,
},
["White Banish State Large"] = {
62718,
},
["Green Banish State Large"] = {
62720,
},
["Tournament - Mounted Melee - GOSSIP - Initiate Combat"] = {
62722,
},
["Victoire en mêlée sur une monture"] = {
62724,
62770,
62771,
62995,
62996,
63049,
63516,
63596,
},
["Tournament - Mounted Melee - MOUNT IS DEAD - End Combat"] = {
62726,
},
["Invocation d'une grenade sous-marine"] = {
62730,
},
["Durci"] = {
62733,
67727,
67741,
82839,
169302,
169570,
179785,
192188,
353998,
354001,
354003,
363213,
363214,
},
["Bannière de Hurlevent"] = {
62736,
},
["Bannière de Forgefer"] = {
62737,
},
["Bannière de Sen'jin"] = {
62738,
},
["Bannière de Darnassus"] = {
62739,
},
["Bannière de l'Exodar"] = {
62740,
},
["Bannière de Gnomeregan"] = {
62741,
},
["Bannière d'Orgrimmar"] = {
62742,
},
["Bannière de Fossoyeuse"] = {
62743,
},
["Bannière de Lune-d’Argent"] = {
62744,
},
["Bannière des Pitons-du-Tonnerre"] = {
62745,
},
["Gruntinet d'Argent"] = {
62746,
},
["Mur de feu du cerf"] = {
62756,
},
["Basic Attack Focus Cost Modifier"] = {
62762,
},
["Briser la malédiction de glace"] = {
62767,
},
["Création du tabard des cieux estivaux"] = {
62768,
},
["Création du tabard des flammes estivales"] = {
62769,
},
["Invocation de l'esprit de Gorat"] = {
62772,
},
["Invocation d'un destrier de tournoi"] = {
62774,
},
["Colère assourdissante"] = {
62775,
62776,
},
["Lancer le javelot"] = {
62778,
77663,
},
["Invocation d'un bélier de tournoi"] = {
62779,
},
["Invocation d'un mécanotrotteur de tournoi"] = {
62780,
},
["Invocation d'un elekk de tournoi"] = {
62781,
},
["Invocation d'un sabre-de-nuit de tournoi"] = {
62782,
},
["Invocation d'un loup de tournoi"] = {
62783,
},
["Invocation d'un raptor de tournoi"] = {
62784,
},
["Invocation d'un kodo de tournoi"] = {
62785,
},
["Invocation d'un faucon-pérégrin de tournoi"] = {
62786,
},
["Invocation d'un cheval de guerre de tournoi"] = {
62787,
},
["Force Tuft of Mottled Doe Hair"] = {
62788,
},
["Surcharge du cœur"] = {
62789,
},
["Orbe d'énergie"] = {
62790,
62826,
},
["Tir d'arc de Gorat"] = {
62792,
},
["Déséquilibrer"] = {
62798,
62799,
346038,
},
["Clear Spirit Quests"] = {
62802,
},
["Ritual Bond Quest Complete"] = {
62803,
},
["Commandant d'escouade des Sentinelles"] = {
62805,
},
["Remonter le poisson"] = {
62806,
},
["Lumière stellaire"] = {
62807,
87854,
411017,
411018,
411019,
},
["Bowshot Impact Flame Patch"] = {
62811,
},
["Création de Val'anyr, Marteau des anciens rois"] = {
62812,
},
["Ligne molle"] = {
62813,
},
["Invocation d'Elendilad"] = {
62814,
},
["Elendilad Summon Script"] = {
62815,
},
["AI Cast Summon Elendilad"] = {
62816,
},
["Cape de Cénarius"] = {
62817,
},
["Déverrouillage d'une cage de tortionnaire"] = {
62820,
},
["Invocation d'un feu douillet"] = {
62823,
},
["Start Escort: Force Cast from Shatterspear Cage"] = {
62824,
},
["Start Escort: Dummy from Player"] = {
62825,
},
["Recharger le robot"] = {
62828,
62831,
62835,
},
["A Squad of Your Own: Summon Sentinels"] = {
62830,
},
["Réparation du ferrailleur"] = {
62832,
},
["Poisson luttant"] = {
62833,
},
["Boum !"] = {
62834,
189724,
342729,
342764,
384377,
431263,
},
["Imprégné de scories"] = {
62836,
63536,
},
["Respect for the Fallen: Create Feero's Holy Hammer Cover"] = {
62837,
},
["Respect for the Fallen: Create Feero's Holy Hammer"] = {
62838,
},
["Respect for the Fallen: Create The Purifier's Prayer Book Cover"] = {
62839,
},
["Contrer la charge"] = {
62846,
64454,
},
["NPC Appearance - Valiant 02"] = {
62847,
},
["Lasher Revive Visual"] = {
62848,
},
["Lasher Water Revive Visual"] = {
62849,
},
["Infusion de sang"] = {
62850,
136980,
143294,
151116,
151118,
164669,
164670,
164671,
164672,
164673,
164674,
169500,
202017,
202018,
202020,
252215,
263021,
},
["Storm Lasher Revive Visual"] = {
62851,
},
["NPC Appearance - Champion 01"] = {
62852,
},
["Lance équipée"] = {
62853,
},
["Hache de bûcheron"] = {
62854,
258430,
259001,
289744,
290150,
},
["Bûcheronnage"] = {
62855,
63995,
259520,
259521,
272102,
272103,
290604,
290606,
1233533,
1233534,
1233636,
1266232,
},
["Tigre de bac à sable"] = {
62857,
107926,
135007,
135008,
135009,
},
["Dinah Dummy Spell"] = {
62858,
},
["Summon Possessed Nightsaber"] = {
62860,
64405,
64406,
64407,
65150,
65151,
66158,
},
["Respect for the Fallen: Warning Dummy Aura"] = {
62864,
},
["Lifebinder's Gift Summon"] = {
62869,
},
["Lifebinder's Gift Trigger Missile"] = {
62870,
},
["Duel monté"] = {
62875,
},
["Flash Freeze Initial Aggro Hodir"] = {
62878,
62879,
},
["Lien rayon"] = {
62881,
},
["MARTEAU !"] = {
62882,
62886,
62913,
},
["REVERS !"] = {
62883,
62887,
},
["PARADE !"] = {
62884,
},
["Chevaucher Brutusk"] = {
62885,
62896,
},
["CONTRE !"] = {
62888,
62889,
},
["Ride Brutusk Kill Credit"] = {
62890,
},
["Rayon céleste bleu"] = {
62893,
63769,
},
["Rayon céleste rouge"] = {
62894,
63772,
},
["Rayon céleste vert"] = {
62895,
63771,
64117,
},
["Rayon céleste de foudre"] = {
62897,
63773,
168640,
},
["Beam Target State"] = {
62898,
62914,
114581,
127658,
},
["Inferno de Mimiron"] = {
62909,
62910,
},
["Summon Razorscale Dwarf"] = {
62916,
},
["Cosmetic - Entangling Roots Visual"] = {
62923,
262737,
334361,
},
["Invocation d'un gardien nain de fer"] = {
62926,
},
["Diamant noir prismatique"] = {
62941,
},
["Fortifiant runique"] = {
62942,
},
["Dérailleur à ressort"] = {
62943,
62949,
},
["Freya Summon Chest"] = {
62950,
62952,
62953,
62954,
62955,
62956,
62957,
62958,
},
["Brutusk Summon Aura"] = {
62966,
},
["Glyphe d'éruption stellaire"] = {
62971,
},
["EN GARDE !"] = {
62972,
},
["Attaque à l'épée en mousse"] = {
62973,
},
["Cor sonore"] = {
62974,
184244,
377697,
},
["Pilier de foudre"] = {
62976,
63238,
109541,
109563,
140118,
},
["Invocation d'un gardien"] = {
62978,
62979,
63031,
75937,
144973,
},
["Protect Caravan Quest Complete"] = {
62980,
},
["Décoction non baignée"] = {
62981,
},
["Regard mortel"] = {
62983,
},
["Râtelier d'épées en mousse"] = {
62985,
},
["Cosmetic Left Hand Chain"] = {
62988,
},
["Tournament - Mounted Melee - DISMOUNT sanctuary - End Combat"] = {
62989,
},
["Couper l'arbre"] = {
62990,
64605,
},
["PAF !"] = {
62991,
},
["Cosmetic Right Hand Chain"] = {
62992,
},
["Imprégnation"] = {
62993,
194390,
234775,
236812,
236813,
238431,
314151,
315453,
315611,
315696,
326093,
326968,
326983,
329328,
329331,
329334,
329337,
332921,
355992,
358242,
359575,
359708,
367963,
368182,
369043,
373798,
373805,
376128,
384264,
417962,
454691,
463944,
1234208,
1246956,
1251017,
1251416,
1256227,
1256228,
1264047,
1264909,
1269187,
1288903,
1298243,
},
["Défaite au combat à l'épée en mousse"] = {
62994,
},
["Explosion de plasma"] = {
62997,
64529,
64542,
218780,
},
["Etourdissement du Fléau"] = {
62999,
},
["Piétinement du Fléau"] = {
63000,
63001,
},
["[DND] NPC Slow"] = {
63004,
},
["Compétiteur"] = {
63005,
241963,
241965,
},
["Phéromones d'agrégation"] = {
63006,
},
["Phéromones de gardien"] = {
63007,
},
["Peon Dummy 00"] = {
63011,
},
["Libération de phéromone"] = {
63012,
},
["Displace Roots"] = {
63013,
63017,
63019,
63044,
},
["Astranaar Bound: Character Force Cast From Gossip"] = {
63020,
},
["Chevauche un sabre-de-nuit vers Astranaar"] = {
63021,
},
["Astranaar Bound: Summon Avana's Nightsaber"] = {
63022,
},
["Bombe à gravité"] = {
63024,
63025,
64233,
64234,
209869,
209870,
209871,
227738,
227739,
227741,
235061,
1224429,
},
["Summon Aspirant Test NPC"] = {
63026,
},
["Forcer incantation"] = {
63028,
63127,
63171,
63172,
63174,
63175,
167560,
209257,
212215,
216169,
216175,
262030,
},
["Gonflement sinistre"] = {
63030,
267309,
},
["Player On Tournament Mount"] = {
63034,
},
["Remove Mounted Aura"] = {
63035,
},
["Frappe de fusée"] = {
63036,
63041,
63681,
64064,
64402,
65034,
},
["Emprise de mort"] = {
63037,
},
["Salve sombre"] = {
63038,
252372,
1241583,
},
["Target Cast Summon Wood"] = {
63040,
},
["Invocation de bois"] = {
63043,
258700,
258701,
259599,
259600,
259601,
260638,
260640,
260642,
270701,
270702,
270703,
279145,
287383,
287384,
},
["Mortier à harpon"] = {
63045,
},
["Harpoon Mortar Effect"] = {
63046,
},
["Fouet de gardien"] = {
63047,
63550,
},
["Cosmetic - Loot Sparkles"] = {
63048,
92376,
111640,
159992,
464044,
},
["Santé mentale"] = {
63050,
63786,
287740,
307831,
308997,
316295,
317324,
318335,
318336,
},
["Ashenvale Stalker Stealth"] = {
63051,
},
["Invocation d'un traqueur d'Orneval"] = {
63052,
},
["Quest Credit - Trigger - Aspirant"] = {
63053,
},
["Spawn Lorien"] = {
63054,
},
["Polliniser"] = {
63059,
},
["Quest Credit - Trigger - 01"] = {
63060,
63597,
},
["Quest Credit - Trigger - 02"] = {
63061,
},
["Quest Credit - Trigger - 03"] = {
63062,
},
["Quest Credit - Trigger - 04"] = {
63063,
},
["Quest Credit - Trigger - 05"] = {
63064,
},
["Observation de la tombe"] = {
63070,
},
["Crédit de l’artéfact du serpent"] = {
63071,
},
["Sandal Artifact Credit"] = {
63073,
},
["Liberty Artifact Credit"] = {
63074,
},
["Tablet Artifact Credit"] = {
63075,
},
["Invocation de vapeurs de saronite"] = {
63081,
},
["Lier la vie"] = {
63082,
63559,
},
["Avana's Nightsaber: Abandon Vehicle"] = {
63083,
},
["Ominous Cloud Visual"] = {
63084,
},
["Lien de vie rompu"] = {
63085,
},
["Flèche dans la poitrine"] = {
63088,
},
["Saronite Fog Visual"] = {
63096,
},
["Luara's Nightsaber: Abandon Vehicle"] = {
63098,
},
["Astranaar Bound: Summon Luara's Nightsaber"] = {
63099,
},
["Riding Nightsaber to Maestra's Post"] = {
63100,
},
["Sentinel Luara: Character Force Cast From Gossip"] = {
63101,
},
["Validation du joueur"] = {
63103,
63104,
63105,
},
["Army of the Dead (Spawn)"] = {
63107,
},
["Gorka Dummy 00"] = {
63110,
},
["Lance de givre"] = {
63111,
63562,
298574,
299222,
299235,
299414,
356414,
},
["Summon Iron Dwarves"] = {
63114,
63115,
63116,
63968,
63969,
63970,
},
["Morsure du givre"] = {
63118,
63563,
152038,
152041,
152042,
372514,
404161,
},
["Bloquez !"] = {
63119,
64192,
},
["Fou"] = {
63120,
64464,
},
["Dissiper Fou"] = {
63122,
},
["Stupéfier Maloric"] = {
63124,
},
["Fouiller Maloric"] = {
63125,
63126,
},
["Bouclier niveau 1"] = {
63130,
},
["Bouclier niveau 2"] = {
63131,
},
["Bouclier niveau 3"] = {
63132,
},
["Annuler les charges"] = {
63133,
350264,
350265,
},
["Bénédiction de Sara"] = {
63134,
63745,
},
["Summon Iron Dwarf Watcher"] = {
63135,
},
["Étreinte de l'hiver"] = {
63136,
63564,
},
["Summon Valiant Test"] = {
63137,
63173,
},
["Ferveur de Sara"] = {
63138,
63747,
},
["Summon Champion Test"] = {
63144,
63176,
},
["Invocation d'un animus de saronite"] = {
63145,
},
["Incapacitate Maloric (Player)"] = {
63146,
},
["Colère de Sara"] = {
63147,
63744,
},
["Terre violente"] = {
63149,
63547,
172347,
},
["A Helping Hand: Abandon Vehicle"] = {
63153,
},
["Fissure terrestre"] = {
63154,
63157,
63548,
},
["Invocation de Gorka"] = {
63155,
},
["Ground Fissure Trigger"] = {
63159,
},
["A Helping Hand: Summon Palanaar's Elekk"] = {
63160,
},
["A Helping Hand: Character Force Cast From Gossip"] = {
63161,
},
["Summon Brutusk II"] = {
63162,
},
["Appliquer la bride enchantée"] = {
63163,
},
["Chevauche un elekk vers le Chant des forêts"] = {
63164,
},
["Maîtrise de la couture"] = {
63166,
},
["AI Cast Summon Gorka Brutusk"] = {
63168,
},
["Pétrifier les articulations"] = {
63169,
63549,
},
["Target Casts Summon Gorka"] = {
63170,
},
["Familier chimère"] = {
63177,
},
["Familier chien du magma"] = {
63178,
},
["Familier diablosaure"] = {
63179,
},
["Familier rhinocéros"] = {
63180,
},
["Téléportation à Ulduar désactivée"] = {
63181,
63265,
},
["Sorcelame en acier-titan"] = {
63182,
},
["Familier silithide"] = {
63183,
},
["Familier esprit de bête"] = {
63184,
},
["Familier ver"] = {
63185,
},
["Ceinture des titans"] = {
63187,
},
["Bottes de seigneur de bataille en plaques"] = {
63188,
},
["Ceinturon de piété en plaques"] = {
63189,
},
["Bottines de la destinée"] = {
63190,
},
["Ceinturon indestructible en plaques"] = {
63191,
},
["Dispensateurs de mort à pointes"] = {
63192,
},
["TAR Pedestal - Lexicon of Power"] = {
63193,
63478,
},
["Ceinture des dragons"] = {
63194,
},
["Bottes de l'écaille vivante"] = {
63195,
},
["Ceinture du chaos bleue"] = {
63196,
},
["Bottes pare-foudre"] = {
63197,
},
["Ceinture fièvremort"] = {
63198,
},
["Souliers de silence"] = {
63199,
},
["Ceinture de la vie arctique"] = {
63200,
},
["Bottes d'endurance hivernale"] = {
63201,
},
["Chevaucher Brutusk II"] = {
63202,
},
["Écharpe du pouvoir antique"] = {
63203,
},
["Mules de jeteur de sort"] = {
63204,
},
["Corde de l'aube blanche"] = {
63205,
},
["Mules du sauveur"] = {
63206,
},
["Force Master Ride Brutusk 02"] = {
63207,
},
["Trajet de Gorka"] = {
63208,
},
["Trajet de Gorka avec Brutusk"] = {
63209,
},
["Scourge Damage Reduction"] = {
63214,
},
["Summon Campaign Charger"] = {
63215,
},
["Monter la monture de campagne"] = {
63216,
},
["Palefroi de Hurlevent"] = {
63232,
},
["Nécrocution"] = {
63233,
},
["Invocation du fidèle destrier de Hurlevent"] = {
63234,
},
["Flamme dévorante"] = {
63236,
63308,
64704,
64709,
64733,
64734,
234269,
234284,
234285,
448105,
},
["Épines de racines de fer"] = {
63240,
63553,
},
["Tsunami vivant"] = {
63247,
63568,
},
["Fureur de jouteur"] = {
63250,
},
["Gloire du jouteur"] = {
63251,
},
["Explosion de banc de poissons"] = {
63255,
},
["Pêche explosive"] = {
63257,
63496,
63497,
},
["Annuler le défi"] = {
63258,
},
["NPC Clear Challenger"] = {
63260,
},
["NPC - Fight Timer"] = {
63261,
},
["Tir d'arc de Gorka"] = {
63262,
},
["Gorka Periodic"] = {
63263,
},
["Glyphe de déguisement"] = {
63268,
64260,
},
["Barrage laser P3Wx2"] = {
63274,
63293,
63297,
63300,
64042,
66490,
},
["Marque du Sans-visage"] = {
63276,
63278,
440588,
},
["Assailant Periodic Bowshot"] = {
63281,
},
["Tir d'arc d'assaillant"] = {
63282,
},
["Puits de santé mentale"] = {
63288,
64169,
64170,
},
["Leurre jaune de Freya"] = {
63292,
},
["Leurre bleu de Freya"] = {
63294,
},
["Leurre vert de Freya"] = {
63295,
},
["Hameçon"] = {
63301,
140542,
},
["Représailles sinistres"] = {
63305,
64039,
344317,
344318,
},
["Gorka Multishot"] = {
63306,
},
["Glyphe de bannissement écarlate"] = {
63312,
64250,
},
["Bourbimus le Gladiateur"] = {
63318,
75936,
},
["Saronite Animus Formation Visual"] = {
63319,
},
["Vapeurs de saronite"] = {
63322,
63323,
63337,
63338,
},
["Soudure"] = {
63339,
63340,
295982,
295984,
},
["Focused Eyebeam Summon Trigger"] = {
63342,
},
["Focused Eyebeam Summon"] = {
63343,
},
["Rayon de l'œil focalisé"] = {
63346,
63368,
63976,
},
["Rayon de l'œil focalisé périodique"] = {
63347,
63977,
},
["Focused Eyebeam Visual Trigger (Kologarn)"] = {
63348,
},
["Focused Eyebeam Visual"] = {
63352,
},
["Justice"] = {
63353,
181624,
181708,
181710,
181711,
},
["Frappe écrasante"] = {
63356,
64003,
79580,
88482,
90063,
147095,
148240,
155299,
155300,
155301,
158631,
173190,
175765,
266998,
304202,
337714,
369751,
376472,
1248475,
},
["Explosion de poussière"] = {
63360,
84509,
85543,
88622,
108851,
115996,
152376,
155278,
184193,
277357,
359902,
359904,
359905,
414933,
1263871,
},
["Scourge Boss 01 Victory"] = {
63361,
},
["Scourge Boss 02 Victory"] = {
63362,
},
["Scourge Boss 03 Victory"] = {
63363,
},
["Barrière en saronite"] = {
63364,
},
["Scourge Boss 01 Victory - Drop Object"] = {
63365,
},
["Scourge Boss 02 Victory - Drop Object"] = {
63366,
},
["Scourge Boss 03 Victory - Drop Object"] = {
63367,
},
["Focused Eyebeam Periodic Visual"] = {
63369,
},
["Création d'une épée en mousse"] = {
63380,
63384,
},
["Burin gobelin"] = {
63381,
},
["Explosion rapide"] = {
63382,
63387,
64019,
64531,
64532,
64840,
64841,
},
["Tir d'assaillant"] = {
63383,
},
["Faire sauter un bloc de pierre"] = {
63385,
},
["Invocation d'un petit bloc de pierre"] = {
63386,
},
["Dégâts physiques augmentés"] = {
63391,
},
["Lancer des morceaux de pierre"] = {
63392,
},
["Gorka Kill Credit"] = {
63393,
},
["Pennon d'aspirant de Gnomeregan"] = {
63394,
},
["Pennon de vaillant de Gnomeregan"] = {
63395,
},
["Pennon de champion de Gnomeregan"] = {
63396,
63442,
63452,
},
["Pennon d'aspirant de Sen'jin"] = {
63397,
},
["Pennon de vaillant de Sen'jin"] = {
63398,
},
["Pennon de champion de Sen'jin"] = {
63399,
63446,
63448,
},
["Pennon d'aspirant de Lune-d’Argent"] = {
63401,
66358,
},
["Pennon de vaillant de Lune-d’Argent"] = {
63402,
},
["Pennon de champion de Lune-d’Argent"] = {
63403,
63438,
63455,
},
["Pennon d'aspirant de Darnassus"] = {
63404,
},
["Pennon de vaillant de Darnassus"] = {
63405,
},
["Pennon de champion de Darnassus"] = {
63406,
63443,
63449,
},
["Cosmetic - Death & Decay (death knight visual only)"] = {
63407,
},
["Accélération"] = {
63414,
65163,
82560,
220188,
260943,
278253,
281258,
294701,
314489,
332156,
332157,
332170,
354760,
359933,
372608,
372702,
372703,
376743,
384262,
385368,
386449,
436028,
455670,
464125,
464127,
464128,
464129,
464130,
464131,
464132,
464133,
464134,
464135,
471755,
1215073,
1215074,
1215078,
1227914,
1246836,
},
["Véhicule endommagé"] = {
63415,
},
["Copy Weapon"] = {
63416,
63418,
},
["Ténèbres profondes"] = {
63420,
},
["Pennon d'aspirant de l'Exodar"] = {
63421,
},
["Pennon de vaillant de l'Exodar"] = {
63422,
},
["Pennon de champion de l'Exodar"] = {
63423,
63439,
63450,
},
["Gorka Ping Assailants"] = {
63424,
},
["Pennon d'aspirant de Forgefer"] = {
63425,
},
["Pennon de vaillant de Forgefer"] = {
63426,
},
["Pennon de champion de Forgefer"] = {
63427,
63440,
63453,
},
["Pennon d'aspirant de Fossoyeuse"] = {
63428,
},
["Pennon de vaillant de Fossoyeuse"] = {
63429,
},
["Pennon de champion de Fossoyeuse"] = {
63430,
63441,
63451,
},
["Pennon d'aspirant d'Orgrimmar"] = {
63431,
},
["Pennon de vaillant d'Orgrimmar"] = {
63432,
},
["Pennon de champion d'Orgrimmar"] = {
63433,
63444,
63454,
},
["Pennon d'aspirant des Pitons-du-Tonnerre"] = {
63434,
},
["Pennon de vaillant des Pitons-du-Tonnerre"] = {
63435,
},
["Pennon de champion des Pitons-du-Tonnerre"] = {
63436,
63445,
63456,
},
["Toucher de Pingoro"] = {
63459,
},
["Pisteur de combattant"] = {
63462,
},
["Drapeau d'admissibilité au tournoi (Alliance)"] = {
63463,
},
["Drapeau d'admissibilité au tournoi (Horde)"] = {
63464,
},
["Admissibilité au tournoi (Alliance)"] = {
63465,
},
["Admissibilité au tournoi (Horde)"] = {
63466,
},
["Apparition d'une mare de sang"] = {
63471,
},
["Pennon de vaillant de la Croisade d'argent"] = {
63500,
},
["Pennon de champion de la Croisade d'argent"] = {
63501,
},
["Throw Boulder, Low"] = {
63508,
},
["Splintertree Bowshot"] = {
63509,
},
["Quest Credit - Trigger - Valiant"] = {
63515,
},
["Déchiqueteur chanteguerre"] = {
63517,
},
["Placer le drapeau de champion de l'Alliance"] = {
63518,
},
["Placer le drapeau de champion de la Horde"] = {
63519,
},
["Lame de déchiqueteuse chanteguerre"] = {
63520,
},
["Splintertree Defender Bowshot"] = {
63522,
},
["Tir d'arc de franc-archer d'Orneval"] = {
63523,
},
["Invocation d'une sphère chargée"] = {
63527,
},
["Etat de supercharge"] = {
63528,
},
["Vague de la tempête"] = {
63533,
},
["Sphère chargée"] = {
63537,
},
["Explosives Shredding: Shredder Return Kill Credit"] = {
63555,
},
["Fel Fire Cosmetic"] = {
63558,
187743,
},
["Sombre transformation"] = {
63560,
70895,
70900,
180805,
325554,
344955,
1233448,
1235391,
1306626,
1306636,
1306637,
},
["Siphonner le gangrefeu"] = {
63565,
},
["Frappe écrasante, à une main"] = {
63573,
64006,
},
["Protection de l'âme"] = {
63574,
78500,
78501,
},
["Traînée de fumée"] = {
63575,
},
["Chaotic Rift Aggro Effect"] = {
63576,
},
["Chaotic Rift Aggro Proc"] = {
63577,
},
["Rameau de Noueux"] = {
63578,
},
["Gnarl's Bough Dummy"] = {
63579,
},
["Désolation"] = {
63583,
66800,
66801,
66802,
66803,
236494,
310323,
310324,
310325,
315906,
327982,
327992,
329455,
329574,
362427,
365033,
365034,
365035,
369932,
1270946,
1270947,
1270948,
1270949,
1270951,
1270952,
1270953,
1270954,
},
["Encouragement d'un tigre de bac à sable"] = {
63599,
},
["Explosives Shredding: Horde Explosives Call for Help"] = {
63600,
},
["Tapez dessus avec une clé à mollette !"] = {
63603,
},
["Chemise violette épique pour frimer"] = {
63604,
},
["Pennon d'aspirant de la Croisade d'argent"] = {
63606,
},
["Pennon d'aspirant de la Lame d'ébène"] = {
63607,
},
["Pennon de vaillant de la Lame d'ébène"] = {
63608,
},
["Pennon de champion de la Lame d'ébène"] = {
63609,
},
["Tison d'éclairs"] = {
63610,
63612,
63673,
63674,
},
["Ravage de l'armure"] = {
63615,
63616,
},
["Ombremarche"] = {
63619,
63620,
},
["Apprendre une seconde spécialisation des talents"] = {
63624,
},
["Instakill Kologarn Arm"] = {
63628,
},
["Bras mort dégâts Kologarn"] = {
63629,
63979,
},
["Décharge vengeresse"] = {
63630,
},
["Invocation de Débris"] = {
63633,
63634,
},
["Raptor sombrelance"] = {
63635,
},
["Bélier de Forgefer"] = {
63636,
},
["Sabre-de-nuit darnassien"] = {
63637,
},
["Mécanotrotteur de Gnomeregan"] = {
63638,
},
["Elekk de l'Exodar"] = {
63639,
},
["Loup d'Orgrimmar"] = {
63640,
},
["Kodo des Pitons-du-Tonnerre"] = {
63641,
},
["Faucon-pérégrin de Lune-d’Argent"] = {
63642,
},
["Cheval de guerre des Réprouvés"] = {
63643,
},
["Activation de la spécialisation secondaire"] = {
63644,
},
["Activation de la spécialisation principale"] = {
63645,
},
["Revenir à une spécialisation des talents"] = {
63651,
},
["Arcane Explosion Visual (Massive)"] = {
63660,
},
["Summon Tournament Argent Charger"] = {
63663,
},
["Summon Tournament Deathcharger"] = {
63664,
},
["Obus napalm"] = {
63666,
63667,
64539,
65026,
},
["Focused Eyebeam Visual 2"] = {
63676,
},
["Earthliving Visual"] = {
63678,
},
["Enseignement de l'apprentissage des changements de spécialisation des talents"] = {
63680,
},
["Combiner les esprits non corrompus"] = {
63682,
},
["The Forest Heart: See Invisibility - Alliance"] = {
63683,
},
["The Forest Heart: See Invisibility - Horde"] = {
63684,
},
["Cosmetic - Seed of Corruption State"] = {
63686,
},
["Cosmetic - Pestilence State"] = {
63687,
},
["The Forest Heart: Invisibility - Alliance"] = {
63688,
},
["Boule de plasma"] = {
63689,
64535,
65647,
65648,
},
["NPC Juggle Ball"] = {
63692,
},
["NPC Juggle Ball (Catch)"] = {
63693,
},
["NPC Juggle Ball (Juggling)"] = {
63694,
},
["NPC Juggle Ball (No Catch)"] = {
63695,
},
["NPC Juggle Ball II"] = {
63696,
},
["Récupération du Cœur de la forêt"] = {
63697,
},
["Purification du Cœur de la forêt"] = {
63698,
},
["Donner des capacités mécaniques"] = {
63699,
},
["Focused Eyebeam Summon 2"] = {
63701,
},
["Focused Eyebeam Visual Right Eye"] = {
63702,
},
["Vague de Vide"] = {
63703,
63705,
260474,
446086,
},
["Déguisement de diablotin"] = {
63704,
},
["Apprendre à activer votre spécialisation des talents principale"] = {
63706,
},
["Apprendre à activer votre spécialisation des talents secondaire"] = {
63707,
},
["Invocation d'une bête du Vide"] = {
63708,
},
["Aggro Creator"] = {
63709,
92902,
},
["Barrière de Vide"] = {
63710,
76959,
170163,
245254,
263848,
286943,
448329,
473405,
1224644,
1225381,
1235807,
1236563,
1265996,
1286012,
1296423,
},
["Fétiche de Sen'jin"] = {
63712,
},
["Cri de pierre"] = {
63716,
63720,
64004,
64005,
},
["Throw Boulder, Phase 2"] = {
63719,
},
["Auto-apaisement"] = {
63726,
109148,
},
["Précision mineure"] = {
63729,
},
["Élixir de précision mineure"] = {
63732,
},
["Heureux hasard"] = {
63733,
},
["Drapé en soie d'araignée"] = {
63742,
},
["Amulette de vérivision"] = {
63743,
},
["Précision inférieure"] = {
63746,
},
["Lampe torche"] = {
63748,
227966,
227977,
},
["Arc de foudre"] = {
63749,
235762,
255586,
255773,
255810,
278465,
},
["Lampe torche surpuissante"] = {
63750,
},
["Beauté"] = {
63751,
182311,
},
["Low Sanity Screen Effect"] = {
63752,
},
["Protection contre l'Emprise"] = {
63759,
},
["Recherche de la cible A"] = {
63761,
},
["Recherche de la cible B"] = {
63762,
},
["Recherche de la cible C"] = {
63763,
},
["Recherche de la cible D"] = {
63764,
},
["Balayage du bras"] = {
63766,
63983,
},
["Robo-bombe"] = {
63767,
63801,
63811,
},
["New Auberdine: See Quest Invis 1"] = {
63776,
},
["New Auberdine: See Quest Invis 2"] = {
63777,
},
["Mist's Edge: See Quest Invis 1"] = {
63780,
},
["Cliffspring Hollow: See Quest Invis 1"] = {
63781,
},
["Forest Heart Bunny Invis"] = {
63787,
},
["Shockwave Visual"] = {
63788,
},
["Summon Tournament Hawkstrider (Aspirant)"] = {
63791,
},
["Summon Tournament Steed (Aspirant)"] = {
63792,
},
["Tête de Mimiron"] = {
63796,
},
["Jeter le sang"] = {
63797,
},
["Summon Iron Vrykul"] = {
63798,
},
["Spirit Particles (green) - 20 Seconds"] = {
63799,
},
["Cerveaux liés"] = {
63802,
63803,
63804,
},
["Forest Heart Kill Credit"] = {
63810,
},
["Fanion de la Croisade d'argent"] = {
63814,
},
["Summon Scrap Bot"] = {
63819,
64398,
64426,
64427,
},
["Summon Scrap Bot Trigger"] = {
63820,
64425,
},
["Chute de débris"] = {
63821,
64001,
332551,
332552,
332572,
332660,
332679,
341103,
341190,
341192,
341193,
347766,
347767,
347768,
1283351,
1283353,
1283355,
1283357,
1283360,
},
["New Auberdine: See Quest Invis 3"] = {
63822,
},
["Invitation au tournoi d'Argent"] = {
63823,
},
["Invitation au tournoi d'Argent (effet)"] = {
63824,
},
["Coup de lance fracassant"] = {
63825,
},
["Setting a Slobberfang Trap"] = {
63828,
},
["Lance la poudre du signal"] = {
63829,
},
["Mal de la raison"] = {
63830,
63881,
},
["Ecusson de mérite de Darnassus"] = {
63832,
},
["Ecusson de mérite de l’Exodar"] = {
63833,
},
["Ecusson de mérite de Gnomeregan"] = {
63834,
},
["Ecusson de mérite de Forgefer"] = {
63835,
},
["Ecusson de mérite de Hurlevent"] = {
63836,
},
["Ecusson de mérite d’Orgrimmar"] = {
63837,
},
["Ecusson de mérite de Sen’jin"] = {
63838,
},
["Ecusson de mérite de Lune-d’Argent"] = {
63839,
},
["Ecusson de mérite des Pitons-du-Tonnerre"] = {
63840,
},
["Ecusson de mérite de Fossoyeuse"] = {
63841,
},
["Invocation d'une projection vile"] = {
63842,
},
["Script Cast Summon Vile Spray"] = {
63843,
},
["Hippogriffe d’Argent"] = {
63844,
},
["Création d'une lance"] = {
63845,
63914,
63915,
63916,
63917,
63918,
63919,
63920,
63921,
63922,
63923,
63931,
64682,
},
["Bras de la loi"] = {
63846,
},
["Cœur exposé"] = {
63849,
},
["Heart Ride Vehicle Spell"] = {
63852,
},
["Chaînes de la loi"] = {
63861,
},
["Death Ray Warning Visual"] = {
63882,
},
["Death Ray Periodic"] = {
63883,
},
["Death Ray Damage Visual"] = {
63886,
},
["Death Ray Origin Visual"] = {
63893,
},
["Barrière ténébreuse"] = {
63894,
64775,
373607,
},
["Transformation phase 3"] = {
63895,
},
["Déguisement"] = {
63899,
121308,
165703,
165708,
202080,
373785,
397488,
406607,
413258,
1218508,
1256125,
1266604,
},
["Trample Aura Offtime"] = {
63909,
},
["Trample Aura"] = {
63910,
},
["Sac émeraude"] = {
63924,
},
["Brazier Bunny Flare"] = {
63936,
},
["Corruption de Sombrivage"] = {
63939,
63940,
},
["Invocation de Krokk"] = {
63942,
},
["Bannissement écarlate"] = {
63943,
},
["Force Cast Summon Krokk"] = {
63946,
},
["Soins du don de la Lieuse-de-Vie"] = {
63947,
},
["Proto-drake bardé de fer"] = {
63956,
},
["Stone Grip Enter Visual Spell"] = {
63962,
},
["Proto-drake rouillé"] = {
63963,
},
["Boule ardente"] = {
63964,
63971,
},
["NPC Appearance - Champion 02"] = {
63965,
},
["NPC Appearance - Valiant 03"] = {
63966,
},
["Résilience augmentée de 50"] = {
63972,
},
["Endurance augmentée : 75"] = {
63973,
},
["Nova de pierre"] = {
63978,
},
["Agressivité nulle"] = {
63984,
96735,
},
["Salle de l'illusion"] = {
63988,
},
["Téléportation vers l'Illusion de Hurlevent"] = {
63989,
},
["Téléportation de retour à la salle principale"] = {
63992,
},
["Cancel Illusion Room Aura"] = {
63993,
},
["Bowman Shot, Phase 2"] = {
63994,
},
["Éruption lunaire"] = {
63996,
},
["Téléportation vers l'illusion de la chambre"] = {
63997,
},
["Téléportation vers l'Illusion de la Couronne de glace"] = {
63998,
},
["Quest Phase 1"] = {
64000,
65471,
},
["Stopping the Rituals: See Invisibility - Alliance"] = {
64007,
},
["Demon Duty: See Invisibility - Horde"] = {
64008,
},
["Stopping the Rituals: Invisibility - Alliance"] = {
64009,
},
["Indéfinissable"] = {
64010,
64013,
},
["Demon Duty: Invisibility - Horde"] = {
64011,
},
["Tentacule révélé"] = {
64012,
},
["Téléportation vers le camp de base de l'expédition"] = {
64014,
},
["Tentacle Void Zone"] = {
64017,
64384,
},
["Téléportation vers le jardin de la Vie"] = {
64024,
},
["Téléportation vers les salles de l'Invention"] = {
64025,
},
["Téléportation vers les salles de l'Hiver"] = {
64026,
},
["Téléportation vers la Descente dans la folie"] = {
64027,
},
["Téléportation vers la Forge colossale"] = {
64028,
},
["Téléportation vers le passage Brisé"] = {
64029,
},
["Téléportation vers l'antichambre"] = {
64030,
186903,
},
["Téléportation vers la Ferraillerie"] = {
64031,
},
["Téléportation vers le Champ d'entraînement"] = {
64032,
},
["Invoquer l'Esprit du chêne en colère"] = {
64040,
},
["Éruption lunaire renversante"] = {
64043,
},
["Bouclier mental"] = {
64045,
},
["Nouvelle lune"] = {
64046,
64047,
64048,
64049,
64052,
202767,
214842,
274281,
373253,
419393,
},
["Make Stone Block Summoner"] = {
64050,
},
["Rituels de la nouvelle lune"] = {
64051,
},
["Tome du Crépuscule"] = {
64053,
},
["Suprême de palourdes"] = {
64054,
64081,
},
["Summon Stone Thrower Bunny"] = {
64055,
},
["Susciter la folie"] = {
64059,
},
["NPC Clear Combatant"] = {
64065,
},
["Equilibrage des points de vie"] = {
64066,
64069,
},
["Darkshore - DGK - Green Disease Visual"] = {
64070,
},
["Lancer de minerai maudit"] = {
64074,
},
["Summon Felfire Projectile Bunny"] = {
64075,
},
["[DND] Defend Aura (04 seconds)"] = {
64076,
},
["Rafraîchir la monture"] = {
64077,
66483,
},
["Cosmetic - Fel Flame Patch 0.25"] = {
64078,
},
["Tir de gangrefeu"] = {
64080,
232897,
233733,
233753,
},
["Emote état prêt pour la joute"] = {
64082,
},
["Ping Demolisher"] = {
64083,
},
["Impact de projectile gangrené"] = {
64084,
},
["Cosmetic - Fel Flame Patch 2.0"] = {
64086,
},
["Fel Fire Pulse"] = {
64089,
},
["Teach River's Heart Taxi Path"] = {
64090,
},
["Fel Immolation - Phased Elves"] = {
64091,
},
["Phased Elf Suicide"] = {
64092,
},
["Main Hand Return Visual"] = {
64097,
},
["Fel Immolation - Phased Ancients"] = {
64099,
},
["Quest Credit - Trigger - Dummy - 01"] = {
64104,
},
["Assign Ancient Credit to Master"] = {
64105,
},
["Ancient Kill Credit"] = {
64106,
},
["Quest Credit - Trigger - Dummy - 02"] = {
64107,
},
["Fel Fire Flame Effect"] = {
64108,
},
["Fel Fire Periodic"] = {
64109,
},
["Fel Immolation Dummy - Phased Ancients"] = {
64110,
},
["Fel Fire Flame Effect, Huge"] = {
64111,
},
["Jeran Lockwood Credit"] = {
64113,
},
["Rugan Steelbelly Credit"] = {
64114,
},
["Valis Windchaser Credit"] = {
64115,
},
["Force Thistle Bear Fur"] = {
64116,
},
["Annulation du déguisement de diablotin"] = {
64118,
},
["Torso Disabled"] = {
64120,
},
["Pénétration des sorts augmentée de 55"] = {
64121,
},
["Explosion de trou noir"] = {
64122,
65108,
},
["Fente"] = {
64123,
64131,
66513,
174923,
214666,
219345,
219588,
226069,
262588,
262783,
341435,
341436,
355834,
},
["Pénétration des sorts augmentée de 59"] = {
64124,
},
["Écrasement"] = {
64125,
64126,
76026,
76038,
95463,
220601,
254093,
254094,
260282,
260508,
283604,
283606,
283609,
283610,
289906,
292897,
296458,
297272,
297301,
313938,
317175,
429021,
442242,
442296,
465374,
1213850,
1213852,
1213853,
1213854,
1215267,
1224291,
1231671,
1234251,
1244367,
1249707,
1258260,
1258264,
1258474,
1266814,
1266957,
1266964,
1266985,
1267026,
1320888,
1320889,
},
["Corps et âme"] = {
64129,
65081,
224098,
441470,
},
["Pénétration des sorts augmentée de 31"] = {
64130,
},
["Tentacule constricteur"] = {
64132,
64133,
},
["Etat trou noir"] = {
64135,
},
["Tentacule écraseur"] = {
64139,
},
["Upper Deck - Create Foam Sword"] = {
64142,
},
["Tentacule corrupteur"] = {
64143,
456752,
},
["Surgissement"] = {
64144,
93534,
159115,
170598,
},
["Diminution de la puissance"] = {
64145,
64148,
},
["Poison drainant"] = {
64152,
},
["Apathie"] = {
64156,
147383,
172140,
390668,
390669,
},
["Malédiction funeste"] = {
64157,
69969,
70144,
75017,
169030,
223337,
223358,
229716,
265412,
1217973,
1258414,
1294782,
1294789,
},
["Gardien immortel"] = {
64158,
},
["Surpuissant"] = {
64161,
65294,
68255,
68266,
73574,
73772,
78776,
78973,
117230,
127395,
137969,
138947,
138948,
145050,
148714,
157421,
233960,
237937,
239398,
239399,
244945,
245237,
249095,
250049,
263591,
263720,
272617,
276968,
306287,
314165,
316882,
319809,
322337,
325091,
339345,
346709,
},
["Affaibli"] = {
64162,
75573,
105442,
117847,
175004,
196651,
253400,
311732,
327925,
329759,
332177,
338070,
347167,
},
["Regard lunatique"] = {
64163,
64164,
64167,
64168,
},
["Death Animation"] = {
64165,
},
["Fin de toute vie"] = {
64166,
},
["Tempête titanesque"] = {
64171,
64172,
},
["Illusion brisée"] = {
64173,
65238,
235229,
},
["Regard protecteur de Hodir"] = {
64174,
},
["Despawn Drakes"] = {
64183,
},
["Dans la gueule du Dieu très ancien"] = {
64184,
},
["Bouclier-des-Tempêtes"] = {
64187,
},
["Demi-soins"] = {
64188,
},
["Bris du cœur"] = {
64193,
65737,
},
["Destroy the Workbench 1"] = {
64194,
},
["Destroy the Workbench 2"] = {
64196,
},
["Smash the Workbench"] = {
64197,
},
["Transe du gardien du bosquet"] = {
64198,
},
["Palourde géante des eaux sombres"] = {
64202,
},
["Try Melee Target"] = {
64204,
},
["Try Ranged Target"] = {
64211,
},
["Try Charge Target"] = {
64212,
},
["Surchargé"] = {
64217,
111007,
116989,
117204,
117220,
117228,
117877,
117878,
136295,
136322,
136694,
139397,
140025,
167817,
168088,
211970,
231249,
239661,
288251,
308762,
338744,
338756,
392055,
396827,
419254,
},
["Surcharge explosive"] = {
64219,
133458,
133459,
},
["[DND] Defend Aura (08 seconds)"] = {
64220,
},
["[DND] Defend Aura (06 seconds)"] = {
64221,
},
["[DND] Defend Aura (07 seconds)"] = {
64222,
},
["[DND] Defend Aura (10 seconds)"] = {
64223,
},
["Absorption de Poigne de pierre"] = {
64224,
64225,
},
["Chargé d'électricité statique"] = {
64227,
64236,
},
["Kadrak to Splintertree Prep"] = {
64231,
},
["Summon Brutusk III"] = {
64239,
},
["Invocation de Kadrak"] = {
64240,
},
["Quest Phase 2"] = {
64241,
64504,
80219,
},
["Remove Spirit Sight"] = {
64242,
},
["Kadrak Gossip Timer"] = {
64243,
},
["Withering Thicket: See Quest Invis 1"] = {
64245,
},
["Force Master Ride Brutusk 03"] = {
64264,
},
["Chevaucher Brutusk III"] = {
64265,
},
["Hologram Freya Channel"] = {
64269,
},
["Trajet de Kadrak"] = {
64272,
},
["Trajet de Kadrak avec Brutusk"] = {
64293,
},
["Appel d'un ent flétri"] = {
64306,
},
["Livre de la maîtrise des glyphes"] = {
64323,
},
["Hologram Sif Channel"] = {
64324,
},
["Tir d'arc spécial de Brutusk"] = {
64325,
},
["Tir d'arc de Brutusk"] = {
64326,
},
["Chaîne d'éclairs de Brutusk"] = {
64327,
},
["Bénédiction de l'ours des chardons"] = {
64329,
},
["Familier ours"] = {
64330,
},
["Familier crabe"] = {
64331,
},
["Familier crocilisque"] = {
64332,
},
["Familier gorille"] = {
64333,
},
["Familier phalène"] = {
64334,
},
["Familier hyène"] = {
64335,
},
["Familier sporoptère"] = {
64336,
},
["Familier haut-trotteur"] = {
64337,
},
["Familier guêpe"] = {
64338,
},
["Familier tortue"] = {
64339,
},
["Bénédiction du traquelune"] = {
64340,
},
["Bénédiction du cerf"] = {
64341,
192074,
},
["Efforts combinés"] = {
64347,
},
["Impulsion de la main"] = {
64348,
64352,
64536,
64537,
},
["Constructrobot XS-001"] = {
64351,
},
["Méduse noire"] = {
64358,
},
["Lien rituel"] = {
64359,
},
["Brain Hurt Visual"] = {
64361,
},
["Nuage de lien rituel"] = {
64362,
},
["Poisson-fantôme spectral"] = {
64366,
},
["Algalon Event Beam"] = {
64367,
},
["Force de la meute"] = {
64369,
64381,
171114,
178149,
178150,
189715,
199184,
199186,
200922,
260057,
341222,
341223,
359768,
365338,
},
["Armistice"] = {
64373,
},
["Bond sauvage"] = {
64374,
64666,
396089,
396091,
396093,
1267650,
1267754,
1267894,
1269914,
1269915,
},
["Déchirure de chair"] = {
64375,
64667,
128533,
128538,
138410,
138411,
175167,
296060,
},
["Lancer de tonneau"] = {
64376,
64377,
106847,
106848,
116886,
116887,
118275,
119855,
119857,
120457,
120508,
155437,
156282,
279954,
333354,
333356,
334334,
471139,
471141,
},
["Lancer fracassant"] = {
64380,
64382,
65940,
65941,
79883,
84817,
372399,
394352,
},
["Tournoiement"] = {
64385,
213361,
290247,
290267,
308596,
384499,
384507,
},
["Déflagration du factionnaire"] = {
64389,
64392,
64678,
64679,
},
["Despawn Black Hole"] = {
64391,
},
["Mimiron Sleep Visual"] = {
64393,
64394,
},
["Frappe quantique"] = {
64395,
64592,
},
["Essaim gardien"] = {
64396,
},
["Invocation d'un gardien grouillant"] = {
64397,
},
["Ver luisant"] = {
64401,
},
["Forcecast Summon Nightsaber"] = {
64403,
64408,
64409,
64410,
65152,
65153,
66159,
},
["Cooldown: Creature Special 2 (20s)"] = {
64404,
136951,
},
["Bénédiction des anciens rois"] = {
64411,
186515,
},
["Coup de poing phasique"] = {
64412,
64417,
},
["Protection des anciens rois"] = {
64413,
181075,
},
["Val'anyr Hammer of Ancient Kings - Equip Effect"] = {
64415,
},
["Teleport Portal Visual"] = {
64416,
},
["Coup de poing phasique alpha"] = {
64421,
64428,
64434,
64435,
},
["Hurlement sonore"] = {
64422,
64688,
136751,
151964,
152750,
258347,
266106,
344348,
},
["Fiery Ball - Special"] = {
64433,
},
["Noyau magnétique"] = {
64436,
64444,
},
["Flame Arrow Aura"] = {
64437,
},
["Magnetic Core Effect"] = {
64438,
},
["Garde lame"] = {
64440,
64441,
64442,
},
["Big Bang"] = {
64443,
64584,
222761,
},
["Remove Player from Phase"] = {
64445,
},
["Activation d'un défenseur farouche"] = {
64447,
64449,
},
["Activate Feral Defender Summon Trigger"] = {
64448,
},
["Summon Unleashed Dark Matter"] = {
64450,
},
["Essence farouche"] = {
64455,
},
["Feral Essence Application Removal"] = {
64456,
},
["Essence farouche suintante"] = {
64457,
64458,
64459,
64675,
64676,
},
["Permanent Feign Death (No Anim) (Root)"] = {
64461,
},
["Drowned State"] = {
64462,
77564,
117509,
},
["Despawn Assault Bots"] = {
64463,
},
["Guide d'ombre"] = {
64465,
},
["Summon Void Zone Visual"] = {
64470,
},
["Generic Dummy (Self-Target)"] = {
64471,
},
["Force du créateur"] = {
64473,
64474,
64475,
},
["Lancer le rocher de Brutusk"] = {
64477,
},
["Bond farouche"] = {
64478,
64669,
},
["Shadow Paws"] = {
64479,
},
["Despawn in Water"] = {
64480,
},
["Reduce Critical Strike Chance -100%"] = {
64481,
},
["Tour de la vie"] = {
64482,
},
["Ascension aux cieux"] = {
64487,
},
["Unphase Timer"] = {
64488,
},
["Ruée farouche"] = {
64489,
64496,
64674,
74566,
76492,
},
["Black Knight Transform"] = {
64490,
},
["Apparu récemment"] = {
64497,
72954,
},
["Black Knight Transform 2"] = {
64498,
},
["Signal to Argent Charger"] = {
64500,
},
["Force Cast Signal to Argent Charger"] = {
64501,
},
["Eau"] = {
64502,
64503,
230770,
272831,
401084,
},
["Sombre bouclier"] = {
64505,
},
["Brise-bouclier (contre)"] = {
64507,
},
["Summon and Mount MAG"] = {
64508,
},
["Code-réponse Alpha"] = {
64510,
64581,
1290194,
1290195,
},
["Insensible : malédictions"] = {
64515,
},
["Échelle de la monture 135%"] = {
64523,
},
["Disques de bataille en platine"] = {
64524,
},
["Disques de sorcellerie en platine"] = {
64525,
},
["Échelle de la monture 115%"] = {
64526,
},
["Disques de rapidité en platine"] = {
64527,
},
["Fonte de la glace"] = {
64528,
64540,
64543,
},
["Check for Players"] = {
64547,
70331,
70332,
109022,
168926,
169071,
},
["Égide des Briselance"] = {
64549,
},
["Flèche brise-égide"] = {
64550,
},
["[DND] Defend Aura (05 seconds)"] = {
64553,
},
["Fou (périodique)"] = {
64554,
64555,
},
["Dernier rempart des Briselances"] = {
64557,
},
["Lancer un seau d'eau"] = {
64558,
64732,
113949,
130754,
},
["Summon Flames Spread Trigger"] = {
64562,
},
["Summon Flames Initial"] = {
64563,
64567,
},
["Summon Flames Spread"] = {
64564,
},
["Astranaar's Burning!: Smoke"] = {
64565,
},
["Réserve de sang"] = {
64568,
64569,
},
["Coupe-flamme"] = {
64570,
65192,
},
["Astranaar's Burning!: See Invisibility 01"] = {
64572,
},
["Astranaar's Burning!: Invisibility"] = {
64573,
},
["Astranaar's Burning!: See Invisibility 02"] = {
64574,
},
["Taxi - Splintertree to Zoramgar"] = {
64575,
},
["Court of Bones Phase Shift"] = {
64576,
},
["Splintertree to Zoramgar"] = {
64577,
},
["Return Fire: Quest Complete"] = {
64578,
},
["Algalon Event Beam Climax"] = {
64580,
},
["Mode urgence"] = {
64582,
65101,
},
["Court of Bones Prep"] = {
64583,
},
["Bombe de nature"] = {
64587,
64600,
64604,
64606,
64648,
64650,
},
["Fumée de brasero"] = {
64601,
},
["Invocation d'un protecteur vengeur possédé"] = {
64602,
},
["Forcecast Summon Vengeful Protector"] = {
64603,
},
["Summon Ashenvale Oak Focus"] = {
64608,
},
["Invocation d'un chêne d'Orneval"] = {
64609,
},
["Ejection du passager 4"] = {
64614,
64632,
},
["Particules du monticule de neige"] = {
64615,
},
["Sirène assourdissante"] = {
64616,
84151,
},
["Recherche de feu"] = {
64617,
64618,
},
["Projection d'eau"] = {
64619,
},
["Déclencheur d'invocation d'un robot pompier"] = {
64620,
},
["Invocation d'un robot pompier"] = {
64621,
64622,
},
["Bombe de givre"] = {
64623,
64624,
64625,
64627,
69845,
69846,
70521,
266155,
266156,
266158,
314869,
314874,
386781,
386881,
386910,
390612,
390614,
1260171,
1260194,
},
["Ejection du passager 5"] = {
64633,
71767,
},
["Ejection du passager 6"] = {
64634,
},
["Ejection du passager 7"] = {
64635,
},
["Ejection du passager 8"] = {
64636,
},
["Bouclier du Revenant hivernal"] = {
64644,
},
["Sagesse corrompue"] = {
64646,
},
["Cécité des neiges"] = {
64647,
64654,
},
["Réduit les chances de parer de 100%"] = {
64651,
},
["Cheval de guerre squelette bleu"] = {
64656,
},
["Kodo blanc"] = {
64657,
},
["Ravasaure peau-de-venin"] = {
64659,
},
["Trousse de premiers soins"] = {
64660,
400397,
},
["Coursier du vent emprunté"] = {
64665,
64761,
64762,
},
["Champ magnétique"] = {
64668,
120099,
120100,
120101,
120102,
120118,
120119,
314455,
314458,
314464,
},
["Lancer une bombe incendiaire"] = {
64671,
},
["Throw Fire Bomb Periodic Aura"] = {
64672,
},
["Laser focalisé"] = {
64683,
64684,
64685,
64687,
64691,
86956,
87115,
},
["Visuel de laser focalisé"] = {
64690,
},
["Pressé à mort"] = {
64702,
64708,
},
["Invocation de mécano mécanique"] = {
64703,
},
["Écaille des destinées"] = {
64707,
},
["Tremblement de la frappe écrasante"] = {
64710,
64715,
},
["Flamme vivante"] = {
64712,
101320,
101321,
101322,
101323,
361469,
361500,
361509,
364664,
369398,
370260,
370262,
377277,
383880,
385757,
390389,
399787,
401382,
412551,
418108,
421806,
421820,
421821,
421887,
423904,
424490,
424508,
428500,
428652,
430803,
430806,
430817,
},
["Flamme des cieux"] = {
64713,
64714,
},
["[DND] ReadyJoust Pose Aura"] = {
64718,
},
["Emission de flammes"] = {
64720,
64721,
},
["Focused Eyebeam Immune Mechanic"] = {
64722,
},
["[DND] ReadyJoust Pose Effect"] = {
64723,
},
["Vents surchauffés"] = {
64724,
64737,
64746,
66277,
66278,
76157,
},
["Sautoir en émeraude"] = {
64725,
},
["Amulette de saphir céleste"] = {
64726,
},
["Bague de mana runique"] = {
64727,
},
["Chevalière écarlate"] = {
64728,
},
["Drapé garde de givre"] = {
64729,
},
["Cape de la neige cramoisie"] = {
64730,
},
["Tortue de mer"] = {
64731,
},
["Item - Death Knight T8 Melee 2P Bonus"] = {
64735,
},
["Item - Death Knight T8 Melee 4P Bonus"] = {
64736,
},
["Démonstration de foi"] = {
64738,
64739,
},
["Saper l'énergie"] = {
64740,
64747,
64863,
64876,
},
["Supplique de Pandore"] = {
64741,
64742,
},
["Item - Death Knight T8 Tank 2P Bonus"] = {
64744,
},
["Item - Death Knight T8 Tank 4P Bonus"] = {
64745,
64748,
},
["Retournez à Astranaar !"] = {
64750,
},
["Dissipation de la monture empruntée"] = {
64751,
},
["Item - Druid T8 Feral 2P Bonus"] = {
64752,
},
["Kologarn Arm Respawn Visual"] = {
64753,
},
["Item - Druid T8 Feral 4P Bonus"] = {
64754,
},
["Item - Druid T8 Restoration 2P Bonus"] = {
64756,
},
["Item - Druid T8 Restoration 4P Bonus"] = {
64760,
},
["Cœur de fer"] = {
64763,
192450,
369684,
391395,
},
["Le cœur du général"] = {
64764,
64765,
},
["Barrage laser"] = {
64766,
64769,
},
["Endommagé"] = {
64770,
67323,
123818,
141340,
278402,
284433,
286932,
292841,
295519,
295520,
295524,
295525,
295526,
295528,
296738,
296739,
296740,
304473,
359696,
364440,
405319,
1282767,
1295794,
},
["Fusion de l'armure"] = {
64771,
64821,
78127,
78128,
},
["Queue de la comète"] = {
64772,
64786,
},
["Armure fondue"] = {
64774,
234264,
242217,
242219,
401399,
403782,
},
["Transformation de Sif"] = {
64778,
},
["Bond chargé"] = {
64779,
64781,
64788,
64822,
},
["[DND] Joust Music"] = {
64780,
},
["Taxi - Azshara Entrance to Mor'shan Ramparts"] = {
64782,
},
["Engin déplaceur"] = {
64783,
},
["[DND] Herald Music"] = {
64787,
},
["Azshara Entrance to Mor'Shan Ramparts Taxi Spell"] = {
64789,
},
["Sang du Dieu très ancien"] = {
64790,
64792,
},
["[DND] No Music"] = {
64794,
64857,
75766,
75783,
},
["[DND] Dalaran -> Argent Tournament"] = {
64795,
},
["[DND] NPC Whisper"] = {
64798,
},
["Pierre du courroux"] = {
64800,
},
["Murloc Bomb Bot Control End"] = {
64802,
},
["Victoire contre Darnassus"] = {
64805,
},
["[DND] NPC Whisper - Balance"] = {
64806,
},
["[DND] NPC Whisper - Lance"] = {
64807,
},
["Victoire contre l'Exodar"] = {
64808,
},
["Victoire contre Gnomeregan"] = {
64809,
},
["Victoire contre Forgefer"] = {
64810,
},
["Victoire contre Orgrimmar"] = {
64811,
},
["Victoire contre Sen'jin"] = {
64812,
},
["Victoire contre Lune-d’Argent"] = {
64813,
},
["Victoire contre Hurlevent"] = {
64814,
},
["Victoire contre les Pitons-du-Tonnerre"] = {
64815,
},
["Victoire contre Fossoyeuse"] = {
64816,
},
["Item - Druid T8 Balance 2P Bonus"] = {
64818,
},
["Bond dévastateur"] = {
64819,
64820,
64942,
64943,
126902,
126903,
211835,
211852,
211863,
392660,
398676,
398678,
398829,
398938,
406287,
406289,
406291,
406363,
406382,
408117,
408959,
410417,
410418,
413114,
418125,
418126,
420960,
420961,
},
["Item - Druid T8 Balance 4P Bonus"] = {
64824,
},
["[DND] No Music - Trigger"] = {
64826,
},
["Murloc Kill Credit (Force spell to player)"] = {
64827,
},
["Threat Wipe Test"] = {
64828,
},
["[DND] Bested Trigger Gnomeregan"] = {
64830,
},
["[DND] Bested Trigger Darnassus"] = {
64831,
},
["[DND] Bested Trigger Ironforge"] = {
64832,
},
["[DND] Bested Trigger Orgrimmar"] = {
64833,
},
["[DND] Bested Trigger Sen'jin"] = {
64834,
},
["[DND] Bested Trigger Silvermoon"] = {
64835,
},
["[DND] Bested Trigger Stormwind"] = {
64836,
},
["[DND] Bested Trigger Thunder Bluff"] = {
64837,
},
["[DND] Bested Trigger Exodar"] = {
64838,
},
["[DND] Bested Trigger Undercity"] = {
64839,
},
["Poings enflammés"] = {
64842,
169804,
175341,
175345,
246907,
},
["Hymne divin"] = {
64843,
64844,
70619,
125562,
282667,
282668,
},
["Flots de flammes runifiés"] = {
64847,
64988,
},
["Rune enflammée"] = {
64851,
64852,
64989,
64990,
},
["Summon Assassin Aura"] = {
64853,
},
["Item - Hunter T8 2P Bonus"] = {
64854,
},
["Item - Hunter T8 4P Bonus"] = {
64860,
},
["Tirs de précision"] = {
64861,
},
["Invocation d'un assassin"] = {
64862,
231604,
231620,
233221,
233235,
233236,
238646,
},
["Explosion runique"] = {
64864,
64945,
275980,
},
["Flamme runique gravée"] = {
64865,
64946,
},
["Flaming Rune Stalker Periodic Trigger"] = {
64866,
64947,
},
["Item - Mage T8 2P Bonus"] = {
64867,
},
["Praxis"] = {
64868,
},
["Item - Mage T8 4P Bonus"] = {
64869,
},
["Explosion du sapeur"] = {
64873,
64875,
},
["Durcissement des poings"] = {
64877,
},
["Item - Paladin T8 Retribution 2P Bonus"] = {
64878,
},
["Item - Paladin T8 Retribution 4P Bonus"] = {
64879,
},
["[DND] Squire Shut Off"] = {
64880,
},
["Item - Paladin T8 Protection 2P Bonus"] = {
64881,
},
["Item - Paladin T8 Protection 4P Bonus"] = {
64882,
},
["Égide"] = {
64883,
67631,
},
["[DND] Bested Any Fireworks"] = {
64885,
},
["[DND] Squire Cry"] = {
64886,
},
["[DND] Squire Laugh"] = {
64887,
},
["Item - Paladin T8 Holy 2P Bonus"] = {
64890,
},
["Guérison sacrée"] = {
64891,
196779,
196781,
391154,
391156,
},
["[DND] Bested Argent Crusade"] = {
64892,
},
["[DND] Bested Trigger Argent Crusade"] = {
64893,
},
["Pleurs d'enfant orc"] = {
64894,
},
["Item - Paladin T8 Holy 4P Bonus"] = {
64895,
},
["[DND] Player Lost  - Trigger"] = {
64896,
},
["Fusion du métal"] = {
64897,
64968,
223068,
},
["Mort instantanée de l'arachnopode"] = {
64898,
64900,
},
["Symbole d’espoir"] = {
64901,
265144,
},
["Éclair de la fusion"] = {
64903,
64970,
},
["Item - Priest T8 Shadow 2P Bonus"] = {
64906,
},
["Esprit retors"] = {
64907,
},
["Item - Priest T8 Shadow 4P Bonus"] = {
64908,
},
["Item - Priest T8 Healer 2P Bonus"] = {
64910,
},
["Puissance disciplinée"] = {
64911,
},
["Item - Priest T8 Healer 4P Bonus"] = {
64912,
},
["Energisé"] = {
64913,
67696,
67750,
68613,
116605,
134852,
134889,
140323,
140328,
203445,
203447,
214670,
217876,
251137,
252171,
253578,
},
["Item - Rogue T8 2P Bonus"] = {
64914,
},
["Item - Rogue T8 4P Bonus"] = {
64915,
},
["Item - Shaman T8 Enhancement 2P Bonus"] = {
64916,
},
["Item - Shaman T8 Enhancement 4P Bonus"] = {
64917,
},
["Item - Shaman T8 Restoration 2P Bonus"] = {
64921,
},
["Item - Shaman T8 Restoration 4P Bonus"] = {
64922,
},
["Summon Possessed Murloc Bomb"] = {
64923,
},
["Forcecast Summon Murloc Bomb"] = {
64924,
},
["Item - Shaman T8 Elemental 2P Bonus"] = {
64925,
},
["Wyrm de givre du gladiateur fatal"] = {
64927,
},
["Item - Shaman T8 Elemental 4P Bonus"] = {
64928,
},
["Item - Warlock T8 2P Bonus"] = {
64931,
},
["Item - Warlock T8 4P Bonus"] = {
64932,
},
["Item - Warrior T8 Protection 2P Bonus"] = {
64933,
},
["Item - Warrior T8 Protection 4P Bonus"] = {
64934,
64936,
},
["Item - Warrior T8 Melee 2P Bonus"] = {
64938,
},
["Item - Warrior T8 Melee 4P Bonus"] = {
64939,
},
["Cyclone Water Visual"] = {
64958,
},
["Cosmetic - Lightning Cloud Low"] = {
64965,
},
["Tourelle de glace"] = {
64966,
},
["Champ d'éclairs"] = {
64972,
},
["Cheval squelette noir"] = {
64977,
},
["Invoquer un tentacule vaincu aléatoire"] = {
64981,
282131,
},
["Invoquer un tentacule écraseur vaincu"] = {
64982,
},
["Invoquer un tentacule constricteur vaincu"] = {
64983,
},
["Invoquer un tentacule corrupteur vaincu"] = {
64984,
},
["Chevauche la foudre"] = {
64986,
204357,
263821,
289874,
390397,
427337,
1257319,
},
["Invocation d'Azeroth"] = {
64994,
97460,
},
["Berserk VO Trigger"] = {
64995,
},
["Réorigination"] = {
64996,
366001,
369060,
369178,
369180,
},
["Arrivée"] = {
64997,
330312,
333681,
346543,
372112,
387208,
404051,
405212,
405320,
406813,
},
["Inspiration météorique"] = {
64999,
65000,
},
["Tresse de cheveux orcs"] = {
65001,
},
["Souvenir de Sif"] = {
65002,
},
["Souvenirs d'amour"] = {
65003,
},
["Empressement des éléments"] = {
65004,
65005,
},
["Œil de la mère des couvées"] = {
65006,
65007,
},
["Chevaucher Thessera"] = {
65009,
65423,
},
["Réduction du coût des sorts"] = {
65010,
91171,
},
["Pierre de la fournaise"] = {
65011,
},
["Sceau royal du roi Llane"] = {
65012,
},
["Imprégnation de pyrite"] = {
65013,
65014,
},
["Deforestation Credit"] = {
65015,
},
["Haut fait Souffle de flammes"] = {
65016,
},
["Generic Quest Invisibility \"4,\" Quest"] = {
65017,
},
["Generic Quest Invisibility Detection 0 (DND)"] = {
65018,
},
["Pierre runique de Mjolnir"] = {
65019,
65020,
},
["New Auberdine: See Quest Invis 4"] = {
65021,
},
["[DND] Master Ends Duel"] = {
65022,
},
["Focalisation de l'Essaim gardien"] = {
65029,
},
["321-Boombot Aura"] = {
65032,
},
["Etranglement pourfendeur"] = {
65033,
},
["Poison acide"] = {
65035,
},
["[DND] Create Tournament Brew"] = {
65036,
},
["[DND] Toss Tournament Brew"] = {
65039,
},
["Tirs « amis »"] = {
65040,
},
["[DND] Tournament Brew Aura"] = {
65041,
},
["Téléportation vers la prison de Yogg-Saron"] = {
65042,
},
["Ratatin"] = {
65046,
},
["Lighthouse Credit"] = {
65054,
},
["Magni Statue Credit"] = {
65055,
},
["Malfurion Visit Credit"] = {
65056,
},
["Ratchet Docks Credit"] = {
65057,
},
["Cairne Pyre Credit"] = {
65058,
},
["Sylvanas Visit Credit"] = {
65059,
},
["Éclair crépusculaire"] = {
65060,
78129,
84883,
103776,
103777,
186975,
343118,
343120,
343121,
},
["Téléportation vers le tram d'Ulduar"] = {
65061,
},
["Barrage d'émeraude"] = {
65063,
},
["Matrice de défense"] = {
65070,
154916,
245259,
263868,
346579,
348080,
348081,
350419,
350827,
354682,
354686,
412737,
412738,
448230,
},
["Attaché à l'écurie"] = {
65072,
},
["Compacteur de déchets"] = {
65073,
65106,
466336,
466337,
467109,
467132,
467135,
},
["Tour des flammes"] = {
65075,
},
["Tour des tempêtes"] = {
65076,
},
["Tour du givre"] = {
65077,
65079,
},
["Compacté"] = {
65078,
65105,
},
["Coupe de ferraille"] = {
65080,
65104,
},
["Salvage Saws Visual"] = {
65087,
},
["Lame de scie du robot-ferrailleur"] = {
65088,
},
["Lames de scie"] = {
65089,
65090,
65102,
65103,
},
["Sawblades Sound Periodic Effect"] = {
65093,
},
["Sawblades Sound Periodic"] = {
65094,
},
["Repoussoir de l'ascenseur"] = {
65096,
65100,
},
["Thunder Peak: Invisibility - Alliance"] = {
65097,
},
["Thunder Peak: See Invisibility - Alliance"] = {
65098,
},
["Déploiement des lames de récupérateur"] = {
65099,
},
["Tuer tous les assemblages"] = {
65109,
},
["Assemblage frappe"] = {
65110,
65111,
},
["Sort en cône"] = {
65112,
},
["Don de la Terre"] = {
65115,
65132,
162894,
162895,
},
["Avertissement de la fermeture du Caveau d'Archavon"] = {
65124,
},
["Capture"] = {
65125,
84743,
97372,
97383,
97388,
97389,
98322,
98323,
98324,
112934,
124491,
124492,
133444,
138627,
156098,
166018,
184226,
184227,
184275,
184276,
190009,
190016,
191246,
191273,
223600,
244197,
248965,
253820,
253821,
253823,
253824,
254316,
255257,
255988,
256486,
256505,
258306,
263282,
298558,
312508,
317255,
318148,
319460,
321450,
332571,
334675,
334690,
334940,
334950,
335011,
336121,
336122,
336187,
343564,
345178,
357094,
360720,
369947,
374651,
381562,
387561,
396205,
398902,
405602,
417894,
445773,
463043,
470702,
471344,
473831,
1224403,
1231088,
1253891,
1260230,
1260243,
1270656,
1280652,
},
["Scintillement de feu follet de Sombrivage"] = {
65127,
},
["Dead Target Missile Bug"] = {
65131,
},
["Invocation d'un écumeur briselance"] = {
65136,
},
["Malygos Periodic Aura"] = {
65137,
},
["Invocation de Keristrasza (véhicule)"] = {
65138,
},
["Chevaucher Keristrasza"] = {
65140,
},
["Generic Phase Shift 1"] = {
65141,
},
["Shatterspear Pass: See Quest Invis 1"] = {
65144,
},
["Shatterspear Pass: See Quest Invis 2"] = {
65145,
},
["Create Seed of Earth"] = {
65154,
},
["Phase 2 Transform"] = {
65157,
},
["Strengthened Iron Roots Summon Effect"] = {
65158,
},
["Strengthened Iron Roots Summon Trigger"] = {
65159,
},
["Iron Roots Summon Effect"] = {
65160,
},
["Iron Roots Summon Trigger"] = {
65161,
},
["Player Ride Keristrasza"] = {
65162,
},
["Portail du Crépuscule"] = {
65164,
95012,
95013,
95014,
95209,
95210,
98094,
98109,
},
["[DND] Combatant Stun Aura"] = {
65165,
},
["Put Out The Fire: Summon Freezing Surger"] = {
65171,
},
["Thunder Peak: Invisibility - Horde"] = {
65175,
},
["Thunder Peak: See Invisibility - Horde"] = {
65176,
},
["[DND] Trigger End Combat"] = {
65177,
},
["Surgisseur glacial"] = {
65178,
},
["Shatterspear Pass: Quest Invisibility 1"] = {
65180,
},
["Phase Shift 1: Shatterspear Pass"] = {
65181,
},
["Invocation du jeune peau-de-venin"] = {
65183,
},
["Red Dragon Fireball Periodic"] = {
65185,
},
["Vortex: Summon Whirling Vortex"] = {
65186,
},
["Vortex tourbillonnant"] = {
65187,
158485,
158488,
160435,
160436,
},
["Protection de Sombrivage"] = {
65188,
},
["[DND] Defend Aura (09 seconds)"] = {
65190,
},
["Dévorée"] = {
65191,
},
["Protégé de la Consomption"] = {
65193,
},
["Defend the Tree!: Character Script Cast From Gossip"] = {
65194,
},
["Création d'huile fouettebrume"] = {
65196,
},
["Nourrir le jeune peau-de-venin"] = {
65200,
65258,
65265,
},
["Ghostly Cosmetic"] = {
65202,
188272,
282117,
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
["Jet de naphte"] = {
65203,
125413,
125415,
132734,
459666,
459669,
459671,
459674,
459678,
468545,
},
["La Bête Déchaînée"] = {
65204,
},
["Matrice de déstabilisation"] = {
65206,
65210,
},
["Perturbation de l'artéfact"] = {
65207,
},
["Wither Periodic"] = {
65212,
},
["Aura de Jet de naphte"] = {
65213,
},
["Immolation seigneuriale"] = {
65214,
},
["Conflagration infernale"] = {
65215,
},
["Vengeance du Vortex"] = {
65216,
},
["Summon Lighthouse Beam"] = {
65217,
},
["Dissiper les feux"] = {
65224,
65229,
65354,
},
["Éclair céleste"] = {
65231,
},
["Extinction des flammes"] = {
65232,
74359,
103160,
130795,
130796,
131202,
135567,
169833,
258814,
278366,
417330,
419872,
420360,
1243486,
},
["Retour au Vortex"] = {
65233,
},
["Vortex: Whirling Vortex Ride Up & Down Aura"] = {
65234,
},
["Téléportation vers un lieu sûr"] = {
65235,
220882,
303045,
303046,
303049,
303050,
450411,
1287043,
1287044,
},
["Charges Remaining: Summon Satchel Charge A"] = {
65236,
},
["Vortex: Lord Magmathar Kill Credit"] = {
65237,
},
["Vraiment bien nourri"] = {
65247,
},
["Mers bouillonnantes"] = {
65249,
257073,
257079,
257084,
257265,
},
["Tunnel spatiotemporel"] = {
65250,
67833,
163830,
},
["Worm Hole Trigger"] = {
65251,
},
["Mixture de la rage infinie"] = {
65252,
},
["Mixture du wyrm de givre"] = {
65253,
},
["Mixture de pur mojo"] = {
65254,
},
["Mixture de sang de pierre"] = {
65255,
},
["Réveillée"] = {
65257,
392453,
},
["Yoth'al apparaît"] = {
65259,
},
["Threaten Yoth'al"] = {
65261,
},
["Accorder l'équipement"] = {
65266,
65635,
65636,
66666,
66667,
66668,
87852,
91401,
},
["Construction"] = {
65273,
65275,
1285756,
},
["Nuage de construction"] = {
65274,
},
["Roussi"] = {
65280,
194365,
196232,
244091,
245097,
411118,
424595,
},
["Ping for Artifact"] = {
65300,
},
["Venomhide Raptor Daily Counter"] = {
65302,
},
["S'équiper du lance-flammes"] = {
65303,
},
["Artifact Pings Back"] = {
65305,
},
["Invocation d'une pile de trésors enfouis"] = {
65306,
},
["Titan's Terminal Quest Complete"] = {
65310,
},
["Échec supermassif"] = {
65311,
},
["Black Hole Credit"] = {
65312,
},
["Cosmetic - Polymorph Impact Visual"] = {
65313,
},
["In the Hands of the Perverse: See Invisibility Quest 2"] = {
65314,
},
["In the Hands of the Perverse: See Invisibility Quest 1"] = {
65315,
},
["In the Hands of the Perverse: Quest Invisibility 1"] = {
65316,
},
["In the Hands of the Perverse: Quest Invisibility 2"] = {
65317,
},
["In the Hands of the Perverse: See Invisibility Switch 1"] = {
65318,
},
["In the Hands of the Perverse: See Invisibility Switch 2"] = {
65319,
},
["Taxi - Zoramgar to Hellscream's Watch"] = {
65320,
},
["Zoramgar to Hellscream's Watch"] = {
65321,
},
["Ride Vehicle Kologarn Arms"] = {
65343,
},
["Dévoré par l'artéfact"] = {
65344,
},
["Mine de proximité"] = {
65345,
65346,
156379,
167311,
},
["Unbound Fire Elemental Visual"] = {
65348,
},
["Appeler l'orphelin oracle"] = {
65352,
},
["Appeler l'orphelin varleu"] = {
65353,
},
["Brouillard dévorant"] = {
65356,
},
["Chat calico"] = {
65358,
},
["Sifflet d'orphelin oracle"] = {
65359,
},
["Sifflet d'orphelin varleu"] = {
65360,
},
["Invocation du totem apaisant énergisé"] = {
65361,
},
["Coquillage occupé"] = {
65364,
},
["Vestige d'élémentaire de feu"] = {
65366,
65367,
65368,
},
["Enragé élémentaire de feu"] = {
65369,
},
["Face Nearest Player"] = {
65371,
},
["Summon Possessed Ancient Grove Hippogryph"] = {
65372,
},
["Protection des animaux sauvages"] = {
65373,
},
["Matron Aria Credit"] = {
65374,
},
["Grizzlemaw Credit"] = {
65378,
65379,
},
["Têtard oracle curieux"] = {
65381,
},
["Louveteau varleu curieux"] = {
65382,
},
["Mount Hippogryph Cue"] = {
65383,
},
["Chevaucher un hippogriffe du Bosquet"] = {
65384,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
