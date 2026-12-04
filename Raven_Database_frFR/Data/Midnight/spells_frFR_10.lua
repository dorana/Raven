local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "frFR" then return end

local spells = {
["Seconde moitié - Sillage olfactif"] = {
215080,
},
["Charge de leurre"] = {
215082,
},
["Bond d’évitement"] = {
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
["Porter une biche"] = {
215087,
},
["Manger un cuissot de viande"] = {
215088,
},
["Conducteur de destinée"] = {
215090,
215157,
},
["Vertèbres de Naj’entus"] = {
215096,
227201,
227203,
},
["Téléportation : sortie du caveau d’Alodi"] = {
215097,
},
["Lancer de javelot"] = {
215106,
311792,
317875,
317876,
319411,
319924,
324309,
351082,
351185,
364955,
373924,
1271948,
1277104,
1277108,
},
["Quête terminée : le fardeau du marchevallon"] = {
215108,
},
["Les Régicides"] = {
215112,
215113,
215114,
215115,
},
["Champion : ombre d’Akama"] = {
215116,
},
["Championne : matrone Maléficiae"] = {
215117,
},
["Gelée coagulante"] = {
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
["Vent gangrené"] = {
215125,
215142,
},
["Régurgitation fétide"] = {
215127,
224437,
},
["Champion : Altruis le Souffrant"] = {
215129,
},
["Champion : Kayn Solfurie"] = {
215133,
},
["[DNT]Holding Pearl"] = {
215135,
},
["Donner du sable fin"] = {
215136,
},
["Championne : Asha Chantecorbeau"] = {
215138,
},
["Long Channel"] = {
215141,
},
["Voyage vers la Nouvelle-Dalaran"] = {
215144,
},
["Cosmetic - Kneel and Read"] = {
215145,
},
["Stabilisation"] = {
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
1234024,
1264339,
1264425,
1264462,
1264463,
1264464,
},
["Championne : Kor’vas Roncesang"] = {
215148,
},
["Regard acéré de Raddon"] = {
215149,
},
["Boire assis"] = {
215150,
},
["Sujet : Milhouse Tempête-de-Mana"] = {
215152,
},
["Arrivée au Hub avec la graine"] = {
215153,
},
["Appât tellurique"] = {
215154,
},
["Lancer de Murloc"] = {
215156,
215161,
295723,
388563,
388572,
},
["Hippogriffe oublié depuis longtemps"] = {
215159,
},
["Sujet : élémentaire des Arcanes"] = {
215164,
},
["Frappé par un morceau"] = {
215166,
},
["Flaque de sang de morceau de viande"] = {
215167,
},
["Sujet : Ravandwyr"] = {
215168,
},
["Sujet : Esara Verrix"] = {
215171,
},
["Vigueur du dieu du tonnerre"] = {
215176,
},
["Jeremy's Test Decal"] = {
215180,
},
["Flammes de la fosse"] = {
215183,
},
["Jeté de lance"] = {
215185,
215187,
259603,
259608,
259609,
},
["Gurglrgmrgl !"] = {
215186,
223412,
},
["Rune d’invocation"] = {
215189,
},
["Gut Fish - Visual"] = {
215190,
},
["Gemme étrange"] = {
215193,
227164,
},
["Toile phasée"] = {
215196,
215197,
215198,
},
["Parchemin de rune de givre"] = {
215199,
215208,
},
["Contretemps"] = {
215204,
},
["Collecte d’eau arcanique"] = {
215207,
},
["Dernier souffle d’Anund"] = {
215209,
215210,
},
["Soignez-moi"] = {
215211,
255806,
369407,
},
["Durabilité démoniaque"] = {
215223,
},
["Caisse d’armes d’azur"] = {
215229,
},
["Fureur cauchemardesque"] = {
215233,
215234,
},
["Explosion de chavirement"] = {
215236,
},
["Chavirement"] = {
215237,
215283,
231200,
},
["Corvée de nettoyage"] = {
215238,
},
["Parchemin de rune de brûlure"] = {
215239,
215240,
},
["Kill Credit: Blacksmith Kyriel"] = {
215242,
},
["Speak to NPC"] = {
215243,
},
["Parchemin de rune tellurique"] = {
215244,
215246,
215249,
},
["Balayeur automatique"] = {
215245,
215252,
},
["Voile du Naglfar"] = {
215247,
215248,
},
["Séduction de mère Shahraz"] = {
215250,
236523,
},
["Échelle : -40%"] = {
215251,
},
["Annulation de Vision spectrale"] = {
215254,
},
["Confrontation at the Black Temple: Step 01 Completed Conversation - Part 2"] = {
215255,
},
["Apport de Lumière…"] = {
215258,
},
["Confrontation at the Black Temple: Teleport Visual"] = {
215261,
},
["Échos fragiles"] = {
215266,
225281,
225292,
225294,
225297,
225298,
225366,
429020,
},
["Écho fragile"] = {
215267,
215270,
},
["Suite de quêtes de la région déjà obtenue"] = {
215269,
},
["Incinération de diablotin"] = {
215273,
},
["Lunette"] = {
215274,
},
["Déchirure du chaos"] = {
215276,
219117,
394243,
},
["Indice donné"] = {
215281,
},
["Incantation IA - Tome interdit"] = {
215295,
},
["Revanche en cage"] = {
215299,
215321,
},
["Orbe de divination"] = {
215301,
},
["Annuler l’aura de Tome interdit"] = {
215304,
},
["Boost 2.0 - Creatre - Pyroblast Caster - Spawn Actions"] = {
215305,
},
["Fouet de souffrance"] = {
215306,
},
["Incantation IA - Huile du Brasier infernal"] = {
215308,
},
["Application"] = {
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
["Huile du Brasier infernal"] = {
215310,
},
["Croissance abondante"] = {
215312,
223518,
223603,
280551,
},
["Sens du combat"] = {
215313,
},
["Ruée d’air"] = {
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
["Caisse anodine"] = {
215329,
},
["Coordination"] = {
215333,
},
["Toucher du Néant"] = {
215334,
254066,
},
["Lance menaçante"] = {
215337,
215342,
215346,
},
["Incantation IA - Lance vrykule"] = {
215339,
},
["Confrontation at the Black Temple: Eye Beam [Female]"] = {
215343,
},
["Confrontation at the Black Temple: Caught Visual"] = {
215344,
},
["Invocation d’un hippogriffe oublié depuis longtemps"] = {
215345,
},
["Coups foudroyants"] = {
215348,
215349,
},
["Incantation IA - Assiette de restes"] = {
215356,
},
["Dissipation de barrière"] = {
215359,
230934,
426061,
426063,
426064,
426066,
428943,
429491,
},
["Invocation d’ossements"] = {
215363,
},
["Griffe carpienne"] = {
215364,
},
["Puissance de Taurson"] = {
215366,
215367,
},
["Demonic Improvements: Loramus' Story Conversation"] = {
215368,
},
["Malheur de flétri"] = {
215369,
},
["K.-O. !"] = {
215373,
},
["La pitance de la gueule"] = {
215377,
},
["Armes des éléments"] = {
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
["Cercle d’invocation"] = {
215388,
1223633,
},
["Invocation de Than"] = {
215389,
},
["Invocation d’Estynna"] = {
215392,
},
["Fragment d’âme inférieur"] = {
215393,
},
["Torgnole de pierre"] = {
215394,
},
["Heurt ahurissant"] = {
215395,
357862,
},
["Maître pisteur"] = {
215403,
},
["Rugissement des esprits"] = {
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
["Confrontation au Temple noir : téléportation au scénario du Temple noir - version de Kayn"] = {
215411,
},
["Début de l’enchantement"] = {
215417,
},
["Confrontation au Temple noir : invocation de l’ombre d’Akama"] = {
215422,
},
["Boost 2.0 [Priest|Disc] - Advanced Combat B - Watcher"] = {
215423,
},
["Boost 2.0 [Priest|Disc] - Advanced Combat A - Watcher"] = {
215424,
},
["Invocation de Garona"] = {
215426,
},
["Cyclogenèse"] = {
215431,
215434,
},
["Veille de la sentinelle"] = {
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
["Venin nécrotique"] = {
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
["Souffle de cristal"] = {
215450,
309420,
},
["Sujet : Yvelyn"] = {
215453,
},
["Invocation d’un verre de vin de mana"] = {
215462,
},
["Suramar - Scène d’introduction de la ville de Ly’leth - JSB"] = {
215465,
},
["Projection des ombres"] = {
215466,
215471,
215475,
234217,
234283,
234529,
234875,
},
["Effondrement d’ombre"] = {
215467,
215476,
405939,
},
["Intro d’arrivée à Suramar"] = {
215470,
},
["Définir le crédit de quête pour Frissébène"] = {
215477,
},
["Invocation de Vérène"] = {
215481,
},
["Incantation IA - brasero de la Société empyréenne"] = {
215483,
},
["Puits d’esprit"] = {
215484,
},
["Vaisseau de la Légion"] = {
215486,
225710,
226225,
235074,
241214,
},
["Frappe cornue"] = {
215488,
},
["Ensemble : armure de plaques du gladiateur brutal"] = {
215490,
238953,
},
["Visage fantomatique"] = {
215491,
},
["Rupture violente"] = {
215503,
},
["Tenez bon"] = {
215504,
},
["Invocation de jeune araignée grouillante"] = {
215505,
215507,
215508,
},
["Plumes dentelées"] = {
215506,
},
["Incantation IA - beignet de la retraite de Vargoth"] = {
215522,
},
["Incantation IA - boule de cristal de la retraite de Vargoth"] = {
215524,
},
["Incantation IA - parchemin de la retraite de Vargoth"] = {
215526,
},
["Incantation IA - journal de la retraite de Vargoth"] = {
215529,
},
["Disparition de Phin"] = {
215531,
},
["Invocation de Phin"] = {
215532,
},
["Visuel de givre"] = {
215533,
},
["Armement de combattant de Draenor"] = {
215536,
},
["Trauma"] = {
215537,
215538,
},
["Définir le crédit de quête pour les mages hors Givre"] = {
215539,
},
["Aura : suppression de Kalec"] = {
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
["Tombaile ouvragée"] = {
215545,
},
["Protect Lyana: Participation Aura"] = {
215548,
},
["Kill Credit: Protect Lyana"] = {
215549,
},
["Ignoble attrait"] = {
215552,
},
["Fin de l’évènement"] = {
215554,
},
["Ralezan"] = {
215558,
},
["Enchaînement d’ombre"] = {
215559,
224970,
224972,
224973,
265372,
1267225,
1267227,
1268873,
},
["Chouette pygmée"] = {
215560,
},
["Caisse d’armes d’azur enchantées"] = {
215561,
},
["Ping d’Arthas"] = {
215563,
},
["Fermez, fermez la cage aux oiseaux"] = {
215564,
},
["Fausse tribune du Néant"] = {
215565,
233573,
},
["Rage intérieure"] = {
215573,
},
["Send Event: Wave 1"] = {
215575,
},
["Marche-brume"] = {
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
["Œufs vibrant - cosmétique"] = {
215581,
},
["Malace in Vrykul Land: Alliance - Unlearned Taxi Dalaran --> Valdisdall"] = {
215595,
},
["Malace in Vrykul Land: Horde - Unlearned Taxi Dalaran --> Valdisdall"] = {
215597,
},
["Enchantement sacré"] = {
215598,
215601,
},
["Illusion : aucune"] = {
215600,
},
["Visuel de chauve-souris fantôme"] = {
215605,
},
["Legion Expansion Started Tracking Quest"] = {
215608,
},
["Claque-queue"] = {
215618,
228786,
228787,
307971,
307974,
315872,
},
["Brasero fantomatique"] = {
215620,
},
["Attiser le feu"] = {
215625,
},
["Os bouillis"] = {
215633,
215708,
220288,
},
["Visuel d’empalement"] = {
215635,
},
["Kill Credit: Close Legion Portal"] = {
215642,
},
["Invocation d’un garde (combat)"] = {
215651,
},
["Bouclier de vertu"] = {
215652,
217824,
},
["Vengeance du justicier"] = {
215661,
408394,
},
["Sort leurre d’invocation d’élémentaire instable"] = {
215665,
},
["Préchargement de la phase personnelle d’intro de Suramar"] = {
215671,
},
["Création d’envoi - Soldats - Démoniste - Diablotin - Essaim de diablotins sauvages"] = {
215673,
},
["Formation de soldats - Démoniste - Diablotin - Essaim de diablotins sauvages"] = {
215674,
},
["Abandon de quête : Une traînée d’échos"] = {
215675,
},
["Sécrétion bourbeuse"] = {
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
["Entrer dans le fort Pourpre"] = {
215687,
},
["Invocation d’un élémentaire instable"] = {
215691,
},
["Entaille navale"] = {
215697,
},
["Caché"] = {
215703,
270504,
311989,
316903,
326945,
335793,
343082,
343084,
355461,
362956,
},
["Kill Credit: Archmage Khadgar"] = {
215704,
},
["Éruption de lave - cosmétique"] = {
215716,
},
["Création d’envoi - Soldats - Démoniste - Garde-courroux gangrenés"] = {
215718,
},
["Formation de soldats - Démoniste - Garde-courroux gangrenés"] = {
215719,
},
["Lacération ventrale"] = {
215721,
},
["Elinna Walking Conversation"] = {
215722,
},
["Piège d’ombre"] = {
215724,
215727,
215732,
282584,
},
["Offrande d’Uther (worgens)"] = {
215726,
},
["Offrande d’Uther (pandarens)"] = {
215728,
},
["S’agenouiller avec un arc"] = {
215731,
330303,
},
["Scène : fin de Tombelune"] = {
215733,
},
["Offrande de Grom (gobelins)"] = {
215734,
},
["Offrande de Grom (pandarens)"] = {
215735,
},
["Yeux gangrenés"] = {
215737,
231985,
233560,
233677,
236261,
},
["Création d’amplificateur arcanique"] = {
215740,
},
["Hurlement angoissé"] = {
215742,
},
["Révélation de démon"] = {
215743,
},
["Affûtage d’épée"] = {
215744,
},
["Rejeton de Serpentrix"] = {
215745,
215750,
358859,
},
["Cri déconcertant"] = {
215746,
},
["Mutation démoniaque"] = {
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
["Siphonne"] = {
215749,
219647,
239477,
},
["Agenceur de particules"] = {
215751,
},
["Tir incapacitant"] = {
215755,
215756,
},
["Petey"] = {
215757,
},
["Bombe pétaradante"] = {
215759,
},
["Implosion gangrenée"] = {
215762,
},
["Sous-sort 02 d’Implosion gangrenée"] = {
215764,
},
["Flamécaille"] = {
215766,
215767,
},
["Torrent de lumière"] = {
215768,
355851,
356084,
},
["Strange Bedfellows: Spawn Lochaber Spacer Aura & Malace Met Kill Credit"] = {
215770,
},
["Aura : Vargoth secouru"] = {
215772,
},
["Téléportation vers le domaine des chasseurs de démons"] = {
215782,
232170,
},
["Téléportation vers le domaine des chevaliers de la mort"] = {
215783,
},
["Téléportation vers le domaine des druides"] = {
215784,
},
["Téléportation vers le domaine des chasseurs"] = {
215786,
},
["Téléportation vers le domaine des mages"] = {
215787,
},
["Téléportation vers le domaine des moines"] = {
215788,
},
["Téléportation vers le domaine des paladins"] = {
215789,
235568,
},
["Téléportation vers le domaine des prêtres"] = {
215790,
},
["Téléportation vers le domaine des voleurs"] = {
215791,
},
["Téléportation au Cœur d’Azeroth"] = {
215792,
},
["Téléportation vers le domaine des démonistes"] = {
215793,
},
["Téléportation vers le domaine des guerriers"] = {
215794,
},
["Courroux-de-Lumière"] = {
215795,
1256367,
1256368,
1256369,
1256370,
1256371,
},
["Terrible souffle"] = {
215796,
},
["Étreinte d’ours"] = {
215799,
},
["Diablotin"] = {
215809,
215812,
215814,
},
["Garde-courroux gangrené"] = {
215827,
215828,
215829,
},
["Acolyte de la Moisson noire"] = {
215832,
215833,
215834,
},
["Définir le crédit de la quête La fin de la saga"] = {
215838,
},
["Annuler aura"] = {
215839,
217871,
218616,
219421,
220010,
221727,
221861,
226784,
228755,
228757,
229006,
229730,
230956,
231639,
232206,
232814,
233108,
233345,
233852,
233964,
235057,
237629,
243156,
244118,
247286,
247404,
248215,
253858,
254217,
254518,
254740,
254957,
255959,
256023,
256169,
259345,
260484,
260558,
275035,
277759,
305013,
311923,
316589,
317287,
322361,
322524,
325150,
325659,
360348,
367900,
382213,
391253,
396438,
1231769,
1259611,
},
["Malédiction mentale"] = {
215840,
},
["Invocation de familiers gangrenés"] = {
215842,
},
["Zone Support - All Zones / Building Activation Manager"] = {
215843,
},
["Familier gangrené"] = {
215844,
215847,
},
["Spores dispersées"] = {
215845,
},
["Sac des six âmes"] = {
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
["Annuler Chevaucher Vethir"] = {
215851,
},
["Cherche-Vérité"] = {
215854,
215903,
215907,
215951,
227259,
},
["Caméra (cosmétique)"] = {
215855,
},
["Terre brûlante"] = {
215856,
215860,
215872,
215876,
},
["Traque des ombres"] = {
215861,
215873,
215883,
436950,
436996,
},
["Evènement : joueur - Vargoth"] = {
215862,
},
["Aura: Vargoth Ping Player"] = {
215863,
},
["Marées hautes"] = {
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
["Déclencheur périodique"] = {
215877,
216536,
217479,
217510,
217675,
217872,
223407,
223455,
224455,
225255,
262011,
262079,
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
["Éruption gangrenée - cosmétique"] = {
215882,
},
["Matriarche des diablotins - Formation - Diablotin aléatoire"] = {
215892,
},
["Feindre la mort permanent (brûlé v2)"] = {
215899,
},
["Énergie volatile"] = {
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
["Explosion d’orbe gangrené"] = {
215905,
},
["Pierre de soins d’Irâme"] = {
215909,
},
["Baguette de Khadgar v2"] = {
215910,
},
["Longévité terrible"] = {
215911,
},
["Écho révélateur"] = {
215912,
},
["Conversation - Vethir Flavor"] = {
215914,
},
["Bottes d’efficacité"] = {
215915,
},
["Tenue de pirate d’urgence"] = {
215916,
},
["Déclencheur de zone de Garde-Vérité"] = {
215919,
227258,
364956,
},
["Nova gardienne"] = {
215921,
},
["Voir Orik Cœur-Vrai"] = {
215922,
215924,
},
["Voir Travard"] = {
215926,
215927,
},
["Charge vorace"] = {
215928,
215931,
266935,
304204,
304206,
316951,
316952,
318370,
318371,
467105,
467106,
},
["Explosion de glisseuse"] = {
215929,
},
["Voir Efrina"] = {
215930,
215932,
},
["Voir Tahu"] = {
215933,
215934,
},
["Livre d’insultes légèrement mâchouillé"] = {
215935,
},
["Alanguir l’âme"] = {
215936,
215938,
215940,
304164,
},
["Etincelle de baguette"] = {
215937,
},
["Cosmétique - Lueur sacrée"] = {
215939,
},
["Pustule infectieuse"] = {
215943,
215945,
215946,
215950,
},
["Aura de gardien d’étincelle de baguette"] = {
215947,
},
["Invocation : étincelle de baguette 1"] = {
215948,
},
["Invocation : étincelle de baguette 2"] = {
215953,
},
["Invocation : étincelle de baguette 3"] = {
215954,
},
["Voie du Valarjar"] = {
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
["Curiosité de Xavier"] = {
215957,
},
["Double rayon"] = {
215961,
},
["Extasié"] = {
215966,
234268,
},
["Boost 2.0 [Mage|Frost] - Frost Nova Refunder"] = {
215968,
},
["Explosion sanglante violente"] = {
215971,
215975,
},
["Cauchemar putride"] = {
215973,
215988,
465266,
466079,
},
["Déclencheur de zone de Selia"] = {
215981,
},
["Esprit du rédempteur"] = {
215982,
217941,
},
["Déclencheur de zone de Quin’el"] = {
215983,
},
["Déclencheur de zone de Coura"] = {
215984,
},
["Aucune apparition de braises"] = {
215991,
},
["Piqûre de mana"] = {
215993,
235984,
235992,
},
["Transformation en flétri"] = {
215994,
},
["Regard d’Odyn"] = {
215997,
},
["_JKL - Aciton Set Focus Bug"] = {
215998,
},
["Corruption du chaos"] = {
216009,
},
["Invocation : étincelle de baguette 4"] = {
216017,
},
["Tenue de papa murloc"] = {
216018,
},
["Tenue de maman murloc"] = {
216021,
},
["Rayon d’Orbyth"] = {
216022,
},
["Barrière sacrée"] = {
216023,
249365,
260585,
262248,
279035,
281780,
369031,
400608,
427468,
427474,
428691,
441897,
},
["Blessure instable"] = {
216024,
},
["Zone de Néant"] = {
216026,
216027,
465283,
465284,
},
["Poursuite rapide"] = {
216028,
418986,
},
["Portail vers le pic de la Sérénité"] = {
216029,
312010,
},
["Champion : Belath Aubelame"] = {
216031,
},
["Aura d’objet"] = {
216042,
230167,
},
["Flamme de l’effroi"] = {
216043,
},
["Cri des tourmentés"] = {
216044,
},
["Ensemble : cotte de mailles de la Croisade écarlate"] = {
216045,
},
["Ensemble : armure d’écailles de la Croisade écarlate"] = {
216046,
},
["Invocation de Guviena"] = {
216056,
216057,
},
["Persévérance du martyr d’ébène"] = {
216059,
},
["Invocation de l’archimage Vargoth"] = {
216060,
},
["Ombre du pisteur"] = {
216066,
216068,
216069,
216070,
216091,
216103,
},
["Rage fracassante"] = {
216072,
216073,
},
["Afflux de brume"] = {
216074,
},
["Définir le crédit de la quête Sur les traces du frère"] = {
216077,
},
["Marqueur de zone de départ (A)"] = {
216078,
},
["Marqueur de zone de départ (H)"] = {
216079,
},
["L’archimage Vargoth est proche"] = {
216080,
},
["Ecureuil-bombe mécanique"] = {
216085,
216092,
216093,
},
["Heurtoir déchaîné"] = {
216088,
},
["Ritssyn Hargneflamme"] = {
216089,
},
["Ecureuil à la noix !"] = {
216099,
},
["Explosion incontrôlée"] = {
216110,
216111,
},
["Dégager la zone"] = {
216112,
},
["Phin Ping - Bad Pile"] = {
216119,
},
["Invocation de la Lumière"] = {
216122,
},
["Frisson mortel"] = {
216123,
216155,
216177,
269973,
},
["Corruption du sang"] = {
216128,
252595,
252600,
253579,
255045,
255446,
255705,
257320,
262987,
277048,
454007,
1248785,
},
["Croc corrompu"] = {
216129,
},
["Invocation de tentacule oculaire sclérosé"] = {
216131,
216132,
},
["Pisteur éthéré"] = {
216133,
},
["Hargneflamme"] = {
216139,
},
["Danse des plumes"] = {
216142,
216198,
216205,
},
["Distorsion infinie"] = {
216146,
},
["Nature embrasée"] = {
216152,
216159,
},
["Jumelles érédars"] = {
216153,
216156,
216162,
},
["Invocation d’une jumelle érédar"] = {
216154,
},
["Dame Sacrocingle"] = {
216157,
},
["Grande démoniste Alythess"] = {
216160,
},
["Téléportation vers le terrain d’Oculus"] = {
216163,
},
["Heurtoir gangrâme"] = {
216164,
},
["Aura : pierre d’âme sacrenuit utilisable"] = {
216166,
},
["Vérification d’invisibilité"] = {
216171,
},
["Frappes magistrales"] = {
216172,
},
["Invocation de véhicule de secours gangroptère"] = {
216174,
225306,
},
["Révélation de Su Hee"] = {
216179,
},
["Rupture d’énergie"] = {
216184,
216185,
216186,
},
["Invocation de cristaux vibrants"] = {
216193,
},
["Consacrer"] = {
216200,
216220,
216221,
233903,
236730,
236731,
236732,
},
["Trait d’âme d’ombre"] = {
216210,
},
["Conversation - Vydhar Flavor"] = {
216211,
},
["Vol vers le pavillon du Traqueur"] = {
216213,
216216,
},
["Focalisateur de rituel"] = {
216215,
216223,
216226,
216529,
216530,
216534,
346447,
},
["Opiniâtreté flamboyante"] = {
216227,
},
["Sigil de puissance"] = {
216228,
216229,
},
["Patron : Masque peau-de-guerre (rang 2)"] = {
216231,
},
["Patron : Gants peau-de-guerre (rang 2)"] = {
216232,
},
["Patron : Pantalon peau-de-guerre (rang 2)"] = {
216233,
},
["Patron : Poignes de ligebataille (rang 2)"] = {
216234,
},
["Patron : Heaume de guerre de ligebataille (rang 2)"] = {
216235,
},
["Patron : Jambières de ligebataille (rang 2)"] = {
216236,
},
["Éclair cristallin"] = {
216243,
},
["Puissance cristalline"] = {
216248,
216252,
},
["Lié par les flammes"] = {
216256,
216257,
221429,
221430,
},
["Piste du client"] = {
216258,
221806,
344517,
},
["Contemplation profonde"] = {
216268,
},
["Aura de concession"] = {
216269,
},
["Entailles sauvages"] = {
216273,
390864,
},
["Des morts comme s’il en pleuvait"] = {
216274,
},
["Conversation: Champion Kira"] = {
216275,
},
["Vision restreinte"] = {
216277,
216289,
},
["Transir jusqu’aux os"] = {
216291,
216294,
},
["Jusqu’à la fin"] = {
216293,
},
["Explosion givrée"] = {
216296,
216304,
},
["Invocation de Gravier"] = {
216297,
},
["Invocation d’Éclat"] = {
216298,
},
["Ruée d’essence"] = {
216303,
},
["Pierre d’âme sacrenuit"] = {
216307,
},
["Main-d’Argent"] = {
216318,
},
["Croisé vengeur"] = {
216331,
216371,
281465,
394088,
},
["Ragoût de pommes de terre"] = {
216333,
216334,
},
["Legion Invasion Spawn Cosmetic"] = {
216335,
},
["Réinitialisation de la quête"] = {
216336,
241751,
},
["Représailles de la nature"] = {
216340,
},
["Gravure runique"] = {
216341,
268207,
268210,
288097,
469379,
},
["Signe astrologique : dragon"] = {
216344,
},
["Signe astrologique : chasseur"] = {
216345,
},
["Plat de côtelettes"] = {
216347,
216354,
},
["Bombardement arcanique"] = {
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
["Né des eaux"] = {
216355,
},
["Leave for Broken Shore Client Scene"] = {
216356,
},
["Gravure de rune"] = {
216357,
216358,
},
["Ignescence croissante"] = {
216359,
216369,
},
["Régulateur d’excédent de PV - Mythique"] = {
216362,
},
["Maintien de l’invocation : Phin"] = {
216364,
},
["Explosion de baliste"] = {
216365,
},
["Résurgence de la terre"] = {
216366,
},
["Longe éternelle (périodique)"] = {
216370,
},
["Lanceur de La bataille de l’Exodar"] = {
216378,
220513,
},
["Kathra'natir Cosmetic Beam"] = {
216381,
},
["Transport de deux tonneaux"] = {
216397,
217943,
},
["Rune purifiée"] = {
216403,
216404,
251665,
251666,
},
["Violation infecte"] = {
216408,
},
["Purge de l’ombre"] = {
216409,
},
["Misère"] = {
216412,
238558,
243961,
356024,
360864,
362189,
362190,
},
["Bannissement des Arcanes"] = {
216414,
},
["Conversation: Yalia Yells"] = {
216415,
},
["Barre de sorts de prêtre Discipline"] = {
216416,
},
["Imprégnation de la Lumière"] = {
216418,
},
["Barre de sorts de prêtre Sacré"] = {
216419,
},
["Détonation de feu"] = {
216427,
216428,
216429,
},
["« Troisième souffle »"] = {
216431,
},
["Poing de glace"] = {
216432,
},
["Transport de tonneau : bras droit"] = {
216439,
},
["Transport de tonneau : bras gauche"] = {
216440,
},
["Invocation d’Eitrigg"] = {
216443,
269222,
277385,
277386,
305920,
},
["Main du jugement"] = {
216444,
},
["Annulation de l’aura d’Eitrigg"] = {
216447,
},
["Rapide comme l’éclair : à la poursuite du diablotin sournois"] = {
216454,
},
["Bulle saumâtre"] = {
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
["Instabilité des éclats"] = {
216457,
1260264,
1260269,
},
["Apparition d’âme tourmentée"] = {
216459,
},
["Pêcheur de Terradiance"] = {
216461,
216487,
216489,
216490,
216491,
216492,
},
["Scission d’éclat"] = {
216466,
},
["Tombe la neige"] = {
216467,
375391,
},
["Potion d’eau salée"] = {
216468,
},
["Emote - mains jointes"] = {
216469,
},
["Conversation: Emmarel End Speech"] = {
216477,
218560,
},
["Choc d’énergie"] = {
216478,
216485,
216495,
216498,
},
["Serment"] = {
216483,
216502,
},
["Invocation de Dalton"] = {
216497,
},
["Vide infini"] = {
216501,
278442,
278473,
278477,
317627,
317630,
317631,
317634,
317699,
},
["Annulation de l’aura de Dalton"] = {
216503,
},
["Vague écrasante"] = {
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
["Pari de la flamme noire"] = {
216506,
216509,
216992,
216995,
217000,
217006,
},
["Fortune céleste"] = {
216519,
216521,
},
["Test visuel : crâne de démonologie"] = {
216524,
},
["La dernière offre : invocation de Kil’jaeden"] = {
216525,
},
["Lunettes Synthébière XL"] = {
216526,
},
["La dernière offre : invocation de portail"] = {
216532,
},
["La dernière offre : runes de portail"] = {
216533,
},
["Generic - Earthquake Camera Shake - 4 sec - Only Seen By Caster"] = {
216537,
},
["Cosmetic - Demonic Circle - Teleport Visual [Spawn]"] = {
216540,
},
["Ensemble : armure de plaques du gladiateur belliqueux"] = {
216541,
216542,
},
["Ensemble : armure du gladiateur belliqueux en plaques d’effroi"] = {
216543,
216544,
},
["Ensemble : armure du gladiateur belliqueux en écailles"] = {
216545,
216546,
},
["Ensemble : armure du gladiateur belliqueux en mailles annelées"] = {
216547,
216548,
},
["Ensemble : cotte d’anneaux du gladiateur belliqueux"] = {
216549,
216550,
},
["Ensemble : armure du gladiateur belliqueux en peau de dragon"] = {
216551,
216552,
},
["Ensemble : armure du gladiateur belliqueux en peau-de-fer"] = {
216553,
216554,
},
["Ensemble : armure du gladiateur belliqueux en cuir"] = {
216555,
216556,
},
["Ensemble : armure du gladiateur belliqueux en soie"] = {
216557,
216558,
},
["Ensemble : armure du gladiateur belliqueux en satin"] = {
216559,
216560,
},
["Ensemble : armure du gladiateur belliqueux en tisse-gangrène"] = {
216561,
216562,
},
["Cosmetic - Demonic Circle - Teleport Visual"] = {
216563,
},
["Ensemble : cotte d’anneaux du combattant primordial"] = {
216565,
216566,
},
["Ensemble : armure du combattant primordial en peau de dragon"] = {
216567,
216568,
},
["Ensemble : armure du combattant primordial en plaques d’effroi"] = {
216569,
216570,
},
["Ensemble : armure du combattant primordial en tisse-gangrène"] = {
216571,
216572,
},
["Ensemble : armure du combattant primordial en peau-de-fer"] = {
216573,
216574,
},
["Ensemble : armure du combattant primordial en cuir"] = {
216575,
216576,
},
["Ensemble : armure de plaques du combattant primordial"] = {
216577,
216578,
},
["Ensemble : armure du combattant primordial en mailles annelées"] = {
216579,
216580,
},
["Ensemble : armure du combattant primordial en satin"] = {
216581,
216582,
},
["Ensemble : armure du combattant primordial en écailles"] = {
216583,
216584,
},
["Ensemble : armure du combattant primordial en soie"] = {
216585,
216586,
},
["Ensemble : cotte d’anneaux du gladiateur primordial"] = {
216587,
216588,
},
["Ensemble : armure du gladiateur primordial en peau de dragon"] = {
216589,
216590,
},
["Ensemble : armure du gladiateur primordial en plaques d’effroi"] = {
216591,
216592,
},
["Ensemble : armure du gladiateur primordial en tisse-gangrène"] = {
216593,
216594,
},
["Ensemble : armure du gladiateur primordial en peau-de-fer"] = {
216595,
216596,
},
["Ensemble : armure du gladiateur primordial en cuir"] = {
216597,
216598,
},
["Ensemble : armure de plaques du gladiateur primordial"] = {
216599,
216600,
},
["Ensemble : armure du gladiateur primordial en mailles annelées"] = {
216601,
216602,
},
["Ensemble : armure du gladiateur primordial en satin"] = {
216603,
216604,
},
["Ensemble : armure du gladiateur primordial en écailles"] = {
216605,
216606,
},
["Ensemble : armure du gladiateur primordial en soie"] = {
216607,
216608,
},
["Des visiteurs inattendus : Caria et Varedis s’en vont"] = {
216609,
},
["Ensemble : cotte d’anneaux du combattant belliqueux"] = {
216610,
216611,
},
["Ensemble : armure du combattant belliqueux en peau de dragon"] = {
216612,
216613,
},
["Ensemble : armure du combattant belliqueux en plaques d’effroi"] = {
216614,
216615,
},
["Ensemble : armure du combattant belliqueux en tisse-gangrène"] = {
216616,
216617,
},
["Ensemble : armure du combattant belliqueux en peau-de-fer"] = {
216618,
216619,
},
["Ensemble : armure du combattant belliqueux en cuir"] = {
216620,
216621,
},
["Ensemble : armure de plaques du combattant belliqueux"] = {
216622,
216623,
},
["Ensemble : armure du combattant belliqueux en mailles annelées"] = {
216624,
216625,
},
["Ensemble : armure du combattant belliqueux en satin"] = {
216626,
216627,
},
["Ensemble : armure du combattant belliqueux en écailles"] = {
216628,
216629,
},
["Ensemble : armure du combattant belliqueux en soie"] = {
216630,
216631,
},
["Ensemble : cotte d’anneaux du combattant farouche"] = {
216632,
216633,
},
["Ensemble : armure du combattant farouche en peau de dragon"] = {
216634,
216635,
},
["Ensemble : armure du combattant farouche en plaques d’effroi"] = {
216636,
216637,
},
["Ensemble : armure du combattant farouche en tisse-gangrène"] = {
216638,
216639,
},
["Ensemble : armure du combattant farouche en peau-de-fer"] = {
216640,
216641,
},
["Ensemble : armure du combattant farouche en cuir"] = {
216642,
216643,
},
["Ensemble : armure de plaques du combattant farouche"] = {
216644,
216645,
},
["Ensemble : armure du combattant farouche en mailles annelées"] = {
216646,
216647,
},
["Ensemble : armure du combattant farouche en satin"] = {
216648,
216649,
},
["Ensemble : armure du combattant farouche en écailles"] = {
216650,
216651,
},
["Ensemble : armure du combattant farouche en soie"] = {
216652,
216653,
},
["Ensemble : cotte d’anneaux du gladiateur farouche"] = {
216654,
216655,
},
["Ensemble : armure du gladiateur farouche en peau de dragon"] = {
216656,
216657,
},
["Ensemble : armure du gladiateur farouche en plaques d’effroi"] = {
216658,
216659,
},
["Ensemble : armure du gladiateur farouche en tisse-gangrène"] = {
216660,
216661,
},
["Ensemble : armure du gladiateur farouche en peau-de-fer"] = {
216662,
216663,
},
["Ensemble : armure du gladiateur farouche en cuir"] = {
216664,
216665,
},
["Ensemble : armure de plaques du gladiateur farouche"] = {
216666,
216667,
},
["Ensemble : armure du gladiateur farouche en mailles annelées"] = {
216668,
216669,
},
["Ensemble : armure du gladiateur farouche en satin"] = {
216670,
216671,
},
["Ensemble : armure du gladiateur farouche en écailles"] = {
216672,
216673,
},
["Ensemble : armure du gladiateur farouche en soie"] = {
216674,
216675,
},
["L’invasion de Niskara : téléportation au scénario de Niskara - version d’Altruis"] = {
216677,
},
["The Invasion of Niskara: Scenario Start Client-Side Scene"] = {
216678,
},
["Activation de la console de contrôle"] = {
216679,
232566,
232591,
},
["L’invasion de Niskara : téléportation au scénario de Niskara - version de Kayn"] = {
216680,
},
["Fin de la nuit"] = {
216688,
339341,
},
["Cristal de glace"] = {
216696,
},
["Impulsion algide"] = {
216697,
460623,
},
["Fauchage d’âmes"] = {
216698,
},
["Faux de Deuillevent"] = {
216708,
},
["Faire le mort et revenir à la vie"] = {
216709,
},
["Consommation d’âme tourmentée"] = {
216714,
},
["Jaillissement du Néant"] = {
216718,
1235362,
},
["Anneau des ombres"] = {
216723,
216725,
216726,
216727,
216728,
},
["Arsenal : armes du combattant primordial"] = {
216729,
216730,
},
["Arsenal : armes du combattant belliqueux"] = {
216731,
216732,
},
["Arsenal : armes du combattant farouche"] = {
216733,
216734,
},
["Arsenal : armes du gladiateur primordial"] = {
216735,
216736,
},
["Arsenal : armes du gladiateur farouche"] = {
216738,
216739,
},
["Arsenal : armes du gladiateur belliqueux"] = {
216740,
216741,
},
["Excédent de puissance"] = {
216745,
216746,
459275,
459276,
459282,
459320,
},
["Invocation d’exilé flétri"] = {
216747,
219220,
223091,
223745,
},
["Invocation de berserker flétri"] = {
216750,
},
["Invocation d’enragé de mana flétri"] = {
216752,
},
["Invocation de sort-voyant flétri"] = {
216753,
},
["Sombre vague"] = {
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
["Gangrebraise"] = {
216768,
216781,
216794,
227446,
},
["Lagertha (cosmétique)"] = {
216778,
},
["Sujet : Loren Sabot-Tempête"] = {
216785,
},
["Sujet : Rexxar"] = {
216787,
273025,
},
["Sujet : belluaire Hilaire"] = {
216788,
},
["Sujet : Addie Pétibourbe"] = {
216789,
},
["Sujet : Hemet Nesingwary"] = {
216790,
},
["Sujet : veneur Blake"] = {
216791,
},
["Ping Citizen"] = {
216792,
334278,
},
["Sujet : Halduron Luisaile"] = {
216793,
},
["Phin Ping - Check House"] = {
216795,
},
["Danse des épines"] = {
216796,
},
["Dévorer un fanatique"] = {
216797,
216826,
},
["Rappel de glaives"] = {
216799,
},
["Vole un œuf"] = {
216800,
216809,
216811,
},
["Enigme de la terre terminée"] = {
216801,
216840,
},
["Potion de défiance"] = {
216802,
},
["Potion d'invisibilité banale"] = {
216805,
},
["Saut pernicieux"] = {
216808,
216834,
},
["Potion de sens amplifiés"] = {
216810,
},
["Projection spirituelle"] = {
216816,
},
["Vous faites boum !"] = {
216817,
216822,
},
["Ashildir piégée"] = {
216818,
},
["Boisseau de pommes"] = {
216827,
},
["Noctose"] = {
216830,
216832,
216877,
216878,
219334,
},
["Invocation d’un assemblage"] = {
216835,
313731,
365779,
},
["Vestige de lumière"] = {
216837,
},
["Conversation - H - Vol de Saurcroc"] = {
216838,
},
["Enigmes terminées"] = {
216839,
},
["Enigme de la flore terminée"] = {
216841,
216842,
},
["Coup de pied dans la porte"] = {
216844,
217035,
},
["Enigme de la pureté terminée"] = {
216845,
216846,
},
["Massue sismique"] = {
216847,
},
["Pierre d’âme sacrenuit gangrenée"] = {
216848,
},
["Devoir sacré"] = {
216853,
1266403,
},
["Dévorer la sauterelle"] = {
216854,
},
["Gardé par la Lumière"] = {
216855,
216857,
},
["Aura : suppression du gardien de Vargoth"] = {
216858,
},
["Stupéfaction fongique"] = {
216859,
},
["Jugement des purs"] = {
216860,
216869,
217848,
355858,
355867,
356047,
},
["Crédits - Destruction de la pierre rituelle"] = {
216863,
},
["Absorption d’Aethril"] = {
216865,
},
["Sédatif temporel"] = {
216867,
},
["Attraper le gobe-mouches"] = {
216874,
},
["Avatar d’ombre"] = {
216885,
216887,
216888,
},
["Pulvériser"] = {
216891,
},
["Conversation - A - Vol de Danath"] = {
216892,
},
["Puissance de la Lumière"] = {
216894,
},
["Dissolution du Vide"] = {
216900,
229225,
252489,
259767,
297330,
328572,
404172,
1221942,
1227907,
1236915,
1237943,
},
["Dégâts sur la durée"] = {
216902,
},
["Amour de mrlglr"] = {
216905,
},
["Force dévoreuse de monde"] = {
216909,
217039,
},
["Vague d’effroi"] = {
216911,
216917,
216919,
},
["Vagues d’effroi"] = {
216916,
},
["Flacon de mana de Kel’danath"] = {
216918,
},
["7.0 Artifacts - Monk - Wyrmtounge - Carrying Grain"] = {
216921,
},
["Déposer du grain"] = {
216922,
},
["Sujet : Julia Céleste"] = {
216923,
},
["Sujet : Délas Croc-de-Lune"] = {
216924,
},
["Sujet : Arator le Rédempteur"] = {
216925,
},
["Sujet : Lothraxion"] = {
216926,
},
["L’invasion de Niskara : vol"] = {
216927,
},
["Prendre le noyau d’énergie"] = {
216932,
},
["Commandant flétri - mode Chaos"] = {
216937,
},
["Commandant flétri - mode Suivre"] = {
216938,
},
["Suivez-moi !"] = {
216942,
},
["Chaos !"] = {
216943,
216958,
},
["Nightborne Civilian Trust [DNT]"] = {
216949,
},
["Costume de palanquin"] = {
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
["Porteur devant à droite"] = {
216959,
},
["Gangrechiot"] = {
216962,
224201,
},
["Résonance élémentaire"] = {
216964,
216970,
1258895,
},
["Barre d’énergie violette"] = {
216966,
},
["Aura de gardien de la transition de Silgryn"] = {
216971,
},
["Crédits - Scène du Dieu-Roi"] = {
216973,
},
["Conversation: Vereesa Help"] = {
216975,
},
["Conversation - Havi's Task"] = {
216979,
},
["Invocation de palanquin"] = {
216980,
},
["Aura du renard dansant"] = {
216982,
},
["Dissolution d’œil du Vide"] = {
216984,
},
["L’invasion de Niskara : fondu au noir"] = {
216986,
},
["Internal Only - Create Warlock Troops"] = {
216989,
},
["Absorption d’énergie instable"] = {
216998,
381574,
},
["Etranglement bestial"] = {
217002,
217007,
},
["Brouillard léthargique"] = {
217003,
217018,
249235,
249239,
356984,
},
["Chronomètre de résurrection"] = {
217004,
},
["Victime"] = {
217005,
},
["Lancers de pierres"] = {
217010,
217011,
},
["Nuage léthargique"] = {
217012,
249240,
356985,
360229,
360235,
360239,
360260,
},
["Gangrexplosion"] = {
217013,
},
["Téléportation vers la tanière de Kyrtos"] = {
217015,
},
["Sens surdéveloppés"] = {
217016,
},
["Léthargie"] = {
217017,
229596,
249238,
355561,
},
["Sens émoussés"] = {
217021,
},
["Coup de ramure"] = {
217023,
},
["Appel d’une foule de serviteurs en colère"] = {
217028,
},
["Disparition de spectre"] = {
217038,
},
["Illusion des ombres"] = {
217040,
217043,
217044,
249242,
249244,
249245,
},
["Vestige dévorant"] = {
217046,
217048,
217054,
},
["Cosmetic - Kathra Explosion"] = {
217047,
},
["Réanimation d’une goule"] = {
217050,
217069,
},
["Pressage de fruit de mana"] = {
217056,
217057,
217062,
},
["Coup du jugement"] = {
217058,
},
["Tribune d’intro"] = {
217061,
},
["Activation de la pierre d’âme sacrenuit"] = {
217063,
},
["Claquement douloureux"] = {
217066,
},
["AI Cast - Empowered Runestone"] = {
217072,
},
["Récupérer la sauterelle"] = {
217074,
},
["Pierre runique surpuissante"] = {
217077,
},
["Victimes pour la gloire"] = {
217078,
},
["Canalisation invisible"] = {
217084,
382195,
},
["Explosion de mana"] = {
217085,
225404,
227364,
405870,
1226383,
1226431,
},
["Protection léthargique"] = {
217086,
},
["Frappe des lames jumelles"] = {
217087,
},
["Coup de poignard transperçant"] = {
217091,
},
["Folie de l’ombre"] = {
217093,
},
["Connaissance des proies"] = {
217094,
},
["Rage affamée"] = {
217095,
},
["Éblouir"] = {
217096,
},
["L’invasion de Niskara : étape 01 - invocation d’un véhicule d’artillerie"] = {
217100,
},
["Vigueur gangrenée"] = {
217101,
},
["Artillerie du Marteau gangrené"] = {
217102,
},
["Porte un bigorneau"] = {
217103,
},
["L’invasion de Niskara : étape 01 - canalisation sur le véhicule d’artillerie faisant face à la cible"] = {
217105,
},
["Dôme du tonnerre"] = {
217114,
217115,
217116,
217117,
217118,
},
["Brume rampante"] = {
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
["Vent vivant"] = {
217123,
217127,
217129,
217131,
217139,
217141,
},
["Épines du cauchemar"] = {
217124,
217132,
},
["Transformation en croisé"] = {
217133,
},
["Intro du scénario d’acquisition du guerrier Fureur"] = {
217143,
},
["Lancer la partie"] = {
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
["L’invasion de Niskara : étape 01 - dévastateur de la Légion - gangrecanon - incantation"] = {
217147,
},
["Tome des illusions : Azeroth"] = {
217151,
217637,
},
["Glissement lunaire"] = {
217153,
217155,
281521,
},
["L’invasion de Niskara : étape 01 - dévastateur de la Légion - gangrecanon - effet"] = {
217154,
},
["Rituel"] = {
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
["Blessure déchiquetée"] = {
217157,
311122,
313674,
},
["Armes dentelées"] = {
217158,
},
["Barrage de harpon"] = {
217160,
246286,
276198,
276252,
},
["Réprimande arcanique"] = {
217161,
},
["Quitter la partie"] = {
217162,
405882,
},
["Corruption de songefeuille"] = {
217164,
},
["Démêlage"] = {
217165,
446926,
463125,
},
["Apparition cosmétique"] = {
217166,
217191,
217250,
346697,
},
["Connaissance des proies - créatures mécaniques"] = {
217168,
},
["Torrent d’ombres"] = {
217169,
217176,
277060,
277061,
},
["Chasseur de créatures mécaniques"] = {
217170,
},
["Tome des illusions : Outreterre"] = {
217171,
217641,
},
["Tome des illusions : Norfendre"] = {
217172,
217644,
},
["Tome des illusions : Cataclysme"] = {
217173,
217645,
},
["Tome des illusions : Seigneurs élémentaires"] = {
217174,
217649,
},
["Tome des illusions : Pandarie"] = {
217175,
217650,
},
["Tome des illusions : Secrets des Pandashan"] = {
217177,
217651,
},
["Rembobinage des blessures"] = {
217178,
},
["Saisir le flétri"] = {
217179,
220642,
220646,
220648,
},
["Tome des illusions : Draenor"] = {
217180,
217655,
},
["Ularogg Cosmetic"] = {
217181,
},
["Torrent de vent"] = {
217182,
217190,
217197,
},
["Préparation d’arquevin non fortifié"] = {
217189,
223149,
},
["Vintner Iltheux Fruit Stomp Start Conversation"] = {
217192,
},
["Cogner le mur"] = {
217193,
217195,
},
["Dégustation…"] = {
217194,
},
["Crédit d’infusion"] = {
217196,
},
["Crédit de nectar"] = {
217199,
},
["Crédit de breuvage"] = {
217201,
},
["Pressage de raisin"] = {
217202,
},
["Ajout d’ombrefruit"] = {
217203,
},
["Ajout d’eau purifiée"] = {
217204,
},
["Ajout de lys nocturne"] = {
217205,
},
["Ajouter de l’eau pure"] = {
217213,
},
["Ajouter de l’eau pure - Première étape"] = {
217214,
},
["Douceur intense"] = {
217215,
},
["Ajouter du grain"] = {
217216,
},
["Ajouter du grain - Première étape"] = {
217217,
},
["Jeune pastenague"] = {
217218,
},
["Ajouter de la bière fétide"] = {
217219,
},
["Ajouter de la bière fétide - Première étape"] = {
217220,
},
["Renforcement de lanterne"] = {
217223,
217231,
217275,
},
["Ajouter des bananes"] = {
217224,
},
["Ajouter des bananes - Premier"] = {
217225,
},
["Torrent impétueux"] = {
217229,
},
["Aigre !"] = {
217232,
},
["Saut d’intro"] = {
217233,
217234,
},
["Cyclone déchaîné"] = {
217239,
217276,
217279,
},
["Conversation - Helya"] = {
217241,
},
["Roi-singe - Déclencheur général 49"] = {
217244,
},
["Aura d’échec"] = {
217247,
},
["Crédit d’eau pure"] = {
217248,
},
["Jet massif"] = {
217249,
217277,
},
["Eau pure ajoutée"] = {
217251,
},
["Échec - Temps écoulé"] = {
217252,
},
["Vapeur d’eaux pures"] = {
217256,
},
["Illusion : Éclat solaire"] = {
217257,
},
["Illusion : Ame de givre"] = {
217258,
},
["Téléportation - viaduc de Noirepierre"] = {
217259,
},
["Illusion : Garde lame"] = {
217261,
},
["Illusion : Colosse"] = {
217265,
},
["Illusion : Marque d’Ombrelune"] = {
217267,
},
["Chardofeuille - Brandir songefeuille"] = {
217268,
},
["Illusion : Marque de la Main-Brisée"] = {
217269,
},
["Illusion : Marque de l’Orbite-Sanglante"] = {
217270,
},
["Illusion : Marque de Rochenoire"] = {
217271,
},
["Alliance - Entrer dans le rivage Brisé"] = {
217273,
},
["Échec - Le roi-singe dit un texte d’échec aléatoire"] = {
217274,
},
["Crédit de grain"] = {
217280,
},
["Échec de préparation d’arquevin"] = {
217281,
},
["Grain ajouté"] = {
217282,
},
["Ettin - attaque de bâtiment"] = {
217284,
},
["Bière fétide"] = {
217286,
},
["Crédit de bière fétide"] = {
217287,
},
["Vapeur de bière fétide"] = {
217288,
},
["Thassarian"] = {
217289,
},
["Bière fétide ajoutée"] = {
217290,
},
["Réputation auprès de Margoss"] = {
217291,
219392,
},
["Suppression de charge de Pressage de raisin"] = {
217292,
223159,
},
["Thistleleaf Cluster Guard - Conversation"] = {
217293,
},
["Banane"] = {
217294,
255123,
},
["Crédit de banane"] = {
217295,
},
["Banane ajoutée"] = {
217296,
},
["Le défi du roi-singe : principal"] = {
217297,
},
["Evènement - Guarm mâchouille"] = {
217298,
},
["Invocation du maître roi-singe"] = {
217302,
},
["Guarm mâchouille"] = {
217303,
},
["Sujet : Meryl Gangrorage"] = {
217305,
},
["Connaissance des proies - bêtes"] = {
217306,
},
["Chasseur de bêtes"] = {
217307,
},
["Connaissance des proies - démons"] = {
217308,
},
["Invocation de Margaux"] = {
217309,
},
["Sujet : archimage Vargoth"] = {
217310,
},
["Connaissance des proies - dragons"] = {
217312,
},
["Chasseur de dragons"] = {
217313,
},
["Connaissance des proies - élémentaires"] = {
217314,
},
["Chasseur d’élémentaires"] = {
217315,
},
["Connaissance des proies - géants"] = {
217316,
},
["Chasseur de géants"] = {
217317,
},
["Connaissance des proies - morts-vivants"] = {
217318,
},
["Chasseur mort-vivant"] = {
217319,
},
["Connaissance des proies - humanoïdes"] = {
217320,
},
["Jauge de puissance du breuvage"] = {
217321,
},
["Chasseur d’humanoïdes"] = {
217322,
},
["Déclencheur : suppression de charge de Pressage de raisin"] = {
217323,
},
["Déclencheur : suppression d’ombrefruit"] = {
217327,
},
["Déclencheur : suppression d’eau purifiée"] = {
217328,
},
["Déclencheur : suppression de lys nocturne"] = {
217329,
},
["Remettre des provisions"] = {
217330,
218166,
},
["Breuvage terminé"] = {
217331,
},
["Aura de breuvage terminé"] = {
217332,
},
["Abandonner Q:42868"] = {
217333,
},
["Remplir la jauge de puissance du breuvage"] = {
217334,
},
["Réduire la jauge de puissance du breuvage"] = {
217336,
217346,
},
["Vider la jauge de puissance du breuvage"] = {
217337,
},
["Bourrasque focalisée"] = {
217338,
217340,
217341,
217345,
241773,
241775,
},
["Forcer incantation : échec"] = {
217339,
},
["Toile infâme"] = {
217342,
256401,
261911,
434828,
434830,
435466,
439205,
},
["Invoquer Apata pour voler vers Haut-Roc"] = {
217343,
},
["Foudroiement"] = {
217344,
217352,
247542,
250078,
294239,
297861,
304746,
304747,
375907,
375908,
375909,
376238,
392127,
395250,
395253,
396278,
396342,
396363,
396402,
396414,
396428,
396429,
397359,
397398,
1242210,
1242356,
1242419,
1250726,
},
["Force du vent"] = {
217347,
217348,
270203,
},
["Téléportation - point de départ de l’attaquant"] = {
217350,
},
["Téléportation - point de départ du défenseur"] = {
217351,
},
["Défaillance des Arcanes"] = {
217354,
},
["Déclencheur général 50"] = {
217356,
},
["Déclencheur à distance d’Ashildir"] = {
217358,
},
["Aging Chamber Kill Credit"] = {
217359,
},
["Vortex turbulent"] = {
217360,
217361,
217362,
},
["Visuel d’ouverture d’interrupteur de téléporteur"] = {
217366,
},
["Ping Margaux 1"] = {
217367,
},
["Cauchemar accablant"] = {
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
["A mort"] = {
217376,
217377,
},
["Le dernier message"] = {
217378,
217379,
217528,
217566,
217567,
217569,
217570,
},
["Coup acéré"] = {
217385,
},
["Projectiles d’âme"] = {
217386,
},
["Condamné à mort"] = {
217389,
},
["L’invasion de Niskara : étape 01 - dévastateur de la Légion - gangrecanon - effet PJ"] = {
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
["Frappes hurlantes"] = {
217398,
217401,
},
["Tenir le poisson"] = {
217400,
267970,
375027,
},
["Lancer le poisson"] = {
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
["Tourbillon des Arcanes"] = {
217414,
225091,
225094,
225095,
},
["Orage gangrené"] = {
217417,
217421,
217424,
217425,
217728,
217729,
217730,
217731,
},
["Illusion : Cauchemar"] = {
217435,
},
["Accélération de l’entrepôt de vieillissement"] = {
217437,
217438,
},
["Illusion : Chronos"] = {
217440,
},
["Invocation du cerf-volant de Tak-Tak (taxi aveuglement)"] = {
217441,
},
["Voler vers la Pandarie"] = {
217442,
217444,
},
["Appliquer Au repos - Le personnage-joueur est en intérieur"] = {
217443,
},
["Test - Cible d’objet actuel"] = {
217445,
},
["Illusion : Givre mortel"] = {
217453,
},
["Brèche dans la réalité"] = {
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
["Spiritueux spirituel"] = {
217461,
},
["Phase d’Elya"] = {
217472,
217619,
},
["Regard de Collidus le Guetteur-Dimensionnel"] = {
217473,
217474,
226902,
},
["Hurlement de Hati"] = {
217475,
217477,
217503,
},
["Visuel de lancer d’ombrefruit"] = {
217476,
},
["Subjugation gangrenée"] = {
217480,
},
["Bière de garde orageuse"] = {
217481,
},
["Visuel de lancer d’eau purifiée"] = {
217482,
},
["Visuel de lancer de jasmin d’argent"] = {
217485,
},
["Invocation d’un mystique gangreroche"] = {
217486,
217487,
},
["Invocation d’un dompteur de bêtes gangreroche"] = {
217488,
},
["Bock gordok"] = {
217489,
},
["Tempête volatile"] = {
217491,
217556,
217562,
217575,
},
["Harmonisation de rayon : bleu"] = {
217492,
},
["Fin de partie"] = {
217493,
217972,
272069,
369768,
},
["Armure ardente"] = {
217495,
231363,
334417,
},
["Fragment de la prison du Traître"] = {
217496,
217500,
},
["Brune scintillante"] = {
217498,
},
["Bière rouge sang de Mannoroth"] = {
217504,
},
["Stomp Fruit Success Dialog Trigger"] = {
217506,
223158,
},
["Lumière de Tich"] = {
217507,
},
["Fixation"] = {
217508,
277556,
343496,
350089,
357161,
360178,
374610,
376330,
401197,
401200,
412440,
425020,
428898,
428993,
439830,
439884,
439886,
440189,
442250,
442251,
445553,
445554,
446268,
446271,
455010,
461705,
464383,
464981,
465365,
465967,
465992,
466258,
466259,
472354,
472356,
472447,
472970,
473006,
473007,
473008,
1221638,
1234101,
1234102,
1243594,
1243601,
1246882,
1251698,
1251699,
1252046,
1252048,
1254112,
1254113,
1263339,
1263775,
1263788,
1265018,
1265820,
1277139,
1280470,
1282536,
1282941,
1283506,
1287696,
1291775,
1292782,
1292783,
1299209,
1299211,
1300704,
1300705,
1300723,
1302262,
1302295,
1302302,
1304433,
1304434,
1317528,
},
["L’invasion de Niskara : étape 01 - invocation d’un véhicule de secours gangroptère"] = {
217513,
},
["Concass’os"] = {
217515,
217516,
217542,
},
["Souillure débordante"] = {
217517,
217518,
217527,
217529,
},
["Piliers de la Porte des ténèbres"] = {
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
["Drake de pierre libéré"] = {
217547,
},
["Positioner Child Test"] = {
217552,
},
["Fonts volatiles"] = {
217553,
},
["Rage ancienne : Feu"] = {
217563,
},
["Effet visuel d’ancêtre totem-de-sang"] = {
217572,
},
["Le dernier message : abandonner la quête"] = {
217576,
},
["Frappe torturée"] = {
217581,
217620,
217629,
},
["Lame saumâtre"] = {
217582,
217584,
217587,
217588,
},
["Tourment arcanique"] = {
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
["Création d’envoi - Soldats - Démoniste - Acolyte - Adjurateurs de la Moisson noire"] = {
217592,
},
["Gangreflamme vivante"] = {
217593,
217595,
217600,
},
["Formation de soldats - Démoniste A - Adjurateurs de la Moisson noire"] = {
217594,
},
["Chapeau de bizut mystique"] = {
217597,
},
["Enigmes terminées - Maintien"] = {
217606,
},
["Maître brasseur - Déclencheur général 50"] = {
217608,
},
["Broyage de cristal"] = {
217613,
},
["Téléportation vers le traqueur de l’Alliance"] = {
217614,
},
["Fonts du Puits de la nuit - Projectile"] = {
217616,
},
["Fonts du Puits de la nuit"] = {
217617,
},
["Voyage vers le temple du Serpent de jade"] = {
217618,
},
["A la renverse"] = {
217621,
},
["Crédits - Bouclier examiné"] = {
217623,
},
["Transformation d’Elya"] = {
217632,
},
["Baudrier hivernal d’Ovyd"] = {
217634,
217642,
217647,
},
["Nightwell Font - Kill Credit"] = {
217636,
},
["Collecte d’énergie"] = {
217640,
218813,
1228108,
1228140,
},
["Résurrection de la terre"] = {
217648,
},
["Petits cristaux telluriques"] = {
217652,
},
["Apparition de lapin du Puits de la nuit"] = {
217656,
},
["Scénario - Invocation de Pétale de l’Été 1a"] = {
217659,
},
["Livres d’Elya A"] = {
217664,
},
["Livres d’Elya B"] = {
217665,
},
["Scénario - Invocation de Pétale de l’Été 2"] = {
217666,
},
["Scénario - Invocation du roi-singe 1a"] = {
217667,
},
["Solliciter la présence du maître"] = {
217668,
},
["Scénario - Invocation du roi-singe 2"] = {
217669,
},
["Infuse Arcwine Kill Credit"] = {
217672,
},
["Ping Daglop - Donneur de quête"] = {
217678,
},
["The Invasion of Niskara: Step 02 - Demon Hunters Jump"] = {
217680,
},
["Adjurateurs de la Moisson noire"] = {
217682,
217683,
217684,
224291,
224292,
224293,
},
["Lancer de saucisse"] = {
217685,
},
["Impact de Lancer de saucisse"] = {
217686,
},
["Rafraîchissements invoqués de Meryl"] = {
217687,
},
["Crédits - Bouclier examiné (retard)"] = {
217696,
},
["Invocation d’un espion sacrenuit"] = {
217698,
},
["Gardien opalescent"] = {
217700,
},
["Devoirs supplémentaires"] = {
217704,
217821,
},
["Effet de rendez-vous"] = {
217706,
},
["En retenue !"] = {
217707,
},
["Célèbre chapeau à saucisses de Gravil Natte-d’Or"] = {
217708,
},
["Démarrage de la pluie de balles"] = {
217709,
217711,
217712,
217713,
217714,
},
["Expulsé !"] = {
217710,
},
["Tomb of Sargeras VFX"] = {
217717,
},
["Traqueur d’invocation de bouclier"] = {
217718,
},
["Fin de la pluie de balles"] = {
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
["Soudure à l’arc"] = {
217725,
413818,
},
["Bombardement orbital"] = {
217734,
217736,
222182,
},
["Cape de gangreflammes"] = {
217735,
217741,
},
["Déchirure arcanique"] = {
217739,
217823,
290014,
},
["Porte des œufs"] = {
217743,
},
["Partir"] = {
217751,
221360,
447223,
460640,
472431,
1217012,
},
["Invocation de sergent sacrenuit"] = {
217753,
},
["Moteur gangrené"] = {
217754,
225713,
226226,
235783,
240062,
241764,
241769,
},
["Invocation du lieutenant Piet"] = {
217755,
},
["Tête parlante d’Elvire"] = {
217757,
},
["Tête parlante d’Oculeth"] = {
217758,
},
["Vineyard Teleport and Kill Credit"] = {
217759,
},
["Jouer la scène du Hub : chapitre 1"] = {
217760,
},
["Partage d’arquevin"] = {
217761,
},
["Formule : Tome des illusions (Seigneurs élémentaires)"] = {
217762,
},
["Frapper les insectes"] = {
217763,
},
["Tord-boyaux frelaté de Lorcan"] = {
217764,
},
["The Invasion of Niskara: Step 02 - Altruis/Kayn Give the Order Private Conversation"] = {
217767,
},
["Crédits - Soudoyer Arluin/Mana utilisé"] = {
217772,
},
["Centre de commandement de la Légion : panache de moteur"] = {
217773,
},
["Illusion : Rune de Trancheglace"] = {
217776,
},
["Dévoration mentale"] = {
217777,
217778,
},
["Mise à jour de phase"] = {
217781,
259239,
260807,
332832,
},
["Bombe de gangrefeu"] = {
217785,
217786,
217787,
217788,
219638,
},
["Sauter sur le gangroptère"] = {
217798,
},
["Invocation de Julia Céleste"] = {
217799,
224350,
},
["Puits de gravité gangrené"] = {
217809,
},
["Gangroptère de Niskara - pas de cavalier - périodique"] = {
217811,
},
["Le destin de Hodir"] = {
217812,
},
["Fu Zan"] = {
217813,
},
["Récupération de Fu Zan"] = {
217814,
},
["Bond surpuissant"] = {
217815,
218028,
},
["Evènement de vague : prêt à débuter"] = {
217816,
},
["Wave Event Conversation"] = {
217817,
},
["Effets d’apparition"] = {
217822,
},
["Impulsion volatile"] = {
217826,
217940,
},
["Déclencheur de ramassage - Conversation"] = {
217829,
},
["Rage ancienne : Givre"] = {
217831,
},
["L’épreuve du temple : abandon"] = {
217833,
},
["Rage ancienne : Arcanes"] = {
217834,
},
["Appât hypermagnétique"] = {
217835,
},
["Sardine auriphage"] = {
217836,
},
["Goutte de colle très collante"] = {
217837,
},
["Générateur de micro-vortex"] = {
217838,
},
["Cristal à souhaits"] = {
217839,
},
["Liant alchimique"] = {
217840,
},
["Baguette de siphonnage"] = {
217841,
225104,
},
["Etoile de mer au bout d’un fil"] = {
217842,
},
["Création d’une flasque d’énergie du Puits de la nuit"] = {
217843,
},
["Tout petit appareil de saisie"] = {
217844,
},
["Crédits - Ramassage d’arquevin"] = {
217845,
},
["Kill Credit: Survival Failed"] = {
217847,
},
["Meute d’esprits"] = {
217850,
226888,
},
["Compréhension des runes"] = {
217857,
},
["Runes de protection"] = {
217858,
217859,
},
["The Trial at the Temple - Abandon"] = {
217862,
217863,
217864,
},
["Activation du quartier de détention 3-5x1"] = {
217865,
},
["Marque de Sigvid"] = {
217866,
217867,
217873,
},
["Bombe ardente"] = {
217874,
217877,
217879,
},
["Ouverture de la porte de la cellule"] = {
217881,
},
["Tenir les rames"] = {
217882,
217910,
},
["Aura de suppression de puissance légendaire"] = {
217883,
},
["Éclair saumâtre"] = {
217884,
},
["Aeosera cachée"] = {
217885,
},
["Dissipation de l’aura d’Aeosera"] = {
217886,
},
["Quintessence infinie"] = {
217887,
218277,
222542,
},
["Énergies pures"] = {
217892,
217899,
305361,
},
["Flammes courroucées"] = {
217893,
217897,
217900,
217903,
217907,
},
["Rituel de Nobundo"] = {
217896,
},
["Construction…"] = {
217898,
},
["Commencer à ramer"] = {
217904,
},
["Arrêter de ramer"] = {
217906,
},
["Exit Taxi"] = {
217915,
},
["Costume exquis : « Grommash »"] = {
217917,
},
["Ping de chaloupe"] = {
217918,
},
["Comète glaciale"] = {
217919,
217920,
217921,
217922,
217925,
217928,
217929,
218390,
},
["Jaillissement fiévreux"] = {
217923,
},
["Courant d’arrachement"] = {
217926,
302153,
302170,
1254251,
},
["Piétinement infernal"] = {
217931,
217934,
248505,
248506,
},
["Indicateur Hors de portée"] = {
217932,
228413,
},
["Transfert d’énergie"] = {
217933,
263336,
263349,
263350,
311264,
311265,
450631,
1236240,
1236243,
1236252,
},
["Données supplémentaires de mise à jour de quête"] = {
217935,
},
["Jeter les fûts"] = {
217944,
},
["Jeter le fût - gauche"] = {
217945,
},
["Rejeton cauchemardesque"] = {
217953,
218629,
218630,
218631,
218632,
},
["Destruction de bouteille"] = {
217960,
},
["Appel du Marteau gangrené"] = {
217961,
219975,
},
["Kill Credit: New Blood"] = {
217962,
},
["L’invasion de Niskara : rayon du Marteau gangrené - canalisation"] = {
217963,
},
["Œuf fossilisé"] = {
217964,
},
["The Invasion of Niskara: Step 05 - Call in the Fel Hammer - Part 2"] = {
217965,
},
["Sort d’apparition de sentinelle"] = {
217971,
},
["Cocon hydroglycériné"] = {
217976,
},
["Recroquevillement à genoux"] = {
217977,
},
["Spire Visual Bunny State"] = {
217980,
235533,
},
["Rallier les défenseurs"] = {
217984,
},
["Infection tourmenteuse"] = {
217987,
217989,
217990,
},
["The Invasion of Niskara: Step 06 - Kil'jaeden Base FX & Damaging Area Trigger"] = {
217988,
},
["Vague saumâtre"] = {
217991,
298820,
},
["Wardens: Intro Conversation"] = {
217999,
},
["Retrieve Chest 01"] = {
218002,
},
["Impulsion des Arcanes"] = {
218003,
218005,
218012,
299580,
299581,
},
["Perdition de Kil’jaeden"] = {
218004,
},
["Hache runique luminescente"] = {
218006,
},
["Leurre d’interaction de Velen"] = {
218007,
},
["Jeter le fût - droite"] = {
218008,
},
["Wardens: Outro Conversation"] = {
218010,
},
["Tourbillon runique"] = {
218017,
},
["Résonance cristalline"] = {
218020,
218021,
},
["Lames renommées"] = {
218022,
},
["Honneur du héros"] = {
218023,
218029,
218036,
218084,
218086,
328583,
328584,
},
["L’invasion de Niskara : rayon du Marteau gangrené - effet"] = {
218052,
},
["Jeune araignée venimeuse - Apparition d’araignée invoquée"] = {
218073,
},
["Heurtoir géant"] = {
218077,
},
["Portail de poche pour mascottes"] = {
218078,
},
["Lancer d’ettin (cosmétique)"] = {
218080,
},
["Lamelune"] = {
218081,
218085,
},
["Récupération de coffre"] = {
218088,
},
["Rugissement eau-profonde"] = {
218090,
218112,
},
["Porter du foin"] = {
218099,
},
["Kramer Test MC"] = {
218106,
219447,
},
["Pur Cauchemar"] = {
218108,
},
["Flamme de torche"] = {
218110,
},
["Viande hachée"] = {
218111,
218167,
},
["Détection de surveillant invisible"] = {
218116,
},
["Invis. quête"] = {
218119,
245408,
},
["Aura de mort d’escorte de caravane"] = {
218120,
},
["Deepholm Fly In Intro Scene"] = {
218125,
},
["Invocation de rune des Arcanes"] = {
218128,
},
["Récupération de coffre 02"] = {
218129,
},
["Costume de banshee"] = {
218131,
218132,
},
["Vengeance d’Uldgar"] = {
218133,
218134,
218135,
},
["Revigoration arcanique"] = {
218136,
},
["Récupération de coffre 03"] = {
218139,
},
["Conversation - Gryphon Argument"] = {
218147,
},
["Effondrement solaire"] = {
218148,
218152,
218155,
223734,
225134,
225746,
229737,
},
["Pèlerinage"] = {
218156,
},
["Pose surnaturelle"] = {
218158,
},
["Invocation d’escorte de caravane de vin"] = {
218159,
},
["Croque-roc"] = {
218165,
226885,
295546,
309688,
309711,
},
["Sac de farine"] = {
218171,
},
["Coup de pied du buffle"] = {
218174,
},
["Spawn - Replace 2H with 2HL"] = {
218176,
},
["Jugement supérieur"] = {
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
["Formation continue"] = {
218182,
218185,
218186,
},
["Vieux piège à ours"] = {
218188,
},
["L’Effondrement : téléportation à l’entrée"] = {
218193,
},
["Déverrouillage de berserker flétri"] = {
218195,
},
["Heaume de berserker d’Ondry’el"] = {
218196,
},
["Araignée démoniaque"] = {
218202,
},
["Barrage de givre"] = {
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
["Invocation de Finna Bjornsdottir"] = {
218210,
},
["Finna Bjornsdottir est tout près"] = {
218211,
},
["Invocation d’un garde - gauche"] = {
218212,
},
["Invocation d’un garde - droite"] = {
218213,
},
["Invocation de Ragnvald Drake-Né"] = {
218214,
},
["Invocation de gardes"] = {
218215,
},
["Ragnvald Drake-Né est proche"] = {
218216,
},
["Déchaînement d’énergie"] = {
218217,
439488,
439491,
439492,
439493,
439494,
},
["Aura : actions de gardien de Finna"] = {
218221,
},
["Aura : actions de gardien de Ragnvald"] = {
218223,
},
["Drainer l’énergie"] = {
218224,
293024,
},
["Invocation de Foudrebec"] = {
218227,
223171,
},
["Effet de corde de grappin"] = {
218242,
219382,
219388,
414440,
},
["The Invasion of Niskara: Step 07 - Scenario End Client-Side Scene"] = {
218243,
},
["The Invasion of Niskara: Step 05 - Everyone Step Back"] = {
218244,
},
["Torrent arctique"] = {
218245,
218246,
258747,
258748,
},
["Flrgl Drgl Drgl Grgl"] = {
218250,
218251,
},
["Éclat de tellurium apaisant"] = {
218252,
},
["Bague de murmures calmants"] = {
218254,
},
["Masque de fureur des arcanistes"] = {
218257,
},
["Heurt météorique"] = {
218258,
},
["Déverrouillage d’enragé de mana"] = {
218259,
},
["Lentilles du sort-voyant Dellian"] = {
218260,
},
["L’invasion de Niskara : prison d’âme du geôlier gangrâme - canalisation"] = {
218264,
},
["Conversation - Portal Destroyed"] = {
218265,
},
["L’invasion de Niskara : prison d’âme du geôlier gangrâme - projectile"] = {
218266,
},
["Conversation - Last Portal Destroyed"] = {
218267,
},
["Disque de mande-étoiles"] = {
218269,
},
["Déverrouillage de sort-voyant"] = {
218270,
},
["Déverrouillage de mande-étoiles"] = {
218271,
},
["Conversation - Skovald Defeated"] = {
218272,
},
["Ponction de vie"] = {
218274,
229706,
},
["Invocation de mande-étoiles flétri"] = {
218276,
},
["Friandise pour familier inquiétante"] = {
218279,
},
["Bouclier sanglant"] = {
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
["Protection de citoyen terrifié"] = {
218296,
},
["Trajet aérien"] = {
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
["Entraves parasites"] = {
218304,
218357,
218424,
219259,
219278,
219340,
223414,
},
["Élémentaire inférieur"] = {
218306,
218307,
218308,
},
["Lames éblouissantes"] = {
218309,
},
["Aspect de l’ours"] = {
218310,
},
["Élémentaire supérieur"] = {
218313,
218314,
218315,
},
["Conversation Complete"] = {
218316,
218318,
228511,
},
["Canalisation de gangrerune"] = {
218319,
},
["Ping Celestos"] = {
218320,
},
["Traîné jusqu’à Helheim"] = {
218321,
},
["The Invasion of Niskara: Step 07 - Teleport to the Fel Hammer"] = {
218323,
},
["Publicité (grells)"] = {
218328,
},
["Égide hardie"] = {
218329,
},
["Kill Credit: Shadow Council Information"] = {
218330,
},
["Implorateur de la terre"] = {
218331,
218332,
218334,
},
["Ascendant"] = {
218339,
218340,
218341,
},
["Fixation parasite"] = {
218342,
},
["Message à gangroptère"] = {
218347,
},
["Lien d'énergie gangrenée"] = {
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
["Voile de la nuit"] = {
218351,
},
["Green Braid Channel 2"] = {
218355,
},
["Assaut de gangrefurie"] = {
218356,
},
["Choc de la Légion"] = {
218359,
},
["Fragment d’Argus"] = {
218361,
218362,
218363,
218509,
},
["The Invasion of Niskara: Step 07 - Malevolence Reply for Teleport TH Private Conversation"] = {
218365,
},
["The Invasion of Niskara: Step 07 - Altruis/Kayn Call for Teleport Private Conversation"] = {
218366,
},
["Malédiction de l’arbre Tordu"] = {
218367,
},
["Visuel du radeau, tonneau de pêche, dans l’ombre"] = {
218370,
},
["Radeau de pêche d’Alynrus"] = {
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
["Accroche la bouée"] = {
218377,
},
["Val'sharah - Fall of the Awakened Scene - Wrap Up Event"] = {
218378,
},
["Don de Luraura"] = {
218379,
},
["Domaine de classe des chamans vers Silithus"] = {
218380,
},
["Silithus vers domaine de classe des chamans"] = {
218381,
},
["Chant de Rauren (cosmétique)"] = {
218383,
},
["Morsures en folie"] = {
218385,
218401,
},
["Appel de la Lumière"] = {
218391,
218392,
},
["Porte de la caserne"] = {
218393,
},
["Voyage vers le Tréfonds avec Mylra"] = {
218394,
},
["Force Player to Cast Deepholm Fly In Intro Scene"] = {
218395,
},
["Portail : fort Pourpre"] = {
218398,
},
["Tir sectionnant"] = {
218399,
218417,
},
["Obliger le personnage joueur à annuler Fondu au noir"] = {
218400,
},
["Boost 2.0 [Monk|Wind] - Advanced Combat A - Watcher"] = {
218402,
},
["Boost 2.0 [Monk|Wind] - Advanced Combat B - Watcher"] = {
218403,
},
["Arc du Brasier infernal"] = {
218404,
},
["Panique dans les rues"] = {
218405,
},
["Calice vide"] = {
218411,
},
["Canalisation d’essence"] = {
218414,
},
["En charge"] = {
218420,
218430,
253865,
293423,
293462,
293472,
300978,
306969,
306972,
350637,
363154,
401364,
},
["Conversation: Khadgar Speech"] = {
218421,
},
["Cadavre souillé par la corruption"] = {
218423,
229744,
229745,
},
["Siphon de magie"] = {
218427,
218429,
218432,
},
["Violente décharge"] = {
218435,
},
["Chaos contrôlé"] = {
218438,
218447,
218463,
218466,
218470,
219950,
1276816,
},
["Attaque de Foudrebec"] = {
218439,
227431,
227468,
},
["Ysera après la corruption"] = {
218440,
},
["Vortex protecteur"] = {
218441,
},
["Flight Intro Complete - Cue Thrall"] = {
218443,
},
["Halte de palanquin"] = {
218445,
},
["Charge bondissante depuis un palanquin"] = {
218446,
},
["Contenu"] = {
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
["Portail : Haut-Roc"] = {
218490,
},
["Prêt pour interaction"] = {
218491,
361205,
},
["Disparition de caserne"] = {
218493,
},
["Téléportation en donjon de groupe de Jeremy"] = {
218495,
},
["Destruction de caserne"] = {
218496,
227775,
},
["Bécasse prise au piège"] = {
218497,
},
["Souffle d’azur"] = {
218498,
218500,
411657,
},
["Sauts périlleux : téléportation au centre de commandement du bastion Gangrâme"] = {
218499,
},
["Frappes récursives"] = {
218502,
218503,
218508,
225135,
225736,
225739,
},
["Flammes d’Argus"] = {
218507,
},
["Réinitialisation de partie"] = {
218511,
},
["Esprit d’aigle"] = {
218513,
},
["Bond de prédateur"] = {
218514,
218515,
269230,
269231,
269232,
270500,
270502,
270503,
277802,
277804,
277805,
},
["Image de la Légion"] = {
218517,
},
["Tuer la baliste de fortune"] = {
218518,
},
["Sphère de plasma"] = {
218520,
223243,
},
["Coup d’enclume"] = {
218524,
401306,
408533,
408578,
410264,
},
["Géomancien"] = {
218525,
218526,
218527,
},
["Out of Bounds Trigger"] = {
218530,
},
["Dark Storm Cosmetic"] = {
218536,
221588,
221600,
},
["J’ai une pince !"] = {
218538,
},
["J’ai une carapace !"] = {
218540,
},
["J’ai de l’huile !"] = {
218541,
},
["J’ai du sable !"] = {
218542,
},
["Out of Bounds Teleport Cosmetic"] = {
218544,
},
["Déguisement de Jergosh"] = {
218545,
},
["Chevalier de la mort - Mograine"] = {
218547,
218550,
},
["Chevalier de la mort - formation d’ordre"] = {
218548,
},
["Éclaboussure curative"] = {
218549,
},
["Eaux écrasantes"] = {
218555,
218556,
},
["Spire runique"] = {
218562,
},
["Peau d’âme"] = {
218565,
218567,
},
["Doublement funeste"] = {
218571,
218572,
},
["Dernier acte de Kanthor"] = {
218578,
},
["Bulle d’étourdissement"] = {
218579,
218582,
},
["Aeosera Rescue Conversation"] = {
218590,
},
["Chauve-souris : déclencheur général 5 pour les passagers"] = {
218591,
},
["Décharge de fiel de la terreur"] = {
218592,
218594,
},
["Délivrance de la malédiction de l’arbre Tordu"] = {
218593,
},
["Lourde chaîne"] = {
218597,
},
["Vision de chauve-souris"] = {
218598,
},
["Corde au cou de l’innocent"] = {
218599,
},
["Chauve-souris : déclencheur général 10 pour le boss"] = {
218600,
},
["Rayon collecteur de mana"] = {
218601,
},
["Fureur de Mantelours"] = {
218602,
218803,
311736,
},
["Brouillard de la faille d’Aln"] = {
218606,
},
["Griffes du tigre"] = {
218607,
},
["Téléportation de nageur"] = {
218611,
225595,
290399,
290401,
},
["Nourrir le démon"] = {
218612,
},
["Tour détruite 1"] = {
218618,
224901,
224902,
},
["Tour détruite 2"] = {
218619,
224903,
224904,
},
["Coup gangrené"] = {
218620,
241189,
},
["Tourbillon gangrené"] = {
218622,
241096,
241098,
},
["Invocation du cerf-volant de Tak-Tak"] = {
218623,
},
["Stage 2 Scene"] = {
218626,
},
["[DND]"] = {
218628,
},
["Rakeesh donne un ordre à ses serviteurs"] = {
218634,
},
["Double vue - étape 2"] = {
218636,
224983,
},
["Flammes destructrices"] = {
218639,
218651,
248767,
248768,
},
["Tireurs d’élite"] = {
218646,
218647,
218648,
},
["Flamme destructrice"] = {
218652,
248764,
395222,
395224,
395225,
395226,
395227,
395228,
},
["Création d’envoi - Soldats - Chasseur - Tireurs d’élite"] = {
218653,
},
["Formation de soldats - Chasseur - Tireurs d’élite"] = {
218655,
},
["Chair calcinée"] = {
218657,
218659,
264002,
336639,
336640,
1242011,
},
["Last, But Not Least: Quest Accept Private Conversation"] = {
218658,
},
["Cri d’Aria"] = {
218660,
},
["Création d’envoi - Soldats - Chasseur - Forestiers"] = {
218661,
},
["Formation de soldats - Chasseur - Forestiers"] = {
218662,
},
["Pisteurs"] = {
218663,
218664,
218665,
},
["Forestiers"] = {
218666,
218667,
218668,
},
["Calciné"] = {
218669,
227177,
413904,
},
["Championne : Garona Miorque"] = {
218670,
},
["Vagues de lave"] = {
218672,
218674,
218680,
218688,
248758,
248759,
248760,
248761,
},
["Championne : Allari la Dévoreuse d’âmes"] = {
218681,
},
["Champion : Jace Sombretisse"] = {
218682,
},
["Éruption de gangrepointe"] = {
218683,
},
["Élémentaire d’eau"] = {
218689,
218690,
218691,
375049,
},
["Golem arcanique"] = {
218692,
218693,
218694,
},
["Création d’envoi - Soldats - Mage - Golem arcanique"] = {
218695,
},
["Formation de soldats - Mage - Golem arcanique"] = {
218696,
},
["Apprenti"] = {
218699,
218700,
218701,
},
["Adjurateur"] = {
218702,
218703,
218704,
},
["Création d’envoi - Soldats - Mage - Adjurateur"] = {
218705,
},
["Formation de soldats - Mage - Adjurateur"] = {
218706,
},
["Invocation d’une monture : Aeosera"] = {
218707,
},
["Table à rafraîchissements"] = {
218708,
},
["Création d’envoi - Soldats - Druide - Tréant"] = {
218709,
},
["Formation de soldats - Druide - Tréant"] = {
218710,
},
["Proche de la nature"] = {
218711,
},
["Annulation de l’aura d’Aeosera"] = {
218712,
},
["Tréant"] = {
218716,
218717,
218718,
},
["Dryade"] = {
218719,
218720,
218721,
1236556,
},
["Création d’envoi - Soldats - Paladin - Phalangiste de la Main d’argent"] = {
218725,
},
["Formation de soldats - Paladin - Phalangiste de la Main d’argent"] = {
218726,
},
["Création d’envoi - Soldats - Paladin - Templier de la Main d’argent"] = {
218727,
},
["Formation de soldats - Paladin - Templier de la Main d’argent"] = {
218728,
},
["Ecuyer de la Main d’argent"] = {
218729,
218730,
218731,
},
["Phalangiste de la Main d’argent"] = {
218732,
218733,
218734,
},
["Champion de la Main d’argent"] = {
218738,
218739,
218740,
},
["Create Shipment - Troop - Warrior - Stormforged Valajar"] = {
218742,
},
["Formation de soldats - Guerrier - Valarjar forge-foudre"] = {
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
["Flaque de corruption"] = {
218759,
294503,
294504,
},
["Incinération de masse"] = {
218763,
},
["Sortie du caveau du Nexus"] = {
218764,
},
["Ensemble : armure de plaques gangreforgée"] = {
218766,
},
["Ensemble : cotte de mailles gangrenées"] = {
218767,
},
["Ensemble : armure du suaire gangrené en cuir"] = {
218768,
},
["Ensemble : armure gangrimprégnée en étoffe"] = {
218769,
},
["Gangreforge"] = {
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
["Parchemins de Meitre"] = {
218773,
},
["Invocation de sphères de plasma"] = {
218774,
},
["Collecte possible"] = {
218779,
},
["Aspirants valarjar"] = {
218781,
218782,
218783,
},
["Valarjar forge-foudre"] = {
218784,
218785,
218786,
},
["Vierge guerrière"] = {
218787,
218788,
218789,
},
["Vierge guerrière valkyra"] = {
218790,
218791,
218792,
},
["Protection d’Elune"] = {
218798,
218804,
},
["Transpiration sanglante"] = {
218799,
},
["Fiery Visual"] = {
218802,
},
["Rédemption d’Elune"] = {
218805,
},
["Appel de la nuit"] = {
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
["Invocation de chauve-souris fiel de la terreur"] = {
218810,
218811,
},
["Bond tempétueux"] = {
218814,
},
["Grand cerf des confins de la Tempête"] = {
218815,
221672,
},
["Nœud de lignes telluriques"] = {
218817,
},
["Dragon Attack Conversation"] = {
218818,
},
["Collecte d’énergie tellurique"] = {
218819,
218830,
},
["Regard des Val’kyrs"] = {
218822,
218834,
218835,
218836,
218850,
218877,
},
["Ordalie"] = {
218826,
},
["Énergie tellurique déjà recueillie"] = {
218827,
},
["Activation de tous les nœuds de lignes telluriques"] = {
218828,
},
["Force Player to Play Dragon Attack Conversation"] = {
218833,
},
["Eclipse arcanique"] = {
218838,
},
["Désactivation de tous les nœuds de lignes telluriques"] = {
218839,
},
["Boost 2.0 [DeathKnight|Unholy] - Advanced Combat A - Watcher"] = {
218840,
},
["Boost 2.0 [DeathKnight|Unholy] - Advanced Combat B - Watcher"] = {
218841,
},
["Activation d’illusions"] = {
218843,
218848,
},
["Veille lancétoile"] = {
218844,
218845,
},
["Énergie au maximum"] = {
218847,
},
["Needlerock Wrapup Conversation"] = {
218849,
},
["Dégâts de Bond tempétueux"] = {
218851,
},
["Cosmetic Arrival"] = {
218852,
},
["Boost 2.0 - Player Death Fake"] = {
218854,
},
["Ruée de la tempête"] = {
218855,
218856,
218857,
218859,
},
["Timirgos trouvé"] = {
218860,
},
["Appât arcanique"] = {
218861,
},
["Déflagration illusoire"] = {
218862,
},
["Sol pestiféré"] = {
218866,
218878,
},
["Kill Credit - Objective Complete"] = {
218870,
},
["Gémissement perdu"] = {
218871,
},
["Fin de Clairvoyance"] = {
218873,
},
["Chen Brune d’Orage"] = {
218874,
218876,
},
["Malédiction murmurée"] = {
218875,
},
["Mancie"] = {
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
["Déclencheur : invocation du roi-singe"] = {
218882,
},
["Déclencheur : invocation de Pétale de l’Eté"] = {
218883,
},
["Flammes de diablotin"] = {
218888,
},
["Ours de guerre des confins de la Tempête"] = {
218891,
221671,
},
["Lire le message codé"] = {
218893,
},
["Monture terrestre d’aventure JcJ"] = {
218901,
},
["Effort de guerre concentré"] = {
218904,
},
["Création d’envoi - Soldats - Chasseur de démons - Myrmidon naga"] = {
218905,
},
["Formation de soldats - Chasseur de démons - Myrmidon naga"] = {
218906,
},
["Effusion"] = {
218907,
218912,
218913,
},
["Création d’envoi - Soldats - Chasseur de démons - Furie illidari"] = {
218908,
},
["Formation de soldats - Chasseur de démons - Furie illidari"] = {
218909,
},
["Guerrier cendrelangue"] = {
218914,
218915,
218916,
},
["Myrmidon naga"] = {
218917,
218918,
218919,
298291,
},
["Adepte illidari"] = {
218921,
218922,
218923,
},
["Furie illidari"] = {
218924,
218925,
218926,
},
["Grâce naturelle"] = {
218927,
219009,
219023,
},
["Fin de conversation"] = {
218929,
},
["Nova du chaos surpuissante"] = {
218930,
219824,
219846,
},
["Lames jumelles du Trompeur"] = {
218932,
218933,
218936,
},
["Rayon final de poste tellurique"] = {
218935,
},
["Créer une conversation TH"] = {
218937,
218939,
262068,
309810,
},
["Fléau"] = {
218943,
240854,
240862,
258203,
275168,
289539,
317511,
355853,
},
["Piège illusoire"] = {
218944,
218948,
223311,
},
["Initialisation de Timirgos"] = {
218945,
},
["Effacer Timirgos"] = {
218946,
},
["Intro du scénario du Tréfonds"] = {
218949,
},
["A Time to Reflect Kill Credit"] = {
218952,
},
["Rayon supérieur de poste tellurique"] = {
218957,
},
["Serre-tempête"] = {
218964,
},
["Mélodie de Mylune"] = {
218965,
219192,
},
["Réanimation de goules"] = {
218968,
},
["Mélodie de Mylune - Invocation de bestiole"] = {
218976,
},
["Glyphe de carapace cramoisie"] = {
218979,
225525,
},
["Carapace cramoisie"] = {
218983,
},
["Peinture fragile"] = {
218986,
},
["Sons de l’attaque auto de Chênecœur"] = {
218987,
218993,
},
["Glyphe de carapace gelée"] = {
218989,
225524,
},
["Carapace gelée"] = {
218991,
351762,
},
["Monture volante d’aventure JcJ"] = {
218994,
},
["Conversation : introduction du bloc D"] = {
218995,
},
["Coup de bougie !"] = {
219002,
},
["Réanimation de goules - Aura"] = {
219005,
},
["Fissure de flammes"] = {
219013,
219048,
219056,
219059,
248770,
248771,
248772,
},
["Transformation - bâton de berger"] = {
219021,
},
["Armure résolue"] = {
219024,
},
["Armure vulnérable"] = {
219025,
},
["Afflux de sang"] = {
219033,
219034,
219035,
219037,
465237,
465240,
1236822,
},
["Portail d’aspiration du Vide"] = {
219036,
},
["Champ affaiblissant"] = {
219038,
219042,
219043,
219044,
},
["Étreinte maternelle"] = {
219045,
219068,
227351,
},
["Sur les traces des Mörgestran : abandon"] = {
219050,
228622,
},
["Visuel du crochet mural"] = {
219063,
},
["Marque de la sentinelle"] = {
219064,
},
["Conduire le véhicule d’artillerie"] = {
219066,
246102,
},
["Invocation de traqueur de Rayon accablant"] = {
219067,
219074,
},
["FEU !"] = {
219072,
219080,
1217254,
1217258,
1218416,
1218417,
1218422,
1224131,
},
["Lumière éblouissante"] = {
219075,
219077,
219100,
},
["Salve tournoyante"] = {
219081,
},
["Mylune's Melody - AoE Critter Check"] = {
219082,
},
["Du port à la grotte"] = {
219086,
},
["Du port à la terre"] = {
219089,
},
["Glyphe du chemin forestier"] = {
219093,
225533,
},
["Chemin forestier"] = {
219094,
},
["Augmentation de puissance"] = {
219096,
},
["Réduction de puissance"] = {
219097,
},
["Mylune's Melody - AoE Critter Despawn"] = {
219099,
},
["Œil des ténèbres"] = {
219112,
219118,
249067,
249068,
},
["Bouclier tranchant"] = {
219115,
219122,
},
["Malédiction d’agonie"] = {
219119,
431691,
448443,
},
["Cosmetic Portal Visual"] = {
219124,
},
["Vomi de poisson"] = {
219126,
},
["Cible d’artillerie"] = {
219127,
},
["Balayage surpassant"] = {
219128,
222469,
},
["Effacer la cible d’artillerie"] = {
219130,
},
["Bassin de grâce"] = {
219135,
219136,
},
["Dévorer la grue"] = {
219137,
},
["Activer le gangrecristal"] = {
219144,
},
["Jet de camelote"] = {
219146,
1245381,
},
["Grâce de Malorne"] = {
219147,
},
["Attraction de Mal’Dreth"] = {
219148,
},
["Kobold Scavenger Cosmetic"] = {
219149,
},
["Masque de Grimm"] = {
219150,
221071,
},
["Siphon d’énergie gangrenée"] = {
219151,
},
["Force gangrenée"] = {
219153,
387338,
},
["Goules"] = {
219154,
219155,
219156,
},
["12e anniversaire de WoW"] = {
219159,
},
["Suivi de haut fait"] = {
219163,
},
["Création d’envoi - Soldats - Chevalier de la mort - Geists"] = {
219168,
},
["Formation de soldats - Chevalier de la mort - Geists"] = {
219169,
},
["Création d’envoi - Soldats - Chevalier de la mort - Ravageur d’ébène"] = {
219170,
},
["Formation de soldats - Chevalier de la mort - Ravageur d’ébène"] = {
219172,
},
["Sécrétion des ombres"] = {
219176,
219178,
219180,
249069,
249070,
249071,
},
["Glyphe de l’étable redoutable"] = {
219183,
225538,
},
["Etable redoutable"] = {
219184,
},
["Chevaliers d’ébène"] = {
219185,
219186,
219187,
},
["Champions d’ébène"] = {
219188,
219189,
219191,
},
["Choc de griffe"] = {
219190,
278371,
},
["Redoutable"] = {
219197,
},
["Déflagration scintillante"] = {
219200,
219204,
219205,
219206,
219207,
277464,
},
["Invocation de dragons féeriques"] = {
219201,
},
["Destruction du grappin"] = {
219203,
},
["Tenir des fusils"] = {
219208,
},
["Charge d’émeraude"] = {
219209,
219210,
219261,
219372,
219373,
219408,
},
["Invocation du gardien Remulos"] = {
219211,
},
["Glyphe de bestiolifice"] = {
219213,
225550,
},
["Bestiolifice"] = {
219214,
},
["Course dans le vent"] = {
219222,
219223,
},
["Velen donne un ordre à l’élu de la Lumière"] = {
219224,
},
["The Raven's Eye: Chat Emote from Quest Accept Conversation"] = {
219225,
},
["Pièce d’or"] = {
219232,
1214649,
},
["Arc de pièce d’or"] = {
219236,
},
["Ricochet sanglant"] = {
219237,
219239,
219240,
219242,
},
["Lame noircie"] = {
219238,
},
["Crédit de haut fait"] = {
219241,
220169,
220171,
232699,
232700,
314181,
366295,
1223307,
},
["Double ténébreux"] = {
219243,
219244,
219245,
219251,
},
["Case"] = {
219246,
219250,
219262,
251308,
251313,
272971,
},
["Diversion coûteuse"] = {
219256,
},
["Surcharge de furie-de-glace"] = {
219271,
},
["Aura du heaume"] = {
219273,
},
["Fixation de Désordre"] = {
219274,
},
["Epaule gauche"] = {
219276,
},
["Epaule droite"] = {
219277,
},
["Cuirassement"] = {
219279,
434522,
},
["Scenario Start Conversation"] = {
219280,
},
["Promesse de calamité"] = {
219292,
},
["Dresseur cuirassé"] = {
219298,
},
["Décharge répulsive"] = {
219299,
},
["Voleurs"] = {
219300,
219301,
219302,
},
["Bandits défias"] = {
219303,
219304,
219305,
},
["Regard vers le haut"] = {
219306,
219315,
},
["Charge inexorable"] = {
219307,
},
["Mise à jour d’objectif de Velen"] = {
219309,
},
["Taran Zhu invoqué récemment"] = {
219311,
},
["Projectile d’aura du heaume"] = {
219312,
},
["Création d’envoi - Soldats - Voleur - Voleurs défias"] = {
219313,
},
["Formation de soldats - Voleur - Voleurs défias"] = {
219314,
},
["Projectile d’aura d’épaule gauche"] = {
219317,
},
["Projectile d’aura d’épaule droite"] = {
219318,
},
["Duellistes"] = {
219319,
219320,
219321,
},
["Pirates"] = {
219322,
219324,
219326,
},
["Création d’envoi - Soldats - Voleur - Duellistes"] = {
219330,
},
["Formation de soldats - Voleur - Duellistes"] = {
219332,
},
["Dessous de table"] = {
219337,
},
["Téléportation : bastion de Baradin"] = {
219338,
},
["Trait de gangregivre"] = {
219341,
},
["Champ de pluie de balles"] = {
219342,
},
["7.0 - Class Hall - All - Armaments"] = {
219343,
},
["Mâchouilleur d’os"] = {
219346,
219347,
},
["Toiles caustiques"] = {
219364,
219366,
448346,
},
["Instinct maternel"] = {
219370,
},
["Boule d’araignées"] = {
219374,
219375,
},
["Appel des aigles"] = {
219376,
219377,
219380,
},
["Visuel d’œil de Dalaran"] = {
219391,
},
["Piqué de l’aigle"] = {
219397,
390241,
390253,
390278,
},
["Vaillance de commandant"] = {
219410,
219565,
219567,
219568,
219634,
219650,
},
["Déchirement dimensionnel"] = {
219415,
457025,
},
["Marque du punisseur"] = {
219427,
219428,
219429,
219430,
219433,
},
["Aura d’échelle de Hati"] = {
219435,
},
["Grimoire de la Shivarra"] = {
219437,
225556,
},
["The Raven's Eye: Private Conversation"] = {
219438,
},
["Kramer Test MC Summon"] = {
219439,
},
["Grimoire du Seigneur du Vide"] = {
219446,
},
["Semis"] = {
219448,
223210,
223213,
226504,
226505,
},
["Grimoire de l’abyssal"] = {
219460,
225553,
},
["Canalisation de demoiselle de cristal"] = {
219465,
},
["Grimoire du garde-courroux"] = {
219468,
225559,
},
["Invocation d’orbes explosifs"] = {
219469,
},
["Eternal Unrest: Ghost Spawn Visual"] = {
219473,
},
["Balayeur"] = {
219475,
219477,
219482,
219483,
219488,
219496,
219498,
},
["Infernal gangre-lié"] = {
219479,
},
["Tenue du Voile d’hiver jetable"] = {
219485,
222368,
},
["Déclencheur de zone d’explosion d’illusions"] = {
219489,
},
["Explosion suicidaire d’illusion"] = {
219491,
},
["Œil clos"] = {
219494,
254568,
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
["Blizzard de gangregivre"] = {
219505,
219506,
},
["Nova de Sombrecœur"] = {
219507,
},
["L’assemblée des Tisse-Rêves : abandon"] = {
219508,
},
["Éclair crépitant du Buffle"] = {
219509,
219511,
},
["Glyphe d’éclair crépitant du Buffle"] = {
219510,
},
["Éclair crépitant de la Grue"] = {
219512,
219514,
},
["Artifact Upgrade Transition Test - 4 - Arms Warrior"] = {
219516,
},
["Rakeesh réagit aux portails"] = {
219517,
219667,
},
["Dur dur d’être diablotin"] = {
219519,
},
["Invocation d’un seigneur du courroux gangre-lié"] = {
219522,
219541,
219576,
},
["Griffes venimeuses"] = {
219523,
255754,
255894,
255895,
450441,
450442,
},
["Peste pourrissante"] = {
219524,
412990,
},
["Salutations d’Arluin - phasé"] = {
219526,
},
["Insigne des Valarjar"] = {
219527,
228617,
240032,
241226,
1249738,
},
["Insigne des Tisse-Rêves"] = {
219528,
228614,
240033,
241223,
1249744,
},
["Insigne de la cour de Farondis"] = {
219529,
228613,
240034,
241222,
1249745,
},
["Insigne de la tribu de Haut-Roc"] = {
219530,
228615,
240035,
241224,
1249742,
},
["Insigne des Gardiennes"] = {
219531,
228618,
240036,
241221,
1249736,
},
["Insigne des Souffrenuit"] = {
219532,
228616,
240037,
241225,
1249739,
},
["Pilier lumineux"] = {
219538,
},
["Lancer de goutte de cauchemar"] = {
219539,
219545,
219566,
},
["Dialogue de fin de quête - Arluin"] = {
219543,
},
["Dialogue de début - Arluin"] = {
219547,
},
["Niskara - Odyn - tête qui parle 01"] = {
219550,
},
["Conversation - Aegis Turn-In"] = {
219552,
},
["Feuillage tourmenteur"] = {
219554,
219579,
},
["Glyphe de grâce de Yu’lon"] = {
219557,
225547,
},
["Grâce de Yu’lon"] = {
219558,
414131,
414143,
},
["Recherche de Timirgos"] = {
219564,
},
["Lancer de camelote"] = {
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
["Aura de leurre d’Image de Mimiron"] = {
219570,
},
["Explosion mortelle de gangregivre"] = {
219571,
},
["Lancer de diablotin gangreflamme"] = {
219575,
241917,
241918,
},
["Bave d’ombre"] = {
219577,
},
["Celui-là est à moi !"] = {
219578,
219590,
219637,
219640,
219652,
460154,
},
["Pollen tourmenteur"] = {
219580,
},
["Un éternel tourment : Projectile d’âme 02"] = {
219581,
},
["Un éternel tourment : Projectile d’âme 01"] = {
219582,
},
["Legion Invader Spawn Visual (Crash to Ground)"] = {
219584,
},
["Implosion de gangreflamme"] = {
219586,
241919,
},
["Effet d’explosion de trogg"] = {
219587,
},
["Calcination"] = {
219589,
219594,
238150,
402052,
402053,
467454,
},
["Effondrement des fondations"] = {
219591,
219600,
332197,
332241,
},
["Glyphe de calcination"] = {
219592,
225546,
},
["Lancer de diablotin entourloupeur"] = {
219593,
241921,
},
["Débloquer les quêtes de Mimiron"] = {
219599,
},
["Chasse-neige"] = {
219601,
219602,
219610,
219612,
219625,
},
["Réputation du boss du donjon des Valarjar"] = {
219605,
},
["Explosion de Troggs"] = {
219606,
},
["Réputation du boss du donjon de la tribu de Haut-Roc"] = {
219607,
},
["Réputation du boss du donjon des Gardiennes"] = {
219609,
},
["Infusion tellurique"] = {
219611,
219836,
225976,
226002,
},
["Aura de proximité de Rax"] = {
219613,
},
["Complètement détraqué !"] = {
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
["Création d’envoi - Soldats - Démoniste - Diablotin - didacticiel"] = {
219621,
},
["Potion expérimentale"] = {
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
["Lance de corruption éruptive"] = {
219627,
},
["Glyphe de métamorphose monumentale"] = {
219630,
225545,
},
["Allumer la mèche"] = {
219631,
223215,
268412,
428464,
441545,
},
["Métamorphose monumentale"] = {
219632,
219641,
},
["Roquettes C-HA-0S"] = {
219635,
219639,
219833,
219838,
},
["Corruption éruptive"] = {
219636,
},
["Destruction !"] = {
219642,
226243,
},
["DESTRUCTIOOOOON !!!"] = {
219649,
},
["Ulduar Final Boss Conversation"] = {
219658,
},
["Invocation des marionnettes d’Helcular"] = {
219660,
},
["Don de pièces détachées"] = {
219662,
},
["Armes héroïques"] = {
219663,
222351,
},
["Donner l’échangeur d’essence"] = {
219664,
},
["Corruption maîtrisée"] = {
219665,
219675,
},
["Poser la charge"] = {
219666,
},
["Oubli fantomatique"] = {
219670,
},
["Addie Pétibourbe"] = {
219671,
},
["Etat de cristal"] = {
219672,
},
["Glyphe de bang éclair"] = {
219678,
225549,
},
["Annulation de l’aura de l’œil"] = {
219684,
},
["Cosmetic Nightborne Small Arcane Bomb"] = {
219685,
},
["Invocation de cristal cauchemardesque"] = {
219695,
},
["Eredar Sorcerer Vehicle Visual"] = {
219696,
},
["Attaque d’Emmarel"] = {
219698,
219699,
},
["Invocation d’Emmarel Ombregarde"] = {
219700,
},
["Deciphering the Letter: Client-Side Scene"] = {
219701,
},
["Invocation de sœurs"] = {
219702,
219703,
219704,
},
["Portail démoniaque vers Dalaran"] = {
219705,
221318,
},
["Conversation : scénario de fin"] = {
219706,
219927,
},
["Test - Asservir"] = {
219707,
},
["Crâne de démon"] = {
219708,
358909,
},
["Legion Invader Spawn Visual (Sisters)"] = {
219709,
},
["Remise de l’artéfact érodé"] = {
219710,
},
["Ames touchées par la magie gangrenée"] = {
219714,
},
["Terre assombrie"] = {
219717,
219718,
},
["Étreinte d’horreur"] = {
219719,
219720,
},
["Laisser traîner ses oreilles"] = {
219722,
},
["Campagne : didacticiel - soldats créés"] = {
219728,
},
["Formation de soldats - Démoniste - Diablotin - Didacticiel"] = {
219732,
},
["Charge de la nature"] = {
219733,
219734,
219735,
219736,
219737,
219738,
},
["Création d’envoi - Soldats - Chaman B - Élémentaires inférieurs - didacticiel"] = {
219743,
},
["Glyphe d’âmes touchées par le mana"] = {
219744,
225529,
},
["Formation de soldats - Chaman - Élémentaires inférieurs - didacticiel"] = {
219745,
},
["Ames touchées par le mana"] = {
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
["Sujet : Calia Menethil"] = {
219756,
},
["Sujet : grande prêtresse Ishanah"] = {
219757,
},
["Sujet : Zabra Hexx"] = {
219758,
},
["Sujet : Yalia Sage Murmure"] = {
219759,
},
["Sujet : rejeton de Lumière"] = {
219761,
},
["Sujet : Mariella Ward"] = {
219762,
},
["Sujet : Natalie Seline"] = {
219763,
},
["Sujet : Alonsus Faol"] = {
219764,
},
["Création d’envoi - Soldats - Moine - Niuzao - Initié du Buffle - didacticiel"] = {
219765,
},
["Formation de soldats - Moine - Elève de Niuzao - Initié du Buffle - didacticiel"] = {
219766,
},
["Conversation de Marchevallon 2"] = {
219768,
},
["Conversation de Marchevallon 3"] = {
219769,
},
["Conversation de Marchevallon 4"] = {
219770,
},
["Conversation de Marchevallon 1"] = {
219771,
},
["Santé mentale préservée"] = {
219772,
},
["Sort de couverture - branche cristallisée"] = {
219773,
},
["Création d’envoi - Soldats - Guerrier - Aspirant valarjar - didacticiel"] = {
219776,
},
["Formation de soldats - Guerrier - Aspirant valarjar - didacticiel"] = {
219777,
},
["Invocation d’un marchevallon"] = {
219778,
},
["Marche des damnés"] = {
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
["Marche de l’immunité maudite"] = {
219780,
},
["Création d’envoi - Soldats - Voleur - Bandits - didacticiel"] = {
219781,
},
["Formation de soldats - Voleur - Bandits - didacticiel"] = {
219782,
},
["Création d’envoi - Soldats - Paladin - Ecuyers de la Main d’argent - didacticiel"] = {
219783,
},
["Formation de soldats - Paladin - Ecuyers de la Main d’argent - didacticiel"] = {
219784,
},
["Angoisse libérée"] = {
219785,
},
["Ossuaire"] = {
219786,
219788,
},
["Création d’envoi - Soldats - Mage - Élémentaires d’eau - didacticiel"] = {
219787,
},
["Formation de soldats - Mage - Élémentaires d’eau - didacticiel"] = {
219789,
},
["Création d’envoi - Soldats - Chasseur - Archers - didacticiel"] = {
219790,
},
["Formation de soldats - Chasseur - Archers - didacticiel"] = {
219791,
},
["Création d’envoi - Soldats - Druide - Tréant - didacticiel"] = {
219792,
},
["Formation de soldats - Druide - Tréant - didacticiel"] = {
219793,
},
["Vol souterrain"] = {
219794,
219795,
219798,
},
["Création d’envoi - Soldats - Chasseur de démons - Guerriers cendrelangues - didacticiel"] = {
219796,
},
["Formation de soldats - Chasseur de démons - Guerriers cendrelangues - didacticiel"] = {
219797,
},
["Éruption corrompue"] = {
219799,
219800,
219804,
219805,
},
["Création d’envoi - Soldats - Chevalier de la mort - Goules - didacticiel"] = {
219801,
},
["Formation de soldats - Chevalier de la mort - Goules - didacticiel"] = {
219802,
},
["Projection de glace"] = {
219803,
},
["Initialisation - Héroïque"] = {
219806,
},
["Chronomate"] = {
219808,
},
["Tombe"] = {
219809,
},
["Absorption de tellurium"] = {
219813,
},
["Orbes temporels"] = {
219815,
},
["Bombe à mèche courte"] = {
219817,
219997,
219999,
220000,
220001,
},
["Déclencheur de zone de navire"] = {
219822,
},
["Cosmetic Nightborne Large Arcane Bomb"] = {
219825,
},
["Je suis sur un bateau !"] = {
219828,
},
["Scène du sceptre de démoniste"] = {
219829,
},
["Sceptre de Sargeras"] = {
219839,
},
["Lumière d’A’dal"] = {
219840,
},
["Invocation d’hippogriffe de monte"] = {
219844,
222257,
222258,
222259,
222260,
},
["Puissance de la Main d’Argent"] = {
219853,
},
["Lien avec un feu follet"] = {
219856,
},
["Ascension de fantôme purifié"] = {
219857,
},
["Recherche de victime"] = {
219867,
},
["Victime découverte"] = {
219868,
},
["Crédit de mort : Gul’dan écouté"] = {
219870,
},
["Cristal de focalisation gangrené"] = {
219871,
},
["Saut vers la victime"] = {
219872,
},
["Aura de révérence"] = {
219873,
},
["Vol vers le final"] = {
219877,
219917,
},
["Acolyte"] = {
219878,
219879,
219880,
},
["Plantation de graine onirique"] = {
219881,
224471,
},
["Création d’envoi - Soldats - Prêtre - Parangons"] = {
219886,
},
["Formation de soldats - Prêtre - Parangons"] = {
219887,
},
["Création d’envoi - Soldats - Prêtre - Acolytes - didacticiel"] = {
219888,
},
["Formation de soldats - Prêtre - Acolytes - didacticiel"] = {
219889,
},
["Zélote"] = {
219896,
219897,
219898,
},
["Zélote sombre"] = {
219899,
219900,
219901,
},
["Création d’envoi - Soldats - Prêtre - Zélotes sombres"] = {
219903,
},
["Formation de soldats - Prêtre - Zélotes sombres"] = {
219905,
},
["Aura de profanation"] = {
219909,
},
["Profaner"] = {
219911,
},
["[DND] Leave"] = {
219912,
223913,
272703,
272781,
},
["Abandonner la quête - Démoniste Dest - Rituel raté"] = {
219918,
219919,
},
["Surcharge du portail"] = {
219920,
219923,
},
["Lancer le légume"] = {
219921,
},
["Véhicule de lancer de légume"] = {
219922,
},
["Impact de légume"] = {
219924,
},
["Éclaboussure de ragoût"] = {
219925,
},
["Légume en main"] = {
219928,
},
["Annuler Légume en main"] = {
219931,
},
["Véhicule de lancer de crabe"] = {
219933,
},
["Météore d’ombre"] = {
219934,
219939,
219940,
219944,
223066,
223119,
},
["Lancer le crabe"] = {
219935,
},
["Impact de crabe"] = {
219936,
},
["Crabe en main"] = {
219937,
},
["Annuler Crabe en main"] = {
219938,
},
["Conversation de Marchevallon 5"] = {
219942,
},
["Véhicule de lancer de céréales"] = {
219945,
},
["Lancer les céréales consistantes"] = {
219946,
},
["Impact de céréales"] = {
219947,
},
["Céréales en main"] = {
219948,
},
["Annuler Céréales en main"] = {
219949,
},
["Maintien de l’invocation d’un marchevallon"] = {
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
["Marque de Baldrazar"] = {
219957,
219958,
},
["Marque explosive"] = {
219959,
374567,
374570,
374582,
},
["Esprit brisé"] = {
219963,
321966,
405631,
410246,
410833,
1272143,
},
["Lancer la quête : mère Ozram"] = {
219969,
},
["Étude des armes prodigieuses"] = {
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
["Consommer le médaillon calciné"] = {
219977,
},
["Explosion pyrotechnique gangrenée"] = {
219980,
},
["Forcer l’incantation d’Explosion pyrotechnique gangrenée"] = {
219981,
},
["Griffure abominable"] = {
219987,
},
["Invocation du canonnier Dargal"] = {
219989,
220009,
228199,
},
["Blessure abominable"] = {
219991,
},
["Invocation du commandant Jarod Chantelombre"] = {
219993,
219994,
220055,
220056,
226685,
226686,
},
["Cosmetic Cannibalize"] = {
219996,
},
["Chroniqueuse"] = {
219998,
},
["Pose de pièges statiques"] = {
220002,
220003,
},
["Harmonisation arcanique"] = {
220004,
},
["Harmonisation du givre"] = {
220007,
411649,
},
["Tornade de poissons"] = {
220008,
},
["Bulle magique"] = {
220014,
},
["Barrière d’annulation magique"] = {
220015,
},
["Bulle de vol flottante"] = {
220019,
228185,
},
["Ping d’Iadreth - En combat"] = {
220020,
},
["Banquet des Entrailles"] = {
220021,
220025,
},
["La magie du vol"] = {
220023,
},
["Fin de quête"] = {
220026,
228899,
},
["Décharge d’énergie tellurique"] = {
220027,
},
["Annuler l’invocation de Jace"] = {
220028,
},
["Décharge explosive (longue)"] = {
220029,
},
["Décharge explosive (moyenne)"] = {
220030,
},
["Décharge explosive (courte)"] = {
220031,
},
["Ping d’Iadreth - Plaisanterie"] = {
220033,
},
["Récupération d’artéfact arcanique"] = {
220034,
},
["Artéfact arcanique"] = {
220035,
},
["Chèvre en train de manger"] = {
220036,
},
["Conversation: Communication Orbs"] = {
220038,
},
["Restauration de barrière"] = {
220039,
},
["Barrière de la Congère"] = {
220041,
},
["Drogbar Fishing Vendor Cosmetic"] = {
220042,
},
["Charge conductrice"] = {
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
["Téléportation : cour des Etoiles"] = {
220052,
},
["Suppression des auras de barrière"] = {
220054,
},
["Invocation de Jarod et d’une monture"] = {
220057,
},
["Image de Khadgar"] = {
220061,
},
["Illusion améliorée"] = {
220063,
},
["Pouls de l’artéfact du rivage Érodé"] = {
220068,
},
["Artéfact érodé"] = {
220069,
},
["La statue s’éveille"] = {
220072,
},
["Gelée du Vide"] = {
220074,
1246983,
1246985,
},
["Ping Boros"] = {
220077,
},
["Bris de sort"] = {
220081,
},
["Grondement de tonnerre"] = {
220082,
263365,
358637,
358638,
},
["Malédiction d’Ursaaj"] = {
220084,
},
["Vaporisation stagnante"] = {
220089,
},
["Conversation - Rogers Walk"] = {
220090,
220091,
},
["Renforcement de givre"] = {
220092,
},
["Renforcement de feu"] = {
220093,
397220,
},
["Barrage de Flèches multiples"] = {
220096,
},
["Brumes pourrissantes"] = {
220097,
220100,
220102,
220105,
},
["Emmarel Shadewarden AoE Dummy"] = {
220099,
},
["Exposition arcanique"] = {
220114,
1292204,
1298978,
},
["Harnais de ralezan"] = {
220123,
220124,
220218,
},
["Aide de l’archimage Modera"] = {
220126,
},
["Détonateur"] = {
220131,
},
["Pose de bombes"] = {
220137,
220215,
220216,
220217,
474546,
1233414,
},
["Evènement - Saluer les dragons"] = {
220142,
},
["Taillade en spirale"] = {
220148,
220192,
},
["Une diversion retentissante : chrono d’explosion"] = {
220149,
},
["Ailes sables"] = {
220158,
},
["Décharge massive"] = {
220162,
},
["Saut hurlant"] = {
220163,
220167,
},
["Heurt violent"] = {
220168,
},
["Championne : Valeera Sanguinar"] = {
220172,
},
["Changement croisé"] = {
220175,
},
["Couverture des ombres"] = {
220180,
},
["Bananes d’or"] = {
220181,
},
["Invocation de Rapido"] = {
220182,
},
["Appel à l’aide de Nobundo"] = {
220183,
},
["Aura de visée de Nythendra"] = {
220189,
},
["Flammes ambulantes de Floki"] = {
220190,
},
["Entaille croisée"] = {
220191,
220204,
220220,
},
["Invocation de rejeton de Lumière"] = {
220193,
},
["Plan directeur"] = {
220195,
},
["Flamme ambulante de Floki"] = {
220196,
},
["Heurt arctique"] = {
220197,
220199,
220200,
392709,
},
["Parachute Pack Visual"] = {
220202,
},
["Interaction de Nobundo"] = {
220206,
},
["Rembobinage"] = {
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
["Harnais de ralezans"] = {
220208,
220229,
},
["Amélioration de menace"] = {
220209,
1283720,
},
["Claquement tranchant"] = {
220222,
},
["Heir Kill Credit W/Validator"] = {
220223,
},
["Heir Kill Credit - Force Cast"] = {
220224,
},
["Glyphe d’ailes gangrenées"] = {
220225,
220228,
225527,
},
["Ailes gangrenées"] = {
220230,
231981,
},
["Ailes en lambeaux"] = {
220231,
},
["Invocation d’Astrix"] = {
220235,
},
["Jeunes tortues de guerre mutantes"] = {
220236,
},
["Appât gangrené"] = {
220237,
},
["Glyphe d’ennemis gangrenés"] = {
220240,
225528,
},
["Ennemis gangrenés"] = {
220241,
},
["Glyphe d’ennemis dans l’ombre"] = {
220244,
225530,
},
["Ennemis dans l’ombre"] = {
220245,
},
["Chasse-crocos"] = {
220253,
},
["Play Scene: Cenarius Lost"] = {
220254,
},
["Chute arc-en-ciel"] = {
220255,
},
["Sifflet à hurleuses"] = {
220260,
},
["Contrat d’asservissement de diablotin"] = {
220265,
},
["Contrat des Filles de la Veuve"] = {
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
},
["Baguette de mana sauvage"] = {
220273,
},
["Dialogue de Sylvanas"] = {
220274,
},
["Fin de dialogue de Sylvanas"] = {
220275,
},
["Invocation de traqueur de débris"] = {
220277,
},
["Protecteur de la Lumière"] = {
220278,
},
["Glyphe d’ardeur épuisante"] = {
220279,
225548,
},
["JcJ chacun pour soi"] = {
220282,
},
["Entaille de la Lumière"] = {
220283,
},
["Rogue Sprint Drop Smoke Periodic"] = {
220284,
},
["Pilote de faction"] = {
220286,
},
["Invocation de sans-visage"] = {
220287,
},
["Contrôle mental des Murlocs"] = {
220292,
},
["Secourir Yalia"] = {
220294,
},
["Projection de débris"] = {
220295,
220354,
322943,
322945,
322974,
323432,
346036,
368246,
368247,
369803,
},
["Evènement - Dialogue de Voguenille"] = {
220296,
},
["Munition arcanique"] = {
220297,
220298,
},
["Attiré par les ombres"] = {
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
["Barrière d’énergie gangrenée"] = {
220324,
},
["Ronger la cage"] = {
220326,
},
["Coup de serres en piqué"] = {
220332,
220333,
220336,
},
["Aura de barrière d’énergie gangrenée"] = {
220334,
220353,
},
["Récupération de débris"] = {
220340,
220367,
1247653,
},
["Réinitialisation des objectifs bonus"] = {
220345,
220466,
375900,
},
["Débris dentelés"] = {
220352,
},
["Mort de Skarn"] = {
220355,
},
["Essence de la Lumière"] = {
220356,
},
["Marque de la grue"] = {
220357,
228287,
},
["Frappes du cyclone"] = {
220358,
},
["Le maître-espion prisonnier : invocation de Taoshi"] = {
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
["Malédiction de l’embouchure de Hel"] = {
220366,
},
["Double griffe"] = {
220372,
220376,
},
["Récupération de débris - cosmétique"] = {
220373,
},
["Portail démoniaque vers l’aire de Krasus"] = {
220374,
},
["Remise à zéro des objectifs bonus"] = {
220375,
},
["Expansion de la couvée"] = {
220377,
220386,
220416,
},
["7.0 - Class Hall - All - Seal of Fate"] = {
220380,
},
["Rayon de récupération de débris"] = {
220382,
},
["Appel de visquos ondulant"] = {
220385,
},
["Kalec arrive"] = {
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
["Appel du capitaine"] = {
220399,
220400,
220401,
220402,
220406,
},
["Courant de corruption"] = {
220403,
},
["Boîte à secret"] = {
220407,
},
["Le maître-espion prisonnier : réinitialiser le temps de recharge de Disparition"] = {
220408,
},
["Faveur de Helya"] = {
220409,
220411,
220414,
277062,
277063,
277064,
356892,
356897,
},
["Résolution d’énigme"] = {
220410,
228214,
},
["Chevaucher le lance-bolas"] = {
220413,
},
["Griffes pourfendeuses"] = {
220418,
},
["Boost 2.0 - Healer - Cleanse Infantry Special"] = {
220424,
},
["Boost 2.0 - Cleanse Me"] = {
220425,
},
["Martelage de griffe"] = {
220426,
},
["Motivation de l’équipage"] = {
220428,
220431,
},
["Activer la clé d’invocation"] = {
220430,
},
["Invocation de démon rare"] = {
220432,
},
["Réseau d’anneaux de mage"] = {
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
["Torgnole casse-crâne"] = {
220436,
},
["Lessivage"] = {
220437,
220440,
227783,
227790,
227799,
267973,
},
["Sillage d’ombre"] = {
220441,
},
["Sillage d’ombres"] = {
220443,
329841,
329845,
},
["Mitraille cristalline"] = {
220445,
220523,
},
["Kill Credit: Velen's Vision"] = {
220446,
},
["Interrogation Ping Aura"] = {
220448,
},
["Associer"] = {
220454,
},
["La vision de Velen"] = {
220461,
},
["Éveil de la Lumière"] = {
220473,
220898,
220905,
},
["Explosion de furoncles"] = {
220475,
220476,
220477,
220478,
},
["Intro du scénario du temple du Tigre"] = {
220479,
},
["Destrier de la mort de la Lame d’ébène"] = {
220480,
},
["Orbe déstabilisé"] = {
220481,
220482,
220498,
220500,
220502,
},
["Destrier de la mort de Nazgrim"] = {
220484,
},
["Dragon en colère"] = {
220486,
},
["Destrier de la mort de Trollemort"] = {
220488,
},
["Destrier de la mort de Blanchetête"] = {
220489,
},
["Destrier de la mort de Mograine"] = {
220491,
},
["Toucher occulte"] = {
220492,
},
["Nuage gangrené"] = {
220494,
220495,
231828,
231829,
},
["Dragon heureux"] = {
220496,
},
["Attirer Jorhuttam"] = {
220497,
},
["7.0 DK Order Hall Mount Dummy"] = {
220499,
},
["Échec du Baroud de Nobundo"] = {
220503,
},
["Destrier de la Main d’argent"] = {
220504,
220507,
281296,
},
["Kodo de la Main d’argent"] = {
220505,
},
["Elekk de la Main d’argent"] = {
220506,
},
["7.0 Paladin Order Hall Mount Dummy"] = {
220508,
},
["Tapis de selle totem-de-sang"] = {
220510,
220511,
233046,
},
["Points de vie bas de Roué"] = {
220512,
220573,
},
["Krosus du Voile d’hiver"] = {
220518,
290339,
290341,
290342,
290343,
290345,
290349,
290443,
},
["Échelle : 25%"] = {
220520,
},
["Invocation de décoction"] = {
220522,
},
["Dialogue de Rogers"] = {
220527,
},
["Chercher la bagarre : Gangrerayon"] = {
220528,
},
["Cible touchée"] = {
220529,
220531,
},
["Frappe des doubles crocs"] = {
220530,
},
["Décroissance"] = {
220532,
224433,
},
["Morsure insatiable"] = {
220534,
},
["Animer les mixtures"] = {
220535,
},
["Fin de dialogue de Rogers"] = {
220536,
},
["Créer une flaque de décoctions"] = {
220537,
},
["Invocation de décoction élémentaire"] = {
220544,
},
["Insatiable Bristlefur Cosmetic"] = {
220546,
},
["Druid Root - Ground"] = {
220554,
},
["Chevaucher le sabre-de-mana"] = {
220556,
225401,
},
["Druid Root - Flying Target"] = {
220557,
},
["Invocation de glace"] = {
220571,
251562,
},
["Brume corrompue"] = {
220572,
397795,
},
["Vision de points de vie bas de soigneur"] = {
220574,
},
["Chute de l’ombre"] = {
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
["Prédominance éclatante"] = {
220580,
},
["Éclat projeté"] = {
220583,
},
["Émanation des vents"] = {
220584,
},
["Déflagration stagnante"] = {
220585,
277041,
},
["Chercher la bagarre : téléportation de sortie des égouts"] = {
220588,
},
["Pour Ben"] = {
220589,
},
["Speak Timer 01"] = {
220590,
},
["Speak Timer 02"] = {
220591,
},
["Ouverture de boîte à secret"] = {
220592,
},
["Déblocage d’apparence cachée - voleur, Combat"] = {
220593,
},
["Invocation de Su’esh"] = {
220595,
220614,
},
["Pre-Launch - Funeral - Stormwind - Fly 3"] = {
220598,
},
["Expulsion de poison"] = {
220606,
220608,
220613,
},
["Lecture dans les astres"] = {
220618,
},
["Chargement de la phase du Guet spirituel"] = {
220619,
},
["Marteau de paladin"] = {
220620,
},
["Disparition instantanée de phase personnelle - chasseur"] = {
220621,
},
["Frappe putréfiée"] = {
220622,
277043,
313213,
330697,
},
["Dévorer un démon"] = {
220624,
221254,
},
["Etraeus, l’augure stellaire"] = {
220629,
220630,
},
["Bouclier des pierres"] = {
220631,
},
["Sorcelame Aluriel"] = {
220633,
220634,
},
["Piétinement de gardien"] = {
220635,
},
["Rayon d’éradication"] = {
220639,
220641,
},
["Charge de Neige-Plume"] = {
220643,
},
["Anima des âmes grouillante"] = {
220645,
},
["Auto-étourdissement pour toujours - Emote d’étourdissement"] = {
220649,
},
["Runes de l’assombrissement"] = {
220651,
},
["Invocation de traqueur de Rayon"] = {
220654,
},
["Le crochet de Fauchemoelle"] = {
220655,
},
["Simulacre de Marche-mort"] = {
220658,
},
["Ping Guardian"] = {
220659,
},
["Rempart du Gardien de fer"] = {
220662,
},
["La fleur solaire"] = {
220663,
},
["Chaussures lisses"] = {
220664,
},
["Poudre de fumée"] = {
220665,
257793,
},
["Plume de l’Esprit de la lune"] = {
220670,
},
["Marque du gardien de la clairière"] = {
220676,
},
["Gland de l’Eternel"] = {
220679,
},
["Fureur de Kalecgos"] = {
220680,
220906,
220912,
},
["Desseins du grand architecte"] = {
220681,
},
["Couteaux débilitants"] = {
220682,
},
["Notes de Syriel Tombecroissant : Garde-corbeau"] = {
220683,
},
["Dernier souffle de la forêt"] = {
220684,
},
["Charge du mérinomancien"] = {
220688,
},
["Le dessein des astres"] = {
220690,
},
["Cristal semperardent"] = {
220691,
},
["Légende du roi-singe"] = {
220692,
},
["Souffle du serpent immortel"] = {
220693,
},
["Poing-de-Tempête"] = {
220694,
},
["Secrets perdus du gardien"] = {
220696,
},
["Noble élégant"] = {
220697,
},
["Potion de ruse de Valeera"] = {
220698,
},
["Etincelle de l’exarque déchu"] = {
220699,
},
["Élixir de vitesse de Taoshi"] = {
220700,
},
["Cœur de la Corruption"] = {
220701,
},
["Course sauvage"] = {
220702,
220725,
287510,
},
["Écrits de la fin"] = {
220703,
},
["Bâton des Luminés"] = {
220705,
224310,
},
["Griffe de N’Zoth"] = {
220706,
},
["Le cryptogramme des os brisés"] = {
220708,
},
["Tome des venins surnaturels"] = {
220709,
},
["Codex perdu des Amani"] = {
220710,
},
["Tonique d’agilité de Tess"] = {
220711,
},
["Masse de guerre de Shirvallah"] = {
220712,
},
["Mixture de bataille de Jorach"] = {
220714,
},
["Anneau de la reine noyée"] = {
220715,
},
["Rite de l’Exécutrice"] = {
220718,
},
["Mixture d’esquive de Garona"] = {
220722,
},
["Visage du premier Éveilleur"] = {
220724,
},
["Page du journal d’Aponi"] = {
220726,
},
["Bave brûlante"] = {
220728,
220736,
},
["Le joyau ardent de Sargeras"] = {
220729,
},
["Potion d’énergie inépuisable de Téthys"] = {
220730,
},
["Strom’kar, le Brise-Lame"] = {
220731,
},
["Les tueurs de dragons"] = {
220732,
228132,
},
["Sang ardent du Brise-Monde"] = {
220734,
},
["Déblocage d’apparence cachée - chevalier de la mort, Sang"] = {
220737,
},
["Déblocage d’apparence cachée - chevalier de la mort, Givre"] = {
220740,
},
["Déblocage d’apparence cachée - chevalier de la mort, Impie"] = {
220742,
},
["Déblocage d’apparence cachée - chasseur de démons, Dévastation"] = {
220744,
},
["Déblocage d’apparence cachée - chasseur de démons, Vengeance"] = {
220745,
},
["Parchemin de téléportation : Ravenholdt"] = {
220746,
},
["Tiptog le Perdu - Niveau 3"] = {
221015,
},
["Déblocage d’apparence cachée - druide, Équilibre"] = {
220747,
},
["Déblocage d’apparence cachée - druide, Combat farouche"] = {
220748,
},
["Déblocage d’apparence cachée - druide, Gardien"] = {
220749,
},
["Déblocage d’apparence cachée - druide, Restauration"] = {
220750,
},
["Déblocage d’apparence cachée - chasseur, Maîtrise des bêtes"] = {
220751,
},
["Déblocage d’apparence cachée - chasseur, Précision"] = {
220752,
},
["Déblocage d’apparence cachée - chasseur, Survie"] = {
220753,
},
["Déblocage d’apparence cachée - mage, Arcanes"] = {
220754,
},
["Déblocage d’apparence cachée - mage, Feu"] = {
220755,
},
["Déblocage d’apparence cachée - mage, Givre"] = {
220756,
},
["Déblocage d’apparence cachée - moine, Maître brasseur"] = {
220757,
},
["Déblocage d’apparence cachée - moine, Tisse-brume"] = {
220758,
},
["Déblocage d’apparence cachée - moine, Marche-vent"] = {
220759,
},
["Déblocage d’apparence cachée - paladin, Sacré"] = {
220760,
},
["Déblocage d’apparence cachée - paladin, Protection"] = {
220761,
},
["Déblocage d’apparence cachée - paladin, Vindicte"] = {
220762,
},
["Apparition de renfort héroïque"] = {
220763,
220788,
},
["Pêche au gros"] = {
220764,
220769,
220772,
220775,
},
["Célérité de l’ombre"] = {
220765,
220894,
},
["Déblocage d’apparence cachée - prêtre, Discipline"] = {
220766,
},
["Téléportation : Niskara"] = {
220767,
},
["Déblocage d’apparence cachée - prêtre, Sacré"] = {
220768,
},
["Déblocage d’apparence cachée - prêtre, Ombre"] = {
220770,
},
["Déblocage d’apparence cachée - voleur, Assassinat"] = {
220771,
},
["Déblocage d’apparence cachée - voleur, Finesse"] = {
220773,
},
["Déblocage d’apparence cachée - chaman, Élémentaire"] = {
220774,
},
["Déblocage d’apparence cachée - chaman, Amélioration"] = {
220776,
},
["Déblocage d’apparence cachée - chaman, Restauration"] = {
220777,
},
["Déblocage d’apparence cachée - démoniste, Affliction"] = {
220778,
},
["Déblocage d’apparence cachée - démoniste, Démonologie"] = {
220779,
},
["Déblocage d’apparence cachée - démoniste, Destruction"] = {
220780,
},
["Déblocage d’apparence cachée - guerrier, Armes"] = {
220781,
},
["Déblocage d’apparence cachée - guerrier, Fureur"] = {
220782,
},
["Déblocage d’apparence cachée - guerrier, Protection"] = {
220783,
},
["Livre sur les armes prodigieuses volé"] = {
220784,
},
["Bénédiction du grand redresseur de torts"] = {
220785,
},
["Double écrasement"] = {
220786,
1267082,
},
["Téléportation : Gueule du Brasier infernal"] = {
220787,
},
["Bénédiction de l’esprit de l’aigle activée"] = {
220789,
},
["7.0 World Quests - Launch Faction Quest Unlock"] = {
220790,
},
["Kill Credit: Eagle Blessing"] = {
220791,
},
["Veille de la Lumière"] = {
220792,
220887,
},
["Graff - Invocation de terre sanctifiée"] = {
220793,
},
["Invocation d’Aponi"] = {
220794,
},
["Emmarel Shadewarden Snowfeather AoE Dummy"] = {
220796,
},
["Krosus - gardien familier"] = {
220799,
220802,
220848,
222702,
},
["Les élus"] = {
220803,
220807,
220839,
220840,
},
["Main glacée"] = {
220817,
},
["Glyphe de métamorphose effroyable"] = {
220831,
},
["Veille"] = {
220842,
220843,
382416,
},
["Un PNJ rejoint votre groupe"] = {
220846,
},
["Caisse suspecte"] = {
220856,
},
["Talixae Voluteflamme du Voile d’hiver"] = {
220861,
},
["Roi Barbe-Fond du Voile d’hiver"] = {
220862,
},
["Boîte suspecte"] = {
220865,
},
["Annuler la forme d’esprit"] = {
220869,
},
["Invocation de la forme de vol spirituel"] = {
220870,
220900,
226290,
},
["Illysanna Corvaltus du Voile d’hiver"] = {
220873,
},
["Feu follet de Lumière"] = {
220880,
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
["Téléportation + application d’illusion"] = {
220891,
},
["Téléportation vers la taverne"] = {
220892,
},
["Intro du scénario d’acquisition du chasseur Survie"] = {
220899,
},
["Guardian Stomp Cosmetic Sound"] = {
220902,
},
["Apparition de Tonneraan"] = {
220904,
},
["Disparition de Tonneraan"] = {
220909,
},
["Sol corrompu"] = {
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
["Libération accablante"] = {
220918,
220919,
220922,
},
["Eclosion d’abomination"] = {
220921,
},
["Compagnon animal"] = {
220923,
267116,
},
["Compagnon animal - Misha"] = {
220927,
},
["Compagnon animal - Leokk"] = {
220929,
},
["Renseignements sur la Légion"] = {
220935,
},
["Dagues enduites"] = {
220940,
},
["Poison toxique"] = {
220941,
},
["Regard noir d’ombre"] = {
220949,
},
["Conversation: Save Arator"] = {
220960,
},
["Conversation: Save Delas"] = {
220962,
},
["Coup d’œil pétrifiant"] = {
220963,
},
["Flag Rogue Vault Looted Quest"] = {
220965,
221763,
221765,
},
["Articulations pétrifiées"] = {
220969,
},
["Coup tourbillonnant"] = {
220970,
},
["Invocation d’insecte"] = {
220978,
},
["Mucus gangrené"] = {
220979,
220983,
220984,
221122,
},
["Souffle de mana"] = {
220980,
},
["Invocation d’un assemblage arcanique"] = {
220981,
223651,
},
["Round 1, battez-vous ! : aura de gardien de Calefouette"] = {
220988,
},
["Thal'kiel's Consumption SKULL TEST"] = {
220990,
},
["Vote décisif"] = {
220991,
220992,
},
["Arcaniste Shal’iman - Niveau 3"] = {
220993,
},
["Arcavellus - Niveau 3"] = {
220994,
},
["Brogozog - Niveau 3"] = {
220995,
},
["Capitaine Volo’ren - Niveau 3"] = {
220996,
},
["Seigneur funeste Kazrok - Niveau 3"] = {
220997,
},
["Seigneur infernal - Niveau 3"] = {
220998,
},
["Inquisiteur Tivos - Niveau 3"] = {
220999,
},
["Normantis le Détrôné - Niveau 3"] = {
221000,
},
["Syphonus - Niveau 3"] = {
221001,
},
["Vorthax - Niveau 3"] = {
221002,
},
["Porteguerre Mox’na - Niveau 3"] = {
221003,
},
["Bodash l’amasseur - Niveau 3"] = {
221004,
},
["Ténèbres dévorantes - Niveau 3"] = {
221005,
},
["Gourbière le Cogneur - Niveau 3"] = {
221006,
},
["Shara Souffle-Fétide - Niveau 3"] = {
221007,
},
["Egyl l’Endurci - Niveau 3"] = {
221008,
},
["Fathnyr - Niveau 3"] = {
221009,
},
["Glimar Poing-de-Fer - Niveau 3"] = {
221010,
},
["Hannval le Boucher - Niveau 3"] = {
221011,
},
["Isel le Marteau - Niveau 3"] = {
221012,
},
["Roi sans nom - Niveau 3"] = {
221013,
},
["Thane Irglov - Niveau 3"] = {
221014,
},
["Urgev l’Ecorcheur - Niveau 3"] = {
221016,
},
["Mère des couvées Shu’malis - Niveau 3"] = {
221017,
},
["Cyrilline - Niveau 3"] = {
221018,
},
["Sanaar - Niveau 3"] = {
221019,
},
["Vis’ileth - Niveau 3"] = {
221020,
},
["Kiranys Murmesoir - Niveau 3"] = {
221021,
},
["Perrexx - Niveau 3"] = {
221022,
},
["Skul’vrax - Niveau 3"] = {
221023,
},
["Théryssia - Niveau 3"] = {
221024,
},
["Thondrax - Niveau 3"] = {
221025,
},
["Crochet de main gauche"] = {
221026,
},
["Tir de verrat des villes"] = {
221027,
},
["Décomposition instable"] = {
221028,
221029,
221030,
},
["Verrat des villes ult"] = {
221031,
221032,
},
["Essaim putride"] = {
221033,
221034,
221035,
221036,
},
["7.0 Raid Nightmare Bonus Roll Loot - Boss 01"] = {
221037,
},
["Marque du crochet de verrat des villes"] = {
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
["Saut avec grappin"] = {
221051,
},
["7.0 Raid Nightmare - Bonus Roll Prompt - Boss 06"] = {
221052,
},
["7.0 Raid Nightmare - Bonus Roll Prompt - Boss 07"] = {
221053,
},
["Invocation du crochet de verrat des villes"] = {
221054,
},
["Traction du crochet de verrat des villes"] = {
221055,
},
["Chaîne du crochet de verrat des villes"] = {
221056,
221060,
},
["Force du crochet de verrat des villes"] = {
221058,
},
["Vague de putréfaction"] = {
221059,
265668,
278789,
},
["Inversion du crochet de verrat des villes"] = {
221061,
},
["Choc de marteau"] = {
221069,
266933,
266962,
272188,
},
["Tir de Grimm"] = {
221075,
221076,
},
["Déposer les armes"] = {
221082,
221083,
221084,
432866,
},
["Cosmetic - Human Male Kneeling + Spyglass"] = {
221085,
},
["Cosmetic Eat Cake"] = {
221086,
},
["A la faveur des ténèbres : téléportation vers Hurlevent"] = {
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
["Minuscule danseur sacrenuit illusoire"] = {
221103,
},
["Minuscule danseuse sacrenuit illusoire"] = {
221104,
},
["Invocation de Randril"] = {
221118,
},
["Apparition de gelée"] = {
221123,
},
["Invocation de gelée en renfort"] = {
221124,
},
["Surcharge des Arcanes"] = {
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
["Lancer Le retour de la Légion"] = {
221136,
225763,
},
["Lancer la quête de pré-lancement de Legion"] = {
221137,
},
["Invocation de Saepher"] = {
221138,
},
["Annulation d’aura de Charge brutale"] = {
221142,
},
["Effroi"] = {
221147,
292963,
299966,
302503,
303619,
341492,
404300,
404307,
404310,
450097,
1301354,
1320915,
1329781,
1329859,
},
["Velen à O’ros"] = {
221150,
},
["Velen tient le Cœur de la Lumière"] = {
221152,
},
["Libération du Vide"] = {
221156,
221158,
},
["Mana résiduel"] = {
221157,
227296,
228066,
230140,
230141,
230144,
231935,
232271,
232273,
288443,
357749,
357750,
357751,
},
["Compression du Vide"] = {
221160,
221162,
},
["Quête pour apparence de spécialisation Armes activée"] = {
221161,
},
["Piétinement bondissant"] = {
221163,
221165,
},
["Fulminer"] = {
221164,
},
["Déflagration de mana"] = {
221166,
221174,
},
["Rect Area Fill Bug"] = {
221167,
},
["Quête de Helgar disponible"] = {
221168,
},
["Dispersion !"] = {
221172,
221173,
221189,
221191,
},
["Quitter le groupe de joueurs"] = {
221181,
},
["Tempête temporelle"] = {
221185,
221192,
221194,
435366,
435367,
438549,
},
["Déclencheur de zone du journal de Putricide"] = {
221190,
221195,
},
["Mouton détonant"] = {
221198,
222362,
222529,
224365,
},
["Fouet de l’ombre"] = {
221199,
},
["Crédit de bavardage d’Ymiron"] = {
221201,
},
["Déclencheur de laisse"] = {
221203,
221248,
},
["Vague d’ombres"] = {
221205,
221206,
},
["Je suis le bâton d’Adelee"] = {
221207,
},
["Je suis le journal d’Adelee"] = {
221214,
},
["Pluie de bile"] = {
221215,
221218,
},
["Reconstituer le livre"] = {
221224,
221229,
},
["Arcanist Rescue Kill Credit"] = {
221233,
},
["Donner le planeur de sécurité du portail"] = {
221234,
},
["Choc de fendoir"] = {
221243,
221244,
301818,
},
["Malédiction du garde funeste"] = {
221246,
},
["Clue 02 Conversation"] = {
221252,
},
["AI Cast"] = {
221256,
245758,
245892,
248161,
249811,
251360,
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
341334,
343959,
344099,
344628,
},
["Hourra !"] = {
221257,
311926,
},
["Bravo !"] = {
221258,
261613,
357646,
},
["Invocation de Timolain"] = {
221259,
},
["Téléportation : Shal’Aran"] = {
221260,
222816,
},
["Flux de temps"] = {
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
["Inspecter la caisse"] = {
221263,
},
["Transformation de caisse"] = {
221264,
},
["Arrêt de Nobundo"] = {
221266,
},
["Sélection de capitaine"] = {
221272,
},
["Déclencheur de l’accueil de Su’esh"] = {
221273,
},
["Secourir l’apostat"] = {
221274,
},
["Aventure de Su’esh - portail de sortie"] = {
221275,
},
["Démarrage de Nobundo"] = {
221276,
},
["Appel de bouclier"] = {
221277,
},
["Compagnon animal - Souffleur"] = {
221278,
},
["Cosmetic - Arcane Lightning"] = {
221279,
},
["Compagnon animal - Esprit"] = {
221280,
},
["Kill Credit: Onslaught Apostate"] = {
221281,
},
["Secrets du Kirin Tor"] = {
221282,
221321,
},
["Disparition instantanée de phase personnelle - Démoniste - Tombe de Sargeras"] = {
221286,
},
["Frappe des marées"] = {
221287,
},
["Demande de frappe"] = {
221288,
},
["Vider la jauge de puissance du breuvage - perso."] = {
221291,
},
["Bouclier nocturne"] = {
221292,
},
["Lancer la caisse"] = {
221293,
1259129,
},
["Tree FX Torrent"] = {
221294,
},
["Souffle de glace"] = {
221297,
372051,
372228,
372230,
372765,
372830,
},
["Rempart d’Azzinoth"] = {
221299,
221408,
221414,
},
["O’ros explose"] = {
221301,
},
["Conditionnement mental"] = {
221302,
398077,
},
["Crépitement de tempête de mana"] = {
221305,
},
["Clairvoyance de Leokk"] = {
221310,
221332,
},
["L’imposteur : interaction avec la prise de grappin 01"] = {
221311,
},
["Renforcement apocalyptique"] = {
221315,
221334,
},
["L’imposteur : interaction avec la 1re prise de grappin 02"] = {
221316,
},
["Siphon du Puits de la nuit"] = {
221319,
221340,
},
["Effet spécial d’arbre - Tempête de mana - Crépitement"] = {
221320,
},
["Invocation d’un infernal flamme-spectrale"] = {
221323,
},
["Rugissement brutal"] = {
221328,
},
["Orbe annihilant"] = {
221329,
221333,
221344,
221345,
},
["Invocation de Mariella"] = {
221330,
},
["Mariella est proche"] = {
221331,
},
["Intelligence des Arcanes de l’archimage Vargoth"] = {
221335,
},
["Destruction de pilier"] = {
221338,
},
["Quête acceptée : changement de saison"] = {
221339,
},
["L’imposteur : quête acceptée"] = {
221342,
},
["Paire de lunettes miniature"] = {
221346,
},
["Libération d’énergie du Puits de la nuit"] = {
221347,
},
["Charrrrrrgez !"] = {
221348,
221350,
228826,
228827,
1264243,
},
["Entaille au flanc"] = {
221352,
},
["Rugissement tourmenteur"] = {
221355,
},
["Conversation: War Council"] = {
221359,
},
["Parler à Délas"] = {
221361,
},
["Réprimande"] = {
221362,
},
["Poison de rupture"] = {
221363,
221371,
},
["Désarçonné"] = {
221364,
227474,
269318,
401278,
1295040,
},
["Ourse affamée"] = {
221365,
221367,
},
["Cancel Conversation: War Council"] = {
221366,
},
["Su'esh Ping - Done"] = {
221369,
},
["L’imposteur : SI:7 - phase personnelle non partageable"] = {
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
["Invocation de rats pestiférés"] = {
221377,
},
["Invocation de Satyre"] = {
221379,
},
["Rafale tranchante"] = {
221383,
221384,
},
["On recherche : mort !"] = {
221385,
},
["L’ascension de Skovald"] = {
221387,
221390,
221576,
},
["Montée de gangreflamme"] = {
221388,
221389,
},
["Aspect de Rôde-Falaise"] = {
221392,
},
["Conversation - End of Nightmare Raid Shadow Priest"] = {
221393,
},
["Barrage pyroclaste gangrené"] = {
221394,
230114,
},
["Mue mortelle"] = {
221395,
},
["Capitaine sélectionné"] = {
221396,
222957,
},
["Explosion des rats"] = {
221401,
},
["Explosion de rat"] = {
221406,
},
["Infernal Spawn Cosmetics"] = {
221410,
240367,
},
["Invocation d’un mortier spectral"] = {
221411,
},
["Armée de grenouilles"] = {
221412,
},
["Aspect de worg des tempêtes"] = {
221413,
},
["Aspect de cerf des tempêtes"] = {
221415,
},
["Aspect d’ours de guerre"] = {
221416,
},
["Conversation - Monk Upgrade"] = {
221417,
},
["Inexorable"] = {
221419,
369564,
370086,
372600,
372717,
372775,
372778,
386332,
1248169,
1249646,
},
["UNUSED - Summon Shadow Dagger History Bunny"] = {
221426,
},
["Vision d’Odyn"] = {
221427,
},
["Bat Ping - Return"] = {
221428,
},
["Duplication : Don de Mannoroth"] = {
221439,
221444,
221459,
221610,
},
["Tir de mortier spectral"] = {
221442,
},
["Givre hurlant"] = {
221443,
},
["Appel de la glace"] = {
221446,
373818,
},
["A la faveur des ténèbres/L’imposteur : invocation d’un sniper du SI:7"] = {
221448,
},
["Tyrande approche de Shala’nir"] = {
221449,
},
["Approche du premier objectif (Malf uniquement)"] = {
221450,
},
["UNUSED - Shadow Dagger History - Bunny Talks"] = {
221451,
},
["Premier objectif atteint"] = {
221452,
},
["Sortie du premier objectif"] = {
221453,
},
["Quatrième objectif atteint - A"] = {
221454,
},
["Quatrième objectif atteint - H"] = {
221455,
},
["Deuxième objectif atteint"] = {
221456,
},
["Sortie du deuxième objectif"] = {
221457,
},
["Troisième objectif atteint"] = {
221458,
},
["Énergies chaotiques"] = {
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
["EXP de l’arme prodigieuse"] = {
221475,
},
["Terradiance"] = {
221477,
},
["L’imposteur : tir de sniper du SI:7 01"] = {
221479,
},
["L’imposteur : tir de sniper du SI:7 02"] = {
221480,
},
["L’imposteur : meule de foin - 01. Charge d’interaction"] = {
221481,
},
["L’imposteur : meule de foin - 02. Déclencheur de zone"] = {
221482,
},
["Caché et protégé"] = {
221483,
},
["Incantation"] = {
221485,
221628,
325352,
328776,
},
["Essence purifiée"] = {
221486,
227013,
},
["Convocation des étoiles"] = {
221487,
},
["Essence de destruction"] = {
221489,
},
["Nénuphar hypnotique"] = {
221492,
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
["L’imposteur : 2e prise de grappin, interaction 02"] = {
221506,
},
["L’imposteur : cercle de détection du camouflage de la garde de Hurlevent"] = {
221508,
},
["Retourner au Séjour céleste"] = {
221509,
231348,
},
["Appel de la magie"] = {
221511,
277056,
},
["Téléportation : temple Halo-du-Néant"] = {
221513,
},
["Niskara - Hymdall - tête qui parle 01"] = {
221517,
},
["Cri des morts - création d’un soldat aléatoire"] = {
221518,
},
["Cœur de Zin-Azshari"] = {
221520,
},
["Canalisation de ménestrel"] = {
221522,
},
["Pris au piège par Nagaz"] = {
221523,
},
["Breuvage leste-patte"] = {
221526,
},
["Communion avec les étoiles"] = {
221529,
},
["Esprit d’enchantement"] = {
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
["Rediriger"] = {
221541,
221542,
},
["Breuvage de chante-ciel"] = {
221543,
},
["Breuvage du cœur vaillant"] = {
221544,
},
["Breuvage gastrobulle"] = {
221545,
},
["Breuvage oxygénant"] = {
221547,
},
["Breuvage marche-flots"] = {
221548,
},
["Breuvage pied plume"] = {
221549,
},
["Breuvage voltecourse"] = {
221550,
},
["Trait arqué"] = {
221552,
221554,
241290,
283097,
},
["Don de Mannoroth"] = {
221556,
},
["Breuvage charme-blaireau"] = {
221558,
},
["Sort de couverture - tonneau"] = {
221559,
},
["Activer les assemblages"] = {
221560,
221612,
},
["Toucher affaiblissant"] = {
221563,
225201,
},
["Maîtrise magique"] = {
221564,
},
["Invocation du lapin général de la dague de l’ombre"] = {
221565,
},
["Explosion : Don de Mannoroth"] = {
221566,
221568,
221609,
221611,
},
["General Trigger 1 to Shadow Dagger Bunny"] = {
221569,
},
["Alimentation de bouclier de distorsion"] = {
221572,
},
["Bouclier de distorsion"] = {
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
["Gangrelames tourbillonnantes"] = {
221579,
},
["Haut fait de l’anneau d’émeraude accompli"] = {
221583,
},
["Tombe le ciel"] = {
221584,
},
["Vents d’émeraude"] = {
221585,
221631,
421024,
421027,
421097,
},
["General Trigger 2 to Shadow Dagger Bunny"] = {
221590,
},
["Moulinet"] = {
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
["Rôde-falaise des confins de la Tempête"] = {
221595,
},
["Marque de l’héritier"] = {
221598,
},
["Drapeau - monture de paladin - destrier"] = {
221601,
},
["General Trigger 3 to Shadow Dagger Bunny"] = {
221607,
},
["Revigoration héroïque"] = {
221615,
221616,
},
["Robustesse héroïque"] = {
221617,
221618,
223338,
},
["Aura d’échec de haut fait"] = {
221619,
},
["Puissance du seigneur de la mort"] = {
221620,
221621,
},
["Comme larrons en foire"] = {
221622,
},
["Drapeau - monture de chevalier de la mort - destrier de l’effroi"] = {
221623,
},
["Redresseur de torts Boros"] = {
221626,
},
["Geyser torrentiel"] = {
221627,
221629,
221685,
458149,
458157,
458165,
458181,
458185,
},
["Ferveur gangrenée"] = {
221632,
221633,
},
["Tourbillon de flammes"] = {
221634,
221659,
},
["Revigoration d’émeraude"] = {
221636,
221637,
},
["Empressement d’émeraude"] = {
221638,
221639,
},
["Amélioration de vitesse de déplacement"] = {
221640,
},
["Férocité du maître chasseur"] = {
221642,
221643,
},
["Sagesse du grand maître"] = {
221651,
221652,
},
["Bénédiction de la Main d’argent"] = {
221653,
221654,
},
["Courroux du redresseur de torts"] = {
221657,
},
["Réinitialisation de mana"] = {
221658,
},
["Avidité de traqueur des ombres"] = {
221662,
221663,
},
["Évacuation de mana"] = {
221666,
226019,
226057,
226077,
226080,
},
["Fureur du seigneur du Néant"] = {
221667,
221668,
},
["Main d’Odyn"] = {
221669,
221670,
},
["Worg des confins de la Tempête"] = {
221673,
},
["Amélioration de dégâts célestes"] = {
221674,
},
["Collecte d’essence"] = {
221675,
229681,
338002,
},
["Eaux apaisantes"] = {
221677,
221678,
272989,
273018,
273019,
293865,
293911,
298265,
344346,
400975,
404313,
404318,
},
["Amélioration de points de vie"] = {
221679,
},
["Fanatique de la Horde"] = {
221683,
},
["Partisan de l’Alliance"] = {
221684,
},
["Gastrobulle"] = {
221686,
},
["Déluge arcanique"] = {
221687,
221693,
221697,
1253614,
1291020,
1293598,
},
["Détonation accablante"] = {
221688,
},
["Amélioration de bulle"] = {
221689,
},
["Baume argenté"] = {
221690,
221691,
221692,
},
["Téléportation à Vashj’ir"] = {
221694,
},
["Fureur du dieu sauvage"] = {
221695,
},
["Tir d’eau"] = {
221698,
},
["Téléportation du passager vers Vashj’ir"] = {
221700,
},
["Explosion d’assemblage"] = {
221702,
},
["Cercle d’incantation"] = {
221703,
221705,
},
["Force du redresseur de torts"] = {
221707,
},
["Terreur du redresseur de torts"] = {
221708,
},
["Effets sonores de gyrocoptère"] = {
221709,
},
["Arator le Rédempteur"] = {
221714,
},
["7.0 Stormheim - Nashal's Watch - Achievement Trigger - TSH"] = {
221718,
},
["Rédempteur"] = {
221722,
},
["Éclatement de cocon d’œufs"] = {
221726,
223438,
},
["Donjon de la dague de l’ombre - tentative de discussion"] = {
221735,
},
["Aura de léthargie"] = {
221736,
221738,
},
["Abomination"] = {
221737,
224831,
},
["Transfert de mana"] = {
221739,
},
["Drapeau 1"] = {
221740,
},
["Regard du jugement"] = {
221742,
221743,
221745,
221747,
226912,
},
["Animation : Don de Mannoroth"] = {
221746,
},
["Ruée tourbillonnante"] = {
221749,
},
["Parchemin d’objet rare du caveau"] = {
221750,
},
["Coffre d’objet rare du caveau"] = {
221751,
},
["Ping de la cible actuelle"] = {
221755,
243891,
},
["Invocation de Blanchetête"] = {
221756,
444251,
454389,
},
["Ruée noire"] = {
221757,
221761,
},
["Coup de plume"] = {
221759,
},
["L’imposteur : Téléportation démoniaque 02"] = {
221760,
},
["Invocation de Trollemort"] = {
221762,
444254,
454390,
},
["Trancher la chair"] = {
221767,
},
["Fixation de Tempête, Terre et Feu"] = {
221771,
},
["Serres de fer"] = {
221773,
},
["Affinité sanguinaire"] = {
221775,
},
["L’imposteur : téléportation de retour à Dalaran"] = {
221776,
},
["Écrire une légende"] = {
221777,
},
["Championne : Taoshi"] = {
221778,
},
["Champion : maître Mathias Shaw"] = {
221779,
},
["Sol dévasté"] = {
221781,
},
["Suppression de combattant allié"] = {
221782,
228953,
},
["Instinct assoiffé de sang"] = {
221786,
},
["Créer une légende"] = {
221788,
},
["AI Cast - Incanting"] = {
221789,
},
["Des os sacrés"] = {
221790,
221793,
},
["L’apparition des Helarjar"] = {
221794,
221795,
},
["Fiole empoisonnée"] = {
221797,
},
["Invocation de Garona Miorque"] = {
221798,
},
["Avis de tempête"] = {
221800,
221802,
1272583,
},
["Impact d’Explosion des Arcanes"] = {
221801,
},
["Pestilence drainante"] = {
221805,
},
["Drapeau 2"] = {
221810,
},
["Essaim de peste"] = {
221811,
221812,
326135,
326136,
},
["Drapeau 3"] = {
221813,
},
["Drapeau 4"] = {
221814,
},
["Drapeau 5"] = {
221817,
},
["Conversation: D"] = {
221818,
},
["Conversation: E"] = {
221819,
},
["Ailes de gardien"] = {
221820,
},
["Drapeau A"] = {
221821,
},
["Drapeau B"] = {
221822,
},
["Drapeau C"] = {
221823,
},
["Drapeau D"] = {
221824,
},
["Drapeau E"] = {
221825,
},
["Drapeau F"] = {
221826,
},
["Drapeau G"] = {
221827,
},
["Drapeau H"] = {
221828,
},
["Visuel de fantôme ténébreux, brillant"] = {
221829,
},
["Gaz désorientant"] = {
221830,
221832,
221838,
},
["Tir surchargé"] = {
221831,
221833,
},
["Livraison"] = {
221834,
311516,
311517,
322138,
412811,
},
["Mycologie cauchemardesque"] = {
221835,
},
["Ombres du Vide"] = {
221836,
},
["Bulle d’Erunak"] = {
221840,
},
["Lumière de Garde-Vérité"] = {
221841,
},
["Mise à jour des phases et auras du personnage-joueur"] = {
221842,
1218007,
},
["Cyclone de tourment"] = {
221845,
221857,
221865,
},
["Crocs de l’ombre"] = {
221856,
},
["Retour de quête - conversation"] = {
221858,
},
["Ombres cristallines"] = {
221862,
},
["Traversée du Néant"] = {
221875,
},
["Fixation d’Ombres distordues"] = {
221877,
},
["Conversation : B"] = {
221881,
},
["Souffle de Thal’kiel"] = {
221882,
},
["Bras croisés"] = {
221884,
},
["Clear Rogue Vault Quest"] = {
221896,
},
["Arrivée impériale"] = {
221898,
},
["Annuler l’aura de chevauchée"] = {
221899,
221905,
},
["Feu follet purificateur"] = {
221903,
221992,
},
["Recensement de la population du rivage Érodé"] = {
221904,
},
["Transmutant"] = {
221906,
},
["Wyrmelin détaché"] = {
221907,
},
["Chaton-huant en maraude"] = {
221908,
},
["Invocation de fleur"] = {
221909,
},
["Conversation : apparition du paladin"] = {
221910,
},
["Super pré-incantation sacrée"] = {
221911,
},
["Roussi gangrené"] = {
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
["Rakeesh provoque Velen"] = {
221995,
},
["Cosmétique - état visuel du puits de lune"] = {
221996,
},
["Calmer la tempête"] = {
221999,
222000,
},
["Renifle"] = {
222002,
222003,
222007,
222009,
222011,
},
["Ressentiment"] = {
222005,
222006,
351399,
355294,
},
["Écrasement foudroyant"] = {
222008,
473351,
473836,
473838,
},
["Don du prophète"] = {
222014,
222137,
233796,
},
["Imprégnation de la Nature"] = {
222020,
},
["Ramassage de cargaison"] = {
222033,
},
["Aura de prévention de Protection sombre"] = {
222034,
},
["Furie royale"] = {
222038,
},
["Intrépidité"] = {
222040,
},
["Renforcement de foudre"] = {
222041,
},
["Camouflage de recrue"] = {
222044,
},
["Œuf d’araignée"] = {
222045,
222047,
1216760,
1216762,
1216763,
},
["Demande de renforcement"] = {
222048,
},
["Brûlé par la magie gangrenée"] = {
222051,
},
["Sanctifier la terre"] = {
222053,
233797,
234687,
},
["Courez !"] = {
222054,
246541,
},
["Explosion Ping"] = {
222056,
},
["Vers le ciel"] = {
222057,
222058,
},
["Marchetoile"] = {
222063,
},
["Drapeau I"] = {
222064,
},
["Coup en arc de cercle"] = {
222065,
387135,
},
["Reprendre votre souffle"] = {
222066,
},
["Drapeau J"] = {
222067,
},
["Zabra Hexx"] = {
222071,
},
["Gangretisseur (cosmétique)"] = {
222073,
},
["Lame des enfers"] = {
222078,
},
["Sol"] = {
222081,
},
["Blâme infamant"] = {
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
["Personnage-joueur en pleine castagne"] = {
222097,
},
["Graine de flamme"] = {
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
["Amélioration de respiration aquatique"] = {
222105,
},
["Amélioration de marche sur l’eau"] = {
222106,
},
["Flamme bouillonnante"] = {
222108,
222111,
417953,
},
["Éclair des cieux"] = {
222109,
225992,
},
["Pollen vivifiant"] = {
222114,
252056,
},
["Brouillard cauchemardesque"] = {
222115,
},
["Aura de pistage Bien reposé"] = {
222119,
},
["Brouillard horrifique"] = {
222121,
223016,
},
["Abandonner la quête - Démoniste Dest - Scénario"] = {
222123,
},
["Gueule corrosive"] = {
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
["Aura de sol - Sacrée"] = {
222127,
},
["Renseignements du SI:7"] = {
222129,
222132,
222147,
223309,
223310,
223360,
},
["Conversation phase 2"] = {
222130,
},
["Faille du Néant"] = {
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
["Conversation phase 3"] = {
222133,
},
["Conversation phase 4"] = {
222134,
},
["Résultat du recensement de la population du rivage Érodé"] = {
222135,
},
["Invocation d’élémentaire naga délié"] = {
222139,
},
["Rune d’état - Sacrée"] = {
222144,
},
["Attaque mentale de masse"] = {
222145,
249260,
},
["Demande d’invocation"] = {
222146,
},
["Invocation d’élémentaire"] = {
222149,
231053,
231670,
287517,
},
["Conversation : sauvetage d’Arator"] = {
222154,
},
["Dôme étincelant - Sacré"] = {
222158,
},
["Dissolution de gangrène & échelle aléatoire (90 à 120)"] = {
222159,
},
["Ke’lorin débloquée"] = {
222160,
225691,
},
["Déclencheur d’amélioration d’Invocation de l’arcaniste Ke’lorin"] = {
222163,
},
["Horribles appendices"] = {
222166,
222167,
},
["Heurtoir horrifique"] = {
222168,
},
["Conversation : G"] = {
222170,
222767,
},
["Murmure d’élimination d’Il’gynoth"] = {
222173,
},
["Barricade tellurique"] = {
222174,
222176,
},
["La mort dans l’ombre"] = {
222177,
},
["Délire"] = {
222178,
233396,
233397,
249256,
},
["Série de remplacement d’animation de la Main d’argent"] = {
222181,
},
["Bombe de drake"] = {
222185,
222404,
},
["Appel de légion de diablotins"] = {
222186,
222188,
222195,
},
["Ichor volatil"] = {
222187,
222191,
222194,
222197,
},
["Nuage suffocant"] = {
222189,
222190,
222193,
},
["Sursis du Gardien des âmes"] = {
222201,
},
["Coursier de bronze prestigieux"] = {
222202,
},
["Effet d’invocation de portail"] = {
222203,
},
["Marque de Thassarian"] = {
222204,
222205,
222226,
222245,
222308,
222313,
222317,
},
["Pas de fumée sans feu"] = {
222206,
},
["Dans la salle du boss"] = {
222210,
},
["Contrôle périodique du Bretteur tempétueux"] = {
222214,
},
["Hébétement de rune piège"] = {
222218,
},
["Arrivée du vrykul"] = {
222220,
},
["Impact de Hargal"] = {
222221,
},
["Souffle flamboyant"] = {
222224,
222229,
226690,
226691,
241180,
252673,
},
["Fertilisation"] = {
222225,
222433,
223104,
255875,
},
["Expulsion"] = {
222227,
255580,
351562,
351570,
351571,
362173,
362174,
362316,
374045,
403270,
403309,
403371,
403427,
448143,
448146,
449413,
450137,
451405,
463247,
463248,
470259,
470261,
470262,
1230581,
1230592,
1295152,
},
["Mille sabords !"] = {
222228,
222232,
},
["Zeste de venin"] = {
222231,
},
["Annihilateur gangrené : apparition"] = {
222234,
},
["Coursier royal prestigieux"] = {
222236,
},
["Coursier des forêts prestigieux"] = {
222237,
},
["Coursier d’ivoire prestigieux"] = {
222238,
},
["Coursier d’azur prestigieux"] = {
222240,
},
["Coursier de minuit prestigieux"] = {
222241,
},
["Poings d’éclats de glace"] = {
222243,
222244,
},
["Ping Hurt Murlocs"] = {
222248,
},
["Téléportatin de groupe de Bling-o-tron"] = {
222249,
},
["Rugissement d’interruption"] = {
222250,
342135,
},
["Porte-tempête"] = {
222251,
410673,
},
["L’invasion de Niskara : étape 07 - disparition de Kil’jaeden"] = {
222254,
},
["Crédits de pêche avec des roquettes"] = {
222261,
},
["Sinistre détermination"] = {
222267,
222278,
},
["Vertu de l’aubastre"] = {
222268,
},
["Soutien du Maelström"] = {
222269,
},
["Marcheur sylvestre"] = {
222270,
},
["Esprit de vengeance"] = {
222271,
227747,
},
["Présence tranquille"] = {
222272,
222294,
},
["Avantage subtil"] = {
222273,
},
["Perversion complète"] = {
222274,
222302,
},
["Sorcellerie capricieuse"] = {
222276,
},
["Aubastre"] = {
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
["Crachat corrompu"] = {
222279,
222280,
},
["Taper le nid"] = {
222281,
},
["Viser les yeux"] = {
222288,
},
["Aïe ! Mes yeux !"] = {
222289,
},
["Invocation de familier crabe"] = {
222290,
},
["7.0 - Class Hall - Tech Tree - Death Knight - WQ Nuke"] = {
222296,
},
["Anim Override - FlyAttackUnarmed -> AttackUnarmed"] = {
222297,
},
["Déclencheur de métamorphose - Azsuna"] = {
222298,
},
["Chronomètre de murmures de donjon d’Aluneth (2 heures)"] = {
222299,
},
["Ivre de runes"] = {
222300,
},
["Sortie du vrykul"] = {
222303,
},
["Parler à Liadrin"] = {
222307,
},
["Brève aura - violette"] = {
222309,
},
["Annihilation gangrenée d’O’ros"] = {
222310,
},
["Conversation - CD - Sélecteur"] = {
222314,
},
["Lâcher la hache de Helgar"] = {
222316,
},
["Harmonisation avec le Vide"] = {
222319,
},
["Téléportation : Meredil"] = {
222327,
},
["Velen soigne O’ros"] = {
222328,
},
["Hache de tempête de lames de Hargal"] = {
222331,
},
["Disparition de hache"] = {
222332,
},
["Cristal de mana ancestral"] = {
222333,
233126,
},
["Fragments de mana ancestral"] = {
222334,
},
["Gemme de mana ancestral"] = {
222335,
222336,
},
["Déclencheur de métamorphose - Haut-Roc"] = {
222337,
},
["Déclencheur de métamorphose - Val’sharah"] = {
222339,
242115,
},
["Soins du Maelström"] = {
222342,
},
["Frappe de Murloc"] = {
222343,
},
["Déclencheur de métamorphose - Tornheim"] = {
222344,
},
["Déclencheur de métamorphose - Suramar"] = {
222347,
},
["Invocation de mouton instable"] = {
222349,
222352,
},
["Invocation de Kayn"] = {
222353,
},
["Sceau de Ravenholdt"] = {
222357,
222717,
},
["Costumes festifs"] = {
222360,
},
["Mouton noir ?"] = {
222361,
},
["Bond final de Hargal"] = {
222363,
},
["Amélioration de chute lente"] = {
222364,
},
["Invocation de Koltira Tissemort"] = {
222366,
},
["Coffre à vêtements : tenues festives jetables"] = {
222367,
},
["Ensemble du Rageterre"] = {
222369,
},
["Collecte de venin"] = {
222371,
222375,
222413,
222415,
222470,
},
["Disparition des cavaliers"] = {
222373,
},
["Lothraxion : Gangrechaîne"] = {
222376,
222377,
},
["Augmentation de monnaie - L’alimentation de Shal’Aran"] = {
222380,
},
["Augmentation de monnaie - Le fardeau du marchevallon"] = {
222381,
},
["Asticot"] = {
222382,
222406,
},
["Augmentation de monnaie - La demeure de Thalyssra"] = {
222383,
},
["Augmentation de monnaie - Comment ça marche : la production d’arquevin"] = {
222384,
},
["Augmentation de monnaie - Cible désignée"] = {
222385,
264454,
},
["Lentille des marées"] = {
222386,
},
["Explosion de rochers"] = {
222388,
},
["7.0 - Class Hall - Tech Tree - Warlock - WQ Nuke"] = {
222391,
},
["Murmures d’Aluneth - Dalaran (voix)"] = {
222395,
},
["Invocation d’Aluneth - Lapin - Dalaran"] = {
222398,
},
["Propulsion de Murloc"] = {
222400,
},
["Murmures d’Aluneth - Dalaran (commande)"] = {
222401,
},
["Mot de pouvoir : Egide"] = {
222403,
},
["Légende à écrire"] = {
222408,
},
["Murmures d’Aluneth - Dalaran (décompte : 4 heures)"] = {
222412,
},
["Éclair solaire"] = {
222419,
},
["Incantation IA - Regarde"] = {
222420,
},
["Terrifié !"] = {
222421,
325426,
},
["Entouré de Trolls !"] = {
222422,
},
["Murmures généraux d’Aluneth (décompte : 1 heure)"] = {
222423,
},
["Création de portail"] = {
222425,
272991,
},
["Murmures d’Aluneth - OOM (voix)"] = {
222426,
},
["Invocation d’Aluneth - Lapin - OOM"] = {
222427,
},
["Peur sur les Trolls"] = {
222428,
},
["Murmures invisibles d’Aluneth (voix)"] = {
222430,
},
["Invocation d’Aluneth - Lapin - invisible"] = {
222431,
},
["Sentier invisible"] = {
222432,
},
["Bonus 2.0 [Chevalier de la mort|Impie] - Sur Frappe du Fléau avec Blessures purulentes"] = {
222434,
},
["7.0 - Class Hall - Tech Tree - Mage  - WQ Nuke"] = {
222436,
},
["Bonus 2.0 [Chevalier de la mort|Impie] Bases combat, Blessures purulentes/Frappe du Fléau, Guetteur"] = {
222437,
},
["Invocation de vermisseaux"] = {
222445,
222449,
},
["Regard de Cendraile"] = {
222446,
222447,
222448,
},
["Apparition d’asticot"] = {
222450,
},
["Piétinement attendrisseur"] = {
222467,
},
["Crachement corrosif"] = {
222473,
222474,
387012,
391800,
394620,
394622,
1218066,
1218067,
},
["Gémissement vengeur"] = {
222477,
344776,
345559,
},
["Reflet ténébreux"] = {
222478,
222479,
222481,
222485,
},
["Séisme marin"] = {
222482,
222483,
},
["Entaille infecte"] = {
222484,
277035,
396325,
},
["Avertir les personnages-joueurs du séisme marin"] = {
222486,
},
["Mentalité de la meute"] = {
222489,
222490,
222492,
392248,
452157,
472358,
},
["Frappe sectionnante"] = {
222494,
222499,
},
["Conversation : libération de l’étranger"] = {
222497,
},
["Fracas de sabre"] = {
222501,
412346,
},
["Éclats d’acier"] = {
222502,
222503,
},
["Appel de la mer"] = {
222504,
},
["Rakeesh entre dans l’annihilateur"] = {
222505,
222506,
},
["Débordement explosif"] = {
222507,
222508,
222510,
222511,
},
["Frénésie farouche"] = {
222509,
274837,
274838,
412269,
412271,
412279,
},
["Alliés de la nature"] = {
222512,
},
["Yeux débordants"] = {
222513,
222515,
},
["Apparition d’invasion de la Légion (cosmétique)"] = {
222514,
},
["Lancer l’évènement d’apparition de mouton"] = {
222516,
225670,
},
["Bénédiction de l’ancien purifié"] = {
222517,
},
["Bénédiction du feu follet purifié"] = {
222518,
},
["Bénédiction de la sœur purifiée"] = {
222519,
},
["Souffle du drake purifié"] = {
222520,
},
["Préchargement de la phase d’expédition du TRex"] = {
222521,
},
["Intro de Rakeesh"] = {
222522,
},
["Invocation d’œil affaiblissant"] = {
222523,
},
["Geyser explosif"] = {
222524,
222528,
222530,
},
["Déflagration affaiblissante"] = {
222526,
222527,
},
["Téléportation de récupération d’Il’gynoth"] = {
222531,
},
["Brume givrante"] = {
222532,
222537,
},
["Vérificateur de classe"] = {
222534,
222613,
},
["Interrogatoire corrompu"] = {
222535,
},
["Givrer"] = {
222536,
233583,
239639,
312752,
370088,
391419,
},
["7.0 - Class Hall - Monk - Troop Unlock - Ox Initiate - Destroy Item Creator"] = {
222539,
},
["Epandeur de corruption"] = {
222540,
222544,
222554,
223006,
},
["Gangrecorrupteur"] = {
222541,
223005,
},
["Téléportation : domaine Lunastre"] = {
222545,
},
["Téléportation : place d’armes"] = {
222546,
},
["Téléportation : Tel’anor"] = {
222547,
},
["Téléportation : garde de la Lune"] = {
222548,
},
["Téléportation : sanctum de l’ordre"] = {
222549,
229237,
},
["Téléportation : bastion Gangrâme"] = {
222550,
},
["7.0 - Class Hall - Rogue - Troop Unlock - Lonika Stillblade - Destroy Item Creator"] = {
222551,
},
["Faveur du gangrecorrupteur"] = {
222552,
},
["7.0 - Class Hall - Demon Hunter - Tech Tree Unlock - Destroy Item Creator"] = {
222553,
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
["Bénédiction de l’ordre"] = {
222578,
},
["7.0 - Class Hall - Tech Tree - Warrior  - WQ Nuke"] = {
222579,
},
["7.0 - Class Hall - Tech Tree - Demon Hunter  - WQ Nuke"] = {
222580,
},
["Empalé par l’énergie gangrenée"] = {
222581,
},
["Faveur de la Gardienne"] = {
222583,
},
["Menace 5000%"] = {
222584,
},
["Menace 10000%"] = {
222585,
},
["Soins - couverture"] = {
222586,
},
["Récupération - couverture"] = {
222587,
},
["Remplacement de l’animation du glaive"] = {
222589,
},
["Ensemble des Dix tempêtes"] = {
222590,
},
["Orbe d’essence"] = {
222591,
222592,
222593,
222595,
222597,
332191,
},
["Ensemble d’implorateur de tempête"] = {
222598,
},
["Apparition de Revil"] = {
222599,
},
["Murmures d’Aluneth - nourriture (voix)"] = {
222601,
},
["Invocation d’Aluneth - Lapin - nourriture"] = {
222602,
},
["Le Briseur de terre"] = {
222603,
},
["Création d’envoi - Soldats - Druide - Ancien de la guerre"] = {
222606,
},
["Ancien de la guerre"] = {
222607,
},
["Formation de soldats - Ancien de la guerre"] = {
222608,
},
["Murmures d’Aluneth - vol de sort (voix)"] = {
222609,
},
["Invocation d’Aluneth - Lapin - vol de sort"] = {
222610,
},
["Murmures d’Aluneth - portail (voix)"] = {
222611,
},
["Invocation d’Aluneth - Lapin - portail"] = {
222612,
},
["Ensemble du cyclone"] = {
222614,
},
["Bouton activé"] = {
222616,
},
["Apparition des champions de l’ordre"] = {
222618,
},
["Avant-garde de sang"] = {
222619,
222621,
},
["Invocation d’un chevalier de sang (Gauche 1)"] = {
222624,
},
["Amélioration de Roulade"] = {
222625,
},
["Invocation d’un chevalier de sang (Gauche 2)"] = {
222626,
},
["Invocation d’un chevalier de sang (Droite 1)"] = {
222627,
},
["Invocation d’un chevalier de sang (Droite 2)"] = {
222628,
},
["Bûcher du chaos"] = {
222629,
222631,
},
["Corne vrykule forge-foudre"] = {
222630,
},
["Doomhammer Pings Guards"] = {
222632,
},
["Vérification de crédit"] = {
222633,
},
["Ensemble du cataclysme"] = {
222635,
},
["Aura des capitales de Marteau-du-Destin"] = {
222638,
},
["Ensemble Brise-ciel"] = {
222639,
},
["Ciblage de joueur de flûte"] = {
222640,
},
["Charme de joueur de flûte"] = {
222641,
228512,
},
["[DND]Threat"] = {
222642,
},
["Ensemble de Brise-terre de héros"] = {
222643,
},
["Vigueur de la nature"] = {
222644,
},
["Ensemble brise-monde valeureux"] = {
222645,
},
["Suivant de la Lumière"] = {
222646,
},
["Ensemble de conquête de Nobundo"] = {
222647,
},
["Vertus de la Lumière"] = {
222648,
},
["Thal'kiel Main Area Talk Buff"] = {
222649,
},
["Summon Thal'kiel General Bunny"] = {
222651,
},
["Lapin de Thal’kiel - Déclencheur général 2"] = {
222653,
},
["Ensemble de conquête de Thrall"] = {
222654,
},
["Ensemble de sorcière du givre"] = {
222655,
},
["Combat - contrôleur de temps"] = {
222657,
222666,
223012,
},
["Donjons de Thal’kiel - Tentative de conversation"] = {
222659,
},
["Summon Thal'kiel History Bunny"] = {
222660,
228387,
},
["Visuel de la faux d’Elune"] = {
222661,
},
["Amélioration de joueur de flûte"] = {
222664,
},
["Consumer la folie"] = {
222665,
},
["Fût explosif"] = {
222667,
},
["Combat - temps écoulé"] = {
222668,
222669,
},
["Corruption optique"] = {
222671,
222672,
222673,
222674,
222675,
},
["Charge de l’ombre"] = {
222677,
222678,
222679,
222681,
222683,
222782,
},
["Quitter le feu follet"] = {
222680,
},
["Déclencheur de mérou"] = {
222684,
},
["Lien de l’Ombre"] = {
222685,
},
["Pierre de foyer de Dalaran"] = {
222695,
450410,
1245828,
},
["Tur Ragepatte"] = {
222696,
222697,
222752,
222762,
222763,
},
["Sonner la corne de Gjallar"] = {
222701,
},
["Rêves empoisonnés"] = {
222705,
222706,
222711,
222715,
},
["Invocation de Thalyssra"] = {
222712,
228697,
229263,
300640,
301778,
301781,
},
["Conversation onirique 1"] = {
222713,
},
["Conversation onirique 2"] = {
222714,
},
["Barrage terrifiant"] = {
222716,
},
["Abjection"] = {
222719,
222725,
222760,
},
["Intro de Xavius"] = {
222726,
},
["Entrer dans le temple Halo-du-Néant"] = {
222727,
},
["Faire pousser l’arbre"] = {
222728,
418094,
},
["Gain d’honneur"] = {
222730,
275379,
275473,
299649,
1262703,
1270835,
},
["Conversation - diablotin d’Azsuna"] = {
222733,
},
["Conversation - marcheur du Vide d’Azsuna"] = {
222735,
},
["Conversation - succube d’Azsuna"] = {
222741,
},
["Annihilateur gangrené : engagement du combat"] = {
222744,
},
["Conversation - Azsuna"] = {
222746,
},
["Mort de Rakeesh"] = {
222748,
},
["Conversation de Thal’kiel"] = {
222749,
222825,
222844,
222869,
222899,
222921,
},
["Portail : temple Halo-du-Néant"] = {
222754,
},
["Ensemble de la grande tenue cénarienne"] = {
222759,
},
["Vapeurs caustiques"] = {
222764,
222769,
222770,
},
["Ensemble de la grande tenue de Hurlorage"] = {
222766,
},
["Blessures mortelles horrifiques"] = {
222771,
},
["Courrounours"] = {
222772,
},
["Bave chargée"] = {
222774,
222778,
222788,
},
["Rugissement cauchemardesque"] = {
222776,
},
["Ensemble de la grande tenue de la genèse"] = {
222777,
},
["Retour au temple Halo-du-Néant"] = {
222779,
},
["Grande tenue de marcherêve"] = {
222780,
},
["Solution nocive"] = {
222781,
222784,
},
["Ensemble de Malorne"] = {
222792,
},
["Regard insoutenable"] = {
222793,
222824,
329376,
329377,
},
["Riposte de l’effroi"] = {
222794,
},
["Conversation - Azsuna Felguard"] = {
222800,
},
["Trapélétousse"] = {
222801,
222898,
},
["Rakeesh prend la fuite"] = {
222803,
},
["Conversation - Shivarra d’Azsuna"] = {
222804,
},
["Rakeesh meurt"] = {
222805,
},
["Conversation - garde de terreur d’Azsuna"] = {
222806,
},
["Conversation - seigneur du Vide d’Azsuna"] = {
222808,
},
["Forme d’arbre"] = {
222809,
278942,
},
["Conversation - observateur d’Azsuna"] = {
222811,
},
["Ensemble de Nordrassil"] = {
222812,
},
["Ensemble Cœur-de-tonnerre"] = {
222815,
},
["Traqueur gangrené - alimentation - cosmétique"] = {
222818,
},
["Consumé par l’énergie gangrenée"] = {
222819,
},
["Scarbille attrapé"] = {
222823,
},
["Dvalen Runefer"] = {
222828,
},
["Souffre - cosmétique"] = {
222830,
},
["Ensemble de marcherêve de héros"] = {
222831,
},
["Turbax attrapé"] = {
222832,
},
["Conversation - diablotin de Haut-Roc"] = {
222833,
},
["Conversation - marcheur du Vide de Haut-Roc"] = {
222834,
},
["Conversation - succube de Haut-Roc"] = {
222835,
},
["Conversation - Highmountain Felguard"] = {
222836,
},
["Conversation - Shivarra de Haut-Roc"] = {
222837,
},
["Conversation - garde de terreur de Haut-Roc"] = {
222838,
},
["Conversation - seigneur du Vide de Haut-Roc"] = {
222839,
},
["Conversation - observateur de Haut-Roc"] = {
222840,
},
["Invocation de l’ombre d’Akama"] = {
222841,
},
["Conversation - Haut-Roc"] = {
222843,
},
["Claquefouet attrapé"] = {
222845,
},
["Brûlo attrapé"] = {
222846,
},
["Presto attrapé"] = {
222847,
},
["Gluant attrapé"] = {
222848,
},
["Conversation : final"] = {
222849,
},
["Conversation - Diablotin de Tornheim"] = {
222850,
},
["Faveur du récupérateur"] = {
222851,
222854,
},
["Faveur du cherche-mana"] = {
222852,
222855,
},
["Faveur du chasseur sanglant"] = {
222853,
222856,
},
["Déguisement de dandy"] = {
222857,
},
["Chevaliers de la mort étourdis"] = {
222858,
},
["Conversation - Marcheur du Vide de Tornheim"] = {
222860,
},
["Conversation - Succube de Tornheim"] = {
222861,
},
["Conversation - Stormheim Felguard"] = {
222862,
},
["Conversation - Shivarra de Tornheim"] = {
222864,
},
["Conversation - Garde de terreur de Tornheim"] = {
222865,
},
["Conversation - Seigneur du Vide de Tornheim"] = {
222866,
},
["Conversation - Observateur de Tornheim"] = {
222867,
},
["Conversation - Tornheim"] = {
222868,
},
["_JKL - Healer Damage Me"] = {
222870,
},
["Ensemble chantenuit valeureux"] = {
222878,
},
["Diablosaure cauchemardesque"] = {
222879,
},
["Trait d’inferno"] = {
222880,
222895,
},
["Conversation - Diablotin de Val’sharah"] = {
222882,
},
["Conversation - Marcheur du Vide de Val’sharah"] = {
222884,
},
["Conversation - Succube de Val’sharah"] = {
222885,
},
["Conversation - Val'sharah Felguard"] = {
222886,
},
["Conversation - Shivarra de Val’sharah"] = {
222887,
},
["Conversation - Garde de terreur de Val’sharah"] = {
222888,
},
["Conversation - Seigneur du Vide de Val’sharah"] = {
222890,
},
["Conversation - Observateur de Val’sharah"] = {
222893,
},
["Conversation - Val’sharah"] = {
222894,
},
["Ensemble de conquête de Malfurion"] = {
222896,
},
["Conversation - Diablotin de Suramar"] = {
222901,
},
["Ménestrel - Passif"] = {
222904,
},
["Ménestrel - Périodique"] = {
222905,
},
["Lame de soufre"] = {
222906,
},
["Miroir de Narcissa"] = {
222907,
},
["Rakeesh rejoint le combat"] = {
222908,
},
["Téléportation de seigneur de l’effroi"] = {
222909,
222910,
},
["Conversation - Marcheur du Vide de Suramar"] = {
222911,
},
["Échelle : 175%"] = {
222912,
309994,
},
["Truc arc-en-ciel"] = {
222913,
},
["Conversation - Succube de Suramar"] = {
222914,
},
["Conversation - Suramar Felguard"] = {
222915,
},
["Conversation - Shivarra de Suramar"] = {
222916,
},
["Conversation - Garde de terreur de Suramar"] = {
222917,
},
["Conversation - Seigneur du Vide de Suramar"] = {
222918,
},
["Conversation - Observateur de Suramar"] = {
222919,
},
["Conversation - Suramar"] = {
222920,
},
["Ensemble de conquête de Totem-Runique"] = {
222922,
},
["Ensemble en tisse-flagellant"] = {
222923,
},
["Frappe titanesque"] = {
222926,
},
["Danse de la mort"] = {
222928,
222952,
},
["Vents du Nord"] = {
222931,
222935,
222936,
},
["Cauchemar rayonnant"] = {
222932,
222934,
},
["Gel instantané de Hodir"] = {
222933,
},
["Changement de décor"] = {
222937,
},
["100 doses de mana ancestral"] = {
222942,
},
["300 doses de mana ancestral"] = {
222945,
},
["150 doses de mana ancestral"] = {
222947,
},
["Capitaine à nouveau visible"] = {
222949,
},
["200 doses de mana ancestral"] = {
222950,
},
["Velen et Rakeesh"] = {
222953,
},
["Balise de télémancie avancée 1 (communs)"] = {
222959,
},
["Ensemble : armure de traqueur de géant"] = {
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
["Invocation de Belath Aubelame"] = {
222965,
},
["Balise de télémancie avancée 2 (bazar)"] = {
222966,
},
["Téléportation : caveau d’Eyir"] = {
222967,
},
["Balise de télémancie avancée 3 (veille)"] = {
222968,
},
["Ensemble : armure de traqueur de dragon"] = {
222969,
},
["Ensemble : atours du Frappeur"] = {
222970,
},
["Armure de traqueur des cryptes"] = {
222972,
},
["Ensemble : armure de traqueur de démons"] = {
222974,
},
["General Trigger 1 to Thal'kiel Bunny"] = {
222975,
228385,
},
["Ensemble : armure de traqueur des failles"] = {
222976,
},
["Balise de télémancie avancée"] = {
222978,
222982,
223070,
223078,
},
["Ensemble : armure de traqueur de gronn"] = {
222979,
},
["Ensemble de la tenue de combat de traqueur des cryptes de héros"] = {
222980,
},
["Ensemble de la tenue de combat de traqueur du Fléau valeureuse"] = {
222989,
},
["Ensemble de la tenue de combat de conquête de Coursevent"] = {
222990,
},
["Ensemble : parure de conquête de Coursevent"] = {
222991,
},
["Triomphe de la Lumière"] = {
222992,
},
["Ensemble de la tenue de combat de chasseur de sang ahn’kahar"] = {
222993,
},
["Simulation d’effet de zone"] = {
222994,
},
["Vents grandissants"] = {
222998,
222999,
223000,
},
["Conversation : Gallywix"] = {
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
["Croissance lente du lotus noir"] = {
223002,
},
["Fatalement blessé"] = {
223008,
},
["Embuscade abjecte"] = {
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
["Dague empoisonnée"] = {
223010,
},
["Rot infâme"] = {
223011,
223017,
226976,
248157,
248158,
276316,
276317,
},
["Créature des grands fonds"] = {
223018,
},
["Appel d’étrange excroissance"] = {
223019,
},
["A la faveur des ténèbres : quête acceptée"] = {
223025,
},
["Griffe affamée"] = {
223027,
},
["Déclencheur de Pestilence"] = {
223032,
},
["Invocation de sphères du chaos"] = {
223034,
},
["L’imposteur : la Vieille caserne - Phase personnelle (partage impossible)"] = {
223035,
},
["Sphère du chaos"] = {
223036,
},
["Visuel de rune"] = {
223037,
},
["Éruption de terreur"] = {
223038,
},
["Les personnages-joueurs entrent dans Reflet-de-Lune"] = {
223040,
},
["Vestige des Arcanes de Falanaar"] = {
223041,
241232,
},
["Invocation de Meryl"] = {
223042,
224331,
},
["Vérification de 2 Vargoth"] = {
223043,
},
["Bâton de Vargoth actif"] = {
223044,
},
["Ping de Meryl"] = {
223046,
224337,
},
["Frappe de réfraction"] = {
223047,
},
["Conversation - Vargoth et Vargoth"] = {
223053,
},
["Meryl cloné"] = {
223059,
},
["Murmure aux personnages-joueurs"] = {
223063,
},
["Le sac de la crique : coffre au trésor ouvert"] = {
223095,
},
["Apparition de Meryl"] = {
223102,
},
["Jeune potamodonte"] = {
223110,
},
["Lapin du Vide"] = {
223113,
},
["Lâche les chiens"] = {
223115,
223116,
223118,
},
["Torpeur finale"] = {
223121,
},
["Surcharge de lumière"] = {
223126,
},
["Courroux du Titan"] = {
223132,
223133,
223911,
390524,
},
["Puissance colossale de Thorim"] = {
223135,
},
["Caresse maternelle"] = {
223136,
223137,
},
["Mort de seigneur de l’effroi"] = {
223141,
},
["Masquer les PNJ de 2e choix"] = {
223142,
},
["Babiole prismatique"] = {
223143,
},
["Invocation de Graddoc"] = {
223144,
225442,
225444,
},
["Etat vaporeux du Vide"] = {
223145,
},
["Cosmetic Boss Intro Stance"] = {
223146,
},
["Écrasement de fruit de Margaux - Démarrer une conversation"] = {
223150,
},
["Interroger le libertin de Stelleris"] = {
223151,
},
["Onde de choc brise-terre"] = {
223155,
},
["Ensemble de la tenue de parade d’arcaniste"] = {
223156,
},
["Trait gangrené - cosmétique"] = {
223157,
},
["Boss Ride Vehicle"] = {
223162,
},
["Don d’Argus"] = {
223163,
223164,
223165,
223173,
},
["Surchargé de lumière"] = {
223166,
},
["Ensemble de la tenue de parade de Vent du néant"] = {
223168,
},
["Un festin de jarl"] = {
223172,
223174,
},
["Tous les coups sont permis"] = {
223176,
},
["Don d’Emeriss"] = {
223178,
},
["Don de Léthon"] = {
223180,
},
["Don de Taerar"] = {
223181,
},
["Enchaînement au glaive"] = {
223182,
},
["Ensemble de la tenue de parade de givrefeu"] = {
223183,
},
["Ensemble de la tenue de parade de l’Aldor"] = {
223186,
},
["Ensemble de la tenue de parade de Tirisfal"] = {
223187,
},
["Ensemble de la tenue de parade de la tempête"] = {
223188,
},
["Ensemble : atours de givrefeu de héros"] = {
223189,
},
["Renaissance d’O’ros"] = {
223190,
},
["Ensemble : atours du Kirin Tor valeureux"] = {
223191,
},
["Ensemble de la tenue de parade de conquête de Khadgar"] = {
223192,
},
["Ensemble de la tenue de parade de conquête de Haut-Soleil"] = {
223194,
},
["Ensemble de la tenue de parade de mage de sang"] = {
223195,
},
["Aura d’arrêt du temps"] = {
223207,
},
["Effet de mort d’O’ros"] = {
223208,
},
["Portail de Suramar 01"] = {
223209,
223229,
},
["Tas de terre cultivé 1 - Aura de pistage"] = {
223211,
},
["Tas de terre cultivé 2 - Aura de pistage"] = {
223212,
},
["Téléportation vers la faille"] = {
223216,
223217,
223237,
225811,
247087,
247213,
247232,
},
["Brasserie"] = {
223218,
},
["Invocation de sphères chaotiques naturelles"] = {
223219,
},
["Béni"] = {
223220,
278680,
},
["7.0 - Class Hall - Warrior - Loyalty of the Valarjar Troop Grant"] = {
223224,
},
["Ensemble : armure judiciaire"] = {
223231,
},
["Ensemble : armure du jugement"] = {
223238,
},
["Portail de Suramar 02"] = {
223245,
223257,
},
["Armure de rédemption"] = {
223247,
},
["Ensemble de justicier"] = {
223252,
},
["Ensemble de Cristalforge"] = {
223255,
},
["Ensemble du porteur de Lumière"] = {
223262,
},
["Ensemble de rédemption de héros"] = {
223263,
},
["Effet de la colonne du portail de Suramar"] = {
223264,
225997,
},
["Ensemble de l’égide valeureux"] = {
223265,
},
["Ensemble de conquête de Turalyon"] = {
223266,
},
["Ensemble de conquête de Liadrin"] = {
223267,
},
["Ensemble ligelumière"] = {
223268,
},
["Tracé de rune : Arcanes 01"] = {
223278,
},
["Tracé de rune : Arcanes 02"] = {
223279,
},
["Tracé de rune : Arcanes 03"] = {
223280,
},
["Tracé de rune : Arcanes 04"] = {
223281,
},
["Tracé de rune : Feu 01"] = {
223282,
},
["Tracé de rune : Feu 02"] = {
223283,
},
["Tracé de rune : Feu 03"] = {
223284,
},
["Tracé de rune : Feu 04"] = {
223285,
},
["Tracé de rune : Givre 01"] = {
223286,
},
["Tracé de rune : Givre 02"] = {
223287,
},
["Tracé de rune : Givre 03"] = {
223288,
},
["Tracé de rune : Givre 04"] = {
223289,
},
["Lame de Pince-jarret"] = {
223290,
},
["Brûlez !"] = {
223299,
},
["Schlass de crabe"] = {
223303,
},
["Trouver l’os"] = {
223305,
},
["Don de foi"] = {
223306,
343618,
},
["Chair incendiaire"] = {
223307,
223308,
},
["Enchaînement de météores"] = {
223312,
359812,
360378,
},
["Portail de Suramar 03"] = {
223313,
223314,
},
["Place aux Illidari : les Shivarra - Sacrifice de Sevis Viveflamme 03"] = {
223315,
},
["Destruction de débris"] = {
223317,
},
["Corde de maître-chien"] = {
223318,
},
["Absorption d’essence"] = {
223322,
223451,
302326,
319687,
319688,
330468,
334755,
404157,
404219,
404221,
462263,
462264,
462266,
1240637,
1241238,
1262529,
1262530,
},
["Activer le pylône de levé nord"] = {
223324,
},
["Activer le pylône de levé ouest"] = {
223325,
},
["Activer le pylône de levé est"] = {
223326,
},
["Activer le pylône de levé sud"] = {
223327,
},
["Explosion de glaive"] = {
223333,
226670,
240958,
241714,
242780,
244623,
250913,
},
["Mise à jour de la faim des Souffrenuit"] = {
223334,
263159,
},
["Invité d’Odyn"] = {
223335,
},
["Jeune chauve-souris de feu"] = {
223339,
},
["Consommation de fruit leurre"] = {
223340,
},
["Cheval de guerre gilnéen vicieux"] = {
223341,
},
["Lancer la quête de retour"] = {
223342,
},
["Fruit en main"] = {
223343,
},
["Plume enchantée - Périodique"] = {
223345,
},
["Plume enchantée - Passif"] = {
223346,
},
["Guéri"] = {
223347,
},
["Invocation de bulle pour Vashj’ir"] = {
223348,
},
["Déterminer la destination de la bulle"] = {
223353,
},
["Triklomoteur de guerre vicieux"] = {
223354,
},
["Bile dégoulinante"] = {
223355,
223357,
223361,
223364,
},
["Invocation d’une balise de Khadgar"] = {
223356,
},
["Corgnelius"] = {
223359,
},
["Faucon de guerre vicieux"] = {
223363,
},
["Invocation de bulle d’Erunak pour Vashj’ir"] = {
223369,
},
["Transformation de la lentille de téléportation"] = {
223370,
},
["Affinité avec le Néant"] = {
223371,
223372,
},
["Régurgitation de débris"] = {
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
["Courroux de l’effroi"] = {
223381,
329296,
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
["Nature chaotique"] = {
223386,
223387,
223389,
},
["Salve du courroux de l’effroi"] = {
223392,
},
["Pétale-de-sang corrompu"] = {
223400,
},
["Suivre tous"] = {
223405,
},
["7.0 Artifacts - 2nd and 3rd Artifact Failsafe"] = {
223406,
},
["Énergie du Cauchemar"] = {
223408,
223410,
223482,
224200,
},
["Lagan"] = {
223409,
},
["Nexus de téléportation"] = {
223413,
},
["Cosmétique - Apparence ténébreuse du Cauchemar"] = {
223416,
},
["Invocation d’esprit de l’effroi"] = {
223417,
},
["Assiette de festin"] = {
223418,
},
["Charge de l’effroi"] = {
223419,
223504,
},
["Heurt grondant"] = {
223420,
420128,
428130,
},
["Traînée de sang"] = {
223426,
223520,
1284567,
},
["Bond ardent"] = {
223433,
223435,
1298300,
1298301,
1298302,
},
["Ensemble : habits de prophétie"] = {
223436,
},
["Effondrement de la nuit"] = {
223437,
453140,
453141,
453153,
453154,
453171,
453173,
453184,
},
["Célébrations excessives"] = {
223439,
},
["Polluer"] = {
223441,
},
["Retour de balise de télémancie mobile"] = {
223444,
},
["Masque de fête artisanal"] = {
223446,
},
["Noyau de dépravation"] = {
223447,
223513,
223514,
223515,
223516,
223517,
},
["Ensemble : habits de transcendance"] = {
223448,
},
["Habits de foi"] = {
223449,
},
["Conversation de Helya - Après Helheim pour les guerriers Fureur"] = {
223464,
},
["Ensemble des incarnés"] = {
223465,
},
["Ensemble de l’avatar"] = {
223466,
},
["Ensemble d’absolution"] = {
223467,
},
["Ensemble de foi"] = {
223468,
},
["Ensemble de sanctification"] = {
223469,
},
["Ensemble de conquête de Velen"] = {
223470,
},
["Ensemble de conquête de Zabra"] = {
223471,
},
["Ensemble d’acolyte cramoisi"] = {
223472,
},
["Rendre hommage"] = {
223475,
251372,
251373,
472782,
1293465,
1300043,
1300054,
},
["Visuel d’Atiesh"] = {
223476,
224007,
},
["Ensemble : armure du tueur de la nuit"] = {
223477,
},
["Lever la chope"] = {
223478,
},
["Insulte"] = {
223479,
225659,
1217479,
},
["Ensemble : armure Croc-de-sang"] = {
223480,
},
["Ensemble : armure de la faucheuse d’os"] = {
223481,
},
["Ensemble de la Lame-néant"] = {
223483,
},
["Ensemble de mantemort"] = {
223484,
},
["Ensemble : armure de tueur"] = {
223485,
},
["Ensemble de la tenue de combat de la faucheuse d’os de héros"] = {
223486,
},
["Ensemble de la tenue de combat terrolame valeureuse"] = {
223487,
},
["Brise-chute"] = {
223488,
},
["Totem brise-chute"] = {
223491,
223493,
},
["Ensemble de la tenue de combat de conquête de VanCleef"] = {
223492,
},
["Atiesh à Khadgar"] = {
223494,
},
["Ensemble de la tenue de combat de conquête de Garona"] = {
223495,
},
["Ensemble de la tenue de combat de lame-de-l’ombre"] = {
223496,
},
["Harnais de guerre corne-céleste"] = {
223497,
},
["Harnais de guerre crin-de-rive"] = {
223498,
},
["Harnais de guerre totem-de-sang"] = {
223499,
},
["Harnais de guerre de Haut-Roc"] = {
223500,
},
["Invocation d’un griffon de Khadgar"] = {
223501,
},
["Fascicule"] = {
223505,
241997,
},
["Impact de l’effroi"] = {
223506,
},
["Idole broufpoing"] = {
223507,
223594,
},
["IAAD"] = {
223508,
224003,
},
["Feu follet"] = {
223509,
223510,
276240,
1265882,
},
["Vase rampante"] = {
223511,
247292,
247306,
},
["Dispersion de la corruption"] = {
223519,
},
["Vague de dépravation"] = {
223521,
},
["Parcelle 1 du domaine des druides pillée"] = {
223523,
},
["Oreth le Vil - Niveau 3"] = {
223524,
},
["Maître de siège Aedrin - Niveau 3"] = {
223525,
},
["Gardien Thor’el - Niveau 3"] = {
223526,
},
["Mal’Dreth le Corrupteur - Niveau 3"] = {
223527,
},
["Cadraeus - Niveau 3"] = {
223529,
},
["Apothicaire Faldren - Niveau 3"] = {
223530,
},
["Magistère Phaedris - Niveau 3"] = {
223531,
},
["Lieutenant Strathmar - Niveau 3"] = {
223532,
},
["Hertha Grimdottir - Niveau 3"] = {
223533,
},
["Shal’an - Niveau 3"] = {
223534,
},
["Dispersion du Cauchemar"] = {
223541,
},
["Parcelle 2 du domaine des druides pillée"] = {
223542,
},
["Fureur des Vrykuls"] = {
223543,
},
["Ensemble de la grande tenue du Gangrecœur"] = {
223544,
},
["Heure du bastion du Freux"] = {
223545,
},
["Ensemble de la grande tenue de Némésis"] = {
223546,
},
["Ensemble : costume d’implorateur funeste"] = {
223547,
},
["Grande tenue du Pestecœur"] = {
223548,
},
["Lancer d’arqueflamme"] = {
223549,
223556,
},
["Ensemble de la grande tenue du Cœur-du-vide"] = {
223550,
},
["Ensemble de la grande tenue de corrupteur"] = {
223551,
},
["Ensemble de la grande tenue du maléfice"] = {
223552,
},
["Ensemble : atours de Pestecœur de héros"] = {
223553,
},
["Ensemble : atours porte-mort valeureux"] = {
223554,
},
["Ensemble de la tenue de parade de conquête de Kel’Thuzad"] = {
223555,
},
["Ensemble de la tenue de parade de conquête de Gul’dan"] = {
223558,
},
["Ensemble de la tenue de parade du convent noir"] = {
223560,
},
["Invocation d’un personnage-joueur"] = {
223562,
340520,
},
["Libérer Kayn et Altruis : nouveau"] = {
223563,
},
["Cassage de noisette"] = {
223564,
},
["Torch TEST"] = {
223566,
},
["Tombés du ciel"] = {
223567,
223568,
223597,
},
["Invocation de flacon d’arqueflamme"] = {
223570,
},
["Baies d’esprit"] = {
223573,
},
["Elekk de guerre vicieux"] = {
223578,
279150,
279155,
},
["Finna, phalange individuelle"] = {
223580,
},
["Spore de champignon"] = {
223581,
},
["Finna invoquée récemment"] = {
223583,
},
["Déflagration mystique"] = {
223585,
223588,
396812,
1278011,
1278012,
},
["Météores corrompus"] = {
223589,
223590,
223596,
},
["Fruit solaire"] = {
223595,
},
["Cordes de mana"] = {
223598,
},
["Présence flétrie"] = {
223599,
223632,
},
["Rêverelles"] = {
223602,
},
["Livre : Kobold A"] = {
223604,
},
["Livre : Kobold B"] = {
223605,
},
["Livre : Kobold C"] = {
223606,
},
["Livre : skrog A"] = {
223607,
},
["Livre : skrog B"] = {
223608,
},
["Livre : skrog C"] = {
223609,
},
["Livre : dragon A"] = {
223610,
},
["Livre : dragon B"] = {
223611,
},
["Livre : dragon C"] = {
223612,
},
["Traits transnocturnes"] = {
223623,
223624,
223627,
223628,
223634,
223646,
223708,
},
["Bouclier de la Légion"] = {
223626,
227142,
},
["Effet d’apparition d’assemblage arcanique"] = {
223629,
},
["Lancer de nénuphar hypnotique"] = {
223631,
},
["Frappe visqueuse"] = {
223633,
},
["Mort instantanée d’autres"] = {
223636,
},
["Visuel de crash d’objet empreint de Lumière"] = {
223638,
},
["Épandeur de corruption de poche"] = {
223639,
},
["Boule gangrenée"] = {
223640,
223642,
223644,
223645,
},
["Déflagration de hantise"] = {
223647,
223650,
},
["Ruée suintante"] = {
223655,
223668,
223671,
223674,
234585,
},
["Échouage en règle"] = {
223656,
223663,
},
["Arrêter Gul’dan : quête acceptée"] = {
223661,
},
["On ne sort pas"] = {
223664,
},
["Lunettes d’espion élégantes"] = {
223665,
},
["Ronce"] = {
223667,
},
["Fleur de G’Hanir"] = {
223670,
},
["Annuler l’incantation de Révélation"] = {
223672,
},
["Fleur parfaite de la Sylverêve"] = {
223676,
},
["75 doses de mana ancestral"] = {
223677,
},
["Une étoile filante"] = {
223679,
223694,
},
["Annulation de Colère divine"] = {
223683,
},
["Annuler barre des Arcanes"] = {
223684,
},
["Énergie nocte-stabilisée"] = {
223685,
223686,
223688,
223689,
},
["Insanité soudaine"] = {
223687,
},
["Une étoile filante pour Dan"] = {
223690,
},
["Véritable chaos"] = {
223693,
},
["Ping de citoyens du port"] = {
223696,
},
["Existence flétrie"] = {
223698,
223702,
},
["Ensemble de la tenue de combat de puissance"] = {
223700,
},
["Enchaînement atroce"] = {
223704,
324323,
},
["Ensemble de la tenue de combat de courroux"] = {
223705,
},
["Éclat de mana instable"] = {
223707,
},
["Ensemble de la tenue de combat de conquérant"] = {
223709,
},
["Gelée détonante"] = {
223710,
223712,
223714,
223716,
223718,
},
["Tenue de combat du cuirassier"] = {
223711,
},
["Encore… ENCORE, ENCORE, ENCORE !"] = {
223715,
223723,
223725,
223737,
},
["Ensemble : armure de porteguerre"] = {
223717,
},
["Etat mortuaire (cosmétique)"] = {
223721,
},
["Pollen de fleur du soleil"] = {
223722,
},
["Rugissement grondant"] = {
223730,
1283721,
},
["Choc de branche"] = {
223731,
},
["Branche ancienne"] = {
223733,
},
["Porte un panier 1 - cosmétique"] = {
223738,
},
["Ensemble : armure de destructeur"] = {
223739,
},
["Augmentation des dégâts"] = {
223740,
},
["Porte un panier 2 - cosmétique"] = {
223741,
},
["Ensemble d’assaut"] = {
223743,
},
["Invocation de traînard flétri"] = {
223744,
},
["Ensemble de cuirassier de héros"] = {
223746,
},
["Visuel flamboyant"] = {
223748,
},
["Ensemble de brise-siège valeureux"] = {
223749,
},
["Caméra secouée par séisme 3 s"] = {
223751,
},
["Ensemble de conquête de Wrynn"] = {
223752,
},
["Ecu d’héroïsme"] = {
223753,
223756,
},
["Ecu de carnage"] = {
223754,
223757,
},
["Ecu de dévastation"] = {
223755,
223758,
},
["Ensemble de conquête de Hurlenfer"] = {
223759,
},
["Ensemble de seigneur ymirjar"] = {
223760,
},
["Dégâts augmentés"] = {
223761,
},
["Bonus 2.0 [Tous] - Vérification : mascotte"] = {
223763,
},
["Ensemble : habits de l’énigme"] = {
223765,
},
["Bonus 2.0 [Tous] - Vérification : poison"] = {
223767,
},
["Ensemble de la tenue de combat de vengeur"] = {
223770,
},
["Vêtements de l’oracle"] = {
223771,
},
["Étreinte de dispensateur de mort"] = {
223772,
},
["Dans un livre"] = {
223773,
223774,
},
["Détonation de piège arcanique"] = {
223786,
232990,
235918,
},
["Sombres pensées"] = {
223802,
223994,
1240388,
},
["Attaques de la Légion"] = {
223803,
224043,
},
["Guide de l’expert en failles dimensionnelles"] = {
223805,
223806,
223807,
223808,
223809,
223810,
223811,
223812,
},
["Crédit de quête : attaques de la Légion"] = {
223813,
},
["Extracteur de bois mécanique"] = {
223814,
},
["Dessein divin"] = {
223817,
223819,
408458,
408459,
},
["Renard calme"] = {
223825,
},
["Branche de l’arcan’dor"] = {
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
["Téléportation à Karazhan"] = {
223838,
},
["Familier rocher"] = {
223839,
},
["Toxine attirante"] = {
223843,
223873,
},
["Projet archéologique"] = {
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
["Flétri charmé avancé"] = {
223847,
},
["Décompte avancé d’aura de gardien flétri"] = {
223862,
},
["Azuregos invoqué"] = {
223863,
},
["Azuregos invoqué - annulation"] = {
223864,
},
["Projectiles de feu-sorcier"] = {
223866,
223869,
},
["Aura cosmétique d’Invocation de traqueur"] = {
223870,
},
["Appeler des assassins"] = {
223874,
223924,
223925,
223926,
},
["Conversion d’allié"] = {
223892,
223943,
},
["Abandon ténébreux"] = {
223898,
},
["Déguisement illusoire"] = {
223901,
223931,
339508,
339509,
339515,
345391,
},
["Canalisation d’Azuregos"] = {
223908,
},
["Esprit fragile"] = {
223915,
},
["Aura vagabonde du crâne du Man’ari"] = {
223917,
},
["Totem corrompu"] = {
223918,
},
["Rituel funeste"] = {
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
["Nova distordue"] = {
223923,
},
["Lumière troglodytique"] = {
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
["Dissolution d’âme"] = {
223932,
},
["Allégeances vacillantes"] = {
223934,
},
["Allié des ténèbres"] = {
223935,
},
["Ping joueur"] = {
223936,
241599,
247496,
250017,
317232,
},
["Chants de la Horde"] = {
223937,
223940,
},
["Chants de l’Alliance"] = {
223938,
223941,
},
["Bourbegueule tient le Cœur de la Lumière"] = {
223942,
},
["Trilliax mort (cosmétique)"] = {
223945,
},
["Frappe à la jugulaire"] = {
223948,
},
["Consommation d’âme"] = {
223949,
},
["Éruption de vase"] = {
223955,
223958,
},
["Projection de vitriol"] = {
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
["Vol vers Achérus"] = {
223962,
},
["Ténèbres corruptrices"] = {
223965,
223966,
},
["Kill Credit: \"The Fox and the Hound, Part 2, Defend Fox\""] = {
223969,
},
["Kill Credit: \"The Fox and the Hound, Part 2, Confront Fox Starter\""] = {
223970,
},
["Ruée du chasseur"] = {
223971,
247145,
},
["[DND] Resume Step Pointer"] = {
223973,
},
["Regard-du-Damné"] = {
223974,
},
["Lit un livre - cosmétique"] = {
223977,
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
["Ensemble fléauvenant de héros"] = {
223981,
},
["Ensemble sombrerunique valeureux"] = {
223982,
},
["Ensemble de conquête de Thassarian"] = {
223983,
},
["Ensemble de conquête de Koltira"] = {
223984,
},
["Ensemble de seigneur du Fléau"] = {
223986,
},
["Ensemble cuirassé de magma"] = {
223988,
},
["Ensemble : armure de plates mortelles en élémentium"] = {
223989,
},
["Ensemble nécrotique en plaques d’os"] = {
223990,
},
["Menace 1 - 15 mètres"] = {
223991,
},
["Ensemble de la catacombe perdue"] = {
223992,
},
["Ensemble de la gueule insatiable"] = {
223993,
},
["Ensemble de l’effroi cyclopéen"] = {
223995,
},
["Augmentation profanée"] = {
224001,
284307,
},
["Conversation : quête terminée"] = {
224002,
},
["Menace 1 - 40 mètres"] = {
224006,
},
["Ensemble de la Grue rouge"] = {
224011,
},
["Ensemble charme-feu"] = {
224012,
},
["Invocation de coursoleil"] = {
224013,
},
["Ensemble des sept sceaux sacrés"] = {
224014,
},
["Kit d’anim - s’agenouiller et caresser"] = {
224016,
},
["Ensemble du regard sombre"] = {
224017,
},
["Chasseur de démons - palier 19"] = {
224022,
},
["Virinya débloquée"] = {
224027,
225693,
},
["Apparition de la tempomancienne Virinya - déclencheur d’amélioration"] = {
224029,
},
["Grâce de la tempomancienne"] = {
224030,
},
["100% de réduction des dégâts"] = {
224031,
},
["Chrono de transformation"] = {
224032,
},
["7.0 - Class Hall - Hunter - Tech Tree Unlock - Destroy Item Creator"] = {
224034,
},
["7.0 - Class Hall - Warlock - Tech Tree Unlock - Destroy Item Creator"] = {
224038,
},
["Rayon ultrasombre"] = {
224039,
224040,
},
["Poings gangrenés"] = {
224041,
224042,
},
["Ovin débloqué"] = {
224045,
225696,
},
["Apparition du tisseur de flammes Ovin - déclencheur d’amélioration"] = {
224046,
},
["Fureur du tisseur de flammes"] = {
224047,
},
["Vide aspirant"] = {
224049,
224053,
},
["Arbrisseau"] = {
224050,
},
["Submersion de Krosus"] = {
224051,
},
["Cosmetic - Warden Cave Light (Scale x0.15)"] = {
224052,
},
["Cosmetic - Warden Orange Cave Light (Scale x0.50)"] = {
224054,
},
["Explosion de sang"] = {
224056,
465871,
},
["Sillage de sang"] = {
224067,
224069,
224070,
249259,
249263,
249264,
},
["Brise-monde valeureux"] = {
224068,
},
["Lumière de bougie"] = {
224071,
431200,
441994,
449487,
464059,
1266684,
},
["Morsure de diablosaure"] = {
224073,
224074,
},
["Laisse électrique de diablosaure"] = {
224076,
224078,
},
["Eliminer les insectes"] = {
224083,
},
["Exterminer les insectes"] = {
224084,
},
["Torture mentale"] = {
224087,
224088,
},
["Narcolepsie"] = {
224091,
249257,
},
["Objet empreint de Lumière repéré"] = {
224097,
},
["Puissance des cavaliers"] = {
224099,
224100,
224101,
224104,
},
["Velen pose Rakeesh"] = {
224102,
},
["Clarté de la vision"] = {
224106,
},
["Prendre"] = {
224108,
1303032,
},
["Disparition instantanée de phase personnelle - Démoniste - Caer Darrow"] = {
224110,
},
["Saucisse sur bâtonnet"] = {
224113,
369912,
},
["Aura d’armement d’Explosion de foudre"] = {
224117,
},
["Commande d’Explosion de foudre"] = {
224118,
},
["Souffle tellurique"] = {
224120,
},
["Aura d’Explosion de foudre"] = {
224121,
},
["Marque de la biche"] = {
224123,
},
["Jardinage (cosmétique)"] = {
224124,
},
["Tranchant de glace"] = {
224126,
247240,
},
["Afflux crépitant"] = {
224127,
},
["Explosion rouge"] = {
224129,
},
["Parchemins, cachets et autres traditions des Sacrenuit"] = {
224130,
},
["Arrosage (cosmétique)"] = {
224131,
},
["Liens runiques tordus"] = {
224132,
},
["Aura farouche"] = {
224134,
224581,
224587,
224597,
224628,
224636,
},
["Brumes fluides"] = {
224141,
224142,
},
["Prompte chasse"] = {
224143,
},
["Arcanum du puits de la Nuit"] = {
224146,
224147,
},
["Stratagème de Jacin"] = {
224148,
224149,
},
["Serment du traître"] = {
224150,
224151,
},
["Disparition instantanée de phase personnelle - mage Givre"] = {
224152,
},
["Donner le trajet aérien"] = {
224156,
},
["Absorption de puissance"] = {
224159,
224360,
436138,
1228500,
1228531,
1236811,
1241141,
1241168,
},
["Sabre-de-mana curieux déverrouillé"] = {
224163,
},
["Muscles de l’ettin"] = {
224164,
224165,
224167,
},
["Ping du palanquin"] = {
224168,
},
["Infusion du maître chasseur"] = {
224169,
224170,
224172,
224173,
},
["Rejeton infernal (cosmétique)"] = {
224174,
},
["Disparition instantanée de phase personnelle - paladin Sacré"] = {
224180,
},
["Écrasement stellaire"] = {
224181,
224194,
},
["Lancer la quête Un ennemi oublié"] = {
224183,
},
["Lancer la quête Les yeux du dragon"] = {
224184,
},
["Copie du donneur de quête de Frimarra"] = {
224185,
},
["Marche dimensionnelle"] = {
224186,
224187,
},
["Maîtrise des lignes telluriques"] = {
224189,
224565,
},
["Suppression de l’apparition de l’envoi de troupes"] = {
224190,
},
["Lanceur de l’héritage des Corvaltus"] = {
224191,
},
["Phalène"] = {
224192,
},
["Serpent-nuage"] = {
224195,
},
["Méduse"] = {
224198,
271669,
299587,
299613,
},
["Fracas tellurique"] = {
224199,
},
["Chaton de mana"] = {
224202,
261366,
261367,
261368,
261369,
},
["Esprit du chemin du Rêve"] = {
224203,
224207,
},
["Arc fracassant"] = {
224205,
226061,
226066,
},
["Poisson"] = {
224208,
},
["Bénédiction d’incinération"] = {
224210,
},
["Lancer la quête La maîtrise des flammes sacrées"] = {
224212,
},
["Lancer la quête Un jugement sans appel"] = {
224213,
},
["Invocation de cible de pêche"] = {
224214,
},
["Lancer la quête Le caveau du Nexus"] = {
224215,
},
["Lancer la quête : Un ennemi oublié"] = {
224220,
},
["Lancer la quête : Les yeux du dragon"] = {
224221,
},
["Lancer la quête : Le pouvoir des Arcanes"] = {
224222,
},
["Lancer de quête : Les Arcanes libérés"] = {
224223,
},
["Lancer la quête : Le caveau du Nexus"] = {
224224,
},
["Bénédiction de la montagne"] = {
224226,
},
["Bénédiction de rapidité"] = {
224228,
},
["Décision du destin"] = {
224229,
},
["Incantation de Talfurion"] = {
224231,
},
["Sort funeste"] = {
224234,
},
["Téléportation : central"] = {
224236,
263029,
},
["Aura de pistage - Minijeu du vignoble"] = {
224237,
},
["Aura de pistage - Suppression de charge du minijeu du vignoble"] = {
224238,
},
["7.0 Order Campaign - Dalaran Aura"] = {
224240,
},
["Fissures ténébreuses"] = {
224241,
},
["Retour au Marteau gangrené : Asha Chantecorbeau 02 - Invocation"] = {
224244,
},
["A la poursuite de l’ennemi A"] = {
224245,
},
["Arquepuits"] = {
224246,
},
["Invocation de Danica la Vengeresse"] = {
224250,
},
["A la poursuite de l’ennemi B"] = {
224251,
},
["A la poursuite de l’ennemi C"] = {
224252,
},
["Retour au Marteau gangrené : quête acceptée 01"] = {
224255,
},
["Activation de golem"] = {
224256,
439064,
},
["Tir de Puck"] = {
224265,
},
["Soins lents"] = {
224267,
},
["Graine du Vide"] = {
224268,
224269,
276297,
},
["Astre"] = {
224270,
224271,
224272,
},
["Téléportation : creuset Lunaire"] = {
224273,
},
["Kill Credit: Meet Khadgar in Karazhan"] = {
224275,
},
["Démons des ombres"] = {
224277,
},
["Prison de l’ombre"] = {
224279,
224566,
225018,
225223,
225457,
225854,
},
["Cosmetic Dissolve - Farthing"] = {
224283,
},
["Retour à la chambre des Ombres : Valeera Sanguinar 02 - Invocation"] = {
224286,
},
["Retour à la chambre des Ombres : quête acceptée 01"] = {
224288,
},
["Abandon Quest - Priest - Light and Void"] = {
224295,
},
["Énergie de la nuit"] = {
224299,
224303,
},
["Test d’Owen"] = {
224300,
},
["Fleur solaire"] = {
224301,
},
["Objet ajouté - peau pestilentielle de Nythendra"] = {
224308,
233902,
},
["Totem inachevé"] = {
224309,
228494,
},
["Trajectoire de taxi"] = {
224318,
308187,
323773,
},
["Invocations de diablotins"] = {
224319,
235119,
},
["Heurt de bouclier !"] = {
224324,
},
["Cosmetic Arc Well Look"] = {
224325,
},
["Invocation d’acolyte"] = {
224338,
},
["Invocation de prêtre capuchonné"] = {
224339,
},
["Solennité"] = {
224346,
224347,
},
["Renforcement de la Garde crépusculaire"] = {
224348,
},
["Abandon de quête"] = {
224352,
300148,
},
["Technique de serviteur maître d’hôtel - appel 02"] = {
224355,
},
["Annulation nocturne"] = {
224357,
},
["Rayon de Chronos"] = {
224359,
224366,
224383,
},
["Métamorphose incroyablement instable"] = {
224362,
},
["Preload PvE Appearance Personal Phase"] = {
224367,
},
["Instantly Despawn PvE Appearance Personal Phase"] = {
224368,
},
["Trait lumineux"] = {
224378,
},
["Urne mortuaire enchantée"] = {
224379,
},
["Notes de recherche de Kyrtos"] = {
224380,
},
["Cristal de ligne tellurique instable"] = {
224381,
},
["Pierre infinie"] = {
224382,
},
["Technique de serviteur en mode Maniaque - appel 01"] = {
224386,
},
["Frappe stellaire"] = {
224387,
225374,
},
["Aura de chaleur chatoyante"] = {
224388,
224389,
},
["Bombe arquée"] = {
224390,
224394,
},
["Apparence d’Ulthalesh"] = {
224395,
224396,
224405,
224651,
224652,
224653,
228646,
},
["Elekk souvenir en peluche"] = {
224397,
},
["Ramasser l’elekk"] = {
224398,
},
["Conversation : TEST"] = {
224400,
},
["Raptor souvenir en peluche"] = {
224401,
},
["Ramasser le raptor"] = {
224402,
},
["Scribe de la cour"] = {
224403,
},
["Amélioration - Marche dimensionnelle"] = {
224404,
},
["Soupe de nouilles au ramepatte"] = {
224406,
},
["Bisque de l’Arcavia et gammelost grillé"] = {
224407,
},
["Bâtonnets de poisson"] = {
224408,
},
["Hachis de musquard en feuille de maïs"] = {
224409,
},
["Tartine de compotée d’épices et de levure du vigneron"] = {
224410,
},
["Petit pain rond frit au fromage"] = {
224411,
},
["Déjeuner de diablosaure"] = {
224412,
},
["Rayon de canalisation invisible"] = {
224413,
390451,
423227,
},
["Amélioration - Maîtrise des lignes telluriques 01"] = {
224414,
},
["Amélioration - Maîtrise des lignes telluriques 02"] = {
224415,
},
["Amélioration - Maîtrise des lignes telluriques 03"] = {
224416,
},
["Amélioration - Maîtrise des lignes telluriques 04"] = {
224417,
},
["Amélioration - Maîtrise des lignes telluriques 05"] = {
224418,
},
["Amélioration - Maîtrise des lignes telluriques 06"] = {
224419,
},
["Amélioration - Maîtrise des lignes telluriques 07"] = {
224420,
},
["Amélioration - Maîtrise des lignes telluriques 08"] = {
224421,
},
["Suppression de runes de Vantus"] = {
224422,
},
["Hache ancienne"] = {
224426,
224427,
},
["Lame ancienne"] = {
224428,
},
["Arc explosif"] = {
224436,
},
["Looping Use Standing (cosmétique)"] = {
224439,
},
["Changer de faction"] = {
224443,
},
["Invocation d’un rejeton"] = {
224445,
},
["Succion"] = {
224447,
255725,
},
["Cracher du venin"] = {
224464,
224465,
},
["Aura d’énergie"] = {
224470,
},
["Aura d’énergie - état 02"] = {
224472,
},
["Peau-de-venin"] = {
224481,
},
["Inversion des blessures"] = {
224488,
},
["Breuvage millésimé des brodequins de pierre de feu"] = {
224489,
},
["Éclair déformé"] = {
224515,
},
["Téléportation hors du lac Joug-d’Hiver"] = {
224517,
},
["Attaque au glaive"] = {
224518,
},
["Téléportation - AFK"] = {
224520,
},
["L’appel du Tonnerre"] = {
224523,
224524,
},
["Fureur de l’ombre"] = {
224529,
224530,
},
["1 dose de mana ancestral"] = {
224531,
224533,
},
["3 doses de mana ancestral"] = {
224534,
},
["5 doses de mana ancestral"] = {
224535,
},
["Flagellant cauchemardesque"] = {
224536,
},
["Création d’armes"] = {
224540,
365908,
365911,
365916,
},
["Ping des défenseurs de Fer"] = {
224545,
},
["Conversation - worgen"] = {
224546,
},
["Faim de Zevrim"] = {
224550,
},
["Bassin algide"] = {
224558,
224559,
},
["Marque céleste"] = {
224560,
224561,
},
["Renforcement de wyrm de mana"] = {
224562,
},
["Arme auréolée de flammes"] = {
224567,
224569,
260062,
260064,
},
["Suppression de masse"] = {
224568,
},
["Avertissement de surchauffe"] = {
224592,
},
["Célérité gangrenée"] = {
224596,
224600,
1293021,
1293022,
1293023,
},
["Glaive de guerre L"] = {
224622,
224623,
},
["Choc des cieux"] = {
224632,
224638,
},
["Piétinement énergique"] = {
224646,
},
["Mise à jour des titres"] = {
224648,
},
["Visions planétaires de l’astrologue sacrenuit"] = {
224655,
},
["Projectile de gangrefeu"] = {
224656,
384657,
},
["Venin de jeune araignée vicieuse"] = {
224662,
224663,
},
["Téléportation : Falanaar"] = {
224669,
},
["Téléportation : Lune descendante"] = {
224670,
228971,
},
["Frappe au marteau"] = {
224673,
},
["Téléportation : vignobles du Crépuscule"] = {
224674,
},
["Ping de Ranzana"] = {
224676,
},
["Énergie gangrenée condensée"] = {
224679,
},
["Cosmetic - Stun (Permanent - Head Swirl Only, Attached to Top of Head)"] = {
224686,
},
["Décharge bleue"] = {
224690,
},
["Explosion verte"] = {
224691,
296224,
},
["Entaille véloce"] = {
224698,
},
["Fontaine de lave"] = {
224702,
},
["Jugement sommaire"] = {
224704,
},
["Lancer de débris"] = {
224707,
224708,
224709,
251462,
405976,
},
["Explosion de fontaine de lave"] = {
224710,
},
["Dummy Ailen Ping"] = {
224714,
},
["Brûle-papier"] = {
224716,
},
["Faux tournoyante"] = {
224718,
},
["Bourreau fantôme"] = {
224725,
224727,
224728,
},
["Drain du temps"] = {
224731,
},
["Charge de cavalerie"] = {
224732,
},
["Lames de gangreflamme"] = {
224734,
},
["Frappe réverbérante"] = {
224738,
244321,
248475,
254926,
257997,
343209,
},
["Enchanter : Vent"] = {
224739,
},
["Enchanter : Flammes"] = {
224741,
},
["Soudoyer Arluin/Mana utilisé : 2"] = {
224742,
},
["Grands livres vivants"] = {
224745,
224746,
},
["Fêlures osseuses"] = {
224751,
224752,
},
["La mer !"] = {
224753,
},
["Fissure tellurique"] = {
224760,
224761,
224762,
233023,
233091,
233092,
},
["Oiseau de proie"] = {
224764,
224765,
},
["Protection de la Première arcaniste"] = {
224772,
},
["Appel du bourreau"] = {
224776,
224778,
224779,
},
["Ping de squelette"] = {
224780,
},
["+15 à la compétence de pêche"] = {
224781,
},
["Tir sombre"] = {
224782,
},
["Départ de Kalecgos"] = {
224784,
},
["Visuel de chevauchée de Daglop"] = {
224785,
},
["Tréant du Cauchemar"] = {
224786,
},
["Aura : temps de recharge Interrogé"] = {
224789,
},
["Libram de vérité"] = {
224791,
},
["Lueur des Arcanes"] = {
224792,
},
["Stase du Cœur de la Lumière"] = {
224793,
224802,
},
["Traînée de vase"] = {
224794,
224798,
224799,
},
["Frappe astrale"] = {
224795,
},
["Jeune hippo céleste - passif"] = {
224796,
},
["Jeune hippo céleste - périodique"] = {
224797,
},
["Souffle astral"] = {
224801,
374361,
387401,
454361,
},
["Crochet d’abomination"] = {
224806,
289570,
},
["Visuel de jeune hippo céleste"] = {
224808,
},
["Pour la Horde !"] = {
224811,
251500,
261586,
264299,
289061,
425747,
472305,
},
["Tas de chair et d’os - Formation d’aberration"] = {
224813,
},
["Sacrenuit lisant un livre (cosmétique)"] = {
224814,
},
["Piétinement enragé"] = {
224817,
},
["Puits vidé"] = {
224820,
},
["Indice de cristal : phase 1"] = {
224822,
},
["Explosion chancreuse"] = {
224823,
1254552,
},
["Champ de confinement"] = {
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
["Invocation de la terre"] = {
224826,
},
["Amélioration - Protection de la Première arcaniste"] = {
224828,
},
["Rituel de l’Exécutrice"] = {
224834,
224835,
224844,
},
["Portail : hall du Gardien (téléportation)"] = {
224836,
},
["Ceinturon en proto-écaille en parfait état"] = {
224837,
224852,
},
["Invocation d’illidari"] = {
224838,
},
["Visuel d’orbe de mana"] = {
224840,
},
["Grâce de la mer"] = {
224841,
},
["Illidari Stand Summoned Demon Hunters: Teleport Visual"] = {
224843,
},
["Transformation de raptor"] = {
224845,
},
["Emprisonnement du Néant"] = {
224851,
224853,
224855,
224872,
224884,
224887,
224892,
},
["Transformation en raptor élémentaire"] = {
224854,
428470,
},
["Etat de visuel de fantôme ténébreux, bleu"] = {
224864,
264067,
},
["Téléportation : Dalaran - Les îles Brisées"] = {
224869,
},
["Fouiller le corps"] = {
224870,
224876,
224883,
},
["Portail : Dalaran - Îles Brisées"] = {
224871,
224873,
},
["Radiance lumineuse"] = {
224874,
},
["Crédit - Essence de l’Exécutrice"] = {
224875,
},
["Téléportation vers Un’goro"] = {
224877,
},
["Téléportation vers les Pitons-du-Tonnerre"] = {
224878,
291609,
},
["Téléportation vers le chemin du Rêve d’émeraude"] = {
224879,
294044,
},
["Téléportation vers les Grisonnes"] = {
224880,
},
["Brillance accablante"] = {
224882,
},
["Projectile de canalisation des Arcanes"] = {
224885,
},
["Puissance de Trol’kalar"] = {
224886,
},
["Enchaînement de Trol’kalar"] = {
224888,
},
["Téléportation depuis Un’goro"] = {
224889,
225589,
},
["Fracasser la prison gangrenée"] = {
224890,
},
["Téléportation depuis les Pitons-du-Tonnerre"] = {
224891,
},
["Téléportation depuis le chemin du Rêve d’émeraude"] = {
224893,
},
["Téléportation depuis les Grisonnes"] = {
224894,
},
["Cri d’intro d’Azgalor"] = {
224899,
},
["Tour détruite 3"] = {
224905,
},
["Conversation d’atterrissage d’Azgalor"] = {
224906,
},
["Pluie de météores gangrenés"] = {
224908,
224912,
224913,
},
["Conversation de combat d’Azgalor"] = {
224909,
},
["Conversation d’Azgalor à 25%"] = {
224910,
},
["Conversation de la mort d’Azgalor"] = {
224911,
},
["File d’attente pour la cité fortifiée"] = {
224915,
},
["File d’attente pour le sanctum des Arcanes"] = {
224916,
},
["File d’attente pour la cime de l’Imperator"] = {
224917,
},
["File d’attente pour la Forgeresse"] = {
224918,
},
["File d’attente pour la Forge noire"] = {
224919,
},
["File d’attente pour l’assemblée de Fer"] = {
224920,
},
["File d’attente pour le creuset de Main-Noire"] = {
224921,
},
["File d’attente pour la Brèche infernale"] = {
224922,
},
["File d’attente pour les salles de Sang"] = {
224923,
},
["File d’attente pour le bastion des Ombres"] = {
224924,
},
["File d’attente pour la cime du Destructeur"] = {
224925,
},
["File d’attente pour la Porte noire"] = {
224926,
},
["Invocation de chaman du Cercle terrestre"] = {
224927,
},
["Invocation des chasseurs de têtes sombrelances"] = {
224928,
},
["Déclencheur de Repoussement d’Il’gynoth"] = {
224929,
},
["Repoussement d’Il’gynoth"] = {
224930,
},
["Invocation d’Illidan"] = {
224931,
224932,
226792,
},
["Chevaucher un corapace"] = {
224935,
},
["Cristal de puissance corrompu"] = {
224936,
},
["Cauchemar redouté"] = {
224937,
},
["Plus noir cauchemar"] = {
224938,
},
["Transformation cauchemardesque"] = {
224939,
},
["CHANGE FINAL WORLD TAB LOC TO 1220 Teleport from Ravencrest’s Legacy"] = {
224940,
},
["A la Porte de la mort"] = {
224941,
},
["Volonté de la Légion"] = {
224944,
},
["Conversation - bas de la falaise"] = {
224945,
},
["Passer à la conversation de Sylvanas"] = {
224946,
},
["Scène - étape 2"] = {
224947,
},
["Conversation - portail de retour"] = {
224948,
},
["Conversation d’indice de cristal de Thrall"] = {
224950,
},
["Conversation - fin d’étape"] = {
224951,
},
["Invocation de braves des Pitons-du-Tonnerre"] = {
224952,
},
["Invocation de forestiers-sombres"] = {
224954,
},
["Canons des Flammes infernales périodiques 1"] = {
224956,
},
["Canons des Flammes infernales périodiques 2"] = {
224958,
},
["Canons des Flammes infernales périodiques 3"] = {
224960,
},
["Conversation d’intro - étape 3"] = {
224967,
},
["Abîme infini"] = {
224974,
224975,
224976,
224978,
},
["Glaives"] = {
224980,
225197,
226365,
289465,
},
["Regard corrupteur"] = {
224982,
224984,
239201,
248486,
248542,
277047,
454006,
},
["Écho de Falanaar"] = {
224986,
224987,
224989,
},
["Projection d’une future Fal’dorei"] = {
224992,
},
["File d’attente pour le scénario de l’Arcavia"] = {
224994,
},
["Sombre suppression"] = {
224995,
},
["Scène - étape 3 terminée"] = {
224996,
},
["Scène - étape 3"] = {
224998,
},
["Renforcement d’Iridi"] = {
224999,
},
["Lancer d’araignée"] = {
225000,
},
["Araignée"] = {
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
["Sous le pont"] = {
225004,
},
["Aluneth est hostile - aura"] = {
225015,
},
["Des araignées !"] = {
225017,
},
["Énergie ardente"] = {
225019,
},
["Cristaux de lien d’Aegwynn"] = {
225020,
225027,
225028,
225030,
},
["Voir ce que vous voulez"] = {
225021,
},
["Frappe les insectes"] = {
225022,
225024,
},
["Placer un parchemin ancien de Meitre"] = {
225023,
225025,
225026,
},
["Invocation de Verstok"] = {
225029,
},
["Carapace vivante"] = {
225033,
},
["Maintien de l’invocation : Iadreth"] = {
225034,
},
["Aegisjalmur, garde-bras de déférence"] = {
225036,
225056,
},
["Focalisation des sens"] = {
225049,
},
["Sens focalisés"] = {
225051,
},
["Elaguer"] = {
225052,
},
["Illidan Test Spell 01"] = {
225053,
225054,
},
["Arbre explosif"] = {
225058,
},
["Armure améliorée"] = {
225059,
225060,
},
["Champion : Marin Brouillecaboche"] = {
225061,
},
["Tempête arboricole 1"] = {
225063,
},
["Tempête arboricole 2"] = {
225064,
},
["Tempête arboricole 3"] = {
225065,
},
["Application d’auras de tempête arboricole"] = {
225066,
},
["Poison corrupteur"] = {
225067,
},
["Imprégnation d’essence vitale"] = {
225068,
},
["Conversation de Krosus à 75%"] = {
225069,
},
["Conversation de Krosus à 50%"] = {
225070,
},
["Conversation de Krosus à 25%"] = {
225071,
},
["Intro du scénario d’acquisition du guerrier Protection"] = {
225072,
},
["Rameaux constricteurs"] = {
225073,
},
["Verrouillage d’interface de joueur"] = {
225074,
},
["Esprit vide"] = {
225076,
},
["Champion : amiral de la flotte Téthys"] = {
225077,
},
["Pluie infecte"] = {
225079,
225081,
},
["Intro du scénario d’acquisition du guerrier Armes"] = {
225086,
},
["Champion : seigneur Ravenholdt"] = {
225088,
},
["Aura : progression de Hodir 1"] = {
225090,
},
["Étreinte des aspects"] = {
225092,
},
["*Enchaînement des Arcanes"] = {
225096,
},
["Portail : quitter Ulduar (téléportation)"] = {
225097,
},
["Horde Aggro Area Trigger Large"] = {
225098,
},
["Grand déclencheur de zone d’aggro - Alliance"] = {
225099,
},
["Station de recharge"] = {
225100,
},
["Téléportation gangrenée"] = {
225103,
},
["Libération arcanique"] = {
225105,
225583,
},
["Conversation de la mort de Krosus"] = {
225106,
},
["Conversation de gouffre - phase 5"] = {
225109,
},
["Conversation de Tyrande"] = {
225111,
},
["Ping de Tyrande 0"] = {
225112,
},
["Saut céleste vers Val’sharah"] = {
225114,
225115,
},
["Assaut arcanique"] = {
225119,
},
["_JKL - SQL Reference"] = {
225121,
},
["Onde de choc cristalline"] = {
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
["Délicieux gâteau !"] = {
225126,
225723,
231290,
},
["Balayage des Arcanes"] = {
225127,
225721,
},
["Tranquillité du Puits de la nuit"] = {
225128,
225724,
225725,
229670,
},
["Triumvirat"] = {
225129,
},
["Constellations"] = {
225136,
},
["Porte astrale"] = {
225137,
},
["Prescience"] = {
225139,
244642,
409311,
410089,
},
["Contrat infernal"] = {
225140,
},
["Rage gangrenée"] = {
225141,
225777,
},
["Pacte infâme"] = {
225142,
225774,
},
["Horde - Entrer dans le rivage Brisé"] = {
225143,
},
["Entrer dans le rivage Brisé"] = {
225144,
},
["Scène client du départ pour le rivage Brisé"] = {
225147,
},
["Scène d’introduction"] = {
225150,
228719,
},
["Voir ce que vous ne voulez pas"] = {
225151,
},
["Banco royal : téléportation d’Oculeth"] = {
225154,
},
["Piège-doigt de Frizzo"] = {
225155,
281262,
},
["Accepter la quête : Banco royal"] = {
225159,
},
["Saut céleste vers Azsuna"] = {
225162,
225163,
},
["Invocation de chiens de feu"] = {
225164,
225165,
225174,
225175,
},
["Éruption du Brasier infernal"] = {
225166,
225169,
225171,
},
["Pacte de diablotin"] = {
225167,
},
["Invocation d’élémentaires de feu"] = {
225168,
225170,
225176,
225177,
},
["Invocation du seigneur du Feu"] = {
225172,
225178,
},
["Pierre tombale de goule"] = {
225173,
},
["Balise cendrelangue"] = {
225179,
},
["Ecorce enchantée"] = {
225181,
},
["Ordres d’archers"] = {
225182,
},
["Foi d’initié du Buffle"] = {
225185,
},
["Serment d’écuyer"] = {
225186,
},
["Vœux d’acolyte"] = {
225187,
},
["Avis de recherche de bandit"] = {
225188,
},
["Symbole terrestre"] = {
225189,
},
["Bague runique d’aspirant"] = {
225190,
},
["Démon en soi"] = {
225198,
},
["Transformation en homme invisible"] = {
225199,
},
["Bénax"] = {
225200,
},
["Growing Egg Sac Cosmetic"] = {
225204,
225259,
},
["Téléportation vers Achérus"] = {
225206,
},
["Assaut inébranlable"] = {
225207,
225208,
},
["Abandonner la quête - Lancement préliminaire de Grommash"] = {
225209,
},
["Immunité - Arcanes"] = {
225210,
},
["Sort de démarrage de véhicule - Annulation d’immunité"] = {
225211,
},
["Déclencheur de visuel - Ombrefruit"] = {
225213,
},
["Déclencheur de visuel - Eau purifiée"] = {
225216,
},
["Déclencheur de visuel - Lys nocturne"] = {
225217,
},
["Flèches multiples sombres"] = {
225218,
},
["Saut céleste vers Tornheim"] = {
225219,
225220,
},
["Taillade pernicieuse"] = {
225222,
344226,
},
["Fusées !"] = {
225228,
225229,
277458,
457432,
460864,
},
["Saut céleste vers Suramar"] = {
225232,
225233,
},
["Conversation de phase finale"] = {
225234,
225236,
225242,
},
["Flammes !"] = {
225235,
225237,
},
["Conversation de la mort - vague 1"] = {
225239,
},
["Enchaînement turbo"] = {
225240,
225241,
},
["Vérificateur de subornation d’Arluin"] = {
225244,
225245,
},
["Activation des nœuds de lignes telluriques proches"] = {
225246,
},
["Vérificateur d’alimentation de Theryn"] = {
225248,
},
["Aluneth libérée - explosion"] = {
225253,
},
["Incantation IA - Mana utilisé"] = {
225257,
},
["Invocation d’une jeune araignée venimeuse"] = {
225260,
225261,
225262,
},
["Terreur persistante"] = {
225263,
},
["Incantation IA - Mana utilisé : 2"] = {
225264,
},
["Incantation IA - Nourrir Theryn"] = {
225265,
},
["Laboratoire secret de Putricide"] = {
225276,
225295,
},
["Morsure enflammée"] = {
225286,
},
["Chant de flammes"] = {
225290,
1228226,
},
["Sort de descente volontaire de véhicule - Annulation d’immunité"] = {
225293,
},
["Souffle putréfiant"] = {
225296,
},
["Annulation d’aura : Collecte d’énergie"] = {
225299,
},
["Scène de la tombe - démonistes"] = {
225301,
},
["Tombe de Sargeras : chute - téléportation de retour"] = {
225303,
},
["Scribouillage"] = {
225305,
},
["Entaille creusée"] = {
225309,
225310,
225312,
},
["Cosmetic - Chaos Portal"] = {
225314,
},
["Enseigner les escales des aigles"] = {
225315,
},
["Traits du chaos aléatoires"] = {
225318,
},
["Colère de drake"] = {
225324,
225325,
225329,
},
["Écailleux attrapé"] = {
225326,
},
["Écailleux touché par un poisson"] = {
225327,
},
["Réconfort de la Lumière"] = {
225328,
},
["Visuel choisi"] = {
225330,
},
["Maintien d’invocation : gardien de Thalyssra 01"] = {
225331,
},
["Invocation du gardien de Thalyssra 01"] = {
225332,
},
["Invocation du gardien d’Arluin 01"] = {
225333,
},
["Maintien d’invocation : gardien d’Arluin 01"] = {
225334,
},
["Illidan Hurlorage"] = {
225336,
},
["Déclencheur de zone Arluin 01"] = {
225337,
},
["Déclencheur de zone Thalyssra 01"] = {
225338,
},
["Safety in the Shadows"] = {
225339,
},
["Pièces de l’Œil clos"] = {
225342,
},
["Cadavre siphonné"] = {
225345,
},
["Annulation d’abandon d’aura"] = {
225350,
},
["Aura de livre 1"] = {
225351,
},
["Aura de livre 2"] = {
225352,
225353,
},
["Réputation maximum auprès de la garde de la Lune"] = {
225354,
},
["Rugissement menaçant"] = {
225358,
},
["Aura d’écho 1"] = {
225359,
},
["Aura d’écho 2"] = {
225360,
225361,
},
["Pisteur d’énergie - Transformation en oiseau initiale"] = {
225364,
},
["Ne peut hébéter"] = {
225367,
},
["Aura de barrière 1"] = {
225369,
},
["Aura de barrière 2"] = {
225370,
225371,
},
["Pisteur d’énergie - Transformation en oiseau"] = {
225375,
},
["Incantation de transformation en araignée"] = {
225376,
},
["Scène 02 : les gardiens se ruent vers la porte"] = {
225377,
225378,
},
["Crachat sanguinolent"] = {
225379,
225380,
225381,
225382,
225383,
225384,
225385,
},
["Incantation de transformation en oiseau"] = {
225386,
},
["Pisteur d’énergie - Transformation en araignée"] = {
225387,
},
["Bouclier du protecteur"] = {
225389,
225391,
225399,
236240,
1226097,
},
["Poussière stellaire"] = {
225390,
},
["Lumière verte gangrenée"] = {
225392,
},
["Skyjumping - Vehicle State Done - JMC"] = {
225394,
},
["Placer…"] = {
225402,
},
["Ping de victime de Transfert"] = {
225403,
},
["Fusion culinaire"] = {
225405,
225406,
},
["Hurlement éploré"] = {
225407,
},
["Salve de flétrissement"] = {
225410,
},
["Siphon de masse"] = {
225412,
},
["Malédiction des noctambules"] = {
225414,
225415,
},
["Drain des vivants"] = {
225420,
},
["Vœu de Délas"] = {
225421,
},
["Peluche magique"] = {
225422,
},
["Levez-vous, paladin"] = {
225423,
225426,
},
["Trouver cible de Frénésie"] = {
225424,
},
["Frénésie de faim"] = {
225425,
225509,
225511,
},
["Portail de ville : Shala’nir"] = {
225428,
},
["Conversation d’intro 1"] = {
225430,
},
["Auto-étourdissement + Visuel"] = {
225431,
},
["Conversation d’intro 2"] = {
225432,
},
["Conversation d’intro 3"] = {
225433,
},
["Portail de ville : Sashj’tar"] = {
225434,
},
["Portail de ville : Kal’delar"] = {
225435,
},
["Portail de ville : Faronaar"] = {
225436,
},
["Cosmétique - Vents violents"] = {
225437,
225438,
225439,
225441,
},
["Portail de ville : Lian’tril"] = {
225440,
},
["Extraction de sang de Sargeras"] = {
225443,
},
["Marche du généralissime"] = {
225455,
},
["Entaille sauvage"] = {
225466,
255931,
},
["Latence d’Écho temporel - Anneau arcanétique"] = {
225471,
},
["Cannibalisme - cosmétique"] = {
225476,
},
["Chevaucher le gangrecanon"] = {
225477,
},
["Alerte incendie !"] = {
225479,
},
["Parchemin magique"] = {
225480,
},
["Déchirure dramatique"] = {
225484,
427635,
446779,
},
["Livre magique"] = {
225491,
},
["Lancer le scénario du temple d’Élune"] = {
225492,
},
["Llorian déverrouillé"] = {
225493,
},
["Latence d’Écho temporel - Rayons delphuriques"] = {
225494,
},
["Arme prodigieuse ramassable"] = {
225496,
},
["Imprégnation corrompue"] = {
225497,
225503,
},
["Peut lancer un rituel néfaste"] = {
225498,
},
["Conversation - Warrior Havi Intro"] = {
225499,
},
["Scène client - Attaque des démons"] = {
225500,
225644,
226700,
226847,
},
["Scène des boulets de canon"] = {
225502,
},
["Annulation de blessures générales"] = {
225504,
},
["Don des éléments"] = {
225506,
},
["Latence d’Écho temporel - Tourment récurrent"] = {
225507,
},
["Latence d’Écho temporel - Orbe percetrame"] = {
225508,
},
["Tir vigilant"] = {
225510,
},
["Charge de bombe à sort"] = {
225513,
},
["Invocation d’un clampant"] = {
225516,
},
["Glyphe de la biche"] = {
225531,
},
["Glyphe de floraison automnale"] = {
225534,
233059,
},
["Grimoire du seigneur du Vide"] = {
225558,
},
["Métamorphose de sang"] = {
225562,
},
["Invocation d’un traqueur frénétique"] = {
225566,
},
["Ecusson d’honneur"] = {
225567,
},
["Transformation de la lentille de téléportation - PETITE"] = {
225569,
},
["Stalker Ping Hungerer"] = {
225570,
},
["Portail de Suramar 04"] = {
225571,
225582,
},
["Échec de l’invocation d’un mouton"] = {
225572,
},
["Champion : Thassarian"] = {
225575,
},
["Crête des Vents rieurs"] = {
225576,
},
["Champion : Nazgrim"] = {
225577,
},
["Aspersion du Puits de la nuit"] = {
225579,
},
["Champion : Koltira"] = {
225580,
},
["Breuvage des tempêtes : abandon"] = {
225581,
},
["Prévention de portail de Suramar 04"] = {
225584,
},
["Invocation d’eau des glaciers"] = {
225586,
},
["Champion : Thoras Trollemort"] = {
225587,
},
["Cible prioritaire"] = {
225591,
351956,
1242343,
},
["Traqueur de téléportation de la Horde"] = {
225594,
228798,
290400,
},
["Chaise magique"] = {
225612,
},
["Writhing Egg Sac Ping"] = {
225618,
},
["Suivi de crédit : Aerodel"] = {
225625,
},
["Piédestal de chevalier de la mort"] = {
225626,
},
["Invocation d’Aerodel"] = {
225628,
},
["Placer la P.E.M."] = {
225629,
},
["Etat visuel P.E.M."] = {
225630,
225631,
225632,
226022,
},
["Discussion de Thal’kiel - Invocation de crâne"] = {
225633,
225634,
225636,
225639,
225640,
225641,
},
["Parler à Allari"] = {
225648,
},
["Vue de l’ombre"] = {
225649,
283372,
323342,
422392,
1291081,
},
["Baston du Freux - Portail de téléportation - Sortie"] = {
225651,
},
["Trésor"] = {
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
["Salutations"] = {
225656,
461559,
},
["Menacer un Gnome"] = {
225658,
},
["Pouvoir héroïque"] = {
225660,
},
["Cancel Finale Cutscene"] = {
225661,
},
["Glapie"] = {
225663,
1294165,
},
["Lumipelage"] = {
225664,
},
["Portail de Suramar 05"] = {
225665,
225667,
},
["Prévention de portail de Suramar 05"] = {
225666,
},
["Vavavouuum !"] = {
225668,
},
["Qualité améliorée"] = {
225669,
},
["Déclencheur d’annulation de l’incantation de Roc (CRÉATEUR DE DÉMON)"] = {
225671,
},
["Portail de Suramar 06"] = {
225673,
225675,
},
["Prévention de portail de Suramar 06"] = {
225674,
},
["Nourrir le misérable sacrenuit"] = {
225677,
225690,
},
["Marqueur"] = {
225681,
229939,
278475,
345080,
423422,
423444,
423450,
423454,
},
["Promesses de N’ero"] = {
225683,
},
["Regardez, une arme des anciens"] = {
225684,
},
["Rien à voir ici"] = {
225685,
},
["Arme de druide - réaction"] = {
225686,
},
["Ramasser le Murloc"] = {
225687,
},
["Murloc souvenir en peluche"] = {
225688,
},
["Faux - discussion"] = {
225689,
},
["Championne : grande inquisitrice Blanchetête"] = {
225692,
},
["Claws of Ursoc Chat"] = {
225694,
},
["Crocs d’Ashamane - discussion"] = {
225695,
225709,
},
["G’Hanir - discussion"] = {
225697,
225714,
},
["Sabre-de-mana curieux débloqué"] = {
225698,
},
["Champion : Tord-Tripes"] = {
225701,
},
["Museler le démon"] = {
225702,
},
["Champion : Amal’thazad"] = {
225703,
},
["Repoussement à l’arrière-plan de Dargrul"] = {
225704,
},
["Champion : Darion Mograine"] = {
225705,
},
["Cosmétique - Invocation d’un diablotin"] = {
225706,
},
["Griffes d’Ursoc - discussion"] = {
225707,
},
["Invocation de Cendreux"] = {
225708,
},
["Latence d’Écho temporel - Explosion convergente"] = {
225711,
},
["Latence d’Écho temporel - Singularité chronique"] = {
225712,
},
["Activation de hibou gardien"] = {
225728,
463466,
},
["Enchantement de givre"] = {
225729,
},
["Enchantement des Arcanes"] = {
225730,
},
["Frappe terrassante"] = {
225732,
261438,
},
["Bulle de Glapie"] = {
225740,
},
["Suppression de la bulle de Glapie"] = {
225741,
},
["Portail de sortie - Conversation"] = {
225742,
},
["Portail de la Légion de Niskara"] = {
225745,
},
["Téléportation à Fer-de-Lance"] = {
225747,
},
["Téléportation à Bouclier-des-Tempêtes"] = {
225748,
},
["Signe de l'hippopotame"] = {
225749,
},
["Impatient d’en découdre"] = {
225750,
225751,
},
["Signe du lièvre"] = {
225752,
},
["Signe du dragon"] = {
225753,
},
["Porte de la mort de Dalaran"] = {
225754,
},
["Glapie - technique passive"] = {
225755,
},
["Glapie - ciblage"] = {
225756,
},
["Glapie - pris pour cible"] = {
225757,
},
["Visuels d’Ysera"] = {
225758,
},
["Téléporteur de sortie de secours"] = {
225759,
226060,
274682,
275024,
},
["Sortie du tonneau de Corne-d’Ebène"] = {
225760,
},
["Météore du Néant"] = {
225764,
},
["Hippogriffe à plumes telluriques"] = {
225765,
},
["Matrice de défense débloquée"] = {
225773,
225775,
},
["La part du diable"] = {
225776,
},
["Conversation d’introduction du travailleur - Corne-d’Ebène"] = {
225779,
},
["Sorcéclat"] = {
225780,
225781,
225784,
},
["Canalisation cosmétique"] = {
225782,
368481,
1267034,
},
["Visuel de canalisation cosmétique"] = {
225783,
},
["Attaque d’allié 01"] = {
225785,
},
["Attaque d’allié 02"] = {
225786,
225789,
225791,
225793,
},
["Signe du guerrier"] = {
225787,
},
["Attaque d’allié 03"] = {
225792,
},
["Départ de Corne-d’Ebène"] = {
225794,
},
["Mojo super épais"] = {
225798,
},
["Distorsion temporelle supérieure"] = {
225800,
},
["Piliers de la nuit"] = {
225804,
225805,
225806,
225807,
},
["Inversion temporelle"] = {
225809,
369719,
},
["Catalyseur de mana"] = {
225818,
},
["Création d’un bassin de mana"] = {
225819,
},
["Arcano-lavage"] = {
225820,
},
["Créer une arcano-douche"] = {
225821,
},
["Etincelant"] = {
225822,
231940,
231965,
},
["Déploiement d’un globe lumineux"] = {
225824,
},
["Invocation d’une anomalie astrale"] = {
225825,
},
["Dispersion de faons"] = {
225827,
253715,
},
["Ouvrir le poudrier"] = {
225828,
},
["Invocation d’infernal colossal"] = {
225830,
},
["Colossal Infernal Dummy"] = {
225831,
},
["Feu follet nocteluit"] = {
225832,
225836,
},
["Rêve éveillé"] = {
225835,
225838,
225839,
278513,
278958,
392221,
392223,
},
["Reflet chatoyant"] = {
225840,
},
["Lieu où Arthas a tué son père"] = {
225841,
},
["Effet spécial de tempête de mana - Tornade"] = {
225842,
},
["Effet spécial de tempête de mana - Crépitement"] = {
225844,
},
["Send Reset Event"] = {
225849,
},
["Illidan s’écrase au sol"] = {
225850,
},
["Force de répulsion"] = {
225851,
},
["Ronces toxiques"] = {
225856,
225858,
},
["Torrent d’eau"] = {
225859,
},
["Placer la technique active sur la barre"] = {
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
["Prospection de masse de tellurium"] = {
225902,
},
["Prospection de masse de gangreschiste"] = {
225904,
},
["Venin de l’âme"] = {
225908,
225909,
},
["Rupture interne"] = {
225917,
},
["Évènement d’arrivée"] = {
225918,
},
["Téléportation : autel de Kron"] = {
225920,
},
["Cosmetic - Chef's Hat visual for Hozen"] = {
225922,
},
["_JKL - Global Player Test"] = {
225924,
},
["Téléportation de Dalaran"] = {
225925,
},
["Arru - niveau 3"] = {
225930,
},
["Griffe-hirsute - niveau 3"] = {
225931,
},
["Tombe-Furie l’Affamé - niveau 3"] = {
225932,
},
["Infusion spirituelle"] = {
225934,
},
["Sekhan - niveau 3"] = {
225935,
},
["Roupille - niveau 3"] = {
225936,
},
["Iris - cosmétique"] = {
225937,
},
["Noble-bois majestueux - niveau 3"] = {
225941,
},
["Téléportation vers le Rêve d’émeraude"] = {
225949,
},
["Cosmetic - Secret Weapon Channeling"] = {
225950,
},
["Apparence de fonts des esprits - cosmétique"] = {
225952,
},
["Essence absorbée"] = {
225953,
},
["Téléportation de Xavius vers le Rêve d’émeraude"] = {
225954,
},
["Tracking Quest - W2 - Dalaran - Talked to Khadgar"] = {
225957,
},
["Abandon - Clear Quest"] = {
225959,
},
["Incantation IA - livre magique de la retraite de Vargoth"] = {
225961,
},
["Bond sanglant"] = {
225962,
225963,
396637,
396639,
411809,
427173,
427175,
427182,
},
["Arrivée à la forge d’Odyn"] = {
225964,
},
["Glapie - invocation de lapin"] = {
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
["Sortie de la Gueule"] = {
225993,
},
["Retiré du cercle"] = {
225994,
},
["Jeune hippo céleste passif 2"] = {
225996,
},
["Évacuer"] = {
226000,
},
["Jeune hippo céleste passif 2 - annulation"] = {
226001,
},
["Test de Dynamiser"] = {
226004,
},
["Visuel de protection tellurique - cosmétique"] = {
226007,
},
["Sortie du temple du Serpent de jade"] = {
226008,
},
["Introduction d’Elerethe - Conversation"] = {
226009,
},
["Tourbeffroi - niveau 3"] = {
226010,
},
["Ombrenoire - niveau 3"] = {
226011,
},
["Sorsei - niveau 3"] = {
226012,
},
["Bahagar - niveau 3"] = {
226013,
},
["Rappel des Arcanes"] = {
226016,
},
["Transformation initiale de druide"] = {
226017,
},
["Bouclier des magi"] = {
226023,
226024,
},
["Forme de druide"] = {
226025,
},
["Défense des Arcanes"] = {
226033,
},
["Holy Fire Aura - Cosmetic"] = {
226035,
},
["Tribune pre-rivage Brisé"] = {
226036,
},
["Proclamation scandalisée"] = {
226040,
},
["Voir Invisibilité de quête 1"] = {
226041,
},
["Voice of Thunder - Abandon Teleport"] = {
226042,
},
["Voice of Thunder - Abandon"] = {
226043,
},
["Symétrie shivarra"] = {
226045,
226318,
},
["Transformation de druide"] = {
226046,
},
["Proclamation heureuse"] = {
226047,
},
["Proclamation méditative"] = {
226048,
},
["Hammer in the Deep - Abandon"] = {
226049,
},
["Hammer in the Deep - Abandon Teleport"] = {
226050,
},
["Vérification de plaque ardente du Brise-Monde"] = {
226053,
},
["Crâne du supplicié"] = {
226054,
},
["Supplanter le rayon d’interaction - 15 mètres"] = {
226058,
},
["Gardiennes : conversation de fin (humanoïde)"] = {
226059,
},
["Aide aux éléments"] = {
226064,
},
["Téléportation du transport de Joel"] = {
226065,
},
["Appel strident"] = {
226070,
226079,
},
["Expulsion du fourré"] = {
226074,
},
["Cauchemars éveillés"] = {
226075,
},
["Sol teinté d’ombre"] = {
226081,
},
["Sol teinté de flammes"] = {
226082,
},
["Permission d’aura de Heurt terrestre"] = {
226086,
},
["Décharge électrique XLC"] = {
226087,
},
["Placer la charge d’hydroglycérine - Horde"] = {
226090,
},
["Interaction avec Arluin"] = {
226092,
},
["Placer la charge d’hydroglycérine - Alliance"] = {
226094,
},
["Création de tigre à dents de sabre"] = {
226095,
},
["Création d’hippogriffe"] = {
226097,
},
["Armes héroïques : paladin"] = {
226101,
},
["Trait de la nuit"] = {
226102,
431303,
463455,
},
["Gants en écailles légères"] = {
226105,
},
["Brassards en écailles légères"] = {
226106,
},
["Ceinture en écailles légères"] = {
226107,
},
["Pourpoint en écailles légères"] = {
226108,
},
["Bottes en écailles légères"] = {
226109,
},
["Bottines chamaniques"] = {
226110,
},
["Pantalon en écailles légères"] = {
226111,
},
["Haubert en anneaux"] = {
226112,
},
["Bottes en anneaux"] = {
226113,
},
["Cuirasse en écailles crépitantes"] = {
226114,
},
["Jambières bleues en anneaux"] = {
226115,
},
["Brassards en anneaux"] = {
226116,
},
["Jambières en anneaux"] = {
226117,
},
["Gantelets en anneaux"] = {
226118,
},
["Ceinture en anneaux"] = {
226119,
},
["Épaulettes en lutinécaille"] = {
226120,
},
["Espauliers en anneaux"] = {
226121,
},
["Poignes élémentaires"] = {
226122,
},
["Gantelets en écailles lourdes"] = {
226123,
},
["Couvre-bras en écailles lourdes"] = {
226124,
},
["Braies en lutinécaille"] = {
226125,
},
["Pantalon en écailles lourdes"] = {
226126,
},
["Cordelière en lutinécaille"] = {
226127,
},
["Cotte en écailles lourdes"] = {
226128,
},
["Espauliers en écailles lourdes"] = {
226129,
},
["Pourpoint en lutinécaille"] = {
226130,
},
["Gants en lutinécaille"] = {
226131,
},
["Ceinture en écailles lourdes"] = {
226132,
},
["Couvre-bras en lutinécaille"] = {
226133,
},
["Bottes en écailles lourdes"] = {
226134,
},
["Chaperon en écailles lourdes"] = {
226135,
},
["Diadème en lutinécaille"] = {
226136,
},
["Bottes en lutinécaille"] = {
226137,
},
["Donner la pierre démoniaque au personnage-joueur"] = {
226138,
},
["Reforger le familier"] = {
226140,
},
["Conversation : formation de la troupe A"] = {
226143,
},
["Illustration d’Infusion tellurique"] = {
226147,
},
["Décharge électrique XLH"] = {
226148,
},
["Décharge électrique XLR"] = {
226149,
},
["Décharge électrique XLA"] = {
226151,
},
["Ley Infusion Ping"] = {
226152,
},
["Boost 2.0 [Hunter|Beast] - Pacify Pet"] = {
226154,
},
["Bonus 2.0 [Spécial Infanterie] - Forcer la fin du combat"] = {
226155,
},
["Marque de l’Esprit de la lune"] = {
226156,
226157,
226158,
},
["Réparation maximale"] = {
226159,
229877,
},
["Arrivée à Meredil"] = {
226160,
226161,
},
["Le calice manquant : abandon"] = {
226162,
},
["Illustration d’Infusion spirituelle"] = {
226163,
},
["Spiritual Infusion Ping"] = {
226164,
},
["Énergie statique"] = {
226165,
253866,
264785,
},
["Tous les projectiles"] = {
226166,
226167,
226168,
},
["Mâchonner"] = {
226169,
289491,
},
["Apparition de Plomboméga"] = {
226171,
},
["Kill Credit: Lord Maxwell Tyrosus"] = {
226173,
},
["Fiole de gelée verte"] = {
226175,
},
["Forceitem Owlcat Feather"] = {
226176,
},
["Déclencheur de jet de dé"] = {
226179,
226418,
},
["Xavius - Dynamiser - Phase 1"] = {
226184,
},
["Xavius - Dynamiser - Phase 3"] = {
226185,
},
["Râtelier d’armes nagas - cosmétique"] = {
226188,
},
["Fin du scénario de l’Arcavia : Pénétrer dans Shal’Aran"] = {
226189,
},
["7.0 Paladin Order Hall Cosmetic - See World Quest Nuke Templar"] = {
226190,
},
["Xavius - Dynamiser - Début"] = {
226192,
},
["Xavius - Dynamiser - Phase 2"] = {
226193,
},
["Gouffre Grouillant"] = {
226194,
},
["Invocation de la tête de Khadgar"] = {
226201,
226202,
},
["Cosmetic - Large Arcane Explosion"] = {
226204,
},
["Reconstitution des Arcanes"] = {
226206,
},
["Sombre miasme"] = {
226207,
335699,
335711,
337180,
1246231,
},
["Combattant allié - annulation"] = {
226208,
},
["Aura d’annulation de Renversement"] = {
226213,
},
["Manifestation"] = {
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
450875,
1257647,
1259816,
1264221,
1286140,
1286141,
1286219,
1286642,
},
["Forceitem First Book"] = {
226223,
},
["Forceitem Reward Book"] = {
226224,
},
["Renvoi volatil"] = {
226229,
},
["Espoir ténu"] = {
226231,
},
["Codex de l’esprit tranquille"] = {
226234,
226241,
226248,
227239,
227240,
},
["Stefan Barbe-de-givre - Repousser"] = {
226235,
},
["Visuel de Bouclier de roche"] = {
226238,
226239,
226240,
},
["Vide de flétrissement"] = {
226246,
},
["Repousser Stefan Barbe-de-givre"] = {
226247,
},
["Corne-Céleste"] = {
226252,
226255,
226260,
226268,
},
["Annulation de l’aura de Neige-Plume"] = {
226253,
},
["Tracking Quest - W2 - Dalaran - Talked to Brann"] = {
226254,
},
["Effet de colonne - Portail de Suramar (hangar à bateaux)"] = {
226261,
},
["Tribune de Xe’ra"] = {
226265,
},
["Dernier message : Rayon sacré"] = {
226266,
},
["Détergent surpuissant"] = {
226267,
226270,
},
["Codex de commandement : chaînes"] = {
226272,
},
["Libération du sabre-de-mana gangre-lié"] = {
226280,
226289,
},
["Incantation IA - gangreportail"] = {
226282,
},
["1 000 000 de points de dégâts de siège"] = {
226283,
},
["Ascension démoniaque"] = {
226285,
226362,
226383,
},
["Téléportation de la Horde"] = {
226286,
},
["7.0 Demon Hunter Order Hall Cosmetic - See World Quest Nuke Core"] = {
226288,
},
["Notes de recherches perdues"] = {
226297,
},
["Point lumineux de banshee"] = {
226299,
},
["Sabre-de-mana amical"] = {
226306,
},
["Corruption du tellurium"] = {
226307,
},
["Familier cerf"] = {
226308,
},
["Module alimenté"] = {
226310,
226461,
},
["Forme d’esprit de l’aigle"] = {
226319,
},
["Flamme de l’âme de fortification"] = {
226322,
226323,
},
["Flamme de l’âme d’empressement"] = {
226325,
226333,
},
["Flamme de l’âme de clairvoyance"] = {
226326,
226334,
},
["Flamme de l’âme de régénération"] = {
226327,
226335,
},
["Flamme de l’âme de fustigation"] = {
226329,
226336,
},
["Chasseur de démons - Amélioration 6"] = {
226330,
},
["Chasseur de démons - Implémentation 6"] = {
226337,
},
["Chasseur de démons - Implémentation 7"] = {
226338,
},
["Chasseur de démons - Amélioration 7"] = {
226341,
},
["Guide des îles Brisées"] = {
226342,
233368,
329288,
},
["Visuel de nigaud sacrenuit - cosmétique"] = {
226343,
},
["Abandon - Fin de la quête"] = {
226345,
232282,
},
["Fracasser la pierre"] = {
226347,
394795,
},
["Crédit de botte poussiéreuse"] = {
226348,
},
["Mort du cerf"] = {
226356,
},
["Crédit de s’échapper de la Ménagerie"] = {
226358,
},
["7.0 Paladin Order Hall Cosmetic - See World Quest Nuke - Shipment State"] = {
226360,
},
["Tracking Quest - W2 - Dalaran - Jaina Leaves"] = {
226363,
},
["Visuel de fantôme ténébreux"] = {
226366,
250638,
251383,
259678,
312531,
312534,
},
["Glaives gravés à la gangrène"] = {
226367,
226454,
},
["Tient les Larmes d’Elune"] = {
226373,
},
["Vers la Ténèbre de l’Au-delà"] = {
226374,
226375,
},
["Familier créature mécanique"] = {
226391,
},
["Familier hydre"] = {
226395,
},
["Familier rylak"] = {
226397,
},
["Familier potamodonte"] = {
226398,
},
["Familier navrecorne"] = {
226399,
},
["Familier sabot-fourchu"] = {
226400,
},
["Tribune de la scène de Dalaran - Légion"] = {
226402,
},
["Tribune de la scène de Dalaran - vide"] = {
226403,
},
["Balayage de braise"] = {
226406,
315740,
},
["Malédiction de la nuit"] = {
226407,
},
["Flambenuit"] = {
226408,
357451,
357454,
422535,
422536,
},
["Annulation de la suite de quêtes du prêtre"] = {
226410,
226413,
},
["Invocation de victime"] = {
226411,
},
["Conversation de la porte du caveau de Corne-d’Ebène"] = {
226416,
},
["Portail de givrefeu chargé"] = {
226417,
},
["Détection d’emplacement de coffre au trésor"] = {
226419,
},
["Terre en fusion"] = {
226425,
226426,
226427,
289513,
289514,
358464,
358465,
412943,
},
["Malice du feu follet corrompu"] = {
226446,
},
["Projection astrale"] = {
226448,
},
["Incantation IA - Cristal cauchemardesque"] = {
226449,
},
["Visuel de nigaud sacrenuit - cosmétique, fermé"] = {
226453,
},
["Extraction tellurique"] = {
226455,
},
["Incantation IA - Eau infernale"] = {
226456,
},
["Cogneur des Arcanes"] = {
226458,
226460,
},
["Eau infernale"] = {
226469,
226478,
},
["Ichor sanguin"] = {
226489,
226510,
226512,
340299,
340324,
342073,
},
["Glaive gravé à la gangrène 2"] = {
226501,
},
["Lancer la scène du client : Broxigar démolit le visage"] = {
226502,
},
["Protection invisible : abandon"] = {
226507,
},
["Téléportation du repas"] = {
226508,
},
["Les ennemis de l’air : abandon"] = {
226509,
},
["Trait crépusculaire"] = {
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
["AU VOLEUR !"] = {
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
["Visuel de viande"] = {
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
["Transformation de viande"] = {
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
["Cosmetic Knockback"] = {
226781,
1228475,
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
["Gangrène concentrée"] = {
226668,
},
["Kill Credit: Prophet Velen"] = {
226669,
},
["Transformation de serviteur"] = {
226677,
},
["Auto-téléportation - Visuel uniquement"] = {
226678,
},
["Doigts gangrenés"] = {
226680,
},
["Sphère de sagesse miraculeuse"] = {
226682,
},
["Nuit dévorante"] = {
226687,
262809,
},
["Furie"] = {
226694,
305773,
1266326,
},
["Demon High Alert Ping"] = {
226697,
},
["En mission"] = {
226701,
},
["Voir la petite cible A"] = {
226702,
},
["Voir la petite cible B"] = {
226703,
},
["Voir la petite cible C"] = {
226704,
},
["Voir le petit interrupteur"] = {
226705,
},
["Voir la grande cible A"] = {
226706,
},
["Voir la grande cible B"] = {
226707,
},
["Voir la grande cible C"] = {
226708,
},
["Voir le grand interrupteur"] = {
226709,
},
["Parler à Sylvannas"] = {
226711,
},
["Invocation de Broxigar le Rouge"] = {
226712,
226714,
},
["Éclatement corrompu"] = {
226713,
},
["Bumper Ping"] = {
226715,
},
["Décharge gangrenée"] = {
226717,
239573,
240742,
240744,
242733,
1216839,
1253497,
1311579,
},
["Déclencheur général 1 pour soi"] = {
226721,
},
["Réponse du Khadglobe"] = {
226723,
},
["Rage d’ettin"] = {
226737,
},
["Kill Credit: Plan Made"] = {
226758,
},
["Du sang neuf : abandon"] = {
226762,
},
["Stabiliser le portail"] = {
226764,
234818,
235023,
352411,
},
["Coup avec la garde"] = {
226770,
},
["Générique - apparition en 2 s"] = {
226777,
},
["Utiliser l’échelle"] = {
226789,
},
["Disparition de Hautsabot"] = {
226800,
},
["Revenu de la Ténèbre de l’Au-delà"] = {
226811,
},
["Faon secouru"] = {
226813,
},
["Bouclier de Reinhardt"] = {
226825,
},
["Bile de wyrm"] = {
226837,
},
["Lanceur d’amorce explosive magnétisée"] = {
226841,
},
["Conversation : introduction de Mograine"] = {
226844,
},
["Le sang de notre ennemi : abandon"] = {
226849,
},
["Quand on veut, on peut : abandon"] = {
226850,
},
["Sur les traces de l’archimage : abandon"] = {
226851,
},
["Révélation du seigneur des abîmes terminée"] = {
226853,
},
["Révélation du seigneur des abîmes"] = {
226854,
228117,
},
["Flux tellurique de Shal’Aran"] = {
226856,
},
["Connaisseur en arquevin"] = {
226857,
},
["Kill Credit: Dreadlord"] = {
226858,
},
["Kill Credit: Pit Lord"] = {
226859,
},
["Provocations de Thrall et du démon"] = {
226861,
},
["Amplification arcanique"] = {
226862,
},
["Force le personnage-joueur à provoquer"] = {
226864,
},
["Toucher de l’arcan’dor"] = {
226865,
},
["Rayon de mana"] = {
226868,
},
["Flacon de mana de Durant"] = {
226869,
},
["Annulation de transformation du dragon"] = {
226871,
},
["Déflagration calcinante"] = {
226874,
},
["Appel de Xe’ra"] = {
226875,
226878,
},
["Vaillant"] = {
226876,
},
["Harpoon Kill Credit"] = {
226883,
},
["Thrall parle"] = {
226886,
},
["Obliger le joueur à faire parler Thrall"] = {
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
["Grande aura bleue avec base Furie-des-vents"] = {
226903,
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
["Erunak et Adelee parlent du sceptre"] = {
226917,
},
["Meryl alité"] = {
226918,
},
["Combattant allié - annulation des améliorations de bonus passifs"] = {
226919,
},
["Zap d’énergie"] = {
226931,
},
["Conversation : Khadgar - retard"] = {
226933,
},
["Crachat d’ichor"] = {
226936,
271498,
304799,
304800,
304804,
304806,
317500,
},
["Explosion d’énergie"] = {
226937,
376772,
1232843,
},
["Course des tranchées"] = {
226938,
},
["Récupération de mana ancestral"] = {
226941,
226945,
226946,
},
["Etrange énergie"] = {
226944,
},
["Explosion 2.0"] = {
226949,
},
["Cosmetic - Drink Mug"] = {
226952,
},
["Expulsion parasitaire"] = {
226955,
},
["Convocation de Xe’ra"] = {
226956,
226962,
226964,
226968,
226973,
228309,
},
["Souvenir ancien"] = {
226957,
226961,
226965,
226969,
226972,
},
["Visions du Titan noir"] = {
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
["Objet - déclencheur d’Agilité"] = {
226990,
},
["Férocité démoniaque"] = {
226991,
},
["Boost 2.0 [Druid|Balance] - Wait for Moonfire"] = {
227003,
},
["Boost 2.0 [Druid|Balance] - Wait for Solar Wrath Astral Power"] = {
227012,
},
["Champions: Summon Vehicle (Miner)"] = {
227017,
},
["Etincelle tellurique"] = {
227023,
231941,
},
["Coup de pied furieux"] = {
227033,
},
["Neutralisation d’énergies anormales"] = {
227039,
},
["Sectionné"] = {
227040,
},
["Tome de l’esprit tranquille"] = {
227041,
227043,
},
["Attaque automatique d’Illidan"] = {
227044,
},
["Orage infernal"] = {
227047,
},
["Réparer le portail"] = {
227048,
227050,
},
["Portail de Suramar"] = {
227049,
},
["Légionnaire Bourbie"] = {
227051,
},
["Chevalier-capitaine Bourbie"] = {
227052,
},
["Quitter pour la file d’attente du rivage Brisé"] = {
227058,
},
["Invocation d’un acolyte de la garde de la Lune"] = {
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
["Domination gangrenée"] = {
227072,
333889,
474380,
},
["Une diversion retentissante : scène côté client"] = {
227076,
},
["Essence des Arcanes"] = {
227077,
227387,
227608,
227609,
227705,
},
["Chute de la lune"] = {
227082,
227083,
},
["Llorian débloqué"] = {
227086,
},
["Bombe à sort chargée"] = {
227088,
227092,
},
["Vérificateur de mana"] = {
227090,
},
["Croc-de-Neige"] = {
227093,
},
["Fixation d’ombrefiel"] = {
227101,
},
["Hurlorage"] = {
227102,
227104,
},
["Visuel de Faible écho arcanique"] = {
227109,
},
["Visuel d’Écho arcanique clignotant"] = {
227110,
},
["Visuel d’Écho arcanique vibrant"] = {
227111,
},
["Lâcher d'œuf de lapin du Jardin des nobles"] = {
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
["Arcanes surpuissantes +4"] = {
227144,
},
["Arcanes surpuissantes +12"] = {
227145,
},
["Arcanes surpuissantes +30"] = {
227146,
228207,
},
["Zone sécurisée"] = {
227147,
},
["Etince-elle"] = {
227149,
},
["Periodic Trigger Dummy"] = {
227152,
227163,
227552,
},
["Déviation focalisée"] = {
227153,
},
["Fureur du cosmos"] = {
227154,
227232,
},
["Arcanes surpuissantes +16"] = {
227159,
},
["Faucon de guerre"] = {
227160,
227231,
},
["Effondrement d’étoile"] = {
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
["En phase avec le Néant"] = {
227162,
},
["Arcanes surpuissantes +8"] = {
227165,
},
["[DNT] Cosmetic - Heart State - Love Canoe"] = {
227166,
},
["Invocation d’Alodi"] = {
227167,
},
["Décaniller"] = {
227172,
},
["Retombées"] = {
227174,
},
["Boost 2.0 [Shaman|Enh] - Advanced Combat B - Watcher"] = {
227175,
},
["Boost 2.0 [Druid|Balance] - Advanced Combat B - Watcher"] = {
227176,
},
["Ténèbres amplifiées"] = {
227178,
},
["Ryan's Test Aura"] = {
227182,
},
["[UNUSED]The Right Weapon for the Job: In Oceanus Cove Cave Micro"] = {
227204,
},
["Etape 04 terminée"] = {
227205,
},
["2e portail ouvert"] = {
227210,
},
["Utiliser Fureur du cosmos"] = {
227211,
},
["Children's Week - Magni Conv"] = {
227222,
},
["Invisibilité du fort Grommash"] = {
227223,
},
["Children's Week - Sylvanas Conv"] = {
227224,
},
["Rugissement corrompu"] = {
227233,
227234,
227235,
},
["Brise-siège"] = {
227237,
227328,
},
["Dummy Spell"] = {
227238,
227317,
227525,
227527,
227530,
227536,
227549,
227887,
228298,
228301,
228307,
228308,
228725,
228726,
229084,
279401,
279402,
279405,
279427,
279430,
280500,
280501,
280503,
280504,
280505,
280506,
280507,
280508,
280509,
280510,
304040,
1287396,
},
["Téléportation en haut de l’escalier"] = {
227244,
227245,
},
["Téléportation en bas de l’escalier"] = {
227246,
227247,
},
["Aura d’obscurcissement de Segacedi"] = {
227248,
},
["Création du champ d’obscurcissement de Segacedi"] = {
227249,
},
["Montée en selle rapide"] = {
227252,
},
["Commandant des Flétris"] = {
227261,
},
["Manifestation d'Azzinoth"] = {
227264,
227277,
227281,
},
["Invocation d'énergie volatile"] = {
227267,
234416,
},
["Volatile Energy Passive"] = {
227268,
},
["Abandonner la quête - Pré-lancement - Karazhan"] = {
227271,
},
["Supplanter le rayon d’interaction - 4 mètres"] = {
227273,
},
["Concentrated Alluring Perfume Spill - Visual Test"] = {
227275,
},
["Baguette de Gwindle ornementale"] = {
227276,
},
["Décharge fulgurante"] = {
227278,
227279,
227285,
227289,
227465,
},
["Invocation d'orbe de nuit"] = {
227282,
227283,
},
["Enveloppe lisse"] = {
227292,
},
["Amalgame de pouvoir"] = {
227297,
230210,
230212,
230225,
},
["Éruption arcanétique"] = {
227300,
},
["Expéditions"] = {
227303,
273743,
273746,
304905,
304906,
338946,
344241,
},
["Énergie tellurique"] = {
227305,
},
["DNT - Rudaux's Dance Floor"] = {
227309,
},
["Avancée de Corvaltus"] = {
227311,
},
["Énergie perturbée"] = {
227312,
},
["Surin empoisonné"] = {
227319,
227325,
228065,
},
["Invocation de Mackay Barbe-en-Feu"] = {
227324,
},
["Gloutonnerie"] = {
227327,
227330,
264004,
349627,
},
["Sifflet de maître de vol"] = {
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
["Sans cavalier"] = {
227338,
},
["Mezair"] = {
227339,
227693,
254644,
},
["Éclair éblouissant"] = {
227341,
},
["Invocation de Thalanor"] = {
227342,
},
["Déferlante de brume"] = {
227344,
},
["Fantasmagique !"] = {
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
["La prise du portail : abandon"] = {
227357,
},
["Charge spectrale"] = {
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
["Malheur de la mère"] = {
227372,
},
["Démarrage de quêtes : suite de quête de Suramar"] = {
227373,
},
["Main ouverte"] = {
227388,
233428,
},
["Mortel à bord"] = {
227389,
227390,
},
["La pièce"] = {
227392,
227395,
},
["Tirage chanceux"] = {
227393,
227396,
},
["Main pleine"] = {
227394,
227397,
},
["Défi à la gravité"] = {
227405,
227406,
227444,
227447,
},
["Odyn Energy Controller - Holy"] = {
227407,
},
["Nouvelle croissance"] = {
227408,
227409,
},
["Sublime éclat"] = {
227410,
227416,
},
["Odyn Energy Controller - Thunder"] = {
227411,
},
["Philtre d’amour nº 13"] = {
227412,
},
["Imprégner de mana"] = {
227413,
227414,
},
["Bulle explosive"] = {
227420,
227434,
},
["Rune d'ombre"] = {
227438,
},
["Trombe de flamme audacieuse"] = {
227449,
227452,
227453,
227467,
227471,
},
["Ailes de l'assistant ailé"] = {
227450,
},
["Dynamisation de dévoreur de mana"] = {
227451,
232066,
},
["Lancer de bidules"] = {
227461,
},
["Tranchant tourbillonnant"] = {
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
1253629,
1253651,
1253653,
1253655,
1253659,
1253671,
1253681,
},
["Absorption du mana résiduel"] = {
227466,
},
["[DNT] Kill Credit - Prot Ritual Complete"] = {
227470,
},
["Conversation d’intro de Vandros"] = {
227476,
},
["Tempête de flammes"] = {
227480,
230213,
230215,
230226,
231952,
231963,
231978,
358425,
358426,
358427,
},
["Vide explosif"] = {
227492,
269104,
314612,
},
["Chapeau à bougie"] = {
227497,
},
["Tenue de soubrette"] = {
227505,
},
["Essence de décimation"] = {
227507,
},
["Repentir de masse"] = {
227508,
},
["Têtes multiples"] = {
227512,
227642,
},
["Montrer les crocs"] = {
227514,
256390,
256391,
269624,
269625,
269787,
270651,
},
["Emote de boss"] = {
227515,
246841,
250485,
313353,
314393,
330998,
401691,
},
["Sésame 2.0 - Abandon de la quête 3b du rivage Brisé"] = {
227516,
},
["Sésame 2.0 - Marquer les quêtes d’intro 1 et 2 comme terminées"] = {
227517,
},
["Vide d’énergie"] = {
227523,
227524,
227528,
},
["Teleport from Lost Wisp [DNT]"] = {
227533,
},
["Confirmation d’acquisition de spécialisation"] = {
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
["Mucus ardent"] = {
227539,
228758,
232777,
357619,
357634,
357640,
},
["Amélioration couverture H"] = {
227540,
},
["Trait morne"] = {
227543,
},
["Apparition - foudre bleue"] = {
227547,
},
["Bouclier ablatif"] = {
227548,
},
["Faux gangrenée"] = {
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
["Bouclier plaie-des-mages"] = {
227553,
},
["Fureur corruptrice"] = {
227556,
},
["Tome de l’esprit ouvert"] = {
227561,
227563,
},
["Codex de l’esprit ouvert"] = {
227562,
227564,
227565,
227569,
},
["Salive caustique"] = {
227566,
228768,
232798,
357620,
357636,
357644,
},
["Coup de pied ardent"] = {
227568,
},
["Décharge sombre"] = {
227570,
228769,
232800,
357626,
357635,
357643,
},
["Souffle du gardien"] = {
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
["Amorce de base"] = {
227599,
},
["Entracte"] = {
227601,
1273410,
},
["Intermission end"] = {
227603,
},
["Inexhaustible"] = {
227613,
},
["Éclair flamboyant"] = {
227615,
227621,
228249,
228958,
},
["Armes surpuissantes"] = {
227616,
},
["Karazhan Naughty Opera Enters Combat"] = {
227619,
},
["Epreuve d'Odyn"] = {
227626,
228911,
},
["Projectiles perforants"] = {
227628,
227641,
227644,
},
["Explosion imparable"] = {
227629,
229644,
230989,
230990,
231277,
231278,
303878,
},
["Attaque montée"] = {
227636,
272523,
},
["Tourbillon de métal"] = {
227637,
227643,
227646,
227651,
},
["Piaffement"] = {
227638,
227640,
},
["Liens de Lumière"] = {
227656,
227822,
227829,
228900,
},
["_JKL - SQL Helper"] = {
227668,
},
["Vol arcanique"] = {
227671,
},
["Ame d'Illidan"] = {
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
["Rencontre des éléments"] = {
227720,
227721,
227735,
},
["Pierre de divination de mana"] = {
227723,
},
["Amas de mana ancestral chatoyant"] = {
227729,
},
["Appel du conseil"] = {
227740,
},
["Crédit d’espion suivi"] = {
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
["Rituel du tonnerre"] = {
227777,
227780,
230222,
230224,
230228,
},
["Hiver incessant"] = {
227779,
227806,
228222,
228232,
228588,
},
["Téléportation - étape 2"] = {
227791,
227792,
},
["Scène d’exécution"] = {
227801,
227803,
},
["Vents de la justice"] = {
227802,
227807,
227808,
227959,
232250,
238021,
},
["Insensible à la lance de Lumière"] = {
227815,
},
["Tête baissée"] = {
227816,
227833,
228344,
229480,
},
["Rempart sacré"] = {
227817,
253072,
432459,
432496,
432607,
432800,
},
["Ping de la mégère"] = {
227819,
},
["Chevaucher le balai"] = {
227821,
},
["Vestiaire"] = {
227832,
227844,
227845,
227846,
227851,
},
["Choix du personnage-joueur - dissipation"] = {
227834,
},
["Possède déjà une arme prodigieuse"] = {
227842,
227849,
262852,
},
["Connaissance de l’arme prodigieuse"] = {
227850,
238562,
},
["Vulnérabilité percetrame"] = {
227856,
},
["Scène de téléportation de Dalaran visionnée"] = {
227857,
},
["Legion Launch Day - Auto Teleport"] = {
227858,
227859,
228934,
228968,
228969,
},
["Jouer la scène de téléportation de Dalaran"] = {
227861,
},
["7.1 Opera Naughty Intro Conversation"] = {
227864,
},
["Odyn Intro Completed"] = {
227865,
},
["Etat de Khadgar pré-lancement"] = {
227866,
},
["Recherches culinaires : maquereau d’argent"] = {
227867,
},
["Éventail à six plumes"] = {
227868,
227869,
},
["Trait de vent"] = {
227870,
410760,
},
["D’un battement de cil"] = {
227871,
319651,
},
["Abominable purge"] = {
227872,
},
["Fallen Steeds: Abandon"] = {
227873,
},
["Accomplissement impie : abandon"] = {
227874,
},
["Lancer la quête de lancement de Legion"] = {
227875,
281351,
},
["Vents"] = {
227878,
},
["Coopération avec les Gardiennes : abandon"] = {
227879,
},
["Préparatifs de l’invasion : abandon"] = {
227880,
},
["Charge dans la bataille"] = {
227882,
228688,
},
["Rugissement bondissant"] = {
227883,
227894,
227902,
229350,
},
["Inverseur"] = {
227884,
},
["Éveiller la Lumière : abandon"] = {
227885,
},
["Power Tap Whisper"] = {
227888,
},
["Larguer le SI:7 : abandon"] = {
227890,
},
["Où est passé Mathias ? Abandon"] = {
227893,
},
["Retour dans les terres de Feu : abandon"] = {
227895,
},
["La puissance d’une âme : abandon"] = {
227897,
},
["Tablier de Popotte"] = {
227898,
},
["Le lion terrassé"] = {
227899,
},
["Piège fantomatique"] = {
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
["Préparer la guerre : abandon"] = {
227901,
},
["Le destin de la Horde"] = {
227911,
},
["La source de Freya : abandon"] = {
227916,
},
["Prose assommante"] = {
227917,
},
["Lien statique"] = {
227919,
227928,
227932,
227935,
},
["Baisser de rideau"] = {
227925,
},
["Sous le feu des projecteurs"] = {
227931,
312926,
},
["Supprimer les effets temporaires"] = {
227936,
},
["Passer l’introduction du rivage Brisé"] = {
227951,
227952,
},
["Corne de Gjallar"] = {
227953,
228136,
},
["Tortue de guerre d’Arcadie"] = {
227956,
},
["Flammerolle ignée"] = {
227964,
},
["Souffle fielleux"] = {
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
["Vase fielleuse"] = {
227970,
227972,
},
["Summon Khadgar's Upgraded Servant 2"] = {
227971,
},
["Tempête de livres"] = {
227978,
334686,
334716,
334720,
},
["General Trigger 1 (AE)"] = {
227979,
301348,
},
["Oxydoréduction fielleuse"] = {
227982,
},
["Admiration fervente"] = {
227983,
},
["Cabossage d’armure"] = {
227985,
},
["Dragon des tempêtes du gladiateur vindicatif"] = {
227986,
},
["Cloche de dîner !"] = {
227987,
},
["Dragon des tempêtes du gladiateur intrépide"] = {
227988,
},
["Dragon des tempêtes du gladiateur cruel"] = {
227989,
},
["Liquéfaction fielleuse"] = {
227990,
227992,
227993,
228984,
},
["Dragon des tempêtes du gladiateur féroce"] = {
227991,
},
["Dragon des tempêtes du gladiateur opiniâtre"] = {
227994,
},
["Dragon des tempêtes du gladiateur autoritaire"] = {
227995,
},
["Caméra secouée par séisme 10 s"] = {
227997,
},
["Corrosion fielleuse"] = {
227998,
},
["Déluge de pièces"] = {
227999,
228000,
228001,
228008,
228009,
},
["Summon Khadgar's Upgraded Servant 3"] = {
228002,
},
["Don de charité"] = {
228010,
228017,
},
["Jet de soupe"] = {
228011,
},
["Fauché"] = {
228014,
},
["Restes"] = {
228015,
228019,
244819,
244820,
254895,
},
["Lien des Valarjar"] = {
228016,
228018,
229469,
229529,
229530,
},
["Bain de brumes"] = {
228021,
228627,
228854,
},
["Puissance des val'kyrs"] = {
228022,
},
["Puissance des Valarjar"] = {
228024,
},
["Already Has Key"] = {
228031,
},
["Gardien de la reine oubliée"] = {
228048,
228049,
},
["Orbe de corrosion"] = {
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
["Aura : entrée dans la pièce de Hodir et Thorim"] = {
228071,
},
["Aura : sortie de la pièce de Hodir et Thorim"] = {
228072,
},
["Attention : c’est l’anarchie"] = {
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
["Levée des brumes"] = {
228125,
231736,
231852,
232327,
},
["Préparation au donjon"] = {
228128,
},
["Start Boss 2 Intro Conversation"] = {
228134,
},
["Faveur du Néant"] = {
228138,
228139,
},
["Observation cosmique"] = {
228140,
},
["Encensoir géant de Marfisi"] = {
228141,
},
["Encensé"] = {
228142,
},
["No Man’s Land"] = {
228157,
},
["Au dépôt"] = {
228158,
},
["Sur le Tristerail"] = {
228159,
},
["Marteau pilon"] = {
228164,
},
["(DNT) Tyrande Talks to Elothir 1"] = {
228169,
},
["Téléportation depuis « Un destin à accomplir »"] = {
228170,
},
["Attendre 3 secondes avant le Changement de phase"] = {
228172,
},
["Cosmétique - Etat alpha 75%"] = {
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
["Appelé au combat"] = {
228194,
},
["Débridé"] = {
228201,
},
["Créer une pierre de divination de mana"] = {
228203,
},
["Tablette arcanique de Falanaar"] = {
228211,
241228,
},
["Arena Starting Area Marker"] = {
228212,
},
["Époussetage brutal"] = {
228213,
228215,
228221,
232165,
},
["Énergie protégée"] = {
228217,
},
["Bloqueur de sorts"] = {
228219,
},
["Lumière gardienne"] = {
228223,
},
["Chaud devant !"] = {
228225,
332820,
346458,
1291160,
1291161,
1291348,
},
["7FX Nightborne Arcane Portal State"] = {
228230,
},
["Summon Shadow Dagger General  Bunny"] = {
228236,
},
["Amorce de signature"] = {
228237,
},
["Sanglot terrifiant"] = {
228239,
},
["Toucher maudit"] = {
228241,
},
["Runic Brand - Clean Up"] = {
228242,
},
["Langue de givre"] = {
228246,
228247,
228248,
},
["Langue des ombres"] = {
228250,
228251,
228253,
},
["Succion d'âme"] = {
228254,
228255,
},
["Rehgar Intro [DNT]"] = {
228263,
},
["Corrosion de l'âme"] = {
228265,
470218,
},
["Bannissement de l’âme"] = {
228267,
367771,
1253909,
1279514,
1279517,
},
["Mae Stance Cosmetic"] = {
228268,
},
["Collecte d’échantillon"] = {
228271,
401397,
},
["Invocation de molosse fantôme"] = {
228276,
},
["Liens de servitude"] = {
228277,
},
["Œuf personnel"] = {
228290,
},
["Taillade du Néant"] = {
228293,
},
["Phase 1 - Stormforged Periodic"] = {
228296,
},
["Phase 1 - Draw Power Periodic"] = {
228297,
},
["Vide purifiant"] = {
228299,
},
["Néant guérisseur"] = {
228304,
},
["Estafilade sauvage"] = {
228305,
},
["Apprendre Guide des îles Brisées"] = {
228311,
233367,
},
["Déluge de Vide"] = {
228314,
228315,
253069,
253074,
272755,
272757,
308838,
310784,
},
["Éclair du Néant"] = {
228316,
},
["Brasero proche"] = {
228317,
},
["Projection explosive"] = {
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
},
["Bouclier de Krota"] = {
228323,
},
["Image du Gardien"] = {
228334,
228338,
228339,
},
["Déluge d'essence"] = {
228337,
230239,
},
["Saisie de feu"] = {
228341,
228359,
},
["Dissolution des arcanes"] = {
228343,
1278930,
},
["Froid de l'hiver"] = {
228358,
},
["Equarrissage d'âme"] = {
228363,
},
["Cœur de la Lumière"] = {
228367,
231242,
231243,
231244,
231245,
},
["Souffle de l’effroi"] = {
228368,
228370,
228371,
},
["Brumes de Helheim"] = {
228372,
},
["Supplice des noyés"] = {
228374,
},
["Cadavre à butin"] = {
228375,
228392,
},
["Ancre"] = {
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
["Glyphe de bond tonitruant"] = {
228378,
228381,
},
["Bond tonitruant"] = {
228379,
},
["Lier l'esprit - Rés."] = {
228393,
},
["Marque de la peau lourde"] = {
228398,
228399,
228402,
228403,
228404,
},
["Marque de la prêtresse antique"] = {
228400,
228401,
228408,
228409,
228410,
},
["Marque du soldat aguerri"] = {
228405,
228406,
228407,
},
["Accès aux ruines de Falanaar"] = {
228411,
},
["Epingler les maraudeurs gangregardes"] = {
228412,
},
["Aura de zone de source arcanique"] = {
228419,
},
["Arcane Font FX - Medium"] = {
228420,
},
["Spell Override: First Arcanist’s Token"] = {
228427,
},
["Assaut lointain"] = {
228431,
},
["Cosmetic: Nightborne Omni Cast"] = {
228432,
},
["The Imposter: Hay Bale - 03. Hay Bale Explosion"] = {
228433,
},
["Aura de chaînes utilisées"] = {
228434,
},
["Altar Area Dummy"] = {
228435,
},
["Marche de la Légion"] = {
228445,
228446,
},
["Robustesse des Sacrenuit"] = {
228448,
228449,
},
["Énergie stabilisée"] = {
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
["Goût du mana"] = {
228461,
},
["Chevalière de Melandrus"] = {
228462,
233001,
233005,
},
["Brysngamen, Torque de Helheim"] = {
228463,
228464,
},
["Instinct de Bjorn"] = {
228465,
},
["Éclats de puissance"] = {
228467,
228468,
},
["Good Tile Passed (DNT)"] = {
228480,
},
["Log Visual"] = {
228482,
},
["Cœur de démon enflammé"] = {
228483,
228489,
},
["Cœur de démon ténébreux"] = {
228484,
228490,
},
["Cœur de démon coercitif"] = {
228485,
228491,
},
["Cœur de démon murmurant"] = {
228486,
228492,
},
["Cœur de démon immense"] = {
228487,
228493,
},
["Courroux sacrenuit"] = {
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
["Sécurisation"] = {
228517,
},
["Frappe de l'ancre"] = {
228519,
230997,
},
["Flirt"] = {
228526,
},
["Ysera Corruption Movie"] = {
228531,
},
["Marque d’Aquaos"] = {
228538,
},
["Reform Visual"] = {
228558,
272405,
},
["Parfum ensorcelant"] = {
228559,
},
["Reform Visual State 1"] = {
228568,
},
["Reform Visual State 2"] = {
228569,
},
["Séduit"] = {
228576,
},
["Pouvoir enveloppant"] = {
228577,
},
["Appâté"] = {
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
["Urne hantée"] = {
228626,
348723,
},
["Phase Prereq"] = {
228629,
},
["Summon Karazhan Upside Down Trash Vehicle"] = {
228677,
},
["IGC_Movie_test"] = {
228679,
},
["Démon interrogé"] = {
228682,
},
["Ecume volatile"] = {
228684,
228809,
228817,
228824,
},
["Masque d’orc"] = {
228687,
},
["Gnome Male Mask"] = {
228689,
},
["PvP Rules Enabled for Dummy"] = {
228695,
},
["Principes de guerre"] = {
228696,
},
["Globe lumineux kal’dorei"] = {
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
},
["Frappe tentaculaire"] = {
228731,
231295,
231296,
231298,
267364,
267382,
267385,
271487,
271491,
271596,
277249,
303831,
303832,
304076,
304077,
304079,
304083,
313363,
341839,
343435,
406057,
406058,
456879,
456880,
456884,
1213426,
1213427,
1227280,
1227621,
1243723,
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
["Ecume volatile ardente"] = {
228744,
228794,
},
["Thal'kiel's Chatter - Dreadstalker Summon"] = {
228745,
},
["Thal'kiel's Chatter - Dreadstalker BLOCKER"] = {
228746,
},
["Thal'kiel's Chatter - Dreadstalker"] = {
228747,
},
["Kit de réacteurs gobelins"] = {
228764,
},
["Réacteurs gobelins"] = {
228765,
286109,
},
["Attaque de citoyens"] = {
228771,
},
["Élimination de civil"] = {
228774,
},
["Create Conversation: Valewalker's Burden Outro"] = {
228777,
},
["Immunité absolue"] = {
228779,
326701,
},
["Flot de puissance"] = {
228789,
270638,
270640,
270641,
400835,
400836,
},
["Mèche"] = {
228795,
228820,
228821,
449264,
1264332,
1264335,
},
["Embrasement d’âme"] = {
228796,
228800,
345211,
345214,
345251,
369197,
369215,
403403,
404385,
423611,
},
["Tentacule d’ancrage"] = {
228797,
228828,
229334,
},
["Traqueur de téléportation de l’Alliance"] = {
228799,
290398,
},
["Warp In FX"] = {
228802,
},
["Levée de tempête"] = {
228803,
},
["Ecume volatile saumâtre"] = {
228810,
228811,
},
["Déflagration de canon !"] = {
228812,
228815,
},
["Ecume volatile sombre"] = {
228818,
228819,
},
["Volonté du roi de la montagne"] = {
228825,
},
["Os ardents"] = {
228829,
228830,
228844,
},
["Mod Scale Increase"] = {
228831,
228832,
},
["Éclats dentelés"] = {
228834,
},
["Cosmetic Mana Drain"] = {
228840,
},
["Bouclier d'éclat-d’os"] = {
228845,
},
["Pulvérisation de bouclier d’éclat-d’os"] = {
228848,
},
["Frénésie des Worgens"] = {
228850,
},
["Course d'élan"] = {
228855,
228856,
228857,
228860,
228866,
},
["Générateur de mana actif"] = {
228861,
},
["Bouclier principal actif"] = {
228865,
},
["C'est chaud"] = {
228867,
},
["Nova corrosive"] = {
228872,
},
["Explosion profane"] = {
228875,
},
["Enchaînés l'un à l'autre"] = {
228876,
},
["Ligne de front"] = {
228878,
},
["Jugement impie"] = {
228883,
228884,
},
["Affichage du cachet"] = {
228886,
},
["_JKL - DÉBOGAGE - Mention de succès"] = {
228888,
},
["Sombre ressac"] = {
228889,
},
["Embruns glacés"] = {
228891,
},
["_JKL - History Test"] = {
228901,
},
["Area Trigger Controller"] = {
228907,
},
["Examen de la balise"] = {
228908,
228989,
228990,
},
["Permanent Feign Death (Burned, Partial HP, Fel)"] = {
228909,
},
["Lance forge-foudre"] = {
228914,
228915,
228918,
228932,
239142,
},
["La Fureur des Titans"] = {
228916,
228917,
},
["Raie des eaux sombres"] = {
228919,
},
["Ramassage du vase"] = {
228922,
229000,
},
["Ping d'ouverture de cage"] = {
228926,
240791,
},
["Intro du scénario d’acquisition du voleur Assassinat"] = {
228927,
},
["Clue 3"] = {
228939,
},
["Profanation de cadavre"] = {
228941,
1258077,
},
["Available"] = {
228943,
},
["Test Periodic Proc Visual"] = {
228945,
228946,
},
["Invocation de fragment d'âme"] = {
228950,
},
["Invocation de gondole sacrenuit"] = {
228951,
},
["Cri d'agonie de courserêve"] = {
228965,
},
["Message d'Oculeth"] = {
228966,
},
["Evan O'Shivers - Burnt Aura"] = {
228970,
},
["Gate Siege - Cutscene"] = {
228972,
},
["Coldmist Stalker Spawn"] = {
228976,
},
["Coldmist Stalker Web Spawn"] = {
228980,
},
["Lancer un orbe d'eau"] = {
228982,
},
["Flaque caustique"] = {
228993,
228994,
},
["Venin caustique"] = {
228995,
1286000,
1290036,
},
["Langue-de-wyrm mangeant de la viande"] = {
228997,
228999,
},
["Cancel Maintain Summon: Thalyssra"] = {
229001,
},
["Cancel Maintain Summon: Arluin"] = {
229002,
},
["Collecte d'essence d'âme"] = {
229007,
},
["Transformation : maître de siège Mar'tak"] = {
229008,
},
["Targeting - Being Fixated"] = {
229011,
},
["Transformation : Kormrok"] = {
229014,
},
["Trajet en bateau sacrenuit"] = {
229015,
},
["Tête parlante d’Aargoss"] = {
229016,
},
["An Elven Problem Completion Conversation"] = {
229017,
229073,
},
["Rame à deux mains prête"] = {
229019,
},
["Bouclier de braises"] = {
229025,
},
["Affres de l'agonie"] = {
229026,
229028,
229029,
229030,
229031,
249148,
249149,
},
["Transformation : Kilrogg Œil-Mort"] = {
229033,
},
["Warm Up Suramar Siege Scenario"] = {
229034,
},
["Transformation : Gurtogg Fièvresang"] = {
229036,
},
["Transformation : Velhari la Despote"] = {
229040,
},
["Sac en soie tissée imprégnée"] = {
229041,
229043,
229045,
229062,
},
["Transformation : Xhul'horac"] = {
229046,
},
["Transformation : Mannoroth"] = {
229057,
},
["Transformation : Archimonde"] = {
229058,
},
["Invocation de Fulgur"] = {
229065,
},
["Annuler aura : porter Oculeth"] = {
229067,
},
["A Familiar Face Accept Conversation"] = {
229069,
},
["Écho de Medivh"] = {
229074,
234508,
234820,
},
["Présence de Medivh"] = {
229077,
},
["Conversation d'intro"] = {
229078,
229472,
229814,
230393,
231011,
231703,
232333,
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
},
["Boucherie de langue-de-wyrm"] = {
229080,
229081,
},
["Lancer d'arquevin"] = {
229082,
},
["Structure Credit"] = {
229088,
},
["Gueule-d’Effroi"] = {
229090,
},
["Avorton frigbold"] = {
229091,
},
["Grouillant nérubien"] = {
229092,
},
["Petit enragé du magma"] = {
229093,
},
["Proto-dragonnet bardé de fer"] = {
229094,
},
["Page runeforgé"] = {
229095,
},
["Bébé du sanctum"] = {
229096,
},
["Petit enragé hivernal"] = {
229097,
},
["Flagellant mordant"] = {
229098,
},
["Ultrachariotte G0-R41-0N"] = {
229099,
},
["Tentacule rampant"] = {
229100,
},
["Olécrane"] = {
229101,
},
["Halhaine"] = {
229103,
},
["Jeune dragonnet âme-brisée"] = {
229104,
},
["Goule besogneuse"] = {
229105,
},
["Ame malfaisante"] = {
229106,
},
["Ressusciter Fulgur"] = {
229111,
229143,
229146,
},
["BUG - Immune: Knockback causing grey cast bars"] = {
229118,
},
["Tir puissant"] = {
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
["Swish tué"] = {
229130,
},
["Invocation de Swish"] = {
229131,
},
["Interaction de Medivh"] = {
229132,
},
["Fixation récente"] = {
229135,
},
["Inversion des Arcanes"] = {
229145,
},
["On reste tranquille"] = {
229152,
},
["Dernière volonté"] = {
229154,
1215747,
1215748,
},
["Send Jailer Event"] = {
229155,
},
["Écran"] = {
229156,
229893,
},
["Invocation de flétri en colère"] = {
229158,
229203,
},
["Ombres chaotiques"] = {
229159,
},
["Transformation : Fielsang"] = {
229167,
},
["Test for Players"] = {
229168,
229169,
},
["Activation de protection"] = {
229170,
},
["Transformation : gangreseigneur Zakuun"] = {
229172,
},
["Salve de nettoyage"] = {
229173,
},
["Rune de Vantus : Odyn"] = {
229174,
229177,
229180,
229183,
229186,
},
["Rune de Vantus : Guarm"] = {
229175,
229178,
229181,
229184,
229187,
},
["Rune de Vantus : Helya"] = {
229176,
229179,
229182,
229185,
229188,
},
["Arcanymo inversé"] = {
229190,
},
["Legion Portal Credit"] = {
229191,
},
["Orbe à gravitons"] = {
229192,
},
["Nagrand Crowd Reaction Trigger"] = {
229193,
229194,
},
["Téléportation au donjon de groupe : \144Œil de l’éternité"] = {
229196,
},
["Illumination de dalle"] = {
229202,
229289,
229295,
229296,
229297,
},
["Illumination des dalles noires"] = {
229204,
},
["Nagrand Low Health Cooldown Aura"] = {
229205,
},
["Potion de puissance prolongée"] = {
229206,
229217,
229218,
229220,
},
["Dissolution des Flétris"] = {
229208,
301810,
},
["Illumination des dalles blanches"] = {
229210,
},
["Arène de Nagrand - Les Chanteguerres"] = {
229211,
},
["Arène de Nagrand - Les Loups-de-Givre"] = {
229212,
},
["Lancer d'orbe de télémancie"] = {
229213,
230839,
231094,
},
["Initialisation des dalles"] = {
229214,
},
["Électrifier la piste de danse"] = {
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
["Onde sonore"] = {
229221,
231710,
},
["Abandon Quest - Suramar Finale Scenario"] = {
229222,
},
["Aboutissement du siège"] = {
229224,
},
["Transformation de Plaie-de-Nuit"] = {
229226,
},
["Hologramme"] = {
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
["Identification de souvenir"] = {
229233,
229234,
229235,
},
["Attribution de ressources de domaine (200)"] = {
229238,
},
["Parchemin mystérieux runelié"] = {
229239,
229240,
229268,
229274,
229440,
230391,
230394,
},
["Ordre : Gangrerayon"] = {
229242,
},
["Fel Beam Visual"] = {
229245,
229246,
},
["Arc de tempête"] = {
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
["Présence de la Première arcaniste"] = {
229266,
},
["Esprit imprégné"] = {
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
["Ordre : Bombardement"] = {
229284,
},
["Déplacement du cavalier"] = {
229292,
229298,
229562,
229563,
229564,
229565,
},
["Accès autorisé"] = {
229299,
1280667,
},
["Invisibilité de l'arcaniste"] = {
229301,
229881,
},
["Réanimation des morts-vivants"] = {
229302,
},
["Boneshard Cosmetic"] = {
229303,
229304,
},
["Explosion du générateur de mana"] = {
229306,
},
["Reflet d'ombres"] = {
229307,
},
["Repli"] = {
229308,
381959,
442431,
453858,
1241601,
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
["Accélération du rythme"] = {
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
["Déplacement de la tour"] = {
229329,
229331,
229335,
229567,
229568,
229569,
229570,
},
["Déguisement de langue-de-wyrm"] = {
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
["Accès obtenu"] = {
229348,
},
["Make Dazzle Visible"] = {
229351,
},
["Dazzle Fixate"] = {
229357,
},
["Téléportation : phare"] = {
229361,
},
["Siege Scenario Wrap Up Scene"] = {
229362,
},
["Plaisanterie de Khadgar et Oculeth"] = {
229368,
},
["Téléportation d'Andaris"] = {
229369,
},
["Déplacement du fou"] = {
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
["Disque prismatique d’archimage"] = {
229376,
241854,
287982,
},
["Veilleur ligelumière de grand prêtre"] = {
229377,
240981,
},
["Déplacement de la reine"] = {
229380,
229382,
229384,
229392,
229411,
},
["Ban Lu, compagnon de grand maître"] = {
229385,
240963,
},
["Loup-faucon loyal de maître chasseur"] = {
229386,
239829,
},
["Vainqueur couvepeste de seigneur de la mort"] = {
229387,
241411,
},
["Wyrm sanguinaire de seigneur de bataille"] = {
229388,
241491,
},
["TEMP Vashj’ir - Introduction - Contournement"] = {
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
["7.X - Correction - Personnages propulsés ayant abandonné le rivage Brisé"] = {
229399,
},
["Champ de force d'Andaris"] = {
229401,
229885,
},
["Mare de lave"] = {
229402,
458662,
},
["Lancer une graine de dévastation"] = {
229403,
229406,
229412,
},
["[DNT] Withered Drain Andaris"] = {
229409,
},
["Obtention de l'apparence"] = {
229414,
234765,
},
["Triomphe du prétendant"] = {
229415,
229416,
229418,
229907,
229932,
229970,
234764,
},
["Hurleur gangrebrisé de vengeur"] = {
229417,
241856,
1255431,
},
["Glouton"] = {
229419,
280824,
334511,
},
["Kill Credit - Secured Breach"] = {
229421,
},
["Déplacements du roi"] = {
229423,
},
["Déplacement du roi"] = {
229424,
},
["Taillade régalienne"] = {
229425,
229426,
229427,
229429,
229574,
},
["Vol pour le pic de Thorim"] = {
229431,
},
["Téléportation : port d'Astravar"] = {
229432,
},
["Nuage enchanté"] = {
229433,
463615,
463617,
463618,
},
["Armer les citoyens rebelles"] = {
229434,
233234,
},
["Téléportation : retour à Shal'Aran"] = {
229436,
},
["Kill Credit - Spoke with Valtrois"] = {
229437,
},
["Loup-faucon féroce de maître chasseur"] = {
229438,
},
["Loup-faucon terrible de maître chasseur"] = {
229439,
},
["Pièce d’échecs"] = {
229442,
229467,
229470,
},
["Pandaren tué"] = {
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
["Victoire du chariot ennemi"] = {
229452,
},
["Chevaucher le nuage"] = {
229453,
},
["Tirer le pousse-pousse de Brassefroid"] = {
229460,
229464,
229497,
},
["Teleport - Cloud Puzzle"] = {
229462,
},
["Concours de danse"] = {
229465,
},
["Déplacer la pièce"] = {
229468,
},
["Andaris Teleport v2"] = {
229473,
},
["Bloquer le pousse-pousse de Brassefroid"] = {
229475,
229476,
},
["Mythic: Call Add"] = {
229478,
},
["Ours de guerre vicieux"] = {
229486,
229487,
},
["Nightborne Weaponry - Staff"] = {
229488,
},
["Royauté"] = {
229489,
303348,
458027,
464941,
464942,
},
["La cour du roi"] = {
229490,
229493,
},
["Coup de pied de maître brasseur"] = {
229491,
229492,
},
["Placement de piège"] = {
229498,
319980,
},
["Minuit"] = {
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
["Téléportation : le salon Violet"] = {
229500,
},
["Lion de guerre vicieux"] = {
229512,
},
["[DNT] Shield Link"] = {
229514,
},
["Tintement de cloche"] = {
229516,
335055,
335200,
},
["Lance de soulèvement des montagnes"] = {
229517,
},
["Fierté naine"] = {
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
["Apprentissage de pistage des machines"] = {
229536,
},
["Placer le vin"] = {
229537,
},
["Chope à la main"] = {
229539,
},
["Boss Aura"] = {
229540,
},
["Verser"] = {
229542,
229547,
},
["Nightborne Weaponry - Spellbreaker"] = {
229543,
},
["Archaeology Trap - Highborne - Quest"] = {
229553,
},
["Donner le grog"] = {
229554,
},
["Invocation d'esprit de pierre courroucé"] = {
229555,
},
["Débarrasser le plateau"] = {
229566,
},
["Déplacer les pièces"] = {
229572,
},
["Pas endiablés"] = {
229573,
229578,
229586,
},
["Rire moqueur"] = {
229585,
},
["Lave-ogron"] = {
229587,
},
["Déclenchement de l’explosion"] = {
229588,
},
["Indécision"] = {
229589,
},
["Effet gangrené"] = {
229590,
},
["Transformation de portail"] = {
229598,
},
["Inanimé"] = {
229606,
},
["Caractère explosif"] = {
229621,
},
["Invocation de rebelle sacrenuit"] = {
229624,
},
["Invocation de rebelle souffrenuit"] = {
229627,
},
["Apprentis rebelles"] = {
229643,
},
["Portail d’énergie"] = {
229650,
229651,
},
["Givrefeu"] = {
229652,
},
["Kill Credit - Big Talk Done"] = {
229653,
},
["Chapeau d'apprenti"] = {
229654,
},
["Odyn Achievement - Purple Tell"] = {
229656,
},
["Hip hip hip hippo"] = {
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
["Éclairage"] = {
229662,
237552,
1287865,
},
["Mantelet d'apprenti"] = {
229663,
},
["Robe d'apprenti"] = {
229664,
},
["Brûler la robe"] = {
229666,
230961,
230963,
},
["Protection de télémancie"] = {
229667,
},
["Remove Dummy Aura"] = {
229675,
},
["Immolation enjouée"] = {
229679,
229680,
229682,
229683,
229943,
229949,
},
["Nouveau-né aigreplume"] = {
229687,
237356,
237359,
},
["Ping Medivh"] = {
229688,
},
["Egratignure"] = {
229692,
277623,
316511,
},
["Croc empoisonné"] = {
229693,
265722,
389515,
},
["Nightborne Arcane Beam (Cosmetic)"] = {
229695,
},
["Couvaison d'aigreplume"] = {
229699,
},
["Tir de suppression"] = {
229701,
258864,
265624,
278012,
},
["Spawn Hologram"] = {
229702,
},
["Sauver Wienhaus"] = {
229707,
229708,
},
["Extend Hatchling Duration"] = {
229709,
},
["Dépecer Floc"] = {
229710,
},
["Sujet : Moroes"] = {
229712,
},
["Localisation d’essence"] = {
229713,
},
["Téléportation de fournitures"] = {
229718,
},
["Player Choice"] = {
229720,
},
["Dégâts en mêlée"] = {
229721,
},
["Dégâts de zone"] = {
229722,
},
["End Ritual Ping"] = {
229724,
},
["Vol d'armement"] = {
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
["Placer le fromage"] = {
229732,
},
["Poing démoniaque explosif"] = {
229733,
},
["Placer la côte rôtie"] = {
229734,
},
["Sonny/Wes tués"] = {
229736,
},
["Cascade d'étoiles"] = {
229738,
229739,
229740,
229741,
},
["Porte de gangrefeu"] = {
229742,
245590,
},
["Invocation d'un hippogriffe"] = {
229743,
},
["Canalisation d'énergie terrestre"] = {
229748,
},
["Blindage de porte de raid"] = {
229749,
},
["Arquebouclier fortifié"] = {
229750,
},
["Annulation arcanique"] = {
229751,
},
["General Zeonar Spawn"] = {
229752,
},
["Chargement de portail"] = {
229753,
},
["Téléportation : citadelle Pourpre"] = {
229754,
},
["Alerte de sort"] = {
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
["Programmation imparfaite"] = {
229768,
229769,
229770,
229821,
},
["Gemme imprégnée d'Ombre"] = {
229771,
},
["Gemme imprégnée de Feu"] = {
229772,
},
["Gemme imprégnée d'Arcanes"] = {
229773,
},
["Garde bénévole"] = {
229774,
231163,
231193,
},
["Gemme imprégnée de Givre"] = {
229777,
},
["Vase de manœuvre"] = {
229797,
},
["Expulsion de manœuvre"] = {
229802,
},
["Saut céleste vers Helheim"] = {
229808,
236618,
},
["Trait de manœuvre"] = {
229809,
},
["Aura: 7.2 Helheim"] = {
229810,
},
["Volée de traits de manœuvre"] = {
229812,
},
["Ombre activée"] = {
229815,
},
["Explosion de manœuvre"] = {
229816,
},
["Feu activé"] = {
229817,
},
["Arcanes activées"] = {
229818,
},
["Givre activé"] = {
229819,
},
["Cassage de la caisse"] = {
229820,
229966,
},
["Volonté sauvage"] = {
229822,
},
["Boost 2.0 [Mage|Frost] - Watch for Flurry and  Brainfreeze"] = {
229823,
},
["Boost 2.0 [Mage|Frost] - On Flurry with Brainfreeze"] = {
229824,
},
["Tir multiple"] = {
229826,
229876,
},
["Sauvetage de réfugiée"] = {
229827,
229909,
},
["Créer des projectiles"] = {
229828,
},
["Vol pour le bastion du Freux"] = {
229829,
233668,
},
["Vin déposé"] = {
229830,
},
["Viande déposée"] = {
229831,
234066,
},
["Fromage déposé"] = {
229832,
},
["Activation de l’arachnodrone"] = {
229833,
},
["Taché d'huile"] = {
229835,
229867,
229868,
},
["Fluide de manœuvre"] = {
229836,
229869,
229870,
},
["Gros rayons rouges"] = {
229837,
229871,
229872,
},
["Rayon mortel arcanique"] = {
229838,
},
["Refugee Tracker Aura"] = {
229839,
},
["Cancel One Refugee Tracker Aura"] = {
229840,
},
["Enigme non résolue"] = {
229841,
},
["Introduction de Moroes"] = {
229842,
},
["Coup de pied tourbillonnant"] = {
229843,
229851,
},
["Vol jusqu'au bastion du Freux"] = {
229844,
},
["Armes antiaériennes"] = {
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
["Ensemble : armure défias noircie"] = {
229863,
},
["Moment zen"] = {
229865,
229866,
},
["Camera Shake Test"] = {
229873,
},
["Test - Tremblement de la caméra"] = {
229874,
},
["Orbe zen"] = {
229878,
229884,
},
["Vol vers le bastion du Freux"] = {
229879,
},
["Allez, allez, allez"] = {
229882,
},
["Griffe bondissante"] = {
229888,
229890,
},
["Fragment détruit"] = {
229894,
},
["Caquètement d’avertissement"] = {
229895,
},
["Barrière de démon"] = {
229900,
235139,
},
["Invocation de l'arme"] = {
229903,
},
["Choc : Cohue Chanteguerre"] = {
229908,
},
["Soul Harvest Visual"] = {
229911,
},
["Khadgar est là !"] = {
229913,
229914,
},
["Sauvetage de réfugié"] = {
229916,
229919,
},
["Tourment infernal"] = {
229917,
},
["Voie du désespoir"] = {
229918,
229926,
},
["Défenses temporelles"] = {
229920,
},
["Lunelli Earth/Wind Channel"] = {
229922,
},
["Serres coupantes"] = {
229923,
263852,
},
["Captation d'énergie"] = {
229928,
},
["Energy Tracker"] = {
229929,
282737,
282745,
282747,
282749,
282752,
286645,
},
["Teleport: Back to Post Siege Khadgar"] = {
229931,
},
["Mèches brûlées"] = {
229934,
},
["Progression Conversation"] = {
229935,
},
["Carte de bastonnade : Gardien de peine"] = {
229936,
},
["Placer le cachet"] = {
229941,
},
["Spécialité d’Oculeth"] = {
229942,
},
["Carte de bastonnade : Ruée de pingouins"] = {
229955,
},
["Carte de bastonnade : Brassebeigne"] = {
229956,
},
["Carte de bastonnade : Senya"] = {
229957,
},
["Entre deux époques"] = {
229958,
},
["Carte de bastonnade : Bastonnade 05"] = {
229959,
},
["Carte de bastonnade : Bastonnade 06"] = {
229960,
},
["Esprit troublé"] = {
229961,
},
["Carte de bastonnade : Bastonnade 07"] = {
229962,
},
["Carte de bastonnade : Bastonnade 08"] = {
229963,
},
["Protection de Khadgar"] = {
229964,
},
["Invocation du bouclier"] = {
229965,
},
["Passer l'orbe !"] = {
229977,
229978,
},
["Quête « Ordres de la mère » achevée"] = {
229979,
},
["General Trigger 10 to Khadgar"] = {
229981,
},
["Console de la Légion"] = {
229982,
229986,
},
["Flammes brûlantes"] = {
229983,
229984,
229985,
388832,
},
["Orbe passé"] = {
229987,
},
["Dalle brûlante"] = {
229988,
229989,
},
["Cor de Helya"] = {
229991,
233883,
233975,
233980,
233984,
240186,
},
["Lance-grenades"] = {
229993,
229994,
234683,
},
["Contrôler le mortier gangrené"] = {
229995,
},
["Rire dément"] = {
229998,
302181,
},
["Appel des prisonniers"] = {
230000,
230106,
},
["Brise-genou flamboyant"] = {
230002,
},
["Check for Active Shield"] = {
230004,
230006,
230053,
},
["Engloutissement de la corruption"] = {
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
["Garrot cruel"] = {
230011,
},
["Expulsion des prisonniers du bateau"] = {
230014,
},
["Balades en zeppelin gratuites"] = {
230018,
},
["Imp Mother Spawn Spell"] = {
230021,
},
["Boissons gratuites !"] = {
230023,
},
["Potions gratuites !"] = {
230025,
},
["Gardien des âmes des Bastonneurs"] = {
230027,
},
["Incitations financières"] = {
230029,
},
["Cloche d'appel des serviteurs"] = {
230030,
},
["Combats aléatoires"] = {
230033,
},
["Peste volatile"] = {
230034,
230096,
230097,
},
["Ombre volatile"] = {
230035,
},
["Frappe de feu"] = {
230036,
230054,
230056,
230085,
},
["Arrival Conversation"] = {
230037,
},
["Potion de puissance prolongée de bastonneur"] = {
230039,
},
["Omelette de falcosaure épicée"] = {
230046,
},
["Loofa orné de plumes"] = {
230047,
},
["Nettoyage au loofa"] = {
230048,
},
["Lame de force"] = {
230050,
},
["Dummy Ping Silgryn and Kal"] = {
230051,
},
["Lance d’énergie"] = {
230057,
},
["Frénésie de falcosaure"] = {
230059,
230400,
},
["Rame de bateau"] = {
230062,
},
["Mucus des ombres"] = {
230066,
230067,
},
["Invocation de prisonnier sacrenuit"] = {
230071,
230099,
},
["Nouveau-né plume-neige"] = {
230073,
230433,
},
["Nouveau-né bec-sinistre"] = {
230074,
230434,
},
["Nouveau-né serre-tranchante"] = {
230075,
230435,
},
["Nouveau-né scrutesang"] = {
230076,
230437,
},
["Objectif d'invasion atteint"] = {
230077,
},
["Stabilisation de la faille"] = {
230084,
230086,
230089,
230258,
},
["Revigorement"] = {
230087,
},
["Zone de phase - intérieur du sanctuaire"] = {
230092,
},
["Invocation de gangrecristal"] = {
230093,
230111,
230112,
230192,
},
["[DNT] Cosmetic - Heart State - Love Canoe - Periodic"] = {
230095,
},
["Apprentissage de nouveau-né plume-neige"] = {
230100,
},
["Cloche de dîner"] = {
230101,
239990,
265407,
345553,
},
["Invocation de gondole de sauvetage"] = {
230107,
},
["Apprentissage de nouveau-né serre-tranchante"] = {
230108,
},
["Apprentissage de nouveau-né bec-sinistre"] = {
230109,
},
["Apprentissage de nouveau-né scrutesang"] = {
230110,
},
["Apprentice Aggro"] = {
230113,
},
["Héros d'Ogrewatch éliminé"] = {
230116,
},
["Ping Crystal"] = {
230117,
},
["Téléportation : Karazhan"] = {
230118,
373515,
},
["Portail activé"] = {
230119,
1242877,
},
["Familier du Gardien"] = {
230121,
230166,
},
["Garrote - Silence"] = {
230122,
280322,
},
["Wardens: Intro Conversation (Falcosaurs)"] = {
230126,
},
["Wardens: Outro Conversation (Falcosaurs)"] = {
230137,
},
["Surprise"] = {
230138,
361179,
1222228,
},
["Tir de l'hydre"] = {
230139,
230143,
232753,
240427,
242997,
},
["Préchargement de la phase personnelle"] = {
230145,
473639,
},
["Fidèle régisseur"] = {
230155,
},
["Imp Mother Trigger"] = {
230158,
},
["Élan de puissance"] = {
230160,
},
["Invocation d'une horde de diablotins"] = {
230163,
230164,
230165,
230359,
236681,
242995,
242998,
242999,
243000,
243001,
},
["Initialisation du test"] = {
230193,
230492,
},
["Des eaux sombres"] = {
230197,
},
["Coup de torchon"] = {
230199,
},
["Sommeil de falcosaure"] = {
230200,
},
["Fardeau de douleur"] = {
230201,
230214,
234747,
},
["Effets spéciaux du sort d’hexagone"] = {
230204,
},
["Kill Credit: Portal Activated"] = {
230205,
},
["Item Aura"] = {
230207,
230211,
},
["Amélioration gangrenée"] = {
230217,
},
["Joue au Démaléficieur"] = {
230220,
},
["Mana absorbé"] = {
230221,
},
["No Falcosaur Quest Aura"] = {
230230,
},
["Or des Bastonneurs"] = {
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
["Faucheur des Arcanes"] = {
230244,
232665,
232667,
},
["Amalgame d’âmes"] = {
230247,
},
["Corruption de l'ombre"] = {
230248,
},
["Bourse de prétendant"] = {
230250,
},
["Ame amalgamée"] = {
230251,
230254,
},
["Wounded Druid - Credit Aura"] = {
230253,
},
["Wounded Druid - Kill Credit"] = {
230256,
},
["Course aérienne"] = {
230263,
230346,
232039,
245072,
245074,
320535,
471074,
},
["Création de rubis de Rochenoire"] = {
230264,
},
["Imprégnation gangrenée"] = {
230269,
1214966,
1290882,
},
["Ruée de Strangleronce"] = {
230272,
},
["Sombres profondeurs"] = {
230273,
230274,
240273,
240274,
},
["Manipulation tellurique"] = {
230275,
},
["Dents des profondeurs"] = {
230276,
240275,
},
["Legion Spawn"] = {
230280,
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
["Peau de lave"] = {
230286,
},
["Tank"] = {
230287,
},
["Plaque de gangrène"] = {
230289,
},
["TEST KMS"] = {
230290,
},
["Stellagosa Taxi"] = {
230291,
},
["Champ d'énergie"] = {
230292,
245082,
},
["Activation des champs d'énergie"] = {
230293,
230453,
230454,
230455,
230456,
},
["Bijou de braise flamboyante"] = {
230295,
},
["Dégâts à distance"] = {
230322,
},
["Double boss"] = {
230326,
},
["Champ d’énergie négative"] = {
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
["Champ d'énergie de l'objectif"] = {
230338,
},
["Comète déferlante"] = {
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
["Hybride"] = {
230340,
},
["Talon's Vengeance Intro Complete"] = {
230349,
},
["Fureur d'Agatha"] = {
230350,
242878,
242879,
242880,
242885,
},
["Invocation d’une horde de diablotins"] = {
230351,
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
["Serre ivoire"] = {
230357,
},
["Choc foudroyant"] = {
230358,
230360,
230362,
235745,
},
["Vehicle Seat Cosmetic"] = {
230361,
},
["Générateur d'écran"] = {
230366,
230369,
},
["Arc-garde"] = {
230371,
231948,
231968,
231969,
},
["Éclair gémissant"] = {
230377,
},
["Plateau de Démaléficieur"] = {
230378,
},
["Marque de la proie"] = {
230381,
282208,
282209,
468370,
468371,
},
["Chasse réussie"] = {
230382,
},
["Pourchassé"] = {
230383,
284586,
313193,
315043,
346188,
},
["C’était une mine"] = {
230386,
},
["Construire un nid"] = {
230387,
},
["Mantelet de Phloem"] = {
230388,
},
["Création du mantelet"] = {
230395,
230447,
},
["Feuille régurgitée"] = {
230396,
},
["Plume ivoire"] = {
230398,
},
["Faucon-pérégrin ivoire"] = {
230401,
},
["Vous avez gagné"] = {
230406,
230448,
230449,
230450,
230451,
320672,
},
["End Quest"] = {
230407,
230900,
},
["Expéditions des Helarjar"] = {
230408,
},
["Transformation de Havi"] = {
230410,
},
["Runebearer Spawn"] = {
230415,
},
["Legion Invasion Spawn (Imp)"] = {
230417,
},
["Bond de Valbrume"] = {
230424,
230425,
},
["Émanations corrompues"] = {
230431,
},
["Amante jalouse"] = {
230436,
},
["Frappe dévastatrice"] = {
230438,
296976,
},
["Pointe infernale"] = {
230439,
233019,
233021,
233050,
233055,
233514,
241872,
},
["Point de contrôle"] = {
230440,
272975,
1285728,
},
["Balayage dévastateur"] = {
230442,
237599,
},
["Ecuyer dévoué"] = {
230443,
},
["Gruntinet dévoué"] = {
230444,
},
["Ping Withered"] = {
230445,
},
["Échec mineur"] = {
230446,
},
["Ping d'apprenti"] = {
230457,
},
["Lancement d’une partie de Démaléficieur"] = {
230459,
230460,
230461,
230462,
230463,
293516,
},
["Démontage de la Sombrelance"] = {
230467,
},
["Fabrication de la Sombrelance"] = {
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
332198,
332588,
343829,
343926,
343943,
350866,
350867,
350868,
350869,
350870,
357754,
359465,
403674,
403675,
430702,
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
},
["Robe de Raethas"] = {
230478,
},
["Chaloupe"] = {
230479,
230480,
230481,
230483,
},
["Coup grondant"] = {
230482,
},
["Sol grondant"] = {
230488,
317808,
406026,
},
["Destruction du gangrecristal"] = {
230489,
},
["Chapeau de Lobos"] = {
230498,
},
["Bénédiction de purification"] = {
230499,
},
["Boost 2.0 - Default Talent Driver"] = {
230503,
},
["Drake capturé"] = {
230506,
},
["Canalisation fanfaronne"] = {
230507,
},
["Destruction du gangrecanon"] = {
230670,
242721,
},
["Expériences gangrâmes"] = {
230671,
},
["Invocation de flétri"] = {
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
["Despawn Board"] = {
230908,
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
["Invocation de flétri affamé"] = {
230840,
230841,
},
["Début de la ronde"] = {
230842,
},
["Commencer l’expérience"] = {
230843,
230969,
},
["Basilic balèze de bastonneur"] = {
230844,
},
["Bijou de l'écuyer fanfaron"] = {
230846,
},
["Bijou du gruntinet fanfaron"] = {
230847,
},
["Création du chapeau"] = {
230849,
},
["Annulation de la partie"] = {
230858,
278472,
},
["Experiment 1 Aura"] = {
230868,
},
["Liens infernaux"] = {
230869,
},
["Experiment 2 Aura"] = {
230870,
},
["Experiment 3 Aura"] = {
230871,
},
["Torm Attack Door 2h"] = {
230873,
},
["Bon tonneau sélectionné"] = {
230877,
},
["Sélection du mauvais tonneau"] = {
230878,
},
["Torm Attack Door 1h"] = {
230880,
},
["Sélection de tonneau"] = {
230882,
},
["Expérience avancée"] = {
230883,
},
["Commencer une ronde"] = {
230884,
230891,
},
["En quête"] = {
230893,
231640,
},
["Poney fanfaron"] = {
230894,
},
["Âme gangrenée"] = {
230901,
},
["Réussite de la ronde"] = {
230902,
},
["Loup fanfaron"] = {
230904,
},
["Échec de la ronde"] = {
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
["Temps bonus"] = {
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
},
["Tambours de la montagne"] = {
230935,
230936,
230954,
230955,
},
["Désactiver les cristaux"] = {
230937,
},
["Book"] = {
230940,
},
["Meuh"] = {
230942,
},
["Invocation d'un diablotin serviteur"] = {
230943,
230944,
},
["Sonde de mana"] = {
230946,
230948,
},
["Probe Ground Effect"] = {
230949,
},
["Boue de dissimulation"] = {
230950,
230959,
},
["Prereq - Xylem's Tower"] = {
230952,
},
["Éclair tellurique"] = {
230953,
},
["Corne de taureau"] = {
230957,
},
["Chaînes de bannissement"] = {
230958,
231147,
231155,
231157,
231158,
},
["Niveau secret des vaches"] = {
230964,
230965,
},
["Permanent Feign Death (Burned, Fel, Drowned AnimKit)"] = {
230967,
},
["Bannissement d'Ombre"] = {
230968,
232750,
},
["Résistance à l’énergie gangrenée"] = {
230970,
},
["Empressement temporel"] = {
230975,
252472,
},
["Canalisation de Xylem"] = {
230977,
},
["Summon Portal to Cow Level"] = {
230979,
},
["Imp Dummy Aura"] = {
230983,
},
["Contre de diablotin"] = {
230984,
},
["Dummy Aura: ON A BOAT"] = {
230985,
},
["Embarquement"] = {
230986,
250455,
250458,
265904,
269221,
273850,
277194,
278047,
399780,
1263246,
},
["Sabre-de-mana d’arcaniste"] = {
230987,
},
["Scorpion de guerre vicieux"] = {
230988,
},
["Credit - Xylem Escapes"] = {
230991,
},
["Entoilage d’ombre"] = {
230993,
230994,
230995,
230996,
231632,
},
["Lunettes de vision tellurique"] = {
230998,
},
["Le vase du maître"] = {
231000,
},
["Cosmetic Shadow Wrap Spawn Spell"] = {
231001,
},
["Serres acérées"] = {
231003,
},
["Émanations arcaniques"] = {
231005,
},
["Ping Summons"] = {
231010,
286676,
311221,
312444,
314499,
322241,
},
["Drop Coin"] = {
231012,
},
["Maître des Flétris"] = {
231014,
},
["Sac de fournitures pour mascottes déchiré"] = {
231015,
},
["Busard albinos"] = {
231017,
},
["Coup glacial"] = {
231029,
},
["Rétablissement amélioré"] = {
231032,
},
["Soins persistants"] = {
231040,
},
["Éclat solaire amélioré"] = {
231050,
},
["Rôder amélioré"] = {
231052,
405834,
},
["Analyse d'énergie tellurique"] = {
231062,
},
["Griffes impitoyables"] = {
231063,
},
["Réflexes-éclairs"] = {
231065,
},
["Attaque au rocher"] = {
231086,
231124,
},
["Invocation de flétri résistant"] = {
231090,
231093,
},
["Souls of the Damned Driver"] = {
231100,
},
["Configuration pour chasseur de démons"] = {
231104,
},
["Trésors du rivage Brisé"] = {
231115,
},
["Leave Murky Vehicle"] = {
231127,
},
["Fleur violette"] = {
231129,
},
["Tout petit paquet"] = {
231142,
300933,
},
["Cuillère sale"] = {
231143,
},
["Fausses dents"] = {
231144,
},
["Aura de bouclier gangrené"] = {
231145,
},
["Bouclier gangrené de créature"] = {
231153,
},
["Leave Murky Vehicle Condition"] = {
231161,
},
["Chute libre"] = {
231166,
231167,
231168,
231173,
231179,
386819,
424277,
},
["Langueur arcanique"] = {
231174,
},
["Radiation gangrenée inférieure"] = {
231186,
},
["Canon gangrefeu"] = {
231187,
231189,
231216,
231217,
231218,
231219,
231220,
231221,
},
["Panser la matriarche"] = {
231191,
231197,
231198,
231199,
},
["Invocation d'un envahisseur"] = {
231192,
},
["Pré-incantation de téléportation"] = {
231202,
237661,
361505,
},
["Rayon d'âme"] = {
231203,
},
["Soul Steal Cosmetic"] = {
231206,
},
["Ordre aux flétris"] = {
231207,
},
["Ruée arcanique"] = {
231208,
231209,
297909,
297910,
},
["Etat de rune lunaire"] = {
231210,
231236,
231239,
},
["Etat de rune d'ombre"] = {
231211,
231235,
231238,
},
["Drain de corruption"] = {
231212,
231232,
231234,
231240,
234437,
},
["Jeune fée du soleil"] = {
231215,
},
["Frappes entrecroisées"] = {
231222,
231225,
231233,
231514,
231518,
},
["Ping de rune"] = {
231224,
243860,
},
["Changement de rune"] = {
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
["Incantation galvanisante"] = {
231248,
},
["Soutien des arcanes"] = {
231250,
},
["Rune écorcheuse"] = {
231251,
},
["Météore des Arcanes"] = {
231254,
231258,
231406,
231407,
231408,
},
["Possède un serviteur"] = {
231259,
},
["Lait de chèvre chaud tourné"] = {
231260,
},
["Conversation: Quest Complete"] = {
231268,
},
["Brouillard de guerre"] = {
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
["Carapaces"] = {
231301,
},
["Boîte à outils"] = {
231302,
},
["Ame de la seconde vue"] = {
231306,
},
["Invocation de serviteur d'os"] = {
231312,
},
["Despawn Pet"] = {
231313,
},
["Coup de fouet arcanétique"] = {
231314,
231316,
},
["Accès de flatterie"] = {
231315,
231331,
},
["Instakill Self"] = {
231320,
},
["Hélico"] = {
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
["Explosion pyrotechnique ultime"] = {
231324,
},
["Bile caustique"] = {
231325,
231327,
275156,
275159,
275170,
},
["Récupérer carte perforée"] = {
231326,
},
["Explosion de terminal"] = {
231330,
231332,
231528,
},
["Séjour céleste"] = {
231335,
},
["Immersion gangrenée"] = {
231336,
},
["Chevaucher le sabre-de-nuit"] = {
231347,
},
["Châtiment irradiant"] = {
231350,
231355,
},
["Éruption du Puits de la nuit"] = {
231352,
231737,
231741,
231742,
233545,
},
["Écho de radiance"] = {
231357,
},
["Transformation en Valarjar"] = {
231360,
231451,
},
["Évasion : Crédits de mort cachés - Joueur - Zone de connexion - Aura assignée"] = {
231371,
},
["Pouvoir du généralissime"] = {
231372,
},
["Invocation de cube de réminiscences"] = {
231375,
},
["Play Movie"] = {
231376,
231377,
231378,
231379,
231380,
293695,
342162,
382634,
382711,
382714,
382715,
},
["Frappe de la sentinelle"] = {
231381,
273610,
278214,
278215,
424217,
424241,
},
["Rafale lacérante"] = {
231382,
},
["Vindicte divine"] = {
231383,
406155,
},
["Trait divin"] = {
231385,
251614,
},
["Activation de la frappe tentaculaire"] = {
231386,
},
["Soul Shield Prevention Aura"] = {
231387,
232760,
},
["_JKL - fusion test"] = {
231389,
},
["Sectionner le lien"] = {
231391,
},
["Servante liée"] = {
231394,
},
["Éruption ardente"] = {
231395,
233025,
381774,
},
["Téléportation : terrasse de Sempiterlune"] = {
231400,
231401,
},
["Ame asservie"] = {
231409,
},
["Bénédiction d'Odyn"] = {
231410,
},
["Charme mineur de vie"] = {
231415,
1239922,
1239923,
},
["Tranchoir corrosif"] = {
231416,
231417,
231418,
231420,
},
["Charme mineur d'inertie"] = {
231422,
},
["Charme de force"] = {
231423,
1239915,
1239916,
},
["Charme de dextérité"] = {
231424,
1239913,
1239914,
},
["Larry Soul"] = {
231425,
},
["Wyrm des braises incandescentes"] = {
231428,
},
["Présage meurtrier de lame-de-l'ombre"] = {
231434,
240982,
},
["Destrier doré de généralissime"] = {
231435,
241853,
},
["Feu nocturne"] = {
231436,
},
["Forme de sélénaile d'archidruide"] = {
231437,
241857,
243612,
243616,
243619,
243719,
},
["Tempête déchaînée de long-voyant"] = {
231442,
241852,
},
["Coup de défiance"] = {
231448,
},
["Aperçu d'armure - Or"] = {
231449,
},
["Barrage irradiant"] = {
231452,
231455,
},
["Destruction de la flèche de malheur"] = {
231457,
},
["Enchaînement arcanique"] = {
231461,
},
["Déluge de grêle"] = {
231464,
231467,
231469,
231552,
},
["Téléportation d’Elisande"] = {
231470,
},
["Volée de neige"] = {
231487,
},
["Harvester Spawn"] = {
231490,
},
["Destruction du moissonneur d'âmes"] = {
231491,
},
["Spire of Woe - Damage Effect"] = {
231492,
231517,
},
["Class Hall - Brawlers - Fight 01 - Overmax Reward Credit"] = {
231494,
},
["Asservissement d'âme"] = {
231497,
233874,
240235,
},
["Rayon de flèche de malheur"] = {
231498,
231516,
},
["Charme majeur du serpent"] = {
231502,
1239909,
1239911,
},
["Charme majeur du vaillant"] = {
231503,
1239903,
1239905,
},
["Portail de retour en ville"] = {
231504,
231505,
350944,
471236,
1277185,
},
["Placement de la bombe"] = {
231508,
},
["Charme de venin"] = {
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
["Présage mortel de lame-de-l'ombre"] = {
231523,
},
["Présage fatal de lame-de-l'ombre"] = {
231524,
},
["Présage cramoisi de lame-de-l'ombre"] = {
231525,
},
["Ballon violet"] = {
231529,
},
["Rune de torture"] = {
231531,
},
["Choc fulgurant"] = {
231532,
},
["Legion Invasion Spawn"] = {
231533,
1241366,
},
["Neutraliser la rune"] = {
231534,
},
["Frappe punitive"] = {
231535,
346629,
354857,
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
["Éclat guérisseur"] = {
231542,
},
["Lame divine"] = {
231547,
251605,
},
["Harpon amélioré"] = {
231550,
},
["Long Range Trigger"] = {
231557,
},
["Rupture de concentration"] = {
231559,
231563,
231920,
243820,
243821,
243822,
},
["Helyatose"] = {
231561,
235130,
},
["Enchaînement en arc de cercle"] = {
231564,
},
["Évocation améliorée"] = {
231565,
},
["Progress Update"] = {
231566,
},
["Kro'nak Appears"] = {
231569,
},
["Souffle du drake"] = {
231570,
231571,
231572,
231573,
231574,
231575,
},
["Sculptural"] = {
231576,
231591,
231597,
231599,
285948,
},
["Téléportation au donjon de groupe"] = {
231585,
232526,
232536,
233379,
233380,
234517,
306975,
324186,
337212,
361511,
},
["Destrier vengeur de généralissime"] = {
231587,
},
["Destrier vigilant de généralissime"] = {
231588,
},
["Destrier valeureux de généralissime"] = {
231589,
},
["Victoire Intro Conversation"] = {
231593,
},
["Placement de l'offrande"] = {
231600,
},
["AI Cast - Placing Offering"] = {
231601,
},
["Vivifier amélioré"] = {
231602,
},
["Ch 5 Intro Event Complete"] = {
231607,
231693,
},
["Moose Round-Up Area Trigger Entered"] = {
231608,
231609,
},
["Cosmetic - lift off"] = {
231613,
},
["Invocation de Karam"] = {
231614,
231615,
},
["Renvoi de Karam"] = {
231616,
},
["Slowfall Area Trigger"] = {
231617,
},
["Menaces cachées"] = {
231621,
},
["Tourbillon d'illusion"] = {
231622,
},
["Shot Taken Marker"] = {
231624,
},
["Sound Wave Trigger"] = {
231625,
},
["Bonus d’armure de torse"] = {
231626,
},
["Cor du wyrm de givre"] = {
231628,
231629,
363344,
},
["Vague de On monte le son !"] = {
231631,
},
["Réceptacle d’essence"] = {
231633,
353937,
410607,
410649,
410660,
410661,
415421,
415422,
},
["Panier !"] = {
231636,
},
["Ensemble : habits des défunts élus"] = {
231638,
231671,
231672,
231673,
},
["Création de manifeste"] = {
231641,
},
["Tour de radiance"] = {
231642,
},
["Drop the Bass! Trigger"] = {
231643,
},
["Simulation d’existence"] = {
231649,
231734,
233144,
},
["Dunk Range Trigger"] = {
231650,
},
["Faire un dunk"] = {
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
["On monte le son !"] = {
231662,
},
["Conception d’existence"] = {
231664,
231936,
231983,
232008,
232009,
},
["Proximité de Rozzeleth"] = {
231666,
},
["Assaut radieux"] = {
231667,
},
["Ensemble : atours des défunts élus"] = {
231674,
231675,
231676,
231677,
},
["Ensemble : mailles des défunts élus"] = {
231678,
231679,
231680,
231681,
},
["Ensemble : plaques funéraires des défunts élus"] = {
231683,
231684,
231685,
231686,
},
["Sprint amélioré"] = {
231691,
},
["JdR détecté"] = {
231697,
},
["Ping de flétri"] = {
231699,
},
["Ames montantes ornementales"] = {
231700,
},
["Eléments de feu"] = {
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
["Taillade brûlante"] = {
231708,
},
["Sound Wave Passive"] = {
231711,
},
["Drop the Bass! Passive"] = {
231713,
},
["Dispersion de l'énergie de feu"] = {
231717,
},
["Nerfs endormis"] = {
231719,
},
["Inspecter l'orbe de divination de la Garde crépusculaire"] = {
231720,
},
["Existence artificielle"] = {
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
["Teleport from Huln Flashback"] = {
231726,
},
["Invocation du boss assassin"] = {
231728,
},
["Fumée désorientante"] = {
231730,
},
["Ping Karam - Assassin Boss"] = {
231733,
},
["Assimilation d'âme"] = {
231735,
240013,
240014,
240019,
},
["Ping Karam - Run to Broken Shore"] = {
231739,
},
["Téléportation au creuset Lunaire"] = {
231740,
},
["Nightborne Soulstone Fel - Imprisoned"] = {
231745,
},
["Vents arcaniques"] = {
231747,
231759,
},
["En pleine supplique"] = {
231748,
},
["En attente de jugement"] = {
231751,
},
["Portail : rivage Brisé"] = {
231757,
},
["Remind Player"] = {
231758,
},
["Paré pour le rivage Brisé"] = {
231760,
},
["Dissipation de runes"] = {
231761,
},
["Portal: The Broken Shore (Teleport)"] = {
231762,
},
["Portal Effect: The Broken Shore"] = {
231763,
},
["Détecteurs de précision"] = {
231764,
},
["Eau instable"] = {
231768,
},
["Bouclier infernal"] = {
231769,
},
["Morsure pénétrante"] = {
231772,
231774,
},
["Blackfeather Messenger Kill Credit"] = {
231776,
},
["Boulette a faim"] = {
231779,
231782,
},
["Essaim gangraile"] = {
231781,
},
["Phase de victimes"] = {
231783,
244525,
},
["Tonique « Pana-C » La Royale"] = {
231784,
},
["Dunk"] = {
231789,
},
["Conflagration améliorée"] = {
231793,
},
["Vague de feu 01"] = {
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
["Vague de feu 02"] = {
231805,
},
["Vague de feu 03"] = {
231806,
},
["Vague de feu 04"] = {
231807,
},
["Vague de feu 05"] = {
231808,
},
["Drain de réminiscences"] = {
231810,
},
["Summon Fire Elemental - Wave 01"] = {
231812,
},
["Ballon orange"] = {
231814,
},
["Noyade de sectateur"] = {
231815,
},
["Attraction de sectateur"] = {
231816,
},
["Summon Effect"] = {
231818,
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
["Canalisation du Sacré"] = {
231825,
235056,
245688,
248351,
279250,
301178,
315366,
319931,
428789,
},
["Ping Karam - Run to 3rd Loc"] = {
231826,
},
["Lame de courroux"] = {
231832,
281178,
},
["Placer une bombe des Arcanes"] = {
231839,
231840,
},
["Art de la guerre"] = {
231843,
267344,
317912,
406064,
406086,
1299636,
},
["Jouet à mâcher de Guarm"] = {
231846,
235900,
},
["Utilisation de gemme"] = {
231849,
},
["Chute dimensionnelle"] = {
231851,
},
["Rage non contenue"] = {
231854,
231881,
231896,
247403,
},
["Teleport - Violet Citadel"] = {
231855,
},
["Teleport - Twisting Nether"] = {
231857,
237663,
},
["Sombre éruption"] = {
231862,
231863,
},
["Gemme activée"] = {
231864,
232268,
232269,
232270,
},
["Protection des Flétris"] = {
231866,
},
["Suintement déplaisant"] = {
231867,
231875,
231879,
231884,
},
["Lien lokdu"] = {
231869,
},
["Lâche l'os"] = {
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
["Transformation de rage gangrenée"] = {
231897,
},
["Fire Disc - Uninteractible Effect"] = {
231898,
},
["Bouche sèche"] = {
231901,
242395,
},
["Sautes d'humeur"] = {
231903,
231905,
},
["Soin des blessures"] = {
231904,
239950,
},
["Balayage de Boulette"] = {
231908,
},
["Annulation de l'application d'Eléments de feu"] = {
231909,
},
["Choc prismatique"] = {
231914,
},
["Permanent Feign Death (Arcane Burned v2)"] = {
231918,
},
["Bouclier de mine"] = {
231919,
},
["Implants oculaires"] = {
231921,
},
["Summon Fire Elemental - Wave 02"] = {
231922,
},
["Fire Wave 02 - Missile 01"] = {
231923,
},
["Téléportation de démon"] = {
231927,
465783,
},
["Etincelle de mana"] = {
231939,
},
["Alimenter le portail"] = {
231942,
334994,
353540,
358684,
},
["Condensateur à arc variable"] = {
231943,
},
["Pose de disrupteur"] = {
231944,
},
["Arc inférieur"] = {
231945,
},
["Arc équilibré"] = {
231946,
},
["Arc supérieur"] = {
231947,
},
["Azsuna 03 - Update"] = {
231949,
},
["Arinor Appears"] = {
231951,
},
["Plastron prophétique"] = {
231953,
},
["Gants prophétiques"] = {
231954,
},
["Heaume prophétique"] = {
231955,
},
["Jambières prophétiques"] = {
231956,
},
["Epaulières prophétiques"] = {
231957,
},
["Cape prophétique"] = {
231958,
},
["7.1.5 Class Hall - Brawlers - Fight One Success - Kill Credit"] = {
231964,
},
["Tribune"] = {
231970,
239453,
239944,
243347,
244538,
281846,
297309,
337389,
},
["Invocation du disque de Feu"] = {
231972,
},
["Invocation du disque de Givre"] = {
231973,
},
["Invocation du disque des Arcanes"] = {
231974,
},
["Class Hall - Brawlers - Fight 02 - Overmax Reward Credit"] = {
231979,
},
["Accélération temporelle"] = {
231980,
348062,
348171,
363379,
376908,
383418,
396195,
396204,
417581,
467768,
1230571,
},
["Barrière des Arcanes de renouvellement"] = {
231982,
},
["Pendentif de gangrepierre"] = {
231984,
},
["Eléments des Arcanes"] = {
231986,
},
["Arcane Disc - Uninteractible Effect"] = {
231987,
},
["Annuler l'application d'Éléments des Arcanes"] = {
231988,
},
["Destruction sacrée"] = {
231989,
232001,
},
["Class Hall - Brawlers - Fight 03 - Overmax Reward Credit"] = {
231991,
},
["Eléments de Givre"] = {
231992,
},
["Frost Disc - Uninteractible Effect"] = {
231993,
},
["Annuler l'application d'Éléments de Givre"] = {
231994,
},
["Glyphe du fidèle palefroi"] = {
231996,
},
["Fidèle palefroi"] = {
231997,
},
["Abrasion mordante"] = {
231998,
},
["Class Hall - Brawlers - Fight 04 - Overmax Reward Credit"] = {
232002,
},
["Annuler Conception d’existence"] = {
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
["Vol vers Mardum"] = {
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
["Cape de runes scintillantes"] = {
232025,
241048,
241062,
},
["Libérer l'esprit"] = {
232027,
232073,
232074,
232075,
232076,
232077,
234833,
234834,
234836,
234837,
234838,
234839,
234841,
234842,
234843,
234844,
234845,
234846,
234847,
234849,
234850,
234851,
234852,
234854,
234855,
234856,
234857,
234858,
},
["Vague de givre 01"] = {
232029,
},
["Vague de givre 02"] = {
232030,
},
["Vague de givre 03"] = {
232031,
},
["Vague de givre 04"] = {
232032,
},
["Vague de givre 05"] = {
232033,
},
["Dispersion de l'énergie du Givre"] = {
232034,
237283,
},
["Champ de lancement"] = {
232041,
245081,
},
["Détermination héroïque"] = {
232043,
},
["Broyage d'os"] = {
232048,
232050,
},
["Étreinte pestilentielle"] = {
232051,
232052,
232053,
},
["Mur d’énergie"] = {
232058,
},
["Dalle d'énergie"] = {
232059,
},
["Traque dans l'ombre"] = {
232060,
},
["Renforcement sacré"] = {
232067,
},
["Esprit libéré"] = {
232069,
263291,
},
["Tome délaissé"] = {
232070,
},
["Livre surdimensionné"] = {
232071,
},
["Kill Credit: Legion Portal Closed"] = {
232078,
},
["Éruption arcanique"] = {
232080,
440357,
441312,
},
["Terrie - Decal Test"] = {
232081,
},
["Activation de la balise de pouls tellurique"] = {
232082,
},
["Rangement"] = {
232083,
376113,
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
["Donner le fruit"] = {
232112,
},
["Frappes ardentes"] = {
232114,
335487,
},
["Portail des terres de Feu"] = {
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
["Transformation : gangrène"] = {
232133,
232140,
},
["Coup de fourchette sanglant"] = {
232135,
},
["Fourchettes scintillantes"] = {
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
["Sens démoniaques"] = {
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
["Kara Kazham !"] = {
232153,
232154,
},
["Library Phase Area Trigger"] = {
232155,
},
["Service spectral"] = {
232156,
},
["Scanner Beam"] = {
232159,
},
["Start Conversation: Fel Hammer in Trouble"] = {
232164,
},
["AI Cast - Illidari Gateway"] = {
232171,
},
["Décharge givrée"] = {
232174,
},
["Waning Refuge Complete Conversation"] = {
232179,
},
["Investigate Ritual Credit"] = {
232181,
},
["Gosier insatiable"] = {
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
["Rugissement de commandement"] = {
232192,
239425,
239426,
239427,
448847,
1300220,
1300229,
1300245,
},
["Invocation de petits élémentaire du temps"] = {
232193,
232194,
},
["Boule d'énergie étrange"] = {
232195,
},
["Poudre gangrenée"] = {
232196,
},
["Piétinement de berserker"] = {
232197,
232224,
},
["Blink Visual"] = {
232198,
},
["Téléportation : chambre de test d'Oculeth"] = {
232201,
},
["Invocation des soigne-marée"] = {
232204,
},
["Despawn Frost Elementals - Wave 01"] = {
232205,
},
["Taillade démoniaque"] = {
232212,
},
["Soul Beam"] = {
232216,
232239,
232645,
},
["Soul Beam Trap"] = {
232218,
},
["Frappes gangrenées"] = {
232220,
232221,
232223,
},
["Vapeur explosive"] = {
232225,
},
["Réfrigération"] = {
232226,
},
["Fermeture de la faille instable"] = {
232228,
},
["Déchirure de l'esprit"] = {
232231,
232236,
232237,
},
["Domination d'âme"] = {
232246,
},
["Guitare à douze cordes"] = {
232247,
232592,
232596,
232597,
232598,
232599,
},
["Évasion : explosion de la prison des Illidari"] = {
232248,
},
["Invocation de mauvais flétri"] = {
232251,
},
["Célérité de dinosaure"] = {
232252,
232261,
232267,
1259083,
1259085,
},
["Forcer le lanceur à invoquer un mauvais flétri"] = {
232253,
},
["Essence de Titan"] = {
232255,
232258,
258040,
},
["Attaque de magie gangrenée"] = {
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
["Corruption sanguine gangrenée"] = {
232272,
},
["Glyphe d'éclair crépitant du Buffle"] = {
232274,
},
["Glyphe du fidèle étalon"] = {
232275,
},
["Engrenage motorisé sens horaire"] = {
232276,
},
["Engrenage sens antihoraire"] = {
232280,
},
["Téléportation à Elisandre"] = {
232281,
232284,
},
["Engrenage sens horaire"] = {
232283,
},
["Hébétude de dinosaure"] = {
232285,
},
["Téléportation aux appartements"] = {
232286,
232287,
},
["Téléportation auprès de Gul’dan"] = {
232291,
232292,
},
["Détermination de dinosaure"] = {
232293,
},
["Téléportation vers l'entrée"] = {
232294,
232295,
246190,
},
["Voyage vers l'Œil de l'éternité"] = {
232296,
},
["Speak with Kalec Credit"] = {
232298,
},
["Distance de vue"] = {
232299,
},
["Annuler la distance de vue"] = {
232300,
},
["Epreuve des élus"] = {
232301,
},
["Azsuna 04 - Update"] = {
232303,
},
["A l'intérieur"] = {
232304,
},
["Écrasement abyssal"] = {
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
["Contrôle de la V.O"] = {
232314,
},
["Déflagration de gangreflamme"] = {
232315,
},
["Crachat de gangreflamme"] = {
232316,
232317,
232318,
232319,
232320,
},
["Reliure de tome diabolique"] = {
232323,
},
["Contagion gangrenée"] = {
232326,
233070,
233074,
233376,
235860,
},
["Portes assiégées - Intro"] = {
232328,
},
["Portes assiégées - Intro, nettoyage"] = {
232329,
},
["Fusée ancestrale"] = {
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
["Issu de la tempête"] = {
232341,
},
["Totem de canal guérisseur"] = {
232343,
232383,
232396,
},
["Totem gardien"] = {
232344,
232377,
},
["Totem vivifiant"] = {
232345,
232387,
},
["Ralliement des kvaldirs"] = {
232346,
},
["Invocation de Kor'vas"] = {
232347,
},
["Kor'vas Roncesang est proche"] = {
232348,
},
["Totem de férocité"] = {
232349,
232380,
},
["Invocation de Vandel"] = {
232351,
},
["Dame S'theno"] = {
232353,
235506,
235507,
235508,
235509,
},
["Ouvrir"] = {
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
404574,
421833,
421860,
421862,
449502,
1216653,
1219095,
1219488,
1231763,
},
["Scott's Fireball"] = {
232356,
},
["Poing de magma"] = {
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
["Vents vifs"] = {
232373,
},
["Reflet sombre"] = {
232374,
232386,
232388,
232390,
324094,
},
["Vague glacée"] = {
232376,
},
["Harmonie astrale"] = {
232378,
},
["Recueillir de l'énergie"] = {
232379,
},
["Reflet sombre cosmétique"] = {
232389,
},
["Os préféré de Guarm"] = {
232391,
232393,
},
["Battle Camera"] = {
232392,
},
["Summon Wave Event Controller"] = {
232395,
},
["Sabre de feu primordial"] = {
232405,
},
["Tribune de la Légion"] = {
232407,
},
["Destrier du courroux chaotique de seigneur du Néant"] = {
232412,
241851,
},
["Perturbation des lignes telluriques"] = {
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
["Axion corrompu"] = {
232449,
232450,
232452,
},
["Sonner la mrgrgl de brume"] = {
232454,
},
["Quitter l'instance sans interruption"] = {
232456,
},
["Téléportation : palais Sacrenuit"] = {
232457,
232539,
262338,
265577,
},
["Invocation de Minerva"] = {
232458,
236456,
},
["Ping de mère"] = {
232459,
},
["Minerva est proche"] = {
232460,
},
["Disque volant - apprenti"] = {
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
["Téléportation : entrée du raid"] = {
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
["Haine noire"] = {
232488,
},
["Camera 02 Aura - North Road"] = {
232489,
},
["Switch Camera"] = {
232490,
232524,
},
["Onde temporelle"] = {
232491,
},
["Brian's LFG Dungeon Teleport"] = {
232492,
},
["Absorption des flammes"] = {
232498,
},
["Déflagration d'ombre"] = {
232502,
232510,
232511,
234011,
234018,
234413,
235391,
236233,
236242,
236278,
241049,
241788,
242913,
242914,
251028,
},
["Missile Area Trigger"] = {
232503,
},
["Invocation de torche d'ombre"] = {
232505,
},
["Shadow Torch Area Trigger"] = {
232506,
},
["Trouver les torches d'ombre"] = {
232507,
},
["Missile Charge to Torch"] = {
232509,
},
["Détonation d'ombre"] = {
232512,
232513,
232514,
},
["Play Scene 2"] = {
232515,
232516,
},
["Réanimation de Daumyr"] = {
232517,
236415,
},
["Annuler le minuteur"] = {
232518,
},
["Ver abyssal"] = {
232519,
},
["Get Player Unit"] = {
232522,
233508,
234363,
},
["Tortue de guerre vicieuse"] = {
232523,
232525,
},
["Étoiles mourantes"] = {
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
["Minerva chevauchant la mère des couvées"] = {
232561,
},
["Play Scene 3"] = {
232562,
232563,
},
["Vérification du canon de pont du Brûleciel"] = {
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
["Rayon brûlant"] = {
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
["Pluie de braises"] = {
232574,
232634,
236921,
236929,
236934,
},
["Verrouillage de porte"] = {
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
["Téléportation d'Odyn"] = {
232580,
232581,
},
["Téléportation choisie"] = {
232582,
232583,
},
["Play Scene 4"] = {
232589,
232590,
},
["Parée au décollage"] = {
232595,
},
["Dissipation de l'aura d'invocation de Jarod"] = {
232600,
},
["La chute d'Ysera"] = {
232602,
},
["Déploiement - Semaine 2 - Quêtes"] = {
232603,
},
["Déploiement - Semaine 3 - Quêtes"] = {
232604,
},
["Prisme d’âme des Illidari"] = {
232607,
},
["Illidan Spawn Visual Helheim"] = {
232611,
},
["Flotteur Pépé en bois"] = {
232613,
},
["Soul Prism Visual"] = {
232616,
},
["Visibilité de Kor'vas sur le balcon"] = {
232619,
},
["Kor'vas on Balcony Visibility - Cancel Aura"] = {
232620,
},
["Manipulation d'éclat d'âme"] = {
232626,
232627,
},
["Sujet : dame S'theno"] = {
232628,
},
["Pet Battle Dungeon: Wailing Caverns"] = {
232629,
},
["Chute dimensionnelle - Mi-chute"] = {
232630,
},
["Scenario: Wailing Critters"] = {
232631,
},
["Rain of Embers - Area Creator"] = {
232638,
},
["Mascarade : sabre-de-mana"] = {
232641,
},
["Déguisement de sabre-de-mana d’arcaniste"] = {
232644,
},
["Rongeur commun"] = {
232648,
},
["Etourdissement d'éclat d'âme"] = {
232651,
232655,
},
["Puissance phénoménale"] = {
232656,
267179,
280351,
361364,
},
["Téléportation : Marteau gangrené"] = {
232657,
},
["Paranoïaque"] = {
232658,
233292,
290021,
},
["Une nuit à Karazhan"] = {
232663,
},
["Titre de doyen"] = {
232676,
},
["Les lames d'effroi"] = {
232684,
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
["Téléportation jusqu'à la cour"] = {
232702,
232703,
},
["Téléportation aux catacombes"] = {
232704,
232705,
},
["Lueur d'espoir"] = {
232707,
232708,
},
["Transformation - Chef de guerre"] = {
232710,
},
["Transformation - Nécrolyte"] = {
232711,
},
["Transformation - Démoniste"] = {
232712,
},
["Transformation - Loup"] = {
232713,
},
["Chef vrykul chevauchant un drake"] = {
232714,
},
["Tornade tranchante"] = {
232722,
232723,
232732,
234547,
234548,
234809,
234821,
},
["Boursouflebile"] = {
232726,
},
["Porte de la mort menant à la fosse de Saron"] = {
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
["Gueule vorace"] = {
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
["Signe à Sarukel"] = {
232746,
},
["Acide d'hydre"] = {
232754,
234332,
},
["Invocation d'Ossunet"] = {
232756,
},
["Appel de Vellius"] = {
232757,
},
["Esprit dominé"] = {
232759,
},
["Réduction du bouclier de l'âme"] = {
232763,
},
["Kill Credit - Entered Breach Portal"] = {
232766,
},
["Mascarade terminée - Vérification de critères"] = {
232768,
},
["Gangrepierre reprise"] = {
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
["Infecté de gangrène"] = {
232812,
},
["Aura de gangrepierre"] = {
232813,
},
["7.0 Raid Nighthold - Determination Line Push Loot - Boss 06"] = {
232816,
},
["Je te choisis !"] = {
232828,
232831,
},
["Réinitialiser l'apparence de Hati"] = {
232830,
},
["Chatoiement étrange"] = {
232847,
},
["Poing contre poing"] = {
232854,
},
["Atterrissage réussi"] = {
232856,
338335,
},
["Frappe courroucée"] = {
232858,
},
["La fureur des cieux"] = {
232859,
232860,
232861,
},
["Complete Flight - Speak Trigger"] = {
232862,
},
["Terminer le vol"] = {
232863,
232864,
},
["Clear Power Meter - Self"] = {
232865,
},
["Biscuits"] = {
232867,
232871,
},
["Summon Fel Creep Area Triggers"] = {
232869,
},
["Téléportation : rivage Brisé"] = {
232870,
},
["7.1 Raid Trial of Valor - Artifact Power - Boss 01"] = {
232873,
},
["Flare Gun - Aura"] = {
232874,
232875,
},
["Essence de Niuzao"] = {
232876,
232877,
},
["Renvoi de Biscuit"] = {
232878,
},
["Charge pleine"] = {
232880,
401169,
409539,
},
["Dévorer tout entier"] = {
232885,
240430,
240438,
243005,
},
["Wall Area Trigger"] = {
232887,
},
["Annuler l'aura de suivi"] = {
232891,
241335,
},
["Téléportation : Jugement des Valeureux"] = {
232892,
},
["[DND] Cleanup"] = {
232895,
252318,
},
["Bombardement de gangrefeu"] = {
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
["Encre répugnante"] = {
232902,
232903,
232905,
232913,
232916,
232918,
233302,
234178,
},
["Cacher Kor'vas"] = {
232904,
},
["Start Conversation: Stormstout Brewery in Trouble"] = {
232906,
},
["Nuage de chute de neige"] = {
232907,
},
["Nuage de chute de neige (gros)"] = {
232908,
},
["Vol vers la brasserie Brune d'Orage"] = {
232910,
},
["[DNT] Arluelle Interact"] = {
232911,
},
["Encre dégoûtante"] = {
232919,
},
["Chapeau du Voile d’hiver générique rouge"] = {
232920,
},
["Aller à la brasserie Brune d'Orage en cerf-volant"] = {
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
["Piétiner la larve adacique"] = {
232981,
},
["Coiffe de la fête des Brasseurs"] = {
232983,
},
["Cosmetic Nature Cast"] = {
232989,
},
["Cosmetic - Magic Channel Omni"] = {
232992,
},
["Draw Power - Mythic - Clean Up"] = {
233002,
},
["Aura de gangreflamme"] = {
233004,
241990,
242012,
251414,
251418,
252013,
253611,
},
["Direction"] = {
233007,
267497,
324798,
324800,
387778,
391541,
422992,
},
["Invocation d'un tonnelier pandaren"] = {
233014,
},
["Temp Fel Shader"] = {
233026,
},
["Petit doigt en l'air"] = {
233027,
},
["Confinement de cadavre"] = {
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
["Invocation de Murgulis"] = {
233047,
233049,
},
["Explosion de la porte de la brasserie"] = {
233051,
},
["[DNT] Quest Fix for Broken Warlock Dest Artifacts"] = {
233056,
},
["Brûlure infernale"] = {
233062,
233078,
419510,
},
["Fel-loc Hunter Flying"] = {
233063,
},
["Salut de champion"] = {
233069,
},
["Armure abrasive"] = {
233071,
},
["Morue contaminée"] = {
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
["Ping d'Almai"] = {
233079,
},
["Cramez-les tous !"] = {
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
["Mot de l'ombre"] = {
233095,
},
["Supprimer la quête"] = {
233096,
378000,
409235,
1234949,
1248080,
},
["Remède non testé"] = {
233099,
233100,
233105,
233106,
},
["Poisson détecté"] = {
233109,
},
["Lâcher la nourriture de Murloc"] = {
233115,
233116,
},
["Vague souvenir"] = {
233117,
234814,
},
["Malfurion chevauchant Malorne"] = {
233118,
},
["Morue contaminée en feu"] = {
233120,
},
["Apparition de Zemorath"] = {
233125,
},
["Transformation de mascotte de combat"] = {
233130,
},
["Stoneclaw Totem Passive TEST"] = {
233131,
},
["Yeux du triumvirat"] = {
233136,
},
["Imbibé de breuvage des tempêtes"] = {
233137,
233139,
},
["Quêtes d’archéologie"] = {
233138,
233149,
},
["Light Beams"] = {
233143,
},
["Téléporteur de sortie secrète"] = {
233151,
233152,
},
["Ping de brute naga"] = {
233157,
},
["Graine de ténèbres"] = {
233164,
233248,
},
["Spawn Timer"] = {
233166,
},
["Mage - Follower Visibility Aura"] = {
233169,
},
["Fêlure psychique"] = {
233171,
233174,
233186,
233187,
233212,
},
["Invocation de la brasseuse Almai"] = {
233172,
},
["Brasseuse Almai"] = {
233173,
},
["Ping Almai - Upstairs 1"] = {
233178,
},
["Hérissement"] = {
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
["Rejeton de Gzzaj"] = {
233185,
233197,
233198,
233199,
},
["Boit le breuvage des tempêtes"] = {
233188,
},
["Ping Almai - Stage 3 Start"] = {
233189,
},
["Soulèvement démoniaque"] = {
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
["Oubli dans l'ombre"] = {
233206,
234705,
239428,
239429,
239454,
},
["Invocation de Sigryn"] = {
233207,
233208,
240397,
240503,
},
["Météores de gangréclat"] = {
233213,
235855,
},
["Météore de gangréclat"] = {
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
["Héritage de Skovald"] = {
233222,
},
["Gossip Option 1 Aura"] = {
233223,
},
["Traque effroyable"] = {
233224,
233225,
233226,
233227,
236110,
236111,
},
["Balayage brûlant"] = {
233228,
390169,
},
["Filet de l'assassin"] = {
233230,
},
["Koï écaille-tellurique"] = {
233232,
},
["Saut du balcon"] = {
233233,
233238,
},
["Armé !"] = {
233239,
},
["Demon Spawn"] = {
233240,
},
["Boire le breuvage des tempêtes"] = {
233241,
},
["Une trêve temporaire"] = {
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
["Étreinte de l'éclipse"] = {
233263,
233264,
},
["Grâce d'Aviana"] = {
233265,
},
["Pluie de soufre"] = {
233266,
233285,
238587,
238588,
238659,
},
["Uninteractable Aura - Fire Boss"] = {
233267,
},
["Etoile fracassante"] = {
233269,
233272,
233274,
233279,
233281,
233289,
233290,
235943,
},
["Screen Effect - Red"] = {
233271,
},
["Glyphe de floraison crépusculaire"] = {
233275,
233278,
},
["Screen Effect - B&W"] = {
233276,
},
["Floraison crépusculaire"] = {
233277,
},
["Nova fracassante"] = {
233283,
304228,
304229,
304230,
},
["Détonation ombreuse"] = {
233284,
405016,
405036,
405082,
},
["Planeur"] = {
233286,
233287,
384739,
387566,
401643,
},
["Fire Disc - Dissolve In"] = {
233300,
},
["Déchirure de faille"] = {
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
["Invocation de démons inférieurs"] = {
233305,
},
["Torrent de l'Ombre"] = {
233306,
},
["Groove pitoyable"] = {
233307,
233308,
233309,
},
["Screen Effect Cover"] = {
233311,
},
["Béhémoth étrange"] = {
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
["Fournitures pour mascottes humides"] = {
233325,
},
["Screen Effect - Purple"] = {
233326,
},
["Screen Effect - Icy"] = {
233327,
},
["Engin de diversion à pompe"] = {
233329,
},
["Spore immortelle"] = {
233331,
},
["Mocassin cavernicole"] = {
233333,
},
["Jeune croc-venin"] = {
233335,
},
["Conversation - Enter Vault"] = {
233336,
},
["Contrôleur vis"] = {
233338,
},
["Annulation Contrôleur vis"] = {
233339,
},
["Est en fait druide"] = {
233340,
},
["Ping Almai - Stage 5 Trigger 1"] = {
233341,
},
["Despawn Clones"] = {
233347,
269293,
278263,
283981,
342037,
},
["Dispel Aura - Fire"] = {
233349,
},
["Quest Check"] = {
233350,
233352,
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
["Tapis volant tellurique"] = {
233364,
},
["Redémarrage de l'ordinateur"] = {
233369,
},
["Baril de poudre percé"] = {
233370,
},
["Regard d’Aman’Thul"] = {
233373,
233378,
},
["Regard d'Aman'Thul"] = {
233375,
233377,
},
["Phase Prereq - Runeseer"] = {
233381,
},
["Bouillegangrène"] = {
233384,
},
["Gangrebreuvage"] = {
233385,
243641,
},
["Armée étrange"] = {
233386,
233387,
},
["Cheval étrange"] = {
233392,
},
["Protection mythique"] = {
233393,
},
["Arme runique surpuissante"] = {
233394,
},
["Fureur de Goél'dan"] = {
233398,
},
["Suppression de corruption rampante"] = {
233399,
239147,
},
["Lame d'effroi"] = {
233403,
},
["Rafale gangrenée"] = {
233405,
233407,
251322,
251323,
465606,
465607,
},
["Dernière danse"] = {
233412,
},
["Explosion de breuvage"] = {
233413,
233415,
233416,
239177,
239930,
},
["Faux d'os"] = {
233420,
233423,
},
["Dispersion de l'énergie des Arcanes"] = {
233424,
237271,
},
["Faucher"] = {
233426,
},
["Kill Phase - Runeseer"] = {
233427,
},
["Coups algides"] = {
233429,
233520,
233548,
233553,
},
["Tourment insupportable"] = {
233430,
243324,
},
["Pennes calcifiées"] = {
233431,
233432,
233435,
},
["Phase Prereq - Drekirjar"] = {
233437,
},
["Appliquer l'antidote"] = {
233438,
},
["[DNT] Feltotem Cosmetics"] = {
233439,
},
["Fumée d'éclair"] = {
233440,
233442,
},
["Lame d'os"] = {
233441,
233444,
234550,
248741,
},
["Kalec Talking Head - First Wave Complete"] = {
233445,
},
["Projectiles d'âme"] = {
233447,
},
["Sombre formation"] = {
233449,
},
["Déclencheur de Minerva"] = {
233450,
237673,
},
["Invocation d'un tonneau de breuvage des tempêtes"] = {
233452,
},
["Tonneau de breuvage des tempêtes"] = {
233453,
235818,
237331,
},
["Kill Phase - Drekirjar"] = {
233454,
},
["Las"] = {
233455,
233509,
},
["Battle Pet Companion Resummon"] = {
233470,
233471,
},
["Courroux de Kruul"] = {
233472,
237381,
237382,
},
["Plaie du gangrecorrupteur"] = {
233474,
},
["Scénario d'élimination"] = {
233480,
233501,
233793,
234400,
},
["Kill Credit: Talk to Maximillian"] = {
233491,
},
["Restauration de puissance"] = {
233492,
328602,
},
["Kill Credit: Kneel to Maximillian"] = {
233493,
},
["Unstable Affliction - Contagion"] = {
233494,
},
["Mists Timewalking Marker"] = {
233495,
233840,
},
["Suivi de mort"] = {
233500,
},
["Surcharge des générateurs du moteur"] = {
233505,
},
["Teleport - Xylem's Tower"] = {
233510,
},
["Conversation: Become Champion"] = {
233513,
},
["Braises percutantes"] = {
233515,
233516,
233519,
},
["Bouffée de breuvage des tempêtes"] = {
233521,
},
["Teleport In Visual"] = {
233522,
},
["Paracordon"] = {
233525,
},
["Débris trempé"] = {
233526,
233530,
},
["C'est vraiment bizarre"] = {
233527,
233536,
},
["Conversation - Part II"] = {
233528,
},
["Puissance restaurée"] = {
233531,
233533,
233552,
267107,
},
["Cancel Aura Stack (Override Points)"] = {
233532,
},
["Appel de sirène"] = {
233535,
},
["En possession du livre"] = {
233538,
},
["BOUM"] = {
233546,
},
["Activation de pylône"] = {
233555,
},
["Matrice corrompue"] = {
233556,
},
["Apparition de Noromonde"] = {
233557,
},
["Invocation d'un clone endormi"] = {
233561,
},
["Clone de personnage-joueur"] = {
233562,
255571,
255572,
255573,
262594,
342876,
},
["Gain d'expérience"] = {
233567,
241413,
},
["Incitation à la panique"] = {
233568,
233569,
233570,
237178,
},
["Application de racine de mana"] = {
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
["Ensemble : cotte d'anneaux du gladiateur effroyable"] = {
233578,
},
["Ensemble : armure du gladiateur effroyable en peau de dragon"] = {
233580,
},
["Prison de flammes"] = {
233581,
233582,
},
["Mise à jour de la quête"] = {
233587,
239329,
},
["Ensemble : armure du gladiateur effroyable en plaques d'effroi"] = {
233588,
},
["Détonation du Brasier infernal"] = {
233593,
},
["Costume de tête de dragon rouge"] = {
233594,
},
["Pierre d'âme sacrenuit"] = {
233595,
233621,
235223,
},
["Costume de corps de dragon rouge"] = {
233598,
},
["Costume de queue de dragon rouge"] = {
233599,
},
["Insensibilité à l'incitation à la panique"] = {
233600,
},
["Infusion de puissance gangrenée"] = {
233601,
},
["Ensemble : armure du gladiateur effroyable en tisse-gangrène"] = {
233602,
},
["Ensemble : armure du gladiateur effroyable en peau-de-fer"] = {
233603,
},
["Ensemble : armure du gladiateur effroyable en cuir"] = {
233604,
},
["Ensemble : armure de plaques du gladiateur effroyable"] = {
233605,
},
["Ensemble : armure du gladiateur effroyable en mailles annelées"] = {
233606,
},
["Ensemble : armure du gladiateur effroyable en satin"] = {
233607,
},
["Ensemble : armure du gladiateur effroyable en écailles"] = {
233608,
},
["Ensemble : armure du gladiateur effroyable en soie"] = {
233609,
},
["Ensemble : cotte d'anneaux du gladiateur dramatique"] = {
233610,
233611,
},
["Ensemble : armure du gladiateur dramatique en peau de dragon"] = {
233612,
233651,
},
["Ensemble : armure du gladiateur dramatique en plaques d'effroi"] = {
233613,
233653,
},
["Ensemble : armure du gladiateur dramatique en tisse-gangrène"] = {
233615,
233654,
},
["Item Visual - Katoom's Mask"] = {
233616,
},
["Ensemble : armure du gladiateur dramatique en peau-de-fer"] = {
233617,
233655,
},
["Ensemble : armure du gladiateur dramatique en cuir"] = {
233618,
233656,
},
["Souls For The Soulstone: Soulstone Ping"] = {
233619,
},
["Âme pour la pierre d'âme : projectile d'âme"] = {
233622,
},
["Ensemble : armure de plaques du gladiateur dramatique"] = {
233624,
233657,
},
["Ensemble : armure du gladiateur dramatique en mailles annelées"] = {
233625,
233658,
},
["Tess est proche"] = {
233627,
},
["Ensemble : armure du gladiateur dramatique en satin"] = {
233628,
233659,
},
["Ensemble : armure du gladiateur dramatique en écailles"] = {
233630,
233660,
},
["Ensemble : armure du gladiateur dramatique en soie"] = {
233632,
233662,
},
["Invocation de Tess"] = {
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
["Invocation de Lilian"] = {
233638,
273875,
},
["Lilian est proche"] = {
233639,
},
["Coup de balai"] = {
233640,
401071,
401072,
},
["Commandant du Déclin"] = {
233641,
},
["Broken Shore Assistance Proc"] = {
233642,
},
["Renouveau des Gangrenuit"] = {
233645,
},
["Credit - Torvald Found"] = {
233646,
},
["Percette"] = {
233647,
},
["Rage des Gangrenuit"] = {
233648,
},
["Naxxie"] = {
233649,
},
["Grogalet"] = {
233650,
},
["Cosmetic - Fel Ball Channeling"] = {
233661,
},
["Barrière algide"] = {
233667,
},
["Repas de fête"] = {
233669,
233671,
233676,
},
["Vulnérabilité au feu"] = {
233672,
},
["Gardien au sommet de la rampe"] = {
233678,
},
["Dissolution de téléporteur"] = {
233684,
},
["Modifier la couleur de la barre d'énergie"] = {
233685,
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
["Bombe vivante améliorée"] = {
233727,
233728,
233742,
233787,
233788,
},
["Saut jusqu'aux salles des Valeureux"] = {
233729,
233730,
},
["Soutien d'Eyir"] = {
233731,
233869,
},
["Transformation : reine"] = {
233735,
233745,
},
["Code d'autodestruction A"] = {
233736,
},
["Code d'autodestruction B"] = {
233738,
},
["Déclenche Dysfonctionnement"] = {
233749,
},
["Armure de plumacier"] = {
233752,
},
["Gardien céleste"] = {
233754,
234081,
},
["Éclair glaciaire"] = {
233760,
259324,
},
["Summon Big Frost Elemental - Wave 05"] = {
233761,
},
["Frost Wave 05 - Large Missile"] = {
233762,
},
["Invocation d'une furie du Givre"] = {
233763,
},
["Summon Small Frost Elemental - Wave 05"] = {
233764,
},
["Contrôle des brumes"] = {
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
["Invocation d'étincelles de givre"] = {
233771,
},
["Summon Final Boss - Wave 05"] = {
233772,
},
["Frost Wave 05 - Missile 01"] = {
233773,
},
["Dé-dispersion"] = {
233774,
},
["Retrait du baril de poudre percé"] = {
233775,
},
["Assaut de gangrefeu"] = {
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
["Canalisation pyromantique"] = {
233780,
},
["Champions: Summon Vehicle TEST"] = {
233781,
},
["Kill Credit -  Encountered Final Boss Outside [DNT]"] = {
233789,
},
["Invocation d'Eitrigg"] = {
233790,
},
["Invocation du seigneur Darius"] = {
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
["Détritus"] = {
233805,
1253980,
},
["Fire Boss - Reform"] = {
233806,
},
["Barrière d'attaque"] = {
233807,
233809,
},
["Teleport to Dual Boss Scenario Free [DNT]"] = {
233808,
361510,
},
["TEST DNT"] = {
233811,
},
["Saut gangrené"] = {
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
["Ligne tellurique"] = {
233817,
1307428,
},
["_JKL - Transform suppression test"] = {
233818,
},
["Gangrelimon corrosif"] = {
233820,
},
["Contrôleur de musique du raid de la Tombe"] = {
233824,
},
["Fouille"] = {
233827,
233828,
302471,
304621,
307070,
327844,
331337,
384145,
391032,
391034,
396582,
397613,
428111,
430471,
432272,
444380,
460176,
464741,
468263,
469257,
1220866,
1234109,
1235128,
1243143,
1243147,
1243150,
1243817,
1286603,
},
["Racine de mana"] = {
233829,
},
["Nid ardent"] = {
233833,
},
["Maximillian de Comté-du-Nord"] = {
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
["Fracture de ligne tellurique"] = {
233841,
},
["Ordures"] = {
233842,
324354,
},
["Clones dans la grotte"] = {
233843,
},
["Transform - Sigryn Normal"] = {
233848,
},
["Infection virulente"] = {
233850,
},
["Eitrigg"] = {
233853,
234904,
234905,
234906,
234908,
},
["Seigneur Darius Crowley"] = {
233854,
},
["Protocole de purification"] = {
233856,
234755,
241008,
295293,
295305,
295310,
295317,
295333,
295351,
295363,
299316,
299317,
299318,
299320,
299343,
299346,
316970,
316971,
316972,
319349,
319350,
319351,
349954,
},
["Eitrigg secouru"] = {
233857,
},
["Explosion de nid de falcosaure"] = {
233858,
},
["Dissipation d'Occultation"] = {
233859,
},
["Credit - Sigryn"] = {
233860,
},
["Chapeau de Cannelle"] = {
233861,
},
["Souffle de dragon amélioré"] = {
233862,
233863,
233871,
233880,
237677,
},
["Élimination"] = {
233864,
365298,
1256709,
1257648,
},
["Coilskar Brute - Build Troop"] = {
233865,
},
["Saut jusqu'au caveau d'Eyir"] = {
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
["Rayon de lien"] = {
233877,
233878,
240628,
},
["[DNT]Teleport: Out of Dual Boss Scenario"] = {
233879,
},
["Indice du disque de feu"] = {
233884,
},
["Priest Mount Scenario"] = {
233888,
},
["Invocation d'un kvaldir"] = {
233891,
240175,
},
["Berserker kvaldir"] = {
233892,
},
["Patte de lapin porte-bonheur"] = {
233893,
},
["Ténèbres suffocantes"] = {
233894,
233895,
233901,
422393,
449217,
1286944,
1286947,
1286954,
1286955,
1286958,
1300247,
1302949,
1302951,
1303165,
1303392,
1310730,
},
["Seigneur Darius secouru"] = {
233896,
},
["Sol protégé"] = {
233897,
},
["Squish Roach Aura"] = {
233898,
},
["Piétiner un cafard"] = {
233899,
},
["Détonation infernale"] = {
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
["Domination du Feu"] = {
233942,
},
["Domination du Givre"] = {
233943,
},
["Téléportation : Mille pointes"] = {
233947,
},
["Dissolution de Prison de lumière"] = {
233948,
},
["Appel aux kvaldirs"] = {
233949,
233967,
233969,
234652,
240177,
},
["Tous en ligne"] = {
233951,
},
["Renforcement de matrice"] = {
233961,
},
["Bouche d'aération"] = {
233962,
},
["Invocation de la garde d'honneur"] = {
233968,
},
["Kam Xi'raff"] = {
233978,
233997,
},
["Saut vers le marécage"] = {
233982,
233985,
233988,
},
["Angoisse retentissante"] = {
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
["Invocation de clés"] = {
233989,
},
["Déstabiliser les portails"] = {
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
["Focalisation persistante"] = {
234002,
},
["Rejet de corruption"] = {
234003,
234005,
251326,
},
["Resonating Energy - Cosmetic Aura 01"] = {
234004,
},
["Toucher de Sargeras"] = {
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
["Frostbolt"] = {
234014,
},
["Explosion tourmenteuse"] = {
234015,
},
["Assaut impétueux"] = {
234016,
234039,
234128,
240789,
},
["Resonating Energy - Cosmetic - Send Event"] = {
234017,
},
["Nether Beam"] = {
234019,
234323,
},
["Apparition d'une monture des Arcanes"] = {
234020,
},
["Lancer le blason abyssal"] = {
234024,
},
["Player Force Cast - Summon Mount"] = {
234027,
},
["Faveur d'Odyn"] = {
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
["Apparition d'une monture de Feu"] = {
234035,
},
["Apparition d'une monture de Givre"] = {
234036,
},
["Aller au domaine des mages"] = {
234037,
},
["L'œil d'Odyn vous observe"] = {
234040,
},
["Vestige de Corruption"] = {
234041,
},
["Avatar d'Odyn"] = {
234043,
234044,
},
["Salve de flèches"] = {
234051,
234058,
},
["Kill Credit -  Found Marshlands [DNT]"] = {
234056,
},
["Chaos délié"] = {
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
["Allié d'Odyn"] = {
234070,
},
["Rupture des réalités"] = {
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
["Égide d'Aggramar"] = {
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
["Bond forge-foudre"] = {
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
["Confronté"] = {
234095,
},
["Répulsion barbelée"] = {
234106,
234108,
},
["Honte"] = {
234109,
282115,
},
["Suffocation"] = {
234110,
234111,
452733,
1250129,
1250130,
1250131,
1250132,
1250133,
1292151,
1303257,
},
["Fardeau du pouvoir"] = {
234119,
234121,
234327,
451035,
451049,
},
["Téléportation vers le rivage Brisé"] = {
234123,
},
["Enchaînement éclaboussant"] = {
234129,
},
["Aller à Stratholme"] = {
234130,
},
["Courir à la maison"] = {
234132,
},
["Gangregravure"] = {
234133,
234135,
238310,
},
["Etourdissement gangrené"] = {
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
428461,
428785,
428793,
430475,
445785,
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
1321603,
1326068,
},
["Raid : outro de Gul’dan"] = {
234147,
},
["Impossible d'interagir"] = {
234151,
},
["Œil d'observation"] = {
234155,
},
["Pop Slime Aura"] = {
234156,
},
["Shwayder Test"] = {
234159,
},
["Phase normale"] = {
234160,
},
["Tech Art Test"] = {
234162,
},
["Piétiner une gelée"] = {
234163,
},
["Set Target to Normal Phase"] = {
234166,
},
["Invocation du vaisseau de la Voile noire"] = {
234173,
234174,
234201,
},
["Téléportation depuis le vaisseau de la Voile noire"] = {
234176,
},
["Intro Start"] = {
234181,
},
["Robe de sectateur du Crépuscule"] = {
234182,
},
["Azsuna 01 - Update"] = {
234183,
},
["Capuche de sectateur du Crépuscule"] = {
234184,
},
["Mantelet de sectateur du Crépuscule"] = {
234185,
},
["Ralliement des Valarjar"] = {
234187,
},
["Hors de l'eau"] = {
234190,
},
["Petit sursis"] = {
234193,
355459,
},
["Bave givrée"] = {
234194,
271858,
275973,
277826,
},
["7.2 Broken Shore - Hub - Mage - Flavor - Hammer NPC (JAK)"] = {
234197,
},
["Chevaucher un hippogriffe"] = {
234200,
234209,
332635,
},
["_JKL - Test Visual Placer"] = {
234202,
},
["Invocation d'infernal"] = {
234206,
234210,
235029,
},
["7.2 Class Hall - Maximillian of Northshire - Acquisition - Kickoff Mail"] = {
234211,
234212,
},
["Dummy String ID"] = {
234223,
},
["Surcharger l'énergie"] = {
234224,
239157,
},
["Récolte d'âmes"] = {
234225,
},
["Ecuyer de classe péon"] = {
234227,
},
["Kill Credit: Squires Training Progress - 5"] = {
234228,
},
["Ping Beholder"] = {
234232,
},
["Chadgar"] = {
234234,
},
["Pioche de travailleur de la Gangreforge"] = {
234238,
},
["Téléportation depuis La guerre des Anciens (Val'sharah)"] = {
234248,
234249,
234250,
},
["Brann Response"] = {
234255,
},
["Pierre du destin surchargée"] = {
234258,
234260,
},
["Sujet : Maximillian de Comté-du-Nord"] = {
234259,
},
["Plateforme de sortie"] = {
234261,
234262,
},
["Sujet : Almai"] = {
234265,
},
["Tempête cyclonique"] = {
234266,
234271,
234272,
},
["Aller au rivage Brisé en cerf-volant"] = {
234273,
},
["Summon Tak-Tak's Kite (TO Broken Shore)"] = {
234274,
},
["État de l’appel"] = {
234276,
},
["Holy Ground Effect"] = {
234277,
234279,
},
["Infusion de Lumière"] = {
234281,
235213,
235214,
240218,
241315,
1217938,
1230304,
1258659,
1258661,
1258662,
1266837,
},
["Sombre vision"] = {
234288,
},
["Canalisation d'ombre"] = {
234289,
},
["De chair en poussière"] = {
234290,
},
["Egorge-âme"] = {
234292,
234293,
236010,
},
["Pluie d'armageddon"] = {
234295,
234309,
234310,
240832,
},
["Ping Warlock"] = {
234296,
},
["Poing de la justice"] = {
234299,
},
["Flux temporel"] = {
234302,
},
["Décharge énergétique"] = {
234303,
},
["Conversation: Revealed"] = {
234304,
},
["Bond de grizzly"] = {
234305,
234361,
234365,
234371,
},
["Possession ténébreuse"] = {
234312,
333360,
},
["Arctophobie"] = {
234313,
},
["Appeler « Bijou »"] = {
234314,
234315,
},
["Summon Guardian - Vindicator Dran'aan"] = {
234321,
},
["Redresseur de torts Dran'aan"] = {
234322,
},
["Scénario achevé"] = {
234324,
263948,
263949,
263950,
342657,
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
["Alawa Poigne-de-Velours"] = {
234344,
},
["Fiona Puits-Tempête"] = {
234345,
},
["VPP Phasing"] = {
234347,
},
["Éruption gangrenée - projectile"] = {
234348,
234381,
},
["Guldek Targe-Pierre"] = {
234349,
},
["Kralgon Barbeclaire"] = {
234350,
},
["Lava Periodic Dummy"] = {
234351,
},
["Melhen Ragéclat"] = {
234352,
},
["Nalenn Pillecœur"] = {
234353,
},
["Philippe Puits-Tempête"] = {
234354,
},
["Raséan Tombéclat"] = {
234355,
},
["Tayen Cuir-d'Acier"] = {
234356,
},
["Thelsia Roncechêne"] = {
234357,
},
["Redresseuse de torts Edhri"] = {
234358,
},
["Regard d'Illidan"] = {
234359,
234393,
},
["Éruption gangrenée - télégraphe"] = {
234366,
234367,
234368,
},
["Renvoi de Fiona Puits-Tempête"] = {
234372,
},
["Renvoi de Kralgon Barbeclaire"] = {
234373,
},
["Renvoi de Philippe Puits-Tempête"] = {
234374,
},
["Renvoi de Thelsia Roncechêne"] = {
234375,
},
["Renvoi du redresseur de torts Dran'aan"] = {
234376,
},
["Renvoi de la redresseuse de torts Edhri"] = {
234377,
},
["Fixation vorace"] = {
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
["Morsure phtisique"] = {
234385,
},
["Récupère"] = {
234399,
378146,
413961,
},
["Lacération de l'esprit"] = {
234401,
},
["Cosmetic - Earth Beam"] = {
234403,
},
["De pierre en poussière"] = {
234404,
},
["Fissure sacrée"] = {
234408,
},
["Bombe ténébreuse"] = {
234409,
234411,
},
["Ouverture d'une cage de la Légion"] = {
234410,
},
["Cosmetic - Earth Elemental Channel"] = {
234412,
377808,
},
["Cosmetic - Water Elemental Channel"] = {
234414,
},
["Autoriser les changements de talents"] = {
234415,
},
["Pluie du destructeur"] = {
234417,
234418,
236674,
240396,
241036,
241039,
241040,
},
["Armé écuyer"] = {
234419,
},
["Libération d'un citoyen de Suramar"] = {
234420,
},
["Aura décomposée"] = {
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
["Balayage de l'ombre"] = {
234440,
234441,
234920,
234922,
238315,
239558,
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
["Plaisance"] = {
234449,
},
["Ecuyer de classe apprenti"] = {
234455,
},
["Ecuyer de classe compagnon"] = {
234456,
},
["Formation d'écuyer"] = {
234457,
},
["Transat des Mille-Pointes"] = {
234458,
},
["Boating Visual"] = {
234460,
},
["Serres psychiques"] = {
234461,
},
["Velen Visual"] = {
234462,
},
["Frappe sismique"] = {
234472,
234473,
393406,
393419,
393420,
393436,
393437,
393472,
456942,
},
["Infernal Spike Protection Aura"] = {
234475,
},
["Renvoi d'Alawa Poigne-de-Velours"] = {
234477,
},
["Renvoi de Guldek Targe-Pierre"] = {
234478,
},
["Renvoi de Melhen Ragéclat"] = {
234479,
},
["Renvoi de Nalenn Pillecœur"] = {
234480,
},
["Renvoi de Raséan Tombéclat"] = {
234481,
},
["Renvoi de Tayen Cuir-d'Acier"] = {
234482,
},
["Rugissement mitrailleur"] = {
234489,
234492,
},
["Interrogatoire gangrené"] = {
234498,
},
["Launch Val'sharah DS Scenario"] = {
234499,
},
["Recommandation des Klaxxi"] = {
234502,
},
["Recommandation des Pandashan"] = {
234503,
},
["Recommandation du Lotus doré"] = {
234504,
},
["Recommandation des Astres vénérables"] = {
234505,
},
["Recommandation de l'assaut des Saccage-Soleil"] = {
234506,
},
["Recommandation de l'offensive du Kirin Tor"] = {
234507,
},
["Recommandation des Laboureurs"] = {
234509,
},
["Recommandation de l'ordre du Serpent-nuage"] = {
234510,
},
["Recommandation de l'offensive Domination"] = {
234511,
},
["Recommandation de l'opération Bouclier"] = {
234512,
},
["Recommandation de l'assaut des Pandashan"] = {
234513,
},
["Recommandation des Hameçonneurs"] = {
234514,
},
["Recommandation de l'empereur Shaohao"] = {
234515,
},
["Fel Spawn"] = {
234516,
},
["Invocation de gangroptère (Vers la tombe de Sargeras)"] = {
234519,
},
["Ecuyer de première classe"] = {
234522,
},
["Keep Ups Credit"] = {
234524,
},
["Invocation de gangroptère PNJ (Vers la tombe de Sargeras)"] = {
234525,
},
["Concours de rebonds"] = {
234526,
},
["Activate Spawngroup"] = {
234530,
},
["Rallier les troupes"] = {
234538,
241055,
241056,
},
["Choix : voleur"] = {
234551,
},
["Choisir domaine de classe"] = {
234552,
},
["Choix : mage"] = {
234553,
},
["Cancel: Summon Felbat (To Tomb of Sargeras)"] = {
234554,
},
["Nouveau-né infini"] = {
234555,
},
["Esprit du paradoxe"] = {
234556,
},
["Choix : guerrier"] = {
234557,
},
["Choix : prêtre"] = {
234558,
},
["Potion de soins de l’île"] = {
234564,
},
["Moon Area Trigger"] = {
234565,
},
["Disque flottant rakeeshi"] = {
234567,
234569,
},
["Cosmetic - Path of Cenarius"] = {
234568,
421896,
},
["Choix : paladin"] = {
234570,
},
["Cosmetic Arcane Channel"] = {
234572,
},
["Concentration de chaleur"] = {
234573,
},
["Cosmetic Portal Look"] = {
234574,
},
["Unbeleyvable Cleanup"] = {
234575,
},
["Choix : chaman"] = {
234576,
},
["Cosmetic Arcane Wall Visual"] = {
234577,
303979,
},
["Choix : chasseur de démons"] = {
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
["Sniper patient"] = {
234588,
234610,
},
["Rune Visual (Zrul)"] = {
234589,
},
["Rune Visual (Talar)"] = {
234591,
},
["Véhiculation"] = {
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
},
["Rune Visual (Dregla)"] = {
234594,
},
["Choix : druide"] = {
234596,
},
["TempsDeRechargeTous"] = {
234597,
},
["Charme gravé"] = {
234598,
},
["Choix : chasseur"] = {
234599,
},
["Choix : moine"] = {
234600,
},
["Monter à l'échelle de corde"] = {
234602,
},
["Choix : démoniste"] = {
234603,
},
["Choix : chevalier de la mort"] = {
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
["Verrouillage de saccageur gangrené"] = {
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
["Salve gangrenée"] = {
234628,
234629,
234630,
234634,
234635,
234636,
234655,
},
["Pisteur d'énergie"] = {
234632,
236630,
236633,
236634,
239338,
},
["Défoulement"] = {
234633,
234698,
310648,
},
["On va s'amuser"] = {
234638,
},
["Adopted Puppies Despawn"] = {
234641,
},
["Rivage Brisé (téléportation)"] = {
234642,
235553,
},
["Gain d’azérite"] = {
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
["Près du bateau"] = {
234645,
},
["Piège à pic d’os"] = {
234646,
244908,
},
["Construction navale"] = {
234647,
},
["Téléportation à la crypte mogu"] = {
234649,
250613,
},
["Commencer la quête"] = {
234651,
336364,
345901,
},
["Résolution de Saruan"] = {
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
["Aura: Guardian Removal"] = {
234658,
236227,
},
["Moon Area Trigger Darkside Waning"] = {
234659,
},
["Rayon d'effroi"] = {
234660,
},
["Face visible de la Lune"] = {
234664,
},
["Déverrouillage d'un trait d'arme prodigieuse"] = {
234667,
234681,
},
["Récupérer le don"] = {
234670,
234679,
},
["Door Effect - Cosmetic"] = {
234671,
},
["Foule-Néant"] = {
234672,
234673,
234674,
234675,
},
["Cancel/Complete Scene - Artifact Trait Unlock"] = {
234684,
},
["Sujet : Eitrigg/Darius"] = {
234688,
},
["Rupture d'ombre"] = {
234694,
},
["Val'sharah Assault - Conversation"] = {
234697,
},
["Play Scene - Maximillian Artifact Unlock"] = {
234706,
},
["Dessein secret de Rammal"] = {
234710,
234711,
},
["Gangrechute"] = {
234718,
},
["Camp avancé"] = {
234719,
234727,
235088,
},
["Régate"] = {
234720,
234721,
},
["Fête nautique !"] = {
234722,
},
["Feux d'artifices"] = {
234725,
},
["Feinte navale"] = {
234726,
},
["Ensemble : cotte d'anneaux du gladiateur orgueilleux"] = {
234729,
234753,
},
["Faire du bruit"] = {
234730,
},
["Grenade sous-marine de fête"] = {
234731,
},
["Ensemble : armure du gladiateur orgueilleux en peau de dragon"] = {
234732,
234754,
},
["Ensemble : armure du gladiateur orgueilleux en plaques d'effroi"] = {
234733,
234757,
},
["Poussière évanescente empruntée"] = {
234734,
234778,
234779,
},
["Ensemble : armure du gladiateur orgueilleux en tisse-gangrène"] = {
234735,
234759,
},
["Plus ou moins camouflé"] = {
234736,
},
["Ritual Effects Aura"] = {
234737,
},
["Ensemble : armure du gladiateur orgueilleux en peau-de-fer"] = {
234738,
234760,
},
["Ensemble : armure du gladiateur orgueilleux en cuir"] = {
234739,
234766,
},
["Disque volant"] = {
234740,
238602,
},
["Suicide explosif"] = {
234741,
243257,
258148,
1217195,
},
["Portal: Crimson Thicket (Teleport)"] = {
234742,
},
["Portal Effect: Crimson Thicket"] = {
234743,
},
["Portail : fourré Cramoisi"] = {
234744,
},
["Disque volant rakeeshi"] = {
234745,
},
["Ensemble : armure de plaques du gladiateur orgueilleux"] = {
234748,
234767,
},
["Ensemble : armure du gladiateur orgueilleux en mailles annelées"] = {
234749,
234768,
},
["Ensemble : armure du gladiateur orgueilleux en satin"] = {
234750,
234769,
},
["Ensemble : armure du gladiateur orgueilleux en écailles"] = {
234751,
234770,
},
["Ensemble : armure du gladiateur orgueilleux en soie"] = {
234752,
234771,
},
["Enorme"] = {
234758,
},
["Carapace osseuse"] = {
234763,
},
["Holy Ritual - Cosmetic"] = {
234772,
},
["Credit - Wand Shop"] = {
234773,
},
["Mojo de dinosaure"] = {
234781,
},
["Holy Ritual - Cosmetic (Short Cast)"] = {
234782,
},
["Petit souffle de flammes"] = {
234785,
},
["Gestionnaire de sujets"] = {
234787,
},
["Invocation d'éradicateurs"] = {
234788,
234789,
},
["En retrait"] = {
234791,
234792,
},
["À mes côtés"] = {
234795,
234796,
},
["Bifrost Visual"] = {
234799,
},
["Skyjump Cosmetic"] = {
234800,
},
["Portal Spawn"] = {
234803,
},
["Drain d'énergie gangrenée"] = {
234806,
},
["Yeux tourmenteurs"] = {
234810,
234811,
},
["Sombre solitude"] = {
234817,
234819,
234824,
234830,
},
["Braises déchaînées"] = {
234825,
234826,
},
["Wave Event Tracker"] = {
234828,
},
["Wave Event Start"] = {
234829,
},
["Téléportation de montgolfière"] = {
234831,
},
["Wave Event Complete"] = {
234840,
},
["Dernier souffle de Maraad"] = {
234848,
234862,
340458,
340459,
388018,
388019,
},
["Debout, squelettes !"] = {
234860,
},
["Jarod Climb Tower Conversation"] = {
234861,
},
["Conversation - Jarod - élimination du lieutenant"] = {
234863,
},
["Drainer l'âme"] = {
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
["Etincelle du Titan noir"] = {
234873,
239309,
242883,
},
["Siphon nécrotique"] = {
234874,
324797,
347062,
},
["Fléau des ombres"] = {
234877,
236615,
},
["Ensemble : cotte d'anneaux du gladiateur tyrannique"] = {
234883,
234924,
},
["Ensemble : armure du gladiateur tyrannique en peau de dragon"] = {
234887,
234925,
},
["Invocation d'un inquisiteur"] = {
234888,
},
["Courroux des créateurs"] = {
234891,
234896,
234917,
235014,
236432,
236433,
237339,
},
["Activation : Zrul"] = {
234900,
},
["Désactivation : Zrul"] = {
234902,
},
["Cosmetic Fel Centrum Channel"] = {
234903,
},
["Ensemble : armure du gladiateur tyrannique en plaques d'effroi"] = {
234907,
234926,
},
["Ensemble : armure du gladiateur tyrannique en tisse-gangrène"] = {
234909,
234927,
},
["Ensemble : armure du gladiateur tyrannique en satin"] = {
234910,
234934,
},
["Ensemble : armure du gladiateur tyrannique en peau-de-fer"] = {
234911,
234928,
},
["Ensemble : armure du gladiateur tyrannique en cuir"] = {
234912,
234930,
},
["Darius Crowley"] = {
234913,
234914,
234915,
234916,
},
["Ensemble : armure de plaques du gladiateur tyrannique"] = {
234918,
234932,
},
["Ensemble : armure du gladiateur tyrannique en mailles annelées"] = {
234919,
234933,
},
["Ensemble : armure du gladiateur tyrannique en écailles"] = {
234921,
234935,
},
["Ensemble : armure du gladiateur tyrannique en soie"] = {
234923,
234936,
},
["Invocation de montgolfière : Uldum"] = {
234937,
},
["Attraction de grue"] = {
234938,
},
["Cosmetic Fiery Brand"] = {
234939,
},
["Ensemble : armure du gladiateur malveillant en soie"] = {
234940,
},
["Attente de la montgolfière"] = {
234941,
},
["Ensemble : armure du gladiateur malveillant en écailles"] = {
234942,
},
["Ensemble : armure de plaques du gladiateur malveillant"] = {
234943,
},
["Balloon: Find Players"] = {
234944,
},
["Ensemble : armure du gladiateur malveillant en peau-de-fer"] = {
234945,
},
["Conduire la montgolfière"] = {
234947,
},
["Ensemble : armure du gladiateur malveillant en cuir"] = {
234948,
},
["Ensemble : armure du gladiateur malveillant en peau de dragon"] = {
234949,
},
["Ensemble : armure du gladiateur malveillant en satin"] = {
234950,
},
["Ensemble : armure du gladiateur malveillant en tisse-gangrène"] = {
234951,
},
["Ensemble : armure du gladiateur malveillant en mailles annelées"] = {
234952,
},
["Ensemble : armure du gladiateur malveillant en plaques d'effroi"] = {
234953,
},
["Ensemble : cotte d'anneaux du gladiateur malveillant"] = {
234954,
},
["Affût"] = {
234955,
265941,
},
["Invocation de squelette"] = {
234956,
},
["Invocation d'une silhouette mystérieuse"] = {
234957,
},
["Scénario du grand bouclier"] = {
234958,
},
["Désintégration gangrenée"] = {
234959,
},
["Attitude grossière"] = {
234965,
},
["Baguette de dissipation"] = {
234966,
243043,
},
["Activation : Talar"] = {
234967,
},
["Désactivation : Telaar"] = {
234968,
},
["Activation : Rux"] = {
234969,
},
["Désactivation : Rux"] = {
234970,
},
["Activation : Dregla"] = {
234971,
},
["Désactivation : Dregla"] = {
234972,
},
["Activation : Taam"] = {
234973,
},
["Désactivation : Taam"] = {
234974,
},
["Activation : Cyiq"] = {
234975,
},
["Désactivation : Cyiq"] = {
234976,
},
["Activation : Xiur"] = {
234977,
},
["Désactivation : Xiur"] = {
234978,
},
["Activation : Igannok"] = {
234979,
},
["Désactivation : Igannok"] = {
234980,
},
["Leave Scenario - Exit Portal"] = {
234986,
},
["Invocation de montgolfière : Suramar"] = {
234993,
},
["Suffusion lunaire"] = {
234995,
},
["Suffusion ombreuse"] = {
234996,
},
["Lancement de l'intro du rivage Brisé"] = {
234997,
240476,
243588,
},
["Purge astrale"] = {
234998,
},
["Fantôme physique"] = {
234999,
},
["Protection de fer"] = {
235003,
235006,
},
["Asservissement de démon amélioré"] = {
235004,
235010,
},
["Invocation de boss squelette"] = {
235005,
},
["Prix du progrès"] = {
235011,
235012,
1233429,
},
["Skeleton Boss Summon - 02"] = {
235013,
},
["Meloncolie"] = {
235015,
235016,
},
["Furoncle fermentant"] = {
235017,
235018,
},
["Initiative du maître assassin"] = {
235022,
235027,
},
["Rempart titanesque"] = {
235028,
236069,
413024,
413026,
413027,
},
["Invocation de Syaith"] = {
235030,
},
["Démon d'emprunt"] = {
235031,
},
["Vol d'intro"] = {
235032,
},
["Ping du contrôleur"] = {
235034,
400124,
408769,
437008,
},
["Gardien vermoulu"] = {
235037,
254702,
},
["Poussée de caisse"] = {
235038,
},
["Caresse de X'oni"] = {
235039,
235040,
},
["Tactiques de la meute"] = {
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
["Rituel réinitialisé"] = {
235045,
},
["Condensateur de l'empereur"] = {
235053,
235054,
},
["Singularité de rupture"] = {
235058,
235059,
312724,
1226649,
1226710,
},
["Gangrechien en train de manger"] = {
235068,
235069,
},
["LASER DE VAISSEAU"] = {
235073,
235075,
},
["Bombardement de vaisseau"] = {
235076,
},
["Invocation d'un chien"] = {
235079,
},
["Warn Players of Fel Bombardment"] = {
235086,
},
["Fel Bomber Cosmetic Visual"] = {
235087,
},
["Mortal Strike"] = {
235090,
},
["Énergies ténébreuses"] = {
235091,
},
["Play Scene - Stormheim Legion Ship"] = {
235096,
},
["Mörg"] = {
235097,
},
["Invocation de montgolfière : Tornheim"] = {
235098,
},
["Dispel Magic"] = {
235101,
},
["Cosmetic Spawn - Shadow Portal In"] = {
235104,
281474,
},
["Invocation d'une aberration"] = {
235108,
},
["Horreurs du Néant"] = {
235110,
},
["Infernal fumant"] = {
235112,
},
["Barrière spirituelle"] = {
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
["Éruption de flammeffroi"] = {
235120,
},
["Bouclier surpuissant"] = {
235121,
},
["Assaut de la Légion"] = {
235122,
},
["Portail : flèche de Dalaran"] = {
235124,
236231,
},
["Spawn Fhambar"] = {
235126,
},
["Invocation de montgolfière : Haut-Roc"] = {
235127,
},
["Vehicle Talk 1"] = {
235128,
},
["Arsenal : armes du gladiateur malveillant"] = {
235129,
},
["Invocation de montgolfière : Azsuna"] = {
235131,
},
["Téléportation : Faronaar"] = {
235132,
},
["Arsenal : armes du gladiateur tyrannique"] = {
235134,
235135,
},
["Invocation de montgolfière : forêt du Chant de cristal"] = {
235136,
},
["Arsenal : armes du gladiateur orgueilleux"] = {
235137,
235141,
},
["Vengeance d'Agatha"] = {
235140,
},
["Arsenal : armes du gladiateur dramatique"] = {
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
["Fuite du vaisseau vers la tour"] = {
235154,
},
["Connexion surpuissante"] = {
235156,
235157,
},
["Invocation de montgolfière : Nagrand"] = {
235158,
},
["Rune de Vantus : Gul'dan"] = {
235167,
},
["Fragment de cristal gangrené"] = {
235168,
},
["Haine renouvelée d'Archimonde"] = {
235169,
235188,
},
["Retarder l'escorte"] = {
235170,
},
["Lancer l'escorte"] = {
235171,
},
["Reprise de l'escorte (bas)"] = {
235172,
},
["Reprise de l'escorte"] = {
235176,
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
["Invocation de Fhambar"] = {
235180,
235181,
},
["Renvoi de Fhambar"] = {
235182,
},
["Invocation d'un sabre-de-mana"] = {
235183,
},
["Surpuissance de gangrène"] = {
235186,
239495,
},
["Gangrecristaux déchargés"] = {
235187,
},
["Enquête au rivage Brisé : abandon"] = {
235190,
},
["Croque croque croque"] = {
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
["Invocation de geist"] = {
235197,
},
["Aura Test"] = {
235200,
284904,
346687,
370268,
},
["Pousse de Fshou"] = {
235202,
},
["Levia enchaînée"] = {
235211,
},
["Rage d'Agatha"] = {
235212,
},
["Missile d'invocation de geist"] = {
235217,
},
["Frimaire"] = {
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
["Ere glaciaire"] = {
235227,
},
["Bourrasque gangrenée"] = {
235230,
235236,
235237,
},
["Dégâts directs"] = {
235231,
},
["Disparition de Raëmien"] = {
235234,
},
["Coup de poignard d'ombre"] = {
235241,
235242,
},
["Sujet : Aelthalyste"] = {
235243,
},
["Sporegium"] = {
235258,
},
["Déflagration de lave gangrenée"] = {
235259,
235261,
},
["Truffe âcre"] = {
235260,
235264,
1232260,
},
["Volvie fongique"] = {
235265,
},
["Instabilité de masse"] = {
235267,
243243,
243266,
},
["Fantôme lunaire"] = {
235268,
},
["Frimyce"] = {
235269,
},
["Fantôme lunaire (chat)"] = {
235270,
},
["Vestige d'espoir"] = {
235272,
235293,
235295,
235301,
241604,
243560,
248739,
},
["Spirale gravitationnelle"] = {
235273,
},
["Sujet : Aethas Saccage-Soleil"] = {
235274,
},
["Fortifié trois fois"] = {
235275,
},
["Sombre état"] = {
235277,
},
["Etat de zone d'ombre"] = {
235278,
},
["Sujet : Thisalee"] = {
235279,
},
["Invocation de boss geist"] = {
235280,
},
["Geist Boss Summon - 02"] = {
235281,
},
["Sujet : Nerus Croc-de-Lune"] = {
235283,
},
["Shadowfiend Spawn"] = {
235284,
},
["Zombie Boss Summon - 02"] = {
235287,
},
["Invocation de boss zombie"] = {
235288,
},
["Dans le royaume des ombres"] = {
235289,
},
["Sac de spores guérisseuses"] = {
235292,
},
["Dôme des ombres"] = {
235294,
},
["Tourment interminable"] = {
235296,
235298,
},
["Isolation glaciale"] = {
235297,
},
["L'enclume et le bâton"] = {
235299,
235300,
236605,
},
["Sujet : Kanrethad Bouclenoire"] = {
235302,
},
["Collecte d'os"] = {
235303,
},
["Sujet : chassenuit Syrenne"] = {
235304,
},
["Ailes en os dentelés"] = {
235306,
235307,
},
["Shadowspawn Spawn Aura"] = {
235312,
},
["Barrière flamboyante"] = {
235313,
235314,
255714,
255715,
295238,
295239,
414662,
1265927,
},
["Invocation de Bourglie"] = {
235315,
},
["Sujet : Minerva"] = {
235318,
},
["Dôme sacré"] = {
235319,
},
["Summon Guardian - Grayson Shadowbreaker"] = {
235320,
},
["Seigneur Grayson Brisombre"] = {
235321,
},
["Invocation de Croabie"] = {
235322,
},
["Invocation de Bouffe-Tout"] = {
235323,
},
["Invocation de Gribbl"] = {
235324,
},
["Invocation de Bubulle"] = {
235325,
235769,
235770,
278459,
278460,
},
["Invocation de Bloup"] = {
235326,
},
["Invocation de Flops"] = {
235327,
},
["Invocation de Marin"] = {
235328,
},
["Invocation de Lrmrgrmr"] = {
235329,
},
["Invocation de Squame"] = {
235330,
},
["Invocation de Saumure"] = {
235331,
},
["Invocation de Bourbasse"] = {
235332,
},
["Invocation de Plouf"] = {
235333,
},
["Invocation de Splotch"] = {
235334,
},
["Invocation de Molard"] = {
235335,
},
["Invocation de P'tit Lapia"] = {
235336,
},
["Invocation de Loco"] = {
235337,
},
["Invocation de Glr-Glr"] = {
235338,
},
["Invocation de Splash"] = {
235339,
},
["Invocation de Tim"] = {
235340,
},
["Invocation de Steve"] = {
235341,
},
["Invocation de Pointu"] = {
235342,
},
["Invocation de Bourbie Junior"] = {
235343,
},
["Invocation de Bébert"] = {
235344,
},
["Invocation de Bjorrgl"] = {
235345,
},
["Invocation d'Ariel"] = {
235346,
},
["Invocation de Lalla"] = {
235347,
},
["Invocation de Corail"] = {
235348,
},
["Invocation de Glrglia"] = {
235349,
},
["Invocation de Shelly"] = {
235350,
},
["Invocation de Dorgly"] = {
235351,
},
["Invocation de Grrlgmr"] = {
235352,
},
["Portail de taverne"] = {
235372,
},
["Kanrethad Bouclenoire"] = {
235386,
235387,
235388,
235389,
},
["Magatha Totem-Sinistre"] = {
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
["Tess Grisetête"] = {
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
["Sujet : Magatha"] = {
235414,
},
["Renvoi de Grayson Brisombre"] = {
235415,
},
["Dismiss Summon Grayson - Spawn Grayson 02"] = {
235416,
},
["Fragment d'âme du Conservateur"] = {
235417,
},
["Fragment d’âme des Appartements des hôtes"] = {
235418,
},
["Fragment d’âme de la Salle de banquet"] = {
235419,
},
["Munitions gangrenées"] = {
235420,
235423,
},
["Fragment d’âme des Quartiers des serviteurs"] = {
235421,
},
["Fragment d’âme de l’Opéra"] = {
235422,
},
["Regard de gangrerage"] = {
235425,
235561,
235562,
235566,
},
["Envol du dragon"] = {
235426,
},
["Anim Replacement - Idle -> Stun"] = {
235427,
},
["Sanglier dos-hirsute"] = {
235431,
},
["Chapeau pieuvre"] = {
235432,
},
["Shadow Effect - Skeleton Pile - Cosmetic"] = {
235433,
},
["Moustache"] = {
235434,
},
["Baume de racine de mana"] = {
235436,
},
["Infecté par la gangrène"] = {
235438,
235504,
235517,
},
["Ouverture de faille"] = {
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
["Barrière prismatique"] = {
235450,
414663,
1239672,
1240881,
},
["Nerus Croc-de-Lune"] = {
235451,
235452,
235454,
235455,
},
["Canalisation des Arcanes 2"] = {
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
["Sujet : Lilian ou Tess"] = {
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
["Hurleur croc-de-pierre"] = {
235483,
},
["Entre les deux yeux améliorée"] = {
235484,
},
["Le grand Akazamzarak"] = {
235488,
235489,
235490,
235491,
},
["Aethas Saccage-Soleil"] = {
235492,
235493,
235494,
235495,
236219,
},
["Chassenuit Syrenne"] = {
235496,
235497,
235498,
235499,
},
["Epervier bec-sanglant"] = {
235505,
},
["Minerva Corvepeine"] = {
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
["Esprit de la flamme noire"] = {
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
},
["Renforcement titanesque"] = {
235528,
315793,
315808,
315858,
316451,
372719,
384999,
408183,
},
["Etincelle surpuissante"] = {
235529,
},
["Druid in the Hub"] = {
235530,
},
["Rôdeur gangre-lié"] = {
235531,
},
["Sanglier gangre-lié"] = {
235532,
},
["Grâce du créateur"] = {
235534,
},
["Hunter in the Hub"] = {
235535,
},
["Rogue in the Hub"] = {
235537,
},
["Vigueur du démon"] = {
235538,
1250230,
},
["Flight Escape Fade"] = {
235539,
},
["Fuite aérienne"] = {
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
["Teleport to Healer Scenario [DNT]"] = {
235557,
},
["Hémostase de Florecrâne"] = {
235558,
},
["Hémostase"] = {
235559,
273946,
273947,
},
["Invocation de Sombrecrin"] = {
235563,
},
["Placer le caparaçon"] = {
235564,
},
["Maîtriser Sombrecrin"] = {
235565,
},
["Eau bénite de Grayson"] = {
235567,
},
["Marteau de création"] = {
235569,
241624,
241635,
},
["Chevaucher la brute"] = {
235570,
},
["Creature: Epic Flight Form (NE)"] = {
235571,
},
["Marteau d'oblitération"] = {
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
["Emprise de l'Au-delà"] = {
235578,
},
["Invocation d'un hippogriffe de transport"] = {
235579,
},
["Main de l'Au-delà"] = {
235580,
235602,
235607,
235609,
235619,
237562,
},
["Aura d'épée"] = {
235582,
},
["[DNT]Teleport: To Shadowsong"] = {
235584,
},
["Faiseur de miracle"] = {
235587,
},
["Rendre la quête"] = {
235588,
},
["Présence de l'esprit"] = {
235589,
235629,
},
["Monde physique"] = {
235590,
},
["Disparition terminée"] = {
235591,
},
["Cœur glacé"] = {
235592,
299819,
299848,
342905,
},
["Death Knight  in the Hub"] = {
235598,
},
["Coeur froid"] = {
235599,
},
["Jugement de Délas"] = {
235600,
},
["Monk  in the Hub"] = {
235601,
},
["Paladin in the Hub"] = {
235604,
},
["Cœur congelé de la concubine"] = {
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
["Charge bondissante sur la plateforme"] = {
235613,
},
["TEMP TELEPORT"] = {
235616,
},
["Cenarius Ship Evac Conversation"] = {
235618,
},
["Clé"] = {
235627,
265256,
277864,
334269,
339458,
341337,
344640,
},
["Levez-vous"] = {
235628,
},
["Voile de l'Au-delà"] = {
235631,
},
["AI Brain - AI Advert - Add Advertisement - Allow Dupes (Override Points)"] = {
235640,
},
["Foulées furieuses"] = {
235641,
235642,
},
["Kill Credit: Relics collected"] = {
235648,
},
["Fondu au noir vers transition"] = {
235649,
263421,
},
["Poison venimeux"] = {
235652,
},
["Adaptation : Peau empoisonnée"] = {
235654,
},
["Adaptation : Adrénaline"] = {
235655,
},
["Adaptation : Pas lourds"] = {
235656,
},
["Adaptation : Spores"] = {
235658,
},
["Adaptation : Sang caustique"] = {
235659,
},
["Adaptation : Instabilité chronométrique"] = {
235660,
},
["Flamme de gangrerage"] = {
235663,
},
["Alcaloïde lipophile"] = {
235666,
},
["Lapin explosif !"] = {
235669,
235683,
235792,
},
["Vague détonante"] = {
235673,
},
["Spawn-in Stalker Visual"] = {
235674,
},
["Spores explosives"] = {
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
["Faveur de Cénarius"] = {
235680,
235682,
235685,
235686,
},
["Immatériel"] = {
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
["Choisissez une carte !"] = {
235688,
235689,
235790,
},
["Stabilisateur gyroscopique Mod.II"] = {
235691,
},
["Marque du maître"] = {
235695,
235699,
235703,
},
["Marque du polyvalent"] = {
235696,
235700,
235704,
},
["Marque du véloce"] = {
235697,
235701,
235705,
},
["Marque du meurtrier"] = {
235698,
235702,
235706,
},
["Carte chargée"] = {
235709,
},
["Frappe d'arme prodigieuse"] = {
235710,
},
["Translation temporelle"] = {
235711,
236298,
236299,
},
["Stabilisation gyroscopique"] = {
235712,
},
["Refuge de Rin"] = {
235719,
235750,
281301,
},
["Archéologue des ruines"] = {
235720,
},
["Mantelet de domptage"] = {
235721,
247993,
},
["Assistant forgeron"] = {
235723,
},
["Launch Stormheim DS Scenario"] = {
235724,
},
["Ping de S'theno"] = {
235729,
},
["Faveur du constructeur"] = {
235731,
237293,
},
["Send Event: Fel Hammer in Trouble"] = {
235733,
},
["Libération du drake"] = {
235735,
},
["Advert: I'm a Player"] = {
235738,
},
["Invisible Channel"] = {
235739,
},
["Saut et charge vers destination"] = {
235740,
235741,
268593,
281430,
281431,
285890,
351891,
355946,
355952,
1245709,
},
["Complete Bombing Scene 2"] = {
235743,
},
["Complete Bombing Scene"] = {
235744,
},
["Choc sylvestre"] = {
235751,
},
["Binoclasers faits sur mesure"] = {
235753,
},
["Binoclasers robustes"] = {
235754,
},
["Binoclasers en anneaux"] = {
235755,
},
["Binoclasers lourds"] = {
235756,
},
["Cœur d'artichaut solide"] = {
235759,
},
["Suivi de réinitialisation de rune"] = {
235760,
},
["Invocation de la base stratégique"] = {
235763,
},
["Raie de mana sombrespore"] = {
235764,
},
["Atours de taverne"] = {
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
["Batterie de Reeves rechargeable"] = {
235775,
},
["Préméditation"] = {
235777,
343160,
343170,
343173,
362652,
},
["Schéma : Batterie de Reeves rechargeable"] = {
235779,
},
["Averse"] = {
235781,
252154,
},
["Gangrène avide"] = {
235784,
},
["Masse de gaz corrompue"] = {
235791,
},
["Vague commencée"] = {
235793,
},
["Faveur du gardien de zoo"] = {
235794,
235795,
},
["Totem du Crépuscule"] = {
235814,
},
["Dévoré par le gangrefeu"] = {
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
["Frappe de carnage"] = {
235832,
241070,
},
["Invocation d'un serviteur arcanique"] = {
235834,
},
["Tir perçant"] = {
235837,
241066,
270506,
},
["Alexius vaincu"] = {
235848,
},
["Affliction gangrenée"] = {
235851,
},
["Afflux du Crépuscule"] = {
235856,
},
["Fragments d'essence"] = {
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
["Fureur d'Alexstrasza"] = {
235870,
},
["Adjuration des ombres"] = {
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
["Effondrement de fissure"] = {
235885,
235889,
235890,
235907,
},
["Ancêtre des Illidari"] = {
235893,
},
["Zone flottante arcanique"] = {
235895,
},
["Potion de dissolution de chair"] = {
235896,
},
["Foi de la confrérie"] = {
235897,
235898,
},
["Inscriptions gangrenées"] = {
235901,
},
["Guard Points Driver"] = {
235902,
},
["Inspiration démoniaque"] = {
235908,
235909,
386858,
386861,
},
["Drogbar Weights - Bicep Curl"] = {
235911,
},
["Drogbar Weights - Overhead Press"] = {
235912,
},
["Lance d'angoisse"] = {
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
},
["Frappes hystériques"] = {
235926,
235928,
},
["Aller aux salles des Valeureux"] = {
235929,
1277827,
},
["Murmures"] = {
235930,
235931,
300259,
306128,
306132,
306138,
},
["Barrel Ride Ping"] = {
235936,
},
["Brûle-pourpoings"] = {
235940,
},
["Maître à bord"] = {
235941,
},
["Dévorer la pourriture"] = {
235942,
},
["Invocation d'hellions"] = {
235948,
235949,
},
["Cage d'os"] = {
235952,
},
["Fureur du soleil"] = {
235953,
235954,
235955,
236423,
},
["Vision future de Velen"] = {
235966,
235967,
},
["Ténèbres avides"] = {
235968,
458099,
},
["Vers les salles des Valeureux"] = {
235971,
235972,
},
["Fureur de gangresang"] = {
235977,
},
["Cosmetic Portal Channel"] = {
235981,
235987,
},
["Fel Bombardment - Projectile"] = {
235986,
},
["Cris tourmentés"] = {
235988,
235989,
236011,
236065,
238018,
238570,
},
["Toxine fertile"] = {
235990,
},
["Souhait ardent de Kil'jaeden"] = {
235991,
235999,
236062,
237665,
},
["Salve de poison"] = {
235993,
235995,
235996,
460008,
},
["Cosmetic Fel Orb"] = {
235994,
},
["Tenue de tortue"] = {
235997,
},
["Visage de terreur"] = {
236003,
242668,
242677,
},
["Damrul Fight - Scene"] = {
236004,
},
["Salles des Valeureux"] = {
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
["Rapidité de Malorne"] = {
236012,
236147,
},
["Carré VIP gratuit"] = {
236013,
},
["Téléportation de Damrul"] = {
236017,
},
["Force de fauve"] = {
236019,
236440,
236716,
289045,
},
["Blessure féroce"] = {
236020,
236021,
},
["Damrul Fight - Begin Fighting"] = {
236022,
},
["Abolir la corruption"] = {
236024,
236643,
},
["Damrouf vaincu"] = {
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
["Omanawkwa vaincu"] = {
236043,
},
["Asrea vaincue"] = {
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
["Damrouf défié"] = {
236048,
},
["Omanawkwa défié"] = {
236049,
},
["Larve"] = {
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
["Vitesse frénétique"] = {
236058,
236060,
},
["Maîtriser la gangrène"] = {
236059,
},
["Cosmetic Drake Channel"] = {
236063,
236064,
},
["Instant de clarté"] = {
236068,
307530,
},
["Pollen infâme"] = {
236070,
236071,
236073,
236074,
},
["Ame flétrie"] = {
236076,
},
["Aide de Chantelombre"] = {
236078,
236079,
},
["Ship Spawned"] = {
236082,
},
["Des cendres à la poussière"] = {
236106,
383283,
383300,
},
["Broken Shore Intro Conversation"] = {
236107,
},
["Liane de cristal"] = {
236108,
},
["Play Scene - Stormheim Legion Ship Spawn"] = {
236109,
},
["Moisson du faucheur"] = {
236114,
281494,
},
["Téléportation incorporelle"] = {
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
["Energiser la liane"] = {
236119,
},
["Consumer la liane"] = {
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
["Invocation de liane"] = {
236126,
236127,
},
["Spores énergisées"] = {
236128,
},
["Redémarrer"] = {
236132,
236134,
423795,
},
["Aura d'énergie de diablotin"] = {
236136,
},
["Corrompu par l'énergie gangrenée"] = {
236137,
239088,
239444,
250631,
},
["Jeremy's Flight Aura"] = {
236139,
},
["Surcharge de diablotin de feu"] = {
236140,
236143,
},
["Explosion de saccageur"] = {
236141,
},
["Maître changeforme"] = {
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
["Crochet de Balafré"] = {
236146,
236159,
},
["Vitesse rugissante"] = {
236148,
},
["Cosmetic Periodic Fel Scorch"] = {
236149,
236151,
},
["Frénésie déchaînée"] = {
236153,
236665,
},
["Éruption d'âme"] = {
236158,
236160,
},
["Zone de peste"] = {
236161,
236163,
243095,
314092,
},
["[DNT] Kill Credit - Entered Heroes' Rest"] = {
236166,
},
["Cosmetic Fel Cannon Channel"] = {
236168,
236169,
},
["Rayon lunaire de plateforme"] = {
236171,
},
["Leçons de l'espace-temps"] = {
236174,
236176,
},
["Saccage-flamme"] = {
236175,
236223,
},
["Saccage-soleil"] = {
236182,
236225,
},
["Lumière purifiante"] = {
236186,
269310,
274737,
304553,
305490,
318960,
},
["Infusion démoniaque"] = {
236189,
},
["Invocation de ptérodactyle"] = {
236192,
},
["_JKL - Local Game Event Test"] = {
236195,
},
["Crachat de bile"] = {
236197,
236210,
236211,
241343,
241344,
316254,
316257,
},
["Loyauté de l'éveilleur"] = {
236199,
236200,
},
["Bourse de bastonneur - Sach'katzuum"] = {
236201,
},
["Bourse de bastonneur - B3@7 B-0X"] = {
236202,
},
["Bourse de bastonneur - Une mouette"] = {
236203,
},
["Bourse de bastonneur - Bruce"] = {
236205,
},
["Bourse de bastonneur - Huretripe"] = {
236206,
},
["Bourse de bastonneur - Unguloxx"] = {
236207,
},
["Bourse de bastonneur - Hexos"] = {
236208,
},
["Rendre disponible"] = {
236209,
},
["Asrea défiée"] = {
236212,
},
["Guetteur de mort"] = {
236213,
},
["Invocation de tricératops"] = {
236214,
},
["Récupérer unités - Impulsion"] = {
236216,
},
["Invocation d'Aethas Saccage-Soleil"] = {
236218,
},
["Conversion d'âmes"] = {
236228,
252689,
},
["Cri primordial"] = {
236230,
},
["Launch Scenario"] = {
236232,
236350,
},
["Révélation brutale"] = {
236234,
},
["Pourriture d'âme"] = {
236235,
236241,
237588,
},
["Téléportation au Marteau de Lumière"] = {
236243,
},
["Bug 485783 - Positioner difference depending on caster"] = {
236246,
},
["Adaptation au niveau"] = {
236254,
},
["Fuite de Chantelombre"] = {
236265,
},
["Creep Camp - On All Killed"] = {
236267,
},
["Surcharge de diablotin d'ombre"] = {
236269,
236274,
236275,
},
["Infusion du chaos"] = {
236272,
},
["Oblitération gangrenée"] = {
236277,
241589,
},
["Dévastateur"] = {
236279,
236282,
246793,
246798,
246833,
246840,
255617,
335567,
458006,
458008,
},
["Prisonnier de Bellac"] = {
236283,
},
["Lavage de yack mobile"] = {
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
["Hrefna vaincue"] = {
236295,
},
["Fosse de goudron"] = {
236297,
259035,
},
["Approfondir les connaissances de l'arme prodigieuse"] = {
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
["Tir incorporel"] = {
236304,
236305,
236306,
237570,
248911,
},
["Tempête de destruction"] = {
236308,
424597,
},
["AI Cast - Dalaran Spire Crystal"] = {
236313,
},
["Suintement"] = {
236314,
236315,
236316,
462327,
462332,
468485,
},
["Kit de préparation de jeune aérostier"] = {
236318,
236323,
},
["Aller au domaine des guerriers"] = {
236319,
},
["Fantôme physique (monture)"] = {
236324,
},
["Brûlure stellaire"] = {
236329,
},
["Vulnérabilité astrale"] = {
236330,
},
["Absorption de goudron"] = {
236335,
236339,
243931,
},
["Goudron durci"] = {
236336,
},
["Goudron bouillonnant"] = {
236338,
},
["Écraser l'esprit"] = {
236340,
241566,
},
["Bond de sabre"] = {
236344,
236345,
},
["Schnottz doit partir"] = {
236346,
236349,
236371,
},
["Essence liée"] = {
236351,
238580,
238585,
363728,
365337,
365339,
},
["Même pas peur"] = {
236352,
},
["Cri d'intimidation"] = {
236353,
},
["Flammes de Xoroth"] = {
236354,
236355,
236356,
244607,
429657,
},
["Fonts d'Elune"] = {
236357,
},
["Frappe de goudron"] = {
236358,
},
["Figé dans le goudron"] = {
236360,
},
["Invocation d'un sylvechancre"] = {
236362,
},
["Venin de gangregueule"] = {
236372,
},
["Reflet ténébreux : gémissant"] = {
236378,
},
["Gémissement plaintif"] = {
236381,
241564,
241597,
},
["Briefing d'intro"] = {
236382,
236383,
},
["Par le fil de l'épée"] = {
236385,
},
["Avatar d'Eyir"] = {
236390,
238434,
},
["Dernière chance"] = {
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
["Objets trouvés : chapeaux"] = {
236417,
},
["Garde d'Aegwynn"] = {
236420,
241565,
241569,
241593,
},
["Barre de puissance de l'Égide"] = {
236421,
},
["Égide drainée"] = {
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
["Sol incendié"] = {
236434,
},
["Create Shipment - Troop - Mage - Guardians"] = {
236443,
},
["Build Troop - Mage Guardian"] = {
236444,
},
["Tablier d'os du Boucher"] = {
236446,
236447,
},
["Protocole de fortification"] = {
236450,
},
["Lord Commander Alexius Spawn Taunt Conversation"] = {
236451,
},
["Vengeance du concierge"] = {
236452,
236453,
},
["Cosmetic - Starfall State Channel"] = {
236462,
},
["Stormheim Scenario In Phase 2"] = {
236463,
},
["Palourde perlescente"] = {
236467,
265135,
},
["Invocation de montgolfière : vallée des Quatre vents"] = {
236472,
},
["Démarrage Balle mortelle"] = {
236473,
},
["Reflet gémissant"] = {
236475,
252715,
},
["Bond de gangrefeu"] = {
236476,
},
["Calembour spirituel de Chênecœur"] = {
236478,
236479,
},
["Profusion de glaives"] = {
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
["Ame démoniaque surpuissante"] = {
236492,
},
["Essence de démon"] = {
236493,
},
["Découverte d'une légende d'Odyn"] = {
236495,
},
["Reflet ténébreux : malveillant"] = {
236498,
},
["Radiance ultime"] = {
236499,
},
["Reflet malveillant"] = {
236500,
},
["Porte-marées"] = {
236501,
236502,
},
["Absorbeur d'essence de démon"] = {
236503,
},
["Quiétus"] = {
236507,
236595,
236673,
236678,
242620,
449634,
},
["Découverte d'une légende des Valarjar"] = {
236508,
},
["Armure thoracique"] = {
236513,
},
["Brûlure lunaire"] = {
236518,
236519,
},
["Spores empoisonnées"] = {
236524,
244338,
308279,
373761,
},
["Dé-pétrification"] = {
236525,
},
["Flagellants fulminants"] = {
236527,
236592,
239756,
},
["Onde de ténèbres"] = {
236528,
},
["Glaive du crépuscule"] = {
236529,
236541,
237561,
},
["Échelle : +25%"] = {
236530,
327601,
},
["Incendier le vaisseau"] = {
236531,
},
["Sac de récupération"] = {
236535,
},
["Kill Credit: Power Source"] = {
236536,
},
["Lâcher le sac de récupération"] = {
236538,
},
["Cosmetic Stormheim Portal Look"] = {
236539,
},
["Mort fracturante"] = {
236542,
236563,
236564,
},
["Fracture mortelle"] = {
236544,
236567,
236568,
},
["Exterminatus de Zek"] = {
236545,
236546,
},
["Glaive lunaire"] = {
236547,
282269,
282271,
286274,
},
["Désincarnation"] = {
236550,
1240080,
1260502,
1302132,
},
["Voile du Trompeur"] = {
236555,
241983,
242696,
},
["Tempête élémentaire"] = {
236558,
392768,
},
["Entraves des Illidari"] = {
236559,
236576,
},
["Cosmetic - Army of the Dead Channel"] = {
236565,
240012,
},
["Charge de Gardienne"] = {
236569,
236609,
},
["Cosmetic - Army of the Dead - 2 - Periodic Effect"] = {
236570,
},
["Lames ténébreuses"] = {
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
["Détection d'âme démoniaque"] = {
236578,
},
["Remontée d’acide"] = {
236582,
236583,
236587,
},
["Angoisse malveillante"] = {
236597,
236631,
244392,
},
["Frost Nova"] = {
236601,
},
["Angoisse d'âme"] = {
236602,
},
["_JKL - Collect Game Objects"] = {
236621,
},
["Saut céleste vers le rivage Brisé"] = {
236624,
241928,
241931,
},
["Fulmination florale"] = {
236627,
238673,
240839,
},
["Transposition de trésors"] = {
236629,
},
["Téléportation : Maelström"] = {
236635,
},
["Démonifié"] = {
236636,
},
["Neutre"] = {
236637,
244531,
},
["Transformation en langue-de-wyrm"] = {
236638,
},
["Flagellants à épines"] = {
236639,
},
["Sève toxique"] = {
236640,
239037,
},
["Fracture gangrenée"] = {
236642,
252463,
},
["Or"] = {
236648,
246829,
308005,
384520,
415567,
466240,
1216292,
1216293,
},
["Violet"] = {
236649,
},
["Déformation d'âme"] = {
236658,
},
["Démonification"] = {
236661,
},
["Mange-glace"] = {
236662,
},
["Métamorphosez-moi"] = {
236664,
},
["Magie mogu"] = {
236667,
},
["Abattre une chauve-souris"] = {
236676,
},
["Saut du chancre"] = {
236680,
},
["Os décharnés"] = {
236686,
},
["Chaînes démoniaques"] = {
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
["Appel de Serre-de-Lune"] = {
236694,
},
["Portal Trigger 05"] = {
236695,
},
["Hurlement mortel"] = {
236697,
},
["Perturbés"] = {
236707,
},
["Fragment of Obliteration Cosmetic Missile"] = {
236708,
},
["Reflet ténébreux : éruptif"] = {
236710,
},
["Reflet éruptif"] = {
236711,
},
["Balise lunaire"] = {
236712,
},
["Barrage lunaire"] = {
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
["Don de l'empereur"] = {
236722,
},
["Vérification"] = {
236729,
264048,
326953,
327044,
327861,
355690,
437024,
},
["Percé à jour !"] = {
236733,
},
["Menace rituelle"] = {
236734,
},
["Crocs de l'ombre"] = {
236740,
},
["Blade's Edge Arena King VO Cooldown Aura"] = {
236744,
},
["Bare Bones - Bolt"] = {
236749,
},
["Prise lancée"] = {
236750,
},
["Bare Bones - Ground Bolt"] = {
236755,
},
["Fléau pustuleux"] = {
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
["Force mentale"] = {
236771,
},
["Silver Hand Knight Blessing of Kings Trigger"] = {
236774,
},
["Piège hautement explosif"] = {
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
["Déferlante toxique"] = {
236793,
236794,
236796,
236808,
236809,
},
["7.2 Class Hall - Maximillian of Northshire - Aqcuisition - 03 - Force Completion"] = {
236797,
},
["Déferlante furieuse"] = {
236798,
236799,
},
["Cercle d'incantation"] = {
236800,
236801,
},
["Déchirer"] = {
236802,
},
["Invocation de zombies pestiférés"] = {
236803,
236805,
},
["Pas prendre bougie !"] = {
236804,
236844,
429479,
429480,
1291938,
},
["Rance-corde"] = {
236811,
},
["Salve de traits d'ombre"] = {
236814,
236815,
239632,
240006,
244346,
},
["Sangria de Sargeras"] = {
236821,
396592,
},
["Bouclier de Sabot-d'Acier"] = {
236828,
238039,
},
["Heurt de Sabot-d'Acier"] = {
236829,
236830,
236831,
},
["Voie d'Eyir"] = {
236834,
236835,
236836,
237094,
238465,
},
["Charge solaire"] = {
236837,
236838,
236843,
236895,
236901,
},
["Lumière apaisante"] = {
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
["Clank"] = {
236875,
236886,
236894,
236913,
236914,
236932,
},
["Invocation de brûletins"] = {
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
["Puissance crépitante"] = {
236907,
236909,
},
["Dribble vers l'avant"] = {
236923,
},
["Dribble vers l'arrière"] = {
236924,
},
["Ballon en jeu"] = {
236926,
},
["Coureur de l'Alliance"] = {
236928,
},
["Capture Point 1"] = {
236931,
},
["Heurtoir !"] = {
236945,
419840,
419841,
},
["Lancer chaotique"] = {
236947,
},
["Lance circulaire"] = {
236948,
236972,
238448,
238449,
238450,
238451,
238453,
378950,
},
["Crocs sinistres"] = {
236952,
236954,
395109,
},
["Mort flamboyante"] = {
236966,
},
["Territoire contrôlé par l'Alliance"] = {
236968,
},
["Capture Point 2"] = {
236976,
},
["Pat Test Frostbolt"] = {
236977,
},
["Guérison ancienne"] = {
236982,
},
["Sweeping Spear - Visual"] = {
236990,
},
["Frappe-Vide"] = {
236992,
},
["Donjon de combat de mascottes : les Mortemines"] = {
237003,
},
["Lance glaciaire"] = {
237004,
237005,
237012,
237026,
},
["Mod Scale 90-100%"] = {
237007,
},
["Éclat mordant"] = {
237033,
},
["Invocation d'étincelles"] = {
237040,
237041,
237042,
237043,
237044,
},
["Crachat ardent"] = {
237055,
237056,
252637,
},
["7.2 Broken Shore - Buildings - Mage Tower - Set Tracking Currency to 0"] = {
237065,
},
["Rapporter"] = {
237066,
273482,
},
["Horion électrique"] = {
237068,
237069,
},
["Vaisseau de la Légion ardente"] = {
237072,
},
["Vitalité mystique"] = {
237076,
},
["Tri du courrier"] = {
237081,
261854,
},
["Quitter"] = {
237082,
284794,
284795,
287486,
346199,
346200,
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
1253288,
1262407,
1262617,
1285790,
1285792,
},
["Launch Azsuna DS Scenario"] = {
237126,
},
["Recherche disponible"] = {
237128,
237133,
237387,
237389,
},
["Se dissipe"] = {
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
["Instruit"] = {
237137,
},
["NONE"] = {
237140,
240978,
240983,
240984,
240990,
},
["Frénésie de chauve-souris"] = {
237172,
},
["Explosion gangrenée instable"] = {
237173,
237174,
237654,
},
["Éclaireur ressuscité"] = {
237177,
237185,
},
["Paniqué"] = {
237179,
237182,
333215,
},
["Regard timide"] = {
237180,
237181,
},
["Mage ressuscité"] = {
237184,
},
["Archère ressuscitée"] = {
237186,
},
["Embrasement d'âme"] = {
237188,
237189,
},
["Blade Dance: Cosmetic Attacks"] = {
237195,
},
["Illidari Reinforcements: Hearbeat Ping"] = {
237214,
},
["Spawn with Stun (Until Cancelled) w/ Stun Anim"] = {
237219,
},
["Pierre d'alchimiste infernale"] = {
237235,
},
["Ramasser le cristal"] = {
237240,
237241,
},
["Cristal ramassé"] = {
237242,
},
["Vents impurs"] = {
237247,
},
["Drake Barrier Visual"] = {
237248,
},
["Jeune dragonnet couvesang"] = {
237250,
},
["Jeune dragonnet couvegivre"] = {
237251,
},
["Jeune dragonnet couvepeste"] = {
237252,
},
["Arcane Boss - Missile"] = {
237269,
},
["Lancer des dés"] = {
237270,
237273,
237274,
237275,
251841,
263629,
},
["Invocation du boss des Arcanes"] = {
237272,
},
["Gourdin pulvérisateur"] = {
237276,
},
["Fire Boss - Missile"] = {
237278,
},
["Dispersion de l'énergie du Feu"] = {
237279,
},
["Portail du destrier de l'effroi"] = {
237280,
},
["Invocation du boss de Givre"] = {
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
["Charognard des dunes"] = {
237286,
},
["Hyène d’albâtre"] = {
237287,
},
["Rênes de la hyène de guerre onyx"] = {
237288,
288378,
},
["Retour à Xoroth"] = {
237289,
},
["Transport de butin"] = {
237290,
271613,
},
["Transport de fournitures"] = {
237292,
369548,
369550,
369835,
1239428,
},
["Lumière vacillante"] = {
237294,
324701,
345339,
441762,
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
["Dynamisation de Goroth"] = {
237333,
},
["Barrel Ride Achievement Credit"] = {
237348,
},
["Incontrôlable"] = {
237357,
251401,
1231030,
1231811,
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
["Déchirure planaire"] = {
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
["Balayage d'épines"] = {
237386,
},
["Arôme séducteur"] = {
237391,
242022,
},
["Cosmetic Ley-Powered Crystal Channel"] = {
237392,
},
["Ensemble : armure du combattant vindicatif en soie"] = {
237402,
237404,
},
["Ensemble : armure du combattant vindicatif en écailles"] = {
237405,
237406,
},
["Ensemble : armure du combattant vindicatif en satin"] = {
237407,
237408,
},
["Ensemble : armure du combattant vindicatif en mailles annelées"] = {
237409,
237410,
},
["Ensemble : armure de plaques du combattant vindicatif"] = {
237411,
237412,
},
["Ensemble : armure du combattant vindicatif en cuir"] = {
237413,
237414,
},
["Ensemble : armure du combattant vindicatif en peau-de-fer"] = {
237415,
237416,
},
["Ensemble : armure du combattant vindicatif en tisse-gangrène"] = {
237417,
237418,
},
["Ensemble : armure du combattant vindicatif en plaques d'effroi"] = {
237419,
237420,
},
["Ensemble : armure du combattant vindicatif en peau de dragon"] = {
237421,
237422,
},
["Ensemble : cotte d'anneaux du combattant vindicatif"] = {
237423,
237424,
},
["Ensemble : armure du gladiateur vindicatif en tisse-gangrène"] = {
237425,
237426,
},
["Ensemble : armure du gladiateur vindicatif en satin"] = {
237427,
237428,
},
["Ensemble : armure du gladiateur vindicatif en soie"] = {
237429,
237430,
},
["Ensemble : armure du gladiateur vindicatif en cuir"] = {
237431,
237432,
},
["Ensemble : armure du gladiateur vindicatif en peau-de-fer"] = {
237433,
237434,
},
["Ensemble : armure du gladiateur vindicatif en peau de dragon"] = {
237435,
237436,
},
["Ensemble : cotte d'anneaux du gladiateur vindicatif"] = {
237437,
237438,
},
["Ensemble : armure du gladiateur vindicatif en mailles annelées"] = {
237439,
237440,
},
["BS World Quest Mode"] = {
237707,
},
["Ensemble : armure du gladiateur vindicatif en écailles"] = {
237441,
237442,
},
["Ensemble : armure du gladiateur vindicatif en plaques d'effroi"] = {
237443,
237444,
},
["Ensemble : armure de plaques du gladiateur vindicatif"] = {
237445,
237446,
},
["Ensemble : armure du combattant intrépide en étoffe"] = {
237451,
237452,
},
["Ensemble : armure de plaques du combattant intrépide"] = {
237455,
237456,
},
["Ensemble : armure du combattant intrépide en cuir"] = {
237457,
237458,
},
["Ensemble : cotte de mailles du combattant intrépide"] = {
237467,
237468,
},
["Ensemble : armure du gladiateur intrépide en tisse-gangrène"] = {
237469,
237470,
},
["Ensemble : armure du gladiateur intrépide en satin"] = {
237471,
237472,
},
["Ensemble : armure du gladiateur intrépide en soie"] = {
237473,
237474,
},
["Ensemble : armure du gladiateur intrépide en cuir"] = {
237475,
237476,
},
["Ensemble : armure du gladiateur intrépide en peau-de-fer"] = {
237477,
237478,
},
["Ensemble : armure du gladiateur intrépide en peau de dragon"] = {
237479,
237480,
},
["Ensemble : cotte d'anneaux du gladiateur intrépide"] = {
237481,
237482,
},
["Ensemble : armure du gladiateur intrépide en mailles annelées"] = {
237483,
237484,
},
["Ensemble : armure du gladiateur intrépide en écailles"] = {
237485,
237486,
},
["Ensemble : armure du gladiateur intrépide en plaques d'effroi"] = {
237487,
237488,
},
["Ensemble : armure de plaques du gladiateur intrépide"] = {
237489,
237490,
},
["Ensemble : armure du gladiateur intrépide d'élite en tisse-gangrène"] = {
237491,
237492,
},
["Ensemble : armure du gladiateur intrépide d'élite en satin"] = {
237493,
237494,
},
["Ensemble : armure du gladiateur intrépide d'élite en soie"] = {
237495,
237496,
},
["Ensemble : armure du gladiateur intrépide d'élite en cuir"] = {
237497,
237498,
},
["Ensemble : armure du gladiateur intrépide d'élite en peau-de-fer"] = {
237499,
237500,
},
["Ensemble : armure du gladiateur intrépide d'élite en peau de dragon"] = {
237501,
237502,
},
["Ensemble : cotte d'anneaux du gladiateur intrépide d'élite"] = {
237503,
237504,
},
["Ensemble : armure du gladiateur intrépide d'élite en mailles annelées"] = {
237505,
237506,
},
["Ensemble : armure du gladiateur intrépide d'élite en écailles"] = {
237507,
237508,
},
["Ensemble : armure du gladiateur intrépide d'élite en plaques d'effroi"] = {
237509,
237510,
},
["Ensemble : armure de plaques du gladiateur intrépide d'élite"] = {
237511,
237512,
},
["Ensemble : armure du gladiateur intrépide d'élite en gangrepeau"] = {
237513,
237514,
},
["Ensemble : armure du gladiateur vindicatif d'élite en tisse-gangrène"] = {
237515,
237516,
},
["Ensemble : armure du gladiateur vindicatif d'élite en satin"] = {
237517,
237518,
},
["Ensemble : armure du gladiateur vindicatif d'élite en soie"] = {
237519,
237520,
},
["Ensemble : armure du gladiateur vindicatif d'élite en cuir"] = {
237521,
237522,
},
["Ensemble : armure du gladiateur vindicatif d'élite en peau-de-fer"] = {
237523,
237524,
},
["Ensemble : armure du gladiateur vindicatif d'élite en peau de dragon"] = {
237525,
237526,
},
["Ensemble : cotte d'anneaux du gladiateur vindicatif d'élite"] = {
237527,
237528,
},
["Ensemble : armure du gladiateur vindicatif d'élite en mailles annelées"] = {
237529,
237530,
},
["Ensemble : armure du gladiateur vindicatif d'élite en écailles"] = {
237531,
237532,
},
["Ensemble : armure du gladiateur vindicatif d'élite en plaques d'effroi"] = {
237533,
237534,
},
["Ensemble : armure de plaques du gladiateur vindicatif d'élite"] = {
237535,
237536,
},
["Ensemble : armure du gladiateur vindicatif d'élite en gangrepeau"] = {
237537,
237538,
},
["Ensemble : armure du combattant vindicatif en gangrepeau"] = {
237539,
237540,
},
["Ensemble : armure du gladiateur vindicatif en gangrepeau"] = {
237541,
237542,
},
["Ensemble : armure du gladiateur intrépide en gangrepeau"] = {
237545,
237546,
},
["Plongée dans le Vide"] = {
237551,
303852,
},
["Aura du garde-ciel du Kirin Tor"] = {
237553,
},
["Mod Scale -25%"] = {
237554,
},
["FX Test - Terrie - EdgeFade Hack"] = {
237555,
},
["Récupération gangrenée"] = {
237558,
},
["Hunter Mount Scenario"] = {
237559,
},
["Pluie caustique"] = {
237565,
237566,
237567,
237568,
1308801,
1308835,
1308839,
1308841,
},
["Rituel en cours"] = {
237572,
321072,
321075,
321087,
},
["Célérité brûlante"] = {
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
["Touché par la corruption"] = {
237582,
239407,
},
["Fel Blood - Cosmetic"] = {
237586,
},
["Reflet ténébreux : désespéré"] = {
237590,
},
["Earth Cyclone Visual"] = {
237592,
},
["Canalisation d'élémentaire d'air"] = {
237595,
},
["Lacération incendiaire"] = {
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
["Invocation d'aigle de guerre"] = {
237603,
},
["Light Ray Sound Bunny"] = {
237604,
},
["Protection des Cornes-Célestes"] = {
237606,
},
["Transport de tonneau de bière"] = {
237608,
},
["Appel d'aigle de guerre"] = {
237609,
},
["Invocation d'un brasseur Brune d'Orage"] = {
237610,
237612,
237614,
},
["Brasseur Brune d'Orage"] = {
237611,
237613,
237615,
},
["Ping de passager"] = {
237617,
366464,
303754,
307171,
444988,
},
["Ping de brasseur 1"] = {
237619,
},
["Ping de brasseur 2"] = {
237620,
},
["Ping de brasseur 3"] = {
237621,
},
["Teleport to God Queen Scenario [DNT]"] = {
237622,
237664,
241107,
},
["Sort modèle"] = {
237625,
},
["Dummy Ping Defender"] = {
237626,
},
["Vol d'âme"] = {
237631,
},
["Glaive spectral"] = {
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
["Générer des gantelets de diablotin gangrené"] = {
237653,
},
["Radiation gangrenée supérieure"] = {
237655,
},
["Radiation gangrenée mortelle"] = {
237656,
},
["resuse"] = {
237659,
},
["Fel Fire Ejector 3-Piece Cosmetic"] = {
237667,
},
["Amalgame de mage"] = {
237668,
},
["Lien aux os"] = {
237669,
},
["Ejection de gangrefeu"] = {
237671,
237672,
},
["Vérification de quête"] = {
237678,
237679,
286785,
},
["Ping Almai - WI"] = {
237682,
},
["Fel-Fire Ejector Controller"] = {
237684,
},
["Tenir la flamme de Thorim"] = {
237685,
},
["Position verticale"] = {
237686,
},
["Fenryr mange"] = {
237687,
},
["Gobbo"] = {
237693,
},
["Etat de breuvage d'Odyn"] = {
237709,
},
["Grenade étourdissante arcanique"] = {
237711,
237714,
237721,
},
["Invocation d'un esprit"] = {
237712,
},
["Ping Almai - Balcony 1"] = {
237719,
},
["Renvoyé"] = {
237722,
244474,
248812,
330305,
330309,
},
["Reflet désespéré"] = {
237724,
334886,
},
["Regard teigneux"] = {
237726,
},
["Ailes sombres"] = {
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
["Défense de Haut-Roc"] = {
237734,
},
["Supermogu"] = {
237738,
},
["Reset"] = {
237747,
261064,
},
["Invocation de Daumyr (véhicule)"] = {
237749,
237885,
},
["Conversation - Farondis aide les drakes bleus"] = {
237750,
237753,
},
["Conversation - Farondis ordonne l'extraction"] = {
237754,
},
["Conversation - Xéritas - étape 4 - ordres aux gangretisseurs"] = {
237756,
},
["Conversation - Xéritas - étape 5 - provocation du groupe"] = {
237757,
},
["Dissipation d'ombre"] = {
237758,
},
["Frappe en piqué"] = {
237762,
237763,
},
["Téléportation : plateforme d'invocation"] = {
237767,
},
["Détonation lunaire"] = {
237782,
},
["Ping d'assemblage"] = {
237783,
},
["Rune de Vantus : avatar déchu"] = {
237795,
237820,
},
["Rune de Vantus : Goroth"] = {
237796,
237821,
},
["Rune de Vantus : sœurs de la Lune"] = {
237797,
237822,
},
["Rune de Vantus : damoiselle de vigilance"] = {
237798,
237823,
},
["Rune de Vantus : Harjatan"] = {
237799,
237824,
},
["Rune de Vantus : Kil'jaeden"] = {
237800,
237825,
},
["Rune de Vantus : maîtresse Sassz'ine"] = {
237801,
237826,
},
["Rune de Vantus : Hôte désolé"] = {
237802,
237827,
},
["Rune de Vantus : inquisition démoniaque"] = {
237803,
237828,
},
["Ping Almai - Boss Dead"] = {
237835,
},
["Suppression du gardien d'Almai"] = {
237836,
},
["Etat de breuvage vrykul"] = {
237837,
},
["Fixé sur Goldrinn"] = {
237839,
},
["Scénario : les Mortemines"] = {
237840,
},
["Persévérance du martyr d'ébène"] = {
237844,
},
["Fantôme bleu"] = {
237848,
},
["Patrouille"] = {
237851,
},
["Tour d’Ogre-magi"] = {
237852,
},
["Canons de pont"] = {
237853,
243589,
},
["Retard du dialogue du courroux"] = {
237856,
},
["Client Scene: All NPCs Cheer"] = {
237858,
},
["Supprime tous les changements de forme, transformations et images miroir, puis la monture"] = {
237859,
},
["Vapeurs gangrenées"] = {
237872,
},
["Conduire véhicule incrusté"] = {
237873,
292280,
305112,
},
["General Trigger 1 to Self"] = {
237874,
},
["Potion de soins valeureuse"] = {
237875,
},
["Potion d'armure valeureuse"] = {
237876,
},
["Trait d'ombre"] = {
237890,
},
["Charge teigneuse"] = {
237891,
238462,
238469,
},
["Déferlombre"] = {
237892,
237893,
237894,
237895,
237896,
237901,
237902,
},
["Esprit apaisé"] = {
237897,
},
["Courroux de Daumyr"] = {
237898,
237899,
237905,
237906,
238001,
},
["Totem de vague gangrenée"] = {
237903,
243224,
},
["Cosmetic - Red Ghost Aura State"] = {
237904,
},
["Bouclier de corruption"] = {
237907,
},
["Détonation de rune"] = {
237908,
237910,
237911,
237912,
237914,
239021,
},
["Souffle de l'orage"] = {
237913,
},
["Déluge de Daumyr"] = {
237915,
},
["\"We Ride!\" Complete Dummy"] = {
237916,
},
["Immobile"] = {
237939,
1256188,
1284069,
},
["Totem de lien terrestre gangrené"] = {
237942,
},
["Client Scene: All NPCs Cheer IGC"] = {
237944,
},
["Sang du père"] = {
237945,
237946,
},
["Rage du berserker"] = {
237947,
1236727,
1236728,
1241723,
},
["Savoir ancestral"] = {
237949,
237952,
},
["Idole drogbar"] = {
237951,
237953,
237954,
237955,
},
["Réduction de dégâts de chute"] = {
237956,
274236,
},
["Gangrégide"] = {
237957,
},
["Ancêtre de Sabot-d'Acier"] = {
237974,
237976,
237992,
238022,
238023,
238025,
},
["Renforts rares"] = {
237993,
},
["Rémanence de Lumière"] = {
237994,
238028,
},
["Sapeur médiocre"] = {
237995,
},
["Gangreflamme fumante"] = {
237996,
238000,
238003,
},
["Faible alanguissement"] = {
237997,
},
["Renforts illidari : ping de battement de cœur"] = {
237999,
},
["Spirit Visual State"] = {
238002,
238663,
},
["Nova de force cataclysmique"] = {
238005,
},
["Vehicle Dummy 1"] = {
238007,
},
["Vehicle Dummy 2"] = {
238008,
},
["Bombardement - Minerva chevauchant Daumyr"] = {
238009,
},
["Invocation de chaman crin-de-rive"] = {
238013,
},
["Orbe de vaillance"] = {
238014,
238017,
238019,
238020,
243584,
},
["Warn Players of Force Nova"] = {
238016,
},
["Aigles cornes-célestes en attente"] = {
238034,
},
["Échos de Lumière"] = {
238035,
238037,
238041,
238311,
},
["Canalisation de Mor'zul"] = {
238036,
},
["Festin de charognard"] = {
238042,
},
["Givre runique"] = {
238043,
},
["Fouet des ténèbres"] = {
238044,
},
["Yeux écarquillés"] = {
238045,
},
["Supplice persistant"] = {
238046,
},
["Lueur de l'étoile du soir"] = {
238047,
},
["Griffes fracassantes"] = {
238048,
405300,
},
["Clair de lune scintillant"] = {
238049,
},
["Restauration éternelle"] = {
238050,
},
["Serpents glissants"] = {
238051,
},
["Flèches infaillibles"] = {
238052,
},
["Mâchoires de la mangouste"] = {
238053,
},
["Intensité d'Aegwynn"] = {
238054,
},
["Pré-embrasement"] = {
238055,
},
["Javelot d'obsidienne"] = {
238056,
},
["Breuvage des ténèbres"] = {
238057,
},
["Vrilles de Regain"] = {
238058,
},
["Dédoublement de personnalité"] = {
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
["Munificence de Tyr"] = {
238060,
},
["Égide sacrée"] = {
238061,
385515,
},
["Verdict vertueux"] = {
238062,
238996,
267610,
267611,
},
["Clémence"] = {
238063,
},
["Caresse des Naaru"] = {
238064,
},
["Obscurité fielleuse"] = {
238065,
},
["Mesures de sabre"] = {
238067,
},
["Déstabilisation élémentaire"] = {
238069,
},
["Marteau percutant"] = {
238070,
},
["Marcheur-des-flots"] = {
238071,
},
["Vannage"] = {
238072,
},
["Main gauche des ténèbres"] = {
238073,
238998,
},
["Tempête d'épées"] = {
238075,
},
["Pouls de la guerre"] = {
238076,
},
["Bastion des Aspects"] = {
238077,
},
["Frissons runiques"] = {
238079,
},
["Messager de la mort"] = {
238080,
437122,
440422,
440447,
441511,
},
["Ames en éruption"] = {
238082,
243160,
},
["Phases lunaires"] = {
238083,
239952,
},
["Fureur d'Ashamane"] = {
238084,
240670,
},
["Tricot de peau"] = {
238085,
},
["Joie printanière"] = {
238086,
240484,
},
["Déchirure du tonnerre"] = {
238087,
243234,
},
["Pieds aériens"] = {
238088,
240777,
},
["Lien de serre"] = {
238089,
},
["Avarice d'Aluneth"] = {
238090,
},
["Chaleur du phénix"] = {
238091,
240671,
},
["Pluie glaciale"] = {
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
["Opposition"] = {
238093,
},
["Effusion brumeuse"] = {
238094,
},
["Défenseur de la vérité"] = {
238097,
240059,
},
["Bénédiction de Porte-Cendres"] = {
238098,
242981,
},
["Tyrannie de la douleur"] = {
238099,
242094,
},
["Miséricorde angélique"] = {
238100,
},
["Décoction dense"] = {
238102,
240523,
240525,
},
["Vigueur des lames d'effroi"] = {
238103,
},
["Maelström croissant"] = {
238105,
381707,
},
["Vents du changement"] = {
238106,
381517,
381518,
383059,
},
["Graines sinistres"] = {
238108,
},
["Mâchoires de l'ombre"] = {
238109,
242922,
},
["Cri d'alarme"] = {
238110,
},
["Ame du massacre"] = {
238111,
240432,
},
["Sang du serment"] = {
238112,
},
["Écailles miroitantes"] = {
238113,
},
["Buveur d'âme"] = {
238114,
240558,
},
["Brise-trône"] = {
238115,
},
["Serres noires"] = {
238116,
},
["Assaut chaotique"] = {
238117,
},
["Ame enflammée"] = {
238118,
},
["Invocation circadienne"] = {
238119,
240606,
240607,
},
["Fragilité de saigneur"] = {
238120,
},
["Ours bien léché"] = {
238121,
},
["Profondément enraciné"] = {
238122,
},
["Commandant des cobras"] = {
238123,
243042,
},
["Explosion cyclonique"] = {
238124,
242712,
},
["Échos d'Ohn'ara"] = {
238125,
},
["Espace-temps"] = {
238126,
240689,
240692,
},
["Éruption glaciaire"] = {
238128,
242851,
},
["Petite gorgée"] = {
238129,
383764,
388505,
},
["Murmures de Shaohao"] = {
238130,
242400,
},
["Aube sacrée"] = {
238132,
243174,
},
["Pilier béni"] = {
238133,
242869,
},
["Jugé indigne"] = {
238134,
332804,
},
["Barrière éternelle"] = {
238135,
},
["Ondulation cosmique"] = {
238136,
243241,
},
["Fouet d'insanité"] = {
238137,
240843,
},
["Circulation sinistre"] = {
238138,
},
["Dés pipés"] = {
238139,
240837,
256170,
256171,
1216708,
},
["Tempête sismique"] = {
238141,
},
["Flammes flagellantes"] = {
238142,
334046,
334168,
},
["Eaux profondes"] = {
238143,
295530,
295531,
295570,
301875,
301877,
301879,
301882,
1284945,
1284952,
},
["Ascendance de Thal'kiel"] = {
238145,
242832,
},
["Faille de flammes"] = {
238146,
242983,
243045,
423874,
423884,
1280875,
},
["Précision du bourreau"] = {
238147,
242188,
262128,
272866,
272867,
272870,
386633,
386634,
},
["Gloire et mort"] = {
238148,
},
["Tonnerre de Neltharion"] = {
238149,
243016,
},
["Création d'objet"] = {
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
},
["Pylon Beam"] = {
238244,
},
["Chaîne agrippante"] = {
238253,
},
["Invocation d'esprit de Tauren courroucé"] = {
238299,
},
["Terrain accidenté"] = {
238300,
369336,
369337,
},
["Invocation d'esprit bien-né docile"] = {
238301,
},
["Test Insignia"] = {
238308,
},
["Échelle : 100%"] = {
238309,
362346,
},
["Invocation de gisement lucratif"] = {
238314,
238404,
},
["Rémanence gangrenée"] = {
238316,
238408,
},
["Transformation de Bien-né"] = {
238317,
},
["Tornade tempétueuse"] = {
238319,
238326,
238327,
238334,
},
["Donjon de combat de mascottes : Gnomeregan"] = {
238324,
285637,
286154,
},
["White Banish State - No Sound"] = {
238325,
},
["Rayon du pylône"] = {
238335,
240630,
},
["Invocation d'esprit de Bien-né perturbé"] = {
238409,
238411,
238412,
238414,
},
["Player Cover Aura"] = {
238413,
},
["Invocation de fosse commune"] = {
238415,
},
["Échos gangrenés"] = {
238416,
238417,
238419,
238420,
},
["Invocation de journal"] = {
238421,
},
["Tribus de Haut-Roc"] = {
238423,
},
["Player Cover Aura - Heal Ping"] = {
238425,
281997,
},
["7.2 Broken Shore: zto - Drogbar Fists (RKS)"] = {
238426,
},
["Appel"] = {
238427,
252924,
299089,
299094,
302141,
303223,
303224,
303759,
303797,
303799,
303801,
337100,
342166,
342167,
342187,
342196,
343417,
343420,
343422,
343423,
422985,
422987,
435227,
461044,
468399,
1223627,
1232309,
1261697,
1261702,
},
["Détonation de flammeffroi"] = {
238429,
238430,
238455,
340796,
342560,
},
["Cinematics Test Lighting"] = {
238433,
},
["Méga coup de pied"] = {
238437,
},
["Player Cover Aura - Resurrect Ping"] = {
238438,
},
["Invocation de succubes"] = {
238439,
238440,
238441,
},
["Donner l'antidote"] = {
238444,
},
["Invocation de seigneur des abîmes réanimé"] = {
238447,
},
["Destrier du courroux sulfureux de seigneur du Néant"] = {
238452,
},
["Destrier du courroux maudit de seigneur du Néant"] = {
238454,
},
["Invocation de crâne de seigneur des abîmes"] = {
238456,
},
["Invocation de corne"] = {
238457,
},
["Reliquat d'âme"] = {
238459,
},
["Rune de vaillance"] = {
238466,
},
["Lumière du Tisse-Rêve"] = {
238467,
},
["Écailles corrompues durcies"] = {
238471,
243184,
},
["Fin de vie"] = {
238472,
238475,
},
["Durcissement de gangrécailles"] = {
238473,
},
["Connaissance de l'arme prodigieuse"] = {
238474,
},
["Écailles affaiblies"] = {
238476,
},
["Bibliothèque fantastique"] = {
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
["En Ombreterre"] = {
238478,
},
["Fiction obstructive"] = {
238480,
},
["Invocation d'un palefroi corrompu"] = {
238481,
},
["Biographie captivante"] = {
238483,
238484,
},
["Intro terminée"] = {
238491,
},
["Invocation de gisements démoniaques"] = {
238494,
238495,
238496,
},
["Cachet du Lys crépusculaire"] = {
238497,
238507,
238508,
},
["Pierre d'effroi"] = {
238498,
},
["Frappe de l'ombre"] = {
238499,
},
["Maître des ombres"] = {
238500,
},
["Flammeffroi focalisée"] = {
238502,
238505,
},
["Explosion effroyable focalisée"] = {
238503,
},
["Arcane Dissolve Out"] = {
238504,
255976,
},
["Dissolution de résistance"] = {
238506,
},
["Marche des flétris"] = {
238509,
238510,
238511,
238512,
},
["Colère d'Élune"] = {
238519,
},
["Lancer de caisse langue-de-wyrm"] = {
238520,
238522,
},
["Marque de la Résistance"] = {
238521,
},
["Barbelés gangrenés"] = {
238523,
238524,
},
["Horse Race Portal Visual"] = {
238525,
},
["Aller à l'escarpement des Gangrailes"] = {
238529,
},
["Transfert dimensionnel"] = {
238532,
456894,
},
["Absorption du pouvoir d'Elune"] = {
238533,
},
["Rouages bien huilés"] = {
238534,
},
["Lancement du scénario Haut-Roc DS"] = {
238536,
},
["Intro de scénario du Sanctuaire d'Aviana"] = {
238539,
},
["Possession de démon"] = {
238540,
238647,
},
["Éclats de mana ancestral"] = {
238541,
238542,
238546,
},
["Guérison démoniaque"] = {
238543,
},
["Fixation de ver enfoui"] = {
238544,
},
["Point de disparition de l'esprit de Blanche"] = {
238545,
},
["Vol de palefroi corrompu"] = {
238547,
},
["Artifact Research Note Looted"] = {
238548,
},
["Lancement de la phase 2"] = {
238549,
},
["Breuvage sauvage"] = {
238550,
},
["Festin de chasseur"] = {
238551,
},
["Jet d'os"] = {
238552,
238553,
},
["Invocation d'aigle de guerre (introduction)"] = {
238554,
},
["Rune de Vantus : tombe de Sargeras"] = {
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
["Collier annelé"] = {
238561,
},
["Bile noire"] = {
238563,
},
["Aura de JdR gardien"] = {
238564,
},
["Empoisonné par la gangrène"] = {
238565,
},
["Bat Handler - Chain Wild Felwing"] = {
238567,
},
["Lancement du scénario L'avertissement d'Azeroth"] = {
238571,
},
["Étourdi"] = {
238574,
265396,
285248,
311225,
315207,
316482,
322663,
333930,
365127,
},
["Téléportation vers le marécage"] = {
238581,
},
["Souffrance mentale"] = {
238584,
316711,
316713,
},
["Choc haineux"] = {
238586,
251626,
253613,
},
["Sombre marché"] = {
238591,
267407,
267409,
273405,
273406,
346415,
442184,
},
["Lame éventreuse"] = {
238594,
253610,
},
["Gyrocoptère taxi"] = {
238596,
},
["Bond 01"] = {
238597,
238638,
},
["Bond 02"] = {
238599,
},
["Pouls lent"] = {
238600,
},
["Accroché"] = {
238603,
},
["Salutation de Vethir"] = {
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
["Aller au Marteau gangrené"] = {
238611,
},
["First Kill Credit"] = {
238612,
},
["Second Kill Credit"] = {
238613,
},
["Saignement périodique"] = {
238614,
238615,
},
["Accueil de loup-faucon"] = {
238625,
},
["Malédiction des vers"] = {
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
["Festivités nocturnes"] = {
238633,
238635,
},
["Cosmetic Drogbar Fist Blocker"] = {
238634,
},
["Cosmetic Nature Cast (Instant)"] = {
238636,
},
["Butin IAQ"] = {
238640,
},
["Ping de Ryanna"] = {
238644,
},
["Esprit sauvage"] = {
238658,
328520,
},
["Balayage sauvage"] = {
238660,
401366,
1237889,
},
["Apparition sauvage"] = {
238664,
238665,
238670,
238671,
},
["Évasion de Tugar"] = {
238667,
},
["Fel Arcane Beam (Cosmetic)"] = {
238672,
},
["Vents sauvages"] = {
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
["Satire étouffante"] = {
238678,
},
["Bataille finale"] = {
238684,
},
["Lance de vengeance"] = {
238690,
238691,
},
["Placer des explosifs"] = {
238699,
},
["Invocation d'Anduin"] = {
238700,
242028,
242160,
},
["Thisalee est proche"] = {
238702,
239119,
239202,
},
["Transformation de ver enfoui"] = {
238703,
},
["Ensemble : armure du gladiateur cataclysmique en tisse-gangrène"] = {
238704,
},
["Ensemble : armure du gladiateur cataclysmique en satin"] = {
238706,
},
["Ensemble : armure du gladiateur cataclysmique en soie"] = {
238708,
},
["Ensemble : armure du gladiateur cataclysmique en cuir"] = {
238710,
},
["Ensemble : armure du gladiateur cataclysmique en peau de dragon"] = {
238712,
},
["Ensemble : Cotte d'anneaux du gladiateur cataclysmique"] = {
238714,
},
["Ensemble : armure du gladiateur cataclysmique en mailles annelées"] = {
238716,
},
["Ensemble : armure du gladiateur cataclysmique en écailles"] = {
238718,
},
["Ensemble : armure du gladiateur cataclysmique en plaques d'effroi"] = {
238720,
},
["Ensemble : armure de plaques du gladiateur cataclysmique"] = {
238722,
},
["Ensemble : armure du gladiateur cataclysmique d'élite en tisse-gangrène"] = {
238724,
},
["Ensemble : armure du gladiateur cataclysmique d'élite en satin"] = {
238726,
},
["Ensemble : armure du gladiateur cataclysmique d'élite en soie"] = {
238728,
},
["Ensemble : armure du gladiateur cataclysmique d'élite en cuir"] = {
238730,
},
["Ensemble : armure du gladiateur cataclysmique d'élite en peau de dragon"] = {
238732,
},
["Ensemble : Cotte d'anneaux du gladiateur cataclysmique d'élite"] = {
238734,
},
["Ensemble : armure du gladiateur cataclysmique d'élite en mailles annelées"] = {
238736,
},
["Ensemble : armure du gladiateur cataclysmique d'élite en écailles"] = {
238738,
},
["Ensemble : armure du gladiateur cataclysmique d'élite en plaques d'effroi"] = {
238740,
},
["Ensemble : armure de plaques du gladiateur cataclysmique d'élite"] = {
238742,
},
["Ensemble : armure du gladiateur sans pitié en tisse-gangrène"] = {
238744,
},
["Ensemble : armure du gladiateur sans pitié en satin"] = {
238746,
},
["Ensemble : armure du gladiateur sans pitié en soie"] = {
238748,
},
["Ensemble : armure du gladiateur sans pitié en cuir"] = {
238750,
},
["Ensemble : armure du gladiateur sans pitié en peau de dragon"] = {
238752,
},
["Ensemble : Cotte d'anneaux du gladiateur sans pitié"] = {
238754,
},
["Ensemble : armure du gladiateur sans pitié en mailles annelées"] = {
238756,
},
["Ensemble : armure du gladiateur sans pitié en écailles"] = {
238758,
},
["Ensemble : armure du gladiateur sans pitié en plaques d'effroi"] = {
238760,
},
["Ensemble : armure de plaques du gladiateur sans pitié"] = {
238762,
},
["Ensemble : armure du gladiateur sans pitié d'élite en tisse-gangrène"] = {
238764,
},
["Ensemble : armure du gladiateur sans pitié d'élite en satin"] = {
238766,
},
["Ensemble : armure du gladiateur sans pitié d'élite en soie"] = {
238768,
},
["Ensemble : armure du gladiateur sans pitié d'élite en cuir"] = {
238770,
},
["Ensemble : armure du gladiateur sans pitié d'élite en peau de dragon"] = {
238772,
},
["Ensemble : cotte d'anneaux du gladiateur sans pitié d'élite"] = {
238774,
},
["Ensemble : armure du gladiateur sans pitié d'élite en mailles annelées"] = {
238776,
},
["Ensemble : armure du gladiateur sans pitié d'élite en écailles"] = {
238778,
},
["Ensemble : armure du gladiateur sans pitié d'élite en plaques d'effroi"] = {
238780,
},
["Ensemble : armure de plaques du gladiateur sans pitié d'élite"] = {
238782,
},
["Ensemble : armure du gladiateur vicieux en tisse-gangrène"] = {
238784,
},
["Ensemble : armure du gladiateur vicieux en satin"] = {
238786,
},
["Ensemble : armure du gladiateur vicieux en soie"] = {
238788,
},
["Ensemble : armure du gladiateur vicieux en cuir"] = {
238790,
},
["Ensemble : armure du gladiateur vicieux en peau de dragon"] = {
238792,
},
["Ensemble : cotte d'anneaux du gladiateur vicieux"] = {
238794,
},
["Ensemble : armure du gladiateur vicieux en mailles annelées"] = {
238796,
},
["Ensemble : armure du gladiateur vicieux en écailles"] = {
238798,
},
["Ensemble : armure du gladiateur vicieux en plaques d'effroi"] = {
238800,
},
["Ensemble : armure de plaques du gladiateur vicieux"] = {
238802,
},
["Ensemble : armure du gladiateur assoiffé de sang en tisse-gangrène"] = {
238804,
},
["Ensemble : armure du gladiateur assoiffé de sang en satin"] = {
238806,
},
["Ensemble : armure du gladiateur assoiffé de sang en soie"] = {
238808,
},
["Ensemble : armure du gladiateur assoiffé de sang en cuir"] = {
238810,
},
["Ensemble : armure du gladiateur assoiffé de sang en peau de dragon"] = {
238812,
},
["Ensemble : cotte d'anneaux du gladiateur assoiffé de sang"] = {
238814,
},
["Ensemble : armure du gladiateur assoiffé de sang en mailles annelées"] = {
238816,
},
["Ensemble : armure du gladiateur assoiffé de sang en écailles"] = {
238818,
},
["Ensemble : armure du gladiateur assoiffé de sang en plaques d'effroi"] = {
238820,
},
["Ensemble : armure de plaques du gladiateur assoiffé de sang"] = {
238822,
},
["Ensemble : armure du gladiateur courroucé en tisse-gangrène"] = {
238824,
},
["Ensemble : armure du gladiateur courroucé en satin"] = {
238826,
},
["Ensemble : armure du gladiateur courroucé en soie"] = {
238828,
},
["Ensemble : armure du gladiateur courroucé en cuir"] = {
238830,
},
["Ensemble : armure du gladiateur courroucé en peau de dragon"] = {
238832,
},
["Ensemble : cotte d'anneaux du gladiateur courroucé"] = {
238834,
},
["Ensemble : armure du gladiateur courroucé en mailles annelées"] = {
238836,
},
["Ensemble : armure du gladiateur courroucé en écailles"] = {
238838,
},
["Ensemble : armure du gladiateur courroucé en plaques d'effroi"] = {
238840,
},
["Ensemble : armure de plaques du gladiateur courroucé"] = {
238842,
},
["Ensemble : armure du gladiateur implacable en tisse-gangrène"] = {
238844,
},
["Ensemble : armure du gladiateur implacable en satin"] = {
238846,
},
["Ensemble : armure du gladiateur implacable en soie"] = {
238848,
},
["Ensemble : armure du gladiateur implacable en cuir"] = {
238850,
},
["Ensemble : armure du gladiateur implacable en peau de dragon"] = {
238852,
},
["Ensemble : cotte d'anneaux du gladiateur implacable"] = {
238854,
},
["Ensemble : armure du gladiateur implacable en mailles annelées"] = {
238856,
},
["Ensemble : armure du gladiateur implacable en écailles"] = {
238858,
},
["Ensemble : armure du gladiateur implacable en plaques d'effroi"] = {
238860,
},
["Ensemble : armure de plaques du gladiateur implacable"] = {
238862,
},
["Ensemble : armure du gladiateur furieux en tisse-gangrène"] = {
238864,
},
["Ensemble : armure du gladiateur furieux en satin"] = {
238866,
},
["Ensemble : armure du gladiateur furieux en soie"] = {
238868,
},
["Ensemble : armure du gladiateur furieux en cuir"] = {
238870,
},
["Ensemble : armure du gladiateur furieux en peau de dragon"] = {
238872,
},
["Ensemble : cotte d'anneaux du gladiateur furieux"] = {
238874,
},
["Ensemble : armure du gladiateur furieux en mailles annelées"] = {
238876,
},
["Ensemble : armure du gladiateur furieux en écailles"] = {
238878,
},
["Ensemble : armure du gladiateur furieux en plaques d'effroi"] = {
238880,
},
["Ensemble : armure de plaques du gladiateur furieux"] = {
238882,
},
["Ensemble : armure du gladiateur fatal en tisse-gangrène"] = {
238884,
},
["Ensemble : armure du gladiateur fatal en satin"] = {
238886,
},
["Ensemble : armure du gladiateur fatal en soie"] = {
238888,
},
["Ensemble : armure du gladiateur fatal en cuir"] = {
238890,
},
["Ensemble : armure du gladiateur fatal en peau de dragon"] = {
238892,
},
["Ensemble : cotte d'anneaux du gladiateur fatal"] = {
238894,
},
["Ensemble : armure du gladiateur fatal en mailles annelées"] = {
238896,
},
["Ensemble : armure du gladiateur fatal en écailles"] = {
238898,
},
["Ensemble : armure du gladiateur fatal en plaques d'effroi"] = {
238900,
},
["Ensemble : armure de plaques du gladiateur fatal"] = {
238902,
},
["Ensemble : armure du gladiateur haineux en tisse-gangrène"] = {
238904,
},
["Ensemble : armure du gladiateur haineux en satin"] = {
238906,
},
["Ensemble : armure du gladiateur haineux en soie"] = {
238908,
},
["Ensemble : armure du gladiateur haineux en cuir"] = {
238910,
},
["Ensemble : armure du gladiateur haineux en peau de dragon"] = {
238912,
},
["Ensemble : cotte d'anneaux du gladiateur haineux"] = {
238914,
},
["Ensemble : armure du gladiateur haineux en mailles annelées"] = {
238916,
},
["Ensemble : armure du gladiateur haineux en écailles"] = {
238918,
},
["Ensemble : armure du gladiateur haineux en plaques d'effroi"] = {
238920,
},
["Ensemble : armure de plaques du gladiateur haineux"] = {
238922,
},
["Ensemble : armure du gladiateur sauvage en tisse-gangrène"] = {
238924,
},
["Ensemble : armure du gladiateur sauvage en satin"] = {
238926,
},
["Ensemble : armure du gladiateur sauvage en soie"] = {
238928,
},
["Ensemble : armure du gladiateur sauvage en cuir"] = {
238930,
},
["Ensemble : armure du gladiateur sauvage en peau de dragon"] = {
238932,
},
["Ensemble : cotte d'anneaux du gladiateur sauvage"] = {
238934,
},
["Ensemble : armure du gladiateur sauvage en mailles annelées"] = {
238936,
},
["Ensemble : armure du gladiateur sauvage en écailles"] = {
238938,
},
["Ensemble : armure du gladiateur sauvage en plaques d'effroi"] = {
238940,
},
["Ensemble : armure de plaques du gladiateur sauvage"] = {
238942,
},
["Ensemble : armure du gladiateur brutal en tisse-gangrène"] = {
238944,
},
["Ensemble : armure du gladiateur brutal en satin"] = {
238945,
},
["Ensemble : armure du gladiateur brutal en soie"] = {
238946,
},
["Ensemble : armure du gladiateur brutal en cuir"] = {
238947,
},
["Ensemble : armure du gladiateur brutal en peau de dragon"] = {
238948,
},
["Ensemble : cotte d'anneaux du gladiateur brutal"] = {
238949,
},
["Ensemble : armure du gladiateur brutal en mailles annelées"] = {
238950,
},
["Ensemble : armure du gladiateur brutal en écailles"] = {
238951,
},
["Ensemble : armure du gladiateur brutal en plaques d'effroi"] = {
238952,
},
["Ensemble : armure du gladiateur vengeur en tisse-gangrène"] = {
238954,
},
["Ensemble : armure du gladiateur vengeur en satin"] = {
238955,
},
["Ensemble : armure du gladiateur vengeur en soie"] = {
238956,
},
["Ensemble : armure du gladiateur vengeur en cuir"] = {
238957,
},
["Ensemble : armure du gladiateur vengeur en peau de dragon"] = {
238958,
},
["Ensemble : cotte d'anneaux du gladiateur vengeur"] = {
238959,
},
["Ensemble : armure du gladiateur vengeur en mailles annelées"] = {
238960,
},
["Ensemble : armure du gladiateur vengeur en écailles"] = {
238961,
},
["Ensemble : armure du gladiateur vengeur en plaques d'effroi"] = {
238962,
},
["Ensemble : armure de plaques du gladiateur vengeur"] = {
238963,
},
["Ensemble : armure du gladiateur impitoyable en tisse-gangrène"] = {
238964,
},
["Ensemble : armure du gladiateur impitoyable en satin"] = {
238965,
},
["Ensemble : armure du gladiateur impitoyable en soie"] = {
238966,
},
["Ensemble : armure du gladiateur impitoyable en cuir"] = {
238967,
},
["Ensemble : armure du gladiateur impitoyable en peau de dragon"] = {
238968,
},
["Ensemble : cotte d'anneaux du gladiateur impitoyable"] = {
238969,
},
["Ensemble : armure du gladiateur impitoyable en mailles annelées"] = {
238970,
},
["Ensemble : armure du gladiateur impitoyable en écailles"] = {
238971,
},
["Ensemble : armure du gladiateur impitoyable en plaques d'effroi"] = {
238972,
},
["Ensemble : armure de plaques du gladiateur impitoyable"] = {
238973,
},
["Ensemble : armure de gladiateur en tisse-gangrène"] = {
238974,
},
["Ensemble : armure de gladiateur en satin"] = {
238975,
},
["Ensemble : armure de gladiateur en soie"] = {
238976,
},
["Ensemble : armure de gladiateur en cuir"] = {
238977,
},
["Ensemble : armure de gladiateur en peau de dragon"] = {
238978,
},
["Ensemble : cotte d'anneaux de gladiateur"] = {
238979,
},
["Ensemble : armure de gladiateur en mailles annelées"] = {
238980,
},
["Ensemble : armure de gladiateur en écailles"] = {
238981,
},
["Ensemble : armure de gladiateur en plaques d'effroi"] = {
238982,
},
["Ensemble : armure de plaques de gladiateur"] = {
238983,
},
["Poches poussiéreuses"] = {
238986,
},
["Players In Instance Check"] = {
238987,
},
["Indompté"] = {
238989,
},
["Épines barbelées"] = {
238990,
238991,
},
["Rage vrykule"] = {
238992,
},
["Effet de mort"] = {
238993,
},
["Gangrefeu flétrissant"] = {
238994,
},
["Priest Hover Test"] = {
238997,
},
["Biologie des arcanes"] = {
239000,
},
["Physique"] = {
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
["Invocation de l'aigle de guerre du Tauren captif"] = {
239009,
},
["8.0 Prototype - Despawn Ecology Controller"] = {
239011,
},
["RShwayder Test 01"] = {
239012,
},
["Exossature sancteforge"] = {
239013,
250830,
251486,
251487,
254808,
},
["Pâleur spirituelle"] = {
239016,
239978,
},
["Destruction du vaisseau de la Légion"] = {
239017,
241543,
241682,
},
["Guardian Cosmetics"] = {
239018,
},
["Ping de Thisalee - Donneuse de quête"] = {
239019,
239127,
},
["Lance dans le dos"] = {
239020,
},
["Attention !"] = {
239023,
279177,
338151,
},
["Illidan Cosmetic Combat"] = {
239024,
243271,
},
["Arsenal : armes du gladiateur"] = {
239038,
},
["Arsenal : armes du gladiateur impitoyable"] = {
239039,
},
["Arsenal : armes du gladiateur vengeur"] = {
239040,
},
["Arsenal : armes du gladiateur brutal"] = {
239041,
},
["Accord du Déclin"] = {
239042,
242583,
242584,
242586,
243096,
},
["Arsenal : armes du gladiateur sauvage"] = {
239043,
},
["Offrande à Aviana disposée"] = {
239044,
},
["Conversation d'intro - Lasan - étape 0"] = {
239045,
},
["Conversation - Mayla - étape 2 - demande d'assistant"] = {
239046,
},
["Krolusk d’obsidienne"] = {
239049,
},
["Aura : paré pour le portail"] = {
239051,
},
["Appel d'araignée"] = {
239052,
239053,
},
["Stomp - Credit"] = {
239055,
},
["Écheveau gangrené"] = {
239056,
363299,
363301,
},
["Garde funeste - embuscade de convoi LT"] = {
239059,
},
["Vapeurs gangrenées invisibles"] = {
239060,
},
["Quête « Loup solitaire » acceptée"] = {
239061,
},
["Conversation - Lasan et Mayla - étape 5 - escorte"] = {
239066,
},
["Explosion de fragment"] = {
239068,
239069,
239071,
248801,
},
["Conversation - Lasan, Mayla et commandant - étape 9 - élimination"] = {
239073,
},
["Conduit de l'ombre"] = {
239084,
239085,
},
["Kill Credit: Spotter Location"] = {
239087,
},
["Chapeau géant"] = {
239090,
},
["Conversation - Lasan et Mayla - étape 6 - consultation des ordres"] = {
239091,
},
["_JKL - Async"] = {
239092,
},
["Lancer de tome des Arcanes"] = {
239101,
239113,
240429,
242836,
242837,
},
["Apparition de création spontanée"] = {
239105,
},
["Tuer le boss démon"] = {
239108,
},
["Apparition d'oblitération spontanée"] = {
239111,
},
["Highmountain Assault - Conversation"] = {
239115,
},
["Conversation - Lasan - étape 10 - fuite"] = {
239116,
},
["Suivi de quête - chasse au trésor"] = {
239121,
},
["_JKL - Async Test"] = {
239122,
},
["Appel de portail"] = {
239123,
},
["Conversation - Arax'ath TH"] = {
239124,
},
["Return Trigger"] = {
239125,
},
["Appel de Goldrinn"] = {
239126,
},
["Aller à Mur-Céleste"] = {
239128,
},
["_JKL - Async Setup"] = {
239133,
},
["Conversation - Lasan - étape 6 - départ"] = {
239134,
},
["Éruption tourmentée"] = {
239135,
239136,
239144,
},
["Essence gangrenée"] = {
239137,
},
["Amélioration d'essence gangrenée"] = {
239138,
239139,
239140,
239141,
},
["Livre de l'hiver éternel"] = {
239145,
239156,
242838,
},
["Lancer de tome de Givre"] = {
239146,
240380,
240384,
242839,
},
["Retour de Thisalee au sanctuaire"] = {
239148,
239241,
},
["Fragmentation spontanée"] = {
239153,
239158,
239159,
241697,
241728,
},
["Écrasement gravitationnel"] = {
239154,
239155,
},
["Dissolution de gangrène - fin"] = {
239160,
1242968,
},
["Livre du Silence éternel"] = {
239161,
239162,
240556,
242840,
},
["Lancer de tome de silence"] = {
239163,
240554,
242841,
},
["Choisir livre"] = {
239165,
},
["Quête « L'avancée de la nature » acceptée"] = {
239170,
},
["Gangrefusion"] = {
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
["Cosmetic Fire Patch Visual"] = {
239182,
},
["Découdre"] = {
239184,
239186,
},
["Teinture"] = {
239185,
},
["Polissage"] = {
239188,
258630,
},
["Désassemblage"] = {
239190,
239194,
303378,
304000,
},
["Fabrication de marteaux"] = {
239191,
239192,
239193,
},
["Huilage"] = {
239196,
468258,
},
["Ténèbres rémanentes"] = {
239212,
420588,
442577,
442580,
442581,
457056,
457273,
1280075,
},
["Gangrecombustion"] = {
239213,
},
["Regard aveuglant"] = {
239215,
239217,
239232,
},
["Téléportation vers la grotte super secrète"] = {
239218,
},
["Téléportation depuis la grotte super secrète"] = {
239219,
},
["Protection de Tonneraan"] = {
239222,
},
["Prise d'otage"] = {
239225,
},
["Create Shipment - Troop - Warrior - Strike Force"] = {
239228,
},
["Build Troop - Warrior - Strike Force"] = {
239229,
},
["Voler en lieu sûr"] = {
239231,
},
["Destruction focalisée"] = {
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
["Amélioration d'armure"] = {
239242,
239245,
239246,
239247,
239248,
},
["Platform Jump - North > East"] = {
239252,
},
["Orbe en flammes"] = {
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
["Feu de la lune"] = {
239264,
},
["Tempête de venin"] = {
239265,
239266,
239268,
239269,
1309418,
},
["Détonation enflammée"] = {
239267,
394558,
394619,
},
["Aqualyse"] = {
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
["Gangrefeu d'effroi"] = {
239275,
},
["Torrent rugissant"] = {
239277,
239279,
},
["Toiles visqueuses"] = {
239278,
239281,
},
["Lancer de globe"] = {
239284,
239286,
},
["Fils ardents"] = {
239288,
},
["Kill Credit: Fire"] = {
239289,
},
["Transformation de Karla"] = {
239299,
},
["Retour auprès d'Aqualyse"] = {
239300,
},
["Téléportation : chapeau d'Akazamzarak"] = {
239303,
},
["Coup aspergeant"] = {
239310,
},
["Quête « En route pour le bosquet » acceptée"] = {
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
["Captation d'âme du cor de Helya"] = {
239328,
},
["Déflagration d'enfer"] = {
239330,
},
["Filtre anti-corruption"] = {
239331,
},
["Bannissement des cauchemars"] = {
239334,
},
["Ice Lance"] = {
239335,
},
["Présence purificatrice"] = {
239336,
},
["Invocation de champion"] = {
239341,
239346,
},
["Invocation de Daglop"] = {
239342,
},
["Démon sur l'épaule"] = {
239343,
239353,
},
["Fuite d'Infazzar"] = {
239345,
},
["Énergie gangrenée bizarre"] = {
239351,
},
["Shoulder Demon - Clean-Up"] = {
239354,
},
["Conversation d'intro joueur"] = {
239355,
},
["Pitance de champion"] = {
239356,
},
["Portail d'invocation"] = {
239357,
},
["Poussée d'angoisse"] = {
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
["Stromaté délicieux"] = {
239362,
239369,
239375,
239388,
239393,
239403,
},
["Hippogriffe spectral rapide"] = {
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
["Sort d'Ombre d'Elune"] = {
239372,
},
["Create Shipment - Troop - Shaman - Earthen Ring Protectors"] = {
239373,
},
["Build Troop - Shaman - Earthen Ring Protectors"] = {
239374,
},
["Create Shipment - Troop - Warlock - Felguard Demons"] = {
239376,
},
["Build Troop - Warlock - Felguard Demons"] = {
239377,
},
["Lié par l'éclat ancien"] = {
239380,
239437,
},
["Lâcher le seau"] = {
239389,
239410,
},
["Éclat de lien ancien"] = {
239390,
},
["Amélioration de 20%"] = {
239395,
},
["Amélioration de réduction de 10%"] = {
239396,
},
["Le ciel m'appartient - introduction"] = {
239400,
},
["Pointes de culpabilité"] = {
239401,
},
["Vortex cinglant"] = {
239402,
239405,
239406,
240919,
240920,
240922,
242482,
},
["Houle de soins"] = {
239404,
239455,
239456,
239909,
},
["Explosion d'âmes"] = {
239409,
},
["Celumbra, la dichotomie nocturne"] = {
239412,
},
["Refuge éternel de la sentinelle"] = {
239413,
241331,
241846,
},
["Perchoir de vigilance"] = {
239414,
241332,
242066,
},
["Courage perpétuel de Rethu"] = {
239415,
241330,
242597,
242599,
242601,
},
["Thunderaan Kill Credit"] = {
239416,
},
["Vents noirs"] = {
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
["Requin de l'effroi"] = {
239423,
239424,
239430,
239434,
239435,
239436,
},
["Choc anéantissant"] = {
239439,
251921,
},
["Cosmetic - Giant Demonic Circle"] = {
239440,
},
["Portail vers Achérus"] = {
239443,
239445,
},
["Son de portail"] = {
239449,
},
["Orage de givre"] = {
239450,
239595,
239640,
239641,
239896,
},
["Vent glaçant"] = {
239451,
239452,
239527,
},
["Vents apaisants"] = {
239457,
261525,
},
["Détruire le seau"] = {
239463,
},
["Hide Player Scene"] = {
239464,
278009,
285779,
},
["Impression indéfinissable"] = {
239465,
},
["Invocation d'un guide de vision"] = {
239466,
},
["Sandstorm Cyclone - Random"] = {
239467,
},
["Aura de langue"] = {
239470,
},
["Rohash Kill Credit"] = {
239472,
},
["Libérer votre esprit"] = {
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
["Spectral de glace"] = {
239481,
},
["Saisie de caméra"] = {
239483,
},
["Apparition d'Illidan"] = {
239484,
},
["Départ d'Illidan"] = {
239485,
},
["Éruption chaotique"] = {
239486,
241004,
241005,
245017,
413585,
413767,
413768,
413769,
413776,
413777,
413781,
},
["Loup en train de manger"] = {
239490,
257295,
},
["Scenario Quest Available"] = {
239493,
},
["Croc pestiféré"] = {
239504,
},
["Feindre la mort permanent (brûlé, gangrené)"] = {
239512,
241337,
},
["Lethecus Kill Credit"] = {
239516,
},
["Reaction Aura"] = {
239517,
},
["Conversation - Dragon de bronze"] = {
239518,
},
["Send Event - Distressed NPC"] = {
239521,
},
["Chapeau d'Akazamzarak"] = {
239526,
},
["General Trigger 1 to Jarod"] = {
239542,
},
["Appel d'infernal"] = {
239546,
414748,
},
["Appel de marcheur du Vide"] = {
239547,
},
["Ingrédients préparés"] = {
239550,
},
["Visuel de chaos contrôlé"] = {
239551,
239552,
239553,
},
["Dragon rouge - Conversation 2"] = {
239555,
},
["Monture de chevalier de la mort - Scénario 1"] = {
239557,
},
["Flaque de geyser gangrené"] = {
239562,
},
["Clairvoyance démoniaque"] = {
239564,
},
["Monture de chevalier de la mort - Fin du scénario 1"] = {
239571,
},
["Rencontre avec Thisalee"] = {
239572,
},
["Globe d'énergie gangrenée"] = {
239574,
},
["Conversation de Thal'kiel"] = {
239576,
},
["Bloqueur"] = {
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
["Invocation d'un œil omnivoyant"] = {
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
["Essence rachetée"] = {
239638,
239757,
},
["Bosses - Energy Regen"] = {
239643,
},
["Trésors gangrenés"] = {
239645,
},
["Chasseur épique"] = {
239647,
},
["Forces de l'ordre"] = {
239648,
},
["Frappe tellurique"] = {
239654,
239655,
239657,
},
["Méphistroth vaincu"] = {
239658,
},
["Send Demonology Warlock Mephistroth Defeated Event"] = {
239659,
},
["Invocation de Totem-Sinistre"] = {
239662,
239664,
239678,
239679,
239680,
},
["Détonation spirituelle"] = {
239666,
256899,
1294062,
},
["Malédiction embrasée"] = {
239667,
239670,
},
["Appeler la meute"] = {
239669,
239671,
},
["Explosion de feu follet"] = {
239672,
},
["Drôles de prises"] = {
239673,
},
["Conversation d'ambiance parieur"] = {
239682,
239683,
239684,
239685,
239686,
},
["Jeter le sac"] = {
239690,
},
["Campement de la Légion infiltré"] = {
239691,
239692,
},
["Bouffée de vie"] = {
239694,
239768,
239771,
},
["Protège-âme"] = {
239697,
},
["Les ailes de la liberté"] = {
239737,
239738,
},
["Marque sombre"] = {
239739,
239742,
239819,
239824,
239825,
239828,
240127,
240398,
256915,
341900,
341903,
},
["Déflagration de Nihil"] = {
239746,
},
["Kil'jaeden vaincu"] = {
239747,
239763,
},
["Send Demonology - Kil'jaeden Defeated Event"] = {
239748,
},
["Déferlante d'énergie gangrenée"] = {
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
["Réaction - hache"] = {
239758,
},
["Send Blood DK - Kil'jaeden Defeated Event"] = {
239764,
},
["Char de guerre qiraji bleu"] = {
239766,
},
["Char de guerre qiraji rouge"] = {
239767,
},
["Char de guerre qiraji violet"] = {
239769,
},
["Char de guerre qiraji noir"] = {
239770,
},
["Soigne-mer kvaldir"] = {
239777,
},
["Ne pas lancer Bouffée de vie"] = {
239779,
},
["Traquenard de gangrène"] = {
239780,
239783,
},
["Déflagration d'essence"] = {
239781,
},
["Large balayage"] = {
239782,
},
["Trash Add - Summon Cosmetic"] = {
239784,
},
["Obélisque démoniaque"] = {
239785,
239852,
},
["Animation impie"] = {
239786,
},
["Zéphyrs de régénération"] = {
239787,
},
["Putréfaction d'os instable"] = {
239790,
},
["Cosmetic - Bird in Mouth"] = {
239799,
},
["Canalisation de lance-orbe"] = {
239800,
},
["Carry Bag"] = {
239803,
},
["Ping d'autel"] = {
239805,
},
["Cage aux âmes protectrice"] = {
239808,
},
["Dissipé"] = {
239809,
},
["Machin terrestre de Therazane"] = {
239815,
239831,
239832,
},
["Bec purulent"] = {
239817,
},
["Monture de chevalier de la mort - Scénario 2"] = {
239820,
},
["Déflagration runique désacralisée"] = {
239821,
239836,
},
["Capturé"] = {
239823,
269824,
273341,
283602,
299731,
300960,
316734,
356130,
},
["Ailes de gangroptère en lambeaux"] = {
239826,
245779,
246465,
},
["Plein la tronche !"] = {
239827,
239830,
},
["Dévorer l'essence"] = {
239833,
239843,
251340,
253102,
253103,
},
["Intro"] = {
239847,
1226841,
1281808,
1281978,
},
["L'amour d'une mère"] = {
239859,
239860,
239863,
},
["Sphère fulminante"] = {
239871,
},
["Annulation de Houle de soins"] = {
239881,
},
["Bénédiction de Tonneraan"] = {
239882,
},
["Rayon de givre et de gangrène"] = {
239883,
},
["Arcane Channeling"] = {
239886,
239888,
},
["Rayon d'air et de gangrène"] = {
239892,
},
["Rayon de feu et de gangrène"] = {
239893,
},
["Saut hozen"] = {
239897,
242670,
},
["Aura infernale"] = {
239898,
},
["Breuvage bondissant"] = {
239899,
},
["Invocation d'un Mort-vivant sauvage"] = {
239900,
239901,
},
["Intro Beam"] = {
239903,
239904,
},
["Bâton de saut hozen"] = {
239905,
242065,
},
["Grenades de breuvage des tempêtes"] = {
239906,
},
["Lame ruisselante"] = {
239907,
239915,
},
["Tribune du glacier"] = {
239911,
},
["Scène de transition"] = {
239912,
261031,
265351,
315716,
316231,
},
["Aura du traqueur central"] = {
239913,
239914,
},
["Pillage de cache de langue-de-wyrm dissimulée"] = {
239916,
},
["Protocole de confinement gangrené"] = {
239917,
239925,
239985,
239986,
},
["7.2 Broken Shore - Buildings - Mage Tower - Unlock Kill Credit"] = {
239922,
},
["Annuler l'aura de Trempé"] = {
239926,
},
["Annulation de l'aura d'intro (droite)"] = {
239929,
},
["Gangregriffes"] = {
239931,
239932,
245509,
},
["Sanctuaire antique"] = {
239933,
},
["Robustesse antique"] = {
239934,
},
["Sagesse antique"] = {
239936,
},
["Vents antiques"] = {
239937,
},
["Annulation de l'aura d'intro (gauche)"] = {
239938,
},
["Brûlure corruptrice"] = {
239940,
},
["Chrono de traque de ver enfoui"] = {
239942,
},
["Bocal d'araignées"] = {
239943,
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
["Cyclone de Tonneraan"] = {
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
["Renforcement de gangrebreuvage"] = {
239959,
},
["Dissolution de Serre-de-Lune"] = {
239960,
},
["7.2 Broken Shore - Buildings - Nether Disruptor - Unlock Kill Credit and Play Scene"] = {
239961,
},
["Play Scene - Nether Disruptor Unlocked"] = {
239962,
},
["Effort de guerre"] = {
239966,
},
["Sceller son destin"] = {
239967,
},
["Destin favorable"] = {
239968,
},
["Raz-de-Néant"] = {
239969,
258515,
258583,
},
["Temps de recharge de campagne"] = {
239972,
},
["Téléportation vers la halte de la Délivrance"] = {
239973,
244591,
},
["Secrets draconiques : accepter la conversation"] = {
239979,
},
["Conversation - Tous les dragons abattus"] = {
239980,
},
["DEBUG - Output PvP Template"] = {
239984,
},
["Codex Read  Kill Credit"] = {
239987,
},
["Appel d'un wyrm de givre"] = {
239989,
},
["Invocation de monture : Aleifir"] = {
239994,
},
["Invocation de monture : Hrafsir"] = {
239996,
},
["Invocation de monture : Erilar"] = {
239997,
},
["Rune mystique"] = {
239998,
240000,
},
["Conversation - Lecture du codex"] = {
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
["Peur de jeune gangroptère"] = {
240008,
},
["Hurlement de l'Au-delà"] = {
240009,
},
["Broken Shore - Cosmetic - Army of the Dead - 2 - Periodic Effect"] = {
240011,
},
["Bouclier de Xéritas"] = {
240016,
},
["7.2 Broken Shore - Buildings - Activation Buff - Manager"] = {
240022,
},
["Invocation de Magatha"] = {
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
["Counterspell"] = {
240029,
},
["Magatha est proche"] = {
240030,
},
["Play Scene - Azsuna  Legion Ship"] = {
240031,
},
["Multi-Shot"] = {
240038,
},
["Insigne du Déclin"] = {
240039,
},
["7.2 PVP Weekly Quest - Bonus Roll Loot - Arena (2v2)"] = {
240041,
},
["7.2 PVP Weekly Quest - Bonus Roll Prompt - Arena (2v2)"] = {
240042,
},
["Courant tellurique"] = {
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
["Trait tellurique"] = {
240050,
},
["7.2 PVP Weekly Quest - Bonus Roll Loot - Arena (10v10)"] = {
240051,
},
["7.2 PVP Weekly Quest - Bonus Roll Prompt - Arena (10v10)"] = {
240052,
},
["Flagellant fulminant"] = {
240054,
},
["Allumer la lumière dorée"] = {
240055,
},
["Sécrétion succulente"] = {
240061,
240063,
240065,
},
["Loque"] = {
240064,
},
["Verrouillage de Déferlante d'ombre"] = {
240067,
},
["Trigger Self and Summons 1"] = {
240068,
},
["Trigger Self and Summons 2"] = {
240069,
},
["Trigger Self and Summons 3"] = {
240070,
},
["De bonne réputation"] = {
240072,
},
["Ice Barrier"] = {
240074,
},
["Tir ajusté"] = {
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
["Utiliser le métier à tisser régalien"] = {
240092,
},
["La pierre du destin"] = {
240093,
240142,
},
["Création de tissétoile et d'étoffe d'ombre"] = {
240094,
241430,
},
["Malédiction incendiaire"] = {
240100,
},
["Lassitude"] = {
240102,
},
["Visions de chaos"] = {
240103,
240104,
},
["Salve de peste"] = {
240110,
240115,
369135,
369158,
},
["Play Scene - Highmountain Legion Ship"] = {
240118,
},
["Lancer de gangrebombe"] = {
240119,
},
["Renvoi de champion"] = {
240122,
},
["Portail de domination"] = {
240123,
},
["Réaction antéenne"] = {
240124,
},
["Sujet rejoint le groupe"] = {
240128,
},
["Marque d'ombre"] = {
240131,
},
["Hypothermia"] = {
240132,
},
["Rejeter à l'eau"] = {
240138,
241501,
241504,
241515,
241516,
241517,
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
["Réglage"] = {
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
["Entrer dans le scénario du rivage Brisé"] = {
240156,
},
["Smite"] = {
240159,
},
["Holy Fire"] = {
240160,
},
["Transfert sans interruption vers le scénario du rivage Brisé"] = {
240161,
240189,
},
["Préparation au transfert vers le scénario du rivage Brisé"] = {
240162,
},
["Flash Heal"] = {
240163,
},
["Renew"] = {
240164,
},
["Guérison des blessures"] = {
240165,
325222,
342600,
372247,
},
["Purify"] = {
240166,
},
["Prayer of Healing"] = {
240167,
},
["Trigger Self and Summons 10"] = {
240174,
},
["Voile noir"] = {
240183,
340685,
340687,
341719,
341720,
},
["Colossus Smash"] = {
240184,
},
["Surcharge de la pierre du destin"] = {
240185,
},
["Trigger Self and Summons 11"] = {
240187,
},
["Intimidating Shout"] = {
240190,
},
["Grâce d'Élune"] = {
240192,
241002,
241204,
},
["Execute"] = {
240193,
},
["Invocation d'un épandeur de corruption"] = {
240194,
240195,
},
["Hamstring"] = {
240196,
},
["Disengage"] = {
240197,
},
["Pummel"] = {
240198,
},
["Invocation d'un esprit gangre-lié"] = {
240201,
},
["Bladestorm"] = {
240203,
240204,
},
["Volée gangrenée"] = {
240205,
240206,
240208,
251408,
},
["Aura de réaction"] = {
240207,
},
["Chevaucher Daumyr"] = {
240211,
},
["Flammes du Chaos"] = {
240213,
},
["Squelch Fel Reaver Warning Sound"] = {
240214,
},
["Loa Visual - Gold"] = {
240215,
},
["Création d'une peau ancienne touchée par les feux follets"] = {
240220,
},
["Drôles de prises (CACHE)"] = {
240223,
},
["Utiliser le logis de Hrul"] = {
240234,
},
["Rage aveuglante"] = {
240236,
},
["Play Scene: Village Intro"] = {
240239,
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
["Transformation : dragon rouge"] = {
240244,
},
["Aegwynn's Ward Visual"] = {
240255,
249136,
249161,
},
["Capturer la chouette"] = {
240257,
},
["Conversation - sanctum infiltré"] = {
240260,
},
["Cosmetic Water Entrance"] = {
240261,
},
["Invocation de succube gangrenée"] = {
240263,
},
["Invocation de succube d'ombre"] = {
240266,
},
["Iceburg Scene Kill Credit"] = {
240267,
},
["Orbe de la tentatrice gangrenée"] = {
240268,
},
["Grimoire de la succube d’ombre"] = {
240271,
240272,
},
["Résolution apocalyptique"] = {
240277,
244152,
253300,
},
["Esprit capturé du père des chouettes"] = {
240284,
},
["Transport du mort"] = {
240286,
},
["Kill Credit - Ancient Pylon"] = {
240287,
250216,
},
["Capturer la chouette - réponse"] = {
240290,
},
["Tornheim 03 - mise à jour"] = {
240296,
},
["Portail de domination supérieur"] = {
240297,
},
["Invocation de Than'otalion"] = {
240298,
},
["Portail de tempête de feu"] = {
240299,
},
["Portail de tempête de feu supérieur"] = {
240300,
},
["Invocation de Skulguloth"] = {
240301,
},
["Portail de carnage"] = {
240302,
},
["Portail de carnage supérieur"] = {
240303,
},
["Invocation du général Xillious"] = {
240304,
},
["Portail de bête de guerre"] = {
240305,
},
["Portail de bête de guerre supérieur"] = {
240306,
},
["Invocation d'An'thyna"] = {
240307,
},
["Portail d'ingénierie"] = {
240308,
},
["Portail d'ingénierie supérieur"] = {
240309,
},
["Invocation d'un oblitérateur gangrené"] = {
240310,
},
["Portail de tourment"] = {
240311,
},
["Portail de tourment supérieur"] = {
240312,
},
["Invocation d'Illisthyndria"] = {
240313,
},
["Raid : fin de Gul'dan"] = {
240316,
},
["Affaiblissement de l'âme"] = {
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
["Massacre draconique"] = {
240318,
},
["Coup de poignard gangrené"] = {
240323,
},
["Ensemble : harnois de bataille de la Main d'argent"] = {
240328,
},
["Apparition d'anomalie titanesque"] = {
240330,
240351,
},
["General Trigger 4 to Self"] = {
240334,
},
["Tuer toutes les brutes nagas supplémentaires"] = {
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
["Ping de contrôleur d'œufs mythiques"] = {
240343,
},
["Upper Area Trigger"] = {
240344,
},
["Eclosion d'œuf mythique rouge"] = {
240345,
},
["Envoler"] = {
240346,
242654,
347576,
420197,
},
["Warn Players of Hatching Eggs"] = {
240347,
},
["Création du marteau des héros oubliés"] = {
240353,
},
["Kill Credit - Shield Power Crystal"] = {
240355,
},
["Eclosion d'un têtard murloc mythique rouge"] = {
240360,
},
["Apparition de crabe"] = {
240362,
},
["Kill Legionfall Cosmetic"] = {
240371,
240373,
},
["Donner l'eau bénite"] = {
240372,
},
["Apparition de vision bouleversante"] = {
240374,
},
["Cauchemars coalescents"] = {
240375,
},
["Haut fait accompli"] = {
240382,
355284,
1277752,
},
["Aura d'utilisation de la pierre du firmament"] = {
240383,
},
["Arne's Test Pet Summon"] = {
240385,
},
["Création d'écaille de gardien primordiale"] = {
240386,
},
["Aura d'utilisation de Celea"] = {
240387,
},
["Learn Arne's Test Pet"] = {
240388,
},
["Transfert entrant"] = {
240389,
241767,
246888,
246896,
247214,
248891,
},
["Corne vrykule"] = {
240391,
},
["Cosmetic - Vision Orb State"] = {
240392,
},
["Escort Trigger 01"] = {
240399,
},
["Noyau pourri"] = {
240400,
240401,
240403,
240404,
},
["Etincellement"] = {
240402,
245987,
},
["Generic Retrigger"] = {
240405,
},
["Escort Trigger 02"] = {
240409,
},
["Création d'épaulières"] = {
240416,
242863,
252893,
254637,
254638,
254639,
254773,
},
["Création d'anneau"] = {
240418,
242862,
243301,
252883,
254781,
},
["AI Gulch"] = {
240424,
},
["Point d'impact de la balise"] = {
240425,
},
["Pierre d'âme de Tehd"] = {
240426,
},
["Arrivée de l'armée de la lumière"] = {
240434,
},
["Plateau de fruits de mer"] = {
240435,
},
["Invocation d'une monstruosité"] = {
240439,
242942,
242944,
243107,
},
["Warn Players of Incoming Murloc Adds"] = {
240440,
},
["Magni Cosmetic"] = {
240441,
240442,
},
["Explosifs"] = {
240444,
243110,
243175,
243180,
341671,
},
["Éclair d'eau profanée"] = {
240451,
},
["Prêt à s'envoler pour le vaisseau de la Légion"] = {
240452,
240610,
},
["Tonneau saumâtre"] = {
240453,
240454,
},
["Gangre-brasier"] = {
240458,
},
["Gémissement hanteur"] = {
240460,
},
["Visuel d’amélioration berserk"] = {
240461,
},
["Visuel d’amélioration de vitesse"] = {
240462,
},
["Visuel d’amélioration nourriture"] = {
240463,
},
["Vomi de diablotin"] = {
240468,
},
["Apprendre escale : Vindicaar"] = {
240469,
},
["Œuf-splosif"] = {
240472,
240473,
240490,
240519,
243660,
},
["Flight Path: Exodar -> Broken Village"] = {
240474,
},
["Boule d'eau"] = {
240478,
},
["Obliger l'invocateur à utiliser le véhicule"] = {
240481,
},
["Emprunter le toboggan aquatique"] = {
240482,
},
["Identification d'objet légendaire"] = {
240485,
240487,
},
["Cosmetic - Archimonde Fel Orb State"] = {
240486,
},
["Toboggan aquatique"] = {
240488,
},
["Ping Passing Villagers"] = {
240492,
},
["Ping Passing Villagers - 2"] = {
240493,
},
["Consommation de la corruption"] = {
240495,
},
["Retour à l'envoyeur"] = {
240496,
240499,
1270067,
1270068,
},
["Extraire l'énergie"] = {
240497,
250497,
252042,
},
["Gelée des grottes poisseuse"] = {
240498,
},
["Ping Passing Villagers - 3"] = {
240500,
},
["Placer une bombe"] = {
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
["Caisse pleine d'espoir"] = {
240507,
240520,
},
["Identifier un objet légendaire"] = {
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
["Lune croissante"] = {
240526,
},
["Bingo !"] = {
240527,
240530,
240531,
240535,
240536,
240537,
240538,
},
["Lune décroissante"] = {
240528,
},
["Rayon de clair de lune"] = {
240529,
240532,
},
["Méga rayon"] = {
240533,
},
["Générique - Apparition d'alpha (70%)"] = {
240534,
},
["Mrrgrlrgr agressif"] = {
240540,
},
["Bombes de mana obtenues"] = {
240541,
},
["Exterminateurs : marque du chasseur"] = {
240542,
},
["Explosion du méga rayon"] = {
240544,
},
["Bulle de Velen"] = {
240545,
},
["Kill Credit: \"Whispers of a Frightened World\""] = {
240546,
},
["Agitation sauvage"] = {
240547,
240635,
256882,
256884,
259165,
388535,
388552,
449298,
449321,
449451,
},
["Whispers of a Frightened World Push"] = {
240549,
},
["Magni Sholazar Conversation"] = {
240552,
},
["Aura de pieds pour Ely"] = {
240553,
},
["North Barrens 4.x - DGK - Quest Caravan \"Crossroads Caravan Pickup\" - Hold Rifle (ELM)"] = {
240565,
},
["Concussive Shot"] = {
240566,
},
["Kill Command"] = {
240567,
240568,
},
["Counter Shot"] = {
240569,
},
["Call Pet"] = {
240570,
},
["Freezing Trap"] = {
240571,
240572,
240574,
},
["Ruée du serpent"] = {
240580,
240592,
},
["Rapporter les jetons"] = {
240590,
240730,
240731,
240732,
240733,
240734,
320244,
},
["Ilyssia des Eaux"] = {
240593,
},
["Ban-Lu Intro"] = {
240596,
},
["Étreinte des marées"] = {
240599,
240604,
},
["Unstable Portal State Visual"] = {
240600,
},
["Téléportation dans le monastère des Pandashan"] = {
240602,
},
["Téléportation vers le vaisseau de commandement du milieu"] = {
240603,
},
["Perturbation de portail de Néant"] = {
240605,
},
["Conversation: Player Arrives in Stormwind Throne Room"] = {
240612,
},
["Activation des pylônes"] = {
240614,
},
["Pieds en colère"] = {
240621,
},
["Matrice contaminée"] = {
240623,
240631,
240675,
240746,
240748,
240758,
240760,
},
["Expulsion de la colère"] = {
240624,
},
["Bénédiction de Rezan"] = {
240625,
271726,
},
["Globule"] = {
240626,
},
["Piétinement de brute"] = {
240627,
},
["Cri de brute"] = {
240632,
},
["Pluie de corruption"] = {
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
["L'ombre du Sentinax"] = {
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
["Epingle (rayon de 20 m)"] = {
240649,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 08"] = {
240650,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 09"] = {
240651,
},
["Expulsion de la colère - Petits projectiles"] = {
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
["Prendre les bombes"] = {
240664,
412247,
},
["Expulsion de la colère - Grands projectiles"] = {
240665,
},
["Expulsion de la colère - Invocation de sha"] = {
240666,
},
["Annuler les cumuls de Pieds en colère"] = {
240667,
},
["Invocation de combattant du Déclin"] = {
240668,
},
["Ping invocateur"] = {
240669,
249282,
},
["Akule Ruissecorne"] = {
240677,
},
["Diablotus"] = {
240678,
},
["Gardienne Raynae"] = {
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
["Empreinte 1"] = {
240684,
},
["7.2 Broken Shore - Buildings - Enable Command Center Buff for Player"] = {
240685,
},
["7.2 Broken Shore - Buildings - Enable Nether Disruptor Buff for Player"] = {
240686,
},
["Piège d'Aegwynn"] = {
240690,
240700,
240704,
240705,
240822,
240825,
},
["Empreinte 2"] = {
240691,
},
["Empreinte 4"] = {
240693,
},
["Empreinte 3"] = {
240694,
},
["Communion avec l'eau"] = {
240695,
},
["Flammes maudites"] = {
240696,
240702,
240703,
240799,
},
["Oiseau invoqué - Conversation de Khadgar"] = {
240699,
},
["Teleporter Activation Sequence"] = {
240708,
},
["Grigri de Remugle"] = {
240713,
},
["Plastron du prédestiné"] = {
240716,
},
["Gants du prédestiné"] = {
240717,
},
["Heaume du prédestiné"] = {
240718,
},
["Jambières du prédestiné"] = {
240719,
},
["Epaulières du prédestiné"] = {
240720,
},
["Cape du prédestiné"] = {
240721,
},
["Avertissement de l'arrivée de Murlocs"] = {
240724,
},
["Immunité contre Explosion aqueuse"] = {
240726,
},
["Totem de fureur tectonique de Norgabbon"] = {
240729,
},
["Bombe de métamorphose"] = {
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
["Main d'Arax'ath"] = {
240736,
240750,
240751,
240752,
240753,
},
["Dissipation finale de Méphistroth"] = {
240738,
},
["Fureur tectonique"] = {
240739,
240740,
240755,
},
["Explosion du moteur d'âmes"] = {
240741,
},
["Bête de somme"] = {
240743,
297181,
},
["Conversation d'intro étape 3 de donjon"] = {
240747,
},
["Conversation de fin étape de Maiev de donjon"] = {
240749,
},
["Kill Eredar"] = {
240762,
},
["Graine de Xoroth"] = {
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
["Magie dissonante"] = {
240766,
},
["Volée de coups sacrée"] = {
240768,
},
["Warn Fixated Player"] = {
240771,
246440,
},
["Exterminateurs : dynamiser"] = {
240772,
},
["Plant FeederBotanist RP"] = {
240773,
240779,
240787,
},
["Exterminateurs : annulation de dynamiser"] = {
240775,
241791,
},
["pattymack - test - Hunter - Aimed Shot"] = {
240776,
},
["xxOLD -Beast of Burden"] = {
240778,
},
["Final de maître Bu"] = {
240783,
240785,
},
["Immunité contre Assaut impétueux"] = {
240792,
255483,
},
["Ban Fu, petite de Ban Lu"] = {
240794,
},
["Quête d'assaut lancée"] = {
240795,
},
["Citadel -> Nexus Teleport"] = {
240796,
},
["Nexus -> Citadel Teleport"] = {
240797,
},
["Flotteur enchanté"] = {
240800,
},
["Tête de démon"] = {
240801,
},
["Totem flottant"] = {
240802,
},
["Heaume en bois sculpté"] = {
240803,
},
["Reproduction de gondole"] = {
240804,
},
["Phase 5 - Arrivée d'Illidan"] = {
240805,
},
["Visage de la forêt"] = {
240806,
},
["Phase 2 - Sécuriser la plage"] = {
240807,
},
["Phase 3 - S'emparer de la halte de la Délivrance"] = {
240808,
},
["Phase 3 - Début du boss"] = {
240809,
},
["Phase 4 - Début"] = {
240810,
},
["Phase 4 - Arrivée de Maiev/Velen"] = {
240811,
},
["Phase 4 - Arganoth 1"] = {
240812,
},
["Phase 4 - Arganoth 2"] = {
240813,
},
["Phase 4 - Arganoth 50%"] = {
240814,
},
["Phase 4 - Mort d'Arganoth"] = {
240815,
},
["Phase 4 - Début du combat d'Arganoth"] = {
240816,
},
["Phase 6 - Porte"] = {
240817,
},
["Exterminateurs : invocation"] = {
240818,
241820,
241825,
249047,
},
["Phase 7 - Intro de bombe des Arcanes"] = {
240820,
},
["Prévention"] = {
240821,
},
["Phase 7 - Arrivée du corbeau"] = {
240826,
},
["Marteau d'Odyn"] = {
240828,
240861,
},
["Phase 8 - Début de Méphistroth"] = {
240833,
},
["Phase 8 - Préparatifs"] = {
240835,
},
["Phase 3 - Mort du boss"] = {
240838,
},
["Phase 3 - Fin"] = {
240841,
},
["Flammes cinglantes"] = {
240842,
},
["Ping de marchand troll"] = {
240844,
},
["Voir le marchand troll"] = {
240845,
},
["Mur de la destinée"] = {
240846,
240847,
240848,
240849,
241298,
241299,
241300,
241301,
},
["Éclaboussures"] = {
240850,
},
["Zone de destruction du Sentinax"] = {
240852,
240865,
},
["Maître Bu"] = {
240853,
},
["Augmentation du niveau d'objet"] = {
240855,
240857,
240858,
},
["Applicateur de fléau"] = {
240856,
240863,
},
["Wyrmtongue  RP"] = {
240859,
},
["Création d'amélioration d'armure"] = {
240860,
},
["JdR - Livre - Diablotin"] = {
240864,
240892,
240905,
},
["Décoction infecte"] = {
240868,
240869,
252925,
},
["Transition du port de Hurlevent à Boralus"] = {
240872,
240873,
240876,
240881,
269767,
293939,
293941,
},
["Catalyseur volatil"] = {
240880,
240883,
},
["Fracas de Lumière"] = {
240890,
240893,
240925,
241000,
},
["Neige de maître Bu"] = {
240896,
},
["Réveille-toi !"] = {
240897,
},
["Exterminateurs : charges"] = {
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
["Conversation de Jakra’zet"] = {
240902,
},
["Exterminateurs : augmentation des charges"] = {
240904,
},
["Ouverture de la faille"] = {
240906,
329461,
329462,
329463,
329464,
333020,
345031,
348402,
416882,
1291333,
1291424,
},
["Brume gangrenée"] = {
240907,
},
["Déflagration d'armageddon"] = {
240908,
},
["Grêle d'armageddon"] = {
240911,
240912,
240915,
240916,
},
["Monture monstre fantôme lunaire"] = {
240917,
},
["Monture monstre fantôme ombreux"] = {
240918,
},
["Croissance gangrenée"] = {
240924,
240926,
240927,
},
["Quête Les traces de Ban Lu acceptée"] = {
240929,
240930,
240931,
},
["Phase de mort - Tour de Xylem"] = {
240932,
},
["Taillade ardente"] = {
240935,
},
["Cosmetic - Velen Phase Transition"] = {
240938,
},
["Master Bu Intro Kill Credit"] = {
240940,
},
["Révélation des esprits"] = {
240941,
},
["Cinématique finale de moine"] = {
240942,
},
["Donjon - Étape 3 - Conversation de fin"] = {
240949,
},
["Cobra Shot"] = {
240950,
},
["Suppression de Carapace durcie"] = {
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
["Start Event"] = {
240961,
},
["Téléportation après trajet en bateau"] = {
240964,
},
["Ecume gangrenée"] = {
240965,
240966,
},
["Electroportation"] = {
240967,
240969,
},
["Aura de bouclier"] = {
240968,
},
["Kill Self and Ping Shield"] = {
240975,
},
["Honorabilité"] = {
240979,
},
["Rênes renforcées"] = {
240985,
241540,
},
["Champions valeureux"] = {
240986,
},
["Préparation adéquate"] = {
240987,
},
["Téléportation : Cathédrale de la Nuit éternelle"] = {
240988,
},
["Lourdement amélioré"] = {
240989,
},
["Téléportation : Tombe de Sargeras"] = {
240991,
},
["Téléportation : Harjatan l'Écraseur"] = {
240992,
},
["Téléportation : maîtresse Sassz'ine"] = {
240993,
},
["Téléportation : Sœurs de la Lune"] = {
240994,
},
["Téléportation : L'Hôte désolé"] = {
240995,
},
["Téléportation : inquisition démoniaque"] = {
240996,
},
["Téléportation : Damoiselle de vigilance"] = {
240997,
},
["Téléportation : Avatar déchu"] = {
240998,
},
["Téléportation : Kil'jaeden"] = {
240999,
},
["Dissipation initiale de Domatrax"] = {
241001,
},
["Libération de sha"] = {
241003,
241061,
},
["Imprégner"] = {
241007,
319481,
320467,
323924,
344528,
387618,
387619,
},
["Vérificateur des limites"] = {
241012,
},
["Legion 7.3 Patch Quest Launch"] = {
241013,
246048,
},
["Déluge de l'Ombre"] = {
241014,
241015,
243389,
243390,
253235,
253236,
},
["Invocation de Tauren crin-de-rive"] = {
241016,
241017,
},
["Robustesse de la Lame d'ébène"] = {
241018,
},
["Transformation en Naga"] = {
241022,
},
["Lancer l'évènement"] = {
241025,
},
["Holy Precast Base"] = {
241026,
},
["Désolation de la Lune"] = {
241027,
241028,
241032,
},
["Acclamations pour le manège - Arrêt"] = {
241035,
},
["Déflagration lunaire"] = {
241043,
},
["Détonation toroïdale"] = {
241044,
},
["Récupération du tambour"] = {
241046,
},
["Férocité de la Lame d'ébène"] = {
241047,
},
["Ruse de la Lame d'ébène"] = {
241050,
},
["Barrage stellaire"] = {
241057,
241058,
241059,
241060,
},
["Libération de sha - Invocation de sha"] = {
241063,
},
["Golden retriever"] = {
241072,
},
["Orbe de vol de Velen"] = {
241078,
},
["Apparition des abîmes"] = {
241081,
},
["Disque de vol de Khadgar"] = {
241084,
},
["Gangretourment"] = {
241087,
},
["Vol d'Illidan"] = {
241089,
},
["Férocité illidari"] = {
241090,
},
["Durabilité illidari"] = {
241091,
},
["Frappe de la lune"] = {
241097,
241104,
241105,
241155,
273901,
},
["Radiance du Cercle cénarien"] = {
241099,
},
["Férocité du Cercle cénarien"] = {
241100,
},
["Robustesse du Cercle cénarien"] = {
241101,
},
["Grâce du Cercle cénarien"] = {
241102,
},
["VO de transition de l'avatar"] = {
241103,
},
["Croc gangrené"] = {
241106,
},
["Harpon de perforation"] = {
241108,
241116,
271893,
},
["Lien du Sentier invisible"] = {
241110,
},
["Cosmetic Facing Channel"] = {
241112,
},
["Acuité du Sentier invisible"] = {
241114,
},
["Férocité du Sentier invisible"] = {
241115,
},
["Invocation d'écho"] = {
241119,
},
["Intensité de la Tirisgarde"] = {
241121,
},
["Instabilité de la Tirisgarde"] = {
241124,
},
["Froideur de la Tirisgarde"] = {
241125,
},
["Portail vers Haut-Roc"] = {
241129,
},
["Endurance du temple Brisé"] = {
241131,
},
["Brumes du temple Brisé"] = {
241134,
},
["Férocité du temple Brisé"] = {
241136,
},
["Portail vers Val'sharah"] = {
241139,
},
["Portail vers Tornheim"] = {
241140,
},
["Monstre écho"] = {
241141,
},
["Portail vers Suramar"] = {
241142,
259125,
1234254,
},
["Lumière de la Main d'argent"] = {
241145,
},
["Rempart de la Main d'argent"] = {
241146,
},
["Férocité de la Main d'argent"] = {
241147,
},
["Volonté du Conclave"] = {
241148,
},
["Lumière du Conclave"] = {
241149,
},
["Ténèbres du Conclave"] = {
241150,
},
["Silence des Sans-Couronne"] = {
241152,
},
["Bravade des Sans-Couronne"] = {
241153,
},
["Ténèbres des Sans-Couronne"] = {
241154,
},
["Destruction ombreuse"] = {
241168,
241169,
416040,
416048,
416056,
424065,
424076,
426763,
426936,
429260,
1238909,
},
["Bombe lunaire"] = {
241170,
241171,
241172,
},
["Enchaînement ombreux"] = {
241173,
},
["Bond astral"] = {
241174,
},
["Blessure astrale"] = {
241175,
},
["Gros enchaînement"] = {
241179,
303453,
},
["Poigne du roi des abîmes"] = {
241185,
241194,
},
["Masquer l'élue de la Lumière"] = {
241188,
},
["Zone gangrenée"] = {
241190,
241191,
},
["Chaîne d'éclairs gangrenés"] = {
241198,
},
["Audience avec le roi"] = {
241199,
273061,
},
["Pouvoir du Cercle terrestre"] = {
241202,
},
["Puissance du Cercle terrestre"] = {
241203,
},
["Écho du Cercle terrestre"] = {
241205,
},
["Grâce d'Elune"] = {
241206,
},
["Prison d'âme"] = {
241207,
241208,
},
["Transformation de Daumyr"] = {
241209,
},
["Conversation d'intro pré-final"] = {
241210,
},
["Appel de la Horde"] = {
241211,
284196,
449407,
},
["Tir astral"] = {
241213,
},
["Orbe statique"] = {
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
["Zone statique"] = {
241220,
},
["Déflagration gangrenée surpuissante"] = {
241233,
241242,
241244,
241250,
241255,
241256,
},
["Tir assombrissant"] = {
241234,
},
["Appel au foyer"] = {
241236,
},
["Marquer la quête du chien dans le fief"] = {
241239,
},
["Mgarglgargl"] = {
241240,
},
["Essaims de la Moisson noire"] = {
241252,
},
["Flammes de la Moisson noire"] = {
241253,
},
["Peur givreprise"] = {
241254,
241258,
},
["Dégradation de la Moisson noire"] = {
241257,
},
["Brume persistante"] = {
241259,
241261,
},
["Bonus d'enrôlement"] = {
241260,
},
["Bourrasque électrique"] = {
241263,
241265,
241285,
384622,
384626,
384634,
384642,
384647,
},
["Armes des Valarjar"] = {
241264,
},
["Rally Visual"] = {
241266,
},
["Fureur des Valarjar"] = {
241269,
},
["Protection des Valarjar"] = {
241270,
},
["Pleurs des damnés"] = {
241275,
363179,
},
["Champion : le grand Akazamzarak"] = {
241277,
},
["Scission de l'âme"] = {
241280,
},
["Flaque de brume"] = {
241281,
241286,
},
["Réduire Akazamzarak au silence"] = {
241282,
241493,
},
["Ne plus réduire Akazamzarak au silence"] = {
241283,
},
["Flaques de brume"] = {
241289,
},
["Goutte gangrenée"] = {
241294,
},
["Défi de Naxxramas"] = {
241296,
},
["Imprévu"] = {
241302,
241303,
247966,
},
["Lancer d'éclair"] = {
241306,
241312,
},
["Déferlante d'âmes"] = {
241310,
},
["Salve de chaînes d'esprit"] = {
241311,
},
["Signe du premier"] = {
241318,
},
["Phaser Daumyr"] = {
241319,
},
["Luis' Test Spell"] = {
241322,
},
["Enchaînement simulé"] = {
241323,
},
["Cosmetic Mini Lightning Storm"] = {
241327,
},
["Exterminators: Searchlight Visual"] = {
241328,
},
["Exterminators: Area Trigger Aura"] = {
241333,
},
["Dichotomie nocturne"] = {
241334,
242600,
},
["Exterminateurs : avertissement"] = {
241338,
},
["Déflagration purifiante"] = {
241345,
},
["Complainte assourdissante"] = {
241347,
241348,
},
["Suivi de quête"] = {
241349,
262290,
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
345776,
345777,
345778,
345779,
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
435105,
473042,
1221476,
1281070,
},
["Supprimer le suivi de quête"] = {
241350,
},
["Cover Spell - Kill Credit"] = {
241352,
},
["Malédiction d'épuisement de masse"] = {
241354,
},
["Téléportation d'Asrea"] = {
241356,
},
["Bug de fin de la rencontre"] = {
241357,
},
["Grand Fin-ale Achievement Aura"] = {
241361,
},
["Hammer Placed VO"] = {
241365,
241366,
},
["Frappe angoissante"] = {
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
["Barrière luminescente"] = {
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
["De la vie à la mort"] = {
241389,
241391,
1258906,
},
["Rocher de scories"] = {
241390,
},
["Frozen"] = {
241392,
},
["Stalactite swirly visual"] = {
241395,
},
["Sentinax Portal Visual"] = {
241397,
},
["Laser du Sentinax"] = {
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
["Apparition de démon"] = {
241409,
251298,
},
["Rage d'ancien"] = {
241415,
241416,
},
["Sentinax Portal Dissolve In"] = {
241418,
},
["Sentinax Portal Dissolve In: Boss"] = {
241419,
},
["Bourbabysse"] = {
241420,
},
["7.2 Broken Shore - Buildings - Command Center - Buff - Follower Token - Tracking Quest"] = {
241421,
},
["Lance ardente"] = {
241422,
},
["Pierre-des-Marées de Golganneth"] = {
241423,
},
["Kill all Active Murlocs"] = {
241425,
},
["Nether Disruptor Dissolve In"] = {
241426,
},
["Bénédiction de la Terre-Mère"] = {
241427,
241428,
},
["Phase 02 : Les hordes ardentes"] = {
241435,
},
["Frappe d'onde sonore"] = {
241436,
},
["Phase 01 : La marche de la gangregarde"] = {
241437,
},
["Velen Escort 1"] = {
241443,
},
["Feindre la mort permanent (gelé)"] = {
241444,
},
["Don d'Eyir"] = {
241450,
241451,
},
["En route pour Argus !"] = {
241454,
243785,
},
["Unstable Nether Portal Activated"] = {
241467,
},
["Matrice de reconstitution"] = {
241468,
241469,
359343,
},
["Rocher de gangrefeu"] = {
241473,
241475,
241477,
241502,
241523,
243570,
},
["Profonde fissure"] = {
241474,
},
["Élémentaire de vapeur"] = {
241478,
},
["Invocation d'un élémentaire de vapeur"] = {
241480,
},
["Jaillissement de vapeur"] = {
241481,
241485,
},
["7.2 Broken Shore - Buildings - Activation Buff - Nether Disruptor - Seal Your Fate - Day 2 - Trackin"] = {
241482,
},
["Retour à Achérus"] = {
241483,
},
["Override Energy Bar Color"] = {
241486,
245029,
245753,
},
["Lancement de l'épreuve du style"] = {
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
["Drain du Néant"] = {
241495,
},
["Projectiles de gangrefeu"] = {
241497,
241498,
241503,
241506,
241507,
241508,
253912,
253914,
},
["Brèche de Gangrorage"] = {
241499,
241500,
},
["Fragment adhérent"] = {
241505,
241510,
},
["Déploiement de la matrice de reconstitution"] = {
241512,
},
["Pas ANNEAUdin"] = {
241519,
},
["Frenzy Check"] = {
241520,
},
["Reformation éprouvante"] = {
241521,
},
["Crystal Spike Check"] = {
241522,
},
["Angoisse explosive"] = {
241524,
},
["Objective Complete: Lady Katherine's Court"] = {
241525,
},
["Téléportation à Tol Dagor"] = {
241526,
},
["Arsenal : armes du gladiateur cataclysmique"] = {
241527,
},
["Arsenal : armes du gladiateur fatal"] = {
241528,
},
["Arsenal : armes du gladiateur furieux"] = {
241529,
},
["Arsenal : armes du gladiateur haineux"] = {
241530,
},
["Arsenal : armes du gladiateur implacable"] = {
241531,
},
["Arsenal : armes du gladiateur sans pitié"] = {
241532,
},
["Arsenal : armes du gladiateur vicieux"] = {
241533,
},
["Arsenal : armes du gladiateur courroucé"] = {
241534,
},
["Le ciel m'appartient"] = {
241539,
241541,
},
["Totem de Norgabbon"] = {
241542,
241553,
},
["Flèche du Vide"] = {
241544,
243388,
253232,
306756,
306758,
306861,
},
["Holy Dissolve Out"] = {
241547,
245626,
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
["Absorption du savoir antique"] = {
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
["Détection de projecteur"] = {
241572,
},
["Fonts spirituels"] = {
241576,
241577,
},
["Summon Wave 1"] = {
241578,
},
["Réinitialisation du défi"] = {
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
["Défi terminé"] = {
241586,
363360,
363361,
363362,
363363,
363364,
363365,
363367,
363368,
363369,
363370,
363371,
363372,
},
["Pieds de plomb"] = {
241595,
},
["Uninteractible Check"] = {
241596,
},
["Mur d'ombre"] = {
241598,
241937,
},
["Sickly Fixate"] = {
241600,
},
["Ping Cultist"] = {
241601,
241602,
},
["Emission putride"] = {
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
["Présence incendiaire"] = {
241607,
241609,
251800,
251801,
251802,
406879,
406885,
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
["Mort en marche"] = {
241622,
},
["Caustique énergie"] = {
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
["Eaux denses"] = {
241637,
},
["Jaillissement capacitant"] = {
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
["Invocation de balise"] = {
241647,
248612,
},
["Soul Portal Spawn"] = {
241648,
},
["Vortex du rêve"] = {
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
["Glyphe de succube d'ombre"] = {
241658,
},
["Portail vers le sanctum d'Alturus"] = {
241659,
},
["Portail vers Karazhan"] = {
241660,
},
["Couvée de Sénégos"] = {
241670,
241684,
},
["Eaux éclaboussantes"] = {
241680,
},
["Alturus Credit"] = {
241692,
},
["Protection de la cour"] = {
241695,
241699,
},
["Lancement de l'évènement"] = {
241696,
},
["Purge arcanique"] = {
241700,
},
["Ame d'ombre"] = {
241701,
241718,
},
["Ame d'ombre déstabilisée"] = {
241702,
242074,
},
["_JKL - Search Test word1word2"] = {
241707,
},
["Champ de colère"] = {
241709,
},
["Pierre d'eau"] = {
241710,
},
["Retour d'information de l'Arcane"] = {
241711,
},
["Spontaneous Fragmentation Fixate"] = {
241713,
241727,
},
["Tri-Disc of Frost - Cosmetic"] = {
241715,
},
["Fureur de Jormog"] = {
241719,
},
["Regard aveugle d'Illidan"] = {
241721,
},
["PTR Flying Cheat"] = {
241726,
},
["Ame ravagée"] = {
241729,
},
["Conversation - Lasan et Mayla - étape 5 - escorte 2e partie"] = {
241730,
},
["Heroic Trigger Mistress Speaking to Naga"] = {
241736,
},
["Malédiction de Gul'dan"] = {
241742,
},
["Harjatan Introduction Conversation"] = {
241744,
},
["Trigger Mistress Speaking on Harjatan Death"] = {
241745,
},
["Dresanoth se cache"] = {
241747,
241777,
},
["Chouette sélénaile"] = {
241754,
},
["Holy Fade In (Spawn)"] = {
241756,
},
["Exterminator Brute Spawn"] = {
241757,
},
["Trajet aérien du rivage Brisé"] = {
241761,
},
["Orbe de jade"] = {
241762,
241765,
241770,
241771,
},
["Vision maudite"] = {
241768,
279058,
},
["Hurlement lugubre"] = {
241772,
},
["Crocs touchés par la corruption"] = {
241778,
},
["Lance valkyra"] = {
241779,
241783,
241800,
241802,
},
["Exterminateurs"] = {
241781,
241821,
241826,
},
["Cosmetic - Nightmare State"] = {
241782,
245004,
},
["Salve de traits de l'ombre"] = {
241784,
241808,
242056,
243171,
243712,
249463,
249464,
},
["Invocation d'Alleria"] = {
241786,
242718,
},
["Post Gauntlet RP"] = {
241789,
},
["Ruée opiniâtre"] = {
241792,
241793,
},
["Ping Clones"] = {
241805,
312135,
},
["[DNT] Nazmir Trail Beacon Visual"] = {
241806,
},
["Invocation de faille du Vide"] = {
241812,
},
["Esprit du loup-faucon"] = {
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
["Ombre asphyxiante"] = {
241822,
},
["Console Scene Active"] = {
241823,
},
["Soutien de Talanji"] = {
241824,
241827,
242590,
},
["Piétinement broyant"] = {
241828,
},
["Escorte de Talanji"] = {
241830,
241832,
257091,
},
["Robe d'avant concours"] = {
241834,
},
["Lumière stellaire de Celumbra"] = {
241835,
},
["Ombre de Celumbra"] = {
241836,
},
["Bouffée d'impuretés"] = {
241837,
241838,
243777,
},
["Valkyra Aspirant Spawn"] = {
241839,
},
["Mains en l'air"] = {
241841,
},
["Sur scène"] = {
241844,
243100,
243530,
},
["Protocole de sédation du rêve"] = {
241845,
},
["Valkyra"] = {
241847,
},
["Téléportation vers la gauche de la scène"] = {
241848,
},
["Valkyra Aspirant Leave"] = {
241850,
},
["Téléportation vers la droite de la scène"] = {
241865,
},
["Vote"] = {
241866,
1246718,
},
["Rossée osseuse"] = {
241867,
},
["Vote : concurrent A"] = {
241868,
},
["Vote : concurrent B"] = {
241870,
},
["Sabot de fer"] = {
241882,
241883,
258801,
},
["Murmure du Vide"] = {
241884,
},
["Votez !"] = {
241886,
},
["Cor chaotique"] = {
241890,
},
["Étalon du chaos"] = {
241891,
},
["Summon Burrowed Worm"] = {
241893,
},
["Chaman crin-de-rive"] = {
241895,
},
["Démonstration de force"] = {
241898,
241899,
241906,
241908,
311890,
339818,
339825,
385842,
385843,
},
["Invocation d'une âme d'ombre"] = {
241901,
},
["Shadowsoul Warning Visual"] = {
241905,
},
["Mephistroth Dissolve Out"] = {
241909,
243384,
},
["Œil du Kirin Tor"] = {
241910,
241911,
},
["Cercle de sélection : gauche"] = {
241912,
},
["Cercle de sélection : droit"] = {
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
["Étreinte amère"] = {
241924,
},
["Jormog Self Stun"] = {
241925,
},
["Owen Test Aura"] = {
241926,
},
["Gardienne"] = {
241927,
241929,
241930,
},
["Battle for Azsuna Complete"] = {
241938,
},
["Injection d'œufs"] = {
241939,
241940,
},
["Jaillissement de rejetons"] = {
241941,
241944,
},
["Pouls rapide"] = {
241942,
},
["Os-transis"] = {
241943,
},
["Engineer -> Shivan"] = {
241948,
},
["Shivan -> Engineer"] = {
241949,
},
["Géant réveillé !"] = {
241957,
},
["Arcane Visual"] = {
241967,
275470,
275472,
275475,
},
["Utilise le simulateur d'invasion démoniaque"] = {
241968,
},
["Anti-gravité"] = {
241971,
},
["Gangrecanon"] = {
241974,
241975,
241977,
},
["Compétiteur - Nettoyage"] = {
241976,
},
["En avant toutes"] = {
241978,
},
["Torche de crémation"] = {
241992,
250353,
},
["Disque de monte"] = {
241993,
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
["Inspecter"] = {
242005,
242370,
242852,
244342,
258116,
395870,
396032,
410189,
412632,
440479,
1268821,
1269199,
1298252,
},
["Explosion de chi éternel"] = {
242007,
242011,
},
["Item - Death Knight T20 Blood 4P Bonus"] = {
242009,
},
["Gardien de la tombe"] = {
242010,
},
["Kill Phase - Outcast"] = {
242020,
243155,
},
["Nova de givre-ombre"] = {
242021,
242023,
},
["Transformation en œuf de grincheux"] = {
242027,
},
["Transformation en œuf de gnangnan"] = {
242030,
},
["Transformation en œuf de maladif"] = {
242031,
},
["Invocation d'un reflet ténébreux : éruptif"] = {
242032,
},
["Bave caustique"] = {
242033,
256362,
276945,
276946,
294552,
294553,
308932,
316533,
},
["Epuisement d'âme"] = {
242037,
},
["Regard de roche"] = {
242038,
242042,
},
["Aura d'œuf de grincheux"] = {
242039,
},
["Aura d'œuf de gnangnan"] = {
242040,
},
["Aura d'œuf de maladif"] = {
242041,
},
["Credit - Jarl Velbrand"] = {
242045,
},
["Fils de Skum"] = {
242047,
},
["Player Taxi"] = {
242053,
},
["Rune renforcée"] = {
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
["Regard du Chaos"] = {
242069,
242077,
309817,
309821,
309826,
},
["Forme d'esprit de la chouette"] = {
242070,
242072,
242105,
242110,
},
["Diablotins !"] = {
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
["Concurrent de gauche"] = {
242086,
},
["Concurrent de droite"] = {
242087,
},
["Laser State"] = {
242089,
},
["Téléportation au centre de la scène"] = {
242091,
},
["Égide - Repli de sûreté"] = {
242097,
},
["Scenario End"] = {
242101,
},
["Trait de feu funeste"] = {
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
["Titre"] = {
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
["Prendre la pierre du redresseur de torts"] = {
242143,
},
["Legion Ship Visual"] = {
242144,
242333,
},
["Première place"] = {
242146,
},
["Deuxième place"] = {
242147,
},
["Troisième place"] = {
242148,
},
["Lot de consolation"] = {
242149,
},
["_JKL - Movement Test - Watcher"] = {
242150,
},
["Jaillissement caustique"] = {
242153,
242156,
242157,
242161,
242162,
1318849,
1318850,
1318851,
},
["Parenté hybride"] = {
242155,
},
["Daglop pilotant un véhicule"] = {
242163,
},
["Spawn Ambush"] = {
242169,
},
["Expéditions du rivage Brisé"] = {
242180,
},
["Balayage de Lumière"] = {
242185,
250340,
},
["Frappe de stalactite"] = {
242187,
},
["Cenarius Fel Centrum Conversation"] = {
242198,
},
["Imprégnation de la nature"] = {
242199,
397356,
},
["Cenarius Taunt Legion Conversation"] = {
242200,
},
["Peau infernale"] = {
242207,
242209,
},
["Cendres infernales"] = {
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
["Sigil de polyvalence"] = {
242230,
},
["Item - Druid T20 Balance 2P Bonus"] = {
242231,
},
["Accélération astrale"] = {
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
["Critiques avec Visée"] = {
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
["Présence meurtrière"] = {
242247,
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
["Masse gelée"] = {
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
["Item - Paladin T20 Protection 2P Bonus"] = {
242263,
},
["Item - Paladin T20 Protection 4P Bonus"] = {
242264,
},
["Protection du vengeur"] = {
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
["En pleine tête"] = {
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
["Collision foudroyante"] = {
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
["Célérité démoniaque"] = {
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
["Soif intense"] = {
242300,
},
["Item - Warrior T20 Fury 4P Bonus"] = {
242301,
},
["Item - Warrior T20 Protection 2P Bonus"] = {
242302,
},
["Foule-ruines sable"] = {
242305,
},
["Chaos en fusion"] = {
242306,
242308,
242309,
},
["Activer le faux dispositif de l'Exodar"] = {
242310,
},
["Barrage salé"] = {
242311,
242312,
242314,
},
["Item - Druid T20 Restoration 4P Bonus"] = {
242313,
},
["Efflorescence fleurie"] = {
242315,
},
["Bave"] = {
242324,
},
["Mauvaise conscience"] = {
242325,
242327,
424856,
},
["Charge effroyable"] = {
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
["Division flamboyante"] = {
242358,
},
["Lance flamboyante"] = {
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
["Invocation d'un œuf"] = {
242378,
242384,
},
["Invocation d'un crache-bile"] = {
242379,
243167,
},
["Highmountain Scene Visual"] = {
242380,
},
["Vents de l'ombre"] = {
242382,
242388,
},
["Cosmetic - Void Shader"] = {
242383,
281446,
},
["Annihilation des arcanes"] = {
242386,
242394,
},
["Phase d'ombre"] = {
242392,
},
["Barrière de flammes"] = {
242393,
426990,
467655,
467657,
},
["Échappement du Vide"] = {
242397,
242466,
},
["Brawl Quest Marker"] = {
242399,
},
["Ensemble : armure du gladiateur cruel d'élite en plaques d'effroi"] = {
242408,
242409,
},
["Ensemble : armure du gladiateur cruel en plaques d'effroi"] = {
242410,
242411,
},
["Ensemble : armure du gladiateur cruel d'élite en gangrepeau"] = {
242412,
242413,
},
["Ensemble : armure du gladiateur cruel en gangrepeau"] = {
242414,
242415,
},
["Ensemble : armure du gladiateur cruel d'élite en peau de dragon"] = {
242416,
242417,
},
["Ensemble : armure du gladiateur cruel en peau de dragon"] = {
242418,
242419,
},
["Ensemble : cotte d'anneaux du gladiateur cruel d'élite"] = {
242420,
242421,
},
["Ensemble : cotte d'anneaux du gladiateur cruel"] = {
242422,
242423,
},
["Ensemble : armure du gladiateur cruel d'élite en soie"] = {
242424,
242425,
},
["Ensemble : armure du gladiateur cruel en soie"] = {
242426,
242427,
},
["Ensemble : armure du gladiateur cruel d'élite en peau-de-fer"] = {
242428,
242429,
},
["Ensemble : armure du gladiateur cruel en peau-de-fer"] = {
242430,
242431,
},
["Ensemble : armure du gladiateur cruel d'élite en écailles"] = {
242432,
242433,
},
["Ensemble : armure du gladiateur cruel en écailles"] = {
242434,
242435,
},
["Ensemble : armure du gladiateur cruel d'élite en satin"] = {
242436,
242437,
},
["Ensemble : armure du gladiateur cruel en satin"] = {
242438,
242439,
},
["Ensemble : armure du gladiateur cruel d'élite en cuir"] = {
242440,
242441,
},
["Ensemble : armure du gladiateur cruel en cuir"] = {
242442,
242443,
},
["Ensemble : armure du gladiateur cruel d'élite en mailles annelées"] = {
242444,
242445,
},
["Ensemble : armure du gladiateur cruel en mailles annelées"] = {
242446,
242447,
},
["Ensemble : armure du gladiateur cruel d'élite en tisse-gangrène"] = {
242448,
242449,
},
["Ensemble : armure du gladiateur cruel en tisse-gangrène"] = {
242450,
242451,
},
["Ensemble : armure de plaques du gladiateur cruel d'élite"] = {
242452,
242453,
},
["Ensemble : armure de plaques du gladiateur cruel"] = {
242454,
242455,
},
["Expel Shadows Ended Convo"] = {
242456,
},
["Expel Shadows Started Convo 01"] = {
242457,
},
["Étreinte de l'océan"] = {
242459,
242460,
242461,
242462,
242463,
242464,
242465,
242467,
242474,
},
["Crachat bilieux"] = {
242468,
242472,
242566,
},
["Salve d'Ombre"] = {
242469,
},
["Biscuit pour animaux"] = {
242473,
},
["Émanation d’ombre"] = {
242475,
242476,
},
["Huile de gangrepétale"] = {
242477,
},
["Trait d'éblouissement"] = {
242481,
},
["Overspark Talking Head"] = {
242483,
242484,
},
["Frappe empoisonnante"] = {
242488,
257436,
257437,
},
["Cri des âmes perdues"] = {
242494,
},
["Toxine persistante"] = {
242497,
464643,
464646,
},
["Ensemble : armure du combattant cruel en plaques d'effroi"] = {
242498,
242499,
},
["Ensemble : armure du combattant cruel en gangrepeau"] = {
242500,
242501,
},
["Ensemble : armure du combattant cruel en peau de dragon"] = {
242502,
242503,
},
["Ensemble : cotte d'anneaux du combattant cruel"] = {
242504,
242505,
},
["Ensemble : armure du combattant cruel en soie"] = {
242506,
242507,
},
["Ensemble : armure du combattant cruel en peau-de-fer"] = {
242508,
242509,
},
["Ensemble : armure du combattant cruel en écailles"] = {
242510,
242511,
},
["Ensemble : armure du combattant cruel en satin"] = {
242512,
242513,
},
["Ensemble : armure du combattant cruel en cuir"] = {
242514,
242515,
},
["Ensemble : armure du combattant cruel en mailles annelées"] = {
242516,
242517,
},
["Ensemble : armure du combattant cruel en tisse-gangrène"] = {
242518,
242519,
},
["Ensemble : armure de plaques du combattant cruel"] = {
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
["Rythme accéléré"] = {
242523,
242527,
},
["Terreur des profondeurs"] = {
242524,
242525,
246560,
251526,
251531,
278286,
1233592,
1233594,
1233595,
1233596,
1234397,
1234398,
1234399,
1234400,
1234401,
1261118,
},
["Au secours de jeunes traqueurs"] = {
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
["Fondu du Vide"] = {
242538,
},
["Horde Flag Glow Visual"] = {
242539,
},
["Calice du clair de lune"] = {
242541,
},
["Infusion lunaire"] = {
242543,
},
["Fel-touched Herb Cosmetic"] = {
242546,
},
["Tribut du Vide"] = {
242547,
},
["Tonnerre vertueux"] = {
242548,
},
["Focalisation gangrenée"] = {
242551,
1215355,
1215360,
1215387,
1215388,
1215708,
},
["Prison de sang"] = {
242552,
},
["Profusion de glaives ombreux"] = {
242553,
242556,
242561,
364271,
},
["Glaives ombreux fracassants"] = {
242557,
},
["Déploiement des cibles terrestres"] = {
242559,
242787,
},
["Alliance Flag Glow Visual"] = {
242562,
},
["[DNT] General Trigger 50"] = {
242567,
},
["Transfert dimensionnel partiel"] = {
242569,
},
["Chouette spectrale"] = {
242570,
},
["Trait du spectre"] = {
242571,
255999,
270493,
315076,
318773,
388741,
1295122,
1295125,
},
["Orbe d'immolation"] = {
242574,
242576,
242577,
242578,
},
["Kill Credit - Examine Crystal"] = {
242579,
},
["Diablotin en fuite"] = {
242587,
242588,
242589,
242594,
},
["Traqueur gangrené en fuite"] = {
242591,
242592,
242593,
},
["Fuite démoniaque"] = {
242595,
252309,
},
["Têtes parlantes d'Arkhaan"] = {
242596,
},
["Amas de Néant"] = {
242598,
242627,
},
["Insigne supérieur du Déclin de la Légion"] = {
242603,
},
["Vigueur démoniaque"] = {
242611,
242612,
},
["Fragment de vigueur"] = {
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
["Grâce des créateurs"] = {
242616,
242617,
},
["Rempart de grâce"] = {
242618,
},
["Matrice de purification"] = {
242619,
},
["Main directrice"] = {
242622,
248747,
},
["Machinations fécondes"] = {
242623,
},
["Ruse du Trompeur"] = {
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
["Force de la volonté"] = {
242640,
242642,
317138,
},
["Angoisse accablante"] = {
242641,
},
["Toucher fiévreux"] = {
242650,
},
["Pluie battante"] = {
242652,
},
["Last Call Aura"] = {
242657,
242658,
},
["Téléportation vers le centre de l'arène"] = {
242659,
},
["Ames évanescentes"] = {
242661,
},
["Bloup"] = {
242664,
242665,
242671,
242672,
242678,
354781,
},
["Bloupi"] = {
242666,
},
["Arène des Valeureux"] = {
242667,
},
["Mot de l'ombre : Douleur"] = {
242673,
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
["Dissipation de manifestation"] = {
242689,
255460,
},
["Aigreur sin'dorei"] = {
242690,
},
["Effusion du Vide"] = {
242691,
242692,
},
["Dissiper les ombres"] = {
242695,
},
["Souffle de feu surpuissant"] = {
242698,
},
["Cisaille mentale"] = {
242704,
243289,
},
["[DNT] General Trigger 55"] = {
242706,
},
["Murmure de l'ombre"] = {
242707,
},
["Regard sinistre"] = {
242708,
242709,
242710,
242713,
},
["Embrasement sacré"] = {
242715,
},
["Invocation d'Arkhaan"] = {
242716,
},
["Cover Spell - Arkhaan's Plan"] = {
242719,
},
["Renforcement rapide"] = {
242722,
},
["Cri d'effroi"] = {
242724,
},
["Troupes de choc"] = {
242725,
242731,
242732,
242736,
242737,
242738,
},
["Roi Anduin"] = {
242726,
},
["Volée de serres"] = {
242735,
263144,
271873,
386107,
},
["Incendié"] = {
242745,
},
["Destination : surface d'Argus"] = {
242746,
244805,
},
["Enlever Épaulettes"] = {
242748,
},
["Enlever Heaume"] = {
242749,
},
["Enlever Bouclier"] = {
242750,
},
["Brute gangregarde"] = {
242751,
242752,
242753,
},
["Bouclier du vengeur supérieur"] = {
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
["Choc de bois"] = {
242760,
},
["Protecteurs du Cercle terrestre"] = {
242761,
242762,
242763,
},
["Assassins de Ravenholdt"] = {
242764,
242765,
242766,
},
["Choix de région - Kul Tiras"] = {
242771,
},
["Viles racines"] = {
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
["Prêtre capuchonné"] = {
242776,
242777,
242778,
},
["Croisés de la Main d'argent"] = {
242781,
242782,
242783,
},
["Destination : Érédath"] = {
242784,
244809,
},
["Barrage sanctifié"] = {
242785,
242786,
},
["Maîtres de la sérénité"] = {
242789,
242790,
242791,
},
["Gardiens du Kirin Tor"] = {
242793,
242794,
242795,
},
["Écho d'Ohn'ara"] = {
242798,
},
["Chasseresses sacrenuit"] = {
242802,
242803,
242804,
},
["Illusion : Tyrannie démoniaque"] = {
242806,
242835,
},
["Gardiens de la Sylverêve"] = {
242807,
242809,
242810,
},
["Destination : centre du monde"] = {
242808,
244810,
},
["Quest Accept Conversation"] = {
242814,
},
["Mille coups de fouet"] = {
242815,
242816,
},
["Chevaliers d'ébène saccage-givre"] = {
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
["Découverte !"] = {
242826,
},
["Rossée redoutable"] = {
242828,
},
["Ping Alleria"] = {
242829,
},
["Cocons gangrenés rebondis"] = {
242830,
},
["Marche du corbeau"] = {
242843,
242844,
},
["Mod Scale 175%"] = {
242845,
},
["Renforcé par le Vide"] = {
242846,
306733,
},
["Battle for Highmountain Complete"] = {
242849,
},
["Battle for Val'sharah Complete"] = {
242850,
},
["Affolé par le Vide"] = {
242853,
},
["Credit - Torvald Killed"] = {
242865,
},
["Passage au Vide"] = {
242866,
245249,
253032,
255441,
255442,
},
["Criteria Complete Conversation"] = {
242871,
243541,
246939,
},
["Sentinax Cooldown"] = {
242872,
},
["Les Gangrorage"] = {
242873,
},
["Noble-bois de Haut-Roc"] = {
242874,
},
["Courserêve sauvage"] = {
242875,
},
["Expulsion sanglante"] = {
242877,
1302013,
1302048,
1302695,
},
["Hippogriffe nuelle"] = {
242881,
},
["Aile-tempête valarjar"] = {
242882,
},
["AI Test - Ability Test"] = {
242888,
},
["Renard de guerre vicieux"] = {
242896,
242897,
},
["Salve d'explosions d'ombre"] = {
242901,
},
["Kil'jaden Intro Conversation"] = {
242902,
},
["Fureur arquée"] = {
242903,
242905,
},
["Aura d'immolation"] = {
242906,
242984,
},
["Infernal Cosmetics"] = {
242907,
},
["Spores déviantes"] = {
242916,
},
["Rayon incendiaire"] = {
242918,
242920,
1294422,
},
["Hazards: Storm Visual"] = {
242919,
248407,
},
["Éventail de couteaux cinglants"] = {
242926,
},
["Microphone"] = {
242932,
},
["Déguisé"] = {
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
},
["Update Phase Shift (Self) and Zone Aura (Self)"] = {
242941,
},
["Pandémurloc"] = {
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
["Corruption surpuissante"] = {
242954,
318970,
},
["Drain d'âme supérieur"] = {
242956,
},
["Arcane Blast"] = {
242957,
},
["Holy Beam Visual"] = {
242959,
},
["PvP Brawl Quest"] = {
242961,
243673,
},
["Union avec le Vide"] = {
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
["Tempête gangrenée foudroyante"] = {
242974,
242979,
242982,
243869,
243886,
243889,
},
["Soucoupe magique"] = {
242975,
},
["Soucoupe annulée"] = {
242976,
242977,
},
["Impulsion de Vide"] = {
242980,
450960,
1238879,
1238881,
1281373,
1281374,
},
["Damnation du sang"] = {
242988,
},
["Dark Solitude Safety Clear"] = {
242991,
},
["Renforts"] = {
242992,
242993,
354328,
},
["Brouillard putride"] = {
243004,
},
["Achèvement de la construction"] = {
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
["Étreinte d'Alleria"] = {
243019,
243020,
245314,
253055,
253056,
253057,
},
["Ver énigmatique de l'esprit"] = {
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
["Enter Combat Conversation"] = {
243034,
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
["Éclairs incendiaires"] = {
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
["Téléportation vers les cavernes des Lamentations"] = {
243054,
},
["Carapace durcie par le sel"] = {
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
["Évènement de vague terminé"] = {
243066,
243067,
243068,
},
["Longe instable"] = {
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
["Éclair sismique"] = {
243073,
},
["Création de relique"] = {
243074,
253033,
254785,
254786,
254787,
254788,
254789,
254790,
254791,
254792,
254793,
254794,
},
["Nether Dissolve Out DNT"] = {
243075,
},
["4 Second Can't Talk"] = {
243079,
},
["Traqueur du cimetière"] = {
243087,
},
["Detection Aura"] = {
243088,
},
["Shadow of Mephistroth Dissolve Out"] = {
243090,
},
["Chef d’escouade"] = {
243097,
243103,
243105,
},
["AI Test - Skill Marker Aura"] = {
243098,
},
["Déployer l’escouade 1"] = {
243099,
},
["Téléportation hors de la scène"] = {
243101,
243528,
248241,
248242,
},
["Déployer l’escouade 2"] = {
243102,
},
["Déployer l’escouade 3"] = {
243104,
},
["Chef d’escouade - APPARITIONS NON FINALISÉES, À UTILISER À VOS RISQUES ET PÉRILS."] = {
243106,
},
["Et le bourgeon fait boum"] = {
243109,
},
["Rotten Emission Death Aura"] = {
243115,
},
["Haste Test"] = {
243119,
},
["Lancer de gourdin"] = {
243124,
243153,
},
["Tomb of Sargeras - Thal'kiel - 01"] = {
243125,
243130,
},
["Canalisation de sang"] = {
243129,
255549,
256524,
259353,
430554,
},
["Gangroptère orphelin"] = {
243136,
},
["Portal Trigger 02 (Red)"] = {
243137,
},
["Envie de danser"] = {
243138,
246050,
},
["Semblance de gardienne"] = {
243139,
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
["Ombres fracassantes"] = {
243173,
},
["K’zlotec l’Ancien"] = {
243181,
243186,
},
["Hozen Vaulting DNT"] = {
243185,
},
["Grâce de danselame"] = {
243188,
},
["Savoir perdu retrouvé"] = {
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
["Agressif"] = {
243192,
243193,
243557,
243559,
},
["Intro Conversation DNT"] = {
243194,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
