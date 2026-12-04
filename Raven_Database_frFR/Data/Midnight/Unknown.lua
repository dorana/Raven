local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Mot de rappel (autre)"] = {
4,
},
["Suicide"] = {
116325,
117455,
},
["Drain de mana"] = {
14,
},
["Soins personnels majeurs (TEST)"] = {
24,
},
["Etourdir"] = {
131030,
},
["Se lier à (TEST)"] = {
26,
},
["Invisibilité"] = {
391028,
},
["Charge"] = {
287039,
},
["Métamorphose"] = {
173613,
189172,
334111,
360313,
1247629,
1264209,
},
["Boule de feu"] = {
115324,
115325,
},
["Défense"] = {
415971,
415975,
},
["Bannir"] = {
177306,
},
["Forme de félin"] = {
1276743,
1276807,
},
["Agonie"] = {
436198,
},
["Tourbillon"] = {
223153,
1285976,
1285977,
},
["Flammes infernales"] = {
1316454,
1316455,
1316456,
},
["Transfert"] = {
1284352,
},
["Soins"] = {
120962,
},
["Couperet"] = {
467059,
},
["Grondement"] = {
128053,
},
["Frénésie"] = {
117752,
169504,
1292035,
1310722,
},
["Explosion sanglante"] = {
269907,
},
["Ouverture"] = {
242078,
287582,
287667,
287670,
287671,
287675,
287676,
287677,
287678,
287679,
287680,
},
["Focalisation"] = {
77442,
},
["Téléportation"] = {
47754,
115237,
143313,
150542,
211120,
211450,
211454,
211584,
211593,
217272,
226889,
226890,
237355,
279101,
280879,
280892,
280893,
288745,
292670,
303465,
321979,
322069,
322070,
332379,
333864,
345292,
356475,
356835,
358376,
368885,
369214,
430310,
430313,
430314,
430316,
461381,
1294898,
1297332,
},
["Purification"] = {
269057,
},
["Explosion"] = {
100626,
100627,
105380,
117241,
187545,
},
["Piétiner"] = {
163174,
},
["Peur"] = {
246277,
},
["Tir du canon"] = {
111530,
},
["Chute"] = {
307313,
351341,
351345,
358299,
},
["Bourrasque"] = {
76147,
},
["Furtivité"] = {
289748,
},
["Duel"] = {
62863,
},
["Transformation"] = {
181483,
181698,
181699,
206406,
261830,
},
["Volonté des Réprouvés"] = {
412757,
},
["Flammes"] = {
424110,
},
["Sang maudit"] = {
314206,
},
["Ouverture du coffre"] = {
134337,
},
["Embuscade"] = {
271093,
271116,
},
["Éclat lunaire"] = {
428545,
},
["Dynamiser"] = {
142645,
337889,
369100,
},
["Lire le parchemin"] = {
1264575,
},
["Déflagration des Arcanes"] = {
231899,
231902,
},
["Restauration"] = {
339329,
},
["Téléportation à Gnomeregan"] = {
288098,
},
["Portail : Orgrimmar"] = {
345469,
},
["Fixer"] = {
330967,
},
["Pouvoir des Arcanes"] = {
225055,
},
["Torche"] = {
281204,
},
["Impact"] = {
463316,
},
["Déluge de lames"] = {
331851,
},
["Flammes sacrées"] = {
1309090,
},
["Rafale"] = {
420955,
},
["Bile putride"] = {
338681,
},
["Foudre"] = {
147804,
356745,
},
["Créer un Crâne résonnant"] = {
17269,
},
["Créer de la Poussière d'os"] = {
17270,
},
["Tir de canon"] = {
283218,
},
["Réanimation morbide"] = {
257846,
},
["Conflagration"] = {
120161,
},
["Visée"] = {
131024,
},
["Repousser"] = {
239315,
261481,
},
["Pierre d’âme"] = {
201060,
},
["Champ de poussière"] = {
48329,
},
["Arrêt du temps"] = {
246058,
},
["Siphon de sang"] = {
259195,
259222,
},
["Météore"] = {
120194,
120195,
},
["Lumière éclatante"] = {
138811,
},
["Création d'éclat d'âme"] = {
24827,
},
["Lance-flammes"] = {
133377,
133618,
417851,
},
["Torrent arcanique"] = {
297592,
},
["Transposition"] = {
1252811,
1253250,
1278019,
1278020,
1278141,
1278142,
1280559,
1280561,
1280603,
1280604,
1280613,
1280614,
1280637,
1280638,
1280643,
1280644,
1280656,
1280657,
1282749,
1282752,
1282754,
1282756,
1284148,
1284156,
1284164,
1284165,
1284166,
1284167,
},
["Chant de la sirène"] = {
186969,
},
["Fureur vertueuse"] = {
150626,
169368,
},
["Créature de cauchemar"] = {
418110,
},
["Annuler"] = {
473419,
},
["Trait de Vide"] = {
433974,
},
["Vague de puissance"] = {
137550,
},
["Attraction magnétique"] = {
120111,
},
["Renforcement"] = {
1301201,
},
["Bondir"] = {
226923,
},
["Terre sacrée"] = {
320737,
345059,
345062,
},
["Cyclone"] = {
1327112,
},
["Plongeon"] = {
188556,
188694,
},
["Présence spirituelle"] = {
1213779,
1213780,
1250990,
1265128,
},
["Distorsion spatiale"] = {
1281444,
},
["Téléportation à Dalaran"] = {
206277,
},
["Danse des lames"] = {
104995,
194257,
1241260,
},
["Hurlement"] = {
1251461,
},
["Auto-peur"] = {
68326,
},
["Réparation"] = {
1241817,
},
["Renversement"] = {
348481,
},
["Furie des vents"] = {
163084,
},
["Téléportation à Lune-d’Argent"] = {
255827,
},
["Rage de la nature"] = {
1245149,
},
["Déplacement"] = {
309322,
317259,
},
["Rupture de gravité"] = {
241902,
},
["Vue de l'ombre"] = {
34709,
},
["Jet d'eau"] = {
131548,
},
["Puissance de la Légion"] = {
221808,
},
["Lancer une torche"] = {
142251,
},
["Tempête arcanique"] = {
1227785,
},
["Métamorphe"] = {
138033,
},
["Pas de l’ombre"] = {
296264,
},
["Image miroir"] = {
391033,
},
["Marque de la mort"] = {
433421,
},
["Ruée"] = {
88539,
},
["Tourbillonnement"] = {
37363,
42563,
},
["Blessure purulente"] = {
1227025,
},
["Puissance de la tempête"] = {
385793,
},
["Dévorer"] = {
38979,
},
["Bouclier spirituel"] = {
130679,
},
["Bannissement"] = {
116272,
},
["Déferlante de flammes"] = {
407577,
},
["Découverte"] = {
1226632,
},
["Rayon de la corde"] = {
308574,
},
["Conduire véhicule"] = {
137253,
250616,
250637,
250673,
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
264320,
264321,
264323,
266204,
270231,
270272,
270273,
272858,
272962,
305367,
305386,
305389,
307416,
308606,
308607,
308608,
333644,
334764,
},
["Coup de foudre"] = {
386031,
},
["Feu"] = {
454734,
},
["Gangrefoudre"] = {
183272,
193739,
},
["Blessé"] = {
168215,
},
["Inoculé récemment"] = {
47675,
},
["Mole Machine Player Land"] = {
47676,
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
["Telestra Spawns Back In"] = {
47714,
},
["Effet du gong"] = {
47730,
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
["Aura lumineuse de Sombrefer, bleue"] = {
47759,
},
["Aura lumineuse de Sombrefer, rouge"] = {
47760,
},
["Headless Horseman Matron Quest Accepted"] = {
47768,
},
["Evènement de la matrone"] = {
47771,
},
["Distinction du seigneur"] = {
47786,
47787,
},
["Charge War Golem"] = {
47799,
},
["Mine chanteguerre"] = {
47839,
},
["Cosmetic - Purple Ghost Aura"] = {
47840,
},
["Rayon du Fléau"] = {
47850,
},
["P.E.M."] = {
47911,
},
["You're a ...! (Parent)"] = {
47912,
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
47963,
},
["[DND] Force Response - Salute (0. Aura)"] = {
47934,
},
["Pointe de cristal"] = {
47936,
47941,
47942,
47943,
47947,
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
},
["Soldat secouru"] = {
47967,
47968,
},
["Rempart du seigneur de guerre"] = {
47975,
},
["Rayon de conversion du Fléau"] = {
47976,
},
["Hippogriffe taxi pour Garde-Hiver"] = {
48013,
},
["Détruire un bâtiment de Joug-d'hiver"] = {
48034,
48035,
},
["Orb Visual"] = {
48044,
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
["Esprit de Compétition : participant (effet)"] = {
48056,
},
["Esprit de Compétition : vainqueur (effet)"] = {
48057,
},
["Placer l'offrande"] = {
48059,
},
["Aura oubliée"] = {
48143,
},
["Horseman's Conflagration Sound Throttle"] = {
48148,
},
["Horseman's Conflagration Sound"] = {
48149,
},
["Esprit de Compétition : participant"] = {
48163,
},
["Esprit de Compétition : vainqueur"] = {
48164,
},
["Canalisation d'Arugal"] = {
48185,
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
},
["Aura de soigneur"] = {
48200,
},
["Arugal Hulk Out Channel"] = {
48202,
},
["Kodo livré"] = {
48203,
48204,
},
["Écraser"] = {
48222,
48223,
},
["Saisir un squelette"] = {
48285,
},
["Lancer de squelette"] = {
48284,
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
["King Spirit 02 Visual"] = {
48311,
},
["King Spirit 03 Visual"] = {
48312,
},
["King Spirit 04 Visual"] = {
48313,
},
["Canaliser l'esprit -> Ymiron"] = {
48316,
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
["Création d'ambregraines"] = {
48330,
},
["Singeries"] = {
48333,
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
["Gémissement"] = {
48343,
},
["Helpless Wintergarde Villager Aggro Aura"] = {
48361,
48362,
},
["Grognements des toilettes"] = {
48382,
},
["Blessures infectées"] = {
354571,
},
["Attaque de Rob-fusée"] = {
49058,
},
["Instabilité violente"] = {
49171,
},
["Gryphon Taxi to Stars' Rest"] = {
49511,
},
["Toucher de glace"] = {
70589,
70591,
},
["Fusées d'appoint"] = {
142005,
142018,
},
["Griffon taxi pour le donjon de la Garde de l'ouest"] = {
50028,
},
["Mutation de la liqueur éthérienne"] = {
50368,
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
["Crystal Spike Pre-visual"] = {
50442,
},
["Chevaucher Wilhelm"] = {
50556,
},
["Charge de foudre"] = {
434466,
},
["Pourfendeur sauvage"] = {
50871,
},
["Roquette (touche cible)"] = {
50892,
},
["Kyle's Test Spell 2(Internal Only)"] = {
51220,
},
["Kill Credit"] = {
284843,
287454,
1219013,
},
["Projeter dans les airs"] = {
52063,
},
["L'appel de l'Etymidian"] = {
52081,
},
["Eléments maîtrisés"] = {
52290,
},
["Refroidissement"] = {
398845,
},
["Rugissement sauvage"] = {
52610,
62071,
},
["Poupée vaudou"] = {
122151,
},
["Terrifié"] = {
290022,
},
["Interrogatoire"] = {
295816,
295826,
295827,
},
["Barrière anti-magie"] = {
205727,
},
["Nova de foudre"] = {
57322,
140574,
},
["Indisposée"] = {
53017,
},
["Téléportation aux salles de Pierre"] = {
288106,
},
["Remove Haunted Memento"] = {
54041,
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
141553,
230352,
},
["Danse de Tyraël"] = {
54398,
},
["Feu d'artifice de Dalaran"] = {
243501,
},
["Régurgitation"] = {
237600,
},
["Rugissement"] = {
1264632,
},
["Appel de la tempête"] = {
183065,
191761,
},
["To Icecrown Airship - Teleport to Airship (A)"] = {
56917,
},
["To Icecrown Airship - Teleport to Airship (H)"] = {
57417,
},
["To Icecrown Airship - Player - Aura - Teleport to Dalaran Trigger"] = {
57461,
},
["Icecrown Airship - A - Attack - 03 Cannon Fire"] = {
57945,
},
["Icecrown Airship - A - Attack - 01 Target Check"] = {
57962,
},
["Icecrown Airship - A - Attack - 02 Cannon Shield Fire"] = {
58021,
},
["Icecrown Airship - H - Attack - 01 Target Check"] = {
58112,
},
["Apeuré"] = {
218958,
},
["Poigne des ténèbres"] = {
151313,
},
["Effondrement du portail"] = {
1226741,
},
["Frappe nécrotique"] = {
115803,
},
["Lance-roquettes"] = {
294011,
294012,
294013,
294014,
},
["Glissade"] = {
360868,
},
["Gavé de dinde"] = {
61813,
},
["Mascotte assise"] = {
61853,
},
["Fusion"] = {
419326,
},
["Souffle pétrifiant"] = {
216065,
},
["Jeune pousse de Teldrassil"] = {
62499,
62504,
},
["Rayon de soleil"] = {
396170,
},
["Vague de ténèbres"] = {
334187,
},
["Lier la vue à la grenade sous-marine"] = {
62695,
},
["Duel monté"] = {
62875,
},
["Imprégnation"] = {
315696,
332921,
},
["Invitation au tournoi d'Argent"] = {
63823,
},
["Invitation au tournoi d'Argent (effet)"] = {
63824,
},
["Fente"] = {
214666,
},
["Écrasement"] = {
317175,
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
["Force de la meute"] = {
359768,
},
["Champ magnétique"] = {
120099,
120100,
120102,
120118,
120119,
},
["Bond dévastateur"] = {
420961,
},
["Capture"] = {
334950,
336121,
},
["Réveillée"] = {
392453,
},
["[DND] Explosion"] = {
65725,
},
["Soigner la bombe"] = {
65886,
},
["Venomhide Raptor Spawn Check"] = {
66926,
},
["Quest Complete"] = {
206864,
},
["Salve de lames"] = {
325082,
},
["Fusil Gauss C-14"] = {
67366,
},
["Attaque du zergling"] = {
67400,
1224656,
1224665,
},
["Souvenirs des morts"] = {
67704,
},
["Nova d'air instable"] = {
68922,
},
["Jeune dragonnet onyxien"] = {
69006,
},
["Camera Shake - Tremor"] = {
69235,
155371,
},
["Création d'une épine de perforation"] = {
105151,
},
["Racheté"] = {
70012,
},
["[DND] Dustfall"] = {
70179,
},
["Repéré !"] = {
168455,
},
["Atterrissage brutal"] = {
70910,
},
["Sabotage"] = {
107268,
},
["Orbe gelé"] = {
327137,
},
["Gaz asphyxiant"] = {
279197,
},
["Copie des dégâts"] = {
125458,
},
["Tempête grandissante"] = {
376117,
},
["Miasme de terreur"] = {
74061,
},
["Tir de roquette"] = {
135536,
135537,
},
["Transformation de cristal"] = {
74485,
},
["Sauvetage"] = {
370237,
386239,
},
["Souffle de la tempête"] = {
220379,
},
["Lier la vue à Pollard"] = {
74886,
},
["Inspiration"] = {
122852,
},
["Ping"] = {
120510,
120602,
120603,
133482,
166339,
},
["Rugissement désorientant"] = {
377707,
},
["Pointe de terre"] = {
381361,
},
["Ralliement"] = {
336166,
},
["Corrompu"] = {
463598,
},
["Brian's 4.0 Taxi Start Spell"] = {
75812,
},
["Restauration terrestre"] = {
76144,
},
["Éclaboussure élémentaire"] = {
76149,
},
["Observe Gnaws"] = {
76745,
},
["Examen"] = {
187307,
228933,
},
["De plein fouet"] = {
347210,
},
["Invocation d'un totem"] = {
118293,
118294,
118295,
118296,
},
["Rockpool Rope Beam R"] = {
77455,
},
["Taxi to Thal'darah Overlook"] = {
77600,
},
["Gangrimprégné"] = {
233482,
233994,
233995,
234402,
237733,
240368,
},
["Nemesis Crystal Red Glow Effect"] = {
77742,
},
["Nemesis Crystal Examination"] = {
77753,
},
["Consommer l’essence"] = {
284891,
},
["Rockpool Rope Beam L"] = {
79380,
},
["Rethiel's Bloom"] = {
79382,
},
["Plaquage"] = {
127342,
},
["Folie sanguinaire"] = {
378063,
},
["Barrière"] = {
1226439,
},
["Ongolongo - Chain Visual"] = {
79806,
79807,
},
["Déplacement temporel"] = {
296644,
},
["Brume rouge"] = {
302455,
},
["Feu !"] = {
125611,
1214601,
1216521,
},
["Corde cosmétique"] = {
81759,
},
["Update Phase Shift"] = {
384178,
},
["Gelé"] = {
154817,
},
["Vents tournoyants"] = {
160948,
},
["Entraînement au combat"] = {
323071,
},
["[DND] Branching Death"] = {
84592,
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
["Harrison's Rope Beam"] = {
85051,
},
["Dust Explosion"] = {
133874,
138970,
},
["Harrison's Rope Beam 01"] = {
85316,
94020,
},
["Harrison's Rope Beam 02"] = {
85323,
94021,
},
["Barrage de lumière"] = {
312633,
},
["Corde de Fiona en main gauche"] = {
85610,
},
["Corde de Fiona en main droite"] = {
85611,
},
["Observe Gnaws 02"] = {
86437,
},
["Collecte"] = {
314724,
361757,
},
["Forme éthérienne"] = {
296497,
},
["Bois"] = {
261665,
},
["[DNT] Cancel"] = {
1239921,
1240087,
1241607,
},
["Cosmetic Rope"] = {
87926,
},
["Bombes"] = {
119342,
},
["Désactivé"] = {
241358,
247196,
},
["Machine Gun Impact"] = {
93479,
},
["Prêt pour la bataille"] = {
210418,
},
["Maillet !"] = {
89442,
},
["Mouette de Rouillemont"] = {
90268,
},
["Bébé tatou"] = {
96452,
},
["Tunnel de vent"] = {
373173,
},
["Renardeau"] = {
93698,
},
["Flot de flammes du lance-flammes"] = {
91101,
},
["Vénération"] = {
91317,
},
["Erratique"] = {
366682,
},
["Cosmetic - Multicolor Ghost Aura"] = {
93853,
},
["Camera Shake - Demon Creator"] = {
94157,
},
["Invocation d'un Draeneï"] = {
94400,
},
["Ride Vehicle"] = {
120059,
164314,
276783,
276788,
276789,
276796,
276799,
276801,
286660,
},
["Boire une potion de mana"] = {
94527,
},
["Summon Sword Dancers"] = {
94691,
},
["Camera Shake"] = {
151232,
151239,
151240,
},
["Moonkin Hatchling Sit [DND]"] = {
95800,
},
["Moonkin Hatchling Dance [DND]"] = {
95801,
},
["Wintersaber Cub Spawn Check"] = {
96108,
},
["Aide de Bwemba"] = {
96613,
},
["Recherche"] = {
265602,
265608,
265609,
265611,
265612,
1226635,
},
["En manque de venin"] = {
1302078,
},
["Filet de la Lame-Ardente"] = {
96661,
},
["[ph] Bwemba Cleanse Serpent Poison Credit"] = {
97295,
},
["Cocon braisetoile"] = {
97503,
97535,
97539,
},
["Invocation d’un druide d'Hyjal capturé"] = {
97518,
97986,
},
["Invocation d’une Gardienne de l’ombre"] = {
97561,
},
["Chaînes du gardien"] = {
97586,
97994,
97996,
},
["Invocation d’un flagellant de feu"] = {
98144,
98212,
98220,
98298,
},
["Invocation de strangleliane"] = {
98217,
},
["Frénésie sanglante"] = {
265069,
},
["Immolation de Tarecgosa"] = {
98271,
98425,
},
["Invocation d'Avrilla"] = {
98299,
},
["Invocation d’un arbre ravivé"] = {
98372,
},
["Essence de Tarecgosa"] = {
100169,
},
["Effondrement de rocher"] = {
127256,
},
["Summon Burnt Tree Controller"] = {
99227,
},
["Affamé"] = {
333726,
},
["Défenseur de Grom'gol - Échec"] = {
99420,
},
["Scintillement"] = {
274744,
296259,
354839,
},
["Permission"] = {
306614,
306671,
306674,
},
["Test Spell"] = {
199342,
},
["Graine de Malfurion"] = {
100490,
},
["Splendeur de la nature"] = {
100494,
},
["Don de Malfurion"] = {
100507,
},
["Invocation d’une graine de l’arbre sentinelle"] = {
100510,
},
["Planter la graine de la Sentinelle"] = {
100603,
},
["Fusée de Ricket"] = {
100607,
},
["Trophée macabre"] = {
100776,
},
["Charge bondissante"] = {
190741,
},
["Cosmetic Rope Beam"] = {
103109,
119901,
119959,
},
["An Windfur (Boss Fight summon)"] = {
103715,
},
["Torrent de givre"] = {
103962,
104050,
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
["Force élémentaire"] = {
154458,
},
["Danse d’acier"] = {
272026,
},
["[DND] Spooky Ghost Aura"] = {
105202,
},
["Frightened Winds Offtime Aura"] = {
105678,
},
["Etendard de Theramore"] = {
105690,
},
["Rocket Radio"] = {
105724,
},
["Tourbillon de lames"] = {
105856,
},
["Saut pandashan"] = {
115414,
115415,
115416,
},
["Salut pandashan"] = {
106046,
106211,
119054,
119060,
},
["Invocation d’Anduin"] = {
106077,
113825,
133981,
133992,
},
["Éclaboussure d’hydrolance"] = {
106216,
},
["Posture de parade"] = {
106844,
},
["Pourchasser"] = {
106476,
106865,
118961,
},
["Shan Jitong Kill Credit"] = {
106557,
},
["Acier tourbillonnant"] = {
106699,
},
["Projection de chi"] = {
106825,
},
["Crapaud dans une bouteille"] = {
106845,
},
["AICast: Bottle Toad"] = {
106846,
},
["Corruption sha"] = {
127887,
},
["Pick a Player"] = {
107097,
},
["Siphon d’énergie"] = {
228342,
},
["The Golden Dream: Teleport"] = {
107972,
},
["Tirer sur le cordon"] = {
108689,
},
["Altérer le temps"] = {
348432,
},
["Images miroir"] = {
109126,
118220,
},
["Placeholder"] = {
461147,
461148,
},
["Atténuation"] = {
122440,
122444,
122448,
122454,
122474,
122479,
122496,
122497,
122513,
122514,
123721,
123722,
127834,
},
["Shado-pan Vanish"] = {
115410,
},
["Sentinel Vision"] = {
110623,
},
["Lames de lumière"] = {
112955,
},
["Reset Dog"] = {
111674,
},
["Ténébreux"] = {
120767,
},
["Porte des démons"] = {
130935,
207944,
210230,
},
["Sans armure"] = {
113969,
113970,
},
["Force Cast"] = {
112962,
},
["Recherche d’ennemis"] = {
113384,
},
["Gémissement de désespoir"] = {
113998,
},
["Appel désespéré"] = {
114849,
},
["Charmer Daggin"] = {
114894,
},
["Briser la terre"] = {
150292,
150294,
150295,
},
["Player Farm - Plot 1 Harvest Cooldown"] = {
115641,
},
["Player Farm - Plot 2 Harvest Cooldown"] = {
115645,
},
["Foire d’empoigne"] = {
115674,
},
["Étreinte spirituelle"] = {
116158,
},
["Poupées vaudou"] = {
115999,
116000,
},
["Experienced Guide Despawn Trigger"] = {
116024,
},
["Despawn Experiended Guide"] = {
116025,
},
["Handicap"] = {
292785,
},
["Trépassé"] = {
116161,
},
["Trépasser"] = {
116166,
116195,
},
["Invocation de totem des esprits"] = {
116964,
},
["Fil vital ténu"] = {
116227,
121475,
},
["Sectionner l’âme"] = {
116275,
116276,
131673,
131675,
131677,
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
["Explosifs trolls"] = {
116545,
},
["Abandon Vehicle"] = {
116559,
},
["Ruée trolle"] = {
116606,
116607,
},
["Passage vers le monde des esprits"] = {
116827,
122180,
122181,
},
["Puiser dans le monde des esprits"] = {
117002,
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
["Manger"] = {
267631,
},
["Ame frêle"] = {
117723,
},
["Aller simple"] = {
117730,
},
["Summon Shadow Kick"] = {
117883,
117884,
},
["Troll Door Smasher Recoil"] = {
117985,
},
["Dégâts du vaudou"] = {
118058,
118059,
},
["Activation"] = {
291222,
1247306,
1247319,
1247321,
1263994,
1264474,
1266459,
1288951,
},
["Bassin d'harmonie"] = {
118369,
},
["Quest - Kiun-Lai Summit - Give Explosives"] = {
118245,
},
["Cosmetic - Red Ghost Aura"] = {
118265,
},
["Destination finale"] = {
118469,
},
["Cannoneer Spawn"] = {
118511,
},
["Giant Growth - 500%"] = {
118652,
141920,
},
["Caravane en selle"] = {
268492,
},
["Activer un chef de clan"] = {
119475,
},
["Barricade"] = {
1243715,
},
["Initialize Clan Leaders Encounter"] = {
119501,
},
["Attaquer le clan rival"] = {
119533,
},
["Semer le chaos"] = {
119679,
},
["Tower Interact"] = {
119854,
},
["Quilen Pounce Targeting"] = {
119957,
},
["Derviche tourneur"] = {
119981,
119982,
120063,
},
["Explosion poussiéreuse"] = {
298776,
327169,
393856,
440704,
},
["Voodoo Dolls in 5"] = {
120299,
},
["Voodoo Dolls Recast"] = {
120323,
},
["Voodoo Doll Manager"] = {
120357,
},
["Échelle : 105-110%"] = {
120374,
123169,
},
["Échelle : 115-120%"] = {
120375,
123168,
},
["Échelle : 95-100%"] = {
120379,
123167,
},
["Challenge Mode Start - Send Event"] = {
120382,
},
["Interact Transition"] = {
120419,
},
["Vider le tonneau"] = {
120448,
},
["A sec"] = {
120450,
},
["Choisir cible d’onde de choc"] = {
120499,
},
["Retour de l’âme"] = {
120715,
},
["Fusil-dragon pandashan"] = {
120964,
},
["Ping Aura"] = {
120915,
121256,
133481,
144354,
},
["Grunt Aura - Melee"] = {
121658,
},
["Grunt Reaction - Melee"] = {
121660,
},
["Grunt Reaction - Ranged"] = {
121661,
},
["Grunt Aura - Ranged"] = {
121662,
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
["Copie des points de vie"] = {
122074,
},
["Proc on Any Harmful Hit"] = {
122077,
},
["Recherche de canonniers"] = {
122247,
},
["Sonic Ring Visual [DNT]"] = {
122334,
},
["Summon Sonic Rings - Tri Shot"] = {
122362,
},
["Summon Sonic Rings - 4 Diagonals"] = {
122365,
122366,
122367,
122368,
},
["Summon Sonic Rings - Sprial Clockwise"] = {
122375,
},
["Summon Sonic Rings - Ripple"] = {
122377,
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
["Summon Sonic Rings - Quad Shot"] = {
122437,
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
["Summon Sonic Rings - Backwards"] = {
122511,
},
["Summon Sonic Rings - Forward and Back"] = {
122512,
},
["Annulation du bruit"] = {
122706,
122707,
},
["Force et brio"] = {
122713,
},
["Create Noise Cancelling Area Trigger"] = {
122731,
},
["Convertir"] = {
122740,
123119,
},
["Expiration"] = {
122761,
},
["Éclaircissement de voix"] = {
122933,
},
["Atténuer"] = {
122970,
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
["Invocation d’un quilen de jade pour butin"] = {
123224,
},
["Proie"] = {
123251,
123253,
},
["Ambush Quest Credit"] = {
123337,
},
["Cancel Aura"] = {
285941,
298547,
},
["Frappes vitales"] = {
123421,
},
["Test"] = {
303089,
303094,
306308,
321184,
395073,
395384,
430146,
453805,
1213284,
1260213,
},
["Armure cyclonique"] = {
123491,
},
["Dévotion éternelle"] = {
123502,
},
["Derniers instants"] = {
123619,
},
["Ruée zélée"] = {
123638,
},
["Summon Sonic Rings - Three Spokes"] = {
123719,
},
["Phéromones de zèle"] = {
123811,
123833,
124018,
},
["Summon Shomi (Force Cast)"] = {
123897,
},
["Échelle : 95-120%"] = {
123978,
127595,
127596,
},
["Mogu'shan Palace - Achievement - Jade Quilen - Success"] = {
124352,
},
["Sonic Pulse Visual"] = {
124668,
},
["Summon Sonic Pulse"] = {
124669,
},
["Reunited Quest Abandon Clean-Up"] = {
125065,
},
["Rons's Test Misc"] = {
125255,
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
["Raggis Ride Vehicle"] = {
125386,
},
["Burrow Charge - Pick a Target"] = {
125400,
},
["Visez !"] = {
125609,
},
["Roquette de Ruk-Ruk"] = {
125613,
},
["test"] = {
244059,
},
["Heart of Fear - Zor'lok - Achievement - Loot Bug"] = {
125784,
},
["Parasite zélé"] = {
125785,
},
["À ta santé"] = {
125836,
},
["Singe au visage !"] = {
125929,
},
["Activation de l’artéfact"] = {
126022,
},
["Ruine fumante"] = {
126287,
126296,
},
["Ailes de mantides"] = {
127498,
},
["Teleport (DNT)"] = {
1259832,
1259834,
},
["Entaille latérale"] = {
126887,
},
["Rugissement vibrant"] = {
127254,
},
["Fracas de jade"] = {
127258,
},
["Piétinement de jade"] = {
127259,
},
["Pick Shock Therapy Target"] = {
127279,
},
["Tornade déchaînée"] = {
375770,
},
["Vortex sha"] = {
127336,
},
["Sha de lance"] = {
127339,
},
["Fixation enragée"] = {
127340,
},
["Flaque de bile"] = {
127343,
},
["Choix de la personne à soigner"] = {
127383,
},
["Briser la cage mantide"] = {
127400,
},
["Cri primitif"] = {
127414,
},
["Défoncer la porte"] = {
127419,
127420,
127421,
},
["Écho de Zor'lok"] = {
127496,
},
["Génération d’écho"] = {
127545,
},
["Frappes frénétiques"] = {
1311850,
},
["Only Hover Idle [DNT]"] = {
127603,
},
["Activate Mogu Runes [DNT]"] = {
127605,
},
["Horde Hub Swap Cancel"] = {
127613,
},
["Horde Hub Swap Complete"] = {
127614,
},
["[DNT] Explosion"] = {
428774,
},
["Mod Scale 95-120% + Sha Birth"] = {
128342,
},
["Shadow Geyser [DNT]"] = {
128420,
},
["Cosmetic - Green Ghost Aura"] = {
128665,
},
["[DNT]Change Seat - 3"] = {
128723,
},
["[DNT]Paoquin Hollow - Zijin Hollowfly spawn spell"] = {
129011,
},
["Drink Health Potion"] = {
129130,
},
["[DNT] Kick Players into Play"] = {
129354,
},
["[DNT] Jump into Play"] = {
129355,
},
["[DNT] Mantid Jump Into Fly"] = {
129414,
},
["Zouchin Invasion Clean-UP"] = {
129509,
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
["Player Farm - Plot 15 Harvest Cooldown"] = {
129532,
},
["Player Farm - Plot 16 Harvest Cooldown"] = {
129533,
},
["Create Bonus Noise Cancelling Area Trigger [DNT]"] = {
130303,
},
["Tir d’artillerie"] = {
130495,
130496,
},
["Bond dans la mêlée"] = {
130528,
},
["forcecast"] = {
130921,
},
["make the crane do something"] = {
130922,
},
["Porte des démons (téléportation)"] = {
130936,
130943,
130944,
130945,
130946,
130947,
},
["[DNT] Make Player Vehicle"] = {
131035,
},
["Morsure de requin"] = {
131109,
223968,
},
["[DNT] Shark Attack"] = {
131111,
},
["Congealed Terror Visual"] = {
131348,
},
["Répliques"] = {
210712,
},
["Rouge"] = {
131687,
},
["Nova de poussière"] = {
131721,
},
["Congealed Despair Visual"] = {
132094,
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
["Oblitération"] = {
358640,
},
["Pris au piège"] = {
305926,
},
["Trap Crane Event (H)"] = {
133173,
},
["Trap Tiger Event (H)"] = {
133174,
},
["Trap Crane Event (A)"] = {
133178,
},
["Trap Tiger Event (A)"] = {
133179,
},
["Barrage de fusées gobelines"] = {
133223,
},
["Destin ténébreux"] = {
133341,
},
["Placeholder Spell"] = {
133665,
133666,
133667,
133668,
133669,
},
["Métal lourd"] = {
448416,
},
["Invocation de Sarannha"] = {
135119,
135126,
135198,
135208,
},
["Invocation d’Avartu"] = {
135135,
},
["Invocation d’un mage de Darnassus"] = {
135168,
},
["Invocation d’Ishi"] = {
135212,
135214,
},
["Invocation de liane sauvage"] = {
135410,
},
["Charge brutale"] = {
135429,
},
["Sonnerie"] = {
307434,
317238,
351673,
351724,
351726,
351727,
351729,
351730,
351731,
351732,
},
["Mauvaise haleine"] = {
142994,
},
["Vents impétueux"] = {
385154,
},
["Charmer Amber"] = {
135641,
},
["Charmer Mishka"] = {
135642,
},
["Charmer Sully"] = {
135653,
},
["Barrage de mortier de Bertha"] = {
135833,
},
["Invocation d’un portail pour Darnassus"] = {
135888,
},
["Mot sacré : Châtiment"] = {
135925,
},
["Puissance déchaînée"] = {
135931,
136038,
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
["Charmer Kromthar"] = {
135968,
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
["QA Test - Push Loot - Force Mailer"] = {
136651,
},
["Invocation d’un basilic"] = {
361074,
},
["Test Spell 2"] = {
256466,
},
["Cosmetic - Ghost Aura"] = {
137135,
137321,
137549,
137649,
151033,
},
["Mal de tête"] = {
1251622,
},
["Cosmetic - Buried Aura"] = {
137322,
},
["Échelle des passagers"] = {
137324,
137325,
},
["Cosmetic - Turn Invisible"] = {
137358,
},
["Cosmetic - Soul Harvest"] = {
137383,
},
["Désir de vivre"] = {
137551,
},
["Cosmetic - Health Equalize"] = {
137970,
},
["Cosmetic - Lightning Pillar Beam"] = {
138090,
},
["Cosmetic - Lightning Pillar Spark"] = {
138091,
138152,
138153,
},
["Puissance runique"] = {
138214,
195191,
},
["Feu de forge"] = {
210347,
},
["Point of Light Visual"] = {
138725,
},
["Visuel de Lumière éclatante"] = {
138807,
},
["Cosmetic - Red Pool"] = {
139088,
180573,
},
["Bassin de sang"] = {
151080,
153018,
},
["Bannière de l’empire mantide"] = {
139775,
},
["Échelle de l’hydre"] = {
140029,
},
["Defender Self Stun DND"] = {
140120,
},
["Anvil Active Cosmetic DND"] = {
140134,
},
["Find Anvil Stalker Dest Dummy"] = {
140140,
},
["Defender High HP Cosmetic (DND)"] = {
140337,
},
["Plaie de la pierre"] = {
140486,
},
["Invocation d’un portail pour l’île du Tonnerre"] = {
140491,
140492,
},
["Paf !"] = {
193697,
},
["Totem de double vue"] = {
155101,
},
["Vagabonder"] = {
433030,
},
["Reverse Cast Give Credit 1"] = {
141272,
},
["Reverse Cast Give Credit 2"] = {
141275,
},
["Reverse Cast Give Credit 3"] = {
141297,
},
["Arme"] = {
396653,
},
["Jet de dé maudit"] = {
142061,
},
["Clear Dice Debuff"] = {
142467,
},
["Souffle de faucon-phénix"] = {
142643,
},
["Ghost Pirate Cosmetic"] = {
142873,
},
["Claquement"] = {
142996,
},
["Prêt à exploser"] = {
468549,
},
["Deactivated Spawn Handler"] = {
143486,
},
["Activated Spawn Handler"] = {
143488,
},
["Prêt à se battre"] = {
287000,
},
["Verrouillé"] = {
303152,
},
["Eradiquer"] = {
184592,
},
["Spawn Dragon Turtle Boss"] = {
144055,
},
["Stalker Clean-up Effect"] = {
144219,
},
["Fuite"] = {
279332,
294974,
},
["Cage d’obsidienne"] = {
144603,
144621,
},
["[DND] Moon Moon Dance"] = {
144764,
},
["Inspiration d’ogre"] = {
145021,
},
["Launch Quest - Frostfire Ridge - Kill Guttra Wolfchew (JP3)"] = {
146579,
},
["Invocation d’une âme en peine du Vide"] = {
212870,
},
["Apparition"] = {
265296,
330539,
},
["Trésor de Cahn"] = {
147020,
},
["Centrifuge NYI"] = {
147099,
},
["Complete Quest - Frostfire Ridge - Kill [Named Leader] (JP3)"] = {
147109,
},
["test - hw"] = {
147303,
},
["Trophée du tueur de géants"] = {
147753,
},
["Renversé"] = {
297911,
},
["Serment du gardien de feu"] = {
148387,
},
["Tempête de neige"] = {
373198,
},
["Attaque à la roquette"] = {
283905,
298427,
298754,
298763,
302234,
302235,
456725,
},
["Explosion de porte"] = {
148964,
},
["Pet Roar (Zao)"] = {
149281,
},
["Aide"] = {
410174,
},
["Shadowmoon Valley - Foreling Forest - Free Drainei event - (Jp3)"] = {
149604,
},
["Lancer de terre"] = {
150076,
},
["Lancer de flamme"] = {
150078,
},
["Blink"] = {
150429,
},
["Guerrier huran"] = {
150591,
150592,
150593,
},
["Réseau de lianes"] = {
150712,
},
["Portail du Vide"] = {
261615,
},
["Shrink Cast"] = {
150814,
},
["Shadowmoon Valley 6.0 - Iron Horde - Trigger Summon Scouts finale in the Iron Horde area (JP3)"] = {
150835,
},
["Mod Scale 70-130%"] = {
151051,
},
["Carcasse fraîche"] = {
151064,
151121,
},
["Trophée osseux"] = {
151073,
151078,
},
["Débandade"] = {
151358,
},
["Jagahari rejoint le groupe"] = {
151736,
},
["Jagahari Responds: Quest accepted Bully Beatdown (JP3)"] = {
151793,
},
["Jagahari Responds: Objective Completed- Spikey Shield (JP3)"] = {
151798,
},
["Chaîne attirante"] = {
151806,
},
["Jagahari Responds: Objective Completed- Spikey Club (JP3)"] = {
151851,
},
["Jagahari Responds: Objective Completed- Jagahari's Charm (JP3)"] = {
151853,
},
["Big Plant Death Response"] = {
151877,
},
["Racine rejoint le groupe"] = {
152206,
},
["Cosmetic - Smoke Transform"] = {
152491,
},
["Bird Attack on Pride Leader Response"] = {
152501,
},
["Cannot Move Aura"] = {
152503,
},
["Cannot Mine Aura"] = {
152505,
},
["Trophée du traqueur de gronns"] = {
152512,
},
["Y'kish Responds: Greatscar Intro- (JP3)"] = {
152554,
},
["Tracking Quest Complete - Greatscar Intro"] = {
152565,
},
["Coup d’explosion de bouclier"] = {
152677,
},
["X Tracker"] = {
152681,
},
["Y Tracker"] = {
152682,
},
["Dummy Spell - Y'kish responds to Greatscar Final Fight"] = {
152734,
},
["Affres de l’agonie"] = {
272796,
},
["Mod Scale 135-150%"] = {
152765,
},
["Mod Scale 65-80%"] = {
152790,
},
["Send Event"] = {
204322,
204323,
204325,
204326,
229505,
258129,
284746,
398596,
},
["Forcecast"] = {
154408,
},
["Mod Scale 20-30%"] = {
152827,
},
["Send Sah’rhee Spawn Event"] = {
152900,
},
["Série de morsures"] = {
152972,
},
["Puissance de vapeur"] = {
153066,
},
["Quest Start - Potion Preparation - Y'kish talks (Jp3)"] = {
153129,
},
["Quest Complete - Potion Preparation - Y'kish talks (Jp3)"] = {
153134,
},
["Objective Complete - Punishing the Pride - Find Skreek Dead - Y'kish talks (Jp3)"] = {
153135,
},
["Objective Complete - Punishing the Pride - Swiftshadow Escapes - Y'kish talks (Jp3)"] = {
153143,
},
["Quest Complete - Punishing the Pride -  Y'kish Paths to Final postion (Jp3)"] = {
153148,
},
["Tracking Quest Complete - Saberon Servent Snip Scene."] = {
153155,
},
["Y’kish rejoint le groupe"] = {
153171,
},
["Cosmetic - Mini Dark Portal Shader"] = {
153219,
},
["Dark Portal Toy Summon Logic"] = {
153223,
},
["Spongieux"] = {
153270,
},
["Dummy Spell - Swiftshadow Lands"] = {
153507,
},
["Quest Complete - Punishing the Pride -  Y'kish Ending Text (Jp3)"] = {
153519,
},
["Event Controller Spawn Wave 1"] = {
153835,
165335,
},
["Event Controller Spawn Wave 2"] = {
153837,
165342,
},
["Dummy Spell - Thaelin Responds (Quest Start)"] = {
154077,
},
["Intreraction Spell - Greblin Sparkshift"] = {
154434,
},
["Armé"] = {
291557,
1294843,
},
["State Applicator"] = {
154818,
},
["Test Interact Spell"] = {
154819,
},
["Tracking Quest Complete - Aklana Rescue"] = {
154937,
},
["Debug - Garrison - Event - Danger - Destroy Hiding Spots"] = {
154978,
},
["Fauchage"] = {
1301139,
1301140,
},
["Enlever le collier d’esclave"] = {
155083,
},
["Update Phases"] = {
294488,
368681,
},
["Destruction de fournitures minières"] = {
155218,
},
["Abandon Quest"] = {
185793,
186014,
186149,
186171,
188430,
205469,
206719,
206806,
207214,
},
["Consommer le minerai rochenoire"] = {
155862,
},
["Borisari Quest Accept"] = {
155863,
},
["UNUSED"] = {
316431,
},
["Nettoyage"] = {
1240460,
},
["Mod Scale 10-30%"] = {
156328,
},
["Pose d’un explosif"] = {
156329,
156360,
156361,
156362,
156364,
},
["Contrôle de véhicule"] = {
396462,
396464,
407857,
},
["Cosmetic"] = {
1249175,
},
["Démolition"] = {
1227756,
},
["Explosion nécrotique"] = {
315907,
},
["Placer le totem"] = {
158194,
},
["Rituel terminé"] = {
158202,
},
["Métamorphose en lieur de flamme"] = {
158214,
},
["Send Event to Drek'Thar"] = {
158222,
},
["Cosmetic - Scary Ghost Form Aura"] = {
158254,
},
["Play Scene: End"] = {
158257,
},
["Allow Interact with Great Rylak"] = {
158359,
},
["Lumière radieuse"] = {
449686,
449720,
},
["Vagues de flammes"] = {
424918,
},
["Chasser"] = {
202579,
},
["Lâcher"] = {
361520,
363134,
363158,
391985,
393390,
},
["Rexxar lance gobelin"] = {
159351,
},
["Cosmetic - 6.0 Invasion Ghost Form Aura"] = {
159471,
},
["Renvoyer un esprit"] = {
159553,
},
["Son de cor de Rexxar"] = {
159559,
},
["Renvoi d’Haratha"] = {
159578,
},
["Sales rats acceptés"] = {
159789,
},
["Accept Quest \"Downsizing the Darktide\""] = {
159941,
},
["Force Cast - Garrison Trees Summon Loggers - Clearing 001"] = {
160221,
},
["Force Cast - Khadgar Opens the Portal"] = {
160395,
},
["Test - Give Sword"] = {
160441,
},
["Follower 001"] = {
160471,
},
["Dummy Spell - Accept Plant the Flag"] = {
160611,
},
["Mod Scale 140%"] = {
160758,
},
["Shadowmoon Opening"] = {
160811,
},
["Garrison Attack - Debug Event - Progress - Stage 1"] = {
160873,
},
["Garrison Attack - Debug Event - Progress - Stage 2"] = {
160874,
},
["Trigger Multispells (Establish Garrison)"] = {
161031,
},
["Trigger Multi Spells - Qiana Moonshadow accepts (Follower 001 Mission)"] = {
161050,
},
["Rayon de chaîne"] = {
226422,
},
["Trigger Multi Spell - Miners enter the cave"] = {
161216,
},
["Trigger Multi Spells - Clip King Deathbloom Complete"] = {
161658,
},
["Portail"] = {
1270127,
},
["Garrison - Attack - Lightning Strike - Cosmetic"] = {
283299,
},
["Renvoyer les grenouilles boueuses"] = {
162262,
},
["Marquer les catapultes"] = {
162376,
},
["Mod Scale -50%"] = {
162428,
},
["Mod Scale -70%"] = {
162457,
},
["Trigger Multi Spells - Loola's Love Complete"] = {
162471,
},
["Fief : cabane de pêche"] = {
162524,
},
["Dummy- Bloom Trap"] = {
162987,
},
["Cristallisation"] = {
433666,
433667,
433668,
433670,
433673,
},
["Trigger Multi Spells - Paralyzed Herbalist"] = {
163115,
},
["Abandonner la quête"] = {
208657,
208996,
214310,
216321,
223323,
223489,
398160,
398163,
398164,
398165,
398166,
},
["Ritual Circle Credit A"] = {
163551,
},
["Lancer le combat de génésaures"] = {
163579,
},
["Ritual Circle Credit B"] = {
163648,
},
["Ritual Circle Credit C"] = {
163649,
},
["Reverse Cast Launch NPC Pet Battle"] = {
163778,
},
["Effondrement de toit"] = {
163891,
},
["Shadows of Sketts: Complete"] = {
164046,
},
["Cancel Summons"] = {
164098,
},
["Pose de la bombe incendiaire"] = {
164385,
},
["Fief : mine"] = {
164500,
},
["Force Cast - Kill Credit - Baros Runs to Barracks"] = {
164562,
},
["Canon à poneys"] = {
164607,
},
["Debug - Garrison - NPC Takes Break - Remove Break Aura"] = {
164748,
},
["Invocation d’un garde-serre de Terokkar"] = {
164875,
},
["Choix du personnage-joueur"] = {
305226,
},
["Fief : jardin de simples"] = {
165077,
},
["Mod Scale -20%"] = {
165091,
},
["Communion avec le Vide"] = {
1248060,
},
["Destruction de spore"] = {
165990,
},
["Polymorph"] = {
166060,
181752,
185255,
246597,
255349,
255350,
259150,
},
["Rivett conduit un véhicule"] = {
166064,
},
["Terre fissurée"] = {
412370,
},
["Trigger Multi Spells- Summoned Rylak - Quest Accept - Q34354"] = {
166912,
},
["Pièces de fer ternies"] = {
166929,
166935,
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
["Roublardise du rylak"] = {
167165,
},
["Crochets d’acier"] = {
167252,
},
["Firefly Scene"] = {
167611,
},
["Puissance"] = {
289670,
289671,
289752,
289758,
289763,
289764,
},
["Scène de cafard"] = {
168145,
},
["Coffre"] = {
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
},
["Servo-gant de méga coup de poing"] = {
168538,
},
["Entamer la conversation : Épine contre assassin de la Lame-Ardente 001"] = {
168585,
},
["Force Cast - Summon Burning Blade Assassin 003"] = {
168830,
},
["Bolas explosives"] = {
330555,
},
["Trigger Multi Spells - Cancel Dummy Auras - Abandon Q36160 (Every Rose has its Thorn)"] = {
169055,
},
["Seed Tender Tomen - Sale"] = {
169213,
},
["Desi et Groopy les aventuriers"] = {
169353,
},
["Spawn Check"] = {
169510,
},
["Garrison - Attack - Victory - No Buildings Damaged"] = {
169636,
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
["Garrison - Attack - Victory - Ecology Primals"] = {
169648,
},
["Garrison - Attack - Victory - Ecology Breakers"] = {
169649,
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
["Garrison - Attack - Victory - Ecology Ogre"] = {
169655,
},
["Garrison - Attack - Victory - Ecology Shadow Council"] = {
169656,
},
["Trigger Multi Spell - Breadcrumb (Deeper into the Blasted Lands)"] = {
169727,
},
["Trigger Multi Spell - Breadcrumb (Deeper into the Blasted Lands) (Maraad)"] = {
169739,
},
["Entrer dans la Taupe mécanique"] = {
169974,
176641,
},
["Détacher"] = {
1227956,
},
["Démarrer une conversation"] = {
1219014,
},
["Abandon Quest - Dirty Rats (Darktide Roost)"] = {
170768,
},
["Souffle du Vide"] = {
1283430,
},
["Le Vide"] = {
400659,
},
["Vide dévorant"] = {
1228182,
},
["[DND] Embedded Gold Icon"] = {
171242,
},
["Gobelins guéris pilotant le véhicule"] = {
171356,
},
["L’œil d’Aman’Thul"] = {
171458,
},
["Marqueur de raid 6"] = {
171555,
},
["Marqueur de raid 7"] = {
171556,
},
["Marqueur de raid 8"] = {
171557,
},
["Rituel du Vide"] = {
1214717,
},
["Bulle"] = {
258478,
429437,
},
["Attaque de fief - Quête de niveau maximum"] = {
172806,
},
["Roben - Field Cook - Conversation"] = {
173041,
},
["Elodor Elder Dinner - Conversation"] = {
173171,
},
["Activer"] = {
411401,
422263,
},
["Libérer l’âme"] = {
1314358,
},
["Boire la potion de restauration"] = {
173848,
},
["Waygate Credit"] = {
173932,
},
["Tremblement de ruée"] = {
174797,
},
["Unused"] = {
194092,
247820,
},
["Fief - Réinitialiser la course des gardes"] = {
174977,
},
["Réussite"] = {
383655,
},
["Brise-volonté"] = {
227670,
},
["Montants des récompenses de quête de joaillerie"] = {
176844,
},
["Création de sifflet"] = {
177251,
177252,
177253,
177254,
177255,
177256,
},
["TEST - DND"] = {
177324,
177325,
177326,
177327,
},
["Garrison - Summon Lightning Strike, MANY"] = {
177426,
},
["Trigger Multispells - Complete quest - 34692 (Delegating on Draenor)"] = {
177500,
},
["Nagrand 6.0:JP3 - Lancer la quête - Des nouvelles pour Nixxie (Alliance)"] = {
177981,
},
["Crédit de mort - Nagrand 6.0:JP3 - Le précipice Brisé - Le bien le plus précieux de Brokyo"] = {
177989,
},
["Quest Complete - Tracking Quest - See Closed Chest - Horde - Garrison Attack"] = {
178136,
},
["Trigger Multi Spells - Accept Quest - The Stolen Heart"] = {
178146,
},
["Festin de crabe"] = {
178181,
},
["Quest Failed - Finding a foothold"] = {
178783,
},
["Forcecast - Back up velen - Forces spell 160856 on player"] = {
178790,
},
["Tracking Quest Cleared - See Greblin Fastfizzle (Broken Precipice)"] = {
178846,
},
["Tracking Quest Cleared - See Shelly Hamby (Gloomshade Grove)"] = {
178855,
},
["Tracking Quest Cleared - See Thrall"] = {
178859,
},
["Ride Vehicle [DNT]"] = {
334956,
1281986,
},
["Flammes spirituelles"] = {
251131,
},
["Colère de Porte-Cendres"] = {
184323,
},
["Recharge aveugle"] = {
179823,
},
["Vague de sang"] = {
438824,
462268,
},
["Invasion de la Légion"] = {
384666,
},
["Cosmetic - Bloody Ghost Aura"] = {
180576,
},
["Amélioration"] = {
385392,
385394,
385395,
385396,
},
["Tracking Quest Complete- Aggramar's Vault"] = {
180896,
},
["Tracking Quest Cleared- Aggramar's Vault"] = {
180900,
},
["Vol vers le rivage Brisé"] = {
233134,
233518,
233953,
},
["Invocation de Malfurion"] = {
181853,
},
["Invocation d’Elothir"] = {
181855,
},
["Invocation de Koda Griffe-d’Acier"] = {
181856,
},
["Summon Ysera Event Bunny"] = {
181857,
},
["Invocation de Nyandra"] = {
181879,
},
["Sort de test"] = {
182100,
242495,
},
["Détruire la lanterne de Helya"] = {
182107,
},
["Passer devant Guarm : retirer le déguisement de kvaldir"] = {
182109,
},
["Frénésie gangrenée"] = {
237307,
},
["Cosmetic - Drum Stick Hand Visual"] = {
182278,
},
["Soul Searching: Force Cast - Clone Target"] = {
182586,
},
["S’agenouiller devant Helya"] = {
182599,
},
["Manavore"] = {
182657,
},
["Lumière"] = {
426766,
},
["Charge sang-de-pierre"] = {
182871,
},
["Invocation de larves infectes"] = {
183087,
},
["Etat du monde : paramétrage du type d’invasion"] = {
183215,
},
["Invocation de portail de la Légion"] = {
183217,
183340,
},
["Rejeton de la Légion"] = {
183219,
},
["Placer le capteur"] = {
183320,
190825,
},
["Voir Hante-la-Nuit"] = {
183613,
},
["Flammes corruptrices"] = {
419903,
},
["Kill Credit - Quest:Knocking on Valhalla's Door"] = {
183687,
},
["Invocation d’un démon d’invasion aléatoire (petit)"] = {
183770,
},
["Mod Scale -17 to -23%"] = {
183953,
},
["Vol vers Dalaran"] = {
212077,
},
["Soul Orb - Despawn"] = {
184509,
},
["Danse de familier"] = {
184513,
},
["Pet Use"] = {
184514,
},
["Pet Special"] = {
184515,
},
["Placement"] = {
411849,
},
["Despawn Area Trigger"] = {
184666,
},
["Tonneau"] = {
271182,
},
["ForceCast - Clone Demon Creator"] = {
184772,
},
["Mod Damage % Done +100% (All Magic Schools)"] = {
184868,
},
["7.0 Artifact Treasure - Altar - Prayer Master"] = {
184961,
},
["Force Cast - Kneel Before Helira"] = {
185211,
},
["Fel Wall Prop Breaking - Earth"] = {
185273,
},
["Fel Wall Prop Breaking - Holy"] = {
185418,
190929,
},
["DEBUG - 25 Demon Points"] = {
186212,
},
["Mod Scale 50-150%"] = {
186243,
},
["Tracking Quest - Complete Quest \"God King Intro\""] = {
186498,
},
["Lighting Storm - Aggramar's Vault \"Quest Accepted\""] = {
186670,
},
["Forcecast - Summon Hawk (Holder of Giant Eyes)"] = {
186784,
},
["Conversation"] = {
278238,
281693,
281697,
1229004,
},
["Tyrolienne"] = {
363673,
363926,
},
["En communion"] = {
327943,
327944,
327945,
},
["Kill Credit - Cleansing the Fountain"] = {
187192,
},
["Fief : chantier naval, niveau 2"] = {
187787,
},
["Fief : chantier naval, niveau 3"] = {
187788,
},
["Xhul'horac Spawn Visual"] = {
187836,
},
["End Scene"] = {
239499,
},
["Éclats tranchants"] = {
209718,
},
["Mod Scale 125%"] = {
188236,
},
["Dynamisation de tempête"] = {
188372,
},
["Invocation d’hologramme de Corvaltus"] = {
188412,
},
["Dissipation de l’aura d’invocation de Jarod"] = {
188509,
},
["Afflux de feu de totem de Tempête"] = {
188653,
},
["Chasse au trésor"] = {
363925,
},
["Quête Retrouvailles des Chantelombre - Invocation de Maiev"] = {
188954,
},
["Quête Retrouvailles des Chantelombre - Invocation de Jarod"] = {
188955,
},
["Logistique améliorée"] = {
189189,
},
["Néantisation"] = {
189427,
},
["Ciblage impossible par Lance explosive"] = {
189496,
189765,
},
["Éruption terrestre"] = {
189797,
},
["Téléportation au chantier naval"] = {
189842,
189843,
},
["Amélioration de vignette (Le ralliement des étendues sauvages) reçue"] = {
189866,
},
["Standing Beside Train [INTERNAL ONLY]"] = {
189954,
},
["Devenir ami avec une tortue"] = {
190210,
},
["Gardien d’âme"] = {
310588,
},
["Portail de l’ombre"] = {
282718,
297663,
},
["Onde de choc psionique"] = {
190764,
},
["The Blades of the Fallen Prince Scene End"] = {
190794,
},
["Poing à poing drogbar"] = {
190980,
},
["Activation de la Sanssaint"] = {
191036,
},
["Activation du Voile d’hiver"] = {
191040,
},
["Désactiver les fêtes"] = {
191041,
},
["Mod Scale 95-120%"] = {
191450,
},
["Giant Growth - 200%"] = {
191749,
},
["Mod Scale 200%"] = {
191779,
},
["7.0 Dalaran - Angry Dog"] = {
191828,
},
["Apparition de Serres-Noires"] = {
192045,
},
["Dummy"] = {
279428,
279429,
279431,
279432,
289831,
289832,
289833,
289835,
289837,
289838,
289839,
289840,
289841,
},
["Mélanger le ragoût"] = {
192176,
},
["Domination de Helya"] = {
192395,
},
[""] = {
382653,
414785,
230508,
269039,
},
["Cancel Aura - Holding Charon's Key"] = {
192685,
},
["Torrent d’âmes"] = {
328323,
328377,
328378,
},
["Frappe de maître"] = {
192967,
},
["Renforcement de Thalyssra"] = {
193045,
},
["Nourrir Silgryn"] = {
193130,
},
["Renforcement de Silgryn"] = {
193133,
},
["What spell number are we on?"] = {
193181,
},
["Template - Cone AoE Weapon % Damage"] = {
193343,
},
["Nightmare Flight Test"] = {
193517,
},
["Mount Vehicle"] = {
193555,
},
["Mod Scale -80%"] = {
194145,
},
["Miroir interdimensionnel"] = {
194292,
},
["Chausse-trapes"] = {
1315057,
},
["Réactivation d’un assemblage arcanique"] = {
194290,
},
["Murky Slime Start"] = {
194394,
},
["Annulation d’Infusion de Saylanna"] = {
194422,
},
["Annulation d’Affinité tellurique"] = {
194542,
},
["Contrôleur de siphon de mana"] = {
194870,
},
["Lieur de lumière tellurique rouge"] = {
195384,
},
["Lieur de lumière tellurique orange"] = {
195385,
},
["Piège de coffre au trésor désarmé"] = {
195492,
},
["Coffre au trésor désarmé"] = {
195641,
},
["Coffre au trésor suivant"] = {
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
["Dernier coffre au trésor"] = {
195680,
},
["Double saut"] = {
205354,
},
["Explosion de portail"] = {
196084,
},
["Consomme Poches inviolables"] = {
196089,
},
["Prise de contrôle"] = {
203438,
},
["Effet post-invocation"] = {
199249,
},
["Mod Scale 85-100%"] = {
196285,
},
["Starlight Focus Visual"] = {
196527,
},
["Baguette de Khadgar"] = {
196952,
},
["CSA Test Spell"] = {
197320,
},
["Temps orageux"] = {
197420,
200699,
},
["Armée des âmes"] = {
333672,
},
["Eaux turbulentes"] = {
358298,
},
["Tentacule"] = {
269430,
285205,
},
["Contresort focalisé"] = {
197913,
},
["Conversation de l’intro"] = {
198227,
},
["Frappe-tonnerre"] = {
399605,
},
["Colère déchaînée"] = {
354049,
},
["Ping Vorgos For Liftoff"] = {
198746,
},
["Vol vers Tornheim"] = {
207807,
},
["Module de Reeves : mode Réparations"] = {
200158,
},
["Module de Reeves : mode Feux d’artifice"] = {
200160,
},
["Module de Reeves : mode Distribution d’en-cas"] = {
200157,
},
["Module de Reeves : mode Bling-bling"] = {
200155,
},
["Module de Reeves : mode Combat piloté"] = {
200162,
},
["Lancer de pierres"] = {
372908,
383057,
},
["Rune des Arcanes"] = {
254082,
},
["Larry - temporaire"] = {
199995,
},
["Module de Reeves : mode Générateur de tunnel spatiotemporel"] = {
200161,
},
["Mode Feux d’artifice"] = {
367411,
},
["Mode Distribution d’en-cas"] = {
367415,
},
["Mode Bling-bling"] = {
367412,
},
["Collect Credit: Animal Bits"] = {
200563,
},
["Weapon Trail Test"] = {
200577,
},
["Parler à Ardonu"] = {
200581,
},
["Spider Scene"] = {
200735,
},
["Dummy Interact Initiate- Nightfallen Valendrel"] = {
200890,
},
["Flag Tracking Quest: Dorion Fed"] = {
201068,
},
["Boost 2.0 [Mage] - Area Trigger - Short Cooldowns"] = {
230771,
},
["Boost 2.0 - SendEvent - Enable Area trigger"] = {
201083,
},
["Vision du Vide"] = {
299218,
299227,
299278,
},
["Renforcement d’Oculeth"] = {
201451,
},
["Vivats des pirates"] = {
201461,
},
["Lame de l’Empire noir"] = {
285297,
291288,
},
["Camera Shake - Large"] = {
209055,
},
["Cancel Aura - Headgun Goggles"] = {
201982,
},
["Kill Credit: Toryl Found"] = {
202186,
},
["Communion astrale"] = {
450599,
},
["Boost 2.0 - Teleport Into Dungeon"] = {
202392,
},
["Mod Scale 150%"] = {
202427,
},
["Toryl - évènement lignes aléatoires"] = {
202547,
},
["Invocation de démons"] = {
308310,
},
["Boost 2.0 - SendEvent - Spawn Wave 2"] = {
203010,
},
["Boost 2.0 - SendEvent - Spawn Wave 3"] = {
203012,
},
["Boost 2.0 - SendEvent - Spawn Wave 4"] = {
203013,
},
["Serres cruelles"] = {
203242,
},
["Interaction leurre manafiel"] = {
203347,
},
["Dissipation de marque"] = {
471499,
},
["Disparition du focalisateur de mana"] = {
203572,
},
["Pommes empoisonnées"] = {
203573,
},
["Transport"] = {
337456,
397463,
},
["Dissipation d’illusions"] = {
203887,
217756,
},
["Percer à jour"] = {
203759,
},
["Ejection du passager du canon de Jandvik"] = {
203781,
},
["Despawn Dummy"] = {
203841,
},
["Invocation d’un habitant de Jandvik - maître"] = {
203908,
},
["Téléportation dans l’arène"] = {
203911,
},
["Invocation du maître des guerriers de Jandvik"] = {
203934,
},
["Intro Conversation"] = {
216102,
},
["Outro Conversation"] = {
212419,
216104,
216742,
},
["_JKL - push action set to player"] = {
204038,
},
["Trigger Brandolf Comment"] = {
204055,
},
["Renforcement de Valtrois"] = {
204178,
},
["Démantèlement de baliste"] = {
204214,
},
["Event - Spawn Portals"] = {
204249,
},
["Affinité aquatique"] = {
204388,
},
["Confluence de la Nature"] = {
204542,
},
["Création d’une rune piège"] = {
204575,
},
["Dummy Ping"] = {
204721,
},
["Incantation IA"] = {
342225,
342567,
},
["_JKL - Multiple Resource Type"] = {
205019,
},
["Collerette de domination"] = {
205061,
},
["Forme d’ombre"] = {
284439,
},
["Envol vers le pavillon du Traqueur"] = {
205366,
},
["Pilote"] = {
385340,
},
["Annule les améliorations de l’aspirante"] = {
205586,
},
["Baliste réparée"] = {
205837,
},
["Ballista Spawn Effect"] = {
205845,
},
["TEST Missile IMPACT"] = {
205889,
},
["Auto-explosion de baril de poudre"] = {
206205,
},
["Remove Powder Keg Aura"] = {
206217,
},
["Désolation corruptrice"] = {
206362,
},
["Quest Credit: Derelict Powder Keg"] = {
206568,
},
["Clear Tracking Quest: Where's Our Wine?"] = {
206606,
},
["Flag Tracking Quest: Where's Our Wine?"] = {
206670,
},
["Brouillard givrant"] = {
374628,
},
["Canalisation de Colère divine"] = {
207099,
},
["Téléportation bas de la flèche de la citadelle Pourpre - Deuillevent"] = {
207371,
},
["Téléportation haut de la flèche de la citadelle Pourpre - Deuillevent"] = {
207374,
},
["Déflagration de harpon"] = {
207500,
},
["Malfurion Kill Credit"] = {
208446,
},
["Volonté de la nature"] = {
208707,
},
["Invocation de traqueurs gangrenés"] = {
208759,
},
["Frénésie du sang"] = {
209037,
},
["Toucher de corruption"] = {
1293510,
1293546,
},
["Periodic Skeleton Summon 2"] = {
209557,
},
["Téléportation vers Ulduar"] = {
292589,
},
["Pris au dépourvu"] = {
210421,
},
["Aile tranchante"] = {
210553,
},
["Vol vers le temple des Tempêtes"] = {
211653,
},
["Affaires de brasseur"] = {
211973,
},
["Déracinement"] = {
1244325,
},
["Invocation d’une sentinelle"] = {
213210,
},
["Couchage pour mascotte"] = {
299578,
},
["Suppression de Mascarade"] = {
213462,
226740,
},
["Trajet en bateau"] = {
229061,
},
["Invocation d’une abomination arcanique"] = {
213885,
},
["Chevaucher un élan"] = {
214322,
},
["Soulèvement"] = {
273615,
},
["Échelle : 90-110%"] = {
214567,
},
["Poigne gangrenée et téléportation"] = {
214719,
},
["Entrer dans Hurlevent"] = {
214723,
},
["Quête acceptée : le fardeau du marchevallon"] = {
215021,
},
["Lancer de javelot"] = {
351185,
},
["Boost 2.0 - Creatre - Pyroblast Caster - Spawn Actions"] = {
215305,
},
["Entrer dans le fort Pourpre"] = {
215687,
},
["Annuler aura"] = {
243156,
1231769,
},
["_JKL - Aciton Set Focus Bug"] = {
215998,
},
["Opiniâtreté flamboyante"] = {
216227,
},
["Jusqu’à la fin"] = {
216293,
},
["Violation infecte"] = {
216408,
},
["Thistleleaf Cluster Guard - Conversation"] = {
217293,
},
["Stomp Fruit Success Dialog Trigger"] = {
217506,
223158,
},
["Partir"] = {
460640,
472431,
1217012,
},
["Invocation d’escorte de caravane de vin"] = {
218159,
},
["Further Training: Kill Credit"] = {
218179,
218180,
218181,
},
["Destruction du grappin"] = {
219203,
},
["Cosmetic - Water Splash on Landing Interrupt 02 - Splash"] = {
220362,
},
["Tir de verrat des villes"] = {
221027,
},
["Verrat des villes ult"] = {
221032,
},
["Tir de Grimm"] = {
221076,
},
["AI Cast"] = {
277683,
281464,
298071,
310053,
311257,
311258,
311259,
317527,
319372,
329358,
343959,
344099,
},
["Quête acceptée : changement de saison"] = {
221339,
},
["Hache de tempête de lames de Hargal"] = {
222331,
},
["Sonner la corne de Gjallar"] = {
222701,
},
["Entrer dans le temple Halo-du-Néant"] = {
222727,
},
["Échelle : 175%"] = {
222912,
},
["Ramasser l’elekk"] = {
224398,
},
["Ramasser le raptor"] = {
224402,
},
["Bouclier du protecteur"] = {
225399,
},
["Vue de l’ombre"] = {
225649,
422392,
},
["Ramasser le Murloc"] = {
225687,
},
["Téléportation du transport de Joel"] = {
226065,
},
["Illustration d’Infusion tellurique"] = {
226147,
},
["Rayon de mana"] = {
226868,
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
["Effondrement d’étoile"] = {
1244886,
},
["Dummy Spell"] = {
1287396,
},
["IGC dissolve test"] = {
227352,
},
["Dissolution des arcanes"] = {
1278930,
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
["Mod Scale Increase"] = {
228831,
228832,
},
["_JKL - History Test"] = {
228901,
},
["Invocation de flétri en colère"] = {
229158,
229203,
},
["Teleport - Cloud Puzzle"] = {
229462,
},
["Camera Shake Test"] = {
229873,
},
["Test - Tremblement de la caméra"] = {
229874,
},
["Vol vers le bastion du Freux"] = {
229879,
},
["Check for Active Shield"] = {
230004,
230053,
},
["Engloutissement de la corruption"] = {
230008,
},
["Time Check"] = {
230010,
},
["Plaque de gangrène"] = {
230289,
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
["Déclencheur de zone de gangrefeu"] = {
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
["Invocation de flétri affamé"] = {
230840,
230841,
},
["Chute libre"] = {
231166,
},
["Area Trigger Visual - Twilight's Hammer Vertical Portal Persistent"] = {
231276,
},
["Téléportation d’Elisande"] = {
231470,
},
["Volée de neige"] = {
231487,
},
["Invocation de petits élémentaire du temps"] = {
232193,
232194,
},
["Dissipation de l'aura d'invocation de Jarod"] = {
232600,
},
["D'Bynn"] = {
233541,
236560,
},
["Choisir domaine de classe"] = {
234552,
},
["Piège à pic d’os"] = {
244908,
},
["Dôme des ombres"] = {
235294,
},
["Fuite aérienne"] = {
235540,
},
["Saut et charge vers destination"] = {
235741,
},
["Corrompu par l'énergie gangrenée"] = {
236137,
239088,
239444,
},
["Saccage-soleil"] = {
236182,
},
["Creep Camp - On All Killed"] = {
236267,
},
["Suintement"] = {
462327,
462332,
468485,
},
["Cosmetic - Army of the Dead - 2 - Periodic Effect"] = {
236570,
},
["Or"] = {
384520,
},
["Drake Barrier Visual"] = {
237248,
},
["Incontrôlable"] = {
237357,
},
["Déchirure planaire"] = {
237370,
},
["Cosmetic - Red Ghost Aura State"] = {
237904,
},
["7.2 Broken Shore: zto - Drogbar Fists (RKS)"] = {
238426,
},
["Horse Race Portal Visual"] = {
238525,
},
["Doug test - new spell for visuals"] = {
238632,
},
["Amélioration d'essence gangrenée"] = {
239139,
239140,
239141,
},
["Temps de recharge de campagne"] = {
239972,
},
["Broken Shore - Cosmetic - Army of the Dead - 2 - Periodic Effect"] = {
240011,
},
["Entrer dans le scénario du rivage Brisé"] = {
240156,
},
["Rage aveuglante - brouillard léger"] = {
240241,
},
["Rage aveuglante - brouillard moyen"] = {
240242,
},
["Rage aveuglante - brouillard épais"] = {
240243,
},
["Cosmetic - Vision Orb State"] = {
240392,
},
["AI Gulch"] = {
240424,
},
["Magni Cosmetic"] = {
240441,
240442,
},
["AI Gulch Start"] = {
240504,
},
["AI Gulch Stop"] = {
240505,
},
["Brume gangrenée"] = {
240907,
},
["Gros enchaînement"] = {
241179,
},
["Déploiement de la matrice de reconstitution"] = {
241512,
},
["Mod Scale -40% to -60%"] = {
241643,
},
["_JKL - Search Test word1word2"] = {
241707,
},
["Cosmetic - Nightmare State"] = {
241782,
245004,
},
["Mauvaise conscience"] = {
424856,
},
["Dissiper les ombres"] = {
242695,
},
["Choix de région - Kul Tiras"] = {
242771,
},
["Mod Scale 175%"] = {
242845,
},
["Get Wyrmtongue's Cache Key DNT"] = {
243198,
},
["Visuel rune mogu"] = {
243633,
250621,
},
["Spawn Bunny"] = {
243850,
},
["Pterreurdactyle"] = {
243919,
246244,
264306,
264307,
264731,
270258,
305241,
305242,
305243,
},
["Navrecorne"] = {
243944,
},
["Apprendre le sort"] = {
435312,
},
["_JKL - Copy in place example"] = {
244409,
},
["Invocation de tentacules surpuissants"] = {
245037,
},
["Sort de couverture"] = {
296427,
},
["Camera: Test - IGC"] = {
245732,
},
["Inkrot Transmog Test Spell"] = {
245755,
},
["Sombre transfert"] = {
245789,
},
["Obus à fragmentation"] = {
246158,
},
["Charger les munitions"] = {
246201,
246311,
},
["Terreur d’Urok"] = {
246275,
},
["Flame State"] = {
246496,
},
["Pas"] = {
398149,
},
["Send Event: Meet Velen Complete"] = {
247385,
},
["Bateau de Randall"] = {
247435,
},
["Placer l’encens"] = {
247502,
},
["Fer"] = {
261664,
},
["_JKL - AI Behavior Tree Test"] = {
248536,
},
["Boost 2.0 - Immune Damage - Cast Visual"] = {
248570,
},
["_JKL - Behavior Tree - Cancel Marker Aura - X"] = {
248726,
},
["Troll Forest Cafe: Area Trigger Rain F/X"] = {
249199,
},
["Shadow State"] = {
249500,
},
["Débarquer"] = {
249568,
},
["Fel State"] = {
249595,
},
["Visuel de courant du Vide"] = {
250522,
},
["Sphère animée"] = {
250716,
255731,
},
["Shadow Pounce Achievement Effect"] = {
250747,
},
["Visuel d’orbe du Vide"] = {
250809,
},
["Flamme purificatrice"] = {
286467,
},
["Flasque de Flynn"] = {
251027,
},
["Déclencheur de zone d’Urok"] = {
251629,
},
["Réinitialisation du sort"] = {
251720,
},
["Taupe mécanique"] = {
390156,
},
["Affaiblissement"] = {
376834,
},
["Infusion alchimique"] = {
252927,
},
["Bombardement de la Légion"] = {
255713,
257364,
},
["Bénédiction du vertueux"] = {
254210,
},
["Déclencheur de zone de Ju’ngo"] = {
254357,
},
["Déchaînement de ténèbres"] = {
474519,
},
["Libérer T’laartos"] = {
254817,
},
["Allumage"] = {
285455,
},
["En plein travail"] = {
255134,
},
["Larry VFX Test"] = {
255507,
},
["Torrent de foudre"] = {
444057,
},
["Explosion foudroyante"] = {
297457,
},
["Explosion de chargeur des sables"] = {
255698,
},
["7.3.5 Nightborne - Void Creep Trail (RKS)"] = {
255704,
},
["_JKL - Favorites Auto Add Test"] = {
256602,
},
["Move"] = {
256713,
},
["REUSE ME (DNT)"] = {
282541,
},
["Imprégnation d’azérite"] = {
275806,
275812,
275819,
},
["Téléportation vers Atal’Dazar"] = {
257700,
},
["Téléportation à Port-Liberté"] = {
257701,
},
["Téléportation vers le portail du Puits de soleil"] = {
257999,
},
["Fureur de Talanji"] = {
258066,
},
["Générique - créateur de démon (soin complet)"] = {
258193,
},
["Kill Credit (DNT)"] = {
289210,
289938,
320090,
361456,
386217,
399737,
406114,
},
["Port to End Scene Location"] = {
258348,
},
["Morceaux d’armures"] = {
261713,
},
["Piège des égouts"] = {
258639,
},
["REUSEME"] = {
372867,
372889,
},
["Jeremy's Test Spell"] = {
258688,
},
["_JKL - SQL - Chain Cast 03a"] = {
258704,
},
["_JKL - SQL - Chain Cast 03b"] = {
258705,
},
["_JKL - SQL - Chain Cast 02"] = {
258706,
},
["_JKL - SQL - Chain Cast 01"] = {
258707,
},
["Balle tueuse"] = {
259162,
},
["Client Scene Start (DNT)"] = {
259564,
},
["Pourriture infinie"] = {
273056,
},
["Start Personal Phase (DNT)"] = {
259685,
},
["Complètement rassasié"] = {
259953,
},
["Destruction de larve"] = {
260418,
},
["Échelle : 130%"] = {
260742,
},
["Brigade gob, à l’attaque !"] = {
261223,
},
["Grimper dans le chariot de mine"] = {
261487,
},
["Interact - Doodad & Creature Test - Quest Complete Spell"] = {
261501,
},
["Interact - Doodad & Creature Test - Quest Complete Display Spell 01"] = {
261502,
},
["Interact - Doodad & Creature Test - Quest Complete Display Spell 02"] = {
261504,
},
["Charge silithide"] = {
261959,
},
["Appât dans l’eau"] = {
262003,
},
["Canalisation de sorcière"] = {
266050,
},
["JKL - Overwrite test"] = {
262437,
},
["Son d’avion larguant des fournitures aériennes"] = {
262457,
},
["_JKL - Revert Test"] = {
262533,
},
["Boire la potion de soins"] = {
415444,
},
["Ramasser"] = {
383927,
386974,
},
["Parchemin flottant"] = {
263241,
},
["Impact du bâton de feu"] = {
263403,
},
["Avatar du désert"] = {
263633,
263851,
},
["Apparition de monstre"] = {
263753,
},
["Marmotte"] = {
263897,
},
["Invocation de bûcheron entoilé"] = {
263955,
},
["Renforcé par l’azérite"] = {
275765,
295050,
296706,
302866,
},
["Placer la diversion"] = {
264310,
},
["Wisp Credit"] = {
264366,
},
["Sort d’attaque"] = {
264429,
},
["Cleanup Enraging Vapors"] = {
264873,
},
["Préparation de potion"] = {
265060,
265064,
},
["Francesco Test - Aura"] = {
265156,
},
["Summon Shredder Reset Cooldown"] = {
265188,
},
["8.0 Drustvar - Corlain - Summon Winston (Vehicle) - Blow Whistle - Audio"] = {
265380,
},
["Mod Scale 115%"] = {
265731,
},
["Invocation de morceau de ferraille"] = {
266078,
},
["Briser les fers"] = {
266160,
266300,
272393,
272396,
272398,
272399,
},
["Absorption d’azérite"] = {
278126,
284976,
284978,
},
["Statue renversée"] = {
266987,
},
["Colère de Vorrik"] = {
267349,
},
["Disc Boss Phase One Token Dummy"] = {
267596,
},
["Disc Boss Default Token Dummy"] = {
267599,
},
["Disc Boss Phase Mythic  Token Dummy"] = {
267600,
},
["Mort du fongimancien"] = {
267654,
},
["Cleanup Water Bucket"] = {
268390,
},
["_JKL - Spawn Spell Test"] = {
268760,
},
["Torrent tourbillonnant"] = {
268768,
},
["_BUG - Revert Across Schemas With Clobber"] = {
268964,
},
["Vol vers l’Autel de putréfaction"] = {
269323,
},
["S’accrocher"] = {
357003,
371801,
400210,
406852,
},
["Pourcentage de points de vie de Dazar"] = {
269563,
},
["Déflagration d’azérite"] = {
283405,
},
["Tige de brin-de-mer"] = {
270011,
},
["Invocation d’abomination"] = {
344954,
344958,
344976,
344977,
344978,
344979,
344981,
344982,
344983,
344985,
344989,
346840,
347165,
347211,
347212,
},
["Conduire un chariot"] = {
270229,
},
["Projectile d’esprit"] = {
270476,
},
["Apparition d’un esprit troll amical"] = {
270691,
},
["Mâche d’Akunda chargée"] = {
270885,
},
["Invocation de renforts mythiques"] = {
271099,
},
["Briser les chaînes de la mine marine"] = {
271535,
},
["Action 4"] = {
271825,
},
["Action 5"] = {
271826,
},
["Mod Scale -23%"] = {
272359,
},
["Assaut d’en haut"] = {
403787,
},
["Assiette de Jacasse ramassée"] = {
272722,
},
["Nourriture de Jacasse ramassée"] = {
272725,
},
["Échec du défi de Jani"] = {
273156,
},
["Ping Nathanos"] = {
285245,
},
["_JKL - Stamp Test"] = {
273989,
},
["Bond miam miam"] = {
274078,
},
["Siege Trigger"] = {
274114,
279613,
},
["Sables changeants"] = {
274234,
},
["Frénésie sauvage"] = {
274240,
},
["Zul Phase Transition DJ Entry"] = {
274401,
},
["Tic"] = {
274430,
},
["Tac"] = {
274431,
},
["Protocole de désactivation à distance"] = {
274616,
},
["Récolte de foudrargent banal"] = {
274691,
},
["Récompense prestigieuse des Klaxxi"] = {
275036,
},
["P3 Transition Visual"] = {
275151,
275152,
275153,
},
["Offrande du Vide"] = {
275213,
},
["Créer un crâne"] = {
276065,
334787,
},
["Env"] = {
276245,
},
["Generic Ping to Self"] = {
276818,
336798,
},
["Stress"] = {
277034,
},
["Délivrance de la pression"] = {
277268,
},
["Afflux de vie"] = {
286276,
},
["Voile d’arcaniste"] = {
277748,
},
["[DNT] Jen's Flavor Spell"] = {
278686,
},
["Looted Treasure"] = {
278794,
},
["On the Eve - Kill Credit"] = {
278870,
281118,
},
["Premier fragment trouvé"] = {
279021,
},
["Deuxième fragment trouvé"] = {
279022,
},
["Troisième fragment trouvé"] = {
279023,
},
["Quatrième fragment trouvé"] = {
279024,
},
["Phasing"] = {
279125,
279126,
279127,
279128,
},
["Fléau de Zem’lan"] = {
279237,
},
["Champion des vulpérins"] = {
279238,
},
["Chevaucheur des dunes"] = {
279239,
279240,
279241,
279242,
},
["Nul n’est censé les ignorer"] = {
279257,
},
["Marathon de bibition"] = {
279258,
},
["[DNT] Kill Credit"] = {
324477,
324478,
324481,
328646,
328648,
328653,
328962,
359505,
444513,
447011,
1213844,
1217264,
1246101,
1247299,
1254087,
1258079,
1258897,
1286023,
1286647,
1291096,
1314386,
},
["[DNT] Cancel Aura"] = {
308093,
453891,
453907,
1290663,
1291829,
1325498,
1325752,
},
["[DNT] Flavor Spell"] = {
279295,
279296,
279297,
279298,
},
["Backup Spell [DNT]"] = {
396942,
397028,
397029,
},
["Souvenir"] = {
434318,
442980,
443034,
443060,
1304189,
},
["Entrer dans la taupe mécanique"] = {
398460,
},
["Renforcement du Cœur d’Azeroth"] = {
279991,
280026,
280029,
284183,
},
["Firelands Lava Visual DNT"] = {
280090,
},
["Augmentation du niveau d’objet du Cœur d’Azeroth"] = {
295717,
},
["Drapeau de suivi"] = {
1260255,
},
["Ping Summons - Abandon Bombing Run"] = {
280836,
},
["Lil' Siege Tower Attack (DNT)"] = {
281220,
},
["Lil' War Machine Attack (DNT)"] = {
281232,
},
["Doug Test - Rampage"] = {
281316,
},
["Portal Effect: Dazar'alor"] = {
283546,
},
["[DNT]"] = {
462788,
463520,
463522,
1227720,
1227722,
1271334,
},
["[DNT] Interact"] = {
283856,
283859,
285456,
285458,
},
["[DNT] Send Event"] = {
432360,
432456,
432553,
1242888,
},
["[DNT] Finale Summons"] = {
281673,
281677,
281680,
281683,
281687,
},
["Fail Quest \"Cities in Dust\" [DNT]"] = {
281701,
},
["Minnow Vac - Spawn Fish"] = {
281948,
},
["Appât des cent lieues"] = {
281953,
},
["Erics Test"] = {
282000,
},
["Trident des océans"] = {
283088,
},
["Nettoyage des bombes fumigènes"] = {
282335,
},
["Inventez !"] = {
282591,
},
["Trouver la relique de l’océan"] = {
282698,
282712,
282714,
},
["Débris animé"] = {
282767,
},
["Our War Continues Kill Credit"] = {
282948,
},
["Donner la lettre"] = {
282950,
},
["Portal Effect: Suramar Jeweled Estate"] = {
283001,
},
["Portal Effect: Northrend Bronze Dragonshrine"] = {
283081,
},
["Pointe de trident"] = {
284416,
},
["Manche de trident"] = {
284417,
},
["Déflagration d’azérite dirigée"] = {
283224,
},
["frost nova cosmetic"] = {
283589,
},
["Retrait de maintien d’invocations"] = {
283605,
},
["Pierre de Vide trouvée"] = {
283669,
},
["Paint Sprayers - Green"] = {
284248,
},
["Xal’atath, lame de l’Empire noir"] = {
284289,
},
["Paroles d’Akunda"] = {
289052,
289054,
289104,
289106,
289107,
289108,
289109,
289110,
289111,
289112,
289113,
289114,
289115,
289116,
289117,
289118,
289119,
289120,
289121,
289122,
289123,
289124,
289126,
},
["Étincelles"] = {
1237894,
},
["Crache-boulons"] = {
292692,
297952,
},
["Rempart solaire"] = {
284547,
},
["Arcane Teleport Beacon"] = {
284612,
284617,
284619,
},
["Flammes d’A’lar"] = {
284638,
284640,
},
["Invocation d’A’lar"] = {
284648,
},
["Ping Sira"] = {
284677,
},
["Cancel Auras (DNT)"] = {
285043,
},
["GreenReset"] = {
285138,
},
["AI Grant Healthstone Charges"] = {
285192,
},
["Jets d’écope"] = {
1216286,
1216397,
},
["Le couteau dans la plaie"] = {
285436,
},
["The Dead of Night Wrap Up"] = {
285463,
},
["Dead of Night Wrap Up"] = {
285464,
},
["Initial talk at Rastakhan's body (DNT)"] = {
285563,
291575,
},
["Placer Xal’atath"] = {
285862,
},
["Starboard Boarding Party Spawn"] = {
286470,
},
["Esprits harmonieux"] = {
286488,
},
["Tour en fusée"] = {
286860,
},
["Lancement de bombardier"] = {
286863,
},
["Tour en bombardier de Pozzik"] = {
286926,
},
["Téléportation vers le transporteur aérien"] = {
286952,
},
["En pilotage automatique"] = {
286964,
313079,
},
["Out of Bounds! (Teleport)"] = {
286966,
},
["Out of Bounds (Warning)"] = {
286968,
},
["Out of Bounds! (Periodic - Warning)"] = {
286969,
344602,
344631,
344649,
},
["Cancel: On Autopilot"] = {
286972,
},
["Pozzik's Bomber Visuals"] = {
287002,
},
["Cancel: Ready To Fight"] = {
287011,
},
["Gyrocopter Pilot - Male 01"] = {
287035,
305608,
},
["Chevaucher Grong"] = {
287061,
287393,
287394,
287395,
287396,
287397,
},
["Port Boarding Party Spawn"] = {
287189,
},
["Explosion de gaz chancreux"] = {
287236,
},
["Tiki Army - Ride Aura (Ritual)"] = {
287326,
},
["Animation"] = {
317355,
},
["Doomsoul - Ride Aura"] = {
288446,
},
["Doomsoul Visuals"] = {
288480,
},
["Doomsoul Visuals (Ritual)"] = {
288489,
},
["Protection de la nature"] = {
1247255,
},
["Rastakhan Teleport Cheat"] = {
288820,
},
["Prelate Teleport Cheat"] = {
288833,
},
["Headhunter Teleport Cheat"] = {
288834,
},
["Siegebreaker Teleport Cheat"] = {
288837,
},
["Bwonsamdi Teleport Cheat"] = {
288838,
},
["Xal’atath réveillée"] = {
289161,
},
["[DNT] - Flavor Spell 9"] = {
303150,
},
["Verrouillé par la lumière"] = {
289747,
},
["Zuldazar Reuse Spell 06"] = {
289795,
},
["Protocole protecteur"] = {
289817,
},
["Tir rapide !"] = {
289845,
},
["As des as de Gnomeregan"] = {
290039,
},
["Abandon Quest (No Teleport)"] = {
290153,
},
["Terminer"] = {
1285472,
},
["Brouilleur de robots de bataille"] = {
290465,
},
["Invocations de sanctuaire antique"] = {
290503,
},
["Particule de puissance ancienne"] = {
290518,
},
["Coup de foudre 5000"] = {
290592,
290628,
296296,
},
["Pétoire instable"] = {
290651,
293083,
},
["Arme 4"] = {
290612,
},
["Re-dynamiseur de robots"] = {
290600,
291809,
},
["Teleport [DNT]"] = {
332558,
389613,
397556,
397557,
397558,
397562,
397563,
397564,
439845,
440318,
440321,
451540,
1226778,
},
["Despawn Mechs"] = {
290706,
},
["Despawn Mechs 2"] = {
290767,
},
["Réinitialiser le combat contre l’Orc"] = {
290782,
},
["Tutorial - Camera (DNT)"] = {
290800,
},
["Tutorial - Turn In Quest  (DNT)"] = {
290804,
},
["Tutorial - Minimap (DNT)"] = {
290805,
},
["Tutorial - Select an Enemy (DNT)"] = {
290806,
},
["Tutorial - Attack an Enemy (DNT)"] = {
290807,
},
["Appliquer 1 pièce < 10"] = {
290877,
},
["Appliquer 10 pièces (apparition)"] = {
290893,
},
["Appliquer 10 pièces (ravitaillement)"] = {
290894,
},
["Réinitialiser le combat contre Jenkins"] = {
290914,
},
["[DNT] Cancel Vehicle"] = {
422607,
},
["Armée"] = {
291154,
441767,
453441,
},
["Créer 3 pièces détachées"] = {
291195,
},
["8.1.5 Magni - Open Sesame"] = {
291199,
},
["8.1.5 Magni - Activate Consoles"] = {
291206,
},
["Donner l’enclume"] = {
291312,
},
["Pile d’or"] = {
1227528,
},
["Class Bombastic Move (DNT)"] = {
292157,
292160,
292161,
292163,
292165,
292168,
},
["Réaction à l’activation de la console"] = {
292265,
},
["Brush With Death - Trial Canceled"] = {
292276,
},
["Supercollisionneur"] = {
292366,
297944,
},
["Start Conversation: Zandalari Start Accept"] = {
292535,
},
["Destroy Items (DNT)"] = {
292656,
},
["Livraison spéciale de Riquette"] = {
293066,
293069,
466453,
},
["Santé mentale perdue"] = {
292681,
},
["Nettoyage de migration"] = {
292812,
},
["Portal Effect: Fate's End"] = {
292834,
},
["Kill Credit - Drum of the Maelstrom"] = {
292959,
},
["[DNT] Flag Tracking Quest"] = {
367037,
406027,
},
["Donner les peaux au personnage-joueur"] = {
293049,
},
["Racetrack: Console 1 - Ride Aura"] = {
293122,
},
["Racetrack: Vehicle - Ride Aura"] = {
293163,
},
["Racetrack: Console 2 - Ride Aura"] = {
293337,
},
["Racetrack: Console 3 - Ride Aura"] = {
293338,
},
["Racetrack: Console 4 - Ride Aura"] = {
293340,
},
["Racetrack: Console 5 - Ride Aura"] = {
293341,
},
["Racetrack: Console 6 - Ride Aura"] = {
293342,
},
["Racetrack: Console 7 - Ride Aura"] = {
293343,
},
["Racetrack: Console 8 - Ride Aura"] = {
293344,
},
["Plaque funeste"] = {
293867,
},
["Glaivezooka"] = {
294108,
},
["Flaque de peinture"] = {
294205,
295370,
},
["Vérification du drain de la batterie"] = {
294233,
},
["Activation de la tour de sécurité"] = {
294235,
},
["\"The Stuff Dreams Are Made Of\" Clean Up"] = {
294586,
},
["Alliés appelés"] = {
294851,
},
["Bloqueur de fuite"] = {
294975,
},
["Le Creuset - Fin"] = {
294997,
},
["Relais de transport d’annulateur"] = {
295207,
},
["Lancer d’ordures"] = {
324150,
},
["Douleur fantôme"] = {
295527,
},
["Cancel Golem Ritual Aura (DNT)"] = {
295468,
},
["Échelle : -20%"] = {
295566,
},
["Coffres debug"] = {
295631,
},
["Summon Bag of Cloth (DNT)"] = {
295880,
},
["Impulsion noire"] = {
437476,
},
["Purifier le totem"] = {
296265,
},
["Invocation d’un crabe"] = {
361043,
373504,
},
["Véhicule zinc furtif des Mécanos"] = {
296463,
},
["Excroissance de corail"] = {
299689,
},
["Cancel Cleansing Shards Aura"] = {
296618,
},
["Système de défense de la bobine Tesla"] = {
296731,
},
["Amélioration d’objet"] = {
296758,
297032,
306008,
306011,
306012,
},
["Invocation de Niuzao"] = {
296818,
},
["Aller ailleurs"] = {
297011,
},
["Créer un schéma de noyau d’énergie"] = {
297068,
},
["Flammes intenses"] = {
297539,
},
["Cast Ice [DNT]"] = {
297583,
},
["Annulation du maintien d’invocations"] = {
298091,
},
["Raid sans talent"] = {
298243,
},
["Monture Symétrie"] = {
298248,
},
["Cancel Auras"] = {
298313,
298315,
330759,
},
["Choose to be Disloyal [DNT]"] = {
298408,
},
["Speak with Thrall Kill Credit [DNT]"] = {
298410,
},
["Bombe de peinture - orange"] = {
298469,
},
["Bombe de peinture - bleue"] = {
298471,
},
["Impact de lancer de déchets (MDE)"] = {
298483,
},
["Destruction de catapulte"] = {
298501,
},
["Save Baine Credit [DNT]"] = {
298638,
},
["Speak with Nathanos Kill Credit [DNT]"] = {
298977,
},
["Reset Choice Quest [DNT]"] = {
299040,
},
["Speak with Lor'themar Credit [DNT]"] = {
299122,
},
["Cogne-Chariottes"] = {
299209,
},
["Cosmetic - Void Conduit Influence"] = {
299244,
},
["Croco"] = {
299618,
},
["Nefarian"] = {
299660,
},
["Danse de l’onde"] = {
299826,
},
["Éclaboussure majeure"] = {
458166,
},
["[DNT] Credit - Objective Complete"] = {
315449,
},
["Oreilles indiscrètes"] = {
299908,
},
["Siège"] = {
302450,
},
["Poche remplie d’air"] = {
299997,
},
["Candélabre"] = {
300093,
},
["Courant d’anima"] = {
300112,
},
["Suivi de chemin du taxi"] = {
300246,
},
["[DNT] Remove Item"] = {
381600,
381895,
381941,
382462,
},
["Gelée dévorante"] = {
1225974,
1303526,
},
["Scott Test Interactible Conditions"] = {
301202,
},
["Follow Taxi Path"] = {
301203,
},
["Amélioration de cape"] = {
301500,
301579,
301589,
301600,
301601,
301602,
301603,
301604,
301605,
301606,
301608,
301609,
301610,
301613,
319707,
},
["Le portail des sosies"] = {
301595,
},
["Image d’Azshara"] = {
301597,
},
["Jake Test Interactible Conditions"] = {
301631,
},
["Échelle : 120%"] = {
301651,
},
["Seen Horde (DNT)"] = {
301707,
},
["Cosmetic Fire (Structure)"] = {
301908,
},
["Crachat de pièce"] = {
302038,
302039,
},
["[DNT] Teleport"] = {
311095,
433558,
1225740,
1225811,
1227094,
1227433,
1246474,
1247373,
1250422,
1258119,
1259271,
1260727,
1262039,
1265365,
1265368,
1270578,
1278024,
1278031,
1278032,
1294893,
1294907,
},
["Piloter le bombardier OOX/MG"] = {
302217,
},
["Solesa Naksu [DNT] Name"] = {
302257,
},
["Vue du Vide"] = {
302419,
},
["Anti-Gravity Backpack Ride [DNT]"] = {
302764,
},
["Placeholder [DNT]"] = {
303030,
},
["jkwon speel t1a"] = {
303099,
},
["jktes2a jkwon"] = {
303100,
},
["jkwon test3aa"] = {
303101,
},
["jkwontest4aa"] = {
303102,
},
["jkwon test 5a"] = {
303106,
},
["Suppression aérienne"] = {
303151,
},
["Pop !"] = {
303327,
},
["S’équiper d’armes azéritiques"] = {
303464,
},
["Rôtisseur de Cachal"] = {
303785,
},
["Larry Testing 11508"] = {
303512,
},
["Kate's Dummy Spell [DNT]"] = {
303514,
},
["[DNT] Stealth Gauntlet Clean Up"] = {
303528,
},
["Flag Tracking Quest [DNT]"] = {
396944,
397059,
},
["Lâcher d’œufs"] = {
303962,
},
["Zoatroïde en incubation"] = {
303965,
},
["Le cadeau de la méduse"] = {
303966,
},
["Scission d’Ombre"] = {
342134,
},
["Ping [DNT]"] = {
1238022,
},
["Échange de butin"] = {
304596,
304597,
304598,
},
["Soundtest Bag Open Sound Only"] = {
305279,
},
["Téléportation sécurisée de bateau"] = {
305310,
},
["Semonce de l’Accusatrice"] = {
305987,
},
["Retour à la porte"] = {
306170,
306182,
},
["[DNT] Start Conversation"] = {
422647,
},
["Doug Test - Enter Jailers Tower At Level X"] = {
306543,
},
["Création du maillet"] = {
306762,
},
["Collecteur d’anima"] = {
306882,
},
["Tour du Geôlier : téléportation vers le niveau 5"] = {
307184,
},
["Tour du Geôlier : téléportation vers le niveau 10"] = {
307188,
},
["Tour du Geôlier : téléportation vers le niveau 15"] = {
307190,
},
["Tour du Geôlier : téléportation vers le niveau 20"] = {
307191,
},
["Stonehead Pickup + Throw Outside"] = {
307296,
},
["Stonehead Pickup + Throw Inside"] = {
307323,
307346,
},
["Stonehead Pickup + Hold"] = {
307325,
},
["Projection illusoire"] = {
307725,
},
["Invocation de purotin"] = {
324216,
},
["Cor d’alerte"] = {
307912,
},
["Fragment d’Archonte - apparition d’ennemis"] = {
307929,
},
["Kill Credit: Fronds"] = {
307935,
},
["Kill Credit: Gravel"] = {
307938,
},
["Kill Credit: Shroom"] = {
307939,
},
["Kill Credit: Root"] = {
307940,
},
["Kill Credit: Thorn"] = {
307941,
},
["Reformer des os"] = {
308057,
},
["Porter une théière"] = {
308049,
},
["Destruction de champignons"] = {
308126,
},
["Téléportation vers la nécropole"] = {
315789,
},
["Lambeau d’insanité"] = {
308675,
},
["Activer l’ancre d’âme"] = {
308714,
308740,
},
["Effort monstrueux"] = {
327000,
},
["Frappes machinales"] = {
326999,
},
["Annuler le mode camouflé"] = {
309972,
},
["Traque de l’inquisiteur Sorin"] = {
310240,
},
["Maintain Summon Temel: Inquisitor 1 [DNT]"] = {
310244,
},
["Traque de l’inquisiteur Petre"] = {
310256,
},
["Maintain Summon Temel: Inquisitor 2 [DNT]"] = {
310257,
},
["Traque de l’inquisitrice Otilia"] = {
310261,
},
["Maintain Summon Temel: Inquisitor 3 [DNT]"] = {
310262,
},
["Traque de l’inquisiteur Traian"] = {
310266,
},
["Maintain Summon Temel: Inquisitor 4 [DNT]"] = {
310267,
},
["Traque de la grande inquisitrice Gabi"] = {
310272,
},
["Maintain Summon Temel: Inquisitor 5 [DNT]"] = {
310273,
},
["Traque de la grande inquisitrice Radu"] = {
310278,
},
["Maintain Summon Temel: Inquisitor 6 [DNT]"] = {
310279,
},
["Traque de la grande inquisitrice Magda"] = {
310283,
},
["Maintain Summon Temel: Inquisitor 7 [DNT]"] = {
310284,
},
["Traque du grand inquisiteur Dacian"] = {
310290,
},
["Maintain Summon Temel: Inquisitor 8 [DNT]"] = {
310291,
},
["Traque de l’inquisiteur suprême Nicu"] = {
310295,
},
["Maintain Summon Temel: Inquisitor 9 [DNT]"] = {
310297,
},
["Traque de l’inquisitrice suprême Aurica"] = {
310303,
},
["Maintain Summon Temel: Inquisitor 10 [DNT]"] = {
310304,
},
["Abomination - sélectionner"] = {
310429,
},
["PI3G3-4M3"] = {
343987,
},
["Cosmetic - Ardenweald Druid State [DNT]"] = {
310590,
},
["Sol toxique"] = {
310619,
},
["Cancel: Soul Ward [DNT]"] = {
310625,
},
["Summon Abomination - Visual"] = {
310707,
},
["Carry Me Away [DNT]"] = {
310716,
},
["Consultation du souvenir"] = {
315330,
},
["Vomitus"] = {
310979,
},
["[DNT] Unused"] = {
321983,
375702,
},
["Saupoudrage d’anima"] = {
313090,
},
["Invocation de fantômes"] = {
311515,
},
["Twigin's Ride Aura"] = {
311795,
},
["Cancel Take City"] = {
312115,
},
["Cosmetic - Possessed Fae State"] = {
312156,
320814,
},
["Cancel Aura [DNT]"] = {
454858,
467126,
467871,
468404,
1228191,
1240307,
},
["Peur aléatoire"] = {
312207,
},
["Control Location - Reset 1"] = {
312314,
},
["Cosmetic - Wear Blindfold"] = {
312719,
},
["[DNT] Eject"] = {
312823,
},
["Transporter les tomes interdits"] = {
312993,
},
["Poser les tomes interdits"] = {
312997,
},
["Ping Self - At Library [DNT]"] = {
313005,
},
["Chrysalide ouverte placée"] = {
313013,
},
["Observation faite"] = {
313043,
},
["Flammes de l’Antre"] = {
313296,
},
["Drone à mines gobelin"] = {
313467,
},
["Transformation en Ogre"] = {
313583,
},
["Ogre Transformation (DNT)"] = {
313598,
},
["Abomination - Visual"] = {
313735,
},
["[DNT] Dummy"] = {
398407,
464205,
464522,
464574,
464576,
464577,
464910,
},
["[DNT] Credit - Rare Kill"] = {
313776,
313785,
},
["[DNT] Credit - Elite Kill"] = {
313777,
},
["Positionnement de la pierre de l’Antre"] = {
314004,
},
["Masqué"] = {
314025,
},
["Transfert d’anima"] = {
324418,
},
["Rituel nécrotique"] = {
314144,
316979,
325406,
325408,
326249,
},
["Utilité de la pierre de l’Antre découverte"] = {
314146,
314362,
321824,
},
["\"Try Not to Explode\" Abandoned"] = {
314178,
},
["[DNT] Hold Mawstone"] = {
314210,
},
["Annuler tous les mécanismes « Essayez de ne pas exploser »"] = {
314354,
},
["Soutien de Draka"] = {
314465,
314641,
},
["Enter Dungeon (DNT)"] = {
314521,
},
["Conviction de Kael’thas"] = {
314613,
314637,
},
["[DNT] Credit - 10% Defended"] = {
314674,
},
["Cosmetic - Drust Spectral Form"] = {
314761,
},
["Chrysalide de la Rêveuse liée"] = {
315016,
},
["Forme de vision"] = {
315052,
315053,
315110,
456478,
},
["Entrer dans La fin du Rêve"] = {
315155,
},
["Défenses de la bibliothèque"] = {
315166,
},
["Quitter La fin du Rêve"] = {
315160,
},
["Excroissance osseuse"] = {
323055,
},
["Attaquer le temple"] = {
315345,
},
["Ping Ysera"] = {
315348,
},
["Terminer La fin du Rêve"] = {
315422,
},
["Sort de transport"] = {
320466,
},
["Ride Gargoyle [DNT]"] = {
315771,
315798,
315799,
315800,
315812,
315813,
362602,
366774,
},
["Cancel Shift Phase and Despawn [DNT]"] = {
315856,
343914,
},
["Cancel Shift Phase [DNT]"] = {
315896,
331352,
},
["Déplacement d’Éméni"] = {
316033,
},
["Annuler Sinistrombre"] = {
316251,
},
["Test [DNT]"] = {
332441,
341806,
},
["ReviveCredit [DNT]"] = {
316673,
},
["Cosmetic - Ritual Component"] = {
316912,
},
["Absorption nécrotique"] = {
317017,
},
["Participer à la bataille de Tirna Glayn"] = {
317071,
},
["[DNT] Corruiption Effect Debug"] = {
317267,
317441,
317446,
317447,
317448,
317449,
317451,
317452,
317454,
317455,
317456,
317457,
317461,
317462,
317463,
317469,
317471,
317472,
317476,
317477,
317479,
317482,
},
["Traîne Méphilès"] = {
320178,
},
["Doug Test - Cackle"] = {
317438,
},
["Cosmetic - Slime Lab"] = {
317574,
},
["Cosmetic - Ardenweald Kate tests Stuff Spell [DNT]"] = {
317632,
},
["Cosmetic - Bastion Hostile Memory State"] = {
317804,
},
["[DNT] Credit - Elite Objective Complete"] = {
317832,
},
["Cosmetic - Bastion Friendly Memory State"] = {
317987,
},
["Entrer dans La voie de la totalité"] = {
318008,
},
["Porter le cœur"] = {
318066,
},
["Lancer le cœur"] = {
318084,
},
["Maintain Summon Temel [DNT]"] = {
318089,
},
["[DNT] Summon Parts"] = {
318106,
},
["Cosmetic - Moonbeam State"] = {
318144,
},
["Cosmetic - Frozen Memory State"] = {
318150,
},
["Cosmetic - Night Warrior State"] = {
318183,
},
["Invocation d’un élémentaire des cendres"] = {
319419,
},
["Puissance purifiante"] = {
318465,
},
["[DNT] Corruption Effect Debug"] = {
318500,
318501,
318502,
318503,
318504,
318505,
318506,
318507,
318508,
318509,
318510,
318511,
318512,
318513,
318514,
318515,
318516,
318517,
318518,
318519,
318520,
318521,
318522,
318523,
318524,
318526,
318527,
318528,
318529,
318530,
318531,
},
["Catch Renny: Ardenweald Credit"] = {
318805,
},
["Catch Renny: Bastion Credit"] = {
318806,
},
["Catch Renny: Maldraxxus Credit"] = {
318874,
},
["Poing de Krengaath - effet d’apparition"] = {
319148,
},
["Summon Ash Elemental Add Unlurk FX"] = {
319272,
},
["Invocation d’un élémentaire des cendres - diffusion locale de données"] = {
319307,
},
["Pollinisation luisante"] = {
319308,
},
["Kill Credit: End of the Road"] = {
319312,
},
["Cosmetic - Slime Cauldron"] = {
319502,
},
["Dépeçage minutieux"] = {
322727,
},
["[DNT] Reuse Me [MTMM]"] = {
319515,
},
["Teleport to Ledge [DNT]"] = {
356135,
},
["[DNT] Cancel Conversation"] = {
319759,
319768,
426100,
435099,
435346,
435530,
435562,
436301,
1308969,
},
["Grashaal Ride [DNT]"] = {
319948,
},
["Teleport to Balcony [DNT]"] = {
319950,
},
["Attribution de butin"] = {
456076,
},
["Ramasser la clé"] = {
355288,
355290,
355293,
},
["Déblaiement des débris"] = {
320426,
},
["Traînée lumineuse"] = {
320427,
},
["Slime Siphon - Spawn Nodules"] = {
320633,
},
["Portal Down Visual"] = {
320684,
},
["Xav"] = {
320695,
},
["Tas de cadavres"] = {
334182,
},
["[DNT] Relocation"] = {
320977,
},
["Ingestion"] = {
354890,
},
["Congestion"] = {
321402,
},
["Apprendre à voler"] = {
321839,
},
["Fumée aveuglante"] = {
321986,
},
["Théière de Tubbins"] = {
322057,
},
["Justice de Mograine"] = {
322704,
322705,
},
["Portail de Zolramus"] = {
334907,
},
["En quête de sérénité"] = {
322989,
},
["Profondes réflexions"] = {
323004,
},
["Discuter des saveurs du thé"] = {
323005,
},
["Savourer l’arôme"] = {
323007,
},
["Lumière de bénédiction"] = {
323070,
},
["Jugement : orgueil"] = {
323170,
},
["Right Answer [DNT]"] = {
323172,
},
["Jugement : colère"] = {
323179,
},
["Jugement : lâcheté"] = {
323181,
},
["Jugement : cupidité"] = {
323183,
},
["Jugement : hypocrisie"] = {
323185,
},
["Cancel: Accused Aura [DNT]"] = {
323196,
},
["Jake Test Spell [DNT]"] = {
323460,
},
["Bataille de nourriture !"] = {
323562,
323574,
},
["Player Choice 1"] = {
323754,
},
["Recherche d’une arme"] = {
323956,
},
["Cosmetic - Cursed Ardenweald Druid State"] = {
324042,
},
["Teinte"] = {
324084,
353614,
},
["À la bonne vôtre !"] = {
324126,
},
["Kill Credit [DNT]"] = {
324320,
372928,
372984,
373066,
378265,
382202,
382208,
382209,
382655,
383053,
383054,
383056,
386261,
399068,
399083,
},
["Histoire de Sybille l’égarée"] = {
324554,
},
["Teleport to Mad Duke's Parlor [DNT]"] = {
324558,
},
["Histoire de Théotar"] = {
324573,
},
["Histoire de Vulca"] = {
324576,
},
["Histoire de Gubbins et Tubbins"] = {
324582,
347809,
},
["Charge galopante"] = {
324913,
},
["Creuset des âmes"] = {
325487,
},
["Lancer l’évènement de commérage"] = {
325864,
336505,
},
["Lancer de gelée"] = {
325946,
},
["Venimillons"] = {
325977,
},
["[DNT] Create Conversation"] = {
1296482,
},
["Cancel Curse [DNT]"] = {
326116,
},
["Lancer la quête 4"] = {
326250,
},
["Send Gossip Event"] = {
326300,
},
["[DNT] Quest Complete"] = {
1239296,
1239298,
1239299,
1239301,
1248018,
},
["[DNT] Credit: Mawforged Lock Opened"] = {
326604,
},
["Runecarver Backstory Converstation (DNT)"] = {
327074,
},
["Coup de froid"] = {
413292,
1316445,
1316446,
1316447,
},
["[DNT] Cauldron Escort"] = {
328597,
},
["Baie-de-Lune suivie"] = {
327560,
},
["[DNT] Conversation"] = {
472942,
473835,
473879,
473888,
473894,
473905,
1239381,
1240096,
1241605,
1286152,
1287007,
},
["[DNT] Teleport to Safe Loc"] = {
328052,
337273,
337279,
465544,
465691,
465797,
},
["Lame runique terminée"] = {
328115,
},
["Trigger Portal Cosmetics A"] = {
328237,
},
["Forge une lame runique"] = {
328427,
},
["Discussion illuminée"] = {
328522,
},
["[DNT] Kill Credit: Teleport to Second Floor"] = {
328638,
},
["AI Cast: Drink Tea [JDA]"] = {
328746,
},
["[DNT] Nightmare Mist"] = {
328855,
},
["Trigger Portal Cosmetics B"] = {
328989,
},
["Annuler Enveloppement d’ombres"] = {
328999,
},
["Cancel Distance Check Aura"] = {
329070,
},
["[DNT] Play Conversation"] = {
429209,
429210,
429212,
429213,
429218,
1239341,
1247300,
1247369,
1262046,
},
["Service à thé de Théotar"] = {
329473,
},
["Tenir le plateau de service de Théotar"] = {
329474,
},
["Tasse de célébration de Théotar"] = {
329568,
},
["Trigger Portal Cosmetics C"] = {
329828,
},
["[DNT] Test"] = {
449362,
},
["Téléportation vers Sylvarden"] = {
370341,
},
["Drain Nightseed (DNT)"] = {
330450,
},
["Drust Magic Leak (DNT)"] = {
330460,
},
["Holding Animacone, 1 (DNT)"] = {
330583,
},
["Holding Animacone, 2 (DNT)"] = {
330594,
},
["Holding Animacone, 3 (DNT)"] = {
330617,
},
["Regal Mistdancer Cosmetic Hands + Growth"] = {
330754,
},
["Porteur de graine sauvage"] = {
330984,
},
["Visual"] = {
371101,
371291,
436657,
},
["P’tit Eddie"] = {
331438,
},
["Supprimer le berceau à esprit"] = {
331509,
},
["Blocker Aura: Spell 1 [DNT]"] = {
331693,
},
["Blocker Aura: Spell 2 [DNT]"] = {
331694,
},
["Blocker Aura: Spell 3 [DNT]"] = {
331696,
},
["Premier jouet trouvé"] = {
331857,
},
["Deuxième jouet trouvé"] = {
331858,
},
["Troisième jouet trouvé"] = {
331859,
},
["Quatrième jouet trouvé"] = {
331860,
},
["Cinquième jouet trouvé"] = {
331861,
},
["Sixième jouet trouvé"] = {
331862,
},
["Lunarlight Bud - Flag Quest"] = {
331875,
331876,
331877,
331878,
331879,
331880,
331881,
331882,
331883,
331884,
331885,
331886,
331887,
331888,
331889,
331890,
331891,
331892,
331893,
331894,
331896,
331897,
331898,
331899,
331900,
338283,
338284,
338285,
338286,
338287,
},
["DNT WIP"] = {
331973,
},
["Annuler tout"] = {
332221,
},
["Possession (DNT)"] = {
332285,
},
["[DNT] Speed Boost"] = {
421752,
425145,
},
["[DNT] Teleport Maw"] = {
332405,
},
["Ailes de Baie-de-Lune"] = {
332434,
},
["Patrol: Proc [DNT]"] = {
332565,
},
["Fureur du moissonneur"] = {
332891,
},
["Cosmetic - Slime Party Hat and Cake"] = {
333140,
},
["Cosmetic - Necromancer Party Hat"] = {
333151,
},
["Ride Random Dancer Vehicle [DNT]"] = {
333245,
},
["Activate Stage Element [DNT]"] = {
333310,
},
["Teleport: Iven Vehicle [DNT]"] = {
333409,
},
["Cours de danse"] = {
333410,
},
["Bump Random Dancer [DNT]"] = {
333539,
},
["Vrilles cauchemardesques"] = {
333608,
},
["Water Sphere (Large) [DNT]"] = {
333655,
},
["TEST - Optional Reagent Messaging (DNT)"] = {
333656,
},
["Teleport: Gorm Vehicle [DNT]"] = {
333705,
},
["Burrowing [DNT]"] = {
333752,
},
["Transport de mérou"] = {
333952,
},
["Ping Self - In Water [DNT]"] = {
333954,
},
["Teleport: Cleaner Vehicle [DNT]"] = {
333971,
},
["Transport de gormelin"] = {
333992,
},
["Ping Self - In Crate [DNT]"] = {
333995,
},
["Conversation [DNT]"] = {
470150,
470151,
470180,
470191,
1266186,
},
["_JKL - Favorite Auto Test"] = {
334543,
},
["Broyage terrestre"] = {
407590,
},
["Piège de Ta’saran"] = {
334588,
},
["Cache féerique insaisissable"] = {
334627,
},
["Cosmetic - Drust Soul Shade"] = {
334958,
},
["Début de la conversation de choix de congrégation"] = {
335029,
},
["Création de sac à dos"] = {
335131,
},
["L’argent d’abord"] = {
336113,
},
["Théière porte-bonheur de Tubbins"] = {
336325,
},
["[DNT] Dummy Ping"] = {
450814,
},
["Théière de cérémonie"] = {
336676,
336689,
},
["Choose Teapot [DNT]"] = {
336686,
},
["Copiez-moi"] = {
337615,
},
["Exposition au danger"] = {
344742,
},
["On Spawn, Ardenweald Soul Shader [DNT]"] = {
338310,
},
["Matériaux d’artisanat récupérés"] = {
338675,
},
["Tourbière"] = {
338870,
},
["Réciter"] = {
338915,
},
["Test - Définir comme Kyrian"] = {
339431,
},
["Test - Définir aucun"] = {
339432,
},
["Test - Définir comme Nécro-seigneur"] = {
339433,
},
["Test - Définir comme Faë nocturne"] = {
339434,
},
["On Spawn, Revendreth Soul Shader [DNT]"] = {
339915,
},
["Flottaison fongique"] = {
340178,
},
["Cancel anchoring rune barrier [dnt]"] = {
340298,
},
["Phase transitoire de Xy’mox"] = {
340558,
},
["Transport de cuve d’anima"] = {
340656,
},
["Kael'thas Dummy Data"] = {
341241,
},
["[DNT] Otherside Broker Boss Achievement Visuals"] = {
341281,
},
["Décollage imminent"] = {
341464,
},
["Valdingo bien haut !"] = {
341465,
},
["Valdingo bien bas !"] = {
341466,
},
["Valdingo à gauche !"] = {
341467,
},
["Valdingo à droite !"] = {
341468,
},
["Parasol enchanté"] = {
341469,
},
["Valse dans les airs"] = {
341470,
},
["Gratitude des libérés"] = {
342276,
},
["Conduire le véhicule"] = {
365029,
374909,
432281,
443717,
452803,
464176,
1215210,
1223660,
},
["Random Thing Happens (DNT)"] = {
342548,
},
["Cancel Shift Phase only [DNT]"] = {
342551,
},
["Repousser Kaal au loin - partie 0 v2"] = {
342627,
},
["[DNT] Maw Gauntlet Clean Up"] = {
342692,
},
["[DNT] Drop Shard"] = {
342696,
},
["Maldraxxus"] = {
343261,
343262,
343263,
343264,
343265,
343266,
343267,
343268,
343269,
},
["[DNT] - Flavor 10"] = {
343337,
},
["[DNT] Pelagos Ascendant Spell VFX"] = {
343699,
},
["Hors limites (avertissement)"] = {
344601,
344652,
428935,
449230,
},
["Transport vers le Bastion"] = {
344960,
},
["Transport vers Maldraxxus"] = {
344961,
},
["Transport vers Sylvarden"] = {
344962,
},
["Transport vers Revendreth"] = {
344963,
},
["Noblesse oblige"] = {
345199,
},
["Visual Effect [DNT]"] = {
345731,
},
["Effet spécial de mascotte de monte"] = {
346408,
},
["Réparation de cloche"] = {
346730,
346872,
346893,
346895,
346897,
346899,
346901,
346903,
346905,
346907,
},
["Debug (DNT)"] = {
397078,
},
["Repaired: Bell 01 [DNT]"] = {
346749,
},
["Sonner la cloche"] = {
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
["Réactivation de Chair recomposée"] = {
346989,
},
["Repaired: Bell 02 [DNT]"] = {
347032,
},
["Repaired: Bell 03 [DNT]"] = {
347033,
},
["Repaired: Bell 04 [DNT]"] = {
347034,
},
["Repaired: Bell 05 [DNT]"] = {
347035,
},
["Visuals [DNT]"] = {
347194,
353850,
353893,
353913,
354418,
},
["Invocation de Stanikos"] = {
347196,
},
["Poing recousu"] = {
347209,
},
["Sylvanas"] = {
353660,
355148,
},
["Libération des animaux"] = {
347739,
},
["Ping Random Unique Customer"] = {
348001,
},
["[DNT] Send Wave 01"] = {
348297,
},
["[DNT] Send Wave 02"] = {
348298,
},
["[DNT] Note Stacks"] = {
348563,
},
["Construction Finished [DNT]"] = {
348906,
},
["Cancel Entourage [ DNT]"] = {
349253,
},
["Crochet sifflevent"] = {
349300,
},
["Construction Started [DNT]"] = {
349743,
},
["Foundation Spawned  [DNT]"] = {
349745,
},
["_JKL - test"] = {
349810,
},
["Test Sound - Broker Music Short Activate [DNT]"] = {
349915,
},
["Finir la bataille de Sylvarden"] = {
349960,
359263,
},
["Quitter la bataille de Sylvarden"] = {
349961,
},
["Rejoindre la bataille de Sylvarden"] = {
349973,
351736,
},
["Cosmetic - Slime Helmet"] = {
350125,
},
["Loyauté de Skyja"] = {
350472,
356066,
356067,
356068,
},
["[DNT] Ceremony Trigger"] = {
350619,
},
["Vol vers le Séjour céleste"] = {
350751,
},
["Téléportation vers Exoramas"] = {
350874,
},
["Téléportation vers la surface"] = {
350876,
},
["[DNT] Kill Credit: Incense"] = {
351048,
351784,
},
["[DNT] Kill Credit: Anima"] = {
351049,
},
["[DNT] Kah-Than Delay"] = {
351259,
},
["[DNT] Kill Credit: Offering"] = {
351312,
},
["[DNT] Kill Credit: Journal"] = {
351783,
},
["[DNT] Kill Credit: Search Complete"] = {
351785,
},
["Teleport to Tremaculum Wall [DNT]"] = {
351934,
352298,
352544,
},
["Tubbins à la rescousse !"] = {
351935,
},
["Rouet des destins"] = {
352991,
},
["Brouette à thé"] = {
352228,
},
["Soulbind Trait [DNT]"] = {
352247,
},
["Annulation des invocations"] = {
365589,
},
["Mission de Témel"] = {
352299,
},
["Charge bondissante d’Al’dalil"] = {
352416,
},
["Déjà grand"] = {
352543,
352712,
352713,
352714,
352715,
352716,
352717,
},
["Tenue de suinteux"] = {
352870,
},
["[DNT] Kill Credit: Infected"] = {
353222,
},
["Encadré d’aide"] = {
353335,
353337,
353338,
353339,
353341,
353344,
353345,
353346,
353347,
353356,
353357,
353358,
362231,
362233,
362234,
362235,
440513,
},
["Accablé"] = {
353464,
},
["La balade de Choufa"] = {
353796,
},
["Teleport to Crucible of the Damned [DNT]"] = {
353801,
},
["[DNT] Cancel Everything"] = {
354078,
354079,
354089,
375101,
417266,
417283,
419424,
419425,
432312,
434235,
434751,
435543,
437210,
444238,
456920,
1231796,
1248477,
1249267,
1250234,
1250243,
1282854,
},
["AI Cast Horn (DNT)"] = {
354134,
},
["Sort de couverture - portail"] = {
354220,
},
["[DNT] Spawn"] = {
468477,
},
["Prison d’âme larguée"] = {
354601,
354651,
354652,
354814,
354817,
354819,
},
["[DNT] Uther Death"] = {
354605,
354609,
358886,
},
["Explosion de la porte du bureau de tri"] = {
354939,
},
["Frappe ruée"] = {
355186,
},
["Force surpuissante"] = {
355364,
},
["Menottes antreliges"] = {
357843,
},
["Tampon de réorientation"] = {
355607,
},
["Cancel Everything [DNT]"] = {
368807,
368808,
},
["Dressage de lycodrac"] = {
356137,
},
["Entraves de malédiction"] = {
356568,
},
["Escorte des fournitures d’attaque"] = {
356670,
},
["[DNT] Area Trigger Visual"] = {
409390,
410347,
},
["[DNT] Automa Sound Test - Talk Emote"] = {
357111,
},
["[DNT] Automa Sound Test - Talk Question Emote"] = {
357117,
},
["[DNT] Automa Sound Test - Talk Exclaim Emote"] = {
357118,
},
["[DNT] Test Spell"] = {
400151,
},
["Renfort de l’assaut"] = {
357487,
357488,
357490,
},
["So'leah Health Threshold [DNT]"] = {
357693,
},
["Gronil truffe-à-or"] = {
357939,
359012,
},
["Surf"] = {
358147,
},
["[DNT] Flame Vent Trigger Visuals"] = {
358202,
},
["Surfer"] = {
358246,
},
["Chasse-vague de l’Arvillo"] = {
358251,
},
["Mi Obet"] = {
364813,
},
["Jetons du codex des donjons"] = {
358629,
},
["[DNT] Placeholder"] = {
358660,
358661,
358662,
},
["[DNT] Necklace Swap"] = {
358680,
},
["Croc aveuglant"] = {
358726,
},
["[DNT] Hexagon Movement 10 - Summon"] = {
359017,
},
["Étape du scénario des terres survoltées"] = {
359163,
},
["Nuage de progénium"] = {
359212,
},
["[DND] Ride Vehicle"] = {
359810,
363302,
},
["Contrôler le robot des Progéniteurs"] = {
359826,
},
["Apparition de main"] = {
361239,
},
["Portail de Firim"] = {
362367,
362368,
362370,
362371,
362372,
362373,
362374,
362375,
362376,
362377,
362378,
362379,
362380,
},
["Exploration de la zone"] = {
360962,
366319,
366320,
366321,
366322,
},
["Partie terminée !"] = {
383662,
},
["Invocation d’une salamandre"] = {
361068,
389552,
},
["Invocation d’un potamodonte"] = {
361075,
},
["Invocation d’une hydre"] = {
361076,
},
["Invocation d’une limace"] = {
361077,
},
["Invocation d’un mordragon"] = {
361078,
},
["Invocation d’un craquépine"] = {
361079,
},
["Invocation de craquépines"] = {
361125,
},
["Invocation d’un phénix"] = {
361535,
361536,
},
["Invocation d’un corbeau de feu"] = {
361538,
361540,
390337,
},
["Invocation d’un escargot"] = {
361541,
361543,
},
["Invocation d’un magmammouth"] = {
361545,
361547,
390330,
},
["Pocopoc perspicace"] = {
361928,
},
["Blocker Aura: Ability 1 (Dirt) [DNT]"] = {
362140,
},
["Blocker Aura: Ability 2 (Dirt) [DNT]"] = {
362142,
},
["Blocker Aura: Ability 3 (Dirt) [DNT]"] = {
362143,
},
["Blocker Aura: Ability 4 (Dirt) [DNT]"] = {
362144,
},
["Blocker Aura: Ability 5 (Dirt) [DNT]"] = {
362145,
},
["Blocker Aura: Ability 6 (Dirt) [DNT]"] = {
362146,
},
["Grappin automatique"] = {
367105,
},
["Résolution de gladiateur"] = {
366220,
366221,
366236,
},
["Puissant savoir"] = {
369008,
},
["Défense de Pocopoc"] = {
362784,
362865,
},
["Lightning Pools Visual"] = {
362971,
},
["Protocoles d’assistance enclenchés"] = {
362993,
},
["Aéronef"] = {
453847,
},
["[DND] Cancel Auras"] = {
363380,
},
["Saut désactivé"] = {
363456,
},
["Coup de coquille"] = {
363729,
},
["[DNT] Override Trigger"] = {
363820,
},
["Travailleur mûr"] = {
363836,
363838,
},
["[DNT] Geyser Trigger"] = {
364104,
},
["Haine croissante"] = {
364648,
},
["10.0 The Forbidden Reach - Raszageth the Storm-Eater Trigger 002 (Visual)"] = {
365059,
},
["Fire Rifle Periodically [DNT]"] = {
365435,
},
["Commandement de Neltharion observé"] = {
365506,
},
["Artéfact étrange"] = {
1222222,
},
["Essai du prototype"] = {
365977,
},
["[DNT] Teleport Trigger"] = {
365983,
},
["[DNT] Visual"] = {
437364,
},
["Apprentissage de nœud terrestre 02"] = {
366577,
},
["[DNT] Search"] = {
366717,
},
["Rayon de renforcement"] = {
366798,
},
["Sauter en avant"] = {
367328,
},
["[DNT] Complete Tracking Quest"] = {
384555,
},
["Blocker Aura: Ability 1 (Camera) [DNT]"] = {
367750,
},
["Blocker Aura: Ability 2 (Camera) [DNT]"] = {
367751,
},
["Blocker Aura: Ability 3 (Camera) [DNT]"] = {
367752,
},
["Blocker Aura: Ability 4 (Camera) [DNT]"] = {
367753,
},
["Blocker Aura: Ability 5 (Camera) [DNT]"] = {
367754,
},
["Blocker Aura: Ability 6 (Camera) [DNT]"] = {
367755,
},
["[DNT] Create Item"] = {
1259400,
},
["[DNT] Cancel Summons"] = {
367816,
367849,
367860,
},
["Teleport to Docks [DNT]"] = {
367852,
385028,
385648,
386084,
386502,
387207,
387418,
407760,
420681,
420904,
447158,
448420,
449657,
449658,
465551,
465552,
},
["[DNT] Cancel Aethas Summons"] = {
367863,
367866,
367868,
},
["[DNT] Cancel Rommath Summons"] = {
367864,
367867,
367869,
},
["[DNT] On Abandon"] = {
367865,
368264,
1279018,
1279059,
1279737,
1281330,
1287160,
1287335,
},
["Lancer les excavatrices magiques"] = {
368253,
},
["Excavation magique"] = {
368256,
382012,
},
["Renvoyer le monarque gnoll"] = {
368285,
},
["Souvenir obsédant"] = {
432892,
},
["Fracas de rétablissement géomentaire"] = {
368343,
},
["Renvoyer le monarque gnoll monté"] = {
368505,
},
["Visite guidée aéroportée !"] = {
368606,
},
["Téléportation jusqu’à Krev’rel"] = {
368658,
},
["Cancel Tourguide [DNT]"] = {
368806,
},
["Boss Despawn Aura [DNT]"] = {
368928,
},
["[DNT] Destroy Yugosa's Bloody Journal Page"] = {
369104,
},
["Kill Count Advancement [DNT]"] = {
369131,
},
["Convo Starter [DNT]"] = {
369137,
},
["Vents d’Ohn’ahra"] = {
369393,
},
["Temporal Mote Destroy"] = {
369614,
},
["Question>Exclamation [DNT]"] = {
369704,
},
["Talk>Exclamation [DNT]"] = {
369705,
},
["Create Temporal Mote Pt 2 - Create"] = {
369715,
},
["Create Temporal Mote Pt 1 - AICast"] = {
369716,
},
["Fragment de pierre de vœu"] = {
369773,
},
["Forge d’obsidienne"] = {
369783,
},
["Pierre de vœu d’obsidienne"] = {
369785,
},
["[DNT] Gleamfish Aura"] = {
369944,
},
["[DNT] Red Mist"] = {
370038,
},
["Hanging on Rope [DNT]"] = {
370057,
},
["[DNT] FF3300 Part - Gears"] = {
370058,
},
["[DNT] FF3300 Part - Gasket"] = {
370059,
},
["[DNT] FF3300 Part - Exhaust Pipe"] = {
370060,
},
["Appel de salamandre"] = {
370139,
388975,
},
["[DNT] Collect Screechflight Pendant"] = {
370195,
},
["[DNT] Cancel - Screechflight Disguises"] = {
370199,
},
["[DNT] Gorloc Historian - Create Items"] = {
370213,
},
["Lancer de parachute"] = {
370219,
},
["Utiliser la lunette topographique"] = {
370275,
},
["[DND] Zoom 30"] = {
370277,
},
["[DND] Zoom 20"] = {
370278,
},
["[DND] Zoom 10"] = {
370281,
},
["[DNT] Curious Chest Found!"] = {
370282,
},
["Téléportation vers les jardins d’Émeraude"] = {
370352,
},
["Potion apaisante"] = {
370376,
371502,
},
["Encens de sagacité"] = {
371234,
371250,
},
["Floraison abondante"] = {
429215,
},
["Survole !"] = {
370906,
},
["Create Gnawbone Armaments [DNT]"] = {
371088,
},
["Trempage de l’œuf dans le ragoût"] = {
371285,
},
["[DNT] Cancel Screechflight Disguise"] = {
396082,
},
["End Climb [DNT]"] = {
371431,
},
["Saut de poisson"] = {
371542,
371544,
},
["[DNT] Spell"] = {
411852,
},
["rleask Test Empowered Spell"] = {
371749,
},
["Kill Credit: Ipko Found [DNT]"] = {
371781,
},
["[DND] Zoom Dummy"] = {
371795,
},
["Despawn summoned units [DNT]"] = {
371882,
},
["[DNT] Play Scene"] = {
426153,
},
["Œuf explosif"] = {
372333,
},
["[DNT] Barrier Argument + Kill Credit"] = {
372351,
},
["Préparatifs de combat"] = {
427241,
},
["Geoscanner Test [DNS]"] = {
372758,
},
["Lancer la corde"] = {
373068,
383055,
},
["Fouet de corde"] = {
373072,
373092,
},
["[DNT] Kill Credit - Pulling Door Bubble"] = {
373187,
},
["[DNT] Chromie Change to Dragon Form - Spell Ping"] = {
373193,
},
["[DNT] Cancel Snowstorm"] = {
373199,
},
["[DNT] Kill Credit - Drain Time Crystals"] = {
373260,
},
["[DNT] RIVER RAPIDS RIDE: Fish Target Visual"] = {
373551,
},
["Mail Aura Cancel"] = {
373587,
},
["Cancel Tracks Periodic Aura"] = {
373650,
},
["[DNT] Ward Periodic"] = {
373889,
},
["Apparition du boss récupérateur"] = {
374069,
},
["[DNT] Ice Wyrm Avoidance Vis"] = {
374079,
},
["[DNT] Bound Shader"] = {
374589,
},
["[DNT] Net Visual"] = {
374749,
},
["Rescue Marmoset [DNT]"] = {
374818,
},
["[DNT]Titan Ward Ball Kill Credit 1"] = {
374978,
},
["[DNT]Corrupted Springwater Death"] = {
375224,
},
["Portail de bronze"] = {
375488,
},
["Blade of the Storm-Eater Visual"] = {
375564,
},
["[DNT]Water Pylon Interact Spell"] = {
375566,
},
["[DNT] Rescuing Lukh"] = {
375589,
},
["[DNT]Cancel Carrying Aura"] = {
375595,
},
["Teleport to Conservatory Outpost [DNT]"] = {
376451,
},
["Windfiend Summoning Trigger Visual"] = {
376462,
},
["Bannière d’exploration en herboristerie"] = {
387229,
387249,
387251,
},
["Bannière d’exploration en géologie"] = {
387909,
387933,
387934,
},
["Insensible à la neige aveuglante"] = {
376830,
},
["[DNT]Lasher Emerge and Submerge Cosmetic"] = {
377049,
},
["Cower From Lightning [DNT]"] = {
377110,
},
["Montée draconique"] = {
377123,
},
["[DND] Cancel Stasis"] = {
377132,
},
["Khadgar Air Defense (DNT)"] = {
377161,
377220,
377252,
377254,
377255,
377256,
377257,
377258,
377259,
377260,
377261,
377262,
377263,
377264,
377265,
377266,
377316,
377352,
377425,
},
["Toddy sait quoi faire sur la console de stase centrale"] = {
377196,
},
["Bubble Stasis Failure [DNT]"] = {
377211,
},
["Insigne des flammes"] = {
394405,
394409,
397346,
},
["Morneflamme psychotique"] = {
395703,
},
["[DNT] Flag Tracking Quest: Garden Party - 1 - Tuesday"] = {
377492,
},
["[DNT] Flag Tracking Quest: Garden Party - 2 - Wednesday"] = {
377494,
},
["[DNT] Flag Tracking Quest: Garden Party - 3 - Thursday"] = {
377495,
},
["[DNT] Flag Tracking Quest: Garden Party - 4 - Friday"] = {
377496,
},
["[DNT] Flag Tracking Quest: Garden Party - 5 - Saturday"] = {
377497,
},
["[DNT] Flag Tracking Quest: Garden Party - 6 - Sunday"] = {
377498,
},
["[DNT] Flag Tracking Quest: Garden Party - 7 - Monday"] = {
377499,
},
["Projection onirique"] = {
377913,
},
["Fournitures du Consortium d’artisanat"] = {
377621,
},
["Frappes renforcées par la terre"] = {
377661,
},
["Sésame ouvre-toi"] = {
377698,
},
["Reprise de la bulle de stase"] = {
377817,
},
["Ruée vers l’or"] = {
378206,
},
["Has Orb [DNT]"] = {
378252,
},
["Appâter un proto-dragon"] = {
378253,
},
["Nettoyage fixé"] = {
378263,
},
["Kill Credit: Captured ANY Proto-dragon [DNT]"] = {
378300,
},
["Kirin Tor Air Defense (DNT)"] = {
378308,
},
["Cosmetic - Lunar Aura"] = {
381242,
},
["Generic Target Visual [DNT]"] = {
381422,
},
["Ipko Target Visual [DNT]"] = {
381426,
},
["[DNT]Whelpling Despawn"] = {
381453,
},
["Playtest Teleport to Waking Shores"] = {
381499,
381510,
},
["Playtest Teleport to Ohn'ahran Plains"] = {
381505,
},
["Playtest Teleport to Azure Span"] = {
381508,
},
["Playtest Teleport to Thaldraszus"] = {
381509,
},
["[DNT] Summon Rift - Exit"] = {
381735,
},
["10.0 Explorers - Ch1 - Naleidea Offers Next Steps and then Leaves"] = {
381984,
},
["Lancer la pioche d’Haephesta"] = {
382013,
},
["[DNT] Spectral Camera"] = {
382047,
},
["Idole de putréfaction pure"] = {
382116,
388611,
},
["Teleport to Embassy [DNT]"] = {
382181,
},
["Blocker Aura: Primalists [DNT]"] = {
382184,
},
["Blocker Aura: Dragonriders [DNT]"] = {
382185,
},
["Blocker Aura: Djaradin [DNT]"] = {
382186,
},
["Return to Ground [DNT]"] = {
382187,
},
["[DNT] Fire Prof Gear Conversation"] = {
382439,
},
["Vehicle Defense (DNT)"] = {
382534,
382635,
382637,
},
["Yes to Picking Up Kit [DNT]"] = {
382543,
},
["[DNT] Thomas New Bottle Cleanup"] = {
382568,
},
["Photo Spot Visual 1 [DNT]"] = {
382594,
},
["Photo Spot Visual 2 [DNT]"] = {
382599,
},
["Photo Spot Visual 3 [DNT]"] = {
382600,
},
["Summon Spheres (DNT)"] = {
382651,
},
["Event Test [DNT]"] = {
382807,
},
["Kill Credit: Flare [DNT]"] = {
382809,
},
["Kill Credit: Arrival [DNT]"] = {
382810,
},
["Q70041 Abandoned (DNT)"] = {
382915,
},
["[DNT] Kill Credit Jimothy"] = {
383144,
},
["[DNT] Kill Credit Jimothy Main"] = {
383145,
},
["Remove ALL Gear Auras [DNT]"] = {
383380,
},
["[DNT] Get Pulled"] = {
383434,
392328,
},
["Reaction Minigame (DNT)"] = {
383498,
383557,
},
["[DNT]Titan Ward Ball Kill Credit 2"] = {
383713,
},
["[DNT]Titan Ward Ball Kill Credit 3"] = {
383715,
},
["Rester un instant"] = {
384091,
400902,
404337,
410989,
417802,
441114,
453613,
},
["Barrière ablative"] = {
389726,
},
["Tempo arcanique"] = {
383997,
},
["Smoky poof - area vfx [DNT]"] = {
384334,
},
["Flamme primordiale"] = {
397114,
},
["[DNT]Cancel Sack Carrying Aura"] = {
384556,
},
["[DNT] Alchemy Spec Point Mentor"] = {
384722,
},
["[DNT] Blacksmith Spec Point Mentor"] = {
384746,
},
["[DNT] Enchanting Spec Point Mentor"] = {
384747,
},
["[DNT] Engineering Spec Point Mentor"] = {
384748,
},
["[DNT] Herbalism Spec Point Mentor"] = {
384749,
},
["[DNT] Inscription Spec Point Mentor"] = {
384750,
},
["[DNT] Jewelcrafting Spec Point Mentor"] = {
384751,
},
["[DNT] Leatherworking Spec Point Mentor"] = {
384753,
},
["[DNT] Mining Spec Point Mentor"] = {
384754,
},
["[DNT] Skinning Spec Point Mentor"] = {
384755,
},
["[DNT] Tailoring Spec Point Mentor"] = {
384756,
},
["Attribution de trésor alchimique"] = {
384806,
},
["Annuler étouffement I"] = {
384934,
},
["Renversement de table"] = {
386206,
},
["[DNT] Personality Quiz Drop Aura"] = {
385858,
},
["Aura Kill [DNT]"] = {
386065,
},
["Carrying Slyvern Kits [DNT]"] = {
386238,
},
["[DNT] Honey Plum Visual (LQM)"] = {
386280,
},
["Revealed [DNT]"] = {
386345,
},
["[DNT] Collect Honey Plum"] = {
386351,
},
["Discard Totem [DND]"] = {
386643,
},
["Transport de rusardeau"] = {
386805,
},
["Contact de la lance !"] = {
387155,
},
["Dériveur à bulles"] = {
387188,
},
["Ping commentaire"] = {
387226,
},
["Trouble"] = {
460927,
},
["[DNT] Cancel Aura - Time Traveling"] = {
387378,
},
["[DNT] Cancel Aura - Cooling Off"] = {
387380,
},
["Administer Medicine Gossip Cast [DNT]"] = {
388189,
},
["Throw Ball Back [DND]"] = {
388803,
},
["Catch [DND]"] = {
388806,
},
["Duck Standing on Turtle [DNT]"] = {
388833,
},
["Test – Téléportation vers Valdrakken"] = {
388916,
},
["Appel de dracamandre"] = {
388977,
},
["Kill Credit: Power Core Fully Attuned"] = {
389012,
},
["Noyau d’énergie totalement harmonisé"] = {
389023,
},
["Ottuk Ping [DNT]"] = {
389145,
},
["Capuche de crache-feu"] = {
389173,
},
["[DNT] Spirit Form"] = {
389485,
},
["Rameau d’illusion : lave"] = {
389777,
},
["Fragment d’Iridéus"] = {
389785,
},
["[DNT] Risen Heroes Weapon Kill Credit"] = {
389901,
},
["Se reposer avec son faucon"] = {
390285,
},
["Pierre rituelle de monarque"] = {
390638,
390652,
390829,
390830,
390863,
390866,
390884,
390887,
},
["Feux d’artifice d’azur"] = {
390641,
},
["Tarasèke flamécaille"] = {
390716,
},
["Blizzard localisé"] = {
391038,
},
["Bringue rohart"] = {
391067,
391069,
391070,
391071,
391072,
391073,
391074,
},
["Bringue poissonnière rohart"] = {
391053,
},
["Invocation suprême"] = {
391132,
},
["Dragonnet d’obsidienne"] = {
391334,
},
["[DNT] Kill Credit - Rebellious Cliffs WQ"] = {
391173,
},
["Costume de Centaure bon marché"] = {
391605,
},
["[DNT] Flag Tracking Quest: Garden Party - 0X - Start"] = {
391778,
},
["[DNT] Flag Tracking Quest: Garden Party - XX - End"] = {
391779,
},
["Gorloc Shore Field Experiment Cancel [DNT]"] = {
391824,
},
["Raszageth Phase Transition Info Dummy"] = {
392000,
},
["Charge de Bêla"] = {
392011,
},
["Cellule arcanique instable"] = {
392148,
},
["[DNT] Despawn Aura"] = {
392154,
433387,
},
["[DNT] Pushed Snowball"] = {
392155,
},
["[DNT] Controller 2 hour timer"] = {
392604,
},
["Perform Actionset [DNT]"] = {
392676,
},
["Effet de soin"] = {
392746,
},
["[DND] Cancel Not Valid for Storms"] = {
393423,
},
["Vigie du Dracaret robuste"] = {
393468,
},
["Retour sur le pont"] = {
393469,
393477,
},
["Vigie du Dracaret intrépide"] = {
393475,
},
["[DNT] Force Mount into Ready Anim"] = {
393837,
},
["[DNT] Yeti Wear Hard Construction Hat"] = {
394210,
},
["[DNT] Yeti Hold hobo Sack"] = {
394211,
},
["Review Box Positive response [DNT]"] = {
394353,
},
["Expulsion de gelées"] = {
394666,
394668,
394691,
},
["Infini"] = {
395074,
413624,
413659,
},
["Turn in Convo [DNT]"] = {
395276,
},
["[DNT] Cancel Player Stormbuff"] = {
395356,
},
["[DNT] Show Menu"] = {
395822,
},
["Surf Exit [DNT]"] = {
395890,
},
["Capitaine flamécaille"] = {
396039,
},
["Bannière d’exploration"] = {
396255,
396256,
396257,
},
["Slippery Salmon Despawn Timer (DNT)"] = {
396421,
},
["Clear Highlights (DNT)"] = {
396510,
},
["[DNT] Reward Baby Turtle"] = {
396747,
},
["Source gelée"] = {
396804,
},
["[DNT] Fire Cloud Area Trigger Spell Visual"] = {
396852,
},
["[DNT] Cutting Winds Trigger Visual"] = {
397018,
},
["Lancer de nourriture pour hyène"] = {
397042,
},
["Lance en os de baleine"] = {
397065,
397066,
},
["Thé ancestral"] = {
397069,
},
["Sifflet de chasse"] = {
397071,
},
["[DNT] Boulder Vehicle Area Trigger Visual"] = {
397126,
},
["[DNT]Boulder Spawn"] = {
397158,
},
["[DNT] Dirt Cloud Spell Visual"] = {
397162,
},
["[DNT] Storm Buff Air Visual"] = {
397422,
},
["[DNT] Storm Buff Earth Visual"] = {
397423,
},
["[DNT] Storm Buff Fire Visual"] = {
397424,
},
["[DNT] Storm Buff Water Visual"] = {
397425,
},
["Entrer dans le donjon Loup-de-givre"] = {
397489,
},
["Annulation de gardienne Ardenthal"] = {
397731,
398706,
},
["[DNT] Kill Credit to Party"] = {
397760,
},
["Entrer dans la cache"] = {
397822,
},
["Sortir du caveau"] = {
397823,
400692,
},
["[PH] Enter Vehicle Tyr - Empty"] = {
398058,
},
["[PH] Exit Vehicle Tyr - Empty"] = {
398060,
},
["[PH] Forced Exit Vehicle Tyr - Empty"] = {
398062,
},
["Trading Post Customer 2 [DNT]"] = {
398125,
},
["Trading Post Customer 3 [DNT]"] = {
398126,
},
["Trading Post Customer 5 [DNT]"] = {
398128,
},
["Trading Post Customer 1 [DNT]"] = {
398129,
},
["Sent Event [DNT]"] = {
398551,
398664,
},
["Kill Credit for Zone Chosen (DNT)"] = {
398606,
398610,
399077,
400338,
403046,
},
["Arcane Erupt Delay (DNT)"] = {
398979,
},
["[DNT] Gathered Propoganda Kill Credit"] = {
399023,
},
["[DNT] Alex Maldra Conversation Kill Credit"] = {
399030,
},
["[DNT] Bronze Dragon Magic Burst"] = {
399318,
},
["[DNT] Cancel Deep Sniff"] = {
399660,
},
["Creuser plus profond"] = {
411041,
},
["Teleport - return to quest start [DNT]"] = {
400152,
},
["[DNT] Elemental Full of Snakes"] = {
400231,
},
["[DNT] Release Snake Missile"] = {
400281,
},
["[DNT] Summon Relocated Watersnakes"] = {
400282,
},
["[DNT] Alexstrasza and Belaphon Conversation Credit"] = {
400299,
},
["[DNT] Elemental Release Snakes"] = {
400390,
},
["[DNT] Out of Bounds"] = {
1280120,
},
["Lava Visual"] = {
400476,
},
["Entrer dans l’Excavation"] = {
400637,
},
["Quitter l’Excavation"] = {
400638,
},
["Terminer l’Excavation"] = {
400639,
},
["Entrer dans le caveau"] = {
400675,
400689,
},
["Bricolage soigné"] = {
400743,
},
["Rejoindre l’équipe du Dracaret"] = {
401369,
},
["Start Dig: Puzzle 23 [DNT]"] = {
401413,
410209,
},
["Tas de neige"] = {
401541,
},
["[DND] Teleport to Caldera Instantly"] = {
403116,
},
["(DNT) Kill Credit - Djaradin Forces Defeated"] = {
403126,
},
["(DNT) Kill Credit - Dragon Nests Zone Inspected"] = {
403128,
},
["[DNT] Remove Aura Stack"] = {
403276,
},
["Récupération de parchemin"] = {
403407,
},
["Commencer le rituel"] = {
403555,
},
["Costume"] = {
403597,
},
["10.1 - Ch01 - B1 - Abandon Spell"] = {
404179,
},
["[DNT] Move Wrathion to Endpoint"] = {
404489,
},
["Révocation de l’odeur du Flairan"] = {
404511,
},
["Pierres primordiales"] = {
404861,
},
["[DNT] Move Sabellian to Endpoint"] = {
404633,
},
["À bâbord, toutes"] = {
404653,
},
["[DND] Forbidden Racing: Reach 01 Complete Credit"] = {
404731,
},
["10.1 - Ch01 - D3 - Abandon Spell"] = {
404768,
},
["[DNT] Ping Wrathion - Antechamber - First Hallway Conversation"] = {
404811,
},
["[DNT] Ping Wrathion - Antechamber - Second Hallway Conversation"] = {
404817,
},
["[DNT] Ping Sabellian - Drained Djaradin Found Conversation"] = {
404822,
},
["[DNT] Ping Wrathion -  Upper Platform Entrance Staircase Conversation"] = {
404850,
},
["[DNT] Ping Wrathion - Lower Platform Staircase Conversation"] = {
404857,
},
["[DNT] Wind Resistance"] = {
404858,
},
["[DNT] Ping Wrathion - Talonstalker Kavia Conversation"] = {
404953,
},
["[DNT] Ping Kavia - Talonstalker Kavia Conversation"] = {
404963,
},
["Temps de recharge du Zappeur-Gazier"] = {
404984,
},
["[DNT] Raid Finale Rewatch Complete"] = {
405119,
},
["[DNT] Ping Sabellian - Djaradin Killed"] = {
405164,
},
["[DNT] Ping Wrathion - Before Final Room Conversation"] = {
405177,
},
["Orb Visibility [DNT]"] = {
405258,
},
["Voraxian and Veritistrasz [DNT]"] = {
405259,
},
["Faisceau des arcanes"] = {
405306,
},
["Accélération vers l’avant"] = {
405723,
},
["Taming the Elderwing [DNT]"] = {
405858,
},
["S’entraîner avec Amythora"] = {
405972,
},
["Rune Lock Aura Ping [DNT]"] = {
406029,
},
["[DND] Forbidden Racing: Reach 02 Complete Credit"] = {
406166,
},
["[DND] Forbidden Racing: Reach 03 Complete Credit"] = {
406167,
},
["[DND] Forbidden Racing: Reach 04 Complete Credit"] = {
406168,
},
["[DND] Forbidden Racing: Reach 05 Complete Credit"] = {
406169,
},
["[DND] Forbidden Racing: Reach 06 Complete Credit"] = {
406170,
},
["[DND] Kill Credit: Above Easy"] = {
406171,
},
["Explosion onirique"] = {
433850,
1246652,
},
["[DNT] Ping Sabellian - First Djaradin Freed"] = {
406402,
},
["Canalisation de Primaliste de feu"] = {
412185,
412191,
412198,
},
["[DND] Grab Nearest Handhold"] = {
406866,
},
["Voies temporelles"] = {
415803,
},
["[DNT] Bolster"] = {
407134,
},
["Teleport to Safety [DNT]"] = {
407186,
},
["[DNT]Center Conduit Activate Visual"] = {
407824,
},
["Caméra d’Éric"] = {
407901,
},
["Cape de spores ondulante"] = {
408391,
},
["[DNT] Hellsteel Bunker Buster"] = {
408389,
},
["[DNT] Ping Wrathion - Mount Up"] = {
408663,
},
["[DNT] Ping Sabellian - Mount Up"] = {
408664,
},
["[DNT] Ping Wrathion's Mount - Start Flight Path"] = {
408910,
},
["Dummy Spell Event"] = {
409006,
},
["Q02 - Abandon/Complete"] = {
409187,
},
["Test Kill Credit Spell [DNT]"] = {
409318,
},
["Push Conversation [DNT]"] = {
409392,
},
["[DNT]Incense Slime Kill Credit and Aura Cancel"] = {
409529,
},
["Lancer !"] = {
413702,
},
["Défense d’Ardenthal"] = {
409735,
},
["Push Loot [DNT]"] = {
1256594,
1257862,
1257971,
1257972,
1257973,
1257974,
1257975,
1257976,
1257977,
1257978,
1257979,
1258413,
},
["[DNT] Cancel Control Aura"] = {
410151,
},
["Start Dig [DNT]"] = {
410211,
},
["Start Dig: Puzzle 24 [DNT]"] = {
410408,
410410,
},
["Start Dig: Puzzle 25 [DNT]"] = {
410421,
410423,
},
["Start Dig: Puzzle 26 [DNT]"] = {
410424,
410426,
},
["Start Dig: Puzzle 27 [DNT]"] = {
410427,
410429,
},
["Start Dig: Puzzle 28 [DNT]"] = {
410430,
410432,
},
["Start Dig: Puzzle 01 [DNT]"] = {
410433,
410435,
},
["Start Dig: Puzzle 02 [DNT]"] = {
410436,
410438,
},
["Start Dig: Puzzle 03 [DNT]"] = {
410439,
410444,
},
["Start Dig: Puzzle 04 [DNT]"] = {
410440,
410442,
},
["Start Dig: Puzzle 05 [DNT]"] = {
410445,
410447,
},
["Start Dig: Puzzle 06 [DNT]"] = {
410448,
410450,
},
["Start Dig: Puzzle 08 [DNT]"] = {
410451,
410453,
},
["Start Dig: Puzzle 09 [DNT]"] = {
410454,
410456,
},
["Start Dig: Puzzle 10 [DNT]"] = {
410457,
410459,
},
["Start Dig: Puzzle 11 [DNT]"] = {
410460,
410462,
},
["Start Dig: Puzzle 12 [DNT]"] = {
410463,
410465,
},
["Start Dig: Puzzle 13 [DNT]"] = {
410466,
410468,
},
["Start Dig: Puzzle 14 [DNT]"] = {
410469,
410471,
},
["Start Dig: Puzzle 15 [DNT]"] = {
410472,
410474,
},
["Start Dig: Puzzle 16 [DNT]"] = {
410475,
410477,
},
["Start Dig: Puzzle 17 [DNT]"] = {
410478,
410480,
},
["Start Dig: Puzzle 18 [DNT]"] = {
410481,
410483,
},
["Start Dig: Puzzle 19 [DNT]"] = {
410484,
410486,
},
["Start Dig: Puzzle 20 [DNT]"] = {
410487,
410489,
},
["Start Dig: Puzzle 21 [DNT]"] = {
410490,
410492,
},
["Start Dig: Puzzle 22 [DNT]"] = {
410493,
410495,
},
["Start Dig: Puzzle 07 [DNT]"] = {
410523,
410525,
410974,
410976,
},
["Placer Accélération sur barre d’actions"] = {
410627,
},
["Placer Ascension sur barre d’actions"] = {
410630,
},
["Placer Impulsion tournoyante sur barre d’actions"] = {
410632,
},
["Placer Champ temporel de bronze sur barre d’actions"] = {
410633,
},
["Placer Halte aérienne sur barre d’actions"] = {
410634,
},
["Portes de la garnison"] = {
410801,
},
["Madam Shadow's Grimoire Cancel [DNT]"] = {
410957,
},
["[DNT] Eject Self"] = {
411037,
},
["Cancel Auras [DNT]"] = {
1234704,
1240477,
},
["Invocation de matrice de savoir des Titans"] = {
411293,
},
["Poussière de roche"] = {
411484,
},
["Eye of Kilrogg Cancel [DNT]"] = {
411567,
},
["Jet de gangrecristal"] = {
411571,
},
["Coupon de grotte acheté – signaler"] = {
411572,
},
["[DNT] Stink Cloud"] = {
411598,
411963,
},
["Odeur immonde"] = {
411600,
},
["Anneau flamboyant d’ostentation"] = {
411827,
411831,
411833,
411846,
},
["[DNT]Self Damage"] = {
412006,
},
["Cosmetic Visual [DNT]"] = {
412010,
412648,
},
["Soulstone Cancel [DNT]"] = {
412098,
413956,
},
["Rayon de nettoyeur d’impuretés"] = {
412301,
},
["Nettoyeur d’impuretés"] = {
412315,
},
["Formation"] = {
436997,
},
["Cap’taine céleste Kragg"] = {
412329,
},
["[DNT] Cancel Convo"] = {
412384,
412392,
412439,
},
["Subjugate Cancel [DNT]"] = {
412458,
},
["Don de vestige radieux"] = {
415778,
431257,
431945,
442523,
},
["[DNT] Legion You Active Aura"] = {
412641,
},
["Clone Testing [DNT]"] = {
412741,
},
["Sac de résidus d’ombreflamme"] = {
412880,
},
["Grand sac de résidus d’ombreflamme"] = {
412881,
},
["Os et viande"] = {
412916,
},
["Dans les nuages"] = {
413167,
},
["Conversion de flamme"] = {
413840,
420056,
427135,
},
["[DNT] Oil Puddle Visual"] = {
413849,
},
["Party Imp Burning Rush [DNT]"] = {
413911,
},
["[DNT] To the Black Empire Timeway"] = {
413930,
},
["(DNT) Kill Credit: Leave the City (MA)"] = {
414052,
},
["(DNT) Darkmoon Faire Teleport - Periodic Trigger"] = {
414058,
},
["Summon Clue Morsels [DNT]"] = {
414126,
415774,
415973,
416308,
416347,
416626,
418366,
418693,
421560,
},
["Confluence des voies temporelles"] = {
414216,
},
["(DNT) Darkmoon Faire Teleport - Periodic Trigger - Org"] = {
414232,
},
["[DNT] Thorny Vine Visual"] = {
414596,
},
["Défense de l’arbre"] = {
415512,
},
["Event Push [DNT]"] = {
1265401,
},
["Créature onirique"] = {
416811,
420351,
424811,
429610,
434250,
},
["[DNT] Test Force Equip"] = {
416997,
},
["Nettoyage au seau d’eau"] = {
417331,
},
["[DNT] Cancel Scene"] = {
417398,
},
["NAK Test Spell 6 [DNT]"] = {
417804,
},
["Esprit de coopération"] = {
417805,
},
["Transfert du Rêve"] = {
417809,
},
["Une amitié prévisible"] = {
417815,
},
["Amplification de vie"] = {
418012,
},
["Invocation d’un arbre"] = {
418040,
418044,
418048,
424045,
},
["Gruge temporelle"] = {
418102,
},
["Poussée onirique"] = {
433831,
},
["[DNT] Final conversation complete"] = {
418409,
},
["[DNT] Gnolls Defeated"] = {
418594,
},
["Donner A"] = {
418634,
418646,
418648,
},
["Donner B"] = {
418660,
418661,
418662,
},
["Donner C"] = {
418663,
418664,
418665,
},
["Donner D"] = {
418666,
418669,
418672,
},
["Donner E"] = {
418667,
418670,
418673,
},
["Donner F"] = {
418668,
418671,
418674,
418675,
},
["Dépassement des limites"] = {
418683,
430849,
},
["Donner G"] = {
418728,
418734,
418737,
},
["Donner H"] = {
418788,
418800,
418801,
},
["Artéfact perdu dans le temps"] = {
419187,
},
["Cratère"] = {
419507,
},
["Bulle courageuse"] = {
420589,
},
["Brèche chaotique"] = {
419292,
419370,
},
["[DNT] Remove 1 stack"] = {
419311,
},
["Remplacement de lunettes"] = {
419376,
},
["[DNT] Done"] = {
444992,
457884,
},
["Placement de livre"] = {
419967,
},
["Emballage des déjeuners"] = {
420132,
},
["[DNT] Despawn"] = {
454196,
},
["Sceau tordu"] = {
420492,
},
["Incarnation : sélénien"] = {
420540,
},
["[DNT] Druid Totem Energy Release - COSMETIC"] = {
420607,
},
["[DNT] 10.2.0 Mount Unlock - Q2 - Fertilizer Complete Credit"] = {
420704,
},
["Appel de sporoptère"] = {
420777,
420778,
},
["Arrivée dans le Gouffre"] = {
420786,
},
["[DNT] 10.2.0 Mount Unlock - Q3 - Scene Watch Phasing 1. Cover/Delay Spell"] = {
421103,
},
["[DNT] Depart Tyrhold"] = {
421123,
},
["Donner I"] = {
421124,
421125,
421126,
},
["Donner J"] = {
421129,
421130,
421132,
},
["Donner K"] = {
421139,
421144,
421157,
},
["Donner L"] = {
421150,
421151,
421154,
},
["Donner M"] = {
421194,
421195,
421198,
},
["[DNT] Carpe Diem Complete Cancel Aura"] = {
421232,
},
["[DNT] Sylvan Slalom Abandon Cancel Aura"] = {
421237,
},
["Charge de la garde de Tyr"] = {
421314,
},
["[DNT] Edge Area Trigger Visual"] = {
421504,
},
["Transition Info Dummy"] = {
421528,
},
["Flacon d’eau de puits de lune"] = {
421612,
422282,
422298,
422314,
426003,
426004,
},
["[DNT]Yeet Area Trigger Visual"] = {
421657,
},
["Discuter du deuxième plan"] = {
421678,
},
["Évasion d’Élisande vers les voies temporelles"] = {
421680,
},
["Lilian guardian trigger"] = {
421885,
},
["Arbre enflammé"] = {
424089,
},
["[DNT] AdvFlyDown"] = {
421943,
},
["Capture Point Timer [DNT]"] = {
421980,
},
["Dépôt d’ingrédient"] = {
422418,
422433,
422435,
},
["Rain Bubble Interact [DNT]"] = {
422194,
},
["Téléportail"] = {
422197,
422198,
422199,
422200,
422201,
422202,
422203,
422204,
422205,
422206,
422207,
422208,
422209,
422210,
422211,
422212,
422258,
},
["[DNT] Repairing The Bellows Cover"] = {
422281,
},
["Tient de la racine orange"] = {
422391,
},
["Tient des légumes sauvages"] = {
422425,
},
["Ancien en feu"] = {
424313,
},
["Plume renforcée"] = {
422509,
422510,
425095,
},
["Donner N"] = {
423229,
423232,
423233,
},
["Donner P"] = {
423307,
423308,
423309,
424004,
},
["Donner O"] = {
423310,
423311,
423312,
430030,
430032,
},
["[DNT] Heal Flower Visual"] = {
423565,
},
["Spécialiste du tir"] = {
423703,
424254,
},
["Flaque de cire"] = {
423931,
},
["Ombrelien tendu"] = {
424812,
424830,
424832,
},
["Donner Q"] = {
423998,
424001,
},
["[DNT]Area Trigger Visuals - Green Column of Light"] = {
424059,
},
["Appel de serre de rêve"] = {
424705,
424707,
},
["[DNT] 10.2.0 Mount Unlock - Druidic Totem - Remove Corrupting Flames"] = {
424722,
},
["Appel de Pince-bec"] = {
424789,
424790,
},
["Rêves les plus fous"] = {
424848,
},
["Effroi démoniaque"] = {
424849,
},
["Rêves dévastateurs"] = {
424850,
427407,
},
["Augure élémentaire"] = {
424851,
},
["Ténacité de Kalimdor"] = {
424853,
},
["Récupération onirique"] = {
424854,
425127,
},
["Rêves du monde souterrain"] = {
424855,
},
["[DNT] Dream Surge Diminishing Returns Reset"] = {
425342,
},
["Plume tombée"] = {
425657,
},
["Pousser Second souffle vers la barre d’actions"] = {
425783,
},
["Collision Warning Trigger"] = {
425786,
},
["Test Target Cover Spell"] = {
426170,
},
["Marées de Kul Tiras"] = {
426274,
},
["Bénédiction sauvage de Zandalar"] = {
426276,
},
["Murmures du Norfendre"] = {
426279,
},
["Lumière des royaumes de l’Est"] = {
426280,
},
["Traces du Puits de la nuit"] = {
426281,
},
["Maîtrise des épices pandarènes"] = {
426282,
},
["[DNT] Send Local Event"] = {
426499,
430757,
},
["10.2 Raid - Dream - Critter - Firelands Moth - JZM"] = {
426807,
},
["Frénésie d’essaim"] = {
427035,
},
["[DNT] Fungarian Mind Rot"] = {
427094,
},
["[DNT] Platform Portal Visual"] = {
427246,
},
["[DNT] Lightning Aura"] = {
427264,
},
["Appuis naturels"] = {
427324,
},
["Fusion des ombres"] = {
427411,
427442,
},
["Moruud"] = {
427798,
},
["[DNT] Test Conversation"] = {
428154,
},
["10.2.5 AA Technoscrying - Scenario - Step 6578 - Conversation - Hidden Runes Instructions"] = {
428536,
},
["10.2.5 AA Technoscrying - Scenario - Step 6195 - Conversation - Relic Analysis Instructions"] = {
428537,
},
["Tréants lunaires"] = {
428544,
},
["Puissance de la nature"] = {
428859,
428866,
449001,
},
["Quitte la superfloraison"] = {
428931,
},
["Printemps anticipé"] = {
428937,
},
["[DNT] Special Attack Enable Aura"] = {
429094,
},
["Accablement"] = {
1266468,
},
["Durabilité de la nature"] = {
429227,
},
["[DNT] Replay Conversation"] = {
429236,
463898,
},
["Expansion"] = {
429399,
},
["Bénédiction de la dryade"] = {
429415,
},
["Grand site – Fouilles – Tête parlante"] = {
429439,
429441,
429448,
429452,
429453,
429458,
},
["Grand site – Bidulodivination – Tête parlante"] = {
429440,
429447,
429449,
},
["Large Site - Generic - Talking Head"] = {
429442,
429444,
429454,
429455,
429456,
429457,
430353,
430354,
430356,
},
["Grand site – Recherches – Tête parlante"] = {
429443,
429445,
429446,
429450,
429451,
},
["Grand site – Préparation pour le boss – Tête parlante"] = {
429465,
},
["Flotter"] = {
429473,
},
["Crédit de conservation / mort"] = {
429817,
},
["Cris incendiaires"] = {
430444,
},
["[DNT] Rubble Spawn Trigger"] = {
430145,
},
["[DNT] Bone Pile Spawn Trigger"] = {
430233,
},
["[DNT] Knockback on Spawn"] = {
430997,
},
["[DNT] Credit"] = {
1286312,
},
["Instructions de voie d’eau"] = {
431824,
},
["Bénédiction du falotier"] = {
431963,
},
["Déguisement de canard"] = {
437723,
437729,
437731,
437735,
437736,
437738,
1292630,
},
["Training Spell - Kill Credit"] = {
432808,
},
["Test de catégorie d’alchimie"] = {
432817,
},
["Crystal Cover Just for Spell FX [DNT]"] = {
433876,
},
["Puissance du Rêve"] = {
434220,
},
["[DNT] Ping Guardian"] = {
441389,
445939,
448320,
448945,
1238268,
1261479,
1268968,
},
["[DNT] Teleport Out Of Scenario"] = {
434515,
},
["Faveur des freux de la tempête"] = {
465354,
},
["[DNT] Kill Credit Clay"] = {
435098,
435529,
436300,
},
["[DNT] Kill Credit Combine Honey + Clay"] = {
435345,
},
["Sérum de plaisirs débridés"] = {
435487,
},
["Ceinture de fioles"] = {
435496,
},
["[DNT] Kill Credit Throw Honey"] = {
435561,
},
["Éclaboussure de géant des montagnes"] = {
436273,
},
["Lucioles dispersées"] = {
436591,
},
["Zed-Zed ZZ examine la centrale électrique"] = {
436716,
},
["<DNT> Spawn Portal"] = {
436755,
},
["[DNT] Brew Pick Ups"] = {
436846,
},
["Blasphémite inerte"] = {
437034,
},
["Finale de téléportation"] = {
437038,
},
["Enjolivement"] = {
437127,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Quest Accept Conversation"] = {
437536,
},
["Ping a Creature with a StringID that’s Near You"] = {
437548,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Inside Station Conversation 1"] = {
437588,
},
["Zed-Zed ZZ examine la salle des tuyaux"] = {
437667,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Inside Pipe Room Conversation"] = {
437672,
},
["Annulations de gardien"] = {
437706,
},
["[DNT] Fire Explosion"] = {
438448,
},
["NPC Teleport [DNT]"] = {
438664,
},
["[DNT] Endless Possbility Fixup Flag Account Quest"] = {
439032,
},
["Classe – chevalier de la mort – invocation – bête de sang"] = {
439193,
},
["Abandon ZZ Vehicle and Return [DNT]"] = {
439402,
},
["Appel de chevaucheur de tempête"] = {
439433,
},
["Résidu dévorant"] = {
439569,
},
["Discussion avec Vanathia"] = {
439805,
},
["11.0 Z2 – Niveau max. – Ch 3 – Q2 – Transport à l’accès au conduit 1"] = {
440512,
},
["11.0 Z2 – Niveau max. – Ch 3 – Q2 – Accès au conduit – Version FPath"] = {
440535,
},
["[DNT] Drop Loot In Place"] = {
440587,
},
["Pink Elekk Aura Cancel"] = {
440686,
},
["Phéromones fortifiantes"] = {
441015,
},
["Phéromones rances"] = {
441019,
441021,
},
["[DNT]Send Event - Ping Kalecgos and Cindrethresh to Walk"] = {
441102,
},
["<DNT> Start Private Conversation"] = {
441509,
},
["Rivepatte remémorée"] = {
449777,
},
["[DNT] Summon Monster"] = {
441650,
441712,
441755,
441998,
441999,
447531,
448083,
},
["11.0 Z2 – Niveau max. – Ch 3 – Q11 – Interaction avec le golem abandonné"] = {
441768,
},
["11.0 Z2 – Niveau max. – Ch 3 – Q11 – G1 – Dernière vague prête"] = {
441797,
},
["11.0 Z2 – Niveau max. – Ch 3 – Q11 – G2 – Dernière vague prête"] = {
441828,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G1 Ping to ZZ Interact"] = {
441831,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G2 Ping to ZZ Interact"] = {
441832,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G4 Ping to ZZ Interact"] = {
441834,
},
["11.0 Z2 – Niveau max. – Ch 3 – Q11 – G3 – Dernière vague prête"] = {
441836,
},
["11.0 Z2 – Niveau max. – Ch 3 – Q11 – G4 – Dernière vague prête"] = {
441837,
},
["<DNT> Placeholder Text"] = {
442137,
},
["<DNT> Placeholder text"] = {
442160,
},
["Sortie aléatoire proche"] = {
442361,
},
["Cage de mornetoile"] = {
442457,
},
["11.0 Z2 – Niveau max. – Dénouement – PERSONNEL – Éveil du golem de guerre"] = {
442937,
},
["Marquer la quête test"] = {
443474,
},
["[DNT] Kill Credit Sheep"] = {
443822,
},
["Teleport to Hillside [DNT]"] = {
444006,
},
["Stay a While [DNT]"] = {
1235106,
1240473,
1252763,
},
["<DNT> Start Conversation"] = {
1226931,
},
["[DND]Kill Credit"] = {
445022,
},
["Conversion de Sang noir"] = {
445499,
},
["[DNT] Despawn Summons"] = {
1263413,
},
["[DNT] Clear Auras"] = {
1251808,
1284517,
},
["<DNT> Area Trigger"] = {
463669,
},
["[DNT] Shine On"] = {
445859,
},
["Abandonner la boule d’ombre"] = {
446626,
},
["[DNT] Visuel de papillote ouverte"] = {
446795,
},
["<DNT> Test"] = {
447052,
},
["[DNT] Kill Credit Scanner 1"] = {
447449,
},
["[DNT] Kill Credit Scanner 2"] = {
447450,
},
["[DNT] Kill Credit Scanner 3 Containment Break"] = {
447451,
},
["[DNT] Activate Scanner"] = {
447518,
},
["[DNT] Deactivate Scanner"] = {
447536,
},
["Claque-pinces dodues"] = {
447969,
},
["Portail vers Terremine"] = {
474404,
},
["Monstre effrayant"] = {
448382,
},
["Teleport to Starting Loc [DNT]"] = {
448423,
1248296,
},
["11.0 Z2 - Max Level - Q8 - PING - Zee-Zee Stationary - Quest Accept Conversation"] = {
448486,
},
["GUR Port (DNT)"] = {
448802,
448806,
},
["[DNT] Ping Haranir"] = {
448951,
},
["Ramasser des effets personnels terrestres"] = {
449150,
},
["Dagran – Vers Ombreveine – Quête acceptée"] = {
449241,
},
["[DNT] Spy Trail"] = {
449408,
},
["Saut sur pattes"] = {
449538,
},
["[DNT] 11.0 Z1 - Guarding Against Quest Cheaters (RPS)"] = {
449688,
},
["Éruption acide"] = {
462555,
},
["Colonie"] = {
473232,
},
["Pierre ignée"] = {
450741,
450742,
450744,
},
["[DNT] Grant Kill Credit"] = {
457355,
},
["Pandémonium des cadeaux"] = {
452188,
},
["Béhémoth sombre"] = {
451417,
},
["Conduits abyssaux"] = {
451802,
},
["Clé du Gouffre rare de l’Assemblée des profondeurs achetée"] = {
451846,
},
["Zed-Zed redémarre la centrale électrique"] = {
452088,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Inside Station Conversation 2"] = {
452089,
},
["[DNT] Activate Console"] = {
452426,
},
["[DNT] Deactivate Console"] = {
452427,
},
["[DNT]Dead Red Dragon"] = {
452549,
},
["Water Pulse Trap (DNT)"] = {
452672,
},
["[DNT]Dead Red Dragon Center"] = {
452751,
},
["Call Down Beam Visual"] = {
453033,
},
["Awful [DNT]"] = {
453378,
},
["Poor [DNT]"] = {
453380,
},
["Ok [DNT]"] = {
453382,
},
["Good [DNT]"] = {
453383,
},
["Marque d’éradication"] = {
454673,
454677,
},
["Accords radieux"] = {
454043,
},
["[DNT] Lava Pit Visual"] = {
454284,
},
["Nuée de Skardyns – Impact au sol de charge bondissante"] = {
454678,
},
["Can See Lynx Treasure [DNT]"] = {
454713,
},
["Cat on a Walk [DNT]"] = {
454717,
},
["[DNT] Kill Credit Scanner 3"] = {
454800,
},
["Suivre le fil"] = {
455092,
},
["[DNT] Collect Page"] = {
455151,
},
["[DNT] Kill Credit Golf Ball"] = {
455208,
},
["[DNT] Bunny Ping"] = {
455235,
},
["[DNT] Deepsflayer Patrol Ping Spell"] = {
455592,
},
["[DNT] Clear Quest - Go Take Candle!"] = {
455880,
},
["[DNT] Collect Fragment"] = {
457197,
},
["[DNT] Unseeming Enemy Active Aura"] = {
457261,
},
["[DNT] Nizrek Trail"] = {
457523,
},
["Crachat de globes d’eau"] = {
457565,
},
["11.0 Z1 - Max Level - Spell - TEST (RPS)"] = {
458495,
},
["Egg Swell (DNT)"] = {
458906,
},
["Sortie de la boîte"] = {
459063,
},
["[DNT] Dome Visuals"] = {
459226,
},
["[DNT] Ritual Summoning VFX"] = {
459298,
},
["[DNT] Lich Spawn Visuals"] = {
459301,
},
["Cesser de grimper"] = {
459357,
},
["Cosmetic - Slime Trash"] = {
459645,
},
["(DNT) Credit for Map Choice"] = {
459967,
},
["Crafting Order - Kill Credit"] = {
460118,
},
["[DNT] Activate Dummy Scanner"] = {
460318,
},
["[DNT] Deactivate Dummy Scanner"] = {
460319,
},
["Teleport to Station [DNT]"] = {
460650,
},
["Briller"] = {
460972,
},
["Teleport to Undermine [DNT]"] = {
461277,
},
["Create Pamphlet [DNT]"] = {
461445,
},
["Lire un pamphlet"] = {
461448,
},
["Étincelle des héritages"] = {
462005,
},
["Carreau éclat de givre"] = {
462006,
},
["[DNT][DNT] Remove Mail Aura"] = {
462013,
},
["Carreau barbelé"] = {
462017,
},
["[DNT] Thoughtful Pursuits - Give Crystal Ocular Lenses"] = {
462420,
},
["[DNT] Thoughtful Pursuits - Give Thought Calculating Apparatus"] = {
462446,
},
["[DNT] Thoughtful Pursuits - Give Downy Helmet Liner"] = {
462448,
},
["P’tite mèche"] = {
462733,
},
["Inside Bay - Teleport to Pipe 1 [DNT]"] = {
463239,
},
["[DNT] Collect Projection"] = {
463292,
},
["[DNT] Grant Talent"] = {
463326,
},
["Réanimateur de rochers"] = {
463623,
463947,
1216896,
},
["Seuil de vision"] = {
463508,
},
["Temps fragmenté"] = {
464041,
},
["Sort de fin de Ce qu’il y a de plus beau"] = {
464045,
},
["[DNT][DNT] Rep with Meerah"] = {
464069,
},
["[DNT][DNT] Reset Rep with Meerah"] = {
464077,
},
["[DNT] Floating Projections Jumpad Visuals"] = {
464167,
},
["[DNT] Stay Awhile"] = {
1286646,
},
["Tri électromagnétique"] = {
464589,
465453,
},
["[DNT] Burning Oil"] = {
464977,
},
["Dîme de sang"] = {
1306727,
},
["Ajuster les données"] = {
465259,
465260,
469068,
472943,
474254,
1219674,
1220451,
1220452,
1220453,
1225241,
1226447,
},
["Aspirateur à anima"] = {
465336,
1221227,
1249897,
1249905,
},
["[DNT]Ping Alveria to Fight"] = {
466645,
},
["Contribuer au creux Frissonnant"] = {
465565,
},
["Contribuer à la Vidange"] = {
465572,
},
["Contribuer à l’antre Englouti"] = {
465574,
},
["[DNT][DNT] Rep with Flynn"] = {
465673,
},
["Invocation de hyène misérable"] = {
465711,
},
["Invocation d’oiseau charognard"] = {
465712,
},
["Dummy plant attack"] = {
465852,
},
["name :D"] = {
466082,
},
["[DNT] Lightning Floor Visuals"] = {
466120,
1225007,
},
["Prendre les choses en main"] = {
466433,
},
["[ph] Detonate Bomb"] = {
466497,
},
["[DNT]Cancel Faerin Summon After Fight"] = {
466705,
},
["Dieu très ancien"] = {
466712,
467277,
467284,
472348,
1237902,
},
["[DNT] Push Loot: Decoded Notes"] = {
467039,
},
["Propulseur personnel expérimental"] = {
467295,
},
["Barbouilleur à cible A.T.O.M.I.K."] = {
467516,
471518,
},
["[DNT] Tracking Quest: Learn where to go"] = {
468126,
},
["[DNT] Tracking Quest: Learn Cooktholomew's Real Name"] = {
468127,
},
["[DNT] Push Loot: Case Notes for Pirate Gastronomy"] = {
468130,
},
["Balloon Burst (DNT)"] = {
468718,
1213237,
1213262,
1213264,
1213265,
1213266,
1213267,
1213293,
1213294,
1213295,
1213296,
},
["[DNT] Push Loot: Lost & Found Chest"] = {
468742,
},
["[DNT] Abandoned Quest: Lost & Found"] = {
468937,
},
["[DNT] Remove Item: Well-Worn Journal"] = {
468992,
},
["[DNT] Remove Item: Jade Amulet"] = {
469007,
},
["[DNT] Remove Item: Potion Bottle"] = {
469013,
},
["[DNT] Remove Item: Mechanical Mouse"] = {
469018,
},
["[DNT] Remove Item: Ivory Locket"] = {
469019,
},
["[DNT] Tracking Quest: Learn Where Cooktholomew Bunked from Kelsey"] = {
469419,
},
["[DNT] Tracking Quest: Learn Where Cooktholomew Bunked from Mrs.G"] = {
469423,
},
["Trop d’engouement…"] = {
469662,
},
["[DNT] Blood Stain Visual"] = {
469826,
},
["Give Lime [DNT]"] = {
469973,
},
["Antipuces"] = {
470238,
},
["Coup de folie !"] = {
470253,
},
["Gallywix"] = {
1223277,
1223363,
1223393,
1223406,
1223408,
1225712,
1225720,
1225721,
1225722,
1229312,
},
["Mécano-noyau gobelin"] = {
470674,
},
["<DNT> Knockback"] = {
470751,
},
["Achèvement de quête"] = {
471360,
},
["Disparition de drone"] = {
471410,
},
["[DNT] Ambush Jump"] = {
471540,
},
["Plongée phasique"] = {
1232207,
},
["Regard de Xal’atath"] = {
471606,
471635,
471641,
472453,
472463,
472471,
472472,
472492,
472493,
},
["Barrage céleste"] = {
472881,
1214831,
},
["[DNT] Biker Weapons Destroyed Kill Credit"] = {
471639,
},
["Échelle : 95-105 %"] = {
471891,
},
["[DNT] Ping Bargus"] = {
472690,
},
["[DNT][DNT] Desolace Credit Check"] = {
472205,
},
["[DNT] Geological Report"] = {
473301,
},
["[DNT] Technician Report"] = {
473305,
},
["[DNT] Botanical Report"] = {
473306,
},
["Diffuseur de phéromones"] = {
473352,
474033,
},
["Portail vers la marche de l’Ouest"] = {
473366,
},
["Champ de mines"] = {
473415,
},
["Activation de la console – AICast"] = {
473749,
},
["Utiliser la force – AIcast"] = {
473783,
},
["Placement de matrice de défense du Vide"] = {
473917,
},
["[DNT]Void Wall"] = {
474358,
},
["[DNT] Knockup Hole Cosmetics"] = {
474409,
},
["[DNT] zzVO - Test"] = {
474445,
},
["Compagnon solitaire"] = {
474747,
474751,
},
["[DNT] Ping Nearby"] = {
1214074,
1223228,
1237126,
},
["[DNT] Conveyor Area Trigger Visual"] = {
1213468,
1213472,
1213475,
},
["Geler"] = {
1214015,
},
["Learn Warband Scene Test"] = {
1214228,
},
["Arthas Transform [DNT]"] = {
1214456,
},
["Amplificateur de mécano-noyau"] = {
1216035,
1216036,
},
["Push Test (DNT)"] = {
1215069,
},
["RTC - Cancel All Player Actions (DNT)"] = {
1215070,
},
["Mousselaine étanchée"] = {
1215759,
},
["Méga-magnétisme"] = {
1216504,
},
["[DNT] Party Zone Visual - White"] = {
1216715,
},
["Traverser la faille"] = {
1216723,
},
["[DNT] Oil Canister Soak Visual"] = {
1216736,
},
["[DNT] Party Zone Visual - Rainbow"] = {
1216766,
},
["Pulsar du Vide"] = {
1216821,
},
["Souvenirs d’Eitrigg"] = {
1217534,
},
["Zone d’expulsion"] = {
1224082,
},
["[DNT] Ballista Missiles"] = {
1218602,
},
["Publicitaire de l’Oasis"] = {
1219196,
},
["Q4 Complete [DNT]"] = {
1219259,
},
["Pompous Mage Add Name Override Refresh [DNT]"] = {
1219335,
},
["VFX"] = {
1219495,
},
["Klaxon"] = {
1219600,
1219601,
1219602,
1219603,
1219604,
},
["Enter Phase Diving"] = {
1219692,
},
["Exit Phase Diving"] = {
1219701,
1233909,
},
["11.2.7 - Horde Housing District - Test Endeavor - Reset Gather Quest - (JKM)"] = {
1220374,
},
["Protocole : épuration"] = {
1224420,
},
["[DNT] Eject Landro"] = {
1221737,
},
["Ping Aggro (DNT)"] = {
1221229,
1238237,
1244207,
1246620,
1249283,
1249320,
1270884,
1286466,
},
["Ping Fans (DNT)"] = {
1221346,
},
["Ping Fans Start (DNT)"] = {
1221349,
},
["Onboarding Training Spell Grants Kill Credit (DAS)"] = {
1221682,
},
["Onboarding Training Spell Starts Convo (DAS)"] = {
1221723,
},
["Onboarding Training Spell Starts Convo and Kill Credit (DAS)"] = {
1222790,
},
["RTC Complete [DNT]"] = {
1223142,
1224207,
1235137,
},
["Teleport to Eagle Temple [DNT]"] = {
1223836,
},
["Inside Cave [DNT]"] = {
1223864,
},
["[DNT] Lightning Torrent Precast Area Trigger Visual"] = {
1224439,
},
["Ruée de zerglings"] = {
1224657,
},
["Jauge de respiration"] = {
1224700,
1271613,
1271614,
1271615,
1289396,
},
["Choisir une zone"] = {
1225400,
},
["Distorsion phasique"] = {
1232328,
1247601,
},
["Cancel Scene 01 (DNT)"] = {
1225422,
},
["Cancel Guardian (DNT)"] = {
1225432,
1225609,
1294104,
},
["Abandon Q08 (DNT)"] = {
1225433,
},
["Marche des visions"] = {
1280882,
},
["Pêche des abysses"] = {
1225598,
},
["[DNT] Kid Reading Map"] = {
1225959,
},
["Vision titanesque"] = {
1226323,
1226328,
1226338,
},
["[DNT] Q02ab Turn In Event"] = {
1227027,
},
["Ping de Léona – Ramon’ta vaincu"] = {
1227575,
},
["Échelle : 200-300 %"] = {
1227630,
},
["Cancel combat target (DNT)"] = {
1227646,
},
["Traqueur de cible de revers"] = {
1227698,
},
["Prey Hunt Meter - Periodic Aura [DNT]"] = {
1227769,
1230202,
1231637,
},
["Invasions de l’au-delà"] = {
1227786,
},
["Pas de défi"] = {
1227787,
},
["Retombées du rituel"] = {
1227951,
1227952,
1227953,
},
["Prey Hunt Meter - Proc Trigger [DNT]"] = {
1228514,
1230259,
1231643,
},
["Iris de focalisation prismatique"] = {
1252411,
},
["Event send if Condition Met and Cancel Timepiece Aura [DNT]"] = {
1230591,
},
["Bombe nulle – Remplacement"] = {
1230622,
},
["Échelle : 105-130 %"] = {
1231038,
},
["Énergie détachée"] = {
1231043,
},
["Enemy Aura Test"] = {
1231089,
},
["Ping the Void Elf for Credit and Clone Scene"] = {
1232319,
},
["Kal’shin"] = {
1232635,
},
["Ping d’Arator pour venir en aide à l’Elfe du Vide"] = {
1232531,
},
["Soutien de Lindormi"] = {
1284818,
},
["Récupérer la technologie volée"] = {
1232984,
},
["Dispositif d’Informations Sécurisé de Qualité Universelle et Éprouvée"] = {
1233261,
},
["Chance"] = {
1233389,
1233573,
},
["Test Spell (BJS)"] = {
1233420,
},
["Traitement du bois"] = {
1233580,
},
["Échange de baies"] = {
1233612,
},
["Wind Visual"] = {
1233875,
},
["Couverture de mascotte amadouée"] = {
1234072,
},
["[DNT] Cosmetic Plant"] = {
1234218,
},
["11.2 Delves - Kobolds01 - V04 - Void Bubble: Spell Visual (Hufton)"] = {
1234296,
},
["Cancel Scene 02 (DNT)"] = {
1234829,
},
["Cancel Scene 03 (DNT)"] = {
1234838,
},
["[DNT] End Run"] = {
1315703,
},
["Mesures ingénieuses"] = {
1235067,
},
["Complete Q08 (DNT)"] = {
1235051,
},
["Naval"] = {
1235081,
},
["Cancel All Scenario Auras [DNT]"] = {
1235285,
},
["[DNT] Ccsmetic Fire"] = {
1235695,
},
["Pylône éthérique"] = {
1235778,
1235835,
},
["Déploiement des défenses"] = {
1236096,
1236113,
1236114,
1236117,
},
["Tracking Quest (DNT)"] = {
1236533,
},
["Surfloraison"] = {
1237200,
},
["[DNT] Phased Souls"] = {
1237927,
},
["Captured Cultist (DNT)"] = {
1239163,
},
["Apprendre à fabriquer le jouet : Écho de Xal’atath, lame de l’Empire noir"] = {
1239110,
},
["Éruption chromatique"] = {
1239387,
},
["[DNT] In Plot"] = {
1239847,
},
["Ping Paladin (DNT)"] = {
1240039,
},
["[DNT] Is in OC Delve"] = {
1240093,
},
["Plaque d’éther"] = {
1241382,
},
["Téléportation vers un portail d’accès vacillant"] = {
1241112,
},
["[DNT] Modify Gravity"] = {
1241422,
},
["11.2 - Renown - Renown UI Unlock"] = {
1241660,
},
["12.0 Delves - DevouringHost01 - V01 - Ballista: Interact (Hufton)"] = {
1242183,
},
["12.0 Delves - DevouringHost01 - V01 - Ballista: Part 3 Interact (Hufton)"] = {
1242369,
},
["12.0 Delves - DevouringHost01 - V01 - Barricade: Part 3 Interact (Hufton)"] = {
1242370,
},
["Ping Abandon (DNT)"] = {
1242417,
},
["Ping d’Arator pour revenir des quêtes"] = {
1242544,
},
["[DNT] Reuse Me"] = {
1242624,
},
["Bénédiction : colportage de la victoire"] = {
1273359,
},
["Bénédiction : colportage de la chasse"] = {
1273360,
},
["Bénédiction : colportage du feu"] = {
1273361,
},
["Bénédiction : colportage de la guerre"] = {
1273362,
},
["Téléportation phasique"] = {
1243437,
1243438,
1243439,
1243441,
1243442,
1243444,
1243445,
1250106,
},
["[DNT] AICast - Phase-Port"] = {
1243878,
1243884,
1243886,
1243888,
1243889,
1243891,
1243895,
1243896,
},
["Kristy Test"] = {
1244185,
},
["Pipe Test Repro"] = {
1244375,
},
["[DNT] Luke Test AT Create"] = {
1244968,
},
["[DNT] Ping Blooming Corpse"] = {
1245133,
},
["Dispositif arcanique improvisé"] = {
1245134,
1283899,
1284488,
},
["Pipe Test Repro Copy 1"] = {
1245401,
},
["Pipe Test Repro Copy 2"] = {
1245403,
},
["[DNT] K'aresh Fox Noise"] = {
1245435,
},
["[DNT] Décl convo Épur Malganis – Conversation"] = {
1245533,
},
["[DNT] Décl convo Épur Malganis"] = {
1245534,
},
["Extrait de torture"] = {
1252451,
},
["Push Action Set to Mechagnome Visitor"] = {
1246311,
},
["Dream Burst - Periodic [DNT]"] = {
1246650,
},
["Thé de fleur-fantôme"] = {
1246776,
},
["Flèche déchirante"] = {
1247197,
},
["Tambour de liens renouvelés"] = {
1247625,
1247626,
1247627,
1247628,
},
["11.2 Delves - Ethereals01 - V03 - Energy Pipe: Uninteractable Script (Hufton)"] = {
1247906,
},
["[DNT] Cancel Trail 01"] = {
1248110,
},
["[DNT] Cancel Trail 02"] = {
1248202,
},
["[DNT] Cancel Trail 03"] = {
1248203,
},
["[DNT] Cancel Trail 04"] = {
1248204,
},
["Pièce porte-bonheur"] = {
1248971,
},
["[DNT] Waves On"] = {
1301745,
},
["[DNT] Cosmetic AreaTrigger"] = {
1249598,
},
["Valeera Test Add Rep"] = {
1249855,
},
["Teleport to Docks Start[DNT]"] = {
1249976,
1290057,
},
["Plein d’anguilles électriques"] = {
1250406,
},
["[DNT] Release Eel Missile"] = {
1250496,
},
["[DNT] Summon Cosmetic Eel"] = {
1250497,
},
["Ping Repeat Path (DNT)"] = {
1250649,
},
["Manger un morceau"] = {
1250723,
},
["Monnaie"] = {
1251296,
1251591,
1254073,
},
["Cancel {DNT}"] = {
1251117,
},
["Échantillons défensifs"] = {
1251344,
},
["Vision de Russula"] = {
1251679,
},
["Matrice de protection en pierre du Vide"] = {
1252022,
},
["Renvoi de tome"] = {
1252088,
},
["Ping RP (DNT)"] = {
1252113,
1269293,
1269295,
1269299,
1271670,
},
["Aspirateur biologique"] = {
1252799,
},
["Rose ricanante de Sheri"] = {
1253300,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Circle Visual"] = {
1254047,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Hide - Circle Visual"] = {
1254049,
},
["Effondrement de singularité"] = {
1254159,
},
["Ramassage de baies"] = {
1254962,
},
["Projection de flammes"] = {
1255547,
},
["Port-Vide"] = {
1255858,
},
["[DNT] Player Count Threshold 01 - Cancel"] = {
1256072,
},
["[DNT] Player Count Threshold 02 - Cancel"] = {
1256073,
},
["[DNT] Player Count Threshold 03 - Cancel"] = {
1256074,
},
["[DNT] Player Count Threshold 04 - Cancel"] = {
1256075,
},
["[DNT] Player Count Threshold 05 - Cancel"] = {
1256076,
},
["[DNT] Harbinger Conversation"] = {
1256250,
},
["[DNT] Harbinger Cover"] = {
1256251,
},
["[DNT]  About the Radiant Song Conversation"] = {
1256264,
},
["Marée de néant"] = {
1256629,
},
["[DNT] Arrival in Dornegal/Coreway Conversation"] = {
1256332,
},
["[DNT]  Post echoes of compassion/Pre-Rookery Conversation"] = {
1256343,
},
["[DNT] Post Rookery Nerubian attack conversation"] = {
1256347,
},
["[DNT] To Taelloch"] = {
1256361,
},
["[DNT] Next Move/Find the Foreman"] = {
1256362,
},
["[DNT] Highspeakers Secret/Into the Machine"] = {
1256363,
},
["[DNT] Ringing Deeps Ending"] = {
1256516,
},
["[DNT] To Mereldar"] = {
1256529,
},
["[DNT] Pre Rise of the Reckoning"] = {
1256532,
},
["[DNT] to the Weaver's lair conversation"] = {
1256536,
},
["[DNT] back to Dornegal conversation"] = {
1256541,
},
["[DNT] Ansurek 2.5d"] = {
1256659,
},
["[DNT] Ansurek Story mode conversation"] = {
1256675,
},
["[DNT] Pre Boardroom Cinematic"] = {
1256719,
},
["[DNT] Post Boardroom Cinematic"] = {
1256720,
},
["[DNT] To K'aresh Conversation"] = {
1256724,
},
["[DNT] To Reshii Ribbons Conversation"] = {
1256728,
},
["DNT - Kill Credit"] = {
1256731,
},
["[DNT] More Reshii Ribbons Conversation"] = {
1256733,
},
["[DNT] Manipulated Wastelander Conversation"] = {
1256745,
},
["[DNT] Like a Knife Through Aether Conversation"] = {
1256756,
},
["Template - Trinket - Use"] = {
1256791,
},
["Cadeau d’Aln’sharan"] = {
1256801,
},
["Ramassage de grigri"] = {
1257162,
},
["[DNT] Summon Drust Native Female"] = {
1257205,
},
["[DNT] Summon Drust Realm Monster"] = {
1257174,
1257201,
},
["[DNT] Pre Dawntower Conversation"] = {
1257594,
},
["[DNT] Post Rise of the Reckoning"] = {
1257645,
},
["[DNT] Post Into a Skittering City conversation"] = {
1257659,
},
["Housing Teleport (DNT)"] = {
1263365,
},
["Grigri récompense"] = {
1258346,
},
["[DNT] Teleport to Seeker Waiting Room"] = {
1260595,
},
["[DNT] Teleport to Tower Entrance"] = {
1260600,
},
["[DNT] Teleport to Hider Start"] = {
1260621,
},
["Babiole de régisseur"] = {
1260809,
1260815,
},
["En bateau"] = {
1261691,
},
["Ping de Léona – Dévhorreur vaincu"] = {
1261722,
},
["[DNT] Death of Hakkar Convo Trigger - Conversation"] = {
1261819,
},
["[DNT] Death of Hakkar Convo Trigger"] = {
1261820,
},
["[DNT] End Convo Trigger - Conversation"] = {
1261855,
},
["[DNT] Q05 End Convo Trigger"] = {
1261856,
},
["Kaiju Egg Visual"] = {
1261924,
},
["[DNT] WQ 12 - Completion"] = {
1261977,
},
["[DNT] Ping End Leona"] = {
1262027,
},
["Ajouter des pétales de sang au mélange"] = {
1262104,
},
["Decorating Mode (DNT)"] = {
1263381,
},
["Graine légèrement luminescente"] = {
1263648,
},
["Mystère"] = {
1263918,
},
["Cosmetic - Unicorn Bunny"] = {
1264081,
},
["Aide de Nalorakk"] = {
1264172,
1266573,
1266574,
},
["Échelle : 50-150 %"] = {
1264218,
},
["Vehicle Touchdown [DNT]"] = {
1264313,
},
["Octroi de réputation"] = {
1264371,
},
["[DNT] Chest Looted Event"] = {
1264814,
},
["Piégeage"] = {
1265545,
},
["Destruction du trou"] = {
1265978,
},
["12.0 Devourer - LLS - Q06 - Leona Returns Conversation + Scene"] = {
1266259,
},
["Skybridge Air Defense (DNT)"] = {
1266276,
1266277,
},
["Téléportation depuis la tour d’entraînement – Capture et furtivité"] = {
1266422,
},
["Téléportation vers la tour d’entraînement – Capture et furtivité"] = {
1266429,
},
["[DNT] Summon Sparring Partner"] = {
1266588,
},
["[DNT] Clear Hole 1"] = {
1266567,
},
["[DNT] Ping Past Amani"] = {
1266569,
},
["[DNT] Clear Hole 2"] = {
1266575,
},
["[DNT] Clear Hole 3"] = {
1266576,
},
["Aide d’Akil’zon"] = {
1266613,
},
["Aide de Jan’alai"] = {
1266615,
},
["[DNT] Ping Child"] = {
1266639,
},
["Œuf du Puits de soleil"] = {
1266795,
},
["Souffle de Jan’alai"] = {
1269342,
1273039,
1275803,
1306269,
},
["[DNT] Teleporting"] = {
1267156,
},
["Aura visuelle fissurée"] = {
1268951,
},
["[DNT] Ping Big Mon"] = {
1268991,
},
["[DNT] Vulpera Squad Spawner Spell"] = {
1269075,
},
["[DNT] Double Charge Generic"] = {
1269114,
},
["[DNT] Aelric Puppetshow conversation"] = {
1269941,
},
["[DNT] Ping Combat Leona"] = {
1271238,
},
["Vortex stellaire"] = {
1272603,
},
["Victuailles de la tempête du Vide"] = {
1272997,
},
["Nécessaire de fin de jeu"] = {
1272998,
},
["Mod Scale 90-110% + Illusion Cosmetic"] = {
1273079,
},
["Héritages d’Atal’Aman : carquois"] = {
1273365,
},
["Ramassage d’encens"] = {
1276079,
},
["Flambée de victoire"] = {
1276175,
},
["Flambée d’embuscade"] = {
1276176,
},
["Flambée du berserker"] = {
1276180,
},
["12.0 [DNT] OLD (JKP)"] = {
1276290,
},
["[DNT] Anu'shalla, Shadow's Guidance Unlocked"] = {
1276806,
},
["Retombées venimeuses"] = {
1277665,
1277666,
},
["(DNT) Post Arcantina TLS Event"] = {
1278760,
},
["12.1 Delves - Fungarians03 - V04 - Intro NPC: Interact Spell"] = {
1279112,
},
["[DNT] Voidling Shader"] = {
1279439,
},
["[DNT] 12.0 Prey First Four Hunts Bonus Anguish"] = {
1279779,
},
["Étincelles de fleur"] = {
1280273,
},
["[DNT] Build Hex Brazier"] = {
1280303,
},
["Déferlement toxique"] = {
1291497,
},
["[DNT] On Complete"] = {
1280920,
},
["[DNT] Ping Ambush"] = {
1281122,
},
["Téléportation vers le perchoir des Maîtres"] = {
1281818,
1281819,
},
["Housing - Area Trigger Visuals - Medium Plot"] = {
1282351,
},
["Fontaine serpentine ombreuse"] = {
1283829,
},
["Fontaine serpentine brûlante"] = {
1283830,
},
["Fontaine serpentine sanglante"] = {
1283831,
},
["[DNT] Collected one lost animal"] = {
1285004,
},
["[DNT] Remove collected one lost animal aura"] = {
1285009,
},
["Continuer"] = {
1285473,
},
["Examen terminé"] = {
1285677,
},
["Invocation de spectres"] = {
1285973,
},
["Play movie [DNT]"] = {
1286104,
1286122,
1286160,
1298000,
},
["Generator - Aqir Larva - Mature Action Set"] = {
1286245,
},
["[DNT] Ping Memory Amani"] = {
1286666,
},
["Annuler la téléportation vers un lieu sûr"] = {
1287093,
},
["[DNT] Ping Amani at Battle Start"] = {
1287169,
},
["Teleport Normal (DNT)"] = {
1287348,
1287349,
},
["Teleport Far Away (DNT)"] = {
1287352,
},
["Nom aléatoire"] = {
1287698,
},
["Spécialiste de la vente du quartier"] = {
1287729,
1287783,
},
["Jumeaux"] = {
1288046,
},
["[DNT] Diver - Fresh Start"] = {
1288215,
1288216,
1288220,
},
["[DNT] Cast spells"] = {
1288516,
1289567,
1289571,
1289578,
},
["[DNT]Fire Pyre"] = {
1289219,
},
["Barrière venimeuse"] = {
1289294,
},
["Locate Prey Cancel [DNT]"] = {
1289418,
1329160,
},
["[DNT] Aol'ggin to Tekkan - After Wave"] = {
1289525,
},
["Attrape-âme"] = {
1290327,
1290627,
1290630,
},
["[DNT] Area Visuals"] = {
1290391,
1290461,
1290465,
},
["[DNT] Void Creature Portal Pointer"] = {
1290781,
},
["Givre perçant"] = {
1297952,
},
["Collision puissante"] = {
1311871,
},
["Amas de champignons ressorts"] = {
1297800,
},
["[DNT] PushLoot + Cancel Participation Aura"] = {
1292676,
1299108,
},
["[DNT] Summon Canoe"] = {
1294113,
},
["[DNT] Item Create"] = {
1294042,
},
["DNT 12.0.5 Event - Prop Hunt - Seeking - Ability - 2 - Dispel Magic - NEW TEST Impact"] = {
1294521,
},
["[DNT] Ping Target"] = {
1294956,
},
["œil"] = {
1296968,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Missile Impact"] = {
1297113,
},
["Cate Test Damage"] = {
1297214,
},
["[DNT] Cancel Override - Infuse With Void (JTL)"] = {
1297593,
},
["Forme insolite de Dundun"] = {
1297821,
},
["Play Conversation then launch scenario [DNT]"] = {
1298002,
},
["Seamless Test (DNT)"] = {
1299126,
1299131,
},
["[DNT] Ritual Barrier Visual"] = {
1299263,
},
["[DNT] Lost Arvillo Event"] = {
1300133,
},
["Crachat énergisé"] = {
1300400,
},
["Promotion de taverne"] = {
1301172,
},
["Codex corrosif"] = {
1301269,
},
["[DNT] Corruption Aura"] = {
1301553,
},
["12.1 Curse Surge - Ritual Pole 3 Active - 1. Area Trigger Create"] = {
1301819,
},
["12.1 Curse Surge - Ritual Pole 2 Active - 1. Area Trigger Create"] = {
1301822,
},
["12.1 Curse Surge - Ritual Pole 1 Active - 1. Area Trigger Create"] = {
1301826,
},
["[DNT] Generic - Cosmic - Void Cosmic Shield"] = {
1303073,
1303074,
},
["[DNT] Test Transfer 02"] = {
1303464,
},
["[DNT] Test Transfer 03"] = {
1303465,
},
["[DNT] Void Cosmic Shield"] = {
1303888,
},
["Leave Vehicle - Teleport - Cancel Aura [DNT]"] = {
1304728,
1318543,
},
["Ensemble : armure du belliciste venimeux en étoffe"] = {
1305268,
},
["Ensemble : armure du belliciste venimeux en cuir"] = {
1305269,
},
["Ensemble : cotte de mailles du belliciste venimeux"] = {
1305270,
},
["Ensemble : armure de plaques du belliciste venimeux"] = {
1305271,
},
["Portée de l’échelle"] = {
1306263,
},
["Amulette de Naj’kula"] = {
1306656,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 01 Complete"] = {
1308417,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 02 Complete"] = {
1308421,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 03 Complete"] = {
1308422,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 04 Complete"] = {
1308423,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 05 Complete"] = {
1308424,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 06 Complete"] = {
1308425,
},
["Malédiction !"] = {
1308503,
},
["Froid revigorant"] = {
1308624,
},
["Taille de géant – 300 %"] = {
1308642,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Character - Final Boss Kill"] = {
1309365,
},
["Annulation des scènes"] = {
1310351,
},
["[DNT] Cancel Jeytha Aura"] = {
1310537,
1310538,
1310539,
1310540,
1310541,
1310542,
},
["Flanquer"] = {
1311848,
1311849,
},
["[DNT] Shared Entrance Tooltip - Normal"] = {
1315274,
},
["[DNT] Kindo Fanfare"] = {
1315424,
},
["[DNT] Periodic Eye Spawn"] = {
1315762,
},
["[DNT] Abandon Vehicle and Teleport (AOC)"] = {
1316300,
},
["[DNT] Clear Interact Blocker"] = {
1316320,
},
["[DNT] 12.1.5 Labyrinth - (1) Door - Final Boss Room - Chamber Counter - Visual - 1)"] = {
1316867,
},
["[DNT] 12.1.5 Labyrinth - (2) Door - Final Boss Room - Chamber Counter - Visual - 2)"] = {
1316882,
},
["[DNT] 12.1.5 Labyrinth - (3) Door - Final Boss Room - Chamber Counter - Visual - 3)"] = {
1316883,
},
["[DNT] 12.1.5 Labyrinth - (4) Door - Final Boss Room - Chamber Counter - Visual - 4)"] = {
1316884,
},
["[DNT] 12.1.5 Labyrinth - (5) Door - Final Boss Room - Chamber Counter - Visual - 5)"] = {
1316885,
},
["[DNT] 12.1.5 Labyrinth - (6) Door - Final Boss Room - Chamber Counter - Visual - 6)"] = {
1316886,
},
["[DNT] 12.1.5 Labyrinth - (7) Door - Final Boss Room - Chamber Counter - Visual - 7)"] = {
1316887,
},
["[DNT] 12.1.5 Labyrinth - (8) Door - Final Boss Room - Chamber Counter - Visual - 8)"] = {
1316888,
},
["[DNT] 12.1.5 Labyrinth - (9) Door - Final Boss Room - Chamber Counter - Visual - 9)"] = {
1316889,
},
["[DNT] Shared Entrance Tooltip - Veteran"] = {
1320663,
1320664,
1320665,
},
["[DNT] 12.1.5 Labyrinth - Door - Area Trigger - Dummy - ZGS"] = {
1322161,
},
["12.1.5 Kithix - Campaign - Epilogue - Lor'themar Zul'jarra Convo (AS)"] = {
1301309,
},
["12.1.5 Kithix - Campaign - Epilogue - What the World Sees - Turn In (AS)"] = {
1302513,
},
["[DNT] Golly Chest Ride Vehicle"] = {
1315365,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
