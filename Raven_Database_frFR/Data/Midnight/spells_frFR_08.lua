local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "frFR" then return end

local spells = {
["Cancel All Targeting Auras"] = {
166299,
},
["Aile luisante"] = {
166300,
},
["Tuer le temps"] = {
166302,
},
["Tranchant reluisant"] = {
166303,
166311,
166312,
166327,
166332,
166344,
166345,
},
["Ecto Breath Summon"] = {
166307,
},
["Crachat d’ectoplasme"] = {
166308,
166309,
},
["Rôdeur du Vide"] = {
166310,
408063,
},
["Talents déverrouillés"] = {
166315,
},
["Morph Powerup: Fork (garrison)"] = {
166316,
},
["Powerup Visual - Fork - (garrison), Track Stage, moving"] = {
166318,
},
["Under Portal Credit"] = {
166319,
},
["Projectile du Broyeur-d’âmes"] = {
166320,
166321,
},
["Apprendre la spécialisation de fief : Casseur de cailloux"] = {
166323,
},
["Etat du Broyeur-d’âmes"] = {
166325,
},
["[INTERNAL] - Destroy Toxin Barrel"] = {
166326,
},
["Apparition de vagues"] = {
166333,
},
["Free Gul'dan Credit"] = {
166334,
},
["Trigger Cho'gall"] = {
166337,
},
["Zone de tonnerre"] = {
166340,
166341,
166346,
},
["Set Off Mana Bombs Credit"] = {
166343,
},
["Morsure sanguinaire"] = {
166347,
166348,
330443,
330445,
},
["Garrison - Attack - Make Sergeant Ignore Combat"] = {
166349,
},
["Partir en éclaireur"] = {
166350,
},
["Garrison - Attack - Force Cast Make Sergeant Ignore Combat"] = {
166351,
},
["Voleur d’âme"] = {
166353,
196234,
196236,
},
["Emprunt de ressources"] = {
166355,
},
["Bâton magique cristal-de-feu"] = {
166356,
},
["Sang d’ogre"] = {
166357,
},
["Quest Credit - Start Ritual [INTERNAL ONLY]"] = {
166358,
},
["Bâton de guerre à la lame gravée"] = {
166359,
},
["Quest Credit - Finish Ritual [INTERNAL ONLY]"] = {
166360,
},
["Goren Burrow Visual"] = {
166362,
},
["Tome d’ombre"] = {
166363,
},
["Summon Khaano At Dead Heart"] = {
166365,
173161,
175849,
},
["Cristal d’arme"] = {
166366,
},
["Cristal d’arme supérieur"] = {
166367,
},
["Fournitures de Tristerail"] = {
166368,
166370,
},
["Summon Khaano to Finale"] = {
166383,
171553,
},
["Phase Transition Pet Saver"] = {
166384,
},
["Pillage de ruche"] = {
166386,
},
["Haut fait de réplication"] = {
166391,
},
["Free Cho'gall Credit"] = {
166392,
},
["Free Teron'gor Credit"] = {
166393,
},
["Enterrer les morts"] = {
166394,
},
["Wave Event: Summon Reshad"] = {
166395,
},
["Attaque arcanique éclair"] = {
166397,
166398,
166399,
166404,
197797,
200248,
219536,
235833,
236704,
241069,
1219700,
},
["Détonation de flammes"] = {
166400,
},
["Dark Portal: Power Spires S"] = {
166402,
},
["Radiance brûlante"] = {
166403,
166405,
1277557,
},
["Force Item: The Saga of Terokk"] = {
166406,
},
["Dark Portal: Cho'gall's Freedom"] = {
166407,
},
["Dark Portal: Teron'gor's Freedom"] = {
166408,
},
["Conversation d’intro de Cho’gall"] = {
166415,
},
["Conversation de Khadgar"] = {
166416,
},
["Grommash Conversation"] = {
166417,
},
["Surpuissance fortifiée"] = {
166418,
},
["Rune"] = {
166419,
174039,
224349,
261392,
292418,
350401,
350402,
350403,
350404,
},
["Frappe toxique"] = {
166421,
166428,
175465,
282069,
284737,
},
["BIC Dummy Effect 1"] = {
166423,
},
["Sound -  Loose File Test zZ-TEST ONLY-Zz"] = {
166424,
},
["Rune de fortification active"] = {
166429,
},
["Cristal gravé"] = {
166430,
},
["Publicité (Horde)"] = {
166431,
},
["Cristal volatil"] = {
166432,
},
["Debug - Garrison - Push Need , Fras' Need"] = {
166433,
},
["Lance distordue"] = {
166436,
166440,
},
["Cancel No NPC Damage Below 45-90%"] = {
166438,
166439,
},
["Croisé déchu"] = {
166441,
333117,
},
["Relique d’annulation"] = {
166444,
},
["Flèche affaiblissante"] = {
166449,
},
["Invocation de taxi de Mère Corbeau - Maître"] = {
166450,
},
["Gul'dan's Souls Visual"] = {
166453,
},
["Summon Faerie Dragon Flight to Outpost"] = {
166454,
},
["Secret de Syth : Invocation de Reshad"] = {
166455,
},
["Orage de doute"] = {
166456,
166458,
},
["Weapontrail - Warrior - Fury"] = {
166457,
},
["Configuration"] = {
166459,
166470,
},
["Floraison de Malice"] = {
166461,
166462,
},
["Projection corrompue"] = {
166463,
},
["Evolution parasitaire : Feu"] = {
166467,
},
["Evolution parasitaire : Givre"] = {
166468,
},
["Evolution parasitaire : Arcanes"] = {
166469,
},
["Retour au camp des corborateurs"] = {
166471,
},
["Invocation d’anima haineuse"] = {
166472,
},
["Chrysalide mentale"] = {
166474,
},
["Affinité avec le feu"] = {
166475,
},
["Affinité avec le givre"] = {
166476,
},
["Tourment déchaîné"] = {
166478,
183788,
183804,
183806,
185008,
344913,
344914,
},
["Tombeau de glace d’Ug’lok"] = {
166480,
178346,
},
["Rune d’annulation renforcée"] = {
166482,
},
["Remise de monnaie 02 de l’Alliance 5X"] = {
166483,
},
["Chasseurs d’écho : Invocation de Reshad"] = {
166486,
},
["Présence terrifiante"] = {
166495,
166496,
307282,
307284,
307588,
307613,
307615,
313273,
399061,
},
["Gangraura"] = {
166497,
231284,
},
["Garrison Ability Override"] = {
166498,
166499,
166500,
166502,
168474,
168478,
170098,
170109,
171333,
171334,
},
["Flag Tracking Quest - Enavra Varandi"] = {
166501,
},
["Cosmetic Ogre Sword"] = {
166506,
},
["À la carrière !"] = {
166511,
169259,
},
["Au stade !"] = {
166512,
169258,
},
["Présenter l’offrande de paix"] = {
166515,
},
["Rassemblement d’ombres : Invocation de Reshad"] = {
166521,
},
["Lianes lacérantes"] = {
166522,
170025,
361589,
},
["Rassemblement d’ombres : Invocation de Percy"] = {
166527,
},
["Terre fissurée"] = {
166530,
166533,
166534,
166535,
169334,
169342,
169343,
172078,
196553,
407015,
407086,
412366,
412370,
412372,
412394,
420476,
420477,
420481,
422583,
1237858,
},
["Croustillons de cafard grillé"] = {
166532,
166684,
},
["Brochettes de rat"] = {
166536,
},
["Chariot (Alliance)"] = {
166537,
},
["Chariot (Horde)"] = {
166538,
},
["Prison gangrenée"] = {
166539,
180415,
180418,
181288,
182994,
183017,
184955,
185153,
185185,
185223,
204605,
204607,
204608,
204631,
226405,
241398,
},
["Côtes de sanglier grillées"] = {
166540,
166687,
},
["Garrison - Push Advert - Narrative - Guard Gather"] = {
166541,
},
["Canon à mitraille"] = {
166543,
166545,
166595,
},
["Rassemblement d’ombres : Invocation d’Iskar"] = {
166548,
},
["Abandonner la bataille des flèches"] = {
166549,
},
["Tirer une carte"] = {
166550,
},
["Rassemblement d’ombres : Invocation de Raastok"] = {
166552,
},
["Rassemblement d’ombres : Invocation de Kura"] = {
166553,
},
["Boucle de cannibalisme"] = {
166556,
},
["Position verrouillée !"] = {
166559,
166561,
293480,
293599,
},
["Leeroy Jenkins avec des épaulières de dévot"] = {
166563,
},
["Déflagration de scories"] = {
166565,
166570,
166571,
167370,
203607,
203608,
},
["Invocation du boss Enavra"] = {
166575,
},
["Enavra Summon Cosmetics"] = {
166576,
},
["Invocation d’acolyte corborateur"] = {
166577,
168216,
168249,
},
["Chargé de minerai surpuissant"] = {
166579,
},
["Chevaucher véhicule de l’invocateur"] = {
166581,
},
["Sérénité meurtrière"] = {
166587,
262228,
314522,
},
["Kit de polissage d’armure de redresseur de torts"] = {
166592,
},
["Feuilles dentelées"] = {
166594,
},
["Publicité (Alliance)"] = {
166596,
},
["Cosmetic - Ogre Earth Channel (Omni w/World effects)"] = {
166597,
},
["Forcer le personnage-joueur à invoquer Ka’alu"] = {
166602,
},
["Vents vigoureux"] = {
166603,
262647,
262652,
427200,
427202,
427203,
},
["Tourbillon d’épines"] = {
166605,
},
["Rabid"] = {
166607,
},
["Familier actif"] = {
166615,
},
["Projection vile"] = {
166620,
},
["Magma Channeling"] = {
166622,
166816,
},
["Soldat amateur"] = {
166626,
},
["Infected"] = {
166628,
},
["Bile empoisonnée"] = {
166629,
},
["Chasseurs d’écho : Invocation de Percy"] = {
166630,
},
["Bouclier ablatif anti-impact"] = {
166634,
},
["Item - Druid T17 Feral 4P Bonus Proc Driver"] = {
166639,
},
["Le destin d’Ombrelune"] = {
166644,
},
["Garrison - Attack - Terrified Townie1 - Current Target"] = {
166645,
},
["Évènement de vague : Invocation de Percy"] = {
166647,
},
["Cache de la Masse-Sanglante"] = {
166648,
},
["Rempart démoniaque"] = {
166650,
},
["Garrison - Terrified NPC"] = {
166651,
},
["Destruction de cristal"] = {
166653,
167628,
172411,
259135,
},
["Garrison - Terrified NPC, Post"] = {
166654,
},
["Rochers volants"] = {
166656,
166667,
},
["Secret de Syth : Invocation de Percy"] = {
166657,
},
["Lianes agrippantes"] = {
166658,
166659,
166662,
},
["Debug - Garrison - Push Need - Terrified Farmer, Following"] = {
166663,
},
["Cosmetic - Daze (Permanent - Head Swirl Only)"] = {
166665,
},
["Give Item -Strumner's Sword"] = {
166666,
},
["Carte de présage"] = {
166669,
},
["The Others: Arbiter Khan Gossip Kill Credit"] = {
166671,
},
["Transformation de Socrethar"] = {
166672,
},
["Coup en mêlée à une main"] = {
166674,
},
["Item - Druid T17 Balance 4P Bonus"] = {
166677,
},
["Error If Not Leader"] = {
166678,
},
["Garrison - Push Advert - Terrified Townie, Follow"] = {
166681,
},
["Pont ardent"] = {
166683,
166685,
166721,
166730,
},
["Brochettes de rat mariné"] = {
166686,
},
["Roquettes autorisées"] = {
166688,
},
["Balles autorisées"] = {
166689,
},
["Grenades autorisées"] = {
166690,
},
["Faille démoniaque"] = {
166692,
214254,
214255,
214257,
214631,
242647,
242648,
242649,
},
["Frappe décisive"] = {
166693,
166695,
166845,
166993,
166994,
},
["Elevator Sound Trigger"] = {
166694,
},
["Page de journal en lambeaux"] = {
166697,
},
["Debug - Garrison - Terrified Townie2"] = {
166699,
},
["\"Build your Barracks\" - Backup"] = {
166700,
},
["Phase d’Othaar"] = {
166705,
},
["Finale Kill Credit 1 [INTERNAL ONLY]"] = {
166709,
},
["Finale Kill Credit 2 [INTERNAL ONLY]"] = {
166710,
},
["Lancer de minerai"] = {
166711,
174877,
433285,
453857,
},
["Debug - Garrison - Terrified Townie1 Random Townie"] = {
166713,
},
["Invocation d’un sonneur"] = {
166717,
166718,
},
["Organisme vivant"] = {
166719,
},
["Magma brûlant"] = {
166720,
398804,
},
["Arme en fusion"] = {
166722,
224125,
271924,
272664,
272665,
},
["Pluie gelée"] = {
166723,
166726,
166913,
},
["Garrison - Add Vignette Icon - Terrified Townie"] = {
166724,
},
["Ping Burrian Coalpart"] = {
166741,
166747,
166763,
},
["Cosmetic Ogre Hammer"] = {
166742,
},
["Dissimulation de poussins"] = {
166745,
},
["Summon - Horde Marine 001"] = {
166746,
},
["Morph Powerup: Shield (garrison)"] = {
166750,
},
["Floraison arcanique"] = {
166751,
166752,
166753,
166754,
166755,
166756,
166757,
166758,
166759,
166760,
166761,
166802,
},
["Enchaînement sanglant"] = {
166767,
273316,
295008,
295009,
348385,
},
["Debug - Garrison - Terrified Townie3 (Following Player)"] = {
166775,
},
["Mots légitimes"] = {
166780,
},
["Frappe sauvage"] = {
166783,
256607,
276707,
277593,
344980,
375929,
},
["Coureur de l’Alliance"] = {
166784,
},
["Serre-Griffe"] = {
166786,
},
["Vent de zéphyr"] = {
166789,
166811,
176265,
176266,
177139,
177142,
},
["Invocation de Serre-Griffe"] = {
166790,
},
["Sister of Secrets Phase"] = {
166791,
},
["Appel de petits de Serre-Griffe"] = {
166792,
166793,
166807,
},
["Torrent du néant"] = {
166797,
166799,
},
["Récolte de vent vivant"] = {
166798,
},
["Spectrificateur 12000"] = {
166806,
},
["Amour du petit"] = {
166808,
},
["Invocation d’ancien maître-lame"] = {
166809,
},
["Copie de mission de bombardement"] = {
166810,
},
["Ombreflammes"] = {
166813,
376473,
},
["Vestiges de gangrène"] = {
166814,
},
["Coureur de la Horde"] = {
166819,
236920,
},
["Téléportation vers l’arène : arrière"] = {
166823,
},
["Téléportation vers l’arène : avant"] = {
166824,
},
["Ligne d’arrivée (Alliance)"] = {
166825,
},
["Résolution flamboyante"] = {
166831,
},
["Fel Tracking"] = {
166832,
},
["Annuler Pistage de gangrène"] = {
166834,
},
["Summon Thrall (Blasted Lands Boss Fight)"] = {
166843,
},
["Ligne d’arrivée (Horde)"] = {
166851,
},
["Porte une caisse (Nain mâle)"] = {
166852,
},
["Téléportation vers l’arène : intérieur"] = {
166854,
},
["Fishing Line"] = {
166855,
},
["Saisit la canne à pêche"] = {
166856,
167103,
},
["Vul'gor Dies Crowd Sound"] = {
166860,
},
["Kargath Dies Crowd Sound"] = {
166861,
},
["Démon intérieur"] = {
166862,
181606,
181608,
242951,
253765,
272176,
272178,
272182,
337313,
389693,
390137,
390139,
390145,
},
["Invocation de Nobundo au trône"] = {
166863,
},
["Problèmes liés à l’abandon"] = {
166867,
},
["Pyromane"] = {
166868,
205020,
451466,
},
["Le redresseur de torts Nobundo vous suit"] = {
166870,
},
["Instabilité arcanique"] = {
166872,
390661,
},
["Rayon-psy"] = {
166873,
166874,
166887,
166889,
167284,
167285,
167286,
},
["Annuler les auras des sujets"] = {
166876,
},
["Tromperie"] = {
166878,
202755,
202757,
},
["Rénovation du Puits de lumière"] = {
166879,
302500,
},
["Permanent Feign Death (Lasered)"] = {
166880,
166883,
166884,
},
["Item - Rogue T17 Assassination 4P Bonus"] = {
166886,
},
["Terokk Ch. I Phase"] = {
166888,
},
["Invocation de Drek’Thar au trône"] = {
166890,
},
["Frappe embrasée"] = {
166902,
166926,
166927,
403443,
403450,
435148,
435165,
456275,
},
["Chakram tranchant"] = {
166904,
166907,
166908,
176625,
176626,
176627,
176630,
},
["Tir anesthésiant"] = {
166906,
260749,
},
["Trigger Multi Spells- Summoned Rylak - Quest Accept - Q34354"] = {
166912,
},
["Fouissement volcanique"] = {
166919,
},
["Summon Ka'alu the Raven Mother - Ravenspeaker 1"] = {
166921,
},
["Summon Ka'alu the Raven Mother - Ravenspeaker 2"] = {
166922,
},
["Invocation de Ka’alu la Mère Corbeau"] = {
166924,
168014,
168470,
177344,
},
["Cosmetic Feign Death"] = {
166925,
246019,
325988,
468172,
},
["Pièces de fer ternies"] = {
166929,
166935,
166937,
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
["Summon Ka'alu the Raven Mother - Ravenspeaker 3"] = {
166931,
},
["Chant de bataille"] = {
166932,
338518,
338522,
},
["Reformation de la lumière"] = {
166933,
166939,
168035,
},
["Vents revigorants"] = {
166938,
},
["Dummy Aura - See Rexxar Quest Giver 002(Darktide Roost)"] = {
166964,
},
["Fouille…"] = {
166966,
},
["Près de la terrasse de l’Aube"] = {
166967,
},
["Cancel Dummy Aura - Dummy Aura - See Rexxar Quest Giver 002"] = {
166970,
},
["Trigger Multi Spells - Darktide Roost - Accept Quest - Q34450 (Rylak Rescue)"] = {
166974,
},
["Trombe violente"] = {
166976,
},
["Lame d’exarque"] = {
166978,
},
["Zéphyr tranchant"] = {
166981,
266029,
},
["Summon Anima (Ride to the top of Darktide Roost)"] = {
166983,
},
["Tornade hurlante"] = {
166984,
166986,
},
["Invocation du malabar"] = {
166987,
},
["Ramasse-explose"] = {
166989,
},
["Fracassement"] = {
166997,
167006,
167007,
167544,
198496,
268091,
350732,
400417,
1235552,
1235554,
1235555,
},
["Présence obsédante"] = {
167009,
167010,
},
["Contrôle de la foudre"] = {
167014,
},
["Clé des menottes"] = {
167020,
},
["Bannière macabre"] = {
167024,
167025,
167026,
},
["Tempête explosive"] = {
167028,
167029,
167031,
167032,
229413,
},
["Cosmetic Void Storm Missile"] = {
167033,
},
["Char à scories"] = {
167034,
167035,
167036,
167038,
167041,
},
["Sorcerer King Spawn"] = {
167047,
},
["King's Teleport to Arena"] = {
167048,
},
["Arena Intro Conversation"] = {
167052,
},
["Vul'gor Defeated Conversation"] = {
167059,
},
["Petit bond"] = {
167063,
167064,
167066,
167067,
},
["Double Charge"] = {
167065,
},
["Frappe ancestrale"] = {
167068,
},
["Souffle distordu"] = {
167071,
167072,
},
["Cho'gall Escapes Explosion"] = {
167073,
},
["Cho'gall Escaped Conversation"] = {
167074,
},
["Void Cosmetics"] = {
167081,
},
["Annulation d’Aura de pierre de Vide"] = {
167083,
},
["Permanent Feign Death ( Untrackable) (no Stun)"] = {
167084,
},
["Vents corrompus"] = {
167085,
167086,
167087,
},
["Points de vie partagés"] = {
167090,
167091,
167093,
167094,
172386,
172387,
172450,
172452,
173769,
173770,
173771,
173772,
185508,
185524,
185525,
185534,
185535,
186366,
212403,
212404,
228748,
228750,
229009,
229010,
235215,
235216,
235878,
235879,
236963,
236964,
245260,
245261,
248884,
248885,
282895,
282896,
309723,
335927,
365991,
365995,
365997,
370200,
370201,
420088,
467056,
467057,
470653,
470654,
},
["Shadow Hunter Kajassa: 1H Melee Instakill"] = {
167099,
},
["Shadow Hunter Kajassa: 2H Melee Instakill"] = {
167101,
},
["Brûler le corps d’un ancien"] = {
167108,
169216,
170769,
},
["Ultime piqûre"] = {
167109,
175675,
},
["Taxi: Shadowmoon Garrison to Darktide Roost, Shadowmoon Valley"] = {
167114,
},
["Invocation de Trixxy Soudexplose"] = {
167116,
167154,
167160,
},
["Invocation de Dilbert Bricolance"] = {
167117,
167173,
167174,
167175,
},
["5X Alliance 03 Currency Turn-in"] = {
167121,
},
["5X Alliance 04 Currency Turn-in"] = {
167124,
},
["Void Glow Small"] = {
167127,
},
["The Talon King: Begin"] = {
167128,
},
["Frénésie bourdonnante"] = {
167130,
},
["Hologram-ify"] = {
167131,
},
["Protégez la reine !"] = {
167136,
167137,
},
["Le roi-serre"] = {
167138,
},
["The Talon King: Summon Vehicle"] = {
167140,
},
["Poignardé dans le dos !"] = {
167142,
},
["Voir l’appareil à laser"] = {
167144,
},
["Taxi: Frostfire Garrison to Darktide Roost, Shadowmoon Valley"] = {
167149,
},
["Invocation d’Azuka"] = {
167157,
},
["Le déclin du Crépuscule"] = {
167161,
171505,
},
["The Talon King: Exit Teleport"] = {
167162,
},
["Summon Client-Side Scene: Crows"] = {
167163,
},
["Fauchage sismique"] = {
167164,
},
["Roublardise du rylak"] = {
167165,
},
["Summon Conversation Bunny"] = {
167166,
},
["Control Point Credit"] = {
167168,
168792,
},
["Téléportation vers Berceau-de-l’Été"] = {
167169,
},
["Invocation de brutaliseur de Berceau-de-l’Été"] = {
167176,
167177,
},
["Arcane Cosmetic Spawn Spell Blue"] = {
167181,
},
["Ping Bunny - Despawn Early"] = {
167182,
},
["Trigger Khadgar 01"] = {
167183,
},
["Trigger Khadgar 02"] = {
167184,
},
["Explosion de bombes à fragmentation"] = {
167185,
},
["Coup des Arcanes"] = {
167186,
},
["Wor’var : motiver les péons"] = {
167189,
},
["Item - Death Knight T17 Blood 2P Bonus"] = {
167192,
},
["Canalisation d’orage"] = {
167196,
289437,
470205,
},
["Croissance de lianes"] = {
167197,
},
["Hydrosouffle"] = {
167199,
170874,
275937,
289472,
289478,
289479,
289482,
},
["Blessure arcanique"] = {
167200,
225857,
},
["Focalisation des éléments"] = {
167205,
},
["Flèche jaune moyenne"] = {
167209,
1225181,
},
["Final : Bateau de la Horde"] = {
167212,
},
["Final : Bateau de l’Alliance"] = {
167213,
},
["Sujet : Bruto"] = {
167218,
},
["Kill Credit - Ogre Jar"] = {
167219,
},
["Téléportation à la sortie : Horde"] = {
167220,
},
["Téléportation à la sortie : Alliance"] = {
167221,
},
["Sujet : combattant d’arène Vaandaam"] = {
167225,
},
["Invocation de Bruto"] = {
167226,
},
["Zaela - General Trigger 4 to Passengers"] = {
167228,
},
["Grande Fureur"] = {
167231,
},
["Chain - Base to Neck"] = {
167235,
},
["Tunnel Trigger"] = {
167236,
},
["Overgrowth"] = {
167237,
},
["Dummy Aura - See Shelly Hamby (Complete Quest - Game of Thorns)"] = {
167238,
},
["Tir dans la jambe"] = {
167240,
},
["Annulation d’aura de leurre - Voir Shelly Hamby"] = {
167243,
},
["Invocation du combattant d’arène Vaandaam"] = {
167245,
},
["Ames maudites"] = {
167247,
},
["Stabbed with Spears"] = {
167248,
},
["Crochets d’acier"] = {
167252,
167255,
},
["Cendres d’A’kumbo"] = {
167253,
},
["Test Axis State"] = {
167256,
},
["Garrison - Attack - Terrified Townie in Tow"] = {
167258,
},
["Pétroglyphe de Loup-de-Givre sur obsidienne"] = {
167262,
},
["Invocation de Flint Ombrelongue"] = {
167263,
},
["Kill Credit: Saw Warlord's Meeting"] = {
167265,
},
["Bourgeonnement de bienfaits de Ba’ruun"] = {
167268,
},
["Gros bagarreur"] = {
167269,
168988,
},
["Frappes lourdes"] = {
167272,
168989,
366823,
},
["Murmures de Rai’Vosh"] = {
167273,
},
["Invocation de Tripétale"] = {
167274,
},
["Esprit de Shinri"] = {
167275,
174004,
},
["Talbuk gardien"] = {
167276,
},
["Debug Facing"] = {
167278,
},
["Frappe téméraire"] = {
167287,
},
["Téléportation de retour"] = {
167288,
},
["Invocation de cage d’Y’kish"] = {
167289,
},
["Abandon Teleport"] = {
167292,
208630,
290257,
},
["Pluie de pierres"] = {
167295,
167300,
394843,
394853,
394865,
},
["Debug - Garrison - Bunny - Safe Location"] = {
167297,
},
["Propulsion en avant"] = {
167299,
},
["Retirer les cristaux"] = {
167301,
},
["General Trigger 70 to Self and Summons"] = {
167303,
},
["Chevaucher la mère des couvées des ravageurs"] = {
167307,
},
["Kill Credit: Colossal Magnaron"] = {
167310,
},
["Soul Well Cosmetics"] = {
167312,
},
["Kill Credit: Blackrock Foundry"] = {
167313,
},
["Tuez-en cent : invocation d’un combattant"] = {
167314,
},
["Base de la Horde défendue"] = {
167315,
167425,
},
["Terokk's Fall: Begin"] = {
167316,
},
["The Avatar of Terokk: Begin"] = {
167317,
},
["Ecrasé"] = {
167318,
254875,
},
["Mission de bombardement - Capturer le point cible 1"] = {
167320,
},
["Mission de bombardement - Capturer le point cible 2"] = {
167321,
},
["Mission de bombardement - Capturer le point cible 3"] = {
167322,
},
["Mission de bombardement - Capturer le point cible 4"] = {
167323,
},
["Mission de bombardement - Capturer le point cible 5"] = {
167324,
},
["Mission de bombardement - Capturer le point cible 6"] = {
167325,
},
["Homstrokomancie"] = {
167326,
},
["Flight from Outpost to Shadow's Defiance"] = {
167328,
167360,
},
["Morsure de croc-du-vent"] = {
167329,
167334,
},
["Charge de bagarreur"] = {
167331,
},
["Chain Lightning test"] = {
167332,
},
["Chute de Terokk"] = {
167333,
},
["Terokk's Fall: Summon Vehicle"] = {
167335,
},
["Zomstrok"] = {
167336,
},
["Kill Credit: Tanaan Gates"] = {
167337,
},
["Invocation de Blanchemer"] = {
167338,
},
["Invocation de bandit de grand chemin"] = {
167339,
167340,
},
["Aura d’illumination"] = {
167342,
167343,
203834,
203836,
},
["Gaz affaiblissant"] = {
167344,
},
["Passive Uber DoT"] = {
167347,
},
["Juan's Aura of Goodness"] = {
167349,
},
["S’enflamme"] = {
167356,
},
["Gorgrond - Barrière du trésor du moulin - B1 - Forcer l’incantation sur le véhicule"] = {
167359,
},
["Minuscule étoile de Fer"] = {
167362,
},
["Invocation de limon en fusion"] = {
167372,
167376,
167377,
167378,
},
["Encens déroutant"] = {
167379,
},
["Dummy Strike"] = {
167381,
},
["Invocation du forestier-sombre Velonara"] = {
167382,
176056,
176074,
},
["Invocation de Hulda Lame-de-l’Ombre"] = {
167383,
176095,
176100,
},
["HOTDP - Iron Horde Banner"] = {
167384,
167640,
167711,
167712,
},
["Hyper frappe"] = {
167385,
335642,
1255962,
},
["Invocation du rejeton de Magmarais"] = {
167386,
167387,
167388,
},
["Jeune pousse automnale"] = {
167389,
},
["Jeune pousse forestière"] = {
167390,
},
["Invocation du rejeton du rejeton de Magmarais"] = {
167391,
167393,
167396,
},
["Jeune pousse algale"] = {
167392,
},
["Jeune pousse de belladone"] = {
167394,
},
["Jeune pousse insolente"] = {
167395,
},
["Jeune pousse solaire"] = {
167397,
},
["Smoldering"] = {
167398,
},
["Imitation d’arbre"] = {
167399,
},
["Aiguillons"] = {
167401,
167402,
167428,
167472,
},
["Coup de pied en avant"] = {
167404,
},
["Terokk's Fall: Transform to Cursed"] = {
167408,
},
["Amélioration de polyvalence"] = {
167409,
},
["Guet de Khadgar"] = {
167410,
167421,
167459,
167461,
},
["Temps verrouillé"] = {
167413,
419132,
},
["Chaudron de puissance"] = {
167414,
},
["Gorgrond - Mill Treasure Barrier - Open Method and Validate"] = {
167416,
},
["Heurt tectonique"] = {
167417,
372735,
388211,
418121,
455251,
1264503,
},
["Invocation de Kajassa"] = {
167418,
},
["Enquête"] = {
167424,
167430,
167446,
167455,
167456,
167457,
},
["Rugissement tremblant"] = {
167427,
240577,
},
["Add Incense"] = {
167443,
},
["Incense Added"] = {
167444,
},
["Encens"] = {
167448,
198730,
290725,
397747,
},
["Invocation d’une silhouette ténébreuse"] = {
167449,
},
["Échec - Krikka dit un texte d’échec aléatoire"] = {
167450,
},
["Incense Credit"] = {
167452,
},
["Terokk's Fall: Blackout"] = {
167454,
},
["Explosion d’Ombre"] = {
167458,
176236,
269833,
},
["Cosmetic - Void Explosion Self"] = {
167460,
183185,
},
["Interagir avec le cristal de Vide"] = {
167462,
},
["Trigger Rokhan"] = {
167464,
},
["Canon destructeur"] = {
167466,
167467,
167468,
167471,
},
["Attaché"] = {
167469,
171967,
181555,
214139,
248932,
250699,
254203,
254963,
263330,
268975,
275757,
275758,
284671,
305504,
333229,
337114,
337727,
347929,
347930,
372280,
429628,
},
["Contrôle de la terre"] = {
167470,
199207,
},
["Stuck with Spear"] = {
167473,
},
["Read Sacred Scroll"] = {
167475,
167476,
},
["Sacred Scroll Chosen"] = {
167481,
},
["Scroll Credit"] = {
167482,
},
["Lancer les plumes sacrées"] = {
167488,
167489,
},
["Plumes sacrées"] = {
167490,
},
["Feathers Credit"] = {
167491,
},
["Ajouter l’eau bénite"] = {
167493,
},
["Eaux bénites ajoutées"] = {
167494,
},
["Blessed Waters Credit"] = {
167495,
},
["Eaux bénites"] = {
167496,
},
["Speak with Grimjaw Credit"] = {
167500,
176304,
},
["Play Client-Side Scene: Mangled Gronn"] = {
167506,
},
["Invocation de Krikka"] = {
167507,
},
["Charge roulante"] = {
167508,
328859,
328860,
},
["Play Client-Side Scene: Mangled Gronn Quest Credit"] = {
167509,
},
["Forcer l’invocation de Krikka"] = {
167511,
},
["Play Client-Side Scene: Mangled Gronn Cancel"] = {
167512,
},
["Aux fers"] = {
167513,
167515,
167524,
},
["Techniques entièrement déverrouillées"] = {
167517,
167518,
168021,
},
["Piège rylak"] = {
167520,
},
["Invocation de la Main-Brisée"] = {
167521,
},
["L’ordre du roi-serre"] = {
167522,
},
["Les regards"] = {
167536,
},
["Porter une caisse"] = {
167539,
306707,
308208,
312431,
317395,
319519,
319990,
333495,
372485,
373664,
377278,
377279,
382644,
390430,
390904,
399082,
407964,
460124,
1229166,
1237805,
1247899,
},
["Impact d’orbe de sang"] = {
167540,
},
["Décrochage"] = {
167545,
},
["Force Cast - Summon Greblin Fastfizzle (Quest Giver)"] = {
167546,
},
["Chute de Terokk : invocation d’un acteur lithic"] = {
167548,
},
["Téléportation de l’autel"] = {
167550,
},
["Canalisation de l’orbe de l’Orbite-Sanglante"] = {
167551,
},
["Effet de l’autel de l’Orbite-Sanglante (Vertical)"] = {
167552,
},
["Os trouvé"] = {
167557,
},
["Entaille de l’ombre"] = {
167558,
167559,
170466,
174433,
211473,
212028,
212030,
212071,
220304,
224607,
224611,
224612,
270601,
272012,
387607,
457502,
1311941,
1311942,
},
["Pic-Pic le Majestueux"] = {
167568,
},
["Elekk blessé"] = {
167570,
},
["Focalisateur de rafale de givre"] = {
167572,
},
["Force le piège"] = {
167573,
},
["Chute de Terokk : invocation d’un garde-serre"] = {
167574,
},
["General Trigger 1 to Rexxar"] = {
167575,
},
["Quest Credit"] = {
167577,
207140,
207224,
292030,
302671,
316857,
406300,
426034,
426094,
426130,
426149,
426166,
432018,
432023,
433196,
436874,
},
["Invocation de Drek’Thar dans le bois aux Esprits"] = {
167578,
},
["Invocation de Nobundo dans le bois aux Esprits"] = {
167579,
},
["Invocation de Ka’alu"] = {
167580,
168579,
174120,
},
["Invocation de Ka’alu (incantation forcée)"] = {
167581,
},
["Hurlement primordial"] = {
167583,
},
["Explosion surchauffée"] = {
167589,
},
["Bourrade"] = {
167592,
218614,
237328,
249261,
249717,
253675,
253676,
255321,
255322,
258846,
264459,
321085,
323151,
},
["Amputation de Lamepoing"] = {
167593,
167613,
177400,
},
["Saignée"] = {
167596,
222061,
341863,
1221097,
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
["Ongles tranchants"] = {
167597,
},
["Garrison - Attack - Stage 3 - End Scenario Stage"] = {
167601,
},
["Chevauchée du méca-déchiqueteur"] = {
167608,
},
["Firefly Scene"] = {
167611,
},
["Garrison - Push Need - Lumberjack Exit"] = {
167612,
},
["Bec tranchant"] = {
167614,
278139,
},
["Armure percée"] = {
167615,
},
["Frappe résonnante"] = {
167616,
204159,
204170,
410784,
1271553,
},
["Combat jusqu’à la mort"] = {
167624,
167751,
167776,
},
["Plume sanguine"] = {
167625,
167626,
167627,
},
["Dummy Aura - See Greblin Fastfizzle (Broken Precipice)"] = {
167635,
},
["Cancel Dummy Aura - See Greblin Fastfizzle (Broken Precipice)"] = {
167636,
},
["Quitter le Tristerail"] = {
167638,
167639,
167644,
167645,
},
["Giclée de sang"] = {
167641,
185017,
188852,
188863,
188864,
188870,
386187,
},
["Explosion d’aiguillons"] = {
167642,
},
["Sujet : Blouk"] = {
167643,
},
["Plumes détachées"] = {
167647,
167648,
167649,
167650,
},
["Activer tous les tas de cendres"] = {
167651,
},
["Ruine élémentaire"] = {
167652,
167653,
167654,
},
["Item - Death Knight T17 Frost 4P Driver"] = {
167655,
170205,
},
["Dormir assise"] = {
167659,
},
["Tristerail"] = {
167663,
167665,
174943,
174944,
387368,
387369,
},
["Projectile des Arcanes"] = {
167669,
},
["Briser le Sombreflux"] = {
167673,
},
["Explosion de rocher"] = {
167681,
177318,
397142,
472370,
1303963,
},
["Item - Priest T17 Holy 4P Bonus"] = {
167684,
},
["Garrison - Construct - Not Moving"] = {
167685,
},
["Evènement d’Hansel"] = {
167689,
},
["Darktide Kill Credit"] = {
167692,
167750,
167964,
170521,
170614,
170870,
171115,
},
["Item - Priest T17 Discipline 4P Bonus"] = {
167694,
},
["Pensées claires"] = {
167695,
},
["Item - Paladin T17 Holy 4P Bonus"] = {
167697,
},
["Drapeau d’évènement d’Hansel"] = {
167698,
},
["Item - Shaman T17 Restoration 4P Bonus"] = {
167702,
},
["Harmonie des éléments"] = {
167703,
},
["Déclenchement d’Hansel"] = {
167704,
},
["Garrison - Walla Generator - Tavern"] = {
167705,
178678,
},
["Garrison - Walla Generator - Get NPC Density"] = {
167713,
},
["Item - Druid T17 Restoration 4P Bonus"] = {
167714,
},
["Sagesse de la Nature"] = {
167715,
177794,
},
["Soutien de Chi Ji"] = {
167717,
},
["Item - Monk T17 Mistweaver 4P Bonus"] = {
167718,
},
["Rochers"] = {
167720,
226230,
},
["Piège de Fer"] = {
167724,
180609,
},
["Chevreau spectral"] = {
167731,
},
["Piège armé"] = {
167733,
},
["Blessé !"] = {
167734,
172200,
},
["5X Horde 04 Currency Turn-in"] = {
167735,
},
["25X Horde 04 Currency Turn-in"] = {
167736,
},
["100X Horde 04 Currency Turn-in"] = {
167737,
},
["Aura brûlante"] = {
167738,
167739,
},
["Item - Paladin T17 Protection 4P Bonus"] = {
167740,
},
["Défenseur de la Lumière"] = {
167742,
},
["Vapeur d’eaux bénites"] = {
167744,
},
["Lire le Parchemin sacré"] = {
167745,
},
["Un allié potentiel : vidage de scène"] = {
167747,
},
["Victoire de l’Alliance"] = {
167748,
177783,
},
["Victoire de la Horde"] = {
167749,
177782,
},
["Coup décapitant"] = {
167753,
},
["Transport de grand rocher"] = {
167754,
},
["Chercheur de sang"] = {
167755,
167759,
167762,
167765,
167767,
},
["Garrison - Standard Bearer - Horde"] = {
167758,
},
["Ping Boss For Throw"] = {
167760,
},
["Cosmetic Gore Howl"] = {
167761,
},
["Absorption du vent"] = {
167763,
},
["Ping Gore Seeker Stalker"] = {
167766,
},
["Play Khadgar's Intro"] = {
167768,
173155,
},
["Infusion d’âme"] = {
167770,
171378,
317103,
317104,
325665,
329184,
339232,
339243,
339244,
339281,
345805,
345806,
345807,
348407,
348412,
348413,
348414,
348415,
},
["Téléportation à Tanaan"] = {
167771,
},
["Garrison - Standard Bearer - Set New Spot"] = {
167773,
},
["Explosion aveuglante"] = {
167774,
396520,
},
["Garrison - Standard Bearer - Set New Spot (interact spell)"] = {
167778,
},
["Garrison - Standard Bearer - Horde (self)"] = {
167779,
},
["Lunettes de soleil ogres"] = {
167780,
},
["Bourrasque tranchante"] = {
167781,
268403,
268419,
},
["Painting Visual"] = {
167790,
},
["Lame de l’ouragan"] = {
167791,
},
["5X Horde 03 Currency Turn-in"] = {
167793,
},
["25X Horde 03 Currency Turn-in"] = {
167794,
},
["100X Horde 03 Currency Turn-in"] = {
167795,
},
["5X Horde 02 Currency Turn-in"] = {
167796,
},
["25X Horde 02 Currency Turn-in"] = {
167797,
},
["100X Horde 02 Currency Turn-in"] = {
167798,
},
["5X Horde 01 Currency Turn-in"] = {
167799,
},
["25X Horde 01 Currency Turn-in"] = {
167800,
},
["100X Horde 01 Currency Turn-in"] = {
167801,
},
["Invocation de cochon tranchedos"] = {
167802,
},
["Jennica Visual"] = {
167804,
},
["Invocation de Velonara"] = {
167805,
},
["Euthanasie"] = {
167806,
171961,
},
["Ping Boss for Jump Charge"] = {
167813,
},
["Crier"] = {
167814,
167823,
167824,
167826,
167827,
427586,
427587,
427599,
454697,
454698,
454701,
466521,
1322315,
},
["Enchaînement tranchant"] = {
167815,
272273,
326694,
341827,
341833,
412505,
},
["Azuka Lames-Furieuses"] = {
167816,
},
["Invocation de Hulda"] = {
167818,
},
["Rengainer arme d’ogre"] = {
167820,
},
["Portail vers A’shran"] = {
167821,
167840,
},
["Goren mangeant de la viande"] = {
167829,
167836,
},
["Détruire le cristal d’âme"] = {
167832,
},
["Lunettes d’hypnose"] = {
167833,
},
["Portail vers Gorgrond"] = {
167835,
373516,
},
["Allow Tormmok Follower Quest"] = {
167837,
},
["Hypnotiser la créature"] = {
167839,
},
["Sujet : grand centurion Tormmok"] = {
167843,
},
["Taxi: Shadowmoon Garrison to Broken Precipice, Nagrand"] = {
167848,
},
["Portrait d’unité"] = {
167854,
177684,
262260,
},
["Garrison - Standard Bearer Loc Aura"] = {
167858,
},
["Portail vers Talador"] = {
167859,
},
["Portail vers Nagrand"] = {
167861,
1223329,
},
["Tog le Trancheterre"] = {
167863,
},
["Garrison - Set Ignmore Combat"] = {
167864,
},
["Plainte de Marmon"] = {
167865,
},
["Piller et voler"] = {
167874,
167875,
167876,
},
["Chaîne-harpon"] = {
167879,
167880,
167881,
167882,
172860,
176287,
},
["Frappe de sombre-serre"] = {
167883,
176227,
177134,
},
["Garrison - Attack - Stage 3 - Begin Scenario Timer"] = {
167886,
},
["Rochenoire : armer les prisonniers (A)"] = {
167887,
},
["Animation de Khadgar (petite)"] = {
167890,
},
["Animation de Khadgar (grande)"] = {
167891,
},
["Recherche de bois de construction de fief"] = {
167898,
167924,
},
["Ame brisée"] = {
167899,
167926,
196844,
196845,
218886,
},
["Disparition des adds"] = {
167900,
},
["La chute de Terokk : voile noir plus long"] = {
167901,
},
["Gangrignifuge"] = {
167909,
},
["Chaloupe kvaldir"] = {
167910,
230464,
230491,
},
["Abattage (apprenti)"] = {
167911,
},
["Codex démoniaque"] = {
167916,
176538,
176543,
176545,
176546,
},
["Invocation d’un grunt combattant"] = {
167918,
167939,
},
["Ping Combatant Summoner"] = {
167919,
},
["Tuer le combattant invoqué"] = {
167921,
273037,
365893,
},
["Puissance"] = {
167922,
183130,
204277,
282002,
282003,
283845,
283846,
289670,
289671,
289749,
289750,
289751,
289752,
289753,
289754,
289755,
289756,
289757,
289758,
289759,
289760,
289761,
289762,
289763,
289764,
289920,
306206,
309006,
309010,
341429,
341430,
342788,
343483,
343518,
345366,
348400,
348401,
358653,
358654,
358655,
358656,
358657,
358732,
369889,
369890,
403743,
1249169,
1249354,
1249355,
1249356,
1249357,
1249358,
1249572,
},
["Meet Me in the Cavern: Quest Accept"] = {
167925,
},
["Invocation d’un cavalier combattant"] = {
167930,
167938,
},
["Un conduit de choix : aura de phase"] = {
167934,
},
["Invocation d’Homère"] = {
167936,
169166,
169168,
},
["Invocation de Tommy Joe"] = {
167937,
169167,
169169,
},
["Départ de la cargaison"] = {
167940,
},
["Un conduit de choix : téléportation"] = {
167941,
},
["Cosmetic - Ogre LavaPillar Impact Base (scale x3.00)"] = {
167943,
},
["Abattage (compagnon)"] = {
167946,
},
["Abattage (expert)"] = {
167947,
},
["Recherche : encre du lieur de guerre"] = {
167948,
167950,
},
["Monte"] = {
167949,
168144,
168147,
256439,
261141,
263139,
272577,
312098,
352560,
362462,
363912,
368518,
369169,
375097,
},
["Mort de l’âme tourmentée"] = {
167951,
199383,
},
["Peon Axe Visual"] = {
167957,
},
["Des victimes par milliers : téléportation au centre"] = {
167960,
},
["Invocation de péon bûcheron de la Horde"] = {
167961,
168043,
168200,
170206,
170501,
},
["Summon Lumberjack Faction Picker"] = {
167962,
167970,
},
["Early Cave-In Phase Time"] = {
167963,
},
["Buisson de ronces"] = {
167966,
167967,
167977,
177497,
286404,
},
["Etoile dorée"] = {
167971,
},
["Rappel de bûcheron"] = {
167972,
167974,
},
["Zone d’embuscade"] = {
167973,
},
["Bout pointu du char"] = {
167976,
},
["Tranchante crantée"] = {
167978,
},
["Faire échec aux arakkoa"] = {
167990,
},
["Post Wave Event Conversation"] = {
167991,
},
["Appeler le redresseur de torts Mo’mor"] = {
167995,
},
["L’avatar de Terokk : invocation de véhicule"] = {
167996,
},
["Appeler la chasseresse des ombres Kajassa"] = {
167997,
},
["Lance-flammes de l’atelier"] = {
168000,
},
["Largage"] = {
168001,
168107,
198413,
198420,
330923,
330924,
352361,
},
["Atterrissage"] = {
168007,
168106,
249569,
286372,
350452,
375670,
377135,
400894,
427817,
1217856,
1217859,
1217862,
1217863,
1217864,
1232801,
1232803,
1250169,
1250182,
1281979,
1287497,
},
["Puissance des Chanteguerres"] = {
168008,
168620,
},
["Paquet de flèches"] = {
168012,
},
["Invocation de la Mère Corbeau à Souffle-Bise - Maître"] = {
168022,
},
["Lance-flammes de la boulonnerie de Sifflepince - Maître (ELP)"] = {
168024,
},
["Sac à dos d’abatteur"] = {
168026,
170069,
},
["Scie à main d’abatteur"] = {
168028,
},
["Défi brûlant"] = {
168029,
168030,
},
["Blazing Arrow Cosmetic"] = {
168031,
168033,
168034,
169188,
169189,
169190,
169191,
169196,
169197,
},
["Courroux de la nature"] = {
168040,
169574,
169575,
176264,
182627,
182654,
207674,
332350,
332351,
372381,
420334,
423862,
423863,
470478,
474150,
1258976,
},
["Peau de ronces"] = {
168041,
168491,
},
["Excavation"] = {
168044,
168045,
168046,
168057,
168058,
168060,
168061,
168062,
168066,
168073,
169127,
370464,
374632,
376778,
390753,
433043,
434489,
455799,
455805,
459344,
1216541,
1240554,
1244389,
1247037,
1273297,
},
["La bataille des flèches - apparition du boss"] = {
168047,
},
["Cosmetic - HoldRifle and Shoot B"] = {
168049,
},
["Garrison - Event - Attack -  Building Burning - Cosmetic Low"] = {
168052,
},
["Garrison - Event - Attack -  Building Burning - Cosmetic Med"] = {
168054,
},
["Garrison - Event - Attack -  Building Burning - Cosmetic High (Burning)"] = {
168056,
},
["Bénédiction nébuleuse de Shango"] = {
168063,
},
["Cosmetic - Shoot B"] = {
168064,
},
["Appel des héros"] = {
168065,
},
["Cosmetic - HoldRifle and Shoot A"] = {
168068,
},
["Cosmetic - Shoot A"] = {
168069,
},
["Heal Cosmetic"] = {
168074,
168075,
168076,
},
["La bataille des flèches - invocation de champion"] = {
168077,
},
["Revitalisation"] = {
168082,
212040,
358954,
368910,
397363,
1255942,
1255943,
1259739,
1259743,
1259774,
},
["Cri de rupture"] = {
168085,
},
["Barricade d’annihilation"] = {
168086,
168203,
169202,
},
["Tour d’annihilation B"] = {
168087,
168090,
168091,
},
["Mur des Arcanes"] = {
168089,
168098,
168099,
192933,
},
["Tour d’annihilation A"] = {
168093,
168094,
168096,
},
["Bombe déchiqueteuse"] = {
168097,
},
["Spore Burner Area Trigger"] = {
168100,
},
["Hurlement déroutant"] = {
168104,
178522,
196543,
255899,
357943,
},
["Flots rapides"] = {
168105,
},
["Techniques de palier 2 déverrouillées"] = {
168109,
},
["Techniques de palier 3 déverrouillées"] = {
168110,
},
["Techniques de palier 4 déverrouillées"] = {
168111,
},
["Techniques de palier 5 déverrouillées"] = {
168113,
},
["Techniques de palier 6 déverrouillées"] = {
168114,
},
["Établir votre fief"] = {
168116,
},
["Cosmetic - Emote Eat (Bread)"] = {
168117,
},
["OLD - Restore Dionor"] = {
168119,
},
["Assemblage délicat de Didi"] = {
168121,
169078,
},
["Prendre les clés"] = {
168122,
233981,
},
["À la charge !"] = {
168125,
169784,
},
["Lance-napalm"] = {
168127,
},
["Bâton de forgecristal"] = {
168130,
},
["Avatar de Terokk"] = {
168131,
174708,
},
["Définir la phase"] = {
168136,
271820,
},
["The Avatar of Terokk: Despawn Phase AICast"] = {
168140,
178794,
},
["Sélection de niveau"] = {
168143,
168150,
168151,
168242,
168243,
168244,
168245,
168389,
},
["Scène de cafard"] = {
168145,
},
["Augmentation de niveau"] = {
168154,
168155,
168156,
168157,
168158,
168159,
168160,
168161,
168162,
168235,
168236,
168237,
168238,
168239,
168240,
168241,
168246,
168395,
189387,
},
["Porte une courge"] = {
168166,
172879,
246680,
},
["Frappe de gronn"] = {
168167,
168227,
},
["Despawn Self"] = {
168169,
168649,
},
["Cosmetic - Dionor Spawning FX"] = {
168170,
},
["Bigle"] = {
168171,
168173,
189823,
},
["Sleep Visual - Flavor"] = {
168181,
},
["Arena Credit"] = {
168182,
},
["Trigger Charge"] = {
168185,
},
["Porte un sac"] = {
168189,
172964,
255711,
370753,
},
["Résurrection de Dionor"] = {
168190,
},
["Visuel de tombe"] = {
168193,
},
["Canalisation de nécromancien"] = {
168194,
},
["Porte une courge 2"] = {
168195,
},
["Nécromancien canalisant un projectile"] = {
168196,
},
["Invocation d’un bûcheron de la faction"] = {
168202,
170162,
170499,
},
["Fusée à guidage thermique XD-57 « Dans le mille »"] = {
168207,
378089,
},
["Taxi : fief de Givrefeu vers le précipice Brisé, Nagrand"] = {
168209,
},
["Invocation de cible de saut"] = {
168211,
},
["Collision de l’étoile de Fer"] = {
168217,
168218,
179530,
179531,
},
["Rayon discombobulateur préservé"] = {
168224,
},
["Carburant de fusée"] = {
168225,
194021,
},
["Aile cassée"] = {
168230,
},
["Donner le butin"] = {
168231,
},
["Invocation d’une machine volante de poche jetable"] = {
168232,
170407,
},
["Amarres de Fer"] = {
168251,
168252,
},
["Décollage !"] = {
168253,
184194,
246719,
291613,
405900,
405942,
405945,
436017,
436018,
436020,
436080,
440715,
440745,
440746,
},
["Tire"] = {
168254,
168256,
254149,
254166,
307271,
307840,
462615,
},
["Ogre Raise Visual"] = {
168260,
},
["Ping Thunderblade"] = {
168262,
},
["Periodic Thunderblade Ping"] = {
168263,
},
["Fief - Attaque - Bruit de victoire - Horde - Moyen"] = {
168265,
},
["Fief - Attaque - Bruit de victoire - Horde - Faible"] = {
168266,
},
["Activer le gardien oublié"] = {
168267,
},
["Cosmetic Channeling"] = {
168271,
},
["Assemblage oublié"] = {
168272,
168276,
},
["Summoned Dionor Perma FX"] = {
168277,
},
["Son de psalmodie de Kargath"] = {
168278,
},
["Activer l’alimentation oubliée"] = {
168281,
},
["Ping Acolyte"] = {
168282,
},
["Survoler l’unité de charge"] = {
168283,
},
["Trinket Visual"] = {
168285,
},
["L’avatar de Terokk : victime de Kargath"] = {
168287,
170424,
170439,
},
["Archaeology Template Spell"] = {
168289,
},
["Hache loup-de-givre abîmée par des crocs"] = {
168290,
},
["Ivoire gravé d’un arbre généalogique loup-de-givre"] = {
168291,
},
["Raquettes en peau de loup"] = {
168292,
},
["Tambours de chanteguerre"] = {
168293,
},
["Rhombe hurlant"] = {
168294,
},
["Pique de cérémonie chanteguerre"] = {
168295,
},
["Marteau du chaudronnier"] = {
168296,
},
["Soufflet élémentaire"] = {
168297,
184919,
},
["Rasoir rochenoire"] = {
168298,
},
["Hache d’amputation lestée"] = {
168299,
},
["Dague recourbée"] = {
168300,
},
["Hameçon barbelé"] = {
168301,
},
["Œil calcifié dans un bocal"] = {
168302,
},
["Aiguilles de tatouage cérémonielles"] = {
168303,
},
["Idole fêlée en ivoire"] = {
168304,
},
["Talisman ancestral"] = {
168305,
},
["Flacon d’ardenduit"] = {
168306,
},
["Collier en dents de gronn"] = {
168307,
},
["Prophétie apocalyptique"] = {
168308,
},
["Pierre de succession des Cognepierres"] = {
168309,
},
["Menottes de pierre"] = {
168310,
},
["Figurine ogre"] = {
168311,
},
["Pictogramme gravé"] = {
168312,
},
["Bouclier du gladiateur"] = {
168313,
},
["Mortier et pilon"] = {
168314,
},
["Œil d’Har’gunn l’Aveugle"] = {
168315,
},
["Dentier en pierre"] = {
168316,
},
["Harnais pour rylak"] = {
168317,
},
["Stèle de décret impérial"] = {
168318,
},
["Anneau d’orteil du roi-sorcier"] = {
168319,
},
["Cogneguerre du chef des Cogneguerres"] = {
168320,
},
["Capturêve"] = {
168321,
},
["Urne mortuaire"] = {
168322,
},
["Parchemins de décrets"] = {
168323,
},
["Orbe solaire"] = {
168324,
313017,
1254323,
1254326,
1254353,
1254355,
},
["Cadran solaire"] = {
168325,
},
["Masque de prêtre de la serre"] = {
168326,
},
["Capturêve de paria"] = {
168327,
},
["Cristal apogide"] = {
168328,
},
["Hiéroglyphe apogide"] = {
168329,
},
["Parchemin apogide"] = {
168330,
},
["Brise-bec de Terokk"] = {
168331,
},
["Fabrication d’un bijou"] = {
168339,
},
["Loup fantôme d’Aggra"] = {
168340,
},
["Système de déplacement personnel « Terreur-du-ciel »"] = {
168342,
168343,
},
["Ride Summoner's Vehicle"] = {
168344,
},
["Guimauve grillée"] = {
168346,
260079,
1294726,
},
["Oublier l’abattage"] = {
168353,
},
["Lancement de capsule"] = {
168354,
},
["Pris dans une toile"] = {
168355,
168357,
168358,
178695,
178699,
178700,
178701,
212483,
212489,
212491,
212511,
212512,
212514,
212579,
212599,
212606,
212608,
212609,
212667,
215188,
226073,
461388,
461392,
},
["Lâcher de poisson"] = {
168359,
202097,
202103,
214112,
},
["Impact de capsule"] = {
168360,
180855,
181326,
181363,
187996,
},
["Micro-réacteur dorsal GG-117"] = {
168362,
378090,
},
["Saut propulsé"] = {
168363,
270199,
296383,
404215,
},
["Poisson pêché"] = {
168364,
262060,
373490,
373537,
1239108,
},
["Invocation de Birchus"] = {
168365,
177446,
},
["Frénésie de bombes"] = {
168367,
},
["Arrivée au guet des Bêtes"] = {
168368,
},
["Des griffes dans la nuit"] = {
168369,
168371,
168372,
},
["Liane avide"] = {
168375,
168376,
168377,
168378,
},
["Attirer l’âme"] = {
168387,
168388,
168527,
224450,
319521,
319531,
319535,
473959,
473960,
473962,
474114,
474141,
474298,
},
["Crocs du prédateur"] = {
168392,
},
["Pluie torrentielle localisée"] = {
168393,
},
["L’avatar de Terokk : transformation en effigie"] = {
168397,
},
["Visée rapide"] = {
168398,
},
["Bond de berserker"] = {
168399,
168400,
168964,
168965,
168970,
},
["Aura de zone passive"] = {
168405,
},
["Robot coq"] = {
168407,
168496,
168508,
},
["Ecuries de la Horde : passer à l’atelier 03"] = {
168411,
},
["Soldat"] = {
168413,
243229,
},
["Sergent"] = {
168415,
168432,
432486,
},
["Sergent-chef"] = {
168416,
168433,
},
["Sergent-major"] = {
168417,
},
["Chevalier"] = {
168418,
},
["Chevalier-lieutenant"] = {
168419,
},
["Chevalier-capitaine"] = {
168420,
},
["Chevalier-champion"] = {
168421,
},
["Lieutenant-commandant"] = {
168422,
},
["Commandant"] = {
168423,
243231,
},
["Maréchal"] = {
168424,
},
["Grand maréchal"] = {
168425,
},
["Connétable"] = {
168426,
},
["Protecteur de la ville"] = {
168427,
168428,
},
["Éclaireur"] = {
168430,
},
["Grunt"] = {
168431,
},
["Adjudant"] = {
168434,
},
["Garde de pierre"] = {
168435,
},
["Garde de sang"] = {
168436,
},
["Légionnaire"] = {
168437,
},
["Centurion"] = {
168438,
},
["Champion"] = {
168439,
277789,
278584,
283792,
},
["Lieutenant-général"] = {
168440,
},
["Général"] = {
168441,
},
["Seigneur de guerre"] = {
168442,
278752,
279202,
279203,
},
["Grand seigneur de guerre"] = {
168443,
},
["Protecteur de la cité"] = {
168444,
},
["Atelier de la Horde : passer aux écuries 03"] = {
168445,
},
["Appât à aiguillonneur épine-glaciale"] = {
168448,
},
["Écuries de l’Alliance : passer à l’atelier 03"] = {
168449,
},
["Atelier de l’Alliance : passer aux écuries 03"] = {
168452,
},
["Collision d’invocation de capsule de la Horde de Fer"] = {
168461,
168462,
},
["Invocation de tirailleur de la Horde de Fer"] = {
168463,
168464,
},
["Attraper le poisson"] = {
168465,
},
["Frénésie ancienne"] = {
168468,
},
["Fief - Forcer Plaisanteries - Garde - Danger - Cône - Trouver garde"] = {
168483,
},
["Fief - Forcer Plaisanteries - Garde - Danger - Cône - [Début de la phase 4]"] = {
168485,
},
["Comme à la maison"] = {
168487,
168499,
},
["Fief - Forcer Plaisanteries - Garde - Danger - Cône - [Vague 1 de la phase 2 tuée] briseurs"] = {
168488,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 3 Intro] Breakers"] = {
168490,
},
["Trouvez la Lumière !"] = {
168492,
},
["Attirer les âmes"] = {
168493,
168526,
252017,
252018,
270804,
270808,
357119,
},
["Explosion Trigger"] = {
168494,
194040,
},
["Coffre"] = {
168498,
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
433669,
1281682,
},
["Garrison Building Skip Construction Test"] = {
168505,
},
["Artéfact ancien"] = {
168506,
176722,
},
["Créer une cargaison de bois"] = {
168507,
169082,
},
["Remplacer l’appât"] = {
168510,
169212,
},
["Fin du taxi"] = {
168512,
},
["Impact des Arcanes"] = {
168513,
168516,
168518,
},
["Feu de tourelle"] = {
168517,
185186,
194408,
},
["Test Sentry Turret"] = {
168519,
},
["Robustesse du Façonneur"] = {
168520,
},
["Création de bois +05"] = {
168523,
},
["Création de bois +10"] = {
168524,
},
["Création de bois +20"] = {
168525,
},
["Forcer l’explosion"] = {
168528,
},
["Quête - Explosion de portail de mage, partie 2"] = {
168529,
},
["Invocation de Ka’alu la Mère Corbeau - Reshad"] = {
168530,
168567,
},
["Expulsion d’âmes"] = {
168532,
168533,
},
["Maîtrise : Surcharge élémentaire"] = {
168534,
},
["Servo-gant de méga coup de poing"] = {
168538,
},
["Fief - Forcer Plaisanteries - Garde - Danger - Cône - [Vague 2 de la phase 2 tuée] primordiaux"] = {
168546,
},
["Tourelle défensive"] = {
168549,
168550,
173498,
},
["Tourelles défensives"] = {
168551,
},
["Servo-gantelet pneumatique"] = {
168555,
168653,
},
["Envoyer évènement - Sur des ailes d’ébène terminé"] = {
168558,
},
["Vengeance des Gor’vosh"] = {
168559,
},
["On va vous protéger ! Horde"] = {
168560,
},
["Vulnérabilité à la vengeance des Gor’vosh"] = {
168561,
},
["Vengeance des Cognecendres"] = {
168564,
},
["Vulnérabilité à la vengeance des Cognecendres"] = {
168565,
},
["Voile de flammes"] = {
168566,
},
["Gangrelié"] = {
168569,
},
["Manger l’ogre"] = {
168570,
},
["Invocation de Ka’alu la Mère corbeau - Corborateur 1"] = {
168571,
},
["Flagquest 36294"] = {
168572,
},
["Invocation de Ka’alu la Mère corbeau - Corborateur 2"] = {
168573,
},
["Flagquest 36295"] = {
168574,
},
["Invocation de Ka’alu la Mère corbeau - Corborateur 3"] = {
168575,
},
["Invocation de Fouettard"] = {
168576,
},
["Gangrenchaîné"] = {
168577,
},
["Invocation de chevaucheur de corbeau 1"] = {
168580,
},
["Invocation de la corboratrice Ka’alu - Maître"] = {
168581,
},
["Invocation de chevaucheur de corbeau 2"] = {
168582,
},
["Invocation de chevaucheur de corbeau 3"] = {
168583,
},
["Invocation de Reshad"] = {
168584,
168918,
181338,
},
["Entamer la conversation : Épine contre assassin de la Lame-Ardente 001"] = {
168585,
},
["Force des Chanteguerres"] = {
168586,
168587,
},
["Lame gémissante"] = {
168590,
168591,
168592,
},
["À feu et à sang"] = {
168593,
168594,
168599,
168603,
},
["Vengeance des destructeurs"] = {
168595,
},
["Vengeance des façonneurs"] = {
168596,
},
["Play Client-Side Scene: Spirit Sight"] = {
168597,
},
["Bois +10"] = {
168600,
},
["Vulnérabilité à la vengeance des façonneurs"] = {
168601,
},
["Vulnérabilité à la vengeance des destructeurs"] = {
168602,
},
["Administrer"] = {
168609,
168610,
311013,
388502,
388504,
},
["Garrison - Attack -  Building Burning - High (Burning) Force Cast on Ground Target"] = {
168611,
},
["Invocation de Kolrigg Stoktron"] = {
168612,
},
["Invocation de Lunzul"] = {
168613,
},
["Collision du canon"] = {
168618,
168619,
279578,
279580,
},
["Ouverture d’un portail de mage"] = {
168623,
196603,
},
["Ecumeurs chanteguerres !"] = {
168626,
170185,
},
["Découpe de l’âme"] = {
168629,
},
["Soufre"] = {
168630,
168633,
168637,
168638,
},
["Arène des Epreuves : Varamhu - Aura cosmétique"] = {
168631,
},
["Totem d’air activé"] = {
168632,
},
["Désactiver les totems"] = {
168635,
},
["Couleur de vertex : rouge vif (moins affreux)"] = {
168642,
},
["Embaucher Ulna Renard"] = {
168643,
},
["Alpha Ghost Cosmetic Spawn Spell Blue"] = {
168644,
},
["Embaucher Bruma Vitepierre"] = {
168645,
176946,
},
["Sinueux"] = {
168646,
},
["Création de bois"] = {
168647,
168942,
168954,
258427,
},
["Portal Channel"] = {
168650,
},
["Regroupement de la Horde"] = {
168651,
},
["Crédit de commande d’abattage"] = {
168652,
},
["Lancer de flammes"] = {
168654,
168656,
},
["Baguette à bulles"] = {
168657,
},
["Cosmetic - Ghost"] = {
168665,
},
["Petit de foule-prairie"] = {
168668,
},
["Kirin Tor Control Aura"] = {
168673,
},
["Création d’arme"] = {
168677,
168700,
168713,
168726,
168739,
168752,
181733,
185222,
187910,
400693,
421776,
1261787,
},
["Création de bijou"] = {
168678,
168701,
168714,
168727,
168740,
168753,
181732,
185220,
240421,
242864,
252882,
254782,
400691,
421775,
1270703,
},
["Création de collier"] = {
168680,
168703,
168716,
168729,
168742,
168755,
181729,
185218,
187908,
240419,
242861,
252894,
254784,
400690,
421772,
1270707,
},
["Création d’anneau"] = {
168681,
168704,
168717,
168730,
168743,
168756,
181730,
400686,
421773,
1270706,
},
["Création de cuirasse"] = {
168688,
168711,
168724,
168737,
168750,
168763,
181722,
185209,
187900,
187912,
187920,
187928,
240412,
242856,
252891,
254641,
254642,
254645,
254775,
295729,
295823,
296159,
296313,
302790,
310973,
326782,
326785,
},
["Crachat de toile"] = {
168689,
168690,
434578,
},
["Barricade d’annihilation (Garrosh)"] = {
168692,
168693,
},
["Friandise de Roubie"] = {
168697,
168815,
},
["Invocation de Roubie"] = {
168698,
168767,
},
["Ironmarch Shot"] = {
168699,
},
["Plaisanteries des quais de Fer 01"] = {
168765,
},
["Plaisanteries des quais de Fer 02"] = {
168768,
},
["Plaisanteries des quais de Fer 03"] = {
168769,
},
["Force destructrice"] = {
168770,
175061,
},
["Etourdir les personnages-joueurs"] = {
168771,
},
["Totem de terre activé"] = {
168773,
},
["Rayon céleste, Nature"] = {
168775,
},
["Rayon céleste, Eau"] = {
168777,
},
["Plaisanteries des quais de Fer 04"] = {
168778,
},
["Rayon céleste, Feu"] = {
168779,
},
["Totem d’eau activé"] = {
168780,
},
["Totem de feu activé"] = {
168781,
},
["Ping Players"] = {
168782,
},
["Plaisanteries des quais de Fer 05"] = {
168784,
},
["Plaisanteries des quais de Fer 06"] = {
168785,
},
["Apothéose du boss"] = {
168786,
168788,
},
["Plaisanteries des quais de Fer 07"] = {
168787,
},
["Trigger Conversation"] = {
168789,
285903,
307424,
307425,
307962,
307967,
307969,
316658,
316660,
326681,
326691,
383957,
441654,
450810,
450812,
463695,
},
["Reconstruction gangrenée"] = {
168791,
},
["Cachet de Poigne de la mort"] = {
168793,
},
["Tome de Transfert"] = {
168795,
},
["Livre de forme de vol"] = {
168796,
},
["Parchemin de Toucher fatal"] = {
168797,
},
["Recueil du voleur à la tire"] = {
168798,
},
["Tablette de Loup fantôme"] = {
168799,
},
["Grimoire de Conversion des démons"] = {
168800,
},
["Manuel de Bond héroïque"] = {
168801,
},
["Le Libram du geôlier"] = {
168802,
},
["Codex d’ascension"] = {
168803,
},
["Vines Cosmetic Channel"] = {
168807,
},
["Roubie rentre chez lui"] = {
168813,
},
["Sujet : Kimzee Sifflepince"] = {
168816,
171588,
},
["Summon - Buring Blade Assassin 003"] = {
168817,
},
["Toxines de dionée"] = {
168827,
168829,
},
["Force Cast - Summon Burning Blade Assassin 003"] = {
168830,
},
["Courage de l’ivresse"] = {
168832,
},
["[DND]Stacked The Deck"] = {
168834,
177839,
178541,
178542,
183895,
},
["Étoffe de trame-sort"] = {
168835,
169669,
},
["Broderie en trame-sort"] = {
168836,
168864,
},
["Mantelet en trame-sort"] = {
168837,
},
["Capuche en trame-sort"] = {
168838,
},
["Jambières en trame-sort"] = {
168839,
},
["Gants en trame-sort"] = {
168840,
},
["Robe en trame-sort"] = {
168841,
},
["Brassards en trame-sort"] = {
168842,
},
["Mules en trame-sort"] = {
168843,
},
["Ceinture en trame-sort"] = {
168844,
},
["Cape puissante en trame-sort"] = {
168845,
},
["Cape agile en trame-sort"] = {
168846,
},
["Cape brillante en trame-sort"] = {
168847,
},
["Sac en trame-sort"] = {
168848,
},
["Tapis rampant"] = {
168850,
169952,
},
["Tapis volant miniature"] = {
168851,
},
["Capuche somptueuse"] = {
168852,
},
["Robe somptueuse"] = {
168853,
},
["Jambières somptueuses"] = {
168854,
},
["Essence de trame-sort"] = {
168855,
},
["Essence de trame-sort supérieure"] = {
168856,
},
["Les dés sont pipés"] = {
168857,
168899,
},
["Terrasse de l’Aube"] = {
168858,
},
["Terrasse Souffle-Bise"] = {
168859,
},
["Retirer 5 fragments"] = {
168860,
},
["Dummy Aura - Garrison Attack 001"] = {
168862,
},
["Cancel Dummy Aura - Dummy Aura - Garrison Attack 001"] = {
168863,
},
["Appât à griffe carapalune"] = {
168868,
},
["Suppression de clone"] = {
168869,
},
["Cosmetic Attack Loop"] = {
168872,
},
["Cosmetic - Shoot C"] = {
168875,
},
["Cosmetic - HoldRifle and Shoot C"] = {
168876,
},
["Dummy Aura - Garrison attack fires on"] = {
168882,
},
["Cancel Dummy Aura - Dummy Aura - ON Garrison attack fires"] = {
168884,
},
["Bouclier élémentaire activé"] = {
168886,
},
["Soie acide"] = {
168892,
168893,
},
["Cosmetic - Love is in the Air Heart State"] = {
168896,
233822,
},
["Canalisation du rituel de Krikka"] = {
168898,
},
["Portail : Bouclier-des-Tempêtes"] = {
168900,
176246,
176247,
},
["Portal Effect: Stormshield"] = {
168901,
176245,
},
["Portal Effect: Warspear"] = {
168904,
176241,
},
["Spores de Feu"] = {
168905,
},
["Spores de Givre"] = {
168906,
},
["Forcer l’invocation de Reshad"] = {
168919,
},
["Invocation de Percy"] = {
168920,
},
["Forcer l’invocation de Percy"] = {
168921,
},
["Invocation de garde-serres"] = {
168924,
},
["Invocation de garde-serres (forcer l’incantation)"] = {
168925,
},
["Coup de pied tactique"] = {
168930,
169413,
401065,
401067,
401069,
},
["Bolas explosives"] = {
168931,
168932,
168946,
168953,
321294,
321295,
321375,
330555,
},
["Brume empoisonnée"] = {
168933,
463833,
463837,
},
["Justice pour Thrall : fin de la cinématique 01 - Soins complets"] = {
168934,
},
["Cosmetic Flame Thrower"] = {
168937,
177621,
},
["Lame fracassante"] = {
168939,
168955,
169073,
172538,
172891,
207057,
},
["Séïsme massif"] = {
168940,
},
["Aimed Shot Copy"] = {
168941,
},
["Faveur du chef"] = {
168947,
},
["Larry Test Polymorph Saberon"] = {
168949,
},
["Violent Crash Visual"] = {
168951,
},
["Cinématique d’entrée dans le portail"] = {
168956,
},
["Cristal de défense aérienne"] = {
168958,
169398,
169399,
169458,
169459,
169496,
170921,
},
["Totem de terre sacré"] = {
168960,
168962,
168972,
},
["Cosmetic - Cauldron"] = {
168966,
178564,
},
["Invocation de citoyen"] = {
168973,
},
["Crash de zeppelin"] = {
168974,
},
["Bébé phoque"] = {
168977,
},
["Reshad"] = {
168978,
},
["Décharge démoniaque"] = {
168985,
},
["Butin de récompense"] = {
168990,
},
["Ping Aggra"] = {
168991,
},
["Pas de repli"] = {
168992,
},
["Mort du guerrier"] = {
168993,
},
["Champ démoniaque"] = {
168995,
173604,
173714,
173795,
173885,
175168,
177959,
},
["Firestorm V2 Periodic"] = {
168996,
},
["Ping des héros de la Horde"] = {
169003,
169337,
},
["Etoile de Fer"] = {
169005,
169006,
},
["Fel Meteor"] = {
169008,
182577,
187129,
},
["Explosion de feu gangrenée"] = {
169017,
169019,
222570,
222571,
239759,
239760,
240456,
240457,
242356,
242357,
},
["Déflagration d’ombreflamme"] = {
169020,
184724,
184725,
407290,
},
["Invocation d’un familier de gangrefeu"] = {
169021,
178577,
},
["Invocation d’un familier d’ombreflamme"] = {
169026,
178578,
},
["Invocation d’un familier ardent"] = {
169027,
178576,
},
["Prototype de Bécane de mekgénieur"] = {
169029,
},
["Siège éjectable explosif"] = {
169032,
},
["Parachute de siège éjectable"] = {
169034,
},
["Prototype de Mécabécane"] = {
169037,
},
["Grandes bottes rochenoires"] = {
169041,
},
["Éruption d’étoiles de Fer"] = {
169045,
169066,
169067,
},
["Bombe nocive"] = {
169048,
169058,
169059,
175647,
175650,
175657,
},
["Porte des bombes nocives"] = {
169049,
},
["Porte des bombes fumigènes"] = {
169050,
},
["Porte des bombes psychiques"] = {
169051,
},
["Tracking Quest - Garrison Attack - Hide old Baros / Thorn / Brightstone"] = {
169052,
},
["Porte des bombes éclairantes"] = {
169053,
},
["Clear Tracking Quest- Garrison Attack - Hide old Baros / Thorn / Brightstone"] = {
169054,
},
["Trigger Multi Spells - Cancel Dummy Auras - Abandon Q36160 (Every Rose has its Thorn)"] = {
169055,
},
["Complete Quest - Tracking Quest - Garrison Attack - See NEW Brightstone, Wolf Thorn"] = {
169057,
},
["Annuler Désigné pour mourir"] = {
169065,
},
["Cosmetic - Archaeology"] = {
169068,
},
["Run to Group Credit"] = {
169070,
},
["Annulation du barrage"] = {
169072,
},
["Dummy Test"] = {
169074,
},
["Pignon autobloquant de Grasmaillon"] = {
169076,
},
["Bitoniau mirifique de Morden"] = {
169077,
},
["Pièces de gyro-ressort"] = {
169080,
178242,
},
["Peintures de guerre"] = {
169081,
178240,
208154,
},
["Éclat lumineux"] = {
169091,
},
["Cristal temporel"] = {
169092,
178241,
},
["Fureur du vent"] = {
169095,
},
["Fureur du Feu"] = {
169096,
},
["Fureur de la Terre"] = {
169097,
},
["Fureur de l’Eau"] = {
169098,
},
["Impact de poison – poitrine"] = {
169099,
},
["Sang vivifiant"] = {
169101,
169102,
169214,
176138,
},
["Haut fait Bowling"] = {
169103,
169104,
169105,
},
["Soie d’araignée"] = {
169107,
169109,
169111,
169114,
169115,
169116,
},
["Dommages collatéraux"] = {
169108,
169110,
},
["Fontaine de vie"] = {
169120,
169121,
169123,
279875,
337209,
},
["Genèse"] = {
169124,
169126,
169390,
169613,
173537,
173539,
175974,
175975,
175976,
175977,
175978,
175979,
175980,
177548,
1302255,
},
["Genèse de flagellants"] = {
169125,
337558,
337559,
337560,
337561,
337562,
344784,
},
["Jambes sauteuses"] = {
169133,
169137,
169138,
},
["Résidu de goinfre bondissant"] = {
169134,
},
["Goinfre bondissant"] = {
169135,
},
["Saut d’anachorète"] = {
169139,
},
["Création d’échelle de corde"] = {
169141,
},
["Rope Ladder Visual"] = {
169142,
},
["Ashran Zone Aura"] = {
169143,
},
["Bienvenue à A’shran"] = {
169144,
169146,
},
["Portail de Hurlevent"] = {
169147,
},
["Plongeon putride"] = {
169148,
169149,
169150,
},
["Aiguillonneur électrifié"] = {
169152,
},
["Invocation de filou d’ombreflamme"] = {
169153,
},
["Invocation d’un entourloupeur de gangrefeu"] = {
169154,
},
["Invocation d’un entourloupeur ardent"] = {
169155,
},
["Souffle démoniaque"] = {
169159,
169184,
169185,
173208,
173209,
176337,
176339,
},
["Jeremy's Test Everywhere Spell"] = {
169160,
},
["Blessé et allongé"] = {
169161,
},
["Le joueur blesse Main-Noire"] = {
169162,
},
["Frappe venimeuse"] = {
169170,
169171,
169172,
215319,
278090,
317443,
1302841,
1302843,
1307185,
},
["Scène de frappe de magnaron"] = {
169173,
},
["Forcer le joueur à achever Main-Noire"] = {
169176,
},
["Coup colossal"] = {
169179,
169755,
169756,
175964,
175973,
},
["Scène de sortie ogronne"] = {
169181,
},
["Gaz empoisonné"] = {
169182,
169186,
171871,
175187,
},
["Objet en cuir 1"] = {
169193,
},
["Objet en cuir 2"] = {
169194,
},
["Fouille du corps"] = {
169195,
207577,
207590,
263761,
346768,
},
["Tour d’annihilation D"] = {
169198,
169199,
},
["Lâcher de loups épineux"] = {
169200,
},
["Dummy Aura - Garrison Attack 002"] = {
169210,
},
["Cancel Dummy Aura - Dummy Aura - Garrison Attack 002"] = {
169211,
},
["Seed Tender Tomen - Sale"] = {
169213,
},
["Jeune guettemort"] = {
169220,
},
["Appel de Casse-Gueule"] = {
169222,
},
["Haut fait - Vérification de Militariste, Expansionniste"] = {
169226,
169227,
},
["Ping Durotan Finale"] = {
169228,
},
["Puissance de la Horde"] = {
169230,
},
["Prison temporelle"] = {
169235,
},
["Headbutt (Cosmetic)"] = {
169236,
169238,
169239,
},
["Shaman Kill Summoned Combatant"] = {
169242,
169243,
169245,
},
["Invocation - Azuka Lames-Furieuses"] = {
169244,
},
["Consommer"] = {
169246,
169248,
169249,
171769,
173522,
174133,
174145,
174146,
174147,
174395,
175517,
176260,
194995,
215177,
302225,
329460,
329468,
329475,
329624,
329637,
331232,
331304,
332863,
334522,
334523,
334527,
334546,
334553,
337924,
337926,
339707,
339708,
},
["Cosmetic: Dummy Aura - See Azuka Bladefury"] = {
169252,
},
["Cancel Dummy Aura - Cosmetic: Dummy Aura - See Azuka Bladefury"] = {
169253,
},
["Drapeau de bottes de Tanaan"] = {
169254,
},
["Drapeau d’anneau de Tanaan"] = {
169255,
},
["Drapeau de mains de Tanaan"] = {
169256,
},
["Drapeau de poignets de Tanaan"] = {
169257,
},
["Pousse d’une arbolame"] = {
169265,
169266,
169306,
169320,
},
["Défibrillateur 9000-XL en surcharge"] = {
169268,
},
["Parcours de toile"] = {
169271,
169293,
},
["Invocation des gardiens de la Horde"] = {
169273,
169349,
169351,
169358,
169359,
169360,
169361,
},
["Géode de puissance"] = {
169281,
172062,
},
["Demolisher Volley Cosmetic"] = {
169282,
169285,
169286,
},
["Bête brulée"] = {
169283,
},
["Croissance revitalisante"] = {
169287,
},
["Generic Tracking Aura [INTERNAL ONLY]"] = {
169289,
169290,
},
["Armure exosquelette pneumatique"] = {
169292,
},
["Portail : Fer-de-Lance"] = {
169294,
176243,
176244,
},
["Garrison - Attack - Primals - Spawn Plant Aura"] = {
169299,
},
["Garrison - Attack - Primals - Spawn Plant Visual Aura GetHit"] = {
169301,
},
["Etourdir Durotan"] = {
169305,
169450,
},
["Garrison - Attack - Primals - Spawn Plant Visual Spawn"] = {
169313,
},
["Forcecast Summon Orc Ancestor"] = {
169315,
},
["Lancer le premier sort de divination de Khadgar"] = {
169316,
},
["Invocation d’ancêtre orc"] = {
169321,
},
["Descendre - Rayon"] = {
169326,
},
["Invocation d’ancien ogre"] = {
169327,
},
["Invocation d’arakkoa fantomatique"] = {
169328,
},
["Forcecast Ghostly Arakkoa Ancestor"] = {
169329,
},
["Forcecast Summon Ancient Ogre"] = {
169330,
},
["Coup de terre"] = {
169331,
169332,
},
["Justice pour Thrall : Garrosh feint la mort"] = {
169333,
},
["Récupération d’armure"] = {
169335,
},
["Gangrebalise"] = {
169338,
},
["Toucher fatal"] = {
169340,
337296,
394123,
450832,
},
["Frappe victorieuse"] = {
169344,
},
["Pilier gangrené"] = {
169350,
},
["Pointe gangrenée"] = {
169352,
169354,
169362,
169364,
169377,
171239,
171240,
171241,
171243,
199104,
203330,
203331,
203335,
203338,
204075,
218146,
218311,
218322,
218335,
233219,
240107,
240109,
240222,
240224,
240225,
243163,
248696,
248697,
248701,
248702,
},
["Desi et Groopy les aventuriers"] = {
169353,
},
["Fleur des chants"] = {
169355,
},
["Sérénade de fleur-de-chant pure"] = {
169356,
},
["Garrison - Attack - Primals - Vines attacking Structure"] = {
169357,
},
["Kill Credit and Summon Conversation Bunny"] = {
169363,
},
["Bénédiction des Naaru"] = {
169365,
186555,
},
["Garrison - Attack - Primals - Vines on Structure"] = {
169366,
},
["Bouclier de roche"] = {
169372,
169373,
172038,
226236,
226237,
452546,
},
["La classe"] = {
169374,
1227993,
},
["Aiguillon venimeux"] = {
169376,
256468,
270831,
366418,
},
["Mordeurs boguelins"] = {
169378,
},
["Boulder Shield Visual"] = {
169379,
169380,
169381,
},
["Salve gazeuse"] = {
169382,
169383,
},
["Create Conversation"] = {
169385,
186024,
187071,
188428,
195372,
195397,
195428,
195430,
195432,
195433,
195434,
195435,
195444,
195445,
198029,
199582,
199662,
199689,
199690,
200808,
200810,
200836,
200838,
200839,
200840,
200841,
201108,
201214,
201224,
201328,
201582,
201586,
201673,
201677,
202023,
202389,
202417,
202683,
203664,
203665,
203680,
204302,
204864,
204865,
204956,
205335,
206510,
206519,
206637,
206771,
206857,
206873,
206874,
206991,
207037,
207045,
207085,
207091,
207110,
207113,
207122,
207207,
207268,
207423,
207676,
207762,
207870,
207941,
208376,
208383,
208388,
208459,
208460,
208468,
208469,
208471,
208472,
208473,
208475,
209468,
209473,
209800,
209801,
209802,
209803,
209804,
209805,
209806,
209807,
209808,
210388,
210492,
210494,
210498,
210639,
210646,
210720,
210789,
210790,
210791,
210825,
210831,
210848,
211016,
211017,
211018,
211019,
211028,
211029,
211032,
211034,
211046,
211097,
211113,
211220,
211256,
211354,
211566,
212118,
212119,
212250,
212251,
212252,
212253,
212254,
214412,
214469,
214614,
214632,
214636,
214731,
214732,
214734,
214832,
214875,
214895,
214896,
214897,
214898,
214899,
214900,
214901,
215098,
215100,
215101,
215102,
215103,
215104,
215105,
215109,
215110,
217860,
217861,
228573,
251251,
268084,
275604,
275740,
281319,
281320,
281324,
281326,
290663,
290664,
290674,
290675,
290676,
290677,
290678,
290679,
334179,
},
["Libérer sculpte-pierre"] = {
169386,
},
["Chapeau d’Apprenti magicien"] = {
169394,
},
["Invocation de Kairoz (Boss)"] = {
169396,
},
["Téléportation du sculpte-pierre"] = {
169397,
},
["Placer"] = {
169400,
178402,
223976,
230153,
235042,
241513,
242610,
260288,
265309,
334681,
},
["Frappe de gronnlin"] = {
169401,
169402,
},
["Pierre de sang"] = {
169403,
169404,
169405,
169406,
169407,
169408,
169409,
169410,
169411,
169412,
169596,
169604,
207711,
207757,
209984,
211664,
211682,
1218128,
1224133,
},
["Triple attaque"] = {
169418,
169424,
169577,
169579,
176292,
176293,
},
["Explosion de brise-siège"] = {
169419,
169420,
169423,
288372,
288374,
288377,
288379,
288380,
},
["Revendication"] = {
169421,
169422,
169455,
169457,
179988,
179989,
182310,
187380,
187381,
188391,
269033,
269035,
274140,
276746,
276747,
1233250,
},
["Missile de brise-siège"] = {
169427,
},
["Viande 1"] = {
169434,
},
["Viande 2"] = {
169435,
},
["REUSE"] = {
169436,
169439,
169440,
169442,
169446,
179295,
200239,
233282,
236418,
256010,
284473,
288127,
292109,
301486,
360723,
360731,
360732,
360735,
360736,
360739,
360741,
367495,
438009,
443939,
445743,
445749,
470395,
1244523,
1261247,
1271435,
1293121,
1293317,
1293324,
1293860,
1293861,
1293862,
1293865,
1295906,
1311814,
1312151,
},
["Objet en fourrure 1"] = {
169437,
},
["Objet en fourrure 2"] = {
169438,
},
["Éruption nocive"] = {
169445,
174921,
175997,
177145,
},
["Ailes de l’ombre"] = {
169451,
},
["Piège de Fer amélioré"] = {
169454,
180610,
},
["Piège de Fer mortel"] = {
169456,
180606,
},
["Libérer les frères et sœurs du clan : invocation de loup de givre - échelle x1"] = {
169460,
},
["Libérer les frères et sœurs du clan : invocation de loup de givre - échelle x1,25"] = {
169461,
},
["Libérer les frères et sœurs du clan : invocation de villageois de Wor’gol"] = {
169462,
},
["Libérer les frères et sœurs du clan : invocation de villageoise de Wor’gol"] = {
169463,
},
["Missive de la Légion ardente"] = {
169464,
172969,
172970,
172971,
172972,
172973,
172974,
172975,
172976,
172977,
172978,
172980,
},
["Garrison - Attack - Primals - Spawn Plant Aura, Vine"] = {
169467,
},
["Invocation de Khadgar - Améliorer l’anneau"] = {
169473,
},
["Détruire le canon"] = {
169474,
},
["Toucher de l’ombre"] = {
169476,
170216,
177950,
259998,
279253,
},
["Fait un somme"] = {
169479,
},
["Flammes d’Azuka"] = {
169485,
169578,
169625,
},
["Rencontre avec Hataaru"] = {
169487,
},
["Gueule d’acier"] = {
169488,
},
["Fusées d’appoint gobelines"] = {
169489,
169490,
},
["Dévorer l’essence"] = {
169491,
184773,
184777,
187042,
198251,
299499,
299504,
328864,
333612,
333616,
333619,
367428,
394333,
394334,
422277,
424367,
455649,
455651,
1215999,
1216000,
1216002,
},
["Baigné de sang"] = {
169492,
},
["Feuilles vivantes"] = {
169494,
169495,
169497,
},
["Cri assourdissant"] = {
169498,
191527,
330711,
330712,
330713,
336005,
345936,
},
["Scène de foule"] = {
169501,
},
["Parler à Gurgthock"] = {
169505,
179941,
},
["Kill Credit: Damek Bloombeard"] = {
169506,
},
["Puissance du sang"] = {
169507,
},
["Imprégner l’étoffe"] = {
169508,
170566,
},
["Commencer l’Épreuve de la Foi"] = {
169509,
},
["Spawn Check"] = {
169510,
},
["Rencontre avec Tuulani"] = {
169511,
},
["Garrison - Primals - Spawn Plant - Summon Podling, melee"] = {
169513,
},
["Garrison - Primals - Spawn Plant - Summon Podling, missile"] = {
169514,
},
["Perturber l’enchantement de givre"] = {
169515,
},
["Invocation de Torag Fureur-de-Pierre"] = {
169517,
},
["Barrage de poison"] = {
169519,
169522,
270507,
270508,
449888,
449889,
},
["Garrison - Attack - Victory - Alliance - High"] = {
169564,
},
["Garrison - Attack - Victory - Alliance - Medium"] = {
169565,
},
["Garrison - Attack - Victory - Alliance - Low"] = {
169566,
},
["Lancer de graine"] = {
169567,
},
["Frappe d’onde explosive"] = {
169569,
},
["Fief - Attaque - Primordiaux - Explosion de feuilles"] = {
169573,
},
["Annihilation d’armure"] = {
169581,
},
["Fracas d’enchantement"] = {
169582,
},
["Flèche rouge"] = {
169583,
},
["Aiguillons dentés"] = {
169584,
},
["Du Voile Terokk au guet de la Serre"] = {
169588,
},
["Fonte réussie"] = {
169589,
},
["Cri tonitruant"] = {
169590,
177150,
},
["Arrivée de Maraad"] = {
169591,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 2 Wave 2 Killed] Breakers"] = {
169592,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 2 Wave 1 Killed] Primals"] = {
169594,
},
["Rencontre avec Maraad"] = {
169600,
169646,
},
["Réprimander"] = {
169601,
},
["Dragon"] = {
169605,
},
["Massue argentée"] = {
169606,
},
["Éclaireur expérimenté"] = {
169607,
},
["Récupération rapide"] = {
169608,
169647,
391368,
},
["Survivant"] = {
169612,
1306651,
},
["Belligérant"] = {
169616,
177374,
178854,
178856,
178857,
178858,
},
["Dernière porte - Horde"] = {
169620,
},
["Garrison - Attack - Primal - Spawn Plant - Trigger Thornbloom"] = {
169624,
},
["Jouer la scène de la Porte des ténèbres"] = {
169627,
},
["Danse de l’ombre"] = {
169629,
169630,
185313,
185422,
394029,
394929,
},
["Roi de la colline"] = {
169633,
},
["Garrison - Attack - Victory - No Buildings Damaged"] = {
169636,
},
["Garrison - Attack - Victory - No Buildings Damaged - Primals"] = {
169637,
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
["Garrison - Attack - Primal - Spawn Plant - Trigger Thornbloom (Self)"] = {
169645,
},
["Garrison - Attack - Victory - Ecology Primals"] = {
169648,
},
["Garrison - Attack - Victory - Ecology Breakers"] = {
169649,
},
["Sur une monture"] = {
169650,
227584,
244457,
261963,
270265,
375372,
1229466,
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
["Betsi Boumpanier"] = {
169654,
},
["Garrison - Attack - Victory - Ecology Ogre"] = {
169655,
},
["Garrison - Attack - Victory - Ecology Shadow Council"] = {
169656,
},
["Sujet : Phylarque le Verpérenne"] = {
169659,
169661,
169663,
169664,
},
["Introduction de Garrosh - Horde"] = {
169660,
},
["Reverse Cast Ride Yrel"] = {
169662,
},
["Bouclier de flamme"] = {
169665,
},
["Microdéfenseur draeneï"] = {
169666,
},
["Fel Lava Pillar Cosmetic"] = {
169682,
181298,
195751,
208435,
},
["Lancer de chakram"] = {
169687,
169689,
169690,
},
["Puissance brûlante"] = {
169691,
169698,
169700,
},
["Elekk entier cuit à la cocotte"] = {
169692,
},
["Corgi du magma"] = {
169695,
},
["Steak d’elekk mariné"] = {
169697,
},
["Entrecôte d’elekk relevée"] = {
169701,
},
["Southshore Mob Scaling Aura"] = {
169704,
},
["Grincheux"] = {
169710,
},
["Camouflage de Phylarque"] = {
169713,
},
["Ronceflore envahissante"] = {
169715,
},
["Cosmetic: Dummy Aura - See Thrall Static 002"] = {
169717,
},
["COUPS DE TÊTE !"] = {
169720,
169721,
},
["Explosion volcanique"] = {
169722,
402831,
406792,
465097,
465225,
465229,
465234,
},
["Sol volcanique"] = {
169723,
169724,
397505,
},
["Salve d’explosions de lave"] = {
169725,
},
["Summon - Thrall (Running deeper into Blasted Lands)"] = {
169726,
},
["Trigger Multi Spell - Breadcrumb (Deeper into the Blasted Lands)"] = {
169727,
},
["Apparition de primordial"] = {
169728,
},
["Éclat creux de la Montagne"] = {
169729,
},
["Rossée brutale"] = {
169733,
},
["Cosmetic: Dummy Aura - See Maraad Static 002"] = {
169735,
},
["Summon - Maraad (Running deeper into Blasted Lands)"] = {
169738,
},
["Trigger Multi Spell - Breadcrumb (Deeper into the Blasted Lands) (Maraad)"] = {
169739,
},
["Contrôlé par les spores"] = {
169743,
},
["Invocation de Khadgar - Jeu de divination"] = {
169745,
},
["Contagion de spores"] = {
169747,
169828,
169829,
},
["Invocation de Deema"] = {
169748,
},
["Canalisation solaire"] = {
169751,
170594,
},
["Poigne pieuse"] = {
169754,
},
["Cible d’élimination"] = {
169759,
},
["Déverrouillage de coffre de fournitures de l’Alliance"] = {
169760,
},
["Déverrouillage de coffre de fournitures de la Horde"] = {
169761,
178292,
},
["Téléportation : quais de Fer"] = {
169763,
},
["Téléportation : Auchindoun"] = {
169764,
},
["Téléportation : Orée-du-Ciel"] = {
169765,
},
["Téléportation : dépôt de Tristerail"] = {
169766,
},
["Téléportation : avant-poste envahi par la végétation"] = {
169767,
},
["Téléportation : terres sacrées d’Ombrelune"] = {
169768,
396131,
},
["Téléportation : sommet du pic Rochenoire"] = {
169769,
},
["Téléportation : Cognefort"] = {
169770,
},
["Téléportation : fonderie des Rochenoires"] = {
169771,
},
["Annuler la téléportation"] = {
169772,
169773,
169977,
169978,
288948,
369233,
369234,
369235,
},
["Camouflage de D’kaan"] = {
169774,
},
["Cosmetic - HoldBow and Shoot B"] = {
169777,
},
["Cosmetic - Shoot Arrow"] = {
169778,
169782,
169913,
},
["Entaille à la jambe"] = {
169779,
},
["Cosmetic - HoldBow and Shoot C"] = {
169780,
},
["Cosmetic - HoldBow and Shoot A"] = {
169781,
},
["Groupe"] = {
169785,
247167,
},
["Attaquer la menace principale"] = {
169791,
},
["L’épreuve des Champions : abandon"] = {
169794,
},
["Rattraper la téléportation"] = {
169795,
},
["Fissure gangrenée"] = {
169797,
169798,
197542,
197573,
197574,
197589,
197765,
197776,
200586,
200587,
212269,
215092,
218885,
218960,
223637,
},
["Téléportation sous l’ascenseur"] = {
169799,
169800,
},
["Agrandissement de 300%"] = {
169802,
},
["Copier l’image sur la cible"] = {
169817,
},
["Spore Image Spawn Spell"] = {
169818,
169819,
169820,
169821,
169822,
169884,
},
["Mage de Feu"] = {
169830,
},
["Mage de Givre"] = {
169831,
},
["Mage des Arcanes"] = {
169832,
},
["Lancer de spores"] = {
169834,
169835,
169836,
169837,
169838,
},
["Explosion de lave gangrenée"] = {
169846,
},
["Morsure du gel"] = {
169847,
169848,
169850,
},
["Récupération de possessions"] = {
169853,
},
["Infection de spores"] = {
169854,
1280873,
1280874,
1280877,
},
["Possessions sha’tari"] = {
169855,
175616,
},
["Spores flottantes"] = {
169856,
169877,
},
["Invocation du Dr Hadley Ricard"] = {
169857,
},
["Invocation de boguelins - 0"] = {
169864,
},
["Mal de la transformation"] = {
169869,
},
["Aura du Vide noir"] = {
169870,
},
["Explosion de Vide (soi-même)"] = {
169871,
},
["Invocation de Cornichon"] = {
169875,
},
["Cosmetic Void Omni"] = {
169882,
},
["Morsure de l’ombre"] = {
169883,
270599,
278732,
285239,
287974,
313929,
360861,
360874,
1217881,
1231356,
1231366,
1293101,
1296896,
},
["Evolution de spores"] = {
169885,
169886,
169887,
169888,
169889,
169890,
169891,
},
["Œil omnivoyant"] = {
169902,
185295,
},
["Barricade d’annihilation (Alliance)"] = {
169904,
},
["Barricade d’annihilation (Garrosh) (Alliance)"] = {
169907,
},
["Tour d’annihilation A (Alliance)"] = {
169908,
},
["Tour d’annihilation B (Alliance)"] = {
169909,
},
["Tour d’annihilation D (Alliance)"] = {
169910,
},
["Demolisher Volley Alliance Cosmetic"] = {
169911,
169912,
},
["On va vous protéger ! Alliance"] = {
169914,
},
["Dernière porte - Alliance"] = {
169921,
},
["Introduction de Garrosh - Alliance"] = {
169922,
},
["Forge de Draenor"] = {
169923,
263009,
264444,
264445,
},
["Couture de Draenor"] = {
169924,
264626,
264627,
},
["Travail du cuir de Draenor"] = {
169925,
264588,
264589,
},
["Joaillerie de Draenor"] = {
169926,
264544,
264545,
},
["Tient la viande"] = {
169927,
},
["Supplanter le rayon d’interaction - 10 mètres"] = {
169928,
},
["Balayage chancelant"] = {
169929,
169930,
277482,
},
["Apparition d’éclats de Tectus"] = {
169931,
},
["Regroupement de l’Alliance"] = {
169934,
},
["Défenseur muté"] = {
169935,
},
["Bâton d’Orukai"] = {
169936,
},
["Etourdir Yrel"] = {
169937,
},
["Ping Alliance Heroes"] = {
169938,
},
["Ping Yrel Finale"] = {
169939,
},
["Phases de nettoyage"] = {
169940,
},
["Ping Yrel"] = {
169941,
},
["Flot gangrené"] = {
169943,
},
["Bâton d’Oru’kai"] = {
169944,
},
["Agrandissement fongique"] = {
169945,
},
["Fief - Attaque - Lumière ambiante - Primordiaux"] = {
169948,
},
["Raid de Cognefort - Fureur terrestre - Apparition de nuage de poussière"] = {
169949,
},
["Scène : fuite de l’exterminateur Lemmy"] = {
169950,
},
["Invocation de Penny"] = {
169953,
172890,
},
["Tient une pique"] = {
169954,
},
["Invocation du cerveau fongique"] = {
169955,
},
["Anchorite's Rise Kill Credit"] = {
169956,
169957,
169959,
169960,
169961,
},
["Munitions de la Horde de Fer"] = {
169964,
},
["Détruire la cosse de pollen"] = {
169965,
},
["Attraction temporelle"] = {
169970,
},
["Perturbation temporelle - Cible d’enchantement"] = {
169973,
},
["Entrer dans la Taupe mécanique"] = {
169974,
169975,
169983,
170105,
170110,
176639,
176641,
},
["Puissance de l’Alliance"] = {
169976,
},
["Invocation de gardien - Alliance"] = {
169979,
169980,
169982,
169984,
169985,
169986,
169988,
},
["Sujet : amiral Taylor"] = {
169987,
169991,
},
["Perturbation temporelle - Incantation d’enchantement"] = {
169990,
},
["Anomalie temporelle d’Orukai"] = {
169996,
},
["Garrison - Attack - Primals - Mutated Defender Start"] = {
169999,
},
["Cosmetic Ice Thrower"] = {
170002,
},
["Invocation de Lok’lub"] = {
170004,
170005,
170006,
},
["Cosmetic Frozen Wolves"] = {
170008,
},
["Prisonnier"] = {
170010,
252803,
253048,
259703,
272512,
316908,
325639,
325699,
325704,
413100,
},
["Cristal d’âme"] = {
170011,
171966,
},
["Manger le fruit"] = {
170013,
1285000,
},
["Pollen de bulbrillant"] = {
170016,
170017,
170018,
170348,
170349,
},
["Gorgrond - Vine Obstacle - A - Force Cast on Vehicle"] = {
170026,
},
["Invocation de Duna"] = {
170031,
},
["Fleur du lion d’or"] = {
170033,
170043,
170075,
},
["Évasion de Phylarque"] = {
170034,
},
["Rayon d’orbe de rituel de sang"] = {
170044,
187398,
},
["Garrison - Attack - Primals - Mutated Defender Dies"] = {
170045,
},
["TEST Logging (NEW VISUAL)"] = {
170048,
},
["Azuka"] = {
170050,
170056,
},
["Invocation de Glirin"] = {
170051,
172892,
},
["Interstitiel de dynamite"] = {
170055,
},
["Horde 01 Currency Turn-in Everything"] = {
170057,
},
["Supplanter le rayon d’interaction - 7 mètres"] = {
170060,
},
["Charge enflammée"] = {
170061,
170063,
170067,
170068,
174873,
174874,
174875,
174876,
455894,
},
["Supplanter le rayon d’interaction - 6 mètres"] = {
170064,
},
["Supplanter le rayon d’interaction - 8 mètres"] = {
170065,
},
["Supplanter le rayon d’interaction - 9 mètres"] = {
170066,
},
["Canalisation de rune"] = {
170070,
170071,
170072,
170073,
184862,
209164,
216329,
216473,
216475,
216849,
216850,
216851,
216852,
216856,
217911,
217913,
217914,
},
["Rune d’incarcération du fort Pourpre"] = {
170076,
},
["Invocation de souche"] = {
170079,
258413,
},
["Invocation de matelot"] = {
170082,
279111,
287763,
},
["Pollen d’orchidée de feu"] = {
170083,
170084,
170085,
},
["Connaissances éprouvées par le temps"] = {
170086,
},
["Effet de statue"] = {
170087,
186895,
187967,
1280251,
},
["Chaîne de Durn - Droite"] = {
170088,
171392,
},
["General Trigger 5"] = {
170089,
258642,
321879,
},
["Forcer l’invocateur à déclencher l’évènement"] = {
170090,
},
["Chaîne de Durn - Libérée"] = {
170093,
},
["Invocation de Kimzee"] = {
170096,
},
["Course du contrebandier !"] = {
170097,
170108,
},
["Invocation de voiture de sport"] = {
170100,
457968,
},
["Transition de Kimzee"] = {
170101,
},
["Sceptre d’Oru’kai"] = {
170103,
},
["Anomalie de givre d’Orukai"] = {
170104,
},
["Sceptre d’Orukai"] = {
170106,
},
["Chaîne de Durn - Gauche"] = {
170112,
},
["Screen Effect Test - For Tina"] = {
170113,
},
["Traînée brûlante"] = {
170114,
170118,
170772,
},
["Aura de visée invisible"] = {
170115,
},
["Durn écrase les Orcs"] = {
170130,
},
["Poire draenique"] = {
170131,
},
["Enforce LOD 1"] = {
170133,
},
["Enforce LOD 2"] = {
170134,
},
["Poussière de gemmes"] = {
170140,
},
["Aura de suivi de Duna"] = {
170142,
},
["Examen de Bloc de glace"] = {
170144,
},
["Huile de lame de l’ombre"] = {
170145,
},
["Generic - Scale NPC by -50%"] = {
170147,
},
["Perturber l’incantation de l’enchantement de givre"] = {
170149,
},
["Animation de destruction de rocher"] = {
170151,
172371,
},
["Explosion de lame de l’ombre"] = {
170152,
},
["Gelée de lave"] = {
170153,
},
["Racine de Durn"] = {
170154,
},
["Canalisation de glace"] = {
170157,
348147,
348148,
351837,
351838,
352843,
354476,
354573,
354574,
355060,
},
["Nourrir les loups du Vide"] = {
170158,
170168,
},
["Lécher"] = {
170159,
256350,
259235,
444946,
},
["Duna retourne voir le père"] = {
170160,
},
["Spore Colony Cosmetic"] = {
170165,
170166,
170172,
},
["Disparition de Duna"] = {
170167,
},
["Ancien pétrifié"] = {
170169,
},
["Paré pour le déchiquetage"] = {
170174,
},
["Canalisation fracassante"] = {
170175,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 3 Intro] Primals"] = {
170179,
},
["Connaissances sur le temps froid"] = {
170184,
},
["Pilote de Visée mortelle"] = {
170186,
},
["Invocation de Khadgar - Amélioration de l’anneau"] = {
170197,
170589,
},
["Proximité du sanctuaire"] = {
170198,
},
["Pacte d’échange"] = {
170200,
},
["Coup sinistre"] = {
170201,
},
["Aura de givre d’Oru’kai"] = {
170203,
},
["Éclair de givre d’Oru’kai"] = {
170209,
},
["Annuler la Vue de l’ombre"] = {
170210,
},
["Éclair des Arcanes d’Oru’kai"] = {
170212,
},
["Aura temporelle d’Oru’kai"] = {
170213,
},
["Implosion d’ombre"] = {
170215,
},
["Désintégration de bûcheron"] = {
170217,
},
["Ténèbres galopantes"] = {
170218,
170220,
170415,
170420,
},
["Khadgar se remet"] = {
170219,
},
["Fragment élémentaire"] = {
170221,
},
["Jouer Légendes d’Azeroth"] = {
170229,
1296033,
1296060,
},
["Souffle givré"] = {
170230,
},
["Garrison - Attack - Gronnling Intro Sound"] = {
170231,
},
["Jouer La Légion ardente"] = {
170232,
1296080,
1296081,
},
["Jouer Le Courroux du roi-liche"] = {
170233,
1296090,
1296091,
},
["Jouer La Fracture"] = {
170234,
1296096,
1296097,
},
["Jouer Le Cœur de la Pandarie"] = {
170257,
1296100,
1296101,
},
["Jouer Le Siège des mondes"] = {
170264,
1296103,
1296104,
1296112,
},
["Jouer Hurlevent"] = {
170265,
},
["Jouer En Haute mer"] = {
170266,
},
["Lardon"] = {
170267,
},
["Hainetincelle le Minuscule"] = {
170268,
},
["Rejeton du Néant, rejeton de Rejeton du Néant"] = {
170269,
},
["Ikky"] = {
170270,
177399,
},
["Frai céleste"] = {
170271,
},
["Pissenlit terrifiant"] = {
170272,
},
["Hydralon"] = {
170273,
},
["Louveteau fantôme loup-de-givre"] = {
170274,
},
["Œil d’observation"] = {
170275,
},
["Ame de la forge"] = {
170276,
177169,
},
["Fils de Sethe"] = {
170277,
},
["Serviteur de Demidos"] = {
170278,
},
["Terreur des flaques"] = {
170279,
},
["Mange-minerai"] = {
170280,
},
["Louveteau de givre"] = {
170281,
},
["Broyeur de pierres"] = {
170282,
},
["Jeune garde-voile"] = {
170283,
},
["Vache pygmée (G4BC)"] = {
170284,
},
["Chasseur de fruits"] = {
170285,
},
["Guêpe d’os"] = {
170286,
},
["Jeune potamodonte albinos"] = {
170287,
},
["Scorpide mécanique"] = {
170288,
176732,
},
["Aile-tempête"] = {
170289,
260880,
260908,
260989,
385574,
388659,
388665,
388876,
393592,
393595,
393596,
393598,
471564,
471565,
},
["Vache pygmée (BSG)"] = {
170290,
},
["Aile-de-feu"] = {
170291,
},
["Ciel Bo"] = {
170292,
},
["Garrison - Attack - Gronnling Intro Sound 0"] = {
170294,
},
["Déplacé"] = {
170295,
170298,
},
["Créer une boîte à boum"] = {
170296,
},
["Double piétinement"] = {
170299,
},
["Pam Poum"] = {
170300,
},
["Poum Pam"] = {
170302,
},
["Void Phase Screen Effect"] = {
170304,
},
["Fossile le Pétrifié"] = {
170309,
},
["Munitions"] = {
170310,
},
["Conversation avec Yrel"] = {
170315,
178710,
},
["Grommash vu"] = {
170316,
},
["Impact infernal"] = {
170317,
170318,
170350,
170351,
180954,
185293,
223394,
},
["Décomposition accélérée"] = {
170319,
},
["Mannequin de guérison de l’infection"] = {
170321,
},
["+5 munitions !"] = {
170323,
172874,
},
["+15 munitions !"] = {
170324,
},
["Tourbillon de faux"] = {
170325,
},
["Horde 02 Currency Turn-in Everything"] = {
170326,
265113,
},
["Horde 03 Currency Turn-in Everything"] = {
170327,
},
["Horde 04 Currency Turn-in Everything"] = {
170328,
},
["Gorgrond - Mill Treasure Barrier - A - Riding Shredder Check"] = {
170329,
},
["Alliance 01 Currency Turn-in Everything"] = {
170330,
},
["Alliance 02 Currency Turn-in Everything"] = {
170331,
},
["Alliance 03 Currency Turn-in Everything"] = {
170332,
},
["Alliance 04 Currency Turn-in Everything"] = {
170333,
},
["Gorgrond - Barrière du trésor du moulin - B2 - Invocation de déchiqueteur rapide"] = {
170334,
},
["Collier à chauve-souris"] = {
170335,
},
["Invocation de Loruk (Gorgrond)"] = {
170338,
},
["Invocation d’Autuk (Nagrand)"] = {
170339,
},
["Invocation d’Hanuk (Flèches)"] = {
170340,
},
["Invocation de Kuruk (Ombrelune)"] = {
170341,
},
["Alliance 00 Currency Turn-in Everything"] = {
170342,
},
["Horde 00 Currency Turn-in Everything"] = {
170343,
},
["Masque du Crâne-Ricanant"] = {
170345,
},
["Martelet de pillage"] = {
170346,
},
["Chien du magma"] = {
170347,
},
["Vacuité dévorante"] = {
170353,
},
["Invocation de protecteur de minerai"] = {
170356,
185498,
185776,
},
["Lancer vicieux"] = {
170367,
},
["Fémur d’improbabilité"] = {
170368,
},
["Tourbillon de ronces"] = {
170369,
},
["Invocation de chariot"] = {
170370,
},
["Rage terrestre"] = {
170374,
170377,
170379,
391632,
451837,
},
["Utilisation de chakrams"] = {
170378,
},
["[DND]Raise Alchemy Skill"] = {
170380,
},
["Invocation de Rakthoth"] = {
170382,
},
["Soulèvement de la flore"] = {
170383,
},
["Forcecast Summon Ore Protector"] = {
170384,
},
["Rechargement de téléporteur…"] = {
170385,
},
["Engineering TP Aura - Quest Completed - TP Activated"] = {
170386,
},
["Baby Bird: Completion Event"] = {
170387,
},
["Invocation de lance-épines de Sombrevallon"] = {
170388,
},
["Invocation de cracheur de Sombrevallon"] = {
170391,
},
["Captation d’âme"] = {
170394,
170396,
175688,
175690,
175691,
},
["Proie de Sorka"] = {
170395,
},
["Adaptation rapide"] = {
170397,
182073,
},
["Boîte à musique de Kowalski"] = {
170398,
170410,
},
["Crédit pour la quête Les diamants sont éternels"] = {
170399,
},
["Lianes attirantes"] = {
170400,
170404,
},
["Entraves d’âme"] = {
170402,
321005,
321006,
321010,
321952,
354231,
358865,
1297379,
1307800,
1307803,
},
["Potion de soins d’A’shran"] = {
170403,
},
["Appel sanglant de Marak"] = {
170405,
},
["Coursier à fusée personnel"] = {
170406,
},
["Item - Mage T17 Frost 4P Proc Driver"] = {
170408,
},
["Explosion de capsule"] = {
170412,
},
["Totem épouvantable"] = {
170414,
170416,
170417,
170426,
174845,
},
["Entaille cruelle"] = {
170418,
326835,
},
["Conversation avec Durotan"] = {
170419,
},
["Couvert de spores"] = {
170421,
187488,
248517,
},
["Semblance d’Arbrassassin"] = {
170425,
},
["Infestation"] = {
170427,
277567,
277774,
277779,
277781,
277786,
277791,
277803,
278440,
278444,
278456,
316285,
336782,
336783,
336788,
433740,
434500,
442257,
442259,
443325,
443654,
443655,
443656,
443657,
450528,
452250,
1240586,
1245672,
1245742,
1271961,
1290652,
1292236,
1294443,
1296338,
1296341,
1296345,
1296346,
1308864,
1308865,
1309382,
1309398,
1311050,
1311053,
1312066,
},
["Botte d’ogre"] = {
170433,
170450,
},
["Frisson d’Oru’kai"] = {
170434,
},
["Détacher"] = {
170436,
257837,
413109,
1227956,
},
["Créer un éclat lumineux"] = {
170440,
},
["Pylône d’arkonite"] = {
170441,
},
["Créer un cristal temporel"] = {
170443,
},
["Anneau de fumée"] = {
170445,
172847,
419731,
419829,
},
["Roulade de vapeur"] = {
170448,
170449,
170464,
170475,
170483,
172351,
},
["Recruter Petite-Branche"] = {
170451,
},
["Flûte à bec de LeBlanc"] = {
170453,
178408,
},
["Destruction d’arkonite"] = {
170454,
},
["Illusion d’arbre de Talador"] = {
170455,
},
["Balayage maladroit"] = {
170456,
278409,
},
["Cristal d’arkonite"] = {
170461,
170462,
},
["Entaille écarlate"] = {
170465,
190133,
},
["Justice pour Thrall : Invocation de tir réussi de Chanteguerre"] = {
170467,
},
["Entaille spectrale"] = {
170468,
189288,
1255570,
1255577,
1262577,
},
["Combiner des runes élémentaires"] = {
170470,
},
["Justice pour Thrall : tir réussi de Chanteguerre 01"] = {
170471,
},
["Effet d’écran d’élixir des ombres"] = {
170472,
},
["Justice pour Thrall : tir réussi de Chanteguerre 02"] = {
170473,
},
["Fief - Attaque - Endommager bâtiment"] = {
170476,
},
["Tourbillon entropique"] = {
170480,
312831,
312832,
312836,
},
["Justice pour Thrall : Chanteguerre à court de flèches"] = {
170492,
},
["Flacon de conquête"] = {
170494,
},
["Cravache d’équitation rapide"] = {
170495,
},
["Grappe de grenades"] = {
170496,
170497,
170498,
},
["Invocation d’Alexi Barov"] = {
170502,
},
["Invocation de Weldon Barov"] = {
170503,
},
["Spore rebondissante"] = {
170504,
170507,
170508,
170510,
342069,
},
["Fief : ménagerie"] = {
170506,
},
["Justice pour Thrall : Invocation de Chanteguerre à court de flèches"] = {
170513,
},
["Brume nocive"] = {
170515,
170519,
342109,
342110,
},
["Visuel factice de Barov"] = {
170516,
},
["Fines lunettes à rayons X"] = {
170522,
},
["Pilote de furie-des-vents d’esprit farouche"] = {
170523,
},
["Vision à rayons X"] = {
170524,
170525,
177609,
},
["Kill Credit - Grom'kar Dispatch"] = {
170527,
},
["Explosion N.U.K.L.E.A.R.G.H"] = {
170529,
},
["Potion tourbillonnante d’A’shran"] = {
170530,
},
["Invocation de protecteur de givrelette"] = {
170531,
},
["Prouesse d’A’shran"] = {
170532,
170535,
170536,
170537,
170538,
},
["Créer une conversation"] = {
170533,
198831,
208391,
208972,
214522,
214524,
214525,
214526,
214527,
214750,
215268,
215271,
215380,
215399,
215402,
215425,
215780,
215781,
216445,
216446,
216499,
216500,
216694,
216710,
216711,
216712,
216991,
217008,
217032,
217033,
217036,
217478,
217509,
217674,
218941,
219078,
219079,
219101,
221221,
223397,
223463,
224342,
224343,
225117,
226278,
228178,
228522,
228529,
228759,
231653,
231656,
231692,
231694,
231744,
231929,
232541,
232542,
232543,
232544,
232545,
232547,
232548,
232551,
232552,
232553,
232554,
232555,
232556,
232601,
232609,
233110,
233135,
256380,
258698,
258855,
262648,
262655,
262713,
262735,
262865,
262880,
262889,
},
["Créature - Échec 95"] = {
170534,
},
["Invocation de protecteur d’igniscente"] = {
170539,
},
["Incantation forcée d’invocation de protecteur d’ignescente"] = {
170540,
},
["Invocation de protecteur de bourrache"] = {
170541,
},
["Incantation forcée d’invocation de protecteur de bourrache"] = {
170542,
},
["Invocation de protecteur d’orchidée de Talador"] = {
170543,
},
["Incantation forcée d’invocation de protecteur d’orchidée de Talador"] = {
170544,
},
["Invocation de protecteur de dionée de Gorgrond"] = {
170545,
},
["Incantation forcée d’invocation de protecteur de dionée de Gorgrond"] = {
170546,
},
["Invocation de protecteur de sagittaire de Nagrand"] = {
170547,
},
["Incantation forcée d’invocation de protecteur de sagittaire de Nagrand"] = {
170548,
},
["Sujet : Alexi Barov"] = {
170550,
},
["Sujet : Weldon Barov"] = {
170551,
},
["Création de cuivre"] = {
170552,
},
["Sérum miraculeux de Krixel"] = {
170553,
170554,
},
["Fusée de Penny"] = {
170555,
},
["Ombres fluides"] = {
170558,
},
["Batterie d’âme"] = {
170559,
170561,
170576,
},
["Trigger Creature Special 5 Sec"] = {
170560,
},
["Play Scene - Cosmetic Rylak"] = {
170562,
},
["Demi"] = {
170563,
170564,
},
["Balayage cambré"] = {
170565,
},
["Écraser un œuf"] = {
170568,
170570,
},
["Impact d’œuf"] = {
170569,
203253,
},
["Saisie au grappin"] = {
170574,
320678,
},
["Frozen Runeblade Visual"] = {
170575,
},
["Appel de la pierre"] = {
170577,
170603,
170606,
204693,
},
["Ombres de saccage"] = {
170578,
},
["Barrière noire"] = {
170580,
352823,
365890,
445013,
472504,
472505,
},
["Feindre la mort (pas de chute)"] = {
170581,
},
["Dust Explosion Self"] = {
170582,
},
["Jouer la scène de Penny"] = {
170583,
},
["Vivacité de la lame"] = {
170584,
},
["Maelström"] = {
170585,
170586,
170587,
170588,
187828,
255832,
255834,
255837,
299785,
343725,
},
["Fusée de détresse"] = {
170591,
170593,
226748,
285052,
},
["Posture du maître"] = {
170595,
},
["Invocation d’Altauur"] = {
170600,
},
["Appel de bûcherons"] = {
170601,
},
["Invocation de Khadgar - Scène de Garona"] = {
170609,
},
["Invocation d’Alexi Barov et de paysans"] = {
170611,
},
["Invocation de maître : péons/bûcherons"] = {
170612,
},
["S.O.S. Flare Visual"] = {
170613,
170649,
},
["Martèle en tête"] = {
170615,
170618,
209229,
},
["Désertion de mascotte"] = {
170616,
},
["Vide consumant"] = {
170617,
177307,
276767,
306645,
1231327,
1245068,
},
["Étreinte maléfique"] = {
170619,
235155,
1261149,
1261153,
1279659,
},
["Reduction in Force Area Trigger"] = {
170623,
},
["Hurlement rugissant"] = {
170625,
},
["Garrison - Attack - Shadowmoon - Summoning Circle 1"] = {
170626,
},
["Gloire des Sire-Tonnerre"] = {
170627,
},
["Gloire aux Ombrelunes"] = {
170628,
},
["Gloire des Rochenoires"] = {
170629,
},
["Gloire des Chanteguerres"] = {
170630,
},
["Gloire aux Loups-de-Givre"] = {
170631,
},
["Ames hurlantes"] = {
170633,
215710,
215712,
},
["0Garrison - Attack - Shadowmoon - Building Void Vortex"] = {
170634,
},
["Charriage de corps"] = {
170638,
},
["Quêtes de Penny terminées"] = {
170641,
},
["Quêtes de Glirin terminées"] = {
170642,
},
["Chasseur de têtes"] = {
170644,
170645,
212359,
411929,
411930,
},
["Division"] = {
170648,
347249,
347414,
1245634,
},
["Orbe du Vide"] = {
170657,
170660,
216455,
216479,
250955,
264902,
264904,
264908,
273467,
273502,
275685,
305524,
314202,
314296,
434950,
448138,
1220602,
1236783,
1236786,
1236787,
1252428,
},
["Generic - Small Cammera Shake on Cast (Players only - 150 yard radius)"] = {
170662,
},
["Lancement d’eau"] = {
170668,
399513,
399682,
399683,
399686,
399698,
399703,
},
["Rejeton de goren"] = {
170670,
170671,
172678,
},
["Lancer de haches"] = {
170673,
261548,
281714,
406962,
1236870,
1270235,
1270494,
1303542,
},
["Salve de chaînes"] = {
170679,
170680,
171041,
173043,
},
["Gorgrond - Vine Obstacle - A - Riding Shredder Check"] = {
170688,
},
["Lame envenimée"] = {
170689,
177940,
177943,
},
["Cosmetic - Earth Dustcloud State"] = {
170690,
},
["Jouer le kit d’animation - Obstacle du trésor du moulin"] = {
170692,
},
["Créer une cargaison d’herbes"] = {
170693,
178655,
},
["Créer une cargaison de minerai"] = {
170696,
178656,
},
["Cristal de taladite"] = {
170700,
170832,
},
["Recristalliseur de taladite"] = {
170701,
173016,
178351,
178381,
178382,
178383,
},
["Amplificateur de taladite"] = {
170702,
},
["Amplificateur supérieur de taladite"] = {
170703,
},
["Bague luminescente en fer"] = {
170704,
},
["Bague changeante en fer"] = {
170705,
},
["Bague murmurante en fer"] = {
170706,
},
["Sautoir luminescent en fer"] = {
170707,
},
["Sautoir changeant en fer"] = {
170708,
},
["Sautoir murmurant en fer"] = {
170709,
},
["Bague luminescente en rochenoire"] = {
170710,
},
["Bague changeante en rochenoire"] = {
170711,
},
["Bague murmurante en rochenoire"] = {
170712,
},
["Anneau luminescent en taladite"] = {
170713,
},
["Anneau changeant en taladite"] = {
170714,
},
["Anneau murmurant en taladite"] = {
170715,
},
["Pendentif luminescent en taladite"] = {
170716,
},
["Pendentif changeant en taladite"] = {
170717,
},
["Pendentif murmurant en taladite"] = {
170718,
},
["Taladite de coup critique"] = {
170719,
},
["Taladite de hâte"] = {
170720,
170722,
},
["Taladite de maîtrise"] = {
170721,
},
["Taladite de polyvalence"] = {
170723,
},
["Taladite d’Endurance"] = {
170724,
},
["Taladite de coup critique supérieure"] = {
170725,
},
["Taladite de hâte supérieure"] = {
170726,
170728,
},
["Taladite de maîtrise supérieure"] = {
170727,
},
["Taladite de polyvalence supérieure"] = {
170729,
},
["Taladite d’Endurance supérieure"] = {
170730,
},
["Améliorations"] = {
170733,
219866,
281376,
338379,
},
["Activer les robo-bombes"] = {
170736,
170737,
170739,
},
["Activer le robo-bombe"] = {
170745,
},
["Entropie noire"] = {
170746,
170747,
170748,
170749,
},
["Vide enveloppant"] = {
170752,
339971,
405933,
405934,
1246230,
},
["Ombres endémiques"] = {
170753,
170754,
170765,
170766,
},
["Déguisement de rampante de magma"] = {
170755,
},
["Souffle des ombres"] = {
170757,
219960,
219961,
221249,
221251,
},
["Maître des familiers"] = {
170758,
},
["Déclencheur d’œuf de goren"] = {
170760,
},
["Nécrose"] = {
170761,
207346,
216974,
337982,
338085,
340630,
360618,
},
["Morsure nécrotique"] = {
170762,
172720,
172723,
},
["Démarrer une conversation"] = {
170763,
170787,
171090,
171122,
175775,
175776,
177682,
177683,
177685,
177700,
195073,
195085,
201962,
201964,
201966,
201968,
201969,
201970,
201974,
201975,
201978,
201985,
222500,
222525,
234102,
234307,
253292,
253293,
258729,
258769,
262222,
262258,
344409,
386447,
386455,
386456,
386457,
386459,
386461,
386463,
386464,
386465,
386466,
386467,
386468,
386469,
386470,
386471,
400876,
401035,
401149,
404237,
404345,
404346,
404347,
404348,
404349,
404350,
404351,
404352,
404353,
404354,
404985,
404986,
404987,
404988,
410697,
410986,
413603,
413604,
413673,
413674,
415931,
415937,
415959,
416027,
418302,
418304,
418307,
418310,
428686,
429511,
429795,
429813,
448901,
448902,
448905,
448907,
448908,
448911,
448913,
448916,
448982,
448985,
448989,
449780,
449781,
449782,
449783,
449784,
449785,
452907,
452937,
452939,
452998,
453025,
453832,
453833,
453834,
453835,
458261,
1219014,
1244028,
},
["Abandon Quest - Dirty Rats (Darktide Roost)"] = {
170768,
},
["Boire au flacon"] = {
170770,
},
["Swarmleaf Visual"] = {
170771,
},
["Syd le calmar"] = {
170774,
},
["Essence distillée"] = {
170776,
},
["Symbole du Vide"] = {
170781,
170782,
170783,
170813,
170854,
},
["Barrage de désengagement"] = {
170786,
},
["Anneau des promesses brisées"] = {
170788,
},
["Visuel d’Ombrécorce"] = {
170789,
},
["Téléportation vers la vallée d’Ombrelune"] = {
170790,
},
["Soigner la cible blessée"] = {
170791,
},
["Copie d’essence"] = {
170793,
170795,
170797,
},
["Item - Monk WoD PvP Mistweaver 2P Bonus"] = {
170799,
},
["Abandon de quête - Sauvetage des rylaks (Perchoir de Sombreflux)"] = {
170805,
},
["Protection de Chi Ji"] = {
170808,
},
["Libérer le paria arakkoa"] = {
170810,
},
["Flaque pestilentielle"] = {
170811,
170812,
170867,
170868,
},
["Porteur de bannière de la Horde de Fer"] = {
170814,
},
["Invocation d’anneaux"] = {
170815,
170817,
203742,
420498,
},
["Trancheur est proche"] = {
170816,
},
["Vent"] = {
170818,
219113,
220515,
250683,
316460,
385446,
1300930,
},
["Tempête du Vide"] = {
170821,
170826,
1225336,
1226380,
1227729,
1259263,
1259408,
1263767,
},
["Dummy Aura - Hide Rylak - Quest \"A Good Death\""] = {
170822,
},
["Anneau flamboyant"] = {
170823,
},
["Cancel Dummy Aura - Dummy Aura - Hide Rylak - Quest \"A Good Death\""] = {
170829,
},
["Paranoïa de Zorkra"] = {
170830,
},
["Souffle de Talador"] = {
170833,
},
["Illusion de rampante de magma"] = {
170839,
},
["Absorption d’eau"] = {
170840,
170849,
},
["Push Action Set to Self"] = {
170841,
},
["Déshydraté"] = {
170842,
},
["Victime de dessiccation"] = {
170843,
},
["Item - Druid WoD PvP Feral 2P Bonus"] = {
170848,
},
["Baiser de jalousie"] = {
170852,
},
["Item - Druid WoD PvP Restoration 2P Bonus"] = {
170853,
},
["Item - Paladin WoD PvP Holy 2P Bonus"] = {
170860,
},
["Mort de Dessicus"] = {
170861,
},
["Sort pour 10 victoires aux anneaux"] = {
170862,
},
["Sort pour 25 victoires aux anneaux"] = {
170863,
},
["Sort pour 50 victoires aux anneaux"] = {
170864,
},
["Adrian Throw Boulder Test Copy"] = {
170865,
},
["Ailes flamboyantes"] = {
170869,
409352,
409358,
409363,
},
["Éruption aquatique"] = {
170872,
},
["Trait de putréfaction"] = {
170873,
},
["Ardenduit"] = {
170875,
170876,
},
["Item - Rogue WoD PvP Subtlety 4P Bonus"] = {
170877,
},
["Souffle du Vide"] = {
170878,
215797,
215798,
312591,
401448,
401449,
407823,
1231468,
1231470,
1241864,
1241880,
1242353,
1242376,
1242814,
1242816,
1242819,
1242820,
1242821,
1243775,
1243850,
1243853,
1256762,
1256855,
1257607,
1257629,
1259921,
1259923,
1283430,
1286266,
},
["Passage dans l’ombre"] = {
170879,
308575,
334973,
334975,
335269,
},
["Sang froid"] = {
170882,
182304,
213981,
213983,
316449,
456330,
1264297,
},
["Item - Rogue WoD PvP Assassination 4P Bonus"] = {
170883,
},
["Item - Hunter WoD PvP Marksmanship 4P Bonus"] = {
170884,
},
["+4 à la compétence de pêche"] = {
170885,
},
["Ligne de pêche porte-bonheur de Freux"] = {
170886,
},
["Offre d’âme"] = {
170887,
},
["Gueule dévastratrice"] = {
170889,
170890,
170891,
},
["Pierre de sorcier ango’rosh"] = {
170895,
},
["Renforcement de la pierre"] = {
170896,
170897,
},
["Coup en mêlée à deux mains"] = {
170899,
},
["Nourriture et boissons"] = {
170906,
192002,
195472,
225743,
251232,
257427,
257428,
272819,
279739,
297098,
308429,
308433,
318086,
327786,
340109,
360640,
369166,
396921,
452389,
455961,
458739,
460938,
462177,
462179,
470284,
470480,
471335,
1232065,
1269916,
1269917,
1284472,
1284501,
1286537,
1290927,
1290928,
1291849,
1291850,
1291851,
1291852,
1291853,
1291854,
1291855,
1291856,
1291857,
1291858,
1291859,
1291860,
1291940,
1291941,
1291942,
1291943,
1291944,
1291945,
1291946,
},
["Délicieux repas de Talador"] = {
170908,
},
["Vol de l’avant-poste à la boulonnerie de Sifflepince"] = {
170911,
170912,
},
["Death Cosmetic"] = {
170929,
276274,
},
["Death Cosmetic Buff"] = {
170930,
},
["Emballage complet"] = {
170932,
246387,
},
["Radiance de rénovation"] = {
170934,
171052,
171053,
171055,
},
["Venin de Talador"] = {
170935,
170936,
},
["Lolo sabron"] = {
170937,
},
["Invocation de Khadgar (Tank)"] = {
170938,
},
["Invocation de Chromie (Soins)"] = {
170939,
},
["Fight Master Aura - DPS"] = {
170940,
},
["Nettoyer les apparitions"] = {
170941,
},
["Renverser la pierre runique"] = {
170943,
171449,
},
["Transformation en effigie illusoire"] = {
170944,
},
["Summon Raastok Transition"] = {
170945,
},
["Appel du marcheur du temps"] = {
170946,
},
["Animation d’invocation de Kairoz"] = {
170951,
},
["Ping Cutter"] = {
170959,
},
["Habileté"] = {
170965,
},
["Le Vide"] = {
170969,
361241,
361242,
361501,
361832,
361834,
400659,
},
["Le troupeau"] = {
170970,
170976,
},
["La téléportation"] = {
170971,
},
["Le barbare"] = {
170972,
},
["Perversion de la rosée"] = {
170973,
},
["Victory Cleanup"] = {
170977,
},
["Piocher"] = {
170978,
},
["Frappes soniques"] = {
170983,
170984,
},
["Sethe"] = {
170985,
170986,
},
["Invocation de Chromie (DPS)"] = {
170987,
},
["Invocation de Khadgar (DPS)"] = {
170988,
},
["Fight Master Aura - HEALS"] = {
170989,
},
["Fight Master Aura - TANK"] = {
170990,
},
["Sang de Sethe"] = {
170991,
},
["Le temps guérit tout"] = {
170994,
171004,
},
["Une suture dans le temps"] = {
171001,
171003,
},
["General Trigger 6"] = {
171007,
179206,
179396,
259270,
},
["Forcer l’invocateur à déclencher l’évènement 6"] = {
171008,
},
["Croissance malveillante"] = {
171009,
171010,
274576,
274577,
274582,
274664,
322304,
1322739,
1322745,
1322788,
1323021,
1323041,
},
["Présence brûlante"] = {
171011,
171012,
417806,
418974,
418978,
418985,
423463,
1297064,
1297065,
1305901,
1305902,
},
["Croissance vivifiante"] = {
171013,
171016,
},
["Etat de voiture de sport détruite"] = {
171015,
},
["Armure d’archimage"] = {
171019,
},
["Choc fongique"] = {
171020,
},
["Magie de la torche"] = {
171021,
},
["Magie du brasier"] = {
171023,
},
["Éclair de Néant ardent"] = {
171030,
},
["Nettoyage de fuite"] = {
171035,
},
["Cri de guerre de Fer"] = {
171036,
173042,
},
["Charge fumante"] = {
171037,
171038,
171040,
},
["Barrage de nettoyage du pont"] = {
171039,
},
["Coup empalant"] = {
171047,
},
["Mettre à jour le changement de phase et les interactions"] = {
171048,
240879,
240882,
264261,
1290177,
},
["Combats de mascottes - Marteau béni"] = {
171050,
},
["Vide dévorant"] = {
171057,
450801,
1214523,
1228179,
1228181,
1228182,
1228184,
1228194,
1236689,
1236690,
1236991,
1258585,
1258586,
1267104,
1267105,
1267111,
},
["Implosion du Vide"] = {
171059,
},
["Canicule"] = {
171063,
311362,
311364,
357194,
371955,
},
["Appel d’abyssal"] = {
171064,
},
["Aura d’immolation gangrenée"] = {
171067,
171328,
},
["Bouclier entropique"] = {
171070,
430125,
450628,
},
["Feu d’artifice serpentin"] = {
171074,
171083,
171100,
171101,
},
["Annuler le bouclier entropique"] = {
171075,
},
["Vapeurisation"] = {
171078,
},
["Ranimer les mascottes amélioré"] = {
171081,
},
["Fusionner le Vide"] = {
171088,
171089,
171091,
282524,
},
["Clear"] = {
171097,
174178,
180956,
180971,
180972,
180973,
180974,
},
["Globe d’eau"] = {
171102,
171106,
225183,
},
["Feu noir"] = {
171103,
},
["Éclaboussure aquatique"] = {
171107,
},
["Reverse Cast Copy Threat List to Target"] = {
171108,
233140,
},
["Item - Shaman WoD PvP Elemental 2P Bonus"] = {
171109,
},
["Chaleur torride"] = {
171112,
},
["Garrison - Attack - Shadowmoon - Summon Circle Beam"] = {
171113,
174808,
},
["Oisillon inséparable"] = {
171118,
},
["Bruit de pièges ogres"] = {
171119,
},
["Ajouter l’aura d’attaque"] = {
171120,
},
["Item - Shaman WoD PvP Enhancement 4P Bonus"] = {
171121,
},
["Item - Priest WoD PvP Discipline 2P Bonus"] = {
171124,
},
["Taxi Path to Gorgrond"] = {
171127,
},
["Conversation entre Duna et Haephest"] = {
171128,
},
["Garrison - Attack - Shadowmoon - Summoning Circle Despawn (cosmetic)"] = {
171129,
},
["Lance dentée"] = {
171132,
},
["Soudeur élémentaire"] = {
171133,
},
["Garrison - Attack - Shadowmoon - Summoning Circle Spawn In"] = {
171137,
},
["Verrou d’ombre"] = {
171138,
171139,
171140,
},
["Item - Priest WoD PvP Discipline 4P Bonus"] = {
171141,
},
["Item - Priest WoD PvP Holy4P Bonus"] = {
171142,
},
["Cieux du Vide"] = {
171143,
171144,
171145,
},
["Item - Priest WoD PvP Shadow 2P Bonus"] = {
171146,
},
["Garrison - Attack - Shadowmoon - Void attacking Structure"] = {
171147,
},
["Poison corrompu de Garona"] = {
171149,
176091,
},
["Item - Priest WoD PvP Shadow 4P Bonus"] = {
171151,
},
["Item - Priest WoD PvP Holy 2P Bonus"] = {
171158,
},
["Lianes écrasantes"] = {
171159,
},
["Invocation de Weldon Barov et de paysans"] = {
171160,
},
["Focalisation sacrée"] = {
171162,
},
["Luge en bois rouge"] = {
171164,
192060,
},
["Incandescence affaiblissante"] = {
171166,
171168,
},
["Item - Mage WoD PvP Fire 4P Bonus"] = {
171169,
},
["Boute-flammes"] = {
171170,
205026,
378963,
425153,
},
["Braises d’immolation"] = {
171171,
171174,
171177,
171179,
171181,
},
["Contrepoison"] = {
171173,
},
["Pétard à Groopy"] = {
171182,
171184,
},
["Garrison - Attack - Shadowmoon - Summoning Circle Controller"] = {
171188,
},
["Fief - Attaque - Ombrelune - Cercle d’invocation - Disparition des points à proximité"] = {
171190,
},
["Gelée moisie toxique écrasée"] = {
171191,
},
["Sujet : lieuse d’âme Tuulani"] = {
171192,
},
["Brasier absolu"] = {
171194,
171196,
},
["Engineering TP Aura - Flavor - Player Left Elodor"] = {
171195,
},
["Malédiction cruelle"] = {
171197,
171486,
171488,
},
["Braises intensifiées"] = {
171200,
},
["Sujet : Aeda Brillaube"] = {
171202,
},
["Garrison - Attack - Shadowmoon - Summoning Circle Spawn Aura"] = {
171203,
},
["Ecorchage"] = {
171204,
},
["Charger la caisse"] = {
171209,
},
["Sujet : défenseur Illona"] = {
171221,
},
["Bouquet printanier mystique"] = {
171222,
},
["Effet de portail : Accostage brisé, Horde"] = {
171229,
},
["Summon Kenos - Mid Point Cosmetics"] = {
171230,
},
["Parchemin du conteur"] = {
171234,
},
["Garrison - Shadowmoon - Spawn Skeleton 1"] = {
171235,
},
["[DND] Embedded Gold Icon"] = {
171242,
},
["Sujet : Ahm"] = {
171244,
},
["Parchemin d’invisibilité"] = {
171245,
255878,
},
["Parchemin de Portail de ville"] = {
171247,
259731,
270819,
278212,
299697,
299699,
302809,
302810,
},
["Effet de portail : Tête de pont détruite, Alliance"] = {
171248,
},
["Parchemin de Protection"] = {
171249,
},
["Parchemin de Vitesse"] = {
171250,
},
["Fief - Attaque - Ombrelune - Invocation de traqueur de bâtiment endommagé"] = {
171251,
},
["Choix de niveau maximum quotidien"] = {
171252,
172141,
},
["Pierre de foyer de fief"] = {
171253,
},
["Tracking Quest - Frostfire Bloodmaul Compound"] = {
171254,
171312,
},
["Tracking Quest - Shadowmoon Darktide Roost"] = {
171255,
171318,
},
["Choix : Masses-Sanglantes, Givrefeu - Rylaks, Ombrelune"] = {
171257,
},
["Casque de périple"] = {
171260,
},
["Robe de périple"] = {
171261,
},
["Sarouel de périple"] = {
171262,
},
["Heaume de voyage"] = {
171263,
},
["Tunique de voyage"] = {
171264,
},
["Jambières de voyage"] = {
171265,
},
["Kit de rénovation de cuir"] = {
171266,
173362,
},
["Cape brunie puissante"] = {
171267,
},
["Cape brunie agile"] = {
171268,
},
["Cape brunie brillante"] = {
171269,
},
["Garde-épaules souples"] = {
171270,
},
["Heaume souple"] = {
171271,
},
["Jambières souples"] = {
171272,
},
["Gants souples"] = {
171273,
},
["Gilet souple"] = {
171274,
},
["Brassards souples"] = {
171275,
},
["Bottes souples"] = {
171276,
},
["Sangle souple"] = {
171277,
},
["Garde-épaules de randonnée"] = {
171278,
},
["Heaume de randonnée"] = {
171279,
},
["Jambières de randonnée"] = {
171280,
},
["Gants de randonnée"] = {
171281,
},
["Tunique de randonnée"] = {
171282,
},
["Brassards de randonnée"] = {
171283,
},
["Bottes de randonnée"] = {
171284,
},
["Ceinture de randonnée"] = {
171285,
},
["Essence brunie"] = {
171286,
},
["Essence brunie supérieure"] = {
171287,
},
["Sac en cuir bruni"] = {
171288,
},
["Sac de mineur bruni"] = {
171289,
},
["Sac de calligraphie bruni"] = {
171290,
},
["Harnais de monte"] = {
171291,
},
["Tracking Quest - Frostfire Iron Siegeworks"] = {
171294,
171313,
},
["Tracking Quest - Frostfire Magnarok"] = {
171295,
171314,
},
["Tracking Quest - Shadowmoon Sanctum of Othaar"] = {
171296,
171319,
},
["Tracking Quest - Gorgrond Primal Forest"] = {
171297,
171315,
},
["Tracking Quest - Nagrand Broken Precipice"] = {
171298,
171316,
},
["Tracking Quest - Nagrand Sunspring Watchpost"] = {
171299,
171317,
},
["Tracking Quest - Spires Mushroom Swamp"] = {
171300,
171320,
},
["Tracking Quest - Spires Shadowmoon Cliffs"] = {
171301,
171321,
},
["Tracking Quest - Spires Upper Skettis"] = {
171302,
171322,
},
["Tracking Quest - (GROUP) Gorgrond Blackrock Foundry"] = {
171303,
171308,
},
["Tracking Quest - (GROUP) Nagrand Ring of Blood"] = {
171304,
171309,
},
["Tracking Quest - (GROUP) Talador Shattrath City, West"] = {
171305,
171310,
},
["Tracking Quest - (PVP) Ashran"] = {
171306,
171311,
},
["Tracking Quest - Talador Shattrath City, East"] = {
171307,
171323,
},
["Crachat d’ombre"] = {
171329,
330435,
1231931,
1261180,
},
["Kenos Summon - Cosmetic Vortex"] = {
171330,
},
["Flammes de pillage"] = {
171331,
171332,
171335,
},
["Cosmetic - Kenos Summon - MRN"] = {
171337,
},
["Appel de péons"] = {
171338,
},
["Œuf d’hydre"] = {
171339,
265554,
},
["Détruire le piège"] = {
171340,
},
["Réalité déformée"] = {
171342,
302669,
302670,
409044,
},
["Nier"] = {
171343,
},
["Instance Bootstrapper"] = {
171344,
},
["Item - Mage WoD PvP Arcane 2P Bonus"] = {
171349,
},
["Item - Mage WoD PvP Arcane 4P Bonus"] = {
171351,
},
["Voie en fusion"] = {
171352,
},
["Marteau-pilon"] = {
171353,
299438,
314611,
338213,
},
["Allume-feu"] = {
171354,
171430,
270188,
},
["Gobelins guéris pilotant le véhicule"] = {
171356,
},
["Machine volante de Kimzee - Infectés guéris"] = {
171357,
},
["Generic - Anim Replacement Set (Run/Sprint --> Roll)"] = {
171358,
},
["Morsure déchiqueteuse"] = {
171359,
171371,
387049,
},
["Machine volante de Kimzee - Infecté guéri 2"] = {
171360,
},
["Œuf peint"] = {
171361,
171363,
171376,
},
["Garrison - Attack - Shadowmoon - Summon Circle Controller Beam"] = {
171365,
},
["Prison arcanique"] = {
171366,
171368,
171369,
171370,
174850,
229150,
238318,
238320,
238321,
238322,
238323,
398947,
1237728,
},
["Remplacer la pierre de foyer luminescente"] = {
171367,
},
["Fétiche sang-lié"] = {
171374,
},
["Item - Warlock WoD PvP Affliction 2P Bonus"] = {
171377,
},
["Item - Warlock WoD PvP Affliction 4P Bonus"] = {
171379,
},
["Renforcement démoniaque"] = {
171380,
172681,
172682,
193396,
253430,
},
["Item - Shaman WoD PvP Restoration 2P Bonus"] = {
171381,
},
["Vigueur spirituelle"] = {
171382,
},
["Item - Warlock WoD PvP Destruction 2P Bonus"] = {
171383,
},
["Détruire la corde"] = {
171387,
},
["Pousser le boguelin"] = {
171389,
174732,
},
["Cuir bruni"] = {
171391,
171713,
},
["Item - Warlock WoD PvP Demonology 2P Bonus"] = {
171393,
174610,
},
["Pointe de corde"] = {
171395,
},
["Robustesse démoniaque"] = {
171397,
386617,
},
["S’enchaîner"] = {
171399,
181963,
182255,
},
["Chaînes"] = {
171401,
184656,
241787,
241803,
246367,
248226,
255910,
267947,
286374,
286375,
287512,
287514,
298148,
298158,
298213,
298215,
317648,
319991,
324505,
326933,
331010,
334216,
334223,
334252,
334254,
346089,
346090,
346091,
346092,
346093,
346094,
347493,
347500,
351696,
370868,
370872,
370873,
376032,
},
["Invocation de Pointe de corde"] = {
171403,
},
["Item - Warlock WoD PvP Demonology 2P Bonus (Low HP Buff)"] = {
171404,
},
["Pierre écrasante"] = {
171405,
171407,
171410,
184062,
184063,
334858,
334860,
413387,
},
["Item - Druid WoD PvP Guardian 2P Bonus"] = {
171408,
},
["Interrompre les personnages-joueurs canalisant"] = {
171413,
},
["Bombe-de-butin"] = {
171415,
171416,
171417,
171423,
171424,
171426,
171428,
171437,
171439,
},
["Destroy Rope Cosmetic"] = {
171419,
},
["Filet frit à la graisse de rouage"] = {
171421,
},
["Détonation ardente"] = {
171425,
244709,
249210,
},
["Item - Paladin WoD PvP Protection 4P Bonus"] = {
171427,
},
["Item - WoD PvP Set Bonus Tank PBAOE Target Finder"] = {
171431,
},
["Garona se téléporte au loin"] = {
171435,
},
["Gronnlin trotte-sang"] = {
171436,
},
["Vents de Kalandrios"] = {
171441,
},
["Morsure en fusion"] = {
171444,
},
["Item - Monk WoD PvP Brewmaster 4P Bonus"] = {
171445,
},
["Sea Mine Visual"] = {
171447,
},
["Grenade hautement explosive"] = {
171448,
171451,
172620,
172666,
177123,
177124,
177125,
178296,
178297,
178298,
178299,
},
["Descente de machine volante - Rivett"] = {
171450,
},
["Choix : Scierie / Arène d’entraînement - Changement de choix"] = {
171453,
171870,
},
["Cosmétique - Jeter une lance"] = {
171455,
},
["Item - Death Knight WoD PvP Blood 4P Bonus"] = {
171456,
},
["L’œil d’Aman’Thul"] = {
171458,
206508,
206509,
206516,
206978,
209107,
227081,
227302,
227304,
227310,
227320,
227323,
227378,
227425,
227426,
227427,
227428,
227429,
227430,
227433,
227489,
227494,
227495,
227634,
227694,
227695,
227696,
227698,
227699,
227700,
227701,
227702,
227703,
227704,
227743,
227745,
227749,
227750,
227751,
227752,
227753,
227754,
227755,
227756,
227758,
227759,
227760,
232278,
232751,
232818,
232820,
232821,
232822,
232833,
232848,
232850,
232851,
232853,
},
["Gangrecharge"] = {
171459,
171461,
171466,
219294,
232215,
235919,
235920,
},
["Invocation de gobelins"] = {
171464,
},
["Barrage d’esquilles"] = {
171467,
171468,
171469,
},
["Costume « alchimiste fou »"] = {
171470,
},
["Descente de machine volante - Kimzee"] = {
171472,
},
["Cristal de Vide vide"] = {
171473,
},
["Maître de réapprentissage d’abattage"] = {
171474,
},
["Essence du Vide"] = {
171477,
293454,
293461,
293514,
423686,
423689,
463767,
1233445,
1233475,
1266008,
},
["Item - Hunter WoD PvP Beast Mastery 4P Bonus"] = {
171478,
171481,
171482,
171483,
171484,
174519,
174520,
},
["Costume « starlette »"] = {
171479,
},
["Explosion de mine marine"] = {
171485,
177814,
},
["Arc dévorant"] = {
171487,
},
["Item - Druid WoD PvP Guardian 4P Bonus"] = {
171489,
},
["Solar Infusion Beam Only"] = {
171490,
},
["Guérison sauvage"] = {
171491,
},
["[UNUSED] Logging Relearn Trigger"] = {
171492,
},
["Descente de machine volante - Personne sauvée 1"] = {
171493,
},
["Item - Druid WoD PvP Guardian 4P Bonus Heal Driver"] = {
171494,
},
["Descente de machine volante - Personne sauvée 2"] = {
171495,
},
["Solar Infusion Beam w/ Target State"] = {
171497,
},
["Appel d’esprits aquatiques"] = {
171498,
171499,
},
["Poulet des fourrés"] = {
171500,
},
["Play Client-Side Scene: Bony Xuk vs. Magnaron"] = {
171501,
},
["Monter à l’échelle"] = {
171502,
1263385,
1263386,
},
["Détonation aquatique"] = {
171504,
},
["Pirate Hat Visual"] = {
171506,
},
["Cosmetic Solar Explosion"] = {
171507,
},
["Tracking Quest - Garrison Attack - See the Closed Chest (Complete Quest)"] = {
171508,
},
["Tracking Quest - Garrison Attack - See the Closed Chest (Clear Quest)"] = {
171510,
},
["Quête terminée - Il n’y a pas de fumée…"] = {
171511,
},
["Invocation de Luma"] = {
171512,
},
["6.0 Pet Battles - Pet Supplies"] = {
171513,
178508,
},
["Pierre de combat d’entraînement aquatique"] = {
171515,
},
["Pierre de combat d’entraînement de draconiens"] = {
171516,
},
["Pierre de combat d’entraînement humanoïde"] = {
171517,
},
["Pierre de combat d’entraînement aérienne"] = {
171518,
},
["Pierre de combat d’entraînement de Mort-vivant"] = {
171519,
},
["Pierre de combat d’entraînement de bestiole"] = {
171520,
},
["Pierre de combat d’entraînement magique"] = {
171521,
},
["Pierre de combat d’entraînement élémentaire"] = {
171522,
},
["Pierre de combat d’entraînement mécanique"] = {
171523,
},
["Pierre de combat d’entraînement sans défaut"] = {
171525,
},
["Flaque acide"] = {
171530,
171533,
239208,
239209,
239210,
313672,
316047,
316049,
438956,
},
["Invocation d’un ancêtre ombrelune"] = {
171531,
171532,
},
["Téléportation à la porte 01"] = {
171534,
},
["Téléportation à la porte 02"] = {
171535,
},
["Déluge lunaire"] = {
171536,
171540,
171542,
171576,
171577,
171578,
171584,
171585,
171586,
172403,
},
["Tourbillonnement faucheur"] = {
171537,
},
["Annulation d’invocation d’aura de leurre"] = {
171538,
},
["Rachat d’âme"] = {
171541,
},
["Solidarité des travailleurs"] = {
171543,
171545,
},
["Fruit de queue-de-chardon"] = {
171548,
},
["Feu de joie douillet"] = {
171549,
},
["Œuf de rylak écrasé"] = {
171550,
},
["Rampebraise flamboyant"] = {
171552,
},
["Défenseur brûlant"] = {
171554,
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
["Esprit de la vengeance"] = {
171567,
185296,
185304,
185312,
185318,
185320,
197442,
197803,
197804,
},
["Piège à clous à ressort"] = {
171571,
171572,
},
["Esprit du chagrin"] = {
171573,
},
["Esprit de la paix"] = {
171574,
},
["Esprit de l’anxiété"] = {
171575,
},
["Lancer une cache de munitions énorme"] = {
171580,
171583,
},
["Souffle de Tempête-de-feu"] = {
171581,
171582,
171590,
},
["Apparition de Kimzee"] = {
171587,
},
["Invocation de dragon féerique - Taxi volant vers le scénario"] = {
171589,
},
["Croissant de lune"] = {
171591,
171592,
401122,
},
["Invocation de ravageur rieur - Taxi volant vers le scénario"] = {
171593,
},
["Suppression de machine volante"] = {
171594,
},
["Portail vers la vallée d’Ombrelune"] = {
171595,
396417,
},
["Portail vers la crète de Givrefeu"] = {
171596,
},
["Portail vers les flèches d’Arak"] = {
171597,
1277390,
},
["Intro de scénario de Gorgrond"] = {
171598,
},
["Rituel de siphonnage"] = {
171601,
171611,
171679,
171680,
171681,
171682,
171683,
171684,
171685,
383113,
},
["Marque de démontage rapide"] = {
171603,
},
["Démontage rapide"] = {
171604,
},
["Rayon d’amour"] = {
171607,
},
["Son"] = {
171608,
193726,
237731,
334416,
378219,
},
["Phase finale de Gorgrond"] = {
171610,
172526,
172535,
},
["Ame rampante"] = {
171612,
171666,
171669,
171672,
171673,
171674,
171675,
171676,
171677,
171678,
},
["Totem d’inferno"] = {
171613,
},
["Feu d’artifice ravissant"] = {
171615,
},
["Foule-falaise peau-fripée"] = {
171616,
},
["Sabot-glacé apprivoisé"] = {
171617,
},
["Ancien peau-de-cuir"] = {
171618,
},
["Sabot-glacé de la toundra"] = {
171619,
},
["Étalon sabot-de-sang"] = {
171620,
},
["Destructeur sabot-de-fer"] = {
171621,
},
["Foule-prairie tacheté"] = {
171622,
},
["Foule-prairie apprivoisé"] = {
171623,
},
["Brocheperle sombrepoil"] = {
171624,
},
["Rochecuir poussiéreux"] = {
171625,
},
["Défense-de-fer cuirassé"] = {
171626,
},
["Sanglier de guerre en noiracier"] = {
171627,
},
["Sanglier de guerre brochepierre"] = {
171628,
},
["Huregivre cuirassé"] = {
171629,
},
["Tranchedos cuirassé"] = {
171630,
},
["Sanglier de guerre des plaines givrées"] = {
171632,
},
["Broche-tripes sauvage"] = {
171633,
},
["Tranchedos domestiqué"] = {
171634,
},
["Groin-froid géant"] = {
171635,
},
["Grand grisebroche"] = {
171636,
},
["Brochepierre apprivoisé"] = {
171637,
},
["Bourbefleuve apprivoisé"] = {
171638,
},
["Cosmetic - Dead Bird"] = {
171639,
},
["50 Aura Win Spell"] = {
171643,
},
["25 Aura Win Spell"] = {
171644,
},
["10 Aura Win Spell"] = {
171645,
},
["Fontaine de puissance"] = {
171646,
171651,
227054,
227055,
},
["Débris de canon de Fer"] = {
171650,
},
["Roquettes à tir rapide"] = {
171654,
},
["Choisir un sujet : rangari Chel"] = {
171655,
},
["Choisir un sujet : apprenti artificier Andren"] = {
171656,
},
["Choisir un sujet : redresseuse de torts Onaala"] = {
171657,
},
["Mâchouille toxique"] = {
171658,
1217336,
},
["Roquettes de à rapide"] = {
171659,
},
["Empli de puissance"] = {
171660,
},
["Choisir un sujet : abandon de quête"] = {
171661,
178302,
},
["Choisir un sujet : finaliser le choix"] = {
171662,
178301,
},
["Générer des débris de canon"] = {
171663,
171667,
171670,
},
["Projectile de débris de canon de Fer"] = {
171665,
171668,
171671,
},
["PRINT ALL INCOMING SPELLS"] = {
171687,
},
["Lingot de véracier"] = {
171690,
171718,
},
["Heaume fumant"] = {
171691,
},
["Cuirasse fumante"] = {
171692,
},
["Grèves fumantes"] = {
171693,
},
["Bardiche en forgeacier"] = {
171694,
},
["Sabre en forgeacier"] = {
171695,
},
["Dague en forgeacier"] = {
171696,
},
["Marteau en forgeacier"] = {
171697,
},
["Bouclier en forgeacier"] = {
171698,
},
["Broyeur de véracier"] = {
171699,
173347,
},
["Espauliers en véracier"] = {
171700,
},
["Heaume en véracier"] = {
171701,
},
["Grèves en véracier"] = {
171702,
},
["Gantelets en véracier"] = {
171703,
},
["Cuirasse en véracier"] = {
171704,
},
["Garde-bras en véracier"] = {
171705,
},
["Bottes en véracier"] = {
171706,
},
["Sangle en véracier"] = {
171707,
},
["Essence de véracier"] = {
171708,
},
["Essence de véracier supérieure"] = {
171709,
},
["Essence de forgeacier"] = {
171710,
},
["Essence de forgeacier supérieure"] = {
171711,
},
["Explosion de grenade"] = {
171719,
},
["Lancer la grenade"] = {
171720,
},
["Ascendance démoniaque"] = {
171721,
},
["Baguette de neutralisation"] = {
171722,
},
["Baguette de vol de mana"] = {
171723,
173001,
},
["Zone Aura - Test Aura"] = {
171724,
},
["Baguette de bouclier de foudre"] = {
171725,
},
["Sort de sortie de la tourelle apogide"] = {
171726,
},
["Ping Primary Pylon"] = {
171729,
},
["Ping Secondary Pylon"] = {
171730,
},
["Ping Tertiary Pylon"] = {
171731,
},
["Invocation d’Ahm"] = {
171734,
},
["Lancer de Poodad"] = {
171739,
},
["Appât harponneur de Nat"] = {
171740,
},
["Annuler l’aura d’appât harponneur"] = {
171741,
},
["Sujet : Nat Pagle"] = {
171742,
},
["Toxine virulente"] = {
171747,
},
["Lost Spirit Visual"] = {
171748,
},
["Fracasser la sombrepierre"] = {
171749,
},
["Contrecoup de sombrepierre"] = {
171750,
},
["Rituel du Vide"] = {
171754,
171755,
171757,
274215,
287788,
305578,
309697,
312336,
313258,
316814,
318286,
318479,
318480,
422265,
458180,
1214717,
1214720,
1227312,
1227313,
1227314,
1227315,
1258682,
1258683,
1258684,
1261650,
},
["Elémenbière brun"] = {
171758,
},
["Grille-saucisses à vapeur"] = {
171760,
},
["Bannière de la fête des Brasseurs"] = {
171761,
},
["[DND] Seal"] = {
171765,
},
["Aura de vérification d’état de vol"] = {
171766,
},
["Lecture"] = {
171767,
172524,
172694,
180437,
188192,
188872,
210401,
215272,
215278,
215298,
228937,
243876,
243878,
243880,
243930,
243936,
243947,
243954,
245653,
290602,
290603,
303993,
310659,
312393,
317901,
343890,
352486,
353824,
354222,
356203,
356208,
356214,
356215,
356216,
356258,
356373,
356615,
356716,
359657,
359658,
359706,
366983,
371883,
376362,
377712,
383901,
383902,
383903,
383904,
383905,
383906,
383907,
383908,
383909,
383910,
383911,
389743,
395613,
396727,
426210,
427693,
450934,
450935,
450936,
450937,
450938,
450940,
450942,
450943,
450944,
450945,
450947,
470494,
1228282,
1254495,
1255692,
1259300,
1259301,
1259302,
1259303,
1259305,
1259306,
1259307,
1259308,
1259309,
1259310,
1259313,
1303861,
},
["Incantation de protection"] = {
171768,
171781,
},
["Rejoindre le rituel"] = {
171770,
},
["Canon de Blixthraz"] = {
171772,
},
["Coussin de salon ananas"] = {
171775,
},
["Coussin de salon vert duveteux"] = {
171776,
},
["Vérificateur de palier de Rugidan"] = {
171778,
},
["Coussin de salon zhévra"] = {
171779,
},
["Coussin de salon safari"] = {
171780,
},
["Commande du Cogn’Baff déchiqueteur"] = {
171782,
},
["Incantation de suprématie"] = {
171783,
},
["Projection emmagasinée"] = {
171785,
},
["Rot de poison"] = {
171786,
171790,
171904,
174990,
174992,
},
["Incantation de rapidité"] = {
171787,
337275,
337278,
382293,
382294,
},
["Etourdir la projection emmagasinée"] = {
171789,
},
["Désactiver"] = {
171796,
244026,
244027,
244028,
311672,
334072,
432242,
447203,
},
["Visibilité de la piste 01"] = {
171797,
},
["Visibilité de la piste 02"] = {
171798,
},
["Visibilité de la piste 03"] = {
171800,
},
["Visibilité de la piste 04"] = {
171801,
},
["Visibilité de la piste 05"] = {
171802,
},
["Glyphe du soleil"] = {
171803,
182158,
},
["Positive attitude"] = {
171804,
},
["Potamodonte saphir"] = {
171824,
},
["Bourbefleuve poil-moussu"] = {
171825,
},
["Potamodonte dos-de-boue"] = {
171826,
},
["Infernal des Flammes infernales"] = {
171827,
},
["Faucon des flèches solaire"] = {
171828,
},
["Destrier crin-d’ombre"] = {
171829,
},
["Trotte-brise rapide"] = {
171830,
},
["Pelargent apprivoisé"] = {
171831,
},
["Étalon trotte-brise"] = {
171832,
},
["Broutépine pâle"] = {
171833,
},
["Bélier de guerre vicieux"] = {
171834,
},
["Raptor de guerre vicieux"] = {
171835,
},
["Garn gueule-d’acier"] = {
171836,
},
["Morne-croc chanteguerre"] = {
171837,
},
["Loup de givre cuirassé"] = {
171838,
},
["Loup de guerre flanc-de-fer"] = {
171839,
},
["Infernal flamme-froide"] = {
171840,
},
["Grogneur apprivoisé"] = {
171841,
},
["Loup-de-givre rapide"] = {
171842,
},
["Loup redoutable anthracite"] = {
171843,
},
["Loup redoutable crin-de-poussière"] = {
171844,
},
["Mort-sur-roues de seigneur de guerre"] = {
171845,
},
["Motolame de champion"] = {
171846,
},
["Destrier cendrecrin"] = {
171847,
},
["Yéti de guerre du prétendant"] = {
171848,
},
["Gronnlin peau-solaire"] = {
171849,
},
["Rôdeur de Llothien"] = {
171850,
},
["Garn nocthurle"] = {
171851,
},
["Demonspeaker Visual"] = {
171854,
},
["Trait cuisant"] = {
171859,
},
["Destruction de fournitures"] = {
171860,
282782,
},
["Ingérence"] = {
171864,
},
["Épines avides"] = {
171873,
263891,
},
["Servo-bond"] = {
171874,
171875,
},
["Créer une commande - Forge - Quête d’introduction"] = {
171885,
173056,
},
["Soins contaminés"] = {
171886,
},
["Force LOD low"] = {
171887,
},
["Heurt solaire"] = {
171889,
},
["Le soleil"] = {
171891,
},
["Filet lacérant"] = {
171892,
},
["Big Frostfire Gun Kill Credit"] = {
171895,
},
["Invocation du vol de Nisha jusqu’à la Fissure de la fureur"] = {
171896,
171898,
},
["Création de fief"] = {
171903,
171910,
171976,
171977,
309391,
316229,
322277,
},
["Amélioration de fief"] = {
171905,
171913,
},
["Toucher le Vide"] = {
171907,
},
["Défenses ténébreuses"] = {
171908,
},
["Birman maudit"] = {
171912,
},
["Matois le Disparu"] = {
171915,
},
["Terre ! Soulève-toi !"] = {
171923,
},
["Effet d’anomalie temporelle"] = {
171925,
},
["Piège de la Main-Brisée"] = {
171927,
171931,
171932,
171994,
},
["Fendoir d’os"] = {
171928,
},
["Costume de « Yipp-Saron »"] = {
171930,
},
["Apprentissage de plans"] = {
171936,
171939,
171940,
171954,
171955,
},
["Finalisation des bâtiments"] = {
171942,
171944,
174881,
174882,
},
["Lacérer la chair"] = {
171946,
177066,
1233453,
},
["Garrison - Attack - Terrified Townie1 - Self"] = {
171947,
},
["Créer une commande (forge)"] = {
171949,
},
["Monter le démolisseur de Fer"] = {
171956,
},
["Costume exquis : « le roi-liche »"] = {
171958,
},
["Créer une commande - Forge - Commande"] = {
171959,
173066,
},
["Invocation du soldat Tristan"] = {
171960,
},
["Plume magique"] = {
171962,
171980,
171981,
313898,
},
["Obtention de ressources"] = {
171964,
171965,
219962,
},
["Mort de cristal"] = {
171969,
},
["Obtention de sujets"] = {
171971,
171972,
171978,
171979,
},
["La lame de cristal de Torvath"] = {
171973,
},
["Taxi: Shadowmoon Garrison to Ashran Staging Area"] = {
171974,
},
["Grimoire de synergie"] = {
171975,
},
["Synergie démoniaque"] = {
171982,
},
["Délier"] = {
171983,
},
["Dévorer le rylak"] = {
171985,
171986,
171988,
},
["Tenir la potion"] = {
171987,
333186,
1232222,
},
["Endoctriner"] = {
171991,
172013,
},
["Explosion sanglante d’œuf de rylak (vert, objet cible)"] = {
171995,
},
["Explosion sanglante de grand œuf de rylak (vert, objet cible)"] = {
171996,
},
["Costume de gelée"] = {
172003,
172004,
},
["Trait caustique"] = {
172005,
264971,
},
["Costume de goule"] = {
172006,
172008,
},
["Costume d’abomination"] = {
172009,
172010,
},
["Consommer le Vide"] = {
172011,
283799,
284890,
},
["Fumées asphyxiantes"] = {
172014,
172024,
},
["Costume de geist"] = {
172015,
172017,
},
["Enslaver Spawn Cosmetics"] = {
172016,
},
["Venin de piquedard"] = {
172019,
172023,
},
["Costume d’araignée"] = {
172020,
172022,
},
["Rose épanouie"] = {
172027,
172045,
},
["Tenir la corbeille à pain"] = {
172032,
},
["Have Not completed Quest 34355 Invisiblity 25"] = {
172036,
},
["Monter à la corde"] = {
172037,
191253,
291202,
},
["Costume de lutteur"] = {
172039,
},
["Destruction d’un portail"] = {
172041,
184693,
200598,
},
["Embrochage d’os"] = {
172042,
},
["Frappe finale"] = {
172046,
328927,
1259096,
},
["Fantôme violet"] = {
172047,
172048,
},
["Soleil de Santos"] = {
172049,
172050,
},
["Démon nocturne"] = {
172051,
172052,
},
["Chouette blanche"] = {
172053,
172054,
},
["Have Not completed Quest 34355 See Invisible 25"] = {
172055,
},
["Direct rapide"] = {
172057,
172614,
},
["Salve de traits de pierre"] = {
172058,
},
["Invocation d’ossements réanimés"] = {
172059,
},
["Porter l’épée cassée"] = {
172063,
},
["Invocation d’embusqué de Fer"] = {
172064,
172065,
},
["Rayonnement de poison"] = {
172066,
172069,
},
["Porter l’épée chauffée"] = {
172067,
},
["Cogniteur amorphe"] = {
172068,
172709,
172945,
173250,
178901,
},
["Porter la nouvelle épée"] = {
172072,
},
["Flèche de terre météorique"] = {
172073,
172110,
},
["Explosion d’espingole"] = {
172074,
172075,
},
["Have completed Quest 34355 Invisiblity 26"] = {
172076,
},
["Déflagration cristalline"] = {
172077,
172108,
172109,
339693,
},
["Invocation d’âme en peine de belladone"] = {
172079,
},
["Have completed Quest 34355 See Invisible 26"] = {
172080,
},
["Pensées empruntées"] = {
172084,
},
["Pensées emmagasinées"] = {
172089,
},
["Bulle de réalité"] = {
172090,
},
["Cancel Aura 172076"] = {
172091,
},
["Jouer l’introduction de la quête"] = {
172095,
},
["Pioche de mineur du péon"] = {
172100,
},
["Activer Ziri’ak"] = {
172102,
},
["Poursuivre le scénario"] = {
172103,
},
["Poigne légère de Tripétale"] = {
172107,
},
["Salve de mana"] = {
172111,
172112,
1245611,
1245612,
1245615,
1245618,
},
["Poussée terrestre"] = {
172115,
},
["Encens écœurant"] = {
172117,
},
["Prendre appui sur la pelle"] = {
172121,
},
["Laughing Skull Mask Visual"] = {
172123,
295918,
},
["Invocation de poteau"] = {
172124,
},
["On m’attaque !"] = {
172134,
},
["Concordat corrompu par la nuit"] = {
172138,
},
["Shivarra"] = {
172143,
172144,
242811,
},
["Invocation d’un fragment du Vide"] = {
172151,
},
["Portail du Vide instable"] = {
172152,
},
["Jouer le premier indice"] = {
172154,
},
["Jouer le deuxième indice"] = {
172155,
},
["Salut des amis à moins de 10 mètres"] = {
172156,
},
["Time-Lost Ghost Visual"] = {
172157,
},
["Réveiller les morts"] = {
172158,
172436,
172437,
178433,
178434,
266167,
266176,
},
["Énergie d’atrophie"] = {
172159,
},
["Éclats de Vide"] = {
172161,
172162,
175175,
175176,
176875,
371834,
1266647,
1266648,
},
["Extraire une charge"] = {
172175,
174399,
},
["Charge extraite"] = {
172177,
174408,
},
["Juxtaposition temporelle - Abandon"] = {
172180,
},
["Boule aquatique"] = {
172182,
},
["Spécialité de Nakada"] = {
172183,
},
["Sujet de test"] = {
172184,
},
["Ejecter"] = {
172192,
172195,
252128,
},
["Donne un coup de main…"] = {
172258,
},
["Œil d’Anzu"] = {
172318,
172665,
172668,
179202,
181492,
181496,
185128,
},
["Séraphin"] = {
172320,
172321,
},
["Téléportation en bas"] = {
172323,
185453,
187745,
343168,
},
["Missiles à tête chercheuse de rylaks"] = {
172324,
179948,
},
["Botani Nature Cosmetic Channel"] = {
172325,
},
["Chevaucher le Rylakinator de Sombreflux-3000"] = {
172326,
},
["Set Self to Normal Phase"] = {
172329,
},
["Explosion de caisse"] = {
172331,
},
["Sujet : Boulette"] = {
172335,
232004,
330698,
},
["Vents furieux"] = {
172336,
172337,
184920,
221202,
221204,
228887,
},
["Courber la réalité"] = {
172338,
172339,
},
["Utiliser les commandes du canon"] = {
172340,
},
["Appel de vents furieux"] = {
172341,
},
["Monter la tourelle de Fer"] = {
172342,
},
["Jouer le troisième indice"] = {
172344,
},
["Stérilisation"] = {
172345,
172346,
208499,
208500,
208501,
208506,
211615,
211617,
214582,
214583,
218247,
408900,
},
["Monter l’étoile de Fer"] = {
172348,
283274,
},
["Lancer l’étoile de Fer"] = {
172349,
},
["A Choice to Make: Workshop Tracking Event Quest Complete - Horde 02"] = {
172353,
},
["A Choice to Make: Workshop Tracking Event Quest Complete - Alliance 02"] = {
172354,
},
["Animation de vieux os"] = {
172355,
},
["A Choice to Make: Stables Tracking Event Quest Complete - Alliance 02"] = {
172356,
},
["A Choice to Make: Stables Tracking Event Quest Complete - Horde 02"] = {
172358,
},
["Piétinement poussiéreux"] = {
172362,
},
["Jouer le quatrième indice"] = {
172363,
},
["Gorgrond - Barrière du trésor de l’arène - Ouvrir la méthode et valider"] = {
172364,
},
["Entaille irrégulière"] = {
172366,
193686,
218506,
270463,
400941,
450176,
451246,
},
["Call of the Raven Mother - Complete Event"] = {
172367,
},
["Sérum anti-venin des flots noirs"] = {
172368,
172541,
},
["Abandon \"Call of the Raven Mother"] = {
172369,
},
["Droit en prison !"] = {
172370,
172372,
},
["Morsure au tendon"] = {
172374,
},
["Call of the Raven Mother - Summon"] = {
172375,
},
["Huile d’ammonite de feu"] = {
172376,
172542,
},
["Vapeurs asphyxiantes"] = {
172379,
172382,
387582,
387584,
387589,
},
["Invocation de SH-33p"] = {
172381,
},
["Finalize Buildings"] = {
172384,
172385,
},
["Test Poison"] = {
172389,
},
["Crachement de venin"] = {
172390,
1283385,
},
["Sujet : Abu’gar"] = {
172392,
},
["Recueil : Disparition"] = {
172399,
},
["Lâcher les munitions"] = {
172407,
},
["Etat ténébreux du Vide"] = {
172408,
413720,
},
["Ping Rider"] = {
172409,
},
["Test Disease"] = {
172410,
},
["Imprégnation du Vide"] = {
172412,
220335,
420876,
1227471,
1233734,
1255429,
1261356,
1297591,
},
["Poser la tente"] = {
172413,
172501,
172502,
172503,
172504,
172505,
172507,
172508,
172509,
172510,
172511,
172512,
172513,
172514,
172515,
172516,
172517,
172518,
172519,
172520,
172521,
172522,
172523,
},
["Rafale tourbillonnante"] = {
172415,
},
["Touché par le Vide : Rafale tourbillonnante"] = {
172416,
},
["Test Effect - Poison"] = {
172418,
},
["Effondrement du Vide"] = {
172421,
188267,
189210,
244789,
244906,
245280,
245282,
245347,
267008,
303926,
306881,
307632,
309466,
309771,
329569,
448403,
448405,
1228052,
1263529,
1263530,
1263531,
1263534,
},
["Intro Effect 1"] = {
172422,
},
["Forcer l’envoi de l’évènement 1.0"] = {
172423,
},
["Well-Rested Tracking Aura"] = {
172424,
230389,
},
["Bien reposé"] = {
172425,
222116,
230390,
},
["Déflagration désorientante"] = {
172426,
},
["Taxi: Frostfire Garrison to Ashran Staging Area, Ashran"] = {
172428,
},
["Touchée par le Vide : Déflagration désorientante"] = {
172429,
},
["Intro Effect 2"] = {
172430,
},
["Forcer l’envoi de l’évènement 2.0"] = {
172431,
},
["Taxi : Fief d’Ombrelune vers la mine de la Masse-Sanglante, crête de Givrefeu"] = {
172432,
},
["Forcer l’envoi de l’évènement 3"] = {
172433,
},
["Intro Effect 3"] = {
172434,
},
["Test Magic Debuff"] = {
172435,
},
["Intro Effect 4"] = {
172439,
},
["Forcer l’envoi de l’évènement 4"] = {
172440,
},
["Intro Effect 5"] = {
172441,
},
["Forcer l’envoi de l’évènement 5"] = {
172442,
},
["Intro Effect 6"] = {
172443,
},
["Forcer l’envoi de l’évènement 6"] = {
172444,
},
["Œuf de wyrm de givre"] = {
172445,
},
["Tent Visual"] = {
172446,
172462,
172463,
172464,
172465,
172467,
172468,
172470,
172471,
172472,
172473,
172476,
172478,
172480,
172484,
172487,
172488,
172489,
172490,
172491,
172492,
172493,
172494,
},
["Test Magic Debuff - Enemy"] = {
172447,
},
["Canalisation de givre de briseur gangrené"] = {
172448,
},
["Hurlement spectral"] = {
172449,
172451,
172453,
174555,
},
["Canalisation de feu de briseur gangrené"] = {
172455,
},
["Cosmetic Void Whirl"] = {
172456,
},
["Ancien gardien de nid"] = {
172460,
172632,
},
["Suivi de Reshad"] = {
172461,
},
["Croc de loup-de-givre ancien"] = {
172466,
},
["Téléportation à la bibliothèque"] = {
172475,
},
["Reshad - Début de Sur des ailes d’ébène"] = {
172481,
},
["Sujet : Cronan"] = {
172483,
345915,
345962,
},
["Brûler le manuel d’entraînement"] = {
172496,
},
["Peut voir la véritable forme de Kairoz"] = {
172506,
},
["Déflagragneau"] = {
172525,
},
["General Trigger 55"] = {
172530,
253734,
},
["Lâcher le manuel"] = {
172531,
172532,
},
["Force general trigger 55"] = {
172533,
},
["Bandage antiseptique"] = {
172539,
},
["Parchemin de requinquage"] = {
172548,
},
["Nat Pagle Spawn Controller Aura"] = {
172552,
},
["Fureur du roi-serre"] = {
172553,
},
["Tenir le chaton"] = {
172554,
},
["Houx-lléluia !"] = {
172566,
},
["Cancel Nat Pagle Spawn Controller Aura"] = {
172569,
},
["Truffe fantomatique"] = {
172571,
},
["Bond tourbillonnant"] = {
172576,
172577,
172578,
172579,
},
["Fouissement d’ambiance de goren"] = {
172580,
},
["Minuterie du poulet"] = {
172584,
},
["Tenir l’elekk en peluche"] = {
172587,
},
["Invocation du soldat Frappe-Sabot"] = {
172590,
},
["Toucher de fusion"] = {
172607,
},
["Infestation subversive"] = {
172609,
},
["Gouttelettes collantes"] = {
172612,
},
["Rafale perturbante"] = {
172613,
},
["Apparition des gentils"] = {
172617,
},
["Flammes incessantes"] = {
172618,
175854,
},
["Trait encornant"] = {
172619,
179362,
},
["Luchador Achievement Tracker"] = {
172621,
185307,
},
["Eaux torrentielles"] = {
172622,
},
["Vents hurleurs"] = {
172624,
},
["Bouteille de graisse"] = {
172625,
},
["Louer la Lumière"] = {
172626,
173487,
},
["Barrière divine"] = {
172627,
},
["Fiole de graisse"] = {
172628,
172629,
172649,
},
["Sethekk Hollow: Summon Kurekk Guardian"] = {
172633,
},
["Sethekk Hollow: Kurekk Guardian"] = {
172634,
},
["Epine dentelée"] = {
172635,
},
["Graisse glissante"] = {
172636,
},
["Attachment Point Axis Check State"] = {
172637,
},
["Souffle toxique"] = {
172640,
177909,
276315,
298502,
315980,
1306668,
1306669,
},
["Baguette de mort"] = {
172641,
},
["Test Duration Reduction"] = {
172642,
},
["Magnétite d’archéologue de Draenor"] = {
172644,
},
["Carte d’archéologue de Draenor"] = {
172645,
},
["Invocation de Nobundo"] = {
172647,
},
["Griffe transperçante"] = {
172650,
},
["Tranchant dentelé"] = {
172657,
192315,
298739,
298756,
313673,
344311,
344312,
},
["Start Intro Conversation"] = {
172658,
},
["Garrison - Attack - Ogre Spawn in, Pre-"] = {
172663,
},
["Canalisation gangrenée de briseur gangrené"] = {
172664,
},
["Contact électrique"] = {
172667,
386722,
},
["Garrison - Attack - Ogre Spawn in"] = {
172671,
},
["Accès à l’artéfact"] = {
172674,
},
["Rune de terre"] = {
172684,
172687,
172812,
172815,
172821,
375418,
},
["Start Post-Trash Convo"] = {
172686,
},
["Supplanter le saut"] = {
172689,
},
["Charge débridée"] = {
172690,
172692,
},
["Réflectogivrefeu"] = {
172693,
},
["Requin terrestre"] = {
172695,
},
["Kurekk Guardian: Nest Lines Controller"] = {
172699,
},
["Appât universel de Nat"] = {
172700,
},
["Bulle"] = {
172702,
228168,
255565,
255566,
258478,
260660,
260662,
262642,
267642,
273275,
273290,
276122,
281962,
299628,
397391,
397392,
427096,
427772,
429435,
429437,
430246,
452748,
469817,
469819,
469821,
1217453,
1217493,
1225808,
1244250,
},
["Jet de marteau"] = {
172703,
},
["Conservation de puissance"] = {
172707,
},
["Annulation"] = {
172716,
230083,
230094,
230098,
230115,
313460,
404705,
404711,
410031,
1279657,
1308875,
1308876,
1308877,
},
["Pierre grondante"] = {
172721,
},
["Heurt de pierre"] = {
172722,
},
["Vaporisation de venin"] = {
172727,
173052,
202411,
202414,
310245,
1264265,
1264303,
},
["Cri de la mère des couvées"] = {
172729,
172730,
172731,
459347,
459348,
459355,
},
["Sujet : Penny Fourbidubas"] = {
172735,
},
["Vengeance primordiale"] = {
172738,
172739,
172740,
},
["Arracheur de membres"] = {
172744,
172754,
},
["\"Let the Hunt Begin\" - Personal Phase Pre-Load"] = {
172745,
},
["Trait de bouclier divin"] = {
172755,
},
["Pépé"] = {
172762,
179795,
181943,
188244,
188245,
188246,
188247,
192473,
221341,
241731,
242014,
275094,
275443,
303586,
316936,
433945,
433973,
433977,
438544,
},
["Balle incendiaire"] = {
172771,
176281,
176902,
},
["Éclatement du sol"] = {
172774,
258199,
314524,
314530,
314540,
314546,
336127,
343125,
343131,
343132,
343134,
343137,
374427,
374428,
374429,
397338,
465828,
1270860,
},
["Araignées gongs"] = {
172776,
},
["Cristaux de sang"] = {
172788,
},
["Canalisation primordiale"] = {
172789,
},
["Fill Ritual Power Meter"] = {
172790,
},
["Ritual Power Meter"] = {
172791,
},
["Aftermath Aura - Applause Trigger"] = {
172792,
},
["Canalisation sur le boss"] = {
172793,
},
["Fief - Attaque - Lumière ambiante - Horde de Fer"] = {
172794,
},
["Fief - Attaque - Lumière ambiante - Conseil des ombres"] = {
172796,
},
["Fief - Attaque - Lumière ambiante - Ombrelune"] = {
172797,
},
["Kurekk Guardian: Quest Accept Trigger"] = {
172798,
},
["Balles incendiaires"] = {
172802,
},
["Cosmetic Green Fire - JSB"] = {
172804,
},
["Tourner la statue"] = {
172805,
179469,
180514,
},
["Attaque de fief - Quête de niveau maximum"] = {
172806,
},
["Sujet : Glirin"] = {
172808,
},
["Allumer le feu de joie"] = {
172809,
},
["Aura de rafraîchissement"] = {
172811,
},
["Arche de course"] = {
172820,
},
["Jet de toile"] = {
172827,
172828,
172832,
172850,
372124,
372129,
385083,
450597,
453110,
453114,
458087,
},
["Monter le lanceur de troupes"] = {
172831,
},
["Créer une commande - Alchimie - Quête d’introduction"] = {
172833,
173063,
},
["Créer une cargaison - Enchantement - Quête d’introduction"] = {
172834,
173064,
},
["Créer une cargaison - Ingénierie - Quête d’introduction"] = {
172835,
173062,
},
["Créer une cargaison - Calligraphie - Quête d’introduction"] = {
172836,
173060,
},
["Créer une cargaison - Joaillerie - Quête d’introduction"] = {
172837,
173059,
},
["Créer une cargaison - Travail du cuir - Quête d’introduction"] = {
172838,
173058,
},
["Créer une cargaison - Couture - Quête d’introduction"] = {
172839,
173057,
},
["Créer une commande - Alchimie - Commande"] = {
172840,
},
["Créer une cargaison - Enchantement - Cargaison"] = {
172841,
173065,
},
["Créer une cargaison - Ingénierie - Cargaison"] = {
172842,
173072,
},
["Créer une cargaison - Calligraphie - Cargaison"] = {
172843,
173071,
},
["Créer une cargaison - Joaillerie - Cargaison"] = {
172844,
173070,
},
["Créer une cargaison - Travail du cuir - Cargaison"] = {
172845,
173069,
},
["Créer une cargaison - Couture - Cargaison"] = {
172846,
173068,
},
["Énergie bleue"] = {
172848,
},
["\"The Eldest\" - Personal Phase Pre-Load"] = {
172849,
},
["Créer une commande (alchimie)"] = {
172853,
},
["Créer une cargaison (enchantement)"] = {
172854,
},
["Créer une cargaison (ingénierie)"] = {
172855,
},
["Créer une cargaison (calligraphie)"] = {
172856,
},
["Créer une cargaison (joaillerie)"] = {
172857,
},
["Créer un chargement (travail du cuir)"] = {
172858,
},
["Créer une cargaison (couture)"] = {
172859,
},
["Effet d’invocation de coffre"] = {
172861,
172934,
},
["Artéfact primordial"] = {
172862,
172875,
173905,
},
["Traîneau à munitions"] = {
172863,
172867,
},
["Embraser le feu de joie"] = {
172868,
174723,
},
["Tremblement"] = {
172871,
1287402,
},
["Charge coupante"] = {
172885,
172889,
1258449,
1258450,
1258451,
},
["Sujet : esprit de Xuk le Décharné"] = {
172894,
},
["Projection de magie : Gangrène"] = {
172895,
172915,
172917,
},
["Incantation périodique de fusée"] = {
172896,
},
["Summon NPCs"] = {
172900,
172927,
},
["Couvée de jeunes araignées"] = {
172902,
172905,
},
["Visuel du grappin"] = {
172909,
215221,
218237,
221043,
},
["Infestation d’arachnides"] = {
172913,
},
["Explosion infestée"] = {
172914,
309403,
1296352,
1296355,
},
["Sujet : rangari Erdanii"] = {
172916,
},
["Choc de barrière élémentaire"] = {
172918,
},
["Invocation de Gazleu"] = {
172926,
296876,
297516,
299856,
},
["Relique de Rukhmar"] = {
172929,
},
["Ajouter de l’encens - Premier"] = {
172930,
},
["Désactivation du portail d’accès"] = {
172931,
172937,
173802,
173810,
173814,
173818,
190371,
},
["Invocation de la rangari Erdanii"] = {
172933,
},
["Canalisation de Phylarque (Repousse)"] = {
172936,
},
["LeCraft Enchant Visual Test"] = {
172938,
},
["Rugissement du briseur de monde"] = {
172942,
},
["Inspiration brutale"] = {
172943,
},
["Faire exploser la grenade en fer"] = {
172944,
},
["Voulez-vous un fascicule ?"] = {
172946,
},
["Lancer l’enfonce-porte"] = {
172952,
172953,
172961,
},
["Add Blessed Water - First"] = {
172954,
},
["Flask Tracker"] = {
172956,
},
["Dépouillez-les complètement"] = {
172957,
},
["Fruit Tracker"] = {
172958,
},
["Gem Tracker"] = {
172959,
},
["Crate Tracker"] = {
172960,
},
["Enfonce-porte"] = {
172963,
},
["Frappe brisante"] = {
172982,
172983,
174930,
176296,
177182,
248375,
},
["Add Feathers - First"] = {
172985,
},
["Renforcer l’arme runique"] = {
172986,
317230,
392962,
392963,
1230959,
1231100,
},
["Visual Test Spell [Internal Only]"] = {
172988,
},
["Add Scroll - First"] = {
172991,
},
["Tir de fusil de fortune"] = {
172992,
},
["Décharge de fusil"] = {
172995,
},
["Boire la bière"] = {
172996,
174780,
174781,
175197,
271692,
271693,
403452,
436802,
1232892,
},
["Tome interdit"] = {
172997,
},
["Engeance de la Lanticore"] = {
172998,
},
["Fil de détente"] = {
172999,
173007,
231539,
231540,
231553,
1242834,
},
["Déclencheur général 50"] = {
173004,
},
["Invocation d’Awbee"] = {
173012,
173013,
},
["Zealot Ritual Channel"] = {
173019,
},
["Summon Zealot 1"] = {
173030,
},
["Summon Zealot 2"] = {
173031,
},
["Décharge électrostatique"] = {
173033,
173034,
283808,
},
["Summon Zealot 3"] = {
173036,
},
["Beurré"] = {
173037,
},
["Summon Zealot 4"] = {
173038,
},
["Roben - Field Cook - Conversation"] = {
173041,
},
["Gel de l’esprit"] = {
173047,
282151,
283490,
413672,
},
["Marqueur de sol"] = {
173048,
173073,
},
["Lianes prenantes"] = {
173050,
},
["Inhalation d’encens"] = {
173053,
},
["Créer une cargaison - Alchimie - Cargaison"] = {
173067,
},
["Vortex et bâton de foudre"] = {
173074,
},
["Chaînes tourbillonnantes"] = {
173075,
173105,
173108,
},
["Bouclier d’os"] = {
173076,
175562,
175563,
175901,
186682,
195181,
208137,
232049,
259536,
266201,
290542,
333293,
},
["Présence de champion"] = {
173091,
177188,
},
["Essence rémanente d’Aegwynn"] = {
173101,
},
["Nourriture invoquée"] = {
173110,
},
["Invocation d’alpha du Vide"] = {
173119,
},
["Tempête de givre"] = {
173120,
233579,
233584,
233585,
233586,
363535,
363544,
364544,
},
["AAARH"] = {
173125,
},
["Tremblements grondants"] = {
173128,
173130,
278709,
279522,
279523,
279553,
279556,
},
["Téléportation de la chouette"] = {
173136,
},
["Téléportation vers A’shran - Alliance"] = {
173140,
},
["Sethe: Quest Accept"] = {
173141,
},
["Téléportation vers A’shran - Horde"] = {
173143,
176802,
},
["Lianes restauratrices"] = {
173159,
},
["Effet de portail : Talador"] = {
173162,
},
["Portail : Talador"] = {
173163,
},
["Elodor Elder Dinner - Conversation"] = {
173171,
},
["Griffes étripeuses"] = {
173173,
173876,
174820,
184025,
194639,
258143,
304538,
1284583,
},
["Double morsure ardente"] = {
173174,
222049,
},
["Explosion élémentaire : hâte"] = {
173183,
},
["Explosion élémentaire : Maîtrise"] = {
173184,
},
["Sujet : Benjamin Gibb"] = {
173193,
},
["Red Zangar State"] = {
173194,
},
["Invocation de Benjamin Gibb"] = {
173199,
},
["Sauver le citoyen"] = {
173200,
},
["Images brûlantes"] = {
173217,
173218,
173219,
},
["Bond brûlant"] = {
173220,
173221,
},
["Prototype d’arme"] = {
173223,
173224,
},
["Visuel du prototype d’arme"] = {
173225,
},
["Cristal de la Lame-Ardente"] = {
173226,
},
["Taxi: Shadowmoon Garrison to Pinchwhistle Gearworks, Spires"] = {
173227,
},
["Serres tranchantes"] = {
173230,
196673,
196682,
256261,
},
["Enchaînement brutal"] = {
173237,
174491,
455501,
},
["Rage du combat de Fer"] = {
173238,
},
["Frappe effroyable"] = {
173240,
221139,
339975,
},
["Invocation de cogniteur amorphe"] = {
173242,
},
["Paf et repaf !"] = {
173243,
},
["Apparition de pustules"] = {
173247,
173249,
173252,
},
["Kill Credit to Player Only"] = {
173248,
291630,
298975,
324926,
326565,
328769,
335529,
335983,
337373,
340504,
342715,
342723,
343077,
344507,
344510,
344992,
345047,
345220,
345526,
346810,
346814,
346915,
346916,
346919,
346920,
346921,
346922,
346923,
346924,
346925,
346926,
346927,
346928,
346929,
346930,
346931,
348955,
394358,
},
["Taxi: Frostfire Garrison to Pinchwhistle Gearworks, Spires"] = {
173251,
},
["Frappe ignoble"] = {
173253,
1261758,
},
["Corporéité fugace"] = {
173256,
},
["Autorité impie"] = {
173257,
316941,
},
["Ashran Taxi Path"] = {
173259,
},
["Bouclier protectronique"] = {
173260,
173309,
},
["Destin du Bosquet"] = {
173262,
173263,
173298,
},
["Puissance acquise"] = {
173264,
173676,
190678,
190765,
},
["Zap !"] = {
173265,
247424,
284182,
295303,
366684,
391261,
456414,
1216805,
1294992,
1294995,
},
["Fusée méca-explosive"] = {
173266,
173308,
},
["Hurlement à glacer le sang"] = {
173267,
207865,
453577,
},
["Téléportation pour A’shran"] = {
173268,
176807,
176809,
},
["Entaille ravageuse"] = {
173269,
173270,
173271,
214430,
},
["Éclats dorsaux"] = {
173275,
173276,
173277,
173278,
},
["Décharge volatile"] = {
173280,
267156,
277511,
450731,
},
["Invocation de vase volatile"] = {
173282,
},
["Énergie holographique"] = {
173283,
},
["Poussière chargée de spores"] = {
173284,
},
["Hemet's Heartseeker (DND)"] = {
173286,
},
["Cherche-cœur d’Hemet"] = {
173287,
173288,
173289,
},
["Créature intelligente transformée"] = {
173305,
},
["Lance dentelée"] = {
173307,
},
["Rétribution"] = {
173313,
284449,
},
["Marque de l’Orbite-Sanglante"] = {
173321,
173322,
173323,
},
["Chausse-trapes dentelées"] = {
173324,
173325,
173336,
1272285,
1272289,
1272299,
1272346,
1289621,
},
["Artillerie"] = {
173327,
173332,
173334,
182093,
182094,
182095,
182108,
182280,
182328,
186539,
191455,
},
["Placer la nourriture invoquée"] = {
173333,
},
["Sol chargé"] = {
173341,
173344,
258231,
258234,
368476,
368715,
},
["Création de tribut de conquérant"] = {
173348,
},
["Ruée écrasante"] = {
173350,
173351,
173352,
173384,
395103,
395104,
395105,
395106,
395107,
},
["Ajustement de plaques en véracier"] = {
173353,
173355,
},
["Bombe de glace"] = {
173357,
201960,
201961,
201986,
201989,
201993,
201994,
214584,
},
["Ogre effrayant"] = {
173359,
},
["Ping de Frappe écrasante"] = {
173361,
},
["Garrison - Add Vignette Icon - Enemy Invader"] = {
173364,
},
["Froid comme la pierre"] = {
173365,
175397,
},
["Prêt sans arme"] = {
173366,
},
["Pet Toy - Fetch Ball - Has Ball (Rubber Duck)"] = {
173369,
},
["Jouet pour familier - Baballe (canard en caoutchouc) - Déclenchement changement d’action"] = {
173371,
},
["Infusion énergisante"] = {
173377,
422031,
},
["Morsure tranchante"] = {
173378,
263900,
265536,
285874,
285875,
365336,
366275,
375475,
},
["Radiance sacrée"] = {
173379,
215433,
349923,
349929,
424431,
424432,
1259212,
},
["Botani Water Cosmetic Channel"] = {
173380,
},
["Sethe: Quest Complete"] = {
173381,
},
["End Flavor Conversation Bunny"] = {
173382,
},
["Pet Toy - Fetch Ball - Has Ball (Football)"] = {
173385,
},
["Jouet pour familier - Baballe (ballon) - Déclenchement changement d’action"] = {
173387,
},
["Start P2"] = {
173389,
},
["Douleurs stomacales"] = {
173391,
},
["La puissance de Kairoz"] = {
173392,
},
["Sethe: Quest Complete 02"] = {
173393,
},
["General Trigger 3 (Target Self and Summons)"] = {
173394,
},
["Jouet pour familier - Baballe (Murloc en peluche) - Déclenchement changement d’action"] = {
173396,
},
["Pet Toy - Fetch Ball - Throw Ball (Murloc Plush)"] = {
173397,
},
["Pet Toy - Fetch Ball - Has Ball (Murloc Plush)"] = {
173399,
},
["Zangarra Shortcut"] = {
173402,
},
["Summon - Khadgar - Alliance - (After Telescope Interact)"] = {
173403,
},
["Test Spell For Bug"] = {
173405,
},
["Pet Toy - Fetch Ball - Has Ball (Bone)"] = {
173407,
},
["Jouet pour familier - Baballe (nonos) - Déclenchement changement d’action"] = {
173408,
},
["Extase des Arcanes"] = {
173410,
},
["Scroll Flip [Internal Only]"] = {
173413,
},
["Petit ballon"] = {
173416,
},
["Création d’os brisé"] = {
173417,
173492,
},
["Récupération des Arcanes"] = {
173422,
},
["Tenir l’artéfact"] = {
173423,
},
["Ecoulement de pus"] = {
173427,
},
["Mort brûlante"] = {
173428,
283333,
283722,
290044,
360037,
},
["Wall Knockback FX"] = {
173433,
},
["GoGoGo"] = {
173436,
195355,
},
["Projectile irrésistible"] = {
173442,
},
["Summon - Khadgar - Horde - (After Telescope Interact)"] = {
173443,
},
["Créer une cargaison - Comptoir"] = {
173448,
174292,
174293,
174294,
174295,
174296,
174297,
174298,
174299,
174300,
174301,
175225,
175226,
175227,
175228,
175229,
175230,
175231,
175232,
175233,
175234,
175235,
},
["Invocation de Tormmok"] = {
173449,
},
["Maintien de Tormmok"] = {
173450,
},
["Tormmok Tracking Quest"] = {
173452,
},
["Infusion sanglante"] = {
173453,
},
["Déclencheur général 70 véhicule"] = {
174091,
},
["Garrison - Attack - Shadow Council - Summon Circle Controller Beam"] = {
173456,
},
["Garrison - Attack - Shadow Council - Summoning Circle Controller"] = {
173457,
},
["Fief - Attaque - Conseil des ombres - Cercle d’invocation"] = {
173460,
},
["Standing in the Light [INTERNAL ONLY]"] = {
173462,
},
["Give Item - Wayfarer's Bonfire"] = {
173463,
},
["Cancel Light [INTERNAL ONLY]"] = {
173464,
},
["Jauge de puissance du drain rituel"] = {
173465,
},
["Crédit de quête : donner au capitaine Brak"] = {
173466,
},
["Armement enchanté"] = {
173467,
173472,
},
["Aura de rituel terminé"] = {
173469,
},
["Gueule acide"] = {
173471,
},
["Colonne de lumière de Khadgar"] = {
173473,
174131,
174575,
},
["Fief - Conseil des ombres - Apparition de démon"] = {
173475,
},
["Garrison - Attack - Shadow Council - Summoning Circle Spawn Aura"] = {
173476,
},
["Annuler Colonne de lumière"] = {
173478,
174587,
},
["Fail - Krika Says Timeout Failure Text"] = {
173483,
},
["Jauge de puissance du rituel inférieur"] = {
173486,
},
["Sésame !"] = {
173490,
},
["Activation de portail d’accès ogre"] = {
173493,
173504,
173550,
173554,
173806,
173809,
173811,
173815,
173817,
173819,
173821,
190372,
190375,
},
["Permanent Feign Death (Slump Anim Kit)"] = {
173495,
},
["Chirurgie osseuse"] = {
173496,
},
["Renversement d’anneau"] = {
173500,
174144,
},
["Activation du portail d’accès"] = {
173503,
173553,
173797,
173808,
173816,
173820,
190374,
},
["Garrison - Attack - Shadow Council - Summon Circle Beam"] = {
173508,
},
["Facing Spell (1) - Unit Face A Unit"] = {
173509,
},
["Facing Spell (2) - Unit Face A Unit"] = {
173510,
},
["Cast Time Spell"] = {
173511,
},
["Esprit persistant"] = {
173519,
},
["Insigne du commandant de la garde Branson"] = {
173520,
},
["Supplique divine"] = {
173521,
415244,
415246,
},
["Aura de suivi de cible"] = {
173523,
},
["Invocation de l’étoile de Fer"] = {
173524,
173525,
283266,
},
["Guet de l’Ombre"] = {
173528,
},
["Copy Threat List To Vehicle"] = {
173531,
},
["Spore de Zangar"] = {
173532,
},
["Inflexible"] = {
173534,
324725,
324728,
324734,
332754,
333083,
333085,
333087,
333089,
335303,
457529,
},
["Tours de défense"] = {
173541,
},
["Spore cramoisie"] = {
173542,
},
["Spore umbretourbe"] = {
173543,
},
["Spore aquatique"] = {
173544,
},
["Spore brillante"] = {
173547,
},
["Sinistre labeur"] = {
173548,
},
["Tenez bon !"] = {
173549,
},
["Pluie de gangrefeu"] = {
173561,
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
["Alignement céleste"] = {
173562,
194223,
383410,
390381,
395022,
},
["Venin de flagellant"] = {
173563,
176000,
337566,
441510,
},
["Force résistible"] = {
173567,
},
["S’équiper d’un casque"] = {
173568,
},
["Boules de naphtaline"] = {
173569,
173570,
173573,
},
["Casse-tête"] = {
173577,
269187,
269192,
},
["Assaut d’envergure"] = {
173582,
292903,
320734,
347091,
},
["Rugissement explosif"] = {
173585,
},
["Rejoindre la boulonnerie de Sifflepince (Flèches)"] = {
173589,
},
["Poussière putréfiée"] = {
173592,
173593,
},
["Les rites des prêtres de la serre"] = {
173594,
173610,
},
["Essence vitale"] = {
173595,
330523,
330524,
330525,
330682,
},
["Gangrerune"] = {
173596,
173597,
173677,
173680,
173689,
173690,
173691,
173692,
173693,
173695,
173758,
173807,
180378,
227418,
},
["Choix d’ennemi juré des Humains"] = {
173598,
},
["Choix d’ennemi juré des Nains"] = {
173599,
},
["Choix d’ennemi juré des Gnomes"] = {
173600,
},
["Choix d’ennemi juré des Elfes de la nuit"] = {
173601,
},
["Choix d’ennemi juré des Draeneï"] = {
173602,
},
["Choix d’ennemi juré des Worgens"] = {
173603,
},
["Choix d’ennemi juré des Pandarens"] = {
173605,
174263,
},
["Invocation de script principal"] = {
173606,
},
["Flammes sauvages"] = {
173616,
173618,
173763,
173796,
173799,
173823,
173824,
173827,
400999,
401001,
401254,
401264,
406265,
406272,
1278896,
1278898,
1278901,
1278953,
1278955,
1278956,
1278958,
1278959,
},
["Plus d’ennemi juré"] = {
173617,
173747,
},
["Pilier de pierre"] = {
173619,
173621,
173622,
173744,
173787,
173792,
173840,
173926,
173929,
173931,
173933,
173946,
173972,
175052,
375968,
375990,
375991,
376014,
376015,
},
["Tir d’ennemi juré"] = {
173620,
},
["Fumigène"] = {
173623,
173645,
436127,
},
["Vivianne Tracking Quest"] = {
173624,
},
["Aeda Brightdawn Tracking Quest"] = {
173625,
},
["Talonpriest Ishaal Tracking Quest"] = {
173626,
},
["Delvar Ironfist Tracking Quest"] = {
173627,
},
["Defender Illona Tracking Quest"] = {
173628,
},
["Invocation de Vivianne"] = {
173630,
175951,
},
["Invocation d’Aeda Brillaube"] = {
173631,
175949,
},
["Invocation du prêtre de la serre Ishaal"] = {
173632,
},
["Invocation de Delvar Poing-de-Fer"] = {
173633,
175947,
},
["Invocation du défenseur Illona"] = {
173634,
175943,
},
["Maintien de Vivianne"] = {
173635,
175952,
},
["Maintien d’Aeda Brillaube"] = {
173636,
175950,
},
["Maintien du prêtre de la serre Ishaal"] = {
173637,
},
["Maintien de Delvar Poing-de-Fer"] = {
173638,
175948,
},
["Maintien du défenseur Illona"] = {
173639,
175945,
},
["Marque de sentinelle"] = {
173641,
1253601,
1266960,
},
["Poing perforateur"] = {
173643,
},
["Invocation d’un compagnon hibou"] = {
173644,
},
["Ogre Waygate - Activation"] = {
173646,
},
["Tormmok vaincu"] = {
173649,
173656,
},
["Défenseur Illona vaincue"] = {
173657,
173662,
},
["Delvar Poing-de-Fer vaincu"] = {
173658,
173664,
},
["Prêtre de la serre Ishaal vaincu"] = {
173659,
173665,
},
["Aeda Brillaube vaincue"] = {
173660,
173663,
},
["Vivianne vaincue"] = {
173661,
173666,
},
["Kill Credit:Senior Peon II"] = {
173673,
},
["Touché par les Arcanes"] = {
173679,
},
["Defense of Karabor - End Scene"] = {
173681,
},
["Chrysalide"] = {
173684,
173696,
173715,
173733,
202424,
},
["Sekara entame le trépas de Ralshiara"] = {
173687,
},
["Defense of Karabor - Celebration Scene"] = {
173694,
},
["I Was Framed! Achievement Trigger"] = {
173698,
},
["Crédit de confirmation de la Horde"] = {
173699,
},
["Lasso trop éloigné"] = {
173701,
224787,
},
["Lasso brisé"] = {
173702,
224788,
},
["Etendard de bataille effroyable"] = {
173703,
175077,
175087,
176302,
176314,
176316,
},
["Frappe de spores"] = {
173711,
273489,
},
["Invocation de scène - Conséquences du chapitre 09"] = {
173712,
},
["Illusion : Agilité"] = {
173716,
},
["Illusion : Maître de guerre"] = {
173717,
},
["Illusion : Berserker"] = {
173718,
},
["Illusion : Puissance des sorts supérieure"] = {
173719,
},
["Illusion : Croisé"] = {
173720,
},
["Illusion : Force élémentaire"] = {
173721,
},
["Illusion : Exécutrice"] = {
173722,
217253,
},
["Illusion : Arme flamboyante"] = {
173723,
},
["Illusion : Caché"] = {
173724,
},
["Illusion : Glissement de terrain"] = {
173725,
},
["Illusion : Vol de vie"] = {
173726,
},
["Illusion : Mangouste"] = {
173727,
217255,
},
["Illusion : Empoisonné"] = {
173728,
217768,
},
["Illusion : Torrent de puissance"] = {
173729,
217263,
},
["Illusion : Éruption de sort"] = {
173730,
},
["Illusion : Frappe"] = {
173731,
},
["Illusion : Impie"] = {
173732,
},
["Invocation de Keegan"] = {
173734,
},
["Scène de nettoyage du client"] = {
173736,
},
["Mount Response"] = {
173738,
178824,
178825,
178826,
178827,
178829,
178830,
178831,
178832,
178833,
178834,
178835,
},
["Defense of Karabor - Celebration Conversation"] = {
173739,
},
["Activer"] = {
173741,
213850,
229575,
229694,
249972,
255679,
267589,
270010,
270054,
298542,
322999,
324713,
326089,
330426,
330427,
330432,
339485,
352830,
363752,
363754,
365986,
365987,
398092,
402701,
402702,
408296,
411401,
411402,
414343,
422263,
},
["Lumière de Rukhmar"] = {
173742,
},
["Stalker Transform (2.0)"] = {
173743,
},
["Talbuk Kill Credit"] = {
173745,
},
["Super-arme"] = {
173748,
},
["Tir de soie"] = {
173749,
173750,
},
["K'ara's Triumph Visual - Fires"] = {
173752,
},
["Summon Aluneth Credit"] = {
173755,
},
["Sombre faille"] = {
173756,
249267,
249269,
249270,
254099,
254100,
254101,
},
["Kill Aluneth Credit"] = {
173765,
},
["Aluneth Scroll Text 01"] = {
173767,
},
["Aluneth Scroll Text 02"] = {
173774,
},
["Aluneth Scroll Text 03"] = {
173775,
},
["Aluneth Scroll Text 04"] = {
173776,
},
["Aluneth Scroll Text 05"] = {
173777,
},
["Apparition de cercle d’invocation - N"] = {
173780,
174801,
},
["Apparition de cercle d’invocation - E"] = {
173781,
174802,
},
["Apparition de cercle d’invocation - S"] = {
173782,
174803,
},
["Apparition de cercle d’invocation - O"] = {
173783,
174804,
},
["Fief - Attaque - Conseil des ombres - Apparition de cercle d’invocation (parent)"] = {
173784,
},
["Soupir gangrené"] = {
173788,
},
["Fût de poison"] = {
173793,
},
["Fureur de Sanketsu"] = {
173794,
173822,
174722,
174727,
},
["Ontogenèse sauvage"] = {
173798,
173801,
173804,
},
["Réinitialisation du total de quêtes Ennemi juré"] = {
173800,
},
["Libérer l’âme"] = {
173803,
182355,
327185,
364592,
1314358,
},
["Souffle pétrifié"] = {
173826,
},
["Entaille incandescente"] = {
173828,
173829,
173830,
384597,
397011,
},
["FRAPPE DE ROLKOR"] = {
173834,
173835,
},
["Livre des plans de fief"] = {
173838,
},
["Lame-Ardente"] = {
173839,
173842,
189363,
241095,
313085,
},
["Bassin des brumes"] = {
173841,
},
["Pomme"] = {
173844,
},
["Apprentissage des plans de fief 1"] = {
173845,
},
["Boire la potion de restauration"] = {
173848,
},
["Tester l’Agilité"] = {
173850,
},
["Semperardent"] = {
173855,
173860,
173863,
},
["Fief - Evènement - Attaque - Bâtiment en feu - Cosmétique faible, démoniaque"] = {
173858,
},
["Fief - Evènement - Attaque - Bâtiment en feu - Cosmétique moyen, démoniaque"] = {
173859,
},
["Disarm"] = {
173862,
},
["Fureur déterrée"] = {
173864,
173888,
174066,
174084,
174089,
174105,
},
["Test Haste"] = {
173865,
},
["Apparition de Katsuo (cosmétique)"] = {
173867,
174269,
},
["Intro Conversation (Ally)"] = {
173868,
},
["Doubles crocs"] = {
173869,
439518,
439520,
450162,
1272139,
},
["Salve de feu"] = {
173870,
173871,
173873,
173874,
},
["Cristal runique : gangrefeu"] = {
173875,
173904,
173908,
},
["Célérité ardente"] = {
173884,
173889,
173890,
174259,
174261,
174264,
},
["Intro Conversation (Horde)"] = {
173887,
},
["Pétrification de bestiole"] = {
173893,
},
["Esprit de Bashiok"] = {
173895,
},
["Bashiok Visual"] = {
173899,
},
["Orbe de sang volatil"] = {
173900,
},
["Bain de sang volatil"] = {
173901,
},
["Éclair de sang volatil"] = {
173902,
173911,
174045,
},
["Enhanced"] = {
173907,
},
["Summon Correct Conversation"] = {
173909,
},
["Kit de brassage ogre"] = {
173910,
},
["Pas d’énergie"] = {
173912,
},
["Garrison - Attack - Shadow Council - Spawn In"] = {
173913,
},
["Fracalupagus"] = {
173914,
},
["Amplifié"] = {
173916,
214337,
},
["Rune de terre tremblante"] = {
173917,
},
["Grosse frappe"] = {
173918,
1213641,
},
["Cristal runique : feu"] = {
173921,
173923,
173925,
},
["Champ répulsif"] = {
173922,
},
["Onde répulsive"] = {
173927,
},
["Cage de Garona"] = {
173928,
},
["Waygate Credit"] = {
173932,
},
["Garrison - Attack - ALL - Carrion Worm Skirt"] = {
173934,
},
["Khaano Mushroom Visuals"] = {
173936,
},
["Ogre Waygate Reset"] = {
173938,
},
["Terre tremblante"] = {
173939,
259598,
263845,
424368,
1218248,
},
["Coup massif"] = {
173942,
173943,
173944,
326316,
},
["Rayon de prison de Garona"] = {
173945,
},
["Cristal runique : Arcanes"] = {
173948,
173955,
173957,
173960,
},
["Costume de pirate de la Horde de Fer"] = {
173956,
},
["Créer un cœur Humain"] = {
173961,
},
["Transfert de matière"] = {
173962,
173963,
},
["Fiole de poison ignoble"] = {
173964,
},
["Invocation de Bourbie"] = {
173966,
194088,
194089,
299286,
299382,
},
["Naissance de Crograal"] = {
173967,
},
["Lumière de rénovation"] = {
173969,
},
["Infusion de flammes !"] = {
173974,
173980,
},
["Leorajh vaincu"] = {
173976,
173977,
},
["Présent d’Anzu"] = {
173981,
},
["Appel de la mère des loups"] = {
173982,
},
["Gardien loup de Nagrand"] = {
173983,
},
["Récupérer les marchandises volées"] = {
173986,
},
["Leorajh Tracking Quest"] = {
173988,
},
["Cristal runique : âmes"] = {
173989,
174005,
174006,
},
["Zone de neutralisation"] = {
173990,
},
["Invocation de Leorajh"] = {
173993,
},
["Neutraliser"] = {
173994,
174003,
174011,
239544,
339113,
403398,
403399,
403439,
403442,
},
["Maintenir Leorajh"] = {
173995,
},
["Créer un cœur elfe de la nuit"] = {
173996,
},
["Créer un cœur nain"] = {
173997,
},
["Créer un cœur gnome"] = {
173998,
},
["Créer un cœur draeneï"] = {
173999,
},
["Créer un cœur pandaren"] = {
174000,
174290,
},
["Créer un cœur worgen"] = {
174002,
},
["Cri de Chanteguerre"] = {
174007,
},
["Dague perforante"] = {
174013,
},
["Éclat de Vide"] = {
174014,
174015,
250639,
250641,
254748,
254750,
467575,
},
["Potion de vision de blafard"] = {
174018,
},
["Cristal runique : nova des arcanes"] = {
174019,
},
["Transformation de déplacement"] = {
174020,
174023,
},
["Trahison retentissante"] = {
174021,
174038,
174076,
},
["Transformation de fortification"] = {
174022,
},
["Cristal runique : nova de gangrefeu"] = {
174025,
},
["Rune of Displacement Base Visual"] = {
174026,
},
["Cristal runique : nova de feu"] = {
174027,
},
["Cristal runique : nova d’âmes"] = {
174028,
174029,
},
["Offrande à la Mère corbeau"] = {
174031,
},
["Rune of Displacement Rune Visual"] = {
174033,
},
["Invocation de la lieuse d’âme Aedraa"] = {
174036,
},
["Clear Tormmok Tracking Quest"] = {
174042,
},
["Rune of Fortification Base Visual"] = {
174043,
},
["Rune of Replication Base Visual"] = {
174044,
},
["Clear Aeda Brightdawn Tracking Quest"] = {
174051,
},
["Clear Defender Illona Tracking Quest"] = {
174052,
},
["Clear Delvar Ironfist Tracking Quest"] = {
174053,
},
["Clear Leorajh Tracking Quest"] = {
174054,
},
["Clear Talonpriest Ishaal Tracking Quest"] = {
174055,
},
["Clear Vivianne Tracking Quest"] = {
174056,
},
["8.0 Islands - Questgiver - Royston - Generic Aid"] = {
174065,
},
["Brûler la tanière de loups"] = {
174068,
},
["Rune de reproduction active"] = {
174085,
},
["Déclencheur général 60"] = {
174086,
},
["Debug - Garrison - Attack - Traitorous Turncoat"] = {
174088,
},
["Déclencheur général 60 véhicule"] = {
174090,
},
["Invocation de Tormak"] = {
174093,
},
["Spawn Everything"] = {
174095,
178642,
},
["Wolf Kill Credit"] = {
174096,
174380,
174381,
174382,
174383,
174384,
174386,
},
["Riverbeast Kill Credit"] = {
174097,
},
["Elekk Kill Credit"] = {
174098,
},
["Boar Kill Credit"] = {
174099,
},
["Clefthoof Kill Credit"] = {
174100,
},
["Rayon concentré"] = {
174107,
},
["Brûler la caserne"] = {
174109,
},
["Membres longs"] = {
174110,
174111,
},
["Petite boule de feu (cosmétique)"] = {
174115,
},
["Venin flétrissant"] = {
174118,
},
["Rayon de sang"] = {
174119,
304591,
},
["Invocation de Ka’alu - Terrasse Souffle-Bise - Maître"] = {
174121,
},
["Brûler la taverne"] = {
174122,
177671,
},
["Hématophage"] = {
174123,
},
["Averse de sang"] = {
174124,
294576,
294577,
294579,
294584,
294590,
454024,
454030,
454032,
},
["UseKneeling"] = {
174127,
},
["Dialogue de vague 1"] = {
174129,
},
["Succès de Ka’alu"] = {
174132,
},
["Sifflement déroutant"] = {
174135,
},
["Fief - Attaque - Infiltrateur de la Horde"] = {
174136,
},
["Dialogue de vague 2"] = {
174138,
},
["Dialogue de vague 3"] = {
174142,
},
["Grand feu"] = {
174150,
},
["Cri des Chanteguerres"] = {
174151,
},
["Projection d’ichor"] = {
174152,
},
["Cri de soumission"] = {
174162,
},
["Fief - Attaque - Voleur de minerai"] = {
174175,
},
["Reputation Check"] = {
174179,
174180,
174181,
174182,
174187,
174199,
174200,
174201,
174202,
174203,
174224,
174225,
174227,
174228,
174229,
174230,
174231,
174232,
174233,
174234,
174235,
174236,
174237,
174238,
},
["Technique de Tormmok : Avatar"] = {
174189,
},
["Human Credit"] = {
174190,
},
["Dwarf Credit"] = {
174191,
},
["Night Elf Credit"] = {
174192,
},
["Gnome Credit"] = {
174193,
},
["Draenei Credit"] = {
174194,
},
["Worgen Credit"] = {
174195,
},
["Pandaren Credit"] = {
174196,
174284,
},
["Poigne rayonnante"] = {
174205,
174206,
174207,
},
["Nemesis All Cleared"] = {
174213,
},
["Brèche sacrée"] = {
174214,
},
["Invocation de grogneur en dressage"] = {
174216,
},
["Invocation de sabot-glacé en dressage"] = {
174218,
},
["Invocation de foule-prairie en dressage"] = {
174219,
},
["Invocation de bourbefleuve en dressage"] = {
174220,
},
["Invocation de brochepierre en dressage"] = {
174221,
},
["Invocation de pelargent en dressage"] = {
174222,
},
["Remove String_ID"] = {
174226,
},
["Former à nouveau le sujet"] = {
174254,
},
["Choix d’ennemi juré des Orcs"] = {
174255,
},
["Choix d’ennemi juré des Réprouvés"] = {
174256,
},
["Choix d’ennemi juré des Taurens"] = {
174257,
},
["Choix d’ennemi juré des Trolls"] = {
174258,
},
["Choix d’ennemi juré des Elfes de sang"] = {
174260,
},
["Choix d’ennemi juré des Gobelins"] = {
174262,
},
["Cyclone flamboyant"] = {
174265,
174543,
174715,
},
["Charge N 25yd"] = {
174270,
},
["Charge NE 25yd"] = {
174271,
},
["Charge NW 25yd"] = {
174272,
},
["Charge éclair"] = {
174273,
174274,
174275,
174276,
174277,
},
["Orc Credit"] = {
174278,
},
["Forsaken Credit"] = {
174279,
},
["Troll Credit"] = {
174280,
},
["Tauren Credit"] = {
174281,
},
["Blood Elf Credit"] = {
174282,
},
["Goblin Credit"] = {
174283,
},
["Créer un cœur d’orc"] = {
174285,
},
["Créer un cœur de Troll"] = {
174286,
},
["Créer un cœur de Réprouvé"] = {
174287,
},
["Créer un cœur de Tauren"] = {
174288,
},
["Créer un cœur d’Elfe de sang"] = {
174289,
},
["Créer un cœur de gobelin"] = {
174291,
},
["Idée de recette : gobeuse grillée"] = {
174308,
},
["Idée de recette : chaudrée de furtifs"] = {
174309,
},
["Idée de recette : festin des flots"] = {
174310,
},
["Idée de recette : festin de sang"] = {
174311,
},
["Idée de recette : jambon de Rochenoire"] = {
174312,
},
["Idée de recette : barbecue rochenoire"] = {
174313,
},
["Idée de recette : daube d’esturgeon"] = {
174314,
},
["Idée de recette : talbuk caramélisé à la poêle"] = {
174315,
},
["Idée de recette : ragoût givré"] = {
174316,
},
["Idée de recette : croquettes de dormeur tacheté"] = {
174317,
},
["Idée de recette : potamodonte braisé"] = {
174318,
},
["Idée de recette : surprise de dormeur"] = {
174319,
},
["Idée de recette : calamars à la diable"] = {
174320,
},
["Idée de recette : crêpes de rylak"] = {
174321,
},
["Idée de recette : crêpes de calamar"] = {
174322,
},
["Idée de recette : saucisses de sabot-fourchu"] = {
174323,
},
["Idée de recette : chaudrée de Gorgrond"] = {
174324,
},
["Idée de recette : scorpion à la vapeur"] = {
174325,
},
["Idée de recette : steak d’elekk consistant"] = {
174326,
},
["Idée de recette : terre et mer de Talador"] = {
174327,
},
["Great-Tusk Kill Credit"] = {
174335,
174336,
},
["Rakkiri Kill Credit"] = {
174337,
174338,
},
["Riplash Kill Credit"] = {
174339,
174340,
174341,
},
["Gezz'ran Kill Credit"] = {
174342,
174343,
174344,
174345,
},
["Bulbapore Kill Credit"] = {
174346,
174347,
174348,
174349,
},
["Ogre Kill Credit"] = {
174350,
174351,
174352,
174353,
174354,
174355,
},
["Roc Kill Credit"] = {
174356,
174357,
174358,
174359,
174360,
174361,
},
["Orc Kill Credit"] = {
174362,
174363,
174364,
174365,
174366,
174367,
},
["Moth Kill Credit"] = {
174368,
174369,
174370,
174371,
174372,
174373,
},
["Elemental Kill Credit"] = {
174374,
174375,
174376,
174377,
174378,
174379,
},
["Arme à deux mains équipée"] = {
174385,
},
["Worm Kill Credit"] = {
174387,
174388,
174389,
174390,
174391,
174392,
},
["Consommer la mousse"] = {
174393,
},
["Consommer le champignon"] = {
174396,
},
["Choix des armes"] = {
174397,
},
["Bouclier équipé"] = {
174398,
},
["Activer la sentinelle"] = {
174400,
},
["Lancer le bouclier"] = {
174401,
174406,
238038,
238152,
238251,
238303,
238304,
1262503,
1262504,
1262505,
},
["Gangrenova"] = {
174403,
192547,
206517,
220627,
223395,
237308,
238643,
474240,
1223906,
},
["Cœur des Frimas"] = {
174404,
174405,
189179,
190509,
196913,
},
["Enorme entaille"] = {
174409,
},
["Tir fatal"] = {
174411,
272935,
272936,
272940,
},
["Grêlons de balles"] = {
174413,
},
["Grêle de balles"] = {
174414,
184800,
184802,
184804,
},
["Combiner un module de cristal arcanique"] = {
174418,
},
["Epines épingleuses"] = {
174423,
},
["Menottes en fer"] = {
174424,
174425,
292942,
346255,
346444,
346811,
346812,
347163,
},
["Missile FX [INTERNAL ONLY]"] = {
174426,
},
["Enrager les larvelins"] = {
174427,
},
["Déformation de la réalité"] = {
174430,
304241,
403900,
},
["Fontaine du néant"] = {
174434,
174435,
174437,
},
["Fiole débilitante"] = {
174436,
},
["Briser les jambes"] = {
174438,
},
["Gourdin féroce"] = {
174439,
},
["Cachet de Main-Noire"] = {
174441,
174443,
174444,
},
["Charge irrésistible"] = {
174461,
174462,
174465,
174466,
330962,
330963,
334948,
1243993,
},
["Bourre-pif"] = {
174467,
},
["Suprême de vers"] = {
174471,
},
["Bouclier de sang corrompu"] = {
174474,
},
["Sphère de sang vicié"] = {
174480,
},
["Impulsion solaire"] = {
174487,
174488,
174489,
174490,
},
["Explosion d’électrocution"] = {
174499,
199686,
199687,
271148,
275384,
471303,
},
["Déchiquetailleur X-5023"] = {
174501,
},
["Protocole P.A.F."] = {
174502,
174504,
},
["Protocole Vent frais de Sublimega-Z"] = {
174506,
},
["Rallier le groupe"] = {
174507,
},
["Drainer l’unité"] = {
174508,
},
["Combiner un module de contrôle des enchères"] = {
174513,
},
["Assembler un module de langage universel"] = {
174515,
},
["Assembler un module de refroidissement extrême"] = {
174521,
},
["Assembler un module de puissance cyclique"] = {
174522,
},
["Racine fongique"] = {
174523,
174526,
174527,
},
["Trop bien !"] = {
174524,
},
["Debug - Garrison - Attack - Cat Mark Red"] = {
174525,
},
["Teigne"] = {
174528,
},
["Technique d’Illona : Gardien des anciens rois"] = {
174537,
},
["Spores de champignon"] = {
174539,
},
["Téléportation de transcendance (visuel uniquement)"] = {
174542,
},
["Technique d’Aeda : Invocation : Infernal"] = {
174550,
},
["Frai de poisson"] = {
174551,
},
["Technique de Delvar : Souffle de Sindragosa"] = {
174553,
},
["Détruire le totem chanteguerre"] = {
174554,
},
["Technique de Vivianne : Météore"] = {
174557,
},
["Technique d’Ishaal : Derniers sacrements"] = {
174560,
},
["Technique de Leorajh : Furie sanguinaire primordiale"] = {
174562,
},
["Décharge fongique"] = {
174564,
1292177,
1292292,
1305618,
1305772,
1310992,
},
["Réparation d’armure"] = {
174566,
},
["Pas si vite !"] = {
174567,
174568,
174571,
},
["Réveiller le commerçant"] = {
174569,
},
["Coupe coupe"] = {
174570,
},
["Dégâts arcaniques"] = {
174576,
},
["Vous avez succombé"] = {
174577,
},
["Aviver les flammes"] = {
174579,
174580,
329425,
329426,
393827,
402887,
402909,
402966,
},
["World Broadcast Text Test"] = {
174582,
},
["Invocation d’un porteur"] = {
174583,
174603,
},
["Invocation de totem de chaman"] = {
174584,
174585,
},
["Faux ravageuse"] = {
174586,
275355,
275359,
324079,
324424,
},
["Invocation de lapin à rayons"] = {
174588,
},
["Lame du bourreau"] = {
174589,
},
["Laser de queue"] = {
174590,
174591,
},
["Éclaboussure pestilentielle"] = {
174593,
},
["Manger des côtes"] = {
174594,
},
["Manger du poulet"] = {
174598,
174778,
197742,
243870,
370740,
403448,
},
["Lame ravageuse"] = {
174599,
},
["Invocation de caisse"] = {
174602,
256909,
},
["Ame de la flamme"] = {
174604,
174612,
174623,
},
["Apparition d’arme fantasmatique"] = {
174605,
},
["Invoquer une arme fantasmatique"] = {
174608,
},
["Pâle-nageoire aveugle"] = {
174613,
},
["Fissure du vent"] = {
174614,
},
["Un conduit de choix : transformation de Terokk"] = {
174616,
},
["Sujet : Thisalee Corbeau"] = {
174618,
},
["Sujet : Choluna"] = {
174619,
},
["Meute spectrale"] = {
174620,
174621,
174622,
},
["Pétrifié !"] = {
174624,
200434,
},
["Retour spectral"] = {
174625,
174626,
},
["Caravane de Cognefort"] = {
174630,
176184,
},
["Cristaux de résonance"] = {
174634,
},
["Vérification de réputation"] = {
174636,
174638,
174639,
174640,
174641,
174642,
174644,
174645,
174646,
174647,
174648,
174649,
174651,
174652,
174653,
174654,
174655,
174656,
174657,
174658,
174659,
174660,
174661,
174663,
174666,
174667,
174668,
174669,
174670,
174671,
174672,
174673,
174674,
174675,
174676,
174677,
174678,
174679,
174680,
174681,
174682,
174683,
174684,
174685,
174686,
174687,
174688,
174689,
174692,
174693,
174694,
174695,
174696,
174697,
174698,
174699,
174700,
174701,
174702,
174703,
},
["Cor perdu de Nesingwary"] = {
174650,
},
["Parchemin d’invocation de Yu’lon, le Serpent de jade"] = {
174662,
},
["Invoke Yu'lon Visual"] = {
174691,
},
["Debug - Garrison - Spellbar - Test Walla"] = {
174705,
},
["Chili de la Légion"] = {
174707,
},
["Rétablissement de Yu’lon"] = {
174710,
174711,
},
["Haches tourbillonnantes"] = {
174717,
174720,
264114,
264141,
266206,
1297311,
1300768,
1301203,
1301560,
},
["Gangrebombe"] = {
174721,
174724,
174725,
181753,
229618,
229619,
229620,
229677,
229678,
233620,
},
["Lâcher des bombes allumées"] = {
174726,
},
["Attraper l’arme"] = {
174728,
},
["Barrage de boules de gangrefeu"] = {
174730,
174733,
},
["Chapelet de bombes amorcées"] = {
174731,
},
["Hache dans la tronche !"] = {
174734,
},
["Tumeur fongique"] = {
174735,
174739,
174741,
174742,
174743,
},
["Hacherang"] = {
174744,
174757,
},
["Lien mortel"] = {
174745,
174746,
174747,
174748,
274611,
350828,
351143,
351155,
354772,
},
["Invocation de fiel ardent"] = {
174749,
},
["Azuka Boss Whisper"] = {
174751,
},
["Invocation de fiel d’ombreflamme"] = {
174753,
},
["Sphères arcaniques"] = {
174755,
174756,
},
["Coup de pied massif"] = {
174758,
198549,
},
["Haches de Pokhar"] = {
174759,
},
["Cor d’avertissement"] = {
174760,
329686,
350199,
},
["Aura de rylak"] = {
174762,
174763,
},
["Nuage de poussière de terre"] = {
174764,
246785,
454926,
464653,
},
["Brûler la missive"] = {
174765,
},
["Missive sargerei"] = {
174766,
},
["Lanceur du colisée"] = {
174767,
176148,
},
["Invocation de parchemin"] = {
174771,
174772,
},
["Gaz d’échappement"] = {
174773,
174774,
468147,
468149,
468713,
1216987,
},
["Vomissement putride"] = {
174775,
326175,
326177,
338679,
338706,
339347,
},
["Piétinement fétide"] = {
174777,
},
["Send Local Event 42929 to Headhunter"] = {
174783,
},
["Croissance régénératrice"] = {
174787,
},
["Débogage du colisée"] = {
174789,
},
["Explosion de cavitation"] = {
174793,
276785,
},
["Tremblement de ruée"] = {
174797,
},
["Sac de pilleur (cosmétique)"] = {
174799,
},
["Garrison - Attack - Shadowmoon - Summon Summoning Circle Parent"] = {
174800,
},
["Explosion de butin"] = {
174805,
175039,
175040,
175041,
},
["Expulsion du Vide"] = {
174811,
1233819,
1233822,
1233826,
1255368,
1264531,
1264532,
1264569,
1281383,
1282587,
1282625,
1283236,
1287354,
},
["Garrison - Attack - Shadowmoon- Summoning Circle Spawn Aura"] = {
174813,
},
["Garrison - Attack - Shadowmoon- Summoning Circle"] = {
174814,
},
["Viperlash Vignette Conversation"] = {
174815,
},
["Garrison - Attack - Shadow Council - Summon Circle - Despawn Nearby Nodes"] = {
174818,
},
["Heaume de Khaano"] = {
174819,
},
["Griffe noire de Sethe"] = {
174822,
},
["Collier en dents de garn"] = {
174823,
},
["Magus du fief"] = {
174827,
},
["Apprentissage de la danse"] = {
174828,
},
["Pro de Hearthstone"] = {
174829,
},
["Engloutir"] = {
174830,
174831,
321392,
321396,
321397,
322174,
},
["Attaque à la nage"] = {
174836,
},
["Canon à graines"] = {
174839,
},
["Merci !"] = {
174841,
},
["Pollen réactif"] = {
174842,
},
["Volée de traits de lave gangrenée"] = {
174843,
},
["Entaille débilitante"] = {
174844,
},
["Death Checker"] = {
174846,
},
["Abandon de « Sauver la situation »"] = {
174851,
},
["Frappe infernale"] = {
174858,
189110,
189111,
189112,
207965,
208461,
217392,
226778,
248664,
248715,
248716,
248720,
269778,
320791,
343016,
1220888,
1223602,
1223606,
1223608,
1223619,
1225483,
1227113,
1227115,
1227340,
1227380,
1230539,
1233670,
1233672,
1233674,
1246551,
},
["Détonation du noyau"] = {
174859,
},
["Piranha sauvage cru"] = {
174862,
},
["Détruit des œufs"] = {
174866,
174870,
175060,
},
["Porte du minerai"] = {
174871,
450692,
},
["Canalisation de feu"] = {
174883,
406138,
},
["Avantage de Tormmok : Maître d’armes"] = {
174886,
},
["Avantage d’Illona : Guide de lumière"] = {
174887,
},
["Avantage d’Aeda : Rituel d’invocation"] = {
174889,
},
["On vous déplace"] = {
174890,
},
["Frappe de Wibson !"] = {
174891,
},
["Dissimulation derrière Wibson"] = {
174895,
},
["Acide recraché"] = {
174898,
1262616,
1262645,
1262649,
1262653,
1262655,
},
["Colère de Wibson"] = {
174899,
},
["Mines de scories instables"] = {
174900,
174901,
174902,
174903,
174911,
175199,
},
["Avantage de Delvar : Porte de la mort"] = {
174904,
},
["Coliseum Faction Override"] = {
174906,
},
["Menottes de Garrosh"] = {
174907,
},
["Avantage de Vivianne : Portail : Fief"] = {
174909,
},
["Mine de scories instable"] = {
174910,
},
["Appel de rongeurs dos-acide"] = {
174912,
174929,
},
["Reliques chanteguerres"] = {
174913,
},
["Augmentation de la puissance !"] = {
174914,
238485,
239221,
239223,
239224,
239227,
377060,
377061,
377062,
},
["Ordre de tuer : Wibson"] = {
174915,
},
["Cadavre chanteguerre"] = {
174918,
},
["Fief - Attaque - Bruit d’introduction - Habitant terrifié, Alliance"] = {
174919,
},
["Tome draeneï volé"] = {
174920,
},
["Cadavre de louveteau"] = {
174922,
},
["Os rongé"] = {
174924,
},
["Avantage d’Ishaal : Corbeau voyageur"] = {
174927,
},
["Rafale de feuilles"] = {
174931,
176291,
},
["Projectile supplémentaire de Lancer transperçant"] = {
174933,
},
["Eau de récupération"] = {
174934,
},
["Recouvert de scories acides"] = {
174935,
},
["Mousson d’épines"] = {
174936,
174937,
},
["Tas de terre"] = {
174942,
271969,
},
["Invocation de cadavre chanteguerre"] = {
174946,
},
["Renforcement gangrené"] = {
174947,
180785,
181831,
183207,
183783,
183784,
183900,
183903,
183906,
185300,
186675,
193744,
219336,
220095,
234069,
245642,
251467,
362994,
},
["Invocation de cadavre de louveteau"] = {
174948,
},
["Invocation d’os rongé"] = {
174949,
},
["Rituel runique"] = {
174950,
},
["Malédiction de la Légion"] = {
174952,
181275,
181276,
183325,
},
["Invocation diabolique"] = {
174953,
},
["Rugissement du trembleterre"] = {
174954,
},
["Garrison - Attack - Intro Sound - Shadowmoon Summoner"] = {
174960,
},
["Garrison - Attack - Intro Sound - Horde Opportunist"] = {
174963,
},
["Avantage de Leorajh : Parlevent"] = {
174965,
},
["Unused"] = {
174966,
194092,
247820,
429884,
429886,
},
["Message de vainqueur"] = {
174969,
},
["Nagrand : escale de l’Alliance"] = {
174970,
},
["Nagrand : escale de la Horde"] = {
174972,
},
["Sujet : Aknor Porte-Acier"] = {
174973,
},
["Sujet : prêtre de la serre Ishaal"] = {
174975,
},
["Tempête instable"] = {
174976,
174981,
394860,
394862,
394866,
394867,
396821,
},
["Fief - Réinitialiser la course des gardes"] = {
174977,
},
["Illusion : Drain de sang"] = {
174979,
217262,
},
["Enduit d’acide glissant"] = {
174980,
174982,
},
["Vol avec violence"] = {
174983,
},
["Sujet : Leeroy Jenkins"] = {
174984,
},
["Epée de Tormmok"] = {
174985,
175019,
},
["Pensées fragmentées"] = {
174988,
},
["Frappe de l’essaim"] = {
174989,
},
["Sujet : garde de la serre Kurekk"] = {
174991,
},
["Invocation d’aiguillonneurs feuillessaim"] = {
174993,
},
["Air caustique"] = {
174994,
},
["Vous avez échoué"] = {
174995,
},
["Flot purificateur"] = {
174996,
},
["Souffle bourdonnant"] = {
174997,
},
["Tank Healing"] = {
175000,
},
["Croissance incontrôlée"] = {
175002,
175031,
175038,
},
["Arme enchantée"] = {
175007,
201828,
201829,
388841,
},
["Slurrrp"] = {
175008,
},
["Slurp"] = {
175009,
},
["ÉCRASER !"] = {
175011,
},
["Sujet : Delvar Poing-de-Fer"] = {
175015,
176224,
},
["Sujet : Leorajh"] = {
175017,
},
["Test Flask"] = {
175021,
},
["Reprendre"] = {
175024,
303591,
412642,
464652,
},
["Sujet : Ziri’ak"] = {
175025,
},
["Vaporisation répugnante"] = {
175027,
},
["Invocation des Arcanes"] = {
175028,
175029,
},
["Legendary Test Spell [INTERNAL ONLY]"] = {
175030,
},
["Mode Siège"] = {
175032,
},
["De l’avant-poste de Fer-de-Lance au bastion de Bouclier-des-Tempêtes"] = {
175042,
177801,
},
["Briser ses liens"] = {
175051,
193017,
},
["Fief - Forcer Plaisanteries - Garde - Danger - Cône - [Intro de la phase 3] Ombrelune"] = {
175053,
},
["Saisir au grappin"] = {
175054,
175063,
347338,
347340,
347343,
347344,
347345,
347385,
347386,
347387,
347388,
347389,
347390,
347391,
347393,
347394,
347395,
440991,
441017,
449908,
470146,
470156,
470157,
470161,
470162,
470947,
470949,
1294153,
1294183,
1294184,
1294186,
1294188,
1295674,
},
["Champion du colisée"] = {
175059,
176747,
},
["Poussette"] = {
175062,
},
["Hacher menu"] = {
175064,
175066,
175067,
175068,
},
["C’est parti pour la danse !"] = {
175065,
},
["Tick"] = {
175069,
},
["Illusion : Esprit de jade"] = {
175070,
217266,
},
["Illusion : Arme de givre"] = {
175071,
217448,
},
["Illusion : Langue de feu"] = {
175072,
217447,
},
["Illusion : Furie-des-vents"] = {
175074,
217450,
},
["Grignoteur goren"] = {
175075,
},
["Illusion : Viveterre"] = {
175076,
217446,
},
["Illusion : Croque-roc"] = {
175078,
217449,
},
["Submersion de grignoteur"] = {
175082,
},
["Illusion : Guérison"] = {
175085,
217264,
},
["Illusion : Mélodie de la rivière"] = {
175086,
},
["Animation de scorie"] = {
175088,
175089,
175091,
175941,
175954,
175963,
},
["Update Resources on Apply"] = {
175090,
},
["Etendard de bataille de commandant"] = {
175092,
175095,
},
["Réussite"] = {
175093,
175094,
261290,
265181,
265182,
271696,
383655,
440730,
},
["Peau de fer"] = {
175097,
},
["Sang profané"] = {
175098,
175101,
},
["Trait de rosée"] = {
175099,
},
["Roquette énorme"] = {
175100,
175106,
182437,
},
["Fonte d’armure"] = {
175104,
441172,
441176,
470655,
1250043,
},
["Frappe saignante"] = {
175105,
},
["Explosifs personnels"] = {
175109,
175114,
175137,
182438,
182443,
182453,
182699,
},
["Gobage"] = {
175112,
385525,
385551,
385555,
388245,
388248,
454622,
},
["Porter un sac"] = {
175121,
175394,
},
["Souffle de feu spirituel"] = {
175124,
},
["Monter le gronnlin"] = {
175125,
},
["Zone interdite du colisée"] = {
175126,
},
["Start P2 (Damaged Floor)"] = {
175127,
},
["Nuée de missiles"] = {
175128,
175130,
175131,
175133,
175134,
175138,
182439,
182440,
182454,
182455,
182456,
182457,
},
["Gelée explosive"] = {
175129,
175140,
175141,
},
["Rage contagieuse"] = {
175142,
},
["When All Is Aligned - See Quest Invis 5"] = {
175143,
},
["Broyeur à lames"] = {
175147,
175148,
175149,
175150,
},
["Un millier de crocs"] = {
175151,
},
["Frénésie de Crochet"] = {
175153,
},
["Lien de la meute"] = {
175154,
},
["Ready 2HL"] = {
175155,
},
["Pincement douloureux"] = {
175156,
},
["Du bastion de Bouclier-des-Tempêtes à l’avant-poste de Fer-de-Lance"] = {
175157,
177799,
},
["Outcasts Exalted Quest Launch"] = {
175159,
},
["Outcasts Exalted Quest Pusher"] = {
175160,
},
["Jet de bulles"] = {
175161,
},
["Explosion de pierre"] = {
175162,
394800,
},
["Illusion : Flammes de Ragnaros"] = {
175165,
217451,
},
["C’est l’heure de manger !"] = {
175169,
175170,
175171,
175172,
},
["Champ du Vide"] = {
175174,
175177,
175181,
175183,
1235726,
},
["Destruction des terrasses"] = {
175178,
178300,
},
["Sol acide"] = {
175179,
},
["Disparition de Maraad"] = {
175180,
},
["Forcecast Summon Ore Protector - Ashran"] = {
175185,
},
["Chute des ténèbres"] = {
175191,
175193,
},
["Destruction of the Terraces - cancel scene"] = {
175198,
178295,
},
["Garrison - Standard Bearer - Horde - Summon Shieldman"] = {
175200,
},
["Garrison - Standard Bearer - Horde - Summon Shieldmaiden"] = {
175202,
},
["Festin sauvage"] = {
175215,
},
["Dagues empoisonnées"] = {
175236,
175240,
277989,
277990,
},
["Garrison - Standard Bearer - Alliance (self)"] = {
175237,
},
["Garrison - Standard Bearer - Alliance"] = {
175238,
},
["Bave paralysante"] = {
175241,
},
["Set Health (Random 65%-85%)"] = {
175248,
244972,
},
["Sous pression"] = {
175256,
},
["Submersion de goren adulte"] = {
175258,
},
["Lacération des Arcanes"] = {
175270,
},
["Forcecast Summon Fireweed Herb Protector - Ashran"] = {
175277,
},
["Incantation forcée d’invocation de protecteur de givrelette - A’shran"] = {
175278,
},
["Suppression en arc"] = {
175279,
},
["Incantation forcée d’invocation de protecteur d’orchidée de Talador - A’shran"] = {
175280,
},
["Incantation forcée d’invocation de protecteur de dionée de Gorgrond - A’shran"] = {
175281,
},
["Incantation forcée d’invocation de protecteur de bourrache - A’shran"] = {
175282,
},
["Incantation forcée d’invocation de protecteur de sagittaire de Nagrand - A’shran"] = {
175284,
},
["Porte une caisse de confinement de scories"] = {
175285,
},
["Armure du Vide"] = {
175286,
},
["Conversation avec Sean Blanchemer"] = {
175288,
},
["Lancer de caisse de confinement de scories"] = {
175290,
},
["Explosion de scories"] = {
175295,
},
["Quand les ténèbres tombent : fait disparaître la phase personnelle instantanément."] = {
175298,
},
["Souffle de braises"] = {
175302,
},
["La face cachée de la lune : fait disparaître la phase personnelle instantanément."] = {
175304,
},
["Pluie cendreuse"] = {
175308,
175309,
},
["Tempête d’azur"] = {
175317,
175318,
175334,
},
["Fureur de Kromog"] = {
175329,
175330,
175331,
},
["Bruits de fusée"] = {
175333,
},
["Coup sanglant"] = {
175335,
178820,
472216,
1214897,
},
["\"Seeking the Truth\" - spawn check"] = {
175357,
},
["Hurlement à faire froid dans le dos"] = {
175358,
228204,
},
["Os enchantés"] = {
175359,
},
["Cliquettement d’effroi"] = {
175360,
},
["The Talon King: Bonus Objective Blocker Aura"] = {
175361,
},
["Sanketsu"] = {
175364,
},
["Rétorsion"] = {
175366,
211348,
247676,
247677,
343724,
392885,
},
["Charme de Nat"] = {
175369,
},
["Dents acérées"] = {
175372,
},
["Cogne-cadavre"] = {
175373,
},
["Bodyguard Visual"] = {
175374,
175375,
175376,
175380,
175382,
175383,
175384,
175385,
},
["Ready 1H"] = {
175387,
},
["Tarot océanique"] = {
175389,
},
["Carte de tarot ricanant"] = {
175390,
},
["Tracking Quest - See Rexxar Quest Giver 002 (Complete Quest)"] = {
175391,
},
["Tarot sauvage"] = {
175392,
},
["Tracking Quest - See Rexxar Quest Giver 002 (Clear Quest)"] = {
175393,
},
["Sur le balcon B"] = {
175398,
},
["Sur le balcon A"] = {
175399,
},
["Marteleur de Fer"] = {
175400,
175401,
},
["Souffle de lave tourbillonnant"] = {
175407,
175408,
},
["Bénédiction de K’ure"] = {
175409,
},
["Puissance incandescente"] = {
175410,
175411,
175412,
},
["Akatha Cosmetics"] = {
175413,
},
["ON CREUSE !!!"] = {
175415,
},
["Un déguisement malin"] = {
175416,
175819,
},
["Vents flamboyants"] = {
175417,
175420,
175421,
175423,
175424,
},
["Zone de non-résurrection"] = {
175422,
},
["Bénédiction de K’ara"] = {
175431,
175432,
},
["Accroissement robuste"] = {
175439,
},
["Annuler la zone de non-résurrection"] = {
175440,
},
["Poigne écrasante"] = {
175443,
175444,
175452,
204611,
204613,
204643,
204644,
204645,
204646,
204649,
204650,
204651,
204658,
258149,
258151,
258152,
},
["Bénédiction de D’ore"] = {
175446,
175448,
175449,
},
["Broyeur d’os"] = {
175453,
175454,
204892,
204903,
377098,
377101,
377103,
},
["Hyper-amélioration"] = {
175456,
},
["Amélioration de concentration"] = {
175457,
},
["Allumage !"] = {
175458,
175459,
439616,
439698,
455443,
455480,
},
["Sauveteur d’esclaves"] = {
175460,
},
["Entaille sadique"] = {
175461,
},
["Balayage assommant"] = {
175462,
},
["Frénésie sadique"] = {
175463,
},
["Caresser"] = {
175466,
175469,
224326,
255537,
261363,
277560,
293081,
312368,
321337,
327075,
333610,
333902,
337459,
339596,
340628,
346145,
354121,
356297,
358343,
358349,
358354,
358355,
358646,
359138,
366286,
366763,
366812,
366979,
367319,
373227,
375502,
381914,
382575,
382727,
383177,
383712,
384569,
384984,
386060,
389957,
390584,
392904,
1223682,
},
["Toxine puissante"] = {
175467,
},
["Retrouver les artéfacts"] = {
175470,
},
["Éclair de gangrefeu"] = {
175479,
180327,
228930,
234497,
237865,
242355,
251044,
340760,
342534,
423464,
},
["Pluie gangrenée"] = {
175480,
175484,
218760,
218761,
218762,
238306,
238307,
238312,
238313,
240231,
240232,
},
["Brûlure de magma"] = {
175481,
407354,
407357,
464362,
},
["Ordres de combat"] = {
175482,
175485,
},
["Frappe de magma"] = {
175483,
469934,
469935,
},
["Flamboiement gangrené"] = {
175487,
175488,
175489,
},
["Attaque de Blafard"] = {
175491,
175505,
},
["Blafard proche"] = {
175492,
175504,
},
["Magnarok Kill Credit"] = {
175493,
175580,
177658,
},
["Téléportation au Colisée, départ"] = {
175494,
},
["Flamme distordue"] = {
175495,
175497,
175501,
175506,
},
["Cancel Invalid Auras"] = {
175496,
},
["Brasier de la Légion"] = {
175507,
175512,
},
["Un conduit de choix : abandon"] = {
175508,
},
["Carte de Hearthstone dédicacée"] = {
175513,
},
["Pick Consume Target"] = {
175514,
},
["Joueur sur balcon A"] = {
175515,
},
["Joueur sur balcon B"] = {
175518,
},
["L’essence de flamme"] = {
175519,
175600,
},
["Ruée de Murlocs"] = {
175520,
175521,
175523,
175524,
179088,
388694,
388695,
388719,
},
["Portail : fief"] = {
175522,
175525,
},
["Dummy Interact (Looting)"] = {
175534,
},
["Guérison arcanique"] = {
175535,
},
["Première visite au fief"] = {
175536,
},
["À terre !"] = {
175537,
175538,
},
["Firaga Kill Credit"] = {
175541,
},
["Intervention divine"] = {
175552,
175553,
175893,
348505,
},
["Étreinte de Terokk"] = {
175560,
175561,
175921,
},
["Nouvel allumage"] = {
175568,
},
["Epuisée !"] = {
175569,
175602,
},
["Pluie de lances"] = {
175570,
175571,
175572,
175574,
184453,
184455,
184459,
1235596,
1235597,
1235611,
},
["Fame Jets Visual"] = {
175575,
},
["Toucher du Vide"] = {
175581,
252475,
310956,
310959,
310967,
1226720,
1266856,
},
["Essence de flamme lâchée"] = {
175582,
},
["Brasier vivant"] = {
175583,
175585,
},
["Lâcher d’essence de flamme"] = {
175584,
},
["Appel du Vide"] = {
175589,
201864,
201867,
251468,
251469,
261413,
271700,
276959,
293947,
293948,
293959,
293980,
293982,
306169,
403973,
403977,
429553,
1228192,
1228325,
1234230,
1234236,
1234237,
1234238,
1237837,
1237868,
1237869,
1237875,
1246134,
1246135,
1251405,
1251409,
1252408,
1252412,
1255462,
1255465,
1255470,
1256787,
1263866,
1263867,
1263868,
1270923,
},
["Quest Invis 18"] = {
175591,
},
["Renforcement d’arkonite"] = {
175592,
},
["Fournitures du conseil: robustesse"] = {
175595,
175669,
},
["Fournitures du conseil : vitesse"] = {
175596,
175667,
},
["Fournitures du conseil : renouveau"] = {
175597,
175662,
},
["Bond dévorant"] = {
175598,
},
["Griffes corrompues"] = {
175601,
},
["Scorie prenante"] = {
175603,
175605,
},
["Ascension à Flèchelame"] = {
175604,
},
["Ramassage…"] = {
175606,
423485,
423490,
426798,
426801,
466771,
466794,
466800,
466804,
},
["Sombre frénésie"] = {
175607,
178586,
1303260,
1303261,
},
["Ascension à Karabor"] = {
175608,
},
["Délier la flamme"] = {
175609,
},
["Lésion artérielle"] = {
175611,
219182,
},
["Déchaînement de la flamme"] = {
175612,
175613,
},
["Brûler les biens"] = {
175615,
},
["Croc-de-givre"] = {
175617,
},
["Gifle tentaculaire"] = {
175619,
245005,
},
["Valeur du Conseil"] = {
175623,
},
["Blessures plus que mortelles"] = {
175624,
},
["Coup de tête embrasé"] = {
175626,
},
["Griffe des parias"] = {
175630,
},
["Crâne moqueur"] = {
175632,
175639,
},
["Etendard de bataille inspirant"] = {
175637,
176252,
176300,
176303,
176313,
176315,
},
["Flèche arcanique"] = {
175641,
399033,
417699,
},
["Rune de désintégration"] = {
175648,
175654,
1236583,
1236711,
},
["Par le feu, soyez… fusionnés ?"] = {
175655,
},
["Magmarok"] = {
175659,
},
["Porter un parchemin"] = {
175660,
213399,
341380,
},
["C’était tout à fait inutile"] = {
175661,
},
["Fournitures du Conseil"] = {
175663,
},
["Paquetage de minerai explosif"] = {
175670,
},
["Sac vide"] = {
175671,
},
["Lancer de minerai explosif"] = {
175672,
},
["Minerai explosif"] = {
175674,
},
["Essaim de piquedards"] = {
175676,
175677,
},
["Contrôle de la nature"] = {
175682,
},
["Repoussement farouche"] = {
175684,
},
["Pouvoir d’arrêt"] = {
175686,
},
["Vide de l’âme"] = {
175694,
175695,
175696,
175698,
},
["Technique incapacitante"] = {
175697,
},
["Drake émeraude"] = {
175700,
},
["Déflagration de siège"] = {
175703,
175704,
175705,
175706,
175709,
},
["Invocation de filou ardent"] = {
175711,
},
["Invocation de filou de gangrefeu"] = {
175712,
},
["Invocation d’un entourloupeur d’ombreflamme"] = {
175713,
},
["Chapardage"] = {
175715,
182747,
},
["Chapardé"] = {
175716,
175717,
175718,
},
["Marées de sang"] = {
175721,
175723,
175728,
},
["Item - 6.0 Reputation - Frostwolf Orcs - Honored - Trinket Proc Summon Guardian"] = {
175724,
},
["Loup de givre"] = {
175725,
},
["Déflagration de gangrefeu"] = {
175729,
175730,
175744,
175769,
},
["Item - 6.0 Reputation - Council of Exarchs - Honored - Trinket Proc Summon Guardian"] = {
175732,
},
["Paladin protecteur"] = {
175733,
},
["Item - 6.0 Reputation - Outcast Arakkoa - Honored - Trinket Proc Summon Guardian"] = {
175734,
},
["Garde du corps sabron"] = {
175735,
},
["Item - 6.0 Reputation - Steamwheedle Preservation Society - Honored - Trinket Proc Summon Guardian"] = {
175736,
},
["La Beigne"] = {
175737,
},
["Item - 6.0 Reputation - Laughing Skull Orcs - Honored - Trinket Proc Summon Guardian"] = {
175738,
},
["Berserker du Crâne-Ricanant"] = {
175739,
},
["Item - 6.0 Reputation - Sha’tari Defense - Honored - Trinket Proc Summon Guardian"] = {
175740,
},
["Golem sha’tari"] = {
175741,
},
["Garrison - Standard Bearer - Set New Spot (Set Guards to Ignore Combat)"] = {
175746,
},
["Vilaines grosses griffes tranchantes"] = {
175747,
},
["Souffle de scories"] = {
175748,
175752,
196694,
207284,
226424,
},
["Prison de vent"] = {
175749,
},
["Cristal flamboyant"] = {
175750,
},
["Messieurs Pince-moi"] = {
175753,
},
["La chevauchée fantastique de monsieur Pince-moi."] = {
175754,
},
["Distributeur de nourriture"] = {
175758,
175794,
},
["Tic-tac"] = {
175759,
},
["Garrison - Guard (Battle Standard)"] = {
175760,
},
["Idole arakkoa"] = {
175761,
},
["Notes de cartographe de Draenor"] = {
175764,
},
["Puissance des ogrons"] = {
175766,
176029,
},
["6.0 Pet Battles - Pet Supplies (Bulging)"] = {
175767,
},
["Ailes des parias"] = {
175771,
},
["Pile de rochers"] = {
175772,
176610,
},
["Sphère nutritive ultra-raffinée (cosmétique)"] = {
175773,
},
["Gemmes dévoilées"] = {
175777,
175778,
},
["Coffre dévoilé"] = {
175782,
175783,
},
["Gelées agressives"] = {
175786,
},
["Heurt colossal"] = {
175788,
175789,
175791,
175793,
225132,
232044,
268348,
450406,
450407,
468832,
},
["Potion de rapidité draenique"] = {
175790,
175853,
},
["Libérer le travailleur arakkoa"] = {
175795,
},
["Extrêmement bien nourri"] = {
175797,
},
["Moral"] = {
175802,
178197,
},
["Buste"] = {
175803,
},
["Idole"] = {
175805,
},
["Collier"] = {
175807,
},
["Piétinement affamé"] = {
175810,
},
["Sea Giant Temp FX"] = {
175813,
},
["Potion de vive action draenique"] = {
175817,
175867,
299260,
},
["Feast (AI Cast)"] = {
175818,
},
["Rage à l’état brut"] = {
175821,
},
["Invocation de marteau"] = {
175822,
},
["Invocation de buste"] = {
175823,
},
["Invocation d’idole"] = {
175824,
},
["Invocation de collier"] = {
175825,
},
["Charge affamée"] = {
175826,
175846,
354255,
354259,
465785,
465791,
},
["Énergie apogide"] = {
175838,
175843,
},
["Marche sur l’eau draenique"] = {
175841,
},
["Cauchemars illusoires"] = {
175847,
},
["Invocation de Grulkor à Cœur mort"] = {
175852,
},
["Téléportation de Mar’gok"] = {
175855,
},
["Lave déferlante"] = {
175857,
175878,
175882,
175883,
175886,
},
["La reconquête de Faronaar : impact du Libram de savoir gangrené"] = {
175864,
},
["Potion d’invisibilité draenique"] = {
175865,
},
["Élixir de respiration aquatique draenique"] = {
175866,
},
["Potion de rage pure"] = {
175868,
},
["Élixir de marche sur l’eau draenique"] = {
175869,
},
["Vol de sang"] = {
175875,
175877,
},
["Secrets d’alchimiste de Draenor"] = {
175880,
},
["Nova démoniaque"] = {
175881,
},
["Destruction de trophée"] = {
175884,
},
["Vêtements flottants"] = {
175885,
175908,
},
["Acquisition de carte au trésor : Givrefeu"] = {
175887,
},
["Saut dans la fosse"] = {
175888,
},
["A terre !"] = {
175889,
175890,
},
["Acquisition de carte au trésor : vallée d’Ombrelune"] = {
175894,
},
["Acquisition de carte au trésor : Gorgrond"] = {
175895,
},
["Acquisition de carte au trésor : Talador"] = {
175896,
},
["Acquisition de carte au trésor : flèches d’Arakk"] = {
175897,
},
["Acquisition de carte au trésor : Nagrand"] = {
175898,
},
["Rune de déconstruction"] = {
175899,
},
["Cosmetic - Sit and Cry Breakable"] = {
175902,
},
["Pourfendeur flamboyant"] = {
175905,
},
["Jauge d’ennui de Mar’gok"] = {
175907,
},
["Bombe psychique"] = {
175909,
175927,
302429,
302431,
},
["Émergence de goren"] = {
175911,
175912,
},
["Sifflet de capitaine"] = {
175914,
},
["Conversation de réunion secrète"] = {
175916,
},
["Charge déchiqueteuse"] = {
175917,
175918,
175919,
175923,
},
["Souffle d’annihilation"] = {
175922,
223204,
},
["Gangrecomète"] = {
175928,
175929,
175930,
175933,
176044,
176045,
176046,
},
["Tendons tétanisés"] = {
175934,
175935,
},
["Muscles tétanisés"] = {
175936,
175937,
},
["Frappe gigantesque"] = {
175953,
},
["Summon Nat Pagle - Draenor Fishing - Garrison Perk"] = {
175955,
},
["Choc trépidant"] = {
175956,
197816,
208730,
211186,
211190,
211193,
217733,
278595,
},
["Ping Summoner"] = {
175958,
273033,
316352,
},
["Hold Potion"] = {
175959,
},
["Crocs venimeux"] = {
175960,
254281,
274590,
316915,
316917,
369417,
369419,
},
["Cosmetic Axe Throw"] = {
175961,
175962,
},
["Clear Quest"] = {
175965,
175966,
175967,
175968,
175970,
175971,
175972,
225108,
225113,
},
["Pluie de scories"] = {
175981,
175982,
},
["Rain of Slag Visual"] = {
175983,
175985,
},
["Conversion du démon"] = {
175984,
},
["Invocation de démon transformé"] = {
175989,
},
["Bonne bière de Grob le Mastard"] = {
175990,
},
["Hurlemort"] = {
175992,
},
["Force pesante"] = {
175993,
},
["Dernière cinématique de Givrefeu"] = {
175994,
175995,
175996,
176929,
},
["Etat Touché par le Vide"] = {
175999,
},
["Lianes sauvages"] = {
176001,
176004,
},
["Cosmetic Axe Throw Kill"] = {
176007,
},
["Erection de piliers de feu"] = {
176008,
},
["Courroux démoniaque"] = {
176009,
176932,
177888,
193439,
193440,
},
["Croissance de mandragore indomptée"] = {
176013,
176014,
},
["Livre de la renaissance"] = {
176021,
},
["Enervement"] = {
176023,
176024,
241594,
},
["Couronne de lave"] = {
176025,
176027,
192571,
192631,
193353,
193354,
213212,
213216,
},
["Zéphyr du Vide"] = {
176030,
176036,
},
["Langue de feu"] = {
176031,
176032,
176033,
176034,
176038,
176039,
194084,
216267,
228226,
228227,
228228,
295541,
295543,
},
["Triple frappe"] = {
176043,
413487,
413489,
466446,
466449,
466452,
466456,
},
["Café de mineur"] = {
176049,
},
["Cuvée spéciale de Grob"] = {
176057,
},
["Secrets de couturier de Draenor"] = {
176058,
},
["Manie déchaînée"] = {
176059,
},
["Pioche de mineur préservée"] = {
176061,
},
["Crédit de quête pour Ketya Déchiquefer"] = {
176063,
},
["Spores sinistres"] = {
176064,
},
["Frappe du phénix"] = {
176066,
176086,
282039,
282043,
284388,
284389,
284390,
284392,
284561,
287163,
},
["Voyage temporel : terres Foudroyées"] = {
176068,
},
["Player Health Watcher"] = {
176073,
},
["Sujet : Forestier-sombre Velonara"] = {
176075,
},
["Ciblé par le mage de la tour"] = {
176076,
},
["Incantation d’Éclair lumineux"] = {
176077,
},
["Incantation d’Imposition des mains"] = {
176078,
},
["Brise-volonté"] = {
176079,
188763,
227670,
227672,
237585,
253624,
322823,
323024,
323026,
1264367,
1296733,
},
["Secrets de joaillier de Draenor"] = {
176087,
},
["Secrets de travailleur du cuir de Draenor"] = {
176089,
},
["Secrets de forgeron de Draenor"] = {
176090,
},
["Flammes de phénix"] = {
176098,
194466,
224637,
257541,
257542,
420182,
420183,
450463,
450506,
1251907,
1251908,
},
["Sujet : Hulda Lame-de-l’Ombre"] = {
176101,
},
["Fixation sur Maladaar"] = {
176102,
176103,
},
["Instructions"] = {
176104,
},
["Missiles à tête chercheuse de non-rylaks"] = {
176105,
},
["Potion d’Agilité draenique de bastonneur"] = {
176107,
},
["Potion d’Intelligence draenique de bastonneur"] = {
176108,
},
["Potion de Force draenique de bastonneur"] = {
176109,
},
["Transformation : Génie"] = {
176110,
},
["Tonique de soins de bastonneur"] = {
176114,
230038,
},
["Sabot sinistre"] = {
176118,
326400,
},
["Sables piquants"] = {
176119,
176461,
177462,
},
["Déluge de couteaux"] = {
176120,
176122,
176135,
},
["Feu volatil"] = {
176121,
176123,
230031,
},
["Tir venimeux"] = {
176124,
},
["Activité volcanique"] = {
176130,
176132,
176149,
},
["Paonneau de la Flore éternelle"] = {
176137,
},
["Compagnon de sentinelle"] = {
176140,
},
["Scorie endurcie"] = {
176141,
},
["Meurtre d’élémentaire"] = {
176143,
},
["Exposé"] = {
176145,
282055,
282056,
282057,
282058,
282059,
282060,
282062,
282063,
331989,
},
["Retombées volcaniques"] = {
176146,
176150,
},
["Murmures de démence"] = {
176151,
385481,
},
["La fortune sourit aux audacieux"] = {
176153,
176154,
},
["Marquer les personnages-joueurs pour file d’attente des cadeaux"] = {
176155,
},
["Bourré"] = {
176156,
},
["Tanaan Intro Finale Cinematic"] = {
176159,
},
["Transformation : Doute-feu"] = {
176161,
},
["Aura de visée du mage de la tour"] = {
176162,
},
["Champ givrant"] = {
176163,
176165,
176169,
},
["Rune ancienne"] = {
176164,
176216,
176229,
},
["Invocation d’implorateur du Vide"] = {
176166,
1262523,
},
["Disparition d’implorateur du Vide"] = {
176167,
},
["Voidcaller Despawn Aura"] = {
176168,
},
["Tempête de feu ardent"] = {
176171,
176172,
176178,
176181,
176182,
176183,
},
["Doute-feu"] = {
176175,
},
["Coliseum Kill Credit"] = {
176176,
176299,
},
["Esprit héroïque de Gamon"] = {
176179,
176197,
},
["Duplication de Milhouse"] = {
176180,
176196,
},
["Frappe de terre"] = {
176186,
176187,
221126,
221127,
},
["Tonneau mystère"] = {
176199,
176202,
176203,
176205,
176206,
176209,
176212,
},
["Quest Complete Fight/Kill/Salute"] = {
176200,
},
["Invocation de Mok’e"] = {
176201,
},
["Vents glacés"] = {
176207,
176215,
},
["Roulade de charge"] = {
176210,
},
["Charge de charge"] = {
176211,
},
["Éclat de glace (cosmétique) Vent glacé"] = {
176213,
},
["Puissant !"] = {
176214,
},
["Coup de pied au panier"] = {
176222,
},
["Envoi de lot de consolation au perdant"] = {
176223,
},
["Marquage pour lot de consolation"] = {
176226,
},
["Réjoui"] = {
176234,
},
["Set Gladiator Triggers"] = {
176239,
},
["Téléportation : Fer-de-Lance"] = {
176242,
},
["Téléportation : Bouclier-des-Tempêtes"] = {
176248,
},
["Poings de bois"] = {
176249,
},
["Rétablissement rapide"] = {
176253,
},
["Explosion terrestre"] = {
176259,
178679,
178682,
},
["Vents du Norfendre"] = {
176267,
193977,
204088,
},
["Frappe de venin"] = {
176271,
443397,
443401,
1287102,
1287116,
1287118,
1287121,
1287122,
},
["Shadow Wraith Visual"] = {
176272,
},
["Vide envahissant"] = {
176277,
178801,
},
["Plume d’Aviana"] = {
176282,
176286,
},
["Tir au genou"] = {
176284,
},
["Controller Bunny Area Trigger"] = {
176294,
},
["Ouvrir les portes au bombay !"] = {
176298,
},
["Geysers en éruption"] = {
176305,
176307,
176308,
176311,
176317,
},
["Fouet farouche"] = {
176309,
},
["Panneau d’avertissement de Lilian"] = {
176310,
},
["L’infiltration des Sargereï"] = {
176319,
},
["Cinématique de la bataille de Shattrath"] = {
176320,
176321,
176323,
176880,
},
["Clé de la cage ogre"] = {
176324,
},
["Pacte intemporel"] = {
176325,
},
["Rayon objectif"] = {
176329,
},
["Création de cuvée Caboche-brumeuse"] = {
176348,
},
["Poudre suffocante"] = {
176354,
176355,
176361,
176368,
176370,
},
["Charge flamboyante"] = {
176359,
176360,
176386,
176387,
176389,
176391,
233098,
375431,
375436,
375439,
375447,
375449,
375455,
375465,
375486,
},
["A en possession l’élixir Caboche-brumeuse"] = {
176372,
},
["Cuvée Caboche-brumeuse"] = {
176375,
},
["Cuvée Caboche-brumeuse (consommer)"] = {
176376,
},
["Consommation de cuvée Caboche-brumeuse"] = {
176378,
},
["Mouton gras"] = {
176382,
176383,
176384,
},
["Crédit d’objectif bonus"] = {
176385,
176423,
176448,
176450,
},
["Deuxième chope"] = {
176390,
},
["Belle tente bleue et or"] = {
176392,
},
["[DND]Upgrade Ring"] = {
176394,
176906,
177059,
177068,
177072,
177073,
178030,
178031,
178032,
178033,
178034,
178035,
178036,
178037,
178038,
},
["Haches d’Ombreflamme"] = {
176395,
176396,
176400,
},
["Belle tente bleue et violette"] = {
176397,
},
["Collier clouté"] = {
176398,
176428,
},
["Belle tente bleue et verte"] = {
176399,
},
["Tente en peau-de-fer"] = {
176401,
},
["Tente de paria"] = {
176402,
},
["Trousseau de clés"] = {
176403,
176406,
},
["Tente d’enchanteur"] = {
176404,
},
["Tente en cuir sauvage"] = {
176405,
},
["Tente d’archimage"] = {
176408,
},
["Tente de brute"] = {
176409,
},
["Lianes entravantes"] = {
176410,
178118,
207908,
284458,
284476,
362183,
387038,
},
["Tente résistante"] = {
176411,
},
["Tente de croisé"] = {
176412,
},
["Tente d’Elfe de sang"] = {
176413,
},
["Tente de haut-elfe"] = {
176414,
},
["Taudis de Tissemort"] = {
176415,
},
["Hutte en patchwork"] = {
176416,
},
["Retraite d’Elune"] = {
176417,
},
["Confins d’Orgrimmar"] = {
176418,
},
["Tente simple"] = {
176420,
},
["Tente affreusement poilue"] = {
176421,
},
["Tente ornée de l’Alliance"] = {
176422,
},
["Tente ornée de la Horde"] = {
176424,
},
["Taudis du docteur vaudou"] = {
176425,
},
["Tente cloutée de nomade"] = {
176426,
},
["Célèbre lustreur de Moroes"] = {
176438,
},
["Fin des temps"] = {
176439,
},
["Bûcher d’Ombreflamme"] = {
176440,
176441,
176442,
176445,
176446,
176449,
},
["World - No Pants, no Belt, no shirt"] = {
176443,
},
["Souffle caustique"] = {
176444,
176707,
298768,
298769,
},
["Serres rances"] = {
176451,
176454,
},
["Clear Mage Bonus Objective Auras"] = {
176452,
},
["Clear Bonus Priest Objective Credit"] = {
176453,
},
["Lancer de pomme"] = {
176457,
196267,
196268,
277339,
277938,
1284615,
},
["Une anomalie du temps"] = {
176459,
},
["Persévérance absurde de Kyb"] = {
176460,
},
["Ondulations temporelles"] = {
176464,
},
["Supernova des Arcanes"] = {
176465,
176642,
177569,
},
["Manipulation arcanique"] = {
176466,
},
["Derniers pas - Abandon"] = {
176477,
176478,
},
["Prison solaire"] = {
176479,
},
["Interaction avec table à dessin"] = {
176480,
176723,
},
["Faire face à ses démons : Abandon"] = {
176481,
},
["Combiner"] = {
176482,
176483,
176484,
176485,
176486,
176487,
176488,
176489,
176490,
176491,
176791,
176934,
1250167,
1250183,
1276358,
},
["Filet à pointes"] = {
176502,
},
["Commande marchande de Draenor"] = {
176513,
},
["Éruption de poison"] = {
176515,
391539,
391611,
391617,
},
["Spawn Spell Flames"] = {
176520,
},
["Ombres grandissantes"] = {
176525,
176533,
},
["Assaut écrasant"] = {
176526,
176527,
176528,
278751,
278824,
278826,
409558,
414075,
},
["Formes d’Ombre"] = {
176529,
176530,
},
["Collecte de plans"] = {
176531,
},
["Plans de bataille des Sargereï"] = {
176532,
},
["Forme ténébreuse"] = {
176534,
176536,
176541,
},
["Ouvrir le codex"] = {
176535,
},
["Yeux des Abysses"] = {
176537,
},
["Gaze Range Indicator"] = {
176539,
},
["Griffes d’ombre"] = {
176542,
183946,
183948,
183952,
260019,
307545,
310129,
314903,
314904,
315880,
315881,
321249,
337246,
373509,
374273,
},
["Invocation d’embusqué de la Horde de Fer"] = {
176547,
176557,
176558,
},
["Garrison - Invasion - Assign Score Credit - Bronze"] = {
176550,
},
["Garrison - Invasion - Assign Score Credit - Silver"] = {
176551,
},
["Chaîne barbelée"] = {
176552,
178045,
178046,
},
["Garrison - Invasion - Assign Score Credit - Gold"] = {
176553,
},
["Orc Male Spawn (Emerge)"] = {
176554,
176555,
},
["Tête mise à prix"] = {
176556,
176562,
176564,
},
["Vents légers"] = {
176559,
},
["Opposition à l’invocation d’embusqué de la Horde de Fer"] = {
176561,
},
["Apparition de fumée (lion spirituel)"] = {
176563,
},
["Sujet : Milhouse"] = {
176571,
},
["Cosmetic - Sit Chair Low (Lower/Upper Body - High/Low Priority) (Anim Kit)"] = {
176572,
},
["Transition Visuals"] = {
176576,
176578,
176579,
176580,
176581,
176582,
176583,
176584,
},
["Gardien de la forge"] = {
176588,
},
["Toucher des Naaru"] = {
176594,
180670,
},
["Totem fureur-de-feu"] = {
176595,
},
["Nova de combustion"] = {
176605,
176608,
},
["Acide sulfurique"] = {
176606,
},
["Éclat de fer"] = {
176607,
},
["Éclat corrodé"] = {
176609,
},
["Fumerolle"] = {
176611,
176612,
176613,
176614,
},
["Nova sanctifiée"] = {
176617,
176636,
176667,
1295033,
},
["Flaque d’acide sulfurique"] = {
176622,
176623,
},
["Frappe d’éviscération"] = {
176628,
176631,
},
["Lance-flammes rochenoire"] = {
176632,
176653,
176686,
177381,
177627,
177908,
},
["Brutalité sans pareille"] = {
176633,
},
["Tranche-chair"] = {
176634,
176635,
},
["Charge sanctifiée"] = {
176637,
176638,
},
["Rôde"] = {
176643,
176645,
176661,
358696,
},
["Réconfort de la forge"] = {
176644,
},
["Attraction du Néant"] = {
176646,
176647,
176684,
},
["Pousser le cadavre pour phase de conséquences"] = {
176650,
176651,
},
["Débogage"] = {
176654,
176656,
176657,
176658,
176771,
176772,
176774,
176775,
318134,
344092,
},
["Invocation de furie de lave"] = {
176663,
176664,
369129,
},
["Crâne rigolo"] = {
176665,
},
["Totem à chatouilles"] = {
176668,
176669,
},
["Boule titanesque"] = {
176674,
},
["Dons du ciel"] = {
176675,
176677,
176680,
},
["Œil démoniaque"] = {
176678,
211911,
},
["Bouclier des Naaru"] = {
176679,
},
["Inhalation d’âme"] = {
176681,
176699,
176700,
178485,
178489,
178602,
},
["Summon Leorajh Actor"] = {
176682,
},
["Écrasement divin"] = {
176689,
176694,
},
["Divin"] = {
176690,
},
["Cristal de défense de Shattrath"] = {
176692,
},
["Système de défense de Shattrath"] = {
176693,
176697,
},
["Des fragments d'os"] = {
176695,
},
["Trait fantôme"] = {
176696,
},
["Tier 1 Kill Credit"] = {
176698,
},
["Chaîne droite"] = {
176703,
},
["Chaîne gauche"] = {
176705,
},
["Invocation du cristal de défense de Shattrath"] = {
176706,
},
["Etoiles de Fer explosives"] = {
176714,
},
["Etoile de Fer explosive"] = {
176717,
176746,
177472,
},
["Gorgrond Finale"] = {
176740,
176741,
176743,
},
["Aura de hurlement"] = {
176744,
},
["Tourbillon noir"] = {
176750,
},
["Cristal"] = {
176751,
176752,
176754,
176757,
176769,
176770,
176861,
176862,
176863,
195987,
423967,
1243781,
1246077,
},
["La Lame-Ardente"] = {
176755,
},
["Rouleur de « bûches » goren"] = {
176759,
},
["Lance étoile de Fer"] = {
176762,
},
["Impact !"] = {
176763,
1231032,
},
["Pierre du champion"] = {
176764,
},
["Jaillissement volatil !"] = {
176765,
},
["Rappel risqué"] = {
176766,
},
["Champ d’énergie"] = {
176778,
},
["ATTENTION !"] = {
176781,
},
["Énergie vitale"] = {
176783,
177479,
178073,
257673,
},
["Champ de douleur"] = {
176784,
},
["Sauve-âme"] = {
176785,
176787,
},
["Miroir d’âme"] = {
176788,
176789,
},
["Portail : A’shran"] = {
176792,
},
["Énergie de récupération"] = {
176793,
177480,
},
["Projectile enflammé"] = {
176796,
257144,
},
["Recherche de nourriture"] = {
176797,
427428,
427454,
427457,
},
["Bénédiction des esprits"] = {
176798,
},
["Fracas embrasé"] = {
176800,
176803,
176804,
},
["Quête terminée : 37318"] = {
176801,
},
["Quête acceptée : 37318"] = {
176808,
},
["Titillation"] = {
176821,
310063,
310072,
417930,
422595,
422668,
422669,
},
["Souvenir ancestral"] = {
176832,
},
["Generic Play Temp Mono"] = {
176834,
},
["Fate of Karabor Music Timer"] = {
176835,
},
["Yrel Conversation"] = {
176838,
},
["Aucun marteau"] = {
176839,
},
["Montants des récompenses de quête de joaillerie"] = {
176844,
},
["Spores"] = {
176847,
405648,
405649,
1294524,
},
["Vaporisateur à spore"] = {
176848,
333832,
},
["Heurt maléfique"] = {
176851,
176852,
176854,
176855,
},
["A fond"] = {
176853,
},
["Lianes monstrueuses"] = {
176856,
176857,
176858,
176860,
},
["Courroux des cieux"] = {
176866,
176867,
176868,
176870,
176871,
421558,
},
["Résistance irréprochable"] = {
176869,
},
["Jouer le cinquième indice"] = {
176872,
},
["Terreur de tendeur"] = {
176873,
},
["Vision du cyclope"] = {
176876,
},
["Garrison - Attack - Ambient Light - Ogres"] = {
176877,
},
["Ba-Boum"] = {
176878,
},
["Soins caustiques"] = {
176879,
},
["Emblème turbulent"] = {
176881,
},
["Cristal de focalisation turbulent"] = {
176882,
},
["Fiole de toxine turbulente"] = {
176883,
},
["Relique de mendiant turbulente"] = {
176884,
},
["Sceau de défi turbulent"] = {
176885,
},
["Fixation sur Yrel"] = {
176886,
},
["Lettre virulente de la fête des Brasseurs"] = {
176887,
},
["Plateau de jeu Hearthstone"] = {
176888,
},
["Carte dorée de Hearthstone : Seigneur Jaraxxus"] = {
176889,
},
["Main gagnante"] = {
176890,
},
["Invocation de pointe"] = {
176893,
},
["Journal de Farondis"] = {
176894,
177080,
},
["Drapeau de victoire de l’Alliance"] = {
176895,
},
["Drapeau de victoire de la Horde"] = {
176896,
},
["Drapeau de victoire du seigneur de guerre"] = {
176897,
},
["Gnomulation"] = {
176898,
},
["Bannière du gladiateur"] = {
176899,
176900,
},
["Bannière du Seigneur de guerre"] = {
176901,
},
["Folie de Flopboum"] = {
176903,
},
["Item - Attacks Proc Mastery [Fizzlebang's Folly]"] = {
176904,
},
["Bombe à paillettes ultra collantes"] = {
176905,
},
["Crédit de décontamination"] = {
176908,
},
["Bracelet de Bajheric"] = {
176912,
},
["Item - Attacks Proc Strength [Bajheric Bangle]"] = {
176913,
},
["Hibiscus épineux sempervirent"] = {
176914,
},
["Item - Attacks Proc Haste [Everblooming Thorny Hibiscus]"] = {
176915,
},
["Dague dentelée"] = {
176916,
},
["Enigme perpétuelle de Pajeet-Nov"] = {
176917,
},
["Item - Attacks Proc Agility [Pajeet-Nov's Perpetual Puzzle]"] = {
176918,
},
["Seigneur des bêtes Darmac du Voile d’hiver"] = {
176919,
},
["Courbe-flamme Ka’graz du Voile d’hiver"] = {
176920,
},
["Le Joyeux boucher"] = {
176921,
},
["Commandant Tharbek du Voile d’hiver"] = {
176922,
},
["Ner’zhul du Voile d’hiver"] = {
176923,
},
["Oshir du Voile d’hiver"] = {
176924,
},
["Gug’rokk du Voile d’hiver"] = {
176925,
},
["Lieuse d’âme Nyami du Voile d’hiver"] = {
176926,
},
["Into the Portal Cinematic"] = {
176927,
177075,
177076,
177077,
},
["Statue d’elekk en bronze"] = {
176928,
},
["Item - Attacks Proc Versatility [Bronzed Elekk Statue]"] = {
176930,
},
["Croc formidable"] = {
176935,
},
["Item - Attacks Proc Mastery [Formidable Fang]"] = {
176936,
},
["Relique de sang formidable"] = {
176937,
},
["Item - Attacks Proc Haste [Formidable Relic of Blood]"] = {
176938,
},
["Réceptacle de fatalité formidable"] = {
176939,
},
["Item - Attacks Proc Mastery [Formidable Jar of Doom]"] = {
176940,
},
["Orbe de putrescence formidable"] = {
176941,
},
["Item - Attacks Proc Mastery [Formidable Orb of Putrescence]"] = {
176942,
},
["Encensoir de foi formidable"] = {
176943,
},
["Item - Attacks Proc Haste [Formidable Censer of Faith]"] = {
176944,
},
["Delvar Poing-de-Fer"] = {
176948,
},
["Rangari Kaalya"] = {
176949,
},
["Rangari Chel"] = {
176950,
},
["Roona"] = {
176951,
},
["Artificier Romuul"] = {
176952,
},
["Redresseuse de torts Onaala"] = {
176953,
},
["Artificier Andren"] = {
176954,
},
["Shelly Hamby"] = {
176955,
},
["Qiana Lunombre"] = {
176956,
},
["Daleera Croc-de-Lune"] = {
176957,
},
["Rulkan"] = {
176958,
},
["Fiona"] = {
176959,
},
["Amiral Taylor"] = {
176960,
},
["Défenseur Illona"] = {
176961,
},
["Boulette"] = {
176962,
231702,
240144,
},
["Dagg"] = {
176963,
},
["Nat Pagle"] = {
176964,
},
["Archimage Vargoth"] = {
176965,
},
["Phylarque le Verpérenne"] = {
176966,
},
["Aknor Porte-Acier"] = {
176967,
},
["Tormmok"] = {
176969,
},
["Blouk"] = {
176970,
},
["Milhouse Tempête-de-Mana"] = {
176971,
220213,
},
["Lantresor de la Lame"] = {
176972,
},
["Crin-d’or"] = {
176973,
},
["Granule de la montagne"] = {
176974,
},
["Abu’gar"] = {
176975,
},
["Item - Attacks Proc Versatility [Mote of the Mountain]"] = {
176976,
},
["Cronan"] = {
176977,
},
["Champignon vivant immaculé"] = {
176978,
},
["Item - Attacks Proc Critical Strike [Immaculate Living Mushroom]"] = {
176979,
},
["Cœur de la fureur"] = {
176980,
},
["Item - Attacks Proc Haste [Heart of the Fury]"] = {
176981,
},
["Idole du cœur de pierre"] = {
176982,
},
["Item - Attacks Proc Critical Strike [Stoneheart Idol]"] = {
176983,
},
["Médaillon de massacreur de Cœur-Noir"] = {
176984,
},
["Kimzee Sifflepince"] = {
176985,
},
["Kurekk"] = {
176986,
},
["Item - Attacks Proc Haste [Blackheart Enforcer's Medallion]"] = {
176987,
},
["Prêtre de la serre Ishaal"] = {
176988,
},
["Ziri’ak"] = {
176990,
},
["Leorajh"] = {
176991,
},
["Robot-bonheur 8000"] = {
176992,
},
["Lieuse d’âme Tuulani"] = {
176993,
},
["Ahm"] = {
176994,
},
["Leeroy Jenkins"] = {
176996,
},
["Choluna"] = {
176997,
},
["Thisalee Corbeau"] = {
176998,
235500,
235501,
235502,
235503,
239109,
239110,
292100,
},
["Alexi Barov"] = {
176999,
},
["Weldon Barov"] = {
177000,
},
["Penny Fourbidubas"] = {
177002,
},
["Glirin"] = {
177003,
},
["Bruto"] = {
177004,
},
["Combattant d’arène Vaandaam"] = {
177005,
},
["Esprit de Xuk le Décharné"] = {
177006,
},
["Rangari Erdanii"] = {
177007,
},
["Clerc Maluuf"] = {
177008,
},
["Karg Fureur-Sanglante"] = {
177009,
},
["Professeur Gangreboum"] = {
177010,
},
["Cherchelaube Rukaryx"] = {
177011,
},
["Gloussos"] = {
177012,
},
["Redresseur de torts Heluun"] = {
177013,
},
["Forestier-sombre Velonara"] = {
177014,
},
["Hulda Lame-de-l’Ombre"] = {
177015,
},
["Magistère Krelas"] = {
177017,
},
["Magistrice Serena"] = {
177018,
},
["Vivianne"] = {
177019,
},
["Lokra"] = {
177020,
},
["Maître-lame Na’shra"] = {
177021,
},
["Traqueur de gronns Rokash"] = {
177022,
},
["Mulverick"] = {
177024,
},
["Ka’la"] = {
177025,
},
["Olin Peau-de-Sienne"] = {
177027,
},
["Chasseur des ombres Rala"] = {
177028,
},
["Kaz la Hurleuse"] = {
177029,
},
["Benjamin Gibb"] = {
177030,
},
["Aeda Brillaube"] = {
177031,
},
["Trophée charnu de l’Epine-de-Dragon"] = {
177035,
},
["Item - Attacks Proc Haste [Meaty Dragonspine Trophy]"] = {
177036,
},
["Mémorial de Velen [INTERNAL ONLY]"] = {
177037,
},
["Destin équilibré"] = {
177038,
},
["Item - Attacks Proc Mastery [Balanced Fate]"] = {
177039,
},
["Battement de cœur de Tectus"] = {
177040,
},
["Item - Attacks Proc Critical Strike [Tectus' Beating Heart]"] = {
177041,
},
["Esprits hurleurs"] = {
177042,
},
["Secrets d’enchanteur de Draenor"] = {
177043,
},
["Item - Attacks Proc Mastery [Screaming Spirits]"] = {
177044,
},
["Secrets de calligraphe de Draenor"] = {
177045,
},
["Ame hurlante"] = {
177046,
},
["Item - Attacks Proc Critical Strike [Howling Soul]"] = {
177047,
},
["Item - Attacks Proc Haste [Instability]"] = {
177052,
},
["Œil scrutateur"] = {
177053,
297314,
297316,
297811,
297843,
359625,
},
["Secrets d’ingénieur de Draenor"] = {
177054,
},
["Item - Attacks Proc Versatility [Gazing Eye]"] = {
177055,
},
["Haut-fourneau"] = {
177056,
188252,
192039,
194487,
194522,
375510,
},
["Item - Attacks Proc Mastery [Blast Furnace]"] = {
177057,
},
["Femmes et famille [INTERNAL ONLY]"] = {
177058,
},
["Couine couine"] = {
177060,
},
["Item - Attacks Proc Spirit [Squeak Squeak]"] = {
177062,
},
["Item - Attacks Proc Critical Strike [Elemental Shield]"] = {
177064,
},
["Tier 3 Kill Credit"] = {
177069,
},
["Intro de Tanaan - cinématique finale"] = {
177078,
177079,
},
["Scorie torrentielle"] = {
177083,
},
["Assainissement"] = {
177086,
1284159,
},
["Vapeur purificatrice"] = {
177087,
},
["Jet de dague rapide"] = {
177094,
},
["Vigueur du maître-forge"] = {
177096,
},
["Coups de marteau"] = {
177099,
},
["Justice pour Thrall : Jouer la cinématique dans le scénario avec téléportation"] = {
177101,
},
["Coup ravageur"] = {
177102,
},
["Ca craque !"] = {
177103,
},
["Special - Expansion Post-Launch Patch Quest Launch [DND] - JSB"] = {
177111,
},
["Aura de tir-pur"] = {
177112,
},
["Appel de bête"] = {
177129,
177136,
178409,
261913,
261919,
},
["Pureté divine"] = {
177146,
},
["Bond du gladiateur"] = {
177148,
177149,
177151,
},
["Promptitude de ravageur"] = {
177153,
177156,
177162,
},
["Remède sauvage"] = {
177154,
},
["Coup de pied dévastateur !"] = {
177157,
},
["Incandescence de l’archimage"] = {
177159,
177160,
177161,
},
["Item - Attacks Proc Archmage's Incandescence"] = {
177163,
},
["Bénédiction de Kor’lok"] = {
177164,
},
["Lame tournée"] = {
177165,
177167,
177465,
177473,
177547,
178795,
178796,
178797,
178798,
},
["Item - Attacks Proc Archmage's Greater Incandescence"] = {
177171,
},
["Incandescence supérieure de l’archimage"] = {
177172,
177175,
177176,
},
["Lancer de Brise-Monde"] = {
177183,
177184,
177186,
},
["Crachat de soufre"] = {
177185,
},
["Brise-monde"] = {
177187,
338044,
370512,
},
["Technique de combat à l’épée"] = {
177189,
},
["Morketh Hurlame"] = {
177190,
},
["Miall"] = {
177191,
},
["Médaillon du défenseur sha’tari"] = {
177192,
},
["Défenseur sha’tari"] = {
177193,
177194,
177195,
},
["Magma Elemental Spawn Cosmetic"] = {
177196,
178451,
},
["Drapeau de provocation visant l’Alliance"] = {
177197,
},
["Drapeau de provocation visant la Horde"] = {
177198,
},
["Drapeau de provocation visant un seigneur de guerre"] = {
177199,
},
["Drapeau de provocation de l’Alliance"] = {
177200,
},
["Drapeau de provocation de la Horde"] = {
177201,
},
["Drapeau de provocation de seigneur de guerre"] = {
177202,
},
["Marque de chasseur de têtes"] = {
177203,
},
["Invocation de chauve-souris de compagnie"] = {
177204,
},
["Création de démolisseur surchargé"] = {
177205,
},
["Voie du Vide"] = {
177206,
},
["Camouflage botani"] = {
177207,
},
["Création d’engin de siège surchargé"] = {
177208,
},
["Flammes de Voie du Vide"] = {
177211,
},
["Chimérion albinos"] = {
177212,
},
["Voie de la flamme"] = {
177214,
201909,
210621,
},
["Jeune kaliri"] = {
177215,
},
["Vache pygmée"] = {
177216,
},
["Pince-bec"] = {
177217,
},
["Jeune talbuk"] = {
177218,
},
["Petit-Sabot"] = {
177219,
},
["Lumière de Nethaera"] = {
177220,
184978,
},
["Zéphyr espiègle"] = {
177221,
},
["Givrelet joueur"] = {
177222,
},
["Civelle foudrondule"] = {
177223,
},
["Pierrelet rieur"] = {
177224,
},
["Flamme rieuse"] = {
177225,
},
["Bourgeon brousse-chardon"] = {
177226,
},
["Kaliri feu-solaire"] = {
177227,
},
["Scorpide dard-de-mort"] = {
177228,
},
["Craqueteur carasable"] = {
177229,
},
["Brandon"] = {
177230,
},
["Faux cogne-poings"] = {
177231,
},
["Argi"] = {
177232,
},
["Trompette"] = {
177233,
},
["Grommie"] = {
177234,
},
["Chevreau combesabot"] = {
177235,
},
["Jeune araignée brûletoile"] = {
177236,
},
["Clampant nacrétoile"] = {
177237,
},
["Serpent d’os"] = {
177238,
},
["Poulpirate"] = {
177239,
},
["Petit octopode"] = {
177240,
},
["Poro"] = {
177241,
},
["Barnaby"] = {
177242,
},
["Capitaine Cézigue"] = {
177243,
},
["Galure"] = {
177244,
},
["Flammes de Voie des flammes"] = {
177245,
},
["Engin de siège surchargé"] = {
177246,
},
["Démolisseur surchargé"] = {
177247,
},
["Coup de poing en plein ventre"] = {
177248,
},
["Abandon de quête de scénario"] = {
177249,
},
["Chaussures d’entraînement"] = {
177250,
},
["Création de sifflet"] = {
177251,
177252,
177253,
177254,
177255,
177256,
},
["Petites roues"] = {
177257,
},
["Tête d’ogre géant"] = {
177258,
},
["Horrible acide"] = {
177260,
},
["Détournement magique"] = {
177261,
},
["Animatomie"] = {
177262,
206232,
206986,
208229,
208830,
211109,
220957,
221064,
221065,
227070,
227293,
227294,
},
["Tissemâne"] = {
177263,
1219037,
1219040,
1219052,
1219053,
1239988,
},
["Agilité des arakkoa"] = {
177265,
},
["Attaque sournoise améliorée"] = {
177266,
319949,
},
["Proclamation héroïque"] = {
177267,
},
["La Flore éternelle"] = {
177270,
},
["Fendoir à membres"] = {
177271,
177577,
},
["Défense titanesque"] = {
177272,
},
["Hydro-pilonneur 10000"] = {
177275,
177276,
177277,
},
["Sort 1"] = {
177294,
},
["Sort 2"] = {
177295,
},
["Sort 3"] = {
177296,
},
["Royaume du Vide"] = {
177297,
244061,
244620,
},
["Sort 5"] = {
177298,
},
["Sort 6"] = {
177299,
},
["Sort 7"] = {
177300,
},
["Utiliser l’effigie"] = {
177301,
},
["Création d’effigie"] = {
177302,
},
["Jus d’ombroise"] = {
177304,
},
["Lanterne du Vide"] = {
177305,
},
["Accepter la quête"] = {
177308,
180505,
181058,
181059,
181060,
181061,
185746,
186701,
191185,
198604,
204814,
232915,
232921,
232923,
232924,
232925,
232932,
232933,
232934,
232935,
232936,
232937,
232938,
232939,
232940,
232941,
232942,
232943,
232944,
232945,
232946,
232947,
232948,
232949,
232950,
232952,
232954,
232955,
232956,
232957,
232959,
232960,
232961,
232962,
232963,
232964,
232965,
232966,
233057,
262337,
387535,
},
["Canon anti-bestioles"] = {
177309,
},
["Ancestral Dialog Aura"] = {
177313,
},
["AoE - Dummy - 60"] = {
177316,
},
["Tremblement de la caméra - Grand"] = {
177317,
},
["Geyser de flammes"] = {
177320,
},
["Brume de chute d’eau"] = {
177321,
},
["TEST - DND"] = {
177322,
177323,
177324,
177325,
177326,
177327,
},
["Quest Complete - Ping Questgiver"] = {
177329,
},
["Œil de Shirrak"] = {
177342,
},
["On Abandon \"On Ebon Wings\""] = {
177343,
},
["Award Loot - PvP - Skirmish - Winner"] = {
177346,
},
["Award Loot - PvP - Skirmish - Loser"] = {
177347,
},
["Invocation de Champignon sauvage"] = {
177348,
177349,
},
["Retrait d’illusion"] = {
177355,
},
["Gâchette en vérifer"] = {
177363,
},
["Canon rayé rochenoire"] = {
177364,
},
["Dessicus Spawn Visual"] = {
177372,
},
["Repair [DNT]"] = {
177373,
},
["Activate [DNT]"] = {
177382,
177383,
177384,
177385,
227105,
},
["Lower Crucible Ready [DNT]"] = {
177386,
177387,
},
["Blast Wave [DNT]"] = {
177388,
},
["Torment [DNT]"] = {
177389,
},
["Artéfacts collectés"] = {
177393,
},
["Loading [DNT]"] = {
177397,
},
["[DO NOT LOCALIZE] Irrefutable Challenge Test"] = {
177398,
},
["[DO NOT LOCALIZE] Irrefutable Challenge Effect"] = {
177401,
},
["No Activation [DNT]"] = {
177408,
},
["Fire Pillar Yell 01"] = {
177411,
},
["Fire Pillar Yell 02"] = {
177412,
},
["Fire Pillar Yell 03"] = {
177413,
},
["Impale Yell"] = {
177414,
},
["Berserker Rush Yell"] = {
177415,
},
["_JKL Invisible test aura23"] = {
177418,
},
["Freezing Trap Targeting Spell"] = {
177419,
},
["Forme de corbeau"] = {
177425,
187983,
229645,
},
["Garrison - Summon Lightning Strike, MANY"] = {
177426,
},
["Chute de plumes"] = {
177430,
230477,
245071,
335675,
378153,
1235339,
1246024,
},
["Contained [DNT]"] = {
177434,
178719,
178720,
178721,
178722,
178723,
178724,
178725,
178726,
178727,
178728,
378388,
},
["Garrison - Remove Follower on Patrol"] = {
177435,
},
["Is Sitting"] = {
177436,
},
["Dôme du Sombrevoyant"] = {
177437,
},
["Sifflet de dressage : talbuk"] = {
177440,
},
["Sifflet de dressage : sabot-fourchu"] = {
177441,
},
["Sifflet de dressage : sanglier"] = {
177442,
},
["Sifflet de dressage : potamodonte"] = {
177443,
},
["Sifflet de dressage : elekk"] = {
177444,
},
["Sifflet de dressage : loup"] = {
177445,
},
["Invocation des sables du temps"] = {
177447,
177448,
177463,
177620,
},
["Learn Blueprints - Max Level Cheat Only"] = {
177449,
},
["Annuler Birchus"] = {
177450,
},
["Max Level Cheater Realm Aura - ONLY MAX LEVEL BETA (JP3)"] = {
177451,
},
["Award Loot - PvP - Battleground - Loser - Silver"] = {
177453,
},
["Amical envers les Elfes des jardins Immergés"] = {
177456,
},
["Kill Credit 1"] = {
177457,
},
["Dernier rite"] = {
177459,
266207,
},
["Garrison - Attack - Summon Wounded Defender Kill Credit"] = {
177464,
},
["Kill Credit 2"] = {
177468,
},
["Kill Credit 3"] = {
177469,
},
["Let Sleeping Giants Lie: Sleepy Dhow's Guardian Aura - Success"] = {
177471,
},
["Loading End [DNT]"] = {
177482,
},
["Garrison - Attack - Summon Hungry Goren Kill Credit"] = {
177486,
},
["Sol fracassé"] = {
177487,
250926,
},
["Teinture au mercure de Gak"] = {
177488,
177821,
},
["Avatar of Terokk Visual"] = {
177490,
},
["Bière au gingembre de Jaluk"] = {
177491,
177841,
},
["Tracking Quest - See Qiana Moonshadow - Follower Quest (Complete Quest)"] = {
177492,
},
["Tracking Quest - See Qiana Moonshadow - Follower Quest (Clear Quest)"] = {
177493,
},
["Eau-de-feu de Fringant"] = {
177495,
},
["Cidre grom’kar"] = {
177496,
177836,
},
["Kill Credit: Use Banner"] = {
177498,
},
["Summon Qiana Moonshadow - Garrison Intro - Complete Delegating Draenor"] = {
177499,
},
["Trigger Multispells - Complete quest - 34692 (Delegating on Draenor)"] = {
177500,
},
["Kargath Bladefist Bonus Loot"] = {
177503,
},
["Butcher Bonus Loot"] = {
177504,
},
["Tectus Bonus Loot"] = {
177505,
},
["Brackenspore Bonus Loot"] = {
177506,
},
["Twin Ogron Bonus Loot"] = {
177507,
},
["Ko'ragh Bonus Loot"] = {
177508,
},
["Imperator Mar'gok Bonus Loot"] = {
177509,
},
["Gruul Bonus Loot"] = {
177510,
},
["Oregorger Bonus Loot"] = {
177511,
},
["Blast Furnace Bonus Loot"] = {
177512,
},
["Hans'gar & Franzok Bonus Loot"] = {
177513,
},
["Flamebender Ka'graz Bonus Loot"] = {
177515,
},
["Kromog Bonus Loot"] = {
177516,
},
["Beastlord Darmac Bonus Loot"] = {
177517,
},
["Operator Thogar Bonus Loot"] = {
177518,
},
["The Iron Maidens Bonus Loot"] = {
177519,
},
["Blackhand Bonus Loot"] = {
177520,
},
["Kargath Bladefist Bonus"] = {
177521,
},
["Butcher Bonus"] = {
177522,
},
["Tectus Bonus"] = {
177523,
},
["Brackenspore Bonus"] = {
177524,
},
["Twin Ogron Bonus"] = {
177525,
},
["Ko'ragh Bonus"] = {
177526,
},
["Imperator Mar'gok Bonus"] = {
177528,
},
["Gruul Bonus"] = {
177529,
},
["Oregorger Bonus"] = {
177530,
},
["Blast Furnace Bonus"] = {
177531,
},
["Hans'gar & Franzok Bonus"] = {
177533,
},
["Flamebender Ka'graz Bonus"] = {
177534,
},
["Kromog Bonus"] = {
177535,
},
["Beastlord Darmac Bonus"] = {
177536,
},
["Operator Thogar Bonus"] = {
177537,
},
["The Iron Maidens Bonus"] = {
177538,
},
["Blackhand Bonus"] = {
177539,
},
["Let Sleeping Giants Lie: Summon Sleepy Dhow - Success"] = {
177540,
},
["Faire pousser une bête de lierre"] = {
177541,
177542,
},
["Pustules iyun"] = {
177543,
177544,
177545,
},
["Baume de guérison"] = {
177563,
177564,
342277,
},
["Piqûre nocive"] = {
177575,
313744,
},
["Toxine sanglante"] = {
177576,
},
["Manger un elekk"] = {
177580,
},
["Capture des esprits ressuscités"] = {
177583,
},
["Capturer un esprit ressuscité"] = {
177584,
},
["Esprits ressuscités capturés"] = {
177585,
},
["Garrison - Attack - Flame Tank Spawn Sound"] = {
177588,
},
["Magma Channeling [INTERNAL ONLY]"] = {
177589,
},
["Clarté soudaine"] = {
177594,
},
["Pirouette « chanceuse »"] = {
177597,
},
["Invocation d’un éclat de glace"] = {
177598,
177599,
},
["Bouffée de vent"] = {
177600,
177602,
192082,
260633,
260634,
},
["Invocation d’une machine volante de poche"] = {
177610,
177611,
},
["Remise de monnaie 99 de la Horde 100X"] = {
177612,
},
["Sables du temps inférieurs"] = {
177619,
},
["Despawn Time Bombs"] = {
177624,
},
["Invocation d’un lance-flammes"] = {
177628,
},
["Lance-flammes surchauffé"] = {
177635,
177636,
},
["Flèche brûlante"] = {
177641,
177642,
177644,
},
["Alpha"] = {
177646,
},
["Spell 8"] = {
177648,
},
["Spell 9"] = {
177649,
},
["Explosion nocive"] = {
177652,
},
["Mousse bouillonnante"] = {
177653,
},
["Apparence de guerrier kor’kron"] = {
177655,
},
["Costume de fantassin kor’kron"] = {
177656,
177657,
},
["Jump Down [DNT]"] = {
177662,
177663,
1241960,
},
["Puissance du gladiateur"] = {
177666,
},
["Fumigation"] = {
177669,
177670,
},
["Submersion de ver de pierre"] = {
177694,
},
["Ga'nar Holds Skulls [INTERNAL ONLY]"] = {
177697,
},
["Alliance Charge"] = {
177701,
},
["Horde Charge"] = {
177702,
},
["Soigner un arbre"] = {
177703,
},
["Garrison - Cosmetic - Human - Accessory"] = {
177706,
},
["Lord Blastington's Scope of Doom (DND)"] = {
177707,
},
["Mirror Scope (DND)"] = {
177708,
},
["Mine de scories explosive"] = {
177710,
177711,
177712,
177727,
177729,
177730,
177817,
},
["Souvenir A"] = {
177715,
},
["Explosive Slag Mine Kill Credit"] = {
177716,
},
["Canalisation de Farondis"] = {
177720,
},
["No Broken Bones"] = {
177721,
},
["Eaux enchantées"] = {
177722,
298347,
},
["Memory A: Triggered Scene"] = {
177723,
},
["Durotan's Discarded Axe [INTERNAL ONLY]"] = {
177724,
},
["Debug - Garrison - Push Advert - Tour Guide"] = {
177726,
},
["Souvenir B"] = {
177728,
},
["Eau agitée"] = {
177731,
177732,
177733,
177734,
1245333,
1245382,
},
["Drapeau de la victoire"] = {
177739,
177759,
},
["Doug Test - Script"] = {
177747,
},
["Durability Loss Reduction (Road of Glory)"] = {
177748,
},
["Awbee's Player Ping"] = {
177753,
},
["Invocation de Farondis"] = {
177755,
177816,
178100,
},
["Give Iyu Quest Credit"] = {
177758,
},
["Invocation d’un Naga"] = {
177764,
178006,
},
["Invocation d’un Murloc"] = {
177765,
202718,
296391,
1292066,
1292068,
},
["Ga'nar's Discarded Axe [INTERNAL ONLY]"] = {
177770,
},
["Aura de gardien de Farondis/Idri"] = {
177771,
},
["Defense [DNT]"] = {
177773,
177774,
},
["Arena Sweeper"] = {
177776,
},
["Insigne de la Lance de Vol’jin"] = {
177780,
},
["Insigne de l’Avant-garde de Wrynn"] = {
177781,
},
["Décharge de flammes"] = {
177785,
260340,
269847,
269849,
305710,
307115,
307117,
307129,
460903,
460904,
460916,
},
["Cancel Ga'nar Invisibility [INTERNAL ONLY]"] = {
177786,
},
["Open Fur Shipment NPC L1"] = {
177787,
},
["Invocation d’une graine de mandragore"] = {
177788,
},
["Souvenir C"] = {
177789,
},
["Souvenir D"] = {
177798,
},
["Arena Sweeper Impact"] = {
177802,
},
["Flammes de la fournaise"] = {
177806,
294549,
294557,
297854,
301299,
301876,
},
["Open Fur Shipment NPC L2"] = {
177808,
},
["Open Leather Shipment NPC L2"] = {
177809,
},
["Open Meat Shipment NPC L2"] = {
177810,
},
["Open Leather Shipment NPC L1"] = {
177811,
},
["Open Meat Shipment NPC L1"] = {
177812,
},
["Invocation de mastodonte"] = {
177818,
},
["Cargaison de viande 1"] = {
177827,
},
["Cargaison de viande 2"] = {
177828,
},
["Cargaison de fourrure 1"] = {
177829,
},
["Alambic à eau-de-feu de Frisky"] = {
177830,
},
["Cargaison de fourrure 2"] = {
177831,
},
["Cargaison de cuir 1"] = {
177832,
},
["Cargaison de cuir 2"] = {
177833,
},
["Activate Esence Font (CustomSpell01: Start)"] = {
177834,
},
["Activate Esence Font (CustomSpell01: Stop)"] = {
177835,
},
["Garrison - Attack - Alliance Infiltrator"] = {
177842,
},
["Casser un œuf"] = {
177853,
227306,
},
["Vent de braises"] = {
177854,
177855,
177856,
177858,
177859,
177860,
},
["Manger un fruit de queue-de-chardon"] = {
177857,
},
["Sang sulfureux"] = {
177866,
177873,
},
["Le chef, c’est Bedaine-de-Baleine : invocation du chef Bedaine-de-Baleine"] = {
177867,
},
["Le chef, c’est Bedaine-de-Baleine : invocation de Calebarre"] = {
177868,
},
["Ritual of Siphoning [DNT]"] = {
177870,
177871,
177872,
},
["The Iron Wolf: Despawn Phase AICast"] = {
177875,
},
["Crachat de foudre"] = {
177885,
213201,
213202,
},
["Souffle électrochoc"] = {
177887,
177898,
},
["Face au contrôle"] = {
177889,
},
["Coup de pied de la levée de flamme"] = {
177891,
},
["Ritual of Destruction [DNT]"] = {
177893,
177894,
177895,
177899,
},
["Ouverture de cage ogre"] = {
177897,
},
["Vomissement de foudre"] = {
177901,
177902,
},
["Spawn [DNT]"] = {
177903,
1227896,
1255222,
},
["Sol électrique"] = {
177904,
178601,
},
["Enduit toxique"] = {
177905,
177906,
},
["Power Growth [DNT]"] = {
177907,
},
["Garrison - Attack - Victory Sound (Music) - Alliance"] = {
177910,
},
["Toxic Gore"] = {
177911,
},
["Power Down [DNT]"] = {
177913,
},
["Invocation de Petey"] = {
177914,
},
["Invocation de Pete Junior"] = {
177915,
},
["Invocation de P’tit Peter"] = {
177916,
},
["Pilier de puissance"] = {
177921,
177923,
177924,
447034,
447035,
447044,
447050,
447053,
447058,
447194,
},
["Libération des esclaves"] = {
177922,
222235,
},
["Chain Binds"] = {
177925,
},
["Summon Slave Post"] = {
177926,
},
["Priest Chakra Yellow Spawn Spell Cosmetic"] = {
177927,
},
["Résidu de l’ombre"] = {
177929,
181205,
181208,
191453,
},
["Par le feu, soyez purifiés"] = {
177930,
177933,
298991,
},
["Transmetteur de message"] = {
177936,
},
["Cancel Slag Mine Aura"] = {
177937,
},
["VO Controller"] = {
177947,
},
["Empower [DNT]"] = {
177948,
177953,
177954,
177955,
},
["Ouverture de la porte rouillée du caveau"] = {
177956,
},
["Empowered [DNT]"] = {
177957,
},
["Fief - Attaque - Bruit d’introduction - Ogron (Boss ogre)"] = {
177961,
},
["Saccage délirant"] = {
177962,
177964,
177965,
},
["Superimage [DNT]"] = {
177963,
177966,
177967,
177971,
},
["Fief - Attaque - Bruit d’introduction - Vide (Boss d’Ombrelune)"] = {
177968,
},
["Guérison primordiale"] = {
177969,
364266,
364277,
},
["Fief - Attaque - Bruit d’introduction - Infernal (Boss du Conseil des ombres)"] = {
177970,
},
["Apprentissage Taxi : Surplomb de la Flore éternelle"] = {
177973,
},
["Fief - Attaque - Bruit d’introduction - Gronn (Boss des Briseurs)"] = {
177974,
},
["Visuel de relique sortilège"] = {
177977,
},
["Fel Rune"] = {
177978,
},
["Fief - Attaque - Bruit d’introduction - Ver putride"] = {
177979,
},
["Arrêt de taxi 04, A’shran"] = {
177980,
},
["Nagrand 6.0:JP3 - Lancer la quête - Des nouvelles pour Nixxie (Alliance)"] = {
177981,
},
["Whirlwind Prototype"] = {
177982,
178962,
178979,
178980,
179086,
188933,
},
["Vault Door Knockback E"] = {
177984,
},
["Fief - Attaque - Bruit d’introduction - Génésaure (Boss primordiaux)"] = {
177985,
},
["Electricité de la porte du caveau"] = {
177987,
},
["Fief - Attaque - Bruit d’introduction - Loup (Boss de la Horde de Fer)"] = {
177988,
},
["Crédit de mort - Nagrand 6.0:JP3 - Le précipice Brisé - Le bien le plus précieux de Brokyo"] = {
177989,
},
["Forcer le groupe à démarrer une conversation"] = {
177995,
},
["Arrêt de taxi 03, A’shran"] = {
177997,
},
["Arrêt de taxi 02, A’shran"] = {
177998,
},
["Arrêt de taxi 01, A’shran"] = {
177999,
},
["Arrêt de taxi 00, A’shran"] = {
178000,
},
["Arrêt de taxi 05, A’shran"] = {
178001,
},
["Arrêt de taxi 06, A’shran"] = {
178002,
},
["Entrepôt Boss 1 Conversation 01"] = {
178004,
},
["Entrepôt Boss 1 Conversation 02"] = {
178005,
},
["Lava Burst Prototype"] = {
178009,
},
["Lightning Bolt Prototype"] = {
178010,
},
["Fief - Attaque - Bruit d’introduction - Habitant terrifié, Horde"] = {
178014,
},
["Forcer Invocation d’un Tranchecroc"] = {
178016,
},
["Invocation d’un Tranchecroc"] = {
178017,
},
["Lightning Shock"] = {
178018,
},
["Évènement : Collecter du minerai surpuissant"] = {
178019,
},
["Evènement : Esprits ressuscités"] = {
178020,
},
["Evènement : Puits de feu des Ogres"] = {
178021,
},
["Evènement : Course en stade"] = {
178022,
},
["Sans-Yeux"] = {
178027,
},
["Souvenir D : voir Azshara"] = {
178029,
},
["Kill Credit [INTERNAL ONLY]"] = {
178041,
},
["Play Conversation"] = {
178049,
332225,
341653,
341654,
341655,
342178,
342450,
342451,
342452,
342515,
343631,
343735,
343736,
343921,
344681,
345166,
345173,
345751,
352734,
353141,
353285,
353939,
353940,
356905,
356907,
356961,
358851,
},
["Jet d’ancre"] = {
178065,
178067,
178068,
271979,
},
["Random Infection [DNT]"] = {
178066,
},
["Téléportation vers la grotte des esclaves"] = {
178078,
},
["Invocation d’Athissa"] = {
178079,
},
["Traction en chaîne"] = {
178081,
},
["Ashran Zone Location 02"] = {
178084,
},
["Ashran Zone Location 00"] = {
178085,
},
["Ashran Zone Location 03"] = {
178086,
},
["Ashran Zone Location 04"] = {
178087,
},
["Ashran Zone Location 05"] = {
178088,
},
["Ashran Zone Location 06"] = {
178089,
},
["Lancer le mode Défi"] = {
178092,
},
["Pacifier en chaîne"] = {
178096,
},
["Invocation du Naga A"] = {
178097,
},
["Invocation du Naga B"] = {
178098,
},
["Invocation du Naga C"] = {
178099,
},
["Tuer des Nagas"] = {
178105,
},
["Let Sleeping Giants Lie: Summon Sleepy Dhow - Failure"] = {
178106,
},
["Let Sleeping Giants Lie: Sleepy Dhow's Guardian Aura - Failure"] = {
178108,
},
["Stat Negation Aura - Sub 10 - Strength/Intellect"] = {
178112,
},
["Stat Negation Aura - Sub 10 - Agility/Intellect"] = {
178113,
},
["Mascotte de Calefouette : Invocation d’Okuna Longue-Défense"] = {
178117,
},
["Apprentissage accéléré"] = {
178119,
},
["Cavale"] = {
178120,
178124,
178126,
178128,
},
["Puissance accumulée"] = {
178122,
287071,
375796,
},
["Le chef, c’est Bedaine-de-Baleine : invocation d’un pirate des Fiers-à-flot"] = {
178127,
},
["Le chef, c’est Bedaine-de-Baleine : invocation d’un soldat de marine de Kul Tiras"] = {
178133,
178137,
},
["Quest Complete - Tracking Quest - See Closed Chest - Horde - Garrison Attack"] = {
178136,
},
["Aggro du loup"] = {
178138,
},
["Le chef, c’est Bedaine-de-Baleine : invocation d’un harponneur vrykul"] = {
178141,
},
["Dummy Aura - See Closed Heart of Gorgorek (Garrison Attack)"] = {
178142,
},
["Cancel Dummy Aura - See Closed Heart of Gorgorek"] = {
178143,
},
["Le chef, c’est Bedaine-de-Baleine : invocation d’un frappeur zandalari"] = {
178145,
},
["Trigger Multi Spells - Accept Quest - The Stolen Heart"] = {
178146,
},
["Le chef, c’est Bedaine-de-Baleine : invocation d’un missilier de Gentepression"] = {
178148,
},
["Abandon Quest Cleanup"] = {
178151,
178483,
178572,
179826,
},
["Rally To Party"] = {
178158,
178159,
},
["Botani Mutagen Cosmetic Channel"] = {
178171,
178172,
},
["Illusion : Papillons"] = {
178174,
},
["Festin de crabe"] = {
178181,
},
["Summon Shredder"] = {
178184,
},
["Gain d’expérience"] = {
178188,
223985,
227183,
227184,
227186,
227187,
227188,
227189,
227190,
227191,
227192,
227193,
227194,
227195,
227196,
227197,
227198,
227199,
227200,
286218,
287057,
1217705,
1303631,
},
["Le Cœur creux de la montagne"] = {
178191,
},
["Bulbe explosif"] = {
178192,
},
["Réduction de dégâts de Tectus moyenne"] = {
178193,
},
["Réduction de dégâts de Tectus de granule"] = {
178194,
},
["Créer une livraison (armurerie)"] = {
178195,
178196,
},
["Reset Morale [DNT]"] = {
178199,
},
["Ghost-Talon Owl Cosmetics"] = {
178200,
},
["Check Skettis Ruins Still Active [DNT]"] = {
178203,
},
["Tambours de fureur"] = {
178207,
178208,
},
["Plastron de Fer"] = {
178209,
178217,
178225,
178227,
},
["Jambes de fer"] = {
178210,
178218,
178221,
178228,
},
["Gants de Fer"] = {
178211,
178219,
178222,
178229,
},
["Casque de Fer"] = {
178212,
178216,
178224,
178226,
},
["Epaulières de Fer"] = {
178213,
178220,
178223,
178230,
},
["Smart Alpha Fade Out (3 sec)"] = {
178233,
},
["Smart Alpha Fade Out"] = {
178234,
178235,
},
["Hache en forgeacier"] = {
178243,
},
["Entrer en Ombreterre"] = {
178244,
},
["Égide en forgeacier"] = {
178245,
},
["Tectus Mote Death [DO NOT LOCALIZE]"] = {
178246,
},
["Tarot ensorcelé"] = {
178248,
},
["Tarot ensorcelé supérieur"] = {
178249,
},
["Mélange spirituel"] = {
178251,
178252,
178253,
178254,
},
["Ruée paniquée"] = {
178256,
},
["Collision de pierre rituelle"] = {
178257,
178258,
},
["Round 1, Fight!: Fight Started Kill Credit"] = {
178259,
},
["Ball and Chain [DNT]"] = {
178263,
},
["Round 1, Fight!: Sternfathom Ride Vehicle Spell"] = {
178267,
},
["Round 1, battez-vous ! : invocation de Calefouette"] = {
178268,
},
["Se lier au Grand Bricoleur Mekkanivelle"] = {
178270,
},
["Round 1, battez-vous ! : sort du siège éjectable de Calefouette"] = {
178272,
},
["Mrgrgrgrgrll !"] = {
178273,
},
["Gul'dan SFX"] = {
178274,
},
["Cosmetic - Cloying Incense"] = {
178275,
},
["Invocation de Parjesh"] = {
178278,
},
["Se lier au redresseur de torts Aldar"] = {
178280,
},
["Sauvez-vous : invocation du véhicule de Farondis"] = {
178283,
},
["Histoire de Farondis"] = {
178284,
},
["Sauvez-vous : téléportation à l’intérieur, au début"] = {
178285,
},
["Se lier au prêtre des ombres Sarvis"] = {
178287,
},
["Sauvez-vous : invocation de sosie"] = {
178288,
},
["Se lier à Courbenclume"] = {
178289,
},
["Marteau d’Yrel"] = {
178290,
},
["Sujet : grande-mère Geyah"] = {
178303,
},
["Sujet : Kal’gor l’Honorable"] = {
178304,
},
["Costume d’orc chanteguerre"] = {
178305,
178306,
178307,
},
["Illusion : Tyrannie glorieuse"] = {
178308,
217454,
},
["Illusion : Victoire primordiale"] = {
178309,
217455,
},
["Activer le portrait d’unité"] = {
178310,
178311,
220669,
},
["Energize Glowy Orbs [DNT]"] = {
178321,
178330,
},
["Energize Glowy Orbs - Trigger [DNT]"] = {
178322,
178331,
},
["Energize Glowy Orbs - Cover [DNT]"] = {
178324,
},
["Cosmetic: Cancel Dummy Aura - See Thrall Static 002"] = {
178325,
},
["Escorte terminée"] = {
178327,
},
["Cosmetic: Cancel Dummy Aura - See Maraad Static 002"] = {
178328,
},
["Play Cho'Gall Scene"] = {
178333,
},
["Sauvetage du marin"] = {
178335,
},
["Cancel Maraad Escort Phase"] = {
178336,
},
["Écrasement de rochers"] = {
178337,
222378,
222397,
222417,
1306192,
},
["Summon Taxi"] = {
178339,
265029,
},
["Disparition d’Haratha"] = {
178340,
},
["Garrison Combat Throttle"] = {
178343,
},
["Maraad Escort Range Check"] = {
178344,
},
["Sauvez-vous : invocation d’Athissa A"] = {
178347,
},
["Sauvez-vous : invocation de Parjesh A"] = {
178348,
},
["Sauvez-vous : invocation d’Athissa B"] = {
178349,
},
["Sauvez-vous : invocation de Parjesh B"] = {
178350,
},
["Sauvez-vous : invocation de Parjesh C"] = {
178356,
},
["Crograal"] = {
178358,
},
["Kronus"] = {
178359,
},
["Capitaine de l’Alliance"] = {
178360,
},
["Capitaine de la Horde"] = {
178361,
},
["Gladiateurs de Fer-de-Lance"] = {
178362,
},
["Gladiateurs de Bouclier-des-Tempêtes"] = {
178363,
},
["Reward"] = {
178365,
178366,
369830,
},
["Intro Event Backup"] = {
178370,
},
["Cannon Launch Cover Spell"] = {
178374,
178375,
178376,
},
["Kor’lok, le roi des Ogres"] = {
178380,
303877,
},
["Pouls"] = {
178384,
260817,
271708,
},
["Téléportation vers la tour de Khadgar"] = {
178386,
},
["Œil de l’archimage"] = {
178387,
205305,
},
["Grab Cage [DNT]"] = {
178388,
},
["Put Cage Down [DNT]"] = {
178391,
},
["Une bien longue promenade : invocation d’Aldryth"] = {
178392,
},
["Tourmenter"] = {
178393,
328593,
},
["Stoke Fire [DNT]"] = {
178396,
},
["What Must Be Done: Collect Remains Item Pickup Kill Credit"] = {
178397,
},
["Bouillon de yack rôti tiède"] = {
178398,
},
["Stoke Fire B [DNT]"] = {
178399,
},
["The Avatar of Terokk: Trigger Despawn Phase"] = {
178401,
},
["The Avatar of Terokk: Bonus Objective Blocker Aura"] = {
178403,
},
["Chute de plumes des Marcheurs du temps"] = {
178404,
},
["Invasion Cooldown"] = {
178438,
},
["Galerie de goren"] = {
178443,
},
["Création d’amélioration d’armure"] = {
178444,
212000,
},
["Création d’amélioration d’arme"] = {
178445,
},
["Destruction de galerie de goren"] = {
178446,
},
["Invocation de rouleur acide-dorsal"] = {
178449,
},
["Announcer Commentary 01"] = {
178455,
},
["Announcer Commentary 02"] = {
178457,
},
["Announcer Commentary Roar 01"] = {
178460,
},
["Rayon psionique"] = {
178461,
},
["Announcer Commentary Roar 02"] = {
178462,
},
["Announcer Commentary Roar 03"] = {
178463,
},
["Announcer Commentary Roar 04"] = {
178464,
},
["Announcer Commentary Death 01"] = {
178465,
},
["Announcer Commentary Death 02"] = {
178466,
},
["Announcer Commentary Death 03"] = {
178467,
},
["Énergie du Néant"] = {
178468,
224153,
224154,
224155,
344349,
},
["Pale Ritual [DNT]"] = {
178469,
},
["Activate Pale Ritual [DNT]"] = {
178470,
},
["Amélioration du sujet"] = {
178473,
},
["Solo Pale Ritual [DNT]"] = {
178474,
},
["Rata des combattants"] = {
178475,
193399,
201514,
201541,
201561,
},
["Sac d’étoile de Fer"] = {
178477,
},
["Tonneau à boire"] = {
178478,
},
["Fermer le portail"] = {
178481,
178482,
186272,
233382,
233383,
236505,
240522,
295931,
},
["Décret de supériorité"] = {
178487,
178488,
},
["Bronze Award"] = {
178490,
},
["Silver Award"] = {
178491,
},
["Gold Award"] = {
178492,
182787,
},
["Encre du lieur de guerre"] = {
178497,
},
["The Future of the Rockpool: Quest Launch Reverse Cast"] = {
178498,
},
["Réanimation de squelette"] = {
178499,
288215,
},
["Socrethar Transform Cosmetic"] = {
178500,
},
["Fight Failed"] = {
178501,
},
["Ping Self on Player Damage"] = {
178502,
},
["Abandon Outside: Instantly Despawn Personal Phase"] = {
178511,
},
["Présence effrayante"] = {
178524,
178525,
},
["Hurlement d’ombre"] = {
178526,
},
["Rune du Vide"] = {
178527,
178528,
434640,
},
["Rune d’annulation"] = {
178529,
},
["Téléportation de rune"] = {
178530,
},
["Alliance Reward"] = {
178531,
},
["Horde Reward"] = {
178533,
},
["Portes de démoniste"] = {
178534,
178535,
},
["Chevaucheurs de loup"] = {
178536,
},
["Les Chevaucheurs"] = {
178537,
},
["Portail de mage"] = {
178538,
178539,
356697,
},
["Prison du roi"] = {
178540,
178546,
178547,
178548,
},
["Participation Award"] = {
178544,
},
["Guide : tir de précision"] = {
178545,
178549,
},
["Emprunter le mortier draeneï"] = {
178550,
},
["Bombe active"] = {
178551,
},
["Mèche longue"] = {
178554,
},
["Bombe volatile"] = {
178557,
271045,
271047,
271048,
271049,
271050,
},
["Détonation volatile"] = {
178558,
310288,
1232606,
1232607,
1232611,
1232623,
1232634,
1243151,
1243351,
},
["Visuel de base de rune d’annulation"] = {
178559,
},
["Finale"] = {
178560,
},
["Dummy Aura - Garrison Intro - On quest \"For the Alliance\""] = {
178563,
},
["Ejection du 5e passager & Dissipation"] = {
178566,
},
["Briseur d’entraves"] = {
178567,
},
["Force Beam [DNT]"] = {
178570,
},
["Shadows Awaken Music"] = {
178571,
},
["Detect Nearby Player"] = {
178573,
},
["Corpse [DNT]"] = {
178574,
},
["Clé des offrandes glissefiel"] = {
178575,
},
["Bombardement de givre"] = {
178579,
178580,
178581,
178585,
},
["Invocation d’armement des Arcanes"] = {
178582,
},
["Primal Fury: Abandon"] = {
178587,
},
["Kill Credit \"For the Alliance\""] = {
178588,
},
["Ignore Combat 15s"] = {
178589,
},
["Retraite arcanique"] = {
178590,
178591,
},
["Ping Self on Player Damage (Not Periodic Damage)"] = {
178592,
},
["Cible de l’assassin"] = {
178593,
},
["Aura affaiblissante"] = {
178594,
178596,
},
["Downsizing the Darktide - Apply Aura \"Summon Haratha\""] = {
178595,
},
["Bombardement de foudre"] = {
178597,
178598,
178599,
178600,
},
["Accorder le haut fait"] = {
178605,
},
["Garrison Follower Invis"] = {
178606,
},
["Frappe assassine"] = {
178610,
178611,
445579,
},
["Throw Chakram [DNT]"] = {
178612,
},
["Twister [DNT]"] = {
178617,
},
["Conjure Sun Orb [DNT]"] = {
178618,
},
["Charged [DNT]"] = {
178619,
},
["Charge [DNT]"] = {
178620,
},
["Beat Low-Born [DNT]"] = {
178635,
},
["Blessé à 35%"] = {
178638,
},
["Blessé à 20%"] = {
178639,
},
["Garrison - Attack - Shadowmoon Spawn in, Pre-"] = {
178645,
},
["Retour à la réalité"] = {
178648,
206872,
296300,
},
["Regroupement"] = {
178649,
},
["Cristal de givre enchanté"] = {
178651,
178652,
},
["Cristal de récupération enchanté"] = {
178653,
},
["Apexis Pylon [DNT]"] = {
178657,
},
["Quest Abandon Cleanup [INTERNAL ONLY]"] = {
178659,
},
["Fiole de rapidité durable"] = {
178660,
},
["V.O. Aura Controller"] = {
178662,
186812,
},
["Déchaînement de Hurlerage"] = {
178663,
},
["Garrison - Attack - Horde Infiltrator"] = {
178668,
},
["Lava Slashes Reverse Cast"] = {
178674,
},
["Garrison - Walla Generator - Town Hall"] = {
178675,
},
["Speed [DNT]"] = {
178681,
},
["Porte une caisse (Orc mâle)"] = {
178683,
},
["Sujet blessé"] = {
178684,
},
["Compteur de musique du destin de Karabor"] = {
178705,
},
["Override Interact Radius - 20 Yards"] = {
178706,
},
["The Scythe of Souls: Quest Accept - Summon Allari the Souleater"] = {
178711,
},
["Reignite the Wards: Bunny Area Trigger"] = {
178712,
},
["Invocation d’un Naga (cachette)"] = {
178714,
},
["Error If Too Many Players"] = {
178715,
},
["Cosmetic - Ball & Chain (Chain Breaking Sound on State Done)"] = {
178744,
},
["Teron'gor Intro"] = {
178749,
178880,
},
["La Faux des âmes : maintien de l’invocation d’Allari la Dévoreuse d’âmes"] = {
178750,
},
["Ames démoniaques : transformation de gemme d’âme"] = {
178752,
},
["Ames démoniaques : projectile d’âme"] = {
178753,
},
["Toxine de saumure"] = {
178755,
181390,
196059,
303439,
},
["Creature - Suicide (Head Explosion)"] = {
178756,
},
["Sauvez-vous : aura de traîne"] = {
178757,
},
["Sauvez-vous : corde A"] = {
178758,
},
["Geysers gangrenés"] = {
179443,
},
["Sauvez-vous : invocation du personnage A"] = {
178759,
},
["Sauvez-vous : corde B"] = {
178760,
},
["Sauvez-vous : invocation du personnage B"] = {
178761,
},
["Ame prise au piège"] = {
178763,
},
["Cosmetic - Goblin Carrying O_Egg_05"] = {
178767,
},
["Téléportation changeante"] = {
178769,
},
["Queen's Reprisal Sailor: Forsaken Food Rides Mak'rana Elder Vehicle"] = {
178774,
},
["Runes de puissance"] = {
178777,
},
["Cancel Spell - Trigger Multi Spell - Garrison Intro (Portal Summons)"] = {
178778,
},
["Voile du royaume des morts"] = {
178780,
178781,
},
["Quest Failed - Finding a foothold"] = {
178783,
},
["Marin du Représailles de la reine : morceaux de viande de la nourriture des Réprouvés"] = {
178785,
},
["Gemme d’âme"] = {
178787,
},
["Dummy Aura - See Second Velen - backup for quest \"Finding a Foothold\""] = {
178788,
},
["Forcecast - Back up velen - Forces spell 160856 on player"] = {
178790,
},
["Règles JcJ activées pour le leurre"] = {
178806,
},
["Spawn - Cosmetic"] = {
178809,
},
["All Due Respect: Abandon Cleanup 1"] = {
178817,
},
["Whirlwind Prototype - Visual Test - 50% - AWK"] = {
178836,
},
["Energize [DNT]"] = {
178844,
202143,
205272,
247143,
347779,
},
["Tracking Quest Cleared - See Greblin Fastfizzle (Broken Precipice)"] = {
178846,
},
["Drov Bonus"] = {
178847,
},
["Drov Bonus Loot"] = {
178848,
},
["Tarlna Bonus"] = {
178849,
},
["Tarlna Bonus Loot"] = {
178850,
},
["Rukhmar Bonus"] = {
178851,
},
["Rukhmar Bonus Loot"] = {
178852,
},
["Tracking Quest Cleared - See Shelly Hamby (Gloomshade Grove)"] = {
178855,
},
["Tracking Quest Cleared - See Thrall"] = {
178859,
},
["Faronaar : Invocation de Kor’vas Roncesang"] = {
178860,
},
["Maiden Abandon Cannon"] = {
178861,
},
["RBG Win Loot Roll"] = {
178867,
},
["Invocation du Naga D"] = {
178884,
},
["Rallumer le feu : protections rallumées."] = {
178889,
},
["Purification d’Acog"] = {
178900,
178905,
},
["Protection du geôlier"] = {
178902,
},
["Bandana stylé"] = {
178906,
},
["Okuna Longtusk: Cosmetic Stealth"] = {
178907,
},
["Un moral de vainqueurs : jet de bouteille d’Ouka Doukacque"] = {
178908,
},
["Spores mutilantes"] = {
178918,
},
["Essaim de cogniteurs amorphes"] = {
178921,
},
["De sombres révélations : invocation de la monture de Stellagosa"] = {
178923,
188358,
},
["Nowhere to Hide (NYI)"] = {
178927,
},
["Sweeping Rush (NYI)"] = {
178928,
},
["Machinations gangrenées : Invocation d’une chasseuse de démons - elfe de sang (F)"] = {
178934,
},
["Réduction du véhicule"] = {
178935,
},
["Tunnels"] = {
178936,
},
["Il y a dix mille ans : jouer la scène - Le conseil de Val’sharah"] = {
178938,
},
["La Faux des âmes : rayon de faux"] = {
178939,
},
["Ames brisées"] = {
178940,
204254,
209651,
209687,
209693,
209788,
219760,
219767,
221461,
226258,
226259,
226263,
226264,
226370,
228533,
228534,
228535,
228536,
228537,
237867,
237868,
237869,
},
["Traction fongique"] = {
178953,
178954,
178955,
178996,
179067,
},
["A des champignons"] = {
178958,
},
["Au secours de Stellagosa : invocation de Stellagosa"] = {
178960,
},
["Consumer l’âme"] = {
178963,
202644,
203794,
204257,
208014,
208015,
210042,
210047,
210049,
210050,
219715,
219729,
219740,
219742,
223474,
228532,
228540,
228542,
228556,
320342,
320343,
328952,
328953,
328959,
328960,
1223423,
1223628,
1238742,
1238743,
1266301,
},
["Invocation d’Idri"] = {
178969,
},
["The Scythe of Souls: Demon Soul 1 Released Dummy"] = {
178973,
},
["Ames démoniaques : ping de gemme d’âme"] = {
178974,
},
["Stylish Bandana Tracker"] = {
178975,
},
["Discussion audible"] = {
178984,
},
["Ride Vehicle [DNT]"] = {
178987,
334956,
354239,
355216,
1256079,
1281986,
},
["Frappe de déluge"] = {
178988,
273394,
},
["Larry Test Summon"] = {
178989,
},
["Larry Test Maintain"] = {
178990,
},
["Larry Test Abandon"] = {
178991,
},
["Portail d’évasion"] = {
178997,
406141,
1244962,
},
["Géant glouton"] = {
178998,
},
["Mastodonte de l’ombre"] = {
178999,
},
["Invocation d’un tonneau de bandanas"] = {
179001,
},
["Protection radieuse"] = {
179005,
179015,
},
["Lance de marée"] = {
179016,
179017,
179020,
179042,
},
["Le destin de Nar’thalas : jouer la scène - Souvenir"] = {
179022,
},
["Poisson-globe"] = {
179023,
179040,
179041,
218504,
218529,
220153,
299329,
299330,
299342,
301809,
},
["Grimrail Depot"] = {
179033,
},
["Bulle de sûreté"] = {
179038,
},
["Fusion mentale"] = {
179052,
231114,
232200,
},
["Marche des Murlocs"] = {
179062,
179063,
179064,
179066,
232451,
232453,
232455,
299362,
299363,
299365,
299366,
},
["Hatecoil Gonna Hate: Cosmetic Knockdown"] = {
179070,
},
["Pile d’armes"] = {
179071,
281937,
},
["Soumission à Oublion"] = {
179073,
},
["Clear Four Winds [DNT]"] = {
179081,
},
["Accueil des jardins Immergés"] = {
179083,
},
["Greeter Area Trigger"] = {
179084,
},
["Charge du serpent"] = {
179089,
},
["Appeler la tempête"] = {
179090,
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
276118,
277630,
381305,
},
["Rune d’empressement"] = {
179092,
179093,
388334,
388335,
},
["Garrison - Construct - Summon"] = {
179106,
},
["Item - LFR T17 Cloth DPS 4P Bonus"] = {
179107,
},
["Item - LFR T17 Cloth DPS 2P Bonus"] = {
179108,
},
["Item - LFR T17 Cloth Healer 2P Bonus"] = {
179110,
},
["Item - LFR T17 Cloth Healer 4P Bonus"] = {
179111,
},
["Onde de lumière"] = {
179112,
179113,
283587,
283590,
283598,
283617,
283619,
284530,
},
["Item - LFR T17 Leather Melee DPS 2P Bonus"] = {
179114,
},
["Item - LFR T17 Leather Melee DPS 4P Bonus"] = {
179115,
},
["Jaillissement d’énergie"] = {
179116,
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
["Item - LFR T17 Leather Caster DPS 2P Bonus"] = {
179117,
},
["Item - LFR T17 Leather Caster DPS 4P Bonus"] = {
179118,
},
["Item - LFR T17 Leather Healer 2P Bonus"] = {
179121,
},
["Item - LFR T17 Leather Healer 4P Bonus"] = {
179122,
},
["Item - LFR T17 Leather Tank 2P Bonus"] = {
179127,
},
["Item - LFR T17 Leather Tank 4P Bonus"] = {
179128,
},
["Réflexes d’expert"] = {
179129,
},
["Item - LFR T17 Mail Agility 2P Bonus"] = {
179130,
},
["Item - LFR T17 Mail Agility 4P Bonus"] = {
179131,
},
["Pointes convergentes"] = {
179132,
},
["Item - LFR T17 Mail Caster 2P Bonus"] = {
179133,
},
["Item - LFR T17 Mail Caster 4P Bonus"] = {
179134,
},
["Orbe électrique"] = {
179135,
179136,
1289165,
1289169,
1289177,
},
["Item - LFR T17 Mail Healer 2P Bonus"] = {
179137,
},
["Item - LFR T17 Mail Healer 4P Bonus"] = {
179138,
},
["Item - LFR T17 Plate Melee 2P Bonus"] = {
179139,
},
["Item - LFR T17 Plate Melee 4P Bonus"] = {
179140,
},
["Force brute"] = {
179141,
},
["Item - LFR T17 Plate Tank 2P Bonus"] = {
179142,
},
["Item - LFR T17 Plate Tank 4P Bonus"] = {
179143,
},
["Mur d’acier"] = {
179144,
203261,
},
["Item - LFR T17 Plate Healer 2P Bonus"] = {
179145,
},
["Item - LFR T17 Plate Healer 4P Bonus"] = {
179146,
},
["Rayon lumineux"] = {
179147,
179171,
},
["Les runes pour les nuls : rune A"] = {
179151,
},
["Les runes pour les nuls : rune B"] = {
179152,
},
["Les runes pour les nuls : rune C"] = {
179153,
},
["Éruption de Feu"] = {
179154,
413060,
},
["Éruption de Givre"] = {
179156,
},
["Tout est dans la présentation : quête terminée - invocation du magistère Garuhod"] = {
179162,
},
["Orbe de la flamme concentrée"] = {
179168,
179175,
},
["Sauts périlleux : quête terminée"] = {
179173,
},
["Tir de baguette"] = {
179174,
179178,
},
["Award Honor - PvP - Battleground - Winner"] = {
179176,
},
["Award Honor - PvP - Battleground - Loser"] = {
179177,
},
["Chapeau perdu"] = {
179179,
},
["Aucun chapeau"] = {
179180,
},
["La Faux des âmes : annulation de l’aura « dans la gemme d’âme »"] = {
179182,
},
["Dans la gemme d’âme"] = {
179183,
},
["The Scythe of Souls: Demon Soul 2 Released Dummy"] = {
179184,
},
["Robe de l’académie de Nar’thalas"] = {
179186,
},
["Chapeau de l’académie de Nar’thalas"] = {
179187,
},
["Baguette de l’académie de Nar’thalas"] = {
179188,
},
["Livre de l’académie de Nar’thalas"] = {
179189,
},
["Déguisement de l’académie de Nar’thalas"] = {
179190,
},
["Interrupteur du siège de Farondis"] = {
179195,
},
["« Nitro carburant » de Sifflepince"] = {
179198,
179201,
},
["Dressing With Class: Quest Complete"] = {
179203,
},
["Pilote 1 détecté"] = {
179208,
},
["Pilote 2 détecté"] = {
179209,
},
["Propulseur gauche"] = {
179210,
},
["Propulseur droit"] = {
179211,
},
["Boss Emote 1"] = {
179212,
},
["Mécabécane avec chauffeur"] = {
179214,
},
["Boss Emote 2"] = {
179216,
},
["Oblitération fantasmatique"] = {
179218,
},
["Gangrebombe fantasmatique"] = {
179219,
181822,
},
["Ominous Portents: All-Seeing Eye's Moonbeam"] = {
179221,
},
["Efflovenn"] = {
179222,
},
["Tourbillon de glaives"] = {
179225,
},
["Spellbar - Powermonger, Pedestrian, Basic"] = {
179231,
},
["Boss Emote 3"] = {
179232,
},
["Boss Emote 4"] = {
179233,
},
["Boss Emote 5"] = {
179234,
},
["Boss Emote 6"] = {
179235,
},
["Boss Emote 7"] = {
179236,
},
["Boss Emote 8"] = {
179237,
},
["Boss Emote 9"] = {
179238,
},
["Boss Emote 10"] = {
179239,
},
["Boss Emote 11"] = {
179240,
},
["Casque de plongée aquatique"] = {
179241,
},
["Spellbar - Rocketeer, Pedestrian, Basic"] = {
179242,
},
["Spellbar - Wanderluster, Pedestrian, Basic"] = {
179243,
},
["Invocation d’un chauffeur"] = {
179244,
179245,
179247,
},
["Spellbar - Powermonger, Tallstrider, Basic"] = {
179246,
},
["Spellbar - Rocketeer, Mount, Basic"] = {
179248,
},
["Marcheur de feu"] = {
179249,
179261,
},
["Spellbar - Wanderluster, Tallstrider, Basic"] = {
179250,
},
["Gros-bras"] = {
179251,
},
["Spellbar - Powermonger, Pedestrian, Advanced"] = {
179253,
},
["Spellbar - Rocketeer, Pedestrian, Advanced"] = {
179254,
},
["Spellbar - Wanderluster, Pedestrian, Advanced"] = {
179255,
},
["Fuséonaute"] = {
179256,
},
["Powerup Visual - Pitstop - Wanderluster Basic"] = {
179270,
},
["Powerup Visual - Pitstop - Wanderluster Advanced"] = {
179271,
},
["Powerup Visual - Pitstop - Wanderluster, Tallstrider Standard"] = {
179272,
},
["Powerup Visual - Pitstop - Wanderluster, Mount Advanced"] = {
179273,
},
["Powerup Visual - Pitstop - Powermonger Standard"] = {
179274,
},
["Powerup Visual - Pitstop - Powermonger Advanced"] = {
179275,
},
["Powerup Visual - Pitstop - Powermonger, Mount Standard"] = {
179276,
},
["Powerup Visual - Pitstop - Powermonger, Mount Advanced"] = {
179277,
},
["Powerup Visual - Pitstop - Rocketeer Standard"] = {
179278,
},
["Powerup Visual - Pitstop - Rocketeer Advanced"] = {
179279,
},
["Powerup Visual - Pitstop - Rocketeer, Mount Standard"] = {
179280,
},
["Powerup Visual - Pitstop - Rocketeer, Mount Advanced"] = {
179281,
},
["Powerup Visual - Pitstop - Tallstrider Standard"] = {
179284,
},
["Event - AO - Score Timer"] = {
179291,
},
["État"] = {
179293,
},
["Foundry Raid - Iron Maidens - LFR Bonus Objective Push Quest Test"] = {
179301,
},
["Foundry Raid - Iron Maidens - LFR Bonus Objective Clear Quest Test"] = {
179302,
},
["Event - AO - Invis to Non-Racers"] = {
179303,
},
["Generic - Scale by spell points"] = {
179306,
},
["Event - AO - Player - Personal Aggro Radius"] = {
179307,
},
["On a Trial - Timer Running (i.e. mobs and powerups enabled)"] = {
179308,
},
["Emetteur de champ holographique draenique"] = {
179311,
},
["Rediriger l’énergie auxiliaire"] = {
179325,
},
["Activation du sous-système de réparation"] = {
179326,
},
["Réparation automatique d’urgence"] = {
179327,
},
["Ciblage laser"] = {
179328,
},
["Charge du laser"] = {
179329,
},
["Tir du laser"] = {
179330,
},
["Emergency Auto-Repair Ping"] = {
179332,
},
["Trident équipé"] = {
179336,
202204,
267797,
},
["Crédit"] = {
179340,
179708,
179722,
179723,
179726,
179728,
179729,
179730,
179736,
179754,
179757,
179759,
179789,
179931,
179932,
179933,
179940,
180027,
180095,
180096,
180097,
228324,
228336,
1214066,
},
["Ceinture d’eau"] = {
179344,
},
["Taxi: H - Garrison to Iron Docks"] = {
179346,
},
["Check Point Invis, Blue-to-End"] = {
179349,
},
["Invocation de traqueurs de cristal"] = {
179351,
179352,
179353,
},
["Formation de cristaux"] = {
179355,
},
["Flammes spirituelles"] = {
179356,
251131,
},
["Fumée spirituelle"] = {
179357,
},
["Vapeur spirituelle"] = {
179358,
},
["Crystal Stalker Aura"] = {
179360,
},
["Forge Effect"] = {
179361,
},
["_JKL Test Mount Suppress Transform"] = {
179363,
},
["Chauffe"] = {
179365,
179366,
183103,
357823,
1234200,
},
["Cage cristalline"] = {
179369,
179372,
179373,
},
["Manger du sabot-fourchu"] = {
179374,
},
["Mise à jour de l’interaction"] = {
179376,
426250,
},
["Contre-Courant"] = {
179381,
179476,
179480,
179481,
182667,
},
["Feeding Time Summon"] = {
179383,
},
["Averse de grêle"] = {
179400,
179411,
179447,
180046,
334195,
334196,
358895,
358896,
384547,
384548,
384550,
386757,
436565,
436566,
436567,
436568,
436569,
436571,
440862,
454670,
1249385,
1316440,
1316441,
1316444,
},
["Invocation d’un œuf explogivre"] = {
179404,
},
["Sabron spectral"] = {
179405,
},
["Désincarné"] = {
179407,
189163,
},
["Viande fraîche"] = {
179408,
179410,
179412,
179532,
215568,
220713,
259568,
316044,
340395,
340403,
465380,
465384,
465389,
1307703,
1307921,
1307924,
},
["Draenic Field Holographic Emitter - Ground Effect"] = {
179414,
},
["Marée déferlante"] = {
179415,
179416,
257861,
257862,
257866,
257868,
261563,
261564,
261565,
},
["Regarder les panneaux indicateurs"] = {
179418,
},
["Boss Emote - Return to the Start Banner"] = {
179419,
},
["Event - AO - Achievement - DMF Starter"] = {
179420,
},
["Event - AO - Achievement - DMF 1 = Under 25"] = {
179421,
},
["Event - AO - Achievement - DMF 1 = Under 20"] = {
179422,
},
["Event - AO - Achievement - DMF 1 = Under 18"] = {
179423,
},
["Event - AO - Achievement - DMF 1 = Under 15"] = {
179424,
},
["Event - AO - Achievement - DMF 1 = Under 14"] = {
179425,
},
["Event - AO - Achievement - DMF 1 = Under 11"] = {
179426,
},
["Fissure grondante"] = {
179428,
179582,
179648,
181937,
},
["_JKL Test Visual"] = {
179430,
},
["Lancer le scénario La légende de Porte-Cendres"] = {
179431,
},
["Completion Cleanup"] = {
179444,
},
["Event - AO - Achievement - DMF 1 = Under 20 Rocketeer"] = {
179451,
},
["Event - AO - Achievement - DMF 1 = Under 18 Rocketeer"] = {
179452,
},
["Event - AO - Achievement - DMF 1 = Under 16 Rocketeer"] = {
179453,
},
["Event - AO - Achievement - DMF 1 = Under 14 Rocketeer"] = {
179454,
},
["Event - AO - Achievement - DMF 1 = Under 12 Rocketeer"] = {
179455,
},
["Event - AO - Achievement - DMF 1 = Under 11 Rocketeer"] = {
179456,
},
["Event - AO - Achievement - DMF 1 = Under 20 Powermonger"] = {
179457,
},
["Event - AO - Achievement - DMF 1 = Under 18 Powermonger"] = {
179458,
},
["Event - AO - Achievement - DMF 1 = Under 16 Powermonger"] = {
179459,
},
["Event - AO - Achievement - DMF 1 = Under 14 Powermonger"] = {
179460,
},
["Event - AO - Achievement - DMF 1 = Under 12 Powermonger"] = {
179461,
},
["Event - AO - Achievement - DMF 1 = Under 11 Powermonger"] = {
179462,
},
["Event - AO - Achievement - DMF 1 = Under 20 Wanderluster"] = {
179463,
},
["Event - AO - Achievement - DMF 1 = Under 18 Wanderluster"] = {
179464,
},
["Event - AO - Achievement - DMF 1 = Under 16 Wanderluster"] = {
179465,
},
["Event - AO - Achievement - DMF 1 = Under 14 Wanderluster"] = {
179466,
},
["Event - AO - Achievement - DMF 1 = Under 12 Wanderluster"] = {
179467,
},
["Event - AO - Achievement - DMF 1 = Under 11 Wanderluster"] = {
179468,
},
["Throw Trident, Cosmetic"] = {
179470,
},
["Portail solaire"] = {
179471,
179486,
},
["Corde de tortue"] = {
179472,
},
["Portal Summon"] = {
179475,
},
["Serre du Vide de l’Étoile noire"] = {
179478,
},
["Portal Summon Impact"] = {
179479,
},
["Doigt de souffrance"] = {
179488,
192497,
192521,
194552,
194554,
},
["Frostburst Egg Area Trigger Setup"] = {
179489,
},
["Faille de mana"] = {
179500,
235903,
235904,
235905,
},
["Sceller la faille"] = {
179501,
179502,
},
["Copy Damage from Yaeger 357 to 368"] = {
179506,
180566,
},
["Ichor de givre"] = {
179507,
},
["Rayon de puissance"] = {
179508,
1213871,
1259985,
1259986,
1259987,
},
["Relais Oméga"] = {
179509,
},
["Alimentation des servos"] = {
179510,
},
["Heurt Oméga"] = {
179511,
},
["Invocation d’un ouvrier des quais de Fer"] = {
179513,
179781,
},
["Feu d’esprit"] = {
179515,
197928,
251129,
},
["Faille de téléportation : rocher flottant"] = {
179516,
},
["Faille de téléportation : ruines telluriques"] = {
179517,
},
["Lancer Porte-Cendres"] = {
179518,
179519,
179521,
179522,
},
["Cour de siège"] = {
179520,
180069,
180153,
180154,
},
["Lancement du scénario Serre du Vide"] = {
179523,
},
["Soutien de serre du Vide"] = {
179526,
},
["Invocation d’un bourdon épine-glaciale"] = {
179528,
},
["Saut de géant"] = {
179533,
283008,
283009,
283014,
298400,
300378,
300379,
},
["Déclencheur de proximité"] = {
179536,
},
["Corruption des eaux"] = {
179538,
259320,
259751,
276166,
298760,
299271,
},
["Récompense de journal"] = {
179541,
179543,
},
["PRINT ALL OUTGOING SPELLS"] = {
179542,
},
["Sceau de Porte-Cendres"] = {
179545,
179564,
},
["Poussière"] = {
179546,
240139,
240140,
240141,
246032,
249989,
363677,
364370,
364371,
383276,
},
["onDash - Surface Me"] = {
179548,
},
["Colère de Porte-Cendres"] = {
179560,
180765,
183649,
183862,
184323,
186945,
},
["Bombe en vérifer"] = {
179561,
179562,
},
["ResueMe 179563"] = {
179563,
},
["Ceinture de sable"] = {
179565,
},
["Taxi: H - Iron Docks to Garrison"] = {
179570,
},
["Dagger - Talk About Iron Siegeworks"] = {
179572,
179765,
},
["Dagger - Talk About Tanaan Gates"] = {
179573,
179764,
},
["Dagger - Talk About Ironfist Harbor"] = {
179574,
179766,
},
["Dagger - Talk About Iron Docks"] = {
179575,
179767,
},
["Filet ensablé"] = {
179576,
},
["Rituel de persifide glissefiel"] = {
179580,
},
["Fissures grondantes"] = {
179583,
179741,
},
["Infusion du templier"] = {
179584,
179586,
179588,
179589,
},
["Start Trial, Marker 1 (purple), Long"] = {
179585,
},
["Invocation de Murlocs"] = {
179587,
235774,
278462,
428088,
},
["Souffle de poussière"] = {
179590,
179591,
},
["Attendre l’état du créateur de démons"] = {
179592,
},
["Event - AO - Achievement - DMF 2 = Under 35"] = {
179593,
},
["Event - AO - Achievement - DMF 2 = Under 32"] = {
179594,
},
["Event - AO - Achievement - DMF 2 = Under 30"] = {
179595,
},
["Event - AO - Achievement - DMF 2 = Under 40"] = {
179596,
},
["Event - AO - Achievement - DMF 2 = Under 28"] = {
179597,
},
["Event - AO - Achievement - DMF 2 = Under 24"] = {
179598,
},
["Event - AO - Achievement - DMF 2 = Under 26"] = {
179599,
},
["Event - AO - Achievement - DMF 2 = Under 35 Wanderluster"] = {
179600,
},
["Event - AO - Achievement - DMF 2 = Under 32 Wanderluster"] = {
179601,
},
["Event - AO - Achievement - DMF 2 = Under 30 Wanderluster"] = {
179602,
},
["Event - AO - Achievement - DMF 2 = Under 40 Wanderluster"] = {
179603,
},
["Event - AO - Achievement - DMF 2 = Under 28 Wanderluster"] = {
179604,
},
["Event - AO - Achievement - DMF 2 = Under 26 Wanderluster"] = {
179605,
},
["Event - AO - Achievement - DMF 2 = Under 35 Rocketeer"] = {
179606,
},
["Event - AO - Achievement - DMF 2 = Under 32 Rocketeer"] = {
179607,
},
["Event - AO - Achievement - DMF 2 = Under 30 Rocketeer"] = {
179608,
},
["Event - AO - Achievement - DMF 2 = Under 40 Rocketeer"] = {
179609,
},
["Event - AO - Achievement - DMF 2 = Under 28 Rocketeer"] = {
179610,
},
["Event - AO - Achievement - DMF 2 = Under 26 Rocketeer"] = {
179611,
},
["Event - AO - Achievement - DMF 2 = Under 35 Powermonger"] = {
179612,
},
["Event - AO - Achievement - DMF 2 = Under 32 Powermonger"] = {
179613,
},
["Event - AO - Achievement - DMF 2 = Under 30 Powermonger"] = {
179614,
},
["Event - AO - Achievement - DMF 2 = Under 40 Powermonger"] = {
179615,
},
["Event - AO - Achievement - DMF 2 = Under 28 Powermonger"] = {
179616,
},
["Event - AO - Achievement - DMF 2 = Under 26 Powermonger"] = {
179617,
},
["Gangrecristaux"] = {
179619,
181653,
188900,
},
["Gangrecristal"] = {
179620,
180619,
180621,
180622,
180623,
184036,
186467,
186537,
229165,
229166,
229171,
229428,
230194,
234853,
},
["Pierre d’amélioration d’héritage"] = {
179621,
},
["Explosions gangrenées"] = {
179622,
179664,
179743,
},
["Explosion gangrenée surpuissante"] = {
179627,
179663,
},
["Points de vie du cuirassé"] = {
179628,
},
["Captain Health"] = {
179647,
},
["Piège de rayons"] = {
179650,
},
["Charge aveugle"] = {
179651,
179653,
389412,
389439,
389441,
391066,
1288933,
1288934,
1288941,
1288944,
},
["Gangrefrappe"] = {
179652,
},
["Recherche de magie"] = {
179654,
179751,
},
["Balle infernale"] = {
179656,
179657,
180041,
},
["Désactive TOUTES les montures"] = {
179665,
},
["Commandes du canon du port"] = {
179666,
},
["Hache gangrenée"] = {
179669,
184929,
196894,
196984,
204723,
223538,
223557,
223575,
223613,
223618,
223619,
},
["Lourdement armé"] = {
179671,
179672,
259188,
},
["Rappel de la hache"] = {
179673,
179674,
179675,
184970,
},
["Effet de la barrière"] = {
179676,
},
["Énergie de la ligne tellurique"] = {
179677,
231950,
},
["Afflux des Arcanes"] = {
179678,
179680,
179685,
},
["Tracking Quest - Ironhold Harbor"] = {
179679,
179904,
},
["Egg Hatch Targeting Cover"] = {
179682,
},
["Effet de la bombe"] = {
179683,
},
["6.2 Tanaan - Launch Daily Max-Level Choice"] = {
179687,
179903,
},
["Event - AO - Test Explode"] = {
179689,
},
["Remplacement d’attaque à mains nues"] = {
179690,
189023,
},
["Commencer l’invasion de Tanaan"] = {
179693,
},
["Œil de Sombroor"] = {
179694,
},
["Souillure"] = {
179709,
187964,
365300,
},
["Pyroclasme souillé"] = {
179714,
179715,
179718,
179719,
},
["Porte des bombes"] = {
179724,
179727,
},
["Infiltration avec Garona"] = {
179738,
},
["Conversation - Council Start"] = {
179739,
179784,
},
["Annuler le planeur"] = {
179740,
399677,
399679,
},
["Blindage en vérifer"] = {
179742,
},
["Force maximum"] = {
179747,
},
["Saut vers la bannière"] = {
179748,
},
["Powerup Visual - Pitstop - Tallstrider Advanced"] = {
179749,
},
["Gangre-immunité : Magie"] = {
179752,
},
["Chaines de Fer"] = {
179753,
},
["Comme le vent"] = {
179768,
355119,
},
["Invasion Prototype Visual"] = {
179769,
179770,
180449,
},
["Jump to Powerup (Get Target) - Fork, Long Wider"] = {
179771,
},
["Craig's Test Area Aura"] = {
179772,
},
["Recevoir la bénédiction"] = {
179773,
179774,
179775,
179776,
243757,
243765,
243770,
247534,
247535,
247536,
252857,
252862,
252864,
252867,
252870,
252874,
370173,
399314,
1280258,
},
["Taxi: A - Garrison to Iron Docks"] = {
179777,
179790,
192029,
192030,
},
["Ensanglante"] = {
179778,
179779,
179780,
},
["Traîneau à bombes"] = {
179786,
},
["Miall Transfer"] = {
179791,
},
["Transfert de Morketh Hurlame"] = {
179797,
},
["Placer l’offrande"] = {
179799,
179800,
325786,
325839,
325842,
},
["Sauter vers un bolide"] = {
179804,
},
["Fil de détente électrifié"] = {
179807,
},
["Salutations initiales de Tirion"] = {
179808,
},
["Prison des Arcanes"] = {
179809,
},
["Invocation d’un jeune dragonnet"] = {
179810,
179816,
180722,
180728,
},
["Les Grotesques"] = {
179811,
179812,
},
["Inverser la destination de l’incantation"] = {
179814,
},
["Sujet : Zéros"] = {
179815,
},
["Transformation de Zéros"] = {
179817,
},
["Rayon de mana focalisé"] = {
179818,
},
["Portail vers le sanctum de l’Espoir de Lumière"] = {
179819,
},
["Aura d’embrasement de mana"] = {
179820,
},
["Sur la piste du meurtre"] = {
179821,
},
["Recharge aveugle"] = {
179823,
},
["Vérification de la statue"] = {
179824,
180517,
},
["Libération de jeunes dragonnets"] = {
179825,
},
["Aide de Draka"] = {
179828,
179829,
179855,
},
["Abyssius"] = {
179831,
180549,
},
["Fragment de colère"] = {
179832,
180639,
},
["Fragment de souffrance"] = {
179833,
180640,
},
["Fragment de désir"] = {
179834,
180641,
},
["Sœur de la tentation"] = {
179835,
180552,
},
["Puspourri"] = {
179836,
180554,
},
["Feu follet d’Hyjal"] = {
179837,
180556,
},
["Microdéfenseur lamesoleil"] = {
179838,
180559,
},
["Chiot du chaos"] = {
179839,
180624,
},
["Serviteur déshérité"] = {
179840,
180519,
},
["M’imi"] = {
179841,
180666,
180667,
180668,
},
["Invocation du cadavre de Normantis"] = {
179842,
},
["Invocation de Normantis en vie"] = {
179843,
},
["Invocation d’un garde"] = {
179845,
230903,
262825,
269454,
},
["Pierre sacrificielle"] = {
179849,
},
["Khadgar vous a eu"] = {
179851,
182266,
182694,
},
["Launch Wander Cloud Variable Dest (Water Surface)"] = {
179854,
},
["Cancel Backup Aura"] = {
179856,
},
["Skull Visual"] = {
179857,
},
["Rallier dame Liadrin"] = {
179859,
},
["Visions erratiques"] = {
179860,
},
["Assemblage rouillé"] = {
179861,
},
["Invocation de jeunes dragonnets"] = {
179862,
},
["Piste scintillante"] = {
179863,
179912,
},
["Corruption de Fielsang"] = {
179867,
},
["Khadgar a eu Garona"] = {
179868,
},
["Regard de Sombrelune"] = {
179869,
},
["Gorefiend Death Mechanic"] = {
179871,
},
["Plume d’arakkoa deux fois maudite"] = {
179872,
},
["Contemplateur de Sombrelune"] = {
179873,
},
["Contemplateur de Sombrelune passif"] = {
179874,
},
["Lâcher le cristal"] = {
179876,
},
["Chevaucher un ravageur"] = {
179877,
},
["Event - AO - Error Message - No tokens"] = {
179878,
},
["Powerup - Area Trigger - Start Arch, No Game Tokens"] = {
179879,
},
["Transformation inverse de jeune dragonnet"] = {
179887,
},
["Commande de la chariotte Cogn’Baff"] = {
179892,
},
["Event - AO - Spectators - Cheer"] = {
179893,
},
["Base d’ombre"] = {
179906,
262863,
},
["Détonateur explosif"] = {
179911,
179921,
182629,
},
["Jet de cristaux"] = {
179915,
179916,
},
["Cosmetic - 2H Melee Attack - With Impact"] = {
179918,
},
["Barrage solaire"] = {
179919,
179920,
179926,
},
["Grande-mère Geyah"] = {
179922,
},
["Kal’gor l’Honorable"] = {
179923,
},
["Bruma Vitepierre"] = {
179925,
},
["Cosmetic - 1H Melee Attack Unarmed (With Blocked Impact)"] = {
179927,
},
["Explosion de collecteur de mana"] = {
179935,
180254,
},
["Frappes délirantes"] = {
179937,
179939,
},
["Charge délirante"] = {
179938,
},
["Panneau des attractions"] = {
179942,
179944,
},
["Injured Soldier - Credit Aura"] = {
179943,
},
["Pansement des blessures"] = {
179945,
189084,
230266,
326969,
330012,
},
["Injured Soldier - Kill Credit"] = {
179946,
},
["Aura d’oppression"] = {
179947,
179949,
179951,
181683,
181718,
184990,
},
["Fiole du cracheur de feu"] = {
179950,
},
["Minizep de course"] = {
179954,
},
["_JKL Area Trigger Charge Test <Effect>"] = {
179955,
},
["_JKL Area Trigger Charge Test"] = {
179956,
},
["Brasier de gangrefeu"] = {
179957,
180848,
180851,
181860,
181869,
181876,
},
["Puissance extraite"] = {
179960,
},
["Cannon Exit Jump"] = {
179965,
},
["Rallier Gryan Roidemantel"] = {
179966,
},
["Armure bien graissée"] = {
179967,
},
["Saisir la bouteille"] = {
179968,
},
["Drapeau à damier"] = {
179969,
},
["Blacksmith Hammer Visual"] = {
179970,
},
["Canon de Sombrelune"] = {
179971,
},
["Darkmoon Cannon Fire Cosmetic"] = {
179972,
},
["Incendier la bannière"] = {
179974,
378156,
},
["Toucher funeste"] = {
179977,
179978,
182170,
185062,
186872,
189434,
},
["Aura de mépris"] = {
179986,
179987,
180789,
180790,
180798,
180946,
180952,
355826,
355827,
1276929,
1276934,
},
["Ombres gloutonnes"] = {
179990,
206922,
222326,
},
["Aura de malveillance"] = {
179991,
179993,
180804,
180806,
180810,
},
["Puits funeste"] = {
179992,
179995,
},
["Marqueurs"] = {
179994,
180103,
},
["Siphon de mana"] = {
179996,
194050,
194617,
1255199,
1255209,
},
["Conversation - Draka Near Bleeding Hollow"] = {
179998,
},
["Sceau de décomposition"] = {
179999,
180000,
184985,
184986,
},
["Retrouver Liadrin pour vous envoler"] = {
180001,
},
["Garona est triste"] = {
180002,
},
["Embellish"] = {
180003,
},
["Assaut du massacreur"] = {
180004,
},
["Conversation - Draka Near Cultists"] = {
180005,
},
["Cosmetic Add Death"] = {
180006,
},
["Coup de poing réverbérant"] = {
180008,
182635,
},
["Garona parle"] = {
180009,
},
["Conversation - Tharguk Shouts Near Cannon"] = {
180010,
},
["Khadgar vous ramène chez vous"] = {
180011,
},
["Anneaux d’ombre"] = {
180012,
},
["Summon Victory Movie"] = {
180013,
},
["Ténèbres écrasantes"] = {
180016,
180017,
181534,
182788,
182797,
185513,
185520,
185522,
185523,
186358,
222043,
229162,
229163,
229164,
250821,
254008,
277548,
430282,
430288,
432633,
1233074,
1247719,
1247720,
1247721,
1279127,
1279130,
1279131,
1279133,
1279136,
1279137,
1279138,
},
["Invocation de Runas"] = {
180019,
180081,
},
["Aura de gardien de Runas"] = {
180020,
},
["Guérison du messager"] = {
180025,
180826,
181989,
181990,
183523,
},
["Lancer le scénario du rivage Brisé"] = {
180028,
},
["Téléportation - Caveau"] = {
180029,
191484,
},
["Sacoche de bombes à fragmentation"] = {
180030,
},
["Destruction de la bannière"] = {
180031,
},
["Souffle de cendres"] = {
180033,
228785,
236561,
1283598,
1283600,
},
["Porte une balle infernale"] = {
180036,
},
["Garde du souverain"] = {
180040,
187355,
},
["Semblance ignoble"] = {
180042,
182533,
189608,
},
["Rencontrer l’Archimage Khadgar à Dalaran"] = {
180043,
},
["Conversation - Mutumba Attracts Player"] = {
180044,
},
["Charger le canon du port"] = {
180045,
},
["Conversation - Mutumba At Hub"] = {
180049,
},
["Summon Mutumba To Run To Hub"] = {
180051,
},
["Cinématique de Dalaran"] = {
180053,
},
["Objectif bonus débloqué"] = {
180056,
},
["Sujet : Garona Miorque"] = {
180057,
},
["Fusion du cristal"] = {
180058,
},
["Tourner l’anneau"] = {
180059,
180060,
180061,
},
["Vérification de l’anneau"] = {
180062,
},
["Disparition des bourdons"] = {
180064,
},
["Rejeton infernal"] = {
180065,
180067,
188002,
188003,
190195,
190196,
190704,
190705,
199393,
199396,
219418,
219419,
219443,
219452,
239528,
239530,
239538,
},
["Invocation du gardien de Runas"] = {
180066,
},
["Runas le Gueux : conversation avec Sénégos"] = {
180074,
},
["Siphon de corruption"] = {
180076,
187448,
187655,
190735,
},
["Tracking Quest - Temple of Sha'naar"] = {
180078,
182393,
},
["Munitions gangrefeu"] = {
180079,
180145,
180147,
180226,
180230,
180236,
180264,
181431,
186016,
},
["Porte un tir de canon"] = {
180084,
},
["Mécagnome"] = {
180091,
},
["Drake Ride Conversation"] = {
180101,
},
["Absorption de mana"] = {
180104,
230218,
},
["Error Message Test"] = {
180105,
},
["Invocation de la cache de Mogor"] = {
180107,
180108,
},
["Invocation de mini Music-o-tron"] = {
180109,
},
["Conversation - Draka Off Bridge"] = {
180110,
},
["Conversation - Draka - Death of Rulkrik"] = {
180111,
},
["Conversation - Draka - Death of Magril"] = {
180112,
},
["Détruire le pylône"] = {
180113,
},
["Invocation d’un gangre-pylône"] = {
180114,
},
["Énergie de l’ombre"] = {
180115,
182909,
186879,
189197,
},
["Énergie explosive"] = {
180116,
186880,
189198,
},
["Énergie souillée"] = {
180117,
186881,
189199,
},
["Conversation - Draka at the Gates"] = {
180118,
},
["Globule Trigger"] = {
180121,
},
["Vague de sang"] = {
180127,
269796,
274040,
274050,
274206,
438620,
438658,
438824,
443275,
443641,
461510,
461512,
461519,
461596,
461880,
461881,
461920,
462268,
1225117,
1225146,
1225156,
1226527,
},
["Edit de condamnation"] = {
180128,
180156,
180160,
180161,
180167,
180686,
182425,
182429,
182459,
185241,
188670,
},
["Faim de vie"] = {
180133,
180146,
180148,
185034,
185038,
},
["Apparition d’un diablotin"] = {
180134,
182922,
212787,
296558,
},
["Renforcer les esprits"] = {
180142,
180192,
180202,
180203,
180204,
180205,
180422,
180886,
180887,
180890,
},
["Vague de gangresang"] = {
180143,
},
["Launch Kill Quest"] = {
180144,
},
["Questlog Cleanup"] = {
180151,
180152,
180196,
},
["Justice distribuée"] = {
180157,
},
["Sort cible Marteau de la justice rebondissant"] = {
180158,
},
["Dard de mini Music-o-tron 1"] = {
180162,
},
["Toucher nuisible"] = {
180164,
180166,
180168,
180684,
185237,
185238,
188176,
},
["Dard de mini Music-o-tron 2"] = {
180165,
},
["Dard de mini Music-o-tron 3"] = {
180169,
},
["Gonflé"] = {
180171,
},
["Runique"] = {
180172,
},
["Ondulation"] = {
180173,
200071,
216251,
463865,
},
["Machinations gangrenées : Invocation d’une chasseuse de démons - elfe de la nuit (F)"] = {
180174,
},
["Machinations gangrenées : Invocation d’un chasseur de démons - elfe de sang (H)"] = {
180175,
},
["Machinations gangrenées : Invocation d’un chasseur de démons - elfe de la nuit (H)"] = {
180176,
},
["Épuiser"] = {
180177,
383412,
},
["Pacte de sang"] = {
180178,
180180,
182230,
182231,
182232,
182233,
182237,
183861,
262213,
445257,
445272,
1288480,
},
["Invasion de la Légion"] = {
180179,
184190,
187092,
216776,
217514,
218273,
218285,
218336,
218337,
227520,
227521,
232186,
233539,
240622,
384604,
384664,
384666,
1240253,
},
["Cœur des flammes"] = {
180182,
},
["Draw Power Trigger"] = {
180186,
},
["Effets hantés"] = {
180188,
},
["Immersion à la mort"] = {
180193,
},
["Taxi: H - From Vol'mar to Iron Front - JMC"] = {
180195,
},
["Cargaison de bombes"] = {
180197,
},
["Déchiqueter l’armure"] = {
180199,
340208,
340474,
377483,
445497,
460106,
468869,
1311692,
1311695,
},
["Armure déchiquetée"] = {
180200,
410167,
},
["Invocation de Sénégos A"] = {
180208,
},
["Invocation de Sénégos B"] = {
180209,
},
["Manchettes de fieleffroi"] = {
180214,
},
["Orbe corrompu volatil"] = {
180221,
182992,
189627,
},
["Canons montés sur des gronns"] = {
180222,
184171,
},
["Déflagration gangrenée volatile"] = {
180223,
},
["Harmonisation gangrenée"] = {
180227,
},
["Jouer Brikabrok"] = {
180228,
},
["Jouer La Complainte des Bien-nés"] = {
180229,
},
["Jouer Chantenuit"] = {
180233,
},
["Jouer Gnomeregan"] = {
180235,
},
["Jouer L'Exodar"] = {
180237,
},
["Jouer Le Fardeau des Worgens"] = {
180239,
},
["Jouer La Voie du moine"] = {
180240,
},
["Jouer La Chanson de Liu Lang"] = {
180241,
},
["Jouer Angélique"] = {
180242,
1296122,
1296123,
},
["Rupture gangrenée"] = {
180243,
184556,
184560,
184564,
186382,
190694,
217459,
217463,
217464,
217466,
217494,
217497,
217499,
241664,
241665,
241666,
241667,
241668,
241669,
241676,
243382,
},
["Jouer Fantôme"] = {
180245,
1296125,
1296126,
},
["Rassemblement de munitions gangrefeu"] = {
180247,
},
["Jouer Jungle"] = {
180249,
},
["Jouer Magie"] = {
180250,
},
["Flammes ronflantes"] = {
180252,
345457,
358749,
393781,
393782,
},
["Jouer Le Temple noir"] = {
180253,
},
["Jouer Invicible"] = {
180255,
},
["Frappe annihilante"] = {
180256,
180260,
183502,
187170,
},
["L’assemblage est mauvais"] = {
180257,
},
["L’assemblage est bon"] = {
180258,
},
["Jouer Effet bœuf"] = {
180259,
},
["Grimoire de hâte"] = {
180265,
},
["Globule d’ombre"] = {
180270,
},
["Vague violette"] = {
180271,
180273,
180274,
180275,
180648,
180649,
180650,
180651,
},
["Pierre de soins surpuissante"] = {
180272,
262031,
262080,
1271699,
},
["Impact de la fusion du cristal"] = {
180276,
},
["Collecte du cristal"] = {
180277,
},
["Invocation d’un gangreloup"] = {
180279,
},
["Invoquer un démon"] = {
180284,
},
["Maintien de l’invocation : gangregarde"] = {
180286,
},
["Maintien de l’invocation : diablotin"] = {
180287,
},
["Maintien de l’invocation : succube"] = {
180288,
},
["Maintien de l’invocation : loup"] = {
180289,
},
["Frappe des cendres"] = {
180290,
193984,
193985,
193986,
193987,
},
["Délivrer Stellagosa : gangrechaîne"] = {
180291,
},
["Agapanthe : conversation"] = {
180292,
},
["Déchiquetage"] = {
180293,
180294,
190277,
279670,
420504,
},
["Graine de camu de Tanaan"] = {
180297,
},
["Invocation d'une perle de Gaiju"] = {
180299,
},
["Tempête infernale"] = {
180300,
180309,
180312,
187592,
187593,
187594,
187595,
249854,
249855,
249856,
249857,
},
["Vague orange"] = {
180301,
180302,
180303,
180304,
180652,
180653,
180654,
180655,
},
["Vague verte"] = {
180305,
180306,
180307,
180308,
180656,
180657,
180658,
180659,
},
["Lancer l’œil d’Anzu"] = {
180310,
},
["Possession démoniaque"] = {
180313,
180314,
190687,
190688,
},
["Téléportation vers l’estomac"] = {
180315,
},
["Téléportation vers la sortie de l’estomac"] = {
180318,
},
["Rugissement de ralliement"] = {
180319,
189535,
},
["Hyldsmeet Proto-Drake No Rider Peridoic"] = {
180320,
},
["Rayon tracteur"] = {
180326,
},
["Jaillissement de feu gangrené"] = {
180328,
180329,
},
["Contrat de sujet : Harrison Jones"] = {
180332,
},
["Invocation de diablotin gangrefeu"] = {
180333,
180334,
180339,
183286,
183287,
184292,
184294,
},
["Summon Khadgar - Free Garona Scene"] = {
180335,
},
["Invocation d’une bête visqueuse"] = {
180337,
180338,
180341,
},
["Invocation de entourloupeur gangrené"] = {
180340,
},
["Perle géante"] = {
180342,
},
["Hold the Orb"] = {
180344,
},
["Fighting Shadow Garona [INTERNAL ONLY]"] = {
180346,
},
["Summon Shadow Garona"] = {
180347,
},
["Shadow Garona Timing Aura"] = {
180348,
},
["Victory Aura [INTERNAL ONLY]"] = {
180349,
},
["Player Detection"] = {
180350,
243546,
247354,
},
["Invocation d’un spectateur"] = {
180352,
},
["Jouer Forgefer"] = {
180357,
},
["Jouer la musique de fief par défaut"] = {
180360,
180694,
},
["Cherche-cœur"] = {
180361,
180372,
180387,
180389,
180410,
180413,
188929,
190555,
382700,
386008,
},
["Supprimer l’aura de Gangrecorruption à l’attraction"] = {
180362,
},
["Jouer Montagnes"] = {
180363,
},
["Invocation d’infernal"] = {
180364,
180365,
181322,
181323,
199215,
199216,
219481,
219560,
219561,
219563,
221402,
221407,
223390,
},
["Frappe fluide"] = {
180368,
180369,
180371,
201024,
204573,
},
["Création d'un tabard de Theramore"] = {
180373,
},
["Lames d’effroi"] = {
180374,
201027,
204087,
219654,
343142,
343143,
343145,
},
["Lames d'effroi"] = {
180376,
204086,
219653,
233404,
},
["Filet tranchant !"] = {
180380,
},
["Lancer puissant"] = {
180384,
180386,
182183,
182194,
182209,
182389,
182390,
366296,
424235,
},
["Réduction des dégâts passive - Gangregarde"] = {
180390,
},
["Orbe gangreflamme"] = {
180391,
},
["Jouer Opéra de Karazhan"] = {
180393,
},
["Malédiction de tourment"] = {
180395,
1258434,
1287484,
},
["Jouer Le Tournoi d’Argent"] = {
180397,
},
["Jouer Dragons-faë"] = {
180398,
},
["Jouer Les Totems de Grisegueule"] = {
180400,
},
["Jouer Les Montagnes du tonnerre"] = {
180401,
},
["Invocation de gardeffroi"] = {
180402,
},
["Jouer Le Manège"] = {
180403,
},
["Invocation de porte-courroux"] = {
180404,
},
["Jouer L’Île de Shalandis"] = {
180405,
},
["Plume de Rukhmar touchée par le soleil"] = {
180420,
},
["Larry Test Polymorph Dreadlord"] = {
180427,
},
["Invasion Pre-Event Large"] = {
180428,
},
["Invasion Pre-Event Medium"] = {
180430,
},
["Invasion Pre-Event Small"] = {
180431,
},
["Apparition d’invasion de la Légion"] = {
180433,
216240,
216241,
220433,
},
["Dissipation de rune"] = {
180434,
},
["Cisaille d’âme"] = {
180435,
467996,
},
["Puits des âmes surpuissant"] = {
180438,
},
["Mémoire sacrée de Rukhmar"] = {
180441,
},
["Piège à filet tranchant inutilisé"] = {
180454,
},
["Piège à filet tranchant"] = {
180455,
180485,
182875,
},
["Résurrection impie"] = {
180457,
226096,
},
["Champion de l’Alliance"] = {
180458,
},
["Blood Globule Spawn"] = {
180459,
},
["Brûler le parchemin"] = {
180462,
},
["Dimensional Anchor Cosmetic"] = {
180465,
},
["Libération des jeunes dragonnets"] = {
180466,
},
["Dancing Flames HD"] = {
180468,
},
["Invocation de représentant"] = {
180471,
180475,
180476,
181560,
181561,
181562,
181613,
},
["Rocher roulant"] = {
180472,
180474,
},
["Invocation d’un infernal"] = {
180478,
185469,
335175,
335235,
335236,
},
["live update test"] = {
180479,
},
["Nexus des âmes"] = {
180491,
},
["Hexagone"] = {
180492,
181127,
181214,
182025,
183983,
197569,
197861,
260979,
261235,
261236,
261287,
261288,
286206,
286207,
},
["Fournaise de la Légion"] = {
180493,
},
["Summon BH Channeler"] = {
180494,
180495,
},
["Invocation d’un mage du Kirin Tor"] = {
180496,
},
["Tracking Quest - Zeth'Gol"] = {
180499,
180501,
},
["Invocation de Stellagosa"] = {
180503,
180542,
180770,
},
["Soulever doucement"] = {
180515,
},
["Summon Hawk (Holder of Giant Eyes)"] = {
180518,
},
["Cosmetic - Emote Eat Crystal - Pet"] = {
180520,
},
["Fontaine de corruption"] = {
180526,
299463,
},
["Création d’un jeune dragonnet"] = {
180527,
},
["Lancer de jeunes dragonnets"] = {
180529,
180530,
},
["Lancer de jeune dragonnet"] = {
180531,
},
["Ombres corrompues"] = {
180533,
180568,
180569,
189748,
},
["Déflagration corrompue"] = {
180534,
},
["Invocation d’Agapanthe"] = {
180535,
},
["Invocation d’un fidèle d’Agapanthe A"] = {
180536,
},
["Invocation d’un fidèle d’Agapanthe B"] = {
180537,
},
["Sommeil du chercheur"] = {
180538,
},
["Transformation en dragon"] = {
180541,
},
["Cache-cache !"] = {
180543,
180544,
},
["Sabrerune mystique"] = {
180545,
},
["Missile gangrené"] = {
180546,
194541,
194557,
},
["Gangreforce"] = {
180547,
},
["Jeune léviathan"] = {
180548,
},
["Stimulant de combat"] = {
180550,
},
["Cosmetic - Infernal - Fall apart/Rebuild - Pet"] = {
180551,
},
["Cosmetic - Entice & Force Love Reaction - Pet"] = {
180553,
},
["Boule puante"] = {
180555,
258979,
258986,
401214,
432156,
},
["Cosmetic - Grow a Tiny Tree - Pet"] = {
180557,
},
["Bénédiction d’Aggramar"] = {
180558,
197102,
197103,
},
["Gangrefoudre de microdéfenseur lamesoleil"] = {
180560,
},
["Copy Damage from Yaeger 357 to 369"] = {
180562,
180567,
},
["Terrie's Awesome Bloodlust Test Spell"] = {
180574,
},
["Cosmetic - Bloody Ghost Aura"] = {
180576,
},
["Météo"] = {
180577,
238513,
238514,
238516,
262869,
346701,
},
["Cosmetic - Blood Spirit"] = {
180579,
},
["Appareil de miniaturisation de garde du corps"] = {
180580,
181639,
181640,
181641,
181642,
181644,
181645,
181646,
},
["Jouer Montagne glaciale"] = {
180581,
},
["Chute de livre"] = {
180582,
180583,
180584,
180585,
180586,
180587,
180588,
},
["Porte un livre éducatif"] = {
180589,
},
["Sleeping Sleep - Battle Pet"] = {
180590,
},
["Freeze (no visual) - AWK"] = {
180591,
},
["Adored - Pet"] = {
180594,
},
["Terrie's Awesome Time Warp Test Spell"] = {
180597,
},
["Terrie's Awesome Heroism Test Spell"] = {
180598,
},
["Push Week 2 Quests"] = {
180599,
},
["Rempart du tyran"] = {
180600,
180602,
181692,
},
["Spirit Count <NNF>"] = {
180601,
},
["Sol dépouillé"] = {
180604,
},
["Martelet de la despote"] = {
180608,
189489,
189493,
229037,
229038,
229039,
},
["Frappe de mort récente"] = {
180612,
},
["_JKL Hat on a cat test"] = {
180615,
},
["Jouer Orgrimmar"] = {
180616,
},
["Gangrecristal inactif"] = {
180625,
180626,
180627,
},
["Cache de gangrecristal"] = {
180630,
180631,
180632,
},
["Ligne ennemie brisée"] = {
180634,
},
["Enrage - Battle Pet"] = {
180643,
},
["Poing serré"] = {
180644,
},
["Sac du transpondeur"] = {
180645,
224454,
},
["Murmures de souffrance"] = {
180646,
},
["Rassemblement des ténèbres"] = {
180660,
180661,
180678,
182273,
1255749,
1255750,
1261253,
},
["Forme d’esprit"] = {
180665,
180822,
349869,
352446,
352749,
353232,
355708,
355789,
360799,
360907,
},
["Invocation de l’esprit de Renaud"] = {
180673,
},
["Regard gardien"] = {
180675,
183198,
294537,
},
["Push Week 3 Quests"] = {
180679,
},
["Écailles chargées"] = {
180681,
},
["Jouer Marche guerrière"] = {
180682,
},
["Jouer Les Pitons-du-Tonnerre"] = {
180683,
},
["Jouer Plaines de Mulgore"] = {
180685,
},
["Jouer Fossoyeuse"] = {
180687,
},
["Jouer Vaudou à Zul’Gurub"] = {
180689,
},
["Jouer Les Zandalari"] = {
180691,
},
["Jouer Lune-d’Argent"] = {
180692,
},
["Jouer Au Secours du chef de guerre"] = {
180693,
},
["Esprit tourmenteur"] = {
180695,
},
["Points de vie du boss"] = {
180696,
},
["Jeremy's Nova"] = {
180697,
},
["Déverrouille « Légendes d’Azeroth »"] = {
180698,
},
["Interaction avec le jeune dragonnet"] = {
180700,
},
["Broken Shore Screen Effects"] = {
180701,
},
["Modifier les techniques d’un sujet"] = {
180702,
},
["Modifier les profils d’un sujet"] = {
180703,
},
["Rush Order Visual"] = {
180704,
},
["Portail de la Légion détruit"] = {
180705,
},
["Déverrouille « La Légion ardente »"] = {
180706,
},
["Fléau de la Légion"] = {
180707,
180782,
},
["Intro Conversation 1"] = {
180708,
},
["Dalaran invisible"] = {
180710,
},
["Jukebox Visual"] = {
180711,
},
["Jukebox Player Visual"] = {
180714,
},
["Gangrecorruption"] = {
180715,
180771,
182042,
182159,
184383,
184396,
184398,
184430,
184817,
184820,
184821,
184823,
184826,
184827,
185856,
188796,
189508,
193979,
227287,
227318,
228658,
230142,
232068,
232872,
236436,
237175,
237176,
237187,
237393,
237846,
237847,
239026,
239461,
240087,
241424,
241429,
416206,
422562,
1214370,
1272258,
},
["Éruption stellaire emmêlée"] = {
180716,
},
["Item - Druid WoD PvP Balance 4P Bonus"] = {
180717,
},
["Fureur céleste"] = {
180719,
},
["Débouchonnage"] = {
180720,
},
["Item - Mage WoD PvP Frost 2P Bonus"] = {
180721,
180723,
},
["Glace glissante"] = {
180724,
180740,
327508,
327509,
327511,
382144,
382148,
382151,
1243751,
1243752,
},
["Vérification de la barre de progression"] = {
180730,
},
["Dynamiser - barre de progression"] = {
180732,
181044,
181050,
},
["Amélioration"] = {
180733,
180734,
180735,
180736,
205786,
223052,
246711,
247249,
247251,
293779,
293780,
295267,
296653,
312458,
345966,
345970,
345971,
356612,
361234,
361235,
370354,
377439,
377647,
377649,
377651,
377652,
385392,
385394,
385395,
385396,
387544,
388386,
391005,
391013,
391015,
397769,
397770,
397771,
401423,
402993,
403239,
403240,
403241,
403279,
403325,
403753,
404501,
404504,
406250,
410840,
410842,
411637,
411641,
411642,
412882,
412894,
412988,
413396,
413397,
417931,
422028,
422034,
422060,
422064,
422065,
422106,
425694,
425695,
425715,
425749,
425752,
430161,
430163,
430165,
430166,
430167,
430169,
430566,
430735,
430736,
430741,
430810,
430858,
431792,
433679,
440567,
441874,
441875,
441876,
441878,
441880,
442451,
443227,
443228,
443229,
443230,
445891,
452016,
459244,
459245,
459255,
459272,
459278,
460277,
464036,
464123,
464228,
464230,
464234,
464236,
470063,
470065,
470066,
470067,
470107,
1221089,
1221090,
1221094,
1221104,
1224384,
1224599,
1224605,
1224640,
1225288,
1225290,
1233514,
1247097,
1247104,
1247116,
1247132,
1247133,
1257670,
1257671,
1257678,
1257679,
1269527,
1269528,
1269529,
1269530,
1269531,
1271356,
1271360,
1271365,
1271368,
1271370,
1280766,
1280767,
1280768,
1280770,
1282785,
1282786,
1297712,
1297713,
1297714,
1297715,
1297716,
1298569,
1306138,
1306139,
1306140,
1306141,
1309287,
1309289,
1309819,
1309821,
1309822,
1310580,
1310581,
1310585,
1310586,
1311021,
},
["Libération de champ statique"] = {
180737,
},
["Item - Mage WoD PvP Frost 4P Bonus"] = {
180741,
},
["Item - Monk WoD PvP Windwalker 2P Bonus"] = {
180743,
},
["Ordres de mission égarés"] = {
180744,
},
["Roulé de calmar salé"] = {
180757,
},
["Anguille marinée"] = {
180758,
},
["Loup de mer aux crevettes"] = {
180759,
},
["Filet de hoki"] = {
180760,
},
["Esturgeon au beurre"] = {
180761,
},
["Sushi de dormeur"] = {
180762,
},
["Trahison"] = {
180763,
457030,
},
["Item - Paladin WoD PvP Holy 4P Bonus"] = {
180766,
},
["Bastion de la foi"] = {
180767,
},
["Stellagosa"] = {
180768,
},
["Larry Test Polymorph High Arakkoa Warrior"] = {
180772,
},
["Invocation du maître de chai Voodani"] = {
180773,
},
["Flammes accablantes"] = {
180776,
},
["Jardin d’Elune"] = {
180786,
},
["Créer une commande - Comptoir"] = {
180787,
180788,
},
["Téléportation au fief"] = {
180791,
188792,
},
["Canalisation de Lumière lunaire"] = {
180792,
},
["Lien de ténèbres"] = {
180796,
246943,
246944,
246945,
},
["Appel d’aile de l’effroi réprouvée"] = {
180797,
185582,
},
["Canalisation de l’Oracle"] = {
180800,
},
["Détruire le factionnaire"] = {
180801,
},
["Baril de feux d’artifice"] = {
180802,
},
["Lumière du salut"] = {
180803,
180807,
180811,
},
["Invocation d’Alexandros Mograine"] = {
180812,
337245,
},
["Éruption d’arcanes"] = {
180816,
216946,
216948,
216960,
216963,
365265,
365350,
365362,
453326,
474333,
474338,
1227543,
1227546,
1227550,
},
["Push Week 1 Quests"] = {
180823,
},
["Spore soporifique"] = {
180824,
180825,
},
["Pointe runique"] = {
180830,
180831,
180832,
},
["Rapport de reconnaissance de fief"] = {
180833,
},
["Échange de bons procédés : conversation"] = {
180835,
},
["Fire Ascendance"] = {
180841,
},
["Ascendance de l’air"] = {
180842,
},
["Ascendance de l’eau"] = {
180843,
},
["Invocation de goren fracacide"] = {
180845,
180879,
},
["Mort de l’aîné : accepter la conversation"] = {
180847,
},
["Horde de boguelins"] = {
180849,
180856,
180858,
180902,
},
["Obtention de Porte-Cendres"] = {
180850,
180903,
181257,
182354,
199827,
225110,
},
["Missive de reconnaissance : Magnarok"] = {
180852,
},
["Assaut des Flammes infernales"] = {
180854,
180934,
181096,
182004,
182044,
183843,
185026,
185592,
185593,
185634,
185643,
185644,
185645,
185646,
185664,
185665,
185671,
185672,
185678,
185679,
185680,
185681,
185682,
185683,
185700,
185701,
185758,
185832,
185885,
185888,
185894,
185895,
185896,
185991,
186002,
},
["Sac de transpondeur chargé"] = {
180860,
},
["Vision de mort"] = {
180861,
180866,
181488,
181517,
182030,
182428,
182433,
184320,
184329,
185458,
187246,
189242,
},
["Flaque gangrenée"] = {
180863,
184067,
184991,
185011,
189106,
244415,
},
["Fringale"] = {
180864,
453604,
},
["Voir Runas sur le mana"] = {
180865,
},
["Plaquage terrestre"] = {
180868,
223963,
394765,
394770,
},
["Rituel d’invocation amplifié"] = {
180873,
},
["Transport du front"] = {
180874,
},
["Étreinte de chaînes"] = {
180880,
},
["Saut de Fer"] = {
180885,
180888,
180889,
},
["Barrage gangrené"] = {
180894,
182705,
192991,
199833,
200728,
200740,
200742,
200744,
200746,
211052,
211053,
222703,
222707,
235458,
241981,
241982,
242747,
258925,
258926,
388070,
400185,
},
["Etat de l’éclaboussure de cuvette de marée"] = {
180895,
},
["Tracking Quest Complete- Aggramar's Vault"] = {
180896,
},
["Apparition de la tête de l’hydre"] = {
180897,
180898,
},
["Tracking Quest Cleared- Aggramar's Vault"] = {
180900,
},
["Remove Shadow of Death Aura"] = {
180901,
},
["Commande urgente : grange"] = {
180905,
},
["Commande urgente : scierie"] = {
180906,
},
["Summon Demon - Quest Razing Your Rivals"] = {
180907,
},
["Énergie déchaînée"] = {
180908,
180909,
181825,
189276,
307818,
381302,
381306,
384406,
397367,
},
["Résurrection de feu follet"] = {
180910,
},
["Summon Demon - Quest Captured Imp"] = {
180911,
},
["Tanaan Wave Event: Summon Reshad"] = {
180912,
},
["Ciel brûlant"] = {
180914,
189062,
193243,
},
["Volonté des nathrezims"] = {
180915,
},
["Vol vers le rivage Brisé"] = {
180919,
183677,
183681,
184177,
193478,
195236,
195237,
197545,
197552,
197554,
197878,
197879,
197881,
197883,
199021,
201568,
202229,
202261,
209441,
209758,
216520,
227213,
227226,
227230,
231695,
232728,
233134,
233518,
233953,
},
["Alexandros Mograine vengé"] = {
180920,
},
["Quatre cavaliers vaincus"] = {
180921,
},
["Alexandros Mograine vaincu"] = {
180922,
180978,
},
["Invocation d’un membre de la Horde"] = {
180923,
181907,
181910,
},
["Invocation d’un membre de l’Alliance"] = {
180924,
181906,
181909,
},
["Invocation d’un paladin"] = {
180925,
181905,
181908,
},
["Détonation corrosive"] = {
180926,
420791,
420795,
420796,
421014,
},
["Réacteurs rochenoires"] = {
180927,
},
["Force Item: Iskar's Tome of Shadows"] = {
180929,
},
["Vide tourbillonnant"] = {
180932,
180937,
1259685,
},
["Réveil du druide"] = {
180935,
},
["Libram de savoir gangrené"] = {
180938,
180941,
241545,
},
["Bombe de Vide"] = {
180939,
180940,
245903,
246026,
247175,
247176,
247180,
247197,
404027,
404033,
404035,
404040,
404042,
404046,
404048,
404059,
404060,
404062,
404167,
1220962,
1248138,
1248219,
},
["Dark Ascension - Abandon Cleanup"] = {
180942,
},
["Dark Ascension: Abandon Cleanup 1"] = {
180943,
},
["Nova de siège"] = {
180944,
180945,
180955,
181094,
187760,
188575,
188576,
188577,
188579,
188580,
189563,
189600,
},
["Fel Meteor (Large)"] = {
180947,
},
["Esprit asservi"] = {
180950,
},
["Sang de Malinoth"] = {
180953,
},
["Tanaan Wave Event: Summon Scene 2"] = {
180957,
},
["Tanaan Wave Event: Scene"] = {
180958,
},
["Soins reçus augmentés"] = {
180959,
},
["Régénération de vie augmentée"] = {
180961,
},
["Hâte augmentée"] = {
180963,
},
["Dégâts critiques augmentés"] = {
180964,
},
["Vitesse de déplacement augmentée"] = {
180965,
},
["Dégâts physiques subis réduits"] = {
180966,
},
["CF réduit"] = {
180967,
},
["Dégâts périodiques augmentés"] = {
180968,
},
["Dégâts des familiers augmentés"] = {
180969,
},
["Puissance augmentée"] = {
180970,
},
["Démon sur l’épaule"] = {
180975,
180985,
181013,
},
["Vol vers le sanctum de l’Espoir de Lumière"] = {
180977,
},
["Chuchoter"] = {
180980,
180981,
216716,
216717,
},
["Retrouvailles"] = {
180982,
248205,
417260,
},
["Table de commandement"] = {
180983,
185718,
187275,
192250,
192254,
192377,
193406,
194904,
203050,
280629,
280630,
},
["Béni par la Lumière"] = {
180984,
245272,
},
["Invocation des chevaliers de sang"] = {
181006,
185876,
186057,
186080,
186252,
},
["Dissipation de la pétrification"] = {
181007,
},
["Sujet : Maxwell Tyrosus"] = {
181009,
},
["Invocation d’Eslaséa"] = {
181010,
},
["Piliers de la Création - introduction"] = {
181011,
},
["Démon sur l’épaule - nettoyage"] = {
181015,
},
["Invocation des pierres de la Création"] = {
181019,
181021,
181022,
181023,
181024,
181025,
181026,
181027,
},
["Invocation de Sharazaan"] = {
181029,
},
["Invocation de Tirion Fordring"] = {
181032,
},
["Ping de Daglop 1"] = {
181035,
},
["Ping de Daglop 2"] = {
181036,
},
["Ping de Daglop 3"] = {
181037,
},
["Ping de Daglop 4"] = {
181038,
},
["Charge Prototype"] = {
181051,
},
["Longe de faille"] = {
181054,
},
["Transfert de ligne tellurique"] = {
181055,
},
["Magie de ligne tellurique"] = {
181056,
},
["Faille de ligne tellurique"] = {
181057,
},
["Entraînement au combat ultime"] = {
181062,
},
["Appel de serviteurs"] = {
181063,
199817,
230945,
274255,
274256,
},
["Cloaked Shadowraider Visual"] = {
181064,
},
["Voir les écumeurs de l’ombre"] = {
181065,
181066,
},
["Siphonnage"] = {
181068,
255110,
255111,
255112,
294129,
294162,
339469,
346490,
392250,
392253,
392254,
399312,
409907,
409908,
416111,
455471,
1231833,
},
["Tanière des Dormeurs"] = {
181069,
},
["Décoction volatile de Reshad"] = {
181070,
181071,
},
["Cœur de chêne"] = {
181072,
},
["Défense des anciens rois"] = {
181074,
},
["Invocation de Koda"] = {
181076,
},
["Drain de la lune de sang"] = {
181077,
},
["Flaque ombreuse"] = {
181079,
181082,
},
["Bassin ardent"] = {
181080,
186559,
},
["Nappe souillée"] = {
181081,
186560,
},
["Pierre runique toute-puissante"] = {
181083,
},
["Bannière de la Horde de Fer ensanglantée"] = {
181084,
},
["Sépulcre"] = {
181086,
},
["Points de vie de la lune de sang"] = {
181087,
},
["Balise de la Légion"] = {
181088,
254757,
},
["Encounter Event"] = {
181089,
},
["Relique arcanique de Cognefort"] = {
181095,
},
["Points de vie du boss de la lune de sang"] = {
181097,
},
["Marque funeste"] = {
181099,
184073,
423583,
423584,
427216,
},
["Tracking Quest - Ruins of Kra'nak"] = {
181101,
181117,
},
["Éruption de marque"] = {
181102,
190477,
},
["Encounter Spawn"] = {
181113,
},
["Impulsion violente guidée"] = {
181114,
185806,
186762,
187052,
},
["Pointe funeste"] = {
181116,
181119,
181122,
189717,
348475,
},
["Cosmetic Fel Storm Missile"] = {
181123,
},
["6.1 - Garrison - Jukebox - Jukebox Build Completion World State Set"] = {
181124,
183082,
},
["Teluur Spawn In Visual"] = {
181130,
},
["Transfert de phase"] = {
181138,
1218142,
1218148,
1220674,
1220679,
1228169,
1235054,
1235101,
1235102,
},
["Gaur Spawn In Visual"] = {
181139,
},
["Puissance de l’arc-en-ciel"] = {
181140,
},
["Invocation de Fairbanks"] = {
181142,
},
["Grappling Hook"] = {
181145,
181168,
181174,
467403,
},
["Piège souillé"] = {
181152,
181153,
239663,
239665,
},
["Éruption de sable"] = {
181157,
258169,
258170,
258171,
258173,
258174,
},
["Sur la piste de la Pierre-des-Marées : conversation citoyen A"] = {
181164,
},
["Sables grondants"] = {
181167,
},
["Gogg'nathog Spawn In Visual"] = {
181169,
},
["Sables instables"] = {
181177,
393043,
},
["Grappling Hook Visual"] = {
181178,
182959,
183002,
324311,
347372,
352420,
404211,
413686,
414439,
441190,
441735,
470171,
1241670,
},
["Fleshsear Spawn In Visual"] = {
181181,
},
["Fleshsear Spawn in Finished"] = {
181182,
},
["Nuage de sable"] = {
181183,
},
["Fel Streak Targeting Periodic Trigger"] = {
181184,
},
["Fel Streak Targeting"] = {
181185,
183420,
},
["Annihilon Spawn In Visual"] = {
181186,
},
["Bear Test"] = {
181187,
},
["Bear Test 2"] = {
181189,
},
["Gangreflammes infernales"] = {
181191,
181192,
},
["La reconquête de Faronaar : explosion de portail de la Légion"] = {
181199,
},
["Scrutateur des ténèbres"] = {
181207,
},
["Résidus nettoyés"] = {
181209,
},
["Corde de grappin"] = {
181211,
},
["Commande urgente : fortin nain"] = {
181215,
},
["Taxi: Lion's Watch to Aktar's Post"] = {
181216,
},
["Commande urgente : usine de guerre"] = {
181217,
},
["Portail vers Azsuna"] = {
181218,
241132,
296901,
},
["Commande urgente : livraison de plantes"] = {
181219,
181220,
},
["Commande urgente : livraison de minerai"] = {
181221,
181222,
},
["Taxi: Vol'mar to Aktar's Post"] = {
181225,
},
["Fracas tonitruant"] = {
181227,
187030,
211083,
284120,
284121,
},
["Commande urgente : laboratoire d’alchimie"] = {
181228,
181229,
181507,
},
["Commande urgente : forge"] = {
181230,
181231,
181520,
},
["Commande urgente : cabinet d’enchanteur"] = {
181232,
181233,
181524,
},
["Commande urgente : pôle d’ingénierie"] = {
181234,
181235,
181525,
},
["Commande urgente : étude de scribe"] = {
181236,
181237,
181519,
},
["Commande urgente : boutique de gemmes"] = {
181238,
181239,
181522,
},
["Commande urgente : tannerie"] = {
181240,
181241,
181518,
},
["Commande urgente : atelier de couture"] = {
181242,
181243,
181521,
},
["Commande urgente : sanctum du Gladiateur"] = {
181244,
},
["Commande urgente : comptoir"] = {
181245,
181246,
},
["Sur la piste de la Pierre-des-Marées : conversation à l’arrivée de Farondis"] = {
181247,
},
["Nar’thalas est tombée : conversation Farondis tourmenté"] = {
181248,
},
["Commande urgente : atelier gnome"] = {
181249,
},
["Commande urgente : atelier gobelin"] = {
181250,
},
["Ordre de fin de mission"] = {
181253,
},
["Diablotimplosion gangrenée"] = {
181255,
229051,
229054,
237716,
},
["Feu follet du tertre"] = {
181258,
181259,
},
["Spirit Aura"] = {
181260,
},
["TARGETING - Has Soul Link Aura"] = {
181262,
},
["Projection de marée"] = {
181265,
181267,
181450,
181452,
},
["Création de pierre du savoir"] = {
181271,
},
["Reshad Spawn"] = {
181272,
181279,
},
["Percy Spawn"] = {
181273,
181278,
},
["Débloquer « Le Courroux du roi-liche »."] = {
181277,
},
["Débloquer « La Fracture »"] = {
181280,
},
["Fureur gangrenée"] = {
181282,
182601,
1235034,
1235048,
1235049,
},
["Faire sauter la porte"] = {
181287,
183148,
},
["Summon Ariok 1"] = {
181289,
},
["Creuset du Néant"] = {
181290,
},
["The Master's Promontory: Falling Catcher Area Trigger"] = {
181291,
},
["Débordement gangrené"] = {
181292,
},
["Débordement gangrené surpuissant"] = {
181293,
},
["Digérer"] = {
181295,
189862,
},
["Runes explosives surpuissantes"] = {
181297,
},
["Mains avides"] = {
181299,
319558,
319567,
319585,
319589,
319639,
333710,
333712,
333713,
333714,
342691,
},
["Mains traînantes"] = {
181300,
},
["Hearthstone Flavor"] = {
181304,
},
["Explosion détonante"] = {
181306,
181324,
256101,
256105,
256128,
},
["Écrasement souillé"] = {
181307,
181345,
},
["Portal On Visual"] = {
181308,
},
["Spirit Form - Targeting Aura"] = {
181309,
},
["Push Week 1 Quests Cover"] = {
181310,
},
["Débloquer « Magie »"] = {
181604,
},
["Au cœur du Néant distordu : renfort téléporté de Kayn Solfurie pour les PJ."] = {
181318,
},
["Weather Test"] = {
181319,
1219653,
1257561,
},
["Weather Test - Effect"] = {
181320,
},
["Force vertueuse"] = {
181328,
181337,
181352,
181911,
},
["Les mondes d’hier : aura de gardien d’Illidan Hurlorage"] = {
181329,
},
["Les mondes d’hier : invocation d’Illidan Hurlorage"] = {
181330,
},
["Invocation de Vieux Huileux"] = {
181332,
181333,
181334,
},
["Summon Ariok 2"] = {
181336,
},
["Invocation d’une corruption dégoulinante"] = {
181342,
},
["En projection astrale"] = {
181343,
},
["Test - Clear Spirit Targeting Aura"] = {
181344,
},
["Canon lance-grappin"] = {
181347,
181349,
181351,
181364,
181369,
181453,
182292,
182293,
182295,
182297,
182298,
182467,
182469,
182470,
182471,
182478,
182487,
182488,
182489,
182490,
182491,
182492,
182546,
182547,
182548,
182549,
182550,
182551,
182648,
182649,
182650,
182651,
182652,
182653,
182941,
182943,
183015,
215225,
215226,
215227,
215228,
232931,
324297,
324298,
347339,
},
["Morsure dévorante"] = {
181348,
},
["BH Ambush!"] = {
181350,
},
["Combo de glaive"] = {
181354,
},
["Poing énergisé"] = {
181355,
},
["Trait massif"] = {
181359,
183376,
},
["Invocation d’embusqué"] = {
181360,
291396,
},
["Réaction volatile"] = {
181365,
181370,
181371,
240884,
252172,
252174,
252185,
},
["Note trouvée"] = {
181373,
},
["Ruines trouvées"] = {
181376,
},
["Sanctuaire trouvé"] = {
181377,
},
["Traquenard instable"] = {
181378,
181379,
181380,
},
["Voile de Kil’jaeden"] = {
181381,
181754,
},
["Lumière révélatrice"] = {
181382,
181387,
181388,
181389,
181707,
181764,
181766,
182506,
182508,
215385,
215386,
433919,
},
["Croc de mana"] = {
181383,
209515,
209516,
},
["Tome trouvé"] = {
181384,
},
["Pincement de jambes"] = {
181386,
},
["Infusion de ligne tellurique"] = {
181392,
},
["Lancer de sel"] = {
181393,
228890,
392946,
392947,
},
["Appel du généralissime"] = {
181395,
},
["Fureur de la Pierre-des-Marées"] = {
181402,
197936,
},
["La tête du serpent : dernière conversation avec Farondis"] = {
181404,
},
["6.1 Pet Battles - Pet Supplies (Traveler's)"] = {
181405,
},
["Essence brunie puissante"] = {
181415,
187489,
},
["Essence de forgeacier puissante"] = {
181416,
187490,
},
["Essence de véracier puissante"] = {
181417,
187491,
},
["Essence de trame-sort puissante"] = {
181418,
187492,
},
["Amplificateur puissant de taladite"] = {
181419,
},
["Cristal d’arme puissant"] = {
181420,
187494,
},
["Tarot ensorcelé puissant"] = {
181421,
187495,
},
["Kit de réglage de lunette de précision"] = {
181422,
},
["Lunettes octogonales d’Orguignard"] = {
181423,
},
["Complainte déroutante"] = {
181426,
},
["A subi des dégâts"] = {
181432,
},
["Extraction de l’âme"] = {
181433,
},
["Gangretempête infernale"] = {
181434,
181557,
181563,
181566,
181567,
181571,
181572,
181961,
},
["Jump to Ground"] = {
181436,
},
["Entaille circulaire"] = {
181437,
181548,
181549,
181550,
181554,
181890,
197002,
208582,
334329,
334614,
334615,
334618,
},
["Surplus de mana"] = {
181438,
181439,
},
["Ariok est là !"] = {
181440,
181441,
},
["Toucher résonnant"] = {
181442,
},
["Tempête lunaire"] = {
181445,
181446,
181448,
181449,
298992,
298993,
1253732,
1253733,
1253734,
},
["Invocation d’un tréant allié"] = {
181447,
},
["Darkmoon Tonk Achievement Spell"] = {
181451,
},
["Trident des âmes"] = {
181454,
},
["Retirer le trident"] = {
181456,
210231,
},
["Disparition de la vision d’Azshara"] = {
181460,
},
["Cavitation"] = {
181461,
189009,
189964,
247415,
247416,
247417,
292079,
292083,
292084,
416154,
416157,
},
["Balayage gangrené"] = {
181462,
181463,
238618,
250701,
250703,
},
["Gémissement ignoble"] = {
181466,
215693,
221117,
221120,
329430,
329862,
455012,
},
["Larmes glacées"] = {
181468,
181469,
},
["Interloquer"] = {
181470,
},
["Kill Credit: Spoke with BH Ghost Chief"] = {
181472,
},
["Malédiction d’âme"] = {
181473,
},
["Noyau exposé"] = {
181477,
181479,
219102,
219104,
269898,
269899,
360409,
360412,
366514,
366556,
366608,
366609,
367224,
1224760,
1246761,
},
["Invocation de Malfurion"] = {
181481,
181853,
185825,
189996,
191653,
202555,
},
["Conversation - Reshad Ruin"] = {
181482,
},
["10 Ring Toss Win Spell"] = {
181484,
},
["Situation critique de Cénarius : conversation"] = {
181485,
},
["Affliction maudite"] = {
181486,
},
["Conversation - Reshad Note"] = {
181487,
187297,
},
["Trigger Convo - Reshad Shrine"] = {
181489,
},
["Au gré de la Pierre-des-Marées : conversation"] = {
181490,
},
["Eye Spawn Spell"] = {
181493,
},
["Bouton du canon lance-grappin"] = {
181497,
},
["Sillage de destruction"] = {
181498,
181499,
183876,
184578,
184617,
184687,
210913,
210916,
234807,
234808,
247419,
247432,
247440,
254201,
},
["Drain d’énergie"] = {
181500,
181502,
181503,
212103,
},
["Graine de destruction"] = {
181501,
181508,
181515,
210879,
210896,
247437,
247438,
},
["Test - Inflict Shadow Damage"] = {
181514,
},
["Assaut furieux"] = {
181516,
},
["Apprendre Pote ogre"] = {
181523,
},
["Sujet : Fen Tao"] = {
181526,
},
["Défier la mort"] = {
181528,
187034,
},
["Apprendre Ornithologue"] = {
181529,
},
["Apprendre Sauvageon"] = {
181530,
},
["Apprendre Afficionado mécano"] = {
181531,
},
["Marée écrasante"] = {
181535,
},
["Rocketeer, Basic Aura"] = {
181537,
},
["Wanderluster, Basic Aura"] = {
181538,
},
["Powermonger, Basic Aura"] = {
181539,
},
["Khadgar Intro Convo"] = {
181544,
187989,
},
["Bouclier du chaos"] = {
181545,
},
["Portail - étape 3"] = {
181546,
224997,
},
["Lâcher prise"] = {
181547,
},
["Enchantement glorieux !"] = {
181551,
},
["Touché par les sha"] = {
181552,
},
["Invocation de l’Impératrice"] = {
181556,
},
["Invocation d’un Gobelin troublé par les spores"] = {
181558,
},
["Regard de Sargeras"] = {
181559,
233457,
258068,
},
["Créer une livraison - Tour des Mages "] = {
181564,
181565,
181677,
},
["Déverrouille « Le Cœur de la Pandarie »"] = {
181570,
},
["Remorquage à l’ancre"] = {
181573,
},
["Débloquer « Le Siège des mondes »"] = {
181575,
},
["Débloquer « Hurlevent »"] = {
181576,
},
["Débloquer « En Haute mer »"] = {
181577,
},
["Débloquer « Forgefer »"] = {
181578,
},
["Débloquer « Montagne glaciale »"] = {
181579,
},
["Débloquer « Chantenuit »"] = {
181580,
},
["Débloquer « Gnomeregan »"] = {
181581,
},
["Cri rugissant"] = {
181582,
},
["Débloquer « Brikabrok »"] = {
181583,
},
["Débloquer « L’Exodar »"] = {
181584,
},
["Débloquer « Le Fardeau des Worgens »"] = {
181585,
},
["Débloquer « Orgrimmar »"] = {
181586,
},
["Débloquer « Marche guerrière »"] = {
181587,
},
["Débloquer « Fossoyeuse »"] = {
181588,
},
["Débloquer « Les Pitons-du-Tonnerre »"] = {
181589,
},
["Débloquer « Plaines de Mulgore »"] = {
181590,
},
["Débloquer « Vaudou à Zul’Gurub »"] = {
181591,
},
["Débloquer « Les Zandalari »"] = {
181592,
},
["Remove Players from Death Phase"] = {
181595,
},
["Débloquer « Lune-d’Argent »"] = {
181596,
},
["Regard de Mannoroth"] = {
181597,
181617,
},
["Débloquer « Au Secours du chef de guerre »"] = {
181598,
},
["Débloquer « La Voie du moine »"] = {
181599,
},
["Débloquer « La Chanson de Liu Lang »"] = {
181600,
},
["Débloquer « Angélique »"] = {
181601,
},
["Débloquer « Fantôme »"] = {
181602,
},
["Débloquer « Montagnes »"] = {
181603,
},
["Débloquer « Le Temple noir »"] = {
181605,
},
["Débloquer « Invincible »"] = {
181607,
},
["Débloquer « Opéra de Karazhan »"] = {
181609,
},
["Débloquer « Le Tournoi d’Argent »"] = {
181611,
},
["Vigueur de la Lumière"] = {
181618,
181619,
181620,
},
["Soigneur légitime"] = {
181621,
181622,
181623,
},
["Transmutation ensorceleuse : Feu en Terre"] = {
181625,
},
["Invocation d’un esprit du sang"] = {
181626,
},
["Transmutation ensorceleuse : Feu en Air"] = {
181627,
},
["Transmutation ensorceleuse : Feu en Eau"] = {
181628,
},
["Transmutation ensorceleuse : Eau en Terre"] = {
181629,
},
["Transmutation ensorceleuse : Eau en Air"] = {
181630,
},
["Transmutation ensorceleuse : Terre en Air"] = {
181631,
},
["Transmutation ensorceleuse : Terre en Feu"] = {
181632,
},
["Transmutation ensorceleuse : Air en Feu"] = {
181633,
},
["Transmutation ensorceleuse : Eau en Feu"] = {
181634,
},
["Transmutation ensorceleuse : Terre en Eau"] = {
181635,
},
["Transmutation ensorceleuse : Air en Eau"] = {
181636,
},
["Transmutation ensorceleuse : Air en Terre"] = {
181637,
},
["Tome des éléments ensorceleurs"] = {
181638,
},
["Transmutation : Sang sauvage"] = {
181643,
},
["Pierre du vent"] = {
181647,
},
["Pierre de la Terre"] = {
181648,
},
["Pierre des eaux"] = {
181649,
},
["Pierre du feu"] = {
181650,
},
["Tome des pierres élémentaires"] = {
181651,
},
["Mission d’exploration"] = {
181652,
},
["Débloquer « La Complainte des Bien-nés »"] = {
181654,
},
["Débloquer « Dragons-faë »"] = {
181655,
},
["Débloquer « Les Totems de Grisegueule »"] = {
181656,
},
["Débloquer « Les Montagnes du tonnerre »"] = {
181657,
},
["Débloquer « Le Manège »"] = {
181658,
},
["Débloquer « L’Île de Shalandis »"] = {
181659,
},
["Illusionary Outcast Spawn"] = {
181660,
},
["Pydarter - Costume Scale"] = {
181661,
},
["Conversation - BH Chief Ghost On Enter"] = {
181664,
},
["Traquenard gangrené"] = {
181670,
181674,
181675,
},
["Visions de Kilrogg"] = {
181672,
181673,
181680,
181681,
181682,
184282,
188440,
189037,
},
["Conversation - Visions of Kilrogg"] = {
181676,
},
["Stage 3 Scene Done"] = {
181678,
},
["Cancel Kilrogg Scene"] = {
181685,
},
["Invocation d’éclaireur"] = {
181686,
183448,
205485,
205487,
248474,
},
["Téléportation d’échelle"] = {
181687,
244451,
},
["Kill Credit and Cleanup - Ally"] = {
181691,
},
["Résidu ardent"] = {
181694,
185686,
191452,
419342,
},
["Résidu de souillure"] = {
181695,
185687,
191451,
},
["Rituel d’éveil"] = {
181703,
181850,
1227477,
1227479,
1227668,
1289683,
1289734,
1295124,
},
["Libération de dragonnet"] = {
181704,
},
["Déguisement de kvaldir"] = {
181705,
193226,
},
["Robustesse sauvage"] = {
181706,
},
["Regard de Helya"] = {
181709,
},
["Event - Ariok To Guard Eye Cave"] = {
181713,
},
["Débloquer le juke-box de fief"] = {
181715,
},
["Cancel Ariok Bodyguard"] = {
181716,
},
["Summon Ariok 4"] = {
181727,
},
["Visée gangrenée"] = {
181735,
181736,
181738,
181792,
181793,
427688,
434404,
438973,
},
["Item - Monk WoD PvP Windwalker 4P Bonus"] = {
181742,
},
["Robustesse de Xuen"] = {
181744,
},
["Coupe de Gul’dan"] = {
181745,
181761,
181763,
},
["Gangredétonation"] = {
181748,
183353,
184537,
193610,
200619,
202473,
211464,
212551,
250169,
1216538,
1290812,
},
["Event - Ariok Sees Ritual Site"] = {
181755,
},
["Sauver le petit sabre-de-nuit"] = {
181756,
},
["Fel Blood Globule Spawn"] = {
181757,
},
["Empreinte démoniaque"] = {
181760,
},
["Larry Test Polymorph - Iskar - Outcast"] = {
181762,
},
["Appareil photo P.R.O.F.I.L."] = {
181765,
286166,
},
["Filtre croquis"] = {
181767,
},
["Iskar Transform FX"] = {
181768,
},
["Senegos Breath FX"] = {
181769,
},
["Conversation - Ariok and Angry Spirits"] = {
181771,
},
["Filtre noir et blanc"] = {
181773,
},
["\"Ghost\" Track Loot"] = {
181774,
},
["Annuler le mode appareil photo"] = {
181775,
257752,
262340,
385092,
1231661,
},
["Angry Spirit Visual"] = {
181776,
},
["Fureur de Porte-Cendres 2"] = {
181777,
},
["Filtre macabre"] = {
181779,
},
["Tanaan Wave Event: Summon Scene 3"] = {
181780,
},
["Tidestone Pool FX"] = {
181782,
},
["Cosmetic - Reshad's Vision"] = {
181784,
},
["Chains of Despair Self Aura A"] = {
181786,
},
["Chains of Despair Self Aura B"] = {
181787,
},
["Lanterne de Helya"] = {
181790,
},
["Transformation - Guerrier digne"] = {
181794,
},
["Retake Faronaar: Lord Perdition's Cosmetic Aura"] = {
181795,
},
["Dernière cinématique d’Azsuna"] = {
181797,
181798,
},
["Force de l’ombre"] = {
181799,
181838,
181839,
181841,
181847,
181849,
182112,
213503,
213506,
261659,
1282201,
1294288,
},
["Réponse"] = {
181800,
307446,
307447,
307448,
307498,
307499,
307500,
307503,
307504,
307505,
},
["Radiance fantasmatique"] = {
181823,
},
["Corruption fantasmatique"] = {
181824,
187990,
},
["Gangreconduit"] = {
181827,
181864,
184452,
185297,
185298,
187998,
188438,
190426,
190429,
190430,
},
["Adam's Hunter's Mark Aura - Double Debug"] = {
181830,
},
["Chaîne d’éclairs gangrenés"] = {
181832,
},
["Se tirer le portrait"] = {
181842,
257754,
262332,
385090,
1226560,
1231358,
},
["Invocation d’un drake aile-d’azur"] = {
181843,
},
["Generic - Aura Blue Tall  (Large)"] = {
181846,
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
["Destruction d’armement"] = {
181858,
181859,
},
["\"Totems of the Grizzlemaw\" Track Loot"] = {
181866,
},
["Dévorer l’énergie"] = {
181868,
186575,
186577,
},
["Illusion : Infusion sacrée"] = {
181870,
},
["_JKL Transform Suppression Test"] = {
181872,
},
["Évasion des ombres"] = {
181873,
},
["Parler à Elalrea"] = {
181877,
},
["Invocation de Nyandra"] = {
181879,
},
["Reshad Leaves"] = {
181882,
},
["Kit d’amélioration pour objectif P.R.O.F.I.L."] = {
181883,
},
["Appareil photo P.R.O.F.I.L. Mod.II"] = {
181884,
},
["Firebomb"] = {
181887,
181888,
},
["Mounted Gronn Cannons - Disabled"] = {
181891,
},
["Barrage de gangrebombes"] = {
181892,
181893,
181894,
},
["Never Use This Aura"] = {
181895,
},
["Sombre inquisition"] = {
181899,
181900,
181901,
181902,
181903,
181904,
},
["General Trigger 1 to DPS Add"] = {
181916,
},
["General Trigger 1 to Healer Add"] = {
181919,
},
["General Trigger 1 to Tank Add"] = {
181920,
},
["Explosion souillée"] = {
181921,
365853,
},
["Phase terrestre"] = {
181923,
},
["Stage 3 Scene"] = {
181926,
},
["Traînée de carburant"] = {
181931,
181932,
182003,
182668,
185283,
},
["Sanctum sacré"] = {
181933,
181944,
},
["Déflagration de scories gangrenées"] = {
181945,
181947,
202590,
},
["Canalisation de drain d’âme"] = {
181946,
},
["Gangretempête infernale surpuissante"] = {
181948,
181951,
181954,
189279,
189280,
189281,
},
["Veille du gardien"] = {
181949,
181950,
347680,
},
["Vents fantasmatiques"] = {
181953,
181956,
181957,
182017,
182082,
182691,
185752,
185757,
187037,
187038,
187041,
},
["Étreinte de Sargeras"] = {
181958,
181960,
},
["Entaille corruptrice"] = {
181962,
},
["Cible de rayon d’âme"] = {
181967,
},
["Sombre regain"] = {
181969,
331605,
331607,
},
["Unité de confinement"] = {
181970,
182151,
},
["Détruire l’ichor"] = {
181971,
181972,
},
["Festin d’âmes"] = {
181973,
182189,
185274,
188663,
188920,
201468,
207693,
207697,
218280,
256577,
259147,
449706,
450752,
1232310,
1237270,
},
["Suppression d’énergie d’âme"] = {
181976,
},
["Tower Destroyed 1"] = {
181978,
},
["Effets visuels finaux du navire"] = {
181979,
},
["Pompe"] = {
181981,
182144,
287800,
310110,
},
["Sombre cadavre"] = {
181982,
},
["Dans l’arène"] = {
181983,
203793,
320153,
340413,
},
["Châtiment durable"] = {
181984,
182034,
182035,
},
["Gardien durable"] = {
181986,
},
["GJC"] = {
181995,
},
["Commencer la quête : de nouvelles marchandises"] = {
181996,
182175,
},
["Orbe instable"] = {
182001,
185248,
185250,
187172,
303118,
303132,
},
["Regard de Mannoroth surpuissant"] = {
182006,
182011,
},
["Bombe incendiaire volatile"] = {
182010,
182523,
182534,
},
["Max Health Increase"] = {
182012,
},
["Jump to Pool"] = {
182013,
},
["Dummy Interact (Kick)"] = {
182014,
},
["Apparition du lecteur de musique portable"] = {
182015,
},
["Eye of Anzu Hidden Movement force canceling aura"] = {
182016,
},
["Nettoyage de Vents fantasmatiques"] = {
182019,
},
["Pompage"] = {
182021,
182139,
287799,
287860,
310107,
},
["Invocation de jarl errant"] = {
182023,
},
["Disparition d’éclaireur"] = {
182029,
},
["Ombres scrutatrices"] = {
182031,
185072,
185092,
189425,
},
["Force Clear Advert"] = {
182036,
},
["Invocation de Sénégos"] = {
182037,
},
["Défenses brisées"] = {
182038,
209574,
209706,
248580,
248625,
266238,
321312,
427360,
},
["Traumatisme"] = {
182039,
350454,
},
["Visée gangrenée surpuissante"] = {
182040,
182076,
182077,
182336,
},
["Destruction des liens"] = {
182046,
193480,
193637,
399658,
},
["Ombres déferlantes"] = {
182049,
182052,
299471,
299485,
},
["Tempête de gangrefeu"] = {
182050,
182053,
},
["Charge de gangrebrasier"] = {
182051,
182997,
184247,
190161,
},
["Boule de scories de gangrefeu"] = {
182056,
},
["Ashbringer - Jailer - Floating Flavor Scene"] = {
182061,
},
["Intro de la phase finale d’Azsuna"] = {
182064,
},
["Heurt en piqué"] = {
182066,
182348,
182362,
182370,
186445,
186449,
187377,
},
["Explosion de télépétoire"] = {
182081,
},
["Force de l’ombre surpuissante"] = {
182084,
182085,
182086,
182088,
185080,
},
["Main de Gul’dan prête !"] = {
182087,
},
["Protection de force de l’ombre"] = {
182090,
},
["Canalisation de Gangrecorruption"] = {
182091,
},
["Nova de corruption"] = {
182092,
187638,
},
["Griffes souillées"] = {
182096,
},
["Chevaucher un dragon"] = {
182097,
182990,
182998,
226786,
},
["Sort de test"] = {
182100,
242495,
263441,
},
["Incantation de Chevaucher un dragon"] = {
182101,
},
["Task 85743"] = {
182102,
182103,
},
["Détruire la lanterne de Helya"] = {
182107,
},
["Passer devant Guarm : retirer le déguisement de kvaldir"] = {
182109,
},
["Entaille de la Légion"] = {
182110,
182136,
182146,
},
["Bénédiction d’Elothir"] = {
182111,
},
["Forces persistantes"] = {
182113,
},
["Gain d’énergie"] = {
182114,
185538,
193245,
197394,
200086,
201444,
223304,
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
["Enigme du véracier"] = {
182116,
},
["Frénésie gangrenée"] = {
182118,
217975,
227913,
237307,
254293,
417641,
},
["Soudure primordiale"] = {
182120,
},
["Artisanat du cuir spirituel"] = {
182121,
},
["Tissage primordial"] = {
182123,
},
["L’esprit de la guerre"] = {
182125,
},
["Cristal de focalisation infectieux"] = {
182126,
},
["Lapidaire primordial"] = {
182127,
},
["Lien temporel"] = {
182129,
419511,
419512,
},
["Rot bilieux"] = {
182132,
182134,
},
["Misérable"] = {
182142,
356032,
356033,
},
["Frappe répugnante"] = {
182145,
442280,
},
["Nuage d’immondices"] = {
182147,
},
["Trait de peste"] = {
182148,
221285,
235255,
277812,
320120,
416747,
1262941,
},
["Traits de peste"] = {
182150,
},
["Griffes gangrenées"] = {
182153,
183678,
184419,
190679,
190680,
213575,
420668,
420669,
432789,
1262015,
},
["Conversation - Eredar and Teron on Enter"] = {
182163,
},
["Scene: Teron Defeated"] = {
182164,
},
["Scene: Teron Defeated - Gorefiend Summon"] = {
182165,
},
["Scene: Teron Defeated - Liadrin Summon"] = {
182166,
},
["Scene: Teron Defeated - Yrel Summon"] = {
182167,
},
["Sang de Mannoroth"] = {
182168,
182171,
420083,
},
["Chakram gangrené"] = {
182173,
182178,
182198,
182200,
182202,
182216,
182244,
184874,
184941,
},
["Monde - pieds nus"] = {
182176,
},
["Vol de bottes"] = {
182177,
},
["Bouclier de Fielsang"] = {
182181,
},
["Pas dimensionnel"] = {
182184,
},
["Fendoir dimensionnel"] = {
182185,
},
["Conversation - Gorefiend Defeated"] = {
182186,
},
["Louveteau gangrené"] = {
182188,
184480,
},
["Cancel Gorefiend Scene"] = {
182190,
},
["Brasier de flammes infernales"] = {
182191,
182192,
},
["Please Recycle!"] = {
182201,
},
["Demon Portal Visual"] = {
182206,
},
["Gangresaut"] = {
182207,
182208,
182210,
183308,
},
["Touché par des lasers"] = {
182211,
},
["Aura de prévention de ralliement"] = {
182213,
},
["Teron se sauve !"] = {
182214,
},
["Test Grid"] = {
182215,
},
["Résidu de gangrebrasier"] = {
182218,
},
["Perturber Grain"] = {
182219,
},
["Portail vers Vol’mar"] = {
182220,
},
["Spawn Gul'dan Visual"] = {
182221,
},
["Scene: Fel Cannon Explodes - Fel Cannon"] = {
182222,
},
["Scene: Fel Cannon Explodes"] = {
182223,
},
["Gul'dan Spire Cosmetic Channel Visual"] = {
182224,
},
["Crochet os-lame"] = {
182226,
},
["Portail vers le guet du Lion"] = {
182228,
},
["Please Recycle"] = {
182229,
},
["Mains imprégnées"] = {
182238,
182239,
182240,
},
["Distribution de la Lumière"] = {
182241,
182242,
182243,
182479,
200294,
},
["Repoussement des Ombres"] = {
182245,
182246,
182247,
},
["Allonge de la Haute lame"] = {
182248,
183306,
},
["Brise-malédiction"] = {
182249,
314502,
},
["Porte-courroux"] = {
182250,
},
["Demander justice (fonctionne à peu près)"] = {
182251,
},
["Activation du portail"] = {
182252,
182253,
182256,
182260,
182261,
253909,
315118,
315119,
344617,
344996,
344997,
344998,
358845,
},
["Tracking Quest - W1 - Start Demon Attack"] = {
182254,
},
["Zap Mannoroth Visual"] = {
182258,
182259,
186648,
},
["P3 Transform"] = {
182263,
182264,
},
["Détection de tricherie par fusée"] = {
182265,
},
["Renvoi de Garona"] = {
182267,
},
["Vider un poisson"] = {
182268,
},
["Quest Abandon Cleanup"] = {
182269,
},
["Scene Cancelled"] = {
182270,
},
["Power Color"] = {
182274,
},
["Sleeping Sleep - Leviathan Hatchling"] = {
182277,
},
["Cosmetic - Drum Stick Hand Visual"] = {
182278,
},
["Power Released On Contact"] = {
182282,
},
["Kill Credit: Destroyed Mortar"] = {
182283,
},
["Murloc des abysses"] = {
182284,
},
["Fracas gangrené"] = {
182285,
188909,
387399,
387402,
387417,
},
["Porter la planche"] = {
182286,
182301,
},
["Morgan Test 5"] = {
182288,
},
["Choc abyssal"] = {
182289,
185764,
206886,
206887,
238648,
238649,
251969,
251971,
314943,
},
["Grosse explosion gangrenée"] = {
182291,
189069,
},
["Fureur de la lame"] = {
182294,
182296,
182505,
182507,
},
["Grappin prêt"] = {
182299,
182300,
182602,
182637,
182638,
182655,
215262,
245477,
347381,
},
["Item - Rogue WoD PvP Combat 4P Bonus"] = {
182303,
},
["Porter le tonneau de peste"] = {
182305,
327657,
},
["Suppression de transformation JcJ coté"] = {
182306,
},
["Contre le vent"] = {
182308,
},
["Balle des flammes infernales"] = {
182309,
183813,
183919,
183920,
183947,
183955,
183957,
229997,
230005,
233881,
233882,
233952,
},
["Dénouer"] = {
182313,
},
["Impulsion vorace"] = {
182314,
182315,
},
["Rituel des ténèbres"] = {
182316,
253240,
306456,
306457,
306458,
308579,
309511,
309537,
309582,
309656,
309657,
322171,
322411,
322414,
455619,
455803,
455808,
1269285,
},
["6.2 - Tanaan Invasion - Boat Scene - Teleport Units"] = {
182317,
},
["Assistance d’Yrel"] = {
182318,
182319,
182320,
},
["Conversation - Yrel Off Bridge"] = {
182321,
},
["Conversation - Yrel Near Bleeding Hollow"] = {
182322,
},
["Blessures fantasmatiques"] = {
182323,
182324,
182325,
},
["Chains of Despair Self Aura C"] = {
182326,
},
["Mrgggrrrll !"] = {
182327,
},
["Tempête localisée"] = {
182333,
182334,
392400,
392917,
392918,
392919,
392920,
392921,
392922,
427404,
427439,
427455,
},
["Présence démoniaque"] = {
182335,
200382,
},
["Morsure infectée"] = {
182338,
195303,
337945,
373581,
},
["Tracking Quest - The Fel Forge"] = {
182339,
182340,
},
["Carapace épineuse"] = {
182341,
182342,
188456,
195103,
195104,
219171,
219174,
297292,
297304,
298909,
298938,
369823,
369826,
457872,
457873,
},
["Piccolo des feux ardents"] = {
182346,
259875,
259892,
},
["Corail perforant"] = {
182347,
},
["Conversation - Yrel - Death of Rulkrik"] = {
182349,
},
["Conversation - Yrel - Death of Magril"] = {
182350,
},
["Conversation - Yrel Near Cultists"] = {
182351,
},
["Conversation - Yrel at the Gates"] = {
182353,
},
["_JKL Test Anim State Kit"] = {
182361,
},
["Area Trigger Dialog"] = {
182363,
182474,
182481,
182501,
},
["Application d’aura : âme piégée"] = {
182364,
},
["Brasier infernal"] = {
182365,
183737,
215311,
391479,
391520,
391544,
391550,
391551,
391552,
391555,
392119,
394415,
394416,
397713,
397718,
405659,
417634,
419330,
419343,
419352,
420866,
420867,
422548,
426994,
426995,
426996,
429557,
429560,
429568,
},
["Puissance téméraire"] = {
182367,
},
["Summon Naielle To Run To Hub"] = {
182368,
},
["Conversation - Naielle Attracts Player"] = {
182371,
},
["Vulnérabilité aux flammes"] = {
182373,
376784,
},
["Conversation - Naielle At Hub"] = {
182374,
},
["Cancel Aura: Trapped Soul"] = {
182376,
},
["Invocation de Crin-de-nuit - 1"] = {
182377,
},
["Invocation d’Oldrin"] = {
182378,
},
["Invocation d’Elalrea"] = {
182379,
},
["Mot d’angoisse"] = {
182384,
},
["Force Cast: Summon"] = {
182385,
},
["Taxi: A - From Lion's Watch to Iron Front - JMC"] = {
182388,
},
["Nathanos quitte l’île"] = {
182411,
},
["Cosmetic - Shadowy Construct Death"] = {
182414,
},
["Training Gear"] = {
182422,
},
["Attack Me Cosmetic"] = {
182424,
},
["Nathanos arrive sur la plage"] = {
182426,
},
["Training Gear Area Trigger"] = {
182432,
},
["Faisceau vers le portail"] = {
182435,
206576,
1271107,
},
["Arganoth Combat Conversation"] = {
182441,
},
["Porté par Valk"] = {
182460,
},
["Flèche pestiférée"] = {
182463,
182465,
182466,
},
["Portail vers le fief"] = {
182464,
},
["Contaminer"] = {
182472,
203401,
},
["Trait d’âme"] = {
182473,
182498,
260698,
260699,
264024,
329322,
357086,
426596,
1239732,
1247403,
1247404,
1294971,
1294972,
1311494,
1314108,
},
["Prise de grappin"] = {
182476,
182484,
222312,
275484,
286593,
309392,
324236,
352430,
404260,
413677,
439625,
441183,
441728,
1239130,
},
["Invocation d’Oldrin (caverne d’Aubelune)"] = {
182482,
},
["Blood Globule Slow"] = {
182500,
},
["PH Elevator Ride Down"] = {
182502,
},
["PH Elevator Ride Up"] = {
182503,
},
["Appel de la Légion"] = {
182510,
182511,
196977,
1237707,
1237710,
1242433,
1249771,
},
["Photo B.O.M.B.E."] = {
182512,
182563,
290843,
},
["Tourment distordu"] = {
182513,
},
["Call of the Highlord (NYI)"] = {
182514,
},
["Déguisement de corvursidé"] = {
182517,
192999,
},
["Flammèche"] = {
182522,
421326,
421456,
421461,
421462,
421467,
427299,
427319,
},
["Ulcère perforé"] = {
182524,
182525,
182528,
183532,
183533,
186847,
186853,
},
["Invocation de dame Liadrin"] = {
182527,
182538,
185877,
186059,
186076,
186141,
186249,
186280,
187343,
222622,
},
["Chaîne cloutée"] = {
182529,
},
["Digest Warning Aura"] = {
182530,
},
["Explosion d’ombre"] = {
182532,
203354,
204030,
204040,
204044,
205171,
207642,
313260,
319373,
440779,
440780,
440793,
440795,
441802,
441811,
444379,
448144,
448145,
1241812,
1242075,
1242076,
1242089,
1263336,
1263348,
1265832,
1282060,
1315579,
1315580,
1315581,
1315582,
},
["Illusions ténébreuses"] = {
182535,
},
["Eau du puits de lune"] = {
182536,
},
["Corruption de Gul’dan"] = {
182537,
},
["Invocation de Vaillessang"] = {
182539,
185878,
186060,
186077,
186250,
},
["Invocation de Hargnessang"] = {
182540,
185879,
186062,
186079,
186251,
},
["Invocation de Kelerun"] = {
182541,
},
["Rayon de corruption de Gul’dan"] = {
182542,
},
["Invocation de Mehlar"] = {
182543,
},
["Blessures souillées"] = {
182544,
182545,
},
["Saut vers la cible actuelle"] = {
182558,
237347,
},
["Appel pathétique"] = {
182561,
},
["Intro Convo"] = {
182564,
},
["Morsure des Arcanes"] = {
182566,
232971,
},
["Appel d'Odyn"] = {
182568,
},
["Nuage tourbillonnant"] = {
182571,
182579,
},
["Barrière élémentaire gangrenée"] = {
182573,
},
["Prison lucide"] = {
182578,
182581,
},
["Meteor Impact"] = {
182580,
},
["Combustion gangrenée"] = {
182582,
182588,
182595,
184630,
184839,
219395,
230333,
233798,
236608,
238985,
},
["Le capitaine Voguenille s’en va"] = {
182584,
},
["Soul Searching: Force Cast - Clone Target"] = {
182586,
},
["Maintien de l’invocation : jarl errant"] = {
182587,
},
["Incinération fixée"] = {
182589,
},
["Traînée de poussière de chevauchée"] = {
182590,
270973,
},
["Signature de contrat"] = {
182592,
182593,
},
["Invocation de traqueur sombre"] = {
182596,
184417,
},
["Invocation de marche-soleil"] = {
182598,
182613,
182614,
182615,
182616,
182617,
182624,
182683,
182684,
182685,
182686,
182687,
182688,
186159,
186161,
186162,
186163,
186177,
186178,
186179,
186180,
},
["S’agenouiller devant Helya"] = {
182599,
},
["Grapple Point Marker"] = {
182605,
182634,
182636,
},
["Area Dummy"] = {
182607,
182610,
},
["Repère de grappin"] = {
182612,
},
["Grave Golem Periodic"] = {
182625,
182626,
},
["Aide cénarienne"] = {
182628,
},
["Kill Credit: Oronok at Hub"] = {
182630,
191457,
},
["Grapple Marker Area Trigger"] = {
182633,
182645,
182646,
182656,
},
["Game Object Despawn Periodic"] = {
182641,
},
["Sombre destin"] = {
182644,
182659,
182664,
353122,
353123,
367932,
},
["Arganoth Death Conversation"] = {
182647,
},
["Manavore"] = {
182657,
229714,
245000,
278326,
338834,
1277738,
1295135,
},
["Visuel d’invocation de navires"] = {
182662,
},
["Aspect d’Ursol"] = {
182665,
},
["Game Object Despawn Effect"] = {
182669,
},
["Inévitable"] = {
182670,
328934,
328935,
328936,
330182,
330217,
337783,
1280658,
},
["Invocation de paladins"] = {
182673,
182674,
184627,
184705,
186152,
186172,
},
["Conversation - Flightmaster Shouts At Player"] = {
182676,
},
["Détruire le cristal"] = {
182678,
},
["Bière étrange"] = {
182681,
},
["Noyau infernal"] = {
182692,
188989,
363744,
363812,
363814,
},
["Feather Cheat Detection"] = {
182695,
},
["Existence d’un ferme-portail"] = {
182696,
},
["Setup Portal Closer Area Trigger"] = {
182697,
},
["Bloquer le portail"] = {
182698,
183102,
},
["Frappe poissonnière"] = {
182701,
},
["Insufflation de mort"] = {
182710,
189736,
189738,
},
["Scene: Gul'dan Steals Cipher"] = {
182715,
},
["Scene: Gul'dan Steals Cipher - Gul'dan"] = {
182716,
},
["Illusion d’Omnibus"] = {
182718,
},
["Atterrissage du grappin"] = {
182719,
218238,
347374,
470173,
1294161,
1295675,
},
["Aspect de Shakama"] = {
182723,
},
["Aspect d’Elune"] = {
182724,
},
["Lancer le grappin"] = {
182725,
184306,
187766,
},
["Coup de bedaine"] = {
182728,
212878,
222239,
385531,
385691,
},
["Canalisation du feu de Gul’dan"] = {
182729,
},
["Corde enroulée"] = {
182730,
226390,
431371,
},
["Invocation de chauves-souris putrides"] = {
182731,
},
["Charge primordiale"] = {
182732,
443448,
},
["Etourdissement primordial"] = {
182733,
},
["Tendre la corde"] = {
182737,
226396,
},
["Scene: Gul'dan After Cyrukh Killed"] = {
182738,
},
["Rancune"] = {
182739,
224005,
226787,
335872,
335873,
354479,
354486,
354510,
354519,
354531,
354532,
354533,
354534,
354626,
354628,
354634,
354636,
354749,
354863,
354864,
354865,
354866,
356974,
356977,
358976,
358977,
358978,
358979,
362096,
364262,
382425,
383852,
384979,
384980,
384981,
},
["Balayage primordial"] = {
182741,
},
["Visuel d’invocation"] = {
182742,
},
["Grappin vers le fortin"] = {
182745,
},
["I am a Coiled Rope"] = {
182746,
},
["Corde vers le sol"] = {
182748,
184301,
},
["Gorebeak Area Trigger"] = {
182750,
},
["Conversation d’arrivée de Tripebec"] = {
182751,
},
["Scene: Oronok Destroys Wall - H"] = {
182752,
},
["Scene: Oronok Destroys Wall - Oronok"] = {
182753,
190936,
190937,
190938,
},
["Escorte de Roark"] = {
182755,
189973,
},
["Éclairer"] = {
182756,
},
["Tell Roark to Despawn"] = {
182757,
},
["Rampant Mandragora Area Trigger"] = {
182761,
},
["Scene: Gul'dan At Finale"] = {
182766,
},
["Scene: Gul'dan At Finale - Gul'dan"] = {
182767,
},
["Fixation ignoble"] = {
182769,
},
["Ping Roark: Docks Flavor"] = {
182771,
},
["Ping Roark: Grapple Flavor"] = {
182772,
},
["Armements lourds"] = {
182773,
},
["Avant-garde de Wrynn"] = {
182775,
},
["Prototype de jugement"] = {
182776,
},
["Dégagement de vapeur"] = {
182777,
},
["Illusions"] = {
182778,
182780,
245050,
},
["Dégager de la vapeur"] = {
182779,
},
["Elune's Kiss Area Trigger"] = {
182781,
},
["Lumière"] = {
182782,
218349,
218358,
234294,
234783,
234929,
237246,
243893,
279610,
299685,
426766,
444346,
444419,
445876,
446053,
446065,
1265531,
1270211,
1284936,
1313973,
},
["Infernal drainé"] = {
182784,
},
["Corde de Roark"] = {
182785,
},
["Ping Roark: Use the Grapple"] = {
182786,
},
["Rugissement primordial"] = {
182789,
305894,
355417,
355418,
397096,
},
["Invocation de victime de Roark"] = {
182790,
},
["Judgement Credit"] = {
182792,
182793,
182796,
},
["Projection d’esprits"] = {
182794,
},
["Mutilation primordiale"] = {
182795,
},
["Téléportation jusqu’à la montagne"] = {
182799,
182800,
},
["Portail du Néant"] = {
182802,
},
["Interrupt Credit"] = {
182803,
182804,
182805,
},
["Sombre essaim"] = {
182809,
204901,
204902,
205355,
214688,
217097,
217098,
219616,
222155,
222157,
224009,
224981,
225131,
225731,
},
["_JKL Test Item In Spell Cast"] = {
182810,
},
["Taste-esprits"] = {
182811,
},
["Vieillissement d’esprit"] = {
182812,
},
["Poison sang-de-pierre"] = {
182815,
},
["RESUE_182816"] = {
182816,
},
["Oakleaf Area Trigger"] = {
182818,
},
["Rayon purificateur de Chênefeuille"] = {
182821,
},
["Transmutation de noyau infernal"] = {
182825,
},
["Tayla's Rescue Trigger"] = {
182827,
},
["Lâcher l’œuf"] = {
182834,
1298273,
1298282,
1306390,
1306391,
1306392,
1312181,
1312195,
1316952,
},
["Vol d’énergie"] = {
182835,
},
["Piqué sang-de-pierre"] = {
182836,
},
["Extraire le mana"] = {
182837,
},
["Geyser sang-de-pierre"] = {
182844,
182847,
},
["Invocation de Brimbil : maintien de l’invocation"] = {
182850,
},
["Invocation de Satyre corrupteur"] = {
182851,
},
["Serviteur Infernal instable"] = {
182852,
},
["Invocation de castor"] = {
182858,
374884,
},
["Kill Credit: Brimbil's Journey"] = {
182859,
},
["Gangressence cristallisée"] = {
182863,
182865,
},
["Sujet : Oronok Cœur-Fendu"] = {
182864,
},
["Ruée du vent"] = {
182869,
},
["Bénédiction du Bosquet"] = {
182870,
},
["Charge sang-de-pierre"] = {
182871,
},
["Lancer l’objectif bonus"] = {
182873,
192414,
220051,
220065,
},
["Fixer le feu funeste"] = {
182879,
},
["Portal Kill Credit"] = {
182881,
},
["Invocation de larves infectes"] = {
182884,
182897,
183086,
183087,
},
["Pichenette"] = {
182885,
},
["Infusion de relique"] = {
182886,
},
["Larve pestiférée"] = {
182893,
},
["Regard des Arcanes"] = {
182894,
},
["Traversée du Vide"] = {
182895,
182896,
241796,
},
["Hantise virulente"] = {
182900,
182901,
182925,
},
["Launch Docks Bonus Objective - Alliance"] = {
182902,
},
["Crachat cauchemardesque"] = {
182906,
},
["Libram de connaissance"] = {
182910,
},
["Explosion néfaste"] = {
182911,
},
["Annihilateur en gangracier"] = {
182912,
},
["Généralissime de la Main d’argent"] = {
182913,
},
["Illusory Cosmetic Effect"] = {
182919,
},
["Chevaucher Vethir"] = {
182921,
209076,
215846,
232855,
},
["Apparition illusoire"] = {
182923,
182927,
184413,
},
["Light Up Alliance Map"] = {
182924,
},
["Garde-bras en tellurium"] = {
182928,
182962,
182970,
},
["Sangle en tellurium"] = {
182929,
182963,
182971,
},
["Espauliers en tellurium"] = {
182930,
182964,
182972,
},
["Grèves en tellurium"] = {
182931,
182965,
191931,
},
["Heaume en tellurium"] = {
182932,
182966,
191929,
},
["Gantelets en tellurium"] = {
182933,
182967,
191930,
},
["Bottes en tellurium"] = {
182934,
182968,
191928,
},
["Cuirasse en tellurium"] = {
182935,
182969,
182973,
},
["Test Glowing Eye"] = {
182936,
},
["Ping d’attaquant"] = {
182937,
},
["7.0 Vignette PH Fake Rares"] = {
182939,
},
["Ping de lapin attaquant"] = {
182940,
},
["Summon Ariok 3"] = {
182942,
},
["Garde-bras en démonium"] = {
182944,
182974,
182982,
235159,
},
["Sangle en démonium"] = {
182945,
182975,
182983,
235160,
},
["Espauliers en démonium"] = {
182946,
182976,
182984,
235161,
},
["Grèves en démonium"] = {
182947,
182977,
182985,
235162,
},
["Heaume en démonium"] = {
182948,
182978,
182986,
235163,
},
["Gantelets en démonium"] = {
182949,
182979,
182987,
235164,
},
["Bottes en démonium"] = {
182950,
182980,
182988,
235165,
},
["Cuirasse en démonium"] = {
182951,
182981,
182989,
235166,
},
["Dures leçons"] = {
182952,
},
["Invocation d’illusion des ombres"] = {
182953,
183011,
183028,
183029,
183030,
183031,
183032,
183033,
183034,
183035,
183036,
183037,
183038,
183039,
183040,
183041,
183043,
183044,
183045,
183046,
183047,
183048,
183049,
183972,
},
["Scission de l’âme"] = {
182954,
189247,
247957,
452436,
},
["_JKL Shadowy Red"] = {
182955,
},
["_JKL Shadowy Blue"] = {
182956,
},
["Trésors de Tornheim"] = {
182957,
},
["Trésors d’Azsuna"] = {
182958,
},
["Discipline stricte"] = {
182960,
},
["Pré-incantation de Chevaucher un dragon"] = {
182961,
},
["Plaques de sabot en tellurium"] = {
182993,
182999,
233044,
},
["Attacker Grapple Area Trigger"] = {
182995,
},
["Gangre-lame"] = {
183016,
183019,
183210,
183226,
183370,
183641,
183643,
187015,
240945,
241197,
},
["Trempage"] = {
183018,
183104,
260498,
265357,
},
["Emprisonnement gangrené"] = {
183020,
226382,
},
["Ejection d’âme"] = {
183022,
183023,
},
["Fouet tranchant"] = {
183025,
},
["Malédiction de fébrilité"] = {
183026,
288104,
},
["Déchaîner la fureur de l’orage"] = {
183042,
},
["Répulsion gangrenée"] = {
183050,
184241,
},
["Scene: Oronok and Allies Inside Refuge"] = {
183053,
},
["Scene: Oronok and Allies Inside Refuge - Oronok"] = {
183055,
},
["Event - Cipher Collected"] = {
183056,
},
["Machine volante gnome"] = {
183057,
},
["Morsure du tonnerre"] = {
183058,
193338,
},
["Griffe en fusion"] = {
183059,
},
["Cancel Stuff At Finale"] = {
183063,
},
["James Shadowy Test"] = {
183071,
},
["Dégâts de tempête"] = {
183072,
},
["Tempest's Call Bunny Area Trigger"] = {
183073,
},
["Tempest Credit"] = {
183084,
},
["Corrupted Priest Spawn Cosmetic"] = {
183085,
},
["Brasier incandescent"] = {
183089,
183090,
185502,
185503,
},
["Arcanum de force"] = {
183098,
183099,
},
["Diablotins turbulents"] = {
183105,
183106,
},
["Les propriétés du tellurium : jouer la scène - Explosion"] = {
183107,
},
["Aile de l’effroi corrompue"] = {
183117,
},
["Ping de véhicule"] = {
183118,
},
["Corruption du Cauchemar"] = {
183119,
208931,
212886,
217427,
224942,
225048,
226451,
},
["Vigueur de l’augure"] = {
183120,
},
["Launch Docks Bonus Objective - Horde"] = {
183121,
},
["Appel démoniaque"] = {
183122,
205145,
205146,
1276947,
},
["Inscrire votre nom"] = {
183124,
183125,
183133,
183134,
191440,
191539,
191544,
},
["Chute de Titan"] = {
183143,
},
["Crachat pestiféré"] = {
183145,
183146,
183151,
183155,
184842,
1259145,
},
["Utiliser la forge"] = {
183149,
},
["Appel de la Harpie"] = {
183150,
},
["Kill Credit and Cleanup - Horde"] = {
183152,
},
["Invocation de restes de Cendral"] = {
183154,
},
["Apparition d’un gangregarde"] = {
183157,
},
["Trait sang-de-pierre"] = {
183160,
188660,
},
["Drain de la Lame-Néant"] = {
183168,
183169,
},
["Huile de la Lame-Néant"] = {
183170,
},
["_JKL Test Possess"] = {
183171,
},
["Ouvrir la bouteille"] = {
183172,
},
["Impulsion d’ombre"] = {
183173,
1231341,
},
["Invocation dee épée dansante"] = {
183179,
},
["Breuvage sang-de-dragon"] = {
183180,
},
["Drinking Precast"] = {
183181,
210005,
215285,
},
["JKL - ABA - Swift Dodge <Passive>"] = {
183182,
},
["JKL - ABA - Swift Dodge <Effect>"] = {
183183,
},
["Tonneau à gauche"] = {
183187,
},
["Tonneau au centre"] = {
183188,
},
["Tonneau à droite"] = {
183189,
},
["Light Up Horde Map"] = {
183190,
},
["Teleport - Quest - Titan Vehicle - Teleport to Start"] = {
183193,
},
["Tracking Quest - Throne of Kil'jaeden"] = {
183200,
183203,
},
["Entaille en cuillère"] = {
183202,
},
["Pacte d’agonie"] = {
183205,
},
["Frappe néfaste"] = {
183209,
},
["Chevauchée de tonneau"] = {
183213,
},
["Heurt de gangrefeu"] = {
183214,
},
["Etat du monde : paramétrage du type d’invasion"] = {
183215,
},
["Invocation de portail de la Légion"] = {
183217,
183340,
},
["Main d’entrave"] = {
183218,
},
["Rejeton de la Légion"] = {
183219,
},
["Explosion vrykule"] = {
183228,
},
["Destruction d’un gangreconduit"] = {
183229,
183230,
183231,
},
["Balayage de l’ombre"] = {
183233,
202650,
202677,
202682,
202694,
257317,
330437,
443837,
1235497,
1235584,
1235585,
1235586,
1265352,
},
["Bave d’ambre"] = {
183234,
183235,
183238,
},
["Caméra des didacticiels"] = {
183236,
183237,
183450,
183451,
},
["Impact du grappin"] = {
183240,
},
["Lumière inspirante"] = {
183242,
183244,
183338,
184769,
},
["Petit libéré"] = {
183245,
},
["Typhon d’Eau-Pâle (cosmétique)"] = {
183247,
},
["Torrent déchaîné"] = {
183249,
226177,
226181,
226195,
226196,
346410,
346411,
346413,
},
["Accros à la menace"] = {
183250,
183253,
},
["Attrait des flammes"] = {
183254,
183591,
190048,
190119,
},
["Consecrate Prototype Effect"] = {
183255,
},
["Scene: Aerial Diagnostic System"] = {
183258,
183259,
},
["S’asseoir sur les genoux"] = {
183260,
183261,
183310,
183311,
183312,
183313,
},
["Inspiration divine"] = {
183262,
432964,
},
["Arme puissante"] = {
183264,
},
["Signal de détresse"] = {
183266,
183267,
470354,
},
["Morsure caustique"] = {
183275,
},
["Scorie de tellurium"] = {
183278,
184181,
184308,
},
["Barre de tellurium"] = {
183279,
},
["Barre de tellurium chauffée"] = {
183280,
},
["Crispin de plaques en tellurium"] = {
183281,
},
["Hurlement féroce"] = {
183282,
286810,
290605,
471287,
473533,
},
["Garde-doigts en tellurium"] = {
183283,
},
["Fouet des ombres"] = {
183288,
243509,
312908,
430717,
},
["Spécialité de Courtemèche"] = {
183289,
183293,
183299,
282359,
282360,
},
["Invocation de Tiza Forgeguerre"] = {
183294,
183295,
},
["Scène du Dieu-Roi"] = {
183296,
183300,
183301,
},
["Invocation du frère Sammuel"] = {
183297,
183298,
},
["Explosion de Courtemèche"] = {
183302,
252166,
282684,
},
["Ferrage"] = {
183315,
},
["Placer le capteur"] = {
183320,
190825,
},
["Demander justice"] = {
183321,
183403,
},
["Super Fel Casting"] = {
183322,
},
["Effort de domination"] = {
183331,
},
["Aura de feu de l’âme"] = {
183334,
},
["Cannonballs Scene"] = {
183341,
},
["Nature Cosmetic Channel"] = {
183343,
},
["Coup de poignard dans l’âme"] = {
183347,
},
["Blackfang Visual"] = {
183351,
},
["Saut rapide"] = {
183355,
1281788,
},
["Transformation dynamique du cadavre"] = {
183358,
183360,
},
["Ensemble d’armure en tellurium"] = {
183359,
},
["Offrande gangrenée"] = {
183361,
183362,
183371,
183372,
},
["Annuler l’incantation de fin de Chevaucher Aile de l’effroi"] = {
183364,
},
["Charge en cours"] = {
183365,
183367,
},
["Torrent de l’Ombre"] = {
183378,
207673,
},
["Fracas de fracture"] = {
183379,
},
["Voyage titan"] = {
183381,
},
["Quest Cleared - Titan Vehicle Bonus Objective"] = {
183384,
},
["Lames lacérantes"] = {
183390,
},
["Connaissance tribale : conversation"] = {
183392,
},
["Brasier igné"] = {
183396,
183399,
},
["Forcer la forge"] = {
183400,
},
["Téléportation : chapelle de l’Espoir de Lumière"] = {
183405,
},
["Invocation de magus du Kirin Tor"] = {
183406,
},
["Défense arcanique"] = {
183409,
197868,
},
["Tremblements gangrenés"] = {
183410,
183412,
183413,
183414,
183419,
},
["Auras miséricordieuses"] = {
183415,
210291,
},
["Bénédiction de l’aube"] = {
183416,
210372,
210380,
210383,
333122,
337747,
385127,
462807,
463422,
1241948,
1266116,
},
["Hé, Muirn !"] = {
183421,
},
["Délocalisateur de personnel B-2"] = {
183422,
},
["Maelström statique"] = {
183423,
183424,
183427,
183434,
183453,
183469,
183478,
259997,
260006,
260007,
260013,
260014,
260020,
},
["Cauchemar déchaîné"] = {
183428,
211433,
211437,
306654,
312909,
313114,
},
["Atterrissage du grand boss"] = {
183429,
200460,
},
["Bile visqueuse"] = {
183430,
183443,
183465,
411892,
411893,
},
["Conduire la fusée"] = {
183431,
},
["Emerge Test"] = {
183437,
},
["Distress Signal Visual"] = {
183439,
},
["Oblitérium"] = {
183440,
183441,
183442,
183484,
193027,
193028,
193029,
193030,
193031,
193032,
193033,
193034,
193035,
193036,
193037,
193038,
193039,
193040,
193041,
193042,
193043,
207520,
},
["Invocation de traqueur gangrené"] = {
183444,
202869,
202870,
202871,
202963,
202964,
202966,
205820,
205821,
205822,
223648,
224499,
224500,
224501,
233317,
233318,
233319,
234247,
},
["Voile d’illusion"] = {
183447,
},
["Jambes molles"] = {
183456,
},
["Impact puissant"] = {
183457,
184424,
188147,
202328,
202339,
202340,
202343,
452545,
1215741,
},
["Modification des dégâts infligés de -25%"] = {
183467,
},
["Fin du vol"] = {
183471,
191803,
191804,
},
["Epée"] = {
183472,
246038,
},
["Prière divine"] = {
183474,
},
["Casque de contrôle mental"] = {
183481,
},
["En retard"] = {
183485,
},
["Un pied dans la tombe"] = {
183486,
191056,
},
["Vivacité d’esprit"] = {
183495,
},
["Puissance contrariante"] = {
183497,
},
["Orbe de destruction"] = {
183498,
183499,
188057,
188061,
205343,
205344,
205347,
205348,
205361,
221107,
225133,
229700,
},
["Ralliement des paysans"] = {
183500,
},
["Tonique mystère pétillant"] = {
183501,
183503,
183505,
},
["Annule la haine d’attaque la plus proche"] = {
183504,
},
["Insufflation élémentaire"] = {
183508,
218295,
288315,
304727,
},
["Imprégnation de gangrène : fracas"] = {
183509,
},
["Invocation d’un commandant gangregarde"] = {
183511,
},
["Manipulation gangrenée"] = {
183515,
},
["Imprégnation de gangrène : nova"] = {
183516,
},
["Mort du cristal du bouclier"] = {
183518,
},
["Tir de feu funeste"] = {
183529,
},
["Larry Test Polymorph Fel Siege Cannon"] = {
183530,
},
["Masse"] = {
183534,
},
["Langue barbelée"] = {
183538,
183539,
183540,
194846,
194851,
194852,
204136,
},
["Teleport to Dest"] = {
183544,
321022,
},
["Appâter l’alpha redoutaile"] = {
183546,
},
["Appel de ver"] = {
183548,
183554,
183573,
},
["Drain Removed Test"] = {
183552,
},
["Contrôleur de Suprétincelle"] = {
183557,
},
["Bassin rance"] = {
183560,
183566,
193605,
320335,
},
["Gantelets artisanaux en tellurium"] = {
183562,
},
["Tanaan 6.2 - Fel Forge - Engineer Carrying Crate"] = {
183563,
},
["Tanaan 6.2 - Fel Forge - Engineer Drop Crate"] = {
183564,
},
["Tourment douloureux"] = {
183568,
335685,
338665,
},
["Summon Storm Dragon - Taxi to Gatekeeper"] = {
183570,
},
["Brûle-effroi"] = {
183571,
},
["Détruire la caisse bardée de fer"] = {
183572,
184470,
},
["Plaque forgée en enfer"] = {
183574,
184322,
},
["Offrande des ombres"] = {
183575,
183577,
},
["Sombre intention"] = {
183582,
},
["Rayon de lianes"] = {
183587,
183588,
317760,
},
["Choc fracassant"] = {
183605,
183606,
183618,
183619,
183620,
183628,
186369,
203777,
203778,
203780,
354904,
405207,
405213,
405214,
},
["Condamné"] = {
183610,
259793,
357543,
},
["Marqué par Hante-la-Nuit"] = {
183612,
192618,
},
["Voir Hante-la-Nuit"] = {
183613,
},
["Parchemin runique"] = {
183614,
},
["Rage des érédars"] = {
183617,
183636,
},
["Zapotron 9000"] = {
183621,
},
["Fournaise gangrâme"] = {
183623,
183673,
},
["Flammes corruptrices"] = {
183625,
419903,
},
["Summon Storm Dragon - Taxi to Portal"] = {
183627,
},
["Disque dentelé"] = {
183633,
},
["Porte une pile"] = {
183635,
},
["Réarmement"] = {
183639,
184058,
184074,
1243129,
},
["Notification d’âme hanteuse"] = {
183644,
},
["Protection de Sargeras"] = {
183650,
},
["Imprégnation d’effets gangrenés"] = {
183659,
},
["Invocation de Hante-la-Nuit"] = {
183664,
},
["Marteau gangreflamme"] = {
183665,
183671,
},
["Hellfire Cannons Periodic 1"] = {
183675,
},
["A la charge !"] = {
183682,
},
["Kill Credit - Quest:Knocking on Valhalla's Door"] = {
183687,
},
["Summon Dragon 001 - Quest Defeat the GateKeeper"] = {
183688,
},
["Summon -  Ashildir - Quest Defeat Bloodbeard"] = {
183689,
},
["Summon Dragon 002 - Quest Defeat the GateKeeper"] = {
183690,
},
["Force du marais"] = {
183693,
},
["Fruit du marais mystérieux"] = {
183694,
},
["Demon Threat Ping"] = {
183696,
184649,
185446,
187816,
196225,
},
["1000 Threat to Current Target"] = {
183697,
},
["Cri de motivation"] = {
183698,
217470,
257827,
273633,
},
["Heurt éruptif"] = {
183707,
218684,
218686,
218687,
316517,
316518,
316520,
1306017,
1306049,
1306056,
},
["Souffle d’ombre"] = {
183710,
305515,
403836,
1231277,
1231287,
1307494,
1307501,
1307518,
1308214,
1308238,
},
["Invocation de Tirion"] = {
183717,
183738,
},
["Wyrmtongue Bone Kit - Tier 1"] = {
183718,
},
["Gangr’haleine"] = {
183720,
187664,
193865,
193868,
197750,
217946,
229622,
229623,
},
["Ultimate 1"] = {
183724,
},
["Ultimate 2"] = {
183725,
},
["Ultimate 3"] = {
183726,
},
["Invocation de chevaucheur de griffon"] = {
183727,
},
["Souillure démoniaque"] = {
183728,
183729,
184431,
189235,
189986,
},
["Lumière des élus"] = {
183730,
250384,
},
["Portail de chasseur de meute"] = {
183733,
183735,
183739,
},
["Tirer sur un squelette"] = {
183736,
},
["La Légion perdue : quête terminée"] = {
183741,
},
["Nuage de pollen"] = {
183744,
183747,
326703,
367180,
},
["Etoiles filantes"] = {
183745,
202342,
202497,
211285,
211286,
},
["Laser aérien"] = {
183746,
},
["Voir Rhodes piégé"] = {
183750,
},
["Destruction d’éclat gangrené"] = {
183753,
},
["_JKL No Items Test"] = {
183754,
},
["Summon Cosmetic Ysera at Nightmare"] = {
183755,
},
["Protection de pollen"] = {
183756,
},
["Gangrenelle"] = {
183759,
},
["Amélioration couverture A"] = {
183761,
},
["Pâlépine"] = {
183764,
},
["Herbe de lune"] = {
183765,
},
["Trèfle du chaos"] = {
183766,
},
["Champignon funeste"] = {
183767,
270152,
270153,
270156,
327552,
327995,
328000,
330513,
415560,
415561,
1221975,
1221980,
},
["Lancer d’eau"] = {
183769,
192336,
192337,
322891,
331255,
361921,
365330,
365433,
401112,
451050,
},
["Invocation d’un démon d’invasion aléatoire (petit)"] = {
183770,
},
["Invocation d’un diablotin gangrétincelle"] = {
183771,
},
["Invocation de famille 1 - maître"] = {
183772,
},
["Invocation de famille 1 - gamin"] = {
183773,
},
["Insigne d’Ombrelune désacralisé"] = {
183775,
},
["Family 1: Force Credit"] = {
183777,
},
["Fureur perturbante"] = {
183782,
},
["Anti-matière"] = {
183786,
183799,
364885,
364904,
},
["Largage d’obus des Flammes infernales"] = {
183792,
},
["Porte un obus des Flammes infernales"] = {
183793,
},
["Invocation d’un capitaine gangregarde"] = {
183796,
},
["Pacte des ombres"] = {
183797,
202623,
207421,
249700,
},
["Invocation d’un érédar"] = {
183798,
210085,
},
["Lumbering Charge"] = {
183801,
},
["Invocation de famille 2 - épouse"] = {
183807,
},
["Esprit de vindicte"] = {
183809,
},
["Rugissement accélérateur"] = {
183814,
185221,
},
["Gangreforme"] = {
183815,
},
["Détruire le portail démoniaque"] = {
183816,
226984,
},
["Invocation de Pénélope"] = {
183818,
186926,
},
["Family 3: Force Credit"] = {
183819,
},
["Gueule brûlante"] = {
183820,
210173,
251448,
254747,
},
["Invocation de destrier"] = {
183822,
},
["Rafale sacrée"] = {
183823,
183824,
183825,
184959,
184960,
185016,
},
["1 point de dégâts"] = {
183826,
},
["Main du généralissime"] = {
183827,
185269,
},
["Marque de mort"] = {
183828,
187622,
189003,
190120,
355070,
},
["Hellfire Siege Tank Death"] = {
183829,
},
["Téléportation de traqueffroi"] = {
183830,
186661,
},
["Coups sanctifiés"] = {
183831,
183832,
183833,
},
["Flammes de la Légion"] = {
183834,
213382,
225268,
225269,
225270,
},
["Voie du templier"] = {
183835,
},
["Disparition de portail"] = {
183842,
},
["Voix des Naaru"] = {
183844,
184756,
184757,
},
["Vengeance d’Alexandros"] = {
183845,
},
["Bouclier gangreflamme"] = {
183847,
183849,
205826,
205827,
214716,
214717,
217805,
217806,
240376,
240377,
1270411,
1270412,
},
["Transition de lame assoiffée de sang"] = {
183850,
},
["Summon Taxi Ysera to Nightmare"] = {
183851,
},
["Toxine instable"] = {
183852,
1298812,
},
["Détonation de gangrefeu"] = {
183853,
183856,
183860,
},
["Changer le nom"] = {
183855,
466245,
466247,
466249,
},
["Fiole de sang de démon"] = {
183863,
},
["Tumulte démoniaque"] = {
183865,
183908,
},
["Engagement démoniaque"] = {
183866,
183884,
183891,
183892,
},
["Masque du Crâne-Ricanant sur la tête"] = {
183867,
},
["Cible de Jubei"] = {
183869,
183877,
},
["Poison Debuff Spam Test"] = {
183871,
},
["Curse  Debuff Spam Test"] = {
183873,
},
["Disease Debuff Spam Test"] = {
183874,
},
["Nightmare 01 Kill Credit"] = {
183875,
},
["Eteindre"] = {
183878,
209080,
224730,
264334,
},
["Cosmetic - Big Fire Explosion and Nova"] = {
183880,
},
["Entaille caustique"] = {
183881,
},
["Cosmetic - Blacksmith Water Steam Impact - In Front of You"] = {
183882,
},
["Hurlement de rage"] = {
183883,
},
["Vitalité corrompue"] = {
183886,
},
["Mécanotrotteur de guerre vicieux"] = {
183889,
},
["Affaires sanglantes"] = {
183893,
},
["Force volée"] = {
183901,
},
["Malédiction de léthargie"] = {
183902,
351451,
351939,
351941,
420486,
},
["Vitesse volée"] = {
183904,
},
["Malédiction d’apathie"] = {
183905,
383143,
},
["Ferveur volée"] = {
183907,
},
["Chains of Torment (NYI)"] = {
183909,
},
["Invocation du roi sans nom"] = {
183911,
},
["Hurlement déchirant"] = {
183917,
186919,
189612,
216843,
383953,
385479,
385636,
},
["Défie les Crocs-Noirs !"] = {
183918,
183973,
183975,
},
["Signe de l’Étoile noire"] = {
183924,
},
["Avancée de la crevasse"] = {
183925,
},
["Contenance de la tyrannie"] = {
183926,
},
["Encensoir malveillant"] = {
183927,
},
["Intuition soudaine"] = {
183929,
},
["Vol d'Anzu"] = {
183931,
},
["Plume maudite d’Anzu"] = {
183932,
},
["Ils sont Légion : mort du roi Voras 02 – Conversation TH"] = {
183937,
},
["Choc infernal"] = {
183938,
192142,
192709,
245866,
251470,
},
["Sac à dos (ornemental)"] = {
183939,
},
["Cosmetic - Throw Spear"] = {
183940,
},
["Coups dévorants"] = {
183941,
},
["Appétit insatiable"] = {
183942,
242536,
338330,
1222310,
},
["Carburant limité"] = {
183945,
250001,
},
["Rayon de lumière sombre"] = {
183950,
},
["Regard dur de Sethe"] = {
183951,
},
["Mod Scale -17 to -23%"] = {
183953,
},
["7.0 Artifact Treasure - Interact Effect - Good - Beam"] = {
183954,
},
["Invocation d’infernal du Brasier infernal"] = {
183956,
184044,
},
["Injured Druid - Credit Aura"] = {
183958,
},
["Fiole d’Aiguelune"] = {
183959,
},
["Choc grondant"] = {
183960,
},
["7.0 Artifact Treasure - Summon Stalker - Good"] = {
183966,
184026,
},
["Shadow Channeler Notification"] = {
183971,
},
["Gangre-immunité"] = {
183974,
},
["TEMP - DEBUG - Creature Area Trigger Test"] = {
183976,
},
["Demon Invasion Vignette Marker Test"] = {
183980,
},
["Demon Invasion Vignette Marker Test (100 Yds)"] = {
183981,
},
["Apparition de jeune dragonnet"] = {
183986,
},
["Rage aveugle de la matriarche"] = {
183987,
},
["Stage 1 Crystal Hint"] = {
183988,
},
["Maîtrise : Porteur de Lumière"] = {
183997,
},
["Lumière du martyr"] = {
183998,
196917,
219562,
447985,
447988,
447998,
448005,
},
["Dernier hommage"] = {
183999,
184000,
223415,
285525,
305185,
461042,
1243274,
},
["Place Flowers: AI Cast"] = {
184002,
},
["Summon Skeleton: AI Cast"] = {
184004,
},
["Disparition des images"] = {
184008,
420053,
},
["Entrer dans la phase de combat cauchemardesque"] = {
184011,
},
["Blessures flamboyantes"] = {
184013,
184014,
184015,
184016,
},
["Pacte gangrené"] = {
184017,
386113,
},
["Leave Combat Check"] = {
184019,
184020,
},
["Ponction d’âme"] = {
184021,
},
["Détonation à retardement"] = {
184022,
256137,
},
["Stomach Spirit Cosmetics"] = {
184024,
},
["Explosion de cauchemar"] = {
184029,
187565,
203147,
203151,
203153,
213162,
214711,
277588,
},
["Désamorcer la bombe"] = {
184033,
},
["Fureur protectrice"] = {
184039,
},
["Activate Stomach Add"] = {
184040,
184041,
184042,
},
["Tranchant effilé"] = {
184046,
184050,
316422,
1272138,
},
["Crachat de corruption"] = {
184049,
184928,
208928,
208929,
212850,
218755,
218756,
218757,
218758,
},
["_JKL GetVehiclePassengersTargetingTest"] = {
184051,
},
["Invocation de Maxwell Tyrosus"] = {
184052,
204822,
},
["Hache"] = {
184055,
281075,
351314,
356904,
410526,
},
["Détruire le totem"] = {
184060,
191525,
211828,
},
["Terre grondante"] = {
184064,
270494,
270498,
275339,
308971,
309031,
309318,
318122,
375384,
408388,
411593,
412644,
448948,
448953,
459120,
459152,
},
["Trait de corruption"] = {
184065,
184072,
189598,
189599,
219807,
},
["Prophétie de peur"] = {
184066,
},
["Restriction de visée"] = {
184068,
271242,
313020,
455439,
},
["Conduire tentacule"] = {
184070,
},
["Nova funeste"] = {
184075,
},
["Choc ardent"] = {
184077,
198597,
204982,
213780,
},
["Lancer de vrille"] = {
184078,
184079,
},
["Appel d’objet interactif"] = {
184080,
},
["Vol vers Dalaran"] = {
184082,
184083,
184084,
184213,
191715,
191718,
191720,
191723,
195171,
195270,
197572,
199693,
201016,
202105,
208341,
212060,
212065,
212073,
212077,
217082,
217083,
217088,
217089,
224109,
},
["Invocation de Tirion et Tyrosus"] = {
184085,
184086,
184087,
},
["Arc sanglant"] = {
184090,
},
["Charme secourable"] = {
184093,
189904,
199813,
199815,
204414,
204421,
206639,
233128,
245475,
245478,
},
["Croissance sans limite"] = {
184095,
184372,
184373,
},
["Énergie résiduelle"] = {
184096,
184101,
186534,
298220,
393605,
393606,
},
["Maraude primordiale"] = {
184097,
},
["Tracking Quest - The Iron Front"] = {
184099,
184106,
},
["Rescue Ally Area Trigger"] = {
184104,
},
["Bond primordial"] = {
184105,
184109,
},
["Electro-filet"] = {
184110,
184111,
},
["Rations de champ de bataille"] = {
184112,
184115,
},
["Nitro-injecteurs"] = {
184114,
},
["Don des man’ari"] = {
184124,
184125,
},
["Auto-téléportation : bosquet de Cénarius"] = {
184131,
},
["Sujet : Ariok"] = {
184133,
},
["Legion Forces Kill Credit via Player"] = {
184151,
},
["Courant descendant gangrené"] = {
184162,
184165,
},
["Explosion aérienne de gronn de guerre"] = {
184163,
184192,
},
["Invocation de Glaciela"] = {
184169,
},
["Ame fragmentée"] = {
184170,
184186,
},
["Image d’âme"] = {
184173,
303616,
303786,
307373,
307390,
313240,
329309,
},
["Lacérer l’âme"] = {
184174,
189547,
334797,
},
["Griffure primordiale"] = {
184175,
},
["Morsure primordiale"] = {
184180,
},
["Barre de tellurium solide"] = {
184182,
184309,
},
["Barre de tellurium solide chauffée"] = {
184183,
},
["Garde-bras ternes en tellurium solide"] = {
184184,
},
["Garde-bras en tellurium solide"] = {
184185,
},
["Rafraîchissement gluant"] = {
184187,
},
["THE IRON FRONT TEST"] = {
184191,
},
["Éclat lunaire primordial"] = {
184196,
},
["Barrière tourmentée"] = {
184198,
186786,
189683,
},
["Missiles à courte portée"] = {
184202,
},
["Summon Cosmetic Spirit"] = {
184203,
184685,
},
["Feu stellaire primordial"] = {
184204,
},
["Trombe de gangreflamme"] = {
184206,
184209,
},
["Météores primordiaux"] = {
184207,
},
["Shadow Hand Cosmetic"] = {
184210,
},
["Petit morceau de ferraille chauffé"] = {
184214,
},
["Morceau de ferraille chauffé de taille moyenne"] = {
184215,
},
["Gros morceau de ferraille chauffé"] = {
184216,
},
["Protège-doigts en ferraille"] = {
184217,
},
["Paumelle en ferraille"] = {
184218,
},
["Garde-main en ferraille"] = {
184219,
},
["Crispin de plaques en ferraille"] = {
184220,
},
["Neutral Flag"] = {
184221,
},
["Fragment d’esprit"] = {
184222,
221873,
221878,
403979,
403983,
403984,
403987,
403997,
},
["Libérer les prisonniers du tourmenteur"] = {
184224,
},
["Incandescence gangrenée"] = {
184228,
184233,
217803,
217804,
240378,
240379,
251975,
},
["Notification de dominateur sargereï"] = {
184230,
},
["Fiole saturée de sang"] = {
184231,
},
["Lame du chaos"] = {
184236,
},
["Tremblez !"] = {
184238,
190739,
},
["Mot de l’ombre : Agonie"] = {
184239,
},
["Déplantoir d’herboriste simple"] = {
184240,
},
["File d’attente pour la gueule de Nashal"] = {
184245,
228712,
},
["Folie hurlante"] = {
184249,
},
["Colère d’Ysera"] = {
184253,
184254,
184255,
185887,
185893,
187586,
187587,
187588,
187589,
187599,
187600,
187601,
187602,
193185,
193186,
193189,
193205,
193206,
193207,
193208,
193487,
193488,
},
["Projection de sang de seigneur des abîmes"] = {
184257,
},
["Survitaminé"] = {
184258,
428656,
},
["Rune de protection"] = {
184260,
},
["Invocation de la Main d’Argus"] = {
184625,
184661,
184663,
184664,
184667,
184668,
184706,
184708,
184711,
184712,
184713,
184715,
186153,
186154,
186156,
186157,
186173,
186174,
186175,
186176,
},
["Invocation du chevalier-seigneur Vaillessang"] = {
184261,
},
["Invocation de Mehlar Aubelame"] = {
184262,
},
["Chaos créé"] = {
184265,
186123,
186124,
},
["Saccage victorieux"] = {
184267,
},
["Toggle Finale"] = {
184269,
},
["Miroir brûlant"] = {
184270,
184271,
184272,
184273,
184274,
},
["Ruée de gangrebrasier"] = {
184277,
184283,
184295,
185049,
},
["Briser le lien"] = {
184285,
},
["Condensateur d’âmes"] = {
184291,
},
["Je suis une carte gobeline"] = {
184299,
},
["Souffle torturé"] = {
184302,
},
["Implosion du chaos"] = {
184303,
184305,
184318,
184321,
},
["Aide d’Ysera"] = {
184304,
},
["Grappin !"] = {
184307,
351401,
351402,
352474,
352475,
352496,
352531,
354211,
},
["Éclats de tellurium"] = {
184310,
},
["Libérer Maiev"] = {
184311,
},
["Fragments de scorie de tellurium"] = {
184312,
},
["Lingots de tellurium solide"] = {
184313,
},
["Lingot de tellurium solide chauffé"] = {
184314,
},
["Clou en tellurium solide"] = {
184315,
},
["Œil mort"] = {
184324,
},
["Vision of Death Summon"] = {
184326,
184594,
},
["Descente dans l’aliénation"] = {
184327,
296262,
302468,
304726,
304728,
304731,
304733,
304735,
304792,
304794,
304797,
304812,
304814,
},
["Plante la Graine-Monde"] = {
184332,
},
["Capture Point Kill Credit"] = {
184333,
},
["Barre de tellurium chauffée à blanc"] = {
184336,
},
["Garde-tibias en tellurium"] = {
184337,
},
["Protège-talon en tellurium"] = {
184338,
},
["Garde-pieds en tellurium"] = {
184339,
},
["Semelle en tellurium"] = {
184340,
},
["Ventaille en tellurium"] = {
184341,
},
["Dôme en tellurium"] = {
184342,
},
["Couvre-nuque en tellurium"] = {
184343,
},
["Bottes artisanales en tellurium"] = {
184344,
},
["Heaume artisanal en tellurium"] = {
184345,
},
["Nightmare 02 Tracking Flag Complete"] = {
184349,
},
["Hache hurlante"] = {
184350,
184369,
184370,
184379,
184392,
},
["Régénération enragée"] = {
184364,
316474,
397410,
397411,
397412,
},
["Bond démolisseur"] = {
184365,
184366,
185379,
185384,
185584,
188562,
},
["Mordre au sang"] = {
184371,
},
["Spirit Cosmetics"] = {
184375,
184451,
},
["Pioche de mineur simple"] = {
184376,
},
["Consumer l’esprit"] = {
184378,
296540,
422527,
1226303,
1226306,
1226355,
1226436,
1248698,
1248699,
1248701,
},
["Heurt d’interruption"] = {
184381,
},
["Black Rook Hold Ghost Visual"] = {
184387,
},
["Permanent Feign Death (25 yds AoE, Stun, Untrackable, ImmunePC, ImmuneNPC)"] = {
184390,
},
["Coup de poignard sanguinaire"] = {
184399,
184411,
184415,
},
["Objectif bonus : ossement"] = {
184400,
},
["Garde-bras en tellurium ciselés"] = {
184403,
},
["Garde-bras enduits de soufre"] = {
184405,
},
["Garde-bras incrustés de soufre"] = {
184407,
},
["Garde-bras ouvragés en tellurium"] = {
184408,
},
["Coercition"] = {
184409,
348095,
348096,
},
["Graine de peste"] = {
184416,
1233900,
},
["Invocation d’érédar"] = {
184418,
},
["Guerrier fragile : cage thoracique"] = {
184423,
},
["Porte des lances"] = {
184426,
},
["Makrura Water Cosmetic Channel"] = {
184432,
},
["Lancer de filet"] = {
184433,
189459,
298559,
343565,
373484,
374860,
382762,
385850,
385851,
390883,
390888,
399228,
399933,
399935,
401380,
},
["Clean Up Cover"] = {
184434,
},
["Summon Missile"] = {
184435,
},
["Ame instable"] = {
184437,
186634,
201521,
235117,
235125,
235133,
235138,
240170,
240209,
243275,
243276,
249912,
254062,
},
["Barre de démonium"] = {
184442,
},
["Titan de pierre"] = {
184443,
},
["Demon Hunter: Learn New Ability Spell Visual Test"] = {
184444,
},
["Shadow Beam Cosmetic"] = {
184445,
},
["Coup de pied dans le papier"] = {
184446,
},
["Marque du nécromancien"] = {
184449,
184450,
184676,
185065,
185066,
185074,
187183,
321802,
},
["Gisement de tellurium"] = {
184454,
184456,
184457,
},
["Apparition d’explosion de piège de trésor"] = {
184462,
},
["Invocation - Orbe d’âme"] = {
184466,
},
["Piéger l’élémentaire d’eau"] = {
184467,
},
["Rayon de Titan"] = {
184468,
184523,
},
["Esprit fortifié"] = {
184469,
},
["Brume du Vide"] = {
184471,
184472,
184473,
184475,
},
["Téléporteur érédar"] = {
184474,
},
["Divine Retribution Damage Prototype"] = {
184477,
},
["Louveteau du Néant perdu"] = {
184481,
},
["Louveteau de braise"] = {
184482,
},
["Jump to Ground Cosmetic"] = {
184483,
184768,
},
["Veine de tellurium"] = {
184484,
184485,
184486,
},
["Tellurium vivant"] = {
184488,
184489,
184490,
},
["Gisement de gangreschiste"] = {
184492,
184493,
184494,
},
["Veine de gangreschiste"] = {
184496,
184497,
184498,
},
["Gangreschiste vivant"] = {
184500,
184501,
184502,
},
["Soufre infernal"] = {
184504,
184505,
191970,
},
["Pet Sit/Sleep/Dance/Use/Special"] = {
184506,
},
["Soul Orb - Despawn"] = {
184509,
},
["I am an Iron Horde Transport"] = {
184512,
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
["Create - Area Trigger (Soul Orb)"] = {
184516,
},
["Cooldown: Creature Special 1 (3s)"] = {
184517,
},
["Invocation de Jarod"] = {
184520,
187210,
},
["Explosion de transport"] = {
184522,
},
["Chute de météores"] = {
184524,
1253391,
},
["Magic Burst Impact (Base / Offset up)"] = {
184536,
},
["Bouclier gangrené"] = {
184538,
184949,
191170,
199103,
202311,
206638,
231831,
245218,
248623,
249131,
254364,
},
["Invocation d’esprit de la mégère"] = {
184539,
184541,
},
["Etoile noire"] = {
184540,
},
["Naufrage"] = {
184544,
234214,
306149,
},
["Le voile"] = {
184546,
},
["Nettoyage du voile"] = {
184547,
},
["Canalisation de dryade des eaux sombres"] = {
184548,
},
["Paniiiiique !"] = {
184549,
247279,
},
["Dépouille profanée"] = {
184550,
},
["Égide impie"] = {
184552,
184554,
},
["Portail cauchemardesque"] = {
184555,
204617,
208738,
312722,
},
["Éruption spirituelle"] = {
184559,
},
["Annuler l’incantation de fin de Chevaucher un griffon squelette"] = {
184569,
},
["Launch Docks Intro Quest"] = {
184570,
184577,
197203,
197204,
},
["Nova de siège massive"] = {
184571,
},
["Illusion d’Aktar"] = {
184572,
184581,
},
["Imprégnation des ombres"] = {
184573,
},
["Cape torve-lumière"] = {
184574,
},
["Lame de justice"] = {
184575,
283580,
294072,
327981,
357784,
357786,
363971,
404358,
},
["Tourner la pierre runique"] = {
184579,
},
["Cancel Cosmetic Aura"] = {
184580,
},
["Invocation de pierre runique"] = {
184582,
184792,
184794,
192155,
192156,
192157,
},
["Eye On the Prize: Summon Infernal Ball Bunny"] = {
184583,
},
["Pierre runique activée"] = {
184585,
},
["Toucher de la mortalité"] = {
184586,
184587,
},
["Début de l’activation des piliers"] = {
184588,
},
["Disparition de la pierre runique"] = {
184589,
184796,
184797,
},
["Ame fissurée"] = {
184591,
184606,
184611,
184619,
184628,
184631,
188288,
239001,
239004,
},
["Placement"] = {
184593,
184604,
184605,
251932,
254340,
261402,
276438,
291267,
291322,
291323,
291325,
291326,
295289,
295854,
300953,
303511,
311144,
311288,
311305,
311370,
313340,
313348,
315459,
315526,
316479,
317360,
323329,
323364,
327962,
331617,
331619,
334082,
334890,
336787,
338347,
343606,
344665,
346001,
350465,
354678,
354680,
354684,
354696,
354697,
354732,
359627,
360360,
361830,
363406,
367299,
369950,
372016,
374799,
374806,
374809,
375636,
388731,
388744,
397573,
398435,
398655,
398656,
398657,
398658,
399325,
400500,
400502,
403918,
406583,
406586,
410546,
411849,
423519,
427038,
430890,
430896,
434709,
436098,
437202,
443692,
443693,
446763,
448390,
448391,
449865,
450354,
450366,
452729,
454543,
455469,
458907,
463307,
464829,
467130,
468204,
471346,
473912,
1215536,
1221270,
1223535,
1223556,
1225326,
1226916,
1227658,
1227719,
1233238,
1237328,
1239460,
1239461,
1239635,
1240291,
1241855,
1246550,
1246670,
1246671,
1246672,
1246675,
1251292,
1251324,
1251325,
1254925,
1259723,
1266336,
1266517,
1272674,
1273069,
1273876,
1283705,
1289680,
1292864,
1295820,
1303118,
1310793,
1310984,
},
["Light Bomb Placement Hints"] = {
184598,
},
["Explosion des Flammes infernales"] = {
184607,
184608,
184621,
},
["Clear All Auras"] = {
184609,
189878,
},
["Etat de portail de Hurlevent"] = {
184613,
},
["Asservissement d’esprit"] = {
184614,
184615,
},
["Darkmoon Gnoll Achievement Spell"] = {
184616,
},
["Amalgame des esprits"] = {
184618,
},
["Détonation des Flammes infernales"] = {
184623,
},
["Bénédiction des rois déchus"] = {
184624,
},
["Lumière pervertie"] = {
184629,
},
["Apaisement de familier"] = {
184634,
},
["Mort d’Ariok"] = {
184642,
},
["Val’sharah - Scène de la chute de l’Éveillée - JSB"] = {
184643,
},
["Tir meurtrier"] = {
184647,
221113,
221114,
},
["Instigateur démoniaque"] = {
184648,
},
["Ysera (Circling) - OnSpellHit Ping - twh"] = {
184650,
},
["Visage cauchemardesque"] = {
184657,
184673,
184677,
184678,
203025,
203909,
204084,
},
["Barrière démoniaque"] = {
184658,
184660,
},
["Cosmetic Water Explosion Toss (Large)"] = {
184659,
},
["Despawn Area Trigger"] = {
184666,
},
["Forme illusoire"] = {
184669,
},
["Emission de gangre-ombre"] = {
184670,
},
["Infusion de gangre-ombre"] = {
184671,
},
["Horreur gémissante"] = {
184679,
184680,
184681,
184683,
184684,
},
["Anneau de destruction"] = {
184690,
184697,
185426,
},
["Gel de Glaciela"] = {
184691,
},
["Copie du nom et de l’apparence"] = {
184694,
},
["Player Death Ping"] = {
184695,
184702,
},
["Clone Player Appearance"] = {
184701,
266179,
},
["Mains enflammées"] = {
184703,
221502,
221504,
260573,
260575,
},
["Interrogatoire du démon Allari : rayon de faux"] = {
184710,
},
["Canalisation de gardien des eaux sombres"] = {
184716,
},
["Spécial"] = {
184717,
184718,
184719,
184786,
},
["Mythic Add Death"] = {
184722,
},
["Fiole de purification gangrenée"] = {
184727,
},
["Tonneau"] = {
184728,
184741,
184751,
184752,
186818,
186821,
210265,
211063,
218911,
218920,
271182,
271183,
401677,
431883,
1256058,
1258500,
},
["Fel Beam Cosmetic"] = {
184731,
187195,
218551,
},
["Charger le tonneau"] = {
184732,
184733,
},
["Entaille des Flammes infernales"] = {
184734,
},
["Pierre du firmament"] = {
184735,
184737,
184738,
184758,
},
["Fel Hand Cosmetic"] = {
184736,
186150,
186151,
250923,
},
["Invocation d'un gardien du portail"] = {
184739,
190402,
190403,
190404,
190405,
},
["Invocation de diablotin du portail"] = {
184742,
},
["Invocation de molosse du portail"] = {
184743,
},
["Garde-courroux envahisseur coincé : animation figée de Feindre la mort avec salut"] = {
184744,
},
["Le travail du démonium : jouer la scène - Triple coup"] = {
184749,
},
["Remplir le tonneau"] = {
184755,
396616,
396698,
396699,
},
["Fil aiguisé"] = {
184759,
},
["Œil mort de Kilrogg"] = {
184762,
},
["Spirit Bear (Summon)"] = {
184765,
},
["Clone Me! (Self)"] = {
184766,
},
["Décret du tyran"] = {
184767,
},
["Immortalité du tyran"] = {
184770,
},
["Vitalité du redresseur de torts"] = {
184771,
},
["ForceCast - Clone Demon Creator"] = {
184772,
},
["Dans la mêlée : invocation de l’archimage Khadgar"] = {
184775,
},
["Ysera (Circling) - OnSpawn Periodic Aura - twh"] = {
184776,
},
["Récupération d’Ysera"] = {
184781,
},
["Temp - Cutscene"] = {
184782,
184790,
194132,
},
["Overrun and Overgrown Kill Credit"] = {
184789,
},
["Fuite d’Ariok"] = {
184791,
184795,
},
["Annulation de l’activation des piliers"] = {
184798,
},
["Invocation de défenseur élémentaire"] = {
184803,
},
["Sujet : dame Liadrin"] = {
184818,
},
["Sujet : Aponi Crin-Brillant"] = {
184819,
},
["Vulnérabilité téméraire"] = {
184824,
},
["Sujet : redresseur de torts Boros"] = {
184825,
},
["Well of Souls Cosmetic"] = {
184829,
},
["Torch Flame Visual"] = {
184830,
},
["Incense Visual"] = {
184831,
},
["Irradiate"] = {
184832,
},
["Cendré"] = {
184833,
186015,
316820,
355559,
356198,
},
["Mains luminescentes"] = {
184834,
335359,
},
["Remplacement de l’animation de Planer"] = {
184840,
},
["_JKL Hotfix Test - New Spell + Visual"] = {
184841,
},
["Lame vertueuse"] = {
184843,
251628,
},
["Lame sanctifiée"] = {
184848,
184849,
184850,
},
["Tempête de vengeance"] = {
184851,
184855,
},
["Radioactif"] = {
184852,
184853,
184854,
},
["VFX Bunny -  Spirit Chain"] = {
184856,
},
["Exposition - Ombre"] = {
184858,
},
["Mal des rayons"] = {
184861,
184888,
184889,
304802,
304803,
469076,
},
["Mod Damage % Done +100% (All Magic Schools)"] = {
184868,
},
["Âmes perverties"] = {
184870,
184871,
},
["Crâne hurlant"] = {
184872,
184873,
338851,
339121,
},
["Célérité du chat sauvage"] = {
184877,
},
["Gardien indestructible"] = {
184878,
185321,
1225672,
},
["Aktar Conversation"] = {
184882,
192524,
192525,
192527,
},
["7.0 Artifact Treasure - Altar - Prayer"] = {
184883,
},
["Exposition - Feu"] = {
184884,
},
["Exposition - Nature"] = {
184885,
},
["Apparition de bâtiment de la Légion (cosmétique)"] = {
184892,
},
["Spirale impie"] = {
184897,
184968,
},
["Oblitération glaciale"] = {
184898,
184982,
},
["Seigneur des bêtes"] = {
184900,
},
["Vue perçante"] = {
184901,
},
["Noirceur"] = {
184902,
},
["Arcaniste sauvage"] = {
184903,
},
["Vague pyrotechnique"] = {
184904,
},
["Javelot brisant"] = {
184905,
185058,
},
["Mouvements d’esquive"] = {
184906,
},
["Soleil furieux"] = {
184908,
},
["Lumière amplifiée"] = {
184909,
185100,
},
["Faveur du sauveur"] = {
184910,
185101,
},
["Vengeance ciblée"] = {
184911,
185102,
},
["Discipline des Naaru"] = {
184912,
185103,
},
["Rémission complète"] = {
184914,
},
["Fatigue mentale"] = {
184915,
185104,
},
["Mutilateur toxique"] = {
184916,
},
["Lame d’éviscération"] = {
184917,
},
["Marée basse"] = {
184921,
185201,
429045,
1242662,
},
["Epidémie"] = {
184922,
207317,
212739,
215969,
},
["Essaim de Gul’dan"] = {
184923,
},
["Léché par les flammes"] = {
184924,
185229,
},
["Vague tactique"] = {
184925,
186604,
},
["Fureur du berserker"] = {
184926,
185230,
},
["Tourment enchaîné"] = {
184931,
184942,
184943,
184964,
185005,
},
["Protection runique"] = {
184932,
261266,
454788,
},
["Perception de la mort"] = {
184934,
200863,
200979,
469642,
},
["Contrôle de serviteur de la terre"] = {
184935,
},
["Déflagration oculaire"] = {
184936,
184939,
184940,
359359,
1243769,
1243772,
1243774,
1243777,
1246923,
},
["Invocation des mages du Kirin Tor"] = {
184950,
},
["Invocation de chevaliers de Hurlevent"] = {
184951,
},
["7.0 Artifact Treasure - Altar - Prayer Puddle"] = {
184953,
},
["7.0 Artifact Treasure - Altar - Prayer Master"] = {
184961,
},
["7.0 Artifact Treasure - Altar - Prayer Lightning"] = {
184962,
},
["Marque du pisteur"] = {
184969,
},
["Orbe du chaos"] = {
184972,
184974,
185001,
185024,
185028,
195050,
195052,
},
["Apparition d’un traqueur gangrené"] = {
184973,
},
["Lumière de Nethaera périodique"] = {
184977,
},
["Apparition d’un garde-courroux"] = {
184981,
},
["Amalgamation"] = {
184987,
292351,
305291,
308407,
331767,
331863,
},
["Enchaînement en haut à droite"] = {
184988,
264563,
},
["Enchaînement en haut à gauche"] = {
184992,
264564,
},
["Enchaînement en bas à droite"] = {
184993,
264565,
},
["Briser l’esprit"] = {
184994,
185006,
294175,
294471,
305366,
305368,
305369,
420042,
1270278,
1300719,
1301311,
},
["Enchaînement en bas à gauche"] = {
184995,
264566,
},
["Heal Detection"] = {
184998,
},
["Canon des Flammes infernales"] = {
185007,
},
["Scene: Velhari/Gorefiend Talk - Summon Velhari"] = {
185009,
},
["Pose sacrificielle"] = {
185010,
},
["Catapulte A"] = {
185012,
},
["Chaos focalisé"] = {
185014,
328438,
},
["7.0 Artifact Treasure - Detected DK/Paladin"] = {
185018,
},
["Appel aux armes !"] = {
185020,
185021,
185023,
185025,
},
["Catapulte B"] = {
185022,
},
["Tyr's Hand Visual"] = {
185029,
185031,
},
["Voyant des runes affronté"] = {
185032,
},
["Téléportation de Helheim"] = {
185033,
185037,
},
["Balle des Flammes infernales"] = {
185042,
185044,
185067,
},
["Un service pour M. Menottes : invocation de Seska Mercroc"] = {
185045,
},
["Lancer l’évènement"] = {
185051,
214745,
221386,
222304,
222429,
222435,
223328,
223452,
224020,
224021,
224058,
224160,
224262,
224361,
225475,
225483,
225490,
261650,
263354,
270300,
270301,
272335,
291780,
292497,
307045,
307522,
307921,
313103,
315816,
323514,
343000,
349639,
414211,
},
["Kodo de guerre vicieux"] = {
185052,
},
["Un service pour M. Menottes : invocation de Fendard Tonne-Colline"] = {
185054,
},
["Carillon cauchemardesque"] = {
185055,
},
["Un service pour M. Menottes : invocation de Rosh l’Affable"] = {
185056,
},
["Invocation d’un esprit de guerrier"] = {
185060,
253532,
},
["Briser la lance"] = {
185061,
398998,
},
["Invocation d’un esprit de mystique"] = {
185063,
},
["Invocation d’esprit de chevaucheur de dragon"] = {
185064,
},
["Porte-Cendres purifiée"] = {
185068,
198754,
199685,
},
["Lianes de chardofeuille"] = {
185069,
},
["Invocation de Porte-Cendres"] = {
185070,
185078,
},
["Libération de sélénaile"] = {
185071,
225082,
234146,
},
["Un service pour M. Menottes : invocation de Grâce la Verte"] = {
185073,
},
["Invocation de sélénaile libéré"] = {
185076,
},
["Invocation d’illusion de furie-des-sables"] = {
185079,
185081,
185082,
185084,
185085,
},
["Résolution infinie"] = {
185086,
},
["Bénédiction de l’antique guetteur"] = {
185088,
},
["Présence inspirante"] = {
185089,
185090,
192944,
320973,
320980,
327808,
327812,
335034,
343502,
382310,
1264923,
},
["Coup de poing fourbe"] = {
185096,
277375,
},
["Torche allumée"] = {
185109,
277541,
280588,
280590,
280591,
289578,
1281488,
1281490,
1281518,
1299520,
1299521,
},
["Ping Legion Invaders"] = {
185111,
},
["Monter sur le crin-de-nuit"] = {
185112,
},
["Lancer de ronces"] = {
185113,
186638,
},
["Ruée gangrenée"] = {
185117,
185118,
},
["Entaille de gangrelame"] = {
185119,
212950,
212951,
},
["Summon - Colborn the Unworthy 001"] = {
185120,
},
["Invocation de gardes royaux de Gilnéas"] = {
185122,
},
["Abject"] = {
185124,
},
["Invocation de bricoleurs de Gnomeregan"] = {
185125,
},
["Item - Monk T18 Mistweaver 2P Bonus"] = {
185126,
},
["Porter un chiffon"] = {
185132,
},
["Holy Beam Cosmetic"] = {
185133,
},
["Arc d’énergie"] = {
185144,
386135,
386141,
386240,
386242,
},
["Frénésie runique"] = {
185151,
},
["Lien de flamme"] = {
185152,
209722,
209723,
},
["Vie prolongée"] = {
185158,
185208,
},
["Invocation de sabre-de-cauchemar"] = {
185161,
},
["Maîtrise : Présence démoniaque"] = {
185164,
},
["Sea Dog Visual"] = {
185166,
},
["7.0 Val'sharah - BO: Faerie Pond - Monster - Sprite - twh"] = {
185174,
},
["Récupération totale de points de vie"] = {
185176,
},
["Tournoiement de hache"] = {
185177,
},
["Force Cast - Drain Soul"] = {
185179,
},
["Tourelle de Fer"] = {
185184,
},
["Doom Lord Transform"] = {
185192,
185193,
185194,
185196,
185198,
},
["Interaction de bavardage"] = {
185195,
209897,
245551,
},
["Affinité avec les bêtes"] = {
185202,
},
["Chute tellurique : jouer la scène - grands cristaux soulevés par un dragon"] = {
185203,
},
["Activation de Bête féroce"] = {
185204,
},
["Soins miséricordieux"] = {
185207,
},
["Force Cast - Kneel Before Helira"] = {
185211,
},
["Mise à jour de phase de temps : 7 secondes"] = {
185225,
},
["Radiance d’Anzu"] = {
185239,
},
["Phantasmal Resonance Spawn"] = {
185243,
},
["General Trigger 1 to Target"] = {
185246,
},
["Drunk Sea Dog Visual"] = {
185247,
},
["Invocation de résonance fantasmatique"] = {
185251,
},
["Réveiller"] = {
185252,
200566,
210035,
221582,
235595,
295432,
295506,
295507,
295509,
295510,
295511,
295512,
325543,
379695,
381472,
381473,
381474,
381860,
383171,
415182,
1261063,
1261064,
},
["Scene: Oronok Destroys Wall - Yrel"] = {
185253,
},
["Scene: Oronok Destroys Wall - Drek'thar"] = {
185254,
},
["Empower Spire Visual"] = {
185256,
185257,
186633,
},
["Item - Monk T18 Mistweaver 4P Bonus"] = {
185258,
},
["Grommash"] = {
185263,
185578,
190734,
},
["Invocation de crin-de-nuit - 2"] = {
185264,
},
["Pour l’Alliance !"] = {
185265,
279533,
289062,
425720,
460680,
},
["Invocation de crin-de-nuit - 3"] = {
185266,
},
["Aura du véhicule"] = {
185270,
257384,
},
["Arganoth 25% Conversation"] = {
185271,
},
["Earth Channeling Level 2"] = {
185272,
},
["Fel Wall Prop Breaking - Earth"] = {
185273,
},
["Tempête du chaos"] = {
185277,
185278,
185279,
},
["Ressusciter Elindya"] = {
185285,
},
["Scene: Oronok Destroys Wall - A"] = {
185286,
},
["Extraction d’esprit"] = {
185287,
185722,
},
["7.0 - Soul Explosion"] = {
185289,
},
["Guide de marqueur d’itinéraire - vertical"] = {
185290,
},
["Guide de marqueur d’itinéraire - horizontal"] = {
185292,
},
["Item - Druid T18 Restoration 2P Bonus"] = {
185294,
},
["Infernal Spawn v2"] = {
185302,
185303,
185309,
185310,
205266,
205267,
227657,
},
["Invocation de Satyre sombrefiel"] = {
185305,
},
["Summon Ashildir's Guard  001 - Quest Beat up Bloodbeard"] = {
185308,
},
["Fiole cramoisie"] = {
185311,
212198,
224557,
248774,
283672,
354494,
1293149,
},
["Ombres croissantes"] = {
185314,
197551,
197578,
212267,
213395,
213397,
213411,
213576,
213583,
216870,
216871,
216872,
216873,
216875,
226312,
1271702,
},
["Conversation - Finale Gul'dan Shouts at Player"] = {
185316,
},
["Scene: Gul'dan After Cyrukh Killed - Gul'dan"] = {
185317,
},
["Gangrechaîne"] = {
185322,
202825,
202826,
214625,
216819,
216821,
230875,
},
["Frappe trompeuse"] = {
185325,
199232,
199235,
199250,
},
["Scene: Oronok and Allies Inside Refuge - Yrel"] = {
185332,
},
["Points de vie à 1, état : mort"] = {
185333,
},
["Scene: Oronok and Allies Inside Refuge - Drek'thar"] = {
185336,
},
["Points de vie à 50%, état : mort"] = {
185341,
},
["Invocation du maréchal des cieux Tressepierre"] = {
185342,
},
["Riposte de l’ombre"] = {
185343,
185345,
185348,
185349,
},
["Sésame récent"] = {
185344,
},
["Doug Test - Phase Shift Spell"] = {
185346,
},
["Scene: Oronok and Allies Inside Refuge - Shamans"] = {
185351,
},
["Aura - Shards Gathered"] = {
185352,
},
["Ensorcelé"] = {
185354,
254001,
257881,
259634,
259635,
259712,
259716,
273813,
281391,
292111,
292115,
292116,
414396,
},
["A bord du Brûleciel"] = {
185359,
},
["Shivering Ashmaw Cub Area Trigger"] = {
185363,
},
["Puissance du templier"] = {
185368,
},
["Marées des ombres"] = {
185376,
185377,
185382,
185383,
185386,
},
["Aventurier de Sombrelune"] = {
185381,
185387,
185391,
},
["Leurre d’ombre"] = {
185385,
201885,
201892,
},
["Fureur sanglante"] = {
185388,
},
["Piétinement de déchiqueteur"] = {
185389,
185395,
257767,
257768,
},
["Noirceur d'encre"] = {
185394,
},
["Compteur d’images"] = {
185396,
186956,
},
["Item - Druid T18 Restoration 4P Bonus"] = {
185397,
},
["Item - Monk T18 Brewmaster 2P Bonus"] = {
185398,
},
["Item - Monk T18 Brewmaster 4P Bonus"] = {
185399,
},
["Artifact Weapon Visual Copy"] = {
185402,
},
["Poison sang-de-pierre caché"] = {
185403,
},
["Trombe de gangrorage"] = {
185405,
185406,
185407,
185408,
185410,
},
["Récompense de vignette : petit cendregueule tremblant"] = {
185412,
},
["Holy Channeling Level 2"] = {
185414,
190933,
},
["Fel Wall Prop Breaking - Holy"] = {
185418,
190929,
},
["TEST LOL"] = {
185423,
},
["Éruption instable"] = {
185429,
286907,
307582,
307583,
307587,
307593,
308178,
308862,
314386,
314583,
314584,
331026,
359689,
360730,
360734,
360737,
365631,
367108,
367109,
367151,
453044,
453046,
453057,
453066,
455156,
460036,
462251,
462252,
462253,
462254,
462255,
464989,
465941,
474007,
1261067,
1261069,
1261070,
1277946,
1316812,
},
["Frappe-ténèbres"] = {
185438,
202821,
231718,
235845,
245623,
312845,
313928,
345121,
429003,
429006,
429008,
1269336,
1269676,
},
["Autorise la quête du petit cendregueule tremblant"] = {
185439,
},
["Menace pour les envahisseurs de la Légion"] = {
185441,
},
["Décharge nitro-électrique"] = {
185443,
185572,
185573,
},
["Lacération"] = {
185450,
185451,
186594,
205437,
277501,
277507,
340040,
459552,
459555,
459560,
467599,
467631,
468620,
1216467,
1239653,
1239659,
1327340,
},
["Téléportation au milieu"] = {
185454,
187744,
},
["Chaînes de désespoir"] = {
185456,
},
["Invocation de démoniste"] = {
185463,
},
["Breuvage de suprématie"] = {
185464,
},
["MRN Reuse"] = {
185466,
},
["Solution de suprématie"] = {
185470,
},
["Breuvage de flexibilité"] = {
185471,
},
["Solution de flexibilité"] = {
185472,
},
["Breuvage de déviation"] = {
185474,
},
["Solution de déviation"] = {
185475,
},
["Solution d’adresse"] = {
185476,
},
["Breuvage d’adresse"] = {
185477,
},
["Breuvage de défense"] = {
185478,
},
["Solution de défense"] = {
185479,
},
["Breuvage de divergence"] = {
185480,
},
["Solution de divergence"] = {
185481,
},
["Breuvage d’empressement"] = {
185482,
},
["Solution d’empressement"] = {
185483,
},
["Breuvage de précision"] = {
185484,
},
["Solution de précision"] = {
185485,
},
["Custom 01 Loop"] = {
185486,
},
["Custom 02 Loop"] = {
185487,
},
["Custom 03 Loop"] = {
185488,
},
["Tonique de soins de Sombrelune"] = {
185490,
},
["Potion de soins du gladiateur"] = {
185491,
},
["Piège de mine - Gisement de tellurium"] = {
185496,
},
["Assaut embrasé"] = {
185500,
185501,
},
["Linceul cauchemardesque"] = {
185504,
},
["Invocation de Rethu A"] = {
185505,
},
["Création de fief : arme prodigieuse"] = {
185506,
192190,
192191,
309389,
309390,
393759,
462901,
},
["PNJ - grand déclencheur de zone d’aggro"] = {
185507,
},
["Liens sombres"] = {
185510,
409576,
409578,
409581,
409585,
413785,
413787,
},
["Petit gangrefeu"] = {
185511,
},
["Gangrefeu moyen"] = {
185514,
},
["Chains of Despair Vehicle Detector"] = {
185516,
},
["Chains of Despair Targetting Aura A"] = {
185517,
185526,
185527,
185537,
},
["Gangrebrasier chaotique"] = {
185518,
186082,
},
["Globule ardent"] = {
185519,
},
["Globule de souillure"] = {
185521,
},
["Piège de mine - Veine de tellurium"] = {
185528,
},
["Piège de mine - Tellurium vivant"] = {
185529,
},
["Invocation de Rethu B"] = {
185530,
},
["Invocation de Rethu C"] = {
185531,
},
["Annulation de quête - Les machines de guerre"] = {
185532,
},
["Rupture rapide"] = {
185539,
197952,
},
["Substitut et barre"] = {
185540,
},
["Présence imposante"] = {
185541,
185544,
185610,
371016,
},
["Item - Monk T18 Windwalker 2P Bonus"] = {
185542,
},
["Item - Monk T18 Windwalker 4P Bonus"] = {
185543,
},
["Item - Paladin T18 Holy 2P Bonus"] = {
185545,
},
["Chains of Despair Targetting Aura B"] = {
185546,
185547,
185548,
185549,
},
["Chains of Despair Targetting Aura C"] = {
185550,
185551,
185552,
185553,
},
["Frénésie ensanglantée"] = {
185554,
265633,
},
["Bec étripeur"] = {
185557,
},
["Puissant balayage"] = {
185559,
326997,
},
["Antydas Nightcaller Interaction Tracking"] = {
185560,
},
["Salut éternel"] = {
185563,
185577,
},
["Donner le démarreur nitro-électrique"] = {
185564,
},
["Couteau empoisonné"] = {
185565,
291355,
},
["Conversation A"] = {
185566,
},
["Conversation B"] = {
185567,
},
["Conversation C"] = {
185568,
},
["Conversation D"] = {
185569,
},
["Conversation E"] = {
185570,
},
["Item - Paladin T18 Holy 4P Bonus"] = {
185571,
},
["Balise d’offrande"] = {
185576,
},
["Item - Paladin T18 Retribution 2P Bonus"] = {
185581,
},
["UnPause"] = {
185583,
},
["Réduire en bouillie"] = {
185586,
},
["Spéculoos de Sombrelune rassis"] = {
185587,
},
["Ratatiné"] = {
185588,
},
["Crabe coquille-fantôme"] = {
185591,
},
["Gateway Destruction Visual"] = {
185595,
},
["Canons des Flammes infernales"] = {
185596,
185597,
200461,
200463,
224955,
224957,
224959,
},
["Violente éruption"] = {
185598,
185599,
185600,
185602,
185608,
185612,
185617,
219913,
405375,
405383,
407507,
407775,
408992,
409004,
},
["Blorp"] = {
185601,
},
["Construction d’un destroyer"] = {
185603,
189658,
},
["Tir affaiblissant"] = {
185605,
},
["Pompe de cale"] = {
185606,
},
["Téléportation : épave du Brûleciel"] = {
185613,
},
["Maw of Nashal Alliance Outro"] = {
185614,
},
["Téléportation : épave de la flotte réprouvée"] = {
185615,
},
["Maw of Nashal Horde Outro"] = {
185616,
},
["Mort à Valhallas"] = {
185620,
185622,
},
["Amélioration de la Horde"] = {
185621,
228742,
},
["Amélioration de l’Alliance"] = {
185623,
228741,
228836,
},
["Dissipation de chaînes de désespoir"] = {
185624,
185629,
},
["Feindre la mort du guerrier"] = {
185627,
},
["Bombes de Malwick"] = {
185628,
186126,
},
["Espoir abandonné"] = {
185630,
},
["Vide rampant"] = {
185635,
207384,
314598,
314600,
314601,
1281635,
1281636,
},
["Coup de hampe de lance"] = {
185641,
},
["Wings of Liberty"] = {
185647,
},
["Item - Paladin T18 Retribution 4P Bonus"] = {
185648,
},
["Annulation d’attaque"] = {
185654,
},
["Pilote d'ailes de la liberté"] = {
185655,
},
["Annihilation de gangre-ombre"] = {
185656,
},
["En mêlée"] = {
185657,
189012,
},
["Scene: Val'kyr Rescue Player"] = {
185673,
185674,
},
["Item - Paladin T18 Protection 2P Bonus"] = {
185675,
},
["Sursis du vengeur"] = {
185676,
},
["Item - Paladin T18 Protection 4P Bonus"] = {
185677,
},
["Coup de bec furieux"] = {
185685,
188894,
},
["Dysfonctionnement matériel"] = {
185688,
},
["P4 Transform"] = {
185690,
190401,
},
["Imprégnation de bras"] = {
185691,
},
["Grosse fusée rouge"] = {
185696,
185697,
270276,
270277,
270278,
270279,
270281,
270282,
},
["Tranchage sanglant"] = {
185698,
},
["Braillement"] = {
185702,
},
["Filet citronné aux herbes"] = {
185703,
185704,
},
["Festin de Sombrelune fastueux"] = {
185705,
185706,
185707,
347524,
},
["Festin de poisson en croûte de sucre"] = {
185708,
185709,
185710,
347184,
},
["Flûte à coulisse de marin"] = {
185712,
},
["Dynamisation gangrenée"] = {
185713,
},
["Serres étripeuses"] = {
185715,
186319,
259836,
286313,
311811,
},
["Toujours plus de puissance !"] = {
185717,
},
["Trésors de Val’sharah"] = {
185719,
},
["Charge v2"] = {
185720,
},
["Enorme explosion gangrenée"] = {
185725,
},
["Inertie"] = {
185729,
185741,
198099,
198108,
201362,
261515,
261518,
261519,
261522,
261523,
322331,
375541,
427640,
427641,
1215159,
},
["Dispositif de transport improvisé"] = {
185730,
185731,
},
["Crise de colère"] = {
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
["Donner le signal aux bombardiers"] = {
185740,
185745,
185756,
},
["Event - Close to Gul'Dan"] = {
185744,
},
["Fixer le Gangrerayon"] = {
185747,
},
["Invocation de Skald"] = {
185749,
},
["Tank Add Exploit Protection"] = {
185753,
185754,
},
["Eternuement des Arcanes"] = {
185755,
},
["Invocation d’un bombardier"] = {
185760,
186131,
186139,
311398,
319344,
},
["Écrasement de mana"] = {
185761,
},
["Coup de pistolet"] = {
185763,
207820,
214779,
223933,
240073,
255966,
267241,
267452,
268229,
274253,
275000,
285167,
294934,
450550,
472566,
473199,
1257324,
},
["Mana imprégné"] = {
185765,
},
["Piège de mine - Gisement de gangreschiste"] = {
185768,
},
["Piège de mine - Veine de gangreschiste"] = {
185769,
},
["Piège de mine - Gangreschiste vivant"] = {
185770,
},
["Invocation de Rin’thissa"] = {
185772,
},
["Invocation de Lyrelle"] = {
185774,
},
["Invocation d’Ondri"] = {
185775,
},
["Créer une commande - Chantier naval - Destroyer"] = {
185781,
189246,
},
["Coup de poing enflammé"] = {
185782,
},
["Barrière de gangrerune"] = {
185783,
185784,
241082,
241083,
245939,
245940,
},
["Aura cible debout"] = {
185787,
},
["Appel sauvage"] = {
185789,
185791,
},
["Item - Warrior T18 Protection 2P Bonus"] = {
185796,
},
["Item - Warrior T18 Protection 4P Bonus"] = {
185797,
},
["Item - Warrior T18 Fury 2P Bonus"] = {
185798,
},
["Item - Warrior T18 Fury 4P Bonus"] = {
185799,
},
["Item - Warrior T18 Arms 2P Bonus"] = {
185800,
},
["Nova fantasmatique"] = {
185803,
187991,
},
["Item - Warrior T18 Arms 4P Bonus"] = {
185804,
},
["Item - Druid T18 Feral 2P Bonus"] = {
185805,
},
["Phase digestive"] = {
185807,
},
["Item - Druid T18 Feral 4P Bonus"] = {
185811,
},
["Item - Druid T18 Guardian 2P Bonus"] = {
185813,
},
["Item - Druid T18 Guardian 4P Bonus"] = {
185814,
},
["Banqueteur chic"] = {
185815,
185833,
185834,
185837,
},
["Heurt embrasé"] = {
185819,
185823,
227097,
},
["Trait massif surpuissant"] = {
185821,
185826,
185830,
191581,
},
["Immolé"] = {
185822,
202662,
},
["Arc flamboyant"] = {
185827,
},
["Brûlures"] = {
185829,
225813,
441558,
1253913,
},
["Coup de glaive surpuissant"] = {
185831,
185847,
},
["Construction d’un sous-marin"] = {
185842,
189660,
},
["Armure de marée"] = {
185843,
},
["Créer une commande - Chantier naval - Sous-marin"] = {
185844,
189226,
},
["Transformation : cerf de Malfurion"] = {
185846,
},
["Déferlante écrasante"] = {
185850,
185851,
185853,
212113,
212195,
212197,
212199,
212200,
},
["Bombe cauchemardesque"] = {
185854,
194450,
194456,
},
["Repoussement explosif"] = {
185859,
381991,
387654,
},
["Explosion de la citadelle démoniaque"] = {
185860,
188746,
},
["Enter Icecrown Credit"] = {
185861,
},
["Faim de mana"] = {
185862,
185863,
185864,
},
["Soif de mana"] = {
185868,
},
["Téléportation au Trône"] = {
185869,
},
["Rugissement décharné"] = {
185870,
},
["Item - Shaman T18 Enhancement 2P Bonus"] = {
185871,
},
["Item - Shaman T18 Enhancement 4P Bonus"] = {
185872,
},
["Item - Shaman T18 Restoration 2P Bonus"] = {
185873,
},
["Item - Shaman T18 Restoration 4P Bonus"] = {
185874,
},
["Item - Shaman T18 Elemental 2P Bonus"] = {
185880,
},
["Item - Shaman T18 Elemental 4P Bonus"] = {
185881,
},
["Item - Warlock T18 Affliction 2P Bonus"] = {
185882,
},
["Item - Warlock T18 Affliction 4P Bonus"] = {
185883,
},
["Item - Warlock T18 Demonology 2P Bonus"] = {
185884,
},
["Ordre de Fielsang"] = {
185898,
185899,
},
["Malédiction de rapetissement"] = {
185900,
246325,
},
["Mise hors service"] = {
185904,
201919,
203297,
206722,
235820,
240933,
251684,
322744,
1247229,
},
["Monde brûlé"] = {
185906,
},
["Mission accomplie"] = {
185907,
186143,
186169,
187300,
187316,
187317,
188386,
188490,
188753,
191660,
191692,
191693,
191694,
192238,
192689,
192692,
192693,
192697,
192698,
192700,
192704,
192707,
192712,
193689,
198172,
200877,
200968,
201168,
201170,
201281,
202733,
204549,
204553,
373601,
},
["Insanité 1"] = {
185908,
},
["Insanité 2"] = {
185909,
},
["Insanité 3"] = {
185910,
},
["Insanité 4"] = {
185911,
},
["Chantier naval du fief"] = {
185915,
186007,
},
["Brassards en soie tissée"] = {
185918,
185934,
185942,
},
["Cordelière en soie tissée"] = {
185919,
185935,
185943,
},
["Épaulettes en soie tissée"] = {
185920,
185936,
185944,
},
["Culotte en soie tissée"] = {
185921,
185937,
186020,
208353,
},
["Chaperon en soie tissée"] = {
185922,
185938,
186023,
208351,
},
["Gants en soie tissée"] = {
185923,
185939,
186022,
208350,
},
["Mules en soie tissée"] = {
185924,
185940,
186021,
208352,
},
["Robe en soie tissée"] = {
185925,
185941,
185945,
},
["Brassards en soie tissée imprégnée"] = {
185926,
185946,
185954,
186029,
},
["Cordelière en soie tissée imprégnée"] = {
185927,
185947,
185955,
186031,
},
["Épaulettes en soie tissée imprégnée"] = {
185928,
185948,
185956,
186032,
},
["Culotte en soie tissée imprégnée"] = {
185929,
185949,
185957,
186033,
186611,
},
["Chaperon en soie tissée imprégnée"] = {
185930,
185950,
185958,
186034,
},
["Gants en soie tissée imprégnée"] = {
185931,
185951,
185959,
186035,
186603,
},
["Mules en soie tissée imprégnée"] = {
185932,
185952,
185960,
186036,
},
["Robe en soie tissée imprégnée"] = {
185933,
185953,
185961,
186037,
186623,
},
["Soie tissée imprégnée"] = {
185962,
},
["Item - Warlock T18 Demonology 4P Bonus"] = {
185964,
},
["Item - Warlock T18 Destruction 2P Bonus"] = {
185965,
},
["Item - Warlock T18 Destruction 4P Bonus"] = {
185967,
},
["Flèche de lumière"] = {
185968,
185975,
186345,
232605,
},
["Item - Mage T18 Frost 2P Bonus"] = {
185969,
},
["Chaînes de soumission"] = {
185970,
185972,
},
["Item - Mage T18 Frost 4P Bonus"] = {
185971,
},
["Éclair de l’orbe de défense titan"] = {
185974,
},
["Vulnérabilité de bombe incendiaire"] = {
185978,
},
["Égide cauchemardesque"] = {
185981,
},
["Robustesse sang-lié"] = {
185982,
449701,
},
["Cosmetic - Citadel Vortex"] = {
185983,
},
["Tremblements caverneux"] = {
185985,
185986,
},
["Heurt fissurant"] = {
185990,
185992,
235927,
235956,
238627,
369335,
388310,
392364,
392365,
1259111,
1259112,
1259115,
},
["Illusions fantasmatiques"] = {
185993,
},
["Docks Conversation (Horde)"] = {
185994,
},
["Arc béni"] = {
185998,
},
["Black Rook Micro Boss Fight Conversation 01"] = {
186003,
},
["Digest Screen Effect"] = {
186004,
},
["Elimination des faiblesses"] = {
186009,
},
["Jeter la décoction instable"] = {
186010,
},
["Docks Conversation (Ally)"] = {
186011,
},
["Chaos soudain"] = {
186013,
},
["Initiation au tissage de la soie"] = {
186017,
},
["Tissage de la soie pour débutants"] = {
186018,
},
["Tissage de la soie intermédiaire"] = {
186019,
186351,
},
["Tissage de la soie avancé"] = {
186025,
},
["Initiation à la confection de soie tissée imprégnée"] = {
186028,
186587,
},
["Cri d’intro d’Arganoth"] = {
186030,
},
["Confection de soie tissée imprégnée avancée"] = {
186038,
},
["Portail d’accès de la Couronne de glace"] = {
186039,
191275,
},
["Encounter Botanist TRACKING AURA"] = {
186043,
},
["Chakram solaire"] = {
186044,
186045,
186046,
309059,
309060,
401140,
},
["Avertissement de Flèche pestiférée"] = {
186047,
},
["Sorcery and Suction Area Trigger"] = {
186050,
},
["Vide terrassant"] = {
186051,
186063,
186896,
},
["Marque la cible"] = {
186052,
300618,
416112,
},
["Claquement de pince"] = {
186054,
186055,
271482,
271483,
276165,
276771,
298029,
445704,
445705,
445745,
445746,
},
["[INUTILISÉ]Invocation de représentants"] = {
186056,
},
["Gargouille : tuez-moi"] = {
186058,
},
["Random Circumference Point Meat"] = {
186066,
},
["Random Circumference Point TJ Large Rock C03"] = {
186067,
},
["Souffle de Sénégos"] = {
186071,
186074,
186078,
186120,
},
["Gangreroussi"] = {
186073,
},
["Invocation de représentants"] = {
186075,
},
["Brûlure de vie"] = {
186081,
},
["Champion de Sénégos"] = {
186083,
},
["Branche de Nordrassil"] = {
186087,
},
["Pelisse en soie tissée"] = {
186091,
},
["Cape ornée en soie tissée"] = {
186094,
},
["Chape en soie tissée"] = {
186097,
},
["Drapé en soie tissée"] = {
186100,
},
["Pelisse en soie tissée imprégnée"] = {
186106,
186107,
186108,
},
["Cape ornée en soie tissée imprégnée"] = {
186109,
186110,
186111,
},
["Chape en soie tissée imprégnée"] = {
186112,
186113,
186114,
},
["Drapé en soie tissée imprégnée"] = {
186115,
186116,
186117,
},
["Plague Bomb Visual"] = {
186119,
186121,
},
["Ordre : Tue !"] = {
186122,
186125,
274121,
},
["Damage Tracker Aura"] = {
186133,
},
["Touché par la magie gangrenée"] = {
186134,
217009,
236622,
},
["Ordre : Charge !"] = {
186136,
186137,
186140,
216158,
216245,
216253,
216254,
216276,
},
["Cosmetic Explosion 01"] = {
186145,
186147,
},
["Cosmetic Explosion 02"] = {
186146,
},
["Purge de l’âme"] = {
186158,
},
["Invocation de chauve-souris putride"] = {
186164,
},
["Item - Mage T18 Arcane 4P Bonus"] = {
186165,
},
["Item - Mage T18 Arcane 2P Bonus"] = {
186166,
},
["Item - Mage T18 Fire 2P Bonus"] = {
186167,
},
["Item - Mage T18 Fire 4P Bonus"] = {
186168,
},
["Envol d’Icare"] = {
186170,
},
["Invocation de phénix"] = {
186181,
328739,
},
["Item - Rogue T18 Assassination 2P Bonus"] = {
186182,
},
["AI Brain - AI Need - Add Need (Override Points)"] = {
186184,
},
["Sacrifice démoniaque"] = {
186185,
186187,
186188,
186197,
},
["Intro de scénario du Temple d’Elune"] = {
186186,
},
["Morsure cinglante"] = {
186189,
195105,
312542,
},
["Hurlement d’interruption"] = {
186190,
471643,
},
["Entaille de carnage"] = {
186191,
210013,
},
["Aura de vision"] = {
186196,
186425,
188521,
188709,
191575,
191576,
},
["Glyphe d’ascendance"] = {
186199,
186200,
186201,
},
["Les lames du prince déchu"] = {
186202,
190435,
190789,
201217,
},
["Récupération des Lames jumelles de Deuillegivre"] = {
186203,
186209,
},
["Quoi encore : conversation"] = {
186210,
},
["DEBUG - 25 Demon Points"] = {
186212,
},
["Le diablotin tient la gemme"] = {
186213,
},
["Impact gangrené"] = {
186214,
186216,
197613,
197624,
206433,
208426,
423087,
423093,
423097,
},
["Créer une commande - Chantier naval - Porte-nefs"] = {
186219,
},
["Créer une commande - Chantier naval - Navire de transport"] = {
186220,
},
["Créer une commande - Chantier naval - Cuirassé"] = {
186221,
189228,
},
["Construction d’un cuirassé"] = {
186222,
189659,
},
["Construction d’un navire de transport"] = {
186223,
},
["Construction d’un porte-nefs"] = {
186225,
},
["Feu violent"] = {
186227,
186237,
258785,
260873,
},
["Hyper-charge"] = {
186229,
},
["Mod Scale 50-150%"] = {
186243,
},
["Evènement : Marques apogides"] = {
186255,
},
["Lien ténébreux"] = {
186262,
186273,
},
["Aspect de la tortue"] = {
186265,
210761,
437461,
},
["Fel Drill Beam"] = {
186266,
},
["Dummy AoE"] = {
186275,
192420,
209465,
245606,
258472,
273517,
306007,
306072,
},
["Item - Rogue T18 Assassination 4P Bonus"] = {
186277,
},
["Item - Rogue T18 Subtlety 2P Bonus"] = {
186278,
},
["Item - Rogue T18 Subtlety 4P Bonus"] = {
186279,
},
["Item - Rogue T18 Combat 2P Bonus"] = {
186285,
},
["Summon Cosmetic Botanist Darkgrove"] = {
186287,
},
["Item - Rogue T18 Combat 4P Bonus"] = {
186288,
},
["Aspect de l’aigle"] = {
186289,
},
["Le tailleur rebelle : conversation"] = {
186291,
},
["Le tailleur rebelle : conversation finale"] = {
186297,
},
["Item - Priest T18 Holy 2P Bonus"] = {
186298,
},
["Déluge de plumes"] = {
186301,
186303,
186306,
186307,
186308,
286315,
286316,
286317,
286319,
286320,
311812,
311813,
311814,
311815,
311816,
},
["Morsure putréfiante"] = {
186302,
228571,
260138,
277037,
},
["Loup redoutable infernal"] = {
186305,
},
["Voir Tiffany Kartier à l’œuvre"] = {
186311,
},
["Marque de rédemption apogide"] = {
186312,
189899,
},
["Testcast Felfire"] = {
186315,
186317,
},
["Grand maître de l'arène"] = {
186318,
},
["Marcheur du bosquet"] = {
186320,
},
["Robustesse du champion"] = {
186323,
},
["Toucher de la Nature"] = {
186324,
186329,
186330,
186331,
},
["Diligence du champion"] = {
186325,
},
["On Fire"] = {
186326,
},
["Trait saumâtre"] = {
186327,
228373,
228868,
257063,
272016,
278433,
299781,
356843,
},
["Botanist Darkgrove Despawn FX"] = {
186328,
},
["Afflux de Vide"] = {
186333,
250801,
250802,
250803,
250804,
404152,
404154,
404231,
410644,
410710,
438625,
438629,
438633,
438634,
438636,
438637,
438638,
438639,
438641,
438643,
438644,
438645,
438646,
438688,
438689,
438690,
438691,
438692,
438693,
438694,
438695,
438697,
438698,
438700,
438701,
450077,
450078,
450079,
450080,
450081,
465438,
465439,
465440,
467007,
1221889,
1243637,
1243641,
1246160,
1246161,
},
["Champion honoré"] = {
186334,
},
["Invocation de Lyndras"] = {
186335,
186359,
186392,
186405,
},
["Generic - Instakill Self"] = {
186336,
},
["Esprit impie"] = {
186337,
},
["Ashran Mine Event Turnin Spell"] = {
186340,
},
["Event - Enter Combat with Gorefiend"] = {
186341,
189903,
},
["Sabre d’abordage rouillé"] = {
186343,
},
["Choc de marée"] = {
186344,
286992,
286994,
388540,
455277,
464761,
471181,
},
["Chaîne d’ancre"] = {
186346,
346547,
},
["Courroux de Gul’dan"] = {
186348,
186362,
186374,
},
["Tome of Chaos Visual"] = {
186349,
},
["Create Turnin Area Trigger"] = {
186353,
},
["Ashran Mine Event Turnin NPC Cast"] = {
186354,
},
["Explosion du Brûleciel"] = {
186355,
},
["Emprise gangrenée"] = {
186357,
},
["Cosmetic Explosion 03"] = {
186361,
},
["Lame circulaire"] = {
186365,
},
["Reprise de la prière"] = {
186367,
},
["Marque de changement"] = {
186370,
186372,
224392,
},
["AI Brain - AI Advert - Add Advertisement (Override Points)"] = {
186373,
},
["AI Brain - AI Advert - Remove Advertisement (Override Points)"] = {
186375,
},
["Item - Priest T18 Holy 4P Bonus"] = {
186378,
},
["Summoner Encounter Grid Fill"] = {
186379,
},
["Toxine léthargique"] = {
186380,
196058,
},
["Toxine engourdissante"] = {
186381,
196060,
275081,
},
["Restaurer l’équilibre"] = {
186385,
},
["Tir détonant"] = {
186387,
205439,
224729,
238559,
256707,
},
["Sacoche en soie tissée"] = {
186388,
186390,
186391,
},
["Lames du prince déchu"] = {
186389,
192436,
192437,
197962,
},
["Fleurs de G’Hanir"] = {
186393,
},
["Rayon pentagramme gangrené"] = {
186394,
},
["Persévérance"] = {
186396,
300573,
300575,
300576,
300577,
308443,
312927,
312928,
362479,
395134,
1251406,
1251407,
},
["Cosmetic - SitGround (Breakable)"] = {
186399,
},
["Signe apogide"] = {
186400,
},
["Signe du tirailleur"] = {
186401,
},
["Graines de vie"] = {
186402,
},
["Signe de combat"] = {
186403,
},
["Signe de l’émissaire"] = {
186404,
225788,
415451,
},
["Signe de la bestiole"] = {
186406,
},
["Wrath of Gul'dan Visual"] = {
186408,
},
["Equarrissage"] = {
186409,
},
["Morsure immobilisante"] = {
186410,
186647,
},
["Préservation de portail"] = {
186411,
},
["Warrior Fake Death Kill Credit"] = {
186412,
},
["Cosmetic - EmoteEat (Breakable)"] = {
186413,
},
["Brasier tourbillonnant"] = {
186414,
186415,
186416,
},
["Appel du roi sans nom"] = {
186417,
186418,
186419,
186420,
186421,
},
["[UNUSED]Fake Warrior Death"] = {
186422,
},
["Commandement de la Légion : tuer !"] = {
186423,
},
["Invocation de l’écuyer d’Argent"] = {
186424,
},
["Téléportation des joueurs à la victoire"] = {
186426,
},
["Invulnérabilité chaotique"] = {
186427,
},
["Supprimer le cumul du bouclier"] = {
186428,
},
["Indicateur de saut"] = {
186430,
186431,
186432,
186434,
186435,
186436,
},
["Malédiction sans nom"] = {
186437,
},
["Cosmetic - EmoteWork (Breakable)"] = {
186438,
},
["Command Ship Cosmetic"] = {
186442,
},
["Phase aérienne"] = {
186443,
},
["Vomissure répugnante"] = {
186446,
},
["Jaina Crystal Hint Conversation"] = {
186447,
},
["Rafale de gangrebrasier"] = {
186448,
186453,
},
["Cordana's Glaive Visual"] = {
186451,
},
["Energize Visual"] = {
186465,
},
["Encre poisseuse"] = {
186468,
},
["Barrage de canons du Brûleciel - droite"] = {
186473,
},
["Créature invoquée - Intro du Dieu-Roi"] = {
186475,
},
["Déluge d’acier"] = {
186476,
277039,
455896,
},
["Item - Priest T18 Discipline 2P Bonus"] = {
186477,
},
["Aveuglement gangrené"] = {
186481,
},
["Permanent Feign Death (50 yds AoE, Stun, Untrackable, ImmunePC, ImmuneNPC)"] = {
186482,
},
["Barrage de canons du Brûleciel - gauche, raté"] = {
186483,
},
["Cosmetic - Fel Fire"] = {
186484,
209797,
},
["Check Quest Progress"] = {
186487,
},
["Entaille écrasante"] = {
186488,
247181,
277481,
277922,
320866,
320959,
320960,
320966,
1283402,
},
["Chaînes de gangrène"] = {
186490,
186491,
186500,
186504,
},
["Item - Priest T18 Discipline 4P Bonus"] = {
186492,
},
["Lanceur de glaives"] = {
186495,
},
["Tracking Quest - Complete Quest \"God King Intro\""] = {
186498,
},
["Barrage de canons du Brûleciel - gauche"] = {
186502,
},
["Barrage de canons du Brûleciel - droite, raté"] = {
186503,
},
["Explosion de charge"] = {
186513,
203706,
241984,
},
["Ensemble en soie tissée"] = {
186514,
},
["Placage à l’épaule"] = {
186516,
217030,
294337,
294339,
},
["Tir de baliste"] = {
186519,
186520,
197012,
197025,
205754,
205767,
225910,
225913,
225955,
1227901,
1266332,
1266387,
},
["Totem pétrifiant"] = {
186522,
202108,
226371,
},
["Matérialiser la population draeneï"] = {
186525,
},
["Pointe funeste explosive"] = {
186526,
},
["Gueule de Nashal, intro de l’Alliance"] = {
186528,
},
["Houle saumâtre"] = {
186529,
186531,
186536,
},
["Planeur bringuebalant"] = {
186530,
},
["Orbe gangrené"] = {
186532,
189951,
208275,
226219,
226220,
245266,
},
["Nuage pétrifiant"] = {
186533,
186576,
470556,
},
["Area Trigger Scale Test - MRN"] = {
186535,
},
["Lame empoisonnée de gangrène"] = {
186541,
},
["Poison gangrené"] = {
186542,
188189,
205096,
},
["Vomissement de flammes"] = {
186545,
186883,
186887,
188101,
188103,
188888,
},
["Lutin chardofeuille chevauchant un dragon"] = {
186548,
},
["Summon Yotnar - Aggramar's Vault - Yotnar Enters Vault"] = {
186550,
},
["Maintien de l’invocation : Sylvanas"] = {
186552,
},
["Ame de brume"] = {
186553,
188271,
217140,
},
["Déterrement de relique"] = {
186556,
},
["Annulation de l’invocation de Sylvanas"] = {
186557,
},
["Imprégnation d’effroi"] = {
186558,
},
["Consumer la magie"] = {
186562,
189215,
},
["Crédit de métier à tisser"] = {
186564,
},
["Ame vrykule"] = {
186565,
186567,
186568,
},
["Plier le genou"] = {
186566,
186804,
},
["Permanent Feign Death (Burned, Fel)"] = {
186571,
236130,
},
["Étourdissement (à genoux)"] = {
186573,
},
["Libération de survivant"] = {
186585,
},
["Le métier à tisser régalien : conversation finale"] = {
186586,
},
["Gangrechaînes"] = {
186589,
232717,
},
["Lancer de sable enchanté"] = {
186592,
},
["Cosmetic - Fel Chain to demon"] = {
186595,
},
["Saut au milieu"] = {
186597,
},
["Bottom of Cliff Conversation"] = {
186598,
},
["Explosion putréfiée"] = {
186599,
186600,
186601,
186602,
332431,
},
["Canaliser"] = {
186605,
186606,
186607,
186613,
186614,
186615,
186617,
186618,
186619,
187839,
187840,
187841,
187842,
187843,
187844,
187845,
187846,
187847,
187848,
187849,
187850,
187851,
187852,
187853,
187854,
187855,
187856,
187960,
187961,
187963,
252628,
261393,
271070,
274175,
274638,
331173,
331182,
331235,
334268,
},
["Fracture de pierre"] = {
186608,
215350,
},
["Charogne putréfiée"] = {
186609,
186610,
186612,
},
["Obscurité affaiblissante"] = {
186620,
186622,
},
["Domination d’A’shran : hebdomadaire"] = {
186626,
186829,
190538,
190539,
},
["Ouverture de la pierre gardienne"] = {
186628,
},
["Drain Summoners Visual"] = {
186632,
},
["Mrrgrl !"] = {
186636,
},
["Grrlmmggr…"] = {
186637,
},
["Vilaines grosses dents tranchantes"] = {
186639,
277077,
},
["Bombe incendiaire à mèche courte"] = {
186652,
186660,
},
["Mythic Add Timer"] = {
186659,
},
["Cœur d'Argus"] = {
186662,
},
["Flammes d'Argus"] = {
186663,
216465,
216685,
248652,
253097,
},
["Infection chancreuse"] = {
186665,
},
["Bombe incendiaire enflammée"] = {
186666,
186667,
},
["Appel à l’aide"] = {
186668,
218535,
292217,
299784,
299903,
325716,
330039,
338471,
342378,
364986,
444808,
444836,
444918,
445126,
445312,
448251,
449830,
449837,
463103,
463110,
1227400,
1305655,
1305716,
1318983,
},
["Porter"] = {
186669,
186677,
186678,
360356,
368497,
369324,
1303023,
1303507,
},
["Lighting Storm - Aggramar's Vault \"Quest Accepted\""] = {
186670,
},
["Vol vers le bastion Gangrâme"] = {
186671,
186709,
227214,
227218,
},
["Poser"] = {
186672,
285498,
285683,
285711,
290293,
356358,
426814,
},
["Test Teleport"] = {
186673,
},
["Impact sismique"] = {
186674,
454875,
454889,
454891,
},
["Bombe incendiaire réactive"] = {
186676,
186684,
},
["Saut réactif"] = {
186680,
},
["Destruction réactive"] = {
186681,
},
["Glaives de guerre"] = {
186685,
195304,
},
["Affaiblissement supérieur"] = {
186687,
},
["Gobelours mangeant un oiseau"] = {
186690,
},
["Tanaan Wave Event: Summon Scene 1"] = {
186698,
},
["Cristal transparent"] = {
186703,
},
["Béni par K’ara"] = {
186708,
},
["Sac de peste"] = {
186725,
204400,
342850,
},
["Blessures ouvertes"] = {
186730,
197381,
},
["Forcer la couture"] = {
186732,
},
["Robe artisanale en soie tissée"] = {
186738,
},
["Jugement de Porte-Cendres"] = {
186742,
186743,
186744,
186753,
186759,
},
["Brûler la cache de peste"] = {
186745,
186746,
186747,
186748,
},
["Renforcement élémentaire"] = {
186756,
263487,
303320,
303322,
352985,
},
["Lancer la scène du client : explosion du camp CD"] = {
186760,
},
["Robe en soie tissée brochée de runes"] = {
186763,
},
["Brassards en soie tissée brochés de runes"] = {
186764,
},
["Domination d’A’shran : répétable"] = {
186765,
186830,
190540,
190541,
},
["Holloway Event Tracking Aura"] = {
186769,
},
["Bassin des âmes"] = {
186770,
},
["DH Camp Explosion (Event)"] = {
186771,
},
["Influence démoniaque"] = {
186772,
186774,
186891,
187696,
187783,
192174,
},
["Gorebound Spirit Cosmetics"] = {
186776,
},
["Rayon d’ombre"] = {
186781,
320014,
331765,
},
["Matérialiser la population orque"] = {
186782,
},
["Regard d’affliction"] = {
186783,
186785,
},
["Forcecast - Summon Hawk (Holder of Giant Eyes)"] = {
186784,
},
["Écho du généralissime"] = {
186788,
186800,
186802,
186811,
186825,
186878,
186902,
},
["Ashran Kill Quest"] = {
186789,
186806,
190536,
190537,
},
["Robe en soie tissée basique"] = {
186799,
},
["Robe en soie tissée brodée"] = {
186801,
},
["Sac artisanal en soie tissée"] = {
186803,
},
["Bénédiction de Draenor"] = {
186809,
},
["Double coup de poing"] = {
186814,
324779,
324781,
351972,
351975,
},
["Target Filter Aura"] = {
186817,
},
["Collecte d’âmes"] = {
186819,
186910,
186913,
},
["Conversation"] = {
186822,
186823,
186824,
186832,
186834,
195173,
195174,
195180,
195190,
195192,
195193,
195194,
195195,
195196,
195198,
195199,
195200,
195201,
195202,
195203,
195204,
195205,
195206,
195207,
195210,
195211,
195229,
195261,
195262,
195274,
195275,
195276,
195277,
195278,
195280,
195281,
195414,
195466,
195469,
195496,
195522,
195524,
195563,
195565,
195569,
195629,
195788,
195887,
195889,
195890,
195891,
195892,
195946,
195951,
195952,
195953,
195954,
195955,
195956,
195957,
195958,
195960,
195961,
195963,
195964,
195965,
195966,
195967,
195968,
195969,
195971,
195972,
195973,
195976,
195977,
195979,
195980,
195981,
195982,
196109,
196110,
196112,
196113,
196119,
196124,
196139,
196140,
196141,
196165,
196377,
196378,
197402,
197580,
197583,
197592,
197658,
197659,
197660,
197661,
197662,
197663,
197664,
197668,
197675,
197837,
197838,
197840,
197841,
197842,
199066,
199068,
199069,
199070,
199071,
199072,
199073,
199074,
199076,
199077,
199078,
199079,
199080,
199211,
199218,
199222,
199225,
199244,
199320,
199321,
199322,
199323,
199493,
199588,
199611,
199628,
199633,
199634,
199636,
199647,
199648,
199669,
199670,
199729,
199730,
199731,
199732,
199733,
199774,
199924,
199925,
199926,
199927,
199928,
199929,
199930,
199931,
199933,
199934,
199936,
199937,
199938,
199939,
199940,
199941,
199943,
199945,
199946,
199947,
199949,
199950,
200012,
200118,
200119,
200120,
200121,
200123,
200124,
200125,
200130,
200131,
200132,
200133,
200140,
200142,
200233,
200234,
200235,
200455,
200519,
201650,
203291,
203989,
204941,
205328,
209578,
209822,
209823,
213487,
213493,
213514,
214091,
214094,
214100,
214296,
214300,
214703,
214710,
216382,
216383,
216386,
216388,
216390,
216392,
216393,
216394,
216395,
216396,
216398,
216399,
216400,
216401,
216402,
220325,
220327,
220328,
220329,
220330,
220331,
220337,
220338,
220339,
220341,
220342,
220343,
220344,
220346,
220347,
220348,
220349,
220350,
223706,
223788,
223789,
223790,
223791,
223792,
223793,
223794,
223795,
223796,
223797,
223798,
223987,
224010,
224193,
224217,
224287,
224294,
224296,
226428,
226429,
226430,
226431,
226432,
226433,
226434,
226435,
226436,
226437,
226438,
226439,
226462,
226463,
226464,
226466,
226468,
226470,
226472,
226473,
226474,
226475,
226476,
226477,
226517,
226518,
226519,
226520,
226521,
226522,
226532,
226534,
226537,
226539,
226541,
226542,
226543,
226544,
226546,
226547,
226548,
226549,
226551,
226554,
226556,
226559,
226561,
226563,
226597,
226598,
226602,
226604,
226606,
226609,
226612,
226614,
226616,
226617,
226620,
226623,
226628,
226630,
226631,
226632,
226664,
226665,
226671,
226672,
226673,
226674,
226675,
226676,
227746,
228496,
229494,
229671,
230012,
231195,
231253,
231496,
232264,
233529,
233992,
234447,
234448,
234692,
235835,
236552,
236554,
236557,
236620,
236625,
236785,
236787,
236789,
237193,
237212,
237213,
237697,
237698,
237699,
237700,
237860,
237958,
237959,
237960,
237961,
237962,
237963,
237964,
237965,
237966,
237967,
237968,
237969,
237970,
237971,
237972,
237973,
237975,
237977,
237978,
237979,
237980,
237981,
237982,
237983,
237984,
237985,
237986,
237987,
237988,
237989,
237990,
237991,
238010,
238011,
238487,
238488,
239064,
239065,
239074,
239075,
240021,
240024,
240044,
240049,
240053,
240056,
240057,
240058,
240060,
241439,
242336,
242337,
242338,
242339,
242340,
242342,
242349,
242354,
243494,
244109,
244116,
244889,
245043,
245116,
245117,
246802,
246987,
246988,
246990,
247822,
247823,
247824,
248282,
248283,
248284,
248285,
248286,
248287,
248431,
248432,
248433,
248434,
248994,
250094,
250129,
250180,
250181,
250518,
250561,
250562,
250563,
250564,
250565,
250566,
250667,
250668,
250920,
250972,
251066,
251099,
251194,
251214,
251250,
251252,
251255,
251256,
251343,
251348,
251950,
251951,
252058,
252059,
252069,
252079,
252081,
252160,
252161,
252218,
252223,
252224,
252225,
252226,
252227,
252228,
252229,
252332,
252333,
252466,
252467,
252491,
252492,
252604,
252805,
252806,
252807,
252808,
252809,
252810,
252811,
252812,
252813,
252814,
252815,
252816,
252817,
252818,
252819,
252820,
252821,
252822,
252823,
252824,
252825,
252826,
252898,
252899,
252900,
252901,
252999,
253225,
253315,
253316,
253388,
253389,
253392,
253393,
253637,
253638,
253792,
253800,
253811,
253812,
253835,
253836,
254520,
254522,
254524,
254525,
254526,
254527,
254528,
254529,
254530,
254531,
255003,
255766,
255823,
255962,
256541,
256839,
256840,
256844,
256904,
256905,
256906,
256907,
256908,
258350,
258542,
259238,
259636,
259637,
259638,
259639,
259640,
259641,
259642,
259643,
259644,
259645,
259646,
259647,
259648,
259649,
259650,
259651,
259652,
259653,
259987,
260423,
260429,
260435,
260436,
260437,
260438,
260637,
260862,
260863,
261408,
261449,
261450,
261451,
261452,
261453,
261454,
261455,
261456,
261493,
261494,
261495,
262179,
262180,
262181,
263044,
263045,
263047,
263048,
263061,
263062,
263131,
263132,
263161,
263162,
263230,
263233,
263298,
263300,
263387,
263388,
263456,
263457,
263507,
263508,
263602,
263605,
263650,
263651,
263689,
263693,
263694,
263695,
263711,
263712,
263727,
263728,
263731,
263732,
263735,
263736,
263737,
263738,
263756,
263757,
263787,
263788,
263836,
263837,
264041,
264042,
264196,
264197,
264269,
264272,
264291,
264292,
264293,
264371,
264372,
264424,
264425,
264553,
264601,
264602,
264695,
264696,
264707,
264716,
264717,
264718,
264719,
264721,
264722,
264723,
264724,
264726,
264727,
264728,
264729,
264781,
264782,
264808,
264809,
264822,
264824,
264850,
264851,
264932,
264933,
264934,
265058,
265059,
265406,
265603,
265619,
265696,
265697,
265795,
265796,
267123,
267124,
267125,
267126,
267151,
267352,
267353,
267363,
267365,
267698,
267708,
267709,
267710,
267711,
267712,
267713,
267714,
267715,
267716,
267717,
267718,
267719,
267720,
267721,
267722,
267723,
267724,
267726,
267727,
267728,
267729,
267730,
267731,
267732,
267733,
267734,
267735,
267736,
267737,
267738,
267739,
267740,
267741,
267742,
267743,
267744,
267745,
267746,
267747,
267748,
267749,
267750,
267751,
267752,
267753,
267754,
267755,
267756,
267757,
267767,
267829,
267946,
268090,
268092,
268093,
268097,
268098,
268100,
268102,
268104,
268105,
268106,
268107,
268108,
268109,
268110,
268111,
268112,
268113,
268114,
268115,
268116,
268117,
268118,
268119,
268120,
268121,
268123,
268124,
268132,
268133,
268134,
268135,
268136,
268137,
268138,
268139,
268141,
268142,
268143,
268145,
268146,
268147,
268149,
268150,
268151,
268152,
268154,
268155,
268156,
268157,
268159,
268160,
268161,
268162,
268163,
268164,
268181,
268182,
268189,
268190,
268318,
268319,
268320,
268321,
268323,
268324,
268325,
268326,
268327,
268328,
268367,
268368,
268379,
268380,
268404,
268406,
268445,
268449,
268453,
268454,
268455,
268456,
268487,
268488,
268588,
268601,
268606,
268614,
268628,
268630,
268633,
268635,
268687,
268688,
268821,
268822,
269012,
269014,
269158,
269159,
269488,
269489,
270712,
270715,
270716,
270725,
270726,
270728,
270729,
270730,
270731,
270732,
270733,
270735,
270736,
270737,
270738,
270739,
270740,
270741,
270743,
270744,
270745,
270746,
270747,
270748,
270749,
270750,
270751,
270752,
270753,
270754,
270755,
270761,
270762,
270763,
270764,
270765,
270766,
270768,
270769,
270770,
270771,
270772,
270773,
270774,
270775,
270776,
270777,
270778,
270779,
270780,
270781,
270782,
270783,
270784,
270786,
270787,
270788,
270789,
270790,
270791,
270792,
270793,
270794,
270795,
270796,
270797,
270798,
270799,
270800,
270801,
270802,
270803,
270805,
270806,
270807,
270821,
270822,
270840,
270847,
270848,
270849,
270850,
270851,
270852,
270853,
270854,
270855,
270856,
270857,
270858,
270859,
270860,
270861,
270862,
270863,
270864,
270880,
270883,
270884,
270906,
270907,
270909,
270911,
270912,
270913,
270914,
270915,
270916,
270917,
270918,
270919,
271081,
271082,
271085,
271086,
271088,
271089,
271090,
271091,
271235,
271236,
271469,
271470,
271471,
271472,
271473,
271474,
271475,
271476,
271477,
271478,
271506,
271507,
271512,
271513,
271514,
271515,
271516,
271517,
271521,
271522,
271523,
271524,
271525,
272198,
272199,
273442,
273582,
273584,
273585,
273586,
273588,
273589,
273590,
273591,
273592,
273593,
273594,
273595,
273596,
273648,
273649,
273722,
273723,
273879,
273880,
273881,
273882,
273894,
273925,
273926,
273928,
273929,
274622,
274640,
274641,
274666,
274667,
274668,
274669,
274670,
274672,
274673,
274674,
274675,
274677,
274678,
274679,
274681,
274863,
274864,
274865,
274866,
274867,
274868,
274869,
274870,
274871,
274872,
274873,
274874,
274875,
274876,
274877,
274878,
274879,
274880,
274881,
274882,
274883,
274884,
275075,
275938,
275939,
275941,
275942,
275943,
275944,
275945,
275946,
275947,
275948,
275949,
275950,
275951,
275952,
278238,
278451,
278453,
278586,
278590,
279188,
279192,
279279,
279280,
279625,
279627,
281500,
281645,
281646,
281647,
281649,
281693,
281697,
281967,
281972,
282639,
282640,
282641,
282643,
282644,
282645,
282646,
282647,
282648,
282649,
282650,
282651,
282652,
282653,
282654,
282655,
282656,
282657,
282658,
282659,
282660,
282661,
283115,
283116,
283119,
283120,
283154,
283155,
283355,
283356,
283568,
283569,
283702,
283703,
283820,
283821,
283822,
283872,
283873,
283874,
283875,
284303,
284304,
284531,
284533,
284535,
284536,
284537,
284538,
284539,
284541,
284574,
284575,
285102,
285103,
285104,
285105,
285106,
285107,
285108,
285109,
285110,
285111,
285112,
285113,
285114,
285115,
285116,
285117,
285119,
285121,
285122,
285123,
285129,
285130,
285131,
285132,
285133,
286013,
286014,
286303,
286507,
286513,
286678,
286679,
287008,
287010,
287012,
287013,
287014,
287018,
287019,
287022,
287023,
287029,
287031,
287032,
287077,
287078,
287148,
287248,
287422,
287426,
287489,
287555,
287577,
287584,
287618,
287628,
287842,
287856,
287857,
287858,
287985,
288003,
288367,
288762,
288805,
288886,
289008,
289010,
289020,
289029,
289046,
289049,
289056,
289227,
289231,
289309,
292546,
292548,
292549,
292554,
295103,
295104,
295105,
295106,
297884,
297885,
297886,
297887,
298506,
298773,
298775,
298778,
298780,
299633,
299634,
299635,
299636,
299637,
299638,
299639,
299640,
299641,
299642,
299643,
299644,
300089,
300094,
300592,
300725,
303066,
304050,
304052,
304053,
304054,
304057,
304058,
304059,
304060,
304061,
304069,
304071,
304072,
304073,
304078,
304080,
304082,
304084,
304085,
304090,
304091,
304092,
304920,
305624,
306156,
306188,
306205,
306231,
306438,
306550,
306555,
306780,
307035,
307820,
308254,
308255,
308256,
308440,
308465,
308564,
310680,
315251,
315354,
316681,
316682,
316819,
316876,
319488,
319489,
323082,
323083,
323084,
323085,
323086,
325071,
325287,
327033,
327034,
327035,
327036,
327333,
331184,
331720,
331724,
333025,
333026,
333169,
338440,
339592,
344514,
363492,
391860,
391861,
396546,
407832,
407835,
407929,
407931,
407940,
407944,
407948,
407950,
407952,
407953,
407954,
407956,
407959,
407960,
407962,
407963,
407966,
407967,
407968,
407969,
433220,
435027,
435036,
435037,
435038,
435039,
435040,
435042,
435043,
435045,
435046,
435047,
435048,
435049,
435050,
435051,
435052,
435053,
435054,
435056,
435057,
435058,
435059,
435060,
435061,
435062,
435063,
435064,
435065,
435066,
435067,
435068,
435069,
435070,
435071,
435072,
435073,
435074,
435075,
435076,
435077,
435078,
435079,
454221,
455677,
1229004,
1251302,
1251431,
1251460,
1251463,
1251468,
1251469,
1251471,
1251473,
1251483,
1251484,
1251485,
1251486,
1251487,
1251488,
1251489,
1251490,
1251491,
1251492,
1264967,
1266131,
1266132,
1266135,
1266137,
1266162,
1266166,
1266167,
1266171,
1266176,
1277753,
1286383,
1299936,
1307000,
},
["Gronnlin gangresang du gladiateur primordial"] = {
186828,
},
["Cosmetic - Fel Barrier"] = {
186831,
},
["Arracher"] = {
186839,
339586,
410285,
410287,
1257617,
1257724,
1257913,
},
["Raffinage de cristal"] = {
186840,
},
["Déguisement de boguelin"] = {
186842,
},
["Ligne de poison"] = {
186844,
},
["Marquer la cible"] = {
186849,
186851,
186852,
186858,
186860,
186867,
186868,
252103,
333543,
432171,
},
["En état de choc"] = {
186850,
186862,
186869,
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
["Malédiction funeste persistante"] = {
186861,
},
["Soumission de démon"] = {
186870,
},
["Invocation de foudre"] = {
186871,
262983,
309717,
309727,
},
["Summon Frostmourne Bunny"] = {
186886,
},
["Transition de Deuillegivre"] = {
186888,
},
["Aura de Deuillegivre"] = {
186892,
},
["Conversation d’arrivée à Ruissecôte"] = {
186894,
},
["Grosse éclaboussure"] = {
186897,
},
["Voix du roi-liche"] = {
186904,
},
["Téléporteur du Conseil"] = {
186905,
},
["Invocation de tyrolienne"] = {
186906,
187364,
},
["Hâte impétueuse"] = {
186907,
},
["Corrupted Soul Energy Periodic"] = {
186908,
},
["Téléportation vers le nexus"] = {
186909,
},
["Téléportation de Mannoroth"] = {
186911,
},
["Téléporteur de la Porte des ténèbres"] = {
186912,
},
["Explosion du Vide"] = {
186914,
206965,
214425,
214426,
214486,
},
["Tyrolienne"] = {
186915,
191711,
363650,
363673,
363926,
377862,
378064,
},
["Crédit de 1%"] = {
186916,
},
["Fragment de Deuillegivre"] = {
186921,
},
["Construct Teleport"] = {
186922,
},
["Cosmetic - Void Beam"] = {
186924,
468961,
},
["Dispenser la justice"] = {
186927,
},
["Grâce de la Lumière"] = {
186930,
216327,
216328,
249891,
250290,
295706,
},
["Test Invisibility"] = {
186933,
},
["Une audience avec le roi"] = {
186935,
200023,
},
["Liberté de Porte-Cendres"] = {
186938,
186939,
186940,
},
["Jugement du généralissime"] = {
186941,
231738,
231790,
383271,
383921,
449198,
},
["Protecteur de la Lame des cendres"] = {
186944,
},
["Frost Death Knight - Dalaran Aura"] = {
186946,
},
["Docks Built Kill Credit"] = {
186948,
191501,
},
["Vérifier si les docks sont déjà construits"] = {
186949,
},
["Frappe pernicieuse"] = {
186950,
186979,
186993,
187969,
188180,
190605,
},
["Bannissement dans le Néant"] = {
186952,
186961,
186978,
},
["Plan de la mort du Néant"] = {
186954,
190798,
190799,
190802,
},
["Grâce d’Ashildir"] = {
186962,
187785,
},
["Forme onirique"] = {
186963,
189483,
},
["Vigueur de l’aspirante"] = {
186964,
},
["Sagesse de l’aspirante"] = {
186965,
},
["P2 Transform"] = {
186966,
},
["Horion de l’ombre"] = {
186971,
307977,
308029,
308059,
308804,
318245,
418237,
452927,
},
["Puissance de l’aspirante"] = {
186972,
},
["Jugement d’Eyir"] = {
186973,
},
["Item - Priest T18 Shadow 2P Bonus"] = {
186980,
},
["Item - Priest T18 Shadow 4P Bonus"] = {
186981,
},
["En communion"] = {
186982,
199767,
199768,
200655,
253767,
253814,
253817,
261758,
261759,
261763,
290201,
312443,
312448,
319538,
327932,
327934,
327935,
327937,
327943,
327944,
327945,
327946,
327947,
327948,
336322,
336323,
343370,
343374,
343375,
357016,
361760,
407528,
456579,
1258333,
1289336,
},
["Lames gangrenées"] = {
186984,
},
["Pouvoir sacré"] = {
186986,
186987,
215970,
},
["Éventail de gangrelames"] = {
186988,
186990,
186991,
186992,
},
["Mort par flèche empoisonnée"] = {
186989,
},
["Exclusion"] = {
186995,
446449,
},
["Lutin chardofeuille capturant un dragon"] = {
186996,
},
["Invocation de capture de chardofeuille"] = {
186997,
},
["File d’attente pour la gueule de Nashal, Horde"] = {
186998,
228560,
},
["Lumières antibrouillard à haute intensité"] = {
187001,
},
["Cuve de requins entraînés"] = {
187002,
},
["Activation du gangreportail"] = {
187003,
190306,
},
["Activation du portail du Vide"] = {
187006,
190307,
},
["Affronter la cible"] = {
187007,
},
["Invocation de Crowley"] = {
187008,
187011,
187020,
},
["Maintien de l’invocation : Crowley"] = {
187009,
},
["Annulation de l’invocation de Crowley"] = {
187010,
},
["Gangreportail activé"] = {
187012,
},
["Portail du Vide activé"] = {
187013,
},
["Explosion d’os"] = {
187021,
1287854,
},
["Despawn Image"] = {
187024,
},
["Téléportation des personnages-joueurs"] = {
187031,
239316,
239317,
248859,
248860,
306216,
306219,
320320,
320321,
},
["Choc de la terre"] = {
187032,
187035,
188160,
410219,
},
["Big Fel Add Summon Projectile"] = {
187033,
},
["Big Fel Add Summon"] = {
187036,
},
["Big Void Add Summon"] = {
187039,
},
["Big Void Add Summon Projectile"] = {
187040,
},
["Festin de vie"] = {
187047,
},
["Poids du Vide"] = {
187048,
187049,
},
["Marque de la Légion"] = {
187050,
187051,
188514,
190399,
211632,
250551,
1231981,
1234402,
1234403,
1234404,
1234405,
1234406,
},
["Teindre le tissu"] = {
187055,
187061,
},
["Teinture ambrée"] = {
187056,
},
["Dye Bunny Visual"] = {
187057,
187063,
},
["Doublure de chaperon en soie tissée"] = {
187058,
},
["Chaperon en soie tissée : couche extérieure"] = {
187059,
},
["Chaperon artisanal en soie tissée"] = {
187060,
},
["Teinture verte imprégnée de soufre"] = {
187062,
},
["Doublure de brassard en soie tissée"] = {
187064,
},
["Brassard en soie tissée : couche extérieure"] = {
187065,
},
["Brassards ouvragés en soie tissée"] = {
187066,
},
["Obtenir des paillettes"] = {
187067,
},
["Mythic Add Mana Periodic"] = {
187070,
},
["Item - LFR T18 Cloth DPS 2P Bonus"] = {
187075,
},
["Esprit distordu"] = {
187076,
307785,
},
["Item - LFR T18 Cloth DPS 4P Bonus"] = {
187079,
},
["Téléportation : Azsuna"] = {
187087,
},
["TEST Undying Salvation TEST"] = {
187088,
},
["Aura purifiante"] = {
187089,
239814,
},
["Lamorage (cosmétique)"] = {
187097,
},
["Ombres résiduelles"] = {
187099,
187100,
187103,
},
["Focalisation du Néant détruite"] = {
187102,
},
["Citadel Kill Credit via Player"] = {
187104,
},
["Clear Assault Base Tracking Quests"] = {
187109,
},
["Infernal Doombringer Spawn"] = {
187111,
},
["Mettre à jour les interactions"] = {
187114,
228471,
238589,
239063,
241945,
287223,
319040,
336671,
350386,
420198,
420208,
420209,
448372,
1223915,
1301503,
},
["Invocation d’un élémentaire d’eau cauchemardesque"] = {
187116,
},
["Nettoyage des chaudrons"] = {
187118,
},
["Téléportation vers Totem-du-Tonnerre"] = {
187119,
207954,
207955,
},
["Téléportation vers la base de Totem-du-Tonnerre"] = {
187120,
},
["Énergies primordiales"] = {
187122,
187123,
187130,
1223479,
1223491,
},
["Purger le marais Mort"] = {
187125,
},
["Erection de barrière"] = {
187128,
},
["Item - LFR T18 Cloth Healer 2P Bonus"] = {
187132,
},
["Item - LFR T18 Leather Caster DPS 2P Bonus"] = {
187133,
},
["Item - LFR T18 Leather Healer 2P Bonus"] = {
187134,
},
["Item - LFR T18 Leather Melee DPS 2P Bonus"] = {
187135,
},
["Item - LFR T18 Leather Tank 2P Bonus"] = {
187136,
},
["Item - LFR T18 Mail Agility 2P Bonus"] = {
187137,
},
["Item - LFR T18 Mail Caster 2P Bonus"] = {
187138,
},
["Item - LFR T18 Mail Healer 2P Bonus"] = {
187139,
},
["Item - LFR T18 Plate Healer 2P Bonus"] = {
187140,
},
["Item - LFR T18 Plate Melee 2P Bonus"] = {
187141,
},
["Item - LFR T18 Plate Tank 2P Bonus"] = {
187142,
},
["Item - LFR T18 Plate Tank 4P Bonus"] = {
187143,
},
["Rempart gangrené"] = {
187145,
254342,
254356,
456193,
456204,
},
["Grimoire des secrets"] = {
187146,
},
["Vents gangrenés"] = {
187147,
193906,
193907,
193908,
193909,
193910,
216681,
},
["Artifact Class Shrine Teleport Storage Aura I"] = {
187149,
},
["Joyau des Flammes infernales"] = {
187150,
187174,
},
["Item - LFR T18 Plate Melee 4P Bonus"] = {
187151,
},
["Conversation entre le maire et Pénélope"] = {
187152,
},
["Item - LFR T18 Plate Healer 4P Bonus"] = {
187155,
},
["Little Fel Add Summon"] = {
187156,
},
["Little Fel Add Summon Projectile"] = {
187157,
},
["Item - LFR T18 Mail Healer 4P Bonus"] = {
187158,
},
["Little Void Add Summon"] = {
187161,
},
["Little Void Add Summon Projectile"] = {
187163,
},
["Honneur du sang"] = {
187175,
187177,
},
["Blood Honor: Heartbeat Ping"] = {
187176,
},
["Honneur du sang : accompli"] = {
187178,
},
["Démon sanguinolent"] = {
187179,
},
["Réaction démoniaque"] = {
187180,
187182,
189203,
},
["Lumière d’Argus / Aube rasante"] = {
187184,
},
["Lumière d’Argus"] = {
187185,
187186,
},
["Lumière d’Argus : estompé"] = {
187187,
},
["Brume du marais Mort"] = {
187189,
},
["Main de sacrifice"] = {
187190,
},
["Entaille brutale"] = {
187191,
202028,
218613,
236973,
274252,
283720,
292625,
},
["Kill Credit - Cleansing the Fountain"] = {
187192,
},
["Force Cast - \"Cleansing the Fountains\" [WIP]"] = {
187193,
},
["Entaille affaiblissante"] = {
187194,
194584,
212755,
277479,
282484,
284221,
381519,
455865,
},
["Réaction gangrenée"] = {
187196,
235051,
},
["Aube rasante"] = {
187198,
187199,
},
["Aube rasante : levée"] = {
187200,
},
["Summon VFX - Cleansing the Fountain"] = {
187201,
},
["Fervente protection"] = {
187202,
187215,
},
["Chaos accablant"] = {
187204,
187209,
},
["Éclair de Thorim"] = {
187207,
},
["Devout Protection: Heartbeat Ping"] = {
187211,
},
["Esprit impatient"] = {
187213,
},
["Fervente protection : féauté"] = {
187214,
},
["Impatience"] = {
187216,
},
["Summon Nathanos Taxi 1"] = {
187217,
},
["Frostmourne Finale Aura"] = {
187222,
},
["Grignotage de requin-baleine"] = {
187224,
297429,
},
["Mode violet"] = {
187225,
},
["Summon Invisible Player Vehicle"] = {
187227,
187280,
},
["Mort par coup de lance"] = {
187234,
300998,
301170,
304956,
},
["Magnétite"] = {
187235,
187273,
},
["Lodestone Cosmetics"] = {
187236,
187992,
},
["Larry Test Swarm"] = {
187245,
},
["Robustesse de l’archimage"] = {
187247,
},
["Éveil d’améthyste"] = {
187251,
},
["Aura de flamme"] = {
187257,
},
["Bâtonnet explosif"] = {
187258,
},
["Obligation d’Aegwynn"] = {
187264,
},
["Lumière du ciel"] = {
187267,
187268,
},
["Fontaine de gangresang (Impact)"] = {
187270,
},
["Frappe pernicieuse (test)"] = {
187271,
},
["Sensibilité éthérienne"] = {
187276,
},
["Invocation de Théryssia"] = {
187279,
},
["Fureur d’Aegwynn"] = {
187287,
},
["Règle de trois"] = {
187292,
215463,
264354,
264774,
},
["Invocation de Chêneau"] = {
187296,
},
["Jale Crin-de-Rive est proche"] = {
187298,
},
["Ubiquité"] = {
187301,
},
["Barrage torrentiel"] = {
187304,
},
["Tonneau instable"] = {
187308,
187309,
196827,
1232751,
},
["Énergie crépitante"] = {
187310,
224549,
246224,
321752,
391281,
391282,
1221071,
},
["Purification arcanique"] = {
187313,
},
["Puissance des gardiens"] = {
187318,
},
["Courroux d’Aegwynn"] = {
187321,
},
["Get to High Ground - Resolve"] = {
187324,
211009,
},
["Ruban de lumière"] = {
187326,
187407,
187428,
},
["Téléportation : citadelle des Flammes infernales"] = {
187328,
},
["Téléportation : jungle de Tanaan (Alliance)"] = {
187329,
},
["Téléportation : jungle de Tanaan (Horde)"] = {
187330,
},
["Kaboum"] = {
187331,
187333,
414533,
424907,
},
["Frapper l’âme en peine"] = {
187334,
},
["Crémation fantasmatique"] = {
187344,
},
["Summon -  Ashildir - Quest Defeat Gatekeeper"] = {
187345,
},
["Combo de glaive surpuissant"] = {
187347,
},
["Pouvoir de Porte-Cendres"] = {
187348,
187350,
192716,
192717,
192718,
192719,
192720,
192721,
},
["Voile spirituel"] = {
187349,
},
["Coup de pied dans l’en-cas chardofeuille"] = {
187351,
},
["Donne le signal aux canons"] = {
187352,
187353,
187354,
},
["Image mystique"] = {
187356,
187358,
},
["Summon Cannon Bunnies"] = {
187357,
187419,
187476,
},
["Bénédiction d’Uther"] = {
187359,
},
["Summon - Storm Dragon - \"Defeat the Gatekeeper:Awaken the Gatekeeper\""] = {
187360,
},
["Cannon Bunny Fire"] = {
187361,
187415,
187472,
},
["Cosmetic - Fel Barrier Explosion"] = {
187362,
},
["Visual - Storm Dragon Breath"] = {
187363,
},
["Summon Left Cannon Bunny"] = {
187366,
187416,
187473,
},
["Summon Right Cannon Bunny"] = {
187367,
187417,
187474,
},
["Summon Center Cannon Bunny"] = {
187368,
187418,
187475,
},
["Door Opener Test"] = {
187369,
},
["Déchirure instable"] = {
187370,
219290,
387979,
387983,
},
["Kill Credit: Chief Lasa Skyhorn"] = {
187371,
},
["Kill Credit: Chief Ragebull Bloodtotem"] = {
187373,
},
["Kill Credit: Chief Molan Rivermane"] = {
187374,
},
["Sporoptère luminescent"] = {
187376,
},
["Odyn's Horn - \"Defeat the Gatekeeper:Awaken the Gatekeeper\""] = {
187378,
},
["L’invasion commence : quête acceptée"] = {
187379,
},
["L’invasion commence : invocation du guerrier du courroux"] = {
187382,
},
["Sporailée poussiéreuse"] = {
187383,
},
["Jeune épine-sanglante"] = {
187384,
},
["Barrage du chaos"] = {
187385,
187394,
187412,
387984,
387985,
387986,
1230298,
},
["Invocation de Tripevent"] = {
187387,
},
["Tirer le grappin"] = {
187388,
187390,
187391,
},
["Attaque du bâtiment"] = {
187389,
},
["Portail d’apparition de saccageur gangrené"] = {
187392,
},
["Fire Bunny Effect"] = {
187397,
},
["Os indestructible"] = {
187399,
},
["Énergies spirituelles"] = {
187400,
187402,
188452,
},
["Ruissecôte : conversation du faucon mort"] = {
187401,
},
["6.2 - Tanaan Invasion - Boat Scene - A - Play Scene Leaving"] = {
187403,
},
["Visuel"] = {
187404,
200882,
292930,
306443,
306939,
306950,
306951,
458527,
458528,
458529,
458530,
458531,
458532,
458533,
458534,
458535,
458536,
458537,
458539,
458540,
458541,
458542,
458544,
458547,
458548,
458550,
458551,
458552,
458553,
458554,
458555,
458556,
458557,
458558,
458559,
458560,
458561,
458563,
458564,
458565,
458566,
458567,
458568,
458569,
458570,
458571,
1244323,
1244352,
1244358,
1244363,
1244368,
1244369,
1244370,
1244371,
1258068,
1258632,
1267005,
1268702,
1268715,
1268717,
1268720,
1268721,
1268723,
1268724,
1268726,
1268728,
1268732,
1268734,
1268736,
1268737,
1268738,
1268739,
1268743,
1268745,
1268746,
1268748,
1268751,
1268753,
1268754,
1268757,
1268758,
1268761,
1268762,
1268763,
1268765,
1268767,
1268768,
1268931,
1268934,
1268935,
1268937,
1268938,
1268940,
1268942,
1268943,
1268944,
1268945,
1285032,
1285155,
1291778,
1294468,
1294475,
1300789,
},
["Invocation de Dargrul"] = {
187405,
},
["L’appel de la Couronne de glace"] = {
187409,
},
["Bond énorme"] = {
187411,
187414,
},
["Commencer l’invasion de Tanaan 2"] = {
187413,
},
["Impact de saccageur"] = {
187420,
187421,
},
["Zappeur d’âmes en peine"] = {
187422,
},
["Fonte de griffon"] = {
187423,
187424,
},
["Combat aérien"] = {
187425,
},
["Puissance corrompue"] = {
187427,
},
["Corne de Hrydshal"] = {
187429,
},
["Item - LFR T18 Cloth Healer 4P Bonus"] = {
187430,
},
["Afflux de chardofeuilles"] = {
187432,
},
["Item - LFR T18 Leather Caster DPS 4P Bonus"] = {
187435,
},
["Gangrechaos"] = {
187436,
},
["Aura de lancer de bombe cauchemardesque"] = {
187437,
},
["Annuler l’invocation de Nyandra"] = {
187438,
},
["Image d’Aegwynn"] = {
187443,
},
["Puissance prodigieuse ajoutée"] = {
187446,
187447,
191787,
191790,
},
["Crâne du chef fou"] = {
187451,
},
["Échos d’Aegwynn"] = {
187452,
},
["Nuage d’éclairs"] = {
187465,
448885,
},
["Destin funeste suprême"] = {
187466,
187471,
},
["Invocation de Drago Noirepierre"] = {
187467,
},
["Portail de bourreau"] = {
187478,
},
["6.2 - Tanaan Invasion - Boat Scene - H - Play Scene"] = {
187479,
},
["Portail des âmes"] = {
187480,
241646,
},
["Ame perdue"] = {
187481,
},
["Fracassement de crâne"] = {
187486,
},
["Coup de pied dans le champignon"] = {
187487,
},
["Amplificateur de taladite puissant"] = {
187493,
},
["Canon à rouage amélioré"] = {
187496,
},
["Réducteur de bulles bi-directionnel"] = {
187497,
},
["Credit"] = {
187508,
198889,
227818,
272147,
273379,
273749,
274833,
274854,
276246,
276247,
276661,
276662,
280775,
444453,
452266,
452290,
452920,
1225568,
1225815,
1233576,
1252419,
1252421,
1252423,
1252424,
},
["Arc chargé"] = {
187510,
},
["EXP"] = {
187511,
187512,
394736,
},
["Essence brunie sauvage"] = {
187513,
},
["Essence de forgeacier sauvage"] = {
187514,
},
["Essence de véracier sauvage"] = {
187515,
},
["Essence de trame-sort sauvage"] = {
187516,
},
["Amplificateur de taladite sauvage"] = {
187517,
},
["Cristal d’arme sauvage"] = {
187518,
},
["Tarot ensorcelé sauvage"] = {
187519,
},
["Percuteur en taladite"] = {
187520,
},
["Lunettes anti-infrableu"] = {
187521,
},
["Gardien de nid corrompu"] = {
187532,
},
["Véhicule et cavalier partagent leurs points de vie"] = {
187533,
},
["6.2 Pet Battles - Pet Supplies (Fel-Touched)"] = {
187534,
},
["Forme d’écureuil"] = {
187540,
},
["Forme d’écureuil mécanique"] = {
187542,
},
["Pose d’explosifs"] = {
187547,
261765,
273176,
273177,
285943,
},
["Prochaine victime"] = {
187549,
187739,
188013,
188014,
},
["Jeune potamodonte pervenche"] = {
187555,
},
["Rebelle"] = {
187556,
354055,
},
["Black Hole Beam Visual"] = {
187557,
},
["Secours"] = {
187558,
188842,
190238,
200385,
210250,
239447,
268296,
286773,
308075,
308076,
425654,
1257553,
},
["Portail d’invocation"] = {
187563,
208041,
306799,
331162,
},
["Restauration de stabilité"] = {
187566,
187568,
187569,
187570,
187571,
187572,
187573,
187574,
187575,
187576,
187577,
187578,
187579,
187580,
187581,
187582,
187583,
187584,
188595,
188596,
188597,
188598,
188599,
188601,
188602,
188603,
188604,
},
["Pierre de combat d’entraînement touchée par la corruption"] = {
187567,
},
["Aura - Prélèvement d’échantillon"] = {
187597,
187662,
},
["Prélèvement d’échantillon"] = {
187598,
187663,
256411,
302005,
},
["Item - LFR T18 Leather Healer 4P Bonus"] = {
187604,
},
["Maalus"] = {
187605,
187615,
187620,
187623,
187626,
187806,
},
["Nithramus"] = {
187607,
187611,
187616,
187625,
},
["Thorasus"] = {
187608,
187614,
187619,
187624,
},
["Sanctus"] = {
187609,
187613,
187617,
187720,
187808,
},
["Etheralus"] = {
187610,
187612,
187618,
187805,
187807,
},
["Joue au jeu des totems"] = {
187627,
},
["Influence totémique"] = {
187628,
},
["Tir gangrené"] = {
187630,
},
["Gueule de gangrefeu"] = {
187631,
},
["Destin explosif"] = {
187632,
352229,
352234,
363249,
},
["Taladite de coup critique immaculée"] = {
187634,
187750,
},
["Taladite de hâte immaculée"] = {
187635,
187637,
187754,
187756,
},
["Taladite de maîtrise immaculée"] = {
187636,
187755,
},
["Taladite de polyvalence immaculée"] = {
187639,
},
["Taladite d’Endurance immaculée"] = {
187640,
187757,
},
["Création d’illusion"] = {
187643,
187644,
187669,
187670,
187672,
187674,
},
["Bond de carnage"] = {
187645,
187647,
},
["Guérison gangrenée"] = {
187649,
},
["Enchaînement du Brasier infernal"] = {
187653,
},
["Embrasement de gangrelame"] = {
187656,
187661,
233563,
},
["Crédit de récupération de bombe"] = {
187657,
},
["Rune explosive imprégnée"] = {
187658,
},
["Apexis Crystal Credit"] = {
187666,
},
["Focalisation de tir"] = {
187673,
},
["Bourgeon parfait"] = {
187676,
},
["Ascendance d’Aegwynn"] = {
187677,
187680,
210847,
},
["Invocation d’assemblage tailleur de gemmes"] = {
187679,
},
["Gangrepétale"] = {
187681,
},
["Caisse gangreflammes"] = {
187682,
187683,
187692,
187721,
187722,
},
["Sylvanas Talk 01"] = {
187684,
},
["Auto-leurre"] = {
187686,
277226,
},
["Item - LFR T18 Mail Agility 4P Bonus"] = {
187688,
},
["Rune effacée"] = {
187693,
},
["Radiance incontrôlée"] = {
187694,
},
["Puissance incontrôlée"] = {
187701,
},
["Lacération de l’esprit"] = {
187706,
268896,
1213273,
},
["Muselière"] = {
187707,
282220,
},
["Écharper"] = {
187708,
205435,
220913,
231006,
270544,
272502,
277483,
285681,
},
["NLC Fight Pacing Tester"] = {
187712,
},
["Malédiction des Harpies"] = {
187713,
},
["Soif enfiévrée"] = {
187715,
},
["DH_Template_WeaponAndGlobal"] = {
187723,
},
["Allure"] = {
187726,
},
["Invocation de Valkyra"] = {
187735,
},
["Sylvanas Talk 02"] = {
187736,
},
["Lien d’Eyir"] = {
187740,
},
["Flamme chaotique"] = {
187741,
187773,
},
["Invocation de val’kyr noire"] = {
187746,
187747,
},
["Brasero de l’Éveil"] = {
187748,
187759,
187761,
},
["Trash Event Visual"] = {
187752,
},
["Trash Event Stalker Grow"] = {
187758,
},
["Assommé"] = {
187762,
200565,
213899,
235596,
},
["Chute lente."] = {
187763,
},
["Shadow Channeling 2"] = {
187764,
},
["Lâcher la bougie"] = {
187765,
},
["Visions cauchemardesques"] = {
187767,
218533,
218534,
218543,
218546,
},
["Invocation d’un fantôme vrykul"] = {
187771,
},
["I am a Thunderlord Spear"] = {
187772,
},
["A Hunter at Heart: Quest Complete"] = {
187774,
},
["Projectile tourmenteur"] = {
187775,
352632,
353045,
},
["Réveillé"] = {
187777,
339736,
415179,
},
["Item - LFR T18 Mail Caster 4P Bonus"] = {
187778,
},
["_JKL Guardian Death Bug"] = {
187779,
},
["Conviction de l’aspirante"] = {
187780,
},
["Summon Spear Vehicle"] = {
187781,
},
["Cancel Aura - Area Trigger Cosmetics"] = {
187784,
},
["Neutre envers les Kurenaï"] = {
187786,
},
["Fief : chantier naval, niveau 2"] = {
187787,
},
["Fief : chantier naval, niveau 3"] = {
187788,
},
["Nova de givrefeu"] = {
187789,
},
["Rayon de la prison"] = {
187790,
187796,
},
["Tient une lance"] = {
187792,
205449,
},
["Déblocage des catapultes"] = {
187794,
},
["Event - Start Amulet Fight"] = {
187795,
},
["Event - End Amulet Fight"] = {
187799,
},
["Passer au scénario Prot"] = {
187803,
191216,
},
["Chosen Visual"] = {
187804,
},
["Charge enragée"] = {
187814,
187815,
465328,
471442,
},
["Corde en anneaux enroulée"] = {
187817,
},
["Resserrer la chaîne"] = {
187818,
},
["Briser le pot du puits de lune"] = {
187820,
},
["Scene: Demon Scout at Tomb"] = {
187822,
187823,
},
["Trêve"] = {
187825,
},
["Bénédiction d’Ashildir"] = {
187826,
},
["Invocation d’Ashildir"] = {
187829,
187830,
187831,
187832,
187858,
192298,
192470,
},
["Xhul'horac Spawn Visual"] = {
187836,
},
["Summon Nathanos Taxi 2"] = {
187838,
},
["Summon Levitate Bunny"] = {
187860,
228702,
},
["Shared Fate - Clear Auras"] = {
187861,
},
["Item - LFR T18 Leather Tank 4P Bonus"] = {
187862,
},
["Item - LFR T18 Leather Melee DPS 4P Bonus"] = {
187863,
},
["Item - Death Knight T18 Unholy 2P Bonus"] = {
187865,
},
["Item - Death Knight T18 Unholy 4P Bonus"] = {
187866,
},
["Summon Nathanos Taxi 3"] = {
187867,
},
["Item - Death Knight T18 Frost 2P Bonus"] = {
187868,
},
["Taxi Path Cosmetics"] = {
187869,
},
["Item - Death Knight T18 Frost 4P Bonus"] = {
187870,
},
["Item - Death Knight T18 Blood 2P Bonus"] = {
187872,
},
["Minuscule chapeau de pirate"] = {
188241,
},
["Item - Death Knight T18 Blood 4P Bonus"] = {
187873,
},
["Impact foudroyant"] = {
187874,
187878,
193730,
195592,
217856,
333964,
420301,
451456,
1252415,
1252433,
},
["Item - Druid T18 Balance 2P Bonus"] = {
187875,
},
["Item - Druid T18 Balance 4P Bonus"] = {
187877,
},
["Regard du Vide"] = {
187879,
310390,
310393,
310396,
310404,
310406,
1223666,
1223667,
1223671,
1223715,
},
["Shadow Beam Cosmetic 2"] = {
187882,
},
["Trait éblouissant"] = {
187892,
432989,
},
["Sillage gelé"] = {
187894,
201142,
},
["Effondrement catastrophique"] = {
187896,
187897,
337336,
337337,
},
["Bâtonnet éblouissant"] = {
187935,
188095,
},
["Vault Phase Prereq"] = {
187962,
},
["Cosmetic Shoot"] = {
187966,
},
["Monstruosité affolée"] = {
187970,
187981,
},
["Kill Credit: Spiritwalker Ebonhorn"] = {
187971,
},
["Ébloui"] = {
187973,
187982,
321192,
364863,
},
["Score de bâtonnet éblouissant"] = {
187974,
},
["Ready to Forge Credit"] = {
187977,
},
["Seek the Fragments - Abandon Cleanup"] = {
187978,
},
["Taille de bâtonnet éblouissant"] = {
187980,
},
["Magnétite chargée"] = {
187985,
187987,
187988,
280633,
280634,
404669,
},
["Portail du destructeur"] = {
187993,
},
["Détruire la bougie"] = {
188001,
},
["Cri brutal"] = {
188004,
188012,
},
["Aura de la bougie cauchemardesque"] = {
188005,
},
["Rebond des Arcanes"] = {
188006,
196028,
210817,
},
["Summon Nathanos Taxi 4"] = {
188007,
},
["Souffle du garderune"] = {
188009,
},
["Potion de soins antique"] = {
188016,
188297,
188299,
188300,
},
["Potion de mana antique"] = {
188017,
188301,
188302,
188303,
},
["Potion de régénération antique"] = {
188018,
188304,
188305,
188306,
},
["Breuvage de magie brute"] = {
188019,
188151,
188152,
188153,
188155,
188178,
188227,
188307,
188308,
188309,
188854,
188856,
},
["Élixir sylvestre"] = {
188020,
188310,
188311,
188312,
},
["Élixir d’avalanche"] = {
188021,
188313,
188314,
188315,
188414,
188416,
},
["Icecrown - Mograine Ping"] = {
188022,
},
["Potion foule-ciel"] = {
188024,
188319,
188320,
188321,
},
["Cosmetic - Demon Cart"] = {
188025,
},
["Pierre d’alchimiste infernale"] = {
188026,
188322,
188323,
188324,
},
["Potion de grâce mortelle"] = {
188027,
188325,
188326,
188327,
208646,
208653,
},
["Potion de l’ancienne guerre"] = {
188028,
188328,
188329,
188330,
233150,
},
["Potion inflexible"] = {
188029,
188331,
188332,
188333,
},
["Potion du torrent tellurique"] = {
188030,
188334,
188335,
188336,
},
["Flacon du pacte murmuré"] = {
188031,
188337,
188338,
188339,
},
["Cosmetic Dressing - Havi"] = {
188032,
},
["Flacon du septième démon"] = {
188033,
188340,
188341,
188342,
},
["Flacon des innombrables armées"] = {
188034,
188343,
188344,
188345,
},
["Flacon des dix mille cicatrices"] = {
188035,
188346,
188347,
188348,
},
["Chaudron d’esprit"] = {
188036,
188115,
188349,
188350,
188351,
},
["Invocation de Taldath"] = {
188037,
189977,
},
["Lueur d’étoile"] = {
188038,
},
["Bocal putride"] = {
188039,
188040,
223799,
},
["Bénédiction de Terradiance"] = {
188042,
188051,
201948,
},
["Trempé dans l’aiguelune"] = {
188044,
},
["Projectile faë"] = {
188046,
},
["Défaite du dragon"] = {
188047,
},
["Demon Interrogation: Master Aura"] = {
188049,
},
["Summon Spikes Scene"] = {
188050,
},
["Send Trial Start Event"] = {
188052,
},
["Generic Quest Zone-Specific 23 Invisibility"] = {
188055,
},
["Fouet incendiaire"] = {
188059,
188060,
188076,
188100,
189981,
190006,
190007,
190013,
190301,
},
["Tempête du chaos autorisée"] = {
188062,
},
["Terminer l’épreuve"] = {
188064,
},
["Baigné dans l’aiguelune"] = {
188066,
},
["Récupération de l’arsenal"] = {
188067,
188068,
188074,
},
["Orb of Destruction Visual"] = {
188069,
},
["Destruction gangrenée"] = {
188072,
204452,
204453,
204876,
204878,
220501,
},
["Éruption dimensionnelle"] = {
188073,
},
["Extraction de moelle"] = {
188077,
},
["Main avide"] = {
188078,
188082,
188088,
229022,
229023,
236751,
},
["Faë lunaile"] = {
188083,
},
["Requin gauche"] = {
188084,
188094,
188096,
},
["Tisse-enfer"] = {
188085,
188087,
},
["Bénédiction féérique"] = {
188086,
},
["Grâce mortelle"] = {
188091,
},
["Frappe gangrenée surpuissante"] = {
188092,
418464,
},
["Impact de Bond protecteur"] = {
188093,
},
["Bond protecteur"] = {
188097,
188098,
},
["Blessures fatales"] = {
188099,
287672,
},
["Apparition - Explosion de nature"] = {
188102,
},
["Explosion localisée"] = {
188104,
188106,
},
["Cosmetic - Wyrmtongue Pack Visual"] = {
188107,
},
["Forge impie"] = {
188108,
},
["Etrangeté dimensionnelle"] = {
188109,
},
["Cimetière des Corvaltus"] = {
188110,
},
["Send Demon Boss Spawn Shout Event"] = {
188111,
},
["Flacon d’esprit"] = {
188116,
},
["Tyrande Murmevent"] = {
188117,
},
["Interrogatoire de démon : résultat 1"] = {
188118,
},
["Interrogatoire de démon : résultat 2"] = {
188119,
},
["Interrogatoire de démon : résultat 3"] = {
188120,
},
["End Scene"] = {
188121,
239198,
239200,
239497,
239498,
239499,
240181,
},
["Interrogatoire de démon : résultat 4"] = {
188122,
},
["Construire"] = {
188126,
188127,
188128,
188129,
188130,
188131,
188132,
188133,
188134,
188135,
188136,
188137,
188138,
188139,
188140,
188141,
188142,
188143,
188145,
188146,
189327,
189328,
189329,
189330,
189331,
189332,
189333,
189334,
189335,
189336,
189337,
189338,
189339,
189340,
189341,
189342,
189343,
189344,
189345,
189346,
189347,
189348,
189349,
189350,
189351,
189352,
189353,
189354,
189355,
189356,
189365,
189366,
189367,
189368,
189369,
189370,
189371,
189372,
189373,
189374,
189376,
189377,
189378,
189379,
189380,
189381,
189382,
189383,
189384,
189385,
189388,
189390,
189391,
189392,
189393,
189394,
189395,
189396,
189397,
189398,
189399,
189400,
189401,
189402,
189403,
189404,
189405,
189406,
189407,
189408,
189409,
189410,
189411,
189412,
189413,
189414,
189415,
189416,
189417,
189418,
190713,
191189,
191190,
191191,
191942,
191981,
410293,
},
["Flammes des déchus"] = {
188154,
188161,
188167,
188170,
188171,
},
["Fouet incendiaire bloqué"] = {
188157,
},
["Coup de sabot de mule"] = {
188165,
188166,
},
["Braise soudaine"] = {
188168,
},
["Éclats tranchants"] = {
188169,
188207,
197920,
209718,
},
["Projecteur personnel"] = {
188172,
188175,
},
["Interaction avec le seigneur de l’effroi ensanglanté"] = {
188174,
},
["Domination de la volonté"] = {
188177,
},
["Barre de tempête"] = {
188179,
},
["Sylvanas Talk 03"] = {
188184,
},
["Réduction du contrôleur de Tempête en cours "] = {
188186,
},
["Réduction de la puissance de Tempête"] = {
188187,
},
["Augmentation de la puissance de Tempête"] = {
188188,
},
["Item - Hunter T18 Marksmanship 2P Bonus"] = {
188190,
},
["Item - Hunter T18 Marksmanship 4P Bonus"] = {
188191,
},
["Indice 3"] = {
188193,
},
["Chaise champignon de la caverne"] = {
188194,
},
["Clue 3: Kill Credit"] = {
188195,
},
["Collision Area Trigger"] = {
188197,
200116,
200126,
},
["Item - Hunter T18 Survival 2P Bonus"] = {
188198,
},
["Item - Hunter T18 Survival 4P Bonus"] = {
188199,
},
["Item - Hunter T18 Beast Mastery 2P Bonus"] = {
188200,
},
["Item - Hunter T18 Beast Mastery 4P Bonus"] = {
188201,
},
["Security Panel Credit"] = {
188203,
},
["Moelle extraite"] = {
188209,
},
["Cautérisation gangrenée"] = {
188213,
},
["Choc de la tempête"] = {
188214,
381530,
396206,
1246210,
1262602,
1278253,
},
["Jaina Portvaillant"] = {
188217,
283992,
},
["Lancer de moelle"] = {
188218,
188219,
},
["Lancer de caisse d’explosifs"] = {
188221,
},
["_JKL Mushroom Test"] = {
188222,
},
["Impact de caisse d’explosifs"] = {
188223,
},
["Faisceau de lave gangrené"] = {
188225,
205118,
},
["Minuscule casque de viking"] = {
188226,
},
["Chapeau de Barbe-de-Fer"] = {
188228,
},
["Minuscule cagoule de ninja"] = {
188230,
},
["Résidu gangrené"] = {
188231,
221676,
221680,
1214079,
},
["Epée de la Vérité"] = {
188232,
188233,
188377,
},
["Petite tache lumineuse"] = {
188234,
},
["Casse-Pierre"] = {
188235,
},
["Mod Scale 125%"] = {
188236,
},
["Faisceau de canalisation gangrené"] = {
188237,
},
["Minuscule heaume en plaques"] = {
188239,
},
["Launch The Warglaives of Kil'Jaeden Scenario"] = {
188242,
},
["Acclamation de Diablo"] = {
188243,
},
["Destruction des Flammes infernales"] = {
188248,
},
["Sujet : Altruis le Souffrant"] = {
188249,
},
["Réserves de munitions"] = {
188250,
},
["Scanner aérien automatisé"] = {
188251,
},
["Quartiers supplémentaires"] = {
188253,
},
["Lanceur de gangrefumée"] = {
188254,
},
["Compartiment de stockage de nourriture"] = {
188255,
},
["Longue-vue fantomatique"] = {
188256,
},
["Stabilisateur interne gyroscopique"] = {
188257,
},
["Réservoirs de nitro carburant"] = {
188259,
},
["Mines sonores Q-43"] = {
188260,
},
["Équipage expérimenté"] = {
188261,
},
["Champ d’amplification sonore"] = {
188262,
},
["Gouvernail en vérifer"] = {
188263,
},
["Filet de pêche rohart"] = {
188264,
},
["Insubmersible"] = {
188265,
},
["Module de récupération d’épaves"] = {
188266,
},
["Frappe de charge"] = {
188269,
},
["Hurlement amer"] = {
188270,
},
["Utilisé sur la gangre-rangari Anaara pour l’empêcher de se camoufler à nouveau"] = {
188274,
},
["Tir spectral"] = {
188279,
},
["Sylvanas Coursevent"] = {
188280,
},
["Soin de prêtresse"] = {
188285,
},
["Prince Arthas Menethil"] = {
188289,
},
["Poussée éthérienne"] = {
188291,
},
["Bombe incendiaire renforcée"] = {
188293,
188294,
},
["Jet du marais Mort"] = {
188295,
},
["Appel de Tripevent"] = {
188296,
},
["Skagglixyr"] = {
188316,
188317,
188318,
},
["Rayon de putribois"] = {
188354,
},
["[UNUSED]Dark Revelations: Summon Stellagosa Ride"] = {
188357,
},
["Cible de la cautérisation gangrenée"] = {
188359,
},
["Aura d’ombre"] = {
188360,
351470,
},
["Create Shipment - Shipyard - Transport - Both - Tutorial"] = {
188361,
},
["Renvoyer"] = {
188362,
207723,
223766,
223815,
223868,
235317,
},
["Chhhhhhut…"] = {
188363,
},
["Piège à scories"] = {
188364,
188367,
188373,
188376,
},
["Feu des ombres"] = {
188366,
},
["Dynamisation de tempête"] = {
188372,
},
["Durotan parle"] = {
188374,
},
["Augmentation du contrôleur de Tempête en cours"] = {
188379,
},
["Aura de vérité"] = {
188381,
},
["Maladaar parle"] = {
188382,
},
["Bassin de vérité"] = {
188383,
},
["Invocation d’Altruis le Souffrant"] = {
188388,
188415,
222927,
},
["Boule"] = {
188390,
},
["Invocation de Néanstradamus"] = {
188392,
188420,
188459,
188525,
188707,
188717,
188824,
},
["Lancer la boule"] = {
188393,
191266,
191274,
191278,
191317,
191429,
191430,
},
["Saccage frénétique"] = {
188394,
188396,
188399,
},
["Feu de camp gangreflamme"] = {
188401,
188409,
},
["Souffle de l’orage"] = {
188404,
192959,
192961,
192984,
192992,
192993,
212513,
212852,
213058,
231009,
311163,
311168,
311173,
371951,
376134,
391726,
391727,
392701,
394988,
394993,
},
["Lancer le scénario Les lames du prince déchu"] = {
188406,
},
["Provocation de vierge guerrière"] = {
188407,
},
["Invocation d’hologramme de Corvaltus"] = {
188412,
},
["Monter un griffon d’assaut"] = {
188417,
},
["Invocation d’Altruis"] = {
188418,
188419,
188458,
188460,
188472,
188522,
188710,
188825,
222350,
},
["Plastron des Flammes infernales"] = {
188421,
},
["Gants des Flammes infernales"] = {
188422,
},
["Heaume des Flammes infernales"] = {
188423,
},
["Jambières des Flammes infernales"] = {
188425,
},
["Epaulières des Flammes infernales"] = {
188426,
},
["Ecusson des Flammes infernales"] = {
188427,
},
["Libérer l’aigle"] = {
188432,
},
["Coeur du vortex d’ombre"] = {
188433,
},
["Aigle piégé"] = {
188434,
},
["Allari the Souleater: Scythe of Souls Beam"] = {
188437,
},
["Ondulation dans la réalité"] = {
188441,
},
["Boire avec le fusil"] = {
188442,
},
["Pinces énormes"] = {
188446,
},
["Donner un coup de pied à la carpe"] = {
188447,
196798,
296563,
},
["Toucher gangrené brûlant"] = {
188448,
188450,
},
["Déflagration infernale"] = {
188449,
202661,
215354,
394426,
438447,
},
["Contrôleur du Néant"] = {
188451,
},
["Diversion virevoltante"] = {
188453,
275769,
340674,
},
["11e anniversaire de WoW"] = {
188454,
},
["Mort fragmentée"] = {
188457,
},
["Libérer le prisonnier 3"] = {
188463,
},
["Créature : forme de vol épique (NE)"] = {
188464,
},
["Pulvérisateur à insectes"] = {
188465,
188466,
190419,
190420,
204484,
},
["Puissance de la lune de sang"] = {
188467,
},
["Ping de contrôle du Néant"] = {
188468,
},
["Tempête d’épines"] = {
188470,
188471,
},
["Play Client-Side Scene: 7.0 Camera Test"] = {
188473,
189230,
},
["Infection gangrenée"] = {
188479,
188482,
188483,
},
["Invocation de larves ennemies"] = {
188481,
188487,
190421,
},
["Maladie gangrenée"] = {
188484,
},
["Canalisation gangrenée"] = {
188485,
195898,
196368,
213626,
214820,
215282,
228243,
229992,
230001,
230860,
232325,
232501,
233324,
233436,
233446,
234145,
234149,
234798,
234859,
236484,
237587,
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
468600,
},
["Déflagration gangrenée puissante"] = {
188488,
},
["Chant de fureur"] = {
188489,
188491,
389275,
389276,
},
["Gueule rance"] = {
188492,
188493,
188494,
205549,
205609,
215404,
215405,
},
["Summon Invasion Bat Taxi"] = {
188497,
188540,
},
["Vision spectrale"] = {
188501,
199461,
199490,
202688,
214175,
215725,
220239,
220243,
233028,
320379,
1251417,
1251707,
1268900,
},
["Invocation d’Allari"] = {
188502,
188518,
188688,
188689,
188708,
188814,
189978,
189979,
189980,
},
["Sanglier gangrené"] = {
188507,
},
["Dissipation de l’aura d’invocation de Jarod"] = {
188509,
},
["Frappe de Graggra"] = {
188510,
188511,
188516,
},
["Chancre explosif"] = {
188515,
188574,
},
["Vase gangrenée"] = {
188517,
188520,
234619,
},
["Regard glaçant"] = {
188519,
},
["Totem de séisme (passif)"] = {
188524,
},
["Invocation illidari"] = {
188527,
188528,
188529,
188690,
188691,
},
["Kick Carp Kill Credit"] = {
188532,
296564,
},
["Harpies maléficiantes : explosion de sac à malice"] = {
188535,
},
["Une audience auprès de la reine : rituel terminé"] = {
188539,
},
["NPC Smasher"] = {
188549,
},
["Cosmetic - Fel Fire Channel Omni [Allow While Invisible]"] = {
188553,
},
["Invocateur érédar : omni de canalisation gangrenée"] = {
188560,
},
["Prison d’âme"] = {
188567,
188568,
188573,
188609,
188873,
193125,
193166,
},
["Black Rook Micro Boss Health Dummy 01"] = {
188569,
},
["Chavirement !"] = {
188570,
},
["Démence déchaînée"] = {
188571,
188578,
188605,
188612,
188619,
},
["Black Rook Micro Boss Fight Dummy"] = {
188572,
},
["NPC Threat Passive Effect"] = {
188581,
},
["NPC Threat Passive"] = {
188582,
},
["Invocation de Jale Crin-de-Rive"] = {
188583,
},
["Peau-de-charbon"] = {
188587,
},
["Élémentaire de feu"] = {
188592,
198067,
263819,
},
["Zapper la flèche de Mannoroth"] = {
188611,
},
["Protection de la cible"] = {
188617,
},
["Naissance de vision cauchemardesque"] = {
188620,
},
["Vengeance Cosmetic"] = {
188621,
},
["Corruption de la vie sauvage"] = {
188622,
},
["Velhari Cosmetic"] = {
188623,
},
["Entaille profonde"] = {
188625,
189869,
257287,
257288,
257289,
257292,
279760,
279761,
279762,
279763,
361049,
1213140,
1213141,
},
["Black Rook Micro Boss Fight Conversation 02"] = {
188628,
},
["Black Rook Micro Boss Fight Conversation 03"] = {
188631,
},
["Entraînement au bouclier vrykul"] = {
188635,
},
["Briser les os"] = {
188639,
},
["Force de l’Aspect de la Terre"] = {
188647,
},
["Afflux de feu de totem de Tempête"] = {
188650,
188653,
},
["Voix grondante"] = {
188651,
},
["Fixate Periodic"] = {
188654,
},
["Retrouver Maiev"] = {
188657,
188684,
},
["Before We're Overrun: Brood Queen Tyranna's Teleport"] = {
188658,
},
["Sujet : Allari la Dévoreuse d’âmes"] = {
188659,
},
["6.2 - Tanaan Invasion - Boat Scene - Taxi"] = {
188661,
},
["Faim éternelle"] = {
188666,
203462,
208985,
216758,
270212,
270361,
337381,
1268903,
},
["Ruée fulgurante"] = {
188669,
192611,
195072,
197514,
197515,
197518,
197520,
197922,
197923,
199737,
200879,
202817,
202829,
205066,
208101,
223107,
223109,
239812,
239813,
290322,
290323,
290332,
344865,
346123,
389659,
394564,
418000,
418625,
427747,
427785,
427857,
427867,
427873,
427891,
427909,
429365,
429370,
429469,
429475,
429505,
1222992,
1222993,
1223034,
1223042,
1223068,
1223069,
1223076,
1223080,
1223097,
1223109,
1224987,
1225005,
1233860,
1233861,
1233863,
1233923,
1233959,
},
["Balayage tourmenteur"] = {
188671,
205595,
224649,
},
["Plaque réfléchissante"] = {
188672,
203234,
},
["Tourment cauchemardesque"] = {
188673,
189958,
189960,
189966,
189967,
189975,
226227,
},
["Eau sauvage"] = {
188674,
},
["Distillat élémentaire"] = {
188676,
},
["Generic - 1s Fade In"] = {
188678,
},
["Ténacité irrésistible"] = {
188692,
},
["Explosion gangrenée apocalyptique"] = {
188693,
188703,
190651,
},
["L’œil rivé sur l’objectif : âme d’éradicateur de la Garde funeste"] = {
188695,
},
["Musc de chauve-souris"] = {
188696,
},
["Ombres mortelles"] = {
188700,
340092,
341202,
350964,
},
["Jeune Tauren flottant"] = {
188702,
},
["Invocation de protecteur d’herbe de Tanaan"] = {
188705,
},
["Forcecast Summon Tanaan Herb Protector"] = {
188706,
},
["Shadow Channeling 2 Large"] = {
188711,
},
["6.2 - Tanaan Invasion - Boat Scene - A - Play Scene Arriving"] = {
188712,
},
["Garde du corps Boîte-Noire"] = {
188713,
188716,
},
["Invocation d’Addie"] = {
188720,
194936,
194964,
194977,
},
["Addie est proche"] = {
188723,
194937,
194963,
194978,
},
["Carpe"] = {
188729,
188740,
281597,
304618,
},
["Fusées téméraires"] = {
188732,
188733,
460587,
},
["Méca-tenue"] = {
188739,
},
["Trésors de Haut-Roc"] = {
188741,
},
["Carp Dummy Aura"] = {
188742,
},
["Test Black Out Screen"] = {
188743,
},
["Cosmétique - Explosion de bâtiment"] = {
188744,
216994,
},
["Bombes en folie"] = {
188747,
188765,
},
["Carp Area Check"] = {
188748,
262756,
},
["Cosmetic - Citadel Explosion Missiles"] = {
188751,
},
["Essence distillée de Zanzil"] = {
188755,
188756,
},
["Cosmétique - Nova d’explosion de bâtiment"] = {
188760,
},
["Traqueur ensanglanté"] = {
188767,
},
["Éclair de Tempête"] = {
188768,
},
["Prendre la bougie"] = {
188769,
408963,
408965,
425110,
428568,
},
["Bonus de Tanaan"] = {
188772,
},
["Lance-bombe sous-marine"] = {
188773,
188777,
},
["Puissance des Vrykuls"] = {
188778,
188783,
189041,
189046,
},
["Prémonition"] = {
188779,
428924,
443056,
450796,
},
["Eyir Visual Effect"] = {
188780,
},
["P4 Skybox"] = {
188781,
},
["Invocation de poursuivants gargouilles"] = {
188785,
188786,
},
["Ramassage"] = {
188791,
214697,
215338,
254080,
256492,
262823,
265610,
284559,
284565,
284682,
284683,
284766,
284767,
285494,
285503,
285600,
286685,
286686,
286751,
286752,
286767,
286768,
289021,
303470,
323328,
348492,
348493,
375310,
1242639,
1243820,
1260304,
1299250,
},
["Annulation des marques de Hante-la-Nuit"] = {
188797,
188798,
},
["Forcer l’alchimie"] = {
188799,
},
["Transmutation sauvage"] = {
188800,
188801,
188802,
224505,
224506,
},
["Vision de Syndrelle"] = {
188817,
},
["Menottes des ombres"] = {
188818,
237584,
253625,
},
["Invocation de familier de chasseur"] = {
188819,
189436,
193916,
},
["[TEMP]Inferno Peak: Fel Lava Pillar Cosmetic"] = {
188827,
},
["Chasse au trésor"] = {
188830,
188843,
188844,
363925,
},
["Sadism [PH Effects]"] = {
188831,
},
["Rugissement de prédateur"] = {
188833,
},
["Megalomania [PH Effects]"] = {
188835,
},
["Effets secondaires de breuvage aux champignons"] = {
188840,
},
["Renforcement d’objet"] = {
188845,
189832,
189833,
301708,
},
["Masochism [PH Effects]"] = {
188846,
188848,
},
["Blood Splatter Spawn"] = {
188847,
},
["Panic [PH Effects, PH Icon]"] = {
188849,
},
["Complainte poignante"] = {
188851,
},
["Ombres dévorantes"] = {
188858,
},
["Repaire de Neltharion"] = {
188860,
219727,
},
["Portail vers le monde de la Légion"] = {
188861,
},
["6.2 - Tanaan Invasion - Boat Scene - H - Play Scene Leaving"] = {
188862,
},
["Aura fantomatique"] = {
188874,
227526,
230196,
236752,
1286911,
},
["Summon Theryssia: AI Cast"] = {
188877,
},
["Invocation de traqueur d’âmes vorace"] = {
188890,
188891,
},
["Éclair explosif"] = {
188892,
},
["Invocation de mécacuicui"] = {
188897,
},
["Legion Ship Cosmetic"] = {
188899,
213496,
217825,
235782,
},
["Artillerie gangrenée"] = {
188901,
188902,
192942,
192946,
192964,
207540,
207541,
212437,
223951,
225717,
225718,
228701,
232425,
232435,
233944,
233945,
241973,
},
["Réadaptation"] = {
188903,
},
["Appât à gangregoulot frénétique"] = {
188904,
},
["Critter Kill Credit"] = {
188906,
},
["Frappe de l’effroi"] = {
188907,
},
["Invocation de gardiens des moissons"] = {
188910,
},
["Feu corne-céleste"] = {
188911,
188914,
},
["Supprimer Vision de Syndrelle"] = {
188915,
},
["Invocation de gardien des moissons"] = {
188916,
188917,
},
["La transformation"] = {
188919,
},
["Tenir l’arme à feu"] = {
188921,
188943,
},
["Téléportation vers le bastion Gangrâme"] = {
188922,
210920,
},
["Morsure d’immolation"] = {
188924,
},
["Trait de tourment"] = {
188927,
},
["Catalyseur du chaudron"] = {
188932,
188956,
188990,
188991,
188994,
189007,
},
["CastSpellAnimTest - ShaSpellPrecastBoth - ShaSpellCastBothFront"] = {
188935,
},
["Traversée du Vide volatile"] = {
188939,
224179,
},
["Cosmetic - Falling Green Motes"] = {
188940,
},
["Bombe de chaos"] = {
188944,
188945,
189054,
189119,
189120,
189122,
189642,
189643,
189644,
189702,
189703,
189704,
189712,
189716,
189719,
190205,
190234,
190263,
200819,
200820,
205726,
216812,
},
["CastSpellAnimTest - ShaSpellCastBothFront"] = {
188952,
},
["Quête Retrouvailles des Chantelombre - Invocation de Maiev"] = {
188954,
},
["Quête Retrouvailles des Chantelombre - Invocation de Jarod"] = {
188955,
},
["6.2 Raid Bonus Roll Loot - Boss 01"] = {
188958,
},
["6.2 Raid Bonus Roll Loot - Boss 02"] = {
188959,
},
["6.2 Raid Bonus Roll Loot - Boss 03"] = {
188960,
},
["6.2 Raid Bonus Roll Loot - Boss 04"] = {
188961,
},
["6.2 Raid Bonus Roll Loot - Boss 05"] = {
188962,
},
["6.2 Raid Bonus Roll Loot - Boss 06"] = {
188963,
},
["6.2 Raid Bonus Roll Loot - Boss 07"] = {
188964,
},
["6.2 Raid Bonus Roll Loot - Boss 08"] = {
188965,
},
["6.2 Raid Bonus Roll Loot - Boss 09"] = {
188966,
},
["6.2 Raid Bonus Roll Loot - Boss 10"] = {
188967,
},
["6.2 Raid Bonus Roll Loot - Boss 11"] = {
188968,
},
["6.2 Raid Bonus Roll Loot - Boss 12"] = {
188969,
},
["6.2 Raid Bonus Roll Loot - Boss 13"] = {
188970,
},
["6.2 Raid Bonus Roll Loot - World Boss 01"] = {
188971,
},
["6.2 Raid Bonus Roll Prompt - Boss 01"] = {
188972,
},
["6.2 Raid Bonus Roll Prompt - Boss 02"] = {
188973,
},
["6.2 Raid Bonus Roll Prompt - Boss 03"] = {
188974,
},
["6.2 Raid Bonus Roll Prompt - Boss 04"] = {
188975,
},
["6.2 Raid Bonus Roll Prompt - Boss 05"] = {
188976,
},
["6.2 Raid Bonus Roll Prompt - Boss 06"] = {
188977,
},
["6.2 Raid Bonus Roll Prompt - Boss 07"] = {
188978,
},
["6.2 Raid Bonus Roll Prompt - Boss 08"] = {
188979,
},
["6.2 Raid Bonus Roll Prompt - Boss 09"] = {
188980,
},
["6.2 Raid Bonus Roll Prompt - Boss 10"] = {
188981,
},
["6.2 Raid Bonus Roll Prompt - Boss 11"] = {
188982,
},
["6.2 Raid Bonus Roll Prompt - Boss 12"] = {
188983,
},
["6.2 Raid Bonus Roll Prompt - Boss 13"] = {
188984,
},
["6.2 Raid Bonus Roll Prompt - World Boss 01"] = {
188985,
},
["Aura de secours de l’œil"] = {
188988,
},
["Mettre à jour les indices des bombes"] = {
188992,
},
["Ame épuisée"] = {
188998,
},
["Explosion du camp de CD"] = {
189002,
},
["Téléportation d’Eyir"] = {
189005,
},
["Eyir Teleport Trigger"] = {
189006,
},
["Décharge de tromblon"] = {
189011,
189021,
464581,
},
["Vérification de Grisetête"] = {
189014,
},
["Vérification de Sylvanas"] = {
189015,
},
["Le secret du limon"] = {
189016,
},
["Invocation de zéphyr"] = {
189018,
189476,
190248,
},
["Main droite (cosmétique)"] = {
189028,
},
["Combat de Grisetête"] = {
189033,
},
["Ner’zhul renforce Deuillegivre"] = {
189034,
},
["Sabre d’abordage barbelé"] = {
189035,
},
["Champignons de lune purifiés"] = {
189036,
},
["Piège furtif"] = {
189039,
189050,
},
["Malédiction des désacralisés"] = {
189040,
},
["Gronnlin gangresang du gladiateur farouche"] = {
189043,
},
["Gronnlin gangresang du gladiateur belliqueux"] = {
189044,
},
["Scene Trigger"] = {
189045,
300906,
301870,
},
["Phase de gangre-ombre"] = {
189047,
},
["Mort de Grisetête"] = {
189051,
},
["Frappe dématérialisante"] = {
189052,
},
["Tirer sur Grisetête"] = {
189058,
190054,
},
["Écailles de terre"] = {
189059,
189064,
203559,
},
["Désir gangrené"] = {
189061,
},
["Cri des Oubliés"] = {
189068,
219108,
},
["Liens des ténèbres"] = {
189071,
189072,
189073,
},
["Formation de vortex"] = {
189078,
},
["Froid comme la glace"] = {
189080,
241554,
242100,
242151,
245025,
245026,
},
["Cosmetic - Fel Cloud"] = {
189081,
},
["Rayon d’explosion"] = {
189086,
},
["Zéphycide"] = {
189089,
},
["Confère des points d’invasion en fonction du maximum de points de vie."] = {
189103,
},
["Entaille amère"] = {
189108,
},
["Ames"] = {
189113,
189115,
},
["Frappe acrobatique"] = {
189116,
189121,
},
["Ame vive"] = {
189117,
},
["Téléporter le guerrier jusqu’au Cauchemar"] = {
189125,
},
["Amulette cauchemardesque"] = {
189126,
},
["Cosmetic - Fel Crystal Explosion"] = {
189127,
229003,
},
["Cosmetic - Fel Crystal Explosion Nova"] = {
189128,
},
["Téléporter le guerrier jusqu’à l’amulette"] = {
189130,
},
["Aura active de la source d’énergie de la Légion"] = {
189136,
},
["Destroy Legion Structure Test"] = {
189140,
},
["Plus que les bottes"] = {
189144,
},
["Pourri jusqu’à l’os"] = {
189147,
},
["Créer un détonateur"] = {
189152,
},
["AI Cast: Reading"] = {
189153,
},
["Glace dans les veines"] = {
189154,
},
["Complainte mortelle"] = {
189157,
194684,
},
["Murs"] = {
189161,
},
["Ship Proximity Aura"] = {
189162,
},
["Cœur de l’hiver"] = {
189164,
287250,
287254,
289959,
},
["Disparition de bâtiment"] = {
189167,
},
["Vent étouffant"] = {
189168,
},
["Le son de l’inévitabilité"] = {
189173,
},
["Lancer le tonneau de peste"] = {
189176,
},
["Barre de victimes de la Légion"] = {
189177,
},
["Tenir le tonneau de peste"] = {
189178,
217948,
},
["Boule miroir"] = {
189180,
204917,
},
["Se relever et servir"] = {
189181,
},
["Totem des vents"] = {
189182,
},
["Ame glacée"] = {
189184,
204957,
204959,
},
["Epées cristallines"] = {
189186,
205159,
205160,
205164,
205165,
214838,
243122,
},
["Lame de l’âme"] = {
189188,
200084,
},
["Logistique améliorée"] = {
189189,
},
["Regarder le professeur Pallin travailler."] = {
189191,
},
["Launch Test Faction Scenario"] = {
189195,
},
["TRÈS BIENTÔT !"] = {
189196,
189220,
},
["Lames rebondissantes"] = {
189200,
189216,
},
["Rayon de protection"] = {
189204,
189206,
189299,
189645,
200975,
},
["Accord commercial : parias arakkoa"] = {
189205,
},
["Erreur de portail"] = {
189207,
},
["BOT - Stats - Armor"] = {
189208,
},
["Portal to Draenor Visual"] = {
189211,
},
["Invocation d’un portail vers Draenor"] = {
189212,
},
["Encounter Botanist TRACKING"] = {
189214,
},
["Téléportation hors de l’estomac"] = {
189221,
},
["Scène de la vallée Sombre-Plume"] = {
189224,
},
["Oiseau de feu"] = {
189227,
},
["Soul Visual"] = {
189229,
},
["Armure fantasmagorique"] = {
189231,
},
["World - Cancel All Camera Effects Scene"] = {
189232,
},
["Play Client-Side Scene: 7.0 Camera Test - Zoomed-Out"] = {
189240,
},
["Invocation d’Ysera"] = {
189243,
189792,
189795,
189994,
},
["Cor d’Havi"] = {
189244,
},
["Réinitialisation des pièges"] = {
189249,
189253,
},
["Rôdeur des montagnes"] = {
189252,
235519,
239577,
},
["Crachat nécrotique"] = {
189255,
332902,
332952,
332953,
332954,
332956,
343050,
},
["Epilogue"] = {
189256,
210742,
},
["Essence torturée (cosmétique)"] = {
189257,
},
["Flagellation circulaire"] = {
189259,
189262,
},
["Ame divisée"] = {
189260,
247444,
},
["Enter the Illidari: Ashtongue - Play Scene"] = {
189261,
},
["Inhalation massive"] = {
189264,
},
["Shred"] = {
189265,
},
["Obélisque primordial corrompu"] = {
189269,
189428,
},
["Frénésie de Grisetête"] = {
189270,
189271,
189630,
},
["Summon Bat Taxi"] = {
189272,
189273,
190387,
190388,
190440,
190441,
190444,
190445,
190451,
190452,
190460,
190461,
190474,
190475,
194694,
194782,
194800,
194801,
194930,
194931,
194932,
194933,
197187,
197188,
197189,
197190,
197192,
197193,
197194,
197195,
197271,
197272,
197274,
197275,
197511,
197512,
197528,
197529,
197530,
},
["Lancer le scénario Héritage du Brise-Glace"] = {
189274,
},
["Chute du Brûleciel"] = {
189275,
},
["NPC Control Aura"] = {
189283,
},
["Débris d’infernaux"] = {
189285,
189286,
},
["Broyer"] = {
189287,
},
["Fureur de la Légion"] = {
189291,
},
["Prince Malchezaar"] = {
189296,
},
["Satyre illidari"] = {
189297,
},
["Chien de l’enfer vicieux"] = {
189298,
},
["Le roi de la savane"] = {
189325,
189326,
203052,
203059,
203080,
429075,
},
["Éclat de Cyrukh"] = {
189357,
},
["Gronnlin poing-de-charbon"] = {
189364,
},
["Esprit vif"] = {
189375,
},
["Médaillon de la Légion"] = {
189389,
},
["Convertir en naphte"] = {
189419,
},
["Convertir en points de conquête"] = {
189420,
190471,
},
["Invocation de tentacule du Vide"] = {
189422,
312729,
312730,
},
["[DND] Launch"] = {
189423,
},
["Vague du trait massif surpuissant"] = {
189424,
},
["Néantisation"] = {
189426,
189427,
},
["Marqueur de mine du fief"] = {
189437,
},
["Voiles"] = {
189438,
},
["Invocation de canot de capitaine"] = {
189439,
},
["Mandale au garde"] = {
189441,
},
["Saber Visual Aura"] = {
189442,
},
["Courant"] = {
189443,
189458,
},
["Glace tranchante"] = {
189445,
189487,
189510,
211067,
232659,
232660,
232661,
},
["Fontaine onirique"] = {
189446,
210743,
210832,
},
["Legion - Spawn from Portal"] = {
189447,
},
["Réverbérations cauchemardesques"] = {
189448,
},
["Absorption de clone onirique"] = {
189449,
},
["Sarbacane"] = {
189453,
246146,
256478,
},
["Petit trésor"] = {
189461,
},
["Invocation de petit trésor"] = {
189462,
189485,
},
["Dans l’espace de jeu de Fielsang"] = {
189465,
},
["Coup de pied retourné"] = {
189469,
197250,
},
["Révélation de Varedis Gangrâme"] = {
189475,
189501,
},
["Rêves tordus"] = {
189479,
189625,
},
["Ours rebrousse-poil"] = {
189481,
201285,
},
["Invocation d’un infernal monumental"] = {
189491,
189494,
189495,
},
["Vague énorme"] = {
189492,
},
["Ciblage impossible par Lance explosive"] = {
189496,
189765,
},
["Addie parle : grotte"] = {
189499,
},
["Frappe d’ogron"] = {
189500,
},
["Feu brûlant"] = {
189518,
260294,
260305,
280932,
417252,
457552,
1304362,
},
["Les lames jumelles du Trompeur"] = {
189523,
189524,
189525,
189916,
201010,
201012,
},
["Colère du Trompeur"] = {
189527,
},
["Plaie spirituelle"] = {
189531,
},
["Ame incandescente"] = {
189532,
189946,
},
["Embrasâme"] = {
189536,
189944,
189945,
},
["Semer le champ"] = {
189542,
},
["Banner Visual"] = {
189543,
},
["Éruption d’âme"] = {
189545,
189546,
205101,
205102,
266187,
270617,
340683,
},
["Esprit dévorant"] = {
189551,
},
["Carapace instable"] = {
189552,
426351,
},
["Douleur dévorante"] = {
189554,
189555,
},
["Enchaînement vampirique"] = {
189557,
198894,
204947,
217134,
222165,
224008,
249226,
},
["Sac de friandises pour écureuils de Skoller"] = {
189561,
189656,
189837,
},
["Torpeur"] = {
189564,
189565,
},
["Alimenter l’assemblage"] = {
189566,
},
["Torture"] = {
189572,
353682,
356955,
},
["Invocation de plateforme du Kirin Tor"] = {
189574,
},
["Construction de chantier naval de l’Alliance"] = {
189575,
189576,
},
["Construction de chantier naval de la Horde"] = {
189577,
189579,
},
["Invocation de pilier du Kirin Tor"] = {
189578,
},
["Construction de plateforme de Tanaan de la Horde"] = {
189580,
189581,
},
["Construction de plateforme de Tanaan de l’Alliance"] = {
189582,
189583,
},
["Invasion de Tanaan par l’Alliance"] = {
189584,
189585,
},
["Invasion de Tanaan par la Horde"] = {
189586,
189587,
},
["Raid : intro d’Archimonde"] = {
189588,
189589,
},
["Raid : conclusion d’Archimonde"] = {
189590,
189591,
189790,
},
["Protocole : conciliateur"] = {
189592,
189593,
},
["Protocole : destruction"] = {
189594,
},
["Protocole : contrôle des foules"] = {
189595,
189596,
},
["Flammes de la forge"] = {
189601,
246645,
246646,
},
["Entrée -> Antichambre"] = {
189610,
},
["Choc céleste"] = {
189613,
},
["Visuel de portail"] = {
189614,
},
["BOT - Stat Test 2"] = {
189615,
},
["BUG - effect redorder bug"] = {
189619,
},
["Entrée -> Salles de Sang"] = {
189620,
},
["Brûle-flamme tellurique, scène A"] = {
189621,
},
["Brûle-flamme tellurique, scène B"] = {
189622,
},
["Brûle-flamme tellurique, scène C"] = {
189623,
},
["Brûle-flamme tellurique"] = {
189624,
},
["Tombe-ciel"] = {
189634,
189635,
},
["Fielsang -> Nexus"] = {
189638,
},
["Étreinte du Trompeur"] = {
189640,
},
["Entrée -> Nexus"] = {
189647,
},
["Envoi vers l’arène"] = {
189648,
},
["Nexus -> Mannoroth"] = {
189652,
},
["Force Cast - Kick to Arena"] = {
189653,
},
["Canalisation de Khadgar"] = {
189654,
},
["Téléportation : séjour des Illidari"] = {
189662,
},
["Gland magique"] = {
189664,
334348,
334350,
},
["Entrée : Mannoroth"] = {
189665,
},
["Entrée : Porte noire"] = {
189666,
},
["Flammes vrykules"] = {
189667,
},
["Mannoroth -> Porte noire"] = {
189669,
},
["Cellule de détention"] = {
189670,
},
["Eau-de-feu brûlepoil"] = {
189671,
},
["Raid: Archimonde Intro"] = {
189672,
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
["Récupération en cours"] = {
189687,
248636,
255082,
},
["Bolas de Harpie"] = {
189689,
189700,
},
["Vers la tribu Corne-Céleste"] = {
189692,
},
["Fourré des Brûlepoils : forcer la réaction"] = {
189693,
},
["Saut céleste du guerrier - Début"] = {
189695,
},
["Mur de ronces"] = {
189696,
},
["Charge incendiaire démoniaque"] = {
189698,
},
["Explosion enflammée"] = {
189699,
204757,
288221,
288393,
289469,
396665,
401340,
},
["Renvoi régurgité"] = {
189707,
197735,
323501,
323503,
},
["Châtiment spectral"] = {
189708,
189709,
},
["Cancel/Complete Scene - Magnar Intro"] = {
189718,
},
["Trait de terre"] = {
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
["Tempête spectrale"] = {
189725,
189726,
},
["Tank chasseur de démons"] = {
189728,
},
["Imp Companion Test"] = {
189731,
},
["The Call of Icecrown - Abandon"] = {
189732,
},
["L’appel de la Couronne de glace - Abandon"] = {
189733,
192442,
},
["Vigfus Reveal Scene"] = {
189740,
},
["Cancel/Complete Scene - Vigfus"] = {
189741,
},
["Bénédiction de l’Arbre-Monde"] = {
189744,
},
["Guérison naturelle"] = {
189749,
260386,
260387,
270581,
},
["Absorption de totems"] = {
189751,
},
["Armure des anciens"] = {
189754,
},
["Infusion de nature"] = {
189757,
},
["Essence de Nordrassil"] = {
189760,
},
["Rugissement d’Ysera"] = {
189763,
},
["Meeting With the Queen: Play Scene"] = {
189767,
},
["Graines de l’Arbre-Monde"] = {
189768,
},
["Connaissance des Anciens"] = {
189772,
},
["Chaînes de gangrène surpuissantes"] = {
189775,
189776,
189777,
189778,
},
["Trou noir surpuissant"] = {
189779,
189780,
},
["Singularité surpuissante"] = {
189781,
},
["Gangréclat"] = {
189783,
},
["Akkelion Defeated Tracker [DO NOT TRANSLATE]"] = {
189784,
},
["Invocation d’un drake en combat"] = {
189785,
},
["Essence de la Nature"] = {
189787,
189800,
},
["Omnus Defeated Tracker [DO NOT TRANSLATE]"] = {
189789,
},
["Éruption terrestre"] = {
189797,
217027,
217029,
217031,
355508,
392539,
392545,
397466,
412249,
412260,
412263,
412580,
412581,
},
["Traînée de flammes"] = {
189799,
227778,
393833,
393838,
},
["Saut céleste"] = {
189802,
247825,
247832,
247865,
247953,
319738,
319741,
319746,
355017,
},
["Bénédiction de Malorne"] = {
189803,
213178,
},
["Lancer de bougie"] = {
189805,
261179,
407201,
407202,
456746,
461836,
},
["Réaction du Vide"] = {
189806,
286459,
},
["Vous pris bougie"] = {
189807,
},
["Hidden Mythic Copydamage [DO NOT TRANSLATE]"] = {
189808,
},
["Marque de Mal’Ganis"] = {
189812,
},
["Brasier gangrené"] = {
189813,
189814,
189815,
213860,
213861,
213862,
371761,
371762,
1223720,
1223725,
1225567,
1228238,
1228242,
1228243,
1228278,
1233007,
1233008,
1233009,
1233010,
1239260,
1239269,
1245384,
},
["L’invasion"] = {
189818,
},
["Mal'Ganis Credit"] = {
189819,
},
["Vue de la Légion"] = {
189822,
},
["Confère 1 point d’invasion."] = {
189824,
},
["Asperger d’eau"] = {
189827,
189828,
},
["Fardeau du nécromancien"] = {
189829,
},
["Combattant du feu"] = {
189830,
},
["Invocation de gangroptère hurlant"] = {
189831,
201296,
},
["Cri d’appel"] = {
189835,
},
["Ping de disparition de gangroptère hurlant"] = {
189836,
},
["Téléportation au chantier naval"] = {
189838,
189842,
189843,
},
["Dialogue d’Elothir"] = {
189839,
189840,
189841,
},
["Rituel de mort"] = {
189844,
},
["Poids drogbar – Flexion du biceps"] = {
189845,
225363,
},
["Aura d’exclusion de cible"] = {
189846,
225486,
},
["Kill Credit: Demon Detainment"] = {
189847,
191833,
191987,
},
["Cibler l’allié"] = {
189848,
},
["Poids drogbar – Flexion du biceps en marchant"] = {
189850,
},
["Le confinement des démons : terminé"] = {
189851,
},
["Transpercé par une flèche"] = {
189852,
190076,
},
["Esprit tranquille"] = {
189857,
194850,
403521,
},
["Start Socrethar Ejection Convo [DO NOT TRANSLATE]"] = {
189861,
},
["Sac à dos de combattant du feu de la KapitalRisk"] = {
189863,
},
["EFF Area Trigger Dummy Timer Aura A"] = {
189864,
},
["Aquabombe"] = {
189865,
257880,
374332,
374342,
378943,
378949,
},
["Amélioration de vignette (Le ralliement des étendues sauvages) reçue"] = {
189866,
},
["Placer la viande"] = {
189867,
},
["Viande mangée"] = {
189868,
},
["Puissance de l’archidruide"] = {
189870,
213121,
392302,
},
["Construct Detonation [DO NOT TRANSLATE]"] = {
189871,
},
["Souvenir de l’Arbre-Mère"] = {
189877,
339064,
},
["Yrel VO Delay"] = {
189879,
},
["Etoile du Vide"] = {
189894,
},
["Fixation de l’étoile du Vide"] = {
189895,
190806,
190807,
190808,
},
["Détonation du Vide"] = {
189896,
1282899,
},
["Invocation de Deucus"] = {
189900,
},
["Invocation de Svena et scène"] = {
189901,
},
["Annuler l’incantation de Charme"] = {
189905,
190239,
197215,
},
["Des abeilles !"] = {
189909,
426710,
428753,
441135,
441137,
441185,
442054,
1255243,
},
["Poids drogbar"] = {
189910,
},
["Empoisonné et vulnérable"] = {
189911,
},
["Transport de poids"] = {
189912,
189915,
191382,
},
["Entaille de Crin-de-nuit"] = {
189913,
},
["Prison cauchemardesque"] = {
189914,
},
["Rituel de lien d’âme"] = {
189919,
189927,
},
["Broyeur de roches"] = {
189920,
189929,
189983,
189988,
189989,
},
["Jeremy's Test Client Scene"] = {
189922,
},
["Toucher druidique"] = {
189923,
189924,
195823,
195893,
195896,
195899,
203206,
},
["Menace augmentée"] = {
189926,
},
["Invocations du ritualiste"] = {
189930,
},
["Regard du Souffrant : évité"] = {
189932,
},
["Regard du Souffrant"] = {
189933,
189934,
},
["Regard du Souffrant : pulsation cardiaque"] = {
189935,
},
["Lien de la Dévoreuse d’âmes : rompu"] = {
189936,
},
["Lien de la Dévoreuse d’âmes"] = {
189937,
189938,
},
["Étreinte du sombre tisseur"] = {
189939,
189942,
},
["Étreinte du sombre tisseur : pulsation cardiaque"] = {
189940,
},
["Étreinte du sombre tisseur : relâchée"] = {
189941,
},
["Kill Credit: Coven Bloodscreamer"] = {
189948,
},
["Standing Beside Train [INTERNAL ONLY]"] = {
189954,
},
["Invocation d’une Harpie vengeresse"] = {
189955,
},
["Impact de gangreflamme"] = {
189956,
},
["Explosion de météore gangrené"] = {
189959,
189961,
},
["Commande urgente : chantier naval"] = {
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
["Ping de cible ritualiste"] = {
189976,
},
["7.0 Val'sharah - TEST - twh SELF"] = {
189985,
},
["Invocation de Xavius"] = {
189993,
190934,
193120,
},
["Invocation de scène"] = {
189997,
437149,
},
["Traqueur gangrené illidari"] = {
189998,
},
["Gardien du Bosquet"] = {
189999,
218722,
218723,
218724,
},
["Create Shipment - Shipyard - Destroyer - Tutorial"] = {
190000,
190001,
},
["AOE Dummy"] = {
190005,
},
["Jaillissement de roche"] = {
190008,
},
["Tourbillon drainant"] = {
190017,
},
["Poursuite ténébreuse"] = {
190018,
1267121,
1267122,
1267124,
},
["Mordicus"] = {
190020,
},
["Points de vie à 1, animation de mort"] = {
190023,
},
["Forme de Sélénien"] = {
190024,
},
["Nightmare Torment Dungeon LEVEL 4 PH"] = {
190031,
},
["Remove Nightmare Torment Dungeon LEVEL 4 PH"] = {
190032,
},
["Invocation de Patte-Radieuse"] = {
190035,
},
["Invocation de Bourbidan"] = {
190036,
},
["Frappe de gangresang"] = {
190043,
},
["Corruption gangresang"] = {
190044,
190045,
},
["Cosmetic Trash Fel Beam [DO NOT TRANSLATE]"] = {
190046,
},
["Cosmetic Trash Void Beam [DO NOT TRANSLATE]"] = {
190047,
},
["Corruption du Néant"] = {
190049,
190341,
},
["Toucher des ombres"] = {
190050,
323727,
},
["Vale POI Event TRACKING"] = {
190055,
},
["EFF Area Trigger Dummy Timer Aura B"] = {
190056,
},
["Armes imprégnées de lave"] = {
190057,
190058,
},
["Abattu par Sylvanas"] = {
190059,
190061,
},
["Rage illusoire"] = {
190060,
},
["Éruption du Cauchemar"] = {
190063,
190066,
200686,
},
["Élémentaire de gangrefeu - apparition du boss"] = {
190065,
},
["Énergie gangrenée débordante"] = {
190068,
190070,
190071,
190077,
},
["Appel de cyclone corne-céleste"] = {
190069,
},
["Ensorcellement"] = {
190074,
197905,
211470,
1255268,
},
["Zéphyrus – Nettoyage"] = {
190075,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
