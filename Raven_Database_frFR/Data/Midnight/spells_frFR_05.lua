local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "frFR" then return end

local spells = {
["Pète-rotule"] = {
86977,
},
["Invisible Beam TEST"] = {
86979,
},
["Conduite mortelle"] = {
86980,
},
["Storm Rune Beam AA"] = {
86981,
},
["Aptitudes mécaniques"] = {
86982,
},
["28 chapitres plus tard"] = {
86983,
},
["Tol'vir Stoneform"] = {
86985,
},
["Rituel des portails"] = {
86986,
87149,
},
["Donnelly Ping"] = {
86987,
},
["La vie éternelle"] = {
86988,
},
["Teleport Lady Humps"] = {
86990,
},
["La grande chasse"] = {
86992,
},
["Teleport Adarrah's Camel"] = {
86993,
},
["Cosmetic - Goblin Lightbulb"] = {
86994,
},
["Teleport Mule"] = {
86995,
},
["Donnelly Ping from Player"] = {
86996,
},
["Teleport Caravan"] = {
86997,
},
["Donnelly Ping from Player, Master"] = {
86998,
},
["Teleport Mack's Camel"] = {
86999,
},
["Teleport Samir's Camel"] = {
87001,
},
["Teleport Budd's Camel"] = {
87002,
},
["Dwarf Pushing a Wheelbarrow [Looks bad - don't use]"] = {
87005,
},
["Master Summon Skarf"] = {
87010,
},
["Beak Timer Aura"] = {
87011,
},
["Summon Skarf"] = {
87012,
},
["Epicus Shrink"] = {
87016,
},
["Summon Holographic Projector"] = {
87017,
87018,
87019,
87020,
},
["Cautérisé"] = {
87024,
280583,
},
["Tourelle Blam"] = {
87027,
},
["Troggish Troubles: Summon Ruffian (Random)"] = {
87029,
},
["Troggish Troubles: Summon Goon (Random)"] = {
87031,
},
["Hacking the Gibson Visual"] = {
87032,
},
["Hacking the Gibson Animkit"] = {
87033,
},
["Explosion de puissance"] = {
87034,
353245,
353252,
353256,
353291,
},
["Master Summon Pygmies"] = {
87035,
},
["Summon Pygmy 00"] = {
87036,
},
["Summon Pygmy 01"] = {
87037,
},
["Summon Pygmy 02"] = {
87039,
},
["Summon Pygmy 03"] = {
87040,
},
["Summon Pygmy 04"] = {
87041,
},
["Summon Pygmy 05"] = {
87042,
},
["Hacking the Gibson FX 01"] = {
87043,
},
["Summon Hyena 00"] = {
87044,
},
["Summon Hyena 01"] = {
87045,
},
["Summon Hyena 02"] = {
87046,
},
["Summon Hyena 03"] = {
87047,
},
["Hacking the Gibson FX 02"] = {
87048,
},
["Summon Hyena 04"] = {
87049,
},
["Summon Hyena 05"] = {
87050,
},
["Summon Hyena 06"] = {
87051,
},
["Hacking the Gibson FX 03"] = {
87052,
},
["Tempête de glace"] = {
87053,
87055,
87103,
87406,
87408,
87469,
87470,
87472,
88239,
91020,
159475,
190201,
190203,
190204,
301737,
301742,
376657,
376658,
376659,
391272,
391376,
391425,
393914,
393915,
393917,
397023,
1243575,
1243596,
1294028,
},
["Perturber le rituel : quartier des Nains"] = {
87054,
},
["Perturber le rituel : place de la Cathédrale"] = {
87056,
},
["Perturber le rituel : le Parc"] = {
87058,
},
["Cosmetic - Gift of the Water Spirit"] = {
87062,
},
["Periodic Water Visual"] = {
87063,
},
["Portal Backfire"] = {
87064,
},
["Cancel Hacking the Gibson Visual"] = {
87072,
},
["Troggish Troubles: KC1"] = {
87073,
},
["Troggish Troubles: KC2"] = {
87074,
},
["Troggish Troubles: KC3"] = {
87075,
},
["Troggish Troubles: KC4"] = {
87076,
},
["Summon Pygmy 06"] = {
87078,
},
["Summon Pygmy 07"] = {
87079,
},
["Invocation d'une jeune araignée"] = {
87082,
98893,
98895,
99281,
},
["Invocation de jeunes araignées"] = {
87084,
155215,
227307,
257498,
339540,
394918,
394920,
},
["Triklomoteur gobelin"] = {
87090,
},
["Triklomoteur turbo gobelin"] = {
87091,
},
["Vitesse de fusion"] = {
87094,
},
["Pris dans le filet"] = {
87097,
134111,
278820,
294329,
296135,
},
["Puissance de Lordaeron"] = {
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
["Lire la proclamation du chef de guerre"] = {
87140,
},
["Perturber le rituel : la Herse"] = {
87144,
},
["Perturber le rituel : vallée de l'Honneur"] = {
87145,
},
["Perturber le rituel : porte de l'Ouest"] = {
87146,
},
["Ancient Protectors: Awaken"] = {
87147,
},
["Invocation d'un grunt d'Orgrimmar"] = {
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
["Long bras de la loi"] = {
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
["Péché et punition"] = {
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
["Bannière de l’Alliance"] = {
87214,
133808,
134107,
178686,
178691,
178692,
178693,
1246074,
},
["Penchez-vous à gauche !"] = {
87217,
},
["Return to Blam: Summon Viable Egg"] = {
87218,
},
["Penchez-vous à droite !"] = {
87219,
},
["Twilight Power"] = {
87220,
},
["Résolution ardente"] = {
87221,
425653,
},
["Lancer de lame de magémoniste"] = {
87222,
},
["Invocation de lycancrocs"] = {
87223,
87224,
},
["Invocation du Funécrâne"] = {
87225,
},
["Overseer Idra'kess: Nespirah Abscess"] = {
87227,
},
["Barrière ardente"] = {
87229,
87231,
95791,
},
["Copy Damage"] = {
87230,
},
["Beam Clash"] = {
87234,
},
["Generic Quest Invisibility 18"] = {
87237,
},
["Puissance à zéro"] = {
87239,
123476,
},
["Expulsion arcanique"] = {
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
["Cri puissant d'Olaf"] = {
87274,
87283,
},
["Mur protecteur d'Olaf"] = {
87275,
87282,
},
["Tir du Valhalla de Baelog"] = {
87276,
87281,
},
["Cri de guerre de Baelog"] = {
87277,
87280,
87285,
},
["Charge d'Eric"] = {
87278,
},
["Potion de poche d'Eric"] = {
87279,
87284,
},
["Stonard Attack - Skybox"] = {
87292,
},
["Marqué pour être récupéré"] = {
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
["Cor de Ramkahen"] = {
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
["Voile de sable chatoyant"] = {
87322,
},
["Focalisation pyrrhique"] = {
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
["Fléchette de sarbacane"] = {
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
["Mini Aile de mort"] = {
87344,
},
["Harrison Calf Seat ROPE Sound"] = {
87345,
},
["Champignon vénéneux"] = {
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
["Forme éthérienne"] = {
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
["Frappe de traqueur des tombes"] = {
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
["Brouilleur de commandes mécaniques"] = {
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
["Malédiction des tombeaux"] = {
87382,
},
["Casque viking"] = {
87391,
235430,
},
["Regard saphir"] = {
87396,
},
["Star Power"] = {
87397,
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
["Ruée de l'aventurier"] = {
87402,
},
["Effondrement d'étoile"] = {
87405,
136800,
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
["Déflagration d'ombreflamme"] = {
87420,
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
["Bois"] = {
87443,
200807,
261665,
269789,
282590,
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
["Teleport Visual Only"] = {
87459,
164259,
430837,
444737,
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
["Champ d'immobilisation"] = {
87474,
87514,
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
["Ruban de Princesse"] = {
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
["Shadowstride"] = {
87543,
},
["Un frisson vous parcourt l'échine"] = {
87569,
},
["Shadow's Orders Periodic Trigger"] = {
87576,
},
["Flame's Orders Periodic Trigger"] = {
87581,
},
["Création d'un mécanisme d'activation des titans"] = {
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
["Trait ardent de Jurrix"] = {
87593,
87612,
},
["Distorsion temporelle de Jurrix"] = {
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
["Cri puissant de Gargal"] = {
87606,
87614,
},
["Mur protecteur de Gargal"] = {
87607,
87613,
},
["Aiguillon perfide d'Amakkar"] = {
87608,
},
["Potion de poche d'Amakkar"] = {
87609,
87610,
},
["Boule de feu du gardien titanesque"] = {
87620,
},
["Ligne de grains"] = {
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
["Activer le gardien"] = {
87623,
},
["Ombres prenantes"] = {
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
["Gâteau de la chance"] = {
87628,
88019,
},
["Bloodlust State"] = {
87631,
},
["Explosion commotionnante"] = {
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
["Festin de dragon grillé"] = {
87643,
87763,
88011,
},
["Magnifique festin de fruits de mer"] = {
87644,
87806,
88036,
},
["Appât à plumes"] = {
87646,
88017,
},
["Espresso brûlétoile"] = {
87648,
88045,
},
["Satisfait"] = {
87649,
},
["Ex-KEF: Guardian Aura - Horde"] = {
87651,
},
["Carapace du Crépuscule"] = {
87654,
},
["Infusion du Crépuscule"] = {
87655,
95564,
},
["Ruine décrépite"] = {
87656,
},
["Poussée d'adrénaline brûlante"] = {
87657,
},
["Chute quasi fatale"] = {
87658,
},
["Regard ardent"] = {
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
["Attaque circulaire"] = {
87680,
88102,
88105,
185684,
221354,
221356,
},
["Summon Unconscious Trooper"] = {
87681,
},
["Summon Bomber"] = {
87682,
},
["Vengeance du dragon"] = {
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
["Téléportation auprès d'Itharius"] = {
87712,
},
["[DND] Summon Mossflayer Abducter"] = {
87714,
87715,
95995,
},
["Totem d'orage"] = {
87720,
114569,
114675,
127010,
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
["Champ d’immobilisation"] = {
87725,
87726,
411914,
},
["Summon Officer"] = {
87730,
},
["Summon Sea Troops"] = {
87731,
},
["Transform Player"] = {
87734,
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
["Rapetisser le monde"] = {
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
["Éruption flamboyante"] = {
87753,
87754,
87755,
89547,
244912,
375059,
375061,
},
["Découverte du Trône des marées"] = {
87758,
},
["Put It On: Summon Darkbreak Guard"] = {
87760,
},
["Appel d’éclair"] = {
87768,
157348,
157534,
162633,
170592,
212104,
217188,
217260,
217324,
222255,
256202,
256203,
256206,
256209,
256306,
262644,
262760,
263764,
263765,
263766,
264562,
265567,
270888,
272821,
272822,
272823,
273243,
377124,
377126,
377130,
1275866,
1293650,
1293651,
1293652,
},
["Cloud Visual"] = {
87769,
},
["Jaillissement de vent"] = {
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
["Frappe assurée"] = {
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
["Fouille du nuage"] = {
87777,
},
["Summon Turret"] = {
87781,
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
["Vitesse de l'invisibilité"] = {
87833,
},
["Ventre à terre"] = {
87840,
94098,
223350,
224176,
262421,
},
["Bond du fauve"] = {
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
["Poings de flamme"] = {
87859,
87874,
87896,
87897,
},
["Poings de givre"] = {
87861,
87899,
87900,
87901,
},
["Death State Visual"] = {
87862,
},
["Manger l'œuf"] = {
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
["Grand vent"] = {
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
["Trombe orageuse violente"] = {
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
["Explosion de la fournaise"] = {
87898,
378202,
382565,
390908,
408478,
408483,
},
["Courroux volcanique"] = {
87903,
87910,
},
["Tourmentin"] = {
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
["Festin de barbecue gobelin"] = {
87915,
87916,
},
["Pétrifier la peau"] = {
87917,
},
["Tremblements"] = {
87920,
87931,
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
["Cosmetic Rope"] = {
87926,
},
["Tremors"] = {
87932,
},
["Nova aérienne"] = {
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
["Trajet en fusée jusqu'aux terres Ingrates"] = {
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
["Nourrir la couvée"] = {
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
["Œuf de rampant"] = {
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
["Utiliser le C.A.P.B."] = {
87996,
},
["Pain de sébaste"] = {
88003,
},
["Foie frais de basilic"] = {
88004,
},
["Crocilisque à la bière"] = {
88005,
},
["Surprise noircie"] = {
88006,
},
["Feu des Arcanes"] = {
88007,
},
["Aqua-vite claquargent"] = {
88008,
88026,
88416,
},
["Truite de montagne grillée"] = {
88012,
},
["Cookie au chocolat"] = {
88013,
},
["Crocilisque en gratin"] = {
88014,
},
["Sombrebière blonde"] = {
88015,
},
["Queue de sagerelle délicieuse"] = {
88016,
},
["Friture de poisson"] = {
88018,
},
["Dragon grillé"] = {
88020,
},
["Soupe de fruits de mer copieuse"] = {
88021,
},
["Eau-de-vie des Hautes-terres"] = {
88022,
},
["Voile d'or"] = {
88023,
},
["Filet d'écaille-de-lave"] = {
88024,
},
["Minestrone d'écaille-de-lave"] = {
88025,
},
["Bouclier des tempêtes"] = {
88027,
93059,
93060,
136748,
166335,
166336,
372491,
372494,
386223,
386224,
386225,
386226,
411742,
411743,
411744,
438597,
438598,
1280292,
1280293,
},
["Rôdeur légèrement grillé"] = {
88028,
},
["Plat de rôdeur"] = {
88030,
},
["Eperlan sauce champignons"] = {
88031,
},
["Guppy mariné"] = {
88033,
},
["Sushi de ventre-noir"] = {
88034,
},
["Œil salé"] = {
88035,
},
["Crabe assaisonné"] = {
88037,
},
["Claquargent frappé volé"] = {
88038,
},
["Tête de sagerelle coupée"] = {
88039,
},
["Résidu améthyste"] = {
88041,
88049,
},
["Brochette d'anguille"] = {
88042,
},
["Thé glacé du grand Sud"] = {
88044,
},
["Tortue braisée tendre"] = {
88046,
},
["Gumbo crête-blanche"] = {
88047,
},
["Détonation statique"] = {
88048,
},
["Absorption statique"] = {
88050,
},
["Attack Me Ping"] = {
88051,
},
["Attack Me Aura"] = {
88052,
116459,
},
["Illustre grand maître cuisinier"] = {
88054,
},
["Levée du vent"] = {
88057,
88058,
195263,
},
["Homme-taure"] = {
88059,
88062,
88069,
88070,
},
["Frappe de la trombe"] = {
88060,
88061,
444957,
},
["Renforcement de l'élémentaire"] = {
88065,
},
["Create Uniform"] = {
88068,
},
["Arcane Fire Beam"] = {
88072,
},
["Cingle-vents"] = {
88081,
},
["Summon Possessed Mullan Gryphon"] = {
88083,
},
["Arcane Frost Beam"] = {
88093,
},
["Bombes"] = {
88094,
119342,
167180,
274805,
274816,
},
["Porte un ourson grumegueule"] = {
88095,
},
["Miss Me Aura"] = {
88103,
},
["Miss Me Ping"] = {
88104,
},
["Éclair du Crépuscule"] = {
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
["Lames tourbillonnantes"] = {
88133,
88136,
90396,
90397,
90960,
90962,
127393,
127693,
127694,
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
["Essence du Crépuscule"] = {
88146,
89284,
89288,
},
["Forgotten Hills Summons"] = {
88149,
},
["Spider Bite"] = {
88151,
},
["Summon Lunk"] = {
88152,
88166,
88212,
88291,
88292,
88450,
},
["Venin sur le ventre"] = {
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
["Floraison de givre"] = {
88169,
88177,
},
["Explosion nuageuse"] = {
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
["Asphyxier"] = {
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
["Frappe de stase"] = {
88178,
},
["Teleport from Cutscene"] = {
88179,
89484,
93065,
},
["Griffon de pierre"] = {
88180,
},
["Torque en argent"] = {
88181,
},
["Poison léthargique"] = {
88182,
88184,
273124,
440162,
},
["Forme de vapeur"] = {
88186,
},
["Flux statique"] = {
88189,
88207,
88211,
},
["Détonation du flux statique"] = {
88190,
88208,
},
["Frappes brutales"] = {
88192,
276710,
302209,
302211,
453788,
453790,
453792,
},
["Captured"] = {
88200,
},
["Puits guérisseur"] = {
88201,
411910,
411911,
},
["Poings imprégnés des Arcanes"] = {
88204,
},
["Couverture végétale"] = {
88205,
},
["Plant Cover Periodic"] = {
88206,
},
["Uniforme"] = {
88210,
},
["Static Flux Reversecast"] = {
88216,
},
["Crépuscule ardent"] = {
88218,
88219,
},
["Invocation de l'image de l'archiduc Calcibraise"] = {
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
["Flammes cramoisies"] = {
88226,
88231,
88232,
88233,
},
["Uniforme de troupier rénové"] = {
88236,
},
["Carrying the Eye of Twilight"] = {
88237,
},
["Ping Slacker"] = {
88240,
},
["Appeler le vent"] = {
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
["Venue de la Terreur du vent"] = {
88247,
},
["Terreur du vent"] = {
88248,
},
["Force Cast Ping Slacker"] = {
88249,
},
["Bombe sur la poitrine"] = {
88250,
88352,
},
["Cho'gall Glares"] = {
88252,
},
["Voler du miel"] = {
88254,
},
["Adresse de dragon nocturne"] = {
88257,
},
["Summon Possessed Firebeard Gryphon"] = {
88258,
},
["Création de tripetricine du Crépuscule"] = {
88259,
},
["Poupée vaudou zandalari"] = {
88262,
},
["Summon Bomb"] = {
88265,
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
["Vent ascendant d'Altairus"] = {
88282,
},
["Cosmetic - Chains (Base -> Right Hand, Thinner)"] = {
88283,
},
["Cosmetic - Chains (Base -> Left Hand, Thinner)"] = {
88284,
},
["Vent descendant d'Altairus"] = {
88286,
},
["Oaf Grab Targetting"] = {
88289,
},
["Pluie acide"] = {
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
["Frappe du dadais"] = {
88300,
},
["Gauntlent Started Event 02"] = {
88302,
},
["Summon Warlock Guide"] = {
88303,
},
["Coffre de guilde"] = {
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
["Vents sinueux"] = {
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
["Porte le butin"] = {
88320,
117990,
},
["Retour en jeu"] = {
88323,
419907,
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
["Sac à diablotin enchanté"] = {
88330,
88354,
},
["Drake de pierre volcanique"] = {
88331,
},
["Rendre les Ogres de Gar'gol amicaux"] = {
88334,
},
["Drake du vent d'Est"] = {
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
["Téléportation : Tol Barad"] = {
88342,
88344,
89597,
89598,
218595,
},
["Loot"] = {
88343,
},
["Portail : Tol Barad"] = {
88345,
88346,
121860,
121861,
333312,
},
["Summon Priest Guide"] = {
88347,
},
["Désactivé"] = {
88348,
91732,
241358,
245357,
247196,
267367,
274503,
305671,
326926,
332673,
462043,
1216492,
1236921,
1236978,
1294737,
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
["Porte du bois"] = {
88361,
129651,
130846,
131791,
167542,
167958,
172044,
186005,
244453,
258648,
268469,
329640,
1232536,
},
["Master Ping Ve'vah 02"] = {
88364,
},
["Ping Ve'vah 02"] = {
88365,
},
["Barrière gangrenée"] = {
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
["Répulsion démoniaque"] = {
88367,
},
["Duel Aura Check"] = {
88368,
192124,
},
["Hold Thrown"] = {
88373,
},
["Attack Thrown"] = {
88374,
},
["Analyseur de létalité"] = {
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
105968,
},
["Create Silversnap Swim Tonic"] = {
88417,
},
["Remplir le flacon de la Fournaise"] = {
88418,
},
["Coup de bûche"] = {
88421,
220955,
},
["Soins naturels"] = {
88423,
173406,
311698,
426186,
},
["Des abeilles ! DES ABEILLES !"] = {
88425,
173102,
},
["Splash Bees"] = {
88426,
},
["Summon Nespirah Fluid"] = {
88429,
},
["Réponse immunitaire"] = {
88431,
},
["Détecteur de métaux aimanté"] = {
88434,
},
["Dans un autre plan"] = {
88438,
},
["Invocation d'un tremble-terre lié"] = {
88439,
},
["Scraps"] = {
88440,
88441,
88442,
},
["Scrap Master Summon"] = {
88443,
},
["Renaissance démoniaque"] = {
88448,
88461,
193897,
},
["Appâter"] = {
88449,
123799,
296017,
300479,
355131,
355181,
377850,
},
["Lunk's Infectious Dance"] = {
88451,
88586,
},
["Cryo-canon Gel-glace"] = {
88452,
},
["Freezing the Pipes: I-Scream Cryocannon Backpack"] = {
88454,
},
["Location Marker (Green)"] = {
88455,
95474,
},
["Invocation d'un chaudron de guilde - Horde"] = {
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
["Laisse de phase"] = {
88465,
},
["Imp Explosion"] = {
88468,
},
["Summon Phaseleashed Imp"] = {
88471,
},
["Donneur de quête"] = {
88476,
244542,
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
["Frappe du faucheur"] = {
88490,
91723,
},
["Dragonmaw Straggler Attack Ping"] = {
88494,
},
["Moisson"] = {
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
["Prêt pour la récolte"] = {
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
["Fauchage du moissonneur"] = {
88521,
},
["Normes de sécurité déconnectées"] = {
88522,
},
["Summon Ramkahen Traitor 03"] = {
88523,
},
["Flamme liquide"] = {
88524,
},
["Forcecast Summon Lost City Intro Betrayal Camera"] = {
88525,
},
["Libérer le wyverneau"] = {
88527,
},
["Twilight Sermon Screen Effect"] = {
88528,
},
["Free the Pridelings: Summon Highperch Prideling"] = {
88532,
},
["Saut de Yétimus"] = {
88533,
},
["Choc de Yétimus"] = {
88535,
},
["Heavy Hands"] = {
88537,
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
["Tripetricine consacrée"] = {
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
["Déverrouillage du coffre de la caravane du Crépuscule"] = {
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
},
["Lost City - Transform Channel"] = {
88561,
},
["Summon Johnny Awesome"] = {
88562,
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
["Coup de pied repoussant"] = {
88605,
},
["Mounting a Guardian"] = {
88606,
},
["Rot"] = {
88607,
88609,
95001,
95002,
110296,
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
1266509,
},
["Floating Death"] = {
88613,
},
["Explosion de peste"] = {
88614,
183246,
183252,
236150,
287732,
327439,
},
["Inhalation"] = {
88615,
153713,
153721,
153804,
153908,
153913,
153961,
153962,
153999,
154868,
169233,
274979,
418258,
418263,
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
["Mot sacré : Châtier"] = {
88625,
200196,
200200,
290110,
},
["Canon du baron - Chute amortie"] = {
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
["Brûler le foin"] = {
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
["Projectile guidé antiaérien"] = {
88650,
},
["Dragonmaw Gate Invis Switch/Credit"] = {
88652,
},
["Summon Turret SCRIPT"] = {
88659,
88892,
},
["Prière de Zamael"] = {
88663,
},
["Danse stupide de Ruumbo"] = {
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
["Entaille de Tichondrius"] = {
88697,
},
["Machine Gun Impact"] = {
88698,
93479,
},
["Boire la bouteille rouge"] = {
88699,
},
["Boire la bouteille bleue"] = {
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
["Drake de pierre phosphorescent"] = {
88718,
},
["Slime State"] = {
88729,
},
["Patch Action Record Switch"] = {
88730,
},
["Break Them Out: Summon Twilight Jailer"] = {
88738,
},
["Drake du vent d'Ouest"] = {
88741,
},
["Drake du vent du Nord"] = {
88742,
},
["Drake du vent du Sud"] = {
88744,
},
["Drake de pierre vitrifiée"] = {
88746,
},
["Champignon sauvage"] = {
88747,
88751,
324846,
361724,
392996,
},
["Dromadaire brun"] = {
88748,
},
["Dromadaire fauve"] = {
88749,
},
["Dromadaire gris"] = {
88750,
},
["Brouillard"] = {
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
1240553,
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
["J'ai tiré de la toile"] = {
88760,
},
["Souffle de flamme de Torth"] = {
88761,
},
["Rampant de mine affamé"] = {
88762,
},
["Specimen Collected"] = {
88769,
},
["Winna Slime Room State"] = {
88770,
},
["Immolation du Crépuscule"] = {
88771,
95390,
},
["Winna's Slime Drips"] = {
88774,
},
["Téléportation à la cime du Vortex"] = {
88775,
88776,
},
["Lieutenant: Rifle Ready"] = {
88777,
},
["Lieutenant: Rifle Unready"] = {
88778,
},
["Chaîne démoniaque"] = {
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
["Traitement rapide"] = {
88788,
88789,
},
["In Chains"] = {
88791,
88795,
94956,
},
["Humain de Hautebrande capturé"] = {
88793,
88799,
88800,
88801,
88803,
88804,
88807,
},
["Déguisement de la barricade"] = {
88796,
},
["See Zaela in Gullet"] = {
88798,
},
["Humaine de Hautebrande capturée"] = {
88802,
88805,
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
["Assassinat"] = {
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
1222005,
1222007,
1302558,
},
["Terre bénie"] = {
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
411372,
411374,
},
["Trigger Action"] = {
88815,
88816,
},
["Barre de son"] = {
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
["A la gorge"] = {
88836,
104750,
212670,
},
["The Elder Crone: Invisibility & Anim Kit"] = {
88837,
},
["Go For the Throat Targeting"] = {
88838,
104751,
},
["Frappe cautérisante"] = {
88844,
},
["Charge de tempête"] = {
88845,
472787,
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
["Défaillance des systèmes"] = {
88853,
},
["Lightning Slurp"] = {
88856,
},
["The Elder Crone: Controller Disabled"] = {
88857,
},
["Dard perceur"] = {
88859,
},
["Redirection de la puissance"] = {
88861,
},
["Appel de la vipère"] = {
88862,
88864,
},
["Tempête incessante"] = {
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
400140,
},
["Illustre grand maître pêcheur"] = {
88869,
},
["Summon Siege Tank"] = {
88870,
},
["Summon Siege Tank Turret"] = {
88871,
},
["Querelle"] = {
88872,
150525,
150530,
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
["Appel d'un scorpion"] = {
88879,
},
["The Elder Crone: Chain - Left"] = {
88880,
},
["The Elder Crone: Chain - Right"] = {
88881,
},
["Venin drainant"] = {
88882,
},
["Pacte des ténèbres"] = {
88883,
88884,
89560,
89561,
91804,
},
["Reverse Cast Ride Seat 1 (DEMON CREATOR)"] = {
88885,
256487,
},
["Send General Trigger to Tapper"] = {
88889,
},
["Bandage dense en braise-soie"] = {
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
["Fétiche d'Hir'eek"] = {
88907,
},
["Patte de lézard porte-bonheur"] = {
88908,
},
["Sifflet en bois"] = {
88909,
},
["Boucle de ceinture ornée des armoiries de Courbenclume"] = {
88910,
},
["Déguisement du Crépuscule grossier"] = {
88911,
},
["Portail vers la Halte de Cœur-Sauvage"] = {
88912,
},
["Summon Portal to Wildheart Point"] = {
88913,
},
["Crochets de chasseur de wyrm"] = {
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
["Annulateur élémentaire"] = {
88928,
},
["Trilobite noir"] = {
88929,
},
["Belle fougère préservée"] = {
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
["Ténèbres consumantes"] = {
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
["Tempête de feu gangrenée"] = {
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
["Monde des esprits"] = {
88981,
96689,
98861,
144145,
155161,
188023,
235621,
239003,
1266238,
},
["Light of Souls Target Spell"] = {
88982,
},
["Lumière purificatrice"] = {
88983,
103565,
103578,
183962,
368428,
419672,
419695,
},
["Invocation de Buunu"] = {
88984,
},
["Summon Loading Room Guide"] = {
88988,
},
["Set Quest Invis 11"] = {
88989,
},
["Phénix sombre"] = {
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
["Flamme de la mère"] = {
89008,
},
["Pyxide de Bien-né"] = {
89009,
},
["Peigne en ivoire damasquiné"] = {
89012,
},
["Peignoir en soie scandaleux"] = {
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
["Jeune phénix sombre"] = {
89039,
},
["Larme d'Alexstrasza"] = {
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
["Bénédiction de la faune brûlante"] = {
89049,
89050,
},
["Invocation d'un chaudron de guilde - Alliance"] = {
89051,
},
["Projecteur de Tol Barad"] = {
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
["Potion de soins de Baradin"] = {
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
["Potion de mana de Baradin"] = {
89083,
},
["Volcan"] = {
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
["Pelle"] = {
89089,
244389,
266066,
277868,
316688,
316712,
},
["Destruction volcanique"] = {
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
["Explosion de l'assassinat"] = {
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
["Retour à la base"] = {
89128,
288238,
},
["Compagnon archéologue"] = {
89129,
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
["Renaissance démoniaque : Temps de recharge"] = {
89140,
},
["Player Eject Self"] = {
89141,
},
["Explosion de tête"] = {
89142,
98233,
98235,
},
["Generic Camera Channel"] = {
89143,
},
["Summon Sludge Fields Camera"] = {
89144,
},
["7e onglet de la banque de guilde"] = {
89145,
},
["8e onglet de la banque de guilde"] = {
89146,
},
["Teleport to Sludge Fields Lab"] = {
89148,
},
["Sludge Field Camera"] = {
89149,
},
["Bandeau de Hante-stupre"] = {
89151,
89152,
},
["No One Here Gets Out Alive Credit"] = {
89154,
},
["Égide d'énergie"] = {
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
["Tenue de footbombe"] = {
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
["Puissant tremblement de terre"] = {
89181,
},
["Vague géante"] = {
89182,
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
},
["Electric Charge"] = {
89202,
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
["Vents de ralliement"] = {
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
["Purge corporelle"] = {
89226,
},
["All that Rises: Hallazeal's Anim Kit"] = {
89227,
},
["Sang d'Iso'rath"] = {
89228,
},
["Invocation d'un destructeur né du feu"] = {
89242,
89245,
},
["Ripsnarl's Fog Aura"] = {
89247,
},
["Acide d'Iso'rath"] = {
89248,
},
["Chaudron de Macaron"] = {
89250,
},
["Cookie's Cauldron Spawn Visual"] = {
89251,
},
["Feu du chaudron"] = {
89252,
89262,
},
["Déguisement d'orc rochenoire"] = {
89253,
},
["Déguisement d'Orque rochenoire"] = {
89254,
},
["Déguisement d'ogre brûlentrailles"] = {
89255,
},
["Déguisement d'ogresse brûlentrailles"] = {
89256,
},
["Déguisement de mercenaire gobelin"] = {
89257,
},
["Déguisement de mercenaire gobeline"] = {
89258,
},
["Déguisement de Troll brûleronce"] = {
89259,
},
["Déguisement de Trollesse brûleronce"] = {
89260,
},
["Déguisement de Rochenoire"] = {
89261,
},
["Lancer de la nourriture"] = {
89263,
89739,
90555,
90556,
90557,
90559,
90560,
90602,
90603,
90604,
90605,
90606,
90680,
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
["Throw Food"] = {
89264,
89266,
89269,
89736,
89737,
89738,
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
90682,
90683,
90684,
},
["Gavé"] = {
89267,
99359,
163871,
176850,
263537,
263556,
326809,
329032,
450047,
450048,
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
["Recruter un travailleur"] = {
89278,
},
["Traquer la proie"] = {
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
["Montrer le marqueur d'oreille"] = {
89297,
},
["Salhet"] = {
89298,
},
["Crachat du Crépuscule"] = {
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
["Orbe des étoiles"] = {
89314,
},
["Camera to Beam Beam"] = {
89316,
},
["Uldum - Siphon Stars"] = {
89317,
},
["Emprisonné !"] = {
89318,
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
["Poigne de la vigne"] = {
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
["Qui est là ?"] = {
89339,
},
["Rayon repousse-démons"] = {
89348,
},
["Affûté"] = {
89352,
},
["Prêt pour la bataille"] = {
89353,
210418,
},
["Amplificateur arcanique"] = {
89354,
140024,
140034,
140036,
140055,
140057,
140058,
},
["Mise au point parfaite"] = {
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
["Entraînement"] = {
89361,
136941,
140667,
140700,
140702,
198217,
258859,
266116,
372353,
389581,
408413,
411113,
1224699,
1224707,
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
["Parchemin d'Intelligence IX"] = {
89368,
},
["Parchemin de Force IX"] = {
89369,
},
["Parchemin d'Agilité IX"] = {
89370,
},
["Parchemin de Polyvalence IX"] = {
89371,
},
["Parchemin d'Endurance IX"] = {
89372,
},
["Parchemin de Protection IX"] = {
89373,
},
["Restaurer un vélin"] = {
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
},
["Lost City Intro Betrayal"] = {
89400,
},
["Remplir la fiole"] = {
89402,
385010,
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
["Verser de l'eau de puits de lune"] = {
89406,
},
["Teleport to Twilight Highlands"] = {
89412,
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
["Calvaire"] = {
89421,
89435,
249126,
249128,
292880,
329786,
330896,
358497,
358504,
365483,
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
["Maillet !"] = {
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
["Barbillon de scorpide acéré"] = {
89447,
},
["TAPER !"] = {
89450,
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
["Mouette de Rouillemont"] = {
89472,
90268,
90270,
},
["Thrall Post Death Ping"] = {
89473,
},
["Cosmetic - Freeze at Stand 0.0 sec Anim Kit"] = {
89476,
1284961,
},
["Cor des implorateurs"] = {
89477,
},
["Etendard de bataille de guilde"] = {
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
["Frappe terrestre dévastatrice"] = {
89497,
},
["Foudre dévastatrice"] = {
89507,
},
["Transformation de Xaravan"] = {
89515,
},
["Charge de Salhet"] = {
89516,
},
["Devoured By Flame"] = {
89519,
},
["Mini voiture de sport gobeline"] = {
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
["Cyclone marin"] = {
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
["Barrière de la fournaise"] = {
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
["Rune of Healing"] = {
89549,
},
["Malédiction du lanceur de runes"] = {
89551,
},
["Seedling Grows to Sapling"] = {
89552,
},
["Enchaînement runique"] = {
89554,
},
["Lance de l'ombre"] = {
89555,
89556,
},
["Perce-drake d'épaule"] = {
89557,
},
["Casse-tête de discipline rochenoire"] = {
89562,
},
["Nuages d'éclairs"] = {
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
["Déchirure au visage bondissante"] = {
89566,
},
["Corrigé"] = {
89568,
},
["Tir chargé"] = {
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
["Jaillissement de feu"] = {
89580,
137703,
176760,
281925,
298902,
298903,
299281,
338439,
368983,
377365,
377366,
377934,
422960,
424615,
428521,
1295681,
},
["Summon Salhet's Lion Controller"] = {
89585,
},
["Bain de Lumière"] = {
89590,
122858,
},
["Unmask Effect"] = {
89594,
},
["Bandage de Tol Barad"] = {
89595,
},
["Démasquer"] = {
89596,
282050,
282085,
432965,
435401,
438845,
1262501,
},
["Rugissement féroce"] = {
89599,
89600,
456146,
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
["Invocation d'arc-en-ciel"] = {
89622,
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
["Appel de l'eau"] = {
89629,
},
["Boum papa"] = {
89637,
95707,
},
["Periodic Flame Aura"] = {
89643,
},
["Mitraille de flammes"] = {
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
["Motivation ogre"] = {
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
["Explosion de bougie"] = {
89663,
},
["Fel Portal"] = {
89664,
},
["Forcecast Summon Salhet Lion Camera"] = {
89665,
},
["Bébé tatou"] = {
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
["Fibule ornée de ramures"] = {
89696,
},
["Tunnel de vent"] = {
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
["Vouivre de jade aux yeux rubis"] = {
89701,
},
["Anti-Magic Zone (Cosmetic, Green, Giant)"] = {
89703,
},
["Lit Candle"] = {
89706,
},
["Worgen Ambush"] = {
89707,
89708,
},
["Salhet's Miss Aura"] = {
89709,
},
["Boucle d'oreille en or ornée de plumes"] = {
89711,
},
["Griffure bondissante"] = {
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
["Coupe ornée de joyaux de Fontepoing"] = {
89717,
},
["Expert archéologue"] = {
89723,
},
["Artisan archéologue"] = {
89724,
},
["Maître archéologue"] = {
89725,
},
["Grand maître archéologue"] = {
89726,
},
["Illustre grand maître archéologue"] = {
89727,
},
["Delicious Aura"] = {
89730,
},
["Pris de nausées"] = {
89732,
},
["Aura de pourri"] = {
89734,
89735,
},
["Throw Food Targeting - Rotten Corn"] = {
89740,
},
["Sorcellerie"] = {
89744,
},
["Mysticisme"] = {
89745,
},
["Gangrorage"] = {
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
["Collecte de spécimens"] = {
89752,
},
["Iso'roth Maw Credit"] = {
89754,
},
["Teleport to Ruins of Constellas"] = {
89755,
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
["Scie-worg"] = {
89776,
},
["Brûler le livre du Crépuscule"] = {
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
["Victoire à Tol Barad"] = {
89789,
89791,
94763,
99337,
99338,
},
["I'm an Oil Balloon"] = {
89790,
},
["Défaite à Tol Barad"] = {
89793,
},
["Tour de Tol Barad défendue"] = {
89794,
},
["Tour de Tol Barad endommagée"] = {
89795,
},
["Tour de Tol Barad détruite"] = {
89796,
},
["Prix du maître aventurier"] = {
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
["Flèches enflammées"] = {
89803,
92715,
92721,
146763,
146764,
146765,
147438,
147552,
164234,
164628,
164632,
164635,
166186,
166805,
166903,
172810,
173148,
173149,
173150,
186006,
186008,
186012,
},
["Éclat de météore"] = {
89804,
245729,
265353,
},
["Flèches explosives"] = {
89805,
89816,
},
["Ping Ramkahen Archers - Shoot"] = {
89806,
},
["I'm an Oil Gusher!"] = {
89807,
},
["Brûle-magie"] = {
89808,
119905,
132411,
137178,
212620,
212623,
1276623,
},
["Méga-fusée"] = {
89809,
},
["Cancel Thrall Quest Ready Aura"] = {
89810,
},
["Maraude extrême"] = {
89812,
},
["Romo's Death Grip Effect"] = {
89819,
},
["Romo's Death Grip Jump Charge"] = {
89820,
},
["Bâtonnet d'Helcular"] = {
89821,
},
["Attraper un ballon de naphte"] = {
89822,
},
["Summon Earthen Ring Gryphon Exit"] = {
89823,
},
["Courroux d'Helcular"] = {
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
["Huiler un déchiqueteur"] = {
89828,
},
["Huilé"] = {
89829,
},
["Frapper l'ouvrier qui panique"] = {
89830,
},
["Flame Geyser"] = {
89833,
},
["Cosmetic - Flame Patch 1.0 (WhileDead)"] = {
89834,
},
["Recommandation des Gardiens de Baradin"] = {
89835,
200707,
},
["Recommandation du Poing de Hurlenfer"] = {
89836,
200710,
},
["Power Drain"] = {
89840,
},
["Power Gain"] = {
89841,
89898,
},
["Chariot de boissons"] = {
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
["Idole brûleronce sinistre"] = {
89890,
},
["Bijou de cinabre"] = {
89891,
},
["Lancer une bombe"] = {
89892,
127329,
},
["Pièce d'Eldre'Thalas"] = {
89893,
},
["Glaive brisé"] = {
89894,
},
["Coquille d'ammonite déformée"] = {
89895,
},
["Anneau de dragon vert"] = {
89896,
},
["Power Gain Periodic"] = {
89897,
},
["Jugements des justes"] = {
89899,
105424,
105427,
},
["Grolvitar Hides"] = {
89903,
},
["Frappe de la vipère"] = {
89904,
},
["Jugements des audacieux"] = {
89906,
198798,
},
["Elemental Gate State"] = {
89907,
},
["Cocktail gobelin"] = {
89908,
},
["Item - Priest T11 Healer 2P Bonus"] = {
89910,
},
["Item - Priest T11 Healer 4P Bonus"] = {
89911,
},
["Flux du chakra"] = {
89912,
},
["Indulgence du pénitent"] = {
89913,
},
["Souffle de Cénarius"] = {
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
["Écrasement sismique"] = {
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
},
["Item - Hunter T11 4P Bonus"] = {
89925,
96411,
},
["Rochelin grondant"] = {
89929,
},
["Tourmentin tournoyant"] = {
89930,
},
["Ondulin tourbillonnant"] = {
89931,
},
["Ligne de rupture"] = {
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
["Gardien du Brise-monde"] = {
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
["Effacer le glyphe"] = {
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
["Invocation de Flammosphère"] = {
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
["Déchaînement de l'essence"] = {
90028,
},
["Ogre - Owie Tummy Cosmetic"] = {
90043,
},
["Indomptable"] = {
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
["Vortex d'orage"] = {
90046,
},
["Force de renégat"] = {
90047,
91009,
},
["Barrage de torpilles"] = {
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
["Appel du Vol draconique rouge"] = {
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
["Invocation du moteur d'âmes"] = {
90086,
},
["Moteur d'âmes"] = {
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
["Hache dans la tête"] = {
90098,
},
["Observation"] = {
90099,
248160,
249810,
249916,
255198,
275581,
276103,
276106,
276107,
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
["Absorption d'essence"] = {
90107,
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
["Capturer un feu follet"] = {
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
["Voile des Faiseurs"] = {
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
["Floraison"] = {
90159,
126605,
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
428398,
429860,
1246343,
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
["Force de la panthère"] = {
90166,
},
["Broyage du marteleur"] = {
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
["Maître cavalier"] = {
90265,
90266,
},
["Licence de maître de vol"] = {
90267,
90269,
},
["Send General Trigger 3"] = {
90276,
90277,
150191,
},
["Bénédiction de feu"] = {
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
["Libérer le garde du feu"] = {
90292,
},
["Item - Warrior T11 DPS 2P Bonus"] = {
90293,
},
["Rage des âges"] = {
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
["Radieux"] = {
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
["Détruire l'arme"] = {
90332,
},
["Faille magmatique"] = {
90333,
90334,
90335,
},
["Grinch Sled"] = {
90336,
},
["Carapace endurcie"] = {
90339,
438706,
},
["Put Them to Rest - Completion Event"] = {
90340,
},
["Delete Plans"] = {
90343,
},
["Cristal lunaire"] = {
90344,
},
["Share Health"] = {
90345,
90346,
94676,
103057,
103058,
109547,
109548,
},
["Jeu"] = {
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
["Fleuve de lave"] = {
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
["Chute de pierre"] = {
90378,
415963,
416023,
416060,
416174,
},
["Quest Complete 28400"] = {
90379,
},
["Falling Dust B"] = {
90380,
},
["Explosion décapante"] = {
90381,
},
["Bad Datas Initialize"] = {
90383,
},
["Zone de rage"] = {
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
274496,
},
["Cœur lunaire"] = {
90393,
},
["Houle marine"] = {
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
},
["Activate Pools"] = {
90409,
},
["Epée ébréchée de Tunadil le Rédempteur"] = {
90410,
},
["Heurtoir fabuleux"] = {
90411,
},
["Talon de botte à volutes"] = {
90412,
},
["Pot de chambre en or"] = {
90413,
},
["Heaume ailé de Martel-Cœur"] = {
90415,
},
["Eject Passenger All"] = {
90416,
},
["Empoisonner les réserves de grain"] = {
90417,
},
["Volcanic Skybox"] = {
90418,
},
["Bouclier pétrifié d'Etoile-de-Fer"] = {
90419,
},
["Jardinière en forme de crâne"] = {
90420,
},
["Bracelet à sequins en jade"] = {
90421,
},
["Enchaînement colossal"] = {
90422,
},
["Figurine de Gahz'rilla"] = {
90423,
},
["Glubtok Transition Invisibility"] = {
90424,
},
["Carried by Cromush"] = {
90427,
},
["Sceptre atal'ai"] = {
90429,
},
["Dent de diablosaure"] = {
90432,
},
["Insecte emprisonné dans l'ambre"] = {
90433,
},
["Frappe lunaire"] = {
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
356686,
},
["Amphore kaldorei"] = {
90451,
},
["Mâchoires de requin antiques"] = {
90452,
},
["Epingle à cheveux en argent et malachite"] = {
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
["Boîte à musique délicate"] = {
90458,
},
["Item - Death Knight T11 DPS 4P Bonus"] = {
90459,
},
["Item - Rogue T11 2P Bonus"] = {
90460,
},
["Miroir de l'âme de Bien-né"] = {
90464,
},
["Plan mortel"] = {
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
["Ensemble de statuettes de prêtre et de druidesse"] = {
90493,
},
["Item - Shaman T11 Restoration 2P Bonus"] = {
90494,
},
["Marées déferlantes"] = {
90498,
193584,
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
["Bouclier ébréché de Horuz Chasse-aux-Corbeaux"] = {
90504,
},
["Item - Shaman T11 Elemental 4P Bonus"] = {
90505,
},
["Bâton brûlé du prêtre de l'Ombre Anund"] = {
90506,
},
["Mange-mort"] = {
90507,
},
["Burning Steppes Guardian Aura (H)"] = {
90508,
},
["Sceptre de Charlga Trancheflanc"] = {
90509,
},
["Chaîne en mithril de Forgehargne"] = {
90518,
},
["Crâne-bâton d'Ombreforge"] = {
90519,
},
["Gnome mécanique"] = {
90521,
90523,
},
["Carapace d'eau"] = {
90522,
103686,
103688,
103744,
124428,
124653,
},
["Explosion d'eau"] = {
90524,
100598,
},
["Protection du dadais"] = {
90546,
},
["Calice des rois de la montagne"] = {
90553,
},
["Dent avec plombage en or"] = {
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
["Couteau sacrificiel drakkari"] = {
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
["Zin'rokh, le Destructeur de mondes"] = {
90608,
},
["Cordon orné de petites perles roses"] = {
90609,
},
["Coffre de minuscules animaux en verre"] = {
90610,
},
["Fiole de cristal craquelée"] = {
90611,
},
["Sceptre de Xavius"] = {
90612,
},
["Carillon à vent kaldorei"] = {
90614,
},
["Fourth and Goal: Character Earthquake"] = {
90615,
},
["Robe de chambre de la reine Azshara"] = {
90616,
},
["Bras de raptor orné de plumes"] = {
90617,
},
["Poisson antique vicieux"] = {
90618,
},
["Enormous Gyreworm State"] = {
90620,
},
["Roi doré"] = {
90621,
},
["Petit scorpion en bronze"] = {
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
["Renardeau"] = {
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
["Too Close Knockback Effect"] = {
90663,
},
["Vortex Water Splash"] = {
90670,
},
["Create Flamefly"] = {
90672,
},
["Bouclier aquatique"] = {
90677,
},
["Bénédiction de Brunaurore"] = {
90679,
90685,
},
["Throw Food Targeting - Murloc"] = {
90681,
},
["Explosion de faon"] = {
90686,
},
["Etendard de bataille des Gardiens de Baradin"] = {
90687,
90718,
},
["Etendard de bataille du Poing de Hurlenfer"] = {
90688,
90725,
},
["Soins de Janet"] = {
90694,
},
["Renovation de Janet"] = {
90696,
},
["Launch Arcane Sphere"] = {
90701,
},
["Châtiment de Janet"] = {
90702,
},
["Répulsion arcanique"] = {
90709,
392075,
},
["Summon Tarren Mill Camera"] = {
90713,
},
["Tarren Mill Camera"] = {
90714,
},
["Maillet du garde de pierre Mur'og"] = {
90720,
},
["Morceau de bougie grise"] = {
90728,
},
["Couteau à viande rouillé"] = {
90730,
},
["Sceptre de Nekros Brise-Tête"] = {
90732,
},
["Vortex Blackout"] = {
90733,
},
["Figurine de loup féroce"] = {
90734,
},
["Champ de restauration"] = {
90736,
},
["Vortex Teleport"] = {
90740,
},
["Fire Patch"] = {
90743,
90751,
90752,
},
["Cancel Vortex Water Splash"] = {
90748,
},
["Gerbe de lave"] = {
90754,
447917,
},
["Purification de la corruption"] = {
90757,
267768,
1295157,
},
["Lames ardentes"] = {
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
["Suc digestif"] = {
90765,
},
["Hovering Anim State"] = {
90766,
},
["Corrosion digestive"] = {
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
["Bouclier incendiaire"] = {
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
["Fouet fielleux"] = {
90831,
},
["Carreau de terre cuite vernie"] = {
90832,
},
["Crâne-hanap"] = {
90833,
},
["Fléchier de l'esprit"] = {
90842,
},
["Coiffure du premier chaman"] = {
90843,
172459,
},
["Prismatique"] = {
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
["Bracelet de cheville à clochettes en or"] = {
90853,
},
["Visionnaire"] = {
90854,
},
["Item - Stacking Spell Power"] = {
90855,
},
["Harpe sculptée en bois exotique"] = {
90860,
},
["Etrange presse-papier en argent"] = {
90861,
},
["Sceptre des nathrezims"] = {
90864,
},
["Appel d’une banshee"] = {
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
["Heure ensorcelante"] = {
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
["Sablier ensorcelant"] = {
90888,
},
["Fureur des Terrestres"] = {
90889,
},
["Item - Proc Crit Rating"] = {
90892,
92054,
92127,
92353,
144202,
},
["Baiser de la mort"] = {
90895,
105582,
151384,
241798,
336133,
345267,
346109,
1303585,
},
["Vrilles de ténèbres"] = {
90896,
90898,
90899,
},
["Regard de la banshee"] = {
90903,
},
["Steaming"] = {
90911,
},
["Quest Credit: Hargoth"] = {
90922,
},
["Quest Credit: Jalara"] = {
90926,
},
["Pacificateur de monde"] = {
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
["Vents morts"] = {
90953,
90985,
90986,
},
["Fourreau d'épée baroque"] = {
90968,
},
["Cancel Invisibility Detection"] = {
90969,
},
["Spirit Absorb"] = {
90971,
},
["Candélabre raffiné en cristal"] = {
90974,
},
["Portrait digne"] = {
90975,
},
["Summon Spiritspeaker"] = {
90977,
},
["Arrivée des Naaru"] = {
90983,
91752,
},
["La dernière relique d'Argus"] = {
90984,
},
["Aiguillon à elekk plaqué"] = {
90987,
},
["Clé complexe de coffre aux trésors"] = {
90988,
},
["Hymne de puissance"] = {
90989,
90992,
},
["Crescendo de souffrance"] = {
90996,
91002,
91003,
},
["Hache barbue de Nifflevar"] = {
90997,
},
["Chant de chagrin"] = {
90998,
},
["Magie redoutable"] = {
91007,
92318,
},
["Scramasax"] = {
91008,
},
["Item - Proc Spell Power On Dmg"] = {
91011,
92319,
},
["Percuteur à silex"] = {
91012,
},
["Racines du temps"] = {
91013,
},
["Agrafe de cape"] = {
91014,
},
["Puissance de l'âme"] = {
91019,
},
["Découverte des faiblesses"] = {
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
163660,
},
["Révélation"] = {
91024,
92320,
137097,
192752,
216744,
285810,
331998,
331999,
332361,
359243,
386150,
413175,
1220772,
},
["Item - Proc Mastery"] = {
91025,
92322,
177085,
177098,
},
["Révélation du cœur"] = {
91027,
92325,
},
["Jugement du cœur"] = {
91041,
92328,
},
["Magie du combat"] = {
91047,
},
["Désigner la cible"] = {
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
["Griffes lacérantes"] = {
91064,
282444,
289560,
454922,
1244632,
},
["Invocation de Mau'ari"] = {
91073,
},
["Feu follet vengeur"] = {
91075,
91076,
},
["Bond affolé"] = {
91077,
200618,
263142,
263143,
357828,
},
["Acide stomacal"] = {
91078,
213242,
},
["Item - Proc Wandering DoT"] = {
91080,
},
["Frénésie de Juju"] = {
91082,
},
["Collier épineux"] = {
91084,
},
["Placer un destructeur de poche gobelin"] = {
91085,
},
["Squelette de proto-drake"] = {
91089,
},
["Update Phase Shift (Current Target)"] = {
91098,
},
["Bile en décomposition"] = {
91099,
167533,
167534,
167535,
},
["Acide d'estomac barbouillé"] = {
91100,
},
["Flot de flammes du lance-flammes"] = {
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
["Boum tectonique"] = {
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
["Empreinte de tentacule de kraken"] = {
91132,
},
["Cadran solaire arachnéen"] = {
91133,
},
["Léviathan"] = {
91135,
179830,
},
["Sagesse du léviathan"] = {
91136,
429221,
},
["Item - Proc Versatility On Crit"] = {
91137,
},
["Larmes purificatrices"] = {
91138,
91139,
91140,
},
["Hymne"] = {
91141,
},
["Hymne harmonieux"] = {
91143,
},
["Chantepluie"] = {
91144,
},
["Infantryman Suicide"] = {
91146,
},
["Bénédiction d'Isiset"] = {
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
["Ame expansive"] = {
91155,
},
["Self Stun Forever - Cower Emote"] = {
91166,
},
["Sceptre de Nezar'Azret"] = {
91170,
},
["Teleport to Yeti Cave"] = {
91178,
},
["Brasier des cieux"] = {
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
["Ame immobilisée"] = {
91184,
92332,
},
["Anneau en rubis infesté"] = {
91188,
},
["Yeti Knockdown"] = {
91190,
},
["Boîte à cœur horrible"] = {
91191,
},
["Motif de lumière"] = {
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
["Corniche à six griffes"] = {
91197,
},
["Sagesse du vétéran"] = {
91198,
},
["Yeti Cave - Teleport Timer Aura"] = {
91204,
},
["Aiguière de sang de jormungar"] = {
91209,
},
["Bande griffonnée du vizir"] = {
91211,
},
["Bénédiction du Dieu très ancien"] = {
91214,
},
["Boîte à secret de Yogg-Saron"] = {
91215,
},
["Kriss en argent de Korl"] = {
91219,
},
["Maillet de guerre d'Œil-Brûlant"] = {
91221,
},
["Gantelets à pointes de Ragenclume"] = {
91223,
},
["Parole de l'impératrice Zoe"] = {
91224,
},
["Sceptre de Barbe-de-Bronze"] = {
91225,
},
["La fille de l'aubergiste"] = {
91226,
94719,
94727,
255210,
},
["Bâton du thane-sorcier Thaurissan"] = {
91227,
},
["Contrecoup désagréable"] = {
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
["Faire exploser les pièges"] = {
91263,
},
["Summon Earthen Ring Gryphon"] = {
91271,
},
["Transition Restricted Enable Flying Mounts"] = {
91276,
},
["Ame ardente"] = {
91277,
144689,
144690,
204754,
216040,
216041,
},
["Chili brûlentrailles"] = {
91278,
91279,
},
["Escorte d'un messager marteau-hardi"] = {
91281,
91282,
},
["Wintergrasp - Active Enable Flying Mounts"] = {
91285,
},
["Ecusson de vaillance de Ramkahen"] = {
91290,
},
["Coquille d'œuf"] = {
91296,
91308,
},
["Invocation de dragonnets"] = {
91297,
93679,
296120,
},
["Cosmetic - Sit (Lower/Upper Body - High/Low Priority) (Anim Kit)"] = {
91298,
},
["Invocation de floraison de feu"] = {
91301,
},
["Summon Frost Blossom"] = {
91302,
},
["Conversion"] = {
91303,
119975,
119980,
140435,
177928,
294956,
295029,
},
["Œuf mystique"] = {
91305,
91306,
91310,
91311,
},
["Ombres moqueuses"] = {
91307,
},
["Sentiment de malaise"] = {
91315,
},
["Vénération"] = {
91317,
},
["Entrée dans le champ de bataille"] = {
91318,
309649,
},
["Œil intérieur"] = {
91320,
92329,
},
["Item - Proc Stacking Versatility"] = {
91321,
92330,
},
["Tache aveugle"] = {
91322,
92331,
},
["Toucher ombreux"] = {
91324,
},
["Vortex d'ombre"] = {
91325,
119927,
119928,
},
["Dévotion tordue"] = {
91331,
},
["Summon Drek'thar/Crew"] = {
91332,
},
["Force athlétique"] = {
91336,
410257,
},
["Amélioration alimentaire"] = {
91338,
},
["Item - Proc Stacking Strength"] = {
91339,
91811,
138758,
},
["Bénédiction du chasse-marée"] = {
91340,
},
["Minuscule araignée de schiste"] = {
91343,
},
["Bataille !"] = {
91344,
},
["Favori"] = {
91345,
},
["Polarisation"] = {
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
["Fatalité"] = {
91355,
135843,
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
["Encouragé"] = {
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
["Œil funeste"] = {
91368,
91370,
},
["Summon Nadun"] = {
91372,
},
["Roue"] = {
91373,
},
["Prouesses au combat"] = {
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
["Transformation en agent du SI:7"] = {
91395,
},
["SI:7 Operative Transform"] = {
91396,
},
["Water!"] = {
91399,
},
["Servir de l'eau"] = {
91400,
},
["Occulter"] = {
91410,
165848,
165849,
246748,
246753,
},
["Décapiter"] = {
91414,
},
["Ping Vehicle"] = {
91417,
104508,
105131,
115050,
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
["Sombre toucher"] = {
91522,
},
["Teleport Harrison"] = {
91534,
91570,
},
["Fire From the Sky Initialize"] = {
91549,
},
["Clés de la voiture de sport"] = {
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
["Invisible Beam"] = {
91553,
93476,
},
["Nuage fétide"] = {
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
["Cartouche du déchiqueteur"] = {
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
["Cartouche de destructeur"] = {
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
["Ravitaillement"] = {
91595,
418332,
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
["Carte du parcours"] = {
91605,
},
["Summon Stormpike Apocalypse"] = {
91608,
},
["Stormpike Apocalypse Camera"] = {
91609,
},
["Serpents de Zakahn"] = {
91614,
},
["Bête altérée"] = {
91615,
},
["Global Thermonuclear War"] = {
91617,
},
["Arcane Barrage (Impact)"] = {
91618,
},
["The Lightning and the Thunder"] = {
91619,
},
["Force Cast Fail Quest"] = {
91621,
},
["Amplifier la magie"] = {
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
["Planter un tournesol"] = {
91646,
},
["Surcharge de totem"] = {
91647,
},
["Planter un cracheur"] = {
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
["Force instable"] = {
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
["Crachat pustuleux"] = {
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
["Création du véhicule du botaniste"] = {
91683,
},
["Trapped Upside Down"] = {
91684,
},
["Flintlocke Cannon Flying Effect"] = {
91685,
},
["Ice Block"] = {
91686,
240133,
},
["Gain de puissance solaire"] = {
91687,
94068,
},
["Création de puissance solaire"] = {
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
["Guider le gobelin gelé"] = {
91698,
},
["Poser une noix de pierre"] = {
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
["Planter une vigne étrangleuse"] = {
91710,
},
["Flintlocke Cannon Trigger 2"] = {
91725,
},
["Charge de faucheur"] = {
91726,
},
["Frappe pressurisée"] = {
91727,
},
["Forcecast Cannon Prep"] = {
91729,
},
["Alliage d'obsidienne"] = {
91731,
},
["Chargé d'énergie"] = {
91733,
},
["En feu !"] = {
91737,
124521,
171065,
405677,
1295869,
1323054,
},
["Explosive Suicide"] = {
91738,
},
["Création d'un zombie"] = {
91739,
},
["Create Goal Stalker"] = {
91740,
},
["Fontaine de la connaissance"] = {
91743,
},
["Ombre de l'âme"] = {
91744,
},
["Coffer of Promise Completion Event"] = {
91746,
91882,
},
["Carillon à vent"] = {
91749,
},
["Jus de soleil pour tricher"] = {
91750,
},
["Vision du premier chaman"] = {
91751,
},
["Dernière relique"] = {
91753,
},
["Recevoir la Bénédiction du Dieu très ancien"] = {
91754,
},
["Murmure"] = {
91756,
170992,
170993,
},
["Poupée préférée de Tyrande"] = {
91757,
},
["Signal Flare Camo"] = {
91758,
105945,
},
["Explosion du Déchique-ciel"] = {
91759,
},
["Subir la transformation"] = {
91760,
},
["Os de transformation"] = {
91761,
},
["Rivière des cent magi"] = {
91762,
},
["Accept Spells"] = {
91763,
},
["See Invis 11"] = {
91764,
},
["See Invis 12"] = {
91765,
},
["Étui à parchemin en argent"] = {
91766,
},
["See Invis 13"] = {
91767,
},
["Croissant d'ombre"] = {
91769,
},
["Signal Flare 01"] = {
91770,
},
["Forme de feu follet"] = {
91771,
144297,
241849,
241980,
242111,
242112,
267275,
267448,
},
["Amulette de feu follet"] = {
91773,
},
["Signal Flare 01 Kill Credit"] = {
91774,
},
["Château de sable"] = {
91775,
},
["Tirisfal Guardian Aura"] = {
91777,
},
["Coups de griffes circulaires"] = {
91778,
1278150,
},
["Statue de chat aux yeux émeraude"] = {
91779,
},
["Collier à scarabée en stéatite"] = {
91780,
},
["Signal Flare 02"] = {
91781,
},
["Petite mosaïque d'oasis"] = {
91782,
},
["Signal Flare 03"] = {
91783,
},
["Signal Flare 02 Kill Credit"] = {
91784,
},
["Poignée de cimeterre ciselée"] = {
91785,
},
["Etrangler la cible"] = {
91786,
},
["Placer les explosifs de Flintlocke"] = {
91787,
},
["Vase canope"] = {
91790,
},
["Esquisse d'un palais du désert"] = {
91792,
},
["Pipe de Franclorn Le Forgebusier"] = {
91793,
},
["Signal Flare 03 Kill Credit"] = {
91794,
},
["Skyshredder Cosmetic Explosion"] = {
91795,
},
["Coup monstrueux"] = {
91797,
},
["Ruée titubante"] = {
91802,
91807,
264951,
264952,
264956,
319266,
},
["Abandon Spell"] = {
91808,
262803,
},
["Pourfendeur"] = {
91810,
},
["Impétueux"] = {
91813,
100803,
},
["Bouclier de la fournaise"] = {
91815,
91819,
1217811,
1217813,
},
["Ragecœur"] = {
91816,
92345,
},
["Three if by Air Completion Event"] = {
91818,
},
["Course contre la mort"] = {
91821,
92342,
129772,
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
["Frisson de la victoire"] = {
91828,
296757,
1240173,
},
["Fixate Targeting"] = {
91831,
97487,
165008,
},
["Fureur brute"] = {
91832,
},
["Item - Proc Stacking Activator (5)"] = {
91833,
},
["Création de goule"] = {
91834,
},
["Fureur forgée"] = {
91836,
384662,
384663,
},
["Rempart putride"] = {
91837,
},
["Summon Molten Slag"] = {
91839,
91841,
91842,
91843,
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
["Poigne mortelle"] = {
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
["Faux de perturbation"] = {
91856,
},
["Générateur de puissance surchargé"] = {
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
["Retour arcanique"] = {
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
["Jusqu'à ce que la mort nous sépare"] = {
91969,
},
["Invocation de légionnaires de Ramkahen"] = {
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
["Placer les explosifs de Tocant"] = {
91976,
},
["Et paf le mariage !"] = {
91977,
},
["Angoisse du mariage"] = {
91979,
},
["Explosion de Tocant"] = {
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
["Instinct de Juju"] = {
91991,
},
["Guérison de Juju"] = {
91992,
},
["Bouclier de l'invocateur"] = {
92001,
},
["Erratique"] = {
92002,
366682,
},
["Vapeur tourbillonnante"] = {
92007,
},
["Vapeur en condensation"] = {
92008,
},
["Vapeur givrante"] = {
92011,
},
["Condensation"] = {
92013,
92017,
92021,
171060,
1300642,
},
["Condenser"] = {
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
["Ténèbres enveloppantes"] = {
92023,
455793,
},
["Poussière évanescente"] = {
92026,
},
["Cancel Trap Aura"] = {
92028,
},
["Mort instantanée d'autres"] = {
92032,
126810,
147153,
},
["Generic Quest Invisibility 7 (Vehicle)"] = {
92034,
},
["Animus de vapeur"] = {
92038,
},
["Fixate OnHit Passive"] = {
92039,
92040,
92041,
},
["Puissance de focalisation"] = {
92045,
},
["Quest Invisibility Detection 11"] = {
92046,
102613,
105098,
105674,
},
["Conducteur d'ombre"] = {
92051,
92053,
},
["Prophète funeste"] = {
92052,
92087,
144201,
},
["Équipement détecté !"] = {
92055,
},
["Summon Cenarius Event Camera"] = {
92064,
},
["Clé finale"] = {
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
},
["Agile"] = {
92071,
107947,
109714,
109715,
116710,
126554,
},
["Noyau de gravité"] = {
92075,
92076,
},
["Firing Squad Completion Event"] = {
92082,
},
["Gaz de peste"] = {
92084,
247450,
247569,
249013,
262252,
279769,
279776,
282199,
282242,
282614,
},
["Grâce"] = {
92085,
92089,
92090,
},
["Item - Proc Stacking Agility"] = {
92086,
92105,
138757,
},
["Grâce du héraut"] = {
92088,
},
["Lifebinder Foci - Off"] = {
92092,
},
["Œil de la vengeance"] = {
92094,
92096,
},
["Item - Proc Agility On Crit"] = {
92095,
92097,
},
["Vitesse de la pensée"] = {
92098,
92099,
},
["Décoction nocive"] = {
92100,
},
["Rivière de la mort"] = {
92104,
},
["Carnage insouciant"] = {
92108,
},
["Lifebinder Foci - Red"] = {
92109,
},
["Nefarious Conductor Linked"] = {
92110,
},
["Élixir de cauchemar"] = {
92113,
},
["Item - Proc Increased Attack Power"] = {
92114,
},
["Lifebinder Foci - Twilight"] = {
92115,
},
["Embrasement"] = {
92118,
92119,
92121,
92128,
92129,
92131,
92134,
99919,
101589,
165979,
199087,
199093,
203282,
218806,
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
361219,
371757,
393787,
393789,
393790,
407780,
411942,
411944,
411948,
420212,
421931,
421932,
428598,
428600,
428601,
443594,
1214181,
1254336,
1254338,
1254756,
1270918,
},
["Vanessa's Blackout Aura"] = {
92120,
},
["Enigme"] = {
92123,
219247,
219335,
},
["Vil complot"] = {
92124,
92349,
},
["Distordu"] = {
92126,
92351,
300310,
},
["Summon Ysera"] = {
92130,
99881,
},
["Circle of Life Preparation"] = {
92132,
},
["Summon Jarod"] = {
92133,
},
["Summon Presence of Cenarius"] = {
92136,
},
["Summon Goldrinn"] = {
92138,
},
["Bâton d'Ammunae"] = {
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
["Balafre ardente"] = {
92144,
183268,
1249338,
},
["Pendentif de la tempête de scarabées"] = {
92145,
},
["Tempête de scarabées"] = {
92146,
94037,
94038,
},
["Alexstrasza Humanoid Transform"] = {
92147,
},
["Sceptre d'Azj'Aqir"] = {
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
["Char d'assaut qiraji bleu marine"] = {
92155,
},
["Cancel Phase - Zone-Specific 02"] = {
92156,
},
["Poser une bombe citrouille"] = {
92157,
},
["Restore All Mana"] = {
92158,
},
["Trajet sur la taupe mécanique de Pépin"] = {
92160,
92161,
92247,
},
["Préparé mentalement"] = {
92162,
},
["Cimeterre du sirocco"] = {
92163,
},
["Item - Proc Mastery Rating"] = {
92164,
95878,
144204,
},
["Carapace durcie"] = {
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
},
["Save Current HP"] = {
92167,
},
["Anneau de l'enfant-empereur"] = {
92168,
},
["Flammes cauchemardesques"] = {
92169,
92171,
},
["Set Saved HP"] = {
92170,
},
["Grande robustesse"] = {
92172,
},
["Adaptation carcinisée"] = {
92174,
92175,
},
["Calen Humanoid Transform"] = {
92178,
},
["Plaque en plomb"] = {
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
["Robustesse fabuleuse"] = {
92186,
92187,
1256126,
},
["Maître des lames"] = {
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
["Duelliste"] = {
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
["Souvenir d'invincibilité"] = {
92213,
92357,
},
["Image d'immortalité"] = {
92222,
},
["Création d'une aberration"] = {
92228,
},
["Cosmetic - Yellow Arrow (Mod Aura Vision 1)"] = {
92230,
},
["Palefroi spectral"] = {
92231,
},
["Transfert tectonique"] = {
92233,
},
["Item - Proc Dodge Below 35%"] = {
92234,
},
["Virage du ver"] = {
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
["Bande d'explosion"] = {
92245,
},
["Appel à la vie"] = {
92249,
},
["Tempête de cristal"] = {
92251,
92265,
92300,
92301,
92305,
92306,
197798,
},
["Force : 90"] = {
92252,
},
["Force : 70"] = {
92253,
},
["Résilience augmentée (400)"] = {
92254,
},
["Intelligence 90"] = {
92255,
92260,
},
["Intelligence 70"] = {
92256,
92261,
},
["Agilité : 90"] = {
92257,
},
["Agilité : 70"] = {
92258,
},
["Casque de plongée multi-usage de Pépin"] = {
92263,
},
["Item - Collecting Mana"] = {
92272,
},
["Surbrillance du cracheur"] = {
92276,
},
["Spark"] = {
92279,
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
},
["Deathwing Appears"] = {
92313,
},
["Worshipping Linked"] = {
92314,
},
["Poney gonflable d'urgence"] = {
92317,
92335,
},
["Player Summon Camel Aura"] = {
92323,
},
["Summon Camel"] = {
92324,
},
["Invocation d'un fantassin mort"] = {
92336,
},
["Invocation d'un grunt mort"] = {
92337,
},
["Summon the Captain"] = {
92338,
},
["Obtenir des graines de vigne étrangleuse"] = {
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
["Protection d'Alexstrasza"] = {
92367,
},
["Summon Brann"] = {
92368,
},
["The Heart of the Matter Accept"] = {
92369,
},
["Orc Carrying Horde Crate"] = {
92372,
},
["Rayon de vie"] = {
92374,
},
["Cyclone Effect"] = {
92377,
},
["Ride Magma Vehicle"] = {
92378,
92379,
},
["+5k Gardiens de Baradin"] = {
92385,
},
["-5k Gardiens de Baradin"] = {
92386,
},
["Curing Ivveron"] = {
92388,
},
["Page de guilde"] = {
92395,
92396,
},
["Héraut de guilde"] = {
92397,
92398,
},
["Déflagration de vie"] = {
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
["Magma en fusion"] = {
92424,
92425,
},
["Obtenir des graines de gèlanium"] = {
92434,
},
["Create Random Freezya Sack"] = {
92435,
},
["Magma Trap Throw To Location"] = {
92438,
},
["Planter un gèlanium"] = {
92440,
},
["Souffle de gèlanium"] = {
92441,
},
["Cenarius Entrance Dummy"] = {
92444,
},
["Forcecast Magma Trap Throw"] = {
92489,
},
["Rayon de mort"] = {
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
},
["Bombe sonar"] = {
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
},
["Empoisonné"] = {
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
},
["Cancel Iverron Mod Aura Vision"] = {
92570,
},
["Invocation de Morsure de la nature"] = {
92573,
},
["Cannon Dead Fire State"] = {
92574,
},
["Quest - Break Icicle"] = {
92577,
},
["Portail vers Andorhal"] = {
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
},
["Mana récupéré"] = {
92596,
},
["Sonar Aggro"] = {
92599,
},
["Faire détoner le mana"] = {
92601,
},
["Fin du cauchemar"] = {
92603,
},
["Adrénaline"] = {
92604,
93822,
97238,
185997,
235667,
262200,
},
["Création d'une abomination"] = {
92606,
},
["Destroy Shield"] = {
92607,
138903,
},
["Etouffe"] = {
92608,
135442,
},
["Cancel Nightmare Elixir"] = {
92609,
},
["Chaudron de bataille"] = {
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
["Backslash Targeting"] = {
92620,
},
["Éclair de feu du Crépuscule"] = {
92621,
},
["Lames mortelles"] = {
92622,
},
["Life Savings: Last Chance Yacht Boarding Mortar - Cover"] = {
92629,
},
["Last Chance Yacht Boarding Mortar"] = {
92633,
},
["Grand chaudron de bataille"] = {
92652,
92654,
92688,
92712,
},
["Player Summon Gyrocopter Aura"] = {
92675,
93052,
},
["Odieux"] = {
92677,
},
["Flacon de combat"] = {
92679,
},
["Explorateur"] = {
92682,
},
["Harcèlement !"] = {
92685,
},
["Full Ride Credit"] = {
92686,
},
["Accès de colère"] = {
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
["Sprint de dispersion"] = {
92711,
},
["Imprégné d'ombre"] = {
92716,
92749,
},
["Tentacle One"] = {
92718,
},
["Tentacle Two"] = {
92719,
},
["Vil rata"] = {
92720,
92724,
92732,
92737,
92741,
},
["Objets enflammés"] = {
92733,
92742,
92743,
92744,
92745,
},
["Objets explosifs"] = {
92734,
},
["Création de gardien Eau-Plate"] = {
92767,
},
["Placer une Toquante de Ricket"] = {
92786,
},
["Churning Dirt"] = {
92788,
},
["Explosion d'une formation de cristaux"] = {
92789,
},
["Summon Alabster Crystal"] = {
92791,
},
["Brouillard d'ombre"] = {
92792,
102054,
126433,
126443,
},
["Canon de Krazz"] = {
92793,
},
["Échange d’âme"] = {
92795,
312084,
312087,
312088,
347655,
386951,
399680,
},
["Rafale de griffes"] = {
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
["Maîtrise du levé"] = {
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
["Éclair de décharge électrique"] = {
92814,
},
["Flame Breath"] = {
92815,
},
["Créer une batterie"] = {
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
["Boire la bouteille noire"] = {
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
["Tranchoir du Crépuscule"] = {
92851,
92852,
},
["Espionnage"] = {
92857,
306000,
1227171,
1227199,
1262722,
},
["Placer un obélisque"] = {
92862,
93023,
93024,
93030,
},
["Obélisque"] = {
92871,
1252098,
1252633,
},
["Romance saumâtre"] = {
92895,
},
["Crazy Goggles"] = {
92906,
},
["Ping Brann"] = {
92911,
},
["Faveur de la Lieuse-de-Vie"] = {
92916,
},
["Slime Imbued"] = {
92917,
},
["Coup de grâce"] = {
92918,
318102,
409931,
1266472,
},
["Summon Vermillion Vanguard"] = {
92932,
},
["Entaille vicieuse"] = {
92933,
152043,
169783,
306694,
306695,
306697,
1232216,
},
["Coup de poing féroce"] = {
92935,
},
["Pebble Escort Credit"] = {
92936,
},
["Dureté"] = {
92937,
},
["Transpercer à la rapière"] = {
92945,
},
["Mutagène"] = {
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
["Faille du Crépuscule"] = {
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
["Déflagration de la faille"] = {
93019,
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
286090,
286114,
297567,
},
["Summon Twilight Sentry"] = {
93029,
93034,
93035,
},
["Éclair fracassant du Crépuscule"] = {
93044,
},
["Miasme de désespoir"] = {
93045,
},
["Camouflage sournois"] = {
93046,
162512,
},
["Souffle de peste"] = {
93050,
287537,
288482,
315077,
315081,
},
["Réalité changeante"] = {
93055,
},
["Turn into Invisible Camera"] = {
93066,
},
["Get Our Boys Back Dummy"] = {
93072,
},
["Eaux d'Elune"] = {
93073,
},
["Puissance des terrestres"] = {
93074,
},
["Murmure du djinn"] = {
93075,
},
["Secrets des Tol'vir"] = {
93076,
},
["Carte des architectes"] = {
93077,
},
["Vengeance des Marteaux-hardis"] = {
93078,
},
["Plan d'urgence sombrefer"] = {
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
},
["Gourdin à nerf"] = {
93082,
},
["Burgy Blackheart's Pirate Hat"] = {
93083,
},
["Tunnel vers la ville des Ombreforge"] = {
93084,
93087,
},
["Tunnel vers le Domicile"] = {
93085,
93088,
},
["Tunnel vers l'entrée"] = {
93086,
93089,
},
["Tied to a Chair"] = {
93090,
},
["Beau chapeau de Burgy Cœur-noir"] = {
93095,
},
["Regain de vie"] = {
93097,
345497,
},
["Obtenir de l’engrais"] = {
93100,
},
["Fertilizer"] = {
93101,
},
["Création d’engrais"] = {
93102,
},
["Muscles de Juju"] = {
93150,
},
["Fureur de Juju"] = {
93157,
},
["Gel de Juju"] = {
93164,
},
["Documents du Crépuscule"] = {
93167,
},
["Cosmetic - Stun Permanent (Freeze Anim - other)"] = {
93199,
110550,
},
["Étreinte de la Lumière"] = {
93215,
95216,
186934,
239646,
247237,
253111,
253216,
412791,
423664,
423665,
423682,
425011,
425014,
452693,
1304508,
1304524,
1304525,
1304526,
1304529,
},
["Joute contre les moulins à vent"] = {
93224,
93225,
},
["Dernier souffle"] = {
93229,
180712,
183991,
183993,
270723,
277944,
322967,
322968,
443446,
1266500,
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
["Cor du traître"] = {
93248,
},
["Frappe du dromadaire"] = {
93249,
93252,
},
["Création d'un obélisque"] = {
93253,
},
["Completion Event - Alliance"] = {
93268,
},
["Rage de Dormus"] = {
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
["Carapace de feu"] = {
93276,
},
["Trombe cinglante"] = {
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
131468,
131592,
},
["Completion Event - Horde"] = {
93302,
},
["Vaporisation"] = {
93306,
141355,
141415,
141426,
141492,
141493,
141494,
231856,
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
["Drake de grès"] = {
93326,
},
["Ensevelir"] = {
93327,
218142,
},
["Fiole des sables"] = {
93328,
},
["Bear Roar"] = {
93330,
},
["Givre tourbillonnant"] = {
93331,
93340,
},
["Voile glacial"] = {
93335,
388716,
388717,
388858,
},
["Gardien de combustion"] = {
93336,
},
["Champion de Ramkahen"] = {
93337,
},
["Swagger Walk"] = {
93338,
},
["Champion du Cercle terrestre"] = {
93339,
},
["Champion des Gardiens d'Hyjal"] = {
93341,
},
["Zuni Lvl 1 Trigger Aura"] = {
93342,
},
["After-Market Burners"] = {
93346,
},
["Champion de Therazane"] = {
93347,
},
["Représailles ardentes"] = {
93352,
},
["Open Tesseract Effect"] = {
93361,
},
["Champion du clan Marteau-Hardi"] = {
93368,
},
["Tesseract Arc"] = {
93369,
},
["Blackout Timing Aura"] = {
93374,
},
["Contrôle du démon"] = {
93375,
93376,
},
["Rupture du Crépuscule"] = {
93377,
93378,
93379,
},
["Touché par le froid"] = {
93381,
},
["Teleport to New Twilight Highlands Start"] = {
93390,
},
["Fermer l'octachore"] = {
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
["Éclat solaire"] = {
93402,
96789,
99626,
129885,
129979,
164815,
197630,
255795,
292711,
419798,
},
["Teleport Away"] = {
93416,
},
["Parangon de vertu"] = {
93417,
93418,
},
["Update Zone Auras"] = {
93425,
118854,
245418,
269632,
309742,
309743,
344479,
},
["Umbranse Arc"] = {
93427,
},
["Etat d'Umbranse"] = {
93429,
},
["Eclipse Visual (Solar)"] = {
93430,
},
["Eclipse Visual (Lunar)"] = {
93431,
},
["Attaque fouisseuse"] = {
93433,
95711,
95714,
361873,
},
["Chaussettes de bébé nain"] = {
93440,
},
["Collier avec pendentif d'Elune"] = {
93441,
},
["Éclat de bois pétrifié"] = {
93442,
},
["Ver velouté étrange"] = {
93443,
},
["Vaisselle raffinée de Scalp-rouge"] = {
93444,
},
["Retour auprès de Haleh"] = {
93445,
},
["Raise Undead"] = {
93446,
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
["Mini XT de Landro"] = {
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
["Sursis à l'exécution"] = {
93468,
93706,
96988,
97145,
},
["Sandstorm"] = {
93470,
},
["Cosmetic - Shoot"] = {
93474,
168050,
},
["Canon anti-personnel"] = {
93478,
},
["Brasier enflammé"] = {
93484,
93485,
},
["Avaler"] = {
93489,
},
["Algues"] = {
93490,
93491,
},
["Sillage dévastateur"] = {
93494,
93495,
},
["Cosmetic - Throw Axe"] = {
93496,
},
["Charge de bulles"] = {
93497,
93498,
},
["Flammes liées"] = {
93499,
93539,
},
["Échappée marine"] = {
93502,
93504,
},
["Eoin's Keg"] = {
93503,
},
["Invocation de mixture de givre"] = {
93505,
},
["Barrage au pistolet"] = {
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
["Écraseur cramoisi"] = {
93524,
},
["Jet de cristal"] = {
93525,
93526,
179913,
193128,
203041,
219162,
408541,
408542,
408550,
},
["Secousse cramoisie"] = {
93528,
93529,
},
["Charge rubis"] = {
93531,
},
["Tranchant de schiste"] = {
93540,
},
["Bouclier de schiste"] = {
93541,
},
["Rupture de glace"] = {
93548,
93549,
93552,
},
["Rafale du Crépuscule"] = {
93551,
95362,
456751,
},
["Fureur du Vol crépusculaire"] = {
93554,
},
["Forcecast Cannon Camera"] = {
93555,
},
["Manteau de pierre"] = {
93561,
94965,
},
["Invocation de toxine mystérieuse"] = {
93562,
93563,
93695,
},
["Explosion du mécanisme"] = {
93569,
},
["Coagulant toxique"] = {
93572,
93599,
93617,
},
["Toxic Catalyst"] = {
93573,
93594,
93607,
},
["Fureur des sables"] = {
93574,
93575,
93576,
94941,
94946,
},
["Summon Frost Instruction Bunny"] = {
93577,
},
["Sables du temps"] = {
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
["Glyptogeddon"] = {
93592,
93595,
93596,
},
["Lâcher la tortue"] = {
93593,
},
["Pistols Visual Passive"] = {
93597,
},
["Charge pointue"] = {
93598,
},
["En boule"] = {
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
["Pousser la tortue"] = {
93604,
},
["Violente onde de choc"] = {
93610,
93760,
148810,
148815,
314191,
314193,
340134,
},
["Souffle noir"] = {
93611,
93612,
94633,
94635,
},
["Regard envoûtant"] = {
93620,
94662,
94663,
94664,
94682,
96137,
},
["Empalement"] = {
93622,
355526,
436348,
445864,
449857,
450172,
451572,
1253879,
1265152,
1265842,
1266621,
1303354,
1303357,
},
["Drake tacheté"] = {
93623,
},
["Balles maudites"] = {
93629,
},
["Feu de camp sinistre"] = {
93636,
},
["Annihilateur kor'kron"] = {
93644,
},
["Ride Sullah's Caravan"] = {
93649,
},
["Hymne nuptial"] = {
93653,
93715,
},
["Guérison de la chair pourrie"] = {
93654,
},
["Coagulation totale !"] = {
93660,
},
["Two Tents Completion Event"] = {
93684,
},
["Frappe malfaisante"] = {
93685,
},
["Catalyseur toxique"] = {
93689,
},
["Bouclier du perfide"] = {
93693,
93722,
196186,
196187,
},
["Generic Quest Invisibility 29 (Vehicle)"] = {
93696,
},
["Invocation de mixture empoisonnée"] = {
93697,
},
["Invocation de goules assoiffées de sang"] = {
93707,
93709,
93714,
93727,
},
["Douleur insupportable"] = {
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
["Ecrabouillage"] = {
93738,
183494,
},
["M. Boustifs"] = {
93739,
93748,
},
["Venaison séchée"] = {
93741,
},
["Parchemin runique de puissance"] = {
93743,
},
["Saut de M. Boustifs"] = {
93746,
},
["Compliments de Benêt"] = {
93749,
},
["Explosive Sheep State"] = {
93751,
},
["Jet de rocher"] = {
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
["Enclos à pygmée de Sullah"] = {
93753,
},
["Griffe du ciel"] = {
93756,
},
["Forme de sombre archange"] = {
93757,
93766,
},
["Harnacher un dromadaire"] = {
93759,
},
["Poing de Cho'Gall"] = {
93764,
},
["Appât à hyène"] = {
93770,
},
["Egalisation du point de vue"] = {
93773,
},
["Invocation de givre"] = {
93780,
93781,
93782,
},
["Invocation d'une chope imprégnée"] = {
93785,
},
["Invocation d'air"] = {
93786,
93787,
93788,
},
["Invocation de terre"] = {
93789,
93790,
93792,
},
["Oreiller"] = {
93791,
},
["Chope imprégnée"] = {
93793,
},
["Hydromel béni"] = {
93794,
},
["Champion de Hurlevent"] = {
93795,
},
["Invocation d'ombre"] = {
93796,
93797,
93798,
},
["Taper sur les tambours gueules-de-dragon"] = {
93800,
},
["Souffler dans le cor marteau-hardi"] = {
93801,
},
["Piqué désarçonnant"] = {
93802,
},
["Stone Dragon Dismount Me Ping"] = {
93803,
},
["Stone Drake Dismount Me Ping Aura"] = {
93804,
},
["Champion de Forgefer"] = {
93805,
},
["Champion de Darnassus"] = {
93806,
},
["Générateur d'arc-en-ciel"] = {
93809,
95224,
},
["Calamité"] = {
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
["Champion de l'Exodar"] = {
93811,
},
["Petite flamouche"] = {
93813,
},
["Bubulle"] = {
93815,
122748,
168922,
412389,
437600,
439954,
},
["Champion de Gilnéas"] = {
93816,
},
["Vroum l'escargot"] = {
93817,
},
["Lizzy"] = {
93818,
},
["Champion de Gnomeregan"] = {
93821,
},
["Tournesol chantant"] = {
93823,
},
["Champion d'Orgrimmar"] = {
93825,
},
["Champion des Sombrelances"] = {
93827,
},
["Champion de Lune-d’Argent"] = {
93828,
},
["Champion de Baille-Fonds"] = {
93830,
},
["Bénédiction de Cho'gall"] = {
93835,
},
["Lanterne enchantée"] = {
93836,
93841,
},
["Lampe magique"] = {
93837,
93843,
},
["Géode en élémentium"] = {
93838,
},
["Écraser les champignons"] = {
93839,
},
["Piétiner les champignons"] = {
93840,
},
["Se moquer des champignons"] = {
93842,
93845,
},
["Renforcement impie"] = {
93844,
},
["Pleurer les champignons"] = {
93846,
},
["Fuir les champignons"] = {
93847,
},
["Attaquer les champignons"] = {
93848,
},
["Sauter sur les champignons"] = {
93849,
},
["Faire exploser les champignons"] = {
93850,
},
["Broyer les champignons"] = {
93851,
},
["Mot de honte"] = {
93852,
},
["Cosmetic - Multicolor Ghost Aura"] = {
93853,
},
["Invocation d'un esprit worgen"] = {
93857,
},
["Summon Spirit of Odo the Blindwatcher"] = {
93858,
93859,
93860,
93864,
},
["Update Zone Auras and Phase Shift"] = {
93862,
105318,
105815,
108387,
120004,
129394,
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
294870,
},
["Ruée spectrale"] = {
93914,
195986,
195996,
197852,
197853,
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
},
["Ravage spectral"] = {
93928,
93930,
},
["Breuvage de guerre"] = {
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
["Ombres aveuglantes"] = {
93952,
},
["Voile maudit"] = {
93956,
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
["Lumière du soleil"] = {
93968,
202918,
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
["Coup de crâne"] = {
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
},
["Dragon Transform Aura"] = {
94008,
94094,
},
["Tour"] = {
94022,
126259,
353661,
422318,
422319,
1213783,
},
["Summon Harrison Swing Vehicle"] = {
94023,
},
["Reverse Cast Ride Seat 1 (CURRENT TARGET)"] = {
94024,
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
["Lancer le fusil de Schnottz"] = {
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
},
["Reverse Cast Ride S4 (DEMON CREATOR)"] = {
94065,
98816,
},
["Mortibus"] = {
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
["Champion du clan Gueule-de-dragon"] = {
94158,
},
["Flacon de l’eau courante"] = {
94160,
},
["Cancel Doomsday Messenger"] = {
94161,
},
["Flacon de l'eau courante"] = {
94162,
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
["Invocation d'un esprit lupin"] = {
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
["Grow"] = {
94214,
120782,
},
["Place Swoop Egg"] = {
94215,
},
["Cancel Wedding Auras"] = {
94216,
},
["Twilight Skies: Main Squadron Loop Sound"] = {
94217,
},
["Sac à dos lance-flamme de Ducran"] = {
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
["Summon Clone"] = {
94243,
94273,
94537,
94573,
97244,
97631,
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
["Protecteur des innocents"] = {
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
["Forme modifiée"] = {
94293,
97709,
},
["Shadow Port"] = {
94294,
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
["Invocation d'un Draeneï"] = {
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
["Entraver un dromadaire"] = {
94428,
},
["Wild Camel Master Script"] = {
94429,
},
["Dromadaire sauvage capturé"] = {
94431,
94435,
94437,
},
["Captured Wild Camel"] = {
94432,
94436,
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
["Portail de la canonnière"] = {
94442,
},
["Arrival of the Naaru - summon naaru"] = {
94443,
},
["Arrival of the Naaru - summon visual"] = {
94444,
},
["Invocation du seigneur de guerre Krogg"] = {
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
["Invocation de Mathias Shaw"] = {
94461,
},
["Champion de Fossoyeuse"] = {
94462,
},
["Champion des Pitons-du-Tonnerre"] = {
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
["Tentacule mort"] = {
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
["Bénédiction de Cho'Gall"] = {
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
["Ride Vehicle"] = {
94507,
94586,
94587,
94672,
96812,
115560,
115631,
120059,
127740,
127827,
129862,
130811,
137338,
161545,
162738,
163906,
164314,
173426,
173437,
183944,
183982,
184568,
188403,
188424,
188533,
188718,
188730,
190316,
192056,
192550,
198178,
268221,
273368,
275201,
275701,
276783,
276788,
276789,
276796,
276799,
276801,
278246,
278445,
278448,
278449,
278450,
278452,
279845,
279846,
280415,
280472,
280929,
280930,
282828,
283406,
283807,
283851,
283852,
283853,
283854,
284609,
285832,
286660,
289030,
289080,
289085,
289086,
289087,
289331,
289332,
290169,
307344,
368031,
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
["Boire une potion de mana"] = {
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
["Fiasco-plasma"] = {
94549,
},
["Holy Light Targeting"] = {
94556,
},
["CLIQUEZ-MOI"] = {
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
["Condensateur électrostatique"] = {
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
},
["Stun Self"] = {
94563,
191863,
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
["Summon Brann Bronzebeard"] = {
94575,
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
},
["Invocation d'un jeune drake de pierre"] = {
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
["Invocation de feu"] = {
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
["Tol Barad Victory"] = {
94665,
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
["Eject Passenger 3"] = {
94673,
95204,
290115,
},
["Despawn Expedition Event [INTERNAL]"] = {
94684,
},
["Camel Tow Completion"] = {
94685,
},
["Eaux de longue-vision"] = {
94687,
},
["Danse des épées"] = {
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
["Tranche-gorge en élémentium"] = {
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
["Écrase-cervelle en élémentium forgé"] = {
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
["Rêve de destruction"] = {
94743,
},
["Soignesprit"] = {
94744,
317796,
327571,
346172,
},
["Morte-soie"] = {
94745,
},
["Power Torrent (DND)"] = {
94746,
},
["Hurricane (DND)"] = {
94747,
},
["Ether électrifié"] = {
94748,
},
["Achievement Check"] = {
94756,
124356,
124979,
125625,
125724,
134232,
178604,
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
["Fuite de carburant de fusée"] = {
94794,
},
["Transform: Camel Dust Pile"] = {
94799,
},
["Dusty Suicide"] = {
94824,
},
["Breuvage de seigneur du Feu"] = {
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
["Camera Shake"] = {
94955,
151230,
151232,
151239,
151240,
220434,
252041,
},
["Teleport to Baradin Hold"] = {
94963,
},
["Avertissement de fermeture du bastion de Baradin"] = {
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
["Déguisement d'œuf"] = {
95035,
},
["Invocation d’un choye-œufs de Ruche'Ashi"] = {
95036,
},
["Romo's Generic Summon Trigger (Radius 0050)"] = {
95037,
},
["Vision par-delà la vision"] = {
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
["Petit de Rhea"] = {
95185,
},
["Téléportation vers le Trône des quatre vents désactivée"] = {
95200,
},
["Téléportation au bastion du Crépuscule désactivée"] = {
95201,
},
["Téléportation vers la Descente de l'Aile noire désactivée"] = {
95202,
},
["Irradiated (NPC)"] = {
95205,
},
["Réducteur de Torsaclef"] = {
95227,
},
["L’œuf se casse"] = {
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
["Quake"] = {
95317,
95318,
},
["Ground Rupture"] = {
95321,
},
["Cooldown: Creature Special 1 (5s)"] = {
95323,
143813,
290733,
},
["Tête explose"] = {
95328,
},
["Epaisse couche de rouille"] = {
95330,
},
["Elementium Bulwark"] = {
95331,
},
["Elementium Spike Shield"] = {
95333,
95334,
95336,
},
["Paralyze"] = {
95341,
95343,
95344,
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
["Purification des Arcanes"] = {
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
["Lava Bomb"] = {
95422,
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
["Périscope"] = {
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
["+3 en minage"] = {
95521,
},
["Coup de feu"] = {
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
["Vengeance de VanCleef"] = {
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
["Colonne de lumière"] = {
95660,
},
["Boire toutes les bouteilles"] = {
95662,
},
["Mélange instable"] = {
95663,
130154,
294847,
294856,
461756,
461760,
1246605,
},
["Mount Speed Mod: Advanced Swimming Mount"] = {
95664,
},
["Clear Invis Detection"] = {
95670,
},
["La marque sombre"] = {
95671,
},
["La grande vague"] = {
95672,
},
["Faveur des Flots noirs"] = {
95675,
},
["See Invis"] = {
95676,
},
["Seuil d'interruption de peur augmenté"] = {
95677,
},
["Au plus profond de la nuit"] = {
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
["Puits de gravité gnome"] = {
95705,
},
["Coffer of Promise Initialize - from gossip"] = {
95708,
},
["Mending (DND)"] = {
95709,
},
["Ciblage des rayons-X"] = {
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
["Ré-engagement"] = {
95732,
},
["Tempête de lames (main gauche)"] = {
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
["Énergie de l'éclipse"] = {
95746,
},
["Player Summon Camera"] = {
95747,
},
["Battlecamera Threat [INTERNAL]"] = {
95748,
},
["Résurrection de Pierre d'âme"] = {
95750,
},
["Despawn All Summons LAB [INTERNAL]"] = {
95752,
},
["Forcecast Despawn All Summons LAB [INTERNAL]"] = {
95753,
},
["Topaze de braise obstinée"] = {
95754,
},
["Topaze de braise transparente"] = {
95755,
},
["Topaze de braise resplendissante"] = {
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
["Agonie et tourment"] = {
95762,
},
["Téléportation vers la salle du mât"] = {
95770,
},
["Téléportation vers la fonderie"] = {
95771,
},
["Téléportation vers le navire"] = {
95772,
234580,
},
["Artillery Setup Aura"] = {
95785,
},
["Bébé sélénien"] = {
95786,
95909,
243333,
243348,
244869,
247428,
247429,
},
["Mini Ragnaros"] = {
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
["Cho'gall corrompu"] = {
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
},
["Vashj'ir Vehicle Water Breathing Aura"] = {
95833,
},
["Worgen Enabler Cheat [INTERNAl]"] = {
95834,
},
["Annuler Respiration aquatique"] = {
95835,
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
["Nettoyeur de bonbons"] = {
95853,
},
["Téléportation du personnage-joueur"] = {
95856,
129947,
137541,
139936,
140740,
141259,
141311,
170303,
170392,
217765,
246089,
272114,
305326,
305597,
316718,
319082,
347277,
347295,
},
["Téléportation du personnage-joueur - HORDE"] = {
95857,
},
["Update Auras"] = {
95863,
140428,
},
["Start Quest: Good News... Bad News"] = {
96232,
},
["Ouverture du coffre de la Horde englouti"] = {
95864,
},
["Collage cadavérique en suspension"] = {
95868,
},
["Foudre en bouteille"] = {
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
["Aimant à météores"] = {
95871,
},
["Flammes immortelles"] = {
95872,
},
["Item - Proc Crit Rating - hw"] = {
95873,
},
["Mots incendiaires"] = {
95874,
223956,
235007,
235008,
},
["Etincelle au cœur"] = {
95875,
},
["Chanson de La-La"] = {
95877,
},
["Estomac du dévoreur"] = {
95879,
},
["Montre d'émissaire"] = {
95880,
},
["Cadeau d'Omarion"] = {
95881,
},
["Mandibule du seigneur-du-dessous"] = {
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
["Création d'un cachet azurécaille"] = {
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
["Coup de griffes"] = {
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
["Ramasser un bébé sabre-d’hiver"] = {
95954,
97178,
105245,
105246,
},
["Ramasser un bébé de Berceau-de-l’Hiver"] = {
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
["Agent extincteur"] = {
95964,
96022,
},
["Cancel Flight Aura with Parachute"] = {
95965,
},
["Rage récente"] = {
95966,
},
["Nourrir le bébé sabre-d'hiver"] = {
95968,
95994,
},
["Invocation du bébé de Berceau-de-l’Hiver"] = {
95971,
},
["Soulagé"] = {
95987,
},
["Vénération de la flamme"] = {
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
["Préparation au lancement"] = {
96003,
},
["Téléportation vers Fossoyeuse"] = {
96005,
100027,
},
["Téléportation vers Hurlevent"] = {
96006,
100028,
133568,
135384,
192757,
208514,
298252,
},
["Cosmetic - Sleep Zzz Breakable"] = {
96007,
120703,
131727,
133131,
140387,
159510,
159689,
185095,
261948,
265075,
273800,
281690,
371465,
381960,
382051,
432356,
1253974,
1301067,
1304131,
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
["Nettoyage du fouissement"] = {
96013,
},
["Despawn Burrow"] = {
96015,
},
["Retour à la maison"] = {
96017,
234229,
271747,
272495,
272496,
274249,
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
["Invocation de la Sanssaint"] = {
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
["Lavage"] = {
96040,
1247051,
1284084,
},
["Touché par une boule puante !"] = {
96041,
},
["+12 à la compétence de pêche"] = {
96043,
},
["Renaissance embrasée"] = {
96047,
101363,
101378,
},
["Assembler le jouet sabre-d’hiver"] = {
96048,
},
["Lancer le jouet sabre-d’hiver"] = {
96059,
},
["Wintersaber Toy - Signal to Cub"] = {
96060,
},
["Dismount Taxi Poof (Cosmetic)"] = {
96086,
},
["Nourri"] = {
96087,
123803,
},
["Explosion pyrotechnique de mageffroi"] = {
96088,
},
["Incinérer l'homme d'osier"] = {
96090,
},
["Décret de la Dame noire"] = {
96092,
96165,
},
["Wintersaber Toy State"] = {
96093,
},
["Look for Children - Make them Run"] = {
96094,
},
["Chercher les enfants"] = {
96095,
},
["Porte un jouet sabre-d’hiver"] = {
96096,
},
["Siphonner le naphte"] = {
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
["Glousser"] = {
96116,
},
["[DND] Toss Stink Bomb Credit"] = {
96117,
},
["Ramasser des noix de coco"] = {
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
["Déploiement de la bouée"] = {
96125,
96132,
},
["Samuelson tué"] = {
96126,
},
["Murgouilla brûlant"] = {
96133,
},
["Wrynn tonic"] = {
96145,
},
["Garrosh frappé"] = {
96146,
},
["Serveur infiltré"] = {
96147,
},
["Augmentation de la portée de Sarments"] = {
96148,
},
["Wyrmrest Guardian: Instant Kill Flame Breath"] = {
96150,
},
["Informations de l’espion du Crépuscule"] = {
96151,
},
["Accuser un invité"] = {
96153,
},
["Etourdissement furieux"] = {
96154,
},
["Sauveur de familier"] = {
96159,
},
["Résolution de Grisetête"] = {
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
["Coquille d'œuf corrompu"] = {
96173,
},
["Portal Effect: Orgrimmar"] = {
96177,
278496,
},
["Portal Effect: Stormwind"] = {
96178,
278492,
},
["Imprisoned Trigger [INTERNAL]"] = {
96180,
},
["Faerie Circle Base"] = {
96181,
},
["Don du cœur"] = {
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
["Toile de Deuillevent"] = {
96198,
96199,
},
["Chuchoter à celui qui me contrôle"] = {
96200,
},
["Swabbing Duty: Credit (Cheating)"] = {
96202,
},
["Autographe de Garrosh"] = {
96205,
},
["Emote State - ReclinedMount"] = {
96214,
},
["Ame de diamant"] = {
96219,
},
["Invocation d'un flammide boute-flammes"] = {
96221,
},
["Traînée de boute-flammes"] = {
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
["Emeraude de rêve vive"] = {
96226,
},
["Familier hanneton"] = {
96233,
},
["Familier chien"] = {
96234,
},
["Familier renard"] = {
96235,
},
["Familier singe"] = {
96236,
},
["Familier araignée de schiste"] = {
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
["Arcanum d'intelligence vicieuse"] = {
96245,
},
["Arcanum d'agilité vicieuse"] = {
96246,
},
["Arcanum de force vicieuse"] = {
96247,
},
["Twilight Totem Despawn"] = {
96248,
},
["Calligraphie supérieure d'intelligence vicieuse"] = {
96249,
},
["Calligraphie supérieure de force vicieuse"] = {
96250,
},
["Calligraphie supérieure d'agilité vicieuse"] = {
96251,
},
["Pierre d'alchimiste volatile"] = {
96252,
},
["Pierre d'alchimiste de vif-argent"] = {
96253,
},
["Pierre d'alchimiste vibrante"] = {
96254,
},
["Diamant ombresprit agile"] = {
96255,
},
["Diamant ombresprit réverbérant"] = {
96256,
},
["Diamant ombresprit ardent"] = {
96257,
},
["Invocation de nova tombe-ciel"] = {
96260,
},
["Earthquake Camera Shake - Only Seen By Caster"] = {
96274,
96275,
},
["Pause - Effet de la corde"] = {
96276,
},
["Pause - S’enfuit"] = {
96277,
},
["Cosse de bouture"] = {
96278,
},
["Vanessa Cosmetic Bomb State"] = {
96280,
},
["Explosion de poudre"] = {
96283,
},
["+1 à la compétence de pêche"] = {
96285,
},
["Ligne de pêche renforcée"] = {
96286,
},
["Zéro régénération de mana"] = {
96301,
},
["Voir les étincelles de la sonnette"] = {
96302,
},
["Enfant de Tortolla"] = {
96303,
97984,
},
["Médaillon hanté de Kalytha"] = {
96312,
},
["Invocation du bateau Fortune-du-pot"] = {
96315,
},
["Élixir de résurrection de Zanzil"] = {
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
["Formule de brûlure du givre"] = {
96325,
96331,
96449,
96844,
},
["Lucky Bucket Trigger 01"] = {
96327,
},
["Tourment toxique"] = {
96328,
},
["Pierre de foyer de héros"] = {
96333,
},
["Pierre de foyer de vétéran"] = {
96334,
},
["Gaz de cimetière de Zanzil"] = {
96335,
96338,
96339,
},
["Trait vaudou"] = {
96346,
},
["Tonique terrible"] = {
96348,
},
["Summon Firebeak Enabler"] = {
96352,
},
["Aura de portail d'Hyjal"] = {
96353,
},
["Rênes ignifugés"] = {
96354,
},
["[DND] Quest Credit - Wickerman"] = {
96355,
},
["Lancer la quête"] = {
96356,
180189,
180190,
180191,
180194,
180201,
180206,
220423,
227326,
231367,
235106,
235665,
235715,
235716,
235722,
235858,
236050,
236051,
236052,
236053,
254294,
264733,
273245,
273250,
275292,
278113,
281532,
284076,
285241,
285242,
285244,
285249,
310656,
321200,
321201,
325496,
326143,
337925,
349792,
444445,
},
["Jeux de guerre"] = {
96357,
},
["Création d'un œuf d'Hakkar"] = {
96358,
},
["Création d'un parchemin d'Hakkar"] = {
96359,
},
["Summon Firebeak Vehicle"] = {
96360,
},
["Caisse archéologique"] = {
96362,
},
["Bain de vapeur"] = {
96372,
},
["Fleur-de-flammes"] = {
96375,
96376,
167351,
167353,
},
["Effet de portail : Gnomeregan"] = {
96380,
},
["Invocation d'esprit vaudou"] = {
96418,
},
["Larmes de sang"] = {
96422,
96435,
96438,
96439,
96440,
},
["Fouet de l’angoisse"] = {
96423,
},
["Brain of Iso'rath Kill Credit"] = {
96428,
},
["Fiery Barrier (DND)"] = {
96431,
},
["Dent cassée"] = {
96432,
},
["Saut thermique"] = {
96441,
96443,
98132,
98506,
98574,
98832,
101848,
101852,
},
["Sombre léthargie"] = {
96446,
},
["Tonique toxique"] = {
96454,
},
["Chaudron toxique"] = {
96456,
},
["Vague d’agonie"] = {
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
["Poche thermale"] = {
96463,
},
["Murmures de Hethiss"] = {
96466,
96469,
},
["Invocation d'une bête de vase"] = {
96474,
},
["Lien toxique"] = {
96475,
96476,
96477,
96478,
},
["Empreintes boueuses identifiées"] = {
96479,
},
["Aura du seigneur sanglant"] = {
96480,
},
["Drainer le chaudron rouge"] = {
96486,
},
["Drainer le chaudron vert"] = {
96487,
},
["Drainer le chaudron bleu"] = {
96488,
},
["Déflagration toxique"] = {
96489,
126330,
},
["Raptor razzashi cuirassé"] = {
96491,
},
["Vengeance de l’esprit"] = {
96493,
96494,
115549,
},
["Fire Portal Visual"] = {
96495,
},
["Présence de Malorne"] = {
96498,
101376,
},
["Panthère zulienne rapide"] = {
96499,
},
["Faucon-dragon amani"] = {
96503,
},
["Punting Season: Child of Tortolla On Interact"] = {
96504,
},
["Trajet en bécane de location"] = {
96505,
},
["Avertissement pré-effet des vents"] = {
96508,
},
["Souffle de Hethiss"] = {
96509,
96744,
96752,
96753,
},
["Sac de fournitures"] = {
96510,
447392,
},
["Bénédiction du dieu-serpent"] = {
96512,
97019,
},
["Petit gland en colère"] = {
96514,
},
["Flaque de larmes acerbes"] = {
96515,
96520,
96521,
96754,
96755,
96756,
},
["Téléportation de Potuyère"] = {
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
["Invocation de la Balle en argent X-831"] = {
96526,
},
["Cosmetic - Entangling Roots Visual (Large, Instant)"] = {
96527,
},
["Sanctuaire de Bethekk"] = {
96528,
},
["Thermal Pocket Visual State"] = {
96529,
},
["Éveil primordial"] = {
96530,
96892,
1250701,
},
["Rage des anciens"] = {
96531,
96896,
129427,
},
["Yeux de serpent"] = {
96533,
141967,
275846,
275858,
275863,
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
["Appel d'un kodo de bât 3"] = {
96548,
},
["Mot de Hethiss"] = {
96560,
},
["Invocation de Gidwin Nattes-d’Or"] = {
96564,
},
["Summon Kodo Part 3"] = {
96566,
},
["Plaie béante"] = {
96569,
96570,
97355,
97357,
},
["Bébé panthère"] = {
96571,
},
["Poison du serpent"] = {
96572,
},
["Mascotte assise ou couchée"] = {
96573,
},
["Familier assoupi (sans Z)"] = {
96577,
429519,
},
["Invocation de l’amiral Corne-de-Mer"] = {
96584,
},
["Invocation de Maximillian de Comté-du-Nord"] = {
96585,
},
["Invocation de Linken"] = {
96586,
},
["Invocation de Tony Deux-Défenses"] = {
96587,
},
["Invocation du grand seigneur de guerre Cromush"] = {
96588,
},
["Invocation du nécrogarde Darnell"] = {
96589,
},
["4.1 - ZG Event Phase - Bwemba"] = {
96591,
},
["Coup vengeur"] = {
96593,
},
["Invocation de Zen'Kiki"] = {
96595,
},
["Invocation de Paletress"] = {
96596,
},
["Invocation de Norsala"] = {
96597,
},
["Invocation Mrgl-Mrgl"] = {
96598,
},
["Invocation de Mog'dorg"] = {
96599,
},
["Invocation de Nat Pagle"] = {
96600,
202775,
},
["Invocation de Benêt"] = {
96601,
},
["Remove Dodge/Parry"] = {
96602,
},
["Invocation de Vanira"] = {
96603,
},
["Invocation de Tarenar"] = {
96604,
},
["Invocation du Bondisseur"] = {
96606,
},
["Invocation de Theldurin"] = {
96607,
},
["Invocation de Minelor"] = {
96608,
},
["Invocation de Gurgthock"] = {
96610,
},
["Invocation de Johnny La Classe"] = {
96611,
},
["Invocation de Fugace"] = {
96612,
},
["Aide de Bwemba"] = {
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
["Invocation de Choluna"] = {
96622,
157942,
170413,
},
["Invocation d'Hemet"] = {
96623,
},
["Invocation de Xylem"] = {
96624,
},
["Invocation de Vargoth"] = {
96625,
},
["Invocation de Lan'dalock"] = {
96626,
},
["Invocation de Chromie"] = {
96627,
},
["Invocation de Calder"] = {
96628,
202264,
202548,
},
["Invocation de Hobart"] = {
96629,
},
["[ph] Bwemba Cleanse Serpent Poison 2"] = {
96630,
},
["Venoxis Ult Cosmetic Missile"] = {
96634,
},
["Venin sanglant"] = {
96637,
96638,
96842,
97099,
97110,
1284208,
1284210,
1284470,
1290178,
},
["Recherche"] = {
96643,
102222,
102223,
102225,
134656,
166330,
179341,
179343,
179787,
208755,
208765,
210986,
215011,
258665,
259487,
263249,
265602,
265608,
265609,
265611,
265612,
285910,
289700,
292458,
292472,
301946,
304887,
309513,
312265,
319053,
319090,
324243,
326881,
327700,
331218,
331220,
340626,
343348,
349924,
359845,
359881,
359882,
359883,
370300,
381410,
383419,
398208,
404647,
404658,
411566,
442126,
472833,
1213822,
1225738,
1226635,
1242632,
1268691,
1290260,
1290360,
},
["En manque de venin"] = {
96653,
1302018,
1302078,
},
["Embuscade de la Lame-Ardente"] = {
96655,
96656,
96692,
},
["Réveiller les cauchemars"] = {
96658,
},
["Force Cast Summon Burning Blade"] = {
96659,
},
["Filet de la Lame-Ardente"] = {
96661,
},
["Invoquer et monter Tourbillon"] = {
96663,
},
["Voler le chariot de la caravane de Mor'shan"] = {
96664,
},
["Sand Vortex w/Whirlwind Anim"] = {
96665,
},
["Enlever Balgor Fouette-jarret"] = {
96677,
96701,
},
["Ecoulement venimeux"] = {
96678,
96680,
96681,
96685,
136644,
},
["4.1 - ZG Event - FL/Bam - Summon Venoxis"] = {
96695,
},
["Poussée de la foudre"] = {
96697,
418592,
447982,
},
["Summoned Entrance Effect"] = {
96705,
},
["Attaque de gelée !"] = {
96706,
},
["Air to Ground Lightning Visual"] = {
96708,
96709,
},
["Bouclier réflecteur 2"] = {
96715,
245170,
},
["Invocation d'Ohgan"] = {
96717,
},
["Défaire le filet de la Lame-Ardente"] = {
96719,
},
["Etat attaque de gelée"] = {
96720,
},
["Ordres d'Ohgan"] = {
96721,
96722,
},
["Réanimer Ohgan"] = {
96724,
},
["Fin de l’attaque de la gelée"] = {
96726,
},
["Ohgan Heart Visual"] = {
96727,
},
["Feu de brousse"] = {
96728,
96731,
260564,
260566,
260569,
260570,
270835,
271227,
420422,
421883,
426836,
429940,
430958,
},
["Feindre la mort permanent (Étourdi)"] = {
96733,
108806,
135781,
},
["Empêcher les gardiens d’attaquer"] = {
96734,
},
["Generic Quest Invisibility Detection 11"] = {
96737,
105362,
},
["Heurt dévastateur"] = {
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
["Appel d'un kodo de bât 4"] = {
96750,
},
["4.1 - ZG Event Phase - Cat Hunter"] = {
96751,
},
["Guise of the Venom Priestess"] = {
96759,
},
["Faire signe au garde d'honneur"] = {
96763,
},
["Placer les fleurs"] = {
96765,
},
["Tir ombreux"] = {
96767,
},
["Furnace Fire Visual"] = {
96769,
97407,
97408,
99667,
99669,
},
["Signaler le conseiller Belgrum"] = {
96770,
},
["4.1 - ZG Event - Nessingwary - Big Cat Knockdown"] = {
96773,
},
["4.1 - ZG Event - Nessingwary - Big Cat Root"] = {
96775,
},
["Carnage"] = {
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
156472,
156619,
163586,
165699,
175315,
175321,
202922,
244106,
244122,
255299,
274977,
292348,
323020,
323043,
329875,
329906,
341440,
344941,
344944,
356924,
356925,
372474,
383154,
458752,
459269,
459283,
},
["Faire signe à Malfurion Hurlorage"] = {
96787,
},
["Mor'shan Delivery Credit"] = {
96788,
},
["Implorer la bénédiction"] = {
96790,
97559,
126297,
},
["Lancer de poison"] = {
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
["Rune de feu de Xylem"] = {
96801,
96808,
},
["Bénédiction de Bethekk"] = {
96802,
},
["Mixture bouillonnante"] = {
96804,
},
["Signal to Malfurion Stormrage 2"] = {
96805,
},
["Malfurion vous donne des ailes !"] = {
96807,
},
["Tiki Torch Visual"] = {
96811,
96994,
97377,
},
["Rune de givre de Xylem"] = {
96813,
96814,
},
["Rune d’ombre de Xylem"] = {
96815,
96816,
},
["Lichette de Landro"] = {
96817,
},
["Bébé sabre-de-nuit"] = {
96819,
},
["Spirit's Vengeance Cancel"] = {
96821,
},
["Generic Quest Invisibility Detection 12"] = {
96823,
},
["Feu de la fournaise"] = {
96824,
97375,
100613,
100614,
283529,
},
["Croissance mystérieuse"] = {
96825,
1296484,
},
["Rochers roulants"] = {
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
["Rocher explosif"] = {
96836,
},
["Rolling Boulders Search Effect"] = {
96839,
},
["Sillage de fusée"] = {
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
["Contenu du chariot jouet"] = {
96850,
},
["4.1 - ZG Event - Nessingwary - Summon Big Cat Vehicle - Force"] = {
96852,
},
["Brûlure tiki"] = {
96859,
96861,
},
["[DND] Launch Quest"] = {
96862,
},
["Invocation d'un cerf-volant dragon"] = {
96863,
96866,
},
["Utiliser le lot de deux cerfs-volants dragons"] = {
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
["Feu focalisé"] = {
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
["Bouclier réflecteur 3"] = {
96877,
},
["Remove See Quest Invis 10"] = {
96878,
149131,
},
["Poids d'une plume"] = {
96879,
96881,
97117,
},
["Vider la balance"] = {
96880,
},
["Yeux tiki"] = {
96885,
},
["Condensateur de foudre à pulsation variable"] = {
96887,
97119,
},
["Soins de l’escouade"] = {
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
["Poisson délicieux"] = {
96894,
96895,
},
["Viande délicieuse"] = {
96897,
},
["4.1 - ZG Event - Nessingwary - Summon Dirt Mound"] = {
96906,
},
["Gémissement de chagrin"] = {
96909,
},
["Affameur"] = {
96910,
97126,
},
["Pointevenin"] = {
96912,
},
["Ombres incendiaires"] = {
96913,
150615,
150616,
},
["Feu zanzili"] = {
96914,
96916,
},
["4.1 - ZG Event - Nessingwary - Create Direhammer's Boots"] = {
96915,
},
["Carapace de Tooga"] = {
96919,
},
["Yeux d'Occu'thar"] = {
96920,
96931,
96932,
97004,
97005,
},
["Courroux de Némésis"] = {
96922,
},
["Puissance titanesque"] = {
96923,
211740,
214938,
},
["Appareil de Khaz'goroth"] = {
96924,
},
["Invocation d’un volant de la Lame-Ardente"] = {
96925,
},
["4.1 - ZG Event - Nessingwary - Summon Kilnara (Gossip)"] = {
96926,
},
["Bénédiction du Façonneur"] = {
96927,
96928,
96929,
},
["4.1 - ZG Event - Nessingwary - Summon Kilnara"] = {
96933,
},
["Bénédiction de Khaz'goroth"] = {
96934,
97127,
},
["Regard d'Occu'thar"] = {
96942,
96946,
97028,
97029,
},
["Rouet du destin"] = {
96945,
96947,
97129,
97130,
},
["Ouverture d’une faille"] = {
96959,
96964,
96970,
96971,
97320,
},
["Bois de Malorne"] = {
96960,
},
["Spirale de barrage"] = {
96961,
},
["Focalisation nécromantique"] = {
96963,
97132,
},
["The Power of Malorne: Summon Stag"] = {
96965,
},
["Brasier de vie"] = {
96966,
97136,
},
["Œil de la puissance flamboyante"] = {
96967,
97137,
},
["Destruction d'Occu'thar"] = {
96968,
},
["The Power of Malorne: Stag Light Visual"] = {
96969,
},
["Broken Ground Animkit"] = {
96974,
},
["Restabilisateur de matrice"] = {
96976,
97138,
},
["Matrice restabilisée"] = {
96977,
96978,
96979,
97139,
97140,
97141,
116591,
},
["Calice d’accélération"] = {
96981,
97143,
},
["Scintillement des empreintes boueuses"] = {
96982,
},
["4.1 - ZG Event - RC/GG - Summon Bloodlord Mandokir"] = {
96983,
98003,
98477,
98478,
},
["Hypnotisé"] = {
96985,
},
["Etat rideau de givre"] = {
96986,
},
["Explosion de la bête de vase"] = {
96989,
},
["The Power of Malorne: Guardian's Staff Lightning"] = {
96990,
},
["The Power of Malorne: Guardian's Staff Launch"] = {
96991,
},
["Reste reclus"] = {
96993,
},
["Eye of Occu'thar Visual"] = {
96995,
},
["Défenseur du camp rebelle"] = {
96998,
96999,
97011,
97828,
97904,
97917,
98023,
98466,
},
["Flamme yogique"] = {
97000,
97001,
},
["Appel d'Anachronos"] = {
97006,
},
["Marque du seigneur de Feu"] = {
97007,
97146,
450325,
},
["Quintessence embrasée"] = {
97008,
97176,
},
["Graine ancienne pétrifiée"] = {
97009,
97177,
},
["Essence de la flamme éternelle"] = {
97010,
97179,
},
["Bâton du gardien"] = {
97012,
},
["Suicide mystérieux"] = {
97013,
243260,
346847,
},
["Gub à la pêche"] = {
97014,
},
["Cosmetic - Rope (Base -> Right Hand)"] = {
97015,
},
["Grand méchant vaudou"] = {
97016,
133892,
133896,
133898,
255775,
258233,
},
["Manger un cône de froid"] = {
97020,
97602,
},
["Hôte adapté"] = {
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
},
["Chaînes d'Hakkar"] = {
97022,
97091,
},
["Masque d'elfe de sang (F)"] = {
97026,
},
["Masque d'elfe de sang (H)"] = {
97030,
},
["Sunder Rift Visual"] = {
97031,
},
["Masque de Draeneï (F)"] = {
97033,
},
["Masque de Draeneï (H)"] = {
97034,
},
["Masque de Naine"] = {
97035,
},
["Sunder Rift Periodic Visual Effect"] = {
97036,
},
["Artéfact maudit"] = {
97040,
97060,
},
["Masque de Nain"] = {
97054,
},
["Masque de Gnome (F)"] = {
97055,
},
["Masque de Gnome (H)"] = {
97056,
},
["Masque de gobeline"] = {
97057,
},
["Masque de gobelin"] = {
97058,
},
["Masque d'Humaine"] = {
97059,
},
["Masque d'Humain"] = {
97061,
},
["Masque d’Elfe de la nuit (F)"] = {
97062,
},
["Masque d’Elfe de la nuit (H)"] = {
97063,
},
["Tempérament"] = {
97064,
98958,
},
["Briser l'artéfact"] = {
97065,
},
["Venin suintant"] = {
97079,
99130,
1300603,
1300605,
},
["Portail maudit"] = {
97081,
},
["Anachronos Vision Initialize"] = {
97090,
},
["Masque tiki effrayant"] = {
97095,
100315,
},
["Masque d'Orque"] = {
97096,
},
["Masque d'orc"] = {
97097,
},
["Venom Totem Beam Center"] = {
97098,
},
["Ruby Rides Vehicle"] = {
97101,
},
["Friandise pour Rubis"] = {
97102,
},
["Masque de Taurène"] = {
97107,
},
["Masque de Tauren"] = {
97108,
},
["Masque de Trollesse"] = {
97109,
},
["Masque de Troll"] = {
97111,
},
["Masque de morte-vivante"] = {
97112,
},
["Masque de Mort-vivant"] = {
97113,
},
["Masque de worgen (F)"] = {
97115,
},
["Masque de worgen (H)"] = {
97116,
},
["Egg Satchel"] = {
97118,
98924,
98955,
99264,
},
["Bouclier de venin"] = {
97122,
},
["Fire Attacker Portal"] = {
97124,
},
["Plume de feu"] = {
97128,
98734,
98761,
},
["Grand masque de citrouille effrayant"] = {
97133,
},
["Chapeau de sorcière effrayant"] = {
97134,
},
["Children's Costume Aura"] = {
97135,
},
["Masque de citrouille effrayant"] = {
97144,
},
["Masque de Murloc (F)"] = {
97150,
},
["Appel d'un esprit"] = {
97152,
},
["Clean Up Stink Bomb Quest Credit"] = {
97157,
},
["Masque de Murloc (H)"] = {
97159,
},
["Masque de Naga (F)"] = {
97162,
},
["Masque de Naga (H)"] = {
97163,
},
["Masque d'ogresse"] = {
97165,
},
["Masque d'ogre"] = {
97166,
},
["Masque de Vrykule"] = {
97167,
},
["Apparition de revenant du feu"] = {
97168,
},
["Masque de Vrykul"] = {
97169,
},
["Zone morte"] = {
97170,
97171,
97600,
101360,
135147,
137226,
137227,
137228,
137229,
137230,
137231,
137232,
159952,
},
["Ombres d'Hakkar"] = {
97172,
97173,
},
["Powder Keg TEST"] = {
97175,
},
["Gaz vert"] = {
97180,
},
["Fil de toile d’araignée"] = {
97182,
97196,
98148,
98149,
98153,
98623,
100535,
134531,
192703,
218072,
218203,
},
["L’appétit d’un bébé - Terminé"] = {
97188,
},
["hotfixmejjs5"] = {
97200,
},
["Tissage de toile ardente"] = {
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
["Explosion à l’impact"] = {
97206,
},
["Animation (planer)"] = {
97207,
},
["Hakkar se libère"] = {
97209,
},
["Grimfeather Kill Credit"] = {
97214,
},
["Coulée de magma"] = {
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
["Trajet en fusorail"] = {
97227,
},
["Appel du vol"] = {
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
["Plume de la reine oiseau"] = {
97241,
97324,
100893,
},
["Call the Flock: Summon Goldwing Hawk"] = {
97242,
},
["Piétinement de lave"] = {
97243,
337556,
338367,
},
["Call the Flock: Fly"] = {
97249,
},
["Bouclier de l'âme"] = {
97250,
231388,
232761,
},
["Invocation d'Anachronos"] = {
97251,
},
["Invocation d'un veilleur du temps"] = {
97257,
},
["New Class Passive Resource Transform"] = {
97263,
},
["Centré"] = {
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
["Piétinement commotionnant"] = {
97282,
102306,
223206,
},
["Shade Visual"] = {
97285,
},
["Présence surnaturelle"] = {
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
["Invocation d'un esprit tordu"] = {
97297,
97302,
},
["Flot de lave"] = {
97306,
100516,
119433,
119434,
142650,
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
["Invocation d'un kidnappeur amani"] = {
97316,
},
["Cueilli au vol"] = {
97318,
177132,
},
["Drain de l’essence de l’esprit"] = {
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
["Bouclier de flammes instable"] = {
97329,
97333,
},
["Unstable Flame Shield Visual"] = {
97331,
},
["Masque de sous-prêtre"] = {
97332,
},
["Neutraliseur de chaudron"] = {
97337,
},
["Champion de guilde"] = {
97340,
97341,
},
["HMC - Test Spell"] = {
97343,
},
["Vents intenses"] = {
97344,
},
["Treants Aflame"] = {
97345,
},
["Vents dévorants"] = {
97346,
},
["Orphelin orc sous contrôle"] = {
97353,
},
["Hippogriffe gardeflamme"] = {
97359,
},
["4.1 - ZG Event - FL/Bam - Summon Venoxis - Force Cast"] = {
97365,
},
["Invocation de vents dévorants"] = {
97366,
},
["4.1 - ZG Event - FL/Bam - Summon Venoxis - Gossip Trigger"] = {
97367,
},
["Attaque d’araignée"] = {
97369,
},
["Piqûre d'araignée"] = {
97370,
},
["Rocketway Quest Credit"] = {
97376,
},
["Faire signe à dame Sylvanas"] = {
97381,
},
["Signal to Lady Sylvanas 2"] = {
97382,
},
["Faire signe à l'ambassadeur Tristesoleil"] = {
97384,
},
["Broyer des plantes"] = {
97386,
97603,
},
["Cheval de poste"] = {
97390,
},
["Barre d'attache de la compagnie"] = {
97394,
},
["Utiliser la barre d'attache de la compagnie"] = {
97401,
},
["Cheval de la barre d'attache de la compagnie"] = {
97402,
},
["Sortie volontaire"] = {
97405,
97661,
97928,
98154,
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
["Barrière fragile"] = {
97417,
},
["Chevaucher un Kobold avide"] = {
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
["Invocation d'un Kobold avide"] = {
97423,
},
["Suspension de Kilnara"] = {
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
["Faucon de feu sang-pur"] = {
97493,
},
["Faucon de gangrefeu"] = {
97501,
},
["Courant rafraîchissant"] = {
97502,
97505,
377270,
377272,
448441,
},
["Cocon braisetoile"] = {
97503,
97535,
97539,
},
["Délai d’éjection super court"] = {
97504,
},
["[DND] 4.1 - ZG Event - Flight"] = {
97506,
98026,
},
["Éclair de poison bouillant"] = {
97515,
},
["Bénédiction d'Aessina"] = {
97517,
},
["Invocation d’un druide d'Hyjal capturé"] = {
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
["Techniques de Nalorakk"] = {
97531,
},
["Dégâts de cocon braisetoile"] = {
97532,
},
["Boss Emote Anachronos 07"] = {
97533,
},
["Ping Azeroth"] = {
97534,
},
["Déluge de lave"] = {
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
["Azeroth incendié"] = {
97546,
},
["Summon Azeroth Burning"] = {
97548,
},
["Parler/Dire"] = {
97553,
},
["Utiliser la pyrite"] = {
97554,
},
["Pyrite"] = {
97555,
473841,
473857,
473883,
473885,
},
["Faucon de feu corrompu"] = {
97560,
},
["Invocation d’une Gardienne de l’ombre"] = {
97561,
100541,
100542,
100543,
100544,
},
["Boss Emote Anachronos 08"] = {
97563,
},
["Piège à chaînes de garde"] = {
97564,
},
["Piège à chaînes"] = {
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
["Flamme de bougie kobold"] = {
97571,
276422,
},
["Lava Burster Base"] = {
97572,
},
["Class Specific Boss Emote"] = {
97573,
},
["Techniques défensives 360"] = {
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
["Raptor sauvage"] = {
97581,
},
["4.1 - ZG Event - Bravo Company Tech"] = {
97582,
},
["Bwemba Broadcast"] = {
97585,
},
["Chaînes du gardien"] = {
97586,
97607,
97991,
97994,
97996,
},
["Porte le bâton de Nozdormu"] = {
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
["Regard de l’esprit guerrier"] = {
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
["Auto alpha"] = {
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
["Invocation de Pyrachnis"] = {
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
["Vers de sang"] = {
97627,
97628,
97630,
195679,
197531,
198494,
282157,
},
["[DND] 4.1 - ZG Evet - Cat Hunter Spawn Check"] = {
97632,
},
["Invocation de Tarecgosa"] = {
97633,
98201,
99808,
99871,
100013,
},
["Summon Camera"] = {
97635,
97718,
98065,
98567,
102493,
102805,
105971,
},
["Bébé de Berceau-de-l’Hiver"] = {
97638,
},
["Ride Vehicle - Seat 2"] = {
97641,
},
["Vents circulaires"] = {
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
["Brûlé"] = {
97664,
102045,
102056,
102057,
134647,
156404,
269943,
282207,
318090,
323044,
417518,
},
["Completion Aura"] = {
97669,
},
["Baume enchanté"] = {
97670,
},
["Attaque d’ombre"] = {
97676,
169634,
176510,
177117,
189526,
189537,
189641,
200331,
200333,
200555,
206459,
206460,
222889,
225184,
226091,
283442,
313994,
404415,
407796,
407797,
407801,
407856,
408160,
443162,
461814,
1253316,
1254236,
1254935,
1261726,
1264748,
1296054,
1296055,
},
["Conclusion Timer Aura"] = {
97677,
},
["Forme de félin enflammé"] = {
97678,
},
["Forme de scorpion enflammé"] = {
97679,
},
["Force Cast Summon Orphan (A)"] = {
97680,
},
["Force Cast Summon Orphan (H)"] = {
97683,
},
["Force de la flamme"] = {
97684,
315480,
315481,
315537,
},
["Invocation d’un lynx amani"] = {
97686,
},
["Ciblage de gel instantané"] = {
97693,
},
["Periodic Ping Aura"] = {
97695,
},
["Ring Out Achievement"] = {
97696,
97697,
},
["Fumée volcanique"] = {
97699,
},
["Rage de Ragnaros"] = {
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
["Œil intemporel"] = {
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
},
["Flashback Screen Effect"] = {
97715,
},
["Invocation d'Arygos"] = {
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
["Rune de protection des flammes"] = {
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
["Invocation d’un enrageflamme délié"] = {
97733,
},
["Summon Unbound Flamerager Aura"] = {
97734,
},
["Noyau instable"] = {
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
["Direction spirituelle"] = {
97749,
1250818,
1293772,
1293784,
},
["Renforcement solaire"] = {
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
["Projection de lave"] = {
97774,
97775,
375247,
375251,
388296,
458636,
458638,
},
["Jeune flagellant"] = {
97779,
},
["Lance-fusée"] = {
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
["Explosion du noyau solaire"] = {
97820,
},
["Touché par le Vide"] = {
97821,
150930,
159078,
166166,
177303,
186135,
200921,
203500,
277754,
281184,
294623,
299171,
300743,
303898,
313198,
313228,
407430,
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
["Griffes ardentes"] = {
97884,
99002,
},
["Central Flame Protection Shield"] = {
97885,
},
["Protection de Vieille-Branche"] = {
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
["Invocation d'une destruction née du feu"] = {
97935,
},
["[DND] Bwemba Root"] = {
97936,
},
["Deathwing Transform"] = {
97939,
},
["Arygos Transform"] = {
97940,
},
["Feu de la tour"] = {
97943,
97944,
},
["4.1 - ZG Event - Bwemba Says - Location [DND]"] = {
97946,
},
["4.1 - ZG Event - Bwemba Says - Location (Bunny)[DND]"] = {
97947,
},
["Rapporter le drapeau"] = {
97952,
},
["Filet enchevêtré"] = {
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
["Pulsation de puits aérifère"] = {
97963,
97966,
97968,
98579,
98586,
98835,
101851,
},
["Puits aérifère"] = {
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
["Gloire des Zandalari"] = {
97969,
97970,
97971,
97972,
},
["Sanctifier"] = {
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
["Bénédiction de Zandalar"] = {
97977,
},
["Enable Tower Assault Unit Frame"] = {
97982,
},
["Plaque tectonique"] = {
97987,
},
["Secousse mineure"] = {
97988,
},
["Suicide (No Log, Very Bloody, No Red State)"] = {
97997,
},
["Periodic Bloody Explosion Self Fear Suicide"] = {
97998,
},
["Scintillement de toile pernicieuse"] = {
97999,
},
["Appel ancestral"] = {
98000,
274738,
302904,
303075,
},
["Jet de flammes"] = {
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
1295806,
},
["Défenseur de Grom'gol"] = {
98004,
98005,
98009,
98011,
98012,
98013,
98022,
98470,
},
["Cachet de feu"] = {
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
["Totem de lien d'esprit"] = {
98007,
98008,
},
["Naissance volcanique"] = {
98010,
99570,
},
["Cachet de givre"] = {
98015,
},
["Lien d'esprit"] = {
98017,
98020,
98021,
110548,
136763,
136765,
144226,
144227,
242479,
},
["Cachet de mort"] = {
98018,
},
["Cachet brisé"] = {
98024,
98028,
98037,
98039,
},
["See Kalecgos"] = {
98029,
},
["Boire du magma"] = {
98034,
},
["Déluge de flammes"] = {
98036,
248358,
},
["Forlorn Spire Assault Credit"] = {
98041,
},
["Flamme de vie"] = {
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
["Injection de flammes"] = {
98054,
98059,
},
["Emergency Extraction Initialize"] = {
98061,
},
["Racines fumantes"] = {
98064,
98078,
100643,
100658,
},
["Ping 01"] = {
98074,
},
["Gambettes"] = {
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
["Plantes destructrices"] = {
98103,
},
["Summon Portal 00 (MAIN)"] = {
98105,
},
["Souffle de Lylagar"] = {
98106,
98107,
98110,
98111,
},
["Summon Portal 01"] = {
98113,
},
["Invocation d’un gland"] = {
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
["Invocation d’un fragment de Rhyolith"] = {
98135,
98136,
},
["Javelot tranchant"] = {
98137,
98139,
99077,
99078,
99101,
99198,
},
["Rayon du Crépuscule"] = {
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
["Canalisation de suppliant"] = {
98141,
},
["Invocation d’un flagellant de feu"] = {
98144,
98212,
98220,
98298,
},
["[DND] 4.1 - ZG Event - Bwemba Float Aura"] = {
98145,
},
["Invocation d'élémentaires de roche"] = {
98146,
},
["Invocation d'un feu follet"] = {
98151,
153013,
153029,
},
["Emergency Extraction Triggered Script"] = {
98152,
},
["Piège de magma"] = {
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
["Attrapé"] = {
98169,
205044,
217969,
271918,
346909,
444432,
444436,
1251414,
},
["Kalecgos Beam Impact"] = {
98173,
},
["Arcane Barrage Visual"] = {
98174,
},
["Éruption du piège de magma"] = {
98175,
},
["Create Rat Cover"] = {
98177,
},
["Création de rat"] = {
98178,
},
["Lancer le rat"] = {
98181,
128806,
148092,
411630,
411814,
},
["Invocation d’un perceur de lave"] = {
98182,
},
["Invocation d’un pyride"] = {
98183,
},
["Summon Firekin Aura"] = {
98184,
},
["Vague de flamme"] = {
98185,
98205,
98206,
98210,
100992,
251947,
251948,
410629,
410639,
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
["Pollen de magmolia"] = {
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
["Ours de bataille amani"] = {
98204,
},
["A un rat"] = {
98208,
},
["Summon Bomb Bunny"] = {
98209,
},
["Siphon violet"] = {
98213,
},
["Purple Lightning Periodic"] = {
98215,
},
["Le rat atterrit"] = {
98216,
},
["Invocation de strangleliane"] = {
98217,
},
["Summon Bomb LIGHTNING Bunny"] = {
98225,
},
["Barre d’équilibre"] = {
98226,
},
["Jeter de côté arme de main gauche"] = {
98227,
},
["Bomb Pulse Visual"] = {
98230,
},
["Bomb Pulse"] = {
98231,
},
["Taunt Nearest Attacker"] = {
98234,
},
["Piège à rat"] = {
98238,
},
["Frénésie sanglante"] = {
98239,
143440,
143442,
144067,
156093,
156094,
156100,
160227,
167057,
167058,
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
["Explosion ombreuse"] = {
98240,
118756,
156280,
184234,
204961,
208257,
270173,
273086,
316578,
340519,
340524,
340526,
340527,
340750,
442465,
1254350,
},
["Traquenard (rat)"] = {
98241,
},
["Manger (rat)"] = {
98242,
},
["Smothering Grasp: Ride Vehicle"] = {
98243,
},
["Poigne étouffante"] = {
98244,
98246,
},
["Concentration légendaire"] = {
98245,
},
["Submersion étouffante"] = {
98248,
},
["Volcano Base"] = {
98250,
},
["Ride Vehicle (Bypass Immunities)"] = {
98251,
},
["Concentration épique"] = {
98252,
},
["Concentration rare"] = {
98253,
},
["Concentration inhabituelle"] = {
98254,
},
["Boss Emote Kalecgos 03"] = {
98257,
98692,
},
["La Pilule amère"] = {
98261,
},
["Tube de lave"] = {
98265,
},
["Invocation du lit de mort de Tarecgosa"] = {
98267,
},
["Faim ardente"] = {
98268,
98283,
98284,
99200,
196432,
364454,
},
["Immolation de Tarecgosa"] = {
98271,
98425,
},
["Attaque de Tarecgosa"] = {
98273,
},
["Force Worgen Altered Form"] = {
98274,
},
["Bomb Explosion Pulse"] = {
98278,
},
["Puissance des Amani"] = {
98279,
98308,
1284399,
},
["Appel aux raptors"] = {
98280,
98281,
},
["Minuscule Pourfendre"] = {
98282,
},
["Minuscule Célérité"] = {
98292,
},
["Invocation d’un ver de magma souterrain"] = {
98294,
},
["Bouillonnant"] = {
98296,
},
["Invocation d'Avrilla"] = {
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
["Ligne de feu"] = {
98315,
98316,
125391,
125392,
125399,
133606,
133607,
133609,
185886,
185897,
},
["Explosion de tête : viande sanglante"] = {
98328,
},
["Graine en fusion"] = {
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
["Voir le bébé scintiller"] = {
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
["Barrage sauvage"] = {
98369,
98370,
98371,
100995,
100996,
},
["Invocation d’un arbre ravivé"] = {
98372,
},
["Summon Bunny Force Cast"] = {
98373,
},
["Forme de scorpion"] = {
98379,
},
["Crème glacée de l’orphelin"] = {
98381,
},
["Entoilé !"] = {
98384,
},
["Forme de contrôleur"] = {
98386,
},
["At One Phase Aura"] = {
98389,
},
["Fouille de la motte"] = {
98399,
143430,
147126,
147130,
},
["Éruption du volcan"] = {
98400,
98402,
},
["Invocation d’un molosse embrasé"] = {
98401,
455476,
},
["Croissance du gland"] = {
98403,
},
["Elemental Ice Cream 1"] = {
98404,
},
["Tête d’azurette coupée"] = {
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
["Essence de dragon"] = {
98437,
},
["Essence de Tarecgosa"] = {
98439,
100169,
},
["[DND] Generate Threat"] = {
98442,
},
["Cyclone ardent"] = {
98443,
},
["Corne à boire vrykule"] = {
98444,
98569,
},
["Emprisonné dans l’ambre"] = {
98445,
},
["Tambour de guerre hanté"] = {
98447,
98556,
},
["Graines incendiaires"] = {
98450,
},
["Orbes ardents"] = {
98451,
98565,
},
["Feu volcanique"] = {
98462,
98463,
},
["Acide brûlant"] = {
98471,
99647,
99934,
99974,
165669,
260021,
},
["Vitesse ardente"] = {
98473,
99414,
},
["Faux de flammes"] = {
98474,
},
["Flammes bondissantes"] = {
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
["En laisse"] = {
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
["Bannissement initial"] = {
98482,
},
["Qualifying Aura"] = {
98486,
},
["Tarecgosa intro Triggered Script"] = {
98487,
},
["Volcan ardent"] = {
98493,
},
["Explosion de météore"] = {
98508,
98529,
98817,
},
["Thermomètre de Tholo"] = {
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
["Inferno de la fournaise"] = {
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
["Effondrement de rocher"] = {
98524,
127256,
369927,
369928,
400303,
400305,
401005,
405414,
1295202,
1295203,
1298313,
1298315,
},
["Avertissement : météore"] = {
98525,
},
["Capture Point Flag Visual - Horde Controlled"] = {
98527,
},
["Carapace de tortue disparue"] = {
98533,
},
["Brûlure météorique"] = {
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
449561,
449566,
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
["Utiliser le tambour de guerre hanté"] = {
98547,
},
["Invocation d'une étincelle de Rhyolith"] = {
98552,
98553,
},
["Capture Point Flag Visual - Neutral"] = {
98554,
},
["Capture Point Flag - Neutral State"] = {
98555,
},
["Invocation d’un fragment d’armure"] = {
98557,
98558,
},
["Ambre ancien"] = {
98560,
},
["Alignment Initialize"] = {
98563,
},
["Generic Quest Invisibility Detection 18"] = {
98564,
},
["Jeune pterreurdactyle"] = {
98571,
98576,
98577,
98582,
262800,
262819,
265945,
},
["Orbe ardent"] = {
98583,
98584,
},
["Figurine vaudou"] = {
98587,
98588,
},
["Invocation d’Anren"] = {
98590,
},
["Elemental Backwards Death"] = {
98591,
},
["Recueillir de l’essence de l’Aile-du-Néant"] = {
98592,
},
["Rage infernale"] = {
98596,
1231256,
},
["Alignment Skybox Effect"] = {
98599,
},
["Incantation de Kalecgos"] = {
98603,
},
["Clone Transform Prep"] = {
98604,
},
["Kalecgos Transform"] = {
98612,
},
["Protection de Thisalee"] = {
98613,
},
["Protection de Tholo et Anren"] = {
98614,
},
["Marquer l’emplacement"] = {
98616,
},
["Jet de rets"] = {
98618,
},
["Ailes de flamme"] = {
98619,
98624,
98630,
170819,
170820,
221844,
},
["Graine incendiaire"] = {
98620,
},
["Aiguillon à zoziau"] = {
98628,
},
["Feather Explosion"] = {
98629,
},
["Impact d’aiguillon à zoziau"] = {
98633,
},
["Invocation du disque de Tarecgosa"] = {
98634,
},
["Carry Fire Hawk Egg Cancel"] = {
98637,
},
["Œuf de faucon de feu"] = {
98638,
},
["Bassin de braises"] = {
98639,
98658,
98659,
98714,
},
["Croissance périodique"] = {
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
["Soigner le druide"] = {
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
["Sabots de Malorne"] = {
98673,
98674,
},
["The Sanctuary Must Not Fall: Summon Camera"] = {
98677,
},
["Fire Hawk Egg Retrieved"] = {
98680,
},
["Boîte gazouilleuse"] = {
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
["Frappe de Sulfuras"] = {
98703,
98706,
98708,
98710,
98713,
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
["Hippocampe assujetti"] = {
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
["Gardien ailé"] = {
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
["Bébé gardien"] = {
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
["Invocation d'un faucon de feu apprivoisé"] = {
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
["Lacéré à mort"] = {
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
["Invocation d’un assassin attise-flammes"] = {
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
["Aspect de Kalecgos"] = {
98814,
},
["Boss Emote Arygos 13"] = {
98815,
},
["Visée du tireur de précision"] = {
98818,
},
["Alignment Completion"] = {
98820,
},
["Locket C: Fandral Transform"] = {
98821,
},
["Arc mortel"] = {
98822,
},
["Furnace Phase Update"] = {
98825,
},
["Furnace Assault Credit"] = {
98826,
},
["Forme de corbeau de feu"] = {
98827,
},
["Forme de druide de la Flamme"] = {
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
["Pieds enflammés"] = {
98837,
},
["Lier un élémentaire de feu"] = {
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
["Projection de toile"] = {
98847,
448362,
},
["Flotteur en verre"] = {
98849,
},
["Summon Descend Locale"] = {
98850,
99095,
99437,
},
["Sosie"] = {
98852,
98854,
98865,
98866,
168866,
},
["Hate Master's Threat List"] = {
98855,
},
["Rampant"] = {
98858,
},
["Base Visual"] = {
98860,
106814,
},
["Défenseur du camp rebelle - Échec"] = {
98862,
},
["Feu de broussailles"] = {
98868,
98879,
98884,
98885,
426285,
426286,
426290,
426305,
428746,
},
["Sol brûlé"] = {
98870,
98871,
131096,
212899,
371504,
371514,
},
["Invocation d’une tisseuse"] = {
98872,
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
["Invocation d’un lieutenant"] = {
98878,
},
["Foothold Credit, See Invis, and Phase Switch"] = {
98890,
},
["Bâtonnet magnétique"] = {
98891,
},
["Training Dummy Marker"] = {
98892,
},
["Pluie de météores"] = {
98897,
244678,
244680,
244686,
245767,
245769,
245919,
245920,
357271,
357274,
414433,
414436,
414437,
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
["Fumée de Fah Jarakk"] = {
98910,
},
["Fille des flammes"] = {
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
["Charge magnétique"] = {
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
["Bague de punisseur"] = {
98921,
},
["Flag Druid Tree, Stage 2 Tracking Quest"] = {
98922,
100553,
},
["Ramasser Valstann"] = {
98923,
},
["Changement de mains"] = {
98925,
},
["Tuer Valstann"] = {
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
["Braises incandescentes"] = {
98934,
99859,
},
["Invocation de Malfurion Hurlorage"] = {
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
["Invocation du général Taldris Tombelune"] = {
98941,
},
["Cosmetic - Polymorph Impact (visual only - very large)"] = {
98942,
},
["Invocation de disque dragon"] = {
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
["Éruption de pointes d’obsidienne"] = {
98947,
98974,
98984,
98986,
},
["Halegosa Transform"] = {
98948,
},
["Coup brisant"] = {
98951,
98952,
98953,
99012,
},
["Siphon bleu"] = {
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
["Rune ardente"] = {
98971,
99055,
},
["Dévastation obsidienne"] = {
98973,
98979,
},
["Plateforme"] = {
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
["Invocation d’une monstruosité d’obsidienne"] = {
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
["Tourment incendiaire"] = {
99000,
},
["Item - Druid T12 Feral 2P Bonus"] = {
99001,
},
["Tarecgosa Embodiment Beam 00"] = {
99003,
},
["Ailes"] = {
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
["Cœur de feu"] = {
99007,
126260,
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
["Ecran de fumée"] = {
99011,
311743,
312715,
},
["Item - Druid T12 Restoration 2P Bonus"] = {
99013,
},
["Invoquer les Fils"] = {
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
["Invocation de Gwen"] = {
99022,
},
["Invocation de Broll"] = {
99023,
},
["Invocation de Thassarian"] = {
99024,
192281,
192282,
192283,
222219,
},
["Impulsion de Tarecgosa"] = {
99025,
},
["Invocation de Keeshan"] = {
99027,
274917,
},
["Invocation de Girodent"] = {
99028,
},
["Invocation de Fargo"] = {
99030,
},
["Start Foothold Completion Event"] = {
99031,
},
["Invocation de Brower"] = {
99032,
},
["Tarecgosa's Pulse Aura 00"] = {
99033,
},
["Tarecgosa's Pulse Aura 01"] = {
99034,
},
["Tréant ardent"] = {
99035,
},
["Tarecgosa's Pulse 01"] = {
99036,
},
["Scintillement du bâtonnet magnétique"] = {
99037,
},
["Flamme"] = {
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
["Animer le magma"] = {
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
["Dévastation ardente"] = {
99048,
99052,
99187,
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
["Feux des cieux"] = {
99069,
},
["Item - Paladin T12 Holy 4P Bonus"] = {
99070,
},
["Item - Paladin T12 Protection 2P Bonus"] = {
99074,
},
["Flammes vertueuses"] = {
99075,
258917,
273140,
},
["Flamme crépitante"] = {
99088,
99089,
},
["Égide enflammée"] = {
99090,
},
["Item - Paladin T12 Protection 4P Bonus"] = {
99091,
},
["Flammes du fidèle"] = {
99092,
},
["Item - Paladin T12 Retribution 2P Bonus"] = {
99093,
},
["Désarmement de Coup brisant"] = {
99102,
},
["Invocation d’un ballon vert"] = {
99104,
},
["Cosmetic Javelin"] = {
99106,
},
["Chant sombre"] = {
99107,
},
["Chant glacial"] = {
99108,
},
["Chant pacifique"] = {
99109,
},
["Ballon vert de l’orphelin"] = {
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
["Mitraille ardente"] = {
99122,
99124,
99141,
},
["Embuscade brûlante"] = {
99127,
},
["Feu divin"] = {
99131,
99132,
},
["Item - Priest T12 Healer 2P Bonus"] = {
99134,
},
["Item - Priest T12 Healer 4P Bonus"] = {
99135,
},
["Flamme de cautérisation"] = {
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
["Crépuscule distordu"] = {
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
["Sombres flammes"] = {
99158,
},
["Invocation d'un ballon jaune"] = {
99159,
},
["Ballon jaune de l’orphelin"] = {
99160,
},
["Yellow Balloon Signal to Orphan"] = {
99161,
},
["Invocation d'un ballon de la Horde"] = {
99162,
},
["Ballon de la Horde de l’orphelin"] = {
99163,
},
["Horde Balloon Signal to Orphan"] = {
99164,
},
["Invocation d’un ballon de l’Alliance"] = {
99165,
},
["Ballon de l’Alliance de l’orphelin"] = {
99166,
},
["Alliance Balloon Signal to Orphan"] = {
99167,
},
["Blessures brûlantes"] = {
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
["Convalescence des vents"] = {
99176,
99177,
99178,
99179,
101854,
},
["Invocation de la Convalescence des vents"] = {
99183,
99184,
},
["Burnt Tree Visual"] = {
99185,
},
["Avenir en feu"] = {
99186,
},
["Maître des flammes"] = {
99188,
},
["Marée de flammes"] = {
99189,
},
["Item - Shaman T12 Restoration 2P Bonus"] = {
99190,
},
["Item - Shaman T12 Restoration 4P Bonus"] = {
99195,
},
["Présence de Tarecgosa"] = {
99197,
},
["Rituel de la flamme"] = {
99199,
99208,
},
["Summon Enabler"] = {
99201,
},
["Flammes domptées"] = {
99202,
},
["Réduction de 100% de la menace"] = {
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
["Item - Shaman T12 Enhancement 4P Bonus"] = {
99213,
},
["Météore en fusion"] = {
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
333167,
333170,
333182,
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
["Diablotin embrasé"] = {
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
["Attaque ardente"] = {
99237,
},
["Item - Warrior T12 DPS 4P Bonus"] = {
99238,
},
["Item - Warrior T12 Protection 2P Bonus"] = {
99239,
},
["Flamber"] = {
99240,
},
["Item - Warrior T12 Protection 4P Bonus"] = {
99242,
},
["Druide des flammes"] = {
99244,
99245,
99246,
},
["Crédit de vol"] = {
99249,
},
["Brasier de gloire"] = {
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
["Tourmenté"] = {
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
["Éclats de tourment"] = {
99259,
99260,
},
["Vague de tourment"] = {
99261,
1271743,
},
["Etincelle vitale"] = {
99262,
},
["Flamme vitale"] = {
99263,
1262659,
1263408,
},
["Rocher en fusion"] = {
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
["Fissure de météore"] = {
99266,
},
["Météore vivant"] = {
99267,
99268,
99269,
99279,
99317,
100277,
100278,
100911,
},
["Poison volatil"] = {
99276,
99278,
99280,
412333,
},
["Disparition du requin"] = {
99285,
},
["Proposer des gâteaux de riz bénis"] = {
99290,
},
["Ragefeu"] = {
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
["Nourrir le ver à soie"] = {
99294,
},
["Lien des Arcanes"] = {
99295,
},
["Combustible"] = {
99296,
275264,
},
["Alliance Sub Door Teleport"] = {
99299,
},
["Horde Sub Door Teleport"] = {
99300,
},
["Transformation de Météore vivant"] = {
99301,
},
["Fracasser la porte"] = {
99302,
313978,
314003,
},
["Proposer des côtelettes"] = {
99307,
},
["Cuisiner des côtes"] = {
99309,
},
["Piler le riz"] = {
99314,
},
["Appât ver de cadavre"] = {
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
["Charges de flamme de cautérisation"] = {
99326,
},
["Fire Worm Cosmetic"] = {
99327,
},
["Time for Slime: Create Slime Mold"] = {
99328,
},
["Pluie venimeuse"] = {
99333,
438343,
438353,
438656,
454350,
},
["Découper le poisson-chat géant"] = {
99334,
},
["Ramasser un bébé pieuvre"] = {
99339,
99340,
},
["Annuler Elekk de Kessel"] = {
99341,
},
["Lames de Baloroc"] = {
99342,
},
["Elemental Bonds (Uldum): Summon Controller"] = {
99345,
},
["Lame infernale"] = {
99350,
},
["Frappe du feu d’enfer"] = {
99351,
143962,
162322,
174509,
174510,
174511,
269072,
},
["Lame de décimation"] = {
99352,
},
["Frappe de décimation"] = {
99353,
309858,
},
["Escargot A Go-Go: Create Snail Cover"] = {
99356,
},
["Escargots à gogo : créer un escargot"] = {
99357,
},
["Elemental Bonds (Uldum): Power Bar"] = {
99358,
},
["Elemental Bonds (Uldum): Event Trigger Script/Skybox"] = {
99360,
},
["Affamé"] = {
99361,
134667,
142630,
144747,
146498,
152647,
181878,
204029,
252322,
280037,
280754,
310204,
312327,
312328,
313662,
333726,
359958,
360408,
},
["Summon Rise Locale 2"] = {
99366,
},
["Lava Worm Trigger Spell"] = {
99367,
},
["Âme incendiaire"] = {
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
["Gravé dans la mémoire"] = {
99389,
99390,
100359,
100360,
},
["Essence des Bleus"] = {
99391,
},
["Restauration crépusculaire"] = {
99392,
329414,
339545,
339546,
339547,
1266580,
},
["Explosion brûlante"] = {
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
["Éruption de glace"] = {
99407,
99408,
},
["Venin de sangsue"] = {
99411,
},
["Elemental Bonds (Uldum): Summon Thrall"] = {
99415,
},
["Défenseur de Grom'gol - Échec"] = {
99420,
},
["Prise d’écrevisse"] = {
99424,
},
["Crayfish Ride Aura"] = {
99425,
},
["Nuage incendiaire"] = {
99426,
99427,
},
["Exposer le jeune gueule-de-fer"] = {
99429,
},
["Nourrir Glapie"] = {
99431,
},
["Ardeur épuisante"] = {
99432,
100399,
100412,
214141,
220280,
282041,
},
["Essence des Verts"] = {
99433,
},
["Etat du chapeau de pêcheur"] = {
99434,
},
["Appât de Grimnur"] = {
99435,
},
["Annuler Appât de Grimnur"] = {
99436,
},
["Découper le tétra cavernicole aveugle"] = {
99438,
},
["Garde-mains en élémentium éternels"] = {
99440,
},
["Gantelets de la flamme sacrée"] = {
99441,
},
["Gants de feu draconique"] = {
99443,
},
["Gants de la flamme impitoyable"] = {
99445,
},
["Étreintes du mal"] = {
99446,
},
["Gants célestes de la Lune"] = {
99447,
},
["Poignes de réalité altérée"] = {
99448,
},
["Mitaines infernales de don Tayo"] = {
99449,
},
["Annuler la prise d’écrevisse"] = {
99451,
99466,
},
["Bottes de guerre de seigneurs puissants"] = {
99452,
},
["Bottes miroitantes"] = {
99453,
},
["Bottes de forge-braise en élémentium"] = {
99454,
},
["Solerets terrestres en écailles"] = {
99455,
},
["Bottillons du feu éteint"] = {
99456,
},
["Bottines de l’art"] = {
99457,
},
["Grolles éthériennes"] = {
99458,
},
["Brodequins de rêves infinis"] = {
99459,
},
["Bottes de la flamme noire"] = {
99460,
},
["Puissance flamboyante"] = {
99461,
99462,
100532,
100636,
},
["Éclaboussure bouillante"] = {
99463,
},
["Mue"] = {
99464,
99465,
99504,
100836,
100839,
268301,
314322,
1303586,
1303601,
1303611,
1306480,
1307117,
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
["Création d’un Appât-matic gnome"] = {
99474,
},
["4.1 - ZG Event - Abandon Quest 01 [DND]"] = {
99475,
},
["Le baiser de la veuve"] = {
99476,
99506,
},
["Proposer des rations"] = {
99479,
},
["Sleep (Ultra-High Priority)"] = {
99480,
},
["Portail de retour"] = {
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
["Ramasser une poule"] = {
99486,
99487,
},
["Changement de phase du Nexus"] = {
99488,
},
["Rayon de givre"] = {
99490,
134313,
134315,
134316,
134318,
134319,
134984,
170520,
191555,
205021,
208141,
232279,
269748,
377112,
377114,
377115,
377116,
},
["Livraison de bière"] = {
99491,
},
["Annuler la livraison de bière"] = {
99492,
},
["Annuler la livraison de bière (ciblé)"] = {
99493,
},
["Rayon d'ombre"] = {
99494,
173202,
173203,
173205,
173314,
246540,
},
["Scintillement"] = {
99495,
127569,
274744,
296259,
354839,
370821,
384049,
},
["Summon Beam Stalker"] = {
99499,
99501,
},
["Ouverture d’une pomme de pin de Mulgore"] = {
99500,
},
["Levée de lave"] = {
99503,
},
["Molten Feather Cosmetic"] = {
99507,
},
["Lancer une grenouille"] = {
99508,
332533,
332537,
346389,
},
["Simuler la présence de l’Alliance"] = {
99511,
},
["Cuire du pain de Mulgore épicé"] = {
99512,
},
["[DND] Throw Frog - Credit"] = {
99513,
},
["Moudre du maïs"] = {
99514,
},
["Compte à rebours"] = {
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
},
["Ramasser des patates parfaites"] = {
99520,
},
["Choisir des épices savoureuses"] = {
99521,
},
["Découverte de poissons frais"] = {
99522,
},
["Découverte de volailles fraîches"] = {
99523,
},
["[DND] Give Frog"] = {
99524,
},
["[DND] Give Decoy Kit"] = {
99525,
},
["Invocation de Puissance flamboyante"] = {
99528,
},
["Invocation de nuage incendiaire"] = {
99529,
},
["Cape vicieuse en peau"] = {
99535,
},
["Cape vicieuse en fourrure"] = {
99536,
},
["Cape vicieuse en braise-soie"] = {
99537,
},
["Invocation d'un jet de lave"] = {
99538,
},
["Anneau vicieux en saphir"] = {
99539,
},
["Bague vicieuse en ambréine"] = {
99540,
},
["Chevalière vicieuse en rubis"] = {
99541,
},
["Collier vicieux en saphir"] = {
99542,
},
["Pendentif vicieux en ambréine"] = {
99543,
},
["Sautoir vicieux en rubis"] = {
99544,
},
["Blazing Talon Initiate Transform"] = {
99550,
100350,
},
["Invocation de jets de lave"] = {
99555,
},
["Portail des druides"] = {
99556,
99664,
},
["Téléportation vers les terres de Feu"] = {
99557,
100056,
100508,
},
["Impact météorique"] = {
99558,
},
["Prison du Crépuscule"] = {
99561,
},
["Cosmetic Fire Portal"] = {
99564,
},
["Blazing Power Prevention Aura"] = {
99565,
},
["Timeless Orb Creation Effect"] = {
99577,
},
["Jeune hippogriffe cénarien"] = {
99578,
},
["Lave crachée"] = {
99583,
99584,
},
["Graine de flammes"] = {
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
["Attraction brûlante"] = {
99598,
99599,
99614,
},
["Invocation d'élémentaires de feu"] = {
99600,
99601,
},
["Alysrazor Run Loop"] = {
99604,
},
["Salve de la fournaise"] = {
99611,
},
["Reflet de la lune"] = {
99619,
},
["Phénix abattu"] = {
99620,
99738,
},
["Ronge-bois de Flintlocke"] = {
99621,
99623,
100587,
},
["Flintlocke's Woodchucker (DND)"] = {
99622,
},
["Viseurs d'écureuil"] = {
99624,
},
["Timeless Orb Beam"] = {
99627,
101026,
},
["Thrall's Water Aura"] = {
99628,
},
["Bond téméraire"] = {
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
["Flammes réactives"] = {
99649,
99650,
},
["Brise-cervelle"] = {
99652,
},
["Sorcelame en élémentium ouvragé"] = {
99653,
},
["Marteau en élémentium de Sancteforge"] = {
99654,
},
["Scalpeur à tranchant d’élémentium"] = {
99655,
},
["Sorcegarde en pyrium"] = {
99656,
},
["Gardien incassable"] = {
99657,
},
["Lame-de-mort en élémentium ouvragé"] = {
99658,
},
["Chaise champignon"] = {
99659,
},
["Moissonneur du chasseur de sorcières"] = {
99660,
},
["Elemental Bonds (Vashj'ir): Summon Thrall (Event A)"] = {
99661,
},
["Téléportation au Renouveau depuis les terres de Feu"] = {
99662,
},
["Ourson d’Hyjal"] = {
99663,
101673,
},
["Elemental Bonds (Vashj'ir): Summon Varian (Event A)"] = {
99665,
},
["Elemental Bonds (Vashj'ir): Generic Swim Anim Overrides"] = {
99666,
},
["Flagellant cramoisi"] = {
99668,
},
["Téléportation de Tarecgosa"] = {
99670,
},
["Fire Hawk Exit Blackout"] = {
99672,
},
["Téléportation de retour à la Fournaise"] = {
99673,
},
["Retour à la Fournaise"] = {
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
["Marteau-du-Destin"] = {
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
["Marées bouillonnantes"] = {
99688,
286680,
},
["Sauver Aggra"] = {
99689,
},
["L’heure du dîner"] = {
99693,
99694,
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
["À genoux devant la flamme !"] = {
99705,
},
["Magie fuyante"] = {
99709,
99941,
},
["Portail vers Frimarra"] = {
99710,
},
["Sessile"] = {
99716,
},
["Invocation d’un Jeune vorace"] = {
99723,
100363,
},
["Sauter sur"] = {
99724,
99726,
},
["Graines de flammes"] = {
99727,
99728,
99729,
},
["Appel de Mylune"] = {
99732,
100155,
},
["Blazing Broodmother Cosmetic"] = {
99734,
},
["Firelands Object Channel"] = {
99750,
},
["Rituel des flammes"] = {
99751,
99759,
316087,
316090,
316092,
427974,
427984,
443727,
443734,
443775,
443824,
443825,
443901,
},
["Flammes du Faucon-de-feu"] = {
99752,
99762,
99802,
99804,
},
["Rafale flamboyante"] = {
99756,
99757,
},
["Petit homme d’osier"] = {
99767,
},
["Boss Emote Tarecgosa 04"] = {
99774,
},
["Vortex embrasé"] = {
99793,
99794,
},
["Flamme de Fandral"] = {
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
["Flamme-sort"] = {
99807,
99809,
134234,
134235,
},
["Pinces de flammes"] = {
99811,
99812,
100768,
100769,
},
["Détruire les clones"] = {
99815,
99873,
},
["Tornade embrasée"] = {
99816,
99817,
},
["Reflux magique"] = {
99819,
},
["Mylune's Call - Summon Creature"] = {
99820,
},
["Trop chaud"] = {
99821,
},
["Déchirure de membre"] = {
99832,
},
["Lancer de piège prison de cristal"] = {
99836,
},
["Effet de piège prison de cristal"] = {
99837,
},
["Lancer de piège d’immolation"] = {
99839,
},
["Rupture de magma"] = {
99840,
99841,
99842,
100003,
},
["Griffes flamboyantes"] = {
99843,
99844,
},
["Cosmetic - Chains (Felbeast)"] = {
99858,
},
["Des profondeurs troubles"] = {
99866,
},
["Lava Fire Ring"] = {
99870,
},
["Filament braisetoile"] = {
99879,
},
["Invocation d'Alexstrasza"] = {
99880,
},
["Invocation de Nozdormu"] = {
99883,
},
["Flamme distante"] = {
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
["Enlevez-moi ça !"] = {
99906,
99909,
},
["Baiser cramoisi"] = {
99910,
99911,
},
["Carapace incassable"] = {
99913,
},
["Lancer de tronc"] = {
99915,
193346,
203689,
400788,
400796,
},
["Enflammer l’élémentaire"] = {
99916,
},
["Flamme flamboyante"] = {
99917,
99918,
},
["Alysrazor Energy Full"] = {
99920,
},
["Embrasé"] = {
99922,
},
["Blazing Talon Clawshaper Transform"] = {
99923,
},
["Blazing Talon Transform Removal"] = {
99924,
},
["Pleine puissance"] = {
99925,
182055,
207972,
207973,
207974,
207975,
207976,
207977,
},
["Pêche aux pommes"] = {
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
["Déchiqueture"] = {
99936,
99937,
280569,
},
["Impact du tronc"] = {
99938,
193347,
203688,
},
["Carbonisation"] = {
99939,
99942,
},
["Overburn"] = {
99940,
},
["Brèche terrestre"] = {
99944,
},
["Rage faciale"] = {
99945,
99947,
99948,
100129,
},
["Porte de l’ombre"] = {
99946,
99953,
},
["Invocation d’une porte de l’ombre"] = {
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
["Eclosion de l’œuf de braisetoile"] = {
99967,
},
["Costume de sprotchelin"] = {
99976,
},
["Elemental Bonds (Deepholm): Summon Thrall (Event D)"] = {
99983,
},
["Pinces légèrement chauffées"] = {
99984,
99987,
},
["Trampoline"] = {
99985,
1214633,
1214635,
1214639,
1214648,
},
["Spear Target"] = {
99988,
},
["Jaillissement volatil"] = {
99990,
287564,
290043,
334161,
341198,
345680,
},
["Injection grouillante"] = {
99991,
},
["Toile de braise"] = {
99992,
99994,
100017,
},
["Sang embrasé"] = {
99993,
137976,
},
["Cinder Web Prevention"] = {
99995,
},
["Smoldering Aura"] = {
99997,
},
["Feu de terre"] = {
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
["Invocation de jeunes araignées braisetoiles"] = {
100009,
},
["Adopter un chiot"] = {
100018,
},
["Adopter 10 chiots"] = {
100019,
},
["Morsure de Groopy"] = {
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
["Rasoir d’Alysra"] = {
100029,
100038,
},
["Revenir à la maison"] = {
100030,
325738,
},
["Test Spell"] = {
100037,
162734,
164003,
198406,
199342,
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
["Soie de toile ardente"] = {
100048,
},
["Invocation d'un chancre"] = {
100053,
100054,
},
["Porte de la toile"] = {
100062,
},
["Dévotion frénétique"] = {
100064,
},
["Hyjal Bear Cub Bounce Effect"] = {
100067,
},
["Barrage de lave"] = {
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
["Coup à gauche"] = {
100076,
100090,
1249036,
},
["Coup à droite"] = {
100078,
100091,
1249039,
},
["Paf la tête"] = {
100080,
100089,
},
["Chatouiller"] = {
100082,
100092,
},
["Repousser à droite"] = {
100084,
139954,
},
["Repousser à gauche"] = {
100085,
},
["Repousser en avant"] = {
100086,
281171,
},
["Repousser en arrière"] = {
100087,
462804,
},
["Generic Dummy Cast"] = {
100088,
},
["Allumez le feu !"] = {
100093,
},
["Conflagration de flammes"] = {
100094,
101223,
},
["Barrage de flammes clastiques"] = {
100095,
},
["Invocation d'un jeune fumant"] = {
100096,
},
["Molten Egg Trash Call"] = {
100097,
100098,
},
["Alysrazor Cosmetic Egg Xplosion"] = {
100099,
},
["Boule de feu magnétique de Ricket"] = {
100100,
},
["Tourmenté par la flamme"] = {
100102,
100247,
},
["Entaille furieuse"] = {
100130,
187342,
202539,
221170,
231824,
},
["Tourment embrasé"] = {
100136,
100797,
100799,
100802,
},
["Aggro Demon Creator"] = {
100142,
135995,
},
["Flamme intense"] = {
100144,
100150,
},
["Racines fumeuses"] = {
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
["Bénédiction de la Pierre-Mère"] = {
100152,
},
["Piétinement flamboyant"] = {
100156,
205828,
205829,
},
["Puissance du magma"] = {
100157,
100158,
},
["Tarecgosa Whisper 00"] = {
100159,
},
["Tourment ardent"] = {
100165,
100166,
136071,
136072,
136073,
136074,
326792,
326796,
},
["Prudence"] = {
100167,
172662,
172705,
193448,
345325,
},
["Elemental Bonds (Deepholm): Summon Therazane Controller"] = {
100168,
},
["Monde en flammes"] = {
100171,
203280,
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
457441,
457586,
464411,
464412,
464413,
464414,
467394,
},
["Sillage des flammes"] = {
100191,
},
["Forme de Tauren"] = {
100200,
},
["Invocation d'un inferno rampant"] = {
100220,
},
["Inferno rampant"] = {
100221,
100222,
100223,
100237,
},
["Creeping Inferno Master Aura"] = {
100224,
},
["Voie de terre"] = {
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
["Annuler la forme"] = {
100236,
},
["Vulnérabilité du piège de magma"] = {
100238,
},
["Stand Anim w/ No Variants - low priority"] = {
100241,
},
["Changeforme"] = {
100242,
100937,
182519,
228545,
},
["Teleport Player to NEXUS LEGENDARY"] = {
100244,
},
["Branch of Nordrassil Boss Cosmetic"] = {
100255,
},
["Torrent de feu"] = {
100262,
100264,
100267,
1265992,
},
["Tournoiement de la carapace"] = {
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
},
["Fondre"] = {
100265,
155223,
155224,
155225,
372538,
1221530,
1235402,
1269376,
},
["Legendary Dummy Cast"] = {
100266,
},
["Téléportation vers la Brèche Abyssale"] = {
100268,
},
["Défenseur béni de Nordrassil"] = {
100274,
100275,
100276,
100298,
100325,
},
["Aura de Gonflé à bloc"] = {
100309,
},
["Transformation (Malfurion)"] = {
100310,
},
["Transformation (Hamuul)"] = {
100311,
},
["Submersion des jambes"] = {
100312,
},
["Elemental Bonds (Vashj'ir): Summon Hydrius (Opening)"] = {
100313,
},
["Elemental Bonds (Vashj'ir): Summon Hydrius Controller"] = {
100314,
},
["Chapeau magique de mage"] = {
100320,
},
["Haut-de-forme fantaisie"] = {
100321,
},
["Gonflé à bloc"] = {
100322,
155665,
},
["Fixation de la fournaise"] = {
100324,
},
["Branch of Nordrassil Win Cosmetic"] = {
100326,
},
["Create Caster Legendary Phase 1"] = {
100327,
},
["Sparkle Hands"] = {
100331,
145496,
},
["Palefroi de guerre vicieux"] = {
100332,
},
["Loup de guerre vicieux"] = {
100333,
},
["Igneous Depths Area Credit"] = {
100334,
},
["Téléportation vers le Trône de Therazane"] = {
100335,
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
["Faire venir un seigneur du Feu"] = {
100342,
100344,
100345,
},
["Chanson festive"] = {
100343,
100348,
},
["Soins des jambes"] = {
100346,
},
["Blessed Defender of Nordrassil Cancel"] = {
100347,
},
["Suppress Immediate Regen"] = {
100364,
},
["Nourriture des Bienfaits"] = {
100365,
100374,
100376,
100379,
},
["Elemental Bonds (Deepholm): Thrall Stone Explosion A"] = {
100366,
},
["Boisson des Bienfaits"] = {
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
["Invocation d’un puits de lune"] = {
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
["Bénédiction du puits de lune"] = {
100403,
},
["[DND] Fireball"] = {
100404,
100405,
},
["Stabilisé"] = {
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
["Motivation ardente"] = {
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
["Enchaînement enflammé"] = {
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
["Chaleur extrême"] = {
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
408509,
409873,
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
["Mesure disciplinaire"] = {
100457,
1256562,
1256631,
},
["Aggro au plus proche"] = {
100462,
},
["Focalisateur en pyrocoque déchargé"] = {
100463,
},
["Focalisateur en rhyolite déchargé"] = {
100464,
},
["Focalisateur chitineux déchargé"] = {
100465,
},
["Focalisateur en pierrebraise déchargé"] = {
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
["Placer le focalisateur en rhyolite déchargé"] = {
100475,
},
["Invocation d’étendue de givre"] = {
100476,
},
["Transformation : Focalisateur en rhyolite chargé"] = {
100477,
},
["Etendue de givre"] = {
100478,
100479,
100503,
100567,
},
["Thrall's Fire Aura"] = {
100480,
},
["Focalisateur en rhyolite chargé"] = {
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
["Placer le focalisateur en pierrebraise déchargé"] = {
100488,
},
["Placer le focalisateur chitineux déchargé"] = {
100489,
},
["Graine de Malfurion"] = {
100490,
},
["Placer le focalisateur en pyrocoque déchargé"] = {
100491,
},
["Elemental Bonds (Firelands): Summon Thrall (Flesh)"] = {
100492,
},
["Splendeur de la nature"] = {
100494,
320668,
392288,
},
["Embrasement de magma"] = {
100495,
},
["Transformation : Focalisateur en pierrebraise chargé"] = {
100496,
},
["Transformation : Focalisateur en pyrocoque chargé"] = {
100497,
},
["Transformation : Focalisateur chitineux chargé"] = {
100498,
},
["Focalisateur en pierrebraise chargé"] = {
100499,
},
["Focalisateur en pyrocoque chargé"] = {
100500,
},
["Focalisateur chitineux chargé"] = {
100501,
},
["Invocation d’une araignée sinistre"] = {
100504,
100624,
100760,
100788,
},
["Don de Malfurion"] = {
100507,
},
["Téléportation vers Uldum"] = {
100509,
},
["Invocation d’une graine de l’arbre sentinelle"] = {
100510,
},
["Spider Invisibility 1"] = {
100512,
},
["Pyroclasme"] = {
100515,
156937,
256109,
257234,
269650,
269651,
1231014,
},
["Création d’un fragment de pierrebraise"] = {
100518,
},
["Création d’un fragment de pyrocoque"] = {
100519,
},
["Création d’un fragment chitineux"] = {
100520,
},
["Téléportation à Hyjal"] = {
100523,
243908,
},
["Frappes incendiaires"] = {
100525,
},
["Blessure caustique"] = {
100526,
},
["Furieux"] = {
100527,
103846,
288015,
300428,
358265,
},
["Ouverture du portail de feu"] = {
100528,
101067,
101068,
101069,
},
["Fencing the Goods Credit"] = {
100529,
},
["Invocation d'un druide de la Serre"] = {
100530,
},
["Invocation du seigneur du ciel Omnuron"] = {
100533,
},
["Invocation de Thisalee Corbeau"] = {
100534,
158095,
158098,
158218,
},
["Elemental Bonds (Uldum): Summon Aggra's Whirling Vortex"] = {
100539,
},
["Invocation de Saynna Coursetempête"] = {
100540,
},
["Invocation de gardiens"] = {
100545,
214687,
},
["Forcecast Summon Wardens"] = {
100547,
},
["Sacrifice à la Flamme"] = {
100557,
100558,
},
["Elemental Bonds (Firelands): Summon Aggra"] = {
100560,
},
["Enlever Racines fumeuses"] = {
100561,
},
["Cosmetic NPC Death Effect"] = {
100564,
},
["Transformation de Fandral"] = {
100565,
},
["Balai du familier félin"] = {
100568,
368797,
},
["Bouffée de bière bilieuse"] = {
100569,
193581,
},
["Alysrazor Start Spell"] = {
100570,
},
["Invocation de Vieille-Branche"] = {
100571,
},
["Invocation d’un ancien protecteur d’Hyjal"] = {
100572,
100573,
100574,
},
["Forlorn Spire Camera Blackout"] = {
100575,
},
["Mini Tarecgosa"] = {
100576,
},
["Shop Around Credit"] = {
100578,
},
["Cosmetic Earthquake"] = {
100582,
},
["Sacoche de scribe royal"] = {
100583,
},
["Elemental Bonds (Firelands): Thrall Fire Explosion"] = {
100584,
},
["Sac de gemmes en soie luxueuse"] = {
100585,
},
["Sac de mineur à triple renfort"] = {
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
["Boire la potion de protection"] = {
100597,
},
["Cripple State"] = {
100600,
},
["Invocation de Ricket"] = {
100601,
},
["Invocation de la fusée de Ricket"] = {
100602,
},
["Planter la graine de la Sentinelle"] = {
100603,
},
["Renforcement de Sulfuras"] = {
100604,
100605,
},
["Empower Sulfuras Visual Missile"] = {
100606,
},
["Fusée de Ricket"] = {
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
["Invocation d’enfant avec ballon"] = {
100625,
100670,
},
["Sulfuras surpuissante"] = {
100628,
},
["Invocation de Tenaron Poignorage"] = {
100629,
},
["Flammes de Sulfuras"] = {
100630,
},
["Spider Trail State"] = {
100632,
},
["Invocation de puits de lune"] = {
100637,
100639,
},
["Flammes broyeuses"] = {
100641,
100659,
},
["Invocation de racines piégeuses"] = {
100644,
},
["Racines piégeuses"] = {
100645,
100646,
100647,
100653,
},
["Ligne de lave"] = {
100650,
},
["Frénésie affamée"] = {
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
390968,
},
["Explosion de graine"] = {
100660,
390918,
454312,
1263876,
},
["Phase Shift: Leyara Confrontation Completion"] = {
100661,
},
["Leyara Confrontation Completion See Invis 28"] = {
100662,
},
["Appel de lance"] = {
100663,
},
["Call the Flock: Call Visual"] = {
100665,
},
["Invocation de vide déchaîné"] = {
100668,
100789,
101379,
},
["Explosion de Vide"] = {
100669,
100790,
101380,
268686,
276301,
312617,
315919,
317695,
318525,
318532,
411352,
426771,
426786,
442605,
443143,
457031,
1216048,
1227052,
1233814,
1236697,
1236869,
1239776,
1239828,
1239829,
1245588,
1245798,
1245935,
1247164,
1247419,
1247495,
1252375,
1252952,
1252953,
1258979,
1261223,
1269172,
1269173,
1269183,
1270066,
1280886,
1281340,
1306968,
},
["Rituel d’Anson"] = {
100671,
},
["Flammeffroi"] = {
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
["Forme de gargouille"] = {
100677,
},
["Caisse flippante"] = {
100684,
},
["Appel des Bien-nés"] = {
100686,
100862,
100867,
102581,
105766,
},
["Perforeuse à impact extrême"] = {
100687,
},
["Forme de dragonnet"] = {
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
["Injection parasitique"] = {
100700,
166891,
},
["Invocation de rejetons braisetoiles"] = {
100701,
},
["Mare de feu"] = {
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
["Déluge"] = {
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
["Conduit de magma"] = {
100728,
100732,
},
["Incantation défensive"] = {
100742,
},
["Aura d'indomptabilité"] = {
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
["Flèches chancreuses"] = {
100763,
101401,
101547,
101549,
101552,
101567,
101581,
103171,
},
["Commission de recommandation de Gilnéas"] = {
100764,
},
["Commission de recommandation de Baille-Fonds"] = {
100765,
},
["Deluge Aura Cancel"] = {
100771,
},
["Collectionneur de trophées"] = {
100775,
},
["Trophée macabre"] = {
100776,
},
["Geyser de magma"] = {
100777,
100820,
100858,
100861,
},
["Lâchez les chiens !"] = {
100778,
319003,
319007,
},
["Paume du tigre"] = {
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
["Frappe du voile noir"] = {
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
["Rituel d’Edgar"] = {
100792,
},
["Elemental Bonds (Vow): Summon Controller"] = {
100807,
},
["Vent purificateur"] = {
100816,
100818,
100819,
},
["Frappe impétueuse"] = {
100821,
},
["Le serment"] = {
100825,
},
["Subir"] = {
100843,
},
["Stoïque"] = {
100844,
},
["Frappe opportune"] = {
100849,
},
["Summon Stunt Double"] = {
100859,
},
["Elemental Bonds (Firelands): Summon Totem Effect"] = {
100860,
},
["Rugissement de Kalecgos"] = {
100863,
},
["Frappe de lien"] = {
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
["Invocation d'une goule N"] = {
100894,
},
["Réduction des dégâts de Météore vivant"] = {
100904,
},
["Météore vivant déclenché"] = {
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
["Foudre de Sanath"] = {
100922,
},
["Summon Ghoul SE"] = {
100923,
},
["Summon Ghoul SW"] = {
100924,
},
["Fureur libérée"] = {
100931,
190642,
},
["Consumé"] = {
100932,
},
["Zul'Aman 4.x Bear Mount Achievement"] = {
100938,
},
["Summon Malfurion (Crow Form)"] = {
100939,
},
["Attaque de la caisse flippante"] = {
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
["Poigne de la caisse"] = {
100949,
100950,
},
["8e anniversaire de WoW"] = {
100951,
},
["Malfurion Transform Aura"] = {
100953,
},
["Malfurion Transform Cosmetic"] = {
100954,
},
["Bouclier de foudre amélioré"] = {
100956,
},
["Crate Grip (Signal to Target)"] = {
100958,
},
["Poney de bât"] = {
100959,
100960,
},
["[DND] Landing Result! - Kill Credit"] = {
100962,
},
["Creature Chomp"] = {
100963,
},
["Gland"] = {
100964,
388485,
},
["Noisette"] = {
100970,
},
["Casse-noisettes"] = {
100972,
},
["Nut-Crack Aura"] = {
100973,
},
["Flamme déchaînée"] = {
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
1292321,
1292322,
1292323,
1292325,
},
["Vagues de nostalgie"] = {
100980,
},
["Invocation d’une fontaine"] = {
100988,
},
["Droit au cœur"] = {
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
["Bonus de Tir réflexe !"] = {
101012,
},
["Spirale de fumée"] = {
101013,
116362,
},
["Transformation embrasée"] = {
101014,
101064,
101065,
},
["Invocation d'un vortex"] = {
101020,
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
["Orbe de fusion du bâton"] = {
101053,
},
["Interaction"] = {
101054,
180999,
189245,
189734,
293048,
385007,
403481,
1237846,
1266542,
1283769,
1286677,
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
["Voir le bâton"] = {
101055,
},
["Colère de Tarecgosa"] = {
101056,
101085,
},
["Generic Quest Invisibility 27 (Vehicle)"] = {
101058,
},
["Seated Reading"] = {
101059,
},
["Jeter le bâton"] = {
101060,
101061,
},
["Fureur de flamme"] = {
101070,
163273,
},
["Flammes météoriques"] = {
101071,
101072,
},
["Invocation d’un étranger mystérieux"] = {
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
["Flammes d’avertissement"] = {
101078,
},
["Invocation de tous les méchants"] = {
101079,
},
["Meteor Smash Birth - Lackey"] = {
101080,
},
["Invocation de Leyara"] = {
101081,
},
["Meteor Smash Birth - Leyara"] = {
101084,
101481,
},
["Force Player to Summon All the Bad Guys"] = {
101086,
},
["Ombres immobilisantes"] = {
101087,
101116,
},
["Trempé de lave"] = {
101088,
},
["Emote State - Dance"] = {
101090,
1233951,
},
["Téléportation vers les terres de Feu désactivée"] = {
101094,
},
["Tarecgosa Legendary Aura"] = {
101105,
},
["Détermination farouche"] = {
101111,
},
["Cinderslither Aura"] = {
101112,
},
["Nerveux"] = {
101114,
},
["Rot cendrelangue"] = {
101117,
},
["Ragnaros KC"] = {
101118,
},
["Éclair de doute"] = {
101119,
},
["Rot jet-de-magma"] = {
101121,
},
["Fire Druid: Abandon"] = {
101122,
},
["Cœur de Ragnaros"] = {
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
["Désarmer le joueur"] = {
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
["Graines du doute"] = {
101152,
},
["Flame Druid Teleport Away"] = {
101153,
},
["Whisper Timer Aura FINAL"] = {
101154,
},
["Voile d'eaux jaillissantes"] = {
101156,
},
["Cosmetic - Closed State"] = {
101160,
},
["Arme runique enflammée"] = {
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
["Bouclier ardent"] = {
101183,
},
["Médaillon de Leyara"] = {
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
["Invocation de Rongé"] = {
101194,
},
["Rage bouillonnante"] = {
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
},
["Reset Portal"] = {
101211,
},
["Etourdi + Hâte"] = {
101224,
},
["Frappe de Deth"] = {
101226,
},
["Deth métal"] = {
101227,
101261,
},
["Force Player to Drop Phase"] = {
101232,
108995,
},
["Volonté embrasée"] = {
101255,
},
["Force Player to Start Cutscene"] = {
101256,
108996,
},
["Disparaît"] = {
101259,
107550,
},
["Direction le terrain de la foire !"] = {
101260,
103582,
},
["Bienvenue à la foire !"] = {
101263,
},
["The Sanctuary Must Not Fall: Fail Quest"] = {
101264,
},
["Drake du Crépuscule du gladiateur vicieux"] = {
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
["Toxinamagma"] = {
101302,
},
["See Alysra - Before She's Killed"] = {
101311,
},
["Ambidextrie (Actif)"] = {
101315,
},
["Charge bondissante"] = {
101319,
150574,
153625,
154188,
190741,
190743,
202928,
213059,
227617,
230245,
271309,
308667,
308668,
317386,
323139,
323140,
323141,
331506,
346786,
1213925,
1213926,
1254111,
1255192,
},
["Éclair de feu vivant"] = {
101325,
},
["Croissance chaotique"] = {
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
["Nuage de soufre"] = {
101331,
101575,
171362,
171364,
},
["Lames de givre"] = {
101337,
101338,
101339,
218931,
},
["Proie suffocante"] = {
101340,
},
["Spirit's Vengeance Pet Saver"] = {
101349,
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
},
["Battle Pet Control Frames"] = {
101373,
},
["Etranglé"] = {
101385,
154026,
},
["Charge pyroclastique"] = {
101395,
},
["Fumée revigorante"] = {
101399,
},
["Signal de disparition du ballon"] = {
101402,
},
["Frénésie ardente"] = {
101405,
422779,
},
["Vengeance de Saurcroc"] = {
101406,
101407,
},
["Barre de plume de feu"] = {
101410,
},
["Tir impie"] = {
101411,
},
["Toiles incendiaires"] = {
101413,
},
["Nettoyer la boule puante (crédit de quête)"] = {
101414,
},
["[dnd] Toss Stink Bomb"] = {
101418,
},
["Detect Quest Invis 4"] = {
101419,
},
["Tahet emprisonné"] = {
101422,
},
["Kaliri brillant"] = {
101424,
},
["[DND] Voodoo Zombie - XX - Death Proc"] = {
101428,
101429,
},
["Déposer une cible"] = {
101438,
427732,
},
["Meteor Smash Birth - Druid of the Flame"] = {
101480,
},
["Flammes d'ascendence"] = {
101482,
},
["Etat embrasé"] = {
101486,
},
["Maître de la toile"] = {
101489,
},
["Battle Pet Unlock Engine"] = {
101490,
},
["Présence toxique"] = {
101491,
},
["Invocation d'eaux jaillissantes"] = {
101492,
},
["Poisson-globe violet"] = {
101493,
},
["Invocation d'Alysrazor"] = {
101494,
},
["Summon Splashing Waters Visual"] = {
101495,
},
["Aura de Deth’espoir"] = {
101497,
},
["Étoile de mer de lancer"] = {
101498,
},
["Cosmetic - Splashing Waters"] = {
101499,
},
["Création d’étoile de mer de lancer"] = {
101500,
},
["Partage de la vie"] = {
101502,
101503,
104821,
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
["[DND] Apple Bob - Create Apples"] = {
101507,
},
["Le Codex de Xerrath"] = {
101508,
},
["Valid Host"] = {
101513,
},
["Coups chargés"] = {
101515,
},
["Boule de feu magnétique"] = {
101518,
},
["Entraves des Morts-vivants"] = {
101525,
},
["Fermeture du portail"] = {
101526,
374408,
419128,
},
["Wisp Shield"] = {
101529,
},
["Désactiver la recherche de traqueur"] = {
101540,
},
["Serres-de-Flammes d'Alysrazor"] = {
101542,
},
["Coup du serpent volant"] = {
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
["Coup tournoyant de la grue"] = {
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
["Sombre secours"] = {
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
["Rebond"] = {
101571,
141140,
141141,
213915,
230672,
271614,
271629,
275458,
308118,
367666,
368648,
432581,
432582,
432600,
1257924,
1258409,
1297849,
1299854,
1299855,
},
["Trotteur du rivage rapide"] = {
101573,
},
["Boss Fire Portal State"] = {
101580,
},
["Enjoying A Cold One"] = {
101582,
},
["Prophet of the Flame Transform 01"] = {
101583,
},
["Transformation de Baleroc"] = {
101584,
},
["Trampoline MII"] = {
101586,
},
["Cœur-de-braise"] = {
101588,
101616,
101628,
101927,
101944,
},
["Remonter le temps"] = {
101590,
101591,
213220,
244632,
404070,
415562,
},
["Instantané temporel"] = {
101592,
101593,
},
["Totem de Baine"] = {
101594,
},
["Armure de jambe en peau de drake"] = {
101598,
101599,
},
["Lancer de totem"] = {
101601,
101602,
101603,
101613,
101614,
101615,
107837,
160853,
400823,
},
["Cognez !"] = {
101604,
102022,
},
["Prophet of the Flame Transform 02"] = {
101605,
},
["Diablourbie"] = {
101606,
},
["Magmaw Invis"] = {
101608,
},
["Cogne-Gnoll !"] = {
101612,
110230,
},
["Legendary Quest Aura"] = {
101617,
},
["Award Reputation - Boss Kill"] = {
101620,
},
["Visuels de Baine"] = {
101624,
254729,
},
["Tranche-métal"] = {
101630,
},
["Griffe de l’esprit"] = {
101631,
136675,
},
["Lumière lunaire cinglante"] = {
101632,
},
["Petite explosion"] = {
101640,
},
["Visage de Tarecgosa"] = {
101641,
407555,
},
["Transcendance"] = {
101643,
108868,
164009,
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
["Grosse explosion"] = {
101655,
},
["Sphère de coffre arcanique"] = {
101667,
},
["Appel de la caravane"] = {
101668,
132286,
},
["Inquiétude"] = {
101678,
},
["Mauvaise cible"] = {
101679,
},
["Frappe aléatoire"] = {
101680,
122009,
},
["Invocation d’une tornade"] = {
101681,
128464,
132670,
142717,
364497,
},
["Lancer le doute"] = {
101682,
},
["Chimères de nostalgie"] = {
101686,
},
["Lancer un gigantesque rocher"] = {
101688,
},
["Lancer un énorme rocher"] = {
101689,
},
["Perte de patience"] = {
101691,
},
["Brouillard du temps"] = {
101694,
},
["Lancer d’anneaux"] = {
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
179880,
179884,
181457,
181458,
181467,
200866,
200889,
200892,
226340,
},
["Singe de Sombrelune"] = {
101733,
},
["Cordiérite du Tréfonds rigide"] = {
101735,
},
["Cordiérite du Tréfonds orageuse"] = {
101740,
},
["Cordiérite du Tréfonds étincelante"] = {
101741,
},
["Cordiérite du Tréfonds solide"] = {
101742,
},
["Olivine elfique brumeuse"] = {
101743,
},
["Olivine elfique perforante"] = {
101744,
},
["Olivine elfique foudroyante"] = {
101745,
},
["Olivine elfique de sensei"] = {
101746,
},
["Olivine elfique infusée"] = {
101747,
},
["Olivine elfique zen"] = {
101748,
},
["Olivine elfique équilibrée"] = {
101749,
},
["Olivine elfique vive"] = {
101750,
},
["Olivine elfique trouble"] = {
101751,
},
["Olivine elfique radieuse"] = {
101752,
},
["Olivine elfique brisée"] = {
101753,
},
["Olivine elfique énergisée"] = {
101754,
},
["Olivine elfique dentelée"] = {
101755,
},
["Olivine elfique régalienne"] = {
101756,
},
["Olivine elfique énergique"] = {
101757,
},
["Olivine elfique leste"] = {
101758,
},
["Olivine elfique surpuissante"] = {
101759,
},
["Olivine elfique stable"] = {
101760,
},
["Corail de lave mortel"] = {
101761,
},
["Corail de lave intelligent"] = {
101762,
},
["Corail de lave tout-puissant"] = {
101763,
},
["Corail de lave intaillé"] = {
101764,
},
["Corail de lave poli"] = {
101765,
},
["Corail de lave résolu"] = {
101766,
},
["Corail de lave infrangible"] = {
101767,
},
["Corail de lave de champion"] = {
101768,
},
["Corail de lave adroit"] = {
101769,
},
["Corail de lave pernicieux"] = {
101770,
},
["Corail de lave téméraire"] = {
101771,
},
["Corail de lave féroce"] = {
101772,
},
["Corail de lave adepte"] = {
101773,
},
["Corail de lave effilé"] = {
101774,
},
["Corail de lave artistique"] = {
101775,
},
["Corail de lave raffiné"] = {
101776,
},
["Corail de lave habile"] = {
101777,
},
["Corail de lave transparent"] = {
101778,
},
["Corail de lave fragile"] = {
101779,
},
["Corail de lave obstiné"] = {
101780,
},
["Corail de lave splendide"] = {
101781,
},
["Corail de lave resplendissant"] = {
101782,
},
["Spinelle ombreux luisant"] = {
101783,
},
["Spinelle ombreux fiable"] = {
101784,
},
["Spinelle ombreux voilé"] = {
101785,
},
["Spinelle ombreux de représailles"] = {
101786,
},
["Spinelle ombreux gravé"] = {
101787,
},
["Spinelle ombreux mystérieux"] = {
101788,
},
["Spinelle ombreux purifié"] = {
101789,
},
["Spinelle ombreux changeant"] = {
101790,
},
["Spinelle ombreux de gardien"] = {
101791,
},
["Spinelle ombreux intemporel"] = {
101792,
},
["Spinelle ombreux de défenseur"] = {
101793,
},
["Spinelle ombreux souverain"] = {
101794,
},
["Grenat de la reine délicat"] = {
101795,
},
["Grenat de la reine précis"] = {
101796,
},
["Grenat de la reine brillant"] = {
101797,
},
["Grenat de la reine miroitant"] = {
101798,
},
["Grenat de la reine soutenu"] = {
101799,
},
["Pierre de lumière lisse"] = {
101800,
},
["Pierre de lumière subtile"] = {
101801,
},
["Pierre de lumière rapide"] = {
101802,
},
["Pierre de lumière cassée"] = {
101803,
},
["Pierre de lumière mystique"] = {
101804,
},
["Tome de découverte"] = {
101805,
},
["Heurt terrestre cosmétique"] = {
101806,
},
["Ring Toss Gossip"] = {
101808,
},
["Dépenser un jeton"] = {
101814,
},
["LAVE !"] = {
101818,
},
["Drake du Crépuscule du gladiateur sans pitié"] = {
101821,
},
["Affaiblissement de toutes les résistances"] = {
101822,
},
["Whack! Root"] = {
101829,
},
["Aspect Phase Spell"] = {
101830,
},
["Ramasser une grenouille dodue"] = {
101832,
101833,
},
["Hache en fusion"] = {
101834,
101836,
},
["[DND] Whack-a-Gnoll Kill Credit"] = {
101835,
},
["Souffle draconique"] = {
101837,
190752,
191773,
},
["Réparer la chariotte endommagée"] = {
101838,
},
["Dans l’ombre"] = {
101841,
},
["Éclairé par la lune"] = {
101842,
101946,
},
["Créer un fer à cheval"] = {
101845,
},
["Ferrer Loupiot"] = {
101847,
},
["Destruction de portail"] = {
101856,
218184,
220176,
245882,
247315,
},
["Effet de destruction de portail"] = {
101857,
},
["Enlever les anciens fers de Loupiot"] = {
101858,
},
["Cœur rapetissé"] = {
101860,
101873,
426643,
},
["Moudre les herbes exotiques"] = {
101863,
},
["Calligraphier la prédiction de Sayge"] = {
101868,
},
["Tireur d’élite !"] = {
101871,
267022,
},
["Fabriquer un prix de Sombrelune"] = {
101874,
},
["Chant final de Leyara"] = {
101875,
101876,
},
["Tir raté"] = {
101877,
},
["Soigner le forain blessé"] = {
101883,
},
["Musique de la vision d’Anachronos"] = {
101884,
},
["Broiement abominable"] = {
101885,
101886,
},
["Tarecgosa Intro Music"] = {
101887,
},
["Coup de pied au visage"] = {
101888,
158563,
158665,
199645,
306399,
433539,
1270770,
},
["Fire Hawk Bombing Run Song"] = {
101890,
},
["Gémissement des morts"] = {
101891,
192651,
200663,
201686,
224171,
},
["EoE Scene Music"] = {
101892,
},
["Annuler aura épouvantable"] = {
101895,
},
["Foothold Assault Song"] = {
101896,
101897,
},
["Fracas de neige"] = {
101907,
219493,
219497,
219520,
387683,
},
["Explosion de geist"] = {
101908,
},
["Invocation d’un étrange bonhomme de neige"] = {
101909,
},
["Lancer d’étrange bonhomme de neige"] = {
101910,
},
["Invocation d’un arbre du Voile d’hiver"] = {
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
["Lancer de geist"] = {
101919,
},
["Pantalon de soignemonde"] = {
101920,
},
["Jambards de tremblement de lave"] = {
101921,
},
["Protège-rêves de la Lumière"] = {
101922,
},
["Brassards de puissance insoumise"] = {
101923,
},
["Cuissards de mal purifié en pyrium"] = {
101924,
},
["Cuissards de destructeur irrésistible"] = {
101925,
},
["Les bases du courage"] = {
101928,
},
["Brassards de rédempteur d’âme"] = {
101929,
},
["Music 02 Aura"] = {
101930,
},
["Brassards de force destructrice"] = {
101931,
},
["Plates de poignets de garde des titans"] = {
101932,
},
["Jambières de champion de la Nature"] = {
101933,
},
["Jambières en mortécailles"] = {
101934,
},
["Jambières ombrelames"] = {
101935,
},
["Jambières de la terre déchirée"] = {
101936,
},
["Brassards de sérénité fluide"] = {
101937,
},
["Lancer d’arbre du Voile d’hiver"] = {
101938,
},
["Garde-poignets en mortécailles de tonnerre"] = {
101939,
},
["Garde-poignets ombrelames"] = {
101940,
},
["Brassards du chasseur-tueur"] = {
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
["Flamboiement instable"] = {
101980,
},
["Bombe à distorsion"] = {
101983,
101984,
102516,
102652,
},
["Ballon de l’Alliance"] = {
101986,
},
["Secouer le soda de baie lunaire"] = {
101988,
},
["Ballon de la Horde"] = {
101989,
260462,
},
["Gossip Create Rifle"] = {
101990,
101991,
},
["Dresser la bannière de Sombrelune"] = {
101992,
},
["Fabriquer une bannière de Sombrelune"] = {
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
["Invocation d’une bannière de Sombrelune"] = {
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
["Grenouilles panées"] = {
102050,
},
["Dummy 5.0 Talent"] = {
102052,
},
["Cuisiner une grenouille croustillante"] = {
102053,
},
["Frozen Servitor Spawn Missle"] = {
102059,
},
["Crachat putride"] = {
102063,
},
["Ground Slam Primer"] = {
102117,
},
["Annulation des Ailes magiques"] = {
102120,
},
["Tombe glaciale"] = {
102122,
103248,
103251,
103252,
241276,
1241463,
1241464,
1241468,
1241533,
1241556,
},
["Fissurer le sol"] = {
102124,
102127,
},
["Téléportation vers le sanctuaire draconique bleu"] = {
102126,
},
["Sol fissuré"] = {
102128,
102130,
1270862,
1306124,
1306125,
},
["Lave en éruption"] = {
102131,
394607,
394614,
394616,
394623,
468574,
468615,
},
["Casser l’armure"] = {
102132,
},
["Whack-a-Gnoll - Gnoll Spawn"] = {
102136,
},
["Whack-a-Gnoll - Player - action bar removed"] = {
102137,
},
["Javelot de lune"] = {
102149,
102150,
102151,
102152,
},
["Brûler la chair"] = {
102158,
126298,
126301,
},
["Fonte de l’ectofer"] = {
102165,
},
["Fonte du trillium"] = {
102167,
},
["Maître mineur zen"] = {
102168,
},
["Chariotte !"] = {
102178,
},
["Pluie de cœurs"] = {
102179,
},
["Yeux de la déesse"] = {
102181,
102248,
102605,
102606,
102608,
},
["Regard perçant d'Élune"] = {
102182,
102183,
},
["Frozen Servitor Spawn Aura"] = {
102185,
},
["Invocation d’un serviteur gelé"] = {
102187,
},
["Mallet Gossip"] = {
102188,
102189,
},
["Invocation d’une chariotte de Sombrelune"] = {
102190,
},
["Gossip for Tonk Controller"] = {
102191,
102192,
},
["Trait lunaire"] = {
102193,
171336,
1261700,
1263137,
},
["Phase Shift: Training Master Completion"] = {
102195,
},
["Rocher glacial"] = {
102198,
102199,
102480,
105432,
105433,
107848,
391203,
},
["Cercle des Arcanes"] = {
102206,
},
["Invocation d’un Air vivant"] = {
102207,
106299,
},
["Parfum asphyxiant"] = {
102208,
102233,
},
["Maître dépeceur zen"] = {
102220,
},
["Fabriquer une « gemme » étincelante"] = {
102221,
},
["Étourdissement de mort"] = {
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
["Épines perforantes"] = {
102238,
102239,
415063,
},
["Douce berceuse"] = {
102240,
102245,
102247,
},
["Larmes d’Élune"] = {
102241,
102242,
102243,
102244,
102249,
},
["Visuel de croissance"] = {
102253,
102255,
},
["Frappe chatoyante"] = {
102257,
248494,
},
["Brillance d’Élune"] = {
102258,
102259,
},
["Lame de la reine"] = {
102260,
248496,
},
["CPR: Power Bar"] = {
102261,
},
["Compression"] = {
102268,
167178,
},
["[DND] Player exits Tonk"] = {
102270,
},
["Électrochoc"] = {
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
305602,
305603,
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
["Visuel de tentacule"] = {
102279,
},
["Transfert bestial"] = {
102280,
137452,
},
["Reflet enchanté"] = {
102284,
102288,
102291,
102293,
102294,
},
["Sombre brume"] = {
102286,
102287,
362399,
362400,
},
["HMC Dummy Effect Vehicle 1"] = {
102290,
},
["Spawn Throwing Tentacle"] = {
102296,
},
["Sort de face leurre"] = {
102298,
},
["Pousse"] = {
102299,
128174,
132726,
136833,
153937,
295437,
295645,
302668,
302676,
307265,
317354,
341755,
345848,
362165,
372998,
411225,
},
["Frozen Servitor Spawn Disable Aura"] = {
102300,
},
["Déclencheur de tentacule"] = {
102302,
},
["CPR: Choking Trigger"] = {
102303,
},
["CPR: Choking Effect"] = {
102304,
},
["Contrôle de marionnette"] = {
102310,
},
["Ficelle de marionnette"] = {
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
314805,
314919,
},
["Grell grégaire"] = {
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
["Serviteur de la reine"] = {
102334,
207357,
207654,
223039,
},
["Sortie du Cercle terrestre"] = {
102336,
},
["Marqué !"] = {
102341,
264919,
267359,
275295,
303404,
360365,
},
["Ecorcefer"] = {
102342,
},
["Trotteur des forêts rapide"] = {
102346,
},
["Trotteur printanier rapide"] = {
102349,
},
["Inséparable rapide"] = {
102350,
},
["Protection cénarienne"] = {
102351,
102352,
},
["Scarabée des sables"] = {
102353,
},
["Enchevêtrement de masse"] = {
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
["Costume d’ogre-mage rouge"] = {
102362,
},
["Créer une grenouille croustillante"] = {
102363,
},
["Bénédiction du Vol de bronze"] = {
102364,
247100,
412830,
},
["Faux sarcophage"] = {
102365,
},
["Cuir embrumé"] = {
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
["Feu du verger"] = {
102372,
},
["Crachat de cidre"] = {
102375,
},
["Déflagration temporelle"] = {
102381,
177092,
257645,
393031,
395023,
418202,
436345,
436696,
},
["Bol de fruits"] = {
102386,
102426,
134299,
},
["Abandon de quête de Sombrelune"] = {
102391,
},
["Abandon de quête en Mulgore"] = {
102392,
},
["Carry Keg (TEMP)"] = {
102402,
},
["Force Reaction Sparring Trainees"] = {
102403,
},
["Poser le tonneau"] = {
102404,
},
["Flacon de parfum"] = {
102408,
},
["Lumière lunaire sombre"] = {
102414,
474658,
},
["Bol d’or"] = {
102415,
},
["Lire le parchemin de la flamme de l’été"] = {
102419,
},
["Lire le parchemin de la brise de l’automne"] = {
102423,
},
["Lire le parchemin de l’averse du printemps"] = {
102424,
},
["Lire le parchemin de la brume d’argent"] = {
102425,
},
["Force Reaction Jaomin Po"] = {
102429,
},
["Frozen Servitor Spawn Disable Effect"] = {
102443,
},
["Invocation de maître Li Fei"] = {
102445,
},
["Forcecast Summon Master Li Fei"] = {
102446,
},
["Cave of Scrolls Credit"] = {
102447,
},
["Sauver un fermier de Brise-de-Nectar"] = {
102451,
},
["Marteau de rétorsion"] = {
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
["Invocation d’un chef hozen"] = {
102459,
105290,
},
["Summon Hozu Chief Assistant 1"] = {
102461,
},
["Summon Hozu Chief Assistant 2"] = {
102462,
},
["Lames de glace"] = {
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
["Soutien lunaire"] = {
102472,
},
["The Art of War Initialize"] = {
102477,
},
["Jet de glace"] = {
102478,
275659,
},
["Orchard Survivor Guardian"] = {
102481,
},
["Summon Hozu Chief: Controller"] = {
102487,
},
["Dromadaire blanc"] = {
102488,
},
["Tyrande Achievement Tracker"] = {
102491,
},
["Orchard Survivor Turn-in"] = {
102492,
},
["Invocation de Spenny"] = {
102496,
},
["Invocation de Garrosh"] = {
102497,
120753,
135783,
135857,
173940,
306773,
},
["Fracas de feu"] = {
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
["Bénédiction de la flamme rouge"] = {
102508,
},
["Bénédiction de la flamme bleue"] = {
102509,
},
["Bénédiction de la flamme violette"] = {
102510,
},
["Création du tabard de conquête"] = {
102512,
102513,
},
["Hippogriffe corrompu"] = {
102514,
},
["Fire Crash Phase Shift"] = {
102515,
},
["Invocation de Mishka"] = {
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
["Suppression du sablier"] = {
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
["Incarnation : avatar d’Ashamane"] = {
102543,
252071,
},
["CPR Target: Choking Aura"] = {
102549,
},
["Immobiliser Thrall"] = {
102550,
},
["Prendre une orange"] = {
102553,
},
["Tient une orange"] = {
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
["Incarnation : Gardien d’Ursoc"] = {
102558,
394786,
},
["Incarnation : Appelé d’Élune"] = {
102560,
184747,
390414,
394013,
},
["Poigne de démon"] = {
102561,
105720,
},
["Téléportation vers l’entrée"] = {
102564,
213344,
225796,
412024,
},
["Nazgrim Grant Vision 01"] = {
102566,
},
["Coup de poing court"] = {
102568,
113833,
},
["Souffle infini"] = {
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
["Téléportation vers le sanctuaire draconique Rubis"] = {
102579,
247886,
},
["Chaînes de givre"] = {
102582,
},
["Fiery Explosion Periodic Aura"] = {
102584,
},
["Ban provoque un mogu"] = {
102587,
},
["Main de givre"] = {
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
["Texte du parchemin de la flamme de l’été"] = {
102617,
},
["Texte du parchemin de la brise de l’automne"] = {
102618,
},
["Texte du parchemin de l’averse du printemps"] = {
102619,
},
["Texte du parchemin de la brume d’argent"] = {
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
["Mur sacré"] = {
102629,
},
["Bénédiction de Huo"] = {
102630,
},
["Summon Undead Ship 01"] = {
102631,
},
["Invocation de l’esprit du feu"] = {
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
["Invocation de Piègeabulle"] = {
102656,
},
["Flèche du Temps"] = {
102658,
102659,
},
["Rosaire de Lumière"] = {
102660,
102661,
110008,
203691,
},
["Don souillé"] = {
102662,
102663,
109908,
},
["Broche de Varo’then"] = {
102664,
102665,
},
["Tissu de mensonges"] = {
102666,
102667,
},
["Sables du sablier"] = {
102668,
386475,
},
["Arrêt de l’entraînement"] = {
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
["Gardiennes du Bosquet"] = {
102693,
1226140,
},
["Bandage en éolaine"] = {
102697,
},
["Bandage lourd en éolaine"] = {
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
["Tombe glaciale supprimée"] = {
102722,
},
["Prisonnier !"] = {
102723,
},
["Défaire les liens"] = {
102724,
},
["Marque du silence"] = {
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
["Malédiction de la carpette"] = {
102737,
},
["Despawn Zeppelins"] = {
102739,
},
["Force du courage"] = {
102740,
102775,
},
["Evitement du serpent"] = {
102741,
102778,
},
["Maîtrise agile"] = {
102742,
102776,
},
["Agilité du tigre"] = {
102743,
102747,
},
["Hâte de la mangouste"] = {
102744,
102745,
102777,
},
["Esprit de sagesse"] = {
102746,
102780,
},
["Intelligence du sage"] = {
102748,
102779,
},
["Boss Emote - Garrosh 06"] = {
102753,
},
["Crédit de sauvetage de Metzen"] = {
102760,
},
["Boss Emote - Garrosh 07"] = {
102763,
},
["Boss Emote - Fizztrap 08"] = {
102764,
},
["Raillé"] = {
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
["Retrouver les friandises volées"] = {
102781,
},
["Crack Shot! - State Visual"] = {
102789,
},
["Vortex d’Ursol"] = {
102793,
102794,
118283,
127797,
},
["Corruption d’Aile de mort"] = {
102797,
},
["Over the Deep Blue Initialize"] = {
102798,
},
["Invocation de zeppelin"] = {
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
["Invocation du zeppelin pour la forêt de Jade"] = {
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
["Frappe de tentacule"] = {
102848,
},
["Invocation du vaisseau de l’Alliance"] = {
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
["Presser à mort"] = {
102860,
102861,
},
["Update Zone Auras + Boss Whisper"] = {
102863,
},
["Direction la foire !"] = {
102864,
},
["Lancer d’orange"] = {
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
["Invocation d’un chaudron bouillant"] = {
102879,
},
["Boiling Cauldron Threat"] = {
102880,
},
["Corde du chaudron"] = {
102881,
},
["Récolte minutieuse"] = {
102883,
},
["Boss Emote - Officer 01"] = {
102884,
},
["Cueillette d’extrait de cramoisine"] = {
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
["Voile de luminosité"] = {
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
["Portail vers le Néant distordu"] = {
102920,
225335,
228648,
},
["Vitesse gangrenée"] = {
102922,
},
["Coffret lourd"] = {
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
["Immobilisation de poigne de démon"] = {
102937,
},
["Malédiction de la grenouille"] = {
102938,
109314,
},
["Malédiction de la mouffette"] = {
102939,
},
["Malédiction de la tortue"] = {
102940,
},
["Malédiction de la grue"] = {
102941,
},
["Malédiction du crocodile"] = {
102942,
},
["Interaction avec l’ancien"] = {
102944,
},
["Shadowcloak Stalker Cosmetic"] = {
102951,
},
["The Rumpus: Summon Combatant"] = {
102952,
},
["Dans le Tohu-Bohu"] = {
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
["Annuler les transformations"] = {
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
["Invocation de Kiryn"] = {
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
["Ombres chercheuses"] = {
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
["Invocation de Rivett"] = {
102988,
105978,
106232,
113016,
125820,
131002,
},
["Saut de Rivett"] = {
102991,
},
["The Rumpus: Summon Brute"] = {
102993,
},
["Marche des ténèbres"] = {
102994,
103020,
158783,
158785,
158786,
193595,
355675,
1237880,
},
["Forage d’ombre"] = {
102995,
102996,
102997,
},
["Jet de riz"] = {
102998,
},
["Clear Rivett Tracking Quest"] = {
102999,
},
["Coup ahurissant"] = {
103000,
166779,
396019,
1259631,
},
["Ecran d’ombre"] = {
103004,
105915,
110231,
},
["Gorrok Rescue Script"] = {
103007,
},
["Ombres siphonnantes"] = {
103013,
103016,
},
["Flag Gorrok Tracking Quest"] = {
103014,
},
["Invocation de Gorrok"] = {
103015,
105980,
131003,
},
["Embusqué de l’ombre"] = {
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
["Invocation de Shokia"] = {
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
["Tortue de Sombrelune"] = {
103074,
},
["Ballon de Sombrelune"] = {
103076,
140218,
},
["Rock Jump C"] = {
103077,
},
["Forcecast Rock Jump C"] = {
103078,
},
["Left Bag Aura"] = {
103080,
},
["Ours dansant de Sombrelune"] = {
103081,
},
["Right Bag Aura"] = {
103082,
},
["Aura d’électricité"] = {
103105,
},
["Boss Emote - Unstable Solinoid"] = {
103106,
},
["Invocation de groupe de solénoïdes"] = {
103107,
},
["Cosmetic Rope Beam"] = {
103109,
119901,
119959,
},
["Libérer les jinyu"] = {
103115,
},
["Amadouer l’esprit de l’eau"] = {
103116,
},
["The Great Banquet: Summon Wu's Mug"] = {
103120,
},
["The Great Banquet: Despawn Wu's Mug"] = {
103121,
},
["Attraper l’esprit de l’eau"] = {
103124,
},
["Grumeau"] = {
103125,
},
["Remplissage du tonneau"] = {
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
["Cisaille vertueuse"] = {
103149,
103151,
103161,
},
["Teleport to Playful Spirit Location 1"] = {
103152,
},
["Résidu de cramoisine"] = {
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
["Invocation de l’esprit de l’eau"] = {
103163,
103538,
104017,
105891,
108983,
},
["Pompette"] = {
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
["Renne d’assistant"] = {
103170,
},
["Vengeance de la terre"] = {
103173,
103174,
103176,
103177,
103178,
165843,
},
["Ombres suintantes"] = {
103175,
103182,
201037,
205014,
205015,
},
["Sang noir de la terre"] = {
103180,
103785,
103851,
},
["Sauver le bébé"] = {
103181,
},
["Cheval des montagnes"] = {
103195,
},
["Cheval des montagnes rapide"] = {
103196,
},
["Invocation de dynamite de fortune"] = {
103205,
},
["An Windfur Companion (Summon)"] = {
103206,
},
["Proximité risquée"] = {
103220,
},
["Déjadification"] = {
103224,
},
["Activation de la catapulte"] = {
103231,
122204,
},
["Invocation d'un soldat mort"] = {
103233,
},
["Regard frappant"] = {
103236,
},
["The Debriefing 02: Summon Sully Vehicle"] = {
103237,
},
["The Debriefing 02: Teleport In"] = {
103239,
},
["Vaisseau de l’Alliance"] = {
103240,
},
["Obéissance totale"] = {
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
["Assembler la cage à raton-laveur"] = {
103253,
},
["Jade foudroyante"] = {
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
["Rapport de Sully"] = {
103274,
},
["The Debriefing 02: Assemble Raccoon Cage Effect"] = {
103290,
},
["Shadowcloak Threat Clear"] = {
103319,
},
["Contenu du chariot à ballons"] = {
103320,
},
["Thundering Jade (effect)"] = {
103323,
},
["Heure du Crépuscule"] = {
103327,
106174,
106370,
106371,
106389,
},
["Generic Quest Invisibility Detection 20"] = {
103339,
},
["Cisaille du Crépuscule"] = {
103362,
103363,
103526,
},
["Activer le distributeur de drones"] = {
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
["Remplacer un Guide pratique de Sombrelune manquant"] = {
103413,
},
["Shadow Ambusher Stealth Buff"] = {
103420,
},
["Défenseur héroïque"] = {
103421,
},
["Rapport de Rell"] = {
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
["Ombres perturbantes"] = {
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
["Invocation d’une caisse de fournitures intacte"] = {
103446,
},
["Player Summon Supply Crate"] = {
103447,
},
["Generic Quest Invisibility Detection 21"] = {
103458,
},
["Jadification"] = {
103475,
104147,
104563,
134216,
},
["Examen de la statue de jade"] = {
103487,
},
["Cristal de résonance"] = {
103494,
103545,
103640,
},
["Vide de la destruction"] = {
103521,
103571,
103627,
103946,
104002,
105336,
109187,
110780,
},
["Diffusion du Vide"] = {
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
["Sélection de la cible"] = {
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
["Sans danger"] = {
103541,
317106,
},
["The Debriefing 02: Summon Master"] = {
103542,
},
["The Debriefing 02: Despawn Summons"] = {
103543,
},
["Chariotte de Sombrelune"] = {
103544,
},
["Zeppelin de Sombrelune"] = {
103549,
},
["Cleanse Spirit Trigger"] = {
103551,
},
["Invocation de l’amiral Taylor"] = {
103552,
},
["Cleanse Spirit Target"] = {
103553,
},
["Trait de jade"] = {
103554,
},
["Fouet de jade"] = {
103555,
},
["Bombe fumigène asphyxiante"] = {
103558,
103790,
1266593,
1266595,
},
["Interruption de Fouet de jade"] = {
103560,
},
["Barrière de lames inférieure"] = {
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
["Rapport de Yu"] = {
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
["Réduit au silence"] = {
103587,
},
["Jeune hippocampe"] = {
103588,
},
["Frozen Servitor Spawn Missle 2"] = {
103589,
},
["Frozen Servitor Spawn Missle 3"] = {
103590,
},
["Invocation de Karasshi l’Audacieux"] = {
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
["Lancer de couteau"] = {
103597,
197131,
278092,
278093,
278096,
328969,
419460,
440105,
440107,
448030,
1222072,
1222086,
},
["Purifying Light Targeting"] = {
103600,
},
["Fermé !"] = {
103602,
},
["Charmer Taylor"] = {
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
["Rapport d’Amber"] = {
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
["Corruption profonde"] = {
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
["Invocation d’un rhino de monte dressé"] = {
103633,
},
["Vapeurs fusionnantes"] = {
103635,
103968,
108233,
108235,
},
["Invocation d’un cristal de résonance"] = {
103639,
},
["Projection gluante"] = {
103644,
151052,
151079,
152423,
152693,
152694,
250684,
327459,
},
["Déflagration purificatrice"] = {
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
["Fumée onirique"] = {
103652,
},
["Purifié"] = {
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
["Magifrappe"] = {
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
["Vague de vertu"] = {
103676,
103677,
103678,
103680,
103681,
103684,
},
["Croissance de Vague de vertu"] = {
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
["Frappe magistrale"] = {
103695,
245932,
245936,
245986,
247155,
},
["Frappe jumelle"] = {
103696,
271455,
},
["Invocation de la sorcière de jade"] = {
103701,
},
["The Debriefing 01: Summon Leader"] = {
103702,
},
["The Debriefing 01: Force Summon Leader"] = {
103703,
},
["Sang de Go'rath"] = {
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
["Feu d’artifice de Sombrelune"] = {
103740,
},
["Coup de pied au destructeur inoccupé"] = {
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
["Epiphanie du Crépuscule"] = {
103754,
103755,
},
["Crépuscule enveloppant"] = {
103762,
},
["Displacement Removal"] = {
103764,
},
["Crépuscule corrupteur"] = {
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
["Croissance du crépuscule corrupteur"] = {
103773,
},
["Crépuscule"] = {
103774,
103775,
108558,
137532,
137535,
198400,
198401,
198402,
198408,
198432,
198464,
212464,
213782,
213784,
213785,
213786,
213833,
236556,
243499,
248813,
248814,
259349,
264571,
1255713,
1260279,
1302705,
1302726,
1302727,
1302728,
},
["Vague du Crépuscule"] = {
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
["Feu amplificateur"] = {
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
["Totem de feu amplificateur"] = {
103819,
108374,
},
["The Debriefing 04: Force Switch to Seat 1"] = {
103820,
},
["Vortex terrestre"] = {
103821,
104512,
109615,
},
["The Debriefing 04: Force Switch to Seat 2"] = {
103825,
},
["Doublement"] = {
103827,
},
["Porteguerre"] = {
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
["Tirer sur Sully"] = {
103841,
},
["The Debriefing 04: Sully's Unit Frame"] = {
103843,
},
["The Jade Witch update"] = {
103845,
},
["Essence mystérieuse supérieure"] = {
103847,
},
["Essence mystérieuse inférieure"] = {
103848,
},
["The Debriefing 04: Summon 30 Second Timer"] = {
103849,
},
["Création d'un éclat éthérien"] = {
103850,
},
["The Debriefing 04: Force Hozen Guard Check"] = {
103852,
},
["The Debriefing 04: Summon Hozen Guard, Wander"] = {
103854,
},
["Jet de jade"] = {
103855,
},
["The Debriefing 04: Summon Hozen Guard, Patrol"] = {
103856,
},
["The Debriefing 04: Hozen Guard Check Backup"] = {
103858,
},
["Nova de jade"] = {
103859,
},
["The Debriefing 04: Spacer Aura 06"] = {
103865,
},
["The Debriefing 04: Summon Barrel"] = {
103867,
},
["Téléportation vers le sanctuaire draconique noir"] = {
103868,
},
["The Debriefing 04: Summon 35 Second Timer"] = {
103871,
},
["Invocation de Zin'Jun"] = {
103883,
},
["Renforcer le bâton de Pei Zhi"] = {
103884,
},
["Bâton de Pei Zhi"] = {
103885,
},
["Repose en paix"] = {
103897,
1297446,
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
["Torrent de givre"] = {
103904,
103962,
104050,
104055,
104058,
304507,
304508,
304509,
304512,
304514,
},
["The Debriefing 04: Summon Hellscream's Vanguard"] = {
103906,
},
["The Debriefing 04: Summon Hozen Guard, Charge Stage 6"] = {
103907,
},
["Invocation du chat de la sorcière de jade"] = {
103910,
},
["Ping Zin'Jun 05"] = {
103912,
},
["Semer la peur"] = {
103913,
245231,
},
["Bénédiction d’Élune"] = {
103917,
103918,
},
["Colère d’Élune"] = {
103919,
105073,
105075,
357439,
422534,
},
["Tuer tombeau de glace"] = {
103921,
},
["Durée du combat"] = {
103925,
},
["Durée de la fête"] = {
103929,
},
["Fête arrosée !"] = {
103930,
},
["Faites la fête !"] = {
103931,
444674,
444676,
},
["Eaux d’éternité"] = {
103952,
103954,
},
["Eaux guérisseuses"] = {
103956,
164887,
178661,
260874,
303437,
389312,
},
["Gangrelame"] = {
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
["Don de sang"] = {
103969,
},
["Brûlure gangrenée"] = {
103972,
180367,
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
241262,
243255,
248500,
248501,
248502,
251993,
252457,
},
["Interrupt Ritual Completion"] = {
103975,
},
["Plaque de cuisson crânienne"] = {
103977,
103997,
},
["[DND] Spirit Catcher Visual"] = {
103979,
},
["Posture du tigre féroce"] = {
103985,
},
["Ox Cart Guardian Aura"] = {
103986,
},
["Flammes abyssales"] = {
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
["Visée laser"] = {
104005,
},
["Pousser"] = {
104008,
359132,
362166,
373002,
1309457,
},
["Break Gong Credit"] = {
104012,
},
["Emote Stun"] = {
104015,
},
["Cible valide"] = {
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
["Lanterne lunaire"] = {
104047,
},
["Lanterne de fête"] = {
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
["Bâton déchaîné de Pei Zhi"] = {
104105,
},
["The Debriefing 03: Summon Socks"] = {
104114,
},
["Libérer l'esprit du feu"] = {
104115,
},
["Forcecast - Unleashed Staff of Pei-Zhi"] = {
104116,
},
["The Debriefing 03: Summon Widow"] = {
104119,
},
["Texte de sagesse simiesque"] = {
104126,
},
["Sagesse simiesque"] = {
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
["Morsure enivrante"] = {
104195,
},
["REMOVE Quest Invis 3 (Targeted)"] = {
104196,
},
["Ruée de démon"] = {
104205,
188857,
},
["Unit Frame Test"] = {
104212,
},
["Tir lunaire"] = {
104214,
104313,
104688,
423924,
},
["Fournir un échantillon de toxine"] = {
104215,
},
["Poison contre les Hozen de Kiryn"] = {
104236,
},
["Consommé de carpe dorée"] = {
104237,
},
["Lancer le poison de Kiryn"] = {
104238,
},
["[DND] Shan Escape"] = {
104241,
},
["Sobering Herb Effect"] = {
104244,
},
["Poisson pané"] = {
104297,
},
["Steak de tigre grillé au feu de bois"] = {
104298,
},
["Poisson de l’Éternel printemps"] = {
104299,
},
["Côtelettes au poivre noir et aux crevettes"] = {
104300,
},
["Carottes sautées"] = {
104301,
},
["Sauté de la vallée"] = {
104302,
},
["Nouilles de riz à la brume de mer"] = {
104303,
},
["Soupe de brumes tourbillonnantes"] = {
104304,
},
["Tortue braisée"] = {
104305,
},
["Ragoût de poisson mogu"] = {
104306,
},
["Raviolis aux crevettes"] = {
104307,
},
["Saumon de l’esprit du feu"] = {
104308,
},
["Surprise de crabe à la vapeur"] = {
104309,
},
["Rôti de sauvagine"] = {
104310,
},
["Plat de poissons jumeaux"] = {
104311,
},
["Rouleaux de printemps de Chun Tian"] = {
104312,
},
["Appel des traqueffrois"] = {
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
["Diablotin sauvage"] = {
104317,
215817,
215818,
215819,
279910,
296553,
464894,
1250204,
},
["Ejection de tous vos passagers"] = {
104321,
104325,
104327,
104328,
104329,
104331,
},
["Drain psychique"] = {
104322,
104323,
207175,
207412,
},
["Vents effrayés"] = {
104332,
},
["Frightened Winds Aura"] = {
104333,
},
["+9 à toutes les caractéristiques"] = {
104335,
},
["Rapport de Riko"] = {
104342,
104344,
},
["Rapport de Kiryn"] = {
104343,
},
["Rapport de Shokia"] = {
104345,
104474,
104475,
},
["Regard d’ombre"] = {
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
["Invocation de véhicule"] = {
104364,
207456,
207506,
207574,
207575,
209635,
267258,
267453,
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
["Invocation de Coquillart"] = {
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
["Sang noir de Go’rath"] = {
104377,
104378,
},
["Maître cuisinier zen"] = {
104382,
125322,
},
["Esquive majeure"] = {
104385,
},
["Intelligence formidable"] = {
104389,
},
["Armure formidable"] = {
104392,
},
["Sombre lance"] = {
104394,
},
["Caractéristiques glorieuses"] = {
104395,
},
["Souffle inspirant"] = {
104396,
109064,
},
["Scouting Report 03: Summon Riko Vehicle"] = {
104399,
},
["Mur d’ombre"] = {
104400,
200181,
},
["Protection supérieure"] = {
104401,
},
["Coup critique excellent"] = {
104404,
},
["Précision supérieure"] = {
104408,
},
["Flou de la vitesse"] = {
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
["Pas du pandaren"] = {
104414,
},
["Scouting Report 03: Summon Master"] = {
104415,
},
["Hâte excellente"] = {
104417,
},
["Scouting Report 03: Despawn Summons"] = {
104418,
},
["Force formidable"] = {
104419,
},
["Maîtrise excellente"] = {
104420,
},
["Aspersion dégrisante"] = {
104422,
},
["Chant-du-Vent"] = {
104423,
104425,
104509,
104510,
125373,
126014,
},
["Esprit de jade"] = {
104427,
104993,
},
["Elemental Force (DND)"] = {
104428,
},
["Force élémentaire"] = {
104430,
116616,
154457,
154458,
},
["Acid Rain INVOLUNTARY Ejection Spell"] = {
104431,
},
["Danse d’acier"] = {
104434,
118334,
118335,
120032,
272026,
408975,
408976,
},
["Colosse"] = {
104440,
116631,
},
["Flowing Water (DND)"] = {
104441,
},
["Mélodie de la rivière"] = {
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
["Invocation de Ji Patte de Feu"] = {
104450,
105306,
117973,
},
["Scouting Report 04: Summon Shokia Vehicle"] = {
104462,
},
["Lancer d’étoile"] = {
104463,
},
["Throwing Star Impact"] = {
104464,
},
["Entrée gangrenée"] = {
104468,
},
["Scouting Report 04: Despawn Summons"] = {
104469,
},
["Poisson explosé"] = {
104470,
},
["Scouting Report 04: Sniper Rifle Teleport"] = {
104471,
},
["Scouting Report 04: Summon Kiryn"] = {
104472,
},
["Arrêt de l’histoire"] = {
104473,
},
["Scouting Report 04: Force Switch to Seat 1"] = {
104476,
},
["Scouting Report 04: Force Switch to Seat 2"] = {
104477,
},
["Charger l’anneau décodeur"] = {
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
["Eaux alcoolisées"] = {
104495,
},
["Scouting Report 04: Summon Riko"] = {
104505,
},
["Eau rafraîchissante"] = {
104513,
367177,
},
["Poney de Sombrelune"] = {
104515,
},
["Lumière filtrante"] = {
104516,
104528,
},
["Bélier de Khaz Modan"] = {
104517,
},
["Reverse Cast Rope Beam"] = {
104526,
},
["Fleur de poison"] = {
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
["Barrage de magma"] = {
104540,
104545,
150004,
150006,
150007,
150011,
150306,
167465,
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
["Livraison du cerf ivre"] = {
104542,
},
["Initialize"] = {
104555,
},
["Ping Bird"] = {
104560,
},
["Windsong (DND)"] = {
104561,
104562,
},
["Donner au personnage-joueur le cryptogramme roussi"] = {
104569,
},
["Cosmetic - Skipping Aura"] = {
104570,
},
["Invocation d'Aysa"] = {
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
["Décryptage"] = {
104581,
123542,
123545,
123602,
283065,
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
["Appel du sagesprit"] = {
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
["Bestiole heureuse"] = {
104619,
354102,
},
["Contrôle des tonneaux"] = {
104621,
105036,
105740,
105773,
105777,
},
["Création de la pétition de marchands"] = {
104629,
},
["Ramasser la pétition de marchands"] = {
104644,
},
["Widow Greenpaw Death Sequence"] = {
104656,
},
["[DND] Absorb Wayward Ancestor Trigger"] = {
104659,
},
["Invocation de Ventenuit"] = {
104670,
},
["Dreadlord Debilitator Cosmetic"] = {
104672,
},
["Scouting Report 02: Summon Harmless Raccoon"] = {
104676,
},
["Battoir débilitant"] = {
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
["Une autre tournée"] = {
104685,
},
["[DND] Wayward Ancestor Transform/Visual"] = {
104689,
},
["Scouting Report 03: Kiryn Transform"] = {
104696,
},
["Éclatement du Maelström"] = {
104698,
},
["Shin Kill Credit"] = {
104701,
},
["[DND] Back to Nature"] = {
104702,
},
["Filet jinyu"] = {
104716,
107355,
},
["Scouting Report 03: Summon Soldier"] = {
104719,
},
["Heaume de soldat"] = {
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
["Equipement d’assassin"] = {
104726,
106283,
136033,
},
["Scouting Report 04: Summon Barrel"] = {
104728,
},
["Invocation d’un esprit de bête pacifique"] = {
104732,
},
["Aysa Wind Chamber Guardian Aura"] = {
104734,
},
["Tisane"] = {
104735,
},
["Invocation d’un esprit bestial déchaîné"] = {
104736,
},
["Lancer un flacon à esprit"] = {
104737,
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
["Vision démoniaque"] = {
104746,
186631,
},
["Submerger la taupe mécanique"] = {
104747,
},
["Forcecast to Master for Aysa See Invis"] = {
104748,
},
["Captain Rufus Hardwick Credit"] = {
104755,
},
["Éclat d’âme"] = {
104756,
104759,
123171,
224369,
224370,
224372,
281592,
357275,
},
["Téléportation vers le sanctuaire draconique émeraude"] = {
104761,
},
["Phase Shift: Dragon Fight + Normal"] = {
104762,
},
["Téléportation vers le sanctuaire draconique Bronze"] = {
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
["Invocation de compagnon Jian"] = {
104770,
},
["Collar State"] = {
104771,
},
["Résolution interminable"] = {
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
["Lame magique de Varo’then"] = {
104815,
104816,
104817,
104818,
104819,
},
["Lame enchâssée"] = {
104820,
104823,
109542,
},
["Arc Magifrappe"] = {
104822,
105523,
105524,
},
["Feu dégrisant"] = {
104838,
},
["Feu d’artifice trop chargé"] = {
104855,
},
["[DND] Polymorph Impact Only Visual"] = {
104857,
},
["Douleur insupportable (effet de zone)"] = {
104876,
},
["Boss Emote - Alison Devay 01"] = {
104881,
},
["Fureur de Shango"] = {
104888,
},
["Sang noir de Shu’ma"] = {
104894,
110746,
},
["Bière abominable"] = {
104895,
},
["Sang ombreux de Shu'ma"] = {
104896,
110748,
},
["Sang écarlate de Shu'ma"] = {
104897,
110750,
},
["Sang acide de Shu'ma"] = {
104898,
110743,
},
["Captain Ardan Blastbarrel Credit"] = {
104899,
},
["Sang cobalt de Shu'ma"] = {
104900,
105027,
110747,
},
["Sang luminescent de Shu'ma"] = {
104901,
108221,
110753,
},
["Drain d’essence"] = {
104905,
104906,
108610,
173356,
174740,
176701,
176859,
183510,
186048,
199837,
205111,
205112,
221711,
221715,
256878,
265658,
265660,
265664,
265666,
266036,
275553,
275554,
288411,
310206,
314992,
314993,
314994,
314995,
320861,
325815,
325821,
325823,
325835,
327052,
327771,
327773,
330407,
339782,
339788,
339888,
346651,
346653,
346654,
351675,
351676,
382087,
444401,
444461,
448096,
448097,
448098,
1224458,
1228085,
1229485,
1229488,
1294356,
1294357,
1294358,
},
["Bière explosive"] = {
104909,
441518,
453810,
},
["Blastbarrel Crew Primer"] = {
104910,
},
["Hobgobelin en colère"] = {
104917,
104918,
},
["Banquet pandaren"] = {
104924,
104958,
105190,
},
["Toucher corrupteur"] = {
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
["Méditer"] = {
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
},
["Meditate - Stun and Invis"] = {
104947,
104974,
114269,
},
["Sommeil Zzz"] = {
104951,
104984,
},
["Kit de parachutiste de l’Âme des dragons"] = {
104953,
105008,
},
["Summon Stealth Bomber 1"] = {
104960,
},
["Gangredrain"] = {
104961,
},
["Lasso à panda roux"] = {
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
["Panda roux pris au lasso"] = {
104971,
105512,
},
["Use Standing"] = {
104975,
114246,
123475,
},
["Drunk Red Panda Credit"] = {
104976,
},
["Agenouillé"] = {
104978,
105591,
114247,
197227,
259299,
316094,
},
["Invocation de bougie"] = {
104979,
114248,
},
["S’asseoir"] = {
104980,
1282505,
},
["Invocation de Ka Pao"] = {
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
["Eau dans la figure"] = {
104988,
105142,
105604,
105719,
},
["Réveil"] = {
104992,
105608,
122531,
154767,
182117,
203824,
203829,
210000,
212051,
213689,
226072,
233141,
257330,
262040,
280522,
301152,
325783,
334629,
339465,
348916,
415174,
415177,
},
["Don de Sargeras"] = {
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
["Invocation de gelée"] = {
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
["Invocation d’un élémentaire"] = {
105000,
135279,
158365,
267496,
267535,
346132,
346134,
347796,
347797,
354554,
354555,
364507,
370332,
403268,
455814,
},
["Invocation d'une montgolfière"] = {
105002,
},
["Contrôleur d’apparition"] = {
105003,
},
["Briser le Gangrecristal"] = {
105004,
},
["Comète flamboyante"] = {
105007,
},
["Speak to Shen-zin Su Credit"] = {
105010,
},
["[DND] Cancel Shapeshift and Mounts"] = {
105011,
},
["Échelle augmentée de 50%"] = {
105014,
},
["Un pont entre ciel et terre"] = {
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
["Sang brûlant"] = {
105033,
108218,
},
["[ph] Undead"] = {
105037,
},
["Déchirure du Néant"] = {
105041,
140138,
140258,
186953,
189891,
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
["Invocation de siège furtif"] = {
105042,
},
["Éclat du gangrecristal"] = {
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
["Invocation d'un gangrechien"] = {
105053,
105054,
180150,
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
["Haine vengeresse"] = {
105065,
105067,
105069,
444409,
444410,
444466,
},
["Barrage de projectiles des Arcanes"] = {
105066,
105068,
},
["Tan-Chao State"] = {
105071,
},
["Main d’Élune"] = {
105072,
109546,
},
["Fel Crystal Arc Meltdown"] = {
105074,
},
["See Quest Invis 7 (Targeted)"] = {
105076,
},
["Destruction du traqueur de gangrecristal"] = {
105079,
},
["Generic Ride Aura Seat 1"] = {
105080,
},
["Lichette de liche"] = {
105086,
},
["Wisdom of the Ages Event Script"] = {
105087,
105660,
},
["Échantillon d’ombre"] = {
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
["Bière de feu"] = {
105091,
},
["Summon Personal Tan-Chao Bunny"] = {
105092,
},
["Nova de gangrefeu"] = {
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
["Clear Auras"] = {
105105,
105670,
270706,
271954,
283941,
},
["Meditation Script SEAT 02"] = {
105111,
105271,
114264,
},
["Brume de méditation"] = {
105112,
105272,
105716,
114266,
},
["Meditation: Power Bar"] = {
105113,
105274,
},
["Relaxation"] = {
105114,
},
["Overseer Moxx Credit"] = {
105116,
},
["Ouverture du tan-chao"] = {
105117,
},
["Traqueur de gangrecristal détruit"] = {
105119,
},
["Tan-Chao Energize"] = {
105120,
},
["Lionceau de Sombrelune"] = {
105122,
},
["Marche à travers le temps"] = {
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
["Inferno !"] = {
105141,
335528,
335532,
335538,
335544,
},
["Miroir de vérivision"] = {
105147,
},
["Brumes d’émeraude"] = {
105148,
209251,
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
["Grand banquet pandaren"] = {
105193,
105194,
},
["Connecteur mort"] = {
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
["Maître alchimiste zen"] = {
105208,
},
["Ultraxion Cosmetic"] = {
105211,
109414,
},
["Ralentissement du temps"] = {
105214,
},
["Arcane Sphere Passive Periodic"] = {
105217,
},
["Lance-flammes abyssal"] = {
105218,
},
["Invocation d'un espion elfe de la nuit"] = {
105220,
},
["Imbibé"] = {
105222,
},
["Résidu"] = {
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
["Ballon vert"] = {
105228,
231813,
},
["Ballon jaune"] = {
105229,
},
["Violent mal de tête"] = {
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
["Flamme immortelle"] = {
105238,
},
["Implosion de portail démoniaque"] = {
105239,
},
["Invocation d’une sphère arcanique"] = {
105240,
},
["Absorption de sang"] = {
105241,
105244,
106005,
279036,
},
["One Hand Clapping Initialize"] = {
105242,
},
["Invocation d’un mur de feu"] = {
105243,
},
["Summon Fel Firewall Cosmetic PH"] = {
105247,
},
["Sang absorbé"] = {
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
["Tempête gelée"] = {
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
["Retranchement aqueux"] = {
105259,
110317,
113836,
},
["Shadow Hunter Urko'jin Credit"] = {
105264,
},
["Vague de glace"] = {
105265,
105314,
111854,
120036,
120037,
},
["[DND] Shan Jitong Transform"] = {
105283,
},
["Ciblage"] = {
105285,
143717,
143720,
149469,
149470,
260096,
274165,
278390,
288422,
293859,
295281,
464460,
464469,
1216299,
1250044,
1273128,
1273129,
1273132,
},
["Glace fracassée"] = {
105289,
396667,
408763,
},
["Frappe du chef"] = {
105291,
},
["Captain Cartheron Credit"] = {
105292,
},
["Lancer un navet"] = {
105296,
105511,
105513,
},
["Lancer une pastèque"] = {
105301,
105519,
},
["Longe cristalline"] = {
105311,
105482,
},
["Surcharge cristalline"] = {
105312,
1233917,
},
["The Mission: Summon Crash Seat"] = {
105319,
},
["Colère onirique"] = {
105325,
},
["[DND] Cancel Action Bars on Quest Complete"] = {
105326,
},
["Summon Questgiver Bunny"] = {
105330,
},
["Invocation de maître Shang Xi"] = {
105333,
106623,
126040,
},
["Attraction du portail"] = {
105334,
105335,
105339,
105386,
105531,
},
["Ombres"] = {
105340,
151151,
151152,
173497,
305026,
},
["Canalisation de chasse"] = {
105353,
},
["Longe de rancher"] = {
105355,
105402,
},
["Compteur de cerfs"] = {
105356,
},
["Emote State Stun (VH Priority, Force Ground Tier)"] = {
105358,
},
["To Bridge Earth and Sky: Summon Shan Jitong Gate Bunny Outro"] = {
105364,
},
["Gate State"] = {
105365,
},
["Envol de la plaque à gauche"] = {
105366,
},
["Conduit de foudre"] = {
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
["Barrage du verger"] = {
105368,
},
["Coup de poing du verger"] = {
105370,
},
["Looping"] = {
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
["Collecte de truite"] = {
105382,
},
["Purification du verger"] = {
105383,
},
["Trigger Maelstrom Movie"] = {
105384,
},
["Enchaînement de dragon"] = {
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
["Traquenard de dragon"] = {
105398,
},
["Hunting Lock on Fixate"] = {
105399,
},
["Dévoration de dragon"] = {
105400,
},
["Huile électrifiée"] = {
105406,
},
["Recently Shocked (DND)"] = {
105412,
},
["Vomi de crocilisque"] = {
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
["Combinaison de couleurs"] = {
105420,
105435,
105436,
105437,
105439,
105440,
105441,
},
["Kit d’animation du final de Mannoroth"] = {
105422,
},
["Strip Aura: Staff of Pei-Zhi (Target)"] = {
105428,
},
["Griffure de dragon"] = {
105429,
},
["Etourdissement de démon"] = {
105430,
},
["Bébés araignées !"] = {
105434,
},
["Chaleur caustique"] = {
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
["Poser le piège"] = {
105447,
189038,
302587,
},
["Remplissage du trou de marmotte"] = {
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
["Donner un coup de pied à la marmotte"] = {
105456,
},
["Provoquer la marmotte"] = {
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
["Aggro de boule de feu gangrenée"] = {
105469,
105491,
},
["Lancer le tofu extra-épicé"] = {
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
["Plasma incendiaire"] = {
105479,
109379,
},
["Poigne enflammée"] = {
105490,
},
["Cancel Fel Fireball Aggro"] = {
105492,
},
["Proie facile"] = {
105493,
},
["Tracked Lock on Player"] = {
105496,
},
["Coup de poing de Fourrure de Vent"] = {
105497,
},
["Invocation d'un tourbillon Fourrure-de-Vent"] = {
105498,
},
["Foyer dégrisant"] = {
105499,
},
["Zen"] = {
105501,
131221,
1241136,
},
["Invocation de Mam’zelle Fanny"] = {
105508,
115583,
},
["Attack Me Peroth'arn"] = {
105509,
},
["Vrilles avides"] = {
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
["Ouvrir la boîte"] = {
105518,
},
["Sauver un marin blessé"] = {
105520,
129340,
},
["Frénésie infinie"] = {
105521,
},
["Lancer de nouvel ami"] = {
105522,
},
["Vivacité gangrenée"] = {
105526,
},
["Coloration bleue"] = {
105527,
108268,
},
["Cosmetic - Polution Aura 2"] = {
105529,
},
["Cosmetic Roar"] = {
105533,
},
["Invocation de tentacule"] = {
105535,
},
["Explosion de boule de feu gangrenée"] = {
105538,
},
["Diffusion de mana"] = {
105539,
108228,
110742,
},
["Fin de Dissimulation"] = {
105541,
},
["Absorption d'énergie gangrenée"] = {
105543,
},
["Décomposition gangrenée"] = {
105544,
},
["Gangretrouble"] = {
105545,
},
["Fin (épuisé)"] = {
105548,
},
["Apparition d’un Tentacule caustique"] = {
105549,
},
["Blistering Tentacle Ride Vehicle"] = {
105550,
},
["Apparition de Tentacules caustiques"] = {
105551,
},
["Item - Death Knight T13 Blood 2P Bonus"] = {
105552,
},
["Livraison des graines de lotus"] = {
105553,
},
["Volonté héroïque"] = {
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
["Pierre d’alchimiste zen"] = {
105574,
136197,
},
["Mannoroth Achievement Spell"] = {
105576,
},
["Bière alléchante"] = {
105583,
127894,
},
["Invocation de brume anodine"] = {
105584,
},
["Item - Death Knight T13 Blood 4P Bonus"] = {
105587,
},
["Engeance vampirique"] = {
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
["Saoul"] = {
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
},
["Begin Dream Sequence"] = {
105597,
},
["Invocation du chroniqueur Cho"] = {
105598,
120476,
124222,
124377,
},
["Météore en élémentium"] = {
105599,
106242,
},
["Spawning Pool"] = {
105600,
105601,
105603,
},
["Item - Death Knight T13 DPS 2P Bonus"] = {
105609,
},
["Dissipation finale du Sacré"] = {
105616,
1244042,
1252820,
},
["Flacon de l’alchimiste"] = {
105617,
114786,
},
["Fétiche chaman"] = {
105633,
105665,
105666,
},
["Reverse Death (Black Vertex)"] = {
105634,
},
["Retour dans les ombres"] = {
105635,
1244601,
1250857,
},
["Corruption des serviteurs"] = {
105636,
105637,
},
["Item - Death Knight T13 DPS 4P Bonus"] = {
105646,
},
["Maîtrise des runes"] = {
105647,
229684,
374574,
374585,
},
["Éclair d'élémentium"] = {
105651,
},
["Invocation de météore en élémentium"] = {
105658,
},
["Entaille psychique"] = {
105671,
108922,
},
["Frightened Winds Offtime Aura"] = {
105678,
},
["Élixir de mantide"] = {
105681,
114755,
},
["Élixir du hozen fou"] = {
105682,
114754,
},
["Élixir d’armement"] = {
105683,
114756,
},
["Élixir des rapides"] = {
105684,
114759,
},
["Élixir de paix"] = {
105685,
114764,
},
["Élixir de perfection"] = {
105686,
114762,
},
["Élixir des miroirs"] = {
105687,
114763,
},
["Élixir du moine"] = {
105688,
114758,
},
["Flacon des fleurs du printemps"] = {
105689,
114769,
116539,
},
["Etendard de Theramore"] = {
105690,
},
["Flacon de la chaleur du soleil"] = {
105691,
114771,
},
["Flacon des feuilles mortes"] = {
105693,
114772,
},
["Flacon de la terre"] = {
105694,
114770,
},
["Flacon de la morsure de l’hiver"] = {
105696,
114773,
},
["Morsure de virmen"] = {
105697,
114765,
},
["Potion des montagnes"] = {
105698,
114753,
},
["Potion de chance supérieure"] = {
105699,
},
["Potion de focalisation"] = {
105701,
114782,
},
["Potion du Serpent de jade"] = {
105702,
114757,
},
["Régénération de l’alchimiste"] = {
105704,
114751,
},
["Potion de puissance des mogu"] = {
105706,
114760,
},
["Potion des eaux sombres"] = {
105707,
114774,
},
["Inspiré"] = {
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
["Guerrier express"] = {
105711,
},
["Soigneur express"] = {
105712,
},
["Item - Druid T13 Restoration 2P Bonus (Healing Touch and Rejuv)"] = {
105715,
},
["Item - Druid T13 Balance 4P Bonus (Starsurge)"] = {
105717,
},
["Réaction marche démon"] = {
105721,
},
["Item - Druid T13 Balance 2P Bonus (Insect Swarm)"] = {
105722,
},
["Déflagration d'élémentium"] = {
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
["Puissance d’Ursoc"] = {
105737,
},
["Régénération de masse"] = {
105739,
},
["Vigueur de saint"] = {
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
["Appel de drake"] = {
105748,
105749,
105750,
105916,
},
["Couper les ailes"] = {
105759,
},
["Easy Prey Cosmetic"] = {
105760,
},
["Easy Prey Summon"] = {
105761,
},
["Jet de deurk"] = {
105762,
114249,
},
["Stimulant spirituel"] = {
105763,
},
["Item - Shaman T13 Restoration 2P Bonus (Mana Tide)"] = {
105764,
},
["Item - Paladin T13 Retribution 2P Bonus (Judgment)"] = {
105765,
},
["Renforcement vertueux"] = {
105767,
},
["Item - Druid T13 Restoration 4P Bonus (Rejuvenation)"] = {
105770,
},
["Invocation d’un rôdeur des forêts ensorcelé"] = {
105772,
107012,
},
["Glissement de temps"] = {
105776,
105840,
109236,
},
["Despawn Wracking Pain Area"] = {
105778,
},
["Fureur des ancêtres"] = {
105779,
},
["Item - Shaman T13 Elemental 2P Bonus (Elemental Mastery)"] = {
105780,
},
["Brume grandissante"] = {
105781,
105782,
105783,
106234,
},
["Temps volé"] = {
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
["Invocation d’une horreur de brume"] = {
105789,
},
["Item - Mage T13 4P Bonus (Arcane Power, Combustion, and Icy Veins)"] = {
105790,
},
["Zone temporelle"] = {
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
376333,
405924,
405927,
455344,
},
["Lancer un parchemin"] = {
105794,
},
["Initialisation de l’épreuve d’Ultraxion"] = {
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
["Jugement reporté"] = {
105801,
},
["Saisir un mouton"] = {
105804,
},
["Vengeur sacré"] = {
105809,
},
["Summon Shang 01"] = {
105810,
},
["Summon Shang 02"] = {
105811,
},
["Item - Shaman T13 Elemental 4P Bonus (Elemental Overload)"] = {
105816,
},
["Item - Paladin T13 Retribution 4P Bonus (Zealotry)"] = {
105820,
},
["Rupture du temps"] = {
105821,
},
["See Quest Invisibility 10"] = {
105822,
},
["Présence de Nozdormu"] = {
105823,
106027,
411076,
411079,
},
["Présence d’Alexstrasza"] = {
105825,
106028,
420291,
},
["Faveur temporelle"] = {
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
["Nucléus surchauffé"] = {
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
["Morsure dégénérative"] = {
105841,
105842,
},
["Item - Priest T13 Shadow 2P Bonus (Shadow Word: Death)"] = {
105843,
},
["Item - Priest T13 Shadow 4P Bonus (Shadow Word: Pain)"] = {
105844,
},
["Déflagration nucléaire"] = {
105845,
105846,
},
["Sceller la brèche d’armure"] = {
105847,
105848,
},
["Item - Rogue T13 2P Bonus (Tricks of the Trade)"] = {
105849,
},
["Coloration violette"] = {
105850,
},
["Invocation de bière onirique"] = {
105852,
},
["Tourbillon de lames"] = {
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
["Ficelles du temps"] = {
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
["Lancer de jade"] = {
105868,
115363,
},
["Maelström temporel"] = {
105869,
},
["Porte du jade"] = {
105871,
114196,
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
["Marcheur du temps"] = {
105877,
},
["Trigger Spirit of Water at Farm"] = {
105881,
},
["Invocation de Petit Lu"] = {
105883,
},
["Invocation de Sully"] = {
105884,
106179,
107543,
113094,
125965,
},
["Invocation de Rell"] = {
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
["Invocation de l’esprit de la terre"] = {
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
["Essence des rêves"] = {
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
["Invocation de Ki Ki"] = {
105902,
},
["Source de magie"] = {
105903,
106048,
106050,
109346,
109347,
369459,
372571,
372581,
375783,
408083,
411212,
1289630,
},
["Fusion totale"] = {
105904,
},
["Corde de prisonnier jinyu"] = {
105906,
},
["Item - Warrior T13 Arms and Fury 4P Bonus (Colossus Smash)"] = {
105907,
},
["Item - Warrior T13 Protection 2P Bonus (Revenge)"] = {
105908,
},
["Bouclier de fureur"] = {
105909,
},
["Item - Warrior T13 Protection 4P Bonus (Shield Wall)"] = {
105911,
},
["Déposer du jade"] = {
105912,
},
["Invocation d’un morceau de jade"] = {
105917,
},
["Drop Jade Cover Cast"] = {
105918,
},
["Chasseur de temps"] = {
105919,
108687,
},
["Item - Hunter T13 4P Bonus (Arcane Shot)"] = {
105921,
},
["Forcecast Shadowcloak Stalker Cosmetic"] = {
105922,
},
["Camoufler aide Illidan"] = {
105923,
},
["Shadowcloak Illidan Stalker Cosmetic"] = {
105924,
},
["Lumière faiblissante"] = {
105925,
105926,
109075,
109200,
129378,
405768,
405790,
},
["Englouti par le Crépuscule"] = {
105927,
},
["Ultraxion Normal Realm Cosmetic Cancel"] = {
105928,
},
["Ultraxion Normal Realm Cosmetic"] = {
105929,
},
["Sang régénérateur"] = {
105932,
105934,
105937,
105969,
263933,
277247,
277564,
},
["Invocation de l’ancien Lusshan-Om"] = {
105938,
},
["Invocation d’un guerrier jinyu"] = {
105940,
},
["Perch"] = {
105944,
},
["Saut pandashan"] = {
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
["Bâton de l’eauracle"] = {
105961,
105970,
},
["Initial Timer"] = {
105964,
},
["Invocation de bâton"] = {
105975,
105976,
120109,
339772,
},
["Invocation de fusée de signalisation"] = {
105982,
},
["Lancer le bâton"] = {
105983,
},
["Boucle temporelle"] = {
105984,
105992,
413701,
417352,
452924,
},
["Parler à l’eau"] = {
105991,
106001,
},
["Faille aqueuse"] = {
105994,
105997,
106000,
},
["Voir hozen"] = {
105998,
},
["Lancer un pêcheur gobelin"] = {
105999,
},
["Cosmetic - Splash"] = {
106003,
107021,
},
["Forcecast Player to Summon Self"] = {
106006,
},
["Invocation de drapeau"] = {
106007,
},
["Vision de Mostrasz"] = {
106015,
},
["Mann's Man: Rescue Hao"] = {
106017,
},
["Throw Scroll Impact"] = {
106018,
},
["Création de viande de basilic jadecrête"] = {
106020,
},
["Présence de Kalecgos"] = {
106026,
106029,
},
["Blackout into Ship Cinematic"] = {
106037,
},
["Salut pandashan"] = {
106045,
106046,
106171,
106211,
106274,
119054,
119060,
119320,
},
["Téléportation de tous les joueurs vers la canonnière"] = {
106051,
},
["Dynamite Aura"] = {
106052,
},
["Téléportation d’un joueur sur le dos d’Aile de mort"] = {
106054,
},
["Eaux corruptrices"] = {
106055,
464607,
464633,
},
["Invocation du poisson"] = {
106057,
125640,
130498,
},
["Téléportation de tous les joueurs vers le Maelström"] = {
106058,
110758,
},
["Ping Splash"] = {
106059,
},
["Player Summon Fish"] = {
106060,
},
["Infiltration de Ravenholdt"] = {
106067,
136227,
},
["Invocation d’Anduin"] = {
106077,
106176,
113714,
113825,
133981,
133992,
134222,
135298,
135481,
431921,
439072,
},
["Dernier défenseur d’Azeroth"] = {
106080,
106182,
106218,
106224,
106226,
106227,
110327,
129873,
},
["Apaiser l’esprit"] = {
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
["Invocation d’ancêtre"] = {
106088,
292404,
},
["Play Movie - Deathwing 4"] = {
106090,
},
["Téléportation de tous les joueurs au camp de base du Repos du ver"] = {
106092,
},
["Téléportation de tous les joueurs vers le sommet du Repos du ver"] = {
106093,
},
["Téléportation d’un joueur à l’Œil de l’éternité"] = {
106094,
},
["Sauver un mineur"] = {
106095,
155270,
},
["Despawn Fish"] = {
106099,
},
["Brume"] = {
106100,
126429,
126430,
126435,
},
["Purifier Ling"] = {
106102,
},
["Jet d’eau corruptrice"] = {
106104,
},
["Jet d’eau corrompue"] = {
106105,
},
["Invocation de Ling"] = {
106107,
},
["Instiller le doute"] = {
106112,
},
["Toucher de néant"] = {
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
["Invocation de Ren Patte Blanche"] = {
106177,
},
["Invocation de Lina Patte Blanche"] = {
106178,
},
["Invocation d’Ambre"] = {
106180,
452843,
452844,
},
["Nazgrim est proche"] = {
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
["Alerte avancée"] = {
106198,
182672,
201875,
213980,
216786,
246233,
254769,
386603,
},
["Corruption du sang : Mort"] = {
106199,
},
["Corruption du sang : Terre"] = {
106200,
},
["Sang d’Aile de mort"] = {
106201,
},
["Coup de hache de Nazgrim"] = {
106203,
},
["Kah Kah Kill Credit"] = {
106204,
},
["Invocation d'un conducteur de chariot"] = {
106205,
},
["Forcecast Summon Cart Driver"] = {
106206,
},
["Coupe de hache de Nazgrim"] = {
106209,
},
["Cancel Cart Driver See Invis"] = {
106210,
},
["Échappée belle"] = {
106212,
109168,
109380,
},
["Sang de Neltharion"] = {
106213,
},
["Shado-pan Gauntlet Cleanup"] = {
106214,
},
["Éclaboussure d’hydrolance"] = {
106216,
},
["Création d’une aile d’ambraile"] = {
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
["Vacuité"] = {
106228,
151181,
1242492,
1242504,
1281403,
1281404,
1281408,
},
["Spawn Ambusher"] = {
106229,
},
["Spawn Ambusher Aura"] = {
106230,
},
["Invocation de gouttelette corrompue"] = {
106233,
106762,
121517,
123983,
},
["Pluie érodante"] = {
106236,
106544,
},
["Invocation d’un traqueur de Ravenholdt"] = {
106237,
},
["Invocation de queue"] = {
106239,
106240,
},
["Grog de Nazgrim"] = {
106243,
},
["Alliance Camp Burning Credit"] = {
106245,
},
["Cosmetic - Burning Tent"] = {
106246,
},
["Donner le grog de Nazgrim"] = {
106256,
},
["Jade Cart Visual"] = {
106257,
},
["Lancer un navet peint en orange"] = {
106263,
106266,
},
["Jet d’hydrolance"] = {
106267,
106319,
},
["Event Initialize"] = {
106268,
},
["Transformation de navet"] = {
106271,
},
["Max Far Clip Plane"] = {
106272,
},
["Marque de griffe"] = {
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
["Collecte d’eau boueuse"] = {
106284,
106318,
},
["Invocation d’un hozen aux toilettes"] = {
106285,
},
["RC Ride Outhouse 01"] = {
106288,
},
["Ping Hozu 01"] = {
106289,
},
["Attirer le doute"] = {
106290,
},
["Ping Hozu 02"] = {
106291,
},
["Renverser l'eau boueuse"] = {
106292,
},
["Collecter de l’eau boueuse"] = {
106294,
106309,
},
["Ping Hozu 03"] = {
106295,
},
["Ping Hozu 04"] = {
106296,
},
["A essayé de voler"] = {
106297,
109169,
109381,
},
["Teleport Back Timing Aura - Fly"] = {
106298,
109171,
109384,
},
["Aile de mort parle"] = {
106300,
},
["Cosmetic - Applaud"] = {
106301,
},
["Aile de mort rugit"] = {
106302,
},
["Ping Hozu KILL"] = {
106303,
},
["Ping Hozu 05"] = {
106305,
},
["Lancer de caca"] = {
106306,
223769,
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
["Lancer de bombe au méthane"] = {
106323,
},
["Great Minds Drink Alike: Summon Chen"] = {
106324,
},
["Great Minds Drink Alike: Summon Li Li"] = {
106325,
},
["Lessiver"] = {
106329,
106331,
106334,
115575,
},
["Placage tournoyant"] = {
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
["Armure de bataille de Chufa"] = {
106356,
},
["Monstruosité instable"] = {
106372,
106376,
106377,
106378,
106379,
106380,
106381,
106390,
},
["Instabilité croissante"] = {
106373,
},
["Instabilité du Crépuscule"] = {
106374,
106375,
109176,
},
["Summon Hozu with Fish 1"] = {
106386,
},
["Fish Event"] = {
106387,
},
["Éruption du Crépuscule"] = {
106388,
},
["Summon Hozu with Fish (forcecast)"] = {
106392,
},
["Instabilité maximum"] = {
106395,
},
["Assaut du Crépuscule"] = {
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
["Fleur de flammes"] = {
106414,
106547,
106551,
},
["Methane Bomb Triggered Effect"] = {
106416,
},
["Esprit lié"] = {
106418,
214914,
},
["Frappe à main ouverte"] = {
106421,
128435,
},
["Paume vibratoire"] = {
106422,
107079,
},
["Déchaînement de vibrations"] = {
106423,
},
["Ready Methane Bomb 03"] = {
106424,
},
["Ready Methane Bomb 01"] = {
106426,
},
["Frappe des cent mains"] = {
106427,
106428,
},
["Tornade de pieds"] = {
106433,
106434,
182675,
182677,
196082,
196085,
196086,
196087,
261683,
},
["Coup de pied volant"] = {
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
["Voleur express"] = {
106443,
},
["Ready Methane Bomb 02"] = {
106445,
},
["Posture de parade"] = {
106447,
106454,
106844,
},
["Parry Effect"] = {
106455,
},
["Présence d’Ysera"] = {
106456,
106457,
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
["Appel de l’eau"] = {
106462,
106526,
408526,
1271303,
},
["La Rêveuse"] = {
106463,
},
["Entrer dans le Rêve"] = {
106464,
206813,
},
["Trigger Cental Statue Fire Change"] = {
106465,
},
["Rêve"] = {
106466,
221635,
},
["An Windfur Cat prompt"] = {
106468,
},
["Pourchasser"] = {
106476,
106865,
118961,
300956,
},
["Invocation d’un tacticien jinyu"] = {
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
["Tir aux pignons"] = {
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
["Manœuvre de contrôle"] = {
106488,
106489,
106499,
106500,
123439,
123440,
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
["Ténèbres menaçantes"] = {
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
["Tourné vers la gauche"] = {
106509,
},
["Tourné vers le milieu gauche"] = {
106510,
},
["Tourné vers le milieu droit"] = {
106511,
},
["Tourné vers la droite"] = {
106512,
},
["Face Trigger"] = {
106513,
},
["Prise de l’esprit"] = {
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
["Fontaine corrompue"] = {
106518,
},
["Corruption de la fontaine"] = {
106519,
},
["Summon Shokia EVENT"] = {
106520,
},
["Contrer l’attaque"] = {
106522,
401296,
},
["Player Summon Jinyu - SHOKIA TARGET"] = {
106528,
},
["Récupérer le corps"] = {
106530,
},
["Ping Current Target"] = {
106531,
209670,
},
["Ping Shokia"] = {
106536,
},
["Shokia Initial Targets"] = {
106540,
},
["Ballonnement"] = {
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
["Histoire de Chen"] = {
106555,
},
["Shan Jitong Kill Credit"] = {
106557,
},
["Failure Timer Aura"] = {
106558,
},
["Breuvage jaillissant"] = {
106560,
114379,
114380,
114381,
},
["Bigger Fish to Fry: Guardian Aura"] = {
106565,
},
["Invocation d’une corde à grappin"] = {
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
["Saisie de proie"] = {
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
["Éclatement de la bulle"] = {
106612,
411643,
},
["Chevauchée de tonneau de bière"] = {
106614,
},
["Esprit tempéré"] = {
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
["Protection du bâton de jade"] = {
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
["Écrasement spirituel"] = {
106633,
191709,
191710,
},
["Esprits libres"] = {
106637,
},
["Forge des eaux"] = {
106640,
},
["Acier tourbillonnant"] = {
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
["Explosion de bière"] = {
106648,
106784,
107351,
},
["Etinceleur hozen"] = {
106650,
},
["Banane enragée"] = {
106651,
115978,
125361,
125362,
125363,
},
["Résidu de sha"] = {
106653,
143459,
395828,
395829,
395838,
},
["Hozu Party Hat 1"] = {
106655,
},
["Vents porteurs"] = {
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
["Lâcher de bâton"] = {
106680,
},
["Appel de bâton"] = {
106681,
},
["Retour de bâton"] = {
106682,
239935,
370553,
408783,
408784,
408787,
408795,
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
["La voie des Poings inflexibles"] = {
106695,
},
["Garde inflexible"] = {
106696,
327787,
327788,
327828,
334842,
},
["Effet de frappe"] = {
106697,
106983,
},
["Avalé"] = {
106698,
106793,
},
["Effrondrement"] = {
106708,
110062,
},
["Évasif"] = {
106709,
140759,
272471,
},
["Barrage de feu"] = {
106723,
429131,
429134,
1287790,
1287791,
1287792,
1287796,
},
["Inconnu"] = {
106727,
},
["Etiolement de la volonté"] = {
106736,
},
["Téléportation pandashan"] = {
106738,
106743,
106749,
106750,
},
["Étourdissement de la vague"] = {
106739,
},
["Image miroir pandashan"] = {
106742,
106747,
106748,
},
["Invocation d’un tonneau d’esprits en colère"] = {
106751,
},
["Invocation d’un esprit en colère"] = {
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
["Lancer le bâton de ronce"] = {
106763,
},
["Panier de lotus"] = {
106764,
130956,
},
["Invocation d’une Terreur en élémentium"] = {
106765,
},
["Terreur d'élémentium"] = {
106766,
},
["Brew Barrel Periodic Trigger"] = {
106768,
115868,
115907,
233418,
},
["Libéré du sha"] = {
106770,
},
["Eaux purificatrices"] = {
106771,
117250,
117268,
117283,
117309,
204247,
204248,
333188,
},
["Brew Barrel Cosmetic"] = {
106772,
},
["Combat honorable"] = {
106773,
106774,
},
["Invocation d’un tentacule empaleur"] = {
106775,
},
["Tentacule empaleur"] = {
106776,
106777,
},
["Eaux corrompues"] = {
106778,
115165,
115167,
117217,
117227,
239503,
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
["Imbibé de bière d’habanero"] = {
106787,
},
["Trésor luisant"] = {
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
["Énergie de jade"] = {
106797,
107384,
111452,
},
["Quest Invis 2"] = {
106809,
},
["Apprenti Yufi"] = {
106810,
},
["[DND] Dragonfly Visual"] = {
106813,
},
["Gauntlet Spell Left"] = {
106815,
},
["Syra Courroux de Bière"] = {
106816,
},
["Maître des encres Wei"] = {
106817,
},
["Bubble Shield Aura Canceller"] = {
106819,
128709,
},
["Projection de chi"] = {
106825,
},
["Lames de fumée"] = {
106826,
106827,
},
["Forme d’ours"] = {
106829,
106899,
182845,
186588,
191908,
207418,
207447,
208466,
208527,
208720,
218605,
222795,
270100,
278936,
283535,
289576,
292569,
411251,
425088,
1250161,
},
["Frappe du dragon de jade"] = {
106841,
},
["Activation de la protection"] = {
106842,
106849,
106850,
},
["Cumuleur de sang vicié"] = {
106843,
},
["Crapaud dans une bouteille"] = {
106845,
},
["AICast: Bottle Toad"] = {
106846,
},
["Breuvage du trou noir"] = {
106851,
114930,
},
["Frappe des poings de fureur"] = {
106854,
},
["Coup de pied du serpent"] = {
106856,
},
["Coma éthylique"] = {
106857,
173039,
},
["Ferment"] = {
106859,
114451,
},
["Coup de pied du dragon de jade"] = {
106864,
},
["Pointe sha"] = {
106871,
106877,
117010,
117011,
},
["Coup désorientant"] = {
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
["Ramasser un œuf de sterne"] = {
106890,
},
["Ramasser l’œuf de grue"] = {
106892,
},
["Détection des ennemis"] = {
106894,
},
["Invocation du serpent de jade"] = {
106895,
108107,
115974,
142685,
},
["Ame de jade"] = {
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
["Venin nocif"] = {
106918,
126475,
223057,
223062,
267410,
1298887,
},
["Régénérer"] = {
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
["Morsure consumante"] = {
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
["Chimère de doute"] = {
106935,
106936,
106937,
117731,
},
["Onde de serpent"] = {
106938,
},
["Serpent Wave Visual"] = {
106939,
},
["Trigger Concentration"] = {
106940,
},
["Ombres de destruction"] = {
106942,
106944,
},
["Trigger Aspect Buffs"] = {
106943,
},
["Cœur du fleuve rigide"] = {
106947,
},
["Cœur du fleuve orageux"] = {
106948,
},
["Cœur du fleuve étincelant"] = {
106949,
},
["Cœur du fleuve solide"] = {
106950,
},
["Jade sauvage brumeux"] = {
106953,
},
["Jade sauvage perforant"] = {
106954,
},
["Jade sauvage foudroyant"] = {
106955,
},
["Jade sauvage de sensei"] = {
106956,
},
["Jade sauvage nitescent"] = {
106957,
},
["Jade sauvage zen"] = {
106958,
},
["Serpent Wave Periodic"] = {
106959,
},
["Jade sauvage équilibré"] = {
106960,
},
["Jade sauvage vif"] = {
106961,
},
["Jade sauvage trouble"] = {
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
["Barre de puissance de charge statique"] = {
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
["Invocation de la foudre"] = {
106984,
107202,
255765,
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
["Transformation de météore en élémentium"] = {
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
["Aspect d’assaut"] = {
107018,
},
["Planton"] = {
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
["Empaler un Aspect"] = {
107026,
107029,
},
["Ashyo's Vision: Summon Ashyo Actor (Escort)"] = {
107031,
},
["Corruption sha"] = {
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
["Explosion de jade"] = {
107035,
107048,
},
["Critique au combat"] = {
107043,
},
["Illusion aquatique"] = {
107044,
},
["Feu de jade"] = {
107045,
107110,
127422,
127424,
},
["Choc d’eau"] = {
107046,
},
["Frappe d'empalement"] = {
107047,
121479,
},
["Onde du Serpent de jade"] = {
107053,
118540,
},
["Jade Serpent Wave Periodic"] = {
107054,
},
["Glyphe du caméléon d’Ursol"] = {
107059,
},
["Apprendre Invocation d'un jeune flagellant"] = {
107066,
},
["Passer le mur"] = {
107068,
107069,
107070,
109910,
},
["Le feu aux poudres"] = {
107071,
107135,
},
["Épicurien"] = {
107072,
},
["Gourmand"] = {
107073,
},
["Paix intérieure"] = {
107074,
118526,
128814,
195243,
197073,
338577,
338579,
353181,
353331,
397768,
},
["Rebondi"] = {
107076,
},
["Fluide visqueux"] = {
107077,
107078,
107088,
107091,
107092,
107122,
},
["Étreinte du Destructeur"] = {
107082,
},
["Haine"] = {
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
["Apprendre Invocation d'un bébé panthère"] = {
107086,
},
["Brouillard de haine"] = {
107087,
107217,
},
["Apprendre Invocation d'un ballon - ALLIANCE"] = {
107089,
},
["Apprendre Invocation d'un ballon - HORDE"] = {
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
["Fleurs"] = {
107117,
160083,
},
["Carapace impénétrable"] = {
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
},
["Sha Amalgamation First Transformation"] = {
107134,
},
["Voile magnétique"] = {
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
["Explosifs mantides"] = {
107144,
},
["Carapace fracassée"] = {
107146,
111742,
423246,
438773,
442992,
},
["Lorna Assassin"] = {
107147,
},
["Explosion de munitions mantides"] = {
107153,
107197,
107215,
113654,
113655,
120552,
},
["Surcharge de voile magnétique"] = {
107174,
},
["Illusion embrasée"] = {
107175,
},
["Sha Fountain Visual"] = {
107184,
},
["Poser des explosifs"] = {
107187,
},
["Munitions mantides"] = {
107188,
},
["Invisible Stacking Move Speed Increase"] = {
107199,
},
["Move Speed Increase"] = {
107201,
},
["Destrier de Tyraël"] = {
107203,
},
["Explosion épicée"] = {
107205,
},
["Sha Fountain Shrink Cloud"] = {
107206,
},
["Souffle de munitions mantides"] = {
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
["Rayons de feu solaire"] = {
107223,
},
["Invocation de mantide cracheur de feu"] = {
107266,
107267,
},
["Sha Fountain Summon Add Missile"] = {
107269,
},
["Sha Fountain Cleansed"] = {
107271,
},
["Engulfing Winds Periodic Trigger"] = {
107278,
},
["Siphon d’énergie"] = {
107283,
111004,
111005,
155873,
155881,
228342,
228362,
274095,
292461,
292462,
406981,
1219204,
1219217,
1303594,
1303596,
1303899,
},
["Course mitraille"] = {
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
},
["Clear Static Charge"] = {
107292,
},
["Bar à bananes"] = {
107297,
},
["Esprit de ruche"] = {
107314,
107324,
},
["Jadifié"] = {
107339,
125410,
},
["Invocation d’un protecteur de la ruche"] = {
107345,
107346,
},
["Enlève bar à bananes"] = {
107347,
},
["Soleil"] = {
107349,
137075,
},
["Parchemin sur le sol"] = {
107350,
},
["Sha Fountain Summon Add"] = {
107353,
},
["Essaim hurlant"] = {
107354,
111600,
111611,
111643,
111644,
},
["Flambée de haine"] = {
107356,
107357,
127471,
},
["Jinyu Bomb Practice"] = {
107358,
},
["Shoe on Head"] = {
107393,
},
["Parachute hozu"] = {
107394,
},
["Roulade"] = {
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
388329,
408506,
427026,
436457,
439082,
458584,
458585,
},
["Coup de pied du soleil levant"] = {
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
["Gardeterre"] = {
107455,
},
["Sha Amalgamation Second Transformation"] = {
107485,
},
["Sha Amalgamation Third Transformation"] = {
107486,
},
["Téléportation dans le temps"] = {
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
["Perte de vitesse"] = {
107513,
},
["Evacuation Orders: Summon Wei Blacksoil"] = {
107515,
},
["Griffon spectral"] = {
107516,
},
["Coursier du vent spectral"] = {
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
["Flammes éreintantes"] = {
107532,
107536,
},
["Projectile de siège de Morchok"] = {
107541,
110307,
},
["Invocation de Nodd"] = {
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
["Défendre le Repos du ver"] = {
107576,
110763,
},
["Attaquer le Repos du ver"] = {
107577,
110768,
},
["Volée de lames"] = {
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
["Alexandrite équilibrée"] = {
107598,
},
["Alexandrite nitescente"] = {
107599,
},
["Alexandrite énergisée"] = {
107600,
},
["Alexandrite énergique"] = {
107601,
},
["Alexandrite dentelée"] = {
107602,
},
["Alexandrite foudroyante"] = {
107604,
},
["Alexandrite brumeuse"] = {
107605,
},
["Alexandrite leste"] = {
107606,
},
["Alexandrite perforante"] = {
107607,
},
["Alexandrite surpuissante"] = {
107608,
},
["Alexandrite radieuse"] = {
107609,
},
["Alexandrite régalienne"] = {
107610,
},
["Alexandrite de sensei"] = {
107611,
},
["Alexandrite brisée"] = {
107612,
},
["Alexandrite stable"] = {
107613,
},
["Alexandrite trouble"] = {
107614,
},
["Alexandrite vive"] = {
107615,
},
["Alexandrite zen"] = {
107616,
},
["Lapis-lazuli rigide"] = {
107617,
},
["Rayon d'âme du dragon bienveillant d'Alex"] = {
107618,
},
["Lapis-lazuli solide"] = {
107619,
},
["Lapis-lazuli étincelant"] = {
107620,
},
["Lapis-lazuli orageux"] = {
107621,
},
["Grenat pandaren soutenu"] = {
107622,
},
["Grenat pandaren brillant"] = {
107623,
},
["Grenat pandaren délicat"] = {
107624,
},
["Grenat pandaren miroitant"] = {
107625,
},
["Grenat pandaren précis"] = {
107626,
},
["Pierre sournoise fiable"] = {
107627,
},
["Pierre sournoise de défenseur"] = {
107628,
},
["Pierre sournoise gravée"] = {
107630,
},
["Pierre sournoise luisante"] = {
107631,
},
["Pierre sournoise de gardien"] = {
107632,
},
["Pierre sournoise mystérieuse"] = {
107633,
},
["Pierre sournoise purifiée"] = {
107634,
},
["Pierre sournoise de représailles"] = {
107635,
},
["Pierre sournoise changeante"] = {
107636,
},
["Pierre sournoise souveraine"] = {
107637,
},
["Pierre sournoise intemporelle"] = {
107638,
},
["Pierre sournoise voilée"] = {
107639,
},
["Héliolite fracturée"] = {
107640,
},
["Héliolite mystique"] = {
107641,
},
["Héliolite rapide"] = {
107642,
},
["Héliolite lisse"] = {
107643,
},
["Héliolite subtile"] = {
107644,
},
["Opale du tigre adepte"] = {
107645,
},
["Opale du tigre artistique"] = {
107646,
},
["Opale du tigre de champion"] = {
107647,
},
["Opale du tigre intelligente"] = {
107648,
},
["Opale du tigre mortelle"] = {
107649,
},
["Opale du tigre adroite"] = {
107650,
},
["Opale du tigre féroce"] = {
107651,
},
["Opale du tigre raffinée"] = {
107652,
},
["Opale du tigre intaillée"] = {
107653,
},
["Opale du tigre effilée"] = {
107654,
},
["Opale du tigre transparente"] = {
107655,
},
["Opale du tigre polie"] = {
107656,
},
["Opale du tigre toute-puissante"] = {
107657,
},
["Opale du tigre téméraire"] = {
107658,
},
["Opale du tigre résolue"] = {
107659,
},
["Opale du tigre resplendissante"] = {
107660,
},
["Opale du tigre habile"] = {
107661,
},
["Opale du tigre splendide"] = {
107662,
},
["Opale du tigre infrangible"] = {
107663,
},
["Hozu Hanging Bunny: Ride Vehicle"] = {
107664,
},
["Opale du tigre fragile"] = {
107665,
},
["Opale du tigre pernicieuse"] = {
107666,
},
["Opale du tigre obstinée"] = {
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
["Améthyste impériale fiable"] = {
107693,
},
["Améthyste impériale de défenseur"] = {
107694,
},
["Améthyste impériale gravée"] = {
107695,
},
["Améthyste impériale luisante"] = {
107696,
},
["Améthyste impériale de gardien"] = {
107697,
},
["Améthyste impériale mystérieuse"] = {
107698,
},
["Améthyste impériale purifiée"] = {
107699,
},
["Améthyste impériale de représailles"] = {
107700,
},
["Améthyste impériale changeante"] = {
107701,
},
["Améthyste impériale souveraine"] = {
107702,
},
["Améthyste impériale intemporelle"] = {
107703,
},
["Améthyste impériale voilée"] = {
107704,
},
["Rubis primordial soutenu"] = {
107705,
},
["Rubis primordial brillant"] = {
107706,
},
["Rubis primordial délicat"] = {
107707,
},
["Rubis primordial miroitant"] = {
107708,
},
["Rubis primordial précis"] = {
107709,
},
["Rayon de soleil cassé"] = {
107710,
},
["Rayon de soleil mystique"] = {
107711,
},
["Rayon de soleil rapide"] = {
107712,
},
["Rayon de soleil lisse"] = {
107713,
},
["Rayon de soleil subtil"] = {
107714,
},
["Onyx vermillon adepte"] = {
107715,
},
["Onyx vermillon artistique"] = {
107716,
},
["Onyx vermillon de champion"] = {
107717,
},
["Onyx vermillon intelligent"] = {
107718,
},
["Onyx vermillon mortel"] = {
107719,
},
["Onyx vermillon adroit"] = {
107720,
},
["Onyx vermillon féroce"] = {
107721,
},
["Onyx vermillon raffiné"] = {
107722,
},
["Onyx vermillon intaillé"] = {
107723,
},
["Onyx vermillon effilé"] = {
107724,
},
["Onyx vermillon transparent"] = {
107725,
},
["Onyx vermillon poli"] = {
107726,
},
["Onyx vermillon tout-puissant"] = {
107727,
},
["Onyx vermillon téméraire"] = {
107728,
},
["Onyx vermillon résolu"] = {
107729,
},
["Onyx vermillon resplendissant"] = {
107730,
},
["Onyx vermillon habile"] = {
107731,
},
["Onyx vermillon splendide"] = {
107732,
},
["Onyx vermillon infrangible"] = {
107733,
},
["Onyx vermillon fragile"] = {
107734,
},
["Onyx vermillon pernicieux"] = {
107735,
},
["Onyx vermillon obstiné"] = {
107736,
},
["Jade sauvage énergisé"] = {
107737,
},
["Jade sauvage énergique"] = {
107738,
},
["Jade sauvage dentelé"] = {
107739,
},
["Jade sauvage leste"] = {
107740,
},
["Jade sauvage surpuissant"] = {
107742,
},
["Jade sauvage radieux"] = {
107743,
},
["Jade sauvage régalien"] = {
107744,
},
["Jade sauvage brisé"] = {
107745,
},
["Jade sauvage stable"] = {
107746,
},
["Bière volée"] = {
107747,
},
["Diamant primordial agile"] = {
107753,
},
["Diamant primordial austère"] = {
107754,
},
["Diamant primordial ardent"] = {
107756,
},
["Diamant primordial destructeur"] = {
107757,
},
["Diamant primordial nitescent"] = {
107758,
},
["Diamant primordial de braise"] = {
107759,
},
["Diamant primordial énigmatique"] = {
107760,
},
["Diamant primordial éternel"] = {
107762,
},
["Diamant primordial véloce"] = {
107763,
},
["Diamant primordial lugubre"] = {
107764,
},
["Diamant primordial impassible"] = {
107765,
},
["Diamant primordial de puissance"] = {
107766,
},
["Diamant primordial réverbérant"] = {
107767,
},
["Diamant primordial revitalisant"] = {
107768,
},
["Ashyo's Vision: Summon Ashyo Actor (Vision)"] = {
107771,
},
["Mort instantanée Cercle terrestre"] = {
107772,
107773,
},
["Tir de feu d’artifice"] = {
107781,
107782,
107790,
111312,
130734,
280277,
280278,
336211,
469308,
},
["Summon Ox, Cursed Pools -> Farmlands"] = {
107783,
111798,
},
["Summon Ox Cart, Cursed Pools -> Farmlands"] = {
107784,
},
["Déflagration de flammes"] = {
107785,
109871,
109872,
},
["Item - Dragon Soul - Proc - Agi Melee 1H Axe"] = {
107786,
},
["Déflagration de l'ombre"] = {
107787,
109867,
109868,
},
["Feu du moteur"] = {
107799,
1312420,
},
["Ralentissement du sable"] = {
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
["Invocation d’un serpent azur espiègle"] = {
107811,
},
["Invocation d'un Tentacule des Très anciens"] = {
107818,
109838,
109840,
},
["En parlant de rage"] = {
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
["On ne passe pas !"] = {
107825,
},
["Ashyo's Vision: Force Cast - Summon Yue Actor"] = {
107826,
},
["Déchaînement de corruption"] = {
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
["Ashyo s’agenouille"] = {
107838,
},
["See Ashyo Sitting"] = {
107839,
},
["Drake flamboyant"] = {
107842,
},
["Chat Emote Aura"] = {
107843,
},
["Émissaire du Crépuscule"] = {
107844,
},
["Suivante de la Lieuse-de-Vie"] = {
107845,
},
["Drain d’énergie de soldat terrestre"] = {
107849,
},
["Bougon"] = {
107863,
186299,
},
["Annihilation des Arcanes"] = {
107865,
107867,
234728,
245263,
245265,
272927,
272929,
272930,
272931,
},
["Rage du Crépuscule"] = {
107872,
},
["Lanceur discipliné"] = {
107877,
},
["Mana infini"] = {
107880,
245264,
},
["Sensation de légèreté"] = {
107881,
108159,
},
["Rafraîchi"] = {
107882,
176097,
335693,
358430,
},
["Véloce"] = {
107883,
192066,
197166,
362510,
},
["Item - Dragon Soul - Proc - Str Tank Sword"] = {
107895,
},
["Tourné vers la cible à la menace la plus élevée"] = {
107897,
},
["Protection démoniaque"] = {
107900,
245268,
},
["Glyphe d’ombre"] = {
107906,
107907,
},
["Invocation de vers biblivores"] = {
107909,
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
["Le Do-P miracle de Pan"] = {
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
["Jet de grain"] = {
107931,
107933,
},
["Teleport Players - Courtyard Entrance"] = {
107934,
},
["Coup de pied vers l’arrière"] = {
107936,
331747,
331748,
331749,
},
["Back Kick Knockback"] = {
107937,
},
["Battement de queue"] = {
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
["Haleine de carotte"] = {
107943,
107944,
112944,
112945,
},
["Puissance ultime"] = {
107948,
109791,
109792,
113309,
},
["Force titanesque"] = {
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
["Invocation d’un brise-siège"] = {
107959,
},
["Transe de combat"] = {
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
["Évasion surnaturelle"] = {
107968,
109780,
109782,
},
["Item - Dragon Soul Stacking Dodge Trinket"] = {
107969,
109781,
109783,
},
["Esprit de combat"] = {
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
["Explosion de l’Âme des dragons"] = {
107973,
},
["Profonde mélancolie"] = {
107974,
},
["Téléportation des joueurs au Surplomb d’Azshara"] = {
107979,
},
["Prestesse"] = {
107982,
109709,
109711,
109787,
109789,
109802,
109804,
126599,
},
["Orge maltée des cavernes"] = {
107990,
130787,
},
["Limb Emerge Visual"] = {
107991,
},
["Summon Siege Breaker Visual"] = {
107996,
},
["Gueule tourbillonnante"] = {
107997,
107998,
109752,
109753,
109754,
109755,
},
["Juste à temps"] = {
108000,
108002,
109822,
109823,
109825,
109826,
376204,
428802,
428803,
},
["Salve de traits d’ombre"] = {
108005,
108006,
109798,
109799,
109800,
109801,
175679,
175681,
207406,
353769,
404409,
412914,
413178,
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
["Balle lourde"] = {
108010,
426891,
},
["Fureur de la bête"] = {
108011,
108016,
109860,
109861,
109863,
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
["East Temple Arrival: Teleport Player"] = {
108018,
},
["Cosmetic Detonate"] = {
108024,
108054,
108062,
},
["Barricade des dragons"] = {
108035,
},
["Harpon"] = {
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
["Barrage d’artillerie"] = {
108040,
108041,
175840,
175856,
175858,
175859,
175860,
175861,
175862,
175863,
175870,
175874,
177852,
177864,
177876,
177877,
177878,
177879,
177880,
177881,
177882,
177900,
246110,
269089,
269090,
269091,
269092,
285929,
467424,
467426,
467427,
},
["Slow Fall B"] = {
108052,
},
["Retirer l’arme"] = {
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
["Transformation en Fei"] = {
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
["Rayon du portail du Crépuscule"] = {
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
["Arroser les épinards d’un vert éclatant"] = {
108106,
},
["Arroser les carottes géantes"] = {
108108,
},
["Arroser les choux"] = {
108109,
},
["Arroser les betteraves à sucre"] = {
108110,
},
["Arroser les melons énormes"] = {
108111,
},
["Poireau d'été d'eau"] = {
108112,
},
["Arroser la laitue à feuilles rouges"] = {
108114,
},
["Enchant Weapon - Ninja (TEST VERSION)"] = {
108115,
},
["Arrosoir"] = {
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
["Aura de soins de Décomposition gangrenée"] = {
108124,
},
["Frappe du colosse"] = {
108126,
164491,
167105,
169587,
191100,
208086,
316411,
331288,
},
["Langue (pandaren - neutre)"] = {
108127,
},
["Vague gangrenée"] = {
108128,
184740,
184835,
186407,
211081,
241339,
242496,
251155,
251156,
},
["Arrosage des plantes"] = {
108129,
},
["Langue (pandaren - Alliance)"] = {
108130,
},
["Langue (pandaren - Horde)"] = {
108131,
},
["Explosion massive"] = {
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
["Méchante gifle"] = {
108156,
},
["Ramasser des herbes"] = {
108157,
},
["Weed War: Summon Nasty Weed 1"] = {
108158,
},
["Protection du temps"] = {
108160,
},
["Protection de la terre"] = {
108161,
},
["Protection de la magie"] = {
108162,
},
["Protection de la vie"] = {
108163,
},
["Protection des rêves"] = {
108164,
},
["Salve du Crépuscule"] = {
108172,
236442,
236516,
},
["Guérison de la nature"] = {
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
["Soumission du Crépuscule"] = {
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
["Siphon mortel"] = {
108196,
116783,
},
["Piétiner les herbes"] = {
108197,
},
["Emprise de Fielsang"] = {
108199,
114869,
146599,
374050,
397268,
397269,
397270,
},
["Terre profanée"] = {
108201,
115018,
118009,
201066,
201076,
223122,
345009,
365909,
},
["Téléportation d’un joueur au camp de base du Repos du ver"] = {
108202,
},
["Visuel de téléportation - actif"] = {
108203,
},
["Langue liée"] = {
108206,
},
["Anim Replacement - Walk to Whirlwind"] = {
108207,
},
["Subterfuge"] = {
108208,
115192,
163912,
309003,
},
["Focalisation de l’ombre"] = {
108209,
112942,
187665,
1252226,
},
["Point sensible"] = {
108210,
112947,
},
["Herbicide"] = {
108219,
114494,
},
["Visuel de téléportation - désactivé"] = {
108227,
},
["Bombe de gaz R-bicide"] = {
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
["Parler au panda triste"] = {
108234,
},
["Ride Demon Creator - Seat 2"] = {
108236,
},
["Charger l’Âme des dragons"] = {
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
["Coup de pied tournoyant"] = {
108262,
},
["Téléportation d’un joueur à la canonnière"] = {
108263,
},
["Délice du data miner"] = {
108267,
},
["Totem rempart de pierre"] = {
108270,
},
["Totem marche-vent"] = {
108273,
114896,
},
["Summon Sha Haunt"] = {
108277,
},
["Totem de marée de soins"] = {
108280,
127945,
143474,
145558,
146722,
146753,
270497,
343205,
},
["Soutien ancestral"] = {
108281,
114911,
},
["Écho des éléments"] = {
108283,
333919,
},
["Totem persistant"] = {
108284,
},
["Rappel totémique"] = {
108285,
383256,
},
["Projection totémique"] = {
108287,
},
["Cœur de fauve"] = {
108291,
108292,
108293,
108294,
1261867,
1261868,
1261870,
1261872,
},
["Instinct du tueur"] = {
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
["Sombre régénération"] = {
108359,
210781,
249113,
265089,
307569,
},
["Succion d’âme"] = {
108366,
108370,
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
["Sombre pacte"] = {
108416,
151327,
200816,
441741,
441744,
441745,
1297684,
1297686,
},
["Illusion d’Elfe de la nuit"] = {
108424,
},
["Lavaburst Trigger"] = {
108437,
},
["Flèche glacée"] = {
108443,
110695,
126111,
126113,
126114,
126115,
},
["Lancer une carotte"] = {
108444,
409408,
429970,
},
["Soie brute"] = {
108448,
},
["Téléportation d’un joueur au Maelström"] = {
108449,
110658,
},
["Lancer violemment une carotte"] = {
108458,
},
["Crushing Leap Visual"] = {
108481,
},
["Aggro du Repos du ver"] = {
108488,
},
["Bronze Yell 1"] = {
108496,
},
["Teleport to PTR Encounter"] = {
108498,
108500,
},
["Grimoire de servitude"] = {
108501,
159021,
216187,
},
["Grimoire de sacrifice"] = {
108503,
159024,
196099,
196100,
},
["Éructation soyeuse"] = {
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
["Âme des dragons chargée"] = {
108530,
108531,
},
["Sort offensif de défense de Repos du ver"] = {
108536,
},
["Nourrir une larve de ver à soie"] = {
108554,
},
["Tête de Gueule de Boue"] = {
108564,
},
["Canon à feux d’artifice volé"] = {
108565,
127932,
},
["Sad Panda Town Weather - Light"] = {
108577,
},
["Chevaucher un drake"] = {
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
},
["Invocation d'un drake"] = {
108584,
},
["Cross Rocks to Pool of Reflection Credit"] = {
108590,
},
["Parasite corrupteur"] = {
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
["Véhicule rapetissé"] = {
108628,
108641,
},
["Cosmetic - Purple Moonbeam"] = {
108642,
},
["Invocation d’un drake"] = {
108650,
108651,
149175,
149176,
262402,
316728,
319269,
},
["Tirer sur le cordon"] = {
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
["Création d'un lotus chatoyant"] = {
108700,
},
["Evil Dragon Soul Beam (Deathwing)"] = {
108759,
},
["Saut (halo)"] = {
108764,
108774,
},
["Time-Twisted Cosmetic Effect"] = {
108780,
},
["Distordu par le temps"] = {
108781,
},
["Summon Stack of Reeds"] = {
108786,
},
["Réaction parasitaire"] = {
108787,
},
["Balancer un tonneau"] = {
108793,
108810,
109567,
},
["Éruption de sang noir"] = {
108794,
108799,
},
["Jojo Headbash, Stack of Reeds Impact"] = {
108798,
},
["Bris de tonneau"] = {
108800,
108803,
108816,
121975,
284268,
},
["Bouclier de soie"] = {
108801,
},
["Dummy Nuke Unit String ID"] = {
108802,
},
["Invocation de Jojo Front de Fer"] = {
108808,
108830,
108845,
108857,
},
["Evil Dragon Soul Beam (Old God)"] = {
108809,
},
["Libérer le combattant de phalènes"] = {
108811,
},
["Corruption instable"] = {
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
["Invocation de vil rejeton de soie"] = {
108815,
},
["Casser un tonneau"] = {
108817,
},
["Larmes de la Pandarie"] = {
108818,
},
["Entonnelé"] = {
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
["Iceberg"] = {
108839,
1246982,
1246984,
},
["Effet de l’image de Tyrygosa"] = {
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
["Taxi - Escalier du Destin à Thrallmar"] = {
108849,
},
["Frappe d'Aile de mort"] = {
108850,
},
["Summon Tiger Stand"] = {
108858,
},
["Lancer de mantra"] = {
108863,
},
["Invocation d’un mantra"] = {
108865,
},
["Coup de pied tonnerre"] = {
108866,
387748,
},
["Intro de Tyrygosa"] = {
108867,
},
["Étang aux grenouilles"] = {
108870,
},
["Invocation de Chen Brune d’Orage"] = {
108871,
109483,
109507,
122969,
122974,
123010,
123066,
203737,
},
["Invocation de Li Li"] = {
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
["Invocation de Gueule de Boue"] = {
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
["Invocation d’Ashyo l’Ingénieux"] = {
108889,
},
["Invocation de Kang Bâton de Roncier"] = {
108890,
110110,
110111,
111678,
111681,
},
["Invocation de Ken-Ken"] = {
108891,
},
["Invocation de Lin Patte de Velours"] = {
108892,
},
["Choix de faction des Pandarens"] = {
108897,
},
["Heal Shen-zin Su Credit"] = {
108898,
},
["Bâton de maître Shang Xi"] = {
108900,
126160,
126161,
},
["Glas"] = {
108905,
108913,
282399,
282412,
},
["Generic Guardian Aura"] = {
108907,
132021,
},
["Accès au combat à mort"] = {
108919,
113212,
113213,
113216,
113219,
113224,
113227,
113228,
},
["Sortie du combat à mort"] = {
108923,
113246,
213414,
},
["Invocation de l'Image de Tyrygosa"] = {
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
["Téléportation Arcurion mort"] = {
108928,
},
["Téléportation Asira morte"] = {
108929,
},
["Téléportation de Benedictus"] = {
108930,
},
["Summon Ox, Skyfire Crash > Temple"] = {
108932,
},
["Summon Ox Cart, Skyfire Crash > Temple"] = {
108933,
},
["Plongeon du faucon"] = {
108935,
108955,
108971,
},
["Coup de pied de l’ombre volante"] = {
108936,
108943,
108944,
},
["Le bébé éléphant prend un bain"] = {
108937,
108938,
},
["Combats à mort de Sombrelune"] = {
108941,
},
["Fantasme"] = {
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
["Rempart angélique"] = {
108945,
114214,
114216,
},
["La fourrure de vaincre"] = {
108957,
108958,
},
["Par effraction"] = {
108969,
},
["Summon Cosmetic Tentacle"] = {
108970,
},
["Niveau d’équipement modifié (RPT uniquement)"] = {
108972,
},
["Altérer le temps"] = {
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
["Invocation de l’esprit de l’air"] = {
108985,
},
["Invocation de Fahrad"] = {
108987,
109913,
},
["Invocation de Mostrasz"] = {
108988,
},
["Summon Controller Bunny"] = {
108989,
208954,
261576,
},
["Invocation d’Irion"] = {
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
["Invocation de la doublure cascade du joueur"] = {
108993,
109915,
110988,
},
["Voir Fahrad sur le balcon"] = {
109004,
},
["Faceless Reset"] = {
109016,
},
["Invocation de Kohcrom"] = {
109017,
},
["Voir Fahrad dans la salle des cartes"] = {
109018,
},
["Barrage de soie"] = {
109019,
},
["Voir Irion dans la salle des cartes"] = {
109020,
},
["Chercher les joueurs"] = {
109035,
225848,
312056,
312057,
337599,
},
["Destruction de toute vie"] = {
109048,
},
["Douche de mûres"] = {
109058,
},
["Nœud pandaren \"je suis une fille\""] = {
109060,
},
["Cacher temporairement Irion"] = {
109065,
},
["Petit dragon pandaren"] = {
109078,
131411,
},
["Prends ça !"] = {
109081,
},
["Sang coagulant"] = {
109082,
109087,
109089,
109091,
109102,
},
["Boxe ivre"] = {
109084,
},
["Lunette funeste du duc de Boumcogne"] = {
109085,
109086,
127115,
},
["Bec rasoir"] = {
109088,
117457,
464817,
},
["Fan the Flames: Throw Wood"] = {
109090,
},
["Lunette miroir"] = {
109092,
109093,
127116,
},
["Baril de poudre de serrurier"] = {
109094,
127124,
},
["Fan the Flames: Blow Air"] = {
109095,
},
["Guardian Killed - Phase Shift/Aura Update/Master Ping"] = {
109096,
},
["Mettre en feu"] = {
109098,
186655,
},
["Hydroglisseurs"] = {
109099,
131459,
},
["Tirer TOUS les feux d’artifice !"] = {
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
["Images miroir"] = {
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
},
["Time-Twisted Huntress Anim Replacement Set"] = {
109127,
},
["Requin terrestre G91"] = {
109130,
124199,
127127,
},
["Singe sur le dos !"] = {
109134,
109136,
119451,
},
["Transport de tonneau bourré"] = {
109138,
109139,
},
["Huo Anim Replacement"] = {
109140,
},
["Tour du destin"] = {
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
["Œil de Zazzo"] = {
109156,
109374,
},
["Infiltration de Gilnéas"] = {
109157,
136229,
},
["Voir Zazzo à Gilnéas"] = {
109158,
},
["Drain de l'ombre"] = {
109177,
},
["Despawn Fire Spirit"] = {
109178,
},
["Summon Blackhowl Stalker"] = {
109179,
},
["La cloche des mille murmures"] = {
109181,
},
["Ultraxion Achievement Aura"] = {
109188,
},
["Annulation des auras de Zazzo"] = {
109189,
109386,
},
["Œil de Go'rath"] = {
109190,
},
["Griffe de Go'rath"] = {
109191,
},
["Ultraxion HP Nerf"] = {
109192,
},
["Fléau de Go'rath"] = {
109193,
},
["Ultraxion Achievement Failed"] = {
109194,
},
["Effacer le sang"] = {
109195,
},
["Lancer du tentacule"] = {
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
["Fléau déchaîné"] = {
109199,
162133,
221298,
226935,
271401,
271492,
317499,
},
["A toute allure"] = {
109215,
118922,
},
["Teleport Back Timing Aura - Victory"] = {
109235,
109385,
},
["Off Hand Weapon Equipped Credit"] = {
109239,
},
["Retour au canon !"] = {
109244,
},
["Incendie de vaisseau"] = {
109245,
},
["Présence de l’Âme des dragons"] = {
109247,
},
["Tir de lien"] = {
109248,
117405,
117526,
117553,
285290,
292451,
},
["Puissance des Aspects"] = {
109251,
109252,
109253,
109254,
109255,
109256,
109257,
},
["Faucon de fer"] = {
109260,
},
["Archivage"] = {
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
350704,
350705,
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
["Emprise gelée"] = {
109295,
109296,
109305,
109307,
109317,
109318,
336445,
336469,
},
["Transformation : Alurmi"] = {
109297,
},
["Chas de l’aiguille"] = {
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
},
["Sad Panda Roll Impact"] = {
109300,
},
["Enthousiasme"] = {
109304,
128594,
231546,
282225,
282227,
284341,
284342,
},
["Voir Zazzo à Karazhan"] = {
109320,
},
["Canon à eau"] = {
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
["Flocon de givre"] = {
109325,
},
["Achievement Tracker"] = {
109326,
261954,
261955,
261956,
},
["Feu sha"] = {
109328,
130773,
},
["Barre d'absorption de sang"] = {
109329,
},
["Cheer Up, Yi-Mo: Completion Ping"] = {
109330,
},
["Cheer Up, Yi-Mo: Completion Effect"] = {
109332,
},
["Corruption de givre"] = {
109333,
},
["Summon Walking Stick"] = {
109335,
},
["Trigger Walking Stick Blossom"] = {
109336,
},
["Ralentissement du Flocon de givre"] = {
109337,
110316,
},
["Cheer Up, Yi-Mo: Completion Aura"] = {
109338,
},
["Œil des Arcanes"] = {
109366,
},
["Summon Mage Backup"] = {
109370,
},
["Cheer Up, Yi-Mo: Intro Transition"] = {
109375,
},
["Infiltration des ruines de Karazhan"] = {
109376,
136230,
},
["Suppression de l’Âme des dragons"] = {
109377,
},
["Equiper un objet aléatoire"] = {
109388,
},
["Ultraxion Intro Cosmetic"] = {
109395,
},
["Crachat de limon"] = {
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
["Portails"] = {
109400,
109401,
},
["Menottes de glace"] = {
109423,
},
["Hors limites !"] = {
109433,
225001,
378838,
378839,
406849,
},
["Déroulement des évènements"] = {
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
["Feu sur le pont"] = {
109445,
110095,
},
["Invocation d’un serpent de guerre"] = {
109469,
127885,
},
["Deck Fire Spawn"] = {
109470,
},
["Faire face à Hagara"] = {
109474,
},
["Ame des dragons"] = {
109475,
109707,
109726,
},
["Tribune Maelström calme"] = {
109480,
},
["Chariot de bières rempli"] = {
109481,
109493,
109494,
},
["Invocation d’un chariot de bières"] = {
109486,
109510,
},
["Jet de tonneau"] = {
109488,
109489,
109490,
118273,
},
["Ride Beer Cart"] = {
109495,
},
["Paume foudroyante"] = {
109497,
},
["Faille du doute"] = {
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
["Invocation d'Ouk-Ouk"] = {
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
275133,
334620,
470432,
},
["Ouverture du portail ver l’Œil de l’éternité"] = {
109527,
},
["Bénédiction de Fourrure de Vent"] = {
109536,
},
["Bénédiction de Pression d'Or"] = {
109537,
},
["Bénédiction des Bâton de Roncier"] = {
109538,
},
["Disparition d’un mammouth orphelin"] = {
109555,
},
["Piliers de foudre"] = {
109557,
},
["Fureur de jade"] = {
109643,
},
["Jadefication - ReadyBow"] = {
109651,
},
["Son du moteur"] = {
109654,
},
["Résurrection de la Lieuse-de-Vie"] = {
109655,
},
["Despawn Master Shang Xi and Update Auras"] = {
109656,
},
["Volonté du Hurleur noir"] = {
109664,
},
["Return to the Temple[PH ICON]"] = {
109668,
},
["Haches de foudre d’Hagara"] = {
109670,
},
["Haches de givre d’Hagara"] = {
109671,
},
["Fente d'araignée"] = {
109677,
},
["Apparition du Crépuscule"] = {
109684,
109906,
},
["Masque du doute"] = {
109705,
148365,
},
["Rage du Hurleur noir"] = {
109706,
},
["Trigger Aspect Yell"] = {
109708,
109727,
},
["Liaison de vie"] = {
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
["Corruption du portail"] = {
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
["Démantèlement amélioré"] = {
109882,
109883,
},
["Arme imprégnée des Arcanes"] = {
109886,
109887,
},
["Armure imprégnée des Arcanes"] = {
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
["Mostrasz parle en volant"] = {
109902,
},
["Évasion du Crépuscule"] = {
109904,
},
["Génération de menace réduite"] = {
109905,
},
["Fureur d’Irion"] = {
109920,
},
["Ailes légendaires"] = {
109921,
},
["Forme véritable de Fahrad"] = {
109922,
},
["Mort de Fahrad"] = {
109923,
},
["Forme véritable d’Irion"] = {
109924,
},
["Clean up Cutscene and Drop Phase"] = {
109925,
},
["Force Player to Clean Up Cutscene"] = {
109926,
},
["Pas de l'ombre (tueur)"] = {
109932,
109938,
},
["Eau-de-feu de Sombrelune"] = {
109933,
185562,
},
["Vision de l'assassin"] = {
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
["Détruire le pilier"] = {
109940,
},
["Ombres du Destructeur"] = {
109941,
},
["PNJ insensible"] = {
109942,
},
["Goût de la chair"] = {
109943,
},
["Géode cristalline"] = {
109946,
151112,
},
["Géode recouverte d’élémentium"] = {
109947,
},
["Géode parfaite"] = {
109948,
},
["Fureur du Destructeur"] = {
109949,
109950,
},
["Lancer de cadavres"] = {
109952,
},
["Révélez les ténèbres"] = {
109954,
},
["Carapace spirituelle"] = {
109964,
114908,
},
["Ombres flamboyantes"] = {
109968,
109969,
109970,
109980,
109981,
109988,
},
["Feu de l’Âme des dragons"] = {
109971,
110065,
},
["Accès interdit !"] = {
109972,
109976,
109977,
110966,
134810,
333384,
334050,
},
["Pierre de foyer de petit assistant de l'Hiver"] = {
109978,
},
["Father Winter's Helper Unsummon"] = {
109979,
},
["Anti-Exploit LOS Check"] = {
109983,
109984,
},
["Munitions volatiles"] = {
109985,
109986,
},
["Munitions stables"] = {
109987,
},
["Dort au travail"] = {
109989,
},
["Launch Quest - The Calculator"] = {
109991,
},
["Maître combattant de la fosse"] = {
109993,
109996,
120411,
},
["Combattant de la fosse"] = {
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
["Rosaire"] = {
109999,
110000,
},
["I am an Arcane Storage Unit"] = {
110005,
},
["Défense de Halthar"] = {
110006,
},
["Feinte du grand chaman"] = {
110007,
},
["Flamme du guet de Zhu"] = {
110027,
},
["Âme des Aspects"] = {
110029,
},
["Expérience 12-B"] = {
110039,
},
["Yeux d’Elfe de la nuit corrompu"] = {
110048,
},
["Cœur des Aspects"] = {
110051,
},
["Teleport Self"] = {
110057,
397554,
},
["Gilneas Fail Teleport Cover"] = {
110059,
},
["Feu de l’Âme des dragons (Aspects)"] = {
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
["Flamme mémoriale"] = {
110093,
},
["Griffe d’ombre"] = {
110098,
110549,
116128,
128059,
273653,
459210,
1271693,
},
["Ombres de doute"] = {
110099,
443436,
443437,
448560,
448561,
},
["Distract Demons 2"] = {
110100,
},
["Crachat de vase"] = {
110102,
110297,
215667,
},
["Trigger Out of Bounds!"] = {
110104,
},
["Contrôle de la corde"] = {
110108,
},
["Spawn Sha Manifestation"] = {
110109,
},
["Présence de Bâton de Roncier"] = {
110113,
},
["Mirror Image Aura (With Weapons)"] = {
110115,
},
["Renvoyer Kang Bâton de Roncier"] = {
110116,
},
["Explosion sha"] = {
110117,
114999,
117009,
122034,
138681,
},
["Fouet du sha"] = {
110119,
},
["Nova du sha"] = {
110120,
129886,
145989,
},
["Distract Demon Missile"] = {
110121,
},
["Mostrasz tombe dans les escaliers"] = {
110124,
},
["Détermination brisée"] = {
110125,
307371,
397927,
397928,
},
["Eau de la jeunesse"] = {
110126,
},
["Voir Irion dans l’arène de combat"] = {
110128,
},
["Voyage dans le temps"] = {
110134,
110135,
110136,
123979,
176111,
228447,
254169,
255152,
262016,
264606,
276824,
276827,
276950,
276954,
277427,
277430,
290245,
290246,
316193,
317785,
317928,
317931,
372329,
387377,
415082,
1213445,
1279798,
1279800,
},
["Une vie pour une vie"] = {
110145,
110148,
},
["Bordée"] = {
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
},
["(DND) Tonk Target Tracker (ENEMY VEHICLE)"] = {
110162,
},
["Possédé par le sha"] = {
110164,
},
["Mettre le masque"] = {
110169,
110697,
115092,
155658,
155678,
268485,
},
["Corde en soie"] = {
110171,
},
["Invocation d’un jeune rouge"] = {
110172,
},
["Invocation d’un jeune serpent vert"] = {
110174,
110354,
110459,
110572,
127148,
},
["Invocation d’un jeune serpent bleu"] = {
110175,
110353,
110458,
110571,
127149,
},
["Glissant"] = {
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
["S’est pris un seau sur la tête"] = {
110183,
},
["Barrel Off"] = {
110184,
},
["Faire éclater une bulle minuscule"] = {
110186,
},
["Bulle minuscule"] = {
110187,
},
["Bulles minuscules"] = {
110188,
401322,
},
["Bouclier aqueux"] = {
110189,
110190,
110198,
201268,
298826,
},
["Faire éclater la bulle d’Eddy"] = {
110199,
},
["Invocation d’un sha possesseur"] = {
110203,
},
["Lesser Sha Spawn Visual"] = {
110204,
},
["Orphan Demon Cleanup"] = {
110205,
},
["Lames lestées"] = {
110211,
},
["Voile brûlant"] = {
110214,
110215,
},
["Lancer de banane"] = {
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
["Voir le monument dans l’arène de combat"] = {
110224,
},
["Legendary Replay Phase Aura"] = {
110225,
},
["Ping Roanlark"] = {
110229,
},
["Remplacer l’œuf de serpent rouge"] = {
110237,
},
["Remplacer l’œuf de serpent vert"] = {
110238,
},
["Remplacer l’œuf de serpent bleu"] = {
110239,
},
["Barrage de bananes"] = {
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
["Remplacer l’œuf de serpent"] = {
110242,
},
["Demon Marching Sound, Loop"] = {
110249,
},
["Corrompu par les sha"] = {
110253,
128906,
144941,
144942,
},
["Corruption de l’esprit"] = {
110259,
114799,
},
["Attack Me [Do Not Translate]"] = {
110289,
},
["Mot de sha : douleur"] = {
110290,
},
["Mot de sha : corruption"] = {
110291,
},
["Mot de sha : doute"] = {
110294,
},
["Noggenfogger Elixir [PH]"] = {
110298,
},
["Atténuation"] = {
110310,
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
386941,
394514,
397766,
},
["Siphonner la vitalité"] = {
110312,
350339,
},
["Siphon Vitality (DND)"] = {
110315,
},
["Cheer Up, Yi-Mo: Outro Transition Trigger"] = {
110318,
},
["Mot de sha : souffrance"] = {
110323,
},
["Shado-pan Vanish"] = {
110324,
110443,
110451,
110454,
115410,
},
["Mot de sha : agonie"] = {
110326,
},
["Bombes fumigènes pandashan"] = {
110331,
110347,
110348,
},
["Cheer Up, Yi-Mo: Outro Transition Effect"] = {
110333,
},
["Invocation de l’instructeur Ronce du Ciel"] = {
110338,
111047,
},
["Faire pousser une plante"] = {
110349,
},
["Invocation d’un œuf bleu"] = {
110350,
},
["Invocation d’un œuf vert"] = {
110351,
},
["Invocation d’un œuf jaune"] = {
110352,
},
["Invocation d’un jeune serpent jaune"] = {
110355,
110460,
127147,
},
["Balancer de la viande"] = {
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
["Faire exploser la boule"] = {
110377,
},
["Maître archéologue zen"] = {
110394,
},
["Invocation de manifestation du Désespoir"] = {
110397,
},
["Maître forgeron zen"] = {
110398,
},
["Maître enchanteur zen"] = {
110401,
},
["Maître ingénieur zen"] = {
110404,
},
["Maître des secouristes zen"] = {
110408,
},
["Maître pêcheur zen"] = {
110412,
},
["Maître herboriste zen"] = {
110415,
},
["Maître scribe zen"] = {
110418,
},
["Maître joaillier zen"] = {
110421,
},
["Maître travailleur du cuir zen"] = {
110424,
},
["Maître tailleur zen"] = {
110427,
},
["Barreling Along: Holding 3 Barrels"] = {
110429,
},
["Pass My GUID as Dot Variable"] = {
110432,
},
["Création d’une brosse en pennes de balbuzard"] = {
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
["Respiration de loup de mer"] = {
110449,
110450,
},
["General Trigger (Override Points) Demon Creator"] = {
110452,
},
["Apply Directly to the Forehead: Sha Repossess Citizen"] = {
110453,
},
["Nourrir le jeune serpent"] = {
110455,
},
["Création de viande de dos-salé"] = {
110456,
},
["Invocation de Jeune"] = {
110457,
110569,
127146,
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
["Canon d'armure de Chufa"] = {
110466,
110471,
110475,
},
["Barrage d'armure de Chufa"] = {
110467,
},
["Réduit les chances de parer et de bloquer de 100%"] = {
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
["Invocation d’abeilles"] = {
110480,
278895,
},
["Saut de toit"] = {
110487,
},
["Dragon Soul Cosmetic (Charged)"] = {
110489,
},
["Fire Channelling"] = {
110494,
},
["Arcane Channelling"] = {
110495,
},
["Summon Hatchling Vehicle"] = {
110511,
},
["Mordre"] = {
110514,
},
["Dust Visual"] = {
110518,
},
["Retour à la corporéité"] = {
110536,
110537,
110544,
},
["Zhu's Despair: Summon Ken-Ken"] = {
110552,
},
["Invocation du casse-terre Brojai"] = {
110553,
},
["[DNT] Force Cast Tried to Fly"] = {
110556,
},
["Ombre de balle lancée"] = {
110560,
465281,
},
["Summon Survive Krasarang Ambush"] = {
110561,
},
["Jongleur"] = {
110562,
114718,
114743,
114744,
114745,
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
},
["Invocation d’un jeune serpent rouge"] = {
110573,
},
["Balle manquée !"] = {
110584,
465302,
},
["Shadow Area"] = {
110603,
110622,
},
["Summon Null Target"] = {
110605,
},
["Summon Manifestation of Despair Actor (Why So Serious?)"] = {
110606,
},
["Sad Rain Cloud"] = {
110613,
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
["Masque de crâne fantaisiste"] = {
110648,
},
["Deathwing Buffeted Animkit"] = {
110649,
},
["Brune Fu"] = {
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
["Vents portants"] = {
110668,
},
["Anneau nuageux"] = {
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
["Invocation d’un serpent vert"] = {
110682,
110734,
110858,
110949,
110978,
111045,
},
["Chevauche le serpent"] = {
110699,
},
["Zhu's Despair: GT to Yi-Mo"] = {
110703,
},
["Cerfs-volants"] = {
110723,
},
["Zhu's Despair: Yi-Mo Cured Credit"] = {
110729,
},
["Invocation d’un serpent bleu"] = {
110733,
110857,
110948,
110977,
111044,
},
["Invocation d’un serpent rouge"] = {
110735,
110979,
111043,
},
["Invocation de l’instructrice Lame du Vent"] = {
110736,
110875,
110976,
111042,
},
["Invocation de Rel'ara"] = {
110737,
},
["Présence inquiétante"] = {
110740,
473206,
},
["Etoile divine"] = {
110744,
110745,
122128,
},
["Corde du guide"] = {
110749,
110757,
110759,
},
["Invocation d’Hemet Nesingwary Jr."] = {
110751,
},
["Invocation d’Hemet Nesingwary"] = {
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
["Lancer de pastèque"] = {
110769,
110973,
118657,
129088,
},
["Pastèque dans la figure !"] = {
110770,
},
["Paf pastèque"] = {
110771,
},
["Lancer de courge"] = {
110772,
},
["Citrouille au visage !"] = {
110773,
},
["Lancer de citrouille"] = {
110774,
},
["Légumes mortels"] = {
110775,
111268,
},
["Zhu's Despair: Force Cast Summon Epitome of Despair"] = {
110776,
},
["Zhu's Despair: Force Cast GT to Yi-Mo"] = {
110777,
},
["Échec"] = {
110779,
142700,
185094,
219296,
219420,
251312,
259471,
261123,
261125,
261380,
271695,
382142,
412478,
417173,
419581,
419590,
1323780,
},
["Tir de nuit"] = {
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
["La bête approche"] = {
110845,
},
["Looping Sit Anim Kit (Special, Non-Meditating)"] = {
110846,
},
["Âme surchargée"] = {
110852,
111129,
},
["Invocation d’un serpent jaune"] = {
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
["Classement"] = {
110876,
},
["Emote - 'GO'"] = {
110879,
},
["1re place"] = {
110880,
},
["2de place"] = {
110881,
},
["3e place"] = {
110882,
},
["4e place"] = {
110883,
},
["5e place"] = {
110884,
},
["6e place"] = {
110885,
},
["Sortir du véhicule"] = {
110911,
112953,
213544,
219926,
219951,
219952,
252132,
301149,
325934,
332640,
338564,
344248,
369953,
370399,
372199,
394722,
1283279,
1304679,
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
["Ame qui charge"] = {
110945,
},
["Rugissement caverneux"] = {
110947,
201289,
},
["Track Master Auras"] = {
110951,
},
["Mains de pureté"] = {
110953,
110954,
},
["Frappe fanatique"] = {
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
["Flammes purificatrices"] = {
110968,
116016,
368990,
368996,
369022,
387867,
392670,
392673,
455334,
462802,
462811,
472991,
1259471,
1259491,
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
["Invocation de Doza"] = {
110974,
},
["Invocation de Dezco"] = {
110984,
},
["Invocation de Nala"] = {
110985,
},
["Invocation de Leza"] = {
110986,
},
["Invocation de Kang"] = {
110987,
},
["Invocation de Senteguerre"] = {
110999,
},
["Forcecast Summon Warpath"] = {
111000,
111001,
},
["Labourer le sol"] = {
111003,
115344,
},
["Siphon Energy"] = {
111006,
},
["Toile de cendretoile"] = {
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
["Invocation de la voix de Leza"] = {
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
["Invocation de l'ancienne Anli"] = {
111048,
},
["Invocation de Jenova"] = {
111049,
},
["Pluie de fleurs de cerisier"] = {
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
["Invocation de fleurs"] = {
111092,
},
["Planter des choux verts"] = {
111102,
},
["Player Farm - Green Cabbage Planted"] = {
111105,
},
["Invocation de jeunes araignées cendretoile"] = {
111106,
},
["Rendre la sentence"] = {
111107,
},
["Arrosoir rouillé"] = {
111108,
251780,
274501,
},
["Entretenu"] = {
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
["Récolte d’un chou vert"] = {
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
["Portail vers le sommet de Kun-Lai"] = {
111194,
},
["Libérer le prisonnier"] = {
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
353135,
},
["Étreinte frigide"] = {
111209,
111239,
111856,
114886,
},
["Anduin Skin Sea Snake"] = {
111214,
},
["Lames de lumière"] = {
111215,
111216,
111394,
112955,
193108,
403664,
},
["L’emprise du dragon"] = {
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
["Mur de glace"] = {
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
290445,
290446,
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
["Angle mort"] = {
111240,
121153,
141556,
141623,
328085,
},
["Foo Dog State"] = {
111241,
},
["Ressusciter le gardien"] = {
111242,
},
["Phylactère rempli"] = {
111256,
},
["Préparer l’explosion"] = {
111260,
},
["Invocation d'explosifs"] = {
111261,
},
["Lancer un œuf"] = {
111262,
111273,
141952,
},
["Manger un petit œuf"] = {
111265,
},
["Manger un œuf moyen"] = {
111267,
},
["Frapper le grand œuf"] = {
111269,
},
["Écrasement mortel"] = {
111270,
},
["Citrouille mortelle"] = {
111272,
},
["Punch Trigger"] = {
111274,
},
["Bandeau"] = {
111276,
142221,
204813,
1246980,
},
["Pastèques mortelles"] = {
111278,
},
["Invocation d’un œuf"] = {
111279,
161003,
},
["Invocation d’un oiseau"] = {
111280,
},
["Attaquer son maître"] = {
111302,
},
["Tenir un petit œuf"] = {
111313,
},
["Memorial Flame Impact"] = {
111314,
},
["Tenir un œuf moyen"] = {
111317,
},
["Armure lourde"] = {
111323,
113959,
235614,
},
["Barrière protectrice"] = {
111324,
149895,
},
["Dog Charge PH"] = {
111335,
},
["Idolâtrie"] = {
111376,
314179,
},
["Attirer le sha"] = {
111393,
111395,
111431,
},
["Roll Race Buff"] = {
111396,
},
["Reddition de vie"] = {
111398,
},
["Ruée ardente"] = {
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
["Résolution indéfectible"] = {
111418,
},
["Remplir le phylactère"] = {
111441,
},
["Speed Buff"] = {
111445,
},
["Ranimer un envoyé de Chasse-Pierre"] = {
111446,
},
["Invocation de Yoon"] = {
111466,
111536,
114602,
},
["Marches de glace"] = {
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
["Invocation de Mung Mung"] = {
111537,
114605,
131310,
},
["Invocation de Fung"] = {
111538,
114604,
131321,
},
["Invocation de Griffe de Tourbe"] = {
111539,
114603,
},
["Récolte de luisants de la clairière"] = {
111543,
},
["Cancel Intro Aura"] = {
111545,
},
["Tome de feu"] = {
111574,
},
["Chien affamé"] = {
111578,
111581,
111582,
111589,
111598,
112075,
112076,
112077,
112090,
112093,
},
["Explosion des sha"] = {
111579,
111812,
114340,
119613,
120030,
129696,
135902,
},
["Purification ardente"] = {
111580,
},
["Brasier sombre"] = {
111585,
111587,
111609,
111628,
},
["Brûlure du sha"] = {
111588,
},
["Destruction d’âme"] = {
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
["Fracasser l’oubliette"] = {
111595,
},
["Cautérisation de plaie"] = {
111601,
111632,
},
["Courroux glacial"] = {
111610,
111616,
1239874,
1297723,
},
["Loot Pomfruit Ping"] = {
111625,
},
["Force Pomfruit"] = {
111626,
},
["Encre"] = {
111627,
185163,
195107,
314789,
314790,
},
["Torturer l’âme"] = {
111631,
111637,
114658,
321038,
},
["Chien méchant"] = {
111638,
},
["Au piquet"] = {
111641,
151543,
},
["Ame flamboyante"] = {
111642,
205704,
235365,
},
["Encre des rêves"] = {
111645,
},
["Encre lumétoile"] = {
111646,
},
["Angry Dog 1"] = {
111647,
},
["Angry Dog 2"] = {
111648,
},
["Angoisse déchaînée"] = {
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
["Invocation de char saboté"] = {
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
["Taper !"] = {
111662,
111666,
},
["Tank Pulse"] = {
111663,
111664,
},
["Dog Fixate, Clear End"] = {
111665,
},
["Coup de tête ravageur"] = {
111668,
111671,
118685,
121468,
130772,
},
["Invocation de livres"] = {
111669,
141345,
141346,
205136,
},
["Resurrect Requirement"] = {
111672,
},
["Asservir un mort-vivant"] = {
111673,
},
["Reset Dog"] = {
111674,
},
["Invocation de furtif mâchecroc"] = {
111675,
},
["The Great Water Hunt: Attack Player"] = {
111676,
},
["Siphonner le globule d'eau"] = {
111677,
},
["Invocation de rampante pique-l'eau"] = {
111679,
},
["Invocation de pinceur de la clairière"] = {
111680,
},
["Vulnerability Visual"] = {
111682,
},
["Feu solaire tourbillonnant"] = {
111683,
111720,
},
["Lilian Recombine Cosmetic"] = {
111687,
},
["Explosion de globule d’eau"] = {
111689,
},
["Rituel purificateur"] = {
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
["Leurre à archers"] = {
111697,
111699,
},
["Apparitions"] = {
111698,
112060,
1318749,
1318750,
1318751,
1318752,
},
["Invocation d'un essaimeur"] = {
111702,
},
["Stake Checker"] = {
111703,
111704,
},
["Ténébreux"] = {
111705,
120767,
131234,
244816,
278370,
314787,
316646,
464040,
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
156694,
160959,
181301,
182262,
230262,
1249706,
},
["Serviteur lié"] = {
111715,
231398,
},
["Archers submergeant mantide"] = {
111716,
111718,
},
["Sombre puissance"] = {
111719,
136507,
180054,
180238,
185105,
185106,
187484,
},
["Pacte nécrotique"] = {
111722,
},
["Explosion de feu solaire"] = {
111737,
},
["Ping Haohan"] = {
111741,
},
["Incinération d’ombre"] = {
111752,
},
["Charme de Tissechant"] = {
111760,
},
["Combat des archers"] = {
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
["Porte des démons"] = {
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
["Détaché"] = {
111772,
},
["Coutelas de l’ombre"] = {
111773,
111775,
276729,
},
["Barrage des esprits"] = {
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
["Explosion de viande"] = {
111778,
111779,
111780,
130618,
130621,
144378,
151954,
316558,
},
["Gift Turn-In"] = {
111784,
},
["Summon Ox Cart, Two Statues -> Village, Uneventful"] = {
111788,
},
["Cadeau préféré"] = {
111791,
},
["Donner de la nourriture"] = {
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
["Donner un cadeau"] = {
111797,
111802,
111816,
111818,
111822,
111824,
111903,
111905,
},
["Lame impie"] = {
111801,
},
["Voyage offert"] = {
111803,
},
["Invocation de cendre"] = {
111808,
},
["Forcecast Summon Ash"] = {
111811,
},
["Invocation de Lyalia"] = {
111814,
111833,
},
["Exalté"] = {
111820,
},
["Poison ancien"] = {
111826,
},
["Delivery Cart Start Trigger"] = {
111827,
},
["Spirit-Touched Water Effect Trial  01"] = {
111829,
},
["Carte de Sombrelune de Brumes"] = {
111830,
},
["Invocation de sentinelle de l'Incursion"] = {
111831,
111832,
},
["Forcecast Summon Incursion Sentinel"] = {
111834,
111835,
},
["Instinct de la meute"] = {
111837,
111839,
289415,
289416,
},
["Membre de la meute"] = {
111838,
},
["Bonne santé"] = {
111840,
},
["Boisson rafraîchissante"] = {
111841,
1265140,
1265145,
},
["Nourriture rafraîchissante"] = {
111842,
},
["Invocation de Vaeldrin"] = {
111843,
112872,
},
["Vision télépathique de Vaeldrin"] = {
111844,
},
["Impale Disarm Self"] = {
111846,
},
["Récupérer l’épée"] = {
111847,
},
["Cancel Impale"] = {
111848,
},
["Transférer de la vie"] = {
111849,
112853,
},
["Prison de foudre"] = {
111850,
117398,
117436,
122874,
244044,
},
["Loot Sparkles (Mod Aura Vision 2)"] = {
111851,
},
["Souffle de feu solaire"] = {
111853,
},
["Lame rouillée"] = {
111855,
222471,
},
["Création de carte de Sombrelune"] = {
111857,
},
["Dead Sleep (Mushan)"] = {
111858,
},
["Grimoire : Diablotin"] = {
111859,
},
["Suite de Tigres"] = {
111860,
},
["Suite de Buffles"] = {
111868,
},
["Suite de Grues"] = {
111876,
},
["Suite de Serpents"] = {
111884,
},
["Pandaren Spirit Kill Credit"] = {
111893,
},
["Pâtée pour chien"] = {
111894,
113098,
113099,
},
["Grimoire : Marcheur du Vide"] = {
111895,
},
["Grimoire : Succube"] = {
111896,
},
["Grimoire : Chasseur corrompu"] = {
111897,
},
["Grimoire : Gangregarde"] = {
111898,
},
["Appétissant"] = {
111900,
115588,
122913,
},
["Provocation appétissante"] = {
111901,
},
["Éventail décoré"] = {
111908,
},
["Éventail de jade calligraphié"] = {
111909,
},
["Éventail rouge calligraphié"] = {
111910,
},
["Rapport d’Alynna"] = {
111914,
},
["Feu d’artifice de la récolte de pommes"] = {
111915,
},
["Repu"] = {
111916,
139037,
214573,
214574,
424057,
428642,
},
["Bâton de pavot de pluie"] = {
111917,
},
["Bâton gravé d’une grue"] = {
111918,
},
["Bâton gravé d’un serpent"] = {
111919,
},
["Bâton d’ectofer"] = {
111920,
},
["Bâton gravé d’un tigre"] = {
111921,
},
["Éteindre"] = {
111961,
407658,
414140,
},
["Blanche's Boomer Brew Power Bar"] = {
112038,
},
["Feu d'artifice pandashan"] = {
112039,
112875,
},
["Bière"] = {
112040,
1235477,
1236299,
1240540,
1240542,
},
["Explosion de feu d’artifice pandashan"] = {
112041,
},
["Présence menaçante"] = {
112042,
134477,
328203,
328205,
441181,
441201,
},
["Parchemin runique de robustesse III"] = {
112045,
},
["Invocation d’un saccageur mogu"] = {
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
["Grande aura"] = {
112054,
},
["Orbe de puissance"] = {
112055,
116524,
121164,
121175,
121176,
121177,
125344,
125345,
125346,
125347,
127163,
127959,
141681,
383686,
399311,
422684,
},
["Victime de l’oubliette arcanique"] = {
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
["Invocation de l’esprit de Lilian Voss"] = {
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
["Cosmetic Soul Rip Beam (Spirit)"] = {
112081,
},
["Shadowpan Scout Speak Ping"] = {
112083,
},
["Tirer sur le soleil"] = {
112085,
},
["Unsafe Passage: Kill Credit"] = {
112094,
},
["Petite sphère de zone"] = {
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
["Glyphe de festin des faucons"] = {
112429,
115943,
},
["Glyphe de colère brûlante"] = {
112430,
115946,
},
["Glyphe d’éclair du Tigre crépitant"] = {
112462,
125931,
},
["Glyphe d’honneur"] = {
112464,
125732,
},
["Glyphe de coup de pied du tigre bondissant"] = {
112466,
125151,
},
["Glyphe de pose de combat"] = {
112469,
125872,
},
["Cieux"] = {
112660,
},
["Festin des faucons"] = {
112792,
115944,
},
["Colère brûlante"] = {
112793,
115993,
},
["Semblance spectrale"] = {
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
["Lancer d'étoile de fée"] = {
112837,
},
["Invocation d'un orbe de la vallée de la Puissance"] = {
112839,
},
["Cocon"] = {
112844,
},
["Summon Cocoon Collision"] = {
112845,
},
["Invocation de cocon"] = {
112846,
},
["Clear Cocoon"] = {
112851,
},
["Infusion de Vaeldrin"] = {
112852,
},
["Proie des sha"] = {
112855,
129572,
},
["Etoile de lancer empoisonnée"] = {
112856,
},
["Poison agressif"] = {
112865,
},
["Invocation : diablotin gangrené"] = {
112866,
180278,
251206,
},
["Invocation : seigneur du Vide"] = {
112867,
},
["Invocation : shivarra"] = {
112868,
267994,
},
["Invocation : observateur"] = {
112869,
168138,
},
["Invocation : garde-courroux"] = {
112870,
159005,
184351,
267995,
360609,
},
["Shadowpan Firework Player Trigger"] = {
112876,
},
["Survival Ring Flame Success Credit"] = {
112877,
},
["Nutriment primordial"] = {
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
["L’arène"] = {
112897,
},
["Battle Ring Attacker Ping"] = {
112898,
292301,
297015,
312205,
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
["Repoussement de défaite"] = {
112905,
292499,
292506,
},
["Forcecast Defeated Knockback"] = {
112906,
},
["On Kill Proc"] = {
112907,
},
["Sanctuaire de l'arène"] = {
112909,
},
["+10 points de victoire !"] = {
112910,
},
["Salve de haine"] = {
112911,
},
["+3 points de victoire !"] = {
112912,
},
["+4 points de victoire !"] = {
112913,
},
["+5 points de victoire !"] = {
112914,
},
["Cancel Battle Ring"] = {
112915,
},
["Unsafe Passage: Arrow Visual"] = {
112916,
},
["Bassin des ombres"] = {
112918,
112929,
221212,
221213,
249469,
},
["Sans armure"] = {
112920,
113969,
113970,
116535,
153464,
235615,
235961,
},
["Invocation d’un abyssal"] = {
112921,
112922,
140763,
157214,
157216,
157899,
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
["Invocation d’un garde de terreur"] = {
112926,
112927,
157897,
},
["Frappe décapitante"] = {
112930,
},
["Anneau de malveillance"] = {
112932,
112933,
112969,
131521,
131522,
},
["Trop-plein"] = {
112954,
},
["Invocation d’haleine de carotte"] = {
112956,
},
["Unsafe Passage: Summon Refugees"] = {
112959,
},
["Open Keg Cosmetic"] = {
112960,
},
["Force Cast"] = {
112962,
153281,
153289,
153685,
153765,
154069,
154684,
154984,
155011,
155013,
155391,
155543,
155549,
155563,
155619,
155889,
156549,
156788,
157918,
159184,
161705,
161742,
161750,
161779,
162064,
164660,
164663,
164682,
164972,
164994,
165175,
165307,
165315,
165321,
165323,
165326,
165327,
169325,
181020,
181031,
181042,
182608,
182611,
200579,
202369,
202371,
},
["Déferlement"] = {
112992,
112993,
297228,
297231,
297234,
297594,
383084,
1270586,
1306861,
},
["Œil de la Légion"] = {
112994,
172119,
172120,
172133,
},
["Parchemin de sagesse"] = {
112996,
},
["Unsafe Passage: Arrow Visual Until Canceled"] = {
113008,
},
["Rapport de Nala"] = {
113010,
},
["Flèches du feu de l’enfer"] = {
113017,
},
["Donner un seau de pâtée au chien"] = {
113019,
},
["Toucher de faiblesse"] = {
113022,
},
["Unsafe Passage: Summon Refugee A"] = {
113026,
},
["Binan Village Intro Event: Summon Kun-Lai Refugee 000"] = {
113027,
},
["Lancer un seau de pâtée pour chien riche en viande"] = {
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
["Calligraphie secrète de perle de serpent"] = {
113044,
127022,
},
["Calligraphie secrète d’aile de grue"] = {
113045,
127023,
},
["Calligraphie secrète de griffe de tigre"] = {
113046,
127021,
},
["Calligraphie secrète de croc de tigre"] = {
113047,
127020,
},
["Calligraphie secrète de corne de buffle"] = {
113048,
127024,
},
["Unsafe Passage: Koro's Roll"] = {
113053,
},
["Marche dans la brume"] = {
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
["Invocation de Rell Ventenuit"] = {
113088,
},
["Force Demon Creator to Script Cast Points 0"] = {
113093,
},
["Apparence de chasseur de démons"] = {
113095,
},
["Unsafe Passage: Cancel Ambusher A Aura"] = {
113096,
},
["Unsafe Passage: Cancel Ambusher B Aura"] = {
113097,
},
["Chiens à emplacement"] = {
113106,
},
["Chien endormi"] = {
113114,
},
["D'uuurps Cosmetic"] = {
113118,
},
["Oubliette arcanique"] = {
113119,
},
["Gangredrake"] = {
113120,
},
["Ancestral Brewmaster Cosmetic"] = {
113124,
114955,
},
["Création de bière"] = {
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
["Minuscule cocon"] = {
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
["Yaungol tué"] = {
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
["Cible mouvante"] = {
113174,
},
["Casque de plongée"] = {
113175,
119689,
203260,
262788,
264846,
276114,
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
["Serpent-nuage de jade"] = {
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
["Douleur explosive"] = {
113280,
113312,
114882,
},
["Assemblage des lambeaux"] = {
113282,
},
["Baume du tigre"] = {
113285,
},
["Hit Medicine: Injured Binan Warrior Healing Tracker"] = {
113311,
},
["Intensité"] = {
113315,
113316,
113394,
246163,
246164,
434254,
1264649,
},
["Fouiller un villageois de Nageverre"] = {
113343,
},
["Fin saoul"] = {
113351,
},
["Into the Wilds: Credit and Item"] = {
113352,
},
["Éclat de récupération"] = {
113354,
},
["Cosse agaçante"] = {
113355,
},
["Launch Quest - Regroup"] = {
113358,
},
["Autodafé"] = {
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
["Recherche d’ennemis"] = {
113384,
},
["Portal Effect: Dawnblossom"] = {
113391,
},
["Dure leçon"] = {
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
["Défense héroïque"] = {
113436,
125574,
125575,
125576,
},
["Cosmetic - Monk Blackout Kick (State Only)"] = {
113443,
},
["Corrompu par la colère"] = {
113468,
},
["Pousse de champignon"] = {
113499,
174563,
174565,
178952,
},
["Douleur convulsive"] = {
113501,
194273,
194274,
454192,
454193,
},
["Invocation d’un guerrier hozen"] = {
113502,
},
["Frappe de jade"] = {
113503,
126949,
},
["Epée des vents"] = {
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
["Invocation de Lo Blonde de Feu"] = {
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
["Livres en feu"] = {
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
["Infection malyrienne"] = {
113624,
},
["Cosmetic - Loot Sparkles (2.00)"] = {
113628,
113994,
115909,
450113,
1304234,
},
["Prendre la poussière"] = {
113635,
113640,
},
["Souffle du dragon supérieur"] = {
113641,
113653,
113657,
114795,
},
["Tir ahurissant"] = {
113642,
},
["Tissage d’os"] = {
113647,
},
["Glisseuse de la canopée"] = {
113649,
},
["Hunter Commander Controller"] = {
113670,
113688,
},
["Sac de grain"] = {
113671,
130197,
},
["Déposer un sac de grain"] = {
113681,
},
["Esprit accéléré"] = {
113682,
},
["Brûlure de tripenfeu"] = {
113684,
113698,
},
["Phylactère détruit"] = {
113685,
},
["Invocation de Gardien d’os tissé"] = {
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
["Bond fixé"] = {
113708,
124112,
},
["Piège de soie"] = {
113715,
},
["Invocation d’un hozen"] = {
113716,
113717,
113718,
},
["Fées serviables"] = {
113720,
114887,
},
["Staggering Shot Dummy"] = {
113725,
},
["Tourbillon d’illusion"] = {
113730,
113737,
113774,
113775,
113808,
114048,
115130,
},
["Les sueurs de la bourbe"] = {
113732,
},
["Changement spirituel"] = {
113735,
184293,
184553,
},
["Poing de Patte Blanche"] = {
113736,
},
["Etourdissement de Patte Blanche"] = {
113738,
},
["Force Cast Summon"] = {
113743,
},
["Invocation de Ren"] = {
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
["Vortex d'eau"] = {
113762,
123807,
},
["Oxydation"] = {
113763,
113765,
296077,
395755,
432098,
},
["Coup de pied de la tempête de feu"] = {
113764,
113766,
},
["Brûler la corde"] = {
113771,
},
["Bouffée de fumée"] = {
113777,
234620,
},
["Invocation surpuissante"] = {
113782,
303679,
303681,
},
["Lancer de bouclier d’émeute"] = {
113783,
},
["Fragmentation du crocilisque"] = {
113790,
},
["Lancer de cible de tir à l’arc"] = {
113791,
},
["Transformation du crocilisque"] = {
113793,
},
["Bénédiction de l'eau"] = {
113797,
},
["Water Sprite Channel"] = {
113798,
124134,
},
["Revitaliser la nature"] = {
113804,
113805,
123836,
},
["Orage de courroux"] = {
113806,
122302,
123862,
123863,
},
["Anti-Exploit Teleport"] = {
113817,
},
["Coup de poing de l'épervier"] = {
113826,
},
["Invocation de Syra Courroux de Bière"] = {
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
["Corruption de la colère"] = {
113843,
},
["Tir parfait"] = {
113845,
},
["Dernier recours"] = {
113846,
209258,
},
["Achever les faibles"] = {
113847,
},
["Âme sombre : Instabilité"] = {
113858,
},
["Âme sombre : Misère"] = {
113860,
},
["Transport de trésor"] = {
113863,
113874,
113875,
113876,
363697,
387070,
387082,
},
["Braises de rituel de Kunzen"] = {
113864,
},
["Bouclier d’os amélioré"] = {
113865,
374715,
},
["Bang éclair"] = {
113866,
160066,
195636,
219679,
255645,
271741,
},
["Rayon de rituel de Kunzen"] = {
113870,
},
["Esprits tourbillonnants"] = {
113871,
113872,
1301485,
1301487,
},
["Supprimer le talent"] = {
113873,
127649,
127650,
},
["Kunzen Ritual Area"] = {
113877,
},
["Dégâts de rituel de Kunzen"] = {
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
["Coup de pied dans les braises"] = {
113891,
},
["Taxi: Glassfin Village to Dawnblossom"] = {
113893,
},
["Installer les feux d’artifice"] = {
113897,
},
["0 charge verte"] = {
113930,
},
["0 charge violette"] = {
113931,
},
["Apprêter le canon"] = {
113933,
},
["Carrying Treasure Cancel"] = {
113940,
},
["Créer la soupe"] = {
113950,
},
["Déposer de l’or"] = {
113951,
113954,
113956,
},
["Sieste"] = {
113955,
466728,
},
["Inspiration de défenseur aile-de-grue"] = {
113958,
},
["Crane Temple - Transform to Haunt of Despair"] = {
113960,
},
["Wail of Despair Effect"] = {
113961,
},
["Barbelés d'épines"] = {
113967,
},
["Service à thé pandaren"] = {
113968,
},
["Échiquier pandaren"] = {
113971,
},
["Bocks jumeaux du père brasseur Quan Tou Kuo"] = {
113972,
},
["Canne de marche du père brasseur Ren Yun"] = {
113973,
},
["Tonneau vide du père brasseur Xin Wo Yin"] = {
113974,
},
["Miroir en bronze gravé"] = {
113975,
},
["Figurine funéraire en porcelaine incrustée d’or"] = {
113976,
},
["Boîtes d’apothicaire"] = {
113977,
},
["Perle de Yu’lon"] = {
113978,
},
["Etendard de Niuzao"] = {
113979,
},
["Ombrelle de Chi Ji"] = {
113980,
},
["Lance de Xuen"] = {
113981,
},
["Menottes de rébellion"] = {
113982,
},
["Pierre runique mogu fendue"] = {
113983,
},
["Bras en terre cuite"] = {
113984,
},
["Fouet en os pétrifié"] = {
113985,
},
["Insigne du roi-tonnerre"] = {
113986,
},
["Edits du roi-tonnerre"] = {
113987,
},
["Amulette en fer"] = {
113988,
},
["Fer à marquer du seigneur de guerre"] = {
113989,
},
["Pièce mogu"] = {
113990,
},
["Grand livre à l’aspect usé"] = {
113991,
},
["Statuette de quilen"] = {
113992,
130486,
},
["Mannequin anatomique"] = {
113993,
130505,
},
["CLIQUEZ SUR MOI !"] = {
113995,
},
["Gémissement de désespoir"] = {
113998,
},
["Pointe d’os"] = {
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
["Foudroyer"] = {
114000,
183369,
214485,
216755,
262330,
263318,
269616,
269672,
277164,
279000,
285311,
288000,
},
["Lancer perforant"] = {
114004,
114017,
114020,
114021,
114086,
114087,
},
["Rugissement profond"] = {
114006,
218117,
},
["Flamme de l’âme"] = {
114007,
114009,
199471,
199581,
202420,
395157,
},
["Entailler l’armure"] = {
114011,
},
["Anticipation"] = {
114015,
344994,
},
["Charge de taureau"] = {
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
["Voile de dissimulation"] = {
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
["Lancer de statue"] = {
114022,
},
["Blessure vicieuse"] = {
114026,
115774,
140274,
334960,
368651,
},
["Houndmaster Controller Aura"] = {
114027,
},
["Masque de Qu Mo"] = {
114033,
},
["Epuisement de l’oubliette"] = {
114034,
},
["Houndmaster Controller, Dog Pause"] = {
114036,
},
["Porter le masque de Qu Mo"] = {
114037,
},
["Exorcisme de manifestation de la Colère"] = {
114040,
},
["Houndmaster Controller, Transition Pause"] = {
114041,
},
["Houndmaster Controller, Death Pause"] = {
114042,
},
["Gommelle"] = {
114054,
114058,
114060,
120013,
},
["Clear Voids"] = {
114055,
},
["Carnage sanglant"] = {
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
["Rapidité merveilleuse"] = {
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
},
["Clear Tracking Quest"] = {
114064,
129834,
},
["Chevaucher un yack"] = {
114065,
114793,
305782,
},
["Lavage de yack"] = {
114067,
},
["Force Cast Wash Yak"] = {
114068,
},
["Post Haste"] = {
114071,
},
["Fraîcheur du pin"] = {
114072,
},
["Bone Cosmetic"] = {
114076,
114077,
},
["SES DENTS SONT ACÉRÉES !"] = {
114078,
114080,
114109,
},
["Tourbillon d’os"] = {
114079,
},
["Brumes revitalisantes"] = {
114083,
294020,
},
["Vicious Streak"] = {
114085,
},
["Fouet de vent"] = {
114089,
147051,
},
["Lapin de Sombrelune"] = {
114090,
},
["Fouet de vent (main gauche)"] = {
114093,
},
["Invocation de yack"] = {
114096,
306530,
306559,
},
["Ame de la forêt"] = {
114107,
114108,
114113,
158476,
158477,
158478,
168250,
168255,
},
["Invocation de yack détourné"] = {
114115,
},
["Cosmetic - Rope (Breath -> LeftHand, Demon Creator)"] = {
114116,
},
["Colère de singe"] = {
114117,
114140,
},
["Quest - Jade Forest (Gauging Our Progress: Shokia Credit)"] = {
114127,
},
["Quest - Jade Forest (Gauging Our Progress: Kiryn Credit)"] = {
114136,
},
["Attaque du yack"] = {
114137,
},
["Quest - Jade Forest (Gauging Our Progress: Rivett Credit)"] = {
114138,
},
["Soif de sang inextinguible"] = {
114141,
114148,
114155,
},
["Éruption d'un bassin de colère"] = {
114146,
},
["Charge de puissance"] = {
114147,
225101,
},
["Double gifle"] = {
114149,
},
["Abandon Quest Spell"] = {
114151,
},
["Esprit inflexible"] = {
114154,
1256016,
1256763,
1256765,
},
["Summon Jombo Exposition"] = {
114156,
},
["Marteau de Lumière"] = {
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
["A l’étude"] = {
114159,
},
["Quest - Jade Forest (Gauging Our Progress: Riko Credit)"] = {
114161,
},
["Prisme sacré"] = {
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
["Invocation de troupeau de yacks huilés"] = {
114169,
114501,
},
["Gardien de yacks"] = {
114171,
114534,
},
["Bassin de colère"] = {
114172,
},
["Despawn Anointed Yak Herd"] = {
114173,
},
["Coagulation"] = {
114176,
1304656,
1304666,
},
["Meat Graft Death"] = {
114177,
},
["Greffe de viande"] = {
114178,
},
["Flesh Horror Suicide"] = {
114179,
},
["So Much Fury: Pool of Anger 04"] = {
114180,
},
["Dérouillée"] = {
114184,
116121,
175250,
189079,
189282,
189284,
189788,
189791,
189793,
189798,
189801,
423725,
463753,
463754,
1263444,
},
["Protection écarlate"] = {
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
["Bannière du crâne"] = {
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
["Ruade"] = {
114215,
271759,
291982,
304503,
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
["Livraison de jade"] = {
114233,
},
["Binan Village: Area Trigger G Talk Controller Aura"] = {
114240,
},
["Floraison de la mort"] = {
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
},
["Binan Village: Area Trigger Apothecary Talk Controller Aura"] = {
114244,
},
["Placer l'héritage"] = {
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
231433,
287547,
337217,
1225822,
1252439,
1252446,
1255201,
1271695,
1271696,
1271697,
},
["Pre-Battle Meditation Initialize"] = {
114253,
},
["Fin du cours"] = {
114254,
},
["Kun-Lai Pass: Area Trigger Commander Talk Controller Aura"] = {
114256,
},
["Siffler le chien"] = {
114259,
114260,
114390,
124927,
},
["Jinyu Mere: Area Trigger Questgivers Talk Controller Aura"] = {
114261,
},
["Ranimer un cadavre"] = {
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
["Culpabilité accablante"] = {
114272,
362481,
},
["Invocation d’une essence de sha"] = {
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
["Forme de tréant"] = {
114282,
176295,
201171,
},
["Oreilles qui sifflent"] = {
114283,
},
["Hopper Anim Replacement Set"] = {
114284,
},
["Vile obscénité"] = {
114285,
},
["Blinking Explosion Cosmetic"] = {
114287,
114289,
},
["Poser des munitions"] = {
114288,
},
["Fusible d’explosion clignotante"] = {
114290,
},
["Breuvage explosif"] = {
114291,
116027,
},
["Invocation de chèvre de combat"] = {
114292,
114294,
},
["Gravity Well Pet Trigger"] = {
114293,
},
["Énergie pure"] = {
114297,
126973,
},
["Tesla Arcs"] = {
114298,
114303,
114304,
},
["Forme astrale"] = {
114302,
},
["Cosmetic - Stunned Sleep (Sleep Anim with Stun Head)"] = {
114305,
},
["Sha Haunt Missile Impact"] = {
114306,
},
["Projectile sha"] = {
114307,
128790,
},
["Player Summon Paos"] = {
114315,
},
["Cosmetic - Heal (Kneeling)"] = {
114325,
},
["Camouflage des esprits"] = {
114326,
},
["Poigne de jade"] = {
114331,
},
["Planche d'oracle"] = {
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
["Extinction !"] = {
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
["Ne me rapetisse plus"] = {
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
["Ivre mort"] = {
114370,
},
["Summon Pao 01"] = {
114375,
},
["Pa Pao Transform 01"] = {
114383,
},
["Né dans les flammes"] = {
114384,
114447,
414937,
},
["Gazéification"] = {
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
["Pao tue un sha"] = {
114392,
},
["Scouting Report 02: Anduin Credit"] = {
114396,
},
["Bougeoir embrasé"] = {
114399,
},
["Bougie noire"] = {
114400,
114411,
114412,
114473,
},
["Binan Village: Area Trigger Admiral Taylor Talk Controller Aura"] = {
114402,
},
["Tentacules du Vide"] = {
114404,
245049,
251285,
277595,
369063,
1250691,
1269866,
1269878,
},
["Binan Village: Area Trigger General Nazgrim Talk Controller Aura"] = {
114405,
},
["Levée de flamme"] = {
114410,
114435,
},
["Araignées mites"] = {
114418,
},
["Meditation Beam"] = {
114420,
},
["Pei-Back: GT to Huanying"] = {
114421,
},
["Désherbant"] = {
114427,
},
["Massacreur d’herbes"] = {
114429,
},
["Planter les spores"] = {
114430,
},
["Agrandir la ferme"] = {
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
["Lancer une bougie"] = {
114439,
211956,
},
["Pei-Back: GT to Pei-Zhi"] = {
114440,
},
["Cosmetic - Smoking Corpse (Chest)"] = {
114444,
},
["Rising Flame Visual 2"] = {
114445,
114446,
},
["Mal de ventre"] = {
114448,
},
["Lames dansantes"] = {
114449,
391683,
391688,
458120,
458125,
},
["Guérir le mal de ventre"] = {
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
["Barrage de lames"] = {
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
["Empreintes suspectes identifiées"] = {
114457,
},
["Bulles de gaz"] = {
114458,
114459,
},
["Invocation d'un totem d'orage"] = {
114462,
127011,
},
["Mur de mousse"] = {
114466,
114467,
},
["Mousseux"] = {
114468,
114470,
},
["Crabes"] = {
114471,
},
["Bastion tranchant"] = {
114472,
114476,
},
["Flamme vacillante"] = {
114474,
203949,
393308,
},
["Peau cireuse"] = {
114479,
},
["Sourire fringant"] = {
114480,
},
["Idle Anim Dummy"] = {
114485,
},
["Labeur"] = {
114486,
186310,
189193,
},
["Flying Kick Targeting"] = {
114495,
},
["Attraper le chariot"] = {
114496,
},
["Glassfin Village War Prep"] = {
114497,
},
["Tigre-bombe : RENVOI !"] = {
114498,
},
["Tiger Bomb Interact Summon"] = {
114499,
},
["Weed War II: Training Complete"] = {
114503,
},
["Sauter sur une marmotte"] = {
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
["Assaillie par les insectes"] = {
114512,
},
["[DNT] Quest Complete: A Fizzy Fusion TRACKER"] = {
114513,
},
["Invocation de chien perdu"] = {
114514,
},
["La bénédiction de la Toile de jute"] = {
114516,
128081,
},
["Problèmes de nuisibles"] = {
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
["Encens des voyages"] = {
114535,
},
["Essence de grumelot"] = {
114536,
},
["[DNT] Quest Complete: Fun for the Little Ones TRACKER"] = {
114539,
},
["Burlap Trail Ambush pull"] = {
114544,
},
["Éclair de bière"] = {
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
["Invocation de chien de garde"] = {
114555,
},
["Purgatoire"] = {
114556,
123982,
235308,
},
["Orage totémique"] = {
114562,
},
["Tank Target Summon Trigger"] = {
114563,
},
["Tank Target Summon"] = {
114564,
},
["Canon de la grosse Bessa"] = {
114565,
114568,
},
["Ligne de mire d'engin de guerre"] = {
114570,
},
["Pest Problems: Training Complete"] = {
114575,
},
["Lancer de melon"] = {
114576,
114593,
294510,
368425,
},
["Invocation de melon"] = {
114577,
},
["Parchemin en flammes"] = {
114580,
127401,
127403,
},
["Teleport to Scenario Start"] = {
114583,
},
["Coin poussiéreux"] = {
114584,
},
["Poison de Yoon"] = {
114586,
},
["Cerf-volant de Fung"] = {
114587,
},
["Lightning Channel [BACKUP]"] = {
114588,
},
["Utiliser le melon"] = {
114590,
},
["Gauntlet Spell"] = {
114595,
},
["Clear Gauntlet Spell"] = {
114596,
},
["Stridulation sha"] = {
114599,
122527,
},
["Offrande de maître Shang Xi"] = {
114600,
},
["Final Event Aura"] = {
114606,
},
["Cancel Final Event Aura"] = {
114607,
},
["Aller au premier cairn"] = {
114609,
},
["La flamme du maître"] = {
114610,
},
["Création de la flamme du maître"] = {
114611,
},
["Encens de jasmin"] = {
114612,
},
["The Master's Flame, Cosmetic"] = {
114613,
},
["Encens de sauge-argent"] = {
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
["Créer le paiement de Lolo Lio"] = {
114628,
},
["Money Matters: Threatening Stance"] = {
114630,
},
["Farmhand Freedom: Summon Yaungol Overseer"] = {
114631,
},
["Encens guérisseur"] = {
114632,
167281,
167282,
410250,
},
["Enrager l'encens"] = {
114633,
},
["Sha Can Awe: Summon Anduin Guardian"] = {
114640,
132342,
},
["Aura d’espoir"] = {
114644,
1289629,
},
["Regard hanteur"] = {
114646,
114650,
},
["Remède de la forêt"] = {
114648,
},
["Recevoir le remède de la forêt"] = {
114649,
},
["Accès d'espoir"] = {
114651,
},
["Poule perdue"] = {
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
["Yack capturé"] = {
114661,
},
["Élixir revigorant de Blanche"] = {
114663,
121951,
122076,
},
["Round 'Em Up: Area Trigger Dummy"] = {
114665,
},
["Livraison de la poule perdue"] = {
114667,
},
["Ramasser le poulet"] = {
114668,
},
["Tremper le coq entreprenant"] = {
114669,
},
["Coq entreprenant"] = {
114670,
},
["Donner un coup de pied au poulet sauvage"] = {
114671,
},
["Poulet des prairies sauvages"] = {
114672,
},
["Saut de poulet"] = {
114673,
},
["Totem d'orage (passif)"] = {
114674,
},
["Dénoncer la marmotte déguisée"] = {
114676,
},
["Marmotte déguisée"] = {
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
["Bombe d’acide"] = {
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
["Invocation d’un fauteur de troubles feuilledambre"] = {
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
["Cuisse de faucon des plaines grillée"] = {
114714,
},
["Gnôle pomme-fruits rouges"] = {
114715,
},
["Amélioration de la puissance d’attaque"] = {
114716,
},
["Amélioration de la puissance des sorts"] = {
114717,
},
["Amélioration de hâte"] = {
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
["Explosion de baril de naphte"] = {
114737,
114890,
123767,
},
["Disable Gift Dailies"] = {
114741,
},
["Retour de bière"] = {
114742,
},
["S’emparer de la flamme du maître"] = {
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
["Potion de soins de maître"] = {
114752,
},
["Huile désacralisée"] = {
114761,
127562,
127563,
},
["Transmutation : Cœur du fleuve"] = {
114766,
},
["Transmutation : jade sauvage"] = {
114767,
},
["Potion de mana de maître"] = {
114775,
},
["Transmutation : onyx vermillon"] = {
114776,
},
["Transmutation : améthyste impériale"] = {
114777,
},
["Transmutation : Rayon de soleil"] = {
114778,
},
["Potion de chance"] = {
114779,
135855,
},
["Transmutation : acier vivant"] = {
114780,
},
["Transmutation primordiale : diamant"] = {
114781,
},
["Transmutation : barre de trillium"] = {
114783,
},
["Transmutation : rubis primordial"] = {
114784,
},
["Invocation de Kosto"] = {
114788,
},
["Rossignol chantant"] = {
114789,
},
["Larmes de crocodile"] = {
114791,
},
["Hozen pleurnichard"] = {
114792,
},
["Griffure pandarène"] = {
114796,
},
["Potion d’acide polyformique"] = {
114800,
124293,
124294,
124295,
124934,
},
["Coup de pied du trapéziste"] = {
114805,
},
["Poings flamboyants"] = {
114807,
114808,
452134,
452136,
},
["Gerbe de bulles"] = {
114811,
},
["Explosion d’acide polyformique"] = {
114821,
},
["Shen-zin Su's Turtle Head Emerged"] = {
114825,
},
["Sérénade du rossignol"] = {
114826,
},
["Suicide dans la poussière"] = {
114827,
},
["Cancel Uniform"] = {
114839,
},
["Round 'Em Up: Flavor Yak Rope Channel"] = {
114840,
255536,
},
["Appel désespéré"] = {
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
["Potion de force brute"] = {
114874,
120125,
},
["Baril de carburant"] = {
114875,
},
["Archery Target Dummy Ride Vehicle"] = {
114878,
},
["Déchirure d'aigle"] = {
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
["Totem rempart de pierre (passif)"] = {
114889,
},
["See Shen-zin Su's Turtle Head Look Left"] = {
114892,
},
["Rempart de pierre"] = {
114893,
164597,
166584,
169732,
395871,
462844,
},
["Charmer Daggin"] = {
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
["Course"] = {
114907,
149669,
265531,
286032,
286061,
286062,
377560,
381533,
381539,
381540,
401166,
403199,
405111,
405223,
406264,
406490,
407007,
407012,
407016,
409880,
413676,
414424,
414534,
414881,
414882,
415042,
415043,
415232,
417342,
417349,
418283,
420350,
420353,
426043,
426044,
439335,
466411,
471634,
471914,
473873,
1254165,
1254166,
1254167,
1285129,
1285569,
1285727,
},
["Vitesse du tigre"] = {
114909,
},
["Chow Farmstead: Area Trigger Farmer Chow Talk Controller Aura"] = {
114912,
},
["On casse des trucs"] = {
114914,
},
["Tempête du Néant"] = {
114923,
114954,
114956,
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
["Serpent's Spine Post Apacolypse"] = {
114926,
},
["Purge de foudre"] = {
114927,
},
["Cosmetic Earthquake (10s)"] = {
114928,
},
["Breuvage ballonnant"] = {
114929,
},
["Breuvage pétillant"] = {
114931,
140393,
},
["Breuvage levuré"] = {
114932,
},
["Breuvage mousseux"] = {
114933,
119418,
},
["Breuvage effervescent"] = {
114934,
},
["Résolution de la Toile de jute"] = {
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
["Marée de soins"] = {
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
270495,
270496,
},
["Freeze Anim (Ready 2H)"] = {
114946,
},
["Freeze Anim (Ready 2HL)"] = {
114947,
},
["Pile de cadavres"] = {
114951,
},
["Allumer l'encens"] = {
114957,
},
["Freeze Anim (Combat Wound)"] = {
114958,
},
["Freeze Anim (Stun)"] = {
114959,
},
["Encens : toile de jute brûlée"] = {
114960,
114961,
},
["Player Farm - Tutorial Quest - Getting the Seeds"] = {
114968,
},
["Animé"] = {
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
["Grands vents"] = {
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
["Courroux naturel"] = {
114997,
},
["Allumer à la torche"] = {
114998,
},
["Invocation de haine palpitante"] = {
115002,
},
["Debuff Spam Test"] = {
115005,
},
["Rage hozen"] = {
115006,
},
["Torpille de chi"] = {
115008,
118600,
118601,
119085,
119539,
},
["Concentration d’énergie"] = {
115009,
115433,
},
["Poigne de la haine"] = {
115010,
},
["Ramasser un ballot de porteur"] = {
115011,
},
["Packer Interact"] = {
115012,
},
["Frappe des marais"] = {
115013,
},
["Spores mortelles"] = {
115016,
116612,
},
["Gaz des marais"] = {
115017,
116560,
135494,
135495,
135496,
},
["Toucher électrique"] = {
115020,
115021,
1236132,
1236161,
1236277,
1241242,
},
["Chevaucher Raigonn"] = {
115022,
115023,
115085,
},
["Œuf de grue en parfait état"] = {
115027,
},
["Ponction de naphte"] = {
115029,
117812,
117814,
},
["Jet de boue"] = {
115030,
},
["Forme de monture"] = {
115034,
210053,
},
["Voyage mystique aux plantes de Ling Ting"] = {
115037,
},
["Golden Verming Caught"] = {
115038,
},
["Briser la terre"] = {
115039,
122142,
122143,
122144,
122145,
122146,
141913,
141916,
149945,
149956,
149963,
150292,
150294,
150295,
150296,
150322,
150323,
150324,
150325,
150344,
268078,
268079,
268216,
268218,
268219,
272758,
272759,
},
["Frappe hozen"] = {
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
["Agapes"] = {
115054,
115056,
126924,
126925,
134554,
134555,
},
["Explosif"] = {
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
["La bière détone"] = {
115058,
115075,
},
["Player Farm - Tutorial Summon Ripe Cabbage"] = {
115061,
},
["Récolte d’un chou vert Do-P"] = {
115063,
},
["Chant du prophète de la boue"] = {
115065,
},
["Player Farm - Tutorial Crop Loot - Tutorial Cabbage"] = {
115067,
},
["Bouillie instantanée"] = {
115068,
},
["Report"] = {
115069,
124255,
322522,
324393,
},
["A Zandalari Troll?: Ribbon of Souls Fountain"] = {
115071,
},
["Extraction du mal"] = {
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
["Courage ardent"] = {
115079,
},
["Griffe féroce"] = {
115083,
},
["Mount Speed Mod: 40% Ground Speed"] = {
115084,
},
["Poison furieux"] = {
115087,
},
["Sparkles Visual"] = {
115088,
},
["Player Farm - Criteria Debug - 00 All Untilled Soil"] = {
115089,
},
["Coup apeuré"] = {
115093,
},
["Invocation de manifestation de la Peur"] = {
115094,
},
["Siphonner l'eau"] = {
115097,
124667,
},
["Onde de chi"] = {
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
["Invocation de guide expérimenté"] = {
115115,
},
["Résurrection de croisé déchu"] = {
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
["Invocation d’esprits surpuissants"] = {
115147,
},
["Summon Spirits Visual Periodic"] = {
115149,
},
["Summon Spirits Effect"] = {
115150,
154272,
},
["Brume de rénovation"] = {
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
["Danse de l’eau"] = {
115152,
115153,
},
["Gel du mal"] = {
115155,
},
["Esprit surpuissant"] = {
115157,
},
["Tournoiement tranchant"] = {
115160,
115161,
150438,
150442,
},
["Permanent Feign Death (Drowned Anim Kit + Stun)"] = {
115162,
},
["See Momo at Serpent's Spine"] = {
115171,
},
["Brume apaisante"] = {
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
["Méditation zen"] = {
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
["Brume vertigineuse"] = {
115180,
116330,
118022,
},
["Barrage de griffes"] = {
115183,
},
["Sphère de peur (passif)"] = {
115187,
},
["Sphère de peur"] = {
115188,
},
["Choc toxique"] = {
115195,
},
["Force Cast See Momo"] = {
115200,
},
["Rayon de rituel d'idole simienne"] = {
115201,
115572,
115699,
},
["Boisson fortifiante"] = {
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
["Sacrifice de chaman hozen"] = {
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
["Sphères de peur"] = {
115211,
},
["Taille-tendon"] = {
115217,
},
["Hydrolance Precast"] = {
115220,
},
["Invocation de réfugié"] = {
115221,
115223,
115230,
115267,
115285,
},
["Désorienté"] = {
115226,
167831,
207342,
229600,
242085,
256050,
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
["Bouclier de l’ombre"] = {
115234,
264993,
446726,
},
["Monkey Idol Impact"] = {
115235,
},
["Possession de zombie"] = {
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
["Corruption d’un kunchong"] = {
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
388314,
},
["Ponte d'un œuf"] = {
115254,
},
["Transformation de Possession de zombie"] = {
115258,
},
["Ponte d'œufs"] = {
115259,
},
["Monkey Idol: Summon Hozen 002"] = {
115260,
},
["Monkey Idol: Summon Hozen 003"] = {
115261,
},
["Manger les petits"] = {
115263,
115280,
},
["Spear Fish - Miss"] = {
115264,
},
["Caravan Cart Start Trigger"] = {
115265,
},
["Coffre des âmes oubliées"] = {
115272,
},
["Brûler la magie"] = {
115276,
173512,
},
["Barils de chariot à bœufs"] = {
115283,
},
["Élixir énergisant"] = {
115288,
},
["Trombe d’esprit"] = {
115289,
115290,
115291,
},
["Tourbillons"] = {
115292,
},
["Emerge From Snow - Kun Lai"] = {
115293,
},
["Thé de mana"] = {
115294,
115867,
115869,
173330,
197908,
459636,
},
["Garde"] = {
115295,
128849,
171452,
173343,
263060,
263063,
272880,
385212,
395111,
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
["Expulser l’âme"] = {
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
["Infusion peau-de-fer"] = {
115308,
322119,
},
["Ame expulsée"] = {
115309,
},
["Regain"] = {
115310,
297850,
356722,
466806,
},
["Invocation d’une statue du Serpent de jade"] = {
115313,
395487,
},
["Invocation d’une statue du Buffle noir"] = {
115315,
163178,
},
["Despawn All Passengers"] = {
115318,
},
["Etoile de lancer"] = {
115319,
},
["Etoiles de lancer"] = {
115320,
125512,
},
["Player Farm - Tutorial Area Aura"] = {
115322,
},
["Gifle de la queue"] = {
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
["Invocation de Ji"] = {
115335,
115336,
115494,
117597,
118500,
120749,
},
["Invocation de Jojo"] = {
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
["Planter des choux verts Do-P"] = {
115347,
},
["Move Speed Decrease"] = {
115348,
115349,
},
["Concentration de la colère"] = {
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
["Griffe farouche"] = {
115355,
385824,
},
["Frappevent"] = {
115356,
115357,
1223950,
},
["Malice"] = {
115358,
121580,
154439,
154440,
154442,
154922,
225761,
226447,
342377,
1304551,
1304552,
1304553,
1304554,
1304830,
},
["Invocation d'assassin mogu"] = {
115359,
115384,
},
["Frappevent (main gauche)"] = {
115360,
},
["In Tents Channeling: Shield Generator"] = {
115367,
},
["Harponner le poisson"] = {
115369,
},
["Suicide silencieux"] = {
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
["Coup de bec"] = {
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
["Carpe véloce morte"] = {
115389,
},
["Player Farm - Criteria Debug - All Tutorial Parched"] = {
115390,
},
["Player Farm - Criteria Debug - All Tutorial Growing"] = {
115391,
},
["Embrasement de mana"] = {
115394,
218449,
},
["Invocation de maraudeur mogu"] = {
115395,
},
["Breuvage du Buffle noir"] = {
115399,
},
["Invocation d'implorateur de mort mogu"] = {
115400,
},
["Fournitures du chariot de Ji Lu"] = {
115402,
},
["Frappe de l’esprit de jade"] = {
115405,
},
["Cancel Necrotic Pact"] = {
115406,
},
["Rideau d'ombre"] = {
115407,
},
["Shadow Curtain Stalker Cosmetic"] = {
115409,
},
["Malédiction shan’ze"] = {
115417,
},
["Puissante trombe"] = {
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
["Apparition d’esprit shan'ze"] = {
115423,
115432,
115434,
115439,
},
["Invocation de He Pas de Loup"] = {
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
["Enchaînement sauvage"] = {
115436,
265019,
},
["Poser les explosifs"] = {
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
["Chariot de Ji Lu"] = {
115445,
},
["Détoxification"] = {
115450,
173335,
209192,
218164,
1284133,
},
["Libérer le vieux Proutprout"] = {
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
["Sphère de soins"] = {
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
["Invocation du chariot de Ji Lu"] = {
115468,
},
["Caravane du mont Sans-Repos"] = {
115475,
},
["On y va"] = {
115479,
123733,
154955,
},
["Vaporisateur à insectes de collection"] = {
115481,
},
["Malveillance"] = {
115482,
147209,
147229,
341189,
341194,
350427,
350469,
350961,
350962,
355151,
355166,
356521,
356523,
430014,
442708,
442726,
443371,
446285,
474724,
1290779,
1290991,
1304459,
1309774,
1311537,
1311539,
1311540,
1312662,
},
["Infesté !"] = {
115483,
},
["Player Farm - Summon Infested Green Cabbage"] = {
115484,
},
["Frétillement"] = {
115489,
197111,
203324,
203325,
251240,
251242,
251243,
251244,
444477,
444478,
444484,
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
["Attraper une culture frétillante"] = {
115503,
},
["Start Quest"] = {
115508,
},
["Poings foudroyants"] = {
115509,
455250,
},
["Piège à esprit shan’ze"] = {
115510,
117741,
117743,
},
["Libérer le grumelot"] = {
115512,
},
["Player Farm - Wiggling Demon Ping"] = {
115513,
},
["Invocation des yacks de Ji Lu"] = {
115514,
},
["Poisson-globe épineux mort"] = {
115516,
},
["Bond incapacitant"] = {
115517,
115521,
},
["Player Farm - Summon Voracious Virmen"] = {
115518,
},
["Wiggling Effect"] = {
115520,
},
["Esprit frénétique"] = {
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
["Poisson-globe épineux en fuite"] = {
115527,
},
["Fendoir spirituel"] = {
115530,
},
["Chaîne à pointes"] = {
115531,
115534,
138142,
},
["Attack Me"] = {
115532,
116344,
116418,
116458,
136411,
153324,
209879,
},
["Cosmetic - Ball & Chain"] = {
115533,
},
["Invocation d'embusqué mogu"] = {
115538,
},
["Pandaren Prisoners: Interaction Spell"] = {
115540,
},
["Yaks Get Moving"] = {
115541,
},
["Frappes déséquilibrantes"] = {
115545,
},
["Persiflage"] = {
115546,
116189,
118635,
173338,
196727,
202517,
204181,
209892,
},
["Baril d'explosifs"] = {
115550,
},
["Barrels of Fun: Wear Barrel Visual"] = {
115553,
},
["Rage de quilen"] = {
115561,
},
["Coup de pied au singe"] = {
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
["Invocation d'éclaireur pandashan"] = {
115577,
},
["L’éclat de l’acier"] = {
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
["Lancer d'ami"] = {
115587,
},
["Player Farm - Summon Alluring Cabbage"] = {
115589,
},
["Invocation de colosse mantide"] = {
115590,
},
["Protéger une culture appétissante"] = {
115591,
},
["Dans la bête"] = {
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
["Frapper le mogu au visage"] = {
115600,
},
["Invocation de combattant hozen"] = {
115601,
},
["The Savior of Stoneplow: Bug Death"] = {
115603,
},
["Mam’zelle Fanny"] = {
115605,
},
["The Savior of Stoneplow: Eye Injury"] = {
115608,
},
["Invocation des autres Mégapez"] = {
115609,
},
["Auntie Stormstout Cosmetic"] = {
115618,
},
["Traquenard de Raz-de-Brume"] = {
115619,
115620,
},
["Eaux sollicitantes"] = {
115622,
},
["Foulure"] = {
115623,
},
["Jin'yu Corpse Cosmetic"] = {
115624,
},
["Défenses affaiblies"] = {
115630,
159709,
167179,
418755,
},
["Maîtrise : Frappes combo"] = {
115636,
},
["Unstable Energy Cosmetic"] = {
115637,
},
["Salivation"] = {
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
["Dents en lames de rasoir"] = {
115656,
115657,
126922,
170373,
},
["Signe de la main"] = {
115658,
146570,
146575,
146664,
148944,
},
["Barrels of Fun: Explosion Check"] = {
115659,
},
["Un petit coup d'épice"] = {
115660,
},
["Éclats de Pierre-Verte"] = {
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
["Foire d’empoigne"] = {
115674,
},
["Conviction infinie"] = {
115675,
},
["Frappe audacieuse"] = {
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
["Coup de poing du dragon"] = {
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
["Emballage d'un ballot de porteur"] = {
115711,
},
["En radeau"] = {
115716,
115841,
116032,
},
["Rafting Visual, Basic"] = {
115720,
},
["Larmes mogu"] = {
115724,
},
["Player Farm - Summon Plump Green Cabbage"] = {
115726,
},
["Inversion de Poings fulgurants"] = {
115730,
118302,
},
["Déverrouillage de robinet à bière"] = {
115732,
},
["Poing étourdissant"] = {
115734,
},
["Invocation de porteur sans ballot"] = {
115737,
},
["Esprit de la Lance"] = {
115740,
},
["Esprit du Bouclier"] = {
115741,
},
["Esprit du Bâton"] = {
115742,
},
["Esprit du Poing"] = {
115743,
},
["Baston ivre"] = {
115744,
},
["Pierre solide"] = {
115745,
416233,
},
["Gangréclair"] = {
115746,
131390,
173506,
211769,
235950,
1242355,
},
["Trébucher"] = {
115747,
215655,
},
["Danse de lames"] = {
115748,
},
["Packless Packer Check"] = {
115749,
},
["Coup de pied ouragan"] = {
115753,
115754,
},
["Barrage de marchandises"] = {
115759,
115805,
115806,
116066,
},
["Explosion de chi"] = {
115761,
123986,
125817,
126644,
130654,
148135,
148729,
207533,
260535,
261682,
353938,
460485,
460490,
461404,
},
["Chapeau de pirate hozen"] = {
115762,
},
["Embuscade de l’ombre"] = {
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
["Gangrefouet"] = {
115770,
119913,
153234,
174872,
177120,
177121,
188011,
188125,
188505,
188512,
213447,
230403,
240914,
247604,
},
["Forme véritable"] = {
115771,
115791,
115792,
115827,
115828,
115829,
151334,
419661,
},
["Lames dentelées"] = {
115773,
181533,
277073,
294901,
1246225,
},
["Grumelot sans ballot"] = {
115777,
},
["Rafting Visual, Raccoon"] = {
115779,
},
["Déflagration optique"] = {
115781,
119911,
133195,
133198,
133199,
169903,
170918,
173947,
173949,
173954,
174492,
174493,
174494,
174496,
174497,
174498,
211776,
211777,
211778,
219426,
253634,
253640,
253644,
},
["Packless Packer pack ping"] = {
115783,
},
["Packless Packer pack ping aura"] = {
115784,
},
["Création d'arrosoir rouillé"] = {
115785,
},
["Barrels of Fun: Lit Fuse"] = {
115786,
},
["Sherp it Up Credit"] = {
115787,
},
["Entourloupe"] = {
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
["Bouclier impénétrable d'Ordo"] = {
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
["Blessures mortelles"] = {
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
["Barrière d’annulation"] = {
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
["Invocation de bourreau mogu"] = {
115818,
115819,
115820,
115822,
},
["Desséché"] = {
115824,
228105,
251787,
},
["Tempête du courroux"] = {
115831,
115832,
119915,
159033,
159034,
},
["Secourir Yombo"] = {
115835,
},
["Prouesses de la matriarche"] = {
115838,
},
["Invocation de compagnon de Yombo"] = {
115839,
},
["Surcharge de cobalt"] = {
115840,
},
["Surcharge de jade"] = {
115842,
},
["Surcharge de jaspe"] = {
115843,
},
["Surcharge d’améthyste"] = {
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
["Rapidité de corne-d'argent"] = {
115850,
},
["Pétrification de cobalt"] = {
115852,
115861,
115864,
131268,
},
["Courroux de l'étourneau"] = {
115853,
},
["Yombo Yak: General Trigger to Yombo 01"] = {
115854,
},
["Oh hisse !"] = {
115857,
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
["Réanimer"] = {
115870,
155213,
259531,
319149,
},
["Invocation de Kamu"] = {
115872,
},
["Résolution furieuse"] = {
115876,
},
["Totalement pétrifié"] = {
115877,
125091,
210138,
},
["Jeunes araignées voraces"] = {
115878,
115881,
115884,
},
["Tenace"] = {
115894,
148899,
282831,
474456,
},
["Tué avec du feu"] = {
115895,
},
["Tuez-le avec du feu"] = {
115896,
},
["Yak Herd Quest Credit"] = {
115897,
},
["Forcecast Yak Herder Credit"] = {
115898,
},
["Invocation du Tigre blance"] = {
115901,
},
["Fureur du tigre blanc"] = {
115903,
115960,
},
["Capture de chariot"] = {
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
["Sol dégagé"] = {
115906,
},
["Protection du sanctuaire"] = {
115908,
117750,
117751,
},
["Voile d’inversion"] = {
115911,
115958,
115972,
},
["Sagesse des Quatre vents"] = {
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
["Chaîne de Scronch Scronch"] = {
115938,
},
["Enchaînement bestial"] = {
115939,
118455,
118459,
268877,
433984,
433998,
},
["Grondement vicieux"] = {
115949,
},
["Prendre pour proie"] = {
115957,
144285,
144286,
178503,
},
["Piétiner le sol occupé"] = {
115961,
},
["Player Farm - Summon Squatting Virmen"] = {
115963,
},
["Mojo costaud"] = {
115964,
},
["Protection des petits"] = {
115965,
115968,
240369,
240370,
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
["Protégé"] = {
115971,
132103,
133249,
221484,
229584,
262305,
280072,
298013,
363582,
368860,
},
["Griffes de chaton"] = {
115973,
},
["Player Farm - Summon Smothered Cabbage"] = {
115975,
},
["Courroux du Serpent de jade"] = {
115976,
115988,
},
["Luxuriant"] = {
115977,
429009,
},
["Étreinte spirituelle"] = {
115982,
116158,
118421,
},
["Player Farm - Summon Encroaching Weed"] = {
115985,
},
["Éclair de jade"] = {
115986,
116017,
117406,
120869,
126612,
1262334,
},
["Player Farm - Reverse Cast Summon Encroaching Weed"] = {
115987,
},
["Rugissement fracassant"] = {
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
1253799,
1253982,
},
["Player Farm - Smothered Crop Complete"] = {
115991,
},
["Encroaching Weed Pulled"] = {
115992,
},
["Poupées vaudou"] = {
115999,
116000,
},
["Porte de carottes"] = {
116005,
},
["Pétrification de jade"] = {
116006,
116008,
116009,
131269,
},
["Poing de tonnerre"] = {
116007,
238131,
242387,
242390,
392985,
393565,
393566,
},
["Poison jadelueur"] = {
116010,
},
["Rage de poing de tonnerre"] = {
116013,
},
["Épicentre"] = {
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
["Fièvre des marais"] = {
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
["Berceuse"] = {
116034,
},
["Rafting Visual, Bombs & Fishing Barrel"] = {
116035,
},
["Pétrification de jaspe"] = {
116036,
116038,
116044,
131270,
},
["Player Farm - Summon Wild Green Cabbage"] = {
116037,
},
["Pétrification d’améthyste"] = {
116057,
116060,
116063,
131255,
},
["Flammes gormali"] = {
116070,
116071,
},
["Big Monkey Idol Impact"] = {
116072,
},
["Frime"] = {
116073,
},
["Regard cuisant du singe en colère !"] = {
116076,
},
["Invocation de Rokko"] = {
116083,
},
["Heurt végétal"] = {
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
["Encens de yack"] = {
116088,
},
["Invocation de Buffle noir"] = {
116090,
142712,
},
["Force du Buffle noir"] = {
116091,
116096,
443110,
443112,
443113,
443127,
},
["Au-delà"] = {
116092,
117032,
},
["Yak Incense (lit)"] = {
116093,
},
["Handicap"] = {
116095,
116706,
203543,
292785,
343731,
},
["Charge du buffle"] = {
116098,
116099,
147385,
147386,
196728,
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
["Dynamite gobeline pour la pêche"] = {
116111,
},
["The Hozen King: Summon Chomp Chomp"] = {
116112,
},
["Goblin Fishing Bomb Impact"] = {
116113,
},
["Occupé"] = {
116114,
263998,
273302,
276034,
286945,
286975,
309515,
1282608,
},
["The Hozen King: Chomp Chomp Credit"] = {
116115,
},
["Player Farm - Summon Runty Green Cabbage"] = {
116116,
},
["Nabot"] = {
116117,
},
["Runty Crop Jump Proc Trigger"] = {
116118,
},
["Attraper une culture rabougrie"] = {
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
["Rage sanglante"] = {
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
["Coincés : Invocation de Sya Zhong"] = {
116151,
},
["Houndmaster Base Vehicle Record"] = {
116152,
},
["Pouvoir céleste"] = {
116153,
},
["Poings fulgurants"] = {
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
["Poison lumineux"] = {
116160,
},
["Trépassé"] = {
116161,
116260,
},
["Runty Visual: Cabbage"] = {
116165,
},
["Trépasser"] = {
116166,
116195,
216094,
216108,
},
["Small Dust Puff"] = {
116169,
},
["Dog Reposition 1"] = {
116171,
},
["Invocation de totem des esprits"] = {
116173,
116174,
116964,
},
["Mousse"] = {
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
["Brume toxique"] = {
116192,
116193,
116194,
117777,
117778,
144089,
300665,
300670,
300675,
},
["Cobalt vivant"] = {
116199,
},
["Summon Child 3"] = {
116201,
163604,
},
["Player Farm - Summon Tangled Green Cabbage"] = {
116215,
},
["Brume asphyxiante"] = {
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
["Enchaînement de chien"] = {
116222,
},
["Éclats de jade"] = {
116223,
},
["Mastication"] = {
116224,
357938,
},
["Lancer de butin"] = {
116226,
117995,
},
["Fil vital ténu"] = {
116227,
121475,
},
["Dog Reposition 2"] = {
116229,
},
["Enchevêtré"] = {
116233,
203321,
263196,
265277,
},
["Bassin d’améthyste"] = {
116235,
130774,
132301,
},
["Rayon de mauvaise herbe enchevêtrée"] = {
116236,
203320,
},
["Despawn Summons"] = {
116237,
118263,
230899,
230978,
239634,
358286,
},
["Arrachage de mauvaises herbes enchevêtrées"] = {
116242,
203318,
},
["Reverse Cast Tanglevine Beam"] = {
116243,
},
["Tangled Crop Complete"] = {
116248,
},
["Ailes de l'espoir"] = {
116252,
116253,
116254,
},
["Pointe de haine"] = {
116255,
116256,
},
["Poison d’émeraude"] = {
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
["Sectionner l’âme"] = {
116274,
116275,
116276,
131673,
131675,
131677,
154803,
189533,
190485,
198703,
},
["Explosion de mine de cobalt"] = {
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
["Angoisse"] = {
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
1250739,
1265650,
},
["Flag Control Visual"] = {
116296,
},
["Hopling Despawner"] = {
116299,
},
["Jade vivant"] = {
116301,
},
["Jaspe vivant"] = {
116304,
},
["Invocation de Leven Lame de l'Aube"] = {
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
["Améthyste vivante"] = {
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
["Mort-sure fiévreuse"] = {
116343,
},
["Player Farm - Plots 9-12"] = {
116347,
},
["Dying"] = {
116348,
},
["Prendre la lance"] = {
116350,
116353,
},
["Semer des graines de chou vert"] = {
116356,
},
["Charrue de maître"] = {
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
["Force de l’esprit"] = {
116363,
},
["Vélocité des Arcanes"] = {
116364,
116365,
116939,
},
["Boss Emote - PH"] = {
116368,
},
["Invocation d’une carpe famélique"] = {
116369,
},
["Monkey Idol: Statue 5 Destroyed"] = {
116370,
},
["Pêche à la hozen"] = {
116371,
119734,
},
["Porte un poisson"] = {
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
["Pêche de Huck"] = {
116408,
},
["Tirer"] = {
116413,
313684,
324361,
324363,
394034,
423199,
464746,
468294,
468295,
1258010,
1270894,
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
["Médaillon de criquet chantant"] = {
116431,
116432,
117642,
117652,
},
["Médaillon de vipère du bosquet"] = {
116435,
116436,
117643,
117653,
},
["Médaillon de vipère corail"] = {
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
["Médaillon de Blonde de Feu"] = {
116448,
116449,
117645,
117655,
},
["Idole d’ambraile"] = {
116450,
116451,
117646,
117656,
},
["Emblème perlesoie"] = {
116452,
116453,
117647,
117657,
},
["Emblème de trotteur du miroir"] = {
116454,
116455,
117648,
117658,
},
["Emblème de Patte Verte"] = {
116456,
116457,
},
["Pousses de vie"] = {
116460,
116461,
117650,
117660,
},
["Idole de jade brumeux"] = {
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
["Totem de singe en colère"] = {
116470,
},
["Yeux de l’idole"] = {
116472,
121892,
122390,
},
["Invocation de gardien de yacks grumelot"] = {
116473,
},
["Piège à pointes rivelame"] = {
116474,
},
["Completed Trial"] = {
116477,
},
["Invocation de chariots"] = {
116478,
116479,
},
["Fabrication de véhicule"] = {
116480,
},
["Explosion du panier"] = {
116482,
},
["La banane d’or"] = {
116483,
116484,
116485,
},
["Ride Player"] = {
116489,
},
["Essence mystérieuse"] = {
116497,
},
["Éclat éthérien"] = {
116498,
},
["Cristal sha"] = {
116499,
},
["Déranger un piège rivelame"] = {
116500,
},
["Abandonner l'épreuve"] = {
116502,
},
["Largage de bombes"] = {
116503,
179725,
179732,
},
["Sauver sa peau"] = {
116504,
116506,
},
["Dalles énergisées"] = {
116505,
116507,
116509,
116541,
116542,
116561,
116579,
},
["Abattre un grumelot"] = {
116511,
},
["Invocation de Zhi"] = {
116517,
},
["Zhi the Harmonious Aura"] = {
116519,
},
["Summon Golden Lotus Warrior"] = {
116520,
116521,
},
["Lancer de radeau"] = {
116528,
},
["Désactivation"] = {
116529,
137622,
163144,
163163,
163346,
200763,
200774,
243086,
263780,
314180,
332145,
332183,
345358,
345360,
345362,
362310,
374872,
407415,
439889,
1230535,
1249674,
1277830,
1286388,
1291481,
},
["Bière de Koubeyak"] = {
116532,
},
["Frapper le requin"] = {
116533,
},
["Demi-armure"] = {
116537,
},
["Armure complète"] = {
116540,
},
["Visual: Punch Shark"] = {
116544,
},
["Explosifs trolls"] = {
116545,
},
["Canalisation d’énergie"] = {
116546,
116598,
116604,
116661,
116663,
132265,
301476,
301478,
301749,
301752,
337724,
1293867,
1303967,
},
["Clear the Battlements: Spearthrower Spear Cosmetic"] = {
116547,
},
["Mur de la phalange"] = {
116549,
135339,
},
["Choc dynamisant"] = {
116550,
116556,
},
["Move Slide"] = {
116552,
},
["Tir antiaérien"] = {
116553,
184420,
184427,
186304,
252107,
},
["Canon antiaérien"] = {
116554,
116555,
146488,
147514,
148524,
276150,
276151,
276248,
451006,
451781,
},
["Désactiver le conduit énergétique"] = {
116558,
},
["Abandon Vehicle"] = {
116559,
159424,
161563,
165117,
182693,
},
["Invocation de bombe trolle"] = {
116564,
},
["Lightning Spear"] = {
116570,
116614,
116625,
},
["Bénédiction du trotteur des eaux"] = {
116571,
},
["Armes de foudre"] = {
116580,
},
["Etincelle braisière"] = {
116583,
116586,
116587,
116717,
116784,
116924,
},
["Old Poot Poot Aura"] = {
116585,
},
["Cosmetic - Hiding Grummle Hat"] = {
116588,
},
["Chevaucher Vieux Proutprout"] = {
116589,
},
["Brume de chroniqueur"] = {
116590,
},
["Old Poot Poot Aura Ping"] = {
116597,
},
["Riposter"] = {
116599,
},
["Prompt à la riposte"] = {
116600,
},
["Timer Aura to Teleport"] = {
116601,
117755,
},
["Timer Aura to Update"] = {
116603,
},
["Ruée trolle"] = {
116606,
116607,
116608,
120942,
},
["Escalade montagnarde"] = {
116609,
},
["See Lorewalker Mist"] = {
116611,
},
["Swirling Mists Visual"] = {
116613,
},
["Croc Tale: Summon Actor A"] = {
116618,
},
["Croc Tale: Summon Actor B"] = {
116619,
},
["Great Wall Boss 3 Big Add Spawn Periodic Effect"] = {
116620,
},
["Great Wall Boss 3 Big Add Spawn Periodic Trigger"] = {
116621,
},
["Croc Tale: Summon Actor C"] = {
116622,
},
["Croc Tale: Transform to Crocolisk"] = {
116623,
},
["Cercle de jade"] = {
116624,
116632,
},
["Croc Tale: Transform to Fish"] = {
116626,
},
["Croc Tale: Transform to Shark"] = {
116627,
},
["Croc Tale: Transform to Hozen"] = {
116628,
},
["Croc Tale: Transform to Pandaren"] = {
116629,
},
["Croc Tale: Summon Controller"] = {
116630,
},
["Enseignements du monastère"] = {
116645,
202090,
},
["Shark Ride Grip Aura"] = {
116668,
},
["S'accrocher"] = {
116671,
},
["Ruade de requin"] = {
116672,
},
["Énergie de la création"] = {
116673,
116805,
117734,
117735,
117766,
127758,
176794,
177478,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
